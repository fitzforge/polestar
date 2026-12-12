'use strict';
// The danger-at-the-spot gate's rules and its check against the reviewed baseline (tools/lib/danger.js, #1575), on
// made-up mobs and a made-up recordings archive: no reference data needed. The gate itself runs on the release
// candidate (tools/danger-gate.js, gate 10).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const {
	flagGoal,
	flagGrind,
	compare,
	mergeFlags,
	threatTo,
	readCensus,
	censusFromSummary,
	mobTopOf,
	mobNamesOf,
	mobsChanged,
	overVerified,
	baselineEvidenceOk,
	solo,
	sweep,
	GATE_MARGIN,
	CENSUS_MIN,
	OVER_MIN_PEOPLE,
	OVER_MAX_DEATH_RATE,
	KINDS,
} = require('../tools/lib/danger');
const { evidence, indexRecordings } = require('../tools/danger-gate');

const ROOT = path.join(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const hasData = fs.existsSync(path.join(DATA, 'npcs.json')) && fs.existsSync(path.join(DATA, 'map-frames.json'));

const npcs = {
	1: { name: 'Cave Yeti', level: 30, levelMax: 31, spawns: { 1424: { pts: [[1, 1], [2, 2]] } } },
	2: { name: 'Giant Yeti', level: 33, levelMax: 34, spawns: { 1424: { pts: [[3, 3], [4, 4]] } } },
	3: { name: 'Frostmaw', level: 37, rank: 4, spawns: {} },
	4: { name: 'Halikor', level: 12, rank: 1, spawns: {} },
	5: { name: 'Syndicate Footpad', level: 32, levelMax: 33, spawns: {} },
};
const kinds = (flags) => flags.map((f) => f.kind).sort();

test('a collect whose tour reaches droppers 4+ over while ones at your level drop it too is flagged mixed (#1695)', () => {
	const goal = { t: 'collect', quest: 552, oi: 1, fromNpcs: [{ npc: 1 }, { npc: 2 }], spots: [{ x: 1, y: 1 }, { x: 3, y: 3 }] };
	assert.deepEqual(kinds(flagGoal({ goal, level: 29.4, near: [], npcs })), ['mixed']);
	// Pinned to the caverns (one target, no tour): nothing.
	assert.deepEqual(flagGoal({ goal: { ...goal, fromNpcs: [{ npc: 1 }], spots: [] }, level: 29.4, near: [], npcs }), []);
});

test('mobs over the level around a goal, an elite, a rare and a pack are flagged; a group goal is not flagged for its elite', () => {
	const goal = { t: 'use', quest: 553, oi: 3 };
	const near = [{ id: 2, count: 4, dmin: 5 }, { id: 3, count: 1, dmin: 30 }, { id: 5, count: 3, dmin: 20 }];
	assert.deepEqual(kinds(flagGoal({ goal, level: 30.2, near, npcs })), ['over', 'pack', 'rare']);
	const elite = { t: 'collect', quest: 1498, oi: 1, fromNpcs: [] };
	assert.deepEqual(kinds(flagGoal({ goal: elite, level: 11.7, near: [{ id: 4, count: 3, dmin: 10 }], npcs })), ['elite']);
	assert.deepEqual(flagGoal({ goal: elite, level: 11.7, near: [{ id: 4, count: 3, dmin: 10 }], npcs, group: true }), []);
	// A kill of its own mob more than 3 over.
	assert.deepEqual(kinds(flagGoal({ goal: { t: 'kill', quest: 1, oi: 1, npc: 2 }, level: 29.5, near: [], npcs })), ['target']);
});

// #2207: Tanaris's Dunemaul Compound step grinds to 47 (6%) on Dunemaul Brutes (46-48), from 46 (11%) where the
// reporter stood after the step's kills; Warlocks (47-48), Enforcers and Ogre Mages (46-47) and Ogres (45-46) share it.
const dunemaul = {
	5471: { name: 'Dunemaul Ogre', level: 45, levelMax: 46 },
	5472: { name: 'Dunemaul Enforcer', level: 46, levelMax: 47 },
	5473: { name: 'Dunemaul Ogre Mage', level: 46, levelMax: 47 },
	5474: { name: 'Dunemaul Brute', level: 46, levelMax: 48 },
	5475: { name: 'Dunemaul Warlock', level: 47, levelMax: 48 },
};
const compound = [{ id: 5474, count: 9, dmin: 3 }, { id: 5472, count: 8, dmin: 5 }, { id: 5475, count: 6, dmin: 8 }, { id: 5473, count: 3, dmin: 12 }, { id: 5471, count: 4, dmin: 20 }];

test('a grind on a camp whose mobs stand 2+ levels over the player when it starts is flagged grind and fails the gate (#2207)', () => {
	const goal = { t: 'level', level: 47, frac: 0.06, grind: 5474 };
	const [flag, ...more] = flagGrind({ goal, start: 46.11, end: 47.06, near: compound, npcs: dunemaul });
	assert.equal(more.length, 0);
	assert.equal(flag.kind, 'grind');
	assert.deepEqual(flag.mobs, ['Dunemaul Brute 46-48 x9 (the grind mob)', 'Dunemaul Warlock 47-48 x6']);
	// 48s at level 46 for the 0.89 of a level from 46.11 to 47: past the margin, so a new flag fails the gate.
	assert.equal(+flag.margin.toFixed(2), 0.89);
	assert.deepEqual(compare([{ key: 'tanaris|level 47.06 grind 5474|grind', margin: flag.margin }], []).fail.length, 1);
	// Started late in 46, the grind spends a tenth of a level on 48s: borderline. From 47 the camp is one over: nothing.
	assert.ok(flagGrind({ goal, start: 46.9, end: 47.06, near: compound, npcs: dunemaul })[0].margin < GATE_MARGIN);
	assert.deepEqual(flagGrind({ goal, start: 47.0, end: 47.06, near: compound, npcs: dunemaul }), []);
	// Each share of a level ground three over counts twice: half a level at 45, then all of 46. A top-up of a hundredth
	// of a level on mobs three over stays borderline; a goal the route already reached is no grind.
	assert.equal(+flagGrind({ goal, start: 45.5, end: 47.06, near: compound, npcs: dunemaul })[0].margin.toFixed(2), 2);
	assert.ok(flagGrind({ goal, start: 45.99, end: 46, near: compound, npcs: dunemaul })[0].margin < GATE_MARGIN);
	assert.deepEqual(flagGrind({ goal, start: 47.2, end: 47.06, near: compound, npcs: dunemaul }), []);
});

test('a grind without a named mob is judged by its camp\'s spawn-weighted middle level, elites and rares apart', () => {
	const goal = { t: 'level', level: 47 };
	// The compound's middle spawn is a 47 (Enforcers, Ogre Mages): one over at 46, no flag.
	assert.deepEqual(flagGrind({ goal, start: 46.11, end: 47, near: compound, npcs: dunemaul }), []);
	// Brutes and Warlocks only: 48s, two over.
	const high = compound.filter((m) => m.id === 5474 || m.id === 5475);
	assert.deepEqual(flagGrind({ goal, start: 46.11, end: 47, near: high, npcs: dunemaul })[0].mobs, ['Dunemaul Brute 46-48 x9', 'Dunemaul Warlock 47-48 x6']);
	// A lone spawn is no camp.
	assert.deepEqual(flagGrind({ goal, start: 46.11, end: 47, near: [{ id: 5474, count: 1, dmin: 3 }], npcs: dunemaul }), []);
});

test('compare fails a new flag past the margin, lists a borderline one and baseline rows no longer flagged', () => {
	const flags = [
		{ key: 'a|kill 1.1|target', margin: 2 },
		{ key: 'b|use 2.1|over', margin: GATE_MARGIN / 2 },
		{ key: 'c|collect 3.1|elite', margin: 4 },
	];
	const baseline = [{ key: 'c|collect 3.1|elite' }, { key: 'd|kill 4.1|pack' }];
	const r = compare(flags, baseline);
	assert.deepEqual(r.fail.map((f) => f.key), ['a|kill 1.1|target']);
	assert.deepEqual(r.borderline.map((f) => f.key), ['b|use 2.1|over']);
	assert.deepEqual(r.stale.map((f) => f.key), ['d|kill 4.1|pack']);
});

// A recordings archive of made-up sessions: map 1's percent is 10 yd (world x = 10 * map x).
function archive(t, sessions, exclude = []) {
	const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'danger-census-'));
	t.after(() => fs.rmSync(dir, { recursive: true, force: true }));
	fs.writeFileSync(path.join(dir, 'config.json'), JSON.stringify({ exclude }));
	sessions.forEach((s, i) => fs.writeFileSync(path.join(dir, `s${String(i).padStart(3, '0')}.json`), JSON.stringify({ schema: 2, ...s })));
	return dir;
}
const world = (map, x, y) => ({ c: map, x: x * 10, y: y * 10 });
const unit = (npc, react, x = 50, y = 50) => ({ e: 'unit', npc, react, map: 1, x, y });
const mobs = {
	11: { id: 11, name: 'Pack Mule', level: 60 },
	12: { id: 12, name: 'Territorial Terran', level: 60 },
	13: { id: 13, name: 'Snapjaw', level: 30, rank: 4 },
	14: { id: 14, name: 'Lone Sentinel', level: 60 },
	15: { id: 15, name: 'Kirin Tor Guard', level: 55, faction: 'A' },
	16: { id: 16, name: 'Dermot', level: 33 },
	17: { id: 17, name: 'Calvin Montague', level: 5, faction: 'AH' },
	18: { id: 18, name: 'Highperch Soarer', level: 29 },
	20: { id: 20, name: 'Restless Spirit', level: 23 },
};

test('the census settles who is a threat: met friendly, never met where CENSUS_MIN people passed, met hostile or killing one; else the data', (t) => {
	// CENSUS_MIN Horde players pass the den (one of them twice, under one cohort) and meet only its Restless Spirits;
	// Alliance players meet the Pack Mule as friendly, a Kirin Tor Guard as hostile and Dermot as neutral; Calvin Montague
	// kills a Horde player; a Soarer no census logged is killed by the den; a flight's sightings over the lone spot and
	// an excluded contributor's session (the Terran as friendly) do not count.
	const cohort = 'aaaaaaaaaaaaaaaa';
	const passers = Array.from({ length: CENSUS_MIN }, (_, i) => ({ contributor: `h${i}`, cohort: i === 0 ? cohort : undefined, char: { faction: 'Horde' }, events: [unit(20, 'hostile')] }));
	const dir = archive(t, [
		...passers,
		{ contributor: 'h-alt', cohort, char: { faction: 'Horde' }, events: [unit(20, 'hostile')] },
		{ contributor: 'a1', char: { faction: 'Alliance' }, events: [unit(11, 'friendly', 70, 70), unit(15, 'hostile', 70, 70), unit(16, 'neutral', 70, 70)] },
		{ contributor: 'a2', char: { faction: 'Alliance' }, events: [unit(20, 'hostile', 90, 90), unit(20, 'hostile', 91, 91)] },
		{ contributor: 'h-dead', char: { faction: 'Horde' }, events: [{ e: 'death', killer: 17, map: 1, x: 20, y: 20 }] },
		{ contributor: 'h-kill', char: { faction: 'Horde' }, events: [{ e: 'kill', npc: 18, map: 1, x: 50, y: 50 }] },
		{ contributor: 'h-fly', char: { faction: 'Horde' }, events: [{ e: 'taxi' }, unit(20, 'hostile', 90, 90), { e: 'land' }] },
		{ contributor: 'bad', char: { faction: 'Horde' }, events: [unit(12, 'friendly')] },
	], ['bad']);
	const den = [{ c: 1, x: 505, y: 500 }];
	const census = readCensus(dir, { world, targets: new Map([[12, den], [13, den], [18, den], [14, [{ c: 1, x: 900, y: 900 }]]]) });
	assert.equal(census.sessions, CENSUS_MIN + 6);
	assert.equal(census.near.get(12), CENSUS_MIN, 'one cohort is one person; the excluded session is left out');
	assert.equal(census.near.get(14), 1, 'a flight saw from high above');
	const threat = (id, side) => threatTo(mobs[id], side, census);
	// Met as friendly by the Alliance: no threat to it; the Horde never met it, so the data (no side) decides.
	assert.equal(threat(11, 'A'), false);
	assert.equal(threat(11, 'H'), true);
	// Never met by anyone though CENSUS_MIN people's census ran by its spawns: not there, for either side.
	assert.equal(threat(12, 'A'), false);
	assert.equal(threat(12, 'H'), false);
	// A rare never met is still counted (seldom up), and so is a template too few people passed, or one killed where no
	// census logged it.
	assert.equal(threat(13, 'H'), true);
	assert.equal(threat(14, 'H'), true);
	assert.equal(threat(18, 'H'), true);
	// Met as hostile, or killing one of the side's players, is a threat even where the data has it friendly.
	assert.equal(threatTo(mobs[15], 'A'), false);
	assert.equal(threat(15, 'A'), true);
	assert.equal(threatTo(mobs[17], 'H'), false);
	assert.equal(threat(17, 'H'), true);
	// Met only as neutral: the data decides (players fight neutral mobs; quest targets are neutral until attacked).
	assert.equal(threat(16, 'A'), true);
});

test('a level-60 template players meet as friendly, or never meet, raises no flag at a level-20 goal; without the census it does', (t) => {
	const passers = Array.from({ length: CENSUS_MIN }, (_, i) => ({ contributor: `p${i}`, char: { faction: 'Alliance' }, events: [unit(20, 'hostile'), unit(11, 'friendly')] }));
	const census = readCensus(archive(t, passers), { world, targets: new Map([[12, [{ c: 1, x: 510, y: 500 }]]]) });
	const goal = { t: 'collect', quest: 98396, oi: 3, fromNpcs: [] };
	const near = [{ id: 11, count: 6, dmin: 10 }, { id: 12, count: 12, dmin: 15 }];
	const keep = (c) => near.filter((m) => threatTo(mobs[m.id], 'A', c));
	assert.deepEqual(kinds(flagGoal({ goal, level: 20.6, near: keep(null), npcs: mobs, side: 'A' })), ['over', 'pack']);
	assert.deepEqual(flagGoal({ goal, level: 20.6, near: keep(census), npcs: mobs, side: 'A' }), []);
});

test('the committed baseline: every row is a known kind with its guide, goal, reason and evidence, keys unique', () => {
	const file = path.join(__dirname, '..', 'data', 'danger-baseline.json');
	const { flags } = JSON.parse(fs.readFileSync(file, 'utf8'));
	assert.ok(flags.length > 0);
	const keys = new Set();
	for (const r of flags) {
		assert.ok(!keys.has(r.key), `${r.key}: listed once`);
		keys.add(r.key);
		assert.ok(KINDS.includes(r.kind), `${r.key}: kind ${r.kind}`);
		assert.equal(r.key, `${r.guide}|${r.goal}|${r.kind}`, `${r.key}: key is guide|goal|kind`);
		assert.ok(r.reason && r.reason.length > 10, `${r.key}: a reason`);
		assert.ok(r.evidence && r.evidence.length > 5, `${r.key}: evidence`);
		assert.ok(baselineEvidenceOk(r), `${r.key}: over/target evidence must be backed by recordings or census-cleared (got "${r.evidence}")`);
	}
});

test('a `when group` or `when dungeon` step is no solo player\'s, its `!group`/`!dungeon` way is (#2816)', () => {
	assert.equal(solo({ goals: [] }), true);
	assert.equal(solo({ when: [{ k: 'group', q: 87491 }], goals: [] }), false);
	assert.equal(solo({ when: [{ k: 'group', q: 87491, neg: true }], goals: [] }), true);
	assert.equal(solo({ when: [{ k: 'dungeon', name: 'The Deadmines' }], goals: [] }), false);
	assert.equal(solo({ when: [{ k: 'dungeon', name: 'The Deadmines', neg: true }], goals: [] }), true);
	assert.equal(solo({ when: [{ k: 'level', op: '>=', n: 30 }], goals: [] }), true);
});

test('target flags required non-elite quest mobs at min >= floor(level) + 2 without top-roll noise', () => {
	const testNpcs = {
		101: { name: 'Firegut Brute', level: 52, levelMax: 53, rank: 0 },
		102: { name: 'Firegut Ogre Mage', level: 51, levelMax: 52, rank: 0 },
		103: { name: 'Firegut Ogre', level: 50, levelMax: 52, rank: 0 },
		104: { name: 'Frenzied Black Drake', level: 54, rank: 1 },
		105: { name: 'Volchan', level: 60, rank: 2 },
		106: { name: 'War Reaver', level: 53, levelMax: 55, rank: 0 },
	};
	const bruteKill = { t: 'kill', quest: 3823, oi: 3, npc: 101 };
	// Level 50.2 and 50.9 both have floor(level) = 50 -> min 52 >= 52 triggers target with margin 1 (>= GATE_MARGIN).
	for (const lv of [50.0, 50.2, 50.9]) {
		const flags = flagGoal({ goal: bruteKill, level: lv, near: [], npcs: testNpcs });
		assert.equal(flags.length, 1, `level ${lv}`);
		assert.equal(flags[0].kind, 'target');
		assert.equal(flags[0].margin, 1);
		assert.equal(compare([{ key: 'g|kill 3823.3|target', kind: 'target', margin: flags[0].margin }], []).fail.length, 1);
	}
	// Once the player hits 51.0, min 52 is only +1: no target flag.
	assert.deepEqual(flagGoal({ goal: bruteKill, level: 51.0, near: [], npcs: testNpcs }), []);
	// Normal on-level mobs whose top roll is +2 (51-52 or 50-52 at level 50.2) do NOT false-alarm.
	assert.deepEqual(flagGoal({ goal: { t: 'kill', quest: 3823, oi: 2, npc: 102 }, level: 50.2, near: [], npcs: testNpcs }), []);
	assert.deepEqual(flagGoal({ goal: { t: 'kill', quest: 3823, oi: 1, npc: 103 }, level: 50.0, near: [], npcs: testNpcs }), []);
	// Multi-dropper collect: clean when one dropper has min <= floor(level) + 1; flagged when all droppers have min >= floor(level) + 2.
	assert.deepEqual(
		flagGoal({ goal: { t: 'collect', quest: 9001, oi: 1, fromNpcs: [{ npc: 102 }, { npc: 101 }] }, level: 50.2, near: [], npcs: testNpcs }),
		[],
	);
	const allHigh = flagGoal({ goal: { t: 'collect', quest: 9002, oi: 1, fromNpcs: [{ npc: 101 }, { npc: 106 }] }, level: 50.2, near: [], npcs: testNpcs });
	assert.deepEqual(kinds(allHigh), ['target']);
	assert.equal(allHigh[0].margin, 1);
	// Single strong elites and rares stay separate (no target flag); optional and group goals stay out.
	assert.deepEqual(flagGoal({ goal: { t: 'kill', quest: 4022, oi: 1, npc: 104 }, level: 50.2, near: [], npcs: testNpcs }), []);
	assert.deepEqual(flagGoal({ goal: { t: 'kill', quest: 4022, oi: 2, npc: 105 }, level: 50.2, near: [], npcs: testNpcs }), []);
	assert.deepEqual(flagGoal({ goal: { ...bruteKill, optional: true }, level: 50.2, near: [], npcs: testNpcs }), []);
	assert.deepEqual(flagGoal({ goal: bruteKill, level: 50.2, near: [], npcs: testNpcs, group: true }), []);
});

test('overVerified and compare re-check signed-off over and target baseline rows against live recordings', () => {
	assert.equal(OVER_MIN_PEOPLE, 10);
	assert.equal(OVER_MAX_DEATH_RATE, 0.05);
	const overFlag = { key: 'g|kill 1.1|over', kind: 'over', margin: 2, mobs: ['Firegut Brute 52-53 x2'] };
	const targetFlag = { key: 'g|kill 2.1|target', kind: 'target', margin: 1, mobs: ['Firegut Brute 52-53'] };
	const packFlag = { key: 'g|kill 3.1|pack', kind: 'pack', margin: 1.5, mobs: ['8 spawns 52+'] };
	const eliteFlag = { key: 'g|kill 4.1|elite', kind: 'elite', margin: 3, mobs: ['Frenzied Black Drake 54-54'] };
	assert.equal(mobTopOf(overFlag), 53);
	assert.equal(mobTopOf(packFlag), 52);

	// Passes when >=10 players and bottom 25% is within 1 level of mobTop (53 - 51.5 = 1.5 < 2).
	assert.equal(overVerified(overFlag, { donePeople: 12, doneP25: 51.5, deathPeople: 3, deathsByMob: 2 }), true);
	// Passes when >=10 players and <=5% death rate with <2 deaths directly by that mob.
	assert.equal(overVerified(overFlag, { donePeople: 25, doneP25: 50.1, deathPeople: 1, deathsByMob: 1 }), true);
	// Rejects when fewer than 10 recorded players.
	assert.equal(overVerified(overFlag, { donePeople: 9, doneP25: 52.5, deathPeople: 0, deathsByMob: 0 }), false);
	// Rejects when bottom 25% is 2+ under AND either >=2 mob deaths or >5% death rate.
	assert.equal(overVerified(overFlag, { donePeople: 50, doneP25: 51.0, deathPeople: 2, deathsByMob: 2 }), false);
	assert.equal(overVerified(overFlag, { donePeople: 20, doneP25: 50.5, deathPeople: 2, deathsByMob: 0 }), false);

	const baseline = [
		{ key: overFlag.key, kind: 'over', mobs: overFlag.mobs, reason: 'checked', evidence: 'done by 50' },
		{ key: targetFlag.key, kind: 'target', mobs: targetFlag.mobs, reason: 'checked', evidence: 'done by 50' },
		{ key: packFlag.key, kind: 'pack', mobs: packFlag.mobs, reason: 'checked', evidence: 'done by 50' },
		{ key: eliteFlag.key, kind: 'elite', mobs: eliteFlag.mobs, reason: 'checked', evidence: 'done by 50' },
	];
	const recByKey = new Map([
		[overFlag.key, { donePeople: 25, doneP25: 50.1, deathPeople: 1, deathsByMob: 1 }], // passes
		[targetFlag.key, { donePeople: 20, doneP25: 50.5, deathPeople: 2, deathsByMob: 0 }], // fails (>5% death rate, P25 2.5 under)
		[packFlag.key, { donePeople: 5, doneP25: 50.0, deathPeople: 0, deathsByMob: 0 }], // fails if pack is rechecked
	]);
	const res = compare([overFlag, targetFlag, packFlag, eliteFlag], baseline, recByKey);
	assert.deepEqual(res.unverified.map((f) => f.key), [targetFlag.key]);
	assert.deepEqual(res.fail.map((f) => f.key), [targetFlag.key]);
	assert.equal(res.fail[0].unverifiedBaseline, true);

	// Extending recheckKinds to include pack rejects the under-sampled pack row too, never elite.
	const resAll = compare([overFlag, targetFlag, packFlag, eliteFlag], baseline, recByKey, {
		recheckKinds: new Set(['over', 'target', 'pack', 'mixed']),
	});
	assert.deepEqual(resAll.unverified.map((f) => f.key).sort(), [targetFlag.key, packFlag.key].sort());
});

test('baselineEvidenceOk rejects no-data and PENDING evidence on over/target rows unless census-cleared in evidence', () => {
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'tip added', evidence: 'PENDING review' }), false);
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'tip added', evidence: 'recordings: no objective ticks' }), false);
	assert.equal(baselineEvidenceOk({ kind: 'target', reason: 'tip added', evidence: 'recordings: done by 0 (median null)' }), false);
	// Free-text phrases in reason ("event creature", "never fight") must never bypass zero-data evidence.
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'event creature players never fight', evidence: 'done by 0' }), false);
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'met friendly in town', evidence: 'done by 0' }), false);
	// Genuine census outcomes recorded in evidence still pass.
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'npc cleared', evidence: 'census: met friendly by 40, done by 0' }), true);
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'npc absent', evidence: 'census: never met across 200 passers, done by 0' }), true);
	assert.equal(baselineEvidenceOk({ kind: 'over', reason: 'tip added', evidence: 'recordings: done by 42 (p25 51.8), deaths 0' }), true);
	assert.equal(baselineEvidenceOk({ kind: 'elite', reason: 'tip added', evidence: 'PENDING review' }), true);

	const flag = { key: 'g|kill 1.1|over', kind: 'over', margin: 2, mobs: ['Foo 55-55 x2'] };
	const badBase = [{ key: flag.key, kind: 'over', mobs: flag.mobs, reason: 'players never fight it', evidence: 'PENDING' }];
	assert.equal(compare([flag], badBase, null, { strictBaseline: false }).fail.length, 0);
	const strict = compare([flag], badBase, null, { strictBaseline: true });
	assert.deepEqual(strict.unverified.map((f) => f.key), [flag.key]);
	assert.equal(strict.unverified[0].badBaselineEvidence, true);
});

test('evidence computes doneP25, deathsByMob and faction-scoped recordings metrics, and censusFromSummary settles threats', () => {
	const fakeGeo = { toWorld: (map, x, y) => ({ c: map, wx: x * 10, wy: y * 10 }) };
	const rec = {
		deaths: [
			{ person: 'p1', side: 'A', map: 1, x: 50, y: 50, killerName: 'Firegut Brute' },
			{ person: 'p2', side: 'A', map: 1, x: 51, y: 50, killerName: 'Firegut Brute' },
			{ person: 'p3', side: 'A', map: 1, x: 50, y: 51, killerName: 'Other Mob' },
			{ person: 'h1', side: 'H', map: 1, x: 50, y: 50, killerName: 'Firegut Brute' }, // wrong faction
			{ person: 'far', side: 'A', map: 1, x: 90, y: 90, killerName: 'Firegut Brute' }, // >60 yd away
		],
		ticks: {
			'A:3823.3': [
				['p1', 50.1], ['p2', 50.4], ['p3', 50.8], ['p4', 51.0], ['p5', 51.2],
				['p6', 51.5], ['p7', 51.8], ['p8', 52.0], ['p9', 52.3], ['p10', 52.6],
			],
		},
		abandons: { 'A:3823': 4 },
	};
	const idx = indexRecordings(rec, fakeGeo);
	const flag = {
		guide: 'forever/alliance/50-60/01-burning-steppes.guide',
		quest: 3823,
		oi: 3,
		mobs: ['Firegut Brute 52-53'],
		at: { map: 1, x: 50, y: 50, f: 'l' },
	};
	const ev = evidence(idx, flag, fakeGeo);
	assert.equal(ev.donePeople, 10);
	assert.equal(ev.doneP25, 50.8);
	assert.equal(ev.doneMedian, 51.5);
	assert.equal(ev.deathPeople, 3);
	assert.equal(ev.deathsByMob, 2);
	assert.equal(ev.abandons, 4);

	const census = censusFromSummary({
		sessions: 100,
		npc: {
			11: [0, 20, 0, 0, 0, 0], // friendly to A
			15: [5, 0, 0, 0, 0, 0], // hostile to A despite faction 'A'
		},
		near: { 12: CENSUS_MIN }, // never met
	});
	assert.equal(threatTo(mobs[11], 'A', census), false);
	assert.equal(threatTo(mobs[11], 'H', census), true);
	assert.equal(threatTo(mobs[15], 'A', census), true);
	assert.equal(threatTo(mobs[12], 'A', census), false);
});

test('the sweep leaves out Hillsbrad\'s group-only Captive Fire Elemental and still sweeps the guide (#2816; reference data)', { skip: !hasData && 'no data/forever' }, () => {
	const guide = 'forever/alliance/30-40/01-hillsbrad-foothills.guide';
	const { flags } = sweep({ dataDir: DATA, guidesDir: path.join(ROOT, 'guides'), levels: new Map(), guides: [guide] });
	assert.ok(flags.some((f) => f.guide === guide), 'the solo steps still raise their flags');
	assert.deepEqual(flags.filter((f) => f.quest === 87491).map((f) => f.key), []);
});

test('mobsChanged rejects a baseline match when any new enemy name appears under the same key', () => {
	assert.deepEqual([...mobNamesOf(['Firegut Brute 52-53 x2', 'Volchan 60-60'])], ['Firegut Brute', 'Volchan']);
	const row = { key: 'g|kill 1.1|elite', kind: 'elite', mobs: ['Grimroot 60-60', 'Old Guard 58-58'], reason: 'checked', evidence: 'done by 50' };
	const sameMob = { key: 'g|kill 1.1|elite', kind: 'elite', margin: 2, mobs: ['Grimroot 60-60 x2', 'Old Guard 58-58'] };
	const subsetMob = { key: 'g|kill 1.1|elite', kind: 'elite', margin: 2, mobs: ['Grimroot 60-60'] };
	const addedMob = { key: 'g|kill 1.1|elite', kind: 'elite', margin: 2, mobs: ['Grimroot 60-60', 'Head Scratcher 59-60'] };
	const disjointMob = { key: 'g|kill 1.1|elite', kind: 'elite', margin: 2, mobs: ['Head Scratcher 59-60 x4'] };
	const missingRowMobs = { key: 'g|kill 1.1|elite', kind: 'elite', reason: 'checked', evidence: 'done by 50' };
	const emptyRowMobs = { key: 'g|kill 1.1|elite', kind: 'elite', mobs: [], reason: 'checked', evidence: 'done by 50' };
	const packFlag = { key: 'g|kill 1.1|pack', kind: 'pack', margin: 2, mobs: ['8 spawns 59+'] };
	assert.equal(mobsChanged(sameMob, row), false);
	assert.equal(mobsChanged(subsetMob, row), false);
	assert.equal(mobsChanged(addedMob, row), true);
	assert.equal(mobsChanged(disjointMob, row), true);
	assert.equal(mobsChanged(sameMob, missingRowMobs), true);
	assert.equal(mobsChanged(sameMob, emptyRowMobs), true);
	assert.equal(mobsChanged(packFlag, { ...row, kind: 'pack', mobs: ['6 spawns 58+'] }), false);
	assert.equal(mobsChanged(packFlag, { ...missingRowMobs, kind: 'pack' }), false);

	assert.equal(compare([sameMob], [row]).fail.length, 0);
	assert.equal(compare([subsetMob], [row]).fail.length, 0);
	assert.equal(compare([sameMob], [missingRowMobs]).fail.length, 1);
	assert.equal(compare([sameMob], [emptyRowMobs]).fail.length, 1);
	for (const drifted of [addedMob, disjointMob]) {
		const drift = compare([drifted], [row]);
		assert.equal(drift.unverified.length, 1);
		assert.equal(drift.fail.length, 1);
		assert.equal(drift.fail[0].mobsChanged, true);
		assert.deepEqual(drift.fail[0].baselineMobs, ['Grimroot 60-60', 'Old Guard 58-58']);
	}
});

test('evidence checks every selectable spot, preserves equal-margin repeated step spots, and supports structured itemLoots', () => {
	const fakeGeo = { toWorld: (map, x, y) => ({ c: map, wx: x * 10, wy: y * 10 }) };
	const rec = {
		deaths: [
			// Primary pin (10,10) has 0 deaths; secondary spot (80,80) has 3 deaths (2 by flagged mob).
			{ person: 'd1', side: 'H', map: 1, x: 80, y: 80, killerName: 'Admiral Lamora' },
			{ person: 'd2', side: 'H', map: 1, x: 81, y: 80, killerName: 'Admiral Lamora' },
			{ person: 'd3', side: 'H', map: 1, x: 80, y: 81, killerName: 'Other Mob' },
			// Unlinked item spot (45,78) has 1 death by Pylon Protector.
			{ person: 'a1', side: 'A', map: 2, x: 46, y: 78, killerName: 'Pylon Protector' },
		],
		ticks: {
			'H:95121.2': Array.from({ length: 40 }, (_, i) => [`h${i}`, 40.5]),
		},
		itemLoots: {
			'A:255662': Array.from({ length: 25 }, (_, i) => [`p${i}`, 45.2, 2, 45.9, 78.2]),
		},
	};
	const idx = indexRecordings(rec, fakeGeo);

	// 1. Unsafe secondary selectable spot is caught even when primary pin is safe.
	const secondaryFlag = {
		key: 'forever/horde/40-50/01b-riverglades.guide|collect 95121.2|over',
		guide: 'forever/horde/40-50/01b-riverglades.guide',
		quest: 95121,
		oi: 2,
		kind: 'over',
		margin: 2,
		mobs: ['Admiral Lamora 45-45 x3'],
		at: { map: 1, x: 10, y: 10, f: 'l' },
		spots: [{ map: 1, x: 10, y: 10, f: 'l' }, { map: 1, x: 80, y: 80, f: 'l' }],
		flaggedSpots: [{ map: 1, x: 80, y: 80, f: 'l' }],
	};
	const secEv = evidence(idx, secondaryFlag, fakeGeo);
	assert.equal(secEv.deathPeople, 3);
	assert.equal(secEv.deathsByMob, 2);
	assert.equal(secEv.worstSpot.x, 80);
	assert.equal(overVerified(secondaryFlag, secEv), false);

	// 2. Equal-margin repeated step: a harmless earlier step sharing the same key cannot erase the second step's deaths.
	const merged = mergeFlags([
		{
			key: secondaryFlag.key,
			guide: secondaryFlag.guide,
			step: 1,
			quest: 95121,
			oi: 2,
			kind: 'over',
			margin: 2,
			mobs: ['Safe Scout 45-45 x2'],
			at: { map: 1, x: 10, y: 10, f: 'l' },
			spots: [{ map: 1, x: 10, y: 10, f: 'l' }],
			flaggedSpots: [{ map: 1, x: 10, y: 10, f: 'l' }],
		},
		{
			key: secondaryFlag.key,
			guide: secondaryFlag.guide,
			step: 2,
			quest: 95121,
			oi: 2,
			kind: 'over',
			margin: 2,
			mobs: ['Admiral Lamora 45-45 x3'],
			at: { map: 1, x: 80, y: 80, f: 'l' },
			spots: [{ map: 1, x: 80, y: 80, f: 'l' }],
			flaggedSpots: [{ map: 1, x: 80, y: 80, f: 'l' }],
		},
	]);
	assert.equal(merged.length, 1);
	assert.equal(merged[0].spots.length, 2);
	assert.equal(merged[0].flaggedSpots.length, 2);
	const mergedEv = evidence(idx, merged[0], fakeGeo);
	assert.equal(mergedEv.deathsByMob, 2);
	assert.equal(mergedEv.deathPeople, 3);
	assert.equal(overVerified(merged[0], mergedEv), false);

	// 3. Unlinked item collect clears on structured itemLoots evidence and rejects without it (no free-text bypass).
	const itemFlag = {
		key: 'forever/40-50/shendralas.guide@Alliance|collect item 255662|over',
		guide: 'forever/40-50/shendralas.guide@Alliance',
		quest: null,
		oi: null,
		item: 255662,
		kind: 'over',
		margin: 12,
		mobs: ['Pylon Protector 61-61 x8'],
		at: { map: 2, x: 45.9, y: 78.2, f: 'l' },
		spots: [{ map: 2, x: 45.9, y: 78.2, f: 'l' }],
		flaggedSpots: [{ map: 2, x: 45.9, y: 78.2, f: 'l' }],
	};
	const itemEv = evidence(idx, itemFlag, fakeGeo);
	assert.equal(itemEv.donePeople, 25);
	assert.equal(itemEv.deathPeople, 1);
	assert.equal(itemEv.deathsByMob, 1);
	assert.equal(overVerified(itemFlag, itemEv), true);

	const noLootIdx = indexRecordings({ deaths: rec.deaths, ticks: rec.ticks }, fakeGeo);
	const noLootEv = evidence(noLootIdx, itemFlag, fakeGeo);
	assert.equal(noLootEv.donePeople, 0);
	assert.equal(overVerified(itemFlag, noLootEv), false);
	const baseRow = [{ key: itemFlag.key, kind: 'over', mobs: itemFlag.mobs, reason: 'players never fight them', evidence: 'done by 25' }];
	assert.equal(compare([itemFlag], baseRow, new Map([[itemFlag.key, noLootEv]])).fail.length, 1);
	assert.equal(compare([itemFlag], baseRow, new Map([[itemFlag.key, itemEv]])).fail.length, 0);

	// 4. Array-form Horde itemLoots must never cross-faction approve an Alliance flag.
	const hordeArrayIdx = indexRecordings({
		deaths: [],
		ticks: {},
		itemLoots: Array.from({ length: 25 }, (_, i) => ({ person: `h${i}`, side: 'H', item: 255662, lv: 45.2, map: 2, x: 45.9, y: 78.2 })),
	}, fakeGeo);
	const crossEv = evidence(hordeArrayIdx, itemFlag, fakeGeo);
	assert.equal(crossEv.donePeople, 0);
	assert.equal(overVerified(itemFlag, crossEv), false);

	// 5. Same-faction itemLoots at an unflagged spot 400+ yd away must not approve a flagged spot with 0 local loot.
	const twoSpotItemFlag = {
		...itemFlag,
		spots: [{ map: 2, x: 5.0, y: 5.0, f: 'l' }, { map: 2, x: 45.9, y: 78.2, f: 'l' }],
		flaggedSpots: [{ map: 2, x: 45.9, y: 78.2, f: 'l' }],
	};
	const farLootIdx = indexRecordings({
		deaths: [],
		ticks: {},
		itemLoots: Array.from({ length: 25 }, (_, i) => ({ person: `a${i}`, side: 'A', item: 255662, lv: 45.2, map: 2, x: 5.0, y: 5.0 })),
	}, fakeGeo);
	const farEv = evidence(farLootIdx, twoSpotItemFlag, fakeGeo);
	assert.equal(farEv.donePeople, 0);
	assert.equal(overVerified(twoSpotItemFlag, farEv), false);

	// 6. Two flagged spots 400+ yd apart: 25 pickups at flagged spot A cannot clear flagged spot B with 0 local pickups.
	const twoFlaggedItem = {
		...itemFlag,
		spots: [{ map: 2, x: 5.0, y: 5.0, f: 'l' }, { map: 2, x: 45.9, y: 78.2, f: 'l' }],
		flaggedSpots: [{ map: 2, x: 5.0, y: 5.0, f: 'l' }, { map: 2, x: 45.9, y: 78.2, f: 'l' }],
	};
	const splitIdx = indexRecordings({
		deaths: [{ person: 'a1', side: 'A', map: 2, x: 46.0, y: 78.2, killerName: 'Pylon Protector' }],
		ticks: {},
		itemLoots: Array.from({ length: 25 }, (_, i) => ({ person: `a${i}`, side: 'A', item: 255662, lv: 45.2, map: 2, x: 5.0, y: 5.0 })),
	}, fakeGeo);
	const splitEv = evidence(splitIdx, twoFlaggedItem, fakeGeo);
	assert.equal(splitEv.donePeople, 0);
	assert.equal(splitEv.deathPeople, 1);
	assert.equal(overVerified(twoFlaggedItem, splitEv), false);
});

test('sweep checks 6th+ selectable spots and never sums disjoint points into a phantom pack (reference data)', { skip: !hasData && 'no data/forever' }, () => {
	const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'polestar-danger-spots-'));
	try {
		const dir = path.join(tmp, 'forever', 'alliance');
		fs.mkdirSync(dir, { recursive: true });
		const rel = 'forever/alliance/test-spots.guide';
		// 6-point loop in Duskwood where points 1-5 are safe town/road points and point 6 sits beside Mor'Ladim (16.8,37.8).
		fs.writeFileSync(path.join(tmp, rel), [
			'guide forever/alliance/test-spots',
			'title Test Spots',
			'faction Alliance',
			'levels 20-25',
			'zone Duskwood',
			'',
			'step Six-point loop with 6th spot near Mor\'Ladim',
			'  zone Duskwood',
			'  loop',
			'  goto 73.5,46.0 map 1431 r 20',
			'  goto 74.5,46.0 map 1431 r 20',
			'  goto 75.5,46.0 map 1431 r 20',
			'  goto 76.5,46.0 map 1431 r 20',
			'  goto 77.5,46.0 map 1431 r 20',
			'  goto 16.8,37.8 map 1431 r 20',
			'  collect 11515 x6',
			'',
		].join('\n'));
		const levels = new Map([['forever/alliance/test-spots', { start: 20, q: new Map() }]]);
		const { flags } = sweep({ dataDir: DATA, guidesDir: tmp, levels, guides: [rel] });
		const eliteFlag = flags.find((f) => f.goal === 'collect item 11515' && f.kind === 'elite');
		assert.ok(eliteFlag, '6th selectable spot near Mor\'Ladim is scanned and flagged');
		assert.equal(eliteFlag.spots.length, 6, 'all 6 selectable spots are retained on the flag');
		assert.ok(eliteFlag.flaggedSpots.some((s) => s.x === 16.8 && s.y === 37.8), 'flaggedSpots pinpoints the 6th spot');
	} finally {
		fs.rmSync(tmp, { recursive: true, force: true });
	}
});

test('sweep does not sum three disjoint 2-mob points into a phantom pack (reference data)', { skip: !hasData && 'no data/forever' }, () => {
	// Pick three disjoint points on the same map where each point alone has 2-4 spawns >= level+2 (<6)
	// so summing across the three points would hit >=6, while per-spot evaluation stays below 6.
	const npcsData = JSON.parse(fs.readFileSync(path.join(DATA, 'npcs.json'), 'utf8'));
	const { Geo } = require('../tools/lib/planner/geo.js');
	const geo = new Geo(
		JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8')),
		JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8')),
	);
	const map = 1431; // Duskwood
	const pts = [];
	for (const n of Object.values(npcsData)) {
		if (!n.spawns || !n.spawns[map] || !n.level || n.level < 22 || n.level > 30 || n.rank) continue;
		const s = n.spawns[map];
		for (const [x, y] of s.pts || []) {
			const w = geo.toWorld(map, x, y, s.f === 'e' ? 'e' : 'l');
			if (w) pts.push({ x, y, f: s.f || 'l', wx: w.wx ?? w[0], wy: w.wy ?? w[1] });
		}
	}
	// Find 3 points >= 150 yd apart, each having 2..4 spawns within 40 yd.
	const picked = [];
	for (const p of pts) {
		if (picked.some((q) => Math.hypot(p.wx - q.wx, p.wy - q.wy) < 150)) continue;
		const cnt = pts.filter((q) => Math.hypot(p.wx - q.wx, p.wy - q.wy) <= 40).length;
		if (cnt >= 2 && cnt <= 4) {
			picked.push(p);
			if (picked.length === 3) break;
		}
	}
	assert.equal(picked.length, 3, 'found 3 disjoint Duskwood points with 2-4 spawns each');
	const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'polestar-danger-pack-'));
	try {
		const dir = path.join(tmp, 'forever', 'alliance');
		fs.mkdirSync(dir, { recursive: true });
		const rel = 'forever/alliance/test-phantom-pack.guide';
		fs.writeFileSync(path.join(tmp, rel), [
			'guide forever/alliance/test-phantom-pack',
			'title Test Phantom Pack',
			'faction Alliance',
			'levels 18-22',
			'zone Duskwood',
			'',
			'step Three disjoint pairs',
			'  zone Duskwood',
			'  loop',
			...picked.map((p) => `  goto ${p.x},${p.y} map ${map} r 20`),
			'  collect 11515 x6',
			'',
		].join('\n'));
		const levels = new Map([['forever/alliance/test-phantom-pack', { start: 18, q: new Map() }]]);
		const { flags } = sweep({ dataDir: DATA, guidesDir: tmp, levels, guides: [rel] });
		assert.equal(flags.filter((f) => f.kind === 'pack').length, 0, 'three disjoint pairs must not combine into a phantom pack');
	} finally {
		fs.rmSync(tmp, { recursive: true, force: true });
	}
});

test('sweep isolates class-only turn-in XP and checks required unlinked collects (reference data)', { skip: !hasData && 'no data/forever' }, () => {
	const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'polestar-danger-'));
	try {
		const dir = path.join(tmp, 'forever', 'alliance');
		fs.mkdirSync(dir, { recursive: true });
		const rel = 'forever/alliance/test-scope.guide';
		// Class-only turnin (quest 999001) should not raise the level for the next universal step, and a required
		// collect without a quest ID (item 11515) near high mobs should still be scanned while an optional one is not.
		fs.writeFileSync(path.join(tmp, rel), [
			'guide forever/alliance/test-scope',
			'title Test Scope',
			'faction Alliance',
			'levels 10-15',
			'zone Duskwood',
			'',
			'step Class-only turnin',
			'  only Mage',
			'  turnin 57',
			'',
			'step Required unlinked collect near Mor\'Ladim',
			'  zone Duskwood',
			'  collect 11515 x6 @16.8,37.8 map 1431',
			'',
			'step Optional unlinked collect near Mor\'Ladim',
			'  zone Duskwood',
			'  collect 13140 @16.8,37.8 map 1431 optional',
			'',
		].join('\n'));
		const levels = new Map([['forever/alliance/test-scope', { start: 10, q: new Map([[57, 45]]) }]]);
		const { flags } = sweep({ dataDir: DATA, guidesDir: tmp, levels, guides: [rel] });
		const reqFlags = flags.filter((f) => f.goal === 'collect item 11515');
		const optFlags = flags.filter((f) => f.goal === 'collect item 13140');
		assert.ok(reqFlags.length > 0, 'required unlinked collect is swept');
		assert.ok(reqFlags.every((f) => f.level === 10), `class-only turnin did not bump universal level (got ${reqFlags.map((f) => f.level)})`);
		assert.equal(optFlags.length, 0, 'optional unlinked collect stays out');
	} finally {
		fs.rmSync(tmp, { recursive: true, force: true });
	}
});

test('flagGoal reports a rare with multiple spawn candidates as rare only, never over or pack', () => {
	const rareMobs = {
		1: { name: 'Target', level: 8, levelMax: 8, rank: 0 },
		2: { name: 'Stormherald Ukta', level: 12, levelMax: 12, rank: 4 },
	};
	const flags = flagGoal({
		goal: { t: 'kill', npc: 1 },
		level: 8.5,
		near: [{ id: 1, count: 1, dmin: 0 }, { id: 2, count: 6, dmin: 15 }],
		npcs: rareMobs,
		group: false,
	});
	assert.deepEqual(flags.map((f) => f.kind), ['rare']);
});

test('sweep uses s.more for never-met census only and keeps overflow points out of the static threat grid', (t) => {
	const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'polestar-danger-more-'));
	t.after(() => fs.rmSync(tmp, { recursive: true, force: true }));
	const dataDir = path.join(tmp, 'data');
	const guidesDir = path.join(tmp, 'guides');
	const recDir = path.join(tmp, 'rec');
	fs.mkdirSync(dataDir, { recursive: true });
	fs.mkdirSync(path.join(guidesDir, 'forever', 'alliance'), { recursive: true });
	fs.mkdirSync(recDir, { recursive: true });

	// Map 1431: 1000 x 1000 yd frame (1 map pct = 10 yd).
	fs.writeFileSync(path.join(dataDir, 'zones.json'), JSON.stringify({
		1431: { id: 1431, name: 'Test Zone', areaId: 10, parent: 1415, type: 3 },
	}));
	const frame = { 1431: { c: 0, left: 1000, right: 0, top: 1000, bottom: 0 } };
	fs.writeFileSync(path.join(dataDir, 'map-frames.json'), JSON.stringify({ era: frame, forever: frame }));
	// NPC 101: peaceful high-level town NPC whose pts spawn sits right at the goal (50,50) and whose
	// overflow s.more spawn sits at (10,10) where CENSUS_MIN players walk past without meeting it.
	// NPC 102: roaming elite whose pts spawn is far away (90,90) and only an overflow s.more point sits at (50,50).
	fs.writeFileSync(path.join(dataDir, 'npcs.json'), JSON.stringify({
		101: { id: 101, name: 'Town Scholar', level: 55, levelMax: 55, rank: 0, spawns: { 1431: { pts: [[50, 50], [50.5, 50]], more: [[10, 10]] } } },
		102: { id: 102, name: 'Roaming Elite', level: 55, levelMax: 55, rank: 1, spawns: { 1431: { pts: [[90, 90]], more: [[50, 50]] } } },
	}));
	for (const f of ['quests.json', 'objects.json', 'items.json', 'meta.json']) {
		fs.writeFileSync(path.join(dataDir, f), '{}');
	}
	const rel = 'forever/alliance/test-more.guide';
	fs.writeFileSync(path.join(guidesDir, rel), [
		'guide forever/alliance/test-more',
		'title Test More',
		'faction Alliance',
		'levels 20-25',
		'zone Test Zone',
		'',
		'step Collect at town square',
		'  zone Test Zone',
		'  collect 99999 x1 @50,50 map 1431',
		'',
	].join('\n'));
	for (let i = 0; i < CENSUS_MIN; i++) {
		fs.writeFileSync(path.join(recDir, `p${i}.json`), JSON.stringify({
			contributor: `p${i}`,
			char: { faction: 'Alliance' },
			events: [{ e: 'unit', npc: 999, react: 'friendly', map: 1431, x: 10, y: 10 }],
		}));
	}
	const levels = new Map([['forever/alliance/test-more', { start: 20, q: new Map() }]]);
	// Without census: Town Scholar (pts at 50,50) flags `over`, while Roaming Elite (more-only at 50,50) does NOT flag `elite`.
	const raw = sweep({ dataDir, guidesDir, levels, guides: [rel] });
	assert.deepEqual(raw.flags.map((f) => f.kind), ['over']);
	assert.ok(raw.flags[0].mobs.some((m) => m.includes('Town Scholar')));
	assert.equal(raw.flags.filter((f) => f.kind === 'elite').length, 0);

	// With census: passers-by at Town Scholar's s.more point (10,10) clear it via never-met.
	const withCensus = sweep({ dataDir, guidesDir, levels, guides: [rel], archive: recDir });
	assert.equal(withCensus.flags.length, 0, 'Town Scholar cleared via s.more census passers-by');
	assert.ok(withCensus.census.cleared.some((c) => c.id === 101 && c.why === 'never met'));
});
