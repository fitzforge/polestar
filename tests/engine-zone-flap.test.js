'use strict';
// A step done on entering a building still completes at the door (#5019's fix: a subzone or indoor change near where
// the last one was re-ranks no candidate places and plans no journey again, but the step is still evaluated on it).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

test('a goto into a building completes on stepping in, after steps in and out at its door', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		before: `
local w = stub.world
w.addMap(1424, { name = "Hillsbrad Foothills", c = 0, left = 1066.667, right = -2133.333, top = 400, bottom = -1733.333 })
w.addAreaName(271, "Southshore Town Hall")
w.race, w.raceName, w.faction = "Human", "Human", "Alliance"
w.level = 33
w.moveTo(1424, 49.41, 59.12)
w.zone, w.subzone, w.indoors = "Hillsbrad Foothills", "Southshore", false
`,
		addons: ['Polestar'],
		script: `${TEST_PACK}
${TEST_SOURCE}
Polestar.Set("nav.travel", false)
Polestar.RegisterGuide({ id = "test/hall", pack = "test", title = "Hall", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Level 34", goals = { { t = "level", level = 34 } } },
	{ title = "Into the Town Hall", goals = { { t = "goto", map = 1424, x = 49.17, y = 59.12, area = 271, text = "Southshore Town Hall" } } },
	{ title = "Next", goals = { { t = "goto", map = 1424, x = 30, y = 30, text = "Far" } } },
} })
local E, w = Polestar.Engine, stub.world
stub.login()
E.SetGuide("test/hall")
stub.advance(1)
local function door(inside)
	w.moveTo(1424, inside and 49.17 or 49.41, 59.12)
	w.indoors = inside
	w.subzone = inside and "Southshore Town Hall" or "Southshore"
	stub.fire("ZONE_CHANGED")
	stub.fire("ZONE_CHANGED_INDOORS")
end
local seen = {}
-- In and out at the door a few times on the first step, then the level comes outside it: the Town Hall's step is
-- the live one, and the re-ranks are held at this door from here on.
door(true); door(false); door(true); door(false)
stub.advance(0.5)
w.setLevel(34)
stub.advance(0.5)
seen[#seen + 1] = E.GetStepIndex()
-- The step in, and the evaluation it asks for (the next frame), before the arrival poll's half second.
door(true)
stub.advance(0.15)
seen[#seen + 1] = E.GetStepIndex()
emit({ seen = seen })`,
	}).emitted;
	const seen = Object.values(out.seen);
	assert.equal(seen[0], 2, `at level 34, outside, the Town Hall's step is live (steps seen: ${seen.join(', ')})`);
	assert.equal(seen[1], 3, `stepping into the Town Hall ends the step (steps seen: ${seen.join(', ')})`);
});
