-- Polestar Group Finder: which of your quests are worth a group, and where
-- you stand.
--
-- A quest counts when it is in the log, not ready to turn in, and is one of:
--   g  a group quest (the log's suggested group size > 1, or an elite tag)
--   n  a named mob to kill (a "monster" objective that wants exactly 1)
--   k  mobs to kill (a "monster" objective)
--   l  items to loot (an "item" objective; the client does not say whether
--      they drop from mobs or lie on the ground, so all item objectives count)
-- Only the open quests of Polestar's live step (ns.PolestarStepQuests,
-- Step.lua) are searched automatically; idle quests sitting elsewhere in the
-- quest log are never pulled in.

local ns = select(2, ...).GroupFinder.Private

local Quests = {}
ns.Quests = Quests

local MAX_SENT = 12 -- quests in one search (keeps the message under 255 bytes)
local GROUP_TAGS = { "(Elite)", "(Élite)", "(Group)", "(Groupe)", "[Elite]", "[Élite]" }

-- Reads the log through whichever API this client has.
-- Returns { [questID] = { id, title, group, objectives = { {type, done, need, have, text} } } }.
local function readLog()
	local out = {}
	if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
		local n = C_QuestLog.GetNumQuestLogEntries() or 0
		for i = 1, n do
			local info = C_QuestLog.GetInfo(i)
			if info and not info.isHeader and info.questID and info.questID > 0 then
				out[info.questID] = { id = info.questID, title = info.title, group = (info.suggestedGroup or 0) > 1,
					complete = info.isComplete == 1 or info.isComplete == true, logIndex = i }
			end
		end
	elseif GetNumQuestLogEntries and GetQuestLogTitle then
		local n = GetNumQuestLogEntries() or 0
		for i = 1, n do
			local title, _, suggestedGroup, isHeader, _, isComplete, _, questID = GetQuestLogTitle(i)
			if not isHeader and questID and questID > 0 then
				out[questID] = { id = questID, title = title, group = (tonumber(suggestedGroup) or 0) > 1,
					complete = isComplete == 1 or isComplete == true, logIndex = i }
			end
		end
	end
	for id, q in pairs(out) do
		local objectives = {}
		if C_QuestLog and C_QuestLog.GetQuestObjectives then
			for _, o in ipairs(C_QuestLog.GetQuestObjectives(id) or {}) do
				objectives[#objectives + 1] = { type = o.type, done = o.finished, need = o.numRequired, have = o.numFulfilled, text = o.text }
			end
		elseif GetNumQuestLeaderBoards and GetQuestLogLeaderBoard then
			for j = 1, GetNumQuestLeaderBoards(q.logIndex) or 0 do
				local text, kind, finished = GetQuestLogLeaderBoard(j, q.logIndex)
				local have, need = (text or ""):match("(%d+)%s*/%s*(%d+)")
				objectives[#objectives + 1] = { type = kind, done = finished, need = tonumber(need), have = tonumber(have), text = text }
			end
		end
		q.objectives = objectives
		if not q.group and type(q.title) == "string" then
			for _, tag in ipairs(GROUP_TAGS) do
				if q.title:find(tag, 1, true) then q.group = true break end
			end
		end
	end
	return out
end

local function isFlaggedCompleted(id)
	local C = (ns.P and ns.P.Compat) or (Polestar and Polestar.Compat)
	if C and C.IsQuestCompleted then
		local ok, r = pcall(C.IsQuestCompleted, id)
		if ok and r then return true end
	end
	if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
		local ok, r = pcall(C_QuestLog.IsQuestFlaggedCompleted, id)
		if ok and r then return true end
	elseif IsQuestFlaggedCompleted then
		local ok, r = pcall(IsQuestFlaggedCompleted, id)
		if ok and r then return true end
	end
	return false
end

local function isReadyForTurnIn(id)
	local C = (ns.P and ns.P.Compat) or (Polestar and Polestar.Compat)
	if C and C.IsQuestReadyForTurnIn then
		local ok, ready = pcall(C.IsQuestReadyForTurnIn, id)
		if ok and ready then return true end
	end
	return false
end

function Quests.IsEscort(id)
	if type(id) ~= "number" then return false end
	local P = ns.P or Polestar
	if P then
		if P.Engine and P.Engine.EscortQuest and P.Engine.EscortQuest(id) then return true end
		if P.EscortQuests and P.EscortQuests.IsEscort and P.EscortQuests.IsEscort(id) then return true end
	end
	return false
end

-- The kind of a quest, or nil when it is not worth a group.
local function kindOf(q)
	if q.complete then return nil end
	local kill, named, loot, open = false, false, false, false
	for _, o in ipairs(q.objectives or {}) do
		if not o.done then
			open = true
			if o.type == "monster" then
				kill = true
				if o.need == 1 then named = true end
			elseif o.type == "item" then
				loot = true
			end
		end
	end
	if #(q.objectives or {}) > 0 and not open then return nil end
	if q.group or Quests.IsEscort(q.id) then return "g" end
	if named then return "n" end
	if kill then return "k" end
	if loot then return "l" end
	return nil
end

-- The log, read once per QUEST_LOG_UPDATE burst.
local cache, dirty = nil, true
ns.RegisterEvent("QUEST_LOG_UPDATE", function() dirty = true end)
ns.RegisterEvent("QUEST_ACCEPTED", function() dirty = true end)
ns.RegisterEvent("QUEST_REMOVED", function() dirty = true end)
ns.RegisterEvent("QUEST_TURNED_IN", function() dirty = true end)

function Quests.Log()
	if dirty or not cache then
		cache = readLog()
		dirty = false
	end
	return cache
end

function Quests.Has(id) return Quests.Log()[id] ~= nil end

-- True when `id` is an escort quest not yet in the quest log and not already
-- completed or ready to hand in (accepting starts the escort immediately, so
-- players form a group first).
function Quests.PreAccept(id)
	if not Quests.IsEscort(id) then return false end
	if Quests.Log()[id] ~= nil then return false end
	if isFlaggedCompleted(id) or isReadyForTurnIn(id) then return false end
	return true
end

-- The kind of quest `id` while it is worth a group ("g", "n", "k", "l"), nil
-- when it is gone from the log, complete, or has no open objective left.
-- Pre-accept escorts report "g" (wire-compatible with 0.4.5.x).
function Quests.Kind(id)
	local q = Quests.Log()[id]
	if not q then return Quests.PreAccept(id) and "g" or nil end
	return kindOf(q)
end

-- True while there is still something to do for `id`: in the log, not
-- complete (nor ready to hand in, as Polestar sees it), at least one
-- objective open; or a pre-accept escort quest not yet completed.
function Quests.Pending(id)
	local q = Quests.Log()[id]
	if not q then return Quests.PreAccept(id) end
	if q.complete or isReadyForTurnIn(id) then return false end
	local objs = q.objectives or {}
	if #objs == 0 then return true end
	for _, o in ipairs(objs) do if not o.done then return true end end
	return false
end

-- 0-100: how far along `id` is (100 once complete or ready to hand in; 0 for
-- a pre-accept escort), nil when it is not in the log.
function Quests.Progress(id)
	local q = Quests.Log()[id]
	if not q then return Quests.PreAccept(id) and 0 or nil end
	if not Quests.Pending(id) then return 100 end
	local sum, n = 0, 0
	for _, o in ipairs(q.objectives or {}) do
		n = n + 1
		if o.done then
			sum = sum + 1
		elseif (o.need or 0) > 0 and o.have then
			sum = sum + math.min(1, o.have / o.need)
		end
	end
	if n == 0 then return 0 end
	return math.min(99, math.floor(sum / n * 100))
end

-- "open" (something left to do, including a pre-accept escort), "done"
-- (objectives complete, ready to hand in or handed in), "gone" (not in the
-- log and not turned in: abandoned).
function Quests.State(id)
	local q = Quests.Log()[id]
	if not q then
		if isFlaggedCompleted(id) then return "done" end
		if Quests.PreAccept(id) then return "open" end
		return "gone"
	end
	return Quests.Pending(id) and "open" or "done"
end

local function guideTitle(id)
	local P = ns.P or Polestar
	local E = P and P.Engine
	if not (E and E.GetGuide) then return nil end
	local g = E.GetGuide()
	if type(g) ~= "table" or type(g.steps) ~= "table" then return nil end
	local live = E.GetLiveStep and E.GetLiveStep()
	local liveStep = live and g.steps[live]
	if type(liveStep) == "table" and type(liveStep.goals) == "table" then
		for _, goal in ipairs(liveStep.goals) do
			if type(goal) == "table" and goal.quest == id and type(goal.title) == "string" and goal.title ~= "" then
				return goal.title
			end
		end
	end
	for _, step in ipairs(g.steps) do
		if type(step) == "table" and type(step.goals) == "table" then
			for _, goal in ipairs(step.goals) do
				if type(goal) == "table" and goal.quest == id and type(goal.title) == "string" and goal.title ~= "" then
					return goal.title
				end
			end
		end
	end
	return nil
end

function Quests.Title(id)
	local q = Quests.Log()[id]
	if q and type(q.title) == "string" and q.title ~= "" then return q.title end
	local P = ns.P or Polestar
	if P and P.Names and P.Names.Quest then
		local ok, t = pcall(P.Names.Quest, id)
		if ok and type(t) == "string" and t ~= "" then return t end
	end
	if P and P.Compat and P.Compat.GetQuestTitle then
		local ok, t = pcall(P.Compat.GetQuestTitle, id)
		if ok and type(t) == "string" and t ~= "" then return t end
	elseif C_QuestLog and C_QuestLog.GetTitleForQuestID then
		local t = C_QuestLog.GetTitleForQuestID(id)
		if type(t) == "string" and t ~= "" then return t end
	end
	if P and P.QuestDB and P.QuestDB.GetQuestTitle then
		local ok, t = pcall(P.QuestDB.GetQuestTitle, id)
		if ok and type(t) == "string" and t ~= "" then return t end
	end
	local gt = guideTitle(id)
	if gt then return gt end
	return "#" .. tostring(id)
end

-- True when `id` is an open quest on Polestar's current live step.
function Quests.OnStep(id)
	if not Quests.Pending(id) then return false end
	local step = ns.PolestarStepQuests and ns.PolestarStepQuests() or {}
	for _, sid in ipairs(step) do
		if sid == id then return true end
	end
	return false
end

-- The quests to search for: { { id, kind, step = true } } from Polestar's live
-- step only, at most MAX_SENT. Never pulls idle quests from the rest of the log.
function Quests.Relevant()
	local log = Quests.Log()
	local list, seen = {}, {}
	local step = ns.PolestarStepQuests and ns.PolestarStepQuests() or {}
	for _, id in ipairs(step) do
		local q = log[id]
		if not seen[id] and (q or Quests.PreAccept(id)) and Quests.Pending(id) then
			list[#list + 1] = { id = id, kind = Quests.Kind(id) or "k", step = true }
			seen[id] = true
		end
	end
	while #list > MAX_SENT do table.remove(list) end
	return list
end

-- Where the player stands: map id, x, y (0-1), or nil.
function Quests.Position()
	local P = Polestar and Polestar.Compat
	if P and P.GetPlayerMapPosition then
		local ok, map, x, y = pcall(P.GetPlayerMapPosition)
		if ok and map and x and y then return map, x / 100, y / 100 end
	end
	if not (C_Map and C_Map.GetBestMapForUnit) then return nil end
	local map = ns.Readable(C_Map.GetBestMapForUnit("player"))
	if not map then return nil end
	local pos = C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(map, "player")
	if not pos then return map end
	local x, y = pos:GetXY()
	x, y = ns.Readable(x), ns.Readable(y)
	if not x or (x == 0 and y == 0) then return map end
	return map, x, y
end

-- Yards between two map positions, or nil when the client cannot say
-- (another continent, no map data).
function Quests.Yards(mapA, xA, yA, mapB, xB, yB)
	if not (mapA and xA and mapB and xB) then return nil end
	if C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D then
		local okA, contA, posA = pcall(C_Map.GetWorldPosFromMapPos, mapA, CreateVector2D(xA, yA))
		local okB, contB, posB = pcall(C_Map.GetWorldPosFromMapPos, mapB, CreateVector2D(xB, yB))
		if okA and okB and posA and posB and contA == contB then
			local ax, ay = posA:GetXY()
			local bx, by = posB:GetXY()
			return math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2)
		end
		return nil
	end
	return nil
end
