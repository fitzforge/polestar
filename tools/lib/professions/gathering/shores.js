'use strict';
// Fishing stands from the walking grid (fishing-waters.json `shores`): per zone map, walkable land within cast range
// of fishable water, where the fishing guides' arrow leads (Fitz, try12: "the arrow must point at a fishing stand,
// never the middle of the lake").
//
// Around each seed (a recorded stand, a fishing pool's spawn, a water-named subzone's track point) the grid is
// sampled every CELL yards out to SEED_RADIUS: a sample is water where the grid's surface there is a swim surface
// (nav grid FLAG.SWIM), land where it is walkable and not swum. A land sample with water within CAST yards is a shore
// point. Each map's shore points are thinned to one per SPACING yards. Seeds far from any water (a track point on the
// road) give none, nor does an islet (land of fewer than ISLET cells, all round by water: the Scuttle Coast's rock
// 250 yards out at sea), which no player walks to.

const { FLAG } = require('../../nav/grid/format');

const CELL = 4;
const SEED_RADIUS = 48;
const CAST = 12;
const SPACING = 20;
const SNAP = 2.5;
const ISLET = 150;

// World point -> map percent in the frame `project.point` uses for map (Era where the map has Era bounds, else live).
function toMap(project, map, wx, wy) {
	const b = project.bounds(map);
	const x = ((wy - b.left) / (b.right - b.left)) * 100;
	const y = ((wx - b.top) / (b.bottom - b.top)) * 100;
	return [Math.round(x * 100) / 100, Math.round(y * 100) / 100];
}

// seeds: { <map>: [pt] } (project.point's: c, wx, wy); nav: the walking grid (nav/router.js open().nav).
// -> { <map>: [[x, y], …] } in the map's frame.
function shores(seeds, project, nav) {
	const kind = new Map(); // `${c}|${gx}|${gy}` -> 0 none, 1 land, 2 water
	const classify = (c, gx, gy) => {
		const k = `${c}|${gx}|${gy}`;
		let v = kind.get(k);
		if (v !== undefined) return v;
		const s = nav.snap({ c, wx: (gx + 0.5) * CELL, wy: (gy + 0.5) * CELL, radius: SNAP });
		v = !s || s.flags & FLAG.BLOCKED ? 0 : s.flags & FLAG.SWIM ? 2 : 1;
		kind.set(k, v);
		return v;
	};
	// Whether land cell (gx, gy) lies on an islet: its land (8 ways round) holds fewer than ISLET cells. Every cell a
	// search reaches shares its answer.
	const islet = new Map(); // `${c}|${gx}|${gy}` -> true islet, false mainland
	const onIslet = (c, gx, gy) => {
		const k0 = `${c}|${gx}|${gy}`;
		if (islet.has(k0)) return islet.get(k0);
		const seen = new Set([k0]);
		const queue = [[gx, gy]];
		let big = false;
		for (let q = 0; q < queue.length && !big; q++) {
			const [x, y] = queue[q];
			for (let ex = -1; ex <= 1 && !big; ex++) {
				for (let ey = -1; ey <= 1 && !big; ey++) {
					const k = `${c}|${x + ex}|${y + ey}`;
					if (seen.has(k) || classify(c, x + ex, y + ey) !== 1) continue;
					if (islet.has(k)) big = !islet.get(k);
					seen.add(k);
					queue.push([x + ex, y + ey]);
					if (seen.size >= ISLET) big = true;
				}
			}
		}
		for (const k of seen) islet.set(k, !big);
		return !big;
	};
	const R = Math.ceil(SEED_RADIUS / CELL);
	const r = Math.ceil(CAST / CELL);
	const out = {};
	for (const [map, pts] of Object.entries(seeds)) {
		const found = new Map();
		const search = (p) => {
			const gx0 = Math.floor(p.wx / CELL);
			const gy0 = Math.floor(p.wy / CELL);
			for (let dx = -R; dx <= R; dx++) {
				for (let dy = -R; dy <= R; dy++) {
					if (dx * dx + dy * dy > R * R) continue;
					const gx = gx0 + dx;
					const gy = gy0 + dy;
					const k = `${gx}|${gy}`;
					if (found.has(k) || classify(p.c, gx, gy) !== 1) continue;
					// Solid ground: no water in the cells round it (a stand never on the waterline, where a yard decides).
					let solid = true;
					for (let ex = -1; ex <= 1 && solid; ex++) for (let ey = -1; ey <= 1 && solid; ey++) if (classify(p.c, gx + ex, gy + ey) === 2) solid = false;
					let wet = false;
					if (solid) for (let ex = -r; ex <= r && !wet; ex++) for (let ey = -r; ey <= r && !wet; ey++) if (ex * ex + ey * ey <= r * r && classify(p.c, gx + ex, gy + ey) === 2) wet = true;
					found.set(k, wet && !onIslet(p.c, gx, gy) ? { c: p.c, wx: (gx + 0.5) * CELL, wy: (gy + 0.5) * CELL } : null);
				}
			}
		};
		for (const p of pts) search(p);
		const kept = [];
		for (const s of found.values()) if (s && !kept.some((q) => (q.wx - s.wx) ** 2 + (q.wy - s.wy) ** 2 < SPACING * SPACING)) kept.push(s);
		if (kept.length) out[map] = kept.map((s) => toMap(project, Number(map), s.wx, s.wy)).sort((a, b) => a[0] - b[0] || a[1] - b[1]);
	}
	return out;
}

// A recorded stand (where a player stood while catching fish) as the grid sees it: kept where it is walkable land (a
// canal or a dam the grid's swim surfaces leave out is still where the fish were caught); a stand the grid puts on
// the water (a dock or pier the grid leaves out) moves to the nearest shore point within MOVE_YARDS, else goes.
// -> [x, y] (the stand to use) or null
const MOVE_YARDS = 30;
function checkStand(project, nav, map, s, shorePts) {
	const p = project.point(Number(map), s.x, s.y, s.f || 'e');
	const q = nav.snap({ c: p.c, wx: p.wx, wy: p.wy, radius: SNAP });
	if (q && !(q.flags & FLAG.BLOCKED) && !(q.flags & FLAG.SWIM)) return [s.x, s.y];
	let best = null;
	for (const [x, y] of shorePts || []) {
		const q = project.point(Number(map), x, y, s.f || 'e');
		const d = Math.hypot(q.wx - p.wx, q.wy - p.wy);
		if (q.c === p.c && d <= MOVE_YARDS && (!best || d < best.d)) best = { d, x, y };
	}
	return best ? [best.x, best.y] : null;
}

module.exports = { shores, checkStand, toMap, CAST, SPACING };
