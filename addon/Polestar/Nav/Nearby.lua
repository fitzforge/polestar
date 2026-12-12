-- Nearby services: the nearest trainer, vendor, inn, bank and the like, by
-- travel time, as the arrow's target.
--
-- Adapted from Shortest Path Forever by Cillian Berragan (GPL-3.0-or-later,
-- used with permission): UI/Nearby.lua (the services, the tracking-menu
-- entry and the command), here on Polestar's own data.
-- Portions Copyright (C) 2026 Cillian Berragan (Shortest Path Forever, GPL-3.0-or-later); adapted for Polestar, 2026-10-15.
--
--   /polestar near <kind> [profession]   kinds: trainer, class, riding, repair, reagents, vendor,
--                                        innkeeper, bank, mailbox, auction, flight, stable, battlemaster, transmog;
--                                        `/polestar near mining` = trainer mining
--   Nearby.Find(kind, line) -> place, seconds, rank | nil, reason, rank
--       reason "kind" | "combat" | "none" | "rank" (no trainer on the player's side teaches the
--       profession's next rank and accepts their skill) | a Codex failure: "missing" (not installed,
--       or no Codex module), "disabled" (off in the AddOns list), "empty" (loaded, but its NPC roles
--       read as nothing: a broken install), else Data.Pack's reason ("interface_version", "error"...)
--   Nearby.Go(kind, line) -> true | false   points the arrow there, says so in one line
--   Nearby.Near(kind, yards) -> place, yards | nil, reason   the nearest one in the player's zone
--       within `yards` in a straight line, without the planner's estimate (the auction house
--       reminder, UI/AuctionBuys.lua); reason as Find's, or "none"
--   Nearby.PlacesOn(kind, c) -> places | nil, reason   every spawn of a kind on continent c, with
--       world c, wx, wy (the Engine's sell and repair reminders measure them); reason as Find's
--   Nearby.Rank(places, here, estimate) -> place, seconds   pure, for the tests
--   place = { id, name, map, x, y, f, z? }   z: the class trainer's height (Core/ClassTrainers.lua);
--           the Codex's places carry none
--
-- Data: the Codex's NPC roles (Polestar_Codex, loaded on demand, never in
-- combat), faction-filtered, outside instances; profession trainers by skill
-- line ("trainer:<line>"); reagent vendors from QoL.data.reagentVendors (qol
-- build); the class trainer from Engine.NearestClassTrainer, which ranks the
-- character's own trainers already; mailboxes from the Codex's objects
-- (Codex.Object(id).mailbox, with their side). Each role's spawns are placed
-- once per session.
--
-- Ranking: the nearest spawn of each NPC by straight line, the player's
-- continent first (of one spawn listed on a city's and its zone's map, the
-- city's); the RANKED nearest of those get the route planner's
-- estimate (Journey.Estimate: flights, boats, the Hearthstone) and the
-- quickest wins.
--
-- The world map's and the minimap's tracking menus carry a "Nearby services"
-- submenu (nav.nearbyMenu).

local ADDON, ns = ...
local Nav = ns.Nav
local L = ns.L

local type, ipairs, pairs, sqrt, huge = type, ipairs, pairs, math.sqrt, math.huge
local format, lower = string.format, string.lower

local Nearby = {}
Nav.nearby = Nearby

ns.RegisterDefaults("nav", { nearbyMenu = true, nearbyButton = true })

local RANKED = 6
local RUN_SPEED = 7
local SAME_PLACE = 50 -- yards: one spawn on two maps (the Codex's SAME_PLACE)
local RIDING = 762 -- Riding has its own service, outside the profession list.
local FACTION = { Alliance = "A", Horde = "H" }

-- Mount vendors whose merchant window is gated on Riding, reputation or
-- PvP rank: keep their `vendor` role in the Codex for item-seller lookups
-- (Nearby.Sellers, Lookup), but leave them out of general vendor suggestions
-- ("Sell before heading out", `/polestar near vendor`, Go to).
local MOUNT_VENDORS = {
	[384] = true,   -- Katie Hunter (Horse Breeder, Elwynn Forest)
	[1261] = true,  -- Veron Amberstill (Ram Breeder, Dun Morogh)
	[1460] = true,  -- Unger Statforth (Horse Breeder, Wetlands)
	[2357] = true,  -- Merideth Carlson (Horse Breeder, Hillsbrad Foothills)
	[3362] = true,  -- Ogunaro Wolfrunner (Kennel Master, Orgrimmar)
	[3685] = true,  -- Harb Clawhoof (Kodo Mounts, Mulgore)
	[4730] = true,  -- Lelanai (Saber Handler, Darnassus)
	[4731] = true,  -- Zachariah Post (Undead Horse Merchant, Tirisfal Glades)
	[4885] = true,  -- Gregor MacVince (Horse Breeder, Dustwallow Marsh)
	[7747] = true,  -- World Mount Vendor
	[7748] = true,  -- World Horse Vendor
	[7952] = true,  -- Zjolnir (Raptor Handler, Durotar)
	[7955] = true,  -- Milli Featherwhistle (Mechanostrider Merchant, Dun Morogh)
	[10618] = true, -- Rivern Frostwind (Wintersaber Trainers, Winterspring)
	[12783] = true, -- Lieutenant Karter (Mount Vendor, Stormwind)
	[12796] = true, -- Raider Bork (Mount Quartermaster, Orgrimmar)
}
Nearby.MOUNT_VENDORS = MOUNT_VENDORS

-- `stop`: the stop kind the target carries (Nav.SetTarget), for Shortest Path Forever's badge.
-- `without`: NPCs with that role too are left out (a profession trainer the
-- data also lists as a vendor sells only its trade's goods, if anything).
-- `skip`: table of NPC IDs to leave out of this kind (MOUNT_VENDORS above).
-- `titled`: the target and the chat line name the NPC's title ("Keina
-- (Bowyer)"). `under`: a kind on that kind's page (the vendor's, the auction
-- house's), not in the list itself.
-- `uses`: shown only to a class that can use one of these weapon subclasses.
-- `side`: only NPCs of the character's own side ("own": the Codex's "A" or
-- "H") or of both ("both": "AH", the goblin towns'); `page`: its label on the
-- page it is under ("Friendly" on the auction house's).
-- `object`: the Codex objects with that flag, not NPCs (the mailbox).
-- (Gear.PROFICIENCY: 2 bows, 3 guns, 18 crossbows).
local KINDS = {
	{ key = "trainer", label = L["Profession trainer"], stop = "trainer" },
	{ key = "class", label = L["Class trainer"], stop = "trainer" },
	{ key = "weapon", label = L["Weapon master"], stop = "trainer" },
	{ key = "riding", label = L["Riding trainer"], stop = "trainer" },
	{ key = "repair", role = "repair", label = L["Repair"] },
	{ key = "reagents", role = "vendor", only = "reagentVendors", label = L["Reagents"] },
	{ key = "vendor", role = "vendor", without = "trainer", skip = MOUNT_VENDORS, titled = true, label = L["Vendor"] },
	-- By what they sell (the Codex's "sells:" roles, from the item's class;
	-- general goods from the NPC's title).
	{ key = "food", role = "sells:food", without = "trainer", titled = true, under = "vendor", label = L["Food & drink"] },
	{ key = "general", role = "sells:general", without = "trainer", titled = true, under = "vendor", label = L["General goods"] },
	{ key = "arrows", role = "sells:arrows", without = "trainer", titled = true, under = "vendor", uses = { 2, 18 }, label = L["Arrows"] },
	{ key = "bullets", role = "sells:bullets", without = "trainer", titled = true, under = "vendor", uses = { 3 }, label = L["Bullets"] },
	{ key = "ranged", role = "sells:ranged", without = "trainer", titled = true, under = "vendor", uses = { 2, 3, 18 }, label = L["Bows & guns"] },
	{ key = "innkeeper", role = "innkeeper", label = L["Innkeeper"], stop = "innkeeper" },
	{ key = "bank", role = "banker", label = L["Bank"] },
	{ key = "mailbox", object = "mailbox", label = L["Mailbox"] },
	{ key = "auction", role = "auctioneer", label = L["Auction house"] },
	{ key = "auction-friendly", role = "auctioneer", side = "own", under = "auction", label = L["Friendly auction house"], page = L["Friendly"] },
	{ key = "auction-neutral", role = "auctioneer", side = "both", under = "auction", label = L["Neutral auction house"], page = L["Neutral"] },
	{ key = "flight", role = "flightmaster", label = L["Flight master"], stop = "flightmaster" },
	{ key = "stable", role = "stablemaster", label = L["Stable master"] },
	{ key = "battlemaster", role = "battlemaster", label = L["Battlemaster"] },
	{ key = "transmogrifier", role = "transmogrifier", label = L["Transmogrifier"] },
}
local BY_KEY = {}
for _, k in ipairs(KINDS) do BY_KEY[k.key] = k end
local ALIAS = {
	inn = "innkeeper", banker = "bank", ah = "auction", auctioneer = "auction", fp = "flight",
	flightmaster = "flight", stablemaster = "stable", reagent = "reagents", trainers = "trainer",
	drink = "food", water = "food", arrow = "arrows", bullet = "bullets", ammo = "arrows",
	bow = "ranged", bows = "ranged", gun = "ranged", guns = "ranged", crossbow = "ranged",
	mail = "mailbox", post = "mailbox", goods = "general", supplies = "general",
	bg = "battlemaster", battleground = "battlemaster", battlemasters = "battlemaster",
	transmog = "transmogrifier",
}
Nearby.KINDS = KINDS

---------------------------------------------------------------------------
-- Weapon masters
---------------------------------------------------------------------------

-- The weapon skills each weapon master teaches (the game's skill line ids),
-- and its side. From Ding! by Yendi (GPL-3.0, v1.8.1, commit fb0a06a,
-- tools/data/corrections/10_weapon_masters.lua): noted by hand and checked
-- against the trainer lists of cMaNGOS classic-db (GPL-3.0).
local WEAPON_MASTERS = {
	[11867] = { "A", 43, 55, 136, 173, 226, 229 }, -- Woo Ping, Stormwind
	[11865] = { "A", 44, 46, 54, 160, 172, 473 },  -- Buliwyf Stonehand, Ironforge
	[13084] = { "A", 173, 176, 226 },              -- Bixi Wobblebonk, Ironforge
	[11866] = { "A", 45, 136, 173, 176, 473 },     -- Ilyenia Moonfire, Darnassus
	[2704] = { "H", 44, 45, 136, 172, 176 },       -- Hanashi, Orgrimmar
	[11868] = { "H", 44, 45, 172, 173, 176, 473 }, -- Sayoc, Orgrimmar
	[11869] = { "H", 46, 54, 136, 160 },           -- Ansekhwa, Thunder Bluff
	[11870] = { "H", 43, 55, 173, 226, 229 },      -- Archibald, Undercity
}

-- The weapons a master teaches: skill line, item subclass (Gear.PROFICIENCY's
-- weapons), the weapon skill's spell (known by its id in any language) and the
-- level it can be learned from.
local WEAPONS = {
	{ line = 43, subclass = 7, spell = 201, label = L["Swords"] },
	{ line = 55, subclass = 8, spell = 202, label = L["Two-handed swords"] },
	{ line = 44, subclass = 0, spell = 196, label = L["Axes"] },
	{ line = 172, subclass = 1, spell = 197, label = L["Two-handed axes"] },
	{ line = 54, subclass = 4, spell = 198, label = L["Maces"] },
	{ line = 160, subclass = 5, spell = 199, label = L["Two-handed maces"] },
	{ line = 229, subclass = 6, spell = 200, label = L["Polearms"], level = 20 },
	{ line = 136, subclass = 10, spell = 227, label = L["Staves"] },
	{ line = 173, subclass = 15, spell = 1180, label = L["Daggers"] },
	{ line = 473, subclass = 13, spell = 15590, label = L["Fist weapons"] },
	{ line = 45, subclass = 2, spell = 264, label = L["Bows"] },
	{ line = 226, subclass = 18, spell = 5011, label = L["Crossbows"] },
	{ line = 46, subclass = 3, spell = 266, label = L["Guns"] },
	{ line = 176, subclass = 16, spell = 2567, label = L["Thrown"] },
}
local WEAPON_BY_LINE = {}
for _, w in ipairs(WEAPONS) do WEAPON_BY_LINE[w.line] = w end
Nearby.WEAPON_MASTERS, Nearby.WEAPONS = WEAPON_MASTERS, WEAPONS

local function teaches(id, line, code)
	local m = WEAPON_MASTERS[id]
	if not m or (code and m[1] ~= code) then return false end
	if not line then return true end
	for i = 2, #m do
		if m[i] == line then return true end
	end
	return false
end

-- The weapons the character's class can use that a master of its side
-- teaches, in WEAPONS' order: { line, label, known, level }. `known`: true
-- (the character has the skill's spell), false (it has not), nil (the client
-- cannot tell). `level`: the level it can be learned from, when above the
-- character's. Nothing for a class the gear tables do not know.
function Nearby.Weapons()
	local C = ns.Compat
	local info = C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local G = ns.Gear
	local prof = G and G.PROFICIENCY and G.PROFICIENCY[info.class or ""]
	if not prof then return {} end
	local code = FACTION[info.faction]
	local out = {}
	for _, w in ipairs(WEAPONS) do
		local taught = false
		for id in pairs(WEAPON_MASTERS) do
			if teaches(id, w.line, code) then taught = true end
		end
		if prof.weapons[w.subclass] and taught then
			local known
			if C.IsPlayerSpell then known = C.IsPlayerSpell(w.spell) end
			local level = w.level and (info.level or 1) < w.level and w.level or nil
			out[#out + 1] = { line = w.line, label = w.label, known = known, level = level }
		end
	end
	return out
end

-- Whether kind k is for this character: one with `uses` only for a class
-- that can use one of those weapon subclasses (arrows for bows and
-- crossbows, bullets for guns).
function Nearby.Fits(k)
	if not k.uses then return true end
	local C = ns.Compat
	local info = C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local G = ns.Gear
	local prof = G and G.PROFICIENCY and G.PROFICIENCY[info.class or ""]
	if not prof then return true end
	for _, sub in ipairs(k.uses) do
		if prof.weapons[sub] then return true end
	end
	return false
end

-- A kind's page ({ key, label } each): the kind itself first (the nearest
-- vendor; the auction house on any side), then each kind under it this
-- character fits.
function Nearby.Page(key)
	local out = { { key = key, label = key == "auction" and L["Any"] or L["Nearest"] } }
	for _, k in ipairs(KINDS) do
		if k.under == key and Nearby.Fits(k) then out[#out + 1] = { key = k.key, label = k.page or k.label } end
	end
	return out
end

function Nearby.VendorPage() return Nearby.Page("vendor") end

---------------------------------------------------------------------------
-- Professions
---------------------------------------------------------------------------

-- Profession skill lines, sorted by name.
local function professionLines()
	local out = {}
	for _, line in pairs(ns.Compat.SKILL_LINES or {}) do
		if line ~= RIDING then out[#out + 1] = line end
	end
	table.sort(out, function(a, b) return Nearby.ProfessionName(a) < Nearby.ProfessionName(b) end)
	return out
end

-- A profession's name in the client's language: the client's skill-line
-- name, else its English name (the Lookup.PROFESSIONS keys, DATA_KEYS in
-- tools/lib/i18n/keys.js) through L.
function Nearby.ProfessionName(line)
	local client = ns.Compat.GetSkillLineName and ns.Compat.GetSkillLineName(line)
	if client then return client end
	local Lookup = ns.Lookup
	local name = Lookup and Lookup.ProfessionName and Lookup.ProfessionName(line)
	if name then return L[name] end
	for key, l in pairs(ns.Compat.SKILL_LINES or {}) do
		if l == line then return L[(key:gsub("^%l", string.upper))] end
	end
	return tostring(line)
end

-- A profession named in any case, English or the client's: its skill line.
local function professionLine(text)
	text = lower(text or "")
	if text == "" then return nil end
	local lines = ns.Compat.SKILL_LINES or {}
	if lines[text] and lines[text] ~= RIDING then return lines[text] end
	for _, line in pairs(lines) do
		if line ~= RIDING and lower(Nearby.ProfessionName(line)) == text then return line end
	end
end

---------------------------------------------------------------------------
-- Places
---------------------------------------------------------------------------

local index = {} -- role -> { place, ... } with world c, wx, wy

-- A Codex that can answer: true | false, reason (see Nearby.Find). A loaded
-- Codex with no vendors at all is a broken one, not a world without vendors.
local function codexReady()
	local X = ns.Codex
	if not (X and X.IsLoaded and X.WithRole and X.Npc) then return false, "missing" end
	if not X.IsLoaded() then
		if InCombatLockdown() then return false, "combat" end
		local ok, why = false, "missing"
		if X.Load then ok, why = X.Load() end
		if not ok then return false, why or "error" end
	end
	if #X.WithRole("vendor") == 0 then return false, "empty" end
	return true
end

local function friendly(faction, code)
	return faction == nil or faction == "AH" or (code ~= nil and faction:find(code, 1, true) ~= nil)
end

-- The spawns of the Codex NPCs with `role` on the player's side, outside
-- instances. A class's own flight master (Nav.TaxiNpcClass: Nighthaven's fly
-- Druids only, from their gossip) is a flight master for that class alone,
-- and of its taxi node's side alone (Nav.TaxiNpcSide), whatever side the
-- Codex gives the NPC (#4609: Bunthen Plainswind, none, flies the Horde's
-- Druids; an Alliance Druid beside him was sent to him, not to Silva).
-- A rare whose spawns lie more than WANDER yards from their middle is no
-- service place: it wanders between them and is often not up (#3432: Mount
-- Hyjal's Pexmit, "Someone's Minion", a rare merchant with 8 spawns across the
-- zone, met at 11 spots, where "Sell before heading out" sent players). One
-- that stays at one spot keeps its place (Riverglades' stablemaster Reginald
-- Holmsby, ten spawns about his stable, up to 107 yd apart; Malgin Barleybrew,
-- one spawn on the Barrens' and Dustwallow Marsh's maps). The Codex calls no
-- NPC on a player's side a rare (#2929), only a rare spawn (#4388: Pexmit).
local WANDER = 100
local function wanders(npc, C)
	if not (npc.rare or npc.rareSpawn) then return false end
	local c0, pts = nil, {}
	local sx, sy = 0, 0
	for _, s in ipairs(npc.spawns or {}) do
		local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
		if c then
			if c0 and c ~= c0 then return true end
			c0 = c
			pts[#pts + 1] = { wx, wy }
			sx, sy = sx + wx, sy + wy
		end
	end
	if #pts == 0 then return false end
	local mx, my = sx / #pts, sy / #pts
	for _, p in ipairs(pts) do
		if (p[1] - mx) ^ 2 + (p[2] - my) ^ 2 > WANDER * WANDER then return true end
	end
	return false
end

local function rolePlaces(role)
	local list = index[role]
	if list then return list end
	local X, C = ns.Codex, ns.Compat
	local info = C.GetPlayerInfo and C.GetPlayerInfo()
	local code = info and FACTION[info.faction]
	local only = role == "flightmaster" and Nav.TaxiNpcClass
	local side = role == "flightmaster" and Nav.TaxiNpcSide
	local mask = info and (info.faction == "Alliance" and 1 or info.faction == "Horde" and 2) or nil
	list = {}
	for _, id in ipairs(X.WithRole(role)) do
		local npc = X.Npc(id)
		local class = only and only(id)
		local flies = side and side(id)
		if npc and not npc.instance and friendly(npc.faction, code) and not (class and class ~= (info and info.class))
			and not (flies and flies ~= 3 and flies ~= mask) and not wanders(npc, C) then
			for _, s in ipairs(npc.spawns or {}) do
				local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
				if c then
					list[#list + 1] = { id = id, name = npc.name, sub = npc.subName, faction = npc.faction, map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy }
				end
			end
		end
	end
	index[role] = list
	return list
end

-- A neutral object (Forever's mailboxes are "AH": anyone may use them) on the
-- other side's ground is no place to send the player: one in the other side's
-- capital (the spawn's map), or, with the ground data loaded (Nav.danger), in
-- one of its towns or guard posts (#5445: an Alliance paladin at Talrendis
-- Point was sent to a mailbox in Orgrimmar).
local CAPITAL_SIDE = { [1453] = "A", [1455] = "A", [1457] = "A", [1454] = "H", [1456] = "H", [1458] = "H" }
local function enemyGround(s, c, wx, wy, info, code)
	local own = CAPITAL_SIDE[s.map]
	if own and own ~= code then return true end
	local D = Nav.danger
	return (D and D.NearEnemyGround and info and D.NearEnemyGround(c, wx, wy, info.faction)) and true or false
end

-- The spawns of the Codex objects carrying `flag` (the mailbox) on the
-- player's side: their side is A, H or AH, none when unknown or hostile; a
-- both-sides one's spawns on the other side's ground left out (enemyGround).
local function objectPlaces(flag)
	local key = "object:" .. flag
	local list = index[key]
	if list then return list end
	local X, C = ns.Codex, ns.Compat
	local info = C.GetPlayerInfo and C.GetPlayerInfo()
	local code = info and FACTION[info.faction]
	list = {}
	if X.Each and X.Object then
		X.Each("object", function(id)
			local o = X.Object(id)
			if o and o[flag] and o.faction and o.faction ~= "" and friendly(o.faction, code) then
				local both = o.faction == "AH"
				for _, s in ipairs(o.spawns or {}) do
					local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
					if c and not (both and enemyGround(s, c, wx, wy, info, code)) then
						list[#list + 1] = { id = id, name = L["Mailbox"], map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy }
					end
				end
			end
		end)
	end
	index[key] = list
	return list
end

-- Places carry the NPC's name as read: drop them when the names pack lands
-- late, or when an NPC's learned name changes.
ns.On("NAMES_LOADED", function() index = {} end)
ns.On("NAME_LEARNED", function(kind) if kind == "npc" then index = {} end end)

-- The candidate places of a kind: list | nil, reason.
local function candidates(kind, line)
	if kind.key == "riding" then
		local C, Q, N = ns.Compat, ns.QoL, ns.Names
		local info = C.GetPlayerInfo and C.GetPlayerInfo()
		local trainer = Q and Q.Riding and info and Q.Riding.TrainerFor(info.race, info.faction)
		if not trainer then return nil, "none" end
		local c, wx, wy = C.MapToWorld(trainer.map, trainer.x, trainer.y, trainer.f)
		if not c then return nil, "none" end
		local name = (N and N.Npc and N.Npc(trainer.npc)) or trainer.npcName
		return { { id = trainer.npc, name = name, map = trainer.map, x = trainer.x, y = trainer.y,
			f = trainer.f, c = c, wx = wx, wy = wy } }
	end
	local ok, why = codexReady()
	if not ok then return nil, why end
	if kind.key == "trainer" then
		if line then
			-- The role's places are cached unfiltered; the rank and skill filter a copy
			local places = rolePlaces("trainer:" .. line)
			local PT = ns.ProfessionTrainers
			if not PT then return places end
			local C = ns.Compat
			local skill, maxRank
			if C.GetSkillRank then skill, maxRank = C.GetSkillRank(line) end
			local rank = PT.NextRank(line, skill or 0, maxRank)
			local info = C.GetPlayerInfo and C.GetPlayerInfo()
			local ok = PT.Accepts(line, info and FACTION[info.faction], skill or 0, rank)
			if not ok then return places end
			local out = {}
			for _, p in ipairs(places) do if ok(p.id) then out[#out + 1] = p end end
			return out, nil, rank
		end
		local all = {}
		for _, l in ipairs(professionLines()) do
			for _, p in ipairs(rolePlaces("trainer:" .. l)) do all[#all + 1] = p end
		end
		return all
	end
	if kind.key == "weapon" then
		local key = "weapon:" .. tostring(line or "any")
		if index[key] then return index[key] end
		local X, C = ns.Codex, ns.Compat
		local info = C.GetPlayerInfo and C.GetPlayerInfo()
		local code = info and FACTION[info.faction]
		local list = {}
		for id in pairs(WEAPON_MASTERS) do
			local npc = teaches(id, line, code) and X.Npc(id)
			if npc then
				for _, s in ipairs(npc.spawns or {}) do
					local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
					if c then
						list[#list + 1] = { id = id, name = npc.name, map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy }
					end
				end
			end
		end
		index[key] = list
		return list
	end
	if kind.key == "class" then
		local info = ns.Compat.GetPlayerInfo and ns.Compat.GetPlayerInfo()
		if not (info and info.class) then return nil, "none" end
		return rolePlaces("class:" .. info.class)
	end
	if kind.object then return objectPlaces(kind.object) end
	local list = rolePlaces(kind.role)
	if kind.without or kind.skip then
		local skip = {}
		if kind.without then
			for _, id in ipairs(ns.Codex.WithRole(kind.without)) do skip[id] = true end
		end
		if kind.skip then
			for id in pairs(kind.skip) do skip[id] = true end
		end
		local out = {}
		for _, p in ipairs(list) do
			if not skip[p.id] then out[#out + 1] = p end
		end
		list = out
	end
	if kind.side then
		-- The side's own ("A" or "H") or both sides' ("AH"); one of no known side is neither.
		local info = ns.Compat.GetPlayerInfo and ns.Compat.GetPlayerInfo()
		local want = kind.side == "both" and "AH" or (info and FACTION[info.faction])
		local out = {}
		for _, p in ipairs(list) do
			if want and p.faction == want then out[#out + 1] = p end
		end
		list = out
	end
	if not kind.only then return list end
	local QoL = ns.QoL
	local keep = QoL and QoL.data and QoL.data[kind.only] or {}
	local out = {}
	for _, p in ipairs(list) do
		if keep[p.id] then out[#out + 1] = p end
	end
	return out
end

---------------------------------------------------------------------------
-- Ranking
---------------------------------------------------------------------------

-- places with world c, wx, wy; here = { c, wx, wy } | nil; estimate(place)
-- -> seconds | nil. The nearest spawn of each NPC by straight line (the
-- player's continent first), the RANKED nearest of those estimated, the
-- quickest returned with its seconds (a straight-line run when the planner
-- has no answer on this continent; nil when nothing could be measured).
-- One place on two maps (the Codex lists a city's NPC on the city's map and
-- again on its zone's, the inner map first: forge-data codex/spawns.rs) is
-- the first one listed, never the copy a yard or two nearer: a target on
-- Durotar's map sends the route planner out of Orgrimmar's gate and back in
-- to reach Arnok in the Valley of Spirits.
function Nearby.Rank(places, here, estimate)
	local nearest, tier, dist = {}, {}, {}
	for _, p in ipairs(places) do
		local t, d = 1, 0
		if here then
			d = (p.wx - here.wx) ^ 2 + (p.wy - here.wy) ^ 2
			if p.c == here.c then t = 0 end
		end
		local held = nearest[p.id]
		local copy = held and held.map ~= p.map and held.c == p.c
			and (p.wx - held.wx) ^ 2 + (p.wy - held.wy) ^ 2 <= SAME_PLACE * SAME_PLACE
		if not copy and (not held or t < tier[held] or (t == tier[held] and d < dist[held])) then
			if held then tier[held], dist[held] = nil, nil end
			nearest[p.id] = p
			tier[p], dist[p] = t, d
		end
	end
	local list = {}
	for _, p in pairs(nearest) do list[#list + 1] = p end
	if #list == 0 then return nil end
	table.sort(list, function(a, b)
		if tier[a] ~= tier[b] then return tier[a] < tier[b] end
		if dist[a] ~= dist[b] then return dist[a] < dist[b] end
		return a.id < b.id
	end)
	local best, bestS
	for i = 1, math.min(RANKED, #list) do
		local p = list[i]
		local s = estimate(p)
		if not s and here and tier[p] == 0 then s = sqrt(dist[p]) / RUN_SPEED end
		if s and (not bestS or s < bestS) then best, bestS = p, s end
	end
	return best or list[1], bestS
end

local function estimate(p)
	return Nav.journey.Estimate(nil, p)
end

function Nearby.Find(key, line)
	key = ALIAS[key] or key
	local kind = BY_KEY[key]
	if not kind then return nil, "kind" end
	if key == "class" then
		local E = ns.Engine
		local t = E and E.NearestClassTrainer and E.NearestClassTrainer()
		if t then
			local place = { id = t.npc, name = t.npcName, map = t.map, x = t.x, y = t.y, f = t.f, z = t.z }
			return place, estimate(place)
		end
	end
	local places, why, rank = candidates(kind, line)
	if not places then return nil, why, rank end
	local C = ns.Compat
	local here
	local pc, px, py = C.GetPlayerWorldPosition()
	if pc then here = { c = pc, wx = px, wy = py } end
	local place, seconds = Nearby.Rank(places, here, estimate)
	if not place then return nil, rank and "rank" or "none", rank end
	return place, seconds, rank
end

-- The nearest place of a kind in the player's zone (its spawn on the
-- player's map or on the zone that map belongs to) within `yards` in a
-- straight line: place, yards | nil, reason. No planner estimate: a cheap
-- "is one here" for a check that runs on every zone change.
function Nearby.Near(key, yards)
	key = ALIAS[key] or key
	local kind = BY_KEY[key]
	if not kind then return nil, "kind" end
	local places, why = candidates(kind)
	if not places then return nil, why end
	local C = ns.Compat
	local map = C.GetPlayerMapPosition()
	local pc, px, py = C.GetPlayerWorldPosition()
	if not (map and pc) then return nil, "none" end
	local zone = C.GetUnitZone and C.GetUnitZone("player") or map
	local best, bestD
	for _, p in ipairs(places) do
		if p.c == pc and (p.map == map or p.map == zone) then
			local d = sqrt((p.wx - px) ^ 2 + (p.wy - py) ^ 2)
			if d <= yards and (not bestD or d < bestD) then best, bestD = p, d end
		end
	end
	if not best then return nil, "none" end
	return best, bestD
end

-- Every spawn of a kind on continent c (world c, wx, wy each): the list, made
-- once per kind and continent until the index is dropped | nil, reason (as
-- Find's). For a check that measures them itself (Engine's sell and repair
-- reminders, While you're here): the Codex's friendly NPCs outside instances.
function Nearby.PlacesOn(key, c)
	key = ALIAS[key] or key
	local kind = BY_KEY[key]
	if not kind then return nil, "kind" end
	local at = "on:" .. key .. ":" .. tostring(c)
	if index[at] then return index[at] end
	local places, why = candidates(kind)
	if not places then return nil, why end
	local list = {}
	for _, p in ipairs(places) do
		if p.c == c then list[#list + 1] = p end
	end
	index[at] = list
	return list
end

local function kindLabel(key, line, rank)
	if key == "trainer" and line then
		local name = Nearby.ProfessionName(line)
		-- Literal keys only: a translated value can arrive after Nearby loads
		if rank == 2 then name = format(L["Journeyman %s"], name)
		elseif rank == 3 then name = format(L["Expert %s"], name)
		elseif rank == 4 then name = format(L["Artisan %s"], name) end
		return format(L["%s trainer"], name)
	end
	if key == "weapon" and WEAPON_BY_LINE[line] then return format(L["Weapon master (%s)"], WEAPON_BY_LINE[line].label) end
	return BY_KEY[key].label
end

function Nearby.Go(key, line)
	key = ALIAS[key] or key
	local place, seconds, rank = Nearby.Find(key, line)
	if not place then
		local why = seconds
		if why == "kind" then
			ns.Print(L["Usage: /polestar near trainer [profession] | class | weapon | repair | reagents | vendor | food | general | arrows | bullets | ranged | innkeeper | bank | mailbox | auction | flight | stable"] .. " | transmog | riding | battlemaster")
		elseif why == "combat" then
			ns.Print(L["Nearby services can be looked up after combat."])
		elseif why == "missing" then
			ns.Print(L["Nearby services need the Polestar Codex addon, which is not installed: install every folder of the Polestar zip."])
		elseif why == "disabled" then
			ns.Print(L["Nearby services need the Polestar Codex addon: turn it on in the AddOns list."])
		elseif why == "empty" then
			ns.Print(L["Nearby services could not read the Polestar Codex: reinstall Polestar."])
		elseif why == "rank" then
			ns.Print(format(L["No %s for your side."], lower(kindLabel(key, line, rank))))
		elseif why == "none" then
			ns.Print(format(L["No %s known for your faction."], lower(kindLabel(key, line))))
		else
			ns.Print(format(L["Nearby services could not load the Polestar Codex (%s)."], tostring(why)))
		end
		return false
	end
	local name = place.name
	if BY_KEY[key].titled and place.sub and place.sub ~= "" then name = format("%s (%s)", name, place.sub) end
	-- A trip (Nav.StartTrip): it ends at the service, or on "Back to the guide".
	local target = Nav.SetTarget(place.map, place.x, place.y, name, place.f, BY_KEY[key].stop, place.z)
	if not target then return false end
	-- The NPC (not a mailbox) for the target button to name first (#4872).
	Nav.StartTrip(target, name, kindLabel(key, line, rank), nil, not BY_KEY[key].object and place.name and { name = place.name, id = place.id } or nil)
	local zone = ns.Compat.GetMapName(place.map) or "?"
	local Q = ns.QoL
	local time = seconds and Q and Q.Duration and Q.Duration(seconds)
	if time then
		ns.Print(format(L["Nearest %s: %s, %s, about %s away."], lower(kindLabel(key, line, rank)), name, zone, time))
	else
		ns.Print(format(L["Nearest %s: %s, %s."], lower(kindLabel(key, line, rank)), name, zone))
	end
	Nav.SayGuideHidden()
	return true
end

-- The friendly vendors on continent c that the Codex says sell item `id`
-- (their spawns, as PlacesOn's): the list, kept until the index is dropped |
-- nil, reason.
function Nearby.Sellers(id, c)
	local at = "sells:" .. tostring(id) .. ":" .. tostring(c)
	if index[at] then return index[at] end
	local ok, why = codexReady()
	if not ok then return nil, why end
	local item = ns.Codex.Item(id)
	if not item then return nil, "none" end
	local sells = {}
	for _, s in ipairs(item.sources or {}) do
		if s.type == "vendor" and s.npc then sells[s.npc] = true end
	end
	local list = {}
	for _, p in ipairs(rolePlaces("vendor")) do
		if p.c == c and sells[p.id] then list[#list + 1] = p end
	end
	index[at] = list
	return list
end

-- "/polestar near <kind> [profession]"; a profession alone means its trainer.
function Nearby.Command(rest)
	local text = lower((rest or ""):match("^%s*(.-)%s*$"))
	local word, more = text:match("^(%S+)%s*(.-)$")
	if not word then
		ns.Print(L["Usage: /polestar near trainer [profession] | class | weapon | repair | reagents | vendor | food | general | arrows | bullets | ranged | innkeeper | bank | mailbox | auction | flight | stable"] .. " | transmog | riding | battlemaster")
		return
	end
	local key = ALIAS[word] or word
	if BY_KEY[key] then
		local line
		if key == "trainer" and more ~= "" then
			line = professionLine(more)
			if not line then
				ns.Print(format(L["No profession called %s."], more))
				return
			end
		end
		Nearby.Go(key, line)
		return
	end
	local line = professionLine(text)
	if line then
		Nearby.Go("trainer", line)
	else
		Nearby.Go(word)
	end
end

---------------------------------------------------------------------------
-- Menus
---------------------------------------------------------------------------

-- Not while Polestar is hidden: no entry of Polestar's in the game's menus.
local function addMenu(_, root)
	if ns.Hidden() or (ns.LiteMode and ns.LiteMode()) or not ns.Get("nav.nearbyMenu") then return end
	local sub = root:CreateButton(L["Nearby services"])
	for _, k in ipairs(KINDS) do
		if k.key == "trainer" then
			local trainers = sub:CreateButton(k.label)
			trainers:CreateButton(L["Nearest"], function() Nearby.Go("trainer") end)
			for _, line in ipairs(professionLines()) do
				trainers:CreateButton(Nearby.ProfessionName(line), function() Nearby.Go("trainer", line) end)
			end
		elseif k.key == "weapon" then
			local masters = sub:CreateButton(k.label)
			masters:CreateButton(L["Nearest"], function() Nearby.Go("weapon") end)
			for _, w in ipairs(Nearby.Weapons()) do
				local line = w.line
				masters:CreateButton(w.label, function() Nearby.Go("weapon", line) end)
			end
		elseif k.key == "vendor" or k.key == "auction" then
			local page = sub:CreateButton(k.label)
			for _, v in ipairs(Nearby.Page(k.key)) do
				local key = v.key
				page:CreateButton(v.label, function() Nearby.Go(key) end)
			end
		elseif k.under then
			-- On its page (the vendor's, the auction house's).
		else
			local key = k.key
			sub:CreateButton(k.label, function() Nearby.Go(key) end)
		end
	end
end
Nearby.AddMenu = addMenu

-- The guide window's "Nearby" button (UI/GuideFrame.lua): the everyday
-- services first, then a trainer for each profession the character has (any
-- profession trainer when it has none), then the rest. Each entry is
-- { key, line, label, icon }, for Nearby.Go(key, line); the vendor and the
-- weapon master are pages of their own (`page`, `weapons`).
local BUTTON_ORDER = { "vendor", "repair", "innkeeper", "flight", "class", "trainer", "riding", "weapon", "-", "reagents", "bank", "mailbox", "auction", "stable", "battlemaster", "transmogrifier" }
local ICONS = { vendor = "icon-vendor", repair = "icon-buy", innkeeper = "icon-sethome", flight = "icon-fly",
	class = "icon-train", trainer = "icon-skill", riding = "icon-train", weapon = "icon-train" }

function Nearby.MenuItems()
	local items = {}
	for _, key in ipairs(BUTTON_ORDER) do
		if key == "-" then
			items[#items + 1] = { separator = true }
		elseif key == "trainer" then
			local known = 0
			for _, line in ipairs(professionLines()) do
				local rank = ns.Compat.GetSkillRank(line)
				if rank and rank > 0 then
					known = known + 1
					items[#items + 1] = { key = key, line = line, label = kindLabel(key, line), icon = ICONS.trainer }
				end
			end
			if known == 0 then items[#items + 1] = { key = key, label = BY_KEY[key].label, icon = ICONS.trainer } end
		elseif key == "vendor" or key == "auction" then
			-- What to buy, or which side's auction house, to pick from: { key, label } each.
			items[#items + 1] = { key = key, label = BY_KEY[key].label, icon = ICONS[key], page = Nearby.Page(key) }
		elseif key == "weapon" then
			-- Its weapons, to pick from: { key, line, label, known, level } each.
			local weapons = {}
			for _, w in ipairs(Nearby.Weapons()) do
				weapons[#weapons + 1] = { key = key, line = w.line, label = w.label, known = w.known, level = w.level }
			end
			if #weapons > 0 then items[#items + 1] = { key = key, label = BY_KEY[key].label, icon = ICONS.weapon, weapons = weapons } end
		else
			items[#items + 1] = { key = key, label = BY_KEY[key].label, icon = ICONS[key] }
		end
	end
	return items
end

-- Nearby services in Polestar's own popover menu (Nav/Prompts.lua's arrow
-- menu, etc.), with vendor, auction house and weapon-master sub-pages. `opts`: optional
-- `{ onBack = fn, menuOpts = table }` where `onBack` adds a leading Back row
-- returning to the caller's menu.
local function openWeaponPage(anchor, entry, opts)
	local W = ns.Widgets
	if not (W and W.ShowMenu) then return end
	local fight = InCombatLockdown and InCombatLockdown()
	local items = {
		{ text = L["Back"], icon = "chevron-left", onClick = function() Nearby.ShowMenu(anchor, opts) end },
		{ separator = true },
	}
	for _, w in ipairs(entry.weapons) do
		local text, off = w.label, fight
		if w.known then
			text, off = format(L["%s (known)"], w.label), true
		elseif w.level then
			text, off = format(L["%s (from level %d)"], w.label, w.level), true
		end
		local line = w.line
		items[#items + 1] = { text = text, disabled = off, onClick = function() Nearby.Go("weapon", line) end }
	end
	W.ShowMenu(anchor, items, opts and opts.menuOpts)
end

local function openPage(anchor, entry, opts)
	local W = ns.Widgets
	if not (W and W.ShowMenu) then return end
	local fight = InCombatLockdown and InCombatLockdown()
	local items = {
		{ text = L["Back"], icon = "chevron-left", onClick = function() Nearby.ShowMenu(anchor, opts) end },
		{ separator = true },
	}
	for _, p in ipairs(entry.page) do
		local key = p.key
		items[#items + 1] = { text = p.label, disabled = fight, onClick = function() Nearby.Go(key) end }
	end
	W.ShowMenu(anchor, items, opts and opts.menuOpts)
end

function Nearby.ShowMenu(anchor, opts)
	local W = ns.Widgets
	if not (W and W.ShowMenu and anchor) then return end
	local onBack = opts and opts.onBack
	if not onBack and W.MenuShown and W.MenuShown(anchor) then return W.HideMenu() end
	local fight = InCombatLockdown and InCombatLockdown()
	local items = {}
	if onBack then
		items[#items + 1] = { text = L["Back"], icon = "chevron-left", onClick = onBack }
		items[#items + 1] = { separator = true }
	elseif Nav.Trip and Nav.Trip() then
		items[#items + 1] = { text = L["Back to the guide"], icon = "chevron-left", onClick = function() Nav.EndTrip() end }
		items[#items + 1] = { separator = true }
	end
	for _, e in ipairs(Nearby.MenuItems()) do
		if e.separator then
			items[#items + 1] = e
		elseif e.page then
			items[#items + 1] = { text = e.label .. "  \226\128\186", icon = e.icon, disabled = fight,
				onClick = function() openPage(anchor, e, opts) end }
		elseif e.weapons then
			items[#items + 1] = { text = e.label .. "  \226\128\186", icon = e.icon, disabled = fight,
				onClick = function() openWeaponPage(anchor, e, opts) end }
		else
			local key, line = e.key, e.line
			items[#items + 1] = { text = e.label, icon = e.icon, disabled = fight,
				onClick = function() Nearby.Go(key, line) end }
		end
	end
	W.ShowMenu(anchor, items, opts and opts.menuOpts)
end

-- Not with the gamepad interface (ns.GamepadUI): the game's menus join its
-- focus as they open, and an entry of Polestar's runs in that flow.
ns.OnLogin(function()
	if ns.GamepadUI() or not (Menu and Menu.ModifyMenu) then return end
	Menu.ModifyMenu("MENU_WORLD_MAP_TRACKING", addMenu)
	Menu.ModifyMenu("MENU_MINIMAP_TRACKING", addMenu)
end)

ns.RegisterCommand("near", Nearby.Command,
	L["Point the arrow at the nearest trainer, class trainer, repair, reagents, vendor, innkeeper, bank, mailbox, auction house, flight master, stable master or battlemaster"], true)
