'use strict';
// Where a Lookup or Free mode collect step goes for a dropped quest item (Lookup/Guide.lua itemSpot): the source
// whose spawns give the most of what is still wanted, not the best single chance (#5229, king_iix: Improved
// Quality's ten Rage Scar Yeti Hides pointed at the one Lurking Feral Scar, 37%, in another part of Feralas,
// while 23 people in players' recordings looted them from the Rage Scar yetis in their cave, 26% each). One item
// still goes to the best chance: a named mob that always drops it beats a camp that rarely does.
// Synthetic Codex (tests/fixtures/codex/lookup.json).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const { luaValue } = require('../tools/lib/playtest');

const QUEST = 9980;
const HIDE = 8080;
const LONE = 5080; // one spawn, 37%
const CAMP = 5081; // eight spawns, 26%

function fixture(count) {
	const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures/codex/lookup.json'), 'utf8'));
	const npc = (id, name, spawns) => ({ id, name, level: 20, levelMax: null, faction: null, rare: false, elite: false, boss: false,
		instance: null, roles: [], spawns });
	codex.npcs[LONE] = npc(LONE, 'Lurking Yeti', [{ map: 9001, x: 70, y: 70, f: 'e' }]);
	codex.npcs[CAMP] = npc(CAMP, 'Cave Yeti', [30, 31, 32, 33, 34, 35, 36, 37].map((x) => ({ map: 9001, x, y: 30, f: 'e' })));
	codex.items[HIDE] = { id: HIDE, name: 'Yeti Hide', quality: 1, kind: 'item', spell: null, reqLevel: null,
		sources: [{ type: 'drop', npc: LONE, chance: 37, from: ['client'] }, { type: 'drop', npc: CAMP, chance: 26, from: ['client'] }] };
	codex.quests[QUEST] = { id: QUEST, title: 'Improved Hides', level: 20, minLevel: 10, faction: 'A', races: null, classes: null,
		start: { npc: [5008], object: [], item: [] }, end: { npc: [5008], object: [] }, pre: [], preAny: [], zone: 9001, rewards: [], choices: [],
		objectives: [{ type: 'item', id: HIDE, count, text: 'Yeti Hide' }] };
	return codex;
}

// The quest's Lookup guide: where its collect goal points.
function spot(count) {
	const codex = fixture(count);
	const pack = writeCodexPack(codex);
	const maps = Object.entries(codex.frames).map(([id, frame]) => `w.addMap(${id}, ${luaValue({ name: codex.zones[id].name, ...frame })})`).join('\n');
	try {
		return runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}\nlocal w = stub.world\n${maps}\nw.level = 20\nw.race, w.raceName, w.faction = "Human", "Human", "Alliance"\nw.class, w.className = "WARRIOR", "Warrior"\nw.moveTo(9001, 50, 50)`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml'] }],
			login: true,
			script: `assert(Polestar.Codex.Load())
local E = Polestar.Engine
local id, reason = Polestar.Lookup.Guide("quest", ${QUEST})
assert(id, "not opened: " .. tostring(reason))
local out
for _, step in ipairs(E.GetGuide().steps) do
	for _, goal in ipairs(step.goals) do
		if goal.t == "collect" and goal.item == ${HIDE} then out = { x = goal.x, y = goal.y } end
	end
end
emit(out or {})`,
		}).emitted[0];
	} finally {
		pack.cleanup();
	}
}

test('ten hides: the step goes to the camp of eight that drop it at 26%, not the lone mob at 37% (#5229)', () => {
	const at = spot(10);
	assert.equal(at.y, 30, JSON.stringify(at));
	assert.ok(at.x >= 30 && at.x <= 37, JSON.stringify(at));
});

test('one hide: the best chance still wins', () => {
	assert.deepEqual(spot(1), { x: 70, y: 70 });
});
