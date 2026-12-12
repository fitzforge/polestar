-- The rares settings on the Discovery options page's Rares tab
-- (docs/ARCHITECTURE.md, "Options registry"): alerts, the detection paths
-- the Forever client offers and the history; the spawn pins sit with every
-- other map icon on the Map page. rares.enabled switches the whole module
-- off: no events, no pins, no alerts. Part of the settings' addon: nothing
-- of it is in memory before the settings open.

local ns = Polestar
local Rares = ns.Rares
local L = ns.L

if not (Rares and ns.RegisterOptions) then return end

local function off() return not Rares.Get("enabled") end
local function alertsOff() return off() or not Rares.Get("alerts") end
local function soundOff() return alertsOff() or not Rares.Get("sound") end

-- Each sound with its speaker in the list: heard there without picking it.
local function sounds()
	local out = {}
	for i, s in ipairs(Rares.SOUNDS) do out[i] = { value = s.value, label = s.label, preview = Rares.PlaySoundOf } end
	return out
end

local function minutes(v)
	v = math.floor(v + 0.5)
	return v == 1 and L["1 minute"] or string.format(L["%d minutes"], v)
end

local function seconds(v)
	return string.format(L["%d s"], math.floor(v + 0.5))
end

local function register(spec)
	if spec.page ~= L["Map"] then spec.page, spec.tab = L["Discovery"], L["Rares"] end
	local ok, err = ns.RegisterOptions(spec)
	if not ok and geterrorhandler then geterrorhandler()(err) end
end

-- rares.enabled, the whole module's switch, in the first section's header.
-- The alert's rows are their home; Alerts > Rare alert shows references, so
-- the words players looked for there are these rows' search terms too. Play
-- a sound is a reference itself: its home is Setup > Sounds
-- (UI/Sounds.lua), with every sound's.
register({
	section = L["When a rare shows up"],
	toggle = { kind = "toggle", key = "rares.enabled", label = L["Rares"], search = "rare, elite, silver dragon, rare spawn, treasure, chest",
		help = L["Watch for rare NPCs and treasures and keep when you last met them (/pole rares). Their map pins are under Map, off by default."] },
	controls = {
		{ kind = "toggle", key = "rares.alerts", label = L["Alert for rares"], disabled = off, move = "rareAlert", search = "rare alert, rare spawn, notification, warning, popup",
			help = L["A card with its name, level and distance, and a waypoint to it."],
			-- The sound's own list stays dimmed while Play a sound is off.
			children = {
				{ kind = "toggle", key = "rares.treasureAlerts", label = L["Alert for treasures"], disabled = alertsOff,
					search = "treasure, chest, alert, treasures",
					help = L["Treasures the client marks on the minimap."] },
				{ kind = "slider", key = "rares.cooldown", label = L["Rare alert cooldown"], min = 1, max = 60, step = 1, format = minutes,
					search = "rare, cooldown, throttle, repeat, minutes, quiet, spam",
					disabled = alertsOff, help = L["The same rare stays quiet this long after an alert."] },
				{ kind = "slider", key = "rares.toastSeconds", label = L["Alert stays for"], min = 5, max = 60, step = 1, format = seconds,
					disabled = alertsOff, search = "duration, how long, seconds, time on screen, stays, timeout", help = L["Hovering the alert holds it."] },
				{ kind = "toggle", key = "rares.combatAlerts", label = L["Alert during combat"], disabled = alertsOff,
					search = "combat, fight, in combat, visibility, alert in combat",
					help = L["Off: an alert waits for the fight to end, if the rare was seen in the last minute."] },
				ns.Widgets.Ref("toggle", "rares.sound", { label = L["Play a sound"] }),
				-- Under Play a sound too (nested).
				{ kind = "dropdown", key = "rares.soundKit", label = L["Sound"], choices = sounds, disabled = soundOff, child = true,
					search = "sound, audio, chime, ding, alert sound, which sound",
					help = L["Played through the Master channel."] },
			} },
		{ kind = "toggle", key = "rares.founder", label = L["Say when Polestar's founder is nearby"], disabled = off,
			search = "founder, fitz, wave, hello, say hi",
			help = string.format(L["When %s comes into sight, a card says so and the rare button targets him and waves. At most once a day, never in combat or instances."], Rares.FOUNDER) },
		{ kind = "button", button = L["Show"], label = L["Show a sample alert"], disabled = off,
			search = "sample, test, preview, rare alert, move",
			help = L["See where the alert sits; drag it to move it."],
			onClick = function() Rares.ShowSample() end },
	},
})

-- How rares are noticed, and forgetting the rares met so far.
register({
	section = L["How rares are noticed"],
	controls = {
		{ kind = "toggle", key = "rares.vignettes", label = L["Minimap markers"], disabled = off,
			search = "rare, vignette, minimap, star, treasure, detect",
			help = L["Rares and treasures the client marks on the minimap (vignettes), with their exact distance."] },
		{ kind = "toggle", key = "rares.nameplates", label = L["Nameplates"], disabled = off,
			search = "rare, nameplate, enemy plate, detect, scan",
			help = L["A rare's nameplate coming into view. Needs enemy nameplates on."] },
		{ kind = "toggle", key = "rares.target", label = L["Your target"], disabled = off,
			search = "rare, target, detect, scan",
			help = L["Targeting a rare."] },
		{ kind = "toggle", key = "rares.mouseover", label = L["Under the cursor"], disabled = off,
			search = "rare, mouseover, hover, cursor, detect",
			help = L["Pointing at a rare in the world."] },
		{ kind = "button", button = L["Forget"], label = L["Forget rares met on this realm"], disabled = off,
			search = "rare, reset, clear history, forget, seen",
			help = L["Clears the Seen list, alert cooldowns and the glow on recently seen pins."],
			onClick = function() Rares.ClearHistory() end },
	},
})

-- The spawn pins, each map's beside the other's.
register({
	page = L["Map"], tab = L["Rares, travel & zones"], section = L["Rares and treasures"],
	controls = {
		{ kind = "toggle", key = "rares.worldRares", label = L["Rares on zone maps"], disabled = off,
			search = "rare, world map, zone map, spawn pins, silver dragon",
			help = L["Every known spawn point. Click one to see it in Rares; Shift-click for a waypoint."] },
		{ kind = "toggle", key = "rares.minimapRares", label = L["Rares on the minimap"], disabled = off,
			search = "rare, minimap, spawn pins, silver dragon",
			help = L["Loads the Codex at login."] },
		{ kind = "toggle", key = "rares.worldTreasures", label = L["Treasures on zone maps"], disabled = off,
			search = "treasure, chest, world map, zone map, pins",
			help = L["Every known treasure spot."] },
		{ kind = "toggle", key = "rares.minimapTreasures", label = L["Treasures on the minimap"], disabled = off,
			help = L["Loads the Codex at login."] },
		{ kind = "toggle", key = "rares.hideGrey", label = L["Hide rares below your level"], disabled = off,
			help = L["Rares too low to give experience leave the map."] },
	},
})
