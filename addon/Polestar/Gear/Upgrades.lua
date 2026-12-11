-- Upgrades within reach (#5076): quest rewards and dungeon drops ahead on the
-- character's route that beat what they currently wear, weighed with
-- Polestar.Gear.
--
--   Gear.RouteUpgrades(all) -> list, meta
--       list[i] = {
--           kind ("quest" | "dungeon"), item, link, name, slot, slotName,
--           delta, pct, flbis, empty, minLevel, score,
--           quest, questTitle, dungeon, dungeonName, boss,
--           guideId, guideTitle, chapter, step, stepNumber, otherTab, activeGuide,
--       }
--       meta = { noGuide = bool, pending = bool, routePending = bool }
--       Ordered in route order (active guide from live step, then later guides
--       on the route, then other open tabs and open dungeons); deduplicated by
--       item ID (keeping the earliest appearance). Cached until gear or route
--       state changes.

local ADDON, ns = ...

local Gear = ns.Gear
local L = ns.L

local type, ipairs, pairs, tonumber = type, ipairs, pairs, tonumber
local sort = table.sort

local SLOT_LABELS = {
	[1] = "Head",
	[2] = "Neck",
	[3] = "Shoulder",
	[5] = "Chest",
	[6] = "Waist",
	[7] = "Legs",
	[8] = "Feet",
	[9] = "Wrist",
	[10] = "Hands",
	[11] = "Ring",
	[12] = "Ring",
	[13] = "Trinket",
	[14] = "Trinket",
	[15] = "Back",
	[16] = "Main hand",
	[17] = "Off hand",
	[18] = "Ranged",
}

local function slotLabel(slot)
	local key = SLOT_LABELS[slot]
	return key and L[key] or ""
end

local function itemName(id)
	local N = ns.Names
	if N and N.Item then
		local n = N.Item(id)
		if type(n) == "string" and n ~= "" then return n end
	end
	local D = ns.ItemDB
	if D and D.ItemName then
		local n = D.ItemName(id)
		if type(n) == "string" and n ~= "" then return n end
	end
	return "#" .. id
end

-- Whether an item ahead on the route beats what is currently worn (ignoring
-- minLevel > player.level since the character will level up along the route).
-- -> r | nil, pending (bool)
local function evalUpgrade(itemID)
	local link = "item:" .. itemID
	local r = Gear.CompareToEquipped(link)
	if not r then return nil, false end
	if r.pending then return nil, true end
	if not (r.usable and not r.equipped and r.delta) then return nil, false end
	if r.empty then
		if r.delta >= 0 then return r, false end
		return nil, false
	end
	local minGain = r.flbis and (Gear.FLB_GAIN or 0.05) or 0
	if r.delta <= 0 or r.delta < minGain then return nil, false end
	local minPct = tonumber(ns.Get("gear.minUpgrade")) or 0
	if r.pct and r.pct < minPct then return nil, false end
	return r, false
end

local function betterEval(a, b)
	if (a.delta or 0) ~= (b.delta or 0) then return (a.delta or 0) > (b.delta or 0) end
	if (a.score or 0) ~= (b.score or 0) then return (a.score or 0) > (b.score or 0) end
	return (a.id or 0) < (b.id or 0)
end

local cacheAll, cacheReach, cacheMeta
local REACH_CHAPTERS = 2 -- current guide + next guide on the route

local function invalidate()
	cacheAll, cacheReach, cacheMeta = nil, nil, nil
end

function Gear.RouteUpgrades(all)
	if cacheAll then
		return all and cacheAll or cacheReach, cacheMeta
	end
	local Plan = ns.RoutePlan
	local ahead = Plan and Plan.Ahead and Plan.Ahead() or nil
	if not ahead then
		local empty = {}
		cacheAll, cacheReach, cacheMeta = empty, empty, { noGuide = true, pending = false, routePending = false, total = 0, reach = 0 }
		return empty, cacheMeta
	end
	if not (Gear.CanScore and Gear.CanScore()) then
		local empty = {}
		cacheAll, cacheReach, cacheMeta = empty, empty, { noGuide = false, pending = false, routePending = ahead.pending, total = 0, reach = 0 }
		return empty, cacheMeta
	end
	local C, E, G, DB, D = ns.Compat, ns.Engine, ns.Guides, ns.ItemDB, ns.Dungeons
	local player = C.GetPlayerInfo() or {}
	local skippedFlags = ns.CharState().skipped or {}
	local out, seenItem, seenQuest = {}, {}, {}
	local pending = false
	local order = 0

	local function push(itemID, r, info)
		if seenItem[itemID] then return end
		seenItem[itemID] = true
		order = order + 1
		out[#out + 1] = {
			kind = info.kind,
			order = order,
			item = itemID,
			link = "item:" .. itemID,
			name = itemName(itemID),
			slot = r.slot,
			slotName = slotLabel(r.slot),
			delta = r.delta,
			pct = r.pct,
			flbis = r.flbis,
			empty = r.empty,
			minLevel = r.minLevel,
			score = r.score,
			quest = info.quest,
			questTitle = info.questTitle,
			dungeon = info.dungeon,
			dungeonName = info.dungeonName,
			boss = info.boss,
			guideId = info.guideId,
			guideTitle = info.guideTitle,
			chapter = info.chapter,
			step = info.step,
			stepNumber = info.stepNumber,
			otherTab = info.otherTab,
			activeGuide = info.activeGuide,
		}
	end

	-- 1. Quest rewards along the route ahead (active route, then other open tabs).
	for _, entry in ipairs(ahead.guides or {}) do
		local g = entry.guide
		local steps = g and g.steps or {}
		local skip = skippedFlags[g.id] or {}
		for si = entry.startStep or 1, #steps do
			local step = steps[si]
			if step and not skip[si] and G.Matches(step.only, player) then
				local stepNum = E and E.StepNumberOf and E.StepNumberOf(g, si) or si
				for gi, goal in ipairs(step.goals or {}) do
					if goal.t == "turnin" and goal.quest and not skip[si .. ":" .. gi] and G.Matches(goal.only, player) then
						local q = goal.quest
						if not seenQuest[q] and not (C.IsQuestCompleted and C.IsQuestCompleted(q)) then
							seenQuest[q] = true
							local qRec = DB and DB.Quest and DB.Quest(q)
							if qRec then
								local info = {
									kind = "quest",
									quest = q,
									questTitle = goal.title or qRec.name or (C.GetQuestTitle and C.GetQuestTitle(q)) or ("#" .. q),
									guideId = g.id,
									guideTitle = g.title or g.id,
									chapter = entry.chapter,
									step = si,
									stepNumber = stepNum,
									otherTab = entry.otherTab,
									activeGuide = (entry.chapter == 1 and not entry.otherTab),
								}
								-- Best upgrade among reward choices (player picks one).
								local bestChoice
								for _, itemID in ipairs(qRec.choices or {}) do
									local r, p = evalUpgrade(itemID)
									if p then pending = true end
									if r then
										local cand = { id = itemID, r = r, delta = r.delta, score = r.score }
										if not bestChoice or betterEval(cand, bestChoice) then bestChoice = cand end
									end
								end
								if bestChoice then push(bestChoice.id, bestChoice.r, info) end
								-- Fixed quest rewards (player receives all).
								for _, itemID in ipairs(qRec.items or {}) do
									local r, p = evalUpgrade(itemID)
									if p then pending = true end
									if r then push(itemID, r, info) end
								end
							end
						end
					end
				end
			end
		end
	end

	-- 2. Dungeon boss drops for dungeons open in a tab.
	if D and D.Get and D.Bosses and D.Meta and D.Meta() then
		for _, key in ipairs(ahead.dungeons or {}) do
			local d = D.Get(key)
			if d then
				for _, boss in ipairs(D.Bosses(key) or {}) do
					for _, itemID in ipairs(boss.loot or {}) do
						local r, p = evalUpgrade(itemID)
						if p then pending = true end
						if r then
							push(itemID, r, {
								kind = "dungeon",
								dungeon = key,
								dungeonName = d.name or key,
								boss = boss.name,
								guideId = key,
								guideTitle = d.name or key,
								chapter = 999,
								step = boss.order or 0,
								stepNumber = boss.order or 0,
								otherTab = true,
								activeGuide = false,
							})
						end
					end
				end
			end
		end
	end

	sort(out, function(a, b)
		if a.otherTab ~= b.otherTab then return not a.otherTab end
		if a.chapter ~= b.chapter then return a.chapter < b.chapter end
		if a.step ~= b.step then return a.step < b.step end
		if (a.delta or 0) ~= (b.delta or 0) then return (a.delta or 0) > (b.delta or 0) end
		return a.order < b.order
	end)

	local reach = {}
	for _, u in ipairs(out) do
		if u.kind == "dungeon" or (not u.otherTab and (u.chapter or 1) <= REACH_CHAPTERS) or (u.otherTab and (u.chapter or 1) == 1) then
			reach[#reach + 1] = u
		end
	end

	local meta = { noGuide = false, pending = pending, routePending = ahead.pending, total = #out, reach = #reach }
	if not pending then cacheAll, cacheReach, cacheMeta = out, reach, meta end
	return all and out or reach, meta
end

ns.On("GEAR_UPDATED", invalidate)
ns.On("GUIDE_CHANGED", invalidate)
ns.On("STEP_CHANGED", invalidate)
ns.On("STEP_UPDATED", invalidate)
ns.On("ITEMDB_LOADED", invalidate)
