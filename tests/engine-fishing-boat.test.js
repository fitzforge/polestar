'use strict';
// A fishing water across the sea, on the real addon, the real walking maps and the real boats: a Night Elf in
// Auberdine whose best water is in the Wetlands. The water's minutes are the planner's cost to the stand the arrow
// leads to, and the journey Guide me starts takes the Auberdine boat to Menethil Harbor.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon, tocFiles, ADDONS } = require('./helpers/lua');
const { navParts } = require('../tools/lib/nav/parts');
const { DATA, needs } = require('./helpers/data');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const skip = needs('map-frames.json', 'zones.json') || (!fs.existsSync(path.join(ADDONS, 'Polestar_Nav', 'Routing')) && 'no walking maps in addon/Polestar_Nav');

// The stub world's maps (the live frame where it differs, else Era's) and the walking maps' packs.
function world() {
	const frames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const zones = JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'));
	const maps = Object.entries({ ...frames.era, ...frames.forever })
		.map(([id, f]) => {
			const z = zones[id] || {};
			return `w.addMap(${id}, { name = ${JSON.stringify(z.name || '')}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom}, parent = ${z.parent || 0}, mapType = ${z.type || 3} })`;
		})
		.join('\n');
	const packs = ['Polestar_Nav', ...navParts(path.join(ADDONS, 'Polestar_Nav'))]
		.map((n) => `stub.packs[${JSON.stringify(n)}] = { ${tocFiles(n).map((p) => JSON.stringify(p)).join(', ')} }`)
		.join('\n');
	return `${maps}\n${packs}`;
}

// Black Channel Marsh by Menethil Harbor, as the Fishing guide's builder writes it (stands at its shore).
const MARSH = '{ map = 1437, x = 13.1, y = 44.0, f = "e", faction = "A", lvl = { min = 20, max = 20 }, lap = 300, gain = 8.1, count = 3, area = "Black Channel Marsh", skill = 100, stands = "14.35,44.22;12.29,43.47;11.33,44.48;11.62,43.18;13.26,43.76;14.13,43.03;14.81,42.89", poly = "15.1,44.4;14.9,43.6;11.5,44.0" }';

test('fishing across the sea: Auberdine to a Wetlands water, its minutes the cost to its stand, the journey takes the boat', { skip }, () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua', 'stub_packs.lua'],
		before: `local w = stub.world
stub.clientBuild = "70532"
${world()}
function UnitPosition(unit)
	if unit ~= "player" or not w.map then return nil end
	local c, pos = C_Map.GetWorldPosFromMapPos(w.map, CreateVector2D(w.x / 100, w.y / 100))
	if not c then return nil end
	return pos.x, pos.y, 0, c
end
w.faction, w.race, w.raceName, w.raceID, w.class, w.className, w.classID = "Alliance", "NightElf", "NightElf", 4, "DRUID", "Druid", 11
w.level = 25
w.skills[356] = { name = "Fishing", rank = 112, maxRank = 150 }
w.items[6256] = 1
w.moveTo(1439, 36.4, 45.62) -- Auberdine's flight master
w.setZone("Darkshore", "Auberdine")`,
		// The guides' Era map frames (MapFrames.lua): the builder's waters are in Era percent (f = "e").
		addons: ['Polestar', { name: 'Polestar_Guides', files: ['Pack.lua', 'MapFrames.lua'] }],
		login: true,
		script: `
${TEST_PACK}
${TEST_SOURCE}
local E, N = Polestar.Engine, Polestar.Nav
Polestar.RegisterGuide({ id = "test/boat", pack = "test", title = "Fishing 75-150", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Fishing", skillLine = 356, from = 75, to = 150 } }, steps = {
	{ title = "Fish lakes and coasts until 150", section = 1, goals = {
		{ t = "skill", skill = "Fishing", skillLine = 356, level = 150, candidates = { ${MARSH} } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/boat")
for _ = 1, 100 do stub.advance(0.1) end
local first = E.AreaChoices(1, 1).list[1]
E.PickArea(1, 1, first.i)
for _ = 1, 100 do stub.advance(0.1) end
first = E.AreaChoices(1, 1).list[1]
local g = E.GetStepView(1).goals[1]
local secs = g.map and N.EstimateTravel(nil, { map = g.map, x = g.x, y = g.y, f = g.f })
local kinds = {}
for k, l in ipairs(N.GetRoute and N.GetRoute() or {}) do kinds[k] = l.kind end
emit({ name = first.name, minutes = first.minutes or false, target = { g.map or false, g.x or false, g.y or false },
	planned = secs and math.max(1, math.floor(secs / 60 + 0.5)) or false, legs = table.concat(kinds, ",") })`,
	}).emitted;
	assert.equal(out.name, 'Black Channel Marsh');
	const stands = MARSH.match(/stands = "([^"]+)"/)[1].split(';').map((p) => p.split(',').map(Number));
	assert.ok(out.target[0] === 1437 && stands.some(([x, y]) => x === out.target[1] && y === out.target[2]), `the arrow leads to a stand: ${out.target}`);
	assert.equal(out.minutes, out.planned, 'the water\'s minutes are the planner\'s cost to that stand');
	assert.match(out.legs, /boat/, `the journey takes the boat: ${out.legs}`);
});
