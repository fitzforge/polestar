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

// One tile of continent 0 whose ground layer counts `voters` along wx = -10 from wy -10 to wy -150.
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
	head.writeUInt32LE(1, 4);
	head.writeUInt32LE(0, 8);
	head.writeUInt16LE(col, 12);
	head.writeUInt16LE(row, 14);
	const raw = Buffer.concat([head, ground, new Uint8Array(COLUMNS), new Uint8Array(COLUMNS), Buffer.alloc(4)]);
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

test('a folder without walked ground reads as none', () => {
	assert.equal(openWalked(tmpdir('polestar-walked-none-')), null);
});
