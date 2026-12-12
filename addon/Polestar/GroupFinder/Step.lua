-- Polestar Group Finder: the guide's live step.
--
-- Group Finder searches, matches and replies strictly for the open quests of
-- the live step (Quests.Relevant, Quests.OnStep, Matcher), and opens the panel
-- near their objective (Nearby.lua). Read from the Engine (Engine.GetGuide /
-- GetLiveStep, the step's goals' `quest`) and the Compat layer, kept until the
-- step, the guide or the tabs change, or the quest log does.

local ns = select(2, ...).GroupFinder.Private
local P = ns.P

local stepCache, stepDirty = {}, true
local PRE_ACCEPT_VERBS = { accept = true, complete = true, kill = true, collect = true }

local function isEscort(goal, id, E)
	if goal.escort == true then return true end
	if E.EscortQuest and E.EscortQuest(id) then return true end
	return P.EscortQuests and P.EscortQuests.IsEscort and P.EscortQuests.IsEscort(id) or false
end

local function isCompleted(id, C)
	if C and C.IsQuestCompleted and C.IsQuestCompleted(id) then return true end
	if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
		local ok, r = pcall(C_QuestLog.IsQuestFlaggedCompleted, id)
		if ok and r then return true end
	elseif IsQuestFlaggedCompleted then
		local ok, r = pcall(IsQuestFlaggedCompleted, id)
		if ok and r then return true end
	end
	return false
end

-- The open quests of the live step (ids, in the step's order): quests in the
-- log and not ready to hand in (skipping accept/turnin goals), plus open
-- pre-accept escort quests (players must group before accepting, as accepting
-- immediately starts the escort NPC).
function ns.PolestarStepQuests()
	if not stepDirty then return stepCache end
	stepDirty = false
	local out = {}
	local E, C = P.Engine, P.Compat
	local g = E.GetGuide()
	local i = g and E.GetLiveStep()
	local step = i and type(g.steps) == "table" and g.steps[i]
	if type(step) == "table" and type(step.goals) == "table" then
		local seen, view, viewLoaded = {}, nil, false
		for gi, goal in ipairs(step.goals) do
			local t = type(goal) == "table" and goal.t
			local id = type(goal) == "table" and tonumber(goal.quest)
			if id and not seen[id] and t ~= "turnin" then
				local onQuest = C.IsOnQuest(id)
				if onQuest and t ~= "accept" and not C.IsQuestReadyForTurnIn(id) then
					seen[id] = true
					out[#out + 1] = id
				elseif not onQuest and PRE_ACCEPT_VERBS[t] and isEscort(goal, id, E)
					and not isCompleted(id, C) and not C.IsQuestReadyForTurnIn(id)
					and not (E.EscortSkipped and E.EscortSkipped(g, id))
					and not (E.IsQuestSkipped and E.IsQuestSkipped(id)) then
					if not viewLoaded then
						viewLoaded = true
						if E.GetStepView then
							local ok, v = pcall(E.GetStepView, i, true, true)
							view = ok and v or nil
						end
					end
					local vg = view and view.goals and view.goals[gi]
					local st = (vg and vg.status) or goal.status
					if st ~= "done" and st ~= "skipped" and st ~= "na" then
						seen[id] = true
						out[#out + 1] = id
					end
				end
			end
		end
	end
	stepCache = out
	return stepCache
end

local function dirty()
	stepDirty = true
	ns.Fire("POLESTAR_STEP")
end
for _, msg in ipairs({ "STEP_CHANGED", "STEP_UPDATED", "GUIDE_CHANGED", "TABS_CHANGED", "PLAYER_SKIPPED_QUEST", "PLAYER_UNSKIPPED_QUEST" }) do P.On(msg, dirty) end
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN" }) do
	ns.RegisterEvent(ev, function() stepDirty = true end)
end
ns.On("POLESTAR_STEP", function() if ns.UI then ns.UI.Refresh() end end)
