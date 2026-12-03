-- Questing toggles. Each does nothing at all while its setting is off.
--
--   instantQuestText  Forever's own CVar "instantQuestText" (Mainline
--                     QuestFrame.lua reads it; the Camelot interface options
--                     offer it as a checkbox). Turning the setting on stores
--                     the player's value and sets "1"; turning it off restores
--                     that value. A client without the CVar is left alone.
--   skipGossip        an NPC with no quests and a single gossip option: pick
--                     it (Shift suppresses). Blizzard already does this for
--                     options flagged selectOptionWhenOnlyOption. Not a
--                     flight master's taxi option while the pause holds the
--                     automation (Flight.PauseHolds).
--   fastLoot          when auto-loot applies (autoLootDefault, inverted by the
--                     AUTOLOOTTOGGLE modifier), take every slot at once.
--   hideErrors        turns the combat spam types ("Not enough rage", "Out of
--                     range", cooldowns) off through UIErrorsFrame's own
--                     SetMessageTypeEnabled (Blizzard_UIErrorsFrame); turning
--                     the setting off turns back on exactly the types it hid.
--                     Forever's Camelot override blacklists none of these.
--   autoReleasePvP    in a battleground (C_PvP.IsBattleground), release at
--                     PLAYER_DEAD unless a self-resurrection or a resurrection
--                     offer is there, or Hardcore is on. Shift: stay.
--   hideQuestTracker  hides the game's objective tracker (ObjectiveTrackerFrame,
--                     Blizzard_ObjectiveTracker) and hides it again each time
--                     the game shows it, as Questie does on Forever. Turning
--                     the setting off hands the frame back to the game's own
--                     Update, which shows it only when it has something to show.
--                     A tracker made protected by another addon waits for the
--                     end of combat.
--
-- One GOSSIP_SHOW handler serves the flight master helper first, then the
-- bind helper (Bind.lua), then skipGossip.
-- Duels live in Social.lua with the other requests.

local ADDON, ns = ...
local QoL = ns.QoL

local Toggles = {}
QoL.Toggles = Toggles

---------------------------------------------------------------------------
-- Instant quest text
---------------------------------------------------------------------------

local CVAR = "instantQuestText"

local function getCVar(name)
	if C_CVar and C_CVar.GetCVar then return C_CVar.GetCVar(name) end
	return GetCVar and GetCVar(name) or nil
end

local function setCVar(name, value)
	if C_CVar and C_CVar.SetCVar then return C_CVar.SetCVar(name, value) end
	if SetCVar then return SetCVar(name, value) end
end

function Toggles.InstantTextSupported()
	return getCVar(CVAR) ~= nil
end

function Toggles.ApplyInstantText()
	local value = getCVar(CVAR)
	if value == nil then return end
	local q = QoL.State()
	if QoL.On("instantQuestText") then
		if value ~= "1" then
			if q.instantPrev == nil then q.instantPrev = value end
			setCVar(CVAR, "1")
		end
	elseif q.instantPrev ~= nil then
		setCVar(CVAR, q.instantPrev)
		q.instantPrev = nil
	end
end

ns.OnLogin(Toggles.ApplyInstantText)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.instantQuestText" or path == "qol" or path == "" then Toggles.ApplyInstantText() end
end)

---------------------------------------------------------------------------
-- Gossip
---------------------------------------------------------------------------

function Toggles.SkipGossip()
	if not QoL.On("skipGossip") or QoL.Shift() then return false end
	local G = C_GossipInfo
	if not (G and G.GetOptions and G.SelectOptionByIndex) then return false end
	if (G.GetNumAvailableQuests and G.GetNumAvailableQuests() or 0) > 0 then return false end
	if (G.GetNumActiveQuests and G.GetNumActiveQuests() or 0) > 0 then return false end
	if G.ForceGossip and G.ForceGossip() then return false end
	local options = G.GetOptions() or {}
	if #options ~= 1 then return false end
	local o = options[1]
	if o.selectOptionWhenOnlyOption then return false end -- Blizzard selects it itself
	if o.status and o.status ~= 0 then return false end   -- unavailable / locked
	if QoL.Flight and QoL.Flight.PauseHolds(o) then return false end -- the flight map waits while paused (#2945)
	G.SelectOptionByIndex(o.orderIndex)
	return true
end

ns.RegisterEvent("GOSSIP_SHOW", function()
	if QoL.Flight and QoL.Flight.OnGossip() then return end
	if QoL.Bind and QoL.Bind.OnGossip() then return end
	if QoL.Gossip and QoL.Gossip.OnGossip() then return end
	Toggles.SkipGossip()
end)

---------------------------------------------------------------------------
-- Faster auto-loot
---------------------------------------------------------------------------

local lastLoot = -1

local function autoLootOn()
	local on = getCVar("autoLootDefault") == "1"
	if IsModifiedClick and IsModifiedClick("AUTOLOOTTOGGLE") then on = not on end
	return on
end

function Toggles.OnLootReady(autoloot)
	if not QoL.On("fastLoot") then return end
	if autoloot == nil then autoloot = autoLootOn() end
	if not autoloot then return end
	local t = GetTime()
	if t - lastLoot < 0.3 then return end -- LOOT_READY can repeat for one corpse
	lastLoot = t
	if not (GetNumLootItems and LootSlot) then return end
	for slot = GetNumLootItems(), 1, -1 do LootSlot(slot) end
end

ns.RegisterEvent("LOOT_READY", function(_, autoloot) Toggles.OnLootReady(autoloot) end)

---------------------------------------------------------------------------
-- Combat error spam
---------------------------------------------------------------------------

-- LE_GAME_ERR_* names every one of which Blizzard's Mainline UIErrorsFrame.lua
-- (the family file Forever loads) references; a client without one skips it.
local SPAM = {
	"ABILITY_COOLDOWN", "SPELL_COOLDOWN", "ITEM_COOLDOWN", "SPELL_FAILED_ANOTHER_IN_PROGRESS",
	"OUT_OF_RAGE", "OUT_OF_ENERGY", "OUT_OF_MANA", "OUT_OF_FOCUS", "OUT_OF_COMBO_POINTS", "OUT_OF_POWER_DISPLAY",
	"OUT_OF_RANGE", "SPELL_OUT_OF_RANGE", "GENERIC_NO_VALID_TARGETS",
}
Toggles.ERROR_TYPES = SPAM

local hidden = {} -- message type -> true: the types this setting turned off

-- Not with the gamepad interface (ns.GamepadUI): the setting writes the
-- game's BLACK_LISTED_MESSAGE_TYPES, which UIErrorsFrame reads as the
-- gamepad's own bindings and focus code show their errors.
function Toggles.ApplyErrors()
	local f = UIErrorsFrame
	if ns.GamepadUI() or not (f and f.SetMessageTypeEnabled) then return end
	if QoL.On("hideErrors") then
		local blacklisted = BLACK_LISTED_MESSAGE_TYPES
		for i = 1, #SPAM do
			local t = _G["LE_GAME_ERR_" .. SPAM[i]]
			if t ~= nil and not hidden[t] and not (blacklisted and blacklisted[t]) then
				f:SetMessageTypeEnabled(t, false)
				hidden[t] = true
			end
		end
	else
		for t in pairs(hidden) do
			f:SetMessageTypeEnabled(t, true)
			hidden[t] = nil
		end
	end
end

ns.OnLogin(Toggles.ApplyErrors)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.hideErrors" or path == "qol" or path == "" then Toggles.ApplyErrors() end
end)

---------------------------------------------------------------------------
-- Release in battlegrounds
---------------------------------------------------------------------------

function Toggles.ReleaseInPvP()
	if not QoL.On("autoReleasePvP") or QoL.Shift() then return false end
	if not (C_PvP and C_PvP.IsBattleground and C_PvP.IsBattleground()) then return false end
	if C_GameRules and C_GameRules.IsHardcoreActive and C_GameRules.IsHardcoreActive() then return false end
	local own = C_DeathInfo and C_DeathInfo.GetSelfResurrectOptions and C_DeathInfo.GetSelfResurrectOptions()
	if own and #own > 0 then return false end
	if ResurrectGetOfferer and ResurrectGetOfferer() then return false end
	return true
end

QoL.WhileOn("autoReleasePvP", "PLAYER_DEAD", function()
	if Toggles.ReleaseInPvP() and RepopMe then RepopMe() end
end)

---------------------------------------------------------------------------
-- The game's quest tracker
---------------------------------------------------------------------------

local trackerHidden, trackerHooked = false, false
local flareHidden = false
local flareHooked = {}

-- FlareUI replaces Blizzard's ObjectiveTrackerFrame by parking it at scale
-- 0.001 / alpha 0 (never hiding it, to avoid tainting Blizzard's managed
-- layout) and rendering quests in FlareUI_ObjectiveTracker (+ its minimized
-- button FlareUI_ObjectiveTrackerButton).
local function flareTrackerFrames()
	local F = _G.FlareUI
	local db = type(F) == "table" and type(F.db) == "table" and type(F.db.profile) == "table" and F.db.profile.objectivetracker
	if type(db) == "table" and db.enabled == false then return nil end
	local ft = _G.FlareUI_ObjectiveTracker
	if type(ft) == "table" and ft.Hide then
		local btn = _G.FlareUI_ObjectiveTrackerButton
		return ft, type(btn) == "table" and btn.Hide and btn or nil
	end
	return nil
end

local function trackerParked(f)
	if not (f and f.GetScale) then return false end
	local s = f:GetScale()
	return type(s) == "number" and s < 0.01
end

local function hookFlareTracker(f)
	if not (f and f.HookScript) or flareHooked[f] then return end
	flareHooked[f] = true
	f:HookScript("OnShow", function() if flareHidden then Toggles.ApplyTracker() end end)
end

local function restoreFlareTracker(ft)
	local F = _G.FlareUI
	local ot = type(F) == "table" and type(F.ObjectiveTracker) == "table" and F.ObjectiveTracker
	if ot and type(ot.Render) == "function" then
		pcall(ot.Render, ot)
	elseif ft and ft.Show then
		ft:Show()
	end
end

local function syncFlareTrackerItems()
	local F = _G.FlareUI
	local ot = type(F) == "table" and type(F.ObjectiveTracker) == "table" and F.ObjectiveTracker
	if ot and type(ot.UpdateItemButtons) == "function" then
		pcall(ot.UpdateItemButtons, ot)
	end
end

local function applyTracker()
	-- Not with the gamepad interface (ns.GamepadUI): its HUD navigation starts
	-- at the tracker (Blizzard_Gamepad GamepadHudMode.lua).
	local wantHide = QoL.On("hideQuestTracker") and not ns.GamepadUI()
	local ft, btn = flareTrackerFrames()
	if ft then
		-- FlareUI owns the tracker: hide/restore FlareUI's frames and leave
		-- Blizzard's parked ObjectiveTrackerFrame untouched. Sync FlareUI's
		-- quest item buttons (parented to UIParent) so none stay orphaned.
		if wantHide then
			hookFlareTracker(ft)
			hookFlareTracker(btn)
			flareHidden = true
			if ft:IsShown() then ft:Hide() end
			if btn and btn:IsShown() then btn:Hide() end
			syncFlareTrackerItems()
		elseif flareHidden then
			flareHidden = false
			restoreFlareTracker(ft)
		end
		return
	end
	local f = ObjectiveTrackerFrame
	if not (f and f.Hide) then return end
	-- Never hide a Blizzard tracker parked by FlareUI (scale < 0.01) or while
	-- FlareUI_QuestTrackerAPI reports active: hiding it would taint Blizzard's layout.
	local api = _G.FlareUI_QuestTrackerAPI
	local apiActive = false
	if type(api) == "table" and type(api.IsActive) == "function" then
		local ok, active = pcall(api.IsActive, api)
		apiActive = ok and active == true
	end
	if trackerParked(f) or apiActive then return end
	if wantHide then
		if not trackerHooked then
			trackerHooked = true
			f:HookScript("OnShow", function() if trackerHidden then Toggles.ApplyTracker() end end)
		end
		trackerHidden = true
		if f:IsShown() then f:Hide() end
	elseif trackerHidden then
		trackerHidden = false
		if f.Update then f:Update() else f:Show() end
	end
end

function Toggles.ApplyTracker()
	local ft, btn = flareTrackerFrames()
	local protected = (ft and ft.IsProtected and ft:IsProtected())
		or (btn and btn.IsProtected and btn:IsProtected())
		or (not ft and ObjectiveTrackerFrame and ObjectiveTrackerFrame.IsProtected and ObjectiveTrackerFrame:IsProtected())
	if protected then
		QoL.Secure("hideQuestTracker", applyTracker)
	else
		applyTracker()
	end
end

ns.OnLogin(Toggles.ApplyTracker)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.hideQuestTracker" or path == "qol" or path == "" then Toggles.ApplyTracker() end
end)
