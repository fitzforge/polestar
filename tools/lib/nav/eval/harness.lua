-- `nav eval`'s harness (tools/lib/nav/eval/run.js spawns it): Polestar_Nav's walking router run standalone,
-- outside the client, on one Polestar_Nav folder's maps, the way 0.2.4's maps were measured (NavPack's spf.lua).
--
--   luajit harness.lua <encoding.lua> <files.txt> <queries.jsonl> <out.jsonl> [zones.json]     (lua5.1 works too, slower)
--
-- encoding.lua: a plain-Lua C_EncodingUtil (tests/lua/stub_encoding.lua): the maps decode as the client decodes them.
-- files.txt: the files to load, one path per line, in the client's order (run.js reads the folder's .toc and its
-- Nav/Nav.xml): each runs as an addon file does, with ("Polestar_Nav", ns).
-- zones.json (optional): {"<uiMapID>": the zone's lowest level, ...} (tools/lib/maps/zonelevels.js, as the addon's
-- Maps.GetZoneLevels), for the routes with a level.
-- queries.jsonl, one JSON object per line ([x, y, z] points in UnitPosition's frame, z null when unknown):
--   {"type":"route","id":..,"map":0,"from":[x,y,z],"to":[x,y,z],"floors":[z,...]|null,"reach":yd|null,"profile":null|"Alliance"|"Horde","style":"fastest"|"balanced"|"roads","level":n|null,"danger":{"<uiMapID>":mult}|null}
--   (floors: the start's from.floors, Path.Find's: a start without a height kept to the surfaces within 10 yd of one)
--   {"type":"many","id":..,"map":0,"from":[x,y,z],"targets":[[x,y,z],...],"reach":yd|null,"reverse":bool|null,"profile":..,"style":..,"keep":bool|null,"sync":bool|null}
--   (reach: the goal's, for a route; the source's, for a batch: Path.lua's `reach`, the nearest surface on that point's
--   level within reach yards when no walk reaches its own floor; reverse: the batch's walks from the targets to from;
--   keep: the caches of the queries before stay, as the router's own budgets keep them, instead of being cleared;
--   sync: through Path.FindManySync, in one go, instead of Path.FindMany's job)
--   {"type":"audit","id":..,"map":0,"pts":[[x,y,z|null],...],"profile":..,"style":..,"keep":bool|null,"dirs":"in"|"out"|null}
--   (where each point stands on the maps, and whether its floor joins its cluster's entrances walking in, out or both
--   (null): nav eval --reach, reach.js; a direction not asked reads null)
--   {"type":"surfaces","id":..,"map":0,"at":[x,y]}  (Path.SurfacesAt: {"n","format","surfaces":[{"z","marks","area","name"}]})
--   {"type":"trailfloor","id":..,"map":0,"at":[x,y],"reach":4,"near":z|null}  (Path.TrailFloor: {"z","weight"}, null without a trail layer)
--   {"type":"walkcheck","id":..,"map":0,"pts":[x1,y1,x2,y2,...]}  (steps between neighbouring places, or a place alone
--   with x2 == x1 and y2 == y1: can the maps walk them? tools/lib/nav/walked-joins.js)
-- out.jsonl: an init line ({"type":"init","files":n,"loadMs":..,"packedKB":..,"profiles":bool}), then one line per
-- query:
--   {"type":"route","id","ok","reason","cost","yards","ms","warmMs","kb","pts":[[x,y,z],...],"hubs","wet","zones","endZones","reached","goal"}
--   {"type":"many","id","ok","reason","costs":[cost|false,...],"yards":[..]|null,"ms","kb","reached"}
--   {"type":"walkcheck","id","r":[..],"na":[..],"nb":[..],"za":[..],"zb":[..]} per step: r 1 the maps walk straight from a surface at the
--   start to the end (Path.Sight with walls passing: only walls, cliffs, floor changes, water and hostile towns block),
--   2 not straight but a search (as either side walks) reaches the end within 3 x the step + 12 yd of walk (a
--   detour, a drop or a jump), 0 neither,
--   -1 no surface at the start or the end, -2 no data; na, nb the surfaces at the start and the end; za the start's
--   surface the walk was tried from (the first one when none walks), zb the end's surface nearest it (false where
--   there is none)
--   {"type":"audit","id","pts":[..]} per point: {"why":"outside"|"offmesh"} when the router can't place it, else
--   {"node":[x,y,z] the surface it stands on (Path.lua's pointNode: the cell's middle and the surface's height),
--   "n" its surfaces (one with a height; every floor of its cell without), "inMoved"/"outMoved" true when every one of
--   them reaches no entrance of its cluster walking in (a goal's tree) / out (a start's), so the router moves it to a
--   node that does (settle: the goal rescue), "inDry"/"outDry" true when even that finds none; "inTo"/"inToZ" how
--   far (yd, height and all / in height alone) the rescue moves the nearest of them walking in and "inAt" [x, y, z]
--   the node it moves to (null when not moved); "marks" its surface's (Path.SurfacesAt: 1 water, 2 indoor), "area"
--   its area's name, "zs" every surface's height of its cell, "zone" the point's zone (Path.ZoneAt: a uiMapID, null
--   for none)}
-- reached: [x, y, z] where a walk with a reach ended instead of its point's own floor (job.reached), else null.
-- yards and hubs are the router's own (job.yards, job.hubs) when it returns them, null otherwise. A search runs
-- through Path.Find / Path.FindMany with the frame pump driven here and no frame budget, from cleared caches: ms is
-- the cold search (decoding included), warmMs the same route again, kb Lua memory when the search answered. An error
-- reported through the client's error handler during a query fails it (ok false, reason "error: ..."); each query
-- starts with none. goal: the node the goal stands on, [x, y, z] (its cell's middle, its surface's height; goalNode).
-- The profile and the route style reach the router (opts.profile, opts.style) only when it prices by profile (Polestar_NavCosts is defined):
-- 0.2.4's router takes a waterWalking flag where opts goes, so it is called without one.
-- A route with a level is priced with zone danger (opts.danger) as the addon's Nav.danger.Table builds it: every zone
-- of zones.json whose lowest level is >= level + 4 costs 3x, > level + 10 20x, except the start's and the goal's
-- zones (Path.ZoneAt at each end); none on a router without Path.ZoneAt or a map without the zone field. A route's
-- danger ({"<uiMapID>": multiplier}) is laid over that table, level or not: it adds zones, or replaces their
-- multipliers (1 takes a zone out; 1000 all but closes it, to ask whether a walk has another way).
-- zones: the drawn line's yards per zone ({"<uiMapID>": yd}, Path.ZoneAt at the middle of every <= 2 yd piece; a
-- piece in no zone counts nowhere), endZones: [the start's zone, the goal's zone] (Path.ZoneAt, null for none); both
-- null on a router without Path.ZoneAt or a map without the zone field.

local ENCODING, FILES, QUERIES, OUT, ZONES, WARM = arg[1], arg[2], arg[3], arg[4], arg[5], arg[6]
assert(ENCODING and FILES and QUERIES and OUT, "usage: harness.lua <encoding.lua> <files.txt> <queries.jsonl> <out.jsonl> [zones.json] [warm]")
-- "warm" may appear as arg[5] (no zones file) or arg[6] (with zones file).
if ZONES == "warm" then ZONES, WARM = nil, "warm" end

local clock = function()
	return os.clock() * 1000
end
debugprofilestop = clock

local errors = {}
function geterrorhandler()
	return function(err)
		errors[#errors + 1] = tostring(err)
	end
end

stub = stub or {}
Enum = Enum or {}
Enum.CompressionMethod = Enum.CompressionMethod or {}
assert(loadfile(ENCODING))()

-- JSON: the subset the queries use (objects, arrays, numbers, strings, true/false/null).
local function decode(s)
	local pos = 1
	local value
	local function ws()
		pos = s:find("[^ \t\r\n]", pos) or #s + 1
	end
	local function str()
		local out, i = {}, pos + 1
		while true do
			local c = s:sub(i, i)
			if c == '"' then
				pos = i + 1
				return table.concat(out)
			elseif c == "\\" then
				local e = s:sub(i + 1, i + 1)
				local map = { n = "\n", t = "\t", r = "\r", b = "\b", f = "\f" }
				if e == "u" then
					out[#out + 1] = string.char(tonumber(s:sub(i + 2, i + 5), 16) % 256)
					i = i + 6
				else
					out[#out + 1] = map[e] or e
					i = i + 2
				end
			elseif c == "" then
				error("json: unterminated string")
			else
				out[#out + 1] = c
				i = i + 1
			end
		end
	end
	value = function()
		ws()
		local c = s:sub(pos, pos)
		if c == "{" then
			local t = {}
			pos = pos + 1
			ws()
			if s:sub(pos, pos) == "}" then
				pos = pos + 1
				return t
			end
			while true do
				ws()
				local k = str()
				ws()
				assert(s:sub(pos, pos) == ":", "json: expected :")
				pos = pos + 1
				t[k] = value()
				ws()
				local d = s:sub(pos, pos)
				pos = pos + 1
				if d == "}" then
					return t
				end
				assert(d == ",", "json: expected , or }")
			end
		elseif c == "[" then
			local t, n = {}, 0
			pos = pos + 1
			ws()
			if s:sub(pos, pos) == "]" then
				pos = pos + 1
				return t
			end
			while true do
				n = n + 1
				t[n] = value()
				ws()
				local d = s:sub(pos, pos)
				pos = pos + 1
				if d == "]" then
					t.n = n
					return t
				end
				assert(d == ",", "json: expected , or ]")
			end
		elseif c == '"' then
			return str()
		elseif s:sub(pos, pos + 3) == "true" then
			pos = pos + 4
			return true
		elseif s:sub(pos, pos + 4) == "false" then
			pos = pos + 5
			return false
		elseif s:sub(pos, pos + 3) == "null" then
			pos = pos + 4
			return nil
		end
		local num = s:match("^-?%d+%.?%d*[eE]?[-+]?%d*", pos)
		assert(num and #num > 0, "json: unexpected " .. c)
		pos = pos + #num
		return tonumber(num)
	end
	return value()
end

local function num(v, fmt)
	if type(v) ~= "number" or v ~= v or v == math.huge or v == -math.huge then
		return "null"
	end
	return string.format(fmt or "%.3f", v)
end

local function quote(v)
	if v == nil then
		return "null"
	end
	return '"' .. tostring(v):gsub('[%c"\\]', function(c)
		return string.format("\\u%04x", c:byte())
	end) .. '"'
end

-- Load the folder as the client loads the addon.
local ns = {}
local nfiles = 0
collectgarbage("collect")
local kb0 = collectgarbage("count")
local t0 = clock()
for file in io.lines(FILES) do
	if file ~= "" then
		local chunk = assert(loadfile(file))
		chunk("Polestar_Nav", ns)
		nfiles = nfiles + 1
	end
end
local loadMs = clock() - t0
collectgarbage("collect")
local packedKB = collectgarbage("count") - kb0
local Path = assert(Polestar_NavEngine or ns.Path, "no walking router loaded (Polestar_NavEngine)")
local profiles = type(Polestar_NavCosts) == "table"

-- Warm mode: keep caches between queries; set high budgets and raise the endpoint cap.
-- Activated by the optional "warm" 6th argument (nav eval does not pass it; sim walks does).
if WARM == "warm" then
	Path.cacheKB    = 4e6
	Path.graphKB    = 4e6
	Path.graphRestKB = 4e6
	Path.clusters   = 100000
	Path.endsMax    = 1e9
end

-- The frame pump: Path.after queues a frame; drain runs frames until none is left.
local frames = {}
Path.after = function(fn)
	frames[#frames + 1] = fn
end
Path.budget = math.huge
local function drain()
	local guard = 0
	while #frames > 0 do
		local fn = table.remove(frames, 1)
		fn()
		guard = guard + 1
		assert(guard < 1e6, "the router never finished")
	end
end

local function point(map, p)
	return { map = map, x = p[1], y = p[2], z = p[3] }
end

local function opts(profile, style, danger)
	if profiles then
		return { profile = profile, style = style, danger = danger }
	end
	return nil
end

-- Each zone's lowest level (zones.json), by uiMapID.
local zoneMins = {}
if ZONES then
	local f = assert(io.open(ZONES, "r"))
	for id, min in pairs(decode(f:read("*a"))) do
		zoneMins[tonumber(id)] = min
	end
	f:close()
end

-- Does the router read zones on this map (Path.ZoneAt and the maps' zone field)?
local function zoned(map)
	local D = PolestarPathData and PolestarPathData[map]
	return Path.ZoneAt ~= nil and D ~= nil and D.zone ~= nil
end

-- The danger table for a walk from from to to (the header; the rule is the addon's Nav.danger: Ding!'s dangerAbove):
-- the level's table without the ends' zones, extra laid over it; nil on a map without zones or when it is empty.
local function dangerOf(map, from, to, level, extra)
	if not zoned(map) then
		return nil
	end
	local danger
	if type(level) == "number" then
		local a, b = Path.ZoneAt(map, from.x, from.y), Path.ZoneAt(map, to.x, to.y)
		for id, min in pairs(zoneMins) do
			local m = (min > level + 10 and 20) or (min >= level + 4 and 3) or nil
			if m and id ~= a and id ~= b then
				danger = danger or {}
				danger[id] = m
			end
		end
	end
	if type(extra) == "table" then
		for id, m in pairs(extra) do
			danger = danger or {}
			danger[tonumber(id)] = m
		end
	end
	return danger
end

-- The zones of a walk's ends as JSON (the header's endZones).
local function endZones(map, from, to)
	if not zoned(map) then
		return "null"
	end
	local a, b = Path.ZoneAt(map, from.x, from.y), Path.ZoneAt(map, to.x, to.y)
	return string.format("[%s,%s]", a and num(a, "%d") or "null", b and num(b, "%d") or "null")
end

-- The drawn line's yards per zone as JSON (the header's zones).
local SAMPLE = 2
local function zoneYards(map, points)
	if not zoned(map) then
		return "null"
	end
	local yards, ids = {}, {}
	for i = 2, #points do
		local a, b = points[i - 1], points[i]
		local L = math.sqrt((b.x - a.x) ^ 2 + (b.y - a.y) ^ 2)
		local n = math.max(1, math.ceil(L / SAMPLE))
		for k = 0, n - 1 do
			local t = (k + 0.5) / n
			local z = Path.ZoneAt(map, a.x + (b.x - a.x) * t, a.y + (b.y - a.y) * t)
			if z then
				if not yards[z] then
					yards[z] = 0
					ids[#ids + 1] = z
				end
				yards[z] = yards[z] + L / n
			end
		end
	end
	table.sort(ids)
	local parts = {}
	for i, z in ipairs(ids) do
		parts[i] = string.format('"%d":%s', z, num(yards[z], "%.1f"))
	end
	return "{" .. table.concat(parts, ",") .. "}"
end

-- NAV_EVAL_SPF=1: the files are Shortest Path Forever's router and maps (broad.js run --spf), called as it calls
-- itself: Find(map, from, to, callback, waterWalking, hazards), no hazards (no profile, style or danger).
local SPF = os.getenv("NAV_EVAL_SPF") == "1"

-- A job's reached point (Path.lua's reach) as JSON, null for none.
local function reached(job)
	local r = type(job) == "table" and job.reached
	if type(r) ~= "table" then
		return "null"
	end
	return string.format("[%s,%s,%s]", num(r.x), num(r.y), num(r.z))
end

-- The node the router's goal stands on (PathGrid's locate + snap, as Path.lua's run): its cell's middle and its
-- surface's height, "null" when the maps or the cluster can't tell, or the goal has no height (Path.lua's runAny then
-- picks the surface: a spawn's floor, else each surface in turn). The drawn line ends on the goal itself (the last
-- node's point is replaced by it) and straightening can pull that last stretch across many nodes, so the line's
-- previous point is not where the walk leaves the graph; this is.
local function goalNode(map, to)
	local G = ns.PathGrid
	if to.z == nil or not (G and G.State and G.locate and G.snap) then
		return "null"
	end
	local ok, text = pcall(function()
		local st = G.State(map)
		if not st then
			return "null"
		end
		local k, lc = G.locate(st, to.x, to.y)
		local n = k and G.snap(st, k, lc, to.x, to.y, to.z)
		if not n then
			return "null"
		end
		local c, C = G.cellOf(st, k, n), st.C
		local x = st.x0 + (math.floor(k / st.ny) * C + math.floor(c / C) + 0.5) * st.cs
		local y = st.y0 + ((k % st.ny) * C + c % C + 0.5) * st.cs
		return string.format("[%s,%s,%s]", num(x), num(y), num(G.zOf(G.grid(st, k), n)))
	end)
	return ok and text or "null"
end

local function route(q)
	local from, to = point(q.map, q.from), point(q.map, q.to)
	if type(q.reach) == "number" then to.reach = q.reach end
	if type(q.floors) == "table" and #q.floors > 0 then from.floors = q.floors end
	local danger = not SPF and dangerOf(q.map, from, to, q.level, q.danger) or nil
	local got
	local function once()
		got = nil
		local start = clock()
		local function done(points, cost, job)
			got = { points = points, cost = cost, job = job, ms = clock() - start, kb = collectgarbage("count") }
		end
		if SPF then
			Path.Find(q.map, from, to, done, false, nil)
		else
			Path.Find(q.map, from, to, done, opts(q.profile, q.style, danger))
		end
		drain()
		return got
	end
	errors = {}
	Path.ClearCaches()
	collectgarbage("collect")
	local cold = once()
	local warm = once()
	local out = {}
	if not cold then
		local reason = #errors > 0 and "error: " .. table.concat(errors, "; ") or "no answer"
		return string.format('{"type":"route","id":%s,"ok":false,"reason":%s,"cost":null,"yards":null,"ms":null,"warmMs":null,"kb":null,"pts":[],"hubs":null,"wet":null,"zones":null,"endZones":%s,"reached":null}', quote(q.id), quote(reason), endZones(q.map, from, to))
	end
	-- An error reported during the query (the client's error handler) fails it.
	local ok = cold.points ~= nil and #errors == 0
	if ok then
		for i, p in ipairs(cold.points) do
			out[i] = string.format("[%s,%s,%s]", num(p.x), num(p.y), num(p.z))
		end
	end
	local job = cold.job or {}
	local hubs = "null"
	if type(job.hubs) == "table" then
		local parts = {}
		for i, h in ipairs(job.hubs) do
			parts[i] = string.format('{"id":%s,"name":%s}', type(h.id) == "number" and num(h.id, "%d") or quote(h.id), quote(h.name))
		end
		hubs = "[" .. table.concat(parts, ",") .. "]"
	end
	local reason = ok and "null" or quote(cold.points == nil and cold.cost or nil)
	if #errors > 0 then
		reason = quote("error: " .. table.concat(errors, "; "))
	end
	return string.format(
		'{"type":"route","id":%s,"ok":%s,"reason":%s,"cost":%s,"yards":%s,"ms":%s,"warmMs":%s,"kb":%s,"pts":[%s],"hubs":%s,"wet":%s,"zones":%s,"endZones":%s,"reached":%s,"goal":%s}',
		quote(q.id),
		tostring(ok),
		reason,
		ok and num(cold.cost) or "null",
		ok and num(job.yards) or "null",
		num(cold.ms, "%.2f"),
		num(warm and warm.ms, "%.2f"),
		num(cold.kb, "%.0f"),
		table.concat(out, ","),
		hubs,
		ok and num(cold.points.wet) or "null",
		ok and zoneYards(q.map, cold.points) or "null",
		endZones(q.map, from, to),
		reached(job),
		ok and not SPF and goalNode(q.map, to) or "null"
	)
end

local function many(q)
	local from = point(q.map, q.from)
	if type(q.reach) == "number" then from.reach = q.reach end
	local targets = {}
	local n = q.targets.n or #q.targets
	for i = 1, n do
		targets[i] = point(q.map, q.targets[i])
	end
	-- Zone danger at the walker's level (sim walks per level band). The
	-- query's targets share one zone (walks.js groups them), named by q.to,
	-- so both ends' zones are exempt as on the arrow.
	local danger = dangerOf(q.map, from, q.to and point(q.map, q.to) or from, q.level, q.danger)
	errors = {}
	if WARM ~= "warm" and not q.keep then
		Path.ClearCaches()
		collectgarbage("collect")
	end
	local got
	local start = clock()
	if q.sync then
		-- Path.FindManySync: the batch in one go, no job and so no Path.jobBudget (PathJobs.lua: a job stops at 1,000,000
		-- expansions and leaves the places it has not priced unpriced, written below as false)
		local ok, costs, reason, _, yards = pcall(Path.FindManySync, q.map, from, targets, opts(q.profile, q.style, danger), q.reverse == true)
		if not ok then
			costs, reason, yards = {}, "error: " .. tostring(costs), nil
		end
		got = { costs = costs, reason = reason, job = { yards = yards }, ms = clock() - start, kb = collectgarbage("count") }
	else
		Path.FindMany(q.map, from, targets, function(costs, reason, job)
			got = { costs = costs, reason = reason, job = job, ms = clock() - start, kb = collectgarbage("count") }
		end, opts(q.profile, q.style, danger), q.reverse == true)
		drain()
	end
	local parts, yards = {}, "null"
	local costs = got and got.costs or {}
	for i = 1, n do
		local c = costs[i]
		parts[i] = type(c) == "number" and num(c, "%.1f") or "false"
	end
	local job = got and got.job or {}
	if type(job.yards) == "table" then
		local y = {}
		for i = 1, n do
			y[i] = type(job.yards[i]) == "number" and num(job.yards[i], "%.1f") or "false"
		end
		yards = "[" .. table.concat(y, ",") .. "]"
	end
	local reason = got and got.reason
	if #errors > 0 then
		reason = "error: " .. table.concat(errors, "; ")
	end
	return string.format(
		'{"type":"many","id":%s,"ok":%s,"reason":%s,"costs":[%s],"yards":%s,"ms":%s,"kb":%s,"reached":%s}',
		quote(q.id),
		tostring(got ~= nil and reason == nil),
		quote(reason or (not got and "no answer" or nil)),
		table.concat(parts, ","),
		yards,
		num(got and got.ms, "%.2f"),
		num(got and got.kb, "%.0f"),
		reached(job)
	)
end

-- A cell's surfaces (Path.SurfacesAt): heights, marks and, on maps format 3, areas with their names (Path.AreaName).
local function surfaces(q)
	local t, a = {}, {}
	local n = Path.SurfacesAt(q.map, q.at[1], q.at[2], t, a)
	if n == nil then
		drain()
		n = Path.SurfacesAt(q.map, q.at[1], q.at[2], t, a)
	end
	local parts = {}
	for i = 1, n or 0 do
		local name = Path.AreaName and Path.AreaName(q.map, a[i] or 0)
		parts[i] = string.format('{"z":%s,"marks":%d,"area":%d,"name":%s}', num(t[i], "%.2f"), t[-i] or 0, a[i] or 0, quote(name))
	end
	return string.format('{"type":"surfaces","id":%s,"n":%s,"format":%s,"surfaces":[%s]}', quote(q.id), tostring(n or 0), num(Path.AreaFormat and Path.AreaFormat(q.map), "%d"), table.concat(parts, ","))
end

-- The trail layer's floor (Path.TrailFloor, nav city's gate): {"type":"trailfloor","id","z","weight"}; z null when the
-- router has no trail layer or none qualifies.
local function trailFloor(q)
	local z, w
	if Path.TrailFloor then
		z, w = Path.TrailFloor(q.map, q.at[1], q.at[2], q.reach or 4, q.near)
	end
	return string.format('{"type":"trailfloor","id":%s,"z":%s,"weight":%s}', quote(q.id), num(z, "%.2f"), num(w, "%d"))
end


-- Players' walked steps against the maps (walkcheck above): the clusters each step touches are decoded first (Sight
-- and SurfacesAt read decoded clusters only).
local function walkcheck(q)
	local map, P = q.map, q.pts
	local rs, na, nb, za, zb = {}, {}, {}, {}, {}
	local t, a, u, b = {}, {}, {}, {}
	local function decode(x, y)
		if Path.Prefetch(map, x, y) then drain() end
	end
	for i = 1, #P, 4 do
		local x1, y1, x2, y2 = P[i], P[i + 1], P[i + 2], P[i + 3]
		decode(x1, y1)
		decode(x2, y2)
		-- nil: a cluster not decoded yet (the map's part loading on its first use): decode and ask again
		local n = Path.SurfacesAt(map, x1, y1, t, a)
		if n == nil then
			drain()
			decode(x1, y1)
			n = Path.SurfacesAt(map, x1, y1, t, a)
		end
		local m = Path.SurfacesAt(map, x2, y2, u, b)
		if m == nil then
			drain()
			decode(x2, y2)
			m = Path.SurfacesAt(map, x2, y2, u, b)
		end
		n, m = n or 0, m or 0
		local r, from = -1, nil
		if n > 0 and m > 0 then
			from = t[1]
			if x1 == x2 and y1 == y2 then
				r = 1
			else
				r = 0
				for s = 1, n do
					decode(x1, y1)
					decode(x2, y2)
					local ok = Path.Sight(map, x1, y1, t[s], x2, y2, nil, nil, true)
					if ok then
						r, from = 1, t[s]
						break
					elseif ok == nil then
						r = -2
					end
				end
				if r ~= 1 then
					-- a walk of at most 3 x the step + 12 yd, as either side walks (a town's ground is priced by profile)
					local d = math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
					for s = 1, n do
						local to = nil
						for q = 1, m do
							if to == nil or math.abs(u[q] - t[s]) < math.abs(to - t[s]) then to = u[q] end
						end
						for _, side in ipairs({ "Alliance", "Horde" }) do
							local ok, pts, cost, _, job = pcall(Path.FindSync, map, { map = map, x = x1, y = y1, z = t[s] }, { map = map, x = x2, y = y2, z = to }, opts(side, "balanced"))
							local yards = ok and pts and cost and (type(job) == "table" and type(job.yards) == "number" and job.yards or cost)
							if yards and yards <= 3 * d + 12 then
								r, from = 2, t[s]
								break
							end
						end
						if r == 2 then break end
					end
				end
			end
		end
		local near = false
		if from then
			for s = 1, m do
				if near == false or math.abs(u[s] - from) < math.abs(near - from) then near = u[s] end
			end
		end
		local k = #rs + 1
		rs[k], na[k], nb[k] = r, n, m
		za[k], zb[k] = from and num(from, "%.2f") or "false", near and num(near, "%.2f") or "false"
	end
	return string.format('{"type":"walkcheck","id":%s,"r":[%s],"na":[%s],"nb":[%s],"za":[%s],"zb":[%s]}', quote(q.id), table.concat(rs, ","),
		table.concat(na, ","), table.concat(nb, ","), table.concat(za, ","), table.concat(zb, ","))
end

-- The router's own locals an audit reads (Path.lua's pointNode, surfaces, weights and connect), found by name among
-- the upvalues of the closures Path.FindManySync and Path.FindSync reach.
local internals
local function internal()
	if internals then
		return internals
	end
	local want = { connect = true, pointNode = true, surfaces = true, weights = true, endpoint = true, reached = true, Tree = true, Release = true }
	internals = {}
	local seen, queue, i = {}, { Path.FindManySync, Path.FindSync }, 1
	while queue[i] do
		local f = queue[i]
		i = i + 1
		if not seen[f] then
			seen[f] = true
			local j = 1
			while true do
				local name, v = debug.getupvalue(f, j)
				if not name then
					break
				end
				if type(v) == "function" then
					if want[name] and not internals[name] then
						internals[name] = v
					end
					queue[#queue + 1] = v
				end
				j = j + 1
			end
		end
	end
	for name in pairs(want) do
		assert(internals[name], "audit: the router has no local " .. name)
	end
	return internals
end

-- Where each point stands on the maps and whether its floor joins its cluster's entrances (audit above). A floor
-- whose tree reaches no entrance is one the router moves the point off (settle): a walk "found" to it ends elsewhere.
local function audit(q)
	local I = internal()
	local G = ns.PathGrid
	errors = {}
	if WARM ~= "warm" and not q.keep then
		Path.ClearCaches()
		collectgarbage("collect")
	end
	local map = q.map
	local st = G.State(map)
	local rows = {}
	local t, a = {}, {}
	local n = q.pts.n or #q.pts
	for i = 1, n do
		local p = point(map, q.pts[i])
		local m = st and Path.SurfacesAt(map, p.x, p.y, t, a)
		if st and m == nil then
			drain()
			m = Path.SurfacesAt(map, p.x, p.y, t, a)
		end
		local k, node, why
		if st then
			k, node, why = I.pointNode(st, p)
		end
		if not node then
			rows[i] = string.format('{"why":%s}', quote(why or "nodata"))
		else
			local mult = I.weights(st, q.profile, q.style, nil)
			local swim = st.swim
			local C = st.C
			local function xyz(n)
				local c = G.cellOf(st, k, n)
				return st.x0 + (math.floor(k / st.ny) * C + math.floor(c / C) + 0.5) * st.cs, st.y0 + ((k % st.ny) * C + c % C + 0.5) * st.cs, G.zOf(G.grid(st, k), n)
			end
			local x, y, z = xyz(node)
			local nodes = I.surfaces(st, k, node, p.z, nil)
			local inMoved, outMoved, inDry, outDry = true, true, true, true
			local wantIn, wantOut = q.dirs ~= "out", q.dirs ~= "in"
			-- inTo, inToZ: how far (yd, height and all; height alone) the rescue moves the nearest of them walking in
			local inTo, inToZ, inAt
			for _, s in ipairs(nodes) do
				local _, edges, e
				if wantIn then
					_, edges, _, _, e = I.connect(st, swim, mult, k, s, true, p.z)
					if e.node == e.asked then
						inMoved = false
					elseif next(edges) ~= nil then
						local ax, ay, az = xyz(e.asked)
						local bx, by, bz = xyz(e.node)
						local d = math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2 + (az - bz) ^ 2)
						if not inTo or d < inTo then inTo, inToZ, inAt = d, math.abs(az - bz), string.format("[%s,%s,%s]", num(bx, "%.1f"), num(by, "%.1f"), num(bz, "%.2f")) end
					end
					if next(edges) ~= nil then inDry = false end
				end
				if wantOut then
					_, edges, _, _, e = I.connect(st, swim, mult, k, s, nil, p.z)
					if e.node == e.asked then outMoved = false end
					if next(edges) ~= nil then outDry = false end
				end
			end
			local function flag(b, want)
				return want and tostring(b) or "null"
			end
			-- The node's own surface among its cell's (SurfacesAt at the node's middle): marks and area.
			m = Path.SurfacesAt(map, x, y, t, a) or 0
			local marks, area, zs = 0, nil, {}
			for s = 1, m do
				zs[s] = num(t[s], "%.1f")
				if math.abs(t[s] - z) < 0.05 then
					marks, area = t[-s] or 0, Path.AreaName and Path.AreaName(map, a[s] or 0)
				end
			end
			local zone = zoned(map) and Path.ZoneAt(map, p.x, p.y) or nil
			rows[i] = string.format('{"node":[%s,%s,%s],"n":%d,"inMoved":%s,"outMoved":%s,"inDry":%s,"outDry":%s,"inTo":%s,"inToZ":%s,"inAt":%s,"marks":%d,"area":%s,"zs":[%s],"zone":%s}',
				num(x, "%.1f"), num(y, "%.1f"), num(z, "%.2f"), #nodes, flag(inMoved, wantIn), flag(outMoved, wantOut), flag(inDry, wantIn), flag(outDry, wantOut),
				inMoved and wantIn and inTo and num(inTo, "%.1f") or "null", inMoved and wantIn and inTo and num(inToZ, "%.1f") or "null", inMoved and wantIn and inAt or "null", marks, quote(area), table.concat(zs, ","), zone and num(zone, "%d") or "null")
		end
	end
	local reason = #errors > 0 and quote("error: " .. table.concat(errors, "; ")) or "null"
	return string.format('{"type":"audit","id":%s,"reason":%s,"pts":[%s]}', quote(q.id), reason, table.concat(rows, ","))
end

-- Join anchors for an island (anchors above): the island is every node the place node's endpoint trees reach (in and
-- out); the connected ground every node the seed's trees reach both ways (the seed's strongly joined ground), within
-- R yd of the island. Pairs: (ground node a, island node b) whose cells' middles lie within R yd and rise within the
-- walk slope (50 deg; 1 yd at least), the shortest (run + rise) first.
local SLOPE = math.tan(math.rad(50))
local function anchors(q)
	local I = internal()
	local G = ns.PathGrid
	errors = {}
	if WARM ~= "warm" and not q.keep then
		Path.ClearCaches()
		collectgarbage("collect")
	end
	local map, R, top = q.map, q.R or 8, q.top or 12
	local st = G.State(map)
	if not st then
		return string.format('{"type":"anchors","id":%s,"reason":"nodata"}', quote(q.id))
	end
	local C = st.C
	local function xy(k, n)
		local c = G.cellOf(st, k, n)
		return st.x0 + (math.floor(k / st.ny) * C + math.floor(c / C) + 0.5) * st.cs, st.y0 + ((k % st.ny) * C + c % C + 0.5) * st.cs
	end
	-- every node of cluster k the trees from node reach (both: only those both the out and the in tree reach), and how
	-- many of the cluster's entrances each tree meets
	local function trees(k, node, both)
		local ents = {}
		for _, id in ipairs(G.nodesOf(st, k)) do
			local e = G.entrance(st, id)
			if e then ents[#ents + 1] = e end
		end
		local T = G.grid(st, k).T
		local seen, met = {}, {}
		for i, back in ipairs({ false, true }) do
			local tree = I.Tree()
			I.endpoint(st, st.swim, nil, tree, k, node, back or nil)
			met[i] = 0
			for _, e in ipairs(ents) do
				if I.reached(tree, e) then met[i] = met[i] + 1 end
			end
			for v = 0, T - 1 do
				if I.reached(tree, v) then seen[v] = (seen[v] or 0) + 1 end
			end
			I.Release(tree)
		end
		local list = {}
		for v, n in pairs(seen) do
			if not both or n == 2 then
				local x, y = xy(k, v)
				list[#list + 1] = { x, y, G.zOf(G.grid(st, k), v) }
			end
		end
		return list, met[1], met[2]
	end
	local rows = {}
	local n = q.sites.n or #q.sites
	for i = 1, n do
		local s = q.sites[i]
		local k, node = I.pointNode(st, point(map, s.at))
		local k2, seed = I.pointNode(st, point(map, s.seed))
		if not node or not seed then
			rows[i] = '{"why":"offmesh"}'
		else
			local island, inOut, inIn = trees(k, node, false)
			local ground, gOut, gIn = trees(k2, seed, true)
			local x0, x1, y0, y1 = math.huge, -math.huge, math.huge, -math.huge
			for _, b in ipairs(island) do
				x0, x1, y0, y1 = math.min(x0, b[1] - R), math.max(x1, b[1] + R), math.min(y0, b[2] - R), math.max(y1, b[2] + R)
			end
			local found = {}
			for _, a in ipairs(ground) do
				if a[1] >= x0 and a[1] <= x1 and a[2] >= y0 and a[2] <= y1 then
					for _, b in ipairs(island) do
						local run = math.sqrt((a[1] - b[1]) ^ 2 + (a[2] - b[2]) ^ 2)
						local rise = math.abs(b[3] - a[3])
						if run > 0 and run <= R and rise <= math.max(1, run * SLOPE) then
							found[#found + 1] = { run + rise, a, b, run, rise }
						end
					end
				end
			end
			table.sort(found, function(u, v) return u[1] < v[1] end)
			local parts = {}
			for j = 1, math.min(#found, top) do
				local f = found[j]
				parts[j] = string.format("[%s,%s,%s,%s,%s,%s,%s,%s]", num(f[2][1], "%.1f"), num(f[2][2], "%.1f"), num(f[2][3], "%.2f"), num(f[3][1], "%.1f"), num(f[3][2], "%.1f"), num(f[3][3], "%.2f"), num(f[4], "%.1f"), num(f[5], "%.1f"))
			end
			rows[i] = string.format('{"island":%d,"islandMet":[%d,%d],"ground":%d,"groundMet":[%d,%d],"pairs":[%s]}', #island, inOut, inIn, #ground, gOut, gIn, table.concat(parts, ","))
		end
	end
	local reason = #errors > 0 and quote("error: " .. table.concat(errors, "; ")) or "null"
	return string.format('{"type":"anchors","id":%s,"reason":%s,"sites":[%s]}', quote(q.id), reason, table.concat(rows, ","))
end

local out = assert(io.open(OUT, "w"))
out:write(string.format('{"type":"init","files":%d,"loadMs":%.0f,"packedKB":%.0f,"profiles":%s}\n', nfiles, loadMs, packedKB, tostring(profiles)))
out:flush()
for line in io.lines(QUERIES) do
	if line:find("%S") then
		local q = decode(line)
		local text
		if q.type == "route" then
			text = route(q)
		elseif q.type == "many" then
			text = many(q)
		elseif q.type == "surfaces" then
			text = surfaces(q)
		elseif q.type == "trailfloor" then
			text = trailFloor(q)
		elseif q.type == "walkcheck" then
			text = walkcheck(q)
		elseif q.type == "audit" then
			text = audit(q)
		elseif q.type == "anchors" then
			text = anchors(q)
		else
			text = string.format('{"type":"error","id":%s,"reason":%s}', quote(q.id), quote("unknown query type " .. tostring(q.type)))
		end
		out:write(text, "\n")
		out:flush()
	end
end
out:close()
