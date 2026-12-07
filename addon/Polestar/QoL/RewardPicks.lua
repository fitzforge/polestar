-- luacheck: read globals GetNumQuestLogChoices GetQuestLogChoiceInfo
-- Rewards chosen ahead of the turn-in (qol.rewardPreselect, on by default).
-- When a quest with two or more reward choices becomes ready to hand in, the
-- reward chooser (UI/RewardChoice.lua) opens once, so the player picks while
-- walking back; the guide window's reward line under a turn-in goal opens it
-- too. The choice is kept per character and quest (QoL.State().rewardPicks:
-- questID -> itemID) until the quest leaves the log.
--
-- At the quest giver, Core/Automation.lua hands in a quest with a choice
-- whatever the guide's step and behavior.autoTurnin (the choice is the
-- player's word for that quest): it selects the quest, completes it and takes
-- the chosen item. Shift held, the pause's quest automation hold, a turn-in
-- that costs money, or a reward panel that does not offer the chosen item
-- leave the turn-in to the player.
--
--   Picks.On() -> the setting
--   Picks.Get(quest) -> itemID | nil
--   Picks.Set(quest, itemID); Picks.Clear(quest)    -- fire REWARD_PICKS_CHANGED(quest)
--   Picks.Choices(quest) -> { itemID, ... } | nil   -- what the quest offers to choose from
--   Picks.PanelIndex(itemID) -> the reward panel's choice index offering it | nil
--
-- Fires REWARD_PICK_ASK(quest) when a quest turns ready with choices and none
-- picked yet; once per quest a session. Quests already ready at login are
-- not asked about (a reload would bring up every one of them).
--
-- Client: C_QuestLog.GetSelectedQuest / SetSelectedQuest, GetNumQuestLogChoices,
-- GetQuestLogChoiceInfo (the quest log's rewards, for a quest Polestar.ItemDB
-- does not know); GetNumQuestChoices, GetQuestItemInfo("choice", i) (the
-- quest giver's reward panel); QUEST_LOG_UPDATE, QUEST_TURNED_IN, QUEST_REMOVED.

local ADDON, ns = ...
local QoL = ns.QoL

local type, pairs, ipairs, pcall = type, pairs, ipairs, pcall

local Picks = {}
QoL.RewardPicks = Picks

function Picks.On()
	return QoL.On("rewardPreselect")
end

local function store()
	local s = QoL.State()
	local t = s.rewardPicks
	if type(t) ~= "table" then
		t = {}
		s.rewardPicks = t
	end
	return t
end

function Picks.Get(quest)
	if type(quest) ~= "number" then return nil end
	local id = store()[quest]
	return type(id) == "number" and id or nil
end

function Picks.Set(quest, itemID)
	if type(quest) ~= "number" or type(itemID) ~= "number" then return end
	store()[quest] = itemID
	ns.Fire("REWARD_PICKS_CHANGED", quest)
end

function Picks.Clear(quest)
	local t = store()
	if t[quest] == nil then return end
	t[quest] = nil
	ns.Fire("REWARD_PICKS_CHANGED", quest)
end

-- The quest log's reward choices for `quest`: the log reads them for its
-- selected quest, so the selection is lent and given back.
local function logChoices(quest)
	local QL = C_QuestLog
	if not (QL and QL.SetSelectedQuest and GetNumQuestLogChoices and GetQuestLogChoiceInfo) then return nil end
	if not ns.Compat.IsOnQuest(quest) then return nil end
	local before = QL.GetSelectedQuest and QL.GetSelectedQuest()
	local out = {}
	pcall(function()
		QL.SetSelectedQuest(quest)
		for i = 1, GetNumQuestLogChoices(quest, true) or 0 do
			local itemID = select(6, GetQuestLogChoiceInfo(i))
			if type(itemID) == "number" and itemID > 0 then out[#out + 1] = itemID end
		end
	end)
	if before and before ~= quest then pcall(QL.SetSelectedQuest, before) end
	return #out > 0 and out or nil
end

function Picks.Choices(quest)
	if type(quest) ~= "number" then return nil end
	local D = ns.ItemDB
	local rec = D and D.Quest and D.Quest(quest)
	if rec and type(rec.choices) == "table" and #rec.choices > 0 then
		local out = {}
		for i, id in ipairs(rec.choices) do out[i] = id end
		return out
	end
	return logChoices(quest)
end

function Picks.PanelIndex(itemID)
	if type(itemID) ~= "number" or not (GetNumQuestChoices and GetQuestItemInfo) then return nil end
	for i = 1, GetNumQuestChoices() or 0 do
		local id = select(6, GetQuestItemInfo("choice", i))
		if id == itemID then return i end
	end
	return nil
end

---------------------------------------------------------------------------
-- Asking when a quest turns ready
---------------------------------------------------------------------------

local ready  -- questID -> true: ready to hand in at the last look; nil until the first after login
local asked = {} -- questID -> true: asked this session

local function scan()
	if ready == nil then return end
	local C = ns.Compat
	local now = {}
	for _, q in ipairs(C.GetLogQuests() or {}) do
		if C.IsQuestReadyForTurnIn(q) then now[q] = true end
	end
	local before = ready
	ready = now
	if not Picks.On() or ns.Hidden() then return end
	for q in pairs(now) do
		if not before[q] and not asked[q] and not Picks.Get(q) then
			local list = Picks.Choices(q)
			if list and #list >= 2 then
				asked[q] = true
				ns.Fire("REWARD_PICK_ASK", q)
			end
		end
	end
end

-- The first look, a moment after login once the log is in: what is ready
-- then is never asked about.
local function seed()
	ready = {}
	local C = ns.Compat
	for _, q in ipairs(C.GetLogQuests() or {}) do
		if C.IsQuestReadyForTurnIn(q) then ready[q] = true end
	end
end

Picks.Scan = scan
Picks.Seed = seed

local soon = QoL.Coalesce(scan)
ns.RegisterEvent("QUEST_LOG_UPDATE", soon)
ns.OnLogin(function() ns.After(2, seed) end)

local function gone(_, questID)
	questID = ns.Compat.Readable(questID)
	if type(questID) ~= "number" then return end
	asked[questID] = nil
	if ready then ready[questID] = nil end
	Picks.Clear(questID)
end
ns.RegisterEvent("QUEST_TURNED_IN", gone)
ns.RegisterEvent("QUEST_REMOVED", gone)
