-- Saved places, a Home spot, and multi-stop trips (#5074).
--
-- Places are stored per character (ns.CharState().places / .homePlace) with an
-- account-wide option (PolestarDB.places / .homePlace), shown on the world map
-- and minimap via Polestar.Pins ("nav.places"). A multi-stop trip plays stops
-- one by one through Nav.SetTarget + Nav.StartTrip (so Nav.travel plans each
-- leg automatically), advancing on NAV_ARRIVED until the last stop returns the
-- arrow to the guide.

local ADDON, ns = ...
local Nav = ns.Nav
local L = ns.L

local type, ipairs, pairs, tonumber, tostring = type, ipairs, pairs, tonumber, tostring
local format, lower, floor = string.format, string.lower, math.floor
local tremove, tinsert = table.remove, table.insert

local Places = {}
Nav.places = Places

local LAYER = "nav.places"

local draft = {}   -- ordered stops planned for a multi-stop trip
local active       -- { stops = { ... }, index = 1, target = table }
local starting = false

---------------------------------------------------------------------------
-- Storage (per-character and account-wide SavedVariables)
---------------------------------------------------------------------------

local function charList()
	local s = ns.CharState and ns.CharState()
	if type(s) ~= "table" then return nil end
	if type(s.places) ~= "table" then s.places = {} end
	return s.places, s
end

local function accountList()
	if type(PolestarDB) ~= "table" then return nil end
	if type(PolestarDB.places) ~= "table" then PolestarDB.places = {} end
	return PolestarDB.places, PolestarDB
end

local function storeOf(scope)
	if scope == "account" then return accountList() end
	return charList()
end

local function nextID(scope)
	local prefix = scope == "account" and "a" or "c"
	local used = {}
	for _, list in ipairs({ charList(), accountList() }) do
		if list then
			for _, p in ipairs(list) do used[p.id] = true end
		end
	end
	local n = 1
	while used[prefix .. n] do n = n + 1 end
	return prefix .. n
end

local function trim(s)
	return type(s) == "string" and s:match("^%s*(.-)%s*$") or ""
end

local function round2(v)
	return floor(v * 100 + 0.5) / 100
end

local function findIn(list, id)
	if not (list and id) then return nil end
	for i, p in ipairs(list) do
		if p.id == id then return p, i end
	end
	return nil
end

function Places.Get(id)
	if not id then return nil end
	local cl = charList()
	local p, i = findIn(cl, id)
	if p then return p, "char", i end
	local al = accountList()
	p, i = findIn(al, id)
	if p then return p, "account", i end
	return nil
end

function Places.GetHome()
	local _, cs = charList()
	local hid = cs and cs.homePlace
	if hid then
		local p, scope = Places.Get(hid)
		if p then return p, scope end
	end
	local _, db = accountList()
	hid = db and db.homePlace
	if hid then
		local p, scope = Places.Get(hid)
		if p then return p, scope end
	end
	return nil
end

function Places.SetHome(id)
	local _, cs = charList()
	if not cs then return false end
	if id == nil then
		cs.homePlace = nil
		if type(PolestarDB) == "table" then PolestarDB.homePlace = nil end
		Places.RefreshPins()
		ns.Fire("PLACES_CHANGED")
		return true
	end
	local p, scope = Places.Get(id)
	if not p then return false end
	cs.homePlace = id
	if scope == "account" and type(PolestarDB) == "table" and not PolestarDB.homePlace then
		PolestarDB.homePlace = id
	end
	Places.RefreshPins()
	ns.Fire("PLACES_CHANGED")
	return true
end

function Places.List()
	local out = {}
	local home = Places.GetHome()
	local hid = home and home.id
	local function collect(list, scope)
		if not list then return end
		for _, p in ipairs(list) do
			out[#out + 1] = {
				id = p.id, name = p.name, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z,
				scope = scope, home = p.id == hid,
			}
		end
	end
	collect(charList(), "char")
	collect(accountList(), "account")
	return out
end

function Places.Save(name, opts)
	opts = type(opts) == "table" and opts or {}
	local scope = opts.scope == "account" and "account" or "char"
	local map, x, y = tonumber(opts.map), tonumber(opts.x), tonumber(opts.y)
	if not (map and x and y) then
		local C = ns.Compat
		if C and C.GetPlayerMapPosition then map, x, y = C.GetPlayerMapPosition() end
	end
	if not (map and x and y) then return nil, "position" end
	local list = storeOf(scope)
	if not list then return nil, "storage" end
	local label = trim(name)
	if label == "" then
		local sub = GetSubZoneText and trim(GetSubZoneText()) or ""
		local C = ns.Compat
		local zone = C and C.GetMapName and C.GetMapName(map) or ""
		label = sub ~= "" and sub or (zone ~= "" and zone or L["Saved place"])
	end
	local rec = {
		id = nextID(scope),
		name = label,
		map = map,
		x = round2(x),
		y = round2(y),
		f = opts.f,
		z = type(opts.z) == "number" and opts.z or nil,
	}
	list[#list + 1] = rec
	if opts.home then Places.SetHome(rec.id) end
	Places.RefreshPins()
	ns.Fire("PLACES_CHANGED")
	return rec, scope
end

function Places.Delete(id)
	local p, scope, idx = Places.Get(id)
	if not p then return false end
	local list = storeOf(scope)
	if not list then return false end
	tremove(list, idx)
	local _, cs = charList()
	if cs and cs.homePlace == id then cs.homePlace = nil end
	if type(PolestarDB) == "table" and PolestarDB.homePlace == id then PolestarDB.homePlace = nil end
	Places.RefreshPins()
	ns.Fire("PLACES_CHANGED")
	return true
end

function Places.Rename(id, name)
	local label = trim(name)
	if label == "" then return false end
	local p = Places.Get(id)
	if not p then return false end
	p.name = label
	Places.RefreshPins()
	ns.Fire("PLACES_CHANGED")
	return true
end

function Places.SetScope(id, newScope)
	newScope = newScope == "account" and "account" or "char"
	local p, oldScope, idx = Places.Get(id)
	if not p or oldScope == newScope then return false end
	local src, dst = storeOf(oldScope), storeOf(newScope)
	if not (src and dst) then return false end
	tremove(src, idx)
	dst[#dst + 1] = p
	Places.RefreshPins()
	ns.Fire("PLACES_CHANGED")
	return true
end

---------------------------------------------------------------------------
-- Going to a place / Home
---------------------------------------------------------------------------

function Places.Go(id)
	local p = Places.Get(id)
	if not p then return false end
	active = nil
	local home = Places.GetHome()
	local kind = (home and home.id == p.id) and L["Home"] or L["Saved place"]
	local t = Nav.SetTarget(p.map, p.x, p.y, p.name, p.f, nil, p.z)
	if not t then return false end
	Nav.StartTrip(t, p.name, kind)
	ns.Fire("PLACES_TRIP_CHANGED")
	return true
end

function Places.GoHome()
	local home = Places.GetHome()
	if not home then
		ns.Print(L["No Home spot set yet. Save a place and mark it as Home under Saved places."])
		return false
	end
	return Places.Go(home.id)
end

---------------------------------------------------------------------------
-- Multi-stop trips
---------------------------------------------------------------------------

local function resolveStop(stop)
	if type(stop) ~= "table" then return nil end
	if stop.map and stop.x and stop.y then
		return {
			name = stop.name or L["Stop"],
			map = stop.map, x = stop.x, y = stop.y, f = stop.f, z = stop.z,
			stop = stop.stop, npc = stop.npc,
		}
	end
	if stop.placeId then
		local p = Places.Get(stop.placeId)
		if not p then return nil, "missing" end
		return { name = p.name, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z }
	end
	if stop.kind then
		local N = Nav.nearby
		if not (N and N.Find) then return nil, "nearby" end
		local place, why = N.Find(stop.kind, stop.line)
		if not place then return nil, why end
		return {
			name = place.name or stop.name or stop.kind,
			map = place.map, x = place.x, y = place.y, f = place.f, z = place.z,
			npc = place.name and { name = place.name, id = place.id } or nil,
		}
	end
	return nil
end

function Places.Draft()
	return draft
end

function Places.AddStop(stop)
	if type(stop) ~= "table" then return false end
	local entry = {
		name = stop.name, map = stop.map, x = stop.x, y = stop.y, f = stop.f, z = stop.z,
		stop = stop.stop, npc = stop.npc, placeId = stop.placeId, kind = stop.kind, line = stop.line,
	}
	draft[#draft + 1] = entry
	ns.Fire("PLACES_TRIP_CHANGED")
	return true
end

function Places.RemoveStop(idx)
	if not draft[idx] then return false end
	tremove(draft, idx)
	ns.Fire("PLACES_TRIP_CHANGED")
	return true
end

function Places.MoveStop(idx, delta)
	local to = idx + delta
	if not (draft[idx] and draft[to]) then return false end
	draft[idx], draft[to] = draft[to], draft[idx]
	ns.Fire("PLACES_TRIP_CHANGED")
	return true
end

function Places.ClearDraft()
	draft = {}
	ns.Fire("PLACES_TRIP_CHANGED")
end

local startLeg
function startLeg()
	if not active or active.index > #active.stops then
		active = nil
		ns.Fire("PLACES_TRIP_CHANGED")
		return false
	end
	local raw = active.stops[active.index]
	local s = resolveStop(raw)
	if not s then
		active.index = active.index + 1
		return startLeg()
	end
	local n = #active.stops
	local label = n > 1 and format(L["Stop %d of %d"], active.index, n) or L["Trip"]
	starting = true
	local t = Nav.SetTarget(s.map, s.x, s.y, s.name, s.f, s.stop, s.z)
	if not t then
		starting = false
		active = nil
		ns.Fire("PLACES_TRIP_CHANGED")
		return false
	end
	active.target = t
	local trip = Nav.StartTrip(t, s.name, label, nil, s.npc)
	starting = false
	if trip and active.index < n then
		trip.onArrive = function()
			if not active or active.target ~= t then return false end
			local nxt = active.stops[active.index + 1]
			ns.Print(format(L["At %s (%d/%d). Next stop: %s."], s.name, active.index, n, nxt and nxt.name or L["next stop"]))
			active.index = active.index + 1
			return startLeg()
		end
	end
	ns.Fire("PLACES_TRIP_CHANGED")
	return true
end

function Places.StartTrip(stops)
	local src = stops or draft
	if type(src) ~= "table" or #src == 0 then return false end
	local list = {}
	for _, s in ipairs(src) do
		local r = resolveStop(s)
		if r then list[#list + 1] = r end
	end
	if #list == 0 then return false end
	active = { stops = list, index = 1, target = nil }
	return startLeg()
end

function Places.ActiveTrip()
	if active then
		local t = Nav.Trip and Nav.Trip()
		if not t or t.target ~= active.target then active = nil end
	end
	return active
end

function Places.SkipStop()
	if not Places.ActiveTrip() then return false end
	if active.index >= #active.stops then
		active = nil
		Nav.EndTrip(false)
		ns.Fire("PLACES_TRIP_CHANGED")
		return true
	end
	active.index = active.index + 1
	return startLeg()
end

function Places.CancelTrip()
	if not active then return false end
	active = nil
	Nav.EndTrip(false)
	ns.Fire("PLACES_TRIP_CHANGED")
	return true
end

ns.On("NAV_TRIP", function(t)
	if not starting and active and (not t or t.target ~= active.target) then
		active = nil
		ns.Fire("PLACES_TRIP_CHANGED")
	end
end)

---------------------------------------------------------------------------
-- Map pins (world map + minimap via Polestar.Pins)
---------------------------------------------------------------------------

local function rgb(name)
	local T = ns.Theme
	if T and T.Color then return T.Color(name) end
	return 1, 1, 1
end

function Places.BuildPins()
	local pins = {}
	local hr, hg, hb = rgb("quest")
	local pr, pg, pb = rgb("info")
	local homeColor = { hr, hg, hb, 1 }
	local placeColor = { pr, pg, pb, 1 }
	for _, p in ipairs(Places.List()) do
		local id, name, scope, isHome = p.id, p.name, p.scope, p.home
		pins[#pins + 1] = {
			map = p.map, x = p.x, y = p.y, f = p.f,
			icon = isHome and "map:inn" or "map:pin",
			size = 16, minimapSize = 14,
			color = isHome and homeColor or placeColor,
			priority = isHome and 4 or 3,
			placeId = id, home = isHome,
			tooltip = function(tip)
				tip:SetText(name, rgb("text"))
				local sub = isHome and L["Home"] or L["Saved place"]
				sub = sub .. " · " .. (scope == "account" and L["Account-wide"] or L["Character"])
				tip:AddLine(sub, rgb(isHome and "quest" or "textDim"))
				tip:AddLine(" ")
				tip:AddLine(L["Click to go there"], rgb("textDim"))
				tip:AddLine(L["Shift-click to add to trip"], rgb("textDim"))
			end,
			onClick = function(button)
				if button ~= "LeftButton" then return end
				if IsShiftKeyDown and IsShiftKeyDown() then
					Places.AddStop({ placeId = id, name = name, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z })
					ns.Print(format(L["Added %s to your trip."], name))
				else
					Places.Go(id)
				end
			end,
		}
	end
	return pins
end

function Places.RefreshPins()
	local P = ns.Pins
	if not (P and P.SetLayer) then return end
	if ns.Hidden and ns.Hidden() then
		P.ClearLayer(LAYER)
		return
	end
	local pins = Places.BuildPins()
	if #pins == 0 then
		P.ClearLayer(LAYER)
	else
		P.SetLayer(LAYER, pins)
	end
end

ns.RegisterEvent("PLAYER_ENTERING_WORLD", function() Places.RefreshPins() end)
ns.On("POLESTAR_HIDDEN", function() Places.RefreshPins() end)

---------------------------------------------------------------------------
-- Slash commands: /polestar home, save, places, trip
---------------------------------------------------------------------------

if ns.RegisterCommand then
	ns.RegisterCommand("home", function() Places.GoHome() end, L["Point the arrow to your Home spot"])
	ns.RegisterCommand("save", function(rest)
		local name = trim(rest)
		local scope = "char"
		local acct = name:match("^account%s+(.+)$")
		if acct then name, scope = acct, "account" end
		local rec, why = Places.Save(name, { scope = scope })
		if not rec then
			ns.Print(why == "position" and L["Cannot read your position here."] or L["Could not save place."])
			return
		end
		ns.Print(format(L["Saved %s (%s)."], rec.name, scope == "account" and L["account-wide"] or L["this character"]))
	end, L["Save your current position (/polestar save [account] [name])"])
	ns.RegisterCommand("places", function()
		if ns.UI and ns.UI.ShowPlaces then ns.UI.ShowPlaces() end
	end, L["Open Saved places and the trip planner"])
	ns.RegisterCommand("trip", function(rest)
		rest = trim(rest)
		if rest == "" then
			if ns.UI and ns.UI.ShowPlaces then ns.UI.ShowPlaces("trip") end
			return
		end
		if lower(rest) == "cancel" or lower(rest) == "stop" then
			Places.CancelTrip()
			return
		end
		if lower(rest) == "next" or lower(rest) == "skip" then
			Places.SkipStop()
			return
		end
		local byName = {}
		for _, p in ipairs(Places.List()) do byName[lower(p.name)] = p end
		local stops = {}
		for part in rest:gmatch("[^,]+") do
			local tok = trim(part)
			local low = lower(tok)
			if low == "home" then
				local h = Places.GetHome()
				if h then stops[#stops + 1] = { placeId = h.id, name = h.name, map = h.map, x = h.x, y = h.y, f = h.f, z = h.z } end
			elseif byName[low] then
				local p = byName[low]
				stops[#stops + 1] = { placeId = p.id, name = p.name, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z }
			elseif tok ~= "" then
				stops[#stops + 1] = { kind = low, name = tok }
			end
		end
		if not Places.StartTrip(stops) then
			ns.Print(L["Could not start trip. Name saved places or services separated by commas (e.g. bank, trainer, flight)."])
		end
	end, L["Plan or start a multi-stop trip (/polestar trip [bank, trainer, flight])"])
end
