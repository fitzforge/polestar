-- The current dungeon as a native All Objectives section.
local ADDON, ns = ...
local UI, W, L = ns.UI, ns.Widgets, ns.L
local Theme, C = ns.Theme, ns.Compat
local TR = UI.Trackers
local Native = {}
UI.DungeonObjectives = Native

local TEMPLATE = "ObjectiveTrackerModuleTemplate"
local WIDTH, ROW, LOOT_ROW, VISIBLE_ITEMS = 230, 18, 24, 8
local panel, loot, activeTracker, activeKey, activeView, activeRoster
local deferred = false
local requested = {}
local EMPTY = {}

function Native.IsActive() return activeTracker ~= nil end

local function hideTooltip(row)
	if GameTooltip:GetOwner() == row then GameTooltip:Hide() end
end

local function rowLabel(row, font)
	local text = row:CreateFontString(nil, "OVERLAY", font)
	text:SetPoint("LEFT", 26, 0)
	text:SetPoint("RIGHT", -8, 0)
	text:SetJustifyH("LEFT")
	text:SetWordWrap(false)
	return text
end

local function paintLootItem(row)
	local id = row.item
	local name = C.GetItemName(id)
	row.clientName = name
	if not name then
		local codex = ns.Codex
		name = ns.Names.Cached("item", id)
			or (codex.IsLoaded() and codex.EnglishName("item", id))
			or (requested[id] == false and L["Item data unavailable"] or L["Loading item..."])
	end
	row.text:SetText(name)
	if not row.itemIcon then
		row.itemIcon = C.ItemIcon(id)
		row.icon:SetTexture(row.itemIcon or 134400)
	end
end

local function requestItems(items, first, last)
	for index = first, math.min(last, #items) do
		local id = items[index]
		if requested[id] == nil then
			requested[id] = true
			C.RequestItem(id)
		end
	end
end

local function requestVisibleLoot()
	if not (loot:IsShown() and loot.boss and loot.boss.loot) then return end
	local offset = loot.list:GetVerticalScroll()
	local first = math.floor(offset / LOOT_ROW) + 1
	local last = math.ceil((offset + loot.list:GetHeight()) / LOOT_ROW)
	requestItems(loot.boss.loot, first, last)
end

local function makeLootRow(index)
	local row = CreateFrame("Button", nil, loot.list.Child)
	row:SetPoint("TOPLEFT", 0, -(index - 1) * LOOT_ROW)
	row:SetPoint("TOPRIGHT", 0, -(index - 1) * LOOT_ROW)
	row:SetHeight(LOOT_ROW)
	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(18, 18)
	row.icon:SetPoint("LEFT", 2, 0)
	row.text = rowLabel(row, "GameFontHighlightSmall")
	row:SetScript("OnEnter", ns.Safe(function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetHyperlink("item:" .. self.item)
		Theme.TipDots(GameTooltip)
		GameTooltip:Show()
	end))
	row:SetScript("OnLeave", hideTooltip)
	row:SetScript("OnHide", hideTooltip)
	loot.rows[index] = row
	return row
end

local function openLoot(row)
	local boss = row.boss
	hideTooltip(row)
	if loot and loot:IsShown() and loot.boss == boss then loot:Hide(); return end
	if not loot then
		loot = CreateFrame("Frame", nil, ns.UIParent)
		loot:SetFrameStrata("DIALOG")
		loot:SetClampedToScreen(true)
		loot:SetWidth(264)
		loot:EnableMouse(true)
		local bg = loot:CreateTexture(nil, "BACKGROUND")
		bg:SetAllPoints()
		bg:SetColorTexture(0.08, 0.06, 0.04, 0.97)
		local close = CreateFrame("Button", nil, loot, "UIPanelCloseButton")
		close:SetPoint("TOPRIGHT")
		close:SetScript("OnClick", function() loot:Hide() end)
		loot.title = loot:CreateFontString(nil, "ARTWORK", "GameFontNormal")
		loot.title:SetPoint("TOPLEFT", 10, -10)
		loot.title:SetPoint("RIGHT", close, "LEFT", -4, 0)
		loot.title:SetJustifyH("LEFT")
		loot.title:SetWordWrap(false)
		loot.empty = loot:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
		loot.empty:SetPoint("TOPLEFT", 10, -34)
		loot.empty:SetText(L["No known drops"])
		loot.list = W.Scroll(loot)
		loot.list:SetPoint("TOPLEFT", 8, -32)
		loot.list:SetPoint("TOPRIGHT", -8, -32)
		loot.list.Child:SetWidth(238)
		loot.list:HookScript("OnVerticalScroll", requestVisibleLoot)
		loot.rows = {}
		loot.byID = {}
	end

	loot.boss = boss
	loot:ClearAllPoints()
	loot:SetPoint("TOPRIGHT", row, "TOPLEFT", -6, 0)
	loot.title:SetText(boss.name or L["Boss"])
	local items = boss.loot or {}
	wipe(loot.byID)
	for index, id in ipairs(items) do
		local item = loot.rows[index] or makeLootRow(index)
		if item.item ~= id then item.item, item.clientName, item.itemIcon = id, nil, nil end
		if not item.clientName or not item.itemIcon then paintLootItem(item) end
		loot.byID[id] = item
		item:Show()
	end
	for index = #items + 1, #loot.rows do loot.rows[index]:Hide() end
	local height = math.max(LOOT_ROW, math.min(VISIBLE_ITEMS, #items) * LOOT_ROW)
	loot.empty:SetShown(#items == 0)
	loot.list:SetShown(#items > 0)
	loot.list:SetHeight(height)
	W.SetScrollContent(loot.list, #items * LOOT_ROW, height)
	W.ScrollTo(loot.list, 0)
	loot:SetHeight(height + 38)
	loot:Show()
	requestVisibleLoot()
end

local function makeBossRow(index)
	local row = ns.CreateFrameUnder("Button", nil, panel.list.Child)
	row:SetHeight(ROW)
	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
	row.mark = row:CreateTexture(nil, "ARTWORK")
	row.mark:SetPoint("LEFT", 7, 0)
	row.mark:SetSize(13, 13)
	row.mark:SetAtlas("UI-LFG-ReadyMark-Raid")
	row.text = rowLabel(row, "ObjectiveTrackerLineFont")
	row:SetScript("OnClick", ns.Safe(openLoot))
	row:SetScript("OnEnter", ns.Safe(function(self)
		if self.boss.loot then requestItems(self.boss.loot, 1, VISIBLE_ITEMS) end
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText(self.boss.name or L["Boss"])
		GameTooltip:AddLine(self.defeated and L["Defeated"] or L["Defeat not confirmed for this visit"])
		GameTooltip:AddLine(L["Click to view loot"])
		Theme.TipDots(GameTooltip)
		GameTooltip:Show()
	end))
	row:SetScript("OnLeave", hideTooltip)
	row:SetScript("OnHide", hideTooltip)
	panel.rows[index] = row
	return row
end

local function makeWingChoice()
	local row = ns.CreateFrameUnder("Button", nil, panel.list.Child)
	row:SetPoint("TOPLEFT")
	row:SetPoint("TOPRIGHT")
	row:SetHeight(ROW)
	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
	row.text = rowLabel(row, "GameFontNormalSmall")
	row:SetScript("OnClick", ns.Safe(function(self)
		if C.InCombat() then return end
		if W.MenuShown(self) then return W.HideMenu() end
		local Dungeons = ns.Dungeons
		local run = Dungeons and Dungeons.Run
		if not run then return end
		local parent, override = run.Key(), run.ViewOverride()
		local wings = parent and Dungeons.Wings(parent)
		if not wings then return end
		local function choose(view)
			if run.Key() == parent and not C.InCombat() then run.OverrideView(view) end
		end
		local items = {
			{ text = L["Automatic"], checked = not override, onClick = function() choose(nil) end },
			{ text = L["All bosses"], checked = override == parent, onClick = function() choose(parent) end },
		}
		for _, wing in ipairs(wings) do
			if not wing.entranceOnly then
				local view = wing.key
				items[#items + 1] = { text = L[wing.name], checked = override == view,
					onClick = function() choose(view) end }
			end
		end
		W.ShowMenu(self, items, { current = true, short = true })
	end))
	row:SetScript("OnHide", function(self)
		if W.MenuShown(self) then W.HideMenu() end
	end)
	return row
end

local function closeLoot()
	if loot then loot:Hide() end
end

local function layout(module)
	local list = module.list
	local room = module.availableHeight - module.contentsHeight + module.fromHeaderOffsetY
	module.hasContents = module.availableHeight >= module.contentsHeight
	if module:IsCollapsed() or module.parentContainer:IsCollapsed() then
		list:Hide()
		return
	end
	-- Leave some space for Blizzard's quest modules; longer lists scroll.
	list.height = math.min(list.contentHeight, 270, math.max(ROW, room - 90))
	-- LayoutBlock records when the first row does not fit so the next layout retries it.
	if module:LayoutBlock(list) then
		W.SetScrollContent(list, list.contentHeight, list.height)
	else
		list:Hide()
	end
end

local function buildPanel()
	local module = ns.CreateFrameUnder("Frame", nil, nil, TEMPLATE)
	module.uiOrder = 0
	module.LayoutContents = layout
	module.rows = {}
	module.Header.Text:SetWidth(181)
	module.count = module.Header:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	module.count:SetPoint("RIGHT", module.Header.MinimizeButton, "LEFT", -5, 0)

	local list = W.Scroll()
	list:SetParent(module.ContentsFrame)
	list.offsetX = 7
	list.Child:SetWidth(WIDTH)
	module.list = list
	list:HookScript("OnVerticalScroll", closeLoot)
	list:HookScript("OnHide", closeLoot)
	return module
end

local function deactivate()
	if not activeTracker then return end
	local tracker = activeTracker
	activeTracker, activeKey, activeView, activeRoster = nil, nil, nil, nil
	wipe(requested)
	if tracker:HasModule(panel) then tracker:RemoveModule(panel) end
	panel:Hide()
	closeLoot()
	ns.Fire("DUNGEON_OBJECTIVES_CHANGED", false)
end

local function eligibleTracker(Dungeons)
	if not (Dungeons and Dungeons.Run) or TR.Get("dungeon", "nativeObjectives") ~= true or TR.Get("dungeon", "enabled") == false
		or (ns.LiteMode and ns.LiteMode()) or not Dungeons.IsEnabled() or ns.Hidden() or ns.GamepadUI() then return end
	local inside, kind = C.IsInInstance()
	if not inside or kind ~= "party" then return end
	local rule = Enum and Enum.GameRule and Enum.GameRule.ObjectiveTrackerDisabled
	if rule and C_GameRules and C_GameRules.IsGameRuleActive
		and C_GameRules.IsGameRuleActive(rule) then return end
	local tracker = ObjectiveTrackerFrame
	if tracker and tracker.AddModule and tracker.RemoveModule and tracker.HasModule then return tracker end
end

local function paintDefeats(run)
	local defeated = 0
	for index = 1, panel.bossCount do
		local row = panel.rows[index]
		row.defeated = not not run.IsDefeated(row.boss.order)
		row.mark:SetShown(row.defeated)
		if row.defeated then defeated = defeated + 1 end
	end
	panel.count:SetText(panel.bossCount > 0 and ("%d/%d"):format(defeated, panel.bossCount) or "")
end

local function refresh()
	local Dungeons = ns.Dungeons
	local tracker = eligibleTracker(Dungeons)
	local run = tracker and Dungeons.Run
	local key = tracker and run.Key()
	local view = key and run.ViewKey()
	if (tracker or activeTracker) and C.InCombat() then
		if activeKey and key == activeKey and view == activeView then paintDefeats(run) else closeLoot() end
		deferred = true
		return
	end
	deferred = false
	if not key or (activeTracker and activeTracker ~= tracker) then deactivate() end
	if not key then return end

	local roster = view and Dungeons.Bosses(view) or EMPTY
	local choice = run.HasWings()
	if not panel then
		if not (C_XMLUtil and C_XMLUtil.GetTemplateInfo and C_XMLUtil.GetTemplateInfo(TEMPLATE)) then return end
		panel = buildPanel()
	end

	if activeKey ~= key or activeView ~= view or activeRoster ~= roster or panel.hasWingChoice ~= choice then
		local dungeon = Dungeons.Get(view or key)
		if not dungeon then deactivate(); return end
		closeLoot()
		if activeKey ~= key or activeView ~= view then
			wipe(requested)
			W.ScrollTo(panel.list, 0)
		end
		activeKey, activeView, activeRoster = key, view, roster
		panel:SetHeader(dungeon.name)
		panel.hasWingChoice = choice
		if choice then
			panel.wingChoice = panel.wingChoice or makeWingChoice()
			local wings = Dungeons.Wings(key)
			panel.wingChoice.text:SetText(wings[1].activity and (view and L["Change wing"] or L["Choose wing"]) or L["Change route"])
		end
		if panel.wingChoice then panel.wingChoice:SetShown(choice) end
		local count = 0
		for _, boss in ipairs(roster) do
			if not boss.role and type(boss.order) == "number" then
				count = count + 1
				local row = panel.rows[count] or makeBossRow(count)
				local offset = -(count - 1 + (choice and 1 or 0)) * ROW
				row:ClearAllPoints()
				row:SetPoint("TOPLEFT", 0, offset)
				row:SetPoint("TOPRIGHT", 0, offset)
				row.boss = boss
				row.text:SetText(boss.name or L["Boss"])
				row:Show()
			end
		end
		for index = count + 1, #panel.rows do panel.rows[index]:Hide() end
		panel.bossCount = count
	end
	local height = (panel.bossCount + (choice and 1 or 0)) * ROW
	local changedHeight = panel.list.contentHeight ~= height
	panel.list.contentHeight = height
	local attached = tracker:HasModule(panel)
	if height > 0 then
		paintDefeats(run)
		if not attached then tracker:AddModule(panel) end
		-- AddModule only invalidates the container. A reused panel can still be hidden.
		if not attached or changedHeight then panel:MarkDirty() end
	elseif attached then
		tracker:RemoveModule(panel)
		panel:Hide()
	end
	if not activeTracker then
		activeTracker = tracker
		ns.Fire("DUNGEON_OBJECTIVES_CHANGED", true)
	end
end

ns.On("DUNGEON_RUN_CHANGED", refresh)
ns.On("MODE_CHANGED", refresh)
ns.On("POLESTAR_HIDDEN", refresh)
ns.On("NAMES_LOADED", refresh)
ns.On("SETTING_CHANGED", function(path)
	if path == "" or path == "dungeons" or path == "dungeons.enabled" or path == "trackers" or path == "trackers.dungeon"
		or path == "trackers.dungeon.enabled" or path == "trackers.dungeon.nativeObjectives" then refresh() end
end)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	if not deferred then return end
	local Dungeons = ns.Dungeons
	if eligibleTracker(Dungeons) and not Dungeons.Run.Key() then
		Dungeons.Run.Check()
	end
	refresh()
end)
local function itemArrived(_, id, success)
	if not activeTracker then return end
	id = C.Readable(id)
	if type(id) ~= "number" then return end
	if requested[id] ~= nil then
		success = C.Readable(success)
		if type(success) == "boolean" then requested[id] = success end
	end
	local row = loot and loot:IsShown() and loot.byID[id]
	if row and (not row.clientName or not row.itemIcon) then paintLootItem(row) end
end
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", itemArrived)
ns.RegisterEvent("ITEM_DATA_LOAD_RESULT", itemArrived)
