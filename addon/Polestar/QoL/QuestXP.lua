-- Completed quest rewards on the game's XP bar. The native XP and rested fills stay untouched.
local ADDON, ns = ...
local L, QoL, C = ns.L, ns.QoL, ns.Compat
local min, max, format = math.min, math.max, string.format

-- total, count: the ready quests that count; left: those the player left out (QuestXP.SetCounted).
local QuestXP = { total = 0, count = 0, left = 0 }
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
-- The ready quests with an XP reward, counted or left out, in log order: the
-- right-click menu's rows. Refilled in place on each scan.
local ready = {}
-- The player's choices (CharState().questXPOff): quest id -> true, left out.
local function leftOut() return ns.CharState().questXPOff end
-- What the overlay was last drawn for (draw); a refresh that changes none
-- of it leaves the drawing as it is.
local drawnXp, drawnLimit, drawnTotal, drawnTick, drawnVert
local schedule
local SAGE_R, SAGE_G, SAGE_B = 91 / 255, 149 / 255, 80 / 255

local function isVertical(fill)
	if type(fill) ~= "table" or type(fill.GetOrientation) ~= "function" then return false end
	local ok, orient = pcall(fill.GetOrientation, fill)
	return ok and orient == "VERTICAL"
end

local function draw()
	if not frame then return end
	if ns.Hidden() or not QoL.On("questXPOverlay") then frame:Hide(); return end
	local xp, limit, total = QuestXP.xp, QuestXP.limit, QuestXP.total
	local vertical = isVertical(frame.fill or frame.bar)
	drawnXp, drawnLimit, drawnTotal, drawnVert = xp, limit, total, vertical
	drawnTick = frame.restedTick ~= nil and frame.restedTick:IsShown()
	if not (xp and limit and limit > 0 and total > 0) then frame:Hide(); return end
	local start = min(1, max(0, xp / limit))
	local finish = min(1, max(start, (xp + total) / limit))
	local width = frame:GetWidth() or 0
	local height = frame:GetHeight() or 0
	if finish <= start or width <= 0 or height <= 0 then frame:Hide(); return end
	local inset = min(2, width / 4, height / 4)
	local tint = frame.Tint
	if vertical then
		local innerBottom = max(start * height, inset)
		local innerTop = min(finish * height, height - inset)
		local tintHeight = innerTop - innerBottom
		tint:SetShown(tintHeight > 0 and width > 0)
		if tint:IsShown() then
			tint:ClearAllPoints()
			tint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", inset, innerBottom)
			tint:SetSize(width - 2 * inset, tintHeight - min(1, tintHeight / 2))
		end
	else
		local innerLeft = max(start * width, inset)
		local innerRight = min(finish * width, width - inset)
		local tintWidth = innerRight - innerLeft
		tint:SetShown(tintWidth > 0 and height > 0)
		if tint:IsShown() then
			tint:ClearAllPoints()
			tint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", innerLeft, inset - 0.5)
			tint:SetSize(tintWidth - min(1, tintWidth / 2), height - 2 * inset)
		end
	end
	frame.Rested:SetShown(tint:IsShown() and frame.restedTick ~= nil and frame.restedTick:IsShown())
	frame.LevelLabel:SetShown(xp + total >= limit)
	frame:Show()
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
		frame:SetScript("OnSizeChanged", ns.Hook("size QuestXP frame", draw))
		QuestXP.frame = frame
	end
	local fill = QoL.XPMark.Fill(bar)
	local moved = frame.bar ~= bar or frame.fill ~= fill
	if moved then
		frame.bar, frame.fill = bar, fill
		frame:SetParent(bar)
		frame:ClearAllPoints()
		frame:SetAllPoints(fill)
	end
	-- Strata and levels only where they differ: each set re-sorts the frame
	-- and its children, and a refresh runs on every kill's XP.
	local barStrata = bar.GetFrameStrata and bar:GetFrameStrata() or "MEDIUM"
	if frame:GetFrameStrata() ~= barStrata then frame:SetFrameStrata(barStrata) end
	local overlay = QoL.XPMark.Overlay(bar)
	local baseLevel = max(bar.GetFrameLevel and bar:GetFrameLevel() or 1, fill.GetFrameLevel and fill:GetFrameLevel() or 1)
	local level = overlay and overlay.GetFrameLevel and max(1, overlay:GetFrameLevel() - 1) or (baseLevel + 1)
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
		and drawnTotal == QuestXP.total and drawnTick == (tick ~= nil and tick:IsShown())
		and drawnVert == isVertical(fill) then
		return
	end
	draw()
end

local function xpTooltip()
	return GetAppropriateTooltip and GetAppropriateTooltip() or GameTooltip
end

-- Whether `owner` is a suite XP bar frame that is not currently showing XP
-- (e.g. FlareUI_XPBar.Left displaying Reputation/Honor/Pet XP, or ElvUI's
-- holder while its Experience StatusBar is hidden).
local function isInactiveSuiteBar(owner)
	local flare = _G.FlareUI_XPBar
	if type(flare) == "table" and type(flare.Left) == "table" and owner == flare.Left then
		local info = owner.info
		if type(info) == "table" and info.kind ~= nil and info.kind ~= "xp" then return true end
		return owner ~= QoL.XPMark.Bar()
	end
	if owner == _G.ElvUI_ExperienceBarHolder then
		local fill = _G.ElvUI_ExperienceBar
		if type(fill) == "table" and fill.IsShown and not fill:IsShown() then return true end
	end
	return false
end

local function tooltip(owner)
	if ns.Hidden() or not QoL.On("questXPOverlay") or (QuestXP.total <= 0 and QuestXP.left <= 0)
		or not (QuestXP.limit and QuestXP.limit > 0)
		or isInactiveSuiteBar(owner) then
		return
	end
	local tip = xpTooltip()
	if not tip then return end
	if tip:IsShown() then
		local currentOwner = tip:GetOwner()
		if currentOwner ~= UIParent and currentOwner ~= owner then return end
	else
		-- A bar configured as click-through with mouseover fade suppresses its own tooltip:
		-- never pop a fallback Experience tooltip (or advertise right-click) when clicks are off.
		if owner.IsMouseClickEnabled and owner:IsMouseClickEnabled() == false then return end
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
	if QuestXP.left > 0 then tip:AddLine(format(L["%d left out"], QuestXP.left), 0.6, 0.6, 0.6) end
	tip:AddLine(L["Right-click to choose which quests count"], 0.6, 0.6, 0.6)
	if ns.Theme and ns.Theme.TipDots then ns.Theme.TipDots(tip) end
	tip:Show()
end

local function hideOwnedTooltip(owner)
	local tip = xpTooltip()
	if tip and tip:GetOwner() == owner then tip:Hide() end
end

-- The right-click menu: the ready quests, each with its XP, ticked while it
-- counts. A click flips one and opens the menu again, so several can be
-- flipped in a row. Polestar's own menu (Widgets.ShowMenu), never the game's
-- dropdown, and nothing on the bar but a hooked script: no secure frame is
-- touched, in combat or out. A counted row: its name in the text colour and
-- its XP in the bar's sage; a left-out one all in textDim, hovered or not,
-- its tick slot empty (the menu keeps the slot on every row).
local SAGE_HEX = format("%02x%02x%02x", math.floor(SAGE_R * 255 + 0.5), math.floor(SAGE_G * 255 + 0.5), math.floor(SAGE_B * 255 + 0.5))
function QuestXP.MenuItems()
	local off, items = leftOut(), {}
	items[1] = { heading = true, text = L["Quests that count on the XP bar"] }
	for _, id in ipairs(ready) do
		local q = id
		local title, xp = C.GetQuestTitle(q) or format("#%d", q), rewards[q] or 0
		local out = off[q] == true
		items[#items + 1] = {
			text = out and format("%s  +%d", title, xp) or format("%s  |cff%s+%d|r", title, SAGE_HEX, xp),
			checked = not out,
			color = out and "textDim" or nil,
			onClick = function() QuestXP.SetCounted(q, off[q] == true) end,
		}
	end
	return items
end

function QuestXP.ShowMenu(owner)
	local W = ns.Widgets
	if not (W and W.ShowMenu) or #ready == 0 then return end
	hideOwnedTooltip(owner)
	QuestXP.menuOwner = owner
	W.ShowMenu(owner, QuestXP.MenuItems(), { point = "BOTTOM", relPoint = "TOP", x = 0, y = 4, short = true })
end

-- Count a ready quest on the bar again (counted) or leave it out; kept per
-- character until the quest leaves the log.
function QuestXP.SetCounted(questID, counted)
	leftOut()[questID] = (not counted) or nil
	dirty = true
	QuestXP.Refresh()
	if QuestXP.menuOwner and #ready > 0 then QuestXP.ShowMenu(QuestXP.menuOwner) end
end

-- Whether the menu has rows to open on: quest XP on, Polestar shown, and a ready quest with an XP reward. The
-- guide window's XP line (UI/GuideFrame.lua) opens it too, for a UI whose own XP bar takes no clicks.
function QuestXP.CanChoose()
	return QoL.On("questXPOverlay") and not ns.Hidden() and #ready > 0
end

local function rightClick(owner, button)
	if button == "RightButton" and QuestXP.CanChoose() and not isInactiveSuiteBar(owner) then QuestXP.ShowMenu(owner) end
end

local function hookTooltip(owner)
	if hookedTips[owner] or not owner.HookScript then return end
	pcall(owner.HookScript, owner, "OnEnter", tooltip)
	pcall(owner.HookScript, owner, "OnLeave", hideOwnedTooltip)
	pcall(owner.HookScript, owner, "OnMouseUp", rightClick)
	hookedTips[owner] = true
end

local function hookShow(bar)
	if not hookedShows[bar] and bar.HookScript then
		pcall(bar.HookScript, bar, "OnShow", schedule)
		hookedShows[bar] = true
	end
end

local function hook(bar)
	hookShow(bar)
	hookTooltip(bar)
	local tick = bar.ExhaustionTick
	if type(tick) == "table" then
		hookTooltip(tick)
		if not hookedRested[tick] and tick.HookScript then
			pcall(tick.HookScript, tick, "OnShow", schedule)
			pcall(tick.HookScript, tick, "OnHide", schedule)
			hookedRested[tick] = true
		end
	end
end

local function hookBars()
	QoL.XPMark.ForEachBar(hook, hookShow)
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
	-- A bar another UI hides (its own XP bars drawn instead), or none: no overlay, but the ready quests are still
	-- listed for the guide window's XP line's menu (QuestXP.CanChoose).
	local bar = QoL.XPMark.Bar()
	if bar and hiddenByParent(bar) then bar = nil end
	local xp = C.Readable(UnitXP and UnitXP("player"))
	local limit = C.Readable(UnitXPMax and UnitXPMax("player"))
	local level = C.Readable(UnitLevel and UnitLevel("player"))
	local cap = C.Readable(GetMaxPlayerLevel and GetMaxPlayerLevel())
	if type(xp) ~= "number" or type(limit) ~= "number" or limit <= 0 or (cap and level and level >= cap) then
		if frame then frame:Hide() end
		QuestXP.total, QuestXP.count, QuestXP.left = 0, 0, 0
		for i = #ready, 1, -1 do ready[i] = nil end
		dirty = true
		return
	end
	if dirty then
		local total, count, left = 0, 0, 0
		local off = leftOut()
		for i = #ready, 1, -1 do ready[i] = nil end
		for id in pairs(excluded) do if not C.IsOnQuest(id) then excluded[id] = nil end end
		if type(GetQuestLogRewardXP) == "function" then
			local QL = C_QuestLog
			local entries = QL and QL.GetNumQuestLogEntries and QL.GetNumQuestLogEntries() or 0
			if not logQuests or entries ~= logEntries then
				logQuests, logEntries = C.GetLogQuests(), entries
				-- A choice outlives its quest only until the quest leaves the log; a log
				-- not read yet (no entries at login) forgets nothing.
				if entries > 0 then
					for id in pairs(off) do
						if not C.IsOnQuest(id) then off[id] = nil end
					end
				end
			end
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
					if reward then
						ready[#ready + 1] = questID
						if off[questID] then left = left + 1
						else total, count = total + reward, count + 1 end
					end
				end
			end
		end
		QuestXP.total, QuestXP.count, QuestXP.left = total, count, left
		dirty = false
	end
	QuestXP.xp, QuestXP.limit = xp, limit
	if bar and QuestXP.total > 0 then attach(bar)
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
ns.On("QUEST_LOG_REFRESH", function() if QoL.On(key) then rescan() end end)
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
		if type(id) == "number" then
			excluded[id] = true
			-- Handed in or abandoned: its choice goes with it.
			leftOut()[id] = nil
		end
		relist()
	end)
end
QoL.WhileOn(key, "QUEST_ACCEPTED", function(_, id)
	id = C.Readable(id)
	if type(id) == "number" then excluded[id] = nil end
	relist()
end)
QoL.WhileOn(key, "ADDON_LOADED", function(_, name)
	if QoL.XPMark.SUITE_ADDONS[name] then schedule() end
end)
ns.OnLogin(function()
	relist()
	-- EllesmereUI Action Bars builds its XP bar on a 0.5s timer after PLAYER_LOGIN.
	if C_Timer and C_Timer.After and not _G.EllesmereEAB_XPBar
		and C.AddOnPresent and C.AddOnPresent("EllesmereUIActionBars") then
		C_Timer.After(1, function() if QoL.On(key) then schedule() end end)
	end
end)
ns.On("POLESTAR_HIDDEN", function(hidden)
	if hidden then draw() else schedule() end
end)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol" or path == "" or path == "qol." .. key or path == "ui" or path == "ui.mode" then
		if not QoL.On(key) then
			for id in pairs(excluded) do excluded[id] = nil end
		end
		rescan()
	end
end)
