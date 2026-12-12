'use strict';
// Compiled spot-safety regressions for restricted safe loops across 1-60 leveling guides:
// ensures every loop-restricted objective emits only its verified safe loop points (with no
// lingering elite/over-level auto or alt spots), that every loop pin sits near its actual
// target spawns (pts + more), and that forge/seed mirrors stay byte-identical.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { compileSources } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { Geo } = require('../tools/lib/planner/geo');

const ROOT = path.join(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const hasData = fs.existsSync(path.join(DATA, 'npcs.json')) && fs.existsSync(path.join(DATA, 'quests.json'));
const quests = hasData ? JSON.parse(fs.readFileSync(path.join(DATA, 'quests.json'), 'utf8')) : null;
// CI's public data predates Forever's custom quests and release spawn coordinates: run these on release data only
// (like tests/experimental-shendralas.test.js), while keeping the seed-parity check active everywhere.
const hasReleaseData = hasData && Boolean(quests[86784] && quests[95121] && quests[95988] && quests[98072]);
const data = hasReleaseData ? loadData(DATA) : null;
const npcs = hasReleaseData ? JSON.parse(fs.readFileSync(path.join(DATA, 'npcs.json'), 'utf8')) : null;
const objs = hasReleaseData ? JSON.parse(fs.readFileSync(path.join(DATA, 'objects.json'), 'utf8')) : null;
const items = hasReleaseData ? JSON.parse(fs.readFileSync(path.join(DATA, 'items.json'), 'utf8')) : null;
const geo = hasReleaseData
	? new Geo(
		JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8')),
		JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8')),
	)
	: null;

function toW(map, x, y, f = 'l') {
	const w = geo.toWorld(map, x, y, f === 'e' ? 'e' : 'l');
	return w ? { c: w.c, x: w.wx ?? w[0], y: w.wy ?? w[1] } : null;
}

function compileGuide(rel) {
	const file = path.join(ROOT, 'guides', rel);
	const res = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], data);
	const errs = (res.diagnostics || []).filter((d) => d.severity === 'error');
	assert.equal(errs.length, 0, `${rel}: unexpected compile errors: ${errs.map((e) => e.message).join('; ')}`);
	return res.guides[0];
}

function goalsOf(guide, pred) {
	const out = [];
	for (let si = 0; si < guide.steps.length; si++) {
		const step = guide.steps[si];
		for (const goal of step.goals) {
			if (pred(goal, step, si)) out.push({ step, goal, si });
		}
	}
	return out;
}

function assertOnlySpots(goal, expectedPts, label) {
	const actual = (goal.spots || []).map((s) => [s.x, s.y, !!s.alt]);
	assert.deepEqual(
		actual,
		expectedPts.map(([x, y]) => [x, y, false]),
		`${label}: compiled spots must match only the verified safe loop points`,
	);
}

// Verify every compiled spot on `goal` lies within `maxYd` of an actual target spawn (pts + more).
function assertNearSource(goal, { npcIds = [], objIds = [], itemId = null, maxYd = 40 }, label) {
	const nids = [...npcIds];
	const oids = [...objIds];
	if (itemId != null && items[itemId]?.drops) {
		for (const id of Object.keys(items[itemId].drops.npc || {})) nids.push(Number(id));
		for (const id of Object.keys(items[itemId].drops.object || {})) oids.push(Number(id));
	}
	const spawns = [];
	for (const id of nids) {
		const sp = npcs[id]?.spawns?.[goal.map];
		if (!sp) continue;
		for (const [x, y] of [...(sp.pts || []), ...(sp.more || [])]) {
			const w = toW(goal.map, x, y, sp.f || 'l');
			if (w) spawns.push(w);
		}
	}
	for (const id of oids) {
		const sp = objs[id]?.spawns?.[goal.map];
		if (!sp) continue;
		for (const [x, y] of [...(sp.pts || []), ...(sp.more || [])]) {
			const w = toW(goal.map, x, y, sp.f || 'l');
			if (w) spawns.push(w);
		}
	}
	assert.ok(spawns.length > 0, `${label}: target has known spawns on map ${goal.map}`);
	for (const sp of goal.spots || []) {
		const pw = toW(goal.map, sp.x, sp.y, goal.f || 'l');
		assert.ok(pw, `${label}: spot ${sp.x},${sp.y} converts to world`);
		let dmin = Infinity;
		for (const sw of spawns) if (sw.c === pw.c) dmin = Math.min(dmin, Math.hypot(sw.x - pw.x, sw.y - pw.y));
		assert.ok(dmin <= maxYd, `${label}: spot ${sp.x},${sp.y} is ${dmin.toFixed(1)} yd from nearest target spawn (cap ${maxYd} yd)`);
	}
}

test('Horde 86784.1 Dry Branches stays on Brill west-side loop with no Harvest Golem spot', { skip: !hasReleaseData && 'release data only: Forever-new quests absent from public data' }, () => {
	const g = compileGuide('forever/horde/undead/01-tirisfal-glades.guide');
	const hits = goalsOf(g, (gl) => gl.t === 'collect' && gl.quest === 86784 && gl.oi === 1);
	assert.equal(hits.length, 1);
	assert.equal(hits[0].goal.f, 'e');
	assertOnlySpots(hits[0].goal, [
		[57.31, 52.28], [57.66, 51.18], [56.53, 50.61],
		[56.2, 50.61], [55.66, 50.76], [55.31, 50.94],
	], 'Horde 86784.1');
	assertNearSource(hits[0].goal, { itemId: 279991, maxYd: 10 }, 'Horde 86784.1');
});

test('Riverglades crawlers (95121.2), Shore Crawlers (95988.1), murlocs (95118/95121.1), Trapclaw (95254.1), lions (96109.1), and crawfish (94842.1) stay on safe loops near real targets', { skip: !hasReleaseData && 'release data only: Forever-new quests absent from public data' }, () => {
	const swCrawlerPts = [[75.6, 62.2], [73.4, 61], [71.3, 64.9], [71.5, 67.3], [70.2, 69.65]];
	const swMurlocPts = [[75, 62.1], [72.8, 61.2], [71.8, 62.8], [70.55, 66.6], [73.8, 75.1]];
	const trapclawPts = [[83.72, 53.18], [85.28, 50.95], [86.32, 48.69], [84.55, 48.14]];
	const shoreCrawlerPts = [[84.44, 50.33], [84.45, 49.32], [85.5, 47.89], [86.31, 47.27]];
	const entrailsPts = [[72.4, 39.91], [72.7, 40.5], [73, 40.45], [73, 41]];

	for (const rel of ['forever/horde/40-50/01b-riverglades.guide', 'forever/alliance/40-50/01b-riverglades.guide']) {
		const g = compileGuide(rel);
		const crawlers = goalsOf(g, (gl) => gl.t === 'collect' && gl.quest === 95121 && gl.oi === 2);
		assert.equal(crawlers.length, 1, `${rel}: 95121.2 present`);
		assertOnlySpots(crawlers[0].goal, swCrawlerPts, `${rel} 95121.2`);
		assertNearSource(crawlers[0].goal, { itemId: 268345, maxYd: 25 }, `${rel} 95121.2`);

		const trapclaw = goalsOf(g, (gl) => gl.t === 'collect' && gl.quest === 95254 && gl.oi === 1);
		assert.equal(trapclaw.length, 1, `${rel}: 95254.1 present`);
		assertOnlySpots(trapclaw[0].goal, trapclawPts, `${rel} 95254.1`);
		assertNearSource(trapclaw[0].goal, { npcIds: [260235], maxYd: 10 }, `${rel} 95254.1`);

		const entrails = goalsOf(g, (gl) => gl.t === 'collect' && gl.quest === 95261 && gl.oi === 1);
		assert.equal(entrails.length, 2, `${rel}: 95261.1 background + finish steps`);
		for (const e of entrails) {
			assertOnlySpots(e.goal, entrailsPts, `${rel} 95261.1 (${e.step.title})`);
			assertNearSource(e.goal, { itemId: 268632, maxYd: 20 }, `${rel} 95261.1 (${e.step.title})`);
		}

		for (const [t, q, oi, nid] of [['collect', 95121, 1, null], ['kill', 95118, 1, 256801], ['kill', 95118, 2, 255898]]) {
			const m = goalsOf(g, (gl) => gl.t === t && gl.quest === q && gl.oi === oi);
			assert.equal(m.length, 1, `${rel}: ${q}.${oi} present`);
			assertOnlySpots(m[0].goal, swMurlocPts, `${rel} ${q}.${oi}`);
			assertNearSource(m[0].goal, nid ? { npcIds: [nid], maxYd: 25 } : { itemId: 268344, maxYd: 25 }, `${rel} ${q}.${oi}`);
		}
	}

	const hg = compileGuide('forever/horde/40-50/01b-riverglades.guide');
	const lions = goalsOf(hg, (gl) => gl.t === 'collect' && gl.quest === 96109 && gl.oi === 1);
	assert.equal(lions.length, 1);
	assertOnlySpots(lions[0].goal, [[63.71, 49.94], [64.08, 51.85], [63.82, 54.1], [63.21, 56.25]], 'Horde 96109.1');
	assertNearSource(lions[0].goal, { itemId: 266888, maxYd: 10 }, 'Horde 96109.1');

	const ag = compileGuide('forever/alliance/40-50/01b-riverglades.guide');
	// Alliance 95988.1 Crawler Spittle must use dedicated east/north Shore Crawler (256807) loop after port return, before turnin 95988.
	const spittle = goalsOf(ag, (gl) => gl.t === 'collect' && gl.quest === 95988 && gl.oi === 1);
	const backPort = goalsOf(ag, (gl) => gl.t === 'turnin' && gl.quest === 95118);
	const turn95988 = goalsOf(ag, (gl) => gl.t === 'turnin' && gl.quest === 95988);
	assert.equal(spittle.length, 1, 'Alliance 95988.1 present');
	assert.ok(backPort[0].si < spittle[0].si && spittle[0].si < turn95988[0].si, 'Alliance 95988.1 runs after first port return and before 95988 turn-in');
	assertOnlySpots(spittle[0].goal, shoreCrawlerPts, 'Alliance 95988.1');
	assertNearSource(spittle[0].goal, { npcIds: [256807], maxYd: 10 }, 'Alliance 95988.1');

	// Alliance 94842.1 southern trio only (no 62.6,41.4 Kaijo outlier).
	const crawfish = goalsOf(ag, (gl) => gl.t === 'collect' && gl.quest === 94842 && gl.oi === 1);
	assert.equal(crawfish.length, 1);
	assertOnlySpots(crawfish[0].goal, [[51.1, 75.8], [48.9, 69.4], [53.7, 66.1]], 'Alliance 94842.1');
	assertNearSource(crawfish[0].goal, { itemId: 266157, maxYd: 20 }, 'Alliance 94842.1');
});

test('high-risk secondary spots in Un\'Goro, Blasted Lands, Stonetalon, STV, Searing Gorge, Hinterlands, and Wetlands stay on safe loops near real targets', { skip: !hasReleaseData && 'release data only: Forever-new quests absent from public data' }, () => {
	// Alliance 3764.1 & 4496.2 Un'Goro Soil: beside Eastern Pylon, before Lakkari Tar Pits, clear of Venomhide Ravasaurs
	const aWs = compileGuide('forever/alliance/50-60/03-winterspring.guide');
	const pylon = goalsOf(aWs, (gl) => gl.t === 'interact' && gl.quest === 4287)[0];
	const soil4496 = goalsOf(aWs, (gl) => gl.t === 'collect' && gl.quest === 4496 && gl.item === 11018)[0];
	const soil3764 = goalsOf(aWs, (gl) => gl.t === 'collect' && gl.quest === 3764)[0];
	const tar = goalsOf(aWs, (gl) => gl.t === 'collect' && gl.quest === 4504)[0];
	assert.ok(pylon.si < soil4496.si && soil4496.si < soil3764.si && soil3764.si < tar.si, 'Alliance Un\'Goro: both soil loops run beside Eastern Pylon before Tar Pits');
	assertOnlySpots(soil3764.goal, [[58.9, 48.4], [64.1, 41], [71.9, 32.4]], 'Alliance 3764.1');
	assertNearSource(soil3764.goal, { itemId: 11018, maxYd: 10 }, 'Alliance 3764.1');

	// Horde Blasted Lands: Scorpok Pincers (8393) on western flats, Snickerfang Jowls (8391) on Hyena 5985 loop, Boar Lungs (8392) with boars (no npc 5985).
	const hAz = compileGuide('forever/horde/50-60/04-azshara.guide');
	for (const q of [2581, 2583, 2585]) {
		const hit = goalsOf(hAz, (gl) => gl.t === 'collect' && gl.quest === q && gl.item === 8393);
		assert.equal(hit.length, 1, `Horde ${q} Scorpok`);
		assertOnlySpots(hit[0].goal, [[44.2, 19.8], [46.2, 22.6], [48.8, 23.8]], `Horde ${q} Scorpok`);
		assertNearSource(hit[0].goal, { itemId: 8393, maxYd: 10 }, `Horde ${q} Scorpok`);
	}
	for (const [q, oi] of [[2581, 1], [2603, 2]]) {
		const jowl = goalsOf(hAz, (gl) => gl.t === 'collect' && gl.quest === q && gl.oi === oi && gl.item === 8391);
		assert.equal(jowl.length, 1, `Horde ${q}.${oi} Jowl 8391`);
		assertOnlySpots(jowl[0].goal, [[49.1, 36.56], [51.03, 36.46]], `Horde ${q}.${oi} Jowl 8391`);
		assertNearSource(jowl[0].goal, { npcIds: [5985], maxYd: 10 }, `Horde ${q}.${oi} Jowl 8391`);
	}
	for (const [q, oi] of [[2583, 1], [2585, 3], [2581, 2]]) {
		const lung = goalsOf(hAz, (gl) => gl.t === 'collect' && gl.quest === q && gl.oi === oi && gl.item === 8392);
		assert.equal(lung.length, 1, `Horde ${q}.${oi} Boar Lung 8392`);
		assert.notEqual(lung[0].goal.npc, 5985, `Horde ${q}.${oi} Boar Lung 8392 must not target Snickerfang Hyena 5985`);
	}

	// Horde 6461.2 Deepmoss Venomspitters: clear of Besseleth (52.9,74.8)
	const hBar = compileGuide('forever/horde/02-the-barrens.guide');
	const spitter = goalsOf(hBar, (gl) => gl.t === 'kill' && gl.quest === 6461 && gl.oi === 2)[0].goal;
	assertOnlySpots(spitter, [[61.18, 57.25], [60.99, 66.39], [53.97, 61.45], [53.24, 55.43]], 'Horde 6461.2');
	assertNearSource(spitter, { npcIds: [4007], maxYd: 10 }, 'Horde 6461.2');

	// Horde 581.1 Bloodscalp Tusks, 635 Pendant of Myzrael AFTER 581, 189 Scavengers immediately after Supplies and before 605 Basilisks
	const hStv = compileGuide('forever/horde/30-40/03-stranglethorn-vale.guide');
	const tusk = goalsOf(hStv, (gl) => gl.t === 'collect' && gl.quest === 581)[0];
	const pendant = goalsOf(hStv, (gl) => gl.t === 'accept' && gl.quest === 635)[0];
	const supplies = goalsOf(hStv, (gl) => gl.t === 'accept' && gl.quest === 97328)[0];
	const ears = goalsOf(hStv, (gl) => gl.t === 'collect' && gl.quest === 189)[0];
	const shard = goalsOf(hStv, (gl) => gl.t === 'collect' && gl.quest === 605)[0];
	assert.ok(tusk.si < pendant.si, 'Horde STV: Pendant of Myzrael (635) offered after Bloodscalp hunt (581)');
	assert.ok(supplies.si < ears.si && ears.si < shard.si, 'Horde STV: Bloodscalp Scavengers (189) runs immediately after Supplies (97328) and before Basilisks (605)');
	assertOnlySpots(tusk.goal, [[25.56, 13.21], [26.31, 11.32], [29.82, 19.1]], 'Horde 581.1');
	assertNearSource(tusk.goal, { itemId: 3901, maxYd: 10 }, 'Horde 581.1');
	assertOnlySpots(shard.goal, [[23.71, 16.98], [24.52, 16.84], [25.11, 17.68], [27.09, 18.55]], 'Horde 605.1');
	assertNearSource(shard.goal, { itemId: 3918, maxYd: 10 }, 'Horde 605.1');

	// Searing Gorge: 4-point upper Cauldron rim Heavy War Golems (7723.1 + 3442.2) separate from Hearts of Flame elementals (3442.1 only) on both sides
	const rimPts = [[39.86, 44.17], [43.26, 44.02], [47.66, 39.48], [50.9, 38.71]];
	const elemPts = [[45.49, 47.81], [53.78, 47.2], [57.56, 46.7], [57.56, 45.02], [55.57, 40.62]];
	for (const rel of ['forever/alliance/40-50/06-searing-gorge.guide', 'forever/horde/40-50/05-the-hinterlands.guide']) {
		const g = compileGuide(rel);
		const golems = goalsOf(g, (gl) => gl.t === 'kill' && gl.quest === 7723);
		const oils = goalsOf(g, (gl) => gl.t === 'collect' && gl.quest === 3442 && gl.item === 10511);
		const hearts = goalsOf(g, (gl) => gl.t === 'collect' && gl.quest === 3442 && gl.item === 10509);
		assert.equal(golems.length, 1, `${rel}: single 4-point upper rim Heavy War Golem step (no unreachable floor duplicate)`);
		assert.equal(oils.length, 1, `${rel}: Golem Oil stays on the Heavy War Golem loop only (not duplicated on Blazing Elementals)`);
		assert.equal(hearts.length, 1, `${rel}: single Hearts of Flame elemental loop`);
		assertOnlySpots(golems[0].goal, rimPts, `${rel} 7723.1 rim`);
		assertOnlySpots(oils[0].goal, rimPts, `${rel} 3442.2 oil`);
		assertOnlySpots(hearts[0].goal, elemPts, `${rel} 3442.1 hearts`);
		assertNearSource(golems[0].goal, { npcIds: [5854], maxYd: 10 }, `${rel} 7723.1 rim`);
		assertNearSource(oils[0].goal, { itemId: 10511, maxYd: 10 }, `${rel} 3442.2 oil`);
		assertNearSource(hearts[0].goal, { itemId: 10509, maxYd: 10 }, `${rel} 3442.1 hearts`);
	}
	const aSg = compileGuide('forever/alliance/40-50/06-searing-gorge.guide');
	const spider = goalsOf(aSg, (gl) => gl.t === 'kill' && gl.quest === 7724)[0].goal;
	assertOnlySpots(spider, [[26.04, 69.17], [22.84, 74.89], [22.03, 77.29]], 'Alliance 7724.1');
	assertNearSource(spider, { npcIds: [5858], maxYd: 10 }, 'Alliance 7724.1');

	// Horde Hinterlands 7844: early partial at Shaol'watha (upto 15/8 so unfinished players progress cleanly) + finish at Agol'watha (both 4466 & 4467 within 20 yd)
	const hHin = compileGuide('forever/horde/40-50/05-the-hinterlands.guide');
	const scalpers = goalsOf(hHin, (gl) => gl.t === 'kill' && gl.quest === 7844 && gl.oi === 1);
	const sooths = goalsOf(hHin, (gl) => gl.t === 'kill' && gl.quest === 7844 && gl.oi === 2);
	assert.equal(scalpers.length, 2, 'Horde 7844.1 has Shaol\'watha partial + Agol\'watha finish');
	assert.equal(sooths.length, 2, 'Horde 7844.2 has Shaol\'watha partial + Agol\'watha finish');
	assert.equal(scalpers[0].goal.upto, 15, 'Horde 7844.1 Shaol\'watha uses upto 15 so progression reaches Agol\'watha');
	assert.equal(sooths[0].goal.upto, 8, 'Horde 7844.2 Shaol\'watha uses upto 8 so progression reaches Agol\'watha');
	assert.equal(scalpers[1].goal.upto, undefined, 'Horde 7844.1 Agol\'watha finishes full objective');
	assert.equal(sooths[1].goal.upto, undefined, 'Horde 7844.2 Agol\'watha finishes full objective');
	assert.ok(scalpers[0].si < scalpers[1].si && sooths[0].si < sooths[1].si, 'Shaol\'watha partial precedes Agol\'watha finish');
	const shaolPts = [[65.69, 44.56], [66.47, 43.95], [66.52, 44.24]];
	const agolPts = [[53.67, 38.88], [53.1, 39.67], [52.79, 39.67]];
	assertOnlySpots(scalpers[0].goal, shaolPts, 'Horde 7844.1 Shaol\'watha');
	assertOnlySpots(sooths[0].goal, shaolPts, 'Horde 7844.2 Shaol\'watha');
	assertOnlySpots(scalpers[1].goal, agolPts, 'Horde 7844.1 Agol\'watha');
	assertOnlySpots(sooths[1].goal, agolPts, 'Horde 7844.2 Agol\'watha');
	for (const hit of scalpers) assertNearSource(hit.goal, { npcIds: [4466], maxYd: 20 }, `Horde 7844.1 (${hit.step.title})`);
	for (const hit of sooths) assertNearSource(hit.goal, { npcIds: [4467], maxYd: 20 }, `Horde 7844.2 (${hit.step.title})`);

	// Alliance 2880.1 Troll Tribal Necklaces: Zun'watha loop clear of Altar of Zul elites
	const aHin = compileGuide('forever/alliance/40-50/05-the-hinterlands.guide');
	const neck = goalsOf(aHin, (gl) => gl.t === 'collect' && gl.quest === 2880)[0].goal;
	assertOnlySpots(neck, [[21.75, 57.54], [22.85, 55.16], [23.69, 56.62]], 'Alliance 2880.1');
	assertNearSource(neck, { itemId: 9259, maxYd: 10 }, 'Alliance 2880.1');

	// Wetlands 98072.1 & 98283.1: tight northern loops away from Dragonmaw patrols, Nightveiled Rotheap, Balgaras, and Modr
	const whelpPts = [[61.3, 33.87], [61.99, 33.13], [62.8, 34.07], [62.04, 34.76]];
	const aWet = compileGuide('forever/alliance/06-wetlands.guide');
	const w1 = goalsOf(aWet, (gl) => gl.t === 'collect' && gl.quest === 98072)[0].goal;
	assertOnlySpots(w1, whelpPts, 'Alliance 06-wetlands 98072.1');
	assertNearSource(w1, { itemId: 279385, maxYd: 10 }, 'Alliance 06-wetlands 98072.1');

	const aHil = compileGuide('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const w2 = goalsOf(aHil, (gl) => gl.t === 'collect' && gl.quest === 98072)[0].goal;
	assertOnlySpots(w2, whelpPts, 'Alliance 30-40/01 98072.1');
	assertNearSource(w2, { itemId: 279385, maxYd: 10 }, 'Alliance 30-40/01 98072.1');
	const rot = goalsOf(aHil, (gl) => gl.t === 'collect' && gl.quest === 98283 && gl.oi === 1)[0].goal;
	assertOnlySpots(rot, [[60.89, 33.28], [60.52, 34.59], [61.39, 34.45], [65.54, 36.97]], 'Alliance 30-40/01 98283.1');
	assertNearSource(rot, { itemId: 280331, maxYd: 10 }, 'Alliance 30-40/01 98283.1');
});

test('all Batch 2 guide edits match forge/seed copies byte-for-byte', () => {
	const rels = [
		'forever/alliance/06-wetlands.guide',
		'forever/alliance/30-40/01-hillsbrad-foothills.guide',
		'forever/alliance/40-50/01-stranglethorn-vale.guide',
		'forever/alliance/40-50/01b-riverglades.guide',
		'forever/alliance/40-50/05-the-hinterlands.guide',
		'forever/alliance/40-50/06-searing-gorge.guide',
		'forever/alliance/50-60/01-burning-steppes.guide',
		'forever/alliance/50-60/03-winterspring.guide',
		'forever/alliance/50-60/04-western-plaguelands.guide',
		'forever/alliance/human/01-elwynn-forest.guide',
		'forever/horde/02-the-barrens.guide',
		'forever/horde/04-the-barrens.guide',
		'forever/horde/05-stonetalon-mountains.guide',
		'forever/horde/06-hillsbrad-foothills.guide',
		'forever/horde/30-40/01-hillsbrad-foothills.guide',
		'forever/horde/30-40/03-stranglethorn-vale.guide',
		'forever/horde/30-40/04-dustwallow-marsh.guide',
		'forever/horde/40-50/01b-riverglades.guide',
		'forever/horde/40-50/02-feralas.guide',
		'forever/horde/40-50/05-the-hinterlands.guide',
		'forever/horde/40-50/06-azshara.guide',
		'forever/horde/50-60/01-un-goro-crater.guide',
		'forever/horde/50-60/02-felwood.guide',
		'forever/horde/50-60/04-azshara.guide',
		'forever/horde/50-60/05-eastern-plaguelands.guide',
		'forever/horde/50-60/07-felwood.guide',
		'forever/horde/undead/01-tirisfal-glades.guide',
	];
	for (const rel of rels) {
		const seed = path.join(ROOT, 'forge/seed/guides', rel);
		if (!fs.existsSync(seed)) continue;
		assert.equal(fs.readFileSync(path.join(ROOT, 'guides', rel), 'utf8'), fs.readFileSync(seed, 'utf8'), `${rel} seed mismatch`);
	}
});
