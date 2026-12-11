-- Polestar Group Finder: grouping without a click (option `autoGroup`, off
-- by default).
--
-- What the game lets an addon do here, and what this relies on:
--   * InviteUnit (C_PartyInfo.InviteUnit) may be called from an event
--     handler: no hardware event is needed (the Forever auto-inviter addons
--     do it). Only the group leader (or a solo player) may invite, a party
--     holds 5, and both players must be of the same faction.
--   * AcceptGroup on PARTY_INVITE_REQUEST (then StaticPopup_Hide("PARTY_INVITE"),
--     once grouped) accepts an invitation with no click. Documented for Classic; on Forever
--     this is the one call to confirm in game. If the client refuses, the
--     popup stays and a chat line says so: the player clicks Accept.
--   * SAY / YELL need a hardware event, so nothing here relies on them.
--
-- Proximity and safety:
--   - Auto-group requires the same zone (whatever `sameZoneOnly` says) and a
--     measured distance within AUTO_GROUP_YARDS (200 yd) from a fresh private
--     position handshake (`P`, whispered to that matched player only, never on
--     the public channel). Unknown, stale, or old-protocol peers stay manual.
--   - Distance is re-checked at invite and at PARTY_INVITE_REQUEST, asking
--     again with `P` when the cached position is older than POS_TTL.
--   - Never invites, asks or accepts while either player is on a taxi, or while
--     you are dead, a ghost, in an instance, or in combat; defers and retries.
--
-- Who invites? Both players know both session ids (sid, in every message).
--   - The one already grouped (and leader, with room) invites the solo one.
--   - Two solo players: the lower sid invites; the other, when it is the one
--     that found the match, whispers "G" so the lower sid's addon invites.
--   - Two groups: nobody (merging groups is not automatic).
-- Everything here needs a search of our own running (a click): an invitation
-- is accepted only from a player we expect (one who searched for a quest of
-- that search with auto-group on and we answered, or we asked with G), a G
-- is followed only from a player that search lists, for one of its quests,
-- under the session id they listed with. The search ending forgets them all.
-- No invitation is ever sent to, or accepted from, a stranger.

local ns = select(2, ...).GroupFinder.Private
local L = ns.L

local Group = {}
ns.Group = Group

local MAX_PARTY = 5
local AUTO_GROUP_YARDS = 200 -- max measured distance (yd) for auto-group, same zone only
local POS_TTL = 10           -- seconds a whispered handshake position stays fresh
local PROBE_GAP = 5          -- seconds between position probes to the same player
local POS_REPLY_GAP = 3      -- seconds between position replies to the same player
local DEFER_RETRY = 5        -- seconds before retrying a peer deferred by taxi/combat/dead
local PENDING_TTL = 8        -- seconds a pending accept or G waits for a fresh position
local EXPECT_TTL = 180       -- seconds an expected invitation stays valid
local RETRY_GAP = 90         -- seconds before we invite / ask the same player again

local S = {
	expect = {},         -- key -> expiry time
	tried = {},          -- key -> time of our last invite / ask
	pending = {},        -- key -> name: invited / asked, not yet grouped
	probed = {},         -- key -> time of our last P|q whisper
	posReplied = {},     -- key -> time of our last P|a reply
	pendingAccept = {},  -- key -> { name, at } waiting for fresh P|a on PARTY_INVITE_REQUEST
	pendingRequest = {}, -- key -> { name, at } waiting for fresh P|a on G
	deferred = {},       -- key -> name: deferred due to taxi / combat / dead
	retryTimer = false,
}

local key = ns.NameKey

local function partySize()
	local n = (GetNumGroupMembers and GetNumGroupMembers()) or 0
	if n == 0 and ns.InGroup() then n = 1 end
	return n
end

local function canInvite()
	-- Alone: anyone can be invited.
	if partySize() == 0 then return true end
	if C_PartyInfo and C_PartyInfo.CanInvite then
		local ok, r = pcall(C_PartyInfo.CanInvite)
		if ok then return r and true or false end
	end
	return UnitIsGroupLeader and UnitIsGroupLeader("player") and true or false
end

local function selfBusy()
	if IsInInstance and IsInInstance() then return true end
	if ns.OnTaxi and ns.OnTaxi() then return true end
	if ns.IsDeadOrGhost and ns.IsDeadOrGhost() then return true end
	if ns.InCombat and ns.InCombat() then return true end
	return false
end

local function hasFreshPos(e)
	if not (e and e.posAt and e.map and e.x ~= nil and e.y ~= nil) then return false end
	return ns.Now() - e.posAt <= POS_TTL
end

local function measureYards(e)
	if not (e and e.map and e.x ~= nil and e.y ~= nil) then return nil end
	local map, x, y = ns.Quests.Position()
	if not (map and x ~= nil and y ~= nil) then return nil end
	if map ~= e.map then return nil end
	return ns.Quests.Yards(map, x, y, e.map, e.x, e.y)
end

Group.MAX_PARTY = MAX_PARTY
Group.AUTO_GROUP_YARDS = AUTO_GROUP_YARDS
Group.POS_TTL = POS_TTL
Group.PartySize = function() return partySize() end
Group.CanInvite = function() return canInvite() end
-- Can you bring one more player in? Solo, or leader of a group with room.
function Group.CanAdd()
	return partySize() < MAX_PARTY and canInvite()
end

-- Within reach for auto-group: same zone (whatever Same zone only says), a
-- fresh private handshake position, and measured within AUTO_GROUP_YARDS.
function Group.WithinReach(e)
	if not (e and ns.Matcher.SameZone(e)) then return false end
	if not hasFreshPos(e) then return false end
	local yards = measureYards(e)
	return yards ~= nil and yards <= AUTO_GROUP_YARDS
end

function Group.Expect(name)
	S.expect[key(name)] = ns.Now() + EXPECT_TTL
end

local function expected(name)
	local t = S.expect[key(name)]
	return t ~= nil and t > ns.Now()
end

local function state(e, s)
	e.state = s
	ns.Fire("PEERS")
end

local function probePosition(e, force)
	if not (e and e.autoGroup and ns.Matcher.SameZone(e)) then return false end
	if selfBusy() then return false end
	local k, now = key(e.name), ns.Now()
	local gap = force and 1 or PROBE_GAP
	if S.probed[k] and now - S.probed[k] < gap then return false end
	S.probed[k] = now
	ns.Channels.Whisper(ns.Protocol.Position("q"), e.name)
	return true
end

local retryDeferred
local function scheduleRetry()
	if S.retryTimer then return end
	S.retryTimer = true
	ns.After(DEFER_RETRY, function()
		S.retryTimer = false
		retryDeferred()
	end)
end

local function deferPeer(name)
	S.deferred[key(name)] = name
	scheduleRetry()
end

local function invite(e)
	local k = key(e.name)
	S.tried[k] = ns.Now()
	S.pending[k] = e.name
	ns.InviteUnit(e.name)
	if ns.Leave then ns.Leave.NoteInvite(e.name, e.quests) end
	state(e, "invited")
	ns.Debug(L["Invited %s (same quest)."], ns.ShortName(e.name))
end

local function ask(e)
	local k = key(e.name)
	S.tried[k] = ns.Now()
	S.pending[k] = e.name
	Group.Expect(e.name)
	local ids = {}
	for _, id in ipairs(e.quests) do ids[#ids + 1] = id end
	ns.Channels.Whisper(ns.Protocol.GroupRequest(ids), e.name)
	state(e, "asked")
	ns.Debug(L["Asked %s to invite me (same quest)."], ns.ShortName(e.name))
end

-- Who acts for the pair (me, e): "me" invites, "peer" is asked to, nil: nobody.
function Group.Decide(e)
	local mine, theirs = partySize(), e.size or 0
	if mine + math.max(theirs, 1) > MAX_PARTY then return nil end
	if mine > 0 and theirs > 0 then return nil end
	if mine > 0 then return canInvite() and "me" or nil end
	if theirs > 0 then return "peer" end
	return (ns.Protocol.sid < (e.sid or "")) and "me" or "peer"
end

-- A player was found while we search: verify proximity via private handshake,
-- then invite them or have them invite us.
function Group.Consider(e)
	if not (ns.Session.Active() and ns.Get("autoGroup") and e and e.autoGroup) then return end
	if not ns.Matcher.SameZone(e) then return end
	if IsInInstance and IsInInstance() then return end
	if ns.Matcher.InGroup(e.name) then return end
	local k = key(e.name)
	if S.tried[k] and ns.Now() - S.tried[k] < RETRY_GAP then return end
	local who = Group.Decide(e)
	if not who then return end
	if selfBusy() or e.onTaxi then
		deferPeer(e.name)
		return
	end
	if not hasFreshPos(e) then
		probePosition(e)
		return
	end
	if not Group.WithinReach(e) then return end
	if who == "me" then invite(e) elseif who == "peer" then ask(e) end
end

local function fulfillRequest(e)
	if not (ns.Get("autoGroup") and ns.Get("enabled") and ns.Session.Active()) then return end
	if not (e and e.autoGroup and ns.Matcher.SameZone(e)) then return end
	if ns.Matcher.InGroup(e.name) then return end
	local k = key(e.name)
	if S.tried[k] and ns.Now() - S.tried[k] < RETRY_GAP then return end
	if partySize() + 1 > MAX_PARTY or not canInvite() then return end
	if selfBusy() or e.onTaxi then
		deferPeer(e.name)
		return
	end
	if not hasFreshPos(e) then
		S.pendingRequest[k] = { name = e.name, at = ns.Now() }
		probePosition(e, true)
		return
	end
	if not Group.WithinReach(e) then return end
	invite(e)
end

-- "G": a player we found asks us to invite them. Only while our own search
-- runs, and only for a quest of it: a G from anyone else, or naming none of
-- our search's quests, is dropped.
function Group.OnRequest(sender, m)
	if not (ns.Get("autoGroup") and ns.Get("enabled") and ns.Session.Active()) then return end
	if (IsInInstance and IsInInstance()) or (ns.OnTaxi and ns.OnTaxi()) then return end
	local shared = false
	for _, q in ipairs(m.quests or {}) do
		if ns.Session.Has(q.id) then shared = true break end
	end
	if not shared then return end
	local e = ns.Matcher.Get(sender)
	-- The same player as the one listed: the G's session id is theirs.
	if not (e and e.autoGroup and e.sid == m.sid) then return end
	fulfillRequest(e)
end

local function acceptInvite(inviter)
	local accept = AcceptGroup or (C_PartyInfo and C_PartyInfo.ConfirmInviteUnit)
	if accept then pcall(accept) end
	-- The popup is closed only once we are in the group, so that a client
	-- that refused AcceptGroup leaves it up for the player to click.
	ns.After(1.5, function()
		if partySize() > 0 then
			if StaticPopup_Hide then pcall(StaticPopup_Hide, "PARTY_INVITE") end
		elseif StaticPopup_Visible and StaticPopup_Visible("PARTY_INVITE") then
			ns.Print(L["The game asks you to accept %s's invitation by hand."], ns.ShortName(inviter))
		end
	end)
end

local function tryAccept(e, isPending)
	if not (ns.Get("enabled") and ns.Get("autoGroup") and ns.Session.Active()) then return end
	if not (e and e.autoGroup and expected(e.name) and ns.Matcher.SameZone(e)) then return end
	if selfBusy() or e.onTaxi then return end
	if partySize() > 0 then return end -- already grouped: leave that choice to the player
	-- With the gamepad interface its focus owns the invitation popup: the player answers it.
	if ns.P.GamepadUI() then return end
	if isPending and StaticPopup_Visible and not StaticPopup_Visible("PARTY_INVITE") then return end
	if not hasFreshPos(e) then
		if not isPending then
			S.pendingAccept[key(e.name)] = { name = e.name, at = ns.Now() }
			probePosition(e, true)
		end
		return
	end
	if not Group.WithinReach(e) then return end
	acceptInvite(e.name)
end

local function onInviteRequest(_, inviter)
	inviter = ns.Readable(inviter)
	if type(inviter) ~= "string" then return end
	if not (ns.Get("enabled") and ns.Get("autoGroup") and ns.Session.Active() and expected(inviter)) then return end
	local e = ns.Matcher.Find(inviter)
	if not e then return end
	tryAccept(e, false)
end
ns.RegisterEvent("PARTY_INVITE_REQUEST", onInviteRequest)

local function sharesSearch(e)
	for _, id in ipairs(e.quests or {}) do
		if ns.Session.Has(id) then return true end
	end
	return false
end

-- Private auto-group position handshake ("P", whisper only).
function Group.OnPosition(sender, m)
	if not (ns.Get("enabled") and ns.Get("autoGroup") and ns.Session.Active()) then return end
	if (IsInInstance and IsInInstance()) or (ns.OnTaxi and ns.OnTaxi()) then return end
	local e = ns.Matcher.Get(sender)
	if not (e and e.sid == m.sid and sharesSearch(e)) then return end
	ns.Matcher.SetPosition(sender, m)
	local k, now = key(sender), ns.Now()
	if m.step == "q" and e.autoGroup and not e.onTaxi and ns.Matcher.SameZone(e) then
		if not S.posReplied[k] or now - S.posReplied[k] >= POS_REPLY_GAP then
			S.posReplied[k] = now
			ns.Channels.Whisper(ns.Protocol.Position("a"), sender)
		end
	end
	local pa = S.pendingAccept[k]
	if pa then
		S.pendingAccept[k] = nil
		if now - pa.at <= PENDING_TTL then
			tryAccept(e, true)
			return
		end
	end
	local pr = S.pendingRequest[k]
	if pr then
		S.pendingRequest[k] = nil
		if now - pr.at <= PENDING_TTL then
			fulfillRequest(e)
			return
		end
	end
	if not hasFreshPos(e) then return end
	Group.Consider(e)
end

retryDeferred = function()
	if not (ns.Get("enabled") and ns.Get("autoGroup") and ns.Session.Active()) then
		wipe(S.deferred)
		return
	end
	if next(S.deferred) == nil then return end
	if selfBusy() then
		scheduleRetry()
		return
	end
	local todo = {}
	for k, name in pairs(S.deferred) do
		todo[k] = name
		S.deferred[k] = nil
	end
	local anyMore = false
	for _, name in pairs(todo) do
		local e = ns.Matcher.Get(name)
		if e and e.autoGroup and ns.Matcher.SameZone(e) and not ns.Matcher.InGroup(e.name) then
			local k = key(e.name)
			if not (S.tried[k] and ns.Now() - S.tried[k] < RETRY_GAP) then
				if e.onTaxi then
					probePosition(e)
					S.deferred[k] = e.name
					anyMore = true
				else
					Group.Consider(e)
				end
			end
		end
	end
	if anyMore or next(S.deferred) ~= nil then scheduleRetry() end
end

for _, ev in ipairs({ "PLAYER_REGEN_ENABLED", "PLAYER_CONTROL_GAINED", "PLAYER_ALIVE", "PLAYER_UNGHOST" }) do
	ns.RegisterEvent(ev, retryDeferred)
end

ns.RegisterEvent("GROUP_ROSTER_UPDATE", function()
	if partySize() > 0 then wipe(S.pendingAccept) end
	for k, name in pairs(S.pending) do
		if ns.Matcher.InGroup(name) then
			S.pending[k] = nil
			ns.Debug(L["Grouped with %s."], ns.ShortName(name))
		end
	end
	-- A full party ends the search.
	if ns.Session.Active() and partySize() >= MAX_PARTY then
		ns.Debug(L["Group full: search stopped."])
		ns.Comm.Stop()
		ns.Session.Stop("full")
	end
end)

-- The search over: nobody is expected any more, and nothing pending.
ns.On("SESSION", function()
	if not ns.Session.Active() then
		wipe(S.pending)
		wipe(S.expect)
		wipe(S.pendingAccept)
		wipe(S.pendingRequest)
		wipe(S.deferred)
	end
end)
ns.On("ENABLED", function(on)
	if not on then
		wipe(S.expect)
		wipe(S.tried)
		wipe(S.pending)
		wipe(S.probed)
		wipe(S.posReplied)
		wipe(S.pendingAccept)
		wipe(S.pendingRequest)
		wipe(S.deferred)
	end
end)
ns.On("SETTING", function(k, v)
	if k == "autoGroup" and not v then
		wipe(S.pendingAccept)
		wipe(S.pendingRequest)
		wipe(S.deferred)
	end
end)
