-- End Game and the Weekly guide read the same character snapshot. Quest
-- offers come from the NPC window, never a guess at a rotation by date.
local _, ns = ...
local L, C = ns.L, ns.Compat
local format, floor = string.format, math.floor
local W = {}
ns.Weekly = W

local activities = {
	{ key = "pix", pillar = "dungeons", name = L["Weekly dungeon"], quests = { 96075, 96076, 96087, 96088 } },
	{ key = "barrow", pillar = "raids", name = L["The Barrow Deeps"] },
	{ key = "onyxia", pillar = "raids", name = L["Onyxia's Lair"] },
	{ key = "hyjal", pillar = "raids", name = L["Hyjal Summit"] },
	{ key = "reals", pillar = "reals", name = L["Undermine Reals"] },
	{ key = "pvp", pillar = "pvp", name = L["Field of Honor"], quests = { 96912, 96913, 96914, 96915 } },
}
local titles = {
	[96075] = L["In Demand - Blackrock Legal Records"],
	[96076] = L["In Demand - Ancient Elven Curiosities"],
	[96087] = L["In Demand - Plague Records"],
	[96088] = L["In Demand - Titan Relics"],
}
local questKey, byKey, raidNames = {}, {}, { ["Barrow Deeps"] = "barrow" }
for _, a in ipairs(activities) do
	byKey[a.key] = a
	if a.pillar == "raids" then raidNames[a.name] = a.key end
	for _, q in ipairs(a.quests or {}) do questKey[q] = a.key end
end
-- Instance names are in the client's language, which may differ from the
-- language Polestar displays. Do not equate group size alone with a raid.
raidNames["The Barrow Deeps"], raidNames["Onyxia's Lair"], raidNames["Hyjal Summit"] = "barrow", "onyxia", "hyjal"

local function lockouts()
	local locks, left, unknown = {}, nil, false
	if not (ns.Maps and ns.Maps.GetSavedLockouts) then return locks end
	local onyxia = C.GetAreaName(2159)
	for _, l in ipairs(ns.Maps.GetSavedLockouts()) do
		local key = raidNames[l.name] or (onyxia and l.name == onyxia and "onyxia")
		if l.isRaid and l.resetIn > 0 then
			if key then
				locks[key] = l
				if not l.extended then left = math.min(left or l.resetIn, l.resetIn) end
			else
				-- An unfamiliar client name could be one of the raids we track.
				unknown = true
			end
		end
	end
	return locks, left, unknown
end

-- GetQuestResetTime is the daily reset. Keep the last known weekly boundary
-- over a reload or a temporarily missing clock, and recheck when it passes.
local WEEK = 7 * 86400
local function resetAt(now, raidLeft)
	local api = C_DateAndTime
	if api and api.GetSecondsUntilWeeklyReset then
		local left = C.Readable(api.GetSecondsUntilWeeklyReset())
		if type(left) == "number" and left > 0 and left <= WEEK then return now + left end
	end
	if api and api.GetWeeklyResetStartTime then
		local at = C.Readable(api.GetWeeklyResetStartTime())
		if type(at) == "number" and at <= now and at + WEEK > now then return at + WEEK end
	end
	-- These three raids share the region's weekly reset. An extended
	-- lockout, an unrelated raid or a dungeon cannot supply that clock.
	if raidLeft and raidLeft <= WEEK then return now + raidLeft end
end

local function state(raidLeft)
	local char = ns.CharState()
	if type(char.weekly) ~= "table" then char.weekly = {} end
	local s = char.weekly
	if type(s.enabled) ~= "table" then s.enabled = {} end
	if type(s.hidden) ~= "table" then s.hidden = {} end
	local now = C.Now()
	local reset = resetAt(now, raidLeft)
	local week = s.week
	if type(week) ~= "table" or type(week.since) ~= "number" then
		week = { since = now }
		s.week = week
	end
	-- The server may clear a weekly quest's log entry and completion flag
	-- after its clock rolls. Remember which evidence belongs to last week.
	if (type(week.reset) == "number" and (week.reset <= now or (reset and reset - week.reset > WEEK / 2)))
		or (reset and not week.reset and week.since < reset - WEEK) then
		week = { since = now, staleFlag = week.finishedPix or (week.turned and week.turned.pix),
			staleLog = week.activePix }
		s.week = week
	end
	if reset then week.reset = reset end
	return s, week
end

function W.ResetSeconds()
	local _, week = state()
	if type(week.reset) == "number" then return math.max(0, week.reset - C.Now()) end
end

function W.ResetText()
	local left = W.ResetSeconds()
	if not left then return L["Reset time unknown"] end
	local span
	if left >= 86400 then
		span = format(L["%dd %dh"], floor(left / 86400), floor(left / 3600) % 24)
	elseif left >= 3600 then
		span = format(L["%dh %dm"], floor(left / 3600), floor(left / 60) % 60)
	else
		span = format(L["%dm"], math.max(1, math.ceil(left / 60)))
	end
	return format(L["Resets in %s"], span)
end

local function enabled(s, pillar)
	local v = s.enabled[pillar]
	if v == nil then return pillar ~= "pvp" end
	return v == true
end

function W.Enabled(pillar)
	return enabled(state(), pillar)
end

function W.Focus()
	local _, week = state()
	return week.focus
end

function W.SetFocus(key)
	local _, week = state()
	week.focus = key
end

local function questRow(r, a, week)
	-- A turn-in event can precede both the log update and the completion
	-- flag. Field of Honor also has earlier weeks' permanent quest flags.
	local turned = week.turned and week.turned[a.key]
	local q = week.offered and week.offered[a.key]
	local completed
	for _, id in ipairs(a.quests) do
		local inLog = C.IsOnQuest(id)
		if id == week.staleLog and not inLog then week.staleLog = nil end
		if inLog and id ~= turned and id ~= week.staleLog then
			q, r.inLog = id, true
			break
		end
		if a.key == "pix" then
			local done = C.IsQuestCompleted(id)
			if id == week.staleFlag and not done then week.staleFlag = nil end
			if done and id ~= week.staleFlag then completed = id end
		end
	end
	if not r.inLog and (turned or (completed and (not q or completed == q))) then
		r.done, q = true, turned or completed
	end
	if a.key == "pix" then
		week.activePix = r.inLog and q or nil
		week.finishedPix = r.done and q or nil
	end
	r.quest = q
	if q then r.title = C.GetQuestTitle(q) or ns.Names.Cached("quest", q) or titles[q] end
	if r.inLog then
		r.ready = C.IsQuestReadyForTurnIn(q)
		local lines = C.GetQuestObjectives(q)
		r.objectives = lines
		if lines and a.key == "pvp" and #lines == 1 then
			r.cur, r.max = lines[1].numFulfilled, lines[1].numRequired
		elseif lines then
			r.cur, r.max = 0, #lines
			for i = 1, #lines do
				if lines[i].finished then r.cur = r.cur + 1 end
			end
		end
	end
	if r.done then r.status = L["Turned in"]
	elseif r.ready then r.status = L["Ready to turn in"]
	elseif r.cur then r.status = format(L["%d / %d"], r.cur, r.max)
	elseif r.inLog then r.status = L["In progress"]
	elseif q then r.status = L["Pick up"]
	else r.status = a.key == "pix" and L["Visit Pix Xizzix"] or L["Check for a quest"] end
end

local raidInfo, lastRequest
local function raidRow(r, lock, unknown)
	if r.key == "onyxia" and W.HasAmulet then
		r.amulet = W.HasAmulet()
		if r.amulet == false then r.banked = W.HasAmulet(true) end
	end
	if not lock then
		r.status = raidInfo and not unknown and L["No lockout"] or L["Check lockout"]
		if r.amulet == false then r.status = r.banked and L["Amulet in bank"] or L["Needs amulet"] end
		return
	end
	r.locked, r.status = true, L["Saved"]
	if lock.total and lock.total > 0 and lock.done then
		r.cur, r.max = lock.done, lock.total
		r.done = r.cur >= r.max
		r.status = r.done and L["Cleared"] or format(L["%d / %d bosses"], r.cur, r.max)
	end
end

local function balance(r)
	-- The currency tab holds Reals. A bag count of zero says nothing about
	-- that balance, and hitting the cap is not a weekly objective.
	local info = C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo and C_CurrencyInfo.GetCurrencyInfo(3469)
	local amount = type(info) == "table" and C.Readable(info.quantity)
	if type(amount) == "number" then
		r.cur = amount
		r.iconFileID = C.Readable(info.iconFileID)
		local cap = C.Readable(info.maxQuantity)
		r.max = type(cap) == "number" and cap > 0 and cap or 165
		r.status = format(L["%d / %d"], r.cur, r.max)
	else
		r.status = L["Check currency"]
	end
end

local function snapshot()
	local rows = {}
	local locks, left, unknown = lockouts()
	local s, week = state(left)
	for i, a in ipairs(activities) do
		local key = a.key
		local r = { key = key, name = a.name, pillar = a.pillar, enabled = enabled(s, a.pillar), hidden = s.hidden[key] == true,
			done = false, inLog = false, ready = false, locked = false }
		if a.quests then questRow(r, a, week)
		elseif a.pillar == "raids" then raidRow(r, locks[key], unknown)
		else balance(r) end
		r.manual = not r.done and week.marked ~= nil and week.marked[key] == true
		r.skipped = week.skipped ~= nil and week.skipped[key] == true
		if r.manual then r.done, r.status = true, L["Marked complete"] end
		if r.done then r.skipped = false
		elseif r.skipped then r.status = L["Skipped this week"] end
		rows[i] = r
	end
	return rows
end

local rows, label
local function same(a, b)
	if a == b then return true end
	if type(a) ~= "table" or type(b) ~= "table" then return false end
	for k, v in pairs(a) do if not same(v, b[k]) then return false end end
	for k in pairs(b) do if a[k] == nil then return false end end
	return true
end

-- Only a character who has opened the feature needs a ticking clock.
local function tick()
	W.Refresh()
	ns.After(math.max(1, math.min(60, W.ResetSeconds() or 60)), tick)
end

function W.Refresh(requestRaidInfo)
	local old, oldLabel = rows, label
	rows, label = snapshot(), W.ResetText()
	if not old then
		ns.After(math.max(1, math.min(60, W.ResetSeconds() or 60)), tick)
	elseif oldLabel ~= label or not same(rows, old) then
		ns.Fire("WEEKLY_CHANGED")
	end
	local client = ns.Maps and ns.Maps.Client
	if requestRaidInfo and client and client.RequestRaidInfo and (not lastRequest or C.Now() - lastRequest >= 10) then
		lastRequest = C.Now()
		client.RequestRaidInfo()
	end
end

function W.Row(key)
	if not rows then W.Refresh() end
	for _, r in ipairs(rows) do if r.key == key then return r end end
end

function W.Rows(includeHidden)
	if not rows then W.Refresh() end
	local out = {}
	for _, r in ipairs(rows) do
		if includeHidden or (r.enabled and not r.hidden) then out[#out + 1] = r end
	end
	return out
end

function W.SetEnabled(pillar, on)
	local s = state()
	s.enabled[pillar] = on == true
	W.Refresh()
end

function W.Hide(key, on)
	local s = state()
	s.hidden[key] = on or nil
	W.Refresh()
end

local function mark(key, on, field, other)
	if not byKey[key] or key == "reals" then return end
	local _, week = state()
	week[field] = week[field] or {}
	week[field][key] = on or nil
	if on and week[other] then week[other][key] = nil end
	W.Refresh()
end

function W.Skip(key, on) mark(key, on, "skipped", "marked") end
function W.Mark(key, on) mark(key, on, "marked", "skipped") end

local pending
local function refresh()
	pending = false
	if rows then W.Refresh() end
end
local function queue()
	if rows and not pending then pending = true; ns.After(0, refresh) end
end

local function remember(id, field)
	local key = questKey[id]
	if not key then return end
	local _, week = state()
	week[field] = week[field] or {}
	week[field][key] = id
	queue()
end
local function offers(source)
	if not rows and (C.GetPlayerLevel() or 0) < 60 then return end
	for _, id in ipairs(C.GetOfferedQuests(source) or {}) do remember(id, "offered") end
end

ns.RegisterEvent("GOSSIP_SHOW", function() offers("gossip") end)
ns.RegisterEvent("QUEST_GREETING", function() offers("greeting") end)
ns.RegisterEvent("QUEST_DETAIL", function() offers("detail") end)
ns.RegisterEvent("QUEST_TURNED_IN", function(_, id) remember(id, "turned") end)
ns.RegisterEvent("QUEST_ACCEPTED", function(_, first, second)
	local id = type(second) == "number" and second or first
	local key = questKey[id]
	if not key then return end
	-- A fresh acceptance is stronger evidence than a previous turn-in,
	-- even when the weekly clock is unavailable.
	local _, week = state()
	if week.turned then week.turned[key] = nil end
	if key == "pix" then week.staleLog = nil end
	remember(id, "offered")
end)
ns.RegisterEvent("UPDATE_INSTANCE_INFO", function() raidInfo = true; queue() end)
ns.RegisterEvent("ENCOUNTER_END", function(_, _, _, _, _, success)
	if not rows or C.Readable(success) ~= 1 then return end
	local _, kind = C.IsInInstance()
	if kind == "raid" then ns.After(1, function() W.Refresh(true) end) end
end)
ns.RegisterEvent("CURRENCY_DISPLAY_UPDATE", queue)
ns.RegisterEvent("BAG_UPDATE_DELAYED", queue)
ns.RegisterEvent("PLAYERBANKSLOTS_CHANGED", queue)
ns.RegisterEvent("PLAYER_ENTERING_WORLD", queue)
ns.On("QUEST_LOG_REFRESH", refresh)
