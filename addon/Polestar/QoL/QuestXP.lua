-- Completed quest rewards on the game's XP bar. The native XP and rested fills stay untouched.
local ADDON, ns = ...
local L, QoL, C = ns.L, ns.QoL, ns.Compat
local min, max, format = math.min, math.max, string.format

local QuestXP = { total = 0, count = 0 }
QoL.QuestXP = QuestXP

local frame
local hookedShows, hookedTips, hookedRested = {}, {}, {}
local excluded = {}
-- dirty: a quest may have become ready to hand in, or stopped being (a
-- quest-log change); the XP of a kill alone leaves the total as it is.
local dirty = true
-- The quests in the log as last listed, and the log's entry count then: the
-- list is read again only when a quest comes or goes (or a header folds),
-- not on each QUEST_LOG_UPDATE of a kill. nil: list it again.
local logQuests, logEntries
-- questID -> its reward XP at rewardLevel (positive answers only: one the
-- client can't give yet is asked again).
local rewards, rewardLevel = {}, nil
-- What the overlay was last drawn for (draw); a refresh that changes none
-- of it leaves the drawing as it is.
local drawnXp, drawnLimit, drawnTotal, drawnTick
local schedule
local SAGE_R, SAGE_G, SAGE_B = 91 / 255, 149 / 255, 80 / 255

local function draw()
	if not frame then return end
	if ns.Hidden() or not QoL.On("questXPOverlay") then frame:Hide(); return end
	local xp, limit, total = QuestXP.xp, QuestXP.limit, QuestXP.total
	drawnXp, drawnLimit, drawnTotal = xp, limit, total
	drawnTick = frame.restedTick ~= nil and frame.restedTick:IsShown()
	if not (xp and limit and limit > 0 and total > 0) then frame:Hide(); return end
	local start = min(1, max(0, xp / limit))
	local finish = min(1, max(start, (xp + total) / limit))
	local width = frame:GetWidth() or 0
	if finish <= start or width <= 0 then frame:Hide(); return end
	local height = frame:GetHeight()
	local inset = min(2, width / 4, height / 4)
	local innerLeft = max(start * width, inset)
	local innerRight = min(finish * width, width - inset)
	local tintWidth = innerRight - innerLeft
	local tint = frame.Tint
	tint:SetShown(tintWidth > 0 and height > 0)
	if tint:IsShown() then
		tint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", innerLeft, inset - 0.5)
		tint:SetSize(tintWidth - min(1, tintWidth / 2), height - 2 * inset)
	end
	frame.Rested:SetShown(tint:IsShown() and frame.restedTick ~= nil and frame.restedTick:IsShown())
	frame.LevelLabel:SetShown(xp + total >= limit)
	frame:Show()
end

-- FlareUI's XP bar draws its own quest XP overlay when actionbars.xpbar.questXP
-- is on; skip Polestar's overlay and tooltip lines there so the two never stack.
local function flareHasQuestXP(bar)
	local flare = _G.FlareUI_XPBar
	if not (type(flare) == "table" and type(flare.Left) == "table" and bar == flare.Left) then return false end
	local F = _G.FlareUI
	local xpbar = type(F) == "table" and type(F.db) == "table" and type(F.db.profile) == "table"
		and type(F.db.profile.actionbars) == "table" and F.db.profile.actionbars.xpbar
	return type(xpbar) == "table" and xpbar.questXP ~= false
end

local function attach(bar)
	if not frame then
		frame = ns.CreateFrameUnder("Frame", nil, bar)
		frame:EnableMouse(false)
		frame:SetAlpha(0.8)
		frame.Tint = frame:CreateTexture(nil, "OVERLAY")
		frame.Tint:SetTexture(ns.Theme.Media("white"))
		if frame.Tint.SetGradient and CreateColor then
			frame.Tint:SetGradient("VERTICAL", CreateColor(SAGE_R * 0.65, SAGE_G * 0.65, SAGE_B * 0.65, 0.5), CreateColor(SAGE_R * 1.35, SAGE_G * 1.35, SAGE_B * 1.35, 0.5))
		else
			frame.Tint:SetVertexColor(SAGE_R * 1.08, SAGE_G * 1.08, SAGE_B * 1.08, 0.5)
		end
		local mask = frame:CreateMaskTexture()
		mask:SetAtlas("UI-HUD-ExperienceBar-Fill-Experience", false, nil, true, "CLAMPTOBLACKADDITIONAL", "CLAMPTOBLACKADDITIONAL")
		mask:SetAllPoints(frame)
		frame.Tint:AddMaskTexture(mask)
		local rested = ns.CreateFrameUnder("Frame", nil, frame)
		rested:EnableMouse(false)
		local pip = rested:CreateTexture(nil, "OVERLAY")
		pip:SetAtlas("UI-HUD-ExperienceBar-Frame-Pip")
		pip:SetAllPoints(rested)
		pip:SetDesaturated(true)
		pip:SetVertexColor(0.55, 0.85, 1)
		frame.Rested = rested
		frame.LevelLabel = frame:CreateFontString(nil, "OVERLAY")
		if ns.Theme and ns.Theme.Font then ns.Theme.Font(frame.LevelLabel, "small") end
		if ns.Theme and ns.Theme.SetOutline then ns.Theme.SetOutline(frame.LevelLabel, true) end
		frame.LevelLabel:SetText(L["+1 level"])
		frame.LevelLabel:SetTextColor(SAGE_R, SAGE_G, SAGE_B, 1)
		frame.LevelLabel:SetPoint("BOTTOMLEFT", frame, "TOPLEFT", 0, 2)
		frame:SetScript("OnSizeChanged", draw)
		QuestXP.frame = frame
	end
	local moved = frame.bar ~= bar
	if moved then
		frame.bar = bar
		frame:SetParent(bar)
		frame:ClearAllPoints()
		frame:SetAllPoints(type(bar.StatusBar) == "table" and bar.StatusBar or bar)
	end
	-- Strata and levels only where they differ: each set re-sorts the frame
	-- and its children, and a refresh runs on every kill's XP.
	local barStrata = bar.GetFrameStrata and bar:GetFrameStrata() or "MEDIUM"
	if frame:GetFrameStrata() ~= barStrata then frame:SetFrameStrata(barStrata) end
	local overlay = type(bar.OverlayFrame) == "table" and bar.OverlayFrame or nil
	local level = overlay and overlay.GetFrameLevel and max(1, overlay:GetFrameLevel() - 1) or ((bar:GetFrameLevel() or 1) + 1)
	if frame:GetFrameLevel() ~= level then frame:SetFrameLevel(level) end
	local tick = type(bar.ExhaustionTick) == "table" and bar.ExhaustionTick or nil
	local rested = frame.Rested
	local strata = frame:GetFrameStrata()
	if rested:GetFrameStrata() ~= strata then rested:SetFrameStrata(strata) end
	local restedLevel = max(frame:GetFrameLevel(), tick and tick:GetFrameLevel() or 0) + 1
	if rested:GetFrameLevel() ~= restedLevel then rested:SetFrameLevel(restedLevel) end
	if tick ~= frame.restedTick then
		frame.restedTick = tick
		rested:ClearAllPoints()
		if tick then rested:SetAllPoints(tick) end
	end
	if not moved and frame:IsShown() and drawnXp == QuestXP.xp and drawnLimit == QuestXP.limit
		and drawnTotal == QuestXP.total and drawnTick == (tick ~= nil and tick:IsShown()) then
		return
	end
	draw()
end

local function xpTooltip()
	return GetAppropriateTooltip and GetAppropriateTooltip() or GameTooltip
end

-- Whether `owner` is FlareUI_XPBar.Left currently displaying a non-XP bar
-- (Reputation, Honor, Pet XP): never attach an Experience/Quest XP tooltip there.
local function isFlareNonXP(owner)
	local flare = _G.FlareUI_XPBar
	if not (type(flare) == "table" and type(flare.Left) == "table" and owner == flare.Left) then return false end
	local info = owner.info
	if type(info) == "table" and info.kind ~= nil and info.kind ~= "xp" then return true end
	return owner ~= QoL.XPMark.Bar()
end

local function tooltip(owner)
	if ns.Hidden() or not QoL.On("questXPOverlay") or QuestXP.total <= 0
		or not (QuestXP.limit and QuestXP.limit > 0)
		or flareHasQuestXP(owner) or isFlareNonXP(owner) then
		return
	end
	local tip = xpTooltip()
	if not tip then return end
	if tip:IsShown() then
		local currentOwner = tip:GetOwner()
		if currentOwner ~= UIParent and currentOwner ~= owner then return end
	else
		tip:SetOwner(owner, "ANCHOR_TOP")
		tip:SetText(L["Experience"])
		tip:AddDoubleLine(L["Current XP"], format("%d / %d (%.1f%%)", QuestXP.xp, QuestXP.limit, QuestXP.xp / QuestXP.limit * 100))
		local rested = C.Readable(GetXPExhaustion and GetXPExhaustion())
		if type(rested) == "number" and rested > 0 then
			tip:AddDoubleLine(L["Rested XP"], format("%d", rested))
		end
	end
	tip:AddLine(" ")
	tip:AddDoubleLine(L["Completed quests"], format("%d", QuestXP.count))
	tip:AddDoubleLine(L["Pending quest XP"], format("+%d (%.1f%%)", QuestXP.total, QuestXP.total / QuestXP.limit * 100), SAGE_R, SAGE_G, SAGE_B, SAGE_R, SAGE_G, SAGE_B)
	if QuestXP.xp + QuestXP.total >= QuestXP.limit then
		tip:AddLine(L["After turn-ins: at least +1 level"], SAGE_R, SAGE_G, SAGE_B)
	else
		local projected = QuestXP.xp + QuestXP.total
		tip:AddDoubleLine(L["XP after turn-ins"], format("%d / %d (%.1f%%)", projected, QuestXP.limit, projected / QuestXP.limit * 100), SAGE_R, SAGE_G, SAGE_B, SAGE_R, SAGE_G, SAGE_B)
		tip:AddDoubleLine(L["XP remaining after turn-ins"], format("%d", QuestXP.limit - projected))
	end
	if ns.Theme and ns.Theme.TipDots then ns.Theme.TipDots(tip) end
	tip:Show()
end

local function hideOwnedTooltip(owner)
	local tip = xpTooltip()
	if tip and tip:GetOwner() == owner then tip:Hide() end
end

local function hookTooltip(owner)
	if hookedTips[owner] then return end
	owner:HookScript("OnEnter", tooltip)
	owner:HookScript("OnLeave", hideOwnedTooltip)
	hookedTips[owner] = true
end

local function hook(bar)
	if not hookedShows[bar] then
		bar:HookScript("OnShow", function() schedule() end)
		hookedShows[bar] = true
	end
	hookTooltip(bar)
	local tick = bar.ExhaustionTick
	if type(tick) == "table" then
		hookTooltip(tick)
		if not hookedRested[tick] then
			tick:HookScript("OnShow", schedule)
			tick:HookScript("OnHide", schedule)
			hookedRested[tick] = true
		end
	end
end

local function hookBars()
	local info, manager = StatusTrackingBarInfo, StatusTrackingBarManager
	local exp = type(info) == "table" and type(info.BarsEnum) == "table" and info.BarsEnum.Experience
	local containers = exp and type(manager) == "table" and manager.barContainers
	if type(containers) == "table" then
		for i = 1, #containers do
			local bars = containers[i].bars
			local bar = type(bars) == "table" and bars[exp]
			if bar and bar.HookScript then hook(bar) end
		end
	end
	local flare = _G.FlareUI_XPBar
	if type(flare) == "table" then
		if flare.HookScript and not hookedShows[flare] then
			flare:HookScript("OnShow", function() schedule() end)
			hookedShows[flare] = true
		end
		local left = flare.Left
		if type(left) == "table" and left.HookScript then hook(left) end
	end
end

-- Whether `bar` is hidden by its own container or another UI addon rather than
-- by Alt+Z hiding UIParent: a parked hidden Blizzard bar must not keep or
-- compute a quest XP overlay while UIParent is shown (or while an ancestor
-- below UIParent is hidden).
local function hiddenByParent(bar)
	if not (bar.IsVisible and not bar:IsVisible()) then return false end
	if UIParent and UIParent.IsShown and not UIParent:IsShown() then
		local p = bar.GetParent and bar:GetParent()
		while p and p ~= UIParent do
			if p.IsShown and not p:IsShown() then return true end
			p = p.GetParent and p:GetParent()
		end
		return false
	end
	return true
end

function QuestXP.Refresh()
	if not QoL.On("questXPOverlay") then
		if frame then frame:Hide() end
		return
	end
	hookBars()
	local bar = QoL.XPMark.Bar()
	if not bar or flareHasQuestXP(bar) or hiddenByParent(bar) then
		if frame then frame:Hide() end
		QuestXP.total, QuestXP.count = 0, 0
		dirty = true
		return
	end
	local xp = C.Readable(UnitXP and UnitXP("player"))
	local limit = C.Readable(UnitXPMax and UnitXPMax("player"))
	local level = C.Readable(UnitLevel and UnitLevel("player"))
	local cap = C.Readable(GetMaxPlayerLevel and GetMaxPlayerLevel())
	if type(xp) ~= "number" or type(limit) ~= "number" or limit <= 0 or (cap and level and level >= cap) then
		if frame then frame:Hide() end
		QuestXP.total, QuestXP.count = 0, 0
		return
	end
	if dirty then
		local total, count = 0, 0
		for id in pairs(excluded) do if not C.IsOnQuest(id) then excluded[id] = nil end end
		if type(GetQuestLogRewardXP) == "function" then
			local QL = C_QuestLog
			local entries = QL and QL.GetNumQuestLogEntries and QL.GetNumQuestLogEntries() or 0
			if not logQuests or entries ~= logEntries then logQuests, logEntries = C.GetLogQuests(), entries end
			if rewardLevel ~= level then
				for id in pairs(rewards) do rewards[id] = nil end
				rewardLevel = level
			end
			for _, questID in ipairs(logQuests) do
				if not excluded[questID] and C.IsQuestReadyForTurnIn(questID) then
					local reward = rewards[questID]
					if not reward then
						local ok, xpOf = pcall(GetQuestLogRewardXP, questID)
						xpOf = ok and C.Readable(xpOf) or nil
						if type(xpOf) == "number" and xpOf > 0 then reward, rewards[questID] = xpOf, xpOf end
					end
					if reward then total, count = total + reward, count + 1 end
				end
			end
		end
		QuestXP.total, QuestXP.count = total, count
		dirty = false
	end
	QuestXP.xp, QuestXP.limit = xp, limit
	if QuestXP.total > 0 then attach(bar)
	elseif frame then frame:Hide() end
end

schedule = QoL.Coalesce(QuestXP.Refresh)
local function rescan()
	dirty = true
	schedule()
end
-- A quest came or went: list the log again (QUEST_DATA_LOAD_RESULT, a
-- level and a login: ask the client every reward XP again too).
local function relist()
	logQuests = nil
	rescan()
end
local key = "questXPOverlay"
QoL.WhileOn(key, "QUEST_LOG_UPDATE", rescan)
for _, event in ipairs({ "QUEST_DATA_LOAD_RESULT", "PLAYER_LEVEL_UP", "PLAYER_ENTERING_WORLD" }) do
	QoL.WhileOn(key, event, function()
		for id in pairs(rewards) do rewards[id] = nil end
		relist()
	end)
end
QoL.WhileOn(key, "PLAYER_XP_UPDATE", schedule)
for _, event in ipairs({ "QUEST_TURNED_IN", "QUEST_REMOVED" }) do
	QoL.WhileOn(key, event, function(_, id)
		id = C.Readable(id)
		if type(id) == "number" then excluded[id] = true end
		relist()
	end)
end
QoL.WhileOn(key, "QUEST_ACCEPTED", function(_, id)
	id = C.Readable(id)
	if type(id) == "number" then excluded[id] = nil end
	relist()
end)
ns.OnLogin(relist)
ns.On("POLESTAR_HIDDEN", function(hidden)
	if hidden then draw() else schedule() end
end)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol" or path == "" or path == "qol." .. key then
		if not QoL.On(key) then
			for id in pairs(excluded) do excluded[id] = nil end
		end
		rescan()
	end
end)
