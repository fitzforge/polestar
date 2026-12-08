-- Make room in the quest log: a small window listing the quests in the log
-- that no open route needs (RoutePlan.Unneeded: no tab's route nor a dungeon
-- open in a tab hands them in, or grey), each with its reason (what it is
-- worth, RoutePlan.Worth, where known) and its own Abandon button. A press asks
-- through the game's own confirmation (Compat.AskAbandonQuest); nothing is
-- ever abandoned without it. Opened by the guide window's full-log notice
-- and menu ("Clean up quest log (N)"), the Options button and
-- /polestar questlog.
-- UI.ShowQuestRoom(), or SHOW_QUEST_ROOM from Core.
--
-- UI.ShowQuestRoom("carried"): "Finished quests you're still carrying"
-- (RoutePlan.Carried(true); the Make room list's own button switches to it
-- while it has any, and back): every finished quest in the log, each
-- with who takes it and where (RoutePlan.Ender) and what it gives now; a
-- grey one says so and keeps its Abandon button. A quest's arrow opens a
-- guide for its hand-in (Lookup planner "carried", id = quest id).
-- "Guide me to all" uses the same planner with id "log": it groups
-- recipients in an estimated travel order, including quests kept for a
-- later guide. Both actions keep unknown locations for manual hand-in.
-- UI.ShowQuestRoom("elsewhere"): the same list for only the finished quests
-- no open route hands in (RoutePlan.Carried), matching the guide window's
-- "to hand in elsewhere" row. "Guide me to all" still guides the whole log.
--
-- The end of a leveling guide opens one more (the guide window's end card,
-- the guide-end window): UI.ShowQuestRoom("end", guideId), "Quests in your
-- log", in two sections (#5156): "Carried on" (Engine.CarriedQuests: each
-- with the guide that hands it in, no Abandon, kept), then "Not part of your
-- route" (RoutePlan.OffRoute: quests no guide of the route takes, works or
-- hands in, each with its Abandon button, for the player to keep or
-- abandon). A section with no quests is left out. UI.ShowQuestRoom("offroute")
-- is the second alone (the guide window's cleanup nudge on a step).
--
-- The quests scroll in a list of at most MAX_ROWS rows, and never so tall
-- that the window passes the screen's edge (MARGIN clear above and below: a
-- full log of 40 at UI scale 1 on a 768-high screen): the title, the ✕,
-- the switch and "Guide me to all" stay in reach under it. Every row shows the
-- quest's tooltip on hover (UI.QuestTip, its second line under it), so a
-- title or a second line cut short reads whole there.
--
-- Built on first use; colours are Theme tokens only.

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local WIDTH = 380
local PAD = 24
local HEAD_H = 56
local GROUP_H = 22
local ROW_H = 36
local ROW_GAP = 6
local MAX_ROWS = 9 -- rows in view at most; more scroll
local MARGIN = 24 -- kept clear above and below the window on a short screen
local BUTTON_H = 28
local FOOT_GAP = 16 -- between the footer's two buttons, as between the settings footer's groups

local F
local collapsed = {}
local picked = {}       -- questId -> true: quests the player ticked to abandon (#5077)
local shownQuests = {}  -- ordered quest ids currently shown in tidy mode

-- What a quest's hand-in status means for the player.
local WHY = {
	missed = L["The route passed its hand-in"],
	skipped = L["You skipped its hand-in"],
	unplanned = L["Not handed in on this route"],
	grey = L["Grey: no XP any more"],
}

local function syncPicked()
	if not (F and F.AbandonPicked) then return end
	local count, total = 0, #shownQuests
	for i = 1, total do
		if picked[shownQuests[i]] then count = count + 1 end
	end
	W.SetButtonText(F.SelectAll, count > 0 and count == total and L["Clear"] or L["Select all"])
	W.SetButtonText(F.AbandonPicked, count > 0 and L["Abandon selected (%d)"]:format(count) or L["Abandon selected"])
	F.AbandonPicked:SetEnabled(count > 0)
	F.AbandonPicked:SetAlpha(count > 0 and 1 or 0.45)
end

local function abandonPicked()
	local toDrop = {}
	for i = 1, #shownQuests do
		local q = shownQuests[i]
		if picked[q] then toDrop[#toDrop + 1] = q end
	end
	if #toDrop == 0 then return end
	local dropped = 0
	for i = 1, #toDrop do
		local q = toDrop[i]
		if ns.Compat.AbandonQuest and ns.Compat.AbandonQuest(q) then
			picked[q] = nil
			dropped = dropped + 1
		end
	end
	if dropped == 0 then
		if not ns.Compat.AskAbandonQuest(toDrop[1]) then ns.Print(L["Abandon it from your quest log."]) end
		return
	end
	UI.LayoutQuestRoom()
end

local function build()
	F = CreateFrame("Frame", "PolestarQuestRoom", ns.UIParent)
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
	F:Hide()
	Theme.Skin(F, "window")

	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H)
	ns.DragWindow(head, F)
	F.Band = Theme.Band(head, "BACKGROUND", -5)
	F.Band:SetAllPoints(head)
	F.Band:SetTexCoord(Theme.BandCoords(WIDTH - 2, HEAD_H))
	F.Close = W.IconButton(head, "close", 28, L["Close"], function() F:Hide() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -14)
	W.FrameClose(F, F.Close)
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("LEFT", head, "LEFT", PAD, 0)
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	-- A long translation ("Finished quests you're still carrying" in Russian) takes a second line in the band.
	F.Title:SetWordWrap(true)
	F.Title:SetMaxLines(2)
	F.Title:SetText(L["Make room in your quest log"])

	F.Hint = W.Text(F, "note", "textDim")
	F.Hint:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 12))
	F.Hint:SetWidth(WIDTH - PAD * 2)
	F.Hint:SetJustifyH("LEFT")
	F.Hint:SetWordWrap(true)

	-- The quests, in a list that scrolls when they don't fit (What's new's
	-- way): it spans to the window's right edge, so its bar sits in the margin
	-- beside the rows' buttons.
	F.List = W.Scroll(F)
	F.List.Child:SetWidth(WIDTH - PAD * 2)

	F.GuideMe = W.Button(F, L["Guide me to all"], function()
		if UI.GuideCarried() then F:Hide() end
	end, { height = BUTTON_H })
	F.GuideMe.psTip = L["Hand in your finished quests"]
	F.GuideMe.psTipLines = { L["A travel order for every finished quest in your log, including those kept for a later guide."] }
	F.GuideMe:Hide()
	-- Between the two lists: the finished quests while Make room is shown, and back.
	F.Switch = W.Button(F, "", function()
		UI.ShowQuestRoom(F.psMode ~= "carried" and F.psMode ~= "elsewhere" and "carried" or nil)
	end, { height = BUTTON_H })
	F.Switch:Hide()
	-- Tidy-list bulk actions (#5077): tick quests to abandon in one click.
	F.SelectAll = W.Button(F, L["Select all"], function()
		local all = #shownQuests > 0
		for i = 1, #shownQuests do
			if not picked[shownQuests[i]] then all = false; break end
		end
		for i = 1, #shownQuests do picked[shownQuests[i]] = not all or nil end
		for i = 1, #shownQuests do
			local r = F.rows[i]
			if r and r.Check then r.Check:SetChecked(not all) end
		end
		syncPicked()
	end, { ghost = true, height = 28 })
	F.SelectAll:Hide()
	F.AbandonPicked = W.Button(F, L["Abandon selected"], abandonPicked, { danger = true, height = 28 })
	F.AbandonPicked:Hide()

	F.rows, F.heads, F.headers = {}, {}, {}
	F:SetScript("OnShow", function(self) Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end)
	ns.CloseOnEscape("PolestarQuestRoom")
	if ns.Gamepad and ns.Gamepad.Register then ns.Gamepad.Register(F, {}) end
end

-- A row: the quest's tooltip (UI.QuestTip), its lines under it (psTip, else
-- its second line; whole where the row cuts it short).
local function rowEnter(self)
	if not self.psQuest then return end
	local lines = self.psTip or { self.Why:GetText() }
	-- A dungeon's quest, or one of the nearest prerequisites before one (Dungeons/Mark.lua).
	local D = ns.Dungeons
	local dungeon = D and D.MarkTooltip and D.MarkTooltip(self.psQuest)
	if dungeon then
		local all = {}
		for i, l in ipairs(lines) do all[i] = l end
		all[#all + 1] = { dungeon, Theme.Accent() }
		lines = all
	end
	UI.QuestTip(self, self.psQuest, "ANCHOR_RIGHT", lines, self.Title:GetText())
end

-- The row's dungeon button: shown for a dungeon's quest or one needed before
-- one (Dungeons.QuestMark), it opens that dungeon's page.
local function dungeonButton(r, quest)
	local D = ns.Dungeons
	local m = D and D.QuestMark and D.QuestMark(quest)
	local b = r.Dungeon
	if not m then b:Hide(); return end
	b.psKey = m.key
	b.psTip, b.psTipLines = D.MarkTooltip(quest), { L["Click to open its dungeon page."] }
	b:Show()
end

-- A Make room or Not part of your route row: its plain-word worth
-- (RoutePlan.Worth) on the row, else why the route leaves it; the XP it gives
-- now in the row's right column; the tooltip has them all. -> row line,
-- tooltip lines, XP text | nil
local function worthWhy(quest, status)
	local P, _, worth, xp = ns.RoutePlan
	if P.Worth then _, worth, xp = P.Worth(quest) end
	local tip = { status }
	if worth and worth ~= status then tip[2] = worth end
	local gives
	if xp and xp > 0 then
		gives = L["%s XP"]:format(ns.Thousands(xp))
		tip[#tip + 1] = gives
	end
	return worth or status, tip, gives
end

local function row(i)
	local r = F.rows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, F.List.Child)
	r:SetHeight(ROW_H)
	r:EnableMouse(true)
	r:SetScript("OnEnter", rowEnter)
	r:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	r.Check = W.Checkbox(r, function(self)
		local q = self:GetParent().psQuest
		if not q then return end
		picked[q] = self:GetChecked() and true or nil
		syncPicked()
	end)
	r.Check:SetPoint("LEFT", r, "LEFT", 0, 0)
	r.Check:Hide()
	r.Title = W.Text(r, "label", "text")
	r.Title:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -2)
	r.Title:SetJustifyH("LEFT")
	r.Title:SetWordWrap(false)
	r.Why = W.Text(r, "note", "textDim")
	r.Why:SetPoint("TOPLEFT", r.Title, "BOTTOMLEFT", 0, -2)
	r.Why:SetJustifyH("LEFT")
	r.Why:SetWordWrap(false)
	-- The XP the quest gives (worthWhy), where known: left of the row's buttons.
	r.XP = W.Text(r, "note", "textDim")
	r.XP:SetJustifyH("RIGHT")
	r.XP:SetWordWrap(false)
	r.XP:Hide()
	-- Quest tag from the quest log (Dungeon, Raid, Elite, Group; #3615).
	r.Tag = W.Text(r, "note", "dungeon")
	r.Tag:SetJustifyH("RIGHT")
	r.Tag:SetWordWrap(false)
	r.Tag:Hide()
	r.GuideMe = W.IconButton(r, "icon-goto", 24, L["Guide me to this hand-in"], function()
		if UI.GuideCarried(r.psQuest) then F:Hide() end
	end)
	r.GuideMe.psPadLabel = r.GuideMe.psTip
	r.Abandon = W.Button(r, L["Abandon"], function(self)
		if not ns.Compat.AskAbandonQuest(self.psQuest) then ns.Print(L["Abandon it from your quest log."]) end
	end, { ghost = true, danger = true, height = 24 })
	r.Dungeon = W.IconButton(r, "icon-dungeon", 24, nil, function(self)
		if self.psKey and ns.Dungeons and ns.Dungeons.Open then ns.Dungeons.Open(self.psKey) end
	end, 16)
	-- In the dungeon colour (the mark's), back to it after a hover.
	W.Color(r.Dungeon.Icon, "dungeon")
	r.Dungeon.psOnLeave = function(self) W.Color(self.Icon, "dungeon") end
	r.Dungeon:Hide()
	F.rows[i] = r
	return r
end

local function groupHeader(i)
	local h = F.headers[i]
	if h then return h end
	h = CreateFrame("Button", nil, F.List.Child)
	h:SetHeight(GROUP_H)
	h:SetScript("OnClick", function(self)
		if not self.psZone then return end
		collapsed[self.psZone] = not collapsed[self.psZone] or nil
		UI.LayoutQuestRoom()
	end)
	h:SetScript("OnEnter", function(self)
		W.Color(self.Mark, "text")
		W.Color(self.Text, "text")
	end)
	h:SetScript("OnLeave", function(self)
		W.Color(self.Mark, "textDim")
		W.Color(self.Text, "textDim")
	end)
	h.Mark = W.Text(h, "caption", "textDim")
	h.Mark:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT", 0, 4)
	h.Mark:SetWidth(12)
	h.Mark:SetJustifyH("LEFT")
	h.Select = CreateFrame("Button", nil, h)
	h.Select:SetHeight(GROUP_H)
	h.Select:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", 0, 0)
	h.Select.Text = W.Text(h.Select, "caption", "quest")
	h.Select.Text:SetPoint("BOTTOMRIGHT", h.Select, "BOTTOMRIGHT", 0, 4)
	h.Select.Text:SetJustifyH("RIGHT")
	h.Select:SetScript("OnEnter", function(self) W.Color(self.Text, "text") end)
	h.Select:SetScript("OnLeave", function(self) W.Color(self.Text, "quest") end)
	h.Select:SetScript("OnClick", function(self)
		local qs = self:GetParent().psQuests
		if not qs then return end
		local all = true
		for _, q in ipairs(qs) do
			if not picked[q] then all = false; break end
		end
		for _, q in ipairs(qs) do
			picked[q] = not all or nil
		end
		UI.LayoutQuestRoom()
	end)
	h.Select:Hide()
	h.Text = W.Text(h, "caption", "textDim")
	h.Text:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT", 14, 4)
	h.Text:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", 0, 4)
	h.Text:SetJustifyH("LEFT")
	h.Text:SetWordWrap(false)
	h.Line = h:CreateTexture(nil, "ARTWORK")
	h.Line:SetHeight(1)
	h.Line:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT", 0, 0)
	h.Line:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", 0, 0)
	local r, g, b, a = Theme.Color("border")
	h.Line:SetColorTexture(r, g, b, (a or 1) * 0.5)
	F.headers[i] = h
	return h
end

-- Group `list` by quest log zone header (#3615), preserving first-seen zone
-- order and each zone's quest order. Falls back to the flat list when no quest
-- carries a zone header.
local function groupByZone(list, zones)
	if not (list and #list > 0 and zones) then return list, false end
	local any = false
	for _, u in ipairs(list) do
		if zones[u.quest] then any = true; break end
	end
	if not any then return list, false end
	local order, buckets = {}, {}
	for _, u in ipairs(list) do
		local z = zones[u.quest] or L["Other"]
		if not buckets[z] then
			buckets[z] = {}
			order[#order + 1] = z
		end
		buckets[z][#buckets[z] + 1] = u
	end
	local out = {}
	for _, z in ipairs(order) do
		local b = buckets[z]
		local n, qids = #b, {}
		for k, u in ipairs(b) do qids[k] = u.quest end
		for _, u in ipairs(b) do
			out[#out + 1] = { u = u, zone = z, count = n, quests = qids }
		end
	end
	return out, true
end

-- One row's second line in the "carried" list: who takes it in and where,
-- and what it gives now (or that it is grey). -> line, whether the hand-in's
-- place is known (the row's arrow shows only then)
local function carriedWhy(c)
	local e = ns.RoutePlan.Ender(c.quest)
	local where = e and (e.zone and L["%s, %s"]:format(e.name or "", e.zone) or e.name) or L["Where it is turned in is not known"]
	if c.grey then return L["Grey: no XP any more"] .. "  \194\183  " .. where, e ~= nil end
	if c.xp and c.xp > 0 then return where .. "  \194\183  " .. L["%s XP"]:format(ns.Thousands(c.xp)), e ~= nil end
	return where, e ~= nil
end

-- One row's second line in the end's "Carried on" section: where the guide that hands it in is, by its zone
-- and levels ("Finished in Stranglethorn Vale (39–41)": a title of three zones is cut short in the row), and
-- the tooltip's line with that guide's whole name. -> line, tooltip lines
local function laterWhy(c)
	local later = c.guideId and ns.Guides.Get(c.guideId)
	if not later then return L["A later guide hands it in"] end
	local full = L["Finished in %s"]:format(UI.GuideLabel(later))
	local zone = later.zone and ns.Compat.MapName(later.zone) or later.zoneName
	local lv = UI.GuideLevels(later)
	if not (zone and lv) then return full end
	return L["Finished in %s"]:format(zone .. " (" .. lv .. ")"), { full }
end

-- A section's head in the end's list: its name, and what to do with its quests under it.
local function head(i)
	local h = F.heads[i]
	if h then return h end
	h = CreateFrame("Frame", nil, F.List.Child)
	h.Title = W.Text(h, "label", "accent")
	h.Title:SetPoint("TOPLEFT", h, "TOPLEFT", 0, 0)
	h.Title:SetJustifyH("LEFT")
	h.Title:SetWordWrap(true)
	h.Note = W.Text(h, "note", "textDim")
	h.Note:SetPoint("TOPLEFT", h.Title, "BOTTOMLEFT", 0, -3)
	h.Note:SetJustifyH("LEFT")
	h.Note:SetWordWrap(true)
	F.heads[i] = h
	return h
end

-- The sections the guide's end opens (UI/GuideFrame.lua's end card, UI/GuideEnd.lua), for guide `id` (nil:
-- the active tab's): the quests a later guide hands in (Engine.CarriedQuests: keep them), then those no guide
-- of the route uses (RoutePlan.OffRoute: keep or abandon them); `offOnly`: the second alone, the guide
-- window's cleanup nudge on a step. -> { { title, note, list, kind } }, the hint above them ("" with any
-- section).
local function endSections(id, offOnly)
	local E = ns.Engine
	id = id or (E.GetGuide and E.GetGuide() or {}).id
	local out = {}
	local carried = not offOnly and id and E.CarriedQuests and E.CarriedQuests(id) or {}
	if #carried > 0 then
		out[1] = { title = L["Carried on"], note = L["A later guide of your route hands these in: keep them."], list = carried, kind = "later" }
	end
	local off = ns.RoutePlan.OffRoute(id)
	if off == nil then
		out[#out + 1] = { title = L["Not part of your route"], list = {}, kind = "offroute",
			note = L["The route ahead isn't settled yet (a guide to choose or load), so it can't say which quests it leaves behind."] }
	elseif #off > 0 then
		out[#out + 1] = { title = L["Not part of your route"], list = off, kind = "offroute",
			note = L["No guide of your route takes, works or hands these in. Keep the ones you want; Abandon asks in the game's own window first."] }
	end
	return out, #out == 0 and L["Every quest in your log is part of your route."] or ""
end

-- Fill the list from the quest log as it is now.
function UI.LayoutQuestRoom()
	if not (F and F:IsShown()) then return end
	local mode = F.psMode
	local elsewhere = mode == "elsewhere"
	local carried = mode == "carried" or elsewhere
	local ending = mode == "end" or mode == "offroute"
	-- The list's sections: { title, note, list, kind }; only the end's have a head.
	local sections, list
	if mode == "end" then
		local hint
		sections, hint = endSections(F.psGuide)
		F.Title:SetText(L["Quests in your log"])
		F.Hint:SetText(hint)
	elseif mode == "offroute" then
		-- One section: its name the window's, its note the hint.
		local sec = endSections(F.psGuide, true)[1]
		F.Title:SetText(L["Not part of your route"])
		F.Hint:SetText(sec and sec.note or L["Every quest in your log is part of your route."])
		sections = { { list = sec and sec.list or {}, kind = "offroute" } }
	elseif carried then
		F.Title:SetText(L["Finished quests you're still carrying"])
		local waiting
		list, waiting = ns.RoutePlan.Carried(not elsewhere)
		if list == nil or (#list == 0 and (waiting or 0) > 0) then
			F.Hint:SetText(L["The route ahead isn't settled yet (a guide to choose or load), so it can't say which quests it leaves behind."])
		elseif elsewhere then
			F.Hint:SetText(#list == 0 and L["The route hands in every finished quest in your log."]
				or L["Your route leaves these finished quests behind. Pick a quest's arrow for its hand-in. Guide me to all includes every finished quest in your log. Grey quests give almost no XP any more. Abandon them if you won't pass by."])
		elseif #list == 0 then
			F.Hint:SetText(L["No quests in your log are ready to hand in."])
		else
			F.Hint:SetText(L["Pick a quest's arrow for its hand-in. Guide me to all estimates a travel order for every finished quest in your log. Unknown locations stay listed for manual hand-in. Grey quests give almost no XP any more."])
		end
		sections = { { list = list or {}, kind = "carried" } }
	else
		F.Title:SetText(L["Make room in your quest log"])
		list = ns.RoutePlan.Unneeded()
		if list == nil then
			F.Hint:SetText(L["The route ahead isn't settled yet (a guide to choose or load), so it can't say which quests it leaves behind."])
		elseif #list == 0 then
			F.Hint:SetText(L["The route hands in every quest in your log."])
		else
			F.Hint:SetText(L["The route doesn't need these: it never hands them in, or they no longer give XP. Abandon asks in the game's own window first."])
		end
		sections = { { list = list or {}, kind = "room" } }
	end
	-- No hint (the end's sections say theirs): the list starts under the band.
	local hintH = (F.Hint:GetText() or "") ~= "" and (F.Hint:GetStringHeight() + 12) or 0
	local top = HEAD_H + 12 + hintH
	local rowW = WIDTH - PAD * 2
	local tidy = not carried and mode ~= "later"
	shownQuests = {}
	local inList = {}
	local y, guided = 0, carried and list ~= nil and #list > 0
	local zones, tags
	if ns.Compat and ns.Compat.GetLogQuestGroups then zones, tags = ns.Compat.GetLogQuestGroups() end
	local ri, hi, zi = 0, 0, 0
	for si, sec in ipairs(sections) do
		if sec.title then
			hi = hi + 1
			local h = head(hi)
			if si > 1 then y = y + 6 end
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", F.List.Child, "TOPLEFT", 0, -y)
			h:SetWidth(rowW)
			-- Widths before the heights: both wrap at the row's width.
			h.Title:SetWidth(rowW)
			h.Note:SetWidth(rowW)
			h.Title:SetText(sec.title)
			h.Note:SetText(sec.note or "")
			local hh = h.Title:GetStringHeight() + 3 + h.Note:GetStringHeight()
			h:SetHeight(hh)
			h:Show()
			y = y + hh + 8
		end
		local canPick = tidy and sec.kind ~= "later"
		local entries, grouped = groupByZone(sec.list or {}, zones)
		local curZone = nil
		for _, entry in ipairs(entries or {}) do
			local u = grouped and entry.u or entry
			if grouped and entry.zone ~= curZone then
				if zi > 0 and curZone ~= nil then y = y + 4 end
				zi, curZone = zi + 1, entry.zone
				local h = groupHeader(zi)
				h:ClearAllPoints()
				h:SetPoint("TOPLEFT", F.List.Child, "TOPLEFT", 0, -y)
				h:SetWidth(rowW)
				h.psZone = curZone
				h.psQuests = entry.quests
				local isCollapsed = collapsed[curZone] == true
				local label = ns.Upper and ns.Upper(curZone) or curZone
				h.Mark:SetText(isCollapsed and "+" or "-")
				h.Text:SetText(isCollapsed and ("%s (%d)"):format(label, entry.count or 0) or label)
				local showSel = canPick and (entry.count or 0) >= 2
				h.Select:SetShown(showSel)
				h.Text:ClearAllPoints()
				h.Text:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT", 14, 4)
				if showSel then
					local allPicked = true
					for _, q in ipairs(entry.quests or {}) do
						if not picked[q] then allPicked = false; break end
					end
					h.Select.Text:SetText(allPicked and L["Clear"] or L["Select"])
					local sw = math.ceil(h.Select.Text:GetStringWidth() or 36) + 4
					h.Select:SetWidth(sw)
					h.Text:SetPoint("BOTTOMRIGHT", h.Select, "BOTTOMLEFT", -8, 4)
				else
					h.Text:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", 0, 4)
				end
				h:Show()
				y = y + GROUP_H + 4
			end
			if grouped and collapsed[curZone] then
				if canPick then
					shownQuests[#shownQuests + 1] = u.quest
					inList[u.quest] = true
				end
			else
				ri = ri + 1
				local r = row(ri)
				r:ClearAllPoints()
				r:SetPoint("TOPLEFT", F.List.Child, "TOPLEFT", 0, -y)
				r:SetWidth(rowW)
				r.Title:SetText(u.title or ("#" .. u.quest))
				r.psTip = nil
				local xp, known = nil, false
				local left = 0
				-- Quests a later guide hands in are kept: no tick to abandon them.
				if canPick then
					shownQuests[#shownQuests + 1] = u.quest
					inList[u.quest] = true
					r.Check:SetChecked(picked[u.quest] == true)
					r.Check:Show()
					left = 26
				else
					r.Check:Hide()
				end
				r.Title:ClearAllPoints()
				r.Title:SetPoint("TOPLEFT", r, "TOPLEFT", left, -2)
				if sec.kind == "later" then
					-- A later guide hands it in: kept, no Abandon.
					local why
					why, r.psTip = laterWhy(u)
					r.Why:SetText(why)
					r.Abandon:Hide()
				elseif sec.kind == "offroute" then
					local why
					why, r.psTip, xp = worthWhy(u.quest, u.ready and L["Finished: no guide of your route hands it in"] or L["Not in any guide of your route"])
					r.Why:SetText(why)
					r.Abandon:Show()
				elseif carried then
					local where
					where, known = carriedWhy(u)
					if u.keptFor then
						local why = L["Kept for %s: the route hands it in there."]:format(u.keptFor)
						r.Why:SetText(why)
						r.psTip = { why, where }
					else
						r.Why:SetText(where)
					end
					r.Abandon:SetShown(u.grey)
				else
					local why
					if u.status == "grey" then
						why = WHY.grey
						xp = select(3, worthWhy(u.quest, why))
						if u.fromGuide then r.psTip = { WHY.grey, L["From %s (guide you left)"]:format(u.fromGuide) } end
					elseif u.fromGuide then
						why, r.psTip, xp = worthWhy(u.quest, L["From %s (guide you left)"]:format(u.fromGuide))
					elseif u.status == "missed" and u.guide then
						why, r.psTip, xp = worthWhy(u.quest, L["Behind you (%s)"]:format(u.guide))
					else
						why, r.psTip, xp = worthWhy(u.quest, WHY[u.status])
					end
					r.Why:SetText(why)
					r.Abandon:Show()
				end
				-- The visible buttons, right to left: on the finished-quest lists the
				-- quest's Guide me (only where its hand-in's place is known: no arrow
				-- that leads nowhere) takes the right edge and other icons go to its
				-- left, then Abandon. The tag and XP sit left of them all; both lines fit to their left.
				dungeonButton(r, u.quest)
				r.GuideMe:SetShown(carried and known)
				local right, buttonW = nil, 0
				for _, b in ipairs(carried and { r.GuideMe, r.Dungeon, r.Abandon } or { r.Abandon, r.Dungeon }) do
					b:ClearAllPoints()
					if b:IsShown() then
						if right then b:SetPoint("RIGHT", right, "LEFT", -6, 0) else b:SetPoint("RIGHT", r, "RIGHT", 0, 0) end
						right, buttonW = b, buttonW + b:GetWidth() + (buttonW > 0 and 6 or 8)
					end
				end
				local tag = tags and tags[u.quest] or nil
				r.Tag:ClearAllPoints()
				r.Tag:SetText(tag or "")
				r.Tag:SetShown(tag ~= nil)
				if tag then
					W.Color(r.Tag, (tag == L["Dungeon"] or tag == L["Raid"]) and "dungeon" or "textDim")
					if right then r.Tag:SetPoint("RIGHT", right, "LEFT", -8, 0) else r.Tag:SetPoint("RIGHT", r, "RIGHT", 0, 0) end
					local tagW = math.ceil(r.Tag:GetStringWidth())
					r.Tag:SetWidth(tagW)
					right, buttonW = r.Tag, buttonW + tagW + 8
				end
				r.XP:ClearAllPoints()
				r.XP:SetText(xp or "")
				r.XP:SetShown(xp ~= nil)
				if xp then
					if right then r.XP:SetPoint("RIGHT", right, "LEFT", -8, 0) else r.XP:SetPoint("RIGHT", r, "RIGHT", 0, 0) end
					local xpW = math.ceil(r.XP:GetStringWidth())
					r.XP:SetWidth(xpW)
					buttonW = buttonW + xpW + 8
				end
				local textW = rowW - buttonW
				textW = textW - left
				r.Title:SetWidth(textW)
				r.Why:SetWidth(textW)
				r.Abandon.psQuest, r.psQuest = u.quest, u.quest
				r:Show()
				y = y + ROW_H + ROW_GAP
			end
		end
	end
	for q in pairs(picked) do
		if not inList[q] then picked[q] = nil end
	end
	for i = ri + 1, #F.rows do F.rows[i]:Hide() end
	for i = hi + 1, #F.heads do F.heads[i]:Hide() end
	for i = zi + 1, #F.headers do F.headers[i]:Hide() end
	-- Make room: every finished quest in the log, when there are any.
	local finished = not (carried or ending) and ns.RoutePlan.Carried(true) or nil
	local switch = carried or (finished ~= nil and #finished > 0)
	local bulk = tidy and #shownQuests > 0
	-- The footer, on one line: the switch at the left, Guide me to all at the
	-- right. While they and the gap between are wider than the list, the
	-- wider label is cut short, whole in its tooltip (the settings window
	-- footer's way, W.CutWidestButtons); each gets its own width back first.
	-- The tidy list's Select all and Abandon selected (#5077) take a line of
	-- their own above it.
	W.ShellUncutFooter(F.Switch)
	W.ShellUncutFooter(F.GuideMe)
	if switch then
		W.SetButtonText(F.Switch, carried and L["Make room in your quest log"] or L["Finished quests you're still carrying (%d)"]:format(#finished))
	end
	local shown, need = {}, 0
	if switch then shown[#shown + 1], need = F.Switch, F.Switch:GetWidth() end
	if guided then shown[#shown + 1], need = F.GuideMe, need + F.GuideMe:GetWidth() + (switch and FOOT_GAP or 0) end
	W.CutWidestButtons(shown, need - rowW)
	local foot = ((#shown > 0 and 1 or 0) + (bulk and 1 or 0)) * (BUTTON_H + ROW_GAP)
	-- The list: every row, at most MAX_ROWS of them in view, and no taller
	-- than the screen leaves room for (MARGIN above and below the window).
	local screen = UIParent:GetHeight() or 0
	local view = math.min(y, MAX_ROWS * (ROW_H + ROW_GAP))
	if screen > 0 then view = math.min(view, math.max(ROW_H + ROW_GAP, screen - MARGIN * 2 - top - foot - (PAD - 6))) end
	F.List:ClearAllPoints()
	F.List:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -top)
	F.List:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -top)
	F.List:SetHeight(math.max(1, view))
	F.List.Child:SetWidth(rowW)
	W.SetScrollContent(F.List, y, view)
	local under = top + view
	F.GuideMe:ClearAllPoints()
	F.GuideMe:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -under)
	F.GuideMe:SetShown(guided)
	F.SelectAll:SetShown(bulk)
	F.AbandonPicked:SetShown(bulk)
	if bulk then
		syncPicked()
		F.SelectAll:ClearAllPoints()
		F.SelectAll:SetPoint("TOPLEFT", F, "TOPLEFT", PAD - 8, -under)
		F.AbandonPicked:ClearAllPoints()
		F.AbandonPicked:SetPoint("TOPRIGHT", F, "TOPRIGHT", -PAD, -under)
	end
	if switch then
		F.Switch:ClearAllPoints()
		F.Switch:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(bulk and (under + BUTTON_H + ROW_GAP) or under))
	end
	F.Switch:SetShown(switch)
	F:SetHeight(under + foot + PAD - 6)
end

-- mode: nil (make room in the quest log), "carried" (all ready), "elsewhere"
-- (the off-route finished subset), the guide's end's "end", or "offroute"
-- (its "Not part of your route" alone: the cleanup nudge on a step);
-- guideId: the guide that ended, nil: the active tab's.
function UI.ShowQuestRoom(mode, guideId)
	if not F then build() end
	picked = {}
	F.psMode, F.psGuide = mode, guideId
	F:Show()
	F:Raise()
	UI.LayoutQuestRoom()
end

-- The hand-in guide for one quest, or for all finished quests from the
-- "Guide me to all" footer button and the guide window's menu.
-- -> its guide id, or nil with the reason in chat.
function UI.GuideCarried(quest)
	return ns.Handins.Start(quest)
end

ns.On("SHOW_QUEST_ROOM", function() UI.ShowQuestRoom() end)
ns.On("QUEST_LOG_REFRESH", function() UI.LayoutQuestRoom() end)
