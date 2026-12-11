-- The Characters page's data: one small snapshot per character on the
-- account, written as each one plays and read back by the others. Stored in
-- PolestarDB.alts.chars["Name-Realm"], the same key Maps/Instances.lua files
-- its instance entries under; the name alone while the client does not give
-- the realm (Forever since 1.60.1), when the character's "Name-Realm" entry
-- moves to that key once (see claim below).
--
--   Alts.Key() -> "Name-Realm" (or "Name") of the current character
--   Alts.Unclaimed() -> entries under this character's name and another
--     realm that were not moved to the realm-less key (several of them)
--   Alts.List(sortBy) -> entries, the current character first, then by
--     "seen" (newest first, the default), "rested" or "level"
--   Alts.Forget(key) -> true | false (the current character is never forgotten)
--   Alts.Leveling(list) -> the Leveling view's levels × characters (below)
--   Alts.ProjectRested(entry, now) -> rested XP now, from its logout (pure)
--   Alts.Rested(entry, now) -> that, or the live value for the current character
--   Alts.RestCap(entry) -> the most rested XP it holds, in levels (Well Rested raises it)
--   Alts.RestInfo(entry, now, current) -> rested XP against that cap and how soon it fills, or nil
--   Alts.LearnRestRank(entry, rested, now) -> its Well Rested rank from a login after a logout, or nil (pure)
--   Alts.IsCurrent(entry), Alts.MaxLevel(), Alts.Enabled()
--
-- When it writes: in the world, at login (after five seconds), on level-ups,
-- XP, zone, money, skill and tab changes and new bank and mail counts
-- (coalesced into one write every ten seconds), on resting changes at once,
-- and at once when the player asks to
-- leave (PLAYER_CAMPING, PLAYER_QUITING). While the player is resting (an inn
-- or city) those frequent events write at once too, so an instant logout there
-- leaves the entry current. Logout() and Quit() are protected and not hooked.
-- It writes NOTHING read from the client on PLAYER_LEAVING_WORLD or
-- PLAYER_LOGOUT, only `seen`:
-- the client answers those reads wrongly while the world goes (resting false,
-- no gold, no map, the indoor area for the zone), plausibly enough that
-- nothing can tell. Writes merge into the entry, so a field that does not
-- read keeps its saved value.
--
-- An entry: name, realm, class (file token), race, faction, level, xp, xpMax,
-- rested (XP, absent when none), resting (in an inn or city), zone, bind,
-- money (copper), profs { [skillLine] = rank }, tabs { { id, title, step,
-- count, complete } } with active (the tab index), mats { [itemID] = count }
-- (the profession guides' materials held in the bags, bank and mail:
-- Core/Materials.lua), restRanks (Well Rested's ranks, learned at a login:
-- Alts.LearnRestRank; absent when none), seen (server time), key. Values
-- that equal nothing are left out.
-- splits { [level] = { seconds, kills, quests, partial } }: the XP tracker's
-- finished levels (copySplits below), for the Leveling view.

local ADDON, ns = ...
local Compat = ns.Compat
local min, max, floor, abs, pairs, ipairs, type = math.min, math.max, math.floor, math.abs, pairs, ipairs, type

local L = ns.L
local Alts = {}
ns.Alts = Alts

-- Forever's rested rules, measured from players' recordings (to 2026-12-07; 10,253 logouts and the next login of the
-- same character with no XP gained between, 735 people): 5% of a level per 8 hours logged out in an inn or city
-- (5,758 logouts, 596 people, median 0.0500; 4,568 of 4,582 logouts in a capital), a quarter of that anywhere else
-- (1,294 logouts, 407 people, median 0.0125), and 1.5 levels at most (888 logouts of 8 hours or more, 145 people,
-- held at exactly 1.5). Classic's numbers.
local REST_PER_8H = 0.05 -- of a level's XP, per 8 hours logged out in an inn or city
local AWAY_FACTOR = 0.25 -- of that, anywhere else
local REST_CAP = 1.5 -- levels of rested XP at most
-- The Legacy talent Well Rested (spell 1225478, node 110301 of the Legacy tree 1188, 5 ranks): each rank adds 4% to
-- the rate and to the cap. Recordings: rates of 1.04 to 1.20 times the base in steps of 0.04 (153 people), caps held
-- at 1.56 to 1.80 levels (18 people). It is each character's own and grows as ranks are bought: one person's
-- characters hold different ranks (81 of 211 people with two measured), and a character's rate steps up over time.
-- No game call here names the rank, so the character's own logins tell it (Alts.LearnRestRank).
local WELL_RESTED_RANK = 0.04
local WELL_RESTED_MAX = 5
-- What the base rate adds over a logout before its login tells the rank: one rank is then 10 XP or more.
local LEARN_MIN_GAIN = 250
local DEFAULT_MAX_LEVEL = 60
local DELAY = 10 -- seconds between writes while the frequent events fire
local LOGIN_DELAY = 5 -- the guide tabs exist by then
local MAX_TABS = 6
local RIDING = 762

ns.RegisterDefaults("alts", { enabled = true, sort = "seen", view = "cards" }) -- sort: the Characters page's order, seen | rested | level; view: cards | list | leveling

local function chars()
	local db = ns.DB()
	if type(db.alts) ~= "table" then db.alts = {} end
	if type(db.alts.chars) ~= "table" then db.alts.chars = {} end
	return db.alts.chars
end

-- "Name-Realm", the name as Compat.UnitFullName gives it ("Ana Smith" on
-- Forever, whose names carry a surname, so two characters with one first
-- name keep their own entries); the name alone with the realm unknown
-- (Compat.RealmName). Formed exactly as Maps/Instances.lua's charName()
-- forms it.
local function playerKey()
	local name = Compat.UnitFullName("player")
	if not name then return nil end
	local realm = Compat.RealmName()
	return realm and (name .. "-" .. realm) or name, name
end

-- The entries filed under `name` with a realm, but `key`: "Name-" (written
-- while the client read "" for the realm, before Compat.RealmName) and the
-- "Name-Realm" ones, sorted.
local function filedWithRealm(store, name, key)
	local prefix = name .. "-"
	local blank, realmed = nil, {}
	for k, e in pairs(store) do
		if k ~= key and type(k) == "string" and type(e) == "table" and k:sub(1, #prefix) == prefix and (e.name == nil or e.name == name) then
			if k == prefix then blank = k else realmed[#realmed + 1] = k end
		end
	end
	table.sort(realmed)
	return blank, realmed
end

-- With the realm unknown, the character's entry moves from "Name-Realm" to
-- the name alone, once: when exactly one "Name-Realm" entry exists it is
-- taken (its saved realm kept); with several (one name on more than one
-- realm) none is, they all stay listed and the page says so
-- (Alts.Unclaimed). A "Name-" entry is always this character's: its values
-- go over the taken one's (they are newer). -> the entry now under `key`, or
-- nil when there was none to take.
local function claim(store, key, name)
	local blank, realmed = filedWithRealm(store, name, key)
	local e
	if #realmed == 1 then
		e = store[realmed[1]]
		store[realmed[1]] = nil
	end
	if blank then
		local b = store[blank]
		store[blank] = nil
		if e then
			for k, v in pairs(b) do
				if k ~= "realm" then e[k] = v end
			end
		else
			e = b
		end
	end
	if not e then return nil end
	if e.realm == "" then e.realm = nil end
	e.key = key
	store[key] = e
	return e
end

function Alts.Key()
	return (playerKey())
end

function Alts.Unclaimed()
	if Compat.RealmName() then return {} end
	local key, name = playerKey()
	if not key then return {} end
	local store, out = chars(), {}
	local _, realmed = filedWithRealm(store, name, key)
	for i, k in ipairs(realmed) do out[i] = store[k] end
	return out
end

-- The key up to 0.3.3, the first name alone: what a Forever character's
-- entry was filed under before; nil when it is the same as `key`.
local function oldKey(key, info)
	local old = info and info.name and (info.realm and (info.name .. "-" .. info.realm) or info.name)
	return old ~= key and old or nil
end

local function maxLevel()
	local cap = Compat.Readable(GetMaxPlayerLevel and GetMaxPlayerLevel())
	return type(cap) == "number" and cap > 0 and cap or DEFAULT_MAX_LEVEL
end
Alts.MaxLevel = maxLevel

function Alts.Enabled() return not (ns.LiteMode and ns.LiteMode()) and ns.Get("alts.enabled") and true or false end

local function liveRested()
	local v = Compat.Readable(GetXPExhaustion and GetXPExhaustion())
	return type(v) == "number" and v > 0 and v or nil
end

-- The professions with a rank, or nil when none reads (the saved ones then stay).
local function professions()
	local out
	for _, line in pairs(Compat.SKILL_LINES or {}) do
		if line ~= RIDING then
			local rank = Compat.GetSkillRank(line)
			if rank and rank > 0 then
				out = out or {}
				out[line] = rank
			end
		end
	end
	return out
end

local SIDE = { Alliance = "A", Horde = "H" }

-- Done and total open attunements/keys for this character's faction, or nil
-- when Dungeons / Codex is not ready (load: true may load the Codex, used when
-- the Characters page opens; false never loads it at login).
local function attunementSummary(load)
	local Dg = ns.Dungeons
	if not (Dg and Dg.Load and Dg.List and Dg.Attunements and Dg.AttunementState) then return nil end
	if not load then
		local C = ns.Codex
		if not (C and C.IsLoaded and C.IsLoaded()) then return nil end
	end
	if not Dg.Load() then return nil end
	local side = SIDE[Compat.GetPlayerFaction() or ""]
	local done, total = 0, 0
	for _, d in ipairs(Dg.List()) do
		local n = d.attune and (side and d.attune[side] or max(d.attune.A or 0, d.attune.H or 0)) or 0
		if n > 0 then
			for _, a in ipairs(Dg.Attunements(d.key, side)) do
				local st = Dg.AttunementState(a)
				if st and (a.open ~= false or st.done) then
					total = total + 1
					if st.done then done = done + 1 end
				end
			end
		end
	end
	if total == 0 then return nil end
	return { done = done, total = total }
end

local function tabList()
	local E = ns.Engine
	if not (E and E.GetTabs) then return nil end
	local ok, list, active = pcall(E.GetTabs)
	if not (ok and type(list) == "table") then return nil end
	local out = {}
	for i = 1, min(#list, MAX_TABS) do
		local t = list[i]
		-- The step as that character counts it (#942: steps not theirs left out).
		out[i] = { id = t.guideId, title = t.title, step = t.stepNumber or t.stepIndex, count = t.stepTotal or t.stepCount, complete = t.complete or nil }
	end
	if #out == 0 then return nil end
	return out, active
end

local ZONE_TYPE = 3 -- Enum.UIMapType.Zone

-- The zone the player is in, not an indoor area: the zone-type map above the
-- player's best map (an inn's own name is GetZoneText's), else
-- GetRealZoneText, else GetZoneText. nil when none reads.
local function zoneName()
	local M = C_Map
	if M and M.GetBestMapForUnit and M.GetMapInfo then
		local ok, map = pcall(M.GetBestMapForUnit, "player")
		for _ = 1, 12 do
			if not (ok and map) then break end
			local info = M.GetMapInfo(map)
			if not info then break end
			if info.mapType == ZONE_TYPE then
				local name = Compat.Readable(info.name)
				if type(name) == "string" and name ~= "" then return name end
				break
			end
			if not info.parentMapID or info.parentMapID == 0 or info.parentMapID == map then break end
			map = info.parentMapID
		end
	end
	for _, get in ipairs({ GetRealZoneText or false, GetZoneText or false }) do
		if get then
			local name = Compat.Readable(get())
			if type(name) == "string" and name ~= "" then return name end
		end
	end
	return nil
end

local function number(v)
	v = Compat.Readable(v)
	return type(v) == "number" and v or nil
end

-- The XP tracker's finished levels (QoL/XP.lua: CharState().qol.xp.splits)
-- copied small into the entry, where the other characters read them: all of
-- them at the first write, after that only a level whose numbers changed (a
-- write comes every few seconds while XP comes in). With qol.xpTracker off
-- the entry has none.
local function copySplits(e)
	local q = ns.Get("qol.xpTracker") and ns.CharState().qol
	local src = type(q) == "table" and type(q.xp) == "table" and q.xp.splits
	if type(src) ~= "table" or next(src) == nil then
		e.splits = nil
		return
	end
	local out = type(e.splits) == "table" and e.splits or {}
	for lvl in pairs(out) do
		if type(src[lvl]) ~= "table" then out[lvl] = nil end
	end
	for lvl, sp in pairs(src) do
		if type(lvl) == "number" and type(sp) == "table" and type(sp.seconds) == "number" then
			local c = out[lvl]
			local kills, quests, partial = sp.kills or 0, sp.quests or 0, sp.partial and true or nil
			if not c or c.seconds ~= sp.seconds or c.kills ~= kills or c.quests ~= quests or c.partial ~= partial then
				out[lvl] = { seconds = sp.seconds, kills = kills, quests = quests, partial = partial }
			end
		else
			out[lvl] = nil
		end
	end
	e.splits = next(out) ~= nil and out or nil
end

-- Whether this session's first write has read the logout before it (Alts.LearnRestRank).
local measured = false

-- The current character's entry, written to the saved table. A write MERGES
-- into the entry: a field the client does not read now (it reads empty around
-- logout) keeps its saved value. touch: only `seen` moves and nothing is read
-- (leaving the world, when the client's answers are wrong), and no entry yet
-- is not made. silent: no
-- ALTS_UPDATED (the page asks for a fresh one while it paints). Nothing is
-- written with alts.enabled off.
function Alts.Write(silent, touch, loadAttunes)
	if not Alts.Enabled() then return false end
	local key, name = playerKey()
	if not key then return false end
	local store = chars()
	local e = store[key]
	if touch then
		if type(e) ~= "table" then return false end
		e.seen = Compat.Now()
		return true
	end
	local info = Compat.GetPlayerInfo()
	if type(e) ~= "table" then
		e = not Compat.RealmName() and claim(store, key, name) or nil
	end
	if type(e) ~= "table" then
		-- Filed under the first name alone before (0.3.3): moved to this key.
		local old = oldKey(key, info)
		e = old and type(store[old]) == "table" and store[old] or {}
		if old then store[old] = nil end
		store[key] = e
	end
	e.key = key
	-- The session's first write: what the game added while the character was
	-- logged out tells its Well Rested rank, when nothing was gained since the
	-- entry was written (the same level and XP).
	if not measured then
		measured = true
		local level, xp = number(UnitLevel and UnitLevel("player")), number(UnitXP and UnitXP("player"))
		if e.level and level == e.level and e.xp and xp == e.xp then
			local n = Alts.LearnRestRank(e, liveRested(), Compat.Now())
			if n then e.restRanks = n > 0 and n or nil end
		end
	end
	e.seen = Compat.Now()
	do
		local resting = Compat.Readable(IsResting and IsResting())
		if resting ~= nil then e.resting = resting and true or nil end
		e.rested = liveRested()
		e.name, e.realm = name, info.realm or e.realm
		e.class, e.race = info.class or e.class, info.race or e.race
		e.faction = Compat.GetPlayerFaction() or e.faction
		local level = number(UnitLevel and UnitLevel("player"))
		if level and level >= 1 then e.level = level end
		local xpMax = number(UnitXPMax and UnitXPMax("player"))
		local xp = number(UnitXP and UnitXP("player"))
		if xp and xpMax and (xpMax > 0 or (e.level or 0) >= maxLevel()) then e.xp, e.xpMax = xp, xpMax end
		e.zone = zoneName() or e.zone
		e.bind = Compat.GetBindLocation() or e.bind
		local money = number(GetMoney and GetMoney())
		if money then e.money = money end
		if Compat.Supports and Compat.Supports("skill") then
			local profs = professions()
			if profs then e.profs = profs end
		end
		-- What the other characters' material counts read (Materials.Have).
		local M = ns.Materials
		if M and M.OwnCounts then e.mats = M.OwnCounts() end
		local tabs, active = tabList()
		if tabs then e.tabs, e.active = tabs, active end
		copySplits(e)
		local att = attunementSummary(loadAttunes)
		if att then e.attunes = att end
	end
	if not silent then ns.Fire("ALTS_UPDATED") end
	return true
end

-- One write at most every DELAY seconds however often the events come: one
-- pending timer. A write made at once (camping, quitting, any change while
-- resting) retires it, so a timer from
-- before it does nothing when it fires.
local pending, gen = false, 0

local function schedule(delay)
	if pending then return end
	if C_Timer and C_Timer.After then
		pending = true
		local mine = gen
		ns.After(delay, function()
			if mine ~= gen or not pending then return end
			pending = false
			Alts.Write()
		end)
	else
		Alts.Write()
	end
end

local function now()
	gen = gen + 1
	pending = false
	Alts.Write()
end

-- The frequent events: coalesced, except while resting, when an instant
-- logout is possible and nothing else would catch the change.
local function later()
	if Compat.Readable(IsResting and IsResting()) then now() else schedule(DELAY) end
end

-- The world is going (PLAYER_LEAVING_WORLD, PLAYER_LOGOUT): the client reads
-- wrong now, so only `seen` moves. A pending write is left alone for the
-- same reason.
local function leaving()
	Alts.Write(true, true)
end

---------------------------------------------------------------------------
-- Reading
---------------------------------------------------------------------------

-- How much faster a character rests and how much more it holds: 1 + 4% per
-- rank of Well Rested (entry.restRanks).
local function restFactor(entry)
	local n = type(entry) == "table" and tonumber(entry.restRanks) or 0
	return 1 + WELL_RESTED_RANK * n
end

-- The most rested XP a character holds, in levels: REST_CAP, raised by its
-- Well Rested ranks.
function Alts.RestCap(entry)
	return REST_CAP * restFactor(entry)
end

-- Rested XP a character logged out at entry.seen has by `now`: gaining
-- REST_PER_8H of a level per 8 hours in an inn or city, AWAY_FACTOR of that
-- elsewhere, up to REST_CAP levels, both raised by its Well Rested ranks.
-- nil at the level cap.
function Alts.ProjectRested(entry, at)
	if type(entry) ~= "table" or not entry.xpMax or entry.xpMax <= 0 then return nil end
	if (entry.level or 0) >= maxLevel() then return nil end
	local rested = entry.rested or 0
	local hours = max(0, (at or Compat.Now()) - (entry.seen or at or 0)) / 3600
	local f = restFactor(entry)
	local rate = REST_PER_8H * f * (entry.resting and 1 or AWAY_FACTOR)
	return min(REST_CAP * f * entry.xpMax, rested + entry.xpMax * rate * hours / 8)
end

-- The character's Well Rested rank from one logout: its saved entry (the
-- logout's rested XP, resting, xpMax and seen) against the rested XP it
-- logs in with at `at`. The gain over the base rate, in steps of 4%, is the
-- rank. nil when the login cannot tell: a logout too short (under
-- LEARN_MIN_GAIN of base gain), a gain that is no whole rank (a sleeping
-- bag's or a tent's rest on top), or rested XP at the cap that rank allows
-- (the gain then stopped there). (pure)
function Alts.LearnRestRank(entry, rested, at)
	if type(entry) ~= "table" or not entry.seen or not entry.xpMax or entry.xpMax <= 0 then return nil end
	local hours = (at - entry.seen) / 3600
	local base = entry.xpMax * REST_PER_8H * (entry.resting and 1 or AWAY_FACTOR) * hours / 8
	if base < LEARN_MIN_GAIN then return nil end
	rested = rested or 0
	local r = ((rested - (entry.rested or 0)) / base - 1) / WELL_RESTED_RANK
	local n = floor(r + 0.5)
	if n < 0 or n > WELL_RESTED_MAX or abs(r - n) > 0.3 then return nil end
	if rested >= REST_CAP * (1 + WELL_RESTED_RANK * n) * entry.xpMax - 1 then return nil end
	return n
end

local function isCurrent(entry)
	return entry.key ~= nil and entry.key == Alts.Key()
end
Alts.IsCurrent = isCurrent

function Alts.Rested(entry, at, current)
	if current == nil then current = isCurrent(entry) end
	if current then
		if (entry.level or 0) >= maxLevel() then return nil end
		return liveRested() or 0
	end
	return Alts.ProjectRested(entry, at)
end

-- Rested XP now against the most the character holds: { xp, frac (of a
-- level), cap (in levels), full, away (logged out outside an inn or city),
-- perLevel (the gain per 8 hours, of a level; 0 while the playing character
-- is out of an inn or city, where none comes), fullIn (seconds; nil when
-- full or gaining none), ranks (Well Rested's, learned or nil) }. nil at the
-- level cap or with no level's XP saved.
function Alts.RestInfo(entry, at, current)
	if type(entry) ~= "table" or not entry.xpMax or entry.xpMax <= 0 then return nil end
	if current == nil then current = isCurrent(entry) end
	local xp = Alts.Rested(entry, at, current)
	if not xp then return nil end
	local f = restFactor(entry)
	local cap = REST_CAP * f
	local resting = entry.resting
	if current then resting = Compat.Readable(IsResting and IsResting()) and true or false end
	local perLevel = (current and not resting) and 0 or REST_PER_8H * f * (resting and 1 or AWAY_FACTOR)
	local full = xp >= cap * entry.xpMax - 1
	local fullIn
	if not full and perLevel > 0 then fullIn = (cap * entry.xpMax - xp) / (entry.xpMax * perLevel) * 8 * 3600 end
	return {
		xp = xp, frac = xp / entry.xpMax, cap = cap, full = full, away = not current and not resting,
		perLevel = perLevel, fullIn = fullIn, ranks = tonumber(entry.restRanks),
	}
end

-- The playing character is pinned first; only offline fractions need ranking.
local function fraction(entry, at)
	local r = Alts.ProjectRested(entry, at)
	if not r or not entry.xpMax or entry.xpMax <= 0 then return 0 end
	return r / entry.xpMax
end

function Alts.List(sortBy)
	local at = Compat.Now()
	local list = {}
	for key, e in pairs(chars()) do
		if type(e) == "table" then
			e.key = e.key or key
			list[#list + 1] = e
		end
	end
	local function byRecent(a, b)
		local sa, sb = a.seen or 0, b.seen or 0
		if sa ~= sb then return sa > sb end
		return a.key < b.key
	end
	local me = Alts.Key()
	local rank
	if sortBy == "rested" then
		local cache = {}
		for _, e in ipairs(list) do
			if e.key ~= me then cache[e] = fraction(e, at) end
		end
		rank = function(a, b)
			if cache[a] ~= cache[b] then return cache[a] > cache[b] end
			return byRecent(a, b)
		end
	elseif sortBy == "level" then
		rank = function(a, b)
			if (a.level or 0) ~= (b.level or 0) then return (a.level or 0) > (b.level or 0) end
			return byRecent(a, b)
		end
	else
		rank = byRecent
	end
	table.sort(list, function(a, b)
		local am, bm = a.key == me, b.key == me
		if am ~= bm then return am end
		return rank(a, b)
	end)
	return list
end

function Alts.Forget(key)
	if key == nil or key == Alts.Key() then return false end
	local c = chars()
	if c[key] == nil then return false end
	c[key] = nil
	return true
end

-- The Leveling view's numbers, from entries in the order given (Alts.List's):
--   Alts.Leveling(list) -> { chars = { entry, ... } with a level saved,
--     missing = { entry, ... } without, levels = { level, ... } ascending (any
--     of them saved), totals[i][level] = seconds chars[i] played from its first
--     saved level to the end of that one, fastest[level] = i of the quickest
--     whole level where two or more have one; no winner for a tie }
function Alts.Leveling(list)
	local out = { chars = {}, missing = {}, levels = {}, totals = {}, fastest = {} }
	local seen = {}
	for _, e in ipairs(list or {}) do
		local sp = type(e) == "table" and e.splits
		if type(sp) == "table" and next(sp) ~= nil then
			out.chars[#out.chars + 1] = e
			for lvl in pairs(sp) do
				if type(lvl) == "number" and not seen[lvl] then
					seen[lvl] = true
					out.levels[#out.levels + 1] = lvl
				end
			end
		elseif type(e) == "table" then
			out.missing[#out.missing + 1] = e
		end
	end
	table.sort(out.levels)
	local sums = {}
	for i in ipairs(out.chars) do out.totals[i], sums[i] = {}, 0 end
	for _, lvl in ipairs(out.levels) do
		local whole, best, winner = 0, nil, nil
		for i, e in ipairs(out.chars) do
			local s = e.splits[lvl]
			if s then
				sums[i] = sums[i] + s.seconds
				out.totals[i][lvl] = sums[i]
				if not s.partial then
					whole = whole + 1
					if not best or s.seconds < best then best, winner = s.seconds, i
					elseif s.seconds == best then winner = nil end
				end
			end
		end
		if whole > 1 then out.fastest[lvl] = winner end
	end
	return out
end

---------------------------------------------------------------------------
-- Writing as the character plays
---------------------------------------------------------------------------

local EVENTS = { "PLAYER_LEVEL_UP", "PLAYER_XP_UPDATE", "ZONE_CHANGED_NEW_AREA", "PLAYER_MONEY", "SKILL_LINES_CHANGED", "QUEST_TURNED_IN" }
local REQUESTS = { "PLAYER_CAMPING", "PLAYER_QUITING" } -- the player asked to leave: still in the world
local started, tabsHandle, matsHandle, codexHandle = false, nil, nil, nil

-- Listening only while alts.enabled is on.
local function start()
	if started then return end
	started = true
	for _, ev in ipairs(EVENTS) do ns.RegisterEvent(ev, later) end
	tabsHandle = ns.On("TABS_CHANGED", later)
	matsHandle = ns.On("MATERIALS_COUNTS", later)
	codexHandle = ns.On("CODEX_LOADED", later)
	ns.RegisterEvent("PLAYER_UPDATE_RESTING", now) -- an inn entered and left within seconds still counts
	for _, ev in ipairs(REQUESTS) do ns.RegisterEvent(ev, now) end -- an event this client lacks is skipped
	ns.RegisterEvent("PLAYER_LEAVING_WORLD", leaving)
	ns.RegisterEvent("PLAYER_LOGOUT", leaving)
end

local function stop()
	if not started then return end
	started = false
	gen, pending = gen + 1, false
	for _, ev in ipairs(EVENTS) do ns.UnregisterEvent(ev, later) end
	ns.Off(tabsHandle)
	ns.Off(matsHandle)
	ns.Off(codexHandle)
	ns.UnregisterEvent("PLAYER_UPDATE_RESTING", now)
	for _, ev in ipairs(REQUESTS) do ns.UnregisterEvent(ev, now) end
	ns.UnregisterEvent("PLAYER_LEAVING_WORLD", leaving)
	ns.UnregisterEvent("PLAYER_LOGOUT", leaving)
end

local loggedIn = false
ns.OnLogin(function()
	loggedIn = true
	if not Alts.Enabled() then return end
	-- The move to the realm-less key, at once: until then the old entry would
	-- read as another character (Materials' alts counts).
	local key, name = playerKey()
	if key and not Compat.RealmName() and type(chars()[key]) ~= "table" then claim(chars(), key, name) end
	if C_Timer and C_Timer.After then schedule(LOGIN_DELAY) else now() end
	start()
end)

ns.On("SETTING_CHANGED", function(path)
	if not loggedIn then return end
	if path == "qol.xpTracker" or path == "qol" then
		if started then now() end
		return
	end
	if path ~= "alts.enabled" and path ~= "alts" and path ~= "" then return end
	if Alts.Enabled() then
		start()
		now()
	else
		stop()
	end
end)

ns.RegisterCommand("alts", function() ns.Fire("SHOW_ALTS") end, L["Show your characters"])
