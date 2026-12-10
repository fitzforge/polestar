'use strict';
// Every leveling guide's `levels` header says the levels the route brings a player there (per faction where a guide
// is shared): its first level reads the route's arrival and its last the route's exit, floor or rounded, from
// data/route-levels.json (the level model run on the release candidate; tools/lib/route-levels.js). A header the route
// disagrees with is kept only with a `keep` row and its reason. Reads the guides' headers only.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { guideHeaders } = require('./helpers/guide-levels');
const { check, matches, recordedLevels, toLua } = require('../tools/lib/route-levels');

const snapshot = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-levels.json'), 'utf8'));
const headers = guideHeaders(path.join(__dirname, '..', 'guides'));

test('every leveling guide\'s levels header matches the route\'s levels in data/route-levels.json', () => {
	assert.deepEqual(check(headers, snapshot), []);
});

test('every kept header has its reason and names a leveling guide of its faction', () => {
	for (const k of snapshot.keep) {
		assert.ok(k.reason && k.reason.length > 20, `${k.faction} ${k.guide}: a reason`);
		assert.ok(headers[k.guide] && headers[k.guide].levels[k.faction], `${k.faction} ${k.guide}: a guide of that faction`);
		assert.ok(snapshot.routes[k.faction][k.guide], `${k.faction} ${k.guide}: in the route`);
	}
});

// A copy of the headers with one guide's range changed for one faction.
function withHeader(id, faction, min, max) {
	const copy = structuredClone(headers);
	copy[id].levels[faction] = { min, max };
	return copy;
}

test('a header the route disagrees with fails, naming the guide and the route\'s range', () => {
	const [id, [arrive, exit]] = Object.entries(snapshot.routes.Alliance).find(([g]) => !snapshot.keep.some((k) => k.guide === g));
	const lo = Math.floor(arrive);
	const bad = check(withHeader(id, 'Alliance', lo, Math.round(exit) + 2), snapshot);
	assert.equal(bad.length, 1, bad.join('\n'));
	assert.match(bad[0], new RegExp(`^Alliance ${id}: header ${lo}-${Math.round(exit) + 2}, route `));
	assert.equal(check(withHeader(id, 'Alliance', lo + 2, Math.round(exit) + 2), snapshot).length, 1, 'a late first level fails too');
});

test('the kept header holds only at its exact range', () => {
	const k = snapshot.keep[0];
	assert.deepEqual(check(withHeader(k.guide, k.faction, ...k.levels), snapshot), []);
	const bad = check(withHeader(k.guide, k.faction, k.levels[0], k.levels[1] + 1), snapshot);
	assert.equal(bad.length, 1, bad.join('\n'));
	assert.match(bad[0], new RegExp(`^${k.faction} ${k.guide}: header `));
});

test('a leveling guide the snapshot lacks, or a snapshot guide that is gone, fails until it is refreshed', () => {
	const [id] = Object.entries(snapshot.routes.Horde).find(([g]) => !snapshot.keep.some((k) => k.guide === g));
	const missing = structuredClone(snapshot);
	delete missing.routes.Horde[id];
	assert.deepEqual(check(headers, missing), [`Horde ${id}: no route levels in data/route-levels.json (refresh it: docs/RELEASING.md, step 3)`]);
	const extra = structuredClone(snapshot);
	extra.routes.Horde['forever/horde/99-nowhere'] = [59, 60];
	assert.deepEqual(check(headers, extra), ['Horde forever/horde/99-nowhere: in data/route-levels.json but no Horde leveling guide has that id']);
});

test('the first level reads the arrival floor or rounded, the last the exit, never below the first', () => {
	const ok = (range, min, max) => matches(range, { min, max });
	assert.ok(ok([57.7, 59.4], 57, 59) && ok([57.7, 59.4], 58, 59), '57.7 reads 57 or 58');
	assert.ok(!ok([57.7, 59.4], 56, 59) && !ok([57.7, 59.4], 59, 59), 'but not 56 or 59');
	assert.ok(ok([35.9, 37.5], 35, 37) && ok([35.9, 37.5], 36, 38), '37.5 reads 37 or 38');
	assert.ok(!ok([35.9, 37.5], 36, 36) && !ok([35.9, 37.5], 36, 39), 'but not 36 or 39');
	assert.ok(ok([29.96, 30.4], 30, 30), '29.96 is read as 30');
	assert.ok(!ok([29.96, 30.4], 29, 30), 'not 29');
	assert.ok(ok([45.55, 45.9], 45, 46) && ok([45.55, 45.9], 46, 46), 'a guide inside one level');
});

test('the addon\'s copy (Core/RouteLevels.lua) is the snapshot\'s', () => {
	const lua = fs.readFileSync(path.join(__dirname, '..', 'addon', 'Polestar', 'Core', 'RouteLevels.lua'), 'utf8');
	assert.equal(lua, toLua(snapshot), 'run node tools/route-levels.js');
});

test('every recorded row is a route guide of its faction, from 3 people or more, finishing at or after it starts', () => {
	for (const [f, rows] of Object.entries(snapshot.recorded || {})) {
		for (const [id, [start, finish, people]] of Object.entries(rows)) {
			assert.ok(snapshot.routes[f]?.[id], `${f} ${id}: recorded but not in the route`);
			assert.ok(Number.isInteger(people) && people >= 3, `${f} ${id}: ${people} people`);
			assert.ok(start >= 1 && finish >= start && finish <= 60, `${f} ${id}: ${start} -> ${finish}`);
		}
	}
});

test('the addon\'s copy: the model\'s and the recorded levels per guide, a kept header\'s model left out, no people count', () => {
	const { tmpdir } = require('./helpers/tmp');
	const { runAddon } = require('./helpers/lua');
	const snap = {
		keep: [{ faction: 'Horde', guide: 'g/kept', levels: [29, 31] }],
		routes: { Alliance: { 'g/b': [45.18, 45.46], 'g/a': [46.28, 47.52], 'g/a2': [1, 2] }, Horde: { 'g/kept': [29.16, 30.11], 'g/c': [1, 2] } },
		recorded: { Alliance: { 'g/a': [46.73, 48.03, 12] }, Horde: { 'g/kept': [30.32, 33.08, 29] } },
	};
	const lua = toLua(snap);
	assert.ok(!/\b12\b|\b29\b/.test(lua.split('\n').filter((l) => l.startsWith('\t\t')).join('\n')), 'the people counts stay in the JSON');
	const file = path.join(tmpdir('polestar-route-lua-'), 'RouteLevels.lua');
	fs.writeFileSync(file, lua);
	const [out] = runAddon({
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', file] }],
		script: `local R = Polestar.RouteLevels
local function get(f, id) local a, e, s, x = R.Get(f, id) return { a or false, e or false, s or false, x or false } end
emit({ a = get("Alliance", "g/a"), b = get("Alliance", "g/b"), a2 = get("Alliance", "g/a2"), kept = get("Horde", "g/kept"),
	c = get("Horde", "g/c"), other = get("Horde", "g/a"), none = get("Alliance", "g"), bad = get("Neutral", "g/a") })`,
	}).emitted;
	assert.deepEqual(out.a, [46.28, 47.52, 46.73, 48.03]);
	assert.deepEqual(out.b, [45.18, 45.46, false, false], 'too few recordings: the model\'s alone');
	assert.deepEqual(out.a2, [1, 2, false, false], 'an id that starts with another\'s is its own');
	assert.deepEqual(out.kept, [false, false, 30.32, 33.08], 'a kept header: its recorded levels only');
	assert.deepEqual(out.c, [1, 2, false, false]);
	const nothing = [false, false, false, false];
	assert.deepEqual([out.other, out.none, out.bad], [nothing, nothing, nothing], 'the other side\'s guide, a prefix of an id, no side: nothing');
});

test('recorded levels: established people only, one vote per person, sessions since the window, 3 people or more', () => {
	const { tmpdir } = require('./helpers/tmp');
	const dir = tmpdir('polestar-route-rec-');
	// A session of `c` (install, character) on Polestar `v`: step 1 of g/x at `from`, its completion at `to` (level and
	// a share of the XP bar).
	let t = 0;
	const session = (c, install, char, v, from, to, faction = 'Alliance') => {
		t++;
		const step = (reason, step, [lvl, share]) => ({ e: 'step', guide: 'g/x', step, reason, how: 'auto', lvl, xp: share * 1000, xpMax: 1000 });
		fs.writeFileSync(path.join(dir, `2026110${t}T000000Z-${c}-${install}-${char}.json`), JSON.stringify({
			contributor: c, charId: char, started: t, versions: { polestar: v }, char: { faction },
			events: [step('guide', 1, from), step('step', 2, [from[0], from[1] + 0.1]), step('complete', 9, to)],
		}));
	};
	session('aaaa', 'i1', 'c1', '0.4.1', [40, 0.2], [42, 0.0]);
	session('aaab', 'i1', 'c2', '0.4.2', [40, 0.6], [42, 0.4]); // the same install: one person with aaaa (40.4 -> 42.2)
	session('bbbb', 'i2', 'c3', '0.4.0', [41, 0.0], [43, 0.0]);
	session('cccc', 'i3', 'c4', '0.4.4.2', [39, 0.5], [41, 0.5]);
	session('dddd', 'i4', 'c5', '0.3.9', [30, 0.0], [31, 0.0]); // before the window
	session('eeee', 'i5', 'c6', '0.4.1', [10, 0.0], [11, 0.0]); // suspect
	session('ffff', 'i6', 'c7', '0.4.1', [20, 0.0], [21, 0.0]); // not established
	session('gggg', 'i7', 'c8', '0.4.1', [44, 0.0], [45, 0.0], 'Horde'); // the other side
	fs.writeFileSync(path.join(dir, 'config.json'), '{"exclude":[]}');
	const verdicts = path.join(dir, 'verdict.json.txt');
	const ok = { status: 'ok', established: true };
	fs.writeFileSync(verdicts, JSON.stringify({ contributors: { aaaa: ok, aaab: ok, bbbb: ok, cccc: ok, dddd: ok, eeee: { status: 'suspect', established: true }, ffff: { status: 'ok', established: false }, gggg: ok } }));
	const routes = { Alliance: { 'g/x': [40, 42], 'g/y': [42, 44] }, Horde: { 'g/x': [44, 45] } };
	assert.deepEqual(recordedLevels(dir, verdicts, routes, '0.4.0'), { Alliance: { 'g/x': [40.4, 42.2, 3] }, Horde: {} });
});
