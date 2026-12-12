-- Polestar Group Finder: searches, and what to do with the messages of
-- other players who run it.
--
-- The message formats are in Protocol.lua, the channels in Channels.lua.
-- A search of your own only ever goes out from a click or a key press, and
-- its updates (a quest left it, it ended) go to the same players. An answer
-- to someone else's search goes out without a click while `autoReply`
-- is on (on by default), and only for quests you have.

local ns = select(2, ...).GroupFinder.Private
local L = ns.L
local Protocol = ns.Protocol
local Channels = ns.Channels

local Comm = {}
ns.Comm = Comm

local SEARCH_GAP = 10     -- seconds between two searches of yours (a click)
local RETRY_EVERY = 10    -- while nobody is found, the search is asked again this often
local SEARCH_FOR = 300    -- for at most this long, then it is over
local REPLY_GAP = 20      -- seconds between two answers to the same player (a searcher's own gap)

local lastSearch = -math.huge
local searchStart       -- when the click started the search in progress
local run = 0           -- the retry loop in force (a new search or Stop ends the old one)
local pausedRetry       -- `run` id paused while on a flight path, resumed on landing
local lastReply = {} -- sender -> time of our last answer

-- Why a search cannot go out now (printed), or nil.
local function blocked()
	if not ns.Get("enabled") then return L["The group finder is off. Turn it on in its panel or in Polestar's settings."] end
	if IsInInstance and IsInInstance() then return L["Searching is off inside an instance."] end
	if ns.OnTaxi and ns.OnTaxi() then return L["Searching is paused while on a flight path."] end
end

---------------------------------------------------------------------------
-- Searches
---------------------------------------------------------------------------

Comm.SEARCH_GAP = SEARCH_GAP
function Comm.SearchCooldown()
	return math.max(0, SEARCH_GAP - (ns.Now() - lastSearch))
end

-- Your current-step quest(s): a session (Session.lua) that lasts until they
-- are done. `only`: one open quest of your log to search for (a goal row's
-- button, a quest menu's row), whatever the route; else the current live step's
-- open quests only.
function Comm.Search(only)
	local why = blocked()
	if why then ns.Print(why) return false end
	local wait = Comm.SearchCooldown()
	if wait > 0 then ns.Debug(L["Wait %d s before searching again."], math.ceil(wait)) return false end
	local quests
	if only then
		quests = ((ns.Quests.Has(only) or ns.Quests.PreAccept(only)) and ns.Quests.Pending(only))
			and { { id = only, kind = ns.Quests.Kind(only) or "k" } } or {}
	else
		quests = ns.Quests.Relevant()
	end
	if #quests == 0 then
		ns.Print(only and L["That quest is not open in your quest log."] or L["No quest to group for on your current step."])
		return false
	end
	local text, count = Protocol.Search(quests)
	local sentOn = Channels.SendPublic(text)
	if #sentOn == 0 then ns.Print(L["The finder's channel cannot send right now. Try /polestar finder test."]) return false end
	lastSearch = ns.Now()
	ns.searchedAt = lastSearch
	searchStart = lastSearch
	ns.Session.Start(quests)
	-- One quest asked for (a goal row's button, a quest menu): the panel names it.
	ns.searchOnly = only
	ns.Debug(L["Search sent on %s for %d quest(s)."], table.concat(sentOn, ", "), count)
	ns.Fire("SEARCHED", quests, sentOn)
	run = run + 1
	pausedRetry = nil
	Comm.Retry(run)
	return true
end

-- How long a search asks: SEARCH_FOR with the option autoRetry, else one
-- wait (RETRY_EVERY) and it is over.
local function askFor()
	return ns.Get("autoRetry") and SEARCH_FOR or RETRY_EVERY
end

-- Is the search still asking (nobody found yet, within its time)?
function Comm.Searching()
	return ns.Session.Active() and searchStart ~= nil and #ns.Matcher.List() == 0
		and ns.Now() - searchStart < askFor()
end

-- Seconds before the search is asked again.
function Comm.RetryLeft()
	return math.max(0, RETRY_EVERY - (ns.Now() - lastSearch))
end
Comm.RETRY_EVERY, Comm.SEARCH_FOR = RETRY_EVERY, SEARCH_FOR

-- With the option autoRetry (off by default), the search you started asks
-- again every RETRY_EVERY seconds while nobody is found, for SEARCH_FOR at
-- most; without it, it asks once. Then, with nobody found, the search is
-- over: the session stops, and with it everything a stranger's message could
-- make this client do for it (auto-group's answer, an expected invitation, a
-- followed G). Once someone is found it stops asking but the search stays,
-- for its updates, until its quests are done or Stop, in an instance or with
-- the finder off.
function Comm.Retry(id)
	ns.After(RETRY_EVERY, function()
		if id ~= run or not ns.Session.Active() or not ns.Get("enabled") then return end
		if #ns.Matcher.List() > 0 then return end
		if IsInInstance and IsInInstance() then return end
		if ns.OnTaxi and ns.OnTaxi() then
			pausedRetry = id
			Comm.Retry(id)
			return
		end
		pausedRetry = nil
		-- Asked out with nobody found: the search ends.
		if ns.Now() - (searchStart or 0) >= askFor() then
			if ns.Get("autoRetry") then ns.Debug(L["No one found in 5 minutes: no more asking. Press Find a group to try again."]) end
			Comm.Stop()
			ns.Session.Stop("asked")
			ns.Fire("SEARCH_RETRY")
			return
		end
		if #Channels.SendPublic((Protocol.Search(ns.Session.List()))) > 0 then
			lastSearch = ns.Now()
			ns.searchedAt = lastSearch
			ns.Fire("SEARCH_RETRY")
		end
		Comm.Retry(id)
	end)
end

-- The search changed (an objective is done): say what is left. The channel's
-- copy never carries our position; the players found get it whispered.
function Comm.Update()
	if not (ns.Get("enabled") and ns.Session.Active()) then return end
	if ns.OnTaxi and ns.OnTaxi() then return end
	local list = ns.Session.List()
	Channels.SendQuiet((Protocol.Search(list)), (Protocol.Search(list, true)))
end

-- The search is over: tell the players who listed us.
function Comm.Stop()
	if not ns.Get("enabled") then return end
	if ns.OnTaxi and ns.OnTaxi() then return end
	Channels.SendQuiet(Protocol.Stop())
end

-- Stop from a click or /polestar finder stop.
-- Everything at once: the retries, the session, the wait; Find a group is
-- back at once.
function Comm.StopSearch()
	if not ns.Session.Active() then return end
	Comm.Stop()
	run = run + 1
	pausedRetry = nil
	ns.searchedAt = nil
	ns.searchOnly = nil
	lastSearch = -math.huge
	ns.Session.Stop("manual")
	ns.Debug(L["Search stopped."])
end

---------------------------------------------------------------------------
-- Receiving
---------------------------------------------------------------------------

local ACCEPTED = { CHANNEL = true, WHISPER = true }

local function ignored(sender)
	if C_FriendList and C_FriendList.IsIgnored then
		local ok, r = pcall(C_FriendList.IsIgnored, sender)
		if ok and r then return true end
	end
	return false
end

-- Forget the answers older than REPLY_GAP: the table never outgrows a crowd's last 20 s.
local function pruneReplies(now)
	for k, t in pairs(lastReply) do
		if now - t >= REPLY_GAP then lastReply[k] = nil end
	end
end

-- Answers wait a moment at random, so that a crowd does not answer at once.
local function answerLater(text, sender)
	ns.After(0.5 + math.random() * 2, function()
		if not ns.Get("enabled") or (ns.OnTaxi and ns.OnTaxi()) or (IsInInstance and IsInInstance()) then return end
		Channels.Whisper(text, sender)
	end)
end

-- S and R. Only quests in Matcher.Mine (the active search, or the current live
-- step when idle) are matched, listed or answered — idle quests elsewhere in
-- the quest log are ignored completely.
-- What a stranger's message can make this client do is bounded by the
-- player's own search: an R is taken only while a search of ours runs (an
-- answer nobody asked for lists nobody), and auto-group (an expected
-- invitation, an answer without autoReply) only for a quest of that search.
local function onSearchOrReply(sender, m, chatType)
	local Matcher, Session = ns.Matcher, ns.Session
	local listed = {}
	local searching, shared = Session.Active(), false
	for _, q in ipairs(m.quests) do
		if Matcher.Mine(q.id) then
			listed[#listed + 1] = q.id
			if searching and Session.Has(q.id) then shared = true end
		end
	end
	if m.kind == "R" then
		if searching and #listed > 0 then Matcher.Add(sender, m, listed, "reply") end
		return
	end
	if #listed == 0 then
		-- Their search no longer covers anything we look for.
		Matcher.Remove(sender)
		return
	end
	Matcher.Add(sender, m, listed, "asking")
	-- A whispered search is an update to a player already found: no new answer.
	-- Two players with auto-group on, searching for the same quest, group
	-- without a click: then the answer goes even with autoReply off, and the
	-- searcher is expected to invite us. Without a search of ours, only
	-- autoReply answers, and nobody is expected.
	local wantsGroup = shared and ns.Get("autoGroup") and m.flags:find("g", 1, true) ~= nil
		and not m.flags:find("t", 1, true) and not (ns.OnTaxi and ns.OnTaxi())
		and Matcher.SameZone(m)
	if (ns.Get("autoReply") or wantsGroup) and chatType ~= "WHISPER" and ns.Now() - (lastReply[sender] or -math.huge) >= REPLY_GAP then
		pruneReplies(ns.Now())
		lastReply[sender] = ns.Now()
		if wantsGroup then ns.Group.Expect(sender) end
		-- Our position only to a player who says they are on a quest of our search (anyone can claim one).
		local visible = Matcher.Get(sender) ~= nil and (not ns.Get("sameZoneOnly") or Matcher.SameZone(m))
		answerLater(Protocol.Reply(listed, searching and visible), sender)
	end
end

local function onMessage(_, prefix, text, chatType, sender)
	if prefix ~= Protocol.PREFIX or not ns.Get("enabled") or not ACCEPTED[chatType] then return end
	sender = ns.Readable(sender)
	text = ns.Readable(text)
	if type(sender) ~= "string" or sender == "" then return end
	local m = Protocol.Decode(text)
	if not m then return end
	if m.sid == Protocol.sid then
		-- Our own message came back: this channel works.
		Channels.SetStatus(chatType, "ok")
		return
	end
	ns.Debug("<- %s from %s on %s", m.kind, sender, chatType)
	if m.kind == "T" or ignored(sender) then return end
	if IsInInstance and IsInInstance() then return end
	if m.kind == "X" then ns.Matcher.Remove(sender) return end
	if ns.OnTaxi and ns.OnTaxi() then return end
	if m.kind == "G" then ns.Group.OnRequest(sender, m) return end
	-- A player of the other faction cannot group with us.
	local theirs, mine = m.flags:match("[AH]"), Protocol.Flags():match("[AH]")
	if theirs and mine and theirs ~= mine then return end
	if m.kind == "P" then
		if chatType == "WHISPER" then ns.Group.OnPosition(sender, m) end
		return
	end
	if not ns.Lang.Compatible(m.langs) then
		if m.kind == "S" or m.kind == "R" then ns.Matcher.Remove(sender) end
		return
	end
	onSearchOrReply(sender, m, chatType)
end

ns.RegisterEvent("CHAT_MSG_ADDON", onMessage)

local function resumeFromTaxi()
	if ns.OnTaxi and ns.OnTaxi() then return end
	if pausedRetry and pausedRetry == run and ns.Session.Active() and ns.Get("enabled") then
		pausedRetry = nil
		if #ns.Matcher.List() > 0 or (IsInInstance and IsInInstance()) then return end
		if ns.Now() - (searchStart or 0) >= askFor() then
			if ns.Get("autoRetry") then ns.Debug(L["No one found in 5 minutes: no more asking. Press Find a group to try again."]) end
			Comm.Stop()
			ns.Session.Stop("asked")
			ns.Fire("SEARCH_RETRY")
			return
		end
		if #Channels.SendPublic((Protocol.Search(ns.Session.List()))) > 0 then
			lastSearch = ns.Now()
			ns.searchedAt = lastSearch
			ns.Fire("SEARCH_RETRY")
		end
		run = run + 1
		Comm.Retry(run)
	end
end
ns.RegisterEvent("PLAYER_CONTROL_GAINED", resumeFromTaxi)
ns.On("SESSION", function() if not ns.Session.Active() then pausedRetry = nil end end)

ns.Search = Comm.Search
