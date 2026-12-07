'use strict';
// The walked ground (`forge record walked`, docs/forge/nav.md "Walked ground"): per column of the walking grid
// (2.08 yd, grid/format.js) the established players who walked it. PRIVATE input: the folder lives outside the
// checkout; what reads it here publishes aggregates only (shares of a line's yards, counts of places).
//
//   const w = openWalked(dir)            null when dir has no index.json
//   w.dir, w.index                       the folder, its index.json (what was read and counted)
//   w.at(c, wx, wy) -> { ground, tight, door, subzone }   voters at the point's column (zeros off the walked tiles)
//   w.cell(wx, wy) -> [gi, gj] the point's column; w.voters(c, gi, gj, layer) its voters on a layer; w.tile(c, col, row)
//     a walked tile ({ ground, tight, door, subzone: voters per column, row-major by j; steps }), null off the walked tiles
//   w.near(c, wx, wy, R, layer = 'ground') -> the most voters of a column within R yd
//   w.steps(c, col, row) -> Map(k * 8 + direction -> [voters, tight voters]) of a tile
//   w.tightStep(c, x1, y1, x2, y2) -> the voters who stepped between the two points' columns (neighbours) on short
//     breadcrumb lines, either way; 0 for one column or columns apart
//   lineCover(w, c, pts, { R, min }) -> { yards, covered, unwalked: [{ yards, from, to }] }: how much of a drawn
//     line lies within R yd of a column min+ voters walked, and its stretches of UNWALKED_RUN yd or more nobody did

const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const { ADT, CELL, TILE_CELLS, COLUMNS, DIRS } = require('./grid/format');

const MAGIC = 0x4b575350; // "PSWK" little-endian
const VERSION = 3;
const MIN_VOTERS = 3; // the quorum (forge record learn's minVoters): fewer is a lead, never proof
const UNWALKED_RUN = 60; // yd of a line with no walked column near it that make a stretch

function decodeTile(buf) {
	const raw = zlib.gunzipSync(buf);
	const dv = new DataView(raw.buffer, raw.byteOffset, raw.byteLength);
	if (dv.getUint32(0, true) !== MAGIC) throw new Error('not a walked tile');
	const version = dv.getUint32(4, true);
	if (version !== VERSION) throw new Error(`walked tile version ${version}, expected ${VERSION}`);
	const t = { c: dv.getUint32(8, true), col: dv.getUint16(12, true), row: dv.getUint16(14, true) };
	let o = 16;
	t.ground = raw.subarray(o, (o += COLUMNS));
	t.tight = raw.subarray(o, (o += COLUMNS));
	t.door = raw.subarray(o, (o += COLUMNS));
	t.subzone = raw.subarray(o, (o += COLUMNS));
	// The steps are decoded on first use: a sweep over the whole world reads the voters of every tile and the steps
	// of few (a tile's steps can be 100,000 entries).
	const n = dv.getUint32(o, true);
	const at = o + 4;
	let steps = null;
	Object.defineProperty(t, 'steps', {
		enumerable: true,
		get() {
			if (!steps) {
				steps = new Map();
				for (let x = 0, p = at; x < n; x++, p += 5) steps.set(dv.getUint16(p, true) * 8 + raw[p + 2], [raw[p + 3], raw[p + 4]]);
			}
			return steps;
		},
	});
	return t;
}

function openWalked(dir) {
	const indexFile = path.join(dir, 'index.json');
	if (!fs.existsSync(indexFile)) return null;
	const index = JSON.parse(fs.readFileSync(indexFile, 'utf8'));
	const have = new Set();
	for (const [c, names] of Object.entries(index.continents || {})) for (const n of names) have.add(`${c}/${n}`);
	const tiles = new Map();
	const tile = (c, col, row) => {
		const key = `${c}/${col}_${row}`;
		if (!tiles.has(key)) tiles.set(key, have.has(key) ? decodeTile(fs.readFileSync(path.join(dir, String(c), `${col}_${row}.walk.gz`))) : null);
		return tiles.get(key);
	};
	const cell = (wx, wy) => [Math.floor((32 * ADT - wy) / CELL), Math.floor((32 * ADT - wx) / CELL)];
	const voters = (c, gi, gj, layer) => {
		const t = tile(c, Math.floor(gi / TILE_CELLS), Math.floor(gj / TILE_CELLS));
		return t ? t[layer][(gj % TILE_CELLS) * TILE_CELLS + (gi % TILE_CELLS)] : 0;
	};
	return {
		dir,
		index,
		cell,
		tile,
		voters,
		at(c, wx, wy) {
			const [gi, gj] = cell(wx, wy);
			return { ground: voters(c, gi, gj, 'ground'), tight: voters(c, gi, gj, 'tight'), door: voters(c, gi, gj, 'door'), subzone: voters(c, gi, gj, 'subzone') };
		},
		near(c, wx, wy, R, layer = 'ground') {
			const [gi, gj] = cell(wx, wy);
			const r = Math.ceil(R / CELL);
			let best = 0;
			for (let di = -r; di <= r; di++) {
				for (let dj = -r; dj <= r; dj++) {
					if ((di * di + dj * dj) * CELL * CELL > R * R) continue;
					best = Math.max(best, voters(c, gi + di, gj + dj, layer));
				}
			}
			return best;
		},
		steps(c, col, row) {
			const t = tile(c, col, row);
			return t ? t.steps : new Map();
		},
		tightStep(c, x1, y1, x2, y2) {
			const [gi, gj] = cell(x1, y1);
			const [hi, hj] = cell(x2, y2);
			const di = hi - gi;
			const dj = hj - gj;
			if ((!di && !dj) || Math.abs(di) > 1 || Math.abs(dj) > 1) return 0;
			const one = (i, j, a, b) => {
				const t = tile(c, Math.floor(i / TILE_CELLS), Math.floor(j / TILE_CELLS));
				const d = DIRS.findIndex(([x, y]) => x === a && y === b);
				const e = t && t.steps.get(((j % TILE_CELLS) * TILE_CELLS + (i % TILE_CELLS)) * 8 + d);
				return e ? e[1] : 0;
			};
			return Math.max(one(gi, gj, di, dj), one(hi, hj, -di, -dj));
		},
	};
}

// A drawn line's points [[wx, wy, z], ...] on continent c, sampled every 2 yd.
function lineCover(w, c, pts, { R = 10, min = MIN_VOTERS } = {}) {
	let yards = 0;
	let covered = 0;
	const unwalked = [];
	let run = 0;
	let from = null;
	const close = (to) => {
		if (run >= UNWALKED_RUN) unwalked.push({ yards: Math.round(run), from, to });
		run = 0;
	};
	for (let i = 1; i < pts.length; i++) {
		const [ax, ay] = pts[i - 1];
		const [bx, by] = pts[i];
		const d = Math.hypot(bx - ax, by - ay);
		const n = Math.max(1, Math.ceil(d / 2));
		for (let k = 0; k < n; k++) {
			const x = ax + ((bx - ax) * (k + 0.5)) / n;
			const y = ay + ((by - ay) * (k + 0.5)) / n;
			const l = d / n;
			yards += l;
			if (w.near(c, x, y, R) >= min) {
				covered += l;
				close([+x.toFixed(1), +y.toFixed(1)]);
			} else {
				if (!run) from = [+x.toFixed(1), +y.toFixed(1)];
				run += l;
			}
		}
	}
	close(pts.length ? [+pts[pts.length - 1][0].toFixed(1), +pts[pts.length - 1][1].toFixed(1)] : null);
	return { yards, covered, unwalked };
}

module.exports = { openWalked, decodeTile, lineCover, MIN_VOTERS, UNWALKED_RUN };
