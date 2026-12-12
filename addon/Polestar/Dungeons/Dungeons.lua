-- Polestar.Dungeons: a journal page per dungeon and raid:
-- every quest with where it starts and ends,
-- its objective, chain and rewards, the bosses in kill order with the quests
-- tied to them, their known drops, and the entrance. Scope: docs/SUITE.md,
-- "Modules"; data and runtime: docs/ARCHITECTURE.md, "Reference data"
-- (`dungeons.json` and the journal pages).
--
-- The data rides in the load-on-demand Codex pack (Dungeons1.lua, written by
-- `codex build` through tools/lib/codex/journal.js): per dungeon a summary
-- table and its page as Lua source, compiled only when that page is asked
-- for. One page is kept decoded at a time.
--
--   Dungeons.Load() -> ok, reason   -- "off" (dungeons.enabled false), Data.Pack's reasons
--                                     ("missing", "disabled", "combat", ...), "nodata" (pack built without Dungeons)
--   Dungeons.IsEnabled() ; Dungeons.Meta()
--   Dungeons.List([split]) -> { { key, name, kind, forever, minLevel, maxLevel, floor, players, playersMax,
--       map, zone, zoneName, entrance = { map, x, y, f, z? } | nil, quests = { A = n, H = n }, bosses = n,
--       attune = { A = n, H = n } } }   -- level order; split decodes the pages with separate activities
--       (name and zoneName in the client's language when it has them; map: the instance's Map id;
--       floor: the level its run in the route starts at, the Codex's (its range's bottom or players'
--       recorded entries, whichever is higher), minLevel without one; playersMax: the largest wing's
--       group size where the wings differ, Upper Blackrock Spire's 10)
--   Dungeons.Get(key) -> { key, name, kind, forever, minLevel, maxLevel, floor, players, playersMax, map, zone, zoneName, entrance } | nil
--   Dungeons.ForMap(mapID) -> key | nil   -- the dungeon or raid whose instance map that is (Compat.GetInstanceMapID)
--   Dungeons.Entrance(key[, wings]) -> map, x, y, f | nil   -- this character's way in: where the instance has other doors
--       open to both sides (Blackrock Mountain's), the one nearest the player (Get's and GuideTo's entrance too);
--       wings (a wing, or a set { [wing] = true }): the door of that wing where its doors carry one (Dire Maul's
--       East, West and North portals), the nearest of theirs when several; no door of theirs: as without
--   Dungeons.EntranceFor(key[, wings]) -> entrance { map, x, y, f, z? } | nil   -- the same point, as a table
--   Dungeons.WingOf(kind, id) -> wing | nil   -- kind "npc" | "object": the wing of its instance it is in (the Codex's)
--   Dungeons.QuestWings(key, quest) -> { [wing] = true } | nil   -- the wings a page quest is done in: its
--       objectives' NPCs and objects, the droppers of its items and the page's bosses tied to it, where known
--   Dungeons.BestAt(key) -> level | nil   -- the level it suits best, inside its range from its floor up:
--       one under the median level of its encounter bosses, else of all its bosses, else of its quests,
--       else the range's midpoint (the first that falls inside); nil without a level range
--   Dungeons.EnemyEntrance(key[, side]) -> text | nil   -- side "A" | "H" (nil: this character's): the
--       way in lies in the other faction's land (Ruins of Lordaeron outside the Undercity, The Hall of
--       Thanes in Ironforge, Ragefire Chasm, the Stockade): "Entrance in Horde territory (...)"
--   Dungeons.EnemyCapital(key, side) -> true | nil   -- side "A" | "H": a city dungeon of the other
--       faction (Engine.EnemyCityDungeon: The Hall of Thanes, the Stockade, Ragefire Chasm, the Ruins
--       of Lordaeron), never that side's: the hub's "For your level" leaves it out
--   Dungeons.Quests(key, faction) -> { quest, ... }   -- faction "A" | "H" | nil (all); level order
--   Dungeons.Quest(key, id[, listedOnly]) -> quest | nil -- page and, normally, chain quests
--       quest = { id, title, level, minLevel, faction, classes, inside, shareable,
--         objectives = { { k = "kill"|"item"|"object"|"talk"|"event", id, n (count over one), name (English) } }
--           (a talk named by its NPC; one whose text is the quest log's sentence comes as an event, #3426),
--         start, finish (= { kind, id, name, map, x, y, f, inside }), startItem = { id, name },
--         chain = { ids }, closedBy = { ids } | nil (taken or done, these close it for good:
--         the quest a breadcrumb leads to, its exclusive group),
--         rewards = { items = { { id, name, quality, choice } }, xp, money, rep = { { faction, name, value } } },
--         bosses = { names } }
--   Dungeons.QuestFor(quest) -> who, why | nil   -- who a page, chain or attunement quest is for
--       (#1730: The Orb of Soran'ruk is the Warlocks'): who = { classes, races } (Lookup.QuestFor
--       on the Codex quest's masks; the page's `classes` when the Codex has no record), nil when
--       anyone of its side may take it; why = "class" | "race" when this character may not
--       (Lookup.QuestBlock, the rule the pick-up guide leaves such a quest out by)
--   Dungeons.ObjectiveText(quest[, key]) -> text | nil -- one line per objective relevant to the view
--   Dungeons.Bosses(key) -> { { order, name, npc, level, object, role, encounter, loot = { itemID, ... }, quests = { { id, how, item, itemName } } } }
--       object: a chest boss's object id (npc nil); role: "rare" | "event" | "optional" for the
--       bosses after the encounters, nil for an encounter (and on pages built before roles);
--       encounter: its DungeonEncounter id (its name in every language: Names.Encounter)
--       how: "kill" (an objective), "item" (drops an objective item), "starts" (drops the item
--       that starts it), "involved" (DungeonJournal names it for the quest)
--   Dungeons.Open(key|nil)   -- fires SHOW_DUNGEON(key); the hub section listens
--   Dungeons.GuideTo(key) -> ok ; Dungeons.GuideToPoint(point, label[, stop[, warning[, what]]]) -> ok   (a trip, Nav.StartTrip)
--   Dungeons.ShowOnMap(key) -> ok   -- the world map on the entrance's zone
--   Dungeons.Find(text) -> key | nil   -- by name (the client's language or English) or key
--   Dungeons.Register(group, a, b)  -- pack files only ("meta", "dungeon", and "marks": the dungeon marks
--       per side, Dungeons/Mark.lua)
--   Dungeons.Attunements(key, faction) -> { attunement, ... }   -- faction "A" | "H" | nil (all)
--       attunement = { id, name, kind = "attunement"|"key"|"item", need = "each"|"one", faction,
--         item = { id, name, quality }, note, level, any, goal = { questIds }, steps = { step, ... },
--         inside = { { kind = "npc"|"object", id, instance }, ... } | nil }   -- spawnless NPCs and objects it meets, placed
--       step: { kind = "quest", id, title, level, minLevel, faction, classes, start, finish,
--         startItem, after = { ids }, afterAny = { ids }, goal, rep = { faction, name, standing } }
--         | { kind = "drop", item, npc = point, chance, instance } | { kind = "object", item, object = point, chance }
--         | { kind = "rep", faction, name, standing } | { kind = "gift", item, npc = point }
--       (tools/lib/codex/attunements.js; their state and guide: Dungeons/Attune.lua)
--   Picking up a page's quests (PickupPlan, PickupGuide, PickUp, GiverTarget,
--   PlanStops, OrderStops): Dungeons/Pickup.lua. Handing them in after the
--   run (HandinPlan, HandinFollowUps, HandinGuide, HandIn, HandinText):
--   Dungeons/Handin.lua. Attunements and keys (AttunementState, AttuneGuide,
--   Attune): Dungeons/Attune.lua. What the quests are worth in levels
--   (QuestXP): Dungeons/XP.lua. The dungeon's own picture (Art, its loading
--   screen cropped square, on the list cards and the page header): Dungeons/Art.lua.
-- Settings: dungeons.enabled, dungeons.headsUp (the heads-up when a
-- dungeon opens up, UI/DungeonToast.lua); per character, the dungeons run in leveling
-- guides (Engine.ChooseDungeon; their rows, with Dungeons.ROUTE, are the settings'
-- addon's: Polestar_Options/Dungeons/Options.lua). Command: /polestar dungeons [name].

local ADDON, ns = ...
local L = ns.L

local Dungeons = {}
ns.Dungeons = Dungeons

local type, pairs, ipairs, pcall, tostring = type, pairs, ipairs, pcall, tostring
local find, lower, format, gsub = string.find, string.lower, string.format, string.gsub
local sort, floor = table.sort, math.floor

ns.RegisterDefaults("dungeons", { enabled = true, headsUp = true }) -- headsUp: UI/DungeonToast.lua

local function enabled() return ns.Get("dungeons.enabled") and true or false end
Dungeons.IsEnabled = enabled

local meta
local summaries = {} -- key -> summary table
local sources = {} -- key -> page source (string)
local openKey, openPage -- the one decoded page
local bestAt = {} -- key -> level | false (Dungeons.BestAt)

function Dungeons.Wings(key)
	local wings = Dungeons.WingData and Dungeons.WingData[key]
	if wings and wings[1] and not wings[1].key then
		for _, wing in ipairs(wings) do wing.key = key .. "/" .. wing.id end
	end
	return wings
end

local function wingOf(key)
	if type(key) ~= "string" then return end
	local parent, id = key:match("^([^/]+)/([^/]+)$")
	if not parent then return end
	for _, wing in ipairs(Dungeons.Wings(parent) or {}) do
		if wing.id == id then return wing, parent end
	end
end

Dungeons.Profile = wingOf

function Dungeons.ChoosePage(key)
	local wing, parent = wingOf(key)
	if wing then
		Dungeons.SelectWing(parent, key)
		return key
	end
	return Dungeons.SelectedWing(key) or key
end

function Dungeons.ParentKey(key)
	local _, parent = wingOf(key)
	return parent or key
end

function Dungeons.SelectedWing(parent)
	local state = ns.CharState().dungeonWings
	local key = type(state) == "table" and state[parent]
	local _, owner = wingOf(key)
	if owner == parent then return key end
end

function Dungeons.SelectWing(parent, key)
	local _, owner = wingOf(key)
	if not parent or (key ~= nil and owner ~= parent) then return end
	if Dungeons.SelectedWing(parent) == key then return end
	local char = ns.CharState()
	if type(char.dungeonWings) ~= "table" then char.dungeonWings = {} end
	char.dungeonWings[parent] = key
	ns.Fire("DUNGEON_WING_SELECTED", parent, key)
end

---------------------------------------------------------------------------
-- Registration and loading
---------------------------------------------------------------------------

function Dungeons.Register(group, a, b)
	if group == "meta" then
		if type(a) == "table" then meta = a end
	elseif group == "dungeon" then
		if type(a) == "table" then for k, v in pairs(a) do summaries[k] = v end end
		if type(b) == "table" then for k, v in pairs(b) do sources[k] = v end end
		openKey, openPage, bestAt = nil, nil, {}
	elseif group == "marks" then
		-- The dungeon marks per side, as the Codex build wrote them (Dungeons/Mark.lua reads them).
		if type(a) == "table" then Dungeons.marks = a end
		if Dungeons.MarksChanged then Dungeons.MarksChanged() end
	end
end

function Dungeons.Meta() return meta end

function Dungeons.Load()
	if not enabled() then return false, "off" end
	if meta then return true end
	local C = ns.Codex
	if not (C and C.Load) then return false, "missing" end
	local loaded, reason = C.Load()
	if not loaded then return false, reason end
	if not meta then return false, "nodata" end
	return true
end

local function ready()
	if meta then return enabled() end
	return (Dungeons.Load())
end

-- A page's quest, NPC, object and item names in the client's language
-- (Polestar.Names), in place: quest titles, start and finish points, items
-- (rewards, starting items, keys), boss names and the quests' boss lists.
-- English stays where the language has no name.
local ITEM_KEYS = { item = true, startItem = true, items = true }
local NAMED = { npc = true, object = true, item = true }

local function localise(N, t, key)
	local itemWas = type(t.item) == "table" and t.item.name
	for k, v in pairs(t) do
		if type(v) == "table" then localise(N, v, type(k) == "number" and key or k) end
	end
	local id = t.id
	if type(id) == "number" then
		if t.title then
			t.title = N.Quest(id) or t.title
		elseif t.name then
			local kind = NAMED[t.kind] and t.kind or (ITEM_KEYS[key] and "item")
			if kind then t.name = N.Get(kind, id) or t.name end
		end
	elseif itemWas and t.name == itemWas then
		t.name = t.item.name -- a key named after its item
	end
	if type(t.item) == "number" and t.itemName then t.itemName = N.Item(t.item) or t.itemName end
end

local function localisePage(p)
	local N = ns.Names
	if not (N and N.Localised()) then return end
	local bossName = {}
	for _, b in ipairs(p.bosses) do
		local was = b.name
		b.name = N.Encounter(b.encounter) or N.Npc(b.npc) or N.Object(b.object) or was
		if was then bossName[was] = b.name end
		for _, q in ipairs(b.quests or {}) do
			if type(q.item) == "number" and q.itemName then q.itemName = N.Item(q.item) or q.itemName end
		end
	end
	-- An attunement named after its goal quest takes that quest's title; one
	-- named otherwise (The Dread Citadel, its quests "The Dread Citadel -
	-- Naxxramas") takes its first goal quest's name in the client's language.
	local goalStep = {}
	for _, a in ipairs(p.attunement) do
		local g = type(a.goal) == "table" and a.goal[1]
		for _, s in ipairs(a.steps or {}) do
			if g and s.kind == "quest" and s.id == g and s.title == a.name then goalStep[a] = s end
		end
	end
	for _, group in ipairs({ p.quests, p.chain, p.attunement }) do
		localise(N, group)
		for _, q in pairs(group) do
			if type(q) == "table" and type(q.bosses) == "table" then
				for i, name in ipairs(q.bosses) do q.bosses[i] = bossName[name] or name end
			end
		end
	end
	for _, a in ipairs(p.attunement) do
		local g = a.kind == "attunement" and type(a.goal) == "table" and a.goal[1]
		if goalStep[a] then a.name = goalStep[a].title
		elseif type(g) == "number" then a.name = N.Quest(g) or a.name end
	end
end

-- key -> page | nil, compiled from its source in an empty environment.
local function basePage(key)
	if key == nil or not ready() then return nil end
	if key == openKey then return openPage end
	local src = sources[key]
	if type(src) ~= "string" then return nil end
	local fn = loadstring(src, "=Dungeons:" .. tostring(key))
	if not fn then return nil end
	setfenv(fn, {})
	local ok, p = pcall(fn)
	if not ok or type(p) ~= "table" then return nil end
	p.quests = p.quests or {}
	p.chain = p.chain or {}
	p.bosses = p.bosses or {}
	p.attunement = p.attunement or {}
	local roles = Dungeons.WingRoles and Dungeons.WingRoles[key]
	if roles then
		for _, boss in ipairs(p.bosses) do boss.role = boss.role or roles[boss.npc] end
	end
	for _, extra in ipairs(Dungeons.ExtraWingBosses and Dungeons.ExtraWingBosses[key] or {}) do
		local found
		for _, boss in ipairs(p.bosses) do
			if boss.object == extra.object then found = true; break end
		end
		if not found then
			local boss = { order = #p.bosses + 1 }
			for k, v in pairs(extra) do boss[k] = v end
			p.bosses[#p.bosses + 1] = boss
		end
	end
	localisePage(p)
	openKey, openPage = key, p
	return p
end

local function page(key)
	local wing, parent = wingOf(key)
	local base = basePage(parent or key)
	if not base or not wing then return base end
	base.wings = base.wings or {}
	if base.wings[key] then return base.wings[key] end
	local p = { quests = {}, bosses = {}, attunement = {}, chain = {} }
	local byId, needed = {}, {}
	for _, q in ipairs(base.quests) do
		byId[q.id] = q
		if not wing.quests or wing.quests[q.id] then
			p.quests[#p.quests + 1] = q
			for _, id in ipairs(q.chain or {}) do needed[id] = true end
		end
	end
	for id in pairs(needed) do p.chain[id] = base.chain[id] or byId[id] end
	for _, b in ipairs(base.bosses) do
		if wing.entranceOnly or (wing.npcs and wing.npcs[b.npc])
			or (wing.objects and wing.objects[b.object]) or (wing.encounters and wing.encounters[b.encounter]) then
			p.bosses[#p.bosses + 1] = b
		end
	end
	-- Keep the original order as the saved kill ID, even when a wing has its own encounter sequence.
	if wing.activity or wing.base then
		sort(p.bosses, function(a, b)
			local left, right = wing.npcs[a.npc], wing.npcs[b.npc]
			if left and right then return left < right end
			if left or right then return left ~= nil end
			return wing.objects[a.object] < wing.objects[b.object]
		end)
	end
	for _, a in ipairs(base.attunement) do
		if not wing.attunements or wing.attunements[a.id] then p.attunement[#p.attunement + 1] = a end
	end
	base.wings[key] = p
	return p
end

-- The open page holds translated names: decode it again after the names
-- pack arrives late, or when a name it carries is learned anew.
ns.On("NAMES_LOADED", function() openKey, openPage = nil, nil end)
ns.On("NAME_LEARNED", function(_, id)
	local src = openKey and sources[openKey]
	if type(src) ~= "string" then return end
	for _, field in ipairs({ "id=", "npc=", "object=" }) do
		if find(src, field .. id .. ",", 1, true) or find(src, field .. id .. "}", 1, true) then
			openKey, openPage = nil, nil
			return
		end
	end
end)

---------------------------------------------------------------------------
-- Reading
---------------------------------------------------------------------------

-- The instance's name and its zone's in the client's language (Names: the
-- names pack's Map.csv name, the client's map name), else the data's English.
-- The entrance for this character: the Alliance's own way in (`A`, the
-- City of Dalaran) for an Alliance character, else the one way in; where the
-- instance has other doors open to both sides (`doors`: Blackrock Mountain's
-- Searing Gorge and Burning Steppes doors), the one nearest the player on
-- their continent (#3348: a player in Burning Steppes was walked through the
-- mountain to the Searing Gorge door and back in). Elsewhere, the main door.
-- `wings` (a wing, or a set { [wing] = true }): only the doors of those wings
-- (a door's `wing`: Dire Maul's portals, #5460: Lethtendris is behind the
-- East portal, not the North one by the main point), the nearest of them
-- when several; none of them a door of those wings: every door, as without.
local function ofWings(d, wings)
	local w = d.wing
	return w ~= nil and (w == wings or (type(wings) == "table" and wings[w] == true))
end

local function entranceOf(s, wings, matchOnly)
	local e = s.entrance
	if not matchOnly and e and e.A and ns.Compat.GetPlayerFaction() == "Alliance" then return e.A end
	if not (e and type(e.doors) == "table" and e.doors[1]) then
		if not matchOnly or (e and ofWings(e, wings)) then return e end
		return nil
	end
	local only = wings ~= nil and ofWings(e, wings)
	if wings ~= nil and not only then
		for _, d in ipairs(e.doors) do
			if ofWings(d, wings) then only = true break end
		end
	end
	if matchOnly and not only then return nil end
	local C = ns.Compat
	local pc, px, py = C.GetPlayerWorldPosition()
	local first, best, bestD = nil, nil, nil
	local function try(d)
		if only and not ofWings(d, wings) then return end
		first = first or d
		if not pc then return end
		local c, wx, wy = C.MapToWorld(d.map, d.x, d.y, d.f)
		if c ~= pc then return end
		local dd = (wx - px) * (wx - px) + (wy - py) * (wy - py)
		if not bestD or dd < bestD then best, bestD = d, dd end
	end
	try(e)
	for _, d in ipairs(e.doors) do try(d) end
	return best or first
end

local function portal(key, s, wings)
	local shared = Dungeons.SharedPortals and Dungeons.SharedPortals[key]
	-- Older packs point to the mountain approaches, before the shared portal floor was known.
	if shared and not (s.entrance and s.entrance.z) then return shared end
	return entranceOf(s, wings)
end

local function wingEntrance(s, wing)
	local e = wing.entrance
	if not e then return nil end
	local recorded = entranceOf(s, wing.codexWing or wing.base or wing.id, true)
	if not recorded then return e end
	local point = {}
	for k, v in pairs(e) do point[k] = v end
	for k, v in pairs(recorded) do point[k] = v end
	return point
end

-- Instances whose way in lies in one faction's land (Fitz, 2026-11-07): the
-- other faction has to get through that land. side: whose land it is; text:
-- what the other faction is told. The city dungeons among them are that
-- faction's only (Engine.EnemyCityDungeon, Fitz, 2026-11-14).
local TERRITORY = {
	["ruins-of-lordaeron"] = { side = "H", text = L["Entrance in Horde territory (outside the Undercity)"] },
	["the-hall-of-thanes"] = { side = "A", text = L["Entrance in Alliance territory (in Ironforge)"] },
	["ragefire-chasm"] = { side = "H", text = L["Entrance in Horde territory (in Orgrimmar)"] },
	["stormwind-stockade"] = { side = "A", text = L["Entrance in Alliance territory (in Stormwind)"] },
}

-- The warning for side `side` ("A" | "H"; nil: this character's) when the
-- instance's way in lies in the other faction's land, else nil.
function Dungeons.EnemyEntrance(key, side)
	local t = key and TERRITORY[key]
	if not t then return nil end
	if side == nil then
		local f = ns.Compat.GetPlayerFaction()
		side = f == "Alliance" and "A" or f == "Horde" and "H" or nil
	end
	if side == nil or side == t.side then return nil end
	return t.text
end

function Dungeons.EnemyCapital(key, side)
	local E = ns.Engine
	if key and (side == "A" or side == "H") and E and E.EnemyCityDungeon and E.EnemyCityDungeon(key, side) then return true end
	return nil
end

local function summary(key, s)
	local N = ns.Names
	local localised = N and N.Localised and N.Localised()
	local zoneName = s.zoneName
	if localised and s.zone then zoneName = ns.Compat.MapName(s.zone) or zoneName end
	return {
		key = key, name = (localised and s.map and N.Instance(s.map)) or s.name or key, kind = s.kind or "dungeon", forever = s.forever and true or false,
		minLevel = s.minLevel, maxLevel = s.maxLevel, floor = s.floor or s.minLevel, players = s.players, playersMax = s.playersMax,
		map = s.map, zone = s.zone, zoneName = zoneName,
		entrance = portal(Dungeons.ParentKey(key), s),
		quests = { A = s.quests and s.quests.A or 0, H = s.quests and s.quests.H or 0 }, bosses = s.bosses or 0,
		attune = { A = s.attune and s.attune.A or 0, H = s.attune and s.attune.H or 0 },
	}
end

local function wingName(parent, name, wing, english)
	local label = english and wing.name or L[wing.name]
	if parent == "blackrock-spire" then return label .. " " .. name end
	return name .. (wing.activity and ": " or " — ") .. label
end

function Dungeons.List(split)
	if not ready() then return {} end
	local out = {}
	for key, s in pairs(summaries) do
		local wings = split and Dungeons.Wings(key)
		if wings and wings[1].activity and sources[key] then
			for _, wing in ipairs(wings) do
				if wing.activity then
					out[#out + 1] = Dungeons.Get(wing.key)
					Dungeons.BestAt(wing.key)
				end
			end
		else
			out[#out + 1] = summary(key, s)
		end
	end
	sort(out, function(a, b)
		local la, lb = a.minLevel or 99, b.minLevel or 99
		if la ~= lb then return la < lb end
		local na, nb = a.parentName or a.name, b.parentName or b.name
		if na ~= nb then return na < nb end
		if a.activity and b.activity then return a.activity < b.activity end
		if a.name ~= b.name then return a.name < b.name end
		return a.key < b.key
	end)
	return out
end

function Dungeons.Get(key)
	local wing, parent = wingOf(key)
	local s = key ~= nil and ready() and summaries[parent or key]
	if not s then return nil end
	local d = summary(key, s)
	if not wing then
		if Dungeons.ExtraWingBosses and Dungeons.ExtraWingBosses[key] then
			local p = page(key)
			if p then d.bosses = #p.bosses end
		end
		return d
	end
	d.parentName = d.name
	d.name = wingName(parent, d.name, wing)
	d.activity = wing.activity
	d.floor = wing.minLevel or d.floor
	d.entrance = wingEntrance(s, wing) or d.entrance
	d.access = wing.access
	d.minLevel, d.maxLevel = wing.minLevel or d.minLevel, wing.maxLevel or d.maxLevel
	d.players, d.playersMax = wing.players or d.players, wing.players or d.playersMax
	local p = page(key)
	if p then
		d.quests, d.attune, d.bosses = { A = 0, H = 0 }, { A = 0, H = 0 }, #p.bosses
		for _, q in ipairs(p.quests) do
			if q.faction ~= "H" then d.quests.A = d.quests.A + 1 end
			if q.faction ~= "A" then d.quests.H = d.quests.H + 1 end
		end
		for _, a in ipairs(p.attunement) do
			if a.faction ~= "H" then d.attune.A = d.attune.A + 1 end
			if a.faction ~= "A" then d.attune.H = d.attune.H + 1 end
		end
	end
	return d
end

function Dungeons.ForMap(mapID)
	if type(mapID) ~= "number" or not ready() then return nil end
	for key, s in pairs(summaries) do
		if s.map == mapID then return key end
	end
	return nil
end

-- The level a dungeon suits best (a player asked why Uldaman, 35-47, was "for
-- your level" at 35, where most of it suits ~42). The players' side of the
-- bosses: one level under their median, which lands where a run fits
-- (Deadmines 19, Uldaman 43, Zul'Farrak 45, Blackrock Depths 54). A source
-- counts only when it falls inside the range: the City of Dalaran (28-60)
-- has one level 63 boss and reads its quests instead. Worked out from the
-- page source once per dungeon, without decoding names.
local function median(t)
	local n = #t
	if n == 0 then return nil end
	sort(t)
	if n % 2 == 1 then return t[(n + 1) / 2] end
	return (t[n / 2] + t[n / 2 + 1]) / 2
end

local function pageFacts(key)
	if key == openKey then return openPage end
	local src = sources[key]
	if type(src) ~= "string" then return nil end
	local fn = loadstring(src, "=Dungeons:" .. tostring(key))
	if not fn then return nil end
	setfenv(fn, {})
	local ok, p = pcall(fn)
	return ok and type(p) == "table" and p or nil
end

local function deriveBestAt(key, s, p)
	local lo, hi = s.minLevel, s.maxLevel or s.minLevel
	if type(lo) ~= "number" then return nil end
	-- From the floor up (the level its run in the route starts at): a dungeon never suits best below it.
	if type(s.floor) == "number" then lo = math.max(lo, math.ceil(s.floor)) end
	if hi <= lo then return lo end
	p = p or pageFacts(key)
	local encounters, bosses, quests = {}, {}, {}
	for _, b in ipairs(p and p.bosses or {}) do
		if type(b.level) == "number" then
			bosses[#bosses + 1] = b.level
			if not b.role then encounters[#encounters + 1] = b.level end
		end
	end
	for _, q in ipairs(p and p.quests or {}) do
		if type(q.level) == "number" and q.level > 0 then quests[#quests + 1] = q.level end
	end
	local function inside(m, under)
		if not m then return nil end
		local v = floor(m + 0.5) - under
		return v >= lo and v <= hi and v or nil
	end
	return inside(median(encounters), 1) or inside(median(bosses), 1) or inside(median(quests), 0) or floor((lo + hi) / 2)
end

function Dungeons.BestAt(key)
	local wing, parent = wingOf(key)
	if wing and wing.entranceOnly then return Dungeons.BestAt(parent) end
	local s = key ~= nil and ready() and summaries[parent or key]
	if not s then return nil end
	local v = bestAt[key]
	if v == nil then
		if wing and wing.minLevel then s = wing end
		v = deriveBestAt(key, s, wing and page(key)) or false
		bestAt[key] = v
	end
	return v or nil
end

function Dungeons.EntranceFor(key, wings)
	local wing, parent = wingOf(key)
	local s = key ~= nil and ready() and summaries[parent or key]
	if not s then return nil end
	if wing then return wingEntrance(s, wing) or portal(parent, s) end
	return portal(key, s, wings)
end

function Dungeons.Entrance(key, wings)
	local e = Dungeons.EntranceFor(key, wings)
	if not e then return nil end
	return e.map, e.x, e.y, e.f
end

function Dungeons.WingOf(kind, id)
	local C = ns.Codex
	local rec = C and id and (kind == "npc" and C.Npc and C.Npc(id) or kind == "object" and C.Object and C.Object(id)) or nil
	return rec and rec.wing or nil
end

function Dungeons.Quests(key, faction)
	local p = page(key)
	if not p then return {} end
	local out = {}
	for _, q in ipairs(p.quests) do
		if faction == nil or q.faction == nil or q.faction == faction then out[#out + 1] = q end
	end
	return out
end

function Dungeons.Quest(key, id, listedOnly)
	local p = page(key)
	if not (p and id) then return nil end
	for _, q in ipairs(p.quests) do if q.id == id then return q end end
	if not listedOnly then return p.chain[id] end
end

local WHO_WHY = { class = true, race = true }
function Dungeons.QuestFor(q)
	if type(q) ~= "table" or not q.id then return nil end
	local Lk, C = ns.Lookup, ns.Codex
	local rec = C and C.Quest and C.Quest(q.id)
	local who = rec and Lk and Lk.QuestFor and Lk.QuestFor(rec)
	if not who and not rec and type(q.classes) == "table" and #q.classes > 0 then who = { classes = q.classes } end
	if not who then return nil end
	local p = Lk and Lk.PlayerInfo and Lk.PlayerInfo()
	local why
	if rec and p then
		why = Lk.QuestBlock(rec, p)
		if not WHO_WHY[why] then why = nil end
	elseif p and who.classes then
		why = "class"
		for _, c in ipairs(who.classes) do if c == p.class then why = nil end end
	end
	return who, why
end

function Dungeons.Bosses(key)
	local p = page(key)
	return p and p.bosses or {}
end

-- The wings of instance `key` page quest q is done in (Dire Maul's East, West, North, #5460): those of its kill and
-- talk NPCs and objects, of its items' droppers placed in the instance, and of the page's bosses tied to it, where the
-- Codex knows them; nil when none is known.
function Dungeons.QuestWings(key, q)
	local C = ns.Codex
	if not (C and type(q) == "table") then return nil end
	local wing, parent = wingOf(key)
	if wing and (wing.activity or wing.base) then
		if wing.quests[q.id] then return { [wing.codexWing or wing.base or wing.id] = true } end
		return nil
	end
	key = parent or key
	local out
	local function add(kind, id)
		local rec = id and (kind == "npc" and C.Npc(id) or kind == "object" and C.Object(id)) or nil
		if rec and rec.wing and rec.instance == key then
			out = out or {}
			out[rec.wing] = true
		end
	end
	for _, o in ipairs(q.objectives or {}) do
		if o.k == "kill" or o.k == "talk" then
			add("npc", o.id)
		elseif o.k == "object" then
			add("object", o.id)
		elseif o.k == "item" and o.id then
			local item = C.Item(o.id)
			for _, src in ipairs(item and item.sources or {}) do
				if src.type == "drop" then add("npc", src.npc) elseif src.type == "object" then add("object", src.object) end
			end
		end
	end
	for _, b in ipairs(Dungeons.Bosses(key)) do
		for _, bq in ipairs(b.quests or {}) do
			if bq.id == q.id then
				if b.npc then add("npc", b.npc) else add("object", b.object) end
			end
		end
	end
	return out
end

-- A quest's objective line in the client's language, one objective a line,
-- composed from the page's objective facts (quest.objectives = { { k, id, n,
-- name } }): "Kill 15 <npc>", "Collect 8 <item>", "Use <object>" with the
-- names from Polestar.Names, else the data's English. Objectives without an
-- id (escorts, events) read the quest's objective summary from the names
-- pack ("objective") once, else each its English text. A page built before
-- the objective facts (an older Codex pack) keeps its English line
-- (quest.objective). nil: none.
local OBJECTIVE = {
	kill = { L["Kill %s"], L["Kill %d %s"], "npc" },
	item = { L["Collect %s"], L["Collect %d %s"], "item" },
	object = { L["Use %s"], nil, "object" },
	talk = { L["Speak with %s"], nil, "npc" },
}

-- The quest text tokens a summary keeps: $B a line break (a space here),
-- $N name, $C class, $R race, $G male:female;
local function fill(s)
	local name = UnitName and UnitName("player") or ""
	local class = UnitClass and UnitClass("player") or ""
	local race = UnitRace and UnitRace("player") or ""
	local female = UnitSex and UnitSex("player") == 3
	s = gsub(gsub(s, "%s*%$[Bb]%s*", " "), "  +", " ")
	s = gsub(s, "%$[Gg]%s*([^:;]*):([^;]*);", function(m, f) return female and f or m end)
	s = gsub(s, "%$([NnCcRr])", function(t)
		t = lower(t)
		return t == "n" and name or t == "c" and class or race
	end)
	return s
end

function Dungeons.ObjectiveFilter(key, id, count)
	local wing = wingOf(key)
	local visible = wing and wing.objectives and wing.objectives[id]
	if visible then
		for i = 1, count do if visible[i] then return visible end end
	end
end

function Dungeons.ObjectiveText(q, key)
	local list = type(q) == "table" and q.objectives
	if type(list) ~= "table" or #list == 0 then
		return type(q) == "table" and type(q.objective) == "string" and q.objective ~= "" and q.objective or nil
	end
	local visible = Dungeons.ObjectiveFilter(key, q.id, #list)
	if visible then
		local scoped = {}
		for i, o in ipairs(list) do
			if visible[i] then scoped[#scoped + 1] = o end
		end
		list = scoped
	end
	local N = ns.Names
	local lines, summaryDone = {}, false
	for _, o in ipairs(list) do
		local f = OBJECTIVE[o.k]
		if f then
			local name = (N and N.Get(f[3], o.id)) or o.name or ""
			lines[#lines + 1] = (o.n and f[2]) and format(f[2], o.n, name) or format(f[1], name)
		elseif not summaryDone then
			local text = not visible and N and N.Get("objective", q.id)
			if text then
				summaryDone = true
				lines[#lines + 1] = fill(text)
			elseif o.name then
				local count = o.k == "event" and o.n
				lines[#lines + 1] = type(count) == "number" and count > 1 and format("%s ×%d", o.name, count) or o.name
			end
		end
	end
	if #lines == 0 then return nil end
	return table.concat(lines, "\n")
end

function Dungeons.Attunements(key, faction)
	local p = page(key)
	if not p then return {} end
	local out = {}
	for _, a in ipairs(p.attunement) do
		if not faction or not a.faction or a.faction == faction then out[#out + 1] = a end
	end
	return out
end

function Dungeons.Matches(d, want)
	if find(lower(d.name), want, 1, true) or d.key == want then return true end
	local wing, parent = wingOf(d.key)
	if wing and wing.aliases and wing.aliases[want] then return true end
	local s = summaries[parent or d.key]
	local en = s and (s.name or parent or d.key)
	if not en then return false end
	if wing then
		if find(lower(en .. " " .. wing.name), want, 1, true) then return true end
		en = wingName(parent, en, wing, true)
	end
	return find(lower(en), want, 1, true) ~= nil
end

-- By name in the client's language or in English, or by key.
function Dungeons.Find(text)
	if type(text) ~= "string" or text == "" then return nil end
	local want, hit = lower(text), nil
	for _, d in ipairs(Dungeons.List()) do
		local n, en = lower(d.name), lower(summaries[d.key].name or d.key)
		if n == want or en == want or d.key == want then return d.key end
		if not hit and Dungeons.Matches(d, want) then hit = d.key end
		for _, wing in ipairs(Dungeons.Wings(d.key) or {}) do
			local name = wingName(d.key, d.name, wing)
			if wing.key == want or lower(name) == want or (wing.aliases and wing.aliases[want])
				or lower(en .. " " .. wing.name) == want then return wing.key end
			if not hit and Dungeons.Matches({ key = wing.key, name = name }, want) then hit = wing.key end
		end
	end
	return hit
end

---------------------------------------------------------------------------
-- Acting
---------------------------------------------------------------------------

function Dungeons.Open(key)
	if not enabled() then
		ns.Print(L["Dungeons are turned off (Settings > Discovery > Lookup)."])
		return false
	end
	ns.Fire("SHOW_DUNGEON", key)
	return true
end

-- The arrow to `point`. `stop`: Nav.SetTarget's stop kind; "dungeon" (an
-- entrance) makes it a trip (Nav.StartTrip, "Back to the guide" on the way)
-- that ends through the instance's portal (#1686), labelled `what`
-- ("Dungeon", "Raid"). `warning`: the line the arrow shows under the label
-- (Dungeons.EnemyEntrance). A point's `z` (an entrance's door floor, where floors stack: the Excavation Site's door
-- over Thelgen Rock) goes to the arrow, so its walk ends at the door. Any other point (a giver, a turn-in) stays the
-- arrow's until the step changes, as a point set on the map does.
function Dungeons.GuideToPoint(point, label, stop, warning, what)
	local Nav = ns.Nav
	if not (type(point) == "table" and point.map and point.x and point.y and Nav and Nav.SetTarget) then return false end
	local t = Nav.SetTarget(point.map, point.x, point.y, label or point.name, point.f, stop, type(point.z) == "number" and point.z or nil, warning)
	if not t then return false end
	if stop == "dungeon" then Nav.StartTrip(t, label or point.name, what or L["Dungeon"], "instance") end
	return true
end

function Dungeons.GuideTo(key, entrance)
	local d = Dungeons.Get(key)
	local e = entrance or (d and d.entrance)
	if not (d and e) then return false end
	local access = e.access or d.access
	local warning = access and L[access] or Dungeons.EnemyEntrance(key)
	return Dungeons.GuideToPoint(e, e.name and L[e.name] or d.name, "dungeon", warning, d.kind == "raid" and L["Raid"] or L["Dungeon"])
end

-- Through Compat.OpenWorldMap: the client's C_Map opener, never in combat
-- (the global OpenWorldMap taints the map: NAV_QA C3). The entrance gets its
-- own pin there, in focus, until the map closes (Maps.ShowDungeonEntrance,
-- #2780: the map opened on the zone with nothing to say where the way in is).
function Dungeons.ShowOnMap(key, entrance)
	local d = Dungeons.Get(key)
	local e = entrance or (d and d.entrance)
	if not (e and e.map) then return false end
	local opened = ns.Compat.OpenWorldMap(e.map)
	local M = ns.Maps
	if opened and M and M.ShowDungeonEntrance then
		local label = e.name and L[e.name] or (d and d.name)
		M.ShowDungeonEntrance(Dungeons.ParentKey(key), e.map, e.x, e.y, e.f, e.z, label)
	end
	return opened
end

ns.RegisterCommand("dungeons", function(rest)
	Dungeons.Open(rest ~= "" and Dungeons.Find(rest) or nil)
end, L["Dungeon quests, bosses and entrances"])
