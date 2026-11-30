-- The dungeon kind's models for the guide window (docs/ARCHITECTURE.md, "Guide
-- kinds"): pure data, no frames, what the window's regions
-- (UI/GuideFrameKindDungeon.lua), the tests and the preview read through
-- Engine.KindModel(region, view). Outside the instance: the dungeon's picture and
-- name, then the step (the way in is the pick-up guide's last step); inside: the run
-- (Dungeons/Run.lua).
--
--   brief    = { key, name, art }
--   ready    = { level, floor }                    nil unless the character is below the
--       dungeon's floor (the region is left out then): come back at `floor`
--   skipped  = { key, count, items = { { quest, title, by, byTitle } } }   nil without one: the dungeon's quests left out
--       of the plan because the player skipped them (Dungeons.PickupPlan's `skipped`); by: the quest id to
--       unskip (the quest itself, or the start of its chain: byTitle names it)
--   runs     = { key, one = { n, xp } | nil, chains = { { title, n, xp, runs, other } } }   nil unless the pick-up
--       guide's plan opens a chain that needs another run (its runPlan: Dungeons.RunPlan), and only on the step
--       the guide opened at: one, what one run does (nil when it does nothing); each chain named by its last
--       quest (title), its quests after the run (n) and their XP, the runs it needs after this one (of `other`,
--       another dungeon's name, all of them)
--   tracker  = Dungeons.Run.Model()
--   nextrun  = { key, npc, object, open = { chain, ... }, left = { chain, ... }, n, xp, other, covers }   the hand-in
--       trip's ("handin" kind) stop that offers a quest for another run (its step's nextRun, Dungeons/Handin.lua):
--       open, the chains not decided yet (neither taken, picked, done nor skipped): the choice to pick the quest up
--       for that run or leave the chain out; left, those skipped (Engine.SkipQuest: "Left out:" with Unskip it).
--       chain = { quest, title, dungeon, name, other, n, xp, run, of }; n, xp: the open chains' summed; other: every
--       open one is another dungeon's; covers: the step's accept goals of those quests (their rows leave the card);
--       header: true, the step's header (the NPC who gives the quests) stays when they were its only goals left.
--       nil once every chain is taken, picked or done.
--
--   KindDungeon.KeyOf(def) -> key | nil   -- the dungeon a guide is for: its `dungeon`, a
--       Dungeons pick-up or hand-in guide's, else the dungeon its title names
--   KindDungeon.RunHead(one) -> text, fig | nil   "One run: 7 quests", "24k XP" (fig nil without XP)
--   KindDungeon.RunLine(chain, title) -> text, fig  "“The Fate of the Kingdom” needs a second run", "+9k XP";
--       title: the chain's title as the caller shows it (quoted, coloured)
--   KindDungeon.RunFig(xp) -> "+9k XP" | nil        KindDungeon.RunFacts(chain) -> "+2 quests, about 9k XP"
--   KindDungeon.NextRunLine(chain, title) -> text   "“The Fate of the Kingdom” is done inside Blackrock Depths."; a
--       chain of 3 runs or more says which first (a cut line keeps it): "Run 2 of 3: … inside Blackrock Depths."
--   KindDungeon.PickNextRun(model)    the open chains' quests are picked (CharState().nextRunPicks, by quest id):
--       the stop shows their accepts again, to take now
--   KindDungeon.LeaveNextRun(model)   the open chains are left out: Engine.SkipQuest of each quest, its undo the
--       region's own (no banner)

local ADDON, ns = ...

local type, format = type, string.format

local KD = {}
ns.KindDungeon = KD

local Engine = ns.Engine
Engine.KindModels = Engine.KindModels or {}
local M = Engine.KindModels

local function D() return ns.Dungeons end
-- The open guide, through the Engine in place now (the preview stands its own in).
local function openGuide() local En = ns.Engine; return En and En.GetGuide and En.GetGuide() end

function KD.KeyOf(def)
	if type(def) ~= "table" then return nil end
	if type(def.dungeon) == "string" then return def.dungeon end
	local lk = def.lookup
	if type(lk) == "table" and (lk.kind == "pickup" or lk.kind == "handin") and type(lk.id) == "string" then return lk.id end
	local Dg = D()
	return Dg and Dg.Find and type(def.title) == "string" and Dg.Find(def.title) or nil
end

-- The view's dungeon: its guide's (view.guide, else the open one).
local function keyOf(view)
	local Dg = D()
	if not (Dg and Dg.IsEnabled() and Dg.Load()) then return nil end
	local key = KD.KeyOf(view and view.guide or openGuide())
	return key and Dg.Get(key) and key or nil
end

local function player()
	local Lk = ns.Lookup
	return Lk and Lk.PlayerInfo and Lk.PlayerInfo() or { level = UnitLevel and UnitLevel("player") or 1 }
end

function M.brief(view)
	local key = keyOf(view)
	if not key then return nil end
	local Dg = D()
	local d = Dg.Get(key)
	return { key = key, name = d.name, art = Dg.Art and Dg.Art(key) or nil }
end

function M.ready(view)
	local key = keyOf(view)
	if not key then return nil end
	local d = D().Get(key)
	local level = player().level or 1
	local fl = d.floor or d.minLevel or 1
	if level >= fl then return nil end
	return { level = level, floor = fl }
end

-- The plan behind `skipped`, kept STALE seconds (the plan is the costly part) or until the log or the
-- player's skips change.
local STALE = 30
local cached
local function forget() cached = nil end
for _, e in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN" }) do ns.RegisterEvent(e, forget) end
ns.On("PLAYER_SKIPPED_QUEST", forget)
ns.On("PLAYER_UNSKIPPED_QUEST", forget)
KD.Forget = forget

-- The dungeon's quests the plan left out because the player skipped them (Dungeons.PickupPlan's `skipped`):
-- nil, so no region, without a skip (the character's skips are read first: no plan is built then).
function M.skipped(view)
	local key = keyOf(view)
	if not key then return nil end
	local list = ns.CharState().skippedQuests
	if type(list) ~= "table" or not next(list) then return nil end
	local Dg = D()
	local t = GetTime and GetTime() or 0
	if not (cached and cached.key == key and t - cached.at < STALE) then
		cached = { key = key, at = t, plan = Dg.PickupPlan(key) or false }
	end
	local plan = cached.plan
	if not (plan and plan.skipped and #plan.skipped > 0) then return nil end
	local C, Cx = ns.Compat, ns.Codex
	local items = {}
	for i, s in ipairs(plan.skipped) do
		local id = s.quest.id
		local rec = s.by ~= id and Cx and Cx.Quest and Cx.Quest(s.by) or nil
		items[i] = { quest = id, title = C.GetQuestTitle(id) or s.quest.title, by = s.by,
			byTitle = s.by ~= id and (C.GetQuestTitle(s.by) or ns.Names.Quest(s.by) or (rec and rec.title)) or nil }
	end
	return { key = key, count = #items, items = items }
end

-- The step each pick-up guide opened at (its first step the route does not pass over), by guide: the runs'
-- heads-up stays there, not on the steps after it.
local openedAt = setmetatable({}, { __mode = "k" })
local function openingStep(g)
	local at = openedAt[g]
	if at then return at end
	local En = ns.Engine
	at = 1
	if En.GetGuide and En.GetGuide() == g and En.StepPasses then
		for i = 1, #(g.steps or {}) do
			if not En.StepPasses(i) then at = i; break end
		end
	end
	openedAt[g] = at
	return at
end

function M.runs(view)
	local g = (view and view.guide) or openGuide()
	local rp = type(g) == "table" and g.runPlan
	if not (type(rp) == "table" and rp.more and #rp.more > 0) then return nil end
	if not (view and view.index == openingStep(g)) then return nil end
	local Dg = D()
	local chains = {}
	for i, m in ipairs(rp.more) do
		local d = m.dungeon ~= rp.key and Dg.Get(m.dungeon) or nil
		chains[i] = { title = m.finalTitle or m.title, n = #m.quests, xp = m.xp, runs = m.runs,
			other = m.dungeon ~= rp.key and (d and d.name or m.dungeon) or nil }
	end
	return { key = rp.key, one = rp.one and rp.one.n > 0 and { n = rp.one.n, xp = rp.one.xp } or nil, chains = chains }
end

local function quests(n) return n == 1 and ns.L["1 quest"] or format(ns.L["%d quests"], n) end

-- The run's words and, apart, its XP for a right-hand column ("One run: 7 quests", "24k XP"): a figure kept
-- out of the sentence never breaks across its lines.
function KD.RunHead(one)
	if not (one and one.n > 0) then return nil end
	local xp = D().RunXP(one.xp)
	return format(ns.L["One run: %s"], quests(one.n)), xp and format(ns.L["%s XP"], xp) or nil
end

function KD.RunFig(n)
	local xp = D().RunXP(n)
	return xp and format(ns.L["+%s XP"], xp) or nil
end

-- A chain's quests and XP in words (its tooltip; the hand-in trip's pick): "+2 quests, about 9k XP".
function KD.RunFacts(c)
	local q, xp = quests(c.n), D().RunXP(c.xp)
	if xp then return format(ns.L["+%s, about %s XP"], q, xp) end
	return format(ns.L["+%s"], q)
end

-- "a second run" for one more of this dungeon, "%d more runs" from two (no ordinals past second); another
-- dungeon's "a run of" / "%d runs of". Its XP apart (KD.RunFig), for the column.
function KD.RunLine(c, title)
	local L = ns.L
	local text
	if c.other and c.runs > 1 then
		text = format(L["%s needs %d runs of %s"], title, c.runs, c.other)
	elseif c.other then
		text = format(L["%s needs a run of %s"], title, c.other)
	elseif c.runs > 1 then
		text = format(L["%s needs %d more runs"], title, c.runs)
	else
		text = format(L["%s needs a second run"], title)
	end
	return text, KD.RunFig(c.xp)
end

function M.tracker()
	local Dg = D()
	return Dg and Dg.Run and Dg.Run.Model() or nil
end

-- The hand-in trip's next-run choice (the "handin" kind's region). A chain is open while its quest is neither
-- done, in the log, picked nor skipped; skipped, it is left out (one line, Unskip it brings the choice back).
local function picks() return ns.CharState().nextRunPicks end

function M.nextrun(view)
	local g = (view and view.guide) or openGuide()
	local step = type(g) == "table" and view and g.steps and g.steps[view.index]
	local list = type(step) == "table" and step.nextRun
	if type(list) ~= "table" or #list == 0 then return nil end
	local C, En, picked = ns.Compat, ns.Engine, picks() or {}
	local open, left, cover = {}, {}, {}
	for _, c in ipairs(list) do
		local q = c.quest
		if not (C.IsQuestCompleted(q) or C.IsOnQuest(q)) then
			if En.IsQuestSkipped(q) then
				left[#left + 1] = c
				cover[q] = true
			elseif not picked[q] then
				open[#open + 1] = c
				cover[q] = true
			end
		end
	end
	if #open == 0 and #left == 0 then return nil end
	local covers, object = {}, nil
	for gi, gv in ipairs(view.goals or {}) do
		if gv.t == "accept" and gv.quest and cover[gv.quest] then covers[#covers + 1] = gi end
	end
	-- A poster or another object gives them (the guide's own goals: the view's carry no giver kind).
	for _, sg in ipairs(step.goals or {}) do
		if sg.t == "accept" and sg.quest and cover[sg.quest] and sg.object then object = true end
	end
	local n, xp, other = 0, 0, #open > 0
	for _, c in ipairs(open) do
		n, xp = n + c.n, xp + c.xp
		if not c.other then other = false end
	end
	return { key = g.dungeon, npc = step.title, object = object, open = open, left = left, n = n, xp = xp, other = other or nil, covers = covers,
		header = true }
end

function KD.NextRunLine(c, title)
	local L = ns.L
	if (c.of or 0) >= 3 then return format(L["Run %d of %d: %s is done inside %s."], c.run, c.of, title, c.name) end
	return format(L["%s is done inside %s."], title, c.name)
end

function KD.PickNextRun(m)
	local st = ns.CharState()
	st.nextRunPicks = st.nextRunPicks or {}
	for _, c in ipairs(m.open) do st.nextRunPicks[c.quest] = true end
end

function KD.LeaveNextRun(m)
	for _, c in ipairs(m.open) do ns.Engine.SkipQuest(c.quest, true, true) end
end
