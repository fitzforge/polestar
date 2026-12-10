-- Polestar Group Finder: which channels carry our messages, and sending
-- on them.
--
-- Searches go on CHANNEL only: the hidden PSGroupFinder channel that every
-- player running the finder joins. WHISPER carries the answers and the
-- updates to the players found. No SAY or YELL (Forever's client refuses
-- addon messages there) and no GUILD (the finder talks to the players who
-- run it, wherever their guild). Channels.status says what the channel did:
-- "ok" (our message came back), "sent" (the client took it, no echo yet),
-- "fail" (refused, with the code) or "skip" (not joined yet). Nothing is sent to test them unless the player asks
-- (Channels.Test: the Test button, /polestar finder test); the first search tells too.

local ns = select(2, ...).GroupFinder.Private
local L = ns.L
local Throttle = ns.Throttle
local Protocol = ns.Protocol

local Channels = {}
ns.Channels = Channels

Channels.NAME = "PSGroupFinder"
Channels.ORDER = { "CHANNEL" }
Channels.status = {} -- chatType -> { state, code, at }

local PROBE_WAIT = 4   -- seconds to wait for a probe's echo
local JOIN_DELAY = 6   -- seconds after login before joining (keeps /1, /2 for the game's)
local MAX_WHISPERS = 8 -- players told by whisper when a search changes
local MAX_CHANNELS = 10 -- WoW's joined-channel cap (MAX_WOW_CHAT_CHANNELS)
local prefixReady = false

function Channels.SetStatus(chatType, state, code)
	local old = Channels.status[chatType]
	-- An echo is proof: a later "sent" does not take it back.
	if old and old.state == "ok" and state == "sent" then return end
	Channels.status[chatType] = { state = state, code = code, at = ns.Now() }
	ns.Fire("CHANNELS")
end

function Channels.RegisterPrefix()
	if prefixReady or not (C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix) then return end
	prefixReady = pcall(C_ChatInfo.RegisterAddonMessagePrefix, Protocol.PREFIX)
end

---------------------------------------------------------------------------
-- The hidden channel
---------------------------------------------------------------------------

function Channels.ChannelId()
	if not GetChannelName then return nil end
	local id = ns.Readable(GetChannelName(Channels.NAME))
	return (type(id) == "number" and id > 0) and id or nil
end

-- How many chat channels the client currently holds (id, name, disabled triples).
local function channelCount()
	if not GetChannelList then return 0 end
	local list, n = { GetChannelList() }, 0
	for i = 1, #list - 1 do
		if type(list[i]) == "number" and type(list[i + 1]) == "string" then n = n + 1 end
	end
	return n
end
local function channelLimit()
	return (type(MAX_WOW_CHAT_CHANNELS) == "number" and MAX_WOW_CHAT_CHANNELS > 0) and MAX_WOW_CHAT_CHANNELS or MAX_CHANNELS
end

local function hideChannel()
	if not ChatFrame_RemoveChannel then return end
	for i = 1, (NUM_CHAT_WINDOWS or 10) do
		local f = _G["ChatFrame" .. i]
		if f then pcall(ChatFrame_RemoveChannel, f, Channels.NAME) end
	end
end

-- Joins the hidden channel. A custom channel belongs to whoever made it
-- first, who can set a password on it, ban or kick: then the join fails, and
-- the finder says why (Channels.OnNotice). A moment later, a line says the
-- finder could not join, so it never fails unseen.
function Channels.Join()
	if Channels.ChannelId() then hideChannel() return end
	local limit = channelLimit()
	if channelCount() >= limit then
		Channels.SetStatus("CHANNEL", "skip", L["all 10 chat channels are full"])
		ns.Print(L["The group finder could not join its channel %s: all %d chat channels are full. Leave one custom channel, then turn the finder off and back on (or /reload)."], Channels.NAME, limit)
		return
	end
	local join = JoinTemporaryChannel or JoinChannelByName
	if not join then return end
	pcall(join, Channels.NAME)
	ns.After(1, hideChannel)
	ns.After(3, function()
		if ns.Get("enabled") and not Channels.ChannelId() then
			if channelCount() >= limit then
				Channels.SetStatus("CHANNEL", "skip", L["all 10 chat channels are full"])
				ns.Print(L["The group finder could not join its channel %s: all %d chat channels are full. Leave one custom channel, then turn the finder off and back on (or /reload)."], Channels.NAME, limit)
			else
				ns.Print(L["The group finder could not join its channel %s. If a line above says why (a password, a ban), the finder can't search until that is lifted."], Channels.NAME)
			end
		end
	end)
end

---------------------------------------------------------------------------
-- The channel's notices
---------------------------------------------------------------------------

-- Our own join, leave and change: only our traffic (ChatFilter.lua hides them).
Channels.ROUTINE = { YOU_JOINED = true, YOU_LEFT = true, YOU_CHANGED = true }

-- True when a notice's arguments name the finder's channel ("5. PSGroupFinder"
-- or the base name, depending on the client).
function Channels.Names(...)
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		if type(v) == "string" and v:find(Channels.NAME, 1, true) then return true end
	end
	return false
end

local NOTICE = {
	WRONG_PASSWORD = L["it has a password: the finder can't join it"],
	PASSWORD_CHANGED = L["a password was set on it"],
	BANNED = L["you are banned from it: the finder can't search there"],
	PLAYER_BANNED = L["a player was banned"],
	PLAYER_KICKED = L["a player was kicked"],
	OWNER_CHANGED = L["it has a new owner"],
	CHANNELS_FULL = L["all 10 chat channels are full"],
}
local SAID_EVERY = 10 -- seconds: the same notice about the same player is said once
local said = {}

-- Every other notice about the channel (a password, a ban, a kick, a new
-- owner): whoever owns a custom channel can lock the finder out for everyone,
-- and the game may not show it, as no chat window lists the hidden channel.
-- So the finder says it itself, once per SAID_EVERY seconds for the same one.
function Channels.OnNotice(event, kind, who, ...)
	if not ns.Get("enabled") or type(kind) ~= "string" or Channels.ROUTINE[kind] then return end
	if not Channels.Names(who, ...) then return end
	local player = event == "CHAT_MSG_CHANNEL_NOTICE_USER" and type(who) == "string" and who ~= "" and who or nil
	local key, now = kind .. "|" .. (player or ""), ns.Now()
	if said[key] and now - said[key] < SAID_EVERY then return end
	said[key] = now
	local what = NOTICE[kind] or kind:lower():gsub("_", " ")
	if player then what = what .. " (" .. player .. ")" end
	ns.Print(L["The group finder's channel %s: %s."], Channels.NAME, what)
end
ns.RegisterEvent("CHAT_MSG_CHANNEL_NOTICE", Channels.OnNotice)
ns.RegisterEvent("CHAT_MSG_CHANNEL_NOTICE_USER", Channels.OnNotice)

function Channels.Leave()
	if Channels.ChannelId() and LeaveChannelByName then pcall(LeaveChannelByName, Channels.NAME) end
end

---------------------------------------------------------------------------
-- Sending
---------------------------------------------------------------------------

-- The target argument for a chat type, or nil plus why it cannot be used.
local function targetFor(chatType)
	if chatType == "CHANNEL" then
		local id = Channels.ChannelId()
		if not id then
			if channelCount() >= channelLimit() then return nil, L["all 10 chat channels are full"] end
			return nil, L["channel not joined"]
		end
		return id
	end
	return false
end

local function trySend(chatType, text)
	local target, why = targetFor(chatType)
	if target == nil then
		Channels.SetStatus(chatType, "skip", why)
		return false
	end
	local ok, code = Throttle.SendNow(Protocol.PREFIX, text, chatType, target or nil)
	if ok then Channels.SetStatus(chatType, "sent") else Channels.SetStatus(chatType, "fail", Throttle.ResultName(code)) end
	ns.Debug("-> %s on %s: %s", text:sub(1, 1), chatType, ok and "ok" or Throttle.ResultName(code))
	return ok
end

-- The channel searches go out on, unless the client refused it.
function Channels.Best()
	local s = Channels.status.CHANNEL
	if s and s.state == "fail" then return nil end
	return "CHANNEL"
end

-- A search, on the finder's channel. Returns the chat
-- types it went out on (empty when it could not).
function Channels.SendPublic(text)
	Channels.RegisterPrefix()
	return trySend("CHANNEL", text) and { "CHANNEL" } or {}
end

-- An update of your own search (a quest left it, or it ended): on the
-- channel, and by whisper to each player found. `whispered`: the text for
-- the players found (our position goes only to them), else `text`.
function Channels.SendQuiet(text, whispered)
	Channels.RegisterPrefix()
	local sent = trySend("CHANNEL", text)
	local names = ns.Matcher.Names()
	for i = 1, math.min(#names, MAX_WHISPERS) do
		Channels.Whisper(whispered or text, names[i])
		sent = true
	end
	return sent
end

-- Through the queue: answers, group requests, updates.
function Channels.Whisper(text, name)
	Channels.RegisterPrefix()
	ns.Debug("-> %s whispered to %s", text:sub(1, 1), name)
	if ns.ChatFilter then ns.ChatFilter.NoteWhisper(name) end
	return Throttle.Send(Protocol.PREFIX, text, "WHISPER", name)
end

---------------------------------------------------------------------------
-- Channel test
---------------------------------------------------------------------------

-- Only when the player asks: the Test button or /polestar finder test.
local probing = false
function Channels.Test()
	if probing then return end
	if not ns.Get("enabled") then ns.Print(L["The group finder is off. Turn it on in its panel or in Polestar's settings."]) return end
	Channels.RegisterPrefix()
	probing = true
	local text = Protocol.Probe(string.format("%x", math.random(0, 0xfffff)))
	ns.Print(L["Testing the channels, results in %d s..."], PROBE_WAIT)
	for _, ct in ipairs(Channels.ORDER) do
		local s = Channels.status[ct]
		if s and s.state == "ok" then s.state = "sent" end -- prove it again
		trySend(ct, text)
	end
	ns.After(PROBE_WAIT, function()
		probing = false
		Channels.Report(true)
	end)
end

-- `verbose`: one chat line per channel and the one in use; otherwise only in
-- debug mode. The panel shows the colours either way.
function Channels.Report(verbose)
	local say = verbose and ns.Print or ns.Debug
	local any = false
	for _, ct in ipairs(Channels.ORDER) do
		local s = Channels.status[ct]
		if s then
			if s.state == "ok" then any = true end
			if s.state == "ok" then say(L["%s: works (message came back)."], ct)
			elseif s.state == "sent" then say(L["%s: accepted, no echo (unsure)."], ct)
			elseif s.state == "fail" then say(L["%s: refused (%s)."], ct, tostring(s.code))
			else say(L["%s: not available (%s)."], ct, tostring(s.code)) end
		end
	end
	local best = Channels.Best()
	if best then say(L["Search channel in use: %s."], best) elseif not any then say(L["No channel answered. Only whisper replies will work."]) end
	ns.Fire("CHANNELS")
end

ns.On("ENABLED", function(on)
	if on then
		Channels.RegisterPrefix()
		ns.After(JOIN_DELAY, function()
			if ns.Get("enabled") then Channels.Join() end
		end)
	else
		Channels.Leave()
		wipe(Channels.status)
		ns.Fire("CHANNELS")
	end
end)
