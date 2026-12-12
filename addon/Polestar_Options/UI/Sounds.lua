-- Setup > Sounds (key "sounds", its own page right after General): "Polestar sounds" (ui.sounds: Polestar.PlaySound
-- and PlaySoundFile play nothing while it is off), then every sound Polestar
-- plays, each with its own switch. These rows are the switches' home; the
-- pages of the features they sound for show references to them
-- (docs/ARCHITECTURE.md, "Options registry"). The flight arcade's games keep
-- the sound switch in each game. Part of the settings' addon: nothing of it is
-- in memory before the settings open.

local ns = Polestar
local L, Ref = ns.L, ns.Widgets.Ref

if not ns.RegisterOptions then return end

local NEW = "0.4.5"
local SEARCH = "sound, sounds, chime, ping, alert, mute, quiet, silent, audio, "

local function soundsOff() return not ns.Get("ui.sounds") end

-- "Turn on <its label> first (<where its row is>)." for the setting `key`,
-- read off its home row; nil when it has none here.
local function turnOn(key)
	for _, c in ipairs(ns.UI.Options.AllControls()) do
		if c.key == key then
			local where = { c.page.name }
			if c.tab and c.tab ~= "" then where[#where + 1] = c.tab end
			if c.section and c.section ~= "" and c.section ~= c.tab then where[#where + 1] = c.section end
			local label = type(c.label) == "function" and c.label() or c.label
			return string.format(L["Turn on %s first."], label .. " (" .. table.concat(where, " \226\128\186 ") .. ")")
		end
	end
end

-- Why a sound's row is stopped: Polestar sounds off, else the first of the
-- switches its sound waits on (`needs`, setting keys) that is off.
local function whyOf(needs)
	return function()
		if soundsOff() then return string.format(L["Turn on %s first."], L["Polestar sounds"]) end
		for _, key in ipairs(needs or {}) do
			if not ns.Get(key) then return turnOn(key) end
		end
	end
end

-- A sound's switch: stopped while Polestar sounds is off (here, and where its
-- reference stands), while one of the switches it `needs` is off, or while
-- `off()` says so; its tooltip says which.
local function sound(c, needs, off)
	c.kind, c.offWhy, c.search = "toggle", whyOf(needs), SEARCH .. c.search
	c.disabled = function()
		if soundsOff() or (off ~= nil and off()) then return true end
		for _, key in ipairs(needs or {}) do
			if not ns.Get(key) then return true end
		end
		return false
	end
	return c
end

local RARES = { "rares.enabled", "rares.alerts" }

-- Greyed while Shortest Path Forever guides (Nav/Handoff.lua): it does this itself.
local function H(c)
	local Nav = ns.Nav
	return Nav and Nav.HandoffOption and Nav.HandoffOption(c) or c
end

local function gameSoundOff()
	local CC = ns.UI.ClassCard
	return not (CC and CC.GameSoundOn())
end

local ok, err = ns.RegisterOptions({
	page = L["Sounds"], key = "sounds", icon = "speaker", order = 63, group = "setup",
	subtitle = L["Every sound Polestar plays, each with its own switch."], section = L["Sounds"],
	controls = {
		{ kind = "toggle", key = "ui.sounds", label = L["Polestar sounds"], new = NEW, wide = true,
			search = SEARCH .. "all sounds, every sound, sound effects, mute, mute sounds, mute polestar, silence, quiet, turn off sounds, no sound",
			help = L["Every sound Polestar plays. Off, none of them plays, whatever its own switch below says. The flight arcade's games keep their own sound switch."] },
		H(sound({ key = "nav.arrivalSound", label = L["Arrival sound"], search = "arrival, waypoint, arrow, ding, map ping",
			help = L["A soft chime when you reach a waypoint."] })),
		sound({ key = "behavior.whileHereSound", label = L["While you're here"], search = "while you're here, suggestion, new suggestion, ding",
			help = L["A soft chime for each new suggestion (once when several come together), at the game's sound effects volume."] },
			{ "behavior.whileHere" }),
		sound({ key = "rares.sound", label = L["Rare alert"], search = "rare, treasure, rare alert, alert sound",
			help = L["One sound with each alert."] }, RARES),
		-- Which sound, beside it (the grid's next half): stopped with it, and with Polestar sounds.
		Ref("dropdown", "rares.soundKit", { label = L["Rare alert sound"], child = true, offWhy = whyOf(RARES), disabled = function()
			return soundsOff() or not (ns.Get("rares.enabled") and ns.Get("rares.alerts") and ns.Get("rares.sound"))
		end }),
		H(sound({ key = "nav.alertSound", label = L["Transport alert"], search = "transport, boat, ship, bell, zeppelin, horn, tram",
			help = L["The ship's bell, the zeppelin's horn or the tram, on the Master channel so you hear it with the game in the background."] },
			{ "nav.alerts" })),
		sound({ key = "ui.classCardSound", label = L["Heads-up card"], search = "heads up, heads-up card, class quest, class quest card, class quest chime, card",
			help = L["A short chime as a heads-up card comes in, and the first time a class quest chain's card shows. Off while the game's sound effects are off."] },
			nil, gameSoundOff),
		sound({ key = "ui.guideEndSound", label = L["Guide end chime"], new = NEW, search = "guide end, end of the guide, guide done, finished, complete",
			help = L["A chime as you reach the end of a guide. Off while the game's sound effects are off."] },
			nil, gameSoundOff),
		sound({ key = "qol.questTimerSound", label = L["Timed quest alerts"], new = NEW, search = "timer, timed quest, countdown, time limit, raid warning, alarm",
			help = L["The raid warning sound with each timed quest alert: 5 minutes left, 1 minute left, and a failed quest. The chat line stays."] },
			{ "qol.questTimerAlerts" }),
		sound({ key = "qol.breathWarningSound", label = L["Breath warning"], new = NEW, search = "breath, drowning, underwater, swim, raid warning, alarm",
			help = L["The raid warning sound as your breath runs out, with Warn when out of breath on. The red edge and the taskbar flash stay."] },
			{ "qol.breathWarning" }, function() return not (ns.QoL and ns.QoL.On("breathWarning")) end),
		sound({ key = "free.sound", label = L["Free mode"], new = NEW, search = "free mode, quest log, turn on, turn off",
			help = L["The quest log's open and close sounds as Free mode turns on and off."] }),
		sound({ key = "ui.gameMenuSound", label = L["Game menu click"], new = NEW, search = "game menu, escape menu, esc, button, click",
			help = L["The click of Polestar's button in the game menu, as the menu's own buttons click."] },
			{ "ui.gameMenuButton" }),
	},
})
if not ok and geterrorhandler then geterrorhandler()(err) end
