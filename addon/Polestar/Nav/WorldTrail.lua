-- Native world-trail settings. Map trails remain owned by Nav/Pins.
local ADDON, ns = ...
local W = {}
ns.WorldTrail = W

-- Standalone runtime field -> native nav setting (no external saved table).
W.SETTINGS = {
	enabled = "worldTrail", intensity = "worldTrailIntensity", subtlety = "worldTrailSubtlety",
	size = "worldTrailSize", speed = "worldTrailFlow", maxSparkles = "worldTrailMax",
	color = "worldTrailColor", groundLength = "worldTrailLength", groundFade = "worldTrailFade",
	groundIndoors = "worldTrailIndoors", groundLift = "worldTrailLift", groundGap = "worldTrailGap",
	groundWidth = "worldTrailWidth", groundAhead = "worldTrailAhead", groundSight = "worldTrailSight",
	-- Whether Polestar sets the game's waypoint for the trail to read the camera's angle from (Nav/Bridges.lua).
	waypoint = "worldTrailWaypoint",
}
-- The look a trail first turned on has: short and wide near the feet, starting
-- well ahead of the character so it never covers them, half faded at its far
-- end and drifting briskly toward the goal.
W.DEFAULTS = {
	enabled = false, intensity = 0.75, subtlety = 0.35, size = 14, speed = 0.7,
	maxSparkles = 200, color = "gold", groundLength = 30, groundFade = 0.5,
	groundIndoors = false, groundLift = 0, groundGap = 1.4, groundWidth = 2.6,
	groundAhead = 6.5, groundSight = true, waypoint = true,
}
local defaults = { worldTrailCustomLook = {} }
for key, setting in pairs(W.SETTINGS) do defaults[setting] = W.DEFAULTS[key] end
ns.RegisterDefaults("nav", defaults)

function W.Reset()
	W.updating = true
	for _, setting in pairs(W.SETTINGS) do ns.Set("nav." .. setting, nil) end
	ns.Set("nav.worldTrailCustomLook", nil)
	W.updating = false
	W.Refresh()
end

-- The painter and the introduction are a folder of their own, loaded on demand (Polestar_GroundTrail: Math,
-- Terrain, Render, Intro). While the trail is off none of it is in memory, and no frame, event or OnUpdate of
-- its exists. It loads when the trail is on at login or is turned on, and when the introduction is asked for;
-- never in combat (Data.Pack): asked for in a fight, it loads when the fight ends. Turned off again, the
-- painter stops (Render.Stop): it hears nothing and paints nothing until it is turned on, and its code alone
-- stays until the next reload. W.Render, W.Trail, W.Terrain and the looks (W.Settings, W.PRESETS, Looks.lua) are
-- set by that folder: this door holds only the settings' registration, the loader and the command.
W.ADDON = "Polestar_GroundTrail"
local waiting, introOwed = false, false
local function afterFight()
	ns.UnregisterEvent("PLAYER_REGEN_ENABLED", afterFight)
	waiting = false
	W.Refresh()
	if introOwed then
		introOwed = false
		W.ShowIntro()
	end
end

-- Loads the folder once; true when it is loaded. A folder missing or turned off is said once a session.
function W.Load()
	if W.Render then return true end
	local D = ns.Data
	if not D then return false end
	local ok, why = D.Pack(W.ADDON)
	if ok then return W.Render ~= nil end
	if why == "combat" then
		if not waiting then
			waiting = true
			ns.RegisterEvent("PLAYER_REGEN_ENABLED", afterFight)
		end
	elseif not W.missingSaid then
		W.missingSaid = true
		ns.Print(ns.L["The ground trail can't start: its folder Polestar_GroundTrail is missing or turned off."])
	end
	return false
end

-- W.db: the runtime snapshot of the settings (W.Settings, once the folder is loaded). atLogin: the login's own
-- refresh (the painter then waits out the loading screen).
function W.Refresh(atLogin)
	local on = ns.Get("nav.worldTrail") and ns.IsLoggedIn()
	if on then W.Load() end
	if W.Settings then W.db = W.Settings() end
	local R = W.Render
	if not (R and R.Start) then return end
	if on then
		R.Start(atLogin)
		R.Rebuild()
	else
		R.Stop()
	end
end
ns.OnInit(W.Refresh)
ns.OnLogin(function() W.Refresh(true) end)

-- The introduction (Polestar_GroundTrail/Intro.lua), loading the folder first; asked for in a fight before it
-- was loaded, it opens when the fight ends.
function W.ShowIntro()
	if not W.Load() then
		introOwed = waiting
		return
	end
	local TI = ns.UI and ns.UI.WorldTrailIntro
	if TI then TI.Show() end
end
ns.On("SHOW_TRAIL_INTRO", function() W.ShowIntro() end)

local paths = {}
for _, setting in pairs(W.SETTINGS) do paths["nav." .. setting] = true end
ns.On("SETTING_CHANGED", function(path)
	if not W.updating and (path == "" or path == "nav" or paths[path]) then W.Refresh() end
end)

local L = ns.L
ns.RegisterCommand("trail", function(rest)
	local action = rest:lower()
	if action == "" then
		ns.Fire("SHOW_OPTIONS", "groundtrail")
		return
	end
	if action == "probe" then
		-- What the camera estimate is working from this moment, for a bug report (Render.ProbeLine).
		ns.Print(W.Render and W.Render.ProbeLine and W.Render.ProbeLine() or "trail probe: the ground trail is off.")
		return
	end
	if action == "record" then
		-- A timed recording of the game's waypoint marker, for a bug report (Polestar_GroundTrail/Render.lua).
		if W.Render and W.Render.Record then
			W.Render.Record()
		else
			ns.Print("trail record: turn the ground trail on and have a route first.")
		end
		return
	end
	if action == "intro" then
		-- The trail's introduction again (Polestar_GroundTrail/Intro.lua).
		W.ShowIntro()
		return
	end
	if action == "on" or action == "off" then
		ns.Set("nav.worldTrail", action == "on")
	elseif action ~= "status" then
		ns.Print(L["Usage: /polestar trail [on|off|status|intro|probe]"])
		return
	end
	ns.Print((L["World trail: %s"]):format(ns.Get("nav.worldTrail") and L["on"] or L["off"]))
end, L["Open world-trail settings, or turn the trail on or off"])
