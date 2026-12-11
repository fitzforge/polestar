-- Polestar Group Finder: keeping the game's notices about our own traffic
-- out of the chat.
--
-- Two kinds of lines are side effects of the finder, not news for the player:
--   * "No player named X is currently playing." after an addon whisper to a
--     player who logged off since (answers, updates, group requests). Hidden
--     only for a name we whispered in the last WHISPER_TTL seconds, so a
--     whisper the player typed still reports normally.
--   * The routine notices of the hidden PSGroupFinder channel: we joined it,
--     left it, or it changed (Channels.ROUTINE). Nothing else about it is
--     hidden here; as the game may not show a hidden channel's notices at
--     all, the finder says the others itself (a wrong password, a ban or a
--     kick, a new owner, a password set: Channels.OnNotice).
-- With /polestar finder debug on, nothing is hidden.

local ns = select(2, ...).GroupFinder.Private

local ChatFilter = {}
ns.ChatFilter = ChatFilter

local WHISPER_TTL = 10
local whispered = {} -- NameKey -> time of our last addon whisper
local notFound       -- Lua pattern built from the client's ERR_CHAT_PLAYER_NOT_FOUND_S

function ChatFilter.NoteWhisper(name)
	if type(name) == "string" then whispered[ns.NameKey(name)] = ns.Now() end
end

-- "No player named '%s' is currently playing." -> a pattern capturing the name.
local function pattern(fmt)
	if type(fmt) ~= "string" or not fmt:find("%s", 1, true) then return nil end
	local escaped = fmt:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
	return "^" .. escaped:gsub("%%%%s", "(.+)", 1) .. "$"
end

-- True when `text` reports an offline player we just whispered.
function ChatFilter.IsOurNotFound(text)
	notFound = notFound or pattern(ERR_CHAT_PLAYER_NOT_FOUND_S)
	if not (notFound and type(text) == "string") then return false end
	local name = text:match(notFound)
	if not name then return false end
	local t = whispered[ns.NameKey(name)]
	return t ~= nil and ns.Now() - t <= WHISPER_TTL
end

local function quiet() return not ns.Get("debug") end

local function onSystem(_, _, text)
	return quiet() and ChatFilter.IsOurNotFound(text)
end

-- The channel's own notices that are only our traffic; every other kind is
-- left alone (and said by Channels.OnNotice).
local function onChannelNotice(_, event, kind, ...)
	if not quiet() then return false end
	if event ~= "CHAT_MSG_CHANNEL_NOTICE" or not ns.Channels.ROUTINE[kind] then return false end
	return ns.Channels.Names(...)
end

-- The Mainline client's ChatFrameUtil, else the older global (as Quests/PartyChat.lua).
local add = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or ChatFrame_AddMessageEventFilter
if add then
	add("CHAT_MSG_SYSTEM", onSystem)
	add("CHAT_MSG_CHANNEL_NOTICE", onChannelNotice)
	add("CHAT_MSG_CHANNEL_NOTICE_USER", onChannelNotice)
end

-- Tests.
ChatFilter.OnSystem, ChatFilter.OnChannelNotice = onSystem, onChannelNotice
