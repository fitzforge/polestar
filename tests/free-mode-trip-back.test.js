'use strict';
// Balanced counts the trip back (#b41c680e, Fitz's log): at Freewind Post with Steelsnap and the Incendia Agave still to
// do in Thousand Needles, A New Ore Sample's hand-in a flight away at Camp Taurajo came first, and the way back to the
// two after it. While open quests remain near the player, a stop far from all of them also costs the way back to the
// nearest (Polestar_FreeMode/Order.lua, Order.BALANCED `area` and `back`).
// The Codex is tests/fixtures/codex/free-mode.json plus the case in one zone, "Needle Flats" (map 9003, 4000 yd
// across), at the log's distances: from the player at its middle the agave 2 minutes' walk north-west, Steelsnap 4.5
// beyond it, and Tatternack (the ore sample's hand-in) under 3 minutes south-east, the other way.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
codex.zones['9003'] = { id: 9003, name: 'Needle Flats' };
codex.frames['9003'] = { c: 0, left: 5000, right: 1000, top: 2000, bottom: -2000 };
const npc = (id, name, x, y) => ({ id, name, level: 20, levelMax: 20, faction: null, rare: false, elite: false, boss: false, instance: null, roles: [],
	spawns: [{ map: 9003, x, y, f: 'e' }] });
codex.npcs['5401'] = npc(5401, 'Tatternack', 71, 71);
codex.npcs['5402'] = npc(5402, 'Steelsnap', 16, 17);
codex.npcs['5403'] = npc(5403, 'Magatha', 5, 5);
codex.objects['6401'] = { id: 6401, name: 'Incendia Agave', spawns: [{ map: 9003, x: 34, y: 35, f: 'e' }] };
codex.items['9401'] = { id: 9401, name: 'Incendia Agave', quality: 1, sources: [{ type: 'object', object: 6401, chance: 100 }] };
const quest = (id, title, end, objectives, xp) => ({ id, title, level: 20, minLevel: 15, faction: 'A', races: null, classes: null,
	start: { npc: [end], object: [], item: [] }, end: { npc: [end], object: [] }, objectives, pre: [], preAny: [], zone: 9003, rewards: [], choices: [], xp });
codex.quests['7401'] = quest(7401, 'A New Ore Sample', 5401, [], 2350);
codex.quests['7402'] = quest(7402, 'Steelsnap', 5403, [{ type: 'kill', id: 5402, count: 1, text: 'Steelsnap' }], 2450);
codex.quests['7403'] = quest(7403, 'Sacred Fire', 5403, [{ type: 'item', id: 9401, count: 8, text: 'Incendia Agave' }], 2200);
const pack = writeCodexPack(codex);
after(() => pack.cleanup());
const maps = Object.entries(codex.frames)
	.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
	.join('\n');

function first(set) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9003, 50, 50)`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local F, w = Polestar.Free, stub.world
w.accept(7401, { { text = "Hardened Tortoise Shell: 1/1", required = 1, type = "item", fulfilled = 1 } }, "A New Ore Sample")
w.progress(7401, 1, 1)
w.accept(7402, { { text = "Steelsnap slain: 0/1", required = 1 } }, "Steelsnap")
w.accept(7403, { { text = "Incendia Agave: 0/8", required = 8, type = "item" } }, "Sacred Fire")
stub.advance(1)
Polestar.Set("free.pick", "balanced")
assert(F.Start())
stub.advance(1)
${set}
F.Plan(true)
stub.advance(1)
local out = {}
for i, r in ipairs(F.Route()) do out[i] = r.title end
emit(out)`,
	}).emitted[0];
}

test('with the agave and Steelsnap still to do here, the far hand-in waits (#b41c680e)', () => {
	const before = first('Polestar.FreeOrder.BALANCED.back = 0');
	const now = first('');
	assert.equal(before[0], 'A New Ore Sample', 'the case: without the trip back the hand-in came first');
	assert.equal(now[0], 'Sacred Fire', now.join(' | '));
	assert.equal(now[now.length - 1], 'A New Ore Sample', 'the hand-in once nothing is left here');
});
