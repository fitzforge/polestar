-- Quest menus can search guides or start a guide for the selected quest.
-- Forever's MENU_QUEST_MAP_LOG_TITLE owns questID; Blizzard's tracker menu owns
-- a container, so resolve its block before the menu takes the mouse focus, and
-- fall back to owner.questID for custom trackers using the same menu tag.
local ADDON, ns = ...
local UI, L, C = ns.UI, ns.L, ns.Compat
local readable = C.Readable

local function questID(value)
	value = readable(value)
	if type(value) == "number" and value > 0 and value < math.huge and value % 1 == 0 then return value end
end

local function ownerQuest(owner)
	owner = readable(owner)
	if type(owner) == "table" and not (owner.IsForbidden and owner:IsForbidden()) then
		return questID(owner.questID)
	end
end

local function trackerQuest()
	if not GetMouseFoci then return end
	for _, focus in ipairs(GetMouseFoci()) do
		local frame = focus
		while frame do
			if frame.IsForbidden and frame:IsForbidden() then break end
			local module = frame.parentModule
			if module and (module == QuestObjectiveTracker or module == CampaignQuestObjectiveTracker) then
				local id = questID(frame.id)
				if id and module.GetExistingBlock and module:GetExistingBlock(id) == frame then return id end
			end
			frame = frame.GetParent and frame:GetParent()
		end
	end
end

-- Blizzard menu layout can invoke protected Smart Navigation.
local function canUseMenu()
	return not C.InCombat() and not ns.GamepadUI()
		and not (InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled())
end

local function add(root, id)
	if not canUseMenu() or not id or ns.Hidden() then return end
	root:QueueDivider()
	root:CreateButton(L["Polestar"] .. ": " .. L["Show in Guides"], function()
		UI.Picker.ShowQuest(id)
	end)
	if ns.Get("lookup.enabled") then
		root:CreateButton(L["Polestar"] .. ": " .. L["Start quest guide"], function()
			local guide, reason = ns.Lookup.Guide("quest", id)
			if guide then return end
			if reason == "tabs" then ns.Print(L["Six tabs is the limit. Close one to open another."]) end
			UI.Picker.ShowQuest(id)
		end)
	end
	-- The group finder, while it is on (Quests/GroupFinder.lua): players on this quest, whatever the route.
	local GF = ns.GroupFinder
	if GF and GF.QuestMenuWanted(id) then
		root:CreateButton(L["Polestar"] .. ": " .. L["Find a group for this quest"], function() GF.FindFor(id) end)
	end
end

local function setupDetails()
	local details = QuestMapFrame and QuestMapFrame.DetailsFrame
	if not details or not MenuUtil or not MenuUtil.CreateContextMenu then return end
	local header = details.BackFrame or details
	local icon = "Interface\\AddOns\\" .. ADDON .. "\\Media\\UI\\logo"
	local button = ns.CreateFrameUnder("Button", nil, header)
	button:SetSize(26, 26)
	local border = button:CreateTexture(nil, "BACKGROUND")
	border:SetAllPoints()
	border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
	border:SetTexCoord(0, 0.58, 0, 0.58)
	local image = button:CreateTexture(nil, "ARTWORK")
	image:SetPoint("CENTER", button, "CENTER", 1, 0)
	image:SetSize(18, 18)
	image:SetTexture(icon)
	local mask = button:CreateMaskTexture()
	mask:SetAllPoints(image)
	mask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
	image:AddMaskTexture(mask)
	button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
	if header.BackButton then
		button:SetPoint("LEFT", header.BackButton, "RIGHT", 4, 0)
	else
		button:SetPoint("TOPLEFT", header, "TOPLEFT", 12, -2)
	end
	button:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText(L["Polestar"])
		GameTooltip:AddLine(L["Click to show quest guide actions."], 1, 1, 1)
		if ns.Theme then ns.Theme.TipDots(GameTooltip) end
		GameTooltip:Show()
	end)
	button:HookScript("OnLeave", function() GameTooltip:Hide() end)
	button:SetFrameLevel(header:GetFrameLevel() + 3)
	local function selectedQuest()
		return questID(details.questID) or questID(C_QuestLog and C_QuestLog.GetSelectedQuest and C_QuestLog.GetSelectedQuest())
	end
	local function refresh()
		button:SetShown(details:IsShown() and selectedQuest() ~= nil and not ns.Hidden() and not (ns.LiteMode and ns.LiteMode()))
	end
	button:SetScript("OnClick", ns.Hook("click QuestLinks button", function(self)
		if not canUseMenu() then return end
		local id = selectedQuest()
		if not id or ns.Hidden() or (ns.LiteMode and ns.LiteMode()) then return end
		MenuUtil.CreateContextMenu(self, function(_, root)
			add(root, id)
		end)
	end))
	details:HookScript("OnShow", function()
		ns.After(0, refresh)
	end)
	ns.On("POLESTAR_HIDDEN", refresh)
	ns.On("MODE_CHANGED", refresh)
	refresh()
end

ns.OnLogin(function()
	if ns.GamepadUI() or not (Menu and Menu.ModifyMenu) then return end
	Menu.ModifyMenu("MENU_QUEST_MAP_LOG_TITLE", function(owner, root)
		if not canUseMenu() then return end
		if ns.LiteMode and ns.LiteMode() then return end
		add(root, ownerQuest(owner))
	end)
	Menu.ModifyMenu("MENU_QUEST_OBJECTIVE_TRACKER", function(owner, root)
		if not canUseMenu() then return end
		if ns.LiteMode and ns.LiteMode() then return end
		add(root, trackerQuest() or ownerQuest(owner))
	end)
	setupDetails()
end)
