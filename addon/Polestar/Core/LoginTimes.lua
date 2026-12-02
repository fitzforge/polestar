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

local ADDON, ns = ...
local fmt, floor, concat = string.format, math.floor, table.concat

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

local function onUpdate(frame, elapsed)
	local w = times.world
	local d = (elapsed or 0) * 1000
	w.frames = w.frames + 1
	if d > w.worst then w.worst, w.worstAt = d, w.seconds end
	if d > 50 then w.over50 = w.over50 + 1 end
	if d > 100 then w.over100 = w.over100 + 1 end
	w.seconds = w.seconds + (elapsed or 0)
	if w.seconds >= WINDOW then
		frame:SetScript("OnUpdate", nil)
		w.afterKB = collectgarbage("count")
		w.profiler = profilerFigures()
	end
end

ns.RegisterEvent("PLAYER_ENTERING_WORLD", function()
	if times.world or not stamp then return end
	times.world = { at = stamp(), kb = collectgarbage("count"), frames = 0, seconds = 0, worst = 0, worstAt = 0, over50 = 0, over100 = 0 }
	watch = watch or CreateFrame("Frame")
	watch:SetScript("OnUpdate", onUpdate)
end)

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
		if w.seconds < WINDOW then line = line .. " (still watching)" end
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
