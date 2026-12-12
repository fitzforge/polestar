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

test('a target on a connected zone\'s border is not moved to the neighbour by one chunk', () => {
	// The Hinterlands (1425) and Hillsbrad Foothills (1424) are joined by a crossing; a target on the border whose
	// chunk reads Hillsbrad while a chunk 34 yd away reads The Hinterlands must still stay in The Hinterlands.
	const [out] = runAddon({ script: plannerLua() + `
		ns.Nav.danger.ZoneAt = function(c, wx, wy) if c == 0 and wy > -1810 then return 1424 end return 1425 end
		local zone = ns.Nav.travel.ZoneOf(1425, 0, -500, -1800, true)
		local legs = ns.Nav.PlanRoute({
			c = 0, wx = 240.83, wy = -2154.81, map = 1425,
			target = { c = 0, wx = -500, wy = -1800, map = 1425, label = "Border spot" },
			faction = 1, known = { [43] = true, [14] = true },
		})
		local kinds = {}
		for _, leg in ipairs(legs or {}) do kinds[#kinds + 1] = leg.kind end
		emit({ zone = zone, kinds = kinds })` }).emitted;
	assert.equal(out.zone, 1425);
	assert.deepEqual(out.kinds, ['walk']);
});

test('a target well inside a connected neighbour\'s zone still moves to it (and unconnected zones stay put)', () => {
	const [out] = runAddon({ script: plannerLua() + `
		-- Connected neighbour (1425 <-> 1424): all surrounding chunks read 1424, so the target moves to 1424.
		ns.Nav.danger.ZoneAt = function(c, wx, wy) return 1424 end
		local connectedZone = ns.Nav.travel.ZoneOf(1425, 0, -500, -1800, true)
		local legs = ns.Nav.PlanRoute({
			c = 0, wx = 240.83, wy = -2154.81, map = 1425,
			target = { c = 0, wx = -500, wy = -1800, map = 1425, label = "Hillsbrad spot" },
			faction = 1, known = { [43] = true, [14] = true },
		})
		local kinds = {}
		for _, leg in ipairs(legs or {}) do kinds[#kinds + 1] = leg.kind end
		-- Sparse/nil neighbours around a connected target also move to the neighbour cleanly.
		ns.Nav.danger.ZoneAt = function(c, wx, wy)
			if c == 0 and math.abs(wx + 500) < 10 and math.abs(wy + 1800) < 10 then return 1424 end
		end
		local nilNbrZone = ns.Nav.travel.ZoneOf(1425, 0, -500, -1800, true)
		-- Unconnected neighbour (1425 <-> 1417, #5993): stays in 1425 even when every chunk reads 1417.
		ns.Nav.danger.ZoneAt = function(c, wx, wy) return 1417 end
		local unconnectedZone = ns.Nav.travel.ZoneOf(1425, 0, -758.63, -3788.75, true)
		emit({
			connectedZone = connectedZone,
			kinds = kinds,
			nilNbrZone = nilNbrZone,
			unconnectedZone = unconnectedZone,
		})` }).emitted;
	assert.equal(out.connectedZone, 1424);
	assert.ok(out.kinds.length > 1, JSON.stringify(out.kinds));
	assert.equal(out.nilNbrZone, 1424);
	assert.equal(out.unconnectedZone, 1425);
});
