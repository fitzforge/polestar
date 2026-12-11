-- Death helper: as a ghost, compare running back to the corpse with
-- resurrecting at the nearest Spirit Healer (spawns from Data.lua), point
-- the arrow at the faster choice and say why in one line. The arrow is held
-- there (Nav.Hold) until you are alive: a step change, the guide's next
-- waypoint, a point picked by hand or another addon's never takes it away
-- (#1382); a nearer Spirit Healer the advice names takes it over (#3610).
-- A point picked before dying (a map click, /way, another addon's)
-- comes back once alive, if the guide is still on the same step. The arrow's
-- route to either is planned like any target (Nav/Travel.lua walks a ghost
-- there on foot), the corpse on the floor the character died on (a basement
-- or a cave below the ground at its point, #2106), and it shows even while
-- the guide window is hidden with the arrow (Nav.HiddenWithGuide).
--
-- Cost of each choice in seconds: the run (ghost run speed) and, for the
-- Spirit Healer, resurrection sickness. That is the length the game last gave
-- this character at its level (read from the debuff once it is on them),
-- else Forever's current rule: none through level 10, then ten minutes
-- (#390; Classic's one minute per level above 10 is not what Forever gives).
-- A choice only flips when the other one is clearly better, so the arrow
-- does not flicker.
--
--   Polestar.QoL.GetDeathAdvice() -> { choice = "corpse"|"healer"|"inside", corpseYards, healerYards,
--                                      corpseSeconds, healerSeconds, sickness, note, via,
--                                      reached (within resurrect range of the corpse) } | nil
--
-- Died in a dungeon or raid and released outside it, the corpse is on no map
-- the client answers for: the instance's entrance (the Codex) stands for it,
-- and the run back in is the advice however long it is: a corpse inside an
-- instance is never weighed against the Spirit Healer. Where that entrance is
-- not known (one of Forever's own dungeons the Codex has no entrance for, or
-- Lookup off with the Codex not loaded), the advice says the corpse is inside
-- that instance and to run back in through its entrance, and the arrow shows
-- nothing (Nav.HoldNothing) until the character is alive again.
--
-- A corpse where the character died is held with the height of the floor they
-- died on (Walk's tracked floor, Nav/Walk.lua Walk.Floor; none while it was not
-- known), so the walk back ends on it: a corpse in a cave (the Fargodeep Mine,
-- the Coldridge troll cave), not the ground above it.
--
-- A step that needs an NPC only the dead see (the Codex's ghostOnly: Gaeriyan of
-- Meet at the Grave, Franclorn Forgewright) takes the arrow from the corpse while
-- its accept or hand-in is open: the ghost is there to talk to them, and the
-- corpse waits on the map (#4705). Done, the arrow goes back to the corpse or the
-- Spirit Healer. Only the live step's own goals count, so no other step takes
-- the arrow off the corpse (#1382), and only an NPC on the ghost's continent: a
-- ghost cannot get to another. While it is held, the corpse-or-healer choice
-- behind it moves nothing, and the note is said once for each such NPC. With
-- Lookup off and the Codex not loaded (as for an entrance), no NPC is known to
-- be one and the arrow stays on the corpse.
--
-- Within the game's resurrect range of the corpse (about 40 yards) the run is
-- over where the ghost stands, though the walk to the corpse's own spot be
-- long (around tree roots, #3013): the arrow rests as arrived, saying you can
-- resurrect here, and the line is said once. Not for a corpse inside a
-- dungeon (the run is to its entrance), nor while the arrow goes to an NPC
-- only the dead see.
--
-- Client: UnitIsGhost, C_DeathInfo.GetCorpseMapPosition, GetUnitSpeed,
-- C_UnitAuras.GetPlayerAuraBySpellID (AuraData.duration), IsInInstance,
-- GetInstanceInfo (through Compat, and its name) (Forever API docs).

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL
local readable = ns.Compat.Readable

local type, sqrt, floor, format = type, math.sqrt, math.floor, string.format

local Death = {}
QoL.Death = Death

local RUN_SPEED = 7
local HYSTERESIS = 5      -- seconds the other choice must win by to flip
local INTERVAL = 1
local LAYER = "qol.death"
local RESURRECT_RANGE = 40 -- yards a ghost may retrieve its corpse from (about; #3013)
local REACHED_LEAVE = RESURRECT_RANGE + 5 -- once there, the run is taken up again only this far out

local SICKNESS_SPELL = 15007 -- Resurrection Sickness
local SICKNESS = 600         -- Forever, from level 11 on

-- Resurrection sickness in seconds at a level. `seen` is the debuff the game
-- last gave ({ level, seconds }); it wins at that level.
function Death.Sickness(level, seen)
	level = level or 1
	if type(seen) == "table" and seen.level == level and type(seen.seconds) == "number" then return seen.seconds end
	if level <= 10 then return 0 end
	return SICKNESS
end

-- The debuff's full length while it is on the player, kept per character
-- with the level it came at.
local function readSickness()
	local A = C_UnitAuras
	if not (A and A.GetPlayerAuraBySpellID) then return end
	local ok, aura = pcall(A.GetPlayerAuraBySpellID, SICKNESS_SPELL)
	local seconds = ok and type(aura) == "table" and readable(aura.duration)
	if type(seconds) ~= "number" or seconds <= 0 then return end
	local info = ns.Compat.GetPlayerInfo and ns.Compat.GetPlayerInfo()
	local level = info and info.level
	if not level then return end
	QoL.State().resSickness = { level = level, seconds = floor(seconds + 0.5) }
end
Death.ReadSickness = readSickness

-- Nearest Spirit Healer on continent c: c, wx, wy, map, x, y, yards.
local liveCache = {}
function Death.NearestHealer(c, px, py)
	local best, bestD
	local list = QoL.data.spiritHealers
	local C = ns.Compat
	for i = 1, #list do
		local h = list[i]
		local hc, hx, hy = h[1], h[2], h[3]
		if not hc then
			-- Live-frame point: placed through the client once.
			local w = liveCache[h]
			if w == nil then
				local cc, wx, wy = C.MapToWorld(h[4], h[5], h[6])
				w = cc and { cc, wx, wy } or false
				liveCache[h] = w
			end
			if w then hc, hx, hy = w[1], w[2], w[3] end
		end
		if hc == c then
			local dx, dy = hx - px, hy - py
			local d = dx * dx + dy * dy
			if not bestD or d < bestD then best, bestD = h, d end
		end
	end
	if not best then return nil end
	local hc, hx, hy = best[1], best[2], best[3]
	if not hc then
		local w = liveCache[best]
		hc, hx, hy = w[1], w[2], w[3]
	end
	return hc, hx, hy, best[4], best[5], best[6], sqrt(bestD)
end

local function isGhost()
	return readable(UnitIsGhost and UnitIsGhost("player")) and true or false
end

local function runSpeed()
	if GetUnitSpeed then
		local _, run = GetUnitSpeed("player")
		run = readable(run)
		if run and run > 0 then return run end
	end
	return RUN_SPEED
end

-- Corpse in world yards: c, wx, wy, map, x, y (live percent on the zone that
-- holds it). The client answers on the player's map, off its edge when the
-- ghost is in the next zone (#270), so the point is moved onto the zone under
-- it on the continent map; the player's map when that finds none.
local function corpse()
	local C = ns.Compat
	local map = C.GetPlayerMapPosition and C.GetPlayerMapPosition()
	if not (map and C_DeathInfo and C_DeathInfo.GetCorpseMapPosition) then return nil end
	local pos = C_DeathInfo.GetCorpseMapPosition(map)
	if not pos then return nil end
	local x, y
	if pos.GetXY then x, y = pos:GetXY() else x, y = pos.x, pos.y end
	x, y = readable(x), readable(y)
	if not (x and y) or (x == 0 and y == 0) then return nil end
	local c, wx, wy = C.MapToWorld(map, x * 100, y * 100)
	if not c then return nil end
	local J = ns.Nav and ns.Nav.journey
	local cont = J and C.GetContinentMap(map)
	if cont then
		local kx, ky = C.WorldToMap(c, wx, wy, cont)
		local zm, zx, zy
		if kx then zm, zx, zy = J.ZonePoint(cont, kx, ky) end
		if zm then return c, wx, wy, zm, zx, zy end
	end
	return c, wx, wy, map, x * 100, y * 100
end

-- The entrance of the dungeon or raid with instance map `map` (the Codex's
-- instance record, Lookup's pack: read only while it is loaded or Lookup is
-- on): map, x, y, name; nil when unknown. Found once per instance.
local entrances = {}
function Death.EntranceOf(map)
	if not map then return nil end
	local hit = entrances[map]
	if hit == nil then
		local X = ns.Codex
		if not (X and X.Each and X.Instance) then return nil end
		if not (X.IsLoaded and X.IsLoaded()) and not (ns.Get("lookup.enabled") and X.Load and X.Load()) then return nil end
		hit = false
		X.Each("instance", function(key)
			local rec = not hit and X.Instance(key)
			if rec and rec.map == map and type(rec.entrance) == "table" then hit = rec end
		end)
		entrances[map] = hit
	end
	if not hit then return nil end
	local e = hit.entrance
	return e.map, e.x, e.y, hit.name
end

-- Where the character died, when in a dungeon or raid (QoL.State().diedIn =
-- { map, name }), kept until alive: once released outside, the corpse is on
-- no map the client answers for, so the run back is to the instance's
-- entrance. The name is the client's, for when the entrance is not known.
-- And the floor it died on (QoL.State().diedAt = { c, wx, wy, z }: Walk.Floor,
-- the client's height, else the floor the arrow followed): a corpse in a
-- basement or cave lies below the ground at its point, and without its
-- floor the way back ended on the hill above it (#2106).
local function noteDeathPlace()
	local C = ns.Compat
	local inside, kind = C.IsInInstance()
	local map = inside and (kind == "party" or kind == "raid") and C.GetInstanceMapID and C.GetInstanceMapID() or nil
	local state = QoL.State()
	local name = map and GetInstanceInfo and readable((GetInstanceInfo())) or nil
	state.diedIn = map and { map = map, name = type(name) == "string" and name ~= "" and name or nil } or nil
	local pc, px, py = C.GetPlayerWorldPosition()
	local W = ns.Nav and ns.Nav.walk
	local z = pc and W and W.Floor and W.Floor(pc, px, py)
	state.diedAt = type(z) == "number" and { c = pc, wx = px, wy = py, z = z } or nil
end

-- The floor under a corpse at (c, wx, wy): the one the character died on,
-- when the corpse lies where it died (within CORPSE_YARDS); else nil.
local CORPSE_YARDS = 10
local function corpseFloor(c, wx, wy)
	local at = QoL.State().diedAt
	if type(at) ~= "table" or at.c ~= c or type(at.z) ~= "number" or not (wx and wy and at.wx and at.wy) then return nil end
	if (wx - at.wx) ^ 2 + (wy - at.wy) ^ 2 > CORPSE_YARDS * CORPSE_YARDS then return nil end
	return at.z
end

---------------------------------------------------------------------------
-- Advice
---------------------------------------------------------------------------

local advice = {}
local current          -- "corpse" | "healer" | nil
local mine             -- the Nav target we hold
local heldGhost        -- the goal at a ghost-only NPC the arrow is held on instead ("step:row:npc"), nil when on the corpse or the Spirit Healer
local heldNpc          -- that NPC: its note is not said again for its next goal
local heldX, heldY     -- the Spirit Healer it holds (world yards): a nearer one the advice names moves it (#3610)
local ticker
local noted = false
local reached = false      -- the ghost is within resurrect range of the corpse (#3013)
local heldReached = false  -- the corpse the arrow holds is one the ghost is within reach of

-- Pure decision, for tests and the tick: choice, corpseSeconds, healerSeconds, sickness.
-- `seen` as for Death.Sickness.
function Death.Decide(corpseYards, healerYards, speed, level, previous, seen)
	speed = speed and speed > 0 and speed or RUN_SPEED
	local sickness = Death.Sickness(level, seen)
	local cs = corpseYards and corpseYards / speed or nil
	local hs = healerYards and (healerYards / speed + sickness) or nil
	if not cs and not hs then return nil end
	if not hs then return "corpse", cs, hs, sickness end
	if not cs then return "healer", cs, hs, sickness end
	local choice = cs <= hs and "corpse" or "healer"
	if previous and previous ~= choice and math.abs(cs - hs) < HYSTERESIS then choice = previous end
	return choice, cs, hs, sickness
end

local function noteFor(a)
	local D = ns.FormatDistance
	if a.choice == "corpse" then
		-- The run's time, "about": the sign the chat's font draws (Theme.Approx).
		local chat = DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.GetFont and DEFAULT_CHAT_FRAME:GetFont()
		local run = ns.Theme.Approx(chat or STANDARD_TEXT_FONT) .. QoL.Duration(a.corpseSeconds)
		-- Died in a dungeon: the run is to its entrance, the corpse inside.
		if a.via then
			return format(L["Run back to %s, your corpse is inside: %s (%s)."], a.via, D(a.corpseYards), run)
		end
		if a.healerYards and a.sickness > 0 then
			return format(L["Run back to your corpse: %s (%s). The Spirit Healer costs %s of resurrection sickness."],
				D(a.corpseYards), run, QoL.Duration(a.sickness))
		end
		return format(L["Run back to your corpse: %s (%s)."], D(a.corpseYards), run)
	end
	if a.sickness == 0 then
		return format(L["Resurrect at the Spirit Healer (%s): no resurrection sickness at your level."], D(a.healerYards))
	end
	if a.corpseYards then
		return format(L["Resurrect at the Spirit Healer (%s): your corpse is %s away, longer than %s of sickness."],
			D(a.healerYards), D(a.corpseYards), QoL.Duration(a.sickness))
	end
	return format(L["Resurrect at the Spirit Healer (%s)."], D(a.healerYards))
end

-- Whether the Codex marks the NPC seen only by the dead: read only while it is
-- loaded or Lookup is on, as for Death.EntranceOf.
local function seenOnlyByDead(id)
	local C = ns.Codex
	if not (C and C.Npc) then return false end
	if not (C.IsLoaded and C.IsLoaded()) and not (ns.Get("lookup.enabled") and C.Load and C.Load()) then return false end
	local npc = C.Npc(id)
	return npc and npc.ghostOnly and true or false
end

-- The open accept or hand-in of the current step at an NPC only the dead see, as
-- its goal's row in the step's view, and its key ("step:row:npc"): nil when
-- there is none. One on another continent than the ghost's (`pc`) is out of its
-- reach.
local function ghostGoal(pc)
	local E = ns.Engine
	local step = E and E.GetStepIndex and E.GetStepIndex()
	if not (step and E.GetStepView) then return nil end
	local view = E.GetStepView(step, true)
	if not (view and view.status == "current") then return nil end
	for _, g in ipairs(view.goals) do
		if (g.t == "accept" or g.t == "turnin") and (g.status == "active" or g.status == "pending")
			and g.npc and g.map and g.x and g.y
			and seenOnlyByDead(g.npc) and ns.Compat.MapToWorld(g.map, g.x, g.y, g.f) == pc then
			return g, step .. ":" .. g.index .. ":" .. g.npc
		end
	end
	return nil
end

local function point(a)
	local Nav = ns.Nav
	if not (Nav and Nav.Hold) then return end
	local gg, key = a.ghost, a.ghostKey
	-- The same goal still held: the choice behind it may swap, the point stays.
	if mine and key and key == heldGhost then current = a.choice; return end
	if mine and a.choice == current and key == heldGhost and a.reached == heldReached
		and (a.choice ~= "healer" or (heldX == a.healerWX and heldY == a.healerWY)) then return end
	local C = ns.Compat
	heldGhost, heldNpc, heldReached = nil, nil, false
	if gg then
		mine = Nav.Hold(gg.map, gg.x, gg.y, gg.text, gg.f, gg.z)
		if mine then
			heldGhost, heldNpc = key, gg.npc
			heldX, heldY = nil, nil
			current = a.choice
			return
		end
	end
	if a.choice == "corpse" then
		-- Within reach (#3013): anywhere in the range is the end of the run, with no floor to be on.
		if a.reached then
			mine = Nav.Hold(a.corpseMap, a.corpseX, a.corpseY, L["You can resurrect here"], nil, nil, RESURRECT_RANGE)
			heldReached = mine and true or false
		else
			mine = Nav.Hold(a.corpseMap, a.corpseX, a.corpseY, a.via and format(L["%s (your corpse is inside)"], a.via) or L["Your corpse"], nil, a.corpseZ)
		end
	else
		-- Live percent on the healer's own map; Era frame if the client cannot convert.
		local x, y = C.WorldToMap(a.healerC, a.healerWX, a.healerWY, a.healerMap)
		if x then
			mine = Nav.Hold(a.healerMap, x, y, L["Spirit Healer"])
		else
			mine = Nav.Hold(a.healerMap, a.healerEX, a.healerEY, L["Spirit Healer"], "e")
		end
	end
	heldX, heldY = a.choice == "healer" and a.healerWX or nil, a.choice == "healer" and a.healerWY or nil
	current = a.choice
end

local function tint(name)
	local T = ns.Theme
	if T and T.Color then
		local r, g, b = T.Color(name)
		return { r, g, b, 1 }
	end
end

local pinned = {}
local function pins(a)
	local P = ns.Pins
	if not (P and P.SetLayer) then return end
	if pinned.choice == a.choice and pinned.hx == a.healerWX and pinned.cx == a.corpseWX then return end
	pinned.choice, pinned.hx, pinned.cx = a.choice, a.healerWX, a.corpseWX
	local list = {}
	if a.healerC then
		list[#list + 1] = { c = a.healerC, wx = a.healerWX, wy = a.healerWY, icon = "map:ankh", size = 18, color = tint("npc"),
			tooltip = L["Spirit Healer"], priority = a.choice == "healer" and 2 or 1 }
	end
	if a.corpseC then
		list[#list + 1] = { c = a.corpseC, wx = a.corpseWX, wy = a.corpseWY, icon = "map:corpse", size = 18, color = tint("object"),
			tooltip = a.via and format(L["%s (your corpse is inside)"], a.via) or L["Your corpse"], priority = a.choice == "corpse" and 2 or 1 }
	end
	P.SetLayer(LAYER, list, { world = true, minimap = true, edge = true })
end

-- The corpse in a dungeon or raid whose entrance is not known (`name`, the
-- client's), or on another continent: the run back into it, said once; no
-- arrow (Nav.HoldNothing: nothing points at a place nobody knows, and the
-- guide's own target, which would lead the ghost away, waits under the hold)
-- and no Spirit Healer.
local function insideAdvice(name)
	for k in pairs(advice) do advice[k] = nil end
	advice.choice, advice.via = "inside", name
	advice.note = format(L["Your corpse is inside %s: run back in through its entrance."], name)
	local changed = current ~= "inside"
	heldGhost, heldNpc = nil, nil
	local Nav = ns.Nav
	if (changed or not mine) and Nav and Nav.HoldNothing then mine = Nav.HoldNothing() end
	if ns.Pins and ns.Pins.ClearLayer then ns.Pins.ClearLayer(LAYER) end
	pinned.choice, pinned.hx, pinned.cx = nil, nil, nil
	current = "inside"
	if not noted or changed then
		noted = true
		ns.Print(advice.note)
	end
	return advice
end

function Death.Update()
	if not (QoL.On("deathHelper") and isGhost()) then return nil end
	local C = ns.Compat
	local pc, px, py = C.GetPlayerWorldPosition()
	if not pc then return nil end
	local cc, cwx, cwy, cmap, cx, cy = corpse()
	-- Released outside the dungeon or raid the character died in: its
	-- entrance stands for the corpse; with none known, the run back into it.
	local died, via = QoL.State().diedIn, nil
	if not cc and type(died) == "table" and not C.IsInInstance() then
		local em, ex, ey, name = Death.EntranceOf(died.map)
		local ec, ewx, ewy
		if em then ec, ewx, ewy = C.MapToWorld(em, ex, ey) end
		if not ec then return insideAdvice(died.name or name or L["the dungeon"]) end
		cc, cwx, cwy, cmap, cx, cy, via = ec, ewx, ewy, em, ex, ey, name or L["the dungeon"]
	end
	local corpseYards
	if cc == pc then corpseYards = sqrt((cwx - px) ^ 2 + (cwy - py) ^ 2) end
	-- A corpse inside a dungeon or raid: the way back in, whatever it costs; never the Spirit Healer.
	if via and not corpseYards then return insideAdvice(via) end
	local hc, hwx, hwy, hmap, hx, hy, healerYards
	if not via then hc, hwx, hwy, hmap, hx, hy, healerYards = Death.NearestHealer(pc, px, py) end
	local info = C.GetPlayerInfo and C.GetPlayerInfo()
	local choice, cs, hs, sickness = Death.Decide(corpseYards, healerYards, runSpeed(), info and info.level, current,
		QoL.State().resSickness)
	if not choice then return nil end
	advice.choice, advice.sickness = choice, sickness
	advice.corpseYards, advice.corpseSeconds = corpseYards, cs
	advice.healerYards, advice.healerSeconds = healerYards, hs
	advice.corpseC, advice.corpseWX, advice.corpseWY = corpseYards and cc, cwx, cwy
	advice.corpseMap, advice.corpseX, advice.corpseY, advice.via = cmap, cx, cy, via
	advice.corpseZ = not via and cc and corpseFloor(cc, cwx, cwy) or nil
	advice.healerC, advice.healerWX, advice.healerWY = hc, hwx, hwy
	advice.healerMap, advice.healerEX, advice.healerEY = hmap, hx, hy
	advice.ghost, advice.ghostKey = ghostGoal(pc)
	-- Within the game's resurrect range of the corpse (#3013): the run is over where the ghost stands, though
	-- the walk to the corpse's own spot be long. Left only from REACHED_LEAVE out, so the arrow does not
	-- flicker at the edge of the range.
	reached = choice == "corpse" and via == nil and not advice.ghost and corpseYards ~= nil
		and (reached and corpseYards <= REACHED_LEAVE or corpseYards <= RESURRECT_RANGE) or false
	advice.reached = reached
	advice.note = reached and L["You can resurrect here."]
		or advice.ghost
		and format(L["%s is seen only by the dead: the arrow leads there first. Your corpse is marked on the map."], advice.ghost.npcName or advice.ghost.subject or L["NPC"])
		or noteFor(advice)
	local npc = advice.ghost and advice.ghost.npc or nil
	local changed = npc ~= heldNpc or (not npc and (choice ~= current or reached ~= heldReached))
	point(advice)
	pins(advice)
	if not noted or changed then
		noted = true
		ns.Print(advice.note)
	end
	return advice
end

function QoL.GetDeathAdvice()
	if not (QoL.On("deathHelper") and isGhost() and current) then return nil end
	return advice
end

local function release()
	if ticker then
		ticker:Cancel()
		ticker = nil
	end
	local Nav = ns.Nav
	-- What the arrow guided to underneath (the guide's step, or a point picked
	-- before dying on the same step) shows again.
	if mine and Nav and Nav.Unhold then Nav.Unhold() end
	mine, current, noted, heldX, heldY, heldGhost, heldNpc = nil, nil, false, nil, nil, nil, nil
	reached, heldReached = false, false
	if ns.Pins and ns.Pins.ClearLayer then ns.Pins.ClearLayer(LAYER) end
	pinned.choice, pinned.hx, pinned.cx = nil, nil, nil
end

local function check()
	if QoL.On("deathHelper") and isGhost() then
		if not ticker and C_Timer and C_Timer.NewTicker then ticker = ns.NewTicker(INTERVAL, Death.Update) end
		Death.Update()
	elseif ticker or mine then
		release()
	end
end
Death.Check = check

-- Back from the Spirit Healer (or a /reload while sick): note the debuff's
-- length, again a second later in case it lands after the event.
local function alive()
	check()
	if not isGhost() and not readable(UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) then
		local state = QoL.State()
		state.diedIn, state.diedAt = nil, nil
	end
	if not QoL.On("deathHelper") or isGhost() then return end
	readSickness()
	if C_Timer and C_Timer.After then ns.After(1, readSickness) end
end

ns.RegisterEvent("PLAYER_DEAD", noteDeathPlace)

ns.RegisterEvent("PLAYER_DEAD", check)
ns.RegisterEvent("PLAYER_ALIVE", check)
ns.RegisterEvent("PLAYER_UNGHOST", alive)
ns.RegisterEvent("PLAYER_ENTERING_WORLD", alive)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.deathHelper" or path == "qol" or path == "" then check() end
end)
