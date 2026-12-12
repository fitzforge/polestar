'use strict';
// Gathering areas (Core/Engine.lua pickFor, Own.areaEntry, Own.areaInside, Own.areaTick, Engine.AreaChoices /
// PickArea / AreaRoam / InArea; Nav/Nav.lua's rest in an area; docs/GUIDE_FORMAT.md "Gathering areas"; Polestar 0.4.4,
// Fitz: "areas, not circuits"). Which areas a character is offered (safe for their level and rank, a safe trip, a
// starting area's own only while they are new, their own map first, the one they stand in first while it is close to
// the best), where the arrow
// leads (the fastest way in: the nearest cluster of its veins, without spawn data the nearest edge, or a flight master
// or dock inside it), that it rests anywhere in the area's subzone or by its veins however the player got there (open
// ground: near its nodes) and leaves only a little past where they
// last were in it, the mined-out line (no flip-flop), and the pick kept per character and step.
// Stub world: Mulgore (west), the Barrens (between, 10-25) and Durotar (east) on one continent, 5000 yd each
// (a map percent is 50 yards). Red Cloud Mesa's subzone (AreaTable 404) is wider than its area's outline:
// SUBZONE, 38-52 by 70-92 of Mulgore.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const box = (x1, y1, x2, y2) => `${x1},${y1};${x2},${y1};${x2},${y2};${x1},${y2}`;
const area = (map, name, lvl, poly, extra = '') =>
	`{ map = ${map}, x = 0, y = 0, faction = "H", lvl = { min = ${lvl}, max = ${lvl} }, lap = 300, yield = 10, count = 12, area = "${name}", poly = "${poly}"${extra} }`;
const withMiddle = (s) => {
	// x, y: the middle of the outline's box, as the compilers write it.
	const pts = s.match(/poly = "([^"]+)"/)[1].split(';').map((p) => p.split(',').map(Number));
	const xs = pts.map((p) => p[0]);
	const ys = pts.map((p) => p[1]);
	return s.replace('x = 0, y = 0', `x = ${(Math.min(...xs) + Math.max(...xs)) / 2}, y = ${(Math.min(...ys) + Math.max(...ys)) / 2}`);
};
const RED_CLOUD = withMiddle(area(1412, 'Red Cloud Mesa', 1, box(40, 78, 50, 90), ', starter = true, items = "2770", aid = 404'));
const SKYWATCH = withMiddle(area(1412, 'Skywatcher Plateau', 1, box(20, 30, 28, 40)));
const VALLEY = withMiddle(area(1411, 'Valley of Trials', 2, box(40, 60, 50, 75), ', starter = true'));
const SKULL = withMiddle(area(1411, 'Skull Rock', 10, box(50, 10, 60, 20)));
const THUNDER = withMiddle(area(1411, 'Thunder Ridge', 10, box(35, 15, 45, 30)));
const RIDGE = withMiddle(area(1411, 'Thunder Ridge', 6, box(36, 16, 42, 24)));
const BARRENS = withMiddle(area(1413, 'The Forgotten Pools', 12, box(45, 30, 55, 40)));

function engine(cands, { level, at, race = 'Tauren', spawns = true }, script = 'emit(choices())', before = '') {
	return lists(runAddon({
		stubs: ['stub_world.lua'],
		before: `
local w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 0, right = -5000, top = 0, bottom = -5000 })
w.addMap(1413, { name = "The Barrens", c = 1, left = -5000, right = -10000, top = 0, bottom = -5000 })
w.addMap(1411, { name = "Durotar", c = 1, left = -10000, right = -15000, top = 0, bottom = -5000 })
w.race, w.raceName, w.faction = "${race}", "${race}", "Horde"
w.level = ${level}
w.moveTo(${at[0]}, ${at[1]}, ${at[2]})
-- The client's subzone: Red Cloud Mesa inside SUBZONE, none elsewhere.
function GetSubZoneText()
	if w.map == 1412 and w.x >= 38 and w.x <= 52 and w.y >= 70 and w.y <= 92 then return "Red Cloud Mesa" end
	return ""
end
C_Map.GetAreaInfo = function(id) if id == 404 then return "Red Cloud Mesa" end end
${before}
`,
		addons: ['Polestar'],
		script: `${TEST_PACK}
${TEST_SOURCE}
Polestar.Set("nav.travel", false)
-- The zones by world position (the walking maps' answer) and their levels.
Polestar.Nav.danger.ZoneAt = function(c, wx, wy) return wy > -5000 and 1412 or wy > -10000 and 1413 or 1411 end
local levels = { [1412] = { 1, 10 }, [1413] = { 10, 25 }, [1411] = { 1, 10 } }
Polestar.Maps.GetZoneLevels = function(id) local l = levels[id]; if l then return l[1], l[2], l[1] end end
Polestar.RegisterGuide({ id = "test/areas", pack = "test", title = "Mining", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Mine 140 Copper Ore", goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${cands.join(', ')} } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
E = Polestar.Engine
N = Polestar.Nav
${spawns ? '' : '-- No spawn data: the builder\'s count and the idle time alone.\nN.nodes.SpawnsIn = function() return nil end'}
local w = stub.world
stub.login()
E.SetGuide("test/areas")
stub.advance(0.6)
-- The list as strings (an empty Lua table reads as an object): names, maps, here, minutes joined by "|".
function choices()
	local v = E.AreaChoices(1, 1)
	local names, maps, here, minutes = {}, {}, {}, {}
	local out = { best = false, safeFrom = v and v.safeFrom or false, safeZone = v and v.safeZone or false, skillFrom = v and v.skillFrom or false, out = v and v.out or false, picked = v and v.picked or false }
	for k, e in ipairs(v and v.list or {}) do
		names[k], maps[k], here[k], minutes[k] = e.name, tostring(e.map), tostring(e.here), tostring(e.minutes or "")
		if e.best then out.best = k end
	end
	out.names, out.maps, out.here, out.minutes = table.concat(names, "|"), table.concat(maps, "|"), table.concat(here, "|"), table.concat(minutes, "|")
	return out
end
function arrow()
	local g = E.GetStepView(1).goals[1]
	local roam = E.AreaRoam()
	return { state = N.Sample(), map = g.map or false, x = g.x or false, y = g.y or false, roam = roam and roam.name or false,
		items = roam and roam.items and roam.items[1] or false }
end
${script}`,
	}).emitted[0]);
}

// choices()'s strings as lists.
function lists(o) {
	if (!o || typeof o !== 'object') return o;
	if (typeof o.names === 'string') {
		const split = (s) => (s ? s.split('|') : []);
		return { ...o, names: split(o.names), maps: split(o.maps).map(Number), here: split(o.here).map((x) => x === 'true'), minutes: split(o.minutes).map((x) => (x === '' ? false : Number(x))) };
	}
	return Object.fromEntries(Object.entries(o).map(([k, v]) => [k, lists(v)]));
}

test('a level 3 Tauren on Red Cloud Mesa gets Red Cloud Mesa first, and no Durotar area across the Barrens', () => {
	const out = engine([VALLEY, SKULL, BARRENS, SKYWATCH, RED_CLOUD], { level: 3, at: [1412, 45, 84] });
	assert.equal(out.names[0], 'Red Cloud Mesa');
	assert.equal(out.here[0], true, 'they stand in it');
	assert.equal(out.minutes[0], 0);
	assert.ok(!out.maps.includes(1411), `no Durotar area: ${out.names}`);
	assert.ok(!out.maps.includes(1413), 'nor the Barrens (level 12)');
	assert.deepEqual(out.names, ['Red Cloud Mesa', 'Skywatcher Plateau']);
});

test('another race\'s starting area is never offered, even standing in it and on a safe trip; its own races get it', () => {
	// A level 3 Tauren at Red Cloud Mesa must never be offered the Valley of Trials.
	const at = { level: 3, at: [1411, 45, 67] }; // inside the Valley of Trials, on Durotar
	const tauren = engine([VALLEY, RED_CLOUD], { ...at, race: 'Tauren' });
	const undead = engine([VALLEY], { ...at, race: 'Scourge' });
	const orc = engine([VALLEY], { ...at, race: 'Orc' });
	const troll = engine([VALLEY], { ...at, race: 'Troll' });
	assert.ok(!tauren.names.includes('Valley of Trials'), `a Tauren never gets the Orcs' and Trolls' Valley: ${tauren.names}`);
	assert.deepEqual(undead.names, [], 'nor a Forsaken');
	assert.deepEqual(orc.names, ['Valley of Trials'], 'an Orc does');
	assert.deepEqual(troll.names, ['Valley of Trials'], 'and a Troll');
	const home = engine([RED_CLOUD], { level: 3, at: [1412, 45, 84], race: 'Orc' });
	assert.deepEqual(home.names, [], 'an Orc never gets the Tauren\'s Red Cloud Mesa');
});

test('a Skyborne gets the Tauren\'s Red Cloud Mesa only once in Mulgore: on Zephras Isle, its own areas or none', () => {
	// A low Skyborne is never sent across the sea to its second home's starting areas.
	const ZEPHRAS = `w.addMap(2521, { name = "Zephras Isle", c = 1, left = 20000, right = 15000, top = 20000, bottom = 15000 })`;
	const SHRINE = withMiddle(area(2521, 'Shrine of Akir', 1, box(40, 40, 60, 60), ', starter = true'));
	const isle = engine([RED_CLOUD], { level: 5, at: [1412, 45, 84], race: 'Skyborne' }, 'emit(choices())', `${ZEPHRAS}\nw.moveTo(2521, 50, 50)`);
	const own = engine([RED_CLOUD, SHRINE], { level: 5, at: [1412, 45, 84], race: 'Skyborne' }, 'emit(choices())', `${ZEPHRAS}\nw.moveTo(2521, 50, 50)`);
	const mulgore = engine([RED_CLOUD], { level: 5, at: [1412, 45, 84], race: 'Skyborne' }, 'emit(choices())', ZEPHRAS);
	assert.deepEqual(isle.names, [], 'on Zephras Isle: not Red Cloud Mesa (the window says no safe area yet)');
	assert.deepEqual(own.names, ['Shrine of Akir'], 'Zephras Isle\'s own area');
	assert.deepEqual(mulgore.names, ['Red Cloud Mesa'], 'standing in Mulgore: Red Cloud Mesa');
});

test('a level 3 Tauren is never offered another continent\'s starting area (Deathknell by zeppelin), only its other areas', () => {
	const DEATHKNELL = withMiddle(area(1420, 'Deathknell', 1, box(30, 60, 40, 70), ', starter = true'));
	const BRILL = withMiddle(area(1420, 'Brill', 1, box(55, 50, 65, 60)));
	const tirisfal = 'w.addMap(1420, { name = "Tirisfal Glades", c = 0, left = 0, right = -5000, top = 0, bottom = -5000 })';
	const out = engine([DEATHKNELL, BRILL, RED_CLOUD], { level: 3, at: [1412, 45, 84] }, 'emit(choices())', tirisfal);
	assert.equal(out.names[0], 'Red Cloud Mesa');
	assert.ok(!out.names.includes('Deathknell'), `no Deathknell: ${out.names}`);
	assert.ok(out.names.includes('Brill'), `an overseas area that is no starting area's own still comes, after: ${out.names}`);
});

test('an area across a zone too high comes once the character knows a flight to it: the walks to and from the flight are safe', () => {
	const script = `local before = choices()
-- Flight masters at Thunder Bluff (Mulgore 45,80) and in Durotar (40,20); the character knows both.
Polestar.Nav.RegisterTravelData({ taxi = { { 1, 1, -4000, -2250, 1412, 45, 80, 3, "Thunder Bluff" }, { 2, 1, -1000, -12000, 1411, 40, 20, 3, "Durotar" } } }, true)
local known = { [1] = true }
Polestar.CharState().flags.taxi = known
-- A zone change ranks the areas again (a subzone change where the last one was made does not: #5019).
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(0.6)
local one = choices()
known[2] = true
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(0.6)
emit({ before = before, one = one, both = choices() })`;
	const out = engine([RIDGE, RED_CLOUD], { level: 7, at: [1412, 45, 84] }, script);
	assert.deepEqual(out.before.names, ['Red Cloud Mesa'], 'no flight known: Thunder Ridge (Durotar) lies across the Barrens (10)');
	assert.deepEqual(out.one.names, ['Red Cloud Mesa'], 'the flight master by the area not known: still none');
	assert.ok(out.both.names.includes('Thunder Ridge'), `both known: Thunder Ridge by flight: ${out.both.names}`);
});

test('a level 26 in Durotar sees several Durotar and Barrens areas, never the Valley of Trials starter', () => {
	const out = engine([VALLEY, SKULL, THUNDER, BARRENS, RED_CLOUD], { level: 26, at: [1411, 44, 68], race: 'Orc' });
	assert.ok(out.names.length >= 3, `${out.names}`);
	assert.notEqual(out.names[0], 'Valley of Trials');
	assert.ok(!out.names.includes('Valley of Trials'), 'a starting area past its band goes while others are left');
	assert.ok(out.names.includes('Skull Rock') && out.names.includes('Thunder Ridge') && out.names.includes('The Forgotten Pools'), `${out.names}`);
	assert.equal(out.best, 1);
});

// The builder marks `starter` only on areas of level 5 or less; a cut of the Valley of Trials whose veins ask level 6
// (`aid` 363, no `starter`) was offered first to a level 16 at the Crossroads. An area in a starting valley is a
// starting area's own whatever its level: kept while the character is new (a level 8 at Razor Hill), gone past it.
test('an area in a starting valley without the builder\'s starter mark (Valley of Trials, level 6) is for new characters only', () => {
	const VALLEY6 = withMiddle(area(1411, 'Valley of Trials', 6, box(40, 40, 50, 75), ', aid = 363'));
	const past = engine([VALLEY6, SKULL, BARRENS], { level: 16, at: [1413, 52, 30], race: 'Orc' });
	assert.ok(past.names.length >= 2, `${past.names}`);
	assert.ok(!past.names.includes('Valley of Trials'), `a level 16 at the Crossroads: ${past.names}`);
	const fresh = engine([VALLEY6, SKULL, BARRENS], { level: 8, at: [1411, 52, 41], race: 'Orc' });
	assert.deepEqual(fresh.names, ['Valley of Trials'], 'a level 8 at Razor Hill: the Valley, the others not safe yet');
	const tauren = engine([VALLEY6, BARRENS], { level: 16, at: [1413, 52, 30], race: 'Tauren' });
	assert.ok(!tauren.names.includes('Valley of Trials'), `another race's starting valley: ${tauren.names}`);
});

test('safe level: no area above the character; with none, the level the first opens at and its zone', () => {
	const none = engine([SKULL, BARRENS], { level: 5, at: [1411, 44, 68], race: 'Orc' });
	assert.deepEqual(none.names, []);
	assert.equal(none.safeFrom, 10);
	assert.equal(none.safeZone, 'Durotar', 'Skull Rock opens first');
	const two = engine([RIDGE, THUNDER], { level: 8, at: [1411, 44, 68], race: 'Orc' });
	assert.deepEqual(two.names, ['Thunder Ridge'], 'the level 6 cut of Thunder Ridge; the level 10 one is not safe yet');
	const both = engine([RIDGE, THUNDER], { level: 12, at: [1411, 44, 68], race: 'Orc' });
	assert.deepEqual(both.names, ['Thunder Ridge'], 'one area of a name: the larger cut once it is safe');
});

test('trip safety: an area only reached through zones well above the character is none of theirs', () => {
	// An Orc in Mulgore: the Valley of Trials is theirs, the trip decides.
	const low = engine([VALLEY], { level: 3, at: [1412, 45, 84], race: 'Orc' });
	assert.deepEqual(low.names, [], 'the Valley lies 10k yards across creatures of 10 and more');
	const later = engine([VALLEY], { level: 9, at: [1412, 45, 84], race: 'Orc' });
	assert.deepEqual(later.names, ['Valley of Trials'], 'at 9 the Barrens (from 10) are within reach');
});

// A Tauren in Camp Narache, which lies inside Red Cloud Mesa, was asked to walk 45 yards before the
// arrow rested. A smaller subzone inside an area's outline arrives; a sibling subzone outside it does not, nor one
// that is another of the step's areas.
test('a smaller subzone lying in the area arrives (Camp Narache, Northshire Abbey, Burning Blade Coven); a sibling subzone does not', () => {
	const subzones = (list) => `
C_Map.GetAreaInfo = function(id) return ({ [404] = "Red Cloud Mesa", [9] = "Northshire Valley", [363] = "Valley of Trials", [222] = "Bloodhoof Village" })[id] end
function GetSubZoneText()
	for _, s in ipairs(${list}) do
		if w.map == s[1] and w.x >= s[2] and w.x <= s[4] and w.y >= s[3] and w.y <= s[5] then return s[6] end
	end
	return ""
end`;
	const arrived = (cands, opts, list, path) => engine(cands, opts, `
local r = {}
for i, p in ipairs({ ${path.map(([m, x, y]) => `{ ${m}, ${x}, ${y} }`).join(', ')} }) do
	w.moveTo(p[1], p[2], p[3]); stub.advance(0.6)
	r[i] = arrow().state
end
emit(r)`, subzones(list));
	// Camp Narache in the middle of Red Cloud Mesa's outline (40-50, 78-90); Bloodhoof Village west of it.
	const mesa = arrived([RED_CLOUD], { level: 3, at: [1412, 45, 60] },
		'{ { 1412, 43, 82, 47, 86, "Camp Narache" }, { 1412, 30, 78, 39, 90, "Bloodhoof Village" } }', [[1412, 45, 84], [1412, 35, 84]]);
	assert.equal(mesa[0], 'arrived', 'in Camp Narache: in Red Cloud Mesa');
	assert.notEqual(mesa[1], 'arrived', 'in Bloodhoof Village, outside the outline: not arrived');
	// The Herbalism guide's Red Cloud Mesa (Gather Peacebloom and Silverleaf until 15, after the starter trim) and Fitz's
	// camp: its middle (44.5,77) and the corners of where the recordings' 233 zone records put players into Camp Narache.
	const herbMesa = withMiddle(area(1412, 'Red Cloud Mesa', 1, '49.8,89.5;47.3,73.4;46.3,72.3;36.6,65.7;34.6,73.9;33.6,81.0', ', starter = true, aid = 404'));
	const camp = arrived([herbMesa], { level: 1, at: [1412, 45, 60] }, '{ { 1412, 43.5, 76.4, 45.1, 78.6, "Camp Narache" } }',
		[[1412, 44.5, 77], [1412, 43.5, 76.46], [1412, 45.08, 78.55], [1412, 43.5, 78.55], [1412, 45.08, 76.46]]);
	assert.deepEqual(Object.values(camp), ['arrived', 'arrived', 'arrived', 'arrived', 'arrived'], 'every spot of Camp Narache lies in the trimmed outline');
	const valley = withMiddle(area(1411, 'Valley of Trials', 2, box(40, 60, 50, 75), ', starter = true, aid = 363'));
	const trials = arrived([valley], { level: 3, at: [1411, 45, 50], race: 'Orc' },
		'{ { 1411, 43, 64, 47, 70, "Burning Blade Coven" } }', [[1411, 45, 67], [1411, 45, 50]]);
	assert.equal(trials[0], 'arrived', 'in Burning Blade Coven: in the Valley of Trials');
	assert.notEqual(trials[1], 'arrived', 'north of the Valley: not arrived');
	// Northshire Abbey inside Northshire Valley, on a map of its own continent; Bloodhoof Village, another of the step's
	// areas, overlapping the outline: in it is not in Northshire Valley.
	const ELWYNN = 'w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 0, right = -5000, top = 0, bottom = -5000 })';
	const northshire = withMiddle(area(1429, 'Northshire Valley', 1, box(40, 30, 55, 45), ', starter = true, aid = 9'));
	const other = withMiddle(area(1429, 'Bloodhoof Village', 1, box(52, 30, 60, 45), ', aid = 222'));
	const abbey = engine([northshire, other], { level: 3, at: [1429, 47, 20], race: 'Human' }, `
local r = {}
for i, p in ipairs({ { 1429, 47, 37 }, { 1429, 53.5, 37 } }) do
	w.moveTo(p[1], p[2], p[3]); stub.advance(0.6)
	r[i] = arrow().state
end
emit(r)`, `${ELWYNN}\n${subzones('{ { 1429, 45, 35, 50, 40, "Northshire Abbey" }, { 1429, 53, 30, 60, 45, "Bloodhoof Village" } }')}`);
	assert.equal(abbey[0], 'arrived', 'in Northshire Abbey: in Northshire Valley');
	assert.notEqual(abbey[1], 'arrived', 'in another of the step\'s areas, though inside the outline: not arrived');
});

test('without spawn data Guide me leads to the area\'s nearest edge; inside, the arrow rests with the area\'s line', () => {
	// With the spawns, to the nearest cluster of the area's veins (nav-nodes.test.js).
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 60], spawns: false }, `
local r = { outside = arrow() }
w.moveTo(1412, 45, 84); stub.advance(0.6)
r.inside = arrow()
emit(r)`);
	assert.equal(out.outside.map, 1412);
	assert.ok(Math.abs(out.outside.x - 45) < 0.5, `straight south to the edge: x ${out.outside.x}`);
	assert.ok(out.outside.y > 78 && out.outside.y < 78.6, `just inside the north edge (78): y ${out.outside.y}`);
	assert.equal(out.outside.roam, false);
	assert.notEqual(out.outside.state, 'arrived');
	assert.equal(out.inside.state, 'arrived', 'the arrow rests');
	assert.equal(out.inside.roam, 'Red Cloud Mesa');
	assert.equal(out.inside.items, 2770, 'the line names what the area gives');
});

// At rest in Red Cloud Mesa the dial once showed a keyhole: the Mining glyph over the arrival ring's core.
test('at rest in an area the dial wears the gathering profession\'s tab glyph on the ring alone', () => {
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 84] }, `
local A = N.arrow
local function dialOf()
	stub.advance(1.5)
	return { glyph = tostring(A.legIcon:GetTexture() or ""):match("([^\\\\/]+)$") or false, shown = A.legIcon:IsShown(),
		ring = tostring(A.ring:GetTexture() or ""):match("([^\\\\/]+)$") or false, check = A.skinCheck and A.skinCheck:IsShown() or false }
end
local r = { house = dialOf(), tab = Polestar.UI.PROFESSION_GLYPH[186] }
emit(r)`);
	assert.equal(out.house.glyph, `prof-${out.tab}`, 'the Mining tab\'s glyph (UI.PROFESSION_GLYPH)');
	assert.equal(out.house.shown, true);
	assert.equal(out.house.ring, 'arrived-ring', 'the ring without its core');
	assert.equal(out.house.check, false);
});

test('the arrow\'s label for an area says what to do there and where, in the action words; the journey\'s last walk names the place', () => {
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 60] }, `
local t = N.GetTarget()
emit({ label = t and t.label or false, place = t and t.place or false })`);
	assert.equal(out.label, 'Mine Copper Ore in Red Cloud Mesa', 'never the goal\'s "Collect 140 Copper Ore": the item its row names, under the way picked');
	assert.equal(out.place, 'Red Cloud Mesa');
});

test('a skill step is named one way: the arrow\'s label takes its action row\'s words, never its title\'s', () => {
	const skill = RED_CLOUD.replace('aid = 404', 'aid = 404, nodes = "Copper Vein,Chunk of Amber"');
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 60] }, `
Polestar.Compat.GetSkillRank = function(line) if line == 186 then return 20, 75 end end
Polestar.RegisterGuide({ id = "test/skill", pack = "test", title = "Mining 1-75", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 75 } }, steps = {
	{ title = "Mine Chunk of Amber and Copper until 65", section = 1, goals = { { t = "skill", skill = "Mining", skillLine = 186, level = 65, candidates = { ${skill} } } } },
} })
E.SetGuide("test/skill"); stub.advance(0.6)
local row = Polestar.KindCraft.GatherAction(E.GetStepView(1), E.GetGuide().steps[1].goals[1])
local t = N.GetTarget()
-- Evaluations that change nothing the words say (bag and quest log updates) build the label no more. The window
-- closed: its rows read the action words too, and a bag update repaints them (the auction buys' AUCTION_BUYS_CHANGED).
Polestar.Set("ui.shown", false); stub.advance(0.4)
local KC, calls = Polestar.KindCraft, 0
local gather = KC.GatherObject
KC.GatherObject = function(...) calls = calls + 1; return gather(...) end
for _ = 1, 5 do
	stub.fire("BAG_UPDATE_DELAYED"); stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.4)
end
local again = N.GetTarget()
emit({ row = row, label = t and t.label or false, again = again and again.label or false, calls = calls })`);
	assert.match(out.row, /^Mine (Copper Veins|Chunks of Amber and Copper Veins|Copper Veins and Chunks of Amber)$/, `the row: what the areas offer, ${out.row}`);
	assert.equal(out.label, `${out.row} in Red Cloud Mesa`, 'the arrow says the row\'s words, not "Mine Chunk of Amber and Copper"');
	assert.equal(out.again, out.label);
	assert.equal(out.calls, 0, 'the label is kept while the picks\' context holds');
});

// #5471 (MiDooM): the arrow's label named the step's first herbs across all its areas (Royal Mage, Briarthorn,
// Stranglekelp) and led to Terral's Watch, where Kingsblood and Wild Steelbloom grow. The label names what the
// area it leads to lists; the window's row keeps the step's words.
test('the arrow\'s label names the herbs or ores of the area it leads to, not the step\'s first (#5471)', () => {
	const near = RED_CLOUD.replace('aid = 404', 'aid = 404, nodes = "Copper Vein"');
	const far = SKYWATCH.replace('Skywatcher Plateau"', 'Skywatcher Plateau", nodes = "Chunk of Amber"');
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 84] }, `
Polestar.Compat.GetSkillRank = function(line) if line == 186 then return 20, 75 end end
Polestar.RegisterGuide({ id = "test/skill", pack = "test", title = "Mining 1-75", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 75 } }, steps = {
	{ title = "Mine Chunk of Amber and Copper until 65", section = 1, goals = { { t = "skill", skill = "Mining", skillLine = 186, level = 65, candidates = { ${far}, ${near} } } } },
} })
E.SetGuide("test/skill"); stub.advance(0.6)
local t = N.GetTarget()
emit({ label = t and t.label or false, place = t and t.place or false })`);
	assert.equal(out.place, 'Red Cloud Mesa', `the nearer area: ${JSON.stringify(out)}`);
	assert.equal(out.label, 'Mine Copper Veins in Red Cloud Mesa', 'what Red Cloud Mesa has, not the Chunks of Amber elsewhere');
});

test('border hysteresis: out of the subzone only a little past where the player last was in it, in again only inside', () => {
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 84] }, `
local r = {}
stub.advance(0.6)
w.moveTo(1412, 45, 70.1); stub.advance(0.6) -- walking north, the subzone's last yards
w.moveTo(1412, 45, 69.9); stub.advance(0.6) -- 5 yards past its edge
r.near = arrow()
w.moveTo(1412, 45, 69.0); stub.advance(0.6) -- 55 yards out
r.out = arrow()
w.moveTo(1412, 45, 69.9); stub.advance(0.6) -- back to 5 yards out: still out
r.back = arrow()
w.moveTo(1412, 45, 70.4); stub.advance(0.6) -- in the subzone again
r.inside = arrow()
emit(r)`);
	assert.equal(out.near.state, 'arrived', '5 yards past the subzone: still in it');
	assert.equal(out.near.roam, 'Red Cloud Mesa');
	assert.notEqual(out.out.state, 'arrived');
	assert.equal(out.out.roam, false);
	assert.notEqual(out.back.state, 'arrived', 'coming back, the subzone itself is the way in');
	assert.equal(out.inside.state, 'arrived');
});

test('standing in Red Cloud Mesa outside the area\'s outline: the arrow rests and the row says here', () => {
	const out = engine([SKYWATCH, RED_CLOUD], { level: 3, at: [1412, 45, 60] }, `
local r = { away = choices() }
w.moveTo(1412, 45, 72); stub.advance(0.6) -- in the subzone, 300 yards north of the outline
r.choices, r.arrow = choices(), arrow()
emit(r)`);
	assert.equal(out.arrow.state, 'arrived', 'the arrow rests: no "141 yd Collect Copper Ore"');
	assert.equal(out.arrow.roam, 'Red Cloud Mesa');
	assert.equal(out.choices.names[0], 'Red Cloud Mesa', 'the area they stand in first');
	assert.equal(out.choices.here[0], true, 'you\'re here');
	assert.equal(out.choices.minutes[0], 0);
});

test('open ground (no subzone of its own): in it near its nodes, within 150 yards of its outline', () => {
	const NEAR = withMiddle(area(1412, 'Bael\'dun Digsite', 1, box(20, 30, 28, 40), ', near = true, aid = 405'));
	const out = engine([NEAR], { level: 3, at: [1412, 24, 42] }, `
local r = { near = arrow() } -- 100 yards south of its outline
w.moveTo(1412, 24, 45); stub.advance(0.6) -- 250 yards
r.far = arrow()
emit(r)`);
	assert.equal(out.near.state, 'arrived');
	assert.notEqual(out.far.state, 'arrived');
});

test('an area named after its zone (no subzone under its nodes: open zones, capitals) is entered as open ground: within 150 yards of its outline', () => {
	// AreaTable 215 is Mulgore itself: the client never reports it as a subzone.
	const ZONED = withMiddle(area(1412, 'Mulgore', 1, box(20, 30, 28, 40), ', aid = 215'));
	const out = engine([ZONED], { level: 3, at: [1412, 24, 42] }, `
local r = { near = arrow(), choices = choices() } -- 100 yards south of its outline, no subzone
w.moveTo(1412, 24, 45); stub.advance(0.6) -- 250 yards
r.far = arrow()
emit(r)`, 'local area = C_Map.GetAreaInfo\nC_Map.GetAreaInfo = function(id) if id == 215 then return "Mulgore" end return area(id) end');
	assert.equal(out.near.state, 'arrived', 'the arrow rests though no subzone is "Mulgore"');
	assert.equal(out.near.roam, 'Mulgore');
	assert.equal(out.choices.here[0], true, 'you\'re here');
	assert.notEqual(out.far.state, 'arrived');
});

test('already inside when Guide me is pressed, or landed inside by a zeppelin: the arrow rests at once', () => {
	const out = engine([SKYWATCH, RED_CLOUD], { level: 3, at: [1413, 50, 50] }, `
local r = {}
E.PickArea(1, 1, 2) -- Red Cloud Mesa, from the Barrens
stub.advance(0.6)
r.away = arrow()
w.moveTo(1412, 45, 84) -- the landing: no walk in between
stub.advance(0.6)
r.landed = arrow()
E.PickArea(1, 1, 2) -- Guide me again while inside
stub.advance(0.1)
r.again = arrow()
emit(r)`);
	assert.notEqual(out.away.state, 'arrived');
	assert.equal(out.landed.state, 'arrived');
	assert.equal(out.landed.roam, 'Red Cloud Mesa');
	assert.equal(out.again.state, 'arrived');
});

test('a flight master inside the area that gets there sooner than the walk: the arrow leads to it', () => {
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 20] }, `
local C = Polestar.Compat
local _, fx, fy = C.MapToWorld(1412, 47, 86)
N.AreaLandings = function() return { { wx = fx, wy = fy } } end
Polestar.Nav.EstimateTravel = function(from, to)
	if math.abs(to.x - 47) < 0.2 and math.abs(to.y - 86) < 0.2 then return 60 end -- a flight
	return 600 -- the walk
end
E.PickArea(1, 1, 1)
stub.advance(0.6)
emit(arrow())`);
	assert.ok(Math.abs(out.x - 47) < 0.2 && Math.abs(out.y - 86) < 0.2, `the flight master: ${out.x},${out.y}`);
});

test('mined out: nothing gathered inside for a while offers the next area once, and it never flips back by itself', () => {
	// Without spawn data the idle time alone decides (nav-nodes.test.js: with it, every spawn passed too).
	const out = engine([SKYWATCH, RED_CLOUD], { level: 3, at: [1412, 45, 84], spawns: false }, `
local r = { first = choices() }
w.addItem(2770, 2); stub.advance(0.6) -- mining
stub.advance(120); r.busy = choices()
stub.advance(120); r.out = choices()
stub.advance(600); r.still = choices()
w.addItem(2770, 1); stub.advance(0.6) -- a node grew back
r.back = choices()
emit(r)`);
	assert.equal(out.first.names[0], 'Red Cloud Mesa');
	assert.equal(out.busy.out, false, 'two minutes after the last gather: not yet');
	assert.deepEqual(out.out.out && [out.out.out.name, out.out.out.next], ['Red Cloud Mesa', 'Skywatcher Plateau']);
	assert.equal(out.out.out.i, 1, 'its Guide me picks Skywatcher Plateau');
	assert.equal(out.still.names[0], 'Red Cloud Mesa', 'the arrow stays: the line offers, the player picks');
	assert.ok(out.still.out, 'the line holds');
	assert.equal(out.back.out, false, 'a gather there takes it back');
});

// The builder names a grown area after the subzone most of its nodes are in, so two places apart can
// share a name. Only cuts of one place (each holding the other's middle) fold into the largest; both places stay,
// and a pick of the second keeps to it.
test('two places of one name both stay; the cuts of one place fold into the largest; a pick keeps to its place', () => {
	const near = withMiddle(area(1412, 'Brambleblade Ravine', 1, box(40, 78, 50, 90)));
	const nearBig = withMiddle(area(1412, 'Brambleblade Ravine', 2, box(38, 76, 52, 92), ', count = 30'));
	const far = withMiddle(area(1412, 'Brambleblade Ravine', 1, box(20, 30, 28, 40)));
	const out = engine([near, nearBig, far], { level: 3, at: [1412, 45, 60] }, `
local r = { first = choices() }
r.counts = {}
for k, e in ipairs(E.AreaChoices(1, 1).list) do r.counts[k] = e.i end
E.PickArea(1, 1, 3); stub.advance(0.6)
local v = E.AreaChoices(1, 1)
r.pickedI = v.picked and v.list[v.picked].i or false
local t = N.GetTarget()
r.label, r.place = t and t.label or false, t and t.place or false
emit(r)`);
	// Names in one list are unique: each takes a compass word for where it lies from the other.
	assert.deepEqual(out.first.names.slice().sort(), ['Northwest Brambleblade Ravine', 'Southeast Brambleblade Ravine'], 'the two places, by where each lies');
	assert.deepEqual(Object.values(out.counts).sort(), [2, 3], 'the near place as its larger cut, and the far one');
	assert.equal(out.pickedI, 3, 'the pick keeps to the far place, not the other of its name');
	assert.match(out.label, /Northwest Brambleblade Ravine/, `the arrow says the same name: ${out.label}`);
	assert.equal(out.place, 'Northwest Brambleblade Ravine', 'and the journey\'s last walk');
});

test('three or more places of one name take their compass words from their middles\' centre; a name of its own takes none', () => {
	const at = (x1, y1) => withMiddle(area(1412, 'Brambleblade Ravine', 1, box(x1, y1, x1 + 4, y1 + 4)));
	const out = engine([at(20, 20), at(60, 20), at(40, 70), SKYWATCH], { level: 3, at: [1412, 45, 60] });
	assert.equal(out.names.length, 4, `four rows: ${out.names}`);
	assert.equal(new Set(out.names).size, 4, 'no two alike');
	assert.ok(out.names.includes('Skywatcher Plateau'), 'a name of its own as it is');
	const words = out.names.filter((n) => n !== 'Skywatcher Plateau').map((n) => n.replace(' Brambleblade Ravine', ''));
	assert.deepEqual(words.slice().sort(), ['Northeast', 'Northwest', 'South'], `by the centre of the three: ${out.names}`);
});

test('the player\'s pick holds over a level-up and a reload of the guide, and goes once it is no longer safe', () => {
	const out = engine([SKYWATCH, RED_CLOUD, RIDGE], { level: 8, at: [1412, 45, 84] }, `
local r = {}
E.PickArea(1, 1, 1) -- Skywatcher Plateau
stub.advance(0.6)
r.picked = choices()
w.setLevel(9); stub.advance(0.6)
r.level = choices()
E.SetGuide(nil); stub.advance(0.1); E.SetGuide("test/areas"); stub.advance(0.6)
r.reload = choices()
r.saved = Polestar.CharState().areaPicks["test/areas#1#1"].area
emit(r)`);
	assert.equal(out.picked.names[0], 'Skywatcher Plateau');
	assert.equal(out.picked.picked, 1);
	assert.equal(out.level.names[0], 'Skywatcher Plateau', 'a level-up keeps it');
	assert.equal(out.reload.names[0], 'Skywatcher Plateau', 'a reload of the guide keeps it');
	assert.equal(out.saved, 'Skywatcher Plateau');
});

// "Put Nightcrawlers on the pole" before the trip wasted the lure (ten minutes). A fishing
// step's lure row (`use <lure> optional lure`) shows only at one of the step's waters (the area's arrival) while the
// main hand wears no temporary enchant (GetWeaponEnchantInfo), hides once the lure is on, comes back when it runs
// out, and never holds the step.
test('a lure row shows only at the step\'s water while the pole wears no lure: travelling no, arrived yes, lured no, run out yes', () => {
	const out = engine([RED_CLOUD], { level: 3, at: [1412, 45, 60] }, `
Polestar.Compat.GetSkillRank = function(line) if line == 356 then return 90, 150 end end
local lure = false
GetWeaponEnchantInfo = function() return lure, lure and 600000 or nil, lure and 0 or nil end
Polestar.RegisterGuide({ id = "test/fish", pack = "test", title = "Fishing 75-150", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Fishing", skillLine = 356, from = 75, to = 150 } }, steps = {
	{ title = "Fish lakes and coasts until 150", section = 1, goals = {
		{ t = "skill", skill = "Fishing", skillLine = 356, level = 150, candidates = { ${RED_CLOUD} } },
		{ t = "use", item = 6530, itemName = "Nightcrawlers", optional = true, lure = true },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/fish"); stub.advance(0.6)
local function row() return E.GetStepView(1).goals[2].status end
local r = {}
stub.advance(0.6); r.away = row()
w.moveTo(1412, 45, 84); stub.advance(0.6); stub.advance(0.6); r.at = row(); r.state = N.Sample()
local v = E.GetStepView(1).goals[2]
r.text, r.lureView = v.text, v.lure or false
r.line = Polestar.UI.GoalLine and Polestar.UI.GoalLine(v) or false
w.items = w.items or {}; w.items[6530] = 5
r.button = Polestar.QoL.Buttons.ChooseQuestItem() or false
lure = true; stub.advance(0.6); r.lured = row()
lure = false; stub.advance(0.6); r.expired = row()
r.step = E.GetStepIndex()
emit(r)`);
	assert.equal(out.away, 'na', 'on the way: no lure row');
	assert.equal(out.state, 'arrived');
	assert.equal(out.at, 'active', 'at the water with no lure on the pole: the row');
	assert.equal(out.lured, 'na', 'the lure on: no row');
	assert.equal(out.expired, 'active', 'the lure run out: the row again');
	assert.equal(out.step, 1, 'the row never moves the step on');
	assert.equal(out.text, 'Put Nightcrawlers on the pole', 'the row says the action');
	assert.equal(out.lureView, true);
	assert.match(out.line, /Put .*Nightcrawlers.* on the pole/);
	assert.doesNotMatch(out.line, /optional/, 'no "optional" tag on a lure row');
	assert.equal(out.button, 6530, 'the quest item button carries the lure at the water');
});

// At the Orgrimmar zeppelin tower (Fishing 135): "Near Orgrimmar, Orgrimmar · you're here" first
// and the arrow resting in the city. A capital's water comes after the outdoor ones while one is a sensible run away;
// open shore is "here" only at the water (inside its outline, or within 40 yards of its stands and pools), never 150
// yards off; a water named after its zone reads by the zone's name alone.
test('fishing: a capital\'s water ranks after the outdoor ones, "here" means at the shore, no doubled zone name', () => {
	const ORG = withMiddle(area(1454, 'Orgrimmar', 1, box(40, 40, 60, 60), ', near = true'));
	const COAST = withMiddle(area(1411, 'Darkspear Strand', 1, box(50, 50, 55, 55)));
	const SHORE = withMiddle(area(1411, 'Durotar', 1, box(70, 70, 72, 72), ', near = true'));
	const org = 'w.addMap(1454, { name = "Orgrimmar", c = 1, left = -10000, right = -11000, top = 0, bottom = -1000 })';
	const out = engine([COAST], { level: 20, at: [1411, 10, 10], race: 'Orc' }, `
Polestar.Compat.GetSkillRank = function(line) if line == 356 then return 135, 150 end end
Polestar.RegisterGuide({ id = "test/fish2", pack = "test", title = "Fishing 75-150", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Fishing", skillLine = 356, from = 75, to = 150 } }, steps = {
	{ title = "Fish lakes and coasts until 150", section = 1, goals = {
		{ t = "skill", skill = "Fishing", skillLine = 356, level = 150, candidates = { ${ORG}, ${COAST}, ${SHORE} } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/fish2")
local function list()
	local v = E.AreaChoices(1, 1)
	local names, here = {}, {}
	for k, e in ipairs(v and v.list or {}) do names[k], here[k] = e.name, tostring(e.here) end
	return table.concat(names, "|") .. "/" .. table.concat(here, "|")
end
local r = {}
w.moveTo(1454, 50, 50); stub.advance(0.6); stub.advance(0.6); r.city = list()
w.moveTo(1411, 71, 66); stub.advance(0.6); stub.advance(0.6); r.off = list() -- 200 yards from the shore's outline
w.moveTo(1411, 71, 68.5); stub.advance(0.6); stub.advance(0.6); r.near = list() -- 75 yards off, inside open ground's old 150
w.moveTo(1411, 70.5, 69.6); stub.advance(0.6); stub.advance(0.6); r.shore = list() -- 25 yards from its corner
emit(r)`, org);
	const [names, here] = out.city.split('/').map((s) => s.split('|'));
	assert.notEqual(names[0], 'Orgrimmar', `in the city, an outdoor water first: ${out.city}`);
	assert.equal(names[names.length - 1], 'Orgrimmar', 'the city\'s water last, by its name alone');
	assert.ok(!names.some((n) => /Orgrimmar, Orgrimmar|Durotar, Durotar/.test(n)), out.city);
	assert.ok(names.includes('Durotar'), `the zone-named shore by the zone's name: ${out.city}`);
	const hereOf = (s, name) => { const [n, h] = s.split('/').map((x) => x.split('|')); return h[n.indexOf(name)] === 'true'; };
	assert.equal(hereOf(out.near, 'Durotar'), false, '75 yards from the shore: not at the water');
	assert.equal(hereOf(out.shore, 'Durotar'), true, 'at the shore: you\'re here');
	assert.equal(here[names.indexOf('Orgrimmar')], 'true', 'in the city\'s canal outline it still says here, ranked last');
});

// The arrow points at a fishing stand, a land point at the water's edge in cast range, never the middle
// of the lake; "you're here" within 20 yards of a stand. A water's minutes are its best stand's planner cost.
test('fishing stands: the arrow leads to the planner\'s best stand, rests at the nearest inside; here within 20 yards of one', () => {
	const LAKE = withMiddle(area(1412, 'Red Cloud Mesa', 1, box(40, 78, 50, 90), ', aid = 404, stands = "40,80;50,88"'));
	const out = engine([LAKE], { level: 10, at: [1412, 45, 60] }, `
Polestar.Compat.GetSkillRank = function(line) if line == 356 then return 112, 150 end end
Polestar.Nav.EstimateTravel = function(from, to)
	if math.abs(to.x - 50) < 0.2 and math.abs(to.y - 88) < 0.2 then return 120 end -- a road to the far stand
	return 600
end
Polestar.RegisterGuide({ id = "test/stands", pack = "test", title = "Fishing 75-150", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Fishing", skillLine = 356, from = 75, to = 150 } }, steps = {
	{ title = "Fish lakes and coasts until 150", section = 1, goals = {
		{ t = "skill", skill = "Fishing", skillLine = 356, level = 150, candidates = { ${LAKE} } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/stands"); stub.advance(0.6)
local function at()
	local g = E.GetStepView(1).goals[1]
	local v = E.AreaChoices(1, 1)
	return { x = g.x or false, y = g.y or false, here = v and v.list[1] and v.list[1].here or false, minutes = v and v.list[1] and v.list[1].minutes or false }
end
local r = {}
r.away = at()
w.moveTo(1412, 45, 84); stub.advance(0.6); stub.advance(0.6); r.middle = at() -- in the subzone, 100 yards from a stand
w.moveTo(1412, 40.2, 80.2); stub.advance(0.6); stub.advance(0.6); r.stand = at() -- at the first stand
emit(r)`);
	assert.deepEqual([out.away.x, out.away.y], [50, 88], 'outside: the stand the planner reaches first');
	assert.equal(out.away.minutes, 2, 'its minutes are that stand\'s planner cost');
	assert.equal(out.middle.here, false, 'in the subzone but away from the water\'s edge: not here');
	assert.equal(out.stand.here, true, 'at a stand: here');
	assert.deepEqual([out.stand.x, out.stand.y], [40, 80], 'inside: the nearest stand');
});

// The area the player stands in stays first while its gathering time is within 10% of the best one's
// (travel plus gathering), marked Best too; once first it stays until it falls 25% behind (no flip mid-sweep); then
// it takes 10% again to come back. A pick of theirs always comes first. The arrow follows the first row.
test('you\'re here vs Best: the area stood in leads within 10% of the best, keeps the lead until 25% behind, and a pick always wins', () => {
	const out = engine([SKYWATCH, RED_CLOUD], { level: 2, at: [1412, 45, 84] }, `
local cands = Polestar.Guides.Get("test/areas").steps[1].goals[1].candidates
local sky, red
for _, c in ipairs(cands) do if c.area == "Skywatcher Plateau" then sky = c else red = c end end
red.yield = 10 * 2 -- twice as fast where they stand: first for sure
w.setLevel(3); stub.advance(0.6)
local function skyMinutes()
	for _, e in ipairs(E.AreaChoices(1, 1).list) do if e.name == "Skywatcher Plateau" then return e.minutes end end
end
-- Skywatcher Plateau's time: the trip there plus its 140 ores at 10 a 300-second sweep. Red Cloud Mesa at
-- ratio times it (no trip: they are in it).
local best = 140 / 10 * 300 + skyMinutes() * 60
local function at(ratio, level)
	red.yield = 140 * 300 / (best * ratio)
	w.setLevel(level); stub.advance(0.6)
	local r = choices()
	r.arrow = E.AreaRoam() and E.AreaRoam().name or false
	return r
end
local r = {}
r.close = at(1.05, 4)
r.behind = at(1.18, 5)
r.far = at(1.35, 6)
r.again = at(1.18, 5)
E.PickArea(1, 1, 2) -- Red Cloud Mesa, 18% behind
stub.advance(0.6)
r.picked = choices()
emit(r)`);
	assert.deepEqual([out.close.names[0], out.close.best], ['Red Cloud Mesa', 1], 'within 10%: you\'re here first, and Best');
	assert.equal(out.close.here[0], true);
	assert.deepEqual([out.behind.names[0], out.behind.best], ['Red Cloud Mesa', 2], '18% behind once first: it stays first, Best on the faster one');
	assert.deepEqual([out.far.names[0], out.far.best], ['Skywatcher Plateau', 1], '35% behind: the best comes first');
	assert.equal(out.far.here[1], true, 'the area stood in still listed, second');
	assert.equal(out.far.arrow, false, 'the arrow follows the first row: it leads off to Skywatcher Plateau, no rest');
	assert.equal(out.again.names[0], 'Skywatcher Plateau', 'back to 18%: not within 10%, so it does not take the lead back');
	assert.equal(out.picked.names[0], 'Red Cloud Mesa', 'the player\'s pick comes first, however far behind');
	assert.equal(out.picked.picked, 1);
});

// #6072: Skinning areas whose beasts ask a higher skill rank than the character's are skipped, and unlock as soon
// as the skill reaches what their lowest-level beasts ask (1-10: 1, 11-20: (L-10)*10, 21+: L*5).
test('skinning: areas whose beasts are above the player\'s Skinning skill are skipped until the skill reaches them (#6072)', () => {
	const MARSH = withMiddle(area(1412, 'The Marshlands', 50, box(40, 78, 50, 90), ', levels = { min = 48, max = 49 }'));
	const VALE = withMiddle(area(1412, 'Feral Scar Vale', 45, box(20, 30, 28, 40), ', levels = { min = 41, max = 45 }'));
	const GROLDOM = withMiddle(area(1412, 'Grol\'dom Farm', 15, box(60, 60, 70, 70), ', levels = { min = 15, max = 17 }'));
	const out = engine([MARSH, VALE], { level: 50, at: [1412, 45, 84] }, `
local rank = 230
Polestar.Compat.GetSkillRank = function(line) if line == 393 then return rank, 300 end end
Polestar.RegisterGuide({ id = "test/skin", pack = "test", title = "Skinning 250-275", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Skinning", skillLine = 393, from = 225, to = 275 } }, steps = {
	{ title = "Skin beasts of level 40-50 until 275", section = 1, goals = {
		{ t = "skill", skill = "Skinning", skillLine = 393, level = 275, candidates = { ${MARSH}, ${VALE} } },
	} },
	{ title = "Skin beasts of level 15-17 until 100", section = 1, goals = {
		{ t = "skill", skill = "Skinning", skillLine = 393, level = 100, candidates = { ${GROLDOM} } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/skin"); stub.advance(0.6)
local r = {}
r.at230 = choices()
rank = 240
stub.fire("CHAT_MSG_SKILL"); stub.advance(0.6)
r.at240 = choices()
-- None skinnable yet: skillFrom reports the lowest rank that opens an area.
rank = 200
stub.fire("CHAT_MSG_SKILL"); stub.advance(0.6)
r.at200 = choices()
-- Level 11-20 rule: level 15 beasts require (15 - 10) * 10 = 50.
E.Goto(2); stub.advance(0.6)
rank = 45
stub.fire("CHAT_MSG_SKILL"); stub.advance(0.6)
local v45 = E.AreaChoices(2, 1)
r.at45 = { count = #(v45 and v45.list or {}), skillFrom = v45 and v45.skillFrom or false }
rank = 50
stub.fire("CHAT_MSG_SKILL"); stub.advance(0.6)
local v50 = E.AreaChoices(2, 1)
r.at50 = { count = #(v50 and v50.list or {}), skillFrom = v50 and v50.skillFrom or false }
emit(r)`);
	assert.deepEqual(out.at230.names, ['Feral Scar Vale'], 'at 230, The Marshlands (48-49, needs 240) is excluded');
	assert.ok(out.at240.names.includes('The Marshlands'), 'at 240, The Marshlands opens immediately on skill-up');
	assert.deepEqual(out.at200.names, [], 'at 200, neither area is skinnable');
	assert.equal(out.at200.skillFrom, 205, 'Feral Scar Vale (41-45) opens at Skinning 205');
	assert.equal(out.at200.safeFrom, false);
	assert.equal(out.at45.count, 0, 'at 45, level 15-17 beasts (need 50) are excluded');
	assert.equal(out.at45.skillFrom, 50);
	assert.equal(out.at50.count, 1, 'at 50, level 15-17 beasts open');
});

test('banked gathering-area material (#6049): drops area choices, roam, lure, beasts, and labels the arrow for the banker', () => {
	const LAKE_A = withMiddle(area(1412, 'Lordamere Lake', 1, box(40, 78, 50, 90), ', aid = 404, stands = "45,84;50,88"'));
	const LAKE_B = withMiddle(area(1412, 'Fenris Isle', 1, box(20, 30, 28, 40), ', stands = "22,32;26,38"'));
	const SKIN_A = withMiddle(area(1412, 'The Sepulcher', 1, box(40, 78, 50, 90), ', aid = 404, beasts = "1765:15,1766:10"'));
	const out = engine([LAKE_A, LAKE_B], { level: 20, at: [1412, 45, 84] }, `
Polestar.Compat.GetSkillRank = function(line) if line == 356 or line == 393 then return 130, 150 end end
local itemName = Polestar.Compat.GetItemName
Polestar.Compat.GetItemName = function(id)
	if id == 6289 then return "Raw Longjaw Mud Snapper" end
	if id == 2319 then return "Medium Leather" end
	return itemName(id)
end
Polestar.Materials.Nearest = function(kind)
	if kind == "bank" then return { id = 8123, name = "Rickle Goldgrubber", map = 1411, x = 26.51, y = 76.47 } end
end
Polestar.RegisterGuide({ id = "test/fishbank", pack = "test", title = "Fishing + Cooking 1-300", category = "Professions", kind = "profession", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Fish 28 Raw Longjaw Mud Snapper", goals = {
		{ t = "collect", item = 6289, itemName = "Raw Longjaw Mud Snapper", count = 28, gather = { rank = 130, skill = "Fishing", skillLine = 356 }, candidates = { ${LAKE_A}, ${LAKE_B} } },
		{ t = "use", item = 6530, itemName = "Nightcrawlers", optional = true, lure = true },
	} },
	{ title = "Skin 10 Medium Leather", goals = {
		{ t = "collect", item = 2319, itemName = "Medium Leather", count = 10, gather = { rank = 75, skill = "Skinning", skillLine = 393 }, candidates = { ${SKIN_A} } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
w.bank[6289] = 28
E.SetGuide("test/fishbank"); stub.advance(0.6)
local function snap()
	local t = N.GetTarget()
	local v = E.GetStepView(1)
	local gv = v and v.goals[1]
	local ch = E.AreaChoices(1, 1)
	return {
		map = t and t.map or false, x = t and t.x or false, y = t and t.y or false,
		label = t and t.label or false,
		areaCand = t and t.areaCand ~= nil or false,
		place = t and t.place or false,
		wants = #E.StepNodeWants(1),
		choices = ch ~= nil and #ch.list or false,
		roam = E.AreaRoam() ~= nil,
		lure = v and v.goals[2] and v.goals[2].status or false,
		farm = gv and gv.farm ~= nil or false,
		alts = gv and gv.alternatives ~= nil or false,
		lvl = gv and gv.lvl ~= nil or false,
	}
end
local banked = snap()
local pickRet = E.PickArea(1, 1, 2)
local cycleRet = E.CycleCandidate(1, 1) or false
stub.advance(0.6)
local afterPick = snap()
w.bank[6289] = 0
stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); stub.advance(0.6); stub.advance(0.6)
local fishing = snap()
E.PickArea(1, 1, 2); stub.advance(0.6)
local picked = snap()
w.bank[2319] = 10
stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED")
E.Goto(2); stub.advance(0.6)
local beastsBank = E.AreaBeasts(2, 1)
beastsBank = beastsBank and table.concat(beastsBank, ",") or false
w.bank[2319] = 0
stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); stub.advance(0.6)
local beastsEmpty = E.AreaBeasts(2, 1)
beastsEmpty = beastsEmpty and table.concat(beastsEmpty, ",") or false
emit({ banked = banked, pickRet = pickRet, cycleRet = cycleRet, afterPick = afterPick, fishing = fishing, picked = picked, beastsBank = beastsBank, beastsEmpty = beastsEmpty })`);
	assert.deepEqual(out.banked, {
		map: 1411, x: 26.51, y: 76.47,
		label: 'Take Raw Longjaw Mud Snapper',
		areaCand: false, place: false, wants: 0,
		choices: false, roam: false, lure: 'na',
		farm: false, alts: false, lvl: false,
	});
	assert.equal(out.pickRet, false, 'PickArea refuses while the remaining count is held in bank');
	assert.equal(out.cycleRet, false, 'CycleCandidate refuses while the remaining count is held in bank');
	assert.deepEqual(out.afterPick, out.banked, 'picking another fishing area still keeps the waypoint cleanly on the banker');
	assert.equal(out.fishing.areaCand, true, 'with the bank empty while inside the area, fishing area resumes');
	assert.equal(out.fishing.roam, true, 'roam line returns once the bank is empty');
	assert.equal(out.fishing.lure, 'active', 'lure row returns once the bank is empty');
	assert.equal(out.fishing.choices, 2);
	assert.equal(out.fishing.wants, 1);
	assert.equal(out.picked.place, 'Fenris Isle');
	assert.match(out.picked.label, /^Fish for Raw Longjaw Mud Snapper in /);
	assert.equal(out.beastsBank, false, 'AreaBeasts returns nil while leather is waiting in bank');
	assert.equal(out.beastsEmpty, '1765,1766', 'AreaBeasts returns the area beasts once bank is empty');
});

test('Nat Pagle’s quest fish keep a waypoint and level warning when no safe water is available (#6167)', () => {
	const water = (level) => withMiddle(area(1412, 'Lake', level, box(40, 78, 50, 90), ', skill = 225, stands = "45,84"'));
	const run = (item, rank, extra = '') => engine([RED_CLOUD], { level: 35, at: [1412, 45, 60] }, `
Polestar.Compat.GetSkillRank = function(line) if line == 356 then return ${rank}, 225 end end
Polestar.RegisterGuide({ id = "test/angler", pack = "test", title = "Fishing", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ goals = { { t = "collect", item = ${item}, itemName = "Fish", count = 1, gather = { skill = "Fishing", skillLine = 356, rank = 225 },
		candidates = { ${water(43)}, ${water(40)}${extra} } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
E.SetGuide("test/angler"); stub.advance(0.6); assert(E.GetGuide().id == "test/angler", E.GetGuide().id)
local function check()
	local v = E.AreaChoices(1, 1)
	local wp = E.GetWaypoint()
	return { warning = v.list[1] and v.list[1].aboveLevel or nil, count = #v.list, level = v.list[1] and v.list[1].safeFrom or false, arrow = wp and wp.areaCand ~= nil or false }
end
local before = check()
w.accept(6607, {}); stub.advance(1)
local during = check()
w.abandon(6607); stub.advance(1)
emit({ before = before, during = during, after = check() })`);
	const blocked = { count: 0, level: false, arrow: false };
	assert.deepEqual(run(16967, 225), { before: blocked, during: { warning: true, count: 1, level: 40, arrow: true }, after: blocked });
	assert.deepEqual(run(16970, 225, ', ' + water(35)).during, { count: 1, level: 35, arrow: true });
	assert.deepEqual(run(16967, 224).during, blocked);
	assert.deepEqual(run(6289, 225).during, blocked);
});
