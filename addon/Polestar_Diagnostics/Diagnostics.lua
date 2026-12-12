-- Polestar Diagnostics: records a play session to find what causes hitches, the frames of 50 ms or more. A
-- maintainer's tool, kept out of the release zip; `forge diag report` turns what it saved into the report
-- (addon/README.md).
--
-- Every frame (OnUpdate): its time into a histogram, the Lua heap's growth and what garbage collection gave
-- back (collectgarbage("count") against the frame before), and the slowest frame of the minute. The game events
-- fired since the frame before are kept in a small buffer, overwritten each frame. A hitch saves what the
-- profiler measured for that frame (C_AddOnProfiler, LastTime): the whole client, every addon together,
-- Polestar's addons summed, this one, and the busiest addons by name; with the heap given back, the events,
-- and what the player was doing (a loading screen, a zone change, a fight, a flight). Once a minute a row:
-- frames, the slowest, hitches, the heap, the addons busiest over the last 60 frames. Every addon's memory
-- (UpdateAddOnMemoryUsage, which walks the heap) a minute in, every ten minutes out of combat and at logout,
-- and each addon's count of frames over 50, 100, 500 and 1000 ms through the session. Marks: logins and
-- reloads, loading screens, zones, fights, flights, addons loaded on demand, `/psdiag mark` notes.
--
-- Its own cost: one OnUpdate and a counter per event, and no table made in a frame without a hitch (a minute's
-- row and a mark are the rest); the work a frame of it does is timed (debugprofilestop) into the session's `own`, and a hitch notes this addon's own
-- share. A session is one load of the UI (a /reload starts the next); the last five are kept.
--
-- /psdiag (not with the gamepad interface): how the session goes. /psdiag mark <text>: a note in the session.
-- /psdiag clear: forget the saved sessions (this one goes on).
--
-- PolestarDiagnosticsDB = { sessions = { session, ... } }, a session:
--   v = 1, start = time(), stop = time() at logout, client = "1.60.1 (71139)", polestar = version
--   hitchMs = 50, bounds = { 17, 25, 34, 50, 100, 250, 500, 1000 }, profiler = C_AddOnProfiler on
--   frames, seconds (the frames' time), hist = { count under bounds[1], ..., count from bounds[#bounds] },
--   allocKB, freedKB, peakKB (the Lua heap), own (ms of this addon's frame work), dropped (hitches past the
--   kept 1000, the lightest let go)
--   hitches = { { t = s into the session, ms, kb = heap, gc = KB given back that frame, app, all, ps, own
--     (profiler ms: the client, every addon, Polestar's, this one's), top = { [addon] = ms }, ev = { [event]
--     = count }, evMore, load, zone, combat, fly (true when so), map = uiMapID }, ... }
--   minutes = { { t, f = frames, max = ms, h = hitches, kb, a = KB allocated, fr = KB given back, map,
--     combat, fly, top = { [addon] = ms a frame over the last 60 } }, ... }
--   marks = { { t, what, detail }, ... }
--   addons = { [name] = { version, kb0, kb, kbMax (memory, KB), over = { [50] = frames, [100], [500],
--     [1000] } }, ... }

local ADDON = ...

local HITCH_MS = 50
local KEEP_SESSIONS = 5
local MAX_HITCHES = 1000
local MAX_MARKS = 2000
local MAX_MINUTES = 1440
local EVENTS_KEPT = 48
local MEMORY_FIRST, MEMORY_EVERY = 60, 600
local BOUNDS = { 17, 25, 34, 50, 100, 250, 500, 1000 }
local FORMAT = 1

local floor, min, pairs, ipairs = math.floor, math.min, pairs, ipairs
local collect, profileStop = collectgarbage, debugprofilestop

local P = C_AddOnProfiler
local METRIC = Enum and Enum.AddOnProfilerMetric or {}
local LAST, RECENT = METRIC.LastTime or 3, METRIC.RecentAverageTime or 1
local OVER = { [50] = METRIC.CountTimeOver50Ms or 8, [100] = METRIC.CountTimeOver100Ms or 9, [500] = METRIC.CountTimeOver500Ms or 10,
	[1000] = METRIC.CountTimeOver1000Ms or 11 }
local profiler = false

local session -- the session being recorded
local clock = 0 -- its seconds so far (the frames' time)
local lastKB
local row -- this minute's row
local nextMemory = MEMORY_FIRST
local polestar = {} -- Polestar's loaded addons but this one, for its share of a frame
local overAtStart = {} -- addon -> { [50] = count, ... } when the session started
local loggedIn, loading, combat, flying = false, false, false, false
local zone
-- What happened since the frame before: the events (the first EVENTS_KEPT), a loading screen, a zone change.
local evN, evBuf = 0, {}
local sawLoading, sawZone = false, false

local function round(x, step)
	return floor(x / step + 0.5) * step
end

local function mark(what, detail)
	local marks = session.marks
	if #marks < MAX_MARKS then marks[#marks + 1] = { round(clock, 0.1), what, detail } end
end

local function mapNow()
	local id = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	return type(id) == "number" and id or nil
end

local function mapName(id)
	local info = id and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(id)
	return info and info.name or nil
end

local function onTaxi()
	return UnitOnTaxi and UnitOnTaxi("player") and true or false
end

local function newRow()
	return { t = floor(clock), f = 0, max = 0, h = 0, a = 0, fr = 0, map = zone }
end

-- The busiest addons by a profiler metric: { [name] = ms } of the top k with `least` ms or more, or nil.
local function busiest(metric, k, least)
	local list = P.GetTopKAddOnsForMetric(metric, k)
	local out
	for _, r in ipairs(list or {}) do
		local ms = r.metricValue or 0
		if ms >= least then
			out = out or {}
			out[r.addOnName] = round(ms, 0.01)
		end
	end
	return out
end

local function closeRow()
	row.kb = floor(lastKB or collect("count"))
	row.a, row.fr = floor(row.a), floor(row.fr)
	row.max = round(row.max, 0.1)
	if combat then row.combat = true end
	if flying then row.fly = true end
	if profiler then row.top = busiest(RECENT, 3, 0.05) end
end

-- Past MAX_MINUTES the rows go on unsaved.
local function rollMinute()
	closeRow()
	row = newRow()
	local list = session.minutes
	if #list < MAX_MINUTES then list[#list + 1] = row end
end

local function addonVersion(name)
	local get = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
	return get and get(name, "Version") or nil
end

-- An addon loaded: listed in the session, Polestar's counted in its share, its frame counts taken.
local function noteAddon(name)
	if session.addons[name] then return end
	session.addons[name] = { version = addonVersion(name) }
	if name ~= ADDON and name:find("^Polestar") then polestar[#polestar + 1] = name end
	if profiler then
		local at = {}
		for ms, metric in pairs(OVER) do at[ms] = P.GetAddOnMetric(name, metric) end
		overAtStart[name] = at
	end
end

local function noteLoadedAddons()
	local A = C_AddOns
	local count = A and A.GetNumAddOns and A.GetNumAddOns() or 0
	for i = 1, count do
		local name = A.GetAddOnInfo(i)
		if name and A.IsAddOnLoaded(name) then noteAddon(name) end
	end
end

-- Every addon's memory: walks the heap, so a minute in, then every ten minutes while out of a fight, and at
-- logout; what it cost is a mark.
local function readMemory()
	if not (UpdateAddOnMemoryUsage and GetAddOnMemoryUsage) then return end
	local t0 = profileStop()
	UpdateAddOnMemoryUsage()
	for name, a in pairs(session.addons) do
		-- The client raises an error for secure addons. Leave their memory unknown and keep sampling the rest.
		local ok, kb = pcall(GetAddOnMemoryUsage, name)
		if ok and type(kb) == "number" then
			kb = floor(kb)
			a.kb0 = a.kb0 or kb
			a.kb = kb
			if not a.kbMax or kb > a.kbMax then a.kbMax = kb end
		end
	end
	mark("memory", round(profileStop() - t0, 0.1))
end

local function hitch(ms, gave, kb)
	local e = { t = round(clock, 0.01), ms = round(ms, 0.1), kb = floor(kb), map = zone }
	if gave > 0 then e.gc = floor(gave) end
	if loading or sawLoading then e.load = true end
	if sawZone then e.zone = true end
	if combat then e.combat = true end
	if flying then e.fly = true end
	if profiler then
		e.app = round(P.GetApplicationMetric(LAST), 0.01)
		e.all = round(P.GetOverallMetric(LAST), 0.01)
		e.own = round(P.GetAddOnMetric(ADDON, LAST), 0.01)
		local ps = 0
		for i = 1, #polestar do ps = ps + P.GetAddOnMetric(polestar[i], LAST) end
		e.ps = round(ps, 0.01)
		e.top = busiest(LAST, 8, 0.5)
	end
	if evN > 0 then
		local ev = {}
		for i = 1, min(evN, EVENTS_KEPT) do
			local name = evBuf[i]
			ev[name] = (ev[name] or 0) + 1
		end
		e.ev = ev
		if evN > EVENTS_KEPT then e.evMore = evN - EVENTS_KEPT end
	end
	local list = session.hitches
	if #list < MAX_HITCHES then
		list[#list + 1] = e
		return
	end
	-- Full: the lightest kept gives way to a heavier one.
	session.dropped = session.dropped + 1
	local at, low = nil, ms
	for i = 1, #list do
		if list[i].ms < low then at, low = i, list[i].ms end
	end
	if at then list[at] = e end
end

local function onUpdate(_, elapsed)
	local t0 = profileStop()
	local ms = elapsed * 1000
	clock = clock + elapsed
	local s = session
	s.frames = s.frames + 1
	local b = 1
	while BOUNDS[b] and ms >= BOUNDS[b] do b = b + 1 end
	s.hist[b] = s.hist[b] + 1
	local kb = collect("count")
	local grew = kb - lastKB
	lastKB = kb
	local gave = 0
	if grew >= 0 then
		s.allocKB = s.allocKB + grew
		row.a = row.a + grew
	else
		gave = -grew
		s.freedKB = s.freedKB + gave
		row.fr = row.fr + gave
	end
	if kb > s.peakKB then s.peakKB = kb end
	row.f = row.f + 1
	if ms > row.max then row.max = ms end
	if ms >= HITCH_MS then
		hitch(ms, gave, kb)
		row.h = row.h + 1
	end
	evN, sawLoading, sawZone = 0, false, false
	if clock - row.t >= 60 then rollMinute() end
	if clock >= nextMemory and not combat then
		nextMemory = clock + MEMORY_EVERY
		readMemory()
	end
	s.own = s.own + (profileStop() - t0)
end

local function start()
	PolestarDiagnosticsDB = type(PolestarDiagnosticsDB) == "table" and PolestarDiagnosticsDB or {}
	local db = PolestarDiagnosticsDB
	db.sessions = type(db.sessions) == "table" and db.sessions or {}
	local version, build = GetBuildInfo()
	profiler = P ~= nil and P.IsEnabled ~= nil and P.IsEnabled() and true or false
	local hist = {}
	for i = 1, #BOUNDS + 1 do hist[i] = 0 end
	session = {
		v = FORMAT, start = time(), client = tostring(version) .. " (" .. tostring(build) .. ")", polestar = addonVersion("Polestar"),
		hitchMs = HITCH_MS, bounds = BOUNDS, profiler = profiler, frames = 0, seconds = 0, hist = hist,
		allocKB = 0, freedKB = 0, peakKB = 0, own = 0, dropped = 0,
		hitches = {}, minutes = {}, marks = {}, addons = {},
	}
	local list = db.sessions
	list[#list + 1] = session
	while #list > KEEP_SESSIONS do table.remove(list, 1) end
	lastKB = collect("count")
	row = newRow()
	session.minutes[1] = row
end

-- The session as saved at logout: the minute so far, every addon's memory and frame counts.
local function finish()
	session.seconds = round(clock, 0.01)
	session.stop = time()
	session.allocKB, session.freedKB, session.peakKB = floor(session.allocKB), floor(session.freedKB), floor(session.peakKB)
	session.own = round(session.own, 0.1)
	closeRow()
	readMemory()
	if profiler then
		for name, a in pairs(session.addons) do
			local at = overAtStart[name]
			if at then
				local over = {}
				for ms, metric in pairs(OVER) do over[ms] = P.GetAddOnMetric(name, metric) - at[ms] end
				a.over = over
			end
		end
	end
end

local CONTEXT = {
	ADDON_LOADED = function(name)
		if name == ADDON then
			start()
			return
		end
		if loggedIn then
			noteAddon(name)
			mark("load", name)
		end
	end,
	PLAYER_LOGIN = function()
		loggedIn = true
		noteLoadedAddons()
		zone = mapNow()
		row.map = zone
	end,
	PLAYER_ENTERING_WORLD = function(isLogin, isReload)
		mark(isLogin and "login" or isReload and "reload" or "world")
		flying = onTaxi()
	end,
	LOADING_SCREEN_ENABLED = function()
		loading, sawLoading = true, true
		mark("loading")
	end,
	LOADING_SCREEN_DISABLED = function()
		loading, sawLoading = false, true
		mark("loaded")
	end,
	ZONE_CHANGED_NEW_AREA = function()
		zone, sawZone = mapNow(), true
		mark("zone", zone and (tostring(zone) .. " " .. (mapName(zone) or "")) or nil)
	end,
	PLAYER_REGEN_DISABLED = function()
		combat = true
		mark("combat")
	end,
	PLAYER_REGEN_ENABLED = function()
		combat = false
		mark("combat end")
	end,
	PLAYER_CONTROL_LOST = function()
		if onTaxi() and not flying then
			flying = true
			mark("flight")
		end
	end,
	PLAYER_CONTROL_GAINED = function()
		if flying and not onTaxi() then
			flying = false
			mark("landed")
		end
	end,
	PLAYER_LOGOUT = finish,
}

-- Events kept for a hitch's "what ran" besides the context ones: bags, the quest log and quest windows, loot,
-- targets, nameplates, gossip and vendors, levels and spells, equipment, the group.
local WATCHED = {
	"BAG_UPDATE", "BAG_UPDATE_DELAYED", "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED",
	"QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "QUEST_FINISHED", "GOSSIP_SHOW", "GOSSIP_CLOSED", "MERCHANT_SHOW",
	"LOOT_READY", "LOOT_OPENED", "LOOT_CLOSED", "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT", "NAME_PLATE_UNIT_ADDED",
	"NAME_PLATE_UNIT_REMOVED", "PLAYER_LEVEL_UP", "PLAYER_XP_UPDATE", "SPELLS_CHANGED", "PLAYER_EQUIPMENT_CHANGED",
	"GROUP_ROSTER_UPDATE", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "NEW_WMO_CHUNK", "TAXIMAP_OPENED", "TAXIMAP_CLOSED",
	"PLAYER_DEAD", "PLAYER_UNGHOST",
}

local f = CreateFrame("Frame")
for event in pairs(CONTEXT) do f:RegisterEvent(event) end
for _, event in ipairs(WATCHED) do f:RegisterEvent(event) end
f:SetScript("OnEvent", function(_, event, ...)
	if not session and event ~= "ADDON_LOADED" then return end
	evN = evN + 1
	if evN <= EVENTS_KEPT then evBuf[evN] = event end
	local fn = CONTEXT[event]
	if fn then fn(...) end
end)
f:SetScript("OnUpdate", function(self, elapsed)
	if session then onUpdate(self, elapsed) end
end)

local function say(text)
	if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cff8fb8ffPolestar Diagnostics|r: " .. text) end
end

local function status()
	local s = session
	local over, worst = 0, 0
	for _, h in ipairs(s.hitches) do
		over = over + 1
		if h.ms > worst then worst = h.ms end
	end
	over = over + s.dropped
	say(("recording for %d min: %d frames, %d over %d ms (the slowest %.0f ms)%s. /reload or log out to save; forge diag report reads it.")
		:format(floor(clock / 60), s.frames, over, HITCH_MS, worst, profiler and "" or "; the addon profiler is off, so no addon's share is known"))
end

-- /psdiag is not registered with Forever's gamepad interface on: the chat box calls a command and then closes
-- itself in the command's taint, which blocks the gamepad's actions until a reload (as the Recorder's /psrec).
local function gamepadUI()
	local E = Enum and Enum.InputDeviceInterfaceType
	if not (E and E.Gamepad) then return false end
	local S = C_InputInterfaceStyle
	if S and S.GetCurrentStyle then return S.GetCurrentStyle() == E.Gamepad end
	local get = (C_CVar and C_CVar.GetCVar) or GetCVar
	return get and tonumber(get("InputDeviceInterfaceStyle")) == E.Gamepad or false
end

local function command(msg)
	if not session then return end
	local cmd, rest = (msg or ""):match("^%s*(%S*)%s*(.-)%s*$")
	cmd = cmd:lower()
	if cmd == "mark" and rest ~= "" then
		mark("note", rest)
		say("noted: " .. rest)
	elseif cmd == "clear" then
		PolestarDiagnosticsDB.sessions = { session }
		say("the saved sessions are cleared; this one goes on.")
	else
		status()
	end
end

if not gamepadUI() then
	SLASH_POLESTARDIAG1 = "/psdiag"
	SlashCmdList.POLESTARDIAG = command
end
