'use strict';
// #5278: Rabine Saturna offers A Reliquary of Purity only after the character has been inside Dire Maul once
// (the Codex's `enterFirst`, from data/mechanics-public.json), and the Dire Maul pick-up guide sent players to
// her first: she turned it down for 39 people who could take it. The guide now goes in once first
// (Dungeons.VisitFirst), unless the character has been inside (Dungeons.Entered). #6109: the several
// dungeons' pick-up guide (Dungeons.PickupsGuide) sent players to her with no visit too.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function pickup(before = '', build = 'D.PickupGuide(PAGE.key)') {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "Human", "Human", "Alliance"
w.class, w.className = "PRIEST", "PRIEST"
w.moveTo(1450, 51.6, 44.2)
local CONT = { [1450] = 1, [1444] = 1, [1451] = 1 }
Polestar.Compat.MapToWorld = function(m, px, py)
	if not CONT[m] then return nil end
	return CONT[m], (px or 0) * 10 + m * 1000, (py or 0) * 10
end
Polestar.TravelCost = function(a, b)
	local _, ax, ay = Polestar.Compat.MapToWorld(a.map, a.x, a.y)
	local _, bx, by = Polestar.Compat.MapToWorld(b.map, b.x, b.y)
	if not (ax and bx) then return nil end
	return math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2) / 7
end
local NPCS = { [11801] = { id = 11801, name = "Rabine Saturna", faction = "A", spawns = { { map = 1450, x = 51.6, y = 45.0 } } } }
local QUESTS = {
	[5527] = { id = 5527, title = "A Reliquary of Purity", level = 60, minLevel = 56, enterFirst = 429,
		how = "Rabine Saturna offers A Reliquary of Purity only after you have been inside Dire Maul once.",
		start = { npc = { 11801 }, object = {}, item = {} }, ["end"] = { npc = { 11801 }, object = {} },
		objectives = {}, pre = {}, preAny = {} },
	[5526] = { id = 5526, title = "Shards of the Felvine", level = 60, minLevel = 56,
		start = { npc = { 11801 }, object = {}, item = {} }, ["end"] = { npc = { 11801 }, object = {} },
		objectives = { { type = "item", id = 18540, count = 1, text = "Sealed Reliquary of Purity" } }, pre = { 5527 }, preAny = {} },
	[99811] = { id = 99811, title = "Other Quest", level = 60, minLevel = 56,
		start = { npc = { 99801 }, object = {}, item = {} }, ["end"] = { npc = { 99801 }, object = {} },
		objectives = { { type = "kill", id = 99900, count = 1, text = "Boss" } }, pre = {}, preAny = {} },
}
local OTHER = {
	key = "other-dungeon", name = "Other Dungeon", map = 9811, kind = "dungeon", minLevel = 54, maxLevel = 60,
	entrance = { map = 1451, x = 70, y = 70 },
	quests = { { id = 99811, title = "Other Quest", level = 60, minLevel = 56, chain = {},
		start = { kind = "npc", id = 99801, name = "Other Giver", map = 1451, x = 40, y = 40 },
		finish = { kind = "npc", id = 99801, name = "Other Giver", map = 1451, x = 40, y = 40 } } },
}
local PAGE = {
	key = "dire-maul", name = "Dire Maul", map = 429, kind = "dungeon", minLevel = 54, maxLevel = 60,
	entrance = { map = 1444, x = 62.3, y = 25.5 },
	quests = { { id = 5526, title = "Shards of the Felvine", level = 60, minLevel = 56, chain = { 5527 },
		start = { kind = "npc", id = 11801, name = "Rabine Saturna", map = 1450, x = 51.6, y = 45.0 },
		finish = { kind = "npc", id = 11801, name = "Rabine Saturna", map = 1450, x = 51.6, y = 45.0 } } },
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end
local D = Polestar.Dungeons
local PAGES = { [PAGE.key] = PAGE, [OTHER.key] = OTHER }
D.Get = function(key) return PAGES[key] end
D.Quests = function(key) return PAGES[key] and PAGES[key].quests or {} end
D.Quest = function(key, id)
	for _, q in ipairs(PAGES[key] and PAGES[key].quests or {}) do if q.id == id then return q end end
	return nil
end
${before}
local guide = ${build}
local out = {}
for i, s in ipairs(guide and guide.steps or {}) do
	local g = s.goals[1]
	out[i] = { title = s.title, t = g and g.t or "", quest = g and g.quest or 0, visit = g and g.visit or "" }
end
emit(out)`,
	}).emitted;
	return Object.values(out);
}

test('#5278: the Dire Maul pick-up guide goes inside once before Rabine Saturna', () => {
	const steps = pickup();
	assert.equal(steps[0].visit, 'dire-maul', JSON.stringify(steps));
	const rabine = steps.findIndex((s) => s.t === 'accept' && s.quest === 5527);
	assert.ok(rabine > 0, JSON.stringify(steps));
});

test('#5278: a character who has been inside Dire Maul goes straight to Rabine', () => {
	const steps = pickup('Polestar.CharState().dungeonsEntered = { ["dire-maul"] = true }');
	assert.ok(steps.every((s) => s.visit === ''), JSON.stringify(steps));
	assert.equal(steps[0].quest, 5527);
});

const BOTH = 'D.PickupsGuide("other-dungeon,dire-maul")';

test('#6109: the several dungeons\' pick-up guide goes inside Dire Maul once before Rabine Saturna', () => {
	const steps = pickup('', BOTH);
	const visit = steps.findIndex((s) => s.visit === 'dire-maul');
	const rabine = steps.findIndex((s) => s.t === 'accept' && s.quest === 5527);
	assert.ok(visit >= 0, JSON.stringify(steps));
	assert.ok(rabine > visit, JSON.stringify(steps));
	assert.ok(steps.some((s) => s.t === 'accept' && s.quest === 99811), JSON.stringify(steps));
	assert.equal(steps.filter((s) => s.visit !== '').length, 1, JSON.stringify(steps));
});

test('#6109: a character who has been inside Dire Maul gets no visit in the several dungeons\' guide', () => {
	const steps = pickup('Polestar.CharState().dungeonsEntered = { ["dire-maul"] = true }', BOTH);
	assert.ok(steps.every((s) => s.visit === ''), JSON.stringify(steps));
	assert.ok(steps.some((s) => s.t === 'accept' && s.quest === 5527), JSON.stringify(steps));
	assert.ok(steps.some((s) => s.t === 'accept' && s.quest === 99811), JSON.stringify(steps));
});

test('#6109: with no Dire Maul quest that waits on a visit, the several dungeons\' guide has no visit', () => {
	const steps = pickup('', 'D.PickupsGuide("other-dungeon")');
	assert.ok(steps.every((s) => s.visit === ''), JSON.stringify(steps));
	assert.equal(steps[0].quest, 99811, JSON.stringify(steps));
});
