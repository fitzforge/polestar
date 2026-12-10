-- Read-only hand-in planning over the guide chains open in tabs: the active
-- tab's first, then the others' and the dungeons open in a tab. Inspecting
-- another step must never change this answer or the player's progress.
local ADDON, ns = ...
local L = ns.L
local Plan = {}
ns.RoutePlan = Plan
local plans = {} -- guide -> its route (build), until Plan.Invalidate
local others -- the other tabs' routes and the open dungeons' quests (elsewhere), until Plan.Invalidate
local uses = {} -- guide -> its chain's quests (chainQuests; false: it can't say), until Plan.Invalidate
local chainQuests -- all quests a guide's chain uses, including every unchosen option
local NONE = {}
local logReady = false -- QUEST_LOG_REFRESH seen this session: an empty log before it is reload noise, not empty carried quests

local function nextGuide(g, player)
	local G = ns.Guides
	if not g.nextChoices then
		local target = g.next and G.Get(g.next)
		if target and not G.GuideMatches(target, player) then return nil, false end
		return g.next, false
	end
	local options, remembered = {}, (ns.CharState().routes or {})[g.id]
	local unloaded, conditional = false, false
	for _, id in ipairs(g.nextChoices) do
		local target = G.Get(id)
		-- An option with `when` (nextWhen) is decided at the hand-off, on the
		-- character as they are then: not yet known here.
		local cond = g.nextWhen ~= nil and g.nextWhen[id] ~= nil
		-- An experimental offer (Guides.ExperimentalOffer) is the route only
		-- once taken: chosen, and its guide in (Engine, Own.offerTaken).
		if G.ExperimentalOffer(g, id) then
			if id == remembered and target and not cond then return id, false end
		elseif not target and G.OtherSidePart(g, id) then -- the other faction's guide (Guides.OtherSidePart): not this route
		elseif not target then
			unloaded = true
			if id == remembered and not cond then return id, false end
		elseif G.GuideMatches(target, player) then
			options[#options + 1] = id
			if cond then conditional = true end
			if id == remembered and not cond then return id, false end
		end
	end
	-- A missing option may apply to this character. Do not silently choose
	-- the only loaded branch and promise its hand-ins as the selected route.
	if unloaded then return nil, false, true end
	if conditional then return nil, true end
	if #options == 1 then return options[1], false end
	-- A recommendation can depend on where the player stands. Do not promise
	-- a hand-in in a branch that has not actually been chosen yet.
	return nil, #options > 1
end

-- The first guide of g's chain: its unambiguous predecessors walked back.
-- Unrelated open tabs and unchosen branches do not count as this route.
local function firstOf(g, player)
	local G, first, before = ns.Guides, g, {}
	while first and not before[first.id] do
		before[first.id] = true
		local predecessor, ambiguous
		for _, h in ipairs(G.List()) do
			local p = G.Get(h.id)
			if p and p.id ~= first.id and G.GuideMatches(p, player) and nextGuide(p, player) == first.id then
				if predecessor then ambiguous = true; break end
				predecessor = p
			end
		end
		if ambiguous or not predecessor or before[predecessor.id] then break end
		first = predecessor
	end
	return first
end

local function build(active)
	local G, player = ns.Guides, ns.Compat.GetPlayerInfo() or {}
	local route, seen = {}, {}
	-- Include unambiguous predecessors to identify an already-passed hand-in.
	local current, pending, missing = firstOf(active, player), false, false
	while current and not seen[current.id] do
		seen[current.id] = #route + 1
		route[#route + 1] = current
		local id, unloaded
		id, pending, unloaded = nextGuide(current, player)
		current = id and G.Get(id) or nil
		if unloaded or (id and not current) then missing = true end
	end
	-- carried: quest -> the later guide that hands it in, from the compiled
	-- `carriedTo` on the route's quest work: known even where the plan
	-- cannot reach that guide (not loaded, a choice to make, another race's).
	-- opens: quest -> the accepts of the route that need it first (their
	-- `pre` or `preAny`), as { chapter, step }.
	-- used: quest -> non-turnin goals of the route that work on it
	-- (`goal.quest`), as { chapter, step, goal, guide }.
	local index, carried, opens, used = {}, {}, {}, {}
	for chapter, g in ipairs(route) do
		for si, step in ipairs(G.ReadSteps(g) or NONE) do
			if G.Matches(step.only, player) then
				for gi, goal in ipairs(step.goals or NONE) do
					if goal.t == "turnin" and goal.quest and G.Matches(goal.only, player) then
						local entries = index[goal.quest] or {}
						index[goal.quest] = entries
						entries[#entries + 1] = { guide = g.id, title = g.title, step = si, goal = gi,
							chapter = chapter, optional = goal.optional or step.optional or false }
					elseif goal.quest and G.Matches(goal.only, player) then
						if goal.carriedTo and not carried[goal.quest] then carried[goal.quest] = goal.carriedTo end
						local entries = used[goal.quest] or {}
						used[goal.quest] = entries
						entries[#entries + 1] = { guide = g.id, chapter = chapter, step = si, goal = gi }
					end
					if goal.t == "accept" and G.Matches(goal.only, player) then
						if goal.pre then
							for _, q in ipairs(goal.pre) do
								local entries = opens[q] or {}
								opens[q] = entries
								entries[#entries + 1] = { chapter = chapter, step = si }
							end
						end
						if goal.preAny then
							for _, q in ipairs(goal.preAny) do
								local entries = opens[q] or {}
								opens[q] = entries
								entries[#entries + 1] = { chapter = chapter, step = si }
							end
						end
					end
				end
			end
		end
	end
	return { active = active, route = route, chapter = seen[active.id], seen = seen, index = index, carried = carried, opens = opens, used = used, pending = pending, missing = missing }
end

local function planOf(g)
	local p = plans[g]
	if not p then
		p = build(g)
		plans[g] = p
	end
	return p
end

function Plan.Invalidate() plans, others, uses = {}, nil, {} end

local function copy(entry, status)
	local out = {}
	for k, v in pairs(entry) do out[k] = v end
	out.status = status
	return out
end

-- One route's answer for questId, its guide's live step `step` (nil: that
-- chapter is complete).
local function turnIn(plan, questId, step)
	step = step or math.huge
	local past, skipped
	local flags = ns.CharState().skipped or {}
	for _, entry in ipairs(plan.index[questId] or {}) do
		local s = flags[entry.guide] or {}
		local isSkipped = s[entry.step] or s[entry.step .. ":" .. entry.goal]
		local behind = entry.chapter < plan.chapter or (entry.chapter == plan.chapter and entry.step < step)
		if isSkipped then skipped = entry
		elseif behind then past = entry
		else
			return copy(entry, entry.chapter > plan.chapter and "later" or (entry.step == step and "now" or "future"))
		end
	end
	local entry = past or skipped
	if entry then return copy(entry, past and "missed" or "skipped") end
	-- Handed in by a later guide the plan does not reach: said as such, never
	-- as "no turn-in" (prefer keeping a quest to calling it unneeded).
	local to = plan.carried[questId]
	if to then
		local later = ns.Guides.Get(to)
		return { status = "later", guide = to, title = later and later.title or nil, carried = true }
	end
	-- A choice can only hold a quest an option takes, works, hands in or
	-- names. A quest no option uses is off-route whichever way is chosen
	-- (ttik3r's #3766); an unloaded chain still cannot say.
	if plan.pending and not plan.missing then
		local all = chainQuests(plan.active)
		if all and not all[questId] then return { status = "unplanned" } end
	end
	return { status = plan.pending and "choice" or plan.missing and "unloaded" or "unplanned" }
end

-- Allocation-free status check matching turnIn for CheckCarried signatures.
local function turnInStatus(plan, questId, step)
	step = step or math.huge
	local past, skipped
	local flags = ns.CharState().skipped
	local entries = plan.index[questId]
	if entries then
		for i = 1, #entries do
			local entry = entries[i]
			local s = flags and flags[entry.guide]
			local isSkipped = s and (s[entry.step] or s[entry.step .. ":" .. entry.goal])
			local behind = entry.chapter < plan.chapter or (entry.chapter == plan.chapter and entry.step < step)
			if isSkipped then skipped = true
			elseif behind then past = true
			else
				return entry.chapter > plan.chapter and "later" or (entry.step == step and "now" or "future")
			end
		end
	end
	if past then return "missed" end
	if skipped then return "skipped" end
	if plan.carried[questId] then return "later" end
	if plan.pending and not plan.missing then
		local all = chainQuests(plan.active)
		if all and not all[questId] then return "unplanned" end
	end
	return plan.pending and "choice" or plan.missing and "unloaded" or "unplanned"
end

local function leveling(g) return (g.category or "Leveling") == "Leveling" end

-- The open tabs but the active one, the leveling ones first: routes = { {
-- plan, live, leveling } }; and dungeons = quest -> { key, title }: the page
-- quests of each dungeon whose pick-up or hand-in guide is open in a tab
-- (the active one too), the quests its hand-in plan (Dungeons.HandinPlan)
-- takes from the log and turns in after the run. Read only while the
-- dungeon data is loaded already (a dungeon's guide in a tab loaded it):
-- this never loads the Codex.
local function elsewhere(active)
	if others then return others end
	local E, D = ns.Engine, ns.Dungeons
	local tabs = E.TabLiveSteps and E.TabLiveSteps() or {}
	local routes, keys, quests = {}, {}, {}
	for pass = 1, 2 do
		for _, t in ipairs(tabs) do
			local g = t.guide
			if g and leveling(g) == (pass == 1) then
				if g.id ~= active.id then routes[#routes + 1] = { plan = planOf(g), live = t.live, leveling = pass == 1 } end
				local lk = g.lookup
				if lk and (lk.kind == "pickup" or lk.kind == "handin") and lk.id ~= nil then keys[#keys + 1] = { key = lk.id, handin = lk.kind == "handin" } end
				-- Several dungeons' pick-up or hand-in guide (Dungeons.PickupsGuide, HandinsGuide): each of them.
				if lk and (lk.kind == "pickups" or lk.kind == "handins") and type(lk.id) == "string" then
					for k in lk.id:gmatch("[^,]+") do keys[#keys + 1] = { key = k, handin = lk.kind == "handins" } end
				end
			end
		end
	end
	if #keys > 0 and D and D.Meta and D.Meta() then
		for _, k in ipairs(keys) do
			local d = D.Get(k.key)
			if d then
				local title = L["%s: hand in the quests"]:format(d.name)
				for _, pq in ipairs(D.Quests(k.key)) do
					local q = quests[pq.id]
					if not q then quests[pq.id] = { key = k.key, title = title, handin = k.handin }
					elseif k.handin then q.handin = true end
				end
			end
		end
	end
	others = { routes = routes, dungeons = quests, dungeonKeys = keys }
	return others
end

-- Guides and open dungeons ahead on the active route (and other open tabs),
-- for planners that look ahead along the route (Gear/Upgrades.lua, #5076).
-- -> { guides = { { guide, chapter, startStep, otherTab }, ... },
--      dungeons = { key, ... }, pending = bool } | nil (no active guide)
function Plan.Ahead()
	local E = ns.Engine
	local active = E and E.GetGuide and E.GetGuide()
	if not active then return nil end
	local plan = planOf(active)
	local live = (E.GetLiveStep and E.GetLiveStep()) or (E.GetStepIndex and E.GetStepIndex()) or 1
	local guides, seenGuide = {}, {}
	local function addChain(p, startStep, otherTab)
		for ch = p.chapter or 1, #(p.route or {}) do
			local g = p.route[ch]
			if g and not seenGuide[g.id] then
				seenGuide[g.id] = true
				guides[#guides + 1] = {
					guide = g,
					chapter = ch - (p.chapter or 1) + 1,
					startStep = ch == (p.chapter or 1) and (startStep or 1) or 1,
					otherTab = otherTab or false,
				}
			end
		end
	end
	addChain(plan, live, false)
	local o = elsewhere(active)
	for _, route in ipairs(o.routes) do
		addChain(route.plan, route.live or 1, true)
	end
	local dungeons, seenDungeon = {}, {}
	for _, k in ipairs(o.dungeonKeys or {}) do
		if k.key and not seenDungeon[k.key] then
			seenDungeon[k.key] = true
			dungeons[#dungeons + 1] = k.key
		end
	end
	return { guides = guides, dungeons = dungeons, pending = (plan.pending or plan.missing) and true or false }
end

local AHEAD = { now = true, future = true, later = true }
local OPEN = { choice = true, unloaded = true }

-- The active tab's route answers first. A quest it doesn't hand in ahead is
-- "other" (via: that route's status) when another open tab's route or a
-- dungeon open in a tab still hands it in: a dungeon's pick-up guide never
-- hands in what the leveling guide or the dungeon's hand-in guide does
-- (#1830). Else a route still to settle can't say ("choice", "unloaded");
-- else a passed or skipped hand-in, the leveling routes' word first.
function Plan.GetTurnIn(questId)
	local E = ns.Engine
	local active = E and E.GetGuide and E.GetGuide()
	if not active then return { status = "noGuide" } end
	local step
	if E.GetLiveStep then step = E.GetLiveStep() else step = E.GetStepIndex() end
	local r = turnIn(planOf(active), questId, step)
	if AHEAD[r.status] then return r end
	local o, seen = elsewhere(active), {}
	for i, route in ipairs(o.routes) do
		local x = turnIn(route.plan, questId, route.live)
		if AHEAD[x.status] then
			local out = copy(x, "other")
			out.via = x.status
			return out
		end
		seen[i] = x
	end
	local dg = o.dungeons[questId]
	if dg then return { status = "other", title = dg.title, dungeon = dg.key, pickupOnly = not dg.handin or nil } end
	local order = {}
	if leveling(active) then order[1] = r end
	for i, route in ipairs(o.routes) do
		if route.leveling then order[#order + 1] = seen[i] end
	end
	if not leveling(active) then order[#order + 1] = r end
	for i, route in ipairs(o.routes) do
		if not route.leveling then order[#order + 1] = seen[i] end
	end
	for _, x in ipairs(order) do
		if OPEN[x.status] then return x end
	end
	for _, x in ipairs(order) do
		if x.status ~= "unplanned" then return x end
	end
	return r
end

local function keptFor(r)
	if r.status == "later" and type(r.guide) == "string" then return r.guide, r.title or r.guide end
end

-- The later guide quest q, in the log, is kept for (#3390): a guide of the
-- route after the active one hands it in (GetTurnIn's "later"). The Booty
-- Bay quests the Stranglethorn guide takes for the next one's Wild Shore
-- stop. -> that guide's id and title (its id when it has none), or nil (not
-- in the log, handed in by the active guide, or by no guide of the route).
function Plan.KeptFor(q)
	local C = ns.Compat
	if not (q and C and C.IsOnQuest and C.IsOnQuest(q)) then return nil end
	return keptFor(Plan.GetTurnIn(q))
end

-- Whether the route still hands quest q in ahead (this guide's live step on,
-- or a later guide's): a quest that left the log is one the player may take
-- again (Engine, Own.retakeAsk, #3390).
function Plan.StillHandsIn(q)
	local r = q and Plan.GetTurnIn(q)
	return r ~= nil and AHEAD[r.status] == true
end

-- The quests in the log a guide after guide `id` in its route hands in, guide `id` done (#5156: Stranglethorn
-- Vale (35-36) ends with Raptor Mastery and Troll Witchery taken for the 40-50 Stranglethorn guide): the route's
-- hand-ins in the guides after it, else the compiled `carriedTo` of its quest work where the plan does not
-- reach that guide. -> { { quest, title, guideId }, ... } in log order (guideId: the guide that hands it in).
function Plan.CarriedOn(id)
	local C, g, out = ns.Compat, id and ns.Guides.Get(id), {}
	if not g then return out end
	local plan = planOf(g)
	for _, q in ipairs(C.GetLogQuests() or {}) do
		local r = turnIn(plan, q, nil)
		if r.status == "later" and type(r.guide) == "string" then
			out[#out + 1] = { quest = q, title = C.GetQuestTitle(q), guideId = r.guide }
		end
	end
	return out
end

function Plan.Describe(result)
	local r = result or { status = "noGuide" }
	local E = ns.Engine
	local active = E and E.GetGuide and E.GetGuide()
	-- The step as the player counts it in its guide (#942: steps not theirs left out).
	local g = r.guide and ns.Guides and ns.Guides.Get and ns.Guides.Get(r.guide) or active
	local n = r.step and E and E.StepNumberOf and g and (E.StepNumberOf(g, r.step)) or r.step
	local where = n and L["step %d"]:format(n) or nil
	-- A hand-in a later guide makes beyond the plan (`carried`) has no step: the guide alone;
	-- one a dungeon open in a tab makes after the run (`dungeon`): its hand-in guide's title.
	if (r.guide and (not active or active.id ~= r.guide)) or (r.dungeon and r.title) then
		where = where and L["%s · %s"]:format(r.title or r.guide, where) or (r.title or r.guide)
	end
	where = where or ""
	local text
	-- A numbered step can visit several NPCs. Being on that step does not
	-- mean this hand-in is the current interaction or that we should navigate.
	if r.status == "now" then text = L["Turn in at this step · %s"]:format(where)
	-- A dungeon quest only its pick-up guide covers: no open guide hands it
	-- in; the dungeon's hand-in guide (r.title) is the one that would.
	elseif r.pickupOnly then text = L["%s · %s"]:format(L["No turn-in in this route"], where)
	elseif r.status == "future" or r.status == "later" or r.status == "other" then text = L["Turn in at %s"]:format(where)
	elseif r.status == "missed" then text = L["Earlier turn-in · %s — check"]:format(where)
	elseif r.status == "skipped" then text = L["Skipped turn-in · %s — check"]:format(where)
	elseif r.status == "choice" then text = L["Turn-in plan depends on your next route choice"]
	elseif r.status == "unloaded" then text = L["Next guide is not loaded; turn-in plan unavailable"]
	elseif r.status == "unplanned" then text = L["No turn-in in this route"]
	else text = L["Select a guide to see its turn-in plan"] end
	if r.optional then text = L["%s (optional)"]:format(text) end
	return text
end

---------------------------------------------------------------------------
-- Room in the quest log: what the route never hands in, and what an accept
-- step would push past the log's cap. Nothing here abandons anything.
---------------------------------------------------------------------------

local NEVER = { missed = true, skipped = true, unplanned = true }

-- Grey for the character now: no experience any more (Compat.IsQuestTrivial,
-- as Skip grey quests reads it).
local function grey(C, q, level)
	local qlvl = level and C.GetQuestLevel and C.GetQuestLevel(q)
	return qlvl and C.IsQuestTrivial(qlvl, level) or false
end

-- The quests in the log no open route needs: { { quest, title, status
-- = "missed" | "skipped" | "unplanned" | "grey" }, ... } in log order; nil
-- while the plan cannot say (no guide, a log quest used by an unchosen
-- route option, or a guide not loaded). Quests no option uses can be listed
-- while a choice is ahead. Those it never hands in, and the grey ones it doesn't hand in
-- in this chapter (one it does is still worth its reward or its chain);
-- "grey" wins over the other three. A grey quest a later guide hands in
-- is listed only when that guide leaves it out too (Skip grey quests on and
-- nothing on its chain needs it: Engine.GreyLeftOut); a quest a later guide
-- hands in beyond the plan's reach (`carriedTo`) is "later", not unplanned.
-- A quest another open tab's route or a dungeon open in a tab hands in
-- ("other", GetTurnIn) is never listed, but for a grey one that route hands
-- in in a later chapter which leaves it out too, as above. Nor is one an
-- accept still ahead on the active route needs first (its `pre` or
-- `preAny`, Plan.OpensAhead): abandoning it would close that accept and send
-- the player back for it (#3132: the Azshara guide's Feralas lead-ins).
-- Whether a guide the player previously visited and left (closedTabs, recent,
-- manual or skipped progress, outside the active route) takes or hands in
-- quest q. -> that guide's title, or nil.
local function guideUsesQuest(g, q, player)
	local G = ns.Guides
	for _, step in ipairs(g and G.ReadSteps(g) or NONE) do
		if G.Matches(step.only, player) then
			for _, goal in ipairs(step.goals or NONE) do
				if goal.quest == q and G.Matches(goal.only, player) then return true end
			end
		end
	end
	return false
end

local function leftGuideFor(q, active, plan, player)
	local G, cs = ns.Guides, ns.CharState and ns.CharState()
	if not (G and G.Get and type(cs) == "table") then return nil end
	local tried = {}
	local function check(id)
		if type(id) ~= "string" or tried[id] or id == active.id or (plan.seen and plan.seen[id]) then return nil end
		tried[id] = true
		local g = G.Get(id)
		if g and G.GuideMatches(g, player) and guideUsesQuest(g, q, player) then return g.title or g.id end
		return nil
	end
	for _, entry in ipairs(type(cs.closedTabs) == "table" and cs.closedTabs or {}) do
		local hit = check(type(entry) == "table" and entry.guideId or entry)
		if hit then return hit end
	end
	for _, id in ipairs(type(cs.recent) == "table" and cs.recent or {}) do
		local hit = check(id)
		if hit then return hit end
	end
	for id in pairs(type(cs.manual) == "table" and cs.manual or {}) do
		local hit = check(id)
		if hit then return hit end
	end
	for id in pairs(type(cs.skipped) == "table" and cs.skipped or {}) do
		local hit = check(id)
		if hit then return hit end
	end
	return nil
end

-- Whether any non-skipped work goal on a route at or after `step` uses quest
-- q. With `isGrey`, skips later chapters that GreyLeftOut drops.
local function usedInPlan(plan, q, step, isGrey, level)
	step = step or math.huge
	local flags = ns.CharState().skipped or {}
	local E = ns.Engine
	for _, at in ipairs(plan.used and plan.used[q] or {}) do
		if at.chapter > plan.chapter or (at.chapter == plan.chapter and at.step >= step) then
			local s = flags[at.guide] or {}
			if not (s[at.step] or s[at.step .. ":" .. at.goal]) then
				if not (isGrey and at.chapter > plan.chapter and E and E.GreyLeftOut and E.GreyLeftOut(at.guide, q, level)) then
					return true
				end
			end
		end
	end
	return false
end

-- Whether a later step on the active route or another open tab uses quest q
-- (non-turnin work goals, #5077).
function Plan.UsedAhead(q, isGrey)
	local E = ns.Engine
	local active = E and E.GetGuide and E.GetGuide()
	if not active then return false end
	local step = E.GetLiveStep and E.GetLiveStep() or (E.GetStepIndex and E.GetStepIndex())
	local level = (ns.Compat.GetPlayerInfo() or {}).level
	if usedInPlan(planOf(active), q, step, isGrey, level) then return true end
	for _, route in ipairs(elsewhere(active).routes) do
		if usedInPlan(route.plan, q, route.live, isGrey, level) then return true end
	end
	return false
end

function Plan.Unneeded()
	local C, E, out = ns.Compat, ns.Engine, {}
	local player = C.GetPlayerInfo() or {}
	local level = player.level
	local active = E and E.GetGuide and E.GetGuide()
	local plan = active and planOf(active) or nil
	for _, q in ipairs(C.GetLogQuests() or {}) do
		local r = Plan.GetTurnIn(q)
		if r.status == "noGuide" or r.status == "choice" or r.status == "unloaded" then return nil end
		local status = r.status
		if NEVER[status] and grey(C, q, level) then
			status = "grey"
		elseif (status == "later" or (status == "other" and r.via == "later")) and grey(C, q, level) and E and E.GreyLeftOut and E.GreyLeftOut(r.guide, q, level) then
			status = "grey"
		end
		if (NEVER[status] or status == "grey") and not Plan.OpensAhead(q) and not Plan.UsedAhead(q, status == "grey") then
			local guideTitle = r.guide and active and r.guide ~= active.id and (r.title or r.guide) or nil
			local fromGuide = (status == "unplanned" or (status == "grey" and r.status == "unplanned"))
				and active and plan and leftGuideFor(q, active, plan, player) or nil
			out[#out + 1] = {
				quest = q,
				title = C.GetQuestTitle(q),
				status = status,
				guide = guideTitle,
				fromGuide = fromGuide,
			}
		end
	end
	return out
end

-- Whether guide g has an accept of quest q for this character: the title
-- the accept gives q (false when it gives none), else nil.
local function acceptIn(g, q, player)
	local G = ns.Guides
	if not g then return nil end
	local steps, fresh = G.Peek(g.id)
	local found
	for _, step in ipairs(steps or NONE) do
		if G.Matches(step.only, player) then
			for _, goal in ipairs(step.goals or NONE) do
				if goal.t == "accept" and goal.quest == q and G.Matches(goal.only, player) then
					found = goal.title or false
					break
				end
			end
		end
		if found ~= nil then break end
	end
	G.Unpeek(g.id, fresh)
	return found
end

-- The guide of the active tab's route that takes quest q (the Engine's
-- "Not for you" line, #4158): the active guide when it has an accept of q,
-- else the nearest guide before it on the route that does, else the first
-- one after it. Looked up when asked, once per quest until Plan.Invalidate.
-- -> its id, its title (its id when it has none) and the title its accept
-- gives q (nil when it gives none), or nil (no guide of the route takes q,
-- or no guide open).
function Plan.TakenIn(q)
	local E, G = ns.Engine, ns.Guides
	local active = E and E.GetGuide and E.GetGuide()
	if not (active and q) then return nil end
	local plan = planOf(active)
	plan.taken = plan.taken or {}
	local hit = plan.taken[q]
	if hit == nil then
		hit = false
		local here = plan.chapter or 0
		local order = {}
		for id, ch in pairs(plan.seen) do
			if id ~= active.id then order[#order + 1] = { id = id, ch = ch } end
		end
		-- Before the active guide nearest first, then after it in route order.
		table.sort(order, function(a, b)
			local ab, bb = a.ch < here, b.ch < here
			if ab ~= bb then return ab end
			if ab then return a.ch > b.ch end
			return a.ch < b.ch
		end)
		table.insert(order, 1, { id = active.id })
		local player = ns.Compat.GetPlayerInfo() or {}
		for _, o in ipairs(order) do
			local g = o.id == active.id and active or G.Get(o.id)
			local title = g and acceptIn(g, q, player)
			if title ~= nil then
				hit = { guide = o.id, title = g.title or o.id, quest = title or nil }
				break
			end
		end
		plan.taken[q] = hit
	end
	if not hit then return nil end
	return hit.guide, hit.title, hit.quest
end

-- Whether an accept on the active tab's route, at its live step or after it,
-- needs quest q first (the accept's `pre` or `preAny`).
function Plan.OpensAhead(q)
	local E = ns.Engine
	local active = E and E.GetGuide and E.GetGuide()
	if not active then return false end
	local plan = planOf(active)
	local step
	if E.GetLiveStep then step = E.GetLiveStep() else step = E.GetStepIndex() end
	step = step or math.huge
	for _, at in ipairs(plan.opens[q] or {}) do
		if at.chapter > plan.chapter or (at.chapter == plan.chapter and at.step >= step) then return true end
	end
	return false
end

-- The live step's open accepts would not fit in the log: { take, free,
-- drop = { { quest, title }, ... } }, else nil. take and free compare the
-- accepts and slots available through the worst shortfall. drop names
-- enough quests to make room: the ones no open route needs
-- (Unneeded), then the ones this route hands in last, never one the live
-- step needs nor one only another tab's route or a dungeon hands in.
function Plan.LogOverflow()
	local E, C = ns.Engine, ns.Compat
	local live = E and E.GetLiveStep and E.GetLiveStep()
	local view = live and E.GetStepView(live, true)
	if not view then return nil end
	local log = C.GetLogQuests() or {}
	local free = (C.GetLogCap() or 40) - #log
	local here, inLog = {}, {}
	for _, q in ipairs(log) do inLog[q] = true end
	local take, want = 0, 0
	local blockingTake, blockingFree
	-- A ready hand-in frees its slot once, for pickups after it in goal order.
	-- Keep the largest shortfall: a later hand-in cannot unblock an earlier pickup.
	for _, g in ipairs(view.goals or {}) do
		local q = g.quest
		if q then here[q] = true end
		if q and (g.status == "active" or g.status == "pending") then
			if g.t == "turnin" and inLog[q] and C.IsQuestReadyForTurnIn(q) then
				inLog[q] = nil
				free = free + 1
			elseif g.t == "accept" and not C.IsOnQuest(q) then
				take = take + 1
				local shortfall = take - free
				if shortfall > want then
					want, blockingTake, blockingFree = shortfall, take, math.max(free, 0)
				end
			end
		end
	end
	if want == 0 then return nil end
	local drop = {}
	-- here: the live step's quests, then each one named, so a grey quest
	-- handed in later (Unneeded lists it) is not named twice.
	for _, u in ipairs(Plan.Unneeded() or {}) do
		if #drop < want and not here[u.quest] then
			drop[#drop + 1] = { quest = u.quest, title = u.title }
			here[u.quest] = true
		end
	end
	if #drop < want then
		local later = {}
		for _, q in ipairs(log) do
			local r = Plan.GetTurnIn(q)
			if not here[q] and (r.status == "future" or r.status == "later") then
				-- A hand-in beyond the plan (`carried`) comes after every planned one.
				later[#later + 1] = { quest = q, title = C.GetQuestTitle(q), chapter = r.chapter or math.huge, step = r.step or 0 }
			end
		end
		table.sort(later, function(a, b)
			if a.chapter ~= b.chapter then return a.chapter > b.chapter end
			return a.step > b.step
		end)
		for i = 1, #later do
			if #drop >= want then break end
			drop[#drop + 1] = { quest = later[i].quest, title = later[i].title }
		end
	end
	return { take = blockingTake, free = blockingFree, drop = drop }
end

---------------------------------------------------------------------------
-- Finished quests in the log: all of them for the Quest room and its hand-in
-- guide (Plan.Carried(true)), the ones no open route hands in (Plan.Carried), and
-- the ones a jump to another guide would leave (Plan.LeftBehind: the guide
-- menu's Load and the engine's outlevelled suggestion). Nothing here hands
-- in or abandons anything.
---------------------------------------------------------------------------

-- QUEST_TURNED_IN can arrive before the quest log loses the quest. Hold that
-- stale entry briefly; accepting the repeatable again starts a new attempt.
local turned = {}

local function finished(q)
	local C = ns.Compat
	if C.IsQuestReadyForTurnIn(q) then return true end
	if C.GetQuestObjectives(q) ~= nil then return false end
	-- Some clients never mark a plain delivery complete. Require the Codex
	-- to confirm there are no objectives; missing log data alone is not proof.
	local rec = ns.Codex and ns.Codex.Quest(q)
	return rec ~= nil and #(rec.objectives or {}) == 0
end

-- The ready, non-failed quests in the current log, once each, in log order.
-- With a quest id, consider just that log entry.
-- Completion history is not readiness: a repeatable can be ready again.
function Plan.Ready(quest)
	local C, out, seen, now = ns.Compat, {}, {}, GetTime()
	for q, untilTime in pairs(turned) do if untilTime <= now then turned[q] = nil end end
	for _, q in ipairs(C.GetLogQuests(quest and { [quest] = true }) or {}) do
		if not seen[q] and not turned[q] and not C.IsQuestFailed(q) and finished(q) then
			out[#out + 1], seen[q] = q, true
		end
	end
	return out
end

ns.RegisterEvent("QUEST_ACCEPTED", function(_, a, b)
	local q = b or a
	if q then turned[q] = nil end
end)
ns.RegisterEvent("QUEST_TURNED_IN", function(_, q)
	if q then turned[q] = GetTime() + 10 end
end)

-- What handing quest q in gives the character now: the Codex's full reward
-- times Levels.Share for the level gap; nil when the Codex has no XP for it.
local function xpNow(C, q, level)
	local X, Lv = ns.Codex, ns.Levels
	local rec = X and X.Quest and X.Quest(q)
	if not (rec and rec.xp and Lv and Lv.Share) then return nil end
	local qlvl = C.GetQuestLevel and C.GetQuestLevel(q) or rec.level
	return math.floor(rec.xp * Lv.Share(level or 1, qlvl) + 0.5)
end

-- What Plan.Carried() last answered (its quest ids and count waiting on a
-- route choice, "?" when it could not say; nil: never asked), for
-- CARRIED_CHANGED below. Reading every ready quest with Carried(true) must
-- not replace this off-route row's answer.
local carriedSig

local sigLog, sigIds, sigSeen, sigRoute = {}, {}, {}, {}
local function carriedStatus(active, plan, step, o, questId)
	local rs = turnInStatus(plan, questId, step)
	if AHEAD[rs] then return rs end
	local routes = o.routes
	local nRoutes = #routes
	for i = 1, nRoutes do
		local route = routes[i]
		local xs = turnInStatus(route.plan, questId, route.live)
		if AHEAD[xs] then return "other" end
		sigRoute[i] = xs
	end
	local dg = o.dungeons[questId]
	if dg then return "other", not dg.handin end
	local actLvl = leveling(active)
	if actLvl and OPEN[rs] then return rs end
	for i = 1, nRoutes do
		if routes[i].leveling and OPEN[sigRoute[i]] then return sigRoute[i] end
	end
	if not actLvl and OPEN[rs] then return rs end
	for i = 1, nRoutes do
		if not routes[i].leveling and OPEN[sigRoute[i]] then return sigRoute[i] end
	end
	return "unplanned"
end

-- Lightweight carried signature matching Plan.Carried()'s carriedSig without
-- building display rows, reading quest titles, or unpacking Codex quest data.
local function carriedSignature(active)
	local C, E = ns.Compat, ns.Engine
	local now = GetTime()
	for q, untilTime in pairs(turned) do if untilTime <= now then turned[q] = nil end end
	local log = C.GetLogQuests(nil, sigLog) or {}
	local step = E.GetLiveStep and E.GetLiveStep() or E.GetStepIndex()
	local plan, o
	local n, waiting = 0, 0
	for i = 1, #log do
		local q = log[i]
		if not sigSeen[q] and not turned[q] and not C.IsQuestFailed(q) and finished(q) then
			sigSeen[q] = true
			if not plan then
				plan = planOf(active)
				o = elsewhere(active)
			end
			local status, pickupOnly = carriedStatus(active, plan, step, o, q)
			if status == "unloaded" then
				for k in pairs(sigSeen) do sigSeen[k] = nil end
				return "?"
			end
			if status == "choice" then
				waiting = waiting + 1
			elseif NEVER[status] or pickupOnly then
				n = n + 1
				sigIds[n] = q
			end
		end
	end
	for k in pairs(sigSeen) do sigSeen[k] = nil end
	if n == 0 and waiting == 0 then return "/0" end
	return table.concat(sigIds, ",", 1, n) .. "/" .. waiting
end

-- The finished quests in the log (ready to hand in) no open route hands in
-- (GetTurnIn "missed", "skipped" or "unplanned"; a later guide's `carriedTo`
-- quest is "later" and another tab's or an open dungeon's is "other", so
-- neither is here, but for a dungeon's page quest only its pick-up guide has
-- open: that guide hands nothing in, so a finished one is here):
-- { { quest, title, status, grey, xp, keptFor }, ... } in log order
-- (xp nil when unknown), followed by the count waiting on a route choice.
-- nil while the plan cannot say (no guide or a guide not loaded). With
-- all=true, every ready quest is listed with its route status, including
-- quests kept for a later guide or waiting on a choice; always a table.
function Plan.Carried(all)
	local C, out, ids, waiting = ns.Compat, {}, {}, 0
	local level = (C.GetPlayerInfo() or {}).level
	for _, q in ipairs(Plan.Ready()) do
		local r = Plan.GetTurnIn(q)
		local status = r.status
		if not all and (status == "noGuide" or status == "unloaded") then
			carriedSig = "?"
			return nil
		end
		if not all and status == "choice" then
			waiting = waiting + 1
		elseif all or NEVER[status] or r.pickupOnly then
			local _, kept = keptFor(r)
			out[#out + 1] = { quest = q, title = C.GetQuestTitle(q), status = status, keptFor = kept, grey = grey(C, q, level), xp = xpNow(C, q, level) }
			ids[#ids + 1] = q
		end
	end
	if not all then carriedSig = table.concat(ids, ",") .. "/" .. waiting end
	return out, waiting
end

-- Per-character dismissed set for the carried off-guide row
-- (CharState().carriedDismissed: questId -> true, or nil when cleared).
-- Stays hidden while every currently carried quest id is in the dismissed set
-- (including when one is handed in and the count drops), clears when no
-- carried quests remain, and comes back as soon as a new carried quest id
-- joins the set.
function Plan.DismissCarried(carried)
	local s = ns.CharState and ns.CharState()
	if not s then return end
	local list = carried
	if list == nil then list = Plan.Carried() end
	if type(list) ~= "table" or #list == 0 then
		s.carriedDismissed = nil
		return
	end
	local set, any = {}, false
	for i = 1, #list do
		local q = list[i] and list[i].quest
		if q ~= nil then
			set[q] = true
			any = true
		end
	end
	s.carriedDismissed = any and set or nil
end

function Plan.CarriedDismissed(carried)
	local s = ns.CharState and ns.CharState()
	local saved = s and s.carriedDismissed
	-- A nil list means the plan cannot say yet (no guide or unloaded): keep
	-- any saved dismissal intact until a real list is known.
	if type(carried) ~= "table" then return false end
	if #carried == 0 then
		if logReady and s and saved ~= nil then s.carriedDismissed = nil end
		return false
	end
	if type(saved) ~= "table" or next(saved) == nil then return false end
	local current = {}
	for i = 1, #carried do
		local q = carried[i] and carried[i].quest
		if q == nil or not saved[q] then
			s.carriedDismissed = nil
			return false
		end
		current[q] = true
	end
	for q in pairs(saved) do
		if not current[q] then saved[q] = nil end
	end
	return true
end

-- Why a quest the route leaves is worth dropping or keeping, in plain words,
-- from what the route's sums read (Levels.ForGuide): grey for the character;
-- a loot it still needs that drops rarely (Levels.LootKills: RARE kills or
-- more a drop); what it gives now (xpNow) against the level's XP, under LOW
-- low and from GOOD good. -> key ("grey" | "rare" | "low" | "good" | nil),
-- text | nil, xp (what it gives now | nil): the xp even without a verdict.
-- Never loads the Codex.
local RARE, LOW, GOOD = 8, 0.04, 0.12
local WORTH = { grey = L["Grey for your level"], rare = L["Rare drop, slow"],
	low = L["Low XP for the walk"], good = L["Good XP: worth keeping"] }
function Plan.Worth(q)
	local C, X, Lv = ns.Compat, ns.Codex, ns.Levels
	local level = (C.GetPlayerInfo() or {}).level
	local rec = X and X.Quest and X.Quest(q)
	local xp = rec and level and xpNow(C, q, level) or nil
	if grey(C, q, level) then return "grey", WORTH.grey, xp end
	if not (rec and level) then return nil end
	if Lv and Lv.LootKills and not C.IsQuestReadyForTurnIn(q) then
		local have = C.GetQuestObjectives and C.GetQuestObjectives(q) or {}
		for i, o in ipairs(rec.objectives or {}) do
			if o.type == "item" and not (have[i] and have[i].finished) then
				local n = Lv.LootKills(o.id, o.count)
				if n and n >= (o.count or 1) * RARE then return "rare", WORTH.rare, xp end
			end
		end
	end
	local need = Lv and Lv.LEVEL_XP and Lv.LEVEL_XP[level]
	if xp and need and need > 0 then
		if xp < need * LOW then return "low", WORTH.low, xp end
		if xp >= need * GOOD then return "good", WORTH.good, xp end
	end
	return nil, nil, xp
end

-- The finished quests in the log that the active tab's route hands in from
-- the live step on and before guide `toId` (anywhere ahead when `toId` is not
-- on the route): what a jump to `toId` leaves behind. { n, xp (the known ones
-- summed), quests = { { quest, title, xp, guide }, ... } }; nil without a
-- guide. Only hand-ins placed on this route count: one a later guide makes
-- beyond the plan's reach (`carriedTo`) or another tab's route makes ("other")
-- has no chapter here.
function Plan.LeftBehind(toId)
	local E, C = ns.Engine, ns.Compat
	local active = E and E.GetGuide and E.GetGuide()
	if not active then return nil end
	local before = toId and planOf(active).seen[toId] or math.huge
	local level = (C.GetPlayerInfo() or {}).level
	local out = { n = 0, xp = 0, quests = {} }
	for _, q in ipairs(C.GetLogQuests() or {}) do
		if C.IsQuestReadyForTurnIn(q) then
			local r = Plan.GetTurnIn(q)
			if AHEAD[r.status] and r.chapter and r.chapter < before then
				local xp = xpNow(C, q, level)
				out.n, out.xp = out.n + 1, out.xp + (xp or 0)
				out.quests[out.n] = { quest = q, title = C.GetQuestTitle(q), xp = xp, guide = r.guide }
			end
		end
	end
	return out
end

-- An NPC ender who stands only inside a dungeon (Daewyn Songblade, in the
-- Excavation Site: Wetlands, for Songblade Search, #2582): the dungeon's
-- entrance, named by the dungeon, `inside` set, with the door's floor `z`
-- (#5452: the Excavation Site's door over Thelgen Rock, the arrow walking
-- into the cave below without it); nil when none is known.
local function insideEnder(ends)
	local X, D = ns.Codex, ns.Dungeons
	if type(ends) ~= "table" or not (X and X.Npc and D and D.Get) then return nil end
	for _, id in ipairs(ends.npc or {}) do
		local npc = X.Npc(id)
		local inst = npc and npc.instance and D.Get(npc.instance)
		local e = inst and inst.entrance
		if e and e.map and e.x and e.y then
			return { npc = id, name = npc.name, map = e.map, x = e.x, y = e.y, f = e.f, z = e.z, zone = inst.name, inside = true }
		end
	end
	return nil
end

-- Where quest q is handed in for this character: the Codex's ender of the
-- character's side nearest the player (Lookup.QuestEnd), as { npc | object,
-- name, map, x, y, f, z, zone }, else one inside a dungeon (insideEnder); nil
-- when unknown or the other side's. An ender an item in the bags calls up
-- wherever it is used (the Codex's `endItem`, #5239: Talvash's Phial of
-- Scrying and the scrying bowl that takes Find the Gems) has no place:
-- { npc | object, name, item, anywhere = true }.
function Plan.Ender(q)
	local X, Lk = ns.Codex, ns.Lookup
	local rec = X and X.Quest and Lk and Lk.QuestEnd and X.Quest(q)
	local item = rec and rec.endItem
	if item and (ns.Compat.GetItemCount(item) or 0) > 0 then
		local ends = rec["end"] or {}
		local object, npc = (ends.object or {})[1], (ends.npc or {})[1]
		if object or npc then
			return { object = object, npc = not object and npc or nil, name = X.Name(object and "object" or "npc", object or npc), item = item, anywhere = true }
		end
	end
	local e = rec and Lk.QuestEnd(rec["end"], ns.PlayerPoint(), nil, true)
	if e and e.hostile then return nil end
	local s = e and e.spawn
	if not (s and s.map and s.x and s.y) then return rec and insideEnder(rec["end"]) or nil end
	-- Guide goals use "e" for Era and no f for live coordinates; the Codex's
	-- explicit "l" is the same live frame, but is not a valid guide-goal value.
	return { npc = e.npc, object = e.object, name = e.name, map = s.map, x = s.x, y = s.y,
		f = s.f == "e" and "e" or nil, z = s.z, zone = ns.Compat.MapName(s.map) }
end

---------------------------------------------------------------------------
-- Quests outside the route: in the log, and no guide of the route takes,
-- works or hands them in (Plan.OffRoute: the guide window's end card and
-- the guide-end window, which list them for the player to keep or abandon).
-- Nothing here abandons anything.
---------------------------------------------------------------------------

-- A step of a dungeon the character skips (`when dungeon`, Engine.DungeonAnswer
-- false): its quests are not the route's. One still to ask about is.
local function dungeonSkipped(step, E)
	for _, p in ipairs(step.when or {}) do
		if p.k == "dungeon" and not p.neg and E and E.DungeonAnswer and E.DungeonAnswer(p.map) == false then return true end
	end
	return false
end

local function addQuests(set, list)
	if type(list) == "number" then set[list] = true
	elseif type(list) == "table" then
		for _, q in ipairs(list) do set[q] = true end
	end
end

-- Every quest guide g's chain uses for this character (quest -> true): its
-- unambiguous predecessors (firstOf), g, and each guide after it, every
-- option of a route choice not made yet. A quest counts when one of their
-- steps for the character, but those of a dungeon they skip, takes it, works
-- it or hands it in, names it in a `when`, or needs it before an accept
-- (`pre`, `preAll`, `crumbs`). nil when it can't say: a guide of the chain
-- not loaded.
function chainQuests(g)
	local set = uses[g]
	if set ~= nil then return set or nil end
	local G, E, player = ns.Guides, ns.Engine, ns.Compat.GetPlayerInfo() or {}
	set = {}
	local queue, seen, i = { firstOf(g, player) }, {}, 1
	while queue[i] do
		local cur = queue[i]
		i = i + 1
		if not seen[cur.id] then
			seen[cur.id] = true
			for _, step in ipairs(G.ReadSteps(cur) or NONE) do
				if G.Matches(step.only, player) and not dungeonSkipped(step, E) then
					for _, p in ipairs(step.when or NONE) do addQuests(set, p.q) end
					for _, goal in ipairs(step.goals or NONE) do
						if goal.quest and G.Matches(goal.only, player) then
							set[goal.quest] = true
							addQuests(set, goal.pre)
							addQuests(set, goal.preAll)
							addQuests(set, goal.crumbs)
						end
					end
				end
			end
			local id, pending, unloaded = nextGuide(cur, player)
			if unloaded or (id and not G.Get(id)) then
				uses[g] = false
				return nil
			end
			if id then
				queue[#queue + 1] = G.Get(id)
			elseif pending then
				for _, option in ipairs(cur.nextChoices or NONE) do
					local t = G.Get(option)
					if t and G.GuideMatches(t, player) then queue[#queue + 1] = t end
				end
			end
		end
	end
	uses[g] = set
	return set
end

-- The quests in the log that no guide of the route uses (chainQuests of
-- guide `id`, else the active tab's guide), nor any other open tab's chain
-- or a dungeon open in a tab: { { quest, title, ready }, ... } in log order.
-- A guide that is no leveling guide (a dungeon's, a hand-in, a Lookup or
-- class guide) is a side trip: the log is judged against the character's
-- leveling route too, the first leveling tab's, else the leveling guide for
-- the character now (Guides.Suggest), not that guide alone (#3999: with only
-- a dungeon tab open, every quest of the leveling route read as off-route)
-- (ready: finished, to hand in). Picked up off the route; the player keeps
-- or abandons them. nil when it can't say (no guide, a guide of a chain not
-- loaded). Only when the end card or the guide-end window shows.
-- With guideWindow.offRouteDungeons off (#4288), a dungeon's quest or one
-- that leads to it (Dungeons.QuestMark, the dungeon mark) is left out: kept
-- for a later run, not counted as off the route. A guide made of the quest
-- log (`followsLog`: Free mode, the hand-in guide) leaves none out: the log
-- is its route, and nothing is worked out (Free mode's plan registers its
-- guide anew, which forgets every chain: working them out again was most of
-- a plan's frame).
function Plan.OffRoute(id)
	local E, C, G = ns.Engine, ns.Compat, ns.Guides
	local active = (id and G.Get(id)) or (E and E.GetGuide and E.GetGuide())
	if active and active.followsLog then return {} end
	if not active then return nil end
	local log = C.GetLogQuests()
	if not (log and log[1]) then return {} end
	local sets = { chainQuests(active) }
	if not sets[1] then return nil end
	local tabs = E.TabLiveSteps and E.TabLiveSteps() or {}
	if not leveling(active) then
		local route
		for _, t in ipairs(tabs) do
			if t.guide and leveling(t.guide) then route = t.guide; break end
		end
		if not route then
			local suggested = G.Suggest and G.Suggest()
			route = suggested and G.Get(suggested)
			if route then
				local set = chainQuests(route)
				if not set then return nil end
				sets[#sets + 1] = set
			end
		end
	end
	for _, t in ipairs(tabs) do
		if t.guide and t.guide.id ~= active.id then
			local set = chainQuests(t.guide)
			if not set then return nil end
			sets[#sets + 1] = set
		end
	end
	local dungeons, out = elsewhere(active).dungeons, {}
	local D = ns.Dungeons
	local skipDungeon = ns.Get("guideWindow.offRouteDungeons") == false and D and D.QuestMark
	for _, q in ipairs(log) do
		local used = dungeons[q] ~= nil or (skipDungeon and D.QuestMark(q) ~= nil) or false
		for _, set in ipairs(sets) do
			if used then break end
			used = set[q] == true
		end
		if not used then out[#out + 1] = { quest = q, title = C.GetQuestTitle(q), ready = C.IsQuestReadyForTurnIn(q) or false } end
	end
	return out
end

for _, event in ipairs({ "GUIDES_REGISTERED", "PACKS_CHANGED", "ROUTE_CHOSEN", "CODEX_LOADED", "DUNGEON_ANSWERED" }) do
	ns.On(event, Plan.Invalidate)
end
-- TABS_CHANGED comes after every step update of a tab (each goal ticked: a
-- kill that counts), not only when a tab opens, closes or takes another
-- guide. The tabs' live steps (elsewhere) follow each one; the routes
-- (build) and chain quests only the guides in the tabs, so they are kept
-- while the same guides are open: rebuilding them walks every registered
-- guide (firstOf), which made each kill stutter (#2555).
-- Opening, closing or switching tabs changes only which other tabs are open
-- (`others`), never a guide's own route (`plans`) or chain quests (`uses`).
-- Only when a registered guide is replaced in place (Guides.Replace: a
-- different table for an id already seen) do cached routes invalidate.
local tabById = {}
local function syncTabGuides(openIds)
	local G, replaced = ns.Guides, false
	for id in pairs(openIds) do
		local g = G.Get(id)
		if g then
			if tabById[id] and tabById[id] ~= g then replaced = true end
			tabById[id] = g
		end
	end
	if replaced then Plan.Invalidate() else others = nil end
end
ns.On("TABS_CHANGED", function(list)
	local open = {}
	for _, t in ipairs(type(list) == "table" and list or NONE) do
		if t.guideId then open[t.guideId] = true end
	end
	syncTabGuides(open)
end)
ns.On("GUIDE_CHANGED", function()
	local E = ns.Engine
	syncTabGuides(E and E.TabIds and E.TabIds() or NONE)
end)
-- "Dungeons in my route" (behavior.dungeons; a profile switch changes every setting).
ns.On("SETTING_CHANGED", function(path)
	if path == "behavior.dungeons" or path == "behavior" or path == nil or path == "" then Plan.Invalidate() end
end)

-- CARRIED_CHANGED: the finished quests no open route hands in (Plan.Carried)
-- are no longer the ones its last caller read. They change with the quest
-- log (a quest finished or handed in off the step) and with the plan, not
-- only with a step: the guide window's "to hand in elsewhere" row follows
-- them, so it and the list it opens give the same answer (#3568, #3410).
-- Checked at most once a second, and only once something has read them (the
-- row): with nothing shown there is nothing to bring up to date.
local carriedQueued = false
function Plan.CheckCarried()
	carriedQueued = false
	local before = carriedSig
	if before == nil then return end
	local E = ns.Engine
	local active = E and E.GetGuide and E.GetGuide()
	if not active then
		carriedSig = nil
		return
	end
	local sig = carriedSignature(active)
	carriedSig = sig
	if sig ~= before then ns.Fire("CARRIED_CHANGED") end
end
local function queueCarried()
	if carriedQueued or carriedSig == nil then return end
	local E = ns.Engine
	if not (E and E.GetGuide and E.GetGuide()) then
		carriedSig = nil
		return
	end
	carriedQueued = true
	ns.After(1, Plan.CheckCarried)
end
ns.On("QUEST_LOG_REFRESH", function() logReady = true; queueCarried() end)
for _, event in ipairs({ "QUEST_TURNED_IN", "QUEST_REMOVED" }) do
	ns.RegisterEvent(event, queueCarried)
end
for _, event in ipairs({ "GUIDES_REGISTERED", "PACKS_CHANGED", "ROUTE_CHOSEN", "CODEX_LOADED", "DUNGEON_ANSWERED" }) do
	ns.On(event, queueCarried)
end
