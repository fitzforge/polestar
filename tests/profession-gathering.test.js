'use strict';
// The generator behind guides/forever/professions/{mining,herbalism,skinning,
// fishing,cooking,first-aid,fishing-cooking}.guide (tools/lib/professions/gathering): the
// skill-up tables, the craft-count model and the route clustering on synthetic
// data, then (with data/forever built) that the generated guides match the
// files on disk and compile without errors. Playing them is
// tests/guides.test.js's job.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const T = require('../tools/lib/professions/gathering/tables');
const R = require('../tools/lib/professions/gathering/route');
const { expectedCrafts } = require('../tools/lib/professions/gathering/secondary');
const { makeProjector } = require('../tools/lib/route/geo');

const ROOT = path.resolve(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const hasData = fs.existsSync(path.join(DATA, 'professions.json')) && fs.existsSync(path.join(DATA, 'objects.json'));

test('node colors follow the Classic +25/+50/+100 steps', () => {
	assert.equal(T.color(64, 65), null);
	assert.equal(T.color(65, 65), 'orange');
	assert.equal(T.color(89, 65), 'orange');
	assert.equal(T.color(90, 65), 'yellow');
	assert.equal(T.color(115, 65), 'green');
	assert.equal(T.color(165, 65), 'grey');
	// Copper over 1-65 is orange then yellow then green: strictly between 0 and 1.
	const w = T.bandWeight(1, 1, 65);
	assert.ok(w > T.COLOR_WEIGHT.green && w < 1);
	assert.equal(T.bandWeight(300, 275, 300), 0);
});

test('node tables cover every rank of ore and herb up to 300', () => {
	assert.equal(T.MINING_NODES['Copper Vein'], 1);
	assert.equal(T.MINING_NODES['Rich Thorium Vein'], 275);
	assert.equal(T.HERB_NODES.Peacebloom, 1);
	assert.equal(T.HERB_NODES['Black Lotus'], 300);
	for (const table of [T.MINING_NODES, T.HERB_NODES]) for (const v of Object.values(table)) assert.ok(v >= 1 && v <= 300);
});

test('skinning requirement by beast level', () => {
	assert.equal(T.skinningReq(5), 1);
	assert.equal(T.skinningReq(16), 60);
	assert.equal(T.skinningReq(20), 100);
	assert.equal(T.skinningReq(40), 200);
	assert.equal(T.skinningReq(60), 300);
});

test('expected crafts: one per point below yellow, more as the recipe greys', () => {
	const r = { name: 'Test', yellow: 50, grey: 100 };
	assert.equal(expectedCrafts(r, 1, 50), 49);
	// At 75 the chance is (100 - 75) / 50 = 0.5: two crafts for that point.
	assert.equal(expectedCrafts(r, 75, 76), 2);
	assert.ok(expectedCrafts(r, 50, 90) > 40);
	assert.throws(() => expectedCrafts(r, 99, 101), /grey/);
});

test('fishing catches: one per point below 75, then (skill - 50) / 25 per point; about 1,300 in all', () => {
	const { catches } = require('../tools/lib/professions/gathering/fishing');
	assert.equal(catches(1, 50), 49);
	// At 100 one catch in two raises the skill.
	assert.equal(catches(100, 101), 2);
	assert.equal(Math.round(catches(125, 225)), 498);
	assert.ok(Math.abs(catches(1, 300) - 1300) < 20);
});

// A test context: map 1 is 1000 x 1000 yards (a map percent is 10 yards), with these creatures on it.
// npc: [id, name, level, faction, x, y] (faction null = hostile; items.json makes them drop something).
function stubCtx(npcs = []) {
	const project = makeProjector({ era: { 1: { c: 0, left: 0, right: -1000, top: 0, bottom: -1000 }, 2: { c: 1, left: 0, right: -1000, top: 0, bottom: -1000 }, 1432: { c: 2, left: 0, right: -1000, top: 0, bottom: -1000 } } });
	const data = { npcs: {}, items: { 900: { drops: { npc: {} } } } };
	for (const [id, name, level, faction, x, y] of npcs) {
		data.npcs[id] = data.npcs[id] || { id, name, level, rank: 0, faction, spawns: { 1: { f: 'e', pts: [] } } };
		data.npcs[id].spawns[1].pts.push([x, y]);
		if (!faction) data.items[900].drops.npc[id] = 10;
	}
	// The walking grid's zones (areas.js zoneAt): none on these synthetic maps unless a test says.
	return { project, data, zoneAt: () => 0 };
}

// Mulgore's two Thunder Bluff veins (0.4.4 personas): an outline drawn round far-apart nodes covered other zones'
// ground (the mesa, the hills over Desolace), and the arrow led a level 4 Tauren in from that side.
test('an area\'s outline covers no other zone\'s ground: it is trimmed, or left out', () => {
	const { areasIn } = require('../tools/lib/professions/gathering/areas');
	const prof = { areaTuning: { minNodes: 2, minUp: 1, patchYards: 600, mergeYards: 900 } };
	const ctx = stubCtx();
	const pts = [];
	const at = (x, y, n = 4) => {
		for (let i = 0; i < n; i++) pts.push({ name: 'Copper Vein', req: 1, up: 1, w: 1, pt: ctx.project.point(1, x + (i % 2) * 0.6, y + Math.floor(i / 2) * 0.6, 'e') });
	};
	// An L of veins: the hull's middle, over the corner, is another zone's ground (map percent x > 30, y < 40).
	at(20, 20);
	at(20, 50);
	at(50, 50);
	const all = areasIn(ctx, prof, 1, pts, { faction: 'Horde' });
	assert.ok(all.some((a) => a.on.length === pts.length), 'one zone: the L is one area');
	// Map 1 is 1000 yards: x percent = -wy / 10, y percent = -wx / 10.
	const other = { ...stubCtx(), zoneAt: (p) => (-p.wy / 10 > 30 && -p.wx / 10 < 40 ? 99 : 1) };
	const pts2 = pts.map((p) => ({ ...p }));
	const trimmed = areasIn(other, prof, 1, pts2, { faction: 'Horde' });
	assert.ok(trimmed.every((a) => a.on.length < pts2.length), `trimmed or left out: ${trimmed.map((a) => a.on.length)}`);
});

test('a starting area\'s own needs all the ground inside it safe at level 5, not most of it', () => {
	const { starterSafe } = require('../tools/lib/professions/gathering/build');
	assert.equal(starterSafe(1412, { level: 1, groundTop: 28 }), false, 'Mulgore: level 1 veins, level 28 ground inside');
	assert.equal(starterSafe(1412, { level: 3, groundTop: 5 }), true);
	assert.equal(starterSafe(1412, { level: 9, groundTop: 28 }), true, 'no starting area\'s own: its level says it');
	assert.equal(starterSafe(1413, { level: 1, groundTop: 28 }), true, 'not a starting zone');
	const { areasIn } = require('../tools/lib/professions/gathering/areas');
	const ctx = stubCtx([[100, 'Ogre', 12, null, 35, 35]]);
	const pts = [];
	for (const [x, y] of [[20, 20], [20, 50], [50, 50]]) for (let i = 0; i < 4; i++) pts.push({ name: 'Copper Vein', req: 1, up: 1, w: 1, pt: ctx.project.point(1, x + (i % 2) * 0.6, y + Math.floor(i / 2) * 0.6, 'e') });
	const tuning = { areaTuning: { minNodes: 2, minUp: 1, patchYards: 600, mergeYards: 900 } };
	const [a] = areasIn(ctx, tuning, 1, pts, { faction: 'Horde' });
	assert.ok(a && a.level <= 5 && a.groundTop >= 11, `the ogre inside the outline: ${a && a.level} ${a && a.groundTop}`);
	// The starting areas' cut (groundCap 5) trims the outline off the ogre's ground, or leaves the area out.
	const capped = areasIn(ctx, tuning, 1, pts, { faction: 'Horde', maxLevel: 5, groundCap: 5 });
	assert.ok(capped.every((x) => x.groundTop <= 5 && x.on.length < pts.length), `${capped.map((x) => `${x.on.length} ${x.groundTop}`)}`);
});

test('areas: the densest ground a character of the band\'s level can roam, never by the other faction\'s town', () => {
	const { areasIn, skillLevel } = require('../tools/lib/professions/gathering/areas');
	const mobs = [];
	// Level 30 creatures stand over the dense ground at 70,70; a Horde town (three kinds of NPC) at 15,42.
	for (let x = 68; x <= 74; x += 2) for (let y = 68; y <= 80; y += 2) mobs.push([100, 'Ogre', 30, null, x, y]);
	mobs.push([200, 'Guard', 30, 'H', 15, 42], [201, 'Vendor', 30, 'H', 16, 42], [202, 'Innkeeper', 30, 'H', 15, 43]);
	const ctx = stubCtx(mobs);
	const pts = [];
	const at = (x, y, n) => {
		for (let i = 0; i < n; i++) pts.push({ name: 'Mageroyal', req: 50, up: 1, w: 1, pt: ctx.project.point(1, x + (i % 3) * 0.6, y + Math.floor(i / 3) * 0.6, 'e') });
	};
	at(20, 20, 6);
	at(30, 20, 6);
	at(30, 30, 6);
	at(22, 31, 9);
	at(70, 70, 40);
	const prof = { stopYards: 35 };
	const holds = (a, x, y, yards) => a.on.some((p) => Math.hypot(p.pt.x - x, p.pt.y - y) * 10 < yards);
	assert.equal(skillLevel(50), 10);
	const ally = areasIn(ctx, prof, 1, pts, { faction: 'Alliance' });
	const low = ally.filter((a) => a.level <= 10);
	assert.ok(low.length >= 1, `an area at level 10: ${ally.map((a) => a.level)}`);
	assert.ok(low.every((a) => !holds(a, 70, 70, 100)), 'the guarded ground is in no area safe at 10');
	assert.ok(ally.every((a) => !holds(a, 22.6, 31.6, 40)), 'no Alliance area by the Horde town');
	const horde = areasIn(ctx, prof, 1, pts, { faction: 'Horde' });
	assert.ok(horde.some((a) => holds(a, 22, 31, 50)), 'the Horde may work by its own town');
	const high = ally.find((a) => holds(a, 70, 70, 50));
	assert.ok(high && high.level === 29, `at level 29 the dense ground opens: ${high && high.level}`);
	assert.ok(high.up >= 30 && high.walk > 0 && high.poly.length >= 3 && high.on.length > 0 && high.dots === undefined);
});

test('loop safety: no creature that can reach a place more than a level above you, and no elite near it', () => {
	const { pointLevels, roundLevel } = require('../tools/lib/professions/gathering/loop');
	// A level-5 boar at 10,10; a level-30 ogre 35 yards east of 50,50 (aggro reach 20 yards plus one a
	// level above the player); an elite at 80,80.
	const ctx = stubCtx([[100, 'Boar', 5, null, 10, 10], [101, 'Ogre', 30, null, 53.5, 50], [102, 'Elite', 3, null, 80, 80]]);
	ctx.data.npcs[102].rank = 1;
	const at = (x, y) => ({ pt: ctx.project.point(1, x, y, 'e') });
	const [boar, ogre, elite, clear] = pointLevels(ctx, 1, [at(11, 10), at(50, 50), at(81, 80), at(30, 30)]);
	assert.equal(boar, 4, 'a level-5 creature 10 yards off: safe from 4');
	assert.equal(ogre, 15, 'the level-30 ogre 35 yards off reaches a player below 15');
	assert.equal(elite, null, 'an elite within 30 yards: never safe');
	assert.equal(clear, 1);
	assert.equal(roundLevel(ctx, 1, [at(70, 80), at(90, 80)]), null, 'a walk past the elite is never safe');
	assert.equal(roundLevel(ctx, 1, [at(20, 20), at(30, 30)]), 1);
});

test('a zone\'s rare kind (under a twentieth of the nodes) opens no part of a range and is left out of its title', () => {
	const { rareKinds, startParts } = require('../tools/lib/professions/gathering/build');
	const pts = [];
	for (let i = 0; i < 20; i++) pts.push({ name: 'Peacebloom', req: 1, up: 0.1 }, { name: 'Silverleaf', req: 1, up: 0.1 });
	pts.push({ name: 'Stranglekelp', req: 85, up: 0.05 });
	const rare = rareKinds({}, pts);
	assert.deepEqual([...rare], ['Stranglekelp']);
	assert.equal(rareKinds({ rareLeads: true }, pts).size, 0, 'skinning: every beast counts');
	assert.deepEqual(startParts({}, pts, 50, 100), [{ from: 50, to: 100 }]);
});

test('a zone whose nodes all turn grey inside a band is never picked for it: Teldrassil\'s Amber for Mining 65-125', () => {
	const { coversTop } = require('../tools/lib/professions/gathering/build');
	const amber = [{ name: 'Large Chunk of Amber', req: 1 }, { name: 'Chunk of Amber', req: 1 }];
	assert.equal(coversTop(amber, { from: 1, to: 65 }), true, 'green at 64: Amber takes a Night Elf to 65');
	assert.equal(coversTop(amber, { from: 65, to: 125 }), false, 'grey from 101: no point between 101 and 125');
	assert.equal(coversTop([...amber, { name: 'Tin Vein', req: 65 }], { from: 65, to: 125 }), true, 'one Tin Vein (green at 124) is enough');
	assert.equal(coversTop([{ name: 'Iron Deposit', req: 125 }], { from: 65, to: 125 }), false, 'nor a zone of nodes the band cannot reach yet');
});

test('a range\'s loops take only what its starting skill can skin, mine or pick: no beast that needs 105 at Skinning 100 (#3355)', () => {
	const { partPoints } = require('../tools/lib/professions/gathering/build');
	// Gray Bear (21) needs 105, Vicious Gray Bear (22) 110; a level-12 beast (20) is green at 100, a level-5 one
	// (1) green too, grey from 101.
	const pts = [105, 105, 110, 20, 1].map((req, i) => ({ name: `beast ${req}`, req, up: 1, w: 1, pt: { c: 0, wx: i * 30, wy: 0 } }));
	assert.deepEqual(partPoints(pts, 100, 125).map((p) => p.req), [20, 1], 'not yet skinnable (105, 110) left out');
	assert.deepEqual(partPoints(pts, 105, 125).map((p) => p.req), [105, 105, 20], 'from 105 the bears; the level-5 beast is grey');
	assert.equal(partPoints(pts, 105, 125), partPoints(pts, 105, 125), 'one array per part: the loops are memoised on it');
});

// Mulgore's Skinning 50-75 (0.4.4 personas): Red Cloud Mesa's starter tiers and two larger, higher cuts took the
// zone's three slots, so a character of 8 had no area in Mulgore. The lowest usable area comes first.
test('a zone offers its lowest-level area that is no starting area\'s own first, then its best up to three', () => {
	const { zoneAreas } = require('../tools/lib/professions/gathering/build');
	const a = (name, level, score) => ({ name, near: false, level, score });
	const mesa = a('Red Cloud Mesa', 2, 9);
	const mesa1 = a('Red Cloud Mesa', 1, 5);
	const plains = a('The Rolling Plains', 9, 8);
	const bluff = a('Thunder Bluff', 11, 8);
	const palemane = a('Palemane Rock', 7, 1);
	const well = a('Thunderhorn Water Well', 8, 2);
	const list = [mesa, plains, bluff, mesa1, well, palemane];
	const starter = (x) => x.level <= 5;
	const got = zoneAreas(list, [10], true, starter);
	assert.equal(got[0], palemane, 'the lowest area a character past the starting levels may take');
	assert.deepEqual(got.slice(1), [mesa, plains, bluff, mesa1], 'then the best three for the part\'s level, with the tiers of a chosen one');
	const coast = a('Merchant Coast', 10, 1);
	const high = zoneAreas([coast, a('A', 30, 5), a('B', 31, 4), a('C', 32, 3)], [34]);
	assert.deepEqual(high.map((x) => x.name), ['A', 'B', 'C'], 'a lowest area more than LOW_SPAN levels under the part\'s is not kept first');
});

test('a range offers the areas of several zones for both factions, one area once when both sides share it', () => {
	const { partAreas } = require('../tools/lib/professions/gathering/build');
	const ctx = stubCtx([[200, 'Guard', 30, 'H', 90, 90], [201, 'Vendor', 30, 'H', 91, 90], [202, 'Innkeeper', 30, 'H', 90, 91]]);
	const line = (zone, x0) => Array.from({ length: 12 }, (_, i) => ({ name: 'Copper Vein', req: 1, up: 1, w: 1, pt: ctx.project.point(zone, x0 + (i % 4) * 4, 10 + Math.floor(i / 4) * 4, 'e') }));
	const zones = { 1: line(1, 10), 2: line(2, 80) };
	// Zone 2's ground lies by a Horde town: no Alliance area there.
	ctx.data.npcs[200].spawns[2] = { f: 'e', pts: [[86, 14]] };
	ctx.data.npcs[201].spawns[2] = { f: 'e', pts: [[87, 14]] };
	ctx.data.npcs[202].spawns[2] = { f: 'e', pts: [[86, 15]] };
	const prof = { skill: 'Mining', points: (c, zone) => zones[zone] };
	const areas = partAreas(ctx, prof, { Alliance: [1, 2], Horde: [1, 2] }, { from: 1, to: 50, band: { from: 1, to: 50 } });
	assert.deepEqual([...new Set(areas.map((l) => `${l.zone}:${l.factions.join(',')}`))].sort(), ['1:Alliance,Horde', '2:Horde']);
});

test('every generated gathering band lists something the band\'s starting skill can gather (#3355)', () => {
	const dir = path.join(ROOT, 'guides', 'forever', 'professions');
	// Skinning names a beast the start can skin as "Gray Bear (21)", one it cannot yet as "(22, needs 110)";
	// Mining and Herbalism name a node as "Copper (1, orange)", one for later as "(from 65)".
	const workable = { 'skinning.guide': /\(\d+\)/, 'mining.guide': /\(\d+, (orange|yellow|green)/, 'herbalism.guide': /\(\d+, (orange|yellow|green)/ };
	const bad = [];
	for (const [file, re] of Object.entries(workable)) {
		let step = null;
		for (const line of fs.readFileSync(path.join(dir, file), 'utf8').split('\n')) {
			if (line.startsWith('step ')) step = /\(\d+-\d+\)( cont\.)?$/.test(line) ? line : null;
			else if (step && line.startsWith('  tip ') && !re.test(line)) bad.push(`${file}: ${step}`);
		}
	}
	assert.deepEqual(bad, []);
});

test('a step splits where a common kind first becomes gatherable: Loch Modan\'s Briarthorn (70) in Herbalism 50-100 (#2892)', () => {
	const { startParts, partPoints } = require('../tools/lib/professions/gathering/build');
	const pts = [];
	const at = (name, req, n) => {
		for (let i = 0; i < n; i++) pts.push({ name, req, up: 1, w: 1, pt: { c: 0, wx: pts.length * 30, wy: 0 } });
	};
	at('Earthroot', 15, 10);
	at('Mageroyal', 50, 20);
	at('Briarthorn', 70, 20);
	at('Stranglekelp', 85, 10);
	// Under a twentieth: it opens no part of its own and joins at the next split.
	at('Wild Steelbloom', 75, 1);
	const parts = startParts({}, pts, 50, 100).map((p) => [p.from, p.to, [...new Set(partPoints(pts, p.from, p.to).map((q) => q.name))].sort().join(', ')]);
	assert.deepEqual(parts, [
		[50, 70, 'Earthroot, Mageroyal'],
		[70, 85, 'Briarthorn, Earthroot, Mageroyal'],
		[85, 100, 'Briarthorn, Earthroot, Mageroyal, Stranglekelp, Wild Steelbloom'],
	]);
	assert.deepEqual(startParts({}, pts, 85, 100).length, 1, 'nothing new inside 85-100');
	assert.deepEqual(startParts({ rareLeads: true }, pts, 50, 100), [{ from: 50, to: 100 }], 'skinning: one part');
});

test('a rare herb that becomes common after a split is in no area before its skill (#2892)', () => {
	const { startParts, partPoints, rareKinds } = require('../tools/lib/professions/gathering/build');
	const { areasIn } = require('../tools/lib/professions/gathering/areas');
	const ctx = stubCtx();
	const points = [];
	const add = (name, count, x, y) => {
		for (let i = 0; i < count; i++) {
			points.push({ name, req: T.HERB_NODES[name], w: 1, up: 1, pt: ctx.project.point(1432, x + i * 0.15, y, 'e') });
		}
	};
	add('Mageroyal', 6, 10, 10);
	add('Mageroyal', 6, 20, 10);
	add('Mageroyal', 6, 15, 20);
	add('Briarthorn', 40, 80, 80);
	add('Stranglekelp', 1, 15, 15);
	assert.ok(rareKinds({}, points).has('Stranglekelp'));
	const [early] = startParts({}, points, 50, 100);
	const areas = areasIn(ctx, {}, 1432, partPoints(points, early.from, early.to));
	assert.ok(areas.length > 0 && areas.every((a) => a.on.every((p) => p.req <= 50)), 'nothing in an area needs more than 50');
});

test('no Herbalism area holds a herb its range\'s starting skill cannot pick (#2892)', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { plan } = require('../tools/lib/professions/gathering/build');
	const { context } = require('../tools/lib/professions/gathering/common');
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const bad = [];
	for (const e of plan(context(DATA), SPECS.find((s) => s.file === 'herbalism'))) {
		if (e.kind !== 'band') continue;
		for (const l of e.areas) for (const p of l.area.on) if (p.req > e.from) bad.push(`${e.from}-${e.to} ${l.zone}: ${p.name} (${p.req})`);
	}
	assert.deepEqual([...new Set(bad)], []);
});

// Winterspring's Small Thorium was the pick here until 0.4.4's no-elite rule: its densest veins lie by the Frostmaul
// giants, Hailspite and the Hederine elites, so its safe areas now rank below other zones'.
test('a band also offers its densest zones for a character past every zone\'s level: Mining 245-275 has an area for level 45 and up', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { plan } = require('../tools/lib/professions/gathering/build');
	const { context } = require('../tools/lib/professions/gathering/common');
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const band = plan(context(DATA), SPECS.find((s) => s.file === 'mining')).find((e) => e.kind === 'band' && e.from === 245);
	assert.ok(band.areas.some((l) => l.area.level >= 45), String(band.areas.map((l) => `${l.zone}:${l.area.level}`)));
});

test('live-frame spawns come out in the Era frame, so loops on redrawn maps match `coords era`', () => {
	// A map Forever redrew: its live frame is offset from the Era frame and
	// covers 800 yards instead of 1000.
	const frames = {
		era: { 1: { c: 0, left: 0, right: -1000, top: 0, bottom: -1000 } },
		forever: { 1: { c: 0, left: 100, right: -700, top: 200, bottom: -600 } },
	};
	const project = makeProjector(frames);
	// Live 50,50 is world (-200, -300): Era 30,20.
	const p = project.point(1, 50, 50, 'l');
	assert.deepEqual([p.x, p.y, p.f, p.wx, p.wy], [30, 20, 'e', -200, -300]);
	// Nodes recorded in both frames cluster together, and the waypoint is Era.
	const pts = [
		{ name: 'Copper Vein', w: 1, pt: project.point(1, 50, 50, 'l') },
		{ name: 'Copper Vein', w: 1, pt: project.point(1, 50.5, 50, 'l') },
		{ name: 'Copper Vein', w: 1, pt: project.point(1, 30, 21, 'e') },
	];
	const [c] = R.weightedClusters(pts, 30, project);
	assert.equal(c.w, 3);
	assert.equal(c.pt.f, 'e');
	assert.deepEqual([c.pt.x, c.pt.y], [30.1, 20.3]);
	// A map with live bounds only stays live.
	const only = makeProjector({ era: {}, forever: frames.forever }).point(1, 50, 50, 'l');
	assert.deepEqual([only.x, only.y, only.f, only.wx, only.wy], [50, 50, 'l', -200, -300]);
});

test('node points are the server\'s spawns, each counting for the chance its pool keeps it up', () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	const project = makeProjector({ era: { 1: { c: 0, left: 0, right: -1000, top: 0, bottom: -1000 } } });
	// Two vein spots, each a pool of Iron (90%) and Gold (10%); a herb the Mining table does not know.
	const nodes = { maps: { 1: { kinds: { 'Gold Vein': { respawn: 600, pts: '10,10,0.1 50,50,0.1' }, 'Iron Deposit': { respawn: 600, pts: '10,10,0.9 50,50,0.9' }, Peacebloom: { respawn: 300, pts: '30,30,1' } } } } };
	const pts = N.nodePoints(project, { table: T.MINING_NODES, map: 1, from: 155, to: 175, nodes });
	assert.deepEqual(pts.map((p) => [p.name, p.up, p.pt.x, p.pt.y]), [
		['Gold Vein', 0.1, 10, 10],
		['Gold Vein', 0.1, 50, 50],
		['Iron Deposit', 0.9, 10, 10],
		['Iron Deposit', 0.9, 50, 50],
	]);
	assert.ok(pts[2].w > pts[0].w * 4, 'yellow Iron outweighs rare orange Gold');
	assert.deepEqual(N.nodePoints(project, { table: T.MINING_NODES, map: 1, from: 300, to: 301, nodes }), [], 'grey for the band: nothing');
	assert.equal(N.respawnOf(1, 'Iron Deposit', nodes), 600);
	assert.equal(N.respawnOf(2, 'Iron Deposit', nodes), null);
});

test('the spawn merge: the import is the authority for its maps and kinds; a spawn it lists twice is one; other sources add only confirmed points; a zone keeps its number up', () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	// A 1000-yard square map: one map percent is 10 yards.
	const frames = { era: { 1412: { c: 1, left: 0, right: -1000, top: 0, bottom: -1000 } } };
	const project = makeProjector(frames);
	const maps = { 1412: { kinds: { 'Copper Vein': { respawn: 300, pts: '10,10,0.4 50,50,0.4' } } } };
	const stats = N.merge(maps, {
		fn: [
			{ map: '1412', name: 'Copper Vein', x: 10.5, y: 10.5 }, // 7 yards from 10,10: that spawn, where the import puts it
			{ map: '1412', name: 'Copper Vein', x: 30, y: 30 },
			{ map: '1412', name: 'Copper Vein', x: 30.2, y: 30.1 }, // 2 yards from 30,30: listed twice
			{ map: '1412', name: 'Tin Vein', x: 10.5, y: 10.5 }, // another kind: kept
		],
		recorded: [
			{ map: '1412', name: 'Copper Vein', x: 70, y: 70, f: 'e', person: 'a' },
			{ map: '1412', name: 'Copper Vein', x: 70.5, y: 70, f: 'e', person: 'b' }, // a second player 5 yards away: confirmed, one spawn
			{ map: '1412', name: 'Copper Vein', x: 90, y: 90, f: 'e', person: 'a' }, // one player only: left out
			{ map: '1412', name: 'Copper Vein', x: 30.3, y: 30.3, f: 'e', person: 'a' }, // on an import point
		],
	}, project, frames);
	const copper = maps[1412].kinds['Copper Vein'].pts.split(' ').map((s) => s.split(',').map(Number));
	// 50,50: the database agrees with the import here (one of its two spawns on an import point), so its other spawn stays.
	assert.deepEqual(copper.map(([x, y]) => [x, y]), [[10.5, 10.5], [30, 30], [50, 50], [70, 70]]);
	assert.equal(Math.round(copper.reduce((s, p) => s + p[2], 0) * 100) / 100, 0.8, 'the zone\'s Copper still about 0.8 up at once, spread over four points');
	assert.equal(maps[1412].kinds['Copper Vein'].respawn, 300);
	assert.deepEqual(stats[1412]['Copper Vein'], { import: 2, twin: 1, matched: 1, db: 1, recorded: 1, dropped: { recorded: 1 } });
	assert.deepEqual(stats[1412]['Tin Vein'], { import: 1 });
	assert.equal(maps[1412].kinds['Tin Vein'].pts, '10.5,10.5,0.3', 'a kind only the import knows: the default share up');
});

test('the spawn merge: other spawns stay beside the import\'s where their source agrees with it or a player gathered there; a variant on an import point of its kind is that spawn; a kind the import lacks keeps its points', () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	const frames = { era: { 1412: { c: 1, left: 0, right: -1000, top: 0, bottom: -1000 } } };
	const project = makeProjector(frames);
	const maps = {
		1412: {
			kinds: {
				'Copper Vein': { respawn: 300, pts: '20,20,0.5 60,60,0.5 80,80,0.5' },
				'Poor Copper Vein': { src: 'objects', pts: '20.5,20.5,0.5 40,40,0.5' },
				'Tin Vein': { src: 'objects', pts: '30,30,0.5 70,70,0.5 85,85,0.5' },
			},
		},
	};
	const stats = N.merge(maps, {
		fn: [
			{ map: '1412', name: 'Copper Vein', x: 20.5, y: 20 },
			{ map: '1412', name: 'Tin Vein', x: 30.5, y: 30 },
		],
		recorded: [
			{ map: '1412', name: 'Poor Copper Vein', x: 40.3, y: 40, f: 'e', person: 'a' },
			{ map: '1412', name: 'Poor Copper Vein', x: 90, y: 10, f: 'e', person: 'a' }, // the import has no Poor Copper: kept
			{ map: '1412', name: 'Tin Vein', x: 70.4, y: 70, f: 'e', person: 'a' }, // beside objects.json's 70,70: confirms it
		],
	}, project, frames);
	const xy = (name) => maps[1412].kinds[name].pts.split(' ').map((s) => s.split(',').slice(0, 2).map(Number));
	// One of the database's three Copper spawns on an import point: it does not agree, and no one gathered at the other two.
	assert.deepEqual(xy('Copper Vein'), [[20.5, 20]]);
	assert.deepEqual(stats[1412]['Copper Vein'], { import: 1, matched: 1, dropped: { db: 2 } });
	assert.deepEqual(xy('Tin Vein'), [[30.5, 30], [70, 70]]);
	assert.deepEqual(stats[1412]['Tin Vein'], { import: 1, matched: 1, objects: 1, dropped: { objects: 1 } });
	// 20.5,20.5 is the import's Copper Vein at 20.5,20 (5 yards): one spawn, not two markers.
	assert.deepEqual(maps[1412].kinds['Poor Copper Vein'], { pts: '40,40,0.5 90,10,0.5' });
	assert.deepEqual(stats[1412]['Poor Copper Vein'], { onImport: 1, objects: 1, recorded: 1 });
});

test('the spawn merge: on a map whose two frames differ, each import point is in the frame the other sources find it in, else in the one most of the map\'s are', () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	// Era: 1000 yards square; Forever: 1200 yards square, 100 yards farther north and west. 50,50 is the same spot in both.
	const frames = {
		era: { 1412: { c: 1, left: 0, right: -1000, top: 0, bottom: -1000 } },
		forever: { 1412: { c: 1, left: 100, right: -1100, top: 100, bottom: -1100 } },
	};
	const project = makeProjector(frames);
	// The database's spawns: 10,10 in the Era frame; 80,20 and 20,80 in Forever's are 86,14 and 14,86 in the Era frame.
	const maps = { 1412: { kinds: { 'Copper Vein': { respawn: 300, pts: '10,10,0.3 86,14,0.3 14,86,0.3' } } } };
	const stats = N.merge(maps, {
		fn: [
			{ map: '1412', name: 'Copper Vein', x: 10, y: 10 },
			{ map: '1412', name: 'Copper Vein', x: 80, y: 20 },
			{ map: '1412', name: 'Copper Vein', x: 20, y: 80 },
			{ map: '1412', name: 'Copper Vein', x: 90, y: 90 }, // found in neither: Forever's frame, as two of the three are
		],
	}, project, frames);
	assert.deepEqual(maps[1412].kinds['Copper Vein'].pts.split(' ').map((s) => s.split(',').slice(0, 2).map(Number)), [[10, 10], [14, 86], [86, 14], [98, 98]]);
	assert.deepEqual(stats[1412]['Copper Vein'], { import: 4, matched: 3 });
});

// The spawn markers' points (addon/Polestar/Core/NodeData.lua) in world yards, as the addon draws them: Era-frame maps
// through their Era bounds, the rest through Forever's (the client's own).
function markerPoints(frames, map, name) {
	const { DIGITS } = require('../tools/lib/professions/gathering/spots');
	const text = fs.readFileSync(path.join(ROOT, 'addon', 'Polestar', 'Core', 'NodeData.lua'), 'utf8');
	const kinds = [...text.slice(text.indexOf('kinds = {'), text.indexOf('maps = {')).matchAll(/^\t\t\{ "([^"]+)", /gm)].map((m) => m[1]);
	const index = new Set(kinds.map((k, i) => (k === name || k.replace(/^(Poor|Wilted|Stunted|Large|Ooze Covered) /, '') === name ? i + 1 : 0)).filter(Boolean));
	const line = text.match(new RegExp(`^\\t\\t\\[${map}\\] = "([el]);([^"]*)",$`, 'm'));
	if (!line) return [];
	const b = (line[1] === 'e' ? frames.era : frames.forever)[map];
	const out = [];
	for (const part of line[2].split(';')) {
		const [i, digits] = part.split(':');
		if (!index.has(Number(i))) continue;
		for (let j = 0; j < digits.length; j += 4) {
			const v = (k) => DIGITS.indexOf(digits[j + k]) * 60 + DIGITS.indexOf(digits[j + k + 1]);
			out.push({ wx: b.top + ((b.bottom - b.top) * v(2)) / 3599, wy: b.left + ((b.right - b.left) * v(0)) / 3599 });
		}
	}
	return out;
}

test('every node-import point has a spawn marker on its spot; on Mulgore and Redridge each in the frame its spawn is found in', { skip: hasData ? false : 'data/forever not built' }, () => {
	const IM = require('../tools/lib/professions/gathering/import');
	const frames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const world = (map, x, y, f) => {
		const b = (f === 'e' && frames.era[map]) || frames.forever[map];
		return { wx: b.top + ((b.bottom - b.top) * y) / 100, wy: b.left + ((b.right - b.left) * x) / 100 };
	};
	const nearest = (list, p) => Math.min(...list.map((q) => Math.hypot(q.wx - p.wx, q.wy - p.wy)));
	const { maps } = IM.load();
	// Durotar, Elwynn Forest: one frame. Eastern Plaguelands: the Era frame only. Mulgore, Redridge Mountains: both mixed.
	for (const map of ['1411', '1429', '1423', '1412', '1433']) {
		let n = 0;
		let close = 0;
		for (const [name, pts] of Object.entries(maps[map])) {
			const markers = markerPoints(frames, map, name);
			for (const [x, y] of pts) {
				const d = Math.min(nearest(markers, world(map, x, y, 'e')), nearest(markers, world(map, x, y, 'l')));
				// A spawn the table lists twice (once per frame, each rounded to its own tenth of a percent) keeps one marker,
				// up to 3.3 yards from the other copy's spot, plus the marker's own rounding.
				assert.ok(d <= 4, `${name} at ${x},${y} on ${map}: nearest marker ${d.toFixed(1)} yd`);
				n++;
				if (d <= 2) close++;
			}
		}
		assert.ok(close / n >= 0.9, `map ${map}: ${close} of ${n} points within 2 yards of a marker`);
	}
	// Where the frames disagree by far, the marker stands where the world database and players' gathers found the spawn,
	// and none on the other reading (Red Cloud Mesa's veins in Forever's frame were drawn 124 yards off, on the grass).
	for (const [map, name, x, y, f] of [
		['1412', 'Copper Vein', 55.6, 88.5, 'l'], // Red Cloud Mesa
		['1412', 'Copper Vein', 28, 26.1, 'e'],
		['1433', 'Copper Vein', 3.4, 77.2, 'l'],
		['1433', 'Copper Vein', 8.4, 77.4, 'e'],
		['1423', "Arthas' Tears", 20.4, 86.3, 'e'],
	]) {
		const markers = markerPoints(frames, map, name);
		assert.ok(nearest(markers, world(map, x, y, f)) <= 2, `${name} ${x},${y} on ${map}: a marker on its ${f} spot`);
		assert.ok(nearest(markers, world(map, x, y, f === 'e' ? 'l' : 'e')) > 10, `${name} ${x},${y} on ${map}: no marker on its other reading`);
	}
});

test('the import reads a node table\'s kinds and points as map percent', () => {
	const IM = require('../tools/lib/professions/gathering/import');
	const text = `local _, T = ...
T.nodes = {
    { key = "copper_vein", kind = "ore", name = "Copper Vein", icon = "Ore\\\\copper", skill = 1 },
    { key = "firefin", kind = "fish", name = "Firefin Snapper School", icon = "Fish\\\\x", skill = 0 },
}
T.points = {
    copper_vein = {
        [1412]={0.304,0.216,0.317,0.256},
    },
    firefin = {
        [1413]={0.5,0.5},
    },
}`;
	const t = IM.parse(text);
	assert.deepEqual(t.kinds, { 'Copper Vein': { line: 186, skill: 1 }, 'Firefin Snapper School': { line: 356, skill: 1 } });
	assert.deepEqual(t.maps, { 1412: { 'Copper Vein': [[30.4, 21.6], [31.7, 25.6]] }, 1413: { 'Firefin Snapper School': [[50, 50]] } });
	assert.match(IM.render(t), /"1412": \{\n\t\t\t"Copper Vein": "30.4,21.6 31.7,25.6"/);
});

test('a kind the world database lacks in a zone takes its objects.json spawns once three players gathered it there: Teldrassil\'s Amber', () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	const project = makeProjector({ era: { 1438: { c: 1, left: 0, right: -1000, top: 0, bottom: -1000 } } });
	const objects = {
		1: { id: 1, name: 'Chunk of Amber', spawns: { 1438: { f: 'e', pts: [[20, 20]], more: [[40, 40]] } } },
		2: { id: 2, name: 'Large Chunk of Amber', spawns: { 1438: { f: 'e', pts: [[40, 40]] } } },
		3: { id: 3, name: 'Peacebloom', spawns: { 1438: { f: 'e', pts: [[60, 60]] } } },
	};
	const maps = { 1438: { kinds: { Peacebloom: { respawn: 300, pts: '60,60,1' } } } };
	const rec = (name, person) => ({ kind: 'mine', name, map: 1438, person, items: {} });
	const records = [rec('Chunk of Amber', 'a'), rec('Chunk of Amber', 'b'), rec('Chunk of Amber', 'c'), rec('Large Chunk of Amber', 'a'), rec('Large Chunk of Amber', 'b')];
	const out = N.fill(maps, records, objects, project, { era: { 1438: {} } });
	assert.deepEqual(Object.keys(out[1438].kinds), ['Chunk of Amber', 'Peacebloom'], 'two gatherers are not enough for the Large Chunk');
	// 40,40 carries two kinds: half a node of each.
	assert.deepEqual(out[1438].kinds['Chunk of Amber'], { src: 'objects', pts: '20,20,1 40,40,0.5' });
	assert.deepEqual(out[1438].kinds.Peacebloom, { respawn: 300, pts: '60,60,1' }, 'a kind the database has keeps its spawns');
});

test('what a node gives: a vein\'s loot windows in one session at one spot are one node', () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	const os = require('node:os');
	const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'gather-'));
	try {
		const project = makeProjector({ era: {}, forever: { 1: { c: 0, left: 0, right: -1000, top: 0, bottom: -1000 } } });
		const events = [];
		for (let i = 0; i < N.MIN_NODES; i++) {
			const t = i * 600;
			// Two windows at one vein (ore, then ore and stone), then a herb.
			events.push({ t, e: 'drop', object: 10, gather: 'mine', map: 1, x: 10 + i, y: 10, items: [{ item: 2771, count: 1 }] });
			events.push({ t: t + 5, e: 'drop', object: 10, gather: 'mine', map: 1, x: 10 + i, y: 10.2, items: [{ item: 2771, count: 1 }, { item: 2836, count: 1 }] });
			events.push({ t: t + 60, e: 'drop', object: 20, gather: 'herb', map: 1, x: 50, y: 50, items: [{ item: 785, count: 2 }] });
			events.push({ t: t + 90, e: 'drop', npc: 30, gather: 'skin', map: 1, x: 50, y: 50, items: [{ item: 2318, count: 1 }] });
		}
		fs.writeFileSync(path.join(dir, '20261101T000000Z-c1-i1-h1.json'), JSON.stringify({ contributor: 'c1', events }));
		const objects = { 10: { name: 'Tin Vein' }, 20: { name: 'Mageroyal' } };
		const npcs = { 30: { level: 12 } };
		const records = N.readGathers(dir, objects, npcs, project);
		const yields = N.perNode(records.filter((r) => r.kind !== 'skin'));
		assert.deepEqual(yields['Tin Vein'], { nodes: N.MIN_NODES, people: 1, items: { 2771: 2, 2836: 1 } });
		assert.deepEqual(yields.Mageroyal.items, { 785: 2 });
		assert.deepEqual(N.perNode(records.filter((r) => r.kind === 'skin'))['12'].items, { 2318: 1 });
	} finally {
		fs.rmSync(dir, { recursive: true, force: true });
	}
});

test('pool odds: a member holds its share of the pool\'s slots, scaled by how often its parent pool picks it', () => {
	const A = require('../tools/lib/professions/gathering/abundance');
	const odds = A.poolOdds(
		[{ entry: 10, max_limit: 1 }, { entry: 20, max_limit: 2 }, { entry: 30, max_limit: 1 }],
		[
			// Master pool 10 picks one of its two child pools.
			{ type: 2, spawnId: 20, poolSpawnId: 10, chance: 0 },
			{ type: 2, spawnId: 30, poolSpawnId: 10, chance: 0 },
			// Pool 20 keeps 2 of its 4 spawns up; pool 30 picks spawn 5 at 80%, 6 at 20%.
			...[1, 2, 3, 4].map((g) => ({ type: 1, spawnId: g, poolSpawnId: 20, chance: 0 })),
			{ type: 1, spawnId: 5, poolSpawnId: 30, chance: 80 },
			{ type: 1, spawnId: 6, poolSpawnId: 30, chance: 20 },
		],
	);
	assert.equal(odds(1), 0.25);
	assert.equal(odds(5), 0.4);
	assert.ok(Math.abs(odds(6) - 0.1) < 1e-9);
	assert.equal(odds(99), 1, 'a spawn in no pool is always up');
});

test('each gathering spec teaches its own camping recipe and sells its own bag', () => {
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const by = Object.fromEntries(SPECS.map((s) => [s.file, s]));
	assert.equal(by.mining.camp, 1230161);
	assert.equal(by.herbalism.camp, 1229705);
	assert.equal(by.skinning.camp, 1229517);
	assert.match(by.herbalism.learnTip, /Herb Pouch/);
	assert.match(by.herbalism.learnTip, /Camping 101: Herbalism/);
	assert.doesNotMatch(by.herbalism.learnTip, /Skinning/);
	assert.match(by.skinning.learnTip, /Skinning Satchel/);
});

test('Skyborne play on both sides: an `only` with them names the side', () => {
	const { raceCondition } = require('../tools/lib/professions/gathering/groups');
	assert.equal(raceCondition(['Human', 'Skyborne'], ['Alliance']), 'Human,Skyborne,Alliance');
	assert.equal(raceCondition(['Skyborne', 'Skyborne'], ['Alliance', 'Horde']), 'Skyborne');
	assert.equal(raceCondition(['Orc', 'Troll'], ['Horde']), 'Orc,Troll');
});

test('an ingredient held in a container (clam meat in clams) is farmed as the container when its droppers weigh more', () => {
	const { dropSpot } = require('../tools/lib/professions/gathering/secondary');
	const project = makeProjector({ era: { 1: { c: 0, left: 0, right: -1000, top: 0, bottom: -1000 } } });
	const spawns = (x) => ({ 1: { f: 'e', pts: [[x, 10], [x + 1, 10], [x + 2, 10]] } });
	const items = {
		5503: { id: 5503, name: 'Clam Meat', drops: { npc: { 10: 5 } }, containers: [5523] },
		5523: { id: 5523, name: 'Small Barnacled Clam', drops: { npc: { 11: 40 } } },
	};
	const npcs = { 10: { id: 10, name: 'Crab', faction: null, spawns: spawns(10) }, 11: { id: 11, name: 'Murloc', faction: null, spawns: spawns(50) } };
	const ctx = { project, data: { item: (id) => items[id], npc: (id) => npcs[id], zone: () => ({ name: 'Test' }) } };
	const d = dropSpot(ctx, 5503, 1);
	assert.equal(d.via, 5523);
	assert.deepEqual(d.mobs, ['Murloc (40%)']);
});

test('a recipe is limited stock only when a faction has no unlimited vendor for it', () => {
	const { learnNote } = require('../tools/lib/professions/gathering/secondary');
	const ctx = { data: { item: (id) => ({ name: `Recipe ${id}` }) } };
	const recipe = { recipeItem: 1, cost: 5000 };
	const P = { skill: 'Cooking', materials: { 1: { buy: 5000, vendors: { Alliance: [10], Horde: [] }, limitedVendors: { Alliance: [12], Horde: [12] } } } };
	// Roast Raptor: plenty of unlimited sellers beside one limited one.
	assert.doesNotMatch(learnNote(ctx, P, recipe, { learn: 'vendor', who: { faction: 'Alliance' } }), /limited stock/);
	// A side whose only seller is limited.
	assert.match(learnNote(ctx, P, recipe, { learn: 'vendor', who: { faction: 'Horde' } }), /limited stock/);
	assert.match(learnNote(ctx, P, recipe, { learn: 'vendor', who: {} }), /limited stock/);
});

test('generated profession guides are up to date and compile', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { buildAll } = require('../tools/lib/professions/gathering/build');
	const { context, OUT_DIR } = require('../tools/lib/professions/gathering/common');
	const { compileSources } = require('../tools/lib/dsl/project');
	const { format } = require('../tools/lib/dsl/diag');
	const ctx = context(DATA);
	const files = buildAll(ctx);
	assert.deepEqual(Object.keys(files).sort(), [
		'cooking.guide',
		'first-aid.guide',
		'fishing-cooking.guide',
		'fishing.guide',
		'herbalism-alchemy.guide',
		'herbalism-mining.guide',
		'herbalism.guide',
		'lockpicking.guide',
		'mining-blacksmithing.guide',
		'mining-engineering.guide',
		'mining.guide',
		'skinning-leatherworking.guide',
		'skinning.guide',
		'tailoring-enchanting.guide',
	]);
	const stale = Object.entries(files)
		.filter(([name, text]) => !fs.existsSync(path.join(OUT_DIR, name)) || fs.readFileSync(path.join(OUT_DIR, name), 'utf8') !== text)
		.map(([name]) => name);
	assert.deepEqual(stale, [], 'run node tools/polestar.js profession gathering build');
	const sources = Object.entries(files).map(([name, text]) => ({ file: `guides/forever/professions/${name}`, source: `forever/professions/${name}`, text }));
	const { diag, guides } = compileSources(sources, ctx.data);
	assert.deepEqual(diag.errors.map(format), []);
	// Every pair names both its professions, gathering first, so the guide window shows both skills (Fishing + Cooking
	// once had no `skills` and no `kind`: a single Fishing meter over a Cooking recipe card).
	const lines = Object.fromEntries(guides.map((g) => [g.id, [g.kind, g.skillLines]]));
	for (const [file, skillLines] of [
		['fishing-cooking', [356, 185]],
		['skinning-leatherworking', [393, 165]],
		['mining-blacksmithing', [186, 164]],
		// Herbalism + Mining: Herbalism first, as its title (its sections, its glyph on the tab).
		['herbalism-mining', [182, 186]],
	]) {
		assert.deepEqual(lines[`forever/professions/${file}`], ['profession', skillLines], file);
	}
});

test("the Fishing guide names each band's cooking recipes with their sellers, buys one only by the water, and says what Darkshore Grouper and Oily Blackmouth are for (#1883)", { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context, money } = require('../tools/lib/professions/gathering/common');
	const fishing = require('../tools/lib/professions/gathering/fishing');
	const ctx = context(DATA);
	const text = fishing.render(ctx);
	const cook = ctx.data.professionNamed('Cooking');
	const recipes = [6325, 6326, 6328, 6368, 6330, 6369];
	for (const item of recipes) {
		const m = cook.materials[item];
		assert.ok(text.includes(`${m.name} for the `), `${m.name} is named`);
		assert.ok(text.includes(`, ${money(m.buy)}: `), `${m.name}'s price, ${money(m.buy)}`);
	}
	// A recipe is bought only where a seller of it stands by a band's water: an optional goal on that fishing step.
	let buys = 0;
	for (const s of text.split('\nstep ').slice(1)) {
		for (const [, item, npc, optional] of s.matchAll(/\n {2}buy (\d+) x1 npc (\d+)( optional)?/g)) {
			if (!recipes.includes(Number(item))) continue;
			buys++;
			const title = s.split('\n')[0];
			assert.ok(optional, `${title}: the recipe is an optional buy`);
			assert.ok(title.startsWith('Fishing: '), `${title}: a band's fishing step`);
			const v = cook.materials[item].vendors;
			assert.ok([...(v.Alliance || []), ...(v.Horde || [])].includes(Number(npc)), `${title}: ${npc} sells ${item}`);
		}
	}
	assert.ok(buys > 0, 'some band fishes beside a recipe seller');
	assert.match(text, /Darkshore Grouper bites only here: eat it as it is\. Gubber Blump \(Darkshore\) takes 6 for The Family and the Fishing Pole, which gives the Blump Family Fishing Pole\./);
	assert.match(text, /Oily Blackmouth from the schools here is no food: alchemists make Blackmouth Oil from it \(Alchemy 80\); keep it to sell or trade\./);
});

// Hotline (#3759): the Undead's "Hillsbrad coast" pin lay on the lake south of Tarren Mill, the pool cluster nearest the
// flight master. A coast spot takes its pools from the sea's schools; Sagefish Schools are lake and river water.
test('the Fishing guide\'s coast spots lie by sea pools, never a lake\'s Sagefish Schools (#3759)', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const fishing = require('../tools/lib/professions/gathering/fishing');
	const ctx = context(DATA);
	const text = fishing.render(ctx);
	const coasts = [];
	for (const s of text.split('\nstep ').slice(1)) {
		const zone = (s.match(/\n {2}zone (.+)/) || [])[1];
		for (const [, x, y, label] of s.matchAll(/\n {2}goto ([\d.]+),([\d.]+) "([^"]* coast)"/g)) coasts.push({ zone, x: Number(x), y: Number(y), label });
	}
	const hillsbrad = coasts.find((c) => c.label === 'Hillsbrad coast');
	assert.ok(hillsbrad, 'the Hillsbrad coast spot is in the guide');
	const zoneId = { 'Hillsbrad Foothills': 1424, Westfall: 1436, Darkshore: 1439, Wetlands: 1437, 'Stranglethorn Vale': 1434 };
	for (const c of coasts) {
		const map = zoneId[c.zone];
		if (!map) continue;
		let nearest = null;
		for (const o of Object.values(ctx.data.objects)) {
			if (!o.roles || !o.roles.includes('fishing')) continue;
			const s = o.spawns && o.spawns[String(map)];
			for (const [x, y] of (s && s.pts) || []) {
				const d = Math.hypot(x - c.x, y - c.y);
				if (!nearest || d < nearest.d) nearest = { d, name: o.name };
			}
		}
		assert.ok(nearest, `${c.label}: pools on the map`);
		assert.doesNotMatch(nearest.name, /Sagefish School/, `${c.label} (${c.x},${c.y}) lies by ${nearest.name}`);
	}
});

// Every farming loop of every profession guide (`loop <zone> lvl <n> … at …`: Fishing's rounds of stands) names
// the least character level safe along its whole walk (`lvl`; loop.js roundLevel: no creature that can reach it
// more than a level above the player, no elite by it; the engine takes no loop above the player) and never passes a
// town of the other faction, for every faction it is for. Catches a hand edit or a generator change that sends a
// player at creatures 2+ levels above them.
test('every farming loop names the least level safe along its walk and keeps clear of elites and the other faction\'s towns', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context, zoneName } = require('../tools/lib/professions/gathering/common');
	const { roundLevel } = require('../tools/lib/professions/gathering/loop');
	const ctx = context(DATA);
	const byName = {};
	for (const id of Object.keys(ctx.data.zones || {})) byName[zoneName(ctx, Number(id))] = Number(id);
	for (const id of Object.keys(T.ZONES)) byName[zoneName(ctx, Number(id))] = Number(id);
	const bad = [];
	let loops = 0;
	const dir = path.join(ROOT, 'guides', 'forever', 'professions');
	for (const file of fs.readdirSync(dir).filter((f) => f.endsWith('.guide'))) {
		for (const line of fs.readFileSync(path.join(dir, file), 'utf8').split('\n')) {
			const m = line.match(/^ {2}loop (.+?) lvl (\d+) (.*?) r \d+ at (.+)$/);
			if (!m) continue;
			loops++;
			const zone = byName[m[1]];
			assert.ok(zone, `${file}: unknown zone in ${line}`);
			const live = /(^| )live( |$)/.test(m[3]);
			const only = (m[3].match(/ only (\S+)/) || [])[1] || '';
			const stops = m[4].split(' ').map((p) => ({ pt: ctx.project.point(zone, ...p.split(',').map(Number), live ? 'l' : 'e') }));
			const sides = (only.match(/\b(Alliance|Horde)\b/g) || []).filter((s, i, a) => a.indexOf(s) === i);
			for (const f of sides.length ? sides : ['Alliance', 'Horde']) {
				const need = roundLevel(ctx, zone, stops, f);
				if (need === null || need > Number(m[2])) bad.push(`${file} ${m[1]} (${f}): lvl ${m[2]}, the walk ${need === null ? 'passes an elite or a town of the other faction' : `asks ${need}`}`);
			}
		}
	}
	assert.ok(loops > 80, `${loops} loops`);
	assert.deepEqual(bad, []);
});

// Every gathering area of every profession guide (`area <zone> "<name>" lvl <n> … at …`) holds no node by an
// elite or a town of the other faction, and most of its nodes (areas.js levelShare) are safe at its `lvl`
// (loop.js pointLevels), for every faction it is for: the engine offers no area above the player. Its nodes: the
// spawns its markers show inside its outline: those of the kinds it names (`nodes`, gathering-nodes.json), or of
// every creature of the names of the beasts it names (`beasts`, Skinning: spawns.js beastsOf); an area naming
// neither (a water with no pools) is checked at its outline's corners drawn halfway to its middle. With the walking
// grid on disk (areas.js zoneAt), no ground inside an outline is another zone's (areas.js samples).
test('every gathering area names a level its nodes are safe at and holds none by an elite or the other faction\'s town', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context, zoneName } = require('../tools/lib/professions/gathering/common');
	const { pointLevels } = require('../tools/lib/professions/gathering/loop');
	const { DEFAULTS, samples, zoneAt, homeOf } = require('../tools/lib/professions/gathering/areas');
	const { GRID_DIR } = require('../tools/lib/nav/router');
	const N = require('../tools/lib/professions/gathering/nodes');
	const { beastsOf } = require('../tools/lib/professions/gathering/spawns');
	const ctx = context(DATA);
	const zoneOf = fs.existsSync(path.join(GRID_DIR, 'index.json')) ? zoneAt(ctx) : null;
	const beasts = beastsOf(ctx);
	const table = N.load();
	const byName = {};
	for (const id of Object.keys(ctx.data.zones || {})) byName[zoneName(ctx, Number(id))] = Number(id);
	for (const id of Object.keys(T.ZONES)) byName[zoneName(ctx, Number(id))] = Number(id);
	const inside = (poly, x, y) => {
		let c = false;
		for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
			const [ax, ay] = poly[i];
			const [bx, by] = poly[j];
			if (ay > y !== by > y && x < ((bx - ax) * (y - ay)) / (by - ay) + ax) c = !c;
		}
		return c;
	};
	const bad = [];
	let areas = 0;
	const dir = path.join(ROOT, 'guides', 'forever', 'professions');
	for (const file of fs.readdirSync(dir).filter((f) => f.endsWith('.guide'))) {
		for (const line of fs.readFileSync(path.join(dir, file), 'utf8').split('\n')) {
			const m = line.match(/^ {2}area (.+?) "([^"]+)"(.*?) lvl (\d+) (.*?) at (.+)$/);
			if (!m) continue;
			areas++;
			const zone = byName[m[1]];
			assert.ok(zone, `${file}: unknown zone in ${line}`);
			const live = / live /.test(` ${m[5]} `);
			const only = (m[5].match(/ ?only (\S+)/) || [])[1] || '';
			const kinds = ((m[5].match(/ ?nodes "([^"]+)"/) || [])[1] || '').split(',').filter(Boolean);
			const named = new Set(((m[5].match(/ ?beasts (\S+)/) || [])[1] || '').split(',').filter(Boolean).map((b) => ctx.data.npcs[b.split(':')[0]].name));
			const poly = m[6].split(' ').map((p) => p.split(',').map(Number));
			const pts = [];
			const z = table.maps[zone];
			for (const k of kinds) {
				const spawns = z && z.kinds[k] ? z.kinds[k].pts.split(' ').map((s) => s.split(',').map(Number)) : [];
				for (const [x, y] of spawns) {
					const pt = ctx.project.point(zone, x, y, z.f || 'e');
					const own = live ? [x, y] : [pt.x, pt.y];
					if (inside(poly, own[0], own[1])) pts.push({ pt });
				}
			}
			for (const b of beasts) {
				if (!named.has(b.name)) continue;
				for (const s of b.maps) if (s.map === zone) for (const [x, y] of s.pts) if (inside(poly, x, y)) pts.push({ pt: ctx.project.point(zone, x, y, s.f) });
			}
			if (!kinds.length && !named.size) {
				const mx = poly.reduce((s, p) => s + p[0], 0) / poly.length;
				const my = poly.reduce((s, p) => s + p[1], 0) / poly.length;
				for (const [x, y] of poly) pts.push({ pt: ctx.project.point(zone, (x + mx) / 2, (y + my) / 2, live ? 'l' : 'e') });
			}
			if (!pts.length) {
				bad.push(`${file} ${m[1]} "${m[2]}": none of its nodes (${kinds.join(', ') || [...named].join(', ')}) inside its outline`);
				continue;
			}
			if (zoneOf) {
				const foreign = samples(poly.map(([x, y]) => ctx.project.point(zone, x, y, live ? 'l' : 'e'))).filter((p) => {
					const z = zoneOf(p.pt);
					return z !== 0 && !homeOf(zone).has(z);
				});
				if (foreign.length) bad.push(`${file} ${m[1]} "${m[2]}" lvl ${m[4]}: its outline covers ${foreign.length} samples of another zone's ground`);
			}
			const sides = (only.match(/\b(Alliance|Horde)\b/g) || []).filter((s, i, a) => a.indexOf(s) === i);
			for (const f of sides.length ? sides : ['Alliance', 'Horde']) {
				const lv = pointLevels(ctx, zone, pts, f);
				const over = lv.filter((l) => l === null || l > Number(m[4])).length;
				if (lv.includes(null) || over > pts.length * (1 - DEFAULTS.levelShare) + 1) bad.push(`${file} ${m[1]} "${m[2]}" (${f}): lvl ${m[4]}, nodes ${lv.join(',')}`);
			}
		}
	}
	assert.ok(areas > 200, `${areas} areas`);
	assert.deepEqual(bad, []);
});

// Every starting area has its own area a new character may roam (lvl 5 or less) in the first band of Mining,
// Herbalism and Skinning, where its nodes or beasts are: a level 3 Tauren gets Red Cloud Mesa, never an area
// asking level 7 or 8 (Fitz's fresh Tauren, 0.4.4).
test('every starting area has a starter area of level 5 or less in the first band of each gathering profession', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const { plan, STARTER_LEVEL } = require('../tools/lib/professions/gathering/build');
	const { RACE_GROUPS } = require('../tools/lib/professions/gathering/groups');
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const ctx = context(DATA);
	const missing = [];
	for (const file of ['mining', 'herbalism', 'skinning']) {
		const prof = SPECS.find((p) => p.file === file);
		const first = plan(ctx, prof).filter((e) => e.kind === 'band' && e.band.scope === 'start');
		for (const side of ['Alliance', 'Horde']) {
			for (const g of RACE_GROUPS[side]) {
				const has = first.some((e) => e.areas.some((l) => l.starter && l.zone === g.start[0] && l.factions.includes(side) && l.area.level <= STARTER_LEVEL));
				if (!has) missing.push(`${prof.skill} ${g.key} (${side})`);
			}
		}
		const tauren = first[0].areas.filter((l) => l.zone === 1412 && l.factions.includes('Horde'));
		assert.ok(tauren.some((l) => l.starter && l.area.level <= 3), `${prof.skill}: Mulgore areas ${tauren.map((l) => `${l.area.name} ${l.area.level}`).join(', ')}`);
	}
	assert.deepEqual(missing, []);
});

// Mulgore's copper (about 29 nodes up at once safe by level 3) and Durotar's (about 27) are several areas for a low
// level, not one small patch; a level 26 in Durotar has areas there beyond the Valley of Trials.
test('Mulgore and Durotar offer several copper areas: Red Cloud Mesa round Camp Narache for a new Tauren, more than the Valley in Durotar', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const { plan } = require('../tools/lib/professions/gathering/build');
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const ctx = context(DATA);
	const first = plan(ctx, SPECS.find((p) => p.file === 'mining')).find((e) => e.kind === 'band' && e.band.scope === 'start');
	const of = (zone) => first.areas.filter((l) => l.zone === zone && l.factions.includes('Horde'));
	const mulgore = of(1412).filter((l) => l.area.level <= 3);
	assert.ok(mulgore.length >= 2, `Mulgore at 3: ${mulgore.map((l) => l.area.name)}`);
	// A zone's nodes up at once are the server's pool: the merged spawn sources add points but keep that number
	// (nodes.js), so it spreads over Mulgore's 253 known Copper Vein spawns. The level-3 areas hold about 14 up
	// together: more than one small cluster.
	assert.ok(mulgore.reduce((s, l) => s + l.area.up, 0) >= 9, 'more than one small cluster');
	// The veins line Red Cloud Mesa's rim round Camp Narache, and Brambleblade Ravine east of it. The area holding the
	// camp (a new Tauren is in it from the start) is Red Cloud Mesa, by the subzone most of its veins are in: it grew
	// from a small patch in Brambleblade Ravine and once kept that name, two areas of one name, the camp's left out.
	const world = (map, q, f) => ctx.project.point(map, q.x, q.y, f);
	const camp = ctx.project.point(1412, 44.5, 77, 'l');
	const holds = (a) => {
		const poly = a.poly.map((q) => world(1412, q, a.live ? 'l' : 'e'));
		let c = false;
		for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
			const p = poly[i];
			const r = poly[j];
			if (p.wy > camp.wy !== r.wy > camp.wy && camp.wx < ((r.wx - p.wx) * (camp.wy - p.wy)) / (r.wy - p.wy) + p.wx) c = !c;
		}
		return c;
	};
	const home = mulgore.filter((l) => l.starter && holds(l.area));
	assert.deepEqual(home.map((l) => [l.area.name, l.area.level]), [['Red Cloud Mesa', 2]], `Mulgore's starter areas: ${mulgore.map((l) => `${l.area.name} ${l.area.level}`)}`);
	const ravine = mulgore.find((l) => l.area.name === 'Brambleblade Ravine');
	assert.ok(ravine && !holds(ravine.area) && -ravine.area.centre.wy > -home[0].area.centre.wy + 200, 'Brambleblade Ravine is the area east of the camp');
	const durotar = of(1411).filter((l) => !l.starter);
	assert.ok(durotar.length >= 2, `Durotar beyond the Valley: ${durotar.map((l) => l.area.name)}`);
});

// The engine offers `starter` areas to low levels only (a level 26 in Durotar was sent round the Valley of
// Trials): every area in a starting zone that asks level 5 or less carries it; the first band also offers each
// race's next zone (the Barrens for the Kalimdor Horde) for a character past the starting area; Zephras Isle's areas
// are the Skyborne's (nobody else reaches the island). The guides' area lines say so.
test('starter areas are marked, the first band offers the next zones, Zephras Isle\'s areas are the Skyborne\'s', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const { plan, STARTER_LEVEL } = require('../tools/lib/professions/gathering/build');
	const { RACE_GROUPS } = require('../tools/lib/professions/gathering/groups');
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const ctx = context(DATA);
	const starts = new Set(Object.values(RACE_GROUPS).flatMap((gs) => gs.map((g) => g.start[0])));
	const prof = SPECS.find((p) => p.file === 'mining');
	const first = plan(ctx, prof).filter((e) => e.kind === 'band' && e.band.scope === 'start');
	for (const e of first) {
		for (const l of e.areas) assert.equal(!!l.starter, starts.has(l.zone) && l.area.level <= STARTER_LEVEL, `${e.from}-${e.to} map ${l.zone} lvl ${l.area.level}`);
		assert.ok(e.areas.some((l) => l.zone === 1413 && l.factions.includes('Horde') && !l.starter), `${e.from}-${e.to}: a Barrens area for the Horde`);
	}
	const text = fs.readFileSync(path.join(ROOT, 'guides', 'forever', 'professions', 'mining.guide'), 'utf8');
	for (const line of text.split('\n').filter((l) => /^ {2}area Zephras Isle /.test(l))) assert.match(line, / only Skyborne(,Alliance|,Horde)? /, line);
	assert.match(text, /\n {2}area Mulgore "Red Cloud Mesa" lvl \d .*? starter respawn \d+ /);
});

test('the gathering areas as data for the crafting guides: one entry per area and item it gives', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { gatherAreas } = require('../tools/lib/professions/gathering/build');
	const { context } = require('../tools/lib/professions/gathering/common');
	const areas = gatherAreas(context(DATA));
	for (const l of areas) assert.deepEqual(Object.keys(l), ['item', 'kind', 'skill', 'factions', 'picked', 'rec']);
	// Every area of a range's zones, not only the gathering step's: the Horde's Tin in the Barrens' Dry Hills, which
	// the skill ranks below the zone's copper areas.
	assert.ok(areas.some((l) => !l.picked) && areas.some((l) => l.picked));
	assert.ok(areas.some((l) => l.item === 2771 && l.rec.name === 'The Dry Hills' && l.factions.includes('Horde')), 'Tin in the Dry Hills');
	assert.deepEqual([...new Set(areas.map((l) => l.kind))].sort(), ['herb', 'hide', 'ore']);
	// Briarthorn (2450) comes from areas that start at 70 or later (#2892).
	const briar = areas.filter((l) => l.item === 2450);
	assert.ok(briar.length > 0 && briar.every((l) => l.skill[0] >= 70), JSON.stringify(briar.map((l) => l.skill)));
	for (const l of areas) assert.ok(l.rec.poly.length >= 3 && l.rec.value > 0 && l.rec.lap > 0 && l.rec.lvl >= 1 && l.rec.per === 'yield', JSON.stringify(l.rec.name));
});
