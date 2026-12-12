-- How far a dungeon's quests take this character: every page quest for them
-- still to do, turned in in level order, from the lowest level they open at
-- when the character is below it (Core/Levels.lua does the sums; kills are
-- not counted here). The dungeon page's level chip and its tooltip read it
-- (UI/Dungeons.lua, UI/LevelTip.lua).
--
--   Dungeons.QuestXP(key[, p]) -> summary | nil (unknown dungeon)
--       Levels.Run's summary, each counted quest in a group (summary.groups,
--       Levels.Run): "ready" (in the log, or open to take now), "level" (its
--       minLevel is above the character's; groups.level.need: the highest),
--       "chain" (a quest of the chain before it is still to do). And what was
--       left out besides Levels.Run's done and unknown: summary.left =
--       { class, race (Dungeons.QuestFor), faction (the other side's page
--       quests), closed (closedBy a quest taken or done), alt (another of its
--       exclusive group counts instead: the one worth the most) }; summary.ready
--       = { from, to, levels } | nil: the "ready" quests alone, from where the
--       character is now (Levels.Run's from and to)
--   Dungeons.ChainXP(key, id[, p]) -> summary | nil   -- a page quest with
--       the chain before it: the chain's quests oldest first, then the quest;
--       nil without a chain
--     p and summary: Levels.Run's
--   Dungeons.JournalQuests(key, side[, focus]) -> { quest, ... } for the Quests tab.

local ADDON, ns = ...
local Dungeons = ns.Dungeons

local ipairs, type, min, max = ipairs, type, math.min, math.max

local SIDE = { Alliance = "A", Horde = "H" }

local function completed(C, id)
	return C and C.IsQuestCompleted and C.IsQuestCompleted(id) or false
end

local function inLog(C, id)
	return C and C.IsOnQuest and C.IsOnQuest(id) or false
end

-- Taking or finishing any of ids closes it for good.
local function closedNow(C, q)
	if type(q.closedBy) ~= "table" then return false end
	for _, by in ipairs(q.closedBy) do
		if by ~= q.id and (inLog(C, by) or completed(C, by)) then return true end
	end
	return false
end

local function chainOpen(C, q)
	if type(q.chain) ~= "table" then return false end
	for _, id in ipairs(q.chain) do
		if not completed(C, id) then return true end
	end
	return false
end

local function xpOf(q)
	local x = q.rewards and q.rewards.xp
	return type(x) == "number" and x or 0
end

-- Exclusive groups: quests that close each other (each names the other in
-- closedBy). One a group counts: the one in the log, else the one worth the
-- most, else the first. -> { [id] = true } for the ones left out.
local function alternatives(C, list, sameQuest)
	local byId = {}
	for _, q in ipairs(list) do byId[q.id] = q end
	local function mutual(a, b)
		if type(a.closedBy) ~= "table" or type(b.closedBy) ~= "table" then return false end
		local ab, ba = false, false
		for _, id in ipairs(a.closedBy) do if id == b.id then ab = true end end
		for _, id in ipairs(b.closedBy) do if id == a.id then ba = true end end
		return ab and ba
	end
	local out, seen = {}, {}
	for _, q in ipairs(list) do
		if not seen[q.id] and type(q.closedBy) == "table" then
			local group = { q }
			seen[q.id] = true
			for _, by in ipairs(q.closedBy) do
				local o = byId[by]
				if o and not seen[o.id] and (not sameQuest or sameQuest(q, o)) and mutual(q, o) then
					group[#group + 1] = o
					seen[o.id] = true
				end
			end
			if #group > 1 then
				local keep, rank = group[1], -1
				for _, g in ipairs(group) do
					if inLog(C, g.id) then keep = g break end
					local priority = sameQuest and completed(C, g.id) and 1 or 0
					if priority > rank or (priority == rank and xpOf(g) > xpOf(keep)) then
						keep, rank = g, priority
					end
				end
				for _, g in ipairs(group) do
					if g ~= keep then out[g.id] = true end
				end
			end
		end
	end
	return out
end

local function sameRewards(a, b)
	a, b = a or {}, b or {}
	if a.xp ~= b.xp or a.money ~= b.money then return false end
	local ai, bi = a.items or {}, b.items or {}
	if #ai ~= #bi then return false end
	for i, item in ipairs(ai) do
		local other = bi[i]
		if item.id ~= other.id or item.choice ~= other.choice or item.count ~= other.count then return false end
	end
	local ar, br = a.rep or {}, b.rep or {}
	if #ar ~= #br then return false end
	for i, rep in ipairs(ar) do
		local other = br[i]
		if rep.faction ~= other.faction or rep.name ~= other.name or rep.value ~= other.value then return false end
	end
	return true
end

local function sameJournalQuest(a, b)
	if not a.title or a.title ~= b.title or a.faction ~= b.faction or a.direct ~= b.direct
		or a.level ~= b.level or a.minLevel ~= b.minLevel or a.objective ~= b.objective
		or not sameRewards(a.rewards, b.rewards) then return false end
	local ao, bo = a.objectives or {}, b.objectives or {}
	if #ao ~= #bo then return false end
	for i, o in ipairs(ao) do
		local other = bo[i]
		if o.k ~= other.k or o.id ~= other.id or o.n ~= other.n or (not o.id and o.name ~= other.name) then return false end
	end
	return true
end

local function outdoorPrerequisite(q)
	return not q.inside and not q.startItem and #(q.objectives or {}) == 0 and #(q.bosses or {}) == 0
		and (not q.objective or q.objective == "")
		and q.start and q.start.kind == "npc" and q.start.map and not q.start.inside
		and q.finish and q.finish.kind == "npc" and q.finish.map and not q.finish.inside
end

-- The character's journal keeps outdoor errands on their chain and shows one card for equivalent offers.
function Dungeons.JournalQuests(key, side, focus)
	local quests = Dungeons.Quests(key, side)
	local Lk, C, K = ns.Lookup, ns.Codex, ns.Compat
	local player = side and Lk and Lk.PlayerInfo and Lk.PlayerInfo()
	if not player or side ~= player.code then return quests end

	local eligible, required = {}, {}
	for _, q in ipairs(quests) do
		local rec = C and C.Quest and C.Quest(q.id)
		local why
		if rec and Lk.QuestBlock then
			why = Lk.QuestBlock(rec, player)
		elseif q.classes then
			local _
			_, why = Dungeons.QuestFor(q)
		end
		local unavailable = why == "class" or why == "race" or why == "profession" or why == "spell" or why == "faction"
		if not unavailable or q.id == focus or inLog(K, q.id) then
			eligible[#eligible + 1] = q
		end
	end
	local duplicate = alternatives(K, eligible, sameJournalQuest)
	for _, q in ipairs(eligible) do
		if (q.id == focus or not duplicate[q.id]) and not outdoorPrerequisite(q) then
			for _, id in ipairs(q.chain or {}) do required[id] = true end
		end
	end
	local out = {}
	for _, q in ipairs(eligible) do
		if q.id == focus or (not duplicate[q.id] and not (required[q.id] and outdoorPrerequisite(q))) then
			out[#out + 1] = q
		end
	end
	return out
end

function Dungeons.QuestXP(key, p)
	if not Dungeons.Get(key) then return nil end
	local Levels, C = ns.Levels, ns.Compat
	p = p or Levels.Player()
	local side = SIDE[p.faction or ""]
	local left = { class = 0, race = 0, faction = 0, closed = 0, alt = 0 }
	if side then
		for _, q in ipairs(Dungeons.Quests(key)) do
			if q.faction ~= nil and q.faction ~= side then left.faction = left.faction + 1 end
		end
	end
	local page = Dungeons.Quests(key, side)
	local alt = alternatives(C, page)
	local quests, start = {}, nil
	for _, q in ipairs(page) do
		local done = completed(C, q.id)
		local _, why = Dungeons.QuestFor(q)
		local logged = not done and inLog(C, q.id)
		local skip
		if done then
			skip = nil -- Levels.Run counts it as done
		elseif why then
			left[why] = left[why] + 1
			skip = true
		elseif not logged and closedNow(C, q) then
			left.closed = left.closed + 1
			skip = true
		elseif alt[q.id] then
			left.alt = left.alt + 1
			skip = true
		end
		if not skip then
			local group
			if not done then
				if logged then
					group = "ready"
				elseif chainOpen(C, q) then
					group = "chain"
				elseif q.minLevel and (p.level or 1) < q.minLevel then
					group = "level"
				else
					group = "ready"
				end
				if q.minLevel then start = start and min(start, q.minLevel) or q.minLevel end
			end
			quests[#quests + 1] = { id = q.id, level = q.level, xp = q.rewards and q.rewards.xp, classes = q.classes, group = group, minLevel = q.minLevel }
		end
	end
	local s = Levels.Run(quests, p, start)
	s.left = left
	-- Where the ready ones alone take the character, from where they are now.
	local ready = {}
	for _, e in ipairs(quests) do
		if e.group == "ready" then ready[#ready + 1] = e end
	end
	if #ready > 0 then
		local r = Levels.Run(ready, p)
		s.ready = { from = r.from, to = r.to, levels = r.levels }
	end
	return s
end

function Dungeons.ChainXP(key, id, p)
	local q = Dungeons.Quest(key, id)
	if not (q and type(q.chain) == "table" and #q.chain > 0) then return nil end
	local Levels, C = ns.Levels, ns.Compat
	p = p or Levels.Player()
	local quests, start = {}, nil
	local function add(cq)
		local _, why = Dungeons.QuestFor(cq)
		quests[#quests + 1] = { id = cq.id, level = cq.level, xp = cq.rewards and cq.rewards.xp, classes = cq.classes, blocked = why ~= nil }
		local open = not completed(C, cq.id) and why == nil
		if open and cq.minLevel then start = start and min(start, cq.minLevel) or cq.minLevel end
	end
	for _, cid in ipairs(q.chain) do add(Dungeons.Quest(key, cid) or { id = cid }) end
	add(q)
	return Levels.Run(quests, p, start)
end
