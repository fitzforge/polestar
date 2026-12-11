'use strict';
// A source's nearest spawn is priced with route plans (ns.TravelCost) only for
// the few spawns closest in a straight line, and only so many in one frame
// (#5770: a plan for every spawn of every dropper, "script ran too long").

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const { luaValue } = require('../tools/lib/playtest');

const ITEM = 9950;
const DROPPER = 5004;
const NEAREST_PLANS = 3;
const FRAME_PLANS = 30;

// `spawns` points on Amber Vale (9001) around the player at 50,50, none of
// them right by: the closest one in a straight line (49.6,50) is across a
// river from the player (the cost below), the one a route reaches first is
// 50.7,50.
function ring(n) {
	const out = [{ map: 9001, x: 49.6, y: 50 }, { map: 9001, x: 50.7, y: 50 }];
	for (let i = 0; out.length < n; i++) {
		const a = (i * 2.399) % (2 * Math.PI);
		const r = 5 + (i % 40);
		out.push({ map: 9001, x: +(50 + r * Math.cos(a)).toFixed(2), y: +(50 + r * Math.sin(a)).toFixed(2) });
	}
	return out;
}

function fixture(droppers) {
	const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures/codex/lookup.json'), 'utf8'));
	const sources = [];
	for (const [i, spawns] of droppers.entries()) {
		const id = DROPPER + i * 100;
		codex.npcs[id] = { ...codex.npcs[DROPPER], id, name: `Dropper ${i + 1}`, spawns };
		sources.push({ type: 'drop', npc: id, chance: 50, from: ['curated'] });
	}
	codex.items[ITEM] = { id: ITEM, name: 'Test Pelt', quality: 1, kind: 'item', sources };
	return codex;
}

// The route estimate the test stands in for Nav's: the straight line, plus a
// minute for a spawn west of x 50 (over the river), each call counted.
const COUNTED = `
local K = Polestar
plans = 0
K.TravelCost = function(from, to)
	plans = plans + 1
	local t = K.DirectTravelCost(from, to)
	if t and to.x < 50 then t = t + 60 end
	return t
end
`;

function run(codex, script) {
	const pack = writeCodexPack(codex);
	const maps = Object.entries(codex.frames).map(([id, frame]) => `w.addMap(${id}, ${luaValue({ name: codex.zones[id].name, ...frame })})`).join('\n');
	try {
		return runAddon({
			stubs: ['stub_world.lua'],
			before: `${pack.stubLua}\nlocal w = stub.world\n${maps}\nw.level = 20\nw.race, w.raceName, w.faction = "Human", "Human", "Alliance"\nw.class, w.className = "WARRIOR", "Warrior"\nw.moveTo(9001, 50, 50)`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Lookup/Lookup.xml'] }],
			login: true,
			script: `assert(Polestar.Codex.Load())\nlocal L = Polestar.Lookup\n${COUNTED}\n${script}`,
		}).emitted;
	} finally {
		pack.cleanup();
	}
}

test('a dropper with hundreds of spawns: a few route plans, the spot a route reaches first', () => {
	const [r] = run(fixture([ring(300)]), `
local rows = L.Sources("item", ${ITEM})
local row = rows[1]
local made = plans
-- The spawn every spawn's route would pick (the old way: one plan each).
local spawns, from = Polestar.Codex.Npc(${DROPPER}).spawns, Polestar.PlayerPoint()
local best, bestT
for _, s in ipairs(spawns) do
	local t = Polestar.TravelCost(from, s)
	if t and (not bestT or t < bestT) then best, bestT = s, t end
end
emit({ plans = made, x = row.x, y = row.y, travel = row.travel, bestX = best.x, bestY = best.y, bestT = bestT, spawns = #spawns })`);
	assert.equal(r.spawns, 300);
	assert.ok(r.plans <= NEAREST_PLANS, `at most ${NEAREST_PLANS} route plans for the dropper, made ${r.plans}`);
	assert.deepEqual([r.x, r.y], [r.bestX, r.bestY], 'the spot every route measured picks');
	assert.deepEqual([r.x, r.y], [50.7, 50], 'not the straight line\'s closest, across the river');
	assert.equal(r.travel, r.bestT);
});

test('many droppers: no more than a frame\'s route plans in one frame, every row still timed', () => {
	const droppers = Array.from({ length: 20 }, () => ring(40));
	const [r] = run(fixture(droppers), `
local rows = L.Sources("item", ${ITEM})
local timed = 0
for _, row in ipairs(rows) do if row.travel then timed = timed + 1 end end
local first = plans
-- The next frame plans again.
stub.advance(0.1)
plans = 0
local s = L.Nearest(Polestar.Codex.Npc(${DROPPER}).spawns, Polestar.PlayerPoint())
emit({ plans = first, rows = #rows, timed = timed, next = plans, x = s.x, y = s.y })`);
	assert.equal(r.rows, 20);
	assert.ok(r.plans <= FRAME_PLANS, `at most ${FRAME_PLANS} route plans in a frame, made ${r.plans}`);
	assert.equal(r.timed, 20, 'rows past the frame\'s plans get the straight line\'s time');
	assert.ok(r.next > 0 && r.next <= NEAREST_PLANS, `a new frame plans again: ${r.next}`);
	assert.deepEqual([r.x, r.y], [50.7, 50]);
});

test('cross-continent spawns: a fast portal or boat on another continent is still priced and chosen', () => {
	const spawns = [];
	for (let i = 0; i < 200; i++) {
		spawns.push({ map: 9001, x: 5 + (i % 20) * 0.5, y: 5 + Math.floor(i / 20) * 0.5 });
	}
	for (let i = 0; i < 5; i++) spawns.push({ map: 9010, x: 50 + i, y: 50 });
	for (let i = 0; i < 5; i++) spawns.push({ map: 9011, x: 50 + i, y: 50 });
	const codex = fixture([spawns]);
	codex.zones['9010'] = { name: 'Far Reach' };
	codex.zones['9011'] = { name: 'Portal Cove' };
	codex.frames['9010'] = { c: 2, left: 0, right: 1000, top: 1000, bottom: 0 };
	codex.frames['9011'] = { c: 2, left: 1000, right: 2000, top: 1000, bottom: 0 };
	const [r] = run(codex, `
local K = Polestar
plans = 0
K.TravelCost = function(from, to)
	plans = plans + 1
	if to.map == 9011 then return 40 end
	if to.map == 9010 then return 500 end
	return K.DirectTravelCost(from, to)
end
local rows = L.Sources("item", ${ITEM})
local row = rows[1]
local made = plans
local all, from = K.Codex.Npc(${DROPPER}).spawns, K.PlayerPoint()
local best, bestT
for _, s in ipairs(all) do
	local t = K.TravelCost(from, s)
	if t and (not bestT or t < bestT) then best, bestT = s, t end
end
emit({ plans = made, map = row.map, travel = row.travel, bestMap = best.map, bestT = bestT, total = #all })`);
	assert.equal(r.total, 210);
	assert.ok(r.plans <= NEAREST_PLANS + 3, `bounded plans across continents, made ${r.plans}`);
	assert.equal(r.map, r.bestMap, 'fast cross-continent portal spawn is found');
	assert.equal(r.travel, r.bestT);
	assert.equal(r.map, 9011);
});

test('direct (tooltip) lookup on wide droppers matches brute-force DirectTravelCost', () => {
	const codex = fixture([ring(200), [{ map: 9010, x: 20, y: 20 }, { map: 9011, x: 80, y: 80 }]]);
	codex.zones['9010'] = { name: 'Far Reach' };
	codex.zones['9011'] = { name: 'Portal Cove' };
	codex.frames['9010'] = { c: 2, left: 0, right: 1000, top: 1000, bottom: 0 };
	codex.frames['9011'] = { c: 2, left: 1000, right: 2000, top: 1000, bottom: 0 };
	const [r] = run(codex, `
local K = Polestar
local from = K.PlayerPoint()
local function brute(spawns)
	local best, bestT
	for _, s in ipairs(spawns) do
		local t = K.DirectTravelCost(from, s)
		if t and (not bestT or t < bestT) then best, bestT = s, t end
	end
	return best, bestT
end
local s1 = K.Codex.Npc(${DROPPER}).spawns
local s2 = K.Codex.Npc(${DROPPER + 1}).spawns
local g1, t1 = L.Nearest(s1, from, true)
local b1, bt1 = brute(s1)
local g2, t2 = L.Nearest(s2, from, true)
local b2, bt2 = brute(s2)
emit({
	same = g1.map == b1.map and g1.x == b1.x and g1.y == b1.y and t1 == bt1,
	cross = g2.map == b2.map and g2.x == b2.x and g2.y == b2.y and t2 == bt2,
})
`);
	assert.equal(r.same, true);
	assert.equal(r.cross, true);
});
