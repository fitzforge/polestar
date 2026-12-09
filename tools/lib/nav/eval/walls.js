'use strict';
// `nav eval --walls`: a drawn line checked on our grid at its own resolution (2.08 yd columns, data/local/nav4), the
// way a player walking the line would find it. The route line and the arrow draw straight segments between the
// router's kept points; on the router's 4.17 yd cells those segments can clip a wall, a door frame or a stair edge.
//
//   tight(g, a, b, opening) -> { walls, modelWalls, opened, voids, at, modelAt }   one straight piece [x, y, z] -> [x, y, z] on an
//     AreaGraph-shaped g (city/graph.js: colIndex, colNodes, nz, nflags, search, d). Samples every STEP yd, each on its
//     column's surface: the one within CLIMB of the previous sample's surface nearest the chord's height, else the
//     nearest within DZ of the chord. Two consecutive samples on different surfaces that the grid does not join within
//     2 x their distance + 2 yd (its links: walk, steps, stairs, falls, lifts) are a wall: through a wall, or onto
//     another floor with no stair, door, lift or fall. modelWalls: those where either side is a model surface
//     (FLAG.WMO: a building, a cave, a city). A sample with no surface near the chord is void (it is never a wall).
//     opening(x, y, px, py): true where players walk through (openingOf: a recorded door, or a step from the previous
//     sample (px, py) players take); a wall there is a way the grid closes (a doorway whose frame is lower than the
//     grid's agent, a door or a partition it models shut), counted in opened, not walls.
//   onGrid(gridDir, c, a, b, opening) -> tight on the grid round that piece
//   lineWalls(gridDir, c, pts, opening) -> { segments, walls, modelWalls, opened, wallAt, modelWallAt }   segments:
//     the drawn segments judged (both ends with a height, 0.5 yd or longer: a lift ride or a fall is drawn in place);
//     walls, modelWalls: the segments with at least one wall (of that kind); opened: with one at a recorded door
//   doors(gridDir, c, pts, indoor, opening) -> { crossings, misses, missAt, recorded, exits, exitMisses }   every place the line passes
//     between indoor and outdoor ground (indoor(c, x, y, z): metrics.js indoorLayer, capitals apart), 1 yd samples;
//     a miss is one whose 4 yd either side (tight) holds a wall: the line goes in or out through a wall, not a door.
//     recorded: the crossings within OPEN_YD of a recorded door (never a miss).
//   openingOf(walked, c) -> opening(x, y, px, py) for map c, or null without walked ground: a column within OPEN_YD
//     where 3+ established players went in or out (the walked ground's door layer: the indoors flag flipped; or its
//     subzone layer: the subzone changed), or a step from (px, py) to (x, y) between neighbouring columns 3+ of them
//     took on short breadcrumb lines (a line that short can't cut a wall's corner)
// The grid is read per piece of at most PIECE yd with PAD yd round it, so a 7 km walk needs no 7 km graph.

const STEP = 2; // yd between samples
const CLIMB = 2.5; // yd: a sample stays on the previous sample's surface this near (a 2 yd step up a 50 deg slope)
const DZ = 3; // yd: else a surface this near the chord's height
const PIECE = 40; // yd: a long segment is judged in pieces this long
const PAD = 24; // yd of grid round a piece
const DOOR = 4; // yd either side of an indoor/outdoor crossing
const OPEN_YD = 3; // yd from a recorded door that a wall or a crossing counts as through it
const WMO = 2; // grid/format.js FLAG.WMO

function tight(g, a, b, opening = null) {
	const L = Math.hypot(b[0] - a[0], b[1] - a[1]);
	const n = Math.max(1, Math.ceil(L / STEP));
	const bound = 2 * (L / n) + 2;
	let prev = -1;
	let px = null;
	let py = null;
	const out = { walls: 0, modelWalls: 0, opened: 0, voids: 0, at: null, modelAt: null };
	for (let k = 0; k <= n; k++) {
		const t = k / n;
		const x = a[0] + (b[0] - a[0]) * t;
		const y = a[1] + (b[1] - a[1]) * t;
		const chord = a[2] + (b[2] - a[2]) * t;
		const ci = g.colIndex(x, y);
		if (ci < 0) continue;
		const nodes = g.colNodes(ci);
		let best = -1;
		const nearer = (v) => best < 0 || Math.abs(g.nz[v] - chord) < Math.abs(g.nz[best] - chord);
		if (prev >= 0) for (const v of nodes) if (Math.abs(g.nz[v] - g.nz[prev]) <= CLIMB && nearer(v)) best = v;
		if (best < 0) for (const v of nodes) if (Math.abs(g.nz[v] - chord) <= DZ && nearer(v)) best = v;
		if (best < 0) {
			out.voids++;
			prev = -1;
			continue;
		}
		if (prev >= 0 && prev !== best) {
			g.search([[prev, 0]], [best], { bound });
			if (!(g.d(best) <= bound) && opening && opening(x, y, px, py)) out.opened++;
			else if (!(g.d(best) <= bound)) {
				const where = [+x.toFixed(1), +y.toFixed(1), +g.nz[best].toFixed(1)];
				out.walls++;
				if (!out.at) out.at = where;
				if ((g.nflags[prev] | g.nflags[best]) & WMO) {
					out.modelWalls++;
					if (!out.modelAt) out.modelAt = where;
				}
			}
		}
		prev = best;
		px = x;
		py = y;
	}
	return out;
}

// Decoded grid tiles, the most recently used TILES of them (a tile is read and decoded once, not once per piece).
const TILES = 48;
const cache = { dir: null, map: new Map() };
function tilesOf(gridDir) {
	if (cache.dir !== gridDir) Object.assign(cache, { dir: gridDir, map: new Map() });
	const m = cache.map;
	return {
		has: (k) => m.has(k),
		get(k) {
			const v = m.get(k);
			m.delete(k);
			m.set(k, v);
			return v;
		},
		set(k, v) {
			m.set(k, v);
			if (m.size > TILES) m.delete(m.keys().next().value);
		},
	};
}

// The grid round a piece (city/graph.js's AreaGraph), then tight on it.
function onGrid(gridDir, c, a, b, opening = null) {
	const { AreaGraph } = require('../city/graph');
	const g = new AreaGraph(
		{ c, wxMin: Math.min(a[0], b[0]) - PAD, wxMax: Math.max(a[0], b[0]) + PAD, wyMin: Math.min(a[1], b[1]) - PAD, wyMax: Math.max(a[1], b[1]) + PAD },
		{ grid: gridDir, tiles: tilesOf(gridDir) },
	);
	return tight(g, a, b, opening);
}

const at = (a, b, t) => [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t];

function lineWalls(gridDir, c, pts, opening = null) {
	const out = { segments: 0, walls: 0, modelWalls: 0, opened: 0, wallAt: null, modelWallAt: null };
	for (let i = 1; i < pts.length; i++) {
		const a = pts[i - 1];
		const b = pts[i];
		if (typeof a[2] !== 'number' || typeof b[2] !== 'number') continue;
		const L = Math.hypot(b[0] - a[0], b[1] - a[1]);
		if (L < 0.5) continue;
		out.segments++;
		const n = Math.max(1, Math.ceil(L / PIECE));
		let walls = 0;
		let model = 0;
		let opened = 0;
		for (let k = 0; k < n; k++) {
			const r = onGrid(gridDir, c, at(a, b, k / n), at(a, b, (k + 1) / n), opening);
			walls += r.walls;
			model += r.modelWalls;
			opened += r.opened;
			if (r.at && !out.wallAt) out.wallAt = r.at;
			if (r.modelAt && !out.modelWallAt) out.modelWallAt = r.modelAt;
		}
		if (walls) out.walls++;
		if (model) out.modelWalls++;
		if (opened) out.opened++;
	}
	return out;
}

function doors(gridDir, c, pts, indoor, opening = null) {
	const samples = [];
	for (let i = 1; i < pts.length; i++) {
		const a = pts[i - 1];
		const b = pts[i];
		if (typeof a[2] !== 'number' || typeof b[2] !== 'number') continue;
		const n = Math.max(1, Math.ceil(Math.hypot(b[0] - a[0], b[1] - a[1])));
		for (let k = samples.length ? 1 : 0; k <= n; k++) {
			const p = at(a, b, k / n);
			samples.push({ p, inside: indoor(c, p[0], p[1], p[2]) });
		}
	}
	const out = { crossings: 0, misses: 0, missAt: [], recorded: 0, exits: 0, exitMisses: 0 };
	let last = -1;
	for (let k = 0; k < samples.length; k++) {
		if (samples[k].inside === null) continue;
		if (last >= 0 && samples[k].inside !== samples[last].inside) {
			out.crossings++;
			const exit = samples[last].inside;
			if (exit) out.exits++;
			const lo = samples[Math.max(0, k - DOOR)].p;
			const hi = samples[Math.min(samples.length - 1, k + DOOR)].p;
			const mid = samples[k].p;
			if (opening && opening(mid[0], mid[1])) out.recorded++;
			else if (onGrid(gridDir, c, lo, mid, opening).walls || onGrid(gridDir, c, mid, hi, opening).walls) {
				out.misses++;
				if (exit) out.exitMisses++;
				out.missAt.push(mid.map((v) => +v.toFixed(1)));
			}
		}
		last = k;
	}
	return out;
}

function openingOf(walked, c) {
	if (!walked) return null;
	const { MIN_VOTERS } = require('../walked');
	return (x, y, px = null, py = null) =>
		walked.near(c, x, y, OPEN_YD, 'door') >= MIN_VOTERS ||
		walked.near(c, x, y, OPEN_YD, 'subzone') >= MIN_VOTERS ||
		(px !== null && walked.tightStep(c, px, py, x, y) >= MIN_VOTERS);
}

module.exports = { tight, onGrid, lineWalls, doors, openingOf, OPEN_YD };
