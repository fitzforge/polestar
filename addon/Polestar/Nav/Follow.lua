-- Nav/Follow.lua: the arrow's path follower.
--
-- Given a path (points xs[i], ys[i], heights zs[i] (false where unknown) and
-- left[i], the yards from point i to the path's end) and the player's place,
-- it says how far along the path the player is and where the arrow points.
-- It knows nothing of where the path came from: today the walking engine's
-- searched path (Nav/Walk.lua), later any polyline a guide leg carries.
--
-- Progress is the player's projection onto the path: the nearest point on a
-- segment from the current one to WINDOW yards further along. A point the
-- player walks past to one side counts as passed, so approaching the path at
-- an angle or walking beside a road never holds the arrow on a node. Two
-- guards keep it honest:
--   - it never moves forward past a blocking point the player has not come
--     within REACH yards of: a point where the floor changes (a ramp, stairs,
--     a lift's landing) and every point after `stop` (a split walk's
--     chokepoint: a gate, a door, a bridge end). Outdoors (`hill`) a floor
--     change once come within REACH of stays passed for the path (S.reached):
--     a player who walked by a dip at its edge, on toward the aim beyond it,
--     was held behind it for good once past REACH, the arrow at their feet
--     (0.4.0, the border sweep, #1543);
--   - a later segment takes over only when it is HYST yards nearer than the
--     current one, so the two sides of a hairpin don't swap back and forth;
--     but once the player comes within REACH of the corridor's last aim (a
--     point on the path ahead, within AHEAD of the projection), the segments
--     up to the aim's own take over at once: in a switchback of points 4 yd
--     apart the player walked to the aim on its far side while their place
--     stayed before it, and the arrow kept aiming at the spot they stood on
--     (0.4.0, the border sweep, #1543).
--
-- Another floor: a point more than FLOOR_STEP yards above or below. With
-- `hill` (the caller passes it outdoors) it must also be steeper than
-- FLOOR_GRADE yards up or down per yard across from the point it is measured
-- against (0.3.7, Fitz in Desolace: "it gets stuck on a point and fixates on
-- it"). The paths are corners joined by long straight pieces (baked legs,
-- the router's straightened lines), and a hillside between two corners 100
-- yd apart and 10 yd lower held the arrow on the first until the player came
-- within REACH of it: cutting it by more than 5 yd left the arrow pointing
-- back. 70% of the baked legs had such a corner, 14,244 of the rule's 14,588
-- floors were slopes. A drop, a lift, a climb and a floor straight overhead
-- are steeper than 45° and still stop it. Indoors the same 45° holds (0.3.8:
-- a gentle slope in a tunnel, a mine or a city's ramps held the arrow on
-- its corner as a hillside did outdoors) except where the path doubles
-- back over itself (Follow.Mark: a spiral stair, a switchback, the
-- Undercity's rings over rings): there any 6 yd is a floor, as before,
-- because the player's place on the path is found across, and only the
-- floor rule keeps it from jumping to the part above or below.
--
-- A late path (Follow.Catch): a search asked when the player strayed lands
-- seconds later, from where they stood then. Walking on, they are past its
-- first corners, and down a slope those are floors by the rule above, so
-- the arrow held behind them, the player strayed again, and the next late
-- path did the same: it pointed back until they stopped (0.3.7, Fitz walking
-- down a steep slope). The caller catches the follower up to the player's
-- place on such a path: the corners walked past while it was searched do not
-- hold it.
--
-- The aim is the furthest point along the path ahead of the projection that
-- is within RADIUS yards of the player and AHEAD yards along the path, and
-- whose way there keeps every path point within PAD yards of the line from
-- the projection to it. It may fall between points, so it slides along the
-- path as the player moves instead of jumping from node to node. A road's
-- wiggles stay inside the corridor; a real corner (the path turning more than
-- TURN degrees away from the line to the aim, as at a street corner or a
-- switchback) stops it at the corner, cutting inside by CORNER_PAD at most,
-- and it comes round the corner as the player does. It never passes `stop`, nor a
-- point on another floor, nor a floor change that ends the player's own segment
-- before they come within REACH of it. `stop` may fall between two points (a point plus the
-- share of the way to the next): the aim then slides on to that spot. When no
-- path point ahead is within RADIUS (the player has wandered off), it points back
-- to the path LEAD yards ahead of the projection, never at a point behind.
--
-- Joining the road: a path searched from where the player stands runs to the
-- nearest point of a road and turns along it (the router prices roads
-- cheaper), and that turn is a cost, not a place to go. With `join` (yards;
-- the caller passes it outdoors only), the first turn within `join` yards of
-- the path's start is not a corner: the arrow aims on along the road past it,
-- so the player merges at an angle. Later turns, `stop` and floor changes
-- still hold.
--
-- Beside the path in open ground (Fitz, 0.3.4, running up a hillside in
-- Tirisfal parallel to the path and 30-40 yd from it: the arrow pointed 90°
-- back to it while the target lay ahead; a path searched again from there
-- ran 40 yd straight across to the road first, and RADIUS held the aim on
-- that piece, so `join` could not cut it): with `sight` (the caller passes it
-- outdoors only, with the floor under the player known), a player more than
-- BODY and at most OPEN yards off the path, or within `join` yards of its
-- start, aims at the furthest point along it, up to SIGHT_AHEAD yards past the
-- projection, that sight(px, py, x, y, z)
-- says they can walk to in a straight line (the walking grid's line check,
-- Path.Sight: no wall, cliff, water, indoor ground or hostile town on the
-- way), never past `stop` nor onto another floor. The candidates go from the
-- furthest in, ever closer together (SIGHT_GAP, or a third of the way to the
-- last one tried), with the first point ahead last, so a check costs about ten
-- line reads at most and one in open ground; it is looked for again only
-- after the player moves SIGHT_MOVE yards. The aim may be a point, or the
-- one SIGHT_AHEAD along a long straight piece (it slides with the player).
-- Where no such point is in sight (a cliff, a river, a building's walls) the
-- aim is the corridor's, as above: tight. S.sighted says a point ahead is in
-- sight; the caller asks for no new path while it is true (Nav/Walk.lua's STRAY).
-- The aim never runs back along the path (0.3.5, the walk out of Goldshire on
-- the real maps): a point found in sight stays the aim until the player passes
-- it, a further one is found, or they have moved SIGHT_HOLD yards without
-- seeing it again (the walking grid closes a step at a lamp post or a fence
-- post between two looks), and within BODY yards of the path (on the road's
-- join) the corridor's aim wins whenever it lies further along than the one in
-- sight (there the corridor runs along the path itself; beside the path it is
-- not checked for walls, so the point in sight stands). A point held ahead
-- keeps the arrow until the player comes within SIGHT_NEAR (not BODY) yards
-- of the path, and nearer still stays the aim, not looked for again, while it
-- lies further along than the corridor's (0.3.6: a player following it back
-- toward the path crossed BODY back and forth, and the arrow flipped between
-- the two aims at every crossing).
--
-- On the path, the same look ahead (0.3.8, Fitz: "set the arrow's point
-- further away from the player", a few corners on, not far toward the goal):
-- walking on the path in open ground, the aim is the furthest point up to
-- LOOK_AHEAD yards along it that the player can walk to in a straight line,
-- when that lies further along than the corridor's aim (RADIUS from the
-- player, stopped at a real corner). On a straight it runs past RADIUS, and
-- it is a point the line check has cleared, where the corridor's aim is not
-- checked: on the 0.3.7 recordings, with the smoothing below, the aim crossed
-- a wall on 33.7% of the time the grid could tell, against 34.3% before, and
-- the arrow swung over 30° in a second 3% less often. The last LOOK_AHEAD
-- yards before the path's end keep the corridor's aim, which runs into the
-- goal, and where nothing further is in sight (walls, cliffs, indoors) the
-- corridor's aim stands, as before. It is the same look as beside the path,
-- run only after the player moves SIGHT_MOVE yards: a few line reads per look,
-- none between. On the path a point held further along (found beside it or
-- on the way onto the road, up to SIGHT_AHEAD on) stays until it is passed or
-- a further one is found: a look up to LOOK_AHEAD cannot see it again, so not
-- seeing it is no reason to drop it for a nearer one.
--
-- Smoothing (0.3.8, Fitz: "that first waypoint shouldn't make 90° bends"):
-- a searched path runs through the walking grid's cells, so a way at a slant
-- across them steps sideways every few cells, and one searched from the
-- player turns onto the road at a right angle a few yards on. Once, when the
-- path is taken (Nav/Walk.lua), every point a straight line the player can
-- walk skips is dropped: from each point kept, the furthest later one within
-- SMOOTH_SPAN yards, not past a point that must stay, that sight says is in
-- reach from it in a straight line. Points that stay: the first, the last, one
-- on another floor than a neighbour (the floor rule above) and, on a baked
-- leg, either end of a jump, a drop, a climb or a lift. Candidates go from the
-- furthest in, each SMOOTH_STEP of the way nearer, so a blocked stretch costs
-- a handful of line reads and a path some tens, once, and never more than
-- SMOOTH_READS (a long path's far end keeps its corners); a line the grid
-- cannot answer (a cluster not decoded) keeps the corner.
--
--   Follow.Smooth(xs, ys, zs, n, sight, hill, moves, at) -> n
--     the path's points compacted in place (the rest set to nil); sight(x1,
--     y1, x2, y2, z2, z1) is the line check from a point at height z1; moves
--     (optional) the leg's move per segment, point j's way in moves[at + j - 2]
--   Follow.Reset(S)                    a fresh path: S.idx = 2 (the first segment's end)
--   Follow.Mark(xs, ys, zs, left, n, S) a fresh path's doubled-back points into S.dbl
--     (reused): point i is marked when another part of the path within DBL_ALONG
--     yards along it lies within DBL_ACROSS yards across and more than
--     FLOOR_STEP above or below, further along than across (along - across over
--     DBL_ACROSS: the path went away and came back). Indoors (no `hill`) a
--     marked point keeps the strict floor rule, every other point 45°.
--   Follow.Catch(xs, ys, zs, left, n, S, px, py, upto, within, stop, z) -> caught
--     after Reset, for a path searched from a place `upto` yards from the
--     player: the projection starts at the player's place on it, the nearest
--     point within `upto` + WINDOW yards along and `within` yards of them,
--     never past `stop`; with `z` (their floor, when known) only a place
--     within CATCH_DZ yards of it. False (left as Reset left it) when none.
--   Follow.Step(xs, ys, zs, left, n, S, px, py, stop, join, sight, hill, reach) -> ax, ay | nil
--     the point to aim at; nil once the player is within REACH of the last
--     point (from there: straight at the goal). Indoors (no `hill`) with S.dbl
--     from Follow.Mark, 45° except at its marked points. With `reach` (a line
--     check reach(x1, y1, x2, y2, z1), z1 the path's height at the player's
--     place on it), the corridor's aim past the next point is one the player
--     can walk to in a straight line. Sets, in S (the caller's table,
--     reused, so it is allocation-free):
--       S.idx     the end point of the segment the player projects onto
--       S.along   yards along the path from its start to the projection
--       S.left    yards along the path from the projection to its end
--       S.off     yards from the player to the projection (off the path)
--       S.sighted the aim is a point in sight beside the path (open ground)
--       S.aimAlong that point's yards along the path from its start (nil for
--                 any other aim): the caller's yards left go the way the
--                 arrow points, to it and then along the path

local ADDON, ns = ...
local Nav = ns.Nav

local sqrt, abs, huge, floor = math.sqrt, math.abs, math.huge, math.floor

local Follow = {}
Nav.follow = Follow

local REACH = 5        -- yards: a blocking point, or the last one, is reached
local WINDOW = 60      -- yards along the path the projection may look ahead
local HYST = 4         -- yards: a later segment must be this much nearer to take over
local ON = 1           -- yards: a player this near the point before a stop's spot stands on it (past it, for the stop rule)
local RADIUS = 35      -- yards from the player the aim may lie
local AHEAD = 45       -- yards along the path the aim may lie past the projection
local PAD = 20         -- yards: path points this close to the line to the aim lie on the way (a road's wiggles)
local CORNER_PAD = 10  -- yards: how far the aim may cut inside a real corner
local TURN = math.cos(math.rad(60)) -- a piece of SHORT yards or more turning further from the line to the aim is a real corner (a wiggle's way back is less)
local BODY = 15        -- yards beside the path the player may walk with the arrow pointing along it, not back to it
local LEAD = 10        -- yards along the path past the projection: the aim when the path is out of RADIUS
local FLOOR_STEP = 6   -- yards above or below: another floor (with `hill`, only when also steeper than FLOOR_GRADE)
local FLOOR_GRADE = 1  -- yards up or down per yard across (45°): steeper is another floor (a drop, a lift, a deck overhead), gentler a hillside
local CATCH_DZ = 10    -- yards: Follow.Catch's place on a late path lies this near the player's floor (the router's ZTOL)
local DBL_ACROSS, DBL_ALONG = 15, 80 -- yards: Follow.Mark's doubled-back test, across and along the path
local SHORT = 8        -- yards: pieces this short on both sides of a point are a road's zigzag, smoothed
local BISECT = 6       -- halvings when a corner cuts a segment short
local OPEN = 100       -- yards beside the path the player may run with the arrow aiming ahead by sight (open ground)
local SIGHT_AHEAD = 150 -- yards along the path past the projection the sight aim may lie
local SIGHT_GAP = 8    -- yards along the path between the closest sight candidates
local SIGHT_MOVE = 2   -- yards the player moves before the sight aim is looked for again
local REACH_MOVE = 1   -- yards the player or the corridor's aim moves before its reach is looked for again
local REACH_RELEASE = 6.5 -- yards: release a wall-clamped aim ~0.9 s before reaching it so curved corners ease smoothly before arrival
local SHUT_LOOKS = 4   -- looks running (REACH_MOVE yards apart) a point held in reach may be shut before the aim comes back from it (2 let posts in Goldshire swing it back)
local SIGHT_HOLD = 12  -- yards the player may move with the point last seen in sight held while it is not seen again
local SIGHT_NEAR = BODY - 5 -- yards beside the path: a point held in sight stays the sight aim until the player comes this near
local LOOK_AHEAD = 40  -- yards along the path the aim may lie ahead on it, at a point the player can walk to straight (open ground)
local SMOOTH_SPAN = 150 -- yards: the longest straightened line
local SMOOTH_STEP = 0.6 -- each next candidate lies this share of the way from the point kept to the last one tried
local SMOOTH_READS = 64 -- line reads one path's smoothing may make
local KEEP_MOVE = { [3] = true, [4] = true, [6] = true, [7] = true } -- a baked leg's jump, drop, climb, lift (Nav/Baked.lua)

Follow.RADIUS, Follow.AHEAD, Follow.PAD, Follow.REACH, Follow.OPEN = RADIUS, AHEAD, PAD, REACH, OPEN

function Follow.Reset(S)
	S.idx, S.along, S.left, S.off, S.sighted, S.aimAlong = 2, 0, nil, nil, false, nil
	S.sightAt, S.sightX, S.sightY, S.heldX, S.heldY = nil, nil, nil, nil, nil
	S.marked = false -- S.dbl is the last path's until Follow.Mark
	S.reached = 0 -- the furthest floor change come within REACH of, outdoors (blocked)
	S.aimSeg = nil -- the corridor's last aim's segment (Step)
	S.reachPX, S.reachHeld, S.reachShut = nil, nil, 0 -- reachBack's last look; the aim in reach held; looks it has been shut (Step)
end

-- Marks, into S.dbl (reused; true or false per point), the points where the
-- path doubles back over itself (see the API above). Each point is held
-- against the segments within DBL_ALONG yards along the path on either
-- side, so a path of a few hundred points costs a few thousand distance
-- checks, once, when it comes in. A point with no height is never marked.
function Follow.Mark(xs, ys, zs, left, n, S)
	local dbl = S.dbl
	if not dbl then
		dbl = {}
		S.dbl = dbl
	end
	for i = n + 1, #dbl do dbl[i] = nil end
	local start = left[1] or 0
	local r2 = DBL_ACROSS * DBL_ACROSS
	local a = 1 -- the first segment within DBL_ALONG behind point i
	for i = 1, n do
		local zi, marked = zs[i], false
		local ai = start - left[i]
		while a < n and ai - (start - left[a + 1]) > DBL_ALONG do a = a + 1 end
		if zi then
			local x, y = xs[i], ys[i]
			for j = a, n - 1 do
				local aj = start - left[j]
				if aj - ai > DBL_ALONG then break end
				if j ~= i and j + 1 ~= i then
					local za, zb = zs[j], zs[j + 1]
					if za and zb then
						local bx, by = xs[j], ys[j]
						local dx, dy = xs[j + 1] - bx, ys[j + 1] - by
						local l2 = dx * dx + dy * dy
						local t = l2 > 0 and ((x - bx) * dx + (y - by) * dy) / l2 or 0
						if t < 0 then t = 0 elseif t > 1 then t = 1 end
						local qx, qy = bx + dx * t - x, by + dy * t - y
						local d2 = qx * qx + qy * qy
						if d2 <= r2 then
							local dz = za + (zb - za) * t - zi
							local along = aj + t * (left[j] - left[j + 1]) - ai
							if along < 0 then along = -along end
							if (dz > FLOOR_STEP or dz < -FLOOR_STEP) and along - sqrt(d2) > DBL_ACROSS then
								marked = true
								break
							end
						end
					end
				end
			end
		end
		dbl[i] = marked
	end
	S.marked = true
end

function Follow.Catch(xs, ys, zs, left, n, S, px, py, upto, within, stop, z)
	if n < 2 or not upto or upto <= REACH then return false end
	local start, limitAlong = left[1], upto + WINDOW
	local last = n - 1
	if stop and stop - 1 < last then last = stop - 1 end
	local best, bestD, bestT = nil, within * within, 0
	for a = 1, last do
		if start - left[a] > limitAlong then break end
		local ax, ay = xs[a], ys[a]
		local dx, dy = xs[a + 1] - ax, ys[a + 1] - ay
		local len2 = dx * dx + dy * dy
		local t = 0
		if len2 > 0 then
			t = ((px - ax) * dx + (py - ay) * dy) / len2
			if t < 0 then t = 0 elseif t > 1 then t = 1 end
		end
		local ex, ey = ax + dx * t - px, ay + dy * t - py
		local d = ex * ex + ey * ey
		if d <= bestD then
			local za, zb = zs[a], zs[a + 1]
			if not (z and za and zb and abs(za + (zb - za) * t - z) > CATCH_DZ) then best, bestD, bestT = a, d, t end
		end
	end
	if not best or (best == 1 and bestT == 0) then return false end
	S.idx = best + 1
	S.along = (start - left[best]) + bestT * (left[best] - left[best + 1])
	return true
end

-- The grade the floor rule asks for in this Step: FLOOR_GRADE with `hill`
-- or indoors with doubled-back marks (`marks`, S.dbl), else 0 (any
-- FLOOR_STEP is a floor). At a marked point indoors, 0.
local grade, marks = 0, nil

-- Heights dz apart, dx, dy apart across: on another floor. `strict`: any
-- FLOOR_STEP is (a doubled-back point indoors).
local function apart(dz, dx, dy, strict)
	if dz < 0 then dz = -dz end
	local g = strict and 0 or grade
	return dz > FLOOR_STEP and dz * dz > g * g * (dx * dx + dy * dy)
end

local function floorChange(xs, ys, zs, i)
	if i <= 1 then return false end
	local za, zb = zs[i - 1], zs[i]
	return za and zb and apart(zb - za, xs[i] - xs[i - 1], ys[i] - ys[i - 1], marks and (marks[i] or marks[i - 1])) or false
end

-- Point j of a path being smoothed must stay (Follow.Smooth).
local function mustStay(xs, ys, zs, n, j, moves, at)
	if j >= n or floorChange(xs, ys, zs, j) or floorChange(xs, ys, zs, j + 1) then return true end
	return moves ~= nil and (KEEP_MOVE[moves[at + j - 2]] or KEEP_MOVE[moves[at + j - 1]]) or false
end

-- XY sight is not enough to discard a crest on a bridge or a bend in a ramp's grade.
local function followsHeight(xs, ys, zs, i, j)
	local a, b = zs[i], zs[j]
	if not (a and b) then return true end
	local x, y = xs[i], ys[i]
	local dx, dy = xs[j] - x, ys[j] - y
	local d2 = dx * dx + dy * dy
	if d2 == 0 then return false end
	for k = i + 1, j - 1 do
		if zs[k] then
			local t = ((xs[k] - x) * dx + (ys[k] - y) * dy) / d2
			if t < 0 or t > 1 or abs(a + (b - a) * t - zs[k]) > 3 then return false end
		end
	end
	return true
end

function Follow.Smooth(xs, ys, zs, n, sight, hill, moves, at)
	if n < 3 or not sight then return n end
	-- A fresh path's doubled-back marks come after it is smoothed (Follow.Mark, on the smoothed points): the last
	-- path's are not this one's, so every step of FLOOR_STEP indoors is a floor here.
	grade, marks = hill and FLOOR_GRADE or 0, nil
	local span2 = SMOOTH_SPAN * SMOOTH_SPAN
	local out, i, reads = 1, 1, 0
	while i < n do
		-- The candidates: the points after i up to the first that must stay, within SMOOTH_SPAN. Reads stay at i
		-- and after, which the compaction (at out, never past i) has not written yet.
		local x1, y1, z1 = xs[i], ys[i], zs[i]
		local last = i + 1
		if z1 and reads < SMOOTH_READS then
			for j = i + 1, n do
				local dx, dy = xs[j] - x1, ys[j] - y1
				if dx * dx + dy * dy > span2 then break end
				last = j
				if (xs.boarding and (xs.boarding[j] or xs.boarding[j+1])) or (xs.detail and xs.detail[j]) or mustStay(xs, ys, zs, n, j, moves, at) then break end
			end
		end
		local best, j = i + 1, last
		while j > i + 1 and reads < SMOOTH_READS do
			reads = reads + 1
			if followsHeight(xs, ys, zs, i, j) and sight(x1, y1, xs[j], ys[j], zs[j], z1) then best = j break end
			local nj = i + floor((j - i) * SMOOTH_STEP)
			if nj >= j then nj = j - 1 end
			j = nj
		end
		out = out + 1
		xs[out], ys[out], zs[out] = xs[best], ys[best], zs[best]
		if xs.detail then xs.detail[out] = xs.detail[best] end
		if xs.boarding then xs.boarding[out] = xs.boarding[best] end
		i = best
	end
	for k = out + 1, n do xs[k], ys[k], zs[k] = nil, nil, nil end
	return out
end

-- Point i stops the projection from moving past it until it is reached.
-- `sticky` (outdoors): a floor change reached once stays reached (S.reached).
local function blocked(xs, ys, zs, i, stop, px, py, S, sticky)
	local byStop = stop and i > stop
	if not (byStop or floorChange(xs, ys, zs, i)) then return false end
	if sticky and not byStop and (S.reached or 0) >= i then return false end
	local dx, dy = xs[i] - px, ys[i] - py
	if dx * dx + dy * dy > REACH * REACH then return true end
	if sticky and not byStop and i > (S.reached or 0) then S.reached = i end
	return false
end

-- Every path point from a to b within pad of the line (sx, sy) -> (qx, qy),
-- and not behind its start or past its end.
local function inCorridor(xs, ys, a, b, sx, sy, qx, qy, pad)
	local lx, ly = qx - sx, qy - sy
	local len = sqrt(lx * lx + ly * ly)
	if len == 0 then return true end
	for m = a, b do
		local mx, my = xs[m] - sx, ys[m] - sy
		local along, across = (mx * lx + my * ly) / len, (mx * ly - my * lx) / len
		if along < -pad or along > len + pad or abs(across) > pad then return false end
	end
	return true
end

-- The point `at` yards along the path from its start, on segment a or later.
local function pointAlong(xs, ys, left, a, n, at)
	local start = left[1]
	for j = a, n - 1 do
		local a1 = start - left[j + 1]
		if a1 >= at then
			local a0 = start - left[j]
			local t = a1 > a0 and (at - a0) / (a1 - a0) or 1
			return xs[j] + (xs[j + 1] - xs[j]) * t, ys[j] + (ys[j + 1] - ys[j]) * t
		end
	end
	return xs[n], ys[n]
end

-- The furthest point along the path past the projection (`along` yards in,
-- the next point idx) up to SIGHT_AHEAD on, never past point `limit` nor onto
-- another floor than zRef, that sight says the player at (px, py) can walk to
-- in a straight line: its yards along the path, or false. The candidates run
-- from the furthest in, each at least SIGHT_GAP (or a third of the way to the
-- last one tried) nearer than the last, and the first point ahead last.
local function inSight(xs, ys, zs, left, idx, along, limit, zRef, px, py, sight, ahead)
	local start = left[1]
	local cap = along + (ahead or SIGHT_AHEAD)
	local last, capped = idx - 1, false
	for j = idx, limit do
		local zj = zs[j]
		-- Another floor: from the projection's point, or a steep step on the way (stairs between two flat pieces).
		if zRef and zj and (apart(zj - zRef, xs[j] - xs[idx], ys[j] - ys[idx], marks and (marks[j] or marks[idx])) or (j > idx and floorChange(xs, ys, zs, j))) then break end
		if start - left[j] > cap then capped = true break end
		last = j
	end
	local tried -- yards along of the last candidate tried (nil: none yet)
	if capped then
		-- A long piece runs on past the cap: the point on it SIGHT_AHEAD along.
		local a, b = last, last + 1
		local a0, len = start - left[a], left[a] - left[b]
		local t = len > 0 and (cap - a0) / len or 0
		local za, zb = zs[a], zs[b]
		if sight(px, py, xs[a] + (xs[b] - xs[a]) * t, ys[a] + (ys[b] - ys[a]) * t, za and zb and za + (zb - za) * t or false) then
			return cap
		end
		tried = cap
	end
	for j = last, idx, -1 do
		local aj = start - left[j]
		local gap = tried and (tried - along) / 3 or 0
		if gap < SIGHT_GAP then gap = SIGHT_GAP end
		if aj > along and (not tried or j == idx or tried - aj >= gap) then
			if sight(px, py, xs[j], ys[j], zs[j]) then return aj end
			tried = aj
		end
	end
	return false
end

-- The corridor's aim (qx, qy, `hi` yards along past the projection, `along` yards in, on segment a or later) when
-- the player at (px, py, the path's height z there) can walk to it in a straight line (reach); else the farthest
-- point along the path between the next point (`lo` yards on) and it that they can (BISECT halvings), at worst the
-- next point itself. Its yards along the path from its start, or nil for the aim as it is. Looked for again only
-- once the player, their place on the path or the aim has moved REACH_MOVE yards (2 yd, the sight aim's SIGHT_MOVE,
-- left the arrow 10° behind the turn at the Ironforge roost's corners, against 3° at 1 yd).
local function reachBack(S, reach, xs, ys, left, a, n, px, py, z, along, lo, hi, qx, qy)
	local m2 = REACH_MOVE * REACH_MOVE
	if S.reachPX and (px - S.reachPX) ^ 2 + (py - S.reachPY) ^ 2 < m2 and (qx - S.reachQX) ^ 2 + (qy - S.reachQY) ^ 2 < m2
		and abs(along - S.reachAlong) < REACH_MOVE then
		return S.reachAt
	end
	S.reachPX, S.reachPY, S.reachQX, S.reachQY, S.reachAlong = px, py, qx, qy, along
	local at
	if not reach(px, py, qx, qy, z) then
		local held, far = S.reachHeld, along + hi
		at = lo
		for _ = 1, BISECT do
			local mid = (lo + hi) * 0.5
			local x, y = pointAlong(xs, ys, left, a, n, along + mid)
			if reach(px, py, x, y, z) then at, lo = mid, mid else hi = mid end
		end
		at = along + at
		-- Never back along the path past a point aimed at before (no further than the corridor's aim now: walking off
		-- a hairpin's point, the player's place on the path falls back a little) while it is in reach, or was shut for
		-- fewer than SHUT_LOOKS looks running (the grid's line closes for a few yards at a post or a fence; a wall stays
		-- shut).
		if held and held > far then held = far end
		if held and held > at then
			local x, y = pointAlong(xs, ys, left, a, n, held)
			if reach(px, py, x, y, z) then
				at, S.reachShut = held, 0
			elseif S.reachShut < SHUT_LOOKS then
				at, S.reachShut = held, S.reachShut + 1
			else
				S.reachShut = 0
			end
		end
	end
	S.reachAt = at
	return at
end

function Follow.Step(xs, ys, zs, left, n, S, px, py, stop, join, sight, hill, reach)
	S.sighted, S.aimAlong = false, nil
	marks = not hill and S.marked and S.dbl or nil
	grade = (hill or marks) and FLOOR_GRADE or 0
	if n == 0 then return nil end
	if n == 1 then
		local dx, dy = xs[1] - px, ys[1] - py
		local d = sqrt(dx * dx + dy * dy)
		S.along, S.left, S.off = 0, left[1], d
		if d <= REACH then S.idx = 2 return nil end
		S.idx = 1
		return xs[1], ys[1]
	end
	local idx = S.idx
	if idx < 2 then idx = 2 end
	if idx > n then return nil end

	-- The corridor's last aim reached (within REACH): the segments up to its own may take over at once.
	local passTo = 0
	if S.aimSeg and (S.aimQX - px) ^ 2 + (S.aimQY - py) ^ 2 <= REACH * REACH then passTo = S.aimSeg end
	S.aimSeg = nil
	-- Projection: the nearest segment from the current one to WINDOW yards on.
	local start = left[1]
	local limitAlong = (S.along or 0) + WINDOW
	local best, bestD, bestT = idx - 1, nil, 0
	for a = idx - 1, n - 1 do
		if a > idx - 1 then
			if start - left[a] > limitAlong then break end
			if blocked(xs, ys, zs, a, stop, px, py, S, hill) then break end
		end
		local ax, ay = xs[a], ys[a]
		local dx, dy = xs[a + 1] - ax, ys[a + 1] - ay
		local len2 = dx * dx + dy * dy
		local t = 0
		if len2 > 0 then
			t = ((px - ax) * dx + (py - ay) * dy) / len2
			if t < 0 then t = 0 elseif t > 1 then t = 1 end
		end
		local ex, ey = ax + dx * t - px, ay + dy * t - py
		local d = sqrt(ex * ex + ey * ey)
		-- The next segment on takes over as soon as it is nearer, or as near
		-- with the projection at the end of the current one (the player on
		-- the point between them: aiming on, not at their feet); any later one
		-- (the far side of a hairpin) must be HYST yards nearer.
		local need = (a == best + 1 or a <= passTo) and 0 or HYST
		-- Map conversion can put a player 1e-10 yd short of a surveyed bend.
		-- Yield to its adjacent piece at the vertex, never across a hairpin or a stop.
		local atBend = xs.absoluteDry and a == best + 1 and abs(px - ax) < 1e-7 and abs(py - ay) < 1e-7
		if bestD == nil or d + need < bestD or atBend or (need == 0 and d == bestD and bestT == 1) then
			best, bestD, bestT = a, d, t
		end
	end
	local a = best
	idx = a + 1
	local ax, ay = xs[a], ys[a]
	local segLen = left[a] - left[a + 1] -- the segment's own length (left[i] = left[i + 1] + it)
	local p0x, p0y = ax + (xs[a + 1] - ax) * bestT, ay + (ys[a + 1] - ay) * bestT
	S.idx = idx
	S.along = (start - left[a]) + bestT * segLen
	S.left = left[a] - bestT * segLen
	S.off = bestD

	if idx == n then
		local dx, dy = xs[n] - px, ys[n] - py
		if dx * dx + dy * dy <= REACH * REACH then
			S.idx = n + 1
			return nil
		end
	end

	-- Aim: slide along the path from the projection.
	local limit = n
	if stop and stop < limit then limit = stop end
	-- Coarse sight can see through the obstruction a surveyed turn goes around. The
	-- next such turn limits both kinds of look-ahead. Projection still passes it
	-- normally; a player who has already walked around it need not backtrack.
	if xs.detail then
		for j = idx, limit do
			local at = start - left[j]
			if at - S.along > SIGHT_AHEAD then break end
			if xs.detail[j] then
				limit = j
				if S.sightAt and S.sightAt > at then S.sightAt = nil end
				break
			end
		end
	end
	-- The player's own segment drops or climbs to another floor at its end, a point they have not come within
	-- REACH of (the projection's own block): the aim goes no further than that point. Measured from that point's
	-- floor, the path beyond it lay on the aim's floor, so the corridor (or a road's join) ran on past the drop, the
	-- player walked to the aim along the top, and their place on the path stayed behind the drop, the arrow at their
	-- feet (0.4.0's border sweep: below Thunder Bluff, a walk to a lift that drops into a hollow first; it had
	-- arrived before #1543, and stopped there after).
	if idx < limit and blocked(xs, ys, zs, idx, nil, px, py, S, hill) then limit = idx end
	local zRef = zs[idx]
	-- Beside the path in open ground, or on a fresh path's way onto the road:
	-- the furthest point ahead in sight (sat: its yards along the path), held
	-- while it is not seen again for SIGHT_HOLD yards. A point held ahead keeps
	-- this until the player comes within SIGHT_NEAR of the path, not BODY, and
	-- nearer still it stays the aim, not looked for again, while it lies further
	-- along than the corridor's (below): a player following it back toward the
	-- path no longer flips the arrow between it and the corridor's aim at every
	-- yard across BODY.
	local sat
	local holding = S.sightAt and S.sightAt > S.along or false -- (sightAt is false when the last look found none)
	-- On the path (not beside it, holding a point found there, or on its way onto the road), the same look up to
	-- LOOK_AHEAD yards along, except in the path's last LOOK_AHEAD yards. There a point held further along stays until
	-- it is passed or a further one is found, as it did before the look ran on the path: a look up to LOOK_AHEAD cannot
	-- see a point beyond it again, so not seeing it is no reason to drop it (dropping it swung the arrow back and
	-- counted the yards up).
	local beside = bestD > BODY or (holding and bestD > SIGHT_NEAR) or (join and S.along <= join)
	local onPath = not beside and S.left > LOOK_AHEAD
	if sight and bestD <= OPEN and (beside or onPath) then
		local at = S.sightAt
		local mx, my = px - (S.sightX or huge), py - (S.sightY or huge)
		if mx * mx + my * my >= SIGHT_MOVE * SIGHT_MOVE or (at and at <= S.along) then
			local found = inSight(xs, ys, zs, left, idx, S.along, limit, zRef, px, py, sight, onPath and LOOK_AHEAD or nil)
			S.sightX, S.sightY = px, py
			local hx, hy = px - (S.heldX or huge), py - (S.heldY or huge)
			local held = at and at > S.along and (onPath or hx * hx + hy * hy < SIGHT_HOLD * SIGHT_HOLD)
			if found and not (held and found < at) then
				at, S.heldX, S.heldY = found, px, py
			elseif not held then
				at = found
				if found then S.heldX, S.heldY = px, py end
			end
			S.sightAt = at
		end
		if at and at > S.along then sat = at end
	elseif sight and holding and bestD <= SIGHT_NEAR then
		sat = S.sightAt
	else
		S.sightAt = nil
	end
	S.sighted = sat ~= nil
	-- A searched walk's corridor runs on past its next point as any path's does:
	-- 0.4.2 held it on the current piece, and the arrow pointed at the walk's
	-- next point and swung round at every one (#3509, Fitz: "we don't actually
	-- point at the first waypoint, but one further away; this stops the
	-- 90-degree angles").
	local r2 = RADIUS * RADIUS
	local sx, sy, done = p0x, p0y, 0
	local qx, qy, qAlong, qSeg -- the corridor's aim, its yards along the path past the projection and its segment
	local open = false -- the aim stopped mid-path at RADIUS or AHEAD (not at a corner, a floor change or the end)
	local from = idx    -- the first path point the corridor holds to (past a road's join, the points after it)
	local joined = false
	-- A stop between two points (a split walk's chokepoint far along a piece of the path) is a spot the aim may
	-- reach, `frac` of the way past point `limit`'s whole part, once the projection is on that point's segment
	-- (the player past the point) or the player stands on the point (within ON yards): the chokepoint 40 yd on
	-- along a sparse path in open ground is then in reach (0.3.8, an Ashenvale pass). Until then the aim stops at
	-- the point, as at any stop, and the point is never smoothed (`whole`): let on to the spot sooner, from the
	-- point's REACH or further back, the aim cut the corner there, off the path's ramp down into Un'Goro Crater,
	-- and the starts that then walked on met zone borders the route turned back at (0.4.0, the border sweep: 23
	-- starts, #1543). A player who walked to the point stands a hair short of it as often as past it, their place
	-- still on the segment before: held there, the arrow pointed at their feet, and starts in the sweep that had
	-- arrived stopped at the point before a pass (0.4.0, from Ashenvale into Darkshore, from the Barrens into
	-- Stonetalon Mountains).
	local last, frac = limit, limit % 1
	if frac > 0 then
		last = math.floor(limit)
		local ox, oy = xs[last] - px, ys[last] - py
		if (a == last and bestT < frac) or (a == last - 1 and ox * ox + oy * oy <= ON * ON) then last = last + 1 end
	end
	local whole = limit - frac
	for j = idx, last do
		-- Point j, or (past `limit`) the stop's spot short of it.
		local ex, ey, zj = xs[j], ys[j], zs[j]
		if j > limit then
			local za = zs[j - 1]
			ex, ey = xs[j - 1] + (ex - xs[j - 1]) * frac, ys[j - 1] + (ey - ys[j - 1]) * frac
			zj = za and zj and za + (zj - za) * frac
		end
		if zRef and zj and (apart(zj - zRef, ex - xs[idx], ey - ys[idx], marks and (marks[j] or marks[idx])) or (j > idx and floorChange(xs, ys, zs, j))) then break end
		-- Where the path's points are close together (a road's zigzag, pieces
		-- of SHORT yards or less on both sides), the aim slides along the path
		-- smoothed over each point's neighbours (1-2-1), so the side-to-side
		-- offsets cancel out. The last point it may reach (the goal's end,
		-- `stop`'s whole point) and the corners of a sparse path stay where they are.
		if j > 1 and j < whole and left[j - 1] - left[j] <= SHORT and left[j] - left[j + 1] <= SHORT then
			ex = (xs[j - 1] + 2 * ex + xs[j + 1]) * 0.25
			ey = (ys[j - 1] + 2 * ey + ys[j + 1]) * 0.25
		end
		local dx, dy = ex - sx, ey - sy
		local L = sqrt(dx * dx + dy * dy)
		if L > 0 then
			-- Furthest u in [0, 1] with the point inside RADIUS and within AHEAD along.
			local fx, fy = sx - px, sy - py
			local A = L * L
			local B = 2 * (fx * dx + fy * dy)
			local C = fx * fx + fy * fy - r2
			local disc = B * B - 4 * A * C
			if C > 0 or disc < 0 then break end -- this piece starts outside RADIUS
			local u = (-B + sqrt(disc)) / (2 * A)
			if u > 1 then u = 1 end
			local budget = (AHEAD - done) / L
			if budget < u then u = budget end
			if u <= 0 then break end
			local cx, cy = sx + dx * u, sy + dy * u
			local corner = j > idx and not inCorridor(xs, ys, from, j - 1, p0x, p0y, cx, cy, PAD)
			if not corner and j > idx and L >= SHORT then
				-- Within PAD, but the path itself turns away from the line to the aim:
				-- a corner or a switchback, not a wiggle.
				local ax2, ay2 = cx - p0x, cy - p0y
				local la = sqrt(ax2 * ax2 + ay2 * ay2)
				corner = la > 0 and (ax2 * dx + ay2 * dy) / (la * L) < TURN
			end
			if corner and join and not joined and j - 1 >= idx and start - left[j - 1] <= join then
				-- The first turn near the path's start: joining the road, cut freely.
				corner, joined, from = false, true, j
			end
			if corner then
				-- A corner: the furthest u whose line cuts inside it by CORNER_PAD at most.
				local lo, hi = 0, u
				for _ = 1, BISECT do
					local mid = (lo + hi) * 0.5
					if inCorridor(xs, ys, from, j - 1, p0x, p0y, sx + dx * mid, sy + dy * mid, CORNER_PAD) then lo = mid else hi = mid end
				end
				if lo > 0 then qx, qy, qAlong, qSeg = sx + dx * lo, sy + dy * lo, done + L * lo, j - 1 end
				break
			end
			qx, qy, qAlong, qSeg = cx, cy, done + L * u, j - 1
			if u < 1 then open = true break end
			done = done + L
		end
		sx, sy = ex, ey
	end
	-- In reach (`reach`): the corridor's aim past the next point never lies
	-- behind a wall from the player. 0.4.1.1 aimed through the solid corner at
	-- the Ironforge roost; 0.4.2 held every walk's aim on the current piece
	-- instead. Here it comes back toward the next point only as far as the walls
	-- need, so open corners stay smooth, and never back along the path past a
	-- point once aimed at unless a wall has stood in front of it for SHUT_LOOKS
	-- looks (reachBack). Beside the path the point in sight, below, is the aim:
	-- checked already.
	local takeX, takeY -- (reach) the next point, the player on it: the piece after it takes over (S.aimSeg)
	if reach and qSeg and qSeg > a and not (sat and bestD > BODY) then
		local nx, ny = xs[idx] - p0x, ys[idx] - p0y
		local next = S.along + sqrt(nx * nx + ny * ny)
		local za, zb = zs[a], zs[a + 1]
		local z = za and zb and za + (zb - za) * bestT or za or zb or nil
		local at = reachBack(S, reach, xs, ys, left, a, n, px, py, z, S.along, next - S.along, qAlong, qx, qy)
		local far = S.along + qAlong
		local want = at and (at < next and next or at > far and far or at)
		local wx, wy
		if want then wx, wy = pointAlong(xs, ys, left, a, n, want) end
		-- Within REACH of the player that is no aim (on a steep way down the grid's
		-- line fails at each step, and the arrow stood on the player's feet): the
		-- corridor's stands, and the player on the next point, the piece after it
		-- takes over (in Ban'ethil Barrow Den's hairpin the arrow swung between the
		-- two, the player walking back and forth past the point). On a level curved
		-- wall (same floor from here to the corridor's aim, not a doubled-back
		-- hairpin), release REACH_RELEASE yards early so corners ease smoothly;
		-- never cut early across stairs or a floor change (Undercity's Magic
		-- Quarter ramp).
		local level = true
		if z or marks then
			for j = idx, qSeg + 1 do
				local zj = zs[j]
				if (z and zj and abs(zj - z) >= FLOOR_STEP) or (marks and marks[j]) then level = false break end
			end
		end
		local rel = level and start - far > REACH and want and want > next + 0.5 and REACH_RELEASE or REACH
		local w2 = want and (wx - px) ^ 2 + (wy - py) ^ 2
		if w2 and w2 > rel * rel then
			S.reachHeld = want
			qx, qy = wx, wy
			qAlong, open, joined = want - S.along, false, false
			-- At or past the next point: once the player reaches it, the piece after
			-- the point takes over (S.aimSeg), or they stand on the aim in a hairpin.
			qSeg = a + 1
			for j = a + 1, n - 1 do
				if left[1] - left[j + 1] >= want then qSeg = j break end
			end
		else
			S.reachHeld = far
			if w2 and w2 <= REACH * REACH then takeX, takeY = xs[idx], ys[idx] end
		end
	else
		S.reachHeld = nil
	end
	-- The point in sight beside the path; within BODY of it, only when it lies
	-- further along than the corridor's aim.
	if sat and (bestD > BODY or not qx or sat > S.along + qAlong) then
		S.aimAlong = sat
		return pointAlong(xs, ys, left, a, n, sat)
	end
	if qx then
		if takeX then S.aimSeg, S.aimQX, S.aimQY = a + 1, takeX, takeY
		elseif qSeg and qSeg > a then S.aimSeg, S.aimQX, S.aimQY = qSeg, qx, qy end
		-- The body: walking beside the path within BODY yards, the arrow points
		-- along it from where the player is (the aim carried sideways by the
		-- player's offset) instead of pulling back to the line. At a corner, a
		-- floor change, `stop` or the end, it points at the path itself.
		local off = S.off
		if open and not joined and off > 0 and off <= BODY then return qx + (px - p0x), qy + (py - p0y) end
		return qx, qy
	end

	-- Out of RADIUS: back to the path, LEAD yards ahead of the projection.
	local bx, by = xs[idx], ys[idx]
	local dx, dy = bx - p0x, by - p0y
	local L = sqrt(dx * dx + dy * dy)
	if L > LEAD then return p0x + dx * LEAD / L, p0y + dy * LEAD / L end
	return bx, by
end
