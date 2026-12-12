-- Mirrors the target to other navigation systems:
--   TomTom (nav.tomtom): one waypoint, replaced whenever the target changes;
--     nav.useTomTomArrow hands the arrow over to TomTom's, on the target's
--     continent (Nav.TomTomArrowGuides). While TomTom's arrow guides and a
--     route is followed, the waypoint is the current leg's stop (a flight
--     master, a dock, a portal: Travel.Stop), moved on as the legs change, so
--     TomTom's arrow leads the way Polestar's would: to Booty Bay's flight
--     master for a flight to Grom'gol, not up the coast (#1834).
--   Blizzard's user waypoint (nav.blizzardWaypoint, off by default; also
--     while the ground trail is on with its own nav.worldTrailWaypoint):
--     C_Map.SetUserWaypoint plus C_SuperTrack, cleared only while it is still
--     the pin we set (never one another addon or the player put over it), and
--     never on stepping aside for Shortest Path Forever: its guide keeps that
--     pin to put back when its journey ends. A pin for the ground trail alone
--     is never put over a pin Polestar did not set (it steps aside), puts the
--     quest the game tracked before it back when it goes, and is taken away on
--     a logout or a reload (and at the next login, should one be left).
--   The game's marker (nav.gameMarker, off by default): the game's own pin as
--     above, set where the arrow leads (the current leg's stop on a journey,
--     the target on its last walk: steeringPoint) and tracked there, and the
--     marker the game draws in the world for it (Blizzard's SuperTrackedFrame)
--     made visible: on Forever the game gives that marker no state it draws
--     ("invalid", alpha 0), so it shows only with that state's alpha raised
--     (SetTargetAlphaForState, put back when the option goes off). Its pin is
--     one Polestar sets on its own, as the ground trail's: never put over a pin
--     Polestar did not set, the quest tracked before it put back when it goes,
--     taken away on a logout or a reload. While the game tracks it, the arrow
--     steps aside (Nav.GameMarkerShows, Nav/Arrow.lua); where the game takes no
--     pin, or tracks something else (a quest the player picked), it is back.
--     With Waypoint UI loaded (its public WaypointUIAPI.Navigation), which
--     draws the game's tracked target in the world: a turn-in, or an objective
--     at one spot, whose quest is in the log tracks the quest itself, so
--     Waypoint UI shows its own quest marker (an objective over an area, a kill
--     or collect among spawns, is not: the game points nowhere while you are in
--     it, where Polestar's target is a spot; nor with the ground trail on,
--     which reads the view's tilt from a pin's marker); any other target is a pin named
--     after the target, set through Waypoint UI (flag "Polestar"), which sets
--     the game's pin and tracking itself. While a route is followed, the pin
--     is the current leg's stop instead (a flight master, a dock, a portal,
--     a crossing: Travel.Stop), moved on as the legs change, so Waypoint UI's
--     beacon leads the way the arrow does (#1741). Only what Polestar set is
--     cleared: a pin flagged as ours, the quest we tracked while still tracked.
-- Both take live-frame map percent, so Era-frame targets are converted first.
-- Neither mirrors while the target is handed to Shortest Path Forever
-- (Nav/Handoff.lua): its TomTom stand-in would start a second journey, and
-- either would be a second arrow.

local ADDON, ns = ...
local Nav = ns.Nav

local Bridges = {}
Nav.bridges = Bridges

local tomtomUid, tomtomOwner -- only the waypoint this bridge added
local tomtomGuides = false
local blizzardSet = false
local blizzardAt      -- the game's pin we set: { uiMapID, x, y } (0-1)
local blizzardTracked
local wuiSet = false   -- a Waypoint UI pin of ours
local wuiLast         -- the pin last set: label, map, x, y (an unchanged target is not sent again)
local questSet         -- the quest we super-tracked
local markerOn = false    -- nav.gameMarker, as the last sync read it (no follower setting the pin)
local markerShows = false -- the game's marker shows the way (nav.gameMarker): the arrow steps aside
local markerLit = false   -- we raised the marker's alpha for the game's "invalid" state

local FLAG = "Polestar"

-- Waypoint UI's public navigation API, when the addon is loaded.
local function waypointUI()
	local api = type(WaypointUIAPI) == "table" and WaypointUIAPI.Navigation
	if type(api) == "table" and type(api.NewUserNavigation) == "function" and type(api.ClearUserNavigation) == "function"
		and type(api.IsUserNavigationFlagged) == "function" then
		return api
	end
end

local function inLog(q)
	local C = ns.Compat
	if C and C.IsOnQuest then return C.IsOnQuest(q) end
	return C_QuestLog and C_QuestLog.IsOnQuest and C_QuestLog.IsOnQuest(q) and true or false
end

-- Real TomTom only, installed and enabled: with TomTom absent the global is
-- another addon's stand-in for it. Nav/Journey.lua's answers other addons'
-- calls by setting our target, so mirroring into it would loop. Shortest Path
-- Forever's would loop too: our waypoint starts a journey of its own,
-- Polestar steps aside for it, the mirror goes, the journey ends and Polestar
-- takes it back, every frame (#306). A waypoint addon's makes our waypoint its
-- own arrow's when it has none, whatever `crazy` says: a second arrow on
-- Polestar's target, and its pins over Polestar's.
local function tomtom()
	local T = TomTom
	if T == Nav.tomtomShim then return nil end
	local C = ns.Compat
	if not (C and C.AddOnPresent and C.AddOnPresent("TomTom")) then return nil end
	if type(T) == "table" and type(T.AddWaypoint) == "function" and type(T.RemoveWaypoint) == "function" then return T end
end

function Nav.UsingTomTomArrow()
	return ns.Get("nav.tomtom") and ns.Get("nav.useTomTomArrow") and tomtom() ~= nil or false
end

-- The arrow asks every sample. Publish the handoff only after its waypoint is set.
function Nav.TomTomArrowGuides()
	return tomtomGuides
end

local function syncTomTom(T, target, wantsArrow, guide, stop, map, x, y)
	local label, r
	if guide and stop then
		label = stop
		if label == "" then label = target.label end
		r = Nav.DEFAULT_RADIUS
	elseif target and (not wantsArrow or guide) then
		label, r = target.label, (target.r or Nav.DEFAULT_RADIUS) + (tonumber(target.area) or 0)
		if not guide then map, x, y = Nav.LiveCoords(target) end
	end
	local J = Nav.journey
	local followed = T and target and J and J.IsTomTomTarget(target)
	if tomtomUid then
		tomtomOwner:RemoveWaypoint(tomtomUid)
		tomtomUid, tomtomOwner = nil, nil
	end
	-- A waypoint followed from another arrow belongs to its owner. Leave it alone;
	-- it can replace ours only when the goal itself is the verified bearing.
	if followed then return guide and not stop end
	-- The game already shows this pin. TomTom only needs a waypoint to guide its own arrow.
	local native = T and target and J and J.IsBlizzardTarget(target)
	if native and not wantsArrow then return false end
	-- With auto-selection enabled, even a passive replacement could become
	-- the closest arrow after our old waypoint is removed. In arrow mode
	-- publish nothing until there is a checked bearing.
	if not (T and target and map and (not wantsArrow or guide)) then return false end
	tomtomUid = T:AddWaypoint(map, x / 100, y / 100, {
		title = label,
		from = "Polestar",
		persistent = false,
		silent = true,
		-- TomTom draws its own pins only where Polestar's are switched off.
		minimap = not native and not ns.Get("nav.minimapPins"),
		world = not native and not ns.Get("nav.worldPins"),
		crazy = guide,
		cleardistance = 0,
		arrivaldistance = r,
	})
	-- AddWaypoint can return someone else's existing waypoint with the same key.
	if type(tomtomUid) == "table" and tomtomUid.from and tomtomUid.from ~= "Polestar" then tomtomUid = nil end
	tomtomOwner = tomtomUid and T
	return guide and tomtomUid ~= nil
end

local function makePoint(map, x, y)
	if UiMapPoint and UiMapPoint.CreateFromCoordinates then
		return UiMapPoint.CreateFromCoordinates(map, x, y)
	end
	if CreateVector2D then return { uiMapID = map, position = CreateVector2D(x, y) } end
end

-- Shared by both directions of the bridge. nil means the pin was
-- cleared. An unavailable or restricted read (false) says nothing about it.
local function readWaypoint()
	local p = C_Map.GetUserWaypoint()
	if p == nil then return nil end
	local map, pos = p.uiMapID, p.position
	if not pos then return false end
	local x, y
	if pos.GetXY then x, y = pos:GetXY() else x, y = pos.x, pos.y end
	if issecretvalue and (issecretvalue(map) or issecretvalue(x) or issecretvalue(y)) then return false end
	if type(map) ~= "number" or type(x) ~= "number" or type(y) ~= "number" then return false end
	return map, x, y
end

function Bridges.UserWaypoint()
	if not (C_Map and C_Map.GetUserWaypoint) then return false end
	local ok, map, x, y = pcall(readWaypoint)
	if not ok then return false end
	return map, x, y
end

local function samePin(map, x, y)
	if not (C_Map and C_Map.GetUserWaypoint) then return true end
	local m, a, b = Bridges.UserWaypoint()
	return m ~= nil and m == map and math.abs(a - x) < 1e-4 and math.abs(b - y) < 1e-4
end

-- A player can replace the game pin before Waypoint UI drops our flag.
local function ourNavigation(W)
	local p = wuiLast
	return p and W and W.IsUserNavigationFlagged(FLAG) and samePin(p.map, p.x / 100, p.y / 100)
end

-- Clears what Polestar set through Waypoint UI or as a tracked quest, never the player's own.
local function clearWaypointUI(W)
	if wuiSet then
		wuiSet = false
		if ourNavigation(W) then W.ClearUserNavigation() end
		wuiLast = nil
	end
	if questSet then
		local ST = C_SuperTrack
		if ST and ST.GetSuperTrackedQuestID and ST.SetSuperTrackedQuestID and ST.GetSuperTrackedQuestID() == questSet then
			ST.SetSuperTrackedQuestID(0)
		end
		questSet = nil
	end
end

-- A quest goal the game's own quest tracking points at: a turn-in, or an
-- objective at one spot. Not an accept (not in the log yet), nor an objective
-- over an area or among spawns (the game has no point to show inside it).
local function questTrackable(target)
	local q = tonumber(target.quest)
	if not q or target.kind == "accept" or not inLog(q) then return nil end
	if target.kind ~= "turnin" and (target.area or target.spots or target.search) then return nil end
	return q
end

-- A world point in live-frame map percent of `map`, when it lies on it.
local function onMap(map, c, wx, wy)
	local C = ns.Compat
	if not (map and C and C.WorldToMap) then return nil end
	local x, y = C.WorldToMap(c, wx, wy, map)
	if not (x and y and x >= 0 and x <= 100 and y >= 0 and y <= 100) then return nil end
	return x, y
end

-- Where the arrow's current leg leads while a route is followed (a flight
-- master, a dock, a portal, a crossing: Travel.Stop), with the leg's label,
-- in live-frame map percent: on the point's own map, else the zone the
-- walking maps put it in, else the target's map. No ground waypoint for an
-- interaction here, or if a stop cannot be placed on a map.
local function steeringPoint(target, taxi)
	local T = Nav.travel
	local leg = T and T.CurrentLeg and T.CurrentLeg()
	if not taxi and leg and (leg.taxiOffer or leg.kind == "hearth" or leg.kind == "teleport") then return end
	local p, label
	if T and T.Stop and not taxi then p, label = T.Stop() end
	if not p then
		if not taxi and leg and leg.kind ~= "walk" then return end
		return nil, Nav.LiveCoords(target)
	end
	if not (p.c and p.wx and p.wy) then return end
	local x, y = onMap(p.map, p.c, p.wx, p.wy)
	if x then return label or "", p.map, x, y end
	local zone = T.ZoneOf and T.ZoneOf(p.map, p.c, p.wx, p.wy)
	x, y = onMap(zone, p.c, p.wx, p.wy)
	if x then return label or "", zone, x, y end
	x, y = onMap(target.map, p.c, p.wx, p.wy)
	if x then return label or "", target.map, x, y end
	return nil
end

-- Check the direct bearing the receiving addon will draw, not the plan that
-- led to its endpoint. This 2D policy needs neither an open map nor a floor.
local function clearBearing(pc, px, py, map, x, y, taxi)
	local C = ns.Compat
	if not (pc and px and py and C and C.MapToWorld) then return false end
	local c, wx, wy = C.MapToWorld(map, x, y)
	return c ~= nil and c == pc and wx ~= nil and wy ~= nil and (taxi or Nav.CanDrawGroundApproach(c, px, py, wx, wy))
end

-- The game may supertrack a different point for a quest. Without a readable
-- waypoint for this spot, send our checked point as a named pin instead.
local function trackedQuest(target, pc, px, py, map, x, y, taxi)
	local q = questTrackable(target)
	if not (q and C_QuestLog and C_QuestLog.GetNextWaypoint) then return end
	local ok, m, a, b = pcall(C_QuestLog.GetNextWaypoint, q)
	if not ok or (issecretvalue and (issecretvalue(m) or issecretvalue(a) or issecretvalue(b)))
		or m ~= map or type(a) ~= "number" or type(b) ~= "number" then return end
	a, b = a * 100, b * 100
	if math.abs(a - x) <= 0.05 and math.abs(b - y) <= 0.05
		and ((a == x and b == y) or clearBearing(pc, px, py, m, a, b, taxi)) then return q end
end

-- With Waypoint UI: "quest" or "pin" when the target is shown through it.
-- On a route, the pin is the current leg's stop, so its beacon leads the way
-- the arrow does (the portal first, then the bank: #1741); the target itself
-- (its quest tracked, or its pin) once the last walk to it begins.
local function syncWaypointUI(W, label, map, x, y, q)
	local ST = C_SuperTrack
	if q and ST and ST.SetSuperTrackedQuestID then
		if wuiSet then clearWaypointUI(W) end
		-- Already the tracked quest: nothing to tell the game (or Waypoint UI) again.
		if not (questSet == q and ST.GetSuperTrackedQuestID and ST.GetSuperTrackedQuestID() == q) then
			ST.SetSuperTrackedQuestID(q)
		end
		questSet = q
		return "quest"
	end
	if not map or (C_Map and C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(map)) then return false end
	if questSet then clearWaypointUI(nil) end
	-- The same pin again (the target re-announced, an area's spot unchanged,
	-- the route planned again the same way): Waypoint UI is not asked to
	-- redraw it while it still holds ours.
	local L = wuiLast
	if wuiSet and L and L.label == label and L.map == map and L.x == x and L.y == y
		and ourNavigation(W) then
		return "pin"
	end
	W.NewUserNavigation({ name = label, mapID = map, x = x, y = y, flags = FLAG, suppressAudio = true })
	wuiSet, wuiLast = true, { label = label, map = map, x = x, y = y }
	return "pin"
end

-- Is the game's pin still the one we set (the same map and point)? Without
-- C_Map.GetUserWaypoint to ask, it is taken to be.
local function ourPin()
	local at = blizzardAt
	return at and samePin(at[1], at[2], at[3])
end

-- Whether the game's map pin is one Polestar set and still holds. The ground trail reads the tilt of the
-- view from that pin's marker, whose place Polestar knows, and from no other (Polestar_GroundTrail/Render.lua).
function Bridges.OwnsPin()
	if blizzardSet then return ourPin() end
	if wuiSet then
		return ourNavigation(waypointUI()) and true or false
	end
	return false
end

-- selfPin: the pin is one Polestar sets on its own, for the ground trail or the game's marker (not the player's
-- own Blizzard waypoint setting). selfQuest: the quest the game tracked before that pin took its tracking (false:
-- none), put back when the pin goes (restoreTracking).
local selfPin, selfQuest = false, nil
local pinWritten = false -- PolestarCharDB.trailPin holds this session's pin (sync, below)

local function trackOurPin(track)
	local ST = C_SuperTrack
	if ST and ST.SetSuperTrackedUserWaypoint then
		if track or not ST.IsSuperTrackingUserWaypoint or ST.IsSuperTrackingUserWaypoint() then
			ST.SetSuperTrackedUserWaypoint(track)
		end
		blizzardTracked = track
	end
end

-- Such a pin has gone: the quest the game tracked before it is tracked again, while it is still in the log and
-- nothing else has been tracked meanwhile.
local function restoreTracking()
	local q, ST = selfQuest, C_SuperTrack
	selfQuest = nil
	if not (q and ST and ST.SetSuperTrackedQuestID and inLog(q)) then return end
	local now = ST.GetSuperTrackedQuestID and ST.GetSuperTrackedQuestID()
	if (now == nil or now == 0) and not (ST.IsSuperTrackingUserWaypoint and ST.IsSuperTrackingUserWaypoint()) then
		ST.SetSuperTrackedQuestID(q)
	end
end

-- A pin in the game that Polestar did not set: the player's own, or another addon's.
local function foreignPin()
	if not (C_Map and C_Map.GetUserWaypoint) or Bridges.UserWaypoint() == nil then return false end
	return not Bridges.OwnsPin()
end

local function syncBlizzard(target, W, on, stop, map, x, y, q, refresh, atStop)
	-- Waypoint UI loaded: the tracked quest or a named pin, through it.
	local shown = on and W and map and syncWaypointUI(W, stop or target.label, map, x, y, q)
	if shown then
		-- A named pin replaces a plain one of ours (Waypoint UI sets the game's
		-- pin itself); a tracked quest does not, so ours is cleared (a target
		-- set as a plain pin before Waypoint UI's API was ready).
		if blizzardSet and shown == "quest" and ourPin() and C_Map and C_Map.ClearUserWaypoint then C_Map.ClearUserWaypoint() end
		blizzardSet = false
		return
	end
	if wuiSet or questSet then clearWaypointUI(W) end
	-- Without Waypoint UI: the game's own pin, unnamed. With the ground trail or
	-- the game's marker (nav.gameMarker) on (atStop), follow the current leg's
	-- checked steering point (stop or target) and keep it super-tracked so the
	-- client keeps providing the 3D navigation marker (#5889).
	if on and not W and C_Map and C_Map.SetUserWaypoint then
		local track = map ~= nil and (atStop or not stop)
		local pm, px, py
		if atStop and map then
			pm, px, py = map, x, y
		else
			pm, px, py = Nav.LiveCoords(target)
		end
		if pm and (not C_Map.CanSetUserWaypointOnMap or C_Map.CanSetUserWaypointOnMap(pm)) then
			local at = blizzardSet and blizzardAt
			if at and at[1] == pm and at[2] == px / 100 and at[3] == py / 100 then
				-- A refresh must not take back a pin someone else set over ours.
				if ourPin() then
					if track ~= blizzardTracked then trackOurPin(track) end
					return
				elseif refresh then return end
			elseif blizzardSet and refresh and not ourPin() then
				return
			end
			local point = makePoint(pm, px / 100, py / 100)
			if point then
				C_Map.SetUserWaypoint(point)
				blizzardSet, blizzardAt = true, { pm, px / 100, py / 100 }
				trackOurPin(track)
				return
			end
		end
	end
	if blizzardSet and not Nav.HandedOff() then
		blizzardSet = false
		-- Only our own pin goes, never one another addon or the player set over
		-- it. Stepping aside for Shortest Path Forever (Nav.HandedOff) it stays:
		-- its guide puts that pin back when its journey ends, so we remember it,
		-- and reads that pin cleared under it as the player taking over: it
		-- stopped guiding the moment Polestar handed it the target.
		if ourPin() and C_Map and C_Map.ClearUserWaypoint then C_Map.ClearUserWaypoint() end
	end
end

local lastTarget, lastW, lastStop, lastMap, lastX, lastY, lastQuest, lastGuide
local function sync(target, refresh)
	local enabled = target and not Nav.HandedOff() and not ns.ArrowHidden()
	local T = enabled and ns.Get("nav.tomtom") and tomtom()
	local wantsArrow = T and ns.Get("nav.useTomTomArrow")
	-- An addon following Polestar that sets the game's pin itself (Nav.API.Follow
	-- with `pin`) has it: ours steps aside. The player's own setting, or the
	-- ground trail's: while the trail is on it reads the tilt of the view from
	-- the marker of a pin Polestar placed (OwnsPin, above), and has its own
	-- switch for that (nav.worldTrailWaypoint, on by default), so the player's
	-- setting is never changed for them. The game's marker (nav.gameMarker)
	-- wants one too. A pin for the trail or the marker alone is never put over
	-- one the player or another addon set (foreignPin): it steps aside, the
	-- trail is drawn short and the arrow stays. The quest the game tracked
	-- before it is tracked again when it goes (restoreTracking).
	local trail = ns.Get("nav.worldTrail")
	local own = ns.Get("nav.blizzardWaypoint")
	local follower = Nav.FollowerPins and Nav.FollowerPins()
	markerOn = ns.Get("nav.gameMarker") and not follower and not Nav.HandedOff() and true or false
	local W = waypointUI()
	selfPin = not own and ((trail and ns.Get("nav.worldTrailWaypoint")) or markerOn) and true or false
	local pin = enabled and (own or selfPin) and not follower
	-- Protect the incoming pin even before Journey's deferred read, and
	-- never write it back while waiting for a removal to be processed.
	if pin and Nav.journey and Nav.journey.IsBlizzardTarget(target) then pin = false end
	if pin and (selfPin or ns.Get("nav.followBlizzard")) and foreignPin() then pin = false end
	local stop, map, x, y, q
	local guide = false
	if wantsArrow or (pin and (W or (C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint))) then
		local C = ns.Compat
		local taxi = C and C.IsOnTaxi and C.IsOnTaxi()
		local pc, px, py
		if C and C.GetPlayerWorldPosition then pc, px, py = C.GetPlayerWorldPosition() end
		stop, map, x, y = steeringPoint(target, taxi)
		if map and clearBearing(pc, px, py, map, x, y, taxi) then
			guide = wantsArrow and pc == Nav.GetTargetWorld() or false
			-- With the ground trail on the target is always a pin: the trail reads the tilt of the view from the
			-- marker of a pin Polestar placed (OwnsPin, above), and a tracked quest's marker is not one.
			if pin and W and not stop and not trail then q = trackedQuest(target, pc, px, py, map, x, y, taxi) end
		else
			stop, map, x, y = nil, nil, nil, nil
		end
	end
	-- Refresh runs on movement/situation ticks, not in the arrow's frame loop.
	-- Don't reassert a marker (especially one the player replaced) just because
	-- the player moved if the handoff hasn't changed.
	if refresh and target == lastTarget and W == lastW and stop == lastStop and map == lastMap
		and x == lastX and y == lastY and q == lastQuest and guide == lastGuide then return end
	local changed = target ~= lastTarget or guide ~= lastGuide or (guide and (stop ~= lastStop or map ~= lastMap or x ~= lastX or y ~= lastY))
	lastTarget, lastW, lastStop, lastMap, lastX, lastY, lastQuest, lastGuide = target, W, stop, map, x, y, q, guide
	local before = tomtomGuides
	if not refresh or (changed and (wantsArrow or tomtomGuides)) then
		tomtomGuides = syncTomTom(T, target, wantsArrow, guide, stop, map, x, y) or false
	end
	if pin and selfPin and selfQuest == nil and not blizzardSet and not wuiSet then
		local ST = C_SuperTrack
		local had = ST and ST.GetSuperTrackedQuestID and ST.GetSuperTrackedQuestID()
		selfQuest = type(had) == "number" and had > 0 and had or false
	end
	syncBlizzard(target, W, pin, stop, map, x, y, q, refresh, trail or (pin and markerOn))
	if selfQuest ~= nil and not blizzardSet and not wuiSet then restoreTracking() end
	-- Such a pin of Polestar's own is written down for the character (PolestarCharDB.trailPin, named for the
	-- trail, whose pin came first: map, x, y and the quest tracked before it), so one a logout or a crash left
	-- behind is found and taken away at the next login. (A record from before this session is the login's to
	-- read, below: only this session's own goes here.)
	local s = ns.CharState()
	if selfPin and blizzardSet then
		local at, rec = blizzardAt, s.trailPin
		if not (rec and rec[1] == at[1] and rec[2] == at[2] and rec[3] == at[3] and rec[4] == (selfQuest or nil)) then
			s.trailPin = { at[1], at[2], at[3], selfQuest or nil }
		end
		pinWritten = true
	elseif pinWritten and not blizzardSet then
		s.trailPin, pinWritten = nil, false
	end
	local wasShowing = markerShows
	markerShows = Bridges.MarkerShowing()
	if before ~= tomtomGuides or wasShowing ~= markerShows then Nav.arrow:Refresh() end
end

-- Whether the game's marker shows the way now: the option on and what Polestar set still tracked, as the game
-- says (not as remembered: the player, or the game's own quest focus, may track something else over it).
function Bridges.MarkerShowing()
	if not markerOn then return false end
	local ST = C_SuperTrack
	local tracking = ST and ST.IsSuperTrackingUserWaypoint
	if blizzardSet then
		if not ourPin() then return false end
		if tracking then return tracking() and true or false end
		return blizzardTracked and true or false
	end
	if wuiSet then
		local W = waypointUI()
		if not ourNavigation(W) then return false end
		return not tracking or tracking() and true or false
	end
	if questSet then
		return ST ~= nil and ST.GetSuperTrackedQuestID ~= nil and ST.GetSuperTrackedQuestID() == questSet
	end
	return false
end

-- The game's marker shows the way now (nav.gameMarker): the arrow steps aside (Nav/Arrow.lua).
function Nav.GameMarkerShows() return markerShows end

-- The game tracked something else, or its pin moved: the arrow is back (or steps aside again) at once, without
-- setting anything again (a quest the player picked stays theirs until the target moves on).
local function markerRecheck()
	local was = markerShows
	markerShows = Bridges.MarkerShowing()
	if was ~= markerShows then Nav.arrow:Refresh() end
end
ns.RegisterEvent("SUPER_TRACKING_CHANGED", markerRecheck)
ns.RegisterEvent("USER_WAYPOINT_UPDATED", markerRecheck)

-- The marker the game draws in the world for its tracked waypoint, visible for the "invalid" state the game
-- gives it on Forever while nav.gameMarker is on; put back once it goes off (only what we raised).
local function lightMarker()
	local frame = _G.SuperTrackedFrame
	local invalid = Enum and Enum.NavigationState and Enum.NavigationState.Invalid
	if type(frame) ~= "table" or type(frame.SetTargetAlphaForState) ~= "function" or not invalid then return end
	local on = ns.Get("nav.gameMarker") and true or false
	if on and not markerLit then
		frame:SetTargetAlphaForState(invalid, 1)
		markerLit = true
	elseif not on and markerLit then
		frame:SetTargetAlphaForState(invalid, 0)
		markerLit = false
	end
end
Nav.LightMarker = lightMarker

function Bridges:OnTarget(target)
	sync(target, false)
end

function Bridges:Refresh()
	local own = ns.Get("nav.blizzardWaypoint")
	local trail = not own and ns.Get("nav.worldTrail") and ns.Get("nav.worldTrailWaypoint")
	local marker = ns.Get("nav.gameMarker")
	local wantsArrow = ns.Get("nav.useTomTomArrow") and ns.Get("nav.tomtom") and tomtom()
	if not (wantsArrow or own or trail or marker or tomtomGuides or blizzardSet or wuiSet or questSet or selfQuest ~= nil or pinWritten) then
		return
	end
	sync(Nav.GetTarget(), true)
end

-- Only the settings these bridges read trigger a resync, so dragging the
-- arrow or changing its scale never churns TomTom's waypoint list.
local tracked = { tomtom = true, useTomTomArrow = true, worldPins = true, minimapPins = true, blizzardWaypoint = true, arrowToFollower = true, worldTrail = true, worldTrailWaypoint = true,
	gameMarker = true, followBlizzard = true }
local seen = {}

function Bridges:OnSettings()
	local changed = false
	for key in pairs(tracked) do
		local v = ns.Get("nav." .. key) and true or false
		if seen[key] ~= v then
			seen[key] = v
			changed = true
		end
	end
	if changed then
		lightMarker()
		self:OnTarget(Nav.GetTarget())
	end
end

Nav.RegisterModule(Bridges)
-- The marker's frame comes with Blizzard's own addon for it, which may load after Polestar.
ns.OnLogin(lightMarker)
ns.RegisterEvent("ADDON_LOADED", function(_, name)
	if name == "Blizzard_QuestNavigation" then lightMarker() end
end)
ns.On("POLESTAR_HIDDEN", function() Bridges:OnTarget(Nav.GetTarget()) end)

-- A new plan or the next leg: Waypoint UI's pin moves to the new stop (#1741),
-- and so does TomTom's waypoint while TomTom's arrow guides (#1834). The
-- game's plain pin, and TomTom's as a mere mirror, stay on the target.
local function onRoute() Bridges:Refresh() end
ns.On("ROUTE_CHANGED", onRoute)
ns.On("ROUTE_ADVANCED", onRoute)

-- A walking search can refuse the current leg between situation ticks. Take
-- back a bearing that was guiding there; never run the sampler to query it.
ns.On("NAV_ROUTE_GEOMETRY", function()
	if (tomtomGuides or wuiSet or questSet or (blizzardSet and blizzardTracked))
		and not Nav.CanDrawGroundApproach() then Bridges:Refresh() end
end)

-- Leaving the world (a logout or a reload) with a pin of Polestar's own up (the trail's, the marker's): the pin is
-- taken away and the quest the game tracked before it is tracked again, so the game is never left tracking it.
ns.RegisterEvent("PLAYER_LOGOUT", function()
	if not selfPin then return end
	if blizzardSet and ourPin() and C_Map and C_Map.ClearUserWaypoint then C_Map.ClearUserWaypoint() end
	blizzardSet = false
	if wuiSet then clearWaypointUI(waypointUI()) end
	if selfQuest ~= nil then restoreTracking() end
end)

-- At login: such a pin still in the game (the logout's clearing did not hold, or the game crashed) is taken
-- away, and the quest tracked before it put back; nothing else is touched. The target is then mirrored again: a
-- sync before this saw that pin as another's and stepped aside, and nothing else would ask again until the
-- target moves on.
ns.OnLogin(function()
	-- A pin already set this session is Polestar's own (its record follows it, sync above).
	if blizzardSet or wuiSet then return end
	local s = ns.CharState()
	local rec = s.trailPin
	s.trailPin = nil
	if type(rec) ~= "table" then return end
	if C_Map and C_Map.GetUserWaypoint and C_Map.ClearUserWaypoint and samePin(rec[1], rec[2], rec[3]) then
		C_Map.ClearUserWaypoint()
	end
	if rec[4] then
		selfQuest = rec[4]
		restoreTracking()
	end
	Bridges:OnTarget(Nav.GetTarget())
end)
