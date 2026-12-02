'use strict';
// Faces the walking maps walk up that players don't (#4955): candidates for pack/joins.json's `cuts`, for review.
// From the drawn lines of a nav eval report, every stretch that climbs SEED_DEG or steeper by SEED_RISE yd or more
// is a seed. Its face is the ground our navigation grid holds there (data/local/nav4: 2.08 yd columns): the
// surfaces joined to the seed's, within REACH yd and the climb's heights, whose steepest terrain triangle is
// FACE_DEG or steeper. The walked ground (walked.js, PRIVATE input) says how players cross that face: the most
// established players who took one step up it and one step down it (the walked steps' tight voters, short
// breadcrumb lines only, by the grid's heights at both ends). A face MIN_VOTERS+ players step down and fewer step up,
// or one nobody walks with MIN_VOTERS+ walking within NEAR yd, is a candidate: a line along the face (the
// principal axis of its columns) and the band of its heights, as a cut takes them. Only counts of people and places
// go out.
//
//   faceCuts({ walked, gridDir, reports }) -> { seeds, faces: [{ id, map, a, b, z, route, seed, cells, up, down,
//     near, cut }] }

const fs = require('node:fs');
const path = require('node:path');
const F = require('./grid/format');
const { MIN_VOTERS } = require('./walked');

const SEED_DEG = 40;
const SEED_RISE = 4;
const FACE_DEG = 45;
const REACH = 30;
const NEAR = 30;
const JOIN_DZ = 6; // yd: a neighbour's surface this near in height is the same ground

function gridReader(gridDir) {
	const tiles = new Map();
	return (c, col, row) => {
		const key = `${c}/${col}_${row}`;
		if (!tiles.has(key)) {
			const f = path.join(gridDir, 'tiles', String(c), `${col}_${row}.nav.gz`);
			tiles.set(key, fs.existsSync(f) ? F.decodeTile(fs.readFileSync(f)) : null);
		}
		return tiles.get(key);
	};
}

// The stretches of a drawn line that climb SEED_DEG+ by SEED_RISE+ yd: [{ at: [x, y], z: [lo, hi], deg }]
function seedsOf(pts) {
	const out = [];
	for (let i = 1; i < pts.length; i++) {
		const [a, b] = [pts[i - 1], pts[i]];
		if (typeof a[2] !== 'number' || typeof b[2] !== 'number') continue;
		const run = Math.hypot(b[0] - a[0], b[1] - a[1]);
		const rise = b[2] - a[2];
		if (rise < SEED_RISE) continue;
		const deg = (Math.atan2(rise, run) * 180) / Math.PI;
		if (deg >= SEED_DEG && deg < 85) out.push({ at: [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2], z: [a[2], b[2]], deg: +deg.toFixed(1) });
	}
	return out;
}

function faceOf(read, walked, c, seed) {
	const G = (gi, gj) => {
		const t = read(c, Math.floor(gi / F.TILE_CELLS), Math.floor(gj / F.TILE_CELLS));
		return t && { t, k: (gj % F.TILE_CELLS) * F.TILE_CELLS + (gi % F.TILE_CELLS) };
	};
	const near = (g, z) => {
		let best = -1;
		for (let e = g.t.first[g.k]; e < g.t.first[g.k + 1]; e++) if (best < 0 || Math.abs(g.t.z[e] - z) < Math.abs(g.t.z[best] - z)) best = e;
		return best >= 0 && Math.abs(g.t.z[best] - z) <= JOIN_DZ ? best : -1;
	};
	const world = (gi, gj) => [32 * F.ADT - (gj + 0.5) * F.CELL, 32 * F.ADT - (gi + 0.5) * F.CELL];
	const s = F.cellOf(seed.at[0], seed.at[1]);
	const start = [s.col * F.TILE_CELLS + s.i, s.row * F.TILE_CELLS + s.j, (seed.z[0] + seed.z[1]) / 2];
	const lo = seed.z[0] - 10;
	const hi = seed.z[1] + 10;
	const seen = new Set();
	const cells = [];
	const stack = [start];
	let up = 0;
	let down = 0;
	while (stack.length) {
		const [gi, gj, zc] = stack.pop();
		const key = `${gi},${gj}`;
		if (seen.has(key)) continue;
		seen.add(key);
		const g = G(gi, gj);
		if (!g) continue;
		const e = near(g, zc);
		if (e < 0) continue;
		const z = g.t.z[e];
		const [x, y] = world(gi, gj);
		if (z < lo || z > hi || Math.hypot(x - seed.at[0], y - seed.at[1]) > REACH) continue;
		const steep = (g.t.tslope ? g.t.tslope[e] : g.t.slope[e]) >= FACE_DEG;
		if (!steep && cells.length) continue;
		if (steep) cells.push([x, y, z]);
		const steps = walked.steps(c, Math.floor(gi / F.TILE_CELLS), Math.floor(gj / F.TILE_CELLS));
		for (let d = 0; d < 8; d++) {
			const [di, dj] = F.DIRS[d];
			const n = G(gi + di, gj + dj);
			const ne = n ? near(n, z) : -1;
			if (ne < 0) continue;
			const dz = n.t.z[ne] - z;
			const voters = (steps.get(g.k * 8 + d) || [0, 0])[1];
			if (dz > 0.5) up = Math.max(up, voters);
			else if (dz < -0.5) down = Math.max(down, voters);
			stack.push([gi + di, gj + dj, n.t.z[ne]]);
		}
	}
	return { cells, up, down };
}

// The principal axis of the face's columns, as a line from a to b, and the band of their heights.
function lineOf(cells) {
	const n = cells.length;
	const mx = cells.reduce((s, p) => s + p[0], 0) / n;
	const my = cells.reduce((s, p) => s + p[1], 0) / n;
	let sxx = 0;
	let syy = 0;
	let sxy = 0;
	for (const [x, y] of cells) {
		sxx += (x - mx) ** 2;
		syy += (y - my) ** 2;
		sxy += (x - mx) * (y - my);
	}
	const th = 0.5 * Math.atan2(2 * sxy, sxx - syy);
	const [ux, uy] = [Math.cos(th), Math.sin(th)];
	let t0 = Infinity;
	let t1 = -Infinity;
	for (const [x, y] of cells) {
		const t = (x - mx) * ux + (y - my) * uy;
		t0 = Math.min(t0, t);
		t1 = Math.max(t1, t);
	}
	const r = (v) => +v.toFixed(1);
	const zs = cells.map((p) => p[2]);
	return {
		a: [r(mx + (t0 - F.CELL) * ux), r(my + (t0 - F.CELL) * uy)],
		b: [r(mx + (t1 + F.CELL) * ux), r(my + (t1 + F.CELL) * uy)],
		z: [Math.floor(Math.min(...zs)) - 2, Math.ceil(Math.max(...zs)) + 2],
	};
}

function faceCuts({ walked, gridDir, reports }) {
	const read = gridReader(gridDir);
	const faces = [];
	let seeds = 0;
	for (const report of reports) {
		for (const r of report.routes) {
			if (!r.result || !r.result.ok) continue;
			for (const seed of seedsOf(r.result.pts)) {
				seeds++;
				const f = faceOf(read, walked, r.map, seed);
				if (f.cells.length < 4) continue;
				const near = walked.near(r.map, seed.at[0], seed.at[1], NEAR, 'ground');
				const cut = f.up < MIN_VOTERS && (f.down >= MIN_VOTERS || near >= MIN_VOTERS);
				faces.push({ id: `${r.id}-face`, map: r.map, ...lineOf(f.cells), route: r.id, seed, cells: f.cells.length, up: f.up, down: f.down, near, cut });
			}
		}
	}
	return { seeds, faces };
}

module.exports = { faceCuts, seedsOf, lineOf, SEED_DEG, FACE_DEG };
