'use strict';
// `nav walked joins`: where players walk and the walking maps don't (the walked ground, tools/lib/nav/walked.js,
// against a Polestar_Nav folder's maps through the router: nav eval's harness `walkcheck`), as candidate grid joins
// (rust/crates/forge-nav/src/pack/joins.json's format) for review. PRIVATE input (the walked ground); the output names
// places on our maps and counts of people only, as joins.json does.
//
//   checkWalked({ walked, navDir, maps, lua, log }) -> { cellYards, cells: [...], steps: [...] }
//     cells: every map cell (the maps' own, PACK.json `cells` per ADT tile) MIN_VOTERS+ people walked on tight lines,
//     { c, ci, cj, voters, r }; steps: every step between neighbouring such cells MIN_VOTERS+ of them took,
//     { c, ci, cj, di, dj, voters, tight, back, r, na, nb, za, zb } (back: the voters of the opposite step; r, na, nb,
//     za, zb as walkcheck answers). Counts per map cell are the most of its grid columns' (a lower bound of its people).
//   joinCandidates(check, { zoneName, people = JOIN_PEOPLE }) -> { joins: [...], places: [...] }
//     a "step" join (both ways, drawn straight) for each place (PLACE_YD) where the maps make no move that
//     `people`+ players took both ways on tight lines, rising no steeper than the walk slope: the busiest step there.
//     Only between cells with one floor each on the maps (the recordings carry no height: in a stacked cell they
//     can't say which floor players walk; those places are listed, for the floors' work).
//     places: every place the maps disagree with the walks (no floor, no move), for the report.

const fs = require('node:fs');
const path = require('node:path');
const { ADT, TILE_CELLS, DIRS } = require('./grid/format');
const { decodeTile, MIN_VOTERS } = require('./walked');
const { runQueries } = require('./eval/run');

const JOIN_PEOPLE = 5; // joins.json counts 5+ people where it counts them (#2996)
const PLACE_YD = 24; // the disagreements of one place
const WALK_SLOPE = Math.tan((50 * Math.PI) / 180); // the walk's steepest climb (pack: 50 degrees)
const BATCH = 4000; // steps per harness query

// The maps' cells per ADT tile (their PACK.json); our grid's columns are 256 per tile.
function mapCells(navDir) {
	const pack = JSON.parse(fs.readFileSync(path.join(navDir, 'PACK.json'), 'utf8'));
	return pack.cells;
}

function checkWalked({ walked, navDir, maps = [0, 1], lua, log = () => {} }) {
	const cells = mapCells(navDir);
	const per = TILE_CELLS / cells; // grid columns per map cell
	const cellYards = ADT / cells;
	const byCell = new Map();
	const steps = new Map();
	for (const c of maps) {
		for (const name of walked.index.continents[String(c)] || []) {
			const [col, row] = name.split('_').map(Number);
			const t = decodeTile(fs.readFileSync(path.join(walked.dir, String(c), `${name}.walk.gz`)));
			for (let k = 0; k < TILE_CELLS * TILE_CELLS; k++) {
				if (t.tight[k] < MIN_VOTERS) continue;
				const ci = Math.floor((col * TILE_CELLS + (k % TILE_CELLS)) / per);
				const cj = Math.floor((row * TILE_CELLS + Math.floor(k / TILE_CELLS)) / per);
				const key = `${c}:${ci}:${cj}`;
				const e = byCell.get(key);
				if (!e) byCell.set(key, { c, ci, cj, voters: t.tight[k] });
				else e.voters = Math.max(e.voters, t.tight[k]);
			}
			for (const [x, [v, tv]] of t.steps) {
				if (v < MIN_VOTERS) continue;
				const k = x >> 3;
				const d = x & 7;
				const gi = col * TILE_CELLS + (k % TILE_CELLS);
				const gj = row * TILE_CELLS + Math.floor(k / TILE_CELLS);
				const [a, b] = [Math.floor(gi / per), Math.floor(gj / per)];
				const di = Math.floor((gi + DIRS[d][0]) / per) - a;
				const dj = Math.floor((gj + DIRS[d][1]) / per) - b;
				if (!di && !dj) continue;
				const key = `${c}:${a}:${b}:${di}:${dj}`;
				const e = steps.get(key);
				if (!e) steps.set(key, { c, ci: a, cj: b, di, dj, voters: v, tight: tv });
				else {
					e.voters = Math.max(e.voters, v);
					e.tight = Math.max(e.tight, tv);
				}
			}
		}
	}
	// steps between tight-walked cells only (a long breadcrumb line can cut a corner), each with its way back
	const list = [];
	for (const s of steps.values()) {
		if (!byCell.has(`${s.c}:${s.ci}:${s.cj}`) || !byCell.has(`${s.c}:${s.ci + s.di}:${s.cj + s.dj}`)) continue;
		const back = steps.get(`${s.c}:${s.ci + s.di}:${s.cj + s.dj}:${-s.di}:${-s.dj}`);
		s.back = back ? back.tight : 0;
		list.push(s);
	}
	const centre = (ci, cj) => [32 * ADT - (cj + 0.5) * cellYards, 32 * ADT - (ci + 0.5) * cellYards];
	const items = [...[...byCell.values()].map((e) => ({ kind: 'cell', e })), ...list.map((e) => ({ kind: 'step', e }))];
	// by place, so each cluster decodes once
	items.sort((p, q) => p.e.c - q.e.c || (p.e.ci >> 5) - (q.e.ci >> 5) || (p.e.cj >> 5) - (q.e.cj >> 5) || p.e.ci - q.e.ci || p.e.cj - q.e.cj);
	const queries = [];
	for (let i = 0; i < items.length; i += BATCH) {
		const byMap = new Map();
		for (const it of items.slice(i, i + BATCH)) {
			if (!byMap.has(it.e.c)) byMap.set(it.e.c, []);
			byMap.get(it.e.c).push(it);
		}
		for (const [c, part] of byMap) {
			const id = `${i}:${c}`;
			const pts = [];
			part.forEach((it, j) => {
				const [x1, y1] = centre(it.e.ci, it.e.cj);
				const [x2, y2] = it.kind === 'cell' ? [x1, y1] : centre(it.e.ci + it.e.di, it.e.cj + it.e.dj);
				pts.push(+x1.toFixed(2), +y1.toFixed(2), +x2.toFixed(2), +y2.toFixed(2));
				it.at = [id, j];
			});
			queries.push({ type: 'walkcheck', id, map: c, pts });
		}
	}
	log(`nav walked: ${byCell.size} cells and ${list.length} steps walked by ${MIN_VOTERS}+ people, ${queries.length} harness queries`);
	const { results } = runQueries({ navDir, lua, queries });
	const res = new Map(results.map((r) => [r.id, r]));
	for (const it of items) {
		const r = res.get(it.at[0]);
		const j = it.at[1];
		it.e.r = r.r[j];
		if (it.kind === 'step') {
			it.e.na = r.na[j];
			it.e.nb = r.nb[j];
			it.e.za = r.za[j] === false ? null : r.za[j];
			it.e.zb = r.zb[j] === false ? null : r.zb[j];
		}
	}
	return { cellYards, centre, cells: [...byCell.values()], steps: list };
}

function joinCandidates(check, { zoneName = () => null, people = JOIN_PEOPLE } = {}) {
	const { centre, cellYards } = check;
	const places = new Map();
	const place = (c, x, y) => {
		const key = `${c}:${Math.floor(x / PLACE_YD)}:${Math.floor(y / PLACE_YD)}`;
		if (!places.has(key)) places.set(key, { c, xs: 0, ys: 0, n: 0, noFloor: 0, noMove: 0, people: 0, best: null });
		return places.get(key);
	};
	for (const e of check.cells) {
		if (e.r !== -1) continue;
		const [x, y] = centre(e.ci, e.cj);
		const p = place(e.c, x, y);
		p.xs += x;
		p.ys += y;
		p.n++;
		p.noFloor++;
		p.people = Math.max(p.people, e.voters);
	}
	for (const s of check.steps) {
		if (s.r !== 0) continue;
		const [x, y] = centre(s.ci, s.cj);
		const p = place(s.c, x, y);
		p.xs += x;
		p.ys += y;
		p.n++;
		p.noMove++;
		p.people = Math.max(p.people, s.voters);
		const d = Math.hypot(s.di, s.dj) * cellYards;
		const both = Math.min(s.tight, s.back);
		// one floor at each end: which floor players walk in a stacked cell the recordings can't say (no heights)
		const single = s.na === 1 && s.nb === 1;
		const za = s.za;
		const zb = s.zb;
		const level = single && Math.abs(zb - za) <= WALK_SLOPE * d;
		if (both >= people && level && (!p.best || both > p.best.both)) p.best = { s, both, za, zb };
	}
	const out = [];
	const joins = [];
	const taken = new Set(); // a step's two cells, either way: the busier place's join takes it
	const ranked = [...places.values()].sort((a, b) => (b.best ? b.best.both : -1) - (a.best ? a.best.both : -1));
	for (const p of ranked) {
		const x = p.xs / p.n;
		const y = p.ys / p.n;
		const zone = zoneName(p.c, x, y);
		out.push({ c: p.c, x: Math.round(x), y: Math.round(y), n: p.n, zone: zone ? zone.name : null, at: zone ? zone.at : null, noFloor: p.noFloor, noMove: p.noMove, people: p.people, join: !!p.best });
		if (!p.best) continue;
		const { s, both, za, zb } = p.best;
		const ends = [`${s.ci}:${s.cj}`, `${s.ci + s.di}:${s.cj + s.dj}`].sort().join('/');
		if (taken.has(`${s.c}:${ends}`)) continue;
		taken.add(`${s.c}:${ends}`);
		const [ax, ay] = centre(s.ci, s.cj);
		const [bx, by] = centre(s.ci + s.di, s.cj + s.dj);
		const where = zone ? `${zone.name} (${zone.at})` : `map ${p.c}`;
		const slug = (zone ? zone.name : `map-${p.c}`).toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');
		joins.push({
			id: `walked-${slug}-${Math.round(ax)}-${Math.round(ay)}`,
			map: s.c,
			kind: 'step',
			a: [+ax.toFixed(1), +ay.toFixed(1), +za.toFixed(1)],
			b: [+bx.toFixed(1), +by.toFixed(1), +zb.toFixed(1)],
			people: both,
			why: `${where}: a step ${both} recorded players take both ways (walked ground) that the walking maps don't make`,
		});
	}
	out.sort((a, b) => b.n - a.n || b.people - a.people);
	joins.sort((a, b) => b.people - a.people);
	return { joins, places: out };
}

module.exports = { checkWalked, joinCandidates, JOIN_PEOPLE, PLACE_YD };
