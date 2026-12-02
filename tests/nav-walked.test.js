'use strict';
// The walked ground's reader (tools/lib/nav/walked.js) on a small folder in forge record walked's format: a drawn
// line's share on walked ground and its stretches nobody walks (nav eval --walked).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const { tmpdir } = require('./helpers/tmp');
const { openWalked, lineCover } = require('../tools/lib/nav/walked');
const { cellOf, COLUMNS } = require('../tools/lib/nav/grid/format');

// One tile of continent 0 whose ground layer counts `voters` along wx = -10 from wy -10 to wy -150, and one step east
// (DIRS[0]) at wy -50 that `voters` took on short lines.
function walkedDir(voters) {
	const dir = tmpdir('polestar-walked-');
	const { col, row } = cellOf(-10, -10);
	const ground = new Uint8Array(COLUMNS);
	for (let wy = -10; wy >= -150; wy -= 1) {
		const k = cellOf(-10, wy);
		ground[k.j * 256 + k.i] = voters;
	}
	const head = Buffer.alloc(16);
	head.write('PSWK', 0, 'latin1');
	head.writeUInt32LE(3, 4);
	head.writeUInt32LE(0, 8);
	head.writeUInt16LE(col, 12);
	head.writeUInt16LE(row, 14);
	const s = cellOf(-10, -50);
	const steps = Buffer.alloc(9);
	steps.writeUInt32LE(1, 0);
	steps.writeUInt16LE(s.j * 256 + s.i, 4);
	steps[6] = 0;
	steps[7] = voters;
	steps[8] = voters;
	const raw = Buffer.concat([head, ground, new Uint8Array(COLUMNS), new Uint8Array(COLUMNS), new Uint8Array(COLUMNS), steps]);
	fs.mkdirSync(path.join(dir, '0'));
	fs.writeFileSync(path.join(dir, '0', `${col}_${row}.walk.gz`), zlib.gzipSync(raw));
	fs.writeFileSync(path.join(dir, 'index.json'), JSON.stringify({ format: 1, countedVoters: voters, continents: { 0: [`${col}_${row}`] } }));
	return dir;
}

test('a line walked by 3+ people for half its length is half on walked ground, the rest one stretch nobody walks', () => {
	const w = openWalked(walkedDir(3));
	const line = [[-10, -10, 0], [-10, -300, 0]];
	const r = lineCover(w, 0, line);
	assert.equal(Math.round(r.yards), 290);
	// walked ground reaches wy -150, and 10 yd past it counts as near it
	assert.ok(Math.abs(r.covered - 150) <= 4, `covered ${r.covered}`);
	assert.equal(r.unwalked.length, 1);
	assert.ok(Math.abs(r.unwalked[0].yards - 140) <= 4, `stretch ${r.unwalked[0].yards}`);
	assert.ok(r.unwalked[0].from[1] < -155 && r.unwalked[0].from[1] > -165, `from ${r.unwalked[0].from}`);
});

test('two people are a lead, not walked ground: the whole line is a stretch nobody walks', () => {
	const w = openWalked(walkedDir(2));
	const r = lineCover(w, 0, [[-10, -10, 0], [-10, -300, 0]]);
	assert.equal(r.covered, 0);
	assert.equal(r.unwalked.length, 1);
	assert.equal(r.unwalked[0].yards, 290);
});

test('a step people took between two columns reads either way, never across a column or within one', () => {
	const w = openWalked(walkedDir(3));
	const CELL = 1600 / 3 / 256;
	// east is wy decreasing: from the step's column to the next one west of it in wy
	assert.equal(w.tightStep(0, -10, -50, -10, -50 - CELL), 3);
	assert.equal(w.tightStep(0, -10, -50 - CELL, -10, -50), 3, 'the other way');
	assert.equal(w.tightStep(0, -10, -50, -10, -50 - 2 * CELL), 0, 'two columns over');
	assert.equal(w.tightStep(0, -10, -50, -10, -50.1), 0, 'one column');
});

test('a folder without walked ground reads as none', () => {
	assert.equal(openWalked(tmpdir('polestar-walked-none-')), null);
});

// joinCandidates on a hand-made check (nav walked joins): which steps the maps don't make become step joins.
test('a step join only where 5+ people step both ways between single floors the maps keep apart, one per place', () => {
	const { joinCandidates } = require('../tools/lib/nav/walked-joins');
	const cellYards = 1600 / 3 / 128;
	const centre = (ci, cj) => [17066.67 - (cj + 0.5) * cellYards, 17066.67 - (ci + 0.5) * cellYards];
	const step = (ci, over) => ({ c: 0, ci, cj: 4000, di: 1, dj: 0, voters: 9, tight: 6, back: 6, r: 0, na: 1, nb: 1, za: 50, zb: 51, ...over });
	const check = {
		cellYards,
		centre,
		cells: [],
		steps: [
			step(4000), // joins
			step(4001, { r: 1 }), // the maps walk it
			step(4100, { na: 2 }), // a stacked cell: which floor players walk the recordings can't say
			step(4200, { back: 4 }), // fewer than 5 the other way
			step(4300, { zb: 60 }), // a 10 yd rise over 4 yd: steeper than the walk slope
		],
	};
	const { joins, places } = joinCandidates(check);
	assert.equal(joins.length, 1);
	assert.equal(joins[0].kind, 'step');
	assert.equal(joins[0].people, 6);
	assert.deepEqual([joins[0].a[2], joins[0].b[2]], [50, 51]);
	// every place the maps disagree with is listed, joined or not
	assert.equal(places.length, 4);
});

test('a face cut: a drawn climb of 40 degrees or more by 4 yd is a seed, and the cut runs along the face', () => {
	const { seedsOf, lineOf } = require('../tools/lib/nav/walked-cuts');
	// 10 yd at 3 yd up (17 deg), 5 yd at 6 yd up (50 deg), 3 yd at 3 yd up (45 deg but under 4 yd), a fall
	const seeds = seedsOf([[0, 0, 0], [10, 0, 3], [15, 0, 9], [18, 0, 12], [18, 0, 2]]);
	assert.deepEqual(seeds.map((s) => [s.at, s.z, Math.round(s.deg)]), [[[12.5, 0], [3, 9], 50]]);
	// a face whose columns run along y at x 0 to 2: the line runs along y, past its ends by a column, over its heights
	const cells = [];
	for (let y = 0; y <= 20; y += 2) cells.push([0, y, 10], [2, y, 14]);
	const line = lineOf(cells);
	assert.ok(Math.abs(line.a[0] - 1) < 0.2 && Math.abs(line.b[0] - 1) < 0.2, JSON.stringify(line));
	assert.ok(Math.min(line.a[1], line.b[1]) < 0 && Math.max(line.a[1], line.b[1]) > 20);
	assert.deepEqual(line.z, [8, 16]);
});
