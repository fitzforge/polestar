-- The profession and reputation kinds' region models (docs/ARCHITECTURE.md, "Guide kind regions"): pure data for
-- the guide window's regions (UI/GuideFrameKindCraft.lua), the tests and the preview, through
-- Engine.KindModel(region, view). Built from the Engine's own view of the guide (Engine.KindAccess), the client's
-- skill and standing, and the materials' counts, ways and prices (Core/Materials.lua).
--
-- Profession: the window draws its steps as the leveling view's rows (UI/GuideFrameRegions.lua, "step"): "meter"
-- (the slim skill line), "stretch" (the craft step's row: its `craft … until` recipe, the colour now, about how many
-- crafts still to go, the casts counted), "get" (a get step: "Get 42 Rough Stone" and its ways, each a choice:
-- gather it, the Auction House, a vendor; a way that gathers in areas carries them, KC.Areas), "areas" (a step whose
-- skill goal gathers in areas: Mining 1-50 and its areas), "choice" (a specialisation to pick: a row per `spec` goal,
-- KC's M.choice), "shopping" (the section's materials, have / need, what is set to Buy).
-- Reputation: "meter" (the standing), "turnin" (the step's turn-in), "more" (the guide's other quests for the
-- faction).
--
-- A paired guide (`skills Skinning, Leatherworking`, compiled as `skillLines`) levels two skills: the meter is
-- `{ pair = { gathering, crafting } }`, and a stretch is of its own craft's skill (its rank decides when it is done).
--
-- The stretch: the first `craft … until` goal from the step in view on that the skill is under. Its colours
-- (Classic's): orange below `yellow`, yellow below green ((yellow + grey) / 2), green below `grey`, grey from
-- there. Crafts left (Engine's craftsFrom, the skill-up chance) from the skill now to the move-on, whatever made
-- the points so far; made = the casts of the recipe counted (UNIT_SPELLCAST_SUCCEEDED, per character), never a
-- guess from the skill (points since the stretch's start may come from other recipes or trainers).
--
-- Engine.FarmMinutes(item): the minutes farming what is still needed takes, for Materials.Way's "long" (bought
-- past Materials.LONG): what the stretch still needs of it, else what its gather goal still needs.

local _, ns = ...
local Engine, Materials = ns.Engine, ns.Materials
local floor, ceil, max, min = math.floor, math.ceil, math.max, math.min
local pairs, ipairs, type = pairs, ipairs, type

local KC = {}
ns.KindCraft = KC

local function access() return Engine.KindAccess end
local function C() return ns.Compat end

local function bags(item) return C().GetItemCount and C().GetItemCount(item) or 0 end

local function itemName(item, fallback)
	return (C().GetItemName and C().GetItemName(item)) or fallback or ("#" .. tostring(item))
end

local function quality(item)
	return C().GetItemQuality and C().GetItemQuality(item) or nil
end

local function itemStackSize(item)
	local fn = (C_Item and C_Item.GetItemInfo) or _G.GetItemInfo
	if fn and item then
		local ok, _, _, _, _, _, _, _, stack = pcall(fn, item)
		if ok and type(stack) == "number" and stack >= 1 then return stack end
	end
	return 20
end

local function freeBagSlots()
	local fn = (C_Container and C_Container.GetContainerNumFreeSlots) or _G.GetContainerNumFreeSlots
	if not fn then return nil end
	local total, seen = 0, false
	for bag = 0, 4 do
		local ok, free, family = pcall(fn, bag)
		if ok and type(free) == "number" then
			seen = true
			if family == nil or family == 0 then total = total + free end
		end
	end
	return seen and total or nil
end

-- Bag space check for a get step's remaining materials (#3650): returns
-- { need, free } when the remaining stacks exceed free standard bag slots, else nil.
local function bagShortage(list)
	local free = freeBagSlots()
	if not free then return nil end
	local need = 0
	for _, e in ipairs(list) do
		if not e.done then
			local missing = max(0, (e.need or 0) - (e.have or 0))
			if missing > 0 then
				local stack = itemStackSize(e.item)
				local rem = bags(e.item) % stack
				local room = rem > 0 and (stack - rem) or 0
				local extra = max(0, missing - room)
				if extra > 0 then need = need + ceil(extra / stack) end
			end
		end
	end
	if need > free then return { need = need, free = free } end
	return nil
end
KC.BagShortage = bagShortage

-- A profession's name in the client's language.
function KC.SkillName(line)
	local Nearby = ns.Nav and ns.Nav.nearby
	return (Nearby and Nearby.ProfessionName and Nearby.ProfessionName(line)) or (C().GetSkillLineName and C().GetSkillLineName(line)) or nil
end

---------------------------------------------------------------------------
-- State: the crafts made per stretch, per character
---------------------------------------------------------------------------

local function madeState()
	local s = ns.CharState()
	local k = s.kindCraft
	if type(k) ~= "table" then
		k = {}
		s.kindCraft = k
	end
	if type(k.made) ~= "table" then k.made = {} end
	return k.made
end

local function madeKey(guide, goal) return tostring(guide.id) .. ":" .. tostring(goal.spell or goal.item) end

---------------------------------------------------------------------------
-- Stretches
---------------------------------------------------------------------------

-- The guide's `craft … until` goals that apply, in order: { { s, g, goal, from } }; `from` the skill the stretch
-- starts at (the one before's end on the same skill line, else its section's start). Kept per evaluation.
local cache = {}
function KC.Stretches()
	local a = access()
	local G = a and a.guide()
	if not (G and G.steps) then return {} end
	local gen = a.generation()
	if cache.guide == G and cache.gen == gen then return cache.list end
	local list, last = {}, {}
	for s, step in ipairs(G.steps) do
		if a.stepApplies(step) then
			local sec = a.sectionOf(s)
			for g, goal in ipairs(step.goals or {}) do
				if goal.t == "craft" and type(goal.untilSkill) == "number" and a.goalApplies(goal) then
					local line = goal.skillLine or 0
					local from = last[line] or (sec and sec.from) or 1
					list[#list + 1] = { s = s, g = g, goal = goal, from = from }
					last[line] = goal.untilSkill
				end
			end
		end
	end
	cache.guide, cache.gen, cache.list = G, gen, list
	return list
end

-- The stretch the skills are in from step `index` on: the entry and its place in the list; nil without one.
-- `rank`: the rank held, a number for every skill line or { [skillLine] = rank } (a paired guide's two skills);
-- a stretch is the next one whose own skill line is under its move-on.
function KC.Stretch(index, rank)
	local list = KC.Stretches()
	local function under(st)
		local r = type(rank) == "table" and (rank[st.goal.skillLine or 0] or rank[0]) or rank
		return st.goal.untilSkill > (r or 0)
	end
	for k, st in ipairs(list) do
		if st.s >= (index or 1) and under(st) then return st, k end
	end
	for k, st in ipairs(list) do
		if under(st) then return st, k end
	end
	return nil
end

-- The skills the guide levels, one per skill line (a paired guide's gathering skill, then its crafting one):
-- { b = Engine.SkillBar's bar, rank (nil: not learned), cap }.
local function skills()
	local out = {}
	local first, second
	if Engine.SkillBar then first, second = Engine.SkillBar() end
	for _, bar in ipairs({ first, second }) do
		local rank, cap = C().GetSkillRank(bar.line)
		if type(rank) ~= "number" or rank <= 0 then rank = nil end
		out[#out + 1] = { b = bar, rank = rank, cap = cap }
	end
	return out
end

-- The skill of skill line `line` among `list`; a goal without a skill line is the last one's (a paired guide's
-- crafting skill).
local function skillOf(list, line)
	for _, s in ipairs(list) do
		if s.b.line == line then return s end
	end
	return list[#list]
end

-- The ranks held, { [skillLine] = rank } (0: not learned), and [0], the last skill's, for a goal with no skill line.
local function ranksOf(list)
	local r = {}
	for _, s in ipairs(list) do
		r[s.b.line] = s.rank or 0
		r[0] = s.rank or 0
	end
	return r
end

-- The colour a recipe is at skill k: "orange" | "yellow" | "green" | "grey"; green from (yellow + grey) / 2.
function KC.Colour(goal, k)
	local y, grey = goal.yellow, goal.grey
	if not (y and grey) then return nil end
	local green = floor((y + grey) / 2)
	if k < y then return "orange", green end
	if k < green then return "yellow", green end
	if k < grey then return "green", green end
	return "grey", green
end

-- While the game's trade skill window is open it knows the recipe's colour (Forever's numbers, a recipe that
-- turned grey early): "orange" | "yellow" | "green" | "grey", or nil when it is shut or does not list it.
local DIFFICULTY = { optimal = "orange", medium = "yellow", easy = "green", trivial = "grey" }
function KC.WindowColour(goal)
	if not (goal.spell and GetNumTradeSkills and GetTradeSkillInfo) then return nil end
	local spellName = (C_Spell and C_Spell.GetSpellName) or (GetSpellInfo and function(id) return (GetSpellInfo(id)) end)
	local ok, name = pcall(spellName or function() return nil end, goal.spell)
	if not ok or type(name) ~= "string" then return nil end
	local okN, n = pcall(GetNumTradeSkills)
	if not okN or type(n) ~= "number" then return nil end
	for i = 1, n do
		local okI, label, kind = pcall(GetTradeSkillInfo, i)
		if okI and label == name then return DIFFICULTY[kind] end
	end
	return nil
end

-- The guide's craft goal that makes `item` (a bolt of cloth), with reagents: the intermediate's recipe.
local function maker(G, item)
	for _, step in ipairs(G.steps) do
		for _, goal in ipairs(step.goals or {}) do
			if goal.t == "craft" and goal.item == item and type(goal.reagents) == "table" and goal.reagents[1] then return goal end
		end
	end
	return nil
end

-- Where a goal is done: the bank or mail when its rest waits there (Own.takenFrom),
-- else its chosen candidate's NPC and map, else the goal's own.
local function placeOf(goal)
	local held = access().takenFrom and access().takenFrom(goal)
	if held then
		local npc = held.npc and (ns.Names and ns.Names.Npc and ns.Names.Npc(held.npc) or held.name) or nil
		return npc, held.map, held.npc
	end
	local c = access().chosen(goal)
	local npc = c and (c.npcName or c.name) or goal.npcName
	local id = c and c.npc or goal.npc
	if id and ns.Names and ns.Names.Npc then npc = ns.Names.Npc(id) or npc end
	return npc, c and c.map or goal.map, id
end

-- The step's goals of types `types` (a set), as covers for a region; with `done`, its done goals too.
local function coverTypes(view, types, out, done)
	out = out or {}
	for gi, gv in ipairs(view and view.goals or {}) do
		if types[gv.t] or (done and gv.status == "done") then out[#out + 1] = gi end
	end
	return out
end

---------------------------------------------------------------------------
-- Materials per stretch
---------------------------------------------------------------------------

-- What the stretch `st` still takes from skill `rank`: { { item, need, have, parts, viaMade } } in the order the
-- recipe lists them, an intermediate (a reagent the guide crafts) counted as its own reagents, the intermediates
-- held counting toward them (10 bolts = 30 cloth). need: for every craft still to make.
function KC.StretchNeeds(st, rank)
	local a = access()
	local G = a.guide()
	local goal = st.goal
	local left = ceil(a.craftsFrom(goal, st.from, max(rank or 0, st.from)) - 0.001)
	local rows, at = {}, {}
	local function add(item, name, need, have, parts)
		local r = at[item]
		if not r then
			r = { item = item, name = name, need = 0, have = 0, parts = { bags = 0, bank = 0, mail = 0, coming = 0, made = 0 } }
			at[item] = r
			rows[#rows + 1] = r
			local total, p = Materials.Have(item)
			r.own = total
			r.parts.bags, r.parts.bank, r.parts.mail, r.parts.coming = p.bags, p.bank, p.mail, p.coming
		end
		r.need = r.need + need
		if parts then
			r.parts.made = r.parts.made + parts.made
			r.madeItem, r.madeName, r.madeCount = parts.item, parts.name, (r.madeCount or 0) + parts.count
		end
	end
	for _, rg in ipairs(goal.reagents or {}) do
		local per = rg.count or 1
		local need = left * per
		local mk = maker(G, rg.item)
		if mk then
			local held = Materials.Have(rg.item)
			local use = min(held, need)
			for _, raw in ipairs(mk.reagents) do
				local k = raw.count or 1
				add(raw.item, itemName(raw.item, raw.itemName), need * k, nil, { made = use * k, item = rg.item, name = itemName(rg.item, rg.itemName), count = use })
			end
		else
			add(rg.item, itemName(rg.item, rg.itemName), need)
		end
	end
	for _, r in ipairs(rows) do
		r.have = min(r.need, r.own + r.parts.made)
	end
	return rows, left
end

-- Engine.FarmMinutes (Materials.Way's "long"): the minutes farming what is still needed of `item` takes at its
-- gather goal's farm spot: the current stretch's need when it uses it, else the gather goal's. nil: not known.
local busy = false
function Engine.FarmMinutes(item)
	if busy then return nil end
	local a = access()
	local G = a and a.guide()
	if not (G and Materials) then return nil end
	local e = Materials.Index(G)[item]
	local gg = e and e.gather and e.gather[1] and e.gather[1].goal
	if not gg then return nil end
	busy = true
	local ok, minutes = pcall(function()
		local fv = a.farm(gg)
		-- A gathering area is roamed, not farmed to a count: no minutes to buy past.
		if not (fv and fv.minutes) or (Engine.IsAreaGoal and Engine.IsAreaGoal(gg)) then return nil end
		local missing = a.needOf(gg) - bags(item)
		local list = skills()
		local st = list[1] and KC.Stretch(a.current(), ranksOf(list))
		if st and missing > 0 then
			local rank = skillOf(list, st.goal.skillLine).rank
			for _, r in ipairs(KC.StretchNeeds(st, rank)) do
				if r.item == item then return ceil(fv.minutes * max(0, r.need - r.have) / missing) end
			end
		end
		return fv.minutes
	end)
	busy = false
	return ok and minutes or nil
end

---------------------------------------------------------------------------
-- Profession models
---------------------------------------------------------------------------

local M = Engine.KindModels

-- One skill's slim line: its rank against its cap; not learned yet: learned = false.
local function skillMeter(s)
	local b, rank, cap = s.b, s.rank, s.cap
	local name = KC.SkillName(b.line)
	if not rank then
		return { kind = "skill", name = name, nameKind = "skill", value = 0, max = 0, frac = 0, learned = false, skillLine = b.line }
	end
	cap = (type(cap) == "number" and cap > 0) and cap or max(rank, 1)
	return { kind = "skill", name = name, nameKind = "skill", value = rank, max = cap, frac = min(1, rank / cap), learned = true, skillLine = b.line }
end

-- The skill line: one skill's, or a paired guide's two (`pair`: the gathering skill's, then the crafting one's).
local function professionMeter(view)
	local list = skills()
	if #list == 0 then return nil end
	local covers = coverTypes(view, { skill = true })
	if #list == 1 then
		local m = skillMeter(list[1])
		m.covers = covers
		return m
	end
	return { kind = "skill", pair = { skillMeter(list[1]), skillMeter(list[2]) }, covers = covers }
end

M.meter = function(view, kind)
	if kind == "profession" then return professionMeter(view) end
	if kind == "reputation" then return KC.RepMeter(view) end
	return nil
end

-- A gathering step's action, in the guide's own words: its title before the " · " where-part ("Mine Copper and Tin
-- until 125", "Skin beasts of level 1-15 until 75", "Fish in a capital or a nearby lake until 150"), that where-part
-- ("Fishing: Professions tab (K by default)") or nil, and the action without its target, "until 125" or a craft
-- step's "to 25" ("Mine Copper and Tin", "Enchant Bracer - Inferior Stamina": the row's count column says the
-- target). nil: untitled. -> head, where, action
function KC.GatherTitle(view)
	local t = view and view.title
	if type(t) ~= "string" or t == "" then return nil end
	local head, rest = t:match("^(.-) \194\183 (.+)$")
	if not (head and head ~= "") then head, rest = t, nil end
	local action = head:match("^(.-)%s+" .. (ns.L and ns.L["until"] or "until") .. "%s+.+$") or head:match("^(.-)%s+until%s+.+$")
		or head:match("^(.-)%s+to%s+%d+$")
	return head, rest, (action and action ~= "") and action or head
end

-- The beasts a Skinning step's areas offer the character, the most first: the areas the window lists (KC.Areas, their
-- candidates' `beasts = "npc:count,…"`: what the row names is what the player sees offered, never a far zone's), else
-- every area offered (NodeMap's Engine.StepNodeWants), up to three, by name: the English client's in the plural
-- ("Durotar Tigers"), another's as the game names them. -> { name } (maybe empty)
local function plural(name)
	-- "Chunk of Amber": the head noun takes the plural ("Chunks of Amber").
	local head, tail = name:match("^(.-)( of .+)$")
	if head and head ~= "" then return plural(head) .. tail end
	if name:find("[sx]$") or name:find("[cs]h$") then return name .. "es" end
	if name:find("[^aeiou]y$") then return name:sub(1, -2) .. "ies" end
	if name:find("wolf$") or name:find("Wolf$") then return name:sub(1, -2) .. "ves" end
	return name .. "s"
end
function KC.Beasts(view, goal, areas)
	local sum, order = {}, {}
	local function add(npc, n)
		npc, n = tonumber(npc), tonumber(n) or 0
		if not npc then return end
		if not sum[npc] then order[#order + 1] = npc end
		sum[npc] = (sum[npc] or 0) + n
	end
	if not areas and view and goal then
		local a = access()
		local G = a and a.guide()
		local step = G and G.steps[view.index]
		for gi, g in ipairs(step and step.goals or {}) do
			if g == goal then
				areas = KC.Areas(view.index, gi, goal)
				break
			end
		end
	end
	local cands = goal and goal.candidates or {}
	for _, ar in ipairs(areas and areas.list or {}) do
		local c = cands[ar.i]
		if c and type(c.beasts) == "string" then
			for npc, n in c.beasts:gmatch("(%d+):(%d+)") do add(npc, n) end
		end
	end
	if #order == 0 then
		local wants = view and Engine.StepNodeWants and Engine.StepNodeWants(view.index)
		for _, w in ipairs(type(wants) == "table" and wants or {}) do
			for _, b in ipairs(type(w.beasts) == "table" and w.beasts or {}) do add(b.npc, b.count) end
		end
	end
	table.sort(order, function(a, b) if sum[a] ~= sum[b] then return sum[a] > sum[b] end return a < b end)
	local english = not GetLocale or GetLocale():sub(1, 2) == "en"
	local out = {}
	for _, npc in ipairs(order) do
		-- The client's or the names pack's name, else (an English client: Names answers nil) the spawn data's.
		local name = ns.Nodes and ns.Nodes.KindName and ns.Nodes.KindName(-npc)
		if name then out[#out + 1] = english and plural(name) or name end
		if #out == 3 then break end
	end
	return out
end

-- The node kinds a Mining or Herbalism step's areas offer the character (NodeMap's Engine.StepNodeWants: side, level
-- and trip filtered; Nodes.KindsOf a set of NodeData indexes), variants folded into their base kind, in NodeData's
-- order (skill line, skill, name: "Copper, Tin and Silver"), in the client's words, the first three: never the
-- title's, which names one race's start ("Chunk of Amber" is Teldrassil's). Only skill line `line`'s kinds: a paired
-- gathering step's areas name both the veins and the herbs. `whole` (a paired step none of whose areas the character
-- may roam yet: a later step in the step list): every area of the step and every kind they hold, whatever the rank,
-- so its line names its kinds as the current step's does rather than the title's one sentence. `cap`: the names kept
-- (3). `allowed`: optional set of node kinds. -> { name } (maybe empty), { NodeData index } beside it
local function nodeKinds(view, line, whole, only, cap, allowed)
	local N = ns.Nodes
	local wants = view and Engine.StepNodeWants and Engine.StepNodeWants(view.index)
	if only then
		-- One area's own kinds (its `nodes`, KC.AreaAction).
		local kinds = {}
		for name in tostring(only):gmatch("[^,]+") do kinds[#kinds + 1] = name end
		wants = { { line = line, kinds = kinds } }
	elseif whole then
		local G = access().guide()
		local step = G and view and G.steps[view.index]
		local kinds, seen = {}, {}
		-- The character's side's areas only (an Orc's later step never names Teldrassil's Chunks of Amber).
		local side = UnitFactionGroup and UnitFactionGroup("player")
		local code = side == "Alliance" and "A" or side == "Horde" and "H" or nil
		for _, g in ipairs(step and step.goals or {}) do
			for _, c in ipairs(g.t == "skill" and g.candidates or {}) do
				local theirs = not (code and c.faction and c.faction ~= "AH" and not c.faction:find(code, 1, true))
				for name in tostring(theirs and c.nodes or ""):gmatch("[^,]+") do
					if not seen[name] then seen[name], kinds[#kinds + 1] = true, name end
				end
			end
		end
		wants = { { line = line, kinds = kinds } }
	end
	if type(wants) ~= "table" or not (N and N.KindsOf and N.KindName) then return {} end
	local all = N.Kinds and N.Kinds() or {}
	-- The character's rank: a kind it cannot gather yet is not named (Tin Veins at Mining 23); not learned yet: all.
	local rank = not whole and C().GetSkillRank and C().GetSkillRank(line) or nil
	if rank == 0 then rank = nil end
	local set, list = {}, {}
	for _, w in ipairs(wants) do
		for i in pairs((w.line == nil or w.line == line) and N.KindsOf(w, {}) or {}) do
			if all[i] and all[i].line and all[i].line ~= line then i = nil end
			if i and rank and all[i] and tonumber(all[i].skill) and all[i].skill > rank then i = nil end
			-- A variant folds into its base kind; NodeData's `base` is 0 for a kind of its own (Nodes.KindsOf's `base > 0`).
			local k = i and all[i]
			local base = i and (k and k.base and k.base > 0 and k.base or i)
			if base and not set[base] and (not allowed or allowed[i]) then
				set[base] = true
				list[#list + 1] = base
			end
		end
	end
	table.sort(list)
	local out, ids = {}, {}
	for _, i in ipairs(list) do
		local name = N.KindName(i)
		if name then out[#out + 1], ids[#out + 1] = name, i end
		if #out == (cap or 3) then break end
	end
	return out, ids
end

local function andList(names)
	local L = ns.L
	if #names == 1 then return names[1] end
	if #names == 2 then return string.format(L["%s and %s"], names[1], names[2]) end
	return string.format(L["%s, %s and %s"], names[1], names[2], names[3])
end

-- A paired gathering step's skill goals: those of the step in `view` with `goal`'s list of areas (docs/GUIDE_FORMAT.md
-- "Gathering areas": Mining and Herbalism in one sweep), in step order, or nil for a goal of its own. A table field:
-- the file's main chunk stays clear of Lua 5.1's local limit.
function KC.Mates(view, goal)
	local list = goal and goal.t == "skill" and goal.candidates
	local G = list and view and access().guide()
	local step = G and G.steps[view.index]
	if not step then return nil end
	local out = {}
	for _, g in ipairs(step.goals or {}) do
		if g.t == "skill" and g.candidates == list then out[#out + 1] = g end
	end
	return #out > 1 and out or nil
end

-- What a gathering skill step's row gathers, its verb's object, where the step's areas say: "Copper and Tin Veins",
-- "Chunks of Amber", "Peacebloom, Silverleaf and Earthroot", "Durotar Tigers and Mottled Boars"; `most` names at most,
-- the rest counted ("Durotar Tigers and 2 more"). The arrow's roam line names the same (Nav/Arrow.lua), so a step
-- reads one way wherever it is said. A paired gathering step's (KC.Mates) names both skills' kinds in the step's order
-- (Herbalism + Mining: the herbs first, as the guide's title), each skill's two highest (what the step is about: its row
-- stays within two lines beside both counts): each skill's words in `parts` ({ { words, line } }: the row's "Gather
-- Wild Steelbloom and Kingsblood and mine Iron"), and as one object with `most` the herbs one by one and the veins
-- ("Peacebloom, Silverleaf and Copper Veins", "Wild Steelbloom, Kingsblood and 2 more": the roam line's), else all of
-- them. `alone` (a number): this skill's last `alone` names only (the highest skill first asks: NodeData's order).
-- `bare` (a paired step's row, the English client's): ores by their metal alone ("… and mine Iron"), as the guide's
-- step titles say them: the row keeps to two lines beside both counts. -> the words, the skill line (the lead's) and
-- the parts, or nil
function KC.GatherObject(view, goal, areas, most, alone, bare)
	local L = ns.L
	if not L then return nil end
	local mates = not alone and KC.Mates(view, goal)
	if mates then
		local parts, phrases, rest = {}, {}, 0
		for _, g in ipairs(mates) do
			local words = KC.GatherObject(view, g, areas, nil, 2, true)
			if words then
				parts[#parts + 1] = { words = words, line = g.skillLine }
				local n = g.skillLine == 393 and KC.Beasts(view, g, areas) or nodeKinds(view, g.skillLine)
				if g.skillLine == 182 then
					for k = math.max(1, #n - 1), #n do phrases[#phrases + 1] = n[k] end
				else
					phrases[#phrases + 1] = KC.GatherObject(view, g, areas, nil, 2)
				end
				rest = rest + math.max(0, #n - 2)
			end
		end
		-- Both skills' words or none: the step's own title (which names both) rather than a row naming one skill only.
		if #parts < #mates then return nil end
		local words
		if most then
			if #phrases > 3 then
				rest = rest + #phrases - 2
				phrases = { phrases[1], phrases[2] }
			end
			words = rest > 0 and string.format(L["%s, %s and %d more"], phrases[1], phrases[2], rest) or andList(phrases)
		else
			words = string.format(L["%s and %s"], parts[1].words, parts[2].words)
		end
		return words, mates[1].skillLine, parts
	end
	local line = goal and (goal.skillLine or (type(goal.gather) == "table" and goal.gather.skillLine))
	local names
	if line == 393 then
		names = KC.Beasts(view, goal, areas)
	elseif line == 186 or line == 182 then
		names = nodeKinds(view, line)
		-- A paired step's row words (`bare`) for a step none of whose areas are the character's yet: its own kinds.
		if #names == 0 and bare then names = nodeKinds(view, line, true) end
	end
	if not names or #names == 0 then return nil end
	-- `most` 0: the first name alone, nothing counted (a paired step's roam line counts both skills' rest itself).
	local more = most and #names > math.max(most, 1) and #names - 1 or nil
	if most == 0 then names = { names[1] } end
	if more then names = { names[1] } end
	if type(alone) == "number" and #names > alone then
		local keep = {}
		for k = #names - alone + 1, #names do keep[#keep + 1] = names[k] end
		names = keep
	end
	local words
	if line == 186 and (not GetLocale or GetLocale():sub(1, 2) == "en") and bare then
		for i, n in ipairs(names) do names[i] = n:match("^(.-) Vein$") or n:match("^(.-) Deposit$") or plural(n) end
	elseif line == 186 and (not GetLocale or GetLocale():sub(1, 2) == "en") then
		-- Veins share the word: "Copper, Tin and Silver Veins" (the English client's; another's names each whole).
		local stems, veins = {}, true
		for i, n in ipairs(names) do
			stems[i] = n:match("^(.-) Vein$")
			if not stems[i] then veins = false end
		end
		if veins then
			words = andList(stems) .. " Veins"
		else
			for i, n in ipairs(names) do names[i] = plural(n) end
		end
	end
	words = words or andList(names)
	if more and most > 0 then words = string.format(L["%s and %d more"], words, more) end
	return words, line
end

-- A gathering skill step's row words: GatherTitle's action, or what the step's areas offer the character where
-- known (KC.GatherObject): "Mine Copper and Tin Veins", "Gather Peacebloom, Silverleaf and Earthroot", "Skin Durotar
-- Tigers and Mottled Boars" (never "Skin beasts of level 1-10"); a paired gathering step's both actions in one line,
-- in the step's order (the herbs first), wherever one line names the step (the step list, Next step): "Gather Wild
-- Steelbloom and Kingsblood · Mine Iron". Its window draws them as two rows (KC.GatherRows).
function KC.GatherAction(view, goal, areas)
	local _, _, action = KC.GatherTitle(view)
	local words, line, parts = KC.GatherObject(view, goal, areas)
	if not words then return action end
	local L = ns.L
	-- A paired step's two actions, each its own row's words with its capital (KC.GatherRows): "Gather Peacebloom and
	-- Silverleaf · Mine Copper".
	local rows = parts and #parts == 2 and KC.GatherRows(view, goal, areas)
	if rows and #rows == 2 then return string.format(L["%s · %s"], rows[1].title, rows[2].title) end
	if line == 393 then return string.format(L["Skin %s"], words) end
	if line == 182 then return string.format(L["Gather %s"], words) end
	return string.format(L["Mine %s"], words)
end

-- The action a herb or ore gathering goal's chosen area offers, by that area's own kinds (its `nodes`): "Gather
-- Kingsblood and Wild Steelbloom" where the step's first herbs grow elsewhere (#5471: the arrow's label named Royal
-- Mage, Briarthorn and Stranglekelp, and led to Terral's Watch, where Kingsblood and Wild Steelbloom grow). nil
-- without nodes, or none the client can name.
function KC.AreaAction(line, c, matchDrops)
	if not (c and c.nodes and (line == 182 or line == 186)) then return nil end
	-- A crafting route can collect a smelted bar. Compare its area's drops instead of the goal's item.
	local N, allowed = ns.Nodes, nil
	if matchDrops and type(c.items) == "string" and N and N.KindsOf then
		local items = {}
		for id in c.items:gmatch("%d+") do items[#items + 1] = tonumber(id) end
		if items[1] then allowed = N.KindsOf({ line = line, items = items }) end
	end
	local names = nodeKinds(nil, line, true, c.nodes, nil, allowed)
	if #names == 0 then return nil end
	local words
	if line == 186 and (not GetLocale or GetLocale():sub(1, 2) == "en") then
		-- As KC.GatherObject words them: "Copper and Tin Veins", else each plural ("Chunks of Amber").
		local stems, veins = {}, true
		for i, n in ipairs(names) do
			stems[i] = n:match("^(.-) Vein$")
			if not stems[i] then veins = false end
		end
		if veins then
			words = andList(stems) .. " Veins"
		else
			for i, n in ipairs(names) do names[i] = plural(n) end
		end
	end
	return string.format(line == 182 and ns.L["Gather %s"] or ns.L["Mine %s"], words or andList(names))
end

-- The node kinds that grow underwater (NodeData's names): an area holding these alone is underwater.
KC.UNDERWATER = { Stranglekelp = true }

-- An area's own kinds, for its row and its tooltip (#5796: the step "Gather Silverleaf, … and Bruiseweed until 115"
-- marked Gurubashi Arena Best, an area of Stranglekelp alone, underwater, and nothing on its row said so): the kinds
-- of its `nodes` of skill line `line` (KC.Areas: its rows' verb's) the character gathers at its rank (every one
-- while it gathers none of them yet), in NodeData's order (skill line, skill, name), the English client's veins as
-- KC.GatherObject words them ("Copper and Tin Veins"); a paired step's (`pair`) the herbs, then the veins, as the
-- guide's title; a water's pools, else the fish it gives (named once the client has them). Kept per area while the
-- ranks stay. -> { words (three kinds, the rest counted), short (the first and how many more), all (every kind),
-- underwater, label (what the kinds are: "Herbs") } | nil. In a block: the file's main chunk stays clear of Lua 5.1's
-- local limit.
do
	local areaKindsOf = setmetatable({}, { __mode = "k" })
	local PAIR_LINES, ONE = { 182, 186 }, {}
	function KC.AreaKinds(line, c, pair)
		local L = ns.L
		if not (L and c and (line == 182 or line == 186 or line == 356)) then return nil end
		ONE[1] = line
		local lines = (pair and line ~= 356) and PAIR_LINES or ONE
		local key = line
		for _, l in ipairs(lines) do key = key * 1024 + ((C().GetSkillRank and C().GetSkillRank(l)) or 0) end
		local had = areaKindsOf[c]
		if had and had.key == key then return had.kinds end
		local names, all, under, complete = {}, ns.Nodes and ns.Nodes.Kinds and ns.Nodes.Kinds() or {}, true, true
		if c.nodes then
			local en = not GetLocale or GetLocale():sub(1, 2) == "en"
			local veins = en and #lines == 1 and line == 186
			for _, l in ipairs(lines) do
				local own, ids = nodeKinds(nil, l, false, c.nodes, 99)
				if #own == 0 then own, ids = nodeKinds(nil, l, true, c.nodes, 99) end
				for k, n in ipairs(own) do
					local kind = all[ids[k]]
					if l == 356 or not (kind and KC.UNDERWATER[kind.name]) then under = false end
					if veins then veins = n:match("^(.-) Vein$") ~= nil end
					names[#names + 1] = (en and l == 186) and plural(n) or n
				end
			end
			-- Veins share the word: "Copper and Tin Veins".
			if veins and #names > 1 and #names <= 3 then
				for k, n in ipairs(names) do names[k] = n:match("^(.-) Veins$") end
				names = { andList(names) .. " Veins" }
			end
		elseif line == 356 and type(c.items) == "string" then
			under = false
			for id in c.items:gmatch("%d+") do
				local n = C().GetItemName and C().GetItemName(tonumber(id))
				if n then
					names[#names + 1] = n
				else
					-- Asked for: named on a later paint (not kept till then).
					complete = false
					if C().RequestItem then C().RequestItem(tonumber(id)) end
				end
			end
		end
		local kinds
		if #names > 0 then
			local words = #names <= 3 and andList(names) or string.format(L["%s, %s and %d more"], names[1], names[2], #names - 2)
			local short = #names == 1 and names[1] or string.format(L["%s and %d more"], names[1], #names - 1)
			-- Every kind, for the tooltip.
			local all = #names <= 3 and words or string.format(L["%s and %s"], table.concat(names, ", ", 1, #names - 1), names[#names])
			if under then
				local u = L["%s, underwater"]
				words, short, all = string.format(u, words), string.format(u, short), string.format(u, all)
			end
			local label = pair and L["Herbs and veins"] or line == 182 and L["Herbs"] or line == 186 and L["Veins"] or c.nodes and L["Pools"] or L["Fish"]
			kinds = { words = words, short = short, all = all, underwater = under, label = label }
		end
		if complete then areaKindsOf[c] = { key = key, kinds = kinds } end
		return kinds
	end
end

-- What a gathering skill goal yields, the item its action row wears (never the profession's icon, which is the skill
-- line's): the ore or herb its area (the arrow's, else the first) lists first, else the first item the step's title
-- names, else what the skill gives at that level (the ore, herb or leather of that skill band; a fishing step names
-- its fish or wears the pole, GF.SkillArt: which fish bites is the water's). -> item id | nil
local TIER_ITEM = {
	[186] = { { 65, 2770 }, { 125, 2771 }, { 175, 2772 }, { 245, 3858 }, { 300, 10620 } }, -- Copper, Tin, Iron, Mithril, Thorium Ore
	[182] = { { 70, 2447 }, { 115, 2450 }, { 160, 3355 }, { 205, 3358 }, { 230, 8836 }, { 300, 13464 } }, -- Peacebloom .. Golden Sansam
	[393] = { { 100, 2318 }, { 150, 2319 }, { 200, 4234 }, { 250, 4304 }, { 300, 8170 } }, -- Light, Medium, Heavy, Thick, Rugged Leather
}
-- The item a gathering skill line gives up to `level`, or nil.
function KC.TierItem(line, level)
	for _, t in ipairs(TIER_ITEM[line or 0] or {}) do
		if (level or 0) <= t[1] then return t[2] end
	end
	return nil
end
-- The icon of the first kind a paired step's row names for skill line `line` (its two highest kinds, KC.GatherObject
-- `alone` 2): "Gather Peacebloom and Silverleaf" wears Peacebloom, "Mine Copper" the Copper Vein's ore. -> item | nil
local function namedKindItem(view, line)
	local _, ids = nodeKinds(view, line)
	if #ids == 0 then ids = select(2, nodeKinds(view, line, true)) end
	local all = ns.Nodes and ns.Nodes.Kinds and ns.Nodes.Kinds() or {}
	local kind = all[ids[math.max(1, #ids - 1)] or 0]
	return kind and kind.icon or nil
end
-- What a gathering step's row wears as its icon: the picked area's first item, else the title's, else the rank's. A
-- paired gathering step's (KC.Mates) the first kind its goal's own row names (KC.GatherRows), so the icon is the
-- row's first word.
function KC.GatherItem(view, goal, areas)
	local mates = KC.Mates(view, goal)
	if mates and goal.skillLine ~= 393 then
		local icon = namedKindItem(view, goal.skillLine)
		if icon then return icon end
	end
	local cands = goal and goal.candidates
	local i = areas and areas.list and areas.list[1] and areas.list[1].i
	for _, a in ipairs(areas and areas.list or {}) do if a.current then i = a.i end end
	local c = cands and (cands[i or 1] or cands[1])
	local first = c and type(c.items) == "string" and tonumber(c.items:match("^(%d+)"))
	if first then return first end
	local G = access().guide()
	local step = G and view and G.steps[view.index]
	local raw = step and step.title
	local named = type(raw) == "string" and tonumber(raw:match("{item:(%d+)}"))
	if named then return named end
	return goal and KC.TierItem(goal.skillLine, goal.level) or nil
end

-- A paired gathering step's action rows (KC.Mates), one per skill in step order (Herbalism + Mining: the herbs
-- first, as the guide's title): { { gi, title, item } }, the title its skill's own action with its kinds ("Gather
-- Peacebloom and Silverleaf", "Mine Copper": ores by their metal, as the step titles say them), the item the first
-- kind it names. nil for a step of one skill, or while one skill's kinds are not known (the one combined row then).
function KC.GatherRows(view, goal, areas)
	local mates = KC.Mates(view, goal)
	if not mates then return nil end
	local G = access().guide()
	local step = G and G.steps[view.index]
	local L = ns.L
	local rows = {}
	for _, g in ipairs(mates) do
		local words = KC.GatherObject(view, g, areas, nil, 2, true)
		if not words then return nil end
		local gi
		for k, sg in ipairs(step and step.goals or {}) do if sg == g then gi = k end end
		local verb = g.skillLine == 182 and L["Gather %s"] or g.skillLine == 393 and L["Skin %s"] or L["Mine %s"]
		rows[#rows + 1] = { gi = gi, title = string.format(verb, words), item = KC.GatherItem(view, g, areas) }
	end
	return rows
end

-- A step whose one open goal is its skill ("Mine Copper and Tin until 125"; a note beside it, as Fishing's "Cast,
-- then right-click the bobber", does not count): that goal's row, the step's action in its title's words with the
-- count, wearing what it yields (KC.GatherItem), as a step with gathering areas draws it in its "areas" region,
-- which keeps it there. Without it the meter covers the goal and the step shows nothing to do.
-- -> { skill = the goal's view, goalIndex, step, title, item, covers } | nil
local function skillRow(view)
	local gi
	for i, gv in ipairs(view.goals or {}) do
		if (gv.status == "active" or gv.status == "pending") and gv.t ~= "note" then
			if gv.t ~= "skill" or gi then return nil end
			gi = i
		end
	end
	if not gi or (M.areas and M.areas(view, "profession")) then return nil end
	local G = access().guide()
	local goal = G and G.steps[view.index] and G.steps[view.index].goals[gi]
	local _, where = KC.GatherTitle(view)
	local title = KC.GatherAction(view, goal)
	return { skill = view.goals[gi], goalIndex = gi, step = view.index, title = title, where = where, item = KC.GatherItem(view, goal),
		covers = { gi } }
end

-- The words of a gathering skill step's action row as the window draws it (its areas' row, else its skill row):
-- "Gather Peacebloom and Silverleaf and mine Copper". The Next line says "the same" when a later step's would be
-- these word for word (UI/GuideFrame.lua nextOf). -> the words | nil for a step with no such row
function KC.RowAction(view)
	if not view then return nil end
	local m = (M.areas and M.areas(view, "profession")) or skillRow(view)
	return m and m.title or nil
end

-- The craft step's row: its `craft … until` goal ("Craft Woolen Cape until 100"), the recipe's colour now, about how
-- many crafts the skill still takes and the casts counted. Shown on the step that holds the goal, standing for it
-- and for what is done of the step; the step's other crafts (the bolts first) stay its own rows. A skill-only step's
-- skill row (skillRow) takes its place.
M.stretch = function(view, kind)
	if kind ~= "profession" then return nil end
	local list = skills()
	if #list == 0 then return nil end
	local st = KC.Stretch(view and view.index, ranksOf(list))
	if not (st and view and st.s == view.index) then return view and skillRow(view) or nil end
	-- A paired guide's craft is of its own skill: that skill's rank decides its colour and what is left.
	local own = skillOf(list, st.goal.skillLine)
	local learned = own.rank ~= nil
	local rank = own.rank or 0
	local a = access()
	local G = a.guide()
	local goal = st.goal
	local colour, green = KC.Colour(goal, rank)
	colour = learned and (KC.WindowColour(goal) or colour) or nil
	local left = goal.yellow and ceil(a.craftsFrom(goal, st.from, max(rank, st.from)) - 0.001) or nil
	local made = 0
	local rec = madeState()[madeKey(G, goal)]
	if type(rec) == "table" and type(rec.n) == "number" then made = rec.n end
	local gv = view.goals and view.goals[st.g]
	local covers = coverTypes(view, {}, { st.g }, true)
	local name = goal.item and itemName(goal.item, goal.itemName) or (gv and gv.subject) or goal.spellName or ""
	return { item = goal.item, recipe = goal.spell, name = name, quality = goal.item and quality(goal.item), colour = colour,
		yellow = goal.yellow, green = green, grey = goal.grey, made = made, left = left, moveOn = goal.untilSkill, rank = rank,
		learned = learned, spell = KC.SkillName(own.b.line), step = st.s, goalIndex = st.g, done = gv and gv.status == "done" or false,
		covers = covers }
end

-- The gathering verb of a material's `gather` goal: the profession it takes ("mine", "skin", "herb", "fish",
-- "disenchant"; another profession makes it: "make"), else "farm" (mobs drop it).
local GATHER_LINE = { [186] = "mine", [393] = "skin", [182] = "herb", [356] = "fish", [333] = "disenchant" }
-- The skill line whose kinds an area row names, by its verb (KC.AreaKinds).
KC.KIND_LINE = { mine = 186, herb = 182, fish = 356 }
local GATHER_SKILL = { mining = "mine", skinning = "skin", herbalism = "herb", fishing = "fish", enchanting = "disenchant" }
function KC.GatherVerb(goal)
	local w = type(goal.gather) == "table" and goal.gather or nil
	if not w then return "farm" end
	local v = (w.skillLine and GATHER_LINE[w.skillLine]) or (type(w.skill) == "string" and GATHER_SKILL[w.skill:lower()])
	if v then return v end
	if w.skill or w.skillLine then return "make" end
	return "farm"
end

-- A material goal of a profession step: a gather goal, an Auction House goal or a vendor's (not a quest's).
local function materialGoal(goal)
	if not goal.item or goal.quest then return false end
	return (goal.t == "collect" and goal.gather ~= nil) or goal.t == "auction" or goal.t == "buy"
end

-- An area's name parts from its candidate (docs/GUIDE_FORMAT.md "Gathering areas"), for the sentences that carry an
-- open ground's name mid-line ("Roam near Razor Hill, Durotar, for Copper Ore"): its subzone in the player's language
-- (ns.Names.Area by its AreaTable id, else the guide's English), its zone, and whether it is open ground named after
-- that subzone (`near`; not when the subzone is the zone itself: "Orgrimmar", never "Near Orgrimmar, Orgrimmar"). The
-- name a line starts with is the Engine's own (AreaChoices' `name`: "Near Razor Hill, Durotar", "Red Cloud Mesa").
-- -> place, zone, near
function KC.AreaParts(c)
	if type(c) ~= "table" then return nil end
	local N = ns.Names
	local place = (Engine.AreaPlace and Engine.AreaPlace(c)) or (c.aid and N and N.Area and N.Area(c.aid)) or c.area or ""
	local zone = c.map and C().GetMapName and C().GetMapName(c.map) or ""
	return place, zone, (c.near and place:lower() ~= zone:lower()) and true or false
end

-- A gathering area goal's choices for the window (Engine.AreaChoices, docs/GUIDE_FORMAT.md "Gathering areas"): the
-- ranked list cut to AREA_ROWS, best first (the arrow's area kept among them when it ranks lower); the level the
-- first area opens at while none is safe yet (`safeFrom`, list empty) and its zone (`safeZone`), for "No safe veins
-- yet · Durotar from level 8"; the area left mined out (`out`: { name, fromC, next, nextC (their candidates, for
-- the open ground's sentences), i }); and `what`: the item its nodes give most (the step's item, else the first
-- area's). nil for a goal that is no area goal.
KC.AREA_ROWS = 3
function KC.Areas(s, gi, goal)
	if not (s and goal and Engine.IsAreaGoal and Engine.AreaChoices and Engine.IsAreaGoal(goal)) then return nil end
	local v = Engine.AreaChoices(s, gi)
	if type(v) ~= "table" then return nil end
	local all, list = v.list or {}, {}
	for i = 1, min(#all, KC.AREA_ROWS) do list[i] = all[i] end
	for i = KC.AREA_ROWS + 1, #all do
		if all[i].current or all[i].picked then
			list[KC.AREA_ROWS] = all[i]
			break
		end
	end
	local cands = goal.candidates or {}
	local out
	if type(v.out) == "table" then
		local o = v.out
		out = { name = o.name, fromC = o.from and cands[o.from] or nil, next = o.next, nextC = o.i and cands[o.i] or nil, i = o.i }
	end
	local item = goal.item
	if not item then
		local c = cands[1]
		item = c and tonumber(type(c.items) == "string" and c.items:match("^(%d+)") or nil)
	end
	local verb = v.verb
	if not verb then
		local line = goal.skillLine or (type(goal.gather) == "table" and goal.gather.skillLine)
		verb = GATHER_LINE[line or 0] or KC.GatherVerb(goal)
	end
	-- Each area's own kinds (KC.AreaKinds), of the skill its rows count: its row and tooltip name them.
	local kindLine = KC.KIND_LINE[verb]
	for _, e in ipairs(list) do e.kinds = kindLine and KC.AreaKinds(kindLine, cands[e.i], v.pair) or nil end
	-- `pair`: a paired gathering step's areas, which hold both skills' veins and herbs (Engine.AreaChoices).
	return { verb = verb, pair = v.pair, list = list, safeFrom = #list == 0 and v.safeFrom or nil, safeZone = #list == 0 and v.safeZone or nil, skillFrom = #list == 0 and v.skillFrom or nil, out = out, what = item and itemName(item) or nil,
		step = s, goalIndex = gi }
end

-- Whether gather goal `goal` of step `step` needs a gathering profession (or rank) the character lacks and the guide's
-- earlier steps do not train (Materials.CanGather's "skill"), while the same step can buy the item at the Auction
-- House. A table field, not a local: the file's main chunk stays clear of Lua 5.1's local limit.
function KC.NoSkill(G, step, goal)
	local w = type(goal.gather) == "table" and goal.gather or nil
	if not (w and (w.skillLine or w.skill)) then return false end
	local buys = false
	for _, o in ipairs(step.goals or {}) do
		if o.t == "auction" and o.item == goal.item then buys = true end
	end
	if not buys then return false end
	Materials.Index(G)
	local _, why = Materials.CanGather(goal)
	return why == "skill"
end

-- A get step: per item of the step's material goals, "Get 42 Rough Stone" with the bags' count, and the ways the
-- item's goals in the step allow, each a choice: { way = "gather", verb, npc, map, minutes (for the rest at the
-- chosen spot), rate (an hour there), levels (a disenchant's green items: { min, max } Requires Level), areas (a
-- gathering area goal's choices: KC.Areas) } |
-- { way = "buy", toGet (what the bags, bank and mail still lack), copper, priceFrom (Materials.Price's source) } |
-- { way = "vendor", npc, map };
-- `current` the way the guide takes now (the goal that applies: the player's pick, else the guide's way). The
-- Auction House is no way for a Self-Found character, nor in a guide that levels one gathering profession (its own
-- material is gathered: GuideKinds.GatheringOnly), whatever the data says; there gathering is always the way. A
-- gather way needing a profession the character lacks is not offered beside the Auction House (KC.NoSkill).
M.get = function(view, kind)
	if kind ~= "profession" then return nil end
	local a = access()
	local G = a.guide()
	local step = view and G and G.steps[view.index]
	if not step then return nil end
	local list, byItem, covers = {}, {}, {}
	local selfFound = Materials.SelfFound()
	local gatherOnly = ns.GuideKinds and ns.GuideKinds.GatheringOnly and ns.GuideKinds.GatheringOnly(G) or false
	for gi, goal in ipairs(step.goals or {}) do
		local gv = view.goals and view.goals[gi]
		if gv and materialGoal(goal) then
			covers[#covers + 1] = gi
			local e = byItem[goal.item]
			if not e then
				e = { item = goal.item, name = itemName(goal.item, goal.itemName), quality = quality(goal.item), ways = {} }
				byItem[goal.item] = e
				list[#list + 1] = e
			end
			local applies = gv.status ~= "na"
			if applies and not e.goalIndex then
				e.goalIndex, e.status = gi, gv.status
				local p = type(gv.progress) == "table" and gv.progress or nil
				e.need = p and p.max or a.needOf(goal)
				e.have = min(p and p.cur or bags(goal.item), e.need)
				e.taken = gv.status ~= "done" and a.takenFrom and a.takenFrom(goal) or nil
			end
			local w
			-- A gather way that needs a gathering profession the character lacks (and the guide does not train:
			-- Materials.CanGather) is not offered while the Auction House can supply it: no "Kill and skin it" for a
			-- character without Skinning, no "Mine it" without Mining.
			if goal.t == "collect" and not (selfFound or gatherOnly) and KC.NoSkill(G, step, goal) then
				w = nil
			elseif goal.t == "collect" then
				local npc, map = placeOf(goal)
				w = { way = "gather", verb = KC.GatherVerb(goal), npc = npc, map = map }
				local areas = KC.Areas(view.index, gi, goal)
				if areas then
					-- Its areas say where; none safe yet: no place to lead to.
					w.areas, w.verb = areas, areas.verb or w.verb
					if areas.safeFrom then w.map = nil end
				else
					local fv = a.farm(goal)
					local missing = a.needOf(goal) - bags(goal.item)
					if fv and fv.minutes and fv.minutes > 0 and missing > 0 then
						w.minutes = fv.minutes
						w.rate = max(1, floor(missing * 60 / fv.minutes + 0.5))
					end
				end
				local gw = type(goal.gather) == "table" and goal.gather or nil
				if w.verb == "disenchant" and gw and gw.min and gw.max then w.levels = { gw.min, gw.max } end
			elseif goal.t == "auction" then
				if not (selfFound or gatherOnly) then
					local toGet = max(0, a.needOf(goal) - Materials.Have(goal.item))
					w = { way = "buy", toGet = toGet }
					if toGet > 0 then
						local copper, info = Materials.Price(goal.item, toGet)
						w.copper, w.priceFrom = copper, info and info.source
					end
				end
			else
				local npc, map = placeOf(goal)
				w = { way = "vendor", npc = npc, map = map }
			end
			if w then
				w.goalIndex, w.current = gi, applies or (gatherOnly and w.way == "gather")
				e.ways[#e.ways + 1] = w
			end
		end
	end
	if #list == 0 then return nil end
	for _, e in ipairs(list) do
		e.need = e.need or 0
		e.have = e.have or 0
		e.done = e.status == "done"
		if e.taken and not e.done then
			local t = e.taken
			local npc = t.npc and ((ns.Names and ns.Names.Npc and ns.Names.Npc(t.npc)) or t.name) or nil
			e.ways = { { way = t.where, npc = npc, map = t.map, goalIndex = e.goalIndex, current = true } }
		end
		e.taken = nil
	end
	return { items = list, covers = covers, bagShort = bagShortage(list) }
end

-- A specialisation choice (a step whose `spec` goals each pick one: docs/GUIDE_FORMAT.md, "Specialisations"): the
-- step's title, one option per `spec` goal for the character, in the step's order ({ goalIndex, spell, name, note:
-- what it gives, npc, npcName, map: its giver and where, state: the Engine's "picked" | "known" | "other" | nil }),
-- or per `way` goal, the guide's choice of ways ("Ways": { goalIndex, kind = "way", item: its icon, name: its label,
-- note, state: "picked" | "other" | nil }),
-- the step's `either` task, the way of not choosing yet ({ goalIndex, text, on: the player ticked it }), and the
-- step's `note` goal, said once under the options (how lasting the pick is). nil for any other step. A name that
-- ends in its profession's ("Dragonscale Leatherworking" under the Leatherworking line) is said without it
-- ("Dragonscale"): the skill line names the profession once.
M.choice = function(view, kind)
	if kind ~= "profession" then return nil end
	local a = access()
	local G = a.guide()
	local step = view and G and G.steps[view.index]
	if not step then return nil end
	local sec = G.sections and step.section and G.sections[step.section]
	local prof = sec and ((sec.skillLine and KC.SkillName(sec.skillLine)) or sec.skill)
	local function short(name)
		if type(name) ~= "string" or type(prof) ~= "string" or prof == "" then return name end
		local s = (name:gsub("%s+" .. prof:gsub("%p", "%%%0") .. "$", ""))
		return s ~= "" and s or name
	end
	local options, covers, skip, note = {}, {}, nil, nil
	for gi, goal in ipairs(step.goals or {}) do
		local gv = view.goals and view.goals[gi]
		if gv and gv.status ~= "na" then
			if goal.t == "spec" then
				options[#options + 1] = { goalIndex = gi, spell = goal.spell, name = short(gv.subject or goal.spellName), note = goal.note, npc = gv.npc,
					npcName = gv.npcName, map = gv.map, state = gv.specState }
				covers[#covers + 1] = gi
			elseif goal.t == "way" then
				-- One way of the guide's choice (format 13): its label, its icon item, its line; no giver.
				options[#options + 1] = { goalIndex = gi, kind = "way", item = goal.item, name = goal.text, note = goal.note, state = gv.wayState }
				covers[#covers + 1] = gi
			elseif goal.t == "task" and goal.either then
				skip = { goalIndex = gi, text = goal.text, on = gv.ticked and true or false }
				covers[#covers + 1] = gi
			elseif goal.t == "note" then
				note = note or goal.text
				covers[#covers + 1] = gi
			end
		end
	end
	if #options == 0 then return nil end
	return { title = view.title, step = view.index, options = options, skip = skip, note = note, covers = covers }
end

-- A gathering step that levels the skill (Mining 1-50 in an area): its `skill` goal's row (the goal view, its
-- progress) and its areas (KC.Areas), as a get step's gather way shows them. nil for any other step, and once the
-- goal is done (the step's own row says so). A paired gathering step (KC.Mates: Herbalism and Mining sharing the
-- areas) stays while either skill is still to go: `rows` one action row per skill in step order (KC.GatherRows, each
-- with its goal view `goal`: its own words, icon and count), `goals` both goal views, its areas the first open goal's
-- (one pick for both), covering both goals.
M.areas = function(view, kind)
	if kind ~= "profession" then return nil end
	local a = access()
	local G = a.guide()
	local step = view and G and G.steps[view.index]
	if not step then return nil end
	for gi, goal in ipairs(step.goals or {}) do
		local gv = view.goals and view.goals[gi]
		if goal.t == "skill" and gv and (gv.status == "active" or gv.status == "pending") then
			local areas = KC.Areas(view.index, gi, goal)
			if areas then
				-- `title`, `where`, `item`: the action row's words, its where-line, what it yields (KC.GatherAction,
				-- KC.GatherTitle, KC.GatherItem).
				local _, where = KC.GatherTitle(view)
				local title = KC.GatherAction(view, goal, areas)
				local covers, goals, rows = { gi }, nil, nil
				local mates = KC.Mates(view, goal)
				if mates then
					covers, goals = {}, {}
					for mi, g in ipairs(step.goals) do
						for _, m in ipairs(mates) do
							if m == g and view.goals[mi] then
								covers[#covers + 1] = mi
								goals[#goals + 1] = view.goals[mi]
							end
						end
					end
					rows = KC.GatherRows(view, goal, areas)
					for _, r in ipairs(rows or {}) do r.goal = view.goals[r.gi] end
				end
				return { goal = gv, goals = goals, rows = rows, step = view.index, goalIndex = gi, verb = areas.verb, areas = areas, covers = covers,
					title = title, where = where, item = KC.GatherItem(view, goal, areas) }
			end
		end
	end
	return nil
end

-- An Enchanting guide's disenchanting step ("Disenchant green items until 20": QoL/DisenchantBag.lua,
-- DisenchantBag.Step): its skill goal's row and its ways, each a choice: Disenchant greens you have (how many the
-- bags hold and the first few of them: icon and name, then how many more), Buy cheap greens at the Auction House,
-- Skip (the way out, its task). `current` the way taken (DisenchantBag.Way: the player's pick, else disenchanting
-- while the bags hold a green item, else the way out). nil for any other step and once the skill goal is done.
-- -> { goal (the skill goal's view), step, goalIndex, count, items = { entry, ... } (up to DisenchantBag.LIST),
--      more, ways = { { way = "disenchant" | "auction" | "skip", goalIndex, text, note, current } }, current, covers }
M.disenchant = function(view, kind)
	if kind ~= "profession" then return nil end
	local DB = ns.DisenchantBag
	local G = access().guide()
	local st = DB and view and G and DB.Step(G, view.index)
	if not st then return nil end
	local gv = view.goals and view.goals[st.skill]
	if not (gv and (gv.status == "active" or gv.status == "pending")) then return nil end
	local step = G.steps[view.index]
	local bagItems = DB.Scan()
	local count = #bagItems
	local items = {}
	for i = 1, min(count, DB.LIST) do items[i] = bagItems[i] end
	local current = DB.Way(G.id, count)
	local ways, covers = {}, { st.skill }
	local function way(name, gi)
		if not gi then return end
		local goal = step.goals[gi]
		ways[#ways + 1] = { way = name, goalIndex = gi, text = goal.text, note = goal.note, current = current == name }
		if gi ~= st.skill then covers[#covers + 1] = gi end
	end
	way("disenchant", st.skill)
	way("auction", st.auction)
	way("skip", st.skip)
	-- The step's action in its title's words without its "until N" ("Disenchant green items": the count column says
	-- 4/20) and where its spell is (the " · " rest), as a gathering step's action row (KC.GatherTitle); the skill line
	-- above already says the skill.
	local _, where, title = KC.GatherTitle(view)
	local sg = step.goals[st.skill]
	return { goal = gv, step = view.index, goalIndex = st.skill, title = title, where = where,
		skill = KC.SkillName(sg.skillLine) or sg.skill, level = sg.level, count = count, items = items, more = count - #items,
		ways = ways, current = current, covers = covers }
end

-- The shopping list: the materials of the section (the bracket) the step is in, each with what the character holds
-- (bags, bank, mail) of what the section's goals ask, and the way the guide takes for it ("gather" | "buy" |
-- "vendor"); `buy`: the items set to Buy still to get, for "Buy the whole list".
M.shopping = function(view, kind)
	if kind ~= "profession" then return nil end
	local a = access()
	local G = a.guide()
	if not (G and view) then return nil end
	local sec = a.sectionOf(view.index)
	local rows, at = {}, {}
	for s, step in ipairs(G.steps) do
		if a.sectionOf(s) == sec and a.stepApplies(step) then
			for _, goal in ipairs(step.goals or {}) do
				if materialGoal(goal) and a.goalApplies(goal) then
					local r = at[goal.item]
					if not r then
						r = { item = goal.item, name = itemName(goal.item, goal.itemName), quality = quality(goal.item), need = 0, way = "vendor" }
						at[goal.item] = r
						rows[#rows + 1] = r
					end
					r.need = max(r.need, a.needOf(goal))
					local way = a.materialWay(goal)
					if way then r.way = way end
				end
			end
		end
	end
	if #rows == 0 then return nil end
	local buy, met = {}, 0
	for _, r in ipairs(rows) do
		r.have = min(r.need, (Materials.Have(r.item)))
		r.toGet = r.need - r.have
		if r.toGet == 0 then met = met + 1 end
		if r.way == "buy" and r.toGet > 0 then buy[#buy + 1] = { item = r.item, name = r.name, count = r.toGet } end
	end
	return { rows = rows, met = met, buy = buy }
end

-- The trade skill window's colours come and go with it.
if ns.RegisterEvent then
	for _, e in ipairs({ "TRADE_SKILL_SHOW", "TRADE_SKILL_UPDATE", "TRADE_SKILL_CLOSE" }) do
		ns.RegisterEvent(e, function() ns.Fire("KIND_CRAFT_MADE") end)
	end
end

-- The casts of the stretch's recipe, counted per character (stretch.made).
if ns.RegisterEvent then
	ns.RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
		if unit ~= "player" or type(spellID) ~= "number" then return end
		local a = access()
		local G = a and a.guide()
		if not G then return end
		for _, st in ipairs(KC.Stretches()) do
			if st.goal.spell == spellID then
				local made = madeState()
				local key = madeKey(G, st.goal)
				local rec = made[key]
				if type(rec) ~= "table" then
					rec = { n = 0 }
					made[key] = rec
				end
				rec.n = rec.n + 1
				ns.Fire("KIND_CRAFT_MADE", spellID)
				return
			end
		end
	end, "player")
end

---------------------------------------------------------------------------
-- Reputation models
---------------------------------------------------------------------------

-- The faction the step in view raises: its `rep` goal, else the next one ahead, else the guide's first.
local function repGoal(view)
	local a = access()
	local G = a.guide()
	if not (G and G.steps) then return nil end
	local from = view and view.index or 1
	for pass = 1, 2 do
		for s = pass == 1 and from or 1, #G.steps do
			local step = G.steps[s]
			if a.stepApplies(step) then
				for g, goal in ipairs(step.goals or {}) do
					if goal.t == "rep" and goal.faction and a.goalApplies(goal) then return goal, s, g end
				end
			end
		end
	end
	return nil
end

-- A quest's reputation for `faction` from the guide's compiled rewards or the Codex: a number, or nil (never a guess).
local function repValue(goal, quest, faction)
	local r = goal and type(goal.rewards) == "table" and goal.rewards.rep
	if type(r) ~= "table" and ns.Codex and ns.Codex.Quest then
		local rec = ns.Codex.Quest(quest)
		r = rec and rec.rewards and type(rec.rewards) == "table" and rec.rewards.rep or (rec and rec.rep)
	end
	if type(r) ~= "table" then return nil end
	for _, e in ipairs(r) do
		if type(e) == "table" and (e.faction == faction or not faction) and type(e.value) == "number" then return e.value end
	end
	return nil
end

-- The step's turn-in: its first turn-in goal whose quest takes items (the step's collect goals, else the
-- quest's item objectives). -> the model's fields and the goal indexes it stands for.
local function stepTurnin(view, faction)
	local a = access()
	local G = a.guide()
	local step = view and G.steps[view.index]
	if not step then return nil end
	for g, goal in ipairs(step.goals or {}) do
		if goal.t == "turnin" and goal.quest and a.goalApplies(goal) then
			local items, covers = {}, { g }
			for gi, o in ipairs(step.goals) do
				if o.t == "collect" and o.item and (not o.quest or o.quest == goal.quest) then
					items[#items + 1] = { item = o.item, count = o.count or 1, name = itemName(o.item, o.itemName), goal = o }
					covers[#covers + 1] = gi
				elseif o.t == "accept" and o.quest == goal.quest then
					covers[#covers + 1] = gi
				end
			end
			local rec = ns.Codex and ns.Codex.Quest and ns.Codex.Quest(goal.quest)
			if #items == 0 and rec then
				for _, ob in ipairs(rec.objectives or {}) do
					if ob.type == "item" and ob.id then items[#items + 1] = { item = ob.id, count = ob.count or 1, name = itemName(ob.id, ob.text) } end
				end
			end
			if #items > 0 then
				local ready
				for _, it in ipairs(items) do
					local n = floor(bags(it.item) / it.count)
					ready = ready and min(ready, n) or n
				end
				local npc, map = placeOf(goal)
				return { quest = goal.quest, title = goal.title or (rec and rec.title) or ("#" .. goal.quest), repeatable = goal.repeatable or (rec and rec.repeatable) or nil,
					items = items, rep = repValue(goal, goal.quest, faction), npc = npc, map = map, ready = ready or 0, covers = covers, goalIndex = g, step = view.index }
			end
		end
	end
	return nil
end

local STANDING_TOP = 8

function KC.RepMeter(view)
	local goal = repGoal(view)
	if not goal then return nil end
	local standing, value, lo, hi, name = C().GetFactionStanding(goal.faction)
	name = name or goal.factionName or ""
	local covers = coverTypes(view, { rep = true })
	if not standing then
		return { kind = "rep", name = name, nameKind = "faction", value = 0, max = 0, frac = 0, seg = { 0, 0 }, ticks = {}, line = {}, faction = goal.faction,
			known = false, covers = covers }
	end
	local span = max(1, hi - lo)
	local into = value - lo
	local t = stepTurnin(view, goal.faction)
	local gain = t and t.rep and t.ready > 0 and t.rep * t.ready or 0
	local toNext = max(0, hi - value)
	local reached = type(goal.standing) == "number" and standing >= goal.standing
	local line = { toNext = toNext, next = standing < STANDING_TOP and ns.StandingName(standing + 1) or nil,
		turnins = t and t.rep and t.rep > 0 and toNext > 0 and ceil(toNext / t.rep) or nil, target = ns.StandingName(goal.standing), reached = reached }
	return { kind = "rep", name = name, nameKind = "faction", value = into, max = span, rank = ns.StandingName(standing), standing = standing,
		frac = min(1, into / span), seg = { min(1, into / span), min(1, (into + gain) / span) }, ticks = {}, line = line, faction = goal.faction,
		known = true, done = standing >= STANDING_TOP, covers = covers }
end

M.turnin = function(view, kind)
	if kind ~= "reputation" then return nil end
	local goal = repGoal(view)
	local t = stepTurnin(view, goal and goal.faction)
	if not t then return nil end
	-- The next turn-in's shortfall: the first item the bags lack.
	for _, it in ipairs(t.items) do
		local short = it.count - (bags(it.item) % it.count)
		if t.ready == 0 then
			short = it.count - min(it.count, bags(it.item))
			if short > 0 then
				t.short = { item = it.item, name = it.name, count = short }
				break
			end
		end
	end
	return t
end

-- "More reputation": the step's own other quests that pay this faction (beside the turn-in card: each with its
-- progress; their goal rows, and with them the step's header, leave the card), then the quests of the steps
-- ahead. `covers`: the step's goals the rows stand for.
M.more = function(view, kind)
	if kind ~= "reputation" then return nil end
	local goal = repGoal(view)
	if not goal then return nil end
	local a = access()
	local G = a.guide()
	local here = view and view.index or 1
	local out, seen, covers = {}, {}, {}
	local function finish()
		if #out == 0 then return nil end
		out.covers = covers
		return out
	end
	local step = G.steps[here]
	local t = step and stepTurnin(view, goal.faction)
	if t then
		local taken = {}
		for _, gi in ipairs(t.covers) do taken[gi] = true end
		for _, gi in ipairs(coverTypes(view, { rep = true })) do taken[gi] = true end
		for gi, o in ipairs(step.goals or {}) do
			if #out < 4 and not taken[gi] and o.quest and not seen[o.quest] and a.goalApplies(o) then
				-- Every goal of the quest in this step (its accept, its objectives, its turn-in): the reputation is
				-- on whichever the guide or the Codex gives it to.
				local mine, rep, progress, open = {}, nil, nil, false
				for gj, p in ipairs(step.goals) do
					if p.quest == o.quest and not taken[gj] and a.goalApplies(p) then
						mine[#mine + 1] = gj
						rep = rep or repValue(p, o.quest, goal.faction)
						local gv = view.goals and view.goals[gj]
						local st = gv and gv.status
						if st ~= "done" and st ~= "skipped" and st ~= "na" then open = true end
						if gv and type(gv.progress) == "table" and p.t ~= "accept" and p.t ~= "turnin" and not progress then
							progress = { cur = gv.progress.cur, max = gv.progress.max }
						end
					end
				end
				if rep and open then
					seen[o.quest] = true
					local rec = ns.Codex and ns.Codex.Quest and ns.Codex.Quest(o.quest)
					out[#out + 1] = { quest = o.quest, title = o.title or (rec and rec.title) or ("#" .. o.quest), rep = rep,
						once = not (o.repeatable or (rec and rec.repeatable)), progress = progress, current = true, step = here, goalIndex = gi }
					for _, gj in ipairs(mine) do covers[#covers + 1] = gj end
				end
			end
		end
	end
	for s = here + 1, #G.steps do
		local ahead = G.steps[s]
		if a.stepApplies(ahead) then
			for g, o in ipairs(ahead.goals or {}) do
				if o.t == "turnin" and o.quest and not seen[o.quest] and a.goalApplies(o) and not a.goalDone(s, g, o) then
					seen[o.quest] = true
					local rec = ns.Codex and ns.Codex.Quest and ns.Codex.Quest(o.quest)
					local from = rec and rec.repFaction == goal.faction and rec.repStanding and ns.StandingName(rec.repStanding) or nil
					local standing = C().GetFactionStanding(goal.faction)
					if from and standing and rec.repStanding <= standing then from = nil end
					out[#out + 1] = { quest = o.quest, title = o.title or (rec and rec.title) or ("#" .. o.quest), rep = repValue(o, o.quest, goal.faction),
						once = not (o.repeatable or (rec and rec.repeatable)), from = from, step = s }
					if #out >= 4 then return finish() end
				end
			end
		end
	end
	return finish()
end

-- Drop cached stretch goal refs when Guides.Release frees a deferred guide's steps.
ns.On("GUIDE_RELEASED", function(def)
	if cache.guide == def then cache.guide, cache.gen, cache.list = nil, nil, nil end
end)

return KC
