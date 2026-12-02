'use strict';
// A quest's Lookup guide names where a quest item comes from ("Collect Oats from Sack of Oats", Lookup/Guide.lua
// itemFrom), but not an object that has the item's own name: that object is the item lying there (#4929,
// YamanNekon: on a zhCN client the Lookup guide for Stuff 'Em and Stick 'Em read 从 Bundle of Hay 收集 一捆干草,
// the item in Chinese and the object, which no language's names have, in English). The compiled guides already
// leave such a source out (Core/Engine.lua goalText: `from` the item's name); the Lookup guide's item name is the
// client's, so the names are compared there in English. The source's id and kind stay: the dungeon pick-up guide
// reads an object source at the giver (Dungeons/Pickup.lua atGiver: Blueleaf Tubers' Snufflenose Owner's Manual
// in Ratchet, #2439 and #4042). A mob of the item's own name (Marsh Crawler) is not this fix's case: it stays named.
// Synthetic Codex (tests/fixtures/codex/lookup.json).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const { luaValue } = require('../tools/lib/playtest');

const QUEST = 9960;
const HAY = 8060; // from the object Bundle of Hay (6060)
const OATS = 8061; // from the object Sack of Oats (6061)
const CRAWLER = 8062; // dropped by the mob Marsh Crawler (5070), of the same name

function fixture() {
	const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures/codex/lookup.json'), 'utf8'));
	const object = (id, name, x) => ({ id, name, treasure: false, spawns: [{ map: 9001, x, y: 60, f: 'e' }] });
	const item = (id, name, object) => ({ id, name, quality: 1, kind: 'item', spell: null, reqLevel: null,
		sources: [{ type: 'object', object, chance: 100, from: ['client'] }] });
	codex.objects[6060] = object(6060, 'Bundle of Hay', 52);
	codex.objects[6061] = object(6061, 'Sack of Oats', 56);
	codex.items[HAY] = item(HAY, 'Bundle of Hay', 6060);
	codex.items[OATS] = item(OATS, 'Oats', 6061);
	codex.npcs[5070] = { id: 5070, name: 'Marsh Crawler', level: 18, levelMax: null, faction: null, rare: false, elite: false, boss: false,
		instance: null, roles: [], spawns: [{ map: 9001, x: 60, y: 60, f: 'e' }] };
	codex.items[CRAWLER] = { id: CRAWLER, name: 'Marsh Crawler', quality: 1, kind: 'item', spell: null, reqLevel: null,
		sources: [{ type: 'drop', npc: 5070, chance: 100, from: ['client'] }] };
	codex.quests[QUEST] = { id: QUEST, title: 'Stuffed Scarecrows', level: 18, minLevel: 10, faction: 'A', races: null, classes: null,
		start: { npc: [5008], object: [], item: [] }, end: { npc: [5008], object: [] }, pre: [], preAny: [], zone: 9001, rewards: [], choices: [],
		objectives: [{ type: 'item', id: HAY, count: 3, text: 'Bundle of Hay' }, { type: 'item', id: OATS, count: 2, text: 'Oats' },
			{ type: 'item', id: CRAWLER, count: 1, text: 'Marsh Crawler' }] };
	return codex;
}

// The quest's Lookup guide on a client in `locale`, its collect lines as the guide window shows them.
function lines(locale, names) {
	const codex = fixture();
	const pack = writeCodexPack(codex);
	const maps = Object.entries(codex.frames).map(([id, frame]) => `w.addMap(${id}, ${luaValue({ name: codex.zones[id].name, ...frame })})`).join('\n');
	const items = Object.entries(names).map(([id, name]) => `w.itemInfo[${id}] = { name = ${JSON.stringify(name)} }`).join('\n');
	try {
		return runAddon({
			stubs: ['stub_world.lua'],
			before: `GetLocale = function() return ${JSON.stringify(locale)} end
${pack.stubLua}\nlocal w = stub.world\n${maps}\n${items}\nw.level = 20\nw.race, w.raceName, w.faction = "Human", "Human", "Alliance"\nw.class, w.className = "WARRIOR", "Warrior"\nw.moveTo(9001, 50, 50)`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml'] },
				...(locale === 'zhCN' ? [{ name: 'Polestar_zhCN', files: ['Interface.lua'] }] : [])],
			login: true,
			script: `assert(Polestar.Codex.Load())
local E = Polestar.Engine
local id, reason = Polestar.Lookup.Guide("quest", ${QUEST})
assert(id, "not opened: " .. tostring(reason))
local out = {}
for s, step in ipairs(E.GetGuide().steps) do
	local view = E.GetStepView(s)
	for g, goal in ipairs(step.goals) do
		if goal.t == "collect" and goal.quest == ${QUEST} then out[#out + 1] = { view.goals[g].text, goal.fromId or false } end
	end
end
emit(out)`,
		}).emitted[0];
	} finally {
		pack.cleanup();
	}
}

const rows = (out) => Object.values(out).map((r) => Object.values(r));

test("a Lookup guide names no object that has the item's own name, and still names one that does not (#4929, YamanNekon)", () => {
	assert.deepEqual(rows(lines('enUS', {})), [
		// The object's id stays (Dungeons/Pickup.lua atGiver, Engine latchCast); only the line leaves it out.
		['Collect Bundle of Hay', 6060], ['Collect Oats from Sack of Oats', 6061],
		// A mob of the item's name keeps its id (the target button and free mode lead to it); the Engine leaves its name out.
		['Collect Marsh Crawler', 5070],
	]);
});

test('on a zhCN client the item in Chinese is not named as coming from its English-named object (#4929, YamanNekon)', () => {
	const out = rows(lines('zhCN', { [HAY]: '一捆干草', [OATS]: '燕麦', [CRAWLER]: '沼泽爬行者' }));
	// The mob line (Marsh Crawler) is left out: a mob of the item's own name is not this fix's case.
	assert.deepEqual(out.slice(0, 2), [['收集 一捆干草', 6060], ['从 Sack of Oats 收集 燕麦', 6061]]);
});

// Blueleaf Tubers (#2439, #4042): carried, its Snufflenose Owner's Manual (from an object of the same name, by
// Mebok in Ratchet) missing from the bags, the dungeon pick-up plan still takes the player to the giver. In every
// language: the Lookup step keeps the object as the item's source while its line leaves it out.
const MANUAL_QUEST = 9970;
const MANUAL = 8070; // from the object Snufflenose Owner's Manual (6070), at the giver
function fetched(locale, names) {
	const codex = fixture();
	codex.objects[6070] = { id: 6070, name: "Snufflenose Owner's Manual", treasure: false, spawns: [{ map: 9001, x: 48, y: 50, f: 'e' }] };
	codex.items[MANUAL] = { id: MANUAL, name: "Snufflenose Owner's Manual", quality: 1, kind: 'item', spell: null, reqLevel: null,
		sources: [{ type: 'object', object: 6070, chance: 100, from: ['client'] }] };
	codex.quests[MANUAL_QUEST] = { id: MANUAL_QUEST, title: 'Blueleaf Tubers', level: 20, minLevel: 10, faction: 'A', races: null, classes: null,
		start: { npc: [5008], object: [], item: [] }, end: { npc: [5008], object: [] }, pre: [], preAny: [], zone: 9001, rewards: [], choices: [],
		objectives: [{ type: 'item', id: MANUAL, count: 1, text: "Snufflenose Owner's Manual" }] };
	const dungeon = { name: 'Ashen Crypt', minLevel: 18, maxLevel: 26, entrance: { map: 9001, x: 30, y: 70, f: 'e' }, quests: { A: 1, H: 0 } };
	const page = { quests: [{ id: MANUAL_QUEST, title: 'Blueleaf Tubers', faction: 'A', level: 20, minLevel: 10, bosses: [] }], chain: {} };
	const pack = writeCodexPack(codex);
	const maps = Object.entries(codex.frames).map(([id, frame]) => `w.addMap(${id}, ${luaValue({ name: codex.zones[id].name, ...frame })})`).join('\n');
	const items = Object.entries(names).map(([id, name]) => `w.itemInfo[${id}] = { name = ${JSON.stringify(name)} }`).join('\n');
	try {
		return runAddon({
			stubs: ['stub_world.lua'],
			before: `GetLocale = function() return ${JSON.stringify(locale)} end
${pack.stubLua}
local w = stub.world
${maps}
${items}
w.level = 20
w.race, w.raceName, w.faction = "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 50, 50)
w.onQuest(${MANUAL_QUEST}, { { text = "Snufflenose Owner's Manual", type = "item", required = 1, fulfilled = 0 } }, "Blueleaf Tubers")`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml'] },
				...(locale === 'zhCN' ? [{ name: 'Polestar_zhCN', files: ['Interface.lua'] }] : [])],
			login: true,
			script: `assert(Polestar.Codex.Load())
local D = Polestar.Dungeons
D.Register("meta", { schema = 1 })
D.Register("dungeon", { ashen_crypt = ${luaValue(dungeon)} }, { ashen_crypt = ${JSON.stringify(`return ${luaValue(page)}`)} })
local plan = assert(D.PickupPlan("ashen_crypt"))
local out = {}
for _, f in ipairs(plan.fetch or {}) do out[#out + 1] = f.quest.id end
emit(out)`,
		}).emitted[0];
	} finally {
		pack.cleanup();
	}
}

test("a carried quest whose item lies by its giver, an object of the item's own name, still takes the pick-up plan there, in every language (#4929, #4042)", () => {
	assert.deepEqual(Object.values(fetched('enUS', {})), [MANUAL_QUEST]);
	// 地鼠训练手册: the shipped zhCN name of item 5897, the Snufflenose Owner's Manual (Polestar_zhCN/Names.lua).
	assert.deepEqual(Object.values(fetched('zhCN', { [MANUAL]: '地鼠训练手册' })), [MANUAL_QUEST]);
});
