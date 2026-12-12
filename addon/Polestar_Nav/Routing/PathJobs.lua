-- Polestar's walking router. Started from Shortest Path Forever v1.16.0 (b1ad5bd) by Cillian Berragan (GPL-3.0-or-later); modified for Polestar since 2026-10-16.
-- Routing/PathJobs.lua: Copyright (C) 2026 Cillian Berragan (https://github.com/cjber/shortest-path-forever); Polestar's
-- changes Copyright (c) 2026 The Polestar authors. This program is free software: you can redistribute it and/or modify
-- it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3
-- of the License, or (at your option) any later version. It is distributed WITHOUT ANY WARRANTY; see the GNU General
-- Public License in this folder's LICENSE.
---@class SPFNamespace
local ns = select(2, ...)

-- Coroutine-sliced walking searches: Path.lua's searches share one frame budget. Cancelled and released jobs give up
-- their scratch; a paused job keeps it.
---@class SPFPath
local Path = ns.Path
local Grid, Search = ns.PathGrid, ns.PathSearch
local clock, Deadline, Expansions = Grid.clock, Grid.Deadline, Grid.Expansions
local start, scratch, Spare, options = Search.start, Search.scratch, Search.Spare, Search.options

-- Slices share one frame budget, including callbacks that replan from newly settled costs. A drawn search (Find: the
-- arrow's walk, a leg's path) and a surface prefetch come first: while one is queued, the cost-only work (FindMany
-- batches such as Nav/Walk.lua's Walk.Measure, FindCost) waits, so a new waypoint's walk is drawn before the planner's
-- measures run. Within each class the jobs take turns.
local queue = {}
-- scheduled: the GetTime() the next pump was armed at (Path.after), false while none is; pumped: a pump ran since the
-- last Path.Busy().
local scheduled, pumped = false, false
local pump, combatWait, taxiWait, schedule
local lastAt, lastSpent, prevSpent, lastDelta

local function onTaxi()
	if not UnitOnTaxi then
		return false
	end
	local v = UnitOnTaxi("player")
	if issecretvalue and issecretvalue(v) then
		return false
	end
	return v and true or false
end

local function notify(job, callback, points, cost)
	if callback then
		table.insert(queue, 1, {
			co = coroutine.create(start),
			notify = callback,
			owner = job,
			points = points,
			cost = cost,
			frames = 0,
			cpu = 0,
		})
	end
end

-- An armed pump that hasn't run within Path.pumpLate seconds is lost (#4149: every search then waited for it, the
-- arrow on "Finding a walking route" until a reload): the next schedule() after that (a search asked or resumed, or
-- the watch below) arms another. Each arm is its generation's function, so a lost pump that runs after all does
-- nothing and two pumps never share a frame. Path.after failing counts as a lost arm, tried again Path.pumpLate
-- later, and goes to the error frame: thrown back to the caller it was lost under Nav/Walk.lua's pcall.
Path.pumpLate = 1
local generation, arm = 0, nil
local function newArm()
	generation = generation + 1
	local mine = generation
	arm = function()
		if mine == generation then
			pump()
		end
	end
end
newArm()

local watch
local function waitForTaxi()
	lastAt = nil
	if watch then
		watch:Hide()
	end
	if not CreateFrame then
		return
	end
	if not taxiWait then
		taxiWait = CreateFrame("Frame")
		taxiWait:SetScript("OnEvent", function(self)
			self:UnregisterEvent("PLAYER_CONTROL_GAINED")
			if #queue == 0 then
				return
			end
			if onTaxi() then
				if C_Timer and C_Timer.After then
					C_Timer.After(0.2, function()
						if #queue > 0 then
							schedule()
						end
					end)
				else
					self:RegisterEvent("PLAYER_CONTROL_GAINED")
				end
				return
			end
			schedule()
		end)
	end
	taxiWait:RegisterEvent("PLAYER_CONTROL_GAINED")
end

schedule = function()
	if #queue == 0 then
		return
	end
	if onTaxi() then
		waitForTaxi()
		return
	end
	if watch then
		watch:Show()
	end
	local t = GetTime and GetTime() or 0
	if scheduled then
		if t - scheduled < Path.pumpLate then
			return
		end
		newArm()
	end
	scheduled = t
	local ok, err = pcall(Path.after, arm)
	if not ok then
		newArm()
		geterrorhandler()(err)
	end
end

-- The watch: while searches are queued, a look each frame for a lost pump when nothing else asks. Hidden at rest.
if CreateFrame then
	watch = CreateFrame("Frame")
	watch:Hide()
	watch:SetScript("OnUpdate", function(self)
		if #queue == 0 then
			self:Hide()
		elseif scheduled then
			schedule()
		end
	end)
end

-- A job the player waits to see (a drawn path or the floor under them), against cost-only work.
local function foreground(job)
	return job ~= nil and not job.background and (job.notify ~= nil or job.prefetch or job.waiting or (job.targets == nil and not job.costOnly))
end

-- The queue index of the next job to slice: an answer's callback first (it searches nothing), then an urgent job
-- (job.urgent, set by the caller on a handle: the walk the arrow is on, Polestar's Nav/Walk.lua) with the whole
-- budget, an urgent sketch (Path.FindCoarse: the arrow's walk's shape, over the entrance graph alone) before the
-- urgent search, so the shape is drawn in the first slice and the path replaces it; then the first foreground one,
-- else the first; and whether another job of the same class stays queued (it then gets half the budget, the rest
-- left for the others). An urgent search waits for nobody: while the player walks on, every frame it shares is yards
-- it lands behind them.
local function nextJob()
	local first, urgent
	for i = 1, #queue do
		local job = queue[i]
		if job.notify then
			return i, false
		end
		if job.urgent and not job.cancelled and (not urgent or (job.coarseOnly and not queue[urgent].coarseOnly)) then
			urgent = i
		end
	end
	if urgent then
		return urgent, false
	end
	for i = 1, #queue do
		if foreground(queue[i]) then
			if first then
				return first, true
			end
			first = i
		end
	end
	if first then
		return first, false
	end
	return 1, #queue > 1
end

-- The frame budget is Path.budget (PathGrid.lua) at 60 fps or more: a search costs a fast frame at most that much,
-- so a fast frame is never doubled (0.3.1 grew it to 8 ms at 100 fps or more, halving the frame rate while a search
-- ran). Below 60 fps, when the game's own frame already exceeds the display period, slices are capped to
-- Path.lowFpsBudget (or Path.lowFpsRushBudget during a new goal's rush) rather than scaled up, so a slow frame is
-- never stretched into a visible hitch. Searches wait out combat (pump), and for Path.calmSeconds after any fight
-- ends take Path.calmBudget a frame: the kill that ends a fight is when the game, the guide and the quest log all
-- update at once (loot, the quest log, a walk asked in the fight).
Path.sliceMax = 4
Path.lowFpsBudget = 2.5
Path.lowFpsRushBudget = 3
local function frameBudget(ms, rush)
	local cap = rush and Path.lowFpsRushBudget or Path.lowFpsBudget
	return math.min(ms, cap, Path.sliceMax)
end
-- Every search's and batch's whole budget (pump): Path.jobBudget expansions, then it gives up ("budget"). A search
-- that can't finish otherwise took 3-4 ms of every frame for as long as it ran (Fitz's 0.4.3-rc probe: one batch,
-- 571,000 expansions, 3.4 s of slices over 19 s, #3451); the arrow's searches on the route-speed and stretch scenes
-- take 10,000-60,000, the planner's widest batches 100,000-600,000. Counted in expansions, not milliseconds, so a
-- slow machine or a cluster's decode never cuts a search a fast one finishes. Path.manyCap (Path.lua) ends a batch
-- by the same count between its places; this ends any search inside one.
Path.jobBudget = 1000000
Path.calmBudget = 1
Path.calmSeconds = 1
Path.bgBudget = 1.5
Path.bgSlowBudget = 1.0
local calmUntil = 0
if CreateFrame then
	local calm = CreateFrame("Frame")
	calm:RegisterEvent("PLAYER_REGEN_ENABLED")
	calm:SetScript("OnEvent", function()
		calmUntil = (GetTime and GetTime() or 0) + Path.calmSeconds
	end)
end
-- A new goal the arrow has no path for yet (Path.Rush(true), Polestar's Nav/Walk.lua: a new target, spot or route
-- leg) takes Path.rushBudget a frame for up to Path.rushSeconds, until its first path is in (Path.Rush(false)): the
-- "Finding a walking route" wait after a step change is that much shorter, and a moment of slower frames then is
-- what the player is waiting through anyway. The seconds count from the first frame a search runs: a goal set in a
-- fight (the kill that completes a step) waits out the fight and is rushed after it (0.4.2's rush had run out by
-- then), within Path.rushHold seconds of the ask. It comes before the calm after a fight: the kill that completes a
-- step is the step change the player waits on (0.4.2 took 1 ms a frame for that second).
Path.rushBudget = 4
Path.rushSeconds = 2
Path.rushHold = 30
local rushAsked, rushUntil -- GetTime() of the ask (nil: no rush), of the rush's end (nil: not started)
function Path.Rush(on)
	rushAsked, rushUntil = on and GetTime and GetTime() or nil, nil
end
local function rushing(t)
	if not rushAsked or t - rushAsked > Path.rushHold then return false end
	rushUntil = rushUntil or t + Path.rushSeconds
	return t < rushUntil
end
-- Frame headroom (#3640): a slice is cut to what the game's own frame leaves of the display's period, so a search
-- never turns a frame that fits into one that misses. The pump runs once a frame at the same point of it, so the
-- clock between two pumps (debugprofilestop) is the whole last frame; less the last slice, it is the game's own
-- (everything else: the game, other addons, Polestar's other handlers). The slice is the period (Path.frameMs, a 60
-- Hz display's) less that and Path.headroomMargin, at most the budget above (rush, calm or the usual one) and at least
-- Path.sliceMin: on a loaded machine there are shorter slices, never none. Fitz's 0.4.2.2 report (15.67 ms game
-- frames, 4.5 ms slices) turned each such frame into a 20 ms one. Two cases the clock can't price so:
--   - a frame held to the display's period (vsync): every frame that fits takes exactly Path.frameMs, whatever the
--     game's share, and the formula would shrink the slice to the floor for nothing. Two frames in a row at the
--     period, apart by less than half the change in the slices they held (the frame did not follow the slice), say
--     so; two at the period with the same slice can't tell, so the next slice is doubled once to ask (at most once
--     every Path.lockHold seconds). Held to the period, the slice grows by Path.lockGrow a frame up to the budget
--     while frames keep fitting, a frame that runs to two periods right after one that fitted (a refresh missed
--     after a slice) halves it, and it then holds for Path.lockHold seconds before it grows again, so a missed
--     refresh comes back seconds apart, not every few frames. A frame at neither ends the hold to the period;
--   - a frame that already misses the period (under 60 fps), two in a row (one is a missed refresh): cap slices at
--     Path.lowFpsBudget (Path.lowFpsRushBudget during a rush) instead of scaling up, so slow frames stay smooth.
-- After a pause (the queue empty, combat) the first slice has no last frame to go by: it takes the room the last
-- slice had, if that was within Path.roomSeconds, else Path.sliceMin (the next frame has a frame to go by).
local DEFAULT_FRAME_MS = 1000 / 60
Path.frameMs = DEFAULT_FRAME_MS
Path.frameMsMin = 4
Path.frameMsMax = 20
Path.headroomMargin = 0.5
Path.sliceMin = 0.5
Path.lockTolerance = 0.25
Path.lockGrow = 1.25
Path.lockHold = 2
Path.roomSeconds = 30
-- The previous pump's clock() (nil: no pump last frame), the ms it and the one before spent, the frame before it.
-- (Declared at file top so waitForTaxi shares the same upvalue.)
local adaptedFrameMs = DEFAULT_FRAME_MS
local lockSlice, lockHeld = nil, 0 -- the slice while frames are held to the period (nil: not held); GetTime() it holds to
local probeAt = 0 -- GetTime() before which no slice is doubled to ask whether frames are held to the period
local room, roomAt = math.huge, -math.huge -- the last frame's room for a slice (ms; huge: no limit) and its GetTime()
Path.burstEvery, Path.burstBudget = 4, 3.5
local lastBurst, rushFrames = false, 0 -- the last slice was a rush burst (below); frames sliced in rushes
local function clampPeriod(ms)
	local lo, hi = Path.frameMsMin or 4, Path.frameMsMax or 20
	if ms < lo then return lo elseif ms > hi then return hi end
	return ms
end
local function targetPeriod(delta, spent)
	if Path.frameMs ~= DEFAULT_FRAME_MS then
		return Path.frameMs
	end
	local fps = GetFramerate and GetFramerate()
	local sample
	if type(fps) == "number" and fps > 60 then
		sample = clampPeriod(1000 / fps)
	elseif delta and delta >= (Path.frameMsMin or 4) and delta <= 12.5 and delta - (spent or 0) > 0.5 then
		sample = clampPeriod(delta)
	elseif delta and delta > 12.5 and delta <= (Path.frameMsMax or 20) then
		sample = DEFAULT_FRAME_MS
	end
	if sample then
		adaptedFrameMs = adaptedFrameMs * 0.8 + sample * 0.2
		if math.abs(adaptedFrameMs - sample) < 0.05 then adaptedFrameMs = sample end
	end
	return clampPeriod(adaptedFrameMs)
end
function Path.EffectiveFrameMs()
	return Path.frameMs ~= DEFAULT_FRAME_MS and Path.frameMs or clampPeriod(adaptedFrameMs)
end
local function headroom(budget, now, t, rush)
	local at, spent, before = lastAt, lastSpent, lastDelta
	local tol, low = Path.lockTolerance, Path.sliceMin
	if not at then
		lastDelta = nil
		local fps = GetFramerate and GetFramerate()
		local slow = type(fps) == "number" and fps > 0 and fps < 60
		if t - roomAt > Path.roomSeconds then return math.min(budget, low), slow end
		local cap = room == math.huge and budget or math.max(low, math.min(budget, room))
		if slow then
			return math.min(cap, frameBudget(budget, rush)), true
		end
		return cap
	end
	local delta = now - at
	local period = targetPeriod(delta, spent)
	lastDelta, roomAt = delta, t
	local abs = math.abs
	local fitted = before and abs(before - period) <= tol
	if abs(delta - period) <= tol and (lockSlice or fitted and prevSpent
		and abs(spent - prevSpent) > 0.2 and abs(delta - before) < abs(spent - prevSpent) / 2) then
		local slice = lockSlice or math.max(low, spent)
		if t >= lockHeld then slice = slice * Path.lockGrow end
		lockSlice = math.min(slice, budget)
		room = lockSlice
		return math.max(low, lockSlice)
	end
	if lockSlice and abs(delta - 2 * period) <= 2 * tol and spent > 0 then
		-- A burst's missed refresh was asked for: it says nothing of the slice that fits.
		if not lastBurst then lockSlice, lockHeld = math.max(low, spent / 2), t + Path.lockHold end
		room = lockSlice
		return lockSlice
	end
	lockSlice = nil
	if abs(delta - period) <= tol and fitted and t >= probeAt then
		probeAt = t + Path.lockHold
		room = math.max(low, spent) * 2
		return math.min(budget, room)
	end
	local game = delta - spent
	if game > period and (not before or before > period + tol) then
		-- Frames held to two periods may be the slice's doing (a vsync'd frame that would fit one without it): the
		-- floor once, at most every Path.lockHold seconds, to ask.
		if abs(delta - 2 * period) <= 2 * tol and spent > low and t >= probeAt then
			probeAt = t + Path.lockHold
			room = low
			return low, true
		end
		local cap = frameBudget(budget, rush)
		room = cap
		return cap, true
	end
	room = period - game - Path.headroomMargin
	return math.max(low, math.min(budget, room)), game > period
end
-- With the queue empty the router rests: the grid trees' pool stays with the search scratch, Grid.Rest trims the
-- decoded graph to Path.graphRestKB and keeps Path.restTrees endpoint trees (the newest start's in the pool, for the next
-- search's first connection to fill), and decoded clusters, the decoder's scratch and the kept endpoint trees stay
-- for the next search (a walk or measure from nearby reads the same clusters) until it has rested Path.restSeconds,
-- then Grid.Idle drops them; the pool goes with the search scratch. The search scratch (Search.Spare: the
-- abstract A*'s tables, keyed by entrance ids, the heap and the grid trees; a long walk's is ~15 MB) stays
-- Path.spareSeconds: the next search fills the same tables instead of growing new ones key by key. Until 0.3.4 every
-- emptied queue dropped it, so a walk re-asked every few seconds (the player off the drawn line on a long walk) grew
-- them again every time: about half of a re-search's garbage, ~1 MB a second on such a walk.
-- Five minutes (Fitz's pick for 0.4.4, from the harness's sessions): a crafting session in a capital asks a
-- walk every 2-3 minutes and a gathering step stops for a minute or two between rounds; with a minute's rest each ask
-- decoded the same pages again (city: 277 page decodes and 30.3 MB of garbage in 11 minutes, 191 and 21.5 MB kept 5
-- minutes; gathering: 32.9 -> 26.7 MB). Kept while active: +3.5 to +7 MB, at most the decoded clusters' cap
-- (Path.cacheKB) and the graph's rest size; given back after the five minutes as before after one.
Path.restSeconds = 300
Path.spareSeconds = 15
-- Optional perf-probe hook: set by Core/Perf.lua while /polestar perf is on, false while off (zero overhead).
Path.onSlice = false
local rests = 0 -- times the queue emptied: a later rest makes an earlier rest's timers stale
local function trimStep(mine, keep, viaTimer)
	if mine ~= rests or #queue > 0 then
		return
	end
	local onSlice = Path.onSlice
	local t0 = onSlice and clock() or nil
	local more = Grid.TrimRegions(keep, Path.evictPerFrame or 2)
	if onSlice then
		onSlice("Polestar_Nav/PathJobs", clock() - t0)
	end
	if more then
		if viaTimer and C_Timer and C_Timer.After then
			C_Timer.After(0, function()
				trimStep(mine, keep, true)
			end)
		elseif Path.after then
			Path.after(function()
				trimStep(mine, keep, false)
			end)
		else
			Grid.TrimRegions(keep)
		end
	end
end
local function rest()
	rests = rests + 1
	local mine = rests
	if Grid.Rest(Search.Release, Path.evictPerFrame or 2) then
		if Path.after then
			Path.after(function()
				trimStep(mine, Path.restRegions or 6, false)
			end)
		else
			Grid.TrimRegions(Path.restRegions or 6)
		end
	end
	if C_Timer and C_Timer.After then
		C_Timer.After(Path.spareSeconds, function()
			if mine == rests and #queue == 0 then
				Spare(nil)
			end
		end)
		C_Timer.After(Path.restSeconds, function()
			if mine == rests and #queue == 0 then
				local onSlice = Path.onSlice
				local t0 = onSlice and clock() or nil
				local more = Grid.Idle(Path.evictPerFrame or 2)
				if onSlice then
					onSlice("Polestar_Nav/PathJobs", clock() - t0)
				end
				if more then
					C_Timer.After(0, function()
						trimStep(mine, 0, true)
					end)
				end
			end
		end)
	else
		Grid.Idle()
		Spare(nil)
	end
end

-- The job a pump took off the queue and has neither put back nor answered yet.
local inHand

-- A pump's work: true while it waits out combat (PLAYER_REGEN_ENABLED schedules the next)
-- or a flight path (PLAYER_CONTROL_GAINED schedules the next).
local function slices()
	if InCombatLockdown and InCombatLockdown() then
		if not combatWait then
			combatWait = CreateFrame("Frame")
			combatWait:SetScript("OnEvent", function(self)
				self:UnregisterEvent("PLAYER_REGEN_ENABLED")
				schedule()
			end)
		end
		combatWait:RegisterEvent("PLAYER_REGEN_ENABLED")
		lastAt = nil
		return true
	end
	if onTaxi() then
		waitForTaxi()
		return true
	end
	local now = clock()
	local t = GetTime and GetTime() or 0
	local rush = rushing(t)
	local at0 = #queue > 0 and nextJob() or nil
	local fg = at0 and foreground(queue[at0]) or false
	local rawBudget = math.min((fg and rush and Path.rushBudget) or (t < calmUntil and Path.calmBudget) or Path.budget, Path.sliceMax)
	local budget, overPeriod = headroom(rawBudget, now, t, fg and rush)
	-- The rush's burst (#3640): while a new goal has no path yet, at most Path.rushSeconds, one frame in
	-- Path.burstEvery may take up to Path.burstBudget whatever the headroom (never on frames already over the period).
	lastBurst = false
	if fg and rush and not overPeriod then
		rushFrames = rushFrames + 1
		if rushFrames % Path.burstEvery == 0 and budget < Path.burstBudget then
			budget, lastBurst = math.min(Path.burstBudget, Path.rushBudget, Path.sliceMax), true
		end
	end
	local bgCap = overPeriod and Path.bgSlowBudget or Path.bgBudget
	if t < calmUntil and Path.calmBudget < bgCap then bgCap = Path.calmBudget end
	local bgBudget = math.max(Path.sliceMin, math.min(budget, bgCap))
	Path.lastSlice = fg and budget or bgBudget -- for harnesses and the perf probe
	local fgFinish, bgFinish, ran = now + budget, now + bgBudget, false
	repeat
		if #queue == 0 then
			break
		end
		local at, shared = nextJob()
		local isFg = foreground(queue[at])
		local jobFinish = isFg and fgFinish or bgFinish
		local jobBudget = isFg and budget or bgBudget
		if ran and clock() >= jobFinish then
			break
		end
		ran = true
		local job = table.remove(queue, at)
		inHand = job
		local t0 = clock()
		Deadline(math.min(jobFinish, t0 + (not job.notify and shared and jobBudget / 2 or jobBudget)))
		Expansions(job.expansions or 0)
		-- spare a finished search just left.
		local saved = not job.notify and scratch(job.scratch)
		local ok, points, cost = coroutine.resume(job.co, job)
		if saved then
			job.scratch = scratch(saved)
		end
		job.expansions = Expansions()
		job.frames = job.frames + 1
		job.cpu = job.cpu + clock() - t0
		Deadline(math.huge)
		if not ok or coroutine.status(job.co) == "dead" then
			-- A finished search's or batch's scratch is the next one's (a batch's costs and frontier are its own
			-- tables, not the scratch's).
			if job.scratch then
				Spare(job.scratch)
			end
			job.done, job.scratch, job.co = true, nil, nil
			if not ok then
				geterrorhandler()(points)
				points, cost = nil, "error"
			end
			-- A pause drops the queued answer; a batch's costs are already on the job, and this keeps why.
			job.reason = type(cost) == "string" and cost or nil
			inHand = nil
			if not job.cancelled then
				notify(job, job.callback, points, cost)
			end
		elseif not job.notify and not job.prefetch and (job.expansions or 0) > Path.jobBudget then
			-- Spent its whole budget (Path.jobBudget): it gives up. A search answers (nil, "budget"), the caller's
			-- straight estimate (Nav/Walk.lua: the straight arrow, its line dashed, asked again only after a while); a
			-- batch completes with the places it priced, the rest unpriced (job.capped, as Path.manyCap's). Its
			-- half-searched scratch is dropped, never the next search's.
			job.done, job.scratch, job.co, job.reason, inHand = true, nil, nil, "budget", nil
			if not job.cancelled then
				if job.targets then
					job.capped = true
					notify(job, job.callback, job.costs, nil)
				else
					notify(job, job.callback, nil, "budget")
				end
			end
		else
			if points == "load" then
				fgFinish, bgFinish = 0, 0
			end
			if job.notify then
				table.insert(queue, 1, job)
			else
				queue[#queue + 1] = job
			end
			inHand = nil
			if job.progress then
				notify(job, job.progress, job.costs)
			end
		end
	until clock() >= (fg and fgFinish or bgFinish)
	if #queue == 0 then
		lastAt = nil
		rest()
		local onSlice = Path.onSlice
		if onSlice then
			onSlice("Polestar_Nav/PathJobs", clock() - now)
		end
	else
		local spent = clock() - now
		prevSpent = lastAt and lastSpent or nil
		lastAt, lastSpent = now, spent
		local onSlice = Path.onSlice
		if onSlice then
			onSlice("Polestar_Nav/PathJobs", spent)
		end
	end
end

-- The pump clears `scheduled` first and arms the next one last, whatever its work does: a failure there (outside a
-- search's coroutine, whose failure is its answer) answers the job in hand "error", as a search failing in its slice,
-- and then goes on to the error frame. Until #4149 it lost that job, and nothing pumped until the next ask.
pump = function()
	scheduled, pumped = false, true
	local ok, waiting = pcall(slices)
	if ok then
		if not waiting then
			schedule()
		end
		return
	end
	Deadline(math.huge)
	lastAt = nil
	local job = inHand
	inHand = nil
	if job and not job.cancelled then
		job.done, job.scratch, job.co, job.reason = true, nil, nil, "error"
		notify(job, job.callback, nil, "error")
	end
	schedule()
	error(waiting, 0)
end

-- Idle work skips frames a queued search holds or one since the last call spent, so they never share a budget.
function Path.Busy()
	local busy = pumped or #queue > 0
	pumped = false
	return busy
end

-- Resume queued jobs if a taxi pause ended outside PLAYER_CONTROL_GAINED.
function Path.Wake()
	if #queue > 0 and not scheduled and not onTaxi() then
		schedule()
	end
end

-- Next-frame scheduling; tests replace it. On a frame of Polestar_Nav's own, made as it loads, not C_Timer.After: the
-- game's addon profiler blames a timer on the addon whose code path made it, so each pump, arming the next, passed
-- the blame of whatever first asked for a search (Polestar's handler, or a skin's OnUpdate) on to every slice after
-- it, and Polestar_Nav's own figure stayed 0 while its slices ran (Fitz's 0.4.4 probes: 3.7 s of slices in 5
-- minutes counted to Polestar_Skins and Polestar). A frame's OnUpdate is blamed on the addon that made the frame.
-- The callbacks run once each, the next frame, in the order asked.
local due, spare = {}, {}
local ticker
if CreateFrame then
	ticker = CreateFrame("Frame")
	ticker:Hide()
	ticker:SetScript("OnUpdate", function(self)
		self:Hide()
		local list = due
		due, spare = spare, list
		for i = 1, #list do
			local fn = list[i]
			list[i] = nil
			local ok, err = pcall(fn)
			if not ok then
				geterrorhandler()(err)
			end
		end
	end)
end
---@param fn fun()
function Path.after(fn)
	if not ticker then
		return C_Timer.After(0, fn)
	end
	due[#due + 1] = fn
	ticker:Show()
end

local function enqueue(job)
	job.co, job.frames, job.cpu = coroutine.create(start), 0, 0
	queue[#queue + 1] = job
	if watch then
		watch:Show()
	end
	schedule()
	return job
end

-- Search coroutine-sliced over frames between two { x, y, z } points (z optional: it picks the floor to start or end
-- on). callback(points, cost, job) or callback(nil, reason, job): points are { map, x, y, z } from the start to the
-- goal, with points.wet the drawn yards over water. Cost is the abstract route in running yards, not the smoothed
-- polyline length; a swum grid yard counts as the data's swim (so routes keep out of water) unless waterWalking, when
-- water is ground. On a map with ground classes a yard counts as Costs.Mult(its class, opts.profile, opts.style) of
-- one (graph edges at Balanced's baked costs in every style), and on one with zones (the maps' zone field) a step
-- into a zone of opts.danger that zone's multiplier times that (a graph edge its baked cost times the larger of its
-- two ends'; no zone is ever closed). job.yards is the drawn line's flat length and job.hubs the hostile hubs it enters,
-- { { id, name, areaId }, ... } (Path.lua's header). reason is "nodata", "outside", "offmesh", "unreachable" or
-- "error". opts is the waterWalking flag (a boolean, as every caller before profiles passes it) or { waterWalking =
-- boolean, profile = "Alliance" | "Horde" | nil, style = "fastest" | "balanced" | "roads" | nil (anything else is
-- Balanced), danger = { [uiMapID] = multiplier >= 1 } | nil (none) }. to.reach (yards, with to.z): when no walk reaches
-- the goal's own floor, the walk to the nearest surface within reach on its level that one reaches (job.reached = { x,
-- y, z }, Routing/Path.lua `nearby`); FindMany takes from.reach alike for its source.
-- opts.walkLevel ~= nil selects player routing. Ground segments, including the approaches
-- to transport, must avoid opposing settlements. Zone level affects cost, not access.
-- Find, FindCoarse and FindCost all materialize before publishing; failure is
-- "no safe walking route". A strict batch publishes a target only after that same check.
-- Returns a Cancel handle.
---@param map number
---@param from SPFPoint
---@param to SPFPoint
---@param callback fun(points: SPFWalkPoints?, cost: number|string, job: SPFPathJob)
---@param opts? boolean|{ waterWalking: boolean?, profile: string?, style: string?, danger: table<number, number>? }
---@return SPFPathJob
function Path.Find(map, from, to, callback, opts)
	local waterWalking, profile, style, danger, report, walkLevel = options(opts)
	return enqueue({
		map = map,
		from = from,
		to = to,
		waterWalking = waterWalking,
		profile = profile,
		style = style,
		danger = danger,
		report = report,
		walkLevel = walkLevel,
		callback = callback,
	})
end

-- A walk's shape at once, for its line before (or instead of) its search: callback(points, cost, job) with the
-- start, each border crossing (entrance) and lift landing of a route over the entrance graph alone, and the goal
-- (Path.lua sketch: no grid decoded or searched; points.coarse = true, heights at the ends and landings only, straight
-- stretches inside one cluster at most; cost that route's, the ends joined at straight yards); callback(nil, reason,
-- job) as Find's. A walk inside one cluster has no such route: with whole, the drawn path itself (Find's, no
-- points.coarse), else callback(nil, "cluster", job) at once. job.yards is the line's length. A drawn job (sliced
-- first, as Find).
---@param map number
---@param from SPFPoint
---@param to SPFPoint
---@param callback fun(points: SPFWalkPoints?, cost: number|string, job: SPFPathJob)
---@param opts? boolean|{ waterWalking: boolean?, profile: string?, style: string?, danger: table<number, number>? } as Find's
---@param whole? boolean
---@return SPFPathJob
function Path.FindCoarse(map, from, to, callback, opts, whole)
	local waterWalking, profile, style, danger, report, walkLevel = options(opts)
	return enqueue({
		map = map,
		from = from,
		to = to,
		waterWalking = waterWalking,
		profile = profile,
		style = style,
		danger = danger,
		report = report,
		walkLevel = walkLevel,
		callback = callback,
		coarseOnly = true,
		whole = whole and true or nil,
	})
end

-- Decode the cluster under (x, y) on map for Path.SurfacesAt, coroutine-sliced under the frame budget as a search's
-- clusters are (PathGrid's prefetch: the reader keeps it). One at a time: the same cluster asked again while its job is
-- queued is that job; another cancels it. Nothing to do (no data there, or decoded already): nil.
local prefetching
---@param map number
---@param x number
---@param y number
---@return SPFPathJob?
function Path.Prefetch(map, x, y)
	local st = Grid.State(map)
	local k = st and Grid.locate(st, x, y)
	if not k or st.cl[k] ~= nil then
		return nil
	end
	local p = prefetching
	if p and not p.done and not p.cancelled then
		if p.st == st and p.k == k then
			return p
		end
		Path.Cancel(p)
	end
	prefetching = enqueue({ map = map, prefetch = true, st = st, k = k })
	return prefetching
end

-- The cluster Path.SurfacesAt reads is no longer needed decoded at rest (its reader stopped): a Prefetch queued or
-- running is cancelled (its decode would land after this and stay), and the reader's cluster may go.
function Path.ReleaseSurfaces()
	local p = prefetching
	prefetching = nil
	if p and not p.done and not p.cancelled then
		Path.Cancel(p)
	end
	Grid.dropRead()
end

-- A candidate can be ruled in or out without refining all its intermediate clusters into drawing points.
-- callback(cost, reason, job) uses the same exact graph cost as Find and FindMany; job.yards is the yards along the
-- cost-best path (FindMany's label; the cost itself on a format 1 map), job.hubs absent (nothing is drawn).
---@param map number
---@param from SPFPoint
---@param to SPFPoint
---@param callback fun(cost: number?, reason: string?, job: SPFPathJob)
---@param opts? boolean|{ waterWalking: boolean?, profile: string?, style: string?, danger: table<number, number>? } as Find's
---@return SPFPathJob
function Path.FindCost(map, from, to, callback, opts)
	local job = Path.Find(map, from, to, callback, opts)
	job.costOnly = true
	return job
end

-- callback(costs, reason, job) completes once; optional progress(costs, nil, job) runs after each slice.
-- costs[i] is nil until settled, an exact running-yard cost afterwards, or false when unreachable; job.yards[i]
-- beside it the yards along its cost-best path (equal to costs[i] on a format 1 map). job.radius
-- bounds every unsettled target, including a popped entrance whose expansion has not finished. Pause/Resume
-- retain the frontier. Missing data or an invalid source completes with all false plus a reason. In a strict batch
-- (opts.walkLevel) a target's `first` and `bound` fields order and bound the work (Path.lua Safe.many); job.unjoined,
-- job.capped and job.pruned say why targets were left unpriced (nil: the caller's estimate); job.dry, with
-- job.unjoined, that no target's walk reached a source without a height.
---@param map number
---@param from SPFPoint
---@param targets SPFPoint[]
---@param callback fun(costs: (number|false)[], reason: string?, job: SPFPathJob)
---@param opts? boolean|{ waterWalking: boolean?, profile: string?, style: string?, danger: table<number, number>? } as Find's
---@param reverse? boolean
---@param progress? fun(costs: (number|false)[], reason: nil, job: SPFPathJob)
---@return SPFPathJob
function Path.FindMany(map, from, targets, callback, opts, reverse, progress)
	local waterWalking, profile, style, danger, report, walkLevel = options(opts)
	return enqueue({
		map = map,
		from = from,
		targets = targets,
		waterWalking = waterWalking,
		profile = profile,
		style = style,
		danger = danger,
		report = report,
		walkLevel = walkLevel,
		reverse = reverse,
		progress = progress,
		costs = {},
		yards = {},
		radius = 0,
		revision = 0,
		callback = callback,
	})
end

-- Paused batches retain their settled costs and frontier for later replans, without consuming frames.
---@param job SPFPathJob
function Path.Pause(job)
	job.paused = true
	for i = #queue, 1, -1 do
		local queued = queue[i]
		if queued == job or queued.owner == job then
			table.remove(queue, i)
		end
	end
end

---@param job SPFPathJob
function Path.Resume(job)
	if job.paused and not job.done and not job.cancelled then
		job.paused = false
		job.co = job.co or coroutine.create(start)
		queue[#queue + 1] = job
		if watch then
			watch:Show()
		end
		schedule()
	end
end

-- A proved journey needs the exact costs and validity/bounds, not a suspended Dijkstra stack.
-- If a later timetable exposes another alternative, Resume rebuilds only the missing frontier.
---@param job SPFPathJob
function Path.ReleaseMany(job)
	Path.Pause(job)
	job.co, job.scratch, job.callback, job.progress = nil, nil, nil, nil
end

function Path.ClearCaches()
	-- Cancellation removes a journey's jobs first; never invalidate another active search's grids.
	if #queue > 0 then
		return
	end
	adaptedFrameMs = DEFAULT_FRAME_MS
	Grid.Reset()
	Spare(nil)
	if Search.ClearDeadEnds then Search.ClearDeadEnds() end
end

---@param job SPFPathJob
function Path.Cancel(job)
	Path.Pause(job)
	job.cancelled, job.scratch, job.co = true, nil, nil
end
