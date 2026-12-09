-- The perf probe, /polestar perf: which of Polestar's own handlers make the
-- game stutter, measured on the player's machine, for a report they paste.
-- Off by default and off again after a reload; while off none of it runs
-- (Core/Init.lua, ns.SetProbe: the plain dispatchers stay in place), but for
-- the dozen QoL.Coalesce refreshes noting where they were made as they load.
--
-- On, every handler Polestar runs through its event frame, its message bus,
-- ns.Safe (OnUpdate scripts, ns.After/NewTicker/NewTimer) and ns.SafeCall
-- (QoL.Coalesce's refreshes among them), its client hooks and scripts made
-- with ns.Hook (hooksecurefunc hooks, tooltip post-calls, click scripts, the
-- size scripts the client runs as it lays a resized frame out, the OnUpdate
-- scripts not made with ns.Safe: "hook GetQuestReward Equip", "tooltip
-- item", "click GuideFrame r.Skip", "size W.Scroll", "update NameTargets
-- watcher"), and the walking router's search slices (Polestar_Nav's
-- Path.after), is timed with debugprofilestop, and kept:
--   - per handler: calls, total and own milliseconds (own: without the
--     handlers it ran inside it), the slowest call;
--   - spikes, the last RING of them: a call of SPIKE_MS or more, with the
--     handler, its event or message, and the guide step, the number of
--     quests in the log, combat and the map then; a frame where Polestar's
--     handlers together, or the game's profiler's figure for Polestar and
--     Polestar_Nav, came to FRAME_MS or more, with its three slowest calls
--     (many small handlers on one event stutter as much as one slow one);
--     the profiler's figures, read a frame later (its LastTime is the frame
--     before's), go on the frame they describe; with the Lua heap's growth
--     over the frame, what Polestar's handlers allocated of it;
--   - the game frames of HITCH_MS or more, and how many of them were
--     Polestar's;
--   - every SAMPLE_EVERY seconds the game's own addon profiler
--     (C_AddOnProfiler): each of Polestar's addons' recent average and peak
--     and the frames it took over 5, 10, 50 and 100 ms since the probe
--     started, all addons together, the whole game, and the TOP_K addons
--     by peak and by frames over 10 ms, by name, to set Polestar's against.
-- A handler is named by where it was made when that happened while the probe
-- was on ("Nav/Nav.lua:259") or it was noted then (ns.NoteMadeAt: each
-- QoL.Coalesce's "QoL/Buttons.lua:3580"), else by its name in Polestar's
-- tables ("Nav.Refresh"), else by its place among its event's handlers
-- ("#3/14"); a client hook by its name. The game's profiler's figures count
-- every Polestar frame's scripts, so far above what the handlers add up to,
-- the time is in code the probe does not wrap (a bare C_Timer:
-- Nav/Journey.lua's tell). An OnUpdate made after login goes by its frame's
-- name ("OnUpdate under Minimap").
--
-- /polestar perf report shows it all to copy; /polestar report carries a
-- compact section (Perf.ReportLines). Nothing personal: no names, realms or
-- positions, only the map's number.

local ADDON, ns = ...
local L = ns.L
local floor, max, fmt, concat, sort = math.floor, math.max, string.format, table.concat, table.sort

local Perf = {}
ns.Perf = Perf

local SPIKE_MS = 2
local FRAME_MS = 5
local HITCH_MS = 50
local BIG = 5
local RING = 200
local SAMPLE_EVERY = 5
local TOP_K = 5
local CALIBRATE = 500
Perf.SPIKE_MS, Perf.FRAME_MS, Perf.HITCH_MS, Perf.RING = SPIKE_MS, FRAME_MS, HITCH_MS, RING

-- The plain SafeCall: this file loads before any probe is set.
local call = ns.SafeCall
local KIND = { "event", "message", "timer", "call", "hook" }
-- Our own files on the stack when a handler is made.
local SKIP = { [ADDON .. "/Core/Init.lua"] = true, [ADDON .. "/Core/Perf.lua"] = true }
-- The profiler's figures per addon, in this order.
local METRICS = { "RecentAverageTime", "PeakTime", "CountTimeOver5Ms", "CountTimeOver10Ms", "CountTimeOver50Ms", "CountTimeOver100Ms" }

local on, ran = false, false
local clock
local startedAt, stoppedAt
local cost -- the probe's own cost per call, ms
local stats, sites, calls
-- bigFrames: the BIG largest frames of HITCH_MS or more (Polestar's handlers, or the profiler's figure for Polestar
-- and Polestar_Nav), largest first, kept whatever the ring drops (#3881: a 27-minute session's 826 ms frame had
-- left the ring of the last RING spikes long before the report, so the report named none).
local ring, ringHead, ringCount, spikes, slowFrames, bigFrames
local hitches
local depth, debt, childMs = 0, 0, {}
-- This frame's handlers (the outermost ones) and its three slowest.
local fSum, fCalls = 0, 0
local fOwnKB = 0 -- this frame's Lua allocation inside Polestar's handlers (the outermost ones)
local fKey, fKind, fWhere, fMs = {}, {}, {}, { 0, 0, 0 }
local profiler, LAST, M
local base, last, overall, game, topPeak, topSlow
local watcher, sampler
local plain = {}

local function now() return (GetTime() or 0) - startedAt end

local function push(e)
	ringHead = ringHead % RING + 1
	ring[ringHead] = e
	if ringCount < RING then ringCount = ringCount + 1 end
end

-- The guide step, the quests in the log, combat and the map, when a spike
-- comes.
local function context(e)
	local E, C = ns.Engine, ns.Compat
	local g = E and E.GetGuide and E.GetGuide()
	e.guide = g and g.id
	e.step = E and E.GetStepIndex and E.GetStepIndex()
	local log = C and C.GetLogQuests and C.GetLogQuests()
	e.log = type(log) == "table" and #log or nil
	e.combat = InCombatLockdown and InCombatLockdown() or nil
	e.map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
end

local function frameName(x)
	if type(x) ~= "table" or type(x.GetObjectType) ~= "function" then return nil end
	return x.GetName and x:GetName() or "frame"
end

-- An event's or message's handler by its place among them now: it may be
-- gone by the time the report is made.
local function place(e)
	if type(e.key) == "function" and (e.kind == 1 or e.kind == 2) then e.at, e.of = ns.HandlerPlace(e.kind, e.where, e.key) end
	return e
end

local function spike(key, kind, where, ms, own, d, ...)
	spikes = spikes + 1
	local e = place({ t = now(), key = key, kind = kind, where = where, ms = ms, own = own, depth = d })
	if kind == 3 then e.on = frameName((...)) end
	context(e)
	push(e)
end

-- Runs fn through the plain SafeCall and times it. The probe's own work
-- inside a handler (its children's bookkeeping, noting where timers are
-- made) is `debt`, taken off the handler's time.
local noteSite
-- An OnUpdate script made after login while the probe was off has no made-at
-- name: it is named by the frame it runs on, or that frame's nearest named
-- ancestor ("OnUpdate under Minimap"), once each. (Fitz's 0.4.4 probes showed
-- the minimap route lines' driver as "timer ?": 14 s in 35 minutes.) A timer's
-- callback has no frame and stays as it was.
local function nameByFrame(fn, f)
	if type(f) ~= "table" or type(f.GetObjectType) ~= "function" then return end
	local t = clock()
	local x, hops, name = f, 0, nil
	while x and hops < 8 and not name do
		local n = x.GetName and x:GetName()
		if n then
			name = (hops == 0 and "OnUpdate on " or "OnUpdate under ") .. n
		else
			x, hops = x.GetParent and x:GetParent(), hops + 1
		end
	end
	sites[fn] = name or "OnUpdate on an unnamed frame"
	debt = debt + (clock() - t)
end
local function timed(fn, kind, where, ...)
	-- ns.SafeCall's callers pass functions made anywhere (a module's method, a
	-- follower): noted where they are called from, once each ("call ?" before).
	-- A button's click (Theme/Widgets.lua W.Button, through SafeCall) goes by its label: "call click Search".
	if kind == 4 and sites[fn] == nil then
		local b = ...
		if type(b) == "table" and rawget(b, "psClick") then
			local label = b.Label and b.Label.GetText and b.Label:GetText()
			sites[fn] = "click " .. ((type(label) == "string" and label ~= "") and label or "a button")
		end
	end
	if kind == 4 and sites[fn] == nil and not ns.MadeAt(fn) then noteSite(fn) end
	if kind == 3 and sites[fn] == nil and not ns.MadeAt(fn) then nameByFrame(fn, (...)) end
	local d = depth + 1
	depth = d
	childMs[d] = 0
	local d0 = debt
	-- The Lua heap before an outermost handler: what it allocated (a collection step inside it can only make that
	-- less, never more), against the heap's growth over the frame, says whether a frame's memory was Polestar's.
	local k0 = d == 1 and collectgarbage("count")
	local t0 = clock()
	call(fn, ...)
	local t1 = clock()
	if k0 then
		local k = collectgarbage("count") - k0
		if k > 0 then fOwnKB = fOwnKB + k end
	end
	local ms = t1 - t0 - (debt - d0)
	local own = ms - childMs[d]
	depth = d - 1
	calls = calls + 1
	-- A client hook (ns.Hook) goes by its name: one name, one row, whatever function a widget of that kind holds.
	local key = kind == 5 and where or sites[fn] or fn
	local s = stats[key]
	if not s then
		s = { n = 0, ms = 0, own = 0, max = 0, kind = kind, where = where }
		stats[key] = s
	elseif where ~= s.where then
		s.multi = true
	end
	s.n, s.ms, s.own = s.n + 1, s.ms + ms, s.own + own
	if ms > s.max then s.max = ms end
	if d > 1 then
		childMs[d - 1] = childMs[d - 1] + ms
	else
		fSum, fCalls = fSum + ms, fCalls + 1
		if ms > fMs[3] then
			local i = 3
			while i > 1 and ms > fMs[i - 1] do
				fKey[i], fKind[i], fWhere[i], fMs[i] = fKey[i - 1], fKind[i - 1], fWhere[i - 1], fMs[i - 1]
				i = i - 1
			end
			fKey[i], fKind[i], fWhere[i], fMs[i] = key, kind, where, ms
		end
	end
	if ms >= SPIKE_MS then spike(key, kind, where, ms, own, d, ...) end
	debt = debt + (clock() - t1)
end

local function clearFrame()
	fSum, fCalls, fOwnKB = 0, 0, 0
	for i = 1, 3 do fKey[i], fKind[i], fWhere[i], fMs[i] = nil, nil, nil, 0 end
end

local NAV = "Polestar_Nav"
local navLoaded

-- What happened in a frame outside the handlers the probe wraps, for a slow
-- frame no handler accounts for (#3640: a 416 ms frame came with no name):
-- the addons loaded in it (ADDON_LOADED) and the memory a collection freed.
local frameLoads, lastKB = {}, nil
local function onLoaded(_, event, name)
	if event == "ADDON_LOADED" and #frameLoads < 4 then frameLoads[#frameLoads + 1] = tostring(name) end
end

-- A slow frame among the BIG largest, by the larger of its handlers' time and the profiler's figure for it.
local function keepBig(e)
	local size = max(e.ms, (e.mine or 0) + (e.nav or 0))
	if size < HITCH_MS then return end
	for i = #bigFrames, 1, -1 do
		if bigFrames[i] == e then table.remove(bigFrames, i) end
	end
	e.size = size
	local i = #bigFrames + 1
	while i > 1 and bigFrames[i - 1].size < size do i = i - 1 end
	if i <= BIG then
		table.insert(bigFrames, i, e)
		bigFrames[BIG + 1] = nil
	end
end

-- The profiler's figures for a frame (mine, nav, all, app) put on its slow frame's entry.
local function attach(e, mine, nav, all, app)
	e.mine, e.nav, e.all, e.app = mine, nav, all, app
	local outside = (mine or 0) + (nav or 0) - e.ms
	e.outside = outside >= 1 and outside or nil
	keepBig(e)
end

-- The frame before this one: its handlers' figures and its slow frame's entry, if it had one. The game's
-- profiler's LastTime, read in a frame, is the frame before's (it is not over yet): Fitz's 0.4.4.2 probe
-- showed each slow evaluation twice, once by its handler ("Engine.lua:12878 201.1") and once a frame later
-- as the same time "outside the handlers" ("Polestar 201.3, 199.4 ms outside"). The figures read now go on
-- that frame's entry.
local prev

-- Once a frame: the frame's handlers, then the profiler's figures for the frame before.
local function onFrame()
	local mine, nav, all, app
	if profiler then
		mine = profiler.GetAddOnMetric(ADDON, LAST)
		-- The walking router's frames and timers are its own addon's.
		nav = navLoaded and profiler.GetAddOnMetric(NAV, LAST) or nil
		all = profiler.GetOverallMetric(LAST)
		app = profiler.GetApplicationMetric(LAST)
	end
	local kb = collectgarbage("count")
	-- This frame's slow handlers: its entry now, the profiler's figures for it next frame.
	local e
	if fSum >= FRAME_MS then
		slowFrames = slowFrames + 1
		e = { t = now(), slow = true, ms = fSum, calls = fCalls, top = {}, ownKB = fOwnKB }
		for i = 1, 3 do
			if fKey[i] then e.top[i] = place({ key = fKey[i], kind = fKind[i], where = fWhere[i], ms = fMs[i] }) end
		end
		if #frameLoads > 0 then e.loads = table.concat(frameLoads, ",") end
		-- The Lua heap's change since the last frame: a collection freed it, or the work allocated (time outside the
		-- handlers that allocated nothing was in the client's own calls, not Lua; ownKB is what Polestar's handlers
		-- allocated of it).
		if lastKB and lastKB - kb >= 1024 then e.freedKB = lastKB - kb elseif lastKB and kb - lastKB >= 1024 then e.grewKB = kb - lastKB end
		context(e)
		push(e)
		keepBig(e)
	end
	if mine and prev then
		local theirs = (mine or 0) + (nav or 0)
		if prev.e then
			attach(prev.e, mine, nav, all, app)
		elseif theirs >= FRAME_MS then
			-- The frame before had no slow handlers: a slow frame of the profiler's alone, with what else happened then.
			slowFrames = slowFrames + 1
			local p = { t = prev.t, slow = true, ms = prev.sum, calls = prev.calls, top = {}, ownKB = prev.ownKB,
				loads = prev.loads, freedKB = prev.freedKB, grewKB = prev.grewKB }
			for i, t in ipairs(prev.top) do p.top[i] = place(t) end
			context(p)
			push(p)
			attach(p, mine, nav, all, app)
		end
		if app and app >= HITCH_MS then
			hitches.n = hitches.n + 1
			if app > hitches.worst then hitches.worst = app end
			if prev.sum >= FRAME_MS or theirs >= FRAME_MS then hitches.ours = hitches.ours + 1 end
		end
	end
	-- Kept for the profiler's figures next frame (a frame without slow handlers keeps only what such an entry needs).
	prev = { t = now(), sum = fSum, calls = fCalls, e = e, ownKB = fOwnKB }
	if not e then
		prev.top = {}
		for i = 1, 3 do
			if fKey[i] then prev.top[i] = { key = fKey[i], kind = fKind[i], where = fWhere[i], ms = fMs[i] } end
		end
		if #frameLoads > 0 then prev.loads = table.concat(frameLoads, ",") end
		if lastKB and lastKB - kb >= 1024 then prev.freedKB = lastKB - kb elseif lastKB and kb - lastKB >= 1024 then prev.grewKB = kb - lastKB end
	end
	lastKB = kb
	if #frameLoads > 0 then frameLoads = {} end
	clearFrame()
end

-- Polestar's addons that are loaded.
local function ownAddons()
	local A = C_AddOns or {}
	local count, info, loaded = A.GetNumAddOns or GetNumAddOns, A.GetAddOnInfo or GetAddOnInfo, A.IsAddOnLoaded or IsAddOnLoaded
	local out = { ADDON }
	if not (count and info and loaded) then return out end
	for i = 1, count() or 0 do
		local name = info(i)
		if type(name) == "string" and name ~= ADDON and name:find("^Polestar_") and loaded(name) and ns.OwnAddon(name) then
			out[#out + 1] = name
		end
	end
	return out
end

local function figures(read)
	local out = {}
	for i, m in ipairs(METRICS) do
		local ok, v = pcall(read, M[m])
		if not ok or type(v) ~= "number" then return nil end
		out[i] = v
	end
	return out
end

local function top(metric)
	local ok, list = pcall(profiler.GetTopKAddOnsForMetric, metric, TOP_K)
	if not ok or type(list) ~= "table" then return nil end
	local out = {}
	for _, r in ipairs(list) do
		if type(r) == "table" and type(r.addOnName) == "string" then out[#out + 1] = { name = r.addOnName, v = r.metricValue or 0 } end
	end
	return out
end

-- The profiler's figures now; the first of a run is the baseline the frame
-- counts are taken from.
local function sample()
	if not profiler then return end
	for _, name in ipairs(ownAddons()) do
		local v = figures(function(m) return profiler.GetAddOnMetric(name, m) end)
		if v then
			base[name] = base[name] or v
			last[name] = v
		end
	end
	local all = figures(profiler.GetOverallMetric)
	if all then
		base["*all"] = base["*all"] or all
		overall = all
	end
	local app = figures(profiler.GetApplicationMetric)
	if app then
		base["*game"] = base["*game"] or app
		game = app
	end
	topPeak = top(M.PeakTime) or topPeak
	topSlow = top(M.CountTimeOver10Ms) or topSlow
end

noteSite = function(fn)
	if type(fn) ~= "function" or sites[fn] ~= nil then return end
	local t = clock()
	sites[fn] = type(debugstack) == "function" and ns.OurSite(debugstack(2, 12, 0) or "", SKIP) or false
	debt = debt + (clock() - t)
end

-- While on, handlers made are noted where they are made.
local function wrapMaking()
	plain.RegisterEvent, plain.On, plain.Safe = ns.RegisterEvent, ns.On, ns.Safe
	ns.RegisterEvent = function(event, fn, unit)
		noteSite(fn)
		return plain.RegisterEvent(event, fn, unit)
	end
	ns.On = function(msg, fn)
		noteSite(fn)
		return plain.On(msg, fn)
	end
	ns.Safe = function(fn)
		noteSite(fn)
		return plain.Safe(fn)
	end
	-- The walking router's searches: a slice every frame while one runs
	-- (Polestar_Nav's PathJobs, scheduled with Path.after, bare C_Timer).
	local Path = Polestar_NavEngine
	if type(Path) == "table" and type(Path.after) == "function" then
		plain.navPath, plain.navAfter = Path, Path.after
		Path.after = function(fn)
			noteSite(fn)
			return plain.navAfter(function(...) timed(fn, 3, nil, ...) end)
		end
	end
end

local function unwrapMaking()
	ns.RegisterEvent, ns.On, ns.Safe = plain.RegisterEvent, plain.On, plain.Safe
	if plain.navPath then plain.navPath.after = plain.navAfter end
	plain.navPath, plain.navAfter = nil, nil
end

local function reset()
	stats, sites, calls = {}, setmetatable({}, { __mode = "k" }), 0
	ring, ringHead, ringCount, spikes, slowFrames, bigFrames = {}, 0, 0, 0, 0, {}
	hitches = { n = 0, ours = 0, worst = 0 }
	base, last, overall, game, topPeak, topSlow = {}, {}, nil, nil, nil, nil
	depth, debt, prev = 0, 0, nil
	clearFrame()
end
reset()

-- The probe's own cost per call: CALIBRATE empty calls timed, against as
-- many through the plain SafeCall.
local function noop() end
local function calibrate()
	local t = clock()
	for _ = 1, CALIBRATE do call(noop) end
	local bare = clock() - t
	t = clock()
	for _ = 1, CALIBRATE do timed(noop, 4, nil) end
	local probed = clock() - t
	cost = max(0, probed - bare) / CALIBRATE
	stats[noop] = nil
	calls, debt = 0, 0
	clearFrame()
end

function Perf.IsOn() return on end
function Perf.Cost() return cost end

function Perf.Start()
	if on then return true end
	if type(debugprofilestop) ~= "function" then return false end
	clock = debugprofilestop
	M = Enum and Enum.AddOnProfilerMetric
	LAST = M and M.LastTime
	profiler = nil
	local P = C_AddOnProfiler
	if LAST and P and P.GetAddOnMetric and P.GetOverallMetric and P.GetApplicationMetric and P.GetTopKAddOnsForMetric
		and (not P.IsEnabled or P.IsEnabled()) and pcall(P.GetAddOnMetric, ADDON, LAST) then
		profiler = P
		local loaded = C_AddOns and C_AddOns.IsAddOnLoaded
		navLoaded = loaded and loaded(NAV) and pcall(P.GetAddOnMetric, NAV, LAST) or false
	end
	reset()
	startedAt, stoppedAt = GetTime() or 0, nil
	calibrate()
	on, ran = true, true
	sample()
	wrapMaking()
	ns.SetProbe(timed)
	watcher = watcher or CreateFrame("Frame")
	watcher:SetScript("OnUpdate", onFrame)
	watcher:SetScript("OnEvent", onLoaded)
	watcher:RegisterEvent("ADDON_LOADED")
	frameLoads, lastKB = {}, nil
	-- Not ns.NewTicker: the probe's own sampling stays out of what it times.
	sampler = C_Timer.NewTicker(SAMPLE_EVERY, function() call(sample) end)
	return true
end

function Perf.Stop()
	if not on then return end
	on = false
	stoppedAt = GetTime() or 0
	ns.SetProbe(nil)
	unwrapMaking()
	watcher:SetScript("OnUpdate", nil)
	watcher:UnregisterEvent("ADDON_LOADED")
	if sampler then sampler:Cancel() end
	sampler = nil
	call(sample)
end

function Perf.Reset()
	local was = on
	if was then Perf.Stop() end
	ran = false
	reset()
	if was then Perf.Start() end
end

---------------------------------------------------------------------------
-- The report
---------------------------------------------------------------------------

-- Polestar's functions by their names in its tables ("Nav.Refresh"), two
-- tables deep; built for each report.
local function nameMap()
	local names = {}
	local function walk(prefix, t, level)
		local n = 0
		for k, v in pairs(t) do
			n = n + 1
			if n > 2000 then break end
			if type(k) == "string" then
				if type(v) == "function" then
					if names[v] == nil then names[v] = prefix .. k end
				elseif type(v) == "table" and level < 2 and k:find("^%u") and rawget(v, 0) == nil then
					walk(prefix .. k .. ".", v, level + 1)
				end
			end
		end
	end
	walk("", ns, 0)
	return names
end

local names

-- at, of: its place among its event's handlers when the spike came (place).
local function label(key, kind, where, at, of)
	if type(key) ~= "string" then key = ns.MadeAt(key) or key end
	if type(key) == "string" then return (key:gsub("^" .. ADDON .. "/", "")) end
	local n = names and names[key]
	if n then return n end
	if not at and where and (kind == 1 or kind == 2) then at, of = ns.HandlerPlace(kind, where, key) end
	if at then return fmt("#%d/%d", at, of) end
	return "?"
end

-- "QUEST_LOG_UPDATE #3/14", "msg STEP_CHANGED Engine.Refresh", "timer
-- Nav/Nav.lua:259"; `multi` marks a handler of more than one event.
local function handler(key, kind, where, multi, at, of)
	if kind == 5 then return tostring(where) end
	local head = kind == 1 and where or kind == 2 and ("msg " .. tostring(where)) or KIND[kind] or "?"
	return head .. (multi and "+" or "") .. " " .. label(key, kind, where, at, of)
end

local function ms1(v) return fmt("%.1f", v or 0) end

local function duration(s)
	s = floor(s or 0)
	if s >= 3600 then return fmt("%dh%02dm", floor(s / 3600), floor(s % 3600 / 60)) end
	if s >= 60 then return fmt("%dm%02ds", floor(s / 60), s % 60) end
	return s .. "s"
end

local function contextText(e)
	local parts = {}
	if e.step then parts[#parts + 1] = "step " .. e.step end
	if e.log then parts[#parts + 1] = "log " .. e.log end
	if e.combat then parts[#parts + 1] = "combat" end
	if e.map then parts[#parts + 1] = "map " .. e.map end
	return concat(parts, " ")
end

local function spikeText(e)
	local s
	if e.slow then
		local tops = {}
		for i, t in ipairs(e.top) do tops[i] = handler(t.key, t.kind, t.where, nil, t.at, t.of) .. " " .. ms1(t.ms) end
		s = fmt("frame %s ms in %d calls", ms1(e.ms), e.calls)
		if e.mine then
			s = s .. fmt(" (profiler: Polestar %s%s, addons %s, game %s)", ms1(e.mine), e.nav and (", Polestar_Nav " .. ms1(e.nav)) or "", ms1(e.all), ms1(e.app))
		end
		if #tops > 0 then s = s .. ": " .. concat(tops, ", ") end
		if e.outside then s = s .. fmt("; %s ms outside the handlers", ms1(e.outside)) end
		if e.loads then s = s .. "; loaded " .. e.loads end
		if e.freedKB then s = s .. fmt("; garbage collected %.1f MB", e.freedKB / 1024) end
		if e.grewKB then s = s .. fmt("; Lua memory grew %.1f MB (Polestar's handlers %.1f MB)", e.grewKB / 1024, (e.ownKB or 0) / 1024) end
	else
		s = fmt("%s %s ms (own %s)", handler(e.key, e.kind, e.where, nil, e.at, e.of), ms1(e.ms), ms1(e.own))
		if e.depth > 1 then s = s .. " nested" end
		if e.on then s = s .. " on " .. e.on end
	end
	local c = contextText(e)
	return c ~= "" and (s .. " · " .. c) or s
end

-- The spikes, oldest first.
local function spikeList()
	local out = {}
	for i = ringCount - 1, 0, -1 do
		out[#out + 1] = ring[(ringHead - 1 - i) % RING + 1]
	end
	return out
end

local function byTotal()
	local list = {}
	for key, s in pairs(stats) do list[#list + 1] = { key = key, s = s } end
	sort(list, function(a, b) return a.s.ms > b.s.ms end)
	return list
end

local function worst(list, frames)
	local w
	for _, e in ipairs(list) do
		if (e.slow == true) == frames and (not w or e.ms > w.ms) then w = e end
	end
	return w
end

local function headLine()
	local span = (stoppedAt or GetTime() or 0) - (startedAt or 0)
	return fmt("Perf: %s %s · %d calls · %d over %d ms · %d frames over %d ms · %d game hitches over %d ms (Polestar in %d) · probe %s us a call",
		on and "on" or "off", duration(span), calls, spikes, SPIKE_MS, slowFrames, FRAME_MS, hitches.n, HITCH_MS, hitches.ours, fmt("%.1f", (cost or 0) * 1000))
end

-- One addon's profiler figures: average and peak in ms, frames over 5, 10,
-- 50 and 100 ms since the probe started.
local function figuresText(v, b)
	b = b or v
	return fmt("avg %s peak %s >5ms %d >10ms %d >50ms %d >100ms %d", fmt("%.2f", v[1]), ms1(v[2]),
		v[3] - b[3], v[4] - b[4], v[5] - b[5], v[6] - b[6])
end

local function topText(list)
	local out = {}
	for i, r in ipairs(list or {}) do out[i] = r.name .. " " .. ms1(r.v) end
	return concat(out, ", ")
end

local function topCount(list)
	local out = {}
	for i, r in ipairs(list or {}) do out[i] = r.name .. " " .. floor(r.v) end
	return concat(out, ", ")
end

-- Whether the probe ran this session (its figures stay after it is off).
function Perf.Ran() return ran end

-- The compact section for /polestar report: nil when the probe has not run
-- this session.
function Perf.ReportLines()
	if not ran then return nil end
	if on then call(sample) end
	names = nameMap()
	local list = spikeList()
	local out = { headLine() }
	local w = worst(list, false)
	if w then out[#out + 1] = "  worst call: " .. spikeText(w) end
	local f = bigFrames[1] or worst(list, true)
	if f then out[#out + 1] = "  worst frame: " .. spikeText(f) end
	local totals, parts = byTotal(), {}
	for i = 1, math.min(3, #totals) do
		local t = totals[i]
		parts[i] = fmt("%s %s ms/%d max %s", handler(t.key, t.s.kind, t.s.where, t.s.multi), ms1(t.s.ms), t.s.n, ms1(t.s.max))
	end
	if #parts > 0 then out[#out + 1] = "  most time: " .. concat(parts, " · ") end
	local mine = last[ADDON]
	if mine then
		out[#out + 1] = "  profiler: Polestar " .. figuresText(mine, base[ADDON]) .. (topSlow and #topSlow > 0 and (" · most >10ms: " .. topCount(topSlow)) or "")
	end
	names = nil
	return out
end

-- Everything, for /polestar perf report.
function Perf.ReportText()
	if not ran then return nil end
	if on then call(sample) end
	names = nameMap()
	local out = { "Polestar " .. tostring(ns.version or "dev") .. " perf probe", headLine() }
	if next(last) then
		out[#out + 1] = "Profiler (avg and peak in ms; frames over 5/10/50/100 ms since the probe started):"
		local own = {}
		for name in pairs(last) do own[#own + 1] = name end
		sort(own)
		for _, name in ipairs(own) do out[#out + 1] = "  " .. name .. ": " .. figuresText(last[name], base[name]) end
		if overall then out[#out + 1] = "  all addons: " .. figuresText(overall, base["*all"]) end
		if game then out[#out + 1] = "  game: " .. figuresText(game, base["*game"]) end
		if topPeak and #topPeak > 0 then out[#out + 1] = "  top peak: " .. topText(topPeak) end
		if topSlow and #topSlow > 0 then out[#out + 1] = "  most frames >10ms: " .. topCount(topSlow) end
	else
		out[#out + 1] = "Profiler: not available on this client"
	end
	local totals = byTotal()
	if #totals > 0 then
		out[#out + 1] = "Most time (ms total / calls, own, max):"
		for i = 1, math.min(10, #totals) do
			local t = totals[i]
			out[#out + 1] = fmt("  %s %s/%d own %s max %s", handler(t.key, t.s.kind, t.s.where, t.s.multi), ms1(t.s.ms), t.s.n, ms1(t.s.own), ms1(t.s.max))
		end
	end
	local list = spikeList()
	if #list > 0 then
		local from = max(1, #list - 14)
		out[#out + 1] = fmt("Spikes (the last %d of %d, time since the probe started):", #list - from + 1, spikes + slowFrames)
		for i = from, #list do
			out[#out + 1] = fmt("  %s %s", duration(list[i].t), spikeText(list[i]))
		end
		if list[#list].guide then out[#out + 1] = "Guide at the last spike: " .. tostring(list[#list].guide) end
	end
	if #bigFrames > 0 then
		out[#out + 1] = fmt("Largest frames (%d ms or more, largest first):", HITCH_MS)
		for _, e in ipairs(bigFrames) do out[#out + 1] = fmt("  %s %s", duration(e.t), spikeText(e)) end
	end
	names = nil
	return concat(out, "\n")
end

-- Read-only views for tests.
function Perf.Stats()
	local out = {}
	names = nameMap()
	for key, s in pairs(stats or {}) do out[handler(key, s.kind, s.where, s.multi)] = s end
	names = nil
	return out
end
function Perf.Spikes() return spikeList() end
function Perf.Calls() return calls end

ns.RegisterCommand("perf", function(rest)
	local arg = (rest or ""):lower()
	if arg == "" then arg = on and "off" or "on" end
	if arg == "on" then
		if Perf.Start() then
			ns.Print(L["Perf probe on: Polestar now times its own work. Play as usual, then type /polestar report and paste it."])
		else
			ns.Print(L["The perf probe needs debugprofilestop, which this client does not have."])
		end
	elseif arg == "off" then
		Perf.Stop()
		ns.Print(L["Perf probe off. What it measured stays in /polestar report until you reload."])
	elseif arg == "report" then
		local text = Perf.ReportText()
		if text then
			ns.Fire("SHOW_COPY", L["Polestar perf report"], text)
		else
			ns.Print(L["The perf probe has not run yet: type /polestar perf to start it."])
		end
	elseif arg == "reset" then
		Perf.Reset()
		ns.Print(L["Perf probe: measurements cleared."])
	elseif arg == "login" then
		-- What this session's login cost (Core/Perf.lua's login times), measured whether the probe ran or not.
		local text = ns.LoginTimes and ns.LoginTimes.Text()
		if text then ns.Fire("SHOW_COPY", L["Polestar login times"], text) end
	else
		ns.Print(L["/polestar perf: on, off, report or reset"])
		ns.Print(L["/polestar perf login: what this login or /reload cost Polestar"])
	end
end, L["Find what makes your game stutter: times Polestar's own work (on, off, report, reset)"], true)

---------------------------------------------------------------------------
-- Login times
---------------------------------------------------------------------------

-- What a login or /reload cost Polestar, taken every session without asking
-- (a clock read around each lifecycle callback and each addon Polestar loads,
-- Core/Init.lua's ns.LoginStamps, and one OnUpdate for the first WINDOW
-- seconds in the world), so a player who finds logging in slow can send real
-- numbers: /polestar perf login shows them to copy, and /polestar report
-- carries them when the login was slow (UI/Report.lua; LoginTimes.Slow).
--
--   LoginTimes.Lines() -> { line, ... } | nil before Polestar's files are done
--     Polestar's files (and saved variables) and the Lua memory they grew by;
--     the setup (ADDON_LOADED) and login (PLAYER_LOGIN) stages and their
--     slowest callbacks by file and line; the addons Polestar loaded, each
--     with its time and memory, and when for one loaded after the first
--     WINDOW seconds in the world (a walking map loaded on the first walk);
--     the first WINDOW seconds in the world: frames, the slowest, those over
--     50 and 100 ms, the Lua memory then and after, and the game's addon
--     profiler's figures for Polestar when the client has it.
--   LoginTimes.Text() -> the lines as one text, with a heading
--   LoginTimes.Slow() -> whether Polestar's files, setup and login took
--     SLOW_MS or more together, an addon it loaded took LOAD_MS or more, or a
--     frame of the first WINDOW seconds in the world went over 100 ms
--
-- Nothing personal: no names, realms or positions.
do
	local LoginTimes = {}
	ns.LoginTimes = LoginTimes

	local WINDOW = 10 -- seconds watched after the first PLAYER_ENTERING_WORLD
	LoginTimes.SLOW_MS, LoginTimes.LOAD_MS = 1000, 250
	local times = ns.LoginStamps
	local stamp = debugprofilestop

	local function ms(v)
		if type(v) ~= "number" then return "?" end
		if v >= 1000 then return fmt("%.1f s", v / 1000) end
		return fmt("%d ms", floor(v + 0.5))
	end

	local function mb(kb, sign)
		if type(kb) ~= "number" then return "?" end
		return fmt(sign and "%+.1f MB" or "%.1f MB", kb / 1024)
	end

	local function since(t)
		local s = floor(t / 1000 + 0.5)
		if s < 60 then return s .. "s" end
		return fmt("%dm%02ds", floor(s / 60), s % 60)
	end

	-- A callback by its file and line ("Core/Engine.lua:21777").
	local function where(fn)
		if type(fn) ~= "function" or not (debug and debug.getinfo) then return "?" end
		local ok, info = pcall(debug.getinfo, fn, "S")
		if not ok or type(info) ~= "table" then return "?" end
		local src = tostring(info.source or ""):gsub("\\", "/")
		src = src:match("AddOns/" .. ADDON .. "/(.+)$") or src:match("([^/]+/[^/]+)$") or src
		return src .. ":" .. tostring(info.linedefined or "?")
	end

	local function slowest(stage)
		local s = times[stage]
		if not s then return nil end
		local out = {}
		for i, e in ipairs(s.slow) do out[i] = where(e.fn) .. " " .. ms(e.ms) end
		return concat(out, ", ")
	end

	-- The first WINDOW seconds in the world.
	local watch
	local function profilerFigures()
		local P, M = C_AddOnProfiler, Enum and Enum.AddOnProfilerMetric
		if not (P and M and P.GetAddOnMetric and M.PeakTime and M.CountTimeOver50Ms) then return nil end
		if P.IsEnabled and not P.IsEnabled() then return nil end
		local ok1, peak = pcall(P.GetAddOnMetric, ADDON, M.PeakTime)
		local ok2, over = pcall(P.GetAddOnMetric, ADDON, M.CountTimeOver50Ms)
		if not (ok1 and ok2 and type(peak) == "number" and type(over) == "number") then return nil end
		return { peak = peak, over50 = over }
	end

	-- The watch ends after WINDOW seconds, or sooner when Polestar is hidden
	-- (nothing of Polestar's runs an OnUpdate while hidden): `hidden` then.
	local function finish(hidden)
		local w = times.world
		if not w or w.done then return end
		w.done, w.hidden = true, hidden or nil
		if watch then watch:SetScript("OnUpdate", nil) end
		w.afterKB = collectgarbage("count")
		w.profiler = profilerFigures()
	end

	local function onUpdate(_, elapsed)
		local w = times.world
		local d = (elapsed or 0) * 1000
		w.frames = w.frames + 1
		if d > w.worst then w.worst, w.worstAt = d, w.seconds end
		if d > 50 then w.over50 = w.over50 + 1 end
		if d > 100 then w.over100 = w.over100 + 1 end
		w.seconds = w.seconds + (elapsed or 0)
		if w.seconds >= WINDOW then finish() end
	end

	ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
		if times.world or not stamp then return end
		times.world = { at = stamp(), kb = collectgarbage("count"), frames = 0, seconds = 0, worst = 0, worstAt = 0, over50 = 0, over100 = 0 }
		if ns.Hidden and ns.Hidden() then return finish(true) end
		watch = watch or CreateFrame("Frame")
		watch:SetScript("OnUpdate", onUpdate)
	end)
	ns.On("POLESTAR_HIDDEN", function(hidden) if hidden then finish(true) end end)

	function LoginTimes.Lines()
		if not times.files then return nil end
		local out = {}
		local head = fmt("Login: Polestar's files %s %s", ms(times.files), mb(times.filesKB, true))
		if times.init then head = head .. " · setup " .. ms(times.init.ms) end
		if times.login then head = head .. " · login " .. ms(times.login.ms) end
		local w = times.world
		if w and times.start then head = head .. " · in the world " .. ms(w.at - times.start) .. " after the first file" end
		out[1] = head
		local parts = {}
		local s = slowest("login")
		if s and s ~= "" then parts[#parts + 1] = "login: " .. s end
		s = slowest("init")
		if s and s ~= "" then parts[#parts + 1] = "setup: " .. s end
		if #parts > 0 then out[#out + 1] = "  slowest " .. concat(parts, "; ") end
		local loads = {}
		for _, e in ipairs(times.loads) do
			local later = w and e.at and e.at - w.at > WINDOW * 1000 and (" at " .. since(e.at - w.at)) or ""
			loads[#loads + 1] = fmt("%s %s %s%s", e.name, ms(e.ms), mb(e.kb, true), later)
		end
		if #loads > 0 then out[#out + 1] = "  loaded " .. concat(loads, ", ") end
		if w then
			local line = fmt("  first %d s in the world: %d frames, slowest %s at %.1f s, %d over 50 ms, %d over 100 ms · Lua %s",
				WINDOW, w.frames, ms(w.worst), w.worstAt, w.over50, w.over100, mb(w.kb))
			if w.afterKB then line = line .. " -> " .. mb(w.afterKB) end
			if w.profiler then line = line .. fmt(" · profiler: Polestar peak %s, %d frame%s over 50 ms", ms(w.profiler.peak), w.profiler.over50, w.profiler.over50 == 1 and "" or "s") end
			if w.hidden then
				line = line .. fmt(" (watched %.1f s: Polestar was hidden)", w.seconds)
			elseif not w.done then
				line = line .. " (still watching)"
			end
			out[#out + 1] = line
		end
		return out
	end

	function LoginTimes.Slow()
		if not times.files then return false end
		local own = times.files + (times.init and times.init.ms or 0) + (times.login and times.login.ms or 0)
		if own >= LoginTimes.SLOW_MS then return true end
		for _, e in ipairs(times.loads) do
			if (e.ms or 0) >= LoginTimes.LOAD_MS then return true end
		end
		return times.world ~= nil and times.world.over100 > 0
	end

	function LoginTimes.Text()
		local lines = LoginTimes.Lines()
		if not lines then return nil end
		return "Polestar " .. tostring(ns.version or "dev") .. " login times\n" .. concat(lines, "\n")
	end
end
