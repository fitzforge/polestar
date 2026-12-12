-- Polestar.Dungeons, picking up a dungeon's quests: which of a page's quests
-- this character can take before the run, what comes before each one, and a
-- guide that collects them on a travel route and ends at the entrance (the
-- door of the wing its quests are in, where the instance has one per wing). The
-- guide is a Lookup planner kind ("pickup", Lookup/Guide.lua): registered as
-- "lookup/pickup/<key>", opened in a new tab, rebuilt after /reload.
--
--   Dungeons.Kept() -> kept   -- a pick-up planning's travel answers, kept until it is done (below)
--   Dungeons.WithKept(kept, budget, fn, ...) -> fn's first result, whole
--       fn(...) with ns.TravelCost and Dungeons.PickupPlan answering from kept; budget: at most that many
--       new travel estimates, the rest queued and answered nil (whole false); nil: every estimate made
--   Dungeons.PlanQueued(kept, n)   -- makes n of the queued estimates
--   Dungeons.CanBudget() -> bool   -- Nav can tell the estimates it holds (else every one is made at once)
--   Dungeons.PickupPlan(key, offer) -> plan | nil, reason
--       offer: the heads-up's rule (UI/DungeonToast.lua: whether a dungeon
--       is due): a quest more than one level above the character
--       (Dungeons.OFFER_MARGIN) waits for its level less one, as `later`;
--       without it (the pick-up guide, however it is opened) every quest the
--       game gives now or by the dungeon's lowest level.
--       plan = { dungeon, take = { { quest, rec, giver, pre = { rec, ... }, way } }, carried = { quest, ... }, fetch = { { quest, rec, giver, fetch = true } },
--         done = n, later = n, waiting = { { quest, level, needs = rec | nil } }, closedBy = { [questId] = { questId } },
--         skipped = { { quest, by } }: quests left out because the player skipped them (`by`: the quest id they
--         skipped, the quest itself or one of its chain: Engine.SkipQuest), none of them in `take`,
--         breadcrumbs = { { id, targets = { questId }, detour = seconds | nil, far, sea, taken } } | nil }
--       way: { to, from, item, saves } when the quest's reward is the item a walk-in portal into the entrance's
--       zone asks for (Gnomer-gooooone!'s Goblin Transponder: Scooty's pad from Booty Bay to Gnomeregan, #2156);
--       the guide then does it whole (accept, objectives, turn-in) after its prerequisites, before the way
--       in, so the route in takes the pad; its accept says "Get the <item> for the pad to <to>", and its
--       prerequisites' "Unlocks a teleport to <to> from <from>" (not "Needed for"), with "Saves about N min."
--       when the pad saves 3 minutes or more on the way from where the player stands (`saves`, seconds).
--       take: quests that apply (faction, race, class), not done, not in the log,
--       not closed for good (one of the page's `closedBy` done or in the log:
--       a breadcrumb whose quest is taken, as Klockmort's Essentials once
--       Essential Artificials is; counted in `done`), not one handed in at one
--       talk and never in the log (the page's `direct`: Pozzik's Indurium Ore,
--       #2241; the hand-in guide hands it in),
--       open now or by the dungeon's lowest level (its prerequisites too:
--       one above that level puts it off as `later`, #1076; `waiting` lists
--       those, with the level each opens at and the prerequisite it waits on),
--       picked up outside from a
--       giver (not inside), or from an item that drops outside from a mob or
--       object with a known place, at MIN_DROP percent or more (any chance
--       when nothing in the dungeon drops it: the Dark Iron Map from Dun
--       Morogh's Dark Iron Spies, #1478), once the
--       item's quest's own prerequisites are done (Dungeons.DropPoint: the
--       Damp Note from Blackfathom Deeps' tunnel naga, #1380), not a follow-up
--       of another quest of this page -- unless the quests before it here are
--       errands (no objectives, any standing they name held, given (not by an
--       item, unless the item drops outside as above) and turned in outside by
--       an NPC or object this character may use: Hamuul Runetotem and Nara
--       Wildmane before Leaders of the Fang; the Damp Note's Allegiance to
--       the Old Gods before the one that sends the player after Lorgus Jett),
--       or, before one only the instance completes, ready to hand in in the log
--       to such an NPC or object (The Ancient Egg before The God Hakkar, #5357),
--       which are then done on the way as its prerequisites; one with a
--       prerequisite the guide cannot start out here waits until that one is
--       in the log or done (neither taken nor `later`): one an item starts
--       that is not in the bags, nor given by a quest before it, nor dropped
--       outside as above (The Unsent Letter, Edwin VanCleef's drop in the
--       Deadmines, before Bazil Thredd), one with no placed giver or
--       turn-in (Finkle Einhorn inside Blackrock Spire), or one whose
--       objective only an instance gives (insideOnly: Scholomance's Kirtonos
--       the Herald before Stratholme's Menethil's Gift); pre: the open
--       prerequisites, in the order they are done
--       (all of `pre`, one of `preAny`: Lookup.QuestChain), with the open
--       breadcrumbs of the page's chain each before the quest it leads to
--       (an errand turned in at that quest's giver, which nothing requires:
--       The Greenwarden before Tramping Paws, #1226; closedBy: the quest
--       that closes each). A quest done on the way to another is neither a
--       take of its own nor carried. A breadcrumb to a quest the plan takes
--       anyway (no objectives, required by none of the plan's quests) is left
--       out, from `take` and from `pre`, when it is a detour: its giver on a
--       continent no other stop is on, or over 300 seconds out of the way
--       (Castpipe's Task in Stonetalon for Gnomeregan's Data Rescue in
--       Ironforge); `breadcrumbs` says how each was judged. A breadcrumb
--       the plan takes, or one in the log, turned in where another quest the
--       plan takes is given is done on that quest's way, handed in right
--       before its accept (the last of its `pre`): the game holds a quest back
--       while its breadcrumb is in the log (Gnogaine while The Day After is,
--       #2046).
--       carried: the page's quests already in the log. fetch: those of them
--       (not ready to hand in) whose items come from objects at their giver
--       (atGiver) and are not in the bags: the guide goes to that giver for
--       the items, with no accept (#4042: Blueleaf Tubers carried, its crate,
--       manual and stick still in Ratchet); none with `offer`. giver: a point
--       { kind, id, name, map, x, y, f }, or a drop point (kind "drop",
--       Dungeons.DropPoint): the step collects the item there, then takes
--       the quest from it. Each accept carries the page's `closedBy`, so the
--       Engine passes it once taken on the way.
--   Dungeons.OfferLevel(pq, rec) -> level   -- the level the heads-up offers page quest pq from
--   Dungeons.PreDone(rec) -> bool   -- every prerequisite of Codex quest rec done (all of `pre`, one of `preAny`)
--   Dungeons.PickupGuide(key) -> def | nil, reason   -- "nothing" when there is nothing to take or fetch, no quest
--       left out because the player skipped it (the window lists those: plan.skipped) and no key or attunement
--       missing (Dungeons.KeySteps: its steps, the attunement guide's, come before the way in: the last step);
--       every quest the game gives now: a player who opens it chose the run, so
--       a quest two levels up comes along (Fitz, #3063: Corruption of Earth and
--       Seed at 49, which the heads-up's rule held back to 50); its first step goes inside once
--       when a giver offers a quest only after a visit (Dungeons.VisitFirst: the step's way in, `visit`
--       = key, is done once Dungeons.Entered; the route is planned from the door)
--   Dungeons.VisitFirst(plan, key) -> Codex quest | nil   -- see its definition
--   Dungeons.PickUp(key) -> guideId | nil, reason    -- builds, registers and opens it in a new tab
--   Dungeons.PickupLabel(plan) -> text   -- the button: "Pick up the quests", with the quests that
--       wait "(3 now · 2 at level 16)", none open now "Pick up the quests from level 16"
--   Dungeons.WaitingLines(plan) -> { text }   -- one per waiting quest: why it waits (its level,
--       the prerequisite it needs first)
--   Dungeons.OpensNote(quests, breadcrumb, note) -> text | note
--       a prerequisite's line: "Needed for “A”, “B”." (a breadcrumb:
--       "Leads to “A”."), the quests ({ title }, ...) it comes before, then
--       `note`; `note` unchanged when there are none.
--   Dungeons.OutsideWork(plan) -> { { quest, title, rec, goals, take, optional, chain = { n, of }, opens, note } }
--       what is done out in the world before the way in (#4379), in the plan's order:
--       for each take, the quests of its chain open now (its `pre` none of the others
--       wait on: chain = their place in the chain's line, Lookup.ChainProgress, the page
--       quest not counted; opens: the take's quest id; goals: the quest's whole step), then
--       for each take and each carried quest not ready to hand in, its work left out in
--       the world (Dungeons.WorkLeft's goals; an item collected at its giver is that
--       stop's, #4042); note: the quest's Codex `how` (how it is done beyond its rows:
--       the Amulet of Spirits on each Khan's spirit), the step's note. optional: none of its places in the
--       entrance's zone and the trip there from the entrance and back over
--       PICKUP_DETOUR minutes (each goal carries `optional` then). The pick-up guide
--       makes each page quest's work a step of its own, after its accept, on the
--       planned route before the way in.
--   Dungeons.WorkLeft(rec, here) -> goals, inside, other
--       a quest's open objectives (the log's lines; all of them when it is not in the
--       log): goals, those done only out in the world, as Lookup's goals nearest
--       `here` (an NPC or object placed outside every instance, an item no source
--       inside any instance gives; a quest given or turned in inside a dungeon too:
--       The Love Potion's Mistress Nagmara); an item placed nowhere but made from
--       parts: a collect of each part the world gives and the bags lack, the parts from
--       sources that need nothing first before those a friendly NPC gives (the Amulet
--       of Spirits, then the three Khans' spirits it is used on); inside: the names of
--       those whose every source is in an instance (the fourth and fifth Khans' gems);
--       other: the names of the rest (sources inside and out, a vendor or a craft only,
--       no place). An item a craft or a vendor gives too counts a drop out in the world
--       only at MIN_DROP percent or more (Glacial Cloak's Bolt of Runecloth at 0.24%: none).
--   Dungeons.RunPlan(key[, plan]) -> { key, one = { n, xp }, more = { { title, quest, quests, xp, dungeon } } } | nil
--       what one run does and the chains it opens out in the world that need an
--       instance again (The Fate of the Kingdom after Blackrock Depths), counted as
--       ChainRun counts the hand-in trip's choice. See its definition.
--   Dungeons.MarkOpens(step, quest, opens, breadcrumb)
--       puts OpensNote's line on the step's accept of `quest` (else its first
--       goal) as that goal's note, before the goal's own: the guide window
--       shows it under the goal, compact mode too, where the step's note (its
--       tip) is folded away. The pick-up and attunement guides mark every
--       quest they add to reach one of theirs (Fitz, 0.3.7-rc1: nothing on
--       A Recipe For Death's steps said they were there for the Ruins of
--       Lordaeron's The New Plague).
--   The pick-up guide's first goal also says how many of its steps are such
--   prerequisites and about how long they take: "5 of this guide's 10 steps
--   are prerequisite quests (about 1 h 15 min)." (Dungeons.PrereqTime of
--   Dungeons.PrereqSeconds summed; rounded to 5 minutes). It once read
--   "Prerequisite quests: 7 of 10 steps", which players took for their
--   progress through the guide (#2709).
--   Dungeons.PrereqSeconds(step, rec, pos) -> seconds   -- a prerequisite step's rough time:
--       the travel from `pos` through the step's goal points in order (its
--       giver, the places of its objectives, its turn-in: LK().Travel) times
--       TRAVEL_FACTOR, plus STEP_SECONDS, plus its quest's objectives
--       (Dungeons.ObjectiveSeconds); calibrated on players' recordings (below)
--   Dungeons.ObjectiveSeconds(o) -> seconds   -- a Codex quest objective's rough time:
--       KILL_SECONDS a kill, and for an item NPCs drop the kills its best drop
--       chance takes (6 Lake Skulker Moss at 60%: 10 kills); USE_SECONDS
--       anything else (an object, a talk, an item no NPC drops), per count
--   The guide lists the waiting quests at the entrance, "Comes back at level N" in the accent. When
--   the character reaches one's level while that pick-up guide is the open tab, a chat line says
--   so and its giver (the first open prerequisite's) gets a pin on the map and minimap; the arrow
--   is left alone. The pins go when the tab changes or the quest is taken.
--   Dungeons.GiverTarget(key, questId) -> point, label, firstTitle, turnIn | nil
--       where to go for the quest: the giver of its first open prerequisite
--       (its turn-in, turnIn true, when that one is in the log), firstTitle
--       its title; else the quest's own giver; for a quest an item starts,
--       the nearest place of a mob or object that drops it outside
--       (Dungeons.DropPoint)
--   Dungeons.Giver(pq, from, rec?) -> point | nil
--       a page quest's giver for this character: nil when an item starts it
--       (not one no source gives, on a quest an NPC or object also starts:
--       Warlord's Command) or it starts inside. The page keeps one giver; a quest several NPCs
--       give (Tabetha's Task: the mage trainers of both sides) goes to the
--       one of the character's side nearest `from` (Lookup.QuestEnd), never
--       to one of the other side; the page's place when it is the only one.
--       rec: the Codex quest (default: read now)
--   Dungeons.Ender(pq, from, rec?) -> point | nil
--       a page quest's turn-in for this character: the page's own place
--       when the character may talk to it, else the Codex ender of the
--       character's side nearest `from` (Lookup.QuestEnd). The page keeps
--       one ender: Storm, Earth, and Fire's is the Horde's Rau Cliffrunner,
--       and Alliance characters hand it in to Veyric Thunderhame. One of the
--       other side only when no ender is the character's.
--   Dungeons.StartDrops(key, pq, rec?) -> drops | nil
--       where the item that starts a page quest comes from, by the Codex's
--       item sources: drops = { item, itemName, inside = { src, ... },
--       outside = { src, ... } }, each list best chance first; src =
--       { kind = "npc"|"object", id, name, chance, spawns }. inside: an NPC
--       of this dungeon (its Codex `instance`); outside: one with a place
--       (spawns) outside it (the Damp Note's Blackfathom Tide Priestesses, in
--       the tunnels before the portal). nil when no item starts it, or the
--       Codex does not know the item.
--   Dungeons.DropPoint(key, pq, from, rec?) -> point | nil
--       the nearest place (from `from`) of the best outside source of the
--       item that starts the quest, one that gives it MIN_DROP percent of
--       the time or more, or, when no source inside the dungeon drops it (the
--       run cannot), the best one outside whatever its chance (known or not):
--       { kind = "drop", source = "npc"|"object", id, name,
--       map, x, y, f, z, item, itemName, chance }
--
-- Route: the cheapest path from where the player stands, through the
-- prerequisite quests (each after the quests it requires; after one,
-- the player stands at its turn-in) and the givers (one stop per giver with
-- every quest whose prerequisites are behind; a giver comes up again for a
-- quest still waiting), to the entrance (Dungeons.PlanStops: the stops at
-- hand first, then exact up to 12 stops, else the cheaper of nearest-next
-- and cheapest insertion, each improved by moving runs of up to three
-- stops). The carried quests are named in one line, the entrance
-- step's note, with a note on the hand-in guide for
-- after the run (Dungeons/Handin.lua). Travel: ns.TravelCost. The order is
-- kept per character, so a guide rebuilt without a position (after /reload)
-- keeps its route.
--
--   Dungeons.PlanStops(stops, from, finish, travel) -> order, cost
--       stops = { { inP, outP, deps = { index, ... } }, ... }
--   Dungeons.OrderStops(stops, from, finish, field, key) -> order
--       PlanStops from where the player stands, the stop keys kept as
--       CharState()[field][key]; without a position the kept order

local ADDON, ns = ...
local L = ns.L
local Dungeons = ns.Dungeons

local type, ipairs, pairs, format, sort = type, ipairs, pairs, string.format, table.sort
local max = math.max

local KIND = "pickup"
local FAR = 1e9
local MIN_DROP = 25 -- percent: a rarer drop (or one of no known chance) is left for the run, when the run can drop it; the Damp Note drops one in three
local SAME_SPOT = 10 -- seconds of travel: closer than this, a spawn on the entrance's zone is the one
-- The heads-up offers a quest from this many levels below its quest level.
Dungeons.OFFER_MARGIN = 1
-- A quest whose giver puts more than this many minutes on the way to the
-- entrance is optional work (Dungeons.OutsideWork). Ten minutes is about one
-- flight or a long walk across a zone and back: a quest worth a trip like
-- that is worth its own errand, not a stop on the way in.
Dungeons.PICKUP_DETOUR = 10

local function LK() return ns.Lookup end

local function done(id) return ns.Compat.IsQuestCompleted(id) and true or false end
local function inLog(id) return ns.Compat.IsOnQuest(id) and true or false end

-- Whether a page quest is closed for good: a quest its `closedBy` names (the
-- one a breadcrumb leads to, one of its exclusive group) is done or in the log.
local function closed(pq)
	for _, by in ipairs(type(pq.closedBy) == "table" and pq.closedBy or {}) do
		if done(by) or inLog(by) then return true end
	end
	return false
end

local function located(p)
	return type(p) == "table" and p.map ~= nil and p.x ~= nil and p.y ~= nil
end

-- Lookup.QuestEnd's { npc|object, name, spawn } -> a point.
local function endPoint(e)
	if not (e and e.spawn) then return nil end
	local s = e.spawn
	return { kind = e.npc and "npc" or "object", id = e.npc or e.object, name = e.name, map = s.map, x = s.x, y = s.y, f = s.f }
end

-- Whether an NPC point is one the character may talk to (Lookup.SideOK on
-- the Codex NPC's faction; objects and unknown NPCs are).
local function sideOK(pt, p)
	if pt.kind ~= "npc" then return true end
	local npc = ns.Codex and ns.Codex.Npc(pt.id)
	return not npc or LK().SideOK(npc.faction, p)
end

-- The item that starts a quest, in our data: a Codex start's item (`st`), or the page's startItem with its
-- `start` (`pq`). One no source gives (nothing drops, holds or sells it) on a quest an NPC or object also
-- starts is not one: that NPC gives the quest. Warlord's Command is given by Warlord Goretooth in Kargath
-- once Blood and Thunder is handed in, and the data also names Warlord Goretooth's Command, an item nothing
-- gives; read as an item start, the pick-up guide never took it and the hand-in trip sent players back into
-- Blackrock Spire for it.
local function sourced(id)
	local it = id and ns.Codex and ns.Codex.Item(id)
	return type(it) == "table" and type(it.sources) == "table" and #it.sources > 0
end
local function codexStartItem(st)
	local id = st and st.item and st.item[1]
	if id and (#(st.npc or {}) + #(st.object or {})) > 0 and not sourced(id) then return nil end
	return id
end
local function pageStartItem(pq)
	local id = type(pq.startItem) == "table" and pq.startItem.id or nil
	local s = pq.start
	if id and s and (s.kind == "npc" or s.kind == "object") and s.id and not sourced(id) then return nil end
	return id
end

function Dungeons.Giver(pq, from, rec)
	local s = pq.start
	if pageStartItem(pq) or pq.inside or (s and (s.kind == "item" or s.inside)) then return nil end
	local Lk = LK()
	rec = rec or (ns.Codex and ns.Codex.Quest(pq.id))
	local st = rec and rec.start
	if codexStartItem(st) then return nil end
	local p = Lk.PlayerInfo()
	local page = s and (s.kind == "npc" or s.kind == "object") and s.id and located(s) and sideOK(s, p)
		and { kind = s.kind, id = s.id, name = s.name, map = s.map, x = s.x, y = s.y, f = s.f } or nil
	local givers = st and (#(st.npc or {}) + #(st.object or {})) or 0
	if page and givers <= 1 then return page end
	if givers > 0 then
		local e = Lk.QuestEnd(st, from, p)
		if e and e.hostile then return nil end
		if e then return endPoint(e) end
	end
	return page
end

function Dungeons.Ender(pq, from, rec)
	local f = pq.finish
	local page = f and (f.kind == "npc" or f.kind == "object") and f.id and located(f)
		and { kind = f.kind, id = f.id, name = f.name, map = f.map, x = f.x, y = f.y, f = f.f } or nil
	local Lk = LK()
	local p = Lk.PlayerInfo()
	if page and sideOK(page, p) then return page end
	rec = rec or (ns.Codex and ns.Codex.Quest(pq.id))
	local e = rec and Lk.QuestEnd(rec["end"], from, p)
	if e and not e.hostile then return endPoint(e) end
	return page or endPoint(e)
end

-- The item that starts a page quest -> item id | nil.
local function startItemOf(pq, rec)
	local own = pageStartItem(pq)
	if own then return own end
	local s = pq.start
	if s and s.kind == "item" and s.id then return s.id end
	return codexStartItem(rec and rec.start)
end

local function byChance(a, b) return (a.chance or 0) > (b.chance or 0) end

function Dungeons.StartDrops(key, pq, rec)
	local C = ns.Codex
	if not C then return nil end
	rec = rec or C.Quest(pq.id)
	local id = startItemOf(pq, rec)
	local item = id and C.Item(id)
	if not item then return nil end
	local out = { item = id, itemName = item.name, inside = {}, outside = {} }
	for _, src in ipairs(item.sources or {}) do
		local kind, sid, r
		if src.type == "drop" and src.npc then
			kind, sid, r = "npc", src.npc, C.Npc(src.npc)
		elseif src.type == "object" and src.object then
			kind, sid, r = "object", src.object, C.Object(src.object)
		end
		if r then
			local d = { kind = kind, id = sid, name = r.name, chance = src.chance, spawns = r.spawns, faction = r.faction,
				requiresQuests = src.requiresQuests }
			if (src.instance or r.instance) == key then
				out.inside[#out.inside + 1] = d
			elseif not (src.instance or r.instance) and r.spawns and #r.spawns > 0 then
				out.outside[#out.outside + 1] = d
			end
		end
	end
	sort(out.inside, byChance)
	sort(out.outside, byChance)
	return out
end

-- The spawn of `spawns` to send the player to: the nearest (Lookup.Nearest),
-- or the nearest on map `zone` when that is no more than SAME_SPOT seconds
-- farther. The same spot is often listed on two maps (Blackfathom Deeps'
-- Tide Priestesses on Ashenvale and Darkshore, yards apart), and the guide
-- step should name the entrance's zone.
local function spawnOn(spawns, from, zone)
	local Lk = LK()
	local best, t = Lk.Nearest(spawns, from)
	if not (best and zone) or best.map == zone then return best end
	local own = {}
	for _, s in ipairs(spawns) do if s.map == zone then own[#own + 1] = s end end
	local o, ot = Lk.Nearest(own, from)
	if o and (not t or not ot or ot <= t + SAME_SPOT) then return o end
	return best
end

function Dungeons.DropPoint(key, pq, from, rec)
	local d = Dungeons.StartDrops(key, pq, rec)
	if not d then return nil end
	local dg = Dungeons.Get(key)
	local zone = dg and dg.entrance and dg.entrance.map
	-- Nothing inside drops it: the run is no second chance, so the outside
	-- sources are the only way, rare or of unknown chance (#1478: the Hall of
	-- Thanes' Underground Map starts from the Dark Iron Map, which only Dun
	-- Morogh's Dark Iron Spies drop, one kill in ten in players' recordings).
	-- Only a mob of no faction (one killed for it): a friendly NPC listed as
	-- the source hands the item over for something else first (Highlord
	-- Demitrian's Vessel of Rebirth, after the Bindings).
	local only = #d.inside == 0
	local blocked
	for _, s in ipairs(d.outside) do
		if (s.chance and s.chance >= MIN_DROP) or (only and s.kind == "npc" and not s.faction) then
			local p = spawnOn(s.spawns, from, zone)
			if p then
				local point = { kind = "drop", source = s.kind, id = s.id, name = s.name, map = p.map, x = p.x, y = p.y, f = p.f, z = p.z,
					item = d.item, itemName = d.itemName, chance = s.chance, requiresQuests = s.requiresQuests }
				if (ns.Compat.GetItemCount(d.item, true) or 0) > 0 then return point end
				local steps, why, q = LK().DropQuestSteps(s, LK().PlayerInfo(), from)
				if steps then point.dropSteps = steps; return point end
				point.dropBlocked, point.dropQuest = why, q
				blocked = blocked or point
			end
		end
	end
	return blocked
end

local function hasClass(list, class)
	if type(list) ~= "table" or #list == 0 or not class then return true end
	for _, c in ipairs(list) do
		if c == class then return true end
	end
	return false
end

-- Profession: a quest for a profession the character has not learned (The
-- Demon Forge, Sweet Serenity: blacksmiths; The Spectral Chalice: miners)
-- is offered only to one who has it (Lookup.QuestBlock, as #2118's follow-ups).
local NOT_YOURS = { faction = true, race = true, class = true, profession = true }

-- Whether a chain quest is an errand: nothing to do but talk (no
-- objectives, and any standing it names already held), given (not by an
-- item) and turned in outside by an NPC or object this character may use
-- (Wailing Caverns' Hamuul Runetotem and Nara Wildmane, Thunder Bluff before
-- Leaders of the Fang). Such a quest does not block the one after it even
-- when it is also on this page; it is done on the way instead. One an item
-- starts (Nefarian's head, a note that drops inside) is not one.
local function errand(r, from, p)
	if #(r.objectives or {}) > 0 then return false end
	if r.repFaction and r.repStanding
		and (tonumber((ns.Compat.GetFactionStanding(r.repFaction))) or 4) < r.repStanding then
		return false
	end
	local st = r.start
	if not st or codexStartItem(st) then return false end
	local Lk = LK()
	local g = Lk.QuestEnd(st, from, p)
	if not (g and g.spawn and not g.hostile) then return false end
	local e = Lk.QuestEnd(r["end"], g.spawn, p)
	return (e and e.spawn and not e.hostile) and true or false
end

-- Whether a chain quest of this page is done on the way, before the way in, like an errand: every one of
-- its objectives can be done out in the world (an NPC or object placed outside every instance, an item a
-- mob or object placed out there gives, whatever the run gives too), it is given and turned in outside by
-- an NPC or object this character may use, on the entrance's map or within PICKUP_DETOUR minutes of it
-- there and back (`e`), and the NPC it is turned in to gives `nextRec`, the next quest of the chain (the
-- caller checks that one needs the instance). Gnogaine's phial is filled on the Irradiated Invaders at
-- Gnomeregan's door and handed in to Ozzie Togglevolt in Kharanos, who then gives The Only Cure is More
-- Green Glow, whose fallout only the instance gives: done the other way round (Gnogaine left to the run),
-- the follow-up took a second run. Uldaman's Necklace Recovery is handed in in Orgrimmar: too far.
local function placedOut(x) return x and not x.instance and type(x.spawns) == "table" and #x.spawns > 0 end
local function outsideFirst(r, nextRec, from, p, e)
	local objs = r.objectives or {}
	if #objs == 0 or not nextRec then return false end
	local C = ns.Codex
	for _, o in ipairs(objs) do
		local ok = false
		if (o.type == "kill" or o.type == "talk") and o.id then ok = placedOut(C.Npc(o.id))
		elseif o.type == "object" and o.id then ok = placedOut(C.Object(o.id))
		elseif o.type == "item" and o.id then
			local it = C.Item(o.id)
			for _, src in ipairs(it and it.sources or {}) do
				local x = (src.type == "drop" and src.npc and C.Npc(src.npc)) or (src.type == "object" and src.object and C.Object(src.object)) or nil
				if not src.instance and placedOut(x) then ok = true end
			end
		end
		if not ok then return false end
	end
	local ends, starts = r["end"] or {}, nextRec.start or {}
	local same = false
	for _, kind in ipairs({ "npc", "object" }) do
		for _, a in ipairs(ends[kind] or {}) do
			for _, b in ipairs(starts[kind] or {}) do if a == b then same = true end end
		end
	end
	if not same then return false end
	local Lk = LK()
	local g = Lk.QuestEnd(r.start, from, p)
	if not (g and g.spawn and not g.hostile) then return false end
	local en = Lk.QuestEnd(ends, g.spawn, p)
	if not (en and en.spawn and not en.hostile) then return false end
	if not (e and e.map and e.x and e.y) then return false end
	if en.spawn.map == e.map then return true end
	local there = { map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil }
	local a, b = Lk.Travel(there, en.spawn), Lk.Travel(en.spawn, there)
	return a ~= nil and b ~= nil and a + b <= Dungeons.PICKUP_DETOUR * 60
end

-- Whether a chain quest of this page is ready to hand in, in the log, to an NPC or object this character may
-- use, so it is handed in on the way and the next quest of the chain taken before the way in (the caller
-- checks that one needs the instance): The Ancient Egg, its egg filled out in the Hinterlands, to Yeh'kinya,
-- who then gives The God Hakkar, whose essence only the Sunken Temple gives (#5357). Left to the hand-in
-- guide, that follow-up came only after the run, as "Next run": a second run for a quest this one could do.
-- A follow-up out in the world (Return to Dalar after Arugal Must Die) stays the hand-in guide's: after the
-- run, the pick-up guide would come back for it (#2765).
local function readyOut(r, from, p)
	if not (inLog(r.id) and ns.Compat.IsQuestReadyForTurnIn(r.id)) then return false end
	local e = LK().QuestEnd(r["end"], from, p)
	return (e and e.spawn and not e.hostile) and true or false
end

-- Whether the pick-up guide can start chain quest r out here, as its step
-- (Lookup.QuestStep) would: a turn-in with a place, and a giver with one or
-- the item that starts it, in the bags or given by a quest before it in the
-- chain (`before`, records). One that is only a "First do the quest" note, or
-- an accept from an item the character lacks (Edwin VanCleef's An Unsent
-- Letter, inside the Deadmines), is not.
local function startable(r, before, from, p)
	local Lk = LK()
	local st = r.start
	local g = Lk.QuestEnd(st, from, p)
	local e = Lk.QuestEnd(r["end"], g and g.spawn or from, p)
	if not (e and e.spawn) then return false end
	if g and g.spawn then return true end
	local item = st and st.item and st.item[1]
	if not item then return false end
	if (tonumber(ns.Compat.GetItemCount(item, true)) or 0) > 0 then return true end
	for _, b in ipairs(before) do
		for _, list in ipairs({ b.rewards or {}, b.choices or {} }) do
			for _, id in ipairs(list) do
				if id == item then return true end
			end
		end
	end
	return false
end

-- Where the Codex says an item comes from, as insideOnly reads it: within (a mob or object of an instance, or
-- one with no place at all that names its instance), outside (a vendor, a craft, a source the Codex does not
-- hold, a mob or object placed out in the world).
local function itemWhere(itemId)
	local C = ns.Codex
	local it = C.Item(itemId)
	local within, outside = false, false
	for _, src in ipairs(it and it.sources or {}) do
		local x = (src.type == "drop" and src.npc and C.Npc(src.npc)) or (src.type == "object" and src.object and C.Object(src.object)) or nil
		if (src.type == "drop" or src.type == "object") and src.instance then
			within = true -- the Codex names its instance, even for an object it holds no record of (#2883)
		elseif not x then
			outside = true -- a vendor, a craft, a source the Codex does not hold
		elseif x.instance then
			within = true
		elseif x.spawns and #x.spawns > 0 then
			outside = true
		end
	end
	return within, outside
end

-- Whether one of chain quest r's objectives can only be done inside an
-- instance, so not on a pick-up guide's way: a kill or talk of an NPC, or an
-- object to use, the Codex places in an instance and nowhere outside (Upper
-- Blackrock Spire's Rookery Eggs before Scholomance's Dawn's Gambit), or an item whose sources
-- the Codex knows are all mobs or objects of an instance or with no place
-- at all, one of them in an instance (no vendor, craft or placed mob or
-- object outside). Stratholme's pick-up guide sent Horde players through
-- Scholomance for Menethil's Gift (Kirtonos the Herald, Doctor Theolen
-- Krastinov) and after dungeon armour for Just Compensation (Bracers of
-- Valor): over five hours of "picking up" on the route planner's estimate.
-- An item with no source of its own that is made from parts (the Codex's
-- madeFrom, as Dungeons.WorkLeft reads it) is one when every part is, by
-- the same rule: The God Hakkar's Filled Egg of Hakkar, made from the
-- Essence of Hakkar that only NPCs of the Sunken Temple drop (#5357). One
-- part out in the world makes it none.
-- An objective the Codex knows nothing of is not one.
local function insideOnly(r)
	local C = ns.Codex
	local function inside(x) return x and x.instance and not (x.spawns and #x.spawns > 0) end
	for _, o in ipairs(r.objectives or {}) do
		if (o.type == "kill" or o.type == "talk") and o.id then
			if inside(C.Npc(o.id)) then return true end
		elseif o.type == "object" and o.id then
			if inside(C.Object(o.id)) then return true end
		elseif o.type == "item" and o.id then
			local within, outside = itemWhere(o.id)
			if not (within or outside) and type(o.madeFrom) == "table" and #o.madeFrom > 0 then
				within = true
				for _, part in ipairs(o.madeFrom) do
					local pIn, pOut = itemWhere(part)
					if not pIn or pOut then within = false; break end
				end
			end
			if within and not outside then return true end
		end
	end
	return false
end

-- A page quest's side when neither the Codex nor the quest database knows
-- it: that of the quests of this page it leads to (its `closedBy`, the page
-- quests whose chain names it) when they are all one side's. In Search of
-- Thaelrid leads only to the Alliance's Blackfathom Villainy (#1026).
local function ledSide(key, pq)
	local Lk, C = LK(), ns.Codex
	local side
	local function by(id)
		local q = Dungeons.Quest(key, id)
		local r = C.Quest(id)
		local s = (r and Lk.QuestSide(r)) or (q and q.faction)
		if s == "AH" or (side and s and s ~= side) then side = false end
		if side ~= false and s then side = s end
	end
	-- Only the page's own quests: `closedBy` also names quests exclusive with
	-- it elsewhere, which say nothing of its side (Tabetha's Task, closed once
	-- the Horde's Stinglasher is taken, #4508, is still the Alliance's too).
	for _, id in ipairs(type(pq.closedBy) == "table" and pq.closedBy or {}) do
		if Dungeons.Quest(key, id) then by(id) end
	end
	for _, q in ipairs(Dungeons.Quests(key)) do
		for _, id in ipairs(q.chain or {}) do
			if id == pq.id then by(q.id) end
		end
	end
	return side or nil
end

-- Why a page quest is not for this character (faction, race, class, profession) | nil.
-- The character's own faction decides, never the page's filter.
local function notYours(key, pq, rec, p)
	local Lk = LK()
	if rec then
		local why = Lk.QuestBlock(rec, p)
		if NOT_YOURS[why] then return why end
	end
	local side = (rec and Lk.QuestSide(rec)) or pq.faction or ledSide(key, pq)
	if not Lk.SideOK(side, p) then return "faction" end
	if not hasClass(pq.classes, p.class) then return "class" end
	return nil
end

-- Whether quest record r starts at an NPC or object of `ends` (a record's
-- start/end lists).
local function startsAt(r, ends)
	local st = r.start
	if not (st and type(ends) == "table") then return false end
	for _, kind in ipairs({ "npc", "object" }) do
		for _, a in ipairs(st[kind] or {}) do
			for _, b in ipairs(ends[kind] or {}) do
				if a == b then return true end
			end
		end
	end
	return false
end

-- Whether every prerequisite of record r is done (all of `pre`, one of
-- `preAny`). Dungeons.PreDone: the hand-in guide's direct hand-ins ask it too.
local function preDone(r)
	for _, id in ipairs(r.pre or {}) do
		if not done(id) then return false end
	end
	local any = r.preAny or {}
	if #any == 0 then return true end
	for _, id in ipairs(any) do
		if done(id) then return true end
	end
	return false
end
Dungeons.PreDone = preDone

-- Whether a chain quest is a delivery an item starts that drops outside
-- (Dungeons.DropPoint), turned in outside by an NPC or object this
-- character may use, with its own prerequisites done: Blackfathom Deeps'
-- Allegiance to the Old Gods, the Damp Note from the tunnel naga to Je'neu
-- Sancrea, who then gives the quest for Lorgus Jett (#1380). Done on the
-- way like an errand. One whose own prerequisites are still open is not, so
-- no trip is added for them (Trouble in the Deeps, from Stonetalon).
local function dropErrand(key, r, from, p)
	if #(r.objectives or {}) > 0 or not preDone(r) then return false end
	local d = Dungeons.DropPoint(key, r, from, r)
	if not d then return false end
	local e = LK().QuestEnd(r["end"], d, p)
	return (e and e.spawn and not e.hostile) and true or false
end

-- pre (a page quest's open prerequisites, in order) with the open
-- breadcrumbs of its chain spliced in (#1226: Wetlands' The Greenwarden from
-- Menethil Harbor before Tramping Paws, on the way to Rethiel). A breadcrumb
-- is a quest the page's chain lists that no quest of the chain names as a
-- prerequisite (the game does not require it), an errand this character can
-- take now that is turned in at the giver of one of the open prerequisites
-- still to take: it goes right before that one, and `closedBy[id]` names
-- the quest that closes it, so the Engine passes it once that is taken.
-- -> pre (a new list when one is spliced in)
local function withBreadcrumbs(pq, rec, pre, onPage, from, p, closedBy)
	local ids = type(pq.chain) == "table" and pq.chain or nil
	if not ids or #pre == 0 then return pre end
	local C, Lk = ns.Codex, LK()
	local named = { [pq.id] = true }
	local function name(r)
		for _, id in ipairs(r.pre or {}) do named[id] = true end
		for _, id in ipairs(r.preAny or {}) do named[id] = true end
	end
	name(rec)
	for _, r in ipairs(pre) do
		named[r.id] = true
		name(r)
	end
	local before = {}
	for _, id in ipairs(ids) do
		local b = not (named[id] or onPage[id] or done(id) or inLog(id)) and C.Quest(id) or nil
		-- A grey breadcrumb is left out: the game hides it from the giver's
		-- window unless low-level quests are shown (The Barrens Oases, a
		-- level 10 quest Arch Druid Hamuul never showed anyone from 16, #1436).
		if b and b.level and ns.Compat.IsQuestTrivial(b.level, p.level) then b = nil end
		if b and not Lk.QuestBlock(b, p) and preDone(b) and errand(b, from, p) then
			for _, r in ipairs(pre) do
				if not inLog(r.id) and startsAt(r, b["end"]) then
					local list = before[r.id] or {}
					before[r.id] = list
					list[#list + 1] = b
					closedBy[id] = { r.id }
					break
				end
			end
		end
	end
	if not next(before) then return pre end
	local out = {}
	for _, r in ipairs(pre) do
		for _, b in ipairs(before[r.id] or {}) do out[#out + 1] = b end
		out[#out + 1] = r
	end
	return out
end

-- A breadcrumb the plan would take on a long detour (the dungeon sweep,
-- 2026-11-08: Gnomeregan's Alliance guide sent a Stormwind player to
-- Stonetalon for Castpipe's Task and to Darnassus for Klockmort's Essentials,
-- both leading to Ironforge quests it took anyway). A breadcrumb here is a
-- quest the plan accepts that has no objectives, that no quest of the plan
-- names as a prerequisite (the game does not require it), and that is turned
-- in where another quest the plan accepts is given (its target). Its detour
-- is the cheapest insertion of its giver on the way to its target's giver,
-- from where the player stands, the entrance, or any other stop of the plan
-- (another giver, a chain quest's giver or turn-in), breadcrumbs left out
-- (one with a prerequisite of its own in the plan: from that one's turn-in
-- or the entrance only; a delivery across the sea without one: from where
-- the player stands only, when located):
-- min over A of T(A, giver) + T(giver, target) - T(A, target). It is left out
-- when its giver is on a continent none of those anchors is on, when the
-- detour is over DETOUR seconds, or when it is a delivery across the sea
-- (its giver on another continent than every one of its targets) and the
-- detour is over NEAR seconds. Kept: one on the way (Tinkmaster Overspark
-- in Stormwind for a player there, The Greenwarden in Menethil Harbor,
-- #1226), one across the sea from a giver beside the player (Tabetha's Task
-- at a city's mage trainer), and any the plan cannot place.
-- DETOUR: over every dungeon page, both sides, the breadcrumbs players take
-- on the way cost at most 185 s (Speak with Ruga from Orgrimmar, A Troubled
-- Spirit), the real detours at least 479 s (Tran'rek in Stranglethorn for
-- Zul'Farrak's Scarab Shells in Tanaris); 300 s (about one zone crossed and
-- back) leaves a clear margin on both sides, and is many times what a
-- breadcrumb's few hundred XP takes to earn at these levels.
-- NEAR: a breadcrumb that crosses the sea is worth its few hundred XP only
-- when its giver is in the town the player is in (#1402, Geekmandem: from
-- Stonetalon Peak, Castpipe's Task at Windshear Crag cost 200 s of the
-- route, a walk of 394 s, for 230 XP and a quest Ironforge gives anyway;
-- #2795: at Nijel's Point for Scarlet Monastery, Brother Anton from Brother
-- Crowley in Stormwind is judged from where the player stands rather than
-- from other Eastern Kingdoms stops on the route).
-- Kept: Tabetha's Task at the Undercity's mage trainer for a player in the
-- Undercity (100 s), at Stormwind's (4 s). Left out
-- besides Castpipe's Task: A Troubled Spirit (Orgrimmar to Stonard, 185 s),
-- Tran'rek from the Undercity (Booty Bay to Gadgetzan, 243 s). 150 s sits
-- between.
-- The hand-in guide holds a follow-up's turn-in to the same limit (Dungeons/Handin.lua).
Dungeons.DETOUR = 300
local DETOUR = Dungeons.DETOUR
local NEAR = 150

local function continentOf(pt)
	return pt and pt.map and (ns.Compat.MapToWorld(pt.map, pt.x, pt.y, pt.f)) or nil
end

-- plan, from -> plan without its detours; plan.breadcrumbs lists every
-- breadcrumb it judged, by id: { id, targets = { ids }, detour = seconds |
-- nil, far = another continent, sea = a delivery across the sea, taken }.
local function dropDetours(plan, from, p)
	local Lk, C = LK(), ns.Codex
	local T = Lk.Travel
	local recs, at, named, ids = {}, {}, {}, {}
	local stops = {}
	local function stop(pt) if located(pt) then stops[#stops + 1] = pt end end
	local function add(id, r, pt)
		if recs[id] or not r then return end
		recs[id], at[id] = r, pt
		ids[#ids + 1] = id
	end
	for _, t in ipairs(plan.take) do
		add(t.quest.id, t.rec or C.Quest(t.quest.id), t.giver)
		for _, q in ipairs(t.pre) do
			local g = Lk.QuestEnd(q.start, from, p)
			add(q.id, q, g and g.spawn)
		end
	end
	table.sort(ids)
	for _, r in pairs(recs) do
		for _, id in ipairs(r.pre or {}) do named[id] = true end
		for _, id in ipairs(r.preAny or {}) do named[id] = true end
	end
	-- breadcrumb id -> the quests it leads to (a delivery: turned in to
	-- someone other than its giver, who gives a quest of the plan)
	local crumbs = {}
	for _, id in ipairs(ids) do
		local r = recs[id]
		if not named[id] and not inLog(id) and #(r.objectives or {}) == 0 and located(at[id]) and not startsAt(r, r["end"]) then
			for _, tid in ipairs(ids) do
				if tid ~= id and located(at[tid]) and startsAt(recs[tid], r["end"]) then
					crumbs[id] = crumbs[id] or {}
					crumbs[id][#crumbs[id] + 1] = tid
				end
			end
		end
	end
	if not next(crumbs) then return plan end
	-- The other stops: where the player stands, the entrance, every other
	-- giver and chain turn-in.
	stop(from)
	stop(plan.dungeon.entrance)
	for _, id in ipairs(ids) do
		if not crumbs[id] then
			stop(at[id])
			local e = Lk.QuestEnd(recs[id]["end"], at[id] or from, p)
			stop(e and e.spawn)
		end
	end
	-- A breadcrumb with a prerequisite of its own in the plan opens only once
	-- that one is turned in: its detour is measured from there (and from the
	-- entrance), never from a stop the route passes before it. Blackrock
	-- Spire's Tinkee Steamboil, Felnok Steelspring's in Winterspring, opens
	-- after Return to Tinkee is handed in at Flame Crest; measured from
	-- Felnok's own earlier visit it looked free, and the Horde guide flew
	-- back to Winterspring and to the Badlands for it (over half an hour).
	local function afterOwn(r)
		local list
		for _, k in ipairs({ "pre", "preAny" }) do
			for _, pid in ipairs(r[k] or {}) do
				if recs[pid] then
					local e = Lk.QuestEnd(recs[pid]["end"], at[pid] or from, p)
					if e and located(e.spawn) then
						list = list or {}
						list[#list + 1] = e.spawn
					end
				end
			end
		end
		if list and located(plan.dungeon.entrance) then list[#list + 1] = plan.dungeon.entrance end
		return list
	end
	local drop = {}
	plan.breadcrumbs = {}
	for _, id in ipairs(ids) do
		local targets = crumbs[id]
		if targets then
			local g = at[id]
			local c, near = continentOf(g), false
			-- A delivery across the sea: no target given on its giver's continent.
			local sea = c ~= nil
			for _, tid in ipairs(targets) do
				local tc = continentOf(at[tid])
				if tc == nil or tc == c then sea = false end
			end
			local own = afterOwn(recs[id])
			local anchors = own or (sea and located(from) and { from }) or stops
			for _, a in ipairs(anchors) do near = near or continentOf(a) == c end
			local best
			for _, a in ipairs(anchors) do
				for _, tid in ipairs(targets) do
					local x, y, z = T(a, g), T(g, at[tid]), T(a, at[tid])
					if x and y and z and (not best or x + y - z < best) then best = x + y - z end
				end
			end
			local far = c ~= nil and not near
			drop[id] = far or (best ~= nil and (best > DETOUR or (sea and best > NEAR)))
			plan.breadcrumbs[#plan.breadcrumbs + 1] = { id = id, targets = targets, detour = best, far = far, sea = sea, taken = not drop[id] }
		end
	end
	if not next(drop) then return plan end
	local take = {}
	for _, t in ipairs(plan.take) do
		if not drop[t.quest.id] then
			local pre = {}
			for _, q in ipairs(t.pre) do
				if not drop[q.id] then pre[#pre + 1] = q end
			end
			t.pre = pre
			take[#take + 1] = t
		end
	end
	plan.take = take
	return plan
end

-- A breadcrumb holds the quest it leads to back while it is in the log: in
-- players' recordings, The Forgotten Pools was refused to 12 people while The
-- Barrens Oases was in their log and offered to 30 who never had it, and the
-- Gnomeregan guide took The Day After and then asked Ozzie Togglevolt for
-- Gnogaine (#2046). A take, or a quest in the log, with no objectives of its
-- own and nothing before it, turned in where another take is given (its
-- target, as dropDetours reads breadcrumbs), goes on its target's way: the
-- last of the target's `pre`, so the guide takes it if need be and hands it
-- in right before the target's accept; its accept keeps the quests that close
-- it (`closedBy`). Neither a take of its own nor carried then.
-- plan, key -> plan
local function crumbsFirst(plan, key)
	local C = ns.Codex
	local function recOf(t) return t.rec or C.Quest(t.quest.id) end
	local function crumb(r)
		return r and #(r.objectives or {}) == 0 and not startsAt(r, r["end"])
	end
	local function onWay(id, r)
		for _, t in ipairs(plan.take) do
			local tr = recOf(t)
			if t.quest.id ~= id and not t.crumbOf and tr and startsAt(tr, r["end"]) then
				for _, q in ipairs(t.pre) do
					if q.id == id then return true end
				end
				t.pre[#t.pre + 1] = r
				local pq = Dungeons.Quest(key, id)
				plan.closedBy[id] = (pq and type(pq.closedBy) == "table" and pq.closedBy) or { t.quest.id }
				return true
			end
		end
		return false
	end
	local take = {}
	for _, t in ipairs(plan.take) do
		local r = recOf(t)
		if #t.pre == 0 and crumb(r) and onWay(t.quest.id, r) then
			t.crumbOf = true
		else
			take[#take + 1] = t
		end
	end
	plan.take = take
	local carried = {}
	for _, pq in ipairs(plan.carried) do
		local r = C.Quest(pq.id)
		if not (crumb(r) and onWay(pq.id, r)) then carried[#carried + 1] = pq end
	end
	plan.carried = carried
	return plan
end

-- The level from which the heads-up offers page quest pq (rec: its Codex
-- quest): one below its quest level (Fitz, 2026-11-10: the game offers many
-- 3-5 levels early, and the dungeon cards stacked up there), never below the
-- level the game takes it at.
function Dungeons.OfferLevel(pq, rec)
	local qlvl = (rec and tonumber(rec.level)) or tonumber(pq.level) or 0
	return max(qlvl - Dungeons.OFFER_MARGIN, (rec and rec.minLevel) or pq.minLevel or 1)
end

-- A page quest whose only reward is money, with no experience and no item:
-- a repeatable hand-in such as Indurium Ore's six silver, which the Uldaman
-- pick-up guide reached through seven quests before it (#2092). The page's
-- rewards (Dungeons.Quest: rewards = { items, xp, money }) and the Codex
-- record's say so; a quest whose rewards the data does not know (no money
-- either: a Forever quest without a reward row) is not one.
local function moneyOnly(pq, rec)
	local r = type(pq.rewards) == "table" and pq.rewards or nil
	local money = r and tonumber(r.money)
	if not (money and money > 0) then return false end
	if tonumber(r.xp) or (rec and tonumber(rec.xp)) then return false end
	if type(r.items) == "table" and #r.items > 0 then return false end
	if rec and ((type(rec.rewards) == "table" and #rec.rewards > 0) or (type(rec.choices) == "table" and #rec.choices > 0)) then return false end
	return true
end

-- The walk-in portal into the entrance's zone that page quest pq's reward lets the player take (a portal of
-- Nav/Travel.lua's that asks for an item): Gnomer-gooooone!'s Goblin Transponder opens Scooty's pad from Booty
-- Bay to Gnomeregan's Train Depot for the Horde (#2156). The pick-up guide then does that quest whole, its
-- turn-in too, before the trip, so the route in takes the pad. `saves`: the seconds the pad saves on the way
-- from `from` to the entrance (the way without it, less the way to the pad, its ride and the way on), when
-- that is WAY_SAVES or more. -> { to, from, item, saves } (names, seconds | nil) | nil
local WAY_SAVES = 180
local function wayPortal(pq, d, from)
	local e = d and d.entrance
	local items = type(pq.rewards) == "table" and pq.rewards.items
	local T = ns.Nav and ns.Nav.travel
	if not (located(e) and type(items) == "table" and T and ns.Nav.GetTravelData) then return nil end
	for _, t in ipairs(ns.Nav.GetTravelData().portals or {}) do
		if t.item and t.b and t.b.map == e.map then
			for _, it in ipairs(items) do
				if it.id == t.item and not it.choice then
					local saves
					local travel = LK().Travel
					local there = { map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil }
					local direct = from and travel(from, there)
					local to, on = direct and travel(from, t.a), direct and travel(t.b, there)
					if to and on and direct - (to + (t.seconds or 5) + on) >= WAY_SAVES then saves = direct - (to + (t.seconds or 5) + on) end
					return { to = T.PlaceName(t.b) or t.name, from = T.PlaceName(t.a) or "", item = it.name or "", saves = saves }
				end
			end
		end
	end
	return nil
end

-- The items quest record `rec` asks for that an object at giver point g
-- gives (Lookup.QuestStep's collect goals from an object, within AT_GIVER
-- yards of the giver): Blueleaf Tubers' crate, owner's manual and command
-- stick at Mebok Mizzyrix's feet in Ratchet (#2439), taken with the quest,
-- before the run. -> { goal, ... }
local AT_GIVER = 25 -- yards
local function yards(a, b)
	local W = ns.Compat.MapToWorld
	local c1, x1, y1 = W(a.map, a.x, a.y, a.f)
	local c2, x2, y2 = W(b.map, b.x, b.y, b.f)
	if not (c1 and c2) or c1 ~= c2 then return nil end
	return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
end
local function atGiver(rec, g)
	local out = {}
	if not (rec and g.kind ~= "drop" and located(g)) then return out end
	local step = LK().QuestStep(rec, g)
	for _, goal in ipairs(step and step.goals or {}) do
		local d = goal.t == "collect" and goal.fromKind == "object" and located(goal) and yards(goal, g)
		if d and d <= AT_GIVER then out[#out + 1] = goal end
	end
	return out
end

function Dungeons.PickupPlan(key, offer)
	local d = Dungeons.Get(key)
	if not d then return nil, "unknown" end
	local Lk, C = LK(), ns.Codex
	if not (Lk and Lk.QuestChain and C) then return nil, "missing" end
	-- The quest database knows the sides a Codex built before a correction
	-- lacks (Lookup.QuestSide); it loads only while a quest feature wants it.
	local Q = ns.QuestDB
	if Q and Q.Load and not Q.IsLoaded() then Q.Load() end
	local p = Lk.PlayerInfo()
	local from = ns.PlayerPoint()
	local reach = max(p.level or 1, d.minLevel or 1)
	local quests = Dungeons.Quests(key)
	local onPage = {}
	for _, q in ipairs(quests) do onPage[q.id] = true end
	local plan = { dungeon = d, take = {}, carried = {}, done = 0, later = 0, waiting = {}, standing = {}, closedBy = {}, skipped = {} }
	local function wait(pq, level, needs)
		plan.later = plan.later + 1
		plan.waiting[#plan.waiting + 1] = { quest = pq, level = level, needs = needs }
	end
	-- One alternative per exclusive group: a quest of this page or its chains
	-- clashes with one the plan already takes (or the log holds) when each
	-- closes the other (Ahn'Qiraj's The Path of the Protector, Invoker and
	-- Conqueror; Scholomance's left and right Valthalak amulet pieces). A
	-- breadcrumb is closed by the quest it leads to but does not close it,
	-- so it never clashes.
	local chosen = {}
	local function closes(a, b)
		local q = Dungeons.Quest(key, a)
		for _, by in ipairs(q and type(q.closedBy) == "table" and q.closedBy or {}) do
			if by == b then return true end
		end
		return false
	end
	local function clashes(id)
		local q = Dungeons.Quest(key, id)
		for _, by in ipairs(q and type(q.closedBy) == "table" and q.closedBy or {}) do
			if (chosen[by] or inLog(by)) and closes(by, id) then return true end
		end
		return false
	end
	-- The quest the player skipped (Engine.SkipQuest) that this one comes after: itself, or a quest of its chain
	-- (the start of it: its follow-ups go with it). Only the player's own skips count, not a step the route
	-- passed. nil without any skip (no chain is read then), and for a skipped quest since done.
	local skips = ns.CharState().skippedQuests
	local function skippedBy(pq, rec)
		if type(skips) ~= "table" or not next(skips) then return nil end
		if skips[pq.id] == true then return pq.id end
		if not rec then return nil end
		for _, r in ipairs(Lk.QuestChain(pq.id, p, clashes)) do
			if skips[r.id] == true and not done(r.id) then return r.id end
		end
		return nil
	end
	for _, pq in ipairs(quests) do
		local rec = C.Quest(pq.id)
		local by = not (done(pq.id) or inLog(pq.id)) and skippedBy(pq, rec) or nil
		if not notYours(key, pq, rec, p) then
			if done(pq.id) then
				plan.done = plan.done + 1
			elseif inLog(pq.id) then
				plan.carried[#plan.carried + 1] = pq
			elseif closed(pq) then
				plan.done = plan.done + 1
			elseif moneyOnly(pq, rec) then
				-- Nothing to gain but a few silver: never a pick-up of its
				-- own, nor a trip through its prerequisites (#2092).
			elseif pq.direct then
				-- Handed in at one talk and never in the log (Pozzik's
				-- Indurium Ore, #2241): nothing to pick up; the hand-in
				-- guide hands it in once the bags hold what it asks.
			elseif by then
				-- One the player skipped, or whose chain they skipped: left out of the plan, listed (the window
				-- says so and brings it back).
				plan.skipped[#plan.skipped + 1] = { quest = pq, by = by }
			elseif rec and rec.repFaction and rec.repStanding
				and (tonumber((ns.Compat.GetFactionStanding(rec.repFaction))) or 4) < rec.repStanding then
				-- A standing its giver asks first (the Codex's quest reputation gate): Blackmaw Hold's
				-- Lorekeeper Nok and Gatekeeper Rageroar are Timbermaw and speak to you only from
				-- Neutral (#5476, #5151). Not a pick-up yet; the guide says what it waits for.
				plan.later = plan.later + 1
				plan.standing[#plan.standing + 1] = { quest = pq, faction = rec.repFaction, standing = rec.repStanding }
			elseif ((rec and rec.minLevel) or pq.minLevel or 1) > reach then
				-- One that starts inside (no giver out here, no drop outside)
				-- never comes to the pick-up guide: it does not wait for it.
				if Dungeons.Giver(pq, from, rec) or Dungeons.DropPoint(key, pq, from, rec) then wait(pq, (rec and rec.minLevel) or pq.minLevel) end
			elseif offer and Dungeons.OfferLevel(pq, rec) > (p.level or 1) then
				-- By the heads-up's rule: one more than a level above the
				-- character waits for its level less one.
				if Dungeons.Giver(pq, from, rec) or Dungeons.DropPoint(key, pq, from, rec) then wait(pq, Dungeons.OfferLevel(pq, rec)) end
			else
				-- No giver: an item that drops outside starts it, once its
				-- own prerequisites are done (no trip for those, #1380).
				local giver = Dungeons.Giver(pq, from, rec) or (rec and preDone(rec) and Dungeons.DropPoint(key, pq, from, rec)) or nil
				local pre, ok, waitOn = {}, giver ~= nil, nil
				if ok and rec then
					local chain = Lk.QuestChain(pq.id, p, clashes)
					for i = 1, #chain - 1 do
						local r = chain[i]
						-- A follow-up of another quest here is taken after the
						-- run, unless it is an errand (or a delivery of an item
						-- that drops outside, or one done out in the world at the
						-- NPC who gives the next: outsideFirst, or one ready to
						-- hand in already: readyOut) done on the way; a
						-- prerequisite this character can never take blocks it.
						local outFirst = chain[i + 1] and insideOnly(chain[i + 1]) and (outsideFirst(r, chain[i + 1], from, p, d.entrance) or readyOut(r, from, p))
						if (onPage[r.id] and not (errand(r, from, p) or dropErrand(key, r, from, p) or outFirst)) or NOT_YOURS[Lk.QuestBlock(r, p)] then ok = false end
						-- One it is too low for, now and by the dungeon's
						-- lowest level, puts it off as its own level would: Fury
						-- in the Depths (22) waits on The Dark Iron War (25), #1076.
						if (r.minLevel or 1) > reach and (not waitOn or r.minLevel > waitOn.minLevel) then waitOn = r end
						-- One the guide cannot start out here (an item the
						-- character lacks that drops nowhere outside, no placed
						-- giver or turn-in) leaves it for after that one: Bazil
						-- Thredd waits on The Unsent Letter, which drops in the
						-- Deadmines; the Damp Note drops outside (#1380).
						if not inLog(r.id) and not startable(r, pre, from, p)
							and not (preDone(r) and Dungeons.DropPoint(key, r, from, r)) then ok = false end
						-- One done inside an instance (another dungeon's boss, its
						-- drops) is no pick-up: Kirtonos the Herald before
						-- Menethil's Gift.
						if not inLog(r.id) and insideOnly(r) then ok = false end
						pre[#pre + 1] = r
					end
				end
				-- Loot requirements are accepts, not ordinary completed-quest
				-- prerequisites. A source whose pickup cannot be planned must
				-- not turn into an unconditional farm stop (#1923).
				local function checkDrop(drop)
					if not (drop and drop.dropBlocked) then return end
					local q = drop.dropQuest
					if drop.dropBlocked == "level" and q then
						if not waitOn or (q.minLevel or 1) > (waitOn.minLevel or 1) then waitOn = q end
					else ok = false end
				end
				checkDrop(giver)
				for _, r in ipairs(pre) do
					if not inLog(r.id) then checkDrop(Dungeons.DropPoint(key, r, from, r)) end
				end
				-- A chain through an alternative the plan already ruled out
				-- (no other way in): this quest is closed by that choice.
				if ok and clashes(pq.id) then ok = false end
				for _, r in ipairs(ok and pre or {}) do
					if clashes(r.id) then ok = false; break end
				end
				if ok and waitOn then
					wait(pq, max(waitOn.minLevel, (rec and rec.minLevel) or pq.minLevel or 1), waitOn)
				elseif ok then
					pre = withBreadcrumbs(pq, rec, pre, onPage, from, p, plan.closedBy)
					plan.take[#plan.take + 1] = { quest = pq, rec = rec, giver = giver, pre = pre, way = rec and wayPortal(pq, d, from) or nil }
					chosen[pq.id] = true
					for _, r in ipairs(pre) do chosen[r.id] = true end
				end
			end
		end
	end
	-- A quest done on the way to a later one (its prerequisite, an errand
	-- of this page) is neither a take of its own nor carried.
	local onTheWay = {}
	for _, t in ipairs(plan.take) do
		for _, r in ipairs(t.pre) do onTheWay[r.id] = true end
	end
	if next(onTheWay) then
		local take = {}
		for _, t in ipairs(plan.take) do
			if not onTheWay[t.quest.id] then take[#take + 1] = t end
		end
		plan.take = take
		local carried = {}
		for _, pq in ipairs(plan.carried) do
			if not onTheWay[pq.id] then carried[#carried + 1] = pq end
		end
		plan.carried = carried
	end
	plan = crumbsFirst(dropDetours(plan, from, p), key)
	-- The way in is the door of the wings the run's quests are done in, where the instance has one per wing
	-- (Dire Maul's portals, #5460: Lethtendris's Web ends at the East portal, not the North one by the main point);
	-- the nearest of those doors when they span several, the nearest door when no wing is known.
	local wings
	local function addWings(pq)
		local qw = Dungeons.QuestWings(key, pq)
		if not qw then return end
		wings = wings or {}
		for w in pairs(qw) do wings[w] = true end
	end
	for _, t in ipairs(plan.take) do addWings(t.quest) end
	for _, pq in ipairs(plan.carried) do addWings(pq) end
	if wings then plan.dungeon.entrance = Dungeons.EntranceFor(key, wings) or plan.dungeon.entrance end
	-- A quest in the log whose items come from objects at its giver, missing
	-- from the bags, still takes the guide to that giver (#4042: Blueleaf
	-- Tubers carried, and the crate, manual and stick left in Ratchet). Not
	-- for the heads-up (`offer`), which only counts quests to take.
	plan.fetch = {}
	for _, pq in ipairs(offer and {} or plan.carried) do
		local rec = C.Quest(pq.id)
		local g = rec and not ns.Compat.IsQuestReadyForTurnIn(pq.id) and Dungeons.Giver(pq, from, rec)
		for _, goal in ipairs(g and atGiver(rec, g) or {}) do
			if (tonumber(ns.Compat.GetItemCount(goal.item, true)) or 0) < (goal.count or 1) then
				plan.fetch[#plan.fetch + 1] = { quest = pq, rec = rec, giver = g, fetch = true }
				break
			end
		end
	end
	return plan
end

-- The lowest level a waiting quest opens at; same: all open at that level.
local function firstLevel(plan)
	local lo, same = nil, true
	for _, w in ipairs(plan and plan.waiting or {}) do
		if type(w.level) == "number" then
			if lo and w.level ~= lo then same = false end
			if not lo or w.level < lo then lo = w.level end
		end
	end
	return lo, same
end

function Dungeons.PickupLabel(plan)
	local take, n = plan and #plan.take or 0, plan and #plan.waiting or 0
	local lo, same = firstLevel(plan)
	if n == 0 or not lo then return L["Pick up the quests"] end
	if take == 0 then return format(L["Pick up the quests from level %d"], lo) end
	return format(same and L["Pick up the quests (%d now · %d at level %d)"] or L["Pick up the quests (%d now · %d from level %d)"], take, n, lo)
end

-- A quest waiting for a standing with its giver's faction (plan.standing):
-- "Comes back at Neutral with Timbermaw Hold: “The Twin Bears”".
function Dungeons.StandingLine(w)
	local f = ns.Codex and ns.Codex.Faction and ns.Codex.Faction(w.faction)
	local name = f and f.name or (L["Faction"] .. " " .. w.faction)
	return format(L["Comes back at %s with %s: %s"], ns.StandingName(w.standing) or "", name, ns.Quoted(w.quest.title) or "")
end

function Dungeons.WaitingLines(plan)
	local out = {}
	for _, w in ipairs(plan and plan.waiting or {}) do
		local title = ns.Quoted(w.quest.title) or ""
		if w.needs then
			out[#out + 1] = format(L["%s: level %d, needs %s first"], title, w.level, ns.Quoted(w.needs.title) or "")
		else
			out[#out + 1] = format(L["%s: level %d"], title, w.level)
		end
	end
	for _, w in ipairs(plan and plan.standing or {}) do out[#out + 1] = Dungeons.StandingLine(w) end
	return out
end

---------------------------------------------------------------------------
-- The route
---------------------------------------------------------------------------

-- The stop keys of the order kept for the character: CharState()[field][key].
local function savedOrder(field, key)
	local s = ns.CharState()
	local all = type(s[field]) == "table" and s[field] or nil
	return all and type(all[key]) == "table" and all[key] or nil
end

local function saveOrder(field, key, order)
	local s = ns.CharState()
	if type(s[field]) ~= "table" then s[field] = {} end
	s[field][key] = order
end

-- An accept goal at giver point g, with the height of the giver's spawn
-- there (Lookup.SpawnZ: the arrow walks to its floor, #1024). At a drop
-- point (Dungeons.DropPoint) the quest is taken from the item, as a guide's
-- "accept from item" (collectGoal comes first). It carries the quest's
-- prerequisites (Lookup.AcceptPre): when the step that does one is skipped
-- (The Defias Traitor's escort, before Gryan Stoutmantle's The Defias
-- Brotherhood), the accept says "Requires ... first" instead of sending the
-- player to a giver who does not offer it, #1406.
local function acceptGoal(pq, rec, g)
	local goal = { t = "accept", quest = pq.id, title = pq.title or (rec and rec.title),
		minLevel = (rec and rec.minLevel) or pq.minLevel, closedBy = type(pq.closedBy) == "table" and pq.closedBy or nil }
	if rec then LK().AcceptPre(goal, rec) end
	if g.kind == "drop" then
		goal.item, goal.itemName = g.item, g.itemName
		return goal
	end
	if g.kind == "quest" then return goal end -- held quest, no giver in this data pack
	goal.map, goal.x, goal.y, goal.f = g.map, g.x, g.y, g.f == "e" and "e" or nil
	if g.kind == "object" then
		goal.object, goal.objName = g.id, g.name
	else
		goal.npc, goal.npcName = g.id, g.name
		-- A quest several NPCs give: each of the character's side, the nearest picked live (#3368).
		goal.candidates = rec and LK().GiverCandidates(rec.start, g) or nil
	end
	goal.z = LK().SpawnZ(g.kind == "object" and "object" or "npc", g.id, g)
	-- One of a set its giver offers one at a time (the Codex's rotation, #3601: Pix Xizzix's weekly In Demand
	-- quests): optional, so the guide never waits on one not offered this week, and its goal says so.
	if rec and rec.rotation then
		goal.optional = true
		local text = format(L["%s offers one of these a week: take it if it is this week's."], g.name or L["Quest giver"])
		goal.note = goal.note and (text .. " " .. goal.note) or text
	end
	-- A giver only the dead see: optional, and its goal says so (Lookup.GhostOnly, #558).
	return LK().GhostOnly(goal)
end

-- Collect the item that starts a quest at drop point d (Dungeons.DropPoint):
-- the mob or object nearest the player that gives it. A mob is named as the
-- one to kill, as compiled goals' `from` does (#3718: "Collect Damp Note"
-- left the Blackfathom Tide Priestesses unsaid).
local function collectGoal(d)
	local goal = { t = "collect", item = d.item, itemName = d.itemName, count = 1, map = d.map, x = d.x, y = d.y, f = d.f == "e" and "e" or nil }
	if d.source == "object" then
		goal.object, goal.objName = d.id, d.name
	else
		goal.npc, goal.npcName = d.id, d.name
		goal.z = LK().SpawnZ("npc", d.id, d)
		goal.from, goal.fromId, goal.fromKind = d.name, d.id, "npc"
		local r = ns.Codex and ns.Codex.Npc(d.id)
		if r then
			goal.fromRank = (r.boss and 3) or (r.rare and r.elite and 2) or (r.elite and 1) or (r.rare and 4) or nil
			if r.faction == "A" or r.faction == "H" or r.faction == "AH" then goal.fromFaction = r.faction end
		end
	end
	return goal
end

---------------------------------------------------------------------------
-- Stop order: the cheapest path from where the player stands through every
-- stop to the entrance, a path with a fixed end (a greedy nearest-next walk
-- that only appends the entrance would leave a city and come back to it).
---------------------------------------------------------------------------

local EXACT = 12 -- stops searched exactly; more: two first orders, then improved
local AT_HAND = 15 -- seconds of travel from the player: such a stop comes first (#1593)

-- stops = { { inP, outP, deps = { stopIndex, ... }, log }, ... }: inP where the
-- stop starts, outP where the player stands after it, deps the stops that
-- must come before it, log the quests it adds to the log (an accept: 1, a
-- giver: its accepts) or takes off (a turn-in: -1). from: the player's point;
-- finish: the entrance (nil: the path ends at its last stop). travel(a, b) ->
-- seconds | nil (nil and unknown points cost FAR). opts: { cap, seeds, pause }:
-- cap, the most quests the route may add to the log at any time (nil: no
-- limit); seeds, orders of every stop to improve on besides the planner's own
-- (the pick-up guide's one-quest-at-a-time route); pause, an optional cooperative
-- budget check for a caller running in a coroutine. -> order (stop indices),
-- cost. The stops at hand (AT_HAND) come first; ties keep the authored order.
function Dungeons.PlanStops(stops, from, finish, travel, opts)
	local n = #stops
	local cap = opts and opts.cap
	local pause = opts and opts.pause
	-- Travel memoised by place: a quest's accept and the giver stop beside it,
	-- or its turn-in and the next quest's accept, are separate points at one
	-- spot, and each estimate plans a route.
	local memoT, placeKey = {}, {}
	local function pk(p)
		local k = placeKey[p]
		if not k then
			k = type(p) == "table" and p.map and (p.map .. ":" .. tostring(p.x) .. ":" .. tostring(p.y) .. ":" .. tostring(p.f)) or p
			placeKey[p] = k
		end
		return k
	end
	local function T(a, b)
		if pause then pause() end
		if a == nil or b == nil then return FAR end
		if a == b then return 0 end
		local ka, kb = pk(a), pk(b)
		if ka == kb then return 0 end
		local row = memoT[ka]
		if not row then
			row = {}
			memoT[ka] = row
		end
		local t = row[kb]
		if t == nil then
			t = travel(a, b) or FAR
			row[kb] = t
		end
		return t
	end
	local function outOf(i) return i == 0 and from or stops[i].outP end
	local function tail(i) return finish and T(outOf(i), finish) or 0 end
	local function delta(i) return stops[i].log or 0 end
	-- Bits as powers of two (Lua 5.1 has no bit operators).
	local pow = {}
	for i = 1, n do pow[i] = 2 ^ (i - 1) end
	local function has(mask, i) return math.floor(mask / pow[i]) % 2 == 1 end
	-- The quests the stops of `mask` added to the log, kept per mask.
	local openMemo = {}
	local function openOf(mask)
		local v = openMemo[mask]
		if v then return v end
		v = 0
		for i = 1, n do
			if has(mask, i) then v = v + delta(i) end
		end
		openMemo[mask] = v
		return v
	end
	local function ready(mask, i)
		if has(mask, i) then return false end
		for _, d in ipairs(stops[i].deps) do
			if not has(mask, d) then return false end
		end
		if cap and delta(i) > 0 and openOf(mask) + delta(i) > cap then return false end
		return true
	end
	local order = {}
	if n == 0 then return order, tail(0) end
	-- Stops at hand first (#1593): a stop no more than AT_HAND seconds from
	-- where the player stands is done before the route leaves, nearest-next
	-- among those. Coming out of Ragefire Chasm beside Neeru Fireblade, the
	-- hand-in guide led to Thunder Bluff first and back for Neeru later. A
	-- stop at hand costs at most twice AT_HAND more than the cheapest path.
	local mask0, last0, cost0 = 0, 0, 0
	while true do
		local here, bc, bi = outOf(last0), math.huge, nil
		for i = 1, n do
			if ready(mask0, i) and T(from, stops[i].inP) <= AT_HAND then
				local v = T(here, stops[i].inP)
				if v < bc then bc, bi = v, i end
			end
		end
		if not bi then break end
		order[#order + 1] = bi
		mask0, last0, cost0 = mask0 + pow[bi], bi, cost0 + bc
	end
	local fixed = #order
	local function prefix()
		local o = {}
		for k = 1, fixed do o[k] = order[k] end
		return o
	end
	if fixed == n then return order, cost0 + tail(last0) end
	if n <= EXACT then
		-- Best cost to finish from (mask of stops done, last stop), memoised.
		local full, memo, nextOf = 2 ^ n - 1, {}, {}
		local function best(mask, last)
			if mask == full then return tail(last) end
			local id = mask * (n + 1) + last
			local c = memo[id]
			if c then return c end
			local here = outOf(last)
			local bc, bi = math.huge, nil
			for i = 1, n do
				if ready(mask, i) then
					local v = T(here, stops[i].inP) + best(mask + pow[i], i)
					if v < bc then bc, bi = v, i end
				end
			end
			memo[id], nextOf[id] = bc, bi
			return bc
		end
		local total = cost0 + best(mask0, last0)
		local mask, last = mask0, last0
		while mask ~= full do
			local i = nextOf[mask * (n + 1) + last]
			if not i then break end -- a dependency cycle or a full log: the rest cannot be placed
			order[#order + 1] = i
			mask, last = mask + pow[i], i
		end
		if #order == n then return order, total end
		order = prefix()
	end
	-- Many stops: first orders, each every stop after its dependencies and
	-- within the log's room (the stops at hand stay first)...
	local deps = {}
	for i = 1, n do
		local set = {}
		for _, d in ipairs(stops[i].deps) do set[d] = true end
		deps[i] = set
	end
	local function capOk(o)
		if not cap then return true end
		local open = 0
		for _, i in ipairs(o) do
			open = open + delta(i)
			if open > cap then return false end
		end
		return true
	end
	local function valid(o)
		if #o ~= n then return false end
		local pos = {}
		for p, i in ipairs(o) do pos[i] = p end
		for p, i in ipairs(o) do
			if not pos[i] then return false end
			for d in pairs(deps[i]) do
				if not pos[d] or pos[d] > p then return false end
			end
		end
		return capOk(o)
	end
	local candidates = {}
	-- ...nearest-next...
	local near = prefix()
	local mask, last = mask0, last0
	for _ = fixed + 1, n do
		local bc, bi = math.huge, nil
		for i = 1, n do
			if ready(mask, i) then
				local v = T(outOf(last), stops[i].inP)
				if v < bc then bc, bi = v, i end
			end
		end
		if not bi then break end
		near[#near + 1] = bi
		mask, last = mask + pow[bi], bi
	end
	candidates[#candidates + 1] = near
	-- ...cheapest insertion: each stop, once its dependencies are in, where
	-- it adds the least, never before one of them nor where the log is full...
	local ins = prefix()
	local placed = {}
	for k = 1, fixed do placed[ins[k]] = true end
	for _ = fixed + 1, n do
		local bi
		for i = 1, n do
			if not placed[i] then
				local ok = true
				for d in pairs(deps[i]) do ok = ok and placed[d] end
				if ok then
					bi = i
					break
				end
			end
		end
		if not bi then break end
		local lo = fixed
		for p = fixed + 1, #ins do
			if deps[bi][ins[p]] then lo = p end
		end
		-- The most the log holds from each position on, for an accept's room.
		local peak = {}
		if cap and delta(bi) > 0 then
			local open, at = 0, {}
			for p, i in ipairs(ins) do
				open = open + delta(i)
				at[p] = open
			end
			at[0] = 0
			local m = -math.huge
			for p = #ins, 0, -1 do
				m = math.max(m, at[p])
				peak[p] = m
			end
		end
		local bc, bp = math.huge, nil
		for p = lo, #ins do
			if not (peak[p] and peak[p] + delta(bi) > cap) then
				local a = p == 0 and 0 or ins[p]
				local nx = ins[p + 1]
				local v = T(outOf(a), stops[bi].inP) + (nx and (T(stops[bi].outP, stops[nx].inP) - T(outOf(a), stops[nx].inP)) or (tail(bi) - tail(a)))
				if v < bc then bc, bp = v, p end
			end
		end
		if not bp then break end
		table.insert(ins, bp + 1, bi)
		placed[bi] = true
	end
	candidates[#candidates + 1] = ins
	-- ...and the seeds, with the stops at hand moved first.
	for _, seed in ipairs(opts and opts.seeds or {}) do
		local o, first = prefix(), {}
		for k = 1, fixed do first[o[k]] = true end
		for _, i in ipairs(seed) do
			if not first[i] then o[#o + 1] = i end
		end
		candidates[#candidates + 1] = o
	end
	local function cost(o)
		local c, prev = 0, 0
		for _, i in ipairs(o) do
			c = c + T(outOf(prev), stops[i].inP)
			prev = i
		end
		return c + tail(prev)
	end
	-- Then each improved by moving runs of one to three stops elsewhere while
	-- that shortens the path, keeps every stop after its dependencies and the
	-- log within its room. A chain's links move together: Sunken Temple's
	-- Alliance guide went from Stormwind to the Plaguelands for four quests in
	-- a row and back to Stormwind before In Search of the Temple, which starts
	-- there.
	local function improve(o)
		local m = #o
		local function outAt(k) return k <= 0 and from or stops[o[k]].outP end
		local function inAt(k) return stops[o[k]].inP end
		local function tailAt(k) return tail(k <= 0 and 0 or o[k]) end
		-- The cost of the edge leaving position k (k = 0: the player), to the next stop or the entrance.
		local function edge(k) return k < m and T(outAt(k), inAt(k + 1)) or tailAt(k) end
		local function movable(a, L, b)
			if b < a then
				for q = b + 1, a - 1 do
					for s = a, a + L - 1 do
						if deps[o[s]][o[q]] then return false end
					end
				end
			else
				for q = a + L, b do
					for s = a, a + L - 1 do
						if deps[o[q]][o[s]] then return false end
					end
				end
			end
			return true
		end
		local function moved(a, L, b)
			local x, run = {}, {}
			for k, v in ipairs(o) do
				if k >= a and k < a + L then run[#run + 1] = v end
			end
			for k = 0, m do
				if k > 0 and (k < a or k >= a + L) then x[#x + 1] = o[k] end
				if k == b then
					for _, v in ipairs(run) do x[#x + 1] = v end
				end
			end
			return x
		end
		local rounds, improved = 0, true
		while improved and rounds < 50 do
			improved, rounds = false, rounds + 1
			for L = 1, 3 do
				for a = fixed + 1, m - L + 1 do
					local z = a + L - 1
					-- Out: the edges into and out of the run give way to one across it.
					local out = (z < m and T(outAt(a - 1), inAt(z + 1)) or tailAt(a - 1)) - T(outAt(a - 1), inAt(a)) - edge(z)
					for b = fixed, m do
						if b < a - 1 or b > z then
							local into = T(outAt(b), inAt(a)) + (b < m and T(outAt(z), inAt(b + 1)) or tail(o[z])) - edge(b)
							if out + into < -0.5 and movable(a, L, b) then
								local x = moved(a, L, b)
								if capOk(x) then
									o = x
									improved = true
									break
								end
							end
						end
					end
					if improved then break end
				end
				if improved then break end
			end
		end
		return o
	end
	local bestO, bestC
	for _, o in ipairs(candidates) do
		if valid(o) then
			o = improve(o)
			local c = cost(o)
			if not bestC or c < bestC then bestO, bestC = o, c end
		end
	end
	if bestO then return bestO, bestC end
	-- Nothing fits the log's room: the route without it.
	if cap then return Dungeons.PlanStops(stops, from, finish, travel, { seeds = opts.seeds, pause = pause }) end
	return near, cost(near)
end

---------------------------------------------------------------------------
-- The work out in the world before the way in (#4379)
---------------------------------------------------------------------------

-- A Codex NPC or object placed outside every instance.
local function placedOutside(x) return type(x) == "table" and not x.instance and type(x.spawns) == "table" and #x.spawns > 0 end

-- Whether an item is also made or sold (a craft or a vendor gives it): then a
-- drop out in the world is a place to send the player only when it gives the
-- item MIN_DROP percent of the time or more (or of no known chance). Glacial
-- Cloak's Bolt of Runecloth, a tailor's craft, drops from Shore Striders 0.24%
-- of the time; a farm there is no step. An item only drops give keeps every
-- drop (Collecting Memories' Miners' Union Card, 13%).
local function madeOrSold(it)
	for _, src in ipairs(it and it.sources or {}) do
		if src.type == "craft" or src.type == "vendor" then return true end
	end
	return false
end
local function worthIt(src, made) return not made or src.chance == nil or src.chance >= MIN_DROP end

-- An item's sources -> within, outside: one in an instance (the source's or
-- its NPC's or object's `instance`), one placed out in the world (worthIt).
-- Vendors and crafts are neither: nothing places them.
local function itemPlaces(itemId)
	local C = ns.Codex
	local it = C.Item(itemId)
	local made = madeOrSold(it)
	local within, outside = false, false
	for _, src in ipairs(it and it.sources or {}) do
		local x = (src.type == "drop" and src.npc and C.Npc(src.npc)) or (src.type == "object" and src.object and C.Object(src.object)) or nil
		if (src.type == "drop" or src.type == "object") and (src.instance or (x and x.instance)) then
			within = true
		elseif placedOutside(x) and worthIt(src, made) then
			outside = true
		end
	end
	return within, outside
end

-- Whether a Codex objective can be done only out in the world: its NPC or
-- object placed outside every instance, its item dropped or held only
-- there. One the run gives too (an item dropped inside as well) is left to
-- the run.
local function outsideOnly(o)
	local C = ns.Codex
	if (o.type == "kill" or o.type == "talk") and o.id then return placedOutside(C.Npc(o.id)) end
	if o.type == "object" and o.id then return placedOutside(C.Object(o.id)) end
	if o.type == "item" and o.id then
		local within, outside = itemPlaces(o.id)
		return outside and not within
	end
	return false
end

-- A part an objective's item is made from (the Codex's madeFrom) that only
-- the world gives -> an untied collect goal at its source's spawn nearest
-- `here` (the Engine counts it in the bags), and whether that source is one
-- of the character's side (a friendly NPC gives the part only once something
-- is done to it first: the Khans' spirits fight, and drop their gems, once
-- the Amulet of Spirits is used on them), or nil. A friendly source is the
-- one named: the player walks up to the spirit, not to the Khan it becomes.
local function partGoal(itemId, here)
	local C, Lk = ns.Codex, LK()
	local within, outside = itemPlaces(itemId)
	if within or not outside then return nil end
	local it = C.Item(itemId)
	local made = madeOrSold(it)
	local p = Lk.PlayerInfo()
	local best, bestT, bestSrc, bestFriendly
	for _, src in ipairs(it.sources or {}) do
		local x = (src.type == "drop" and src.npc and C.Npc(src.npc)) or (src.type == "object" and src.object and C.Object(src.object)) or nil
		if placedOutside(x) and worthIt(src, made) then
			local s, t = Lk.Nearest(x.spawns, here)
			local friendly = src.npc and type(x.faction) == "string" and x.faction ~= "" and Lk.SideOK(x.faction, p) and true or false
			-- A spawn on the way in's own map before one the data has on another map of the same place (a
			-- continent's: the Khans' spirits).
			local nearer = s and (not best or (here and s.map == here.map and best.map ~= here.map)
				or ((not here or (s.map == here.map) == (best.map == here.map)) and t and (not bestT or t < bestT)))
			local better = s and (not best or (friendly and not bestFriendly) or (friendly == bestFriendly and nearer))
			if better then best, bestT, bestSrc, bestFriendly = s, t, { src = src, rec = x }, friendly end
		end
	end
	if not best then return nil end
	local g = { t = "collect", item = itemId, itemName = (C.Name and C.Name("item", itemId)) or nil, count = 1,
		map = best.map, x = best.x, y = best.y, f = best.f }
	if bestSrc.src.npc then g.npc, g.npcName = bestSrc.src.npc, bestSrc.rec.name end
	return g, bestFriendly
end

-- Whether every source of a Codex objective is inside an instance: its NPC or
-- object, or each place its item comes from.
local function insideOnlyObjective(o)
	local C = ns.Codex
	if (o.type == "kill" or o.type == "talk") and o.id then local n = C.Npc(o.id); return n ~= nil and n.instance ~= nil end
	if o.type == "object" and o.id then local x = C.Object(o.id); return x ~= nil and x.instance ~= nil end
	if o.type == "item" and o.id then
		local within, outside = itemPlaces(o.id)
		return within and not outside
	end
	return false
end

function Dungeons.WorkLeft(r, here)
	local goals, inside, other = {}, {}, {}
	if type(r) ~= "table" then return goals, inside, other end
	local C, K = ns.Codex, ns.Compat
	-- `inside`: a quest given or turned in inside a dungeon (The Love Potion's Mistress Nagmara in Blackrock
	-- Depths) still has its step, and its objectives out in the world their places.
	local step = LK().QuestStep(r, here, { inside = Dungeons.InsideEntrance })
	local open = inLog(r.id) and K.GetQuestObjectives(r.id) or nil
	local function finished(oi) return open and open[oi] and open[oi].finished end
	local function held(id) return (tonumber(K.GetItemCount(id, true)) or 0) >= 1 end
	local function itemName(id) local it = C.Item(id); return (C.Name and C.Name("item", id)) or (it and it.name) or tostring(id) end
	local function name(o) return (o.type == "item" and o.id and itemName(o.id)) or o.text or "" end
	local placed = {}
	for _, g in ipairs(step and step.goals or {}) do
		local o = g.oi and r.objectives and r.objectives[g.oi]
		if o and not finished(g.oi) and g.t ~= "accept" and g.t ~= "turnin" and outsideOnly(o) and located(g) then
			goals[#goals + 1] = g
			placed[g.oi] = true
		elseif g.bringFor and not (inLog(r.id) and K.IsQuestReadyForTurnIn(r.id)) and (tonumber(K.GetItemCount(g.item)) or 0) < (g.count or 1) then
			-- What the quest needs in the bags that it does not give (Fire Plume Forged's Thorium Bars, #5218).
			goals[#goals + 1] = g
		end
	end
	for oi, o in ipairs(r.objectives or {}) do
		if not finished(oi) and not placed[oi] then
			local within, outside = false, false
			if o.type == "item" and o.id then within, outside = itemPlaces(o.id) end
			if o.type == "item" and type(o.madeFrom) == "table" and not within and not outside then
				-- The parts from sources that need nothing first come first: the Amulet of Spirits before the
				-- spirits it is used on. A part in the bags is done.
				local later = {}
				for _, part in ipairs(o.madeFrom) do
					if not held(part) then
						local pg, friendly = partGoal(part, here)
						if pg then
							pg.title = r.title
							if friendly then later[#later + 1] = pg else goals[#goals + 1] = pg end
						else
							local pIn, pOut = itemPlaces(part)
							local list = (pIn and not pOut) and inside or other
							list[#list + 1] = itemName(part)
						end
					end
				end
				for _, pg in ipairs(later) do goals[#goals + 1] = pg end
			elseif insideOnlyObjective(o) then
				inside[#inside + 1] = name(o)
			else
				other[#other + 1] = name(o)
			end
		end
	end
	return goals, inside, other
end

-- The instance an item comes from: a drop or an object inside one -> instance key | nil.
local function instanceOfSource(itemId)
	local C = ns.Codex
	local it = C.Item(itemId)
	for _, src in ipairs(it and it.sources or {}) do
		local x = (src.type == "drop" and src.npc and C.Npc(src.npc)) or (src.type == "object" and src.object and C.Object(src.object)) or nil
		local i = src.instance or (x and x.instance)
		if (src.type == "drop" or src.type == "object") and i then return i end
	end
	return nil
end

-- Where an objective is done, by our data -> the instance key when only an instance gives it (or a part
-- its item is made from), and whether only the world gives it (or a part).
local function objectivePlace(o)
	local C = ns.Codex
	if insideOnlyObjective(o) then
		if (o.type == "kill" or o.type == "talk") and o.id then return C.Npc(o.id).instance, false end
		if o.type == "object" and o.id then return C.Object(o.id).instance, false end
		if o.type == "item" and o.id then return instanceOfSource(o.id), false end
	end
	if outsideOnly(o) then return nil, true end
	local w, out = false, false
	if o.type == "item" and o.id then w, out = itemPlaces(o.id) end
	local inst, world = nil, false
	if not (w or out) and type(o.madeFrom) == "table" then
		for _, part in ipairs(o.madeFrom) do
			local within, outside = itemPlaces(part)
			if within and not outside then inst = inst or instanceOfSource(part) end
			if outside and not within then world = true end
		end
	end
	return inst, world
end

-- The instance every NPC or object of a quest's `start` or `end` stands in (an item start: where it drops)
-- -> instance key | nil.
local function sideInstance(r, which)
	local C, s = ns.Codex, r[which] or {}
	local key, n = nil, 0
	for _, kind in ipairs({ "npc", "object" }) do
		for _, id in ipairs(s[kind] or {}) do
			local x = kind == "npc" and C.Npc(id) or C.Object(id)
			if not (x and x.instance) or (key and x.instance ~= key) then return nil end
			key, n = x.instance, n + 1
		end
	end
	if n > 0 or which ~= "start" then return key end
	for _, id in ipairs(s.item or {}) do
		local k = instanceOfSource(id)
		if k then return k end
	end
	return nil
end

-- The instance a quest needs entering, by our data: where it is given, one of its objectives only an
-- instance gives, or its ender -> instance key | nil. The Fate of the Kingdom: Emperor Dagran Thaurissan,
-- in Blackrock Depths.
local function runOf(r)
	local k = sideInstance(r, "start")
	if k then return k end
	for _, o in ipairs(r.objectives or {}) do
		k = objectivePlace(o)
		if k then return k end
	end
	return sideInstance(r, "end")
end
local function uses(r, where)
	if sideInstance(r, "start") == where or sideInstance(r, "end") == where then return true end
	for _, o in ipairs(r.objectives or {}) do if objectivePlace(o) == where then return true end end
	return false
end

-- When a quest is done, toward instance `where`. Phases: 0 out in the world before the first run, 1 the
-- first run, 2 out in the world after it, 3 the second run, and so on (another instance's work counts as the
-- world's). From `avail`, the phase what it needs is handed in (or 0 when it is in the log already: `taken`):
-- it is taken in the first run or world phase from then as its giver stands (an item that drops inside
-- starts it wherever the player is once looted in the first run: Healthy Dragon Scale), its work done in
-- the first run (inside) and world phase (outside) after that (an item one can hold before the quest, sold,
-- made or uncommon and better, out in the world any time: The Love Potion's Gromsblood; one only the instance
-- gives is looted in a run after the quest, as the hand-in trip has it, since the guide never sends the player
-- to loot and keep it before: Gnome Improvement's Moss Agate), and it is handed in at the first after that as
-- its ender stands -> the phase it is handed in, the last run phase it needs `where` in (nil: none), and the
-- first.
local function nextRun(p) return p % 2 == 1 and p or p + 1 end
local function nextOut(p) return p % 2 == 0 and p or p + 1 end
local function holdable(itemId)
	local it = ns.Codex.Item(itemId)
	return type(it) == "table" and ((tonumber(it.quality) or 0) >= 2 or madeOrSold(it))
end
local function phases(r, avail, where, taken)
	local st = r.start or {}
	local byItem = #(st.npc or {}) + #(st.object or {}) == 0 and #(st.item or {}) > 0
	local inside = sideInstance(r, "start") == where
	local at, ran, first
	local function use(p)
		ran = math.max(ran or 0, p)
		first = math.min(first or p, p)
	end
	if taken then
		at = 0
	elseif byItem and inside then
		at = math.max(avail, 1)
		use(1)
	elseif inside then
		at = nextRun(avail)
		use(at)
	else
		at = nextOut(avail)
	end
	local work = at
	for _, o in ipairs(r.objectives or {}) do
		local inst, world = objectivePlace(o)
		local early = o.type == "item" and o.id and holdable(o.id)
		if inst == where then
			work = math.max(work, nextRun(at))
			use(nextRun(at))
		elseif (inst or world) and not early then
			work = math.max(work, nextOut(at))
		end
	end
	if sideInstance(r, "end") == where then
		local e = nextRun(work)
		use(e)
		return e, ran, first
	end
	return nextOut(work), ran, first
end

-- Dungeons.RunPlan(key[, plan]) -> { key, one = { n, xp }, more = { { title, quest, quests = { id, ... }, xp, runs, dungeon } } } | nil
-- What one run of the dungeon does, and the chains it opens that need an instance again, by our data, the
-- runs counted as a player who does everything at the first chance (phases). one: the quests the run and
-- the trip after it complete (the plan's takes and the page quests in the log, and those given inside it
-- whose prerequisites are behind by then: Maraudon's Seed of Life, Blackrock Spire's General Drakkisath's
-- Command) and their XP (the Codex's). more: each chain those open that this character can take (now or at
-- a later level) and that needs an instance again: a follow-up given out in the world (Codex.FollowUps,
-- through at most CHAIN_GAP quests out in the world that need no instance, as ChainRun follows a chain:
-- Uldaman's Amulet of Secrets, six quests in Ironforge and the Badlands before The Lost Tablets of Will) that
-- needs one (The Fate of the Kingdom after The Bearer of Bad News; Hearts of
-- Zeal, Scarlet Monastery's, after Razorfen Kraul's Going, Going, Guano!), or one given inside not before a
-- later run (Dire Maul's Libram of Rapidity). Its title and id; its quests, it and the follow-ups that lead
-- to that instance again (through at most CHAIN_GAP quests that do not); their XP; `runs`, how many more
-- runs of `dungeon`, the instance key, the chain needs (this one's: after the first; another's: all of
-- them). Scholomance's Krastinov's Bag of Horrors: three more, to The Lich, Ras Frostwhisper. A repeatable
-- (the Codex's `repeatable`: A Broken Trap) is no chain and no part of one. The hand-in trip's end offers the
-- same chains with the same numbers (ChainRun).
local CHAIN_GAP, CHAIN_MAX = 6, 40
function Dungeons.RunPlan(key, plan)
	plan = plan or Dungeons.PickupPlan(key)
	if type(plan) ~= "table" then return nil end
	local C, Lk = ns.Codex, LK()
	local p = Lk.PlayerInfo()
	-- One nothing gives (no NPC, object or item starts it: Blackfathom Deeps' second Amongst the Ruins, 908,
	-- beside the one Je'neu Sancrea gives) is no chain either.
	local function given(r)
		local st = r.start or {}
		return #(st.npc or {}) + #(st.object or {}) + #(st.item or {}) > 0
	end
	local function takeable(r)
		if r.repeatable or not given(r) or done(r.id) or inLog(r.id) then return false end
		local why = Lk.QuestBlock(r, p)
		return why == nil or why == "level"
	end
	local xpOf = function(r) return tonumber(r and r.xp) or 0 end
	-- The phase what quest r needs is handed in, by `ph` (a prerequisite neither done nor in it: 0).
	local function avail(r, ph)
		local a = 0
		for _, id in ipairs(r.pre or {}) do a = math.max(a, ph[id] or 0) end
		local first
		for _, id in ipairs(r.preAny or {}) do
			local v = done(id) and 0 or ph[id]
			if v and (not first or v < first) then first = v end
		end
		return math.max(a, first or 0)
	end
	local P, seen, order = {}, {}, {}
	local function add(r, ph)
		P[r.id], seen[r.id] = ph, true
		order[#order + 1] = r
	end
	-- The guide hands the run's quests in on the trip after it (Dungeons.HandinGuide), even one whose work is
	-- all out in the world (Uldaman's Amulet of Secrets, handed in to Hammertoe Grez after the run): their
	-- follow-ups start from there, not before the way in (phase 0 becomes 2). One handed in inside keeps its run.
	local function after(ph) return ph == 0 and 2 or ph end
	for _, t in ipairs(plan.take or {}) do
		local r = t.rec or C.Quest(t.quest.id)
		if r and not seen[r.id] then add(r, after((phases(r, 0, key)))) end
	end
	for _, pq in ipairs(plan.carried or {}) do
		local r = C.Quest(pq.id)
		if r and not seen[r.id] then add(r, after((phases(r, 0, key, true)))) end
	end
	-- What the guide hands in before the way in counts as behind from the start (phase 0): the takes'
	-- prerequisites and the key or attunement steps (Naxxramas: The Dread Citadel before Omarion's Handbook,
	-- which drops inside).
	local before = {}
	for _, t in ipairs(plan.take or {}) do
		for _, r in ipairs(t.pre or {}) do before[r.id] = true end
	end
	for _, s in ipairs(Dungeons.KeySteps(key) or {}) do
		for _, g in ipairs(s.goals or {}) do
			if g.t == "turnin" and g.quest then before[g.quest] = true end
		end
	end
	local function behind(id) return done(id) or P[id] or before[id] end
	local function ready(r)
		for _, id in ipairs(r.pre or {}) do if not behind(id) then return false end end
		if r.preAny and #r.preAny > 0 then
			for _, id in ipairs(r.preAny) do if behind(id) then return true end end
			return false
		end
		return true
	end
	-- Given inside with what they need behind, handed in by the trip after the run; one given inside not
	-- before a later run (late) is a chain of its own.
	local late, lateOrder = {}, {}
	local grew = true
	while grew do
		grew = false
		local cand = {}
		for _, r in ipairs(order) do
			for _, f in ipairs(C.FollowUps(r.id)) do cand[#cand + 1] = f end
		end
		for _, pq in ipairs(Dungeons.Quests(key) or {}) do cand[#cand + 1] = C.Quest(pq.id) end
		for _, f in ipairs(cand) do
			if f and not seen[f.id] and not late[f.id] and takeable(f) and sideInstance(f, "start") == key and ready(f) then
				local ph = phases(f, avail(f, P), key)
				if ph <= 2 then
					add(f, ph)
					grew = true
				else
					late[f.id] = true
					lateOrder[#lateOrder + 1] = { r = f, where = key }
				end
			end
		end
	end
	local one = { n = #order, xp = 0 }
	for _, r in ipairs(order) do one.xp = one.xp + xpOf(r) end
	-- The chains: their first quests. The quests out in the world on the way to one (Thrall's errands before
	-- The Royal Rescue) are handed in after the run's: their phases, toward this dungeon, in PH.
	local anchors, looked = lateOrder, {}
	for id in pairs(late) do looked[id] = true end
	local PH = {}
	for id, v in pairs(P) do PH[id] = v end
	local frontier, i = {}, 0
	for _, r in ipairs(order) do frontier[#frontier + 1] = { r = r, hops = 0 } end
	while i < #frontier do
		i = i + 1
		local from = frontier[i]
		for _, f in ipairs(C.FollowUps(from.r.id)) do
			if not (seen[f.id] or looked[f.id]) and takeable(f) then
				looked[f.id] = true
				local where = runOf(f)
				if where then
					anchors[#anchors + 1] = { r = f, where = where }
				elseif from.hops < CHAIN_GAP then
					PH[f.id] = phases(f, avail(f, PH), key)
					frontier[#frontier + 1] = { r = f, hops = from.hops + 1 }
				end
			end
		end
	end
	-- Each chain: its follow-ups as far as the last that needs the instance, and the runs they need.
	local more, titles = {}, {}
	for _, a in ipairs(anchors) do
		if not seen[a.r.id] then
			local where = a.where
			local ph = {}
			if where == key then for id, v in pairs(PH) do ph[id] = v end end
			local nodes, parent, gap, keep = { a.r }, {}, { [a.r.id] = 0 }, {}
			local last, j = 0, 0
			while j < #nodes do
				j = j + 1
				local r = nodes[j]
				local ends, ran = phases(r, avail(r, ph), where)
				ph[r.id] = ends
				if ran then
					local x = r
					while x and not keep[x.id] do
						keep[x.id] = true
						x = parent[x.id]
					end
					last = math.max(last, (ran + 1) / 2)
				end
				for _, g in ipairs(C.FollowUps(r.id)) do
					if #nodes < CHAIN_MAX and not (seen[g.id] or gap[g.id]) and takeable(g) then
						local gp = uses(g, where) and 0 or gap[r.id] + 1
						if gp <= CHAIN_GAP then
							gap[g.id], parent[g.id] = gp, r
							nodes[#nodes + 1] = g
						end
					end
				end
			end
			local runs = where == key and last - 1 or last
			local title = ns.Compat.GetQuestTitle(a.r.id) or a.r.title
			-- One chain a title: a quest's class variants (Dire Maul's Libram of Rapidity) are one.
			if runs > 0 and not titles[title] then
				titles[title] = true
				local ids, xp = {}, 0
				for _, r in ipairs(nodes) do
					if keep[r.id] then
						ids[#ids + 1] = r.id
						xp = xp + xpOf(r)
						seen[r.id] = true
					end
				end
				more[#more + 1] = { title = title, quest = a.r.id, final = ids[#ids],
					quests = ids, xp = xp, runs = runs, dungeon = where }
			end
		end
	end
	return { key = key, one = one, more = more }
end

-- Dungeons.ChainRun(questId) -> run, of, where, rest | nil
-- Where in its chain a quest that needs an instance is (the hand-in trip's "run 2 of 3"): the run of that
-- instance (`where`, runOf) it is done in, and the runs its chain needs in all, counted as RunPlan counts
-- them (phases) from the chain's start as if nothing were done yet: the quests before it back through `pre`
-- (preAny's first), and its follow-ups that lead to that instance again (through at most CHAIN_GAP that do
-- not). The Lich, Ras Frostwhisper: run 4 of 4 of Scholomance. rest = { quests = { id, ... }, xp }: the
-- chain from this quest on as RunPlan's chain holds it (this quest and the follow-ups that lead to `where`
-- again), whatever is done, so the hand-in trip's choice gives RunPlan's figures (The Fate of the
-- Kingdom: it and The Princess's Surprise). nil for a quest that needs no instance, a repeatable, or one not
-- of this character's side, race or class.
local CHAIN_BACK = 30
function Dungeons.ChainRun(questId)
	local C, Lk = ns.Codex, LK()
	local q = C.Quest(questId)
	if not q or q.repeatable then return nil end
	local where = runOf(q)
	if not where then return nil end
	local p = Lk.PlayerInfo()
	local function mine(r)
		if r.repeatable then return false end
		local why = Lk.QuestBlock(r, p)
		return why == nil or why == "level" or why == "done"
	end
	if not mine(q) then return nil end
	-- The chain's start: back through the first prerequisite of each.
	local root, back, path = q, 0, { [q.id] = true }
	while back < CHAIN_BACK do
		local prev = (root.pre and root.pre[1]) or (root.preAny and root.preAny[1])
		local pr = prev and C.Quest(prev)
		if not (pr and mine(pr)) or path[pr.id] then break end
		root, back = pr, back + 1
		path[pr.id] = true
	end
	local function avail(r, ph)
		local a = 0
		for _, id in ipairs(r.pre or {}) do a = math.max(a, ph[id] or 0) end
		local first
		for _, id in ipairs(r.preAny or {}) do
			local v = ph[id]
			if v and (not first or v < first) then first = v end
		end
		return math.max(a, first or 0)
	end
	-- The instance's own page quests are handed in on the trip after a run, as RunPlan has them, even one whose
	-- work is all out in the world (Uldaman's Necklace Recovery, handed in to Dran Droffers after the run); an
	-- errand with no objectives is done on the way in (Blackrock Spire's Blood and Thunder, before Warlord's
	-- Command).
	local onPage = {}
	for _, pq in ipairs(Dungeons.Quests(where) or {}) do
		local r = C.Quest(pq.id)
		if r and #(r.objectives or {}) > 0 then onPage[pq.id] = true end
	end
	local ph, nodes, gap, parent = {}, { root }, { [root.id] = 0 }, {}
	local mineRun, j = nil, 0
	local keep, ranOf = {}, {}
	while j < #nodes do
		j = j + 1
		local r = nodes[j]
		local ends, ran, first = phases(r, avail(r, ph), where)
		ph[r.id] = (ends == 0 and onPage[r.id]) and 2 or ends
		if ran then
			ranOf[r.id] = ran
			-- The run it is first done in (Find the Gems and Power Source: its gems in the run it is taken in).
			if r.id == q.id then mineRun = (first + 1) / 2 end
			local x = r
			while x and not keep[x.id] do
				keep[x.id] = true
				x = parent[x.id]
			end
		end
		for _, g in ipairs(C.FollowUps(r.id)) do
			if #nodes < CHAIN_MAX and not gap[g.id] and mine(g) then
				local gp = (uses(g, where) or path[g.id]) and 0 or gap[r.id] + 1
				if gp <= CHAIN_GAP then
					gap[g.id], parent[g.id] = math.min(gp, CHAIN_GAP), r
					nodes[#nodes + 1] = g
				end
			end
		end
	end
	if not mineRun then return nil end
	-- The rest: the kept quests at or after this one (descendants of it in the walk). The runs in all: those
	-- of this quest's own branch, the quests before it and after it (not a sibling's: Dire Maul's Libram of
	-- Focus is not as long as its Libram of Rapidity).
	local after = { [q.id] = true }
	local rest = { quests = {}, xp = 0 }
	local last = 0
	for _, r in ipairs(nodes) do
		if not after[r.id] and parent[r.id] and after[parent[r.id].id] then after[r.id] = true end
		if (after[r.id] or path[r.id]) and ranOf[r.id] then last = math.max(last, (ranOf[r.id] + 1) / 2) end
		if after[r.id] and keep[r.id] then
			rest.quests[#rest.quests + 1] = r.id
			rest.xp = rest.xp + (tonumber(r.xp) or 0)
		end
	end
	return mineRun, last, where, rest
end

-- About how much XP, for the hand-in trip's choice ("+2 quests, about 9k XP"): whole
-- thousands from 1,000 ("24k": "about" and a decimal fight), hundreds under it ("600"); nil for none (0 or
-- unknown: the lines without XP then, never "about 0 XP").
function Dungeons.RunXP(n)
	n = tonumber(n) or 0
	if n <= 0 then return nil end
	local h = math.max(100, math.floor(n / 100 + 0.5) * 100)
	if h >= 1000 then return format("%dk", math.floor(n / 1000 + 0.5)) end
	return format("%d", h)
end

-- A bring goal (the Soul Shard for Dreadsteed of Xoroth) has no pin.
-- Keep it in the guide, but only plan travel between known places.
local function workEnds(goals)
	local first, last
	for _, g in ipairs(goals) do
		if located(g) then first, last = first or g, g end
	end
	return first, last
end

-- Whether the work's places put it over the pick-up detour: none in the
-- entrance's zone, and the trip there from the entrance and back over
-- PICKUP_DETOUR minutes.
local function farWork(goals, e)
	if not located(e) then return false end
	for _, g in ipairs(goals) do if g.map == e.map then return false end end
	local travel = LK().Travel
	local a, b = workEnds(goals)
	if not a then return false end
	local there, back = travel(e, a), travel(b, e)
	return there ~= nil and back ~= nil and there + back > Dungeons.PICKUP_DETOUR * 60
end

function Dungeons.OutsideWork(plan)
	local out = {}
	if type(plan) ~= "table" or not plan.dungeon then return out end
	local C, Lk = ns.Codex, LK()
	local e = plan.dungeon.entrance
	local here = located(e) and { map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil } or nil
	local seen = {}
	-- giver: where the quest is taken (the take's, the page's for a carried one): an item collected right
	-- there (atGiver, #4042: Blueleaf Tubers' crate, manual and stick) is that stop's, not work of its own.
	local function work(r, take, giver)
		if not r or seen[r.id] then return end
		seen[r.id] = true
		local goals = Dungeons.WorkLeft(r, here)
		if giver then
			local there = {}
			for _, g in ipairs(atGiver(r, giver)) do if g.item then there[g.item] = true end end
			local kept = {}
			for _, g in ipairs(goals) do if not (g.item and there[g.item]) then kept[#kept + 1] = g end end
			goals = kept
		end
		if #goals == 0 then return end
		local far = farWork(goals, e)
		if far then for _, g in ipairs(goals) do g.optional = true end end
		-- note: how the quest is done beyond its rows (the Codex's `how`: the amulet on each Khan's spirit,
		-- the gems from inside, the combining), on the step.
		local how = type(r.how) == "string" and r.how ~= "" and r.how or nil
		out[#out + 1] = { quest = r.id, title = ns.Compat.GetQuestTitle(r.id) or r.title, rec = r, goals = goals, take = take, optional = far, note = how }
	end
	for _, t in ipairs(plan.take or {}) do
		-- The chain's quests open now (none of the take's other prerequisites before them).
		local open = {}
		for _, r in ipairs(t.pre or {}) do open[r.id] = true end
		local line = Lk.ChainProgress and Lk.ChainProgress(t.quest.id)
		for _, r in ipairs(t.pre or {}) do
			local ready = not seen[r.id]
			for _, id in ipairs(r.pre or {}) do if open[id] and not done(id) then ready = false end end
			for _, id in ipairs(r.preAny or {}) do if open[id] and not done(id) then ready = false end end
			if ready then
				seen[r.id] = true
				local step = Lk.QuestStep(r, here, { inside = Dungeons.InsideEntrance })
				local n, of = 1, #t.pre
				if line then
					for i, q in ipairs(line.quests) do if q.id == r.id then n, of = i, line.total - 1 end end
				end
				out[#out + 1] = { quest = r.id, title = ns.Compat.GetQuestTitle(r.id) or r.title, rec = r, goals = step and step.goals or {}, note = step and step.note,
					chain = { n = n, of = math.max(n, of) }, opens = t.quest.id }
			end
		end
		if not t.way then work(t.rec or C.Quest(t.quest.id), true, t.giver) end
	end
	for _, pq in ipairs(plan.carried or {}) do
		if not (ns.Compat.IsQuestReadyForTurnIn and ns.Compat.IsQuestReadyForTurnIn(pq.id)) then
			local r = C.Quest(pq.id)
			work(r, false, r and Dungeons.Giver(pq, here, r))
		end
	end
	return out
end

-- plan -> stops: each open prerequisite quest once (after the quests it
-- requires; it starts at its giver nearest the player and leaves the
-- player at its turn-in; `opens`: the page quests it comes before, each
-- once) and each giver once per set of prerequisites its quests wait on (a
-- giver comes up again for a quest still waiting).
-- A prerequisite waits only on what it needs: the quests its own `pre` and
-- `preAny` name among the stops, the breadcrumb spliced in right before it
-- (turned in where it is given, plan.closedBy), and, for one an item starts
-- (no giver: the item drops, or a quest before it gives it), the quest
-- before it. A page quest's other prerequisites are free of each other:
-- Ramstein's six (Nathanos Blightcaller, Stratholme) in the list's order sent
-- a Horde player from the Plaguelands to the Undercity and back for The
-- Champion of the Banshee Queen, the Undercity passed on the way there.
-- The page quests' work out in the world (`outside`, Dungeons.OutsideWork,
-- its chain entries left out: those are the prerequisites above) is a stop
-- each, after the quest's accept when the route takes it.
local function stopsOf(plan, from, outside)
	local Lk = LK()
	local stops, byKey, takeKey = {}, {}, {}
	local function add(s)
		stops[#stops + 1] = s
		byKey[s.key] = #stops
		return s
	end
	local function depend(s, index)
		if not index or byKey[s.key] == index then return end
		for _, d in ipairs(s.deps) do if d == index then return end end
		s.deps[#s.deps + 1] = index
	end
	local function giverStop(g, deps, take)
		table.sort(deps)
		local gk = "g" .. g.kind .. g.id
		local k = #deps > 0 and (gk .. "<" .. table.concat(deps, ",")) or gk
		local s = stops[byKey[k] or 0]
		if not s then
			local idx = {}
			for i, dk in ipairs(deps) do idx[i] = byKey[dk] end
			s = add({ key = k, giverKey = gk, giver = g, inP = g, outP = g, deps = idx, accepts = {} })
		end
		for _, t in ipairs(s.accepts) do if t.quest.id == take.quest.id then return k end end
		s.accepts[#s.accepts + 1] = take
		local held = true
		for _, t in ipairs(s.accepts) do if t.fetch or not inLog(t.quest.id) then held = false; break end end
		s.inP, s.outP = held and from or g, held and from or g
		return k
	end
	-- The source's enabling quests are accepted at their givers. Their
	-- ordinary prerequisites still use full quest stops. Share the same
	-- stop keys with page quests so the route does not repeat those visits.
	local function dropStops(drop, opens)
		local deps = {}
		for _, step in ipairs(drop and drop.dropSteps or {}) do
			local first, last = step.goals[1], step.goals[#step.goals]
			local r = ns.Codex.Quest(first.quest) or { id = first.quest, title = first.title }
			local k
			if last.t == "turnin" then
				k = "q" .. r.id
				local s = stops[byKey[k] or 0] or add({ key = k, rec = r, inP = first, outP = last, deps = {}, opens = {} })
				for _, dep in ipairs(deps) do depend(s, byKey[dep]) end
				if s.opens[#s.opens] ~= opens then s.opens[#s.opens + 1] = opens end
			else
				local g = { kind = first.npc and "npc" or first.object and "object" or "quest", id = first.npc or first.object or first.quest,
					name = first.npcName or first.objName, map = first.map, x = first.x, y = first.y, f = first.f }
				k = giverStop(g, deps, { quest = r, rec = r })
			end
			deps = { k }
		end
		return deps[1]
	end
	for _, t in ipairs(plan.take) do
		local prev
		local deps = {}
		-- A quest whose reward opens a portal to the entrance (t.way) is done whole, after its prerequisites:
		-- accept, objectives and turn-in, like them.
		local list = t.pre
		if t.way then
			list = {}
			for i, r in ipairs(t.pre) do list[i] = r end
			list[#list + 1] = t.rec
		end
		for _, r in ipairs(list) do
			local k = "q" .. r.id
			if not byKey[k] then
				-- A quest an item starts begins where the item drops (#1380).
				local start = endPoint(Lk.QuestEnd(r.start, from))
				-- The take's own dungeon (`key` on the takes of several dungeons' plans, Dungeons.PickupsGuide).
				local drop = not start and not inLog(r.id) and Dungeons.DropPoint(t.key or plan.dungeon.key, r, from, r) or nil
				local finish = endPoint(Lk.QuestEnd(r["end"], start or drop or from))
				add({ key = k, rec = r, inP = start or drop, outP = finish or start or drop, deps = {}, drop = drop, opens = {}, item = start == nil })
			end
			local s = stops[byKey[k]]
			-- The drop's own required quests first (#1923), then 0.4.0's: what
			-- its `pre`/`preAny` name, and the stop before it only for an item
			-- start or a breadcrumb spliced in before it.
			local dropKey = dropStops(s.drop, t.quest)
			if dropKey then depend(s, byKey[dropKey]) end
			local opens = s.opens
			if opens[#opens] ~= t.quest then opens[#opens + 1] = t.quest end
			for _, id in ipairs(r.pre or {}) do depend(s, byKey["q" .. id]) end
			for _, id in ipairs(r.preAny or {}) do depend(s, byKey["q" .. id]) end
			if prev and (s.item or (plan.closedBy and plan.closedBy[stops[prev].rec.id])) then depend(s, prev) end
			prev = byKey[k]
			deps[#deps + 1] = k
		end
		if not t.way then
			local g = t.giver
			local dropKey = dropStops(g, t.quest)
			if dropKey then deps[#deps + 1] = dropKey end
			takeKey[t.quest.id] = giverStop(g, deps, t)
		end
	end
	-- A carried quest's items at its giver (plan.fetch, #4042): a stop there.
	for _, t in ipairs(plan.fetch or {}) do giverStop(t.giver, {}, t) end
	for _, w in ipairs(outside or {}) do
		if not w.chain then
			local a, b = workEnds(w.goals)
			local s = add({ key = "w" .. w.quest, rec = w.rec, work = w, deps = {},
				inP = a, outP = b })
			depend(s, byKey[takeKey[w.quest] or ""])
		end
	end
	return stops
end

-- stops (each with a unique `key`) -> order. With the player's position
-- (`from`) the cheapest path (PlanStops, ending at `finish` when given, with
-- `opts`: its log room and seeds), kept for the character as
-- CharState()[field][key]; without one (a rebuild after /reload) the kept
-- order, each stop after its dependencies, and a stop the kept order lacks
-- (one the plan took on since: a chain opened by a level, a quest taken
-- out in the world) put in where it adds the least travel (opts.travel,
-- else Lookup's), never before what it needs or after what needs it. It
-- once went after every kept stop: the Sunken Temple guide sent players to
-- Kalimdor and back for Gryphon Master Talonaxe's and Rhapsody
-- Shindigger's hand-ins at Aerie Peak, beside its first stop (#5214, #5215).
function Dungeons.OrderStops(stops, from, finish, field, key, opts)
	local order
	if from then
		order = Dungeons.PlanStops(stops, from, finish, opts and opts.travel or LK().Travel, opts)
		local keys = {}
		for i, s in ipairs(order) do keys[i] = stops[s].key end
		saveOrder(field, key, keys)
		return order
	end
	local rank = {}
	for i, k in ipairs(savedOrder(field, key) or {}) do rank[k] = i end
	local kept = next(rank) ~= nil
	local placed = {}
	order = {}
	-- The kept stops, in their order (a stop waiting on one the kept order
	-- lacks comes later, with it).
	for _ = 1, #stops do
		local bi, br
		for i, s in ipairs(stops) do
			local ok = not placed[i] and (rank[s.key] or not kept)
			for _, d in ipairs(s.deps) do ok = ok and placed[d] end
			local r = rank[s.key] or i
			if ok and (not br or r < br) then bi, br = i, r end
		end
		if not bi then break end
		placed[bi] = true
		order[#order + 1] = bi
	end
	if #order == #stops then return order end
	local travel = opts and opts.travel or LK().Travel
	local function T(a, b)
		if not (a and b) then return 0 end
		return travel(a, b) or FAR
	end
	-- The rest, in the stops' own order (each after what it needs), each at
	-- its cheapest place between the last stop it needs and the first that
	-- needs it.
	for _ = 1, #stops do
		local u
		for i, s in ipairs(stops) do
			if not placed[i] then
				local ok = true
				for _, d in ipairs(s.deps) do ok = ok and placed[d] end
				if ok then
					u = i
					break
				end
			end
		end
		if not u then break end
		local need = {}
		for _, d in ipairs(stops[u].deps) do need[d] = true end
		local lo, hi = 0, #order
		for p, i in ipairs(order) do
			if need[i] then lo = p end
		end
		for p, i in ipairs(order) do
			local waits = false
			for _, d in ipairs(stops[i].deps) do waits = waits or d == u end
			if waits and p - 1 < hi then hi = p - 1 end
		end
		local s = stops[u]
		local bp, bc = lo, nil
		for p = lo, math.max(lo, hi) do
			local before = p > 0 and stops[order[p]].outP or nil
			local after = order[p + 1] and stops[order[p + 1]].inP or finish
			local c = (before and T(before, s.inP) or 0) + T(s.outP, after) - ((before and after) and T(before, after) or 0)
			if not bc or c < bc then bp, bc = p, c end
		end
		table.insert(order, bp + 1, u)
		placed[u] = true
	end
	return order
end

function Dungeons.OpensNote(quests, breadcrumb, note)
	local titles = {}
	for _, q in ipairs(type(quests) == "table" and quests or {}) do
		local t = ns.Quoted(q.title)
		if t and t ~= "" then titles[#titles + 1] = t end
	end
	if #titles == 0 then return note end
	local text = format(breadcrumb and L["Leads to %s."] or L["Needed for %s."], table.concat(titles, ", "))
	return note and (text .. " " .. note) or text
end

function Dungeons.MarkOpens(step, quest, opens, breadcrumb)
	local goals = step and step.goals
	if type(goals) ~= "table" then return end
	local target = goals[1]
	for _, g in ipairs(goals) do
		if g.t == "accept" and g.quest == quest then
			target = g
			break
		end
	end
	if target then target.note = Dungeons.OpensNote(opens, breadcrumb, target.note) end
end

-- A quest's mob: the kill and the walk to the next one. Anything else (an
-- object to use or loot, a talk, an event) per count.
local KILL_SECONDS = 40
local USE_SECONDS = 30
local MIN_CHANCE = 2 -- percent: a rarer drop counts as this (no hour-long farms)
-- Calibrated (0.3.8) on players' recordings of the pick-up guides'
-- prerequisite quests: 46 quests with three or more people who did one
-- alone (accept to hand-in with no other quest taken, handed in or worked
-- in between; one run per person). Summed, the low quarters come to 371
-- minutes and the medians to 445; the estimate, 429 (travel as the route
-- planner has it, 465 without these two). Per quest it stays rough: drops
-- that run dry (A Recipe For Death) take longer, errands on a flight
-- shorter.
local TRAVEL_FACTOR = 0.7 -- players' ways are shorter than the planner's estimate
local STEP_SECONDS = 75 -- each quest's own talks, loot and turn-in

function Dungeons.ObjectiveSeconds(o)
	local n = math.max(1, tonumber(o and o.count) or 1)
	if o.type == "kill" then return n * KILL_SECONDS end
	if o.type == "item" then
		local C = ns.Codex
		local it = C and C.Item and C.Item(o.id)
		local best
		for _, src in ipairs(it and it.sources or {}) do
			local c = src.type == "drop" and src.npc and tonumber(src.chance)
			if c and c > 0 and (not best or c > best) then best = c end
		end
		if best then return n * KILL_SECONDS * 100 / math.max(MIN_CHANCE, math.min(100, best)) end
	end
	return n * USE_SECONDS
end

function Dungeons.PrereqSeconds(step, rec, pos)
	local Lk = LK()
	local travel = Lk and Lk.Travel
	local t, at = 0, pos
	for _, g in ipairs(step and step.goals or {}) do
		if g.map and g.x and g.y then
			local p = { map = g.map, x = g.x, y = g.y, f = g.f }
			if travel and at then t = t + (travel(at, p) or 0) end
			at = p
		end
	end
	t = t * TRAVEL_FACTOR + STEP_SECONDS
	for _, o in ipairs(rec and rec.objectives or {}) do t = t + Dungeons.ObjectiveSeconds(o) end
	return t
end

-- Seconds as "about" minutes: to 5 minutes, at least 5; whole hours alone ("1 h"). -> text
function Dungeons.PrereqTime(seconds)
	local m = math.max(5, math.floor(((tonumber(seconds) or 0) / 60 + 2.5) / 5) * 5)
	if m >= 60 and m % 60 == 0 then return format(L["%d h"], m / 60) end
	if m >= 60 then return format(L["%d h %d min"], math.floor(m / 60), m % 60) end
	return format(L["%d min"], m)
end

-- Carrying several prerequisites at once: each prerequisite quest is up to
-- three stops, its accept (at its giver, or where the item that starts it
-- drops), its objectives (from the first placed one to the last) and its
-- turn-in, so the route can take two quests in one town and hand them in
-- together, or do two quests' objectives in one zone before going back
-- (the dungeon sweep, 0.4.0: Uldaman's Alliance guide went Loch Modan, the
-- Badlands, Loch Modan and the Badlands again for Badlands Reagent Run and
-- Murdaloc, both handed in at Thelsamar). A quest stays one stop when it is
-- timed (QuestDB.TimeLimit), has an event or escort objective, or its step
-- is no quest of its own ("First do the quest"). The log's room bounds how
-- many the route carries: the log's size less LOG_FREE and the quests in it.
local LOG_FREE = 5

local function pointOf(g) return { map = g.map, x = g.x, y = g.y, f = g.f } end

local function timed(id)
	local Q = ns.QuestDB
	return Q and Q.IsLoaded and Q.IsLoaded() and Q.TimeLimit and Q.TimeLimit(id) ~= nil or false
end

-- An accept or turn-in goal's NPC or object, as the giver stops key theirs.
local function npcKeyOf(g)
	if g and g.npc then return "gnpc" .. g.npc end
	if g and g.object then return "gobject" .. g.object end
	return nil
end

-- whole (stopsOf's stops: one per prerequisite quest and per giver) ->
-- stops (kind "giver", "whole", "a", "o", "t"), parts (whole index -> its
-- stops' indices, in order). A stop's `log`: the quests it adds to the log
-- (an accept 1, a giver its accepts) or takes off (a turn-in -1).
local function splitStops(whole, from)
	local Lk = LK()
	local out, parts = {}, {}
	local function add(s)
		out[#out + 1] = s
		return #out
	end
	for i, s in ipairs(whole) do
		local list = {}
		if s.work then
			list[1] = add({ key = s.key, kind = "work", rec = s.rec, work = s.work, inP = s.inP, outP = s.outP, log = 0, deps = {} })
		elseif s.giver then
			local takes = 0
			for _, t in ipairs(s.accepts) do if not t.fetch then takes = takes + 1 end end
			list[1] = add({ key = s.key, kind = "giver", giverKey = s.giverKey, giver = s.giver, inP = s.inP, outP = s.outP,
				accepts = s.accepts, log = takes, deps = {} })
		else
			local r = s.rec
			local step = Lk.QuestStep(r, s.inP or from, { inside = Dungeons.InsideEntrance })
			local goals = step and step.goals or {}
			local acc, turn = goals[1], goals[#goals]
			local split = #goals >= 2 and acc.t == "accept" and turn.t == "turnin" and located(turn) and not timed(r.id)
			local objs, placed = {}, {}
			for k = 2, #goals - 1 do
				local g = goals[k]
				if g.t == "complete" then split = false end
				objs[#objs + 1] = g
				if located(g) then placed[#placed + 1] = g end
			end
			local base = { rec = r, drop = s.drop, opens = s.opens, step = step }
			local function part(t)
				for k, v in pairs(base) do t[k] = v end
				t.deps = {}
				return add(t)
			end
			if not split then
				list[1] = part({ key = s.key, kind = "whole", inP = s.inP, outP = s.outP, log = 0, first = true })
			else
				local aGoals = { acc }
				if #placed == 0 then
					for _, g in ipairs(objs) do aGoals[#aGoals + 1] = g end
					objs = {}
				end
				-- One in the log already needs no trip to its giver: its accept
				-- (done) rides with its objectives, else its turn-in (#1256).
				local own = inLog(r.id)
				if not own then
					list[1] = part({ key = "a" .. r.id, kind = "a", inP = s.inP, outP = s.inP, goals = aGoals, npcKey = npcKeyOf(acc), log = 1, hasObj = #objs > 0 })
				end
				if #objs > 0 then
					local goals = objs
					if own then
						goals = aGoals
						for _, g in ipairs(objs) do goals[#goals + 1] = g end
					end
					list[#list + 1] = part({ key = "o" .. r.id, kind = "o", inP = pointOf(placed[1]), outP = pointOf(placed[#placed]), goals = goals, log = 0 })
				end
				local tp = pointOf(turn)
				local tGoals = { turn }
				if own and #list == 0 then
					tGoals = aGoals
					tGoals[#tGoals + 1] = turn
				end
				list[#list + 1] = part({ key = "t" .. r.id, kind = "t", inP = tp, outP = tp, goals = tGoals, npcKey = npcKeyOf(turn), log = -1 })
				out[list[1]].first = true
				for k = 2, #list do out[list[k]].deps[1] = list[k - 1] end
			end
		end
		parts[i] = list
	end
	-- What came before a whole stop comes before its first part, and its last
	-- part (the turn-in) is what comes before what waits on it.
	for i, s in ipairs(whole) do
		local first = out[parts[i][1]]
		for _, d in ipairs(s.deps) do
			local l = parts[d]
			first.deps[#first.deps + 1] = l[#l]
		end
	end
	return out, parts
end

-- The quests the route may add to the log: its room (the log's size less
-- LOG_FREE and the quests in it), never less than the givers' accepts and
-- one prerequisite, as the one-quest-at-a-time route needs.
local function logRoom(stops)
	local C = ns.Compat
	local room = (C.GetLogCap and C.GetLogCap() or 20) - LOG_FREE - #(C.GetLogQuests and C.GetLogQuests() or {})
	local need = 1
	for _, s in ipairs(stops) do
		if s.kind == "giver" then need = need + s.log end
	end
	return math.max(room, need)
end

-- One travel cache for a plan (the seed's, the split one's, the detours'), by place.
local function cachedTravel()
	local cache, travel = {}, LK().Travel
	return function(a, b)
		local k = a.map .. ":" .. tostring(a.x) .. ":" .. tostring(a.y) .. ":" .. tostring(a.f) .. ">" .. b.map .. ":" .. tostring(b.x) .. ":" .. tostring(b.y) .. ":" .. tostring(b.f)
		local t = cache[k]
		if t == nil then
			t = travel(a, b) or false
			cache[k] = t
		end
		return t or nil
	end
end

local function finishOf(plan)
	local e = plan.dungeon.entrance
	return located(e) and { map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil } or nil
end

-- plan -> steps (the givers and prerequisites in route order): the
-- cheapest path to the entrance, or the order kept for the character;
-- and the prerequisites among them: { n, seconds }. The path is planned
-- over the split stops (splitStops), seeded with the one-quest-at-a-time
-- route (each prerequisite a stop of its own, as before), so it is never
-- longer than that one. Steps: a quest's parts in a row are one step, titled
-- with the quest (as before); an accept or a turn-in on its own is a step at
-- its place, one with the givers' accepts and other such stops at that NPC, or
-- within SAME_STOP yards of where the step stands, in a row.
local SAME_STOP = 60 -- yards: a leveling stop's reach (forge-judge's SAME_PLACE_YD)
local function lastPlaced(goals)
	for i = #goals, 1, -1 do if located(goals[i]) then return goals[i] end end
end
local function firstPlaced(goals)
	for _, g in ipairs(goals) do if located(g) then return g end end
end
-- Whether the goals `b` begin where the goals `a` end, within the stop's reach.
local function sameStop(a, b)
	local p, q = lastPlaced(a), firstPlaced(b)
	local d = p and q and yards(p, q)
	return d ~= nil and d <= SAME_STOP
end
-- Whether joining the goals `b` to the step of goals `a` would show two accepts of one title at one giver: two
-- quests of a chain that share a name (Scarlet Monastery's Down the Scarlet Path, 261 then 1052, both from
-- Brother Anton; Blackrock Depths' A Taste of Flame, 4022 then 4024, from Cyrus Therepentous) stay steps of their
-- own, so the window never lists one quest twice.
local function titleTwice(a, b)
	local seen = {}
	for _, g in ipairs(a) do
		if g.t == "accept" and g.quest then seen[tostring(g.title) .. "@" .. tostring(g.npc or g.object or g.item or "")] = g.quest end
	end
	for _, g in ipairs(b) do
		if g.t == "accept" and g.quest then
			local q = seen[tostring(g.title) .. "@" .. tostring(g.npc or g.object or g.item or "")]
			if q and q ~= g.quest then return true end
		end
	end
	return false
end
-- open: the route has no fixed end (several dungeons' pick-ups, Dungeons.PickupsGuide): it ends at its
-- last stop, and the order is kept as CharState().dungeonPickups[key]. start: where it starts instead of
local function hasEliteGoal(goals)
	for _, g in ipairs(goals or {}) do
		if type(g.group) == "table" and g.group.kind == "elite" then return true end
	end
	return false
end

-- Per-quest `when group` gates for outdoor elite prerequisites (#5090):
--   gates[questId] -> sorted list of elite prerequisite quest IDs (or nil)
local function eliteGates(plan, whole)
	local recById, sets = {}, {}
	local function addGate(qid, gid)
		local s = sets[qid]
		if not s then
			s = {}
			sets[qid] = s
		end
		if not s[gid] then
			s[gid] = true
			return true
		end
		return false
	end
	for _, s in ipairs(whole) do
		if s.work and s.rec then
			recById[s.rec.id] = s.rec
			if hasEliteGoal(s.work.goals) then addGate(s.rec.id, s.rec.id) end
		elseif s.giver then
			for _, t in ipairs(s.accepts or {}) do
				if t.rec then recById[t.quest.id] = t.rec end
			end
		elseif s.rec then
			recById[s.rec.id] = s.rec
			if hasEliteGoal(s.step and s.step.goals) then addGate(s.rec.id, s.rec.id) end
		end
	end
	for _, t in ipairs(plan.take or {}) do
		if t.rec then recById[t.quest.id] = t.rec end
		for _, r in ipairs(t.pre or {}) do recById[r.id] = r end
	end
	if not next(sets) then return {} end
	local changed = true
	while changed do
		changed = false
		for qid, rec in pairs(recById) do
			for _, pid in ipairs(rec.pre or {}) do
				if sets[pid] then
					for gid in pairs(sets[pid]) do
						if addGate(qid, gid) then changed = true end
					end
				end
			end
			local any = rec.preAny
			if type(any) == "table" and #any > 0 then
				local free = false
				for _, pid in ipairs(any) do
					if done(pid) or (recById[pid] and not sets[pid]) then
						free = true
						break
					end
				end
				if not free then
					for _, pid in ipairs(any) do
						if sets[pid] then
							for gid in pairs(sets[pid]) do
								if addGate(qid, gid) then changed = true end
							end
						end
					end
				end
			end
		end
	end
	local out = {}
	for qid, s in pairs(sets) do
		local list = {}
		for gid in pairs(s) do list[#list + 1] = gid end
		table.sort(list)
		out[qid] = list
	end
	return out
end

local function gateKey(list)
	if not list or #list == 0 then return "" end
	local out = {}
	for i, gid in ipairs(list) do out[i] = tostring(gid) end
	return table.concat(out, ",")
end

local function gateWhen(list)
	if not list or #list == 0 then return nil end
	local w = {}
	for i, gid in ipairs(list) do w[i] = { k = "group", q = gid } end
	return w
end

-- the player (the instance's door, for a dungeon to go inside once first, #5278).
local function route(key, plan, outside, open, start)
	local from = start or ns.PlayerPoint()
	local whole = stopsOf(plan, from, outside)
	local finish = not open and finishOf(plan) or nil
	local stops, parts = splitStops(whole, from)
	local gates = eliteGates(plan, stops)
	local cached = cachedTravel()
	local opts = { travel = cached }
	if from then
		local seed = {}
		for _, i in ipairs((Dungeons.PlanStops(whole, from, finish, cached))) do
			for _, j in ipairs(parts[i]) do seed[#seed + 1] = j end
		end
		opts = { cap = logRoom(stops), seeds = { seed }, travel = cached }
	end
	local order = Dungeons.OrderStops(stops, from, finish, open and "dungeonPickups" or "dungeonPickup", key, opts)
	-- Units: a quest's parts in a row, or a stop at an NPC on its own.
	local units, pos, prereq = {}, from, {}
	local pre = { n = 0, seconds = 0 }
	local last
	local NEXT = { a = { o = true, t = true }, o = { t = true } }
	-- The quests done for a portal to the entrance (plan.take's `way`), by id.
	local ways = {}
	for _, t in ipairs(plan.take) do if t.way then ways[t.quest.id] = t.way end end
	-- The quests with a work step: that step's note says how they are done.
	local worked = {}
	for _, w in ipairs(outside or {}) do if not w.chain then worked[w.quest] = true end end
	for _, i in ipairs(order) do
		local s = stops[i]
		if s.kind == "giver" then
			-- Split accepts with different `when group` gates into separate steps (#5090).
			local groups, byGate = {}, {}
			for _, t in ipairs(s.accepts) do
				local gl = gates[t.quest.id]
				local gk = gateKey(gl)
				local grp = byGate[gk]
				if not grp then
					grp = { key = gk, list = gl, accepts = {} }
					byGate[gk] = grp
					groups[#groups + 1] = grp
				end
				grp.accepts[#grp.accepts + 1] = t
			end
			for _, grp in ipairs(groups) do
				local u = { npcKey = s.giverKey, lone = true, title = s.giver.name or L["Quest giver"], goals = {},
					gateKey = grp.key, when = gateWhen(grp.list) }
				if s.giver.kind == "drop" then u.goals[#u.goals + 1] = collectGoal(s.giver) end
				for _, t in ipairs(grp.accepts) do
					-- A carried quest (plan.fetch) only collects its items here.
					local a = not t.fetch and acceptGoal(t.quest, t.rec, s.giver) or nil
					if a then
						-- How a quest with no work step is done beyond its rows (the Codex's `how`: Data Rescue's
						-- first punch card terminal, outside Gnomeregan), under its accept, where compact mode shows it too.
						local how = t.rec and type(t.rec.how) == "string" and t.rec.how ~= "" and not worked[t.quest.id] and t.rec.how or nil
						if how then a.note = a.note and (a.note .. " " .. how) or how end
						u.goals[#u.goals + 1] = a
					end
					for _, g in ipairs(atGiver(t.rec, s.giver)) do u.goals[#u.goals + 1] = g end
					-- One quest several NPCs give: the step is named after it, not after
					-- the giver the Engine may pick another over (#3368).
					if a and a.candidates and #grp.accepts == 1 then u.title = t.quest.title or (t.rec and t.rec.title) or u.title end
				end
				units[#units + 1] = u
			end
			last = nil
		elseif s.kind == "work" then
			-- The quest's work out in the world: its goals as a step of their own.
			local goals = {}
			for _, g in ipairs(s.work.goals) do goals[#goals + 1] = g end
			local gl = gates[s.rec.id]
			units[#units + 1] = { quest = s.rec.id, title = s.work.title, goals = goals, note = s.work.note,
				gateKey = gateKey(gl), when = gateWhen(gl) }
			last = nil
		else
			local r = s.rec
			prereq[r.id] = true
			local goals = {}
			for _, g in ipairs(s.kind == "whole" and (s.step and s.step.goals or {}) or s.goals) do goals[#goals + 1] = g end
			local first = s.first
			if first then
				-- One an item starts collects the item first, where it drops.
				if s.drop and goals[1] and goals[1].t == "accept" then table.insert(goals, 1, collectGoal(s.drop)) end
				pre.seconds = pre.seconds + Dungeons.PrereqSeconds(s.step, r, pos)
			end
			local u
			if last and last.quest == r.id and NEXT[last.kind] and NEXT[last.kind][s.kind] then
				u = last
				u.lone = false
			else
				local gl = gates[r.id]
				u = { quest = r.id, title = (s.step and s.step.title) or r.title, goals = {}, npcKey = s.npcKey,
					lone = s.kind == "a" or s.kind == "t", gateKey = gateKey(gl), when = gateWhen(gl) }
				units[#units + 1] = u
			end
			u.kind = s.kind
			for _, g in ipairs(goals) do u.goals[#u.goals + 1] = g end
			-- The step's note (what is inside where, talks, made items) goes with the objectives.
			if s.step and s.step.note and (s.kind == "whole" or s.kind == "o" or (s.kind == "a" and not s.hasObj) or (s.kind == "t" and s.first)) then u.note = s.step.note end
			if first then
				-- A breadcrumb's accept knows the quest that closes it.
				local by = plan.closedBy and plan.closedBy[r.id]
				if by then
					for _, g in ipairs(goals) do
						if g.t == "accept" and g.quest == r.id then g.closedBy = by end
					end
				end
				-- Why the step is in a dungeon's guide: the page quests it opens (a
				-- breadcrumb: leads to), so a quest out in the world is not a mystery
				-- (Rear Guard Patrol before the Ruins of Lordaeron's The Wrath of Rath'mael).
				-- A quest done for a portal to the entrance, and those before it, say
				-- that instead: the shortcut is why they are there (Gnomeregan's pad).
				local way = ways[r.id]
				for _, q in ipairs(way and {} or s.opens or {}) do way = way or ways[q.id] end
				if way then
					-- The errand's line says how much the pad saves from here, when it is worth saying (wayPortal).
					local text = ways[r.id] and format(L["Get the %s for the pad to %s"], way.item, way.to)
						or way.saves and format(L["Unlocks a teleport to %s from %s. Saves about %d min."], way.to, way.from, math.floor(way.saves / 60 + 0.5))
						or format(L["Unlocks a teleport to %s from %s"], way.to, way.from)
					local target = goals[1]
					for _, g in ipairs(goals) do
						if g.t == "accept" and g.quest == r.id then target = g; break end
					end
					if target then target.note = target.note and (text .. " " .. target.note) or text end
				else
					Dungeons.MarkOpens({ goals = goals }, r.id, s.opens, by ~= nil)
				end
			end
			last = s.kind ~= "whole" and u or nil
		end
		pos = s.outP or pos
	end
	-- Steps: lone stops at the same NPC, or at one place (SAME_STOP), in a row are one step; and a lone stop
	-- where the step before it ends (a quest's step handed in at the NPC who gives the next one: Word of the
	-- Woods handed in to Woodwyrd, then his Rot and Regret) joins that step: one stop, one card.
	local steps = {}
	local prev
	for _, u in ipairs(units) do
		local name
		if u.lone and u.quest then
			local g = u.goals[#u.goals]
			-- An accept the Engine may take from another of its givers (#3368) keeps the quest's title.
			name = g and not g.candidates and (g.npcName or g.objName) or nil
		end
		local join = u.lone and prev and ((prev.lone and prev.npcKey and prev.npcKey == u.npcKey) or sameStop(prev.step.goals, u.goals))
			and not titleTwice(prev.step.goals, u.goals)
			and (prev.gateKey or "") == (u.gateKey or "")
		if join then
			for _, g in ipairs(u.goals) do prev.step.goals[#prev.step.goals + 1] = g end
			if u.note then prev.step.note = prev.step.note and (prev.step.note .. " " .. u.note) or u.note end
		else
			local step = { title = (u.lone and u.quest and name) or u.title, goals = u.goals, note = u.note, when = u.when }
			steps[#steps + 1] = step
			u.step = step
			prev = u
		end
	end
	for _, step in ipairs(steps) do
		for _, g in ipairs(step.goals) do
			if g.quest and prereq[g.quest] then
				pre.n = pre.n + 1
				break
			end
		end
	end
	return steps, pre
end

-- The key or attunement this character still lacks, as steps before the way in: the attunement guide's
-- own steps (Dungeons.AttuneGuide, less its closing step: the way in is this guide's), else, where the page
-- lists no steps for it, one step naming it. Dungeons.KeyMissing is the cheap check the Dungeons page uses: a
-- missing key is something to pick up for (a guide is built for it, whatever the quests).
local function itemGuide(a)
	if a.kind ~= "item" or not a.item then return nil end
	local Lk = LK()
	local id = Lk.CuratedGuide and Lk.CuratedGuide("item", a.item.id)
	return id and ns.Guides.Get(id) or nil
end

local function copyItemStep(value)
	if type(value) ~= "table" then return value end
	local out = {}
	for k, v in pairs(value) do out[k] = copyItemStep(v) end
	return out
end

function Dungeons.KeyMissing(key)
	for _, a in ipairs(Dungeons.Attunements(key, LK().PlayerInfo().code)) do
		if (a.kind == "key" or a.kind == "attunement" or itemGuide(a)) and not Dungeons.AttunementState(a).done then return true end
	end
	return false
end

function Dungeons.KeySteps(key)
	local steps = {}
	for _, a in ipairs(Dungeons.Attunements(key, LK().PlayerInfo().code)) do
		local curated = itemGuide(a)
		if curated and not Dungeons.AttunementState(a).done then
			-- Walk the item's curated chain before entering, stopping when it is obtained.
			for _, s in ipairs(ns.Guides.Steps(curated)) do
				steps[#steps + 1] = copyItemStep(s)
				local made = false
				for _, g in ipairs(s.goals or {}) do
					if g.t == "collect" and g.item == a.item.id then made = true end
				end
				if made then break end
			end
		elseif (a.kind == "key" or a.kind == "attunement") and not Dungeons.AttunementState(a).done then
			local def = Dungeons.AttuneGuide(key, a.id)
			if def and #def.steps > 0 then
				for _, s in ipairs(def.steps) do
					local goals = {}
					for _, g in ipairs(s.goals) do
						if not (g.t == "goto" and g.entrance) then goals[#goals + 1] = g end
					end
					if #goals == #s.goals then
						steps[#steps + 1] = s
					elseif #goals > 0 then
						-- The closing step's notes (not open yet, how to get it) stay on the step before.
						local into = steps[#steps]
						if into then
							for _, g in ipairs(goals) do into.goals[#into.goals + 1] = g end
						else
							s.goals = goals
							steps[#steps + 1] = s
						end
					end
				end
			else
				-- The step's title names the key; its line says the state, not the name again.
				local name = a.item and a.item.name or a.name
				steps[#steps + 1] = { title = name, goals = { { t = "note", text = L["Not in your bags"] } } }
			end
		end
	end
	return steps
end

-- The quest of the plan (one it takes, or a prerequisite on the way) whose giver offers it only after the
-- dungeon was entered once (the Codex's `enterFirst`, the dungeon's instance), neither done nor in the log,
-- while this character has not been inside (Dungeons.Entered): Rabine Saturna's A Reliquary of Purity before
-- Dire Maul's Shards of the Felvine, which she turned down for 39 people who could take it, sent to her before
-- any visit (#5278). -> its Codex record | nil
function Dungeons.VisitFirst(plan, key)
	local d = plan.dungeon
	if not (d and d.map) or Dungeons.Entered(key) then return nil end
	local function needs(r)
		return type(r) == "table" and r.enterFirst == d.map and r.id and not done(r.id) and not inLog(r.id)
	end
	for _, t in ipairs(plan.take) do
		for _, r in ipairs(t.pre or {}) do
			if needs(r) then return r end
		end
		if needs(t.rec) then return t.rec end
	end
	return nil
end

function Dungeons.PickupGuide(key)
	local plan, err = Dungeons.PickupPlan(key)
	if not plan then return nil, err end
	-- A quest the key's own steps take (Legends of Maraudon, done whole on the way to the Scepter of
	-- Celebras' portal) is theirs: no second accept of it at its giver.
	local keys = Dungeons.KeySteps(key)
	local keyed = {}
	for _, s in ipairs(keys) do
		for _, g in ipairs(s.goals or {}) do if g.t == "accept" and g.quest then keyed[g.quest] = true end end
	end
	if next(keyed) then
		local take = {}
		for _, t in ipairs(plan.take) do if not keyed[t.quest.id] then take[#take + 1] = t end end
		plan.take = take
	end
	local outside = Dungeons.OutsideWork(plan)
	local work = 0
	for _, w in ipairs(outside) do if not w.chain then work = work + 1 end end
	if #plan.take == 0 and #plan.fetch == 0 and work == 0 and #plan.skipped == 0 and #keys == 0 then return nil, "nothing" end
	local d = plan.dungeon
	-- A giver who offers a quest only after a first visit inside (Dungeons.VisitFirst): the guide goes in
	-- once first, and the route is planned from the door.
	local e = d.entrance
	local visit = located(e) and Dungeons.VisitFirst(plan, key) or nil
	local door = visit and { map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil } or nil
	local steps, pre = route(key, plan, outside, nil, door)
	if #steps == 0 and #plan.skipped == 0 and #keys == 0 then return nil, "nothing" end
	local last = { title = d.name, goals = {} }
	-- The quests already in the log: one line in the step's note, not a row
	-- each above the way in (#1591: four rows before "Enter Ragefire Chasm").
	local notes, carried = {}, {}
	for i, pq in ipairs(plan.carried) do carried[i] = ns.Quoted(pq.title) or "" end
	if #carried > 0 then notes[1] = format(L["In your log already: %s"], table.concat(carried, ", ")) end
	-- The quests that wait for a level, in the accent: they come back then
	-- (a chat line and a map pin say so, below). The colour is the goal's
	-- `accent` (the guide window paints it in the look's accent): guide text
	-- prints literally, so a colour code in it showed as "|cff...|r" (#1993).
	local watched = {}
	for _, w in ipairs(plan.waiting) do
		local text = format(L["Comes back at level %d: %s"], w.level, ns.Quoted(w.quest.title) or "")
		last.goals[#last.goals + 1] = { t = "note", text = text, accent = true }
		watched[#watched + 1] = { id = w.quest.id, title = w.quest.title, level = w.level }
	end
	Dungeons.watch[key] = watched
	for _, w in ipairs(plan.standing) do
		last.goals[#last.goals + 1] = { t = "note", text = Dungeons.StandingLine(w), accent = true }
	end
	-- What the run uses that no quest gives (#2338: the Mallet of Zul'Farrak,
	-- which calls Gahz'rilla): each of the page's `item` entries for this
	-- character's side that is not in the bags, with its note on how to get it.
	for _, a in ipairs(Dungeons.Attunements(key, LK().PlayerInfo().code)) do
		if a.kind == "item" and a.note and not Dungeons.AttunementState(a).done then
			last.goals[#last.goals + 1] = { t = "note", text = format(L["%s: %s"], a.item and a.item.name or a.name, L[a.note]) }
		end
	end
	if located(e) then
		-- A way in through the other faction's land says so on the step.
		local enemy = Dungeons.EnemyEntrance and Dungeons.EnemyEntrance(key)
		if enemy then table.insert(notes, 1, enemy) end
		-- `run`: out of the dungeon before the run is over, the way leads back in (Dungeons.Run.BackIn, #4869).
		last.goals[#last.goals + 1] = { t = "goto", text = d.name, map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil, entrance = true, run = key }
	end
	if #notes > 0 then last.note = table.concat(notes, " ") end
	-- The hand-in half (Dungeons/Handin.lua) is built after the run, from the
	-- quests then finished; this guide's own end offers it (UI/GuideFrame), and
	-- so does the dungeon's page.
	last.goals[#last.goals + 1] = { t = "note", text = L["After the run: Hand in the quests"] }
	-- A key step that only takes a quest where the step before it ends joins that step, as the route's own stops
	-- do (the City of Dalaran's Heart of Disruption, from the Image of Archmage Modera Blood in the Streets is
	-- handed in to).
	for _, s in ipairs(keys) do
		local prev, accepts = steps[#steps], false
		for _, g in ipairs(s.goals or {}) do
			if g.t == "accept" then accepts = true elseif g.t ~= "note" then accepts = nil; break end
		end
		if accepts and prev and sameStop(prev.goals, s.goals) and not titleTwice(prev.goals, s.goals) then
			for _, g in ipairs(s.goals) do prev.goals[#prev.goals + 1] = g end
			if s.note then prev.note = prev.note and (prev.note .. " " .. s.note) or s.note end
		else
			steps[#steps + 1] = s
		end
	end
	steps[#steps + 1] = last
	-- That the way starts with prerequisites, and about how long they take: on
	-- the first goal, the first thing the window says (one short why, no counts).
	local first = steps[1] and steps[1].goals and steps[1].goals[1]
	if pre.n > 0 and first then
		local head = format(L["Prerequisite quests first, about %s."], Dungeons.PrereqTime(pre.seconds))
		first.note = first.note and (head .. " " .. first.note) or head
	end
	if visit then
		table.insert(steps, 1, { title = format(L["%s: go inside once"], d.name), goals = {
			{ t = "goto", text = d.name, map = e.map, x = e.x, y = e.y, f = door.f, entrance = true, visit = key,
				note = type(visit.how) == "string" and visit.how ~= "" and visit.how or nil },
		} })
	end
	-- kind "dungeon" (Core/Guides.lua, GuideKinds): the window shows the run's regions (UI/GuideFrameKindDungeon.lua).
	return { title = format(L["%s: pick up the quests"], d.name), steps = steps, dungeon = key, kind = "dungeon" }
end

function Dungeons.PickUp(key)
	if not Dungeons.IsEnabled() then return nil, "off" end
	local Lk = LK()
	if not (Lk and Lk.Guide) then return nil, "missing" end
	-- Retired with the heads-up's own pick-up rule (#3063): which guides it had opened.
	ns.CharState().pickupOffer = nil
	return Lk.Guide(KIND, key)
end

---------------------------------------------------------------------------
-- Several dungeons at once
---------------------------------------------------------------------------

-- The Dungeons hub's selection (UI/Dungeons.lua): one guide that picks up the quests of every dungeon chosen, on
-- one route. A Lookup planner kind like the pick-up guide: "lookup/pickups/<key>,<key>,...".
local MULTI = "pickups"
Dungeons.PICKUPS_KIND = MULTI

-- id ("a,b,c", or a list of keys) -> the keys it names that have a page, each once, in its order.
function Dungeons.PickupKeys(id)
	local list = {}
	if type(id) == "table" then
		list = id
	elseif type(id) == "string" then
		for k in id:gmatch("[^,]+") do list[#list + 1] = k end
	end
	local keys, seen = {}, {}
	for _, k in ipairs(list) do
		if type(k) == "string" and not seen[k] and Dungeons.Get(k) then
			seen[k] = true
			keys[#keys + 1] = k
		end
	end
	return keys
end

--   Dungeons.PruneOrders(field, kind, keep)
--       the orders kept for several dungeons' guides of planner kind `kind` (CharState()[field]: "dungeonPickups",
--       "dungeonHandins"), less those of guides no tab holds but `keep`: each choice of dungeons is a key of its
--       own, and they would pile up.
function Dungeons.PruneOrders(field, kind, keep)
	local s = ns.CharState()
	local all = type(s[field]) == "table" and s[field] or nil
	if not all then return end
	local open = { [keep] = true }
	for _, gid in pairs(type(s.tabs) == "table" and s.tabs or {}) do
		local id = type(gid) == "string" and gid:match("^lookup/" .. kind .. "/(.+)$")
		if id then open[id] = true end
	end
	for id in pairs(all) do
		if not open[id] then all[id] = nil end
	end
end

-- Estimate from the finished route, in display order. Assume each listed
-- accept succeeds, including optional and item starts. A quest is unseen
-- (nil), in the log (true) or handed in (false), even across shared chains.
function Dungeons.PickupLogEstimate(steps)
	local C = ns.Compat
	local cap, log = C.GetLogCap(), C.GetLogQuests()
	local held = {}
	for _, id in ipairs(log) do held[id] = true end
	local count, peak, over = #log, #log, nil
	for i, step in ipairs(steps) do
		for _, g in ipairs(step.goals) do
			local id = g.quest
			if id and g.t == "accept" and held[id] == nil then
				held[id] = true
				count = count + 1
				peak = max(peak, count)
				if count > cap and not over then over = i end
			elseif id and g.t == "turnin" then
				if held[id] then count = count - 1 end
				held[id] = false
			end
		end
	end
	local text = format(L["Quest log at start: %d/%d, estimated peak %d."], #log, cap, peak)
	if over then
		text = text .. " " .. format(L["You may need more room at step %d (%s)."], over, steps[over].title or L["Quest giver"])
	end
	return text
end

--   Dungeons.PickupsGuide(id) -> def | nil, reason   -- id: "a,b,c" (Dungeons.PickupKeys)
--       every dungeon's PickupPlan (its takes, carried items to fetch, breadcrumbs and closing quests, and its
--       OutsideWork), as one plan: a quest two pages list is taken once, and a giver or prerequisite two
--       dungeons share is one stop. Its route is the pick-up guide's (route above) with no fixed end: from where
--       the player stands, the cheapest path through every stop, ending at the last one (the player picks the
--       dungeon to run first). Each dungeon's own lines (the quests in the log already, those that wait for a
--       level, those left out because the player skipped them, a key or attunement still missing, an item the
--       run uses) are notes on the last step, named by the dungeon; a missing key's steps stay on its page (its
--       own guide). The first goal estimates peak quest log use and the first stop over capacity.
--       "nothing" when no dungeon has anything to take, fetch or do out in the world.
function Dungeons.PickupsGuide(id)
	local keys = Dungeons.PickupKeys(id)
	if #keys == 0 then return nil, "unknown" end
	local side = LK().PlayerInfo().code
	local merged = { take = {}, fetch = {}, carried = {}, waiting = {}, skipped = {}, closedBy = {} }
	local outside, names, tail = {}, {}, {}
	local seenTake, seenFetch, seenWork = {}, {}, {}
	local work = 0
	local function note(text, accent) tail[#tail + 1] = { t = "note", text = text, accent = accent or nil } end
	for _, key in ipairs(keys) do
		local d = Dungeons.Get(key)
		local name = d and d.name or key
		names[#names + 1] = name
		local plan = Dungeons.PickupPlan(key)
		if plan then
			for _, t in ipairs(plan.take) do
				if not seenTake[t.quest.id] then
					seenTake[t.quest.id] = true
					t.key = key
					merged.take[#merged.take + 1] = t
				end
			end
			for _, t in ipairs(plan.fetch or {}) do
				if not seenFetch[t.quest.id] then
					seenFetch[t.quest.id] = true
					merged.fetch[#merged.fetch + 1] = t
				end
			end
			for q, by in pairs(plan.closedBy or {}) do merged.closedBy[q] = by end
			for _, w in ipairs(Dungeons.OutsideWork(plan)) do
				local wk = (w.chain and "c" or "w") .. w.quest
				if not seenWork[wk] then
					seenWork[wk] = true
					outside[#outside + 1] = w
					if not w.chain then work = work + 1 end
				end
			end
			local carried = {}
			for i, pq in ipairs(plan.carried) do carried[i] = ns.Quoted(pq.title) or "" end
			if #carried > 0 then note(format(L["%s: %s"], name, format(L["In your log already: %s"], table.concat(carried, ", ")))) end
			local watched = {}
			for _, w in ipairs(plan.waiting) do
				note(format(L["%s: %s"], name, format(L["Comes back at level %d: %s"], w.level, ns.Quoted(w.quest.title) or "")), true)
				watched[#watched + 1] = { id = w.quest.id, title = w.quest.title, level = w.level }
			end
			Dungeons.watch[key] = watched
			for _, w in ipairs(plan.standing) do note(format(L["%s: %s"], name, Dungeons.StandingLine(w)), true) end
			local skipped = {}
			for i, s in ipairs(plan.skipped or {}) do skipped[i] = ns.Quoted(s.quest.title) or "" end
			if #skipped > 0 then note(format(L["%s: %s"], name, format(L["Left out because you skipped them: %s"], table.concat(skipped, ", ")))) end
		end
		for _, a in ipairs(Dungeons.Attunements(key, side)) do
			if not Dungeons.AttunementState(a).done then
				local what = a.item and a.item.name or a.name
				if a.kind == "key" or a.kind == "attunement" then
					note(format(L["%s needs %s: its page has a guide to it."], name, what), true)
				elseif a.kind == "item" and a.note then
					note(format(L["%s: %s"], what, L[a.note]))
				end
			end
		end
	end
	if #merged.take == 0 and #merged.fetch == 0 and work == 0 then return nil, "nothing" end
	local kept = table.concat(keys, ",")
	local steps, pre = route(kept, merged, outside, true)
	Dungeons.PruneOrders("dungeonPickups", MULTI, kept)
	if #steps == 0 then return nil, "nothing" end
	local last = steps[#steps]
	for _, g in ipairs(tail) do last.goals[#last.goals + 1] = g end
	last.goals[#last.goals + 1] = { t = "note", text = L["After the runs: Hand in their quests from the Dungeons window, where they stay chosen."] }
	-- The first goal: the prerequisites and their time, as the pick-up guide's, and the estimated log use.
	local first = steps[1] and steps[1].goals and steps[1].goals[1]
	if first then
		-- The dungeons it is for, by name: its title and tab say only how many.
		local head = { format(L["Dungeons: %s."], table.concat(names, ", ")) }
		head[#head + 1] = Dungeons.PickupLogEstimate(steps)
		if pre.n > 0 then head[#head + 1] = format(L["Prerequisite quests first, about %s."], Dungeons.PrereqTime(pre.seconds)) end
		if #head > 0 then
			local text = table.concat(head, " ")
			first.note = first.note and (text .. " " .. first.note) or text
		end
	end
	-- "3 dungeons: pick up the quests": never read as one dungeon's own guide (its tab shows the start only).
	return { title = format(L["%s: pick up the quests"], format(L["%d dungeons"], #names)), steps = steps, dungeons = keys }
end

-- keys (a list, the hub's order) -> guideId | nil, reason: the several dungeons' pick-up guide, built, registered
-- and opened in a new tab; one key is that dungeon's own pick-up guide (Dungeons.PickUp).
function Dungeons.PickUpAll(keys)
	if not Dungeons.IsEnabled() then return nil, "off" end
	local Lk = LK()
	if not (Lk and Lk.Guide) then return nil, "missing" end
	local list = Dungeons.PickupKeys(keys)
	if #list == 0 then return nil, "unknown" end
	if #list == 1 then return Dungeons.PickUp(list[1]) end
	return Lk.Guide(MULTI, table.concat(list, ","))
end

---------------------------------------------------------------------------
-- The waiting quests at their level
---------------------------------------------------------------------------

-- [key] = { { id, title, level, told } }: the open pick-up guides' waiting
-- quests (PickupGuide fills it; a rebuild after /reload too).
Dungeons.watch = {}
local PINS = "dungeonPickupLater"
local marked = {} -- quest id -> pin

-- The keys of the pick-up guide in the active tab (one, or several dungeons' guide's), or nil.
local function openKeys()
	local E = ns.Engine
	local g = E and E.GetGuide and E.GetGuide()
	local id = g and g.id
	if type(id) ~= "string" then return nil end
	local one = id:match("^lookup/" .. KIND .. "/(.+)$")
	if one then return { one } end
	local several = id:match("^lookup/" .. MULTI .. "/(.+)$")
	return several and Dungeons.PickupKeys(several) or nil
end

local function showPins()
	local P = ns.Pins
	if not (P and P.SetLayer) then return end
	local pins = {}
	for id, pin in pairs(marked) do
		if inLog(id) or done(id) then marked[id] = nil else pins[#pins + 1] = pin end
	end
	if #pins > 0 then P.SetLayer(PINS, pins, { world = true, minimap = true }) else P.ClearLayer(PINS) end
end

function Dungeons.LevelReached(level)
	local keys = openKeys()
	if type(level) ~= "number" or not keys then return end
	local Theme, changed = ns.Theme, false
	for _, key in ipairs(keys) do
		for _, w in ipairs(Dungeons.watch[key] or {}) do
			if not w.told and w.level <= level and not done(w.id) and not inLog(w.id) then
				w.told = true
				ns.Notice(format(L["Level %d: you can take %s now. Its giver is marked on your map; pick up the quests again to add it to the guide."], level, ns.Quoted(w.title) or ""))
				local pt = Dungeons.GiverTarget(key, w.id)
				if pt and located(pt) then
					local r, g, b = 1, 0.82, 0
					if Theme and Theme.Accent then r, g, b = Theme.Accent() end
					marked[w.id] = { map = pt.map, x = pt.x, y = pt.y, f = pt.f == "e" and "e" or nil, icon = "map:quest-available", size = 22,
						color = { r, g, b, 1 }, ring = { r, g, b, 1 }, tooltip = w.title }
					changed = true
				end
			end
		end
	end
	if changed then showPins() end
end

ns.RegisterEvent("PLAYER_LEVEL_UP", function(_, level) Dungeons.LevelReached(level) end)
ns.RegisterEvent("QUEST_ACCEPTED", function() if next(marked) then showPins() end end)
ns.On("GUIDE_CHANGED", function()
	if next(marked) and not openKeys() then
		marked = {}
		showPins()
	end
end)

-- The pickup kind builds only while Dungeons is on.
if ns.Lookup and ns.Lookup.RegisterPlanner then
	ns.Lookup.RegisterPlanner(KIND, function(key)
		if not Dungeons.IsEnabled() then return nil, "off" end
		local ok, reason = Dungeons.Load()
		if not ok then return nil, reason end
		return Dungeons.PickupGuide(key)
	end)
	-- Several dungeons' pick-up guide (Dungeons.PickupsGuide): id "<key>,<key>,...".
	ns.Lookup.RegisterPlanner(MULTI, function(id)
		if not Dungeons.IsEnabled() then return nil, "off" end
		local ok, reason = Dungeons.Load()
		if not ok then return nil, reason end
		return Dungeons.PickupsGuide(id)
	end)
end

---------------------------------------------------------------------------
-- One quest's giver
---------------------------------------------------------------------------

local function dropTarget(drop)
	if drop.dropBlocked then return nil, nil, nil, true end
	local first
	for _, step in ipairs(drop.dropSteps or {}) do
		if #step.goals > 1 or not inLog(step.goals[1].quest) then first = step; break end
	end
	if not first then return drop, false end
	local goal = first.goals[1]
	local turnIn = goal.quest and inLog(goal.quest)
	if turnIn then goal = first.goals[#first.goals] end
	if not located(goal) then return nil end
	return { kind = goal.npc and "npc" or "object", id = goal.npc or goal.object,
		name = goal.npcName or goal.objName, map = goal.map, x = goal.x, y = goal.y, f = goal.f }, turnIn, first.title
end

-- A quest of the chain -> where to go for it, turnIn: its turn-in when it is
-- in the log, else its giver (Dungeons.Giver for a page quest; an item that
-- starts it where the page places one, else where it drops outside).
local function chainPoint(key, id, rec, from)
	local Lk = LK()
	local cq = Dungeons.Quest(key, id)
	if inLog(id) then
		local e = rec and endPoint(Lk.QuestEnd(rec["end"], from))
		if e then return e, true end
		if cq and located(cq.finish) then return cq.finish, true end
		return nil
	end
	local pageStart
	if cq then
		local g = Dungeons.Giver(cq, from, rec)
		if g then return g, false end
		local s = cq.start
		if located(s) and not s.inside and (s.kind == "item" or cq.startItem) then pageStart = s end
	end
	local d = (cq or rec) and Dungeons.DropPoint(key, cq or rec, from, rec)
	if d then
		local pt, turnIn, required, blocked = dropTarget(d)
		-- A page's item location is usable only after any drop prerequisite.
		if pt == d and pageStart then return pageStart, false end
		return pt, turnIn, required, blocked
	end
	if pageStart then return pageStart, false end
	local e = rec and Lk.QuestEnd(rec.start, from)
	return e and not e.hostile and endPoint(e) or nil, false
end

-- The fifth result marks an unavailable drop prerequisite. Callers must not
-- replace that missing target with the quest's own giver or item location.
function Dungeons.GiverTarget(key, questId)
	local pq = Dungeons.Quest(key, questId)
	if not pq then return nil end
	if not (done(questId) or inLog(questId)) then
		local Lk, C = LK(), ns.Codex
		local rec = Lk and Lk.QuestChain and C and C.Quest(questId)
		if rec then
			local first = Lk.QuestChain(questId, Lk.PlayerInfo())[1]
			if first and first.id ~= questId then
				local pt, turnIn, required, blocked = chainPoint(key, first.id, first, ns.PlayerPoint())
				if blocked then return nil, nil, nil, nil, true end
				if pt then return pt, pt.name, required or first.title, turnIn end
			end
		else
			for _, cid in ipairs(pq.chain or {}) do
				if not done(cid) then
					local cq = Dungeons.Quest(key, cid)
					local pt, turnIn, required, blocked = chainPoint(key, cid, nil, nil)
					if blocked then return nil, nil, nil, nil, true end
					if pt then return pt, pt.name, required or (cq and cq.title), turnIn end
					break
				end
			end
		end
	end
	local g = Dungeons.Giver(pq, ns.PlayerPoint())
	if g then return g, g.name end
	local d = Dungeons.DropPoint(key, pq, ns.PlayerPoint())
	if d then
		local pt, turnIn, required, blocked = dropTarget(d)
		return pt, pt and pt.name, required, turnIn, blocked
	end
	local s = pq.start
	if located(s) and (s.inside or s.kind == "item" or pq.startItem) then return s, s.name end
	return nil
end

---------------------------------------------------------------------------
-- Pick-up plans a few travel estimates at a time
---------------------------------------------------------------------------

-- A pick-up plan prices its quests' givers and enders from where the player
-- stands (Dungeons.PickupPlan -> ns.TravelCost -> Nav.EstimateTravel): each
-- answer Nav's cache lacks is a whole route plan (about 2.5 ms and 120 KB in
-- the harness). Blackrock Depths' plan at 58 asks 118 of them: 14 MB and
-- 290 ms in one frame. So a caller that may wait (the heads-up's checks,
-- UI/DungeonToast.lua; While you're here's dungeon quests, Dungeons/Nearby.lua)
-- makes at most `budget` new estimates a frame and keeps every answer it got
-- (`kept`) until it is done: an estimate it may not make now answers nil and
-- goes on a queue (whole false: the caller throws that result away), the next
-- frames make the queued ones (PlanQueued), and fn runs again on the answers
-- kept, until a run needs none. A pickup plan made without a refused estimate
-- is kept too.
local function pointKey(p)
	if p == nil then return "player" end
	return format("%s:%s:%s:%s:%s", tostring(p.map), tostring(p.x), tostring(p.y), tostring(p.f), tostring(p.z))
end

-- kept.costs: estimate key -> seconds or false; kept.offer, kept.all: dungeon key -> { plan, why }.
function Dungeons.Kept()
	return { costs = {}, queue = {}, queued = {}, offer = {}, all = {} }
end

function Dungeons.WithKept(kept, budget, fn, ...)
	local real, realPlan = ns.TravelCost, Dungeons.PickupPlan
	local Nav = ns.Nav
	local planned, refused = 0, 0
	ns.TravelCost = function(from, to, coarse)
		local key = pointKey(from) .. ">" .. pointKey(to) .. (coarse and ":c" or "")
		local v = kept.costs[key]
		if v ~= nil then return v or nil end
		if budget and not Nav.EstimateKnown(from, to) then
			if planned >= budget then
				refused = refused + 1
				if not kept.queued[key] then
					kept.queued[key] = true
					kept.queue[#kept.queue + 1] = { key, from, to, coarse }
				end
				return nil
			end
			planned = planned + 1
		end
		v = real(from, to, coarse)
		kept.costs[key] = v or false
		return v
	end
	Dungeons.PickupPlan = function(key, offer)
		local byKey = offer and kept.offer or kept.all
		local hit = byKey[key]
		if hit then return hit[1], hit[2] end
		local before = refused
		local plan, why = realPlan(key, offer)
		if refused == before then byKey[key] = { plan, why } end
		return plan, why
	end
	local ok, out = pcall(fn, ...)
	ns.TravelCost, Dungeons.PickupPlan = real, realPlan
	if not ok then error(out, 0) end
	return out, refused == 0
end

function Dungeons.PlanQueued(kept, n)
	local q, real = kept.queue, ns.TravelCost
	for _ = 1, n do
		local e = table.remove(q, 1)
		if not e then break end
		local v = real(e[2], e[3], e[4])
		kept.costs[e[1]] = v or false
	end
end

-- Whether Nav can say which estimates it holds (Dungeons.WithKept's budget needs it).
function Dungeons.CanBudget()
	local Nav = ns.Nav
	return Nav and Nav.EstimateKnown and Nav.EstimateTravel and ns.TravelCost and true or false
end
