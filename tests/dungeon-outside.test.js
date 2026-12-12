'use strict';
// A dungeon's work out in the world before the way in (#4379; Dungeons/Pickup.lua, Dungeons.OutsideWork) and
// the dungeon window round it (UI/GuideFrameKindDungeon.lua): the step's own goal rows between the brief and
// the way in (the pick-up guide's last step), as the leveling view shows them.
// The Ruins of Lordaeron for a fresh Horde character at 15: The Wrath of Rath'mael waits on Rear Guard
// Patrol (kill 8 + 8) and its follow-up, The New Plague on the three parts of A Recipe For Death.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const fs = require('node:fs');
const path = require('node:path');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { resolveGuide } = require('../tools/lib/dsl/resolve');
const { emptyData } = require('../tools/lib/dsl/data');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { inline, GUIDE_KEYS } = require('../tools/lib/dsl/emit');

const WORLD = `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 15, "Scourge", "Undead", "Horde"
w.class, w.className = "WARRIOR", "WARRIOR"
w.addMap(1420, { name = "Tirisfal Glades", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1458, { name = "Undercity", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1421, { name = "Silverpine Forest", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1443, { name = "Desolace", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1446, { name = "Tanaris", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.moveTo(1420, 65, 61)
-- Seconds: 4 per map unit within a zone; Tirisfal, the Undercity and Silverpine two minutes apart; Kalimdor's
-- zones twenty.
local Z = { [1420] = "tir", [1458] = "uc", [1421] = "sp", [1443] = "des", [1446] = "tan" }
Polestar.TravelCost = function(a, b)
	local za, zb = Z[a.map], Z[b.map]
	if not (za and zb) then return nil end
	if za == zb then return 5 + 4 * (math.abs(a.x - b.x) + math.abs(a.y - b.y)) end
	if (za == "des" or za == "tan") ~= (zb == "des" or zb == "tan") then return 3600 end
	return (za == "des" or za == "tan") and 1200 or 120
end
local INSIDE = "ruins-of-lordaeron"
local function npc(id, name, map, x, y) return { id = id, name = name, faction = map and "H" or nil, spawns = map and { { map = map, x = x, y = y } } or {} } end
local function mob(id, name, map, x, y) return { id = id, name = name, spawns = { { map = map, x = x, y = y } } } end
NPCS = {
	[1495] = npc(1495, "Deathguard Linnea", 1420, 65.4, 60.2),
	[251001] = npc(251001, "Deathguard Kristof", 1420, 65.1, 60.2),
	[1518] = npc(1518, "Apothecary Johaan", 1420, 59.4, 52.4),
	[11835] = npc(11835, "Theodore Griffs", 1458, 46.5, 71.6),
	[250686] = npc(250686, "Tabitha Heartweaver", 1421, 44.5, 42.9),
	[266484] = npc(266484, "Morbin Lightbane", 1458, 57.9, 89.5),
	[1529] = mob(1529, "Bleeding Horror", 1420, 72, 62),
	[1532] = mob(1532, "Wandering Spirit", 1420, 74, 60),
	[90002] = mob(90002, "Riptear", 1420, 70, 66),
	[1553] = mob(1553, "Greater Duskbat", 1420, 52, 58),
	[1508] = mob(1508, "Young Scavenger", 1420, 55, 45),
	[1778] = mob(1778, "Ferocious Grizzled Bear", 1421, 40, 30),
	[250657] = { id = 250657, name = "Rath'mael", instance = INSIDE, spawns = {} },
	[250483] = { id = 250483, name = "Witherfang", instance = INSIDE, spawns = {} },
	[90001] = { id = 90001, name = "Stitched Horror", instance = INSIDE, spawns = {} },
}
local function drop(id, name, from) return { id = id, name = name, sources = { { type = "drop", npc = from, chance = 60 } } } end
ITEMS = {
	[286326] = drop(286326, "Riptear's Heart", 90002),
	[3264] = drop(3264, "Duskbat Wing", 1553),
	[3265] = drop(3265, "Scavenger Paw", 1508),
	[3253] = drop(3253, "Grizzled Bear Heart", 1778),
	[275443] = { id = 275443, name = "Highly Toxic Strain", sources = { { type = "drop", npc = 250483, chance = 100, instance = INSIDE } } },
	[268580] = { id = 268580, name = "Intact Limbs", sources = { { type = "drop", npc = 90001, chance = 50, instance = INSIDE } } },
}
local function quest(id, title, giver, objectives, pre, level)
	return { id = id, title = title, level = level or 22, minLevel = 6, faction = "H",
		start = { npc = { giver }, object = {}, item = {} }, ["end"] = { npc = { giver }, object = {} },
		objectives = objectives, pre = pre or {}, preAny = {} }
end
QUESTS = {
	[356] = quest(356, "Rear Guard Patrol", 1495, { { type = "kill", id = 1529, count = 8, text = "Bleeding Horror" }, { type = "kill", id = 1532, count = 8, text = "Wandering Spirit" } }, {}, 11),
	[99156] = quest(99156, "Rear Guard Patrol", 1495, { { type = "item", id = 286326, count = 1, text = "Riptear's Heart" } }, { 356 }, 13),
	[92422] = quest(92422, "The Wrath of Rath'mael", 251001, { { type = "kill", id = 250657, count = 1, text = "Rath'mael" } }, { 99156 }),
	[447] = quest(447, "A Recipe For Death", 1518, { { type = "item", id = 3264, count = 6, text = "Duskbat Wing" } }, {}, 12),
	[450] = quest(450, "A Recipe For Death", 1518, { { type = "item", id = 3265, count = 6, text = "Scavenger Paw" } }, { 447 }, 13),
	[451] = quest(451, "A Recipe For Death", 1518, { { type = "item", id = 3253, count = 1, text = "Grizzled Bear Heart" } }, { 450 }, 14),
	[95216] = quest(95216, "The New Plague", 11835, { { type = "item", id = 275443, count = 1, text = "Highly Toxic Strain" } }, { 451 }),
	[92401] = quest(92401, "A Frightened Request", 250686, {}),
	[92421] = quest(92421, "Light's Justice", 266484, { { type = "item", id = 268580, count = 25, text = "Intact Limbs" } }),
}
local function pq(id, title, chain) return { id = id, title = title, faction = "Horde", level = 22, minLevel = 15, chain = chain or {} } end
PAGE = {
	key = INSIDE, name = "Ruins of Lordaeron", map = 2999, minLevel = 15, maxLevel = 22, floor = 18, players = 5,
	zone = 1458, zoneName = "Undercity", entrance = { map = 1458, x = 72.8, y = 11.5 },
	quests = { pq(92401, "A Frightened Request"), pq(92421, "Light's Justice"), pq(92422, "The Wrath of Rath'mael", { 356, 99156 }),
		pq(95216, "The New Plague", { 447, 450, 451 }) },
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Load = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function(id) return ITEMS[id] end
local BY_ID = {}
function index() BY_ID = {}; for _, q in ipairs(PAGE.quests) do BY_ID[q.id] = q end end
index()
local D = Polestar.Dungeons
D.Load = function() return true end
D.Get = function(key) return key == PAGE.key and PAGE or nil end
D.List = function() return { PAGE } end
D.ForMap = function(map) return map == PAGE.map and PAGE.key or nil end
D.Find = function(t) return (t == PAGE.name or t == PAGE.key) and PAGE.key or nil end
D.Quests = function(key) return key == PAGE.key and PAGE.quests or {} end
D.Quest = function(key, id) return key == PAGE.key and BY_ID[id] or nil end
D.Bosses = function() return {} end
D.BestAt = function() return 20 end
D.Entrance = function() local e = PAGE.entrance; return e.map, e.x, e.y end
D.Attunements = function() return {} end
D.AttunementState = function(a) return { done = a.done } end
E = Polestar.Engine
GF = Polestar.UI.GuideFrame
VIEW = { guide = { dungeon = INSIDE } }
function pickups()
	local plan = Polestar.Dungeons.PickupPlan(INSIDE)
	local after, work = {}, 0
	for _, w in ipairs(Polestar.Dungeons.OutsideWork(plan)) do
		work = work + 1
		if w.chain and w.opens and not after[w.opens] then after[w.opens] = w end
	end
	local rows = {}
	for _, t in ipairs(plan.take) do
		local a = after[t.quest.id]
		rows[#rows + 1] = { Polestar.Compat.GetQuestTitle(t.quest.id) or t.quest.title, a and a.title or false, a and a.chain.n or false, a and a.chain.of or false }
	end
	return { held = #plan.carried, total = #plan.carried + #plan.take, work = work, rows = rows }
end
`;

const run = (script) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: WORLD + script }).emitted;

function malletGuideWorld() {
	const file = path.join(__dirname, '../guides/forever/miscellaneous/zulfarrak-mallet.guide');
	const diag = new Diagnostics();
	const guide = resolveGuide(parseGuide(fs.readFileSync(file, 'utf8'), file, diag), emptyData(), diag);
	assert.deepEqual(diag.errors, []);
	guide.id = 'test/mallet';
	guide.pack = 'test';
	return `
w.setLevel(50)
INSIDE, PAGE.key, PAGE.name = "zulfarrak", "zulfarrak", "Zul'Farrak"
PAGE.quests = {}
PAGE.entrance = { map = 1446, x = 38.7, y = 20.0 }
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 12, title = "Test", author = "Test", version = "1", license = "MIT" })
assert(Polestar.RegisterGuide(${inline(guide, GUIDE_KEYS)}))
Polestar.Guides.SuggestSource = function() return "test" end
Polestar.Guides.SuggestSelected = function() return { "test" } end
local mallet = { id = "mallet", kind = "item", item = { id = 9240, name = "Mallet of Zul'Farrak" }, note = "One mallet summons Gahz'rilla for the group." }
D.Attunements = function() return { mallet } end
D.AttunementState = function() return { done = (w.items[9240] or 0) > 0 } end
`;
}

test("Zul'Farrak pick-ups include the actual mallet guide's acquisition chain before the entrance", () => {
	const [out] = run(malletGuideWorld() + `
local def = assert(D.PickupGuide(INSIDE))
local rows, entrance = {}, 0
for i, s in ipairs(def.steps) do
	for _, g in ipairs(s.goals) do
		if g.item then rows[#rows + 1] = { g.t, g.item, g.map, g.x, g.y } end
		if g.entrance then entrance = i end
	end
end
local source = Polestar.Guides.Get("test/mallet")
def.steps[1].goals[2].count = 99
emit({ missing = D.KeyMissing(INSIDE), rows = rows, entrance = entrance, steps = #def.steps, originalCount = source.steps[1].goals[2].count })
`);
	assert.equal(out.missing, true, 'the pick-up button stays available for a missing mallet');
	assert.deepEqual(out.rows, [
		['collect', 9241, 1425, 48.6, 68],
		['use', 9241, 1425, 59.6, 77.8],
		['collect', 9240, 1425, 59.6, 77.8],
	]);
	assert.equal(out.entrance, 3, 'two acquisition steps before the entrance');
	assert.equal(out.steps, 3, 'the standalone guide\'s usage-only epilogue is left out');
	assert.equal(out.originalCount, 1, 'the pick-up guide owns its copy of the steps');
});

test("a Sacred Mallet owner starts the Zul'Farrak preparation at the altar", () => {
	const [out] = run(malletGuideWorld() + `
w.addItem(9241)
local def = assert(D.PickupGuide(INSIDE))
def.id, def.pack, def.category = "test/pickup", "test", "Dungeons"
assert(Polestar.RegisterGuide(def))
E.SetGuide(def.id)
stub.advance(0.5)
local s = E.GetGuide().steps[E.GetStepIndex()]
emit({ title = s.title, item = s.goals[1].item, verb = s.goals[1].t })
`);
	assert.equal(out.title, "Create the Mallet of Zul'Farrak");
	assert.equal(out.item, 9241);
	assert.equal(out.verb, 'use');
});

test('the finished mallet skips acquisition; without a curated guide the dungeon keeps its note', () => {
	const [owned, fallback] = run(malletGuideWorld() + `
w.addItem(9240)
emit({ missing = D.KeyMissing(INSIDE), steps = #D.KeySteps(INSIDE) })
w.removeItem(9240)
Polestar.Lookup.CuratedGuide = function() return nil end
PAGE.quests = { pq(92401, "A Frightened Request") }
index()
local def = assert(D.PickupGuide(INSIDE))
local note = false
for _, s in ipairs(def.steps) do
	for _, g in ipairs(s.goals) do if g.t == "note" and g.text:find("Mallet of Zul'Farrak", 1, true) then note = true end end
end
emit({ missing = D.KeyMissing(INSIDE), steps = #D.KeySteps(INSIDE), note = note })
`);
	assert.deepEqual(owned, { missing: false, steps: 0 });
	assert.deepEqual(fallback, { missing: false, steps: 0, note: true });
});

const CHAINS_DONE = 'w.complete({ 356, 99156, 447, 450, 451 })\n';

test("Fitz's case, a fresh Horde character at 15: both chains are work before the way in, named on their pick-ups", () => {
	const [m, work] = run(`
emit(pickups())
local out = {}
local plan = Polestar.Dungeons.PickupPlan(INSIDE)
for _, w in ipairs(Polestar.Dungeons.OutsideWork(plan)) do
	local g = {}
	for _, x in ipairs(w.goals) do g[#g + 1] = x.t .. ":" .. tostring(x.npc or x.item or x.quest) end
	out[#out + 1] = { w.title, w.chain and w.chain.n or false, w.chain and w.chain.of or false, table.concat(g, " ") }
end
emit(out)
`);
	assert.equal(m.total, 4);
	assert.equal(m.held, 0);
	assert.equal(m.work, 2, 'the two chains are open work');
	const by = Object.fromEntries(m.rows.map((r) => [r[0], r]));
	assert.deepEqual(by["The Wrath of Rath'mael"].slice(1), ['Rear Guard Patrol', 1, 2]);
	assert.deepEqual(by['The New Plague'].slice(1), ['A Recipe For Death', 1, 3]);
	assert.equal(by['Light\'s Justice'][1], false, 'a quest with no prerequisite names none');
	assert.deepEqual(work.map((w) => w[0]).sort(), ['A Recipe For Death', 'Rear Guard Patrol']);
	const rg = work.find((w) => w[0] === 'Rear Guard Patrol');
	assert.equal(rg[3], 'accept:1495 kill:1529 kill:1532 turnin:1495', "the chain quest's whole step");
});

test("Fitz's own state, the chains done: exactly the four pick-ups, no work; once they are in the log none is left to take", () => {
	const [m, after] = run(CHAINS_DONE + `
emit(pickups())
for _, id in ipairs({ 92401, 92421, 92422, 95216 }) do w.accept(id, {}, QUESTS[id].title) end
stub.advance(0.5)
emit(pickups())
`);
	assert.equal(m.total, 4);
	assert.equal(m.work, 0);
	assert.deepEqual(m.rows.map((r) => r[0]).sort(), ['A Frightened Request', "Light's Justice", 'The New Plague', "The Wrath of Rath'mael"]);
	assert.ok(m.rows.every((r) => r[1] === false), 'no prerequisite left');
	assert.equal(after.held, 4);
	assert.equal(Object.keys(after.rows).length, 0, 'all four in the log: none left to take');
});

test('the pick-up guide: the chain quest is a step of its own shown as the leveling view shows it; no pick-ups or entrance region', () => {
	const [out] = run(`
Polestar.Set("ui.shown", true)
Polestar.Dungeons.PickUp(INSIDE)
stub.advance(0.5)
GF.Render() GF.Layout()
local def = E.GetGuide()
local titles = {}
for i, s in ipairs(def.steps) do titles[i] = s.title end
local v = E.GetStepView(E.GetStepIndex())
local function rows()
	local out = {}
	for _, r in ipairs(GF.rows) do
		if r:IsShown() and r.psGoal then out[#out + 1] = (r.Text:GetText():gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
	end
	return out
end
local first = rows()
w.accept(356, { { text = "Bleeding Horror slain: 0/8", type = "monster", required = 8 }, { text = "Wandering Spirit slain: 0/8", type = "monster", required = 8 } }, "Rear Guard Patrol")
stub.advance(0.5)
GF.Render() GF.Layout()
local taken = rows()
emit({ titles = titles, step = v.title, first = first, rows = taken, entrance = GF.RegionShown("entrance"), pickups = GF.RegionFrame("pickups") ~= nil or GF.RegionShown("pickups") })
`);
	assert.ok(out.titles.includes('Rear Guard Patrol'), out.titles.join(' | '));
	assert.equal(out.step, 'Rear Guard Patrol', 'Linnea stands by: the chain comes first');
	assert.ok(out.first.some((t) => /Accept.*Rear Guard Patrol/.test(t)), out.first.join(' | '));
	assert.ok(out.rows.some((t) => /Bleeding Horror.*0\/8/.test(t)), out.rows.join(' | '));
	assert.ok(out.rows.some((t) => /Wandering Spirit.*0\/8/.test(t)), out.rows.join(' | '));
	assert.equal(out.entrance, false, 'no entrance region: the way in is the last step');
	assert.equal(out.pickups, false, 'the pick-ups are the step list\'s, not a region');
});

test("the page quests' own work out in the world: an item made from parts the world gives (The Pariah's Instructions' gems), a step before the way in; far work optional", () => {
	const [near, far] = run(`
w.moveTo(1443, 40, 70)
PAGE.key, PAGE.name, PAGE.zone = "maraudon", "Maraudon", 1443
PAGE.entrance = { map = 1443, x = 31, y = 60.8 }
NPCS[13717] = npc(13717, "Centaur Pariah", 1443, 46.1, 86.4)
NPCS[13742] = mob(13742, "Kolk", 1443, 29.8, 60.3)
NPCS[13739] = { id = 13739, name = "Maraudos", instance = "maraudon", spawns = {} }
NPCS[5000] = npc(5000, "Far Giver", 1443, 50, 50)
NPCS[5001] = mob(5001, "Dune Smasher", 1446, 50, 50)
ITEMS[17761] = drop(17761, "Gem of the First Khan", 13742)
ITEMS[17764] = { id = 17764, name = "Gem of the Fourth Khan", sources = { { type = "drop", npc = 13739, chance = 100, instance = "maraudon" } } }
ITEMS[17758] = { id = 17758, name = "Amulet of Union", sources = {} }
ITEMS[9000] = drop(9000, "Sand Shard", 5001)
QUESTS[7067] = quest(7067, "The Pariah's Instructions", 13717, { { type = "item", id = 17758, count = 1, text = "Amulet of Union", madeFrom = { 17761, 17764 } } })
QUESTS[7068] = quest(7068, "Shards of the Sands", 5000, { { type = "item", id = 9000, count = 5, text = "Sand Shard" } })
PAGE.quests = { pq(7067, "The Pariah's Instructions"), pq(7068, "Shards of the Sands") }
index()
local plan = Polestar.Dungeons.PickupPlan("maraudon")
local out = {}
for _, w in ipairs(Polestar.Dungeons.OutsideWork(plan)) do
	local g = {}
	for _, x in ipairs(w.goals) do g[#g + 1] = x.t .. ":" .. tostring(x.item or x.npc) .. (x.optional and ":optional" or "") end
	out[w.title] = table.concat(g, " ")
end
emit(out)
local def = Polestar.Dungeons.PickupGuide("maraudon")
local steps = {}
for _, s in ipairs(def.steps) do steps[#steps + 1] = s.title end
emit({ steps = steps })
`);
	assert.equal(near["The Pariah's Instructions"], 'collect:17761', "the gem the world gives; the one inside is the run's");
	assert.equal(near['Shards of the Sands'], 'collect:9000:optional', "Tanaris and back from Maraudon's door is far: optional");
	const steps = far.steps;
	const work = steps.indexOf("The Pariah's Instructions");
	assert.ok(work >= 0, steps.join(' | '));
	assert.equal(steps[steps.length - 1], 'Maraudon', 'the way in last');
});

// Maraudon's page on the test world: the entrance in Desolace, the Centaur Pariah, and a helper that emits each work
// entry's goals as "kind:item:source name".
const MARA = `
w.moveTo(1443, 40, 70)
PAGE.key, PAGE.name, PAGE.zone = "maraudon", "Maraudon", 1443
PAGE.entrance = { map = 1443, x = 31, y = 60.8 }
NPCS[13717] = npc(13717, "Centaur Pariah", 1443, 46.1, 86.4)
function works()
	local out = {}
	for _, x in ipairs(Polestar.Dungeons.OutsideWork(Polestar.Dungeons.PickupPlan("maraudon"))) do
		local g = {}
		for _, y in ipairs(x.goals) do g[#g + 1] = y.t .. ":" .. tostring(y.item or y.npc) .. ":" .. tostring(y.npcName or "") end
		out[x.title] = { goals = g, note = x.note or false }
	end
	return out
end
`;

test('an item a craft or a vendor gives too is outside work only where a drop gives it 25% of the time or more; an item only drops give keeps every drop', () => {
	const [out] = run(MARA + `
NPCS[5101] = mob(5101, "Shore Strider", 1443, 36, 34)
NPCS[5102] = mob(5102, "Undead Excavator", 1443, 30, 58)
NPCS[5103] = npc(5103, "Tailor", 1443, 40, 70)
ITEMS[14342] = { id = 14342, name = "Bolt of Runecloth", sources = { { type = "drop", npc = 5101, chance = 0.24 }, { type = "craft" } } }
ITEMS[1894] = { id = 1894, name = "Miners' Union Card", sources = { { type = "drop", npc = 5102, chance = 13 } } }
QUESTS[9237] = quest(9237, "Glacial Cloak", 5103, { { type = "item", id = 14342, count = 4, text = "Bolt of Runecloth" } })
QUESTS[168] = quest(168, "Collecting Memories", 5103, { { type = "item", id = 1894, count = 4, text = "Miners' Union Card" } })
PAGE.quests = { pq(9237, "Glacial Cloak"), pq(168, "Collecting Memories") }
index()
emit(works())
`);
	assert.equal(out['Glacial Cloak'], undefined, 'Bolt of Runecloth at 0.24% from Shore Striders is no farm: a tailor makes it');
	assert.deepEqual(out['Collecting Memories'].goals, ['collect:1894:'], 'the cards drop only, 13%: still a step');
});

test('a quest given and turned in inside the dungeon (The Love Potion) still has its work out in the world, once it is in the log', () => {
	const [out] = run(MARA + `
NPCS[9001] = { id = 9001, name = "Mistress Nagmara", instance = "maraudon", spawns = {} }
NPCS[9002] = mob(9002, "Cliff Breaker", 1443, 50, 40)
ITEMS[11312] = { id = 11312, name = "Giant Silver Vein", sources = { { type = "drop", npc = 9002, chance = 100 } } }
QUESTS[4201] = quest(4201, "The Love Potion", 9001, { { type = "item", id = 11312, count = 1, text = "Giant Silver Vein" } })
PAGE.quests = { pq(4201, "The Love Potion") }
index()
w.onQuest(4201, { { text = "Giant Silver Vein: 0/1", type = "item", required = 1 } }, "The Love Potion")
emit(works())
`);
	assert.ok(out['The Love Potion'], `its giver inside, its vein out in the world: ${JSON.stringify(out)}`);
	assert.deepEqual(out['The Love Potion'].goals, ['collect:11312:']);
});

test('Dungeons.WorkLeft: the outside goals, what only the instance gives, and the rest; a part in the bags is done', () => {
	const [fresh, held] = run(MARA + `
NPCS[13718] = mob(13718, "The Nameless Prophet", 1443, 28.1, 63)
NPCS[13742] = mob(13742, "Kolk", 1443, 29.8, 60.3)
NPCS[13739] = { id = 13739, name = "Maraudos", instance = "maraudon", spawns = {} }
NPCS[9003] = mob(9003, "Crystal Crawler", 1443, 33, 64)
ITEMS[17757] = drop(17757, "Amulet of Spirits", 13718)
ITEMS[17761] = drop(17761, "Gem of the First Khan", 13742)
ITEMS[17764] = { id = 17764, name = "Gem of the Fourth Khan", sources = { { type = "drop", npc = 13739, chance = 100, instance = "maraudon" } } }
ITEMS[17758] = { id = 17758, name = "Amulet of Union", sources = {} }
ITEMS[9100] = { id = 9100, name = "Shimmering Shard", sources = { { type = "drop", npc = 13739, chance = 50, instance = "maraudon" }, { type = "drop", npc = 9003, chance = 50 } } }
QUESTS[7067] = quest(7067, "The Pariah's Instructions", 13717, { { type = "item", id = 17758, count = 1, text = "Amulet of Union", madeFrom = { 17761, 17764, 17757 } },
	{ type = "item", id = 9100, count = 2, text = "Shimmering Shard" } })
PAGE.quests = { pq(7067, "The Pariah's Instructions") }
index()
local function left()
	local goals, inside, other = Polestar.Dungeons.WorkLeft(QUESTS[7067], PAGE.entrance)
	local g = {}
	for _, x in ipairs(goals) do g[#g + 1] = x.item end
	return { goals = g, inside = inside, other = other }
end
emit(left())
w.addItem(17757, 1)
emit(left())
`);
	assert.deepEqual(fresh.goals.slice().sort(), [17757, 17761], 'the amulet and the first gem: the world gives them');
	assert.deepEqual(fresh.inside, ['Gem of the Fourth Khan'], 'only the instance gives the fourth gem');
	assert.deepEqual(fresh.other, ['Shimmering Shard'], 'a shard dropped inside and out is neither');
	assert.deepEqual(held.goals, [17761], 'the amulet in the bags: done');
});

test("The Pariah's Instructions: the Amulet of Spirits first, the gems at the Khans' spirits it is used on, and how it is done on the step", () => {
	const [work, step] = run(MARA + `
NPCS[13718] = mob(13718, "The Nameless Prophet", 1443, 28.1, 63)
NPCS[13742] = mob(13742, "Kolk", 1443, 29.8, 60.3)
NPCS[12240] = { id = 12240, name = "Spirit of Kolk", faction = "AH", spawns = { { map = 1443, x = 29.7, y = 60.5 } } }
NPCS[13739] = { id = 13739, name = "Maraudos", instance = "maraudon", spawns = {} }
ITEMS[17757] = drop(17757, "Amulet of Spirits", 13718)
ITEMS[17761] = { id = 17761, name = "Gem of the First Khan", sources = { { type = "drop", npc = 13742, chance = 100 }, { type = "drop", npc = 12240, chance = 100 } } }
ITEMS[17764] = { id = 17764, name = "Gem of the Fourth Khan", sources = { { type = "drop", npc = 13739, chance = 100, instance = "maraudon" } } }
ITEMS[17758] = { id = 17758, name = "Amulet of Union", sources = {} }
-- The Codex's madeFrom is the combining spell's reagents: the gems first, the amulet last.
QUESTS[7067] = quest(7067, "The Pariah's Instructions", 13717, { { type = "item", id = 17758, count = 1, text = "Amulet of Union", madeFrom = { 17761, 17764, 17757 } } })
QUESTS[7067].how = "Use the amulet on each Khan's spirit."
PAGE.quests = { pq(7067, "The Pariah's Instructions") }
index()
emit(works())
local def = Polestar.Dungeons.PickupGuide("maraudon")
for _, s in ipairs(def.steps) do if s.title == "The Pariah's Instructions" then emit({ note = s.note or false }) end end
`);
	const w = work["The Pariah's Instructions"];
	assert.deepEqual(w.goals, ['collect:17757:The Nameless Prophet', 'collect:17761:Spirit of Kolk'], 'the amulet first; the gem where the spirit stands');
	assert.equal(w.note, "Use the amulet on each Khan's spirit.");
	assert.equal(step.note, "Use the amulet on each Khan's spirit.", "the step's note says how");
});

test('a quest with no work step says how it is done under its accept; one with a work step says it on that step only', () => {
	const [out] = run(CHAINS_DONE + `
QUESTS[92401].how = "Use the white card at the terminal outside."
QUESTS[92421].how = "Bring the limbs back."
ITEMS[268580] = { id = 268580, name = "Intact Limbs", sources = { { type = "drop", npc = 1553, chance = 50 } } }
local notes = {}
for _, s in ipairs(Polestar.Dungeons.PickupGuide(INSIDE).steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" and (g.quest == 92401 or g.quest == 92421) then notes[g.quest] = g.note or false end end
	if s.title == "Light's Justice" then notes.work = s.note or false end
end
emit({ a = notes[92401], b = notes[92421], work = notes.work })
`);
	assert.equal(out.a, 'Use the white card at the terminal outside.');
	assert.equal(out.b, false, "Light's Justice has a work step: no second copy under its accept");
	assert.equal(out.work, 'Bring the limbs back.');
});

// #4898 (Rabine Saturna, A Reliquary of Purity): what to know about taking a quest (the Codex's howAccept: the
// giver offers it only after a visit inside the dungeon) is a line on its accept, not on the later step that has
// its objectives and hand-in, where the Dire Maul pick-up guide showed it two steps after Rabine.
test('what to know about taking a quest is on its accept, not on the later step with its objectives', () => {
	const [out] = run(CHAINS_DONE + `
NPCS[90020] = mob(90020, "Silverpine Reaper", 1421, 44, 43)
ITEMS[90021] = drop(90021, "Reaper Claw", 90020)
QUESTS[92430] = quest(92430, "A Reliquary of Purity", 1518, { { type = "item", id = 90021, count = 1, text = "Reaper Claw" } })
QUESTS[92430]["end"] = { npc = { 250686 }, object = {} }
QUESTS[92430].how = "Bring the claw back."
QUESTS[92430].howAccept = "The giver offers it only after a visit inside the dungeon."
QUESTS[92431] = quest(92431, "Shards of the Felvine", 250686, { { type = "kill", id = 250657, count = 1, text = "Rath'mael" } }, { 92430 })
PAGE.quests = { pq(92430, "A Reliquary of Purity"), pq(92431, "Shards of the Felvine", { 92430 }), pq(92401, "A Frightened Request"), pq(92421, "Light's Justice"), pq(92422, "The Wrath of Rath'mael", { 356, 99156 }) }
index()
local steps = {}
for i, s in ipairs(Polestar.Dungeons.PickupGuide(INSIDE).steps) do
	for _, g in ipairs(s.goals) do
		if g.quest == 92430 and g.t == "accept" then steps.accept = { i = i, note = g.note or false, stepNote = s.note or false } end
		if g.quest == 92430 and g.t == "turnin" then steps.turnin = { i = i, stepNote = s.note or false } end
	end
end
emit(steps)
`);
	assert.ok(out.accept && out.turnin, JSON.stringify(out));
	assert.ok(out.accept.i < out.turnin.i, 'the accept and the hand-in are separate steps');
	assert.ok(out.accept.note.endsWith('The giver offers it only after a visit inside the dungeon.'), `on the accept: ${out.accept.note}`);
	assert.equal(out.turnin.stepNote, 'Bring the claw back.', "the later step says only how it is done, not the offer's condition");
});

// Warlord's Command (Blackrock Spire, Horde): Warlord Goretooth gives it once Blood and Thunder, a talk with him,
// is handed in; the data also names Warlord Goretooth's Command as its start item, an item nothing gives.
const WARLORD = `
NPCS[9077] = npc(9077, "Warlord Goretooth", 1420, 60, 60)
NPCS[9568] = { id = 9568, name = "Overlord Wyrmthalak", instance = INSIDE, spawns = {} }
ITEMS[12563] = { id = 12563, name = "Warlord Goretooth's Command", sources = {} }
QUESTS[98325] = quest(98325, "Blood and Thunder", 9077, {})
QUESTS[4903] = quest(4903, "Warlord's Command", 9077, { { type = "kill", id = 9568, count = 1, text = "Overlord Wyrmthalak" } }, { 98325 })
QUESTS[4903].start.item = { 12563 }
QUESTS[4974] = quest(4974, "For The Horde!", 9077, { { type = "kill", id = 9568, count = 1, text = "Overlord Wyrmthalak" } }, { 4903 })
local function wq(id, title, chain)
	local q = pq(id, title, chain)
	q.start = { kind = "npc", id = 9077, name = "Warlord Goretooth", map = 1420, x = 60, y = 60 }
	return q
end
local cmd = wq(4903, "Warlord's Command", { 98325 })
cmd.startItem = { id = 12563, name = "Warlord Goretooth's Command" }
PAGE.quests = { wq(98325, "Blood and Thunder"), cmd, wq(4974, "For The Horde!", { 98325, 4903 }) }
index()
function walk()
	local out = {}
	for _, s in ipairs(Polestar.Dungeons.PickupGuide(INSIDE).steps) do
		for _, g in ipairs(s.goals) do if g.quest and (g.t == "accept" or g.t == "turnin") then out[#out + 1] = g.t .. ":" .. g.quest end end
	end
	return out
end
`;

test("a start item nothing gives, on a quest an NPC also starts, is no item start: Warlord's Command is taken from Goretooth before the way in", () => {
	const [out] = run(WARLORD + 'emit(walk())\n');
	const at = (x) => out.indexOf(x);
	assert.ok(at('accept:4903') >= 0, `Warlord's Command taken before the way in: ${out.join(' ')}`);
	assert.ok(at('turnin:98325') >= 0 && at('turnin:98325') < at('accept:4903'), `Blood and Thunder handed in first: ${out.join(' ')}`);
	assert.equal(at('accept:4974'), -1, 'For The Horde! comes after the run: Warlord\'s Command is done inside');
});

test('a start item a source gives stays the start: the guide goes for the item, not to the NPC', () => {
	const [out] = run(WARLORD + `
NPCS[9100] = mob(9100, "Courier", 1420, 70, 70)
ITEMS[12563].sources = { { type = "drop", npc = 9100, chance = 100 } }
emit({ giver = Polestar.Dungeons.Giver(BY_ID[4903], nil, QUESTS[4903]) ~= nil })
`);
	assert.equal(out.giver, false, 'an item that drops starts it: no giver');
});

// Gnogaine (Gnomeregan, Alliance): its phial is filled on the Irradiated Invaders at the door (they stand inside
// too) and handed in to Ozzie Togglevolt, who then gives The Only Cure is More Green Glow, whose fallout only the
// instance gives.
const OZZIE = (ender) => `
NPCS[1268] = npc(1268, "Ozzie Togglevolt", 1420, 60, 60)
NPCS[1269] = npc(1269, "Someone Else", 1420, 62, 60)
NPCS[6213] = mob(6213, "Irradiated Invader", 1420, 70, 70)
NPCS[6329] = { id = 6329, name = "Irradiated Pillager", instance = INSIDE, spawns = {} }
NPCS[6220] = { id = 6220, name = "Irradiated Horror", instance = INSIDE, spawns = {} }
ITEMS[9284] = { id = 9284, name = "Full Leaden Collection Phial", sources = { { type = "drop", npc = 6213, chance = 100 }, { type = "drop", npc = 6329, chance = 100 } } }
ITEMS[9365] = { id = 9365, name = "High Potency Radioactive Fallout", sources = { { type = "drop", npc = 6220, chance = 100 } } }
QUESTS[2926] = quest(2926, "Gnogaine", 1268, { { type = "item", id = 9284, count = 1, text = "Full Leaden Collection Phial" } })
QUESTS[2926]["end"].npc = { ${ender} }
QUESTS[2962] = quest(2962, "The Only Cure is More Green Glow", 1268, { { type = "item", id = 9365, count = 1, text = "High Potency Radioactive Fallout" } }, { 2926 })
PAGE.quests = { pq(2926, "Gnogaine"), pq(2962, "The Only Cure is More Green Glow", { 2926 }) }
index()
local out = {}
for _, s in ipairs(Polestar.Dungeons.PickupGuide(INSIDE).steps) do
	for _, g in ipairs(s.goals) do if g.quest and (g.t == "accept" or g.t == "turnin") then out[#out + 1] = g.t .. ":" .. g.quest end end
end
emit(out)
`;

test('a page quest done out in the world and handed in to the NPC who gives the next one comes before the way in, so the next is taken too (Gnogaine)', () => {
	const [out] = run(OZZIE(1268));
	const at = (x) => out.indexOf(x);
	assert.ok(at('turnin:2926') >= 0, `Gnogaine handed in before the way in: ${out.join(' ')}`);
	assert.ok(at('accept:2962') > at('turnin:2926'), `The Only Cure is More Green Glow taken after it: ${out.join(' ')}`);
});

test('handed in to someone else than the next quest\'s giver: the next quest stays for after the run', () => {
	const [out] = run(OZZIE(1269));
	assert.equal(out.indexOf('accept:2962'), -1, out.join(' '));
	assert.equal(out.indexOf('turnin:2926'), -1, 'Gnogaine is the run\'s, handed in after it');
});

test("a quest the key's own steps take is not accepted again at its giver (Legends of Maraudon before the Scepter's portal)", () => {
	const [out] = run(CHAINS_DONE + `
Polestar.Dungeons.KeySteps = function()
	return { { title = "A Frightened Request", goals = { { t = "accept", quest = 92401, title = "A Frightened Request", npc = 250686, npcName = "Tabitha Heartweaver", map = 1421, x = 44.5, y = 42.9 } } } }
end
local n = 0
for _, s in ipairs(Polestar.Dungeons.PickupGuide(INSIDE).steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" and g.quest == 92401 then n = n + 1 end end
end
emit({ n = n })
`);
	assert.equal(out.n, 1, "one accept of A Frightened Request: the key's step");
});

const ACCEPTS = `
local function accepts(def)
	local out = {}
	for i, s in ipairs(def.steps) do
		local q = {}
		for _, g in ipairs(s.goals) do if g.t == "accept" then q[#q + 1] = g.quest end end
		out[i] = { title = s.title, accepts = q }
	end
	return out
end
`;

test('the step is one stop: it shows that stop\'s quests only (Tabitha\'s first); the step list holds the rest', () => {
	const [out] = run(CHAINS_DONE + ACCEPTS + `
w.moveTo(1421, 44.5, 42.9)
Polestar.Set("ui.shown", true)
Polestar.Dungeons.PickUp(INSIDE)
stub.advance(0.5)
GF.Render() GF.Layout()
local rows = {}
for _, r in ipairs(GF.rows) do
	if r:IsShown() and r.psGoal then rows[#rows + 1] = (r.Text:GetText():gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
end
local v = E.GetStepView(E.GetStepIndex())
local quests = {}
for _, g in ipairs(v.goals) do if g.t == "accept" then quests[#quests + 1] = g.quest end end
emit({ steps = accepts(E.GetGuide()), step = v.title, quests = quests, rows = rows, pickups = GF.RegionShown("pickups") })
`);
	assert.equal(out.step, 'Tabitha Heartweaver');
	assert.deepEqual(out.quests, [92401], "the stop's one quest");
	assert.equal(out.rows.length, 1, out.rows.join(' | '));
	assert.match(out.rows[0], /Accept.*A Frightened Request/);
	assert.equal(out.pickups, false, 'no folded row of the whole run');
	assert.equal(out.steps.length, 5, 'four stops and the way in: four separate stops are four steps');
	assert.deepEqual(out.steps.slice(0, 4).map((s) => s.accepts.length), [1, 1, 1, 1]);
});

test("givers who stand together are one step: within the leveling stop's 60 yards, not beyond; the same NPC as before", () => {
	const [near, far, same] = run(CHAINS_DONE + ACCEPTS + `
local def = function() return accepts(Polestar.Dungeons.PickupGuide(INSIDE)) end
-- A yard is 20 map units here (maps 2000 yards wide): Theodore 58 yards from Morbin, then 64.
NPCS[11835].spawns = { { map = 1458, x = 57.9 + 2.9, y = 89.5 } }
emit(def())
NPCS[11835].spawns = { { map = 1458, x = 57.9 + 3.2, y = 89.5 } }
emit(def())
-- Morbin gives The New Plague as well: one NPC, one step.
NPCS[11835].spawns = { { map = 1458, x = 20, y = 20 } }
QUESTS[95216].start.npc = { 266484 }
emit(def())
`);
	const together = (steps) => steps.some((s) => { const a = Object.values(s.accepts); return a.includes(92421) && a.includes(95216); });
	assert.equal(together(near), true, 'Morbin and Theodore 58 yards apart: one step');
	assert.equal(near.length, 4, JSON.stringify(near));
	assert.equal(together(far), false, '64 yards apart: two steps');
	assert.equal(far.length, 5);
	assert.equal(together(same), true, 'one NPC giving two: one step');
});

// The quests the player skipped (Engine.SkipQuest), or whose chain's start they skipped, are left out of the
// plan and the window says so: one line, Review opening the list, each quest with an Unskip that brings it back.
const SKIP_HEAD = `
Polestar.Set("ui.shown", true)
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local function steps() local out = {} for _, s in ipairs(Polestar.Dungeons.PickupGuide(INSIDE).steps) do out[#out + 1] = s.title end return out end
local function line()
	Polestar.UI.GuideFrame.Render() Polestar.UI.GuideFrame.Layout()
	local GF = Polestar.UI.GuideFrame
	local f = GF.RegionFrame("skipped")
	local rows = {}
	for i = 1, f and f.psRows or 0 do
		local r = f.Rows[i]
		if r:IsShown() then rows[#rows + 1] = { plain(r.Text:GetText()), r.Sub:IsShown() and plain(r.Sub:GetText()) or false } end
	end
	return { shown = GF.RegionShown("skipped"), text = f and GF.RegionShown("skipped") and plain(f.Head.Text:GetText()) or false,
		count = f and GF.RegionShown("skipped") and plain(f.Head.Count:GetText()) or false,
		review = f and GF.RegionShown("skipped") and plain(f.Head.Right:GetText()) or false, rows = rows }
end
`;

test('a skipped chain start leaves its quest out of the pick-up guide and the window says so: the count, Review, the list; Unskip brings it back', () => {
	const [none, skipped, opened, back] = run(SKIP_HEAD + `
Polestar.Dungeons.PickUp(INSIDE)
stub.advance(0.5)
emit({ line = line(), steps = steps() })
-- Rear Guard Patrol (356) starts The Wrath of Rath'mael's chain, A Recipe For Death (447) The New Plague's.
E.SkipQuest(356, true)
E.SkipQuest(447, true)
Polestar.Dungeons.PickUp(INSIDE)
stub.advance(0.5)
emit({ line = line(), steps = steps() })
local GF = Polestar.UI.GuideFrame
local head = GF.RegionFrame("skipped").Head
head:GetScript("OnClick")(head, "LeftButton")
GF.Update() GF.Render() GF.Layout()
emit({ line = line() })
local f = GF.RegionFrame("skipped")
for i = 1, f.psRows do
	local r = f.Rows[i]
	if r:IsShown() and plain(r.Text:GetText()):find("Wrath") then r.Link:GetScript("OnClick")(r.Link, "LeftButton") end
end
stub.advance(0.5)
emit({ line = line(), steps = steps(), skipped = { E.IsQuestSkipped(356), E.IsQuestSkipped(447) } })
`);
	assert.equal(none.line.shown, false, 'no skips: no line');
	assert.ok(none.steps.includes('Rear Guard Patrol'), none.steps.join(' | '));
	assert.equal(skipped.line.shown, true);
	// One short line; how many in the count column, never inline.
	assert.equal(skipped.line.text, 'Left out: you skipped them');
	assert.equal(skipped.line.count, '2');
	assert.equal(skipped.line.review, 'Review');
	assert.ok(!skipped.steps.includes('Rear Guard Patrol') && !skipped.steps.includes('A Recipe For Death'), `the chains are out: ${skipped.steps.join(' | ')}`);
	assert.ok(skipped.steps.includes("Light's Justice") || skipped.steps.some((s) => /Morbin|Tabitha|Theodore/.test(s)), 'the other quests stay');
	assert.equal(Object.keys(skipped.line.rows).length, 0, 'the list is folded until Review is pressed');
	const titles = opened.line.rows.map((r) => r[0]).sort();
	assert.deepEqual(titles, ['“The New Plague”', '“The Wrath of Rath\'mael”'], JSON.stringify(opened.line.rows));
	const wrath = opened.line.rows.find((r) => /Wrath/.test(r[0]));
	assert.equal(wrath[1], 'After “Rear Guard Patrol”', 'a quest left out by its chain names the skipped start');
	assert.equal(back.skipped[0], false, 'Unskip brought the chain start back');
	assert.equal(back.skipped[1], true, 'and only that one');
	assert.equal(back.line.text, 'Left out: you skipped them');
	assert.equal(back.line.count, '1');
	assert.ok(back.steps.includes('Rear Guard Patrol'), `the quest's steps are back: ${back.steps.join(' | ')}`);
});

test('no skips, no line; a step the route passed, or a skipped quest since done, is not the player\'s skip', () => {
	const [none, passed, done] = run(SKIP_HEAD + `
Polestar.Dungeons.PickUp(INSIDE)
stub.advance(0.5)
emit(line())
-- A feeder the route passed (not the player's own skip).
ns = Polestar.CharState and Polestar.CharState() or {}
Polestar.CharState().feedSkips = { [356] = true }
Polestar.KindDungeon.Forget()
emit(line())
-- Skipped, then done anyway: nothing left out.
E.SkipQuest(447, true)
w.complete({ 447, 450, 451 })
Polestar.KindDungeon.Forget()
emit(line())
`);
	assert.equal(none.shown, false);
	assert.equal(passed.shown, false, "a route-passed step is not the player's skip");
	assert.equal(done.shown, false, 'a skipped quest that was done since leaves nothing out');
});

test('the skipped line follows Compact: one line, the list under it', () => {
	const [out] = run(SKIP_HEAD + `
Polestar.Set("ui.compact", true)
E.SkipQuest(92401, true)
Polestar.Dungeons.PickUp(INSIDE)
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
local before = line()
local head = GF.RegionFrame("skipped").Head
head:GetScript("OnClick")(head, "LeftButton")
GF.Update() GF.Render() GF.Layout()
emit({ before = before, after = line(), shown = GF.RegionShown("skipped") })
`);
	assert.equal(out.before.shown, true);
	assert.equal(out.before.text, 'Left out: you skipped them');
	assert.deepEqual(out.after.rows.map((r) => r[0]), ['“A Frightened Request”'], 'a quest skipped itself names no chain start');
	assert.equal(out.after.rows[0][1], false);
});

const impDelivery = `
w.setLevel(60)
w.class, w.className = "WARLOCK", "Warlock"
w.onQuest(7629, { { finished = false } }, "Imp Delivery")
w.items[18688] = 1
NPCS[14437] = npc(14437, "Gorzeeki Wildeyes", 1428, 12.44, 31.63)
NPCS[14436] = npc(14436, "Mor'zul Bloodbringer", 1428, 12.7, 31.6)
NPCS[14500] = { id = 14500, name = "J'eevee", faction = "H", instance = "scholomance", spawns = {} }
ITEMS[18688] = { id = 18688, name = "Imp in a Jar" }
QUESTS[7629] = quest(7629, "Imp Delivery", 14437, { { type = "kill", id = 14500, summonItem = 18688, count = 1 } })
QUESTS[7631] = quest(7631, "Dreadsteed of Xoroth", 14436, {}, { 7629 })
PAGE.key, PAGE.name, PAGE.entrance = "dire-maul", "Dire Maul", { map = 1444, x = 62.3, y = 25.5 }
PAGE.quests = { pq(7631, "Dreadsteed of Xoroth", { 7629 }) }
index()
local scholo = { name = "Scholomance", entrance = { map = 1422, x = 69.9, y = 74 } }
D.Get = function(key) return key == "scholomance" and scholo or key == PAGE.key and PAGE or nil end
D.EntranceFor = function(key) return D.Get(key).entrance end
`;

test('Dire Maul pickup places Imp Delivery in Scholomance before returning to Gorzeeki (#6110)', () => {
	const [out] = run(impDelivery + `
local function read(steps)
	local out = {}
	for _, s in ipairs(steps) do
		for _, g in ipairs(s.goals or {}) do
			if g.quest == 7629 or g.quest == 7631 then
				out[#out + 1] = { g.t, g.map or false, g.item or g.npc or false, s.note or "" }
			end
		end
	end
	return out
end
emit({ guide = read(assert(D.PickupGuide(PAGE.key)).steps), preview = read(D.OutsideWork(D.PickupPlan(PAGE.key))) })`);
	for (const rows of [out.guide, out.preview]) {
		assert.deepEqual(rows.filter(([t]) => t === 'use' || t === 'talk').map(r => r.slice(0, 3)), [
			['use', 1422, 18688], ['talk', 1422, 14500],
		]);
		assert.match(rows.find(([t]) => t === 'use')[3], /Scholomance/);
	}
	assert.deepEqual(out.guide.slice(-2).map(r => r.slice(0, 3)), [['turnin', 1428, 14437], ['accept', 1428, 14436]]);
});

test('Dire Maul pickup keeps the Soul Shard reminder even without a place to collect it (#6110)', () => {
	const [item] = run(impDelivery + `
QUESTS[7631].bring = { { item = 6265, count = 1 } }
for _, s in ipairs(assert(D.PickupGuide(PAGE.key)).steps) do
	for _, g in ipairs(s.goals) do if g.bringFor == 7631 then emit(g.item) end end
end`);
	assert.equal(item, 6265);
});
