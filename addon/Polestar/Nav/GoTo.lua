-- Go to: search any place by name or service, ranked by real travel time from
-- where the player stands using Polestar's travel planner (walk, flights,
-- boats, portals, class teleports and Hearthstone).
--
--   GoTo.Search(text[, opts]) -> results, reason
--     results[i] = { kind, id, name, label, subtitle, kindLabel, icon, stop,
--                    map, x, y, f, z, c, wx, wy, seconds, matchTier }
--     reason: nil, or a Codex status ("missing" | "disabled" | "combat" |
--       "empty" | ...) when Codex-backed results could not be read (TravelData
--       towns, inns, flight hubs, docks and zones are still returned).
--   GoTo.Go(result) -> true | false   points the arrow at `result` as a trip
--   GoTo.FormatTime(seconds) -> text | nil
--   GoTo.ClearCache()
--
-- Supports every interface language: folds accents and Cyrillic through
-- Search.Fold, matches service names in both the interface language (L[...],
-- localized profession/weapon/class names) and English, matches Codex NPCs,
-- dungeons and zones in both the client's language (Polestar.Names / C_Map)
-- and English, and handles compound queries such as "Ironforge auction house",
-- "Goldshire inn", "Stormwind weapon trainer" or "mining trainer ironforge".

local ADDON, ns = ...
local Nav = ns.Nav
local L = ns.L

local type, ipairs, pairs, tonumber, tostring = type, ipairs, pairs, tonumber, tostring
local sqrt, floor, min, huge = math.sqrt, math.floor, math.min, math.huge
local format, lower, find, sub, gsub, byte = string.format, string.lower, string.find, string.sub, string.gsub, string.byte

local GoTo = {}
Nav.goTo = GoTo
ns.GoTo = GoTo

local MAX_RESULTS = 16
local ESTIMATE_CAP = 18
local SAME_PLACE = 50     -- yards: one spawn on city + outer zone map
local TOWN_NEAR = 180     -- yards: associate a mailbox/NPC with its nearest inn/hub name
local BOUND_NEAR = 250    -- yards: always price candidates near the Hearthstone or teleport landings
local RUN_SPEED = 7
local WANDER = 100
local FACTION = { Alliance = "A", Horde = "H" }
local FACTION_MASK = { Alliance = 1, Horde = 2 }
local DOT = " \194\183 "

---------------------------------------------------------------------------
-- Folding (delegates to Search.Fold when loaded)
---------------------------------------------------------------------------

local function fold(s)
	if type(s) ~= "string" or s == "" then return "" end
	local S = ns.Search
	if S and S.Fold then return S.Fold(s) end
	s = lower(s)
	s = gsub(s, "\226\128\153", "")
	s = gsub(s, "'", "")
	s = gsub(s, "[%p%c]", " ")
	s = gsub(s, "%s+", " ")
	if byte(s, 1) ~= 32 then s = " " .. s end
	if byte(s, -1) == 32 then s = sub(s, 1, -2) end
	return s
end

local function foldBody(s)
	local f = fold(s)
	return f ~= "" and sub(f, 2) or ""
end

local function splitWords(body)
	local out = {}
	for w in body:gmatch("%S+") do out[#out + 1] = w end
	return out
end

-- Match tier of folded haystack `h` (" word word") against folded query `q`
-- (" query"), body ("query") and `words`. 4 exact, 3 prefix, 2 word prefix,
-- 1 substring, 0 all words; nil no match.
local function matchTier(h, q, body, words)
	if not h or h == "" then return nil end
	if h == q then return 4 end
	local pos = find(h, body, 2, true)
	if pos == 2 then return 3 end
	if pos then
		if find(h, q, 1, true) then return 2 end
		return 1
	end
	if words and #words > 1 then
		for i = 1, #words do
			if not find(h, words[i], 2, true) then return nil end
		end
		return 0
	end
	return nil
end

local function allWordsMatch(haystack, words)
	if not words or #words == 0 then return true end
	for i = 1, #words do
		if not find(haystack, words[i], 1, true) then return false end
	end
	return true
end

---------------------------------------------------------------------------
-- Player & Codex helpers
---------------------------------------------------------------------------

local function playerInfo()
	local C = ns.Compat
	local info = C and C.GetPlayerInfo and C.GetPlayerInfo() or {}
	return info, FACTION[info.faction], FACTION_MASK[info.faction]
end

local function friendly(faction, code)
	return faction == nil or faction == "AH" or (code ~= nil and faction:find(code, 1, true) ~= nil)
end

local function factionMaskOk(mask, pmask)
	if not mask or mask == 3 or not pmask then return true end
	return mask == pmask
end

local function codexReady()
	local X = ns.Codex
	if not (X and X.IsLoaded and X.WithRole and X.Npc) then return false, "missing" end
	if not X.IsLoaded() then
		if InCombatLockdown and InCombatLockdown() then return false, "combat" end
		local ok, why = false, "missing"
		if X.Load then ok, why = X.Load() end
		if not ok then return false, why or "error" end
	end
	if #X.WithRole("vendor") == 0 then return false, "empty" end
	return true, nil
end

local function zoneName(map)
	local C = ns.Compat
	return map and C and C.GetMapName and C.GetMapName(map) or nil
end

local function wanders(npc, C)
	if not (npc.rare or npc.rareSpawn) then return false end
	local c0, pts, sx, sy = nil, {}, 0, 0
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

---------------------------------------------------------------------------
-- Service definitions (localized + English phrases)
---------------------------------------------------------------------------

local ICONS = {
	innkeeper = "icon-sethome",
	flight = "icon-fly",
	mailbox = "icon-goto",
	auction = "icon-vendor",
	bank = "icon-vendor",
	vendor = "icon-vendor",
	repair = "icon-repair",
	reagents = "icon-buy",
	food = "icon-vendor",
	general = "icon-vendor",
	arrows = "icon-vendor",
	bullets = "icon-vendor",
	ranged = "icon-vendor",
	class = "icon-train",
	trainer = "icon-skill",
	weapon = "icon-train",
	riding = "icon-mount",
	stable = "icon-interact",
	transmogrifier = "icon-interact",
	town = "icon-explore",
	landmark = "icon-explore",
	zone = "icon-explore",
	instance = "icon-dungeon",
	npc = "icon-talk",
}

local ENGLISH_PROFESSIONS = {
	[171] = "Alchemy", [164] = "Blacksmithing", [333] = "Enchanting", [202] = "Engineering",
	[182] = "Herbalism", [165] = "Leatherworking", [186] = "Mining", [393] = "Skinning",
	[197] = "Tailoring", [185] = "Cooking", [356] = "Fishing", [129] = "First Aid",
}

local ENGLISH_WEAPONS = {
	[43] = { "swords", "sword", "one handed swords" },
	[55] = { "two handed swords", "2h swords", "2h sword" },
	[44] = { "axes", "axe", "one handed axes" },
	[172] = { "two handed axes", "2h axes", "2h axe" },
	[54] = { "maces", "mace", "one handed maces" },
	[160] = { "two handed maces", "2h maces", "2h mace" },
	[229] = { "polearms", "polearm" },
	[136] = { "staves", "staff" },
	[173] = { "daggers", "dagger" },
	[473] = { "fist weapons", "fist" },
	[45] = { "bows", "bow" },
	[226] = { "crossbows", "crossbow" },
	[46] = { "guns", "gun" },
	[176] = { "thrown" },
}

local serviceCache
local roleCache = {}
local travelPlaceCache

function GoTo.ClearCache()
	serviceCache = nil
	roleCache = {}
	travelPlaceCache = nil
end

function GoTo.DropResultsCache()
	roleCache = {}
end

ns.On("NAMES_LOADED", GoTo.ClearCache)
ns.On("NAME_LEARNED", function(kind) if kind == "npc" then GoTo.ClearCache() end end)

local function addPhrase(list, seen, text)
	local b = foldBody(text)
	if b ~= "" and not seen[b] then
		seen[b] = true
		list[#list + 1] = b
	end
end

local function buildServices()
	if serviceCache then return serviceCache end
	local Nearby = Nav.nearby
	local defs = {}
	local function reg(key, label, phrases, extra)
		local list, seen = {}, {}
		addPhrase(list, seen, label)
		for _, p in ipairs(phrases) do addPhrase(list, seen, p) end
		local def = {
			key = key, label = label, phrases = list,
			role = extra and extra.role,
			object = extra and extra.object,
			without = extra and extra.without,
			only = extra and extra.only,
			stop = extra and extra.stop,
			line = extra and extra.line,
			titled = extra and extra.titled,
			icon = ICONS[key] or "icon-goto",
		}
		defs[#defs + 1] = def
	end

	-- Core services (localized L[...] + English aliases)
	reg("innkeeper", L["Innkeeper"], { L["Inn"], "innkeeper", "inn", "tavern", "hearth" }, { role = "innkeeper", stop = "innkeeper" })
	reg("mailbox", L["Mailbox"], { L["Mail"], "mailbox", "mail", "postbox", "post" }, { object = "mailbox" })
	reg("auction", L["Auction house"], { L["Auctioneer"], "auction house", "auctioneer", "auction", "ah" }, { role = "auctioneer" })
	reg("flight", L["Flight master"], { L["Flight path"], "flight master", "flightmaster", "flight", "fp", "gryphon master", "wind rider master", "bat handler", "hippogryph master" }, { role = "flightmaster", stop = "flightmaster" })
	reg("bank", L["Bank"], { L["Banker"], "bank", "banker", "vault" }, { role = "banker" })
	reg("weapon", L["Weapon master"], { L["Weapon trainer"], "weapon master", "weapon trainer", "weapon", "weapons" }, { stop = "trainer" })
	reg("class", L["Class trainer"], { "class trainer" }, { stop = "trainer" })
	reg("riding", L["Riding trainer"], { "riding trainer", "riding", "mount trainer" }, { stop = "trainer" })
	reg("repair", L["Repair"], { "repair" }, { role = "repair" })
	reg("reagents", L["Reagents"], { "reagents", "reagent" }, { role = "vendor", only = "reagentVendors" })
	reg("food", L["Food & drink"], { L["Food"], L["Drink"], "food", "drink", "water", "food and drink" }, { role = "sells:food", without = "trainer", titled = true })
	reg("general", L["General goods"], { "general goods", "general", "supplies" }, { role = "sells:general", without = "trainer", titled = true })
	reg("arrows", L["Arrows"], { "arrows", "arrow", "ammo" }, { role = "sells:arrows", without = "trainer", titled = true })
	reg("bullets", L["Bullets"], { "bullets", "bullet" }, { role = "sells:bullets", without = "trainer", titled = true })
	reg("ranged", L["Bows & guns"], { "bows and guns", "bows & guns", "ranged vendor" }, { role = "sells:ranged", without = "trainer", titled = true })
	reg("vendor", L["Vendor"], { L["Merchant"], "vendor", "merchant", "shop", "sell" }, { role = "vendor", without = "trainer", titled = true })
	reg("stable", L["Stable master"], { "stable master", "stablemaster", "stable" }, { role = "stablemaster" })
	reg("transmogrifier", L["Transmogrifier"], { "transmogrifier", "transmog" }, { role = "transmogrifier" })

	-- Player's own class trainer by class name (localized + English)
	local info = playerInfo()
	if info.class then
		local eng = lower(info.class)
		local phrases = { eng .. " trainer", eng }
		local locMale = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[info.class]
		local locFemale = LOCALIZED_CLASS_NAMES_FEMALE and LOCALIZED_CLASS_NAMES_FEMALE[info.class]
		if locMale then
			phrases[#phrases + 1] = locMale .. " " .. L["Trainer"]
			phrases[#phrases + 1] = format(L["%s trainer"], locMale)
		end
		if locFemale and locFemale ~= locMale then
			phrases[#phrases + 1] = locFemale .. " " .. L["Trainer"]
			phrases[#phrases + 1] = format(L["%s trainer"], locFemale)
		end
		reg("class", L["Class trainer"], phrases, { stop = "trainer" })
	end

	-- Specific weapon masters (e.g. "sword trainer", "bows", localized)
	if Nearby and Nearby.WEAPONS then
		for _, w in ipairs(Nearby.WEAPONS) do
			local phrases = {
				format(L["%s trainer"], w.label),
				w.label .. " " .. L["Trainer"],
				w.label .. " " .. L["Weapon master"],
				w.label,
			}
			for _, eng in ipairs(ENGLISH_WEAPONS[w.line] or {}) do
				phrases[#phrases + 1] = eng .. " trainer"
				phrases[#phrases + 1] = eng .. " master"
				phrases[#phrases + 1] = eng
			end
			reg("weapon", format(L["Weapon master (%s)"], w.label), phrases, { line = w.line, stop = "trainer" })
		end
	end

	-- Specific profession trainers (localized + English)
	local lines = ns.Compat and ns.Compat.SKILL_LINES or {}
	local seenLine = {}
	for _, line in pairs(lines) do
		if line ~= 762 and not seenLine[line] then
			seenLine[line] = true
			local locName = Nearby and Nearby.ProfessionName and Nearby.ProfessionName(line) or ENGLISH_PROFESSIONS[line]
			local engName = ENGLISH_PROFESSIONS[line]
			local label = locName and format(L["%s trainer"], locName) or L["Profession trainer"]
			local phrases = {}
			if locName then
				phrases[#phrases + 1] = format(L["%s trainer"], locName)
				phrases[#phrases + 1] = locName .. " " .. L["Trainer"]
				phrases[#phrases + 1] = locName
			end
			if engName then
				phrases[#phrases + 1] = engName .. " trainer"
				phrases[#phrases + 1] = engName
			end
			reg("trainer", label, phrases, { line = line, stop = "trainer" })
		end
	end

	-- Generic profession trainer last (shortest phrase "trainer")
	reg("trainer", L["Profession trainer"], { L["Trainer"], "profession trainer", "trainer", "trainers" }, { stop = "trainer" })

	-- Flatten into a sorted phrase table (longest phrase first so "auction house" beats "auction"
	-- and "weapon trainer" beats "trainer").
	local entries = {}
	for _, def in ipairs(defs) do
		for _, p in ipairs(def.phrases) do
			entries[#entries + 1] = { phrase = p, padded = " " .. p .. " ", len = #p, def = def }
		end
	end
	table.sort(entries, function(a, b)
		if a.len ~= b.len then return a.len > b.len end
		return a.phrase < b.phrase
	end)
	serviceCache = entries
	return entries
end

-- Match a folded query body against service phrases.
-- Returns: def, remainderBody, isExact (true when exact phrase match, false when prefix)
local function matchService(body)
	local entries = buildServices()
	local padded = " " .. body .. " "
	-- 1. Complete word-boundary phrase match (longest first)
	for i = 1, #entries do
		local e = entries[i]
		local s, f = find(padded, e.padded, 1, true)
		if s then
			local left = sub(padded, 1, s - 1)
			local right = sub(padded, f + 1)
			local rem = (left .. " " .. right):gsub("^%s+", ""):gsub("%s+$", ""):gsub("%s+", " ")
			return e.def, rem, true
		end
	end
	-- 2. Prefix match while typing (at least 2 chars, single or multi-word prefix of a service phrase)
	if #body >= 2 then
		local best
		for i = 1, #entries do
			local e = entries[i]
			if find(e.phrase, body, 1, true) == 1 then
				if not best or e.len < best.len then best = e end
			end
		end
		if best then return best.def, "", false end
	end
	return nil, body, false
end

---------------------------------------------------------------------------
-- TravelData lookup helpers (town/inn names for enrichment & town search)
---------------------------------------------------------------------------

local function innInfoByNpc()
	local d = Nav.GetTravelData and Nav.GetTravelData()
	local byNpc = {}
	if not (d and d.inns) then return byNpc end
	local T = Nav.travel
	for _, inn in ipairs(d.inns) do
		if inn.npc then
			local loc = T and T.PlaceName and T.PlaceName(inn)
			local names = {}
			if loc then names[#names + 1] = loc end
			for _, n in ipairs(inn.names or {}) do
				if n ~= loc then names[#names + 1] = n end
			end
			byNpc[inn.npc] = { display = loc or (inn.names and inn.names[1]), names = names }
		end
	end
	return byNpc
end

local function nearestTownName(c, wx, wy)
	local d = Nav.GetTravelData and Nav.GetTravelData()
	if not (d and c and wx and wy) then return nil end
	local T = Nav.travel
	local best, bestName = TOWN_NEAR * TOWN_NEAR, nil
	for _, inn in ipairs(d.inns or {}) do
		if inn.c == c and inn.wx and inn.wy then
			local dd = (inn.wx - wx) ^ 2 + (inn.wy - wy) ^ 2
			if dd < best then
				best = dd
				bestName = (T and T.PlaceName and T.PlaceName(inn)) or (inn.names and inn.names[1])
			end
		end
	end
	for _, node in ipairs(d.taxi or {}) do
		if node.c == c and node.wx and node.wy then
			local dd = (node.wx - wx) ^ 2 + (node.wy - wy) ^ 2
			if dd < best then
				best = dd
				bestName = (T and T.TaxiName and T.TaxiName(node, true)) or node.short or node.name
			end
		end
	end
	return bestName
end

---------------------------------------------------------------------------
-- Candidate builders: Services
---------------------------------------------------------------------------

local function rolePlaces(role)
	if roleCache[role] then return roleCache[role] end
	local X, C = ns.Codex, ns.Compat
	local info, code, mask = playerInfo()
	local only = role == "flightmaster" and Nav.TaxiNpcClass
	local side = role == "flightmaster" and Nav.TaxiNpcSide
	local innByNpc = role == "innkeeper" and innInfoByNpc() or nil
	local list = {}
	for _, id in ipairs(X.WithRole(role)) do
		local npc = X.Npc(id)
		local class = only and only(id)
		local flies = side and side(id)
		if npc and not npc.instance and friendly(npc.faction, code)
			and not (class and class ~= info.class)
			and not (flies and flies ~= 3 and mask and flies ~= mask)
			and not wanders(npc, C) then
			local innMeta = innByNpc and innByNpc[id]
			for _, s in ipairs(npc.spawns or {}) do
				local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
				if c then
					list[#list + 1] = {
						kind = "npc", id = id, name = npc.name, sub = npc.subName,
						town = innMeta and innMeta.display or nil,
						aliases = innMeta and innMeta.names or nil,
						map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy,
					}
				end
			end
		end
	end
	roleCache[role] = list
	return list
end

local function objectPlaces(flag, label)
	local key = "object:" .. flag
	if roleCache[key] then return roleCache[key] end
	local X, C = ns.Codex, ns.Compat
	local _, code = playerInfo()
	local list = {}
	if X.Each and X.Object then
		X.Each("object", function(id)
			local o = X.Object(id)
			if o and o[flag] and o.faction and o.faction ~= "" and friendly(o.faction, code) then
				for _, s in ipairs(o.spawns or {}) do
					local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
					if c then
						list[#list + 1] = {
							kind = "object", id = id, name = label,
							town = nearestTownName(c, wx, wy),
							map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy,
							bySpot = true,
						}
					end
				end
			end
		end)
	end
	roleCache[key] = list
	return list
end

local function weaponMasterPlaces(line)
	local key = "weapon:" .. tostring(line or "any")
	if roleCache[key] then return roleCache[key] end
	local Nearby, X, C = Nav.nearby, ns.Codex, ns.Compat
	local _, code = playerInfo()
	local masters = Nearby and Nearby.WEAPON_MASTERS or {}
	local list, seen = {}, {}
	local function addNpc(id)
		if seen[id] then return end
		seen[id] = true
		local npc = X.Npc(id)
		if npc and not npc.instance and friendly(npc.faction, code) then
			for _, s in ipairs(npc.spawns or {}) do
				local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
				if c then
					list[#list + 1] = {
						kind = "npc", id = id, name = npc.name, sub = npc.subName or L["Weapon master"],
						map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy,
					}
				end
			end
		end
	end
	for id, m in pairs(masters) do
		local ok = (not code or m[1] == code)
		if ok and line then
			ok = false
			for i = 2, #m do if m[i] == line then ok = true; break end end
		end
		if ok then addNpc(id) end
	end
	if not line and X.WithRole then
		for _, id in ipairs(X.WithRole("weapon")) do addNpc(id) end
	end
	roleCache[key] = list
	return list
end

local function serviceCandidates(def)
	local C = ns.Compat
	if def.key == "riding" then
		local Q, N = ns.QoL, ns.Names
		local info = playerInfo()
		local trainer = Q and Q.Riding and info and Q.Riding.TrainerFor and Q.Riding.TrainerFor(info.race, info.faction)
		if not trainer then return {}, nil end
		local c, wx, wy = C.MapToWorld(trainer.map, trainer.x, trainer.y, trainer.f)
		if not c then return {}, nil end
		local name = (N and N.Npc and N.Npc(trainer.npc)) or trainer.npcName
		return { { kind = "npc", id = trainer.npc, name = name, sub = L["Riding trainer"],
			map = trainer.map, x = trainer.x, y = trainer.y, f = trainer.f, c = c, wx = wx, wy = wy } }, nil
	end

	-- TravelData fallback for innkeeper & flight when Codex is unavailable
	local ok, why = codexReady()
	if not ok then
		local d = Nav.GetTravelData and Nav.GetTravelData()
		local T = Nav.travel
		local info, _, mask = playerInfo()
		if d and def.key == "innkeeper" then
			local list = {}
			for _, inn in ipairs(d.inns or {}) do
				if inn.c and inn.wx and inn.wy then
					local name = (T and T.PlaceName and T.PlaceName(inn)) or (inn.names and inn.names[1]) or L["Inn"]
					list[#list + 1] = {
						kind = "inn", id = inn.npc or name, name = name, town = name, aliases = inn.names,
						map = inn.map, x = inn.x, y = inn.y, f = inn.f, c = inn.c, wx = inn.wx, wy = inn.wy,
					}
				end
			end
			return list, why
		elseif d and def.key == "flight" then
			local list = {}
			for _, node in ipairs(d.taxi or {}) do
				if factionMaskOk(node.faction, mask) and (not node.class or node.class == info.class) then
					local name = (T and T.TaxiName and T.TaxiName(node, true)) or node.short or node.name
					list[#list + 1] = {
						kind = "flight", id = node.id, name = name, town = name, aliases = { node.name, node.short },
						map = node.map, x = node.x, y = node.y, f = node.f, z = node.z, c = node.c, wx = node.wx, wy = node.wy,
					}
				end
			end
			return list, why
		end
		return {}, why
	end

	if def.key == "weapon" then return weaponMasterPlaces(def.line), nil end
	if def.key == "class" then
		local info = playerInfo()
		if not info.class then return {}, nil end
		return rolePlaces("class:" .. info.class), nil
	end
	if def.key == "trainer" then
		if def.line then return rolePlaces("trainer:" .. def.line), nil end
		local all = {}
		local seen = {}
		for _, line in pairs(C.SKILL_LINES or {}) do
			if line ~= 762 and not seen[line] then
				seen[line] = true
				for _, p in ipairs(rolePlaces("trainer:" .. line)) do all[#all + 1] = p end
			end
		end
		return all, nil
	end
	if def.object then return objectPlaces(def.object, def.label), nil end

	local list = rolePlaces(def.role)
	if def.without then
		local skip = {}
		for _, id in ipairs(ns.Codex.WithRole(def.without)) do skip[id] = true end
		local out = {}
		for _, p in ipairs(list) do if not skip[p.id] then out[#out + 1] = p end end
		list = out
	end
	if def.only then
		local keep = ns.QoL and ns.QoL.data and ns.QoL.data[def.only] or {}
		local out = {}
		for _, p in ipairs(list) do if keep[p.id] then out[#out + 1] = p end end
		list = out
	end
	return list, nil
end

---------------------------------------------------------------------------
-- Candidate builders: Towns, Landmarks, Zones, Dungeons, NPCs
---------------------------------------------------------------------------

local function buildTravelPlaces()
	if travelPlaceCache then return travelPlaceCache end
	local d = Nav.GetTravelData and Nav.GetTravelData()
	local T = Nav.travel
	local C = ns.Compat
	local info, code, mask = playerInfo()
	local X = ns.Codex
	local codexOn = X and X.IsLoaded and X.IsLoaded() and X.Npc
	local places = {}
	local seenName = {}

	local function addPlace(p)
		local key = foldBody(p.name)
		if key == "" then return end
		if seenName[key] then return end
		seenName[key] = true
		local hay = { fold(p.name) }
		for _, a in ipairs(p.aliases or {}) do
			if type(a) == "string" and a ~= "" then hay[#hay + 1] = fold(a) end
		end
		local zn = zoneName(p.map)
		if zn then hay[#hay + 1] = fold(zn) end
		p.hay = hay
		places[#places + 1] = p
	end

	if d then
		-- Flight hubs / towns
		for _, node in ipairs(d.taxi or {}) do
			if factionMaskOk(node.faction, mask) and (not node.class or node.class == info.class) then
				local locShort = T and T.TaxiName and T.TaxiName(node, true)
				local locFull = T and T.TaxiName and T.TaxiName(node, false)
				addPlace({
					kind = "town", id = "taxi:" .. tostring(node.id),
					name = locShort or node.short or node.name,
					kindLabel = L["Town"], icon = ICONS.town,
					aliases = { locFull, node.short, node.name },
					map = node.map, x = node.x, y = node.y, f = node.f, z = node.z, c = node.c, wx = node.wx, wy = node.wy,
				})
			end
		end
		-- Inns / towns (faction-checked against Codex innkeeper when loaded)
		for _, inn in ipairs(d.inns or {}) do
			local ok = true
			if codexOn and inn.npc then
				local npc = X.Npc(inn.npc)
				if npc and npc.faction and not friendly(npc.faction, code) then ok = false end
			end
			if ok and inn.c and inn.wx and inn.wy then
				local loc = T and T.PlaceName and T.PlaceName(inn)
				local primary = loc or (inn.names and inn.names[1])
				if primary then
					addPlace({
						kind = "town", id = "inn:" .. tostring(inn.npc or primary),
						name = primary,
						kindLabel = L["Town"], icon = ICONS.town,
						aliases = inn.names,
						map = inn.map, x = inn.x, y = inn.y, f = inn.f, c = inn.c, wx = inn.wx, wy = inn.wy,
					})
				end
			end
		end
		-- Docks / ports / stations
		for _, tr in ipairs(d.transports or {}) do
			if factionMaskOk(tr.faction, mask) then
				for side = 1, 2 do
					local e = side == 1 and tr.a or tr.b
					if e and e.c and e.wx and e.wy and e.map and e.x and e.y then
						local loc = T and T.PlaceName and T.PlaceName(e)
						addPlace({
							kind = "landmark", id = "dock:" .. tostring(tr.id) .. ":" .. side,
							name = loc or e.name,
							kindLabel = L["Landmark"], icon = "icon-boat",
							aliases = { e.name },
							map = e.map, x = e.x, y = e.y, f = e.f, z = e.z, c = e.c, wx = e.wx, wy = e.wy,
						})
					end
				end
			end
		end
		-- Portals / landmarks
		for _, po in ipairs(d.portals or {}) do
			if factionMaskOk(po.faction, mask) and (not po.race or po.race == info.race) then
				for side = 1, 2 do
					local e = side == 1 and po.a or po.b
					if e and e.c and e.wx and e.wy and e.map and e.x and e.y then
						local loc = T and T.PlaceName and T.PlaceName(e)
						addPlace({
							kind = "landmark", id = "portal:" .. tostring(po.id) .. ":" .. side,
							name = loc or e.name,
							kindLabel = L["Landmark"], icon = ICONS.landmark,
							aliases = { e.name },
							map = e.map, x = e.x, y = e.y, f = e.f, z = e.z, c = e.c, wx = e.wx, wy = e.wy,
						})
					end
				end
			end
		end
	end

	-- Zones & capitals (using ZoneMiddle when not already represented by a town/hub of the same name)
	if C and C.GetMapName and Nav.ZoneMiddle then
		local zoneMaps = {}
		if X and X.IsLoaded and X.IsLoaded() and X.Each then
			X.Each("zone", function(id, name) zoneMaps[id] = name end)
		end
		for _, node in ipairs(d and d.taxi or {}) do
			if node.map and not zoneMaps[node.map] then zoneMaps[node.map] = zoneName(node.map) or "" end
		end
		for map, eng in pairs(zoneMaps) do
			local loc = zoneName(map) or eng
			if loc and loc ~= "" then
				local c, wx, wy = Nav.ZoneMiddle(map)
				if c and wx and wy and C.WorldToMap then
					local x, y = C.WorldToMap(c, wx, wy, map)
					if x and y then
						addPlace({
							kind = "zone", id = map,
							name = loc,
							kindLabel = L["Zone"], icon = ICONS.zone,
							aliases = { eng },
							map = map, x = x, y = y, c = c, wx = wx, wy = wy,
						})
					end
				end
			end
		end
	end

	travelPlaceCache = places
	return places
end

local function searchPlacesAndDungeons(q, body, words)
	local out = {}
	local C = ns.Compat
	for _, p in ipairs(buildTravelPlaces()) do
		local best
		for _, h in ipairs(p.hay) do
			local t = matchTier(h, q, body, words)
			if t and (not best or t > best) then best = t end
		end
		if best then
			local zn = zoneName(p.map)
			local sub = (zn and zn ~= p.name) and (zn .. DOT .. p.kindLabel) or p.kindLabel
			out[#out + 1] = {
				kind = p.kind, id = p.id, name = p.name, label = p.name,
				subtitle = sub, kindLabel = p.kindLabel, icon = p.icon,
				map = p.map, x = p.x, y = p.y, f = p.f, z = p.z, c = p.c, wx = p.wx, wy = p.wy,
				matchTier = best,
			}
		end
	end

	-- Dungeons & raids (landmarks with entrances in Codex)
	local X = ns.Codex
	if X and X.IsLoaded and X.IsLoaded() and X.Each and X.Instance and C and C.MapToWorld then
		X.Each("instance", function(key, engName)
			local rec = X.Instance(key)
			local e = rec and rec.entrance
			if e and e.map and e.x and e.y then
				local name = rec.name or engName
				local t = matchTier(fold(name), q, body, words)
				if not t and engName and engName ~= name then t = matchTier(fold(engName), q, body, words) end
				if t then
					local c, wx, wy = C.MapToWorld(e.map, e.x, e.y, e.f)
					if c then
						local kindLabel = rec.kind == "raid" and L["Raid"] or L["Dungeon"]
						local zn = zoneName(e.map)
						out[#out + 1] = {
							kind = "instance", id = key, name = name, label = name,
							subtitle = zn and (zn .. DOT .. kindLabel) or kindLabel,
							kindLabel = kindLabel, icon = ICONS.instance, stop = "dungeon",
							map = e.map, x = e.x, y = e.y, f = e.f, z = e.z, c = c, wx = wx, wy = wy,
							matchTier = t,
						}
					end
				end
			end
		end)
	end
	return out
end

local function searchNpcs(rawText, q, body, words)
	local X, C = ns.Codex, ns.Compat
	if not (X and X.IsLoaded and X.IsLoaded() and X.Npc and C and C.MapToWorld) then return {} end
	local _, code = playerInfo()
	local ids = {}
	local S = ns.Search
	if S and S.Query then
		local res = S.Query(rawText, { kinds = { npc = true, rare = true }, limit = 40, perKind = 40, subtitles = false })
		for _, r in ipairs(res or {}) do
			if type(r.id) == "number" then ids[#ids + 1] = r.id end
		end
	elseif X.Each then
		-- Fallback when Search.lua is not loaded (minimal Nav tests)
		local function scan(kind)
			X.Each(kind, function(id, name)
				local shown = X.Name and X.Name(kind, id) or name
				local t = matchTier(fold(shown), q, body, words)
				if not t and name ~= shown then t = matchTier(fold(name), q, body, words) end
				if t then ids[#ids + 1] = id end
				if #ids >= 40 then return false end
			end)
		end
		scan("npc")
		if #ids < 40 then scan("rare") end
	end

	local out, seen = {}, {}
	for _, id in ipairs(ids) do
		if not seen[id] then
			seen[id] = true
			local npc = X.Npc(id)
			if npc and not npc.instance and npc.spawns and #npc.spawns > 0 then
				-- For faction-tagged NPCs, prefer friendly; skip opposite-faction service NPCs unless no friendly match.
				local isFriendly = friendly(npc.faction, code)
				if isFriendly then
					local name = npc.name or tostring(id)
					local sub = npc.subName
					for _, s in ipairs(npc.spawns) do
						local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
						if c then
							local zn = zoneName(s.map)
							local subtitle
							if zn and sub and sub ~= "" then subtitle = zn .. DOT .. sub
							elseif zn then subtitle = zn
							elseif sub and sub ~= "" then subtitle = sub end
							out[#out + 1] = {
								kind = "npc", id = id, name = name,
								label = (sub and sub ~= "") and format("%s (%s)", name, sub) or name,
								subtitle = subtitle, kindLabel = (sub and sub ~= "") and sub or L["NPC"],
								icon = ICONS.npc,
								map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy,
								matchTier = matchTier(fold(name), q, body, words) or 1,
							}
						end
					end
				end
			end
		end
	end
	return out
end

---------------------------------------------------------------------------
-- Ranking by real travel time
---------------------------------------------------------------------------

local function defaultEstimate(p)
	if Nav.EstimateTravelCoarse then
		local s = Nav.EstimateTravelCoarse(p)
		if s then return s end
	end
	local J = Nav.journey
	if J and J.Estimate then
		local s = J.Estimate(nil, p)
		if s then return s end
	end
	return nil
end

-- Points the player can reach almost instantly (bound inn, class teleport landings)
-- so candidates near them are always included in the travel-planner budget even
-- when they lie on another continent.
local function fastAnchors()
	local anchors = {}
	local inn = Nav.BoundInn and Nav.BoundInn()
	if inn and inn.c and inn.wx and inn.wy then anchors[#anchors + 1] = inn end
	local X = ns.Transit
	local landings = X and X.Landings and X.Landings()
	for i = 1, landings and #landings or 0 do
		local p = landings[i]
		if p and p.c and p.wx and p.wy then anchors[#anchors + 1] = p end
	end
	return anchors
end

local function nearAnyAnchor(p, anchors)
	local r2 = BOUND_NEAR * BOUND_NEAR
	for i = 1, #anchors do
		local a = anchors[i]
		if a.c == p.c and (p.wx - a.wx) ^ 2 + (p.wy - a.wy) ^ 2 <= r2 then return true end
	end
	return false
end

-- Deduplicate spawns and rank candidates by real travel time.
local function rankCandidates(raw, here, estimate, limit)
	if #raw == 0 then return {} end

	-- 1. Deduplicate spawns: per entity id for NPCs/places, or by spatial spot
	-- for multi-spawn objects like mailboxes (city map preferred over zone map
	-- when two spawns are within SAME_PLACE yards).
	local kept, byKey, tier, dist = {}, {}, {}, {}
	local same2 = SAME_PLACE * SAME_PLACE

	for _, p in ipairs(raw) do
		local t, d = 1, 0
		if here and here.wx and here.wy and p.c and p.wx and p.wy then
			d = (p.wx - here.wx) ^ 2 + (p.wy - here.wy) ^ 2
			if p.c == here.c then t = 0 end
		end
		if p.bySpot then
			local dup = false
			for i = 1, #kept do
				local h = kept[i]
				if h.bySpot and h.c == p.c and (p.wx - h.wx) ^ 2 + (p.wy - h.wy) ^ 2 <= same2 then
					dup = true
					break
				end
			end
			if not dup then
				kept[#kept + 1] = p
				tier[p], dist[p] = t, d
			end
		else
			local key = tostring(p.kind) .. ":" .. tostring(p.id)
			local held = byKey[key]
			local copy = held and held.map ~= p.map and held.c == p.c
				and (p.wx - held.wx) ^ 2 + (p.wy - held.wy) ^ 2 <= same2
			if not copy and (not held or t < tier[held] or (t == tier[held] and d < dist[held])) then
				if held then tier[held], dist[held] = nil, nil end
				byKey[key] = p
				tier[p], dist[p] = t, d
			end
		end
	end
	for _, p in pairs(byKey) do kept[#kept + 1] = p end
	if #kept == 0 then return {} end

	-- 2. Pre-select up to ESTIMATE_CAP candidates for full travel planning:
	-- same-continent nearest first, always including candidates near the bound
	-- inn or class teleport landings, plus nearest cross-continent candidates.
	local anchors = fastAnchors()
	local isFast = {}
	for _, p in ipairs(kept) do
		if nearAnyAnchor(p, anchors) then isFast[p] = true end
	end

	table.sort(kept, function(a, b)
		local fa, fb = isFast[a] and 0 or 1, isFast[b] and 0 or 1
		if tier[a] ~= tier[b] then
			if fa ~= fb then return fa < fb end
			return tier[a] < tier[b]
		end
		if dist[a] ~= dist[b] then return dist[a] < dist[b] end
		return (a.name or "") < (b.name or "")
	end)

	local cap = min(#kept, ESTIMATE_CAP)
	local scored = {}
	for i = 1, cap do
		local p = kept[i]
		local s = estimate(p)
		if not s and here and tier[p] == 0 and dist[p] then
			s = sqrt(dist[p]) / RUN_SPEED
		end
		p.seconds = s
		scored[#scored + 1] = p
	end

	-- 3. Sort by real travel time ascending; unreachable last.
	table.sort(scored, function(a, b)
		local sa, sb = a.seconds or huge, b.seconds or huge
		if sa ~= sb then return sa < sb end
		local ta, tb = a.matchTier or 0, b.matchTier or 0
		if ta ~= tb then return ta > tb end
		return (a.name or "") < (b.name or "")
	end)

	local out = {}
	local n = min(#scored, limit or MAX_RESULTS)
	local bound = Nav.BoundInn and Nav.BoundInn()
	for i = 1, n do
		local p = scored[i]
		if bound and p.seconds and Nav.EstimateTravel then
			local walkFast = here and here.wx and here.wy and p.c == here.c
				and dist[p] and dist[p] <= ((p.seconds + 15) * RUN_SPEED) ^ 2
			if not walkFast then
				local noHearth = Nav.EstimateTravel(nil, p, false, true)
				if not noHearth or p.seconds + 5 < noHearth then
					p.via = "hearth"
				end
			end
		end
		out[i] = p
	end
	return out
end

---------------------------------------------------------------------------
-- Public API
---------------------------------------------------------------------------

function GoTo.FormatTime(seconds)
	if type(seconds) ~= "number" then return nil end
	local Q = ns.QoL
	if Q and Q.Duration then return Q.Duration(seconds) end
	seconds = floor(seconds + 0.5)
	if seconds >= 3600 then return format(L["%dh %02dm"], floor(seconds / 3600), floor(seconds / 60) % 60) end
	if seconds >= 60 then return format(L["%dm"], floor(seconds / 60)) end
	return format(L["%ds"], seconds)
end

-- Search places, services and NPCs matching `text`, ranked by real travel time.
-- opts: { limit, estimate, here }
function GoTo.Search(text, opts)
	opts = opts or {}
	if type(text) ~= "string" then return {}, nil end
	local q = fold(text)
	if q == "" or q == " " then return {}, nil end
	local body = sub(q, 2)
	local words = splitWords(body)

	local here = opts.here
	if not here then
		local C = ns.Compat
		if C and C.GetPlayerWorldPosition then
			local pc, px, py = C.GetPlayerWorldPosition()
			if pc and px and py then here = { c = pc, wx = px, wy = py } end
		end
	end
	local estimate = opts.estimate or defaultEstimate

	local candidates = {}
	local reason

	-- Pipeline A: Service search (with optional location/name filter, e.g. "Ironforge auction house")
	local def, rem, exactService = matchService(body)
	local serviceMatched = false
	if def then
		local list, why = serviceCandidates(def)
		if why then reason = why end
		local remWords = rem ~= "" and splitWords(rem) or nil
		local matched = {}
		for _, p in ipairs(list) do
			local zn = zoneName(p.map)
			local engZn = ns.Codex and ns.Codex.EnglishName and p.map and ns.Codex.EnglishName("zone", p.map)
			local hay = fold((p.name or "") .. " " .. (p.sub or "") .. " " .. (p.town or "") .. " " .. (zn or "") .. " " .. (engZn or ""))
			if p.aliases then
				for _, a in ipairs(p.aliases) do
					if type(a) == "string" then hay = hay .. fold(a) end
				end
			end
			if allWordsMatch(hay, remWords) then
				local displayName = p.name or def.label
				if def.key == "mailbox" and p.town then
					displayName = format("%s (%s)", def.label, p.town)
				elseif def.key == "innkeeper" and p.town and p.town ~= p.name then
					displayName = format("%s (%s)", p.name, p.town)
				end
				local label = (def.titled and p.sub and p.sub ~= "") and format("%s (%s)", p.name, p.sub) or displayName
				local subtitle
				if zn and def.label then
					subtitle = (p.town and p.town ~= zn and p.town ~= p.name) and (p.town .. ", " .. zn .. DOT .. def.label) or (zn .. DOT .. def.label)
				else
					subtitle = zn or def.label
				end
				matched[#matched + 1] = {
					kind = p.kind, id = p.id, name = displayName, label = label,
					subtitle = subtitle, kindLabel = def.label, icon = def.icon, stop = def.stop,
					map = p.map, x = p.x, y = p.y, f = p.f, z = p.z, c = p.c, wx = p.wx, wy = p.wy,
					bySpot = p.bySpot, matchTier = exactService and 4 or 3,
				}
			end
		end
		if #matched > 0 then
			serviceMatched = true
			for _, m in ipairs(matched) do candidates[#candidates + 1] = m end
		end
	end

	-- Pipeline B: Towns, landmarks, zones, dungeons and NPCs by name.
	-- Skipped only when the query was a pure service keyword with matches
	-- (e.g. "inn", "mailbox", "weapon trainer") so unrelated NPCs whose names
	-- happen to contain the word don't clutter the service list.
	if not (serviceMatched and rem == "") then
		local ok, why = codexReady()
		if not ok and not reason then reason = why end
		for _, p in ipairs(searchPlacesAndDungeons(q, body, words)) do
			candidates[#candidates + 1] = p
		end
		if ok then
			for _, p in ipairs(searchNpcs(text, q, body, words)) do
				candidates[#candidates + 1] = p
			end
		end
	end

	return rankCandidates(candidates, here, estimate, opts.limit or MAX_RESULTS), reason
end

-- Point the arrow at a GoTo result as a trip, like any other point.
function GoTo.Go(r)
	if type(r) ~= "table" or not (r.map and r.x and r.y) then return false end
	local name = r.label or r.name or L["Waypoint"]
	local target = Nav.SetTarget(r.map, r.x, r.y, name, r.f, r.stop, r.z)
	if not target then return false end
	Nav.StartTrip(target, name, r.kindLabel, r.kind == "instance" and "instance" or nil)
	local zn = zoneName(r.map) or "?"
	local time = GoTo.FormatTime(r.seconds)
	if time then
		ns.Print(format(L["Go to: %s, %s, about %s away."], name, zn, time))
	else
		ns.Print(format(L["Go to: %s, %s."], name, zn))
	end
	if Nav.SayGuideHidden then Nav.SayGuideHidden() end
	return true
end

ns.RegisterCommand("goto", function(rest)
	local text = (rest or ""):match("^%s*(.-)%s*$")
	ns.Fire("SHOW_GOTO", text ~= "" and text or nil)
end, L["Search a place, service or NPC ranked by travel time and point the arrow there"], true)
