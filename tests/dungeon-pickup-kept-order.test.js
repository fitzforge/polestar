'use strict';
// A pick-up guide rebuilt without the player's position (after /reload) keeps the order planned when it was
// opened (Dungeons.OrderStops). A stop that order lacks, one the plan took on since, goes where it adds the
// least travel, not after every kept stop: imp's Sunken Temple guide (#5214, #5215) left Gryphon Master
// Talonaxe's and Rhapsody Shindigger's hand-ins at Aerie Peak until after the Kalimdor steps.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function order(saved) {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local D = Polestar.Dungeons
local function at(x, y) return { map = 1, x = x, y = y } end
-- The Hinterlands around x 0, Kalimdor at x 100; travel is the distance.
local stops = {
	{ key = "gExile", inP = at(0, 0), outP = at(0, 0), deps = {} },
	{ key = "a4142", inP = at(100, 0), outP = at(100, 0), deps = {} },
	{ key = "t4142", inP = at(100, 5), outP = at(100, 5), deps = { 2 } },
	{ key = "t1450", inP = at(1, 0), outP = at(1, 0), deps = {} },
	{ key = "a1451", inP = at(1, 0), outP = at(1, 0), deps = { 4 } },
	{ key = "t1451", inP = at(2, 1), outP = at(2, 1), deps = { 5 } },
}
local function travel(a, b) return math.sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) end
Polestar.CharState().dungeonPickup = { ["sunken-temple"] = ${JSON.stringify(saved).replace('[', '{').replace(/]$/, '}')} }
local o = D.OrderStops(stops, nil, at(50, 50), "dungeonPickup", "sunken-temple", { travel = travel })
local keys = {}
for i, s in ipairs(o) do keys[i] = stops[s].key end
emit(keys)`,
	}).emitted;
	return Object.values(out);
}

test('#5214, #5215: stops the kept order lacks go beside the kept stop at their place, not after Kalimdor', () => {
	const keys = order(['gExile', 'a4142', 't4142']);
	assert.equal(keys.length, 6);
	const at = (k) => keys.indexOf(k);
	assert.ok(at('t1450') < at('a4142') && at('t1451') < at('a4142'), keys.join(' '));
	assert.ok(at('t1450') < at('a1451') && at('a1451') < at('t1451'), 'each after what it needs');
	assert.ok(at('gExile') < at('a4142') && at('a4142') < at('t4142'), 'the kept stops keep their order');
});

test('with every stop kept, the kept order stands', () => {
	assert.deepEqual(order(['a4142', 't4142', 't1450', 'a1451', 't1451', 'gExile']), ['a4142', 't4142', 't1450', 'a1451', 't1451', 'gExile']);
});
