-- Flight timer: while on a taxi, the destination and the time left.
--
-- Picking a destination (TakeTaxiNode, hooked, never replaced) remembers the
-- route; boarding starts the clock (a Druid's Nighthaven flight, picked from
-- the flight master's gossip, is known by where it boards). The duration is this character's own
-- recording of that exact from -> to flight when there is one
-- (CharState().flightTimes, learned on every landing at the destination),
-- otherwise an estimate from the travel data: the shortest chain of known
-- flight legs at gryphon speed. Estimates show with a "≈" ("~" in a face
-- without it: Theme.Approx, #1906).
--
-- Its look (size, width, type, outline, the bar's thickness and colour, the
-- time as time left or percent, the ground) and whether it shows in a fight
-- or in an instance: trackers.flight.* (Options > Trackers).
--
-- Cost: one hidden driver frame, shown only between picking a destination
-- and landing, ticking five times a second; text is formatted only when the
-- shown second changes.

local ADDON, ns = ...
local Maps = ns.Maps
local Client = Maps.Client
local serverTime = ns.Compat.Now
local L = ns.L

local type, pairs, ipairs, floor, lower = type, pairs, ipairs, math.floor, string.lower
local sqrt = math.sqrt

local TICK = 0.2
local BOARD_WINDOW = 10   -- seconds from picking a node to being on the taxi
local LAND_RADIUS = 300   -- yards: landed at the destination, so the time is learnable
local MIN_FLIGHT, MAX_FLIGHT = 5, 3600

---------------------------------------------------------------------------
-- Travel data lookups
---------------------------------------------------------------------------

local function travel()
	local N = ns.Nav
	return N and N.GetTravelData and N.GetTravelData() or nil
end

local function knownNodes()
	local N = ns.Nav
	return N and N.GetKnownTaxiNodes and N.GetKnownTaxiNodes() or nil
end

-- Node ID for a taxi node name ("Stormwind, Elwynn" or just "Stormwind"),
-- preferring the node this character's faction may use.
function Maps.TaxiNodeByName(name, faction)
	local d = travel()
	if not (d and name) then return nil end
	local key = lower(name)
	local fallback
	for _, node in pairs(d.taxi) do
		if lower(node.name) == key or lower(node.short or "") == key then
			if Maps.Allowed(node.faction, faction or 0) then return node.id end
			fallback = fallback or node.id
		end
	end
	return fallback
end

-- A node's short name to show: in the client's language (the names pack's,
-- else the client's own `fallback`), else the data's English.
local function nodeName(id, fallback)
	local d = travel()
	local node = d and id and d.taxiById[id]
	if not node then return fallback end
	local N = ns.Names
	if N and N.Localised() then
		local T = ns.Nav and ns.Nav.travel
		return (N.Taxi(node.id) and T and T.TaxiName(node, true)) or fallback or node.short or node.name
	end
	return node.short or node.name
end

-- Estimated seconds for one flight leg of `yards`.
function Maps.LegSeconds(yards)
	return ns.Nav.travel.FlightLegSeconds(yards)
end

-- Seconds by air from node `from` to node `to`, Dijkstra over the flight legs
-- through nodes this faction may use and, when known nodes are recorded, only
-- through known ones (the client routes over discovered nodes). nil: no route.
function Maps.EstimateFlight(from, to, faction, known)
	local N = ns.Nav
	if not (N and from ~= to and N.GetTaxiNode(from) and N.GetTaxiNode(to)) then return nil end
	local seconds = N.travel.FlightTimes(from, faction or 0, known, to)[to]
	return seconds and floor(seconds + 0.5) or nil
end

-- Learned durations are keyed by node IDs when both are known, else by names.
function Maps.FlightKey(from, to, fromName, toName)
	if from and to then return from .. ">" .. to end
	if fromName and toName then return lower(fromName) .. ">" .. lower(toName) end
	return nil
end

-- This character's recorded duration of that exact flight, or nil.
function Maps.LearnedFlight(from, to, fromName, toName)
	local key = Maps.FlightKey(from, to, fromName, toName)
	local learned = key and Maps.CharTable("flightTimes")[key]
	return type(learned) == "number" and learned or nil
end

-- seconds, "learned" | "estimate"   (nil when neither is available)
function Maps.FlightSeconds(from, to, fromName, toName)
	local learned = Maps.LearnedFlight(from, to, fromName, toName)
	if learned then return learned, "learned" end
	local est = Maps.EstimateFlight(from, to, Maps.Faction(), knownNodes())
	if est then return est, "estimate" end
	return nil
end

function Maps.LearnFlight(from, to, fromName, toName, seconds)
	local key = Maps.FlightKey(from, to, fromName, toName)
	if not key or type(seconds) ~= "number" or seconds < MIN_FLIGHT or seconds > MAX_FLIGHT then return false end
	Maps.CharTable("flightTimes")[key] = floor(seconds + 0.5)
	return true
end

---------------------------------------------------------------------------
-- The live flight
---------------------------------------------------------------------------

local slots = {}       -- taxi map slot -> { id, name }, while the map is open
local current          -- { id, name } of the node the taxi map is at
local pending          -- picked, not yet airborne: { from, to, fromName, toName, at }
local flight           -- airborne: pending's fields + start, total, source
local frame, driver
local shownSecond, shownState

local function onTaxi()
	local C = ns.Compat
	return C and C.IsOnTaxi and C.IsOnTaxi() or false
end

local function trackers() return ns.UI and ns.UI.Trackers end

-- The time as the player reads it (Trackers > Flight timer: the time left,
-- how far along, or both): state "late" | "estimate" | "learned" | "up"
-- (no duration: the time up), `second` the time left (up), frac how far.
function Maps.FlightTimeText(state, second, frac)
	if state == "late" then return L["landing"] end
	local text = Maps.FormatTime(second)
	if state == "estimate" then text = ns.Theme.Approx() .. text end
	local TR = trackers()
	local fmt = TR and TR.Get("flight", "format") or "left"
	if state == "up" or not frac or fmt == "left" then return text end
	local pct = string.format("%d%%", floor(math.min(1, math.max(0, frac)) * 100 + 0.5))
	if fmt == "percent" then return pct end
	return text .. "  \194\183  " .. pct
end

local flightDisplay

local function usesExternalDisplay()
	if not flightDisplay then return false end
	local ok, handled = pcall(flightDisplay.handlesTaxi)
	return ok and handled == true
end

local function render()
	if not frame then return end
	local TR = trackers()
	if not (flight and ns.Get("maps.flightTimer")) or usesExternalDisplay() then
		frame:Hide()
		return
	end
	local elapsed = GetTime() - flight.start
	local state, second, frac
	if flight.total then
		local left = flight.total - elapsed
		if left <= 0 then state, second = "late", 0 else state, second = flight.source, floor(left + 0.5) end
		frac = elapsed / flight.total
		local W = ns.Widgets
		if W and W.SetProgress then W.SetProgress(frame.Progress, frac) end
	else
		state, second = "up", floor(elapsed)
	end
	-- How far along changes more often than the second only when the percent shows.
	local pct = frac and floor(frac * 100) or nil
	if second ~= shownSecond or state ~= shownState or (pct ~= frame.psPct and TR and TR.Get("flight", "format") ~= "left") then
		shownSecond, shownState, frame.psPct = second, state, pct
		frame.Time:SetText(Maps.FlightTimeText(state, second, frac))
	end
	if not frame:IsShown() then
		frame.Dest:SetText(flight.toName or L["In flight"])
		frame:Show()
	end
end

local FlightDisplay = { version = 1 }
Maps.FlightDisplay = FlightDisplay

function FlightDisplay.SetPresenter(owner, handlesTaxi)
	if type(owner) ~= "string" or owner == "" or (flightDisplay and flightDisplay.owner ~= owner)
		or (handlesTaxi ~= nil and type(handlesTaxi) ~= "function") then return false end
	flightDisplay = handlesTaxi and { owner = owner, handlesTaxi = handlesTaxi } or nil
	render()
	return true
end

local function saveNow()
	local s = ns.CharState()
	if flight then
		s.flightNow = {
			from = flight.from, to = flight.to, fromName = flight.fromName, toName = flight.toName,
			started = serverTime() - floor(GetTime() - flight.start),
		}
	else
		s.flightNow = nil
	end
end

local function begin(f)
	flight = f
	flight.start = flight.start or GetTime()
	flight.total, flight.source = Maps.FlightSeconds(f.from, f.to, f.fromName, f.toName)
	shownSecond, shownState = nil, nil
	saveNow()
	ns.Fire("FLIGHT_STARTED", flight.toName, flight.total)
end

local function nearDestination()
	local d = travel()
	local node = d and flight.to and d.taxiById[flight.to]
	if not node then return true end
	local C = ns.Compat
	local c, wx, wy
	if C and C.GetPlayerWorldPosition then c, wx, wy = C.GetPlayerWorldPosition() end
	if not c then return true end
	if c ~= node.c then return false end
	local dx, dy = wx - node.wx, wy - node.wy
	return sqrt(dx * dx + dy * dy) <= LAND_RADIUS
end

-- A class's own flight master (Nighthaven's Silva Fil'naveth and Bunthen
-- Plainswind: Druids) flies from its gossip, with no flight map and no
-- TakeTaxiNode (#4757, #4727). Boarding with no destination picked, beside
-- such a node of this character's class and side that has one flight out:
-- that flight. nil otherwise.
local CLASS_NODE_RADIUS = 60
local function classFlight()
	local d, C = travel(), ns.Compat
	if not (d and d.flights and C and C.GetPlayerWorldPosition and C.GetPlayerInfo) then return nil end
	local c, wx, wy = C.GetPlayerWorldPosition()
	local info = C.GetPlayerInfo()
	if not (c and info and info.class) then return nil end
	local faction = Maps.Faction()
	for _, node in ipairs(d.taxi) do
		if node.class == info.class and node.c == c and Maps.Allowed(node.faction, faction) then
			local dx, dy = wx - node.wx, wy - node.wy
			local legs = d.flights[node.id]
			if dx * dx + dy * dy <= CLASS_NODE_RADIUS * CLASS_NODE_RADIUS and legs and #legs == 2 then
				local to = legs[1]
				return { from = node.id, fromName = nodeName(node.id), to = to, toName = nodeName(to) }
			end
		end
	end
	return nil
end

local function land()
	local elapsed = GetTime() - flight.start
	if nearDestination() then
		Maps.LearnFlight(flight.from, flight.to, flight.fromName, flight.toName, elapsed)
	end
	ns.Fire("FLIGHT_ENDED", flight.toName, elapsed)
	flight = nil
	saveNow()
	if frame then frame:Hide() end
end

local function tick()
	local airborne = onTaxi()
	if flight then
		if airborne then render() else land() end
	elseif airborne then
		begin(pending or classFlight() or { toName = nil })
		pending = nil
		render()
	elseif pending and GetTime() - pending.at > BOARD_WINDOW then
		pending = nil
	end
	if not (flight or pending) then driver:Hide() end
end

-- The timer's parts on f: the live frame (a Maps.CompactFrame) or a sandbox
-- one for the options' preview (Maps.NewFlightTimer). Its size, type, bar
-- and ground are the player's (Options > Trackers, UI/Looks/Trackers.lua).
local function dress(f, sandbox)
	local W = ns.Widgets
	f:SetSize(220, 34)
	local icon = W.Tex(f, "ARTWORK", "icon-fly", "accent")
	icon:SetSize(16, 16)
	icon:SetPoint("LEFT", f, "LEFT", 10, 1)
	f.Icon = icon
	f.Time = W.Text(f, "number", "text")
	f.Time:SetPoint("RIGHT", f, "RIGHT", -10, 1)
	f.Time:SetJustifyH("RIGHT")
	f.Dest = W.Text(f, "body", "text")
	f.Dest:SetPoint("LEFT", icon, "RIGHT", 8, 0)
	f.Dest:SetPoint("RIGHT", f.Time, "LEFT", -8, 0)
	f.Progress = W.ProgressLine(f, 2)
	f.Progress:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 1, 1)
	f.Progress:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -1, 1)
	local TR = trackers()
	if TR then
		-- Larger type: the timer grows to hold it.
		TR.Attach("flight", f, { titles = { f.Time }, bodies = { f.Dest }, bar = f.Progress, sandbox = sandbox,
			relayout = function(self)
				self:SetHeight(math.floor(34 * math.max(1, self.psTextK or 1) + 0.5))
				self.psPct = nil
				shownSecond = nil
				if not sandbox then render() end
			end })
	end
	return f
end

-- A sandbox timer for the options' preview: to `dest`, `frac` of the way.
function Maps.NewFlightTimer(parent)
	local f = CreateFrame("Frame", nil, parent)
	f.psLight = true
	ns.Theme.Skin(f, "window")
	return dress(f, true)
end
function Maps.FillFlightTimer(f, dest, seconds, frac, state)
	f.Dest:SetText(dest)
	f.Time:SetText(Maps.FlightTimeText(state or "learned", seconds, frac))
	ns.Widgets.SetProgress(f.Progress, frac, f:GetWidth() - 2)
end

local function buildFrame()
	if frame or not ns.Widgets then return end
	frame = dress(Maps.CompactFrame("PolestarFlightTimer", "maps.timerPos", "TOP", 0, -140))
end

driver = CreateFrame("Frame")
driver:Hide()
local acc = 0
driver:SetScript("OnUpdate", ns.Safe(function(_, dt)
	acc = acc + dt
	if acc < TICK then return end
	acc = 0
	tick()
end))

local function wake()
	acc = TICK
	driver:Show()
end

-- Current state for other modules: toName, secondsLeft (nil when unknown), source.
function Maps.GetFlight()
	if not flight then return nil end
	local left = flight.total and flight.total - (GetTime() - flight.start)
	return flight.toName, left, flight.source
end

---------------------------------------------------------------------------
-- Events and hooks
---------------------------------------------------------------------------

local function resolve(id, name)
	if not id and name then id = Maps.TaxiNodeByName(name, Maps.Faction()) end
	return id, nodeName(id, name and (name:match("^([^,]+),") or name))
end

ns.RegisterEvent("TAXIMAP_OPENED", function()
	for k in pairs(slots) do slots[k] = nil end
	local cid, cname = Client.TaxiCurrent()
	current = cname and { resolve(cid, cname) } or nil
	if NumTaxiNodes then
		for i = 1, NumTaxiNodes() or 0 do
			local id, name = Client.TaxiSlot(i)
			if name then slots[i] = { resolve(id, name) } end
		end
	end
end)

local function onTake(slot)
	if not ns.Get("maps.flightTimer") then return end
	local dest = slots[slot]
	if not dest then
		local id, name = Client.TaxiSlot(slot)
		if name then dest = { resolve(id, name) } end
	end
	if not dest then return end
	pending = {
		from = current and current[1], fromName = current and current[2],
		to = dest[1], toName = dest[2], at = GetTime(),
	}
	wake()
end

if TakeTaxiNode and hooksecurefunc then hooksecurefunc("TakeTaxiNode", ns.Hook("hook TakeTaxiNode FlightTimer", onTake)) end

local function check()
	if onTaxi() or flight or pending then wake() end
end

for _, event in ipairs({ "PLAYER_CONTROL_LOST", "PLAYER_CONTROL_GAINED", "PLAYER_ENTERING_WORLD" }) do
	ns.RegisterEvent(event, check)
end

ns.On("SETTING_CHANGED", function(path)
	if path == "maps.flightTimer" or path == "" or path == "maps" then render() end
	if path == "maps.timerPos" and frame then frame.Place() end
end)

ns.OnLogin(function()
	buildFrame()
	-- A /reload mid-flight: pick the flight up again from the saved start.
	local saved = ns.CharState().flightNow
	if type(saved) == "table" and onTaxi() and type(saved.started) == "number" then
		local ago = serverTime() - saved.started
		if ago >= 0 and ago < MAX_FLIGHT then
			begin({ from = saved.from, to = saved.to, fromName = saved.fromName, toName = saved.toName, start = GetTime() - ago })
			render()
		end
	else
		ns.CharState().flightNow = nil
	end
	check()
end)
