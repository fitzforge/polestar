-- Polestar.Dungeons, dungeon quests to take on the way: Dynamic Questing's
-- "While you're here" offers the giver of one when the player walks by
-- (behavior.whileHereDungeons, Engine Own.hereDungeons), so a dungeon's
-- quests and the start of their chains are picked up during the normal
-- guide, with no pick-up guide of their own.
--
--   Dungeons.TakeNow(level) -> { { quest, title, key, name, minLevel, maxLevel, giver, forQuest } }
--       quest: a quest the character can take now (level, side, class, its
--       prerequisites done) from a giver out in the world; giver: its point
--       { kind = "npc" | "object", id, name, map, x, y, f }; forQuest: the
--       dungeon quest it leads to when it is a prerequisite (nil: it is one).
--       Of each dungeon whose floor is at most TAKE_AHEAD levels above
--       `level` and that the character has not outgrown (its maxLevel), not a
--       city dungeon of the other faction, by its pick-up plan
--       (Dungeons.PickupPlan): a planned quest itself when nothing comes
--       before it, else the first open quest of its chain; the planned quest
--       waits while a quest of its chain is in the log (the game offers what
--       comes after it only once it is handed in, #5409). A quest the game
--       gives only from a higher level waits for it: no "!" over the giver.
--       Built one dungeon at a time, a few of its plan's travel estimates a
--       call (each dungeon's plan is a pick-up guide's worth of work: all at
--       once, the rebuilds after an auto accept or hand-in held the game for
--       seconds, #5045; one whole plan a call still made frames of up to
--       290 ms and 14 MB, #5237), started again when the quest log changes
--       (an accept, a hand-in, an abandon) or the level does; until a build
--       finishes, the last finished list stands (the While you're here poll
--       checks each quest against the log itself), empty before the first.
--   Dungeons.TAKE_AHEAD = 10   -- levels a dungeon's floor may be above the character
--   Dungeons.TAKE_ROOM = 5     -- free quest log slots (Own.logRoom) a dungeon pick-up leaves

local ADDON, ns = ...
local Dungeons = ns.Dungeons

Dungeons.TAKE_AHEAD = 10
Dungeons.TAKE_ROOM = 5

local SIDE = { Alliance = "A", Horde = "H" }
local cache -- TakeNow's last finished list
local work -- the build under way: { level, side, from, dungeons, i, out, seen }, nil when none is

local function dirty() cache, work = cache and { stale = true, list = cache.list } or nil, nil end
ns.RegisterEvent("QUEST_ACCEPTED", dirty)
ns.RegisterEvent("QUEST_TURNED_IN", dirty)
ns.RegisterEvent("QUEST_REMOVED", dirty)
ns.RegisterEvent("PLAYER_LEVEL_UP", dirty)

local function open(id)
	local C = ns.Compat
	return not (C.IsOnQuest(id) or C.IsQuestCompleted(id))
end

-- New travel estimates a build call may make (Dungeons.WithKept): Blackrock Depths' plan at 58 is 118 of them,
-- 14 MB and 290 ms in one frame when Nav's cache is cold (#5237).
local PLANS_PER_CALL = 4

-- The dungeons whose quests `level` may take, in Dungeons.List()'s order, as a build to step through.
local function begin(level)
	local w = { level = level, side = SIDE[UnitFactionGroup("player") or ""], dungeons = {}, i = 1, out = {}, seen = {} }
	if not (w.side and Dungeons.IsEnabled() and Dungeons.PickupPlan and Dungeons.PreDone) then return w end
	w.from = ns.PlayerPoint()
	w.kept = Dungeons.CanBudget() and Dungeons.Kept() or nil
	for _, d in ipairs(Dungeons.List()) do
		local floor = d.floor or d.minLevel
		if d.kind == "dungeon" and floor and floor <= level + Dungeons.TAKE_AHEAD and not (d.maxLevel and level > d.maxLevel)
			and (d.quests and d.quests[w.side] or 0) > 0 and not (Dungeons.EnemyCapital and Dungeons.EnemyCapital(d.key, w.side)) then
			w.dungeons[#w.dungeons + 1] = d
		end
	end
	return w
end

-- Dungeon d's quests to take now, by its pick-up plan, past those `seen` already: { entry, ... }.
local function quests(w, d)
	local level, found, mine = w.level, {}, {}
	local plan = Dungeons.PickupPlan(d.key)
	for _, t in ipairs(plan and plan.take or {}) do
		-- The first open quest of its chain, else the planned quest itself.
		-- One of the chain still in the log, not ready to hand in, holds the
		-- planned quest back (#5409: Kharan Mighthammer offered with The
		-- Smoldering Ruins of Thaurissan in the log; #5403: The Final Tablets
		-- offered while The Lost Tablets of Mosh'aru was open); once it is
		-- ready, the planned quest is the pick-up after its hand-in. An open
		-- quest of the chain is still looked at: one that waits for the quest
		-- in the log fails PreDone, one on another branch can be taken.
		local id, rec, giver, first, held
		for _, r in ipairs(t.pre or {}) do
			if ns.Compat.IsOnQuest(r.id) then
				if not ns.Compat.IsQuestReadyForTurnIn(r.id) then held = true end
			elseif open(r.id) then
				first = r
				break
			end
		end
		if first then
			id, rec = first.id, first
			if Dungeons.PreDone(first) then giver = Dungeons.Giver({ id = id }, w.from, first) end
		elseif not held then
			id, rec, giver = t.quest.id, t.rec, t.giver
		end
		local lowest = (rec and rec.minLevel) or (not first and t.quest.minLevel) or 1
		if giver and giver.kind ~= "drop" and giver.map and giver.x and giver.y and lowest <= level and not w.seen[id] and not mine[id] and open(id) then
			mine[id] = true
			found[#found + 1] = { quest = id, title = (rec and rec.title) or (not first and t.quest.title) or nil, key = d.key, name = d.name,
				minLevel = d.minLevel, maxLevel = d.maxLevel, giver = giver, forQuest = first and t.quest or nil }
		end
	end
	return found
end

-- The build's next piece of work: the queued estimates, or its next dungeon's quests into w.out once its plan
-- needed no estimate past the call's share (until then the same dungeon again on the next call).
local function step(w)
	local d = w.dungeons[w.i]
	if not d then
		w.i = w.i + 1
		return
	end
	local kept = w.kept
	if kept and #kept.queue > 0 then
		Dungeons.PlanQueued(kept, PLANS_PER_CALL)
		return
	end
	local found, whole
	if kept then
		found, whole = Dungeons.WithKept(kept, PLANS_PER_CALL, quests, w, d)
	else
		found, whole = quests(w, d), true
	end
	if not whole then return end
	w.i = w.i + 1
	for _, e in ipairs(found) do
		w.seen[e.quest] = true
		w.out[#w.out + 1] = e
	end
end

function Dungeons.TakeNow(level)
	if type(level) ~= "number" then return {} end
	if cache and not cache.stale and cache.level == level then return cache.list end
	if not (work and work.level == level) then
		local ok, w = pcall(begin, level)
		work = ok and w or { level = level, dungeons = {}, i = 1, out = {} }
	end
	local ok = pcall(step, work)
	if not ok or work.i > #work.dungeons then
		cache, work = { level = level, list = ok and work.out or {} }, nil
	end
	return cache and cache.list or {}
end
