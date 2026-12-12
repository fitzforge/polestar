'use strict';
// An area goal's pick changing in a background tab (Core/Engine.lua Own.areaChanged; a 0.4.4 test build, a level 4 Tauren on
// Red Cloud Mesa: "Engine.lua:7168: attempt to index field '?' (a nil value)" in stepGroups). The Engine reads a
// background tab by loading it (evaluate's pass over the other tabs, Engine.OtherTabPlaces for the other-tab card);
// an area pick made there fired AREA_CHANGED at once, so its listeners (the map layers, whose node markers walk every
// tab: Engine.TabNodeWants) ran with that tab loaded as if it were the active one, and the helper they called
// switched back to the active tab under the reader, which went on with the background tab's step number on the
// active guide: step 6 of a gathering guide on a guide of four steps. Now the event waits for the next frame while a
// background tab is loaded, and a helper that loads other tabs switches back to the tab it found loaded.
// Stub world as tests/engine-area-choice.test.js: Mulgore, the Barrens and Durotar side by side, 5000 yd each.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const box = (x1, y1, x2, y2) => `${x1},${y1};${x2},${y1};${x2},${y2};${x1},${y2}`;
const area = (map, name, poly, x, y, lvl) =>
	`{ map = ${map}, x = ${x}, y = ${y}, faction = "H", lvl = { min = ${lvl}, max = ${lvl} }, lap = 300, yield = 10, count = 12, area = "${name}", poly = "${poly}" }`;
// The player stands in Red Cloud Mesa, safe from level 5: at 4 the pick is Skywatcher Plateau, at 5 Red Cloud Mesa.
const RED_CLOUD = area(1412, 'Red Cloud Mesa', box(40, 78, 50, 90), 45, 84, 5);
const SKYWATCH = area(1412, 'Skywatcher Plateau', box(20, 30, 28, 40), 24, 35, 1);
const DONE = '{ goals = { { t = "level", level = 1 } } }';

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `
local w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 0, right = -5000, top = 0, bottom = -5000 })
w.addMap(1413, { name = "The Barrens", c = 1, left = -5000, right = -10000, top = 0, bottom = -5000 })
w.race, w.raceName, w.faction = "Tauren", "Tauren", "Horde"
w.level = 4
w.moveTo(1412, 45, 84)
`,
		addons: ['Polestar'],
		script: `${TEST_PACK}
${TEST_SOURCE}
Polestar.Set("nav.travel", false)
Polestar.Nav.danger.ZoneAt = function(c, wx, wy) return wy > -5000 and 1412 or 1413 end
local levels = { [1412] = { 1, 10 }, [1413] = { 10, 25 } }
Polestar.Maps.GetZoneLevels = function(id) local l = levels[id]; if l then return l[1], l[2], l[1] end end
-- A gathering guide whose live step is its sixth, and a guide of four steps.
Polestar.RegisterGuide({ id = "test/areas", pack = "test", title = "Mining", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	${DONE}, ${DONE}, ${DONE}, ${DONE}, ${DONE},
	{ title = "Mine 140 Copper Ore", goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${RED_CLOUD}, ${SKYWATCH} } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
local function far(n) return { title = "Far " .. n, goals = { { t = "goto", map = 1413, x = 10 * n, y = 50, text = "Far " .. n } } } end
Polestar.RegisterGuide({ id = "test/four", pack = "test", title = "Four", minLevel = 1, maxLevel = 60, steps = { far(1), far(2), far(3), far(4) } })
for i = 1, 6 do
	Polestar.RegisterGuide({ id = "test/filler" .. i, pack = "test", title = "Filler " .. i, steps = { ${DONE} } })
end
E = Polestar.Engine
local w = stub.world
stub.login()
E.SetGuide("test/four")
stub.advance(0.6)
-- A listener as the map layers are: it reads the active guide and walks every tab.
seen = {}
Polestar.On("AREA_CHANGED", function()
	seen[#seen + 1] = E.GetGuide().id .. "@" .. tostring(E.GetStepIndex())
	E.TabNodeWants()
end)
${script}`,
	}).emitted[0];
}

test('an area picked in a background tab beyond six: its listeners see the active guide, which keeps its own step', () => {
	const out = run(`
-- The gathering guide behind the active tab; a level-up moves its area goal's pick (evaluate's pass over that tab,
-- or the other-tab card reading it).
for i = 1, 6 do E.OpenTab("test/filler" .. i, false) end
local index = E.OpenTab("test/areas", false)
stub.advance(0.6)
local n0 = #seen
w.setLevel(5)
local places = E.OtherTabPlaces()
stub.advance(0.6)
local before = E.GetTabs()[8].stepIndex
stub.advance(0.1)
emit({ index = index, background = before, active = E.GetGuide().id, step = E.GetStepIndex(), count = E.GetStepCount(), n0 = n0, n = #seen,
	seen = table.concat(seen, " "), card = places[1] and (places[1].guideId .. "@" .. places[1].step) or false })`);
	assert.equal(out.index, 8, 'the gathering guide is open beyond the old cap');
	assert.equal(out.background, 6, 'the gathering guide is on its sixth step');
	assert.ok(out.n > out.n0, `the level-up moved the pick: ${out.seen}`);
	for (const s of out.seen.split(' ')) assert.match(s, /^test\/four@[1-4]$/, `AREA_CHANGED saw ${s}`);
	assert.equal(out.active, 'test/four');
	assert.equal(out.count, 4);
	assert.ok(out.step >= 1 && out.step <= 4, `the active guide's step: ${out.step}`);
	assert.equal(out.card, 'test/areas@6', 'the other-tab card reads the gathering guide\'s own step');
});
