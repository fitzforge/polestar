-- The guide window's Guide complete page under its heading (UI/GuideFrame.lua,
-- setEmpty): the next-zone card (UI/NextCard.lua: the next guide's painting,
-- name and levels, "Next in your route · your level 29", its quests and
-- steps, Start: Engine.StartNext), or the same card for a route choice
-- (Choose your path); under it the quests a later guide of the route hands
-- in (Engine.CarriedQuests), three at most as rows (the quest glyph, its
-- title in the quest colour, where it is finished muted at the right:
-- "Hillsbrad Foothills (29–31)"), "+5 more" opening them all in the Quest
-- room (UI.ShowQuestRoom "end"); then the quiet links: "Review 8 skipped"
-- (the step list) and "Other guides" (the guide menu).
--   GF.PlayNext.Paint(nextGuide, fromId)      the card, or none (nil)
--   GF.PlayNext.Choice(fromId)                the card as the route choice
--   GF.PlayNext.Carried(fromId)               the carried rows
--   GF.PlayNext.Hide(); .Layout(width) -> the card's height; .LayoutCarried(width) -> the rows' height
--   GF.PlayNext.card(), .carried(), .other(), .skips(), .Style()

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, W, L = ns.UI, ns.Theme, ns.Widgets, ns.L
	local floor, max, min = math.floor, math.max, math.min

	local SHOWN = 3 -- carried quests as rows; the rest as "+N more"
	local ROW_H = 22
	local PN = {}
	GF.PlayNext = PN

	local empty
	local card, other, skips, carried
	GF.Bind(function(p)
		empty = p.empty
		if other or not empty then return end
		other = W.Link(empty, L["Other guides"], function(b) if b.psAction then b.psAction() end end, { role = "note" })
		other.psTip = L["Open the guide menu"]
		other.psAction = function() UI.ShowPicker() end
		other:Hide()
		-- Over it, while the guide holds the player's skips: the step list,
		-- where each one has its Unskip (UI/StepList.lua).
		skips = W.Link(empty, "", function() if UI.StepList then UI.StepList.Toggle(true) end end, { role = "note" })
		skips.psTip = L["Bring it back"]
		skips:Hide()
		-- The carried quests: their heading, rows (made as needed) and "+N more".
		carried = CreateFrame("Frame", nil, empty)
		local T = GF.Text or W.Text
		carried.Head = T(carried, "caption", "textMuted")
		carried.Head:SetPoint("TOPLEFT", carried, "TOPLEFT", 0, 0)
		carried.rows = {}
		carried.More = W.Link(carried, "", function(b) if b.psAction then b.psAction() end end, { role = "note" })
		carried:Hide()
	end)

	-- The window's style: transparent drops the card's panel for a light
	-- scrim (the Here panel's, GF.PaintHerePanel) and outlines the links. Run
	-- on each Paint and on a style change (GF.ApplyStyle).
	function PN.Style()
		if not other then return end
		-- Only transparent mode strips the card to a bare scrim; frameless kits
		-- (Forever) keep the card framed and translucent while still outlining
		-- the links floating below it.
		local clear = GF.Transparent and GF.Transparent() or false
		local onWorld = clear or (GF.OnWorld and GF.OnWorld()) or false
		if card then UI.NextCard.Style(card, clear) end
		for _, l in ipairs({ other, skips, carried.More }) do
			if l and l.Label then Theme.SetOutline(l.Label, onWorld and GF.Outline and GF.Outline() or nil) end
		end
	end

	-- The card, made the first time a page shows it (a window that never ends a guide, the Looks preview's
	-- copy, makes no painting).
	function PN.card()
		if not card and empty then
			card = UI.NextCard.Create(empty, { text = GF.Text })
			card:Hide()
		end
		return card
	end
	function PN.other() return other end
	function PN.skips() return skips end
	function PN.carried() return carried end

	function PN.Hide()
		if card then card:Hide() end
		if other then other:Hide() end
		if skips then skips:Hide() end
		if carried then carried:Hide() end
	end

	-- The skips link: "Review N skipped", hidden with none.
	local function paintSkips()
		local n = UI.StepList and UI.StepList.Skips and UI.StepList.Skips() or 0
		if n > 0 then W.SetLinkText(skips, string.format(L["Review %d skipped"], n)) end
		skips:SetShown(n > 0)
	end

	-- What the next guide holds for this character: "24 quests · 34 steps".
	local function facts(g)
		local E, parts = ns.Engine, {}
		local f = UI.GuideFacts and UI.GuideFacts(g)
		local q = f and f.quests or 0
		if q > 0 then parts[#parts + 1] = q == 1 and L["1 quest"] or string.format(L["%d quests"], q) end
		local n = E and E.StepTotalOf and E.StepTotalOf(g) or 0
		if n == 0 then n = g.stepCount or 0 end
		if n > 0 then parts[#parts + 1] = n == 1 and L["1 step"] or string.format(L["%d steps"], n) end
		return #parts > 0 and table.concat(parts, "  \194\183  ") or nil
	end

	local function focus(id)
		local E = ns.Engine
		if E and E.GuideFocus then return E.GuideFocus(id) end
	end

	-- nextGuide: the guide to offer (nil: only the links); fromId: the guide
	-- that ended.
	function PN.Paint(nextGuide, fromId)
		if not other then return end
		other:Show()
		paintSkips()
		if not nextGuide then
			if card then card:Hide() end
			PN.Style()
			return
		end
		local card = PN.card()
		PN.Style()
		local fx, fy = focus(nextGuide.id)
		local level = UnitLevel and UnitLevel("player")
		local E = ns.Engine
		UI.NextCard.Set(card, {
			zone = nextGuide.zone, fx = fx, fy = fy,
			eyebrow = L["Play next"],
			title = nextGuide.title or nextGuide.id, range = UI.GuideLevels(nextGuide),
			why = level and level > 0 and string.format(L["Next in your route · your level %d"], level) or L["Next in your route"],
			facts = facts(nextGuide),
			primary = { label = L["Start"], action = function() if E and E.StartNext then E.StartNext(fromId) end end },
		})
	end

	-- A route choice to make (Engine.GetRouteChoice): the card names the ways
	-- on, on the recommended one's painting, and opens the choice.
	function PN.Choice(fromId)
		if not other then return end
		other:Show()
		paintSkips()
		PN.Style()
		local E = ns.Engine
		local rc = E and E.GetRouteChoice and E.GetRouteChoice(fromId)
		local opts = rc and rc.options or {}
		local rec
		local names = {}
		for _, o in ipairs(opts) do
			if o.recommended or (rc.recommended and o.id == rc.recommended) then rec = rec or o end
			names[#names + 1] = o.zoneName or o.title or o.id
		end
		rec = rec or opts[1]
		if not rec then
			if card then card:Hide() end
			return
		end
		local card = PN.card()
		PN.Style()
		local g = rec and ns.Guides.Get(rec.id)
		local fx, fy
		if g then fx, fy = focus(g.id) end
		local last = table.remove(names)
		UI.NextCard.Set(card, {
			zone = g and g.zone or (rec and rec.zone), fx = fx, fy = fy,
			eyebrow = L["Choose your path"],
			title = #names > 0 and string.format(L["%s or %s"], table.concat(names, ", "), last) or (last or ""),
			why = L["Choose where to level next."],
			primary = { label = L["Choose your path"], action = function() UI.ShowRouteChoice(fromId) end },
		})
	end

	-- Where a carried quest is finished: the later guide's zone and levels
	-- ("Hillsbrad Foothills (29–31)"), its title where it has no zone.
	local function whereText(id)
		local g = id and ns.Guides.Get(id)
		if not g then return L["A later guide"] end
		local zone = g.zone and ns.Compat.MapName(g.zone) or g.zoneName or g.title or id
		local lv = UI.GuideLevels(g)
		return lv and (zone .. " (" .. lv .. ")") or zone
	end

	local function rowEnter(self)
		if not self.psQuest then return end
		local g = self.psGuideId and ns.Guides.Get(self.psGuideId)
		local lines = g and { L["Finished in %s"]:format(UI.GuideLabel(g)) } or nil
		UI.QuestTip(self, self.psQuest, "ANCHOR_RIGHT", lines, self.Title:GetText())
	end

	local function row(i)
		local r = carried.rows[i]
		if r then return r end
		local T = GF.Text or W.Text
		r = CreateFrame("Button", nil, carried)
		r:SetHeight(ROW_H)
		r.Icon = W.Tex(r, "ARTWORK", "icon-turnin", "quest")
		r.Icon:SetSize(14, 14)
		r.Icon:SetPoint("LEFT", r, "LEFT", 0, 0)
		r.Title = T(r, "body", "quest")
		r.Title:SetPoint("LEFT", r.Icon, "RIGHT", 8, 0)
		r.Where = T(r, "small", "textMuted")
		r.Where:SetJustifyH("RIGHT")
		r.Where:SetPoint("RIGHT", r, "RIGHT", 0, 0)
		r:SetScript("OnEnter", rowEnter)
		r:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
		r:SetScript("OnClick", ns.Hook("click GuideFramePlayNext r", function() UI.ShowQuestRoom("end", carried.psFrom) end))
		carried.rows[i] = r
		return r
	end

	-- The quests guide `fromId` leaves in the log for a later guide: up to
	-- SHOWN rows, "+N more" for the rest; nothing with none.
	function PN.Carried(fromId)
		if not carried then return end
		local E = ns.Engine
		local list = E and E.CarriedQuests and E.CarriedQuests(fromId) or {}
		carried.psFrom, carried.psList = fromId, list
		if #list == 0 then carried:Hide() return end
		carried.Head:SetText(ns.Upper(L["Carried on"]))
		for i = 1, min(SHOWN, #list) do
			local c, r = list[i], row(i)
			r.psQuest, r.psGuideId = c.quest, c.guideId
			r.Title:SetText(c.title or ("#" .. c.quest))
			r.Where:SetText(whereText(c.guideId))
		end
		local rest = #list - SHOWN
		if rest > 0 then
			W.SetLinkText(carried.More, string.format(L["+%d more"], rest))
			carried.More.psAction = function() UI.ShowQuestRoom("end", fromId) end
		end
		carried.More:SetShown(rest > 0)
		carried:Show()
	end

	-- The card placed by the caller; sizes it to `width` -> its height.
	function PN.Layout(width)
		if not (card and card:IsShown()) then return 0 end
		return UI.NextCard.Layout(card, width)
	end

	-- The carried rows `width` wide: each title cut short before its place
	-- (the tooltip has it whole). -> their height
	function PN.LayoutCarried(width)
		if not (carried and carried:IsShown()) then return 0 end
		carried:SetWidth(width)
		local y = math.ceil(carried.Head:GetStringHeight()) + 6
		local list = carried.psList or {}
		for i, r in ipairs(carried.rows) do
			local on = i <= min(SHOWN, #list)
			r:SetShown(on)
			if on then
				r:ClearAllPoints()
				r:SetPoint("TOPLEFT", carried, "TOPLEFT", 0, -y)
				r:SetWidth(width)
				r.Where:SetWidth(0)
				local ww = min(floor(width * 0.5), math.ceil(r.Where:GetStringWidth()) + 1)
				r.Where:SetWidth(ww)
				r.Title:SetWidth(max(40, width - 22 - ww - 10))
				y = y + ROW_H
			end
		end
		if carried.More:IsShown() then
			carried.More:ClearAllPoints()
			carried.More:SetPoint("TOPLEFT", carried, "TOPLEFT", 22, -(y + 2))
			y = y + 22
		end
		carried:SetHeight(y)
		return y
	end
end)
