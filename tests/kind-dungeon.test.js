'use strict';
// The dungeon kind (docs/DESIGN.md, "The Guide Window" and "The Dungeon Tracker"): outside, the window's
// regions (Core/KindDungeon.lua: the picture and name, one line only under the dungeon's floor, the way in
// with a key still missing; no range chip, group row or "Quests for the run"); inside, the run
// (Dungeons/Run.lua: the bosses that died, "Loot <item> from <boss>" until it is in the bags, three
// minutes pass or the next boss is pulled) and the tracker (UI/DungeonTracker.lua: only the quests here and
// what to loot, no boss list; it shows while the guide window waits out the dungeon, docks into the window
// when that is shown, hides on leaving, and is not there when nothing here is for a quest).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A Wailing Caverns of our own: two bosses with encounter ids, one (Skum) without, one optional.
const WORLD = `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 19, "Tauren", "Tauren", "Horde"
w.class, w.className = "WARRIOR", "WARRIOR"
w.addMap(1413, { name = "The Barrens", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1456, { name = "Thunder Bluff", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.moveTo(1413, 52, 30)
local Z = { [1413] = "bar", [1456] = "tb" }
Polestar.TravelCost = function(a, b)
	local za, zb = Z[a.map], Z[b.map]
	if not (za and zb) then return nil end
	if za == zb then return 5 + 4 * (math.abs(a.x - b.x) + math.abs(a.y - b.y)) end
	return 900
end
local NPCS = {
	[3446] = { id = 3446, name = "Ebru", faction = "H", spawns = { { map = 1413, x = 46, y = 36 } } },
	[5767] = { id = 5767, name = "Nara Wildmane", faction = "H", spawns = { { map = 1456, x = 75, y = 31 } } },
}
local QUESTS = {
	[1486] = { id = 1486, title = "Deviate Hides", level = 22, minLevel = 17, faction = "H",
		start = { npc = { 3446 }, object = {}, item = {} }, ["end"] = { npc = { 3446 }, object = {} },
		objectives = { { type = "item", id = 6443, count = 20, text = "Deviate Hide" } }, pre = {}, preAny = {} },
	[914] = { id = 914, title = "Leaders of the Fang", level = 22, minLevel = 18, faction = "H",
		start = { npc = { 5767 }, object = {}, item = {} }, ["end"] = { npc = { 5767 }, object = {} },
		objectives = { { type = "item", id = 9738, count = 1, text = "Gem of Cobrahn" }, { type = "item", id = 9739, count = 1, text = "Gem of Anacondra" } },
		pre = {}, preAny = {} },
	[1491] = { id = 1491, title = "Smart Drinks", level = 18, minLevel = 13, faction = "H",
		start = { npc = { 3446 }, object = {}, item = {} }, ["end"] = { npc = { 3446 }, object = {} },
		objectives = { { type = "item", id = 5056, count = 6, text = "Wailing Essence" } }, pre = {}, preAny = {} },
	[7001] = { id = 7001, title = "Skum's Fin", level = 20, minLevel = 15, faction = "H",
		start = { npc = { 3446 }, object = {}, item = {} }, ["end"] = { npc = { 3446 }, object = {} },
		objectives = { { type = "kill", id = 3674, count = 1, text = "Skum" } }, pre = {}, preAny = {} },
}
local PAGE = {
	key = "wailing-caverns", name = "Wailing Caverns", map = 43, minLevel = 17, maxLevel = 24, floor = 17, players = 5,
	zone = 1413, zoneName = "The Barrens", entrance = { map = 1413, x = 46.0, y = 36.0 },
	quests = {
		{ id = 1486, title = "Deviate Hides", faction = "Horde", level = 22, minLevel = 17, chain = {},
			objectives = { { k = "item", id = 6443, n = 20, name = "Deviate Hide" } } },
		{ id = 914, title = "Leaders of the Fang", faction = "Horde", level = 22, minLevel = 18, chain = {},
			objectives = { { k = "item", id = 9738, n = 1, name = "Gem of Cobrahn" }, { k = "item", id = 9739, n = 1, name = "Gem of Anacondra" } } },
		{ id = 1491, title = "Smart Drinks", faction = "Horde", level = 18, minLevel = 13, chain = {},
			objectives = { { k = "item", id = 5056, n = 6, name = "Wailing Essence" } } },
	},
}
local BOSSES = {
	{ order = 1, name = "Lady Anacondra", npc = 3671, encounter = 585, quests = { { id = 914, how = "item", item = 9739, itemName = "Gem of Anacondra" } } },
	{ order = 2, name = "Lord Cobrahn", npc = 3669, encounter = 586, quests = { { id = 914, how = "item", item = 9738, itemName = "Gem of Cobrahn" } } },
	{ order = 3, name = "Skum", npc = 3674 },
	{ order = 4, name = "Mutanus the Devourer", npc = 3654, encounter = 593, quests = { { id = 6981, how = "starts", item = 10441, itemName = "Glowing Shard" } } },
	{ order = 5, name = "Deviate Faerie Dragon", npc = 5912, role = "rare" },
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Load = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end
local BY_ID = {}
for _, q in ipairs(PAGE.quests) do BY_ID[q.id] = q end
local D = Polestar.Dungeons
D.Load = function() return true end
D.Get = function(key) return key == PAGE.key and PAGE or nil end
D.List = function() return { PAGE } end
D.ForMap = function(map) return map == 43 and PAGE.key or nil end
D.Find = function(t) return (t == PAGE.name or t == PAGE.key) and PAGE.key or nil end
D.Quests = function(key) return key == PAGE.key and PAGE.quests or {} end
D.Quest = function(key, id) return key == PAGE.key and BY_ID[id] or nil end
D.Bosses = function(key) return key == PAGE.key and BOSSES or {} end
D.BestAt = function() return 20 end
D.Entrance = function() return 1413, 46.0, 36.0 end
D.Attunements = function() return ATTUNE or {} end
D.AttunementState = function(a) return { done = a.done } end
-- Inside: the stub's IsInInstance, and the instance's map.
Polestar.Compat.GetInstanceMapID = function() return w.inInstance and 43 or nil end
function enter()
	w.inInstance = true
	stub.fire("PLAYER_ENTERING_WORLD", false, false)
	stub.advance(0.3)
end
function leave()
	w.inInstance = false
	stub.fire("PLAYER_ENTERING_WORLD", false, false)
	stub.advance(0.3)
end
`;

const run = (script, opts = {}) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: WORLD + script, ...opts }).emitted;

test('inside: a boss with an encounter id dies, its gem is a loot reminder until the gem is in the bags', () => {
	const [m0, m1, m2] = run(`
w.onQuest(914, { { text = "Gem of Cobrahn: 0/1", type = "item", required = 1 }, { text = "Gem of Anacondra: 0/1", type = "item", required = 1 } }, "Leaders of the Fang")
enter()
local R = Polestar.Dungeons.Run
local function pick(m)
	local loot = {}
	for _, e in ipairs(m.loot) do loot[#loot + 1] = e.itemName .. " from " .. e.boss .. " for " .. e.questTitle end
	local o = {}
	for _, q in ipairs(m.quests) do for _, x in ipairs(q.objectives) do o[#o + 1] = x.text .. " " .. x.cur .. "/" .. x.max .. " " .. tostring(x.boss) .. (x.pending and " pending" or "") end end
	return { loot = loot, obj = o, bossList = m.bosses ~= nil or m.bossesDone ~= nil or m.bossesTotal ~= nil }
end
emit(pick(R.Model()))
stub.fire("ENCOUNTER_END", 586, "Lord Cobrahn", 1, 5, 1)
emit(pick(R.Model()))
w.items[9738] = 1
stub.fire("BAG_UPDATE_DELAYED")
emit(pick(R.Model()))
`);
	assert.equal(m0.bossList, false, 'no boss list or boss count in the model: the tracker is only the quests here');
	assert.deepEqual(m0.obj, ['Gem of Cobrahn 0/1 Lord Cobrahn', 'Gem of Anacondra 0/1 Lady Anacondra']);
	assert.deepEqual(m1.loot, ['Gem of Cobrahn from Lord Cobrahn for Leaders of the Fang']);
	assert.ok(m1.obj.includes('Gem of Cobrahn 0/1 Lord Cobrahn pending'));
	assert.equal(Object.keys(m2.loot).length, 0, 'looted: the reminder goes');
});

test('inside: the reminder goes after three minutes, or when the next boss is pulled; a boss without an encounter id dies by UNIT_DIED', () => {
	const [timed, pulled, skum] = run(`
w.onQuest(914, { { text = "Gem of Cobrahn: 0/1", type = "item", required = 1 }, { text = "Gem of Anacondra: 0/1", type = "item", required = 1 } }, "Leaders of the Fang")
w.onQuest(7001, { { text = "Skum slain: 0/1", type = "monster", required = 1 } }, "Skum's Fin")
enter()
local R = Polestar.Dungeons.Run
stub.fire("ENCOUNTER_END", 586, "Lord Cobrahn", 1, 5, 1)
stub.advance(181)
emit(#R.Model().loot)
stub.fire("ENCOUNTER_END", 585, "Lady Anacondra", 1, 5, 1)
local before = #R.Model().loot
stub.fire("ENCOUNTER_START", 593, "Mutanus the Devourer", 1, 5)
emit({ before = before, after = #R.Model().loot })
stub.fire("UNIT_DIED", "Creature-0-1-43-1-3674-000000AB")
local dead = Polestar.CharState().dungeonRun.dead
emit({ skum = dead[3] or false, anacondra = dead[1] or false })
`);
	assert.equal(timed, 0);
	assert.deepEqual(pulled, { before: 1, after: 0 });
	assert.deepEqual(skum, { skum: true, anacondra: true });
});

// Forever closes the combat log to addons: registering COMBAT_LOG_EVENT_UNFILTERED drew the game's "Polestar has
// been blocked from an action only available to the Blizzard UI" on entering Uldaman (0.4.4: a boss without an
// encounter id listened for its death there), with or without a quest held.
test('entering a dungeon with a boss without an encounter id registers no event the game forbids', () => {
	const [held, none] = run(`
w.onQuest(914, { { text = "Gem of Cobrahn: 0/1", type = "item", required = 1 }, { text = "Gem of Anacondra: 0/1", type = "item", required = 1 } }, "Leaders of the Fang")
enter()
emit(table.concat(stub.forbidden, ", "))
leave()
w.abandon(914)
enter()
emit(table.concat(stub.forbidden, ", "))
`);
	assert.equal(held, '', 'with a quest held for the run');
	assert.equal(none, '', 'with none');
});

test('inside: no quest held for the instance, no tracker; the kills are kept over a reload of the same run', () => {
	const out = run(`
enter()
local R = Polestar.Dungeons.Run
emit(R.Model() == nil)
w.onQuest(914, { { text = "Gem of Cobrahn: 0/1", type = "item", required = 1 }, { text = "Gem of Anacondra: 0/1", type = "item", required = 1 } }, "Leaders of the Fang")
stub.fire("ENCOUNTER_END", 585, "Lady Anacondra", 1, 5, 1)
stub.fire("PLAYER_ENTERING_WORLD", false, true)
stub.advance(0.3)
emit(Polestar.CharState().dungeonRun.dead[1] or false)
`);
	assert.deepEqual(out, [true, true]);
});

test('inside: a boss checkmark survives re-entry to the same copy and a UI reload', () => {
	const out = run(`
local R, m = Polestar.Dungeons.Run, stub.maps
Polestar.Set("maps.instances", true)
local function targets(first, second)
	w.units.target = first
	stub.fire("PLAYER_TARGET_CHANGED")
	w.units.target = second
	stub.fire("PLAYER_TARGET_CHANGED")
end
m.enter(PAGE.name, PAGE.map)
targets("Creature-0-1-43-100-3671-000000AA", "Creature-0-1-43-100-3669-000000AB")
stub.fire("ENCOUNTER_END", 585, "Lady Anacondra", 1, 5, 1)
emit(R.IsDefeated(1))
m.leave()
m.jump(60)
m.enter(PAGE.name, PAGE.map)
targets("Creature-0-1-43-100-3671-000000AC", "Creature-0-1-43-100-3669-000000AD")
emit(R.IsDefeated(1))
stub.fire("PLAYER_ENTERING_WORLD", false, true)
stub.advance(0.3)
emit(R.IsDefeated(1))
`, { stubs: ['stub_world.lua', 'stub_maps.lua'] });
	assert.deepEqual(out, [true, true, true]);
});

test('inside: only a confirmed localized reset clears boss checkmarks with the instance counter disabled', () => {
	const [afterOther, afterReset] = run(`
local R, m = Polestar.Dungeons.Run, stub.maps
local name = "Die Höhlen des Wehklagens"
Polestar.Set("maps.instances", false)
m.enter(name, PAGE.map)
stub.fire("ENCOUNTER_END", 585, "Lady Anacondra", 1, 5, 1)
m.leave()
stub.fire("CHAT_MSG_SYSTEM", "Der Flammenschlund wurde zurückgesetzt.")
stub.fire("CHAT_MSG_SYSTEM", name .. " konnte nicht zurückgesetzt werden.")
m.jump(60)
m.enter(name, PAGE.map)
emit(R.IsDefeated(1))
m.leave()
stub.fire("CHAT_MSG_SYSTEM", name .. " wurde zurückgesetzt.")
m.jump(60)
m.enter(name, PAGE.map)
emit({ defeated = R.IsDefeated(1), counted = Polestar.Maps.GetInstanceStatus().inHour })
`, { stubs: ['stub_world.lua', 'stub_maps.lua'], before: 'INSTANCE_RESET_SUCCESS = "%s wurde zurückgesetzt."' });
	assert.equal(afterOther, true);
	assert.deepEqual(afterReset, { defeated: false, counted: 0 });
});

test('inside: pulling a previously defeated boss clears inherited checks without a confirmed copy', () => {
	const out = run(`
local R = Polestar.Dungeons.Run
Polestar.Set("maps.instances", false)
enter()
stub.fire("ENCOUNTER_END", 585, "Lady Anacondra", 1, 5, 1)
leave()
enter()
emit(R.IsDefeated(1))
stub.fire("ENCOUNTER_END", 586, "Lord Cobrahn", 1, 5, 1)
stub.fire("ENCOUNTER_START", 585, "Lady Anacondra", 1, 5)
emit({ R.IsDefeated(1), R.IsDefeated(2) })
`);
	assert.deepEqual(out, [true, [false, true]]);
});

test('inside: a late instance copy change keeps only kills observed during the current visit', () => {
	const [before, after] = run(`
local R, m = Polestar.Dungeons.Run, stub.maps
Polestar.Set("maps.instances", true)
local function target(guid)
	w.units.target = guid
	stub.fire("PLAYER_TARGET_CHANGED")
end
local function defeated() return { R.IsDefeated(1), R.IsDefeated(2), R.IsDefeated(3) } end
m.enter(PAGE.name, PAGE.map)
target("Creature-0-1-43-100-3671-000000AA")
target("Creature-0-1-43-100-3674-000000AB")
stub.fire("ENCOUNTER_END", 585, "Lady Anacondra", 1, 5, 1)
stub.fire("UNIT_DIED", "Creature-0-1-43-100-3674-000000AB")
m.leave()
m.jump(60)
m.enter(PAGE.name, PAGE.map)
target("Creature-0-1-43-200-3669-000000BA")
stub.fire("ENCOUNTER_END", 586, "Lord Cobrahn", 1, 5, 1)
stub.fire("UNIT_DIED", "Creature-0-1-43-200-3674-000000BB")
emit(defeated())
target("Creature-0-1-43-200-3674-000000BC")
emit(defeated())
`, { stubs: ['stub_world.lua', 'stub_maps.lua'] });
	assert.deepEqual(before, [true, true, true]);
	assert.deepEqual(after, [false, true, true]);
});

// Nothing here for a quest (none held, no loot reminder): no tracker, floating or docked, whatever the settings
// (the try builds' "Without quests too" showed the boss list alone). A boss that drops what starts a quest is quest
// information: its reminder alone shows the tracker, with no quests part.
test('inside with no quest held: no tracker, floating or docked; a "starts a quest" loot reminder alone shows it', () => {
	const [none, docked, starts] = run(`
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/barrens", pack = "test", title = "The Barrens", minLevel = 17, maxLevel = 21,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
Polestar.Engine.SetGuide("test/barrens")
Polestar.Set("trackers.dungeon.bossesAlone", true)
Polestar.Set("ui.shown", false)
enter()
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
local function shown() local T = _G.PolestarDungeonTracker; return T ~= nil and T:IsShown() end
emit({ model = Polestar.Dungeons.Run.Model() ~= nil, tracker = shown() })
Polestar.Set("ui.shown", true)
stub.advance(0.5)
GF.Render()
emit({ docked = GF.RegionShown("tracker") and true or false })
Polestar.Set("ui.shown", false)
stub.advance(0.3)
-- Mutanus drops the Glowing Shard, which starts a quest not held or done.
stub.fire("ENCOUNTER_END", 593, "Mutanus the Devourer", 1, 5, 1)
stub.advance(0.5)
local m = Polestar.Dungeons.Run.Model()
local view
for _, c in ipairs({ _G.PolestarDungeonTracker:GetChildren() }) do if rawget(c, "Label") then view = c end end
emit({ loot = m and #m.loot or 0, quests = m and #m.quests or -1, tracker = shown(), questsPart = view ~= nil and view:IsShown() })
`);
	assert.deepEqual(none, { model: false, tracker: false });
	assert.deepEqual(docked, { docked: false });
	assert.deepEqual(starts, { loot: 1, quests: 0, tracker: true, questsPart: false });
});

test('the tracker shows inside while the guide window waits out the dungeon, docks into the window when it is shown, and hides on leaving', () => {
	const out = run(`
w.onQuest(914, { { text = "Gem of Cobrahn: 0/1", type = "item", required = 1 }, { text = "Gem of Anacondra: 0/1", type = "item", required = 1 } }, "Leaders of the Fang")
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/barrens", pack = "test", title = "The Barrens", minLevel = 17, maxLevel = 21,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
Polestar.Engine.SetGuide("test/barrens")
Polestar.Set("ui.shown", true)
Polestar.Set("ui.instance", "hide")
enter()
stub.advance(0.5)
local T = _G.PolestarDungeonTracker
local GF = Polestar.UI.GuideFrame
local F = _G.PolestarGuideFrame
emit({ tracker = T and T:IsShown() or false, window = F and F:IsShown() or false })
GF.ToggleInside()
stub.advance(0.5)
GF.Render()
emit({ tracker = T:IsShown(), window = F:IsShown(), docked = GF.RegionShown("tracker") })
leave()
stub.advance(0.5)
emit({ tracker = T:IsShown() })
`);
	assert.deepEqual(out[0], { tracker: true, window: false });
	assert.deepEqual(out[1], { tracker: false, window: true, docked: true });
	assert.deepEqual(out[2], { tracker: false });
});

test('inside, the guide window hidden: a quest here used with an item in the bags puts it on the quest item button', () => {
	const [out] = run(`
QUESTS[7001].objectives[1].useItem = 5000
w.items[5000] = 1
w.onQuest(7001, { { text = "Skum slain: 0/1", type = "monster", required = 1 } }, "Skum's Fin")
Polestar.Set("ui.shown", true)
Polestar.Set("ui.instance", "hide")
enter()
stub.advance(1)
local b = _G.PolestarQuestItemButton
emit({ item = Polestar.UI.DungeonTracker.UseItem(), shown = b and b:IsShown() or false, button = b and b.itemID or false })
`);
	assert.deepEqual(out, { item: 5000, shown: true, button: 5000 });
});

test('in a fight the counts update but the tracker keeps its height until the fight ends', () => {
	const [out] = run(`
w.onQuest(914, { { text = "Gem of Cobrahn: 0/1", type = "item", required = 1 }, { text = "Gem of Anacondra: 0/1", type = "item", required = 1 } }, "Leaders of the Fang")
Polestar.Set("ui.shown", false)
enter()
stub.advance(0.5)
local T = _G.PolestarDungeonTracker
local before = T:GetHeight()
stub.inCombat = true
stub.fire("PLAYER_REGEN_DISABLED")
-- Both gems: the quest folds to one line, so the tracker would shrink.
w.progress(914, 1, 1)
w.progress(914, 2, 1)
stub.advance(0.5)
local during = T:GetHeight()
local texts = {}
for _, r in ipairs(Polestar.UI.DungeonTracker.Model().quests) do texts[#texts + 1] = tostring(r.done) end
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
stub.advance(0.5)
emit({ before = before, during = during, after = T:GetHeight(), done = table.concat(texts, ",") })
`);
	assert.equal(out.during, out.before, 'no jump mid-pull');
	assert.equal(out.done, 'true', 'the counts kept up');
	assert.ok(out.after < out.before, `shrinks once the fight ends: ${out.before} -> ${out.after}`);
});

const OUTSIDE = `
local E = Polestar.Engine
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
`;

test('outside: the pick-up guide is a dungeon guide of the picture and name and the step: no range chip, group row, "Quests for the run" or entrance region', () => {
	const [out] = run(OUTSIDE + `
Polestar.Set("ui.shown", true)
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
GF.Render() GF.Layout()
local function look()
	local shown = {}
	for _, id in ipairs({ "brief", "ready", "pickups", "entrance" }) do shown[id] = GF.RegionShown(id) end
	local texts = {}
	local function add(fs) if fs and fs:IsShown() then texts[#texts + 1] = plain(fs:GetText()) end end
	local brief, ready = GF.RegionFrame("brief"), GF.RegionFrame("ready")
	if GF.RegionShown("brief") then add(brief.Name); if brief.Line:IsShown() then add(brief.Line.Text) end end
	if GF.RegionShown("ready") then add(ready.Level.Text) end
	return { shown = shown, texts = texts }
end
local rows = {}
for _, r in ipairs(GF.rows) do
	if r:IsShown() and r.psGoal then rows[#rows + 1] = r.psGoal.t end
end
local standard = look()
local brief = GF.RegionFrame("brief")
local chip = { range = rawget(brief, "Range") ~= nil, facts = rawget(brief, "Facts") ~= nil }
Polestar.Set("ui.compact", true)
GF.Render() GF.Layout()
emit({ kind = E.GuideKind(), standard = standard, compact = look(), chip = chip, rows = rows,
	hasPickups = GF.RegionFrame("pickups") ~= nil, hasEntrance = GF.RegionFrame("entrance") ~= nil,
	models = { E.KindModel("pickups", nil, "dungeon") ~= nil, E.KindModel("entrance", nil, "dungeon") ~= nil } })
`);
	assert.equal(out.kind, 'dungeon');
	assert.deepEqual(out.standard.shown, { brief: true, ready: false, pickups: false, entrance: false }, 'level 19 is over the floor of 17: the brief alone');
	assert.deepEqual(out.compact.shown, { brief: true, ready: false, pickups: false, entrance: false });
	assert.deepEqual(out.chip, { range: false, facts: false }, 'the brief is the picture and the name alone');
	assert.equal(out.hasPickups, false);
	assert.equal(out.hasEntrance, false, 'no entrance region: the way in is the pick-up guide\'s last step');
	assert.deepEqual(out.models, [false, false], 'no pickups or entrance model any more');
	assert.deepEqual(out.standard.texts, ['Wailing Caverns']);
	for (const t of out.compact.texts) assert.doesNotMatch(t, /Quests for the run|your level|Group|best at|Level \d|Entrance/, `nothing the hub already shows: ${t}`);
	assert.ok(out.rows.length >= 1 && out.rows.every((t) => t === 'accept'), `the step's own accepts: ${out.rows}`);
});

test('outside: no ready row at or above the floor; under it, one line "Level 15: come back at 17" in Standard and Compact', () => {
	const [at, under, atFloor] = run(OUTSIDE + `
Polestar.Set("ui.shown", true)
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
local function ready()
	GF.Render() GF.Layout()
	local f = GF.RegionFrame("ready")
	return { shown = GF.RegionShown("ready"), model = E.KindModel("ready", nil, "dungeon") ~= nil,
		text = f and GF.RegionShown("ready") and plain(f.Level.Text:GetText()) or false, h = f and GF.RegionShown("ready") and f:GetHeight() or 0 }
end
emit(ready())
w.level = 15
local standard = ready()
Polestar.Set("ui.compact", true)
local compact = ready()
w.level = 17
emit({ standard = standard, compact = compact })
emit(ready())
`);
	assert.deepEqual(at, { shown: false, model: false, text: false, h: 0 }, 'level 19, floor 17');
	assert.equal(under.standard.shown, true);
	assert.equal(under.standard.text, 'Level 15: come back at 17');
	assert.equal(under.compact.shown, true);
	assert.equal(under.compact.text, 'Level 15: come back at 17');
	assert.ok(under.standard.h > 0 && under.standard.h <= 24, `one 24px line: ${under.standard.h}`);
	assert.equal(atFloor.shown, false, 'level 17 is the floor itself: not under it');
});

// Super compact (Jandro's "plain over"): the goal alone on its pill; the place and the level warning one plain line
// right over it, out of the card, "Wailing Caverns  ·  Level 15: come back at 17"; the goal's dim detail in its
// tooltip. Grow upward keeps the line right over the goal.
test('super compact: the place and level warning are one plain line right over the goal\'s pill, its detail in the tooltip', () => {
	const [compact, pill, up, slim, phase] = run(OUTSIDE + `
Polestar.Set("ui.shown", true)
w.level = 15
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
-- A detail line under the goal, as a pick-up step's "Needed for …" (UI.GoalSubline).
local subline = Polestar.UI.GoalSubline
Polestar.UI.GoalSubline = function(g, ...) return subline(g, ...) or "Needed for the run." end
local function pillOn(f) local pp = rawget(f, "psPill"); return pp and pp.ground.top:IsShown() or false end
local function first() for _, r in ipairs(GF.rows) do if r:IsShown() and r.psGoal then return r end end end
local function tip(r)
	GameTooltip:Hide(); GameTooltip.lines = {}
	r:GetScript("OnEnter")(r)
	local t = GameTooltip:IsShown() and plain(table.concat(GameTooltip.lines or {}, " / ")) or ""
	r:GetScript("OnLeave")(r)
	return t
end
Polestar.Set("ui.compact", true)
GF.Render() GF.Layout()
local r = first()
emit({ sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or "" })
local function look()
	GF.Render() GF.Layout(); stub.advance(0.5); GF.Layout()
	local brief, ready, card, body = GF.RegionFrame("brief"), GF.RegionFrame("ready"), GF.parts.card, GF.parts.body
	local _, rel, _, _, by = brief:GetPoint(1)
	local _, _, _, _, cy = card:GetPoint(1)
	local row = first()
	return { line = plain(brief.Line.Text:GetText()), ready = ready:IsShown(), out = rel == body,
		over = by - brief:GetHeight() == cy, card = pillOn(card), goal = pillOn(row),
		sub = row.Sub:IsShown(), tip = tip(row) }
end
Polestar.Set("ui.minimal", true)
Polestar.Set("ui.minimalPill", true)
emit(look())
Polestar.Set("ui.growUp", true)
emit(look())
-- The slim bar: the same, its goal's ground square.
Polestar.Set("ui.growUp", false)
Polestar.Set("ui.minimalPill", false)
emit(look())
Polestar.Set("ui.minimalPill", true)
-- At the floor: what the step does in the warning's place; the way in on the last step; Compact keeps the name.
w.level = 19
Polestar.Set("ui.growUp", false)
local phase = { pickup = look().line }
E.Goto(#E.GetGuide().steps); stub.advance(0.5)
phase.enter = look().line
Polestar.Set("ui.minimal", false)
GF.Render() GF.Layout()
phase.compact = plain(GF.RegionFrame("brief").Line.Text:GetText())
emit(phase)
`);
	assert.ok(compact.sub !== '', 'Compact: the goal has a detail line');
	for (const [name, o] of [['pill', pill], ['grow upward', up], ['slim', slim]]) {
		assert.equal(o.line, 'Wailing Caverns  ·  Level 15: come back at 17', `${name}: the place and the warning on one line`);
		assert.deepEqual([o.ready, o.out, o.over], [false, true, true], `${name}: no line of the warning's own; the line out of the card, right over it`);
		assert.deepEqual([o.card, o.goal], [false, true], `${name}: the goal on a pill of its own, the line on none`);
		assert.equal(o.sub, false, `${name}: no detail line under the goal`);
		assert.ok(o.tip.includes(compact.sub), `${name}: the detail in the goal's tooltip (${o.tip})`);
	}
	assert.deepEqual(phase, { pickup: 'Wailing Caverns  ·  Picking up quests', enter: 'Wailing Caverns  ·  Go to the dungeon', compact: 'Wailing Caverns' },
		'at the floor: what the step does after the place; Compact the name alone');
});

// The Codex's floor is to a tenth of a level (Maraudon 48.1, Gnomeregan 31.4: players' recorded entries): a level 48
// was told "Level 48: come back at 48". The line names the first whole level at or over the floor.
test('outside: a floor inside a level (17.4) is "come back at 18" under it, and no line from 18', () => {
	const [under, below, at] = run(OUTSIDE + `
PAGE.floor = 17.4
Polestar.Set("ui.shown", true)
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
local function ready()
	GF.Render() GF.Layout()
	local f = GF.RegionFrame("ready")
	return { shown = GF.RegionShown("ready"), text = f and GF.RegionShown("ready") and plain(f.Level.Text:GetText()) or false }
end
w.level = 17
emit(ready())
w.level = 15
emit(ready())
w.level = 18
emit(ready())
`);
	assert.deepEqual(under, { shown: true, text: 'Level 17: come back at 18' });
	assert.deepEqual(below, { shown: true, text: 'Level 15: come back at 18' });
	assert.deepEqual(at, { shown: false, text: false }, 'level 18 is past the floor of 17.4');
});

test('outside, Atlas: the steps before stand 3 into the room over the step\'s title under the picture and name, as on a leveling step', () => {
	const [out] = run(OUTSIDE + `
Polestar.Set("ui.shown", true)
Polestar.Set("ui.layout", "atlas")
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
E.Goto(#E.GetGuide().steps); stub.advance(0.5)
GF.Render() GF.Layout(); stub.advance(1); GF.Layout()
local last = Polestar.Theme.GuideParts().last
local _, rel, _, _, drop = last:GetPoint(1)
emit({ last = last:IsShown(), brief = GF.RegionShown("brief"), person = GF.parts.person:IsShown(), under = rel == GF.RegionFrame("brief"), drop = drop })
`, { addons: ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }] });
	assert.deepEqual(out, { last: true, brief: true, person: true, under: true, drop: -3 });
});

test('outside: the way in is the last step\'s row; its sub-line says the instance count only at 4 of 5 and 5 of 5', () => {
	const [out] = run(OUTSIDE + `
Polestar.Set("ui.shown", true)
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
E.Goto(E.GetStepCount())
stub.advance(0.6)
local function way(used)
	Polestar.Maps.GetInstanceStatus = function() return { inHour = used, perHour = 5 } end
	GF.Render() GF.Layout()
	for _, r in ipairs(GF.rows) do
		if r:IsShown() and r.psGoal and r.psGoal.t == "goto" then
			return { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false }
		end
	end
	return false
end
local out = {}
for used = 0, 5 do out[used + 1] = way(used) end
emit({ out = out, entrance = GF.RegionShown("entrance") })
`);
	assert.equal(out.entrance, false);
	for (const used of [0, 1, 2, 3]) assert.ok(out.out[used] && !/Instances this hour/.test(out.out[used].sub || ''), `${used} of 5: no count line: ${JSON.stringify(out.out[used])}`);
	// A line of its own (never joined to the group finder's), a counter like a goal's.
	for (const used of [4, 5]) assert.match(out.out[used].sub, new RegExp(`\\nInstances this hour: ${used}/5$`), `${used} of 5 says it`);
	assert.match(out.out[0].text, /Wailing Caverns/, 'the way in is a plain goal row');
});

test('outside: a key still missing is a step of its own before the way in; none once it is owned', () => {
	const [missing, withSteps, owned] = run(OUTSIDE + `
local function steps(attune)
	ATTUNE = attune
	local def = Polestar.Dungeons.PickupGuide("wailing-caverns")
	local out = {}
	for i, s in ipairs(def.steps) do
		local kinds = {}
		for _, g in ipairs(s.goals) do kinds[#kinds + 1] = g.t .. (g.entrance and ":entrance" or "") end
		out[i] = { s.title, table.concat(kinds, ",") }
	end
	return out
end
local KEY = { kind = "key", name = "Prison Cell Key", item = { name = "Prison Cell Key" }, done = false }
-- The page lists no steps for it (the attunement guide builds none): one step naming it.
Polestar.Dungeons.AttuneGuide = function() return nil, "nothing" end
emit(steps({ KEY }))
-- The attunement guide's steps, less its closing way in: the steps come before this guide's own.
Polestar.Dungeons.AttuneGuide = function()
	return { steps = { { title = "Cell Keeper", goals = { { t = "accept", quest = 7001 } } },
		{ title = "Wailing Caverns", goals = { { t = "note", text = "Not open yet." }, { t = "goto", entrance = true, map = 1413, x = 46, y = 36 } } } } }
end
emit(steps({ KEY }))
KEY.done = true
emit(steps({ KEY }))
`);
	const last = (s) => s[s.length - 1];
	assert.deepEqual(last(missing), ['Wailing Caverns', 'goto:entrance,note'], 'the way in stays last');
	assert.deepEqual(missing[missing.length - 2], ['Prison Cell Key', 'note'], 'a step naming the key, just before the way in');
	assert.deepEqual(withSteps[withSteps.length - 2], ['Cell Keeper', 'accept,note'], "the attunement guide's step, its closing notes kept on it");
	assert.ok(!withSteps.some((s) => s[0] === 'Wailing Caverns' && s[1] === 'note,goto:entrance'), 'its own closing step is dropped for this guide\'s');
	assert.ok(!owned.some((s) => s[0] === 'Prison Cell Key' || s[0] === 'Cell Keeper'), 'no key step once the key is owned');
});

test('outside: a dungeon with no pick-ups and a missing key still gets a guide: the key step, then the way in; with the key owned it is "nothing"', () => {
	const [missing, owned, hub] = run(OUTSIDE + `
local D = Polestar.Dungeons
-- Every quest is in the log: nothing to take.
for _, q in ipairs({ 1486, 914, 1491 }) do w.accept(q, {}, "q") end
local KEY = { kind = "key", name = "Prison Cell Key", item = { name = "Prison Cell Key" }, done = false }
ATTUNE = { KEY }
D.AttuneGuide = function() return nil, "nothing" end
local function titles()
	local def, why = D.PickupGuide("wailing-caverns")
	if not def then return why end
	local out = {}
	for i, s in ipairs(def.steps) do out[i] = s.title end
	return out
end
emit(titles())
KEY.done = true
emit(titles())
ATTUNE = { { kind = "key", name = "Prison Cell Key", item = { name = "Prison Cell Key" }, done = false } }
emit({ keys = D.KeyMissing("wailing-caverns") and 1 or 0 })
`);
	assert.deepEqual(missing, ['Prison Cell Key', 'Wailing Caverns'], 'the key step, then the way in');
	assert.equal(owned, 'nothing', 'key owned and nothing to take: still nothing to pick up');
	assert.equal(hub.keys, 1, 'the Dungeons page counts the missing key as a pick-up');
});

test('outside: under the floor and alone', () => {
	const [ready] = run(OUTSIDE + `
w.level = 15
emit(E.KindModel("ready", { guide = { dungeon = "wailing-caverns" } }, "dungeon"))
`);
	assert.deepEqual(ready, { level: 15, floor: 17 });
});

test('docked: the head names the dungeon unless the open guide is its own; no boss list, no boss count', () => {
	const [other, own] = run(`
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/barrens", pack = "test", title = "The Barrens", minLevel = 17, maxLevel = 21,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
Polestar.Engine.SetGuide("test/barrens")
Polestar.Set("ui.shown", true)
local GF = Polestar.UI.GuideFrame
Polestar.UI.DungeonTracker.ShowSample(true)
stub.advance(0.5)
GF.Render()
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local function look()
	local f = GF.RegionFrame("tracker")
	local v = f.psView
	-- Every text the docked tracker shows.
	local texts = {}
	local function walk(x)
		if not x:IsShown() then return end
		for _, r in ipairs({ x:GetRegions() }) do
			if r:IsShown() and r.GetText and r:GetText() and r:GetText() ~= "" then texts[#texts + 1] = plain(r:GetText()) end
		end
		for _, c in ipairs({ x:GetChildren() }) do walk(c) end
	end
	walk(f)
	return { head = v.Head:IsShown(), name = v.Head.Name:GetText(), bosses = v.Bosses ~= nil, texts = table.concat(texts, " | ") }
end
emit(look())
Polestar.Dungeons.PickUp("wailing-caverns")
stub.advance(0.5)
GF.Render()
emit(look())
`);
	assert.equal(other.head, true, 'a leveling guide open: the head says which dungeon the list is');
	assert.equal(other.name, 'Wailing Caverns');
	assert.equal(own.head, false, "the dungeon's own guide names it in its tab");
	for (const v of [other, own]) {
		assert.equal(v.bosses, false, 'no Bosses part');
		assert.doesNotMatch(v.texts, /Bosses|bosses|kill order|Kresh|Skum|Verdan/, v.texts);
		assert.match(v.texts, /Quests here/);
	}
});

// A skin written for the try builds' tracker still answers trackerPlace for "bosses" (its boss list): it is never
// asked for it, and the tracker draws its two parts with no error.
test('a skin whose trackerPlace still handles "bosses" is never asked for it', () => {
	const [out] = run(`
local asked = {}
local T = Polestar.Theme
local ok = T.RegisterSkin("oldboss", { name = "Old boss", addon = "Test_OldBoss", api = 2, base = "polestar",
	hooks = { trackerPlace = function(name, frame)
		asked[#asked + 1] = name
		if name == "bosses" then error("asked for the boss list") end
	end } })
Polestar.Set("ui.skin", "oldboss")
stub.advance(0.3)
Polestar.Set("ui.shown", false)
Polestar.UI.DungeonTracker.ShowSample()
stub.advance(0.5)
local T2 = _G.PolestarDungeonTracker
emit({ registered = ok and true or false, asked = table.concat(asked, ","), shown = T2 ~= nil and T2:IsShown(), failed = Polestar.Theme.SkinInfo("oldboss").failed or false })
`);
	assert.equal(out.registered, true);
	assert.ok(out.asked.length > 0, 'the skin was asked for its parts');
	assert.doesNotMatch(out.asked, /bosses/);
	assert.match(out.asked, /loot/);
	assert.match(out.asked, /quests/);
	assert.equal(out.shown, true);
	assert.equal(out.failed, false);
});

// A layout that puts the quests on a card of its own (Atlas) leaves the floating tracker a one-pixel anchor: its
// frame goes bare, the player's own border too, so no skin's corners stand over the cards; without it, the frame.
test('the tracker is a bare anchor while a layout carries its quests on a card', () => {
	const [plain, onCard] = run(`
Polestar.Theme.RegisterSkin("cards", { name = "Cards", addon = "Test_Cards", api = 2, base = "polestar",
	hooks = { trackerPlace = function(name) return name == "quests" end } })
Polestar.Set("trackers.dungeon.borderSize", 2)
Polestar.Set("ui.shown", false)
local T = Polestar.UI.DungeonTracker
local F
local function look()
	local border = false
	for _, e in ipairs(F.psBorder or {}) do border = border or e:IsShown() end
	return { shown = F:IsShown(), height = math.floor(F:GetHeight() + 0.5), bg = F.psSkin.bg:IsShown(), border = border }
end
T.ShowSample()
stub.advance(0.5)
F = _G.PolestarDungeonTracker
emit(look())
T.HideSample()
Polestar.Set("ui.skin", "cards")
stub.advance(0.3)
T.ShowSample()
stub.advance(0.5)
emit(look())
`);
	assert.equal(plain.shown, true);
	assert.ok(plain.height > 1, 'its own parts: the frame holds them');
	assert.equal(plain.bg, true, 'its own parts: the skin paints the frame');
	assert.equal(plain.border, true, "its own parts: the player's border");
	assert.equal(onCard.shown, true);
	assert.equal(onCard.height, 1, 'quests on a card: the frame is only their anchor');
	assert.equal(onCard.bg, false, 'quests on a card: no ground');
	assert.equal(onCard.border, false, 'quests on a card: no border');
});

// Atlas's cards wear the tracker's ground as the player set it: the anchor's bareness never reaches them, on the
// first paint or any repaint after it.
test('Atlas: the dungeon cards keep their ground while the tracker under them is a bare anchor', () => {
	const [first, later] = run(`
Polestar.Set("ui.layout", "atlas")
Polestar.Set("ui.shown", false)
local T = Polestar.UI.DungeonTracker
T.ShowSample()
stub.advance(0.5)
local F = _G.PolestarDungeonTracker
local function look()
	local cards, ground = 0, true
	for _, c in ipairs({ _G.PolestarAtlasDungeonCards:GetChildren() }) do
		if c:IsShown() and c.psSkin then
			cards = cards + 1
			ground = ground and c.psSkin.bg:IsShown() and not c.psBare
		end
	end
	return { anchor = F.psBare == true, cards = cards, ground = ground }
end
emit(look())
T.Refresh(); stub.advance(0.5)
T.Refresh(); stub.advance(0.5)
emit(look())
`, { addons: ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }] });
	for (const v of [first, later]) {
		assert.equal(v.anchor, true, 'the tracker is their bare anchor');
		assert.ok(v.cards > 0, 'the sample stands on cards');
		assert.equal(v.ground, true, 'every card keeps its ground');
	}
});

// Its Style (trackers.dungeon.style): Transparent leaves the floating tracker no ground and no border at its full
// height, its text outlined without touching the Outline setting, through repaints; Solid a ground at full opacity
// (whatever Background says) and a border; Theme as it was.
test('the tracker style: transparent, solid, then theme again', () => {
	const [theme, clear, clearLater, solid, back] = run(`
Polestar.Set("ui.shown", false)
Polestar.Set("trackers.dungeon.bgAlpha", 0.5)
local T = Polestar.UI.DungeonTracker
T.ShowSample()
stub.advance(0.5)
local F = _G.PolestarDungeonTracker
local function look()
	local border = false
	for _, e in ipairs(F.psBorder or {}) do border = border or e:IsShown() end
	return { height = math.floor(F:GetHeight() + 0.5), bg = F.psSkin.bg:IsShown(), alpha = F.psBgAlpha or false, border = border,
		flags = select(3, F.psTracker.titles[1]:GetFont()) or "", outline = Polestar.Get("trackers.dungeon.outline") }
end
emit(look())
Polestar.Set("trackers.dungeon.style", "transparent")
stub.advance(0.3)
emit(look())
Polestar.Theme.Repaint(F)
T.Refresh(); stub.advance(0.5)
T.Refresh(); stub.advance(0.5)
emit(look())
Polestar.Set("trackers.dungeon.style", "solid")
stub.advance(0.3)
emit(look())
Polestar.Set("trackers.dungeon.style", "theme")
stub.advance(0.3)
emit(look())
`);
	assert.equal(theme.bg, true, 'theme: the ground');
	assert.ok(theme.alpha < 1, "theme: at the player's Background");
	for (const v of [clear, clearLater]) {
		assert.equal(v.bg, false, 'transparent: no ground');
		assert.equal(v.border, false, 'transparent: no border');
		assert.equal(v.height, theme.height, 'transparent: its full height, not an anchor');
		assert.match(v.flags, /OUTLINE/, 'transparent: its text outlined');
		assert.equal(v.outline, theme.outline, 'the Outline setting is never written');
	}
	assert.equal(solid.bg, true, 'solid: the ground');
	assert.equal(solid.alpha, 1, 'solid: at full opacity, the Background slider aside');
	assert.equal(solid.border, true, 'solid: a border');
	assert.deepEqual(back, theme, 'theme again: as it was');
});

// Atlas: the Transparent style reaches the dungeon cards (no ground, no border, their headings outlined) through
// repaints, and Theme gives them their ground back.
test('Atlas: the dungeon cards follow the tracker style', () => {
	const [clear, later, theme] = run(`
Polestar.Set("ui.layout", "atlas")
Polestar.Set("ui.shown", false)
Polestar.Set("trackers.dungeon.style", "transparent")
local T = Polestar.UI.DungeonTracker
T.ShowSample()
stub.advance(0.5)
local F = _G.PolestarDungeonTracker
local function look()
	local cards, bare, ground, border, outlined = 0, true, false, false, true
	for _, c in ipairs({ _G.PolestarAtlasDungeonCards:GetChildren() }) do
		if c:IsShown() and c.psSkin then
			cards = cards + 1
			bare = bare and c.psBare == true
			ground = ground or c.psSkin.bg:IsShown()
			for _, e in ipairs(c.psBorder or {}) do border = border or e:IsShown() end
			outlined = outlined and (select(3, c.Head:GetFont()) or ""):find("OUTLINE") ~= nil
		end
	end
	return { anchor = F.psBare == true, height = math.floor(F:GetHeight() + 0.5), cards = cards, bare = bare, ground = ground,
		border = border, outlined = outlined }
end
emit(look())
T.Refresh(); stub.advance(0.5)
T.Refresh(); stub.advance(0.5)
emit(look())
Polestar.Set("trackers.dungeon.style", "theme")
stub.advance(0.5)
emit(look())
`, { addons: ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }] });
	for (const v of [clear, later]) {
		assert.ok(v.cards > 0, 'the sample stands on cards');
		assert.equal(v.anchor, true, 'the tracker is still their anchor');
		assert.equal(v.height, 1, 'one pixel high');
		assert.equal(v.bare, true, 'transparent: every card bare');
		assert.equal(v.ground, false, 'transparent: no card ground');
		assert.equal(v.border, false, 'transparent: no card border');
		assert.equal(v.outlined, true, 'transparent: the card headings outlined');
	}
	assert.ok(theme.cards > 0);
	assert.equal(theme.bare, false, 'theme: the cards not bare');
	assert.equal(theme.ground, true, 'theme: the cards keep their ground');
	assert.equal(theme.outlined, false, 'theme: the headings as before');
});

// While Atlas carries the quests on its card, the tracker anchor draws nothing of its own (its head: the dungeon's
// icon and name), whatever its style. With Only what's left on and nothing left, the quests part empties: its card
// goes with it and the tracker's head comes back; a card left behind had the head drawn over its heading.
test('Atlas: the tracker draws no title or icon over the quests card, and an emptied quests part takes its card away', () => {
	for (const style of ['theme', 'transparent', 'solid']) {
		const [full, compact, empty] = run(`
Polestar.Set("ui.layout", "atlas")
Polestar.Set("ui.shown", false)
Polestar.Set("trackers.dungeon.style", "${style}")
local T = Polestar.UI.DungeonTracker
T.ShowSample()
stub.advance(0.5)
local F = _G.PolestarDungeonTracker
local function look()
	local head, text = nil, false
	for _, c in ipairs({ F:GetChildren() }) do
		if rawget(c, "Name") and rawget(c, "Icon") then head = c end
		if rawget(c, "Label") then text = c.Label:IsShown() or c.Right:IsShown() end
	end
	local quests = false
	for _, c in ipairs({ _G.PolestarAtlasDungeonCards:GetChildren() }) do
		if c:IsShown() and c.Head and (c.Head:GetText() or ""):upper():find("QUESTS") then quests = true end
	end
	return { head = head:IsShown(), text = text, quests = quests }
end
emit(look())
Polestar.Set("trackers.dungeon.compact", true)
stub.advance(0.5)
emit(look())
for _, q in ipairs(T.SAMPLE.quests) do
	q.done = true
	for _, o in ipairs(q.objectives) do o.done, o.cur = true, o.max end
end
T.Refresh(); stub.advance(0.5)
emit(look())
`, { addons: ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }] });
		for (const [v, what] of [[full, 'the run'], [compact, "only what's left"]]) {
			assert.equal(v.quests, true, `${style}, ${what}: the quests stand on their card`);
			assert.equal(v.head, false, `${style}, ${what}: no title or icon of the tracker over the card`);
			assert.equal(v.text, false, `${style}, ${what}: no heading or count of the tracker's own over the card`);
		}
		assert.equal(empty.quests, false, `${style}, nothing left: the quests card goes`);
		assert.equal(empty.head, true, `${style}, nothing left: the tracker's own head names the dungeon`);
	}
});

// Atlas's quests card stands its heading (the dungeon, its count) where the part kept room for its own. With
// Only what's left the part keeps none: the card makes the room, or the first objective is drawn over the heading.
test('Atlas: the quests card\'s rows start under its heading, with Only what\'s left on as off', () => {
	const [full, compact] = run(`
Polestar.Set("ui.layout", "atlas")
Polestar.Set("ui.shown", false)
local T = Polestar.UI.DungeonTracker
T.ShowSample()
stub.advance(0.5)
local F = _G.PolestarDungeonTracker
local function look()
	local part
	for _, c in ipairs({ F:GetChildren() }) do if rawget(c, "Label") then part = c end end
	local card = select(2, part:GetPoint(1))
	local first
	for _, r in ipairs(part.Lines) do if r:IsShown() then first = r; break end end
	return { onCard = card ~= F and (card.Head:GetText() or ""):upper():find("QUESTS") ~= nil,
		top = -select(5, part:GetPoint(1)) - select(5, first:GetPoint(1)) }
end
emit(look())
Polestar.Set("trackers.dungeon.compact", true)
stub.advance(0.5)
emit(look())
`, { addons: ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }] });
	for (const v of [full, compact]) assert.equal(v.onCard, true, 'the quests stand on their card');
	assert.ok(full.top >= 24, `the run: its first row under the card's heading (${full.top}px down)`);
	assert.equal(compact.top, full.top, "only what's left: the first row as far under the heading");
});
