-- Which guides use a quest: the installed guides for this character that
-- pick it up, work it or hand it in, wherever the game shows the quest, so
-- a quest can be taken early when passing by, kept for a later guide (the
-- second part of a zone, a dungeon's pick-up guide for its pre-quests) or
-- dropped when none of the guides it is in will be played.
-- Setting qol.questGuides.
--
--   ns.QuestGuides.For(q) -> { { guide = header, roles = bits, open = bool }, ... }
--     the open guides first, then by the guides' first level, then the guide
--     list's order; nil while the
--     index is still being built (it starts itself). roles: ACCEPT, WORK,
--     TURNIN bits (QG.ACCEPT ...). open: a guide tab shows it.
--   ns.QuestGuides.AddLines(tooltip, q) -> true when lines were added
--
-- The index: every guide Guides.List() lists that is for this character
-- (Guides.GuideMatches), its steps and goals filtered by `only` as the route
-- reads them; quest -> guide -> roles. Built a share of a frame at a time
-- (BUDGET ms, Guides.Pace: a large source is compiled in a frame of its own
-- and run in the next) after login and again when guides register or packs
-- change. Each guide is read once a session (its quests and roles kept per
-- guide table: a guide's steps never change once it registered), a deferred
-- guide as its source writes it (Guides.ReadSteps: nothing prepared, nothing
-- kept) and not at all when its source has no quest key. Reading in and
-- preparing every guide's steps after each login and each pack load was a
-- quarter of a second and 26 MB of garbage in the harness.
--
-- Surfaces (post-hooks, as QuestLevels.lua's and KeptFor.lua's, and loaded
-- after them so their text goes first; every write is SetText on an
-- unprotected FontString, a line on a tooltip just shown, or a FontString
-- of Polestar's own):
--   * Quest log rows and tracker titles: a small guide mark after the title
--     (QuestLogQuests_Update, the trackers' UpdateSingle), not where it wraps
--     the title onto another line. In the accent when an open guide uses
--     the quest, dimmed when only other guides do, none when no guide does.
--   * Quest log row tooltip: QuestMapLogTitleButton_OnEnter.
--   * Tracker title: the block's OnEnter (HookScript, once per block): the
--     lines on the tooltip the client shows there, else a tooltip of its own.
--   * Quest details: QuestInfo_Display; the mark after QuestInfoTitleHeader
--     with the lines on hover and click-to-show in Guides when
--     template.elements holds QuestInfo_ShowTitle, and a section under the
--     last element.
--   * Gossip and greeting quest buttons: the mark after the title and the
--     lines on hover (GossipAvailableQuestButtonMixin / GossipActiveQuestButtonMixin
--     Setup, QuestFrameGreetingPanel's OnShow).
--   Parchment surfaces (gossip, greeting, parchment quest details) use a
--   larger (16 px), high-contrast mark (deep sapphire for open guides, dark
--   warm umber for other guides) and matching section colours so they read
--   against the light parchment background.
-- Off while Polestar is hidden and with the gamepad interface (QuestLevels.lua's reasons).

local ADDON, ns = ...

local L = ns.L
local readable = ns.Compat.Readable
local type, pairs, ipairs, select, format, max, min = type, pairs, ipairs, select, string.format, math.max, math.min

local QG = {}
ns.QuestGuides = QG

QG.ACCEPT, QG.WORK, QG.TURNIN = 1, 2, 4

local BUDGET = 4 -- ms of index building per frame
local MARK_PATH = "Interface\\AddOns\\Polestar\\Media\\UI\\guides"

---------------------------------------------------------------------------
-- The index
---------------------------------------------------------------------------

local index -- quest -> { [guideId] = roles }
local headerOf = {} -- guide id -> header, in list order (rank)
local rankOf = {}
local building -- coroutine while building
local redrawWanted = false -- redraw the marks once the index is built
local redraw -- below

-- guide table -> { [quest] = roles } for the character `scannedFor` names
-- (what `only` reads: race, class, faction); weak, so a guide registered
-- again (a new table) is read again.
local scanned = setmetatable({}, { __mode = "k" })
local scannedFor
local NONE = {}

-- A deferred guide's source without a `quest =` key (the compiler's way of
-- writing it: tools/lib/dsl/emit.js) has no goal with a quest.
local MARKS = { "quest =", "quest=" }

-- A guide's steps (Guides.ReadSteps) -> { [quest] = roles }.
local function scan(G, steps, player)
	local found = {}
	local function applies(only) return not G.Matches or G.Matches(only, player) end
	for _, step in ipairs(type(steps) == "table" and steps or NONE) do
		if applies(step.only) and type(step.goals) == "table" then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				if type(q) == "number" and applies(goal.only) then
					local bit = goal.t == "accept" and QG.ACCEPT or goal.t == "turnin" and QG.TURNIN or QG.WORK
					local had = found[q] or 0
					if had % (bit * 2) < bit then found[q] = had + bit end
				end
			end
		end
	end
	return found
end

local function build()
	local G, C = ns.Guides, ns.Compat
	local player = C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local who = tostring(player.race) .. "|" .. tostring(player.class) .. "|" .. tostring(player.faction)
	if who ~= scannedFor then
		scanned = setmetatable({}, { __mode = "k" })
		scannedFor = who
	end
	local into, headers, ranks = {}, {}, {}
	local pace = G.Pace(BUDGET)
	for i, h in ipairs(G.List()) do
		if not G.GuideMatches or G.GuideMatches(h, player) then
			headers[h.id], ranks[h.id] = h, i
			local def = G.Get(h.id)
			local found = def and scanned[def]
			if def and not found then
				-- Read outside the pcall: the pace yields there (a yield can't
				-- cross a pcall).
				local ok, got = pcall(scan, G, G.ReadSteps(def, MARKS, pace), player)
				if ok then
					found = got
					scanned[def] = got
				elseif ns.NoteError then
					ns.NoteError(got)
				end
			end
			for q, roles in pairs(found or NONE) do
				local byGuide = into[q]
				if not byGuide then
					byGuide = {}
					into[q] = byGuide
				end
				byGuide[h.id] = roles
			end
			pace()
		end
	end
	index, headerOf, rankOf = into, headers, ranks
end

local function step()
	if not building then return end
	local ok, err = coroutine.resume(building)
	if not ok then
		building = nil
		if ns.NoteError then ns.NoteError(err) end
		return
	end
	if coroutine.status(building) == "dead" then
		building = nil
		if redrawWanted then
			redrawWanted = false
			local ok2, err2 = pcall(redraw)
			if not ok2 and ns.NoteError then ns.NoteError(err2) end
		end
		return
	end
	if C_Timer and C_Timer.After then ns.After(0, step) end
end

function QG.Rebuild()
	building = coroutine.create(build)
	if C_Timer and C_Timer.After then ns.After(0, step) else
		while building do step() end
	end
end

function QG.Ready() return index ~= nil and building == nil end

-- Synchronously, for tests and slash commands.
function QG.BuildNow()
	building = coroutine.create(build)
	while building do
		local ok, err = coroutine.resume(building)
		if not ok or coroutine.status(building) == "dead" then
			building = nil
			if not ok then error(err) end
		end
	end
end

local function levelOf(h)
	local lo = ns.Guides.Levels and ns.Guides.Levels(h)
	return lo or h.minLevel or 0
end

function QG.For(q)
	q = readable(q)
	if type(q) ~= "number" then return nil end
	if not index then
		if not building then QG.Rebuild() end
		return nil
	end
	local byGuide = index[q]
	if not byGuide then return {} end
	local E = ns.Engine
	local tabs = E and E.TabIds and E.TabIds() or {}
	local out = {}
	for id, roles in pairs(byGuide) do
		local h = headerOf[id]
		if h then out[#out + 1] = { guide = h, roles = roles, open = tabs[id] and true or false } end
	end
	table.sort(out, function(a, b)
		if a.open ~= b.open then return a.open end
		local la, lb = levelOf(a.guide), levelOf(b.guide)
		if la ~= lb then return la < lb end
		return (rankOf[a.guide.id] or 0) < (rankOf[b.guide.id] or 0)
	end)
	return out
end

---------------------------------------------------------------------------
-- Text
---------------------------------------------------------------------------

local function has(roles, bit) return roles % (bit * 2) >= bit end

local function rolesText(roles)
	local parts = {}
	if has(roles, QG.ACCEPT) then parts[#parts + 1] = L["picks up"] end
	if has(roles, QG.WORK) then parts[#parts + 1] = L["works"] end
	if has(roles, QG.TURNIN) then parts[#parts + 1] = L["hands in"] end
	return table.concat(parts, ", ")
end

-- The label of each entry of a For list, as the lines name it: the guide's
-- label, with its pack's title when another guide of that label is from
-- another pack. Entries whose line would read the same as an earlier one's
-- (label, roles, open) are dropped: the list as shown.
local function shown(list)
	local G = ns.Guides
	local byLabel, out, seen = {}, {}, {}
	for _, e in ipairs(list) do
		local label = ns.UI.GuideLabel(e.guide)
		local packs = byLabel[label]
		if not packs then
			packs = {}
			byLabel[label] = packs
		end
		packs[e.guide.pack or ""] = true
		e.label = label
	end
	for _, e in ipairs(list) do
		local packs, n = byLabel[e.label], 0
		for _ in pairs(packs) do n = n + 1 end
		local label = e.label
		local p = n > 1 and G.Pack and G.Pack(e.guide.pack)
		if p and p.title then label = label .. " \194\183 " .. p.title end
		local key = label .. "|" .. e.roles .. "|" .. tostring(e.open)
		if not seen[key] then
			seen[key] = true
			out[#out + 1] = { guide = e.guide, roles = e.roles, open = e.open, label = label }
		end
	end
	return out
end
QG.Shown = shown

local enabled = false

local function wanted()
	return not (ns.LiteMode and ns.LiteMode()) and ns.Get("qol.questGuides") and not ns.Hidden() and true or false
end

local PARCHMENT_OPEN = { 0.08, 0.30, 0.68 } -- deep sapphire: crisp on light parchment
local PARCHMENT_OTHER = { 0.29, 0.25, 0.21 } -- dark warm umber: readable on parchment, secondary to open
local PARCHMENT_OPEN_HEX = "ff144dae"
local PARCHMENT_OTHER_HEX = "ff4a3f35"

local function markTexture(r, g, b, size)
	size = size or 12
	return format("|T%s:%d:%d:0:0:64:64:0:64:0:64:%d:%d:%d|t", MARK_PATH, size, size, r * 255, g * 255, b * 255)
end

-- Keep the roles under the guide's name so they don't widen the tooltip.
-- Open guides come first, marked and in the accent; the others are muted.
-- Two lines a guide, so at most TIP_GUIDES of them and "+N more": a quest
-- in many guides must not make the tooltip taller than the screen.
local TIP_GUIDES = 4
function QG.AddLines(tip, q)
	if not (enabled and tip) then return false end
	local list = QG.For(q)
	if not list or #list == 0 then return false end
	local T = ns.Theme
	local ar, ag, ab = T.Color("accent")
	local tr, tg, tb = T.Color("text")
	local mr, mg, mb = T.Color("textMuted")
	tip:AddLine(" ")
	tip:AddLine(L["Polestar guides"], ar, ag, ab)
	local rows = shown(list)
	for i = 1, min(#rows, TIP_GUIDES) do
		local e = rows[i]
		local roles = "  " .. rolesText(e.roles)
		if e.open then
			tip:AddLine(markTexture(ar, ag, ab) .. " " .. e.label, ar, ag, ab, true)
			tip:AddLine(roles, tr, tg, tb, true)
		else
			tip:AddLine(e.label, mr, mg, mb, true)
			tip:AddLine(roles, mr, mg, mb, true)
		end
	end
	if #rows > TIP_GUIDES then tip:AddLine(format(L["+%d more"], #rows - TIP_GUIDES), mr, mg, mb) end
	return true
end

-- The mark after a title: accent when an open guide uses the quest, dimmed
-- when only others do; nil when none does (or the index is not ready).
-- Parchment surfaces use high-contrast dark tones and a larger size.
local function markFor(q, parchment, size)
	local list = QG.For(q)
	if not list or #list == 0 then return nil end
	local open = false
	for _, e in ipairs(list) do if e.open then open = true break end end
	local r, g, b
	if parchment then
		local c = open and PARCHMENT_OPEN or PARCHMENT_OTHER
		r, g, b = c[1], c[2], c[3]
	else
		r, g, b = ns.Theme.Color(open and "accent" or "textDim")
	end
	return " " .. markTexture(r, g, b, size)
end
QG.MarkFor = markFor

---------------------------------------------------------------------------
-- Title marks (log, tracker, gossip, greeting, detail)
---------------------------------------------------------------------------

local KIND_FIXED = 1 -- log and tracker: dark ground, 12 px, never wrap
local KIND_GOSSIP = 2 -- gossip button: parchment, 16 px, Resize() after
local KIND_GREETING = 3 -- greeting button: parchment, 16 px, height from text after
local KIND_DETAIL = 4 -- QuestInfoTitleHeader on parchment: 16 px, flows
local KIND_DETAIL_DARK = 5 -- QuestInfoTitleHeader on non-parchment material: 16 px, flows

local weak = { __mode = "k" }
local questOf = setmetatable({}, weak) -- obj -> quest of the title drawn last
local kindOf = setmetatable({}, weak) -- obj -> KIND_*
local origText = setmetatable({}, weak)
local ourText = setmetatable({}, weak)

local function measureOf(obj)
	if obj.GetNumLines then return obj end
	return obj.GetFontString and obj:GetFontString()
end

local function relayout(obj, kind)
	if kind == KIND_GOSSIP then
		if obj.Resize then obj:Resize() end
	elseif kind == KIND_GREETING then
		local icon = obj.Icon
		obj:SetHeight(max((obj:GetTextHeight() or 0) + 2, icon and icon:GetHeight() or 0))
	end
end

local function apply(obj)
	local q = questOf[obj]
	if not q then return end
	local text = readable(obj:GetText())
	if type(text) ~= "string" or text == "" or text == ourText[obj] then return end
	local kind = kindOf[obj] or KIND_FIXED
	local parchment = kind == KIND_GOSSIP or kind == KIND_GREETING or kind == KIND_DETAIL
	local size = kind == KIND_FIXED and 12 or 16
	local mark = markFor(q, parchment, size)
	if not mark then return end
	local measure = kind == KIND_FIXED and measureOf(obj)
	local lines = measure and measure:GetNumLines()
	local new = text .. mark
	obj:SetText(new)
	if lines and measure:GetNumLines() > lines then
		obj:SetText(text)
		return
	end
	origText[obj], ourText[obj] = text, new
	relayout(obj, kind)
end

local function restore(obj)
	local ours = ourText[obj]
	if ours and readable(obj:GetText()) == ours then
		obj:SetText(origText[obj])
		relayout(obj, kindOf[obj])
	end
	ourText[obj], origText[obj] = nil, nil
end

local function mark(obj, q, kind)
	if not obj then return end
	ourText[obj], origText[obj] = nil, nil
	q = readable(q)
	if type(q) ~= "number" or q <= 0 then
		questOf[obj] = nil
		return
	end
	questOf[obj], kindOf[obj] = q, kind or KIND_FIXED
	if enabled then apply(obj) end
end

---------------------------------------------------------------------------
-- Tooltips on frames
---------------------------------------------------------------------------

local hovered = setmetatable({}, weak) -- frame -> fn() -> quest
local ownTip = setmetatable({}, weak) -- frame -> true when its tooltip is Polestar's own

local function onEnter(frame)
	local get = hovered[frame]
	local q = get and get(frame)
	if not (enabled and q and GameTooltip) then return end
	local list = QG.For(q)
	if not list or #list == 0 then return end
	if GameTooltip:IsShown() and GameTooltip:GetOwner() == frame then
		QG.AddLines(GameTooltip, q)
	else
		GameTooltip:SetOwner(frame, "ANCHOR_LEFT")
		GameTooltip:SetText(ns.UI.QuestTitle(q) or (L["Quest"] .. " " .. q), 1, 1, 1, 1, true)
		QG.AddLines(GameTooltip, q)
		ownTip[frame] = true
	end
	ns.Theme.TipDots(GameTooltip)
	GameTooltip:Show()
end

local function onLeave(frame)
	if ownTip[frame] then
		ownTip[frame] = nil
		if GameTooltip and GameTooltip:GetOwner() == frame then GameTooltip:Hide() end
	end
end

local function hoverable(frame, get)
	if type(frame) ~= "table" or not frame.HookScript then return end
	if not hovered[frame] then
		frame:HookScript("OnEnter", onEnter)
		frame:HookScript("OnLeave", onLeave)
	end
	hovered[frame] = get
end

---------------------------------------------------------------------------
-- Quest details: a section under the text and rewards
---------------------------------------------------------------------------

local section
local titleHover

local function syncTitleHover()
	if not (enabled and QuestInfoTitleHeader and ourText[QuestInfoTitleHeader]) then
		if titleHover then
			titleHover:Hide()
			onLeave(titleHover)
		end
		return
	end
	if not titleHover then
		titleHover = ns.CreateFrameUnder("Button", nil, QuestInfoFrame)
		titleHover:EnableMouse(true)
		if titleHover.RegisterForClicks then titleHover:RegisterForClicks("LeftButtonUp") end
		titleHover:Hide()
		hoverable(titleHover, function() return questOf[QuestInfoTitleHeader] end)
		titleHover:SetScript("OnClick", ns.Hook("click QuestGuides titleHover", function()
			if not enabled then return end
			local q = questOf[QuestInfoTitleHeader]
			if q and ns.UI and ns.UI.Picker and ns.UI.Picker.ShowQuest then
				ns.UI.Picker.ShowQuest(q)
			end
		end))
	end
	local parent = (QuestInfoTitleHeader.GetParent and QuestInfoTitleHeader:GetParent()) or QuestInfoFrame
	if parent and titleHover:GetParent() ~= parent then titleHover:SetParent(parent) end
	titleHover:ClearAllPoints()
	titleHover:SetAllPoints(QuestInfoTitleHeader)
	titleHover:Show()
end
QG.TitleHover = function() return titleHover end

local function lowestShown(frame, low)
	for _, r in ipairs({ frame:GetRegions() }) do
		if r ~= section and r.IsShown and r:IsShown() and r.GetBottom then
			local b = r:GetBottom()
			if b and (not low or b < low.b) then low = { obj = r, b = b } end
		end
	end
	for _, c in ipairs({ frame:GetChildren() }) do
		if c:IsShown() then
			local b = c:GetBottom()
			if b and (not low or b < low.b) then low = { obj = c, b = b } end
		end
	end
	return low
end

local function isParchmentMaterial(material)
	return material == nil or material == "Parchment" or material == "ParchmentLarge"
end

local function hasTitleElement(template)
	local elements = type(template) == "table" and template.elements
	if type(elements) ~= "table" then return false end
	for i = 1, #elements, 3 do
		if elements[i] == QuestInfo_ShowTitle then return true end
	end
	return false
end

local function detailText(q, parchment)
	local list = QG.For(q)
	if not list or #list == 0 then return nil end
	local T = ns.Theme
	local headHex = parchment and PARCHMENT_OPEN_HEX or T.Hex("accent")
	local mutedHex = parchment and PARCHMENT_OTHER_HEX or T.Hex("textMuted")
	local lines = { "|c" .. headHex .. L["Polestar guides"] .. "|r" }
	for _, e in ipairs(shown(list)) do
		local label = e.label
		if e.open then
			local icon = parchment
				and markTexture(PARCHMENT_OPEN[1], PARCHMENT_OPEN[2], PARCHMENT_OPEN[3], 14)
				or markTexture(T.Color("accent"))
			label = icon .. " |c" .. headHex .. label .. "|r  " .. rolesText(e.roles)
		else
			label = "|c" .. mutedHex .. label .. "  " .. rolesText(e.roles) .. "|r"
		end
		lines[#lines + 1] = label
	end
	return table.concat(lines, "\n")
end

local function onInfoDisplay(template, _, _, material)
	if not QuestInfoFrame then return end
	if section then section:Hide() end
	if type(template) ~= "table" then return end
	local q
	if template.questLog then
		q = C_QuestLog and C_QuestLog.GetSelectedQuest and C_QuestLog.GetSelectedQuest()
	else
		q = GetQuestID and GetQuestID()
	end
	q = readable(q)
	local parchment = isParchmentMaterial(material)
	if QuestInfoTitleHeader and hasTitleElement(template) then
		mark(QuestInfoTitleHeader, q, parchment and KIND_DETAIL or KIND_DETAIL_DARK)
		syncTitleHover()
	end
	if not enabled then return end
	local text = detailText(q, parchment)
	if not text then return end
	local low = lowestShown(QuestInfoFrame)
	if QuestInfoFrame.rewardsFrame and QuestInfoFrame.rewardsFrame:IsShown() then
		low = lowestShown(QuestInfoFrame.rewardsFrame, low)
	end
	if not low then return end
	if not section then
		section = QuestInfoFrame:CreateFontString(nil, "ARTWORK", "QuestFont")
		section:SetJustifyH("LEFT")
	end
	section:SetParent(QuestInfoFrame)
	section:ClearAllPoints()
	section:SetPoint("TOPLEFT", low.obj, "BOTTOMLEFT", 0, -15)
	section:SetPoint("LEFT", QuestInfoFrame, "LEFT", 5, 0)
	section:SetWidth(max((QuestInfoFrame:GetWidth() or 0) - 10, 200))
	section:SetText(text)
	section:Show()
end

---------------------------------------------------------------------------
-- Surfaces
---------------------------------------------------------------------------

local function onLogUpdate()
	local pool = QuestScrollFrame and QuestScrollFrame.titleFramePool
	if not pool then return end
	for button in pool:EnumerateActive() do mark(button.Text, button.questID, KIND_FIXED) end
end

local function trackerQuest(frame)
	local block = frame.parentBlock or frame
	return readable(block.id)
end

local function onTrackerUpdate(module, quest)
	if not (quest and quest.GetID and module.GetExistingBlock) then return end
	local q = readable(quest:GetID())
	if type(q) ~= "number" then return end
	local block = module:GetExistingBlock(q)
	if not block then return end
	if block.HeaderText then mark(block.HeaderText, q, KIND_FIXED) end
	-- The header's own button when the tracker has one (a frame), else the block.
	local header = block.HeaderButton
	hoverable(type(header) == "table" and header or block, trackerQuest)
end

local function onLogEnter(button)
	if not enabled or type(button) ~= "table" or not GameTooltip or GameTooltip:GetOwner() ~= button then return end
	if QG.AddLines(GameTooltip, button.questID) then GameTooltip:Show() end
end

local gossipQuest = setmetatable({}, weak)
local function onGossipSetup(button, questInfo)
	if type(questInfo) ~= "table" then return end
	gossipQuest[button] = readable(questInfo.questID)
	mark(button, questInfo.questID, KIND_GOSSIP)
	hoverable(button, function(b) return gossipQuest[b] end)
end

local greetingQuest = setmetatable({}, weak)
local function onGreetingShow()
	local pool = QuestFrameGreetingPanel and QuestFrameGreetingPanel.titleButtonPool
	if not pool then return end
	for button in pool:EnumerateActive() do
		local i = button:GetID()
		local q
		if button.isActive == 1 then
			q = GetActiveQuestID and GetActiveQuestID(i)
		elseif GetAvailableQuestInfo then
			q = select(5, GetAvailableQuestInfo(i))
		end
		greetingQuest[button] = readable(q)
		mark(button, q, KIND_GREETING)
		hoverable(button, function(b) return greetingQuest[b] end)
	end
end

local SURFACES = {
	{
		ready = function() return type(QuestLogQuests_Update) == "function" and QuestScrollFrame ~= nil end,
		install = function() hooksecurefunc("QuestLogQuests_Update", ns.Hook("hook QuestLogQuests_Update QuestGuides", onLogUpdate)) end,
	},
	{
		ready = function() return type(QuestObjectiveTracker) == "table" and QuestObjectiveTracker.UpdateSingle ~= nil end,
		install = function() hooksecurefunc(QuestObjectiveTracker, "UpdateSingle", ns.Hook("hook UpdateSingle QuestGuides", onTrackerUpdate)) end,
	},
	{
		ready = function()
			return type(CampaignQuestObjectiveTracker) == "table" and CampaignQuestObjectiveTracker.UpdateSingle ~= nil
		end,
		install = function() hooksecurefunc(CampaignQuestObjectiveTracker, "UpdateSingle", ns.Hook("hook UpdateSingle QuestGuides", onTrackerUpdate)) end,
	},
	{
		ready = function() return type(QuestMapLogTitleButton_OnEnter) == "function" end,
		install = function() hooksecurefunc("QuestMapLogTitleButton_OnEnter", ns.Hook("hook QuestMapLogTitleButton_OnEnter QuestGuides", onLogEnter)) end,
	},
	{
		ready = function()
			return type(GossipAvailableQuestButtonMixin) == "table" and type(GossipActiveQuestButtonMixin) == "table"
		end,
		install = function()
			hooksecurefunc(GossipAvailableQuestButtonMixin, "Setup", ns.Hook("hook Setup QuestGuides", onGossipSetup))
			hooksecurefunc(GossipActiveQuestButtonMixin, "Setup", ns.Hook("hook Setup QuestGuides", onGossipSetup))
		end,
	},
	{
		ready = function() return QuestFrameGreetingPanel ~= nil and type(QuestFrameGreetingPanel_OnShow) == "function" end,
		install = function()
			QuestFrameGreetingPanel:HookScript("OnShow", onGreetingShow)
			hooksecurefunc("QuestFrameGreetingPanel_OnShow", ns.Hook("hook QuestFrameGreetingPanel_OnShow QuestGuides", onGreetingShow))
		end,
	},
	{
		ready = function() return type(QuestInfo_Display) == "function" end,
		install = function() hooksecurefunc("QuestInfo_Display", ns.Hook("hook QuestInfo_Display QuestGuides", onInfoDisplay)) end,
	},
}

local pending = #SURFACES

local function installReady()
	for i = 1, #SURFACES do
		local s = SURFACES[i]
		if not s.done and s.ready() then
			s.done = true
			pending = pending - 1
			s.install()
		end
	end
	return pending == 0
end

local function onAddonLoaded()
	if installReady() then ns.UnregisterEvent("ADDON_LOADED", onAddonLoaded) end
end

-- Marks drawn before the index was ready, or with the setting just turned on.
function redraw()
	for obj in pairs(questOf) do
		restore(obj)
		if enabled then apply(obj) end
	end
	syncTitleHover()
end

local function sync()
	local on = wanted()
	if on == enabled then return end
	enabled = on
	if on then
		for obj in pairs(questOf) do apply(obj) end
	else
		for obj in pairs(ourText) do restore(obj) end
		if section then section:Hide() end
	end
	syncTitleHover()
end

ns.On("SETTING_CHANGED", function(path)
	if path == "qol.questGuides" or path == "qol" or path == "" then sync() end
end)
ns.On("POLESTAR_HIDDEN", sync)

local function stale()
	index = nil
	if enabled then
		redrawWanted = true
		QG.Rebuild()
	end
end
ns.On("GUIDES_REGISTERED", stale)
ns.On("PACKS_CHANGED", stale)
-- The accent follows the open tabs.
ns.On("TABS_CHANGED", function() if enabled and index then redraw() end end)

ns.OnInit(function()
	enabled = wanted()
	if not enabled or ns.GamepadUI() then return end
	if not installReady() then ns.RegisterEvent("ADDON_LOADED", onAddonLoaded) end
end)
ns.On("MODE_CHANGED", function(lite)
	if not lite and not ns.GamepadUI() and not installReady() then ns.RegisterEvent("ADDON_LOADED", onAddonLoaded) end
	sync()
end)

ns.OnLogin(function()
	if not enabled or ns.GamepadUI() then return end
	redrawWanted = true
	if C_Timer and C_Timer.After then
		ns.After(3, function() if not index and not building then QG.Rebuild() end end)
	end
end)
