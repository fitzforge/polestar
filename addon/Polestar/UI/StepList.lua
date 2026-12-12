-- The step browser: every step of the guide as a square card in a scrolling
-- list, in the guide window in place of the step card (docs/DESIGN.md, "The
-- Guide Window"; docs/ARCHITECTURE.md, "Step browser"). A click on the step
-- number opens it; a second click, a click on a card or Escape closes it.
--
--   1 · Deputy Willem                        ✓    a finished step: one muted line
--   2 · Marshal McBride                   LIVE    the live step: accent header and bar
--     [talk]  Talk to Marshal McBride
--     [turn]  Turn in "A Threat Within"
--     [accept] Accept "Kobold Camp Cleanup"
--   3 · Kobold camp
--     [goto]  Go to Kobold camp
--     ...     +2 more                             six lines at most
--   10–20 · Skipped for you                         steps whose `when` does not hold
--     [skip]  Only before "The Battle of Hillsbrad" is handed in
--     [skip]  Only before "The Rescue" is handed in
--
-- A card's lines are the step's people and goals in written order, worded as
-- the step card words them (UI.GoalLine, names in their kind's colour); done
-- goals are ticked and muted, done and skipped steps muted whole, the step on
-- screen on a lifted ground. A click looks at that step (GuideFrame.LookAt)
-- and returns to the card. It opens at the step on screen and keeps the
-- window's current height (or the one its grip last dragged it to),
-- scrolling inside it; the compact window, too short to browse in, grows to
-- fit the cards up to its height cap. Steps that keep their number but
-- do not apply to the character now (a `when` that does not hold, such as a
-- catch-up for quests already handed in) share one muted card per run that
-- says which numbers they are and why (Engine.GetStepView `why`), so the
-- numbers never jump without a word; hovering it names the steps. Works in every look and in
-- compact mode. A profession guide's skill ranges head their steps ("First
-- Aid 40-75", the range the player's skill is in in the accent colour).
--
-- GuideFrame.Layout asks UI.StepList.Place(body, steps) for the frame and
-- stacks it with UI.StepList.Layout(width, room); the step number's click
-- calls UI.StepList.Toggle().

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L
local floor, max, min, ipairs = math.floor, math.max, math.min, ipairs

-- cards holds the order and measured heights. rows is the reusable button pool.
local SL = { cards = {}, rows = {}, n = 0, open = false }
UI.StepList = SL

local PAD = 14 -- the guide window's side padding
local IN = PAD - 4 -- a card's inset from the window's edges
local GAP = 4 -- between cards
local SMALL_LIST = 12 -- keep every button in order on short guides
local PX, PT, PB = 8, 6, 7 -- a card's padding: sides, top, bottom
local TAB_H = 14 -- the "N · title" line
local ONE_H = 20 -- a finished step's one line
local GLYPH = 13
local MAX_LINES = 6 -- goal lines a card shows; the rest is one "+N more" line
local LINE_GAP = 2
local HEAD_H = 16 -- a skill range's heading over its first card
local GROUP_VERB = { npc = "talk", object = "interact", here = "goto" } -- as the step card's

local function GF() return UI.GuideFrame end
local function transparent() return ns.Get("ui.style") == "transparent" end
-- A string that follows the window's style (outlined when transparent).
local function T(parent, role, color) return GF().Text(parent, role, color) end

function SL.On() return SL.open end

-- Open or close the list; the window draws again either way.
function SL.Toggle(on)
	if on == nil then on = not SL.open end
	local G = GF()
	-- Its own height once dragged (the window's grip, ui.stepListHeight), else the window's.
	if on and not SL.open then
		local h = ns.Get("ui.stepListHeight")
		SL.height = type(h) == "number" and h > 0 and h or (G and G.frame and G.frame:GetHeight())
	end
	if not on then SL.height = nil end
	SL.open = on and true or false
	SL.sig, SL.opened, SL.wantScroll, SL.scrollTries = nil, SL.open, nil, nil
	if G and G.Render then G.Render() end
end

local function build(parent)
	local f = CreateFrame("Frame", nil, parent)
	f:SetHeight(1)
	f:Hide()
	SL.frame = f
	-- Escape closes it: the game hides the frame, and a hide the layout did
	-- not ask for closes the list. A parent's hide (Alt-Z, combat, the window
	-- hidden) runs this too with the list itself still shown: the list hides
	-- its own frame as well, so the next Escape is not spent on a list nobody
	-- sees, and comes back with the window (its OnShow draws it again).
	-- Under the gamepad UI Escape does not reach it: the step number closes it.
	_G.PolestarStepList = f
	ns.CloseOnEscape("PolestarStepList")
	f:SetScript("OnHide", function(self)
		if SL.placing or not SL.wantShown then return end
		if self:IsShown() then
			SL.placing = true
			self:Hide()
			SL.placing = false
		else
			SL.wantShown = false
			SL.Toggle(false)
		end
	end)
	SL.scroll = W.Scroll(f)
	SL.scroll:SetAllPoints(f)
end

-- The list's frame in `parent` (the window's body), shown while it is open
-- and the window shows a guide's steps. -> frame | nil while closed
function SL.Place(parent, steps)
	-- The guide finished or another one opened: the list closes, so the next
	-- guide opens on its step card.
	local E = ns.Engine
	local guide = E and E.GetGuide and E.GetGuide()
	local id = guide and guide.id or false
	if SL.open and (not steps or id ~= SL.guide) then SL.open, SL.sig, SL.height = false, nil, nil end
	SL.guide = id
	local on = SL.open and steps and true or false
	if not SL.frame then
		if not on then return nil end
		build(parent)
	end
	SL.wantShown = on
	-- Drawn while the window is hidden: the frame stays hidden until it shows.
	SL.placing = true
	SL.frame:SetShown(on and parent:IsVisible())
	SL.placing = false
	return on and SL.frame or nil
end

-- What the player set aside in the open guide that is still undone: steps
-- skipped (not one the route passed, the view's `passed`), quests skipped
-- and goals dismissed, each counted once. Only the steps holding a skip are
-- read (Engine.SetAsideSteps): a finished guide's page asks on every draw,
-- and a view of every step cost 20 ms there. -> n
function SL.Skips()
	local E = ns.Engine
	if not (E and E.SetAsideSteps and E.GetStepView and E.GetGuide and E.GetGuide()) then return 0 end
	local n, seen = 0, {}
	for _, i in ipairs(E.SetAsideSteps()) do
		local v = E.GetStepView(i, true)
		if v and v.skipped == true and not v.passed then
			n = n + 1
		elseif v and v.goals then
			for _, goal in ipairs(v.goals) do
				if goal.status ~= "done" then
					local q = goal.quest and E.IsQuestSkipped and E.IsQuestSkipped(goal.quest) and goal.quest
					if q and not seen[q] then seen[q] = true; n = n + 1
					elseif not q and goal.dismissed then n = n + 1 end
				end
			end
		end
	end
	return n
end

-- The list read again and drawn: after an unskip from a card.
function SL.Refresh()
	SL.sig, SL.lsig = nil, nil
	local G = GF()
	if G and G.Render then G.Render() end
end
-- A quest brought back here or elsewhere (the guide window's quest line, its
-- banner's Undo): a skip redraws through its undo banner, an unskip has
-- nothing else to.
ns.On("PLAYER_UNSKIPPED_QUEST", function() if SL.On() then SL.Refresh() end end)

-- An accent "Unskip" link on card r, as wide as its word; onClick(self).
local function unskipLink(r, onClick)
	local b = CreateFrame("Button", nil, r)
	b:RegisterForClicks("LeftButtonUp")
	b.Label = T(b, "caption", "accent")
	b.Label:SetText(L["Unskip it"])
	b.Label:SetPoint("RIGHT", b, "RIGHT", 0, 0)
	b:SetSize(floor(b.Label:GetStringWidth() + 0.5) + 4, TAB_H)
	b:SetScript("OnClick", ns.Hook("click StepList b", onClick))
	b:SetScript("OnEnter", function(self)
		W.Color(self.Label, "text")
		local G = GF()
		W.Tooltip(self, G.TooltipAnchor(), self.psTip or L["Unskip it"])
		G.HoverIn()
	end)
	b:SetScript("OnLeave", function(self)
		W.Color(self.Label, "accent")
		W.HideTooltip(self)
	end)
	b:Hide()
	return b
end

-- Optional controls share this placeholder until a card first needs them.
local HIDDEN = { IsShown = function() return false end, Hide = function() end, SetShown = function() end }
local function unskipClick(self)
	local E = ns.Engine
	local fix = self.psFix
	-- A quest's unskip redraws the list through PLAYER_UNSKIPPED_QUEST.
	if fix then
		W.HideTooltip(self)
		if UI.UnskipLeftOut(fix) and fix.step then SL.Refresh() end
	elseif self.psQuest and E and E.SkipQuest then E.SkipQuest(self.psQuest, false)
	elseif self.psStep and E and E.Unskip then E.Unskip(self.psStep); SL.Refresh() end
end
local function ensureUnskip(r, g)
	if g.Unskip == HIDDEN then
		g.Unskip = unskipLink(r, unskipClick)
		g.Unskip.psTip = L["Bring it back"]
	end
	return g.Unskip
end

local function row()
	for _, r in ipairs(SL.rows) do if not r.psCard then return r end end
	local r = CreateFrame("Button", nil, SL.scroll.Child)
	r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	-- The card's ground and, over it, the lift of the step on screen.
	r.Card = r:CreateTexture(nil, "BACKGROUND", nil, -1)
	r.Card:SetTexture(Theme.Media("white"))
	r.Card:SetAllPoints(r)
	W.Painter(r.Card, function(t) t:SetVertexColor(Theme.Wash("chip")) end)
	r.View = r:CreateTexture(nil, "BACKGROUND", nil, 0)
	r.View:SetTexture(Theme.Media("white"))
	r.View:SetAllPoints(r)
	W.Painter(r.View, function(t) t:SetVertexColor(Theme.Wash("hover")) end)
	r.View:Hide()
	W.Hover(r)
	-- The live step's 2px selection bar.
	r.Mark = W.Tex(r, "ARTWORK", nil, "accent")
	r.Mark:SetWidth(2)
	r.Mark:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0)
	r.Mark:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
	r.Mark:Hide()
	r.Tab = T(r, "caption", "textMuted")
	r.Tab:SetJustifyH("LEFT")
	r.Tab:SetWordWrap(false)
	r.Tab:SetMaxLines(1)
	r.Live, r.Head, r.More = HIDDEN, HIDDEN, HIDDEN
	r.G = {} -- the goal lines, made as a step needs them
	r.Tick = W.Tex(r, "ARTWORK", "check", "success")
	r.Tick:SetSize(12, 12)
	r.Tick:Hide()
	r:SetScript("OnClick", ns.Hook("click StepList r", function(self, button)
		if not self.psIndex then return end
		if button == "RightButton" then
			-- In Free mode (Lookup/Free.lua) a quest's card: pin it first or leave it out.
			local E, F = ns.Engine, ns.Free
			local v = F and E and E.GetStepView(self.psIndex, true)
			for _, g in ipairs(v and v.goals or {}) do
				local items = g.quest and F.RowItems(g.quest)
				if items then return W.ShowMenu(self, items) end
			end
			return
		end
		local E = ns.Engine
		local before = E and E.GetStepIndex and E.GetStepIndex()
		SL.open, SL.height, SL.sig, SL.opened = false, nil, nil, false
		GF().LookAt(self.psIndex)
		local after = E and E.GetStepIndex and E.GetStepIndex()
		if after == before then GF().Render() end
	end))
	r:SetScript("OnEnter", function(self)
		local G = GF()
		if self.psRun then
			local lines = {}
			for _, s in ipairs(self.psRun.steps) do lines[#lines + 1] = s end
			W.Tooltip(self, G.TooltipAnchor(), self.psSummary or "", lines)
		else
			local lines = {}
			for k = 1, self.psOut and math.min(#self.psOut, 12) or 0 do
				local o = self.psOut[k]
				lines[#lines + 1] = { o.title .. ": " .. o.text, Theme.TipColor("textDim") }
			end
			for _, w in ipairs(self.psWhy or {}) do lines[#lines + 1] = w end
			lines[#lines + 1] = { L["Click to jump to this step"], Theme.Accent() }
			W.Tooltip(self, G.TooltipAnchor(), self.psSummary or "", lines)
		end
		G.HoverIn()
	end)
	r:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	SL.rows[#SL.rows + 1] = r
	return r
end

-- Card r's goal line j: the kind glyph and its line, wrapping.
local function line(r, j)
	local g = r.G[j]
	-- A line that wore an item's art last time takes glyphs again (their texture coordinates whole).
	if g and g.psArt then
		g.psArt = nil
		g.Icon:SetTexCoord(0, 1, 0, 1)
	end
	if g then g.psCnt = nil return g end
	g = {}
	g.Icon = r:CreateTexture(nil, "ARTWORK")
	g.Icon:SetSize(GLYPH, GLYPH)
	g.Text = T(r, "label", "text")
	g.Text:SetWordWrap(true)
	g.Text:SetMaxLines(3)
	g.Text:SetJustifyH("LEFT")
	g.Text:SetJustifyV("TOP")
	g.Count, g.Unskip = HIDDEN, HIDDEN
	r.G[j] = g
	return g
end

-- The step's people (npc and object groups) each before their goals, in
-- written order; without groups its goals.
local function entries(v)
	local list = {}
	if #v.groups > 0 then
		for _, grp in ipairs(v.groups) do
			local any, open = false, false
			for _, gi in ipairs(grp.goals or {}) do
				local goal = v.goals[gi]
				if goal and goal.status ~= "na" and not goal.folded then
					if not any and (grp.kind == "npc" or grp.kind == "object") then
						any = { psPerson = grp }
						list[#list + 1] = any
					end
					any = any or true
					list[#list + 1] = goal
					if goal.status ~= "done" and goal.status ~= "skipped" then open = true end
				end
			end
			if type(any) == "table" then any.psDone = not open end
		end
	else
		for _, goal in ipairs(v.goals) do
			if goal.status ~= "na" and not goal.folded then list[#list + 1] = goal end
		end
	end
	return list
end

local function showLines(r, n, more)
	for j = 1, #r.G do
		r.G[j].Icon:SetShown(j <= n)
		r.G[j].Text:SetShown(j <= n)
		r.G[j].Unskip:SetShown(j <= n and r.G[j].psUnskip == true)
		r.G[j].Count:SetShown(j <= n and r.G[j].psCnt ~= nil)
	end
	r.psN = n
	if more > 0 then
		if r.More == HIDDEN then
			r.More = T(r, "small", "textMuted")
			r.More:SetJustifyH("LEFT")
		end
		r.More:SetText(string.format(L["+%d more"], more))
	end
	r.More:SetShown(more > 0)
end

-- Paint card r from step i's view v. -> a key of what it says
local function fillRow(r, v, i, live, at)
	local E = ns.Engine
	local gone = v.status == "done" or v.status == "skipped" or v.skipped == true
	r.psIndex, r.psRun = i, nil
	r.psSummary = UI.StepSummary(v)
	-- A finished step (not the one on screen) is one muted line. One that
	-- holds a skip of the player's (a quest skipped, an optional goal passed
	-- on) shows those lines alone under it, each with its Unskip, and no tick.
	local function mySkip(goal)
		if goal.psPerson or goal.status == "done" then return false end
		return goal.dismissed or (goal.quest and E.IsQuestSkipped and E.IsQuestSkipped(goal.quest)) or false
	end
	local list = entries(v)
	local held = false
	for _, goal in ipairs(list) do
		if mySkip(goal) then held = true break end
	end
	-- A step the player skipped is never folded: its title (an untitled
	-- step's first goal), then one line that says the player skipped it, the
	-- skip glyph in the accent and its Unskip. Steps skipped for the player
	-- (fillSkipped: the guide's call) read "Skipped for you", muted, with no
	-- Unskip: the two are never drawn alike. A step the route passed (the
	-- view's `passed`, #4158) is not folded either: one muted line that says
	-- why ("Not for you: …"), with no Unskip, but for one whose condition
	-- holds now (`passedHeld`): its Unskip brings it back.
	local passed = v.passed and i ~= live and v.passed or nil
	local back = passed and v.passedHeld == true
	local mine = v.skipped == true and not passed and i ~= live
	local only = gone and i ~= at and held and not mine and not passed
	local one = gone and i ~= at and not held and not mine and not passed
	r.psOne = one
	local no = UI.StepNo(i)
	-- An untitled step is named by its first goal (UI.StepSummary), as its
	-- tooltip is; "Step N" only when it has none.
	local plain = r.psSummary ~= "" and UI.PlainGoalText({ text = r.psSummary }) or nil
	local title = (v.title and v.title ~= "") and v.title or plain or string.format(L["Step %d"], no)
	-- The group mark (UI.StepMark, #3580) after the number, so a long title's
	-- cut never takes it; its reason leads the card's tooltip.
	local guide = E.GetGuide and E.GetGuide()
	local mark, reason = UI.StepMark(v, guide and guide.steps and guide.steps[i])
	r.Tab:SetText(no .. " \194\183 " .. (mark and (UI.StepMarkGlyph(mark) .. " ") or "") .. title)
	W.Color(r.Tab, gone and "textMuted" or (i == live and "accent" or "textMuted"))
	if i == live and not one and r.Live == HIDDEN then
		r.Live = T(r, "caption", "accent")
		r.Live:SetText(ns.Upper(L["Live"]))
		r.Live:SetPoint("TOPRIGHT", r, "TOPRIGHT", -PX, -PT)
	end
	r.Live:SetShown(i == live and not one)
	local why = {}
	if mark then why[1] = { UI.StepMarkGlyph(mark) .. " " .. reason, Theme.TipColor(mark == "group" and "warning" or "textDim") } end
	r.psWhy = why
	for _, g in ipairs(r.G) do
		if g.Unskip ~= HIDDEN then g.Unskip.psFix = nil end
	end
	local n, more, key = 0, 0, { (mine or back) and "unskip" or "" }
	-- A profession guide's gathering step is one line, its action in its title's words with the count and what it
	-- yields as its icon (as the step card's action row: KindCraft's GatherTitle and GatherItem), never a title over a
	-- "Raise Mining to 230" saying it again: the number alone heads the card. So is any of its steps with one goal
	-- line ("Go to a forge" over "Go to Forge"), as the step card says it once.
	local KC = ns.KindCraft
	local gather = E.GuideKind and E.GuideKind() == "profession" and KC and KC.GatherTitle and KC.GatherTitle(v) or nil
	local lone = gather and #list == 1 and not list[1].psPerson and not (mine or back) and not only
	local prof = E.GuideKind and E.GuideKind() == "profession"
	local titled = false
	-- A paired gathering step's (Herbalism + Mining) skill goals share their areas: the first one's line names both.
	local pairOf
	-- A first goal that says the title draws no line, as on the step card,
	-- unless it is the player's skip: that line carries its Unskip.
	local said = false
	if mine then
		n = 1
		local g = line(r, 1)
		g.Icon:SetTexture(Theme.Media("skip"))
		W.Color(g.Icon, "accent")
		g.Text:SetText(L["You skipped this step."])
		W.Color(g.Text, "textMuted")
		key[1] = "unskip"
	elseif passed then
		n = 1
		local g = line(r, 1)
		g.psUnskip = nil
		g.Icon:SetTexture(Theme.Media("skip"))
		W.Color(g.Icon, "textMuted")
		g.Text:SetText(passed)
		W.Color(g.Text, "textMuted")
		key[1] = passed .. (back and "|unskip" or "")
	end
	if one then
		for _, goal in ipairs(list) do
			if not goal.psPerson and goal.status == "skipped" and goal.unavailableText then
				local qskip = goal.quest and E.IsQuestSkipped and E.IsQuestSkipped(goal.quest) or false
				if not (qskip or goal.dismissed or v.skipped == true) then
					why[#why + 1] = { UI.PlainGoalText(UI.ReadingGoal(v, goal)) .. ": " .. goal.unavailableText, Theme.TipColor("textDim") }
				end
			end
		end
	end
	for _, goal in ipairs((one or mine or passed) and {} or list) do
		if only and not mySkip(goal) then
			-- Folded: only the player's skips show.
		elseif n >= MAX_LINES then
			more = more + 1
		elseif goal.psPerson then
			n = n + 1
			local g, grp = line(r, n), goal.psPerson
			g.psUnskip = nil
			local name = UI.GroupName(v, grp)
			g.Icon:SetTexture(goal.psDone and Theme.Media("check") or Theme.VerbIcon(GROUP_VERB[grp.kind]))
			W.Color(g.Icon, goal.psDone and "success" or (gone and "textMuted" or "textDim"), (goal.psDone and gone) and 0.6 or 1)
			local text = (gone or goal.psDone) and name or ("|c" .. Theme.Hex(grp.kind) .. name .. "|r")
			if grp.kind == "npc" then text = L["Talk to"] .. " " .. text end
			g.Text:SetText(text)
			W.Color(g.Text, (gone or goal.psDone) and "textMuted" or "text")
			key[n] = text
		elseif n == 0 and not said and not only and not mine and not mySkip(goal) and not UI.GoalProgress(goal)
			and not UI.GoalBar(goal) and UI.PlainGoalText(UI.ReadingGoal(v, goal)) == title then
			said = true
		elseif pairOf and goal.t == "skill" and guide and guide.steps[i] and (guide.steps[i].goals[goal.index] or {}).candidates == pairOf then
			-- The other skill goal of a paired gathering step: said by the first one's line (KC.GatherAction).
		else
			n = n + 1
			goal = UI.ReadingGoal(v, goal)
			local g = line(r, n)
			local done = goal.status == "done"
			local off = gone or done or goal.status == "skipped" or goal.dismissed
			-- The player's own skip (the quest, the optional goal, or the step):
			-- the skip glyph in the accent, so it reads apart from a step done.
			-- A goal the guide leaves out itself (another quest first, closed,
			-- grey) keeps its muted glyph, its reason in the card's tooltip.
			local qskip = not done and goal.quest and E.IsQuestSkipped and E.IsQuestSkipped(goal.quest) or false
			local skip = not done and (qskip or goal.dismissed or v.skipped == true)
			if goal.status == "skipped" and not skip and goal.unavailableText then
				why[#why + 1] = { UI.PlainGoalText(goal) .. ": " .. goal.unavailableText, Theme.TipColor("textDim") }
			end
			g.Icon:SetTexture(done and Theme.Media("check") or (skip and Theme.Media("skip")) or Theme.VerbIcon(goal.t))
			W.Color(g.Icon, done and "success" or (skip and "accent" or (off and "textMuted" or "textDim")), (done and gone) and 0.6 or 1)
			if qskip then
				local u = ensureUnskip(r, g)
				u.psQuest, u.psStep = goal.quest, nil
			elseif g.Unskip ~= HIDDEN then
				g.Unskip.psQuest, g.Unskip.psStep = nil, nil
			end
			g.psUnskip = qskip and true or nil
			local text = (gone and not done) and UI.PlainGoalText(goal) or UI.GoalLine(goal, nil, nil, prof)
			if gather and goal.t == "skill" and not titled then
				titled = true
				-- The line keeps its "until 155" and no count (the step card's row says "20/155" instead), a Skinning
				-- step's naming its beasts (KC.GatherAction) where they are known; a paired step's two actions and its
				-- target each after a dot ("Gather Peacebloom and Silverleaf · Mine Copper · until 50").
				local compiled = guide and guide.steps and guide.steps[i] and guide.steps[i].goals[goal.index]
				pairOf = compiled and compiled.candidates and KC.Mates and KC.Mates(v, compiled) and compiled.candidates or nil
				local _, _, base = KC.GatherTitle(v)
				local action, rest = KC.GatherAction(v, compiled), gather:sub(#base + 1)
				local words = action .. rest
				if pairOf and rest:match("^%s+%S") then words = L["%s · %s"]:format(action, (rest:gsub("^%s+", ""))) end
				text = (gone and not done) and words or UI.GoalLine(setmetatable({ text = words, subjectKind = false, progress = false }, { __index = goal }))
				local item = not (done or skip) and KC.GatherItem(v, compiled)
				local art = item and ns.Compat.ItemIcon and ns.Compat.ItemIcon(item)
				if art then
					UI.SetArtOrGlyph(g.Icon, art)
					if off then g.Icon:SetVertexColor(1, 1, 1, 0.6) end
					g.psArt = true
				end
			elseif lone and not titled and not skip then
				titled = true
				text = (gone and not done) and gather or UI.GoalLine(setmetatable({ text = gather, subjectKind = false }, { __index = goal }), nil, nil, prof)
			end
			-- A profession guide's count in its column (none once done: the tick says it).
			local cnt = prof and not (done or skip or gone) and goal.progress ~= false and UI.GoalProgress(goal) or nil
			g.psCnt = cnt
			if cnt then
				if g.Count == HIDDEN then
					g.Count = T(r, "label", "textDim")
					g.Count:SetJustifyH("RIGHT")
				end
				g.Count:SetText(cnt)
			end
			g.Text:SetText(text)
			key[n] = text .. (qskip and "|unskip" or "") .. (cnt or "")
		end
	end
	-- A step without goals: its summary under its first verb (none when the
	-- title already says its one goal).
	if n == 0 and not said and not one then
		n = 1
		local g = line(r, 1)
		g.psUnskip = nil
		g.Icon:SetTexture(Theme.VerbIcon(UI.FirstVerb(v)))
		W.Color(g.Icon, gone and "textMuted" or "textDim")
		g.Text:SetText(r.psSummary)
		W.Color(g.Text, gone and "textMuted" or "text")
		key[1] = r.psSummary
	end
	if one then n, more, key = 0, 0, { "one" } end
	-- What the route leaves out of this step (#2634, Engine.LeftOutHere with
	-- `alone`): one muted line, the quests and why in the card's tooltip.
	-- A skipped prerequisite also gets its undo, even on a folded card (#4505).
	local readOut = not one or v.status == "skipped"
	if not readOut then
		for _, goal in ipairs(v.goals) do
			if goal.skippedWith then readOut = true break end
		end
	end
	local out = readOut and not only and not mine and not passed and E.LeftOutHere and E.LeftOutHere(i, true) or nil
	r.psOut = out and #out > 0 and out or nil
	if r.psOut and not one then
		n = n + 1
		local g = line(r, n)
		g.psUnskip = nil
		g.Icon:SetTexture(Theme.Media("skip"))
		W.Color(g.Icon, "textMuted")
		g.Text:SetText(string.format(L["%d left out here"], #out))
		W.Color(g.Text, "textMuted")
		key[#key + 1] = "out" .. #out
	end
	local roots = {}
	for _, o in ipairs(r.psOut or {}) do
		local fix = o.fix
		if fix and fix.kind == "unskip" and not roots[fix.quest] then
			roots[fix.quest] = true
			r.psOne = false
			n = n + 1
			local g = line(r, n)
			g.psUnskip = true
			ensureUnskip(r, g).psFix = fix
			g.Icon:SetTexture(Theme.Media("skip"))
			W.Color(g.Icon, "textMuted")
			g.Text:SetText(o.text)
			W.Color(g.Text, "textMuted")
			key[#key + 1] = o.text .. "|unskip"
		end
	end
	-- A card whose title its line says heads it with its number alone, in a column on that line (layout).
	r.psNumCol = (titled and not one and not mark) or nil
	if titled and not one then
		r.Tab:SetText(no .. (mark and (" \194\183 " .. UI.StepMarkGlyph(mark)) or ""))
		key[#key + 1] = "titled"
	end
	-- The step's Unskip on its line.
	if (mine or back) and n > 0 then
		local g = r.G[1]
		g.psUnskip = true
		local u = ensureUnskip(r, g)
		u.psQuest, u.psStep = nil, i
	end
	showLines(r, n, more)
	r.Tick:SetShown(v.status == "done" and not held and not mine)
	r.Mark:SetShown(i == live)
	r.View:SetShown(i == at)
	r:Show()
	-- The skill range this card starts (Fill sets psHead: the step's section
	-- when the card before it is under another one).
	local head = r.psHead
	if head and r.Head == HIDDEN then
		r.Head = T(r, "caption", "textMuted")
		r.Head:SetJustifyH("LEFT")
		r.Head:SetWordWrap(false)
		r.Head:SetMaxLines(1)
	end
	r.Head:SetShown(head ~= nil)
	if head then
		r.Head:SetText(head.title)
		W.Color(r.Head, head.state == "current" and "accent" or "textMuted")
		key[#key + 1] = head.title .. "|" .. head.state
	end
	key[#key + 1] = more
	key[#key + 1] = r.Tab:GetText() .. (i == live and "|live" or "")
	return table.concat(key, "\n")
end

-- Paint card r for a run of steps that keep their numbers but do not apply
-- now (`run`: first, last, steps = { "N · title" }, whys = { reason, ... }
-- in order, each once). -> a key of what it says
local function fillSkipped(r, run)
	r.psIndex, r.psRun, r.psOne, r.psHead, r.psWhy = nil, run, false, nil, nil
	r.psNumCol, r.psOut = nil, nil
	local nums = run.first == run.last and tostring(run.first) or (run.first .. "\226\128\147" .. run.last)
	r.Tab:SetText(nums .. " \194\183 " .. L["Skipped for you"])
	W.Color(r.Tab, "textMuted")
	r.psSummary = #run.steps == 1 and L["This step does not apply to you now"] or string.format(L["These %d steps do not apply to you now"], #run.steps)
	r.Live:Hide()
	r.Head:Hide()
	local n, more, key = 0, 0, { r.Tab:GetText() }
	for _, why in ipairs(run.whys) do
		if n >= MAX_LINES then
			more = more + 1
		else
			n = n + 1
			local g = line(r, n)
			g.psUnskip = nil
			g.Icon:SetTexture(Theme.Media("skip"))
			W.Color(g.Icon, "textMuted")
			g.Text:SetText(why)
			W.Color(g.Text, "textMuted")
			key[#key + 1] = why
		end
	end
	showLines(r, n, more)
	r.Tick:Hide()
	r.Mark:Hide()
	r.View:Hide()
	r:Show()
	return table.concat(key, "\n")
end

-- The quests the character skipped (Engine.SkipQuest), as one key: a skip or
-- an unskip made anywhere (the quest log, a slash command) redraws the list.
local function skippedKey()
	local st = ns.CharState and ns.CharState()
	local q = st and st.skippedQuests
	if type(q) ~= "table" then return "" end
	local ids = {}
	for id in pairs(q) do ids[#ids + 1] = id end
	table.sort(ids)
	return table.concat(ids, ",")
end

-- Keep a button on the same step while it stays in sight. Once it leaves,
-- the button (including any Unskip links) is available to another card.
local function release(r)
	if not r.psCard then return end
	if r.psIndex then SL.rowOf[r.psIndex] = nil end
	r.psCard.frame = nil
	r.psCard, r.psIndex, r.psRun, r.psOut, r.psHead = nil, nil, nil, nil, nil
	r:Hide()
	for _, g in ipairs(r.G) do
		local u = g.Unskip
		if u ~= HIDDEN then u.psFix, u.psQuest, u.psStep = nil, nil, nil end
	end
end

-- A card not yet in view counts as a title and one line. Replace that
-- estimate with the wrapped height when the card first comes into view.
local function offsets()
	local y = GAP
	for _, c in ipairs(SL.cards) do
		c.top = y
		SL.top[c.step or c.run.index] = y
		local h = c.height or (c.frame and c.frame:GetHeight()) or PT + TAB_H + 3 + GLYPH + PB
		y = y + (c.head and HEAD_H or 0) + h + GAP
	end
	SL.H = y
end

-- StepGate already tells us which steps apply. Only a failed gate needs
-- its view here, to group the skipped steps and collect their reasons.
function SL.Fill()
	local E = ns.Engine
	local guide = E and E.GetGuide and E.GetGuide()
	if not (SL.scroll and guide and E.GetStepCount and E.GetStepView) then return end
	local count, at, live = E.GetStepCount(), E.GetStepIndex and E.GetStepIndex(), E.GetLiveStep and E.GetLiveStep()
	local done, total = 0, 0
	if E.GetProgress then done, total = E.GetProgress() end
	local gates = {}
	for i = 1, E.StepGate and count or 0 do gates[i] = E.StepGate(i) or "" end
	local names = ns.Names and ns.Names.revision or 0
	-- Skip grey quests and the level change what a card says is left out (Engine.LeftOutHere).
	local level = (ns.Compat.GetPlayerInfo() or {}).level or 0
	local sig = table.concat({ guide.id or "", count, live or 0, done or 0, total or 0, names, table.concat(gates, ","),
		ns.Get("behavior.skipGrey") and 1 or 0, level, skippedKey() }, "|")
	if sig == SL.sig then
		local prevAt = SL.at
		SL.at = at
		local seen
		for k = 1, 3 do
			local i = k == 1 and live or (k == 2 and prevAt) or at
			if i and (not seen or not seen[i]) then
				seen = seen or {}
				seen[i] = true
				local r = SL.rowOf and SL.rowOf[i]
				local v = r and E.GetStepView(i)
				if v then
					local key = fillRow(r, v, i, live, at)
					if key ~= r.psKey then r.psKey, r.psMeasure = key, true end
				end
			end
		end
		return
	end
	SL.sig, SL.at, SL.live, SL.lsig = sig, at, live, nil
	local previous = SL.rowOf
	local cards, last, run = {}
	SL.cards, SL.rowOf, SL.top = cards, {}, {}
	for _, r in ipairs(SL.rows) do release(r) end
	-- A run of steps that keep their number but do not apply now becomes one
	-- card, drawn before the next step shown (or at the end).
	local function flush()
		if not run then return end
		cards[#cards + 1] = { run = run }
		run = nil
	end
	for i = 1, count do
		local hidden = UI.StepHidden(i)
		local v = not hidden and gates[i] ~= "" and E.GetStepView(i)
		if not hidden and (gates[i] == "" or (v and v.status ~= "na")) then
			flush()
			local sec = E.GetSection and E.GetSection(i)
			cards[#cards + 1] = { step = i, head = sec and sec.index ~= last and sec or nil }
			last = sec and sec.index or nil
		elseif v and v.why then
			local no = UI.StepNo(i)
			run = run or { index = i, first = no, steps = {}, whys = {}, seen = {} }
			run.last = no
			run.steps[#run.steps + 1] = no .. " \194\183 " .. ((v.title and v.title ~= "") and v.title or string.format(L["Step %d"], no))
			if not run.seen[v.why] then run.seen[v.why] = true; run.whys[#run.whys + 1] = v.why end
		elseif v then
			-- A step that does not apply and says no why (Own.gone) ends the run:
			-- its numbers stay true to the steps it names.
			flush()
		end
	end
	flush()
	SL.n = #cards
	-- Gamepad focus follows the button. Reserve it for the same step across
	-- a refresh and use its last height until the new text is measured.
	if previous and not SL.opened and SL.n > SMALL_LIST then
		for _, c in ipairs(cards) do
			local r = previous[c.step]
			if r then c.frame, r.psCard = r, c end
		end
	end
	offsets()
end

local function measure(r, width)
	local textX = PX + GLYPH + 6
	local tw = max(40, width - IN * 2 - textX - PX)
	if r.psHead then
		r.Head:SetWidth(max(40, width - IN * 2 - PX))
		r.Head:ClearAllPoints()
		r.Head:SetPoint("BOTTOMLEFT", r, "TOPLEFT", 2, 3)
	end
	-- A card headed by its number alone (r.psNumCol) sets it in a 24-wide column on its first line.
	local nc = (r.psNumCol and r.psN > 0) and 24 or 0
	r.Tab:SetWidth(nc > 0 and nc or max(40, width - IN * 2 - PX * 2 - 34))
	r.Tab:ClearAllPoints()
	r.Tab:SetPoint("TOPLEFT", r, "TOPLEFT", PX, -(r.psOne and PT - 3 or PT))
	r.Tick:ClearAllPoints()
	r.Tick:SetPoint("TOPRIGHT", r, "TOPRIGHT", -PX, -(r.psOne and PT - 2 or PT))
	local ly = nc > 0 and PT or (PT + TAB_H + 3)
	for j = 1, r.psN do
		local g = r.G[j]
		local lw = g.Unskip:IsShown() and g.Unskip:GetWidth() + 8 or 0
		-- On the number's line, the card's own marks at the right (now, done) keep their room.
		if j == 1 and nc > 0 then
			if r.Live:IsShown() then lw = lw + math.ceil(r.Live:GetWidth()) + 6 end
			if r.Tick:IsShown() then lw = lw + math.ceil(r.Tick:GetWidth()) + 6 end
		end
		if g.Count:IsShown() then
			g.Count:ClearAllPoints()
			g.Count:SetPoint("TOPRIGHT", r, "TOPRIGHT", -(PX + lw), -ly)
			lw = lw + math.ceil(g.Count:GetUnboundedStringWidth()) + 8
		end
		g.Text:SetWidth(max(40, tw - lw - nc))
		g.Text:ClearAllPoints()
		g.Text:SetPoint("TOPLEFT", r, "TOPLEFT", textX + nc, -ly)
		local lh = g.Text:GetLineHeight()
		if g.Unskip ~= HIDDEN then
			g.Unskip:ClearAllPoints()
			g.Unskip:SetPoint("TOPRIGHT", r, "TOPRIGHT", -PX, -ly + 1)
			g.Unskip:SetHeight(lh + 2)
		end
		g.Icon:ClearAllPoints()
		g.Icon:SetPoint("TOPLEFT", r, "TOPLEFT", PX + nc, -(ly + floor(max(0, (lh - GLYPH) / 2) + 0.5)))
		ly = ly + max(lh, floor(g.Text:GetStringHeight() + 0.5)) + LINE_GAP
	end
	if r.More:IsShown() then
		r.More:ClearAllPoints()
		r.More:SetPoint("TOPLEFT", r, "TOPLEFT", textX + nc, -ly)
		ly = ly + floor(r.More:GetStringHeight() + 0.5) + LINE_GAP
	end
	local h = r.psOne and ONE_H or (r.psN == 0 and PT + TAB_H + PB or (ly - LINE_GAP + PB))
	r:SetHeight(h)
	r.Card:SetShown(not transparent())
	return h
end

-- First use of a card on this pass: borrow a free button, then fill it
-- from the current view. Never keep a step view across scroll events.
local function bind(c, width)
	local r = c.frame
	if not r or not c.height then
		r = r or row()
		r.psCard, c.frame, r.psHead = c, r, c.head
		if c.step then
			SL.rowOf[c.step] = r
			r.psKey = fillRow(r, ns.Engine.GetStepView(c.step), c.step, SL.live, SL.at)
		else
			r.psKey = fillSkipped(r, c.run)
		end
		r.psMeasure = true
	end
	if r.psMeasure then
		local h = measure(r, width)
		if h ~= c.height then c.height, SL.dirty = h, true end
		r.psMeasure = nil
	end
	return c.height + (c.head and HEAD_H or 0) + GAP
end

-- The card at an offset, including its heading and leading gap.
local function cardAt(y)
	local lo, hi = 1, SL.n
	while lo < hi do
		local mid = floor((lo + hi + 1) / 2)
		if SL.cards[mid].top - GAP <= y then lo = mid else hi = mid - 1 end
	end
	return lo
end

-- Keep the top card fixed as estimates above it become exact. At the end
-- work back from the last card so a jump to the bottom always reaches it.
local function window(y, view, bottom)
	local cards, n = SL.cards, SL.n
	if n == 0 then return 0 end
	if bottom then y = max(0, SL.H - view) end
	local anchor = cardAt(y)
	local delta = y - (cards[anchor].top - GAP)
	local first = max(1, anchor - 1)
	local last = bottom and n or min(n, cardAt(y + view) + 1)
	-- Tiny lists fit in the pool and need no recycling.
	if n <= SMALL_LIST then first, last = 1, n end
	for _, r in ipairs(SL.rows) do
		local c = r.psCard
		if c and (c.top < cards[first].top or c.top > cards[last].top) then release(r) end
	end
	local height, above = 0, 0
	for i = first, last do
		local h = bind(cards[i], SL.width)
		if i < anchor then above = above + h else height = height + h end
	end
	while last < n and height < view + delta do
		last = last + 1
		height = height + bind(cards[last], SL.width)
	end
	while last == n and first > 1 and height + above < view do
		first = first - 1
		above = above + bind(cards[first], SL.width)
	end
	if SL.dirty then offsets(); SL.dirty = nil end
	for i = first, last do
		local c = cards[i]
		local r = c.frame
		local top = c.top + (c.head and HEAD_H or 0)
		if r.psTop ~= top then
			r.psTop = top
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", SL.scroll.Child, "TOPLEFT", IN, -top)
			r:SetPoint("TOPRIGHT", SL.scroll.Child, "TOPRIGHT", -IN, -top)
		end
	end
	return max(0, min(SL.H - view, bottom and SL.H or cards[anchor].top - GAP + delta))
end

local function onScroll(sc, y, range)
	if not SL.open then return end
	local offset = window(y, sc.psView, range > 0 and y >= range)
	if sc.psContent ~= SL.H or offset ~= y then
		sc.psOnScroll = nil
		W.SetScrollContent(sc, SL.H, sc.psView)
		if offset ~= sc:GetVerticalScroll() then W.ScrollTo(sc, offset) end
		sc.psOnScroll = onScroll
	end
end

function SL.Layout(width, room, least)
	local sc = SL.scroll
	sc.psOnScroll = nil
	-- A quest or name update can rebuild the list after the player has
	-- scrolled. Carry the reading position across by step, not by pixel.
	local y = sc:GetVerticalScroll()
	local pin = not SL.opened and SL.cards[cardAt(y)]
	local bottom = y > 0 and y >= (sc.psContent or 0) - (sc.psView or 0)
	SL.Fill()
	local first = SL.rows[1] and SL.rows[1].G[1]
	local lsig = table.concat({ width, transparent() and 1 or 0, first and first.Text:GetLineHeight() or 0 }, "|")
	if lsig ~= SL.lsig then
		SL.lsig, SL.width = lsig, width
		sc.Child:SetWidth(width)
		for _, r in ipairs(SL.rows) do r.psMeasure = true end
	end
	local view = max(1, room or SL.H)
	local want = SL.opened and (SL.top[SL.at or 0] or SL.top[SL.live or 0])
	local here = pin and SL.top[pin.step or pin.run.index]
	if here then y = here + (y - pin.top) end
	if want then y = want - GAP end
	local offset = window(SL.wantScroll or y, view, bottom and not (SL.opened or SL.wantScroll))
	if least then view = max(1, min(view, max(least, SL.H))) end
	SL.frame:SetHeight(view)
	W.SetScrollContent(sc, SL.H, view)
	if SL.opened or offset ~= sc:GetVerticalScroll() then
		SL.wantScroll, SL.scrollTries, SL.opened = offset, SL.scrollTries or 0, false
	end
	-- The scroll frame learns its new size a frame later and clamps to the old
	-- range until then: try again until it holds (a few times at most).
	if SL.wantScroll then
		W.ScrollTo(sc, SL.wantScroll)
		SL.scrollTries = SL.scrollTries + 1
		if sc:GetVerticalScroll() >= SL.wantScroll - 1 or SL.scrollTries > 8 then
			SL.wantScroll, SL.scrollTries = nil, nil
		else
			ns.After(0.05, function()
				local G = GF()
				if SL.frame:IsShown() and G and G.Layout then G.Layout() end
			end)
		end
	end
	sc.psOnScroll = onScroll
	return view
end
