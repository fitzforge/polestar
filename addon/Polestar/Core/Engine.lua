-- The guide engine: which step is current, what each goal's status is, and
-- where the waypoint points. Contract: docs/ARCHITECTURE.md, "Engine".
--
-- Progress is always recomputed from live client state (quest log, completed
-- flags, bags, level, zone, bind location); SavedVariables only add the
-- chosen guide, check-offs, skipped steps and goals, the step the player is
-- looking at, quests their giver did not offer and discovered flight paths,
-- so losing them after a cold restart costs preferences, never the position
-- in the guide. Check-offs are the player's ticks (any goal) plus results the
-- Engine stores itself: NPC interactions (talk/train/vendor) during their
-- step, and transient conditions (goto, sethome, hearth, fly, getfp, buy,
-- bag-count collect) once the route moves past their step, so the guide never
-- jumps back to them.
--
-- Current step = the first applicable, not skipped, not done step (the live
-- step), unless the player looks at another one with Prev/Next/Goto: that
-- "pin" changes nothing (only Skip skips a step), is saved, follows forward
-- as pinned steps get done, and is released once it reaches the live step.
-- When a tab loads a guide (login, reload, a new tab, reset) the quest log
-- places it (place): at the first step with quest work the player has started
-- or can do now, passing what holds them before it; the player's skips and
-- ticks always stand.

local ADDON, ns = ...

local type, ipairs, tostring, pairs = type, ipairs, tostring, pairs
local L = ns.L
local Guides = ns.Guides

ns.RegisterDefaults("behavior", {
	autoAccept = true,
	autoTurnin = true,
	guideEnd = "ask", -- "ask" | "continue": at the end of a leveling guide the guide-end window asks (UI/GuideEnd.lua), or the next guide loads by itself; other guides always go on (Own.endAsks)
	autoSelectGuide = true,
	skipGrey = true, -- on since 0.4.3 for a new account and a new profile; profiles saved before keep theirs (the migration below)
	deathskips = false, -- `die` goals (deathskips) apply; never on a Hardcore character (Own.deathskips)
	warnClosing = false, -- name what an offered quest closes for good, and leave its accept to the player (Closes.lua)
	closeSkipped = true, -- close the quest window the game opens after an auto accept/turn-in when it shows only quests the guide skips (Automation.lua)
	spokenDelay = true, -- with Spoken Quests installed: wait before each automatic quest action, so it reads the window (Automation.Delay)
	routeChoice = "ask", -- "ask" | "recommended": what happens where a guide offers several next zones
	trainReminder = "2", -- "2" | "1" | "off": remind to visit the class trainer every 2 levels, every level, never
	offerClassQuests = true, -- offer a Class guide in a tab when it opens for the character (QoL/ClassQuests.lua)
	groupQuests = "ask", -- "ask" | "do" | "skip": the answer at a group quest (`when group`) the player has not answered (Own.groupAnswer)
	dungeons = "skip", -- "skip" | "ask" | "run": "Dungeons in my route", the answer for a dungeon (`when dungeon`) the character has not answered one by one (Own.dungeonAnswer)
	lostQuests = "ask", -- "ask" | "back" | "skip": a quest the route had passed that leaves the log (abandoned, failed): the window asks, or the guide goes back for it or skips it at once (Own.holdLost)
	suggestFrom = "guides", -- pack id the suggestions come from (Guides.SuggestSource); ours fill in
	whileHere = true, -- "While you're here": a quick objective of a later step close by, as one line under the step (Own.hereBuild)
	whileHereRadius = 180, -- yards from the centre of a place its target spawns (Spots.dist, never the area's edge) at which it shows (60-400); it goes past 100/60 of that, at most Own.HERE_CLEAR_MAX
	whileHereTurnins = true, -- also a quest ready to hand in whose NPC is little out of the way (Own.hereDetour)
	whileHereTurninSeconds = 20, -- seconds of extra walking a hand-in may cost (0-60); an NPC in the town the player rests in counts whatever it costs
	whileHereDungeons = false, -- also a dungeon quest (or the first open quest of its chain) the character can take now, at its giver on the way (Own.hereDungeons, Dungeons/Nearby.lua)
	whileHereFlights = true, -- also a friendly flight master little out of the way whose flight path the character has not learned (Own.hereFly)
	whileHereFlightSeconds = 60, -- seconds of extra walking a flight master may cost (0-180), as a hand-in's; one in the town the player rests in counts whatever it costs (#4965)
	whileHereGather = false, -- also a spot within the radius where a herb, ore vein or fishing pool the character gathers can spawn (Own.hereGather, Core/Gather.lua)
	whileHereOtherTabs = true, -- also an item another open tab's live step collects, from creatures in reach that drop it (Own.hereTab, #4942)
	whileHereVendors = true, -- also a merchant or repairer on the way when the route heads out with the bags nearly full or the gear worn (Own.hereVendor, #2344)
	whileHereSellSlots = 4, -- ... sell when fewer bag slots are free than this or than the next steps' loot (0-16; 0: the loot alone)
	whileHereRepairPercent = 30, -- ... repair when an equipped piece is under this share of its durability (0-90; 0: never)
	whileHereSound = true, -- a soft chime for each line that appears, at least 5 s apart (UI/WhileHere.lua)
	whileHereStepKey = true, -- the step key also targets the lines' mobs, after the step's own (QoL/Buttons.lua, Buttons.HereNames)
})

-- behavior.autoNextGuide (a toggle, on by default) became behavior.guideEnd
-- in 0.3.1: a stored value was only ever `false`, and both old values start
-- on the new default, "ask".
ns.OnInit(function()
	local b = ns.DB().settings.behavior
	if type(b) == "table" then b.autoNextGuide = nil end
end)

-- behavior.skipGrey was off by default before 0.4.3: a setting at its
-- default is never stored, so a profile saved before then that holds no
-- value had it off, and keeps it off (an account Polestar had seen, every
-- stored profile, once). A fresh install starts on the new default, as does
-- a profile made later. A profile string carries what its maker changed, so
-- one from before 0.4.3 leaves this setting at today's default.
ns.RegisterMigration("skipGreyOn", function(s)
	if ns.IsNewAccount() then return end
	if type(s.behavior) ~= "table" then s.behavior = {} end
	if s.behavior.skipGrey == nil then s.behavior.skipGrey = false end
end, { strings = false })

local outleveled = {} -- guideId -> true, GUIDE_OUTLEVELED once per session

local Engine = {}
ns.Engine = Engine
-- Levels past a guide's top (its `levels` max for the player's side) at which
-- the guide window calls it outgrown (GUIDE_OUTLEVELED): most players run a
-- little ahead of the route, so 2 past the top is still the guide's ground.
Engine.OUTGROWN = 3
-- The same for a Class guide (Fitz, 2026-11-23, #3845): its chain is no longer
-- offered (QoL/ClassQuests.lua) and its window calls it outgrown 5 levels past
-- its top, never while a spell it rewards is still unknown.
Engine.CLASS_OUTGROWN = 5

-- The player's own word: goal skips, the current goal, header arrival, the
-- saved view, state carried over pack updates. One table (Lua 5.1 caps a
-- chunk at 200 locals), which also holds the Engine's other private helpers.
local Own = {}

local DEFAULT_RADIUS = 8 -- yards
local MIN_INTERVAL = 0.1 -- seconds between event-driven evaluations
local ARRIVAL_POLL = 0.5 -- seconds between goto arrival checks

-- Step state of the loaded tab (see "Tabs" below); at rest, the active tab.
local guide -- the tab's guide table or nil
local current -- current step index (pin or computed), nil when none
local computed -- first open step by live state, nil when the guide is complete
local pin, pinDone -- Prev/Next/Goto view of another step than the live one, and its done state
local aim -- the goal the player chose for the arrow in the current step (session), or nil
local passedUpTo = 0 -- steps 1..passedUpTo had their transient goals latched
local autoChain, sawIncomplete -- may chain to `next` on completion
local lastSig -- goal status signature of the current step
-- The tab's guide was just loaded: the quest log places it (place), until the
-- first evaluation once the log is readable, PLACE_SECONDS after the load
-- (GetTime() deadline), or the player's first navigation, whichever is first.
local placing
local PLACE_SECONDS = 10

local completedFired = {} -- guideId -> true, GUIDE_COMPLETED once per session
local waypoint -- last announced waypoint (active tab only)
local player -- Compat.GetPlayerInfo() of the last evaluation
local levelSeen = 0 -- PLAYER_LEVEL_UP payload; UnitLevel can lag the event
local turnedIn = {} -- QUEST_TURNED_IN this session; the completed flag can lag
local openNpc, openKind -- NPC and kind ("talk"/"train"/"vendor") of the open NPC frame
local generation = 0 -- evaluations (and active-tab announcements) so far
local logReady = false -- QUEST_LOG_UPDATE seen this session: the quest log can be read

-- goto goals the player reached this session (goal table -> true).
local arrived = setmetatable({}, { __mode = "k" })

local function Compat() return ns.Compat end

---------------------------------------------------------------------------
-- Live state helpers
---------------------------------------------------------------------------

local function refreshPlayer()
	player = Compat().GetPlayerInfo()
	-- The client's XP is still the old level's until UnitLevel catches up.
	if levelSeen > (player.level or 0) then player.level, player.xp = levelSeen, 0 end
end

-- A step is for this character (`only`) and, with `when`, its predicates
-- hold (Own.whenHolds: as stored once the route passed the step, else live).
-- A step an update added behind the player is not (Own.passAdded).
local function stepApplies(step)
	if Own.gone(step) then return false end
	return Guides.Matches(step.only, player) and (step.when == nil or Own.whenHolds(step))
end

-- A quest is done when it is handed in (this session or flagged), or when a
-- later quest of its chain is in the log or done (Own.chainPast): the game
-- gave that one only to a character past this one, so its accept, its work
-- and its hand-in are behind the player (Betrayed taken early in Orgrimmar and
-- carried on to Ag'tor's part before the guide reached it, #2461).
local function questDone(q)
	return turnedIn[q] or Compat().IsQuestCompleted(q) or Own.chainPast(q) ~= nil
end

-- The quests that prove quest q past for this character (Own.chainPast), from
-- the loaded quest database: every quest whose prerequisites, followed back,
-- lead to q (QuestDB.FollowUps, transitively). A follow-up counts only when
-- this character can take it (faction, race, class) and it needs q itself:
-- q among its `preAll`, or its one-of `pre` naming no other quest this
-- character can take (a follow-up open after either side's lead-in proves
-- neither for a character who could take both). First, the quests the data
-- names in q's `doneBy` and theirs in turn: a quest the game never flags
-- completed though the chain after it goes on (Seeking the Kor Gem, done once
-- An Underrated Talent is taken, #2465), which no prerequisite links. Static
-- per character and database: kept per quest, rebuilt when more quest chunks
-- arrive. Without the database loaded, none.
Own.NO_LATER = {}
Own.LATER_MAX = 100 -- the most quests followed after one (the longest chain in the data has 65)
Own.laterCache = { ids = nil, lists = {} }
function Own.laterOf(q)
	local Q = ns.QuestDB
	if not (Q and Q.IsLoaded and Q.IsLoaded()) then return Own.NO_LATER end
	local cache, ids = Own.laterCache, Q.QuestIds()
	if cache.ids ~= ids then
		cache.ids, cache.lists, cache.ctx = ids, {}, Q.PlayerContext(Compat().GetPlayerInfo())
	end
	local list = cache.lists[q]
	if list then return list end
	list = {}
	cache.lists[q] = list
	local F, ctx = Q.F, cache.ctx
	local function eligible(id)
		local r = Q.QuestRecord(id)
		return r ~= nil and Q.IsEligible(r, ctx)
	end
	local function needs(s, p)
		local r = Q.QuestRecord(s)
		if not (r and Q.IsEligible(r, ctx)) then return false end
		for _, x in Q.Each(r[F.PRE_ALL]) do
			if x == p then return true end
		end
		local named = false
		for _, x in Q.Each(r[F.PRE]) do
			if x == p then
				named = true
			elseif eligible(x) then
				return false
			end
		end
		return named
	end
	local seen, queue, head = { [q] = true }, { q }, 1
	local own = F.DONE_BY and Q.QuestRecord(q)
	for _, s in Q.Each(own and own[F.DONE_BY] or nil) do
		if not seen[s] then
			seen[s] = true
			list[#list + 1] = s
			queue[#queue + 1] = s
		end
	end
	while queue[head] and #list < Own.LATER_MAX do
		local p = queue[head]
		head = head + 1
		for _, s in ipairs(Q.FollowUps(p) or Own.NO_LATER) do
			if not seen[s] and needs(s, p) then
				seen[s] = true
				list[#list + 1] = s
				queue[#queue + 1] = s
			end
		end
	end
	return list
end

-- The later quest of q's chain (Own.laterOf) that is in the log or done, or
-- nil. Read once per quest while the quest log and the database stay as they
-- are (Own.logStamp: bumped by every quest event; no table per ask). Never
-- while q itself is in the log: the game takes a quest out of the log when it
-- is handed in, so whatever the database says follows it, q is still to do
-- (Melor Sends Word, offered without Ishamuhale but listed as following it,
-- made Ishamuhale look handed in at 0/1, #2681).
Own.logStamp, Own.pastGen, Own.pastVal = 0, {}, {}
function Own.chainPast(q)
	local Q = ns.QuestDB
	if not (Q and Q.IsLoaded and Q.IsLoaded()) then return nil end
	local C = Compat()
	if C.IsOnQuest(q) then return nil end
	local ids, stamp = Q.QuestIds(), Own.logStamp
	if Own.pastIds ~= ids then Own.pastIds, Own.pastGen, Own.pastVal = ids, {}, {} end
	if Own.pastGen[q] == stamp then return Own.pastVal[q] or nil end
	local found = false
	for _, s in ipairs(Own.laterOf(q)) do
		if turnedIn[s] or C.IsOnQuest(s) or C.IsQuestCompleted(s) then
			found = s
			break
		end
	end
	Own.pastGen[q], Own.pastVal[q] = stamp, found
	return found or nil
end
for _, event in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED" }) do
	ns.RegisterEvent(event, function() Own.logStamp = Own.logStamp + 1 end)
end

-- First blocking prerequisite of an `accept` the character still lacks, or
-- nil. The compiler drops breadcrumbs: every `preAll` must be done, and one
-- of `pre` when it lists any. A breadcrumb (`crumbs`) never blocks, but one
-- in the log holds the quest back until it is handed in (players'
-- recordings: The Forgotten Pools while The Barrens Oases is in the log):
-- it is returned too, so the accept says to hand it in first.
local function missingPre(goal)
	if type(goal.preAll) == "table" then
		for _, q in ipairs(goal.preAll) do
			if not questDone(q) then return q end
		end
	end
	if type(goal.pre) == "table" and #goal.pre > 0 then
		local met = false
		for _, q in ipairs(goal.pre) do
			if questDone(q) then
				met = true
				break
			end
		end
		if not met then return goal.pre[1] end
	end
	if type(goal.crumbs) == "table" then
		local C = Compat()
		for _, q in ipairs(goal.crumbs) do
			if C.IsOnQuest(q) then return q end
		end
	end
	return nil
end

-- Whether experimental offer `id` of guide `from` (Guides.ExperimentalOffer:
-- one of Polestar's experimental guides, offered by a route choice of ours)
-- is taken: the player chose it (CharState().routes) and its guide is in.
-- Only then does the route go there by itself (routeNext, the catch-up, the
-- hand-in plan, the chain's needs); until then the route is the same as
-- without the offer.
function Own.offerTaken(from, id)
	local routes = ns.CharState().routes
	return type(routes) == "table" and routes[from.id] == id and Guides.Get(id) ~= nil
end

-- Every accept of a guide and of the guides after it (`next`, every route
-- choice), and each quest's prerequisite lists: { accepts, pres }. Cached
-- per guide's steps table (a guide whose deferred steps are read in again,
-- Guides.Steps, builds it again). A `next` option whose `when` can no longer
-- hold (Own.optionClosed) is left out; one that may still hold at the
-- hand-off stays, and the cache is built again once it is closed. An
-- experimental offer counts only once taken (Own.offerTaken); the cache is
-- built again when that changes.
local chainNeedsCache = setmetatable({}, { __mode = "k" })
function Own.chainOf(g)
	local c = chainNeedsCache[g.steps]
	if c and c.chain then
		local stale = false
		for _, o in ipairs(c.open) do
			if (o.offer and Own.offerTaken(o.from, o.id) ~= o.taken) or (not o.offer and Own.optionClosed(o.from, o.id)) then
				stale = true
				break
			end
		end
		if not stale then return c.chain end
		c = nil
	end
	if not c then
		c = {}
		chainNeedsCache[g.steps] = c
	end
	local open = {}
	local pres, accepts = {}, {}
	-- unknown: a guide down the chain is not loaded, so what it needs is not known.
	local unknown = false
	local seenIds, queue, head = {}, { g }, 1
	while queue[head] and head <= 200 do
		local cur = queue[head]
		head = head + 1
		if not seenIds[cur.id] then
			seenIds[cur.id] = true
			for _, step in ipairs(cur.steps) do
				for _, goal in ipairs(step.goals) do
					if goal.t == "accept" and goal.quest then
						local list = pres[goal.quest]
						if not list then
							list = {}
							pres[goal.quest] = list
						end
						-- Named, not walked: a list of key names here was a table
						-- per accept of every guide down the chain (#60).
						if type(goal.pre) == "table" then list[#list + 1] = goal.pre end
						if type(goal.preAll) == "table" then list[#list + 1] = goal.preAll end
						accepts[#accepts + 1] = goal
					end
				end
			end
			for _, id in ipairs(cur.nextChoices or { cur.next }) do
				if Guides.ExperimentalOffer(cur, id) then
					local taken = Own.offerTaken(cur, id)
					open[#open + 1] = { from = cur, id = id, offer = true, taken = taken }
					if taken then queue[#queue + 1] = Guides.Get(id) end
				elseif not Own.optionClosed(cur, id) then
					if cur.nextWhen and cur.nextWhen[id] then open[#open + 1] = { from = cur, id = id } end
					local nxt = Guides.Get(id)
					if nxt then queue[#queue + 1] = nxt elseif not Guides.OtherSidePart(cur, id) then unknown = true end
				end
			end
		end
	end
	if queue[head] then unknown = true end -- past the walk's cap
	c.chain, c.open = { accepts = accepts, pres = pres, unknown = unknown }, open
	return c.chain
end

-- The quests the accepts in `open` need, down their prerequisites, each
-- mapped to the accept of `open` it leads to. Breadth first from every open
-- accept at once: a quest's nearest open accept is the one that reached it
-- first.
function Own.needsFrom(pres, open)
	local set = {}
	local by, queue, head = {}, {}, 1
	for _, goal in ipairs(open) do
		if not by[goal.quest] then
			by[goal.quest] = goal
			queue[#queue + 1] = goal.quest
		end
	end
	while queue[head] do
		local q = queue[head]
		head = head + 1
		for _, list in ipairs(pres[q] or {}) do
			for _, p in ipairs(list) do
				if not set[p] then set[p] = by[q] end
				if not by[p] then
					by[p] = by[q]
					queue[#queue + 1] = p
				end
			end
		end
	end
	return set
end

-- What Forever pays for a quest of level qlvl at the character's level
-- (Levels.Share, the curve forge-guide's xp.rs and the level model use: 1 up
-- to 5 levels over the quest, 0.8 at 6, 0.6 at 7, 0.5 from 8 on; #2620).
function Own.payShare(qlvl, level)
	local Lv, q = ns.Levels, tonumber(qlvl)
	if not (Lv and q and level) then return 1 end
	return Lv.Share(level, q)
end

-- Grey for "Skip grey quests": grey for the character in the client, and
-- paying less than full XP. A quest the client shows grey but that still
-- pays it all (a level 4 quest at 9) is no quest to leave out.
function Own.greyOut(qlvl, level)
	local q = tonumber(qlvl)
	return q ~= nil and Compat().IsQuestTrivial(q, level) and Own.payShare(q, level) < 1
end

-- Quests a guide or any guide after it (via `next` and every route choice)
-- still needs at a character level: the prerequisites (`pre`, `preAll`) of
-- every accept that is not grey at that level (Own.greyOut), and of every
-- accept a needed quest's own accept is, down the chain (a grey Buzzbox 827
-- opens the Buzzbox quests that still give full experience). A quest's own
-- turn-in and objectives are not a need: they go with its accept. Each needed
-- quest maps to the accept that is not grey it leads to, the nearest down the
-- chain (the first in guide order among equals). Cached per guide and level.
local function chainNeeds(g, level)
	local chain = Own.chainOf(g)
	local c = chainNeedsCache[g.steps]
	local set = c[level]
	if set then return set end
	-- The accepts that are not grey, needed as they are.
	local open = {}
	for _, goal in ipairs(chain.accepts) do
		if not Own.greyOut(goal.qlvl, level) then open[#open + 1] = goal end
	end
	set = Own.needsFrom(chain.pres, open)
	c[level] = set
	return set
end

-- Whether every step of guide g is to be done, grey quests and quests behind
-- the player's progress included: any guide but a leveling one (an item, a
-- mount, a reputation, a profession, a class quest).
function Own.everyStep(g)
	return g ~= nil and not (g.category == nil or g.category == "Leveling")
end

-- behavior.skipGrey: an accept for a quest already grey for the character
-- (Own.greyOut: the client's grey, paying less than full XP; or a `turnin ...
-- direct`, handed in with no accept, the compiler giving it its quest's level
-- too), not taken yet and not a prerequisite of a quest
-- later in the guide or its chain, no longer applies (status "na", never
-- blocks, never auto-accepted);
-- its turn-in and objectives go with it (orphaned). greyNeed gives false for
-- such an accept; for a grey accept that is not taken yet but kept, the open
-- accept it leads to; nil when the setting is off or the accept is not grey
-- and open.
local function greyNeed(goal)
	if not (goal.t == "accept" or goal.direct) or not goal.qlvl or not ns.Get("behavior.skipGrey") or Own.everyStep(guide) then return nil end
	local C = Compat()
	local level = player.level or 1
	if not Own.greyOut(goal.qlvl, level) then return nil end
	local q = goal.quest
	if C.IsOnQuest(q) or questDone(q) then return nil end
	return chainNeeds(guide, level)[q] or false
end

-- Whether Skip grey quests leaves grey quest q out of guide `id` and the
-- guides after it at character level `level`, as greyNeed judges an accept:
-- the setting on, a leveling guide, and no quest still worth doing on that
-- chain needs q (chainNeeds). RoutePlan.Unneeded lists a grey quest a later
-- guide hands in only then.
function Engine.GreyLeftOut(id, q, level)
	local g = id and Guides.Get(id)
	if not (g and q and level and ns.Get("behavior.skipGrey")) or Own.everyStep(g) then return false end
	-- A guide down the chain not loaded: its needs are unknown, so the quest stays.
	if Own.chainOf(g).unknown then return false end
	return chainNeeds(g, level)[q] == nil
end

-- Optional collects keep their own row and count, including when the player
-- uses SkipGoal. Only required quest objectives contribute to a shared stack.
function Own.paymentItem(goal)
	return goal.t == "collect" and goal.quest and goal.oi and not goal.upto and not goal.optional and goal.item
end

-- Per guide, by its steps table (deferred steps read in again are new
-- tables): each goal's step index, each quest's accept, turn-in and
-- abandon goals ({ s, key = "s:g", step, goal }), `drops`: the quests a
-- step abandons whatever they are doing (not one only when the quest is
-- still not complete: Own.abandonIfUndone), `starters`: a plain
-- `collect` of an item (no quest) -> the accept after it in its step that
-- the item starts (`accept <q> item <item>`, no giver: Ursangous's Paw
-- before The Hunt Continues), as Own.starterTaken pairs them, `tools`: a
-- plain `collect` (no quest) of an item one quest of the guide `use`s
-- (`use <item> quest <q>`, any step) -> that use goal (#4703: the Flame in a
-- Bottle from the Box of Incendiaries for Scarlet Diversions), the goals
-- at each NPC (`at[npc]`) or object (`at[-object]`), the same entries,
-- `needs[p]`: the quests whose accept here cannot be taken without p (p is
-- in its `preAll`, or its one `pre`), `escorts[q]`: the escorts the
-- player chooses to do or skip (Own.escortChoice, #3439), and `escortWork`:
-- every escort's work, its goals with the compiled `escort` other than an
-- accept, { s, g, goal } in step order (Own.escortUnderway).
local NONE = {}
Own.layoutCache = setmetatable({}, { __mode = "k" })

-- Whether `step` abandons quest q only while it is not complete (`when !complete q`:
-- Final Death's "still under 58 after the second pass"): a way out for the one who
-- could not finish it, not a plan to drop it. Such a quest is still one the route
-- takes, so taking it ahead (Own.aheadOk) and While you're here's pick-up are fine.
function Own.abandonIfUndone(step, q)
	for _, p in ipairs(step.when or NONE) do
		if p.k == "complete" and p.neg then
			if p.q == q then return true end
			if type(p.q) == "table" then
				for _, x in ipairs(p.q) do
					if x == q then return true end
				end
			end
		end
	end
	return false
end

local function layoutOf(g)
	local l = Own.layoutCache[g.steps]
	if l then return l end
	l = { stepOf = {}, accepts = {}, turnins = {}, abandons = {}, drops = {}, starters = {}, tools = {}, at = {}, needs = {} }
	local firstCollect = {}
	-- Item -> the one quest goal that uses it, false when several quests do.
	local usedIn, untied = {}, {}
	for s, step in ipairs(g.steps) do
		for gi, goal in ipairs(step.goals) do
			l.stepOf[goal] = s
			local by = goal.quest and (goal.t == "accept" and l.accepts or goal.t == "turnin" and l.turnins or goal.t == "abandon" and l.abandons)
			if by then
				local list = by[goal.quest]
				if not list then
					list = {}
					by[goal.quest] = list
				end
				list[#list + 1] = { s = s, g = gi, key = s .. ":" .. gi, step = step, goal = goal }
				if goal.t == "abandon" and not Own.abandonIfUndone(step, goal.quest) then l.drops[goal.quest] = true end
			end
			if goal.t == "accept" and goal.quest then
				local pre, all = type(goal.pre) == "table" and goal.pre or NONE, type(goal.preAll) == "table" and goal.preAll or NONE
				for i = #pre == 1 and 0 or 1, #all do
					local p = i == 0 and pre[1] or all[i]
					local list = l.needs[p]
					if not list then
						list = {}
						l.needs[p] = list
					end
					list[#list + 1] = goal.quest
				end
			end
			-- Repeated visits to the same quest are one payment. Keep a demand
			-- index only for items that different quests ask the player to collect.
			local item = Own.paymentItem(goal)
			if item then
				local first = firstCollect[item]
				if not first then
					firstCollect[item] = goal
				elseif first.quest ~= goal.quest then
					l.sharedItems = l.sharedItems or {}
					local byQuest = l.sharedItems[item]
					if not byQuest then
						byQuest = { [first.quest] = first }
						l.sharedItems[item] = byQuest
					end
					byQuest[goal.quest] = goal
				end
			end
			if goal.t == "use" and goal.quest and goal.item then
				local u = usedIn[goal.item]
				if u == nil then
					usedIn[goal.item] = goal
				elseif u and u.quest ~= goal.quest then
					usedIn[goal.item] = false
				end
			end
			if goal.t == "collect" and not goal.quest and goal.item then untied[#untied + 1] = goal end
			if goal.t == "collect" and not goal.quest and goal.item and (goal.count or 1) == 1 then
				for j = gi + 1, #step.goals do
					local a = step.goals[j]
					if a.item == goal.item then
						if a.t == "accept" and a.quest and not a.npc and not a.object then l.starters[goal] = a end
						break
					end
				end
			end
			local ref = type(goal.npc) == "number" and goal.npc or type(goal.object) == "number" and -goal.object or nil
			if ref then
				local list = l.at[ref]
				if not list then
					list = {}
					l.at[ref] = list
				end
				list[#list + 1] = { s = s, key = s .. ":" .. gi, step = step, goal = goal }
			end
		end
	end
	for _, goal in ipairs(untied) do
		local u = not l.starters[goal] and usedIn[goal.item]
		if u then l.tools[goal] = u end
	end
	-- An escort is a choice (#3439): a quest with a required accept carrying
	-- the compiled `escort`, unless a step's `when` asks about it already
	-- (`group` or `!group`: the author's own choice). forge-guide's
	-- escort.rs choice_quests lists the same in a deferred guide's header.
	l.escorts = {}
	for q, list in pairs(l.accepts) do
		for _, e in ipairs(list) do
			if e.goal.escort and not e.goal.optional then l.escorts[q] = true end
		end
	end
	for _, step in ipairs(g.steps) do
		for _, p in ipairs(step.when or NONE) do
			if p.k == "group" and p.q then l.escorts[p.q] = nil end
		end
	end
	l.escortWork = {}
	for s, step in ipairs(g.steps) do
		for gi, goal in ipairs(step.goals) do
			if goal.escort and goal.quest and goal.t ~= "accept" then l.escortWork[#l.escortWork + 1] = { s = s, g = gi, goal = goal } end
		end
	end
	Own.layoutCache[g.steps] = l
	return l
end

-- A plain `collect` or `use` (no quest) of an item that an accept before it
-- in its step works with (the quest database's handed-over items,
-- QuestDB.HandsOver: the Shrine Bauble Trial of the Lake takes to the Shrine
-- of Remulos, #2670) -> that accept, so the line waits with its quest as a
-- quest's starting item does (#1531). Nil without the quest database (it
-- loads on demand: read live, remembered per goal once it has answered) or
-- for a goal of no step of the loaded guide.
Own.usedFor = setmetatable({}, { __mode = "k" })
function Own.usedBy(goal)
	if goal.quest or not goal.item or not (goal.t == "collect" or goal.t == "use") or not guide then return nil end
	local hit = Own.usedFor[goal]
	if hit ~= nil then return hit or nil end
	local Q = ns.QuestDB
	local s = layoutOf(guide).stepOf[goal]
	if not (s and Q and Q.IsLoaded()) then return nil end
	hit = false
	for _, a in ipairs(guide.steps[s].goals) do
		if a == goal then break end
		if a.t == "accept" and a.quest and Q.HandsOver(a.quest, goal.item) then hit = a end
	end
	Own.usedFor[goal] = hit
	return hit or nil
end

-- The accept whose availability an untied item goal follows: its starter
-- (#1531), the quest that works with it (#2670), or, for a Lookup reward
-- (`rewardOf`), that quest's accept in this guide (#4505). The reward still
-- counts the bags and comes after its quest, so it never feeds the starter
-- plan. Every reader of a goal's availability asks this one.
function Own.availabilityQuest(goal)
	if goal.quest or not guide then return nil end
	if goal.t == "collect" then
		local l = layoutOf(guide)
		if l.starters[goal] then return l.starters[goal] end
		if goal.rewardOf then
			local list = l.accepts[goal.rewardOf]
			return list and list[1] and list[1].goal or nil
		end
	end
	return Own.usedBy(goal)
end

-- The quest goal an untied `collect` gathers its item for: the accept the item
-- starts (layout `starters`, #1531), the accept whose quest works with it
-- (Own.usedBy, #2670), else a later goal of its step whose quest uses the item
-- without asking for it (QuestDB.UsesOnly: Pamela's doll pieces before the doll,
-- #3556). Nil otherwise, or without the quest database for the last two.
function Own.collectFor(goal)
	if goal.t ~= "collect" or goal.quest or not goal.item or not guide then return nil end
	local l = layoutOf(guide)
	local a = l.starters[goal] or Own.usedBy(goal)
	if a then return a end
	local s, Q = l.stepOf[goal], ns.QuestDB
	if not (s and Q and Q.IsLoaded()) then return nil end
	local after = false
	for _, later in ipairs(guide.steps[s].goals) do
		if after and later.quest and later.t ~= "accept" and Q.UsesOnly(later.quest, goal.item) then return later end
		if later == goal then after = true end
	end
	return nil
end

-- A `buy` (no quest) of an item a quest this guide accepts asks for (an
-- objective, the quest database: the Holy Candles for Keeping the Light On)
-- -> those accepts, so the purchase goes with its quests (#3458): left out
-- (Skip grey quests, the catch-up) or not this character's, it is no longer
-- bought, counted or kept. Nil without the quest database (read live,
-- remembered per goal once it has answered), for a buy no quest here asks
-- for, or outside the loaded guide.
Own.buyFor = setmetatable({}, { __mode = "k" })
function Own.boughtFor(goal)
	if goal.t ~= "buy" or goal.quest or not goal.item or not guide then return nil end
	local hit = Own.buyFor[goal]
	if hit ~= nil then return hit or nil end
	local Q, l = ns.QuestDB, layoutOf(guide)
	if not (l.stepOf[goal] and Q and Q.IsLoaded() and Q.Asks) then return nil end
	hit = false
	for q, list in pairs(l.accepts) do
		if Q.Asks(q, goal.item) then
			hit = hit or {}
			for _, a in ipairs(list) do hit[#hit + 1] = a.goal end
		end
	end
	Own.buyFor[goal] = hit
	return hit or nil
end

-- A turn-in, complete or objective goal for a quest the character neither
-- has nor has done, and that this guide does not (for this character) accept
-- at or before that step, in a step the player has not skipped, with an
-- accept that is not optional nor left out as grey: it was picked up on
-- another route, or skipped, so it cannot be done here and no longer applies.
-- An accept the player ticked by hand still counts as the guide's accept: a
-- tick never says the quest is in the log (#739), so its lines stay and the
-- accept reopens (goalDone). An `optional` accept the player did not take is
-- the same: its turn-in holds only those who took the quest. So is an
-- `either` accept, one of several the player picks from.
-- Taking the quest brings the goals back.
-- A `turnin ... direct` has no accept by definition: it is handed in from the
-- giver's own window. It is orphaned the same way through the quest it waits
-- on (its `parent`, which the giver wants in the log, or its `pre`/`preAll`),
-- when this guide accepts that quest and the character neither has it, nor
-- has done it, nor takes it at or before that step (Own.acceptMissing), or,
-- as a plain turn-in's quest, when no accept of this guide brings it and the
-- character neither has it nor has done it (Own.needMissing): Unbagwa offers
-- Stranglethorn Fever (349) only to one carrying Fin Fizracket's (348, taken
-- on the guide before his). Taking that quest brings the goal back. Nor is an
-- `abandon` ever orphaned: a quest the character does not have is already
-- off the log, so it is done, and taking the quest later must not bring the
-- step back.
function Own.acceptMissing(q, s, l)
	local list = l.accepts[q]
	if not list then return false end
	local C = Compat()
	if C.IsOnQuest(q) or questDone(q) then return false end
	local skipped = ns.CharState().skipped[guide.id]
	for _, a in ipairs(list) do
		-- An accept an update passed (Own.passAdded) is none: its quest's later
		-- goals go with it, whether the pass took its step or only the accept.
		if a.s <= s and not a.goal.optional and not a.goal.either and not (skipped and skipped[a.s])
			and stepApplies(a.step) and Guides.Matches(a.goal.only, player) and not Own.barred(a.goal) and not Own.gone(a.goal) and greyNeed(a.goal) ~= false then
			return false
		end
	end
	return true
end

-- A quest a `turnin ... direct` waits on is missing (Own.directOrphaned).
function Own.needMissing(p, s, l)
	if l.accepts[p] then return Own.acceptMissing(p, s, l) end
	local C = Compat()
	return not (C.IsOnQuest(p) or questDone(p))
end

function Own.directOrphaned(goal, s, l)
	local C, q = Compat(), goal.quest
	if C.IsOnQuest(q) or questDone(q) then return false end
	local parent = tonumber(goal.parent)
	if parent and Own.needMissing(parent, s, l) then return true end
	if type(goal.preAll) == "table" then
		for _, p in ipairs(goal.preAll) do
			if Own.needMissing(p, s, l) then return true end
		end
	end
	-- `pre`: any one of them opens it, so all must be missing.
	local any = goal.pre
	if type(any) ~= "table" or #any == 0 then return false end
	for _, p in ipairs(any) do
		if not Own.needMissing(p, s, l) then return false end
	end
	return true
end

local function orphaned(goal)
	local q = goal.quest
	if not q or goal.t == "accept" or goal.t == "abandon" or not guide then return false end
	local l = layoutOf(guide)
	local s = l.stepOf[goal]
	if not s then return false end
	if goal.direct then return Own.directOrphaned(goal, s, l) end
	if not l.accepts[q] then
		local C = Compat()
		-- One kept for this guide that the player abandoned stays while the window asks (Own.retakeAsk, #3390).
		return not (C.IsOnQuest(q) or questDone(q) or Own.lostHere(q))
	end
	return Own.acceptMissing(q, s, l)
end

-- A goal of a quest only characters with a profession can take (`profLine`,
-- `profName`, `profRank`: the quest's required skill) is not this
-- character's without the profession or below that rank, like another
-- class's goals; learning it brings them back (SKILL_LINES_CHANGED). A quest
-- in the log or done keeps its goals, and a client that cannot read skills
-- shows them. A `die` goal (a deathskip) is only for players who chose
-- deathskips (Own.deathskips): without it, its step passes and the next
-- step's travel takes the player there. In another race's starting zone, a
-- quest the character can never take is not theirs either (Own.barred).
-- (Inline: the main chunk is at Lua's 200 locals.)
local function goalApplies(goal)
	if not Guides.Matches(goal.only, player) or Own.barred(goal) or Own.gone(goal) then return false end
	-- An escort the player chose to skip (Own.escortChoice, #3439): its accept, work and hand-in are out.
	if goal.quest and Own.escortChoice(goal.quest) and Own.groupAnswer(goal.quest) == "skip" then return false end
	local related = Own.availabilityQuest(goal)
	if related and not goalApplies(related) then return false end
	-- A purchase goes with the quests that ask for it (Own.boughtFor, #3458): one of them still the character's.
	local fors = goal.t == "buy" and Own.boughtFor(goal)
	if fors then
		local any = false
		for i = 1, #fors do
			if goalApplies(fors[i]) then
				any = true
				break
			end
		end
		if not any then return false end
	end
	if goal.t == "die" and not Own.deathskips() then return false end
	-- A material's gather or Auction House goal applies while its item's way is theirs (Own.materialApplies).
	if (goal.t == "auction" or goal.gather) and not Own.materialApplies(goal) then return false end
	if goal.profLine or goal.profName then
		local C = Compat()
		local q = goal.quest
		if C.GetSkillRank and C.Supports("skill") and not (q and (C.IsOnQuest(q) or questDone(q))) then
			local rank = goal.profLine and C.GetSkillRank(goal.profLine)
			if not rank and goal.profName then rank = C.GetSkillRank(goal.profName) end
			if (rank or 0) < (goal.profRank or 1) then return false end
		end
	end
	local out = goal.quest and guide and Own.leftOut[guide.id]
	local why = out and out[goal.quest]
	if why and not questDone(goal.quest) then
		-- "log": a quest in the log, left out until it is ready to hand in;
		-- true: one not taken, left out until the player takes it.
		local C, q = Compat(), goal.quest
		if why == "log" and not C.IsQuestReadyForTurnIn(q) or why ~= "log" and not C.IsOnQuest(q) then return false end
	end
	return greyNeed(goal) ~= false and not orphaned(goal)
end

-- The catch-up's quests left out, per guide (guideId -> { [questID] = true |
-- "log" }), for the session; placement works them out again (Own.catchUp).
-- Taken by hand, a quest is back; one in the log ("log") is back once done.
-- leftOutWhy: the same quests' { share, secs } (Own.catchUp's why).
Own.leftOut, Own.leftOutWhy = {}, {}
-- Guides placement passed whole (guideId -> true), for the session: the
-- guide list checks such a guide only once every quest of it is done
-- (Engine.GetGuideState). placedThrough: the ones opened for the player
-- (autoChain), which chain to `next` like a finished guide; placedChain: the
-- guides passed on the way to the one placed, for GUIDE_PLACED.
Own.passedWhole, Own.placedThrough, Own.placedChain = {}, {}, {}
-- Goals a guide passed for the player passes for the session only (guideId
-- -> { ["s:g"] = true }): a flight path, a hearth or training in a guide the
-- character is past and may never have been in is no check-off to store.
Own.passedNow = {}
-- Quests that left the log this session (QUEST_REMOVED), until taken again:
-- only these are held when the live step would go back (Own.holdLost), so
-- bringing back a step the player skipped asks nothing.
Own.removed = {}
-- When each `wait` goal's countdown began (goal -> GetTime()), for the
-- session: once the goals before it in its step are done (Own.startWaits).
Own.waitStart = setmetatable({}, { __mode = "k" })
-- Guides just opened in a tab, until placed (guideId -> true): by the player
-- or for them, not brought back by a login or reload. Only these chain on
-- when passed whole (with autoChain) and announce GUIDE_PLACED.
Own.opened = {}
-- The guides a catch-up passed whole on its current run (guideId -> true),
-- so a loop of `next` stops it.
Own.chainSeen = {}

-- Quests found unavailable at their giver this session (questID ->
-- { reason, accept }): the giver's window opened without offering them. Such a
-- quest's goals count as skipped until it is taken or done, or its giver
-- offers it. A level-up or a turn-in can unlock it, so they clear the marks
-- (Own.clearMarks), except the giver's refusals ("offer") of accepts the route
-- has moved past: the guide never goes back to a giver who said no for no
-- reason the data knows; seeing that giver again checks afresh.
local unavailable = {}
-- Quests a giver's window offered this session (questID -> true): the
-- giver's word beats a prerequisite the data names (Own.preBlocked).
Own.offered = {}
-- The "pre" mark of each accept whose prerequisite is known to be missing,
-- one table per accept goal.
Own.preMarks = setmetatable({}, { __mode = "k" })
-- The "level" mark of each accept the character is too low to take, one
-- table per accept goal.
Own.levelMarks = setmetatable({}, { __mode = "k" })

-- Quests the player skipped (Engine.SkipQuest): saved per character by quest
-- id (CharState().skippedQuests), so in every guide. Until the quest is
-- done, each of its goals (accept, objectives, turn-in) reads as skipped,
-- "You skipped this quest", even with the quest in the log; its follow-ups
-- go with it, their prerequisite no longer coming (Own.preBlocked).
function Own.questSkipped(q)
	local list = ns.CharState().skippedQuests
	return type(list) == "table" and list[q] == true
end

-- Accepts a leveling guide's route passed because the character was under
-- the quest's level (CharState().levelWaits: quest id -> { level, guide }),
-- kept by quest id over a reload or a pack update. The same guide comes back
-- for one on the level-up (computeCurrent: the first open step); when the
-- guide ends first, the guides after it take it where their route passes its
-- giver (Own.feederPlan's `carry` chains) instead of dropping it with what
-- follows. Noted as the route moves past the accept (Own.noteWaits), or past
-- a `when level>=N` step that takes it (Own.waitsOf); forgotten once the
-- quest is in the log, done, or skipped by the player (Engine.SkipQuest, or
-- the carried step skipped: CharState().feedSkips).
function Own.waitList(create)
	local st = ns.CharState()
	if type(st.levelWaits) ~= "table" then
		if not create then return nil end
		st.levelWaits = {}
	end
	return st.levelWaits
end

function Own.waitGone(q)
	local fs = ns.CharState().feedSkips
	return Compat().IsOnQuest(q) or questDone(q) or Own.questSkipped(q) or (type(fs) == "table" and fs[q] == true)
end

-- The waiting accepts still to take (Own.waitList, the gone ones dropped), or nil.
function Own.pruneWaits()
	local t = Own.waitList()
	if not t then return nil end
	for q, w in pairs(t) do
		if type(w) ~= "table" or Own.waitGone(q) then t[q] = nil end
	end
	if next(t) == nil then
		ns.CharState().levelWaits = nil
		return nil
	end
	return t
end

-- Accept `goal` of the loaded guide waits for `level`: a leveling guide's,
-- one the route needs (not optional). A carried accept's `passed` mark for
-- this guide stays (Own.carryPassed).
function Own.noteWait(goal, level)
	local q = goal.quest
	if not (q and level and guide and Own.leveling(guide)) or goal.optional or Own.waitGone(q) then return end
	local t = Own.waitList(true)
	local old = t[q]
	t[q] = { level = level, guide = guide.id, passed = type(old) == "table" and old.passed == guide.id and old.passed or nil }
end

Own.skipMarks = {}
function Own.skipMark(goal)
	local q = goal.quest
	local m = Own.skipMarks[q]
	if not m then
		m = { reason = "skipped" }
		Own.skipMarks[q] = m
	end
	-- The accept the text and the undo go by: this one, else this guide's.
	local a = goal.t == "accept" and goal or nil
	if not a and guide then
		local list = layoutOf(guide).accepts[q]
		a = list and list[1] and list[1].goal or nil
	end
	m.accept = a or m.accept or goal
	return m
end

-- Quest q's "closed" mark for accept a, closed for good by quest `by`; the
-- same table while that holds.
function Own.closedMark(q, a, by)
	local u = unavailable[q]
	if not (u and u.reason == "closed" and u.accept == a and u.by == by) then
		u = { reason = "closed", accept = a, by = by }
		unavailable[q] = u
	end
	return u
end

-- Per quest, a goal's unavailable mark or nil. First, a quest the player
-- skipped (Own.questSkipped) reads as "skipped" until it is done, even in the
-- log. Known in advance when an accept of the quest in this guide is closed
-- for good (reason "closed"): one of its `closedBy` (the quest a breadcrumb
-- leads to, or one exclusive with it) is in the log or done, or its `parent`
-- is handed in (a child quest, offered only while the parent is in the log:
-- Valik with Infiltration, #1661), so the giver never offers it again; or a
-- quest this guide accepts that cannot be taken without it (layoutOf's
-- `needs`) is in the log or done, though this one never was: the game let
-- the player past it, so it was only a lead-in, now closed (The Adventurer
-- once The Great Outdoors is taken, #1950). Else the mark its giver's
-- window left this session.
-- Else, also known in advance, "level": the accept's or direct hand-in's
-- `minLevel` is above the character's level (the route passes it, "Requires level N", and comes back
-- to it on the level-up; its objectives and turn-in wait with it). Else
-- "pre": the accept lacks a prerequisite the route no longer brings
-- (Own.preBlocked), a mark that goes the moment that prerequisite is done,
-- or its `parent` is not in the log and the route no longer brings it
-- (Own.coming), a mark that goes the moment the parent is taken, or one of
-- its breadcrumbs is in the log and the route does not hand it in
-- (Own.crumbHeld), a mark that goes the moment it is handed in.
-- A `turnin ... direct` is its own accept for all of these: Zamek offers
-- Zamek's Distraction (1191) only while Keeping Pace (1190, its `parent`) is
-- in the log, so with Keeping Pace's accept passed for a missing News for
-- Fizzle the hand-in is passed too (#4124), and once Keeping Pace is handed
-- in it is closed.
-- `depth`: how far Own.coming has followed a chain of prerequisites.
local function unavailableFor(goal, depth)
	local q = goal.quest
	if not q then
		-- A quest's starting item waits with the quest (#1531: Ursangous's Paw
		-- for The Hunt Continues, which needs The Hunt Begins first), and so
		-- does an item it works with (Own.usedBy, #2670: the Shrine Bauble
		-- with Trial of the Lake, level 16), and a quest's reward with that
		-- quest's accept in this guide (`rewardOf`, Lookup's item guides,
		-- #4505: the Curio-Adorned Necklace once Scraps of Knowledge, the
		-- start of its chain, was skipped). Own.availabilityQuest finds it.
		local a = Own.availabilityQuest(goal)
		if not a then return nil end
		-- A reward follows its own quest's skip even with the quest in the log
		-- or handed in for a different choice.
		if goal.rewardOf and Own.questSkipped(a.quest) then return Own.skipMark(a) end
		if not questDone(a.quest) and not Compat().IsOnQuest(a.quest) then return unavailableFor(a, depth) end
		return nil
	end
	if Own.questSkipped(q) and not questDone(q) then return Own.skipMark(goal) end
	local C = Compat()
	if C.IsOnQuest(q) or questDone(q) then return nil end
	-- The goal that carries the quest's gates: an accept, or a direct hand-in (no accept of its own).
	local own = goal.t == "accept" or goal.direct
	local list = not own and guide and layoutOf(guide).accepts[q] or NONE
	for i = 1, own and 1 or #list do
		local a = own and goal or list[i].goal
		if type(a.closedBy) == "table" then
			for _, by in ipairs(a.closedBy) do
				if C.IsOnQuest(by) or questDone(by) then return Own.closedMark(q, a, by) end
			end
		end
		local parent = tonumber(a.parent)
		if parent and questDone(parent) then return Own.closedMark(q, a, parent) end
		for _, by in ipairs(guide and layoutOf(guide).needs[q] or NONE) do
			if C.IsOnQuest(by) or questDone(by) then return Own.closedMark(q, a, by) end
		end
	end
	local u = unavailable[q]
	if u and (u.reason == "closed" or (u.reason == "pre" and u.pre ~= nil and u.pre == tonumber(u.accept.parent) and C.IsOnQuest(u.pre))) then
		-- Its closing quest was abandoned since (or it is another tab's mark),
		-- or the parent its giver wanted in the log is taken now.
		unavailable[q] = nil
		u = nil
	end
	if u or Own.offered[q] then return u end
	local level = player and player.level
	for i = 1, level and (own and 1 or #list) or 0 do
		local a = own and goal or list[i].goal
		local lvl = tonumber(a.minLevel)
		if lvl and level < lvl then
			local m = Own.levelMarks[a]
			if not m then
				m = { reason = "level", accept = a }
				Own.levelMarks[a] = m
			end
			return m
		end
	end
	-- A chain followed this deep (or looping in the data) proves nothing.
	if (depth or 0) > 8 then return nil end
	for i = 1, own and 1 or #list do
		local a = own and goal or list[i].goal
		local parent = tonumber(a.parent)
		local pre = parent and not C.IsOnQuest(parent) and not Own.coming(parent, depth) and parent
			or (a.pre or a.preAll) and Own.preBlocked(a, depth)
			or Own.crumbHeld(a, depth)
		if pre then
			local m = Own.preMarks[a]
			if not m then
				m = { reason = "pre", accept = a }
				Own.preMarks[a] = m
			end
			m.pre = pre
			return m
		end
	end
	return nil
end

local function same(a, b)
	return a ~= nil and b ~= nil and a:lower() == b:lower()
end

-- Conditions checked during play (`when` on a step, format 4;
-- docs/GUIDE_FORMAT.md, "Conditions checked during play"). Each predicate
-- holds or not on the live state; a step applies while all of its hold. Once
-- the route moves past a step (latchPassed) with the quest log readable,
-- the outcome is stored (Own.latchWhen): a step whose `when` held in
-- CharState().when[guideId][step], one whose `when` failed as skipped, so
-- it never comes back when the condition changes later (money spent, an
-- item used up, a zone left), a step that applied stays applied, and the
-- player can still Unskip a step stored off by mistake. A `complete` failing
-- on a quest the player carries is not stored (Own.failsForNow): the hand-in
-- comes back once the quest is done. Nor, until the guide ends, is a failure
-- that can still turn while the player plays this guide (Own.mayComeTrue: a
-- level to reach, a profession to learn, a quest the guide still takes): the step waits
-- (Own.whenPending), comes back if the route reaches it again, and is stored
-- as skipped at the guide's end (Own.endPending) or once it holds behind the
-- live step (Own.settlePending: never a jump back).

-- Quest `p.q` can be taken now: not in the log or done, the level reached,
-- its prerequisites done (missingPre, as an accept's), its `parent` in the
-- log, and none of the quests that close it taken or done.
function Own.availableNow(p)
	local C, q = Compat(), p.q
	if C.IsOnQuest(q) or questDone(q) then return false end
	if p.minLevel and (player.level or 1) < p.minLevel then return false end
	if missingPre(p) then return false end
	if p.parent and not C.IsOnQuest(p.parent) then return false end
	for _, by in ipairs(type(p.closedBy) == "table" and p.closedBy or NONE) do
		if C.IsOnQuest(by) or questDone(by) then return false end
	end
	return true
end

-- A place predicate's text (zone, subzone or bind location) reads as its
-- area's name in the client's language, or as the name the guide wrote.
function Own.samePlace(text, p)
	local C = Compat()
	local area = p.area and C.GetAreaName and C.GetAreaName(p.area)
	return same(text, area) or same(text, p.name)
end

-- Whether the character has reached `level`, and with `frac` (0-1) that
-- share of its XP: a `level 12.5` goal is done at level 12 with half the
-- level's XP, or at any later level.
function Own.levelReached(level, frac)
	local lvl = player.level or 1
	if lvl ~= level or not frac then return lvl >= level end
	local max = player.xpMax or 0
	return max > 0 and (player.xp or 0) / max >= frac
end

-- XP still to earn for a `level` goal: the rest of the levels below its
-- level (the 1.12 table, Levels.LEVEL_XP; the client's own XP to level for
-- the one the character is at) and its share of that level. nil once it is
-- reached, or while the client tells no XP.
function Own.xpLeft(goal)
	local lvl, xp, max = player.level or 1, player.xp or 0, player.xpMax or 0
	if max <= 0 or Own.levelReached(goal.level, goal.frac) then return nil end
	-- The share of a level as XP; the epsilon keeps 0.4 x 1400 at 560.
	local function share(total) return goal.frac and math.ceil(goal.frac * total - 1e-6) or 0 end
	if lvl == goal.level then return share(max) - xp end
	local levels = ns.Levels and ns.Levels.LEVEL_XP
	if not levels then return nil end
	local left = max - xp
	for l = lvl + 1, goal.level - 1 do left = left + (levels[l] or 0) end
	return left + share(levels[goal.level] or 0)
end

-- Deathskips (`die` goals) are the player's choice (behavior.deathskips, off
-- by default) and never a Hardcore character's: a death there is the end.
function Own.deathskips()
	if not ns.Get("behavior.deathskips") then return false end
	local rules = C_GameRules
	return not (rules and rules.IsHardcoreActive and rules.IsHardcoreActive())
end

-- `when upgrade`: Polestar's gear advice (Gear.IsUpgrade: wearable now and at
-- least the "minimum upgrade" better than what is worn) rates the item an
-- upgrade. When it cannot judge (gear advice off, the item's stats or the
-- spec's weights unknown) the item counts as one, so the step is shown and
-- the player decides. The advice reads the bags and the gear as a whole
-- (Own.upgradeAsked): once a guide has asked for it, every bag change and
-- every new verdict (GEAR_UPDATED) is weighed.
function Own.isUpgrade(item)
	Own.upgradeAsked = true
	local G, link = ns.Gear, "item:" .. item
	if not (G and G.IsEnabled and G.IsEnabled() and G.CompareToEquipped(link)) then return true end
	return G.IsUpgrade(link) and true or false
end

-- `when cooldown`: the item or spell is cooling down, the global cooldown
-- (1.5 s or less) aside. A cooldown runs out without an event, so one that
-- holds asks for an update when it ends; one starting comes with
-- BAG_UPDATE_COOLDOWN or SPELL_UPDATE_COOLDOWN, heard once a guide has asked.
function Own.onCooldown(p)
	Own.cooldownAsked = true
	local C = Compat()
	local start, duration
	if p.item then start, duration = C.GetItemCooldown(p.item) else start, duration = C.GetSpellCooldown(p.spell) end
	if duration <= 1.5 then return false end
	local ends, now = start + duration, GetTime()
	if ends <= now then return false end
	local wake = Own.cooldownWake
	if not (wake and wake > now and wake <= ends) then
		Own.cooldownWake = ends
		ns.After(ends - now, function()
			if Own.cooldownWake == ends then Own.cooldownWake = nil end
			Engine.RequestUpdate()
		end)
	end
	return true
end

-- `when group <quest>`: the player's answer to "do this group quest?",
-- per character (CharState().groupQuests[q]: "do" or "skip"; Engine.AnswerGroup),
-- else the answer for every group quest (behavior.groupQuests "do" or "skip";
-- "ask": none, so the route asks). Never guessed from the quest log: a solo
-- alternative (`when !group`) may be for a quest the player already has.
function Own.groupAnswer(q)
	local answer = ns.CharState().groupQuests[q]
	if answer ~= nil then return answer end
	local all = ns.Get("behavior.groupQuests")
	if all == "do" or all == "skip" then return all end
	return nil
end

-- The quest of the first unanswered `group` predicate of a step, or nil. Such
-- a step applies but is not done (stepDone), so the route waits there until
-- the player answers; an along step never waits (the route passes over it).
-- Nor does a step with nothing to do for the quest now (Own.groupOpen): it
-- then applies as it would without the question, and the route asks once
-- the quest can be taken. Nor does one whose work is done while every later
-- step with work for the quest asks too (Own.groupAskedLater). An escort the
-- player chooses (Own.escortChoice, #3439) asks the same way at the step of
-- its accept, as if that accept's step had `when group <quest>`.
function Own.groupPending(step)
	if step.along then return nil end
	for _, p in ipairs(step.when or NONE) do
		if p.k == "group" and Own.groupAnswer(p.q) == nil and Own.groupOpen(step, p.q) and not Own.groupAskedLater(step, p.q) then return p.q end
	end
	local esc = guide and layoutOf(guide).escorts
	if esc and next(esc) then
		for _, goal in ipairs(step.goals) do
			local q = goal.t == "accept" and goal.quest
			if q and esc[q] and Own.groupAnswer(q) == nil and goalApplies(goal) and Own.groupOpen(step, q) and not Own.groupAskedLater(step, q) then return q end
		end
	end
	return nil
end

-- Whether quest q is an escort of the loaded guide the player chooses to do
-- or skip (#3439: layoutOf's `escorts`). Skipped (Own.groupAnswer "skip"),
-- its accept, work and hand-in are no longer the player's (goalApplies).
function Own.escortChoice(q)
	return guide ~= nil and q ~= nil and layoutOf(guide).escorts[q] == true
end

-- Whether the group step can pass unanswered: its own work is done (the
-- player took the quest by hand: Barrens' WANTED: Bruuz, taken at the poster
-- before the route got there) and every later step with work for quest q is
-- a `when group q` step, which asks in its turn. A later step without one
-- (a hand-in the answer "skip" leaves out) keeps the question here.
function Own.groupAskedLater(step, q)
	local steps = guide and guide.steps
	if not steps then return false end
	local s
	for i = 1, #steps do
		if steps[i] == step then s = i break end
	end
	if not s or not Own.goalsDone(s) then return false end
	for t = s + 1, #steps do
		for _, goal in ipairs(steps[t].goals) do
			if goal.quest == q then
				local asks = false
				for _, p in ipairs(steps[t].when or NONE) do
					if p.k == "group" and p.q == q and not p.neg then asks = true break end
				end
				if not asks then return false end
				break
			end
		end
	end
	return true
end

-- Whether group quest q is worth asking about at step: not handed in nor
-- skipped by the player (Own.questSkipped), and in the log with work left or,
-- when the step takes it, with an accept the character can take now. Not one
-- the catch-up left out (grey), one closed for good, or one not open yet
-- (level, prerequisite): the route would pass that accept anyway. Nor one
-- ready to hand in: its group work is behind the player, and the hand-in is
-- all that is left (#3402, #3412: Mount Hyjal's Sunderbark and Awakened Fel
-- Ash Slime, killed before the route asked, held the guide at the question).
function Own.groupOpen(step, q)
	local C = Compat()
	if questDone(q) or Own.questSkipped(q) then return false end
	if C.IsOnQuest(q) then return not C.IsQuestReadyForTurnIn(q) end
	local takes = false
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" and goal.quest == q then
			takes = true
			local lvl = tonumber(goal.minLevel)
			if goalApplies(goal) and not unavailableFor(goal) and not (lvl and (player.level or 1) < lvl) and not missingPre(goal) then
				return true
			end
		end
	end
	return not takes
end

-- City dungeons (Fitz, 2026-11-14): an instance whose way in is inside a
-- faction's capital, or under it (the Ruins of Lordaeron, the Undercity's),
-- is that faction's only. The other faction never runs it, is never asked
-- about it, never sees it in Dungeons in my route or the hub's For your level
-- (Dungeons.EnemyCapital), and is never offered it by a party. By the
-- instance's Map id and by its Codex key: the side it belongs to.
local CITY_DUNGEONS = {
	[389] = "H", ["ragefire-chasm"] = "H", -- Ragefire Chasm, in Orgrimmar
	[2999] = "H", ["ruins-of-lordaeron"] = "H", -- the Ruins of Lordaeron, the Undercity's
	[3065] = "A", ["the-hall-of-thanes"] = "A", -- The Hall of Thanes, in Ironforge
	[34] = "A", ["stormwind-stockade"] = "A", -- the Stockade, in Stormwind
}

-- Whether dungeon `id` (its instance's Map id, or its Codex key) is a city
-- dungeon of the other faction for side `side` ("A" | "H"; nil: this
-- character's).
function Engine.EnemyCityDungeon(id, side)
	local own = id ~= nil and CITY_DUNGEONS[id]
	if not own then return false end
	if side == nil then
		local f = Compat().GetPlayerFaction()
		side = f == "Alliance" and "A" or f == "Horde" and "H" or nil
	end
	return side ~= nil and side ~= own
end

-- `when dungeon "<Name>"`: the player's answer to "run this dungeon in the
-- route?": true (run it), false (skip it), nil (ask). The answer given for
-- this dungeon, per character (CharState().dungeons[map], Engine.ChooseDungeon:
-- Options, Discovery, Dungeons, or the guide window's question), else the
-- answer for every dungeon (behavior.dungeons, "Dungeons in my route": "run",
-- "ask": none, anything else Skip, the default, so the solo route is what a
-- player gets until they choose). A dungeon the compiler found no Map id for
-- is never run, nor is a city dungeon of the other faction
-- (Engine.EnemyCityDungeon), whatever the answers, nor is any while dungeons
-- in the route are held back (ns.dungeonRoute off: every answer reads Skip,
-- the saved ones are kept).
function Own.dungeonAnswer(map)
	if type(map) ~= "number" or not ns.dungeonRoute or Engine.EnemyCityDungeon(map) then return false end
	local answer = ns.CharState().dungeons[map]
	if answer ~= nil then return answer == true end
	local all = ns.Get("behavior.dungeons")
	if all == "run" then return true elseif all == "ask" then return nil end
	return false
end

-- Whether a `when dungeon` step of a dungeon not answered yet has something
-- to do now, so the route stops there and asks (Own.dungeonPending): an
-- accept the character can take now (not done, skipped, in the log, grey for
-- the catch-up, above their level or missing a prerequisite, unless the step
-- itself hands that one in and it is ready: Gryan's Deadmines quests with the
-- traitor's hand-in at Sentinel Hill), or, for a step with no accept (the
-- run), its other predicates hold (`when onquest`: a quest of the dungeon in
-- the log). Either way the step's own conditions come first: below its level
-- gate (`when level>=43`) neither a pick-up nor the run has anything to do,
-- so Ask doesn't ask and the route keeps the solo path (Fitz, 2026-11-13:
-- never a dungeon too low). Such a step with nothing to do now does not apply:
-- the route passes it as it would for a player who skips. A step asked about
-- again while it is being judged (a prerequisite's hand-in in the same step:
-- the route asks whether that hand-in is coming) has nothing to do.
Own.dungeonOpening = {}
function Own.dungeonOpen(step)
	if step.along or Own.dungeonOpening[step] then return false end
	Own.dungeonOpening[step] = true
	local open = Own.dungeonOpenNow(step)
	Own.dungeonOpening[step] = nil
	return open
end

function Own.dungeonOpenNow(step)
	for _, p in ipairs(step.when or NONE) do
		if p.k ~= "dungeon" and not Own.predicateHolds(p) then return false end
	end
	local C = Compat()
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" and goal.quest then
			local q, lvl, pre = goal.quest, tonumber(goal.minLevel), missingPre(goal)
			if pre then
				for _, t in ipairs(step.goals) do
					if t.t == "turnin" and t.quest == pre and C.IsQuestReadyForTurnIn(pre) then
						pre = nil
						break
					end
				end
			end
			if not (questDone(q) or Own.questSkipped(q) or C.IsOnQuest(q)) and goalApplies(goal) and not unavailableFor(goal)
				and not (lvl and (player.level or 1) < lvl) and not pre then
				return true
			end
		end
	end
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" and goal.quest then return false end
	end
	return true
end

-- A step that asks about its dungeon while it is not answered: a pick-up (an
-- accept) or the run (an `enter`). The dungeon's other steps (hand-ins, a
-- travel line, the run's own flight) follow the answer, and without one the
-- solo route, as for Skip.
function Own.dungeonAsks(step)
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" or goal.t == "enter" then return true end
	end
	return false
end

-- The first `when dungeon` predicate of a step the player has not answered
-- for, that asks (Own.dungeonAsks) and has something to do now
-- (Own.dungeonOpen), or nil. Such a step applies but is not done (stepDone):
-- the route waits there and the guide window asks (Engine.DungeonQuestion).
-- An along step never waits.
function Own.dungeonPending(step)
	if step.along or not step.when then return nil end
	for _, p in ipairs(step.when) do
		if p.k == "dungeon" and not p.neg and Own.dungeonAnswer(p.map) == nil and Own.dungeonAsks(step) and Own.dungeonOpen(step) then return p end
	end
	return nil
end

-- Profession specialisations (the `spec` goal and predicate, format 12): `specs` lists the spells of which a character
-- learns one (Armorsmith or Weaponsmith; Gnomish or Goblin Engineer; ...), as the compiler writes it on the goal or
-- predicate. The spell of the list the character knows decides; before that, the player's pick in the guide window
-- (a `spec` goal's row, clicked: Engine.ToggleGoal), kept per character and list in CharState().specPicks, so every
-- guide of the profession (its single and paired guides) follows the same pick.
function Own.specKey(group, spell)
	if type(group) ~= "table" or #group == 0 then return tostring(spell) end
	return table.concat(group, ",")
end

-- The spell of `group` the character knows, or nil.
function Own.specKnown(group)
	local C = Compat()
	for _, s in ipairs(type(group) == "table" and group or NONE) do
		if C.IsSpellKnown(s) or C.IsPlayerSpell(s) == true then return s end
	end
	return nil
end

-- "known" (the character knows `spell`), "picked" (knows none of its group and picked it), "other" (knows or picked
-- another spell of the group), or nil (nothing known or picked yet).
function Own.specState(spell, group)
	local known = Own.specKnown(group)
	if known then return known == spell and "known" or "other" end
	local picks = ns.CharState().specPicks
	local pick = type(picks) == "table" and picks[Own.specKey(group, spell)] or nil
	if pick == nil then return nil end
	return pick == spell and "picked" or "other"
end

function Own.specHolds(spell, group)
	local state = Own.specState(spell, group)
	return state == "known" or state == "picked"
end

-- Whether goals (a step's) offer a specialisation choice none of whose options holds yet (none known or picked):
-- such a step leads the arrow nowhere on its own, since no option is the guide's way; a row's Guide me aims at its
-- giver (Engine.AimGoal).
function Own.specOpen(goals)
	local any = false
	for _, goal in ipairs(goals) do
		if goal.t == "spec" then
			if Own.specHolds(goal.spell, goal.specs) then return false end
			any = true
		end
	end
	return any
end

-- A guide's choice of ways (the `way` goal and predicate, format 13; docs/GUIDE_FORMAT.md, "Ways"): the player's pick
-- (a `way` goal's row, clicked: Engine.ToggleGoal), kept per character and guide in CharState().wayPicks[guideId], so
-- a /reload or another session keeps it. nil until the player picks; the pick can be changed or taken back at any
-- time, and the steps gated on it are never stored as they pass (Own.latchWhen), so the route follows a new pick.
function Own.wayPick()
	local picks = guide and ns.CharState().wayPicks
	return type(picks) == "table" and picks[guide.id] or nil
end

-- "picked" (the way is the pick), "other" (another way is) or nil (no pick yet).
function Own.wayState(way)
	local pick = Own.wayPick()
	if pick == nil then return nil end
	return pick == way and "picked" or "other"
end

-- Whether goals (a step's) offer the guide's choice of ways with no pick yet: such a step leads the arrow nowhere.
function Own.wayOpen(goals)
	if Own.wayPick() ~= nil then return false end
	for _, goal in ipairs(goals) do
		if goal.t == "way" then return true end
	end
	return false
end

-- Whether step's `when` reads the way pick: never stored as it passes (Own.latchWhen).
function Own.wayGated(step)
	for _, p in ipairs(step.when or NONE) do
		if p.k == "way" then return true end
	end
	return false
end

function Own.predicateHolds(p)
	local C, k, ok = Compat(), p.k, false
	if k == "level" then
		local level, n, op = player.level or 1, p.n, p.op
		if p.frac then
			-- A point inside a level: the level plus the share of it done.
			local max = player.xpMax or 0
			if max > 0 then level = level + (player.xp or 0) / max end
			n = n + p.frac
		end
		return (op == "<" and level < n) or (op == "<=" and level <= n) or (op == ">" and level > n) or (op == ">=" and level >= n)
	elseif k == "money" then
		local money, n, op = C.GetMoney(), p.n, p.op
		return (op == "<" and money < n) or (op == "<=" and money <= n) or (op == ">" and money > n) or (op == ">=" and money >= n)
	elseif k == "onquest" then
		for _, q in ipairs(p.q) do
			if C.IsOnQuest(q) then
				ok = true
				break
			end
		end
	elseif k == "complete" then
		ok = C.IsQuestReadyForTurnIn(p.q)
	elseif k == "turnedin" then
		ok = questDone(p.q) and true or false
	elseif k == "available" then
		ok = Own.availableNow(p)
	elseif k == "has" then
		ok = (C.GetItemCount(p.item) or 0) >= (p.n or 1)
	elseif k == "upgrade" then
		ok = Own.isUpgrade(p.item)
	elseif k == "zone" or k == "subzone" then
		local zone, sub = C.GetZoneText()
		ok = Own.samePlace(k == "zone" and zone or sub, p)
	elseif k == "bound" then
		ok = Own.samePlace(C.GetBindLocation(), p)
	elseif k == "dungeon" then
		-- Not answered: not run (Own.whenFails asks for a step with work now).
		ok = Own.dungeonAnswer(p.map) == true
	elseif k == "done" then
		ok = Own.labelDone(p.label)
	elseif k == "skill" then
		-- Not learned reads as rank 0, so `!skill Herbalism 1` is "has no Herbalism".
		ok = (C.GetSkillRank and C.GetSkillRank(p.skillLine or p.name) or 0) >= p.n
	elseif k == "cooldown" then
		ok = Own.onCooldown(p)
	elseif k == "taxi" then
		-- A flight path the character knows, checked as a getfp goal is.
		ok = Own.fpKnown(p)
	elseif k == "knows" then
		-- IsPlayerSpell too: Forever's spellbook check says no for weapon skills.
		ok = C.IsSpellKnown(p.spell) or C.IsPlayerSpell(p.spell) == true
	elseif k == "spec" then
		ok = Own.specHolds(p.spell, p.specs)
	elseif k == "way" then
		ok = Own.wayPick() == p.way
	elseif k == "rep" then
		ok = Own.standingAtLeast(p.faction, p.standing, p.points)
	elseif k == "buff" then
		local has = C.PlayerHasAura and C.PlayerHasAura(p.spell)
		-- The client will not say: neither `buff` nor `!buff` holds.
		if has == nil then return false end
		ok = has
	elseif k == "equipped" or k == "indoors" then
		local is
		if k == "indoors" then is = C.IsIndoors and C.IsIndoors() else is = C.IsItemEquipped and C.IsItemEquipped(p.item) end
		-- The client will not say: the predicate holds neither way.
		if is == nil then return false end
		ok = is
	elseif k == "group" then
		local answer = Own.groupAnswer(p.q)
		-- Unanswered: the step applies either way, and waits (Own.groupPending).
		if answer == nil then return true end
		ok = answer == "do"
	end
	if p.neg then return not ok end
	return ok
end

-- Whether the standing with `faction` is `standing` (1 Hated .. 8 Exalted) or
-- higher; with `points`, that many points into that standing, or any higher
-- standing. A faction the character has not met is below every standing.
function Own.standingAtLeast(faction, standing, points)
	local fn = Compat().GetFactionStanding
	if not fn then return false end
	local now, value, barMin = fn(faction)
	if not now then return false end
	if now ~= standing then return now > standing end
	return not points or ((value or 0) - (barMin or 0)) >= points
end

-- Whether predicate p of a step's `when` does not hold now. A
-- `when dungeon` of a dungeon not answered yet holds while the step asks and
-- has something to do now (Own.dungeonAsks, Own.dungeonOpen): the route stops
-- there and asks; any other step of it waits for the answer, as for Skip. (A
-- step that hands in the quest its `when onquest` / `when complete` names is
-- kept by its hand-in instead: Own.holdOnQuest.)
function Own.predicateFails(step, p)
	if p.k == "dungeon" and not p.neg and Own.dungeonAnswer(p.map) == nil then
		return not (Own.dungeonAsks(step) and Own.dungeonOpen(step))
	end
	return not Own.predicateHolds(p)
end

-- The first predicate of a step's `when` that does not hold now, or nil.
function Own.whenFails(step)
	for _, p in ipairs(step.when or NONE) do
		if Own.predicateFails(step, p) then return p end
	end
	return nil
end

-- Whether step's `when` fails only on quest work under way: each predicate
-- that fails is a `complete` of a quest the player carries (#2350: Redridge's
-- Wanted hand-ins, passed before the elite was dead). Such a failure is never
-- stored (Own.latchWhen): the step comes back once the quest is done. With
-- `taken` false, a `complete` of a quest not in the log counts too: a step
-- the player brings back (Engine.Unskip) waits for its quest the same way.
function Own.failsForNow(step, taken)
	local C, any = Compat(), false
	for _, p in ipairs(step.when or NONE) do
		if Own.predicateFails(step, p) then
			if p.k ~= "complete" or p.neg or (taken ~= false and not C.IsOnQuest(p.q)) then return false end
			any = true
		end
	end
	return any
end

-- A `next` option's `when` (from.nextWhen[id], format 4): whether it holds
-- now. Checked each time Polestar lists the options (routeOptions,
-- ChooseRoute, Engine.RouteOffered: Guides.OfferedBy, the guide menu), on
-- the character as they are then: at the hand-off, that decides the route.
function Own.optionHolds(from, id)
	local list = from.nextWhen and from.nextWhen[id]
	if not list then return true end
	if not player then refreshPlayer() end
	for _, p in ipairs(list) do
		if not Own.predicateHolds(p) then return false end
	end
	return true
end

-- A `next` option whose `when` can no longer hold, whatever the character
-- does: a `level<N` or `level<=N` they are past, or `!turnedin` of a quest
-- handed in. Any other may hold by the hand-off.
function Own.optionClosed(from, id)
	local list = from.nextWhen and from.nextWhen[id]
	if not list then return false end
	local level = player and player.level
	for _, p in ipairs(list) do
		if p.k == "level" and level and ((p.op == "<" and level >= p.n) or (p.op == "<=" and level > p.n)) then return true end
		if p.k == "turnedin" and p.neg and questDone(p.q) then return true end
	end
	return false
end

-- The loaded guide's step numbers by step table, built once per steps table
-- (deferred steps read in again, Guides.Steps, are new tables).
Own.stepNumbers = setmetatable({}, { __mode = "k" })
function Own.stepNumber(step)
	if not guide then return nil end
	local map = Own.stepNumbers[guide.steps]
	if not map then
		map = {}
		for s, st in ipairs(guide.steps) do map[st] = s end
		Own.stepNumbers[guide.steps] = map
	end
	return map[step]
end

-- Stored as held, or skipped (it applies, the player passed it): applies;
-- else its predicates live.
function Own.whenLatched(step)
	local s = Own.stepNumber(step)
	if not s then return false end
	local state = ns.CharState()
	local held, skipped = state.when[guide.id], state.skipped[guide.id]
	return (held and held[s]) or (skipped and skipped[s]) or false
end
function Own.whenHolds(step)
	return Own.whenLatched(step) or Own.whenFails(step) == nil
end

-- Store step s's `when` outcome once the route has moved past it
-- (latchPassed): held in `when`, failed as a skip. Not before the quest log
-- can be read (it lags PLAYER_LOGIN; Own.latchCaughtUp stores the steps
-- passed meanwhile). A step for other characters (`only`) stores nothing, nor
-- does one that fails only on a quest the player is still doing
-- (Own.failsForNow): it is checked again. One whose failure can still turn
-- in this guide (Own.mayComeTrue) waits in Own.whenPending instead, unless
-- `final` (the guide's end, Own.endPending): then it is stored as skipped.
-- A level-gated step stored as skipped leaves its accepts waiting for the
-- guides after this one (Own.waitsOf). True when the step was stored as
-- skipped (what follows it may be left out with it: evaluateLoaded).
function Own.latchWhen(s, final)
	local step = guide.steps[s]
	if not logReady or not (step and step.when) or not Guides.Matches(step.only, player) then return end
	-- A way's step follows the pick, which the player may change at any time (Own.wayPick): never stored.
	if Own.wayGated(step) then return end
	local state = ns.CharState()
	local held, skipped = state.when[guide.id], state.skipped[guide.id]
	if (held and held[s]) or (skipped and skipped[s]) then return end
	local field = Own.whenFails(step) == nil and "when" or "skipped"
	if field == "skipped" and Own.failsForNow(step) then return end
	local pending = Own.whenPending(guide)
	if field == "skipped" and not final and Own.mayComeTrue(step) then
		pending[s] = true
		return
	end
	pending[s] = nil
	local t = state[field][guide.id]
	if not t then
		t = {}
		state[field][guide.id] = t
	end
	t[s] = true
	if field == "skipped" then
		Own.markPassed(guide.id, s, true)
		Own.waitsOf(step)
		return true
	end
end

-- The steps of guide table g passed with a `when` that can still turn
-- (Own.latchWhen): step -> true, for the session. Gone with the table (a
-- plan or a pack update makes a new one; Own.latchCaughtUp works them out
-- again from the placement).
Own.pendingOf = setmetatable({}, { __mode = "k" })
function Own.whenPending(g)
	local p = Own.pendingOf[g]
	if not p then
		p = {}
		Own.pendingOf[g] = p
	end
	return p
end

-- Whether step's failing `when` can still hold while the player plays this
-- guide: each predicate that fails is a level to reach (`level>=N`,
-- `level>N`), a profession's rank to reach (`skill`: learned or raised
-- later, #2749: a Camping 101 at the start camp for a profession picked up
-- after the route passed it), or `onquest`, `complete` or `turnedin` of a
-- quest that may yet be in the log or handed in (Own.mayTake). Never a
-- negated one, an item, money or a place, nor any step with a group or
-- dungeon answer in its `when` (the player's choice decides those): they
-- latch as before.
function Own.mayComeTrue(step)
	for _, p in ipairs(step.when or NONE) do
		if p.k == "group" or p.k == "dungeon" then return false end
	end
	local any = false
	for _, p in ipairs(step.when or NONE) do
		if Own.predicateFails(step, p) then
			if p.neg then return false end
			if p.k == "level" then
				if p.op ~= ">=" and p.op ~= ">" then return false end
			elseif p.k == "skill" then
				-- A profession to learn or raise.
			elseif p.k == "onquest" or p.k == "complete" or p.k == "turnedin" then
				local ok = false
				for _, q in ipairs(type(p.q) == "table" and p.q or { p.q }) do
					if Own.mayTake(q, p.k) then
						ok = true
						break
					end
				end
				if not ok then return false end
			else
				return false
			end
			any = true
		end
	end
	return any
end

-- Quest q may still be in the log (`onquest`, `complete`) or handed in
-- (`turnedin`, kind k) in the loaded guide: not done or skipped by the
-- player, and in the log already (for `complete` and `turnedin`), or taken
-- by an accept of this guide for the character on a step the player did not
-- skip, or waiting for a level (Own.waitList).
function Own.mayTake(q, k)
	if not q or Own.questSkipped(q) or questDone(q) then return false end
	if Compat().IsOnQuest(q) then return k ~= "onquest" end
	local sk = ns.CharState().skipped[guide.id]
	for _, e in ipairs(layoutOf(guide).accepts[q] or NONE) do
		if not (sk and (sk[e.s] or sk[e.key])) and Guides.Matches(e.step.only, player) and Guides.Matches(e.goal.only, player) then return true end
	end
	local w = Own.waitList()
	return w ~= nil and w[q] ~= nil
end

-- Step stored as skipped with its `when` gated on a level (`level>=N`,
-- `level>N`, every other predicate holding): its accepts wait for that level
-- (Own.noteWait), at least their quests' own.
function Own.waitsOf(step)
	local n
	for _, p in ipairs(step.when) do
		if p.k == "level" and not p.neg and (p.op == ">=" or p.op == ">") then
			local v = p.op == ">" and p.n + 1 or p.n
			if not n or v > n then n = v end
		elseif Own.predicateFails(step, p) then
			return
		end
	end
	if not n then return end
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" and Guides.Matches(goal.only, player) then Own.noteWait(goal, math.max(n, tonumber(goal.minLevel) or 0)) end
	end
end

-- Once per loaded guide, after the quest log can be read: store the
-- outcomes of steps 1..passed the route moved past before it could. True
-- when one was stored as skipped (Own.latchWhen).
Own.caughtUp = setmetatable({}, { __mode = "k" })
function Own.latchCaughtUp(passed)
	if not logReady or Own.caughtUp[guide] then return false end
	Own.caughtUp[guide] = true
	local stored = false
	for s = 1, passed do stored = Own.latchWhen(s) or stored end
	return stored
end

-- The player stands in a hearth's or flight's place: the zone or subzone
-- text is its area's name (`area`, C_Map.GetAreaInfo: both in the client's
-- language), else, for a goal the compiler gave no area, its location.
local function inPlace(goal)
	local C = Compat()
	local place = C.GetAreaName and C.GetAreaName(goal.area) or goal.location
	local zone, sub = C.GetZoneText()
	return same(zone, place) or same(sub, place)
end

-- Whether the player stands in a goto's place, by the subzone text: true or
-- false for a goto whose area (`area`, its label's) the client names, nil
-- for any other. A zone's name is never a goto's place: a label naming the
-- zone (the zone text) would put the player there anywhere in it.
function Own.inSubzone(goal)
	local C = Compat()
	local place = goal.area and C.GetAreaName and C.GetAreaName(goal.area)
	if not place then return nil end
	local zone, sub = C.GetZoneText()
	return same(sub, place) and not same(zone, place)
end

-- Discovered flight paths, CharState().flags.fp; recreated if lost.
local function fpTable()
	local flags = ns.CharState().flags
	if type(flags.fp) ~= "table" then flags.fp = {} end
	return flags.fp
end

-- A getfp's flight path is known: by its taxi node when the compiler gave
-- one (`node`, among the nodes Nav/Travel.lua records from the flight map in
-- CharState().flags.taxi), else by name: taxi node names read "Stormwind,
-- Elwynn"; guides say "Stormwind". Also a `taxi` predicate's (its `name`).
function Own.fpKnown(goal)
	if goal.node then
		local taxi = ns.CharState().flags.taxi
		return type(taxi) == "table" and taxi[goal.node] == true
	end
	local want = (goal.location or goal.name):lower()
	for name in pairs(fpTable()) do
		local n = name:lower()
		if n == want or n:match("^([^,]+)") == want then return true end
	end
	return false
end

local function manualFor(id, create)
	local all = ns.CharState().manual
	local m = all[id]
	if not m and create then
		m = {}
		all[id] = m
	end
	return m
end

local function skippedFor(id, create)
	local all = ns.CharState().skipped
	local s = all[id]
	if not s and create then
		s = {}
		all[id] = s
	end
	return s
end

local function isSkipped(s)
	local sk = skippedFor(guide.id)
	return sk and sk[s] and true or false
end

-- Mark step s of guide id as one the route passed, not the player (on), or
-- drop the mark (#4158): CharState().whenPassed[guideId][s] = true beside
-- its `skipped` mark. Own.latchWhen and Own.settlePending set it; a skip or
-- an unskip by the player drops it (Own.passedBy).
function Own.markPassed(id, s, on)
	local all = ns.CharState().whenPassed
	local t = all[id]
	if on then
		if not t then
			t = {}
			all[id] = t
		end
		t[s] = true
	elseif t then
		t[s] = nil
		if not next(t) then all[id] = nil end
	end
end

-- `along` steps (format 4; docs/GUIDE_FORMAT.md, "Along the way"): the route
-- passes over them (stepDone), and while the live step is past one, its open
-- goals are listed under it (Engine.GetAlong) until they are done or, with
-- `along = "<label>"`, until the live step reaches the step so labelled. A
-- quest whose work is still open there stays listed past the label (its
-- goals only) until that work is done: the labelled step is often the one
-- that hands it in (#797, #809), and "Turn in" alone hides what is left.
-- Per guide: { labels = { name -> step }, along = { step, ... } }.
Own.marks = setmetatable({}, { __mode = "k" })
function Own.marksOf()
	local m = Own.marks[guide]
	if not m then
		m = { labels = {}, along = {} }
		for s, st in ipairs(guide.steps) do
			if type(st.label) == "string" then m.labels[st.label] = s end
			if st.along then m.along[#m.along + 1] = s end
		end
		Own.marks[guide] = m
	end
	return m
end

-- Whether an along step's goal is held past its label: work for its quest
-- (not its accept, hand-in or a note) that applies, the quest in the log and
-- not ready to hand in. (On Own: the main chunk is at Lua's 200 locals.)
function Own.alongHeld(goal)
	if goal.quest == nil or goal.t == "accept" or goal.t == "turnin" or goal.t == "note" then return false end
	local C = Compat()
	return goalApplies(goal) and C.IsOnQuest(goal.quest) and not C.IsQuestReadyForTurnIn(goal.quest) or false
end

-- Step s is an along step behind the live step whose goals are listed: it
-- applies, the player did not skip it, and the live step has not reached the
-- step its `along` names. -> true (every goal), "held" (past the label: only
-- its Own.alongHeld goals, Own.alongShows) or false.
function Own.alongListed(s)
	local live = computed
	if not (guide and live) or type(s) ~= "number" or s >= live then return false end
	local step = guide.steps[s]
	if not (step and step.along) or isSkipped(s) or not stepApplies(step) then return false end
	if step.along ~= true then
		local stop = Own.marksOf().labels[step.along]
		if stop and live >= stop then
			for _, goal in ipairs(step.goals) do
				if Own.alongHeld(goal) then return "held" end
			end
			return false
		end
	end
	return true
end

-- Whether goal `goal` of along step s is listed now (Own.alongListed).
function Own.alongShows(s, goal)
	local listed = Own.alongListed(s)
	if listed == "held" then return Own.alongHeld(goal) end
	return listed and true or false
end

-- The listed along step holding `goal`, and its index there, or nil.
function Own.alongOf(goal)
	if not (guide and goal) then return nil end
	for _, s in ipairs(Own.marksOf().along) do
		if Own.alongListed(s) then
			for g, other in ipairs(guide.steps[s].goals) do
				if other == goal and Own.alongShows(s, other) then return s, g end
			end
		end
	end
	-- A pinned quest's (Own.pinGoals).
	if goal.quest and ns.CharState().pinnedQuests[goal.quest] then
		for _, e in ipairs(Own.pinGoals(goal.quest)) do
			if e[3] == goal then return e[1], e[2] end
		end
	end
	return nil
end

-- Quest q's work in listed along steps while it is not ready to hand in
-- (Own.alongHeld): { { step, goal index }, ... } in route order.
function Own.alongWork(q)
	local out = {}
	if not (guide and q) then return out end
	for _, s in ipairs(Own.marksOf().along) do
		if Own.alongListed(s) then
			for g, goal in ipairs(guide.steps[s].goals) do
				if goal.quest == q and Own.alongHeld(goal) then out[#out + 1] = { s, g } end
			end
		end
	end
	return out
end

-- An optional goal the player skipped: CharState().skipped[guideId]["s:g"]
-- (next to the step skips, which use the step number).
function Own.goalSkipped(s, g)
	local sk = ns.CharState().skipped[guide.id]
	return sk ~= nil and sk[Own.key(s, g)] and true or false
end

-- Prerequisites during play. An accept is unavailable before any visit
-- (unavailableFor, reason "pre") while it lacks a prerequisite the route no
-- longer brings: one of `preAll`, or of `pre` when none of those is done,
-- that is not done and that this guide does not still turn in (Own.coming).
-- A missing prerequisite the guide still turns in, before the accept or
-- (against lint's order) after it, is the route's own business or a gap in
-- the data: the accept keeps its place and its giver's window has the last
-- word. So is one this guide has only for other characters (Own.coming).
-- Returns the prerequisite that blocks (of `pre`, one the player holds
-- first: handing it in is what opens the accept), or nil.
function Own.preBlocked(a, depth)
	if not (guide and missingPre(a)) then return nil end
	if type(a.preAll) == "table" then
		for _, p in ipairs(a.preAll) do
			if not questDone(p) and not Own.coming(p, depth) then return p end
		end
	end
	local any = a.pre
	if type(any) == "table" and #any > 0 then
		for _, p in ipairs(any) do
			if questDone(p) or Own.coming(p, depth) then return nil end
		end
		return Own.heldOf(any) or any[1]
	end
	return nil
end

-- A breadcrumb of accept a (`crumbs`) the player holds (in the log, not
-- skipped) that this guide does not hand in (Own.coming), or nil: the game
-- holds the quest back until it is handed in, so the accept says "Hand in
-- ... first" and waits for that. One the guide still hands in is the route's
-- own business, as a prerequisite's is.
function Own.crumbHeld(a, depth)
	if not (guide and type(a.crumbs) == "table") then return nil end
	local C = Compat()
	for _, c in ipairs(a.crumbs) do
		if C.IsOnQuest(c) and not Own.questSkipped(c) and not Own.coming(c, depth) then return c end
	end
	return nil
end

-- The first quest of `pre` list `list` the player holds (in the log, not
-- skipped: Engine.SkipQuest), or nil: handing it in is what opens the accept.
function Own.heldOf(list)
	local C = Compat()
	for _, p in ipairs(list) do
		if C.IsOnQuest(p) and not Own.questSkipped(p) then return p end
	end
	return nil
end

-- Whether quest p is no missing prerequisite this guide can tell of: the
-- guide still turns it in (a turn-in of it, not optional, that applies to
-- the character, in a step the player has not skipped, not skipped or
-- ticked itself, and not unavailable down the chain of prerequisites), or
-- every goal of p in the guide is for other characters (`only`) and p is
-- not this character's (Own.notMine): another race's or class's version of
-- the chain, whose own the data does not list (Emphasis on Sacrifice names
-- the Human Lord Grayson Shadowbreaker, 7638, not the Dwarf's 7670). A p
-- the character can take, whose steps here are for other races only, is
-- one the route gives them elsewhere (Washed Ashore, 4681, for a Night Elf
-- in Darkshore, done in the Night Elf's own Darkshore guide before, #1442):
-- it is missing. One the guide does not turn in for the character that the
-- player holds (not skipped, Engine.SkipQuest) is coming only when a step of
-- the guide for the character stands at an NPC or object that takes it in
-- (Own.heldComing): another giver's version of a breadcrumb the guide takes
-- elsewhere, handed in at the same NPC (a Tauren Shaman's Call of Water from
-- Thunder Bluff, 1529, where the guide takes Orgrimmar's 1528, #1372) keeps
-- its follow-up open instead of "Requires Call of Water first" with Call of
-- Water in the log; one the route never takes the player to hand in (Washed
-- Ashore, 4681, held by a Night Elf whose Darkshore steps of it are for the
-- other races) leaves it "Hand in Washed Ashore to Gwennyth Bly'Leggonde
-- first" (unavailableText). So does one whose objectives are not done
-- (Own.heldUnfinished), wherever the route stands: its ender does not take
-- it yet, and the guide has none of its work (#1998: Young Crocolisk Skins,
-- 484, taken on an earlier guide and left unfinished, held Apprentice's
-- Duties' accept at James Halloran, who stands on the Wetlands route).
function Own.comingNow(p, depth)
	local state = ns.CharState()
	local skipped, manual = state.skipped[guide.id], state.manual[guide.id]
	local l = layoutOf(guide)
	local turnins, mine = l.turnins[p] or NONE, false
	for _, t in ipairs(turnins) do
		local tg = t.goal
		if stepApplies(t.step) and Guides.Matches(tg.only, player) then
			mine = true
			if not tg.optional and goalApplies(tg)
				and not (skipped and (skipped[t.s] or skipped[t.key])) and not (manual and manual[t.key])
				and not unavailableFor(tg, (depth or 0) + 1) then
				return true
			end
		end
	end
	if mine then return false end
	if Compat().IsOnQuest(p) and not Own.questSkipped(p) then
		if Own.heldUnfinished(p) then return false end
		-- A goal an update passed (Own.passAdded) is no stop on the way.
		return Own.heldComing(guide, p, function(t)
			return stepApplies(t.step) and Guides.Matches(t.goal.only, player) and not Own.gone(t.goal) and not (skipped and skipped[t.s])
		end)
	end
	local accepts = l.accepts[p] or NONE
	for _, t in ipairs(accepts) do
		if stepApplies(t.step) and Guides.Matches(t.goal.only, player) then return false end
	end
	-- Goals an update passed (Own.passAdded) are no other character's version.
	local others = false
	for _, list in ipairs({ turnins, accepts }) do
		for _, t in ipairs(list) do
			if not (Own.gone(t.step) or Own.gone(t.goal)) then others = true end
		end
	end
	return others and Own.notMine(p)
end

-- Own.comingNow, worked out once per quest and depth while a pass that reads
-- the same state throughout (Own.levelHold) keeps Own.comingSeen. Without it a
-- guide with prerequisite chains (a Lookup pick-up guide: Krol'dok Stronghold's
-- 30 steps) followed every chain again from each accept: ~2,900 calls and
-- 20-25 ms per evaluation, in the frame of each kill.
function Own.coming(p, depth)
	local seen = Own.comingSeen
	if not seen then return Own.comingNow(p, depth) end
	local byDepth = seen[depth or 0]
	if not byDepth then
		byDepth = {}
		seen[depth or 0] = byDepth
	end
	local v = byDepth[p]
	if v == nil then
		v = Own.comingNow(p, depth) and true or false
		byDepth[p] = v
	end
	return v
end

-- Whether held quest p has objectives the client lists, one of them not
-- finished, and is not ready to hand in. None listed (a breadcrumb, or the
-- client has not filled them in yet) is finished.
function Own.heldUnfinished(p)
	local C = Compat()
	if C.IsQuestReadyForTurnIn(p) then return false end
	for _, o in ipairs(C.GetQuestObjectives(p) or NONE) do
		if not o.finished then return true end
	end
	return false
end

-- Whether held quest p can be handed in on guide g's way: true when the
-- Codex cannot say who takes it in (none loaded, a quest it lacks, no ender
-- listed: the giver's window has the last word, as before), else when an
-- entry of g's layout at one of p's enders (layoutOf's `at`) passes
-- `fits(entry)` (a step the character can do).
function Own.heldComing(g, p, fits)
	local e = Own.endersOf(p)
	if not e then return true end
	local at = layoutOf(g).at
	for _, id in ipairs(e.npc or NONE) do
		for _, t in ipairs(at[id] or NONE) do
			if fits(t) then return true end
		end
	end
	for _, id in ipairs(e.object or NONE) do
		for _, t in ipairs(at[-id] or NONE) do
			if fits(t) then return true end
		end
	end
	return false
end

-- The Codex's enders of quest p ({ npc = { id, ... }, object = { id, ... } }),
-- or nil when it cannot tell.
function Own.endersOf(p)
	local X = ns.Codex
	local rec = X and X.Quest and X.Quest(p)
	local e = rec and rec["end"]
	if type(e) ~= "table" or #(e.npc or NONE) + #(e.object or NONE) == 0 then return nil end
	return e
end

-- Whether quest p is closed to the character by faction, race or class in
-- the quest data (the Codex, Lookup.QuestBlock); also true when that cannot
-- be told (no Codex, a quest it lacks), which keeps such a prerequisite to
-- the giver's window as before.
function Own.notMine(p)
	local X, Lk = ns.Codex, ns.Lookup
	local rec = X and X.Quest and Lk and Lk.QuestBlock and X.Quest(p)
	if not rec then return true end
	local why = Lk.QuestBlock(rec, player)
	return why == "faction" or why == "race" or why == "class"
end

-- The quest the player skipped that leaves out an accept missing
-- prerequisite p (unavailable, reason "pre"), or nil when the route simply
-- never brings p: p itself when the player skipped it (Engine.SkipQuest) or
-- skipped a step with its accept or turn-in (not a step with a `when`: a
-- failed condition is stored as a skip too), else what left p's accept out
-- down the chain (A skipped leaves out B, B leaves out C: C's is A).
-- -> quest[, step[, goal index]]. Step and goal skips belong to this guide.
-- A quest skip belongs to the character across guides (#4505).
function Own.skipRoot(p, depth)
	depth = depth or 0
	if depth > 8 or questDone(p) then return nil end
	if Own.questSkipped(p) then return p end
	local skipped = ns.CharState().skipped[guide.id]
	local l = layoutOf(guide)
	for _, list in ipairs({ l.turnins[p] or NONE, l.accepts[p] or NONE }) do
		for _, t in ipairs(list) do
			local stepSkip = skipped and skipped[t.s] == true and t.step.when == nil
			local goalSkip = skipped and skipped[t.key]
			if (stepSkip or goalSkip) and stepApplies(t.step) and Guides.Matches(t.goal.only, player) then
				if stepSkip then return p, t.s end
				return p, t.s, t.g
			end
		end
	end
	for _, t in ipairs(l.accepts[p] or NONE) do
		local u = unavailableFor(t.goal, depth + 1)
		if u and u.reason == "pre" and u.pre then
			local root, step, goal = Own.skipRoot(u.pre, depth + 1)
			if root then return root, step, goal end
		end
	end
	return nil
end

-- Every guide stands on its own (#1353; Fitz 2026-11-08, AGENTS.md). A
-- character who opens a leveling guide without the guides before it (a fresh
-- start at the guide's level, a skipped guide, or 0.3.5's new route order
-- for a 0.3.4 character) has accepts here whose prerequisites an EARLIER
-- guide of the route gives; the guide would pass them ("Requires X first",
-- Own.preBlocked). When a tab opens the guide (a route handoff, a reworked
-- tab following the log, and the saved tabs once the quest log is in), its
-- steps are planned for the character (Own.feederPlan): a feeder chain that
-- stays in the guide's own zones and costs little goes in, next to the
-- guide's own steps nearest it; every other accept that waits on an earlier
-- guide's quest is left out, with its goals, and a step left with no quest
-- goal goes too. An optional class chain (Own.optionalClass, #3925) is never
-- required: no feeder goes in for its accept, which is left out; a quest of
-- it the player holds is the chain under way and keeps its hand-in. Nothing
-- marks either in the guide window; the report names them (step.feeder,
-- guide.hidden).
Own.FEED_BACK = 8 -- guides back along the route
Own.FEED_LOCAL = 300 -- seconds a feeder chain may add to the guide's route
Own.FEED_OBJECTIVE = 90 -- seconds counted per objective goal (kill, collect, ...)
Own.feedTried = {} -- guide id -> true: planned this session

-- The guides leading to g (their `next` or route choice names it, back
-- FEED_BACK guides, the pack's leveling guides for the character) and their
-- goals for this character: { first = quest -> its nearest accept { id,
-- guide (title), title, d, s, pre, preAll }, goals = quest -> { { id, d, s,
-- step, goal }, ... } }, d the distance back (1: the guide just before).
-- Steps put in by an earlier plan are left out, and so are a dungeon's the
-- character skips (Own.dungeonMayHold). -> index, the guide ids read.
function Own.feederIndex(g)
	local idx, read = { first = {}, goals = {} }, {}
	local into = {}
	for _, h in ipairs(Guides.List()) do
		if h.pack == g.pack and (h.category == nil or h.category == "Leveling") and Guides.GuideMatches(h, player) then
			for _, to in ipairs(h.nextChoices or (h.next and { h.next }) or NONE) do
				into[to] = into[to] or {}
				into[to][#into[to] + 1] = h.id
			end
		end
	end
	local seen, frontier = { [g.id] = true }, { g.id }
	for d = 1, Own.FEED_BACK do
		local further = {}
		for _, id in ipairs(frontier) do
			for _, from in ipairs(into[id] or NONE) do
				local fg = not seen[from] and Guides.Get(from)
				if fg then
					seen[from] = true
					further[#further + 1] = from
					read[#read + 1] = from
					local fl = layoutOf(fg)
					local starters, tools = fl.starters, fl.tools
					for s, step in ipairs(fg.steps) do
						if not step.feeder and Guides.Matches(step.only, player) and Own.dungeonStepMayHold(step) then
							for _, goal in ipairs(step.goals) do
								-- The collect of an item that starts a quest goes with that quest's
								-- accept (#2494: Margol's Horn before The Horn of the Beast); the
								-- collect of an item a quest uses goes with its work (#4703: the
								-- Flame in a Bottle before Scarlet Diversions' tent), from the step
								-- whose `when` holds now: the giver's for a character without the
								-- quest, the crate's own (`when onquest`) for one who holds it; not
								-- for a character who already carries it (its `when !has` would hide
								-- the step, but filed here its cost would still count). Tied by the
								-- guide's `use` rows, not Own.collectFor: the feeder plan is laid out
								-- before the quest database may have loaded (layoutOf is cached).
								local starts, tool = starters[goal], tools[goal]
								if tool and (not Own.whenMayHold(step) or (Compat().GetItemCount(goal.item) or 0) >= (goal.count or 1)) then tool = nil end
								local q = goal.quest or (starts and starts.quest) or (tool and tool.quest)
								if q and Guides.Matches(goal.only, player) then
									local list = idx.goals[q]
									if not list then
										list = {}
										idx.goals[q] = list
									end
									list[#list + 1] = { id = from, d = d, s = s, step = step, goal = goal, starter = starts ~= nil }
									if goal.t == "accept" and not idx.first[q] then
										idx.first[q] = { id = from, guide = fg.title, title = goal.title, d = d, s = s, pre = goal.pre, preAll = goal.preAll }
									end
								end
							end
						end
					end
				end
			end
		end
		if #further == 0 then break end
		frontier = further
	end
	return idx, read
end

-- The chain that brings missing quest p: p's accept in a guide leading here,
-- and down its own missing prerequisites while such a guide takes them. A
-- prerequisite in the log is only handed in on the way ("turnin"). nil when
-- no guide leading here takes p (a gap of the route itself: the guide keeps
-- such an accept, "Requires X first"). `ok` false when the chain cannot be
-- done from the route (a quest further down no such guide takes) or the
-- player skipped one of its quests (Engine.SkipQuest, or a feeder step:
-- CharState().feedSkips; then `skipped`, and its accepts stay, "skipped"). -> { p, from = idx.first[p], ok, quests = { [q] = true | "turnin" }, deps = {},
-- path = { p, the quest p lacks, ... } (down to the deepest one the chain reached) }
function Own.feederChain(p, idx)
	local from = idx.first[p]
	if not from then return nil end
	local C, skips = Compat(), ns.CharState().feedSkips
	local ch = { p = p, from = from, ok = true, quests = {}, deps = {}, path = {} }
	local cur = p
	for _ = 1, 8 do
		if Own.questSkipped(cur) or (type(skips) == "table" and skips[cur]) then
			ch.ok, ch.skipped = false, true
			break
		end
		ch.path[#ch.path + 1] = cur
		if C.IsOnQuest(cur) then
			ch.quests[cur] = "turnin"
			break
		end
		local e = idx.first[cur]
		if not e then
			ch.ok = false
			break
		end
		ch.quests[cur] = true
		local m = missingPre(e)
		if not m then break end
		cur = m
	end
	return ch
end

-- The first located goal of a step (a travel point), or nil.
function Own.feedPoint(goals)
	for _, goal in ipairs(goals) do
		if goal.map and goal.x and goal.y then return goal end
	end
	return nil
end

-- Prove each located goal can be reached from its insertion gap, not just
-- from some visit before the dependent accept. Earlier shared visits can
-- keep later steps from using a stop the guide has already left.
function Own.feedGaps(pointAt, placedAt, steps, U)
	local last = 0
	for _, st in ipairs(steps) do
		local gap = placedAt[st.key]
		if gap then
			last = math.max(last, math.min(gap, U - 1))
		else
			if st.d == 0 then last = math.max(last, U - 1) end
			local pt = Own.feedPoint(st.goals)
			if pt then
				local best, nearest
				for j = last, U - 1 do
					local q = pointAt[math.max(1, j)]
					local d = q and ns.DirectTravelCost(pt, q)
					if d and (not best or d < best) then best, nearest = d, j end
				end
				if not nearest then return false end
				last = nearest
			end
		end
		st.gap = last
		-- A travel step may start at the flight master and end at the next
		-- step's camp. Either end of that routed leg can serve the feeder.
		local anchor, after = pointAt[math.max(1, last)], pointAt[math.min(last + 1, U)]
		for _, goal in ipairs(st.goals) do
			if goal.map and goal.x and goal.y and (not anchor or goal.map ~= anchor.map) and (not after or goal.map ~= after.map) then
				local d = anchor and ns.DirectTravelCost(goal, anchor)
				local arrival = after and ns.DirectTravelCost(goal, after)
				if arrival and (not d or arrival < d) then d = arrival end
				if not d or 2 * d > Own.FEED_LOCAL then return false end
			end
		end
	end
	return true
end

-- The extra route of `steps` ({ goals }, in order) for a guide whose own
-- steps stand at `own` (travel points), in seconds: each step's point is a
-- detour there and back from the nearest place the guide or the steps before
-- it already go (ns.DirectTravelCost: a straight run, never the route
-- planner; another continent costs an hour), plus FEED_OBJECTIVE per goal
-- other than an accept or a hand-in.
function Own.feedCost(own, steps)
	local near = {}
	for i, p in ipairs(own) do near[i] = p end
	local t = 0
	for _, st in ipairs(steps) do
		local pt = Own.feedPoint(st.goals)
		if pt then
			local best
			for _, q in ipairs(near) do
				local c = ns.DirectTravelCost(pt, q)
				if c and (not best or c < best) then best = c end
			end
			if not best then return nil end
			t = t + 2 * best
			near[#near + 1] = pt
		end
		for _, goal in ipairs(st.goals) do
			if goal.t ~= "accept" and goal.t ~= "turnin" then t = t + Own.FEED_OBJECTIVE end
		end
	end
	return t
end

-- Whether goal `goal` of step j of guide g is one an update passed for the
-- character (CharState().gone, Own.passAdded), by g's own step keys.
function Own.goneIn(g, j, goal)
	local all = ns.CharState().gone
	local mine = type(all) == "table" and all[g.id]
	if not mine then return false end
	local e = mine[Own.stepKeys(g)[j]]
	if e == true then return true end
	return type(e) == "table" and e[Own.goalId(goal)] == true
end

-- The steps of guide g an update passed, as a source of feeder steps for the
-- planner (Own.feederIndex's shape, distance 0, from g itself): every goal of
-- a quest whose accept it passed, so a quest ahead that needs one gets it back
-- on the way (Own.feederPlan), or drops out with what follows.
function Own.goneSource(g, idx)
	local all = ns.CharState().gone
	if not (type(all) == "table" and all[g.id]) then return end
	local passed = {}
	for j, step in ipairs(g.steps) do
		for _, goal in ipairs(step.goals) do
			if goal.t == "accept" and goal.quest and Own.goneIn(g, j, goal) and Guides.Matches(goal.only, player) then
				passed[goal.quest] = true
				-- This guide's own step, on the way, before an earlier guide's.
				idx.first[goal.quest] = { id = g.id, guide = g.title, title = goal.title, d = 0, s = j, pre = goal.pre, preAll = goal.preAll }
			end
		end
	end
	for j, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				if q and passed[q] and Guides.Matches(goal.only, player) then
					local list = idx.goals[q] or {}
					idx.goals[q] = list
					list[#list + 1] = { id = g.id, d = 0, s = j, step = step, goal = goal }
				end
			end
		end
	end
end

-- Whether a step's quest conditions (`when onquest`, `complete`, `turnedin`,
-- negated or not) can hold for the character now, for the planner, which
-- reads guides no tab shows: a step for those who carry a quest (Loch Modan's
-- hand-in of Expanding Horizons, `when onquest 97914`) is not the route of a
-- character without it, so it neither brings its quests nor asks for feeders
-- (#1353 upgrade). A dungeon's step (`when dungeon`, Own.dungeonMayHold) is the route only of a
-- character who may run it, its solo way (`when !dungeon`) only of one who
-- may skip it (Own.dungeonAnswer; Ask me: either): a skipped dungeon's
-- pick-ups (City of Dalaran's, after An Alarming Request) bring no feeder
-- into the solo route, and while dungeons in the route are held back none
-- does. Other conditions are taken to hold.
-- Whether `when dungeon` predicate p may hold for the character: its dungeon
-- not answered Skip (Run it, or Ask me), or for `!dungeon` not answered Run.
function Own.dungeonMayHold(p)
	local a = Own.dungeonAnswer(p.map)
	if p.neg then return a ~= true end
	return a ~= false
end

-- Whether every `when dungeon` predicate of `step` may hold (Own.dungeonMayHold):
-- a step of a dungeon the character skips is no place the route goes.
function Own.dungeonStepMayHold(step)
	for _, p in ipairs(step.when or NONE) do
		if p.k == "dungeon" and not Own.dungeonMayHold(p) then return false end
	end
	return true
end

function Own.whenMayHold(step)
	local C = Compat()
	for _, p in ipairs(step.when or NONE) do
		local qs = type(p.q) == "table" and p.q or (p.q and { p.q }) or NONE
		local ok
		if p.k == "dungeon" then
			if not Own.dungeonMayHold(p) then return false end
		elseif p.k == "onquest" then
			ok = false
			for _, q in ipairs(qs) do ok = ok or C.IsOnQuest(q) end
		elseif p.k == "complete" then
			ok = false
			for _, q in ipairs(qs) do ok = ok or (C.IsOnQuest(q) and C.IsQuestReadyForTurnIn(q)) end
		elseif p.k == "turnedin" then
			ok = true
			for _, q in ipairs(qs) do ok = ok and questDone(q) and true end
		end
		if ok ~= nil then
			if p.neg then ok = not ok end
			if not ok then return false end
		end
	end
	return true
end

-- Guide g's steps for the character, or nil when they are g's own. Each
-- accept of g that would be passed for a missing prerequisite (not taken,
-- not done, not skipped) is followed to the quest it lacks that g does not
-- bring itself (a prerequisite g takes but passes too is followed to the one
-- it lacks), then to that quest's chain in the guides leading here
-- (Own.feederChain; none: a gap of the route, left as it is). A chain goes
-- in when it opens an accept here that is not grey for the character, every
-- goal of its steps with a place is in one of g's own zones (the maps of its
-- steps), and done before the first accept it opens it adds at most
-- FEED_LOCAL to the route from where g and the feeder steps already in go
-- before that accept (Own.feedCost; the feeder quests themselves may be
-- grey); chains opening the most go first. Its steps (those of the guides
-- leading here holding its goals, with those goals only, in route order,
-- each titled as in its guide, with `feeder` = that guide's id and
-- `feederStep` = its step there) go after the step of g before that accept
-- nearest each, in order. The accepts of every other chain are left out,
-- with all of their quest's goals; a step that loses a goal that way and has
-- no quest goal left goes.
-- -> { steps, feeders (steps put in), hidden = { [quest] = { title, need,
-- needTitle, from (guide title) } }, cost, fromBase (g's step -> new step),
-- legs (g's step -> true where its baked leg still leads in), leftOut (new
-- step -> true where a step of g for the character went right before it, all
-- of its quests left out) }
function Own.feederPlan(g)
	local C = Compat()
	local level = player.level or 1
	local l = layoutOf(g)
	-- What an update passed behind the player (Own.passAdded) is not the
	-- guide's: a quest ahead needing it is planned for like one an earlier
	-- guide gives (its steps are a source, as the guides leading here).
	local function mine(t)
		return Guides.Matches(t.step.only, player) and Guides.Matches(t.goal.only, player) and Own.whenMayHold(t.step)
			and not Own.goneIn(g, t.s, t.goal)
	end
	local function acceptOf(p)
		for _, t in ipairs(l.accepts[p] or NONE) do
			if mine(t) then return t end
		end
		return nil
	end
	local function turnsIn(p)
		for _, t in ipairs(l.turnins[p] or NONE) do
			if mine(t) and not t.goal.optional then return true end
		end
		return false
	end
	-- As Own.preBlocked, for g whether or not a tab shows it.
	local blocker
	-- As Own.coming: p held (not skipped) is coming when g turns it in or
	-- stands at its ender (Own.heldComing, #1372); else a turn-in here brings
	-- p when g takes p itself and that accept is open (a turn-in of a quest
	-- neither held nor taken here is orphaned). A held p that is not coming
	-- is planned for as a chain of its own hand-in (Own.feederChain), and its
	-- follow-ups stay ("Hand in X first") when that cannot go in.
	local function coming(p, depth)
		if C.IsOnQuest(p) and not Own.questSkipped(p) then return turnsIn(p) or Own.heldComing(g, p, mine) end
		if not turnsIn(p) then
			-- Every goal of p here for other characters, p not this one's: another
			-- race's version of the chain (Own.coming, Own.notMine).
			-- (Goals an update passed are no version of anything: Own.goneIn.)
			if acceptOf(p) then return false end
			local others = false
			for _, list in ipairs({ l.turnins[p] or NONE, l.accepts[p] or NONE }) do
				for _, t in ipairs(list) do
					if not Own.goneIn(g, t.s, t.goal) then others = true end
				end
			end
			return others and Own.notMine(p)
		end
		local a = acceptOf(p)
		if not a then return false end
		if depth > 8 then return true end
		return blocker(a.goal, depth + 1) == nil
	end
	blocker = function(a, depth)
		if type(a.preAll) == "table" then
			for _, p in ipairs(a.preAll) do
				if not questDone(p) and not coming(p, depth) then return p end
			end
		end
		if type(a.pre) == "table" and #a.pre > 0 then
			for _, p in ipairs(a.pre) do
				if questDone(p) or coming(p, depth) then return nil end
			end
			return Own.heldOf(a.pre) or a.pre[1]
		end
		return nil
	end
	-- Every prerequisite accept a lacks that nothing here brings: each missing
	-- one of `preAll`, and of `pre` (none of them done or coming) the one the
	-- player holds (Own.heldOf), else its first.
	-- (Split Bone Necklace needs Bloody Bone Necklace and The Vile Reef: one
	-- chain alone opens nothing.)
	local function blockers(a)
		local out = {}
		if type(a.preAll) == "table" then
			for _, p in ipairs(a.preAll) do
				if not questDone(p) and not coming(p, 0) then out[#out + 1] = p end
			end
		end
		if type(a.pre) == "table" and #a.pre > 0 then
			local any = false
			for _, p in ipairs(a.pre) do
				if questDone(p) or coming(p, 0) then any = true break end
			end
			if not any then out[#out + 1] = Own.heldOf(a.pre) or a.pre[1] end
		end
		return out
	end
	local idx, read
	local chains, list, seen = {}, {}, {}
	for s, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) and Own.whenMayHold(step) then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				if goal.t == "accept" and q and not seen[q] and (goal.pre or goal.preAll) and Guides.Matches(goal.only, player)
					and not Own.goneIn(g, s, goal) then
					seen[q] = true
					local roots = not (C.IsOnQuest(q) or questDone(q) or Own.questSkipped(q)) and blockers(goal) or NONE
					-- One record for the accept, in the chain of each missing root: it
					-- opens only once every one of them is put in (else it is left out
					-- with any chain not put in; a root no guide gives keeps its line).
					-- An optional class chain's accept is never worth a feeder
					-- (Own.optionalClass, #3925): left out like a grey one.
					local d = #roots > 0 and { q = q, s = s, title = goal.title, whole = true,
						worth = not goal.optional and not (goal.qlvl and C.IsQuestTrivial(tonumber(goal.qlvl), level)) and not Own.optionalClass(q) } or nil
					for _, root in ipairs(roots) do
						-- Down to the quest the guide does not take itself (as before).
						local p = root
						for _ = 1, 8 do
							local a = p and acceptOf(p)
							if not a then break end
							p = blocker(a.goal, 0)
						end
						if p and not idx then
							idx, read = Own.feederIndex(g)
							Own.goneSource(g, idx)
						end
						local ch = false
						if p then
							ch = chains[p]
							if ch == nil then
								ch = Own.feederChain(p, idx) or false
								chains[p] = ch
								if ch then
									ch.order = #list + 1
									list[#list + 1] = ch
								end
							end
						end
						if ch then
							ch.deps[#ch.deps + 1] = d
							d.chains = d.chains or {}
							d.chains[#d.chains + 1] = ch
						else
							d.whole = false
						end
					end
				end
			end
		end
	end
	local function getIdx()
		if not idx then
			idx, read = Own.feederIndex(g)
			Own.goneSource(g, idx)
		end
		return idx
	end
	Own.workChains(g, chains, list, getIdx)
	Own.carryChains(g, chains, list, getIdx, acceptOf)
	if #list == 0 then
		for _, id in ipairs(read or NONE) do
			if not Engine.TabIds()[id] then Guides.Release(id) end
		end
		return nil
	end
	-- g's own places: each step's point (the last one before it for a step
	-- without one), and its zones; never a skipped dungeon's (Own.dungeonStepMayHold).
	local zones, pointAt, ptOf, at = {}, {}, {}, nil
	local goneAll = ns.CharState().gone
	local goneMine = type(goneAll) == "table" and goneAll[g.id] or nil
	local keysG = Own.stepKeys(g)
	for s, step in ipairs(g.steps) do
		-- A step an update passed is no place the guide goes (Own.passAdded).
		if Guides.Matches(step.only, player) and not (goneMine and goneMine[keysG[s]] == true) and Own.dungeonStepMayHold(step) then
			ptOf[s] = Own.feedPoint(step.goals)
			at = ptOf[s] or at
			for _, goal in ipairs(step.goals) do
				if goal.map then zones[goal.map] = true end
			end
		end
		pointAt[s] = at
	end
	-- The source steps holding goals of the quests in `set` (quest -> true |
	-- "turnin"), in route order, each with those goals in its own order.
	local function stepsOf(set)
		local byKey, out = {}, {}
		for q, how in pairs(set) do
			-- The quest's goals in the guide of its accept (another guide's copy
			-- of the accept left out), and its work and hand-in in the guides after.
			-- The collect of the item that starts it comes only with its accept.
			local first = idx.first[q]
			for _, e in ipairs(idx.goals[q] or NONE) do
				local take = e.goal.t ~= "accept" and not e.starter
				local fits = not first or e.id == first.id or (e.d < first.d and take)
				if fits and (how == true or (take and (how ~= "work" or e.goal.t ~= "turnin"))) then
					local k = e.id .. ":" .. e.s
					local st = byKey[k]
					if not st then
						st = { key = k, d = e.d, s = e.s, id = e.id, step = e.step, has = {} }
						byKey[k] = st
						out[#out + 1] = st
					end
					st.has[e.goal] = true
				end
			end
		end
		table.sort(out, function(a, b)
			if a.d ~= b.d then return a.d > b.d end
			return a.s < b.s
		end)
		for _, st in ipairs(out) do
			st.goals = {}
			for _, goal in ipairs(st.step.goals) do
				if st.has[goal] then st.goals[#st.goals + 1] = goal end
			end
		end
		return out
	end
	local function local_(steps)
		for _, st in ipairs(steps) do
			for _, goal in ipairs(st.goals) do
				if goal.map and not zones[goal.map] then return false end
			end
		end
		return true
	end
	local function opens(ch)
		local n = 0
		for _, d in ipairs(ch.deps) do
			if d.worth and d.whole then n = n + 1 end -- an accept another missing root holds opens nothing
		end
		return n
	end
	-- Chain by chain: its steps go in when they are local and, done before
	-- the first accept they open (U), cost at most FEED_LOCAL from where the
	-- guide and the steps already put in go before that (Own.feedCost). Each
	-- goes after the step of g before U nearest it, in order; a source step
	-- another chain put in already takes this chain's goals too.
	local gaps, placed, placedAt, cost
	local function place()
		gaps, placed, placedAt, cost = {}, {}, {}, 0
		for _, ch in ipairs(list) do ch.inserted = nil end
		table.sort(list, function(a, b)
			local na, nb = opens(a), opens(b)
			if na ~= nb then return na > nb end
			return a.order < b.order
		end)
		for _, ch in ipairs(list) do
			local mine = ch.ok and opens(ch) > 0 and stepsOf(ch.quests)
			if mine and local_(mine) then
				local U = #g.steps + 1
				for _, d in ipairs(ch.deps) do
					if d.s < U then U = d.s end
				end
				local near, fresh = {}, {}
				for s = 1, U - 1 do
					if ptOf[s] then near[#near + 1] = ptOf[s] end
				end
				for _, st in pairs(placed) do
					local pt = Own.feedPoint(st.goals)
					if pt then near[#near + 1] = pt end
				end
				-- Nothing placed before it: the guide's own place at that accept.
				if #near == 0 and pointAt[U] then near[1] = pointAt[U] end
				for _, st in ipairs(mine) do
					if not placed[st.key] then fresh[#fresh + 1] = st end
				end
				local c = Own.feedCost(near, fresh)
				if c and c <= Own.FEED_LOCAL and Own.feedGaps(pointAt, placedAt, mine, U) then
					cost, ch.inserted = cost + c, true
					local last, prev = 0, nil
					for _, st in ipairs(mine) do
						local p = placed[st.key]
						if p then
							for _, goal in ipairs(st.goals) do p.has[goal] = true end
							p.goals = {}
							for _, goal in ipairs(p.step.goals) do
								if p.has[goal] then p.goals[#p.goals + 1] = goal end
							end
							-- Another chain put this shared visit after our pickup. Request
							-- it here too; the first visit will do both chains' work.
							if placedAt[st.key] >= U then
								gaps[U - 1] = gaps[U - 1] or {}
								table.insert(gaps[U - 1], p)
								placedAt[st.key] = U - 1
							end
							if placedAt[st.key] > last then last = placedAt[st.key] end
						else
							local bestJ = math.max(last, st.gap)
							placed[st.key], placedAt[st.key] = st, bestJ
							gaps[bestJ] = gaps[bestJ] or {}
							table.insert(gaps[bestJ], st)
							p = st
							last = bestJ
						end
						if prev then
							p.before = p.before or {}
							p.before[#p.before + 1] = prev
						end
						prev = p
					end
				end
			end
		end
	end
	-- An accept opens only with the chain of every root it lacks put in: when
	-- one of them stayed out (too far, another zone), the chains put in for it
	-- open nothing (Split Bone Necklace: Bloody Bone Necklace's chain without
	-- The Vile Reef's). Placed again without such an accept until it holds.
	for _ = 1, #list + 1 do
		place()
		local again = false
		for _, ch in ipairs(list) do
			if ch.inserted then
				for _, d in ipairs(ch.deps) do
					if d.whole then
						for _, c in ipairs(d.chains or NONE) do
							if not c.inserted then d.whole, again = false, true break end
						end
					end
				end
			end
		end
		if not again then break end
	end
	-- Left out: the accepts of the chains not put in, with their quests' goals.
	-- (Kept on the way: what needed a step an update passed, `onWay`.)
	local hidden, drop, onWay = {}, {}, {}
	for _, ch in ipairs(list) do
		if ch.inserted and ch.from.id == g.id then
			for _, d in ipairs(ch.deps) do onWay[d.q] = ch.p end
		end
	end
	-- A chain the player skipped is theirs: its accepts stay, passed as
	-- "skipped" (Engine.SkipQuest), not left out. So do those waiting on a
	-- quest the player holds: "Hand in X first" says what to do. A waiting
	-- accept that could not go in (`carry`) leaves g as it is.
	-- What a left-out accept needs (the report's "hidden: needs X from Y", the
	-- window's "Requires X first"): the first quest down its chain that g does
	-- not accept itself (#3880: an accept an update passed read as "needs
	-- Mahren Skyseer from The Barrens & Stonetalon Mountains", where the
	-- character lacks guide 02's Cry of the Thunderhawk), with the
	-- guide leading here that takes it, else the guide g's `fresh` header names
	-- for it. Only a chain of g's own quests an update passed, with nothing
	-- missing before them, names that quest: the update's pass is the reason.
	local fresh = (g.base or g).fresh
	local function ownAccept(q)
		for _, t in ipairs(l.accepts[q] or NONE) do
			if Guides.Matches(t.step.only, player) and Guides.Matches(t.goal.only, player) then return true end
		end
		return false
	end
	local function needOf(ch)
		local path = ch.path or { ch.p }
		for i = 1, #path do
			local q = path[i]
			if not ownAccept(q) then
				local e = idx and idx.first[q]
				if e and e.id ~= g.id then return q, e.title, e.guide, e.id end
				for _, n in ipairs(type(fresh) == "table" and type(fresh.needs) == "table" and fresh.needs or NONE) do
					local fg = n == q and Guides.Get(fresh.from)
					if fg then
						local a = layoutOf(fg).accepts[q]
						if not Engine.TabIds()[fg.id] then Guides.Release(fg.id) end
						return q, a and a[1].goal.title or nil, fg.title, fg.id
					end
				end
				return q
			end
		end
		return ch.p, ch.from.title, ch.from.guide, ch.from.id
	end
	for _, ch in ipairs(list) do
		local need, needTitle, from, fromId
		if not ch.inserted and not ch.skipped and not ch.work and not ch.carry and ch.quests[ch.p] ~= "turnin" then
			need, needTitle, from, fromId = needOf(ch)
		end
		if need then
			for _, d in ipairs(ch.deps) do
				hidden[d.q] = { title = d.title, need = need, needTitle = needTitle, from = from, fromId = fromId }
				drop[d.q] = true
			end
		end
	end
	if next(placed) == nil and next(hidden) == nil then
		for _, id in ipairs(read or NONE) do
			if not Engine.TabIds()[id] then Guides.Release(id) end
		end
		return nil
	end
	local function feederStep(st)
		local goals = {}
		for i, goal in ipairs(st.goals) do
			local c = {}
			for k, v in pairs(goal) do c[k] = v end
			goals[i] = c
		end
		local src = st.step
		return { title = src.title, note = src.note, image = src.image, label = src.label, only = src.only,
			when = src.when, goals = goals, feeder = st.id, feederStep = st.s }
	end
	local steps, fromBase, legs, feeders, leftOut = {}, {}, {}, 0, {}
	local prevOwn = 0 -- g's step just before, when nothing came in between
	local function addStep(st)
		if st.emitted then return end
		st.emitted = true
		-- The first chain to reach a shared visit may have placed it before
		-- another chain's work. Bring just its prerequisites forward with it.
		for _, prev in ipairs(st.before or NONE) do addStep(prev) end
		steps[#steps + 1] = feederStep(st)
		feeders, prevOwn = feeders + 1, nil
	end
	local function add(list2)
		for _, st in ipairs(list2 or NONE) do addStep(st) end
	end
	add(gaps[0])
	local starters = l.starters
	for s, step in ipairs(g.steps) do
		local kept, lost, quests = {}, false, false
		for _, goal in ipairs(step.goals) do
			-- A quest left out goes with its goals, and with the item it starts from (#1531).
			local starts = starters[goal]
			if (goal.quest and drop[goal.quest]) or (starts and drop[starts.quest]) then
				lost = true
			else
				kept[#kept + 1] = goal
				if goal.quest then quests = true end
			end
		end
		if not (lost and not quests) then
			local st = step
			if lost then
				st = {}
				for k, v in pairs(step) do st[k] = v end
				st.goals = kept
			end
			steps[#steps + 1] = st
			fromBase[s] = #steps
			if prevOwn == s - 1 then legs[s] = true end
			prevOwn = s
		else
			prevOwn = nil
			-- A stop the character had here, gone with its quests: the walk to it
			-- may pass (Own.stopEmpty, #4013).
			if Guides.Matches(step.only, player) and Own.whenMayHold(step) then
				for _, goal in ipairs(step.goals) do
					if goal.t ~= "note" and Guides.Matches(goal.only, player) then
						leftOut[#steps + 1] = true
						break
					end
				end
			end
		end
		add(gaps[s])
	end
	for _, id in ipairs(read or NONE) do
		if not Engine.TabIds()[id] then Guides.Release(id) end
	end
	return { steps = steps, feeders = feeders, hidden = hidden, cost = cost, fromBase = fromBase, legs = legs, onWay = onWay, leftOut = leftOut }
end

-- A hand-in of a quest the player carries that g never works (no goal of g
-- has its objectives), with the quest not ready to hand in: its work is in an
-- earlier guide of the route, and a player who left it unfinished there had
-- only the hand-in (#2871: Fire Taboo at Rethiel with none of its flint;
-- #2792: Panther Mastery at Nesingwary's camp with no panthers; 72 more such
-- hand-ins in the leveling guides). Each is a chain of its own (`work`) for
-- Own.feederPlan: the work goals of that quest in the guides leading here,
-- placed before the hand-in under the feeder rules (g's own zones, at most
-- FEED_LOCAL), never its accept or that guide's hand-in. One that cannot go
-- in leaves g as it is. getIdx() -> the feeder index (Own.feederIndex).
function Own.workChains(g, chains, list, getIdx)
	local C = Compat()
	local worked, seen = {}, {}
	for _, step in ipairs(g.steps) do
		for _, goal in ipairs(step.goals) do
			if goal.quest and goal.t ~= "turnin" and goal.t ~= "accept" then worked[goal.quest] = true end
		end
	end
	for s, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) and Own.whenMayHold(step) then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				if goal.t == "turnin" and q and not goal.direct and not goal.optional and not worked[q] and not seen[q] and not chains[q]
					and Guides.Matches(goal.only, player) and not Own.goneIn(g, s, goal)
					and C.IsOnQuest(q) and not C.IsQuestReadyForTurnIn(q) and not Own.questSkipped(q) then
					seen[q] = true
					local idx = getIdx()
					local work = false
					for _, e in ipairs(idx.goals[q] or NONE) do
						if e.goal.t ~= "accept" and e.goal.t ~= "turnin" and not e.starter then
							work = true
							break
						end
					end
					if work then
						local ch = { p = q, from = idx.first[q] or { id = false }, ok = true, work = true, quests = { [q] = "work" },
							deps = { { q = q, s = s, title = goal.title, whole = true, worth = true } }, order = #list + 1 }
						chains[q] = ch
						list[#list + 1] = ch
					end
				end
			end
		end
	end
end

-- Accepts an earlier guide of the route passed for the character's level
-- (Own.waitList), not taken since. Each is a chain of its own (`carry`)
-- for Own.feederPlan: its accept in that guide, with the quest's goals in the
-- guides after it up to g (work the route passed while it waited), placed
-- under the feeder rules (g's own zones, at most FEED_LOCAL) before g's first
-- goal of the quest, where g passes nearest the giver. There it is g's like
-- its own accepts: taken on the way at the level, else passed and come back
-- for on the level-up. One that cannot go in leaves g as it is and waits on
-- for the guides after g. Never one g takes itself, a group quest the player
-- answered Skip, or any while the quest log has no room (Own.logRoom).
-- acceptOf(q) -> g's own accept of q for the character, or nil.
function Own.carryChains(g, chains, list, getIdx, acceptOf)
	local waits = Own.pruneWaits()
	if not waits or Own.logRoom() < 1 then return end
	local qs = {}
	for q in pairs(waits) do
		if not chains[q] and not acceptOf(q) then qs[#qs + 1] = q end
	end
	table.sort(qs)
	for _, q in ipairs(qs) do
		local idx = getIdx()
		local from = idx.first[q]
		local src
		for _, e in ipairs(from and from.id ~= g.id and idx.goals[q] or NONE) do
			if e.id == from.id and e.goal.t == "accept" then
				src = e
				break
			end
		end
		local open = src ~= nil
		for _, p in ipairs(src and src.step.when or NONE) do
			if p.k == "group" and not p.neg and Own.groupAnswer(p.q) == "skip" then open = false end
		end
		-- Closed for good since (a quest exclusive with it taken, its parent handed in): never offered again.
		local C = Compat()
		for _, by in ipairs(src and type(src.goal.closedBy) == "table" and src.goal.closedBy or NONE) do
			if C.IsOnQuest(by) or questDone(by) then open = false end
		end
		if src and tonumber(src.goal.parent) and questDone(tonumber(src.goal.parent)) then open = false end
		if open then
			local U = #g.steps + 1
			for s, step in ipairs(g.steps) do
				for _, goal in ipairs(step.goals) do
					if goal.quest == q and s < U then U = s end
				end
			end
			local d = { q = q, s = U, title = from.title, whole = true, worth = true }
			local ch = { p = q, from = from, ok = true, carry = true, quests = { [q] = true }, deps = { d }, order = #list + 1 }
			d.chains = { ch }
			chains[q] = ch
			list[#list + 1] = ch
		end
	end
end

-- Guide g with the plan's steps: a new guide table with g's fields (a fresh
-- table, so every per-guide cache starts over), `feeders` (steps put in),
-- `hidden`, `feedCost`, `fromBase`, `leftOut`, `base` = g, and g's baked legs
-- into the steps whose way in is unchanged.
function Own.rebuilt(g, plan)
	local g2 = {}
	for key, v in pairs(g) do
		if key ~= "steps" and key ~= "stepsSrc" and key ~= "legs" then g2[key] = v end
	end
	g2.steps, g2.feeders, g2.hidden, g2.feedCost, g2.fromBase, g2.base = plan.steps, plan.feeders, plan.hidden, plan.cost, plan.fromBase, g
	g2.onWay = next(plan.onWay) and plan.onWay or nil
	g2.leftOut = next(plan.leftOut) and plan.leftOut or nil
	local legs = rawget(g, "legs")
	if type(legs) ~= "table" then legs = Guides.Legs(g.id) end
	if type(legs) == "table" then
		local moved = {}
		for s, leg in pairs(legs) do
			if type(s) == "number" and plan.legs[s] and plan.fromBase[s] then moved[plan.fromBase[s]] = leg end
		end
		g2.legs = moved
	end
	return g2
end

-- Plan guide `id`'s steps for the character (Guides.Replace), once the quest
-- log can be read: once per session for a saved tab, and again (`again`)
-- each time a tab opens the guide afresh, so a quest done or skipped since
-- counts. Leveling guides only; always planned from the guide as registered
-- (`base`), which comes back when the plan changes nothing.
function Own.withFeeders(id, again)
	if (Own.feedTried[id] and not again) or not logReady or not ns.IsLoggedIn() then return end
	local g = Guides.Get(id)
	if not g or not (g.category == nil or g.category == "Leveling") then return end
	g = g.base or g
	Own.feedTried[id] = true
	if not player then refreshPlayer() end
	local plan = Own.feederPlan(g)
	if plan then
		Guides.Replace(id, Own.rebuilt(g, plan))
	elseif Guides.Get(id) ~= g then
		Guides.Replace(id, g)
	end
end

-- "s:g", built once per step and goal: check-offs and goal skips are looked
-- up for every goal on every evaluation.
Own.keys = {}
function Own.key(s, g)
	local row = Own.keys[s]
	if not row then
		row = {}
		Own.keys[s] = row
	end
	local k = row[g]
	if not k then
		k = s .. ":" .. g
		row[g] = k
	end
	return k
end

-- A Class guide this character cannot start yet: nothing of it played (no
-- step skipped, no goal ticked, none of its quests taken or done) and its
-- opening, the first step for this character with an accept or a `level`
-- goal, waits on them: a `level` goal above their level, or accepts none of
-- which they can take yet (level first, then a missing prerequisite). Such a
-- guide shows a notice instead of its steps, points nowhere and marks
-- nothing unavailable, and starts by itself once the gate opens (level-up,
-- turn-in). { step, level } or { step, pre, preTitles }, with the opening's
-- first accept as `giver`; else nil. Cached per evaluation.
Own.gateCache = setmetatable({}, { __mode = "k" })
function Own.startGate(g)
	if not (g and g.category == "Class" and player) then return nil end
	local level = player.level or 1
	local c = Own.gateCache[g]
	if c and c.gen == generation and c.level == level then return c.gate or nil end
	local gate = Own.findGate(g, level)
	Own.gateCache[g] = { gen = generation, level = level, gate = gate or false }
	return gate
end

-- Nothing of guide g played: no step skipped, no goal ticked, none of its
-- quests taken or done.
function Own.untouched(g)
	local s = ns.CharState()
	local sk, ticks = s.skipped[g.id], s.manual[g.id]
	if (type(sk) == "table" and next(sk)) or (type(ticks) == "table" and next(ticks)) then return false end
	local C = Compat()
	for _, step in ipairs(g.steps) do
		for _, goal in ipairs(step.goals) do
			local q = goal.quest
			if q and (C.IsOnQuest(q) or questDone(q)) then return false end
		end
	end
	return true
end

-- Another race's starting zone on the character's side (Guides.OtherStart),
-- per guide for the character's race and class.
Own.otherCache = setmetatable({}, { __mode = "k" })
function Own.otherStart(g)
	if not (g and player) then return false end
	local c = Own.otherCache[g]
	if not (c and c.race == player.race and c.class == player.class) then
		c = { race = player.race, class = player.class, v = Guides.OtherStart(g, player) }
		Own.otherCache[g] = c
	end
	return c.v
end

-- Such a guide the character has not reached: Polestar does not guide them
-- there (Fitz, 2026-10-30). While none of it is played (Own.untouched) and
-- the player is outside its zone, the guide window shows a notice instead of
-- its live step (Engine.AwayStart) and the arrow points nowhere; arriving
-- lifts it, and once a quest of it is taken it does not come back. Cached
-- per evaluation.
Own.awayCache = setmetatable({}, { __mode = "k" })
function Own.awayStart(g)
	if not (Own.otherStart(g) and type(g.zone) == "number") then return false end
	local c = Own.awayCache[g]
	if c and c.gen == generation then return c.v end
	local v = Compat().GetPlayerMapPosition() ~= g.zone and Own.untouched(g)
	Own.awayCache[g] = { gen = generation, v = v }
	return v
end

-- In such a guide, a quest the character can never take (the quest
-- database's race, class or faction: the Human class letters for a Night Elf
-- Warrior in Elwynn, Tauren-only Mulgore quests for a Troll, the Night Elf
-- druids' Body and Heart for a Skyborne druid) is not theirs, like another
-- class's goals. So is what only serves such quests: the flight, the walk and
-- the item use of a step whose quests are all barred (the Moonkin Stone step
-- sends a Skyborne druid to Auberdine to use Cenarion Moondust for a quest
-- they cannot take). A step with a quest the character can take keeps its
-- travel, and a goal that stands alone (a trainer, a flight path, a vendor)
-- stays. Without the quest database those goals stay.
Own.questCtx = {}
Own.SERVES = { goto = true, fly = true, use = true, enter = true, hearth = true, die = true, kill = true, collect = true, interact = true, talk = true, level = true, cast = true }
function Own.cannotTake(q)
	local Q = ns.QuestDB
	local r = Q and Q.IsLoaded() and Q.QuestRecord(q)
	if not r then return false end
	return not Q.IsEligible(r, Q.PlayerContext(player, Own.questCtx))
end
function Own.barred(goal)
	if not (guide and Own.otherStart(guide)) then return false end
	local q = goal.quest
	if q then return Own.cannotTake(q) end
	if not Own.SERVES[goal.t] then return false end
	local s = layoutOf(guide).stepOf[goal]
	local step = s and guide.steps[s]
	if not step then return false end
	local barred = false
	for _, g in ipairs(step.goals) do
		if g.quest and Guides.Matches(g.only, player) then
			if not Own.cannotTake(g.quest) then return false end
			barred = true
		end
	end
	return barred
end

function Own.findGate(g, level)
	if not Own.untouched(g) then return nil end
	local C = Compat()
	for i, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) then
			local opening, need, doable, acceptLevel, pre, giver = false, 0, false, nil, nil, nil
			for _, goal in ipairs(step.goals) do
				if Guides.Matches(goal.only, player) then
					if goal.t == "level" then
						opening = true
						if (goal.level or 0) > need then need = goal.level end
					elseif goal.t == "accept" then
						opening = true
						giver = giver or goal
						local lvl = tonumber(goal.minLevel)
						if lvl and level < lvl then
							if not acceptLevel or lvl < acceptLevel then acceptLevel = lvl end
						else
							local p = missingPre(goal)
							if p then
								pre = pre or { quest = p, titles = goal.preTitles }
							else
								local closed = false
								for _, by in ipairs(type(goal.closedBy) == "table" and goal.closedBy or NONE) do
									if C.IsOnQuest(by) or questDone(by) then closed = true end
								end
								if not closed then doable = true end
							end
						end
					end
				end
			end
			if opening then
				if not doable and acceptLevel and acceptLevel > need then need = acceptLevel end
				if need > level then return { step = i, level = need, giver = giver } end
				if not doable and pre then return { step = i, pre = pre.quest, preTitles = pre.titles, giver = giver } end
				return nil
			end
		end
	end
	return nil
end

local MANUAL = { talk = true, hearth = true, getfp = true, fly = true, train = true, vendor = true, task = true }

-- Whether the client can answer for a feature (Compat.Supports); a missing
-- API turns the goal into a manual check-off instead of a dead end.
local function supports(feature)
	local fn = Compat().Supports
	return fn and fn(feature) or false
end

-- How a craft goal is tracked: "skill" (untilSkill on a known skill line),
-- "count" (created item in bags) or "manual".
local function craftMode(goal)
	if goal.untilSkill and (goal.skillLine or goal.skill) and supports("skill") then return "skill" end
	if goal.item then return "count" end
	return "manual"
end

-- Profession `train` goals: skill line plus the rank to reach (1 Apprentice
-- .. 4 Artisan, a rank name, or the cap itself).
Own.RANK_CAPS = { 75, 150, 225, 300 }
Own.RANK_NAMES = { apprentice = 1, journeyman = 2, expert = 3, artisan = 4 }
local function rankCap(goal)
	local r = goal.rank
	if type(r) == "string" then r = Own.RANK_NAMES[r:lower()] or tonumber(r) end
	if type(r) ~= "number" then return nil end
	if r <= 4 then return Own.RANK_CAPS[r] end
	return r
end

local function isProfessionTrain(goal)
	return goal.t == "train" and (goal.skillLine or goal.skill) and rankCap(goal) and supports("skill")
end

local function isManual(goal)
	local t = goal.t
	if t == "train" and isProfessionTrain(goal) then return false end
	-- A quest `talk` is the quest's objective: its line decides (goalDone).
	if MANUAL[t] and not (t == "talk" and goal.quest) then return true end
	if (t == "kill" or t == "interact" or t == "use") and not goal.quest then return true end
	if t == "skill" then return not supports("skill") end
	if t == "learn" then return not supports("spell") end
	if t == "rep" then return not supports("faction") end
	if t == "buff" then return not supports("aura") end
	if t == "equip" then return not supports("equipment") end
	if t == "achieve" then return not supports("achievement") end
	if t == "craft" then return craftMode(goal) == "manual" end
	return false
end

---------------------------------------------------------------------------
-- Candidate goals: `candidates` lists every NPC that would do; the Engine
-- keeps those the character may use and picks the cheapest to reach. Picks
-- are redone on step start, zone change and landing (contextGen), never per
-- frame; CycleCandidate moves to the next-best. In a tab behind the one
-- shown they are ranked by distance alone (pickFor's `rough`), and in full
-- once that tab is the one shown.
---------------------------------------------------------------------------

local contextGen = 0
local picks = setmetatable({}, { __mode = "k" }) -- goal -> { list = { candidate, ... }, i, gen }

-- Ranking: candidates on the player's continent always come before others,
-- even when frames are missing and travel cannot be measured; candidates in a
-- zone far above the character (ZoneLevels) come after both. Within a
-- tier: travel cost. Only the PLANNED nearest by straight line get the travel
-- planner's estimate (a set can hold one vendor per town in the world): the
-- player's own trip from where they stand, the flights they know and the
-- Hearthstone or a teleport when it pays counted (#3661); the rest count their
-- straight-line running time. An unplaceable candidate counts
-- as right here when it is on the player's own map, else after every placed one.
-- A `train class` goal carries its step's zone (`zone`, a uiMapID): when that
-- map has a trainer of the character's class, the others come after all of
-- the zone's, wherever the player stands, unless one is within HOME_NEAR
-- yards of them (the trainers at the Skyborne camp below Thunder Bluff for a
-- step in Thunder Bluff). Before, the step's town lost to the trainer nearest
-- the player whenever the step came up away from it: a Shaman still in the
-- Barrens at Orgrimmar's training step was sent to the Valley of Trials
-- (#1357), and the Undercity's training step, current at Orgrimmar's
-- zeppelin tower, named Orgrimmar's trainers.
-- A class trainer the character has outgrown (Own.trainerTop: the highest
-- level it teaches, below the character's) comes after every other, for a
-- `train class` goal and the training reminder alike: the starting areas'
-- trainers teach to 6, and Goldshire's training step sent a level 12 Hunter
-- standing in Northshire to Tordrin Sternblade (#2477).
Own.UNMEASURED = 1e9
Own.PLANNED = 8
local RUN_SPEED = 7 -- yards per second, unmounted
Own.HOME_NEAR = 100
Own.OUTGROWN = 8 -- tiers an outgrown class trainer drops (after continent, zone level and the step's zone)
Own.trainerTop = {} -- class trainer npc -> the highest level it teaches, below the cap (ns.RegisterClassTrainerTops)
-- Farm spots (`collect … nearest`): seconds to farm the items still missing
-- there, and how many levels the spot's weakest mobs are above the player
-- (2 or more: too high, the route rule "never send a solo player at mobs 2+
-- levels above them"; Polestar 0.4.4, #3661).
Own.TOO_HIGH = 2
-- Gathering areas (`area <zone> "<name>" …`, docs/GUIDE_FORMAT.md "Gathering
-- areas": Mining, Herbalism, Skinning, Fishing's waters): candidates with `lap`
-- (the seconds a sweep takes) and `gain` (skill points, a `skill` goal) or
-- `yield` (the goal's items, a `collect` goal); `lvl` is the least character
-- level safe there (the builder's rule: no creature that can reach it more
-- than a level above the player, no elite by it). A goal whose candidates are
-- areas ranks them as farm spots, and never takes one whose `lvl` is above the
-- character's level, whatever else is left (Polestar 0.4.4: a level 3 Tauren
-- was sent on Mulgore's level 8 farming loop): with none at their level it has
-- no place, and the window says from which level one is safe (Own.farmView
-- `safeFrom`). An area candidate has `poly` (its outline).
function Own.isAreaGoal(goal)
	local c = goal.candidates and goal.candidates[1]
	return c ~= nil and c.poly ~= nil
end

-- An area candidate's `lvl`: the least character level safe there.
function Own.loopLevel(c)
	local l = c.lvl
	if type(l) == "table" then l = l[1] or l.min end
	return tonumber(l) or 1
end

-- What an area goal still needs: skill points to its `skill` target, or items. A paired gathering step's
-- skill goal (Own.areaMates) needs what all of them still need: its areas' `gain` is both skills' points a sweep.
function Own.loopNeed(goal)
	local C = Compat()
	if goal.t == "skill" then
		local function left(g)
			local rank = C.GetSkillRank and ((g.skillLine and C.GetSkillRank(g.skillLine)) or (g.skill and C.GetSkillRank(g.skill))) or 0
			return (tonumber(g.level) or 0) - rank
		end
		local mates = Own.areaMates(goal)
		if not mates then return left(goal) end
		local sum = 0
		for _, g in ipairs(mates) do sum = sum + math.max(0, left(g)) end
		return sum
	end
	return Own.needOf(goal) - (goal.item and C.GetItemCount(goal.item) or 0)
end

-- The skill line an area goal gathers with: a `skill` goal's own, a `collect` goal's `gather` one; its verb.
function Own.gatherLine(goal)
	if goal.t == "skill" then return goal.skillLine end
	return type(goal.gather) == "table" and goal.gather.skillLine or nil
end
Own.AREA_VERB = { [186] = "mine", [182] = "herb", [393] = "skin", [356] = "fish" }

-- A paired gathering step's skill goals (docs/GUIDE_FORMAT.md "Gathering areas": Mining and Herbalism in one sweep,
-- each `skill` goal with the same `candidates`), in step order, `goal` among them; nil for an area goal of its own.
-- The first is the lead: the pick is kept under its key (Own.areaKey) and the window and the arrow say its verb
-- (Own.areaVerb), so the step reads one way while either skill is still to go. Kept per goal.
Own.areaMateOf = setmetatable({}, { __mode = "k" })
function Own.areaMates(goal)
	local m = Own.areaMateOf[goal]
	if m ~= nil then return m or nil end
	m = false
	local list = goal.t == "skill" and goal.candidates
	for _, step in ipairs(list and guide and guide.steps or {}) do
		local mine, mates = false, {}
		for _, g in ipairs(step.goals or {}) do
			if g == goal then mine = true end
			if g.t == "skill" and g.candidates == list then mates[#mates + 1] = g end
		end
		if mine then
			if #mates > 1 then m = mates end
			break
		end
	end
	Own.areaMateOf[goal] = m
	return m or nil
end
function Own.areaVerb(goal)
	local mates = Own.areaMates(goal)
	return Own.AREA_VERB[Own.gatherLine(mates and mates[1] or goal) or 0] or "mine"
end

-- The player's rank in an area goal's profession (an area's `skill` asks it: a water where no fish get away).
function Own.gatherRank(goal)
	local C, line = Compat(), Own.gatherLine(goal)
	return C.GetSkillRank and ((line and C.GetSkillRank(line)) or (goal.skill and C.GetSkillRank(goal.skill))) or 0
end

local function farmSeconds(goal, c)
	local level = player.level or 1
	local lo, hi = level, level
	if type(c.lvl) == "table" then lo, hi = c.lvl[1] or c.lvl.min or level, c.lvl[2] or c.lvl.max or level end
	local gap = lo - level
	-- A loop or an area: laps (sweeps) to finish times its lap.
	if c.lap then
		local per = tonumber(goal.t == "skill" and c.gain or c.yield) or 0
		if per <= 0 then return Own.UNMEASURED, gap end
		local need = Own.loopNeed(goal)
		if need < 1 then need = 1 end
		return need / per * c.lap, gap
	end
	local mob = math.floor((lo + hi) / 2 + 0.5)
	local diff = mob - level
	local kpm
	if Compat().IsQuestTrivial(mob, level) then
		kpm = 2.5 -- grey
	elseif diff >= 1 then
		kpm = 1.0
	elseif diff >= -4 then
		kpm = 1.5
	else
		kpm = 2.0 -- green, not yet grey
	end
	kpm = kpm * math.min(1, (tonumber(c.spawns) or 8) / 8)
	local need = Own.needOf(goal) - (goal.item and Compat().GetItemCount(goal.item) or 0)
	if need < 1 then need = 1 end
	local rate = tonumber(c.rate) or 1
	if rate <= 0 or kpm <= 0 then return Own.UNMEASURED, gap end
	return need / (rate * kpm) * 60, gap
end

local function pickFor(goal)
	local p = picks[goal]
	-- A tab behind the one shown (Own.inBackground: evaluate's pass over the other tabs, the other-tab card, the map
	-- layers) ranks a goal's places by distance alone, without the route plans below (`rough`): nobody is shown its
	-- pick, and each zone change planned up to Own.PLANNED trips for every such goal of every tab (Fitz's 0.4.4.2
	-- probe: 50-200 ms a subzone with two Tailoring guides behind the leveling guide). Once its tab is the one shown,
	-- a rough pick is ranked again in full. A gathering area's ranking is its own (its way in, the area kept) and
	-- stays as it is.
	local rough = Own.inBackground() and not Own.isAreaGoal(goal)
	if p and p.gen == contextGen and (rough or not p.rough) then return p end
	local C = Compat()
	local here = ns.PlayerPoint()
	local hereCont = here and C.GetContinentMap and C.GetContinentMap(here.map)
	local hc, hx, hy
	if here then hc, hx, hy = C.MapToWorld(here.map, here.x, here.y, here.f) end
	local areaGoal = Own.isAreaGoal(goal)
	local farm = (goal.t == "collect" and not goal.quest) or areaGoal
	local zoneLevels = ns.Maps and ns.Maps.GetZoneLevels
	local list, tier, cost, extra, order, gap = {}, {}, {}, {}, {}, {}
	local reasonable = false
	local level, safeFrom, safeMap, skillFrom = player.level or 1, nil, nil, nil
	local rank = areaGoal and Own.gatherRank(goal) or 0
	for i, c in ipairs(goal.candidates) do
		local usable = Guides.CandidateMatches(c, player)
		-- Another race's starting area is never theirs (a level 3 Tauren must never be offered the Valley of Trials).
		if usable and areaGoal and not Own.starterHome(c, here, hc, hx, hy) then usable = false end
		if usable and areaGoal and Own.loopLevel(c) > level then
			local l = Own.loopLevel(c)
			if not safeFrom or l < safeFrom then safeFrom, safeMap = l, c.map end
			usable = false
		end
		-- An area asking a higher rank than the player's (a water where fish still get away) is none of theirs yet.
		local ask = areaGoal and tonumber(c.skill)
		if usable and ask and ask > rank then
			if not skillFrom or ask < skillFrom then skillFrom = ask end
			usable = false
		end
		-- An area only reached through zones well above the character is none of theirs (Own.tripSafe).
		if usable and areaGoal and not Own.tripSafe(c, here, hc, hx, hy) then usable = false end
		if usable then
			list[#list + 1] = c
			order[c] = i * 1e-6 -- stable among equals
			if farm then
				extra[c], gap[c] = farmSeconds(goal, c)
				if gap[c] < Own.TOO_HIGH then reasonable = true end
			else
				extra[c], gap[c] = 0, 0
			end
			local cc, cx, cy = C.MapToWorld(c.map, c.x, c.y, c.f)
			local line = hc and cc == hc and ((cx - hx) ^ 2 + (cy - hy) ^ 2) ^ 0.5 / RUN_SPEED or nil
			local cont = C.GetContinentMap and C.GetContinentMap(c.map)
			local same
			if hereCont and cont then
				same = hereCont == cont
			else
				same = line ~= nil
			end
			tier[c] = same and 0 or 1
			-- A zone whose mobs start more than 10 levels above the character
			-- (Mount Hyjal's vendors seen from Darkshore at 18) comes after
			-- every other choice, other continents included.
			local zoneMin = not farm and zoneLevels and zoneLevels(c.map)
			if zoneMin and zoneMin > (player.level or 1) + 10 then tier[c] = tier[c] + 2 end
			cost[c] = line or ((here and c.map == here.map) and 0 or Own.UNMEASURED)
		end
	end
	-- A capital's water (Own.CITY_WATERS) after every other water while an outdoor one is within CITY_TRIP seconds'
	-- straight run: the Barrens coast before Orgrimmar's canals.
	local cityLast = false
	if areaGoal and Own.gatherLine(goal) == 356 then
		for _, c in ipairs(list) do
			if not Own.CITY_WATERS[c.map] and cost[c] <= Own.CITY_TRIP then cityLast = true end
		end
		if cityLast then
			for _, c in ipairs(list) do
				if Own.CITY_WATERS[c.map] then tier[c] = tier[c] + Own.CITY_TIER end
			end
		end
	end
	-- `train class`: the step's zone first, unless a trainer stands by the
	-- player (cost: straight-line seconds here, before the planner's). A
	-- community pack's or an imported guide's goal goes to the nearest
	-- trainer instead (Guides.AnyTrainer).
	local home = not Guides.AnyTrainer[goal] and goal.zone
	if home then
		local has = false
		for _, c in ipairs(list) do
			if c.map == home then
				has = true
				break
			end
		end
		if has then
			for _, c in ipairs(list) do
				if c.map ~= home and cost[c] * RUN_SPEED > Own.HOME_NEAR then tier[c] = tier[c] + 4 end
			end
		end
	end
	-- A class trainer the character has outgrown (#2477): after every other one.
	if goal.t == "train" and goal.class then
		local level = player.level or 1
		for _, c in ipairs(list) do
			local top = c.npc and Own.trainerTop[c.npc]
			if top and top < level then tier[c] = tier[c] + Own.OUTGROWN end
		end
	end
	-- Farm spots whose mobs are too high go, unless nothing else is left:
	-- then the smallest level gap first.
	if farm and reasonable then
		local kept = {}
		for _, c in ipairs(list) do
			if gap[c] < Own.TOO_HIGH then kept[#kept + 1] = c end
		end
		list = kept
	end
	-- A starting area's own (Own.starterArea) is for a new character: past its safe level plus STARTER_BAND it goes
	-- while another area is left (a level 26 in Durotar was sent round the Valley of Trials' copper).
	if areaGoal then
		local other = false
		for _, c in ipairs(list) do
			if not Own.starterArea(c) or (player.level or 1) <= Own.loopLevel(c) + Own.STARTER_BAND then
				other = other or not Own.starterArea(c)
			end
		end
		if other then
			local kept = {}
			for _, c in ipairs(list) do
				if not Own.starterArea(c) or (player.level or 1) <= Own.loopLevel(c) + Own.STARTER_BAND then kept[#kept + 1] = c end
			end
			list = kept
		end
		-- One area of a place: of the areas of a name whose outlines hold each other's middle (the builder cuts a
		-- subzone again at a higher level when more of it opens there), the largest one safe for the character. Two
		-- places of one name apart both stay (a grown patch takes the name of the subzone most of its
		-- nodes are in, so the Valley of Trials' camp area and an area north of it can share one).
		local function samePlace(a, b)
			if a.map ~= b.map or a.area ~= b.area or a.near ~= b.near then return false end
			local wa, wb = Own.areaWorld(a), Own.areaWorld(b)
			if not (wa and wb) then return true end
			return select(4, Own.areaDistance(wa, wb.mx, wb.my)) or select(4, Own.areaDistance(wb, wa.mx, wa.my)) or false
		end
		local kept = {}
		for _, c in ipairs(list) do
			local placed = false
			for k, o in ipairs(kept) do
				if samePlace(c, o) then
					if (tonumber(c.count) or 0) > (tonumber(o.count) or 0) then kept[k] = c end
					placed = true
					break
				end
			end
			if not placed then kept[#kept + 1] = c end
		end
		list = kept
		Own.areaCompass(goal, list)
	end
	local function better(a, b)
		if tier[a] ~= tier[b] then return tier[a] < tier[b] end
		if not reasonable and gap[a] ~= gap[b] then return gap[a] < gap[b] end
		return cost[a] + extra[a] + order[a] < cost[b] + extra[b] + order[b]
	end
	table.sort(list, better)
	if here and not rough then
		for k = 1, math.min(Own.PLANNED, #list) do
			local c = list[k]
			-- From where the player stands: flights, boats, zeppelins, portals, the Hearthstone; kept for the next step that
			-- ranks the same places. A water to its best stand (Own.standFor), an area to the way in Guide me takes
			-- (Own.areaWay): the point the arrow leads to, so its minutes and its Guide me agree.
			local s
			if c.stands then s = ns.TravelCost(nil, Own.standFor(c, true) or c)
			elseif areaGoal and hc then s = select(5, Own.areaWay(goal, c, hc, hx, hy))
			else s = ns.TravelCost(nil, c, true) end
			if s then cost[c] = s end
		end
		table.sort(list, better)
	end
	-- An area on the player's own map comes first while it is competitive (within AREA_HOME of the best one's
	-- minutes): mining where they stand beats a ride for a little less time.
	if areaGoal and here and list[1] and list[1].map ~= here.map then
		local best = list[1]
		for k = 2, #list do
			local c = list[k]
			if c.map == here.map and tier[c] <= tier[best] and cost[c] + extra[c] <= (cost[best] + extra[best]) * (1 + Own.AREA_HOME) then
				table.remove(list, k)
				table.insert(list, 1, c)
				break
			end
		end
	end
	-- An area: the player's pick while it is still safe for them; else the one they stand in while it is close
	-- to the best (AREA_HERE_LEAD to take the lead, AREA_HERE_KEEP to keep it), then marked Best too while within
	-- AREA_HERE_LEAD (Own.areaKeep); a water they fish at always (the current water first: "Fish here"). A capital's
	-- water comes first only by their own pick while an outdoor one ranks first.
	local best1 = list[1]
	local on, why
	if areaGoal then on, why = Own.areaKeep(goal, list) end
	if on and cityLast and Own.CITY_WATERS[on.map] and not Own.sameArea(on, Own.areaPicked(goal)) then on = nil end
	local lead = on ~= nil and list[1] == on
	if on and list[1] ~= on then
		for k = 2, #list do
			if list[k] == on then
				local best = list[1]
				local tb = cost[best] + extra[best]
				if areaGoal and why == "here" and Own.gatherLine(goal) ~= 356 then
					local margin = Own.areaLead[goal] == on and Own.AREA_HERE_KEEP or Own.AREA_HERE_LEAD
					lead = extra[on] <= tb * (1 + margin)
					if extra[on] <= tb * (1 + Own.AREA_HERE_LEAD) then best1 = on end
				else
					lead = true
				end
				if lead then
					table.remove(list, k)
					table.insert(list, 1, on)
				end
				break
			end
		end
	end
	if areaGoal then Own.areaLead[goal] = why == "here" and lead and on or nil end
	p = { list = list, i = #list > 0 and 1 or 0, gen = contextGen, tier = tier, safeFrom = safeFrom, safeMap = safeMap, skillFrom = skillFrom, cost = cost, extra = extra, best = best1, rough = rough or nil }
	picks[goal] = p
	if areaGoal then Own.applyArea(goal, list[p.i]) end
	return p
end

-- The chosen candidate of a goal, or nil (no candidates, or none usable).
local function chosen(goal)
	if not goal.candidates then return nil end
	local p = pickFor(goal)
	return p.list[p.i]
end

-- A farm spot's numbers for the guide window (#3661): the kills and minutes
-- the items still missing take at the chosen spot (`rate`: items a looted
-- kill yields), how many levels its weakest mobs are above the player (nil at
-- or below), and the second choice: the next spot of the ranking on another
-- map, else the next one. A gathering area instead: `area` (the window lists
-- the areas, Engine.AreaChoices), its sweep in minutes, the sweeps and minutes
-- left; with none safe at the character's level, `safeFrom`: the level the
-- first one opens at (pickFor). Nil for no farm goal, no usable spot, or
-- nothing left to farm.
function Own.farmView(goal)
	if not goal.candidates then return nil end
	local area = Own.isAreaGoal(goal) or nil
	if not area and (goal.t ~= "collect" or goal.quest) then return nil end
	local p = pickFor(goal)
	local c = p.list[p.i]
	if not c then
		if area and p.safeFrom and Own.loopNeed(goal) >= 1 then return { area = true, safeFrom = p.safeFrom } end
		return nil
	end
	local need = area and Own.loopNeed(goal) or Own.needOf(goal) - (goal.item and Compat().GetItemCount(goal.item) or 0)
	if need < 1 then return nil end
	local secs, gap = farmSeconds(goal, c)
	local rate = tonumber(c.rate) or 1
	local n = #p.list
	local second, after
	for k = 1, n - 1 do
		local o = p.list[(p.i - 1 + k) % n + 1]
		after = after or o
		if o.map ~= c.map then
			second = o
			break
		end
	end
	second = second or after
	if area then
		local per = tonumber(goal.t == "skill" and c.gain or c.yield) or 0
		return {
			area = true,
			lap = math.max(1, math.floor(c.lap / 60 + 0.5)),
			laps = per > 0 and math.ceil(need / per) or nil,
			minutes = secs < Own.UNMEASURED and math.max(1, math.floor(secs / 60 + 0.5)) or nil,
			above = gap > 0 and gap or nil,
			second = second and { map = second.map, lvl = second.lvl } or nil,
		}
	end
	return {
		kills = rate > 0 and math.ceil(need / rate) or nil,
		minutes = secs < Own.UNMEASURED and math.max(1, math.floor(secs / 60 + 0.5)) or nil,
		above = gap > 0 and gap or nil,
		second = second and { npcName = second.npcName, map = second.map, lvl = second.lvl } or nil,
		-- A material's mob levels (`collect … gather levels a-b`) and whether the Auction House sells it
		-- (a `gather` goal is one it sells): the window's words for a farm too long to send a player on.
		levels = type(goal.gather) == "table" and goal.gather.min and goal.gather.max and { goal.gather.min, goal.gather.max } or nil,
		market = goal.gather ~= nil or nil,
	}
end

-- The NPC a goal is done with (the chosen candidate's, if any; the banker
-- for a material taken from the bank, none from the mail: Own.materialPlace),
-- named in the client's language where Polestar.Names has it.
local function npcOf(goal)
	local held = (goal.t == "auction" or goal.gather) and Own.materialPlace(goal)
	if held then return held.npc, held.npc and (ns.Names.Npc(held.npc) or held.name) or nil end
	local c = chosen(goal)
	local npc, name
	if c then npc, name = c.npc, c.npcName else npc, name = goal.npc, goal.npcName end
	return npc, name and (ns.Names.Npc(npc) or name)
end

---------------------------------------------------------------------------
-- Spawn areas: `spots` on a goal are the places its target (mobs, objects,
-- an NPC) spawns ({ x, y, r, n, alt } in the goal's map and frame, r in
-- yards). Distances are to an area's edge (0 inside). Re-picked by the
-- arrival poll while the waypoint's goal has spots. One table (Lua 5.1 caps
-- a chunk at 200 locals).
--
-- Camps: the spot nearest the player; another takes over only once it is
-- Spots.SWITCH yards nearer, so standing between two camps never flaps.
-- Area objectives (`spread`): the player searches spot by spot. A spot is
-- visited once the player has been within its arrival radius; the current
-- spot stays while the player is within LEAVE yards of it, then the nearest
-- spot not visited for FORGET seconds takes over (all visited: the one
-- visited longest ago), so a circuit forms. CycleSpot moves on by hand (or
-- to a given spot); a spot picked that way holds until reached.
-- Dwell (Fitz, 2026-11-09: the arrow cycles a step's places by itself): a
-- camp or searched spot the player has stood in for Spots.DWELL seconds
-- (moving at most Spots.STILL yards), out of combat and with no progress on
-- its goal, and with no fight or progress on its ground in the last FORGET
-- seconds (Own.dwelt, Own.workedNear), is left (Spots.left, for FORGET
-- seconds): the arrow moves on to the nearest place not left (repick
-- "dwell"), never back to one left while another is open; with every place
-- left, the one left longest ago. Work at a left place later brings it back,
-- and ground worked lately counts as visited unless the player is on it. A step's other field
-- goals measure without left places (Own.fieldDistance), so a goal whose
-- places are all left gives way to the nearest other one.
-- Alternatives (`alt`): other places the target spawns. The automatic picks
-- above never choose one; moving on by hand walks them too, so every place
-- is reachable, and one picked that way holds like any other current spot.
-- Levels (`lvl`: the highest level of the mobs spawning in a kill or collect
-- goal's spot, #827; else the goal's `lvl`, the one most of its spots share): while
-- the goal has a spot whose mobs are at most Spots.ABOVE levels above the
-- player, the automatic picks leave the higher ones as they leave
-- alternatives (a level-12 player searching the Harvester Gyrostabilizer's
-- fields meets the Golems and Watchers, not the Reapers); with none at the
-- player's level, every spot counts as before.
-- Exact points (#1944: every spot `r` 0, the compiler's for an object's
-- spawns or a mob at a few fixed places; Spots.exact): searched as an area
-- objective's spots, but a point is done once checked: reaching it (within
-- the arrival radius) moves the arrow on at once, with no LEAVE hold, to the
-- nearest point not checked lately (the one the player stands at is
-- checked), and only checking counts (no work nearby does: another trap may
-- stand ten yards on).
---------------------------------------------------------------------------

local Spots = {
	SWITCH = 40, -- yards
	LEAVE = 4, -- yards past the arrival radius
	FORGET = 300, -- seconds a visited spot is skipped
	ABOVE = 1, -- levels above the player a spot's mobs may be
	DWELL = 7, -- seconds in a place with no progress before the arrow moves on
	STILL = 10, -- yards the player may move while a dwell is counted
	chosen = setmetatable({}, { __mode = "k" }), -- goal -> chosen spot
	pinned = setmetatable({}, { __mode = "k" }), -- goal -> spot picked by hand, until reached
	seen = setmetatable({}, { __mode = "k" }), -- spot -> GetTime() of the last visit
	left = setmetatable({}, { __mode = "k" }), -- spot (or a point goal) -> GetTime() it was left after a dwell
	stay = setmetatable({}, { __mode = "k" }), -- goal -> { place, since, sign }: the dwell being counted
	work = {}, -- the last WORK_KEEP places the player fought or made progress at: { c, x, y, t } (Spots.noteWork)
	WORK_KEEP = 16,
	WORK_SAME = 20, -- yards: a fight this close to the last one updates it
	SETTLE = 5, -- seconds after a fight or progress the automatic picks hold
	lastWork = -1e9, -- GetTime() of the last work noted (none yet: long ago)
	world = setmetatable({}, { __mode = "k" }), -- spot -> { c, wx, wy } | false
	points = setmetatable({}, { __mode = "k" }), -- spot list -> whether its spots are exact points (Spots.exact)
}

-- Gathering areas (Polestar 0.4.4, Fitz: "areas, not circuits"). A starting area's own (`starter`) is offered up
-- to its safe level plus STARTER_BAND (pickFor). An area on the player's own map comes first while it takes at
-- most 1 + AREA_HOME times the best one's minutes. The player is in an area while the client says they are in its
-- subzone (its `aid`: Fitz, 0.4.4, "the region IS the game's subzone"), or for open ground (`near`, or an area with
-- no subzone) within AREA_NEAR yards of its outline (the spread of its nodes); out of it again only AREA_BORDER yards
-- past where they last were in it (no flapping at the border). Outside, the arrow leads into it the fastest way
-- (Own.areaEntry), looked for again each AREA_ENTRY_MOVE yards the player moves; inside it rests. Mined out: with
-- the spawns its markers show inside it (Own.areaSpawnsOf: the merged spawn data, ns.NodeData), AREA_COVER of them
-- passed within the minimap's tracking reach since its respawn time (Own.areaChecked) and nothing gathered there for
-- AREA_QUIET seconds ("every spawn passed" was out of reach on a carpet of 140); without spawn data,
-- nothing gathered for the area's respawn times AREA_IDLE seconds (AREA_IDLE_MIN to AREA_IDLE_MAX; the builder's
-- `respawn`, else AREA_RESPAWN's). The window offers the next area; that holds until something is gathered there
-- again or another area is picked.
Own.STARTER_BAND, Own.AREA_HOME = 5, 0.5
-- The area the player stands in ("you're here") comes first while its time (the gathering alone: they are in it) is
-- within AREA_HERE_LEAD of the best one's (travel plus gathering), and once first it stays first until it falls
-- AREA_HERE_KEEP behind (no flipping mid-sweep as the skill rises). A pick of the player's own always
-- comes first (Own.areaKeep), and so does the water a fisher stands at (the current water first).
Own.AREA_HERE_LEAD, Own.AREA_HERE_KEEP = 0.10, 0.25
Own.areaLead = setmetatable({}, { __mode = "k" }) -- goal -> the area it stands in that leads its list
-- The starting zones by race (UnitRace's race file, Guides.NormRace): a `starter` area there is only for its races,
-- whatever their faction's `only` says (the builder marks every area of a starting zone `starter`). Skyborne leave
-- Zephras Isle for the Night Elves' and the Tauren's homes (classrewards' `starts`), their side's `only` picking one:
-- a second home ("second"), its starter areas theirs only once they are in that zone or within SECOND_HOME yards of
-- the area on its continent (a low Skyborne is never sent across the sea; Zephras Isle's own areas,
-- else the "No safe … yet" line). A starting zone not listed keeps its `only`.
Own.STARTER_ZONES = {
	[1429] = { human = true }, [1426] = { dwarf = true, gnome = true }, [1438] = { nightelf = true, skyborne = "second" },
	[1411] = { orc = true, troll = true }, [1412] = { tauren = true, skyborne = "second" }, [1420] = { undead = true },
	[2521] = { skyborne = true },
}
Own.SECOND_HOME = 1000
-- The starting valleys by subzone (an area's `aid`, AreaTable): an area there is a starting area's own whatever level
-- the builder gave it. The builder marks `starter` only up to level 5, and a cut of the Valley of Trials or Shadowglen
-- whose veins ask level 6 or 7 came without it: a level 16 at the Crossroads was offered the Valley of Trials first.
Own.STARTER_SUBZONES = {
	[9] = true, -- Northshire Valley
	[132] = true, -- Coldridge Valley
	[154] = true, -- Deathknell
	[188] = true, -- Shadowglen
	[220] = true, -- Red Cloud Mesa
	[363] = true, -- Valley of Trials
}
-- Whether an area is a starting area's own: the builder's `starter`, or in a starting valley.
function Own.starterArea(c)
	return c.starter == true or (c.aid ~= nil and Own.STARTER_SUBZONES[c.aid] == true)
end
-- here: the player's point (ns.PlayerPoint); hc, hx, hy: their world position.
function Own.starterHome(c, here, hc, hx, hy)
	local races = Own.starterArea(c) and Own.STARTER_ZONES[c.map]
	if not races then return true end
	local home = races[Guides.NormRace(player.race)]
	if home ~= "second" then return home == true end
	if here and here.map == c.map then return true end
	local w = Own.areaWorld(c)
	return (w and hc == w.c and hx and (w.mx - hx) ^ 2 + (w.my - hy) ^ 2 <= Own.SECOND_HOME ^ 2) or false
end
Own.AREA_BORDER, Own.AREA_ENTRY_MOVE, Own.AREA_INSET, Own.AREA_NEAR = 15, 150, 8, 150
Own.AREA_IDLE, Own.AREA_IDLE_MIN, Own.AREA_IDLE_MAX = 0.6, 150, 420
Own.AREA_COVER, Own.AREA_QUIET, Own.AREA_TRACK = 0.7, 180, 200
Own.AREA_RESPAWN = { [186] = 300, [182] = 300, [393] = 300, [356] = 300 }
-- Fishing waters (never "Near Orgrimmar · you're here" on the zeppelin tower with the arrow resting in the city):
-- open shore (`near`, or a water named after its zone) is "here" only within FISH_SHORE yards of a corner of its
-- outline (its stands and pools drawn round) or a spawn of its pools, at the water, never AREA_NEAR yards off. A
-- capital's water (CITY_WATERS: the canals, the lakes in the cities) comes after every other water while an
-- outdoor one is within CITY_TRIP seconds' straight run (players level on the coasts, oases and rivers outside).
Own.FISH_SHORE, Own.CITY_TRIP, Own.CITY_TIER = 40, 600, 8
-- A water with fishing stands (the builder's `stands`): the player is at it within FISH_STAND yards of one; the arrow
-- leads to the one of the STAND_PLANNED nearest that the planner reaches first.
Own.FISH_STAND, Own.STAND_PLANNED = 20, 4
Own.CITY_WATERS = { [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true, [1458] = true }
-- Whether the trip to an area is safe for the character (Polestar 0.4.4: a level 3 Tauren on Red Cloud Mesa was
-- sent to Durotar's loop across the Barrens, 10.3k yd through creatures of 10-20): every zone the straight way
-- from the player to the area's middle crosses (Nav's walking maps, Nav.danger.ZoneAt, every TRIP_STEP
-- yards) other than the player's and the area's own starts at most TRIP_ABOVE levels above the character (its
-- danger floor, Maps.GetZoneLevels); or, when it does not, the walks to and from a flight do: from the player to
-- the flight master they know nearest them, and from the one they know nearest the area to it (a level 30 orc at
-- Freewind Post flies to Splintertree for Ashenvale's Felfire Hill; the straight way crosses Dustwallow Marsh). A
-- flight master not known yet never counts (a new Tauren has no flight to Orgrimmar). Without the walking maps: an
-- area on another map than the player's must lie in a zone that starts at most TRIP_ABOVE above them. True for an
-- area on the player's own map; one on another continent (a boat or a zeppelin away) is ranked after the player's
-- continent's as before; a starting area's own (`starter`) there is never offered (a level 3 Tauren whose Red Cloud
-- Mesa was mined out was sent by zeppelin to Deathknell).
Own.TRIP_STEP, Own.TRIP_ABOVE = 150, 2
function Own.tripSafe(c, here, hc, hx, hy)
	if not here or c.map == here.map then return true end
	local level, M = player.level or 1, ns.Maps
	local function low(map)
		if not (M and M.GetZoneLevels) then return nil end
		local min, _, danger = M.GetZoneLevels(map)
		return danger or min
	end
	local cc, cx, cy = Compat().MapToWorld(c.map, c.x, c.y, c.f)
	if not (cc and hc and cc == hc) then return not (Own.starterArea(c) and cc and hc) end
	-- The zone at a world point: the walking maps' (Nav.danger.ZoneAt), else the client's continent map's
	-- (C_Map.GetMapInfoAtPosition); nil when neither says.
	local C = Compat()
	local D = ns.Nav and ns.Nav.danger
	local cont = C.GetContinentMap and C.GetContinentMap(here.map)
	local function zoneAt(wx, wy)
		local z = D and D.ZoneAt and D.ZoneAt(hc, wx, wy)
		if z then return z end
		if not (cont and C.WorldToMap and C_Map and C_Map.GetMapInfoAtPosition) then return nil end
		local x, y = C.WorldToMap(hc, wx, wy, cont)
		local info = x and C_Map.GetMapInfoAtPosition(cont, x / 100, y / 100)
		return info and info.mapID ~= cont and info.mapID or nil
	end
	-- A straight walk: "bad" through a zone too far above, "ok", or nil when no zone along it is known.
	local function walk(ax, ay, bx, by)
		local steps = math.max(1, math.ceil(((bx - ax) ^ 2 + (by - ay) ^ 2) ^ 0.5 / Own.TRIP_STEP))
		local seen = false
		for k = 1, steps - 1 do
			local t = k / steps
			local zone = zoneAt(ax + (bx - ax) * t, ay + (by - ay) * t)
			seen = seen or zone ~= nil
			if zone and zone ~= here.map and zone ~= c.map then
				local lo = low(zone)
				if lo and lo > level + Own.TRIP_ABOVE then return "bad" end
			end
		end
		return seen and "ok" or nil
	end
	local way = walk(hx, hy, cx, cy)
	if way == "bad" then
		local N = ns.Nav
		local fa = N and N.NearestKnownFlight and N.NearestKnownFlight(hc, hx, hy)
		local fb = fa and N.NearestKnownFlight(hc, cx, cy)
		return fb ~= nil and fb ~= fa and walk(hx, hy, fa.wx, fa.wy) ~= "bad" and walk(fb.wx, fb.wy, cx, cy) ~= "bad"
	end
	-- Nothing to tell the zones by: the area's own zone must suit the character.
	if not way then
		local lo = low(c.map)
		return not lo or lo <= level + Own.TRIP_ABOVE
	end
	return true
end

-- An area candidate's outline in world yards, read once: { c (continent), pts = { wx1, wy1, wx2, wy2, … },
-- mx, my (its middle) }, or nil when its corners do not lie on one continent.
Own.areaWorlds = setmetatable({}, { __mode = "k" })
function Own.areaWorld(c)
	local w = Own.areaWorlds[c]
	if w ~= nil then return w or nil end
	local C = Compat()
	if not (type(c.poly) == "string" and C.MapToWorld) then return nil end
	local pts, cont, sx, sy = {}, nil, 0, 0
	for x, y in c.poly:gmatch("(-?[%d%.]+),(-?[%d%.]+)") do
		local wc, wx, wy = C.MapToWorld(c.map, tonumber(x), tonumber(y), c.f)
		if not wc then return nil end -- not resolvable yet: again later
		if cont and wc ~= cont then
			pts = nil
			break
		end
		cont, pts[#pts + 1], pts[#pts + 2], sx, sy = wc, wx, wy, sx + wx, sy + wy
	end
	w = pts and #pts >= 6 and { c = cont, pts = pts, mx = sx * 2 / #pts, my = sy * 2 / #pts } or false
	Own.areaWorlds[c] = w
	return w or nil
end

-- Yards from a world point to an outline (0 inside), the nearest point of its edge, and whether it is inside.
function Own.areaDistance(w, px, py)
	local pts = w.pts
	local n, inside, best, bx, by = #pts, false, math.huge, nil, nil
	local j = n - 1
	for i = 1, n, 2 do
		local ax, ay, qx, qy = pts[i], pts[i + 1], pts[j], pts[j + 1]
		if (ay > py) ~= (qy > py) and px < (qx - ax) * (py - ay) / (qy - ay) + ax then inside = not inside end
		local dx, dy = qx - ax, qy - ay
		local l2 = dx * dx + dy * dy
		local t = l2 > 0 and math.max(0, math.min(1, ((px - ax) * dx + (py - ay) * dy) / l2)) or 0
		local ex, ey = ax + t * dx, ay + t * dy
		local d = ((px - ex) ^ 2 + (py - ey) ^ 2) ^ 0.5
		if d < best then best, bx, by = d, ex, ey end
		j = i
	end
	return inside and 0 or best, bx, by, inside
end

-- What area c of goal shows as spawn markers (Nav/Nodes.lua KindsOf): its own `nodes` kinds, else its beasts, else the
-- item the goal gathers (Fishing: every pool).
function Own.areaWant(goal, c)
	local want = { line = Own.gatherLine(goal) }
	if want.line == 393 then
		local out = {}
		for npc, n in tostring(c.beasts or ""):gmatch("(%d+):(%d+)") do out[#out + 1] = { npc = tonumber(npc), count = tonumber(n) } end
		want.beasts = out
		return want
	end
	local kinds = {}
	for name in tostring(c.nodes or ""):gmatch("[^,]+") do kinds[#kinds + 1] = name end
	if kinds[1] then
		want.kinds = kinds
	elseif goal.t == "collect" and goal.item then
		want.items = { goal.item }
	end
	return want
end

-- The spawns the markers show inside area c's outline (Nav.nodes.SpawnsIn over the merged spawn data): { n, x, y,
-- seen = { [i] = GetTime() the player last passed within the tracking reach } }, read once per area; nil while the data
-- or its maps' frames are not there yet (the builder's `count` stands in, Own.areaCount).
Own.areaSpawns = setmetatable({}, { __mode = "k" })
function Own.areaSpawnsOf(goal, c)
	local s = Own.areaSpawns[c]
	if s then return s end
	local N, w = ns.Nav and ns.Nav.nodes, Own.areaWorld(c)
	s = N and N.SpawnsIn and w and N.SpawnsIn(Own.areaWant(goal, c), w)
	if not (s and s.n > 0) then return nil end
	s.seen = {}
	Own.areaSpawns[c] = s
	return s
end

-- How many spawns area c shows (its markers inside its outline), else the builder's `count`.
-- Where an area's veins are: its spawns (Own.areaSpawnsOf) with AREA_CLUSTER others within AREA_CLUSTER_YARDS yards,
-- else (a thin area) every spawn, as { wx1, wy1, wx2, wy2, … }; nil without spawn data. Read once per area.
Own.AREA_CLUSTER, Own.AREA_CLUSTER_YARDS = 3, 60
function Own.areaClusters(goal, c)
	local s = Own.areaSpawnsOf(goal, c)
	if not s then return nil end
	if s.dense then return s.dense end
	local r2, out = Own.AREA_CLUSTER_YARDS ^ 2, {}
	for i = 1, s.n do
		local n = 0
		for j = 1, s.n do
			if j ~= i and (s.x[j] - s.x[i]) ^ 2 + (s.y[j] - s.y[i]) ^ 2 <= r2 then
				n = n + 1
				if n >= Own.AREA_CLUSTER then break end
			end
		end
		if n >= Own.AREA_CLUSTER then
			out[#out + 1] = s.x[i]
			out[#out + 1] = s.y[i]
		end
	end
	if #out == 0 then
		for i = 1, s.n do
			out[#out + 1] = s.x[i]
			out[#out + 1] = s.y[i]
		end
	end
	s.dense = out
	return out
end

-- Whether the player (px, py) is within AREA_CLUSTER_YARDS of one of area c's spawns (its veins, inside its outline):
-- there they gather, whatever subzone the client names (an area may reach into another's subzone).
function Own.atAreaVeins(goal, c, px, py)
	local s = Own.areaSpawnsOf(goal, c)
	if not s then return false end
	local r2 = Own.AREA_CLUSTER_YARDS ^ 2
	for i = 1, s.n do
		if (s.x[i] - px) ^ 2 + (s.y[i] - py) ^ 2 <= r2 then return true end
	end
	return false
end

function Own.areaCount(goal, c)
	local s = Own.areaSpawnsOf(goal, c)
	return s and s.n or tonumber(c.count)
end

-- Marks area c's spawns within the tracking reach of the player (pc, px, py) as passed now, and says whether the
-- player has looked over the area: AREA_COVER of its spawns passed within the reach in the last respawn time, or the
-- area's own sweep (`lap`) when that is longer (a pass older counts no more: the node may be up again:
-- Jangolode Mine and Jaguero Isle take 15-20 minutes to sweep, longer than a node's respawn). The reach is the
-- minimap's own (Pins.MinimapView, where Find Minerals and Find Herbs show their dots), else AREA_TRACK yards. True
-- without spawn data (the idle time alone decides then).
function Own.areaChecked(goal, c, pc, px, py, now)
	local s = Own.areaSpawnsOf(goal, c)
	local w = Own.areaWorld(c)
	if not (s and w) then return true end
	local P = ns.Pins
	local reach = P and P.MinimapView and P.MinimapView() or Own.AREA_TRACK
	local respawn = tonumber(c.respawn) or Own.AREA_RESPAWN[Own.gatherLine(goal) or 0] or 300
	local r2, back, passed = reach ^ 2, math.max(respawn, tonumber(c.lap) or 0), 0
	for i = 1, s.n do
		if pc == w.c and (s.x[i] - px) ^ 2 + (s.y[i] - py) ^ 2 <= r2 then s.seen[i] = now end
		local t = s.seen[i]
		if t and now - t <= back then passed = passed + 1 end
	end
	return passed >= s.n * Own.AREA_COVER
end

Own.areaOn = setmetatable({}, { __mode = "k" }) -- goal -> its current area
Own.areaIn = setmetatable({}, { __mode = "k" }) -- goal -> the area the player stands in (AREA_BORDER hysteresis)
Own.areaTried = setmetatable({}, { __mode = "k" }) -- goal -> the other area it stands in that it was re-ranked for
Own.areaEnter = setmetatable({}, { __mode = "k" }) -- goal -> GetTime() the player came into it
Own.areaGather = setmetatable({}, { __mode = "k" }) -- goal -> GetTime() of the last gather there
Own.areaLastNeed = setmetatable({}, { __mode = "k" }) -- goal -> its need when last looked at
Own.areaOut = setmetatable({}, { __mode = "k" }) -- goal -> the area it found mined out
Own.areaEntries = setmetatable({}, { __mode = "k" }) -- goal -> the way into its area, where from
Own.areaSeen = setmetatable({}, { __mode = "k" }) -- goal -> { c, px, py }: where the player was last in that area

-- Whether the client puts the player in area c's subzone (its `aid`, in the player's language), or in a smaller
-- subzone lying in it: standing inside its outline (the spread of its own nodes) while the client names a subzone
-- that is none of the goal's other areas (in Camp Narache, inside Red Cloud Mesa, the arrow asked for 45
-- yards more). The AreaTable cannot say which subzone lies in which: Camp Narache, Northshire Abbey and Burning
-- Blade Coven are the zone's children as Red Cloud Mesa, Northshire Valley and the Valley of Trials are.
function Own.inAreaSubzone(goal, c, px, py)
	local C = Compat()
	local place = c.aid and C.GetAreaName and C.GetAreaName(c.aid)
	if not place then return false end
	local _, sub = C.GetZoneText()
	if same(sub, place) then return true end
	local w = px and Own.areaWorld(c)
	if not (w and select(4, Own.areaDistance(w, px, py))) then return false end
	for _, o in ipairs(goal and goal.candidates or {}) do
		local name = o ~= c and o.aid and C.GetAreaName(o.aid)
		if name and same(sub, name) then return false end
	end
	return true
end

-- Whether area c is named after its zone itself (no subzone under its nodes: open zones, the capitals): the client
-- never reports the zone's name as a subzone, so such an area is entered as open ground is.
function Own.areaZoneNamed(c)
	local C = Compat()
	local place = c.aid and C.GetAreaName and C.GetAreaName(c.aid)
	local zone = c.map and C.GetMapName and C.GetMapName(c.map)
	return place ~= nil and zone ~= nil and same(place, zone)
end

-- Whether the player (pc, px, py) is in area c of goal: in its subzone or one lying in it (an area with `aid`, not
-- `near`, not named after its zone: Own.inAreaSubzone), or for open ground and a zone-named area within AREA_NEAR
-- yards of its outline (a water: at its shore, Own.atShore); while they were in it already (Own.areaIn), until
-- AREA_BORDER yards past where they last were in it.
function Own.areaInside(goal, c, pc, px, py)
	local w = Own.areaWorld(c)
	if not (w and pc == w.c) then return false end
	local now
	-- A water with fishing stands: at it only at a stand (the water's edge), whatever the client calls the spot.
	if c.stands then
		now = Own.atStand(c, pc, px, py)
	elseif c.aid and not c.near and not Own.areaZoneNamed(c) then
		now = Own.inAreaSubzone(goal, c, px, py) or (Own.gatherLine(goal) ~= 356 and Own.atAreaVeins(goal, c, px, py))
	elseif Own.gatherLine(goal) == 356 then
		now = Own.atShore(c, w, pc, px, py)
	else
		now = Own.areaDistance(w, px, py) <= Own.AREA_NEAR
	end
	local seen = Own.areaSeen[goal]
	if now then
		if seen and seen.c == c then
			seen.px, seen.py = px, py
		else
			Own.areaSeen[goal] = { c = c, px = px, py = py }
		end
		return true
	end
	return Own.areaIn[goal] == c and seen ~= nil and seen.c == c and (px - seen.px) ^ 2 + (py - seen.py) ^ 2 <= Own.AREA_BORDER ^ 2
end

-- Whether the player stands at open-shore water c (its world outline w): inside the outline (its stands and pools
-- drawn round), or within FISH_SHORE yards of a corner of it or of a spawn of its pools (`nodes`, Nav/Nodes.lua):
-- at the water, never the AREA_NEAR yards open ground allows (the zeppelin tower by Orgrimmar's canals).
function Own.atShore(c, w, pc, px, py)
	local d = Own.areaDistance(w, px, py)
	if d == 0 then return true end
	if d > Own.AREA_NEAR then return false end
	local pts, r2 = w.pts, Own.FISH_SHORE * Own.FISH_SHORE
	for i = 1, #pts, 2 do
		if (pts[i] - px) ^ 2 + (pts[i + 1] - py) ^ 2 <= r2 then return true end
	end
	local N = ns.Nodes
	return c.nodes ~= nil and N ~= nil and N.Near ~= nil and N.Near(c.nodes, pc, px, py, Own.FISH_SHORE) or false
end

-- A water's fishing stands (its `stands`: land at its shore within cast range, the builder's), as world points
-- { c, wx, wy, map, x, y, f }; nil while the client cannot place them yet.
Own.areaStandPts = setmetatable({}, { __mode = "k" })
function Own.areaStands(c)
	local s = Own.areaStandPts[c]
	if s ~= nil then return s or nil end
	if type(c.stands) ~= "string" then return nil end
	local C = Compat()
	s = {}
	for x, y in c.stands:gmatch("(-?[%d%.]+),(-?[%d%.]+)") do
		local wc, wx, wy = C.MapToWorld(c.map, tonumber(x), tonumber(y), c.f)
		if not wc then return nil end
		s[#s + 1] = { c = wc, wx = wx, wy = wy, map = c.map, x = tonumber(x), y = tonumber(y), f = c.f }
	end
	Own.areaStandPts[c] = s[1] and s or false
	return s[1] and s or nil
end

-- Whether the player stands at one of water c's fishing stands (within FISH_STAND yards): at the water's edge, where
-- the line reaches the fish.
function Own.atStand(c, pc, px, py)
	local r2 = Own.FISH_STAND * Own.FISH_STAND
	for _, s in ipairs(Own.areaStands(c) or {}) do
		if s.c == pc and (s.wx - px) ^ 2 + (s.wy - py) ^ 2 <= r2 then return true end
	end
	return false
end

-- The stand of water c the arrow leads to: of the STAND_PLANNED nearest the player in a straight line, the one the
-- travel planner reaches first (`planned`: ns.TravelCost) or the nearest. Kept per water while the player moves less
-- than AREA_ENTRY_MOVE yards. -> the stand (map, x, y, f), or nil
Own.standPick = setmetatable({}, { __mode = "k" })
function Own.standFor(c, planned)
	local list = Own.areaStands(c)
	if not list then return nil end
	local ok, pc, px, py = pcall(Compat().GetPlayerWorldPosition)
	if not (ok and pc) then return list[1] end
	local k = Own.standPick[c]
	if k and k.pc == pc and k.planned == (planned and true or false) and (px - k.px) ^ 2 + (py - k.py) ^ 2 < Own.AREA_ENTRY_MOVE ^ 2 then return k.s end
	local near = {}
	for _, s in ipairs(list) do
		near[#near + 1] = { s = s, d = s.c == pc and (s.wx - px) ^ 2 + (s.wy - py) ^ 2 or math.huge }
	end
	table.sort(near, function(a, b) return a.d < b.d end)
	local best, cost = near[1].s, nil
	if planned then
		for i = 1, math.min(Own.STAND_PLANNED, #near) do
			local q = near[i].s
			local t = ns.TravelCost(nil, q)
			if t and (not cost or t < cost) then best, cost = q, t end
		end
	end
	Own.standPick[c] = { pc = pc, px = px, py = py, planned = planned and true or false, s = best }
	return best
end

-- The area a goal's pick chose (pickFor): its current area. The way into it is looked for again.
function Own.applyArea(goal, c)
	if Own.areaOn[goal] == c then return end
	Own.areaOn[goal] = c
	Own.areaEntries[goal] = nil
	Own.areaChanged()
end

-- The player's pick of an area (Engine.PickArea), kept per character, guide and step (CharState `areaPicks`):
-- { map, area, near } by name, so a rebuilt guide keeps it. Its key: the guide's id, step and goal index; a paired
-- gathering step's goals share their lead's (Own.areaMates), one pick for both skills.
Own.goalPlaces = setmetatable({}, { __mode = "k" }) -- goal -> "guide#step#goal"
function Own.areaKey(goal)
	local k = Own.goalPlaces[goal]
	if k then return k end
	if not guide then return nil end
	local mates = Own.areaMates(goal)
	if mates and mates[1] ~= goal then
		k = Own.areaKey(mates[1])
		Own.goalPlaces[goal] = k
		return k
	end
	for s, step in ipairs(guide.steps) do
		for g, gg in ipairs(step.goals or {}) do
			if gg == goal then
				k = guide.id .. "#" .. s .. "#" .. g
				Own.goalPlaces[goal] = k
				return k
			end
		end
	end
	return nil
end
function Own.areaPicked(goal)
	local k = Own.areaKey(goal)
	local all = k and ns.CharState().areaPicks
	return all and all[k] or nil
end
function Own.setAreaPick(goal, c)
	local k = Own.areaKey(goal)
	if not k then return end
	local st = ns.CharState()
	st.areaPicks = st.areaPicks or {}
	st.areaPicks[k] = c and { map = c.map, area = c.area, near = c.near or nil, x = c.x, y = c.y, f = c.f } or nil
end
-- Whether area c is the one a pick record names: its map, name and `near`, and (two places of one name: pickFor
-- keeps both) the picked area's middle inside c's outline; a pick saved without its middle goes by the name.
function Own.sameArea(c, rec)
	if not (rec ~= nil and c.map == rec.map and c.area == rec.area and (c.near or nil) == (rec.near or nil)) then return false end
	if not rec.x or (c.x == rec.x and c.y == rec.y) then return true end
	local w = Own.areaWorld(c)
	local pc, px, py = Compat().MapToWorld(rec.map, rec.x, rec.y, rec.f)
	if not (w and pc == w.c) then return true end
	return select(4, Own.areaDistance(w, px, py)) or false
end

-- The area pickFor keeps first among the usable `list`: the player's pick while it is still usable (safe for
-- their level, a safe trip, not a starter area they have outgrown), else forgotten; else the one they stand in
-- (the one the arrow rests in, else any of them: Red Cloud Mesa while they are there, a water they fish at), which
-- pickFor puts first only while it is close to the best (Own.AREA_HERE_LEAD). -> the area, "pick" | "here"; nil
function Own.areaKeep(goal, list)
	local pick = Own.areaPicked(goal)
	if pick then
		for _, c in ipairs(list) do
			if Own.sameArea(c, pick) then return c, "pick" end
		end
		Own.setAreaPick(goal, nil)
	end
	local inside = Own.areaIn[goal]
	for _, c in ipairs(list) do
		if c == inside then return c, "here" end
	end
	local h = Own.areaHere(goal, list)
	if h then return h, "here" end
	return nil
end

-- The first area of `list` the player stands in now (Own.areaInside), or nil.
function Own.areaHere(goal, list)
	local ok, pc, px, py = pcall(Compat().GetPlayerWorldPosition)
	if not (ok and pc) then return nil end
	for _, c in ipairs(list) do
		if Own.areaInside(goal, c, pc, px, py) then return c end
	end
	return nil
end

-- The seconds with nothing gathered inside an area after which it counts as mined out.
function Own.areaIdle(goal, c)
	local r = tonumber(c.respawn) or Own.AREA_RESPAWN[Own.gatherLine(goal) or 0] or 300
	return math.max(Own.AREA_IDLE_MIN, math.min(Own.AREA_IDLE_MAX, r * Own.AREA_IDLE))
end

-- Where the arrow leads for area c of goal: inside it, its middle (the arrow rests: Nav.Sample); outside on its
-- continent, the fastest way in by the travel planner's costs (ns.TravelCost): walking to the nearest point of its
-- edge (AREA_INSET yards in), or flying or sailing to a flight master, dock or zeppelin tower inside it (Nav's
-- Nav.AreaLandings), so a landing there is an arrival; on another continent, its middle (the planner rides there
-- and the way in is looked for on arrival). Looked for again each AREA_ENTRY_MOVE yards. -> map, x, y, f
function Own.areaEntry(goal, c)
	local C = Compat()
	local w = Own.areaWorld(c)
	local pc, px, py = C.GetPlayerWorldPosition()
	if not (w and pc) then return c.map, c.x, c.y, c.f end
	local inside = pc == w.c and Own.areaInside(goal, c, pc, px, py)
	local e = Own.areaEntries[goal]
	if e and e.c == c and e.pc == pc and e.inside == inside and ((inside and not c.stands) or (px - e.px) ^ 2 + (py - e.py) ^ 2 < Own.AREA_ENTRY_MOVE ^ 2) then return e.map, e.x, e.y, e.f end
	local map, x, y, f = c.map, c.x, c.y, c.f
	-- A water with fishing stands: the arrow leads to a stand (the planner's best outside, the nearest inside), never
	-- the outline's middle or edge.
	local stand = c.stands and Own.standFor(c, not inside)
	if stand then
		Own.areaEntries[goal] = { c = c, pc = pc, px = px, py = py, inside = inside, map = stand.map, x = stand.x, y = stand.y, f = stand.f }
		return stand.map, stand.x, stand.y, stand.f
	end
	if not inside then map, x, y, f = Own.areaWay(goal, c, pc, px, py) end
	Own.areaEntries[goal] = { c = c, pc = pc, px = px, py = py, inside = inside, map = map, x = x, y = y, f = f }
	return map, x, y, f
end

-- The way into area c of goal from the player (pc, px, py) by the travel planner (ns.TravelCost: walks, flights,
-- boats, zeppelins, portals, the Hearthstone and teleports), and its seconds: on their continent the cheapest of the
-- AREA_WAYS nearest clusters of the area's own spawns (Own.areaClusters: where its veins are) and its landings
-- (Nav.AreaLandings); without spawn data, the nearest point of its edge (AREA_INSET yards in); on another continent,
-- its middle. Guide me leads there (Own.areaEntry) and the window's minutes are its seconds (pickFor), so the two never
-- disagree. An outline's edge can lie in empty ground (an area grown from patches apart): the arrow never leads there
-- while the area's spawns are known. -> map, x, y, f, seconds (nil when the planner cannot say)
Own.AREA_WAYS = 3
function Own.areaWay(goal, c, pc, px, py)
	local C = Compat()
	local w = Own.areaWorld(c)
	if not (w and pc == w.c) then return c.map, c.x, c.y, c.f, ns.TravelCost(nil, c) end
	local best, cost
	local function try(wx, wy)
		local mx, my = C.WorldToMap(w.c, wx, wy, c.map)
		if not mx then return end
		local q = { map = c.map, x = mx, y = my }
		local s = ns.TravelCost(nil, q)
		if s and (not cost or s < cost) then best, cost = q, s end
	end
	local spots = Own.gatherLine(goal) ~= 356 and Own.areaClusters(goal, c) or nil
	if spots then
		-- The nearest few by the straight line, priced by the planner.
		local near = {}
		for i = 1, #spots, 2 do
			local d = (spots[i] - px) ^ 2 + (spots[i + 1] - py) ^ 2
			local k = #near + 1
			while k > 1 and near[k - 1].d > d do
				near[k] = near[k - 1]
				k = k - 1
			end
			near[k] = { d = d, x = spots[i], y = spots[i + 1] }
			near[Own.AREA_WAYS + 1] = nil
		end
		for _, q in ipairs(near) do try(q.x, q.y) end
	else
		local _, bx, by = Own.areaDistance(w, px, py)
		local dx, dy = w.mx - bx, w.my - by
		local l = (dx * dx + dy * dy) ^ 0.5
		if l > 0 then bx, by = bx + dx / l * math.min(Own.AREA_INSET, l), by + dy / l * math.min(Own.AREA_INSET, l) end
		try(bx, by)
	end
	local landings = ns.Nav and ns.Nav.AreaLandings and ns.Nav.AreaLandings(w)
	for _, p in ipairs(landings or {}) do try(p.wx, p.wy) end
	if not best then return c.map, c.x, c.y, c.f, ns.TravelCost(nil, c) end
	return best.map, best.x, best.y, nil, cost
end

-- An area's name in the player's language: its subzone's (the client's), "Near <Subzone>, <Zone>" for open ground;
-- open ground named after its zone itself (a capital's canals) is the zone's name alone, never "Near Orgrimmar,
-- Orgrimmar"; with its compass word when another area the step offers has its name (Own.areaCompass).
function Own.areaName(c)
	local sub = Own.areaPlace(c) or ""
	if not c.near then return sub end
	local C = Compat()
	local zone = (C.GetMapName and C.GetMapName(c.map)) or ""
	if same(sub, zone) then return zone end
	return L["Near %s, %s"]:format(sub, zone)
end

-- Names in one list are unique: areas the step offers that share a name (two places apart: pickFor
-- keeps both) each take a compass word for where its middle lies, two by each other's, three or more by their
-- middles' centre ("North Brambleblade Ravine", "South Brambleblade Ravine"); the window, the arrow and the journey
-- say that name. Read again with the list (pickFor).
-- Each a function: the client's language loads after this file.
Own.COMPASS = {
	function() return L["North %s"] end, function() return L["Northeast %s"] end, function() return L["East %s"] end,
	function() return L["Southeast %s"] end, function() return L["South %s"] end, function() return L["Southwest %s"] end,
	function() return L["West %s"] end, function() return L["Northwest %s"] end,
}
Own.areaDirs = setmetatable({}, { __mode = "k" }) -- area candidate -> its COMPASS word's format, while its name is shared
function Own.areaCompass(goal, list)
	for _, c in ipairs(goal.candidates or {}) do Own.areaDirs[c] = nil end
	local groups, order = {}, {}
	for _, c in ipairs(list) do
		local k = c.map .. "|" .. tostring(c.area) .. "|" .. tostring(c.near)
		if not groups[k] then
			groups[k] = {}
			order[#order + 1] = k
		end
		local g = groups[k]
		g[#g + 1] = c
	end
	for _, k in ipairs(order) do
		local g = groups[k]
		if #g > 1 then
			local pts, n, sx, sy = {}, 0, 0, 0
			for i, c in ipairs(g) do
				local w = Own.areaWorld(c)
				pts[i] = w
				if w then n, sx, sy = n + 1, sx + w.mx, sy + w.my end
			end
			for i, c in ipairs(g) do
				local w = pts[i]
				-- From the other one (two), else from the middles' centre: world x is north, y west.
				local ox, oy
				if #g == 2 then
					local o = pts[3 - i]
					ox, oy = o and o.mx, o and o.my
				elseif n > 0 then
					ox, oy = sx / n, sy / n
				end
				if w and ox then
					local north, east = w.mx - ox, oy - w.my
					local sector = math.floor((math.deg(math.atan2(east, north)) + 22.5) % 360 / 45) + 1
					Own.areaDirs[c] = Own.COMPASS[sector]
				end
			end
		end
	end
end

-- The arrival poll for an area goal (checkArrival): whether the player came into or left its current area (the
-- AREA_BORDER hysteresis), what they gathered there (the goal's need going down while inside), whether it is mined
-- out (Own.areaIdle), and whether they moved far enough for the way in to be looked for again. Standing in another
-- area the step offers while no pick of theirs holds, the pick is made again (that area comes first: Own.areaKeep).
-- Fires AREA_CHANGED when what the window or the arrow shows changes: with "state" when only the player's standing
-- in it changed (inside or out, mined out or not), which areas are offered staying the same (the spawn markers skip
-- those: Nav/Nodes.lua). -> true when the waypoint needs another look.
function Own.areaTick(goal, pc, px, py)
	local c = chosen(goal)
	if not c then return false end
	local now, changed, again, state = GetTime(), false, false, true
	local inside = Own.areaInside(goal, c, pc, px, py)
	-- Coming into another area of the step (no pick of theirs): the list is ranked again once for it, which puts it
	-- first while it is close to the best (pickFor); standing on in it asks no more re-ranks.
	if not inside and not Own.areaPicked(goal) then
		local p = picks[goal]
		local h = p and Own.areaHere(goal, p.list)
		if h and h ~= c and Own.areaTried[goal] ~= h then
			Own.areaTried[goal] = h
			-- Hidden (#4841): this goal alone, the other tabs' picks wait for Polestar to show (Own.onContextEvent).
			if ns.Hidden() then
				picks[goal], Own.contextOwed = nil, true
			else
				contextGen = contextGen + 1
			end
			c = chosen(goal)
			inside = c == h
			changed, again, state = true, true, false
		elseif not h then
			Own.areaTried[goal] = nil
		end
	end
	if inside ~= (Own.areaIn[goal] == c) then
		Own.areaIn[goal] = inside and c or nil
		if inside then Own.areaEnter[goal] = now end
		changed, again = true, true
	end
	local need, last = Own.loopNeed(goal), Own.areaLastNeed[goal]
	Own.areaLastNeed[goal] = need
	if inside then
		if last and need < last then
			Own.areaGather[goal] = now
			if Own.areaOut[goal] == c then
				Own.areaOut[goal] = nil
				changed = true
			end
		end
		local since = math.max(Own.areaGather[goal] or 0, Own.areaEnter[goal] or 0)
		local checked = Own.areaChecked(goal, c, pc, px, py, now)
		local quiet = Own.areaSpawnsOf(goal, c) and Own.AREA_QUIET or Own.areaIdle(goal, c)
		if Own.areaOut[goal] ~= c and checked and now - since >= quiet then
			Own.areaOut[goal] = c
			changed = true
		end
	else
		local e = Own.areaEntries[goal]
		if e and (e.pc ~= pc or (px - e.px) ^ 2 + (py - e.py) ^ 2 >= Own.AREA_ENTRY_MOVE ^ 2) then again = true end
	end
	-- A lure row of the step (Own.lureShown) shows while the pole wears none: the lure going on or running out
	-- changes the step's rows (one look a tick, with the rest of the area's poll).
	local lured = inside and Compat().MainHandEnchanted() == true or false
	if Own.areaLured[goal] ~= lured then
		Own.areaLured[goal] = lured
		changed = true
	end
	if changed then Own.areaChanged(state and "state" or nil) end
	return again or changed
end

Own.areaLured = setmetatable({}, { __mode = "k" }) -- goal -> whether the pole wore a lure at the last area tick inside

-- Whether step s's lure row (`use <lure> optional lure`) shows: while the player is at one of the step's waters (an
-- area goal's arrival, Own.areaIn, as AreaRoam reads it) and the main hand wears no temporary enchant (a lure on the
-- pole lasts ten minutes: put on before the trip it would run out on the way).
function Own.lureShown(s)
	local step = guide and guide.steps[s]
	if not step then return false end
	local at = false
	for _, goal in ipairs(step.goals) do
		if Own.areaIn[goal] then
			at = true
			break
		end
	end
	return at and Compat().MainHandEnchanted() ~= true
end

-- Whether goal's spots are exact points: every one's radius 0 (a packed
-- point reads it through Own.POINT, Core/Guides.lua). Kept per list.
function Spots.exact(goal)
	local spots = goal.spots
	if not spots then return false end
	local e = Spots.points[spots]
	if e == nil then
		e = spots[1] ~= nil
		for i = 1, #spots do
			if (spots[i].r or 0) ~= 0 then
				e = false
				break
			end
		end
		Spots.points[spots] = e
	end
	return e
end

-- Whether a place of goal (a spot, or the goal itself at its point) was left
-- after a dwell within FORGET seconds, and not worked inside since: a fight
-- or progress within it after leaving it brings it back (the arrow's grind
-- sweep: a camp left on arrival, then fought in for ten minutes). Work on its
-- fringe does not: it flipped the arrow between two goals' places sharing
-- ground (the arrow's replay of recorded sessions, the Mirage Raceway).
function Spots.isLeft(goal, place, now)
	now = now or GetTime()
	local t = Spots.left[place]
	if not t or now - t > Spots.FORGET then return false end
	local w = Own.workedNear(goal, place, now, true)
	return not (w and w > t)
end

-- The automatic picks hold (no spot or goal change) while the player fights
-- and for Spots.SETTLE seconds after a fight or progress: the arrow never
-- moves under a fight or right after a kill (the arrow's replay of recorded sessions).
function Spots.busy(now)
	if UnitAffectingCombat and UnitAffectingCombat("player") then return true end
	return (now or GetTime()) - Spots.lastWork <= Spots.SETTLE
end

-- Where the player worked (a fight, progress on the waypoint's goal): kept by
-- position, not by place, so the ground counts for every goal whose places lie
-- there (two goals' spots on the same camp; the arrow's replay of recorded sessions). The nearest
-- entry within WORK_SAME yards is updated, else the oldest of WORK_KEEP reused.
function Spots.noteWork(c, x, y, now)
	Spots.lastWork = now
	local list, oldest, oldT = Spots.work, nil, nil
	for i = 1, #list do
		local e = list[i]
		if e.c == c and (e.x - x) ^ 2 + (e.y - y) ^ 2 <= Spots.WORK_SAME * Spots.WORK_SAME then
			e.x, e.y, e.t = x, y, now
			return
		end
		if not oldT or e.t < oldT then oldest, oldT = e, e.t end
	end
	if #list < Spots.WORK_KEEP then
		list[#list + 1] = { c = c, x = x, y = y, t = now }
	else
		oldest.c, oldest.x, oldest.y, oldest.t = c, x, y, now
	end
end

-- Yards from the player to a spot's centre, nil on another continent.
function Spots.dist(goal, s, c, px, py)
	local w = Spots.world[s]
	if w == nil then
		local sc, wx, wy = Compat().MapToWorld(goal.map, s.x, s.y, goal.f)
		w = sc and { sc, wx, wy } or false
		Spots.world[s] = w
	end
	if not (w and w[1] == c) then return nil end
	return ((w[2] - px) ^ 2 + (w[3] - py) ^ 2) ^ 0.5
end

-- Yards from the player to a spot's edge (0 inside), nil on another continent.
function Spots.edge(goal, s, c, px, py)
	local d = Spots.dist(goal, s, c, px, py)
	if not d then return nil end
	d = d - (s.r or 0)
	return d > 0 and d or 0
end

-- The highest spot level the automatic picks take for the goal (the
-- player's level + ABOVE) while it has a spot (not an alternative) at or
-- below it and one above it; nil: every spot. A spot's level is its own
-- `lvl`, else the goal's.
function Spots.cap(goal)
	local top = player and player.level and player.level + Spots.ABOVE
	if not top then return nil end
	local lvl, low, high = goal.lvl, false, false
	for _, s in ipairs(goal.spots) do
		if not s.alt then
			local l = s.lvl or lvl
			if l and l > top then high = true else low = true end
			if low and high then return top end
		end
	end
	return nil
end

-- Re-pick a goal's spot from the player's world position (c nil: unknown).
-- moveOn: leave the current spot: true by hand (CycleSpot marked it visited
-- first; alternatives and spots above the player count), "dwell" after a
-- dwell (Own.dwelt left it; the automatic picks' rules hold); spots visited
-- lately are then skipped for camps too, so moving on walks them all. A spot
-- left after a dwell is never fresh within FORGET. Exact points are searched
-- as spots of an area objective, without its hold (see the header). True if
-- the spot changed.
function Spots.repick(goal, c, px, py, moveOn)
	local exact = Spots.exact(goal)
	local now, spread, reach = GetTime(), goal.spread or exact, goal.r or DEFAULT_RADIUS
	local spots = goal.spots
	local cur = Spots.chosen[goal]
	local manual = moveOn == true
	local cap = not manual and Spots.cap(goal)
	local lvl = goal.lvl
	if cur and not c and not moveOn then return false end
	if cur and not moveOn and Spots.busy(now) then return false end
	local curD = cur and c and Spots.edge(goal, cur, c, px, py)
	-- On another continent nothing is measurable: the spot holds (ranking by
	-- list order alone would walk to the next spot at every poll).
	if cur and not curD and not moveOn then return false end
	if c and spread then
		for _, s in ipairs(spots) do
			local d = Spots.edge(goal, s, c, px, py)
			if d and d <= reach then Spots.seen[s] = now end
		end
	end
	if not moveOn and cur then
		if Spots.pinned[goal] == cur then
			if not (curD and curD <= reach) then return false end
			Spots.pinned[goal] = nil
		end
		if spread and not exact and curD and curD <= reach + Spots.LEAVE then return false end
	end
	-- Not visited lately; the spot the player stands in counts as fresh too
	-- (search it now), unless moving on or it is a point (checked already).
	local function fresh(s)
		if Spots.isLeft(goal, s, now) then return false end
		-- Ground worked lately (a camp cleared) counts as visited unless the
		-- player is on it, where it holds; moving on after a dwell, always.
		if not exact and Own.workedNear(goal, s, now) then
			local d = not moveOn and c and Spots.edge(goal, s, c, px, py)
			if not (d and d <= reach + Spots.SWITCH) then return false end
		end
		local t = (spread or moveOn) and Spots.seen[s]
		if not t or now - t > Spots.FORGET then return true end
		if moveOn or not c or exact then return false end
		local d = Spots.edge(goal, s, c, px, py)
		return d ~= nil and d <= reach
	end
	-- Nearest fresh spot (unknown distances rank after known ones, in order
	-- from the current spot); with none fresh, the one visited longest ago.
	local at = 0
	for i, s in ipairs(spots) do
		if s == cur then at = i end
	end
	local best, bestKey, old, oldT
	for i, s in ipairs(spots) do
		if not (moveOn and s == cur) and (manual or not s.alt) and not (cap and (s.lvl or lvl or 0) > cap) then
			if fresh(s) then
				local d = c and Spots.edge(goal, s, c, px, py)
				local key = d or (1e9 + (i - at - 1) % #spots)
				if not bestKey or key < bestKey then best, bestKey = s, key end
			else
				local t = Spots.seen[s] or (not exact and Own.workedNear(goal, s, now)) or 0
				if not oldT or t < oldT then old, oldT = s, t end
			end
		end
	end
	-- No fresh spot among the candidates: the one visited longest ago, which
	-- has no distance key. A fresh current spot that is no candidate itself (an
	-- alternative the player picked by hand, or one above the cap) is then kept
	-- against it, unless it is over the cap: comparing that missing key raised
	-- "attempt to compare nil with number" on every poll (#1753).
	local stale = best == nil
	best = best or old
	local new = cur
	if best and (moveOn or not cur or not fresh(cur) or not curD or (not stale and bestKey < curD - Spots.SWITCH) or (cap and (cur.lvl or lvl or 0) > cap)) then new = best end
	new = new or spots[1]
	if new == cur then return false end
	Spots.chosen[goal] = new
	return true
end

-- The goal's spot, picked from where the player stands on first use.
function Spots.get(goal)
	if not Spots.chosen[goal] then Spots.repick(goal, Compat().GetPlayerWorldPosition()) end
	return Spots.chosen[goal]
end

-- Position of the goal's spot in goal.spots.
function Spots.index(goal)
	local s = Spots.get(goal)
	for i, t in ipairs(goal.spots) do
		if t == s then return i end
	end
end

-- The active tab's waypoint goal when it has spots, else nil.
function Spots.waypointGoal()
	if not (waypoint and guide and current and waypoint.stepIndex == current) then return nil end
	local goal = guide.steps[current].goals[waypoint.goalIndex]
	return goal and goal.spots and goal or nil
end

-- A goal done with one NPC or object (accept, turn in, train, buy, talk) is
-- done at that NPC: its spots are where the data's spawn records put it (three
-- records of Marshal McBride spread over 29 yd in Northshire Abbey), not ground
-- the goal is done on. Its place is the route's own point for it (the
-- compiler's pick among those records), with no spawn area: the arrow says
-- Arrived within the goal's radius of the NPC, as before NPCs had spots
-- (0.4.0), not up to 27 yd away across the spread. One whose records lie in
-- several places keeps them as places to try, each a point. Kills, loot,
-- clicks, uses and grinds keep their spawn areas.
function Own.onePlace(goal)
	return (goal.npc or goal.object) and not (Own.FIELD[goal.t] or goal.t == "use" or goal.t == "level" or goal.grind or goal.spread) or false
end

-- A `learn` goal taught by a recipe (`item`) has no place of its own. Until
-- the recipe is in the bags, the arrow leads to its vendors: the candidates of
-- the guide's `buy` of that recipe, the one of the player's side that goal
-- picks, so a player who passed the shopping step without it is still led
-- there (#3823: Hot Lion Chops at step 63 of Cooking 1-300). With the recipe in
-- the bags there is nothing to walk to (it is used from there), nor once known
-- (the goal is done). -> that `buy` goal, or nil.
Own.recipeBuy = setmetatable({}, { __mode = "k" })
function Own.recipeVendor(goal)
	if goal.t ~= "learn" or not goal.item or goal.map then return nil end
	local found = Own.recipeBuy[goal]
	if found == nil then
		if not guide then return nil end
		local mine = false
		for _, step in ipairs(guide.steps) do
			for _, g in ipairs(step.goals) do
				if g == goal then
					mine = true
				elseif not found and g.t == "buy" and g.item == goal.item and g.candidates then
					found = g
				end
			end
		end
		-- Another tab's goal: asked again under its own guide.
		if not mine then return nil end
		found = found or false
		Own.recipeBuy[goal] = found
	end
	if not found or (Compat().GetItemCount(goal.item) or 0) > 0 then return nil end
	return found
end

-- map, x, y, f of the goal (the chosen candidate's when it has candidates,
-- the chosen spawn area's when it has spots), then that area's radius in
-- yards (none for a goal done at one NPC or object: Own.onePlace), then the
-- height `z` there (the compiler's, from the spawn of the NPC or object it
-- stands for): the candidate's or spawn area's own, else the goal's while the
-- position is the goal's own point. A recipe's `learn`: its vendor's
-- (Own.recipeVendor).
local function posOf(goal)
	-- A material whose rest waits in the mail or the bank: there (Own.materialPlace).
	local held = (goal.t == "auction" or goal.gather) and Own.materialPlace(goal)
	if held then return held.map, held.x, held.y, held.f, nil, held.z end
	local shop = Own.recipeVendor(goal)
	if shop then return posOf(shop) end
	local c = chosen(goal)
	-- A gathering area's place is the way into it (Own.areaEntry). With none safe at the character's level, it has
	-- none.
	if c and c.poly then return Own.areaEntry(goal, c) end
	if c and not c.lap then return c.map, c.x, c.y, c.f, nil, c.z end
	if not c and goal.candidates and Own.isAreaGoal(goal) then return nil end
	local s = goal.spots and Spots.get(goal)
	if s and Own.onePlace(goal) then
		if #goal.spots == 1 and goal.x then return goal.map, goal.x, goal.y, goal.f, nil, goal.z end
		return goal.map, s.x, s.y, goal.f, nil, s.z or (s.x == goal.x and s.y == goal.y and goal.z) or nil
	end
	if s then return goal.map, s.x, s.y, goal.f, s.r, s.z or (s.x == goal.x and s.y == goal.y and goal.z) or nil end
	return goal.map, goal.x, goal.y, goal.f, nil, goal.z
end

-- One of the goal's candidates, and, for a candidate that names the classes
-- it serves (class trainers), one for the character's class.
local function isCandidate(goal, npc)
	for _, c in ipairs(goal.candidates) do
		if c.npc == npc then
			if type(c.classes) ~= "table" or not player then return true end
			for _, cls in ipairs(c.classes) do
				if cls == player.class then return true end
			end
		end
	end
	return false
end

-- Whether `npc` is an innkeeper a `sethome` goal binds at: a located goal's
-- inn's (goal.npc, else the innkeeper of the inn its location names, in
-- Nav/Travel.lua's data); `sethome nearest`, one of its candidates. The
-- latch below and QoL's bind helper both ask this.
function Engine.IsSethomeInnkeeper(goal, npc)
	if not (npc and type(goal) == "table" and goal.t == "sethome") then return false end
	if not goal.location then return goal.candidates ~= nil and isCandidate(goal, npc) end
	local nav = ns.Nav
	local inn = nav and nav.FindInn and nav.FindInn(goal.npc, goal.location)
	return npc == (inn and inn.npc or goal.npc)
end

-- Goals whose live condition can stop holding after the step is passed
-- (leaving the zone, rebinding, selling the items, walking away). Their done
-- state is stored once the route moves past them, so the guide never jumps
-- back; quest goals stay live on purpose (abandoning reopens the step once
-- the player says to go back for it: Own.holdLost), but an `abandon` is
-- kept, or taking the quest again would reopen it.
local function latchable(goal)
	local t = goal.t
	return t == "goto" or t == "explore" or t == "die" or t == "sethome" or t == "hearth" or t == "fly" or t == "getfp" or t == "enter"
		or t == "buy" or t == "auction" or (t == "collect" and (not goal.quest or Own.bagCollect(goal))) or (t == "craft" and craftMode(goal) == "count")
		or (t == "train" and goal.class == true) or t == "money" or t == "destroy" or t == "wait" or t == "abandon"
		or t == "buff" or t == "equip" or t == "deposit"
end

-- Only a generated Lookup source guide opts into acquisition tracking.
function Own.freshGoal(goal)
	local t = goal.t
	return goal.fresh == true and guide.pack == "lookup"
		and (t == "buy" or (t == "collect" and not goal.quest) or t == "craft")
end

-- Check-offs and latched results share CharState().manual[guideId]["s:g"].
local function checked(s, g)
	local m = ns.CharState().manual[guide.id]
	local mark = m and m[Own.key(s, g)]
	if not mark then return false end
	if mark == "tick" then return true end
	local goal = guide.steps[s].goals[g]
	-- A saved bag-count latch from an older Lookup guide is no acquisition.
	if Own.freshGoal(goal) then return mark == "acquired" end
	-- Old placement marks are not a player's answer to a manual task.
	return goal.t ~= "task"
end

-- The client's word for a standing (ns.StandingName), else its number.
local function standingName(n)
	return ns.StandingName(n) or tostring(n)
end

-- A skill goal's profession or skill in the client's language: the client's
-- skill-line name (by goal.skillLine, or the line of its English name), else
-- its English name through L (a Lookup.PROFESSIONS key, or "Riding"), or
-- "first aid" -> "First Aid" for goals that only carry a skill line ID.
local skillNames
local function skillName(goal)
	local C = Compat()
	local line = goal.skillLine or (goal.skill and C.SKILL_LINES and C.SKILL_LINES[goal.skill:lower()])
	local client = line and C.GetSkillLineName and C.GetSkillLineName(line)
	if client then return client end
	if goal.skill then return L[goal.skill] end
	if not skillNames then
		skillNames = {}
		for name, id in pairs(C.SKILL_LINES or {}) do
			skillNames[id] = name:gsub("(%a)(%w*)", function(a, b) return a:upper() .. b end)
		end
	end
	local name = goal.skillLine and skillNames[goal.skillLine]
	return name and L[name] or nil
end

local function skillRank(goal)
	local C = Compat()
	if not C.GetSkillRank then return nil end
	local rank = goal.skillLine and C.GetSkillRank(goal.skillLine)
	if not rank and goal.skill then rank = C.GetSkillRank(goal.skill) end
	return rank
end

-- Live-frame percent of an explore goal (Era coordinates converted once).
local livePos = setmetatable({}, { __mode = "k" })
local function liveXY(goal)
	if not goal.f then return goal.x, goal.y end
	local p = livePos[goal]
	if p == nil then
		p = false
		local C = Compat()
		local c, wx, wy = C.MapToWorld(goal.map, goal.x, goal.y, goal.f)
		if c then
			local x, y = C.WorldToMap(c, wx, wy, goal.map)
			if x then p = { x, y } end
		end
		livePos[goal] = p
	end
	if not p then return nil end
	return p[1], p[2]
end

---------------------------------------------------------------------------
-- Done rules (contract table "Goal fields")
---------------------------------------------------------------------------

local goalDone

-- The quest-log line an objective goal reads (#223, #279, #335). The game
-- does not always list a quest's objectives in the order the guide was
-- compiled with: Slimy Menace counts Murlocs first where the quest data
-- lists Murloc Streamrunners first, so `oi` alone read the other
-- objective's count and ticked the other line. With more than one line: the
-- line labelled with the goal's target (its NPC, item or object, in the
-- client's language where Polestar.Names has it) wins, else the line holding
-- that name with the least else in its label ("Murloc" never takes "Murloc
-- Streamrunner slain"), the compiled `oi` among equals; with no name, or no
-- line holding it (a label not filled in yet, another language), `oi` as
-- compiled. (On Own: the main chunk is at 200 locals.)
Own.OBJECTIVE_NAME = {
	kill = function(g, N) return N.Npc(g.npc) or g.target end,
	collect = function(g, N) return N.Item(g.item) or g.itemName end,
	interact = function(g, N) return N.Object(g.object) or g.objName end,
}
function Own.objectiveLine(goal, objs)
	local oi = goal.oi
	local nameOf = #objs > 1 and Own.OBJECTIVE_NAME[goal.t]
	local name = nameOf and nameOf(goal, ns.Names)
	if type(name) ~= "string" or name == "" then return oi end
	local label = Compat().ObjectiveLabel
	local best, bestScore
	for k = 1, #objs do
		local l = label(objs[k].text)
		local score
		if l == name then
			score = 0
		elseif l ~= "" and l:find(name, 1, true) then
			score = #l - #name
		end
		if score and (not bestScore or score < bestScore or (score == bestScore and k == oi)) then
			best, bestScore = k, score
		end
	end
	return best or oi
end

-- The quest-log line (an index into Compat.GetQuestObjectives) objective goal
-- `goal` reads, as Own.objectiveLine picks it; its `oi` while the quest is not in
-- the log. Party sync reads members' counts by it: theirs come in the same
-- game order. Nil for a goal that counts the bags (Own.bagCollect): no line
-- counts its item.
function Engine.ObjectiveLine(goal)
	if type(goal) ~= "table" or not goal.quest or not goal.oi then return goal and goal.oi end
	if Own.bagCollect(goal) then return nil end
	local objs = Compat().GetQuestObjectives(goal.quest)
	return objs and Own.objectiveLine(goal, objs) or goal.oi
end

-- Whether quest `collect` goal `goal` counts the bags: the quest uses its
-- item without asking for it (QuestDB.UsesOnly), so no quest-log line counts
-- it, whichever line the goal was bound to (#538: a pack's Sunscale Feather
-- on "Blue Raptor Nest visited", its Fresh Zhevra Carcass on "Ishamuhale's
-- Fang"). Without the quest database (every quest feature off) the goal
-- reads its line. (On Own: the main chunk is at 200 locals.)
function Own.bagCollect(goal)
	if goal.t ~= "collect" or not goal.quest or not goal.item then return false end
	local Q = ns.QuestDB
	return Q and Q.IsLoaded() and Q.UsesOnly(goal.quest, goal.item) or false
end

-- Each quest-log line can count the same stack as ready. At a shared
-- collection, count the stack once against all payments still in the log.
function Own.sharedCollect(goal)
	local shared = guide and layoutOf(guide).sharedItems
	local wants = shared and shared[Own.paymentItem(goal)]
	if not wants then return end
	local C, total = Compat(), 0
	if not C.IsOnQuest(goal.quest) or Own.questSkipped(goal.quest) then return end
	for q, g in pairs(wants) do
		if C.IsOnQuest(q) and not Own.questSkipped(q) and not Own.bagCollect(g) then
			total = total + (g.count or 1)
		end
	end
	if total > 0 then
		local count = C.GetItemCount(goal.item) or 0
		return count >= total, math.min(count, total), total
	end
end

-- Objective goals: done when objective `oi` (its line, Own.objectiveLine) is
-- finished or the quest is ready for turn-in or turned in. Returns done, cur, max.
local function objectiveState(goal)
	local q = goal.quest
	if questDone(q) then return true end
	local C = Compat()
	if not C.IsOnQuest(q) then return false end
	local cur, max, finished
	if goal.oi then
		local objs = C.GetQuestObjectives(q)
		-- No objectives at all while the quest is in the log: the client has
		-- not filled them in yet (right after the accept), and its ready flag
		-- says nothing until it has.
		if not objs then return false end
		local o = objs[Own.objectiveLine(goal, objs)]
		if o then cur, max, finished = o.numFulfilled, o.numRequired, o.finished end
		-- `upto` (format 11): part of the line's count is this goal's; the rest is a later step's.
		local part = goal.upto
		if part and cur and (not max or part < max) then
			if cur >= part or finished then return true, part, part end
			return false, cur, part
		end
	end
	if C.IsQuestReadyForTurnIn(q) then return true, cur, max end
	return finished and true or false, cur, max
end

-- Whether talking to a quest `talk` goal's NPC checks it off (latch). The
-- client reveals such lines one at a time (Desperate Times: Valennia, then
-- the Windshapers, then the High Order, each listed once the line before it
-- is done): the talk counts only while the quest is in the log, the client
-- lists no line `oi` yet and every line before it is finished. While the
-- client lists the line, the line decides (goalDone): a talk out of order,
-- which the game does not count, does not tick it. Without `oi` the talk
-- counts. (On Own: the main chunk is at 200 locals.)
function Own.talkCounts(goal)
	local q, oi = goal.quest, goal.oi
	if not (q and oi) then return true end
	local C = Compat()
	if not C.IsOnQuest(q) then return false end
	local objs = C.GetQuestObjectives(q)
	if not objs or objs[oi] then return false end
	for k = 1, oi - 1 do
		if not (objs[k] and objs[k].finished) then return false end
	end
	return true
end

-- A `complete` goal's quest in the log: its objectives' counts summed, each
-- capped at what it needs ("Plainstrider Meat 3/7, Feathers 5/7": 8/14), the
-- goal's progress (the window shows each line: Own.objectiveLines). Nil when
-- the quest is not in the log. (On Own: the main chunk is at 200 locals.)
function Own.completeState(q)
	local objs = Compat().GetQuestObjectives(q)
	if not objs then return nil end
	local cur, max = 0, 0
	for i = 1, #objs do
		local o = objs[i]
		max = max + o.numRequired
		cur = cur + math.min(o.numFulfilled, o.numRequired)
	end
	return cur, max
end

-- What a `complete` goal reads as (#942: "Complete Plagued Lands" said
-- nothing): its quest's objectives, { text, cur, max } each, in the game's
-- words from the log, the counts cut off the text (Compat.ObjectiveLabel:
-- "Rabid Thistle Bear Captured: 0/1" -> "Rabid Thistle Bear Captured", 0,
-- 1). With the quest not in the log (looked at ahead), the compiled
-- objectives (`objs`: the quest data's text and count), at 0, or every one
-- in once the goal is done; nil with neither (the window keeps "Complete
-- <quest>"). The compiled text is the data's English: a translated client
-- reads each as the name of what it counts (Own.objectiveName), and keeps
-- "Complete <quest>" in its own words when one has no name to give.
function Own.objectiveLines(goal, done)
	local C, out = Compat(), {}
	for _, o in ipairs(C.GetQuestObjectives(goal.quest) or NONE) do
		local text = C.ObjectiveLabel(o.text)
		if text ~= "" then out[#out + 1] = { text = text, cur = math.min(o.numFulfilled, o.numRequired), max = o.numRequired } end
	end
	if #out > 0 then return out end
	local translated = ns.Names.Localised()
	for _, o in ipairs(type(goal.objs) == "table" and goal.objs or NONE) do
		if type(o.text) == "string" and o.text ~= "" then
			local text = o.text
			if translated then
				text = Own.objectiveName(goal.quest, text)
				if not text then return nil end
			end
			local max = tonumber(o.count) or 1
			out[#out + 1] = { text = text, cur = done and max or 0, max = max }
		end
	end
	return #out > 0 and out or nil
end

-- The client's name for objective `text` (the quest data's English) of quest
-- q: the Codex's objective of q with that text, named by what it counts, its
-- NPC, item or object (Polestar.Names). Nil for an event ("Sit near the
-- campfire": no name to give), a name the client lacks, or without the Codex.
Own.OBJECTIVE_NAMES = { kill = "Npc", item = "Item", object = "Object" }
function Own.objectiveName(q, text)
	local X = ns.Codex
	local rec = X and X.Quest and X.Quest(q)
	for _, o in ipairs(rec and rec.objectives or NONE) do
		if o.text == text then
			local kind = Own.OBJECTIVE_NAMES[o.type]
			return kind and o.id and ns.Names[kind](o.id) or nil
		end
	end
	return nil
end

-- The name of the item a `complete` goal's quest hands over (`startItem`,
-- the compiler's from the quest data: Tharnariun's Hope for Plagued Lands)
-- while it is in the bags and usable: the window says "Use <item>:" first.
function Own.useItemName(goal)
	local id = goal.startItem
	if not id then return nil end
	local C = Compat()
	if (C.GetItemCount(id) or 0) <= 0 or not C.ItemUsable(id) then return nil end
	return ns.Names.Item(id) or goal.startItemName
end

local function countState(goal)
	local need = Own.needOf(goal)
	local have = Compat().GetItemCount(goal.item)
	return have >= need, have < need and have or need, need
end

---------------------------------------------------------------------------
-- Sections (`section <Profession> <from>-<to>`, docs/GUIDE_FORMAT.md
-- "Sections"): a profession guide's skill ranges as headings over their
-- steps. The guide starts where the player's skill is: the steps of a
-- section the skill has passed are done (a profession rank one of them
-- trains and the player lacks still holds it), and a section's bag counts
-- (its materials to collect or buy) shrink by what the crafts already made
-- would have used, so only what is still needed to the section's end is
-- asked for. Recomputed on every update (skill-ups, trainer ranks: the
-- SKILL_LINES_CHANGED and CHAT_MSG_SKILL events). (On Own: the main chunk is
-- at 200 locals.)
---------------------------------------------------------------------------

function Own.sectionOf(s)
	local step = guide and guide.steps[s]
	local n = step and step.section
	return n and guide.sections and guide.sections[n] or nil, n
end

-- Whether step s is under a section the player's skill has passed. A paired gathering step (Own.areaMates: its
-- section is one of its two skills') is done by its own skill goals: the other skill may still be short. So is a
-- step raising another skill than its section's (a crafting guide's paired gathering: Herbalism + Alchemy's "Gather
-- … until Herbalism 150" under an Alchemy section): Alchemy past the section says nothing of Herbalism (#4938).
function Own.sectionPassed(s)
	local sec = Own.sectionOf(s)
	if not sec then return false end
	local rank = skillRank(sec)
	if not rank or rank < sec.to then return false end
	for g, goal in ipairs(guide.steps[s].goals) do
		if goal.t == "train" and isProfessionTrain(goal) and goalApplies(goal) and not goalDone(s, g, goal) then return false end
		if goal.t == "skill" and goal.candidates and Own.areaMates(goal) then return false end
		if goal.t == "skill" and not (goal.skillLine and sec.skillLine and goal.skillLine == sec.skillLine or goal.skill == sec.skill) then
			return false
		end
	end
	return true
end

-- Per guide: each section's craft goals with their steps, in order, and the
-- section of each counted collect/buy/auction goal (its materials).
Own.sectionPlans = setmetatable({}, { __mode = "k" })
function Own.sectionPlan()
	local plan = Own.sectionPlans[guide]
	if plan then return plan end
	plan = { crafts = {}, goals = {}, memo = {} }
	for s, step in ipairs(guide.steps) do
		local n = step.section
		if n and guide.sections and guide.sections[n] then
			for _, goal in ipairs(step.goals) do
				if goal.t == "craft" then
					plan.crafts[n] = plan.crafts[n] or {}
					local list = plan.crafts[n]
					list[#list + 1] = { s = s, goal = goal }
				elseif (goal.t == "collect" or goal.t == "buy" or goal.t == "auction") and goal.item and not goal.quest and (goal.count or 1) > 1 then
					plan.goals[goal] = n
				end
			end
		end
	end
	Own.sectionPlans[guide] = plan
	return plan
end

-- Expected crafts of a `craft … until` goal from skill k, the goal taking
-- over at `start` (Classic chance: 1 below yellow, then (grey - k) / (grey -
-- yellow)); 0 without its colours.
function Own.craftsFrom(goal, start, k)
	local y, grey = goal.yellow, goal.grey
	if not (goal.untilSkill and y and grey and grey > y) then return 0 end
	local n = 0
	for x = math.max(start, k), goal.untilSkill - 1 do
		local p = x < y and 1 or (grey - x) / (grey - y)
		if p > 0 then n = n + 1 / p end
	end
	return n
end

-- Section n's materials (item -> count) its crafts for the character still
-- use from skill k: the `until` crafts' reagents, and those of a counted
-- craft whose item an `until` craft uses (a bolt of cloth), in the share of
-- that item still needed.
function Own.sectionDemand(n, k, untilOnly)
	local plan = Own.sectionPlan()
	-- The memo lives for one evaluation pass (generation), recalculated when step outcomes change.
	if plan.memoGen ~= generation then
		plan.memo = {}
		plan.memoGen = generation
	end
	local key = (untilOnly and "u" or "") .. n .. ":" .. k
	local memo = plan.memo[key]
	if memo then return memo end
	local d, start = {}, guide.sections[n].from
	local counted = {}
	for _, c in ipairs(plan.crafts[n] or {}) do
		local goal = c.goal
		if stepApplies(guide.steps[c.s]) and goalApplies(goal) then
			if goal.untilSkill then
				local crafts = Own.craftsFrom(goal, start, k)
				for _, r in ipairs(goal.reagents or {}) do d[r.item] = (d[r.item] or 0) + crafts * (r.count or 1) end
				start = math.max(start, goal.untilSkill)
			elseif goal.count and goal.item then
				counted[#counted + 1] = goal
			end
		end
	end
	if not untilOnly then
		local now, full = Own.sectionDemand(n, k, true), Own.sectionDemand(n, guide.sections[n].from, true)
		for _, goal in ipairs(counted) do
			local share = 1
			if (full[goal.item] or 0) > 0 then share = math.min(1, (now[goal.item] or 0) / full[goal.item]) end
			for _, r in ipairs(goal.reagents or {}) do d[r.item] = (d[r.item] or 0) + goal.count * (r.count or 1) * share end
		end
	end
	plan.memo[key] = d
	return d
end

-- How many of a bag-count goal's item to have: its count, less what the
-- crafts of its section already made would have used (the player's skill
-- past the section's start).
function Own.needOf(goal)
	local count = goal.count or 1
	if not guide or not guide.sections or (goal.t ~= "collect" and goal.t ~= "buy" and goal.t ~= "auction") then return count end
	if not player then refreshPlayer() end
	local n = Own.sectionPlan().goals[goal]
	local sec = n and guide.sections[n]
	local rank = sec and skillRank(sec)
	if not rank or rank <= sec.from then return count end
	local k = math.min(rank, sec.to)
	local used = (Own.sectionDemand(n, sec.from)[goal.item] or 0) - (Own.sectionDemand(n, k)[goal.item] or 0)
	return math.max(0, count - math.ceil(used - 0.001))
end

---------------------------------------------------------------------------
-- Materials (docs/GUIDE_FORMAT.md, "Materials"; Core/Materials.lua): an item
-- a profession guide both gathers (`collect … gather`) and buys (`auction`)
-- takes one way at a time, and only that way's goals apply. The way is
-- worked out once per evaluation and guide; Engine.RefreshMaterials forgets
-- it when the player changes a way. A step whose goals all take the other
-- way holds nothing and passes, as one for another class does; switching
-- back brings it back (the way is never stored on a step).
---------------------------------------------------------------------------

Own.wayCache = setmetatable({}, { __mode = "k" }) -- guide -> { gen, [item] = { way, why } }

-- "gather" | "buy", the reason (Materials.Way); nil for a goal of no material.
function Own.materialWay(goal)
	local M = ns.Materials
	if not (M and guide and goal.item and (goal.t == "auction" or goal.gather)) then return nil end
	local c = Own.wayCache[guide]
	if not c or c.gen ~= generation then
		c = { gen = generation }
		Own.wayCache[guide] = c
	end
	local w = c[goal.item]
	if not w then
		if not player then refreshPlayer() end
		-- A farm too long (Materials.LONG) is bought: its minutes for what is still needed (Core/KindCraft.lua).
		local item = goal.item
		local way, why = M.Way(guide, item, player, Engine.FarmMinutes and function() return Engine.FarmMinutes(item) end)
		w = { way = way, why = why }
		c[goal.item] = w
	end
	return w.way, w.why
end

function Own.materialApplies(goal)
	local way = Own.materialWay(goal)
	return way == nil or way == (goal.t == "auction" and "buy" or "gather")
end

-- Where a material the bags are still short of waits once nothing is left
-- to get: the mail (with the purchases on their way: they come by mail),
-- else the bank; then the nearest mailbox or banker (Materials.Nearest),
-- picked again on zone changes like a goal's candidates: { map, x, y, f, z,
-- npc | object, name, where = "mail" | "bank" }. nil while some is still to
-- get: the arrow keeps the goal's own way (the auctioneer, the farm spot).
Own.matPlaces = setmetatable({}, { __mode = "k" }) -- goal -> { gen, ctx, kind, place }
function Own.materialPlace(goal)
	local M = ns.Materials
	if not (M and goal.item) then return nil end
	local p = Own.matPlaces[goal]
	if p and p.gen == generation then return p.place or nil end
	local kind
	local need, bags = Own.needOf(goal), Compat().GetItemCount(goal.item)
	if bags < need then
		local bank, mail, coming = M.Stored(goal.item)
		if bags + bank + mail + coming >= need then kind = (mail + coming > 0 and "mailbox") or (bank > 0 and "bank") or nil end
	end
	local place = false
	if kind and p and p.kind == kind and p.ctx == contextGen then
		place = p.place
	elseif kind then
		local found = M.Nearest(kind)
		if found and found.map and found.x and found.y then
			place = { map = found.map, x = found.x, y = found.y, f = found.f, z = found.z, name = found.name, where = kind == "mailbox" and "mail" or "bank",
				npc = kind == "bank" and found.id or nil, object = kind == "mailbox" and found.id or nil }
		end
	end
	Own.matPlaces[goal] = { gen = generation, ctx = contextGen, kind = kind, place = place }
	return place or nil
end

-- A material goal's counts for the window (Core/Materials.lua), while it is
-- still to do: { way, reason, need, bags, bank, mail (with what is on its
-- way by mail), alts = { { name, count } }, altsCounted, toGet, and for an
-- Auction House goal with a known price: price (for the count still to
-- buy), each, age (seconds), source ("search" | "auctionator"), listed
-- (fewer are listed than that count) }; nil for other goals.
function Own.materialView(goal, status)
	local M = ns.Materials
	if not (M and goal.item and (goal.t == "auction" or goal.gather)) or status == "na" or status == "done" then return nil end
	local way, why = Own.materialWay(goal)
	local need = Own.needOf(goal)
	local total, parts = M.Have(goal.item)
	local v = { way = way, reason = why, need = need, bags = parts.bags, bank = parts.bank, mail = parts.mail + parts.coming,
		alts = parts.alts, altsCounted = parts.altsCounted, toGet = math.max(0, need - total) }
	if goal.t == "auction" and v.toGet > 0 then
		local price, info = M.Price(goal.item, v.toGet)
		if price then
			v.price, v.each, v.age, v.source = price, info.each, info.age, info.source
			if info.short then v.listed = v.toGet - info.short end
		end
	end
	return v
end

-- What a material goal's line shows beyond its count, for the view's signature.
function Own.materialSig(goal)
	local v = Own.materialView(goal, "active")
	if not v then return "-" end
	local m = Own.materialPlace(goal)
	return table.concat({ v.way or "", v.bank, v.mail, v.toGet, #v.alts, v.price or "", m and m.where or "" }, ":")
end

-- Why a step of the other way holds nothing (Own.stepWhy: the step browser,
-- a step looked at ahead): every goal of it is a material goal whose item
-- takes the other way. nil otherwise.
function Own.materialWhy(step, goals)
	local why
	for _, gv in ipairs(goals) do
		local goal = step.goals[gv.index]
		if gv.status ~= "na" or not goal or Own.materialApplies(goal) then return nil end
		if not why then
			local _, reason = Own.materialWay(goal)
			local w = type(goal.gather) == "table" and goal.gather or nil
			if goal.t == "auction" then
				why = reason == "selfFound" and L["No Auction House for self-found characters"] or L["Gathering this yourself"]
			elseif reason == "skill" and w and w.rank then
				why = L["Bought at the Auction House: needs %s skill %d"]:format(skillName(w), w.rank)
			elseif reason == "low" and w and w.min then
				why = L["Bought at the Auction House: it drops from level %d"]:format(w.min)
			elseif reason == "past" then
				why = L["Bought at the Auction House: you're past its levels"]
			else
				why = L["Buying it at the Auction House"]
			end
		end
	end
	return why
end

-- Materials.SetWay: the ways changed, so does the route.
function Engine.RefreshMaterials()
	Own.wayCache = setmetatable({}, { __mode = "k" })
	Own.matPlaces = setmetatable({}, { __mode = "k" })
	-- Clear before the next evaluation (RequestUpdate does not evaluate immediately).
	for _, p in pairs(Own.sectionPlans) do
		p.memo = {}
		p.memoGen = nil
	end
	Engine.RequestUpdate()
end

-- The guide's materials still to get, per section the skill has not passed (the shopping list at the Auction
-- House: Materials.BuyRows): { { n, title ("Tailoring 75-150"), from, to, rank, items = { { item, name, need,
-- held, toGet, way, reason, buy (an Auction House goal buys it), price, info } } } }, the sections in order. What
-- the character holds (Materials.Have) counts toward the earliest section first: `held` of the section's `need`,
-- `toGet` the rest. Every goal of the character's (its step's and its own `only`), whichever way its item takes now.
function Engine.MaterialRows()
	local M = ns.Materials
	local out = {}
	if not (M and guide and guide.sections) then return out end
	if not player then refreshPlayer() end
	local bySec = {}
	for s, step in ipairs(guide.steps) do
		local sec, n = Own.sectionOf(s)
		if sec and stepApplies(step) and not Own.sectionPassed(s) then
			for _, goal in ipairs(step.goals) do
				local item = goal.item
				if item and (goal.t == "auction" or goal.gather) and Guides.Matches(goal.only, player) then
					local e = bySec[n]
					if not e then
						e = { n = n, title = ("%s %d-%d"):format(skillName(sec) or sec.skill or "", sec.from, sec.to), from = sec.from, to = sec.to,
							rank = skillRank(sec) or 0, items = {}, at = {} }
						bySec[n] = e
						out[#out + 1] = e
					end
					local row = e.at[item]
					if not row then
						row = { item = item, name = goal.itemName or Compat().GetItemName(item) or ("#" .. item), need = 0 }
						e.at[item] = row
						e.items[#e.items + 1] = row
						row.way, row.reason = Own.materialWay(goal)
					end
					if goal.t == "auction" then
						row.buy, row.need = true, Own.needOf(goal)
					elseif not row.buy then
						row.need = math.max(row.need, Own.needOf(goal))
					end
				end
			end
		end
	end
	table.sort(out, function(a, b) return a.n < b.n end)
	local held = {}
	for _, e in ipairs(out) do
		e.at = nil
		for _, row in ipairs(e.items) do
			local item = row.item
			if held[item] == nil then held[item] = (M.Have(item)) end
			local take = math.min(held[item], row.need)
			held[item] = held[item] - take
			row.held, row.toGet = take, row.need - take
			if row.way == "buy" and row.toGet > 0 then row.price, row.info = M.Price(item, row.toGet) end
		end
	end
	return out
end

-- The section heading over step i for the window: { title ("First Aid
-- 1-40"), skill, skillLine, from, to, rank, state }; state "done" (the skill
-- has passed it), "current" (the first section it has not) or "ahead"; nil
-- for a step under no section. A profession guide's fork starts its sections
-- again for each way (Blacksmithing 270-290 and 290-300 per way of the last
-- plans): the sections of the ways before section i's own, which start at or
-- above its way's first section, are another way's and never make it "ahead".
function Engine.GetSection(i)
	local sec, n = Own.sectionOf(i)
	if not sec then return nil end
	local rank = skillRank(sec) or 0
	local state = "ahead"
	local same = function(o) return (o.skillLine or o.skill) == (sec.skillLine or sec.skill) end
	if rank >= sec.to then
		state = "done"
	else
		state = "current"
		-- The first section of section n's way: the skill's sections rise in order back to it, until one ends
		-- above where the next one starts (a way before it).
		local start, last = n, sec
		for m = n - 1, 1, -1 do
			local o = guide.sections[m]
			if same(o) then
				if o.to > last.from then break end
				start, last = m, o
			end
		end
		local wayFrom = guide.sections[start].from
		for m = 1, n - 1 do
			local o = guide.sections[m]
			local sibling = m < start and o.from >= wayFrom
			if same(o) and rank < o.to and not sibling then state = "ahead" end
		end
	end
	local name = skillName(sec) or sec.skill or ""
	return {
		index = n, title = ("%s %d-%d"):format(name, sec.from, sec.to), skill = sec.skill, skillLine = sec.skillLine,
		from = sec.from, to = sec.to, rank = rank, state = state,
	}
end

-- done, cur, max, label, kind of a skill-rank target.
local function skillState(goal, target)
	local rank = skillRank(goal) or 0
	return rank >= target, rank < target and rank or target, target, skillName(goal), "skill"
end

local function repState(goal)
	local fn = Compat().GetFactionStanding
	if not fn then return false end
	local standing, value, barMin, barMax = fn(goal.faction)
	if not standing then return false end
	local done = Own.standingAtLeast(goal.faction, goal.standing, goal.points)
	-- Points inside the goal's standing: the count runs toward them.
	if goal.points and standing == goal.standing then
		local cur = (value or barMin or 0) - (barMin or 0)
		return done, cur < goal.points and cur or goal.points, goal.points, standingName(standing), "rep"
	end
	if barMax and barMin and barMax > barMin then
		return done, (value or barMin) - barMin, barMax - barMin, standingName(standing), "rep"
	end
	return done
end

local function achieveState(goal)
	local fn = Compat().GetAchievement
	local a = fn and fn(goal.achievement)
	if not a then return false end
	local list = a.criteria or {}
	if goal.criteria then
		local c = list[goal.criteria]
		if not c then return a.completed end
		return a.completed or c.completed, c.cur, c.max, nil, "count"
	end
	if #list == 1 then return a.completed, list[1].cur, list[1].max, nil, "count" end
	if #list == 0 then return a.completed end
	local n = 0
	for i = 1, #list do
		if list[i].completed then n = n + 1 end
	end
	return a.completed, n, #list, nil, "count"
end

local function exploredAt(goal)
	local fn = Compat().IsAreaExploredAt
	if not fn then return false end
	local x, y = liveXY(goal)
	return x and fn(goal.map, x, y) or false
end

-- Whether bag-count collect g of step s gets the one item that starts a
-- quest: the next `accept Q item I` of that item in the step, before any
-- other collect of it (the pairing GetStepView folds into one line), and that
-- quest is in the log or done. Accepting uses the item up, and a player who
-- took the quest before the route reached the step never held it there
-- (#309). (On Own: the main chunk is at 200 locals.)
function Own.starterTaken(s, g, goal)
	if (goal.count or 1) ~= 1 then return false end
	local goals = guide.steps[s].goals
	for j = g + 1, #goals do
		local a = goals[j]
		if a.item == goal.item then
			if a.t == "collect" and not a.quest then return false end
			if a.t == "accept" and not a.npc and not a.object and goalApplies(a) then
				local C = Compat()
				return C.IsOnQuest(a.quest) or questDone(a.quest) or false
			end
		end
	end
	return false
end

-- Whether the guide abandoned quest q after step s (an `abandon` goal latched,
-- or the live route is at or past one and the quest is out of the log; a step
-- the player only looks at does not count). An accept at step s then stays
-- done, so the route does not go back to the giver; a player's own abandon
-- still reopens it, and an accept after the abandon (taking it again) is not
-- done by it.
function Own.abandonedByGuide(q, s)
	local list = layoutOf(guide).abandons[q]
	if not list then return false end
	local m = ns.CharState().manual[guide.id]
	for _, a in ipairs(list) do
		if a.s >= s then
			if m and m[a.key] == true then return true end
			if computed and a.s <= computed and not Compat().IsOnQuest(q) then return true end
		end
	end
	return false
end

-- Quests that left the log after the route had passed their accept, held
-- until the player answers (Engine.LostQuestion): per character, per guide,
-- quest id -> the live step when it left (CharState().lostQuests). Such an
-- accept before that step reads done, so the live step stays where it was
-- instead of jumping back to the giver unasked.
function Own.lostHeld(q, s)
	local all = ns.CharState().lostQuests
	local mine = all and guide and all[guide.id]
	local upTo = mine and mine[q]
	return upTo ~= nil and s < upTo
end

-- A goal of a quest held that way, other than its accept (#1365): its kills,
-- collects and turn-in cannot be done without the quest, so while the window
-- asks they read as skipped (greyed, never the current goal, the arrow's or
-- a map pin's) without being skipped: the step still waits on them, and the
-- arrow leads back to the giver (Own.lostAim). Taking the quest again, or an
-- answer, ends the hold and brings them back. So does a quest in the log
-- that failed (an escort lost, a timer run out: Own.failedQuest): its goals
-- cannot be done until it is abandoned and taken again, so they are greyed
-- with "failed: abandon it and take it again" and the arrow leads to its
-- giver; the step waits as before.
function Own.lostGoal(goal)
	local q = goal.quest
	if not q or goal.t == "accept" then return false end
	if Own.failedQuest(q) then return true end
	return Own.lostHere(q)
end

-- Whether the loaded guide holds quest q for the player's answer (Engine.LostQuestion).
function Own.lostHere(q)
	local all = ns.CharState().lostQuests
	local mine = all and guide and all[guide.id]
	return mine ~= nil and mine[q] ~= nil
end

-- Whether quest q is in the log and failed. Noted (Own.wasFailed) so that
-- abandoning it to take it again sends the route back to its giver without
-- asking (Own.holdLost): that is what the failed line told the player to do.
-- Also noted until it is taken again (Own.escortFailed): an escort's giver
-- then says the escorted NPC may still be away (waypointOf's `warning`).
Own.wasFailed, Own.escortFailed = {}, {}
function Own.failedQuest(q)
	if not Compat().IsQuestFailed(q) then return false end
	Own.wasFailed[q], Own.escortFailed[q] = true, true
	return true
end

-- Whether a later, non-optional quest goal of step s (after goal g) that
-- applies to the character is done: the work a goal led to is behind the
-- player. all: every such goal is done (and the step has one). (On Own: the
-- main chunk is at 200 locals.)
function Own.laterQuestDone(s, g, all)
	local goals = guide.steps[s].goals
	local any = false
	for j = g + 1, #goals do
		local later = goals[j]
		local lt = later.t
		-- A quest goal (isQuestGoal, declared further down).
		local quest = later.quest and (lt == "accept" or lt == "turnin" or lt == "complete" or lt == "kill"
			or lt == "collect" or lt == "interact" or lt == "use" or lt == "talk")
		if quest and not later.optional and goalApplies(later) then
			local done = goalDone(s, j, later)
			if done and not all then return true end
			if all and not done then return false end
			any = true
		end
	end
	return all and any or false
end

-- Grind steps and finished quests (0.4.0, #1431: Mokii saw
-- "3,233 XP to go" in Dustwallow while carrying 7,600 XP of Brackenwall's
-- hand-ins). The XP a finished quest in the log gives the character now:
-- the client's own figure (GetQuestLogRewardXP, which Forever's UI calls),
-- else the Codex's reward at the character's share (Levels.Share), else nil.
function Own.questXp(q)
	if type(GetQuestLogRewardXP) == "function" then
		local ok, n = pcall(GetQuestLogRewardXP, q)
		if ok and type(n) == "number" and n > 0 then return n end
	end
	local Cx, Lv = ns.Codex, ns.Levels
	local rec = Cx and Cx.IsLoaded and Cx.IsLoaded() and Cx.Quest and Cx.Quest(q)
	if type(rec) == "table" and type(rec.xp) == "number" and rec.xp > 0 then
		local share = Lv and Lv.Share and Lv.Share(player.level or 1, Lv.QuestLevel(q, guide)) or 1
		return math.floor(rec.xp * share)
	end
	return nil
end

-- For `level` goal `goal` of step s: the XP of the finished quests in the
-- log that the guide hands in (for the character, not skipped, not done)
-- after s and before the level is next needed (the first later step with a
-- `level` goal of its own, or an accept above the character's level), and
-- whether that covers what is left to earn (Own.xpLeft). Covered, the goal
-- reads done ("hand in first"): the route moves on to those hand-ins, and a
-- later `level` goal or `when level<N` step still holds the player if the
-- quests fall short. Kept per evaluation (Own.coverOf).
Own.coverOf = setmetatable({}, { __mode = "k" }) -- goal -> { gen, guide, xp, covered }
-- An old guide contains its goals. A strong reference from a cached answer to
-- that guide would keep the weak goal key (and the whole guide) alive in Lua 5.1.
Own.coverValues = { __mode = "v" }
Own.readyNow = { gen = -1, set = {} } -- the finished quests in the log, per evaluation
function Own.levelCover(s, goal)
	local c = Own.coverOf[goal]
	if c and c.gen == generation and c.guide == guide then return c.xp, c.covered end
	local C, r = Compat(), Own.readyNow
	if r.gen ~= generation then
		local set = {}
		for _, q in ipairs(C.GetLogQuests()) do
			if C.IsQuestReadyForTurnIn(q) then set[q] = true end
		end
		r.gen, r.set = generation, set
	end
	local ready = r.set
	local xp, seen = 0, {}
	if next(ready) ~= nil then
		local steps, lvl = guide.steps, player.level or 1
		for i = s + 1, #steps do
			local step = steps[i]
			if stepApplies(step) and not isSkipped(i) then
				local stop = false
				for j, other in ipairs(step.goals) do
					local t, q = other.t, other.quest
					if (t == "level" or t == "accept" or (t == "turnin" and q and ready[q] and not seen[q])) and goalApplies(other) and not Own.goalSkipped(i, j) then
						if t == "level" or (t == "accept" and (tonumber(other.minLevel) or 0) > lvl) then
							stop = true
						elseif t == "turnin" and not goalDone(i, j, other) then
							seen[q] = true
							xp = xp + (Own.questXp(q) or 0)
						end
					end
				end
				if stop then break end
			end
		end
	end
	local left = Own.xpLeft(goal)
	local covered = left ~= nil and xp > 0 and xp >= left
	if not c then
		c = setmetatable({}, Own.coverValues)
		Own.coverOf[goal] = c
	end
	c.gen, c.guide, c.xp, c.covered = generation, guide, xp, covered
	return xp, covered
end

-- A `use` with no quest whose work the step's next quest goal counts more
-- than once, one count per use: tame a kodo with the Kodo Kombobulator at
-- the graveyard, walk it to Smeed's camp and talk to it, five times (Kodo
-- Roundup, #2666). Once the item is used (Own.latchCast) the use reads done
-- until that goal counts one more (the arrow goes on to the camp), then it
-- is open again (back to the graveyard). A use with no count after it for
-- USE_HOLD seconds opens again too (the kodo died or wandered off): in
-- players' recordings the walk back took at most 298 seconds (309 kodos,
-- median 60). Kept for the session: after a /reload the use is open until
-- it is used again. Own.useFeed(s, g) -> j, goal of that quest goal | nil.
Own.USE_HOLD = 300
Own.useHeld = {} -- "<guide>:<s>:<g>" -> { n = the goal's count at the use, at = GetTime() }
function Own.useFeed(s, g)
	local goals = guide.steps[s].goals
	local goal = goals[g]
	if not goal or goal.t ~= "use" or goal.quest or goal.optional or not goal.item then return nil end
	for j = g + 1, #goals do
		local later = goals[j]
		if later.quest and not later.optional and goalApplies(later) then
			if not (later.oi and (later.t == "talk" or later.t == "kill" or later.t == "interact")) then return nil end
			local done, _, max = goalDone(s, j, later)
			if done or (max or 0) <= 1 then return nil end
			return j, later
		end
	end
	return nil
end
function Own.useHolds(s, g)
	local key = guide.id .. ":" .. s .. ":" .. g
	local h = Own.useHeld[key]
	if not h then return false end
	local j, feed = Own.useFeed(s, g)
	local cur
	if j then
		local _, c = goalDone(s, j, feed)
		cur = c
	end
	if not cur or cur > h.n or GetTime() - h.at > Own.USE_HOLD then
		Own.useHeld[key] = nil
		return false
	end
	return true
end

-- A guide's `use <item>` goals by item, in step and goal order ({ k, j }
-- pairs), listed once per guide: the scan to a later step then costs only the
-- steps that use the item, not every step after the gather (#4356).
Own.useGoals = setmetatable({}, { __mode = "k" })
function Own.useGoalsOf(item)
	local byItem = Own.useGoals[guide.steps]
	if not byItem then
		byItem = {}
		for k, step in ipairs(guide.steps) do
			for j, later in ipairs(step.goals) do
				if later.t == "use" and later.item then
					local list = byItem[later.item]
					if not list then list = {}; byItem[later.item] = list end
					list[#list + 1] = { k, j }
				end
			end
		end
		Own.useGoals[guide.steps] = byItem
	end
	return byItem[item]
end

-- Whether a later goal of step s (or of a later applying step, #4356:
-- Thunderhorn Water Well's Tender Strider Meat used on Kyle in Bloodhoof
-- Village on the next step) uses the item untied collect goal g gathers
-- (`use <item>`) and is done: the collect is then done too, so a quest whose
-- work was the use, done before (Trial of the Lake's Shrine Bauble for a
-- Druid who did the chain, #2099), never leaves the collect holding the step
-- and the trip to it. A gather whose item another item's use spends
-- (`spentBy`, Lookup's steps: four Coalesced Mana Crystals before each of
-- Powering the Pylons' pylons, the Pile of Pylon Parts' repair using them up,
-- #4270) goes with the first use of that item after it.
function Own.usedLaterDone(s, g, goal)
	local uses = Own.useGoalsOf(goal.spentBy or goal.item)
	if not uses then return false end
	local steps = guide.steps
	local prev = Own.asking[s]
	Own.asking[s] = true
	local done = false
	for _, at in ipairs(uses) do
		local k, j = at[1], at[2]
		if (k == s and j > g) or (k > s and stepApplies(steps[k])) then
			local later = steps[k].goals[j]
			if goalApplies(later) then
				done = goalDone(k, j, later) and true or false
				break
			end
		end
	end
	Own.asking[s] = prev
	return done
end

-- Whether a later goal of step s is for a quest that uses the item untied
-- collect goal g gathers without asking for it (QuestDB.UsesOnly), with that
-- quest ready to hand in or handed in (a `complete` or `turnin` also by its own
-- state): the collect is then done too. The quest's objective is what the item
-- becomes (seven Living Rot ground into To Kill With Purpose's Coagulated Rot,
-- #3565; Pamela's Doll joined from its head and two sides, the step's `collect`
-- of the doll, #3556; Witherbark Skulls on Nimboya's Pike; the two halves of
-- the Good Luck Charm), so a character who gathered and used the item before
-- the step came up was sent back for more.
function Own.usedQuestDone(s, g, goal)
	local Q = ns.QuestDB
	if not (goal.item and Q and Q.IsLoaded()) then return false end
	local C = Compat()
	local goals = guide.steps[s].goals
	for j = g + 1, #goals do
		local later = goals[j]
		local q = later.quest
		if q and later.t ~= "accept" and goalApplies(later) and Q.UsesOnly(q, goal.item) then
			if questDone(q) or C.IsQuestReadyForTurnIn(q) then return true end
			if (later.t == "complete" or later.t == "turnin") and goalDone(s, j, later) then return true end
		end
	end
	return false
end

-- The quests of the `turnin` goals at or after goal g of step s that ask for
-- the one item untied collect goal g gathers (QuestDB.Asks), each once: a
-- library book, whose quest the librarian offers only while the book is in
-- the bags (#4280). The collect is done once one of them is handed in: the
-- hand-in took the item. A `direct` or `repeatable` hand-in is left out: the
-- client never flags a repeatable completed, but questDone reads the
-- session's hand-ins (turnedIn) too, so one round would collect every later
-- round's item (the insignias handed in again and again). Nil for any other
-- goal, with no such hand-in, or without the quest database (read live,
-- remembered per goal once it has answered).
Own.handInsFor = setmetatable({}, { __mode = "k" })
function Own.handInsOf(s, g, goal)
	if goal.t ~= "collect" or goal.quest or not goal.item or (goal.count or 1) ~= 1 then return nil end
	local hit = Own.handInsFor[goal]
	if hit ~= nil then return hit or nil end
	local Q = ns.QuestDB
	if not (Q and Q.IsLoaded()) then return nil end
	hit = false
	for t = s, #guide.steps do
		local goals = guide.steps[t].goals
		for j = t == s and g + 1 or 1, #goals do
			local later = goals[j]
			local q = later.quest
			if later.t == "turnin" and q and not later.direct and not later.repeatable and Q.Asks(q, goal.item) then
				hit = hit or {}
				local seen = false
				for _, h in ipairs(hit) do
					if h == q then seen = true end
				end
				if not seen then hit[#hit + 1] = q end
			end
		end
	end
	Own.handInsFor[goal] = hit
	return hit or nil
end

-- Whether untied collect goal g of step s (one item at a time) feeds a later
-- `use <item> quest Q.O` of its step whose objective takes more than one and
-- is not done: each use spends the item and the next has to be fetched
-- again (Fetch 'n' Fletch: a Wood Bundle from the woodpiles, fletched into
-- one of 20 spears, #2633). Its met bag count is then not latched
-- (latchInStep), so using the item up sends the arrow back to fetch the
-- next; Own.usedLaterDone closes it with the objective.
-- A gather another item's use spends (`spentBy`, #4270) is never latched
-- either: the crystals for the second pylon are fetched again after the first
-- repair used them up, though the bags held enough for both rows before it.
function Own.refetch(s, g, goal)
	if goal.t == "collect" and not goal.quest and goal.spentBy then return true end
	if goal.t ~= "collect" or goal.quest or not goal.item or (goal.count or 1) > 1 then return false end
	local goals = guide.steps[s].goals
	for j = g + 1, #goals do
		local later = goals[j]
		if later.t == "use" and later.item == goal.item then
			if not (later.quest and later.oi) then return false end
			local done, _, max = goalDone(s, j, later)
			return not done and (max or 0) > 1
		end
	end
	return false
end

-- done, cur, max[, label, kind] for goal g of step s. Notes are never done
-- (and never block). A stored check-off (the player's tick, or a result the
-- Engine latched) is done whatever the live state says, as is a goal the
-- catch-up passed for the session (Own.passedNow); but an accept is done
-- only by the quest log (in it, completed, abandoned by the guide, or held
-- after it left the log: Own.lostHeld): a tick
-- on it never stands for the quest (#739), and its view says the quest is
-- not in the log (`notInLog`).
-- Own.doneMemo, while Engine.GetStepView builds one view: each goal's answer
-- once (the view asks it for the step's status, its groups, every goal's
-- line and the goal the arrow leads to; a goto asks the goals after it). A
-- view is built in one go: no event or timer runs in between, and nothing
-- the view does changes what a goal's answer reads (check-offs, the quest
-- log, the bags, arrivals), so a second answer would be the first. An
-- answer asked while an `either` set of step s asks its members by their own
-- state (Own.eitherIn) is not the goal's answer: it is never kept.
goalDone = function(s, g, goal)
	local memo = Own.doneMemo
	if not memo or Own.eitherIn[s] then return Own.goalDoneLive(s, g, goal) end
	local row = memo[s]
	if not row then
		row = {}
		memo[s] = row
	end
	local r = row[g]
	if r and r.goal == goal then return r[1], r[2], r[3], r[4], r[5] end
	local a, b, c, d, e = Own.goalDoneLive(s, g, goal)
	row[g] = { a, b, c, d, e, goal = goal }
	return a, b, c, d, e
end
-- Where the player stands against the run of a dungeon pick-up guide's way in (goal.run, the
-- dungeon's key): "in" inside that dungeon, "back" out of it before the run is over
-- (Dungeons.Run.BackIn: the way leads back in), nil otherwise or for another goal.
function Own.backIn(goal)
	local R = goal.run and ns.Dungeons and ns.Dungeons.Run
	if not R then return nil end
	if R.Key() == goal.run then return "in" end
	return R.BackIn(goal.run) and "back" or nil
end

-- The player's own tick on goal g of step s (not a result the Engine latched).
function Own.ticked(s, g)
	local m = ns.CharState().manual[guide.id]
	return m ~= nil and m[Own.key(s, g)] == "tick"
end

function Own.goalDoneLive(s, g, goal)
	local t = goal.t
	local C = Compat()
	-- One of a set (`either`): done once any other goal of the set is.
	if goal.either and Own.eitherDone(s, g) then return true end
	-- A generated errand represents this quest-log attempt, even if an
	-- earlier attempt is in completion history or has a stored check-off.
	-- Keep questDone's history intact for prerequisites and predicates.
	if t == "turnin" and goal.currentLog then return not C.IsOnQuest(goal.quest) end
	-- A dungeon pick-up guide's way in (`run`: Dungeons/Pickup.lua): done inside the dungeon however the
	-- player got in; out of it before the run is over it leads back in, whatever arrival or latch stood,
	-- unless the player ticked it (Own.backIn, #4869).
	if goal.run then
		local back = Own.backIn(goal)
		if back == "in" then return true end
		if back == "back" and not Own.ticked(s, g) then return false end
	end
	if t ~= "accept" and checked(s, g) then return true end
	if Own.freshGoal(goal) then return false end
	local now = Own.passedNow[guide.id]
	if now and now[Own.key(s, g)] then return true end
	-- A repeatable's accept and work, its round handed in (Own.roundHanded, #3334).
	if goal.quest and t ~= "turnin" and t ~= "abandon" and Own.roundHanded(s, goal.quest) then return true end
	if t == "accept" then
		return C.IsOnQuest(goal.quest) or questDone(goal.quest) or Own.abandonedByGuide(goal.quest, s) or Own.lostHeld(goal.quest, s)
	elseif t == "turnin" then
		-- `direct`: only its latched QUEST_TURNED_IN (checked above), the
		-- completed flag, or a later quest goal of its step done (the Tome of
		-- Divinity handed back before the book's own quest: a hand-in from
		-- before the goal was `direct` is never flagged, so a Paladin who had
		-- done the chain was sent back to it). The session's turn-ins would
		-- close every later goal of a repeatable at the first hand-in; one
		-- hand-in closes one goal. A repeatable taken from the log
		-- (`repeatable`, #3334) likewise, by its own latch, or by its reward
		-- counted in a later quest goal of its step (Own.rewardCollected, #5197).
		if goal.direct then return (C.IsQuestCompleted(goal.quest) or Own.laterQuestDone(s, g)) and true or false end
		if goal.repeatable then return (C.IsQuestCompleted(goal.quest) or Own.rewardCollected(s, goal)) and true or false end
		return questDone(goal.quest) and true or false
	elseif t == "complete" then
		if questDone(goal.quest) or C.IsQuestReadyForTurnIn(goal.quest) then return true end
		local cur, max = Own.completeState(goal.quest)
		return false, cur, max
	elseif t == "kill" or t == "interact" or t == "use" then
		if goal.quest then return objectiveState(goal) end
		local result = guide.steps[s].goals[g + 1]
		if t == "use" and result and result.t == "collect" and not result.quest and goalApplies(result) then
			local done = goalDone(s, g + 1, result)
			return done
		end
		-- Used, its count still to come (Own.useHolds: the tamed kodo on its
		-- way to Smeed's camp, #2666).
		if t == "use" and Own.useHolds(s, g) then return true end
		-- One with no quest (the Runes of Summoning before the voidwalker,
		-- #1120): done once a later quest goal of the step is, so the work it
		-- led to, done or handed in, never leaves it holding the step.
		return Own.laterQuestDone(s, g)
	elseif t == "collect" then
		if goal.quest then
			if not (Own.bagCollect(goal) and C.IsOnQuest(goal.quest)) then
				local done, cur, max = Own.sharedCollect(goal)
				if done ~= nil then return done, cur, max, nil, "shared" end
				return objectiveState(goal)
			end
			if C.IsQuestReadyForTurnIn(goal.quest) then return true end
			return countState(goal)
		end
		if Own.starterTaken(s, g, goal) then return true end
		if Own.usedLaterDone(s, g, goal) or Own.usedQuestDone(s, g, goal) then return true end
		for _, q in ipairs(Own.handInsOf(s, g, goal) or NONE) do
			if questDone(q) then return true end
		end
		return countState(goal)
	elseif t == "buy" or t == "auction" then
		return countState(goal)
	elseif t == "goto" then
		if arrived[goal] then return true end
		-- Done once any later goal of the step is. A later goto counts by its
		-- own arrival or check-off only: whatever would make it done through
		-- its own later goals is scanned here already (recursing would make a
		-- step of n waypoints cost 2^n checks).
		local goals = guide.steps[s].goals
		local leads = true -- nothing but gotos after it: it leads into the next step
		for j = g + 1, #goals do
			local later = goals[j]
			if later.t == "goto" then
				if (arrived[later] or checked(s, j)) and goalApplies(later) then return true end
			elseif later.t ~= "note" and goalApplies(later) then
				if goalDone(s, j, later) then return true end
				leads = false
			end
		end
		-- The way into the next step (a cave's mouth, a dock): done once that
		-- step's quest work is, so work done ahead of the guide never sends the
		-- player back to the way in (#240). A goto with optional work after it
		-- is where that work is, and holds.
		return leads and Own.nextStepDone(s) or false
	elseif t == "train" and isProfessionTrain(goal) then
		-- Done once the profession's max rank reaches this rank's cap, at
		-- whichever trainer.
		local fn = C.GetSkillRank
		local _, maxRank = fn(goal.skillLine or goal.skill)
		if not maxRank and goal.skillLine and goal.skill then _, maxRank = fn(goal.skill) end
		return (maxRank or 0) >= rankCap(goal)
	elseif t == "train" and goal.class and Own.nothingToTrain() then
		return true
	elseif t == "talk" and goal.quest then
		-- The quest's objective: its line (`oi`), the ready flag or the
		-- hand-in; a talk on a line the client does not list yet is latched
		-- (Own.talkCounts).
		return objectiveState(goal)
	elseif t == "talk" or t == "train" or t == "vendor" then
		-- Interactions during the step are stored as check-offs (see latch).
		return false
	elseif t == "task" then
		-- Done only by the player's tick (checked above).
		return false
	elseif t == "wait" then
		-- Its countdown starts once the goals before it are done (Own.startWaits).
		local secs = tonumber(goal.seconds) or 0
		local at = Own.waitStart[goal]
		if not at then return false, secs, secs, nil, "wait" end
		local left = secs - (GetTime() - at)
		if left <= 0 then return true end
		return false, math.ceil(left), secs, nil, "wait"
	elseif t == "abandon" then
		return not C.IsOnQuest(goal.quest)
	elseif t == "destroy" then
		return (C.GetItemCount(goal.item) or 0) == 0
	elseif t == "deposit" then
		-- In the bank: with a count, the bank holds that many; without, the bags hold none.
		local bags = C.GetItemCount(goal.item) or 0
		if not goal.count then return bags == 0 end
		local banked = (C.GetItemCount(goal.item, true) or 0) - bags
		return banked >= goal.count, banked < goal.count and banked or goal.count, goal.count
	elseif t == "equip" then
		-- The item is worn; `off`: it is not.
		if isManual(goal) then return false end
		local worn = C.IsItemEquipped(goal.item)
		if worn == nil then return false end
		return worn ~= (goal.off == true)
	elseif t == "money" then
		return C.GetMoney() >= (goal.money or 0)
	elseif t == "sethome" then
		-- `sethome nearest` has no location: binding during the step latches it.
		if not goal.location then return false end
		-- Bound at the goal's inn (its innkeeper, else the inn its location
		-- names, in Nav/Travel.lua's data) by any of: the inn Travel finds for
		-- the bind location (the innkeeper learned at bind time, else the inn
		-- whose area the client names so, else its English names); the bind
		-- location reading as that inn's or the goal's area in the client's
		-- language; last, as its English location.
		local nav = ns.Nav
		local want = nav and nav.FindInn and nav.FindInn(goal.npc, goal.location)
		if want and nav.BoundInn and nav.BoundInn() == want then return true end
		local loc, areaName = C.GetBindLocation(), C.GetAreaName
		if areaName and (same(loc, areaName(want and want.area)) or same(loc, areaName(goal.area))) then return true end
		return same(loc, goal.location)
	elseif t == "enter" then
		-- In the zone or area: its zone or subzone text (inPlace), on the
		-- ground: a taxi passing over it is not there, landing in it is.
		return inPlace(goal) and not C.IsOnTaxi()
	elseif t == "hearth" or t == "fly" then
		-- A hearth is done in its place however the player got there (a flight
		-- that lands in the town counts), but only on the ground: a taxi passing
		-- over the town on its way elsewhere is not there.
		if (inPlace(goal) and (t == "fly" or not C.IsOnTaxi())) or (t == "fly" and Own.landingReached(goal)) then return true end
		-- Done once any later goal of the step is, like goto: a hearth followed
		-- by a flight is behind the player once the flight lands. Later travel
		-- goals count by their own place or check-off only (no recursion).
		local goals = guide.steps[s].goals
		for j = g + 1, #goals do
			local later = goals[j]
			if goalApplies(later) then
				local lt = later.t
				if lt == "hearth" or lt == "fly" then
					if inPlace(later) or checked(s, j) then return true end
				elseif lt == "goto" then
					if arrived[later] or checked(s, j) then return true end
				elseif lt ~= "note" and goalDone(s, j, later) then
					return true
				end
			end
		end
		return false
	elseif t == "getfp" then
		return Own.fpKnown(goal)
	elseif t == "level" then
		if Own.levelReached(goal.level, goal.frac) then return true end
		-- Finished quests the guide hands in before the level is needed cover
		-- it: hand them in first (Own.levelCover).
		if s >= 1 then
			local _, covered = Own.levelCover(s, goal)
			if covered then return true end
			-- A level before its step's quest work gates that work (#3165: the
			-- Minor Manifestation of Fire at 13, #2921: The Affray at 32). Once
			-- every quest goal after it is done, done at a lower level than the
			-- gate asked, it has nothing left to hold.
			if Own.laterQuestDone(s, g, true) then return true end
		end
		return false
	elseif t == "skill" then
		if isManual(goal) then return false end
		return skillState(goal, goal.level)
	elseif t == "cast" then
		-- Ticked by the cast itself (Own.latchCast) or the player; else done
		-- once a later quest goal of its step is, as a use with no quest: a
		-- cast the latch never saw (made before its step was open) held the
		-- step with nothing to point at, the quest it served long handed in
		-- (#4972: The Goddess Provides' racial spells in Teldrassil).
		return s >= 1 and Own.laterQuestDone(s, g) or false
	elseif t == "buff" then
		-- The aura is on the player; `off`: it is gone.
		if isManual(goal) then return false end
		local has = C.PlayerHasAura(goal.spell)
		if has == nil then return false end
		return has ~= (goal.off == true)
	elseif t == "learn" then
		if isManual(goal) then return false end
		return C.IsSpellKnown(goal.spell)
	elseif t == "spec" then
		-- Known, or picked in the guide window before it is learned (Own.specState).
		return Own.specHolds(goal.spell, goal.specs)
	elseif t == "way" then
		-- The player's pick of the guide's ways (Own.wayPick).
		return Own.wayPick() == goal.way
	elseif t == "craft" then
		local mode = craftMode(goal)
		if mode == "skill" then return skillState(goal, goal.untilSkill) end
		if mode == "count" then return countState(goal) end
		return false
	elseif t == "rep" then
		if isManual(goal) then return false end
		return repState(goal)
	elseif t == "explore" then
		return arrived[goal] or exploredAt(goal)
	elseif t == "die" then
		return arrived[goal] and true or false
	elseif t == "achieve" then
		if isManual(goal) then return false end
		return achieveState(goal)
	end
	return false -- note
end

local function blocks(goal)
	return goal.t ~= "note" and not goal.optional
end

-- `either` (format 11) marks a set of goals in a step, any one of which is
-- enough: once one of them that applies to the character is done, the others
-- count as done too, so the step never waits for more than one. Each of the
-- others is asked by its own state only (Own.ownDone), never through the set
-- again.
function Own.eitherDone(s, g)
	if Own.eitherIn[s] then return false end
	local goals = guide.steps[s].goals
	for j = 1, #goals do
		local other = goals[j]
		if j ~= g and other.either and goalApplies(other) and Own.ownDone(s, j, other) then return true end
	end
	return false
end

-- goalDone for goal g of step s by its own state, its `either` set aside:
-- what to store for it (a latch), where the character's own quest progress
-- is (placement), and what its set asks each member. Own.eitherIn marks the
-- steps whose set is being asked, restored on every way out.
Own.eitherIn = {}
function Own.ownDone(s, g, goal)
	if not goal.either then return goalDone(s, g, goal) end
	local was = Own.eitherIn[s]
	Own.eitherIn[s] = true
	local ok, done, cur, max, label, kind = pcall(goalDone, s, g, goal)
	Own.eitherIn[s] = was
	if not ok then error(done, 0) end
	return done, cur, max, label, kind
end

-- A `vendor` check-off beside other work of its step is a stop on the way,
-- not work of its own: it holds the step only while no other goal that
-- holds it applies to the character. A step of nothing but vendor
-- check-offs still waits for the merchant window (or the player's tick or
-- skip); one with hand-ins beside it is done with them, whether the player
-- sold or not. The line stays listed, and leads the arrow in its turn,
-- while the step is live. (On Own: the main chunk is at Lua's 200 locals.)
function Own.sideVendor(s, goal)
	if goal.t ~= "vendor" then return false end
	for _, other in ipairs(guide.steps[s].goals) do
		if other.t ~= "vendor" and blocks(other) and goalApplies(other) then return true end
	end
	return false
end

-- Whether goal (of step s) holds the step until it is done: not a note,
-- not optional, not a vendor check-off beside other work (Own.sideVendor),
-- not a carried accept the route passed (Own.carryPassed).
function Own.holds(s, goal)
	return blocks(goal) and not Own.sideVendor(s, goal) and not Own.carryPassed(s, goal)
end

-- An accept an earlier guide passed for the character's level, put in here by
-- the plan (Own.carryChains: step s is a feeder step), that the route has
-- passed in this guide while it waited (Own.noteWaits: the wait's `passed`).
-- It never pulls the route back: reached later, the level leaves it waiting
-- for the next pass of its giver, a later guide's plan or While you're here
-- (Own.hereBuild) in this one.
function Own.carryPassed(s, goal)
	if goal.t ~= "accept" or not guide.steps[s].feeder then return false end
	local t = Own.waitList()
	local w = t and t[goal.quest]
	return w ~= nil and w.passed == guide.id
end

-- Every goal of step s that holds the route is done (or cannot be done).
function Own.goalsDone(s)
	local goals = guide.steps[s].goals
	for g = 1, #goals do
		local goal = goals[g]
		if Own.holds(s, goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(s, g, goal) then return false end
	end
	return true
end

-- Own.passMemo, while Own.countProgress counts: each step's answer once (its
-- travel checks ask the steps after it again: Own.travelOnto), as
-- Own.doneMemo keeps each goal's.
local function stepDoneLive(s)
	-- The route passes over an along step (Own.alongListed), a via step (a
	-- leveling step of places only: a hint on the way to the step after it,
	-- Own.viasOf), a hearth-only one (Own.hearthOnly: the arrow's route
	-- hearths when it pays), a travel step the route flies past
	-- (Own.flightPassed), a walk to a stop that holds nothing for the character
	-- (Own.stopEmpty), a walk to a boat, zeppelin or portal the player is
	-- already across (Own.alreadyAcross), a kept step of places only whose
	-- step after it is done (Own.keepPassed) and a step under a section the
	-- player's skill has passed (Own.sectionPassed).
	if guide.steps[s].along or guide.steps[s].via or Own.hearthOnly(guide.steps[s]) or Own.sectionPassed(s) then return true end
	-- Waits for the player's answer (a group quest, a dungeon).
	if Own.groupPending(guide.steps[s]) or Own.dungeonPending(guide.steps[s]) then return false end
	return Own.goalsDone(s) or Own.flightPassed(s) or Own.stopEmpty(s) or Own.alreadyAcross(s) or Own.keepPassed(s)
end
local function stepDone(s)
	local m = Own.passMemo
	if not m then return stepDoneLive(s) end
	local r = m.done[s]
	if r == nil then
		r = stepDoneLive(s) and true or false
		m.done[s] = r
	end
	return r
end

-- `when done <label>` (format 5): the step so labelled applies and its goals
-- are done, and it was not skipped (by the player, a failed `when` or a
-- `skipto` jump). An along step counts by its own goals. A step whose own
-- `when` asks, through other steps, whether it is done is not (Own.asking).
Own.asking = {}
-- A via step (Own.viasOf) is done once the route is past it: the live step
-- comes after it.
function Own.labelDone(label)
	local s = guide and Own.marksOf().labels[label]
	if not s or isSkipped(s) or Own.asking[s] then return false end
	if guide.steps[s].via then return stepApplies(guide.steps[s]) and computed ~= nil and computed > s end
	Own.asking[s] = true
	local ok = stepApplies(guide.steps[s]) and Own.goalsDone(s)
	Own.asking[s] = nil
	return ok
end

-- Bag-count goals (non-quest buy/auction/collect, count-mode craft, money,
-- abandon, destroy), latched within their own step so using the items up
-- does not reopen it.
local function isBagCount(goal)
	if Own.freshGoal(goal) then return false end
	return goal.t == "buy" or goal.t == "auction" or (goal.t == "collect" and (not goal.quest or Own.bagCollect(goal)))
		or (goal.t == "craft" and craftMode(goal) == "count") or goal.t == "money"
		or goal.t == "abandon" or goal.t == "destroy" or goal.t == "deposit"
end

-- Quest goals checked live from the quest log.
local QUEST_VERBS = { accept = true, turnin = true, complete = true }
local function isQuestGoal(goal)
	return goal.quest and (QUEST_VERBS[goal.t] or goal.t == "kill" or goal.t == "collect"
		or goal.t == "interact" or goal.t == "use" or goal.t == "talk")
end

-- Whether the step after s that applies to the character is done with quest
-- work done in it, as anchorStep counts it: a step passed only because its
-- quests are unavailable (their goals are not done then), or with no quest
-- goal (`train`, `level`, travel), is no sign the player went there; nor are
-- class and race steps and goals (`only`), whose quests run on their own
-- schedule (The Islander, taken by a Warrior anywhere, does not put him in
-- Orgrimmar). A step the player skipped vouches for nothing. (On Own: the
-- main chunk is at 200 locals.)
function Own.nextStepDone(s)
	local steps = guide.steps
	local sk = skippedFor(guide.id)
	for n = s + 1, #steps do
		local step = steps[n]
		if stepApplies(step) then
			if step.only or (sk and sk[n]) then return false end
			for g, goal in ipairs(step.goals) do
				if not goal.only and blocks(goal) and isQuestGoal(goal) and goalApplies(goal) and goalDone(n, g, goal) then
					return stepDone(n)
				end
			end
			return false
		end
	end
	return false
end

-- The quests guide `id` offers that an earlier release's route offered in
-- another leveling guide of its faction, not in this one (ns.LegacyMovedIn,
-- forge guide legacy-steps), as a set, built once per guide. A character who
-- played that route may have done them before ever reaching this guide.
Own.movedInSets = {}
function Own.movedIn(id)
	local set = Own.movedInSets[id]
	if set then return set end
	set = {}
	local list = ns.LegacyMovedIn and ns.LegacyMovedIn[id]
	for q in ((type(list) == "string" and list or "") .. ","):gmatch("(%d+),") do set[tonumber(q)] = true end
	Own.movedInSets[id] = set
	return set
end

-- The last step with quest progress in the live quest log, or 0: a done quest
-- goal, or an objective with some progress. The route has demonstrably got
-- that far. Class and race steps and goals (`only`) and optional goals are no
-- evidence: class chains and item-started quests run on their own schedule (a
-- Warlock may finish the succubus chain long before the route reaches it).
-- After an update (`added`, Own.noteAdded), only what the save's guide had
-- in place counts (Own.goalMoved). In a tab an update reworked (`fromTab`,
-- Own.logPlaced), a quest an earlier release offered in another guide counts
-- too: the tab's old guide is where the player took it. Its steps the save
-- had are read in the save's order first (Own.reworkedOrder): the last of
-- them with progress, where the player's own route had got (0.4.1.1 -> 0.4.3,
-- Alliance Burning Steppes: Azshara, played first, moved to the end; read in
-- the new order, its done work put the player at the end and everything
-- before passed, the guide read as done).
local function anchorStep(added, fromTab)
	local steps = guide.steps
	-- Progress counts only on a quest the guide offers before (or at) that
	-- goal: a quest taken in another guide (or further on in this one) is no
	-- sign of where the player is in this guide. Fitz, 0.3.6: Tincho, a Horde
	-- Warrior at 28.7 carrying Dangerous! (567) from the 22-24 Hillsbrad visit,
	-- was put at Tarren Mill in Hillsbrad 29-32: that quest's done kills at the
	-- Azurelode Mine (step 32) passed the flight to the Crossroads, Orgrimmar,
	-- training and the Undercity, at every load. Nor does a quest an earlier
	-- release's route offered in another guide (Own.movedIn): 0.4.0 offers
	-- Dangerous! and Lydon's 509 on Hillsbrad 30-40's first Tarren Mill stop,
	-- so Tincho's old-route progress put him there again. A player who went
	-- that way in this guide keeps its passed travel and training in the save
	-- (CharState().manual), so a reload does not send them back.
	local offered = {}
	for s, step in ipairs(steps) do
		for _, goal in ipairs(step.goals) do
			if goal.t == "accept" and goal.quest and not offered[goal.quest] then offered[goal.quest] = s end
		end
	end
	local moved = not fromTab and Own.movedIn(guide.id) or NONE
	local function progress(s)
		local step = steps[s]
		if step.only then return false end
		for g, goal in ipairs(step.goals) do
			if not goal.only and not goal.optional and isQuestGoal(goal) and goalApplies(goal)
				and (goal.direct or (goal.quest and offered[goal.quest] and offered[goal.quest] <= s and not moved[goal.quest]))
				and not (added and Own.goalMoved(added, s, goal)) then
				local done, cur = Own.ownDone(s, g, goal)
				if done or (goal.oi and (cur or 0) > 0) then return true end
			end
		end
		return false
	end
	for _, s in ipairs(fromTab and Own.savedOrder() or NONE) do
		if progress(s) then return s end
	end
	for s = #steps, 1, -1 do
		if progress(s) then return s end
	end
	return 0
end

-- The loaded guide's steps that a reworked tab's save had (Own.reworkedOrder,
-- noted by checkShape), last first in the save's order, in the loaded guide's
-- numbers (a plan made since, Own.feedTabs, matched by step keys); {} without.
Own.reworkedOrder = {}
function Own.savedOrder()
	local o = Own.reworkedOrder[guide.id]
	if not o then return {} end
	local m
	if o.guide ~= guide then m = Own.matchSteps(Own.stepKeys(o.guide), Own.stepKeys(guide)) end
	local out = {}
	for i = #o.at, 1, -1 do
		local j = o.at[i]
		if m then j = m[j] end
		if j then out[#out + 1] = j end
	end
	return out
end

-- The catch-up (#2620): what Forever pays for a quest at the character's
-- level (Own.payShare) and the walk it costs decide what the guide leaves
-- out. A quest still paying full XP is never left out. One paying less (6
-- levels or more below the character) is left out when it is a detour: the
-- walk from the nearest place of the route's own work to each of its places
-- and back takes more than DETOUR_SEC (forge-sim's DETOUR_CHEAP_SEC: a detour
-- that short keeps a quest paying half worth the route's time, its work at 6
-- levels and more over its mobs going fast). On the way, it stays, its XP
-- per minute at least the route's.
--
-- Behind the last quest progress (anchor), such an accept not taken yet is
-- left out, unless a quest worth doing needs it first (down the guide and the
-- guides after it). Worth doing: an accept that is not grey (Own.greyOut),
-- behind the anchor only one not left out. A quest in the log by the same
-- rules ("log"): left out while not done, kept once it only has to be handed
-- in. A grey accept not taken is greyNeed's. Only for leveling guides, with
-- "Skip grey quests" on. -> out ({ [q] = true | "log" }), why ({ [q] = {
-- share (Own.payShare), secs (the detour, seconds; nil: no place of it
-- known) } }: the guide window's "left out here" says it, Engine.LeftOutHere).
Own.DETOUR_SEC = 60

-- A goal's place in world yards: continent, x, y; nil when it has none.
local function worldPoint(goal)
	local map, x, y, f = posOf(goal)
	if not (map and x and y) then return nil end
	return Compat().MapToWorld(map, x, y, f)
end

-- The walk each quest of `cand` ({ [q] = true }) adds to the loaded guide's
-- route (Own.catchUp), in seconds: from the nearest place of the route to
-- each of its places and back (HERE_WINDING over the straight line, at
-- HERE_SPEED). The route's places: every goal of a step `ahead(s)` holds for,
-- and every goal of a quest still to do that is no candidate and not left
-- out as grey (greyNeed). A quest's own: its goals for the character (no
-- accept once it is in the log). -> { [q] = seconds (math.huge: no place of
-- the route on its continent) }, nil for a quest with no place known.
function Own.detours(cand, ahead)
	local C = Compat()
	local accepts = layoutOf(guide).accepts
	local route, own = {}, {}
	for s, step in ipairs(guide.steps) do
		if stepApplies(step) then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				local mine = q and cand[q]
				local use = Guides.Matches(goal.only, player)
				if use and mine then
					use = not (goal.t == "accept" and C.IsOnQuest(q))
				elseif use then
					local a = q and accepts[q] and accepts[q][1]
					if q then
						use = (ahead(s) or isQuestGoal(goal)) and not questDone(q) and not (a and greyNeed(a.goal) == false)
					else
						use = ahead(s)
					end
				end
				local c, x, y = nil, nil, nil
				if use then c, x, y = worldPoint(goal) end
				if c then
					local list
					if mine then
						list = own[q] or {}
						own[q] = list
					else
						list = route
					end
					list[#list + 1] = { c, x, y }
				end
			end
		end
	end
	local secs = {}
	for q, places in pairs(own) do
		local sum = 0
		for _, p in ipairs(places) do
			local best = math.huge
			for _, r in ipairs(route) do
				if r[1] == p[1] then
					local d = (r[2] - p[2]) ^ 2 + (r[3] - p[3]) ^ 2
					if d < best then best = d end
				end
			end
			sum = sum + 2 * math.sqrt(best) * Own.HERE_WINDING / Own.HERE_SPEED
		end
		secs[q] = sum
	end
	return secs
end

-- Of the quests `cand` ({ [q] = true }), the ones that are a detour
-- (Own.detours over DETOUR_SEC, or no place known): { [q] = true }, and each
-- detour's seconds.
local function awayOf(cand, ahead)
	local secs, away = Own.detours(cand, ahead), {}
	for q in pairs(cand) do
		if not (secs[q] and secs[q] <= Own.DETOUR_SEC) then away[q] = true end
	end
	return away, secs
end

-- The catch-up's detours, settled: a candidate a quest worth doing needs
-- (worthOf(away) -> the accepts worth doing, Own.needsFrom down the chain)
-- is no candidate any more but part of the route, so the detours of the rest
-- are worked out again from it (Thistlefur's Between a Rock and a
-- Thistlefur, which King of the Foulweald needs, then takes the way past the
-- other Thistlefur quests). `cand` keeps only the quests still to judge. ->
-- away, secs as awayOf
local function settle(cand, ahead, worthOf)
	local pres = Own.chainOf(guide).pres
	local away, secs
	for _ = 1, 4 do
		away, secs = awayOf(cand, ahead)
		local needs, more = Own.needsFrom(pres, worthOf(away)), false
		for q in pairs(needs) do
			if cand[q] then
				cand[q], more = nil, true
			end
		end
		if not more or not next(cand) then break end
	end
	return away, secs
end

function Own.catchUp(anchor, level)
	local _, top = Guides.Levels(guide, player and player.faction)
	if top and level >= top + 2 then return Own.catchUpPast(level) end
	local out, why = {}, {}
	if anchor <= 1 then return out, why end
	local C = Compat()
	local steps = guide.steps
	-- Accepts behind the anchor paying less than full XP: open, or in the log and not done.
	local cand, list = {}, {}
	for s = 1, anchor - 1 do
		if stepApplies(steps[s]) then
			for _, goal in ipairs(steps[s].goals) do
				local q = goal.quest
				if (goal.t == "accept" or goal.direct) and q and not cand[q] and not goal.optional and Guides.Matches(goal.only, player)
					and not questDone(q) and Own.payShare(goal.qlvl, level) < 1 then
					local onQuest = C.IsOnQuest(q)
					if (onQuest and not C.IsQuestReadyForTurnIn(q)) or (not onQuest and not Own.greyOut(goal.qlvl, level)) then
						cand[q] = true
						list[#list + 1] = goal
					end
				end
			end
		end
	end
	if not next(cand) then return out, why end
	local stepOf = layoutOf(guide).stepOf
	local chain = Own.chainOf(guide)
	local away, secs = settle(cand, function(s) return s >= anchor end, function(away)
		local worth = {}
		for _, goal in ipairs(chain.accepts) do
			local s = stepOf[goal]
			if not Own.greyOut(goal.qlvl, level) and not (s and s < anchor and away[goal.quest]) then worth[#worth + 1] = goal end
		end
		return worth
	end)
	for _, goal in ipairs(list) do
		local q = goal.quest
		if cand[q] and away[q] then
			out[q] = C.IsOnQuest(q) and "log" or true
			why[q] = { share = Own.payShare(goal.qlvl, level), secs = secs[q] }
		end
	end
	return out, why
end

-- In a guide the character is past (2 levels over its top), going back is a
-- detour unless the guide's own work still worth it takes them there: every
-- accept paying less than full XP and not taken yet is left out when it is a
-- detour from the quests that still pay it all (Own.detours), unless one of
-- those in this guide needs it, or at least CHAIN_WORTH quests paying full XP
-- need it down the chain (The Tower of Althalaxx at 30: five low quests in
-- Darkshore lead to four at 28 and 31 in Ashenvale, so the chain stays). A
-- quest in the log by the same rules, kept once it only has to be handed in.
-- -> out, why as Own.catchUp.
Own.CHAIN_WORTH = 3
function Own.catchUpPast(level)
	local C = Compat()
	local chain = Own.chainOf(guide)
	local cache = chainNeedsCache[guide.steps]
	local key = "past:" .. level
	local counts = cache[key]
	if not counts then
		-- For each quest, how many distinct accepts paying full XP need it.
		counts = {}
		local targets = {}
		for _, goal in ipairs(chain.accepts) do
			if goal.qlvl and Own.payShare(goal.qlvl, level) >= 1 and not targets[goal.quest] then
				targets[goal.quest] = true
				local seen, queue, head = { [goal.quest] = true }, { goal.quest }, 1
				while queue[head] do
					local q = queue[head]
					head = head + 1
					for _, list in ipairs(chain.pres[q] or NONE) do
						for _, p in ipairs(list) do
							if not seen[p] then
								seen[p] = true
								counts[p] = (counts[p] or 0) + 1
								queue[#queue + 1] = p
							end
						end
					end
				end
			end
		end
		cache[key] = counts
	end
	local cand, list = {}, {}
	for _, step in ipairs(guide.steps) do
		if stepApplies(step) then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				if (goal.t == "accept" or goal.direct) and q and not cand[q] and goal.qlvl and Own.payShare(goal.qlvl, level) < 1 and not goal.optional
					and Guides.Matches(goal.only, player) and not questDone(q)
					and (counts[q] or 0) < Own.CHAIN_WORTH
					and not (C.IsOnQuest(q) and C.IsQuestReadyForTurnIn(q)) then
					cand[q] = true
					list[#list + 1] = goal
				end
			end
		end
	end
	local out, why = {}, {}
	if not next(cand) then return out, why end
	local stepOf = layoutOf(guide).stepOf
	local away, secs = settle(cand, function() return false end, function(away)
		local worth = {}
		for _, goal in ipairs(chain.accepts) do
			if stepOf[goal] and (Own.payShare(goal.qlvl, level) >= 1 or (cand[goal.quest] and not away[goal.quest])) then worth[#worth + 1] = goal end
		end
		return worth
	end)
	for _, goal in ipairs(list) do
		local q = goal.quest
		if cand[q] and away[q] then
			-- In the log, not done: left out; done, kept to hand in.
			out[q] = C.IsOnQuest(q) and "log" or true
			why[q] = { share = Own.payShare(goal.qlvl, level), secs = secs[q] }
		end
	end
	return out, why
end

-- The first step with an accept or direct hand-in waiting for the character's
-- level (unavailableFor's "level" mark: the route passes it until then), or nil.
-- A guide that is no leveling guide waits there with nothing else left open
-- (computeCurrent): a dungeon's or an attunement's quest the level-up brings
-- back. A leveling guide finishes past it, as past an accept its giver
-- refused: its end is its last step (Own.noteEnd), not a pickup for later.
function Own.levelHoldNow()
	local steps, sk = guide.steps, skippedFor(guide.id)
	for s = 1, #steps do
		if stepApplies(steps[s]) and not (sk and sk[s]) then
			for g, goal in ipairs(steps[s].goals) do
				if (goal.t == "accept" or goal.direct) and blocks(goal) and goalApplies(goal) and not goalDone(s, g, goal) then
					local u = unavailableFor(goal)
					if u and u.reason == "level" then return s end
				end
			end
		end
	end
	return nil
end

-- Nothing the pass reads changes during it, so each quest's Own.coming is
-- worked out once (Own.comingSeen); an error still ends the pass's memo.
function Own.levelHold()
	if Own.comingSeen then return Own.levelHoldNow() end
	Own.comingSeen = {}
	local ok, hold = pcall(Own.levelHoldNow)
	Own.comingSeen = nil
	if not ok then error(hold, 0) end
	return hold
end

-- A step of a dungeon run in a leveling guide (`when dungeon`, not negated).
function Own.dungeonStep(step)
	for _, p in ipairs(step.when or NONE) do
		if p.k == "dungeon" and not p.neg then return true end
	end
	return false
end

-- Where the route waits instead of moving on to step s: an accept before s
-- waiting for a level (Own.levelHold) holds a guide that is no leveling
-- guide (a dungeon's pick-up or hand-in, an attunement: its entrance is no
-- place for a character too low for its quests) and a leveling guide's
-- dungeon run. -> step | nil
function Own.holdsBefore(s)
	if not (Own.everyStep(guide) or Own.dungeonStep(guide.steps[s])) then return nil end
	local hold = Own.levelHold()
	return hold and hold < s and hold or nil
end

-- Whether the route waits at step s for its accept waiting on a level, as
-- computeCurrent decides it: s is Own.levelHold with nothing else open on
-- it, no open step comes before it, and the first open step after it is
-- held (Own.holdsBefore: a guide that is no leveling guide, a dungeon run),
-- or none is open and the guide is no leveling guide.
function Own.waitsOnLevel(s)
	if Own.levelHold() ~= s or not stepDone(s) then return false end
	local steps, sk = guide.steps, skippedFor(guide.id)
	for k = 1, #steps do
		if k ~= s and stepApplies(steps[k]) and not (sk and sk[k]) and not stepDone(k) then
			return k > s and (Own.everyStep(guide) or Own.dungeonStep(steps[k]))
		end
	end
	return Own.everyStep(guide)
end

-- Placement: where the quest log puts the player in the guide. Runs while the
-- tab is being placed (`placing`: its guide was just loaded at login, reload,
-- in a new tab, after /polestar reset).
--
-- The start is the first open step with work the player has started (a goal
-- of a quest in the log: objectives in progress, ready to turn in) or can do
-- now (an accept their level and prerequisites allow). Steps the player
-- skipped are never the start, even with their quest in the log, and ticked
-- or skipped goals are not open work: a reload never pulls the player back to
-- what they chose to pass. Before the start (or, with none, before the last
-- quest progress), a step holds unless all its open goals are:
-- - accepts the character cannot take yet (level, prerequisite): marked
--   unavailable for the session, so they come back when the level is
--   reached or the prerequisite done (Own.clearMarks);
-- - goals the quest log cannot vouch for (goto, fly, getfp, train, vendor,
--   hearth, non-quest kill/collect...) in a step before the last quest
--   progress (anchorStep): the player is demonstrably past them;
-- - travel goals (goto, fly, hearth, explore) when the player already stands
--   within HERE yards of the start step's work: no travel needed;
-- - with the catch-up, travel goals on the way to a quest it left out, and in
--   a guide it passes whole.
-- Soft goals passed are latched. So soft steps never hold the player behind
-- quest work done further on, yet a fresh guide still begins with its
-- travel and training stops: a flight path, a hearth or training ahead of
-- the last quest progress holds, unless every quest of the guide is done,
-- or the guide is passed for the player (opened for them, Own.opened), where
-- it passes for the session only (Own.passedNow).
local function place()
	local steps, C = guide.steps, Compat()
	local level = player.level or 1
	local sk = skippedFor(guide.id)
	local catchUp = ns.Get("behavior.skipGrey") and not Own.everyStep(guide)
	Own.leftOut[guide.id], Own.leftOutWhy[guide.id] = nil, nil
	local addedAll = ns.CharState().added
	local added = type(addedAll) == "table" and addedAll[guide.id] or nil
	local fromTab = logReady and Own.logPlaced[guide.id]
	local anchor = anchorStep(added, fromTab)
	if fromTab then
		Own.logPlaced[guide.id], Own.reworkedOrder[guide.id] = nil, nil
		added = Own.noteMovedBehind(anchor) or added
	end
	if catchUp then Own.leftOut[guide.id], Own.leftOutWhy[guide.id] = Own.catchUp(anchor, level) end
	Own.passedNow[guide.id], Own.passedWhole[guide.id] = nil, nil
	local function open(s, g, goal)
		return blocks(goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(s, g, goal)
	end
	local function gated(goal)
		if goal.t ~= "accept" then return nil end
		local lvl = tonumber(goal.minLevel)
		if lvl and level < lvl then return "level" end
		if missingPre(goal) then return "pre" end
		return nil
	end
	local out = Own.leftOut[guide.id]
	-- An accept waiting for a level holds the guide (Own.levelHold).
	local start, later, anyOut = nil, Own.levelHold() ~= nil, nil
	for s = 1, #steps do
		for _, goal in ipairs(steps[s].goals) do
			if (goal.t == "accept" or goal.direct) and goal.quest and ((out and out[goal.quest]) or greyNeed(goal) == false) then anyOut = true end
		end
		if stepApplies(steps[s]) and not (sk and sk[s]) and not stepDone(s) then
			local started, doable = false, false
			for g, goal in ipairs(steps[s].goals) do
				if open(s, g, goal) then
					if goal.t == "accept" then
						-- An accept an update added behind the player is no start:
						-- an update never moves them back (Own.passAdded).
						doable = doable or (not gated(goal) and not (added and Own.goalAdded(added, s, goal)))
						-- Only a level to reach holds a guide the catch-up could
						-- pass: a missing prerequisite is often a grey quest it
						-- left out, which will never come.
						later = later or gated(goal) == "level"
					elseif isQuestGoal(goal) and C.IsOnQuest(goal.quest) then
						started = true
					end
				end
			end
			if not start and (started or doable) then start = s end
		end
	end
	local limit = start or anchor
	-- Caught up on a guide the character is past (quests left out as too low,
	-- or its top level reached) with no quest left to do, none waiting for a
	-- level or a prerequisite: it passes whole. Opened for the player (the
	-- login's pick, Start guide, a guide chained to), it then chains to the
	-- next (evaluateLoaded); opened by the player or brought back by a reload,
	-- it stays, finished.
	local _, top = Guides.Levels(guide, player and player.faction)
	local past = anyOut or (top ~= nil and level >= top)
	local whole = catchUp and not start and not later and logReady and past
	local through = whole and autoChain and Own.opened[guide.id]
	local allDone = whole and Own.allQuestsDone(guide)
	if whole then
		limit = #steps + 1
		Own.passedWhole[guide.id] = true
		if through then Own.placedThrough[guide.id] = true end
	end
	-- The last step before the start with an accept left out: the way there
	-- passes with it.
	local lastOut = 0
	for s = 1, limit - 1 do
		for _, goal in ipairs(steps[s].goals) do
			if (goal.t == "accept" or goal.direct) and goal.quest and ((out and out[goal.quest]) or greyNeed(goal) == false) then lastOut = s end
		end
	end
	local here = false
	if start and anchor < start then
		local HERE = 150 -- yards: the player stands where the start step's work is
		local c, px, py = C.GetPlayerWorldPosition()
		for g, goal in ipairs(steps[start].goals) do
			local map, x, y, f = posOf(goal)
			if c and map and x and y and open(start, g, goal) then
				local gc, gx, gy = C.MapToWorld(map, x, y, f)
				if gc == c and (gx - px) ^ 2 + (gy - py) ^ 2 <= HERE * HERE then
					here = true
					break
				end
			end
		end
	end
	local function travel(t) return t == "goto" or t == "fly" or t == "hearth" or t == "explore" or t == "die" end
	-- A soft step behind the progress passes only when the quest work it
	-- leads to is done or under way: the next quest goal for the character
	-- after it that they can do (not waiting for a level or a prerequisite),
	-- or one the catch-up left out (the way passes with it). Progress on a
	-- quest done before this guide (an earlier visit to the zone, an earlier
	-- guide that offers it too) is no sign the travel and training before
	-- the work still to do were done (the skip-ahead sweep, 0.3.6: Stranglethorn's
	-- flight to Darkshire, Feralas' zeppelin, Darkshore's boat).
	local function leadsToDone(s)
		for t = s + 1, #steps do
			-- A group quest or dungeon waiting for the player's answer (Own.groupPending,
			-- Own.dungeonPending) is no work they owe the route; nor is what an update added
			-- (Own.passAdded passes it behind the player: Barrens' Wrongly Blamed, 0.3.6).
			if stepApplies(steps[t]) and not (sk and sk[t]) and not Own.groupPending(steps[t]) and not Own.dungeonPending(steps[t]) then
				for g, goal in ipairs(steps[t].goals) do
					local q = goal.quest
					if added and Own.goalAdded(added, t, goal) then goal = nil end
					-- Leads to a quest the catch-up left out: the way passes with it.
					if goal and blocks(goal) and isQuestGoal(goal) and q and out and out[q] then return true end
					if goal and blocks(goal) and isQuestGoal(goal) and goalApplies(goal) then
						if (goal.t == "accept" or goal.direct) and greyNeed(goal) == false then return true end
						if not gated(goal) and not unavailableFor(goal) then
							-- A hand-in of a quest in the log is still to do where its NPC
							-- stands: carrying the quest is no sign the player went there
							-- (Horde Stranglethorn 40-50: Fly to Grom'gol passed for a
							-- hand-in of 1240 there).
							if goalDone(t, g, goal) then return true end
							return q ~= nil and (questDone(q) or (goal.t ~= "turnin" and C.IsOnQuest(q))) or false
						end
					end
				end
			end
		end
		return true
	end
	for s = 1, limit - 1 do
		if stepApplies(steps[s]) and not (sk and sk[s]) and not stepDone(s) then
			local goals, passes = steps[s].goals, true
			-- Soft goals this step passes: all of them behind the progress or
			-- with every quest done; travel to a quest left out or through a
			-- guide passed whole; the rest only in a guide passed for the
			-- player, for the session.
			local behind = (s < anchor and leadsToDone(s)) or allDone
			local now = not behind and through
			for g, goal in ipairs(goals) do
				local t = goal.t
				local soft = (t ~= "task" and isManual(goal)) or latchable(goal) or isBagCount(goal)
				-- What an update added holds nothing (Own.passAdded passes it).
				if open(s, g, goal) and not gated(goal)
					and not (soft and (behind or now or ((s < lastOut or whole) and travel(t))))
					and not (here and travel(t)) and not (added and Own.goalAdded(added, s, goal)) then
					passes = false
					break
				end
			end
			if passes then
				local m = manualFor(guide.id, true)
				for g, goal in ipairs(goals) do
					if open(s, g, goal) and not (added and Own.goalAdded(added, s, goal)) then
						local why = gated(goal)
						if why then
							unavailable[goal.quest] = { reason = why, accept = goal }
						elseif now and not travel(goal.t) then
							local n = Own.passedNow[guide.id] or {}
							Own.passedNow[guide.id] = n
							n[Own.key(s, g)] = true
						else
							m[s .. ":" .. g] = true
						end
					end
				end
			end
		end
	end
	-- After an update: its steps behind the player's place pass (Own.passAdded).
	Own.safely("pass", guide.id, Own.passAdded)
end

-- `skipto` jumps (format 5; docs/GUIDE_FORMAT.md, "Jumps"): the route has
-- reached step s. The first of its jumps whose predicate holds skips s and
-- every step up to the labelled one for the character, saved as "jump" in
-- CharState().skipped next to the player's skips, so the jump does not undo
-- itself when the predicate turns false later; Unskip brings a step back. A
-- step skipped already keeps its skip. Not before the quest log
-- can be read (a `!turnedin` would hold on an empty log), nor for a step the
-- player brought back (Own.keep), nor once the player went into the block
-- (Own.jumpEntered). True if the route jumped.
function Own.jump(s)
	local step = guide.steps[s]
	if not (step.skipto and logReady) then return false end
	local kept = ns.CharState().when[guide.id]
	if kept and kept[s] then return false end
	for _, k in ipairs(step.skipto) do
		local to = Own.marksOf().labels[k.to]
		if to and to > s and not Own.jumpEntered(s, k.to) and Own.predicateHolds(k.when) then
			local sk = skippedFor(guide.id, true)
			for t = s, to - 1 do
				if not sk[t] then sk[t] = "jump" end
			end
			return true
		end
	end
	return false
end

-- Whether the player went into the block a jump to label `to` passes, so it
-- is no longer theirs to take: a step before s with a jump to that label is
-- done (passed without jumping), or one up to s has quest work of theirs (a
-- quest goal done), neither skipped. A jump asks at the block's door whether
-- the player comes fresh, once; a save from a release without it is often
-- already inside (0.4.2.2 -> 0.4.3: Burning Steppes, a player who took Courier
-- Hammerfall and The Smoldering Ruins of Thaurissan in Ironforge, carrying
-- none of the quests the jump asks for, was jumped past Chillwind Camp, where
-- Courier Hammerfall's hand-in is, to Morgan's Vigil; Un'Goro Crater, one on
-- the flight to Gadgetzan, past Tanaris).
function Own.jumpEntered(s, to)
	local sk = skippedFor(guide.id)
	for t = 1, s do
		local step = guide.steps[t]
		local same = false
		for _, k in ipairs(step.skipto or NONE) do
			if k.to == to then same = true end
		end
		if same and stepApplies(step) and not (sk and sk[t]) then
			-- A via step is passed by itself, never by the player choosing the block.
			if t < s and not step.via and stepDone(t) then return true end
			for g, goal in ipairs(step.goals) do
				if isQuestGoal(goal) and not goal.optional and goalApplies(goal) and goalDone(t, g, goal) then return true end
			end
		end
	end
	return false
end

-- The player brought step s back (Unskip, Goto): a step with `when` applies
-- from now on, whatever its predicates, and one with `skipto` takes no jump
-- (CharState().when[guideId][s]).
function Own.keep(s)
	local step = guide.steps[s]
	if not (step and (step.when or step.skipto)) then return end
	local held = ns.CharState().when
	held[guide.id] = held[guide.id] or {}
	held[guide.id][s] = true
	-- Kept by the player now: no skip's undo takes it back (Own.skipRestore).
	local all = ns.CharState().skipStored
	local mine = type(all) == "table" and all[guide.id]
	for _, rec in pairs(type(mine) == "table" and mine or NONE) do
		if type(rec.steps) == "table" then rec.steps[s] = nil end
	end
end

-- First applicable, not skipped, not done step, after placing the tab when
-- it was just loaded (place). During play soft steps hold as usual, so a
-- quest taken out of order never jumps a training stop. A step the route
-- reaches may jump ahead (Own.jump), a flight step it reaches may pass to
-- the travel route (Own.flightJudged), and an accept waiting for a level
-- holds a dungeon guide or a dungeon run (Own.holdsBefore).
local function computeCurrent()
	if placing then place() end
	local steps = guide.steps
	local sk = skippedFor(guide.id)
	for s = 1, #steps do
		-- A via step's jump is taken as the route reaches it (it never is the live step).
		if steps[s].via then
			if steps[s].skipto and stepApplies(steps[s]) and not (sk and sk[s]) and Own.jump(s) then sk = skippedFor(guide.id) end
		-- The live step stays while the group waits on it (Own.partyHold).
		elseif stepApplies(steps[s]) and not (sk and sk[s]) and (not stepDone(s) or (s == computed and Own.partyHold(s))) then
			local hold = Own.holdsBefore(s)
			if hold then
				return hold
			elseif Own.jump(s) then
				sk = skippedFor(guide.id)
			elseif not Own.flightJudged(s) then
				return s
			end
		end
	end
	-- Nothing else open: a guide that is no leveling guide waits at an accept
	-- the level-up brings back (Own.levelHold).
	return Own.everyStep(guide) and Own.levelHold() or nil
end

-- The accepts of step s the route moves past because the character is under
-- their quest's level (unavailableFor's "level" mark) wait for it
-- (Own.waitList): not on a step the player skipped, nor an optional one. A
-- carried one (a feeder step) is marked passed in this guide
-- (Own.carryPassed): the level-up never brings the route back to it.
function Own.noteWaits(s)
	if not logReady or isSkipped(s) then return end
	for g, goal in ipairs(guide.steps[s].goals) do
		if goal.t == "accept" and blocks(goal) and goalApplies(goal) and not goalDone(s, g, goal) then
			local u = unavailableFor(goal)
			if u and u.reason == "level" then
				Own.noteWait(goal, tonumber(goal.minLevel))
				local t = guide.steps[s].feeder and Own.waitList()
				if t and t[goal.quest] then t[goal.quest].passed = guide.id end
			end
		end
	end
end

-- A step the route passed with a `when` that could still turn
-- (Own.whenPending) and that holds now: ahead of the live step `was` (the
-- route went back before it), it simply applies and the route comes to it;
-- behind it, it would pull the arrow back (`now`, the live step worked out
-- with it applying, is that step), so it is stored as skipped instead, its
-- quests' work noted behind the player where the route has none of it ahead
-- (Own.noteBehind: a "Still to do" row, While you're here), its accepts
-- waiting for the guides after this one (Own.waitsOf), or, opened by a
-- profession (Own.noteOpened), offered at their giver. One done meanwhile is
-- stored as held. True when one was stored as skipped (the live step is to be
-- worked out again).
function Own.settlePending(was, now)
	local p = Own.pendingOf[guide]
	if not (p and next(p) and was) or placing then return false end
	local state = ns.CharState()
	local held, sk = state.when[guide.id], state.skipped[guide.id]
	local stored = false
	for s in pairs(p) do
		local step = guide.steps[s]
		if not step or (held and held[s]) or (sk and sk[s]) then
			p[s] = nil
		elseif s < was and (not now or s <= now) and Own.whenFails(step) == nil then
			p[s] = nil
			local field = stepDone(s) and "when" or "skipped"
			state[field][guide.id] = state[field][guide.id] or {}
			state[field][guide.id][s] = true
			held, sk = state.when[guide.id], state.skipped[guide.id]
			if field == "skipped" then
				Own.markPassed(guide.id, s, true)
				Own.noteBehind(s, was)
				Own.noteOpened(s)
				Own.waitsOf(step)
				stored = true
			end
		end
	end
	return stored
end

-- Step s, stored as skipped behind the live step once its `when` held
-- (Own.settlePending): when that `when` asks for a profession (`skill`, the
-- player learned or raised it since the route passed the step: #2749, the
-- start camp's Camping 101), its accepts for the character are noted
-- (CharState().opened[guideId][quest]): While you're here offers each at
-- its giver ("“Camping 101: Mining” at Sam Sarsaparilla", Own.hereCollect),
-- where the route won't go back.
function Own.noteOpened(s)
	local step = guide.steps[s]
	local skill = false
	for _, p in ipairs(step.when or NONE) do
		if p.k == "skill" and not p.neg then skill = true end
	end
	if not skill then return end
	local st = ns.CharState()
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" and goal.quest and Guides.Matches(goal.only, player) then
			if type(st.opened) ~= "table" then st.opened = {} end
			st.opened[guide.id] = st.opened[guide.id] or {}
			st.opened[guide.id][goal.quest] = true
			Own.hereDirty = true
		end
	end
end

-- The work of step s (kill, collect, use, ... with a place) of quests in the
-- log that no step from `live` on works: noted behind the player
-- (CharState().behind, Engine.GetBehind), so the "Still to do" row and While
-- you're here offer it where the route won't go back.
function Own.noteBehind(s, live)
	local C, steps, st = Compat(), guide.steps, ns.CharState()
	for _, goal in ipairs(steps[s].goals) do
		local q = goal.quest
		if q and goal.t ~= "accept" and goal.t ~= "turnin" and goal.map and C.IsOnQuest(q) and Guides.Matches(goal.only, player) then
			local ahead = false
			for j = live, #steps do
				if j ~= s and stepApplies(steps[j]) and not isSkipped(j) then
					for _, o in ipairs(steps[j].goals) do
						if o.quest == q and o.t ~= "accept" and o.t ~= "turnin" then
							ahead = true
							break
						end
					end
				end
				if ahead then break end
			end
			if not ahead then
				if type(st.behind) ~= "table" then st.behind = {} end
				st.behind[guide.id] = st.behind[guide.id] or {}
				st.behind[guide.id][q] = true
			end
		end
	end
end

-- The guide's end: the steps still waiting on their `when` (Own.whenPending)
-- are stored, as skipped where it fails (Own.latchWhen `final`).
function Own.endPending()
	local p = Own.pendingOf[guide]
	if not p then return end
	for s in pairs(p) do Own.latchWhen(s, true) end
	Own.pendingOf[guide] = nil
end

-- Store the live-done latchable goals of steps from..to (steps the route has
-- just moved past), and whether their `when` held (Own.latchWhen). A travel
-- step the route passed for the planner's flight (Own.flightPassed), or a
-- walk to a crossing the player was already across (Own.alreadyAcross), has
-- its walk and flight latched too: they are behind the player once the route
-- moves on, even after that flight lands and nothing flies on any more
-- (#1768: the walk up to Thunder Bluff opened again on landing in Camp
-- Taurajo, and the flight to Camp Taurajo again back in Thunder Bluff). Its
-- accepts waiting for a level are noted (Own.noteWaits). True when a step's
-- `when` was stored as skipped (Own.latchWhen).
local function latchPassed(from, to)
	local steps = guide.steps
	local stored = false
	for s = from, to do
		local step = steps[s]
		stored = Own.latchWhen(s) or stored
		if stepApplies(step) then
			Own.noteWaits(s)
			local flown = not Own.goalsDone(s) and (Own.flightPassed(s) or Own.alreadyAcross(s))
			for g, goal in ipairs(step.goals) do
				if latchable(goal) and goalApplies(goal) and not checked(s, g)
					and (Own.ownDone(s, g, goal) or (flown and (goal.t == "goto" or goal.t == "fly"))) then
					manualFor(guide.id, true)[s .. ":" .. g] = true
				end
			end
		end
	end
	return stored
end

-- isBagCount: see computeCurrent above.

-- Latch step s's met bag counts and, when s is the live step (`live`), its
-- flights and hearths that landed: walking out of the arrival's subzone, or
-- through Rut'theran's portal, must not send the player back to the flight
-- master while the step's other goals are open (#362). Only the live step's:
-- looking ahead at a step while standing at its flight's end is no landing.
-- Unlike bag counts they are kept when the step is left backwards (the
-- player did land).
local function latchInStep(s, live)
	local step = guide.steps[s]
	if not stepApplies(step) then return end
	for g, goal in ipairs(step.goals) do
		local t = goal.t
		-- An abandon latches on the live step only: on a step looked at ahead it
		-- reads done for a quest not taken yet (Own.abandonedByGuide). So does a
		-- deposit: the item not in the bags yet is not an item put in the bank.
		-- An item fetched again for each use is never latched (Own.refetch).
		if ((isBagCount(goal) and (live or (t ~= "abandon" and t ~= "deposit"))) or (live and (t == "fly" or t == "hearth" or t == "enter" or t == "wait" or t == "buff" or t == "equip"))) and goalApplies(goal) and not checked(s, g) and not Own.refetch(s, g, goal) and Own.ownDone(s, g, goal) then
			manualFor(guide.id, true)[s .. ":" .. g] = true
		end
	end
end

-- Forget the in-step bag-count latches of step s (the player's ticks stay).
local function clearInStep(s)
	local m = manualFor(guide.id)
	if not m then return end
	for g, goal in ipairs(guide.steps[s].goals) do
		local key = s .. ":" .. g
		if isBagCount(goal) and m[key] == true then m[key] = nil end
	end
end

-- First applicable step after `from` that is still open, below `limit`.
local function nextOpen(from, limit)
	local steps = guide.steps
	for s = from + 1, (limit or #steps + 1) - 1 do
		if stepApplies(steps[s]) and not isSkipped(s) and not stepDone(s) then return s end
	end
	return nil
end

local function nextApplicable(from)
	local steps = guide.steps
	for s = from + 1, #steps do
		if stepApplies(steps[s]) then return s end
	end
	return nil
end

local function goalStatus(s, g, goal, stepIsCurrent)
	if not goalApplies(goal) then return "na" end
	-- A lure row away from the step's waters, or with a lure on the pole: none of the step's rows (it holds nothing).
	if goal.lure and not Own.lureShown(s) then return "na" end
	local done, cur, max, label, kind = goalDone(s, g, goal)
	if done then return "done", cur, max, label, kind end
	if unavailableFor(goal) or Own.goalSkipped(s, g) or Own.lostGoal(goal) then return "skipped", cur, max, label, kind end
	return stepIsCurrent and "active" or "pending", cur, max, label, kind
end

---------------------------------------------------------------------------
-- Focus: one person at a time (ARCHITECTURE "Focus"). A step's goals form
-- groups in authored order by who they are done with; the focus is the
-- first group with a blocking goal still open.
---------------------------------------------------------------------------

Own.WHO_VERBS = {
	accept = true, turnin = true, talk = true, train = true, vendor = true, sethome = true,
	getfp = true, learn = true, buy = true, auction = true, interact = true, spec = true,
}

-- kind ("npc" | "object" | "here"), id and name of whom a goal is done with.
-- An interact for a quest objective (totems, mounds, cages, braziers) is
-- field work done where you are, like a kill or a collect, not a visit: it
-- shows with the step's kills instead of waiting behind them. A plain
-- interact (no quest) is still a visit to that object.
function Own.whoOf(goal)
	-- A material fetched from the mail or the bank (Own.materialPlace): done there.
	local held = (goal.t == "auction" or goal.gather) and Own.materialPlace(goal)
	if held then
		if held.npc then return "npc", held.npc, ns.Names.Npc(held.npc) or held.name end
		return "object", held.object, held.name
	end
	if Own.WHO_VERBS[goal.t] then
		local npc, name = npcOf(goal)
		if npc then return "npc", npc, name end
		if goal.object and not (goal.t == "interact" and goal.quest) then
			return "object", goal.object, ns.Names.Object(goal.object) or goal.objName
		end
	end
	return "here"
end

-- Applicable, not skipped, not done, not held as lost (Own.lostGoal), and blocking.
local function stillBlocks(s, g, goal)
	return blocks(goal) and goalApplies(goal) and not unavailableFor(goal) and not Own.lostGoal(goal) and not goalDone(s, g, goal)
end

-- groups = { { kind, id, name, goals = { goalIndex, ... }, map, x, y, f,
-- pending, done }, ... }, focus (group index or nil), groupOf (goalIndex ->
-- group index). Goals that do not apply to the character never split a
-- group: they join the group around them.
local function stepGroups(s)
	-- A step the loaded guide does not have: no groups (never another tab's step number on this guide).
	local step = guide.steps[s]
	if not step then return {}, nil, {} end
	local goals = step.goals
	local groups, groupOf = {}, {}
	local cur, held
	local function add(grp, g)
		grp.goals[#grp.goals + 1] = g
		groupOf[g] = grp.index
	end
	for g = 1, #goals do
		local goal = goals[g]
		if not goalApplies(goal) then
			if cur then
				add(cur, g)
			else
				held = held or {}
				held[#held + 1] = g
			end
		else
			local kind, id, name = Own.whoOf(goal)
			if not cur or cur.kind ~= kind or cur.id ~= id then
				cur = { index = #groups + 1, kind = kind, id = id, name = name, goals = {} }
				groups[cur.index] = cur
				if held then
					for _, h in ipairs(held) do add(cur, h) end
					held = nil
				end
			elseif not cur.name and name then
				cur.name = name
			end
			add(cur, g)
		end
	end
	if held then
		cur = { index = 1, kind = "here", goals = {} }
		groups[1] = cur
		for _, h in ipairs(held) do add(cur, h) end
	end
	local focus
	for _, grp in ipairs(groups) do
		-- `held`: turn-ins waiting on an objective the player ticked by hand
		-- (Own.tickedOpen): they keep the step, but take no focus.
		local pending, held = 0, 0
		for _, g in ipairs(grp.goals) do
			local goal = goals[g]
			if stillBlocks(s, g, goal) then
				pending = pending + 1
				if goal.t == "turnin" and Own.tickedOpen(goal.quest) then held = held + 1 end
			end
			if not grp.map and goalApplies(goal) then
				local map, x, y, f, _, z = posOf(goal)
				if map and x and y then grp.map, grp.x, grp.y, grp.f, grp.z = map, x, y, f, z end
			end
		end
		grp.pending, grp.done = pending, pending == 0
		if not focus and pending > held then focus = grp.index end
	end
	-- An accept its quest's item starts waits while the bags lack the item: an
	-- earlier group with an open optional goal, the way to a new one (Another
	-- Power Source? at Bilgewhizzle before Tanaris Field Sampling, #4577), takes
	-- the focus instead (Own.currentGoal then leads its first open optional goal).
	if focus then
		local lacking
		for _, g in ipairs(groups[focus].goals) do
			if stillBlocks(s, g, goals[g]) then
				lacking = Own.startLacking(goals[g])
				break
			end
		end
		for i = 1, lacking and focus - 1 or 0 do
			for _, g in ipairs(groups[i].goals) do
				local goal = goals[g]
				if goal.optional and goalApplies(goal) and not unavailableFor(goal) and not Own.goalSkipped(s, g) and not goalDone(s, g, goal) then
					focus = i
					break
				end
			end
			if focus == i then break end
		end
	end
	return groups, focus, groupOf
end

---------------------------------------------------------------------------
-- View models
---------------------------------------------------------------------------

local guideTitles = setmetatable({}, { __mode = "k" }) -- guide -> { [quest] = title }

local function titleMap()
	local map = guideTitles[guide]
	if not map then
		map = {}
		for _, step in ipairs(guide.steps) do
			for _, gl in ipairs(step.goals) do
				if gl.quest and gl.title and not map[gl.quest] then map[gl.quest] = gl.title end
			end
		end
		guideTitles[guide] = map
	end
	return map
end

-- A non-English client's own title (or its names pack's) comes before the
-- guide's English one; on an English client Names gives nil and the guide's
-- title wins over the client's.
local function questTitle(goal)
	local q = goal.quest
	if not q then return nil end
	local t = ns.Names.Quest(q) or goal.title or Compat().GetQuestTitle(q)
	if t then return t end
	return titleMap()[q] or (L["Quest"] .. " " .. q)
end

-- Title of any quest the guide names (e.g. a prerequisite).
local function titleOfQuest(q, hint)
	return ns.Names.Quest(q) or (hint and hint[q]) or titleMap()[q] or Compat().GetQuestTitle(q) or (L["Quest"] .. " " .. q)
end

-- Player-facing explanation of an unavailable mark.
local function unavailableText(u)
	if u.reason == "skipped" then return L["You skipped this quest"] end
	local a = u.accept
	-- A child quest's parent (`parent`): handed in, or not in the log.
	local parent = tonumber(a.parent)
	if u.reason == "closed" and u.by == parent then return L["Only before %s is handed in"]:format(ns.Quoted(titleOfQuest(parent, a.preTitles))) end
	if u.reason == "closed" then return L["No longer offered: you took %s"]:format(ns.Quoted(titleOfQuest(u.by, a.preTitles))) end
	if u.reason == "level" then return L["Requires level %d"]:format(tonumber(a.minLevel) or 0) end
	if u.reason == "pre" and u.pre and u.pre == parent then return L["Only with %s in your quest log"]:format(ns.Quoted(titleOfQuest(parent, a.preTitles))) end
	if u.reason == "pre" then
		local pre = u.pre or missingPre(a)
		-- A prerequisite in the log that the route never takes in (Own.coming).
		if pre and Compat().IsOnQuest(pre) and not Own.questSkipped(pre) then
			local title, who = ns.Quoted(titleOfQuest(pre, a.preTitles)), Own.enderName(pre)
			return who and L["Hand in %s to %s first"]:format(title, who) or L["Hand in %s first"]:format(title)
		end
		if pre then return L["Requires %s first"]:format(ns.Quoted(titleOfQuest(pre, a.preTitles))) end
	end
	local N = ns.Names
	local giver = N.Npc(a.npc) or a.npcName or N.Object(a.object) or a.objName or L["the quest giver"]
	-- A lead-in its giver did not offer (Own.leadIn): the quest it leads to is taken without it.
	if u.reason == "leadin" then return L["Not offered by %s: you can take %s without it"]:format(giver, ns.Quoted(titleOfQuest(u.by, a.preTitles))) end
	return L["Not offered by %s"]:format(giver)
end

-- The name of the first NPC (else object) the Codex says takes quest p in,
-- or nil (Own.endersOf).
function Own.enderName(p)
	local e = Own.endersOf(p)
	if not e then return nil end
	local N, X = ns.Names, ns.Codex
	local npc, obj = e.npc and e.npc[1], e.object and e.object[1]
	if npc then return N.Npc(npc) or (X.Npc and X.Npc(npc) or NONE).name end
	return obj and (N.Object(obj) or (X.Object and X.Object(obj) or NONE).name) or nil
end

-- A "pre" mark's quest the player skipped, with its skip (Own.skipRoot).
function Own.skippedWithRoot(u)
	local pre = u.pre or missingPre(u.accept)
	if pre and guide then return Own.skipRoot(pre) end
end

-- Its title; nil when the route simply never brings the prerequisite.
function Own.skippedWithTitle(u)
	local root = Own.skippedWithRoot(u)
	return root and titleOfQuest(root, u.accept.preTitles) or nil
end

-- Another quest of the loaded guide than q, named `title` too, in the log.
function Own.namesakeInLog(q, title)
	local C, l = Compat(), layoutOf(guide)
	for _, by in ipairs({ l.accepts, l.turnins }) do
		for other in pairs(by) do
			if other ~= q and C.IsOnQuest(other) and titleOfQuest(other) == title then return true end
		end
	end
	return false
end

-- What an open accept's line says about the game's own word on it: ticked by
-- hand while the quest is not in the log (the tick does not stand for it,
-- #739), or its giver's window did not list it (Own.notListed: never a skip,
-- #741; the player is asked to report it, or first to try the giver's chat
-- option when the window had one, #1762). With another quest of this
-- guide by the same name in the log (every part of Call of Water is "Call
-- of Water"), the plain line read as though that one were not taken
-- (#1372): it says the one there is another quest.
function Own.acceptNotice(s, g, goal, status)
	if goal.t ~= "accept" or not goal.quest or (status ~= "active" and status ~= "pending") then return nil end
	if checked(s, g) then
		local title = questTitle(goal) or titleOfQuest(goal.quest)
		if Own.namesakeInLog(goal.quest, title) then return L["This %s isn't in your quest log yet: the one you have is another quest of that name"]:format(ns.Quoted(title)) end
		return L["%s isn't in your quest log"]:format(ns.Quoted(title))
	end
	local nl = Own.notListed[goal.quest]
	if nl then
		local N = ns.Names
		local who = N.Npc(goal.npc) or goal.npcName or N.Object(goal.object) or goal.objName or L["the quest giver"]
		if nl.chat then return L["Not in %s's quest list: try a chat option, or report it with /polestar if none offers it"]:format(who) end
		return L["Not offered by %s? Report it with /polestar"]:format(who)
	end
	return nil
end

-- What the game asks before it offers accept goal g of step s (#1247): the
-- quest's minimum level and the prerequisites not handed in yet, for the
-- goal's tooltip. From the compiled goal (`minLevel`, `pre`, `preAll`,
-- `parent`, `preTitles`), else from the quest database when it is loaded
-- (never loads it). `needs` lists every missing `preAll` quest by name, a
-- `pre` list none of which is done as one entry, "A or B", and a child
-- quest's parent while it is neither in the log nor handed in, "X in your
-- quest log"; it is empty once the quest is in the log or done. A minimum
-- level of 1 says nothing and is left out.
-- -> { level = n | nil, short = bool, needs = { text, ... } } | nil (not an
-- accept, or nothing known). Asked on hover only: it allocates.
function Engine.AcceptGate(s, g)
	local step = guide and type(s) == "number" and guide.steps[s]
	local goal = step and type(g) == "number" and step.goals[g]
	if not (goal and goal.t == "accept" and goal.quest) then return nil end
	if not player then refreshPlayer() end
	local Q = ns.QuestDB
	local loaded = Q and Q.IsLoaded and Q.IsLoaded() or false
	local rec = loaded and Q.GetQuest(goal.quest) or nil
	local level = tonumber(goal.minLevel) or (rec and tonumber(rec.minLevel)) or nil
	if level and level <= 1 then level = nil end
	local pre, preAll = goal.pre, goal.preAll
	if pre == nil and preAll == nil and rec then pre, preAll = rec.pre, rec.preAll end
	local needs = {}
	local C = Compat()
	if not (C.IsOnQuest(goal.quest) or questDone(goal.quest)) then
		local hint = goal.preTitles
		local function title(q)
			return ns.Names.Quest(q) or (hint and hint[q]) or (loaded and Q.GetQuestTitle(q)) or titleOfQuest(q)
		end
		for _, q in ipairs(type(preAll) == "table" and preAll or NONE) do
			if not questDone(q) then needs[#needs + 1] = title(q) end
		end
		if type(pre) == "table" and #pre > 0 then
			local any = false
			for _, q in ipairs(pre) do
				if questDone(q) then
					any = true
					break
				end
			end
			if not any then
				local text
				for _, q in ipairs(pre) do text = text and L["%s or %s"]:format(text, title(q)) or title(q) end
				needs[#needs + 1] = text
			end
		end
		local parent = tonumber(goal.parent)
		if parent and not C.IsOnQuest(parent) and not questDone(parent) then needs[#needs + 1] = L["%s in your quest log"]:format(title(parent)) end
	end
	if not level and #needs == 0 then return nil end
	return { level = level, short = level ~= nil and (player.level or 1) < level, needs = needs }
end

-- A translated pattern (L["from %s"]) filled with value; nil without one.
local function fmt(pattern, value)
	if not value then return nil end
	return pattern:format(value)
end

-- A walk's waypoint named only by its zone ("Go to Mulgore", the guide
-- writer's label for a point on the way through a zone), shown while the
-- player is already in that zone, reads as done though it leads deeper in
-- (#1334). Such a goal of step s names where the walk goes instead: the zone
-- and the title of the next step for the character that is not another walk
-- through it. Display only: the goal completes as before. -> zone, title or nil
function Own.onThroughZone(s, goal)
	local text = goal.text
	if not (s and guide and text and not goal.area) then return nil end
	local C = Compat()
	if C.GetMapName(goal.map) ~= text or C.GetZoneText() ~= text then return nil end
	local steps = guide.steps
	for _, other in ipairs(steps[s].goals) do
		if other.t ~= "goto" and other.t ~= "note" then return nil end
	end
	for n = s + 1, #steps do
		local step = steps[n]
		if not step.along and not step.via and stepApplies(step) and not isSkipped(n) and step.title and step.title ~= text then
			return text, step.title
		end
	end
	return nil
end

-- Whether quest title `title` is the name of its NPC or object `who` (case
-- aside): then the NPC goes unsaid ("to them"), as the title says it.
function Own.namesake(title, who)
	return type(title) == "string" and type(who) == "string" and title:lower() == who:lower()
end

-- A `logLine` goal's words (#2614): its quest-log line as the game words it
-- (Compat.GetQuestObjectives leaves a placeholder's line unnamed), else, on an
-- English client, the name the compiler gave it (the data's English). Nil on
-- another client with no line to read: the goal then says "Complete <quest>"
-- in the client's words, as a `complete` with no objective names does.
function Own.logLineText(goal)
	local C = Compat()
	local objs = goal.quest and goal.oi and C.GetQuestObjectives(goal.quest)
	local o = objs and objs[Own.objectiveLine(goal, objs)]
	local text = o and C.ObjectiveLabel(o.text)
	if text and text ~= "" then return text end
	if ns.Names.Localised() then return nil end
	return goal.target or goal.npcName
end

-- verb, subject, subjectKind, detail. An accept above the character's level
-- says from which level (an attunement's quests stay in its guide until then).
-- Quests, NPCs, objects and items are named in the client's language where
-- Polestar.Names has them, else as the guide names them. `s`: the goal's step
-- (Own.onThroughZone), when known.
local function describe(goal, s)
	local t = goal.t
	local C = Compat()
	local N = ns.Names
	-- A place goal's area (`area`) as the client names it, in its language.
	local place = C.GetAreaName and C.GetAreaName(goal.area) or nil
	-- A material whose rest waits in the mail or the bank (Own.materialPlace): taken from there.
	local held = (t == "auction" or goal.gather) and Own.materialPlace(goal)
	if held then return L["Take"], N.Item(goal.item) or goal.itemName, "item", held.where == "mail" and L["from your mail"] or L["from your bank"] end
	-- A kill or talk on one of the game's placeholder targets (`logLine`, #2614: a
	-- "[DNT] Kill Credit", "PvP Tower Credit Marker"): the objective in the quest
	-- log's words, else the compiler's; never the placeholder's name, never "Kill".
	if goal.logLine then
		local text = Own.logLineText(goal)
		if not text then return L["Complete"], questTitle(goal), "quest", nil end
		return "", text, "text", goal.quest and fmt(L["for %s"], ns.Quoted(questTitle(goal))) or nil
	end
	if t == "accept" then
		-- A quest named after its NPC (a breadcrumb: "Thun'grim Firegaze" at
		-- Thun'grim Firegaze) is not named twice: no "from"/"at" detail.
		local title = questTitle(goal)
		local who = N.Npc(goal.npc) or goal.npcName or N.Object(goal.object) or goal.objName or N.Item(goal.item) or goal.itemName
		local detail = not Own.namesake(title, who) and fmt(L["from %s"], who) or nil
		local lvl = tonumber(goal.minLevel)
		if lvl and player and (player.level or 1) < lvl then
			detail = detail and L["%s, from level %d"]:format(detail, lvl) or L["From level %d"]:format(lvl)
		end
		return L["Accept"], title, "quest", detail
	elseif t == "turnin" then
		local title = questTitle(goal)
		local who = N.Npc(goal.npc) or goal.npcName or N.Object(goal.object) or goal.objName
		-- `direct`: the giver offers it and takes it back in one talk, so it is
		-- never in the log first: "Hand in", with Own.directText's sub-line.
		return goal.direct and L["Hand in"] or L["Turn in"], title, "quest", not Own.namesake(title, who) and fmt(L["at %s"], who) or nil
	elseif t == "complete" then
		return L["Complete"], questTitle(goal), "quest", nil
	elseif t == "abandon" then
		return L["Abandon"], questTitle(goal), "quest", nil
	elseif t == "wait" then
		return L["Wait"], goal.text or L["%d seconds"]:format(tonumber(goal.seconds) or 0), "text", nil
	elseif t == "destroy" then
		return L["Destroy"], N.Item(goal.item) or goal.itemName, "item", nil
	elseif t == "deposit" then
		return L["Put in the bank"], N.Item(goal.item) or goal.itemName, "item", nil
	elseif t == "equip" then
		return goal.off and L["Take off"] or L["Equip"], N.Item(goal.item) or goal.itemName, "item", nil
	elseif t == "kill" then
		-- `tame`: kill credit for taming the beast (a Lookup guide's Taming the Beast).
		return goal.tame and L["Tame"] or L["Kill"], N.Npc(goal.npc) or goal.target, "npc", goal.quest and fmt(L["for %s"], ns.Quoted(questTitle(goal))) or nil
	elseif t == "collect" then
		local item = N.Item(goal.item) or goal.itemName
		if goal.quest then return L["Collect"], item, "item", fmt(L["for %s"], ns.Quoted(questTitle(goal))) end
		local _, npcName = npcOf(goal)
		-- No dropper to name: the quest it is gathered for (#3556: Pamela's doll pieces).
		local q = not npcName and Own.collectFor(goal)
		if q then return L["Collect"], item, "item", fmt(L["for %s"], ns.Quoted(questTitle(q))) end
		return L["Collect"], item, "item", fmt(L["from %s"], npcName)
	elseif t == "goto" then
		local mapName = C.GetMapName(goal.map)
		local zone, onTo = Own.onThroughZone(s, goal)
		if zone then return "", L["On through %s to %s"]:format(zone, onTo), "text", mapName end
		-- A dungeon's way in (`entrance`: the dungeon guides' and Lookup's
		-- generated goal, its text the dungeon's name): "Enter Wailing Caverns"; out of it mid-run, a
		-- pick-up guide's "Back into Shadowfang Keep" (Own.backIn).
		if goal.entrance and goal.text then return Own.backIn(goal) == "back" and L["Back into"] or L["Enter"], goal.text, "place", mapName end
		if place or goal.text then return L["Go to"], place or goal.text, "place", mapName end
		local lx, ly = liveXY(goal)
		return L["Go to"], ("%.1f, %.1f"):format(lx or goal.x, ly or goal.y), "place", mapName
	elseif t == "talk" then
		return L["Talk to"], N.Npc(goal.npc) or goal.npcName, "npc", goal.quest and fmt(L["for %s"], ns.Quoted(questTitle(goal))) or nil
	elseif t == "interact" then
		return L["Click"], N.Object(goal.object) or goal.objName, "object", goal.quest and fmt(L["for %s"], ns.Quoted(questTitle(goal))) or nil
	elseif t == "use" then
		return L["Use"], N.Item(goal.item) or goal.itemName, "item", goal.quest and fmt(L["for %s"], ns.Quoted(questTitle(goal))) or nil
	elseif t == "sethome" then
		local _, npcName = npcOf(goal)
		if goal.location then return L["Set your home to"], place or goal.location, "place", fmt(L["at %s"], npcName) end
		return L["Set your home at"], npcName or L["the nearest inn"], npcName and "npc" or "text", nil
	elseif t == "hearth" then
		return L["Hearth to"], place or goal.location, "place", nil
	elseif t == "die" then
		return L["Die and resurrect at"], goal.location, "place", nil
	elseif t == "enter" then
		return L["Go to"], place or goal.location, "place", nil
	elseif t == "getfp" then
		return L["Get the flight path at"], place or N.Taxi(goal.node) or goal.location, "place", fmt(L["from %s"], N.Npc(goal.npc) or goal.npcName)
	elseif t == "fly" then
		-- A landing the character has no flight path to: travel there (Own.unknownLanding).
		return Own.unknownLanding(goal) and L["Go to"] or L["Fly to"], place or N.Taxi(goal.node) or goal.location, "place", nil
	elseif t == "train" then
		-- "Learn", not "Train": "Train at <trainer>" read as "grind here" to players of other games (#1669).
		local _, npcName = npcOf(goal)
		if goal.skillLine and rankCap(goal) then
			local name = skillName(goal)
			-- A rank past the first says so ("Learn Journeyman Enchanting"): a
			-- bare "Learn Enchanting" read as the profession the player already
			-- had (#2619).
			local cap = rankCap(goal)
			if name and cap == 150 then name = L["Journeyman %s"]:format(name)
			elseif name and cap == 225 then name = L["Expert %s"]:format(name)
			elseif name and cap == 300 then name = L["Artisan %s"]:format(name) end
			return L["Learn"], name, "skill", fmt(L["from %s"], npcName)
		end
		if goal.class or (goal.npc and Engine.IsClassTrainer(goal.npc)) then
			if npcName then return L["Learn new spells from"], npcName, "npc", nil end
			return L["Learn new spells from"], L["your class trainer"], "text", nil
		end
		if npcName then return L["Learn from"], npcName, "npc", nil end
		return L["Learn from"], L["your trainer"], "text", nil
	elseif t == "buy" then
		local _, npcName = npcOf(goal)
		return L["Buy"], N.Item(goal.item) or goal.itemName, "item", fmt(L["from %s"], npcName)
	elseif t == "auction" then
		return L["Buy"], N.Item(goal.item) or goal.itemName, "item", L["at the Auction House"]
	elseif t == "vendor" then
		local _, npcName = npcOf(goal)
		if npcName then return L["Sell and repair at"], npcName, "npc", nil end
		return L["Sell and repair at"], L["a vendor"], "text", nil
	elseif t == "level" then
		if goal.frac then return L["Reach level"], ns.LC("level and share of it", "%d (%d%%)"):format(goal.level, math.floor(goal.frac * 100 + 0.5)), "level", nil end
		return L["Reach level"], tostring(goal.level), "level", nil
	elseif t == "skill" then
		return L["Raise"], skillName(goal), "skill", fmt(L["to %d"], goal.level)
	elseif t == "cast" then
		return L["Cast"], N.Spell(goal.spell) or goal.spellName, "spell", nil
	elseif t == "learn" then
		local _, npcName = npcOf(goal)
		return L["Learn"], N.Spell(goal.spell) or goal.spellName, "spell", fmt(L["from %s"], npcName)
	elseif t == "spec" then
		-- A specialisation to pick: its name, the one who starts it beside it.
		local _, npcName = npcOf(goal)
		return "", N.Spell(goal.spell) or goal.spellName, "spell", npcName
	elseif t == "craft" then
		local detail
		if goal.untilSkill then
			local name = skillName(goal)
			detail = name and L["until %s %d"]:format(name, goal.untilSkill) or fmt(L["until skill %d"], goal.untilSkill)
		end
		-- A recipe that makes an item names the item, as the game's profession window lists it ("Craft Bolt of Linen
		-- Cloth"; never the spell's "Craft Smelt Copper"); Mining's recipes are smelts: "Smelt Copper Bar".
		local verb = goal.skillLine == 186 and L["Smelt"] or L["Craft"]
		local item = type(goal.item) == "number" and (N.Item(goal.item) or goal.itemName) or nil
		if item then return verb, item, "item", detail end
		return verb, N.Spell(goal.spell) or goal.spellName, "spell", detail
	elseif t == "rep" then
		if goal.points then
			return L["Reach %d points into %s with"]:format(goal.points, standingName(goal.standing)), N.Faction(goal.faction) or goal.factionName, "faction", nil
		end
		return L["Reach %s with"]:format(standingName(goal.standing)), N.Faction(goal.faction) or goal.factionName, "faction", nil
	elseif t == "buff" then
		return goal.off and L["Lose"] or L["Gain"], N.Spell(goal.spell) or goal.spellName, "spell", nil
	elseif t == "explore" then
		local mapName = C.GetMapName(goal.map)
		if place or goal.text then return L["Explore"], place or goal.text, "area", mapName end
		local lx, ly = liveXY(goal)
		return L["Explore"], ("%.1f, %.1f"):format(lx or goal.x, ly or goal.y), "area", mapName
	elseif t == "achieve" then
		local detail
		if goal.criteria and C.GetAchievement then
			local a = C.GetAchievement(goal.achievement)
			local c = a and a.criteria and a.criteria[goal.criteria]
			if c and c.text ~= "" then detail = c.text end
		end
		return L["Complete"], goal.achievementName, "achievement", detail
	elseif t == "money" then
		return L["Have at least"], ns.MoneyText(goal.money or 0), "text", nil
	end
	return "", goal.text or "", "text", nil -- note, task
end

-- Goals whose count shows as a progress bar instead of in the text.
local function tracksProgress(goal)
	local t = goal.t
	return (goal.quest and goal.oi) or t == "buy" or t == "auction" or (t == "collect" and not goal.quest)
		or (t == "craft" and craftMode(goal) ~= "manual")
end

-- Display text overrides the default except where `text` names a place.
Own.TEXT_IS_PLACE = { ["goto"] = true, explore = true }

-- Plain text, independent of the goal's state: "Kill Kobold Vermin" (with a
-- progress bar), "Kill 5 Young Wolf" (manual, no tracking). Second: a
-- collect's compiled source (`from`, `fromAlso`, named in the client's
-- language by `fromId`, `fromAlsoId`; `fromKind`, `fromRank`, `fromFaction`;
-- an NPC of a faction that is not the character's own is one to kill),
-- `inText` when the text names it. A quest (`kind` "quest") reads in the
-- client's quote marks: "Turn in “Your Place in the World”" (ns.Quoted).
-- `noBar`: a done goal with no progress bar for its count (ticked by the
-- route or by hand, its items gone or never bought): "Buy 3 Soothing Spices", #1631.
local function goalText(goal, verb, subject, detail, kind, noBar)
	local fromKind = goal.fromKind or "npc"
	local nameOf = fromKind == "object" and ns.Names.Object or ns.Names.Npc
	local src = goal.from and {
		name = nameOf(goal.fromId) or goal.from, also = goal.fromAlso and (nameOf(goal.fromAlsoId) or goal.fromAlso),
		kind = fromKind, rank = goal.fromRank,
		enemy = fromKind == "npc" and not (goal.fromFaction == "AH"
			or (goal.fromFaction == "A" and player and player.faction == "Alliance")
			or (goal.fromFaction == "H" and player and player.faction == "Horde")),
	} or nil
	if goal.text and not Own.TEXT_IS_PLACE[goal.t] then return goal.text, src end
	-- A fishing step's lure row says the action: "Put Nightcrawlers on the pole".
	if goal.lure and subject then return fmt(L["Put %s on the pole"], subject), src end
	if kind == "quest" then subject = ns.Quoted(subject) end
	if verb == "" then return subject, src end
	if goal.t == "skill" then return verb .. " " .. tostring(subject) .. " " .. detail, src end
	local count = goal.count and Own.needOf(goal)
	local counted = count and count > 1 and (noBar or not tracksProgress(goal))
	-- "Kill Grell or Grellkin for Fel Moss", "Collect Oats from Sack of Oats":
	-- a collect whose source is known says where the item comes from (the
	-- game's objective only names the item); not an object named as the item
	-- (the item lying there).
	if goal.t == "collect" and subject and src and goal.from ~= goal.itemName then
		local item = counted and (count .. " " .. subject) or subject
		local who = src.name
		local rank = src.rank and ({ L["elite"], L["rare elite"], L["boss"], L["rare"] })[src.rank]
		if rank then who = who .. " (" .. rank .. ")" end
		if src.also then who = L["%s or %s"]:format(who, src.also) end
		src.inText = true
		if src.enemy then return L["Kill %s for %s"]:format(who, item), src end
		return L["Collect %s from %s"]:format(item, who), src
	end
	if counted then
		return verb .. " " .. count .. " " .. tostring(subject), src
	end
	return verb .. " " .. tostring(subject), src
end

-- A `turnin ... direct` still to do (`status` neither done nor skipped):
-- the sub-line saying the quest is not one to have in the log first, its
-- giver offers it and takes it back in one talk. Nil otherwise. (On Own:
-- the main chunk is at Lua's 200 locals.)
function Own.directText(goal, status)
	if not (goal.t == "turnin" and goal.direct) or status == "done" or status == "skipped" or status == "na" then return nil end
	local N = ns.Names
	local who = N.Npc(goal.npc) or goal.npcName or N.Object(goal.object) or goal.objName
	return who and L["%s offers it and takes it back in one talk: it never goes in your quest log"]:format(who)
		or L["Offered and taken back in one talk: it never goes in your quest log"]
end

-- Quest work a later guide of the chain hands in (the compiled `carriedTo`,
-- that guide's id): the guide window says to keep it (UI.CarriedLine), once
-- per step, on the last such goal of the quest there. Nil for a goal that is
-- not this character's or was skipped. (On Own: the main chunk is at Lua's
-- 200 locals.)
function Own.carriedTo(s, g, goal, status)
	local to = goal.carriedTo
	if not to or status == "na" or status == "skipped" then return nil end
	local goals = guide.steps[s].goals
	for i = g + 1, #goals do
		local o = goals[i]
		if o.carriedTo and o.quest == goal.quest and goalApplies(o) then return nil end
	end
	return to
end

-- Travel steps say what they're for (Fitz, 2026-11-10, #1588: a flight to
-- Camp Taurajo read as "for no reason"; its work was Feegly and the Great
-- Lift, south of the camp): a step whose open goals are travel only
-- (Own.transitKind: flights and gotos) names the work it leads to, the
-- first of the next PURPOSE_STEPS steps for the character with open quest
-- work: "For Sputtervalve's quests" (the one NPC or
-- object whose quests it takes or hands in), "For quests from X and Y" (two;
-- "X, Y and more" past that), else the quests whose objectives it does
-- ("For “The Tear of the Moons”"). The live or viewed step's last open fly
-- or goto goal (the flight, after the walk to its flight master) carries it
-- as `purposeText` (UI.GoalSubline). Nil when no such step follows.
Own.PURPOSE_STEPS = 6

-- What step n's open work is for, as above, or nil (nothing open there).
-- No tables: the first two names (or quests) and whether there are more.
function Own.purposeOf(n)
	local N = ns.Names
	local w1, w2, wMore, g1, g2
	for g, goal in ipairs(guide.steps[n].goals) do
		local t, q = goal.t, goal.quest
		if q and blocks(goal) and goalApplies(goal) and not unavailableFor(goal) and not Own.goalSkipped(n, g) and not goalDone(n, g, goal) then
			if t == "accept" or t == "turnin" then
				local npc, name = npcOf(goal)
				name = name or (npc and N.Npc(npc)) or (goal.object and (N.Object(goal.object) or goal.objName)) or nil
				if name and name ~= w1 and name ~= w2 then
					if not w1 then w1 = name elseif not w2 then w2 = name else wMore = true end
				end
			elseif not (g1 and g1.quest == q) and not (g2 and g2.quest == q) then
				if not g1 then g1 = goal elseif not g2 then g2 = goal end
			end
		end
	end
	if w2 then return (wMore and L["For quests from %s, %s and more"] or L["For quests from %s and %s"]):format(w1, w2) end
	if w1 then return L["For %s's quests"]:format(w1) end
	if g2 then return L["For %s and %s"]:format(Own.purposeTitle(g1), Own.purposeTitle(g2)) end
	if g1 then return L["For %s"]:format(Own.purposeTitle(g1)) end
	return nil
end

-- A purpose line's quest name, quoted.
function Own.purposeTitle(goal)
	return ns.Quoted(questTitle(goal) or titleOfQuest(goal.quest))
end

-- What travel step s is for (see above), or nil; only for goal g, its last
-- open fly or goto goal.
function Own.travelPurpose(s, g)
	local steps = guide.steps
	local step = steps[s]
	if not (step and Own.transitKind(s)) then return nil end
	for j = #step.goals, 1, -1 do
		local goal = step.goals[j]
		if (goal.t == "fly" or goal.t == "goto") and goalApplies(goal) and not Own.goalSkipped(s, j) and not goalDone(s, j, goal) then
			if j ~= g then return nil end
			break
		end
	end
	local k = 0
	for n = s + 1, #steps do
		local other = steps[n]
		if stepApplies(other) and not isSkipped(n) and not other.along and not other.via then
			if not Own.transitKind(n) and not stepDone(n) then
				local text = Own.purposeOf(n)
				if text then return text end
			end
			k = k + 1
			if k >= Own.PURPOSE_STEPS then return nil end
		end
	end
	return nil
end

local function goalView(s, g, goal, stepStatus, group)
	local status, cur, max, label, pkind
	if stepStatus == "na" then
		status = "na"
	else
		status, cur, max, label, pkind = goalStatus(s, g, goal, stepStatus == "current")
	end
	local progress = (cur and max) and { cur = cur, max = max, label = label, kind = pkind or "count" } or nil
	local verb, subject, kind, detail = describe(goal, s)
	local npc, npcName = npcOf(goal)
	local map, x, y, f, _, z = posOf(goal)
	local alternatives
	if goal.candidates then
		local n = #pickFor(goal).list
		alternatives = n > 0 and n - 1 or 0
	end
	local unavail = status == "skipped" and unavailableFor(goal) or nil
	-- An accept or direct hand-in waiting for the character's level is no task
	-- yet (Fitz, 0.3.6: no level text on pick-ups): not shown, like a goal for another
	-- class; the level-up brings it back (Own.clearMarks). Unless the route
	-- waits on it (Own.waitsOnLevel: a guide that is no leveling guide, or a
	-- dungeon run ahead, with nothing else left open there): then its
	-- "Requires level" line is the one thing the step says.
	-- `waitsLevel`: the level a hidden one waits for (playtest.js's SIMULATE levels the player to it).
	local waitsLevel
	if unavail and unavail.reason == "level" and (goal.t == "accept" or goal.direct or Own.availabilityQuest(goal)) and not Own.waitsOnLevel(s) then
		status, unavail, waitsLevel = "na", nil, tonumber(goal.minLevel or (goal.rewardOf and unavail.accept.minLevel))
	end
	-- A goal of a quest that left the log, held for the player's answer.
	local lost = status == "skipped" and not unavail and Own.lostGoal(goal)
	local text, src = goalText(goal, verb, subject, detail, kind, status == "done" and progress == nil)
	-- The live travel step's way, as the planner chose it (#3922, Own.travelWay), on the row the arrow leads by.
	if stepStatus == "current" and (status == "active" or status == "pending") and (goal.t == "fly" or goal.t == "goto") then
		local way = Own.travelWayFor(s, g)
		if way then text = way end
	end
	local need = player and greyNeed(goal)
	-- A grey accept "Skip grey quests" keeps: the open accept it leads to.
	local opens = need or nil
	return {
		index = g,
		group = group,
		t = goal.t,
		status = status,
		text = text,
		-- A `direct` hand-in still to do: the giver offers it and takes it in one talk.
		directText = Own.directText(goal, status),
		verb = verb,
		subject = subject,
		subjectKind = kind,
		detail = detail,
		progress = progress,
		manual = isManual(goal),
		-- The player can tick any goal but a note (ToggleGoal); `ticked`: a
		-- stored check-off they can clear. `dismissed`: an optional goal they
		-- skipped (SkipGoal), status "skipped".
		tickable = goal.t ~= "note" and status ~= "na",
		ticked = checked(s, g),
		dismissed = Own.goalSkipped(s, g) or nil,
		optional = goal.optional and true or false,
		-- A lure row (shown only where it helps): no "optional" tag, a quiet Skip (UI.GoalLine).
		lure = goal.lure or nil,
		-- A vendor check-off beside other work: it does not hold the step
		-- (Own.sideVendor).
		side = Own.sideVendor(s, goal) or nil,
		note = goal.note,
		-- A line the window paints in the accent (a pick-up guide's "Comes
		-- back at level N", Dungeons/Pickup.lua).
		accent = goal.accent == true or nil,
		map = map, x = x, y = y, f = f, z = z,
		quest = goal.quest, oi = goal.oi, npc = npc, npcName = npcName, item = goal.item,
		-- A learn goal's recipe makes this item: the profession window shows its icon and tooltip (UI/GuideFrame.lua, GF.RecipeArt).
		makes = goal.makes,
		alternatives = alternatives,
		spots = goal.spots and #goal.spots or nil, spread = goal.spread or nil, exact = goal.spots and Spots.exact(goal) or nil,
		lvl = goal.candidates and chosen(goal) and chosen(goal).lvl or nil,
		-- A farm spot's kills, minutes, level gap and second choice (Own.farmView).
		farm = (status == "active" or status == "pending") and Own.farmView(goal) or nil,
		unavailable = unavail and unavail.reason or nil,
		waitsLevel = waitsLevel,
		unavailableText = unavail and unavailableText(unavail) or nil,
		-- Left out because the player skipped a quest it needs (directly or
		-- down the chain): that quest's title (Own.skippedWithTitle).
		skippedWith = unavail and unavail.reason == "pre" and Own.skippedWithTitle(unavail) or nil,
		-- An open accept the game does not confirm: ticked but not in the
		-- quest log, or not listed by its giver (Own.acceptNotice); a goal
		-- of a quest that left the log (Own.lostGoal), greyed while asked.
		noticeText = Own.acceptNotice(s, g, goal, status) or (lost and (Own.failedQuest(goal.quest)
			and L["%s failed: abandon it and take it again"] or L["%s isn't in your quest log"]):format(ns.Quoted(questTitle(goal)))) or nil,
		lost = lost or nil,
		skippedGrey = need == false or nil,
		keptGrey = opens and opens.quest or nil,
		keptGreyText = opens and L["Grey, kept: opens %s"]:format(ns.Quoted(questTitle(opens))) or nil,
		-- A hearth goal still to do while the Hearthstone waits, or while
		-- travelling there is about as fast (#576, Own.hearthText).
		hearthText = (status == "active" or status == "pending") and Own.hearthText(goal) or nil,
		-- A travel step's flight or walk on the live or viewed step: the work
		-- it leads to (Own.travelPurpose, #1588).
		purposeText = stepStatus == "current" and (goal.t == "fly" or goal.t == "goto") and (status == "active" or status == "pending")
			and Own.travelPurpose(s, g) or nil,
		-- A level goal still to reach: the XP it takes (Own.xpLeft).
		xpLeft = goal.t == "level" and (status == "active" or status == "pending") and Own.xpLeft(goal) or nil,
		-- A level goal: the XP of the finished quests the guide hands in before
		-- the level is needed (Own.levelCover), while some is still to earn
		-- (`readyXp`), or covering it all: done, "hand in first" (`handInFirst`).
		readyXp = goal.t == "level" and s >= 1 and (status == "active" or status == "pending") and Own.levelCover(s, goal) or nil,
		handInFirst = goal.t == "level" and s >= 1 and status == "done" and not Own.levelReached(goal.level, goal.frac) and select(2, Own.levelCover(s, goal)) or nil,
		skillLine = goal.skillLine, spell = goal.spell, faction = goal.faction,
		-- A `spec` goal: "known", "picked", "other" (another of its group known or picked) or nil (Own.specState).
		specState = goal.t == "spec" and Own.specState(goal.spell, goal.specs) or nil,
		-- A `way` goal: "picked", "other" (another way is the pick) or nil (Own.wayState).
		wayState = goal.t == "way" and Own.wayState(goal.way) or nil,
		standing = goal.standing, standingName = goal.standing and standingName(goal.standing) or nil,
		achievement = goal.achievement, criteria = goal.criteria,
		rewards = goal.rewards,
		-- A `complete` goal reads as its quest's objectives (Own.objectiveLines),
		-- "Use <item>:" first while the item the quest hands over is in the bags.
		objectiveLines = goal.t == "complete" and status ~= "na" and Own.objectiveLines(goal, status == "done") or nil,
		useItem = goal.t == "complete" and (status == "active" or status == "pending") and Own.useItemName(goal) or nil,
		-- Group content (compiled `group`: elite, dungeon, raid or an author's
		-- group size); `group` above is the goal's field group.
		party = type(goal.group) == "table" and type(goal.group.kind) == "string" and goal.group or nil,
		-- An escort quest's accept or objective (compiled `escort`).
		escort = goal.escort == true or nil,
		-- A dungeon's way in: a dungeon guide's "Enter <dungeon>" (its
		-- `entrance`) or a leveling guide's dungeon run (`when dungeon`);
		-- the window says where to find a group (UI.FinderLine).
		entrance = (goal.entrance == true or Own.dungeonStep(guide.steps[s] or NONE)) or nil,
		-- A timed quest's accept: the seconds it allows (compiled `limit`,
		-- quests.json; Quests/Timed.lua says so before it is taken).
		limit = goal.t == "accept" and goal.limit or nil,
		-- Quest work a later guide hands in: that guide's id (Own.carriedTo).
		carriedTo = Own.carriedTo(s, g, goal, status),
		-- A collect's source (compiled `from`); `inText`: the goal's text
		-- already names it.
		source = src,
		-- A material's counts, way and price (Own.materialView).
		materials = Own.materialView(goal, status),
	}
end

-- A reward still missing when its awarding quest is unavailable (#4505).
-- The route passes the work, but the step has not earned the item.
function Own.unavailableReward(s)
	for g, goal in ipairs(guide.steps[s].goals) do
		if goal.rewardOf and goalApplies(goal) and not goalDone(s, g, goal) then
			local u = unavailableFor(goal)
			if u then return Own.availabilityQuest(goal), u end
		end
	end
end

local function stepStatusOf(s)
	local step = guide.steps[s]
	if not stepApplies(step) then return "na" end
	if s == current then return "current" end
	if current and s > current then return "upcoming" end
	if stepDone(s) then return Own.unavailableReward(s) and "skipped" or "done" end
	-- Behind a look-ahead: still to do. Otherwise passed without being done:
	-- skipped, or live state regressed since the last evaluation (the next
	-- one corrects it).
	if computed and s >= computed and not isSkipped(s) then return "upcoming" end
	return "skipped"
end

-- Whether the route passes over step i when it gets there: it applies and is already done for the character (its
-- level reached, its skill or item had, its rank trained: stepDone, what moving on uses), or the player skipped it.
-- The window's "Next step:" names the first step after the live one that does not.
function Engine.StepPasses(i)
	if not guide or type(i) ~= "number" or not guide.steps[i] then return false end
	local step = guide.steps[i]
	if not stepApplies(step) then return true end
	if not player then refreshPlayer() end
	return isSkipped(i) or stepDone(i) or false
end

---------------------------------------------------------------------------
-- Waypoint and goto arrival
---------------------------------------------------------------------------

-- A teleport to the bind point the character can cast now (a Shaman's
-- Astral Recall: Nav/Transit.lua's `bind`, known, ready): it takes the player
-- where the Hearthstone does. { spell, name, ... } or nil.
function Own.bindRecall()
	local X = ns.Transit
	if not (X and X.Teleports) then return nil end
	local ok, list = pcall(X.Teleports)
	if not (ok and type(list) == "table") then return nil end
	for _, e in ipairs(list) do
		if e.bind and (e.ready or 0) <= 0 then return e end
	end
	return nil
end

-- A hearth goal while the Hearthstone cannot take the player there (#576):
-- seconds until it is ready, 0 with no Hearthstone in the bags; nil when it
-- is ready, or a teleport to the bind point is (Own.bindRecall: Astral
-- Recall does a hearth goal as well), or QoL, which reads it, is not loaded.
function Own.hearthWait(goal)
	if goal.t ~= "hearth" then return nil end
	local Q = ns.QoL
	local h = Q and Q.GetHearth and Q.GetHearth()
	if not h then return nil end
	local wait = not h.have and 0 or (h.remaining or 0) > 0 and h.remaining or nil
	if wait and Own.bindRecall() then return nil end
	return wait
end

-- The inn a hearth goal's location names (Nav/Travel.lua's inns), to walk to.
function Own.hearthInn(goal)
	local nav = ns.Nav
	local inn = nav and nav.FindInn and nav.FindInn(goal.npc, goal.location)
	if inn and inn.map and inn.x and inn.y then return inn end
	return nil
end

-- A hearth goal whose Hearthstone is bound at another inn (#667): the bind
-- location, as the client names it. nil when bound at the goal's inn (the
-- same check as `sethome`), and when the data does not know both inns, so
-- an inn it cannot place never reads as elsewhere.
function Own.hearthElsewhere(goal)
	if goal.t ~= "hearth" then return nil end
	local nav = ns.Nav
	local want = nav and nav.FindInn and nav.FindInn(goal.npc, goal.location)
	local bound = want and nav.BoundInn and nav.BoundInn()
	if not bound or bound == want then return nil end
	local C = Compat()
	local loc, areaName = C.GetBindLocation(), C.GetAreaName
	if not loc or loc == "" or same(loc, goal.location) then return nil end
	if areaName and (same(loc, areaName(want.area)) or same(loc, areaName(goal.area))) then return nil end
	return loc
end

-- Seconds the way to a hearth goal's inn takes without the Hearthstone:
-- walks, flights and boats as the arrow would plan them (Nav.EstimateTravel
-- with noHearth, cached there for a few seconds); nil when unknown.
function Own.hearthTrip(inn)
	local nav = ns.Nav
	if not (inn and nav and nav.EstimateTravel) then return nil end
	local ok, s = pcall(nav.EstimateTravel, nil, inn, nil, true)
	if ok and type(s) == "number" then return s end
	return nil
end

-- What a Hearthstone costs and is worth, as the route planner prices it
-- (Nav/Travel.lua): its cast and loading screen, the time it must save, and
-- how long the way without it must take before its hour's cooldown is spent
-- on a trip (only on a long haul).
function Own.hearthCost()
	local nav = ns.Nav
	return (nav and nav.HEARTH_SECONDS) or 15, (nav and nav.HEARTH_MARGIN) or 120, (nav and nav.HEARTH_MIN_TRIP) or 180
end

-- How to make a hearth goal's trip now: wait (Own.hearthWait), the inn
-- (Own.hearthInn), the trip there without the Hearthstone in seconds
-- (Own.hearthTrip, only while the inn is known), and `go`: travel there
-- yourself, as the Hearthstone waits, is missing or is bound at another inn
-- (Own.hearthElsewhere, #667), or, ready, saves less than the planner's
-- margin over the trip or the trip is shorter than its minimum (the inn is
-- close or a short flight away). Never holds the step: arriving checks the
-- goal off either way.
function Own.hearthPlan(goal)
	local wait = Own.hearthWait(goal)
	local inn = goal.t == "hearth" and Own.hearthInn(goal) or nil
	local trip = inn and Own.hearthTrip(inn)
	local cast, margin, minTrip = Own.hearthCost()
	local go = wait ~= nil or Own.hearthElsewhere(goal) ~= nil or (trip ~= nil and (trip <= cast + margin or trip < minTrip))
	return wait, inn, trip, go
end

-- "under a minute", "23 min" (to the millisecond first, so a clock a hair past
-- a minute does not round one more up).
function Own.minutes(seconds)
	return seconds < 60 and L["under a minute"] or L["%d min"]:format(math.ceil(math.floor(seconds * 1000 + 0.5) / 60000))
end

-- "Ride to" rather than "Walk to" on the way to a hearth goal's inn and the
-- flight master (Own.flyFromAim): the character has the riding skill
-- (ns.CanRide) and is not a ghost (a ghost walks, Nav/Travel.lua). The arrow's
-- label (waypointOf) and the line under the goal (Own.hearthText) both ask
-- this, so they agree.
function Own.rides()
	local T = ns.Nav and ns.Nav.travel
	return ns.CanRide() and not (T and T.IsGhost and T.IsGhost())
end

-- The line under a hearth goal: how long the Hearthstone waits and, where
-- the trip there is known, whether to set off now or wait for it; with the
-- Hearthstone ready, that travelling is about as fast when it is. Bound at
-- another inn, that first: hearthing would land there (#667). nil when
-- hearthing is the way.
function Own.hearthText(goal)
	if goal.t ~= "hearth" then return nil end
	local wait, inn, trip, go = Own.hearthPlan(goal)
	local elsewhere = Own.hearthElsewhere(goal)
	if elsewhere then
		local _, subject = describe(goal)
		return (inn and (Own.rides() and L["Your Hearthstone is bound to %s, not %s: ride to the inn"] or L["Your Hearthstone is bound to %s, not %s: walk to the inn"])
			or L["Your Hearthstone is bound to %s, not %s"]):format(elsewhere, subject)
	end
	if not wait then
		if go then return L["The inn is only %s away: travel there and keep the Hearthstone"]:format(Own.minutes(trip)) end
		-- The Hearthstone waits or is not in the bags, Astral Recall is ready: it names the spell.
		local h = ns.QoL and ns.QoL.GetHearth and ns.QoL.GetHearth()
		local r = not (h and h.have and (h.remaining or 0) <= 0) and Own.bindRecall()
		if r then return L["Cast %s"]:format(r.name or "") end
		return nil
	end
	if wait == 0 then
		return inn and (Own.rides() and L["No Hearthstone in your bags: ride to the inn"] or L["No Hearthstone in your bags: walk to the inn"]) or L["No Hearthstone in your bags"]
	end
	local left = Own.minutes(wait)
	if trip then
		local cast = Own.hearthCost()
		if trip <= wait + cast then return L["Hearthstone ready in %s; the trip takes %s: set off now"]:format(left, Own.minutes(trip)) end
		return L["Hearthstone ready in %s, sooner than the %s trip: wait for it"]:format(left, Own.minutes(trip))
	end
	return (inn and (Own.rides() and L["Hearthstone ready in %s: ride to the inn, or wait for it"] or L["Hearthstone ready in %s: walk to the inn, or wait for it"])
		or L["Hearthstone ready in %s"]):format(left)
end

-- Ranks for a fallback waypoint: blocking goals first, then optional goals,
-- then notes (which never complete).
local function waypointRank(goal)
	if goal.t == "note" then return 3 end
	if goal.optional then return 2 end
	return 1
end

-- `area`: the spawn area's radius in yards when the goal has spots (Nav
-- counts the whole area as reached); `r` stays the arrival margin. An area
-- objective's waypoint, and a goal's of exact points (Spots.exact, radius 0),
-- also carries `search` (Nav never says arrived), `spots` (the goal's list,
-- for the map marks), `spot` (its index) and for points `exact` (the maps
-- mark each one, Nav/Layers.lua).
-- `z`: the goal's height at that point (posOf), for the walking engine's floor.
-- `at`: a group (stepGroups) whose place stands in for the goal's own.
-- `s`: the goal's step, when not the current one (an along goal).
-- `held`: a goal done for the player that a party member still needs
-- (Own.partyAim), pointed at all the same.
local function waypointOf(g, goal, at, s, held)
	s = s or current
	local map, x, y, f, area, z
	local walk
	-- A gathering area goal leads into its area (Own.areaEntry) even in a group with a place of its own (not
	-- "141 yd Collect Copper Ore" at a group's point while the player stood in Red Cloud Mesa).
	if at and goal.candidates and Own.isAreaGoal(goal) then at = nil end
	if at then
		map, x, y, f, z = at.map, at.x, at.y, at.f, at.z
	else
		map, x, y, f, area, z = posOf(goal)
		-- A hearth goal has no place of its own; while the Hearthstone waits,
		-- is bound at another inn (#667) or travelling is about as fast
		-- (Own.hearthPlan), the arrow leads to its inn (#576).
		if not map and goal.t == "hearth" then
			local _, inn, _, go = Own.hearthPlan(goal)
			if go and inn then map, x, y, f, walk = inn.map, inn.x, inn.y, inn.f, true end
		end
	end
	if not (map and x and y) or not goalApplies(goal) or unavailableFor(goal) or Own.goalSkipped(s, g) or Own.lostGoal(goal)
		or (not held and goalDone(s, g, goal)) then return nil end
	local verb, subject, kind, detail = describe(goal, s)
	local many = area and #goal.spots > 1
	local exact = area and Spots.exact(goal) or nil
	-- A gathering area (Own.areaEntry): the area it leads into (`areaCand`), so the arrow arrives anywhere in it (its
	-- subzone, or near its nodes: Engine.InArea) and rests there (Nav.Sample).
	local ac = goal.candidates and Own.isAreaGoal(goal) and chosen(goal) or nil
	return {
		map = map, x = x, y = y, f = f, z = z,
		label = (ac and Own.areaLabel(goal, s, ac, subject))
			or walk and (Own.rides() and L["Ride to %s"] or L["Walk to %s"]):format(subject) or (goalText(goal, verb, subject, detail, kind)),
		stepIndex = s, goalIndex = g, kind = goal.t, quest = goal.quest,
		r = goal.r or DEFAULT_RADIUS, area = area,
		placeGoal = (at ~= nil or (goal.t == "goto" and goal.area ~= nil)) or nil,
		search = area and (goal.spread or exact) or nil,
		spots = many and goal.spots or nil, spot = many and Spots.index(goal) or nil, exact = many and exact or nil,
		areaCand = ac, place = ac and Own.areaPlace(ac) or nil,
		-- An escort's giver after the escort failed (Own.escortFailed, #5009): the NPC walked off and may not be back yet.
		warning = goal.t == "accept" and goal.escort and Own.escortFailed[goal.quest] and Own.respawnNote(goal) or nil,
	}
end

-- The arrow's note at an escort's giver after the escort failed: "If Lakota Windsong isn't there, wait for the
-- respawn" (the accept's NPC by name), else the window's escort line in plain words.
function Own.respawnNote(goal)
	local name = goal.npc and ns.Names.Npc(goal.npc) or goal.npcName
	if not name then return L["Escort: if the NPC is not there, wait for it to respawn"] end
	return L["If %s isn't there, wait for the respawn"]:format(name)
end

-- A gathering area's place as a journey's last walk names it ("Walk to Red Cloud Mesa"): its subzone, open ground's
-- nearest one; with its compass word while another area the step offers shares the name (Own.areaCompass).
function Own.areaPlace(c)
	local place = (c.aid and ns.Names and ns.Names.Area and ns.Names.Area(c.aid)) or c.area or nil
	local dir = place and Own.areaDirs[c]
	return dir and dir():format(place) or place
end
Engine.AreaPlace = Own.areaPlace

-- The arrow's (and the journey's) label for a gathering area goal: what to do there, in the step's action row's words,
-- and where ("Mine Copper Veins in Drygulch Ravine", "Mine Rough Stone near Bael'dun Digsite, Mulgore", "Skin Durotar
-- Tigers and Mottled Boars in Razormane Grounds"), never the goal's "Raise Mining to 65": one name for the step
-- wherever it is said. A skill goal: KindCraft's GatherAction, the kinds or beasts the step's areas offer (else the
-- area's beasts, two at most, else its step's title before the " · " where-part, without its "until N": the count
-- column says it); a collect (a crafting guide's material gathered): the line's verb and the item, as its row names
-- the item under the way picked. nil: no words for it. Kept per goal for its step, area and subject while the picks'
-- context holds (contextGen, as pickFor keeps the areas it reads): the waypoint is built on every evaluation (a bag
-- update at a vendor, every few tenths of a second), the words only when what they say can change.
Own.areaLabels = setmetatable({}, { __mode = "k" }) -- goal -> { s, c, subject, gen, label }
function Own.areaLabel(goal, s, c, subject)
	local m = Own.areaLabels[goal]
	if m and m.s == s and m.c == c and m.subject == subject and m.gen == contextGen then return m.label end
	local label = Own.areaLabelNow(goal, s, c, subject)
	if not m then
		m = {}
		Own.areaLabels[goal] = m
	end
	m.s, m.c, m.subject, m.gen, m.label = s, c, subject, contextGen, label
	return label
end
function Own.areaLabelNow(goal, s, c, subject)
	local line = Own.gatherLine(goal)
	local what
	local KC = ns.KindCraft
	-- A paired gathering step's (Herbalism + Mining) way there names both and no kind: "Gather and mine in Valley of
	-- Trials" (its two actions with the place after the second read as if only that one were there).
	if goal.t == "skill" and Own.areaMates(goal) then
		what = L["Gather and mine"]
	elseif goal.t == "skill" and KC and KC.GatherObject then
		local view = { index = s, title = guide and guide.steps[s] and guide.steps[s].title }
		if KC.GatherObject(view, goal) then what = KC.GatherAction(view, goal) end
	end
	local ids = not what and line == 393 and Own.areaBeastIds(c) or nil
	if ids then
		local N, names = ns.Nodes, {}
		for _, id in ipairs(ids) do
			local n = N and N.KindName and N.KindName(-id)
			if n and n ~= "" then names[#names + 1] = n end
		end
		local who = names[1]
		if #names == 2 then who = L["%s and %s"]:format(names[1], names[2]) end
		if #names > 2 then who = L["%s and %d more"]:format(names[1], #names - 1) end
		if who then what = L["Skin %s"]:format(who) end
	end
	if not what and goal.t == "skill" then
		local title = guide and guide.steps[s] and guide.steps[s].title
		local head = type(title) == "string" and (title:match("^(.-) \194\183 ") or title) or nil
		if head and goal.level then head = head:gsub("%s+until%s+" .. tostring(goal.level) .. "$", "") end
		if head and head ~= "" then what = head end
	end
	if not what and goal.t == "collect" and subject then
		if line == 186 then what = L["Mine %s"]:format(subject)
		elseif line == 182 then what = L["Gather %s"]:format(subject)
		elseif line == 393 then what = L["Skin %s"]:format(subject)
		elseif line == 356 then what = L["Fish for %s"]:format(subject) end
	end
	if not what then return nil end
	local place = Own.areaPlace(c)
	if not place then return what end
	if c.near then
		local C = Compat()
		return L["%s near %s, %s"]:format(what, place, (C.GetMapName and C.GetMapName(c.map)) or "")
	end
	return L["%s in %s"]:format(what, place)
end

-- A "Go to" naming its step (the window's header) in a field group that holds
-- other goals: it names the area those goals are in, not a goal of its own.
function Own.isHeader(step, goal, grp)
	if goal.t ~= "goto" or not step.title or goal.text ~= step.title or not grp or grp.kind ~= "here" then return false end
	for _, j in ipairs(grp.goals) do
		local other = step.goals[j]
		if other ~= goal and other.t ~= "note" and goalApplies(other) then return true end
	end
	return false
end

-- The current goal of step s, the one the window marks and the arrow leads
-- to: in the focus group, the first open blocking goal, else the first open
-- optional one; the group's header only when nothing else is open. When that
-- first blocking goal is a field goal (kill, collect, interact with a place)
-- and the group has two or more such goals open before its next mandatory
-- interaction, their routed first stop takes its place (Own.nearestField:
-- level-aware and sticky, never switched in a fight). A goto before a grind
-- (Own.grindAfter) gives way to it: the arrow
-- leads to the grind mob's nearest spawn area, the goto only where the mob
-- has none. A flight step the arrow leads to the flight's end (Own.flyAim)
-- marks its flight, not the walk to the flight master it names. Returns its
-- index (or nil) and the open header's index (or nil).
function Own.currentGoal(s, groups, focus)
	local grp = focus and groups[focus]
	if not grp then return nil end
	local step = guide.steps[s]
	local _, flown = Own.flyAimed(s)
	if flown then
		for _, g in ipairs(grp.goals) do
			if g == flown then return g, nil end
		end
	end
	local header, optional, first, fields, barrier
	for _, g in ipairs(grp.goals) do
		local goal = step.goals[g]
		if goal.t ~= "note" and goalApplies(goal) and not unavailableFor(goal) and not Own.goalSkipped(s, g) and not Own.lostGoal(goal)
			and not goalDone(s, g, goal) then
			if Own.isHeader(step, goal, grp) then
				header = header or g
			-- A use whose objective a placed collect, kill or click of the step
			-- counts (the extractor on the Gnawed Corpses, a Taming Rod on its
			-- beast) is neither a stop nor a barrier: the arrow tours that row's
			-- spots, and the use only gives the button and the step key their item.
			elseif goal.optional then
				if not Own.useCompanion(s, g) then optional = optional or g end
			elseif not Own.useCompanion(s, g) then
				first = first or g
				-- A gather another item's use spends (`spentBy`, #4270) is taken in
				-- its order, never toured: it may need what a goal before it
				-- fetches (the Mana Sieve before the Coalesced Mana Crystals), and
				-- the use after it needs what it gathers.
				local spent = goal.t == "collect" and not goal.quest and goal.spentBy ~= nil
				if Own.isField(goal) and not spent and not barrier then
					fields = fields or {}
					fields[#fields + 1] = g
					-- One item for no quest (Cozzle's Key, the Excavation Tools): what
					-- comes after it needs it, so the tour stops there (#1953).
					if goal.t == "collect" and not goal.quest and (goal.count or 1) == 1 then barrier = true end
				elseif (spent or not Own.isField(goal)) and not (g == first and goal.t == "goto" and Own.grindAfter(s, grp, g)) then
					barrier = true
				end
			end
		end
	end
	if first and step.goals[first].t == "goto" then first = Own.grindAfter(s, grp, first) or first end
	-- An accept the quest's own item starts waits for that item: while the bags
	-- lack it, an open optional goal before it leads instead, the way to a new
	-- one (Another Power Source? before Tanaris Field Sampling, #4577).
	if first and optional and optional < first and Own.startLacking(step.goals[first]) then return optional, header end
	if first then
		Own.meetKills[step] = nil
		if fields and #fields >= 2 and fields[1] == first then
			first = Own.nearestField(s, Own.pointFields(s, fields) or fields)
		else
			Own.nearPick[step] = nil
		end
		return first, header or Own.headerOf(s, grp, first)
	end
	return optional or header, header
end

-- Whether goal is an accept its quest's item starts (no giver) and the bags
-- hold none of that item.
function Own.startLacking(goal)
	return goal.t == "accept" and goal.item ~= nil and not goal.npc and not goal.object and (Compat().GetItemCount(goal.item) or 0) < 1
end

-- The placed field goal (collect, kill, interact) of step s that counts the
-- same quest objective as its use goal g, or nil: the use is done when that
-- objective is, so the arrow leads by the field goal's spots and the use has
-- no place of its own (Gloomrise's toxin samples). A field goal
-- the player skipped or that does not apply leaves the use its own place, and
-- so does a use with a search loop of its own (Own.isSearch: the Temporal
-- Displacer walked over the rifts before its parasites), which leads as it is.
function Own.useCompanion(s, g)
	local step = guide.steps[s]
	local goal = step.goals[g]
	if goal.t ~= "use" or not goal.quest or not goal.oi or Own.isSearch(goal) then return nil end
	for j, other in ipairs(step.goals) do
		if j ~= g and other.quest == goal.quest and other.oi == goal.oi and Own.FIELD[other.t] and Own.isField(other)
			and goalApplies(other) and not unavailableFor(other) and not Own.goalSkipped(s, j) then
			return j
		end
	end
	return nil
end

-- The open header of a group after goal index `after` (a header comes first,
-- so this is rarely reached).
function Own.headerOf(s, grp, after)
	local step = guide.steps[s]
	for _, g in ipairs(grp.goals) do
		local goal = step.goals[g]
		if g > after and Own.isHeader(step, goal, grp) and not goalDone(s, g, goal) then return g end
	end
	return nil
end

-- Whether group grp holds a goal for quest q.
function Own.dealsWith(grp, goals, q)
	for _, g in ipairs(grp.goals) do
		if goals[g].quest == q then return true end
	end
	return false
end

-- The arrow's place for a turn-in of quest q that is not ready while along
-- steps hold its work (#853, #862): the nearest of those goals with a place
-- (Own.fieldDistance; the first where nothing is measurable), as if the
-- player had chosen it (Engine.AimAlong). Nil when none has one.
function Own.alongAim(q)
	local c, px, py = Compat().GetPlayerWorldPosition()
	local best, bestD
	for _, e in ipairs(Own.alongWork(q)) do
		local goal = guide.steps[e[1]].goals[e[2]]
		-- A use its field goal counts leads by that goal's spots (Own.useCompanion).
		local wp = not Own.useCompanion(e[1], e[2]) and waypointOf(e[2], goal, nil, e[1]) or nil
		if wp then
			local d = c and Own.fieldDistance(goal, c, px, py)
			if not best or (d and (not bestD or d < bestD)) then best, bestD = wp, d end
		end
	end
	return best
end

-- The arrow's place for a turn-in of quest q that is not ready while an update
-- left its work behind the player (Own.passAdded, Engine.GetBehind): that
-- work's first open goal, where its "Still to do" row's click leads
-- (Engine.AimBehind). #2682, #2595: 0.4.0 moved Thistlefur's quests into new
-- Ashenvale steps behind players who carried them, and their hand-ins onto the
-- Zoram'gar stop they were at, so the arrow led to Karang for a quest at 0/2.
-- Nil when none has a place. The behind list's walk over the guide only for a
-- quest it can hold: one the update left behind (CharState().behind).
function Own.behindAim(q)
	local b = q and guide and ns.CharState().behind
	local mine = type(b) == "table" and b[guide.id]
	if not (mine and mine[q]) or Compat().IsQuestReadyForTurnIn(q) then return nil end
	for _, e in ipairs(Engine.GetBehind()) do
		if e.quest == q then return waypointOf(e.goal, guide.steps[e.step].goals[e.goal], nil, e.step) end
	end
	return nil
end

-- While the window asks about a quest that left the log (Engine.LostQuestion),
-- the arrow leads back to its giver, where Go back for it takes the route
-- (#1365): its first accept the character can take before the step the hold
-- keeps, pointed at although the hold reads it done. Nil when none has a place.
function Own.lostAim()
	local q = Engine.LostQuestion()
	if not q then return nil end
	local upTo = ns.CharState().lostQuests[guide.id][q]
	for _, a in ipairs(layoutOf(guide).accepts[q] or NONE) do
		if a.s < upTo and stepApplies(a.step) and not isSkipped(a.s) then
			local wp = waypointOf(tonumber(a.key:match(":(%d+)$")), a.goal, nil, a.s, true)
			if wp then return wp end
		end
	end
	return nil
end

-- Step s's quest that failed in the log (Own.failedQuest), with nothing else
-- open in the step: the arrow leads to its giver, where it is taken again
-- once abandoned (the accept nearest before s, else the first in the guide,
-- pointed at although it reads done). Nil when no accept has a place.
function Own.failedAim(s)
	for _, goal in ipairs(guide.steps[s].goals) do
		local q = goal.quest
		if q and goal.t ~= "accept" and goalApplies(goal) and Own.failedQuest(q) then
			local list, best = layoutOf(guide).accepts[q] or NONE, nil
			for _, a in ipairs(list) do -- in step order
				if stepApplies(a.step) and (a.s <= s or not best) then best = a end
			end
			local wp = best and waypointOf(tonumber(best.key:match(":(%d+)$")), best.goal, nil, best.s, true)
			if wp then return wp end
		end
	end
	return nil
end

-- A timed quest's hand-in pulled forward (Quests/Timed.lua, Timed.Pulling:
-- the route's way there gets in after its timer runs out, going now still
-- makes it): the arrow leads to that hand-in, a later step's goal, ahead of
-- the live step's other errands; the window's While-here panel says why.
-- Nil when no hand-in is pulled.
function Own.timedAim()
	local T = ns.Timed
	local q = T and T.Pulling and T.Pulling()
	if not q then return nil end
	local s, g = T.Pulled(q)
	local goal = s and guide.steps[s] and guide.steps[s].goals[g]
	if not (goal and goal.t == "turnin" and goal.quest == q) then return nil end
	return waypointOf(g, goal, nil, s)
end

-- The arrow's goal: the one the player chose in the current step (a row
-- click, the next spot), while it is open and its quest is not waiting for
-- its accept in the step (Own.acceptFirst); else the current goal's own place;
-- else the header's; else the focus group's first open located goal
-- (blocking, then optional, then notes); else, for a quest's current goal,
-- the place of the focus group or of the nearest group before it for that
-- quest. The arrow only ever points at a goal the guide window shows. A done
-- step (no focus, e.g. viewed with Prev) has nothing to point at, even when
-- optional goals are left open; nor has a Class guide the character cannot
-- start yet (Own.startGate), or another race's starting zone the player has
-- not reached (Own.awayStart), on its live step; nor, on any step, has a
-- guide of the other faction (Engine.OtherFaction, #2462: its towns are the
-- enemy's). An along goal the player
-- chose (Engine.AimAlong) leads while it is listed and open; so does, before
-- a turn-in that is not ready, its quest's work in along steps (Own.alongAim)
-- or the work an update left behind the player (Own.behindAim);
-- so does the "While you're here" line the player clicked (Engine.AimWhileHere),
-- while it shows. On the live step, a quest that left the log and waits for
-- the player's answer leads back to its giver (Own.lostAim), whose accept the
-- window's notice names; a timed quest's hand-in the route would reach too
-- late leads ahead of the step's errands (Own.timedAim). A flight step leads
-- to the flight's end while the travel planner flies there (Own.flyAim), past
-- the flight master it names.
function Own.workWaypoint()
	if not current or Guides.OtherFaction(guide, player) or (current == computed and (Own.startGate(guide) or Own.awayStart(guide))) then return nil end
	local goals = guide.steps[current].goals
	if aim then
		for g, goal in ipairs(goals) do
			if goal == aim and not Own.acceptFirst(current, goal) then
				local wp = waypointOf(g, goal)
				if wp then return wp end
			end
		end
		local as, ag = Own.alongOf(aim)
		local wp = as and waypointOf(ag, aim, nil, as)
		if wp then return wp end
		local here = Own.hereOf(aim)
		wp = here and waypointOf(here.g, aim, nil, here.s)
		if wp then return wp end
	end
	-- An escort under way, in any step of the guide, leads to where its walk ends, saying whom to escort
	-- (Own.escortAim, #5009, #5446): the NPC walks now, whatever step the route is on.
	if current == computed then
		local escort = Own.escortAim()
		if escort then return escort end
	end
	if Own.specOpen(goals) or Own.wayOpen(goals) then return nil end
	if current == computed then
		local wp = Own.lostAim() or Own.partyAim(current) or Own.timedAim()
		if wp then return wp end
	end
	local fly = Own.flyAim(current) or Own.flyFromAim(current) or Own.crossAim(current)
	if fly then return fly end
	local groups, focus = stepGroups(current)
	local grp = focus and groups[focus]
	if not grp then return current == computed and Own.failedAim(current) or nil end
	local cg, header = Own.currentGoal(current, groups, focus)
	if cg and goals[cg].t == "turnin" then
		local wp = Own.alongAim(goals[cg].quest) or Own.behindAim(goals[cg].quest)
		if wp then return wp end
	end
	local wp = cg and waypointOf(cg, goals[cg])
	if wp then
		-- A place objective leading a step of kills done on the way (Own.pointFields): which ones, under the arrow.
		-- Not the mob the led goal's item comes from: that kill is the goal's own (#4268: "Kill Xavaric for Flute of
		-- Xavaric · kill Xavaric as you meet them").
		local kills = Own.meetKills[guide.steps[current]]
		if kills then
			local led, from = goals[cg], {}
			if (led.fromKind or "npc") == "npc" then
				if led.fromId then from[led.fromId] = true end
				for _, e in ipairs(led.fromNpcs or {}) do
					if e.npc then from[e.npc] = true end
				end
			end
			local names = {}
			for _, g in ipairs(kills) do
				local _, subject = describe(goals[g], current)
				if subject and subject ~= "" and not (goals[g].npc and from[goals[g].npc]) then names[#names + 1] = subject end
			end
			if #names > 0 then wp.label = wp.label .. " · " .. L["kill %s as you meet them"]:format(table.concat(names, ", ")) end
		end
		return wp
	end
	wp = header and waypointOf(header, goals[header])
	if wp then return wp end
	for rank = 1, 3 do
		for _, g in ipairs(grp.goals) do
			local goal = goals[g]
			if waypointRank(goal) == rank then
				wp = waypointOf(g, goal)
				if wp then return wp end
			end
		end
	end
	-- Nothing open in the focus group has a place (a bare `complete` after its
	-- giver's goals, #256): a quest's goal takes the place of its group's work
	-- (Own.questPlace).
	return cg and goals[cg].quest and Own.questPlace(cg, goals, groups, focus) or nil
end

-- The place of quest goal cg of the live step (`goals` its goals) that has
-- none of its own: its group's (a goto already reached), else the nearest
-- group's before it that deals with the same quest (the giver, an escort's
-- start). Never a later group's: the window does not show it yet, and a
-- turn-in's place does not lead to the objective. Nil without one.
function Own.questPlace(cg, goals, groups, focus, s)
	local grp, quest = groups[focus], goals[cg].quest
	if grp.map then return waypointOf(cg, goals[cg], grp, s) end
	for i = focus - 1, 1, -1 do
		local before = groups[i]
		if before.map and Own.dealsWith(before, goals, quest) then return waypointOf(cg, goals[cg], before, s) end
	end
	return nil
end

-- The escort under way, in any step of the loaded guide (#5446: Ringo's,
-- taken at Spraggle Frock while the route was still at the Northern Pylon):
-- an escort's work (layoutOf's `escortWork`: a goal with the compiled
-- `escort` other than its accept) for this character, not done, its quest
-- in the log and not failed (the escorted NPC walks from the accept on). The
-- live step's first, else the first in step order. -> s, g, goal | nil.
function Own.escortUnderway()
	if not guide then return nil end
	local C, found = Compat(), nil
	for _, e in ipairs(layoutOf(guide).escortWork) do
		local goal = e.goal
		if (not found or e.s == computed) and C.IsOnQuest(goal.quest) and goalApplies(goal) and not Own.failedQuest(goal.quest)
			and not goalDone(e.s, e.g, goal) then
			found = e
			if e.s == computed then break end
		end
	end
	if not found then return nil end
	return found.s, found.g, found.goal
end

-- The arrow during an escort under way (#5009; Own.escortUnderway, any step
-- of the guide, #5446). It says whom, "Escort Lakota Windsong" (the NPC of
-- the quest's accept), and leads to where the walk ends: the quest's event
-- objective in the quest database (Own.escortEnd), else the goal's own
-- place, else the one its quest falls back to in its step (Own.questPlace:
-- the escort's start). The waypoint's `escort` is the NPC's id: while that
-- NPC is in sight the arrow says to stay with it instead of pointing
-- (Nav/Escort.lua). Nil otherwise.
function Own.escortAim()
	local s, g, goal = Own.escortUnderway()
	if not s then return nil end
	local q = goal.quest
	local npc, name
	for _, a in ipairs(layoutOf(guide).accepts[q] or NONE) do
		if a.goal.npc then
			npc, name = a.goal.npc, a.goal.npcName
			break
		end
	end
	name = npc and ns.Names.Npc(npc) or name
	if not name then return nil end
	local e = Own.escortEnd(q)
	local wp = (e and waypointOf(g, goal, e, s)) or waypointOf(g, goal, nil, s)
	if not wp then
		local groups, _, groupOf = stepGroups(s)
		wp = groupOf[g] and Own.questPlace(g, guide.steps[s].goals, groups, groupOf[g], s)
	end
	if not wp then return nil end
	wp.label, wp.escort = L["Escort %s"]:format(name), npc
	return wp
end

-- Where escort quest q's walk ends: its event objective's place in the quest
-- database (the spot the game counts the escort done at, as the quest map's
-- marker shows it) -> { map, x, y, f }, or nil (no database loaded, no place).
-- Kept per quest once the database has answered.
Own.escortEnds = {}
function Own.escortEnd(q)
	local e = Own.escortEnds[q]
	if e ~= nil then return e or nil end
	local Q = ns.QuestDB
	if not (Q and Q.IsLoaded()) then return nil end
	local rec = Q.GetQuest(q)
	e = false
	for _, o in ipairs(rec and rec.objectives or NONE) do
		if o.kind == "event" and o.map and o.x and o.y then
			e = { map = o.map, x = o.x, y = o.y, f = o.f }
			break
		end
	end
	Own.escortEnds[q] = e
	return e or nil
end

-- The arrow's waypoint: the live step's work, or a via on the way to it
-- (Own.viaAim, #4467).
local function findWaypoint()
	local wp = Own.workWaypoint()
	return Own.viaAim(wp) or wp
end

local function sameWaypoint(a, b)
	if a == b then return true end
	if not a or not b then return false end
	return a.stepIndex == b.stepIndex and a.goalIndex == b.goalIndex and a.map == b.map
		and a.x == b.x and a.y == b.y and a.f == b.f
		and a.label == b.label and a.kind == b.kind and a.r == b.r
		and a.z == b.z and a.area == b.area and a.search == b.search and a.placeGoal == b.placeGoal
		and a.travel == b.travel and a.keepHearth == b.keepHearth and a.via == b.via and a.rest == b.rest
		and a.escort == b.escort and a.warning == b.warning
end

local worldOf = setmetatable({}, { __mode = "k" }) -- goal -> { c, wx, wy }

local function goalWorld(goal)
	local w = worldOf[goal]
	if not w then
		local c, wx, wy = Compat().MapToWorld(goal.map, goal.x, goal.y, goal.f)
		if not c then return nil end
		w = { c, wx, wy }
		worldOf[goal] = w
	end
	return w[1], w[2], w[3]
end

-- Field goals: work done out at a place, where a step can hold several
-- (Garren's Haunt: the Graverobbers, the Mongrels, the Doom Weed). With two
-- or more open, the arrow plans the remaining independent work instead of
-- repeatedly taking the nearest (Own.currentGoal); written order still
-- orders the window's list. Mobs at the player's level first
-- (#827): the nearest place whose mobs are at most Spots.ABOVE levels above
-- the player (a spot's `lvl`, else its goal's; a place with neither counts),
-- of any open goal; only with no such place the harder camps enter the tour.
-- Quest difficulty adds a soft delay cost (Own.fieldDelay). A goal with no
-- place to measure (all left after a dwell, another continent) is left out
-- of the tour until it has one; with fewer than two to tour, or an oversized
-- group, the previous nearest-goal rule holds. An unfinished stop holds
-- unless the complete route improves materially, and while Spots.busy holds.
-- The tour is planned once and kept (Own.routedField): each goal has one
-- place in it, and it is planned again only when its work changes or the
-- player goes Own.DETOUR yards off the way to its stop.
Own.FIELD = { kill = true, collect = true, interact = true }
Own.NEAR_SHARE, Own.NEAR_YARDS = 0.75, 40
Own.DETOUR = 80 -- yards walked before a tour asks whether the player still heads for its stop
Own.DELAY_YARDS, Own.DELAY_LEVELS = 40, 10 -- Own.fieldDelay
-- A "kill these as you meet them" step (Own.MEET in its title) that mixes kill goals with objectives at places (a
-- collect or interact not spread over mobs: Felix's three parts among the Frostmane whelps in Coldridge Valley,
-- #3598): the kills are done as the player meets their mobs, so the arrow tours the place objectives, nearest first,
-- and a kill goal leads only once none of them is left on this continent. ->
-- the place objectives of step s's open field goals `fields` and Own.meetKills[step] the kills, while both are
-- there; nil (and no note) otherwise. Own.meetKills says under the arrow what to kill on the way.
Own.meetKills = setmetatable({}, { __mode = "k" })
Own.MEET = "kill these as you meet them" -- the step title's words that mark such a step (the guides' English titles)
function Own.pointFields(s, fields)
	local step = guide.steps[s]
	if type(step.title) ~= "string" or not step.title:find(Own.MEET, 1, true) then return nil end
	local c, px, py = Compat().GetPlayerWorldPosition()
	if not c then return nil end
	local points, kills
	for _, g in ipairs(fields) do
		local goal = step.goals[g]
		if goal.t == "kill" then
			kills = kills or {}
			kills[#kills + 1] = g
		elseif not goal.spread and Own.fieldDistance(goal, c, px, py) then
			points = points or {}
			points[#points + 1] = g
		end
	end
	if not (points and kills) then return nil end
	Own.meetKills[step] = kills
	return points
end
-- Whether every goal of step s in `list` is a kill: the field picks then measure to each spawn area's middle, not its
-- edge, so one wide area of a step's mobs (a valley of whelps) does not read 0 yd from everywhere in it.
function Own.allKills(s, list)
	local step = guide.steps[s]
	for _, g in ipairs(list) do
		if step.goals[g].t ~= "kill" then return false end
	end
	return true
end
Own.nearPick = setmetatable({}, { __mode = "k" }) -- step -> goal index the arrow is on
Own.fieldTours = setmetatable({}, { __mode = "k" }) -- step -> remaining independent work
-- Scratch, by place in Own.nearestField's list: whether the goal has a place
-- to measure, and one at the player's level.
Own.fieldAny, Own.fieldLow = {}, {}

-- A grind: `level N grind <npc>`, placed by the compiler at the mob's spawn
-- areas (spots); a field goal like a kill. Without spawn data it has no place,
-- and the step's goto leads.
function Own.isGrind(goal)
	return goal.t == "level" and goal.grind ~= nil and goal.spots ~= nil and goal.map ~= nil
end

function Own.isField(goal)
	-- Candidates (a gathering area among them: the arrow rests inside it) are one place each.
	return (Own.FIELD[goal.t] == true or Own.isGrind(goal)) and not goal.candidates and (goal.spots ~= nil or (goal.map ~= nil and goal.x ~= nil and goal.y ~= nil))
end

-- A search goal follows its loop points without being a field goal: gathering
-- a skill, using a quest item, or finding an NPC who walks. A dwell at one
-- point moves the arrow to the next.
Own.SEARCH = { skill = true, accept = true, turnin = true, talk = true, use = true }
function Own.isSearch(goal)
	return Own.SEARCH[goal.t] == true and goal.spread == true and goal.spots ~= nil
end

-- The grind after goal g (a goto) in group grp of step s that the arrow takes
-- instead: open, and with only notes, optional, done or not applicable goals
-- between them (another goto or open work keeps the goto). Nil when none.
function Own.grindAfter(s, grp, g)
	local goals = guide.steps[s].goals
	for _, j in ipairs(grp.goals) do
		if j > g then
			local goal = goals[j]
			local open = goalApplies(goal) and not unavailableFor(goal) and not Own.goalSkipped(s, j) and not goalDone(s, j, goal)
			if open and Own.isGrind(goal) then return j end
			if goal.t == "goto" or (open and goal.t ~= "note" and not goal.optional) then return nil end
		end
	end
	return nil
end

-- Yards from the player (c, px, py) to a field goal's nearest spawn area
-- (its edge, or with `centre` its middle; alternatives left out, as the spot picks leave them), else to
-- its point; nil on another continent. Second: the same to its nearest area
-- whose mobs are at most `top` levels (its `lvl`, else the goal's; one with
-- neither counts; nil without one, or with top nil). Places left after a
-- dwell (Spots.isLeft) do not count: a goal with every place left measures
-- nil, so another field goal of the step takes over.
function Own.fieldDistance(goal, c, px, py, top, centre)
	local best, low
	local lvl = goal.lvl
	local now, places = GetTime(), false
	for _, s in ipairs(goal.spots or NONE) do
		if not s.alt then
			places = true
			if not Spots.isLeft(goal, s, now) then
				local d = (centre and Spots.dist or Spots.edge)(goal, s, c, px, py)
				if d then
					if not best or d < best then best = d end
					local l = s.lvl or lvl
					if top and not (l and l > top) and (not low or d < low) then low = d end
				end
			end
		end
	end
	if best or places or not (goal.map and goal.x and goal.y) or Spots.isLeft(goal, goal, now) then return best, low end
	local gc, gx, gy = goalWorld(goal)
	if gc ~= c then return nil end
	local d = ((gx - px) ^ 2 + (gy - py) ^ 2) ^ 0.5
	return d, top and not (lvl and lvl > top) and d or nil
end

-- The goal's place in a tour, and its world yards: one of its eligible camps
-- (the spot), or the goal itself at its point; nil with none on continent c.
-- Alternatives, camps left after a dwell and (with top) higher-level camps
-- never enter a tour. The camp is the one nearest the player, as the arrow
-- takes it when the goal's turn comes (Own.nearestField re-picks it then);
-- the chosen camp only where the arrow is on it (`led`: the goal is the
-- current stop) or the player picked it by hand (Spots.pinned). A camp chosen
-- for a row of the window alone was picked from wherever the player stood
-- when the step was first shown, and says nothing about the walk.
-- Reading this must not change a camp the player pinned or its visit state.
function Own.fieldPoint(goal, c, px, py, top, led)
	local now = GetTime()
	if not goal.spots then
		if Spots.isLeft(goal, goal, now) then return nil end
		local gc, x, y = goalWorld(goal)
		if gc == c and not (top and goal.lvl and goal.lvl > top) then return goal, x, y end
		return nil
	end
	local best, bestD
	local chosen = Spots.chosen[goal]
	if not (led or Spots.pinned[goal] == chosen) then chosen = nil end
	for _, spot in ipairs(goal.spots) do
		if not spot.alt and not Spots.isLeft(goal, spot, now) and not (top and (spot.lvl or goal.lvl or 0) > top) then
			local d = Spots.edge(goal, spot, c, px, py)
			if d and (not bestD or d < bestD) then best, bestD = spot, d end
			if spot == chosen and d then best, bestD = spot, -1 end
		end
	end
	local world = best and Spots.world[best]
	if world then return best, world[2], world[3] end
	return nil
end

-- The next required place is only an exit cost, never a task promoted ahead
-- of the current group: the first goal still blocking after the tour's, in
-- its group, else in the groups after it, else in the next step (a note, an
-- optional or a done goal in between is passed over). Stop at an unlocated
-- requirement or a transport: coordinates beyond those barriers are not a
-- walking destination.
function Own.fieldExit(s, list, c)
	local groups, _, groupOf = stepGroups(s)
	local group, last = groupOf[list[1]], list[#list]
	local goals, goal = guide.steps[s].goals, nil
	for i = group or #groups + 1, #groups do
		for _, g in ipairs(groups[i].goals) do
			if (i > group or g > last) and stillBlocks(s, g, goals[g]) and not Own.goalSkipped(s, g) then
				goal = goals[g]
				break
			end
		end
		if goal then break end
	end
	if not goal then
		local nextStep = guide.steps[s + 1]
		if not nextStep or isSkipped(s + 1) or not Guides.Matches(nextStep.only, player)
			or not Own.whenHolds(nextStep) then return nil end
		for g, other in ipairs(nextStep.goals) do
			if stillBlocks(s + 1, g, other) and not Own.goalSkipped(s + 1, g) then
				goal = other
				break
			end
		end
		if not goal then return nil end
	end
	if goal.t == "fly" or goal.t == "hearth" or goal.t == "enter" then return nil end
	local destination = goal
	if goal.candidates then
		local p = picks[goal]
		-- An unselected candidate is not a known next destination.
		destination = p and p.gen == contextGen and p.list[p.i]
		if not destination then return nil end
	elseif goal.spots then
		local spot = Spots.chosen[goal]
		if not spot then return nil end
		destination = { map = goal.map, x = spot.x, y = spot.y, f = goal.f }
	end
	if not (destination.map and destination.x and destination.y) then return nil end
	local gc, x, y = goalWorld(destination)
	if gc == c then return { x = x, y = y } end
	return nil
end

-- A soft delay bias for quests above the player's comfortable range. Live
-- client difficulty wins; compiled objective/accept levels fill missing log
-- data. Unknown or dynamic levels never become an artificial hard quest.
--
-- The unit is a yard of walking, charged once for every stop made after this
-- goal's (FieldRoute's delay cost): the tour takes the goal one place later
-- whenever that costs fewer extra yards than its delay. A quest up to
-- Spots.ABOVE levels above the player is at their level, as a camp's mobs
-- are, and free. Above that it is DELAY_YARDS times the levels above,
-- squared: 40 yd per place at 2 levels above (the difference the sticky rule
-- already takes as real, Own.NEAR_YARDS), 160 at 3, 360 at 4, 640 at 5.
-- Squared, since each further level is harder than the one before, and so
-- that a quest slightly above still gives way to a short walk while one far
-- above is last whatever the walk. DELAY_LEVELS caps it (4000 yd): beyond,
-- the quest is last anyway, and two such quests are ordered by the walk.
-- Raising DELAY_YARDS holds hard quests back over longer walks, lowering it
-- keeps the tour shorter. An estimate, not tuned on recordings.
function Own.fieldDelay(goal)
	local level = player and player.level
	if not level then return 0 end
	local C = Compat()
	local qlvl = goal.quest and C.GetQuestLevel and C.GetQuestLevel(goal.quest)
	qlvl = qlvl or tonumber(goal.qlvl)
	if not qlvl and goal.quest then
		for _, a in ipairs(layoutOf(guide).accepts[goal.quest] or NONE) do
			if goalApplies(a.goal) then qlvl = tonumber(a.goal.qlvl); if qlvl then break end end
		end
	end
	if not qlvl or qlvl <= 0 then return 0 end
	local above = math.max(0, qlvl - level - Spots.ABOVE)
	return Own.DELAY_YARDS * math.min(above, Own.DELAY_LEVELS) ^ 2
end

-- The tour: plan the complete remaining eligible field group, ending towards
-- the next required visit when known, and keep it (Own.fieldTours) while it
-- is about the same work. The arrival poll asks every 0.5 s and a plan costs
-- up to a few ms, so standing or walking must not plan. Each goal has one
-- place for the tour's life (Own.fieldPoint, taken when it is planned):
-- walking between a goal's camps changes nothing. It is planned again when
--   - the goals in it change: one done or skipped, one with no place left
--     to measure (it is toured again once it has one);
--   - the player's level or a quest's does (the level cap, the delays);
--   - a goal's place in it is left after a dwell (Spots.isLeft);
--   - the player is on another continent, or the arrow left its first stop;
--   - the player takes a detour: Own.DETOUR yards walked with less than half
--     of them made good towards the current stop (at the stop, within its
--     arrival radius and Spots.SWITCH yards of a camp, is never a detour).
-- A new plan changes an open current stop only when that saves both 25% and
-- 40 yard-equivalent points overall (walking distance plus quest-level delay
-- cost; Own.NEAR_SHARE, Own.NEAR_YARDS), so only then is it planned a second
-- time, with the current stop held first, to compare.
-- Own.nearestField filled Own.fieldAny and Own.fieldLow for `list`; curD:
-- the yards to the current stop as it measured them.
function Own.routedField(s, list, c, px, py, top, cur, low, curD)
	local R = ns.FieldRoute
	if not R then return nil end
	local step, eligible = guide.steps[s], low and Own.fieldLow or Own.fieldAny
	local goals, tour = step.goals, Own.fieldTours[step]
	local same = tour ~= nil and tour.c == c and tour.top == top and tour.low == low and tour.pick == cur
	if same then
		local now, k = GetTime(), 0
		for i, g in ipairs(list) do
			if eligible[i] then
				k = k + 1
				local goal, p = goals[g], tour.points[k]
				if tour.ids[k] ~= g or Spots.isLeft(goal, p.place, now) or p.delay ~= Own.fieldDelay(goal) then
					same = false
					break
				end
			end
		end
		same = same and k == #tour.ids
	end
	if same then
		local moved = tour.d and curD and ((px - tour.x) ^ 2 + (py - tour.y) ^ 2) ^ 0.5
		if moved and moved < Own.DETOUR then return cur end
		-- On the way (or at the stop, or the first look since the plan): the
		-- next stretch is measured from here.
		if not moved or curD <= (goals[cur].r or DEFAULT_RADIUS) + Spots.SWITCH or (tour.d - curD) * 2 >= moved then
			tour.x, tour.y, tour.d = px, py, curD
			return cur
		end
	end
	Own.fieldTours[step] = nil
	-- Fewer than two goals to tour: the nearest-goal rule, without building
	-- the point list on every poll.
	local count = 0
	for i in ipairs(list) do
		if eligible[i] then count = count + 1 end
	end
	if count < 2 then return nil end
	local points, ids, fixed = {}, {}, nil
	for i, g in ipairs(list) do
		if eligible[i] then
			local goal = goals[g]
			local place, x, y = Own.fieldPoint(goal, c, px, py, low and top or nil, g == cur)
			if not place then return nil end
			points[#points + 1] = { x = x, y = y, delay = Own.fieldDelay(goal), place = place }
			ids[#ids + 1] = g
			if g == cur then fixed = #points end
		end
	end
	local start, finish = { x = px, y = py }, Own.fieldExit(s, list, c)
	local order, _, cost = R.Plan(points, start, finish)
	if not order then return nil end
	-- Keep the current stop unless changing the whole trip is clearly better.
	-- On completion it is no longer eligible, so the next leg is unrestricted.
	if fixed and ids[order[1]] ~= cur then
		local held, _, heldCost = R.Plan(points, start, finish, fixed)
		if held and not (cost < heldCost * Own.NEAR_SHARE and cost < heldCost - Own.NEAR_YARDS) then order = held end
	end
	local pick = ids[order[1]]
	Own.fieldTours[step] = { c = c, top = top, low = low, ids = ids, points = points, order = order, pick = pick,
		x = px, y = py, d = pick == cur and curD or nil }
	return pick
end

-- What changes while the player works on goal g of step s: its count (an
-- objective's, the bags'), for a level goal the XP. A dwell starts again when
-- it changes (Own.dwelt).
function Own.workSign(s, g, goal)
	if goal.t == "level" then return (UnitLevel and UnitLevel("player") or 0) * 1e7 + (UnitXP and UnitXP("player") or 0) end
	local done, cur = goalDone(s, g, goal)
	if done then return -1 end
	return tonumber(cur) or 0
end

-- The place the arrow leads to for goal (its chosen spot; a goal without
-- spots, its point) and the yards from the player to its edge, or nil: not
-- measurable, or a spot picked by hand not reached yet (it holds).
function Own.dwellPlace(goal, c, px, py)
	if goal.spots then
		local s = Spots.chosen[goal]
		if not s or Spots.pinned[goal] == s then return nil end
		return s, Spots.edge(goal, s, c, px, py)
	end
	if not (goal.map and goal.x and goal.y) then return nil end
	local gc, gx, gy = goalWorld(goal)
	if gc ~= c then return nil end
	return goal, ((gx - px) ^ 2 + (gy - py) ^ 2) ^ 0.5
end

-- The time of the latest work noted (Spots.work) on place's ground: within
-- its arrival radius and Spots.SWITCH yards around its edge (inside: within
-- the arrival radius only), in the last Spots.FORGET seconds; nil when none.
-- place: a spot of goal, or goal itself (a goal without spots, at its point).
function Own.workedNear(goal, place, now, inside)
	local reach = (goal.r or DEFAULT_RADIUS) + (inside and 0 or Spots.SWITCH)
	local latest
	for _, e in ipairs(Spots.work) do
		if now - e.t <= Spots.FORGET and not (latest and e.t <= latest) then
			local d
			if place == goal then
				local gc, gx, gy = goalWorld(goal)
				if gc == e.c then d = ((gx - e.x) ^ 2 + (gy - e.y) ^ 2) ^ 0.5 end
			else
				d = Spots.edge(goal, place, e.c, e.x, e.y)
			end
			if d and d <= reach then latest = e.t end
		end
	end
	return latest
end

-- Whether the player is channelling a spell (Fishing, a channelled cast).
function Own.channelling()
	return UnitChannelInfo ~= nil and UnitChannelInfo("player") ~= nil
end

-- The dwell (Spots, "Dwell"): true once the player has stood within the
-- arrival radius of field goal g's place for Spots.DWELL seconds, moving no
-- more than Spots.STILL yards, out of combat, with its work unchanged
-- (Own.workSign); the place is then left.
-- A place worked lately is never left (Own.workedNear): a fight anywhere,
-- or progress on the goal, is noted where the player stands (Spots.noteWork),
-- and a place with such a note within its radius and Spots.SWITCH yards around
-- it (a pull from the edge) in the last Spots.FORGET seconds holds, whichever
-- goal the note was made for: the drink or the walk to the next pull at a camp
-- being cleared never moves the arrow (the arrow's replay of recorded sessions: 13.75 moves per
-- 10 h off camps still worked with no such guard). Coming in, a fight or
-- progress starts the count again. So does a channelled spell (Own.channelling):
-- fishing is one, and a catch that raises no skill is no progress on a
-- `skill` goal, so a player fishing at a round's stand would otherwise see the
-- arrow walk off after Spots.DWELL seconds.
function Own.dwelt(s, g, goal, c, px, py)
	local place, d = Own.dwellPlace(goal, c, px, py)
	local st = Spots.stay[goal]
	local reach = goal.r or DEFAULT_RADIUS
	if not (place and d and d <= reach + Spots.SWITCH) then
		if st then Spots.stay[goal] = nil end
		return false
	end
	local now, sign = GetTime(), Own.workSign(s, g, goal)
	if not st then
		Spots.stay[goal] = { place = place, since = now, sign = sign, x = px, y = py }
		return false
	end
	if st.place ~= place then
		st.place, st.since, st.sign, st.x, st.y = place, now, sign, px, py
		return false
	end
	if (UnitAffectingCombat and UnitAffectingCombat("player")) or Own.channelling() or st.sign ~= sign then
		Spots.noteWork(c, px, py, now)
		st.since, st.sign = now, sign
		return false
	end
	-- Near it, not in it yet: the count starts on arrival. Walking on (more
	-- than Spots.STILL yards from where the count started): it starts again,
	-- so running across a wide camp to its middle never counts (the arrow's replay of recorded sessions).
	if d > reach or (px - st.x) ^ 2 + (py - st.y) ^ 2 > Spots.STILL * Spots.STILL then
		st.since, st.x, st.y = now, px, py
		return false
	end
	if Own.workedNear(goal, place, now) then return false end
	if now - st.since < Spots.DWELL then return false end
	Spots.left[place], Spots.seen[place] = now, now
	Spots.stay[goal] = nil
	return true
end

-- Of step s's open field goals `list` (indexes, written order), the one the
-- arrow is on: a stable first stop of the level-aware remaining route, held
-- during combat and settling; the previous nearest selector when no route
-- can be planned (Own.FIELD). Where nothing is measurable (no position, another
-- continent), the first. Sets Own.nearMoved when the pick changes (the
-- arrival poll re-evaluates then).
function Own.nearestField(s, list)
	local step = guide.steps[s]
	local cur = Own.nearPick[step]
	local open = false
	for _, g in ipairs(list) do
		if g == cur then open = true end
	end
	if not open then cur = nil end
	local c, px, py = Compat().GetPlayerWorldPosition()
	local fighting = UnitAffectingCombat and UnitAffectingCombat("player")
	local pick = cur
	-- Held while the player fights and Spots.SETTLE seconds after (Spots.busy).
	if c and not (cur and (fighting or Spots.busy())) then
		local top = player and player.level and player.level + Spots.ABOVE
		local best, bestD, curD, low, lowD, curLow
		local centre = Own.allKills(s, list)
		for i, g in ipairs(list) do
			local d, dl = Own.fieldDistance(step.goals[g], c, px, py, top, centre)
			Own.fieldAny[i], Own.fieldLow[i] = d ~= nil, dl ~= nil
			if g == cur then curD, curLow = d, dl end
			if d and (not bestD or d < bestD) then best, bestD = g, d end
			if dl and (not lowD or dl < lowD) then low, lowD = g, dl end
		end
		-- A place at the player's level: measured to those places only.
		if low then best, bestD, curD = low, lowD, curLow end
		local routed = Own.routedField(s, list, c, px, py, top, cur, low ~= nil, curD)
		if routed then
			pick = routed
		elseif best and (not cur or not curD or (bestD < curD * Own.NEAR_SHARE and bestD < curD - Own.NEAR_YARDS)) then
			pick = best
		end
	end
	pick = pick or list[1]
	if pick ~= Own.nearPick[step] then
		Own.nearPick[step] = pick
		Own.nearMoved = true
		-- Its spawn area from where the player stands now, not from where it
		-- was first picked.
		local goal = step.goals[pick]
		if c and goal.spots and Spots.chosen[goal] then Spots.repick(goal, c, px, py) end
	end
	return pick
end

-- Party sync's "wait for the group" (Quests/Party.lua, party.waitForGroup).
-- The live step stays while a member who holds the group still needs one of
-- its objectives that is done for the player (Party.Waiting): computeCurrent
-- asks this of the live step only, so the route never goes back for one. An
-- along step never waits.
function Own.partyHold(s)
	local P = ns.Party
	local step = guide.steps[s]
	if not (P and P.Waiting) or step.along then return false end
	for g, goal in ipairs(step.goals) do
		if goal.quest and goal.oi and blocks(goal) and goalApplies(goal) and goalDone(s, g, goal) and P.Waiting(goal) then return true end
	end
	return false
end

-- The arrow while the group waits: once every goal of step s is done for the
-- player but turn-ins the group holds (Party.HoldsQuest), the nearest of the
-- objectives a member still needs (Own.nearestField), its label naming them
-- ("For Ana: Kill Kobold Vermin"). Nil otherwise.
function Own.partyAim(s)
	local P = ns.Party
	if not (P and P.Waiting) then return nil end
	local goals = guide.steps[s].goals
	local list, names
	for g, goal in ipairs(goals) do
		if Own.holds(s, goal) and goalApplies(goal) and not unavailableFor(goal) and not Own.goalSkipped(s, g) then
			local done = goalDone(s, g, goal)
			if not done and not (goal.t == "turnin" and P.HoldsQuest(goal.quest)) then return nil end
			local w = done and goal.quest and goal.oi and P.Waiting(goal)
			if w then
				list, names = list or {}, names or {}
				list[#list + 1] = g
				local who = {}
				for i, m in ipairs(w) do who[i] = m.name end
				names[g] = table.concat(who, ", ")
			end
		end
	end
	if not list then return nil end
	local pick = Own.nearestField(s, list)
	local wp = waypointOf(pick, goals[pick], nil, s, true)
	if wp then wp.label = L["For %s: %s"]:format(names[pick], wp.label) end
	return wp
end

---------------------------------------------------------------------------
-- Tabs. Each open guide is a tab with its own step state. The locals at the
-- top (guide, current, computed, pin, ...) hold one tab's state at a time,
-- the "loaded" tab; at rest that is always the active tab. Work on another
-- tab loads it with use(tab) and switches back with useActive(); a reader
-- that may run while another tab is loaded (a view, a listener) switches back
-- to the tab it found loaded.
---------------------------------------------------------------------------

local MAX_TABS = 6
Engine.MAX_TABS = MAX_TABS

local tabs = {} -- { { guide, current, computed, pin, ... }, ... }
local activeIndex = 0 -- 0 when no tab is open
local loaded -- tab whose state is in the locals
local tabsDirty = false -- TABS_CHANGED pending

-- Whether the tab loaded is one behind the tab shown (pickFor ranks its places by distance alone).
function Own.inBackground() return loaded ~= nil and loaded ~= tabs[activeIndex] end

-- The loaded tab's view of another step than the live one, saved as
-- CharState().pins[guideId] = { step, done } so a reload shows the step the
-- player was looking at.
function Own.savePin()
	if not guide then return end
	local s = ns.CharState()
	local pins = s.pins
	local stored = type(pins) == "table" and pins[guide.id] or nil
	if pin then
		local done = pinDone and true or false
		if not (type(stored) == "table" and stored.step == pin and stored.done == done) then
			if type(pins) ~= "table" then
				pins = {}
				s.pins = pins
			end
			pins[guide.id] = { step = pin, done = done }
		end
	elseif stored ~= nil then
		pins[guide.id] = nil
	end
end

-- Write the loaded state back into its tab.
local function sync()
	local t = loaded
	if not t then return end
	t.guide, t.current, t.computed, t.pin, t.pinDone, t.aim = guide, current, computed, pin, pinDone, aim
	t.passedUpTo, t.autoChain, t.sawIncomplete, t.lastSig, t.placing = passedUpTo, autoChain, sawIncomplete, lastSig, placing
	-- Saved only when the view moved (sync runs on every tab switch).
	if t.savedPin ~= pin or t.savedPinDone ~= pinDone or t.savedGuide ~= guide then
		Own.savePin()
		t.savedPin, t.savedPinDone, t.savedGuide = pin, pinDone, guide
	end
end

local function use(tab)
	if loaded == tab then return end
	sync()
	loaded = tab
	if tab then
		guide, current, computed, pin, pinDone, aim = tab.guide, tab.current, tab.computed, tab.pin, tab.pinDone, tab.aim
		passedUpTo, autoChain, sawIncomplete, lastSig = tab.passedUpTo or 0, tab.autoChain, tab.sawIncomplete, tab.lastSig
		placing = tab.placing
	else
		guide, current, computed, pin, pinDone, aim = nil, nil, nil, nil, nil, nil
		passedUpTo, autoChain, sawIncomplete, lastSig, placing = 0, nil, nil, nil, nil
	end
end

local function useActive() use(tabs[activeIndex]) end

-- AREA_CHANGED (an area goal's pick, or what its area gives, changed). Its listeners read the active tab and walk
-- every tab (the map layers' Engine.TabNodeWants), so while another tab is loaded (evaluate's pass over a
-- background tab, Engine.OtherTabPlaces reading one) it waits for the next frame: fired there, a listener drew that
-- tab as the active one and left the active tab loaded under the caller, which went on with its own step numbers
-- (a background gathering guide's step number on Free mode's four steps, in stepGroups).
function Own.areaChanged(what)
	if not ns.Fire then return end
	if loaded == nil or loaded == tabs[activeIndex] then
		ns.Fire("AREA_CHANGED", what)
		return
	end
	local queued = Own.areaQueued
	Own.areaQueued = (queued == true or what ~= "state") and true or "state"
	if queued then return end
	ns.After(0, function()
		local q = Own.areaQueued
		Own.areaQueued = nil
		ns.Fire("AREA_CHANGED", q == "state" and "state" or nil)
	end)
end

local function tabIndexOf(id)
	sync()
	for i = 1, #tabs do
		if tabs[i].guide.id == id then return i end
	end
	return nil
end

-- Guides ever opened in a tab, for the picker's "started" state.
function Own.markStarted(id)
	local flags = ns.CharState().flags
	if type(flags.started) ~= "table" then flags.started = {} end
	flags.started[id] = true
end

-- A guide's shape: its steps' verbs and ids, hashed. Check-offs, skips and the
-- saved view are stored by step/goal position, so when a pack update changes
-- the shape they are carried over to the steps it kept (Own.remap); steps it
-- changed or dropped lose theirs.
Own.partsCache = setmetatable({}, { __mode = "k" })

-- Each step's verbs and ids ("turnin:783,accept:7"), per guide.
function Own.stepParts(g)
	local parts = Own.partsCache[g]
	if parts then return parts end
	parts = {}
	for s, step in ipairs(g.steps) do
		local ids = {}
		for i, goal in ipairs(step.goals) do
			ids[i] = goal.t .. ":" .. tostring(goal.quest or goal.npc or goal.item or goal.spell or goal.object
				or goal.faction or goal.achievement or goal.level or goal.location or goal.map or "")
		end
		parts[s] = table.concat(ids, ",")
	end
	Own.partsCache[g] = parts
	return parts
end

function Own.hash(str)
	local h = 5381
	for i = 1, #str do h = (h * 33 + str:byte(i)) % 4294967296 end
	return h
end

Own.shapeCache = setmetatable({}, { __mode = "k" })
local function shapeOf(g)
	local h = Own.shapeCache[g]
	if h then return h end
	h = #g.steps .. "-" .. Own.hash(table.concat(Own.stepParts(g), "|"))
	Own.shapeCache[g] = h
	return h
end

-- Per step, the hash of its verbs and ids (CharState().stepKeys[guideId]).
-- Cached per guide table: read-only (checkShape stores a copy).
Own.keysCache = setmetatable({}, { __mode = "k" })
function Own.stepKeys(g)
	local keys = Own.keysCache[g]
	if keys then return keys end
	keys = {}
	for s, part in ipairs(Own.stepParts(g)) do keys[s] = Own.hash(part) end
	Own.keysCache[g] = keys
	return keys
end

-- Old step index -> new index for the steps a pack update kept, in order:
-- the longest common subsequence of the two key lists.
function Own.matchSteps(old, new)
	local n, m = #old, #new
	local len = {}
	for i = n + 1, 1, -1 do
		local row, below = {}, len[i + 1]
		for j = m + 1, 1, -1 do
			if i > n or j > m then
				row[j] = 0
			elseif old[i] == new[j] then
				row[j] = below[j + 1] + 1
			else
				row[j] = math.max(below[j], row[j + 1])
			end
		end
		len[i] = row
	end
	local map, i, j = {}, 1, 1
	while i <= n and j <= m do
		if old[i] == new[j] then
			map[i] = j
			i, j = i + 1, j + 1
		elseif len[i + 1][j] >= len[i][j + 1] then
			i = i + 1
		else
			j = j + 1
		end
	end
	return map
end

-- Old step index -> new index for a guide that orders its steps anew on each
-- build (`reorders`: Free mode's plan, one step per quest): each step whose
-- key is the only one of its kind in both lists, wherever it moved, so a
-- skip or a tick goes with its quest.
function Own.matchKeys(old, new)
	local seen, at = {}, {}
	for j, k in ipairs(new) do
		seen[k] = (seen[k] or 0) + 1
		at[k] = j
	end
	local once = {}
	for _, k in ipairs(old) do once[k] = (once[k] or 0) + 1 end
	local map = {}
	for i, k in ipairs(old) do
		if once[k] == 1 and seen[k] == 1 then map[i] = at[k] end
	end
	return map
end

-- Polestar.API.ReplaceSteps' match (Engine.ReplaceSteps) of guide `from`'s
-- steps with the new list `g`'s, by their keys (verbs and ids), never by
-- number. The steps before the live step `live` (done, skipped, or not for
-- the character) whose goals the new list has nowhere stay where they were,
-- in front of it: the player's done steps are kept. The rest are matched in
-- order from the end of both lists, so of two alike steps the later pairs
-- with the later: a list written out whole again has a step like the one
-- the player is on further up too (two walks across one zone). Own.remap
-- finds the steps that moved out of that order by their goals.
-- -> keep (from's steps that stay in front), map (from's step -> its number
--    in keep followed by the new list)
function Own.stepsKept(from, live, g)
	local old, new = Own.stepKeys(from), Own.stepKeys(g)
	local n, m = #old, #new
	local has, keep, map = {}, {}, {}
	for j = 1, m do has[new[j]] = true end
	for k = 1, live - 1 do
		if not has[old[k]] then
			keep[#keep + 1] = from.steps[k]
			map[k] = #keep
		end
	end
	local ra, rb = {}, {}
	for k = n, 1, -1 do ra[#ra + 1] = old[k] end
	for j = m, 1, -1 do rb[#rb + 1] = new[j] end
	for a, b in pairs(Own.matchSteps(ra, rb)) do map[n + 1 - a] = #keep + m + 1 - b end
	return keep, map
end

-- Move guide `id`'s check-offs ("s:g"), skips (s, "s:g"), stored `when`
-- outcomes (s), saved view and held lost quests (CharState().lostQuests) to
-- the new step numbers. A pack update, the Engine's own plan of a guide's
-- steps (Own.withFeeders) and Engine.ReplaceSteps come here. `map` is the
-- steps kept (old index -> new); with `old` (the save's step keys) and the
-- new guide `g`, a step the update changed is found by its goals
-- (Own.legacyMaps; `oldParts`: the old steps' goals, Own.stepParts, when the
-- old guide is at hand), so its check-offs, skips and view go to the step
-- that has the same goal now instead of being dropped; one with nothing in
-- common is dropped.
function Own.remap(id, map, old, g, oldParts)
	local s = ns.CharState()
	local stepTo, goalTo, changedGoals = Own.legacyMaps(id, map, old, g, oldParts)
	local function moved(k)
		if type(k) == "number" then return stepTo(k) end
		local a, b = tostring(k):match("^(%d+):(%d+)$")
		if not a then return nil end
		local j, gi = goalTo(tonumber(a), tonumber(b))
		return j and (j .. ":" .. gi) or nil
	end
	for _, field in ipairs({ "manual", "skipped", "when", "whenPassed" }) do
		local old = s[field][id]
		if type(old) == "table" then
			local out = {}
			-- A changed step skipped whole whose goals went to another step too (a
			-- step split in two): that step goes skipped when all of its goals came
			-- from skipped steps (Skyborne's Raan Wildwind step, whose Zerril
			-- Softbreeze half came back after an update and pulled the player back).
			local fromSkip = {}
			for k, v in pairs(old) do
				local nk = moved(k)
				if nk then out[nk] = v end
				if field == "skipped" and type(k) == "number" and changedGoals then
					for b = 1, changedGoals(k) do
						local j, gi = goalTo(k, b)
						if j and j ~= nk then
							local f = fromSkip[j] or {}
							fromSkip[j] = f
							f[gi] = v
						end
					end
				end
			end
			for j, f in pairs(fromSkip) do
				local all, v = g and g.steps[j] ~= nil, nil
				for gi in ipairs(all and g.steps[j].goals or NONE) do
					if f[gi] == nil then all = false break end
					v = f[gi]
				end
				if all and v ~= nil and out[j] == nil then out[j] = v end
			end
			s[field][id] = next(out) and out or nil
		end
	end
	-- What each skip stored on the way (Own.skipStore): its step and the
	-- steps it names, those kept only.
	local stored = type(s.skipStored) == "table" and s.skipStored[id]
	if type(stored) == "table" then
		local out = {}
		for k, rec in pairs(stored) do
			local nk = type(k) == "number" and map[k]
			if nk and type(rec) == "table" then
				local steps = {}
				for t, v in pairs(type(rec.steps) == "table" and rec.steps or NONE) do
					if type(t) == "number" and map[t] then steps[map[t]] = v end
				end
				out[nk] = { steps = steps, feed = rec.feed }
			end
		end
		s.skipStored[id] = next(out) and out or nil
	end
	-- The saved view: its step's new number, else the step sharing its goals,
	-- else the next step kept after it (never dropped while anything is kept).
	local p = type(s.pins) == "table" and s.pins[id]
	if p then
		local to = type(p) == "table" and tonumber(p.step) and (stepTo(p.step) or Own.nextKept(map, p.step)) or nil
		s.pins[id] = to and { step = to, done = p.done } or nil
	end
	-- A quest held for the player's answer (Own.holdLost) holds the accepts
	-- before the step the route was on: that step's new number, or, when it
	-- went, the next kept step's (after the last kept one, past it). Nothing
	-- kept at all: left as it was.
	local lost = type(s.lostQuests) == "table" and s.lostQuests[id]
	if type(lost) == "table" and next(map) ~= nil then
		for q, upTo in pairs(lost) do
			local to, last = map[upTo], 0
			if not to then
				for k, j in pairs(map) do
					if k > upTo and (not to or j < to) then to = j end
					if k < upTo and j > last then last = j end
				end
			end
			lost[q] = to or (last + 1)
		end
	end
end

-- The first step kept after old step k: its new number, else one past the last
-- kept before k; nil with nothing kept.
function Own.nextKept(map, k)
	if next(map) == nil then return nil end
	local to, last = map[k], 0
	if to then return to end
	for i, j in pairs(map) do
		if i > k and (not to or j < to) then to = j end
		if i < k and j > last then last = j end
	end
	return to or (last + 1)
end

-- An old step's goals as the Engine names them (Own.stepParts), from the save's
-- step key: a step of the new guide (kept) or one an earlier release had
-- (Own.legacy, forge guide legacy-steps). -> { "turnin:783", ... } | nil
function Own.legacyGoals(id, key)
	local L = Own.legacy()
	local p = L and L[id] and L[id][key]
	if type(p) ~= "string" then
		local planned = Own.plannedOld[id]
		p = planned and planned[key]
	end
	if type(p) ~= "string" then return nil end
	local out = {}
	for x in (p .. ","):gmatch("([^,]*),") do out[#out + 1] = x end
	return out
end

-- The earlier releases' steps (Core/LegacySteps.lua), built on first use: only
-- an update that changed a saved guide asks (checkShape). Own.legacyDrop lets
-- them go once the saved tabs are mapped (the first QUEST_LOG_UPDATE); a guide
-- opened later maps by its kept steps alone.
function Own.legacy()
	if Own.legacyTable == nil then
		local load = ns.LegacyStepsLoad
		Own.legacyTable = load and load() or false
	end
	return Own.legacyTable or nil
end

function Own.legacyDrop()
	ns.LegacyStepsLoad, Own.legacyTable = nil, false
end

-- The save's steps of guide g as the plan had them for the character
-- (Own.feederPlan: the quests it left out taken out of their steps), whose
-- keys neither the guide nor Core/LegacySteps.lua has: both hold the steps
-- as released, and the save stores them as planned. Such a step is a
-- released one (the guide's own now, or an earlier release's) with every
-- goal of some of its quests taken out, and the plan leaves a quest out of
-- the whole guide, so none of those quests has a goal in a step the save
-- shares with the guide or the list. Each released step's versions without
-- some of its other quests are hashed against the save's unknown keys (#3440:
-- 0.4.1.1 -> 0.4.2, Wetlands' Menethil Harbor stop with five goals left out
-- read as unknown, and the accept 0.4.2 added there held the player 8 to 88
-- steps back). `map`: the steps kept (old index -> new); `old`: the save's
-- step keys. -> { [key] = parts as planned }, { [key] = true for one from a
-- step the guide has now }. While the save is mapped, Own.plannedOld[id]
-- holds the first for Own.legacyGoals.
Own.plannedOld = {}
Own.PLANNED_MAX_QUESTS = 12
function Own.plannedSteps(g, map, old)
	local found, now = {}, {}
	local base = g.base or g
	local L = Own.legacy()
	local listed = L and L[g.id] or NONE
	local partsOf = {}
	for _, src in ipairs({ g, base }) do
		local parts = Own.stepParts(src)
		for j, key in ipairs(Own.stepKeys(src)) do partsOf[key] = parts[j] end
	end
	-- The ids of the save's steps known as they are: the plan kept their quests.
	local kept, want, left = {}, {}, 0
	for k, key in ipairs(old) do
		local p = partsOf[key] or (type(listed[key]) == "string" and listed[key]) or nil
		if p then
			for x in (p .. ","):gmatch("[^,:]*:([^,]*),") do kept[x] = true end
		elseif not map[k] and not want[key] then
			want[key], left = true, left + 1
		end
	end
	if left == 0 then return found, now end
	-- The released steps, the guide's own first; the quests they name.
	local sources, quests = {}, {}
	for _, p in ipairs(Own.stepParts(base)) do sources[#sources + 1] = { p = p, now = true } end
	for key, p in pairs(listed) do
		if type(key) == "number" and type(p) == "string" then sources[#sources + 1] = { p = p } end
	end
	for _, src in ipairs(sources) do
		for v, q in (src.p .. ","):gmatch("(%a+):(%d+),") do
			if v == "accept" or v == "turnin" or v == "complete" then quests[q] = true end
		end
	end
	for _, src in ipairs(sources) do
		local entries, ids, qs, seen = {}, {}, {}, {}
		for x in (src.p .. ","):gmatch("([^,]*),") do
			local n = #entries + 1
			entries[n], ids[n] = x, x:match(":(.*)$") or ""
			local q = ids[n]
			if quests[q] and not kept[q] and not seen[q] then
				seen[q] = true
				qs[#qs + 1] = q
			end
		end
		if #qs > 0 and #qs <= Own.PLANNED_MAX_QUESTS then
			for mask = 1, 2 ^ #qs - 1 do
				local drop, m = {}, mask
				for i = 1, #qs do
					if m % 2 == 1 then drop[qs[i]] = true end
					m = math.floor(m / 2)
				end
				local out = {}
				for n, x in ipairs(entries) do
					if not drop[ids[n]] then out[#out + 1] = x end
				end
				if #out > 0 then
					local p = table.concat(out, ",")
					local key = Own.hash(p)
					if want[key] and not found[key] then
						found[key], now[key], left = p, src.now, left - 1
						if left == 0 then return found, now end
					end
				end
			end
		end
	end
	return found, now
end

-- Old step -> new step, and old goal (step, index) -> new (step, index), for
-- Own.remap. Kept steps keep their goals' places. A changed step goes to the
-- new step that shares the most of its quest goals (a goal of a quest: verb
-- and quest id), the nearest to where it stood among equals; a goal of it to
-- that step when that step has the goal, else (a quest's goal only) to the
-- nearest step that has it. The old goals: `oldParts` (the old guide's
-- Own.stepParts) when given, else an earlier release's (Own.legacyGoals).
-- Without them (no `old`, or a step no release had): dropped as before.
function Own.legacyMaps(id, map, old, g, oldParts)
	local function plain(k) return map[k] end
	if type(old) ~= "table" or not g then
		return plain, function(a, b)
			local j = map[a]
			return j, j and b or nil
		end
	end
	local parts = Own.stepParts(g)
	local newGoals = {}
	local function goalsOf(j)
		local list = newGoals[j]
		if not list then
			list = {}
			for x in ((parts[j] or "") .. ","):gmatch("([^,]*),") do list[#list + 1] = x end
			newGoals[j] = list
		end
		return list
	end
	-- A goal named by its quest for sure: an accept, a hand-in or a `complete`
	-- (a kill or collect without a quest is named by its creature or item).
	local QUEST_VERBS = { accept = true, turnin = true, complete = true }
	local function questGoal(x)
		local v, q = x:match("^(%a+):(%d+)$")
		return q ~= nil and QUEST_VERBS[v] == true
	end
	-- A planned guide (Own.rebuilt): a step of the guide as registered that the
	-- plan copied with fewer goals is that copy, its goals the registered step's.
	local baseAt, baseParts = {}, nil
	if g.base and g.fromBase then
		baseParts = Own.stepParts(g.base)
		for b, key in ipairs(Own.stepKeys(g.base)) do
			if not baseAt[key] then baseAt[key] = b end
		end
	end
	-- A step the update moved whole (the same goals elsewhere, past the kept
	-- order): that step, among those not kept.
	local keptNew, hereAt = {}, {}
	for _, j in pairs(map) do keptNew[j] = true end
	for j, key in ipairs(Own.stepKeys(g)) do
		if not keptNew[j] and not hereAt[key] then hereAt[key] = j end
	end
	local function oldGoals(k)
		local h = hereAt[old[k]]
		if h then return goalsOf(h) end
		local b = baseAt[old[k]]
		if b then
			local list = {}
			for x in ((baseParts[b] or "") .. ","):gmatch("([^,]*),") do list[#list + 1] = x end
			return list
		end
		if oldParts then
			local list = {}
			for x in ((oldParts[k] or "") .. ","):gmatch("([^,]*),") do list[#list + 1] = x end
			return list
		end
		return Own.legacyGoals(id, old[k])
	end
	local best = {}
	local function stepTo(k)
		if map[k] then return map[k] end
		if best[k] ~= nil then return best[k] or nil end
		if hereAt[old[k]] then
			best[k] = hereAt[old[k]]
			return best[k]
		end
		local b = baseAt[old[k]]
		if b and g.fromBase[b] then
			best[k] = g.fromBase[b]
			return best[k]
		end
		local goals = oldGoals(k)
		local want = {}
		for _, x in ipairs(goals or NONE) do
			if questGoal(x) then want[x] = true end
		end
		local near = Own.nextKept(map, k) or k
		local top, topN = nil, 0
		if next(want) then
			for j = 1, #g.steps do
				local n = 0
				for _, x in ipairs(goalsOf(j)) do
					if want[x] then n = n + 1 end
				end
				if n > topN or (n == topN and n > 0 and math.abs(j - near) < math.abs(top - near)) then top, topN = j, n end
			end
		end
		best[k] = top or false
		return top
	end
	local function goalTo(a, b)
		local j = map[a]
		if j then return j, b end
		local goals = oldGoals(a)
		local x = goals and goals[b]
		if not x or x == "" then return nil end
		local to = stepTo(a)
		if to then
			for gi, y in ipairs(goalsOf(to)) do
				if y == x then return to, gi end
			end
		end
		-- Else the nearest step with that goal: within the steps that took the
		-- old one's place (between the kept steps around it) for any goal, or
		-- anywhere for a goal named by something of its own (a quest, an item,
		-- a flight's landing; not a bare `train` or a zone's `goto`).
		local lo, hi = 1, #g.steps
		for k, j in pairs(map) do
			if k < a and j + 1 > lo then lo = j + 1 end
			if k > a and j - 1 < hi then hi = j - 1 end
		end
		local v, id = x:match("^(%a+):(.*)$")
		local own = id ~= nil and id ~= "" and v ~= "goto"
		local near = Own.nextKept(map, a) or a
		local topJ, topG, topIn
		for jj = 1, #g.steps do
			local inGap = jj >= lo and jj <= hi
			if inGap or own then
				for gi, y in ipairs(goalsOf(jj)) do
					if y == x then
						local better = not topJ or (inGap and not topIn)
							or (inGap == topIn and math.abs(jj - near) < math.abs(topJ - near))
						if better then topJ, topG, topIn = jj, gi, inGap end
					end
				end
			end
		end
		return topJ, topG
	end
	-- The number of goals of an old step the update changed (0 for one kept or unknown).
	local function changedGoals(k)
		if map[k] then return 0 end
		local list = oldGoals(k)
		return list and #list or 0
	end
	return stepTo, goalTo, changedGoals
end

-- What Own.remap rewrites for guide id, copied (Own.snapRestore puts it back).
Own.SNAP_FIELDS = { "manual", "skipped", "when", "whenPassed", "skipStored", "pins", "lostQuests" }
function Own.deepCopy(v)
	if type(v) ~= "table" then return v end
	local out = {}
	for k, x in pairs(v) do out[k] = Own.deepCopy(x) end
	return out
end
function Own.snapState(id)
	local s, snap = ns.CharState(), {}
	for _, f in ipairs(Own.SNAP_FIELDS) do
		snap[f] = type(s[f]) == "table" and Own.deepCopy(s[f][id]) or nil
	end
	return snap
end
function Own.snapRestore(id, snap)
	local s = ns.CharState()
	for _, f in ipairs(Own.SNAP_FIELDS) do
		if type(s[f]) == "table" then s[f][id] = snap[f] end
	end
end

-- Whether the pack update since the save changed guide g itself: the pack's
-- version differs from the one the save's shape came with, and so does the
-- guide's own shape (the guide as registered, never as planned for the
-- character: CharState().ownShapes). A guide a pack update left as it was
-- keeps everything as is, though its planned shape (feeders in, steps left
-- out) differs from the save's. A save from before own shapes were stored
-- has none: a version change counts as an update for each of its guides once,
-- as before, and the passes it holds stay (Own.passAdded).
function Own.updated(g)
	local s = ns.CharState()
	local saved = type(s.shapeVersions) == "table" and s.shapeVersions[g.id] or nil
	if saved == Own.packVersion(g) then return false end
	local own = type(s.ownShapes) == "table" and s.ownShapes[g.id]
	return own ~= shapeOf(g.base or g)
end

local function checkShape(g)
	local s = ns.CharState()
	if type(s.shapes) ~= "table" then s.shapes = {} end
	if type(s.stepKeys) ~= "table" then s.stepKeys = {} end
	if type(s.shapeVersions) ~= "table" then s.shapeVersions = {} end
	if type(s.ownShapes) ~= "table" then s.ownShapes = {} end
	local h = shapeOf(g)
	local stored = s.shapes[g.id]
	if stored ~= nil and stored ~= h then
		local old = s.stepKeys[g.id]
		-- Saved before step keys existed: nothing to match them by, all dropped.
		local map = type(old) == "table" and (g.reorders and Own.matchKeys or Own.matchSteps)(old, Own.stepKeys(g)) or {}
		-- An update that changed the guide (Own.updated): its new steps behind
		-- the player pass for them (Own.passAdded). Once: the save is stamped
		-- with this version below. Any error in that mapping puts the save
		-- back and restores it by kept steps alone.
		local upgrade = type(old) == "table" and Own.updated(g)
		local snap = upgrade and Own.snapState(g.id)
		if not upgrade or not Own.safely("mapping", g.id, function()
			-- The save's steps as planned for the character, read as released
			-- steps with quests left out (Own.plannedSteps).
			Own.plannedOld[g.id] = Own.plannedSteps(g, map, old)
			-- A guide the update reworked keeps few of the save's steps, so
			-- nearly all of it would read as added and pass: its tab is placed
			-- from the quest log instead (Own.followReworked, Own.noteMovedBehind),
			-- by the save's own order of the steps it still has (Own.oldOrder).
			if Own.reworkedTabs[g.id] then
				Own.reworkedOrder[g.id] = Own.oldOrder(g, map, old)
			else
				Own.noteAdded(g, map, old)
			end
			Own.remap(g.id, map, old, g)
		end) then
			if snap then Own.snapRestore(g.id, snap) end
			Own.remap(g.id, map, nil, g)
		end
		Own.plannedOld[g.id] = nil
		-- Its end reached is the old guide's (0.3.5 reused ids for new
		-- content): the new one says so again when the player gets there.
		if type(s.guideEnds) == "table" then s.guideEnds[g.id] = nil end
		-- Its finish in the guide list is the old guide's too (checkShape, 0.3.5 reused ids).
		if type(s.guideDone) == "table" then s.guideDone[g.id] = nil end
		if type(s.guideMarked) == "table" then s.guideMarked[g.id] = nil end
	end
	-- A guide that orders its steps anew on each build (`reorders`) says which
	-- of them are skipped itself (`skipped`, { [step] = true }): Free mode keeps
	-- the player's skips by quest, so they hold across its plans and a /reload,
	-- whatever number each quest's step has now.
	if g.reorders and stored ~= h then
		local sk = {}
		for i, v in pairs(type(g.skipped) == "table" and g.skipped or NONE) do sk[i] = v end
		s.skipped[g.id] = next(sk) and sk or nil
	end
	s.shapes[g.id] = h
	s.shapeVersions[g.id] = Own.packVersion(g)
	s.ownShapes[g.id] = shapeOf(g.base or g)
	if stored ~= h or type(s.stepKeys[g.id]) ~= "table" then
		local copy = {}
		for i, k in ipairs(Own.stepKeys(g)) do copy[i] = k end
		s.stepKeys[g.id] = copy
	end
end

-- The version of guide g's pack, as a save stores it beside the guide's shape
-- (CharState().shapeVersions): "?" when the pack names none.
function Own.packVersion(g)
	local r = g.pack and Guides.Pack(g.pack)
	return tostring(r and r.version or "?")
end

-- An update never moves a player back (#1353 upgrade, 0.3.5 -> 0.3.6: 26 of
-- 199 recorded mid-guide saves were sent back to a quest the update put
-- behind them, Loch Modan's step 15 to Auberdine across the sea). What an
-- update added to guide g is noted per step key (CharState().added[id], with
-- the guide-as-registered step's key for a step of a planned guide): `true`
-- for a step none of whose quest goals the save's guide had there (or, with
-- no quest goal, none of its goals), else the goals it did not have
-- ("accept:385", Own.goalId) or had only further on (moved back past a step
-- it followed), the old guide's goals being those
-- of the steps kept (`map`, old index -> new) and of the changed ones
-- (ns.LegacySteps). Placement passes what of it is behind the player
-- (Own.passAdded).
function Own.goalId(goal)
	local id = goal.quest or goal.npc or goal.item or goal.spell or goal.object
		or goal.faction or goal.achievement or goal.level or goal.location or goal.map or ""
	return goal.t .. ":" .. tostring(id)
end

function Own.noteAdded(g, map, old)
	local kept = {}
	for _, j in pairs(map) do kept[j] = true end
	-- Where the save's guide had each goal, in the new guide's numbers: a kept
	-- step's new number, a changed step's first place after the kept step
	-- before it. A goal now before that place moved back: added here too.
	local parts = Own.stepParts(g)
	local hereAt = {}
	for j, key in ipairs(Own.stepKeys(g)) do
		if not kept[j] and not hereAt[key] then hereAt[key] = j end
	end
	local had, upTo, prev, changed, unknown, keptHas, inChanged = {}, {}, 0, {}, {}, {}, {}
	for k = 1, #old do
		local list, at, last
		if map[k] then
			list, at, prev = {}, map[k], map[k]
			last = at
			for x in ((parts[map[k]] or "") .. ","):gmatch("([^,]*),") do list[#list + 1] = x end
		else
			-- A step moved whole is still in the guide under its key.
			local h = hereAt[old[k]]
			if h then
				list = {}
				for x in ((parts[h] or "") .. ","):gmatch("([^,]*),") do list[#list + 1] = x end
			else
				list = Own.legacyGoals(g.id, old[k])
			end
			at = prev + 1
			-- Its stretch runs to the next kept step, or to the guide's end
			-- after the last one (Own.nextKept would say one past the kept
			-- step before it there: the changed steps after the last kept
			-- one read as added and passed, 0.4.3.1 -> 0.4.4's Mining ended).
			local nxt
			for i, j in pairs(map) do
				if i > k and (not nxt or j < nxt) then nxt = j end
			end
			last = (nxt or (#g.steps + 1)) - 1
			if last < at then last = at end
			changed[k] = { list = list, at = at, last = last }
			-- No earlier release lists its goals (a save from a release
			-- LegacySteps.lua was not built with: 0.3.7.x for 0.4.0, #2350):
			-- nothing tells what the update added in its stretch, so none of
			-- it counts as added. Read as all new, it held nothing, the
			-- player's place went past it and the pass hid quests never taken.
			if not list then
				for j = at, last do unknown[j] = true end
			end
		end
		for _, x in ipairs(list or NONE) do
			if not had[x] or at < had[x] then had[x] = at end
			if not upTo[x] or last > upTo[x] then upTo[x] = last end
			if map[k] then
				keptHas[x] = true
			else
				inChanged[x] = inChanged[x] or {}
				table.insert(inChanged[x], { at, last })
			end
		end
	end
	-- A quest goal a kept step still has, again in a step the update added
	-- outside the stretches of the save's changed steps that had it: a copy
	-- the update added, not the goal moved on (0.4.1.1 -> 0.4.3, Horde
	-- Thousand Needles: Moktar Krin's accept of The Swarm Grows, kept on his
	-- hand-in step, again on a new step for a player who handed the part
	-- before in without taking it, held the player there, 2 and 16 steps
	-- back).
	local function copied(x, j)
		if not keptHas[x] then return false end
		for _, r in ipairs(inChanged[x] or NONE) do
			if j >= r[1] and j <= r[2] then return false end
		end
		return true
	end
	local s = ns.CharState()
	if type(s.added) ~= "table" then s.added = {} end
	-- What earlier updates passed (CharState().gone, behind) is set aside
	-- until this update's pass, which starts from it (Own.passAdded); an
	-- update coming before the last one's pass keeps the first set.
	if type(s.passedBefore) ~= "table" then s.passedBefore = {} end
	if not s.passedBefore[g.id] then
		s.passedBefore[g.id] = { gone = type(s.gone) == "table" and Own.deepCopy(s.gone[g.id]) or nil, behind = type(s.behind) == "table" and s.behind[g.id] or nil }
	end
	Own.carryGone(g, s.passedBefore[g.id], old, changed, parts)
	local mine = s.added[g.id] or {}
	local keys = Own.stepKeys(g)
	-- Quest goals an earlier release had optional only that block now
	-- (forge guide legacy-steps' `required`): a player may have passed them, so in
	-- a kept step too they count as added (Wetlands 98216, Hillsbrad 98283).
	local L = Own.legacy()
	local req = L and L[g.id] and L[g.id].required
	local became = {}
	for x in ((type(req) == "string" and req or "") .. ","):gmatch("([^,]+),") do became[x] = true end
	for j, step in ipairs(g.steps) do
		if kept[j] and not step.feeder and next(became) then
			local ids = {}
			for _, goal in ipairs(step.goals) do
				local x = Own.goalId(goal)
				if goal.quest and not goal.optional and became[x] then ids[x] = "req" end
			end
			if next(ids) then
				mine[keys[j]] = ids
				local bk = Own.baseKey(g, j)
				if bk then mine[bk] = ids end
			end
		end
		if not kept[j] and not step.feeder and not unknown[j] then
			local quests, fresh, ids, soft, moved = 0, 0, {}, true, false
			for _, goal in ipairs(step.goals) do
				local x = Own.goalId(goal)
				local new = not had[x] or j < had[x]
				if goal.quest then
					quests = quests + 1
					if new then
						fresh = fresh + 1
						-- Moved back: its old place, in the new guide's numbers
						-- (Own.passAdded keeps it when the player's place is past it).
						ids[x] = had[x] or true
						if had[x] then moved = true end
					elseif became[x] and not goal.optional then
						ids[x] = "req"
					elseif copied(x, j) then
						fresh = fresh + 1
						ids[x] = true
					elseif j > upTo[x] then
						-- Moved on past a step it came before: no sign of how far
						-- the player got (Own.goalMoved), though not added.
						ids[x] = "later"
					end
				elseif goal.t ~= "note" then
					if new then ids[x] = true else soft = false end
				end
			end
			-- A step of quest goals all new, or of travel and errands all new.
			local whole = (quests > 0 and fresh == quests) or (quests == 0 and soft and #step.goals > 0)
			local entry = (whole and not moved) or (next(ids) and ids) or nil
			if entry then
				mine[keys[j]] = entry
				local bk = Own.baseKey(g, j)
				if bk then mine[bk] = entry end
			end
		end
	end
	-- Noted even with nothing added: feeder steps planned in pass the same way,
	-- but one the save's guide had planned in too is no update's (its key is
	-- among the save's; the plan at this point may not have it yet, before the
	-- quest log is in): Stranglethorn 40-50's Grom'gol feeder, where the
	-- player stood (#2350).
	local savedKeys = {}
	for _, key in ipairs(old) do savedKeys[key] = true end
	mine.savedKeys = savedKeys
	s.added[g.id] = mine
end

-- What an earlier update passed in a step this update changed stays passed in
-- the new guide: the passes are noted by step key, and a changed step has a
-- new key. For each such old step (`changed`: old index -> its goals and the
-- stretch of new steps it became, from Own.noteAdded), the goals passed there
-- are passed in the new steps of that stretch that have them: the whole step
-- when every goal of it was passed, else those goals (0.3.6 -> 0.3.7: Eastern
-- Plaguelands' Light's Hope Chapel, Feralas' Mirage Raceway, Ashenvale's
-- Senani Thunderheart lost a goal each). `before`: CharState().passedBefore[id].
function Own.carryGone(g, before, old, changed, parts)
	local gone = before and before.gone
	if type(gone) ~= "table" then return end
	local keys, kept = Own.stepKeys(g), {}
	for j, key in ipairs(keys) do kept[key] = true end
	for k, c in pairs(changed) do
		local e = gone[old[k]]
		if e ~= nil and not kept[old[k]] then
			local passed = {}
			if e == true then
				for _, x in ipairs(c.list or NONE) do passed[x] = true end
			elseif type(e) == "table" then
				for x, v in pairs(e) do if v == true then passed[x] = true end end
			end
			for j = c.at, math.min(c.last, #g.steps) do
				local ids, all = {}, true
				for x in ((parts[j] or "") .. ","):gmatch("([^,]*),") do
					if passed[x] then ids[x] = true elseif x:sub(1, 5) ~= "note:" then all = false end
				end
				if next(ids) then
					local entry = all or ids
					for _, key in ipairs({ keys[j], Own.baseKey(g, j) }) do
						local was = gone[key]
						if was == true or entry == true then
							gone[key] = true
						elseif type(was) == "table" then
							for x in pairs(entry) do was[x] = true end
						else
							gone[key] = Own.deepCopy(entry)
						end
					end
				end
			end
		end
	end
end

-- The key of the guide-as-registered step that step j of a planned guide
-- comes from (Own.rebuilt's fromBase), or nil (not planned, or a feeder step).
Own.baseIndexCache = setmetatable({}, { __mode = "k" })
function Own.baseKey(g, j)
	if not (g.base and g.fromBase) then return nil end
	local inv = Own.baseIndexCache[g]
	if not inv then
		inv = {}
		for b, n in pairs(g.fromBase) do inv[n] = b end
		Own.baseIndexCache[g] = inv
	end
	local b = inv[j]
	return b and Own.stepKeys(g.base)[b] or nil
end

-- Step j of the loaded guide in set `set` (step key -> true | { goal id =
-- true }): its entry by its own key or its guide-as-registered step's, or nil.
function Own.stepIn(set, j)
	if not set then return nil end
	local e = set[Own.stepKeys(guide)[j]]
	if e then return e end
	local bk = Own.baseKey(guide, j)
	return bk and set[bk] or nil
end

-- Whether step j of the loaded guide is a feeder step the save's guide did
-- not have (Own.noteAdded's `savedKeys`): it comes with the update.
function Own.feederAdded(added, j)
	if not guide.steps[j].feeder then return false end
	local had = type(added) == "table" and type(added.savedKeys) == "table" and added.savedKeys
	return not (had and had[Own.stepKeys(guide)[j]])
end

-- Whether goal `goal` of step j of the loaded guide is something an update
-- added (`added`, Own.noteAdded) or comes with a feeder step it added.
function Own.goalAdded(added, j, goal)
	if Own.feederAdded(added, j) then return true end
	local e = Own.stepIn(added, j)
	if e == true then return true end
	local v = type(e) == "table" and e[Own.goalId(goal)]
	return v == true or type(v) == "number" or (v == "req" and Own.carried(goal))
end

-- A goal of a quest the player carries, other than its accept: what an
-- earlier release had optional (Own.noteAdded's "req") counts as added only
-- then (Wetlands 98216); an optional accept the player never took stays.
function Own.carried(goal)
	return goal.t ~= "accept" and goal.quest ~= nil and Compat().IsOnQuest(goal.quest) or false
end

-- Whether goal `goal` of step j is something an update added, or moved on
-- past a step it came before: no sign of how far the player got in the guide
-- they had (placement's anchor, after an update).
function Own.goalMoved(added, j, goal)
	if Own.goalAdded(added, j, goal) then return true end
	local e = Own.stepIn(added, j)
	return type(e) == "table" and e[Own.goalId(goal)] ~= nil
end

-- Whether `goal` is work of a quest the update brought: a goal of a quest not
-- taken nor done whose every accept here for the character is one the update
-- added (Own.goalAdded). Such work holds nothing in the old guide's place
-- either (#3464: Duskwood's The Night Watch moved to the first visit, and its
-- Raven Hill kills, a step 0.4.2.2 had too, read as the player's place).
function Own.addedWork(added, goal)
	local q = goal.quest
	if not q or goal.t == "accept" then return false end
	local C = Compat()
	if C.IsOnQuest(q) or questDone(q) then return false end
	local any = false
	for _, a in ipairs(layoutOf(guide).accepts[q] or NONE) do
		if Guides.Matches(a.step.only, player) and Guides.Matches(a.goal.only, player) then
			if not Own.goalAdded(added, a.s, a.goal) then return false end
			any = true
		end
	end
	return any
end

-- What an update added behind the player passes for them. At the first
-- placement after the update with the quest log in: the player's place is the
-- first step that holds for what the save's guide had too (a goal open that
-- the update did not add and that holds its step, Own.holds: a vendor
-- check-off beside other work never does); behind it, each step the update added, or
-- a feeder step, and each quest goal it added to a step, is noted gone
-- (CharState().gone[id], as `added`): it no longer applies (stepApplies,
-- goalApplies), as another class's, so its accepts are not offered and its
-- quests' later goals go with them (orphaned). Nothing shows as skipped. Work
-- of a quest the player carries that the guide has nowhere from their place
-- on passes too, and the quest is noted behind (CharState().behind[id]): a
-- "Still to do" row (Engine.GetBehind) and While-here offer it; the place
-- stays. A hand-in ahead is no work: the quest's work is still behind (The
-- Sacred Flame's phial in Ashenvale, its hand-in at Thunder Bluff, #1595).
-- With the quest log in, the update's note is spent; what it added ahead of
-- the player stays.
Own.goneGen = 0
Own.goneCache = setmetatable({}, { __mode = "k" })
-- What earlier updates passed stays passed: a second update never brings
-- back what the first passed (0.3.5 -> 0.3.6 -> 0.3.7). This pass adds to it,
-- and drops of it only a step at or after the player's place in the new
-- guide whose quest work is open there and whose quest is not handed in
-- (Own.backInPlay).
function Own.passAdded()
	local s = ns.CharState()
	local added = type(s.added) == "table" and s.added[guide.id]
	if not added then return end
	-- Worked out afresh while the note lasts, from what earlier updates
	-- passed (CharState().passedBefore, set aside by Own.noteAdded): before
	-- the quest log is in, quests carried and travel done are not known yet
	-- (a pass then is provisional; the one with the log in decides).
	local id = guide.id
	local before = type(s.passedBefore) == "table" and s.passedBefore[id] or nil
	if type(s.gone) ~= "table" then s.gone = {} end
	if type(s.behind) ~= "table" then s.behind = {} end
	s.gone[id] = before and Own.deepCopy(before.gone) or nil
	s.behind[id] = before and Own.deepCopy(before.behind) or nil
	Own.goneGen = Own.goneGen + 1
	local C, steps = Compat(), guide.steps
	local sk = skippedFor(guide.id)
	local P = #steps + 1
	for j = 1, #steps do
		if stepApplies(steps[j]) and not (sk and sk[j]) and not stepDone(j) then
			local holds = false
			for g, goal in ipairs(steps[j].goals) do
				if Own.holds(j, goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(j, g, goal)
					and not Own.goalAdded(added, j, goal) and not Own.addedWork(added, goal) then
					holds = true
					break
				end
			end
			if holds then
				P = j
				break
			end
		end
	end
	-- A goal the update moved back from a place at or before that one was
	-- there in the old guide too: the player's place is still that step
	-- (Western Plaguelands' Layo Starstrike, moved before Cenarion Hold).
	for j = 1, P - 1 do
		local e = not steps[j].feeder and Own.stepIn(added, j)
		if type(e) == "table" and stepApplies(steps[j]) and not (sk and sk[j]) and not stepDone(j) then
			local holds = false
			for g, goal in ipairs(steps[j].goals) do
				local h = e[Own.goalId(goal)]
				if type(h) == "number" and h <= P and Own.holds(j, goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(j, g, goal) then
					holds = true
					break
				end
			end
			if holds then
				P = j
				break
			end
		end
	end
	-- Held quests whose work the guide still has from there on (a hand-in is
	-- not work, #1595).
	local later = {}
	for j = P, #steps do
		for _, goal in ipairs(steps[j].goals) do
			if goal.quest and goal.t ~= "accept" and goal.t ~= "turnin" then later[goal.quest] = true end
		end
	end
	local function held(j, g, goal)
		return goal.t ~= "accept" and isQuestGoal(goal) and C.IsOnQuest(goal.quest) and not later[goal.quest] and not goalDone(j, g, goal)
	end
	local gone, behind = {}, {}
	local keys = Own.stepKeys(guide)
	local function note(j, entry)
		gone[keys[j]] = entry
		local bk = Own.baseKey(guide, j)
		if bk then gone[bk] = entry end
	end
	for j = 1, P - 1 do
		local step = steps[j]
		if Guides.Matches(step.only, player) then
			local e = (Own.feederAdded(added, j) and true) or Own.stepIn(added, j)
			if e then
				-- What of it the player has done (the quest taken or handed in)
				-- shows done (#2350): a step passes whole only while work of it
				-- is open, and of a step that keeps other goals only the open
				-- goals pass.
				local ids, all = {}, true
				for g, goal in ipairs(step.goals) do
					local x = Own.goalId(goal)
					if e == true or e[x] == true or type(e[x]) == "number" or (e[x] == "req" and Own.carried(goal)) then
						if held(j, g, goal) then behind[goal.quest] = true end
						if goal.t ~= "note" and not goalDone(j, g, goal) then ids[x] = true end
					elseif goal.t ~= "note" then
						all = false
					end
				end
				-- Every goal passed: the step itself (nothing left to hold it).
				if next(ids) then note(j, all or ids) end
			end
		end
	end
	-- With what earlier updates passed: of it, what the new guide has back in
	-- play from the player's place on goes (Own.backInPlay); the rest stays.
	local all = s.gone[id] or {}
	for j = P, #steps do
		local e = Own.stepIn(all, j)
		if e and Own.backInPlay(j, e) then
			all[keys[j]] = nil
			local bk = Own.baseKey(guide, j)
			if bk then all[bk] = nil end
		end
	end
	for k, e in pairs(gone) do
		local was = all[k]
		if was == true or e == true then
			all[k] = true
		elseif type(was) == "table" then
			for x in pairs(e) do was[x] = true end
		else
			all[k] = e
		end
	end
	local carried = s.behind[id] or {}
	for q in pairs(carried) do
		if later[q] then carried[q] = nil end
	end
	for q in pairs(behind) do carried[q] = true end
	s.gone[id] = next(all) and all or nil
	s.behind[id] = next(carried) and carried or nil
	Own.goneGen = Own.goneGen + 1
	if logReady then
		s.added[id] = nil
		if type(s.passedBefore) == "table" then s.passedBefore[id] = nil end
		-- A quest ahead that needed what this update passed: planned again
		-- (Own.replan).
		if next(gone) then
			ns.After(0, function() Own.safely("replan", id, Own.replan, id) end)
		end
	end
end

-- Whether step j of the loaded guide, which an earlier update passed (entry
-- e of CharState().gone: true for the step, else goal id -> true), is back in
-- play: a quest goal of it that was passed is open (not done) and its quest is
-- not handed in. Only asked for a step at or after the player's place.
function Own.backInPlay(j, e)
	local C = Compat()
	for g, goal in ipairs(guide.steps[j].goals) do
		if goal.quest and (e == true or e[Own.goalId(goal)] == true) and Guides.Matches(goal.only, player)
			and not C.IsQuestCompleted(goal.quest) and not goalDone(j, g, goal) then
			return true
		end
	end
	return false
end

-- Runs f(...) for the update's mapping of guide `id`; an error drops what the
-- update noted for it (the plain restore: kept steps only, with what earlier
-- updates passed while it is set aside), says one line in the debug log
-- (/polestar report) and shows none. -> true when f ran clean.
function Own.safely(what, id, f, ...)
	local ok, err = pcall(f, ...)
	if ok then return true end
	ns.Log("upgrade " .. what .. " failed, plain restore: " .. tostring(err):match("^[^\n]*"))
	local s = ns.CharState()
	local before = id and type(s.passedBefore) == "table" and s.passedBefore[id] or nil
	for _, field in ipairs({ "added", "gone", "behind", "passedBefore" }) do
		if id and type(s[field]) == "table" then s[field][id] = nil end
	end
	if before then
		if type(s.gone) == "table" then s.gone[id] = before.gone end
		if type(s.behind) == "table" then s.behind[id] = before.behind end
	end
	Own.goneGen = Own.goneGen + 1
	return false
end

-- The quests of the active guide whose work an update passed behind the
-- player while they carry them (Own.passAdded), still in the log: one entry
-- each, { quest, title, step, goal (the first open goal of it, for the
-- arrow), zone, yards (nil off the player's continent) }, in guide order.
function Engine.GetBehind()
	local ok, out = pcall(Own.behindList)
	if ok then return out end
	Own.safely("behind", guide and guide.id, error, out)
	return {}
end

-- Recover work passed by an update, not permission to do it. A fresh
-- invitation or waypoint needs today's conditions, not a passed step's latch.
function Own.behindApplies(step, goal)
	return Guides.Matches(step.only, player) and Guides.Matches(goal.only, player)
		and (not step.when or Own.whenFails(step) == nil)
end

function Own.behindList()
	local s = ns.CharState()
	local mine = guide and type(s.behind) == "table" and s.behind[guide.id]
	if not mine then return {} end
	local C, out, seen = Compat(), {}, {}
	for q in pairs(mine) do
		if not C.IsOnQuest(q) or (ns.CharState().skippedQuests or {})[q] then mine[q] = nil end
	end
	if not next(mine) then s.behind[guide.id] = nil return out end
	if not player then refreshPlayer() end
	local c, px, py = C.GetPlayerWorldPosition()
	for j, step in ipairs(guide.steps) do
		for g, goal in ipairs(step.goals) do
			local q = goal.quest
			if q and mine[q] and not seen[q] and goal.t ~= "accept" and goal.map and Own.behindApplies(step, goal)
				and not Own.goalSkipped(j, g) and not goalDone(j, g, goal) then
				seen[q] = true
				local gc, gx, gy = goalWorld(goal)
				local yards = c and gc == c and math.floor(math.sqrt((gx - px) ^ 2 + (gy - py) ^ 2) + 0.5) or nil
				out[#out + 1] = { quest = q, title = titleOfQuest(q), step = j, goal = g, zone = C.MapName(goal.map), yards = yards }
			end
		end
	end
	return out
end

-- Whether goal is work of a quest Engine.GetBehind lists (While-here offers it).
function Own.behindGoal(goal)
	local b = guide and goal.quest and ns.CharState().behind
	return b and type(b) == "table" and b[guide.id] and b[guide.id][goal.quest] and true or false
end

-- The row's Skip: the quest is skipped (Engine.SkipQuest) and the row goes.
function Engine.SkipBehind(q)
	local b = guide and ns.CharState().behind
	if type(b) == "table" and b[guide.id] then b[guide.id][q] = nil end
	return Engine.SkipQuest(q, true)
end

-- The loaded guide's steps and goals an update passed (Own.passAdded): step
-- table -> true, goal table -> true. Cached per guide table and change.
function Own.goneOf()
	local c = Own.goneCache[guide]
	if not (c and c.gen == Own.goneGen) then
		local all = ns.CharState().gone
		local mine = type(all) == "table" and all[guide.id]
		local set = false
		if mine then
			set = {}
			for j, st in ipairs(guide.steps) do
				-- A passed step the plan brought back on the way (Own.goneSource)
				-- is the guide's again, though it carries the same goals.
				local e = st.feeder ~= guide.id and Own.stepIn(mine, j) or nil
				if e == true then
					set[st] = true
				elseif type(e) == "table" then
					for _, goal in ipairs(st.goals) do
						if e[Own.goalId(goal)] == true then set[goal] = true end
					end
				end
			end
		end
		c = { gen = Own.goneGen, set = set }
		Own.goneCache[guide] = c
	end
	return c.set
end

-- Whether `step` (or `goal`) of the loaded guide is one an update passed.
function Own.gone(x)
	if not guide then return false end
	local set = Own.goneOf()
	return set and set[x] == true or false
end

-- An update replaced most of guide g's steps: it keeps fewer than half of
-- those the character's save knew (0.3.5 reused leveling guide ids for
-- other parts of the route, #1328). Read before checkShape stores the new
-- shape. Only an update that changed the guide (Own.updated): a save stamped
-- with the pack's own version saw none, and its shape is the guide as
-- planned for the character (feeders in, quests waiting on earlier guides
-- left out), whose step keys differ from the guide as registered (a /reload
-- moved a fresh-start tab). A save's step planned from one the guide still
-- has (Own.plannedSteps) is kept too: 0.4.2's Horde Winterspring kept 15 of
-- a 0.4.1.1 save's 22 steps, 5 of them with quests left out, and its tab
-- moved to the Plaguelands' first step (#3440).
function Own.reworked(g)
	local s = ns.CharState()
	local stored = type(s.shapes) == "table" and s.shapes[g.id]
	local old = type(s.stepKeys) == "table" and s.stepKeys[g.id]
	if not stored or stored == shapeOf(g) or type(old) ~= "table" or #old == 0 then return false end
	if not Own.updated(g) then return false end
	local kept = 0
	local map = Own.matchSteps(old, Own.stepKeys(g))
	for _ in pairs(map) do kept = kept + 1 end
	local ok, _, now = pcall(Own.plannedSteps, g, map, old)
	for k, key in ipairs(old) do
		if ok and not map[k] and now[key] then kept = kept + 1 end
	end
	return kept * 2 < #old
end

-- The steps of guide g that the save's steps are, in the save's order
-- (`map`: those kept, old index -> new; then those the update moved whole,
-- out of the kept order, each step of g once): { guide = g, at = { new
-- index, ... } } for Own.logPlaced's anchor (anchorStep), noted by
-- checkShape for a tab an update reworked.
function Own.oldOrder(g, map, old)
	local keys, keptNew, free = Own.stepKeys(g), {}, {}
	for _, j in pairs(map) do keptNew[j] = true end
	for j, key in ipairs(keys) do
		if not keptNew[j] then
			free[key] = free[key] or {}
			table.insert(free[key], j)
		end
	end
	local at = {}
	for k, key in ipairs(old) do
		local j = map[k] or (free[key] and table.remove(free[key], 1))
		if j then at[#at + 1] = j end
	end
	return { guide = g, at = at }
end

-- Tabs of guides that are not there (pack missing or switched off), oldest
-- first: { id, at } with `at` the tab's place when it was last open. They
-- stay saved, with their pins, and reopen there when the guide is back.
local absent = {}

function Own.forgetAbsent(id)
	for i = #absent, 1, -1 do
		if absent[i].id == id then table.remove(absent, i) end
	end
end

local function rememberAbsent(id, at)
	Own.forgetAbsent(id)
	absent[#absent + 1] = { id = id, at = at }
	while #absent > MAX_TABS do table.remove(absent, 1) end
end

-- Tabs closed (Engine.CloseTab, or a guide loaded over them: SetGuide,
-- ChooseRoute), newest first: { id, at } with `at` the tab's place, saved
-- as CharState().closedTabs with their saved views (pins), so a closed
-- guide opened again by any way (Engine.ReopenClosedTab, the guide list's
-- Recently closed, Load, a route chosen again) comes back as a reload brings
-- a saved tab back: at the step the player was looking at (Own.takeClosed),
-- placed from the quest log. Ticks and skips are per guide and never go with
-- a tab. (On Own: the main chunk is at Lua's 200 locals.)
Own.MAX_CLOSED = 10
Own.closed = {}

function Own.rememberClosed(id, at)
	local closed = Own.closed
	for i = #closed, 1, -1 do
		if closed[i].id == id then table.remove(closed, i) end
	end
	table.insert(closed, 1, { id = id, at = at })
	while #closed > Own.MAX_CLOSED do table.remove(closed) end
end

-- Guide `id`'s closed tab entry and its index, or nil.
function Own.closedEntry(id)
	for i, c in ipairs(Own.closed) do
		if c.id == id then return c, i end
	end
	return nil
end

-- Guide `id` opened again: out of the closed tabs. -> the step the player
-- was looking at when they closed it and its `done` (its saved pin, carried
-- to the guide's steps as planned now by checkShape), or nil.
function Own.takeClosed(id)
	local _, i = Own.closedEntry(id)
	local g = i and Guides.Get(id)
	if not g then return nil end
	table.remove(Own.closed, i)
	checkShape(g)
	local pins = ns.CharState().pins
	local p = type(pins) == "table" and pins[id]
	if type(p) ~= "table" then return nil end
	return tonumber(p.step), p.done
end

-- CharState().tabs = { guideId, ... } (open tabs, then the absent ones),
-- .absentAt = { [guideId] = place }, .activeTab, .guide (the active tab's
-- guide, as before tabs existed) and .closedTabs. Saved views (pins) are
-- kept for open, absent and closed guides only. A guide open in a tab is
-- never absent or closed too: however it got into the tab (OpenTab,
-- SetGuide, a `next` chain, a route choice), its absent and closed entries
-- go here, so closing it later forgets it.
local function persist()
	sync()
	local s = ns.CharState()
	local ids, keep = {}, {}
	for i = 1, #tabs do
		ids[i] = tabs[i].guide.id
		keep[ids[i]] = true
		Own.markStarted(ids[i])
		checkShape(tabs[i].guide)
	end
	for i = #absent, 1, -1 do
		if keep[absent[i].id] then table.remove(absent, i) end
	end
	local at
	for _, a in ipairs(absent) do
		ids[#ids + 1] = a.id
		keep[a.id] = true
		at = at or {}
		at[a.id] = a.at
	end
	local closed = Own.closed
	for i = #closed, 1, -1 do
		if keep[closed[i].id] then table.remove(closed, i) end
	end
	local shut = {}
	for i, c in ipairs(closed) do
		shut[i] = { id = c.id, at = c.at }
		keep[c.id] = true
	end
	s.tabs = ids
	s.absentAt = at
	s.closedTabs = #shut > 0 and shut or nil
	s.activeTab = activeIndex > 0 and activeIndex or nil
	s.guide = ids[activeIndex]
	if type(s.pins) == "table" then
		for id in pairs(s.pins) do
			if not keep[id] then s.pins[id] = nil end
		end
	end
end

-- Whether step s holds a goal not done yet only because its quest is above
-- the character's level for now (unavailableFor's "level" mark). The route
-- passes such a step and comes back to it on the level-up, so progress does
-- not count it done: on a fresh character nearly every later step is one
-- (#2257).
function Own.levelWaits(s)
	local goals = guide.steps[s].goals
	for g = 1, #goals do
		local goal = goals[g]
		if Own.holds(s, goal) and goalApplies(goal) and not goalDone(s, g, goal) then
			local u = unavailableFor(goal)
			if u and u.reason == "level" then return true end
		end
	end
	return false
end

-- Done and total steps of the loaded tab, the steps the player counts
-- (Own.numbersOf: the step counter's total); steps the player skipped count
-- as done, steps waiting on a level do not (Own.levelWaits). Counting
-- runs the done rules over every step after the
-- current one, so the result is kept on the tab until the next evaluation
-- (or until its guide or current step moves): the tab tooltip and the guide
-- menu ask for it on every repaint (Engine.GetTabs(true)).
local function progressLoaded()
	if not guide then return 0, 0 end
	local t = loaded
	if t and t.progGen == generation and t.progGuide == guide and t.progComputed == computed then
		return t.progDone, t.progTotal
	end
	local done, total = Own.countProgress(1, #guide.steps, Own.numbersOf(guide).hidden)
	if t then
		t.progGen, t.progGuide, t.progComputed, t.progDone, t.progTotal = generation, guide, computed, done, total
	end
	return done, total
end

-- Steps s0 to s1 of the loaded guide: how many are done (progressLoaded's
-- rules) and how many count, hidden: the steps the character doesn't have.
-- A step that keeps its number but does not apply now (a `when` that does
-- not hold: "Skipped for you") counts as the step counter counts it, done
-- once the live step is past it (POL-69).
-- Counted in one go, as a step's view is built (Engine.GetStepView): each
-- goal's, step's and travel answer once (Own.doneMemo, Own.passMemo).
function Own.countProgress(s0, s1, hidden)
	if Own.doneMemo then return Own.countSteps(s0, s1, hidden) end
	Own.doneMemo, Own.passMemo = {}, { done = {}, transit = {} }
	local ok, done, total = pcall(Own.countSteps, s0, s1, hidden)
	Own.doneMemo, Own.passMemo = nil, nil
	if not ok then error(done, 0) end
	return done, total
end
function Own.countSteps(s0, s1, hidden)
	local done, total = 0, 0
	for s = s0, s1 do
		if not hidden[s] then
			total = total + 1
			if (not computed or s < computed) or isSkipped(s) or (stepDone(s) and not Own.levelWaits(s)) then done = done + 1 end
		end
	end
	return done, total
end

-- done = done steps (progress bar), complete = the guide is finished.
-- The guide ids the tabs hold (id -> true), without reading their steps.
function Engine.TabIds()
	local out = {}
	for i = 1, #tabs do out[tabs[i].guide.id] = true end
	return out
end

-- Each tab's guide and live step (nil: that guide is complete), in tab
-- order, without loading any tab: the hand-in plan over every open route
-- (Core/RoutePlan.lua).
function Engine.TabLiveSteps()
	sync()
	local out = {}
	for i = 1, #tabs do out[i] = { guide = tabs[i].guide, live = tabs[i].computed } end
	return out
end

-- counts: also each tab's done and total (progressLoaded: the done rules over
-- every step of its guide), for the views that show them (the tab tooltip,
-- the guide menu); left out otherwise, as the tab strip's every repaint and
-- TABS_CHANGED after each step change have no use for them.
function Engine.GetTabs(counts)
	local was = loaded
	sync()
	if not player and #tabs > 0 then refreshPlayer() end
	local out = {}
	for i = 1, #tabs do
		local t = tabs[i]
		use(t)
		local g = t.guide
		local done, total
		if counts then done, total = progressLoaded() end
		out[i] = {
			guideId = g.id, title = g.title, category = g.category or "Leveling",
			stepIndex = t.current, stepCount = #g.steps, done = done, total = total, complete = t.computed == nil,
			-- As the player counts them (Engine.StepNumberOf): what tabs and menus show.
			stepNumber = t.current and (Engine.StepNumberOf(g, t.current)) or nil, stepTotal = Engine.StepTotalOf(g),
		}
	end
	use(was or tabs[activeIndex])
	return out, activeIndex
end

-- Where each other open tab's live step goes next: its first open goal with
-- a place, { index, guideId, title, category, dungeon, step, stepNumber, map,
-- x, y, f }, in tab order; a complete tab or a step with no place is left
-- out (the other-tab card, UI/OtherTab.lua).
function Engine.OtherTabPlaces()
	local was = loaded
	sync()
	local out = {}
	for i = 1, #tabs do
		local t = tabs[i]
		if i ~= activeIndex and t.computed then
			use(t)
			local s = computed
			local step = guide.steps[s]
			for g, goal in ipairs(step and step.goals or {}) do
				local map, x, y, f = posOf(goal)
				if map and x and y and goalStatus(s, g, goal, true) == "active" then
					out[#out + 1] = { index = i, guideId = guide.id, title = guide.title, category = guide.category or "Leveling",
						dungeon = guide.dungeon, step = s, stepNumber = (Engine.StepNumberOf(guide, s)), map = map, x = x, y = y, f = f }
					break
				end
			end
		end
	end
	use(was or tabs[activeIndex])
	return out
end

local function fireTabs()
	tabsDirty = false
	local list, active = Engine.GetTabs()
	ns.Fire("TABS_CHANGED", list, active)
end

---------------------------------------------------------------------------
-- goto/explore arrival, polled for every tab while one has such a goal open;
-- the same poll re-picks the spawn area of the active waypoint's goal
---------------------------------------------------------------------------

local ticker
local requestUpdate

-- A `die` arrives only alive: a ghost at the graveyard has not resurrected yet.
-- A `fly` arrives at its landing's flight master (Own.landingNode), off the taxi.
local function isArrivalGoal(goal)
	local t = goal.t
	if t == "die" then return not (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) end
	if t == "fly" then return Own.landingNode(goal) ~= nil and not Compat().IsOnTaxi() end
	return t == "goto" or t == "explore"
end

-- The place a `fly` goal arrives at: its landing's taxi node, known or not
-- (#1530: a flight to the Crossroads landed but never ended its step, the
-- zone text reading "The Crossroads" and the goal "Crossroads"; so with
-- Stormwind, Grom'gol, Theramore, Feathermoon), with a place; else nil.
-- The known landing first: the common case asks Nav once.
function Own.landingNode(goal)
	local node = (ns.Nav and ns.Nav.GetTaxiNode and Own.knownLanding(goal)) or Own.unknownLanding(goal) or Own.maybeLanding(goal)
	return node and node.map and node.x and node.y and node or nil
end
Own.LANDING_RADIUS = 30 -- yards around the flight master: where the taxi sets the player down

-- Whether the player (c, px, py) is within reach of a goal's place: its
-- arrival margin, around its spawn area when it has one.
function Own.reached(goal, c, px, py)
	local map, x, y, f, area = posOf(goal)
	if not (map and x and y) then return false end
	local gc, gx, gy = Compat().MapToWorld(map, x, y, f)
	if gc ~= c then return false end
	local dx, dy, r = gx - px, gy - py, (area or 0) + (goal.r or DEFAULT_RADIUS)
	return dx * dx + dy * dy <= r * r
end

-- A goto whose label names a subzone (`area`) arrives on going in there, a
-- cave or mine past its mouth's point (#177): in that subzone and indoors.
-- Indoors, as a cave's subzone can also cover the ground around and above
-- it (Fargodeep Mine), where the step's point still leads the way in. Only
-- once the player was seen elsewhere while the goal was open: being inside
-- when the goal comes up does not count, nor for a later goto of the step
-- naming the same place (a waypoint further in). Own.outside: the gotos with
-- a place the player was seen elsewhere while the goal was open.
Own.outside = setmetatable({}, { __mode = "k" })
function Own.enteredPlace(goals, g, goal)
	local inside = Own.inSubzone(goal)
	if inside == nil then return false end
	local C = Compat()
	inside = inside and C.IsIndoors ~= nil and C.IsIndoors()
	if not inside then
		Own.outside[goal] = true
		return false
	end
	if not Own.outside[goal] then return false end
	for j = 1, g - 1 do
		local other = goals[j]
		if other.t == "goto" and other.area == goal.area then return false end
	end
	return true
end

-- The end of a leveling guide reached ahead of the live step (a player who
-- skipped ahead: Own.noteEnd): its last step for everyone (a class's or a
-- race's own steps are not the end: Own.forSome) done out of turn, by what
-- the game keeps: quest state, the level, bags, spells. Never by where the
-- player is or has been, nor by an NPC's window (goto, explore, fly, hearth,
-- enter, die; train, vendor, sethome, a talk with no quest: Own.byPresence):
-- the Undercity, the last stop of Hillsbrad (30-32), is also its fifth, a hub
-- the player visits to train, and a zone the route crosses (0.3.5: "You've
-- reached the end of this guide" at step 2). Nor by a flight path known
-- (getfp): the player may have learned it before the guide, and a guide
-- that ends at the hub it starts from (Riverglades' walk back to Kargath,
-- #2715) read done as soon as the player landed there.
-- Those count once their step is on screen, or ticked, or when later work
-- of the step is done (a walk to the turn-in: Own.laterWorkDone).
Own.PRESENCE = { goto = true, explore = true, fly = true, hearth = true, enter = true, die = true, vendor = true, sethome = true, getfp = true }
function Own.byPresence(goal)
	local t = goal.t
	if t == "train" then return not isProfessionTrain(goal) end
	return Own.PRESENCE[t] or (t == "talk" and not goal.quest) or false
end

-- Whether a goal after goal g of step s that counts as it is (not
-- Own.byPresence, not a note) is done.
function Own.laterWorkDone(s, g)
	local goals = guide.steps[s].goals
	for j = g + 1, #goals do
		local later = goals[j]
		if later.t ~= "note" and not Own.byPresence(later) and goalApplies(later) and goalDone(s, j, later) then return true end
	end
	return false
end

-- Whether step s, the last one, is done out of turn (see above).
function Own.endDoneAhead(s)
	if not stepDone(s) then return false end
	local goals = guide.steps[s].goals
	for g = 1, #goals do
		local goal = goals[g]
		if not goal.optional and goalApplies(goal) and not checked(s, g) and Own.byPresence(goal) and not Own.laterWorkDone(s, g) then return false end
	end
	return true
end

-- Whether the work of step s, the last one, was really done (#998): every
-- goal that holds the route done, none of them only passed over as
-- unavailable for now (a level not reached, a prerequisite missing, a
-- giver's refusal); those come back, so the step is no end yet. Out for
-- good (closed by another quest, skipped by the player) passes, but a step
-- of nothing else is void, no end either.
function Own.endWorkDone(s)
	local goals, did = guide.steps[s].goals, false
	for g = 1, #goals do
		local goal = goals[g]
		if Own.holds(s, goal) and goalApplies(goal) then
			if goalDone(s, g, goal) then
				did = true
			else
				local u = unavailableFor(goal)
				if not (u and (u.reason == "closed" or u.reason == "skipped")) then return false end
			end
		end
	end
	return did
end

-- `goto … nearest`: the player stands within r yards of one of the goal's places
-- they may use (faction, race, class), on continent c at world px, py.
function Own.atCandidate(goal, c, px, py, r)
	local C = Compat()
	local who = player or C.GetPlayerInfo()
	for _, cand in ipairs(goal.candidates) do
		if Guides.CandidateMatches(cand, who) then
			local cc, cx, cy = C.MapToWorld(cand.map, cand.x, cand.y, cand.f)
			if cc == c and (cx - px) ^ 2 + (cy - py) ^ 2 <= r * r then return true end
		end
	end
	return false
end

-- Loaded tab: mark arrived goals of step s; true if any. A "Go to" naming
-- its step is the area the step's work is in: reaching the place of any
-- other goal of the step (where the arrow leads) arrives there too.
function Own.arriveStep(s, c, px, py)
	local step = guide.steps[s]
	local goals = step.goals
	local hit = false
	for g = 1, #goals do
		local goal = goals[g]
		if isArrivalGoal(goal) and not arrived[goal] and goalApplies(goal) then
			local gc, gx, gy
			if goal.t == "fly" then
				-- Its landing's flight master (Own.landingNode).
				local node = Own.landingNode(goal)
				gc, gx, gy = Compat().MapToWorld(node.map, node.x, node.y, node.f)
			else
				gc, gx, gy = goalWorld(goal)
			end
			local dx, dy, r = (gx or 0) - px, (gy or 0) - py, goal.r or (goal.t == "die" and Own.DIE_RADIUS) or (goal.t == "fly" and Own.LANDING_RADIUS) or DEFAULT_RADIUS
			local here = gc == c and dx * dx + dy * dy <= r * r
			-- `goto … nearest` (a profession guide's "Go to an anvil"): any of its places of the
			-- character's faction counts, the one the arrow picked or another the player walked to.
			if not here and goal.t == "goto" and goal.candidates then here = Own.atCandidate(goal, c, px, py, r) end
			if not here and goal.t == "goto" and Own.enteredPlace(goals, g, goal) then here = true end
			if not here and goal.t == "goto" and step.title and goal.text == step.title then
				for j = 1, #goals do
					local other = goals[j]
					if j ~= g and other.t ~= "goto" and other.t ~= "note" and goalApplies(other) and Own.reached(other, c, px, py) then
						here = true
						break
					end
				end
			end
			if here and goal.t == "goto" and goal.z and not goal.area and not goal.spots and not goal.spread
				and ns.Nav and ns.Nav.AllowGuideArrival then
				here = gc == c and ns.Nav.AllowGuideArrival(gc, gx, gy, goal.z, r)
			end
			if here then
				arrived[goal] = true
				hit = true
			end
		end
	end
	return hit
end

-- Loaded tab: the current step's arrivals; true if any.
function Own.arriveLoaded(c, px, py)
	if not (guide and current) then return false end
	return Own.arriveStep(current, c, px, py)
end

local function checkArrival()
	if #tabs == 0 then return end
	local c, px, py = Compat().GetPlayerWorldPosition()
	if not c then
		-- Nowhere to measure from (an instance): no "While you're here" line.
		if Own.hereTick(nil) then requestUpdate() end
		return
	end
	local hit = false
	-- A fight is work where it happens (Spots.noteWork): no dwell leaves that ground.
	if UnitAffectingCombat and UnitAffectingCombat("player") then Spots.noteWork(c, px, py, GetTime()) end
	for i = 1, #tabs do
		use(tabs[i])
		if Own.arriveLoaded(c, px, py) then hit = true end
	end
	useActive()
	-- The waypoint's field goal: a dwell at its place with no progress moves the
	-- arrow on (Spots, "Dwell"): to its next spot, or, with every place left, to
	-- the step's nearest other field goal (below).
	local wg = waypoint and guide and current and waypoint.stepIndex == current and guide.steps[current].goals[waypoint.goalIndex]
	if wg and (Own.isField(wg) or Own.isSearch(wg)) and Own.dwelt(current, waypoint.goalIndex, wg, c, px, py) then
		if wg.spots then Spots.repick(wg, c, px, py, "dwell") end
		hit = true
	end
	local sg = Spots.waypointGoal()
	if sg and Spots.repick(sg, c, px, py) then hit = true end
	-- The waypoint's gathering area (Own.areaTick): in or out of it, gathers there, mined out, the way in.
	if wg and Own.isAreaGoal(wg) and Own.areaTick(wg, c, px, py) then hit = true end
	-- A step with several open field goals: the nearest may have changed.
	if guide and current and Own.nearPick[guide.steps[current]] then
		Own.nearMoved = false
		local groups, focus = stepGroups(current)
		Own.currentGoal(current, groups, focus)
		if Own.nearMoved then hit = true end
	end
	-- "While you're here": the nearest quick objective of a later step.
	if Own.hereTick(c, px, py) then hit = true end
	-- A via the arrow goes by (#4467): reached, passed or left behind.
	if Own.viaTick(c, px, py) then hit = true end
	if hit then requestUpdate() end
end

-- Whether step s has an arrival goal still open.
function Own.arrivalOpen(s)
	local goals = guide.steps[s].goals
	for g = 1, #goals do
		local goal = goals[g]
		if isArrivalGoal(goal) and goalApplies(goal) and not goalDone(s, g, goal) then return true end
	end
	return false
end

-- The current step waits on an arrival.
function Own.needsArrival()
	return guide ~= nil and current ~= nil and Own.arrivalOpen(current)
end

local function updateTicker()
	local was = loaded
	local need = false
	for i = 1, #tabs do
		use(tabs[i])
		if Own.needsArrival() then
			need = true
			break
		end
	end
	use(was or tabs[activeIndex])
	-- A gathering area as the waypoint: in or out of it, its gathers, mined out, the way in (Own.areaTick).
	if not need then need = Spots.waypointGoal() ~= nil or (waypoint ~= nil and waypoint.areaCand ~= nil) or (guide ~= nil and current ~= nil and Own.nearPick[guide.steps[current]] ~= nil) or (waypoint ~= nil and waypoint.via ~= nil) end
	-- A build of the While-here candidates queued for the next frame
	-- (Own.hereLater) counts as candidates: the poll starts with the
	-- evaluation, as when the build ran inside it, and runs that build first
	-- if it comes before it (Own.hereTick).
	if not need then need = Own.hereQueued or Own.hereAllN > 0 or Own.hereOnN > 0 or Own.hereFlyN > 0 or Own.hereGatherN > 0 or Own.hereVendorN > 0 or Own.hereTabN > 0 end
	if need and not ticker then
		ticker = ns.NewTicker(ARRIVAL_POLL, checkArrival)
	elseif not need and ticker then
		ticker:Cancel()
		ticker = nil
	end
end

-- A `die` goal (deathskip) is done on being back alive this close (yards) to
-- its Spirit Healer: the resurrection puts the player beside him. Back alive,
-- the goal (no arrival goal while dead) may arrive now.
Own.DIE_RADIUS = 40
function Own.backAlive()
	checkArrival()
	requestUpdate()
end
ns.RegisterEvent("PLAYER_ALIVE", Own.backAlive)
ns.RegisterEvent("PLAYER_UNGHOST", Own.backAlive)

---------------------------------------------------------------------------
-- Evaluation
---------------------------------------------------------------------------

local sigParts = {}

local function signature()
	local n = 0
	if current then
		-- A gate opening (level-up, turn-in) or arriving in another race's
		-- starting zone changes the view, not the step.
		n = n + 1
		sigParts[n] = Own.startGate(guide) and "gated" or Own.awayStart(guide) and "away" or "open"
		local goals = guide.steps[current].goals
		for g = 1, #goals do
			local goal = goals[g]
			local status, cur, max = goalStatus(current, g, goal, true)
			n = n + 1
			sigParts[n] = status
			n = n + 1
			sigParts[n] = cur and (cur .. "/" .. (max or "")) or "-"
			if goal.candidates then
				local c = chosen(goal)
				n = n + 1
				sigParts[n] = c and (tostring(c.npc) .. "@" .. c.map .. ":" .. c.x .. "," .. c.y) or "none"
			elseif goal.spots and Spots.chosen[goal] then
				-- The chosen spawn area moves the goal's position in the view.
				n = n + 1
				sigParts[n] = "spot" .. (Spots.index(goal) or 0)
			elseif goal.t == "accept" and goal.quest then
				-- Its line's notice (not in the log, not listed by its giver).
				n = n + 1
				sigParts[n] = Own.acceptNotice(current, g, goal, status) and "notice" or "-"
			end
			-- A material goal's counts, price and fetch place (Own.materialSig).
			if goal.t == "auction" or goal.gather then
				n = n + 1
				sigParts[n] = Own.materialSig(goal)
			end
		end
		local _, focus = stepGroups(current)
		n = n + 1
		sigParts[n] = "focus" .. tostring(focus)
		-- The along goals listed under the step (Engine.GetAlong): their progress updates the view.
		for _, s in ipairs(Own.marksOf().along) do
			if Own.alongListed(s) then
				for g, goal in ipairs(guide.steps[s].goals) do
					local status, cur, max = goalStatus(s, g, goal, true)
					n = n + 1
					sigParts[n] = "a" .. s .. ":" .. g .. ":" .. status .. ":" .. (cur and (cur .. "/" .. (max or "")) or "-")
				end
			end
		end
		-- The quests an update left behind the player (Engine.GetBehind).
		for _, b in ipairs(Engine.GetBehind()) do
			n = n + 1
			sigParts[n] = "b" .. b.quest .. ":" .. b.step .. ":" .. b.goal
		end
		-- The pinned quests' (Own.pinGoals): which lines are open, and their counts.
		for _, q in ipairs(Own.pinList()) do
			for _, e in ipairs(Own.pinGoals(q)) do
				local status, cur, max = goalStatus(e[1], e[2], e[3], true)
				n = n + 1
				sigParts[n] = "p" .. e[1] .. ":" .. e[2] .. ":" .. status .. ":" .. (cur and (cur .. "/" .. (max or "")) or "-")
			end
		end
	end
	for i = #sigParts, n + 1, -1 do sigParts[i] = nil end
	return table.concat(sigParts, ",")
end

-- How far from a `vendor nearest` candidate a merchant still stands in its
-- town, in yards: the compiler keeps one candidate per town of this radius
-- (forge-guide candidates.rs, HUB_YARDS).
Own.VENDOR_TOWN = 250

-- Whether the merchant window open now is a sell-and-repair stop for a
-- `vendor nearest` goal: the merchant repairs, and the player stands within
-- Own.VENDOR_TOWN yards of one of the goal's candidates. Menethil Harbor
-- has Murndan Derth and Brak Durnad side by side; the guide lists one, and
-- selling and repairing at the other is the same errand (#1400).
function Own.repairsInTown(goal)
	local C = Compat()
	if not C.CanMerchantRepair() then return false end
	local c, px, py = C.GetPlayerWorldPosition()
	if not c then return false end
	local r2 = Own.VENDOR_TOWN * Own.VENDOR_TOWN
	for _, cand in ipairs(goal.candidates) do
		local cc, cx, cy = goalWorld(cand)
		if cc == c and (cx - px) ^ 2 + (cy - py) ^ 2 <= r2 then return true end
	end
	return false
end

function Own.latchGoal(s, g, mark)
	if checked(s, g) then return false end
	manualFor(guide.id, true)[Own.key(s, g)] = mark or true
	return true
end

-- An NPC interaction while a step is current checks off its talk/train/
-- vendor goals (sethome: binding); while the player looks at another step,
-- the live step's too. Stored with the manual check-offs, so the result
-- survives the step moving on and a reload. Only that NPC counts: a goal
-- with candidates for one of them (a class trainer's for the character's
-- class), one naming its NPC for that NPC, `train class` for a trainer of
-- the character's class; a quest `talk` only on a line the client does not
-- list yet (Own.talkCounts); profession trains complete from the skill's max
-- rank instead. One exception: `vendor nearest` is a sell-and-repair stop,
-- so any merchant who repairs in one of its candidates' towns counts
-- (Own.repairsInTown, #1400); a `vendor` naming its NPC (a mount vendor)
-- stays that NPC's. A window still open when the step changes counts for
-- nothing in the new step: only what opens, or what the player does, while
-- it is current (Fitz: "clear signals from the game"). Returns true if
-- anything changed.
local function latch(kind, npc)
	if not (guide and current and player) then return false end
	local hit = false
	for pass = 1, 2 do
		local s = pass == 1 and current or computed
		if s and (pass == 1 or s ~= current) then
			local goals = guide.steps[s].goals
			for g = 1, #goals do
				local goal = goals[g]
				local ok = goal.t == kind and goalApplies(goal)
				if ok then
					if kind == "talk" then
						ok = goal.npc == npc and Own.talkCounts(goal)
					elseif kind == "sethome" then
						-- `sethome nearest` on any bind; a located one at its inn's
						-- innkeeper (Engine.IsSethomeInnkeeper).
						ok = not goal.location or Engine.IsSethomeInnkeeper(goal, npc)
					elseif kind == "train" and isProfessionTrain(goal) then
						ok = false
					elseif goal.candidates then
						ok = npc ~= nil and isCandidate(goal, npc) or kind == "vendor" and Own.repairsInTown(goal)
					elseif goal.npc then
						ok = goal.npc == npc
					elseif kind == "train" and goal.class then
						ok = Engine.IsClassTrainer(npc)
					end
				end
				if ok then hit = Own.latchGoal(s, g) or hit end
			end
		end
	end
	return hit
end

-- Like NPC latches, an acquisition can count in either the viewed or live
-- step of an open tab. The same goal and tab must be there at both ends of
-- the window. Only the check-off is saved, never the opening bag count.
function Own.visitFreshGoals(visit)
	if not player then return end
	for _, tab in ipairs(tabs) do
		if tab.guide.pack == "lookup" then
			use(tab)
			for pass = 1, 2 do
				local s = pass == 1 and current or computed
				local step = s and guide.steps[s]
				if step and (pass == 1 or s ~= current) and not isSkipped(s) and stepApplies(step) then
					for g, goal in ipairs(step.goals) do
						if Own.freshGoal(goal) and goalApplies(goal) and not checked(s, g) and not Own.goalSkipped(s, g) then
							visit(tab, s, g, goal)
						end
					end
				end
			end
		end
	end
	useActive()
end

-- A purchase counts at any merchant that sells the item (Own.noteMerchantGoods
-- marks it sold); a gift only from its giver.
function Own.startFreshWindow(kind, source)
	local items = {}
	Own.visitFreshGoals(function(tab, _, _, goal)
		if (kind == "vendor" and goal.t == "buy")
			or (kind == "talk" and goal.t == "collect" and goal.npc == source)
			or (kind == "loot" and goal.t == "collect" and not goal.npc)
			or (kind == "craft" and goal.t == "craft" and goal.spell == source) then
			items[goal] = { tab = tab, count = Compat().GetItemCount(goal.item), sold = kind ~= "vendor" or nil }
		end
	end)
	return next(items) and items or nil
end

-- The merchant's list can fill in after MERCHANT_SHOW (MERCHANT_UPDATE), so it
-- is read again while the window is open; an item once listed stays sold.
function Own.noteMerchantGoods(items)
	if not (items and GetMerchantNumItems and GetMerchantItemID) then return end
	local listed = {}
	for i = 1, GetMerchantNumItems() or 0 do
		local id = GetMerchantItemID(i)
		if id then listed[id] = true end
	end
	for goal, entry in pairs(items) do
		if listed[goal.item] then entry.sold = true end
	end
end

function Own.checkFreshWindow(items, pendingCast)
	if not items or not next(items) then return end
	local hit = false
	Own.visitFreshGoals(function(tab, s, g, goal)
		local entry = items[goal]
		if entry and entry.tab == tab and entry.sold
			and (entry.rose or Compat().GetItemCount(goal.item) > entry.count) then
			if pendingCast then
				entry.rose = true
			else
				hit = Own.latchGoal(s, g, "acquired") or hit
				items[goal] = nil
			end
		end
	end)
	if hit then requestUpdate() end
end

-- A hand-in the client never flags completed (a repeatable quest, and every
-- `turnin ... direct` is one in practice) is stored like the latches above, so
-- it stays done after a /reload. The quest's own goal in the live step, and in
-- the step in view when the player looks elsewhere: one hand-in checks off one
-- goal, so a guide that repeats the same quest keeps its later steps open. A
-- repeatable taken from the log (compiled `repeatable`, #3334: Zorbin's
-- Ultra-Shrinker quests) handed in ahead of its step stores the next turn-in
-- of it from the live step on, the round the player was on.
function Own.latchTurnin(questID)
	if not (guide and questID) then return false end
	local hit, found = false, false
	for pass = 1, 2 do
		local s = pass == 1 and current or computed
		if s and (pass == 1 or s ~= current) then
			for g, goal in ipairs(guide.steps[s].goals) do
				if goal.t == "turnin" and (goal.direct or goal.repeatable) and goal.quest == questID and goalApplies(goal) then
					found = true
					local m = manualFor(guide.id, true)
					local key = s .. ":" .. g
					if not m[key] then
						m[key] = true
						hit = true
					end
				end
			end
		end
	end
	local ahead = not found and computed and layoutOf(guide).turnins[questID]
	for _, e in ipairs(ahead or NONE) do
		if e.s >= computed and e.goal.repeatable and stepApplies(e.step) and not isSkipped(e.s) and goalApplies(e.goal) then
			local m = manualFor(guide.id, true)
			if not m[e.key] then
				m[e.key] = true
				hit = true
				break
			end
		end
	end
	if current and logReady then
		for s = current, #guide.steps do
			if Own.holdOnQuest(s, questID) then hit = true end
		end
	end
	return hit
end

-- A repeatable quest's round (#3334): its accept and work at step s are done
-- once the next turn-in of it (compiled `repeatable`) from s on is stored as
-- handed in (Own.latchTurnin). The client never flags the quest completed,
-- so after a /reload the accept would read as not taken and send the route
-- back to the giver; a guide that repeats the quest (a reputation guide's
-- rounds) keeps each later round to its own hand-in.
function Own.roundHanded(s, q)
	local list = layoutOf(guide).turnins[q]
	if not list then return false end
	for i = 1, #list do
		local e = list[i]
		if e.s >= s and e.goal.repeatable and goalApplies(e.goal) then
			local m = manualFor(guide.id)
			return (m ~= nil and m[e.key] ~= nil) or Own.rewardCollected(e.s, e.goal)
		end
	end
	return false
end

-- Whether repeatable turn-in goal of step s hands over an item that a later
-- `collect <item> quest Q.O` of its step, for another quest, counts: that
-- objective fulfilled, or its quest done, is the round's reward delivered,
-- so the round was handed in. Read from the game alone (objectiveState), never
-- from a tick on the collect: a tick never stands for an accept (#739), and
-- no goalDone, so steps that hand rewards to each other cannot loop. Not
-- while the quest is in the log again: that round is still to do. A collect
-- for its own quest never counts: one hand-in this session makes that quest
-- read done (questDone) for every later round. For a
-- repeatable with no stored hand-in (for example handed in while this guide
-- was not open), since the client never flags a repeatable completed
-- (Bailor's Ore Shipment's Refined Ore for The Test of Righteousness, #5197).
function Own.rewardCollected(s, goal)
	local items = goal.rewards and goal.rewards.items
	if not items or Compat().IsOnQuest(goal.quest) then return false end
	local goals, after = guide.steps[s].goals, false
	for j = 1, #goals do
		local later = goals[j]
		if after and later.t == "collect" and later.quest and later.quest ~= goal.quest and goalApplies(later) then
			for _, r in ipairs(items) do
				if r.item == later.item and objectiveState(later) then return true end
			end
		end
		if later == goal then after = true end
	end
	return false
end

-- A step the route has not passed, shown only while quest q is in the log or
-- ready (`when onquest q`, `when complete q`), that hands q in and has more to
-- do after it: Moktar Krin's step hands in The Swarm Grows' second part and
-- takes the third (#2610, #2888). The hand-in ends `onquest q`, and the step
-- would be passed with the rest of it still to do: at the step itself, or
-- handed in on the way before the route got there (While you're here, a
-- stop at the NPC). Once this guide sees that hand-in, the step's `when` is
-- stored as held (CharState().when, as Own.latchWhen stores a passed step's),
-- when the rest of its `when` holds now. A quest handed in before (another
-- guide, an earlier route) stores nothing: the step never applies for that
-- character, as before, and the route does not send them back to it.
-- -> whether stored.
function Own.holdOnQuest(s, q)
	local step = guide.steps[s]
	if not (step.when and Guides.Matches(step.only, player)) then return false end
	local state = ns.CharState()
	local held, skipped = state.when[guide.id], state.skipped[guide.id]
	if (held and held[s]) or (skipped and skipped[s]) then return false end
	local named = false
	for _, p in ipairs(step.when) do
		local mine = false
		if (p.k == "onquest" or p.k == "complete") and not p.neg then
			for _, x in ipairs(type(p.q) == "table" and p.q or { p.q }) do
				if x == q then mine = true end
			end
		end
		if mine then
			named = true
		elseif Own.predicateFails(step, p) then
			return false
		end
	end
	if not named then return false end
	local after, more = false, false
	for g, goal in ipairs(step.goals) do
		if goalApplies(goal) then
			if goal.t == "turnin" and goal.quest == q then
				after = true
			elseif after and goal.t ~= "note" and not goalDone(s, g, goal) then
				more = true
			end
		end
	end
	if not more then return false end
	if not held then
		held = {}
		state.when[guide.id] = held
	end
	held[s] = true
	return true
end

-- Tick successful casts and summons while their goal is open.
function Own.latchCast(spellID)
	if not (guide and spellID) then return false end
	local hit = false
	local function tick(s)
		local goals = guide.steps[s].goals
		for g, goal in ipairs(goals) do
			local result = goals[g + 1]
			local summoned = goal.t == "use" and goal.quest and result and result.t == "collect"
				and result.quest == goal.quest and result.oi == goal.oi
				and result.fromKind == "object" and (result.count or 1) == 1
				and Compat().GetItemSpellID(goal.item) == spellID and Compat().IsOnQuest(goal.quest)
				and not Own.goalSkipped(s, g) and not goalDone(s, g, goal)
			-- A use whose objective ticks only at the quest's placed `complete`
			-- line right after it (#4568: Winna's Kitten Carrier frees the kitten
			-- at the Jadefire moonwell; Corrupted Sabers' one objective ticks once
			-- the Corrupted Saber is clicked beside Winna Hazzard): the cast is all
			-- the use asks, and the arrow moves on to the `complete`.
			local handedOn = not summoned and goal.t == "use" and goal.quest and result and result.t == "complete"
				and result.quest == goal.quest and result.map ~= nil
				and Compat().GetItemSpellID(goal.item) == spellID and Compat().IsOnQuest(goal.quest)
				and not Own.goalSkipped(s, g) and not goalDone(s, g, goal)
			if goalApplies(goal) and ((goal.t == "cast" and goal.spell == spellID) or summoned or handedOn) then
				local m = manualFor(guide.id, true)
				local key = s .. ":" .. g
				if not m[key] then
					m[key] = (summoned or handedOn) and ("item-cast:" .. goal.quest) or true
					hit = true
				end
			elseif goal.t == "use" and not goal.quest and goal.item and goalApplies(goal) and Compat().GetItemSpellID(goal.item) == spellID then
				-- A use whose work a later goal counts per use (Own.useFeed):
				-- held from this cast until that count goes up (#2666).
				local j, feed = Own.useFeed(s, g)
				if j then
					local _, cur = goalDone(s, j, feed)
					Own.useHeld[guide.id .. ":" .. s .. ":" .. g] = { n = cur or 0, at = GetTime() }
					hit = true
				end
			end
		end
	end
	if current then tick(current) end
	if computed and computed ~= current then tick(computed) end
	for _, s in ipairs(Own.marksOf().along) do
		if s ~= current and s ~= computed and Own.alongListed(s) then tick(s) end
	end
	return hit
end

local lastEval = -math.huge
local pendingCompleted = {} -- background tabs' GUIDE_COMPLETED, fired once the active tab is loaded again
local pendingChoices = {} -- ROUTE_CHOICE from-guide ids, fired at the end of the evaluation

---------------------------------------------------------------------------
-- Route choice: a guide whose `next` names several guides (`nextChoices`)
-- lets the player choose where to level next. At completion the Engine
-- continues with the remembered choice (CharState().routes[fromId]), the only
-- option that fits the character, or, with behavior.routeChoice =
-- "recommended", the recommended one; otherwise the finished guide stays in
-- its tab and ROUTE_CHOICE(fromId) asks the UI. Recommended: an option the
-- character has not outlevelled, then the quickest to reach from where they
-- stand (1-minute bands), then the author's order. An option with `when`
-- (`nextWhen`) is offered only while it holds (Own.optionHolds): with one
-- option left the Engine continues to it, with none the guide ends there.
-- An experimental offer (Guides.ExperimentalOffer: one of Polestar's
-- experimental guides) is offered beside the others, from the experimental
-- index while its pack is off (Guides.Experimental), but never recommended
-- and never taken by itself: only once the player chose it (Own.offerTaken).
-- Beside a single other option the choice is still asked; with no other
-- option it is not offered, and the guide ends there as without it.
---------------------------------------------------------------------------

local ROUTE_TIE = 60 -- seconds of travel that count as a tie
Own.NO_EXP = {} -- the route facts of an experimental offer the index lacks: none

local function routesTable()
	local s = ns.CharState()
	if type(s.routes) ~= "table" then s.routes = {} end
	return s.routes
end

-- The options of `from` that fit the character and are offered now (their
-- `when`, if any, holds), in the author's order:
-- { guide = g, outleveled = bool, exp = index entry | nil, stub = bool }.
-- `exp`: an experimental offer, its route's facts from the experimental
-- index (levels to `topLevel`, `quests`, `start`, `focus`, `joins`), whether
-- its pack is in or not; `stub`: its guide is not in, so `guide` is the index
-- entry itself (offered only while its pack can bring it in).
local function routeOptions(from)
	local list = {}
	if not (from and from.nextChoices) then return list end
	if not player then refreshPlayer() end
	local level = player.level or 1
	for _, id in ipairs(from.nextChoices) do
		-- An offer the index lacks still counts as one: never recommended.
		local g, exp = Guides.Get(id), Guides.ExperimentalOffer(from, id) and (Guides.Experimental(id) or Own.NO_EXP) or nil
		local stub = g == nil and exp ~= nil and Guides.ExperimentalLoadable(id)
		if stub then g = exp end
		if g and Guides.GuideMatches(g, player) and Own.optionHolds(from, id) then
			local top = exp and exp.topLevel or select(2, Guides.Levels(g, player.faction))
			list[#list + 1] = { guide = g, outleveled = (top ~= nil and level >= top), exp = exp, stub = stub }
		end
	end
	return list
end

-- Fills each option's `seconds` (travel from the player to the guide's start,
-- or nil) and returns the recommended option: never an experimental offer
-- (nil when there is no other).
local function rankRoutes(options)
	local here = ns.PlayerPoint()
	local best, k1, k2
	for _, o in ipairs(options) do
		local start = here and (o.exp and o.exp.start or Guides.Start(o.guide))
		o.seconds = start and ns.TravelCost(here, start) or nil
		local a = o.outleveled and 1 or 0
		local b = o.seconds and math.floor(o.seconds / ROUTE_TIE) or math.huge
		if not o.exp and (not best or a < k1 or (a == k1 and b < k2)) then best, k1, k2 = o, a, b end
	end
	return best
end

-- How many of `options` (routeOptions) the route may take without the
-- player's choice: every one but the experimental offers.
function Own.plainOptions(options)
	local n = 0
	for _, o in ipairs(options) do
		if not o.exp then n = n + 1 end
	end
	return n
end

-- Quest work done in guide g: its accepts and turn-ins of quests the
-- character has done or holds.
function Own.doneIn(g)
	local C, done = Compat(), 0
	for _, step in ipairs(g.steps) do
		for _, goal in ipairs(step.goals) do
			if (goal.t == "accept" or goal.t == "turnin") and goal.quest and (questDone(goal.quest) or C.IsOnQuest(goal.quest)) then done = done + 1 end
		end
	end
	return done
end

-- Whether every quest of guide g this character can take is turned in (its
-- accepts, turn-ins and completes, optional ones aside), nil for a guide
-- without quests. The picker's check: a guide the catch-up passed with grey
-- quests never done is not done.
function Own.allQuestsDone(g)
	local any = false
	for _, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) then
			for _, goal in ipairs(step.goals) do
				local t = goal.t
				if goal.quest and (t == "accept" or t == "turnin" or t == "complete") and not goal.optional and not goal.either
					and Guides.Matches(goal.only, player) then
					any = true
					if not questDone(goal.quest) then return false end
				end
			end
		end
	end
	if any then return true end
	return nil
end

-- The guide to start with, with no guide open (the login's pick, the guide
-- window's and the welcome's Start guide): with the catch-up, the race's
-- first guide when the character did quests in it, so placement goes
-- through the guides from there to where they are, for them to see; else
-- the guide for their level (Guides.Suggest).
function Engine.StartingGuide()
	if not player then refreshPlayer() end
	local first = ns.Get("behavior.skipGrey") and Guides.FirstGuide()
	local g = first and Guides.Get(first)
	if g and Own.doneIn(g) > 0 then return first end
	return Guides.Suggest()
end

-- Start guide (the guide window with no guide, the welcome): opens
-- Engine.StartingGuide() in a new tab, for the catch-up to go through the
-- guides from there to where the character is, finished ones included. The
-- tab's index, or nil.
function Engine.StartGuide()
	local id = Engine.StartingGuide()
	if not id then return nil end
	return Engine.OpenTab(id, true, true)
end

-- The route a catch-up takes where a guide passed whole offers several: the
-- option with the most quest work done (Own.doneIn), the recommended one
-- among equals; never an experimental offer the player has not taken
-- (routeNext answers a taken one first).
function Own.likeliestRoute(from)
	local best, bestDone = {}, -1
	for _, o in ipairs(routeOptions(from)) do
		if not o.exp then
			local done = Own.doneIn(o.guide)
			if done > bestDone then best, bestDone = { o }, done elseif done == bestDone then best[#best + 1] = o end
		end
	end
	if #best == 0 then return nil end
	return #best == 1 and best[1].guide.id or rankRoutes(best).guide.id
end

-- The guide to continue with after `from` (or nil), and whether the player
-- has to choose it first. The remembered choice wins while it is offered (an
-- experimental offer once its guide is in); an experimental offer is never
-- the one option taken nor the recommended one, and is asked about only
-- beside another option.
local function routeNext(from)
	if not from.nextChoices then return from.next, false end
	local options = routeOptions(from)
	local remembered = routesTable()[from.id]
	for _, o in ipairs(options) do
		if o.guide.id == remembered and not o.stub then return remembered, false end
	end
	if Own.plainOptions(options) == 0 then return nil, false end
	if #options == 1 then return options[1].guide.id, false end
	if ns.Get("behavior.routeChoice") == "recommended" then return rankRoutes(options).guide.id, false end
	return nil, true
end

-- The route choice that offered `id`, to offer again: a guide the character
-- fits whose choice has 2+ options for them (one not an experimental
-- offer), or nil.
local function choiceOffering(id)
	if not player then refreshPlayer() end
	for _, from in ipairs(Guides.OfferedBy(id)) do
		if Guides.GuideMatches(from, player) then
			local options = routeOptions(from)
			if #options >= 2 and Own.plainOptions(options) > 0 then return from end
		end
	end
	return nil
end

---------------------------------------------------------------------------
-- Class training reminder: Core/ClassTrainers.lua registers every known class
-- trainer; opening one of the character's class stores the level
-- (CharState().classTrainLevel). With behavior.trainReminder "2" (default)
-- or "1", TRAIN_DUE(level, trainer) fires once per level when that many
-- levels have passed (with "2", on even levels, when classes learn spells),
-- unless the active guide trains the class within its next few steps. A
-- character first seen without a stored level counts as trained.
---------------------------------------------------------------------------

-- A pseudo goal, so pickFor ranks them as a `train class` goal (its outgrown trainers last, #2477).
local classTrainers = { t = "train", class = true, candidates = {} }
local trainerClasses = {} -- npc -> { [classFile] = true }, every class trainer
Own.TRAIN_LOOKAHEAD = 4 -- applicable steps, from the current one

function ns.RegisterClassTrainers(list)
	if type(list) ~= "table" then return end
	local c = classTrainers.candidates
	for _, t in ipairs(list) do
		if type(t) == "table" and type(t.npc) == "number" and type(t.map) == "number" and type(t.x) == "number"
			and type(t.y) == "number" and type(t.classes) == "table" then
			c[#c + 1] = t
		end
	end
	picks[classTrainers] = nil
end

-- Every class trainer's npc id by class ({ WARRIOR = { 914, ... } }), not only
-- the reminder's one per town: what Engine.IsClassTrainer answers from.
function ns.RegisterClassTrainerIds(byClass)
	if type(byClass) ~= "table" then return end
	for cls, ids in pairs(byClass) do
		if type(cls) == "string" and type(ids) == "table" then
			for _, id in ipairs(ids) do
				if type(id) == "number" then
					trainerClasses[id] = trainerClasses[id] or {}
					trainerClasses[id][cls] = true
				end
			end
		end
	end
end

-- The class trainers whose training stops short of the level cap, with the
-- highest level each teaches ({ [911] = 6, ... }: the starting areas'), from
-- Core/ClassTrainers.lua: pickFor puts the ones the character has outgrown
-- last (#2477).
function ns.RegisterClassTrainerTops(tops)
	if type(tops) ~= "table" then return end
	for npc, top in pairs(tops) do
		if type(npc) == "number" and type(top) == "number" then Own.trainerTop[npc] = top end
	end
	contextGen = contextGen + 1 -- every goal's pick, class trainers' or a `train class` goal's, again
end

-- Where the guide goes next: the first open goal with coordinates of each of
-- the next ROUTE_STEPS applicable steps from the live step (not the one on
-- screen), in order.
-- (On Own: the main chunk is at 200 locals.)
Own.ROUTE_STEPS = 8
Own.ROUTE_TIE = 15 -- seconds of detour that count as no difference
function Own.routePoints()
	local pts = {}
	local from = computed or current
	if not (guide and from) then return pts end
	local seen = 0
	for s = from, #guide.steps do
		local step = guide.steps[s]
		if stepApplies(step) then
			for g, goal in ipairs(step.goals) do
				if goalApplies(goal) and goal.map and goal.x and goal.y and not goalDone(s, g, goal) then
					pts[#pts + 1] = { map = goal.map, x = goal.x, y = goal.y, f = goal.f }
					break
				end
			end
			seen = seen + 1
			if seen >= Own.ROUTE_STEPS then break end
		end
	end
	return pts
end

-- Seconds added to walking from `here` through `pts` by a stop at `t`, by
-- `cost` (a travel function), on the cheapest leg to leave and rejoin the
-- route at; and that leg's end index. Nil when no leg can be measured.
function Own.routeDetour(here, pts, t, cost)
	local best, at_, a = nil, nil, here
	for i, b in ipairs(pts) do
		local ab, at, tb = cost(a, b), cost(a, t), cost(t, b)
		if ab and at and tb and (not best or at + tb - ab < best) then best, at_ = at + tb - ab, i end
		a = b
	end
	return best, at_
end

-- The trainer of the best pickFor tier (continent, zone level) among `list`
-- (nearest first) that costs the least detour on the guide's next steps; a
-- trainer within ROUTE_TIE of a nearer one loses to it. Straight lines pick
-- the Own.ROUTE_PLANNED likeliest, then the route planner prices each one's
-- best leg, so a trainer on the far side of a mountain does not win by
-- being close as the crow flies. Nil when the guide has no route ahead of
-- the player to measure against.
Own.ROUTE_PLANNED = 4
function Own.trainerOnRoute(list, tier)
	local here = ns.PlayerPoint()
	local pts = here and Own.routePoints()
	if not pts or #pts == 0 then return nil end
	local rough = {}
	for order, c in ipairs(list) do
		if tier[c] == tier[list[1]] then
			local d, leg = Own.routeDetour(here, pts, c, ns.DirectTravelCost)
			if d then rough[#rough + 1] = { c = c, d = d, leg = leg, order = order } end
		end
	end
	table.sort(rough, function(x, y)
		if x.d ~= y.d then return x.d < y.d end
		return x.order < y.order
	end)
	local best, bestCost
	for k = 1, math.min(Own.ROUTE_PLANNED, #rough) do
		local r = rough[k]
		local from = r.leg == 1 and here or pts[r.leg - 1]
		local to = pts[r.leg]
		local ab, at, tb = ns.TravelCost(from, to), ns.TravelCost(from, r.c), ns.TravelCost(r.c, to)
		r.cost = ab and at and tb and at + tb - ab or r.d
	end
	local planned = {}
	for k = 1, math.min(Own.ROUTE_PLANNED, #rough) do planned[#planned + 1] = rough[k] end
	table.sort(planned, function(x, y) return x.order < y.order end)
	for _, r in ipairs(planned) do
		if not best or r.cost < bestCost - Own.ROUTE_TIE then best, bestCost = r.c, r.cost end
	end
	return best
end

-- trainerOnRoute prices up to ROUTE_PLANNED trainers with three route plans
-- each (15 ms on a 0.4.1 Thousand Needles step), and the guide window's
-- training banner asks for it on every repaint: after every kill and loot
-- while training is due, and after every zone change (its relayout, #3451:
-- a step change's frame). Its answer is kept per zone (the player's map) for
-- the guide: walking about, coming back to a zone, the steps of the way and
-- a trainer window plan nothing. It is priced again only when the character
-- reaches another training level (class trainers teach on even levels:
-- trainLevel) or learns a flight (a flight map closed with more flight
-- masters known), which is what can change the answer. On a flight nobody
-- can act on the answer: the pick of the zone the player left stands,
-- whatever the zones flown over; so while Polestar is hidden.
function Own.trainLevel(level) return level and level - level % 2 end
function Own.knownFlights()
	local Nav, n = ns.Nav, 0
	for _ in pairs(Nav and Nav.GetKnownTaxiNodes and Nav.GetKnownTaxiNodes() or {}) do n = n + 1 end
	return n
end
Own.trainPicks = false
function Own.trainerOnRouteKept(list, tier)
	local here = ns.PlayerPoint()
	local map = here and here.map
	local level = Own.trainLevel(player and player.level)
	local k = Own.trainPicks
	-- Polestar hidden (#4841): nobody sees the answer either; the last one stands until it shows again.
	if k and k.last ~= nil and ns.Hidden() then return k.last or nil end
	if not (k and k.guide == guide and k.level == level) then
		k = { guide = guide, level = level, flights = Own.knownFlights(), byMap = {} }
		Own.trainPicks = k
	end
	if Compat().IsOnTaxi() and k.last ~= nil then return k.last or nil end
	local hit = map and k.byMap[map]
	if hit == nil then
		hit = Own.trainerOnRoute(list, tier) or false
		if map then k.byMap[map] = hit end
	end
	k.last = hit
	return hit or nil
end
ns.RegisterEvent("TAXIMAP_CLOSED", function()
	local k = Own.trainPicks
	if k and Own.knownFlights() ~= k.flights then Own.trainPicks = false end
end)

-- The best class trainer for the character from where they stand, or nil;
-- its npcName in the client's language where Names has it. `onRoute`: the one
-- that costs the least detour on the guide's route instead, when it has one.
function Engine.NearestClassTrainer(onRoute)
	if #classTrainers.candidates == 0 then return nil end
	if not player then refreshPlayer() end
	local p = pickFor(classTrainers)
	local t = p.list[p.i]
	if onRoute and t then t = Own.trainerOnRouteKept(p.list, p.tier) or t end
	if t then
		t.npcEnglish = t.npcEnglish or t.npcName
		t.npcName = ns.Names.Npc(t.npc) or t.npcEnglish
	end
	return t
end

-- Whether `npc` is a class trainer of the character's class.
function Engine.IsClassTrainer(npc)
	local classes = npc and trainerClasses[npc]
	if not classes then return false end
	if not player then refreshPlayer() end
	return classes[player.class] == true
end

-- The active guide's next class training stop from the live step, whichever
-- step is on screen: its place among the applicable steps (the live step is
-- 1) and the step's title. A `train` goal that already reads done (trained
-- there, or ticked) is no stop. False when the guide trains the class nowhere
-- ahead; nil with no guide.
function Engine.GuideTrainStop()
	local from = computed or current
	if not (guide and from) then return nil end
	local seen = 0
	for s = from, #guide.steps do
		local step = guide.steps[s]
		if stepApplies(step) then
			seen = seen + 1
			for g, goal in ipairs(step.goals) do
				if goal.t == "train" and goalApplies(goal) and (goal.class or (goal.npc and trainerClasses[goal.npc]))
					and not goalDone(s, g, goal) then
					return seen, step.title
				end
			end
		end
	end
	return false
end

-- The class training stop of the guide the player levels by: the active
-- guide's (Engine.GuideTrainStop), or, while the active tab is no leveling
-- guide (a Lookup zone guide, a dungeon's) and has none, the first leveling
-- tab's, from that tab's live step (#2843: a Warlock in Darkshore on
-- Stormwind's Lookup guide, the Ashenvale guide training him in Ironforge
-- after the Wetlands). -> steps, title as Engine.GuideTrainStop
function Own.routeTrainStop()
	local steps, title = Engine.GuideTrainStop()
	local was = loaded
	if steps or not guide or Own.leveling(guide) then return steps, title end
	for i = 1, #tabs do
		local t = tabs[i]
		if i ~= activeIndex and t.guide and Own.leveling(t.guide) then
			use(t)
			local ok, s, ti = pcall(Engine.GuideTrainStop)
			use(was or tabs[activeIndex])
			if ok and s then return s, ti end
		end
	end
	return steps, title
end

-- Where to train now, the one answer the training reminder banner and the
-- level-up spell card both give: the guide's own class training stop
-- wherever it is ahead (Own.routeTrainStop: the guide takes the player
-- there, so no other trainer is named; #2843, Fitz: the reminder skips the
-- nearest trainer when the guide has its own trainer stop coming up), else
-- the class trainer the travel planner ranks best on the guide's way
-- (NearestClassTrainer(true)). Before, the banner named the planner's pick
-- with the guide's stop ahead: Jen'shan in the Valley of Trials to a Tauren
-- at the Crossroads whose guide trains in Orgrimmar, the walk priced
-- straight across the river canyon; Strahad Farsan in Ratchet to a Gnome
-- Warlock in Darkshore whose guide trains him in Ironforge.
--   -> { steps, title, guide = true } | { steps (false: none ahead, nil: no
--      guide), title, trainer (nil: none known) }
function Engine.TrainingAdvice()
	local steps, title = Own.routeTrainStop()
	if type(steps) == "number" then
		return { steps = steps, title = title, guide = true }
	end
	return { steps = steps, title = title, trainer = Engine.NearestClassTrainer(true) }
end

-- The active guide sends the character to their class trainer soon: within
-- TRAIN_LOOKAHEAD steps of the live step.
function Own.guideTrainsSoon()
	local n = Engine.GuideTrainStop()
	return n and n <= Own.TRAIN_LOOKAHEAD or false
end

-- (Own.trainChecked: the level last checked this session)
local function checkTrainDue()
	local mode = ns.Get("behavior.trainReminder")
	local every = (mode == "1" and 1) or (mode == "2" and 2) or nil
	local level = player and player.level
	if not (every and level) or Own.trainChecked == level then return end
	Own.trainChecked = level
	local s = ns.CharState()
	local last = tonumber(s.classTrainLevel)
	if not last or last > level then
		s.classTrainLevel = level
		return
	end
	if level - last < every or (every == 2 and level % 2 == 1) or tonumber(s.trainDueShown) == level then return end
	if Own.guideTrainsSoon() then return end
	local t = Engine.NearestClassTrainer(true)
	if not t then return end
	s.trainDueShown = level
	ns.Fire("TRAIN_DUE", level, t)
end

-- A trainer window of the character's class: the reminder's level
-- (classTrainLevel, also set on first sight). classTrainVisit, which `train
-- class` trusts, is set only when that trainer taught a spell
-- (Own.trainerLearned) or listed none to learn (Own.trainerChecked).
local function noteClassTrainer(npc)
	if not Engine.IsClassTrainer(npc) then return end
	refreshPlayer()
	local s = ns.CharState()
	s.classTrainLevel = player.level or 1
	ns.Fire("CLASS_TRAINED", s.classTrainLevel)
end

-- `train class` has nothing to teach: the character's class trainer taught
-- a spell (Own.trainerLearned) or listed none left (Own.trainerChecked) at this level or at
-- the even level below an odd one (class trainers teach on even levels
-- only). Latched once the route moves past (latchable), so the next level
-- does not send the player back.
function Own.nothingToTrain()
	local visit, level = tonumber(ns.CharState().classTrainVisit), player and player.level
	return visit ~= nil and level ~= nil and visit <= level and level - visit <= level % 2
end

-- Fresh step state for a new guide in the loaded tab.
local function resetLoaded(id, auto)
	-- Opened by the player: finished or passed whole earlier this session, it
	-- may finish and chain again.
	if not auto then completedFired[id] = nil end
	if not Engine.TabIds()[id] then Own.withFeeders(id, true) end
	guide = Guides.Get(id)
	current, computed, pin, pinDone, aim, lastSig, passedUpTo = nil, nil, nil, nil, nil, nil, 0
	Own.skipQueue[id] = nil
	autoChain, sawIncomplete, placing = auto and true or false, false, GetTime() + PLACE_SECONDS
	Own.opened[id] = true
	Own.endOpen[id], Own.lastOpen[id], Own.leftTold[id] = nil, nil, nil -- seen afresh once placed (Own.noteEnd)
	tabsDirty = true
end

-- Guide `id` into tab `index` in place of its guide, which goes to the
-- closed tabs (Own.rememberClosed); `id` starts afresh (resetLoaded), at
-- the step the player was looking at if they closed it before
-- (Own.takeClosed). Leaves that tab loaded.
function Own.replaceTab(index, id, auto)
	use(tabs[index])
	sync()
	Own.rememberClosed(guide.id, index)
	resetLoaded(id, auto)
	pin, pinDone = Own.takeClosed(id)
end

-- Notices of quests passed over, per guide, until the player is on the live
-- step: { from = the first step passed, skips = { { quest, title, reason,
-- text }, ... }, seen = { [quest] = true } }.
Own.skipQueue = {}

-- Queue the unavailable quests of step s the route just moved past: its
-- blocking goals that apply, not done, unavailable (once per quest). A step
-- the player skipped, or one not for the character, says nothing. A quest's
-- item speaks for the quest it follows (Own.availabilityQuest, #1724);
-- a goal with neither says nothing.
-- An accept waiting for the character's level in a leveling guide says what
-- happens to it (Own.waitText).
function Own.queueSkips(s)
	local step = guide.steps[s]
	if not step or isSkipped(s) or not stepApplies(step) then return end
	local q = Own.skipQueue[guide.id]
	for g, goal in ipairs(step.goals) do
		local u = blocks(goal) and goalApplies(goal) and unavailableFor(goal)
		local a = u and (goal.quest and goal or Own.availabilityQuest(goal))
		local quest = a and a.quest
		if quest and not (q and q.seen[quest]) and not goalDone(s, g, goal) then
			if not q then
				q = { from = s, skips = {}, seen = {} }
				Own.skipQueue[guide.id] = q
			end
			q.seen[quest] = true
			local text = u.reason == "level" and goal.t == "accept" and Own.waitText(s, u.accept) or unavailableText(u)
			q.skips[#q.skips + 1] = { quest = quest, title = questTitle(a), reason = u.reason, text = text }
		end
	end
end

-- An accept of step s waiting for its level (Own.waitList): the level, and
-- that the guide comes back for it then (the level-up brings the route back
-- to its step), or that a later guide takes it: when the rest of the guide
-- pays too little XP to reach that level (Levels.ForGuide from step s on; the
-- Codex off: when no work for the character follows s), and always for an
-- accept carried in from an earlier guide (Own.carryPassed). nil outside a
-- leveling guide, or for an optional accept.
function Own.waitText(s, a)
	if not Own.leveling(guide) or a.optional then return nil end
	local lvl = tonumber(a.minLevel) or 0
	local back = false
	if not guide.steps[s].feeder then
		local run = ns.Levels and ns.Levels.ForGuide and ns.Levels.ForGuide(guide.id, nil, s + 1)
		if run and run.to then back = run.to.level >= lvl else back = Own.lastWork(s) ~= nil end
	end
	if back then return L["Requires level %d: the guide comes back for it then"]:format(lvl) end
	return L["Requires level %d: kept for a later guide"]:format(lvl)
end

-- Group quests (`when group`) the route passed because the player's answer
-- is "skip" are said like the quests passed as unavailable, never silently
-- (#1547: a player who had set group quests to skip saw The Broodmother's
-- four steps go by with nothing said). The steps from `from` (the old live
-- step) up to `to` whose `when` fails on its group predicate (whether or not
-- latchPassed has stored them skipped already: it has, by now): each quest
-- once per guide for the session (Own.groupSaid). Not one the player just
-- answered at the guide window's question (Own.groupAsked), nor one done,
-- skipped or not open (Own.groupOpen: the route passes it whatever the
-- answer). The text says where the answer came from: one quest's (Discovery,
-- Group quests) or every group quest's (Options).
Own.groupAsked, Own.groupSaid = {}, {}
function Own.queueGroupSkips(from, to)
	local steps = guide.steps
	local said = Own.groupSaid[guide.id] or {}
	Own.groupSaid[guide.id] = said
	local last = math.min(to or #steps + 1, #steps + 1) - 1
	for s = from, last do
		local step = steps[s]
		local p = step and not step.along and Guides.Matches(step.only, player) and Own.whenFails(step)
		local q = p and p.k == "group" and not p.neg and p.q
		if q and not said[q] and not Own.groupAsked[q] and Own.groupAnswer(q) == "skip" and Own.groupOpen(step, q) then
			said[q] = true
			local queue = Own.skipQueue[guide.id]
			if not queue then
				queue = { from = s, skips = {}, seen = {} }
				Own.skipQueue[guide.id] = queue
			end
			if not queue.seen[q] then
				queue.seen[q] = true
				local one = ns.CharState().groupQuests[q] == "skip"
				queue.skips[#queue.skips + 1] = { quest = q, title = titleOfQuest(q), reason = "group",
					text = one and L["Group quest you chose to skip (Discovery, Group quests)"] or L["Group quest: Settings, Automation, Group quests skips them all"] }
			end
		end
	end
end

-- The live step went back from `to` to `from`: hold it at `to` for every
-- accept in between whose quest left the log (not done, not skipped), and
-- ask (Engine.LostQuestion). A held quest back in the log, done or skipped
-- is forgotten first. With behavior.lostQuests "back" or "skip" (#1365) the
-- answer is given at once instead, as Engine.AnswerLost gives it: "back"
-- holds nothing, so the route goes back to the giver; "skip" skips the
-- quest and what follows. Either is said in chat (Own.lostSaid, flushed by
-- evaluate). True if a quest is newly held or skipped.
Own.lostSaid = {} -- { { quest, title, answer }, ... }
function Own.holdLost(from, to)
	local st, C = ns.CharState(), Compat()
	local answer = ns.Get("behavior.lostQuests")
	local mine = st.lostQuests and st.lostQuests[guide.id]
	local held = false
	for s = from, to - 1 do
		local step = guide.steps[s]
		if stepApplies(step) and not isSkipped(s) then
			for g, goal in ipairs(step.goals) do
				local q = goal.quest
				if goal.t == "accept" and q and blocks(goal) and goalApplies(goal) and not goalDone(s, g, goal)
					and Own.removed[q] and not C.IsOnQuest(q) and not questDone(q) and not Own.questSkipped(q) then
					-- Abandoned after it failed (Own.wasFailed): to take it again, as
					-- its failed line said, so the route goes back without asking.
					local a = Own.wasFailed[q] and "back" or answer
					Own.wasFailed[q] = nil
					if a == "back" or a == "skip" then
						Own.removed[q] = nil
						Own.lostSaid[#Own.lostSaid + 1] = { q, questTitle(goal), a }
						if a == "skip" then
							if type(st.skippedQuests) ~= "table" then st.skippedQuests = {} end
							st.skippedQuests[q] = true
							held = true
						end
					else
						if not mine then
							st.lostQuests = st.lostQuests or {}
							mine = st.lostQuests[guide.id] or {}
							st.lostQuests[guide.id] = mine
						end
						mine[q] = math.max(mine[q] or 0, to)
						held = true
					end
				end
			end
		end
	end
	return held
end

-- Forget the held quests of the loaded guide that are back in the log, done
-- or skipped.
function Own.pruneLost()
	local all = ns.CharState().lostQuests
	local mine = all and all[guide.id]
	if not mine then return end
	local C = Compat()
	for q in pairs(mine) do
		if C.IsOnQuest(q) or questDone(q) or Own.questSkipped(q) then mine[q] = nil end
	end
	if not next(mine) then all[guide.id] = nil end
	if not next(all) then ns.CharState().lostQuests = nil end
end

-- Whether the loaded guide takes quest q itself for the character: an
-- accept of it on a step and goal for them.
function Own.takesItself(q)
	for _, e in ipairs(layoutOf(guide).accepts[q] or NONE) do
		if Guides.Matches(e.step.only, player) and Guides.Matches(e.goal.only, player) then return true end
	end
	return false
end

-- The loaded guide's hand-in of quest q from step `from` on (default: the
-- live step; any step before it is placed), for the character, on a step not
-- skipped: its layout entry { s, step, goal }, or nil. Never a direct one
-- (`turnin ... direct`: handed in with no accept, nothing to take again).
function Own.handInAhead(q, from)
	from = from or computed or 1
	for _, t in ipairs(layoutOf(guide).turnins[q] or NONE) do
		if t.s >= from and not t.goal.direct and stepApplies(t.step) and not isSkipped(t.s) and Guides.Matches(t.goal.only, player) then return t end
	end
	return nil
end

-- A quest the player abandoned while the route still handed it in
-- (CharState().heldLeft, noted on QUEST_REMOVED, #3390: the Booty Bay quests
-- the Stranglethorn guide takes for the next one's Wild Shore stop), once
-- the loaded guide hands it in ahead without taking it itself: held for the
-- player's answer as one of its own would be (Own.holdLost,
-- Engine.LostQuestion), its goals greyed meanwhile (Own.lostGoal); "back"
-- brings its accept into this guide (Own.retake). behavior.lostQuests
-- "back" or "skip" answers at once, said in chat (Own.lostSaid). The mark
-- of a quest back in the log, done or skipped goes.
function Own.retakeAsk()
	local st = ns.CharState()
	local left = st.heldLeft
	if type(left) ~= "table" then return end
	local C = Compat()
	for q in pairs(left) do
		if type(q) ~= "number" or C.IsOnQuest(q) or questDone(q) or Own.questSkipped(q) then
			left[q] = nil
		elseif not Own.takesItself(q) then
			local t = Own.handInAhead(q)
			if t then
				left[q] = nil
				local a = ns.Get("behavior.lostQuests")
				if a == "back" or a == "skip" then
					Own.lostSaid[#Own.lostSaid + 1] = { q, questTitle(t.goal), a }
					if a == "skip" then
						if type(st.skippedQuests) ~= "table" then st.skippedQuests = {} end
						st.skippedQuests[q] = true
					else
						Own.retake(q)
					end
				else
					st.lostQuests = st.lostQuests or {}
					local mine = st.lostQuests[guide.id] or {}
					st.lostQuests[guide.id] = mine
					mine[q] = math.max(mine[q] or 0, computed or 1)
				end
			end
		end
	end
	if not next(left) then st.heldLeft = nil end
end

-- Quest q, which the loaded guide hands in without taking it, taken again
-- (#3390): it waits as an accept an earlier guide passed for the level does
-- (Own.waitList), from the nearest accept of it in the guides leading here
-- (Own.feederIndex), so the plan puts that accept in where this guide passes
-- its giver (Own.carryChains); planned again once this evaluation is over.
-- No earlier guide takes it: nothing to bring (auto-accept still takes it at
-- its giver, Own.retakeWants).
function Own.retake(q)
	local idx = Own.feederIndex(guide.base or guide)
	local from = idx.first[q]
	if not from then return end
	local level = 1
	for _, e in ipairs(idx.goals[q] or NONE) do
		if e.id == from.id and e.goal.t == "accept" then
			level = tonumber(e.goal.minLevel) or 1
			break
		end
	end
	Own.waitList(true)[q] = { level = level, guide = from.id }
	local id = guide.id
	ns.After(0, function() Own.safely("replan", id, Own.replan, id) end)
end

-- Whether auto-accept takes quest q, offered by the NPC whose window is
-- open, for a hand-in of the loaded guide that has no accept of it (#3390):
-- a quest kept from an earlier guide that the player abandoned, or never had
-- (its goals passed as not theirs: taken, the route comes back for them).
-- Not one in the log, done or skipped, one the group holds, a group quest
-- not answered for, nor with the log full.
function Own.retakeWants(q)
	if guide == nil or not computed or Own.questSkipped(q) or questDone(q) or Compat().IsOnQuest(q) then return false end
	if (ns.Party and ns.Party.HoldsQuest(q)) or Own.takesItself(q) or Own.logRoom() < 1 then return false end
	local t = Own.handInAhead(q, 1)
	return t ~= nil and Own.groupPending(t.step) ~= q
end

---------------------------------------------------------------------------
-- The end of a leveling guide (category Leveling: the starting zones and
-- community leveling guides too). With behavior.guideEnd "ask" (default)
-- it does not hand off by itself: GUIDE_END(guideId, info) asks the player
-- (UI/GuideEnd.lua), who starts the next guide (Engine.StartNext), chooses
-- a route, or stays. With "continue" the hand-off loads the next guide as
-- before and GUIDE_CONTINUED(fromId, toId, carried) says so (carried:
-- Engine.CarriedQuests(fromId), taken before the hand-off). Other guides always go on.
--
-- The end is reached when the guide is done, or when its last step with
-- work for the character (Own.lastWork) is done ahead of the live step
-- (Own.endDoneAhead: by the kinds of its goals) and no step before it still
-- holds required work (Own.stepsLeft: skipped, optional and carried work
-- does not; #3517). Done ahead with such steps left, by a hand-in a "While
-- you're here" line offered or by a player gone ahead to its NPC, the last
-- step is no end yet: GUIDE_STEPS_LEFT(guideId, info) says how many steps
-- are left (UI/GuideEnd.lua: "Back to step 37"), once, and the end comes
-- once they are done or skipped. The guide must have been seen unfinished
-- once placed this session (Own.endOpen), and for the last step done ahead,
-- that step seen open as the last one (Own.lastOpen: every step that was, so
-- an answer that moves the end back to a step seen open earlier, a group
-- quest after it skipped, still ends there, #3330), so a guide opened, or
-- brought back by a login, already at its end does not ask (with steps left,
-- it then says nothing until they are done); and once per guide per character
-- (CharState().guideEnds[guideId], kept over a reload or relog). That record
-- is not the end itself: with a live step, it stands only while the end
-- still holds (Own.endHolds), and Engine.ResetProgress forgets it.
-- info = { guideId, undone (open steps left), live (the live step, nil when
-- all are done), next (the guide the hand-off goes to, nil with none or a
-- choice to make), choose (true: a route choice the player makes) }.
-- GUIDE_STEPS_LEFT's info = { guideId, left (steps left besides the last
-- one), live (the live step), next, choose (as GUIDE_END's) }.
---------------------------------------------------------------------------

Own.endOpen = {} -- guideId -> true: seen unfinished once placed, this session
Own.lastOpen = {} -- guideId -> { [step] = true }: every last step (Own.lastWork) seen open, or done ahead with steps left, once placed, this session

-- Step s of guide id, the last one, seen open (Own.lastOpen).
function Own.sawOpen(id, s)
	if not s then return end
	local seen = Own.lastOpen[id]
	if not seen then
		seen = {}
		Own.lastOpen[id] = seen
	end
	seen[s] = true
end
function Own.wasOpen(id, s)
	local seen = Own.lastOpen[id]
	return seen ~= nil and s ~= nil and seen[s] == true
end
Own.leftTold = {} -- guideId -> the last step whose steps left were seen (told once: GUIDE_STEPS_LEFT), this session
Own.pendingEnds, Own.pendingContinued = {}, {} -- fired at the end of the evaluation

function Own.leveling(g)
	return g ~= nil and not Own.everyStep(g)
end

function Own.endAsks(g)
	return Own.leveling(g) and ns.Get("behavior.guideEnd") ~= "continue"
end

-- The last step of the loaded guide with work for the character, after step
-- `after` (0: any): it applies, is not an along step, and has a goal that
-- applies and is neither a note nor optional (a closing note-only step, or a
-- class's training step another class reads empty, is no end). `forAll`:
-- not a step only for some characters either (Own.forSome). `uncarried`:
-- work carried to a later guide (its compiled `carriedTo`) is no work here
-- either (the end: Own.noteEnd, #3517). -> index | nil
function Own.lastWork(after, forAll, uncarried)
	local steps = guide.steps
	for s = #steps, after + 1, -1 do
		local step = steps[s]
		if not step.along and not step.via and stepApplies(step) and not (forAll and Own.forSome(step)) then
			for _, goal in ipairs(step.goals) do
				if goal.t ~= "note" and not goal.optional and not (uncarried and goal.carriedTo) and goalApplies(goal) then return s end
			end
		end
	end
	return nil
end

-- A class's or a race's own step: its `only` names classes or races, or each
-- goal of its work does, or is a class quest by the quest database (Cat Form
-- at the end of The Barrens for Druids). Such quests and trips are also done
-- in class guides and on their own schedule, so they are never a leveling
-- guide's end done ahead (Fitz, 2026-11-06). (On Own: the main chunk is at
-- Lua's 200 locals.)
function Own.someOnly(only)
	return type(only) == "table" and ((type(only.classes) == "table" and #only.classes > 0) or (type(only.races) == "table" and #only.races > 0))
end
Own.ALL_CLASSES = 1503 -- the class bits of the quest database's masks (QuestDB CLASS_BIT)
function Own.classQuest(q)
	local Q = ns.QuestDB
	local r = q and Q and Q.IsLoaded and Q.IsLoaded() and Q.QuestRecord(q)
	local mask = r and r[Q.F.CLASSES]
	if not mask then return false end
	local band = bit and bit.band
	return not band or band(mask, Own.ALL_CLASSES) ~= Own.ALL_CLASSES
end
-- Whether quest q is of an optional class chain (Core/ClassQuestList.lua,
-- Fitz 2026-11-24, #3925: items only, not on the worth-it list) and a class
-- quest (UI/ClassRewards.lua lists it, else the quest database's mask): never
-- required, so never a feeder's reason (Own.feederPlan). Zardeth's errand
-- before the Dread Mage Hat is open to everyone and stays a quest like any other.
function Own.optionalClass(q)
	local list, R = ns.ClassQuestList, ns.ClassRewards
	if not (list and list.OptionalQuest and list.OptionalQuest(q)) then return false end
	if R and R.quests and R.quests[q] then return true end
	return Own.classQuest(q)
end
function Own.forSome(step)
	if Own.someOnly(step.only) then return true end
	local any = false
	for _, goal in ipairs(step.goals) do
		if goal.t ~= "note" and not goal.optional and goalApplies(goal) then
			if not (Own.someOnly(goal.only) or Own.classQuest(goal.quest)) then return false end
			any = true
		end
	end
	return any
end

-- Whether the end of the loaded guide holds with the live step before it:
-- its last step for everyone (`last`, Own.lastWork) done, on screen or
-- ahead of the live step (Own.endDoneAhead), its work really done, not
-- only passed over as unavailable for now (Own.endWorkDone, #998), and not
-- skipped.
function Own.endHolds(last)
	if last == nil or isSkipped(last) or not Own.endWorkDone(last) then return false end
	if last == current then return stepDone(last) end
	return Own.endDoneAhead(last)
end

-- The steps other than step `last` (the last one for everyone, done ahead)
-- that still hold required work for the character (#3517): from the live
-- step on (a class's or race's own steps after `last` too), applying, not
-- skipped, not done, with a goal that holds the route (Own.holds: not
-- optional), is not carried to a later guide (its compiled `carriedTo`) and
-- is not unavailable for now. A step open with no such goal open waits for
-- the player's answer (a group quest, a dungeon) and counts, as does the
-- live step when `held` (done, but waiting on a level or the group); one
-- open only for carried work does not. -> count
function Own.stepsLeft(last, held)
	local n = 0
	for s = computed, #guide.steps do
		local step = guide.steps[s]
		if s ~= last and stepApplies(step) and not step.along and not isSkipped(s) and (not stepDone(s) or (held and s == computed)) then
			local carried = false
			for g, goal in ipairs(step.goals) do
				if Own.holds(s, goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(s, g, goal) then
					carried = goal.carriedTo ~= nil
					if not carried then break end
				end
			end
			if not carried then n = n + 1 end
		end
	end
	return n
end

-- The loaded tab's guide: note its end (see above).
function Own.noteEnd()
	if placing or not Own.leveling(guide) then return end
	-- With "continue" only an end saved before is looked at (below).
	local asks = Own.endAsks(guide)
	-- A live step with nothing left to do now (waiting on a level, Own.holdsBefore,
	-- or on the group, Own.partyHold) is no end yet: the end comes after it. It
	-- is a step left (below).
	local held = computed and stepDone(computed) and (Own.levelHold() == computed or Own.partyHold(computed))
	local id, steps = guide.id, guide.steps
	local ends = ns.CharState().guideEnds
	-- The end done ahead is judged on the last step for everyone (Own.forSome).
	-- With the live step past it, a class's or race's own steps after it
	-- still to come (Own.lastWork from the live step) are no end yet: the end
	-- comes with them.
	local last = Own.lastWork(0, true, true)
	if computed then
		if not (asks or ends[id]) then return end
		-- Seen unfinished once placed: finishing it from now on reaches its end.
		if asks then Own.endOpen[id] = true end
		local holds = Own.endHolds(last)
		-- An end told before stands only while it holds: a quest of the last
		-- step abandoned, or a record from before 0.3.6 that slipped through
		-- (Init.lua drops those), and it is forgotten; reached again, it is
		-- told again. One an older version told (CharState().guideEndsOld, kept
		-- by Init.lua) with steps left (Own.stepsLeft, #3517) is forgotten too,
		-- untold: the end comes once they are done or skipped. It is looked at
		-- once; an end this version told stands when a step is brought back
		-- later (Unskip), as before.
		if ends[id] then
			local old = ns.CharState().guideEndsOld
			local left = holds and old and old[id] and Own.stepsLeft(last, held) or 0
			if old then old[id] = nil end
			if not holds or left > 0 then
				ends[id] = nil
				Own.sawOpen(id, last)
				if left > 0 then Own.leftTold[id] = last end
			end
			return
		end
		if not asks then return end
		-- Its last step done ahead of the live step (Own.endDoneAhead; on
		-- screen as any step), once that same step was seen open: one that
		-- reads done from the start (its quest not offered to this character),
		-- or a `when` step that applies late already done, ends the guide only
		-- when the rest is done; so does one whose work only reads done as
		-- unavailable for now (Own.endWorkDone, #998). Trailing steps of only
		-- optional goals or notes are offered, not the end (Own.lastWork).
		local waits = last ~= nil and computed > last and Own.lastWork(computed - 1, false, true) ~= nil
		if waits or not holds then
			Own.sawOpen(id, last)
			-- Done in turn (the live step past it, on a class's own step), it
			-- has nothing to tell: a step brought back later (Unskip) is the
			-- player's own going back.
			if holds then Own.leftTold[id] = last else Own.leftTold[id] = nil end
			return
		end
		-- The last step itself held for the group: the end comes after it.
		if held and computed == last then return end
		-- Steps before it still to do (Own.stepsLeft) hold the end back: the
		-- last step seen open and now done says how many are left, once; seen
		-- so first (a login, a reload), it says nothing. Either way the end
		-- comes once they are done or skipped.
		local left = Own.stepsLeft(last, held)
		if left > 0 then
			if Own.wasOpen(id, last) and Own.leftTold[id] ~= last then
				local nextId, asks = routeNext(guide)
				if nextId and not Guides.Get(nextId) then nextId = nil end
				Own.pendingEnds[#Own.pendingEnds + 1] = { guideId = id, left = left, live = computed, next = nextId, choose = asks or nil }
			end
			Own.sawOpen(id, last)
			Own.leftTold[id] = last
			return
		end
		if not Own.wasOpen(id, last) then return end
	elseif not asks or ends[id] or not Own.endOpen[id] then
		return
	end
	ends[id] = true
	if ns.CharState().guideEndsOld then ns.CharState().guideEndsOld[id] = nil end
	Own.endPending()
	local undone = 0
	for s = computed or #steps + 1, #steps do
		if stepApplies(steps[s]) and not isSkipped(s) and not stepDone(s) then undone = undone + 1 end
	end
	local nextId, asks = routeNext(guide)
	if nextId and not Guides.Get(nextId) then nextId = nil end
	Own.pendingEnds[#Own.pendingEnds + 1] = { guideId = id, undone = undone, live = computed, next = nextId, choose = asks or nil }
end

-- The quests of leveling guide `id` still in the log that a later guide of
-- its chain hands in (the compiled `carriedTo` on its quest work, for this
-- character), in step order, one entry per quest: { quest, title, guideId }
-- (guideId: the guide that hands it in). The guide-end window lists them
-- (UI/GuideEnd.lua); "Continue automatically" says them in chat
-- (GUIDE_CONTINUED's third argument).
function Engine.CarriedQuests(id)
	local g = id and Guides.Get(id)
	local out = {}
	if not (g and player) then return out end
	local C, seen = Compat(), {}
	for _, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) then
			for _, goal in ipairs(step.goals) do
				local q = goal.quest
				if goal.carriedTo and q and not seen[q] and Guides.Matches(goal.only, player) and C.IsOnQuest(q) and not questDone(q) then
					seen[q] = true
					out[#out + 1] = { quest = q, title = questTitle(goal), guideId = goal.carriedTo }
				end
			end
		end
	end
	return out
end

-- The titles guide `id` gives the quests of `want` (quest id -> true), into
-- `into` (quest id -> title): the guide that passed a waiting accept, read
-- when the next guide is the loaded one, whose titles don't have it. Steps
-- read only for this are let go again.
function Own.titlesIn(id, want, into)
	local def = Guides.Get(id)
	if not def then return end
	local had = rawget(def, "steps") ~= nil
	for _, step in ipairs(def.steps or NONE) do
		for _, goal in ipairs(step.goals) do
			local q = goal.quest
			if q and want[q] and goal.title and not into[q] then into[q] = goal.title end
		end
	end
	if not had and not Engine.TabIds()[id] then Guides.Release(id) end
end

-- The accepts leveling guide `id` passed for the character's level, still
-- waiting (Own.waitList), by quest id: { quest, title, level, next } each,
-- `next` true when guide `toId` (loaded, planned) takes it (a step put in by
-- Own.carryChains; passed there already, it is listed all the same). The
-- guide-end window lists them under the carried quests; "Continue
-- automatically" says them in chat (GUIDE_CONTINUED), once the next guide is
-- loaded: each title comes from the guide that passed the quest, the client's
-- language first (titleOfQuest).
function Engine.WaitingQuests(id, toId)
	local out = {}
	local t = id and Own.pruneWaits()
	if not t then return out end
	local to = toId and Guides.Get(toId)
	local taken = {}
	for _, step in ipairs(to and to.steps or NONE) do
		for _, goal in ipairs(step.feeder and step.goals or NONE) do
			if goal.t == "accept" and goal.quest and t[goal.quest] then taken[goal.quest] = true end
		end
	end
	local qs, byGuide = {}, {}
	for q, w in pairs(t) do
		if w.guide == id or taken[q] then
			qs[#qs + 1] = q
			if type(w.guide) == "string" then
				byGuide[w.guide] = byGuide[w.guide] or {}
				byGuide[w.guide][q] = true
			end
		end
	end
	table.sort(qs)
	local named = {}
	for gid, want in pairs(byGuide) do Own.titlesIn(gid, want, named) end
	for i, q in ipairs(qs) do
		out[i] = { quest = q, title = titleOfQuest(q, named), level = tonumber(t[q].level) or 0, next = taken[q] or false }
	end
	return out
end

-- Evaluate the loaded tab. Only the active tab announces step and waypoint
-- changes; background tabs keep their state for GetTabs and automation.
local function evaluateLoaded(active)
	if not guide then
		current, computed, pin = nil, nil, nil
		if active and waypoint ~= nil then
			waypoint = nil
			ns.Fire("WAYPOINT_CHANGED", nil)
		end
		return
	end
	-- A Class guide the character cannot start yet holds at its opening
	-- without placing (which would mark its accepts unavailable and move on).
	local gate = Own.startGate(guide)
	local wasComputed = computed
	Own.pruneLost()
	-- A quest kept for this guide that the player abandoned asks too (#3390), once the log can be read.
	if logReady and not gate then Own.retakeAsk() end
	Own.pruneWaits()
	computed = gate and gate.step or computeCurrent()
	-- A passed step whose `when` turned behind the live step stays passed (Own.settlePending).
	if not gate and Own.settlePending(wasComputed, computed) then computed = computeCurrent() end
	-- Placed once the quest log could be read (it can lag PLAYER_LOGIN).
	local wasPlacing = placing
	if placing and (logReady or GetTime() >= placing) then placing = nil end
	local placed = wasPlacing and not placing
	-- A quest the route had passed left the log: the live step stays and the
	-- window asks whether to go back for it (Own.holdLost), never silently.
	if not (gate or wasPlacing) and computed and wasComputed and computed < wasComputed and Own.holdLost(computed, wasComputed) then
		computed = computeCurrent()
		lastSig = nil
	end
	-- Storing the `when` of the steps the route moves past (latchPassed,
	-- Own.latchCaughtUp) can leave out work after them: a step stored as
	-- skipped hands in no prerequisite any more (Own.coming), so an accept
	-- waiting on it is passed too. The live step is worked out again, with
	-- the steps that passes stored in turn, until nothing more is stored:
	-- never a step left with nothing to do, held until some event comes.
	local passed = (computed or #guide.steps + 1) - 1
	local stored = passed > passedUpTo and latchPassed(passedUpTo + 1, passed)
	stored = Own.latchCaughtUp(passed) or stored
	passedUpTo = passed
	while stored and not gate do
		computed = computeCurrent()
		passed = (computed or #guide.steps + 1) - 1
		stored = passed > passedUpTo and latchPassed(passedUpTo + 1, passed)
		passedUpTo = passed
	end
	if computed then
		sawIncomplete = true
		Own.startWaits(computed)
	end

	-- The view of another step: released once it is the live step (or no
	-- longer applies); while the step looked at gets done it follows forward,
	-- behind the live step up to it, ahead of it to the next open step, its
	-- transient goals latched like any step the route moves past. A step
	-- hidden from the character (a saved view from before #942, an along
	-- step) gives way to the next one they can look at.
	local oldPin = pin
	if pin and guide.steps[pin] and Own.numbersOf(guide).hidden[pin] then
		local s = pin
		repeat s = nextApplicable(s) until not s or Own.lookable(s)
		pin = s
	end
	if pin and ((computed and pin == computed) or not Own.lookable(pin)) then pin = nil end
	if pin then
		local done = stepDone(pin)
		if done and not pinDone then
			latchPassed(pin, pin)
			pin = nextOpen(pin, (computed and computed > pin) and computed or nil)
			pinDone = pin and stepDone(pin) or nil
		else
			pinDone = done
		end
	end

	local newCurrent = pin or computed
	local changed = newCurrent ~= current
	-- Bag-count goals already met in the step about to be (or still) current
	-- stay met for the rest of it, even if the items get used up (crafted,
	-- handed in) before the step's other goals are done.
	if newCurrent then latchInStep(newCurrent, newCurrent == computed) end
	if pin and computed then latchInStep(computed, true) end
	-- Quests passed over as unavailable (not offered at the giver, or closed
	-- for good) are said, never silently: when the live step moves past its
	-- step, and when the step looked at follows forward past its own. While
	-- the player looks at another step the notice waits, and comes with the
	-- live step when they are back on it (#741, #739: Fitz pages a lot).
	-- STEP_SKIPPED(fromStep, toStep, { { quest, title, reason, text }, ... }),
	-- before STEP_CHANGED, so the window shows it with the step.
	if active and not wasPlacing then
		if wasComputed and (not computed or computed > wasComputed) then
			Own.queueSkips(wasComputed)
			Own.queueGroupSkips(wasComputed, computed)
		end
		if oldPin and pin ~= oldPin and oldPin ~= wasComputed and (not newCurrent or newCurrent > oldPin) then Own.queueSkips(oldPin) end
		local q = Own.skipQueue[guide.id]
		if q and not pin then
			Own.skipQueue[guide.id] = nil
			ns.Fire("STEP_SKIPPED", q.from, newCurrent, q.skips)
			-- Back on the live step without a step change: repaint for the notice.
			if not changed then lastSig = nil end
		end
	end
	if changed then
		current = newCurrent
		-- The arrow's choice was for the old step; an along goal's lasts while it
		-- is listed, a "While you're here" line's while it shows.
		if not (aim and (Own.alongOf(aim) or Own.hereOf(aim))) then aim = nil end
		-- A background tab's step moved on: what it asks for changed (Own.hereTab).
		if active or #tabs > 1 then Own.hereDirty = true end
		-- Step start: pick candidates and spawn spots afresh from where the
		-- player stands. A spot picked earlier (the step shown as "Then:" or
		-- looked at ahead, from elsewhere) would otherwise only move at the
		-- next arrival poll: a second evaluation right after the step change.
		-- A goto's place counts as entered only from outside seen from now on
		-- (Own.enteredPlace), also when the player comes back to the step.
		if current then
			local c, px, py
			for _, goal in ipairs(guide.steps[current].goals) do
				Own.outside[goal] = nil
				if goal.candidates then picks[goal] = nil end
				if goal.spots and Spots.chosen[goal] then
					if px == nil then c, px, py = Compat().GetPlayerWorldPosition() end
					if c then Spots.repick(goal, c, px, py) end
				end
			end
		end
		lastSig = signature()
		tabsDirty = true
		if active then ns.Fire("STEP_CHANGED", current) end
	else
		local sig = signature()
		if sig ~= lastSig then
			lastSig = sig
			tabsDirty = true
			if active and current then ns.Fire("STEP_UPDATED", current) end
		end
	end

	if active then
		local wp = findWaypoint()
		if not sameWaypoint(wp, waypoint) then
			waypoint = wp
			ns.Fire("WAYPOINT_CHANGED", wp)
		end
	end

	-- A skip that left the rest out is no completion (Engine.SkippedOut).
	if not current and not Engine.SkippedOut() then
		local id = guide.id
		if not completedFired[id] then
			completedFired[id] = true
			Own.endPending()
			-- The guide list keeps its check over a reload or relog (GetGuideState; CharState().guideDone).
			-- A guide the catch-up passed whole is no finish until every quest the character can take in it
			-- is turned in: not for its quests left out.
			if not (Own.passedWhole[id] and Own.allQuestsDone(guide) == false) then
				local cs = ns.CharState()
				cs.guideDone[id], cs.guideMarked[id] = true, nil
			end
			if active then
				ns.Fire("GUIDE_COMPLETED", id)
			else
				pendingCompleted[#pendingCompleted + 1] = id
			end
			-- The hand-off replaces the finished guide within its own tab,
			-- unless the next guide is already open in another one. A route
			-- choice the player has to make keeps the finished guide and asks.
			-- A leveling guide hands off by itself only with behavior.guideEnd
			-- "continue" (else its end asks: Own.noteEnd); the catch-up
			-- passes through whatever the setting.
			local through = Own.placedThrough[id]
			Own.placedThrough[id] = nil
			local mayChain = (autoChain or sawIncomplete or through) and (through or not Own.endAsks(guide))
			local nextId, asks = routeNext(guide)
			if through and asks then nextId, asks = Own.likeliestRoute(guide), false end
			if mayChain and asks then pendingChoices[#pendingChoices + 1] = id end
			-- A catch-up goes on through guides finished earlier this session
			-- (another try): only a guide it already passed on this run stops
			-- it, against a loop of `next`.
			local again = through and not Own.chainSeen[nextId] and nextId ~= id
			if mayChain and nextId and Guides.Get(nextId) and (again or not completedFired[nextId]) and not tabIndexOf(nextId) then
				if through then
					Own.chainSeen[id] = true
					completedFired[nextId] = nil
					if active then Own.placedChain[#Own.placedChain + 1] = id end
				end
				Own.opened[id] = nil
				-- "Continue automatically" says so (GUIDE_CONTINUED, after the evaluation).
				if not through and Own.leveling(guide) then
					ns.CharState().guideEnds[id] = true
					if ns.CharState().guideEndsOld then ns.CharState().guideEndsOld[id] = nil end
					Own.pendingContinued[#Own.pendingContinued + 1] = { id, nextId, Engine.CarriedQuests(id) }
				end
				resetLoaded(nextId, true)
				persist()
				if active then ns.Fire("GUIDE_CHANGED", nextId) end
				evaluateLoaded(active)
				return
			end
		end
	end
	Own.noteEnd()
	-- Placed: where a guide just opened resumes, and the guides passed whole
	-- on the way (the guide window shows the catch-up). A guide a login or
	-- reload brings back is placed without it.
	if placed then
		local opened = Own.opened[guide.id]
		local chain = Own.placedChain
		Own.chainSeen, Own.placedChain, Own.opened[guide.id] = {}, {}, nil
		if active and opened then ns.Fire("GUIDE_PLACED", guide.id, computed, chain) end
	end
end

-- Start the countdown of each `wait` goal of step s whose earlier goals (the
-- ones that hold the route) are all done.
function Own.startWaits(s)
	local goals = guide.steps[s].goals
	local ready = true
	for g = 1, #goals do
		local goal = goals[g]
		if goal.t == "wait" and goalApplies(goal) and not Own.waitStart[goal] and ready then
			Own.waitStart[goal] = GetTime()
		end
		if ready and Own.holds(s, goal) and goalApplies(goal) and not Own.goalSkipped(s, g) and not goalDone(s, g, goal) then ready = false end
	end
end

-- While the live step has a `wait` counting down: evaluate again each second,
-- so its countdown line moves and it is done on time. One timer at a time.
function Own.watchWait()
	if Own.waitTimer or not (guide and computed and guide.steps[computed]) then return end
	for g, goal in ipairs(guide.steps[computed].goals) do
		if goal.t == "wait" and Own.waitStart[goal] and not checked(computed, g) and not goalDone(computed, g, goal) then
			Own.waitTimer = true
			ns.After(1, function()
				Own.waitTimer = false
				requestUpdate()
			end)
			return
		end
	end
end

-- While the shown step has an open hearth goal whose Hearthstone waits:
-- evaluate again when its minute changes and once it is ready, so the time
-- left and the walk to the inn follow it (#576). One timer at a time
-- (Own.hearthTimer: the main chunk is at 200 locals).
function Own.watchHearth()
	if Own.hearthTimer or not (guide and current and guide.steps[current]) then return end
	local wait
	for g, goal in ipairs(guide.steps[current].goals) do
		if goal.t == "hearth" and goalApplies(goal) and not goalDone(current, g, goal) then
			local w = Own.hearthWait(goal)
			if w and w > 0 and (not wait or w < wait) then wait = w end
		end
	end
	if not wait then return end
	local nextIn = wait % 60
	if nextIn < 0.5 then nextIn = 60 end
	Own.hearthTimer = true
	ns.After(math.min(nextIn, wait) + 0.1, function()
		Own.hearthTimer = false
		requestUpdate()
	end)
end

-- Whether the character `p` (level, faction) has outgrown guide g: Engine.OUTGROWN
-- levels past its top; a Class guide Engine.CLASS_OUTGROWN past it, and only once
-- they know every spell it rewards (Compat.KnowsSpell). False with no top, and for
-- a guide that isn't about levels (only leveling and Class guides are): an item
-- hunt such as the Cozy Sleeping Bag, a reputation or a collectible stays worth
-- doing above its quests' levels (#4284).
function Engine.Outgrown(g, p)
	if g.category ~= nil and g.category ~= "Leveling" and g.category ~= "Class" then return false end
	local _, top = Guides.Levels(g, p.faction)
	if not top then return false end
	local level = p.level or 1
	if g.category ~= "Class" then return level >= top + Engine.OUTGROWN end
	if level < top + Engine.CLASS_OUTGROWN then return false end
	for _, r in ipairs(g.reward or {}) do
		if r.spell and not ns.Compat.KnowsSpell(r.spell, r.spellName) then return false end
	end
	return true
end

-- What an evaluation has to say once its tab is evaluated (and the active
-- tab loaded again): the guides finished, the tab strip, the route choices,
-- the hand-offs, the guide ends and the quests that left the log.
function Own.announce()
	if #pendingCompleted > 0 then
		local list = pendingCompleted
		pendingCompleted = {}
		for i = 1, #list do ns.Fire("GUIDE_COMPLETED", list[i]) end
	end
	if tabsDirty then fireTabs() end
	if #pendingChoices > 0 then
		local list = pendingChoices
		pendingChoices = {}
		for i = 1, #list do ns.Fire("ROUTE_CHOICE", list[i]) end
	end
	if #Own.pendingContinued > 0 then
		local list = Own.pendingContinued
		Own.pendingContinued = {}
		for i = 1, #list do ns.Fire("GUIDE_CONTINUED", list[i][1], list[i][2], list[i][3]) end
	end
	if #Own.pendingEnds > 0 then
		local list = Own.pendingEnds
		Own.pendingEnds = {}
		for i = 1, #list do ns.Fire(list[i].left and "GUIDE_STEPS_LEFT" or "GUIDE_END", list[i].guideId, list[i]) end
	end
	-- A quest that left the log, answered by the setting (Own.holdLost): said
	-- in chat; a skip also offers its undo (PLAYER_SKIPPED_QUEST).
	if #Own.lostSaid > 0 then
		local list = Own.lostSaid
		Own.lostSaid = {}
		for _, e in ipairs(list) do
			if e[3] == "skip" then
				ns.Print(L["%s is no longer in your quest log: the guide skips it and what follows."]:format(ns.Quoted(e[2])))
				ns.Fire("PLAYER_SKIPPED_QUEST", e[1], e[2])
			else
				ns.Print(L["%s is no longer in your quest log: the guide goes back for it."]:format(ns.Quoted(e[2])))
			end
		end
	end
end

-- The tabs behind the active one, each evaluated in a frame of its own after
-- the evaluation that asked for it (Own.backgroundNext), one a frame: a frame
-- never carries every open tab's evaluation (Fitz's 0.4.4.2 perf probe: five
-- tabs open, every evaluation while running took them all at once). In
-- combat they wait for PLAYER_REGEN_ENABLED to avoid frame hitches.
Own.backgroundTabsDirty = false
Own.backgroundDue = {} -- tab -> true: still to evaluate since the last evaluation
Own.backgroundQueued = false
-- One tab behind the active one evaluated now (it owes nothing more to the
-- frames after); `quiet`: what it has to say waits for the evaluation that
-- follows (Engine.SelectTab's). An evaluation of its own: what the last one
-- kept for its evaluation (generation) is read again.
function Own.evaluateTab(tab, quiet)
	Own.backgroundDue[tab] = nil
	generation = generation + 1
	refreshPlayer()
	use(tab)
	evaluateLoaded(false)
	useActive()
	if quiet then return end
	updateTicker()
	Own.announce()
end
function Own.backgroundNext()
	Own.backgroundQueued = false
	if Compat().InCombat() then
		if next(Own.backgroundDue) then Own.backgroundTabsDirty = true end
		Own.backgroundDue = {}
		return
	end
	local tab, more
	for i = 1, #tabs do
		local t = tabs[i]
		if Own.backgroundDue[t] and i ~= activeIndex then
			if tab then
				more = true
				break
			end
			tab = t
		end
	end
	if not more then Own.backgroundDue = {} end
	if not tab then return end
	Own.evaluateTab(tab)
	if more and not Own.backgroundQueued then
		Own.backgroundQueued = true
		ns.After(0, Own.backgroundNext)
	end
end

-- Evaluate the active tab; the tabs behind it follow, one a frame. In this
-- pass all the same: a tab behind not evaluated since it was opened, reloaded
-- or its steps replaced (no lastSig: its first look at the quest log and bags
-- is what it saw open; sawIncomplete: a guide done in the same frame hands
-- off in its tab), and `now` (a tab whose place a caller needs as it is now),
-- said with the rest.
local function evaluate(now)
	lastEval = GetTime()
	generation = generation + 1
	refreshPlayer()
	if not Compat().InCombat() then
		for i = 1, #tabs do
			local t = tabs[i]
			if i ~= activeIndex then
				local sig = t.lastSig
				if loaded == t then sig = lastSig end
				if t == now or sig == nil then
					Own.backgroundDue[t] = nil
					use(t)
					evaluateLoaded(false)
				else
					Own.backgroundDue[t] = true
				end
			end
		end
		if next(Own.backgroundDue) and not Own.backgroundQueued then
			Own.backgroundQueued = true
			ns.After(0, Own.backgroundNext)
		end
	elseif #tabs > 1 then
		Own.backgroundTabsDirty = true
	end
	useActive()
	evaluateLoaded(true)
	Own.watchHearth()
	Own.watchWait()
	Own.progressQueue() -- a progress count that waited for this evaluation
	-- Out-levelled (Engine.Outgrown): once per guide per session; for a guide the catch-up may
	-- pass whole for the player (Own.opened, autoChain), once it is placed.
	local mayPass = placing and autoChain and Own.opened[guide and guide.id or ""] and ns.Get("behavior.skipGrey")
	if guide and not outleveled[guide.id] and not mayPass and Engine.Outgrown(guide, player) then
		outleveled[guide.id] = true
		local suggested = Guides.Suggest()
		-- The next guide instead of the level-best one while the guides between
		-- them still hand in finished quests the character carries
		-- (RoutePlan.LeftBehind; the banner says how many are left here).
		local nextId = suggested and suggested ~= guide.id and Engine.NextGuide(guide.id)
		if nextId and nextId ~= suggested and ns.RoutePlan then
			local far, near = ns.RoutePlan.LeftBehind(suggested), ns.RoutePlan.LeftBehind(nextId)
			if far and near and far.n > near.n then suggested = nextId end
		end
		ns.Fire("GUIDE_OUTLEVELED", guide.id, suggested ~= guide.id and suggested or nil)
	end
	checkTrainDue()
	-- "While you're here" candidates, after a step, quest-log, level or zone
	-- change (Own.hereBuild); a clicked line that went takes the arrow back.
	-- Built the frame after the evaluation (Own.hereLater): that frame holds
	-- the evaluation and what it announces (the window, the arrow's route);
	-- the candidates, a pass over the goals of every later step, come next
	-- (#2537: a step change's worst frame).
	-- A tab opened or closed: the items of the others again (Own.hereTab).
	if (Own.hereDirty or Own.hereGuide ~= guide or Own.hereTabsAt ~= #tabs) and not Own.hereQueued then
		Own.hereQueued = true
		ns.After(0, Own.hereLater)
	end
	updateTicker()
	Own.announce()
end

local scheduled = false
local function flush()
	scheduled = false
	evaluate()
end

requestUpdate = function()
	ns.NewMoment() -- a shared step view (Engine.GetStepView) is read again
	if scheduled or #tabs == 0 or not ns.IsLoggedIn() then return end
	scheduled = true
	local wait = lastEval + MIN_INTERVAL - GetTime()
	ns.After(wait > 0 and wait or 0, flush)
end
Engine.RequestUpdate = requestUpdate

-- The active tab changed: announce its guide, step and waypoint. With a
-- guide, STEP_CHANGED follows GUIDE_CHANGED at once: while GUIDE_CHANGED is
-- handed out, Engine.StepChangeFollows() says so, and a reader that redraws
-- the same way for both (the guide window) draws once, for STEP_CHANGED.
local function announceActive()
	generation = generation + 1
	if not player then refreshPlayer() end
	local was = Own.stepFollows
	Own.stepFollows = guide ~= nil
	ns.Fire("GUIDE_CHANGED", guide and guide.id or nil)
	Own.stepFollows = was
	if guide then ns.Fire("STEP_CHANGED", current) end
	waypoint = findWaypoint()
	ns.Fire("WAYPOINT_CHANGED", waypoint)
end
function Engine.StepChangeFollows() return Own.stepFollows == true end

---------------------------------------------------------------------------
-- Tab API
---------------------------------------------------------------------------

-- Already open: activates it (unless activate == false). Full: nil. `auto`:
-- opened for the player rather than by them (Engine.StartGuide), so a guide
-- the catch-up passes whole chains on to the next, as the login's pick does,
-- instead of staying open, finished.
function Engine.OpenTab(id, activate, auto)
	if id and not Engine.TabIds()[id] then Own.withFeeders(id, true) end
	local g = id and Guides.Get(id)
	if not g or not ns.IsLoggedIn() then return nil end
	local open = tabIndexOf(id)
	if open then
		if activate ~= false then Engine.SelectTab(open) end
		return open
	end
	if #tabs >= MAX_TABS then return nil end
	local tab = { guide = g, passedUpTo = 0, autoChain = auto and true or false, sawIncomplete = false, placing = GetTime() + PLACE_SECONDS }
	-- Closed before: back at the step the player was looking at.
	tab.pin, tab.pinDone = Own.takeClosed(id)
	-- Finished or passed earlier this session, it may finish and chain again.
	completedFired[id] = nil
	Own.opened[id] = true
	Own.endOpen[id], Own.lastOpen[id], Own.leftTold[id] = nil, nil, nil -- seen afresh once placed (Own.noteEnd)
	tabs[#tabs + 1] = tab
	local index = #tabs
	tabsDirty = true
	if activate ~= false or activeIndex == 0 then
		activeIndex = index
		useActive()
		persist()
		ns.Fire("GUIDE_CHANGED", id)
	else
		persist()
	end
	-- A tab opened behind the active one is evaluated in this pass, not a frame later (evaluate's `now`).
	evaluate(tab)
	return index
end

-- Guide `id`, registered anew while open in a tab (a generated guide rebuilt:
-- Free mode's plan), takes that tab's place: the start closing the tab and
-- opening it again gives (placed afresh from the quest log, at the live step),
-- with one evaluation and no other tab made active in between. -> index | nil
-- (not open).
function Engine.ReloadTab(id)
	local index = id and tabIndexOf(id)
	if not index then return nil end
	Own.withFeeders(id, true)
	local g = Guides.Get(id)
	if not g then return nil end
	if g == tabs[index].guide then return index end
	tabs[index] = { guide = g, passedUpTo = 0, autoChain = false, sawIncomplete = false, placing = GetTime() + PLACE_SECONDS }
	completedFired[id] = nil
	Own.opened[id] = true
	Own.endOpen[id], Own.lastOpen[id], Own.leftTold[id] = nil, nil, nil
	-- The old tab's state goes with it: nothing of it is written back.
	loaded = nil
	useActive()
	tabsDirty = true
	persist()
	if index == activeIndex then ns.Fire("GUIDE_CHANGED", id) end
	evaluate(tabs[index])
	return index
end

function Engine.SelectTab(index)
	if type(index) ~= "number" or not tabs[index] or index == activeIndex then return end
	-- A tab still waiting for its evaluation of the last change (Own.backgroundNext) has it now, before it is shown.
	if Own.backgroundDue[tabs[index]] then Own.evaluateTab(tabs[index], true) end
	activeIndex = index
	useActive()
	persist()
	tabsDirty = true
	announceActive()
	evaluate()
end

-- Closing the active tab activates its right neighbour (else the left one);
-- closing the last tab leaves no guide. The player's close keeps the tab
-- among the closed ones (Engine.ReopenClosedTab) and fires
-- TAB_CLOSED(guideId), for the window's undo. `quiet`: Polestar closes a tab
-- it is done with (a finished dungeon pick-up or class guide, a generated
-- guide reopening rebuilt), which is neither kept nor announced.
function Engine.CloseTab(index, quiet)
	if type(index) ~= "number" or not tabs[index] then return end
	sync()
	local tab = table.remove(tabs, index)
	if not quiet then Own.rememberClosed(tab.guide.id, index) end
	tabsDirty = true
	if index == activeIndex then
		activeIndex = math.min(index, #tabs)
		useActive()
		persist()
		announceActive()
	else
		if index < activeIndex then activeIndex = activeIndex - 1 end
		persist()
	end
	evaluate()
	if not quiet then ns.Fire("TAB_CLOSED", tab.guide.id) end
end

-- The closed tabs whose guide is registered and in no tab, newest first:
-- { { guideId, title, at }, ... }.
function Engine.ClosedTabs()
	local out, openIds = {}, Engine.TabIds()
	for _, c in ipairs(Own.closed) do
		local g = Guides.Get(c.id)
		if g and not openIds[c.id] then out[#out + 1] = { guideId = c.id, title = g.title, at = c.at } end
	end
	return out
end

-- Reopen a closed tab: guide `id`'s, else the last one closed (of
-- Engine.ClosedTabs), at its old place, active, at the step the player was
-- looking at. -> index | nil
-- (none closed, or six tabs open).
function Engine.ReopenClosedTab(id)
	if not ns.IsLoggedIn() or #tabs >= MAX_TABS then return nil end
	for _, c in ipairs(Engine.ClosedTabs()) do
		if id == nil or c.guideId == id then
			local index = Engine.OpenTab(c.guideId)
			if index and c.at and c.at < index then
				Engine.MoveTab(index, c.at)
				index = math.max(c.at, 1)
			end
			return index
		end
	end
	return nil
end

function Engine.MoveTab(from, to)
	if type(from) ~= "number" or type(to) ~= "number" or not tabs[from] then return end
	if to < 1 then to = 1 elseif to > #tabs then to = #tabs end
	if from == to then return end
	local activeTab = tabs[activeIndex]
	local tab = table.remove(tabs, from)
	table.insert(tabs, to, tab)
	for i = 1, #tabs do
		if tabs[i] == activeTab then activeIndex = i end
	end
	persist()
	fireTabs()
end

-- For the picker: "new", "started" (opened in a tab before, or has
-- check-offs/skips) or "done" (finished this session, finished before as the
-- save records it: guideDone, or a leveling guide's end in guideEnds, or open
-- and finished; a guide the catch-up passed whole is done only once every
-- quest the character can take in it is turned in, not for its quests left
-- out, unless the player marked it finished by hand: guideMarked);
-- doneSteps/totalSteps when the guide is open in a tab.
function Engine.GetGuideState(id)
	local g = id and Guides.Get(id)
	if not g then return nil end
	if not player then refreshPlayer() end
	local open = tabIndexOf(id)
	local done, total
	local finished, marked = completedFired[id], false
	if open then
		local was = loaded
		use(tabs[open])
		done, total = progressLoaded()
		finished = finished or (computed == nil and not Engine.SkippedOut())
		use(was or tabs[activeIndex])
	else
		local s = ns.CharState()
		local saved, ends = s.guideDone, s.guideEnds
		finished = finished or (type(saved) == "table" and saved[id] == true)
			or (type(ends) == "table" and ends[id] == true)
		marked = s.guideMarked[id] == true
	end
	if finished and (marked or not (Own.passedWhole[id] and Own.allQuestsDone(g) == false)) then return "done", done, total end
	local s = ns.CharState()
	local started = type(s.flags.started) == "table" and s.flags.started[id]
	if open or started or s.manual[id] or s.skipped[id] then return "started", done, total end
	return "new", done, total
end

-- What guide id holds for the character, for the guide list's details: its
-- quests (accept, turnin, complete, not optional, for them; each once) and
-- how many are done, and its steps saved as skipped. Open in a tab, its steps
-- done of its numbered ones too (GetGuideState). -> { quests, questsDone,
-- skipped, steps, stepsDone } | nil
function Engine.GuideTally(id)
	local g = id and Guides.Get(id)
	if not g then return nil end
	if not player then refreshPlayer() end
	local seen, quests, qdone = {}, 0, 0
	for _, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) then
			for _, goal in ipairs(step.goals) do
				local q, t = goal.quest, goal.t
				if q and not seen[q] and (t == "accept" or t == "turnin" or t == "complete") and not goal.optional and not goal.either
					and Guides.Matches(goal.only, player) then
					seen[q] = true
					quests = quests + 1
					if questDone(q) then qdone = qdone + 1 end
				end
			end
		end
	end
	local skipped = 0
	for s, v in pairs(skippedFor(id) or NONE) do
		if type(s) == "number" and v == true then skipped = skipped + 1 end
	end
	-- Marked finished by hand (SetGuideFinished), its end not reached: the details say so.
	local out = { quests = quests, questsDone = qdone, skipped = skipped,
		marked = ns.CharState().guideMarked[id] == true and not completedFired[id] }
	if tabIndexOf(id) then
		local _, done, total = Engine.GetGuideState(id)
		out.steps, out.stepsDone = total, done
	end
	return out
end

-- The guide list's "Mark as finished" / "Mark as not finished": the save's
-- record of guide id's finish (CharState().guideDone, as its end writes it),
-- for a guide the player left before its end (moved on to the next one, its
-- last quests skipped). Not for a guide open in a tab: its own steps say
-- whether it is done. Its steps, skips and check-offs stay as they are.
-- -> true when it changed
function Engine.SetGuideFinished(id, finished)
	if not (id and Guides.Get(id)) or tabIndexOf(id) then return false end
	local s = ns.CharState()
	if finished then
		s.guideDone[id], s.guideMarked[id] = true, true
	else
		s.guideDone[id], s.guideMarked[id] = nil, nil
		if type(s.guideEnds) == "table" then s.guideEnds[id] = nil end
		completedFired[id] = nil
	end
	return true
end

---------------------------------------------------------------------------
-- Public API
---------------------------------------------------------------------------

function Engine.GetGuide() return guide end

-- The guide's kind (Core/Guides.lua, GuideKinds.Of): what the guide window
-- shows for it. "leveling" with no guide.
function Engine.GuideKind()
	local K = ns.GuideKinds
	return K and guide and K.Of(guide) or "leveling"
end

-- A profession guide's skills for the guide window's skill line: one bar per skill line the guide levels (the
-- gathering skill, then the crafting one, for a paired guide), or nil (no skill line, no guide):
-- { line, rank, max, next, gate = { step, level, title } }.
-- `next`: the end of the stretch ahead (the first `craft … until` above the skill from the current step on; for a
-- paired guide's gathering skill, the first `skill` goal above it); `gate`: the first step ahead whose `level` goal
-- the character is under (a rank its trainer teaches from that level), with the step's title when the step trains
-- a rank; a paired guide gives it to the skill that step trains (the first, for a step that trains none).
function Engine.SkillBar()
	local K = ns.GuideKinds
	local first, second = nil, nil
	if guide and K then first, second = K.SkillLine(guide) end
	if not first then return nil end
	local C = Compat()
	local level = UnitLevel and UnitLevel("player") or 0
	local pair = second ~= nil
	local function bar(line)
		local rank, max = C.GetSkillRank(line)
		local out = { line = line, rank = rank or 0, max = max }
		for s = current or 1, #(guide.steps or {}) do
			local step = guide.steps[s]
			if stepApplies(step) then
				local trains = {}
				for _, g in ipairs(step.goals or {}) do
					if g.t == "train" then trains[#trains + 1] = g.skillLine or false end
				end
				local mine = not pair or #trains == 0 and line == first
				for _, tl in ipairs(trains) do
					if tl == line then mine = true end
				end
				for _, g in ipairs(step.goals or {}) do
					if not out.next and type(g.untilSkill) == "number" and g.untilSkill > out.rank and (not pair or g.skillLine == line) then
						out.next = g.untilSkill
					end
					if not out.next and pair and g.t == "skill" and g.skillLine == line and type(g.level) == "number" and g.level > out.rank then
						out.next = g.level
					end
					if not out.gate and mine and g.t == "level" and type(g.level) == "number" and g.level > level then
						out.gate = { step = s, level = g.level, title = #trains > 0 and step.title or nil }
					end
				end
			end
			if out.next and out.gate then break end
		end
		return out
	end
	return bar(first), second and bar(second) or nil
end

-- A guide kind's region models for the guide window (UI/GuideFrameRegions.lua; docs/ARCHITECTURE.md, "Guide
-- kinds"): pure data, no frames, what the window, the tests and the preview read. Each region's model maker sits
-- in Engine.KindModels by its region id (Core/KindCraft.lua's profession and reputation ones, Core/KindDungeon.lua's
-- dungeon ones); it takes the step's view and the guide's kind. -> the model, or nil: the region is left out.
Engine.KindModels = Engine.KindModels or {}
function Engine.KindModel(region, view, kind)
	local f = Engine.KindModels[region]
	if not f then return nil end
	return f(view, kind or Engine.GuideKind())
end

-- What Core/KindCraft.lua reads to build the profession and reputation regions' models: this file's own view of
-- the guide, the skill, the materials and their farm spots, live (each reads the state as it is when called).
Engine.KindAccess = {
	guide = function() return guide end,
	current = function() return current end,
	player = function()
		if not player then refreshPlayer() end
		return player
	end,
	stepApplies = function(step) return stepApplies(step) end,
	goalApplies = function(goal) return goalApplies(goal) end,
	goalDone = function(s, g, goal) return goalDone(s, g, goal) end,
	skillRank = function(goal) return skillRank(goal) end,
	skillName = function(goal) return skillName(goal) end,
	rankCap = function(goal) return rankCap(goal) end,
	craftsFrom = function(goal, start, k) return Own.craftsFrom(goal, start, k) end,
	chosen = function(goal) return chosen(goal) end,
	farm = function(goal) return Own.farmView(goal) end,
	needOf = function(goal) return Own.needOf(goal) end,
	materialWay = function(goal) return Own.materialWay(goal) end,
	sectionOf = function(s) return Own.sectionOf(s) end,
	generation = function() return generation end,
}

-- Replaces the active tab's guide (opens a first tab when none is open); a
-- guide already open in another tab is selected instead of duplicated. The
-- guide replaced goes to the closed tabs, and a closed one loaded comes
-- back at the step the player was looking at (Own.replaceTab). nil closes
-- the active tab.
function Engine.SetGuide(id)
	if id ~= nil and not Guides.Get(id) then return false end
	if not ns.IsLoggedIn() then
		local s = ns.CharState()
		local list = type(s.tabs) == "table" and s.tabs or {}
		local a = math.min(math.max(tonumber(s.activeTab) or 1, 1), #list + 1)
		if id then
			list[a] = id
		else
			table.remove(list, a)
			a = math.min(a, #list)
		end
		s.tabs, s.activeTab, s.guide = list, a > 0 and a or nil, list[a]
		return true
	end
	if id == nil then
		if activeIndex > 0 then Engine.CloseTab(activeIndex) end
		return true
	end
	if guide and guide.id == id then
		evaluate()
		return true
	end
	local open = tabIndexOf(id)
	if open then
		Engine.SelectTab(open)
	elseif activeIndex == 0 then
		Engine.OpenTab(id)
	else
		Own.replaceTab(activeIndex, id, false)
		persist()
		ns.Fire("GUIDE_CHANGED", id)
		evaluate()
	end
	return true
end

---------------------------------------------------------------------------
-- Route choice API (see "Route choice" above)
---------------------------------------------------------------------------

-- Where a guide's zone art centres. A goal's place on the guide's zone map,
-- in that map's live frame (percent; its own figures when its frame is not
-- registered), or nil when it is elsewhere.
function Own.onZone(g, goal)
	if not (g.zone and goal.map == g.zone and goal.x and goal.y) then return nil end
	local x, y = goal.x, goal.y
	if goal.f then
		local C = Compat()
		local c, wx, wy = C.MapToWorld(goal.map, goal.x, goal.y, goal.f)
		if c then x, y = C.WorldToMap(c, wx, wy, goal.map) end
	end
	if x and y then return { x = x, y = y } end
	return nil
end

-- The first goal of a step placed on the guide's zone map, or nil.
local function stepFocus(g, step)
	for _, goal in ipairs(step.goals) do
		local f = Own.onZone(g, goal)
		if f then return f end
	end
	return nil
end

-- Where the guide starts: its first goal on its zone map, or nil.
Own.focusCache = setmetatable({}, { __mode = "k" })
local function zoneFocus(g)
	local f = Own.focusCache[g]
	if f == nil then
		f = false
		for _, step in ipairs(g.steps) do
			f = stepFocus(g, step) or false
			if f then break end
		end
		Own.focusCache[g] = f
	end
	return f or nil
end

-- Live-frame percent of where a guide is for this character (the guide
-- menu's zone art), or nil: its current step's place when the guide is open
-- in a tab, unfinished, and that step is on the guide's zone map; otherwise
-- where it starts (zoneFocus).
function Engine.GuideFocus(id)
	local g = id and Guides.Get(id)
	if not g then return nil end
	local open = tabIndexOf(id)
	local t = open and tabs[open]
	local step = t and t.computed ~= nil and t.current and g.steps[t.current]
	local f = step and stepFocus(g, step) or zoneFocus(g)
	if not f then return nil end
	return f.x, f.y
end

-- The guide of ours `g` goes on to for this character, as its card says
-- (GetRouteChoice): its first `next` option that is in, fits the character
-- and is no experimental offer, one whose `when` holds now first; nil at the
-- end of a line. A shared guide's other-faction lines never count.
function Own.followsOn(g)
	local first
	for _, id in ipairs(g.nextChoices or { g.next }) do
		local nxt = not Guides.ExperimentalOffer(g, id) and Guides.Get(id)
		if nxt and Guides.GuideMatches(nxt, player) then
			if Own.optionHolds(g, id) then return id end
			first = first or id
		end
	end
	return first
end

-- The guide of ours an experimental route rejoins for this character (its
-- index entry's `joins` that are in and fit), or nil: none, or several (the
-- route's end decides by level).
function Own.rejoins(e)
	local found
	for _, id in ipairs(e.joins or NONE) do
		local g = Guides.Get(id)
		if g and Guides.GuideMatches(g, player) then
			if found and found ~= id then return nil end
			found = id
		end
	end
	return found
end

-- The accepts of guide `g` this character gets, as a list of quest ids,
-- none of a dungeon run's (Own.dungeonStep: the count reads the same with
-- dungeons off); an experimental route's from the index (`questIds`, built
-- the same way), whether its guide is in or not.
function Own.optionQuests(g, e)
	if e and e.questIds then return e.questIds end
	local out = {}
	for _, step in ipairs(g.steps) do
		if Guides.Matches(step.only, player) and not Own.dungeonStep(step) then
			for _, goal in ipairs(step.goals) do
				if goal.t == "accept" and goal.quest and Guides.Matches(goal.only, player) then out[#out + 1] = goal.quest end
			end
		end
	end
	return out
end

-- Whether most of `quests` are new in Forever (NewQuests.IsNew): a zone
-- Forever added, for the ∞ mark on its card.
function Own.mostlyNew(quests)
	local N = ns.NewQuests
	if not (N and N.IsNew) or #quests == 0 then return false end
	local new = 0
	for _, q in ipairs(quests) do
		if N.IsNew(q) then new = new + 1 end
	end
	return new * 2 > #quests
end

-- What the choice after `fromId` offers this character, or nil (no choice,
-- or nothing fits): { from, fromTitle, recommended, chosen, joinsAt,
-- options = { { id, title, zone, zoneName, focusX, focusY, minLevel, maxLevel,
-- pitch, pros, cons, seconds, quests, steps, recommended, chosen, outleveled,
-- open, experimental, newInForever, thenId, thenGuideTitle, thenLevel,
-- detour }, ... } }. zone is the guide's uiMapID (for its art), focusX/Y
-- where the route starts on it (live-frame percent); newInForever: most of
-- its quests are Forever's own (Own.mostlyNew, for the ∞ mark). thenId,
-- thenGuideTitle: the guide of ours the option goes on to (Own.followsOn;
-- a shared guide's other-faction lines never count), thenLevel the level
-- the option takes the character to (its maxLevel). joinsAt: the title of
-- the guide every option goes on to, when they share one (the window says
-- so once; each card says its own "Then" only without it). An
-- experimental offer (`experimental`) reads its route from the experimental
-- index, its guide in or not: its levels run to the route's top, `quests`
-- counts the whole route's, and it goes on to the guide of ours it rejoins
-- (Own.rejoins). One that rejoins another option of the choice is a detour:
-- `detour` names the zone it travels through first (the index's `viaMap`,
-- in the client's language), when that is not the zone the character is in
-- ("A detour through Desolace"). recommended: nil when only experimental
-- offers fit.
function Engine.GetRouteChoice(fromId)
	local from = fromId and Guides.Get(fromId)
	if not (from and from.nextChoices) then return nil end
	local options = routeOptions(from)
	if #options == 0 then return nil end
	local rec = rankRoutes(options)
	local chosenId = routesTable()[from.id]
	local out = { from = from.id, fromTitle = from.title, recommended = rec and rec.guide.id, chosen = chosenId, options = {} }
	local joins, shared, offered = nil, true, {}
	for _, o in ipairs(options) do offered[o.guide.id] = true end
	local here = ns.PlayerPoint()
	for i, o in ipairs(options) do
		local g, e = o.guide, o.exp
		local thenId
		if e then thenId = Own.rejoins(e) else thenId = Own.followsOn(g) end
		if i == 1 then joins = thenId elseif thenId ~= joins then shared = false end
		local quests = Own.optionQuests(g, e)
		local focus = e and e.focus and Own.onZone(g, e.focus) or zoneFocus(g)
		local thenGuide = thenId and Guides.Get(thenId)
		local via
		if e and thenId and offered[thenId] and e.viaMap and not (here and here.map == e.viaMap) then
			via = Compat().GetMapName and Compat().GetMapName(e.viaMap) or e.via
		end
		local lo, hi = Guides.Levels(g, player and player.faction)
		local opt = {
			id = g.id, title = g.title, zone = g.zone, zoneName = g.zoneName, focusX = focus and focus.x, focusY = focus and focus.y,
			minLevel = lo, maxLevel = e and e.topLevel or hi,
			pitch = g.pitch, pros = g.pros, cons = g.cons, seconds = o.seconds, quests = #quests, steps = #g.steps,
			recommended = o == rec, chosen = g.id == chosenId, outleveled = o.outleveled, open = tabIndexOf(g.id) ~= nil,
			experimental = e ~= nil or nil, newInForever = Own.mostlyNew(quests) or nil,
			thenId = thenId, thenGuideTitle = thenGuide and thenGuide.title or nil, detour = via or nil,
		}
		opt.thenLevel = thenGuide and opt.maxLevel or nil
		out.options[i] = opt
	end
	local joinGuide = shared and joins and Guides.Get(joins)
	out.joinsAt = joinGuide and joinGuide.title or nil
	return out
end

-- Continue `fromId`'s route with `toId` (one of its options): remembered for
-- the character and loaded in place of the finished guide, else of the open
-- option being changed, else in the active tab (Own.replaceTab: the guide
-- replaced goes to the closed tabs, a closed `toId` comes back at its view).
-- Fires ROUTE_CHOSEN. An experimental offer whose guide is not in switches
-- its pack on first (Guides.SetPackShown, which loads it): no install, no
-- setting; a load a fight puts off is finished when its guides come in
-- (Own.pendingOffer, PACKS_CHANGED). -> true, or false and why (a pack that
-- could not load).
function Engine.ChooseRoute(fromId, toId)
	local from = fromId and Guides.Get(fromId)
	if not (from and toId and from.nextChoices) then return false end
	local offered = false
	for _, id in ipairs(from.nextChoices) do
		if id == toId then offered = Own.optionHolds(from, id) end
	end
	if not offered then return false end
	local to = Guides.Get(toId)
	if not to then
		local e = Guides.ExperimentalOffer(from, toId) and Guides.Experimental(toId)
		if not (e and Guides.ExperimentalLoadable(toId)) then return false end
		-- Remembered before the load, so the evaluation the pack's arrival
		-- runs continues there instead of asking again.
		local before = routesTable()[fromId]
		routesTable()[fromId] = toId
		Guides.SetPackShown(e.pack, true)
		to = Guides.Get(toId)
		if not to then
			if Guides.ExperimentalLoadable(toId) and ns.Guides.PackShown(e.pack) then
				Own.pendingOffer = { from = fromId, to = toId }
				return true
			end
			routesTable()[fromId] = before
			local r = Guides.Pack(e.pack)
			return false, r and r.reason or nil
		end
	end
	Own.pendingOffer = nil
	routesTable()[fromId] = toId
	if not ns.IsLoggedIn() then return true end
	local index = tabIndexOf(toId)
	if index then
		Engine.SelectTab(index)
	else
		index = tabIndexOf(fromId)
		if not index then
			for _, id in ipairs(from.nextChoices) do
				index = tabIndexOf(id)
				if index then break end
			end
		end
		if not index and activeIndex == 0 then
			Engine.OpenTab(toId)
		else
			Own.replaceTab(index or activeIndex, toId, true)
			activeIndex = index or activeIndex
			useActive()
			persist()
			ns.Fire("GUIDE_CHANGED", toId)
			evaluate()
		end
	end
	ns.Fire("ROUTE_CHOSEN", fromId, toId)
	return true
end

-- The experimental offer chosen while its pack's load waited for a fight to
-- end (Engine.ChooseRoute): made once its guides are in.
function Own.takePendingOffer()
	local p = Own.pendingOffer
	if not (p and Guides.Get(p.to)) then return end
	Own.pendingOffer = nil
	Engine.ChooseRoute(p.from, p.to)
end

-- Dungeons in the route (`when dungeon`): a leveling guide picks up a
-- dungeon's quests on stops it makes anyway, runs it at its door and hands
-- the quests in later behind `when complete`, all steps compiled into the one
-- route; the player's answer only makes some of them apply, so no step index
-- ever moves. By the instance's Map id (Own.dungeonAnswer): the character's
-- answer for one dungeon, else "Dungeons in my route" (behavior.dungeons:
-- Skip / Ask me / Run them; Skip by default). A change re-evaluates the guides at once; a
-- step the route has passed keeps its stored outcome (Own.latchWhen), so an
-- answer given mid-guide never re-opens a pick-up behind the live step.
function Engine.DungeonChosen(map)
	return Own.dungeonAnswer(map) == true
end

-- Whether dungeons in the route are offered at all (ns.dungeonRoute, Core/Init.lua):
-- off, every dungeon is skipped and no window offers the choice.
function Engine.DungeonRouteOn() return ns.dungeonRoute == true end

-- true (run it), false (skip it) or nil (ask), as the route reads it.
function Engine.DungeonAnswer(map) return Own.dungeonAnswer(map) end

-- The answer for one dungeon: true runs it, false skips it, nil follows the
-- answer for every dungeon (behavior.dungeons). Never Run for a city dungeon
-- of the other faction (Engine.EnemyCityDungeon). Nothing while dungeons in the
-- route are held back (Engine.DungeonRouteOn): the saved answers stay as they are.
function Engine.ChooseDungeon(map, answer)
	if not ns.dungeonRoute or type(map) ~= "number" or (answer ~= nil and answer ~= true and answer ~= false) then return end
	if answer == true and Engine.EnemyCityDungeon(map) then return end
	ns.CharState().dungeons[map] = answer
	Own.dungeonGen = Own.dungeonGen + 1
	ns.Fire("DUNGEON_ANSWERED", map, answer)
	requestUpdate()
end

-- The run of a dungeon (`when dungeon` with an `enter` goal, the compiled
-- run step of the injection pattern): its `dungeon` predicate, or nil.
function Own.dungeonRunOf(step)
	local p
	for _, w in ipairs(step.when or NONE) do
		if w.k == "dungeon" and not w.neg then p = w break end
	end
	if not p then return nil end
	for _, goal in ipairs(step.goals) do
		if goal.t == "enter" then return p end
	end
	return nil
end

-- The quests the guide's `when dungeon` steps for map take: { q = title },
-- and how many.
function Own.dungeonQuests(map)
	local out, n = {}, 0
	for _, step in ipairs(guide.steps) do
		for _, p in ipairs(Guides.Matches(step.only, player) and step.when or NONE) do
			if p.k == "dungeon" and not p.neg and p.map == map then
				for _, goal in ipairs(step.goals) do
					if goal.t == "accept" and goal.quest and not out[goal.quest] and goalApplies(goal) then
						out[goal.quest] = questTitle(goal)
						n = n + 1
					end
				end
				break
			end
		end
	end
	return out, n
end

-- What the window says about dungeon predicate p from step `from`: { map,
-- name (the client's language when it has one), quests (how many the route
-- picks up for it), runIn (steps for this character from `from` to its run,
-- nil with no run ahead) }.
function Own.dungeonInfo(p, from)
	local N = ns.Names
	local _, n = Own.dungeonQuests(p.map)
	local runIn, count = nil, 0
	for s = from + 1, #guide.steps do
		local step = guide.steps[s]
		if Guides.Matches(step.only, player) then count = count + 1 end
		local r = Own.dungeonRunOf(step)
		if r and r.map == p.map then
			runIn = count
			break
		end
	end
	return { map = p.map, name = (N and N.Instance and N.Instance(p.map)) or p.name, quests = n, runIn = runIn }
end

-- The dungeon the live step waits on (`when dungeon`, not answered, with
-- something to do now: Own.dungeonPending), as Own.dungeonInfo, or nil. The
-- window asks Run it / Skip it (Engine.ChooseDungeon).
function Engine.DungeonQuestion()
	local step = guide and computed and guide.steps[computed]
	local p = step and Own.dungeonPending(step)
	if not p then return nil end
	return Own.dungeonInfo(p, computed)
end

-- The live step is a chosen dungeon's run (Own.dungeonRunOf): its
-- Own.dungeonInfo, for the window's "No group? Skip it", or nil.
function Engine.DungeonRun()
	local step = guide and computed and guide.steps[computed]
	local p = step and Own.dungeonRunOf(step)
	if not (p and Own.dungeonAnswer(p.map) == true) then return nil end
	return Own.dungeonInfo(p, computed)
end

-- "Start looking for a group": a chosen dungeon's run is 1 to DUNGEON_SOON
-- open steps ahead of the live step (steps that apply, not skipped, not
-- done). Its Own.dungeonInfo with `steps` (how many), or nil.
Own.DUNGEON_SOON = 6
function Engine.DungeonSoon()
	if not (guide and computed) then return nil end
	local steps, n = guide.steps, 0
	for s = computed + 1, #steps do
		local step = steps[s]
		if stepApplies(step) and not isSkipped(s) and not stepDone(s) then
			n = n + 1
			if n > Own.DUNGEON_SOON then return nil end
			local p = Own.dungeonRunOf(step)
			if p and Own.dungeonAnswer(p.map) == true then
				local info = Own.dungeonInfo(p, computed)
				info.steps = n
				return info
			end
		end
	end
	return nil
end

-- "No group? Skip it" at a dungeon's run: answers it Skip for this
-- character, as the setting would, so the run and the dungeon's other steps
-- ahead stop applying and the route goes on with the next step; steps passed
-- keep their stored outcome. Its quests stay in the log (their hand-ins are
-- behind `when complete`, so they pass unless the quest gets done anyway).
-- -> the titles of the dungeon's quests still in the log, in quest id order.
function Engine.SkipDungeon(map)
	if type(map) ~= "number" or not guide then return {} end
	local quests = Own.dungeonQuests(map)
	local ids, kept, C = {}, {}, Compat()
	for q in pairs(quests) do
		if C.IsOnQuest(q) then ids[#ids + 1] = q end
	end
	table.sort(ids)
	for i, q in ipairs(ids) do kept[i] = quests[q] end
	Engine.ChooseDungeon(map, false)
	return kept
end

-- The dungeons the guides for this character have `when dungeon` steps for
-- (not negated): { [map] = true }. For the Options list, which offers only
-- these. A guide whose steps are not read yet is searched in its source
-- (the compiler writes `{ k = "dungeon", name = "...", map = N }`, a
-- negated one with `neg = true` after `k`), so nothing is loaded for it.
-- Counted again only when the guides registered change (a pack loaded): the
-- settings ask for every dungeon's row. None while dungeons in the route are
-- held back (Engine.DungeonRouteOn), so nothing offers them.
Own.guideDungeons = nil -- { n = guides listed, out }
function Engine.GuideDungeons()
	if not ns.dungeonRoute then return {} end
	if not player then refreshPlayer() end
	local list = Guides.List()
	local cached = Own.guideDungeons
	if cached and cached.n == #list then return cached.out end
	local out = {}
	for _, h in ipairs(list) do
		local g = Guides.Get(h.id)
		local src = g and rawget(g, "steps") == nil and rawget(g, "stepsSrc")
		if g and Guides.GuideMatches(g, player) and type(src) == "string" then
			if src:find('k = "dungeon"', 1, true) then
				for map in src:gmatch('{ k = "dungeon", name = "[^"]*", map = (%d+)') do out[tonumber(map)] = true end
			end
		elseif g and Guides.GuideMatches(g, player) then
			for _, step in ipairs(g.steps) do
				for _, p in ipairs(step.when or NONE) do
					if p.k == "dungeon" and not p.neg and type(p.map) == "number" then out[p.map] = true end
				end
			end
		end
	end
	-- Never a city dungeon of the other faction (Engine.EnemyCityDungeon).
	for map in pairs(out) do
		if Engine.EnemyCityDungeon(map) then out[map] = nil end
	end
	Own.guideDungeons = { n = #list, out = out }
	return out
end

-- The group quest the live step waits on (`when group`, unanswered): its
-- quest id and title in the client's language (questTitle: the step's goal
-- for it, else the guide's accept, else the step's title), or nil. #3015: the
-- banner showed the guide's English title beside the goal's translated one.
-- An escort the player chooses (Own.escortChoice, #3439) adds a third value:
-- { escort = true, text = Engine.EscortNote(q) }, for the banner's own words.
function Engine.GroupQuestion()
	local step = guide and computed and guide.steps[computed]
	local q = step and Own.groupPending(step)
	if not q then return nil end
	local info = Own.escortChoice(q) and { escort = true, text = Engine.EscortNote(q) } or nil
	for _, goal in ipairs(step.goals) do
		if goal.quest == q and goal.title then return q, questTitle(goal), info end
	end
	local a = layoutOf(guide).accepts[q]
	return q, (a and questTitle(a[1].goal)) or step.title, info
end

-- What an escort the player chooses (#3439) asks of them, in one line: how
-- long players' runs of it take and how often they fail (the accept's
-- compiled `escortSecs` and `escortFail`, from players' recordings), and
-- that the route does without it: "Escort, about 12 min; 1 in 3 runs fails.
-- Optional: the route doesn't need it." Without recordings: "Escort.
-- Optional: ...". nil for any other quest.
function Engine.EscortNote(q)
	if not Own.escortChoice(q) then return nil end
	local a = layoutOf(guide).accepts[q]
	local goal = a and a[1].goal or NONE
	local secs, fail = tonumber(goal.escortSecs), tonumber(goal.escortFail)
	local head = secs and L["Escort, about %d min"]:format(math.max(1, math.floor(secs / 60 + 0.5))) or L["Escort"]
	if fail and fail >= 0.05 then
		local one = math.max(2, math.floor(1 / fail + 0.5))
		head = L["%s; 1 in %d runs fails"]:format(head, one)
	end
	return L["%s. Optional: the route doesn't need it."]:format(head)
end

-- The group quest the live step takes the player to because the answer is
-- "do" (`when group`, per character or behavior.groupQuests), while it still
-- has work (Own.groupOpen): its id and title, or nil. The banner offers
-- "No group? Skip it" there, so a "do" answer is never final.
function Engine.GroupDoing()
	local step = guide and computed and guide.steps[computed]
	if not step or step.along then return nil end
	for _, p in ipairs(step.when or NONE) do
		if p.k == "group" and not p.neg and Own.groupAnswer(p.q) == "do" and Own.groupOpen(step, p.q) then
			for _, goal in ipairs(step.goals) do
				if goal.quest == p.q and goal.title then return p.q, questTitle(goal) end
			end
			local a = layoutOf(guide).accepts[p.q]
			return p.q, (a and questTitle(a[1].goal)) or step.title
		end
	end
	return nil
end

-- Whether an escort runs: Own.escortUnderway, in any step of the loaded
-- guide (#5446), its quest in the log and not failed (the escorted NPC walks
-- from the accept on). The travel planner walks then: a Hearthstone,
-- teleport, flight or ride leaves the NPC behind and fails the quest.
function Engine.EscortRunning()
	return Own.escortUnderway() ~= nil
end

-- The group quests (`when group`) of the guides for this character (the
-- guide's faction, races and classes, the step's `only`), and the escorts
-- they leave to the player (Own.escortChoice, #3439: `escort = true`):
-- { { quest, title, escort } }, each quest once, in guide and step order,
-- titled in the client's language (Names.Quest) where it knows them, else as
-- the guide has them (#3015). For the Options list and Install's Groups
-- page, which asks on each layout (after every fight while it waits): kept
-- while the guides listed (each guide table, and whether it is read in) and
-- the character's faction, race and class stay the same. Read-only.
function Engine.GroupQuests()
	if not player then refreshPlayer() end
	local list = Guides.List()
	local c = Own.groupQuestsKept
	if c and c.faction == player.faction and c.race == player.race and c.class == player.class and c.n == #list then
		local same, gs = true, c.gs
		for i, h in ipairs(list) do
			local g = Guides.Get(h.id)
			if gs[2 * i - 1] ~= (g or false) or gs[2 * i] ~= (g and rawget(g, "steps") == nil and type(rawget(g, "stepsSrc")) == "string" or false) then
				same = false
				break
			end
		end
		if same then return c.out end
	end
	local out, seen, gs = {}, {}, {}
	for i, h in ipairs(list) do
		local g = Guides.Get(h.id)
		gs[2 * i - 1], gs[2 * i] = g or false, g and rawget(g, "steps") == nil and type(rawget(g, "stepsSrc")) == "string" or false
		-- A race part's guide not read in lists them in its header.
		if g and Guides.GuideMatches(g, player) and rawget(g, "steps") == nil and type(rawget(g, "stepsSrc")) == "string" then
			for _, gq in ipairs(type(g.groupQuests) == "table" and g.groupQuests or NONE) do
				if type(gq) == "table" and type(gq.quest) == "number" and not seen[gq.quest] then
					seen[gq.quest] = true
					out[#out + 1] = { quest = gq.quest, title = ns.Names.Quest(gq.quest) or gq.title, escort = gq.escort == true or nil }
				end
			end
		elseif g and Guides.GuideMatches(g, player) then
			local escorts = layoutOf(g).escorts
			for _, step in ipairs(g.steps) do
				local mine = Guides.Matches(step.only, player)
				for _, p in ipairs(mine and step.when or NONE) do
					if p.k == "group" and not seen[p.q] then
						seen[p.q] = true
						local title
						for _, goal in ipairs(step.goals) do
							if goal.quest == p.q and goal.title then title = goal.title break end
						end
						out[#out + 1] = { quest = p.q, title = ns.Names.Quest(p.q) or title or step.title }
					end
				end
				for _, goal in ipairs(mine and step.goals or NONE) do
					local q = goal.t == "accept" and goal.quest
					if q and escorts[q] and not seen[q] and Guides.Matches(goal.only, player) then
						seen[q] = true
						out[#out + 1] = { quest = q, title = ns.Names.Quest(q) or goal.title or step.title, escort = true }
					end
				end
			end
		end
	end
	Own.groupQuestsKept = { faction = player.faction, race = player.race, class = player.class, n = #list, gs = gs, out = out }
	return out
end

-- The player's answer for group quest q: "do", "skip", or nil to ask again.
-- Per character, for every guide (CharState().groupQuests); a quest not
-- answered takes behavior.groupQuests ("do", "skip"; "ask": nil).
function Engine.GroupAnswer(q) return Own.groupAnswer(q) end

function Engine.AnswerGroup(q, answer)
	if type(q) ~= "number" or (answer ~= nil and answer ~= "do" and answer ~= "skip") then return end
	-- The question the live step waits on, answered: the window just showed it, so
	-- passing its steps needs no notice (Own.queueGroupSkips).
	if Engine.GroupQuestion() == q then Own.groupAsked[q] = true end
	ns.CharState().groupQuests[q] = answer
	Own.hereDirty = true
	-- The level sums leave a skipped escort out (Engine.EscortSkipped).
	if ns.Levels and ns.Levels.Invalidate then ns.Levels.Invalidate() end
	requestUpdate()
end

-- Whether guide g leaves quest q out because the player chose to skip it as
-- an escort (Own.escortChoice, #3439): its XP is not the route's
-- (Levels.ForGuide).
function Engine.EscortSkipped(g, q)
	return type(g) == "table" and type(g.steps) == "table" and q ~= nil and layoutOf(g).escorts[q] == true and Own.groupAnswer(q) == "skip"
end

-- The quest the active guide holds for the player's answer (it left the log
-- after the route had passed its accept, Own.holdLost, or one kept for this
-- guide was abandoned, Own.retakeAsk): its id and title (its accept's, else
-- its hand-in's), the lowest id first, or nil.
function Engine.LostQuestion()
	local all = guide and ns.CharState().lostQuests
	local mine = all and all[guide.id]
	if not mine then return nil end
	local q
	for id in pairs(mine) do
		if not q or id < q then q = id end
	end
	local l = layoutOf(guide)
	local a = l.accepts[q] or l.turnins[q]
	return q, a and questTitle(a[1].goal) or nil
end

-- The answer for a held quest: "back" lets the route go back to its giver
-- (one this guide does not take is brought in from the guide that does,
-- Own.retake), "skip" skips it and the quests that follow from it
-- (Engine.SkipQuest).
function Engine.AnswerLost(q, answer)
	local all = ns.CharState().lostQuests
	if type(q) ~= "number" or not all or (answer ~= "back" and answer ~= "skip") then return end
	Own.removed[q] = nil
	for id, mine in pairs(all) do
		mine[q] = nil
		if not next(mine) then all[id] = nil end
	end
	if not next(all) then ns.CharState().lostQuests = nil end
	if answer == "skip" then
		Engine.SkipQuest(q, true)
	else
		placing = nil
		if guide and not Own.takesItself(q) then Own.retake(q) end
		evaluate()
	end
end

-- The active tab's finished guide when its route choice waits for the
-- player, else nil.
function Engine.PendingRouteChoice()
	if not (guide and guide.nextChoices) or computed ~= nil or current ~= nil then return nil end
	if not player then refreshPlayer() end
	local _, asks = routeNext(guide)
	return asks and guide.id or nil
end

-- Whether `fromId`'s `next` offers `toId` now: one of its guides, and its
-- `when`, if any, holds (Own.optionHolds). Guides.OfferedBy and the guide
-- menu ask this.
function Engine.RouteOffered(fromId, toId)
	local from = fromId and Guides.Get(fromId)
	if not (from and toId) then return false end
	local listed = from.next == toId
	for _, id in ipairs(from.nextChoices or NONE) do
		if id == toId then listed = true end
	end
	return listed and Own.optionHolds(from, toId)
end

-- Whether the player reached the end of leveling guide `id` (Own.noteEnd;
-- per character): the guide window then offers the next guide.
function Engine.GuideEnded(id)
	return id ~= nil and ns.CharState().guideEnds[id] == true
end

-- Start the guide that follows `fromId` now (Engine.NextGuide) in fromId's
-- tab, as the hand-off does by itself (the catch-up may pass it whole and go
-- on), and make that tab the active one; a next guide already open in a tab
-- is selected instead, and with fromId in no tab it opens in a new one. The
-- guide-end window's Start and the guide window's banner. False with no next
-- guide, or a route choice to make first (Engine.GetRouteChoice).
function Engine.StartNext(fromId)
	local nextId = Engine.NextGuide(fromId)
	if not (nextId and Guides.Get(nextId) and ns.IsLoggedIn()) then return false end
	local open = tabIndexOf(nextId)
	if open then
		Engine.SelectTab(open)
		return true
	end
	local index = tabIndexOf(fromId)
	if not index then return Engine.OpenTab(nextId, true, true) ~= nil end
	use(tabs[index])
	Own.opened[fromId] = nil
	completedFired[nextId] = nil
	resetLoaded(nextId, true)
	activeIndex = index
	useActive()
	persist()
	ns.Fire("GUIDE_CHANGED", nextId)
	evaluate()
	return true
end

-- The guide Polestar goes on with after `fromId` now (as at its hand-off),
-- or nil: none is offered, or the player has to choose first.
function Engine.NextGuide(fromId)
	local from = fromId and Guides.Get(fromId)
	if not from then return nil end
	if not player then refreshPlayer() end
	local id, asks = routeNext(from)
	if asks then return nil end
	return id
end

-- Fresh start (#1562): a character who opens a leveling guide without the
-- guides before it misses the quest XP that follows on from them (the
-- quests Own.feederPlan leaves out, and the hand-ins of quests they take).
-- The guide's compiled `fresh` header (docs/GUIDE_FORMAT.md, "What the
-- compiler fills in") says how much: `share` percent of its quest XP `xp`
-- hinges on `needs`, quests of earlier guides, most of them `from`'s. For
-- this character the share left is scaled by the part of `needs` neither
-- done, in the log nor taken on the way (a feeder step of the guide's plan),
-- nor grey for them, each weighted by the XP it pays at their level
-- (Levels.Share; #3879: a level 25 told 42% follows on from the Barrens'
-- level 18-23 quests, some grey or paying less; the quest's level from
-- `from`'s accept, Levels.QuestLevel). From FRESH_NOTE (30)
-- percent (whole percent: 29.75 counts as 30), below the guide's top level,
-- with `from` a guide for this character: { guideId, from, fromTitle, share
-- (whole percent) } | nil. Guides.Suggestions ranks such a guide lower.
function Engine.FreshFor(g)
	local FRESH_NOTE = 30
	local f = type(g) == "table" and g.fresh
	if type(f) ~= "table" or type(f.share) ~= "number" or type(f.from) ~= "string" then return nil end
	if not (g.category == nil or g.category == "Leveling") then return nil end
	if not player then refreshPlayer() end
	local lvl = player.level or 1
	local _, top = Guides.Levels(g, player.faction)
	if type(top) == "number" and lvl >= top then return nil end
	local from = Guides.Get(f.from)
	if not (from and Guides.GuideMatches(from, player)) then return nil end
	-- Taken on the way: the accepts of the feeder steps the guide's plan put in.
	local onWay = NONE
	if g.base then
		onWay = {}
		for _, step in ipairs(g.steps) do
			if step.feeder then
				for _, goal in ipairs(step.goals) do
					if goal.t == "accept" and goal.quest then onWay[goal.quest] = true end
				end
			end
		end
	end
	local C = Compat()
	local needs, left = type(f.needs) == "table" and f.needs or NONE, {}
	for _, q in ipairs(needs) do
		if not (questDone(q) or C.IsOnQuest(q) or onWay[q]) then left[#left + 1] = q end
	end
	local function shareOf(n) return #needs > 0 and f.share * n / #needs or f.share end
	if math.floor(shareOf(#left) + 0.5) < FRESH_NOTE then return nil end
	-- Only now the levels: they read `from`'s steps (loaded for this, given back after).
	local Lv, worth = ns.Levels, 0
	for _, q in ipairs(left) do
		local qlvl = Lv and Lv.QuestLevel and Lv.QuestLevel(q, from)
		if not qlvl then
			worth = worth + 1
		elseif not C.IsQuestTrivial(qlvl, lvl) then
			worth = worth + (Lv.Share and Lv.Share(lvl, qlvl) or 1)
		end
	end
	if not Engine.TabIds()[from.id] then Guides.Release(from.id) end
	local share = math.floor(shareOf(worth) + 0.5)
	if share < FRESH_NOTE then return nil end
	return { guideId = g.id, from = f.from, fromTitle = from.title or f.from, share = share }
end

-- The active guide's fresh-start note (Engine.FreshFor) once the quest log is
-- in, while the live step is in the guide's first third (later the player
-- has seen what it holds), or nil. The guide window's banner shows it.
function Engine.FreshStart()
	if not (guide and computed and logReady) then return nil end
	if computed > math.max(3, #guide.steps / 3) then return nil end
	return Engine.FreshFor(Guides.Get(guide.id) or guide)
end

-- The choice that offers guide `id` to this character (to change route), or nil.
function Engine.RouteChoiceFor(id)
	local from = id and choiceOffering(id)
	return from and from.id or nil
end

-- `/polestar path`: the waiting choice of the active tab, else the choice that
-- offered the active guide. Fires ROUTE_CHOICE; returns the from-guide id or nil.
function Engine.OfferRouteChoice()
	local fromId = Engine.PendingRouteChoice() or (guide and Engine.RouteChoiceFor(guide.id))
	if fromId then ns.Fire("ROUTE_CHOICE", fromId) end
	return fromId
end

function Engine.GetStepIndex() return current end

function Engine.GetStepCount() return guide and #guide.steps or 0 end

-- A step whose only goals for this character are `hearth` (0.3.3, Fitz):
-- hearthing is no step of its own. The arrow's route to the next step's work
-- takes the Hearthstone when it clearly pays (Nav/Travel.lua, HEARTH_MARGIN
-- and HEARTH_MIN_TRIP), wherever it is bound. `sethome` stays a step.
-- `who`: another character's class, race and faction (Engine.StepHiddenFor),
-- the player's by default.
function Own.hearthOnly(step, who)
	who = who or player
	local any = false
	for _, goal in ipairs(step.goals) do
		if Guides.Matches(goal.only, who) then
			if goal.t ~= "hearth" then return false end
			any = true
		end
	end
	return any
end

---------------------------------------------------------------------------
-- Flights the travel route takes better (#1191, #1212). A travel step holds,
-- for the character, nothing open but gotos and a `fly` (a flight step: the
-- walk to a flight master and the flight) or gotos alone (a walk): it is a
-- way to the work after it, not work of its own. With the travel planner on
-- and leading on Polestar's own arrow (nav.travel and nav.arrow on, neither
-- TomTom's arrow nor a hand-off to another addon; Own.plannerFlies):
--   * a flight step's arrow leads to the flight's end, a node the character
--     knows, so the route flies there from whichever flight master reaches
--     it soonest, in one flight, instead of walking or flying to the flight
--     master the guide names first (Own.flyAim);
--   * a travel step passes when the next open step after it, past walks on
--     the same continent, is another flight step: the stop in between holds
--     nothing left to do for this character (its work done, skipped, given
--     up or for other characters), so the route flies on directly
--     (Own.flightOn);
--   * a flight step whose next open step is work passes, with the walks
--     between, when the planner gets to that work at least FLY_MARGIN
--     sooner without landing at the flight's end first: a nearer flight
--     master the character knows (Thunder Bluff for the Earthen Ring, not
--     Camp Taurajo), or a stop whose own work is behind the player. Judged
--     once when the route reaches the step (Own.flightJudged), until the
--     character learns a flight path.
--   * a walk passes when the stop it leads to holds nothing for this
--     character: their steps there up to their next travel step all done
--     or not applying now, whatever comes after (#1596, Own.stopEmpty).
-- A flight step whose landing the character has no flight path to yet (a
-- guide loaded mid-level that flies where they have never been) leads, with
-- the planner on, to the landing as travel: its arrow and its goal read "Go
-- to", the route walks, sails or takes the flights the character knows, and
-- the goal is done on arriving there or once that flight path is learned
-- (Own.unknownLanding, Own.landingReached); so too with no arrow at all
-- (nav.arrow off, Own.travelsToLanding: #2260, "Fly to Astranaar" at
-- Auberdine's flight master with no flight path there and no way on said).
-- A landing it may have though Polestar doesn't know it (Nav.TaxiMaybe: no
-- flight map opened on that continent yet, #1795) stays a flight: the
-- planner flies there at a cost. With the planner off the guide's steps hold
-- as written, and with TomTom's arrow a landing not known does too (#1756).
-- Handed to Shortest Path Forever, a landing not known leads there as travel
-- (#4192: "Fly to Nethergarde Keep" without that flight path sent the hand-off
-- to Morgan's Vigil's flight master): the hand-off plans its own way to it.
---------------------------------------------------------------------------

Own.FLY_MARGIN, Own.FLY_SHARE = 60, 0.1 -- seconds, and share of the trip via the flight's end
Own.flyVerdicts = setmetatable({}, { __mode = "k" }) -- guide -> { [step] = { passed, known } }

-- The travel route leads, on Polestar's own arrow: the route's legs ("Walk to
-- the flight master", "Fly to ...") show only there. TomTom's arrow and the
-- hand-off to Shortest Path Forever get the target alone.
function Own.plannerFlies()
	local nav = ns.Nav
	return ns.Get("nav.arrow") ~= false and Own.travelsToLanding() and not (nav.HandedOff and nav.HandedOff())
end

-- A flight step to a landing the character has no flight path to leads there
-- as travel (Own.unknownLanding): the planner on and TomTom's arrow not
-- leading; Polestar's own arrow on (Own.plannerFlies) or off, or the way
-- handed to Shortest Path Forever.
function Own.travelsToLanding()
	local nav = ns.Nav
	if not (nav and nav.GetKnownTaxiNodes and nav.GetTaxiNode and ns.Get("nav.travel")) then return false end
	return not (nav.UsingTomTomArrow and nav.UsingTomTomArrow())
end

-- "fly", "walk" or nil: step s's open goals for the character are travel
-- only, with a flight among them ("fly") or gotos alone ("walk"); nil with
-- other work open, or nothing open. A step with no `fly` or `goto` goal at
-- all is nil without asking its goals (Own.hasTravel): the progress count
-- asks every step ahead through stepDone's travel checks.
Own.travelSteps = setmetatable({}, { __mode = "k" }) -- step -> whether it has a fly or goto goal
function Own.hasTravel(step)
	local has = Own.travelSteps[step]
	if has == nil then
		has = false
		for _, goal in ipairs(step.goals) do
			if goal.t == "fly" or goal.t == "goto" then
				has = true
				break
			end
		end
		Own.travelSteps[step] = has
	end
	return has
end
function Own.transitKind(s)
	local step = guide.steps[s]
	if not Own.hasTravel(step) then return nil end
	local m = Own.passMemo
	if m then
		local r = m.transit[s]
		if r == nil then
			r = Own.transitKindLive(s, step) or false
			m.transit[s] = r
		end
		return r or nil
	end
	return Own.transitKindLive(s, step)
end
function Own.transitKindLive(s, step)
	local kind
	for g, goal in ipairs(step.goals) do
		if blocks(goal) and goalApplies(goal) and not unavailableFor(goal) and not Own.goalSkipped(s, g) and not goalDone(s, g, goal) then
			local t = goal.t
			if t == "fly" then
				kind = "fly"
			elseif t == "goto" then
				kind = kind or "walk"
			else
				return nil
			end
		end
	end
	return kind
end

-- The flight step s's open `fly` goal and its index.
function Own.flyGoal(s)
	for g, goal in ipairs(guide.steps[s].goals) do
		if goal.t == "fly" and goalApplies(goal) and not goalDone(s, g, goal) then return goal, g end
	end
	return nil
end

-- The taxi node id a `fly` goal lands at for the character: its compiled
-- `node`, else the one of its town serving their faction (Nav.FindTaxiNode;
-- #3922: Mount Hyjal's "Fly to Everlook", for both factions, has one flight
-- master per side and so no compiled node, and led nowhere: no arrow, no
-- planner, the step as written). nil when none.
function Own.flyNodeId(goal)
	if not goal then return nil end
	if goal.node then return goal.node end
	local nav = ns.Nav
	return goal.t == "fly" and nav and nav.FindTaxiNode and nav.FindTaxiNode(goal.location) or nil
end

-- The taxi node a `fly` goal lands at (Nav/Travel.lua's data), while the
-- character knows it; else nil.
function Own.knownLanding(goal)
	local nav = ns.Nav
	local id = Own.flyNodeId(goal)
	local node = id and nav.GetTaxiNode(id)
	return node and nav.GetKnownTaxiNodes()[id] and node or nil
end

-- The landing node of a `fly` goal the character does not know and may not
-- have (Nav.TaxiMaybe), while it is led to as travel (Own.travelsToLanding);
-- else nil.
function Own.unknownLanding(goal)
	if not (goal and goal.t == "fly" and Own.travelsToLanding()) then return nil end
	local id = Own.flyNodeId(goal)
	if not id then return nil end
	local nav = ns.Nav
	if nav.GetKnownTaxiNodes()[id] or (nav.TaxiMaybe and nav.TaxiMaybe(id)) then return nil end
	local node = nav.GetTaxiNode(id)
	return node and node.map and node.x and node.y and node or nil
end

-- The landing node of a `fly` goal the character may have though Polestar
-- doesn't know it (Nav.TaxiMaybe, #1795), while the planner leads; else nil.
-- Led to and arrived at like a known landing (Own.flyAimed, Own.landingNode).
function Own.maybeLanding(goal)
	if not (goal and goal.t == "fly" and Own.plannerFlies()) then return nil end
	local id = Own.flyNodeId(goal)
	local nav = ns.Nav
	if not (id and nav.TaxiMaybe and nav.TaxiMaybe(id)) then return nil end
	local node = nav.GetTaxiNode(id)
	return node and node.map and node.x and node.y and node or nil
end

-- `fly` goals the arrow led to as travel (Own.flyAim): learning their flight
-- path finishes them.
Own.ledAsTravel = setmetatable({}, { __mode = "k" })

-- A `fly` goal led as travel is done: arrived at its landing (a goto's
-- radius, Own.arriveStep) or its flight path learned since.
function Own.landingReached(goal)
	if arrived[goal] then return true end
	local nav = ns.Nav
	local id = Own.ledAsTravel[goal] == true and Own.flyNodeId(goal)
	return id and nav and nav.GetKnownTaxiNodes and nav.GetKnownTaxiNodes()[id] and true or false
end

-- The continent travel step s starts on (its first open goal) or, with
-- `last`, ends on (its last: a flight's end, a walk's last goto).
function Own.transitContinent(s, last)
	local goals, c = guide.steps[s].goals, nil
	for g, goal in ipairs(goals) do
		if blocks(goal) and goalApplies(goal) and not goalDone(s, g, goal) then
			local here
			if goal.t == "fly" then
				local id = Own.flyNodeId(goal)
				local node = id and ns.Nav.GetTaxiNode(id)
				here = node and node.c
			elseif goal.t == "goto" and goal.map and goal.x and goal.y then
				here = Compat().MapToWorld(goal.map, goal.x, goal.y, goal.f)
			end
			if here then
				if not last then return here end
				c = here
			end
		end
	end
	return c
end

-- The next open step after s past the walks on its continent, and its
-- transit kind (nil: work).
function Own.travelOnto(s)
	local steps = guide.steps
	local c = Own.transitContinent(s, true)
	for n = s + 1, #steps do
		local step = steps[n]
		if stepApplies(step) and not isSkipped(n) and not step.along and not step.via then
			local kind = Own.transitKind(n)
			if kind == "fly" or (kind == "walk" and Own.transitContinent(n, false) ~= c) then return n, kind end
			if kind == "walk" then
				c = Own.transitContinent(n, true)
			elseif not stepDone(n) then
				return n, nil
			end
		end
	end
	return nil
end

-- Travel step s passes: another flight follows with nothing open between.
function Own.flightOn(s)
	local n, kind = Own.travelOnto(s)
	if kind ~= "fly" or Own.transitContinent(n, false) ~= Own.transitContinent(s, true) then return false end
	return Own.knownLanding((Own.flyGoal(n))) ~= nil
end

-- How many flight paths the character knows (a verdict holds until it changes).
function Own.knownCount()
	local n = 0
	for _ in pairs(ns.Nav.GetKnownTaxiNodes()) do n = n + 1 end
	return n
end

-- Step s's verdict, while it holds (see above), or nil.
function Own.flyVerdict(s)
	local v = Own.flyVerdicts[guide]
	v = v and v[s]
	return v and v.known == Own.knownCount() and v or nil
end

-- Whether travel step s passes (stepDone).
function Own.flightPassed(s)
	if not (guide and Own.plannerFlies() and Own.transitKind(s)) then return false end
	if Own.flightOn(s) then return true end
	local v = Own.flyVerdict(s)
	return v ~= nil and v.passed
end

-- Step `step`'s travel as written for the character, done or not: "fly" or
-- "walk" when every goal for them (notes aside) is a goto or a fly; else nil.
function Own.writtenTravel(step)
	local kind
	for _, goal in ipairs(step.goals) do
		local t = goal.t
		if t ~= "note" and Guides.Matches(goal.only, player) then
			if t == "fly" then
				kind = "fly"
			elseif t == "goto" then
				kind = kind or "walk"
			else
				return nil
			end
		end
	end
	return kind
end

-- Step n has optional work still to do for the character (a riding trainer,
-- a vendor): a stop made for it, which a walk there keeps.
function Own.optionalOpen(n)
	for g, goal in ipairs(guide.steps[n].goals) do
		if goal.optional and goal.t ~= "note" and goalApplies(goal) and not unavailableFor(goal)
			and not Own.goalSkipped(n, g) and not goalDone(n, g, goal) then
			return true
		end
	end
	return false
end

-- A walk to a stop that holds nothing for the character (#1596): walk step s
-- (or a run of walks) is followed by steps of their own written with work (a
-- hand-in, a flight path, training), and every one of them, up to their next
-- travel step, is done, skipped or does not apply now (a false `when`, a
-- flight path known, quests not in the log); optional work still open keeps
-- the stop. A skipped step counts like one that does not apply: the route
-- stores a `when` that fails as it passes a step (Own.latchWhen, "skipped"),
-- so the same stop reads empty on the next evaluation and after a reload
-- (Horde Felwood 50-60's Runecloth turn-ins, 0.3.7 skip-ahead gate). The walk
-- passes and the route leads to that travel step or the work after it (Camp
-- Taurajo's Tear of the Moons, not Thunder Bluff's empty rise). Steps for
-- other classes and races, and notes alone, are no stop: a walk followed only
-- by those holds as written (it is the way on), as does a walk with no travel
-- step after its stop (the guide's end). Work written with no travel step
-- before it, more than Own.STOP_REACH yards from the walk's end on the same
-- continent, is a stop of its own (Own.stopFar): when the stop before it
-- had a step for the character, all done, the walk passes (#2154: Alterac's
-- walk to Strahnbrad for Gol'dir held for a character who had no Gol'dir to
-- do, since the Dalaran crater's kills came next). A step of the character's
-- the feeder plan left out with all its quests (the guide's `leftOut`) is
-- such a stop, all done: a character without The Rescue from Hillsbrad has
-- no Gol'dir step at all (Infiltration, Gol'dir and Blackmoore's Legacy left
-- out), and the walk to Strahnbrad held again (#4013). Steps whose `when` fails
-- are no such stop, and a walk to a boat's, zeppelin's or tram's end is the
-- way on whatever comes after it. With the planner leading
-- (Own.plannerFlies: the next leg may be a boat or a zeppelin), once the
-- quest log can be read (work would read done before).
function Own.stopEmpty(s)
	if not (logReady and guide and Own.plannerFlies()) then return false end
	local steps = guide.steps
	if Own.writtenTravel(steps[s]) ~= "walk" or Own.transitKind(s) ~= "walk" then return false end
	local stop, real, last = false, false, s
	local leftOut = guide.leftOut
	for n = s + 1, #steps do
		if leftOut and leftOut[n] then stop, real = true, true end
		local step = steps[n]
		if not Own.hiddenStep(step) then
			local kind = Own.writtenTravel(step)
			if kind then
				if stepApplies(step) and not isSkipped(n) then
					if stop then return true end
					-- A walk right after: one run, judged by the stop after it. A
					-- flight right after is Own.flightOn's.
					if kind == "fly" then return false end
					last = n
				end
			else
				local work = false
				for _, goal in ipairs(step.goals) do
					if goal.t ~= "note" and Guides.Matches(goal.only, player) then
						work = true
						break
					end
				end
				if work then
					if stepApplies(step) and not isSkipped(n)
						and (Own.groupPending(step) or Own.dungeonPending(step) or not Own.goalsDone(n) or Own.optionalOpen(n)) then
						return real and Own.stopFar(last, n)
					end
					if stepApplies(step) and not isSkipped(n) then real = true end
					stop = true
				end
			end
		end
	end
	return false
end

Own.STOP_REACH = 300 -- yards from a walk's end its stop's work may lie

---------------------------------------------------------------------------
-- Steps of places only (#4467, Fitz's decision of 27 Nov 2026). In a leveling
-- guide a step whose goals are only gotos, a flight or `enter` is compiled
-- `via`: no step of its own (Own.hiddenStep: no number, never the live step,
-- never waits), kept as a hint of the way to the step after it. The run of
-- via steps right before the live step are its vias (Own.viasOf); the arrow
-- goes by the first still ahead unless the player is past it, came another
-- way, or has a faster way there (Nav.ViaPick), so a teleport, a flight or
-- the Hearthstone is never pulled back to a checkpoint. A via before a step
-- that is done is never read: that step is never the live one. A step kept
-- as written (`keep door`, `keep boarding`, ...) passes once the step it
-- leads to is done (Own.keepPassed).
---------------------------------------------------------------------------

-- Via step `step`'s place for the character: its last flight's landing (the
-- town's flight master for their side, Own.flyNodeId), else its last goto or
-- `enter` with a point: { c, wx, wy, z, map, x, y, f }, or nil. `z`: the
-- point's height when known, so a via on a mesa ends on its floor.
function Own.viaPlace(step)
	local goals = step.goals
	for g = #goals, 1, -1 do
		local goal = goals[g]
		if Guides.Matches(goal.only, player) then
			if goal.t == "fly" then
				local nav = ns.Nav
				local id = Own.flyNodeId(goal)
				local node = id and nav and nav.GetTaxiNode and nav.GetTaxiNode(id)
				if node and node.c and node.map then return { c = node.c, wx = node.wx, wy = node.wy, z = node.z, map = node.map, x = node.x, y = node.y, f = node.f } end
			elseif goal.t == "goto" or goal.t == "enter" then
				local map, x, y, f, _, z = posOf(goal)
				if map and x and y then
					local c, wx, wy = Compat().MapToWorld(map, x, y, f)
					if c then return { c = c, wx = wx, wy = wy, z = z, map = map, x = x, y = y, f = f } end
				end
			end
		end
	end
	return nil
end

-- Step s's vias: the via steps right before it that apply to the character
-- and were not skipped, past any step the route passes over for them (another
-- class's, one whose `when` fails, one skipped), in route order: { place
-- (Own.viaPlace) + s = the via step }, or nil.
function Own.viasOf(s)
	local steps, out = guide.steps, nil
	for n = s - 1, 1, -1 do
		local step = steps[n]
		if step.via then
			if stepApplies(step) and not isSkipped(n) then
				local p = Own.viaPlace(step)
				if p then
					p.s = n
					out = out or {}
					table.insert(out, 1, p)
				end
			end
		elseif not Own.hiddenStep(step) and stepApplies(step) and not isSkipped(n) then
			break
		end
	end
	return out
end

-- The vias of the live step that are done (reached, or passed: Nav.ViaPick,
-- Nav.ViaJudge): guide -> { live = the live step, [via step] = true }. A via
-- done never comes back while that step is live, so the arrow does not swing
-- between a via and the work at the edge of a verdict (a fight beside it, the
-- arrival poll against the next event).
Own.viaGone = setmetatable({}, { __mode = "k" })

-- The live step's done vias (Own.viaGone), made anew for another live step.
function Own.viaDone()
	local gone = Own.viaGone[guide]
	if not gone or gone.live ~= current then
		gone = { live = current }
		Own.viaGone[guide] = gone
	end
	return gone
end

-- The arrow's waypoint by a via for the live step's waypoint `wp`
-- (Nav.ViaPick), or nil: the via's place and height, the work's label, step
-- and goal; `rest`, the yards from the via on to the work, so the arrow's
-- number counts to the work (Nav.Sample). Not for a travel waypoint of a kept
-- step (Own.flyAim, Own.crossAim), a step the player pages to, or an escort
-- under way (Own.escortAim: the escorted NPC sets the way).
function Own.viaAim(wp)
	if not (wp and current and current == computed and wp.stepIndex == current and not wp.travel and not wp.escort) then return nil end
	local vias = Own.viasOf(current)
	local nav = ns.Nav
	if not (vias and nav and nav.ViaPick) then return nil end
	local gone = Own.viaDone()
	for _, v in ipairs(vias) do v.gone = gone[v.s] end
	local C = Compat()
	local pc, px, py = C.GetPlayerWorldPosition()
	if not pc then return nil end
	local work = { map = wp.map, x = wp.x, y = wp.y, f = wp.f, z = wp.z }
	local v, done, pending = nav.ViaPick(vias, work, pc, px, py)
	for n = 1, done or 0 do gone[vias[n].s] = true end
	-- One estimate a refresh (Travel.ViaFaster): the next refresh makes the next.
	if pending then requestUpdate() end
	if not v then return nil end
	local wc, wx, wy = C.MapToWorld(wp.map, wp.x, wp.y, wp.f)
	return {
		map = v.map, x = v.x, y = v.y, f = v.f, z = v.z, label = wp.label,
		stepIndex = wp.stepIndex, goalIndex = wp.goalIndex, kind = "goto", r = nav.travel and nav.travel.VIA_REACH or DEFAULT_RADIUS,
		via = v.s, detour = v.detour, work = work,
		rest = wc == v.c and math.sqrt((wx - v.wx) ^ 2 + (wy - v.wy) ^ 2) or nil,
	}
end

-- The via waypoint's via is done (Own.viaGone): the arrow aims on.
function Own.viaReachedAt(wp)
	if not (wp and wp.via and wp == waypoint and guide) then return false end
	Own.viaDone()[wp.via] = true
	return true
end

-- The arrival poll's check of a via waypoint (Nav.ViaJudge): true when the
-- arrow is to move on (the via reached, on its floor, or passed), marked so.
-- Nav marks a via reached in its own frame check first (NAV_VIA_REACHED).
function Own.viaTick(c, px, py)
	local wp = waypoint
	if not (wp and wp.via and guide) then return false end
	local nav = ns.Nav
	if not (nav and nav.ViaJudge) then return false end
	local wc, wx, wy = Compat().MapToWorld(wp.map, wp.x, wp.y, wp.f)
	local verdict = nav.ViaJudge({ c = wc, wx = wx, wy = wy, z = wp.z, detour = wp.detour }, wp.work, c, px, py)
	if verdict == "reached" or verdict == "passed" then return Own.viaReachedAt(wp) end
	return false
end

-- A kept step of places only (`keep`) passes once the step it leads to is
-- done: the next step after it that is a step of the character's own (not
-- hidden: no via, along or other class's step) with work (no step of places
-- only), applying now, not skipped, has nothing left. A door to a hand-in
-- already made is no stop. That step not applying now (a `when` that waits,
-- maybe on this very step: Shen'dralas' pull spot before the pylon, `when
-- done`) or skipped keeps the step as written. Once the quest log can be read.
function Own.keepPassed(s)
	local steps = guide.steps
	if not (steps[s].keep and logReady) then return false end
	for n = s + 1, #steps do
		local step = steps[n]
		if not Own.hiddenStep(step) and not Own.writtenTravel(step) then
			return stepApplies(step) and not isSkipped(n) and stepDone(n)
		end
	end
	return false
end

-- Walk step s's last goto for the character: continent, world x, world y; or nil.
function Own.walkEnd(s)
	local goals = guide.steps[s].goals
	for g = #goals, 1, -1 do
		local goal = goals[g]
		if goal.t == "goto" and goalApplies(goal) then
			local map, x, y, f = posOf(goal)
			if map and x and y then return Compat().MapToWorld(map, x, y, f) end
			return nil
		end
	end
	return nil
end

-- Step n's open work lies on walk step s's continent, more than
-- Own.STOP_REACH yards from the walk's end, and that end is no crossing's
-- (Own.atDock); false when either place is unknown.
function Own.stopFar(s, n)
	local c, x, y = Own.walkEnd(s)
	local wc, wx, wy = Own.stepContinent(n)
	if not (c and x and y and wc == c and wx and wy) or Own.atDock(c, x, y) then return false end
	return (wx - x) ^ 2 + (wy - y) ^ 2 > Own.STOP_REACH * Own.STOP_REACH
end

-- A crossing's end (a boat's, zeppelin's or tram's, or a portal's mouth:
-- Nav/Travel.lua's data) lies within Own.DOCK_REACH yards of world point
-- (c, x, y). (Tanaris's "Portal to Darnassus" leads to Darnassus's work.)
function Own.nearEnd(e, c, x, y, reach)
	return e and e.c == c and e.wx and e.wy and (e.wx - x) ^ 2 + (e.wy - y) ^ 2 <= reach
end
function Own.atDock(c, x, y)
	local nav = ns.Nav
	local d = nav and nav.GetTravelData and nav.GetTravelData()
	if not d then return false end
	local reach, near = Own.DOCK_REACH * Own.DOCK_REACH, Own.nearEnd
	for _, t in ipairs(d.transports or NONE) do
		if near(t.a, c, x, y, reach) or near(t.b, c, x, y, reach) then return true end
	end
	for _, t in ipairs(d.portals or NONE) do
		if near(t.a, c, x, y, reach) then return true end
	end
	return false
end

-- The place of step n's first open goal with one (a flight's: its flight
-- master's goto, else its landing): continent, world x, world y; or nil.
function Own.stepContinent(n)
	local C = Compat()
	for g, goal in ipairs(guide.steps[n].goals) do
		if blocks(goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(n, g, goal) then
			if goal.t == "fly" then
				local id = ns.Nav and ns.Nav.GetTaxiNode and Own.flyNodeId(goal)
				local node = id and ns.Nav.GetTaxiNode(id)
				if node and node.c then return node.c, node.wx, node.wy end
			else
				local map, x, y, f = posOf(goal)
				local c, wx, wy
				if map and x and y then c, wx, wy = C.MapToWorld(map, x, y, f) end
				if c then return c, wx, wy end
			end
		end
	end
	return nil
end

-- A crossing's dock (a boat's or a zeppelin's end, Nav/Travel.lua's data)
-- within this many yards of a walk's end makes that walk one to the crossing.
Own.DOCK_REACH = 60

-- The far end of a crossing with an end within Own.DOCK_REACH yards of world
-- point (c, x, y) and both ends on continent c, of those the one nearest
-- (wx, wy) (Menethil Harbor's dock serves Southshore and Auberdine): its
-- world x and y, else nil. A walk-in portal goes one way, so only its mouth
-- (a) counts, and its far end is where it lands (b): Rut'theran Village's
-- portal into Darnassus (#3906).
function Own.farDock(c, x, y, wx, wy)
	local nav = ns.Nav
	local d = nav and nav.GetTravelData and nav.GetTravelData()
	local reach = Own.DOCK_REACH * Own.DOCK_REACH
	local fx, fy, best
	for _, t in ipairs(d and d.transports or NONE) do
		local a, b = t.a, t.b
		if a and b and a.c == c and b.c == c and a.wx and a.wy and b.wx and b.wy then
			local far
			if (a.wx - x) ^ 2 + (a.wy - y) ^ 2 <= reach then
				far = b
			elseif (b.wx - x) ^ 2 + (b.wy - y) ^ 2 <= reach then
				far = a
			end
			if far then
				local dd = (far.wx - wx) ^ 2 + (far.wy - wy) ^ 2
				if not best or dd < best then fx, fy, best = far.wx, far.wy, dd end
			end
		end
	end
	for _, t in ipairs(d and d.portals or NONE) do
		local a, b = t.a, t.b
		if a and b and a.c == c and b.c == c and a.wx and a.wy and b.wx and b.wy and (a.wx - x) ^ 2 + (a.wy - y) ^ 2 <= reach then
			local dd = (b.wx - wx) ^ 2 + (b.wy - wy) ^ 2
			if not best or dd < best then fx, fy, best = b.wx, b.wy, dd end
		end
	end
	return fx, fy
end

-- Walk step s ends at a crossing's dock (or a portal's mouth) on the
-- continent of the work after it, step n (Own.travelOnto), and both the
-- player and that work lie nearer the crossing's far end than its dock
-- (#1983): Feralas's "Boat to Feathermoon Stronghold", a walk to the
-- Forgotten Coast's dock, sent a player who flew in to Feathermoon back over
-- the water and across again, since a walk passes only on arrival. A portal
-- takes the player before the walk's goto is reached: Tanaris's "Portal to
-- Darnassus" stayed open in Darnassus (#3906).
function Own.pastDock(s, n)
	local c, x, y = Own.walkEnd(s)
	if not (c and x and y) then return false end
	local pc, px, py = Compat().GetPlayerWorldPosition()
	local wc, wx, wy = Own.stepContinent(n)
	if pc ~= c or wc ~= c or not (px and py and wx and wy) then return false end
	local fx, fy = Own.farDock(c, x, y, wx, wy)
	if not fx then return false end
	return (px - fx) ^ 2 + (py - fy) ^ 2 < (px - x) ^ 2 + (py - y) ^ 2
		and (wx - fx) ^ 2 + (wy - fy) ^ 2 < (wx - x) ^ 2 + (wy - y) ^ 2
end

-- A walk to a boat, a zeppelin or a portal the player is already past (#1971, #1978, #3906):
-- walk step s (gotos alone for the character, as written and still open)
-- ends on another continent than the step the route goes on to after it
-- (Own.travelOnto), and the player stands on that step's continent; or it
-- ends at a crossing along one continent the player is across already
-- (Own.pastDock, #1983). Such a walk is written for a player coming from
-- where the previous guide ends (Thousand Needles & Desolace opens at the
-- Undercity's zeppelin to Orgrimmar); one who loaded the guide on the far
-- side was sent across and back: from Freewind Post to the Undercity's
-- tower, and on the zeppelin back to Orgrimmar. It passes whether the
-- planner leads or not, once the quest log can be read (work would read done
-- before). The route latches its gotos as it moves past (latchPassed), so
-- crossing back later in the guide never reopens it.
function Own.alreadyAcross(s)
	if not (logReady and guide) then return false end
	if Own.writtenTravel(guide.steps[s]) ~= "walk" or Own.transitKind(s) ~= "walk" then return false end
	local ends = Own.transitContinent(s, true)
	local n = Own.travelOnto(s)
	local there = n and Own.stepContinent(n)
	if not (ends and there) then return false end
	if there == ends then return Own.pastDock(s, n) end
	return Compat().GetPlayerWorldPosition() == there
end

-- The route reached flight step s (computeCurrent): judge it once against
-- the planner (see above). True when it passes, with the walks after it.
function Own.flightJudged(s)
	-- Not before the quest log can be read (work would read done), nor on a taxi.
	if not logReady or Own.flyVerdict(s) or Compat().IsOnTaxi() or not Own.plannerFlies() or Own.transitKind(s) ~= "fly" then return false end
	local nav = ns.Nav
	local landing = Own.knownLanding((Own.flyGoal(s)))
	local n, kind = Own.travelOnto(s)
	if not (landing and n and kind == nil and nav.EstimateTravel) then return false end
	local to
	for g, goal in ipairs(guide.steps[n].goals) do
		if blocks(goal) and goalApplies(goal) and not unavailableFor(goal) and not goalDone(n, g, goal) then
			local map, x, y, f = posOf(goal)
			if map and x and y then
				to = { map = map, x = x, y = y, f = f }
				break
			end
		end
	end
	if not to then return false end
	local direct = nav.EstimateTravel(nil, to)
	local there = nav.EstimateTravel(nil, landing)
	local on = nav.EstimateTravel(landing, to)
	if not (direct and there and on) then return false end
	local all = Own.flyVerdicts[guide] or {}
	Own.flyVerdicts[guide] = all
	local known = Own.knownCount()
	local via = there + on
	local passed = direct + math.max(Own.FLY_MARGIN, via * Own.FLY_SHARE) < via
	for k = s, passed and n - 1 or s do all[k] = { passed = passed, known = known } end
	return passed
end

-- Flight step s's flight the arrow leads to the end of (see above): its goal,
-- index and landing node; nil to lead as written. Work after the flight may
-- share its step (#1853: fly to Thunder Bluff, then train); work before it
-- still leads first. Only the travel prefix is aimed, not passed as done.
function Own.flyAimed(s)
	if not Own.travelsToLanding() then return nil end
	local goal, g
	for j, other in ipairs(guide.steps[s].goals) do
		if blocks(other) and goalApplies(other) and not unavailableFor(other) and not Own.goalSkipped(s, j)
			and not Own.lostGoal(other) and not goalDone(s, j, other) then
			if other.t == "fly" then goal, g = other, j break end
			if other.t ~= "goto" then return nil end
		end
	end
	if not goal then return nil end
	-- With Polestar's arrow off only a landing not known is led to (as travel); the others hold as written.
	local node
	if Own.plannerFlies() then
		node = Own.knownLanding(goal) or Own.maybeLanding(goal) or Own.unknownLanding(goal)
	else
		node = Own.unknownLanding(goal)
	end
	if not (node and node.map and node.x and node.y) then return nil end
	return goal, g, node
end

-- The arrow's waypoint for flight step s (Own.flyAimed), or nil: the
-- landing, for the planner to reach however is quickest (`travel`), the
-- Hearthstone left out where the route keeps it (Own.keepHearth).
function Own.flyAim(s)
	local goal, g, node = Own.flyAimed(s)
	if not goal then return nil end
	local verb, subject, _, detail = describe(goal)
	if Own.unknownLanding(goal) then Own.ledAsTravel[goal] = true end
	return {
		map = node.map, x = node.x, y = node.y, f = node.f,
		label = goalText(goal, verb, subject, detail),
		stepIndex = s, goalIndex = g, kind = goal.t, r = DEFAULT_RADIUS,
		travel = true, keepHearth = Own.keepHearth(s, node.c, node.wx, node.wy) or nil,
	}
end

---------------------------------------------------------------------------
-- Travel steps defer to the travel planner (#3922, Fitz's decision of 24 Nov
-- 2026). A step that is only a way somewhere (Own.writtenTravel) says where
-- to get to; the planner (Nav/Travel.lua) picks how: the Hearthstone, a
-- flight, a class teleport, a boat, a zeppelin, a portal or the road. Only
-- while the planner leads on Polestar's own arrow (Own.plannerFlies); with it
-- off, TomTom's arrow or a hand-off, the step leads as written.
--   * A flight step leads to its landing (Own.flyAim; its node resolved by
--     town for a flight written for both factions, Own.flyNodeId).
--   * A walk to a boat's, a zeppelin's or a tram's end or a portal's mouth
--     (Own.crossAim) leads to the far end of that crossing: the one nearest
--     the work after the step. Arriving on that side by any way passes the
--     step (Own.alreadyAcross), as before.
--   * The step's title and its travel row read the way the planner chose
--     for the live step (Own.travelWay): "Hearth to Everlook", "Fly to
--     Everlook", "Take the zeppelin to Orgrimmar", "Hearth to Camp Taurajo,
--     then fly to Zoram'gar Outpost"; the written text stays until a route
--     is planned, and for every other step.
--   * The Hearthstone stays out of the way to a travel step's end where the
--     guide wants it later (Own.keepHearth).
-- The written way stays the fallback: its gotos and flight still finish the
-- step, and the guides, the legacy step map and the level model are as they
-- were (no step moves).
---------------------------------------------------------------------------

-- The far end of a crossing that walk step s ends at, for the work after it
-- (step n, Own.travelOnto): of the boats, zeppelins and trams with an end
-- within Own.DOCK_REACH yards of the walk's end, and the portals with their
-- mouth there, serving the character's faction, the far end nearest that
-- work, when it is nearer the work than the walk's end is (on another
-- continent: any far end on the work's continent). Menethil Harbor's dock
-- serves Theramore and Auberdine; the Undercity's towers Orgrimmar and
-- Grom'gol. Returns the end (a Nav/Travel.lua point) or nil.
function Own.crossEnd(s, n)
	local c, x, y = Own.walkEnd(s)
	local wc, wx, wy = Own.stepContinent(n)
	local nav = ns.Nav
	local d = c and wc and nav and nav.GetTravelData and nav.GetTravelData()
	if not d then return nil end
	local reach = Own.DOCK_REACH * Own.DOCK_REACH
	local mask = player.faction == "Alliance" and 1 or player.faction == "Horde" and 2 or 0
	local function serves(t)
		local f = t.faction or 3
		return mask == 0 or f % (2 * mask) >= mask
	end
	local function far(e)
		if e.c ~= wc then return math.huge end
		return (e.wx - wx) ^ 2 + (e.wy - wy) ^ 2
	end
	local best, bestD = nil, far({ c = c, wx = x, wy = y })
	local function near(e)
		return e and e.c == c and e.wx and e.wy and (e.wx - x) ^ 2 + (e.wy - y) ^ 2 <= reach
	end
	for _, t in ipairs(d.transports or NONE) do
		if serves(t) and t.a and t.b then
			local other = near(t.a) and t.b or near(t.b) and t.a or nil
			if other and other.wx and other.wy and other.map then
				local dd = far(other)
				if dd < bestD then best, bestD = other, dd end
			end
		end
	end
	for _, t in ipairs(d.portals or NONE) do
		if serves(t) and near(t.a) and t.b and t.b.wx and t.b.wy and t.b.map then
			local dd = far(t.b)
			if dd < bestD then best, bestD = t.b, dd end
		end
	end
	return best
end

-- The arrow's waypoint for walk step s to a crossing (see above), or nil:
-- the live step's gotos all open as written, the planner leading.
function Own.crossAim(s)
	if not (logReady and Own.plannerFlies()) then return nil end
	local step = guide.steps[s]
	if Own.writtenTravel(step) ~= "walk" or Own.transitKind(s) ~= "walk" then return nil end
	local n = Own.travelOnto(s)
	local e = n and Own.crossEnd(s, n)
	if not e then return nil end
	local g
	for j, goal in ipairs(step.goals) do
		if goal.t == "goto" and goalApplies(goal) then g = j end
	end
	local name = ns.Nav.travel and ns.Nav.travel.PlaceName and ns.Nav.travel.PlaceName(e) or e.name
	return {
		map = e.map, x = e.x, y = e.y, f = e.f,
		label = L["Go to"] .. " " .. tostring(name),
		stepIndex = s, goalIndex = g, kind = "goto", r = DEFAULT_RADIUS,
		travel = true, place = name, keepHearth = Own.keepHearth(s, e.c, e.wx, e.wy) or nil,
	}
end

-- Whether the way to travel step s's end (c, wx, wy) leaves the Hearthstone
-- out (the planner's noHearth): the guide wants it later. Read from the
-- guide, not marked by hand: the steps after s for the character, up to the
-- next `sethome` (the bind changes there), in this guide and on into the
-- guide that follows it, hold
--   * a `hearth` goal: the route hearths there; or
--   * work near the bind (within Own.KEEP_NEAR yards of the inn), while the
--     step's end is not: the route comes back to the inn later, and the
--     Hearthstone used now only as a way to fly on from there would be on
--     cooldown then (Shen'dralas's way to Orgrimmar, then the Horde Feralas
--     guide's way back to Camp Mojache).
-- A step whose end lies by the inn hearths there (Mount Hyjal's "Fly to
-- Everlook" with the Hearthstone bound in Everlook, #3922). Up to
-- Own.KEEP_STEPS steps on. Cached per guide and step for the inn bound.
Own.KEEP_NEAR, Own.KEEP_STEPS = 400, 60
Own.keepMemo = setmetatable({}, { __mode = "k" }) -- guide -> { [s] = { inn, keep } }
function Own.keepHearth(s, c, wx, wy)
	local nav = ns.Nav
	local inn = nav and nav.BoundInn and nav.BoundInn()
	if not (inn and inn.c and inn.wx and inn.wy and c and wx and wy) then return false end
	local memo = Own.keepMemo[guide]
	if not memo then
		memo = {}
		Own.keepMemo[guide] = memo
	end
	local m = memo[s]
	if m and m.inn == inn and m.c == c and m.wx == wx and m.wy == wy then return m.keep end
	local reach = Own.KEEP_NEAR * Own.KEEP_NEAR
	local function byInn(pc, px, py)
		return pc == inn.c and px and py and (px - inn.wx) ^ 2 + (py - inn.wy) ^ 2 <= reach
	end
	local springboard = not byInn(c, wx, wy)
	local keep, left = false, Own.KEEP_STEPS
	local C = Compat()
	local function scan(steps, from)
		for n = from, #steps do
			local step = steps[n]
			if Guides.Matches(step.only, player) and not step.along and not step.via then
				for _, goal in ipairs(step.goals) do
					if Guides.Matches(goal.only, player) then
						if goal.t == "sethome" then return true end
						if goal.t == "hearth" then
							keep = true
							return true
						end
						if springboard and goal.t ~= "note" then
							local map, x, y, f = posOf(goal)
							if map and x and y and byInn(C.MapToWorld(map, x, y, f)) then
								keep = true
								return true
							end
						end
					end
				end
				left = left - 1
				if left <= 0 then return true end
			end
		end
		return false
	end
	if not scan(guide.steps, s + 1) then
		local nextId = routeNext(guide)
		if nextId and nextId ~= guide.id then
			local steps, fresh = Guides.Peek(nextId)
			if type(steps) == "table" then scan(steps, 1) end
			Guides.Unpeek(nextId, fresh)
		end
	end
	memo[s] = { inn = inn, c = c, wx = wx, wy = wy, keep = keep }
	return keep
end

-- The live travel step s's way as the planner chose it (see above): the
-- text for its title and its travel row, or nil while the arrow is not on
-- that step's travel waypoint or no route is planned. `place`: where the
-- step gets to. The route's first leg that is no walk names the way; a
-- second (a flight after the Hearthstone) or a long walk after it is said
-- after it ("then fly to", "then ride to"). A live step that carries the way
-- to its work (vias before it, the player in another zone: Own.carriedWhere,
-- #4467) reads its way too, to the zone of its work: its travel line.
Own.WAY_WALK = 60 -- seconds: a walk after the way's last ride that is said
Own.WAY_THEN = {
	fly = L["%s, then fly to %s"],
	boat = L["%s, then take the boat to %s"],
	zeppelin = L["%s, then take the zeppelin to %s"],
	airship = L["%s, then take the airship to %s"],
	tram = L["%s, then take the tram to %s"],
	portal = L["%s, then take the portal to %s"],
}
function Own.travelWay(s)
	if s ~= current then return nil end
	local nav = ns.Nav
	local t = nav and nav.GetTarget and nav.GetTarget()
	local carried = t and not t.travel and t.stepIndex == s and Own.carriedWhere(s)
	if not (t and (t.travel or carried) and t.stepIndex == s and nav.GetRoute) or (nav.IsOverride and nav.IsOverride()) then return nil end
	local legs, ci = nav.GetRoute()
	if not (legs and ci and legs[ci]) then return nil end
	local place = carried or t.place
	if not place then
		local goal = guide.steps[s].goals[t.goalIndex]
		if not goal then return nil end
		local _, subject = describe(goal, s)
		place = subject
	end
	local main, after, walk = nil, nil, 0
	for i = ci, #legs do
		local leg = legs[i]
		if leg.kind == "walk" or leg.kind == "lift" then
			if main then walk = walk + (leg.seconds or 0) end
		elseif not main then
			main = leg
		else
			after = leg
			walk = 0
		end
	end
	local rides = Own.rides()
	if not main then return (rides and L["Ride to %s"] or L["Walk to %s"]):format(place) end
	-- A hearth or teleport still on its cooldown counts it down ("Wait 4:12 for your Hearthstone, then hearth to
	-- Razor Hill": Travel.LegLabel); the guide window reads it again each second of the wait (ROUTE_WAIT).
	local T = nav.travel
	local wait = T and T.LegWait and T.LegWait(main)
	local first = wait and wait > 0 and T.LegLabel(main)
		or main.kind == "hearth" and main.name and L["Hearth to %s"]:format(main.name) or main.label
	if not first then return nil end
	if after then
		local more = Own.WAY_THEN[after.kind]
		if more then return more:format(first, place) end
		return first
	end
	-- The walk on is said only for a flight step's landing in another place than the ride's end: a crossing is
	-- behind the player once across (Own.alreadyAcross), and "Hearth to Everlook, then ride to Everlook" says nothing;
	-- nor is it for a step that carries the way to its work (its title names the zone already).
	if walk >= Own.WAY_WALK and not t.place and not carried and main.name ~= place then
		return (rides and L["%s, then ride to %s"] or L["%s, then walk to %s"]):format(first, place)
	end
	return first
end

-- The zone of live step s's work when the step carries the way there: it
-- has vias (Own.viasOf: the guide's steps of places only before it, used or
-- not) and the player is in another zone. The step reads "<title> · <zone>"
-- and its travel line the planner's way (Own.travelWay), never a "Get to"
-- step of its own (#4467). nil otherwise.
function Own.carriedWhere(s)
	if s ~= current or not Own.viasOf(s) then return nil end
	local t = waypoint
	local w = t and t.stepIndex == s and (t.work or t)
	local C = Compat()
	local name = w and w.map and C.GetMapName and C.GetMapName(w.map)
	if not name or name == "" or (C.GetZoneText and C.GetZoneText() == name) then return nil end
	return name
end

-- The way (Own.travelWay) on goal g of the live travel step s: the goal the
-- arrow leads by. nil for every other goal.
function Own.travelWayFor(s, g)
	local t = ns.Nav and ns.Nav.GetTarget and ns.Nav.GetTarget()
	if not (t and t.travel and t.goalIndex == g) then return nil end
	return Own.travelWay(s)
end

-- The route changed: the live travel step reads the new way (STEP_UPDATED
-- when its text changes).
Own.wayShown = false
function Own.wayMoved()
	if not (guide and current) then return end
	local way = Own.travelWay(current) or false
	if way ~= Own.wayShown then
		Own.wayShown = way
		ns.Fire("STEP_UPDATED", current)
	end
end
ns.On("ROUTE_CHANGED", Own.wayMoved)
-- A hearth or teleport's wait came to its end (ROUTE_WAIT false): the plain way again, for every reader. The
-- seconds before it move only the guide window's line (UI/GuideFrame.lua), never a STEP_UPDATED each second.
ns.On("ROUTE_WAIT", function(still)
	if not still then Own.wayMoved() end
end)

-- Nav reached the via waypoint in its own frame check (#4467): no chime, no
-- "arrived"; the arrow aims on now, not at the next arrival poll.
ns.On("NAV_VIA_REACHED", function(t)
	if Own.viaReachedAt(t) then requestUpdate() end
end)

-- With TomTom's arrow leading (Own.plannerFlies is off for it; the travel
-- route on), a flight step holds as written: its goto leads to the flight
-- master the guide names, where the route expected the player to be.
-- A player elsewhere (#1756: in Mulgore, sent to Ratchet's flight master for
-- Freewind Post, which Thunder Bluff's reaches) is led instead to the nearest
-- flight master they know on their continent that serves them, when it is
-- FLY_FROM_MARGIN yards nearer than the named one and at most FLY_FROM_SHARE
-- of its distance, and the flight's landing is known and on that continent.
-- The flight's landing still finishes the step.
Own.FLY_FROM_MARGIN, Own.FLY_FROM_SHARE = 300, 0.5
function Own.flyFromAim(s)
	local nav = ns.Nav
	if not (nav and nav.GetKnownTaxiNodes and nav.GetTaxiNode and nav.UsingTomTomArrow and nav.UsingTomTomArrow()) then return nil end
	if not ns.Get("nav.travel") or Own.transitKind(s) ~= "fly" then return nil end
	local goal, g = Own.flyGoal(s)
	local landing, landingId = Own.knownLanding(goal), Own.flyNodeId(goal)
	if not landing then return nil end
	-- The open goto before the flight: the flight master the guide names.
	local C, named, ng = Compat(), nil, nil
	for j = g - 1, 1, -1 do
		local o = guide.steps[s].goals[j]
		if o.t == "goto" and o.map and o.x and o.y and goalApplies(o) and not goalDone(s, j, o) then named, ng = o, j break end
	end
	if not named then return nil end
	local pc, px, py = C.GetPlayerWorldPosition()
	if not pc or pc ~= landing.c then return nil end
	local nc, nx, ny = C.MapToWorld(named.map, named.x, named.y, named.f)
	local function dist(c, x, y)
		if c ~= pc or not (x and y) then return math.huge end
		return math.sqrt((x - px) ^ 2 + (y - py) ^ 2)
	end
	local namedD = dist(nc, nx, ny)
	local mask = player.faction == "Alliance" and 1 or player.faction == "Horde" and 2 or 0
	local best, bestD
	for id in pairs(nav.GetKnownTaxiNodes()) do
		local node = nav.GetTaxiNode(id)
		if node and id ~= landingId and node.map and node.x and node.y and (mask == 0 or not node.faction or node.faction % (2 * mask) >= mask)
			and (not node.class or node.class == player.class) then
			local d = dist(C.MapToWorld(node.map, node.x, node.y, node.f))
			if not bestD or d < bestD then best, bestD = node, d end
		end
	end
	if not best or bestD + Own.FLY_FROM_MARGIN >= namedD or bestD >= namedD * Own.FLY_FROM_SHARE then return nil end
	return {
		map = best.map, x = best.x, y = best.y, f = best.f,
		label = Own.rides() and L["Ride to the flight master"] or L["Walk to the flight master"],
		stepIndex = s, goalIndex = ng, kind = "goto", r = DEFAULT_RADIUS,
	}
end

-- A step that is not a step of its own for this character (#942, Fitz): an
-- along step, whose goals read under "Along the way" of the steps the player
-- travels to (Engine.GetAlong); one whose `only` leaves out their class,
-- race or faction, or every goal's `only` does (a Druid's Dendrite
-- Starblaze for a Mage); a hearth-only step (Own.hearthOnly); a via step (a
-- leveling step of places only, a hint on the way: Own.viasOf). Paging never
-- lands on it, it has no number and no progress share, the arrow never
-- leads to it, and nothing explains it. A step that depends on what the
-- player does (`when`) can apply later: it keeps its number and says why it
-- does not apply now (Own.stepWhy).
function Own.hiddenStep(step, who)
	who = who or player
	if step.along or step.via or not Guides.Matches(step.only, who) then return true end
	local goals = step.goals
	if #goals == 0 then return false end
	if Own.hearthOnly(step, who) then return true end
	for _, goal in ipairs(goals) do
		if Guides.Matches(goal.only, who) then return false end
	end
	return true
end

-- Whether `step` (of any guide) is no step of its own (Own.hiddenStep) for
-- `who` = { class, race, faction } (Party: a member's; nil: the player's).
function Engine.StepHiddenFor(step, who)
	if type(step) ~= "table" or type(step.goals) ~= "table" then return true end
	if not player then refreshPlayer() end
	return Own.hiddenStep(step, who) and true or false
end

-- A step that cannot apply for the character's dungeon answers: one of a
-- dungeon they skip (`when dungeon`), or the solo way of one they run (`when
-- !dungeon`). Not answered (Ask me), it may still apply and keeps its number.
-- Skip is the default, so the injected steps of a dungeon route leave the
-- solo route's numbers and totals as they were.
function Own.dungeonHidden(step)
	for _, p in ipairs(step.when or NONE) do
		if p.k == "dungeon" then
			local a = Own.dungeonAnswer(p.map)
			if (a == false and not p.neg) or (a == true and p.neg) then return true end
		end
	end
	return false
end

-- The numbers the player sees for guide g's steps (Own.hiddenStep and
-- Own.dungeonHidden left out): { of = { [step] = number }, hidden = { [step]
-- = true }, total }. A hidden step reads as the number of the next step
-- shown. Per guide and character (class, race and faction do not change in a
-- session) and dungeon answers (Own.dungeonGen: every answer counts afresh).
Own.numbering = setmetatable({}, { __mode = "k" })
Own.dungeonGen = 0
function Own.numbersOf(g)
	if not player then refreshPlayer() end
	local key = tostring(player.class) .. "/" .. tostring(player.race) .. "/" .. tostring(player.faction) .. "/" .. Own.dungeonGen .. (ns.dungeonRoute and "/d" or "")
	local n = Own.numbering[g]
	if n and n.key == key then return n end
	n = { key = key, of = {}, hidden = {}, total = 0 }
	for s, step in ipairs(g.steps) do
		if Own.hiddenStep(step) or Own.dungeonHidden(step) then
			n.hidden[s] = true
			n.of[s] = n.total + 1
		else
			n.total = n.total + 1
			n.of[s] = n.total
		end
	end
	Own.numbering[g] = n
	return n
end

-- Step i of guide g as the player counts it, and whether it is hidden from
-- them (Own.hiddenStep); the number of steps they see. The window, the bug
-- report, the tabs and every "step N" line use these.
function Engine.StepNumberOf(g, i)
	if type(g) ~= "table" or type(g.steps) ~= "table" or type(i) ~= "number" then return i, false end
	local n = Own.numbersOf(g)
	return n.of[i] or (n.total + 1), n.hidden[i] == true
end
function Engine.StepTotalOf(g)
	if type(g) ~= "table" or type(g.steps) ~= "table" then return 0 end
	return Own.numbersOf(g).total
end
function Engine.StepNumber(i) return Engine.StepNumberOf(guide, i) end
function Engine.StepTotal() return Engine.StepTotalOf(guide) end

-- Whether the player can look at step i of the loaded guide: it applies and
-- is not hidden from them (Next, Prev, Goto).
function Own.lookable(i)
	local step = guide.steps[i]
	return step ~= nil and stepApplies(step) and not Own.numbersOf(guide).hidden[i]
end

-- `when` predicate p in one line for the window (Own.stepWhy): what has to
-- hold for the step to apply. A kind with no wording of its own, a negated
-- level, an `onquest` of several quests: the generic line.
function Own.whenText(p)
	local k, neg = p and p.k, p and p.neg
	if k == "group" then
		return (neg and L["Only if you skip the group quest %s"] or L["Only if you do %s with a group"]):format(ns.Quoted(titleOfQuest(p.q)))
	elseif k == "level" and not neg then
		local n = tostring(p.n + (p.frac or 0))
		local fmt = (p.op == "<" and L["Only below level %s"]) or (p.op == "<=" and L["Only up to level %s"])
			or (p.op == ">" and L["Only above level %s"]) or L["Only from level %s"]
		return fmt:format(n)
	elseif k == "onquest" and type(p.q) == "table" and #p.q == 1 then
		return (neg and L["Only without %s in your quest log"] or L["Only with %s in your quest log"]):format(ns.Quoted(titleOfQuest(p.q[1])))
	elseif k == "turnedin" then
		return (neg and L["Only before %s is handed in"] or L["Only once %s is handed in"]):format(ns.Quoted(titleOfQuest(p.q)))
	elseif k == "dungeon" and type(p.map) == "number" then
		local N = ns.Names
		local name = (N and N.Instance and N.Instance(p.map)) or p.name
		return (neg and L["Only if you skip %s"] or L["Only if you run %s in your route"]):format(name)
	end
	return L["Skipped for your character: its conditions do not hold"]
end

-- Whether step s of the loaded guide is one the route passed for this
-- character, not the player: stored as skipped (`true`, not a `skipto`
-- jump) with the mark Own.latchWhen and Own.settlePending set beside it
-- (CharState().whenPassed, Own.markPassed). A skip saved before the mark
-- existed has none and reads as the player's.
function Own.passedBy(s)
	local state = ns.CharState()
	local sk, wp = state.skipped[guide.id], state.whenPassed[guide.id]
	return (sk and sk[s] == true and wp and wp[s] == true) or false
end

-- The quest a passed step's failing predicate p waits on, for its wording
-- and the guide that takes it (Own.passedReason, Engine.WhenPassed): a
-- `turnedin` or `complete` of a quest, an `onquest` of one quest; never a
-- negated one. -> quest | nil
function Own.chainQuest(p)
	if p.neg then return nil end
	if p.k == "turnedin" or p.k == "complete" then return p.q end
	if p.k == "onquest" and type(p.q) == "table" and #p.q == 1 then return p.q[1] end
	return nil
end

-- Why predicate p left a passed step out, in a few lowercase words for the
-- step list ("Not for you: needs "Goblin Invasion" handed in (The Barrens
-- guide)") and the end card: what its quest needs, with the guide of the
-- route that takes the quest when that is another guide (RoutePlan.TakenIn,
-- the quest named as that guide's accept names it). Any other kind: nil
-- (Own.passedLine shows Own.whenText's line). -> text, whether another guide is named
function Own.passedReason(p)
	local q = Own.chainQuest(p)
	local P = ns.RoutePlan
	local id, title, qtitle
	if q and P and P.TakenIn then id, title, qtitle = P.TakenIn(q) end
	local name = q and ns.Quoted(titleOfQuest(q, qtitle and { [q] = qtitle } or nil))
	local text
	if p.k == "turnedin" and q then
		text = L["needs %s handed in"]:format(name)
	elseif p.k == "complete" and q then
		text = L["needs %s ready to hand in"]:format(name)
	elseif p.k == "onquest" and q then
		text = L["needs %s in your quest log"]:format(name)
	elseif p.k == "turnedin" and p.neg then
		text = L["only before %s is handed in"]:format(ns.Quoted(titleOfQuest(p.q)))
	elseif p.k == "onquest" and p.neg and type(p.q) == "table" and #p.q == 1 then
		text = L["only without %s in your quest log"]:format(ns.Quoted(titleOfQuest(p.q[1])))
	else
		return nil, false
	end
	local other = id ~= nil and id ~= guide.id
	if other then text = L["%s (%s guide)"]:format(text, title) end
	return text, other
end

-- Step `step`'s line for the step list, its card and the banner when the
-- route passed it (Own.passedBy): "Not for you: " and why (Own.passedReason)
-- while its `when` fails on a quest, Own.whenText's line on any other kind;
-- else that the guide passed it before its condition held (it holds now, or
-- fails only on quest work under way), which the player may bring back
-- (Unskip). -> text, whether it holds now
function Own.passedLine(step)
	local p = Own.whenFails(step)
	if p and not Own.failsForNow(step) then
		local reason = Own.passedReason(p)
		return reason and L["Not for you: %s"]:format(reason) or Own.whenText(p), false
	end
	return L["Passed by the guide: its condition did not hold when you got there"], true
end

-- What the loaded guide's quest chains left out for this character, for the
-- guide window's end card (#4158): each step the route passed
-- (Own.passedBy) whose `when` fails now on a quest (Own.chainQuest), never
-- one hidden from the character (Own.hiddenStep, Own.dungeonHidden) or gone
-- (Own.gone). A step passed for a branch of the route (a flight path, a
-- zone, an item, money, a spell, a level, a group answer) is no chain left
-- out, nor is one further down a chain this guide starts: its quest taken
-- only on steps the route passed too, which say the chain's own reason.
-- -> { { step, title, text (Own.passedReason), other (another guide is
-- named) }, ... } in step order.
function Engine.WhenPassed()
	local out = {}
	if not guide then return out end
	local state = ns.CharState()
	local sk, wp = state.skipped[guide.id], state.whenPassed[guide.id]
	if not (sk and wp) then return out end
	if not player then refreshPlayer() end
	local accepts = layoutOf(guide).accepts
	local function downstream(q)
		local list = accepts[q]
		if not list then return false end
		for _, e in ipairs(list) do
			if not Own.passedBy(e.s) then return false end
		end
		return true
	end
	for s, step in ipairs(guide.steps) do
		if wp[s] == true and sk[s] == true and step.when and Guides.Matches(step.only, player)
			and not (Own.gone(step) or Own.hiddenStep(step) or Own.dungeonHidden(step)) then
			local p = Own.whenFails(step)
			local q = p and Own.chainQuest(p)
			if q and not downstream(q) and not Own.failsForNow(step) then
				local title = (step.title and step.title ~= "") and step.title or L["Step %d"]:format((Engine.StepNumber(s)))
				local text, other = Own.passedReason(p)
				out[#out + 1] = { step = s, title = title, text = text, other = other }
			end
		end
	end
	return out
end

-- Why step `step` holds nothing for this character now (Engine.GetStepView
-- `why`), so a step looked at ahead does not read as an empty title: only a
-- step that depends on what the player does (`when`) says it, or one of a
-- material's other way (Own.materialWhy). The first `when` predicate that
-- fails, or, when none of its goals applies (`goals`: its goal views), the
-- group quest it waits on not answered "do" (Elwynn's Goldshire hand-in of
-- Book Return), else the predicate that fails now on a step stored as passed
-- (Hillsbrad's Razormaw nests without Trying Times in the log, #2847), else
-- that none applies. nil while a goal applies, for a step hidden from the
-- character (Own.hiddenStep), or with no goals.
function Own.stepWhy(step, goals)
	if #goals == 0 or Own.hiddenStep(step) then return nil end
	if not step.when then return Own.materialWhy(step, goals) end
	if not Own.whenHolds(step) then
		local p = Own.whenFails(step)
		return p and Own.whenText(p) or nil
	end
	for _, gv in ipairs(goals) do
		if gv.status ~= "na" then return nil end
	end
	for _, p in ipairs(step.when) do
		if p.k == "group" and not p.neg and Own.groupAnswer(p.q) ~= "do" then return Own.whenText(p) end
	end
	local p = Own.whenFails(step)
	if p then return Own.whenText(p) end
	return L["Skipped for your character: none of its goals apply"]
end

-- What the route leaves out at step i of the loaded guide, and why (#2634),
-- for the guide window's "N left out here" and the bug report: the quests of
-- step i the window does not show (left out by Skip grey quests or its
-- catch-up, or an accept waiting for a level), and the quests of the steps
-- just before it that the route passed over whole (back to a step with
-- anything done, one the player skipped, or LEFT_OUT_STEPS steps), each once.
-- The reasons are the engine's own marks: the catch-up's (Own.leftOutWhy),
-- greyNeed's, unavailableFor's (pre, closed, level, skipped), a step's
-- `when` (Own.whenText) and the plan's quests left out for a prerequisite
-- from an earlier guide (Own.hiddenAt). Never a step or goal for another class or race
-- (`only`), a dungeon run not taken (Own.dungeonHidden), a quest done, or a
-- goal with no reason the engine knows. -> { { quest, title, kind ("catchup" |
-- "grey" | "pre" | "closed" | "level" | "skipped" | "when"), text, fix = nil |
-- { kind = "chain", quest } (Lookup's guide to the quest through what it
-- needs) | { kind = "skipGrey" } (turn the setting off) |
-- { kind = "unskip", quest[, guide, step[, goal]] } (undo the root's skip,
-- #4505, with guide and indices for a skip saved in this guide), step }, ... }.
-- Kept per step for the evaluation (the window asks it on every refill).
-- A passed reward step names its own awarding quest first (#4505).
-- alone: step i's own quests only (the step browser's card for it), all of a
-- step the route passed over.
Own.LEFT_OUT_STEPS = 25
Own.leftOutCache = setmetatable({}, { __mode = "k" })
function Engine.LeftOutHere(i, alone)
	if not (guide and type(i) == "number" and guide.steps[i]) then return {} end
	if not player then refreshPlayer() end
	local cache = Own.leftOutCache[guide]
	if not (cache and cache.gen == generation and cache.level == player.level) then
		cache = { gen = generation, level = player.level, alone = {} }
		Own.leftOutCache[guide] = cache
	end
	local kept = alone and cache.alone or cache
	if kept[i] then return kept[i] end
	local C, l = Compat(), layoutOf(guide)
	local out, seen = {}, {}
	local share = function(qlvl) return math.floor(Own.payShare(qlvl, player.level or 1) * 100 + 0.5) end
	local function add(s, goal, kind, text, fix)
		local q = goal.quest
		seen[q] = true
		out[#out + 1] = { quest = q, title = titleOfQuest(q, goal.preTitles), kind = kind, text = text, fix = fix, step = s }
	end
	local function addUnavailable(s, goal, u, onlyUnskip)
		if u.reason == "pre" then
			local root, step, gi = Own.skippedWithRoot(u)
			if root then
				local title = titleOfQuest(root, u.accept.preTitles)
				return add(s, goal, "pre", L["Left out because you skipped %s"]:format(ns.Quoted(title)),
					{ kind = "unskip", quest = root, guide = step and guide.id, step = step, goal = gi })
			end
			if not onlyUnskip then return add(s, goal, "pre", unavailableText(u), { kind = "chain", quest = u.accept.quest or goal.quest }) end
		elseif not onlyUnskip then
			return add(s, goal, u.reason, unavailableText(u))
		end
	end
	-- One goal of step s: whole, the route passed the step over.
	local function judge(s, goal, whole, when)
		local q = goal.quest
		if not q or seen[q] or not Guides.Matches(goal.only, player) or questDone(q) then return end
		if when then return add(s, goal, "when", when) end
		local lo = Own.leftOut[guide.id]
		local w = lo and lo[q]
		if w and ((w == "log" and not C.IsQuestReadyForTurnIn(q)) or (w ~= "log" and not C.IsOnQuest(q))) then
			local y = (Own.leftOutWhy[guide.id] or NONE)[q] or NONE
			return add(s, goal, "catchup", L["Pays %d%% XP at your level and is out of the way (Skip grey quests)"]:format(y.share and math.floor(y.share * 100 + 0.5) or share(goal.qlvl)), { kind = "skipGrey" })
		end
		local list = l.accepts[q]
		local a = (goal.t == "accept" or goal.direct) and goal or (list and list[1] and list[1].goal)
		if a and greyNeed(a) == false then
			return add(s, goal, "grey", L["Grey for you: pays %d%% XP (Skip grey quests)"]:format(share(a.qlvl)), { kind = "skipGrey" })
		end
		local u = unavailableFor(goal)
		if not u then return end
		-- On the step itself only a hidden level wait is listed. The browser
		-- also offers the undo on a passed step the route counts as done (#4505).
		if whole or (u.reason == "level" and goal.t == "accept" and not Own.waitsOnLevel(s)) then return addUnavailable(s, goal, u) end
		if alone and u.reason == "pre" and (not computed or s < computed) then return addUnavailable(s, goal, u, true) end
	end
	-- The quests the plan left out with all their goals (Own.feederPlan's
	-- `hidden`: a prerequisite from an earlier guide not put in), at the step
	-- that stands where their accept was (Own.hiddenAt).
	local function planned(s)
		for _, h in ipairs(Own.hiddenAt(guide)[s] or NONE) do
			local q = h.q
			if not seen[q] and not questDone(q) then
				seen[q] = true
				out[#out + 1] = { quest = q, title = titleOfQuest(q, { [q] = h.title }), kind = "pre",
					text = L["Requires %s first"]:format(ns.Quoted(titleOfQuest(h.need, { [h.need] = h.needTitle }))), fix = { kind = "chain", quest = q }, step = s }
			end
		end
	end
	local steps = guide.steps
	if (not computed or i < computed) and stepApplies(steps[i]) then
		local award, u = Own.unavailableReward(i)
		if award then addUnavailable(i, award, u) end
	end
	if alone then
		planned(i)
		if stepApplies(steps[i]) and not (Own.hiddenStep(steps[i]) or Own.dungeonHidden(steps[i])) then
			local whole = stepStatusOf(i) == "skipped"
			for _, goal in ipairs(steps[i].goals) do judge(i, goal, whole) end
		end
		cache.alone[i] = out
		return out
	end
	-- The steps passed over just before i, nearest first.
	local first = i
	for j = i - 1, math.max(1, i - Own.LEFT_OUT_STEPS), -1 do
		local step = steps[j]
		if isSkipped(j) then break end
		if not (Own.hiddenStep(step) or Own.dungeonHidden(step)) then
			if stepApplies(step) then
				local any = false
				for g, goal in ipairs(step.goals) do
					if Guides.Matches(goal.only, player) and goalDone(j, g, goal) then
						any = true
						break
					end
				end
				if any then break end
			end
			first = j
		end
	end
	for j = first, i do
		local step = steps[j]
		planned(j)
		if not (Own.hiddenStep(step) or Own.dungeonHidden(step) or Own.gone(step)) then
			local when
			if not stepApplies(step) then
				local p = Own.whenFails(step)
				when = p and p.k ~= "dungeon" and Own.whenText(p) or nil
			end
			if when or stepApplies(step) then
				for _, goal in ipairs(step.goals) do
					judge(j, goal, j < i, when)
				end
			end
		end
	end
	cache[i] = out
	return out
end

-- Where the guide window says each quest of planned guide g's `hidden` is
-- left out (Engine.LeftOutHere): { [step] = { { q, title, need, needTitle },
-- ... } }, at g's first step standing for its accept's step in the guide it
-- was planned from (`fromBase`), or a later one when that step went.
Own.hiddenAtCache = setmetatable({}, { __mode = "k" })
function Own.hiddenAt(g)
	if not (g.hidden and g.base and g.fromBase) then return NONE end
	local at = Own.hiddenAtCache[g]
	if at then return at end
	at = {}
	local accepts, base = layoutOf(g.base).accepts, g.base.steps
	local qs = {}
	for q in pairs(g.hidden) do qs[#qs + 1] = q end
	table.sort(qs)
	for _, q in ipairs(qs) do
		local a = accepts[q] and accepts[q][1]
		if a then
			local t
			for b = a.s, #base do
				t = g.fromBase[b]
				if t then break end
			end
			t = t or #g.steps
			local h = g.hidden[q]
			at[t] = at[t] or {}
			at[t][#at[t] + 1] = { q = q, title = h.title, need = h.need, needTitle = h.needTitle }
		end
	end
	Own.hiddenAtCache[g] = at
	return at
end

-- Why a grind step grinds, and what else there is (#2634): for step i of the
-- loaded guide with an open `level` goal, the levels of the quests the guide
-- takes next (its next GRIND_NEXT accepts for the character after step i,
-- not done), and the quests of this guide still worth doing near the player
-- instead: not done, not in the log, the character can take them now (no
-- level, prerequisite or closed mark, Skip grey quests not leaving them out
-- as grey), their giver within GRIND_NEAR_YD. A quest the catch-up left out
-- as a detour counts: from here it is none. -> { lo, hi (nil: no quest
-- after it), nearby = { { quest, title, share }, ... } (at most GRIND_NEARBY) }
-- | nil. Kept for GRIND_KEEP seconds on the same step and level: a grind's
-- kills change neither, and the player walks on between two looks.
Own.GRIND_NEXT, Own.GRIND_NEAR_YD, Own.GRIND_NEARBY, Own.GRIND_KEEP = 6, 400, 3, 5
Own.grindCache = {}
function Engine.GrindHint(i)
	local step = guide and type(i) == "number" and guide.steps[i]
	if not (step and stepApplies(step)) then return nil end
	if not player then refreshPlayer() end
	local gc, now = Own.grindCache, GetTime()
	if gc.guide == guide and gc.i == i and gc.level == player.level and now - gc.at < Own.GRIND_KEEP then return gc.hint or nil end
	local grind = false
	for g, goal in ipairs(step.goals) do
		if goal.t == "level" and goalApplies(goal) and not goalDone(i, g, goal) then grind = true end
	end
	gc.guide, gc.i, gc.level, gc.at, gc.hint = guide, i, player.level, now, false
	if not grind then return nil end
	local C = Compat()
	local level = player.level or 1
	local lo, hi, n = nil, nil, 0
	for s = i + 1, #guide.steps do
		local other = guide.steps[s]
		if stepApplies(other) and not Own.dungeonStep(other) then
			for _, goal in ipairs(other.goals) do
				local q, lvl = goal.quest, tonumber(goal.qlvl)
				if goal.t == "accept" and q and lvl and Guides.Matches(goal.only, player) and not questDone(q) and not C.IsOnQuest(q) then
					lo, hi, n = math.min(lo or lvl, lvl), math.max(hi or lvl, lvl), n + 1
				end
			end
		end
		if n >= Own.GRIND_NEXT then break end
	end
	-- The giver's place is asked before the costly marks (greyNeed,
	-- unavailableFor, missingPre), which then run only for a giver near the
	-- player: an accept of a quest far away waits (`far`) until another accept
	-- of the same quest turns out near, and is judged first then, so each quest
	-- still stands at its first accept that passes the marks, as when every
	-- accept was judged in turn. An accept with candidates, spawn areas or a
	-- material's place has no fixed place (posOf): judged in turn, as before.
	local nearby = {}
	local c, px, py = C.GetPlayerWorldPosition()
	local seen, far = {}, {}
	local near2 = Own.GRIND_NEAR_YD ^ 2
	local function marks(goal)
		return greyNeed(goal) ~= false and not unavailableFor(goal) and not missingPre(goal)
	end
	local function farPassed(q)
		local list = far[q]
		far[q] = nil
		for k = 1, list and #list or 0 do
			if marks(list[k]) then return true end
		end
		return false
	end
	for s, other in ipairs(c and guide.steps or NONE) do
		if #nearby >= Own.GRIND_NEARBY then break end
		if stepApplies(other) then
			for _, goal in ipairs(other.goals) do
				local q = goal.quest
				if #nearby < Own.GRIND_NEARBY and goal.t == "accept" and q and not seen[q] and Guides.Matches(goal.only, player)
					and not questDone(q) and not C.IsOnQuest(q) then
					local fixed = not (goal.candidates or goal.spots or goal.gather)
					local wc, gx, gy
					if fixed then wc, gx, gy = Own.grindPoint(goal) end
					local near = fixed and wc == c and (gx - px) ^ 2 + (gy - py) ^ 2 <= near2
					if fixed and not near then
						far[q] = far[q] or {}
						far[q][#far[q] + 1] = goal
					elseif farPassed(q) then
						seen[q] = true
					elseif marks(goal) then
						seen[q] = true
						if not fixed then
							wc, gx, gy = worldPoint(goal)
							near = wc == c and (gx - px) ^ 2 + (gy - py) ^ 2 <= near2
						end
						if near then
							nearby[#nearby + 1] = { quest = q, title = titleOfQuest(q, goal.preTitles), share = Own.payShare(goal.qlvl, level), step = s }
						end
					end
				end
			end
		end
	end
	if not lo and #nearby == 0 then return nil end
	gc.hint = { lo = lo, hi = hi, nearby = nearby }
	return gc.hint
end

-- A fixed accept's place in world yards (worldPoint), kept per goal: its map
-- point never moves.
Own.grindPoints = setmetatable({}, { __mode = "k" })
function Own.grindPoint(goal)
	local p = Own.grindPoints[goal]
	if not p then
		local wc, gx, gy = worldPoint(goal)
		if not wc then return nil end
		p = { wc, gx, gy }
		Own.grindPoints[goal] = p
	end
	return p[1], p[2], p[3]
end

-- Whether step i of the loaded guide applies now (nil), else why not: 0
-- for a step not for this character (`only`) or gone from the game, else the
-- index of its first `when` predicate that fails. What a skipped step says
-- depends on it (and on names, Names.revision), so the step browser reads it
-- for every step to know when to draw again; it reads no goal, and a step's
-- `when` predicates once, up to the first that fails.
function Engine.StepGate(i)
	local step = guide and type(i) == "number" and guide.steps[i]
	if not step then return nil end
	if not player then refreshPlayer() end
	if Own.gone(step) or not Guides.Matches(step.only, player) then return 0 end
	if step.when == nil or Own.whenLatched(step) then return nil end
	local p = Own.whenFails(step)
	if p == nil then return nil end
	for k, q in ipairs(step.when) do
		if q == p then return k end
	end
	return 0
end

-- Step i's view, with each goal's done state asked once while it is built
-- (Own.doneMemo, at goalDone). The memo goes with the view, an error too.
-- shared: a reader that only reads the view (never writes into it) may get
-- the one built for another such reader at the same moment: the same frame,
-- the same ns.Moment() (no timer, script, game event or message since, no
-- change asked of the Engine), the same evaluation and the same guide. Each
-- message's listeners, and the Quality of Life refreshes of one frame, then
-- build a step's view once between them (Own.shared). The views are held
-- weakly: one no reader keeps goes with the next collection, never kept
-- for memory's sake past its moment.
Own.shared = { views = {}, weak = { __mode = "v" } }
function Engine.GetStepView(i, shared)
	if shared and not Own.doneMemo then
		local c, now, moment = Own.shared, GetTime(), ns.Moment()
		if c.at ~= now or c.moment ~= moment or c.gen ~= generation or c.guide ~= guide then
			c.at, c.moment, c.gen, c.guide, c.views = now, moment, generation, guide, setmetatable({}, c.weak)
		end
		local v = c.views[i]
		if v == nil then
			v = Engine.GetStepView(i) or false
			c.views[i] = v
		end
		return v or nil
	end
	if Own.doneMemo then return Own.stepView(i) end
	Own.doneMemo = {}
	local seen = Own.comingSeen
	if seen == nil then Own.comingSeen = Own.momentComing() end
	local ok, view = pcall(Own.stepView, i)
	Own.doneMemo, Own.comingSeen = nil, seen
	if not ok then error(view, 0) end
	return view
end

-- Own.coming's answers while step views are built at one moment, kept as
-- Own.shared keeps its views: the same frame, ns.Moment(), evaluation and
-- guide; whatever changes what Own.comingNow reads (a skip, a tick, the
-- quest log, the level) starts a new moment or evaluation first. A reader
-- of every step (the step list, the route plan, the picker's progress,
-- search) followed each prerequisite chain again from every step (#2827:
-- Krol'dok's 30 steps, 19,352 calls and 129 ms at once). Only views: the
-- Engine's own work (an evaluation, Engine.SkipLoses' tries) asks afresh,
-- or in a pass of its own (Own.levelHold). An Own.comingSeen of false keeps
-- a view from it.
Own.comingMoment = {}
function Own.momentComing()
	local m, now, moment = Own.comingMoment, GetTime(), ns.Moment()
	if m.at ~= now or m.moment ~= moment or m.gen ~= generation or m.guide ~= guide then
		m.at, m.moment, m.gen, m.guide, m.seen = now, moment, generation, guide, {}
	end
	return m.seen
end

function Own.stepView(i)
	if not guide or type(i) ~= "number" then return nil end
	local step = guide.steps[i]
	if not step then return nil end
	if not player then refreshPlayer() end
	local status = stepStatusOf(i)
	local groups, focus, groupOf = stepGroups(i)
	local goals = {}
	local shared
	for g, goal in ipairs(step.goals) do
		goals[g] = goalView(i, g, goal, status, groupOf[g])
		goals[g].pinOpen = Own.pinOpen(i, goal) or nil
		local v = goals[g]
		if v.progress and v.progress.kind == "shared" and v.status ~= "skipped" then
			shared = shared or {}
			if not shared[goal.item] then shared[goal.item] = v end
		end
	end
	if shared then
		for g, goal in ipairs(step.goals) do
			local first = shared[Own.paymentItem(goal)]
			if first and goals[g] ~= first then
				-- Keep the underlying goal and quest, but show one bag count,
				-- including after one of the other payments was skipped or made.
				goals[g].folded, goals[g].progress = true, nil
			end
		end
	end
	-- A quest that starts from an item reads as one line (`starter`: the item,
	-- how it is got). Until the item is in the bags the collect's row stands
	-- for both (`starterOf` = the accept's index): the window reads it as the
	-- collect, saying the item starts the quest (UI.ReadingGoal). After that,
	-- or once the quest is taken or out of reach, the accept's own row ("in
	-- your bags, right-click it"). The other goal is `folded`: not a row of
	-- its own. An open item-started accept with no folded collect carries
	-- `starter = { item, held = true }` while the item is in the bags (#4967).
	-- Statuses and verbs stay as they are.
	for a, av in ipairs(goals) do
		local ag = step.goals[a]
		if ag.t == "accept" and ag.item and not ag.npc and not ag.object and av.status ~= "na" then
			local matched = false
			for c = a - 1, 1, -1 do
				local cg = step.goals[c]
				if cg.t == "collect" and cg.item == ag.item and not cg.quest then
					local cv = goals[c]
					if cv.status ~= "na" and groupOf[c] == groupOf[a] then
						matched = true
						local starter = { item = ns.Names.Item(ag.item) or ag.itemName or cg.itemName, source = cv.source, note = cv.note }
						local open = av.status ~= "done" and av.status ~= "skipped"
						if open and cv.status ~= "done" and cv.status ~= "skipped" then
							av.folded = true
							cv.starter, cv.starterOf = starter, a
						else
							cv.folded = true
							starter.held = (open and cv.status == "done") or nil
							av.starter = starter
						end
					end
					break
				end
			end
			if not matched and av.status ~= "done" and av.status ~= "skipped" and (Compat().GetItemCount(ag.item) or 0) > 0 then
				av.starter = { item = ns.Names.Item(ag.item) or ag.itemName, held = true }
			end
		end
	end
	-- A "Go to" naming the step's own place repeats a field group's header;
	-- a dungeon's "Enter" (`entrance`) does not, and carries the group
	-- finder line (UI.FinderLine).
	for g, gv in ipairs(goals) do
		local grp = groups[groupOf[g]]
		if gv.t == "goto" and not gv.entrance and step.title and step.goals[g].text == step.title and grp and grp.kind == "here" then
			gv.header = true
		end
	end
	local outGroups = {}
	for k, grp in ipairs(groups) do
		outGroups[k] = {
			kind = grp.kind,
			npc = grp.kind == "npc" and grp.id or nil,
			object = grp.kind == "object" and grp.id or nil,
			name = grp.name,
			map = grp.map, x = grp.x, y = grp.y, f = grp.f, z = grp.z,
			goals = grp.goals, done = grp.done, pending = grp.pending,
		}
	end
	-- `current`: the goal the window marks and the arrow leads to (the
	-- current step only); `skipped`: stored as skipped (Unskip); `passed`:
	-- skipped by the route, not the player, and why (Own.passedBy,
	-- Own.passedLine; also its `why` while its condition fails);
	-- `passedHeld`: its condition holds now, so Unskip brings it back;
	-- `image`: the step's picture ({ file, w, h, texture }, Guides.lua);
	-- `why`: why the step holds nothing for this character now, one line
	-- (Own.stepWhy); `chosen`: why a planner put the step here (Free mode's
	-- first quest, step.chosen), one line; `section`: the skill-range
	-- heading it is under (Engine.GetSection). The live travel step's title reads the way the
	-- planner chose (Own.travelWay, #3922); a live step that carries the way
	-- to its work reads "<title> · <zone>", with that way as its `travel`
	-- line (Own.carriedWhere, #4467).
	local passed, held
	if Own.passedBy(i) then passed, held = Own.passedLine(step) end
	local title, travel = step.title, nil
	if status == "current" then
		local where = not Own.writtenTravel(step) and Own.carriedWhere(i)
		if where then
			title, travel = (step.title or "") .. " · " .. where, Own.travelWay(i)
		else
			title = Own.travelWay(i) or title
		end
	end
	return {
		index = i, title = title, travel = travel, note = step.note, image = step.image, status = status, goals = goals,
		groups = outGroups, focus = focus,
		current = status == "current" and (Own.currentGoal(i, groups, focus)) or nil,
		skipped = isSkipped(i), passed = passed, passedHeld = held or nil, live = computed,
		along = step.along, label = step.label,
		why = (passed and not held) and passed or Own.stepWhy(step, goals),
		chosen = type(step.chosen) == "string" and step.chosen or nil,
		section = Engine.GetSection(i),
	}
end

-- The open goals of the along steps behind the live step (Own.alongListed),
-- in step order, then those of the quests the player pinned (Own.pinGoals):
-- { { index = step, title, untilStep, goals = { goal view, ... } }, ... };
-- `untilStep`: an `along until` step's labelled step (the window's "Along
-- the way, until step N"); a pinned quest's entry has `pin` (the quest) and
-- no index, each goal view its `step` (Engine.AimAlong, Engine.AlongGoal).
-- Notes are left out; a step or quest with nothing open is not listed.
function Engine.GetAlong()
	local out = {}
	if not guide then return out end
	if not player then refreshPlayer() end
	for _, s in ipairs(Own.marksOf().along) do
		local listed = Own.alongListed(s)
		if listed then
			local step, goals = guide.steps[s], {}
			for g, goal in ipairs(step.goals) do
				if goal.t ~= "note" and (listed ~= "held" or Own.alongHeld(goal)) then
					local view = goalView(s, g, goal, "current", nil)
					if view.status == "active" then
						view.step = s
						goals[#goals + 1] = view
					end
				end
			end
			if #goals > 0 then
				local untilStep = type(step.along) == "string" and Own.marksOf().labels[step.along] or nil
				out[#out + 1] = { index = s, title = step.title, untilStep = untilStep, goals = goals }
			end
		end
	end
	for _, q in ipairs(Own.pinList()) do
		local goals = {}
		for _, e in ipairs(Own.pinGoals(q)) do
			local view = goalView(e[1], e[2], e[3], "current", nil)
			if view.status == "active" then
				view.step, view.pinned = e[1], q
				goals[#goals + 1] = view
			end
		end
		if #goals > 0 then out[#out + 1] = { pin = q, title = titleOfQuest(q), goals = goals } end
	end
	return out
end

---------------------------------------------------------------------------
-- While you're here: while the player works the live step, an open
-- objective of a later step whose quest is already in the log, close by,
-- becomes a line under the step, up to HERE_SHOW at once
-- (Engine.GetWhileHereList; Engine.GetWhileHere the first): "While you're here:
-- Kill Kobold Vermin, 2 more  (step 14)  45 yd". Grabbing it now saves coming
-- back: the later step then reads done (or shorter) when the route gets
-- there, as any objective done early does. It never takes the arrow unless
-- the player clicks it (Engine.AimWhileHere).
--
-- Candidates (Own.hereBuild, on a step, quest-log, level, bag, zone or setting
-- change): open kill, collect, interact and use goals with a place on the
-- player's map, and placed `complete` goals (no escort) of quests the guide
-- gives none of those (#2484: /sit by Eleanor's campfire, "Complete “The Great
-- Outdoors”: <the step's note>"), in every step of the guide after the live step (a later
-- trip away and back, a flight, a hearth or an instance in between change
-- nothing: the player is here now), each
--   * for a quest in the log and not ready to hand in; never an accept;
--   * for the character (stepApplies: its `when` and level gates;
--     goalApplies), its step and goal not skipped, the quest not left out;
--   * not shown already: the Along the way list has no open goal for the
--     same objective (Own.hereShown: listed along steps, background goals
--     among them; a later along step is not listed yet and counts like any
--     step), the quest is not pinned, and the live step has no open goal
--     for the same objective (Own.nearestField has those);
--   * a use with its item in the bags, a click with an item its quest needs
--     for it there (Own.hereCarries: Marla's Grave only with Samuel's
--     Remains, #1540), unless a use goal of the quest names that item (the
--     Giant Softshell Clam gives the clam Clam Bait's use goal opens); the
--     items are the quest's, not each objective's;
--   * not waiting on its own step: an earlier collect of that step, for no
--     quest, of an item the goal's quest needs for its work (an item the
--     step gets for its own later goal: Cozzle's Key before his footlocker,
--     #2330) holds it back until that collect is done (Own.hereAfterOwn);
--   * with mobs at most HERE_MOBS_ABOVE levels over the player (a spot's `lvl`,
--     else the goal's), measured to such places only (Fitz: never send a solo
--     player at mobs 2 or more levels above them; 1 is fine);
--   * any size: whatever is left (15 quilboars as much as 2), the player is there
--     already.
-- One objective is one line, however many steps hold it (Own.hereGroups:
-- the same quest objective, item or mob; a hand-in or a pick-up once): it
-- names the earliest of those steps and measures to the nearest copy's
-- places; a dismiss or an expiry is for every copy.
-- The goals with a place are indexed by map once per guide (Own.hereGoalsOn),
-- so a build looks only at this map's. The poll measures at most HERE_MAX of
-- them: all when that many fit, else the HERE_MAX nearest the player, picked
-- again each HERE_REPICK yards they move (Own.herePick).
-- With behavior.whileHereTurnins, also a later step's turn-in of a quest
-- ready to hand in: "hand in X to Y". A hand-in costs a short walk to one
-- NPC and a click, so it is measured by its detour, not its distance: the
-- seconds of extra walking to visit the NPC and go on to where the arrow
-- leads (Own.hereDetour), at most behavior.whileHereTurninSeconds (twice
-- that, HERE_XP, when waiting for the guide's hand-in costs XP:
-- Own.hereXpLoss), or any detour for an NPC within HERE_TOWN yards while the
-- player rests in a town; never past HERE_FAR yards, never on another floor
-- or a long way round (Own.hereMayShow). One the route walks to about now,
-- staying near its NPC on the way (Own.hereSoon: HERE_SOON_NEAR yards,
-- HERE_SOON_SECONDS of walking), is left to it, unless the player stands at its NPC: within HERE_AT
-- yards a hand-in shows whatever its step (0.3.5's reach, which 0.3.6
-- must never fall short of: Fitz walked past Seer Graytongue with the
-- guide's hand-in one step on, after a trip 530 yd north to Grull).
-- And, the same way, a finished quest no step from the live one on hands
-- in (left by an older route, a jump to another guide, or never on the
-- route), at its ender from the quest data (Own.hereStranded); and a
-- direct hand-in gated on carrying its items while they are in the bags,
-- ahead or passed (Own.hereDirect).
--
-- The line (Own.hereTick, on the arrival poll every ARRIVAL_POLL seconds,
-- allocation-free), measured from the player wherever the live step leads:
-- of the candidates within behavior.whileHereRadius yards of the centre of
-- any place their target spawns, the point the arrow leads to (the guide's spots and the alternatives
-- alike: Fitz stood among Zhevra Runners in an alternative spot's camp), or
-- with one of their mobs in sight (a nameplate, the target, the mouseover:
-- HERE_SEEN yards, whatever the spawn data says; a hand-in by its detour,
-- above), the one whose target spawns in the fewest places on the map
-- (`places`: a pool's mushrooms before zhevra found all over the zone, which
-- can wait for another spot), then the nearest, ranks first; while fewer
-- than HERE_SHOW show, the best in reach join in that order, each checked once against the
-- walk there (Nav.EstimateTravel, budgeted: a walk over HERE_WALK times the
-- straight line is a cliff or a cave floor; not for a mob in sight). It goes
-- past HERE_CLEAR times that radius (at most HERE_CLEAR_MAX yards), once
-- done, after HERE_SECONDS out of reach (in reach, a spawn area near or one
-- of its mobs in sight, it never expires), or on a
-- dismiss (Engine.DismissWhileHere(i)). Each line by itself; during a fight none
-- appears and none goes by distance or time. A dismissed line stays away
-- (Own.hereMuted: 2 minutes, and until the player has been HERE_DISMISS_AWAY
-- yards from where they dismissed it; then back in reach anywhere); dismissed twice in a zone
-- stay, for the rest of it (Own.hereQuiet). An expired one comes again
-- once in reach, HERE_AGAIN s on at the earliest (Own.hereAgain).
-- Never in an
-- instance, on a taxi, boat or zeppelin, while a Hearthstone is cast, or
-- while the live step's escort runs; while a timed quest's clock runs, only
-- that quest's lines, first (Own.herePark). Messages:
-- WHILE_HERE_CHANGED when a line appears, its count changes or it goes;
-- WHILE_HERE_MOVED(yards, i) when line i's distance moves to the next HERE_STEP.
---------------------------------------------------------------------------

Own.HERE_MAX = 10 -- candidates the poll measures (the nearest, when more fit)
Own.HERE_SHOW = 3 -- lines shown at once
Own.HERE_TAKES = 2 -- pick-ups among them (a hub's later quests never fill the list)
Own.HERE_ORDER = 30 -- yards a shown line must be nearer to move up past another
Own.HERE_REPICK = 25 -- yards moved before the nearest are picked again
Own.HERE_ABOVE = 2 -- levels a pick-up's quest (`qlvl`) may be above the player
Own.HERE_MOBS_ABOVE = 1 -- levels a line's mobs may be above the player
-- A hand-in (Own.hereDetour): in reach while its detour is at most the
-- player's seconds (behavior.whileHereTurninSeconds), or its NPC is within
-- HERE_TOWN yards while the player rests in a town (an inn's or a city's
-- rest area: the same town); never past HERE_FAR yards, however little the
-- detour (an NPC straight ahead on the way is "here" no longer). Within
-- HERE_AT yards it shows (and stays) whatever its detour or step, while the
-- setting allows any hand-in out of town or the player rests in one.
Own.HERE_TOWN = 100
Own.HERE_FAR = 250
Own.HERE_AT = 30 -- yards: at the NPC, a hand-in shows whatever else (0.3.5's reach)
-- A hand-in the route walks to about now waits for it (Own.hereSoon): every
-- place on the way within HERE_SOON_NEAR yards of its NPC, at most
-- HERE_SOON_SECONDS of walking, HERE_SOON_STEPS steps; HERE_SOON_AWAY goals
-- (no place, time spent anywhere) lead away.
Own.HERE_SOON_NEAR = 100
Own.HERE_SOON_SECONDS = 60
Own.HERE_SOON_STEPS = 8
Own.HERE_SOON_AWAY = { level = true, fly = true, hearth = true, wait = true, die = true }
Own.HERE_XP = 2 -- a hand-in's seconds times this when the guide's hand-in comes at a level that cuts its XP
Own.HERE_SLACK = 10 -- seconds: a shown hand-in goes once its detour is past HERE_CLEAR times its seconds and this
Own.HERE_RECHECK = 15 -- seconds before a hand-in the walk check turned away is checked again (or HERE_REPICK yards moved)
Own.HERE_FLOOR = 8 -- yards of height between the player and an NPC that make another floor (Nav's FLOOR_GAP)
Own.HERE_WINDING = 1.25 -- a walk over a straight line (Nav's WALK_DETOUR: straight lines are not walkable)
Own.HERE_CLEAR = 100 / 60 -- it goes past this times the radius it came at
Own.HERE_SEEN = 30 -- yards a mob of it seen around the player counts as (nameplate range)
Own.HERE_MOUSE = 5 -- seconds a mouseover counts as seen
Own.herePlates, Own.hereSeen = {}, {} -- nameplate unit -> npc id; npc id -> nameplates showing it
Own.HERE_AGAIN = 60 -- seconds before an expired line may come again
-- An expired line's time, per goal (Own.hereAgain).
Own.hereExpiredAt = setmetatable({}, { __mode = "k" })
Own.HERE_MUTE = 120 -- seconds a dismissed line stays away at the least
Own.HERE_DISMISS_AWAY = 100 -- yards from the dismiss spot the player must have been before it comes again
-- Dismissed (Own.hereDismiss), per goal, this zone stay: how many times
-- (two: quiet for the stay), and the first time's mute { at, c, x, y, far }
-- (when, where the player stood, whether they have been HERE_DISMISS_AWAY
-- yards from there since).
Own.hereStrikes = setmetatable({}, { __mode = "k" })
Own.hereMutes = setmetatable({}, { __mode = "k" })

-- The player's "not now" for line e: muted near where it was dismissed
-- (Own.hereMuted); dismissed a second time in the zone stay, quiet for the
-- rest of it (Own.hereQuiet). For the objective, not the one step's copy:
-- every candidate of its group (e.group, Own.hereGroups) with it.
function Own.hereDismiss(e)
	local n = (Own.hereStrikes[e.goal] or 0) + 1
	Own.herePickC = nil
	local m = nil
	if n < 2 then
		local c, x, y = Compat().GetPlayerWorldPosition()
		m = { at = GetTime(), c = c, x = x or 0, y = y or 0, far = false }
	end
	local group = e.group
	for k = 1, group and #group or 1 do
		local g = group and group[k].goal or e.goal
		Own.hereStrikes[g] = n
		if m then
			Own.hereMutes[g] = m
		else
			Own.hereQuiet[g], Own.hereMutes[g] = true, nil
		end
	end
end

-- Per-goal state `t` (Own.hereExpiredAt, Own.hereMutes) set to `value` for
-- candidate e and every other of its group. Allocation-free.
function Own.hereGroupSet(e, t, value)
	local group = e.group
	if not group then
		t[e.goal] = value
		return
	end
	for k = 1, #group do t[group[k].goal] = value end
end

-- What candidate e does, the same whichever step holds it, or false: a
-- hand-in or a pick-up its quest; work its quest's objective (`oi`), else
-- the item it collects or the mob it kills. The guide often has one
-- objective on several steps (Raptor Horns on each of the Barrens' raptor
-- camp visits: Fitz saw "Collect Intact Raptor Horn 0/5" three times, from
-- steps 21, 34 and 45); While you're here says it once (Own.hereGroups).
function Own.hereKey(e)
	local goal = e.goal
	local q = goal.quest
	if e.kind == "turnin" then return "t" .. q end
	if e.kind == "take" then return "a" .. q end
	-- Quests that pay with one stack of an item (Vulture Gizzard for three Blasted Lands quests, #3549) read as one
	-- objective, whatever the quest: the bags count once for them all (Own.sharedCollect).
	if e.supply then return "s" .. tostring(e.supply) end
	if goal.oi ~= nil then return q .. ":o" .. tostring(goal.oi) end
	if goal.t == "collect" and goal.item then return q .. ":i" .. tostring(goal.item) end
	if goal.t == "kill" and type(goal.npc) == "number" then return q .. ":n" .. goal.npc end
	if goal.t == "complete" then return q .. ":c" end
	return false
end

-- One objective, one line (Own.hereKey), over candidates list[1..n] in route
-- order; returns the new n. A hand-in or a pick-up keeps only its first step
-- (one NPC: any copy measures the same), none an NPC's whole visit names
-- already ("Hand in X to Y, then take A"). Work keeps every step's copy, each
-- with its own places, as one group (e.group, shared, route order): the line
-- measures to the nearest of them (Own.hereTick) yet reads the earliest
-- step, the one the route reaches first (e.first, e.near from it), and a
-- dismiss or an expiry is for them all.
function Own.hereGroups(list, n)
	local seen, kept = nil, 0
	for i = 1, n do
		local e = list[i]
		if e.visit then
			for _, a in ipairs(e.visit.accepts) do
				seen = seen or {}
				seen["a" .. a.quest] = true
			end
		end
	end
	local groups = nil
	for i = 1, n do
		local e = list[i]
		local key = Own.hereKey(e)
		e.key = key
		if not key then
			kept = kept + 1
			list[kept] = e
		elseif e.kind ~= "work" then
			if not (seen and seen[key]) then
				kept = kept + 1
				list[kept] = e
				seen = seen or {}
				seen[key] = true
			end
		else
			kept = kept + 1
			list[kept] = e
			groups = groups or {}
			local group = groups[key]
			if not group then
				groups[key] = { e }
			else
				group[#group + 1] = e
			end
		end
	end
	for i = kept + 1, n do list[i] = nil end
	for _, group in pairs(groups or {}) do
		if #group > 1 then
			local first = group[1]
			for k = 1, #group do
				local e = group[k]
				e.group, e.first, e.near = group, first.s, first.near
			end
		end
	end
	return kept
end

-- Whether candidate e is muted: dismissed once, until HERE_MUTE s have
-- passed and the player has been HERE_DISMISS_AWAY yards from where they
-- stood when dismissing it (m.far, the poll's). Then it comes again in
-- reach anywhere, the same spawn area too (Fitz: the spores grow at one
-- pool). Allocation-free.
function Own.hereMuted(e)
	local m = Own.hereMutes[e.goal]
	return m ~= nil and (GetTime() - m.at < Own.HERE_MUTE or not m.far)
end
Own.HERE_CLEAR_MAX = 600 -- yards: and never further out than this
Own.HERE_SECONDS = 180 -- a line out of reach (yet not past its clear distance) this long goes
Own.HERE_STEP = 5 -- yards the shown distance moves by
Own.HERE_WALK, Own.HERE_SPEED = 1.6, 7 -- walk / straight line; run speed (yd/s)
Own.HERE_VERBS = { kill = true, collect = true, interact = true, use = true }
Own.HERE_HEARTH = { [8690] = true, [556] = true } -- Hearthstone, Astral Recall
Own.hereAll, Own.hereAllN = {}, 0 -- every candidate, in route order
Own.hereList, Own.hereN, Own.hereDirty = {}, 0, true -- the ones the poll measures
Own.hereOn, Own.hereOnN = {}, 0 -- the lines shown, nearest first (stable: HERE_ORDER; reused)
Own.herePicked = {} -- the nearest HERE_MAX, when more fit (reused)
Own.hereQuiet = setmetatable({}, { __mode = "k" }) -- goal -> true: dismissed (or no walk there), this zone stay
Own.hereTo = {} -- the walk check's destination (reused)
Own.hereSoonAt, Own.hereSoonTo = {}, 0 -- the route's next HERE_SOON_STEPS steps' NPCs (objects negated) and last step (reused)
Own.hereIndex = setmetatable({}, { __mode = "k" }) -- guide -> { at, unplaced, by = { [continent] = { s, g, s, g, ... } }, uses = { [quest] = { [item] = true } } }
Own.HERE_INDEX_RETRY = 10 -- seconds before an index with goals of maps not known yet is built again

-- The loaded guide's goals that may be candidates on continent `c` (a
-- quest, a place, work, a hand-in or an accept), as a flat { s, g, s, g, ... }
-- in route order, or nil. Indexed once per guide by world position, so a
-- goal on the next zone's map (a border, a city inside its zone) is as near
-- as the arrow measures it: no zone of the guide stops While you're here.
-- The same pass notes the items each quest's use goals name, placed or not
-- (Own.hereCarries).
function Own.hereGoalsOn(c)
	local idx = Own.hereIndex[guide]
	if not idx or (idx.unplaced and GetTime() - idx.at >= Own.HERE_INDEX_RETRY) then
		idx = { at = GetTime(), unplaced = false, by = {}, uses = {}, worked = {} }
		local verbs = Own.HERE_VERBS
		for s, step in ipairs(guide.steps) do
			for g, goal in ipairs(step.goals) do
				if goal.t == "use" and goal.quest and goal.item then
					local items = idx.uses[goal.quest]
					if not items then
						items = {}
						idx.uses[goal.quest] = items
					end
					items[goal.item] = true
				end
				if goal.quest and verbs[goal.t] then idx.worked[goal.quest] = true end
				if goal.map and goal.quest and goal.x and goal.y and not goal.candidates
					and (verbs[goal.t] or goal.t == "turnin" or goal.t == "accept" or (goal.t == "complete" and not goal.escort))
					-- A use its field goal counts is listed by that goal (Own.useCompanion).
					and not (goal.t == "use" and Own.useCompanion(s, g)) then
					local gc = goalWorld(goal)
					if gc then
						local list = idx.by[gc]
						if not list then
							list = {}
							idx.by[gc] = list
						end
						list[#list + 1] = s
						list[#list + 1] = g
					else
						-- Its map's frame is not known yet: built again a little later.
						idx.unplaced = true
					end
				end
			end
		end
		Own.hereIndex[guide] = idx
	end
	return idx.by[c]
end

-- The objectives the Along the way list shows now (listed along steps' open
-- work, Own.alongHeld): { [quest] = true (all of it: a goal with no
-- objective) or { [oi] = true } }.
function Own.hereShown()
	local shown = {}
	local steps = guide.steps
	for _, s in ipairs(Own.marksOf().along) do
		if Own.alongListed(s) then
			for _, goal in ipairs(steps[s].goals) do
				local q = goal.quest
				if q and shown[q] ~= true and Own.alongHeld(goal) then
					if goal.oi == nil then
						shown[q] = true
					else
						local t = shown[q] or {}
						t[goal.oi] = true
						shown[q] = t
					end
				end
			end
		end
	end
	return shown
end

-- The creatures a kill or collect goal needs (its npc, the drop source it
-- names, and with the quest database loaded every creature that drops its
-- item), or false.
function Own.hereNpcsOf(goal)
	local t = goal.t
	if t ~= "kill" and t ~= "collect" then return false end
	local ids = {}
	local function add(id)
		if type(id) == "number" then ids[#ids + 1] = id end
	end
	if type(goal.npc) == "table" then
		for _, id in ipairs(goal.npc) do add(id) end
	else
		add(goal.npc)
	end
	if t == "collect" then
		if goal.fromKind == "npc" then add(goal.fromId) end
		local QD = ns.QuestDB
		local r = goal.item and QD and QD.IsLoaded and QD.IsLoaded() and QD.ItemRecord and QD.ItemRecord(goal.item)
		if type(r) == "table" then
			for k = 1, (r[2] or 0) do add(r[1 + 2 * k]) end
		end
	end
	return #ids > 0 and ids or false
end

-- Whether a mob with npc id `npc` is around the player now: a nameplate, the
-- target or (for HERE_MOUSE seconds) the mouseover. Allocation-free.
function Own.hereSaw(npc)
	local n = Own.hereSeen[npc]
	if n and n > 0 then return true end
	if npc == Own.hereTarget then return true end
	return npc == Own.hereMouse and GetTime() - (Own.hereMouseAt or 0) <= Own.HERE_MOUSE
end

-- Living units only: a corpse's plate or target is no mob to get.
function Own.hereUnitNpc(unit)
	if UnitIsDead and UnitIsDead(unit) then return nil end
	return Compat().GetNpcID(unit)
end
-- Whether candidate e may show: any but an expired one, which comes again
-- once in reach (a spawn area, or one of its mobs in sight), HERE_AGAIN s on
-- at the earliest. Allocation-free.
function Own.hereAgain(e)
	local at = Own.hereExpiredAt[e.goal]
	return not at or GetTime() - at >= Own.HERE_AGAIN
end

ns.RegisterEvent("NAME_PLATE_UNIT_ADDED", function(_, unit)
	if type(unit) ~= "string" then return end
	local npc = Own.hereUnitNpc(unit)
	local old = Own.herePlates[unit]
	if npc ~= old then
		if old then Own.hereSeen[old] = math.max(0, (Own.hereSeen[old] or 1) - 1) end
		Own.herePlates[unit] = npc
		if npc then Own.hereSeen[npc] = (Own.hereSeen[npc] or 0) + 1 end
		Own.herePickC = nil
	end
end)
ns.RegisterEvent("NAME_PLATE_UNIT_REMOVED", function(_, unit)
	local npc = Own.herePlates[unit]
	if npc then
		Own.herePlates[unit] = nil
		Own.hereSeen[npc] = math.max(0, (Own.hereSeen[npc] or 1) - 1)
	end
end)
ns.RegisterEvent("PLAYER_TARGET_CHANGED", function() Own.hereTarget, Own.herePickC = Own.hereUnitNpc("target"), nil end)
ns.RegisterEvent("UPDATE_MOUSEOVER_UNIT", function()
	Own.hereMouse, Own.hereMouseAt, Own.herePickC = Own.hereUnitNpc("mouseover"), GetTime(), nil
end)

-- Whether any of a goal's places has mobs at most `top` levels (one with no
-- level counts).
function Own.hereLevelOk(goal, top)
	local lvl = goal.lvl
	if goal.spots then
		for _, s in ipairs(goal.spots) do
			local l = s.lvl or lvl
			if not (l and l > top) then return true end
		end
		return false
	end
	return not (lvl and lvl > top)
end

-- Whether the route reaches turn-in goal `goal` of step s anyway, about
-- now (#1393, measured by walking since 0.3.7, no longer "the next 2
-- steps": the Dynamic Questing audits counted 27 hand-ins held back while
-- the route walked 150 yd and more away first and came back): following the
-- route's open goals with a place from the live step on (for the character,
-- not skipped), in order, it gets to the NPC or object (s itself, or an
-- open goal there) with every place on the way within HERE_SOON_NEAR yards
-- of it and at most HERE_SOON_SECONDS of walking between them (straight
-- lines HERE_WINDING longer at HERE_SPEED), in at most HERE_SOON_STEPS
-- steps. A place further out or on another continent, or a goal that takes
-- time anywhere (HERE_SOON_AWAY: a level to reach, a flight, a hearth)
-- leads away first (the guide's trip to Grull and back past Seer
-- Graytongue): the hand-in is weighed by its detour then. Else the guide
-- sends the player there in a moment; a line would say it twice.
function Own.hereSoon(s, goal, live)
	local steps, k = guide.steps, 0
	local npc, obj = goal.npc, goal.object
	local nc, nx, ny = goalWorld(goal)
	if not nc then return false end
	local near = Own.HERE_SOON_NEAR * Own.HERE_SOON_NEAR
	local budget = Own.HERE_SOON_SECONDS * Own.HERE_SPEED / Own.HERE_WINDING
	local yards, px, py = 0, nil, nil
	for i = live, #steps do
		local step = steps[i]
		if stepApplies(step) and not isSkipped(i) then
			if i == s then return true end
			for j, other in ipairs(step.goals) do
				local t = other.t
				if t ~= "note" and goalApplies(other) and not Own.goalSkipped(i, j) and not goalDone(i, j, other) then
					if i > live and ((npc and other.npc == npc) or (obj and other.object == obj)) then return true end
					if other.map and other.x and other.y then
						local oc, ox, oy = goalWorld(other)
						if not oc or oc ~= nc or (ox - nx) ^ 2 + (oy - ny) ^ 2 > near then return false end
						if px then yards = yards + ((ox - px) ^ 2 + (oy - py) ^ 2) ^ 0.5 end
						if yards > budget then return false end
						px, py = ox, oy
					elseif Own.HERE_SOON_AWAY[t] then
						return false
					end
				end
			end
			k = k + 1
			if k > Own.HERE_SOON_STEPS then return false end
		end
	end
	return false
end

-- Own.hereSoon during a build, asked only where it can hold: step s within
-- the route's next HERE_SOON_STEPS steps or its NPC (object) at an open goal
-- of them (Own.hereSoonTo, Own.hereSoonAt, set by Own.hereBuild); every
-- other hand-in or pick-up, false without the walk over the steps.
function Own.hereSoonOf(s, goal, live)
	local at = Own.hereSoonAt
	if s <= Own.hereSoonTo or (goal.npc and at[goal.npc]) or (goal.object and at[-goal.object]) then return Own.hereSoon(s, goal, live) end
	return false
end

---------------------------------------------------------------------------
-- Accepts ahead (Fitz, 0.3.6: "I'm here and you'd expect it to send me
-- backwards to grab the dynamic quest behind"). Talking to an NPC whose
-- accept the loaded guide takes in any later step, auto-accept takes it now
-- (Engine.WantsQuest, Own.aheadWants), and walking near one While you're
-- here shows it as a pick-up line ("Take X from Y", Own.hereFits): the
-- goal then reads done when the route gets there; the live step and the
-- arrow stay as they are. Only what the route would take anyway, for this
-- character, now (Own.aheadOk): the step and goal apply (`when`, level,
-- class and race gates, what a catch-up or an update left out), neither is
-- skipped, the accept is no `optional` or group/elite (`group`) one the
-- player has not chosen yet, its quest is not skipped, closed, below the
-- level it needs, more than HERE_ABOVE levels over the player (Fitz: no
-- quests far above) or dropped by a later `abandon` (not one that waits for
-- the quest to be unfinished, `when !complete`: Own.abandonIfUndone, Final
-- Death's, #4816), and the log keeps
-- LOG_SPARE slots free (Compat.GetLogCap). A timed quest (`limit`, seconds)
-- is never a pick-up line nor taken for a step past the route's next AHEAD
-- (its clock would run on the way); in those, only when the route's walk
-- from this NPC to its hand-in fits LIMIT_SHARE of its time
-- (Own.aheadLimitOk). An escort (`escort`) is never one: it starts walking
-- when taken, so only its own step takes it, with its warning (#1618).
-- The loaded guide's steps, then the guides the route plays after it
-- (Own.laterGuides: each one's next, the route chosen there or the one the
-- hand-off takes by itself, never past a choice still to make, while it
-- starts at most HERE_ABOVE levels over the player), for a quest the loaded
-- guide does not take: a giver the player stands at now is a trip back
-- saved there too (Own.laterWants, Own.hereNext). The same rules in that
-- guide (Own.laterOk: its steps, skips and `when`; never a timed quest),
-- and no `abandon` of it on the way; its accept reads done when the route
-- gets there, as the loaded guide's do. Never another tab's guide.
--
-- A While-you're-here hand-in whose NPC the route comes back to after
-- leading away (Own.hereVisit) is the whole visit when every open goal of
-- that later step is a hand-in ready now or such an accept there: one line
-- "Hand in X to Y, then take A, B: saves a trip back", its detour credited
-- with the trip back it saves (`visit.credit`, seconds: the route's walk
-- there and on, less the walk that skips it; Seer Graytongue between
-- Grull's tent and the Ritual Fire: 93 s).
---------------------------------------------------------------------------

Own.AHEAD = 5 -- the route's next steps: their lines rank first ("near"), a timed accept, a hand-in's whole visit
Own.LOG_SPARE = 2 -- quest log slots an accept ahead leaves free
Own.LIMIT_SHARE = 0.6 -- a timed quest taken ahead: the walk on to its hand-in within this share of its time
Own.GOAL_SECONDS = 10 -- seconds each open goal on that walk costs besides the walking (a talk, a click)

-- Quests the log may still take, keeping LOG_SPARE free. Read once while
-- one view, count or While-here build runs (Own.doneMemo: the log does not
-- change in it); the While-here build asks it for each hand-in's visit.
function Own.logRoom()
	local m = Own.doneMemo
	if m and m.logRoom then return m.logRoom end
	local C = Compat()
	-- Compat.GetLogCap: Forever's client answers 0 to GetMaxNumQuestsCanAccept
	-- (Fitz on 0.3.6: no accept ahead with 14 quests of 40 in the log).
	local room = C.GetLogCap() - Own.LOG_SPARE - #C.GetLogQuests()
	if m then m.logRoom = room end
	return room
end

Own.READY_NONE = {} -- Own.aheadOk's `ready` when nothing is handed in first: every prerequisite must be done

-- Whether the walk from world point c, x, y along the route to timed
-- accept a's hand-in fits Own.LIMIT_SHARE of its `limit`: the open goals
-- with a place of the steps from the live one on, in order, straight lines
-- HERE_WINDING longer at HERE_SPEED, GOAL_SECONDS each; goals at `npc`
-- (the visit's, done now) count for nothing. False when the route hands it
-- in nowhere, or a goal on the way is on another continent.
function Own.aheadLimitOk(a, npc, c, x, y)
	local steps, q = guide.steps, a.quest
	local yards, secs = 0, 0
	for i = computed, #steps do
		local step = steps[i]
		if stepApplies(step) and not isSkipped(i) then
			for j, other in ipairs(step.goals) do
				if goalApplies(other) and not (npc and other.npc == npc) and (other.quest == q or not goalDone(i, j, other)) and other.t ~= "note" then
					if other.map and other.x and other.y then
						local oc, ox, oy = goalWorld(other)
						if oc ~= c then return false end
						yards, x, y = yards + ((ox - x) ^ 2 + (oy - y) ^ 2) ^ 0.5, ox, oy
					end
					secs = secs + Own.GOAL_SECONDS
					if other.t == "turnin" and other.quest == q then
						return secs + yards * Own.HERE_WINDING / Own.HERE_SPEED <= a.limit * Own.LIMIT_SHARE
					end
				end
			end
		end
	end
	return false
end

-- Seconds the route's way from where the player stands to quest q's hand-in
-- takes, for the timed hand-in's pull (Quests/Timed.lua): the open goals
-- from the live step on, in order, those with a place by straight lines
-- HERE_WINDING longer at HERE_SPEED, GOAL_SECONDS each, as Own.aheadLimitOk
-- weighs a timed accept. A goal on the way on another continent, or one that
-- leads away (HERE_SOON_AWAY: a level, a flight, a hearth, a wait), counts as
-- forever; none before the hand-in, 0 (the route goes there next). ->
-- seconds, the hand-in's step and goal index; nil when the route hands q in
-- nowhere from the live step on, or the hand-in has no place.
function Engine.RouteSeconds(q)
	if not (guide and computed and q) then return nil end
	local c, x, y = Compat().GetPlayerWorldPosition()
	if not c then return nil end
	local steps, yards, secs, errands, far = guide.steps, 0, 0, 0, false
	for i = computed, #steps do
		local step = steps[i]
		if stepApplies(step) and not isSkipped(i) then
			for j, goal in ipairs(step.goals) do
				local t = goal.t
				if t ~= "note" and goalApplies(goal) and not Own.goalSkipped(i, j) and not goalDone(i, j, goal) then
					local oc, ox, oy
					if goal.map and goal.x and goal.y then oc, ox, oy = goalWorld(goal) end
					if t == "turnin" and goal.quest == q then
						if not oc then return nil end
						if errands == 0 then return 0, i, j end
						if far or oc ~= c then return math.huge, i, j end
						yards = yards + ((ox - x) ^ 2 + (oy - y) ^ 2) ^ 0.5
						return secs + yards * Own.HERE_WINDING / Own.HERE_SPEED, i, j
					end
					errands = errands + 1
					secs = secs + Own.GOAL_SECONDS
					if Own.HERE_SOON_AWAY[t] or (oc and oc ~= c) then
						far = true
					elseif oc then
						yards, x, y = yards + ((ox - x) ^ 2 + (oy - y) ^ 2) ^ 0.5, ox, oy
					end
				end
			end
		end
	end
	return nil
end

-- Whether accept a, goal j of step i, may be taken now at its NPC (see
-- above), and when not, why (the debug log's words, Engine.AcceptRefusal).
-- `ready`: for a visit planned before its hand-ins, the quests it hands in
-- first (they count as done for a's prerequisites); nil at the NPC's window,
-- where the game offering it says they are met. `near`: step i is one of the
-- route's next AHEAD (a timed quest may be, Own.aheadLimitOk).
function Own.aheadOk(i, j, a, ready, near)
	local q = a.quest
	if not q then return false, "no quest" end
	if a.optional then return false, "optional" end
	-- One of several to pick from: the choice is made at its own step.
	if a.either then return false, "either" end
	if Own.goalSkipped(i, j) then return false, "goal skipped" end
	if not goalApplies(a) then return false, "goal not for this character" end
	if Own.groupPending(guide.steps[i]) then return false, "the group waits" end
	if Own.dungeonPending(guide.steps[i]) then return false, "the dungeon question waits" end
	-- A group/elite quest only once the player said they do it.
	if a.group and Own.groupAnswer(q) ~= "do" then return false, "group quest not chosen" end
	local C = Compat()
	if C.IsOnQuest(q) then return false, "in the log" end
	if questDone(q) then return false, "done" end
	if Own.questSkipped(q) then return false, "quest skipped" end
	if layoutOf(guide).drops[q] then return false, "abandoned later" end
	local lvl = tonumber(a.minLevel)
	if lvl and (player.level or 1) < lvl then return false, "needs level " .. lvl end
	local qlvl = tonumber(a.qlvl)
	if qlvl and qlvl > (player.level or 1) + Own.HERE_ABOVE then return false, "quest level " .. qlvl .. " too high" end
	if a.limit and not near then return false, "timed" end
	-- An escort (compiled `escort`) starts walking the moment it is taken:
	-- never ahead of its own step, which carries the warning (#1618).
	if a.escort then return false, "escort" end
	local u = unavailableFor(a)
	if u then return false, "unavailable (" .. tostring(u.reason) .. ")" end
	if ready then
		local function met(p) return questDone(p) or ready[p] end
		-- Route planning can count a parent still to come. A pickup now needs
		-- it in the log, and a combined visit must not hand it in first.
		local parent = tonumber(a.parent)
		if parent and (not C.IsOnQuest(parent) or ready[parent]) then return false, "needs active quest " .. parent end
		-- A single object may take a quest and then offer the follow-up,
		-- even when the data lacks that link (the Syndicate Footlocker).
		if a.object and not (parent or a.pre or a.preAll) then
			local goals = guide.steps[i].goals
			for n = 1, j - 1 do
				local before = goals[n]
				if before.t == "turnin" and before.object == a.object and not before.optional
					and Guides.Matches(before.only, player) and not met(before.quest) then
					return false, "hand in " .. before.quest .. " first"
				end
			end
		end
		if type(a.preAll) == "table" then
			for _, p in ipairs(a.preAll) do
				if not met(p) then return false, "needs " .. p end
			end
		end
		if type(a.pre) == "table" and #a.pre > 0 then
			local any = false
			for _, p in ipairs(a.pre) do
				if met(p) then any = true end
			end
			if not any then return false, "needs " .. a.pre[1] end
		end
	end
	if a.limit then
		local c, x, y = goalWorld(a)
		if not (c and Own.aheadLimitOk(a, a.npc, c, x, y)) then return false, "timed: the walk to its hand-in does not fit" end
	end
	return true
end

-- Whether auto-accept takes quest q at the NPC whose window is open: an
-- accept of it at that NPC in a later step of the loaded guide for the
-- character (Own.aheadOk), else, for a quest the loaded guide does not take,
-- in a guide after it (Own.laterWants), with room in the log. When not, why.
function Own.aheadWants(q)
	if guide == nil or not computed then return false, "no guide placed" end
	if ns.Party and ns.Party.HoldsQuest(q) then return false, "the group holds it" end
	local npc = Compat().GetNpcID("npc")
	if not npc then return false, "no NPC" end
	if not player then refreshPlayer() end
	local steps, k = guide.steps, 0
	for i = computed + 1, #steps do
		local step = steps[i]
		if stepApplies(step) and not isSkipped(i) then
			k = k + 1
			for j, a in ipairs(step.goals) do
				if a.t == "accept" and a.quest == q and a.npc == npc then
					local ok, why = Own.aheadOk(i, j, a, nil, k <= Own.AHEAD)
					if not ok then return false, ("%s (step %d)"):format(why, i) end
					local room = Own.logRoom()
					if room < 1 then return false, ("log full (room %d, step %d)"):format(room, i) end
					return true
				end
			end
		end
	end
	if layoutOf(guide).accepts[q] then return false, ("no accept here after step %d"):format(computed) end
	return Own.laterWants(q, npc)
end

Own.NEXT_MAX = 8 -- guides after the loaded one whose accepts are taken ahead, at most (short guides, a loop of `next`)

-- fn(...) with guide g read as the loaded guide (its steps, skips, `when`
-- outcomes, layout and While-you're-here index: a guide the route plays
-- later, not loaded for that), the loaded one back after, also when fn
-- fails; -> fn's first two results. A pass's memo of the loaded guide
-- (Own.comingSeen) is not read meanwhile.
function Own.inGuide(g, fn, ...)
	local was, seen = guide, Own.comingSeen
	guide, Own.comingSeen = g, nil
	local ok, a, b = pcall(fn, ...)
	guide, Own.comingSeen = was, seen
	if not ok then error(a, 0) end
	return a, b
end

-- The guides the route plays after the loaded leveling guide, in order, whose
-- accepts are taken ahead (see "Accepts ahead"): each one's next (routeNext:
-- the route chosen there, the only option for the character, or the
-- recommended one with "always recommended"; none while the player has a
-- choice to make), for the character, while it starts (Guides.Levels, the
-- character's faction) at most HERE_ABOVE levels over the player, NEXT_MAX
-- at most; and the first next guide past that level, or nil (the debug
-- log's reason).
function Own.laterGuides()
	local list, from = {}, guide
	if not (from.category == nil or from.category == "Leveling") then return list, nil end
	if not player then refreshPlayer() end
	local level, seen = player.level or 1, { [from.id] = true }
	while #list < Own.NEXT_MAX do
		local id, asks = routeNext(from)
		local g = not asks and id and not seen[id] and Guides.Get(id) or nil
		if not (g and Guides.GuideMatches(g, player)) then break end
		seen[id] = true
		if (tonumber((Guides.Levels(g, player.faction))) or 1) > level + Own.HERE_ABOVE then return list, g end
		list[#list + 1] = g
		from = g
	end
	return list, nil
end

-- Own.aheadOk for accept a, goal j of step s of a guide the route plays
-- later, read as loaded (Own.inGuide): the step for the character and not
-- skipped, never a timed quest (`near` false: its clock would run all the
-- way there).
function Own.laterOk(s, j, a, ready)
	if not stepApplies(guide.steps[s]) then return false, "step not for this character" end
	if isSkipped(s) then return false, "step skipped" end
	return Own.aheadOk(s, j, a, ready, false)
end

-- Auto-accept past the loaded guide: quest q, which the loaded guide does not
-- take, at NPC npc in the first guide after it that takes it there
-- (Own.laterGuides), for the character (Own.laterOk), with no `abandon` of
-- it on the way (the loaded guide's, or a guide's before that one) and room
-- in the log. When not, why, naming that guide; when so, true, nil, that
-- guide and its accept goal (Engine.LaterAcceptGuide).
function Own.laterWants(q, npc)
	local later, past = Own.laterGuides()
	local dropped = layoutOf(guide).drops[q] and guide.id or nil
	for _, g in ipairs(later) do
		local l = layoutOf(g)
		for _, t in ipairs(l.accepts[q] or NONE) do
			if t.goal.npc == npc then
				if dropped then return false, ("abandoned later (%s)"):format(dropped) end
				local j = 1
				while t.step.goals[j] ~= t.goal do j = j + 1 end
				local ok, why = Own.inGuide(g, Own.laterOk, t.s, j, t.goal, nil)
				if not ok then return false, ("%s (%s step %d)"):format(why, g.id, t.s) end
				local room = Own.logRoom()
				if room < 1 then return false, ("log full (room %d, %s step %d)"):format(room, g.id, t.s) end
				return true, nil, g, t.goal
			end
		end
		if l.drops[q] then dropped = dropped or g.id end
	end
	if past then
		for _, t in ipairs(layoutOf(past).accepts[q] or NONE) do
			if t.goal.npc == npc then
				return false, ("%s starts at level %d (step %d)"):format(past.id, tonumber((Guides.Levels(past, player.faction))) or 1, t.s)
			end
		end
	end
	return false, ("no accept here after step %d"):format(computed)
end

-- The world point of the first (last: `last`) open goal with a place of
-- step i, or nil.
function Own.stepPoint(i, last)
	local goals = guide.steps[i].goals
	local from, to, by = 1, #goals, 1
	if last then from, to, by = #goals, 1, -1 end
	for j = from, to, by do
		local other = goals[j]
		if other.map and other.x and other.y and goalApplies(other) and not Own.goalSkipped(i, j) and not goalDone(i, j, other) then
			local c, x, y = goalWorld(other)
			if c then return c, x, y end
		end
	end
	return nil
end

-- The whole visit hand-in `goal` of step s may be (see above), or nil: {
-- r (the step it does), accepts (its accept goals), credit (seconds of the
-- route's walk it saves) }. Only for an NPC the route reaches in its next
-- AHEAD steps after leading away (not Own.hereSoon's).
function Own.hereVisit(s, goal, live)
	local steps, npc, obj = guide.steps, goal.npc, goal.object
	local nc, nx, ny = goalWorld(goal)
	if not (nc and (npc or obj)) then return nil end
	local r, k = nil, 0
	for i = live + 1, #steps do
		if stepApplies(steps[i]) and not isSkipped(i) then
			if i == s then r = i end
			for j, other in ipairs(steps[i].goals) do
				if not r and ((npc and other.npc == npc) or (obj and other.object == obj)) and goalApplies(other) and not goalDone(i, j, other) then r = i end
			end
			if r then break end
			k = k + 1
			if k >= Own.AHEAD then return nil end
		end
	end
	if not r then return nil end
	local C = Compat()
	local ready, accepts, out = { [goal.quest] = true }, {}, 1
	for j, other in ipairs(steps[r].goals) do
		if other.t ~= "note" and goalApplies(other) and not Own.goalSkipped(r, j) and not goalDone(r, j, other) then
			local at = (npc and other.npc == npc) or (obj and other.object == obj)
			if not at then return nil end
			if other.t == "turnin" and C.IsQuestReadyForTurnIn(other.quest) then
				if not ready[other.quest] then ready[other.quest], out = true, out + 1 end
			elseif other.t == "accept" then
				accepts[#accepts + 1] = j
			else
				return nil
			end
		end
	end
	if Own.logRoom() + out < #accepts then return nil end
	for n, j in ipairs(accepts) do
		local a = steps[r].goals[j]
		if not Own.aheadOk(r, j, a, ready, true) then return nil end
		accepts[n] = a
	end
	-- The route's way in: from the last place before r (the live step's
	-- included), and on to the first place after it.
	local pc, px, py
	for i = r - 1, live, -1 do
		if stepApplies(steps[i]) and not isSkipped(i) then
			pc, px, py = Own.stepPoint(i, true)
			if pc then break end
		end
	end
	if pc ~= nc then return nil end
	local qc, qx, qy
	for i = r + 1, #steps do
		if stepApplies(steps[i]) and not isSkipped(i) then
			qc, qx, qy = Own.stepPoint(i, false)
			if qc then break end
		end
	end
	local yards = ((nx - px) ^ 2 + (ny - py) ^ 2) ^ 0.5
	if qc == nc then yards = yards + ((qx - nx) ^ 2 + (qy - ny) ^ 2) ^ 0.5 - ((qx - px) ^ 2 + (qy - py) ^ 2) ^ 0.5 end
	-- A visit that saves next to nothing (the route passes the NPC anyway, or
	-- comes back to it right after) is no visit: its line would claim a trip.
	local credit = yards * Own.HERE_WINDING / Own.HERE_SPEED
	if credit < Own.HERE_SLACK then return nil end
	return { r = r, accepts = accepts, credit = credit }
end

-- The level the character will be at, at least, when the route gets to
-- step s from the live step: the guide's own `level` goals on the way (it
-- holds the player there until they have it) and, with the Codex, what the
-- steps on the way give (Levels.ForGuide). Kept per guide, live step and
-- level (Own.herePlan).
Own.herePlan = { at = {} }
function Own.herePlanned(s, live, level)
	local m = Own.herePlan
	if m.guide ~= guide or m.live ~= live or m.level ~= level then
		m.guide, m.live, m.level, m.at = guide, live, level, {}
	end
	local n = m.at[s]
	if n then return n end
	n = level
	local steps = guide.steps
	for i = live, s - 1 do
		if stepApplies(steps[i]) and not isSkipped(i) then
			for _, goal in ipairs(steps[i].goals) do
				local l = goal.t == "level" and tonumber(goal.level)
				if l and l > n and goalApplies(goal) then n = l end
			end
		end
	end
	local Lv = ns.Levels
	local run = Lv and Lv.ForGuide and Lv.ForGuide(guide.id, nil, live, s)
	local to = type(run) == "table" and run.to
	if to and type(to.level) == "number" and to.level > n then n = to.level end
	m.at[s] = n
	return n
end

-- Whether waiting for the guide's hand-in at step s costs the quest's XP:
-- the character will be more levels over the quest there than now, past
-- the five that keep its full reward (Levels.Share).
function Own.hereXpLoss(s, goal, live)
	local Lv = ns.Levels
	if not (Lv and Lv.Share and Lv.QuestLevel) then return false end
	local q = Lv.QuestLevel(goal.quest, guide)
	if not q then return false end
	local level = player.level or 1
	return Lv.Share(Own.herePlanned(s, live, level), q) < Lv.Share(level, q)
end

-- Whether the bags hold what quest q's clicks need (#1540): one at least of
-- the items the quest uses without asking for them (QuestDB.UsesOnly:
-- Samuel's Remains for Marla's Grave, the Sunscale Feather for the
-- Scytheclaw nests). An item a use goal of the quest names in the loaded
-- guide does not count: the guide's own steps bring it, often from the very
-- click (Clam Bait's Giant Softshell Clam gives the Soft-shelled Clam its
-- use goal opens), and that goal checks the bags itself. The items are the
-- quest's, not the objective's: a quest whose clicks need different items
-- shows each of them with any one of those in the bags. True for a quest
-- that uses none, and without the quest database, which alone knows them.
function Own.hereCarries(q)
	local Q = ns.QuestDB
	local r = Q and Q.IsLoaded() and Q.QuestRecord(q)
	local v = r and r[Q.F.ITEMS]
	if not v then return true end
	local idx = Own.hereIndex[guide]
	local own = idx and idx.uses[q]
	local C, uses = Compat(), false
	for _, id in Q.Each(v) do
		if not (own and own[id]) and Q.UsesOnly(q, id) then
			if C.GetItemCount(id) > 0 then return true end
			uses = true
		end
	end
	return not uses
end

-- Whether goal g of step s (quest q's) waits on its own step (#2330): an
-- earlier goal of the step collects, for no quest, an item q uses without
-- asking for it (QuestDB.UsesOnly), and is not done: the step fetches it
-- for this goal (Foreman Cozzle's key, which opens the footlocker holding
-- Goblin Sponsorship's blueprints). Either signal alone holds nothing back:
-- a drop collected on the way for another reason, or an item the quest
-- names that the guide leaves to the player.
function Own.hereAfterOwn(s, g, q)
	local Q = ns.QuestDB
	if not (Q and Q.IsLoaded()) then return false end
	local goals = guide.steps[s].goals
	for i = 1, g - 1 do
		local other = goals[i]
		if other.t == "collect" and other.quest == nil and other.item and Q.UsesOnly(q, other.item)
			and goalApplies(other) and not goalDone(s, i, other) then
			return true
		end
	end
	return false
end

-- A planned visit can hand in a held parent before offering its follow-up.
function Own.huntPartnerPickup(quest, live, last)
	local C, ready, freed = Compat(), Own.READY_NONE, 0
	for i = live, last do
		local step = guide.steps[i]
		if stepApplies(step) and not isSkipped(i) then
			for j, g in ipairs(step.goals) do
				if g.t == "accept" and g.quest == quest and Own.aheadOk(i, j, g, ready, true) and Own.logRoom() + freed > 0 then return true end
				if g.t == "turnin" and not g.optional and C.IsOnQuest(g.quest) and not ready[g.quest]
					and goalApplies(g) and not Own.goalSkipped(i, j) and not Own.questSkipped(g.quest) then
					if ready == Own.READY_NONE then ready = {} end
					ready[g.quest], freed = true, freed + 1
				end
			end
		end
	end
	return false
end

-- A kill and a drop are both work on the creatures that give credit.
function Own.huntSources(goal)
	if goal.t == "kill" then return goal.npc end
	if goal.t ~= "collect" or goal.fromKind == "object" then return nil end
	local list = goal.fromNpcs
	if list and #list > 1 then return list end
	return (goal.fromKind == "npc" and goal.fromId) or (list and list[1] and list[1].npc)
end

function Own.huntNpc(source)
	return type(source) == "table" and source.npc or source
end

function Own.huntShares(a, b)
	if type(a) == "number" then
		if type(b) == "number" then return a == b end
		for _, source in ipairs(b) do
			if Own.huntNpc(source) == a then return true end
		end
	else
		for _, source in ipairs(a) do
			if Own.huntShares(Own.huntNpc(source), b) then return true end
		end
	end
	return false
end

-- A single source belongs to every camp of its goal. A mixed goal may
-- record the sources per camp, or only say which creatures count overall.
function Own.huntLocalSources(goal, sources)
	if type(sources) == "number" or not (goal.spots and goal.fromNpcsAt) then return nil end
	local at, i = {}, 0
	for group in (goal.fromNpcsAt .. ";"):gmatch("([^;]*);") do
		i = i + 1
		local list = {}
		for n in group:gmatch("%d+") do
			local source = sources[tonumber(n)]
			if source then list[#list + 1] = Own.huntNpc(source) end
		end
		at[i] = list
	end
	return at
end

-- Without the held camp's own source IDs, use same-map spawn overlap only
-- where an upcoming objective places a shared creature.
function Own.huntInCamp(sources, map, c, x, y, radius, partners)
	for _, p in ipairs(partners) do
		local other, ids, localIds = p.goal, p.sources, p.at
		local placed = type(ids) == "number"
		if other.map == map and other.spots then
			for i, spot in ipairs(other.spots) do
				local here = localIds and localIds[i]
				if (here or placed) and Own.huntShares(sources, here or ids) then
					local d = Spots.dist(other, spot, c, x, y)
					if d and d <= radius + (spot.r or 0) then return true end
				end
			end
		elseif other.map == map and placed and Own.huntShares(sources, ids) then
			local oc, ox, oy = goalWorld(other)
			if oc == c and (ox - x) ^ 2 + (oy - y) ^ 2 <= radius ^ 2 then return true end
		end
	end
	return false
end

function Own.huntSharesAny(npc, partners)
	for _, p in ipairs(partners) do
		if Own.huntShares(npc, p.sources) then return true end
	end
	return false
end

Own.HERE_HUNT_POINT = 10 -- yards: two guide points for one camp can differ

-- Wait at the camps where an upcoming quest would share the work. For a
-- mixed camp with explicit sources, leave independent drop sources available.
function Own.waitForHuntPartner(s, goal, live, nearTo)
	if s <= live then return false end
	local sources = Own.huntSources(goal)
	if not sources then return false end
	local C, last, partners = Compat(), math.min(nearTo, s - 1)
	for gi, other in ipairs(guide.steps[s].goals) do
		local q = other.quest
		if q and q ~= goal.quest
			and not C.IsOnQuest(q) and not questDone(q) and not Own.questSkipped(q)
			and Guides.Matches(other.only, player) and not Own.goalSkipped(s, gi) then
			local ids = Own.huntSources(other)
			if ids and Own.huntShares(sources, ids) and Own.huntPartnerPickup(q, live, last) then
				-- Every camp of a single-source hunt gives the same quest credit.
				if type(sources) == "number" then return true end
				partners = partners or {}
				partners[#partners + 1] = { goal = other, sources = ids, at = Own.huntLocalSources(other, ids) }
			end
		end
	end
	if not partners then return false end
	if not goal.spots then
		local c, x, y = goalWorld(goal)
		return c and Own.huntInCamp(sources, goal.map, c, x, y, Own.HERE_HUNT_POINT, partners) or false
	end
	local at, deferred = Own.huntLocalSources(goal, sources), false
	for i, spot in ipairs(goal.spots) do
		local here, wait = at and at[i], false
		if here then
			wait = #here > 0
			for _, id in ipairs(here) do
				if not Own.huntSharesAny(id, partners) then wait = false; break end
			end
		else
			local c, x, y = C.MapToWorld(goal.map, spot.x, spot.y, goal.f)
			wait = c and Own.huntInCamp(sources, goal.map, c, x, y, spot.r or 0, partners)
		end
		if wait then
			deferred = deferred or {}
			deferred[spot] = true
		end
	end
	return deferred
end

-- Whether goal g of later step s, one of Own.hereGoalsOn's for a quest in
-- the log (an accept: one not taken), is a candidate, as what ("work",
-- "turnin" or "take"), how many are left (see above), and for a hand-in or a
-- pick-up whether the route reaches it anyway (Own.hereSoon: then it shows
-- only at its NPC). `shown`: Own.hereShown's. An accept comes here with the
-- log's room checked (Own.hereBuild).
function Own.hereFits(s, g, goal, live, shown, nearTo)
	local q, t = goal.quest, goal.t
	local C = Compat()
	local liveGoals = guide.steps[live].goals
	if t == "accept" then
		-- A pick-up: a quest a later step of the loaded guide takes that the
		-- player can take now (Own.aheadOk with every prerequisite done: the
		-- goal for the character and not skipped, level, skips, group answers,
		-- closed breadcrumbs; never a timed one), weighed as a hand-in (Fitz on
		-- 0.3.6: walking past Thork with The Disruption Ends open since Disrupt
		-- the Attacks went in).
		if not Own.hereTurnins or not Own.aheadOk(s, g, goal, Own.READY_NONE) then return nil end
		for _, other in ipairs(liveGoals) do
			if other.t == "accept" and other.quest == q then return nil end
		end
		return "take", 0, Own.hereSoonOf(s, goal, live)
	end
	if not (goalApplies(goal) or Own.behindGoal(goal)) or Own.goalSkipped(s, g) or unavailableFor(goal) then return nil end
	if t == "turnin" then
		if not Own.hereTurnins or not C.IsQuestReadyForTurnIn(q) or goalDone(s, g, goal) then return nil end
		for _, other in ipairs(liveGoals) do
			if other.t == "turnin" and other.quest == q then return nil end
		end
		return "turnin", 0, Own.hereSoonOf(s, goal, live)
	end
	-- The live group step stays open to ask. Its remote work is not an offer
	-- until the player agrees, even if they already carry the quest.
	for _, p in ipairs(guide.steps[s].when or NONE) do
		if p.k == "group" and not p.neg and Own.groupAnswer(p.q) ~= "do" then return nil end
	end
	-- A placed `complete` (#2484: /sit by Eleanor's campfire for The Great
	-- Outdoors) is a row only for a quest the guide gives no kill, collect,
	-- interact or use goal (Own.hereGoalsOn's `worked`): those are its rows.
	if t == "complete" then
		local idx = Own.hereIndex[guide]
		if idx and idx.worked[q] then return nil end
	end
	if C.IsQuestReadyForTurnIn(q) or ns.CharState().pinnedQuests[q] then return nil end
	local sh = shown[q]
	if sh and (sh == true or goal.oi == nil or sh[goal.oi]) then return nil end
	local done, cur, max = goalDone(s, g, goal)
	if done then return nil end
	for lg, other in ipairs(liveGoals) do
		if other.quest == q and other.oi == goal.oi and (Own.HERE_VERBS[other.t] or other.t == "complete") and goalApplies(other) and not goalDone(live, lg, other) then return nil end
	end
	if t == "use" and goal.item and C.GetItemCount(goal.item) < 1 then return nil end
	if t == "interact" and not Own.hereCarries(q) then return nil end
	if Own.hereAfterOwn(s, g, q) then return nil end
	if not Own.hereLevelOk(goal, Own.hereTop) then return nil end
	local wait = Own.waitForHuntPartner(s, goal, live, nearTo)
	if wait == true then return nil end
	local left = (max or goal.count or 1) - (cur or 0)
	if left < 1 then return nil end
	return "work", left, false, wait
end

-- Finished quests the route does not hand in ahead (plan 0.3.7 "stranded
-- quests": taken off the route, left in an earlier guide by a re-ordered
-- route or a jump to another guide, or handed in only guides later): a quest
-- in the log, ready to hand in, not skipped, that no step of the loaded guide
-- from the live step on turns in for the character (Own.handedInAhead; the
-- next guide's are its own candidates), whose ender (the Codex's, nearest
-- the player: Lookup.QuestEnd; not one of the other faction) stands on the
-- player's map, is a hand-in line like a later step's: "Hand in X to Y",
-- measured by its detour and reach (Own.hereIn), never left to the route
-- (no step goes there), its sub-line saying why (`sub`: not on the route
-- ahead, or handed in later). Its goal is built once per quest while the
-- player stays on one map (Own.strandGoal), at step Own.STRAND_STEP.
Own.STRAND_STEP = -2 -- the step of a stranded hand-in's built goal: no guide step has it
Own.strandGoals, Own.strandMap = {}, nil -- quest -> goal | false (no ender on that map); the map

-- Whether a step of the loaded guide from the live step on turns quest q in
-- for the character (While you're here never reads another guide).
function Own.handedInAhead(q, live)
	for _, t in ipairs(layoutOf(guide).turnins[q] or NONE) do
		if t.s >= live and stepApplies(t.step) and not isSkipped(t.s) and goalApplies(t.goal) then return true end
	end
	return false
end

-- Whether goal (work: kill, collect, interact, use) of step s, behind the live
-- step, stays a While you're here row though the player skipped its step: a
-- skip moves the route past the step, and only the quest the player skipped
-- (Engine.SkipQuest) goes with it (Fitz, #3385: skipping the kodo taming in
-- Desolace also dropped another quest's Scorpashi Venom in the same step,
-- and the guide later sent the player to hand that quest in).
-- So for a step that holds more than one quest's work: the goal's quest in
-- the log, not skipped, and still handed in ahead by this guide.
function Own.skipLeftWork(s, goal, live)
	local q = goal.quest
	if not (q and Own.HERE_VERBS[goal.t] and isSkipped(s)) then return false end
	local step = guide.steps[s]
	local other = false
	for _, x in ipairs(step.goals) do
		if x.quest and x.quest ~= q then other = true break end
	end
	if not other or not Guides.Matches(step.only, player) then return false end
	return Compat().IsOnQuest(q) and not Own.questSkipped(q) and Own.handedInAhead(q, live)
end

-- Quest q's built hand-in goal at its ender on map `map`, or nil (no Codex
-- record yet, no ender known, none of the character's side, or not on it).
-- An ender who walks about gets her walk as its one spot, its point in the
-- middle (Lookup.Walk: Nikova Raskol's round of Old Town, #3019), so the
-- line measures to it, the maps circle it and the line says she walks.
function Own.strandGoal(q, map)
	if Own.strandMap ~= map then Own.strandGoals, Own.strandMap = {}, map end
	local goal = Own.strandGoals[q]
	if goal ~= nil then return goal or nil end
	local X, Lk = ns.Codex, ns.Lookup
	local rec = X and X.Quest and Lk and Lk.QuestEnd and X.Quest(q)
	if not rec then return nil end
	local e = Lk.QuestEnd(rec["end"], ns.PlayerPoint(), nil, true)
	local sp = e and not e.hostile and e.spawn
	goal = false
	if sp and sp.map == map then
		goal = { t = "turnin", quest = q, title = Compat().GetQuestTitle(q) or rec.title, map = sp.map, x = sp.x, y = sp.y, f = sp.f, z = sp.z,
			npc = e.npc, npcName = e.npc and e.name or nil, object = e.object, objName = e.object and e.name or nil }
		-- An ender who walks about: her walk, not its point nearest the player (#3019).
		if Lk.Walk then Lk.Walk(goal) end
	end
	Own.strandGoals[q] = goal
	return goal or nil
end

-- Add the stranded hand-ins (above) to candidates list[1..n], after
-- Own.hereGroups (quests already there are left to their line; `key` set as
-- it sets it); -> the new n. Ranked after the route's next steps (near false).
function Own.hereStranded(list, n, live)
	if not Own.hereTurnins then return n end
	local C = Compat()
	local map = C.GetPlayerMapPosition()
	if not map then return n end
	local have
	for _, q in ipairs(C.GetLogQuests() or NONE) do
		if C.IsQuestReadyForTurnIn(q) and not Own.questSkipped(q) and not Own.handedInAhead(q, live) then
			if not have then
				have = {}
				for i = 1, n do have[list[i].goal.quest or 0] = true end
			end
			local goal = not have[q] and Own.strandGoal(q, map)
			if goal then
				local plan = ns.RoutePlan and ns.RoutePlan.GetTurnIn(q)
				-- A dungeon quest only its pick-up guide covers (pickupOnly) is
				-- not handed in ahead, though its status is "other".
				local later = plan and not plan.pickupOnly and (plan.status == "later" or plan.status == "future" or plan.status == "other")
				n = n + 1
				list[n] = { s = Own.STRAND_STEP, g = q, goal = goal, kind = "turnin", left = 0, places = 1,
					npcs = false, seen = false, spot = false, d = false, pick = 0,
					budget = Own.hereSeconds, xp = false, soon = false, visit = false, detour = 0, town = false, near = false, key = "t" .. q,
					sub = later and L["Handed in later on the route"] or L["Not handed in on the route ahead"],
					on = false, since = 0, yards = 0, serial = 0, view = false }
			end
		end
	end
	return n
end

-- The work of held quests the route does not do here (#2652: Ashenvale
-- Outrunners taken from Kuray'bin where Stonetalon's walk ends, which the
-- next guide works): a quest in the log, not ready, failed or skipped, that
-- no step of the loaded guide from the live step on works or hands in for
-- the character gets a work line per open quest-log line whose goal the
-- quest database places on the player's map (Own.objectiveGoal: its mob,
-- its item's best dropper or its object), measured and shown like a later
-- step's, its sub-line saying whether the route hands it in later; the
-- hand-in line follows once it is ready (Own.hereStranded). Only while the
-- quest database is loaded (a quest feature asked for it); nothing loads it
-- here. Goals are built once per quest line while the player stays on one
-- map, at step Own.OFF_STEP (g: quest * 100 + line).
Own.OFF_STEP = -4
Own.offGoals, Own.offMap = {}, nil -- quest * 100 + line -> goal | false; the map

-- Whether a step of the loaded guide from the live step on works quest q for
-- the character (a kill, collect, interact or use of it).
function Own.workedAhead(q, live)
	-- The guide's index of the quests it works anywhere (Own.hereGoalsOn): most held quests are none of them.
	local idx = Own.hereIndex[guide]
	if idx and idx.worked and not idx.worked[q] then return false end
	local steps = guide.steps
	for s = live, #steps do
		local step = steps[s]
		if stepApplies(step) and not isSkipped(s) then
			for _, goal in ipairs(step.goals) do
				if goal.quest == q and Own.HERE_VERBS[goal.t] and goalApplies(goal) then return true end
			end
		end
	end
	return false
end

-- Add the lines above to candidates list[1..n], after Own.hereStranded; -> the new n.
function Own.hereOffRoute(list, n, live)
	local Q = ns.QuestDB
	if not (Q and Q.IsLoaded()) then return n end
	local C = Compat()
	local map = C.GetPlayerMapPosition()
	if not map then return n end
	if Own.offMap ~= map then Own.offGoals, Own.offMap = {}, map end
	local have
	for _, q in ipairs(C.GetLogQuests() or NONE) do
		if not C.IsQuestReadyForTurnIn(q) and not C.IsQuestFailed(q) and not Own.questSkipped(q)
			and not Own.workedAhead(q, live) and not Own.handedInAhead(q, live) then
			if not have then
				have = {}
				for i = 1, n do have[list[i].goal.quest or 0] = true end
			end
			if not have[q] then
				for line, o in ipairs(C.GetQuestObjectives(q) or NONE) do
					if not o.finished then
						local g = q * 100 + line
						local goal = Own.offGoals[g]
						if goal == nil then
							goal = Own.objectiveGoal(q, line, o)
							if not (goal.map == map and goal.spots and Own.HERE_VERBS[goal.t]) then goal = false end
							Own.offGoals[g] = goal
						end
						if goal then
							local plan = ns.RoutePlan and ns.RoutePlan.GetTurnIn(q)
							local later = plan and not plan.pickupOnly and (plan.status == "later" or plan.status == "future" or plan.status == "other")
							n = n + 1
							list[n] = { s = Own.OFF_STEP, g = g, goal = goal, kind = "work", left = o.numRequired - o.numFulfilled, places = #goal.spots,
								npcs = Own.hereNpcsOf(goal), wait = false, seen = false, spot = false, d = false, pick = 0,
								budget = Own.hereSeconds, xp = false, soon = false, visit = false, detour = 0, town = false, near = false,
								key = q .. ":o" .. line,
								sub = later and L["Handed in later on the route"] or L["Not handed in on the route ahead"],
								tip = L["A quest in your log with an objective nearby that the route doesn't do here."],
								opened = false, on = false, since = 0, yards = 0, serial = 0, view = false }
						end
					end
				end
			end
		end
	end
	return n
end

-- Pick-ups for the guides after the loaded one (see "Accepts ahead"): an
-- accept of one of Own.laterGuides whose giver stands on the player's
-- continent, for a quest the loaded guide does not take, that the player
-- can take now (Own.laterOk with every prerequisite done; no `abandon` of it
-- on the way, as Own.laterWants) is a pick-up line like a later step's, at
-- step Own.NEXT_STEP (its goal in Own.nextGoals by quest), ranked after the
-- route's next steps (near false), its sub-line naming that guide. The first
-- guide's accept of a quest only, and none for a quest a line has already
-- (`key` set as Own.hereGroups sets it). -> the new n.
Own.NEXT_STEP = -3 -- the step of a later guide's pick-up line: no step of the loaded guide has it
Own.nextGoals = {} -- quest -> the later guide's accept goal of its pick-up line
function Own.hereNext(list, n)
	if not Own.hereTurnins then return n end
	local later = Own.laterGuides()
	if #later == 0 then return n end
	local C = Compat()
	local c = C.GetPlayerWorldPosition()
	if not c then return n end
	local level = player.level or 1
	local topQ, mine = level + Own.HERE_ABOVE, layoutOf(guide)
	local dropped, have, room = mine.drops, nil, nil
	for _, g in ipairs(later) do
		local idx = Own.inGuide(g, Own.hereGoalsOn, c)
		for i = 1, idx and #idx or 0, 2 do
			local s, j = idx[i], idx[i + 1]
			local goal = g.steps[s].goals[j]
			local q = goal.quest
			if goal.t == "accept" and not mine.accepts[q] and not dropped[q] and not goal.limit and not goal.optional and not goal.either
				and (tonumber(goal.qlvl) or 0) <= topQ and (tonumber(goal.minLevel) or 0) <= level
				and not C.IsOnQuest(q) and not questDone(q) and not missingPre(goal) then
				if not have then
					have = {}
					for m = 1, n do have[list[m].key or false] = true end
				end
				if room == nil then room = Own.logRoom() >= 1 end
				if not room then return n end
				if not have["a" .. q] and Own.inGuide(g, Own.laterOk, s, j, goal, Own.READY_NONE) then
					have["a" .. q] = true
					Own.nextGoals[q] = goal
					n = n + 1
					list[n] = { s = Own.NEXT_STEP, g = q, goal = goal, kind = "take", left = 0, places = 1,
						npcs = false, seen = false, spot = false, d = false, pick = 0,
						budget = Own.hereSeconds, xp = false, soon = false, visit = false, detour = 0, town = false, near = false, key = "a" .. q,
						sub = L["For %s, later on your route."]:format(g.title or g.id), later = g,
						tip = L["A guide later on your route takes this quest here: taken now, its step is done when you get there."],
						on = false, since = 0, yards = 0, serial = 0, view = false }
				end
			end
		end
		-- What this guide drops is no pick-up for a guide after it.
		local abandons = layoutOf(g).drops
		if next(abandons) then
			local both = {}
			for q in pairs(dropped) do both[q] = true end
			for q in pairs(abandons) do both[q] = true end
			dropped = both
		end
	end
	return n
end

-- Dungeon quests to take on the way (behavior.whileHereDungeons): a quest
-- Dungeons.TakeNow gives for the character's level (a dungeon's quest, or
-- the first open quest of its chain, for a dungeon at most TAKE_AHEAD levels
-- ahead) whose giver stands on the player's map is a pick-up line like a
-- later guide's, at step Own.DUNGEON_STEP (its built goal in
-- Own.dungeonGoals by quest), ranked after the route's next steps (near
-- false), its sub-line naming the dungeon and its levels. Not for a quest
-- the loaded guide takes (the route gets there) or one a line already has,
-- nor while the log has fewer than Dungeons.TAKE_ROOM free slots (the
-- guide's own quests come first). It costs the poll nothing more than any
-- pick-up line: the list is built once per level and quest log change.
-- -> the new n.
Own.DUNGEON_STEP = -5 -- the step of a dungeon quest's pick-up line: no step of the loaded guide has it
Own.dungeonGoals = {} -- quest -> its built accept goal at the giver
function Own.hereDungeons(list, n)
	local Dg = ns.Dungeons
	if not (ns.Get("behavior.whileHereDungeons") and Dg and Dg.TakeNow and Dg.IsEnabled and Dg.IsEnabled()) then return n end
	local C = Compat()
	local map = C.GetPlayerMapPosition()
	if not map or Own.logRoom() < Dg.TAKE_ROOM then return n end
	local mine, have = layoutOf(guide), nil
	for _, t in ipairs(Dg.TakeNow(player.level or 1)) do
		local q, pt = t.quest, t.giver
		if pt.map == map and not mine.accepts[q] and not C.IsOnQuest(q) and not questDone(q) then
			if not have then
				have = {}
				for m = 1, n do have[list[m].key or false] = true end
			end
			if not have["a" .. q] then
				have["a" .. q] = true
				local goal = Own.dungeonGoals[q]
				if not goal then
					local npc = pt.kind == "npc"
					goal = { t = "accept", quest = q, title = C.GetQuestTitle(q) or t.title, map = pt.map, x = pt.x, y = pt.y, f = pt.f,
						npc = npc and pt.id or nil, npcName = npc and pt.name or nil, object = not npc and pt.id or nil, objName = not npc and pt.name or nil }
					Own.dungeonGoals[q] = goal
				end
				local range = t.minLevel and t.maxLevel and t.minLevel ~= t.maxLevel and ("%d-%d"):format(t.minLevel, t.maxLevel) or tostring(t.minLevel or "")
				n = n + 1
				list[n] = { s = Own.DUNGEON_STEP, g = q, goal = goal, kind = "take", left = 0, places = 1,
					npcs = false, seen = false, spot = false, d = false, pick = 0,
					budget = Own.hereSeconds, xp = false, soon = false, visit = false, detour = 0, town = false, near = false, key = "a" .. q,
					sub = L["For %s (levels %s), to carry until then"]:format(t.name or t.key, range), dungeon = t.key,
					tip = t.forQuest and L["It opens a quest for %s: take it as you pass, and the dungeon's quest is ready when you get there."]:format(t.name or t.key)
						or L["A quest for %s: take it as you pass, and it is in your log when you get there."]:format(t.name or t.key),
					on = false, since = 0, yards = 0, serial = 0, view = false }
			end
		end
	end
	return n
end

-- Direct hand-ins whose items the player carries (#2561). A `turnin ...
-- direct` never enters the log, so the quest-log checks of a later step's
-- hand-in (Own.hereFits) and of the stranded ones never see it ready. One
-- whose step is gated on carrying what it asks for (`when has`: An Apple
-- Treat's Thunder Applejack, the Scourgestones, the Gorilla Fangs) is ready
-- while every such item is in the bags: then it is a hand-in line like
-- theirs, in a step ahead (the route reaches it: Own.hereSoonOf) or in one
-- the route passed while the bags lacked them (its `when` stored as skipped,
-- Own.latchWhen), so a hand-in the player qualifies for later is still
-- offered at its giver on this map. Never the live step's, one handed in, a
-- quest the player skipped, or one ahead the route skips.
Own.hereDirects = setmetatable({}, { __mode = "k" }) -- guide -> { s1, g1, s2, g2, ... }

-- Whether step's `when` holds a `has` (an item gate), and whether every one
-- of them holds now (-> gated, carried).
function Own.itemGate(step)
	local gated = false
	for _, p in ipairs(step.when or NONE) do
		if p.k == "has" and not p.neg then
			if not Own.predicateHolds(p) then return true, false end
			gated = true
		end
	end
	return gated, gated
end

-- Add the direct hand-ins above to candidates list[1..n]; -> the new n.
-- nearTo: the last of the route's next AHEAD steps (Own.hereBuild).
function Own.hereDirect(list, n, live, nearTo)
	if not Own.hereTurnins then return n end
	local idx = Own.hereDirects[guide]
	if not idx then
		idx = {}
		for s, step in ipairs(guide.steps) do
			if Own.itemGate(step) then
				for g, goal in ipairs(step.goals) do
					if goal.t == "turnin" and goal.direct and goal.quest and goal.map then
						idx[#idx + 1] = s
						idx[#idx + 1] = g
					end
				end
			end
		end
		Own.hereDirects[guide] = idx
	end
	if #idx == 0 then return n end
	local C, steps = Compat(), guide.steps
	local map = C.GetPlayerMapPosition()
	if not map then return n end
	local have
	for i = 1, #idx, 2 do
		local s, g = idx[i], idx[i + 1]
		local step = steps[s]
		local goal = step.goals[g]
		local q = goal.quest
		local ahead = s > live
		if s ~= live and goal.map == map and select(2, Own.itemGate(step)) and Guides.Matches(step.only, player)
			and not (ahead and (not stepApplies(step) or isSkipped(s)))
			and goalApplies(goal) and not C.IsQuestCompleted(q) and not goalDone(s, g, goal) and not Own.questSkipped(q) then
			if not have then
				have = {}
				for j = 1, n do have[list[j].goal.quest or 0] = true end
			end
			if not have[q] then
				have[q] = true
				n = n + 1
				list[n] = { s = s, g = g, goal = goal, kind = "turnin", left = 0, places = 1,
					npcs = false, seen = false, spot = false, d = false, pick = 0,
					budget = Own.hereSeconds, xp = false, soon = ahead and Own.hereSoonOf(s, goal, live) or false, visit = false,
					detour = 0, town = false, near = not ahead or s <= nearTo, key = "t" .. q,
					on = false, since = 0, yards = 0, serial = 0, view = false }
			end
		end
	end
	return n
end

-- The build an evaluation queued (evaluate), the frame after it; nothing
-- when an earlier build has caught up. The arrival poll runs while there are
-- candidates to measure (updateTicker), and a clicked line that went asks
-- for one more evaluation, as when the build ran inside it. In a fight it
-- waits for the fight's end (Own.hereOwed, PLAYER_REGEN_ENABLED): the lines
-- hold through a fight (Own.hereTick).
Own.hereQueued = false
function Own.hereLater()
	Own.hereQueued = false
	if not (Own.hereDirty or Own.hereGuide ~= guide or Own.hereTabsAt ~= #tabs) then return end
	if Compat().InCombat() then
		Own.hereOwed = true
		return
	end
	Own.hereOwed = false
	local aimed = Own.hereBuild()
	updateTicker()
	if aimed then requestUpdate() end
end

-- Build the candidates (Own.hereAll[1..hereAllN], route order) for the
-- active tab's live step, from every later step's goals of the loaded guide
-- on the player's continent (any zone of it: the poll measures them in world
-- yards), and keep the line on its goal while that is still one. True when a
-- line the player had clicked went (the arrow goes back to the guide).
function Own.hereBuild()
	Own.hereDirty = false
	Own.hereOwed = false
	local pc = Compat().GetPlayerWorldPosition()
	local aimed = false
	if Own.hereGuide ~= guide then
		aimed = Own.hereClear(false)
		Own.hereGuide = guide
	end
	local list, n = {}, 0
	Own.hereAll, Own.hereEscort = list, false
	local live = computed
	local active = guide and live and logReady and ns.Get("behavior.whileHere")
	Own.hereFlyBuild(active and pc or nil)
	Own.hereGatherBuild(active and pc or nil)
	Own.hereVendorBuild(active and pc or nil, live)
	local tabChanged = Own.hereTabBuild(active and pc or nil)
	if active then
		-- Collected in one go, as a step's view is built: each goal's done
		-- answer once (Own.doneMemo), however many lines and checks ask it.
		local fresh = not Own.doneMemo
		if fresh then Own.doneMemo = {} end
		local ok, got = pcall(Own.hereCollect, list, live, pc)
		if fresh then Own.doneMemo = nil end
		if not ok then error(got, 0) end
		n = got
	end
	Own.hereAllN = n
	-- The poll measures them all, or the nearest HERE_MAX (picked at its next
	-- run, from where the player stands).
	if n <= Own.HERE_MAX then
		Own.hereList, Own.hereN, Own.hereCut = list, n, false
	else
		Own.hereList, Own.hereN, Own.hereCut, Own.herePickC = Own.herePicked, 0, true, nil
	end
	-- Each line stays on its goal while that is a candidate (its count may
	-- have changed; it takes over the new entry), else on another step's copy
	-- of its objective (Own.hereKey: the step it measured to was done or
	-- skipped; not while the player's click leads the arrow to it); a goal
	-- done or no longer one ends it.
	local on, changed = Own.hereOn, false
	local i = 1
	while i <= Own.hereOnN do
		local cur, e = on[i], nil
		for j = 1, n do
			if list[j].goal == cur.goal then
				e = list[j]
				break
			end
		end
		if not e and cur.key and aim ~= cur.goal then
			for j = 1, n do
				local o = list[j]
				if o.key == cur.key and not o.on then
					e = o
					break
				end
			end
		end
		if e then
			e.on, e.since, e.yards, e.serial, e.view, e.spot, e.seen = true, cur.since, cur.yards, cur.serial, cur.view, cur.spot, cur.seen
			if e.goal ~= cur.goal then e.spot, e.view, changed = false, false, true end
			if e.first ~= cur.first or e.near ~= cur.near then e.view, changed = false, true end
			if e.left ~= cur.left then
				-- Worked on: its time starts again.
				e.since, e.view, changed = GetTime(), false, true
			end
			on[i] = e
			i = i + 1
		elseif cur.kind == "flight" and Own.hereFlyHolds(cur) then
			-- A flight path line: while its flight master is a candidate (Own.hereFly).
			i = i + 1
		elseif (cur.kind == "sell" or cur.kind == "repair" or cur.kind == "rune") and Own.hereVendorHolds(cur) then
			-- A sell, repair or rune reminder: while the bags, the gear or the route still need it (Own.hereVendor).
			i = i + 1
		elseif cur.kind == "gather" and Own.hereGatherHolds(cur) then
			-- A gathering spot line: while its kind of node is a candidate (Own.hereGather).
			i = i + 1
		elseif cur.kind == "tab" and Own.hereTabHolds(cur) then
			-- An other tab's item line: while that tab's step still asks for the item (Own.hereTab).
			i = i + 1
		elseif Own.hereRemove(i, false) then
			aimed = true
		end
	end
	Own.here = on[1]
	if changed or tabChanged then ns.Fire("WHILE_HERE_CHANGED") end
	return aimed
end

-- Own.hereBuild's candidates for the active tab's live step `live`, the
-- player at continent `pc`, into `list` (route order) -> how many.
function Own.hereCollect(list, live, pc)
	local n = 0
	if not player then refreshPlayer() end
	Own.hereTop = (player.level or 1) + Own.HERE_MOBS_ABOVE
	Own.hereRadius = tonumber(ns.Get("behavior.whileHereRadius")) or 180
	Own.hereTurnins = ns.Get("behavior.whileHereTurnins") and true or false
	Own.hereSeconds = tonumber(ns.Get("behavior.whileHereTurninSeconds")) or 20
	local steps = guide.steps
	-- Only once the escort runs (its quest taken): before that, the step's
	-- other work (Ignition's key before The Escape) leaves room for lines.
	Own.hereEscort = Engine.EscortRunning()
	-- The route's next AHEAD steps (for the character, not skipped): their
	-- lines are near-term and rank first; later ones read "later in this
	-- guide". Of the first HERE_SOON_STEPS of them, the last step and the
	-- NPCs and objects of their open goals (Own.hereSoonTo, Own.hereSoonAt:
	-- objects negated): a hand-in or pick-up anywhere else is no "soon" one
	-- (Own.hereFits).
	local nearTo, k = live, 0
	local soonAt = Own.hereSoonAt
	for key in pairs(soonAt) do soonAt[key] = nil end
	Own.hereSoonTo = live
	local scan = math.max(Own.AHEAD, Own.HERE_SOON_STEPS)
	for s = live + 1, #steps do
		if stepApplies(steps[s]) and not isSkipped(s) then
			k = k + 1
			if k > scan then break end
			if k <= Own.HERE_SOON_STEPS then
				Own.hereSoonTo = s
				for g, other in ipairs(steps[s].goals) do
					if (other.npc or other.object) and goalApplies(other) and not goalDone(s, g, other) then
						if other.npc then soonAt[other.npc] = true end
						if other.object then soonAt[-other.object] = true end
					end
				end
			end
		end
		if k <= Own.AHEAD then nearTo = s end
	end
	-- Every goal of the loaded guide on the player's continent, whatever
	-- map it is on (Own.hereGoalsOn).
	local idx = pc and Own.hereGoalsOn(pc)
	if idx then
		local C, shown = Compat(), Own.hereShown()
		local at, ok = nil, false -- the step last checked, and whether it applies
		-- Pick-ups at all (the setting; room in the log, read once and only
		-- for an accept that passes the cheap checks), and the level they may
		-- be: what rules most accepts out before the costly checks.
		local takes, room = Own.hereTurnins, nil
		local level = player.level or 1
		local topQ = level + Own.HERE_ABOVE
		-- Quests an update passed behind the player (Engine.GetBehind): their
		-- work counts on steps behind the live one too; else those steps are
		-- skipped at once.
		local all = ns.CharState().behind
		local behind = type(all) == "table" and all[guide.id] or nil
		-- Pick-ups a profession learned since opened behind the player (Own.noteOpened, #2749), while the
		-- step's `when` still holds now: a camp item learned since (`!knows`) closes its Camping 101 again (#4613).
		local opens = ns.CharState().opened
		local opened = type(opens) == "table" and opens[guide.id] or nil
		for i = 1, #idx, 2 do
			local s = idx[i]
			local goal = steps[s].goals[idx[i + 1]]
			local q = goal.quest
			local back = behind ~= nil and behind[q] and true or false
			-- A carried accept the route passed waiting for the level (Own.carryPassed):
			-- a pick-up line behind the live step too, its giver's next pass.
			local carried = s < live and Own.carryPassed(s, goal)
			-- Work of a skipped step behind the player for a quest still handed in ahead (Own.skipLeftWork): a
			-- skip moves the route past the step, not past the other quests' items in it (#3385).
			local leftWork = s < live and not back and not carried and Own.skipLeftWork(s, goal, live)
			local fresh = s < live and not back and opened ~= nil and goal.t == "accept" and opened[q] == true
				and Own.whenFails(steps[s]) == nil
			if (back and Own.behindApplies(steps[s], goal)) or (not back and (s > live or carried or leftWork or fresh)) then
				local g = idx[i + 1]
				local on = C.IsOnQuest(q)
				local take = not on and takes and goal.t == "accept" and (s > live or carried or fresh) and not goal.limit and not goal.optional and not goal.either
					and (tonumber(goal.qlvl) or 0) <= topQ and (tonumber(goal.minLevel) or 0) <= level and not questDone(q) and not missingPre(goal)
				if take then
					if room == nil then room = Own.logRoom() >= 1 end
					take = room
				end
				if (on and not C.IsQuestFailed(q)) or take then
					if s ~= at then at, ok = s, stepApplies(steps[s]) and not isSkipped(s) end
					local kind, left, soon, wait = nil, nil, false, false
					if ok or back or leftWork or fresh then kind, left, soon, wait = Own.hereFits(s, g, goal, live, shown, nearTo) end
					if kind then
						n = n + 1
						-- places: where the target spawns on the map (Own.hereTick
						-- prefers the fewest). spot, d, pick: Own.hereDistance's and
						-- Own.herePick's, set here so the poll adds no keys.
						local spots = kind == "work" and goal.spots
						-- budget, xp: a hand-in's seconds of detour (with a visit's credit:
						-- the trip back it saves) and whether waiting costs XP; soon: the
						-- route reaches it anyway (only at its NPC); visit: Own.hereVisit's;
						-- detour, town: Own.hereDistance's.
						local xp = kind == "turnin" and Own.hereXpLoss(s, goal, live)
						-- supply: the item several quests' payments draw on as one stack (Own.sharedCollect): their lines are one
						-- (Own.hereKey).
						local supply = kind == "work" and select(5, goalDone(s, g, goal)) == "shared" and goal.item or false
						local visit = kind == "turnin" and not soon and Own.hereVisit(s, goal, live) or false
						local budget = Own.hereSeconds * (xp and Own.HERE_XP or 1)
						if visit and budget > 0 then budget = budget + visit.credit end
						list[n] = { s = s, g = g, goal = goal, kind = kind, left = left, places = spots and #spots or 1,
							npcs = kind == "work" and Own.hereNpcsOf(goal), wait = wait, supply = supply, seen = false, spot = false, d = false, pick = 0,
							budget = budget, xp = xp or false, soon = soon or false, visit = visit, detour = 0, town = false, near = back or s <= nearTo,
							-- opened: a pick-up a profession learned since opened behind the player (Own.noteOpened).
							opened = fresh,
							-- A shown line's: on, since (its time), yards (shown), serial (`appeared`), view.
							on = false, since = 0, yards = 0, serial = 0, view = false }
					end
				end
			end
		end
	end
	-- One line per objective, hand-in and pick-up (Own.hereGroups).
	n = Own.hereGroups(list, n)
	-- Finished quests no step ahead hands in, at their ender on this map.
	n = Own.hereStranded(list, n, live)
	-- Held quests the route does not work here: their work at the quest database's places (#2652).
	n = Own.hereOffRoute(list, n, live)
	-- Pick-ups for the guides after this one.
	n = Own.hereNext(list, n)
	-- Dungeon quests to take on the way.
	n = Own.hereDungeons(list, n)
	-- Direct hand-ins whose items are in the bags (#2561).
	return Own.hereDirect(list, n, live, nearTo)
end

-- The shown line with goal `goal`, or nil.
function Own.hereOf(goal)
	local on = Own.hereOn
	for i = 1, Own.hereOnN do
		if on[i].goal == goal then return on[i] end
	end
	return nil
end

-- Whether another step's copy of candidate e's objective shows (e.group,
-- Own.hereGroups): then e never shows beside it. Allocation-free.
function Own.hereGroupOn(e)
	local group = e.group
	if not group then return false end
	for k = 1, #group do
		local o = group[k]
		if o ~= e and o.on then return true end
	end
	return false
end

-- Shown line i and its yards from world point c, px, py (Own.hereDistance):
-- one of an objective several steps hold (e.group) measures to the nearest
-- copy not quiet, which takes the line over (its row, time and serial: no
-- new chime), so its row, reach and arrow go by the camp the player is at
-- while it reads the earliest step (Own.hereViewOf). Not while the player's
-- click leads the arrow to it. Allocation-free.
function Own.hereNearest(i, c, px, py)
	local on = Own.hereOn
	local cur = on[i]
	local d = Own.hereDistance(cur, c, px, py)
	local group = cur.group
	if not group or aim == cur.goal then return cur, d end
	local best, bestD = cur, d
	for k = 1, #group do
		local o = group[k]
		if o ~= cur and not Own.hereQuiet[o.goal] then
			local od = Own.hereDistance(o, c, px, py)
			if od and (not bestD or od < bestD) then best, bestD = o, od end
		end
	end
	if best ~= cur then
		best.on, best.since, best.yards, best.serial, best.view, best.d = true, cur.since, cur.yards, cur.serial, false, bestD
		cur.on, cur.view = false, false
		on[i] = best
		Own.here = on[1]
		ns.Fire("WHILE_HERE_CHANGED")
	end
	return best, bestD
end

-- End line i (dismissed: Own.hereDismiss). True when the player had clicked
-- it: the arrow goes back to the guide. Allocation-free unless dismissed.
function Own.hereRemove(i, dismissed)
	local on, n = Own.hereOn, Own.hereOnN
	local cur = on[i]
	if not cur then return false end
	if dismissed then Own.hereDismiss(cur) end
	for j = i, n - 1 do on[j] = on[j + 1] end
	on[n] = nil
	Own.hereOnN = n - 1
	cur.on, cur.view = false, false
	Own.here = on[1]
	local aimed = aim == cur.goal
	if aimed then aim = nil end
	ns.Fire("WHILE_HERE_CHANGED")
	return aimed
end

-- End every line, and forget the parked ones (Own.herePark). True when the
-- player had clicked one.
function Own.hereClear()
	local aimed = false
	while Own.hereOnN > 0 do
		if Own.hereRemove(Own.hereOnN, false) then aimed = true end
	end
	for k = Own.hereParkedN, 1, -1 do Own.hereParked[k] = nil end
	Own.hereParkedN = 0
	return aimed
end

-- Never while dead or a ghost, in an instance, on a taxi, while a Hearthstone is cast, or while a
-- timed quest (Compat.QuestTimerRunning: the old timer list or the quest
-- log's time allowed, which Forever's client has; the old list alone when
-- Compat gives no answer) or the live step's escort runs: why (for the bug
-- report), or false. Allocation-free.
function Own.hereBlocked()
	if Own.hereEscort then return "escort" end
	-- Dead or a ghost: no hand-in, pick-up or kill can be done until revived.
	if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return "dead" end
	if IsInInstance and IsInInstance() then return "instance" end
	if UnitOnTaxi and UnitOnTaxi("player") then return "flight" end
	local C = Compat()
	local timed = C.QuestTimerRunning and C.QuestTimerRunning()
	if timed == nil then timed = GetQuestTimers and GetQuestTimers() end
	if timed then return "timed quest" end
	if UnitCastingInfo then
		local spell = select(9, UnitCastingInfo("player"))
		if spell and Own.HERE_HEARTH[spell] then return "hearthing" end
	end
	return false
end

-- Yards from the player to candidate e: a goal's nearest spawn spot (its
-- centre, at the player's level; e.spot: that spot; every place the target
-- spawns, the alternatives too; once the player aimed the arrow at it, the
-- spot the arrow leads to), else its point; a hand-in's NPC (with its
-- detour and whether it is in the player's town: e.detour, e.town). The row, the
-- reach and the arrow so measure to the same point (Fitz: the row said 180 yd
-- to a zone-wide area's edge, the arrow 393 to its spot). A mob of the goal's
-- seen around the player (Own.hereSaw: a nameplate, the target, the
-- mouseover) puts it at HERE_SEEN yards at most (e.seen), whatever the spawn
-- data says. Nil on another continent and none seen. Allocation-free once
-- the places are resolved.
function Own.hereDistance(e, c, px, py)
	local goal = e.goal
	local best = nil
	if e.kind == "work" then
		local spots = goal.spots
		local led = spots and aim == goal and Spots.chosen[goal]
		if led then
			best, e.spot = Spots.dist(goal, led, c, px, py), led
		elseif spots then
			local top, lvl = Own.hereTop, goal.lvl
			for i = 1, #spots do
				local s = spots[i]
				local l = s.lvl or lvl
				if not (l and top and l > top) then
					local d = Spots.dist(goal, s, c, px, py)
					if d and (not best or d < best) then best, e.spot = d, s end
				end
			end
		else
			local gc, gx, gy = goalWorld(goal)
			if gc == c then best = ((gx - px) ^ 2 + (gy - py) ^ 2) ^ 0.5 end
		end
		-- The nearest camp is shared; another source is still offered when it is nearest.
		if best and e.wait and e.wait[e.spot] then return nil end
		local npcs, seen = e.npcs, false
		if npcs then
			for i = 1, #npcs do
				if Own.hereSaw(npcs[i]) then
					seen = true
					break
				end
			end
		end
		e.seen = seen
		if seen and not (best and best <= Own.HERE_SEEN) then best = Own.HERE_SEEN end
		return best
	end
	local gc, gx, gy = goalWorld(goal)
	if gc ~= c then return nil end
	local d = ((gx - px) ^ 2 + (gy - py) ^ 2) ^ 0.5
	e.detour = Own.hereDetour(c, px, py, gx, gy, d)
	e.town = d <= Own.HERE_TOWN and Own.hereResting()
	return d
end

-- Where the player is headed: the world point of the waypoint (the live
-- step's, or a line the player clicked), or nil. Allocation-free: resolved
-- once per waypoint.
function Own.hereHeading()
	local wp = waypoint
	if wp ~= Own.hereWp then
		Own.hereWp, Own.hereWpC = wp, nil
		if wp and wp.map and wp.x and wp.y then Own.hereWpC, Own.hereWpX, Own.hereWpY = Compat().MapToWorld(wp.map, wp.x, wp.y, wp.f) end
	end
	return Own.hereWpC, Own.hereWpX, Own.hereWpY
end

-- Seconds of extra walking to visit a hand-in's NPC at gx, gy (d yards from
-- the player) and go on to where the player is headed, against going there
-- straight: the straight lines HERE_WINDING longer, at run speed
-- (HERE_SPEED), as the walking router counts a walk it has no path for, so
-- the two agree on open ground. Headed nowhere, or to another continent:
-- there and back. Allocation-free.
function Own.hereDetour(c, px, py, gx, gy, d)
	local tc, tx, ty = Own.hereHeading()
	local extra
	if tc == c then
		extra = d + ((gx - tx) ^ 2 + (gy - ty) ^ 2) ^ 0.5 - ((px - tx) ^ 2 + (py - ty) ^ 2) ^ 0.5
	else
		extra = 2 * d
	end
	return extra > 0 and extra * Own.HERE_WINDING / Own.HERE_SPEED or 0
end

-- Whether the player rests in a town (an inn's or a city's rest area).
function Own.hereResting()
	return IsResting ~= nil and Compat().Readable(IsResting()) == true
end

-- Whether candidate e, d yards off (Own.hereDistance's), is in reach: an
-- objective or a gathering spot (HERE_RADIAL) within
-- behavior.whileHereRadius yards; a hand-in, a pick-up or a flight master in
-- the player's town or at most its seconds out of the way (0: in town only),
-- never past HERE_FAR (a flight master: e.far, Own.hereFlyBuild).
Own.HERE_RADIAL = { work = true, gather = true, tab = true }
function Own.hereIn(e, d)
	if not Own.HERE_RADIAL[e.kind] then
		if Own.hereAt(e, d) then return true end
		return not e.soon and d <= (e.far or Own.HERE_FAR) and (e.town or (e.budget > 0 and e.detour <= e.budget))
	end
	return d <= (Own.hereRadius or 180)
end

-- Whether hand-in e, d yards off, is at its NPC (HERE_AT yards) while its
-- seconds allow one out of town or the player rests in one: then it shows
-- whatever its detour or step, as 0.3.5 showed it.
function Own.hereAt(e, d)
	return d <= Own.HERE_AT and (e.budget > 0 or e.town)
end

-- Whether a shown line, d yards off, goes: an objective or a gathering spot
-- past HERE_CLEAR times the radius; a hand-in, a pick-up or a flight master
-- never at its NPC (Own.hereAt), one the route reaches anyway (e.soon) past
-- HERE_CLEAR times HERE_AT, else past HERE_CLEAR times HERE_FAR (e.far), or
-- out of town with its detour past HERE_CLEAR times its seconds and
-- HERE_SLACK more; never further than HERE_CLEAR_MAX.
function Own.herePast(e, d)
	local clear, top = Own.HERE_CLEAR, Own.HERE_CLEAR_MAX
	if not Own.HERE_RADIAL[e.kind] then
		if Own.hereAt(e, d) then return false end
		if e.soon then return d > Own.HERE_AT * clear end
		return d > math.min((e.far or Own.HERE_FAR) * clear, top) or (not e.town and e.detour > e.budget * clear + Own.HERE_SLACK)
	end
	return d > math.min((Own.hereRadius or 180) * clear, top)
end

-- Hand-ins the walk check turned away (Own.hereMayShow), per goal: { at, c,
-- x, y, wp, why } (when, where the player stood, the waypoint then, and why:
-- "floor", "walk" or "detour"). Checked again HERE_RECHECK s on, once the
-- player has moved HERE_REPICK yards, or for another waypoint.
Own.hereWalked = setmetatable({}, { __mode = "k" })

function Own.hereTurnAway(e, why)
	local w = Own.hereWalked[e.goal]
	if not w then
		w = {}
		Own.hereWalked[e.goal] = w
	end
	local c, x, y = Compat().GetPlayerWorldPosition()
	w.at, w.c, w.x, w.y, w.wp, w.why = GetTime(), c, x or 0, y or 0, waypoint, why
	return false
end

-- Whether hand-in e, d yards off, waits after being turned away
-- (Own.hereWalked); at its NPC (Own.hereAt) only another floor keeps it
-- waiting. Allocation-free.
function Own.hereWalkWait(e, c, px, py, d)
	local w = Own.hereWalked[e.goal]
	if not w or w.c ~= c or w.wp ~= waypoint or GetTime() - w.at >= Own.HERE_RECHECK then return false end
	if w.why ~= "floor" and d and Own.hereAt(e, d) then return false end
	return (px - w.x) ^ 2 + (py - w.y) ^ 2 <= Own.HERE_REPICK * Own.HERE_REPICK
end

Own.hereBack = {} -- the hand-in check's waypoint (reused)

-- Whether hand-in goal `goal`, d yards off on another floor, is a short walk
-- up or down: the walking router's way to it at its height (`z`) no longer
-- than the town's walk check allows (HERE_WALK times the straight line, and
-- 20 yd): a staircase in a house (#3751: Loremaster Dibbs and Magistrate
-- Maleb upstairs in Southshore's town hall, 113 yd off, turned away). A level
-- reached by a lift or a long way round (Undercity, Thunder Bluff, a cave
-- whose mouth is round the hill) is longer, and no answer from the router
-- (no Nav, busy, no route) keeps the floor's word.
function Own.hereStairs(goal, d)
	local nav = ns.Nav
	if not (d and nav and nav.EstimateTravel) then return false end
	local to = Own.hereTo
	to.map, to.f, to.x, to.y, to.z = goal.map, goal.f, goal.x, goal.y, goal.z
	local ok, there = pcall(nav.EstimateTravel, nil, to, true, true)
	to.z = nil
	return ok and type(there) == "number" and there * Own.HERE_SPEED <= d * Own.HERE_WALK + 20 or false
end

-- A hand-in, once as it would appear (Own.hereMayShow): never on another
-- floor (the NPC's height `z` against the player's floor, Nav's walking
-- engine: Undercity's levels, Thunder Bluff's rises, a cave under the
-- hill) unless the walk to it on its floor is a short one (Own.hereStairs:
-- Southshore's town hall, its upstairs a staircase away, #3751); in the player's town,
-- a walk there not far longer than the straight line (a canal, a lift
-- without heights); else the detour the walking router gives (there, on to
-- the waypoint, less the waypoint straight from here) at most its seconds:
-- an NPC across a river is minutes out of the way, a few yards off. No
-- answer from the router lets the straight lines' word stand.
function Own.hereTurninOk(e, d)
	local goal, nav = e.goal, ns.Nav
	local W = nav and nav.walk
	if goal.z and W and W.Floor then
		local c, px, py = Compat().GetPlayerWorldPosition()
		local ok, z = pcall(W.Floor, c, px, py)
		if ok and type(z) == "number" and math.abs(z - goal.z) > Own.HERE_FLOOR and not Own.hereStairs(goal, d) then return Own.hereTurnAway(e, "floor") end
	end
	if Own.hereAt(e, d) then return true end
	if not (nav and nav.EstimateTravel) then return true end
	local to = Own.hereTo
	to.map, to.f, to.x, to.y = goal.map, goal.f, goal.x, goal.y
	local ok, there = pcall(nav.EstimateTravel, nil, to, true, true)
	if not (ok and type(there) == "number") then return true end
	if e.town then
		if there * Own.HERE_SPEED > d * Own.HERE_WALK + 20 then return Own.hereTurnAway(e, "walk") end
		return true
	end
	local extra = 2 * there
	local c = Compat().GetPlayerWorldPosition()
	local wp = waypoint
	if wp and Own.hereHeading() == c then
		local back = Own.hereBack
		back.map, back.f, back.x, back.y = wp.map, wp.f, wp.x, wp.y
		local ok1, on = pcall(nav.EstimateTravel, to, back, true, true)
		local ok2, direct = pcall(nav.EstimateTravel, nil, back, true, true)
		if not (ok1 and ok2 and type(on) == "number" and type(direct) == "number") then return true end
		extra = there + on - direct
	end
	if extra <= e.budget then return true end
	return Own.hereTurnAway(e, "detour")
end

-- Once, as the line would appear: not on a boat, zeppelin or tram, and the
-- walk there (Nav's budgeted estimate) not far longer than the straight
-- line (a hand-in or a pick-up: Own.hereTurninOk). No answer (no Nav, busy,
-- no route) lets it show, and so does a mob of it seen right here (e.seen).
function Own.hereMayShow(e, d)
	local T = ns.Transit
	if T and T.Riding and T.Riding() then return false end
	if not Own.HERE_RADIAL[e.kind] then
		if not Own.hereTurninOk(e, d) then return false end
		Own.hereWalked[e.goal] = nil
		return true
	end
	if e.seen then return true end
	local nav = ns.Nav
	if not (nav and nav.EstimateTravel) then return true end
	local goal, s, to = e.goal, e.spot, Own.hereTo
	to.map, to.f = goal.map, goal.f
	to.x, to.y = s and s.x or goal.x, s and s.y or goal.y
	local ok, seconds = pcall(nav.EstimateTravel, nil, to, true, true)
	if not (ok and type(seconds) == "number") then return true end
	return seconds * Own.HERE_SPEED <= d * Own.HERE_WALK + 20
end

-- The nearest HERE_MAX candidates not quiet (Own.hereAll) into
-- Own.herePicked, from world position c, px, py. Allocation-free.
function Own.herePick(c, px, py)
	local all, quiet, picked = Own.hereAll, Own.hereQuiet, Own.herePicked
	local serial = (Own.herePickSerial or 0) + 1
	Own.herePickSerial = serial
	for i = 1, Own.hereAllN do
		local e = all[i]
		e.d = not quiet[e.goal] and Own.hereDistance(e, c, px, py) or false
	end
	local k = 0
	while k < Own.HERE_MAX do
		local best = nil
		for i = 1, Own.hereAllN do
			local e = all[i]
			if e.d and e.pick ~= serial and (not best or e.d < best.d) then best = e end
		end
		if not best then break end
		best.pick, k = serial, k + 1
		picked[k] = best
	end
	for i = k + 1, #picked do picked[i] = nil end
	Own.hereN, Own.herePickC, Own.herePickX, Own.herePickY = k, c, px, py
end

-- Whether candidate e at d yards ranks before `other` at otherD: a quest's
-- whose timer runs first (Own.hereTimed), then one of the route's next
-- steps (e.near) before one later in the guide, then the one whose target
-- spawns in the fewest places on the map (a camp or a pool before mobs
-- found all over the zone), then the nearest.
function Own.hereBefore(e, d, other, otherD)
	if not other then return true end
	local timed = Own.hereTimed(e)
	if timed ~= Own.hereTimed(other) then return timed end
	if e.near ~= other.near then return e.near end
	return e.places < other.places or (e.places == other.places and d < otherD)
end

-- A timed quest's clock runs (Own.hereBlocked's "timed quest"): its own lines
-- still come, before any other (Own.hereBefore), so its objectives and its
-- hand-in show on the way; every other line waits here as it was
-- (Own.herePark) and shows again once the clock stops (Own.hereUnpark), as
-- after a flight. Own.hereTimers: Compat.QuestTimers' reading, each poll
-- that ranks or parks.
Own.hereParked, Own.hereParkedN, Own.hereTimers = {}, 0, {}

-- Whether line e is a quest's whose timer runs: the client's reading, or
-- Quests/Timed.lua's clock (a delivery the client may not report: Timed.Left).
function Own.hereTimed(e)
	local q = e.goal.quest
	return Own.hereTimers[q] ~= nil or (ns.Timed ~= nil and ns.Timed.Left(q) ~= nil)
end

-- Park every shown line of a quest without a running timer. True when the
-- player had clicked one (the arrow goes back to the guide).
function Own.herePark()
	local on, aimed, moved = Own.hereOn, false, false
	local i = 1
	while i <= Own.hereOnN do
		local e = on[i]
		if Own.hereTimed(e) then
			i = i + 1
		else
			for j = i, Own.hereOnN - 1 do on[j] = on[j + 1] end
			on[Own.hereOnN] = nil
			Own.hereOnN = Own.hereOnN - 1
			Own.hereParkedN = Own.hereParkedN + 1
			Own.hereParked[Own.hereParkedN] = e
			e.on = false
			if aim == e.goal then aim, aimed = nil, true end
			moved = true
		end
	end
	if moved then
		Own.here = on[1]
		ns.Fire("WHILE_HERE_CHANGED")
	end
	return aimed
end

-- The clock stopped: each parked line whose goal is still a candidate shows
-- again (the candidate Own.hereBuild made for it since takes its row, and
-- its text while its count is the same), its time starting anew, in its
-- place by the distance it showed, while fewer than HERE_SHOW show; the
-- rest come again in reach like any other.
function Own.hereUnpark()
	local all, on, now, back = Own.hereAll, Own.hereOn, GetTime(), false
	for k = 1, Own.hereParkedN do
		local p = Own.hereParked[k]
		Own.hereParked[k] = nil
		local e = nil
		for j = 1, Own.hereAllN do
			if all[j].goal == p.goal then
				e = all[j]
				break
			end
		end
		if e and not e.on and not Own.hereGroupOn(e) and Own.hereOnN < Own.HERE_SHOW then
			if e ~= p then
				e.yards, e.serial, e.spot, e.seen = p.yards, p.serial, p.spot, p.seen
				e.view = e.left == p.left and p.view or false
			end
			e.on, e.since, e.d = true, now, p.yards
			local n, at = Own.hereOnN, Own.hereOnN + 1
			for j = 1, n do
				if e.d < (on[j].d or math.huge) then
					at = j
					break
				end
			end
			for j = n, at, -1 do on[j + 1] = on[j] end
			on[at], Own.hereOnN = e, n + 1
			back = true
		end
	end
	Own.hereParkedN = 0
	if back then
		Own.here = on[1]
		ns.Fire("WHILE_HERE_CHANGED")
	end
end

-- The arrival poll (c nil: no position). Keeps or ends the lines shown
-- (each by its own distance and time), then while fewer than HERE_SHOW show
-- adds the best of the candidates in reach, in rank order (Own.hereBefore:
-- which show). The lines read nearest first: a new one takes its place by
-- distance, and two shown swap only once the lower is HERE_ORDER yards
-- nearer, so rows do not jump. Allocation-free. With HERE_SHOW lines up,
-- only those are measured. True when a line the player had clicked went
-- (the arrow goes back to the guide). A build an evaluation queued for the
-- next frame (Own.hereLater) runs first when the poll comes before it, so
-- the poll never measures the candidates or the radius from before.
function Own.hereTick(c, px, py)
	if Own.hereQueued then Own.hereLater() end
	if Own.hereOnN == 0 and Own.hereAllN == 0 and Own.hereFlyN == 0 and Own.hereGatherN == 0 and Own.hereVendorN == 0 and Own.hereTabN == 0 then return false end
	-- On a taxi, boat or zeppelin, in an instance, hearthing or the live
	-- step's escort: the lines shown hide and wait (Own.hereHeld), no new one
	-- comes, nothing goes by distance or time, nothing counts as left. Back,
	-- they show again as they were (no chime, no ping), their time starting
	-- anew; then the usual rules apply from where the player is. A timed
	-- quest's clock holds only the other quests' lines (Own.herePark).
	local blocked = c and Own.hereBlocked() or false
	local timedOnly = blocked == "timed quest"
	local held = not c or (blocked and not timedOnly) or (ns.Transit and ns.Transit.Riding and ns.Transit.Riding()) or false
	if held then
		if not Own.hereHeld then
			Own.hereHeld = true
			if Own.hereOnN > 0 then ns.Fire("WHILE_HERE_CHANGED") end
		end
		return false
	end
	if Own.hereHeld then
		Own.hereHeld = false
		local now = GetTime()
		for j = 1, Own.hereOnN do Own.hereOn[j].since = now end
		if Own.hereOnN > 0 then ns.Fire("WHILE_HERE_CHANGED") end
	end
	local C, parked = Compat(), false
	if timedOnly then
		Own.hereTimers = C.QuestTimers and C.QuestTimers(Own.hereTimers) or Own.hereTimers
		parked = Own.herePark()
	elseif Own.hereParkedN > 0 then
		Own.hereUnpark()
	end
	if UnitAffectingCombat and UnitAffectingCombat("player") then return parked end
	local step, on, aimed, now = Own.HERE_STEP, Own.hereOn, parked, GetTime()
	local i = 1
	while i <= Own.hereOnN do
		local cur, d = Own.hereNearest(i, c, px, py)
		if not d or Own.herePast(cur, d) then
			if Own.hereRemove(i, false) then aimed = true end
		elseif not Own.hereIn(cur, d) and now - cur.since > Own.HERE_SECONDS then
			-- Out of reach (no spawn area in reach, none of its mobs in sight)
			-- for HERE_SECONDS without going past the clear distance: it goes.
			Own.hereGroupSet(cur, Own.hereExpiredAt, now)
			if Own.hereRemove(i, false) then aimed = true end
		else
			-- In reach the line holds, however long (Fitz: "it shouldn't
			-- expire unless I move away from those areas").
			if Own.hereIn(cur, d) then cur.since = now end
			cur.d = d
			local shown = math.floor(d / step + 0.5) * step
			if shown ~= cur.yards then
				cur.yards = shown
				ns.Fire("WHILE_HERE_MOVED", shown, i)
			end
			i = i + 1
		end
	end
	-- Nearest first, stable: a line moves up past the one above it only when
	-- HERE_ORDER yards nearer; the route's next steps' lines (e.near) above
	-- those later in the guide.
	local swapped = false
	for j = 1, Own.hereOnN - 1 do
		local a, b = on[j], on[j + 1]
		if (b.near and not a.near) or (b.near == a.near and b.d + Own.HERE_ORDER < a.d) then
			on[j], on[j + 1], swapped = b, a, true
		end
	end
	if swapped then
		Own.here = on[1]
		ns.Fire("WHILE_HERE_CHANGED")
	end
	-- A muted goal's player has been HERE_DISMISS_AWAY yards from where it
	-- was dismissed (Own.hereMuted).
	local away = Own.HERE_DISMISS_AWAY * Own.HERE_DISMISS_AWAY
	for _, m in pairs(Own.hereMutes) do
		if not m.far and (m.c ~= c or (px - m.x) ^ 2 + (py - m.y) ^ 2 >= away) then m.far = true end
	end
	if Own.hereOnN >= Own.HERE_SHOW or Own.hereAllN == 0 then
		Own.hereVendorTick(c, px, py, timedOnly)
		Own.hereFlyTick(c, px, py, timedOnly)
		Own.hereGatherTick(c, px, py, timedOnly)
		Own.hereTabTick(c, px, py, timedOnly)
		return aimed
	end
	-- More candidates than the poll measures: the nearest, again each
	-- HERE_REPICK yards.
	if Own.hereCut then
		local pc, dx, dy = Own.herePickC, px - (Own.herePickX or 0), py - (Own.herePickY or 0)
		if pc ~= c or dx * dx + dy * dy > Own.HERE_REPICK * Own.HERE_REPICK then Own.herePick(c, px, py) end
	end
	-- The candidates in reach not shown (e.d: their distance, else false);
	-- while a timed quest's clock runs, only its own.
	if not timedOnly then Own.hereTimers = C.QuestTimers and C.QuestTimers(Own.hereTimers) or Own.hereTimers end
	local quiet, list, open = Own.hereQuiet, Own.hereList, 0
	local takes = 0 -- pick-ups shown (at most HERE_TAKES)
	for j = 1, Own.hereOnN do
		if on[j].kind == "take" then takes = takes + 1 end
	end
	for j = 1, Own.hereN do
		local e = list[j]
		if not e.on and not Own.hereGroupOn(e) then
			local d = not quiet[e.goal] and (not timedOnly or Own.hereTimed(e)) and not (e.kind == "take" and takes >= Own.HERE_TAKES)
				and Own.hereDistance(e, c, px, py)
			if d and Own.hereIn(e, d) and Own.hereAgain(e) and not Own.hereMuted(e) and not (e.kind ~= "work" and Own.hereWalkWait(e, c, px, py, d)) then
				e.d, open = d, open + 1
			else
				e.d = false
			end
		end
	end
	while open > 0 and Own.hereOnN < Own.HERE_SHOW do
		local best = nil
		for j = 1, Own.hereN do
			local e = list[j]
			if not e.on and e.d and not (e.kind == "take" and takes >= Own.HERE_TAKES) and not Own.hereGroupOn(e) and Own.hereBefore(e, e.d, best, best and best.d) then best = e end
		end
		if not best then break end
		open = open - 1
		if Own.hereMayShow(best, best.d) then
			-- Nearest first among the lines shown, the route's next steps' first.
			local n, at = Own.hereOnN, Own.hereOnN + 1
			for j = 1, n do
				local o = on[j]
				if (best.near and not o.near) or (best.near == o.near and best.d < o.d) then
					at = j
					break
				end
			end
			for j = n, at, -1 do on[j + 1] = on[j] end
			on[at], Own.hereOnN = best, n + 1
			if best.kind == "take" then takes = takes + 1 end
			Own.hereSerial = (Own.hereSerial or 0) + 1
			best.on, best.since, best.serial, best.view = true, now, Own.hereSerial, false
			best.yards = math.floor(best.d / step + 0.5) * step
			Own.hereGroupSet(best, Own.hereExpiredAt, nil)
			Own.hereGroupSet(best, Own.hereMutes, nil)
			Own.here = on[1]
			ns.Fire("WHILE_HERE_CHANGED")
		elseif best.kind ~= "work" then
			-- Turned away from here (Own.hereWalked): checked again later.
			best.d = false
		else
			Own.hereQuiet[best.goal], Own.herePickC = true, nil
			best.d = false
		end
	end
	-- A sell or repair reminder (Own.hereVendorTick), after the quest lines; then a flight master passed
	-- (Own.hereFlyTick), a gathering spot (Own.hereGatherTick) and the items of other tabs (Own.hereTabTick).
	Own.hereVendorTick(c, px, py, timedOnly)
	Own.hereFlyTick(c, px, py, timedOnly)
	Own.hereGatherTick(c, px, py, timedOnly)
	Own.hereTabTick(c, px, py, timedOnly)
	return aimed
end

-- Line e as a goal view (Engine.GetAlong's) of its later step with: `step`
-- (its step: the copy measured to), `firstStep` (the earliest step holding
-- the same objective, Own.hereGroups: the one the row names), `here` ("work" |
-- "turnin" | "take" | "flight" | "gather" | "sell" | "repair"), `left`, `appeared` (a number new
-- for each line that appears: the minimap's ping), `yards` (to the next
-- HERE_STEP), `hereText` (what to do: "Kill Kobold Vermin, 2 more", "Hand in
-- X to Y"), `hereTitle` (a turn-in's quoted quest name in it: UI.HereText
-- marks it), `later` (firstStep past the route's next AHEAD: "later in this
-- guide"); a flight path line's is Own.hereFlyView's, a gathering spot's Own.hereGatherView's, a sell or repair
-- line's Own.hereVendorView's. Kept on the line until
-- its count changes.
function Own.hereViewOf(e)
	local v = e.view
	if not v and e.kind == "flight" then
		v = Own.hereFlyView(e)
		e.view = v
	elseif not v and (e.kind == "sell" or e.kind == "repair" or e.kind == "rune") then
		v = Own.hereVendorView(e)
		e.view = v
	elseif not v and e.kind == "gather" then
		v = Own.hereGatherView(e)
		e.view = v
	elseif not v and e.kind == "tab" then
		v = Own.hereTabView(e)
		e.view = v
	end
	if not v then
		local goal, left = e.goal, e.left
		v = goalView(e.s, e.g, goal, "current", nil)
		v.step, v.firstStep, v.here, v.left, v.appeared, v.later = e.s, e.first or e.s, e.kind, left, e.serial, not e.near
		-- A stranded hand-in's line and a later guide's pick-up say why
		-- (Own.hereStranded, Own.hereNext), not a step.
		if e.sub then v.hereSub, v.hereTip = e.sub, e.tip or L["Finished, and no step from here on hands it in: handing it in now saves a trip back."] end
		-- A quest in the log kept for a later guide of the route says so
		-- (RoutePlan.KeptFor, #3390): a stranded hand-in's line in place of
		-- its own words, any other line after its step (`keptFor`, UI.HereStep).
		local _, kept
		if goal.quest and ns.RoutePlan then _, kept = ns.RoutePlan.KeptFor(goal.quest) end
		if kept and e.s == Own.STRAND_STEP then
			v.hereSub = L["Kept for %s"]:format(kept)
		elseif kept then
			v.keptFor = kept
		end
		local text
		if e.kind == "turnin" then
			local _, npc = npcOf(goal)
			local raw = questTitle(goal) or titleOfQuest(goal.quest)
			local title = ns.Quoted(raw)
			local visit = e.visit
			-- A quest named after its NPC (a breadcrumb: "Thun'grim Firegaze" to
			-- Thun'grim Firegaze) gets strings of its own that do not repeat it
			-- (Own.namesake).
			local same = npc and Own.namesake(raw, npc)
			if visit and npc then
				-- The whole visit (Own.hereVisit): its accepts by name, and why now.
				local names = {}
				for i, a in ipairs(visit.accepts) do names[i] = ns.Quoted(questTitle(a) or titleOfQuest(a.quest)) end
				if #names > 0 then
					local list = table.concat(names, ", ")
					text = same and L["Hand in %s to them, then take %s: saves a trip back"]:format(title, list)
						or L["Hand in %s to %s, then take %s: saves a trip back"]:format(title, npc, list)
				else
					text = same and L["Hand in %s to them: saves a trip back"]:format(title)
						or L["Hand in %s to %s: saves a trip back"]:format(title, npc)
				end
			elseif same then
				text = L["Hand in %s to them"]:format(title)
			elseif npc and goal.walks then
				-- An NPC who walks about (Lookup.Walk, #3019): the maps circle her walk.
				text = L["Hand in %s to %s, who walks around here: look inside the circle on the map"]:format(title, npc)
			else
				text = npc and L["Hand in %s to %s"]:format(title, npc) or L["Hand in %s"]:format(title)
			end
			v.hereTitle = title
		elseif e.kind == "take" then
			-- Auto-accept off, at the NPC of a quest the route takes in its next
			-- steps (Own.hereFits): take it now. One the route reaches about now
			-- anyway (e.soon) saves no trip back, so the line says only what to
			-- take (#3652: Biting the Hand at Fuzzle's cage, the next step).
			local _, npc = npcOf(goal)
			local raw = questTitle(goal) or titleOfQuest(goal.quest)
			local title = ns.Quoted(raw)
			if e.opened then
				-- Behind the player, opened by a profession learned since (#2749): "“Camping 101: Mining” at Sam Sarsaparilla".
				text = npc and L["%s at %s"]:format(title, npc) or title
			elseif e.soon then
				text = v.text or ""
			else
				text = (not npc or Own.namesake(raw, npc)) and L["Take %s from them: saves a trip back"]:format(title)
					or L["Take %s from %s: saves a trip back"]:format(title, npc)
			end
			v.hereTitle = title
		elseif goal.t == "complete" then
			-- A placed `complete` (#2484): the quest and how it is done there, in
			-- the guide's own note ("/sit by her campfire until you get Boosted Rest").
			text = goal.note and goal.note ~= "" and L["%s: %s"]:format(v.text or "", goal.note) or (v.text or "")
		else
			text = L["%s, %d more"]:format(v.text or "", left)
		end
		v.hereText = text
		e.view = v
	end
	v.yards = e.yards
	return v
end

-- Whether the lines show now: not while held (Own.hereTick: a taxi, an
-- instance...), nor while the window looks at another step than the live one.
function Own.hereVisible()
	return Own.hereOnN > 0 and not Own.hereHeld and guide ~= nil and current ~= nil and current == computed
end

-- The lines shown now, nearest first, as Own.hereViewOf's views ({} without
-- one, or while the window looks at another step than the live one).
function Engine.GetWhileHereList()
	local out = {}
	if not Own.hereVisible() then return out end
	for i = 1, Own.hereOnN do out[i] = Own.hereViewOf(Own.hereOn[i]) end
	return out
end

-- The first line (Engine.GetWhileHereList's first), or nil.
function Engine.GetWhileHere()
	if not Own.hereVisible() then return nil end
	return Own.hereViewOf(Own.hereOn[1])
end

-- Lead the arrow to line i (default 1; it holds while the line shows, and
-- gives the arrow back to the guide when it goes); its time starts again.
-- True if the arrow can lead there.
function Engine.AimWhileHere(i)
	local cur = Own.hereOn[i or 1]
	if not (cur and guide and current) then return false end
	-- The arrow leads to the spot the row measures to, until it is reached.
	if cur.spot and cur.goal.spots then Spots.chosen[cur.goal], Spots.pinned[cur.goal] = cur.spot, cur.spot end
	if not waypointOf(cur.g, cur.goal, nil, cur.s) then return false end
	aim, cur.since = cur.goal, GetTime()
	evaluate()
	return true
end

-- The player's "not now" for line i (default 1): it goes, muted near here
-- (twice: for the zone stay, Own.hereDismiss); the others stay.
function Engine.DismissWhileHere(i)
	if not Own.hereOn[i or 1] then return false end
	if Own.hereRemove(i or 1, true) then evaluate() end
	return true
end

-- The candidates now, in route order, for tests and /polestar debug:
-- { { step, index, kind, left, measured, soon, credit, first }, ... };
-- `measured`: the poll measures it (all of them, or the nearest HERE_MAX); a
-- hand-in's `soon` (Own.hereSoon) and `credit` (its visit's seconds saved, or
-- nil); `first`: the earliest step holding the same objective, for one
-- several steps hold (Own.hereGroups), else nil.
function Engine.GetWhileHereCandidates()
	local out = {}
	local cut, serial = Own.hereCut, Own.herePickSerial
	for i = 1, Own.hereAllN do
		local e = Own.hereAll[i]
		out[i] = { step = e.s, index = e.g, kind = e.kind, left = e.left, measured = not cut or (Own.hereN > 0 and e.pick == serial),
			soon = e.soon, credit = e.visit and e.visit.credit or nil, first = e.first }
	end
	return out
end

-- What the bug report says of the lines (UI/Report.lua): { on, radius,
-- turnins (a hand-in's seconds out of the way, false with hand-ins off),
-- candidates, shown = { { text, quest, step, index, yards }, ... } } with
-- lines, else `nearest` (the nearest candidate: { quest, step, index, yards,
-- seen, detour (a hand-in's seconds out of the way) }, nil without one
-- measurable) and `why` none shows: "off", "another
-- step in view", "no candidates", "no position", Own.hereBlocked's reason,
-- "in combat", "quiet (dismissed, this zone)", "expired (...)", "out of
-- radius", "left to the route (...)", "out of the way (...)", "turned away
-- (...)", or "in reach, next poll".
function Engine.WhileHereState()
	local on = ns.Get("behavior.whileHereTurnins")
	local st = { on = ns.Get("behavior.whileHere") and true or false, candidates = Own.hereAllN,
		radius = Own.hereRadius or tonumber(ns.Get("behavior.whileHereRadius")) or 180,
		turnins = on and (Own.hereSeconds or tonumber(ns.Get("behavior.whileHereTurninSeconds")) or 20) or false }
	local cur = Own.here
	if Own.hereVisible() then
		st.shown = {}
		for i = 1, Own.hereOnN do
			local e = Own.hereOn[i]
			local v = Own.hereViewOf(e)
			st.shown[i] = { text = v.hereText, quest = e.goal.quest, step = e.s, index = e.g, yards = v.yards }
		end
		return st
	end
	local C = Compat()
	local c, px, py = C.GetPlayerWorldPosition()
	local best, bestD
	if c then
		for i = 1, Own.hereAllN do
			local e = Own.hereAll[i]
			local d = Own.hereDistance(e, c, px, py)
			if d and (not bestD or d < bestD) then best, bestD = e, d end
		end
	end
	if best then
		st.nearest = { quest = best.goal.quest, step = best.s, index = best.g, yards = math.floor(bestD + 0.5), seen = best.seen or false,
			detour = best.kind == "turnin" and math.floor(best.detour + 0.5) or nil }
	end
	if not st.on then
		st.why = "off"
	elseif cur then
		st.why = "another step in view"
	elseif Own.hereAllN == 0 then
		st.why = "no candidates"
	elseif not c then
		st.why = "no position"
	else
		local blocked = Own.hereBlocked()
		if blocked then
			st.why = blocked
		elseif UnitAffectingCombat and UnitAffectingCombat("player") then
			st.why = "in combat"
		elseif best and Own.hereQuiet[best.goal] then
			st.why = "quiet (dismissed twice, this zone)"
		elseif best and Own.hereMuted(best) then
			st.why = "muted (dismissed; comes back 2 min on, in reach, once 100 yd from where it was dismissed)"
		elseif best and Own.hereExpiredAt[best.goal] and not Own.hereAgain(best) then
			st.why = "expired (out of reach 3 min; comes again in reach a minute on)"
		elseif best and best.kind ~= "work" and Own.hereWalkWait(best, c, px, py, bestD) then
			local w = Own.hereWalked[best.goal]
			st.why = ("turned away (%s; checked again in %d s or %d yd)"):format(w.why == "floor" and "another floor"
				or w.why == "walk" and "a long way round" or "the walk is too far out of the way", Own.HERE_RECHECK, Own.HERE_REPICK)
		elseif best and best.kind ~= "work" and bestD > Own.HERE_FAR then
			st.why = ("too far for a hand-in or pick-up (over %d yd)"):format(Own.HERE_FAR)
		elseif best and best.kind ~= "work" and best.soon and not Own.hereIn(best, bestD) then
			st.why = ("left to the route (it goes there next; shows within %d yd)"):format(Own.HERE_AT)
		elseif best and not Own.hereIn(best, bestD) then
			st.why = best.kind ~= "work" and ("out of the way (%d s, over %d s%s%s)"):format(math.floor(best.detour + 0.5), math.floor(best.budget + 0.5),
				best.xp and ", doubled for XP" or "", best.visit and (", %d s of it the trip back saved"):format(math.floor(best.visit.credit + 0.5)) or "") or "out of radius"
		elseif best then
			st.why = "in reach, next poll"
		else
			st.why = "none measurable here"
		end
	end
	return st
end

-- One arrival poll's work for the line, from world position c, px, py (tests).
function Engine.WhileHereTick(c, px, py)
	if Own.hereTick(c, px, py) then requestUpdate() end
end

-- What changes the candidates: the quest log, a turn-in (it opens the
-- quests after it: pick-ups), the level, the bags (the item a use or a
-- click needs, or a step fetches for its own later goal: Own.hereCarries,
-- Own.hereAfterOwn; Own.bagsChanged), the player's pins, ticks and skips, a new
-- zone (which also ends the zone stay: dismissed lines may come back), the
-- settings, and a spell or recipe learned (a pick-up's step `when !knows`: a
-- camp item closes its Camping 101, #4613).
function Own.hereChanged() Own.hereDirty = true end
for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED", "PLAYER_LEVEL_UP" }) do
	ns.RegisterEvent(event, Own.hereChanged)
end
-- The bags changed: an evaluation (and the candidates again) only when an
-- item count or worn state something has read reads differently now
-- (Compat.ItemsChanged), or once a guide reads the bags some way those do
-- not cover (Own.upgradeAsked: `when upgrade`). Any other bag change leaves
-- every answer the guide stands on as it was: an item no step asks about,
-- looted, sold or moved, costs no evaluation (at Tailoring and Enchanting's
-- step 28, about 100 ms of the harness's time each).
function Own.bagsChanged()
	if not (Compat().ItemsChanged() or Own.upgradeAsked) then return end
	Own.hereDirty = true
	requestUpdate()
end
ns.RegisterEvent("BAG_UPDATE_DELAYED", Own.bagsChanged)
for _, event in ipairs({ "NEW_RECIPE_LEARNED", "LEARNED_SPELL_IN_SKILL_LINE" }) do
	ns.RegisterEvent(event, function()
		Own.hereDirty = true
		requestUpdate()
	end)
end
-- PLAYER_(UN)SKIPPED_QUEST comes after the skip's evaluation: one more.
for _, msg in ipairs({ "PINS_CHANGED", "PLAYER_SKIPPED_STEP", "PLAYER_SKIPPED_QUEST", "PLAYER_UNSKIPPED_QUEST" }) do
	ns.On(msg, function()
		Own.hereDirty = true
		requestUpdate()
	end)
end
ns.RegisterEvent("PLAYER_LEVEL_UP", function() requestUpdate() end)
for _, event in ipairs({ "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD" }) do
	ns.RegisterEvent(event, function()
		Own.hereDirty = true
		local zone = GetRealZoneText and GetRealZoneText() or nil
		if zone ~= Own.hereZone then
			Own.hereZone = zone
			for goal in pairs(Own.hereQuiet) do Own.hereQuiet[goal] = nil end
			for goal in pairs(Own.hereExpiredAt) do Own.hereExpiredAt[goal] = nil end
			for goal in pairs(Own.hereMutes) do Own.hereMutes[goal] = nil end
			for goal in pairs(Own.hereStrikes) do Own.hereStrikes[goal] = nil end
			for i in pairs(Own.hereGatherBad) do Own.hereGatherBad[i] = nil end
		end
	end)
end
-- A Dynamic Questing setting, or all of them at once (a profile switch,
-- Reset all: SETTING_CHANGED "" or "behavior"): the suggestions are weighed
-- again.
ns.On("SETTING_CHANGED", function(path)
	if type(path) ~= "string" then return end
	local all = path == "" or path == "behavior"
	if all or path == "behavior.groupQuests" or path:sub(1, 18) == "behavior.whileHere" then
		Own.hereDirty = true
		-- A hand-in or a flight master turned away for its detour is weighed again at the new seconds.
		if all or path == "behavior.whileHereTurninSeconds" or path == "behavior.whileHereFlightSeconds" then
			for goal in pairs(Own.hereWalked) do Own.hereWalked[goal] = nil end
		end
		if (all or path == "behavior.whileHere") and not ns.Get("behavior.whileHere") and Own.hereClear(false) then evaluate() end
		requestUpdate()
	end
end)

---------------------------------------------------------------------------
-- Flight paths you pass (Fitz, 2026-11-10; behavior.whileHereFlights): a
-- friendly flight master little out of the way whose flight path
-- the character has not learned (Nav.UnknownTaxiOn: its faction's or
-- neutral, on the player's continent, never a class's own flight such as the
-- Druids' at Nighthaven, #2079; once a flight map has opened there: before
-- that a flight master not known may be one learnt before Polestar ran,
-- #1795) is a line of its own: "Learn the flight
-- path at Thelsamar"; a click leads the arrow to it. One at a time, after
-- the quest lines (it never takes a place they fill), with their rules: not
-- in combat, an instance or on a taxi, nor while a timed quest's clock
-- runs; a dismiss mutes it around here (twice: for the zone). "Little out
-- of the way" is a hand-in's measure with seconds of its own (#4965: a
-- player goes further out of the way for a flight path than for 10 mobs):
-- its detour (Own.hereDetour) at most behavior.whileHereFlightSeconds, or
-- any detour within HERE_TOWN yards while the player rests in a town; never
-- past e.far (HERE_FAR, or further for the seconds' walk there and back);
-- the walk check and its "checked again later" are a hand-in's
-- (Own.hereMayShow). Learning it ends the line (the flight map and
-- "New flight path discovered" mark the node known: a build follows) and
-- ticks any later getfp goal of the loaded guide for that flight master
-- (Own.fpKnown), as an early pick-up does. The candidates are
-- Own.hereFly[1..hereFlyN], built with the others (Own.hereBuild); each node
-- of the travel data keeps its goal and entry (Own.hereFlyOf), so a dismiss
-- or an expiry holds across builds.
---------------------------------------------------------------------------

Own.FLY_STEP = -2 -- a flight path line's step: no guide step has it (Own.alongGoal reads none)
Own.hereFly, Own.hereFlyN, Own.hereFlyNodes = {}, 0, {} -- the candidates; Nav.UnknownTaxiOn's list (reused)
Own.hereFlyEntries = setmetatable({}, { __mode = "k" }) -- travel data node -> its candidate

-- Node's candidate: its getfp goal (the place, the node) and the entry the
-- poll keeps, made once per node.
function Own.hereFlyOf(node)
	local e = Own.hereFlyEntries[node]
	if not e then
		local goal = { t = "getfp", map = node.map, x = node.x, y = node.y, f = node.f, node = node.id, location = node.short or node.name }
		-- Measured at the node's own world point (the travel data's), whatever
		-- map frames are loaded.
		if node.c and node.wx and node.wy then worldOf[goal] = { node.c, node.wx, node.wy } end
		e = { s = Own.FLY_STEP, g = node.id, goal = goal, kind = "flight", left = 0, places = 1, npcs = false, seen = false, spot = false,
			d = false, pick = 0, budget = 0, far = Own.HERE_FAR, xp = false, soon = false, visit = false, detour = 0, town = false, near = false,
			on = false, since = 0, yards = 0, serial = 0, view = false }
		Own.hereFlyEntries[node] = e
	end
	return e
end

-- Own.hereFly for continent c (nil: none, Dynamic Questing off or no guide).
-- A flight master the live step itself sends the player to learn is the
-- route's own goal, no line (#2003: "Learn the flight path at Splintertree
-- Post" under the step "Get the flight path at Splintertree Post").
function Own.hereFlyBuild(c)
	local fly, n, nav = Own.hereFly, 0, ns.Nav
	if c and ns.Get("behavior.whileHereFlights") and nav and nav.UnknownTaxiOn then
		-- The seconds, and how far out they reach: a walk there and back in them.
		local budget = tonumber(ns.Get("behavior.whileHereFlightSeconds")) or 60
		local far = math.max(Own.HERE_FAR, budget * Own.HERE_SPEED / (2 * Own.HERE_WINDING))
		for _, node in ipairs(nav.UnknownTaxiOn(c, Own.hereFlyNodes)) do
			if node.map and node.x and node.y and not Own.hereFlyLive(node) then
				n = n + 1
				local e = Own.hereFlyOf(node)
				e.budget, e.far = budget, far
				fly[n] = e
			end
		end
	end
	for i = n + 1, #fly do fly[i] = nil end
	Own.hereFlyN = n
end

-- Whether the live step has a getfp goal for the character at travel data
-- node `node` (by its taxi node, else by its name, as Own.hereFlyStep).
function Own.hereFlyLive(node)
	local step = guide and computed and guide.steps[computed]
	if not (step and stepApplies(step)) then return false end
	local name = (node.short or node.name or ""):lower()
	for _, goal in ipairs(step.goals) do
		if goal.t == "getfp" and goalApplies(goal)
			and ((goal.node and goal.node == node.id) or (not goal.node and type(goal.location) == "string" and goal.location:lower() == name)) then
			return true
		end
	end
	return false
end

-- Whether flight path line e is still a candidate (Own.hereBuild keeps it).
function Own.hereFlyHolds(e)
	for i = 1, Own.hereFlyN do
		if Own.hereFly[i] == e then return true end
	end
	return false
end

-- The poll's flight path line (Own.hereTick, after the quest lines): while
-- fewer than HERE_SHOW lines show and none is a flight path's, the nearest
-- flight master in reach shows, once the walk there is neither on another
-- floor nor too far out of the way (Own.hereMayShow; else checked again
-- later, as a hand-in is: Own.hereWalkWait). Allocation-free.
function Own.hereFlyTick(c, px, py, timedOnly)
	if Own.hereFlyN == 0 or timedOnly or Own.hereOnN >= Own.HERE_SHOW then return end
	local on = Own.hereOn
	for j = 1, Own.hereOnN do
		if on[j].kind == "flight" then return end
	end
	local quiet, best, bestD = Own.hereQuiet, nil, nil
	for j = 1, Own.hereFlyN do
		local e = Own.hereFly[j]
		local d = not quiet[e.goal] and Own.hereDistance(e, c, px, py)
		if d and (not bestD or d < bestD) and Own.hereIn(e, d) and Own.hereAgain(e) and not Own.hereMuted(e)
			and not Own.hereWalkWait(e, c, px, py, d) then
			best, bestD = e, d
		end
	end
	if not best or not Own.hereMayShow(best, bestD) then return end
	-- Nearest first among the lines shown, after the route's next steps'.
	local n, at = Own.hereOnN, Own.hereOnN + 1
	for j = 1, n do
		local o = on[j]
		if not o.near and bestD < (o.d or math.huge) then
			at = j
			break
		end
	end
	for j = n, at, -1 do on[j + 1] = on[j] end
	on[at], Own.hereOnN = best, n + 1
	Own.hereSerial = (Own.hereSerial or 0) + 1
	best.on, best.since, best.serial, best.view, best.d = true, GetTime(), Own.hereSerial, false, bestD
	best.yards = math.floor(bestD / Own.HERE_STEP + 0.5) * Own.HERE_STEP
	Own.hereExpiredAt[best.goal], Own.hereMutes[best.goal] = nil, nil
	Own.here = on[1]
	ns.Fire("WHILE_HERE_CHANGED")
end

-- The first later step of the loaded guide that learns flight path goal
-- `goal`'s flight master (a getfp of the same node, or of its name), or nil.
function Own.hereFlyStep(goal)
	local name = goal.location and goal.location:lower()
	local steps = guide.steps
	for s = (computed or 1) + 1, #steps do
		if stepApplies(steps[s]) and not isSkipped(s) then
			for _, other in ipairs(steps[s].goals) do
				if other.t == "getfp" and goalApplies(other)
					and ((other.node and other.node == goal.node) or (not other.node and name and type(other.location) == "string" and other.location:lower() == name)) then
					return s
				end
			end
		end
	end
	return nil
end

-- Flight path line e as Own.hereViewOf's view: "Learn the flight path at
-- Thelsamar", the flight master's place (its taxi node's name in the
-- client's language, the part before the comma), and under it the later
-- step that learns it, else "Flight path".
function Own.hereFlyView(e)
	local goal = e.goal
	local N = ns.Names
	local name = (N and N.Taxi(goal.node)) or goal.location or ""
	name = name:match("^([^,]+),") or name:match("^(.-)\239\188\140") or name
	local s = Own.hereFlyStep(goal)
	local v = { t = "getfp", step = e.s, index = e.g, here = "flight", left = 0, appeared = e.serial, later = false, node = goal.node,
		map = goal.map, x = goal.x, y = goal.y, f = goal.f, status = "active" }
	v.hereText = L["Learn the flight path at %s"]:format(name)
	v.text = v.hereText
	if s then
		local n = Engine.StepNumber(s)
		v.hereSub = L["Step %d"]:format(n)
		v.hereTip = L["Step %d learns this flight path later; learned now, that step is done when you get there."]:format(n)
	else
		v.hereSub = L["Flight path"]
		v.hereTip = L["You haven't learned this flight path yet: talk to the flight master to learn it."]
	end
	return v
end

-- A flight path learnt (the flight map, "New flight path discovered"): Nav
-- marks it known in its own handler; the build after ends its line.
ns.RegisterEvent("TAXIMAP_OPENED", function()
	Own.hereDirty = true
	requestUpdate()
end)
ns.RegisterEvent("UI_INFO_MESSAGE", function(_, _, message)
	if message ~= nil and message == ERR_NEWTAXIPATH then
		Own.hereDirty = true
		requestUpdate()
	end
end)

---------------------------------------------------------------------------
-- Gathering spots (behavior.whileHereGather, off by default; Core/Gather.lua): within the radius, a spot where a
-- herb, ore vein or fishing pool the character gathers can spawn is a line after the quest lines and a flight
-- master's, one at a time, with a flight path line's rules (not in combat, an instance or on a taxi, nor while a
-- timed quest's clock runs; a dismiss mutes that kind of node around here, twice: for the zone; it goes past
-- HERE_CLEAR times the radius). The line says the node can spawn there, never that one is up; "up here" only
-- while the Interact Key picks a node of its kind (Gather.UpNow), and a chip when the player's minimap tracks its
-- profession's nodes (Gather.Tracking: the view's `tracking`). One candidate per kind of node on the continent
-- (Own.hereGatherOf), its goal moved to the spot its line shows. A spot the walk check turned away
-- (Own.hereMayShow) stays away for the zone stay (Own.hereGatherBad), the kind's other spots don't.
---------------------------------------------------------------------------

Own.GATHER_STEP = -3 -- a gathering spot line's step: no guide step has it (Own.alongGoal reads none)
Own.hereGather, Own.hereGatherN, Own.hereGatherKinds = {}, 0, {} -- the candidates; Gather.KindsOn's list (reused)
Own.hereGatherEntries = {} -- kind -> its candidate, kept across builds (a dismiss holds)
Own.hereGatherBad = {} -- spot number -> true: the walk there is a long way round, this zone stay

-- Kind k's candidate, made once. Its goal is a `gather`, a verb of its own: no guide step holds it, no goal state
-- ends it (the poll's rules end its line: Own.goalDoneLive reads it as never done) and the arrow says what the line
-- says (its `text`), at the spot the line shows.
function Own.hereGatherOf(k)
	local e = Own.hereGatherEntries[k]
	if not e then
		local goal = { t = "gather", gatherKind = k, text = Own.hereGatherText(k, false) }
		e = { s = Own.GATHER_STEP, g = k, goal = goal, kind = "gather", left = 0, places = 1, npcs = false, seen = false, spot = false,
			d = false, pick = 0, budget = 0, xp = false, soon = false, visit = false, detour = 0, town = false, near = false,
			on = false, since = 0, yards = 0, serial = 0, view = false }
		Own.hereGatherEntries[k] = e
	end
	return e
end

-- What a line of kind k says: "Peacebloom is up here" while one is up (`up`), else "Peacebloom can grow here" (a
-- vein, a pool: "can spawn here").
function Own.hereGatherText(k, up)
	local kind = ns.Gather.Kind(k) or {}
	local name = kind.name or ""
	if up then return L["%s is up here"]:format(name) end
	return (kind.line == 182 and L["%s can grow here"] or L["%s can spawn here"]):format(name)
end

-- Own.hereGather for continent c (nil: none, Dynamic Questing or its gathering spots off, no guide).
function Own.hereGatherBuild(c)
	local list, n, G = Own.hereGather, 0, ns.Gather
	if c and ns.Get("behavior.whileHereGather") and G and G.KindsOn then
		for _, k in ipairs(G.KindsOn(c, Own.hereGatherKinds)) do
			n = n + 1
			list[n] = Own.hereGatherOf(k)
		end
	end
	for i = n + 1, #list do list[i] = nil end
	Own.hereGatherN = n
end

-- Whether gathering spot line e is still a candidate (Own.hereBuild keeps it).
function Own.hereGatherHolds(e)
	for i = 1, Own.hereGatherN do
		if Own.hereGather[i] == e then return true end
	end
	return false
end

-- Gather.Nearest's filter: spot i of kind k may show (its kind not dismissed around here nor expired just now, the
-- spot not turned away). Allocation-free.
function Own.hereGatherOk(k, i)
	local e = Own.hereGatherEntries[k]
	return e ~= nil and not Own.hereGatherBad[i] and not Own.hereQuiet[e.goal] and Own.hereAgain(e) and not Own.hereMuted(e)
end

-- The poll's gathering spot line (Own.hereTick, after the quest lines and a flight master's): while fewer than
-- HERE_SHOW lines show and none is a gathering spot's, the nearest spot in reach of a kind the character gathers
-- shows, once the walk there is no long way round. Allocation-free once the continent's spots are decoded.
function Own.hereGatherTick(c, px, py, timedOnly)
	if Own.hereGatherN == 0 or timedOnly or Own.hereOnN >= Own.HERE_SHOW then return end
	local on = Own.hereOn
	for j = 1, Own.hereOnN do
		if on[j].kind == "gather" then return end
	end
	local k, d, map, x, y, f, sx, sy, i = ns.Gather.Nearest(c, px, py, Own.hereRadius or 180, Own.hereGatherOk)
	if not k then return end
	local best = Own.hereGatherOf(k)
	local goal = best.goal
	goal.map, goal.x, goal.y, goal.f = map, x, y, f
	local w = worldOf[goal]
	if not w then
		w = {}
		worldOf[goal] = w
	end
	w[1], w[2], w[3] = c, sx, sy
	if not Own.hereMayShow(best, d) then
		Own.hereGatherBad[i] = true
		return
	end
	-- Nearest first among the lines shown, after the route's next steps'.
	local n, at = Own.hereOnN, Own.hereOnN + 1
	for j = 1, n do
		local o = on[j]
		if not o.near and d < (o.d or math.huge) then
			at = j
			break
		end
	end
	for j = n, at, -1 do on[j + 1] = on[j] end
	on[at], Own.hereOnN = best, n + 1
	Own.hereSerial = (Own.hereSerial or 0) + 1
	best.on, best.since, best.serial, best.view, best.d = true, GetTime(), Own.hereSerial, false, d
	best.yards = math.floor(d / Own.HERE_STEP + 0.5) * Own.HERE_STEP
	Own.hereExpiredAt[goal], Own.hereMutes[goal] = nil, nil
	Own.here = on[1]
	ns.Fire("WHILE_HERE_CHANGED")
end

-- Gathering spot line e as Own.hereViewOf's view: its text (Own.hereGatherText: "is up here" while the Interact Key
-- picks one of its kind); under it the profession and the skill it asks, and `tracking` while the minimap tracks
-- that profession's nodes.
function Own.hereGatherView(e)
	local goal, G = e.goal, ns.Gather
	local kind = G.Kind(goal.gatherKind) or {}
	local _, upKind = G.UpNow()
	local up = upKind == goal.gatherKind
	local v = { t = "gather", step = e.s, index = e.g, here = "gather", left = 0, appeared = e.serial, later = false, gatherKind = goal.gatherKind,
		map = goal.map, x = goal.x, y = goal.y, f = goal.f, status = "active", up = up, tracking = G.Tracking(kind.line) }
	v.hereText = Own.hereGatherText(goal.gatherKind, up)
	v.text = v.hereText
	local profession = kind.line and Compat().GetSkillLineName(kind.line) or nil
	v.hereSub = profession and L["%s %d"]:format(profession, kind.skill or 1) or nil
	v.hereTip = up and L["The Interact Key has one in reach."] or L["A place where it can spawn: it may be up, or gathered already."]
	return v
end

-- The Interact Key picked another object, or the minimap tracks other nodes: a gathering spot line says again
-- whether its kind is up and whether its profession's nodes are tracked.
ns.On("GATHER_UP_CHANGED", function()
	for j = 1, Own.hereOnN do
		local e = Own.hereOn[j]
		if e.kind == "gather" then
			e.view = false
			ns.Fire("WHILE_HERE_CHANGED")
			return
		end
	end
end)

-- A skill opened or closed a kind of node: the candidates again, the spots turned away forgotten (their numbers
-- change).
ns.On("GATHER_CHANGED", function()
	Own.hereGatherBad = {}
	Own.hereDirty = true
	requestUpdate()
end)

---------------------------------------------------------------------------
-- Items for your other guides (behavior.whileHereOtherTabs, on by default; #4942: the meat a Cooking guide's meat
-- way asks for, from the beasts the leveling route kills anyway). While the player follows one tab, an open `collect`
-- of another open tab's live step whose item drops from creatures in reach is a line: "Cooking: Chunk of Boar Meat
-- 12/55", under it the creature that drops it. Its places are the goal's `candidates` (a crafting guide's material:
-- the creatures that drop it, each with its place and level), else the goal's own place (a quest's item); in reach:
-- within the radius of one of them, or one of its creatures seen around the player (a nameplate, the target), never
-- creatures more than HERE_MOBS_ABOVE levels above the player. One candidate per tab and item, built with the others
-- (Own.hereBuild: a step, a bag or a zone change, a setting, another tab's step moving on, a tab opened or closed:
-- never per frame); the poll measures their places after the quest lines and allocates nothing. The line's count
-- moves with the bags (BAG_UPDATE_DELAYED builds again); it goes once the other tab's step has the item (the goal is
-- no longer open) or the player is past HERE_CLEAR times the radius. A click leads the arrow to the place it measured
-- to; a dismiss mutes it as any line's does.
---------------------------------------------------------------------------

Own.TAB_STEP = -5 -- an other tab's item line's step: no guide step has it (Own.alongGoal reads none)
Own.hereTab, Own.hereTabN = {}, 0 -- the candidates
Own.hereTabEntries = {} -- "guideId:item" -> its candidate, kept across builds (a dismiss holds)
Own.hereTabBuilt = 0 -- the number of the last build (a tab's two goals of one item make one candidate)
Own.hereTabsAt = 0 -- open tabs at the last build: one opened or closed builds again (evaluate)

-- A tab's name in a line: its guide's title without its level range ("Cooking" of "Cooking 1-300").
function Own.hereTabName(title)
	title = type(title) == "string" and title or ""
	local short = title:gsub("%s+%d+%-%d+$", "")
	return short ~= "" and short or title
end

-- Item `item` of tab guide `id`'s candidate, made once. Its goal is a verb of its own (`tabitem`: no guide step of the
-- loaded guide holds it, no goal state ends it) placed where its line measures to (Own.hereTabTick).
function Own.hereTabOf(id, item)
	local key = id .. ":" .. item
	local e = Own.hereTabEntries[key]
	if not e then
		local goal = { t = "tabitem", item = item, text = "" }
		e = { s = Own.TAB_STEP, g = item, goal = goal, kind = "tab", left = 0, places = 1, npcs = false, seen = false, spot = false,
			d = false, pick = 0, budget = 0, xp = false, soon = false, visit = false, detour = 0, town = false, near = false,
			on = false, since = 0, yards = 0, serial = 0, view = false, built = 0, where = NONE, have = 0, need = 0, name = "", itemName = "", npc = false }
		Own.hereTabEntries[key] = e
	end
	return e
end

-- The places of goal's item at most `top` levels up, as a list (the goal's candidates, else the goal), and the
-- creatures that drop it there (Own.hereNpcsOf's with the candidates'), or nil.
function Own.hereTabWhere(goal, top)
	local where, npcs = {}, {}
	local function level(p)
		local l = p.lvl
		if type(l) == "table" then l = l.max or l.min end
		return not (tonumber(l) and tonumber(l) > top)
	end
	if type(goal.candidates) == "table" then
		for _, p in ipairs(goal.candidates) do
			if p.map and p.x and p.y and level(p) then
				where[#where + 1] = p
				if type(p.npc) == "number" then npcs[#npcs + 1] = p.npc end
			end
		end
	elseif goal.map and goal.x and goal.y and level(goal) then
		where[1] = goal
		for _, id in ipairs(Own.hereNpcsOf(goal) or NONE) do npcs[#npcs + 1] = id end
	end
	if not where[1] then return nil end
	return where, npcs[1] and npcs or false
end

-- Own.hereTab for continent c (nil: none, the setting off, one tab): every other open tab's live step's open
-- `collect` goals with a place. True when a shown line's count changed.
function Own.hereTabBuild(c)
	local list, n, changed = Own.hereTab, 0, false
	Own.hereTabsAt = #tabs
	if c and #tabs > 1 and ns.Get("behavior.whileHereOtherTabs") ~= false then
		if not player then refreshPlayer() end
		local top = (player.level or 1) + Own.HERE_MOBS_ABOVE
		Own.hereTabBuilt = Own.hereTabBuilt + 1
		local built, was, N = Own.hereTabBuilt, loaded, ns.Names
		for i = 1, #tabs do
			local t = tabs[i]
			if i ~= activeIndex and t.computed then
				use(t)
				local s = computed
				local step = guide.steps[s]
				for g, goal in ipairs(step and step.goals or NONE) do
					if goal.t == "collect" and goal.item then
						local status, have, need = goalStatus(s, g, goal, true)
						local e = status == "active" and Own.hereTabOf(guide.id, goal.item)
						local where, npcs
						if e and e.built ~= built then where, npcs = Own.hereTabWhere(goal, top) end
						if where then
							have, need = tonumber(have) or 0, tonumber(need) or tonumber(goal.count) or 0
							if e.on and (e.have ~= have or e.need ~= need) then e.view, changed = false, true end
							e.built, e.where, e.npcs, e.have, e.need, e.left = built, where, npcs, have, need, math.max(0, need - have)
							e.name, e.itemName = Own.hereTabName(guide.title), (N and N.Item and N.Item(goal.item)) or goal.itemName or ""
							n = n + 1
							list[n] = e
						end
					end
				end
			end
		end
		use(was or tabs[activeIndex])
	end
	for i = n + 1, #list do list[i] = nil end
	Own.hereTabN = n
	return changed
end

-- Whether other tab item line e is still a candidate (Own.hereBuild keeps it).
function Own.hereTabHolds(e)
	for i = 1, Own.hereTabN do
		if Own.hereTab[i] == e then return true end
	end
	return false
end

-- The poll's other tab item lines (Own.hereTick, after the quest lines): while fewer than HERE_SHOW lines show, each
-- candidate whose nearest place is within the radius, or one of whose creatures is seen around the player, shows,
-- once the walk there is no long way round. Allocation-free.
function Own.hereTabTick(c, px, py, timedOnly)
	if Own.hereTabN == 0 or timedOnly then return end
	local on, radius, N = Own.hereOn, Own.hereRadius or 180, ns.Names
	for k = 1, Own.hereTabN do
		if Own.hereOnN >= Own.HERE_SHOW then return end
		local e = Own.hereTab[k]
		local goal = e.goal
		if not e.on and not Own.hereQuiet[goal] and Own.hereAgain(e) and not Own.hereMuted(e) then
			local best, at, wx, wy = nil, nil, 0, 0
			local where = e.where
			for i = 1, #where do
				local gc, gx, gy = goalWorld(where[i])
				if gc == c then
					local d = ((gx - px) ^ 2 + (gy - py) ^ 2) ^ 0.5
					if not best or d < best then best, at, wx, wy = d, where[i], gx, gy end
				end
			end
			local seen, npcs = false, e.npcs
			if npcs and at then
				for i = 1, #npcs do
					if Own.hereSaw(npcs[i]) then
						seen = true
						break
					end
				end
			end
			e.seen = seen
			local d = best and (seen and math.min(best, Own.HERE_SEEN) or best)
			if d and d <= radius then
				goal.map, goal.x, goal.y, goal.f = at.map, at.x, at.y, at.f
				local w = worldOf[goal]
				if not w then
					w = {}
					worldOf[goal] = w
				end
				w[1], w[2], w[3] = c, wx, wy
				if Own.hereMayShow(e, d) then
					e.npc = (N and N.Npc and N.Npc(at.npc)) or at.npcName or false
					local n, pos = Own.hereOnN, Own.hereOnN + 1
					for j = 1, n do
						local o = on[j]
						if not o.near and d < (o.d or math.huge) then
							pos = j
							break
						end
					end
					for j = n, pos, -1 do on[j + 1] = on[j] end
					on[pos], Own.hereOnN = e, n + 1
					Own.hereSerial = (Own.hereSerial or 0) + 1
					e.on, e.since, e.serial, e.view, e.d = true, GetTime(), Own.hereSerial, false, d
					e.yards = math.floor(d / Own.HERE_STEP + 0.5) * Own.HERE_STEP
					Own.hereExpiredAt[goal], Own.hereMutes[goal] = nil, nil
					Own.here = on[1]
					ns.Fire("WHILE_HERE_CHANGED")
				end
			end
		end
	end
end

-- Other tab item line e as Own.hereViewOf's view: "Cooking: Chunk of Boar Meat 12/55", under it the creature that
-- drops it.
function Own.hereTabView(e)
	local goal = e.goal
	local v = { t = "collect", item = goal.item, step = e.s, index = e.g, here = "tab", left = e.left, appeared = e.serial, later = false,
		map = goal.map, x = goal.x, y = goal.y, f = goal.f, status = "active" }
	v.hereText = L["%s: %s %d/%d"]:format(e.name, e.itemName, e.have, e.need)
	v.text = v.hereText
	v.hereSub = e.npc and L["%s drops it"]:format(e.npc) or nil
	v.hereTip = L["Your %s guide asks for it: what you loot counts there."]:format(e.name)
	return v
end

---------------------------------------------------------------------------
-- Sell and repair before heading out (#2344, Caliber's idea; behavior.whileHereVendors, on by default). When the
-- route heads out (a live step that flies or hearths; else the waypoint VENDOR_OUT yards past the merchant or on
-- another continent) and the bags are nearly full (fewer free slots than
-- behavior.whileHereSellSlots or than the next steps' loot) or the gear is worn (an equipped piece under
-- behavior.whileHereRepairPercent of its durability), the nearest friendly merchant or repairer on the way is a
-- line of its own: "Sell before heading out: 3 free slots", "Repair before heading out: gear at 22%"; both needed,
-- the repairer's line says both ("Repair and sell...") and no sell line comes beside it. Weighed as a hand-in is
-- (Own.hereIn: the seconds out of the way of behavior.whileHereTurninSeconds, any detour in the town the player
-- rests in, never past HERE_FAR; the walk check), after the quest lines, with the lines' blocks (combat, an
-- instance, a taxi, a timed quest's clock), dismiss and expiry. Once per visit and kind: once it shows, or the
-- player opens a merchant's window (the repair kind: one who repairs), that kind waits until the player has been
-- VENDOR_AWAY yards from there (Own.hereVendorSpent), so a dismiss is for the visit; none while a merchant's
-- window is open, nor when the route's own next steps sell (a `vendor` goal). A click leads the arrow to the NPC.
-- The places are Nav/Nearby.lua's (the Codex's friendly vendors and repairers outside instances, the Codex loaded
-- only once a reminder is needed, never in combat). The needs are read with each build (the bags: its
-- BAG_UPDATE_DELAYED) and on UPDATE_INVENTORY_DURABILITY; the poll picks the nearest place only every
-- HERE_REPICK yards moved and allocates nothing.
---------------------------------------------------------------------------

Own.VENDOR_STEP = -4 -- a sell or repair line's step: no guide step has it (Own.alongGoal reads none)
Own.VENDOR_OUT = 250 -- yards between the merchant and the waypoint that make the route head out
Own.VENDOR_AWAY = 400 -- yards from where a kind's reminder was spent before it may come again (the next town)
Own.VENDOR_KINDS = { "repair", "sell" } -- the repairer's line first: it sells too
Own.VENDOR_WORN = { 1, 3, 5, 6, 7, 8, 9, 10, 16, 17, 18 } -- equipment slots that wear: head to ranged
Own.hereVendor, Own.hereVendorN = {}, 0 -- the candidates
Own.hereVendorEntries = {} -- kind -> its candidate, kept across builds (a dismiss holds)
Own.hereVendorSpent = {} -- kind -> { on, c, x, y }: shown or served this visit, and where the player stood
Own.hereVendorItems = {} -- the loot count's items (reused)
Own.hereVendorAt = false -- a merchant's window is open
Own.hereVendorRetry = false -- the places were asked for in combat: again once it ends
Own.hereVendorAway = false -- the live step flies or hearths: heading out with no waypoint too
Own.hereVendorRepair = false -- the repair need at the last build (UPDATE_INVENTORY_DURABILITY builds again when it flips)
Own.hereVendorFree, Own.hereVendorWant = nil, 0 -- the free bag slots and those wanted at the last build; nil: reminders off
Own.hereRuneOffer = false -- Nav/RuneStop.lua's offer: a Rune of Teleportation from a vendor nearby (#3547)

-- Kind's candidate, made once. Its goal is a verb of its own ("sell", "repair": no guide step holds it, no goal
-- state ends it) placed at the NPC the line shows (Own.hereVendorPlace); `list`: the continent's places
-- (Nearby.PlacesOn), `p` the one picked from pc, px, py; `free`, `want`, `worn`, `both`: the needs it says.
function Own.hereVendorOf(kind)
	local e = Own.hereVendorEntries[kind]
	if not e then
		local goal = { t = kind == "rune" and "sell" or kind, text = "" } -- (a rune stop has the merchant's icon)
		-- g: the kind's place in VENDOR_KINDS (a goal index is a number wherever a waypoint goes, Nav/Walk.lua's too).
		e = { s = Own.VENDOR_STEP, g = kind == "repair" and 1 or kind == "sell" and 2 or 3, goal = goal, kind = kind, left = 0, places = 1, npcs = false, seen = false, spot = false,
			d = false, pick = 0, budget = 0, xp = false, soon = false, visit = false, detour = 0, town = false, near = false,
			on = false, since = 0, yards = 0, serial = 0, view = false,
			list = false, p = false, pc = false, px = 0, py = 0, free = 0, want = 0, worn = 100, both = false }
		Own.hereVendorEntries[kind] = e
	end
	return e
end

-- The most worn equipped piece's share of its durability (0-100), or nil (nothing that wears).
function Own.hereVendorWorn()
	if not GetInventoryItemDurability then return nil end
	local C, worn = Compat(), nil
	for _, slot in ipairs(Own.VENDOR_WORN) do
		local cur, max = GetInventoryItemDurability(slot)
		cur, max = C.Readable(cur), C.Readable(max)
		if type(cur) == "number" and type(max) == "number" and max > 0 then
			local pct = cur / max * 100
			if not worn or pct < worn then worn = pct end
		end
	end
	return worn
end

-- What the bags and the gear need, from live step `live`: sell, repair, free slots, wanted, worn (Own.hereVendorWorn).
-- Free slots: QoL's count (the bags that take any item); no bags read, no selling. Wanted: the setting, or the
-- distinct items the open collect goals of the live step and the route's next AHEAD steps want that the bags hold
-- none of (each takes a slot), whichever is more. Neither when those steps sell themselves (an open `vendor` goal).
function Own.hereVendorNeeds(live)
	local S = ns.QoL and ns.QoL.Space
	local free, total = 0, 0
	if S and S.Count then free, total = S.Count() end
	local seen, C, loot = Own.hereVendorItems, Compat(), 0
	for item in pairs(seen) do seen[item] = nil end
	local steps, k = guide.steps, 0
	for s = live, #steps do
		if stepApplies(steps[s]) and not isSkipped(s) then
			for g, goal in ipairs(steps[s].goals) do
				local t = goal.t
				if (t == "collect" or t == "vendor") and goalApplies(goal) and not Own.goalSkipped(s, g) and not goalDone(s, g, goal) then
					if t == "vendor" then return false, false, free, 0, nil end
					local item = goal.item
					if item and not seen[item] and (C.GetItemCount(item) or 0) == 0 then seen[item], loot = true, loot + 1 end
				end
			end
			k = k + 1
			if k > Own.AHEAD then break end
		end
	end
	local want = math.max(tonumber(ns.Get("behavior.whileHereSellSlots")) or 4, loot)
	local worn = Own.hereVendorWorn()
	local repair = worn ~= nil and worn < (tonumber(ns.Get("behavior.whileHereRepairPercent")) or 30)
	return total > 0 and free < want, repair, free, want, worn
end

-- Own.hereVendor for continent c from live step `live` (c nil: none, Dynamic Questing off or no guide).
function Own.hereVendorBuild(c, live)
	local list, n = Own.hereVendor, 0
	local near = c and ns.Get("behavior.whileHereVendors") and ns.Nav and ns.Nav.nearby
	local sell, repair, free, want, worn = false, false, 0, 0, nil
	if near then sell, repair, free, want, worn = Own.hereVendorNeeds(live) end
	Own.hereVendorRetry, Own.hereVendorRepair, Own.hereVendorAway = false, repair, false
	Own.hereVendorFree, Own.hereVendorWant = near and free or nil, want
	if near and (sell or repair) then
		for g, goal in ipairs(guide.steps[live].goals) do
			if (goal.t == "fly" or goal.t == "hearth") and goalApplies(goal) and not goalDone(live, g, goal) then Own.hereVendorAway = true end
		end
	end
	for _, kind in ipairs(Own.VENDOR_KINDS) do
		if (kind == "repair" and repair) or (kind == "sell" and sell) then
			local places, why = near.PlacesOn(kind == "repair" and "repair" or "vendor", c)
			if places and #places > 0 then
				local e = Own.hereVendorOf(kind)
				if e.list ~= places then e.list, e.p, e.pc = places, false, false end
				local both = kind == "repair" and sell
				local pct = worn or 100
				if e.on and (e.free ~= free or math.floor(e.worn) ~= math.floor(pct) or e.both ~= both) then
					e.view = false
					ns.Fire("WHILE_HERE_CHANGED")
				end
				e.free, e.want, e.worn, e.both = free, want, pct, both
				e.budget = tonumber(ns.Get("behavior.whileHereTurninSeconds")) or 20
				n = n + 1
				list[n] = e
			elseif why == "combat" then
				Own.hereVendorRetry = true
			end
		end
	end
	local rune = near and Own.hereRuneOffer
	if rune then
		local e = Own.hereVendorOf("rune")
		if e.list ~= rune.places then e.list, e.p, e.pc = rune.places, false, false end
		-- Its saving is already measured against the whole route: that is the detour it may take.
		e.offer, e.budget = rune, rune.saves
		n = n + 1
		list[n] = e
	end
	for i = n + 1, #list do list[i] = nil end
	Own.hereVendorN = n
end

-- Whether sell or repair line e is still a candidate (Own.hereBuild keeps it).
function Own.hereVendorHolds(e)
	for i = 1, Own.hereVendorN do
		if Own.hereVendor[i] == e then return true end
	end
	return false
end

-- Kind's reminder spent for this visit, where the player stands.
function Own.hereVendorSpend(kind)
	local s = Own.hereVendorSpent[kind]
	if not s then
		s = {}
		Own.hereVendorSpent[kind] = s
	end
	local c, x, y = Compat().GetPlayerWorldPosition()
	s.on, s.c, s.x, s.y = true, c, x or 0, y or 0
end

-- Whether kind's reminder is spent for this visit: until the player is VENDOR_AWAY yards from where it was, or on
-- another continent. Allocation-free.
function Own.hereVendorSpentNow(kind, c, px, py)
	local s = Own.hereVendorSpent[kind]
	if not (s and s.on) then return false end
	local away = Own.VENDOR_AWAY
	if s.c ~= c or (px - s.x) ^ 2 + (py - s.y) ^ 2 >= away * away then s.on = false end
	return s.on
end

-- Candidate e's nearest place within HERE_FAR yards in a straight line, picked again only once the player has
-- moved HERE_REPICK yards (or changed continent), else false. Allocation-free.
function Own.hereVendorPick(e, c, px, py)
	local repick = Own.HERE_REPICK
	if e.pc == c and (px - e.px) ^ 2 + (py - e.py) ^ 2 <= repick * repick then return e.p end
	local list, far = e.list, Own.HERE_FAR * Own.HERE_FAR
	local best, bestD = false, nil
	for i = 1, #list do
		local p = list[i]
		local d = (p.wx - px) ^ 2 + (p.wy - py) ^ 2
		if d <= far and (not bestD or d < bestD) then best, bestD = p, d end
	end
	e.p, e.pc, e.px, e.py = best, c, px, py
	return best
end

-- Whether the route heads out from place p: a live step that flies or hearths (Own.hereVendorAway: its arrow may
-- lead to the flight master in town), else the waypoint VENDOR_OUT yards past p or on another continent.
function Own.hereVendorLeaving(p)
	if Own.hereVendorAway then return true end
	local tc, tx, ty = Own.hereHeading()
	if not tc then return false end
	local out = Own.VENDOR_OUT
	return tc ~= p.c or (tx - p.wx) ^ 2 + (ty - p.wy) ^ 2 > out * out
end

-- Candidate e's goal at place p (its NPC, its point and its world point for the measures).
function Own.hereVendorPlace(e, p)
	local goal = e.goal
	if goal.place == p then return end
	goal.place, goal.map, goal.x, goal.y, goal.f, goal.z, goal.npc, goal.npcName = p, p.map, p.x, p.y, p.f, p.z, p.id, p.name
	local w = worldOf[goal]
	if not w then
		w = {}
		worldOf[goal] = w
	end
	w[1], w[2], w[3] = p.c, p.wx, p.wy
end

-- The poll's sell or repair line (Own.hereTick, after the quest lines): while fewer than HERE_SHOW lines show and
-- no merchant's window is open, a kind not spent this visit (the sell kind not while a repairer's line that sells
-- too shows) whose nearest place is in reach as a hand-in is, with the route heading out from there, shows once
-- the walk there is no long way round (Own.hereMayShow; else checked again later, as a hand-in is). One at a time.
-- Allocation-free.
function Own.hereVendorTick(c, px, py, timedOnly)
	if Own.hereVendorN == 0 or timedOnly or Own.hereVendorAt or Own.hereOnN >= Own.HERE_SHOW then return end
	local on, covered = Own.hereOn, false
	for j = 1, Own.hereOnN do
		if on[j].kind == "repair" and on[j].both then covered = true end
	end
	for k = 1, Own.hereVendorN do
		local e = Own.hereVendor[k]
		if not e.on and not (covered and e.kind == "sell") and not Own.hereVendorSpentNow(e.kind, c, px, py)
			and not Own.hereQuiet[e.goal] and Own.hereAgain(e) and not Own.hereMuted(e) then
			local p = Own.hereVendorPick(e, c, px, py)
			if p and (e.kind == "rune" or Own.hereVendorLeaving(p)) then
				Own.hereVendorPlace(e, p)
				local d = Own.hereDistance(e, c, px, py)
				if d and Own.hereIn(e, d) and not Own.hereWalkWait(e, c, px, py, d) and Own.hereMayShow(e, d) then
					Own.hereVendorShow(e, d)
					return
				end
			end
		end
	end
end

-- Candidate e, d yards off, becomes a line: nearest first among those shown, after the route's next steps'; its
-- kind spent for this visit.
function Own.hereVendorShow(e, d)
	local on, n = Own.hereOn, Own.hereOnN
	local at = n + 1
	for j = 1, n do
		local o = on[j]
		if not o.near and d < (o.d or math.huge) then
			at = j
			break
		end
	end
	for j = n, at, -1 do on[j + 1] = on[j] end
	on[at], Own.hereOnN = e, n + 1
	Own.hereSerial = (Own.hereSerial or 0) + 1
	e.on, e.since, e.serial, e.view, e.d = true, GetTime(), Own.hereSerial, false, d
	e.yards = math.floor(d / Own.HERE_STEP + 0.5) * Own.HERE_STEP
	-- What the arrow says, led there.
	local goal = e.goal
	goal.text = (e.kind == "rune" and L["Buy a rune at %s"] or e.kind == "repair" and L["Repair at %s"] or L["Sell at %s"]):format(goal.npcName or "")
	Own.hereExpiredAt[goal], Own.hereMutes[goal] = nil, nil
	-- (A rune stop is not once per visit: it is for this trip, and goes and comes with Nav/RuneStop.lua's offer. Its
	-- dismiss still holds, as any line's does.)
	if e.kind ~= "rune" then Own.hereVendorSpend(e.kind) end
	Own.here = on[1]
	ns.Fire("WHILE_HERE_CHANGED")
end

-- "3 free slots", "1 free slot", "bags full".
function Own.hereVendorSlots(free)
	if free <= 0 then return L["bags full"] end
	if free == 1 then return L["1 free slot"] end
	return L["%d free slots"]:format(free)
end

-- Sell or repair line e as Own.hereViewOf's view: what to do and why ("Sell before heading out: 3 free slots",
-- "Repair before heading out: gear at 22%", "Repair and sell before heading out: gear at 22%, 3 free slots"), under
-- it the NPC and their title.
function Own.hereVendorView(e)
	local goal, p = e.goal, e.goal.place
	local v = { t = goal.t, step = e.s, index = e.g, here = e.kind, left = 0, appeared = e.serial, later = false, npc = goal.npc,
		map = goal.map, x = goal.x, y = goal.y, f = goal.f, status = "active" }
	local worn = math.floor(e.worn)
	if e.kind == "rune" then
		local Q = ns.QoL
		local saves = Q and Q.Duration and Q.Duration(e.offer.saves) or ("%ds"):format(e.offer.saves)
		v.hereText = L["Buy a rune and cast %s to save about %s"]:format(e.offer.teleport.name, saves)
		v.hereTip = L["You are out of Runes of Teleportation and this vendor sells them: buying one and teleporting beats the flight on your route."]
	elseif e.kind == "repair" then
		v.hereText = e.both and L["Repair and sell before heading out: gear at %d%%, %s"]:format(worn, Own.hereVendorSlots(e.free))
			or L["Repair before heading out: gear at %d%%"]:format(worn)
		v.hereTip = L["The guide heads out of town next and your gear is worn: repair it here before it breaks."]
	else
		v.hereText = L["Sell before heading out: %s"]:format(Own.hereVendorSlots(e.free))
		v.hereTip = L["The guide heads out of town next and your bags are nearly full: sell what you don't need here."]
	end
	local name = goal.npcName or ""
	v.hereSub = (p and p.sub and p.sub ~= "") and ("%s (%s)"):format(name, p.sub) or name
	v.text = v.hereText
	return v
end

-- Nav/RuneStop.lua's offer (nil: none now). The same stop only takes the new saving; another one, or none, is a new
-- build, which makes or ends the line.
function Engine.SetRuneStop(offer)
	local was = Own.hereRuneOffer
	Own.hereRuneOffer = offer or false
	local e = Own.hereVendorEntries.rune
	if offer and was and was.seller == offer.seller and was.teleport.spell == offer.teleport.spell then
		offer.places = was.places
		if e then
			local moved = math.floor(was.saves / 60) ~= math.floor(offer.saves / 60)
			e.offer, e.budget = offer, offer.saves
			if moved and e.on then
				e.view = false
				ns.Fire("WHILE_HERE_CHANGED")
			end
		end
		return
	end
	Own.hereDirty = true
	requestUpdate()
end

-- Whether the player's click on the rune line leads the arrow to the vendor.
function Engine.RuneStopAimed()
	local e = Own.hereVendorEntries.rune
	return e ~= nil and aim == e.goal
end

-- A merchant's window: the sell reminder is spent for this visit, the repair one too at a merchant who repairs;
-- their lines go, and none comes while the window is open.
ns.RegisterEvent("MERCHANT_SHOW", function()
	Own.hereVendorAt = true
	Own.hereVendorSpend("sell")
	if CanMerchantRepair and Compat().Readable(CanMerchantRepair()) then Own.hereVendorSpend("repair") end
	local aimed, i = false, 1
	while i <= Own.hereOnN do
		local e = Own.hereOn[i]
		local s = (e.kind == "sell" or e.kind == "repair") and Own.hereVendorSpent[e.kind]
		if s and s.on then
			if Own.hereRemove(i, false) then aimed = true end
		else
			i = i + 1
		end
	end
	if aimed then requestUpdate() end
end)
ns.RegisterEvent("MERCHANT_CLOSED", function() Own.hereVendorAt = false end)

-- The gear's durability changed: a build when the repair need flips; a shown repair line says the new share.
ns.RegisterEvent("UPDATE_INVENTORY_DURABILITY", function()
	if not ns.Get("behavior.whileHereVendors") then return end
	local worn = Own.hereVendorWorn()
	local repair = worn ~= nil and worn < (tonumber(ns.Get("behavior.whileHereRepairPercent")) or 30)
	if repair ~= Own.hereVendorRepair then
		Own.hereDirty = true
		requestUpdate()
		return
	end
	local e = Own.hereVendorEntries.repair
	if e and e.on and worn and math.floor(worn) ~= math.floor(e.worn) then
		e.worn, e.view = worn, false
		ns.Fire("WHILE_HERE_CHANGED")
	end
end)

-- The bags changed (looted, sold): a build when the selling need flips, or a line that says the free slots shows.
ns.RegisterEvent("BAG_UPDATE_DELAYED", function()
	local was, want = Own.hereVendorFree, Own.hereVendorWant
	if was == nil then return end
	local S = ns.QoL and ns.QoL.Space
	local free = S and S.Count and S.Count() or 0
	if free == was then return end
	local sell, repair = Own.hereVendorEntries.sell, Own.hereVendorEntries.repair
	if (free < want) ~= (was < want) or (sell and sell.on) or (repair and repair.on and repair.both) then
		Own.hereDirty = true
		requestUpdate()
	end
end)

-- The places were asked for in a fight (the Codex loads only out of it),
-- or background tabs waited: again now. A build a fight held back
-- (Own.hereLater) runs a moment after it, apart from the fight's end's own
-- frame.
Own.HERE_AFTER_FIGHT = 0.2
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	if Own.backgroundTabsDirty or Own.hereVendorRetry then
		Own.backgroundTabsDirty = false
		if Own.hereVendorRetry then Own.hereDirty = true end
		requestUpdate()
	end
	if Own.hereOwed and not Own.hereQueued then
		Own.hereQueued = true
		ns.After(Own.HERE_AFTER_FIGHT, Own.hereLater)
	end
end)

---------------------------------------------------------------------------
-- Pinned quests (#644): the player pins a quest of the log as along the way
-- (the step menu, the quest log's menu). Its open objectives join the Along
-- the way list under whatever step is current (Engine.GetAlong), with their
-- map marks, the target button and the arrow (Engine.AimAlong), until they
-- are done or the player unpins it; a step ahead that turns it in while
-- they are open says so (goal view `pinOpen`). Each objective is the
-- guide's own goal for its quest-log line when the guide has one (the first
-- open one: located, with its spawn areas), else one built from the quest
-- database (Own.pinBuild). Pins are per character (CharState().pinnedQuests, quest
-- id -> true); a quest turned in drops its pin. (On Own: the main chunk is
-- at 200 locals.)
---------------------------------------------------------------------------

Own.PIN_STEP = 0 -- the step of a built pin goal: no guide step has index 0
Own.PIN_VERBS = { kill = true, collect = true, interact = true, use = true, talk = true }
Own.pinBuilt = {} -- quest -> { [quest-log line] = goal | false }

-- Pin quest q (on: true or nil) or unpin it (on: false). True when done.
function Engine.PinQuest(q, on)
	q = tonumber(q)
	if not q then return false end
	local pins = ns.CharState().pinnedQuests
	if on == false then pins[q] = nil else pins[q] = true end
	Own.pinBuilt[q] = nil
	if on == false and aim and aim.quest == q then aim = nil end
	ns.Fire("PINS_CHANGED", q, pins[q] == true)
	if guide then evaluate() end
	return true
end

function Engine.IsPinned(q)
	return ns.CharState().pinnedQuests[tonumber(q) or 0] == true
end

-- The pinned quests listed now: in the log with an objective open, by id.
-- A pinned quest turned in is unpinned.
function Own.pinList()
	local C = Compat()
	local pins, out = ns.CharState().pinnedQuests, {}
	for q in pairs(pins) do
		if C.IsQuestCompleted(q) then
			pins[q] = nil
		elseif C.IsOnQuest(q) and not C.IsQuestReadyForTurnIn(q) then
			out[#out + 1] = q
		end
	end
	table.sort(out)
	return out
end

-- Pinned quest q's open quest-log lines, each as { step, goal index, goal,
-- line }, in the log's order: the guide's first open goal on that line, else
-- the built one.
function Own.pinGoals(q)
	local objs = Compat().GetQuestObjectives(q)
	local out, have = {}, {}
	if not objs then return out end
	for s, step in ipairs(guide.steps) do
		for g, goal in ipairs(step.goals) do
			if goal.quest == q and goal.oi and Own.PIN_VERBS[goal.t] and goalApplies(goal) then
				local line = Own.objectiveLine(goal, objs)
				local o = objs[line]
				if o and not o.finished and not have[line] and not goalDone(s, g, goal) then
					have[line] = true
					out[#out + 1] = { s, g, goal, line }
				end
			end
		end
	end
	for line, o in ipairs(objs) do
		if not o.finished and not have[line] then
			local goal = Own.pinBuild(q, line, o)
			if goal then out[#out + 1] = { Own.PIN_STEP, q * 100 + line, goal, line } end
		end
	end
	table.sort(out, function(a, b) return a[4] < b[4] end)
	return out
end

-- An objective goal for line `line` (objective `o`) of quest q, from the
-- quest database: a kill of its mob, a collect of its item or a click on its
-- object, at that NPC's (the item's best dropper's, else its object's)
-- spawns on the player's map, else on the map with most of them; the
-- objective's own words, by the line's type, when the database has nothing
-- to name. Kept for the pinned quest (Own.pinBuilt).
function Own.pinBuild(q, line, o)
	local built = Own.pinBuilt[q]
	if not built then
		built = {}
		Own.pinBuilt[q] = built
	end
	if built[line] ~= nil then return built[line] or nil end
	local goal = Own.objectiveGoal(q, line, o)
	built[line] = goal
	return goal
end

-- The item quest q's kill of NPC `npc` is really a use of, and its name: the
-- Codex objective's `useItem` (a use-item-on-mob mechanic), not one that
-- calls its target up (`summonItem`) or a beast to tame. Found by the NPC,
-- not the line: the Codex and the quest database need not list the
-- objectives in one order. Nil without the Codex or such an objective.
function Own.objectiveUseItem(q, npc)
	local X = ns.Codex
	local rec = X and X.Quest and X.Quest(q)
	for _, o in ipairs(rec and rec.objectives or NONE) do
		if o.type == "kill" and o.id == npc and type(o.useItem) == "number" and o.useItem > 0 and not o.summonItem and not o.tame then
			local name = ns.Names.Item(o.useItem)
			local item = not name and X.Item and X.Item(o.useItem)
			return o.useItem, name or (item and item.name) or nil
		end
	end
	return nil
end

-- Own.pinBuild's goal, built afresh.
function Own.objectiveGoal(q, line, o)
	local Q = ns.QuestDB
	local rec = Q and Q.IsLoaded() and Q.GetQuest(q)
	local ob = rec and rec.objectives[line]
	local goal = { quest = q, oi = line, title = rec and rec.title or nil, t = "kill", text = Compat().ObjectiveLabel(o.text) }
	local at
	if ob and ob.kind == "kill" then
		at = Q.GetNpc(ob.id)
		goal.npc, goal.target = ob.id, at and at.name
		-- A kill done by using an item on the NPC (the Codex's `useItem`, #4408:
		-- Legacki scared with Umi's Mechanical Yeti): a use of that item at the
		-- NPC's places, as Lookup's step words it.
		local use, useName = Own.objectiveUseItem(q, ob.id)
		if use then goal.t, goal.item, goal.itemName = "use", use, useName end
	elseif ob and ob.kind == "talk" then
		-- A story to hear or an item to show (The True Masters' Ragged John, #2543): Talk to.
		at = Q.GetNpc(ob.id)
		goal.t, goal.npc, goal.npcName = "talk", ob.id, at and at.name
	elseif ob and ob.kind == "item" then
		local item = Q.GetItem(ob.id)
		goal.t, goal.item, goal.itemName = "collect", ob.id, item and item.name
		at = item and ((item.droppers[1] and Q.GetNpc(item.droppers[1].id)) or (item.objects[1] and Q.GetObject(item.objects[1].id)))
	elseif ob and ob.kind == "object" then
		at = Q.GetObject(ob.id)
		goal.t, goal.object, goal.objName = "interact", ob.id, at and at.name
	elseif ob and ob.kind == "event" and ob.map then
		goal.map, goal.x, goal.y, goal.f = ob.map, ob.x, ob.y, ob.f
	elseif not ob and goal.text ~= "" then
		-- No database line: the log's own label, by the line's type.
		if o.type == "monster" then
			goal.target = goal.text
		elseif o.type == "item" then
			goal.t, goal.itemName = "collect", goal.text
		elseif o.type == "object" then
			goal.t, goal.objName = "interact", goal.text
		end
	end
	if goal.target or goal.npcName or goal.itemName or goal.objName then goal.text = nil end
	if at and at.spawns and #at.spawns > 0 then
		local here = Compat().GetPlayerMapPosition()
		local count, best = {}, nil
		for _, sp in ipairs(at.spawns) do
			count[sp.map] = (count[sp.map] or 0) + 1
			if not best or count[sp.map] > count[best] then best = sp.map end
		end
		local map = count[here or 0] and here or best
		local spots = {}
		for _, sp in ipairs(at.spawns) do
			if sp.map == map then
				spots[#spots + 1] = { x = sp.x, y = sp.y, r = sp.r or 0 }
				goal.f = goal.f or sp.f
			end
		end
		goal.map, goal.x, goal.y, goal.spots = map, spots[1].x, spots[1].y, spots
	end
	return goal
end

-- The goal at `s`, `g` of an Along the way row (Engine.GetAlong's goal view
-- `step` and `index`): a guide goal, or a pinned quest's built one.
function Own.alongGoal(s, g)
	if not guide then return nil end
	if s == Own.PIN_STEP then
		local q = math.floor(g / 100)
		local built = Own.pinBuilt[q]
		return built and built[g - q * 100] or nil
	end
	-- A stranded hand-in's built goal (Own.strandGoal): g is its quest.
	if s == Own.STRAND_STEP then
		local goal = Own.strandGoals[g]
		return goal or nil
	end
	-- A later guide's pick-up line (Own.hereNext): g is its quest.
	if s == Own.NEXT_STEP then return Own.nextGoals[g] end
	-- A dungeon quest's pick-up line (Own.hereDungeons): g is its quest.
	if s == Own.DUNGEON_STEP then return Own.dungeonGoals[g] end
	-- An off-route held quest's work line (Own.hereOffRoute): g is quest * 100 + line.
	if s == Own.OFF_STEP then return Own.offGoals[g] or nil end
	local step = guide.steps[s]
	return step and step.goals[g] or nil
end
Engine.AlongGoal = Own.alongGoal

-- Whether `s`, `g` is a goal listed now as a pinned quest's (Own.pinGoals).
function Own.pinListed(s, g)
	if not guide then return false end
	for _, q in ipairs(Own.pinList()) do
		for _, e in ipairs(Own.pinGoals(q)) do
			if e[1] == s and e[2] == g then return true end
		end
	end
	return false
end

-- A step's turn-in of a quest whose objectives are still open, at step `s`
-- (current or ahead): true when the player pinned the quest, "ticked" when the
-- player ticked one of its objectives by hand that the game still counts open
-- (Own.tickedOpen, #1135), "along" when a listed along step holds its work
-- (Own.alongWork, #853); else false.
function Own.pinOpen(s, goal)
	if goal.t ~= "turnin" or not goal.quest then return false end
	if not current or s < current then return false end
	if ns.CharState().pinnedQuests[goal.quest] then
		local C = Compat()
		return C.IsOnQuest(goal.quest) and not C.IsQuestReadyForTurnIn(goal.quest) or false
	end
	if Own.tickedOpen(goal.quest) then return "ticked" end
	return Own.alongWork(goal.quest)[1] and "along" or false
end

-- Whether the player ticked by hand an objective of quest q (a kill,
-- collect, interact or use goal with `quest`) that the game still counts open,
-- the quest in the log and not ready to hand in (#1135). The tick means "stop
-- focusing this": the route moves on past it, but never stands for the quest
-- log, so the quest's turn-in waits (stepGroups gives it no focus; its line
-- says why, Own.pinOpen).
Own.OBJECTIVE_VERBS = { kill = true, collect = true, interact = true, use = true }
function Own.tickedOpen(q)
	local m = guide and q and ns.CharState().manual[guide.id]
	if not m then return false end
	local C = Compat()
	if not C.IsOnQuest(q) or C.IsQuestReadyForTurnIn(q) then return false end
	for key, v in pairs(m) do
		if v == "tick" then
			local s, g = key:match("^(%d+):(%d+)$")
			local step = s and guide.steps[tonumber(s)]
			local goal = step and step.goals[tonumber(g)]
			if goal and goal.quest == q and Own.OBJECTIVE_VERBS[goal.t] and not objectiveState(goal) then return true end
		end
	end
	return false
end

function Engine.GetWaypoint() return waypoint or nil end

function Engine.GetProgress()
	if not guide then return 0, 0 end
	if not player then refreshPlayer() end
	return progressLoaded()
end

-- The same count for the guide window's progress bar, without the frame's
-- spike: the count kept for this evaluation, or nil, and the count runs
-- PROGRESS_SLICE steps a frame, then calls fn(done, total) (each fn once).
-- A count that an evaluation overtakes starts again on the new state, and
-- none runs while one is due (an update scheduled: the state may be ahead of
-- the evaluation), so the answer is GetProgress's of the same evaluation;
-- the bar shows it a few frames later.
local PROGRESS_SLICE = 40
function Engine.ProgressSoon(fn)
	if not guide then return 0, 0 end
	if not player then refreshPlayer() end
	local t = loaded
	if t and t.progGen == generation and t.progGuide == guide and t.progComputed == computed then
		return t.progDone, t.progTotal
	end
	local job = Own.progJob
	if not job then
		job = { fns = {} }
		Own.progJob = job
		Own.progressQueue()
	end
	for i = 1, #job.fns do
		if job.fns[i] == fn then return nil end
	end
	job.fns[#job.fns + 1] = fn
	return nil
end

-- The count's next slice, next frame (once); evaluate() queues it again
-- after an update that came while one was due.
function Own.progressQueue()
	local job = Own.progJob
	if job and not job.queued then
		job.queued = true
		ns.After(0, Own.progressSlice)
	end
end

function Own.progressSlice()
	local job = Own.progJob
	if not job then return end
	job.queued = false
	if not guide then
		Own.progJob = nil
		return
	end
	if scheduled then return end
	if job.gen ~= generation or job.guide ~= guide or job.computed ~= computed or job.tab ~= loaded then
		job.gen, job.guide, job.computed, job.tab = generation, guide, computed, loaded
		job.s, job.done, job.total, job.hidden = 1, 0, 0, Own.numbersOf(guide).hidden
	end
	local n = #guide.steps
	local last = math.min(n, job.s + PROGRESS_SLICE - 1)
	local d, t = Own.countProgress(job.s, last, job.hidden)
	job.done, job.total, job.s = job.done + d, job.total + t, last + 1
	if job.s <= n then return Own.progressQueue() end
	Own.progJob = nil
	local tab = job.tab
	if tab then
		tab.progGen, tab.progGuide, tab.progComputed, tab.progDone, tab.progTotal = generation, guide, computed, job.done, job.total
	end
	for _, fn in ipairs(job.fns) do ns.SafeCall(fn, job.done, job.total) end
end

-- The live step: the first applicable, not skipped, not done one (nil when
-- the guide is complete), whatever step the player is looking at.
function Engine.GetLiveStep() return computed end

-- Whether step i of the active guide is for this character (the step's
-- `only` and `when`) and, given goal g, that goal too (its `only`,
-- profession, quests the route leaves out): what the guide counts as
-- applicable. False for a step or goal it does not have.
function Engine.Applies(i, g)
	local step = guide and guide.steps[i]
	if not step then return false end
	if not player then refreshPlayer() end
	if not stepApplies(step) then return false end
	if g == nil then return true end
	local goal = step.goals[g]
	return goal ~= nil and goalApplies(goal)
end

-- The level the guide expects next (QoL/XPMark): the first `level N` goal at
-- or after the step shown that is for this character (the step's `only` and
-- `when`, the goal's `only`), neither skipped, with N above `level` (the
-- caller's reading; the character's level by default), or a point inside
-- that level (`level 12.4`, `frac`) the character has not reached yet.
-- N, its step, its frac (nil for a whole level); or nil.
function Engine.LevelTarget(level)
	if not (guide and current) then return nil end
	if not player then refreshPlayer() end
	level = level or player.level or 1
	local sk = skippedFor(guide.id)
	for s = current, #guide.steps do
		local step = guide.steps[s]
		if not (sk and sk[s]) and stepApplies(step) then
			for g, goal in ipairs(step.goals) do
				local n = goal.level or 0
				local ahead = n > level or (goal.frac and n == level and not Own.levelReached(n, goal.frac))
				if goal.t == "level" and ahead and not (sk and sk[Own.key(s, g)]) and goalApplies(goal) then
					return n, s, goal.frac
				end
			end
		end
	end
	return nil
end

-- Items the active guide still needs in the bags, so they are kept, never
-- sold (QoL/Vendor.lua, QoL/Keep.lua): from the live step on, a `use` goal's
-- item, a `collect`'s, a `buy`'s or `auction`'s, a `craft`'s reagents and the item an
-- `accept` starts from; and before it, a quest `collect` whose quest is in
-- the log and handed in at a later step (the turn-in takes the items). Only
-- steps and goals for this character, none the player skipped.
-- -> { [itemID] = the first step that needs it }, built once per evaluation
-- (read it, do not keep it).
Own.kept = {}
function Engine.KeptItems()
	local k = Own.kept
	if k.items and k.generation == generation and k.guide == guide then return k.items end
	local items = {}
	k.items, k.generation, k.guide = items, generation, guide
	local live = computed
	if not (guide and live) then return items end
	if not player then refreshPlayer() end
	local C, sk = Compat(), skippedFor(guide.id)
	local function keep(item, s)
		if type(item) == "number" and not (items[item] and items[item] <= s) then items[item] = s end
	end
	local function wanted(s, g, goal)
		return not (sk and sk[Own.key(s, g)]) and goalApplies(goal)
	end
	-- A goal's kind and item are read first; the step's and the goal's applies (the costly part) only for a goal
	-- that would add something. A turn-in matters only for a quest collected before the live step (early),
	-- whose steps all come first.
	local handIn, early, earlyQuest = {}, {}, {}
	for s, step in ipairs(guide.steps) do
		if not (sk and sk[s]) then
			local applies -- stepApplies(step), asked once, at its first goal that counts
			for g, goal in ipairs(step.goals) do
				local t, q = goal.t, goal.quest
				local counts
				if s < live then
					counts = t == "collect" and q and C.IsOnQuest(q)
				elseif t == "turnin" then
					counts = q and earlyQuest[q] and not handIn[q]
				elseif t == "craft" then
					counts = type(goal.reagents) == "table"
				else
					counts = (t == "use" or t == "collect" or t == "buy" or t == "auction" or (t == "accept" and goal.item))
						and type(goal.item) == "number"
				end
				if counts then
					if applies == nil then applies = stepApplies(step) and true or false end
					if not applies then break end
					if wanted(s, g, goal) then
						if s < live then
							early[#early + 1] = goal
							earlyQuest[q] = true
						elseif t == "turnin" then
							handIn[q] = s
						elseif t == "craft" then
							for _, r in ipairs(goal.reagents) do keep(r.item, s) end
						else
							keep(goal.item, s)
						end
					end
				end
			end
		end
	end
	for _, goal in ipairs(early) do
		local s = handIn[goal.quest]
		if s then keep(goal.item, s) end
	end
	return items
end

-- The guides after the active one that Polestar goes on with (Engine.NextGuide
-- from each in turn), at most Own.ahead.n, stopping at none or at one already
-- listed (a loop): their ids, in route order. One Own key holds all of it
-- (Own.ahead: n, key, index, ids, build): a key more on Own doubles its table.
Own.ahead = { n = 3, key = false, index = {} }
function Own.ahead.ids()
	local ids, seen = {}, {}
	local id = guide and guide.id
	if not id then return ids end
	seen[id] = true
	for _ = 1, Own.ahead.n do
		id = Engine.NextGuide(id)
		if not id or seen[id] then break end
		seen[id] = true
		ids[#ids + 1] = id
	end
	return ids
end

-- { [itemID] = { guideId, ... } } for the guides ahead (Own.ahead.ids): the
-- items their steps use, by the same goals as Engine.KeptItems (`use`,
-- `collect`, `buy`, `auction`, an `accept`'s item, a `craft`'s reagents).
-- The filter for a guide that is not loaded is the raw one: a step that is a
-- step of its own for this character (Engine.StepHiddenFor, so not another
-- class's, race's or faction's; not a hearth-only or along step) outside a
-- dungeon the player skips (Own.dungeonHidden), and a goal whose `only`
-- fits them. stepApplies and goalApplies read the active guide's state
-- (its quest layout, left-out quests, skips, `when` answers), which a guide
-- not in a tab has none of; an item a later `when` or a quest left out
-- would hide still counts here: the line says "used in", not "needed now".
-- Rebuilt when the active guide or the chain after it changes, not per
-- hover. Steps are decoded to scan and released again (a guide no tab shows);
-- the index holds ids only.
function Own.ahead.build()
	local ids = Own.ahead.ids()
	local key = (guide and guide.id or "") .. ">" .. table.concat(ids, ">")
	local a = Own.ahead
	if a.key == key then return a.index end
	local index = {}
	a.key, a.index = key, index
	if not player then refreshPlayer() end
	local tabs = Engine.TabIds()
	for _, id in ipairs(ids) do
		local g = Guides.Get(id)
		local steps = g and g.steps
		if type(steps) == "table" then
			local function add(item)
				if type(item) ~= "number" then return end
				local list = index[item]
				if not list then index[item] = { id } elseif list[#list] ~= id then list[#list + 1] = id end
			end
			for _, step in ipairs(steps) do
				if not Engine.StepHiddenFor(step) and not Own.dungeonHidden(step) then
					for _, goal in ipairs(step.goals) do
						local t = goal.t
						if Guides.Matches(goal.only, player) then
							if t == "use" or t == "collect" or t == "buy" or t == "auction" or (t == "accept" and goal.item) then
								add(goal.item)
							elseif t == "craft" and type(goal.reagents) == "table" then
								for _, r in ipairs(goal.reagents) do add(r.item) end
							end
						end
					end
				end
			end
			if not tabs[id] then Guides.Release(id) end
		end
	end
	return index
end

-- The guides whose steps use itemID, for its tooltip (QoL/Keep.lua), in
-- route order: the active guide first when it still needs the item
-- (Engine.KeptItems; step: that step's index in the guide, as the Engine
-- counts it), then the guides ahead (step nil: not looked up for a guide
-- that is not loaded). -> { { guide = g, step = s | nil }, ... } | nil
function Engine.ItemGuides(itemID)
	if type(itemID) ~= "number" then return nil end
	local out = {}
	local s = Engine.KeptItems()[itemID]
	if s and guide then out[1] = { guide = guide, step = s } end
	for _, id in ipairs(Own.ahead.build()[itemID] or NONE) do
		local g = Guides.Get(id)
		if g then out[#out + 1] = { guide = g } end
	end
	return out[1] and out or nil
end

-- A guide of the other faction (Guides.OtherFaction: loaded from an import
-- or an old saved tab; no menu, search, link or card offers one): the side
-- it is for ("Horde"), for the guide window's notice. The arrow points
-- nowhere in it (findWaypoint). nil for any guide of the character's side.
function Engine.OtherFaction(id)
	local g = id and Guides.Get(id)
	if not g then return nil end
	if not player then refreshPlayer() end
	return Guides.OtherFaction(g, player)
end

-- Another race's starting zone the player has not reached (Own.awayStart),
-- for the guide window's notice: { races, zone, zoneName }; nil once they
-- are there (or it is under way), and for any other guide.
function Engine.AwayStart(id)
	local g = id and Guides.Get(id)
	if not g then return nil end
	if not player then refreshPlayer() end
	if not Own.awayStart(g) then return nil end
	return { races = g.races, zone = g.zone, zoneName = g.zoneName }
end

-- What a Class guide waits on before this character can start it
-- (Own.startGate), for the guide window's notice and the guide menu's row:
-- { level } or { pre, preTitle }, with who starts it (giver: the opening's
-- first accept's NPC, object or item name, and its map); nil when it can be
-- started (or is under way).
function Engine.StartGate(id)
	local g = id and Guides.Get(id)
	if not g then return nil end
	if not player then refreshPlayer() end
	local gate = Own.startGate(g)
	if not gate then return nil end
	local a = gate.giver
	return {
		level = gate.level,
		pre = gate.pre,
		preTitle = gate.pre and titleOfQuest(gate.pre, gate.preTitles) or nil,
		giver = a and (ns.Names.Npc(a.npc) or a.npcName or ns.Names.Object(a.object) or a.objName or ns.Names.Item(a.item) or a.itemName) or nil,
		map = a and a.map or nil,
	}
end

-- Look at step s instead of the live one (nil, or the live step: back to it).
function Own.view(s)
	if not s or (computed and s == computed) then
		pin, pinDone = nil, nil
	else
		pin, pinDone = s, stepDone(s)
	end
end

-- Navigation, ticks and skips are the player's word: they end the tab's
-- placement (place).
--
-- Skip the step on screen for good (saved): the guide moves on from it.
-- Looking at another step than the live one, the view moves to the next
-- applicable step. Undone by Unskip. Fires PLAYER_SKIPPED_STEP(guideId,
-- step) after the evaluation (the window offers the undo). Returns the
-- skipped step. What the skip stored besides the step (Own.skipStore) goes
-- with its undo.
function Engine.Skip()
	if not (guide and current) then return nil end
	refreshPlayer()
	placing = nil
	local s, id = current, guide.id
	local before = Own.skipState(id)
	skippedFor(id, true)[s] = true
	Own.markPassed(id, s, false)
	local feed = {}
	Own.feedSkip(s, feed)
	if pin then Own.view(nextApplicable(pin)) end
	evaluate()
	Own.skipStore(id, s, before, feed)
	ns.Fire("PLAYER_SKIPPED_STEP", id, s)
	return s
end

-- Before the step on screen is skipped (the window's Skip, #4948): when it
-- grinds to a level (an open `level` goal for the character) and the
-- player, with their share of the level, is more than SKIP_BEHIND levels
-- under the quests the guide takes after it (Engine.GrindHint's lowest),
-- { level = those quests' level, you = the player's level }: skipped, the
-- route would send them on to quests that are too much for them (a
-- Riverglades player at 42.7 skipping "Level 44 on the Eastsea pirates"
-- into level 44 quests). Else nil.
Own.SKIP_BEHIND = 1
function Engine.SkipWarning()
	if not (guide and current) then return nil end
	refreshPlayer()
	local h = Engine.GrindHint(current)
	if not (h and h.lo) then return nil end
	local lvl, max = player.level or 1, player.xpMax or 0
	local at = lvl + (max > 0 and (player.xp or 0) / max or 0)
	if h.lo - at <= Own.SKIP_BEHIND then return nil end
	return { level = h.lo, you = lvl }
end

-- A feeder step skipped stays out of the guide's next prefix
-- (Own.feederChain): its quests join CharState().feedSkips, and those new
-- there are added to `feed` (what the skip's undo gives back).
function Own.feedSkip(s, feed)
	if not guide.steps[s].feeder then return end
	local st = ns.CharState()
	if type(st.feedSkips) ~= "table" then st.feedSkips = {} end
	for _, goal in ipairs(guide.steps[s].goals) do
		local q = goal.quest
		if q and not st.feedSkips[q] then
			st.feedSkips[q] = true
			feed[#feed + 1] = q
		end
	end
end

-- Party "sync to my guide", accepted (Party.AcceptSync): skip every step
-- from the live step up to step t of the loaded guide that applies, is open,
-- is not skipped yet and that keep(step) does not keep (the steps the
-- member who asked does not have: your class's own steps stay yours), so
-- the live step reaches t or a kept step before it. The player's ticks and
-- earlier skips stay as they are; nothing moves back (a live step at or past
-- t stays). The skips are stored with the first one's (Own.skipStore), so
-- the window's undo of it (PLAYER_SKIPPED_STEP) brings them all back.
-- Returns how many steps it skipped.
function Engine.SkipUpTo(t, keep)
	if not (guide and computed) or type(t) ~= "number" or not guide.steps[t] or t <= computed then return 0 end
	refreshPlayer()
	placing = nil
	local id = guide.id
	local before = Own.skipState(id)
	local sk = skippedFor(id, true)
	local first, n, feed = nil, 0, {}
	-- A walk that passes because the stop after it reads empty (Own.stopEmpty) opens again once the steps after it
	-- are skipped, the stop then being the work at t: a second pass skips it too.
	for _ = 1, 3 do
		local more = false
		for s = computed, t - 1 do
			if not sk[s] and stepApplies(guide.steps[s]) and not stepDone(s) and not (keep and keep(guide.steps[s])) then
				sk[s] = true
				Own.markPassed(id, s, false)
				first, n, more = math.min(first or s, s), n + 1, true
				Own.feedSkip(s, feed)
			end
		end
		if not more then break end
		Own.view(nil)
		evaluate()
		if not computed or computed >= t then break end
	end
	if not first then
		if not next(sk) then ns.CharState().skipped[id] = nil end
		return 0
	end
	Own.skipStore(id, first, before, feed)
	ns.Fire("PLAYER_SKIPPED_STEP", id, first)
	return n
end

-- The steps of guide id with a stored `when` outcome or skip: { when = { [s]
-- = true }, skipped = { [s] = value } }, a copy (Engine.Skip compares).
function Own.skipState(id)
	local st = ns.CharState()
	local out = { when = {}, skipped = {} }
	for field, into in pairs(out) do
		local t = st[field][id]
		if type(t) == "table" then
			for k, v in pairs(t) do
				if type(k) == "number" then into[k] = v end
			end
		end
	end
	return out
end

-- A skip moves the live step past more steps than the one skipped, and the
-- route stores what it finds on the way: each passed step's `when` outcome
-- (Own.latchWhen: held in `when`, failed as a skip) and the `skipto` jumps
-- taken (Own.jump, "jump"). Those are the skip's own doing, so its undo
-- takes them back with it, or a step passed at level 19 for `when level>=20`
-- would stay passed at 20 once the skip is undone. Saved per character, per
-- guide and skipped step, with the feeder quests the skip left out
-- (CharState().skipStored[guideId][s] = { steps = { [t] = "when" | true |
-- "jump" }, feed = { questID, ... } }); Own.remap moves it with the steps.
function Own.skipStore(id, s, before, feed)
	local now = Own.skipState(id)
	local steps, any = {}, #feed > 0
	for t in pairs(now.when) do
		if not before.when[t] then steps[t], any = "when", true end
	end
	for t, v in pairs(now.skipped) do
		if t ~= s and before.skipped[t] == nil and (v == true or v == "jump") then steps[t], any = v, true end
	end
	local st = ns.CharState()
	if type(st.skipStored) ~= "table" then st.skipStored = {} end
	local mine = st.skipStored[id]
	if any then
		mine = mine or {}
		st.skipStored[id] = mine
		mine[s] = { steps = steps, feed = feed }
	elseif mine then
		mine[s] = nil
		if not next(mine) then st.skipStored[id] = nil end
	end
	if not next(st.skipStored) then st.skipStored = nil end
end

-- Step i of guide id is unskipped (Unskip, Goto): what its skip stored
-- (Own.skipStore) and still holds goes too.
function Own.skipRestore(id, i)
	local st = ns.CharState()
	local all = type(st.skipStored) == "table" and st.skipStored or nil
	local mine = all and all[id]
	local rec = type(mine) == "table" and mine[i]
	if not rec then return end
	mine[i] = nil
	if not next(mine) then all[id] = nil end
	if not next(all) then st.skipStored = nil end
	local held, sk = st.when[id], st.skipped[id]
	for t, v in pairs(type(rec.steps) == "table" and rec.steps or NONE) do
		if v == "when" then
			if held and held[t] == true then held[t] = nil end
		elseif sk and sk[t] == v then
			sk[t] = nil
			Own.markPassed(id, t, false)
		end
	end
	if held and not next(held) then st.when[id] = nil end
	if sk and not next(sk) then st.skipped[id] = nil end
	local fs = st.feedSkips
	if type(fs) == "table" then
		for _, q in ipairs(type(rec.feed) == "table" and rec.feed or NONE) do fs[q] = nil end
		if not next(fs) then st.feedSkips = nil end
	end
end

-- Undo a skip: step i is open again (the live step when it is the first open
-- one), with what its skip stored on the way (Own.skipRestore). True if it
-- was skipped. A step whose `when` fails only on a `complete` (#1934: Zangen's
-- hand-in of The Sacred Flame, unskipped with the quest at 0/1) is not kept
-- applying (Own.keep): a hand-in can't be done before its quest is, so the
-- step comes back once the quest is ready (Own.failsForNow).
function Engine.Unskip(i)
	if not guide or type(i) ~= "number" then return false end
	local sk = skippedFor(guide.id)
	if not (sk and sk[i]) then return false end
	refreshPlayer()
	placing = nil
	sk[i] = nil
	if not next(sk) then ns.CharState().skipped[guide.id] = nil end
	Own.markPassed(guide.id, i, false)
	Own.skipRestore(guide.id, i)
	local step = guide.steps[i]
	if not (step and not step.skipto and Own.failsForNow(step, false)) then Own.keep(i) end
	evaluate()
	return true
end

-- The steps of the loaded guide the player skipped (the window's "You
-- skipped this step"; not a `skipto` jump, nor a `when` step the route passed:
-- Own.passedBy), ascending. -> { step, ... }
function Engine.SkippedSteps()
	local out = {}
	local sk = guide and skippedFor(guide.id)
	if not sk then return out end
	-- A step the route passed for the character (Own.passedBy, #4158) is the step browser's "Not for you", not a
	-- skip of the player's.
	for s in ipairs(guide.steps) do
		if sk[s] == true and not Own.passedBy(s) then out[#out + 1] = s end
	end
	return out
end

-- Every skipped step back at once (the "You skipped this step" line's
-- Unskip all): each skip and what it stored go (Own.skipRestore), and, unlike
-- Unskip, no step is kept: each `when` is read afresh, so a step that applies
-- now comes back and a branch the route passed stays out (it is stored again
-- once passed). Returns how many skips it took back.
function Engine.UnskipAll()
	local list = Engine.SkippedSteps()
	if #list == 0 then return 0 end
	refreshPlayer()
	placing = nil
	local id = guide.id
	for _, i in ipairs(list) do
		local sk = skippedFor(id)
		if sk and sk[i] == true then
			sk[i] = nil
			Own.skipRestore(id, i)
		end
	end
	local sk = skippedFor(id)
	if sk and not next(sk) then ns.CharState().skipped[id] = nil end
	evaluate()
	return #list
end

-- The player's step skip that left the rest of the loaded guide out
-- (#1372): with no live step, the first step skipped by hand (a skip of a
-- step with `when` may be a failed condition stored as one, and a `skipto`
-- jump is saved as "jump": neither is the player's to undo here) whose undo
-- would open a later step, one that follows from it (its quest's accept, or
-- a prerequisite, is in the skipped step). Skipping Brine in Call of Water
-- leaves every later step without its quest: the guide is not done then.
-- It does not complete (no GUIDE_COMPLETED, no hand-off, not "done" in the
-- guide list) and the window says so, with the undo, instead of "Guide
-- complete". Only in a guide that is no leveling guide (Own.everyStep): a
-- leveling guide the player skipped to its end finishes and hands off as
-- before, its end window asking (Own.noteEnd). Tried on the saved skips
-- and put straight back, as Engine.SkipLoses does. An unavailable final
-- reward also keeps the guide open as unfinished (#4505); its reason is
-- the awarding quest's LeftOutHere row. -> { step, title, reward } | nil
function Engine.SkippedOut()
	if not guide or computed or not Own.everyStep(guide) then return nil end
	if not player then refreshPlayer() end
	local steps, found = guide.steps, nil
	local sk = skippedFor(guide.id)
	if sk then
		for s = 1, #steps do
			if sk[s] == true and steps[s].when == nil and stepApplies(steps[s]) then
				sk[s] = nil
				local ok, opens = pcall(nextOpen, s)
				sk[s] = true
				if ok and opens then
					found = s
					break
				end
			end
		end
		nextOpen(0) -- the marks the try left (Own.preMarks' prerequisite) read the real state again
	end
	local last = #steps
	local reward = steps[last] and stepApplies(steps[last]) and Own.unavailableReward(last) and Engine.LeftOutHere(last, true)[1]
	if found or reward then return { step = found, title = found and steps[found].title, reward = reward } end
end

-- One applicable step forward, done, skipped or open alike: a look at it
-- that changes nothing (the counterpart of Prev); reaching the live step
-- hands back to it.
function Engine.Next()
	if not (guide and current) then return end
	refreshPlayer()
	placing = nil
	local s = nextApplicable(current)
	while s and not Own.lookable(s) do s = nextApplicable(s) end
	if not s then return end
	Own.view(s)
	evaluate()
end

-- Look at step i: a jump back or ahead that changes nothing, except that a
-- skipped step jumped to is open again. Fires PLAYER_CHOSE_STEP(guideId,
-- step) after the evaluation when the view is on another step than the live
-- one: the player picked it (Free mode takes its quest first).
function Engine.Goto(i)
	if not guide or type(i) ~= "number" or not guide.steps[i] then return end
	refreshPlayer()
	if not Own.lookable(i) then return end
	placing = nil
	local sk = skippedFor(guide.id)
	if sk and sk[i] then
		sk[i] = nil
		Own.markPassed(guide.id, i, false)
		Own.skipRestore(guide.id, i)
		-- A jumped step looked at again takes no jump, or the route would jump straight back.
		if guide.steps[i].skipto then Own.keep(i) end
	end
	local comp = computeCurrent()
	-- Leaving the open step backwards forgets its in-step latches.
	if comp and i < comp and current and current == comp then clearInStep(current) end
	computed = comp
	Own.view(i)
	evaluate()
	if pin and guide then ns.Fire("PLAYER_CHOSE_STEP", guide.id, pin) end
end

-- One applicable step back, done, skipped or open alike: a look at it like
-- Goto's, but it never un-skips the step, so Next walks the same steps
-- forward and hands back to the live step where Prev started.
function Engine.Prev()
	if not guide then return end
	refreshPlayer()
	placing = nil
	for s = (current or #guide.steps + 1) - 1, 1, -1 do
		if Own.lookable(s) then
			if current and current == computed then clearInStep(current) end
			Own.view(s)
			evaluate()
			return
		end
	end
end

-- Goal g of step s is done (by live state, arrival or check-off).
function Engine.GoalDone(stepIndex, goalIndex)
	if not guide then return false end
	local step = guide.steps[stepIndex]
	local goal = step and step.goals[goalIndex]
	if not goal then return false end
	if not player then refreshPlayer() end
	return goalDone(stepIndex, goalIndex, goal) == true
end

-- Tick a goal done, or clear its check-off: any goal but a note, quest goals
-- included (the player's word over the quest log for the route: it moves on).
-- A ticked quest objective never makes its quest ready to hand in: the turn-in
-- waits for the game (Own.tickedOpen, #1135). Saved as "tick" in
-- CharState().manual. False when there is nothing to change (no such goal, a
-- note, or a goal already done by live state).
function Engine.ToggleGoal(stepIndex, goalIndex)
	if not guide then return false end
	local step = guide.steps[stepIndex]
	local goal = step and step.goals[goalIndex]
	if not goal or goal.t == "note" then return false end
	refreshPlayer()
	-- A `spec` goal is the player's pick of a specialisation (Own.specState), kept per character for its group:
	-- picked, or, picked already, cleared; never once the character knows a spell of the group.
	-- A `way` goal is the player's pick of the guide's ways (Own.wayPick), kept per character and guide: picked,
	-- or, picked already, taken back.
	if goal.t == "way" then
		local st = ns.CharState()
		local picks = type(st.wayPicks) == "table" and st.wayPicks or {}
		if picks[guide.id] == goal.way then picks[guide.id] = nil else picks[guide.id] = goal.way end
		st.wayPicks = next(picks) and picks or nil
		placing, Own.hereDirty = nil, true
		evaluate()
		return true
	end
	if goal.t == "spec" then
		if Own.specKnown(goal.specs) then return false end
		local st = ns.CharState()
		local picks = type(st.specPicks) == "table" and st.specPicks or {}
		local pk = Own.specKey(goal.specs, goal.spell)
		if picks[pk] == goal.spell then picks[pk] = nil else picks[pk] = goal.spell end
		st.specPicks = next(picks) and picks or nil
		placing, Own.hereDirty = nil, true
		evaluate()
		return true
	end
	local m = manualFor(guide.id, true)
	local key = stepIndex .. ":" .. goalIndex
	if checked(stepIndex, goalIndex) then
		m[key] = nil
	elseif goalDone(stepIndex, goalIndex, goal) then
		return false
	else
		m[key] = "tick"
	end
	placing, Own.hereDirty = nil, true
	evaluate()
	return true
end

-- Skip a quest, or bring it back (on = false): its goals in every guide read
-- as skipped, and the quests that need it go with it; the guide moves on.
-- The quest may already be in the log: it stays there, the guide no longer
-- leads to it (the player abandons it or not). Saved per character. False
-- for no quest id. ownUndo: the caller shows the skip and its undo itself (the
-- hand-in trip's next-run choice: "Left out: …" with Unskip it), so the
-- window's banner does not offer it again.
function Engine.SkipQuest(questID, on, ownUndo)
	if type(questID) ~= "number" then return false end
	local st = ns.CharState()
	if type(st.skippedQuests) ~= "table" then st.skippedQuests = {} end
	st.skippedQuests[questID] = on ~= false or nil
	if not next(st.skippedQuests) then st.skippedQuests = nil end
	refreshPlayer()
	placing = nil
	evaluate()
	-- PLAYER_SKIPPED_QUEST(questID, title, ownUndo): the guide window offers the undo, unless the caller does.
	if on ~= false then
		local title
		for _, step in ipairs(guide and guide.steps or NONE) do
			for _, goal in ipairs(step.goals) do
				if goal.quest == questID and goal.title then title = goal.title break end
			end
			if title then break end
		end
		ns.Fire("PLAYER_SKIPPED_QUEST", questID, ns.Names.Quest(questID) or title, ownUndo == true or nil)
	else
		-- PLAYER_UNSKIPPED_QUEST(questID): brought back; the open step list redraws.
		ns.Fire("PLAYER_UNSKIPPED_QUEST", questID)
	end
	return true
end

function Engine.IsQuestSkipped(questID)
	return Own.questSkipped(questID)
end

-- The steps of the open guide holding something the player set aside: the
-- step skipped (Engine.Skip), a goal dismissed (Engine.SkipGoal) or a goal
-- of a quest skipped (Engine.SkipQuest). Read off the saved skips alone, no
-- step's view built: a reader that counts what was set aside (UI/StepList.lua,
-- SL.Skips, on every draw of a finished guide's page) builds the views of
-- these steps only, the rest having nothing to count. -> { step, ... }
-- ascending, empty with nothing set aside
function Engine.SetAsideSteps()
	local out = {}
	if not guide then return out end
	local sk = skippedFor(guide.id)
	local quests = ns.CharState().skippedQuests
	if sk and next(sk) == nil then sk = nil end
	if type(quests) ~= "table" or next(quests) == nil then quests = nil end
	if not (sk or quests) then return out end
	for s, step in ipairs(guide.steps) do
		local held = sk and sk[s]
		if not held then
			for g, goal in ipairs(step.goals) do
				if (quests and goal.quest and quests[goal.quest] == true) or (sk and sk[Own.key(s, g)]) then
					held = true
					break
				end
			end
		end
		if held then out[#out + 1] = s end
	end
	return out
end

-- The accepts of this guide a skip would leave out with it: skipping quest q
-- (Engine.SkipQuest), or with q nil the live step (Engine.Skip). The skip is
-- tried on the saved state and put straight back: nothing is evaluated or
-- fired. Counts the open accepts of other quests (not taken, done or already
-- left out) in other steps that go: { { id, title }, ... } in route order,
-- each quest once; nil when none.
function Engine.SkipLoses(q)
	if not guide or (q == nil and not current) or (q ~= nil and type(q) ~= "number") then return nil end
	if not player then refreshPlayer() end
	local C, state, s0 = Compat(), ns.CharState(), q == nil and current or nil
	local function open()
		local list, set = {}, {}
		for s, step in ipairs(guide.steps) do
			if s ~= s0 and stepApplies(step) then
				for _, goal in ipairs(step.goals) do
					local id = goal.quest
					if goal.t == "accept" and id and id ~= q and not set[id] and not (C.IsOnQuest(id) or questDone(id))
						and goalApplies(goal) and not unavailableFor(goal) then
						set[id] = true
						list[#list + 1] = goal
					end
				end
			end
		end
		return list, set
	end
	local before = open()
	local undo
	if q then
		local had = state.skippedQuests
		if type(had) ~= "table" then state.skippedQuests = {} end
		local was = state.skippedQuests[q]
		state.skippedQuests[q] = true
		undo = function()
			state.skippedQuests[q] = was
			if type(had) ~= "table" then state.skippedQuests = had end
		end
	else
		local had = skippedFor(guide.id)
		local sk = skippedFor(guide.id, true)
		local was = sk[s0]
		sk[s0] = true
		undo = function()
			sk[s0] = was
			if not had then state.skipped[guide.id] = nil end
		end
	end
	local ok, _, after = pcall(open)
	undo()
	open() -- the marks the try left (Own.preMarks' prerequisite) read the real state again
	if not ok then return nil end
	local out = {}
	for _, goal in ipairs(before) do
		if not after[goal.quest] then out[#out + 1] = { id = goal.quest, title = titleOfQuest(goal.quest, { [goal.quest] = goal.title }) } end
	end
	return #out > 0 and out or nil
end

-- Skip an optional goal, or bring it back: it no longer leads the arrow and
-- reads as skipped (saved as CharState().skipped[guideId]["s:g"]). A quest
-- started by an item is one thing to do: its accept and the collect of its
-- item in the same step skip and come back together. Pass on = false to
-- undo only a saved skip (#4505). False for goals that are not optional, or
-- already open when undoing.
function Engine.SkipGoal(stepIndex, goalIndex, on)
	if not guide then return false end
	local step = guide.steps[stepIndex]
	local goal = step and step.goals[goalIndex]
	if not (goal and goal.optional) then return false end
	local sk = skippedFor(guide.id, on ~= false)
	local was = sk and sk[Own.key(stepIndex, goalIndex)]
	if on == false and not was then return false end
	local skip = not was or nil
	local starter = goal.item and ((goal.t == "accept" and not goal.npc and not goal.object) or (goal.t == "collect" and not goal.quest))
	for g, other in ipairs(step.goals) do
		local partner = starter and other ~= goal and other.item == goal.item and other.optional
			and ((other.t == "accept" and not other.npc and not other.object) or (other.t == "collect" and not other.quest))
			and other.t ~= goal.t
		if g == goalIndex or partner then
			sk[Own.key(stepIndex, g)] = skip
			if aim == other then aim = nil end
		end
	end
	if not next(sk) then ns.CharState().skipped[guide.id] = nil end
	placing, Own.hereDirty = nil, true
	evaluate()
	return true
end

-- Point the arrow at a goal of the current step the player chose (its place,
-- spawn areas included) until the step changes or the goal is done. True if
-- the arrow can lead there. A goal whose quest waits for its accept in the
-- step (Own.acceptFirst) is not picked: the arrow goes to that accept, and
-- false, "accept" and the quest's title come back (the window says "Take
-- <quest> first", #1385).
function Engine.AimGoal(stepIndex, goalIndex)
	if not (guide and current) or stepIndex ~= current then return false end
	local goal = guide.steps[current].goals[goalIndex]
	if not goal then return false end
	local a = Own.acceptFirst(current, goal)
	if a then
		local accept = guide.steps[current].goals[a]
		aim = waypointOf(a, accept) and accept or nil
		evaluate()
		return false, "accept", questTitle(accept)
	end
	if not waypointOf(goalIndex, goal) then return false end
	aim = goal
	evaluate()
	return true
end

-- The index of step s's open accept for goal's quest while the quest is not
-- taken yet, or nil (#1385): a collect, kill or turn-in before its accept
-- cannot be done, so the arrow does not lead there (Engine.AimGoal,
-- Engine.CycleWaypoint, findWaypoint's pick). Accepts and notes never wait.
function Own.acceptFirst(s, goal)
	local q = goal.quest
	if not q or goal.t == "accept" or goal.t == "note" then return nil end
	if Compat().IsOnQuest(q) or questDone(q) then return nil end
	for g, other in ipairs(guide.steps[s].goals) do
		if other.t == "accept" and other.quest == q and goalApplies(other) and not unavailableFor(other)
			and not Own.goalSkipped(s, g) and not goalDone(s, g, other) then
			return g
		end
	end
	return nil
end

-- Lead the arrow to an open, located goal of a listed along step (a row
-- click under the step). The choice lasts while the goal is listed and open,
-- also when the route moves on. True if the arrow can lead there.
function Engine.AimAlong(stepIndex, goalIndex)
	if not (guide and current) then return false end
	local goal = Own.alongGoal(stepIndex, goalIndex)
	if not (Own.pinListed(stepIndex, goalIndex) or goal and Own.alongShows(stepIndex, goal)) then return false end
	if not goal or goal.t == "note" or not waypointOf(goalIndex, goal, nil, stepIndex) then return false end
	aim = goal
	evaluate()
	return true
end

-- Point the arrow at a behind quest's open goal (its "Still to do" row).
function Engine.AimBehind(q)
	for _, e in ipairs(Engine.GetBehind()) do
		if e.quest == q then
			local goal = guide.steps[e.step].goals[e.goal]
			if not waypointOf(e.goal, goal, nil, e.step) then return false end
			aim = goal
			evaluate()
			return true
		end
	end
	return false
end

-- Move a candidate goal to its next-best candidate (wrapping); in the current
-- step the arrow follows it there. Returns the new candidate's position in
-- the ranking, or nil.
function Engine.CycleCandidate(stepIndex, goalIndex)
	if not guide then return nil end
	local step = guide.steps[stepIndex]
	local goal = step and step.goals[goalIndex]
	if not (goal and goal.candidates) then return nil end
	if not player then refreshPlayer() end
	local p = pickFor(goal)
	if #p.list < 2 then return p.i > 0 and p.i or nil end
	p.i = p.i % #p.list + 1
	if Own.isAreaGoal(goal) then
		Own.setAreaPick(goal, p.list[p.i])
		Own.applyArea(goal, p.list[p.i])
	end
	if stepIndex == current then aim = goal else ns.Fire("STEP_UPDATED", current) end
	evaluate()
	return p.i
end

---------------------------------------------------------------------------
-- Gathering areas for the guide window, the maps and the arrow (Polestar 0.4.4; the UI's side reads these only).
---------------------------------------------------------------------------

function Engine.IsAreaGoal(goal)
	return goal ~= nil and Own.isAreaGoal(goal) or false
end

function Own.areaGoalAt(stepIndex, goalIndex)
	local step = guide and guide.steps[stepIndex]
	local goal = step and step.goals and step.goals[goalIndex]
	if goal and Own.isAreaGoal(goal) then return goal end
	return nil
end

-- An area's beasts' levels as the window and the arrow read them: { min, max, min = , max = } or nil.
function Own.areaLevels(c)
	local l = c.levels
	return type(l) == "table" and l.min and { l.min, l.max, min = l.min, max = l.max } or nil
end

-- The areas a step's area goal offers the character now, best first (pickFor: safe for their level, a rank they
-- have, a safe trip, a starter area only while they are new, the largest of a name; the one they stand in first while
-- it is close to the best: Own.AREA_HERE_LEAD),
-- each with its travel minutes, whether they stand in it, the arrow's (`current`), the best (`best`) and their pick
-- (`picked`); the level the first opens at when none is safe yet (`safeFrom`), else the rank (`skillFrom`); and the
-- mined-out line (`out`: the area the arrow is on found mined out, the next one). nil for another goal.
function Engine.AreaChoices(stepIndex, goalIndex)
	local goal = Own.areaGoalAt(stepIndex, goalIndex)
	if not goal then return nil end
	if not player then refreshPlayer() end
	local p = pickFor(goal)
	local index = {}
	for i, c in ipairs(goal.candidates) do index[c] = i end
	local pick, inside, C = Own.areaPicked(goal), Own.areaIn[goal], Compat()
	local ok, pc, px, py = pcall(C.GetPlayerWorldPosition)
	if not ok then pc = nil end
	local none = #p.list == 0
	-- A paired gathering step's areas (`pair`: both skills' veins and herbs) say their lead's verb (Own.areaVerb).
	local view = { verb = Own.areaVerb(goal), pair = Own.areaMates(goal) ~= nil or nil, list = {}, safeFrom = none and p.safeFrom or nil,
		safeZone = none and p.safeFrom and p.safeMap and C.GetMapName and C.GetMapName(p.safeMap) or nil,
		skillFrom = none and not p.safeFrom and p.skillFrom or nil }
	for k, c in ipairs(p.list) do
		local s = p.cost and p.cost[c]
		local here = inside == c or (inside == nil and pc ~= nil and Own.areaInside(goal, c, pc, px, py))
		local e = {
			i = index[c], name = Own.areaName(c), zone = C.GetMapName and C.GetMapName(c.map) or nil, map = c.map,
			count = Own.areaCount(goal, c), levels = Own.areaLevels(c), beasts = Own.areaBeastIds(c), safeFrom = Own.loopLevel(c),
			minutes = here and 0 or (s and s < Own.UNMEASURED and math.max(1, math.floor(s / 60 + 0.5))) or nil,
			here = here, starter = Own.starterArea(c), current = k == p.i, best = c == p.best, picked = Own.sameArea(c, pick),
		}
		view.list[k] = e
		if e.picked then view.picked = k end
	end
	local out = Own.areaOut[goal]
	if out and out == p.list[p.i] then
		for _, c in ipairs(p.list) do
			if c ~= out then
				view.out = { name = Own.areaName(out), from = index[out], next = Own.areaName(c), i = index[c] }
				break
			end
		end
	end
	return view
end

-- The player's pick of area i (a candidate index) for a step's area goal: kept per character, guide and step
-- (Own.setAreaPick), and the arrow leads there when the step is the current one. False for no such area.
function Engine.PickArea(stepIndex, goalIndex, i)
	local goal = Own.areaGoalAt(stepIndex, goalIndex)
	local c = goal and goal.candidates[i]
	if not c then return false end
	Own.setAreaPick(goal, c)
	if Own.areaOut[goal] ~= c then Own.areaOut[goal] = nil end
	Own.areaEntries[goal] = nil -- the way in, looked for again from where they stand
	contextGen = contextGen + 1
	ns.Fire("AREA_CHANGED")
	if stepIndex == current then return Engine.AimGoal(stepIndex, goalIndex) end
	ns.Fire("STEP_UPDATED", current)
	return true
end

-- Whether Nav's target (the Engine's waypoint for an area goal: `areaCand`, the area it leads into) has the player
-- in that area now (Own.areaInside: its subzone, or near open ground's nodes), at (pc, px, py). Nav.Sample rests the
-- arrow there.
function Engine.InArea(target, pc, px, py)
	local c = type(target) == "table" and target.areaCand
	local goal = c and Own.areaGoalAt(target.stepIndex, target.goalIndex)
	if not (goal and pc) then return false end
	return Own.areaInside(goal, c, pc, px, py)
end

-- What a gathering goal's node spawn markers show (Nav/Nodes.lua): { line (its skill line), kinds = { name, … }
-- (the node kinds of the areas offered to the character, their `nodes`), items = { id, … } (without kinds: the
-- item a collect gathers, else the areas' items) }, or nil for a goal that gathers nothing. A Fishing goal's markers
-- are the pools: kinds nil, items nil.
function Own.nodeWant(goal)
	local line = Own.gatherLine(goal)
	if not (line == 186 or line == 182 or line == 356 or line == 393) then return nil end
	-- A crafting guide's material gathered or bought (Materials.Way): bought, no markers.
	if goal.t == "collect" and goal.gather and not Own.materialApplies(goal) then return nil end
	local want = { line = line }
	local list = goal.candidates and (Own.isAreaGoal(goal) and pickFor(goal).list or nil)
	if line == 393 then
		-- Skinning: the creatures of the areas offered, summed, most first ({ npc, count }).
		local by, out = {}, {}
		for _, c in ipairs(list or {}) do
			for npc, n in tostring(c.beasts or ""):gmatch("(%d+):(%d+)") do
				npc, n = tonumber(npc), tonumber(n)
				local e = by[npc]
				if not e then
					e = { npc = npc, count = 0 }
					by[npc] = e
					out[#out + 1] = e
				end
				e.count = e.count + n
			end
		end
		table.sort(out, function(a, b) return a.count > b.count or (a.count == b.count and a.npc < b.npc) end)
		want.beasts = out[1] and out or nil
		return want.beasts and want or nil
	end
	local kinds, seen = {}, {}
	for _, c in ipairs(list or {}) do
		for name in tostring(c.nodes or ""):gmatch("[^,]+") do
			if not seen[name] then
				seen[name] = true
				kinds[#kinds + 1] = name
			end
		end
	end
	if kinds[1] then
		want.kinds = kinds
	elseif goal.t == "collect" and goal.item then
		want.items = { goal.item }
	elseif line ~= 356 then
		local items = {}
		for _, c in ipairs(list or {}) do
			for id in tostring(c.items or ""):gmatch("%d+") do
				id = tonumber(id)
				if not seen[id] then
					seen[id] = true
					items[#items + 1] = id
				end
			end
		end
		want.items = items[1] and items or nil
	end
	return want
end

-- The node spawn markers' wants of the loaded guide's step `stepIndex` (Own.nodeWant of each goal), in goal order.
function Own.stepNodeWants(stepIndex)
	local step = guide and stepIndex and guide.steps[stepIndex]
	local out = {}
	for _, goal in ipairs(step and step.goals or {}) do
		if goalApplies(goal) then
			local w = Own.nodeWant(goal)
			if w then out[#out + 1] = w end
		end
	end
	return out
end

-- The active guide's step `stepIndex` (default the current one): its gathering goals' marker wants (Own.nodeWant).
function Engine.StepNodeWants(stepIndex)
	if not player then refreshPlayer() end
	return Own.stepNodeWants(stepIndex or current)
end

-- Every open tab's (active or not) current step's marker wants, in tab order: { { guideId, wants = { … } }, … }; a
-- tab whose step gathers nothing is left out. The node spawn markers show these for every gathering tab at once.
function Engine.TabNodeWants()
	local was = loaded
	sync()
	if not player and #tabs > 0 then refreshPlayer() end
	local out = {}
	for i = 1, #tabs do
		local t = tabs[i]
		use(t)
		local wants = t.current and Own.stepNodeWants(t.current) or {}
		if wants[1] then out[#out + 1] = { guideId = t.guide.id, wants = wants } end
	end
	use(was or tabs[activeIndex])
	return out
end

-- The arrow resting inside the current area of the active step's area goal (Own.areaTick): what the arrow's line
-- says ("Roam Red Cloud Mesa for Copper Ore"): the area's name, the verb, the items (a collect goal's own, else
-- the area's `items`) and the beasts' levels. nil when the arrow leads somewhere.
function Engine.AreaRoam()
	if not (waypoint and guide and current and waypoint.stepIndex == current) then return nil end
	local goal = guide.steps[current].goals[waypoint.goalIndex]
	if not (goal and Own.isAreaGoal(goal)) then return nil end
	local c = Own.areaIn[goal]
	if not c or c ~= chosen(goal) then return nil end
	local items
	if goal.t == "collect" and goal.item then
		items = { goal.item }
	elseif type(c.items) == "string" then
		items = {}
		for id in c.items:gmatch("%d+") do items[#items + 1] = tonumber(id) end
	end
	local index
	for i, o in ipairs(goal.candidates) do
		if o == c then index = i break end
	end
	-- A paired gathering step's (`pair`): its lead's verb, so the rest glyph stays the guide's while either skill is left.
	return { i = index, name = Own.areaName(c), verb = Own.areaVerb(goal), pair = Own.areaMates(goal) ~= nil or nil, items = items, levels = Own.areaLevels(c),
		level = goal.t == "skill" and tonumber(goal.level) or nil, beasts = Own.areaBeastIds(c) }
end

-- An area's creatures (its `beasts`, most first), every id: the roam line names two and counts the rest.
function Own.areaBeastIds(c)
	local out = {}
	for npc in tostring(c.beasts or ""):gmatch("(%d+):%d+") do
		out[#out + 1] = tonumber(npc)
	end
	return out[1] and out or nil
end

-- Move a goal with spawn areas on to its next spot: the nearest one not
-- visited lately (the current one counts as visited now), or spot `index`.
-- The new spot holds until the player reaches it; in the current step the
-- arrow follows the goal there, whichever goal it pointed at. Returns its
-- index in goal.spots, or nil (no such goal, or fewer than two spots).
function Engine.CycleSpot(stepIndex, goalIndex, index)
	if not guide then return nil end
	local step = guide.steps[stepIndex]
	local goal = step and step.goals[goalIndex]
	if not (goal and goal.spots and #goal.spots > 1) then return nil end
	local cur = Spots.get(goal)
	if cur then Spots.seen[cur] = GetTime() end
	local target = index and goal.spots[index]
	if target then
		Spots.chosen[goal] = target
	else
		local c, px, py = Compat().GetPlayerWorldPosition()
		Spots.repick(goal, c, px, py, true)
	end
	Spots.pinned[goal] = Spots.chosen[goal]
	if stepIndex == current then aim = goal else ns.Fire("STEP_UPDATED", current) end
	evaluate()
	return Spots.index(goal)
end

-- The index in goal.spots of the spot the arrow takes for goal (a guide
-- goal with spawn areas): the one picked (Spots.chosen), else the nearest
-- to the player, alternatives too. Changes nothing; nil without spots or a
-- position. The target button names the mobs there (QoL/Buttons.lua, #1616).
function Engine.SpotIndexOf(goal)
	local spots = type(goal) == "table" and goal.spots
	if type(spots) ~= "table" or not spots[1] then return nil end
	local s = Spots.chosen[goal]
	if not s then
		local c, px, py = Compat().GetPlayerWorldPosition()
		if not c then return nil end
		local best
		for _, t in ipairs(spots) do
			local d = Spots.edge(goal, t, c, px, py)
			if d and (not best or d < best) then s, best = t, d end
		end
	end
	for i, t in ipairs(spots) do
		if t == s then return i end
	end
	return nil
end

-- Whether a guide goal's spawn spots are exact points (every one radius 0,
-- #1944): the maps mark each point instead of shading its regions
-- (Nav/Layers.lua). False for a goal without spots.
function Engine.SpotsExact(goal)
	return type(goal) == "table" and goal.spots ~= nil and Spots.exact(goal)
end

-- Whether the player checked spot `spot` (one of a goal's spots) lately:
-- reached it within the last Spots.FORGET seconds (the map marks it fainter).
function Engine.SpotChecked(spot)
	local t = Spots.seen[spot]
	return t ~= nil and GetTime() - t <= Spots.FORGET
end

-- The waypoint keys (Bindings.xml): the next (dir 1) or previous (-1) place
-- the arrow can lead to on the step on screen. A goal with spawn spots moves
-- on to its next or previous spot (CycleSpot); else the arrow moves to the
-- next or previous open goal of the step that has a place, in goal order,
-- round the step. True if the arrow moved.
function Engine.CycleWaypoint(dir)
	if not (guide and current) then return false end
	dir = dir == -1 and -1 or 1
	local step = guide.steps[current]
	local gi = waypoint and waypoint.stepIndex == current and waypoint.goalIndex or nil
	local goal = gi and step.goals[gi]
	if goal and goal.spots and #goal.spots > 1 then
		local n = #goal.spots
		return Engine.CycleSpot(current, gi, ((Spots.index(goal) or 1) - 1 + dir) % n + 1) ~= nil
	end
	local n = #step.goals
	for k = 1, n do
		local g = ((gi or (dir == 1 and 0 or 1)) - 1 + dir * k) % n + 1
		local cand = step.goals[g]
		if cand ~= goal and goalApplies(cand) and not Own.goalSkipped(current, g) and not goalDone(current, g, cand) and not Own.acceptFirst(current, cand) and waypointOf(g, cand) then
			aim = cand
			evaluate()
			return true
		end
	end
	return false
end

-- Forget check-offs, skips, the saved view, the end reached and the finish
-- recorded for the active guide from where the player is in it: placed again
-- as if just opened, it tells its end again only when the player gets there
-- (Own.noteEnd). Where they are is what the game shows, not their marks: the
-- last step with quest progress (anchorStep, read with every mark gone).
-- Before it, their own check-offs, skips and kept `when` steps stay, so a
-- step skipped long ago (its quests never taken, still open to take) does
-- not become the guide's start and send it back there (#1764); one of them
-- comes back from the step list (Engine.Goto opens a skipped step). At that
-- step and after, everything goes, as before. With the quest log not read
-- yet, nothing is kept.
function Engine.ResetProgress()
	if not guide then return end
	refreshPlayer()
	local state = ns.CharState()
	local id = guide.id
	local held = { manual = state.manual[id], skipped = state.skipped[id], when = state.when[id], whenPassed = state.whenPassed[id] }
	state.manual[id] = nil
	state.skipped[id] = nil
	state.when[id] = nil
	state.whenPassed[id] = nil
	if type(state.skipStored) == "table" then state.skipStored[id] = nil end
	-- What an update passed or left behind (Own.passAdded), and the pick-ups a profession opened (Own.noteOpened), come back too.
	for _, f in ipairs({ "added", "gone", "behind", "passedBefore", "opened" }) do
		if type(state[f]) == "table" then state[f][id] = nil end
	end
	Own.goneGen = Own.goneGen + 1
	-- Keys are a step's number ("skipped", "when", "whenPassed") or "step:goal" ("manual",
	-- an optional goal's skip).
	local anchor = logReady and anchorStep(nil) or 0
	for field, t in pairs(held) do
		for k, v in pairs(type(t) == "table" and t or NONE) do
			local s = type(k) == "number" and k or tonumber(tostring(k):match("^(%d+)"))
			if s and s < anchor then
				local into = state[field][id] or {}
				state[field][id] = into
				into[k] = v
			end
		end
	end
	state.guideEnds[id] = nil
	state.guideDone[id], state.guideMarked[id] = nil, nil
	Own.endOpen[id], Own.lastOpen[id], Own.leftTold[id] = nil, nil, nil
	pin, pinDone, aim, passedUpTo, placing = nil, nil, nil, 0, GetTime() + PLACE_SECONDS
	for _, p in pairs(Own.sectionPlans) do
		p.memo = {}
		p.memoGen = nil
	end
	evaluate()
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

local function onUpdateEvent() requestUpdate() end

-- What guide g asks about that only a few guides do, worked out once: `buff` (a
-- `buff` goal or predicate), `equip` (an `equip` goal or `when equipped`),
-- `deposit` (a `deposit` goal), `indoors` (`when indoors`), on a step or a jump.
-- -> { kind = true, ... }
local ASKED_GOAL = { buff = "buff", equip = "equip", deposit = "deposit" }
local ASKED_WHEN = { buff = "buff", equipped = "equip", indoors = "indoors" }
Own.askedBy = setmetatable({}, { __mode = "k" })
function Own.asks(g)
	local asks = Own.askedBy[g]
	if asks then return asks end
	asks = {}
	for _, step in ipairs(g.steps) do
		for _, goal in ipairs(step.goals) do
			local kind = ASKED_GOAL[goal.t]
			if kind then asks[kind] = true end
		end
		for _, p in ipairs(step.when or NONE) do
			local kind = ASKED_WHEN[p.k]
			if kind then asks[kind] = true end
		end
		for _, k in ipairs(step.skipto or NONE) do
			local kind = k.when and ASKED_WHEN[k.when.k]
			if kind then asks[kind] = true end
		end
	end
	Own.askedBy[g] = asks
	return asks
end

-- Every name below is declared in Forever's API documentation; RegisterEvent
-- skips any a client build does not know.
for _, event in ipairs({
	"QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_LOG_UPDATE", "QUEST_WATCH_UPDATE",
	"PLAYER_ENTERING_WORLD", "PLAYER_MONEY", -- the bags: Own.bagsChanged
	-- level (a point inside a level: `level 12.5`)
	"PLAYER_XP_UPDATE",
	-- skill / craft
	"SKILL_LINES_CHANGED", "CHAT_MSG_SKILL", "TRADE_SKILL_SHOW", "TRADE_SKILL_LIST_UPDATE",
	-- learn
	"LEARNED_SPELL_IN_SKILL_LINE", "SPELLS_CHANGED", "NEW_RECIPE_LEARNED",
	-- rep
	"UPDATE_FACTION", "CHAT_MSG_COMBAT_FACTION_CHANGE",
	-- explore
	"MAP_EXPLORATION_UPDATED",
	-- achieve (and Legacy Challenges)
	"ACHIEVEMENT_EARNED", "CRITERIA_UPDATE", "CRITERIA_EARNED",
}) do
	ns.RegisterEvent(event, onUpdateEvent)
end
-- Events only a few guides ask about: an update only while a tab's guide does.
local function askedUpdate(kind)
	for i = 1, #tabs do
		local g = tabs[i].guide
		if g and Own.asks(g)[kind] then return requestUpdate() end
	end
end
-- The player's auras (`buff` goals, `when buff`): the player's alone (a
-- fight sends every nameplate's).
ns.RegisterEvent("UNIT_AURA", function(_, unit)
	if unit == "player" then askedUpdate("buff") end
end, "player")
-- `equip` goals and `when equipped`; `deposit` goals; `when indoors`.
ns.RegisterEvent("PLAYER_EQUIPMENT_CHANGED", function() askedUpdate("equip") end)
ns.RegisterEvent("PLAYERBANKSLOTS_CHANGED", function() askedUpdate("deposit") end)
for _, event in ipairs({ "ZONE_CHANGED_INDOORS", "MINIMAP_UPDATE_ZOOM" }) do
	ns.RegisterEvent(event, function() askedUpdate("indoors") end)
end
-- The quest database says which quest collects count the bags (Own.bagCollect).
ns.On("QUESTDB_LOADED", onUpdateEvent)
-- The Hearthstone's cooldown started, ended or the bind moved (QoL/Hearth.lua).
ns.On("QOL_HEARTH_CHANGED", onUpdateEvent)
ns.On("TIMED_PULL", onUpdateEvent) -- a timed hand-in pulled forward or let go (Own.timedAim)

-- New gear verdicts (equipment, spec, level, item data): `when upgrade`.
-- One for the bags is weighed through Own.bagsChanged (the verdicts read
-- them only once a guide asked for one: Own.upgradeAsked).
ns.On("GEAR_UPDATED", function(what)
	if what ~= "bags" or Own.upgradeAsked then requestUpdate() end
end)

-- Party progress (Quests/Party.lua): the group's wait holds the live step,
-- its turn-ins and the arrow (Own.partyHold, Own.partyAim).
ns.On("PARTY_PROGRESS", onUpdateEvent)

-- A new answer for every group quest (`when group`, Own.groupAnswer),
-- deathskips turned on or off (`die` goals, Own.deathskips), and grey quests
-- skipped or not (greyNeed): the route on screen follows at once. A new
-- answer for every dungeon (behavior.dungeons, Own.dungeonAnswer; a profile
-- switch changes every setting) counts the step numbers afresh too.
ns.On("SETTING_CHANGED", function(path)
	if path == "behavior.dungeons" or path == "behavior" or path == nil or path == "" then
		Own.dungeonGen = Own.dungeonGen + 1
		requestUpdate()
	end
	-- Turned off, every quest the catch-up left out is back at once (the guide
	-- window's "Turn off" under "left out here", Engine.LeftOutHere).
	if path == "behavior.skipGrey" and not ns.Get("behavior.skipGrey") then Own.leftOut, Own.leftOutWhy = {}, {} end
	if path == "behavior.groupQuests" or path == "behavior.deathskips" or path == "behavior.skipGrey" then requestUpdate() end
end)

-- A quest that left the log while the window asks (Engine.LostQuestion) is
-- answered once the player picks Always go back for it or Always skip it.
ns.On("SETTING_CHANGED", function(path, answer)
	if path ~= "behavior.lostQuests" or (answer ~= "back" and answer ~= "skip") then return end
	local q = Engine.LostQuestion()
	while q do
		Engine.AnswerLost(q, answer)
		local nq = Engine.LostQuestion()
		if nq == q then break end
		q = nq
	end
end)

-- An item or spell going on cooldown: `when cooldown` (Own.onCooldown), once a
-- guide has asked, since SPELL_UPDATE_COOLDOWN comes with every cast.
for _, event in ipairs({ "BAG_UPDATE_COOLDOWN", "SPELL_UPDATE_COOLDOWN" }) do
	ns.RegisterEvent(event, function() if Own.cooldownAsked then requestUpdate() end end)
end

-- Where the player is changed enough to re-pick candidates: a zone change or
-- landing (control comes back after a flight); and a level-up, past which a
-- class trainer may be outgrown (#2477) and a farm spot's mobs fit otherwise.
-- On a taxi the zones flown over re-pick nothing (nobody can act on a pick in
-- the air): landing does, for every tab. A subzone or indoor change on the
-- map of the last re-pick, within Own.CONTEXT_MOVED yards of where it was
-- made, re-picks nothing either: a doorway or a building's stairs send both
-- events with each step in or out (#5019). Either way the evaluation runs:
-- a goal that completes on entering a place still completes on the event.
-- While Polestar is hidden (#4841) nobody sees a pick either: a change that
-- would re-pick is owed instead (each candidate goal's route plans, every
-- tab), but the arrow's own goal while the arrow is kept (Nav.Idle false),
-- and showing Polestar ranks everything once, from where the player is then
-- (Own.onHidden). A step reached meanwhile still ranks its goals the first
-- time: that is the step, not a re-pick.
Own.CONTEXT_MOVED = 50
Own.contextAt = nil -- { map, c, x, y }: where the last zone change re-picked
Own.contextOwed = false
function Own.sameContext(event)
	if event ~= "ZONE_CHANGED" and event ~= "ZONE_CHANGED_INDOORS" then return false end
	local at, C = Own.contextAt, Compat()
	if not at or C.GetPlayerMapPosition() ~= at.map then return false end
	local c, x, y = C.GetPlayerWorldPosition()
	return c ~= nil and c == at.c and ((x - at.x) ^ 2 + (y - at.y) ^ 2) ^ 0.5 < Own.CONTEXT_MOVED
end
-- The re-pick happens here and now: remember where (Own.sameContext).
function Own.contextHere()
	local C = Compat()
	local map = C.GetPlayerMapPosition()
	local c, x, y = C.GetPlayerWorldPosition()
	Own.contextAt = map and c and { map = map, c = c, x = x, y = y } or nil
end
function Own.onContextEvent(event)
	if not (event and event:find("^ZONE_CHANGED") and Compat().IsOnTaxi()) and not Own.sameContext(event) then
		if ns.Hidden() then
			Own.contextOwed = true
			local N = ns.Nav
			local wg = not (N and N.Idle and N.Idle()) and Own.waypointGoal()
			if wg then picks[wg] = nil end
		else
			contextGen = contextGen + 1
			Own.contextHere()
		end
	end
	requestUpdate()
end

-- The goal the active tab's waypoint (the arrow) leads to, or nil.
function Own.waypointGoal()
	local tab = tabs[activeIndex]
	local g = tab and tab.guide
	local step = g and waypoint and waypoint.stepIndex and g.steps[waypoint.stepIndex]
	return step and waypoint.goalIndex and step.goals[waypoint.goalIndex] or nil
end

-- Polestar shown again, or the arrow kept while hidden (POLESTAR_HIDDEN):
-- what was owed is ranked once, before the arrow's route measures anything
-- (the Engine hears it before Nav: its new pick, not the old one, is what
-- the walking router measures).
function Own.onHidden()
	if Own.contextOwed and not ns.Hidden() then
		Own.contextOwed = false
		contextGen = contextGen + 1
		Own.contextHere()
		if #tabs > 0 and ns.IsLoggedIn() then
			evaluate()
			return
		end
	elseif Own.contextOwed then
		local N = ns.Nav
		local wg = not (N and N.Idle and N.Idle()) and Own.waypointGoal()
		if wg then picks[wg] = nil end
	end
	requestUpdate()
end
ns.On("POLESTAR_HIDDEN", Own.onHidden)
for _, event in ipairs({ "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA", "PLAYER_CONTROL_GAINED", "PLAYER_LEVEL_UP" }) do
	ns.RegisterEvent(event, Own.onContextEvent)
end

-- Binding during the step completes `sethome nearest`, and a located
-- `sethome` when the innkeeper bound at is its inn's, in every tab. The
-- innkeeper is the open NPC, else the last NPC window closed within 2
-- minutes: the bind confirmation closes the innkeeper's window before the
-- game says the Hearthstone is bound, so the "npc" unit is gone by then
-- (every bind the Recorder saw, #1298), and the bind location's name alone
-- may not read as the goal's place.
ns.RegisterEvent("HEARTHSTONE_BOUND", function()
	if player then
		local npc = Compat().GetNpcID("npc") or openNpc
		if not npc and Own.closedNpc and GetTime() - Own.closedAt < 120 then npc = Own.closedNpc end
		for i = 1, #tabs do
			use(tabs[i])
			latch("sethome", npc)
		end
		useActive()
	end
	requestUpdate()
end)

-- The client fills the quest log after PLAYER_LOGIN; placing a tab waits for
-- the first QUEST_LOG_UPDATE (onUpdateEvent evaluates after it).
ns.RegisterEvent("QUEST_LOG_UPDATE", function() logReady = true end)

-- A quest leaving the log (abandoned, failed, or handed in) may be held
-- (Own.holdLost); taking it again ends that.
ns.RegisterEvent("QUEST_REMOVED", function(_, questID)
	if type(questID) ~= "number" then return end
	Own.removed[questID] = true
	-- Abandoned (not handed in) while the route still hands it in: a guide
	-- that hands it in without taking it offers it again (Own.retakeAsk, #3390).
	local P = ns.RoutePlan
	if not (turnedIn[questID] or questDone(questID)) and P and P.StillHandsIn and P.StillHandsIn(questID) then
		local st = ns.CharState()
		if type(st.heldLeft) ~= "table" then st.heldLeft = {} end
		st.heldLeft[questID] = true
	end
end)
ns.RegisterEvent("QUEST_ACCEPTED", function(_, a, b)
	local q = type(b) == "number" and b or a
	if type(q) ~= "number" then return end
	Own.removed[q], Own.wasFailed[q], Own.escortFailed[q] = nil, nil, nil
	-- The cast belongs to the previous attempt. Keep the player's own ticks.
	local cast = "item-cast:" .. q
	for _, marks in pairs(ns.CharState().manual) do
		for key, mark in pairs(marks) do
			if mark == cast then marks[key] = nil end
		end
	end
end)

ns.RegisterEvent("UNIT_QUEST_LOG_CHANGED", function(_, unit)
	if unit == "player" then requestUpdate() end
end)

ns.RegisterEvent("QUEST_TURNED_IN", function(_, questID)
	if questID then turnedIn[questID] = true end
	if questID and player then
		for i = 1, #tabs do
			use(tabs[i])
			Own.latchTurnin(questID)
		end
		useActive()
	end
	Own.clearMarks()
	requestUpdate()
end)

ns.RegisterEvent("UNIT_SPELLCAST_START", function(_, unit, cast, spellID)
	local C = Compat()
	if C.Readable(unit) ~= "player" then return end
	cast, spellID = C.Readable(cast), C.Readable(spellID)
	local items = cast and type(spellID) == "number" and Own.startFreshWindow("craft", spellID)
	Own.freshCast = items and { cast = cast, spell = spellID, items = items } or nil
end, "player")
function Own.cancelFreshCast(_, unit, cast)
	if Own.freshCast and Compat().Readable(unit) == "player" and Own.freshCast.cast == Compat().Readable(cast) then
		Own.freshCast = nil
	end
end
ns.RegisterEvent("UNIT_SPELLCAST_FAILED", Own.cancelFreshCast, "player")
ns.RegisterEvent("UNIT_SPELLCAST_INTERRUPTED", Own.cancelFreshCast, "player")

-- The player's own successful casts (Own.latchCast): the player's alone (a
-- fight sends every nameplate's).
ns.RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, cast, spellID)
	local C = Compat()
	spellID = C.Readable(spellID)
	if C.Readable(unit) ~= "player" or type(spellID) ~= "number" or not player then return end
	local fresh = Own.freshCast
	if fresh and fresh.cast == C.Readable(cast) and fresh.spell == spellID then
		Own.freshCast = nil
		Own.checkFreshWindow(fresh.items)
	end
	local hit = false
	for i = 1, #tabs do
		use(tabs[i])
		if Own.latchCast(spellID) then hit = true end
	end
	useActive()
	if hit then requestUpdate() end
end, "player")

ns.RegisterEvent("PLAYER_LEVEL_UP", function(_, level)
	if type(level) == "number" and level > levelSeen then levelSeen = level end
	Own.clearMarks()
	requestUpdate()
end)

-- kind: "talk" for gossip/quest frames, "train"/"vendor"/"taxi" for those
-- windows. A vendor or flight window is the service itself: it counts at
-- once, for the current step of every open tab (and as talking to that NPC).
-- A trainer window counts as talking to the trainer; its `train` goals wait
-- for a spell learned there (Own.trainerLearned). A gossip or quest window only opens
-- the chat, which proves nothing (#741: an NPC with nothing for the player):
-- a talk goal counts from what the player does in it (Own.talkAct), never
-- from the window opening.
local function onNpcFrame(kind)
	local npc = Compat().GetNpcID("npc")
	if npc ~= openNpc or kind ~= openKind then
		Own.freshNpc = npc and (kind == "talk" or kind == "vendor") and Own.startFreshWindow(kind, npc) or nil
		if kind == "vendor" then Own.noteMerchantGoods(Own.freshNpc) end
	end
	openNpc, openKind = npc, kind
	if player and kind ~= "talk" then
		for i = 1, #tabs do
			use(tabs[i])
			if npc then latch("talk", npc) end
			if kind ~= "train" then latch(kind, npc) end
		end
		useActive()
	end
	requestUpdate()
end
local function onTalkFrame() onNpcFrame("talk") end
for _, event in ipairs({ "GOSSIP_SHOW", "QUEST_DETAIL", "QUEST_GREETING", "QUEST_PROGRESS", "QUEST_COMPLETE" }) do
	ns.RegisterEvent(event, onTalkFrame)
end

-- The player's own act at the open NPC: a gossip option picked, a quest
-- accepted, completed or handed in there (the client's calls, post-hooked,
-- and the quest log's QUEST_ACCEPTED / QUEST_TURNED_IN). That is what checks
-- off the NPC's talk goals. Accepting closes the quest window before the
-- quest log says so: an act within 2 seconds of the NPC's window closing
-- still counts for that NPC. (No new main-chunk local: it is at Lua's 200.)
function Own.recentNpc()
	return openNpc or (Own.closedNpc and GetTime() - Own.closedAt < 2 and Own.closedNpc)
end

function Own.talkAct()
	local npc = Own.recentNpc()
	if not (npc and player) then return end
	local hit = false
	for i = 1, #tabs do
		use(tabs[i])
		hit = latch("talk", npc) or hit
	end
	useActive()
	if hit then requestUpdate() end
end

-- A spell learned while a trainer's window is open: that is training done
-- there (Fitz: a train goal ticks only on a learned spell, never on the
-- window opening). It checks off the step's `train` goals for that trainer
-- (latch: the NPC named, a candidate of the character's class, or a class
-- trainer for `train class`), and at a class trainer of the character's
-- class it is the visit `train class` remembers for the level
-- (Own.nothingToTrain).
function Own.trainerLearned()
	if openKind ~= "train" or not (openNpc and player) then return end
	refreshPlayer()
	if Engine.IsClassTrainer(openNpc) then ns.CharState().classTrainVisit = player.level or 1 end
	for i = 1, #tabs do
		use(tabs[i])
		latch("train", openNpc)
	end
	useActive()
	requestUpdate()
end

-- The open window of a class trainer of the character's class lists nothing
-- new the character can learn now (no "available" service, or only new ranks
-- of spells they know: a spellbook spell of that name, Compat.KnowsSpellNamed;
-- #3608, JAKEJ skips ranks on purpose): that is the visit `train class`
-- remembers for the level too (Own.nothingToTrain), so a training step never
-- holds the guide when there is nothing new (a Dwarf at 19 in Ironforge held
-- Loch Modan's step, 2026-11-09). With a new spell available it waits for the
-- spell learned, as before. Unknown without the client's trainer list, or
-- with its "available" filter off (the list then hides them). On TRAINER_SHOW
-- and TRAINER_UPDATE (the list after a purchase).
function Own.trainerChecked()
	if openKind ~= "train" or not (openNpc and player) or not Engine.IsClassTrainer(openNpc) then return end
	if not (GetNumTrainerServices and GetTrainerServiceInfo) then return end
	if GetTrainerServiceTypeFilter and not GetTrainerServiceTypeFilter("available") then return end
	local C = Compat()
	for i = 1, GetNumTrainerServices() or 0 do
		local name, kind = GetTrainerServiceInfo(i)
		if kind == "available" and not C.KnowsSpellNamed(C.Readable(name)) then return end
	end
	refreshPlayer()
	local s, level = ns.CharState(), player.level or 1
	if tonumber(s.classTrainVisit) == level then return end
	s.classTrainVisit = level
	requestUpdate()
end
if hooksecurefunc then
	for _, name in ipairs({ "SelectOption", "SelectOptionByIndex" }) do
		if C_GossipInfo and type(C_GossipInfo[name]) == "function" then hooksecurefunc(C_GossipInfo, name, function() Own.talkAct() end) end
	end
	for _, name in ipairs({ "SelectGossipOption", "AcceptQuest", "CompleteQuest", "GetQuestReward" }) do
		if type(_G[name]) == "function" then hooksecurefunc(name, function() Own.talkAct() end) end
	end
end
for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN" }) do
	ns.RegisterEvent(event, function() Own.talkAct() end)
end

-- Unavailable quests. A gossip, greeting or quest-detail window from an
-- `accept` goal's own giver (current step of any tab) that does not offer
-- its quest marks it unavailable when the data says why (its level not
-- reached, a prerequisite missing, its `parent` not in the log); one that
-- offers it clears the mark, and so does taking that parent. A
-- refusal the data does not explain is never a skip (Fitz, #741: a giver the
-- server lacks would take the quest and its later steps out of the guide):
-- the accept stays open, the arrow stays on the giver, and its line says
-- "Not offered by <giver>? Report it with /polestar" (Own.notListed, this
-- session, until the giver's window lists the quest or it is taken). From a
-- gossip window with a chat option (Compat.GossipHasChat) the line says to
-- try that option first: the quest can sit behind one, as Chief Engineer
-- Scooty does at Sovik (#1762); its detail window then clears the line, and
-- a page without one says "Report it" again. Nor is a refusal while the
-- missing prerequisite is in the log ready to hand in (Own.preReady): the
-- window shows before the hand-in that opens the quest (Regthar Deathgate,
-- Kolkar Leaders then Verog the Dervish, #998). Nor is the refusal of a
-- lead-in (Own.leadIn): it marks only the lead-in ("leadin"), so the guide
-- passes it and its hand-in and goes on to the quest it leads to, which
-- keeps the rule above. A detail window opened from
-- that giver's list or chat option, popped up by a turn-in at that giver
-- (the follow-up quest), or started by an item, says nothing about the
-- others.
Own.LIST_WINDOW = 30 -- seconds a list or a turn-in covers the detail windows opened from it
local listedAt = {} -- npc -> GetTime() of its last gossip/greeting list or turn-in
Own.notListed = {} -- questID -> { goal, chat }: the accept goal whose giver's window did not list it, chat: that window had a chat option

-- -> "level" | "pre" | nil, and for a child quest whose `parent` is not in
-- the log, that parent.
local function unavailableReason(goal)
	local lvl = tonumber(goal.minLevel)
	if lvl and (player.level or 1) < lvl then return "level" end
	local parent = tonumber(goal.parent)
	if parent and not Compat().IsOnQuest(parent) then return "pre", parent end
	if missingPre(goal) then return "pre" end
	return nil
end

-- Whether the prerequisites accept `goal` lacks are in the log, ready to hand
-- in: every missing one of `preAll`, and one of `pre` when none is done.
function Own.preReady(goal)
	local C = Compat()
	if type(goal.preAll) == "table" then
		for _, q in ipairs(goal.preAll) do
			if not questDone(q) and not C.IsQuestReadyForTurnIn(q) then return false end
		end
	end
	if type(goal.pre) == "table" and #goal.pre > 0 then
		for _, q in ipairs(goal.pre) do
			if questDone(q) or C.IsQuestReadyForTurnIn(q) then return true end
		end
		return false
	end
	return true
end

-- A level-up or a turn-in (either can unlock a quest) clears the marks, so
-- the giver's next window decides afresh. A mark whose accept is in a step a
-- tab has moved past is cleared only when the data says the quest has just
-- opened: its level reached and prerequisites done (the guide goes back to
-- it, as for #70). A mark still gated stays, its reason brought up to date
-- (a level reached, a prerequisite still missing); so does a lead-in's: the
-- data never says its giver offers it now (the giver's window listing it
-- does, Own.listed).
function Own.clearMarks()
	if not player then
		wipe(unavailable)
		return
	end
	refreshPlayer() -- the new level: UnitLevel can lag PLAYER_LEVEL_UP
	local passed = {}
	for i = 1, #tabs do
		use(tabs[i])
		if guide then
			local stepOf = layoutOf(guide).stepOf
			for q, u in pairs(unavailable) do
				local s = stepOf[u.accept]
				if s and s <= passedUpTo and u.reason ~= "closed" then passed[q] = true end
			end
		end
	end
	useActive()
	for q, u in pairs(unavailable) do
		local now, parent
		if passed[q] then
			if u.reason == "leadin" then
				now = "leadin"
			else
				now, parent = unavailableReason(u.accept)
			end
		end
		if now then
			u.reason, u.pre = now, parent
		else
			unavailable[q] = nil
		end
	end
end

function Own.listed(q)
	unavailable[q] = nil
	Own.notListed[q] = nil
end

-- Accept `goal` as a lead-in of the loaded guide: one of its `closedBy` (the
-- quest a breadcrumb leads to, in Forever's data) is a quest this guide
-- takes too, with an accept that applies to the character, and no accept
-- here needs it (layoutOf's `needs`). Its giver's refusal costs nothing but
-- the lead-in: that quest's own giver gives it without (#2475: players'
-- recordings, Tabetha offered Tiara of the Deep to 14 people who never had
-- Anastasia Hartwell's Tabetha's Task). -> the quest it leads to, or nil
function Own.leadIn(goal)
	if type(goal.closedBy) ~= "table" then return nil end
	local l = layoutOf(guide)
	if l.needs[goal.quest] then return nil end
	for _, by in ipairs(goal.closedBy) do
		for _, a in ipairs(by ~= goal.quest and l.accepts[by] or NONE) do
			if goalApplies(a.goal) then return by end
		end
	end
	return nil
end

local function checkOffers(source, startItem)
	if not player then return end
	local C = Compat()
	local npc = C.GetNpcID("npc")
	if not npc then return end
	if source == "detail" then
		if startItem and startItem ~= 0 then return end
		local t = listedAt[npc]
		if t and GetTime() - t < Own.LIST_WINDOW then
			local list = C.GetOfferedQuests("detail")
			if list and list[1] then
				Own.listed(list[1])
				Own.offered[list[1]] = true
			end
			return
		end
	else
		listedAt[npc] = GetTime()
	end
	local list = C.GetOfferedQuests(source)
	if not list then return end
	local offered, chat = {}, nil
	for i = 1, #list do
		offered[list[i]] = true
		Own.listed(list[i])
		Own.offered[list[i]] = true
	end
	-- The window lists a quest just accepted as active a moment before the
	-- quest log has it (#127): taken, not refused.
	local active = source ~= "detail" and C.GetActiveQuests(source) or nil
	for i = 1, active and #active or 0 do
		offered[active[i]] = true
		Own.listed(active[i])
	end
	for i = 1, #tabs do
		use(tabs[i])
		if guide and current then
			for _, goal in ipairs(guide.steps[current].goals) do
				local q = goal.quest
				if goal.t == "accept" and q and (goal.npc == npc or goal.object == npc) and goalApplies(goal)
					and not offered[q] and not C.IsOnQuest(q) and not questDone(q) and not unavailable[q] then
					local why, parent = unavailableReason(goal)
					-- Offered once its prerequisite is handed in: no mark, nothing to report.
					local waits = why == "pre" and not parent and Own.preReady(goal)
					if why and not waits then
						unavailable[q] = { reason = why, accept = goal, pre = parent }
					elseif not why then
						if chat == nil then chat = source == "gossip" and C.GossipHasChat() or false end
						-- A lead-in passes, unless the quest may sit behind the chat option.
						local by = not chat and Own.leadIn(goal)
						if by then
							unavailable[q] = { reason = "leadin", accept = goal, by = by }
						else
							Own.notListed[q] = { goal = goal, chat = chat }
						end
					end
				end
			end
		end
	end
	useActive()
end

ns.RegisterEvent("GOSSIP_SHOW", function() checkOffers("gossip") end)
ns.RegisterEvent("QUEST_GREETING", function() checkOffers("greeting") end)
ns.RegisterEvent("QUEST_DETAIL", function(_, startItem) checkOffers("detail", startItem) end)
ns.RegisterEvent("QUEST_ACCEPTED", function(_, q)
	if type(q) == "number" then Own.listed(q) end
end)
-- A direct hand-in can open on its progress or reward page without an offer
-- list or detail page first. That quest is available despite stale level
-- data; this single window says nothing about the giver's other quests.
for _, event in ipairs({ "QUEST_PROGRESS", "QUEST_COMPLETE" }) do
	ns.RegisterEvent(event, function()
		local list = Compat().GetOfferedQuests("detail") -- GetQuestID of the open page
		if list and list[1] then
			Own.listed(list[1])
			Own.offered[list[1]] = true
		end
	end)
end
for _, event in ipairs({ "QUEST_COMPLETE", "QUEST_TURNED_IN" }) do
	ns.RegisterEvent(event, function()
		local npc = Compat().GetNpcID("npc")
		if npc then listedAt[npc] = GetTime() end
	end)
end

ns.RegisterEvent("PLAYER_LOGOUT", function() sync() end)

ns.RegisterEvent("TRAINER_SHOW", function()
	onNpcFrame("train")
	noteClassTrainer(openNpc)
	Own.trainerChecked()
end)
ns.RegisterEvent("TRAINER_UPDATE", function() Own.trainerChecked() end)
ns.RegisterEvent("LEARNED_SPELL_IN_SKILL_LINE", function() Own.trainerLearned() end)
ns.RegisterEvent("MERCHANT_SHOW", function() onNpcFrame("vendor") end)
ns.RegisterEvent("MERCHANT_UPDATE", function()
	if openKind == "vendor" then Own.noteMerchantGoods(Own.freshNpc) end
end)

-- The NPC whose window just closed, for an act the client reports after it
-- (Own.talkAct).
local function onNpcFrameClosed()
	-- The count may already be visible even if BAG_UPDATE_DELAYED trails the
	-- close event. A purchase or gift can reach the bags after it, so the
	-- opening count stays for the 2 seconds Own.recentNpc covers.
	if openNpc then
		if openKind == "vendor" then Own.noteMerchantGoods(Own.freshNpc) end
		Own.checkFreshWindow(Own.freshNpc)
	end
	if openNpc then Own.closedNpc, Own.closedAt = openNpc, GetTime() end
	openNpc, openKind = nil, nil
end
ns.RegisterEvent("GOSSIP_CLOSED", onNpcFrameClosed)
ns.RegisterEvent("QUEST_FINISHED", onNpcFrameClosed)
ns.RegisterEvent("TRAINER_CLOSED", onNpcFrameClosed)
ns.RegisterEvent("MERCHANT_CLOSED", onNpcFrameClosed)
ns.RegisterEvent("TAXIMAP_CLOSED", onNpcFrameClosed)

-- The loot window counts from LOOT_READY: fast loot (QoL Toggles) takes the
-- slots there, before LOOT_OPENED. The looted items can reach the bags after
-- LOOT_CLOSED, so like an NPC's window it still counts for 2 seconds; a window
-- opened in that time keeps the earlier count.
function Own.recentLoot()
	return Own.lootOpen or (Own.lootClosedAt and GetTime() - Own.lootClosedAt < 2)
end
function Own.onLootOpen()
	if not (Own.freshLoot and Own.recentLoot()) then Own.freshLoot = Own.startFreshWindow("loot") end
	Own.lootOpen = true
end
ns.RegisterEvent("LOOT_READY", Own.onLootOpen)
ns.RegisterEvent("LOOT_OPENED", Own.onLootOpen)
ns.RegisterEvent("LOOT_CLOSED", function()
	Own.checkFreshWindow(Own.freshLoot)
	Own.lootOpen, Own.lootClosedAt = false, GetTime()
end)
ns.RegisterEvent("BAG_UPDATE_DELAYED", function()
	if openKind == "vendor" then Own.noteMerchantGoods(Own.freshNpc) end
	if Own.recentNpc() then Own.checkFreshWindow(Own.freshNpc) else Own.freshNpc = nil end
	if Own.recentLoot() then Own.checkFreshWindow(Own.freshLoot) else Own.freshLoot = nil end
	if Own.freshCast then Own.checkFreshWindow(Own.freshCast.items, true) end
end)

ns.RegisterEvent("TAXIMAP_OPENED", function()
	local C = Compat()
	local node = C.GetCurrentTaxiNode()
	if not node then
		local zone, sub = C.GetZoneText()
		node = sub or zone
	end
	if node then fpTable()[node] = true end
	onNpcFrame("taxi")
end)

-- "direct": a `turnin ... direct` goal not done yet, whose quest its giver
-- lists among the quests it offers rather than the ones in the log, so
-- Automation picks it from there. A done one is not wanted: the giver of a
-- repeatable keeps offering it, and a second visit must not hand in again.
function Own.matchesVerb(goal, verb)
	if verb == "direct" then return goal.t == "turnin" and goal.direct == true end
	return goal.t == verb
end

-- True when an applicable `verb` goal ("accept"/"turnin"/"direct") for questID
-- sits in the live step (or the next `span` applicable steps after it, 0 by
-- default) of any open tab. Automation's gate (Fitz): it acts on the live
-- step, never on a step the player is only looking at (Prev/Next/Goto);
-- ahead of it only a While-you're-here hand-in (Own.hereWants) and an
-- accept of the next steps at the NPC the player talks to (Own.aheadWants).
function Own.wantsFrom(from, verb, questID, span)
	local left = span + 1
	local steps = guide.steps
	for s = from, #steps do
		local step = steps[s]
		if stepApplies(step) then
			-- A group quest or dungeon the player has not answered for yet is not taken or handed in for
			-- them; nor is a quest handed in while the group waits on a member (Party.HoldsQuest).
			local waits = Own.groupPending(step)
			if Own.dungeonPending(step) then waits = questID end
			for g, goal in ipairs(step.goals) do
				if Own.matchesVerb(goal, verb) and goal.quest == questID and questID ~= waits and goalApplies(goal)
					and not Own.questSkipped(questID)
					and not (verb == "direct" and (goalDone(s, g, goal) or unavailableFor(goal)))
					and not (verb == "accept" and goal.either and goalDone(s, g, goal))
					and not (verb ~= "accept" and ns.Party and ns.Party.HoldsQuest(questID)) then
					return true
				end
			end
			left = left - 1
			if left == 0 then break end
		end
	end
	return false
end

function Own.wantsLoaded(verb, questID, span)
	return guide ~= nil and computed ~= nil and Own.wantsFrom(computed, verb, questID, span)
end

-- Whether a step of an open tab's guide hands quest q in for the character
-- (any step, one the live step passed too), not skipped there.
function Own.openGuidesHandIn(q)
	local was = loaded
	local found = false
	for i = 1, #tabs do
		use(tabs[i])
		for _, t in ipairs(guide and layoutOf(guide).turnins[q] or NONE) do
			if stepApplies(t.step) and not isSkipped(t.s) and goalApplies(t.goal) then
				found = true
				break
			end
		end
		if found then break end
	end
	use(was or tabs[activeIndex])
	return found
end

-- "turnin": a While-you're-here hand-in line up for questID in the active
-- tab (#1408): the guide shows it to be handed in now, so Automation hands
-- it in as it would the live step's, with the same rules (a group quest not
-- answered for, a quest the group waits on or one the player left out is
-- not handed in); a direct hand-in's line too (Own.hereDirect, #2561), from
-- its giver's offers. A stranded hand-in's line (Own.hereStranded) only for
-- a quest an open guide hands in (#2918): "Auto turn-in" hands in the guide's
-- quests, and one no open guide has is the player's to hand in.
-- "take": a pick-up line up for questID whose NPC's window is open, so
-- auto-accept takes it however far on the route takes it (a later guide's
-- too, Own.hereNext). Other accepts ahead: Own.aheadWants.
function Own.hereWants(questID, kind)
	if Own.hereHeld or guide == nil or Own.hereGuide ~= guide or Own.questSkipped(questID)
		or (ns.Party and ns.Party.HoldsQuest(questID)) then return false end
	local npc = kind == "take" and Compat().GetNpcID("npc")
	if kind == "take" and not npc then return false end
	for i = 1, Own.hereOnN do
		local e = Own.hereOn[i]
		local goal = e.goal
		if e.kind == kind and goal.quest == questID
			and (e.s == Own.NEXT_STEP or e.s == Own.DUNGEON_STEP or e.s < 1 and Own.openGuidesHandIn(questID)
				or e.s >= 1 and Own.groupPending(guide.steps[e.s]) ~= questID and not Own.dungeonPending(guide.steps[e.s]))
			and (kind ~= "take" or goal.npc == npc or goal.object == npc) then return true end
	end
	return false
end

function Engine.WantsQuest(verb, questID, span)
	if not questID then return false end
	if not player then refreshPlayer() end
	-- The live step after what just happened: a hand-in that finished the step
	-- whose next one takes the follow-up the game offers at once.
	if scheduled then flush() end
	local found = false
	for i = 1, #tabs do
		use(tabs[i])
		if Own.wantsLoaded(verb, questID, span or 0) then
			found = true
			break
		end
	end
	useActive()
	if not found and (verb == "turnin" or verb == "direct") then found = Own.hereWants(questID, "turnin") end
	if not found and verb == "accept" then found = Own.aheadWants(questID) or Own.hereWants(questID, "take") or Own.retakeWants(questID) end
	return found
end

-- Why auto-accept leaves quest q, offered by the NPC whose window is open
-- (Automation's debug log): nil when Engine.WantsQuest("accept", q) holds.
-- The live step's own accepts aside, Own.aheadWants' reason.
function Engine.AcceptRefusal(questID)
	if not questID or questID == 0 then return "no quest id" end
	if Engine.WantsQuest("accept", questID) then return nil end
	local _, why = Own.aheadWants(questID)
	return why or "not wanted"
end

-- The later guide auto-accept takes quest q for, at the NPC whose window is
-- open (Own.laterWants, or a later guide's While-you're-here pick-up line),
-- and the quest's title: Automation says so in chat. nil when a loaded guide
-- takes q (no word: as before) or nothing wants it. Asked before the accept.
function Engine.LaterAcceptGuide(questID)
	if not questID or questID == 0 or guide == nil then return nil end
	if not player then refreshPlayer() end
	if scheduled then flush() end
	local loaded = false
	for i = 1, #tabs do
		use(tabs[i])
		if Own.wantsLoaded("accept", questID, 0) then
			loaded = true
			break
		end
	end
	useActive()
	if loaded then return nil end
	local ok, _, g, goal = Own.aheadWants(questID)
	if ok then return g, goal and questTitle(goal) end
	if not Own.hereWants(questID, "take") then return nil end
	for i = 1, Own.hereOnN do
		local e = Own.hereOn[i]
		if e.s == Own.NEXT_STEP and e.goal.quest == questID then return e.later, questTitle(e.goal) end
	end
	return nil
end

-- Whether the loaded guide takes quest q as an escort (a goal of it with
-- the compiled `escort`: its accept or the escort's own line, Zimmix's Great
-- Escape). Automation leaves such an accept to a player in a group (#2708).
function Engine.EscortQuest(questID)
	if not (guide and questID) then return false end
	for _, step in ipairs(guide.steps) do
		for _, goal in ipairs(step.goals) do
			if goal.quest == questID and goal.escort then return true end
		end
	end
	return false
end

-- Saved tabs of leveling guides an update reworked (Own.reworked), by guide
-- id, each with its title as the player knew it (Own.titleThen): the quest
-- log decides where they go (Own.followReworked).
Own.reworkedTabs = {}

-- Guide g's title as the character's save knew it: an earlier release's
-- (Core/LegacySteps.lua `titles`, by the version of the guides the save was
-- made with, CharState().shapeVersions), else today's. Read before
-- checkShape stamps the new version. (#3440: 0.4.1.1 -> 0.4.2, the line for
-- a moved Silithus, Felwood, Winterspring & the Plaguelands tab named it
-- Silithus, its new title.)
function Own.titleThen(g)
	local s = ns.CharState()
	local v = type(s.shapeVersions) == "table" and s.shapeVersions[g.id]
	local L = v and Own.legacy()
	local t = L and L[g.id] and L[g.id].titles
	return type(t) == "table" and type(t[v]) == "string" and t[v] or g.title
end

-- A saved tab coming back: at the step the player was looking at (a pack
-- update carries it to the step's new place first).
local function restoredTab(g)
	if (g.category == nil or g.category == "Leveling") and Own.reworked(g) then Own.reworkedTabs[g.id] = Own.titleThen(g) end
	Own.withFeeders(g.id)
	g = Guides.Get(g.id) or g
	checkShape(g)
	local pins = ns.CharState().pins
	local p = type(pins) == "table" and pins[g.id]
	return { guide = g, passedUpTo = 0, autoChain = true, sawIncomplete = false, placing = GetTime() + PLACE_SECONDS,
		pin = type(p) == "table" and tonumber(p.step) or nil, pinDone = type(p) == "table" and p.done or nil }
end

-- Once the quest log is in (the client fills it after PLAYER_LOGIN), a tab
-- whose guide an update reworked moves to the leveling guide that has the
-- quests of the log now (Guides.FollowLog), unless that one is open already:
-- a 0.3.4 character at Sun Rock Retreat in Stonetalon Mountains &
-- Ashenvale found the same tab holding Ashenvale & Silverpine Forest, and
-- its Sun Rock quests in The Barrens & Stonetalon Mountains (#1328). The
-- chat says where it went, naming the tab as the player knew it. Moved or
-- not, the tab opens where the log puts the player (Own.logPlaced).
function Own.followReworked()
	local moved = {}
	for id, title in pairs(Own.reworkedTabs) do
		local i = tabIndexOf(id)
		local to = i and Guides.FollowLog(id)
		local g = to and not tabIndexOf(to) and Guides.Get(to)
		if g then
			moved[#moved + 1] = { title = title, to = g, active = i == activeIndex }
			tabs[i] = restoredTab(g)
			Own.logPlaced[g.id] = true
		elseif i then
			Own.logPlaced[id] = true
		end
	end
	Own.reworkedTabs = {}
	if #moved == 0 then return end
	tabsDirty = true
	useActive()
	persist()
	for _, m in ipairs(moved) do
		ns.Print(L["%s changed in this update and holds other quests now. Its tab moved to %s, which has the quests in your log."]:format(m.title, m.to.title))
		if m.active then ns.Fire("GUIDE_CHANGED", m.to.id) end
	end
	evaluate()
end

-- Guides of the tabs an update reworked (Own.followReworked: the guide a tab
-- moved to, or the reworked one it stayed on), until their first placement
-- with the quest log in.
Own.logPlaced = {}

-- The loaded guide opened in a tab an update reworked (Own.logPlaced): the
-- quests of the log came with the tab's old guide, so the last of its steps
-- with their progress (`anchor`, anchorStep), or with none the first with
-- work of one of them (a kill, collect, use...; not a hand-in), is the
-- player's place, and its steps before that are the update's, noted as
-- added (CharState().added) to pass behind the player as an update's new
-- steps do (Own.passAdded). (#3440: 0.4.1.1 -> 0.4.2, a Horde character
-- mid-Azshara opened Western Plaguelands, Azshara & Felwood at its first
-- step, in Western Plaguelands.) -> the guide's added note, or nil with no
-- place.
function Own.noteMovedBehind(anchor)
	if anchor == 0 then
		local C = Compat()
		for s, step in ipairs(guide.steps) do
			if anchor == 0 and stepApplies(step) then
				for _, goal in ipairs(step.goals) do
					if goal.t ~= "accept" and goal.t ~= "turnin" and isQuestGoal(goal) and goalApplies(goal) and C.IsOnQuest(goal.quest) then
						anchor = s
						break
					end
				end
			end
		end
	end
	if anchor <= 1 then return nil end
	local s = ns.CharState()
	if type(s.added) ~= "table" then s.added = {} end
	local mine = s.added[guide.id] or {}
	local keys = Own.stepKeys(guide)
	for j = 1, anchor - 1 do
		if not guide.steps[j].feeder then
			mine[keys[j]] = true
			local bk = Own.baseKey(guide, j)
			if bk then mine[bk] = true end
		end
	end
	-- Its feeder steps before the place count as added too (Own.feederAdded).
	if type(mine.savedKeys) ~= "table" then mine.savedKeys = {} end
	s.added[guide.id] = mine
	return mine
end

-- The saved tabs came back before the quest log could be read: once it is,
-- each gets its steps planned (Own.withFeeders) and is placed afresh from the
-- log, as at login; its saved view follows its step, and checkShape carries
-- its saved check-offs and skips over.
function Own.feedTabs()
	sync()
	local changed = false
	for _, t in ipairs(tabs) do
		local id = t.guide.id
		if not Own.feedTried[id] then
			Own.withFeeders(id)
			local g2 = Guides.Get(id)
			if g2 and g2 ~= t.guide and g2.fromBase then
				t.guide = g2
				t.current, t.computed, t.lastSig, t.passedUpTo = nil, nil, nil, 0
				t.pin = t.pin and g2.fromBase[t.pin] or nil
				t.placing = GetTime() + PLACE_SECONDS
				changed = true
			end
		end
	end
	if not changed then return end
	loaded = nil
	useActive()
	tabsDirty = true
	persist()
	announceActive()
	evaluate()
end

-- Plan guide `id`'s steps again (Own.withFeeders) and give its tab the new
-- plan, its place found afresh from the quest log and its view following its
-- step: after an update passed steps behind the player, a quest ahead that
-- needed one of them gets it back on the way, or drops out (Own.goneSource).
function Own.replan(id)
	if not (ns.IsLoggedIn() and Guides.Get(id)) then return end
	Own.withFeeders(id, true)
	local g2 = Guides.Get(id)
	sync()
	local changed = false
	for _, t in ipairs(tabs) do
		if t.guide.id == id and g2 ~= t.guide then
			local map = Own.matchSteps(Own.stepKeys(t.guide), Own.stepKeys(g2))
			t.pin = t.pin and map[t.pin] or nil
			t.guide = g2
			t.current, t.computed, t.lastSig, t.passedUpTo = nil, nil, nil, 0
			t.placing = GetTime() + PLACE_SECONDS
			changed = true
		end
	end
	if not changed then return end
	loaded = nil
	useActive()
	tabsDirty = true
	persist()
	announceActive()
	evaluate()
end

-- Guide `id` takes `steps` in place and for the session (Polestar.API.
-- ReplaceSteps, Core/API.lua; the registry's part is Guides.ReplaceSteps).
-- The player's done steps stay: those before the live step that the new
-- list does not carry on keep their place in front of it (Own.stepsKept);
-- the rest of the guide is the new list. Check-offs, skips, kept `when`
-- outcomes and the saved view go with their steps by their goals (Own.remap
-- with the old steps' goals: kept in order, moved whole, or a changed step by
-- its quest goals), never by number; a step left out takes its own with it.
-- Its tab keeps its place: the live step is found again from that state, not
-- placed afresh from the quest log (a tab still being placed goes on being
-- placed), and the view follows its step. GUIDE_CHANGED(id) once while that
-- tab is the active one. A guide in no tab is all the new list, its saved
-- state carried the same way. -> true | false, reason
function Engine.ReplaceSteps(id, steps)
	local old = Guides.Get(id)
	if not old then return false, "unknown guide" end
	-- The player's place as it is now (a quest just handed in moves it), in its tab whether shown or not.
	local i = tabIndexOf(id)
	if i then
		evaluate(tabs[i])
		i = tabIndexOf(id)
	end
	local g, err = Guides.ReplaceSteps(id, steps)
	if not g then return false, err end
	local from = i and tabs[i].guide or old
	local s, keep, map = ns.CharState(), NONE, {}
	-- The save's step numbers are `from`'s while its shape is (an open tab's
	-- always: persist stamps it); else checkShape maps them later from the
	-- save's step keys, as after a pack update.
	local mapped = type(rawget(from, "steps")) == "table" and type(s.shapes) == "table" and s.shapes[id] == shapeOf(from)
	if i or mapped then keep, map = Own.stepsKept(from, i and (tabs[i].computed or #from.steps + 1) or 1, g) end
	if #keep > 0 then
		local all, g2 = {}, {}
		for _, step in ipairs(keep) do all[#all + 1] = step end
		for _, step in ipairs(g.steps) do all[#all + 1] = step end
		for k, v in pairs(g) do g2[k] = v end
		g2.steps = all
		Guides.Replace(id, g2)
		g = g2
	end
	if mapped then
		Own.remap(id, map, Own.stepKeys(from), g, Own.stepParts(from))
		s.shapes[id] = nil
		checkShape(g) -- stamps the new shape: nothing left to map
	end
	Own.passedNow[id], Own.skipQueue[id], Own.endOpen[id], Own.lastOpen[id], Own.leftTold[id] = nil, nil, nil, nil, nil
	if not i then return true end
	local t = tabs[i]
	if mapped then
		local p = type(s.pins) == "table" and s.pins[id]
		t.pin, t.pinDone = type(p) == "table" and tonumber(p.step) or nil, type(p) == "table" and p.done or nil
	else
		t.pin = t.pin and map[t.pin] or nil
	end
	t.guide, t.computed, t.lastSig, t.passedUpTo, t.aim = g, nil, nil, 0, nil
	t.current = t.current and map[t.current] or nil
	loaded = nil
	useActive()
	tabsDirty = true
	persist()
	if i == activeIndex then ns.Fire("GUIDE_CHANGED", id) end
	evaluate()
	return true
end

ns.RegisterEvent("QUEST_LOG_UPDATE", function()
	if not ns.IsLoggedIn() then return end
	logReady = true
	if next(Own.reworkedTabs) ~= nil then Own.followReworked() end
	if not Own.feedSwept then
		Own.feedSwept = true
		Own.feedTabs()
		-- The saved tabs are mapped (checkShape at login): the earlier
		-- releases' steps go (Own.legacy).
		Own.legacyDrop()
	end
end)

local function byPlace(list)
	for i, a in ipairs(list) do a.order = i end
	table.sort(list, function(x, y)
		if x.at ~= y.at then return x.at < y.at end
		return x.order < y.order
	end)
	return list
end

-- Reopen the saved tabs (registered and shown guides only, no duplicates, at
-- most MAX_TABS); a guide that was absent returns to its old place, and the
-- tabs of guides still absent stay saved. With none open, one tab with
-- Guides.Suggest(), except at the level cap: a level 60 who closed every
-- guide chooses for themselves (#3395: Silithus opened after an update). A
-- fresh start at the bottom of a level bracket whose guide is one of a route
-- choice also offers that choice (the suggested route stays loaded meanwhile).
ns.OnLogin(function()
	fpTable()
	refreshPlayer()
	local s = ns.CharState()
	-- The closed tabs, before anything is saved, so their pins stay.
	for _, c in ipairs(type(s.closedTabs) == "table" and s.closedTabs or {}) do
		local closed = Own.closed
		if type(c) == "table" and type(c.id) == "string" and #closed < Own.MAX_CLOSED and not Own.closedEntry(c.id) then
			closed[#closed + 1] = { id = c.id, at = tonumber(c.at) }
		end
	end
	local ids, seen, back = {}, {}, {}
	local function add(id)
		if type(id) == "string" and not seen[id] and #ids < MAX_TABS and Guides.Get(id) then
			ids[#ids + 1] = id
			seen[id] = true
		end
	end
	local list = type(s.tabs) == "table" and s.tabs or {}
	local absentAt = type(s.absentAt) == "table" and s.absentAt or {}
	for i = 1, MAX_TABS * 2 do
		local id = list[i]
		-- A guide a cutover retired: its successor in its place (Guides.Successor).
		local successor = type(id) == "string" and not Guides.Get(id) and Guides.Successor(id)
		if successor then id = successor end
		if type(id) == "string" and not seen[id] then
			local at = tonumber(absentAt[id])
			if not Guides.Get(id) then
				seen[id] = true
				rememberAbsent(id, at or i)
			elseif at then
				seen[id] = true
				back[#back + 1] = { id = id, at = at }
			else
				add(id)
			end
		end
	end
	for _, b in ipairs(byPlace(back)) do
		if #ids < MAX_TABS then
			table.insert(ids, math.min(math.max(b.at, 1), #ids + 1), b.id)
		else
			rememberAbsent(b.id, b.at)
		end
	end
	local saved = s.guide
	if type(saved) == "string" and not Guides.Get(saved) then saved = Guides.Successor(saved) or saved end
	add(saved) -- saved before tabs existed
	local activeId = s.tabs and list[tonumber(s.activeTab) or 0] or s.guide
	if type(activeId) == "string" and not Guides.Get(activeId) then activeId = Guides.Successor(activeId) or activeId end
	local offerFrom
	if #ids == 0 and ns.Get("behavior.autoSelectGuide") and (player.level or 1) < ns.Levels.MAX_LEVEL then
		local suggested = Engine.StartingGuide()
		add(suggested)
		if suggested then Own.opened[suggested] = true end -- opened for the player
		local g = suggested and Guides.Get(suggested)
		local from = g and choiceOffering(suggested)
		if from and routesTable()[from.id] == nil and (player.level or 1) <= (Guides.Levels(g, player.faction) or 1) + 1 then offerFrom = from.id end
	end
	if #ids == 0 then
		persist()
		return
	end
	for i = 1, #ids do
		tabs[i] = restoredTab(Guides.Get(ids[i]))
		if ids[i] == activeId then activeIndex = i end
	end
	if activeIndex == 0 then activeIndex = 1 end
	-- Older saves kept "not offered" marks across a logout; no mark is kept now.
	s.offers = nil
	useActive()
	persist()
	tabsDirty = true
	ns.Fire("GUIDE_CHANGED", guide.id)
	evaluate()
	if offerFrom then ns.Fire("ROUTE_CHOICE", offerFrom) end
end)

-- A pack switched off (or on): tabs whose guide is gone close and stay saved
-- where they were; saved tabs whose guide is back reopen there, up to the
-- tab limit, at their pinned step.
ns.On("PACKS_CHANGED", function()
	if not ns.IsLoggedIn() then return end
	sync()
	-- A guide registered again in its place (an import updated on the Import
	-- page): its tab takes the new guide where it stands, at the step the
	-- player was looking at, as a reload would bring it back (checkShape
	-- carries ticks and skips to the steps it kept).
	local replacedActive, replaced = false, false
	for i = 1, #tabs do
		local g = Guides.Get(tabs[i].guide.id)
		if g and g ~= tabs[i].guide then
			tabs[i] = restoredTab(g)
			replaced = true
			if i == activeIndex then replacedActive = true end
		end
	end
	if replaced then
		tabsDirty = true
		useActive()
		persist()
		if replacedActive then ns.Fire("GUIDE_CHANGED", guide.id) end
		evaluate()
	end
	-- Tabs whose guide is gone close together and become absent at their
	-- place before anything is saved, so their pins stay. The active tab, if
	-- it goes, hands over to its right neighbour (else the left), as CloseTab.
	local activeTab, activeGone, before = tabs[activeIndex], false, 0
	local gone = {}
	for i = #tabs, 1, -1 do
		local id = tabs[i].guide.id
		if not Guides.Get(id) then
			if i == activeIndex then activeGone = true elseif i < activeIndex then before = before + 1 end
			table.insert(gone, 1, { id = id, at = i })
			table.remove(tabs, i)
		end
	end
	if #gone > 0 then
		for _, t in ipairs(gone) do rememberAbsent(t.id, t.at) end
		tabsDirty = true
		if activeGone then
			activeIndex = math.min(activeIndex - before, #tabs)
		else
			for i = 1, #tabs do
				if tabs[i] == activeTab then activeIndex = i end
			end
		end
		useActive()
		persist()
		if activeGone then announceActive() end
		evaluate()
	end
	local back = {}
	for _, a in ipairs(absent) do
		if Guides.Get(a.id) then back[#back + 1] = { id = a.id, at = a.at } end
	end
	if #back == 0 then return end
	local activeTab = tabs[activeIndex]
	local opened = false
	for _, b in ipairs(byPlace(back)) do
		if #tabs >= MAX_TABS then break end
		if not tabIndexOf(b.id) then
			table.insert(tabs, math.min(math.max(b.at, 1), #tabs + 1), restoredTab(Guides.Get(b.id)))
			opened = true
		end
	end
	if not opened then
		persist()
		return
	end
	tabsDirty = true
	activeIndex = 1
	for i = 1, #tabs do
		if tabs[i] == activeTab then activeIndex = i end
	end
	useActive()
	persist()
	if not activeTab then announceActive() end
	evaluate()
end)

-- An experimental route chosen while its pack's load waited for a fight to
-- end (Engine.ChooseRoute): made once the pack's guides are in, after the
-- tabs above took them.
ns.On("PACKS_CHANGED", function()
	if ns.IsLoggedIn() then Own.takePendingOffer() end
end)
