'use strict';
// Fishing stands (Fitz, try12: "the arrow must point at a fishing stand: a walkable land point at the edge of the lake
// or coast, within cast range of the water"). Every water of both fishing guides carries `stands`; with the walking
// grid on disk (POLESTAR_GRID or data/local/nav4) every stand is walkable land (no swim surface under it) with water
// within CAST_RANGE yards.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.resolve(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const DIR = path.join(ROOT, 'guides', 'forever', 'professions');
const hasData = fs.existsSync(path.join(DATA, 'zones.json'));
const R = require('../tools/lib/nav/router');
const hasGrid = fs.existsSync(path.join(R.GRID_DIR, 'index.json'));
const CAST_RANGE = 20;

// Every `area` line of the fishing guides: { file, zone, name, live, stands: [[x, y]] }.
function waters() {
	const out = [];
	for (const file of ['fishing.guide', 'fishing-cooking.guide']) {
		for (const l of fs.readFileSync(path.join(DIR, file), 'utf8').split('\n')) {
			const m = /^ {2}area (.+?) "([^"]+)".*? at /.exec(l);
			if (!m) continue;
			const s = / stands ((?:-?[\d.]+,-?[\d.]+ ?)+?) at /.exec(l);
			out.push({ file, zone: m[1], name: m[2], live: / live /.test(l), stands: s ? s[1].trim().split(' ').map((p) => p.split(',').map(Number)) : [] });
		}
	}
	return out;
}

test('every water of both fishing guides carries one fishing stand or more', () => {
	const list = waters();
	assert.ok(list.length > 100, `${list.length} waters`);
	assert.deepEqual(list.filter((w) => !w.stands.length).map((w) => `${w.file} ${w.zone} "${w.name}"`), []);
});

test('every fishing stand is walkable land within cast range of water, never on an islet (the walking grid)', { skip: hasData && hasGrid ? false : 'no data or walking grid' }, () => {
	const { context, zoneName } = require('../tools/lib/professions/gathering/common');
	const { FLAG } = require('../tools/lib/nav/grid/format');
	const T = require('../tools/lib/professions/gathering/tables');
	const ctx = context(DATA);
	const nav = R.open(R.GRID_DIR, { fingerprint: false }).nav;
	const byName = {};
	for (const id of Object.keys(ctx.data.zones || {})) byName[zoneName(ctx, Number(id))] = Number(id);
	for (const id of Object.keys(T.ZONES)) byName[zoneName(ctx, Number(id))] = Number(id);
	const kind = (c, wx, wy) => {
		const s = nav.snap({ c, wx, wy, radius: 2.5 });
		return !s || s.flags & FLAG.BLOCKED ? 'none' : s.flags & FLAG.SWIM ? 'water' : 'land';
	};
	const bad = [];
	const seen = new Set();
	// Where players stood while they caught fish (fishing-waters.json stands, kept on land): the grid's swim surfaces leave
	// out a city's canals and the water under a dam, so their water by them is the catches', not the grid's.
	const W = require('../tools/lib/professions/gathering/waters');
	const caught = new Set();
	for (const [map, z] of Object.entries(W.load())) for (const s of z.stands || []) if (!s.gone && !s.moved) caught.add(`${map}|${s.x}|${s.y}`);
	for (const w of waters()) {
		const map = byName[w.zone];
		for (const [x, y] of w.stands) {
			const k = `${map}|${x}|${y}`;
			if (seen.has(k)) continue;
			seen.add(k);
			const p = ctx.project.point(map, x, y, w.live ? 'l' : 'e');
			if (kind(p.c, p.wx, p.wy) !== 'land') {
				bad.push(`${w.zone} "${w.name}" ${x},${y}: not walkable land`);
				continue;
			}
			if (caught.has(k)) continue;
			let wet = false;
			for (let r = 2; r <= CAST_RANGE && !wet; r += 2) for (let a = 0; a < 16 && !wet; a++) wet = kind(p.c, p.wx + r * Math.cos((a * Math.PI) / 8), p.wy + r * Math.sin((a * Math.PI) / 8)) === 'water';
			if (!wet) bad.push(`${w.zone} "${w.name}" ${x},${y}: no water within ${CAST_RANGE} yards`);
			// Its land reaches past an islet's size (2,400 square yards in 4-yard steps): a player walks there.
			const seenLand = new Set(['0|0']);
			const queue = [[0, 0]];
			for (let q = 0; q < queue.length && seenLand.size < 150; q++) {
				const [i, j] = queue[q];
				for (const [di, dj] of [[1, 0], [-1, 0], [0, 1], [0, -1], [1, 1], [1, -1], [-1, 1], [-1, -1]]) {
					const key = `${i + di}|${j + dj}`;
					if (seenLand.has(key) || kind(p.c, p.wx + (i + di) * 4, p.wy + (j + dj) * 4) !== 'land') continue;
					seenLand.add(key);
					queue.push([i + di, j + dj]);
				}
			}
			if (seenLand.size < 150) bad.push(`${w.zone} "${w.name}" ${x},${y}: on an islet (${seenLand.size * 16} square yards)`);
		}
	}
	assert.ok(seen.size > 200, `${seen.size} stands`);
	assert.deepEqual(bad, []);
});
