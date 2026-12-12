'use strict';
// The planner's zone for a target (Travel.lua mapZoneOf): the walking maps hold one zone per 33-yard chunk, so a
// target's spot on the border of its own zone reads as the neighbour's. The Ancient Egg (Jintha'Alor, The
// Hinterlands, map 1425) reads Arathi Highlands on its chunk while the chunks beside it read The Hinterlands, and
// the plan flew a Hinterlands player to Arathi for it (#5927).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { plannerLua } = require('../tools/lib/travel/route');
const { runAddon } = require('./helpers/lua');

test('a target on its own zone\'s border is not moved to the neighbour by one chunk', () => {
	// Real chunk answers around the egg: Arathi at its chunk and on one side, The Hinterlands on the other.
	const [kinds] = runAddon({ script: plannerLua() + `
		ns.Nav.danger.ZoneAt = function(c, wx, wy) if c == 0 and wy > -3800 then return 1417 end return 1425 end
		local legs = ns.Nav.PlanRoute({
			c = 0, wx = 240.83, wy = -2154.81, map = 1425,
			target = { c = 0, wx = -758.63, wy = -3788.75, map = 1425, x = 57.5, y = 86.7, f = "e", label = "Ancient Egg" },
			faction = 1, known = { [43] = true, [16] = true },
		})
		local kinds = {}
		for _, leg in ipairs(legs or {}) do kinds[#kinds + 1] = leg.kind end
		emit(kinds)` }).emitted;
	assert.deepEqual(kinds, ['walk']);
});

test('a target well inside the neighbour\'s zone still moves to it', () => {
	const [kinds] = runAddon({ script: plannerLua() + `
		ns.Nav.danger.ZoneAt = function(c, wx, wy) return 1417 end
		local legs = ns.Nav.PlanRoute({
			c = 0, wx = 240.83, wy = -2154.81, map = 1425,
			target = { c = 0, wx = -758.63, wy = -3788.75, map = 1425, x = 57.5, y = 86.7, f = "e", label = "Ancient Egg" },
			faction = 1, known = { [43] = true, [16] = true },
		})
		local kinds = {}
		for _, leg in ipairs(legs or {}) do kinds[#kinds + 1] = leg.kind end
		emit(kinds)` }).emitted;
	assert.ok(kinds.includes('fly'), JSON.stringify(kinds));
});
