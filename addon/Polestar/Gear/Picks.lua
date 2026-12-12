-- Quest reward picks from Polestar.ItemDB's leveling data (Forever.lua:
-- which quest offers which reward choices): the choice to take for this
-- character, for the guide window's turn-in goals and reward-item tooltips.
--
--   Gear.QuestPick(questID) -> pick | nil
--       pick = { quest, choices = RankChoices list, pick (index), upgrade (bool),
--                value (bool: no choice is an upgrade, the pick sells for the most),
--                entry (the picked choice), wish (bool: the pick is on the
--                Forever Leveling BiS wish list, free.wishlistReward) }; nil when the quest offers no gear
--       choice this character can use or sell, and nil, true while a choice's answer
--       waits on loading item data (Gear.RankChoices' pending; not cached
--       then). Cached per quest until gear advice changes (GEAR_UPDATED:
--       spec, level, equipment, item data).
--   Gear.ChoiceOf(itemID) -> { quest, isPick, pick } | nil
--       The quest that offers this item as a reward choice, and whether it is
--       the pick there. Cached per item the same way.
--
-- Nothing here runs until a turn-in or accept goal or a reward item's tooltip asks.

local ADDON, ns = ...

local Gear = ns.Gear
local type, ipairs, pairs, tonumber = type, ipairs, pairs, tonumber

local pickCache, choiceCache = {}, {}

local function linkOf(id) return "item:" .. id end

-- With the wish list's reward pick on (free.wishlistReward, Lookup/Wish.lua),
-- a wished choice is the pick: a copy of `res` with it picked and `wish` true.
-- Applied over the cache (which keeps the gear answer), so a star added or
-- taken off in Forever Leveling BiS shows without waiting for GEAR_UPDATED.
local function wished(res)
	local W = ns.FreeWish
	if not (res and W and W.RewardPick and W.RewardPick()) then return res end
	for i, e in ipairs(res.choices) do
		if e.id and W.IsWished(e.id) then
			return { quest = res.quest, choices = res.choices, pick = i, upgrade = e.upgrade, value = false, entry = e, wish = true }
		end
	end
	return res
end

function Gear.QuestPick(questID)
	questID = tonumber(questID)
	if not questID then return nil end
	local hit = pickCache[questID]
	if hit ~= nil then return wished(hit or nil) end
	local D = ns.ItemDB
	local q = D and D.Quest(questID)
	local res = false
	if q and #q.choices > 0 and Gear.GetWeights() then
		local links = {}
		for i, id in ipairs(q.choices) do links[i] = linkOf(id) end
		local list, pick, _, pending, byValue = Gear.RankChoices(links)
		if pending then return nil, true end
		if pick then
			res = { quest = questID, choices = list, pick = pick, upgrade = list[pick].upgrade, value = byValue, entry = list[pick] }
		end
	end
	pickCache[questID] = res
	return wished(res or nil)
end

-- The cache keeps which quest offers the item; whether it is the pick there is
-- asked of QuestPick each time (its wish list pick can change between asks).
function Gear.ChoiceOf(itemID)
	itemID = tonumber(itemID)
	if not itemID then return nil end
	local hit = choiceCache[itemID]
	if hit == nil then
		local D = ns.ItemDB
		hit = false
		for _, s in ipairs(D and D.Sources(itemID) or {}) do
			if s.kind == "quest" then
				local q = D.Quest(s.quest)
				for _, c in ipairs(q and q.choices or {}) do
					if c == itemID then
						hit = { quest = q, questID = s.quest }
						break
					end
				end
				if hit then break end
			end
		end
		choiceCache[itemID] = hit
	end
	if not hit then return nil end
	local pick, pending = Gear.QuestPick(hit.questID)
	if pending then return nil end -- told once its item data loads
	return { quest = hit.quest, isPick = pick and pick.entry.id == itemID or false, pick = pick }
end

ns.On("GEAR_UPDATED", function()
	for k in pairs(pickCache) do pickCache[k] = nil end
	for k in pairs(choiceCache) do choiceCache[k] = nil end
end)
