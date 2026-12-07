'use strict';
// Gathering areas' trips (Fitz: the travel planner owns every trip, no hand-written "Go to X"): an
// area's "N min" in the window and its Guide me both come from the full travel planner (Nav.EstimateTravel: walks,
// flights, boats, zeppelins, portals, the Hearthstone, teleports), never a straight line. One case per transport, on
// the real travel data (Nav/TravelData.lua) and the real map frames (data/forever/map-frames.json), the walking maps
// off (nav.navRouting false: walks are the planner's estimates): the area's minutes are the planner's trip to where
// Guide me leads (Core/Engine.lua Own.areaWay), and the journey's legs take that transport.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { DATA, needs } = require('./helpers/data');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const skip = needs('map-frames.json', 'zones.json') || (!fs.existsSync(path.join(__dirname, '..', 'addon', 'Polestar_Guides', 'MapFrames.lua')) && 'addon/Polestar_Guides/MapFrames.lua not built (forge compile)');

// The stub world's maps: the live (Forever) frame where it differs, else Era's (as nav-e2e.rs).
function mapsLua() {
	const frames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const zones = JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'));
	const all = new Map();
	for (const set of ['era', 'forever']) for (const [id, f] of Object.entries(frames[set] || {})) all.set(Number(id), f);
	return [...all].map(([id, f]) => {
		const z = zones[String(id)] || {};
		return `w.addMap(${id}, { name = ${JSON.stringify(z.name || '')}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom}, parent = ${z.parent || 0}, mapType = ${z.type || 3} })`;
	}).join('\n');
}

// One area candidate on `map` (Era map percent), a box from (x1, y1) to (x2, y2).
const area = (map, name, [x1, y1, x2, y2], faction) => `{ map = ${map}, x = ${(x1 + x2) / 2}, y = ${(y1 + y2) / 2}, f = "e", faction = "${faction}", lvl = { min = 1, max = 1 }, lap = 300, yield = 10, count = 12, area = "${name}", items = "2770", poly = "${x1},${y1};${x2},${y1};${x2},${y2};${x1},${y2}" }`;

// A character (`who`: faction, race, class, level, where on a map's Era percent, flight masters known by name, the
// Hearthstone's inn, spells, items and the zone maps it has explored whole) with one gathering step whose only area is `cand`: the window's minutes for it,
// the planner's trip to where Guide me leads, and the journey's legs.
function trip(who, cand) {
	const known = JSON.stringify(who.fps || []).replace(/^\[/, '{').replace(/\]$/, '}');
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `local w = stub.world
${mapsLua()}
function UnitPosition(unit)
	if unit ~= "player" or not w.map or w.inInstance then return nil end
	local c, pos = C_Map.GetWorldPosFromMapPos(w.map, CreateVector2D(w.x / 100, w.y / 100))
	if not c then return nil end
	return pos.x, pos.y, 0, c
end
w.faction, w.race, w.raceName = "${who.faction}", "${who.race}", "${who.race}"
w.class, w.className = "${who.class || 'WARRIOR'}", "${who.class || 'Warrior'}"
w.level = ${who.level}
w.bindLocation = ${JSON.stringify(who.bind || '')}
${(who.items || []).map((i) => `w.items[${i}] = 1`).join('\n')}
${(who.spells || []).map((s) => `w.spells[${s}] = true`).join('\n')}
${(who.explored || []).map((m, i) => `w.addArea(${m}, 0, 0, 100, 100, ${9900 + i}); w.explore(${9900 + i})`).join('\n')}
w.moveTo(${who.at.join(', ')})`,
		addons: ['Polestar', { name: 'Polestar_Guides', files: ['MapFrames.lua'] }],
		saved: { Polestar: 'PolestarDB = { schema = 1, settings = { nav = { navRouting = false } } }' },
		login: true,
		script: `${TEST_PACK}
${TEST_SOURCE}
local E, N, C = Polestar.Engine, Polestar.Nav, Polestar.Compat
Polestar.Set("nav.travel", true)
-- The flight masters the character knows (by name, as a flight map lists them).
local names = ${known}
local taxi = Polestar.CharState().flags
taxi.taxi = taxi.taxi or {}
for id = 1, 600 do
	local node = N.GetTaxiNode and N.GetTaxiNode(id)
	if node then
		for _, name in ipairs(names) do if node.name == name then taxi.taxi[id] = true end end
	end
end
Polestar.RegisterGuide({ id = "test/trip", pack = "test", title = "Mining", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Mine 140 Copper Ore", goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${cand} } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/trip")
for _ = 1, 40 do stub.advance(0.25) end
local v = E.AreaChoices(1, 1)
local t = N.GetTarget()
local to = t and { map = t.map, x = t.x, y = t.y, f = t.f }
local s = to and N.EstimateTravel(nil, to)
local legs, ci = N.GetRoute()
local out = { minutes = v and v.list[1] and v.list[1].minutes or false, seconds = s or false, legs = {}, total = false, straight = false }
for i = ci or 1, legs and #legs or 0 do
	local l = legs[i]
	out.legs[#out.legs + 1] = { kind = l.kind, transport = l.transport and (l.transport.kind or l.transport.id) or false, label = l.label or false }
	if i == (ci or 1) then out.total = l.seconds + (l.rest or 0) end
end
-- The straight-line time at the run speed (7 yd/s) on one continent, for contrast.
local pc, px, py = C.GetPlayerWorldPosition()
local tc, tx, ty
if to then tc, tx, ty = C.MapToWorld(to.map, to.x, to.y, to.f) end
if pc and tc == pc then out.straight = math.sqrt((tx - px) ^ 2 + (ty - py) ^ 2) / 7 end
emit(out)`,
	}).emitted[0];
}

const kinds = (out) => out.legs.map((l) => (l.kind === 'transport' || l.transport ? l.transport || l.kind : l.kind));
function samePlannerTrip(out, what) {
	assert.ok(out.seconds > 0, `${what}: the planner prices the trip (${JSON.stringify(out)})`);
	assert.equal(out.minutes, Math.max(1, Math.floor(out.seconds / 60 + 0.5)), `${what}: the area's minutes are the planner's trip to where Guide me leads`);
	assert.ok(Math.abs(out.total - out.seconds) < 1, `${what}: the journey's total is that trip (${out.total} s vs ${out.seconds} s)`);
}

test('zeppelin: a Tauren in Tirisfal with a Durotar area goes by the Undercity zeppelin; its minutes are that trip', { skip }, () => {
	const out = trip({ faction: 'Horde', race: 'Tauren', level: 12, at: [1420, 61.0, 60.5] }, area(1411, 'Razor Hill', [50, 40, 55, 46], 'H'));
	samePlannerTrip(out, 'zeppelin');
	assert.ok(kinds(out).includes('zeppelin'), `the journey takes the zeppelin: ${JSON.stringify(out.legs)}`);
});

test('boat: an Alliance character in Auberdine with a Wetlands area goes by the boat to Menethil; its minutes are that trip', { skip }, () => {
	const out = trip({ faction: 'Alliance', race: 'NightElf', level: 22, at: [1439, 37.0, 44.0] }, area(1437, 'Menethil Harbor', [12, 55, 18, 62], 'A'));
	samePlannerTrip(out, 'boat');
	assert.ok(kinds(out).includes('boat'), `the journey takes the boat: ${JSON.stringify(out.legs)}`);
});

// The flight stops at the Crossroads or Camp Taurajo, flight paths Polestar doesn't know this character has: it may
// have them only where it has been (Travel.TaxiExplored), here the whole Barrens.
test('flight: from Freewind Post to an area by Ratchet the journey flies; its minutes are that flight, not the straight line', { skip }, () => {
	const out = trip({ faction: 'Horde', race: 'Orc', level: 30, at: [1441, 45.6, 50.6], fps: ['Freewind Post, Thousand Needles', 'Ratchet, The Barrens'], explored: [1413] },
		area(1413, 'The Merchant Coast', [60, 36, 64, 42], 'H'));
	samePlannerTrip(out, 'flight');
	assert.ok(kinds(out).includes('fly'), `the journey flies: ${JSON.stringify(out.legs)}`);
	assert.ok(out.seconds < out.straight, `the flight (${Math.round(out.seconds)} s) beats the straight run (${Math.round(out.straight)} s)`);
});

test('Hearthstone: bound in Brill, far from the area by Brill in Orgrimmar, the journey starts with the hearth; its minutes are that trip', { skip }, () => {
	const out = trip({ faction: 'Horde', race: 'Undead', level: 14, at: [1411, 52.0, 43.0], bind: 'Brill', items: [6948] }, area(1420, 'Brill', [57, 48, 62, 55], 'H'));
	samePlannerTrip(out, 'hearth');
	assert.equal(out.legs[0] && out.legs[0].kind, 'hearth', `the journey starts with the Hearthstone: ${JSON.stringify(out.legs)}`);
	assert.match(String(out.legs[0].label), /Brill/, 'Hearth to Brill');
});

test('teleport: a mage in Thousand Needles with Teleport: Orgrimmar and a rune goes by the teleport to a Durotar area; its minutes are that trip', { skip }, () => {
	const out = trip({ faction: 'Horde', race: 'Troll', class: 'MAGE', level: 30, at: [1441, 45.6, 50.6], spells: [3567], items: [17031] },
		area(1411, 'Valley of Strength', [45, 5, 52, 12], 'H'));
	samePlannerTrip(out, 'teleport');
	assert.ok(kinds(out).includes('teleport'), `the journey teleports: ${JSON.stringify(out.legs)}`);
});

test('portal: from Darnassus to an area by Rut\'theran Village the journey takes the walk-in portal; its minutes are that trip', { skip }, () => {
	const out = trip({ faction: 'Alliance', race: 'NightElf', level: 10, at: [1457, 30.0, 45.0] }, area(1438, "Rut'theran Village", [53, 84, 58, 92], 'A'));
	samePlannerTrip(out, 'portal');
	assert.ok(kinds(out).includes('portal'), `the journey takes the portal: ${JSON.stringify(out.legs)}`);
});
