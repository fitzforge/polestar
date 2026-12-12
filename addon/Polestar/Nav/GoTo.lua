-- Go to: search places, services, towns, landmarks and NPCs ranked by real
-- travel time using Polestar's travel planner (walk, flights, boats, portals,
-- teleports and Hearthstone), in every interface language (#5073).

local _, ns = ...
local Nav, L = ns.Nav, ns.L
local type, ipairs, pairs, tostring = type, ipairs, pairs, tostring
local sqrt, floor, min, huge = math.sqrt, math.floor, math.min, math.huge
local format, lower, find, sub, gsub, byte = string.format, string.lower, string.find, string.sub, string.gsub, string.byte

local GoTo = {}
Nav.goTo, ns.GoTo = GoTo, GoTo

local MAX_RESULTS, ESTIMATE_CAP, SAME_PLACE, TOWN_NEAR, BOUND_NEAR, RUN_SPEED = 16, 18, 50, 180, 250, 7
local FACTION = { Alliance = "A", Horde = "H" }
local FMASK = { Alliance = 1, Horde = 2 }
local DOT = " \194\183 "

local serviceCache, roleCache, travelPlaceCache = nil, {}, nil

function GoTo.ClearCache() serviceCache, roleCache, travelPlaceCache = nil, {}, nil end
function GoTo.DropResultsCache() roleCache = {} end
ns.On("NAMES_LOADED", GoTo.ClearCache)
ns.On("NAME_LEARNED", function(k) if k == "npc" then GoTo.ClearCache() end end)

local function fold(s)
	if type(s) ~= "string" or s == "" then return "" end
	local S = ns.Search
	if S and S.Fold then return S.Fold(s) end
	s = gsub(gsub(gsub(gsub(lower(s), "\226\128\153", ""), "'", ""), "[%p%c]", " "), "%s+", " ")
	if byte(s, 1) ~= 32 then s = " " .. s end
	if byte(s, -1) == 32 then s = sub(s, 1, -2) end
	return s
end

local function wordsOf(body)
	local t = {}
	for w in body:gmatch("%S+") do t[#t + 1] = w end
	return t
end

local function matchTier(h, q, body, words)
	if not h or h == "" then return nil end
	if h == q then return 4 end
	local pos = find(h, body, 2, true)
	if pos == 2 then return 3 end
	if pos then return find(h, q, 1, true) and 2 or 1 end
	if words and #words > 1 then
		for i = 1, #words do if not find(h, words[i], 2, true) then return nil end end
		return 0
	end
end

local function friendly(f, code) return f == nil or f == "AH" or (code ~= nil and f:find(code, 1, true) ~= nil) end
local function maskOk(m, pm) return not m or m == 3 or not pm or m == pm end
local function zoneName(map) local C = ns.Compat; return map and C and C.GetMapName and C.GetMapName(map) or nil end

local function codexReady()
	local X = ns.Codex
	if not (X and X.IsLoaded and X.WithRole and X.Npc) then return false, "missing" end
	if not X.IsLoaded() then
		if InCombatLockdown and InCombatLockdown() then return false, "combat" end
		local ok, why = false, "missing"
		if X.Load then ok, why = X.Load() end
		if not ok then return false, why or "error" end
	end
	return #X.WithRole("vendor") > 0 or false, #X.WithRole("vendor") > 0 and nil or "empty"
end

local function buildServices()
	if serviceCache then return serviceCache end
	local Nearby, C = Nav.nearby, ns.Compat
	local info = C and C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local defs = {}
	local function reg(key, label, phrases, role, icon, stop, extra)
		local list, seen = {}, {}
		local function add(t)
			local f = fold(t)
			local b = f ~= "" and sub(f, 2) or ""
			if b ~= "" and not seen[b] then seen[b] = true; list[#list + 1] = b end
		end
		add(label)
		for _, p in ipairs(phrases) do add(p) end
		local d = { key = key, label = label, phrases = list, role = role, icon = icon or "icon-goto", stop = stop }
		if extra then for k, v in pairs(extra) do d[k] = v end end
		defs[#defs + 1] = d
	end

	reg("innkeeper", L["Innkeeper"], { L["Inn"], "innkeeper", "inn", "tavern", "hearth" }, "innkeeper", "icon-sethome", "innkeeper")
	reg("mailbox", L["Mailbox"], { L["Mail"], "mailbox", "mail", "postbox", "post" }, nil, "icon-goto", nil, { object = "mailbox" })
	reg("auction", L["Auction house"], { L["Auctioneer"], "auction house", "auctioneer", "auction", "ah" }, "auctioneer", "icon-vendor")
	reg("flight", L["Flight master"], { L["Flight path"], "flight master", "flightmaster", "flight", "fp", "gryphon master", "wind rider master", "bat handler", "hippogryph master" }, "flightmaster", "icon-fly", "flightmaster")
	reg("bank", L["Bank"], { L["Banker"], "bank", "banker", "vault" }, "banker", "icon-vendor")
	reg("weapon", L["Weapon master"], { L["Weapon trainer"], "weapon master", "weapon trainer", "weapon", "weapons" }, nil, "icon-train", "trainer")
	reg("class", L["Class trainer"], { "class trainer" }, nil, "icon-train", "trainer")
	reg("riding", L["Riding trainer"], { "riding trainer", "riding", "mount trainer" }, nil, "icon-mount", "trainer")
	reg("repair", L["Repair"], { "repair" }, "repair", "icon-repair")
	reg("reagents", L["Reagents"], { "reagents", "reagent" }, "vendor", "icon-buy", nil, { only = "reagentVendors" })
	reg("food", L["Food & drink"], { L["Food"], L["Drink"], "food", "drink", "water" }, "sells:food", "icon-vendor", nil, { without = "trainer", titled = true })
	reg("general", L["General goods"], { "general goods", "general", "supplies" }, "sells:general", "icon-vendor", nil, { without = "trainer", titled = true })
	reg("arrows", L["Arrows"], { "arrows", "arrow", "ammo" }, "sells:arrows", "icon-vendor", nil, { without = "trainer", titled = true })
	reg("bullets", L["Bullets"], { "bullets", "bullet" }, "sells:bullets", "icon-vendor", nil, { without = "trainer", titled = true })
	reg("ranged", L["Bows & guns"], { "bows and guns", "bows & guns", "ranged vendor" }, "sells:ranged", "icon-vendor", nil, { without = "trainer", titled = true })
	reg("vendor", L["Vendor"], { L["Merchant"], "vendor", "merchant", "shop", "sell" }, "vendor", "icon-vendor", nil, { without = "trainer", skip = "MOUNT_VENDORS", titled = true })
	reg("stable", L["Stable master"], { "stable master", "stablemaster", "stable" }, "stablemaster", "icon-interact")
	reg("transmogrifier", L["Transmogrifier"], { "transmogrifier", "transmog" }, "transmogrifier", "icon-interact")

	if info.class then
		local eng = lower(info.class)
		local p = { eng .. " trainer", eng }
		local lm = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[info.class]
		local lf = LOCALIZED_CLASS_NAMES_FEMALE and LOCALIZED_CLASS_NAMES_FEMALE[info.class]
		if lm then p[#p + 1], p[#p + 2] = lm .. " " .. L["Trainer"], format(L["%s trainer"], lm) end
		if lf and lf ~= lm then p[#p + 1], p[#p + 2] = lf .. " " .. L["Trainer"], format(L["%s trainer"], lf) end
		reg("class", L["Class trainer"], p, nil, "icon-train", "trainer")
	end
	if Nearby and Nearby.WEAPONS then
		for _, w in ipairs(Nearby.WEAPONS) do
			reg("weapon", format(L["Weapon master (%s)"], w.label), { format(L["%s trainer"], w.label), w.label .. " " .. L["Trainer"], w.label }, nil, "icon-train", "trainer", { line = w.line })
		end
	end
	local seenLine = {}
	for eng, line in pairs(C and C.SKILL_LINES or {}) do
		if line ~= 762 and not seenLine[line] then
			seenLine[line] = true
			local loc = Nearby and Nearby.ProfessionName and Nearby.ProfessionName(line) or eng
			reg("trainer", format(L["%s trainer"], loc), { format(L["%s trainer"], loc), loc .. " " .. L["Trainer"], loc, eng .. " trainer", eng }, nil, "icon-skill", "trainer", { line = line })
		end
	end
	reg("trainer", L["Profession trainer"], { L["Trainer"], "profession trainer", "trainer", "trainers" }, nil, "icon-skill", "trainer")

	local entries = {}
	for _, d in ipairs(defs) do
		for _, p in ipairs(d.phrases) do entries[#entries + 1] = { phrase = p, padded = " " .. p .. " ", len = #p, def = d } end
	end
	table.sort(entries, function(a, b)
		if a.len ~= b.len then return a.len > b.len end
		return a.phrase < b.phrase
	end)
	serviceCache = entries
	return entries
end

local function matchService(body)
	local entries, padded = buildServices(), " " .. body .. " "
	for i = 1, #entries do
		local e = entries[i]
		local s, f = find(padded, e.padded, 1, true)
		if s then
			local rem = (sub(padded, 1, s - 1) .. " " .. sub(padded, f + 1)):gsub("^%s+", ""):gsub("%s+$", ""):gsub("%s+", " ")
			return e.def, rem, true
		end
	end
	if #body >= 2 then
		local best
		for i = 1, #entries do
			local e = entries[i]
			if find(e.phrase, body, 1, true) == 1 and (not best or e.len < best.len) then best = e end
		end
		if best then return best.def, "", false end
	end
	return nil, body, false
end

local function rolePlaces(role)
	if roleCache[role] then return roleCache[role] end
	local X, C = ns.Codex, ns.Compat
	local info = C and C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local code, mask = FACTION[info.faction], FMASK[info.faction]
	local only, side = role == "flightmaster" and Nav.TaxiNpcClass, role == "flightmaster" and Nav.TaxiNpcSide
	local innByNpc
	if role == "innkeeper" then
		innByNpc = {}
		local d, T = Nav.GetTravelData and Nav.GetTravelData(), Nav.travel
		for _, inn in ipairs(d and d.inns or {}) do
			if inn.npc then
				local loc = T and T.PlaceName and T.PlaceName(inn)
				local names = loc and { loc } or {}
				for _, n in ipairs(inn.names or {}) do if n ~= loc then names[#names + 1] = n end end
				innByNpc[inn.npc] = { display = loc or (inn.names and inn.names[1]), names = names }
			end
		end
	end
	local list = {}
	for _, id in ipairs(X.WithRole(role)) do
		local npc = X.Npc(id)
		local cls, fl = only and only(id), side and side(id)
		if npc and not npc.instance and friendly(npc.faction, code)
			and not (cls and cls ~= info.class) and not (fl and fl ~= 3 and mask and fl ~= mask) then
			local meta = innByNpc and innByNpc[id]
			for _, s in ipairs(npc.spawns or {}) do
				local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
				if c then
					list[#list + 1] = {
						kind = "npc", id = id, name = npc.name, sub = npc.subName,
						town = meta and meta.display or nil, aliases = meta and meta.names or nil,
						map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy,
					}
				end
			end
		end
	end
	roleCache[role] = list
	return list
end

local function serviceCandidates(def)
	local C, X = ns.Compat, ns.Codex
	local info = C and C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local code, mask = FACTION[info.faction], FMASK[info.faction]
	if def.key == "riding" then
		local t = ns.QoL and ns.QoL.Riding and ns.QoL.Riding.TrainerFor and ns.QoL.Riding.TrainerFor(info.race, info.faction)
		if not t then return {}, nil end
		local c, wx, wy = C.MapToWorld(t.map, t.x, t.y, t.f)
		if not c then return {}, nil end
		local name = (ns.Names and ns.Names.Npc and ns.Names.Npc(t.npc)) or t.npcName
		return { { kind = "npc", id = t.npc, name = name, sub = L["Riding trainer"], map = t.map, x = t.x, y = t.y, f = t.f, c = c, wx = wx, wy = wy } }, nil
	end
	local ok, why = codexReady()
	if not ok then
		local d, T, list = Nav.GetTravelData and Nav.GetTravelData(), Nav.travel, {}
		if d and def.key == "innkeeper" then
			for _, inn in ipairs(d.inns or {}) do
				if inn.c and inn.wx and inn.wy then
					local name = (T and T.PlaceName and T.PlaceName(inn)) or (inn.names and inn.names[1]) or L["Inn"]
					list[#list + 1] = { kind = "inn", id = inn.npc or name, name = name, town = name, aliases = inn.names, map = inn.map, x = inn.x, y = inn.y, f = inn.f, c = inn.c, wx = inn.wx, wy = inn.wy }
				end
			end
		elseif d and def.key == "flight" then
			for _, n in ipairs(d.taxi or {}) do
				if maskOk(n.faction, mask) and (not n.class or n.class == info.class) then
					local name = (T and T.TaxiName and T.TaxiName(n, true)) or n.short or n.name
					list[#list + 1] = { kind = "flight", id = n.id, name = name, town = name, aliases = { n.name, n.short }, map = n.map, x = n.x, y = n.y, f = n.f, z = n.z, c = n.c, wx = n.wx, wy = n.wy }
				end
			end
		end
		return list, why
	end
	if def.key == "weapon" then
		local key = "weapon:" .. tostring(def.line or "any")
		if roleCache[key] then return roleCache[key], nil end
		local list, seen = {}, {}
		local function add(id)
			if seen[id] then return end
			seen[id] = true
			local npc = X.Npc(id)
			if npc and not npc.instance and friendly(npc.faction, code) then
				for _, s in ipairs(npc.spawns or {}) do
					local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
					if c then list[#list + 1] = { kind = "npc", id = id, name = npc.name, sub = npc.subName or L["Weapon master"], map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy } end
				end
			end
		end
		for id, m in pairs(Nav.nearby and Nav.nearby.WEAPON_MASTERS or {}) do
			local fit = not code or m[1] == code
			if fit and def.line then
				fit = false
				for i = 2, #m do if m[i] == def.line then fit = true; break end end
			end
			if fit then add(id) end
		end
		if not def.line then for _, id in ipairs(X.WithRole("weapon")) do add(id) end end
		roleCache[key] = list
		return list, nil
	end
	if def.key == "class" then return info.class and rolePlaces("class:" .. info.class) or {}, nil end
	if def.key == "trainer" then
		if def.line then return rolePlaces("trainer:" .. def.line), nil end
		local all, seen = {}, {}
		for _, line in pairs(C.SKILL_LINES or {}) do
			if line ~= 762 and not seen[line] then
				seen[line] = true
				for _, p in ipairs(rolePlaces("trainer:" .. line)) do all[#all + 1] = p end
			end
		end
		return all, nil
	end
	if def.object then
		local key = "object:" .. def.object
		if roleCache[key] then return roleCache[key], nil end
		local d, T, list = Nav.GetTravelData and Nav.GetTravelData(), Nav.travel, {}
		local function nearTown(c, wx, wy)
			if not d then return nil end
			local best, name = TOWN_NEAR * TOWN_NEAR, nil
			for _, inn in ipairs(d.inns or {}) do
				if inn.c == c and inn.wx then
					local dd = (inn.wx - wx) ^ 2 + (inn.wy - wy) ^ 2
					if dd < best then best, name = dd, (T and T.PlaceName and T.PlaceName(inn)) or (inn.names and inn.names[1]) end
				end
			end
			return name
		end
		if X.Each and X.Object then
			X.Each("object", function(id)
				local o = X.Object(id)
				if o and o[def.object] and o.faction and o.faction ~= "" and friendly(o.faction, code) then
					for _, s in ipairs(o.spawns or {}) do
						local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
						if c then list[#list + 1] = { kind = "object", id = id, name = def.label, town = nearTown(c, wx, wy), map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy, bySpot = true } end
					end
				end
			end)
		end
		roleCache[key] = list
		return list, nil
	end
	local list = rolePlaces(def.role)
	if def.without or def.skip then
		local skip, out = {}, {}
		if def.without then
			for _, id in ipairs(X.WithRole(def.without)) do skip[id] = true end
		end
		local extra = def.skip and Nav.nearby and Nav.nearby[def.skip]
		if extra then
			for id in pairs(extra) do skip[id] = true end
		end
		for _, p in ipairs(list) do if not skip[p.id] then out[#out + 1] = p end end
		list = out
	end
	if def.only then
		local keep, out = ns.QoL and ns.QoL.data and ns.QoL.data[def.only] or {}, {}
		for _, p in ipairs(list) do if keep[p.id] then out[#out + 1] = p end end
		list = out
	end
	return list, nil
end

local function buildTravelPlaces()
	if travelPlaceCache then return travelPlaceCache end
	local d, T, C, X = Nav.GetTravelData and Nav.GetTravelData(), Nav.travel, ns.Compat, ns.Codex
	local info = C and C.GetPlayerInfo and C.GetPlayerInfo() or {}
	local code, mask = FACTION[info.faction], FMASK[info.faction]
	local codexOn = X and X.IsLoaded and X.IsLoaded() and X.Npc
	local places, seen = {}, {}
	local function add(p)
		local f = fold(p.name)
		local key = f ~= "" and sub(f, 2) or ""
		if key == "" or seen[key] then return end
		seen[key] = true
		local hay = { f }
		for _, a in ipairs(p.aliases or {}) do if type(a) == "string" and a ~= "" then hay[#hay + 1] = fold(a) end end
		local zn = zoneName(p.map)
		if zn then hay[#hay + 1] = fold(zn) end
		p.hay = hay
		places[#places + 1] = p
	end
	if d then
		for _, n in ipairs(d.taxi or {}) do
			if maskOk(n.faction, mask) and (not n.class or n.class == info.class) then
				add({ kind = "town", id = "taxi:" .. tostring(n.id), name = (T and T.TaxiName and T.TaxiName(n, true)) or n.short or n.name, kindLabel = L["Town"], icon = "icon-explore", aliases = { T and T.TaxiName and T.TaxiName(n, false), n.short, n.name }, map = n.map, x = n.x, y = n.y, f = n.f, z = n.z, c = n.c, wx = n.wx, wy = n.wy })
			end
		end
		for _, inn in ipairs(d.inns or {}) do
			local ok = inn.c and inn.wx and inn.wy
			if ok and codexOn and inn.npc then
				local npc = X.Npc(inn.npc)
				if npc and npc.faction and not friendly(npc.faction, code) then ok = false end
			end
			if ok then
				local name = (T and T.PlaceName and T.PlaceName(inn)) or (inn.names and inn.names[1])
				if name then add({ kind = "town", id = "inn:" .. tostring(inn.npc or name), name = name, kindLabel = L["Town"], icon = "icon-explore", aliases = inn.names, map = inn.map, x = inn.x, y = inn.y, f = inn.f, c = inn.c, wx = inn.wx, wy = inn.wy }) end
			end
		end
		for pass = 1, 2 do
			for _, tr in ipairs(pass == 1 and d.transports or d.portals or {}) do
				if maskOk(tr.faction, mask) and (not tr.race or tr.race == info.race) then
					for side = 1, 2 do
						local e = side == 1 and tr.a or tr.b
						if e and e.c and e.wx and e.wy and e.map and e.x and e.y then
							add({ kind = "landmark", id = (pass == 1 and "dock:" or "portal:") .. tostring(tr.id) .. ":" .. side, name = (T and T.PlaceName and T.PlaceName(e)) or e.name, kindLabel = L["Landmark"], icon = pass == 1 and "icon-boat" or "icon-explore", aliases = { e.name }, map = e.map, x = e.x, y = e.y, f = e.f, z = e.z, c = e.c, wx = e.wx, wy = e.wy })
						end
					end
				end
			end
		end
	end
	if C and C.GetMapName and Nav.ZoneMiddle and C.WorldToMap then
		local maps = {}
		if X and X.IsLoaded and X.IsLoaded() and X.Each then X.Each("zone", function(id, name) maps[id] = name end) end
		for map, eng in pairs(maps) do
			local c, wx, wy = Nav.ZoneMiddle(map)
			if c then
				local x, y = C.WorldToMap(c, wx, wy, map)
				if x and y then add({ kind = "zone", id = map, name = zoneName(map) or eng, kindLabel = L["Zone"], icon = "icon-explore", aliases = { eng }, map = map, x = x, y = y, c = c, wx = wx, wy = wy }) end
			end
		end
	end
	travelPlaceCache = places
	return places
end

local function rankCandidates(raw, here, estimate, limit)
	if #raw == 0 then return {} end
	local kept, byKey, tier, dist, same2 = {}, {}, {}, {}, SAME_PLACE * SAME_PLACE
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
				if h.bySpot and h.c == p.c and (p.wx - h.wx) ^ 2 + (p.wy - h.wy) ^ 2 <= same2 then dup = true; break end
			end
			if not dup then kept[#kept + 1], tier[p], dist[p] = p, t, d end
		else
			local key = tostring(p.kind) .. ":" .. tostring(p.id)
			local held = byKey[key]
			local copy = held and held.map ~= p.map and held.c == p.c and (p.wx - held.wx) ^ 2 + (p.wy - held.wy) ^ 2 <= same2
			if not copy and (not held or t < tier[held] or (t == tier[held] and d < dist[held])) then
				if held then tier[held], dist[held] = nil, nil end
				byKey[key], tier[p], dist[p] = p, t, d
			end
		end
	end
	for _, p in pairs(byKey) do kept[#kept + 1] = p end
	if #kept == 0 then return {} end

	local anchors, isFast = {}, {}
	local bound = Nav.BoundInn and Nav.BoundInn()
	if bound and bound.c and bound.wx and bound.wy then anchors[1] = bound end
	for _, l in ipairs(ns.Transit and ns.Transit.Landings and ns.Transit.Landings() or {}) do
		if l and l.c and l.wx and l.wy then anchors[#anchors + 1] = l end
	end
	local r2 = BOUND_NEAR * BOUND_NEAR
	for _, p in ipairs(kept) do
		for i = 1, #anchors do
			local a = anchors[i]
			if a.c == p.c and (p.wx - a.wx) ^ 2 + (p.wy - a.wy) ^ 2 <= r2 then isFast[p] = true; break end
		end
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

	local scored = {}
	for i = 1, min(#kept, ESTIMATE_CAP) do
		local p = kept[i]
		local s = estimate(p)
		if not s and here and tier[p] == 0 and dist[p] then s = sqrt(dist[p]) / RUN_SPEED end
		p.seconds = s
		scored[i] = p
	end
	table.sort(scored, function(a, b)
		local sa, sb = a.seconds or huge, b.seconds or huge
		if sa ~= sb then return sa < sb end
		if (a.matchTier or 0) ~= (b.matchTier or 0) then return (a.matchTier or 0) > (b.matchTier or 0) end
		return (a.name or "") < (b.name or "")
	end)

	local out = {}
	for i = 1, min(#scored, limit or MAX_RESULTS) do
		local p = scored[i]
		if bound and p.seconds and Nav.EstimateTravel then
			local walkFast = here and here.wx and here.wy and p.c == here.c and dist[p] and dist[p] <= ((p.seconds + 15) * RUN_SPEED) ^ 2
			if not walkFast then
				local noHearth = Nav.EstimateTravel(nil, p, false, true)
				if not noHearth or p.seconds + 5 < noHearth then p.via = "hearth" end
			end
		end
		out[i] = p
	end
	return out
end

function GoTo.FormatTime(seconds)
	if type(seconds) ~= "number" then return nil end
	local Q = ns.QoL
	if Q and Q.Duration then return Q.Duration(seconds) end
	seconds = floor(seconds + 0.5)
	if seconds >= 3600 then return format(L["%dh %02dm"], floor(seconds / 3600), floor(seconds / 60) % 60) end
	if seconds >= 60 then return format(L["%dm"], floor(seconds / 60)) end
	return format(L["%ds"], seconds)
end

function GoTo.Search(text, opts)
	opts = opts or {}
	if type(text) ~= "string" then return {}, nil end
	local q = fold(text)
	if q == "" or q == " " then return {}, nil end
	local body = sub(q, 2)
	local words, C, X = wordsOf(body), ns.Compat, ns.Codex
	local here = opts.here
	if not here and C and C.GetPlayerWorldPosition then
		local pc, px, py = C.GetPlayerWorldPosition()
		if pc and px and py then here = { c = pc, wx = px, wy = py } end
	end
	local estimate = opts.estimate or function(p)
		return (Nav.EstimateTravelCoarse and Nav.EstimateTravelCoarse(p)) or (Nav.journey and Nav.journey.Estimate and Nav.journey.Estimate(nil, p))
	end

	local candidates, reason = {}, nil
	local def, rem, exactService = matchService(body)
	local serviceMatched = false
	if def then
		local list, why = serviceCandidates(def)
		if why then reason = why end
		local remWords = rem ~= "" and wordsOf(rem) or nil
		for _, p in ipairs(list) do
			local zn = zoneName(p.map)
			local engZn = X and X.EnglishName and p.map and X.EnglishName("zone", p.map)
			local hay = fold((p.name or "") .. " " .. (p.sub or "") .. " " .. (p.town or "") .. " " .. (zn or "") .. " " .. (engZn or ""))
			for _, a in ipairs(p.aliases or {}) do if type(a) == "string" then hay = hay .. fold(a) end end
			local ok = true
			for i = 1, remWords and #remWords or 0 do if not find(hay, remWords[i], 1, true) then ok = false; break end end
			if ok then
				serviceMatched = true
				local name = p.name or def.label
				if def.key == "mailbox" and p.town then name = format("%s (%s)", def.label, p.town)
				elseif def.key == "innkeeper" and p.town and p.town ~= p.name then name = format("%s (%s)", p.name, p.town) end
				local label = (def.titled and p.sub and p.sub ~= "") and format("%s (%s)", p.name, p.sub) or name
				local sub = zn and ((p.town and p.town ~= zn and p.town ~= p.name) and (p.town .. ", " .. zn .. DOT .. def.label) or (zn .. DOT .. def.label)) or def.label
				candidates[#candidates + 1] = { kind = p.kind, id = p.id, name = name, label = label, subtitle = sub, kindLabel = def.label, icon = def.icon, stop = def.stop, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z, c = p.c, wx = p.wx, wy = p.wy, bySpot = p.bySpot, matchTier = exactService and 4 or 3 }
			end
		end
	end

	if not (serviceMatched and rem == "") then
		local ok, why = codexReady()
		if not ok and not reason then reason = why end
		for _, p in ipairs(buildTravelPlaces()) do
			local best
			for _, h in ipairs(p.hay) do
				local t = matchTier(h, q, body, words)
				if t and (not best or t > best) then best = t end
			end
			if best then
				local zn = zoneName(p.map)
				candidates[#candidates + 1] = { kind = p.kind, id = p.id, name = p.name, label = p.name, subtitle = (zn and zn ~= p.name) and (zn .. DOT .. p.kindLabel) or p.kindLabel, kindLabel = p.kindLabel, icon = p.icon, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z, c = p.c, wx = p.wx, wy = p.wy, matchTier = best }
			end
		end
		if ok and C and C.MapToWorld then
			if X.Each and X.Instance then
				X.Each("instance", function(key, eng)
					local rec = X.Instance(key)
					local e = rec and rec.entrance
					if e and e.map and e.x and e.y then
						local name = rec.name or eng
						local t = matchTier(fold(name), q, body, words) or (eng ~= name and matchTier(fold(eng), q, body, words))
						if t then
							local c, wx, wy = C.MapToWorld(e.map, e.x, e.y, e.f)
							if c then
								local kl = rec.kind == "raid" and L["Raid"] or L["Dungeon"]
								local zn = zoneName(e.map)
								candidates[#candidates + 1] = { kind = "instance", id = key, name = name, label = name, subtitle = zn and (zn .. DOT .. kl) or kl, kindLabel = kl, icon = "icon-dungeon", stop = "dungeon", map = e.map, x = e.x, y = e.y, f = e.f, z = e.z, c = c, wx = wx, wy = wy, matchTier = t }
							end
						end
					end
				end)
			end
			local ids, seen = {}, {}
			local S = ns.Search
			if S and S.Query then
				for _, r in ipairs(S.Query(text, { kinds = { npc = true, rare = true }, limit = 40, perKind = 40, subtitles = false }) or {}) do
					if type(r.id) == "number" then ids[#ids + 1] = r.id end
				end
			elseif X.Each then
				for _, k in ipairs({ "npc", "rare" }) do
					X.Each(k, function(id, name)
						local shown = X.Name and X.Name(k, id) or name
						if matchTier(fold(shown), q, body, words) or (name ~= shown and matchTier(fold(name), q, body, words)) then ids[#ids + 1] = id end
						if #ids >= 40 then return false end
					end)
				end
			end
			local info = C.GetPlayerInfo and C.GetPlayerInfo() or {}
			local code = FACTION[info.faction]
			for _, id in ipairs(ids) do
				if not seen[id] then
					seen[id] = true
					local npc = X.Npc(id)
					if npc and not npc.instance and npc.spawns and #npc.spawns > 0 and friendly(npc.faction, code) then
						local name, sub = npc.name or tostring(id), npc.subName
						for _, s in ipairs(npc.spawns) do
							local c, wx, wy = C.MapToWorld(s.map, s.x, s.y, s.f)
							if c then
								local zn = zoneName(s.map)
								local subtitle = (zn and sub and sub ~= "") and (zn .. DOT .. sub) or zn or (sub ~= "" and sub or nil)
								candidates[#candidates + 1] = { kind = "npc", id = id, name = name, label = (sub and sub ~= "") and format("%s (%s)", name, sub) or name, subtitle = subtitle, kindLabel = (sub and sub ~= "") and sub or L["NPC"], icon = "icon-talk", map = s.map, x = s.x, y = s.y, f = s.f, z = s.z, c = c, wx = wx, wy = wy, matchTier = matchTier(fold(name), q, body, words) or 1 }
							end
						end
					end
				end
			end
		end
	end
	return rankCandidates(candidates, here, estimate, opts.limit or MAX_RESULTS), reason
end

function GoTo.Go(r)
	if type(r) ~= "table" or not (r.map and r.x and r.y) then return false end
	local name = r.label or r.name or L["Waypoint"]
	local target = Nav.SetTarget(r.map, r.x, r.y, name, r.f, r.stop, r.z)
	if not target then return false end
	Nav.StartTrip(target, name, r.kindLabel, r.kind == "instance" and "instance" or nil)
	local zn, time = zoneName(r.map) or "?", GoTo.FormatTime(r.seconds)
	ns.Print(time and format(L["Go to: %s, %s, about %s away."], name, zn, time) or format(L["Go to: %s, %s."], name, zn))
	if Nav.SayGuideHidden then Nav.SayGuideHidden() end
	return true
end

ns.RegisterCommand("goto", function(rest)
	local text = (rest or ""):match("^%s*(.-)%s*$")
	ns.Fire("SHOW_GOTO", text ~= "" and text or nil)
end, L["Search a place, service or NPC ranked by travel time and point the arrow there"], true)
