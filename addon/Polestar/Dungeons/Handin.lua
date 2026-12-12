-- Polestar.Dungeons, handing in a dungeon's quests after the run: the page's
-- quests in the log, each routed to where it is turned in once its
-- objectives are done, and the follow-ups those turn-ins open, taken from the
-- same NPC or one close by. The guide is a Lookup planner kind ("handin",
-- Lookup/Guide.lua): registered as "lookup/handin/<key>", opened in a new tab
-- (in the place of the dungeon's pick-up guide once that one is finished or
-- at its last step), rebuilt after /reload.
--
--   Dungeons.HandinPlan(key) -> plan | nil, reason
--       plan = { dungeon, hand = { { quest, rec, ender, talks, direct } }, unfinished = { quest, ... },
--         inside = { quest, ... }, unplaced = { quest, ... }, errands = { { quest, rec } } }
--       the page's quests in the log: hand (objectives done, or only talks
--       or placed events left, turned in outside at `ender`, a point { kind,
--       id, name, map, x, y, f }: Dungeons.Ender, the page's own place when
--       it is the character's side's, else the Codex's ender of that side
--       nearest the player; talks: nil, or the open quest-log lines when each
--       is a talk objective at an NPC outside this character may speak to
--       (The Glowing Shard's Sputtervalve in Ratchet before Falla Sagewind,
--       #1326) or an event the Codex places on the continent of the quest's
--       turn-in (Rot and Regret's Woodwyrd extinguished, #3084: kind "event"),
--       each a point with its line `oi`), unfinished (other objectives
--       still open), inside (done, turned in inside the dungeon), unplaced
--       (done, nowhere known). A page quest handed in at one talk and never
--       in the log (`direct`: Pozzik's Indurium Ore, #2241) is in `hand`
--       with `direct` once the bags hold every item it asks and its giver
--       would take it (Lookup.QuestBlock, Dungeons.PreDone), turned in
--       outside; its turn-in goal is `direct`. errands: those of `unfinished`
--       done outside that are the next part of a chain of the page's quests
--       (an earlier part done) and whose objectives are all errand items
--       (below); HandinGuide places each as HandinFollowUps' `errand`, then
--       its ender (one it cannot place stays a note). No follow-up search and
--       no placing: the Dungeons page asks for the plan on every render.
--   Dungeons.HandinFollowUps(plan) -> { { rec, giver, after = { questId, ... }, ender, errand, direct, detour, turnin } }
--       the quests the `hand` quests open, then those the follow-ups handed
--       in on the way open, and so on (Codex.FollowUps: every `pre`
--       done or handed in here, and one of `preAny` when it has any) that
--       this character can take (Lookup.QuestBlock: faction, race, class,
--       level), not done or in the log, from a giver (NPC or object) that is
--       the one a quest of `after` is turned in to or within NEAR seconds of
--       it (ns.TravelCost); ender: where one among them is turned in when
--       nothing is left to do once it is taken (no objectives: Earthen Echo,
--       #1748; only items the bags hold: Prehistoric Prism, #1817), or once
--       its errand is done, this character's side's; errand: for one of this
--       dungeon's own page quests done outside it, the collect goals of its
--       objectives when every one is an errand item, one to be had out in the
--       world: no instance's NPC or object gives it, and an NPC or object
--       spawned outside does at least ERRAND_CHANCE percent of the time
--       (placed at its nearest spawn), or a vendor of the character's side
--       sells it (the nearest): Unending Torment's Toxic Skullcap, Blisterweed
--       and Essence of Agony, #2173; or, for any follow-up, its talks and
--       placed events (talksLeft: Eitrigg's Wisdom's council with Eitrigg).
--       In objective order, each placed from the one before it; nil when an
--       objective is anything else or has no place. direct: one handed in at
--       one talk, never in the log (the Codex's `direct`: Bloodpetal Sprouts
--       for Muigin, #2686), listed only with its ender, its errand placed
--       too though the page does not list it; it has no accept. ender and errand
--       only when they add no more than Dungeons.DETOUR seconds to the trip
--       (`detour`: from the giver through the errand to the ender, its first leg
--       the planner's way with a Hearthstone or class teleport, then on to the
--       place the trip goes next, less the way there straight; or, for one
--       follow-up, its way alone as the trip's last stop: the trip has no fixed
--       end). Uldaman's Horde trip takes Seeing What Happens at Nara Wildmane but
--       not to the Uldum Pedestal in Tanaris; Blackrock Spire's Horde trip leads
--       Eitrigg's Wisdom to Thrall when the hearth is bound in Orgrimmar.
--       turnin: for one only accepted, its ender when it is another NPC than its
--       giver (Eitrigg's Wisdom: Thrall, from Kargath without that hearth)
--   Dungeons.HandinGuide(key) -> def | nil, reason   -- "nothing" when no quest can be handed in
--       nor any unfinished one's work out in the world led: an unfinished quest turned in
--       outside whose open objectives are all work out in the world (Dungeons.WorkLeft, the
--       pick-up guide's goals, placed from the way in: Maraudon's Shadowshard Fragments) gets
--       that work as a step of its own, with the Codex's `how` as its note, then its turn-in,
--       as an errand; one with objectives or parts only an instance gives still open (The
--       Pariah's Instructions' fourth and fifth gems) is a note saying what is left inside;
--       any other (a herb, a crafted item, one turned in inside: The Love Potion) a note
--       naming what it still needs ("Still to do: 4 Gromsblood, ..."). A quest the Codex marks
--       `timed` (Mother's Milk: Ragged John milks the player only while Mother Smolderweb's
--       poison is on) with its placed event still open is led first, its `how` on the step.
--       A follow-up's accept whose objectives (or parts) only an instance gives says which
--       ("Next run: Emperor Dagran Thaurissan in Blackrock Depths."): it needs another run, and
--       its step's `nextRun` lists its chain (nextRun below) for the stop's choice to pick it up
--       for that run or leave the chain out (the "handin" guide kind's region "nextrun",
--       Core/KindDungeon.lua)
--   Dungeons.HandIn(key) -> guideId | nil, reason    -- builds, registers and opens it
--   Dungeons.HandinText(plan) -> text                -- why nothing can be handed in, one line
--   Dungeons.HandinStale(key, guide) -> bool         -- a quest the plan hands in now that no
--       turn-in of `guide` does; the hand-in guide in the active tab is rebuilt in its tab then
--       (on QUEST_ACCEPTED, QUEST_LOG_UPDATE and a tab change, half a second later)
--
-- Route: one stop per place a quest is turned in (every quest turned in
-- there, then the follow-ups that place gives once what they wait on is
-- turned in there), one per NPC a quest's talk line is at (before the
-- place it is turned in), one per other giver of follow-ups (after the
-- turn-ins they wait on), one per follow-up's errand (a step of its own,
-- titled with the quest, after the stop that gives it), and one per ender of
-- a follow-up handed in on the way (after its errand, else after the stop
-- that gives it; one handed in at one talk: after its errand and the
-- turn-ins it waits on, with no stop at its giver), in the order of Dungeons.OrderStops (the cheapest path
-- through them, by travel time) from where the player stands, inside the
-- dungeon from its entrance, where the run ends, with no fixed end (kept
-- per character as CharState().dungeonHandin[key]). Stops at the same NPC in a row are one step,
-- and a stop that only gives quests joins the step before it when within SAME_STOP yards of it and
-- its giver is that step's NPC or object or one by the same name (one character the data places
-- twice: Deliana in Ironforge, Mokvar in Orgrimmar).
-- The last step lists the quests not handed in as notes.

local ADDON, ns = ...
local L = ns.L
local Dungeons = ns.Dungeons

local type, ipairs, format, concat, sort = type, ipairs, string.format, table.concat, table.sort

local KIND = "handin"
-- Several dungeons' hand-in trip (Dungeons.HandinsGuide): "lookup/handins/<key>,<key>,...".
local MULTI = "handins"
Dungeons.HANDINS_KIND = MULTI
local NEAR = 60 -- seconds of travel from a turn-in to a follow-up's giver
local SAME_STOP = 60 -- yards: one stop's reach, the pick-up guide's (Dungeons/Pickup.lua)

local function LK() return ns.Lookup end

local function done(id) return ns.Compat.IsQuestCompleted(id) and true or false end
local function inLog(id) return ns.Compat.IsOnQuest(id) and true or false end

-- Yards between two points on one continent, else nil.
local function yards(a, b)
	local W = ns.Compat.MapToWorld
	local c1, x1, y1 = W(a.map, a.x, a.y, a.f)
	local c2, x2, y2 = W(b.map, b.x, b.y, b.f)
	if not (c1 and c2) or c1 ~= c2 then return nil end
	return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
end

-- Lookup.QuestEnd's { npc|object, name, spawn } -> a point.
local function endPoint(e)
	if not (e and e.spawn) then return nil end
	local s = e.spawn
	return { kind = e.npc and "npc" or "object", id = e.npc or e.object, name = e.name, map = s.map, x = s.x, y = s.y, f = s.f }
end

-- Where the route starts: where the player stands outside; inside an
-- instance (or where the client gives no position) the dungeon's entrance,
-- this character's side's, where the player comes out after the run. A
-- position inside is on the instance's own map, which no travel reaches: every
-- stop cost the same from there, and the City of Dalaran's Image of Archmage
-- Modera, at the door, came last (#3314). Without either the stops kept the
-- page's quest order (Fitz, 2026-11-15: the givers nearest the way out first).
local function startPoint(key)
	local here = not ns.Compat.IsInInstance() and ns.PlayerPoint()
	if here then return here end
	local map, x, y, f = Dungeons.Entrance(key)
	if map then return { map = map, x = x, y = y, f = f } end
	return nil
end

local function pointKey(p) return p.kind .. p.id end

local function continentOf(pt)
	return pt and pt.map and (ns.Compat.MapToWorld(pt.map, pt.x, pt.y, pt.f)) or nil
end

-- Its objectives done: the client says so, or the quest has none (a
-- delivery), which some clients never flag complete.
local function finished(id, rec)
	local C = ns.Compat
	if C.IsQuestReadyForTurnIn(id) then return true end
	return rec ~= nil and #(rec.objectives or {}) == 0 and C.GetQuestObjectives(id) == nil
end

-- Nothing left to do once quest record `rec` is taken: it has no objectives
-- (a delivery), or only items the bags hold enough of (Prehistoric Prism
-- asks for the Titan Relic that Lost Relic Carry was, #1817).
local function carried(rec)
	local C = ns.Compat
	for _, o in ipairs(rec.objectives or {}) do
		if not (o.type == "item" and o.id and C.GetItemCount(o.id) >= (o.count or 1)) then return false end
	end
	return true
end

-- Whether the character holds the standing quest record `rec` names (the
-- Codex's `r` field), true when it names none: Master Smith Burninate takes
-- Gaining Acceptance's Dark Iron Residue only from one Friendly with the
-- Thorium Brotherhood (#3914). As the pick-up guide's errands (Pickup.lua).
local function standingHeld(rec)
	if not (rec.repFaction and rec.repStanding) then return true end
	return (tonumber((ns.Compat.GetFactionStanding(rec.repFaction))) or 4) >= rec.repStanding
end

-- The client's quest-log lines of quest record `rec`'s objectives `objs`, as
-- { [oi] = line }: the line labelled with the objective's words (its text, or
-- its item's, NPC's or object's name in the client's language: Polestar.Names)
-- first, else the one at the objective's place when free, else the first free
-- one. The client need not list them in the Codex's order (#3703: Rot and
-- Regret's open "Woodwyrd extinguished" line read as its vial's, done, by
-- place alone, left the quest out of Maraudon's hand-in guide). extra: true
-- when a line no objective takes is open (the Codex does not know it).
local LINE_NAME = { item = "Item", kill = "Npc", talk = "Npc", object = "Object" }
local function linesOf(objs, lines)
	local bound = {}
	if not lines then return bound, false end
	local label, N = ns.Compat.ObjectiveLabel, ns.Names
	local taken = {}
	for oi, o in ipairs(objs) do
		local kind = LINE_NAME[o.type]
		local name = kind and o.id and N and N[kind] and N[kind](o.id) or nil
		for k = 1, #lines do
			local l = not taken[k] and label(lines[k].text) or ""
			if l ~= "" and (l == o.text or l == name) then
				bound[oi], taken[k] = lines[k], true
				break
			end
		end
	end
	for oi = 1, #objs do
		if not bound[oi] then
			local k = lines[oi] and not taken[oi] and oi or nil
			for j = 1, #lines do
				if k then break end
				if not taken[j] then k = j end
			end
			if k then bound[oi], taken[k] = lines[k], true end
		end
	end
	for k = 1, #lines do
		if not taken[k] and not lines[k].finished then return bound, true end
	end
	return bound, false
end

-- What unfinished quest `id` still needs, by name, for its note: Dungeons.
-- WorkLeft's goals, then its `other` (The Love Potion's Gromsblood, a herb;
-- The Gordok Ogre Suit's Bolt of Runecloth, made by tailors), each with what
-- its quest-log line has left ("4 Gromsblood"; without the line, the
-- objective's count); a part of an item made from parts by its name alone.
local function stillNeeded(id, rec, goals, other)
	local objs = rec.objectives or {}
	local bound = linesOf(objs, ns.Compat.GetQuestObjectives(id))
	local C = ns.Codex
	local function left(oi)
		local line = bound[oi]
		if line and line.numRequired then return math.max(line.numRequired - (line.numFulfilled or 0), 1) end
		return objs[oi] and objs[oi].count or 1
	end
	local byName = {}
	for oi, o in ipairs(objs) do
		local name = (o.type == "item" and o.id and C.Name and C.Name("item", o.id)) or o.text
		if name and not byName[name] then byName[name] = oi end
	end
	local COUNTED = { item = true, kill = true, object = true }
	local out, seen = {}, {}
	local function add(name, oi)
		if not name or name == "" or seen[name] then return end
		seen[name] = true
		-- An event or a talk is its line alone ("Explosives placed"), not "1 Explosives placed".
		local counted = oi and objs[oi] and COUNTED[objs[oi].type]
		out[#out + 1] = counted and format(L["%d %s"], left(oi), name) or name
	end
	for _, g in ipairs(goals) do add(g.itemName or g.target or g.npcName or g.objName, g.oi) end
	for _, name in ipairs(other) do add(name, byName[name]) end
	return out
end

-- The instance an NPC, object or item comes from (the Codex's instance key):
-- the NPC's or object's own, or that of an item's first source in one.
local function instanceOf(kind, id)
	local C = ns.Codex
	if kind == "item" then
		local it = C.Item(id)
		for _, src in ipairs(it and it.sources or {}) do
			local x = (src.npc and C.Npc(src.npc)) or (src.object and C.Object(src.object)) or nil
			local key = src.instance or (x and x.instance)
			if key then return key end
		end
		return nil
	end
	local x = (kind == "object" and C.Object(id)) or (kind ~= "object" and C.Npc(id)) or nil
	return x and x.instance
end

-- A follow-up the trip accepts whose objectives (or their parts) only an
-- instance gives (Dungeons.WorkLeft's `inside`: The Fate of the Kingdom's
-- Emperor Dagran Thaurissan after The Bearer of Bad News; Hearts of Zeal's
-- hearts in Scarlet Monastery), or whose ender has no place but inside one
-- (Necklace Recovery, Take 2's Remains of a Paladin in Uldaman): what, and
-- in which instance, another run ("Next run: Emperor Dagran Thaurissan in
-- Blackrock Depths."), and those instances' keys in the same order; else nil.
local function runNote(rec, here)
	local _, inside = Dungeons.WorkLeft(rec, here)
	local C, of = ns.Codex, {}
	local KIND = { kill = "npc", talk = "npc", object = "object", item = "item" }
	for _, o in ipairs(rec.objectives or {}) do
		local kind = KIND[o.type]
		if kind and o.id then
			local name = (o.type == "item" and C.Name and C.Name("item", o.id)) or o.text
			if name then of[name] = of[name] or { kind, o.id } end
			for _, part in ipairs(type(o.madeFrom) == "table" and o.madeFrom or {}) do
				local pn = C.Name and C.Name("item", part)
				if pn then of[pn] = of[pn] or { "item", part } end
			end
		end
	end
	local by, order, keys = {}, {}, {}
	local function put(key, name)
		local d = key and Dungeons.Get(key)
		local where = d and d.name or key
		if not where then return end
		if not by[where] then
			by[where] = {}
			order[#order + 1] = where
			keys[#keys + 1] = key
		end
		for _, n in ipairs(by[where]) do if n == name then return end end
		by[where][#by[where] + 1] = name
	end
	for _, name in ipairs(inside) do
		local src = of[name]
		put(src and instanceOf(src[1], src[2]), name)
	end
	-- Its ender placed nowhere outside, inside an instance.
	local ends = rec["end"]
	local e = type(ends) == "table" and LK().QuestEnd(ends, here)
	if type(ends) == "table" and not (e and e.spawn) then
		for _, kind in ipairs({ "npc", "object" }) do
			for _, id in ipairs(ends[kind] or {}) do
				local key = instanceOf(kind, id)
				if key then put(key, (C.Name and C.Name(kind, id)) or tostring(id)) end
			end
		end
	end
	local lines = {}
	for i, where in ipairs(order) do lines[i] = format(L["Next run: %s in %s."], concat(by[where], ", "), where) end
	if #lines == 0 then return nil end
	return concat(lines, " "), keys
end

-- A follow-up the trip accepts but whose turn-in it does not take (HandinFollowUps'
-- `turnin`: over the detour, or across the sea: Eitrigg's Wisdom, taken from
-- Warlord Goretooth in Kargath for Thrall in Orgrimmar): where it is handed
-- in, the accept's row naming the quest ("Hand it in to Thrall, Orgrimmar."), then what of the
-- quests it leads to that this character can take is inside where (runNote:
-- "Next run: Head of Rend Blackhand in Blackrock Spire."), else what they are
-- ("Leads to “…”."); else nil.
local function farNote(f, here)
	local t = f.turnin
	if not t then return nil end
	local Lk, C = LK(), ns.Codex
	local zone = ns.Compat.MapName(t.map)
	local who = zone and format(L["%s, %s"], t.name or "", zone) or t.name or ""
	local parts = { format(L["Hand it in to %s."], who) }
	local p, titles, runs = Lk.PlayerInfo(), {}, {}
	for _, n in ipairs(C.FollowUps and C.FollowUps(f.rec.id) or {}) do
		if not (done(n.id) or inLog(n.id) or Lk.QuestBlock(n, p)) then
			titles[#titles + 1] = ns.Quoted(n.title) or ""
			runs[#runs + 1] = runNote(n, here)
		end
	end
	if #titles > 0 and #runs == 0 then parts[#parts + 1] = format(L["Leads to %s."], concat(titles, ", ")) end
	for _, r in ipairs(runs) do parts[#parts + 1] = r end
	return concat(parts, " ")
end

-- The talks left before quest `id` can be handed in: its open quest-log
-- lines when each is a talk objective of the Codex quest at an NPC with a
-- place this character may speak to (Lookup.QuestEnd), or an event the Codex
-- places on the continent of the quest's turn-in (#3084: Rot and Regret's
-- "Woodwyrd extinguished" in Shen'dralas, after Maraudon gave the vial), as
-- points with the line's `oi` (an event's: kind "event", its text as the
-- name, and the Codex's `useItem`, the item it is done with: the Vial of
-- Earth Song Water on Woodwyrd, #4377); nil when a line is anything else (a
-- kill, an item, an unplaced event, one the Codex does not know) or none is
-- open. The client's lines decide which are open (each read as linesOf
-- binds it to its objective); without them, every line of the Codex quest
-- is.
local function talksLeft(id, rec, from, p)
	local objs = rec and rec.objectives
	if type(objs) ~= "table" or #objs == 0 then return nil end
	local lines = ns.Compat.GetQuestObjectives(id)
	local bound, extra = linesOf(objs, lines)
	if extra then return nil end
	local Lk, out = LK(), {}
	local endC
	for oi = 1, #objs do
		local line = bound[oi]
		if not (line and line.finished) then
			local o = objs[oi]
			if o and o.type == "talk" and o.id then
				local e = Lk.QuestEnd({ npc = { o.id } }, from, p)
				local at = e and not e.hostile and endPoint(e)
				if not at then return nil end
				at.oi = oi
				out[#out + 1] = at
			elseif o and not o.id and o.map and o.x and o.y then
				if endC == nil then
					local e = rec["end"] and Lk.QuestEnd(rec["end"], from, p)
					endC = continentOf(endPoint(e)) or false
				end
				if not endC or continentOf(o) ~= endC then return nil end
				local use = type(o.useItem) == "number" and o.useItem > 0 and o.useItem or nil
				out[#out + 1] = { kind = "event", id = id * 100 + oi, name = o.text or rec.title, map = o.map, x = o.x, y = o.y, f = o.f, oi = oi, event = true,
					useItem = use }
			else
				return nil
			end
		end
	end
	return #out > 0 and out or nil
end

local function titleOf(pq, rec) return pq.title or (rec and rec.title) or "" end

-- A placed event's goal (talksLeft), read by its quest-log line: a use of the
-- item it is done with when the Codex names one (#4377: the Vial of Earth Song
-- Water on Woodwyrd, as Lookup.QuestStep's placed events, #4270), else a
-- kill-like line at its place.
local function eventGoal(at, quest, title)
	local use = at.useItem
	local C = ns.Codex
	local itemName = use and ((C.Name and C.Name("item", use)) or (L["Item"] .. " " .. use)) or nil
	return { t = use and "use" or "kill", item = use, itemName = itemName, logLine = true, target = at.name, quest = quest, title = title,
		count = 1, map = at.map, x = at.x, y = at.y, f = at.f == "e" and "e" or nil }
end

-- An errand's item sources (#2173): a vendor, or an NPC that drops it or an
-- object it lies in, spawned outside any instance, that gives it at least
-- ERRAND_CHANCE percent of the time (or of no known chance: an object to
-- pick). An item any instance's NPC or object gives is the run's, never an
-- errand's; so is one only rare chests or drops give (Silver Bars).
local ERRAND_CHANCE = 25

-- source -> record, kind ("npc" | "object"), "inside" | "world" | nil
local function sourceOf(src)
	local C = ns.Codex
	local r, k
	if src.type == "drop" and src.npc then
		r, k = C.Npc(src.npc), "npc"
	elseif src.type == "object" and src.object then
		r, k = C.Object(src.object), "object"
	end
	if not r then return nil end
	if src.instance or r.instance then return r, k, "inside" end
	local ok = type(r.spawns) == "table" and #r.spawns > 0 and (src.chance == nil or src.chance >= ERRAND_CHANCE)
	return r, k, ok and "world" or nil
end

-- Whether `item` can be had for an errand, placing nothing (cheap).
local function errandItem(item)
	if not item then return false end
	local ok = false
	for _, src in ipairs(item.sources or {}) do
		local _, _, where = sourceOf(src)
		if where == "inside" then return false end
		ok = ok or where == "world" or (src.type == "vendor" and src.npc ~= nil)
	end
	return ok
end

-- Where errand item `item` is had, from `at`: the nearest spawn of its best
-- source out in the world, else the nearest vendor of the character's side
-- who sells it. -> spot, source record, source kind, sold (a vendor) | nil
local function itemSource(item, at, p)
	local C, Lk = ns.Codex, LK()
	if not errandItem(item) then return nil end
	local spot, chance, rec, kind
	for _, src in ipairs(item.sources or {}) do
		local r, k, where = sourceOf(src)
		if where == "world" then
			local c = src.chance or 100
			if not spot or c > chance then
				spot, chance, rec, kind = Lk.Nearest(r.spawns, at), c, r, k
			end
		end
	end
	if spot then return spot, rec, kind end
	local sellers = {}
	for _, src in ipairs(item.sources or {}) do
		if src.type == "vendor" and src.npc then sellers[#sellers + 1] = src.npc end
	end
	local e = #sellers > 0 and Lk.QuestEnd({ npc = sellers }, at, p) or nil
	if not (e and e.spawn and not e.hostile) then return nil end
	return e.spawn, C.Npc(e.npc), "npc", true
end

-- Whether page quest record `rec` can be an errand (errandGoals) for a
-- quest in the log, placing nothing (the Dungeons page asks for the plan on
-- every render): done outside the dungeon, the next part of a chain of its
-- page quests (a `pre` or `preAny` of it on the page and done: a quest the
-- character took before the run is the run's), every objective an errand
-- item.
local function errandable(key, rec)
	local pq = rec and Dungeons.Quest(key, rec.id)
	if not pq or pq.inside or (pq.finish and pq.finish.inside) then return false end
	local after = false
	for _, list in ipairs({ rec.pre or {}, rec.preAny or {} }) do
		for _, id in ipairs(list) do after = after or (Dungeons.Quest(key, id) ~= nil and done(id)) end
	end
	local objs = rec.objectives or {}
	if not after or #objs == 0 then return false end
	local C = ns.Codex
	for _, o in ipairs(objs) do
		if not (o.type == "item" and o.id and errandItem(C.Item(o.id))) then return false end
	end
	return true
end

-- A follow-up's errand (HandinFollowUps' `errand`): one collect goal per
-- objective, each saying where the item comes from ("Collect Toxic Skullcap
-- from Tawny Grisette"), or nil. For one of the page's quests, or, with
-- `direct`, a follow-up handed in at one talk that the page does not list
-- (Bloodpetal Sprouts, #2686).
local function errandGoals(key, rec, from, p, direct)
	local pq = Dungeons.Quest(key, rec.id)
	if not (pq or direct) or (pq and (pq.inside or (pq.finish and pq.finish.inside))) then return nil end
	local objs = rec.objectives or {}
	if #objs == 0 then return nil end
	local C = ns.Codex
	local goals, at = {}, from
	for oi, o in ipairs(objs) do
		local item = o.type == "item" and o.id and C.Item(o.id)
		local spot, src, kind, sold
		if item then spot, src, kind, sold = itemSource(item, at, p) end
		if not spot then return nil end
		-- A direct one's items are counted in the bags: its quest never enters the log.
		local goal = { t = "collect", quest = not direct and rec.id or nil, oi = not direct and oi or nil, title = rec.title, item = o.id,
			itemName = item.name or o.text, count = o.count or 1, map = spot.map, x = spot.x, y = spot.y, f = spot.f == "e" and "e" or nil }
		-- An object with the item's own name is the item lying there (#4929):
		-- `from` is the item's name, which Engine's goalText leaves out, as in
		-- a compiled guide. Compared in English, as Lookup/Guide.lua's itemFrom
		-- does: the item reads in the client's language, an object no names
		-- pack has stays English. Its id and kind stay.
		local english = kind == "object" and src and goal.itemName and C.EnglishName and C.EnglishName("object", src.id)
		local itself = english and english == C.EnglishName("item", o.id)
		if src and src.name then
			goal.from, goal.fromId, goal.fromKind = itself and goal.itemName or src.name, src.id, kind
			-- A seller (one of the character's side, Lookup.QuestEnd) is no kill.
			local fac = src.faction
			if fac == "A" or fac == "H" or fac == "AH" then
				goal.fromFaction = fac
			elseif sold then
				goal.fromFaction = "AH"
			end
		end
		-- A source with several places, a walker's circuit among them (#3744: Tawny Grisette's 24 on the Undercity's ring).
		if src and src.spawns and LK().SpawnSpots then LK().SpawnSpots(goal, src.spawns) end
		goals[#goals + 1] = goal
		at = spot
	end
	return goals
end

function Dungeons.HandinPlan(key)
	local d = Dungeons.Get(key)
	if not d then return nil, "unknown" end
	local Lk, C = LK(), ns.Codex
	if not (Lk and Lk.QuestEnd and C) then return nil, "missing" end
	local from = startPoint(key)
	local p = Lk.PlayerInfo()
	local plan = { dungeon = d, hand = {}, unfinished = {}, inside = {}, unplaced = {}, errands = {} }
	for _, pq in ipairs(Dungeons.Quests(key)) do
		if inLog(pq.id) and not done(pq.id) then
			local rec = C.Quest(pq.id)
			local ready = finished(pq.id, rec)
			local talks = not ready and talksLeft(pq.id, rec, from, p) or nil
			if not (ready or talks) then
				plan.unfinished[#plan.unfinished + 1] = pq
				-- One whose objectives are items to be had out in the world
				-- (Unending Torment's in the Undercity, #2173): HandinGuide
				-- leads its errand, then its turn-in.
				if errandable(key, rec) then plan.errands[#plan.errands + 1] = { quest = pq, rec = rec } end
			elseif pq.finish and pq.finish.inside then
				plan.inside[#plan.inside + 1] = pq
			else
				local ender = Dungeons.Ender(pq, from, rec)
				if ender then
					plan.hand[#plan.hand + 1] = { quest = pq, rec = rec, ender = ender, talks = talks }
				else
					plan.unplaced[#plan.unplaced + 1] = pq
				end
			end
		elseif pq.direct and not (pq.finish and pq.finish.inside) then
			-- One handed in at one talk and never in the log (the page's
			-- `direct`: Pozzik's Indurium Ore, #2241), once the bags hold
			-- every item it asks and its giver would take it (Lookup's
			-- QuestBlock, the standing it names, its prerequisites done):
			-- handed in at its ender.
			local rec = C.Quest(pq.id)
			if rec and #(rec.objectives or {}) > 0 and carried(rec) and not Lk.QuestBlock(rec, p) and standingHeld(rec)
				and Dungeons.PreDone(rec) then
				local ender = Dungeons.Ender(pq, from, rec)
				if ender then plan.hand[#plan.hand + 1] = { quest = pq, rec = rec, ender = ender, direct = true } end
			end
		end
	end
	return plan
end

function Dungeons.HandinFollowUps(plan)
	local Lk, C = LK(), ns.Codex
	local out = {}
	if not (Lk and C and C.FollowUps and #plan.hand > 0) then return out end
	local p = Lk.PlayerInfo()
	local handed = {}
	for _, h in ipairs(plan.hand) do handed[h.quest.id] = h end
	local function behind(id) return done(id) or handed[id] ~= nil end
	local seen = {}
	-- The places the trip goes anyway (its turn-ins, talk lines and errands,
	-- then each follow-up's turn-in it takes on), for a follow-up's detour.
	local places = {}
	for _, h in ipairs(plan.hand) do
		places[#places + 1] = h.ender
		for _, t in ipairs(h.talks or {}) do places[#places + 1] = t end
	end
	for _, x in ipairs(plan.errands or {}) do
		for _, g in ipairs(x.errand or {}) do places[#places + 1] = g end
		if x.ender then places[#places + 1] = x.ender end
	end
	-- What a follow-up's turn-in (its errand, then its ender) adds to the trip,
	-- in seconds, from its giver: on to the place the trip goes next, less
	-- the way there straight (the pick-up guide's breadcrumb rule,
	-- Dungeons.DETOUR); nil when travel is not known. Its first leg, off the
	-- trip, goes the planner's way from there, a Hearthstone or class teleport
	-- the player has included (Nav.EstimateTravel's `later`: Eitrigg's Wisdom
	-- from Kargath to Thrall with the hearth bound in Orgrimmar); the rest as
	-- the trip goes.
	local Nav = ns.Nav
	local function away(a, b)
		local t = Lk.Travel(a, b)
		local est = Nav and Nav.EstimateTravel
		if est then
			local with, without = est(a, b, false, false, nil, true), est(a, b, false, true)
			if with and without and with < without then t = t and math.min(t, with) or with end
		end
		return t
	end
	-- -> the seconds it adds going on with the trip after it, and those of its way alone, as the trip's
	-- last stop (the trip has no fixed end: once, for one follow-up, `endTaken`).
	local function detour(giver, errand, ender)
		local T = Lk.Travel
		local leg, at = 0, giver
		for i, g in ipairs(errand or {}) do
			local t = (i == 1 and away or T)(at, g)
			if not t then return nil end
			leg, at = leg + t, g
		end
		local t = (at == giver and away or T)(at, ender)
		if not t then return nil end
		leg = leg + t
		local best = T(ender, giver)
		for _, b in ipairs(places) do
			local back, straight = T(ender, b), T(giver, b)
			if back and straight and (not best or back - straight < best) then best = back - straight end
		end
		return best and math.max(0, leg + best) or nil, leg
	end
	local endTaken = false
	-- The quests handed in on the route whose follow-ups are looked for: the
	-- plan's, then each follow-up handed in on the way too (its `ender` set),
	-- whose own follow-ups are offered at the same rules (Ragefire Chasm: the
	-- one Neeru Fireblade gives once the quest Thrall sends to him is handed
	-- in; the Ruins of Lordaeron's Unending Torment after the Abomination).
	local sources = {}
	for _, h in ipairs(plan.hand) do sources[#sources + 1] = { id = h.quest.id, ender = h.ender } end
	local at = 0
	while at < #sources do
		at = at + 1
		local h = sources[at]
		for _, f in ipairs(C.FollowUps(h.id)) do
			if not seen[f.id] then
				seen[f.id] = true
				local open = not (done(f.id) or inLog(f.id) or Lk.QuestBlock(f, p))
				local after = {}
				for _, id in ipairs(f.pre or {}) do
					open = open and behind(id)
					if handed[id] then after[#after + 1] = id end
				end
				local any = f.preAny or {}
				if #any > 0 then
					local one = false
					for _, id in ipairs(any) do
						one = one or behind(id)
						if handed[id] then after[#after + 1] = id end
					end
					open = open and one
				end
				local giver = open and endPoint(Lk.QuestEnd(f.start, h.ender)) or nil
				local near = false
				if giver then
					for _, id in ipairs(after) do
						local e = handed[id].ender
						local t = pointKey(e) ~= pointKey(giver) and Lk.Travel(e, giver) or 0
						near = near or (t ~= nil and t <= NEAR)
					end
				end
				if near then
					-- Handed in on the same route when nothing is left to do
					-- once it is taken (Earthen Echo, from Bashana to Muln
					-- Earthfury, #1748; Prehistoric Prism, the Titan Relic from
					-- Prospector Whelgar to High Explorer Magellas, #1817), or
					-- once its errand out in the world is done (Unending
					-- Torment's three Undercity items, #2173), or its talks and
					-- placed events (talksLeft: Eitrigg's Wisdom's council with
					-- Eitrigg in Orgrimmar), wherever they are, when that adds
					-- no more than a breadcrumb may (below).
					local errand = not carried(f) and errandGoals(plan.dungeon.key, f, giver, p, f.direct) or nil
					if not (errand or carried(f) or f.direct) then
						local talks = talksLeft(f.id, f, giver, p)
						if talks then
							errand = {}
							for _, t in ipairs(talks) do
								local g
								if t.event then
									g = eventGoal(t, f.id, f.title)
								else
									g = { t = "talk", npc = t.id, npcName = t.name, quest = f.id, title = f.title, map = t.map, x = t.x, y = t.y,
										f = t.f == "e" and "e" or nil }
								end
								g.oi = t.oi
								errand[#errand + 1] = g
							end
						end
					end
					local last = errand and errand[#errand]
					local e = (carried(f) or errand) and Lk.QuestEnd(f["end"], last or giver, p) or nil
					local ender = e and not e.hostile and endPoint(e) or nil
					if errand and not ender then errand = nil end
					-- Its turn-in only when it adds no more than a breadcrumb may
					-- (Dungeons.DETOUR), by the planner's way (a Hearthstone bound
					-- there included), going on with the trip after it or, for one
					-- follow-up, as the trip's last stop: a dungeon's hand-in trip
					-- grows no long detour for a follow-up (Uldaman's Horde trip to
					-- the Uldum Pedestal in Tanaris), nor crosses the sea for one
					-- without a way there (Eitrigg's Wisdom to Thrall with no hearth
					-- in Orgrimmar). Over it, it is only accepted.
					local cost, alone
					if ender then cost, alone = detour(giver, errand, ender) end
					if cost and cost > Dungeons.DETOUR then
						if not endTaken and alone and alone <= Dungeons.DETOUR then
							cost, endTaken = alone, true
						else
							ender, errand = nil, nil
						end
					end
					-- One handed in at one talk (Bloodpetal Sprouts, #2686:
					-- Muigin takes the three sprouts and never puts it in the
					-- log): no accept to take, so only with its hand-in.
					if not (f.direct and not ender) then
						-- Its turn-in not taken on the trip (over the detour, across the sea,
						-- or objectives left), at another NPC than its giver: where it is turned
						-- in, for its accept's note (Eitrigg's Wisdom from Kargath to Thrall).
						local te = not ender and Lk.QuestEnd(f["end"], giver, p) or nil
						local far = te and not te.hostile and endPoint(te) or nil
						if far and pointKey(far) == pointKey(giver) then far = nil end
						out[#out + 1] = { rec = f, giver = giver, after = after, ender = ender, errand = errand, direct = f.direct or nil,
							detour = ender and cost or nil, turnin = far }
						if ender then
							handed[f.id] = { ender = ender }
							sources[#sources + 1] = { id = f.id, ender = ender }
							places[#places + 1] = ender
						end
					end
				end
			end
		end
	end
	return out
end

-- A turn-in or accept goal at point `at`, with the height of its NPC's or
-- object's spawn there (Lookup.SpawnZ: the arrow walks to its floor, #1024).
local function questGoal(t, id, title, at)
	local goal = { t = t, quest = id, title = title, map = at.map, x = at.x, y = at.y, f = at.f == "e" and "e" or nil }
	if at.kind == "object" then
		goal.object, goal.objName = at.id, at.name
	else
		goal.npc, goal.npcName = at.id, at.name
	end
	goal.z = LK().SpawnZ(at.kind == "object" and "object" or "npc", at.id, at)
	-- An NPC who walks about: her walk as the goal's one spot, not one point of it
	-- (Lookup.Walk: Nikova Raskol in Old Town, #3041); an NPC only the dead see:
	-- optional, and its goal says so (Lookup.GhostOnly, #558).
	return LK().GhostOnly(LK().Walk(goal))
end

-- plan, follow-ups -> stops: one per place a quest is turned in, the
-- follow-ups its NPC gives once what they wait on is turned in there, after
-- the stops at the NPCs its quests' talk lines are at; one per other giver
-- and set of turn-ins its follow-ups wait on; one per follow-up's errand,
-- after the stop that gives it; one per ender of a follow-up handed in on
-- the way, after its errand, else after the stop that gives it.
local function stopsOf(plan, follow)
	local stops, byKey = {}, {}
	local function add(s)
		stops[#stops + 1] = s
		byKey[s.key] = #stops
		return s
	end
	local enderStop = {}
	for _, h in ipairs(plan.hand) do
		local before = {}
		for _, t in ipairs(h.talks or {}) do
			local k = "t" .. pointKey(t)
			local s = stops[byKey[k] or 0] or add({ key = k, npcKey = pointKey(t), at = t, inP = t, outP = t,
				deps = {}, talks = {}, turnins = {}, accepts = {} })
			s.talks[#s.talks + 1] = { quest = h.quest, rec = h.rec, at = t }
			-- One done before something wears off (the Codex's `timed`: Mother's
			-- Milk's poison): its how on the step, and the stop is led first.
			if h.rec and h.rec.timed then
				s.note = s.note or (type(h.rec.how) == "string" and h.rec.how ~= "" and h.rec.how or nil)
				s.timed = true
			end
			before[#before + 1] = byKey[k]
		end
		local k = "e" .. pointKey(h.ender)
		local s = stops[byKey[k] or 0] or add({ key = k, npcKey = pointKey(h.ender), at = h.ender, inP = h.ender, outP = h.ender,
			deps = {}, talks = {}, turnins = {}, accepts = {} })
		s.turnins[#s.turnins + 1] = h
		enderStop[h.quest.id] = byKey[k]
		if h.rec and h.rec.timed and h.talks then s.timed = true end
		for _, i in ipairs(before) do
			local dup = false
			for _, d in ipairs(s.deps) do dup = dup or d == i end
			if not dup then s.deps[#s.deps + 1] = i end
		end
	end
	-- A quest in the log with an errand or work out in the world: that, with its how, then its ender.
	for _, x in ipairs(plan.errands or {}) do
		local k = "r" .. x.quest.id
		local r = stops[byKey[k] or 0] or add({ key = k, npcKey = k, at = { name = titleOf(x.quest, x.rec) }, inP = x.errand[1],
			outP = x.errand[#x.errand], deps = {}, talks = {}, turnins = {}, accepts = {}, errand = { rec = x.rec, errand = x.errand }, note = x.note })
		local ek = "d" .. pointKey(x.ender) .. "<" .. k
		local d = stops[byKey[ek] or 0] or add({ key = ek, npcKey = pointKey(x.ender), at = x.ender, inP = x.ender, outP = x.ender,
			deps = { byKey[r.key] }, talks = {}, turnins = {}, accepts = {} })
		d.turnins[#d.turnins + 1] = { quest = x.quest, rec = x.rec }
	end
	for _, f in ipairs(follow) do
		local deps, set = {}, {}
		for _, id in ipairs(f.after) do
			local i = enderStop[id]
			if i and not set[i] then
				set[i] = true
				deps[#deps + 1] = i
			end
		end
		sort(deps)
		if f.direct then
			-- Handed in at one talk (Bloodpetal Sprouts, #2686): no accept and
			-- no stop at its giver; its errand when the bags lack its items
			-- (whenever the route likes: the items need nothing taken), then
			-- its hand-in, after the turn-ins it waits on.
			local need = deps
			-- Its errand carries the quest's Codex `how` as the step's note, as a
			-- carried quest's does: what the items are for (#5408: Bloodpetal
			-- Sprouts, picked from plants for a quest that never shows in the log).
			local how = type(f.rec.how) == "string" and f.rec.how ~= "" and f.rec.how or nil
			if f.errand then
				local k = "r" .. f.rec.id
				local r = stops[byKey[k] or 0] or add({ key = k, npcKey = k, at = { name = f.rec.title }, inP = f.errand[1],
					outP = f.errand[#f.errand], deps = {}, talks = {}, turnins = {}, accepts = {}, errand = f, note = how })
				need = { byKey[r.key] }
				for _, i in ipairs(deps) do need[#need + 1] = i end
			end
			local keys = {}
			for i, j in ipairs(need) do keys[i] = stops[j].key end
			local k = "d" .. pointKey(f.ender) .. "<" .. concat(keys, ",")
			local d = stops[byKey[k] or 0] or add({ key = k, npcKey = pointKey(f.ender), at = f.ender, inP = f.ender, outP = f.ender,
				deps = need, talks = {}, turnins = {}, accepts = {} })
			d.turnins[#d.turnins + 1] = { quest = f.rec, rec = f.rec, direct = true }
			enderStop[f.rec.id] = byKey[d.key]
		else
			local gk = pointKey(f.giver)
			local s
			if #deps == 1 and stops[deps[1]].npcKey == gk then
				s = stops[deps[1]]
			else
				local keys = {}
				for i, d in ipairs(deps) do keys[i] = stops[d].key end
				local k = "g" .. gk .. "<" .. concat(keys, ",")
				s = stops[byKey[k] or 0] or add({ key = k, npcKey = gk, at = f.giver, inP = f.giver, outP = f.giver,
					deps = deps, talks = {}, turnins = {}, accepts = {} })
			end
			s.accepts[#s.accepts + 1] = f
			-- Its errand, a stop of its own (`errand`), from its first goal's
			-- place to its last.
			local before = s
			if f.errand then
				local first, last = f.errand[1], f.errand[#f.errand]
				local k = "r" .. f.rec.id .. "<" .. s.key
				local how = type(f.rec.how) == "string" and f.rec.how ~= "" and f.rec.how or nil
				before = stops[byKey[k] or 0] or add({ key = k, npcKey = k, at = { name = f.rec.title }, inP = first, outP = last,
					deps = { byKey[s.key] }, talks = {}, turnins = {}, accepts = {}, errand = f, note = how })
			end
			-- A follow-up handed in on the way: after it, at its ender.
			if f.ender then
				local k = "d" .. pointKey(f.ender) .. "<" .. before.key
				local d = stops[byKey[k] or 0] or add({ key = k, npcKey = pointKey(f.ender), at = f.ender, inP = f.ender, outP = f.ender,
					deps = { byKey[before.key] }, talks = {}, turnins = {}, accepts = {} })
				d.turnins[#d.turnins + 1] = { quest = f.rec, rec = f.rec }
				-- What it opens there in turn waits on this hand-in (HandinFollowUps' later levels).
				enderStop[f.rec.id] = byKey[d.key]
			end
		end
	end
	return stops
end

-- A follow-up offered on the trip that needs a run of `where` (runNote): what the stop's choice says of
-- its chain (Core/KindDungeon.lua's nextrun). quest, title; dungeon, name: the instance; other: another
-- dungeon than the trip's `key`; n, xp: the chain from this quest on, as the pick-up guide's heads-up
-- counts it whatever is done by now, and run, of: the run of `where` it is done in, of how many
-- (Dungeons.ChainRun's rest, run and of); without them, this quest alone in the next run.
local function nextRun(rec, where, key)
	key = Dungeons.ParentKey(key)
	local title = ns.Compat.GetQuestTitle(rec.id) or rec.title
	local run, of, _, rest = Dungeons.ChainRun(rec.id)
	local n, xp
	if run and rest then
		n, xp = #rest.quests, rest.xp or 0
	else
		run = where == key and 2 or 1
		of, n, xp = run, 1, tonumber(rec.xp) or 0
	end
	local d = Dungeons.Get(where)
	return { quest = rec.id, title = title, dungeon = where, name = d and d.name or where, other = where ~= key or nil,
		n = n, xp = xp, run = run, of = of }
end

-- Where a trip starts: where the player stands; inside an instance, the way in of the chosen dungeon the player is
-- in (Dungeons.Run.Key), else of the first (startPoint).
local function startOf(keys)
	if #keys > 1 and ns.Compat.IsInInstance() then
		local here = Dungeons.Run and Dungeons.Run.Key and Dungeons.Run.Key()
		for _, k in ipairs(keys) do
			if Dungeons.ParentKey(k) == here then return startPoint(k) end
		end
	end
	return startPoint(keys[1])
end

-- keys (one dungeon, or several: Dungeons.HandinsGuide) -> steps | nil, reason: the hand-in trip. Each dungeon's
-- plan is placed as its own guide's is (its errands, its unfinished quests' work); then every plan's hand-ins,
-- errands and follow-ups (a quest two pages list once) are one set of stops, in one order from where the player
-- stands, with no fixed end; the last step's notes list each dungeon's quests not handed in.
local function handinSteps(keys)
	local from = startOf(keys)
	local p = LK().PlayerInfo()
	local merged = { hand = {}, errands = {}, unfinished = {}, inside = {}, unplaced = {} }
	local follow, led, left = {}, {}, {}
	local seen = {}
	local function add(list, kind, id, v)
		if seen[kind .. id] then return end
		seen[kind .. id] = true
		list[#list + 1] = v
	end
	local any, err = false, nil
	for _, key in ipairs(keys) do
		local plan, why = Dungeons.HandinPlan(key)
		if not plan then
			err = err or why
		elseif #plan.hand > 0 or #plan.errands > 0 or #plan.unfinished > 0 then
			any = true
			local d = plan.dungeon
			-- The errands of quests in the log, placed from where the player stands;
			-- one that cannot be placed after all stays a "Not finished yet" note.
			local placed = {}
			for _, x in ipairs(plan.errands) do
				local errand = errandGoals(key, x.rec, from, p)
				local ender = errand and Dungeons.Ender(x.quest, errand[#errand], x.rec)
				if ender then
					placed[#placed + 1] = { quest = x.quest, rec = x.rec, errand = errand, ender = ender }
					led[x.quest.id] = true
				end
			end
			local e = d.entrance
			local here = e and e.map and e.x and e.y and { map = e.map, x = e.x, y = e.y, f = e.f == "e" and "e" or nil } or nil
			for _, pq in ipairs(plan.unfinished) do
				local rec = not led[pq.id] and ns.Codex.Quest(pq.id) or nil
				if rec then
					local within = pq.finish and pq.finish.inside
					local goals, inside, other = Dungeons.WorkLeft(rec, here)
					local ender = not within and #inside == 0 and #goals > 0 and #other == 0 and Dungeons.Ender(pq, goals[#goals], rec)
					if ender then
						local how = type(rec.how) == "string" and rec.how ~= "" and rec.how or nil
						placed[#placed + 1] = { quest = pq, rec = rec, errand = goals, ender = ender, note = how }
						led[pq.id] = true
					elseif #inside > 0 then
						left[pq.id] = format(L["%s: inside %s."], concat(inside, ", "), d.name)
					elseif #goals + #other > 0 then
						-- Turned in inside the dungeon (The Love Potion, to Mistress
						-- Nagmara), or anything not led open: what it still needs.
						left[pq.id] = format(L["Still to do: %s"], concat(stillNeeded(pq.id, rec, goals, other), ", "))
					end
				end
			end
			plan.errands = placed
			for _, pq in ipairs(plan.unfinished) do add(merged.unfinished, "u", pq.id, pq) end
			for _, pq in ipairs(plan.inside) do add(merged.inside, "i", pq.id, pq) end
			for _, pq in ipairs(plan.unplaced) do add(merged.unplaced, "n", pq.id, pq) end
			if #plan.hand > 0 or #plan.errands > 0 then
				for _, h in ipairs(plan.hand) do add(merged.hand, "h", h.quest.id, h) end
				for _, x in ipairs(plan.errands) do add(merged.errands, "e", x.quest.id, x) end
				-- A follow-up knows its dungeon: its next run is "another" when it is not that one's (nextRun).
				for _, f in ipairs(Dungeons.HandinFollowUps(plan)) do
					if not seen["f" .. f.rec.id] then f.key = key end
					add(follow, "f", f.rec.id, f)
				end
			end
		end
	end
	if not any then return nil, err or "nothing" end
	if #merged.hand == 0 and #merged.errands == 0 then return nil, "nothing" end
	local stops = stopsOf(merged, follow)
	-- A quest done before something wears off (Mother's Milk: Ragged John
	-- milks the player only while Mother Smolderweb's poison is on) is led
	-- first: every other stop waits for its turn-in, but those it waits on.
	local timed, ahead = {}, {}
	local function mark(i)
		if ahead[i] then return end
		ahead[i] = true
		for _, d in ipairs(stops[i].deps) do mark(d) end
	end
	for i, s in ipairs(stops) do
		if s.timed and #s.turnins > 0 then
			timed[#timed + 1] = i
			mark(i)
		end
	end
	if #timed > 0 then
		for i, s in ipairs(stops) do
			if not ahead[i] then
				for _, t in ipairs(timed) do s.deps[#s.deps + 1] = t end
			end
		end
	end
	local kept = concat(keys, ",")
	local order = Dungeons.OrderStops(stops, from, nil, #keys > 1 and "dungeonHandins" or "dungeonHandin", kept)
	if #keys > 1 then Dungeons.PruneOrders("dungeonHandins", MULTI, kept) end
	local steps, lastKey, lastAt = {}, nil, nil
	for _, i in ipairs(order) do
		local s = stops[i]
		-- Stops at the same NPC in a row are one step; and a stop that only gives quests joins the step before it
		-- when within SAME_STOP of it and its giver is that step's NPC or object, or one by the same name: one
		-- character the data places twice (Deliana in Ironforge, 0.1 apart: she takes An Earnest Proposition, and
		-- A Supernatural Device is given by both of her; Mokvar, two ids side by side in Orgrimmar). Another giver
		-- next door stays a stop of its own (#1748: High Executor Hadrec beside Dalar Dawnweaver), and so does a
		-- stop with work of its own (Ragged John by Keeper Remulos).
		local here = s.at.map and s.at or nil
		local same = #s.accepts > 0 and #s.turnins == 0 and #s.talks == 0 and not s.errand and here and lastAt
			and lastAt.kind and lastAt.id
		if same and not (here.name and here.name == lastAt.name) then
			for _, f in ipairs(s.accepts) do
				local st = f.rec.start
				local ids = type(st) == "table" and st[lastAt.kind] or nil
				local has = false
				for _, id in ipairs(type(ids) == "table" and ids or {}) do if id == lastAt.id then has = true end end
				if not has then same = false end
			end
		end
		local d = same and yards(lastAt, here)
		local step = (lastKey == s.npcKey or (d and d <= SAME_STOP)) and steps[#steps] or nil
		if not step then
			step = { title = s.at.name or L["Quest giver"], goals = {} }
			steps[#steps + 1] = step
		end
		-- How a quest's work is done (the Codex's `how`), on its step.
		if s.note and not step.note then step.note = s.note end
		-- A talk line: the engine ticks it by the quest's objective line (Lookup.QuestStep's talk goal).
		-- An event line: a goal at its place read by that line, as Lookup.QuestStep's placed events (#2833, #3084).
		for _, t in ipairs(s.talks) do
			local goal
			if t.at.event then
				goal = eventGoal(t.at, t.quest.id, titleOf(t.quest, t.rec))
			else
				goal = questGoal("talk", t.quest.id, titleOf(t.quest, t.rec), t.at)
			end
			goal.oi = t.at.oi
			step.goals[#step.goals + 1] = goal
		end
		-- An errand (a follow-up's, or a quest's in the log): its collect goals, in its own step (titled with the quest).
		for _, g in ipairs(s.errand and s.errand.errand or {}) do
			local goal = {}
			for k, v in pairs(g) do goal[k] = v end
			step.goals[#step.goals + 1] = goal
		end
		for _, h in ipairs(s.turnins) do
			local goal = questGoal("turnin", h.quest.id, titleOf(h.quest, h.rec), s.at)
			-- A direct hand-in: never in the log, the engine counts its turn-in (#2241).
			goal.direct = h.direct
			step.goals[#step.goals + 1] = goal
		end
		for _, f in ipairs(s.accepts) do
			-- Its prerequisites (Lookup.AcceptPre): a turn-in skipped here
			-- leaves it "Requires ... first", not a giver who refuses it.
			local goal = LK().AcceptPre(questGoal("accept", f.rec.id, f.rec.title, s.at), f.rec)
			goal.minLevel = f.rec.minLevel
			-- One that needs another run (its objectives inside an instance) says where, and the stop
			-- offers the choice to take it for that run or leave the chain out (step.nextRun; not for a
			-- repeatable, the Codex's `repeatable`: no chain); else one whose turn-in the trip does not
			-- take says where it is handed in and what it leads to.
			local n, where = runNote(f.rec, here)
			if where and not f.rec.repeatable then
				step.nextRun = step.nextRun or {}
				step.nextRun[#step.nextRun + 1] = nextRun(f.rec, where[1], f.key or keys[1])
			end
			n = n or farNote(f, here)
			if n then goal.note = goal.note and (goal.note .. " " .. n) or n end
			step.goals[#step.goals + 1] = goal
		end
		lastKey, lastAt = s.npcKey, here
	end
	if #steps == 0 then return nil, "nothing" end
	local last = steps[#steps]
	local function note(pattern, list)
		for _, pq in ipairs(list) do
			if not led[pq.id] then
				local rest = left[pq.id]
				local text = rest and (format(L["Not finished yet: %s."], ns.Quoted(pq.title) or "") .. " " .. rest)
					or format(pattern, ns.Quoted(pq.title) or "")
				last.goals[#last.goals + 1] = { t = "note", text = text }
			end
		end
	end
	note(L["Not finished yet: %s"], merged.unfinished)
	note(L["Turned in inside the dungeon: %s"], merged.inside)
	note(L["Where it is turned in is not known: %s"], merged.unplaced)
	return steps
end

function Dungeons.HandinGuide(key)
	local steps, why = handinSteps({ key })
	if not steps then return nil, why end
	local d = Dungeons.Get(key)
	return { title = format(L["%s: hand in the quests"], d and d.name or key), steps = steps, dungeon = key, kind = "handin" }
end

--   Dungeons.HandinsGuide(id) -> def | nil, reason   -- id: "a,b,c" (Dungeons.PickupKeys)
--       several dungeons' hand-in trip: every chosen dungeon's quests in the log on one route (handinSteps),
--       with the "handin" kind's regions (a follow-up for another run offers its choice there too).
function Dungeons.HandinsGuide(id)
	local keys = Dungeons.PickupKeys(id)
	if #keys == 0 then return nil, "unknown" end
	local steps, why = handinSteps(keys)
	if not steps then return nil, why end
	local names = {}
	for i, k in ipairs(keys) do
		local d = Dungeons.Get(k)
		names[i] = d and d.name or k
	end
	-- "3 dungeons: hand in the quests", and the dungeons by name on the first goal (as the pick-up's).
	local first = steps[1] and steps[1].goals and steps[1].goals[1]
	if first then
		local text = format(L["Dungeons: %s."], concat(names, ", "))
		first.note = first.note and (text .. " " .. first.note) or text
	end
	return { title = format(L["%s: hand in the quests"], format(L["%d dungeons"], #names)), steps = steps, dungeons = keys, kind = "handin" }
end

-- Why a plan has nothing to hand in, in one line.
function Dungeons.HandinText(plan)
	if not plan then return L["None of this dungeon's quests is in your log."] end
	local function titles(list)
		local out = {}
		for i, pq in ipairs(list) do out[i] = ns.Quoted(pq.title) or "" end
		return concat(out, ", ")
	end
	local parts = {}
	if #plan.unfinished > 0 then parts[#parts + 1] = format(L["Not finished yet: %s."], titles(plan.unfinished)) end
	if #plan.inside > 0 then parts[#parts + 1] = format(L["Turned in inside the dungeon: %s."], titles(plan.inside)) end
	if #plan.unplaced > 0 then parts[#parts + 1] = format(L["Where it is turned in is not known: %s."], titles(plan.unplaced)) end
	if #parts == 0 then return L["None of this dungeon's quests is in your log."] end
	return concat(parts, " ")
end

-- The dungeon's pick-up guide in a tab: its index once it is finished or at
-- its last step (its job ends at the entrance), else nil.
local function pickupDone(key)
	local E, Lk = ns.Engine, LK()
	if not (E and E.GetTabs and Lk.GuideId) then return nil end
	local id = Lk.GuideId("pickup", key)
	for i, t in ipairs(E.GetTabs()) do
		if t.guideId == id and (t.complete or t.stepIndex == t.stepCount) then return i, id end
	end
	return nil
end

function Dungeons.HandIn(key)
	if not Dungeons.IsEnabled() then return nil, "off" end
	local Lk = LK()
	if not (Lk and Lk.Guide) then return nil, "missing" end
	local E = ns.Engine
	local done, pickupId = pickupDone(key)
	local gid, reason = Lk.Guide(KIND, key)
	if not gid and reason == "tabs" and done then
		-- Six tabs: the finished pick-up guide gives up its tab first.
		E.CloseTab(done, true)
		gid, reason = Lk.Guide(KIND, key)
		if not gid then return gid, reason end
		for i, t in ipairs(E.GetTabs()) do
			if t.guideId == gid and i ~= done then E.MoveTab(i, done) end
		end
		return gid
	end
	if not (gid and pickupId) then return gid, reason end
	-- The hand-in takes the finished pick-up guide's place.
	local at, from
	for i, t in ipairs(E.GetTabs()) do
		if t.guideId == pickupId then at = i end
		if t.guideId == gid then from = i end
	end
	if at and from then
		E.CloseTab(at, true)
		if at < from then from = from - 1 end
		E.MoveTab(from, at)
	end
	return gid
end

-- keys (a list, the hub's order) -> guideId | nil, reason: several dungeons' hand-in trip, built, registered and
-- opened in a new tab, in the place of their pick-up guide (Dungeons.PickUpAll's) when that one is open; one key is
-- that dungeon's own hand-in guide (Dungeons.HandIn).
function Dungeons.HandInAll(keys)
	if not Dungeons.IsEnabled() then return nil, "off" end
	local Lk = LK()
	if not (Lk and Lk.Guide) then return nil, "missing" end
	local list = Dungeons.PickupKeys(keys)
	if #list == 0 then return nil, "unknown" end
	if #list == 1 then return Dungeons.HandIn(list[1]) end
	local id = concat(list, ",")
	local E = ns.Engine
	local pickupId = Lk.GuideId and Lk.GuideId(Dungeons.PICKUPS_KIND or "pickups", id)
	local gid, reason = Lk.Guide(MULTI, id)
	if not (gid and pickupId and E and E.GetTabs) then return gid, reason end
	local at, from
	for i, t in ipairs(E.GetTabs()) do
		if t.guideId == pickupId then at = i end
		if t.guideId == gid then from = i end
	end
	if at and from then
		E.CloseTab(at, true)
		if at < from then from = from - 1 end
		E.MoveTab(from, at)
	end
	return gid
end

-- The hand-in guide in the active tab keeps up with the log (#1748): a page
-- quest that becomes ready to hand in after the guide was built (Earthen
-- Echo, taken from Bashana in Thunder Bluff once the guide was open; one
-- finished later that the guide listed as not finished yet) and that none of
-- its turn-ins hands in rebuilds it in its tab, so the guide is not "complete"
-- with a quest still to hand in.
-- The active tab's hand-in guide: kind (KIND or MULTI), id, guide | nil.
local function openKey()
	local E = ns.Engine
	local g = E and E.GetGuide and E.GetGuide()
	local id = g and g.id
	if type(id) ~= "string" then return nil end
	local one = id:match("^lookup/" .. KIND .. "/(.+)$")
	if one then return KIND, one, g end
	local several = id:match("^lookup/" .. MULTI .. "/(.+)$")
	if several then return MULTI, several, g end
	return nil
end

function Dungeons.HandinStale(key, guide)
	local have = {}
	for _, s in ipairs(type(guide) == "table" and guide.steps or {}) do
		for _, g in ipairs(s.goals or {}) do
			if g.t == "turnin" and g.quest then have[g.quest] = true end
		end
	end
	local plan = Dungeons.HandinPlan(key)
	for _, h in ipairs(plan and plan.hand or {}) do
		if not have[h.quest.id] then return true end
	end
	return false
end

local pending = false
local function keepUp()
	pending = false
	local kind, id, guide = openKey()
	if not (kind and Dungeons.IsEnabled()) then return end
	-- Several dungeons' trip: stale when any of them is.
	for _, key in ipairs(kind == MULTI and Dungeons.PickupKeys(id) or { id }) do
		if Dungeons.HandinStale(key, guide) then
			LK().Guide(kind, id)
			return
		end
	end
end
local function soon()
	if pending then return end
	pending = true
	ns.After(0.5, keepUp)
end
ns.RegisterEvent("QUEST_ACCEPTED", soon)
ns.On("QUEST_LOG_REFRESH", soon)
ns.On("GUIDE_CHANGED", soon)

-- The handin kind builds only while Dungeons is on.
if ns.Lookup and ns.Lookup.RegisterPlanner then
	ns.Lookup.RegisterPlanner(KIND, function(key)
		if not Dungeons.IsEnabled() then return nil, "off" end
		local ok, reason = Dungeons.Load()
		if not ok then return nil, reason end
		return Dungeons.HandinGuide(key)
	end)
	-- Several dungeons' hand-in trip (Dungeons.HandinsGuide): id "<key>,<key>,...".
	ns.Lookup.RegisterPlanner(MULTI, function(id)
		if not Dungeons.IsEnabled() then return nil, "off" end
		local ok, reason = Dungeons.Load()
		if not ok then return nil, reason end
		return Dungeons.HandinsGuide(id)
	end)
end

-- A saved pick-up tab is rebuilt at /reload or login (Lookup/Guide.lua, whose
-- restore runs first); once every quest is taken there is nothing to pick up,
-- so it builds nothing and the tab, with its end card's Hand in the quests,
-- was dropped (#2765: the guide went back to the leveling route after the
-- run). The hand-in guide takes its tab instead, as Dungeons.HandIn does, before
-- the Engine reopens the saved tabs at login. With nothing to hand in either,
-- the tab stays out as before.
ns.OnInit(function()
	local s = ns.CharState()
	local tabs = type(s.tabs) == "table" and s.tabs or nil
	local Lk = LK()
	if not (tabs and Lk and Lk.GuideId and Lk.BuildGuide) then return end
	local open = {}
	for _, gid in pairs(tabs) do open[gid] = true end
	for i, gid in pairs(tabs) do
		local key = type(gid) == "string" and gid:match("^lookup/pickup/(.+)$")
		local hid = key and Lk.GuideId(KIND, key)
		if hid and not open[hid] and not ns.Guides.Get(gid) and Dungeons.IsEnabled() then
			local def = Lk.BuildGuide(KIND, key)
			if def and def.id == hid and ns.RegisterGuide(def) then
				tabs[i], open[hid] = hid, true
				if s.guide == gid then s.guide = hid end
			end
		end
	end
end)
