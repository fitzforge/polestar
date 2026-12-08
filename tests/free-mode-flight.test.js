'use strict';
// Free mode across a flight (#b41c680e, 0.4.4.3-rc1): Fitz flew from Freewind Post to Camp Taurajo to hand in A New Ore
// Sample; on landing, 85 yd from Tatternack, the first quest was Steelsnap, back in Thousand Needles. The flight had
// crossed into the Barrens near Steelsnap's spawn, the zone change planned from there, mid-air, and nothing planned
// again on the ground (the same map, the same quests). Polestar_FreeMode/Free.lua: no plan for what a flight passes
// through; the landing plans from where the player stands.
// The Codex is tests/fixtures/codex/free-mode.json plus that case's places, scaled down: "Taurajo Wilds" (map 9003,
// west of Hale's Reach) with Tatternack (the ore sample's hand-in) in its south and Steelsnap in its north-east,
// by the flight path; the flight takes off by Jandia in Hale's Reach's south-west corner.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
codex.zones['9003'] = { id: 9003, name: 'Taurajo Wilds' };
codex.frames['9003'] = { c: 0, left: 3000, right: 1000, top: 1000, bottom: -1000 };
const npc = (id, name, map, x, y) => ({ id, name, level: 20, levelMax: 20, faction: null, rare: false, elite: false, boss: false, instance: null, roles: [], spawns: [{ map, x, y, f: 'e' }] });
codex.npcs['5201'] = npc(5201, 'Tatternack', 9003, 50, 90);
codex.npcs['5202'] = npc(5202, 'Steelsnap', 9003, 95, 10);
codex.npcs['5203'] = npc(5203, 'Jandia', 9001, 12, 88);
const quest = (id, title, zone, end, objectives, xp) => ({ id, title, level: 20, minLevel: 15, faction: 'A', races: null, classes: null,
	start: { npc: [end], object: [], item: [] }, end: { npc: [end], object: [] }, objectives, pre: [], preAny: [], zone, rewards: [], choices: [], xp });
codex.quests['7201'] = quest(7201, 'A New Ore Sample', 9003, 5201, [], 2350);
codex.quests['7202'] = quest(7202, 'Steelsnap', 9003, 5001, [{ type: 'kill', id: 5202, count: 1, text: 'Steelsnap' }], 2450);
codex.quests['7203'] = quest(7203, 'Stolen Freewind Supplies', 9001, 5203, [], 2450);
const pack = writeCodexPack(codex);
after(() => pack.cleanup());

const maps = Object.entries(codex.frames)
	.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
	.join('\n');

// Takes off by Jandia with the ore sample ready (and Stolen Freewind Supplies ready for Jandia too, `stolen`), flies
// in over Steelsnap, lands by Tatternack: the first quest at take-off, over Steelsnap and once landed.
function fly(stolen) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 10, 90)`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
w.accept(7201, { { text = "Hardened Tortoise Shell: 1/1", required = 1, type = "item", fulfilled = 1 } }, "A New Ore Sample")
w.progress(7201, 1, 1)
w.accept(7202, { { text = "Steelsnap slain: 0/1", required = 1 } }, "Steelsnap")
${stolen ? 'w.accept(7203, { { text = "Stolen Freewind Supplies: 8/8", required = 8, type = "item", fulfilled = 8 } }, "Stolen Freewind Supplies")\nw.progress(7203, 1, 8)' : ''}
stub.advance(1)
assert(F.Start())
stub.advance(1)
local function first() return F.Route()[1].title end
local out = { takeoff = first() }
w.onTaxi = true
stub.fire("PLAYER_CONTROL_LOST")
stub.advance(2)
-- Over the border into Taurajo Wilds, Steelsnap 90 yd off the flight path.
w.moveTo(9003, 99, 12)
w.setZone("Taurajo Wilds", "")
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(2)
out.aloft = first()
-- Landed, Tatternack 80 yd away.
w.moveTo(9003, 50, 86)
w.onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(2)
out.landed = first()
out.live = E.GetStepView(E.GetStepIndex()).title
emit(out)`,
	}).emitted[0];
}

test('the quest flown for stays first through the flight and once landed, the ore sample\'s hand-in (#b41c680e)', () => {
	const o = fly(false);
	assert.equal(o.takeoff, 'A New Ore Sample');
	assert.equal(o.aloft, 'A New Ore Sample', 'no plan from mid-air over Steelsnap');
	assert.equal(o.landed, 'A New Ore Sample', 'landed by its hand-in');
	assert.equal(o.live, 'A New Ore Sample');
});

test('with Stolen Freewind Supplies still ready for Jandia at take-off, landing by Tatternack leads to the ore sample', () => {
	const o = fly(true);
	assert.equal(o.takeoff, 'Stolen Freewind Supplies', 'Jandia stands by the flight master');
	assert.notEqual(o.aloft, 'Steelsnap', 'no plan from mid-air over Steelsnap');
	assert.equal(o.landed, 'A New Ore Sample', 'landed: the hand-in 80 yd away, not Steelsnap or Jandia back at take-off');
});
