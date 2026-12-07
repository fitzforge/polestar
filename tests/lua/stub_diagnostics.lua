-- A world for Polestar Diagnostics (addon/Polestar_Diagnostics): the client's addon profiler
-- (C_AddOnProfiler, as Blizzard_APIDocumentationGenerated/AddOnProfilerDocumentation.lua describes it), the
-- player's map and taxi, and frames of a given length.
--
--   stub.frameWith(ms, spent)   one frame of `ms` ms in which each addon of `spent` ({ [name] = ms }) spent its
--                               ms: the profiler reads them as the most recent frame's (LastTime), the whole
--                               client's as `ms`; then the frame's OnUpdate scripts and timers
--   stub.play(seconds, ms, spent) frames of `ms` (default 16) for `seconds`, each with `spent`
--   stub.diag.map, stub.diag.taxi  the player's uiMapID (C_Map.GetBestMapForUnit) and UnitOnTaxi("player")
--   stub.diag.maps[id]          a map's name (C_Map.GetMapInfo)
--   stub.diag.profiler          false: C_AddOnProfiler.IsEnabled() says no

stub.diag = { map = 1429, taxi = false, maps = { [1429] = "Elwynn Forest", [1453] = "Stormwind City", [1436] = "Westfall" }, profiler = true }

Enum.AddOnProfilerMetric = {
	SessionAverageTime = 0, RecentAverageTime = 1, EncounterAverageTime = 2, LastTime = 3, PeakTime = 4, CountTimeOver1Ms = 5,
	CountTimeOver5Ms = 6, CountTimeOver10Ms = 7, CountTimeOver50Ms = 8, CountTimeOver100Ms = 9, CountTimeOver500Ms = 10,
	CountTimeOver1000Ms = 11,
}
local M = Enum.AddOnProfilerMetric
local OVER = { [M.CountTimeOver1Ms] = 1, [M.CountTimeOver5Ms] = 5, [M.CountTimeOver10Ms] = 10, [M.CountTimeOver50Ms] = 50,
	[M.CountTimeOver100Ms] = 100, [M.CountTimeOver500Ms] = 500, [M.CountTimeOver1000Ms] = 1000 }

-- Per addon: the last frame's ms, the last 60 frames' (a ring), the count of frames over each threshold.
local last, ring, over = {}, {}, {}
local app, frameNo = 0, 0

local function record(ms, spent)
	frameNo = frameNo + 1
	app = ms
	local slot = (frameNo - 1) % 60 + 1
	for name in pairs(ring) do ring[name][slot] = 0 end
	last = {}
	for name, v in pairs(spent or {}) do
		last[name] = v
		ring[name] = ring[name] or {}
		ring[name][slot] = v
		over[name] = over[name] or {}
		for _, at in pairs(OVER) do
			if v > at then over[name][at] = (over[name][at] or 0) + 1 end
		end
	end
end

local function recent(name)
	local r, sum = ring[name], 0
	if not r then return 0 end
	for i = 1, math.min(60, frameNo) do sum = sum + (r[i] or 0) end
	return sum / math.min(60, math.max(frameNo, 1))
end

local function metric(name, m)
	if m == M.LastTime then return last[name] or 0 end
	if m == M.RecentAverageTime then return recent(name) end
	if OVER[m] then return over[name] and over[name][OVER[m]] or 0 end
	return 0
end

C_AddOnProfiler = {}
function C_AddOnProfiler.IsEnabled() return stub.diag.profiler end
function C_AddOnProfiler.GetAddOnMetric(name, m) return metric(name, m) end
function C_AddOnProfiler.GetOverallMetric(m)
	if m ~= M.LastTime then return 0 end
	local sum = 0
	for _, v in pairs(last) do sum = sum + v end
	return sum
end
function C_AddOnProfiler.GetApplicationMetric(m) return m == M.LastTime and app or 0 end
function C_AddOnProfiler.GetTopKAddOnsForMetric(m, k)
	local names = {}
	for name in pairs(ring) do names[#names + 1] = { addOnName = name, metricValue = metric(name, m) } end
	table.sort(names, function(a, b)
		if a.metricValue ~= b.metricValue then return a.metricValue > b.metricValue end
		return a.addOnName < b.addOnName
	end)
	local out = {}
	for i = 1, math.min(k, #names) do out[i] = names[i] end
	return out
end

C_Map = C_Map or {}
function C_Map.GetBestMapForUnit(unit) return unit == "player" and stub.diag.map or nil end
function C_Map.GetMapInfo(id)
	local name = stub.diag.maps[id]
	return name and { mapID = id, name = name } or nil
end
function UnitOnTaxi(unit) return unit == "player" and stub.diag.taxi end

function stub.frameWith(ms, spent)
	record(ms, spent)
	stub.advance(ms / 1000, ms / 1000)
end

function stub.play(seconds, ms, spent)
	ms = ms or 16
	for _ = 1, math.floor(seconds * 1000 / ms + 0.5) do stub.frameWith(ms, spent) end
end
