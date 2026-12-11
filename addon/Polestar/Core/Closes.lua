-- Quests that taking another one closes for good: a breadcrumb once the quest
-- it leads to is taken, the rest of an exclusive group once one is taken.
-- Contract: docs/ARCHITECTURE.md, "Engine" (Missable quests).
--
-- Setting behavior.warnClosing (off by default): when a quest giver offers
-- such a quest, a chat line names what it closes, with each one's giver, how
-- far away it is and its XP, and says what to do (decline to keep it, or
-- click Accept to skip it); Automation leaves the accept to the player.
-- Nothing is said, and the accept is not held, for a closed quest with
-- nothing to miss (Closes.Missed): one turned in at the NPC offering the
-- quest (a breadcrumb to where the player stands), or one worth no XP. The
-- guide's accept carries what that needs, from the compiler: the quest's
-- `endNpcs` and `xp`, beside its giver's name and point.
--
-- Sources: `closedBy` on the accepts of every shown guide (breadcrumbs and
-- exclusive groups, from the compiler), and the quest database's `excl` when
-- it is loaded, for quests no guide takes. Left out: quests the character has
-- done, has in the log or can never take (the guide's faction, race and
-- class, the accept's `only`, the database's faction, race and class), quests
-- something else already closed, and other
-- versions of the offered quest (the same title).
--
-- The guide index is built a few guides per frame (BUDGET ms), never in
-- combat and never in Closes.For: started a few seconds after login with
-- the setting on (or when it is turned on), and again when guides register
-- or packs change, while the last index keeps answering until the new one
-- is done. Each guide is read once a session (its entries kept per guide
-- table), so a rebuild reads only the guides that came in since. Built in
-- one go on the first quest offered, it read every installed guide in that
-- frame. Until the first index is built Closes.For is nil, and with the
-- setting on the offered quest's accept is left to the player
-- (Closes.HoldsOffer): what it closes is not known yet.
--
--   Closes.Rebuild()  starts a build (sliced; a running one builds again after)
--   Closes.Ready() -> whether the index is built and no build is running
--   Closes.BuildNow() builds it at once, for tests

local ADDON, ns = ...

local L = ns.L

local Closes = {}
ns.Closes = Closes

local NONE = {}
local BUDGET = 4 -- ms of index building per frame
local START = 6 -- s after login before the first build (after Unlocks' at 4 s)

-- Closing quest id -> { { goal, only, guide }, ... }: the guide accepts it
-- closes, with the guide each comes from (its faction, race and class decide
-- whether the character can ever take it) and its step's `only`. A guide
-- with deferred steps (a side shelf) is read from its source for the index
-- (Guides.ReadSteps: nothing prepared, nothing kept), and not at all when
-- its source names no `closedBy`: its entries keep copies of the goal fields
-- read here, and only a guide this character can take is read.
local index
local building -- coroutine while building
local again = false -- guides changed during the build: build once more after it
local waiting = false -- a step came up in combat: go on when it ends
-- guide table -> its entries { e, ... }, for the guides the last build listed.
local entriesOf = {}

local KEPT = { "quest", "title", "only", "closedBy", "preTitles" }
-- The goals the index wants, as the compiler writes them in a deferred source.
local MARKS = { "closedBy" }

-- A guide's accepts that another quest closes, as index entries.
local function read(Guides, g, player, pace)
	local out = {}
	local deferred = Guides.StepsDeferred(g)
	if deferred and not Guides.GuideMatches(g, player) then return out end
	local steps, fromSource = Guides.ReadSteps(g, MARKS, pace)
	-- Steps just read from the source: what an entry keeps of them is escaped
	-- as a guide's steps are when read in (a table they share, once).
	local seen = fromSource and {}
	for _, step in ipairs(steps or NONE) do
		for _, goal in ipairs(step.goals) do
			if goal.t == "accept" and type(goal.closedBy) == "table" then
				local kept = goal
				if deferred then
					kept = {}
					for _, k in ipairs(KEPT) do kept[k] = goal[k] end
				end
				local e = { goal = kept, only = step.only }
				if seen then Guides.Escape(e, seen) end
				e.guide = g
				out[#out + 1] = e
			end
		end
	end
	return out
end

local function build()
	local byQuest, kept = {}, {}
	local Guides = ns.Guides
	local player = ns.Compat.GetPlayerInfo()
	local pace = Guides.Pace(BUDGET)
	for _, h in ipairs(Guides.List()) do
		local g = Guides.Get(h.id)
		if g then
			local list = entriesOf[g] or read(Guides, g, player, pace)
			kept[g] = list
			for _, e in ipairs(list) do
				for _, by in ipairs(e.goal.closedBy) do
					local l = byQuest[by]
					if not l then
						l = {}
						byQuest[by] = l
					end
					l[#l + 1] = e
				end
			end
			pace()
		end
	end
	index, entriesOf = byQuest, kept
end

local function fighting() return InCombatLockdown and InCombatLockdown() end

local function step()
	if not building then return end
	if fighting() then
		waiting = true
		return
	end
	local ok, err = coroutine.resume(building)
	if not ok then
		building = nil
		if ns.NoteError then ns.NoteError(err) end
		return
	end
	if coroutine.status(building) == "dead" then
		building = nil
		if again then
			again = false
			Closes.Rebuild()
		end
		return
	end
	ns.After(0, step)
end

function Closes.Rebuild()
	if building then
		again = true
		return
	end
	building = coroutine.create(build)
	ns.After(0, step)
end

function Closes.Ready() return index ~= nil and building == nil end

function Closes.BuildNow()
	local co = coroutine.create(build)
	building, again, waiting = nil, false, false
	while coroutine.status(co) ~= "dead" do
		local ok, err = coroutine.resume(co)
		if not ok then error(err) end
	end
end

-- The first index is wanted: a build is started (never run here).
local function want()
	if not (index or building) and ns.IsLoggedIn() then Closes.Rebuild() end
end

-- Guides came in: the last index answers until the new one is built.
local function stale()
	if index or building then Closes.Rebuild() end
end
ns.On("GUIDES_REGISTERED", stale)
ns.On("PACKS_CHANGED", stale)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	if waiting then
		waiting = false
		ns.After(0, step)
	end
end)
ns.OnLogin(function()
	ns.After(START, function() if not (ns.LiteMode and ns.LiteMode()) and ns.Get("behavior.warnClosing") then want() end end)
end)
-- The setting turned on (or every setting at once: a profile switch, Reset all).
ns.On("SETTING_CHANGED", function(path)
	if (path == "behavior.warnClosing" or path == "" or path == "behavior" or path == "ui.mode") and not (ns.LiteMode and ns.LiteMode()) and ns.Get("behavior.warnClosing") then want() end
end)

local function taken(C, q)
	return C.IsOnQuest(q) or C.IsQuestCompleted(q)
end

local function anyTaken(C, ids, except)
	for _, q in ipairs(ids) do
		if q ~= except and taken(C, q) then return true end
	end
	return false
end

-- { { id, title, goal | db }, ... }: what taking quest q closes for good for
-- this character, in guide order (goal: the guide's accept of it), then the
-- database's (db = true); nil when nothing, and nil while the guide index is
-- not built yet (a build is started then). `title` is q's own title when the
-- caller has it (the quest window's).
function Closes.For(q, title)
	if type(q) ~= "number" or q <= 0 then return nil end
	if not index then
		want()
		return nil
	end
	local C, Guides = ns.Compat, ns.Guides
	local player = C.GetPlayerInfo()
	local Q = ns.QuestDB
	local db = Q and Q.IsLoaded()
	local list = index[q]
	local excl = db and Q.ClosedBy(q)
	if not (list or excl) then return nil end
	if not title and list then
		local pre = list[1].goal.preTitles
		title = pre and pre[q]
	end
	local r = db and Q.QuestRecord(q)
	title = title or (r and r[Q.F.TITLE])

	local out, seen = {}, { [q] = true }
	local function add(id, name, goal)
		if seen[id] then return end
		seen[id] = true
		if name and name == title then return end
		if taken(C, id) then return end
		out[#out + 1] = { id = id, title = name or ("#" .. id), goal = goal, db = not goal or nil }
	end

	for _, e in ipairs(list or {}) do
		local goal = e.goal
		if Guides.GuideMatches(e.guide, player) and Guides.Matches(e.only, player) and Guides.Matches(goal.only, player)
			and not anyTaken(C, goal.closedBy, q) then
			add(goal.quest, goal.title, goal)
		end
	end

	if excl then
		local ctx = Q.PlayerContext(player)
		for _, x in ipairs(excl) do
			local rx = Q.QuestRecord(x)
			if rx and Q.IsEligible(rx, ctx) then
				local closed = false
				for _, y in Q.Each(rx[Q.F.EXCL]) do
					if y ~= q and taken(C, y) then
						closed = true
						break
					end
				end
				if not closed then add(x, rx[Q.F.TITLE]) end
			end
		end
	end

	return #out > 0 and out or nil, title
end

-- Whether closed quest c leaves nothing to miss for a player at NPC npc: it
-- is turned in right there (a breadcrumb to the NPC offering the quest), or
-- it gives no XP.
local function trivial(c, npc)
	local goal = c.goal
	local ends = goal and goal.endNpcs
	if not ends and c.db then
		local Q = ns.QuestDB
		local r = Q and Q.GetQuest(c.id)
		ends = r and r.finish.npc
	end
	if npc and ends then
		for _, e in ipairs(ends) do
			if e == npc then return true end
		end
	end
	return goal ~= nil and goal.xp == 0
end

-- What taking quest q from NPC npc closes that the player would miss:
-- Closes.For's list without the quests with nothing to miss. -> list | nil, title
function Closes.Missed(q, title, npc)
	local list
	list, title = Closes.For(q, title)
	if not list then return nil, title end
	local out = {}
	for _, c in ipairs(list) do
		if not trivial(c, npc) then out[#out + 1] = c end
	end
	return #out > 0 and out or nil, title
end

-- The quest the quest window offers, its title as shown, and the NPC offering it.
local function offered()
	local C = ns.Compat
	local readable = C.Readable
	local q = readable(GetQuestID and GetQuestID())
	local title = readable(GetTitleText and GetTitleText())
	return q, type(title) == "string" and title ~= "" and title or nil, C.GetNpcID and C.GetNpcID("npc")
end

-- Whether a choice is still open: the setting is on and the game has not
-- taken the offered quest itself (that one is only acknowledged).
local function choosing()
	return ns.Get("behavior.warnClosing") and not (QuestGetAutoAccept and QuestGetAutoAccept())
end

-- Whether the setting leaves the offered quest's accept to the player: also
-- while the guide index is not built yet (what it closes is not known then).
function Closes.HoldsOffer()
	if not choosing() then return false end
	if not index then
		want()
		return true
	end
	return Closes.Missed(offered()) ~= nil
end

-- A closed quest as the chat line names it: “Daily Delivery” (from Einar
-- Stonegrip, 350 yd away, 830 XP), with what the guide's accept of it tells:
-- its giver, the walk to its giver's point (here: the player's world
-- position, on that continent) and its XP at the player's level.
local function named(c, here, level)
	local goal, parts = c.goal, {}
	if goal and goal.npcName then parts[#parts + 1] = L["from %s"]:format(goal.npcName) end
	if goal and here[1] then
		local cont, wy, wx = ns.Compat.MapToWorld(goal.map, goal.x, goal.y, goal.f)
		if cont and cont == here[1] then
			local dy, dx = wy - here[2], wx - here[3]
			parts[#parts + 1] = L["%s away"]:format(ns.FormatDistance(math.sqrt(dx * dx + dy * dy), { round = 10, compact = true }))
		end
	end
	local xp = goal and goal.xp
	if type(xp) == "number" and xp > 0 then
		xp = math.floor(xp * ns.Levels.Share(level, tonumber(goal.qlvl) or level) + 0.5)
		parts[#parts + 1] = L["%s XP"]:format(xp)
	end
	if #parts == 0 then return ns.Quoted(c.title) end
	return L["%s (%s)"]:format(ns.Quoted(c.title), table.concat(parts, ", "))
end

ns.RegisterEvent("QUEST_DETAIL", function()
	if ns.LiteMode and ns.LiteMode() then return end
	if not choosing() then return end
	local q, shown, npc = offered()
	local list, title = Closes.Missed(q, shown, npc)
	if not list then return end
	local C = ns.Compat
	local here = { C.GetPlayerWorldPosition() }
	local level = C.GetPlayerInfo().level
	local names = {}
	for i, c in ipairs(list) do names[i] = named(c, here, level) end
	local text = #list == 1 and L["Taking %s closes %s for good. Decline to keep it, or click Accept to skip it."]
		or L["Taking %s closes %s for good. Decline to keep them, or click Accept to skip them."]
	ns.Print(text:format(ns.Quoted(title) or ("#" .. q), table.concat(names, ", ")))
end)
