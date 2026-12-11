-- Polestar Group Finder: the messages players exchange, encoded and
-- decoded. No sending here (Channels.lua, Comm.lua).
--
-- Addon prefix "PSGF". Fields are split by "|", a message is at most 255
-- bytes. The player messages share one header:
--   <kind>|<sid>|<map>|<x>|<y>|<level>|<class>|<group size>|<flags>|<lang>|<list>
-- and differ by kind and list:
--   S  a search, broadcast from a click or a key press, sent again with the
--      quests left whenever an objective is done. <list>: <quest>:<kind><counts>,...
--   R  the answer to S, whispered to the searcher, naming only the quests
--      both have. <list>: <quest><counts>,...
--   Q  "who has quest <quest>?", broadcast from a click on a quest's button,
--      any zone. <list>: <quest>
--   A  the answer to Q, whispered to the asker by whoever has the quest in
--      the log. <list>: <quest>:<percent><counts> (0-100, 100: done or ready
--      to hand in)
-- <counts> is the sender's progress on the quest's objectives, numbers only:
-- "@4/12;0/1" (have/need per objective, in the log's order, at most four),
-- empty when unknown. The reader names them from its own log (same quest,
-- same objectives).
-- and four short ones:
--   X|<sid>                               the search is over: the players who listed us drop us
--   G|<sid>|<quest>,...                   auto-group: "you should invite me" (Group.lua)
--   P|<sid>|<q|a>|<map>|<x>|<y>|<flags>   auto-group private position handshake, whispered to a
--                                         matched player only (q: query, a: answer). Carries
--                                         position while autoGroup is on (even with shareCoords
--                                         off), empty coords while on a taxi or unknown. 0.4.5.x
--                                         clients ignore P and stay manual-only.
--   T|<sid>|<nonce>                       a channel probe: nobody answers, we listen for our echo
--
-- <sid> is a random id for this session: a message carrying ours is our own
-- echo. <x>, <y> are 0-1000, and empty on the public channel: on S/R they go
-- only in a whisper to a listed player with shareCoords on (off by default);
-- on P they go in a whisper to a matched auto-group player only. <level> is
-- read as 1-60, <group size> as 0-5.
-- <flags>: "g" auto-group on, "t" on a taxi (omitted when not on a taxi, so
-- S/R stay compatible with 0.4.5.x), "A" / "H" the faction. <lang>: the
-- client's language as one letter (Lang.lua). Quest kinds: g group, n named,
-- k kill, l loot (Quests.lua).

local ns = select(2, ...).GroupFinder.Private

local Protocol = {}
ns.Protocol = Protocol

Protocol.PREFIX = "PSGF"
Protocol.MAX = 255
Protocol.sid = string.format("%06x", math.random(0, 0xffffff))

local sid = Protocol.sid

-- Our position, only in a message whispered to a player who says they are on a quest of our search
-- (`with`), and only with shareCoords on: never on the public channel.
local function coords(v, with)
	if not (with and v and ns.Get("shareCoords")) then return "" end
	return tostring(math.floor(v * 1000 + 0.5))
end

-- "g" when auto-group is on, "t" while on a taxi, then "A" or "H" for the faction.
function Protocol.Flags()
	local f = ns.Get("autoGroup") and "g" or ""
	if ns.OnTaxi and ns.OnTaxi() then f = f .. "t" end
	local faction = UnitFactionGroup and select(1, UnitFactionGroup("player"))
	if faction == "Alliance" then f = f .. "A" elseif faction == "Horde" then f = f .. "H" end
	return f
end

-- The shared header of S and R, ending with "|". `withCoords`: the message
-- is whispered to a player we listed (coords).
local function header(kind, withCoords)
	local map, x, y = ns.Quests.Position()
	local level = UnitLevel and UnitLevel("player") or 0
	local class = UnitClass and select(2, UnitClass("player")) or ""
	local size = (GetNumGroupMembers and GetNumGroupMembers()) or 0
	return table.concat({ kind, sid, tostring(map or 0), coords(x, withCoords), coords(y, withCoords), tostring(level or 0),
		class or "", tostring(size), Protocol.Flags(), ns.Lang.Encode() }, "|") .. "|"
end

-- `head` followed by as many of `entries` as fit; returns the text and how
-- many entries went in.
local function fit(head, entries)
	local parts, len = {}, #head
	for _, entry in ipairs(entries) do
		local add = #entry + (#parts > 0 and 1 or 0)
		if len + add > Protocol.MAX then break end
		parts[#parts + 1] = entry
		len = len + add
	end
	return head .. table.concat(parts, ","), #parts
end

local function ids(list)
	local out = {}
	for i, id in ipairs(list) do out[i] = tostring(id) end
	return out
end

local MAX_COUNTS = 4

-- "@4/12;0/1": our progress on quest `id`'s objectives; "" when unknown.
function Protocol.Counts(id)
	local q = ns.Quests.Log()[id]
	local parts = {}
	for i, o in ipairs(q and q.objectives or {}) do
		if i > MAX_COUNTS then break end
		local have, need = tonumber(o.have), tonumber(o.need)
		if not (have and need and need > 0) then have, need = o.done and 1 or 0, 1 end
		parts[#parts + 1] = math.min(have, need) .. "/" .. need
	end
	return #parts > 0 and ("@" .. table.concat(parts, ";")) or ""
end

-- `quests`: { { id, kind } }. `withCoords`: only for the whispered copy of an
-- update to the players found (Channels.SendQuiet).
function Protocol.Search(quests, withCoords)
	local entries = {}
	for i, q in ipairs(quests) do entries[i] = q.id .. ":" .. q.kind .. Protocol.Counts(q.id) end
	return fit(header("S", withCoords), entries)
end

function Protocol.Reply(questIDs, withCoords)
	local entries = {}
	for i, id in ipairs(questIDs) do entries[i] = id .. Protocol.Counts(id) end
	return (fit(header("R", withCoords), entries))
end

function Protocol.GroupRequest(questIDs)
	return (fit("G|" .. sid .. "|", ids(questIDs)))
end

-- Private auto-group position handshake, whispered to a matched player only
-- (never on the channel): carries our position while autoGroup is on and we
-- are not on a taxi, even with shareCoords off.
function Protocol.Position(step)
	local map, x, y = ns.Quests.Position()
	local send = ns.Get("autoGroup") and not (ns.OnTaxi and ns.OnTaxi())
	local xs = (send and x) and tostring(math.floor(x * 1000 + 0.5)) or ""
	local ys = (send and y) and tostring(math.floor(y * 1000 + 0.5)) or ""
	return table.concat({ "P", sid, step == "a" and "a" or "q", tostring(map or 0), xs, ys, Protocol.Flags() }, "|")
end

function Protocol.Stop()
	return "X|" .. sid
end

function Protocol.Probe(nonce)
	return "T|" .. sid .. "|" .. nonce
end

-- { { have, need }, ... } from "4/12;0/1", nil for none. A need over 255 (no
-- quest asks that many) drops the whole list; have is held to need.
local MAX_NEED = 255
function Protocol.DecodeCounts(text)
	if type(text) ~= "string" or text == "" then return nil end
	local out = {}
	for h, n in text:gmatch("(%d+)/(%d+)") do
		if #out >= MAX_COUNTS then break end
		h, n = tonumber(h), tonumber(n)
		if n > MAX_NEED then return nil end
		out[#out + 1] = { math.min(h, n), n }
	end
	return #out > 0 and out or nil
end

-- A table for a well-formed message, nil for anything else.
function Protocol.Decode(text)
	if type(text) ~= "string" or #text > Protocol.MAX then return nil end
	local kind, msid, map, x, y, lvl, class, size, fl, lang, list =
		text:match("^([SR])|(%x+)|(%d+)|(%d*)|(%d*)|(%d+)|(%u*)|(%d+)|([gtAH]*)|([a-z]?)|(.*)$")
	if not kind then
		local tsid, nonce = text:match("^T|(%x+)|(%w+)$")
		if tsid then return { kind = "T", sid = tsid, nonce = nonce } end
		local xsid = text:match("^X|(%x+)$")
		if xsid then return { kind = "X", sid = xsid } end
		local gsid, gids = text:match("^G|(%x+)|([%d,]*)$")
		if gsid then
			local m = { kind = "G", sid = gsid, quests = {} }
			for id in gids:gmatch("%d+") do m.quests[#m.quests + 1] = { id = tonumber(id) } end
			return m
		end
		local psid, pstep, pmap, px, py, pfl = text:match("^P|(%x+)|([qa])|(%d+)|(%d*)|(%d*)|([gtAH]*)$")
		if psid then
			local m = { kind = "P", sid = psid, step = pstep, map = tonumber(pmap), flags = pfl }
			if m.map == 0 then m.map = nil end
			if px ~= "" and py ~= "" then m.x, m.y = math.min(1000, tonumber(px)) / 1000, math.min(1000, tonumber(py)) / 1000 end
			return m
		end
		return nil
	end
	-- The list holds quest ids, kinds and counts, nothing else: any other character drops the whole message.
	if list:find("[^%d:gnkl@/;,]") then return nil end
	local m = { kind = kind, sid = msid, map = tonumber(map), level = math.max(1, math.min(60, tonumber(lvl))), class = class,
		size = math.min(5, tonumber(size)), flags = fl, langs = ns.Lang.Decode(lang), quests = {} }
	if m.map == 0 then m.map = nil end
	if x ~= "" and y ~= "" then m.x, m.y = math.min(1000, tonumber(x)) / 1000, math.min(1000, tonumber(y)) / 1000 end
	for entry in list:gmatch("[^,]+") do
		local id, k, counts = entry:match("^(%d+):?([gnkl]?)@?([%d/;]*)$")
		id = tonumber(id)
		if id then
			m.quests[#m.quests + 1] = { id = id, kind = k ~= "" and k or nil, counts = Protocol.DecodeCounts(counts) }
		end
	end
	return m
end
