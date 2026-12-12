-- The Maps modules' rows (docs/ARCHITECTURE.md, "Options registry"): the map
-- features on the Map page (its sections are declared by the options window,
-- UI/Options.lua), NPC services (Maps/Services.lua), and the flight timer and
-- the instance tracker on the Quality of Life page (Travel, Leveling).
-- Part of the settings' addon: none of it is in memory before the settings
-- open. One setting has one home row.

local ns = Polestar
local Maps = ns.Maps
local L = ns.L

if not (Maps and ns.RegisterOptions) then return end

local function off(key)
	return function() return not ns.Get(key) end
end

local MAP = L["Map"]

local function register(spec)
	local ok, err = ns.RegisterOptions(spec)
	if not ok and err then ns.Debug(err) end
end

-- Integrations > Flight arcade (Maps/Arcade.lua): the game the flight card offers, there while a game is
-- (Polestar_Arcade ships them; the standalone Freedoom Arcade addon takes its place when installed). With the
-- game's gamepad interface on it shows too, with only the games that play there (Tetris), so a search for
-- "arcade" finds it; a saved Freedoom Arcade or Sky Jewels stays saved and shows as the Tetris the flight offers.
local ARCADE = {
	{ value = "freedoom", label = L["Freedoom Arcade"] }, { value = "skyjewels", label = L["Sky Jewels"] }, { value = "tetris", label = L["Tetris"] },
}
if ns.Arcade then
	register({ page = L["Integrations"], section = L["Flight arcade"], controls = {
		{ kind = "dropdown", key = "arcade.game", label = L["Game on flights"],
			help = L["On a flight with a minute or more to go, Polestar offers a game to play while you wait: Freedoom Arcade by petllama (three levels of Freedoom, or the whole game when the Freedoom Arcade addon is installed), Sky Jewels by RikyZ90, a match-three game, or Tetris by beemerwt. The card under the flight timer plays the one you pick. 10 seconds before you land, the game is saved, paused and closed. /polestar arcade, /polestar jewels and /polestar tetris open them any time. With the game's gamepad interface on, only Tetris is offered, because it plays with the gamepad: Freedoom Arcade and Sky Jewels need the keyboard and mouse. There, slash commands are off: open Tetris from the guide window's menu or the Run a command box."],
			search = "doom, freedoom, arcade, game, flight, taxi, petllama, sky jewels, match three, jewels, rikyz90, tetris, blocks, beemerwt, gamepad, controller, steam deck",
			-- A control reads back what it wrote, except with the gamepad interface, where a saved game that can't be played shows as the one offered.
			get = function() return ns.GamepadUI() and ns.Arcade.Shown() or ns.Get("arcade.game") end,
			choices = function()
				local out = {}
				for _, g in ipairs(ARCADE) do
					if not ns.GamepadUI() or ns.Arcade.Available(g.value) then out[#out + 1] = g end
				end
				out[#out + 1] = { value = "none", label = L["None: don't offer a game"] }
				return out
			end,
			needs = function() return ns.Arcade.Available() end },
	} })
end

-- The map's second tab: rares (Rares/Options.lua), travel, NPC services and zones.
local PLACES = L["Rares, travel & zones"]

register({
	page = MAP, tab = PLACES, section = L["Dungeons and travel"],
	controls = {
		{ kind = "toggle", key = "maps.dungeonPins", label = L["Dungeon entrances"], search = "instance, dungeon, entrance, map pins, icons, markers",
			help = L["Marks each dungeon entrance with its level range. Click to open the dungeon's guide, or to set a waypoint when there is none; Shift-click always sets a waypoint. Needs the Codex pack."] },
		{ kind = "toggle", key = "maps.taxiPins", label = L["Flight masters"], search = "flight, taxi, flight path, gryphon, wind rider, map pins, icons, markers",
			help = L["Your faction's and neutral flight masters: green when known, amber when not yet discovered. The tooltip lists destinations and flight times."] },
		{ kind = "toggle", key = "maps.dockPins", label = L["Boats and zeppelins"], search = "boat, ship, zeppelin, tram, dock, map pins, icons, markers",
			help = L["Docks, zeppelin towers and the Deeprun Tram, with where they go."] },
		{ kind = "toggle", key = "maps.innPins", label = L["Inns"], search = "inn, innkeeper, hearth, hearthstone, map pins, icons, markers",
			help = L["Innkeepers; the one your Hearthstone is bound to is marked."] },
		{ kind = "toggle", key = "maps.travelMinimap", label = L["Travel icons on the minimap"], search = "flight, taxi, boat, inn, minimap icons, markers",
			help = L["Shows the flight masters, docks and inns turned on here on the minimap as well."] },
	},
})

register({
	page = MAP, tab = PLACES, section = L["Zones and coordinates"],
	controls = {
		{ kind = "dropdown", key = "maps.reveal", label = L["Unexplored areas"], search = "fog of war, reveal map, unexplored, explore, undiscovered",
			help = L["Shows the parts of each zone you have not explored yet, so the whole map is there before you visit. Tinted keeps them apart from where you have been."],
			choices = { { value = "off", label = L["Hidden"] }, { value = "on", label = L["Revealed"] }, { value = "tint", label = L["Revealed and tinted"] } } },
		{ kind = "toggle", key = "maps.zoneLevels", label = L["Zone level ranges"], search = "zone levels, level range, where to level",
			help = L["Shows each zone's level range on the continent and zone maps, coloured by difficulty for your level."] },
		{ kind = "toggle", key = "maps.coords", label = L["Coordinates"], search = "coords, position, location, xy, cursor",
			help = L["Shows your position and the cursor's position under the world map."] },
		{ kind = "toggle", key = "maps.minimapCoords", label = L["Coordinates on the minimap"], search = "coords, position, location, xy",
			help = L["A small readout of your position at the bottom of the minimap."] },
	},
})

-- The flight timer and the instance tracker join Quality of Life's Travel
-- and Leveling tabs; their sections are declared there, in order. The
-- minimap button's home is Look > Guide window > Window > Show and hide.
local QOL = L["Quality of Life"]
register({
	page = QOL, tab = L["Travel"], section = L["Flights"],
	controls = {
		{ kind = "toggle", key = "maps.flightTimer", label = L["Flight timer"], search = "flight, taxi, timer, time left", move = "flightTimer",
			help = L["While flying, shows the destination and the time left. Learns each route's real duration for this character; drag to move."] },
		{ kind = "button", button = L["Forget"], label = L["Forget learned flight times"],
			help = L["Clears this character's recorded flight durations; estimates are used until they are flown again."],
			onClick = function()
				ns.CharState().flightTimes = {}
				ns.Print(L["Learned flight times cleared."])
			end },
	},
})
-- The instance tracker: its switch in the section's header, then its display and its limits.
register({
	page = QOL, tab = L["Leveling"], section = L["Instances"], move = "instances",
	toggle = { kind = "toggle", key = "maps.instances", label = L["Track instances"], search = "dungeon, instance lockout, instance cap, reset, runs",
		help = L["Records dungeon and raid entries, time and experience per run. /pole instances lists them."] },
	controls = {
		{ kind = "toggle", key = "maps.instanceDisplay", label = L["Compact instance tracker"], search = "compact display, tracker, panel, show",
			help = L["Shows the hourly instance count and the current run while it matters; drag to move."],
			disabled = off("maps.instances") },
		{ kind = "slider", key = "maps.perHour", label = L["Instances per hour"], min = 1, max = 10, step = 1, format = "%d",
			help = L["Classic allows 5 new instances per hour per account. Forever may differ; adjust if it does."],
			disabled = off("maps.instances") },
		{ kind = "slider", key = "maps.perDay", label = L["Instances per day"], min = 0, max = 60, step = 1, format = "%d",
			help = L["Classic Era allows 30 new instances per 24 hours per account; 0 ignores the daily cap. Forever may differ."],
			disabled = off("maps.instances") },
		{ kind = "button", button = L["Clear"], label = L["Clear instance history"],
			help = L["Forgets recorded entries and runs (the server's own limit is not affected)."],
			onClick = function() if Maps.ClearInstances then Maps.ClearInstances() end end },
	},
})

-- NPC services (Maps/Services.lua): the layer's switch in the section's
-- header, its minimap icons and a toggle per category.
local CATEGORIES = Maps.ServiceCategories
if CATEGORIES then
	local function servicesOff() return not ns.Get("maps.servicePins") end
	local SERVICE_SEARCH = {
		repair = "repair, blacksmith, durability, anvil, vendor, map pin",
		mailbox = "mail, mailbox, mailboxes, post, letter, map pin",
		class = "class trainer, skills, spells, learn, trainer, map pin",
		weapon = "weapon master, weapon skill, swords, axes, bows, trainer, map pin",
		auctioneer = "auction, auctioneer, auction house, ah, map pin",
		banker = "bank, banker, vault, storage, map pin",
		battlemaster = "pvp, battleground, bg, battlemaster, warsong, arathi, map pin",
		spirithealer = "spirit healer, graveyard, death, res, map pin",
		stablemaster = "stable, hunter, pet, stable master, map pin",
		transmogrifier = "transmog, appearance, wardrobe, transmogrifier, map pin",
		trainer = "profession trainer, crafting, alchemy, blacksmithing, enchanting, herb, mining, map pin",
		vendor = "vendor, merchant, shop, sell, buy, repair, map pin",
	}
	local controls = {
		{ kind = "toggle", key = "maps.serviceMinimap", label = L["Service icons on the minimap"],
			search = "minimap, npc services, mailbox, bank, repair, trainer, vendor, auction",
			help = L["Shows the enabled NPC service categories on the minimap as well."],
			disabled = servicesOff },
	}
	for _, category in ipairs(CATEGORIES) do
		controls[#controls + 1] = { kind = "toggle", key = "maps.serviceFilters." .. category.key, label = category.label,
			search = SERVICE_SEARCH[category.key] or "npc service, map pin, city, town",
			help = category.key == "class" and L["Shows trainers for your character's class."] or L["Shows this service category on the map."],
			disabled = servicesOff }
	end
	register({ page = MAP, tab = PLACES, section = L["NPC services"],
		toggle = { kind = "toggle", key = "maps.servicePins", label = L["Show NPC services"],
			help = L["Marks friendly service NPCs and mailboxes on zone and city maps using Polestar's bundled Codex. Click an individual icon to set a waypoint, or a city group to choose an NPC and destination; choose categories here or in the map's tracking menu. Flight masters and inns have their own toggles under Dungeons and travel."] },
		controls = controls })
end
