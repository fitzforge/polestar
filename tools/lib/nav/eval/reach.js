'use strict';
// `nav eval --reach`: can the walking maps reach every place players are sent? Every located goal of the compiled
// guides (each step's NPCs, objects, areas, ways in, flight masters, inns, trainers, vendors), the Codex's service
// NPCs (flight masters, innkeepers, trainers, vendors, bankers, auctioneers, stable masters), mailboxes, and the
// dungeon and raid ways in, both factions; with the walked ground (--walked, PRIVATE), also every building or cave
// 3+ established players walked into. Each place is walked to on the router run standalone (harness.lua), from up to
// three starts 60-300 yd away on ground players walk (without the walked ground: on the maps' own single-floor
// outdoor ground, 100 yd out) and from the nearest flight master of each side that uses it.
//
// The goal rescue never counts as reaching a place: an audit asks the router whether the floor the place stands on
// reaches an entrance of its cluster walking in (harness.lua's audit, Path.lua's settle); a floor that doesn't is one
// the router moves the goal off (further than NEAR_YD), so a walk "found" to it ends elsewhere: unreachable.
//
//   loadGuides(addonDir) -> the compiled guides, steps decoded
//   collectPlaces({ guides, geo, spawnz, codexNpcs, codexObjects, codexInstances, travel }) -> places
//   await sweep({ navDir, places, geo, walked, travel, spawnz, lua, log, keep, jobs }) -> { places, phases, seconds, cpu }
//   summarize(places) -> the counts; compareReach(base, now) -> places newly unreachable or now a detour
//
// Every place: { id, c, x, y, z|null, kind, name, zone (uiMapID), zoneName, at (map percent), factions, steps:
// { Alliance, Horde }, sources }; after the sweep: floors (its height, else its cell's dry floors), floorAudits and
// audit (harness.lua's, the first clean floor's), okFloors, starts [{ x, y, z, voters, d }], local { walks: [{ cost,
// yards }] per start }, fm { side: { name, straight, cost, yards, rescued } }, walked { yards, start } (the walked
// ground's shortest way, 3+ people per column, from the start judged), people (the most voters of a column within 5
// yd), verdict, detour (the measure judged), cause and again (unreachable), gap (where the maps lose the players' way);
// spread (an area goal's radius, yd) and landing (where a 'near' area goal's walk ends).

const fs = require('node:fs');
const path = require('node:path');
const { Worker } = require('node:worker_threads');
const { findInterpreter } = require('./run');
const { ADT, CELL, TILE_CELLS } = require('../grid/format');
const { luaToJson } = require('../../lua');

// The compiled guides as the addon registers them (every Polestar_Guides* part's Guides*.lua), each one's steps
// decoded (a race part's guide carries them as source, stepsSrc: run here in an empty environment).
const LOADER = `
__guides = {}
Polestar = setmetatable({
  RegisterGuide = function(g)
    if g.steps == nil and type(g.stepsSrc) == "string" then
      local f = assert(loadstring(g.stepsSrc))
      setfenv(f, {})
      g.steps = f()
      g.stepsSrc = nil
    end
    __guides[#__guides + 1] = g
  end,
  IsPlayerRace = function() return true end,
  PartWants = function() return true end,
  DeferGuides = function(_, fn) fn() end,
}, { __index = function() return function() end end })
`;

function loadGuides(addon) {
	const files = [];
	for (const d of fs.readdirSync(addon).sort()) {
		if (!d.startsWith('Polestar_Guides')) continue;
		for (const f of fs.readdirSync(path.join(addon, d)).sort()) if (/^Guides(_\w+)?\.lua$/.test(f)) files.push(path.join(addon, d, f));
	}
	const r = luaToJson({ files, prelude: LOADER, expr: 'return __guides', timeout: 600000 });
	return Array.isArray(r) ? r : [];
}

const PROFILES = ['Alliance', 'Horde'];
const MIN_VOTERS = 3;
const START_MIN = 60; // yd: the ring the local starts are picked from
const START_MAX = 300;
const START_BEST = 150; // within this distance a start scores in full
const MERGE_XY = 3; // yd: goals this near each other (and their heights within MERGE_Z) are one place
const MERGE_Z = 3;
const OFF_XY = 10; // yd: a place the router stands further off than this (or OFF_Z in height) is off the maps
const OFF_Z = 6;
// A floor the router moves a goal off (the goal rescue) by at most NEAR_YD (yd, height and all: Path.lua's ARRIVE,
// a walk's end that near has reached it) is reached ('clean'); by at most BESIDE_YD across and BESIDE_Z in height
// it is 'beside' (the walk ends on its floor a few yards short: a counter, a stall, an NPC's corner the maps don't
// reach); further, or with no entrance at all, it is not ('none').
const NEAR_YD = 5;
const BESIDE_YD = 15;
const BESIDE_Z = 3;
function floorClass(a) {
	if (!a || a.why || a.inDry) return 'none';
	if (!a.inMoved || (a.inTo !== null && a.inTo !== undefined && a.inTo <= NEAR_YD)) return 'clean';
	return a.inTo !== null && a.inTo !== undefined && a.inTo <= BESIDE_YD && a.inToZ <= BESIDE_Z ? 'beside' : 'none';
}
const clean = (a) => floorClass(a) === 'clean';
const AUDIT_BATCH = 64;
const RETRY_SURFACES = 6; // a place without a height: at most this many of its cell's floors (Path.lua's runAny)
// A walk is a bad detour when it is DETOUR times the players' way plus DETOUR_YD (the walked ground's), else
// STRAIGHT times the straight line plus STRAIGHT_YD; either plus CLIMB times the height between the start and the
// place's floor (the walked ground has no heights: a tower's or a keep's stair winds inside a few columns).
const DETOUR = 1.5;
const DETOUR_YD = 40;
const STRAIGHT = 3;
const STRAIGHT_YD = 100;
const CLIMB = 2;

const sides = (f) => {
	if (!f) return null;
	if (Array.isArray(f)) return f.filter((s) => PROFILES.includes(s));
	if (f === 'A') return ['Alliance'];
	if (f === 'H') return ['Horde'];
	if (f === 'AH') return PROFILES.slice();
	return PROFILES.includes(f) ? [f] : null;
};
const meet = (...lists) => {
	let out = PROFILES.slice();
	for (const l of lists) if (l) out = out.filter((s) => l.includes(s));
	return out;
};

// The goals whose place is an area, not a point: a kill or collect's spawn places, an area to explore, a gathering
// spot. A walk that ends on connected ground inside the area's spread reaches it ('near').
const AREA_KINDS = new Set(['mob', 'explore', 'skill']);
const AREA_YD = 25; // the spread of an area goal without spawn places (explore, skill): yd round its point
// A goal's spread: the radius (yd) of its spawn place nearest its point (spotsPacked: x,y,z,r,n,... per spot, in its
// map's percent), else AREA_YD for an area goal, else 0.
function spreadOf(q, kind) {
	if (!AREA_KINDS.has(kind)) return 0;
	let best = null;
	for (const spot of String(q.spotsPacked || '').split(';')) {
		const [x, y, , r] = spot.split(',').map((v) => (v === '' ? null : Number(v)));
		if (!Number.isFinite(x) || !Number.isFinite(r)) continue;
		const d = Math.hypot(x - q.x, y - q.y);
		if (!best || d < best.d) best = { d, r };
	}
	return best && best.r > 0 ? best.r : AREA_YD;
}
const KIND = { accept: 'npc', turnin: 'npc', talk: 'npc', complete: 'area', collect: 'mob', kill: 'mob', use: 'object', interact: 'object', goto: 'point', enter: 'way in', die: 'point', sethome: 'inn', getfp: 'flight master', fly: 'flight master', train: 'trainer', vendor: 'vendor', buy: 'vendor', auction: 'auctioneer' };

function collectPlaces({ guides, geo, spawnz, codexNpcs = {}, codexObjects = {}, codexInstances = {}, travel = {} }) {
	const raw = [];
	const npcAt = (id) => {
		const s = spawnz && spawnz.npc && spawnz.npc[String(id)];
		return s && s.length ? { c: s[0][0], x: s[0][1], y: s[0][2], z: s[0][3] } : null;
	};
	const add = (p) => {
		if (!p || ![0, 1].includes(p.c) || !Number.isFinite(p.x) || !Number.isFinite(p.y)) return;
		raw.push(p);
	};
	const fromMap = (map, x, y, f) => {
		const w = geo.toWorld(map, x, y, f === 'e' ? 'e' : 'l');
		return w ? { c: w.c, x: +w.wx.toFixed(2), y: +w.wy.toFixed(2) } : null;
	};
	const taxi = new Map(((travel.taxi && travel.taxi.nodes) || []).map((n) => [n.id, n]));
	// The guides' goals: one per step and place.
	for (const g of guides) {
		const gSides = sides(g.faction);
		(g.steps || []).forEach((s, si) => {
			const step = `${g.id}#${si + 1}`;
			for (const q of s.goals || []) {
				const qSides = meet(gSides, sides(s.only && s.only.factions), sides(q.only && q.only.factions));
				if (!qSides.length) continue;
				const kind = KIND[q.t] || q.t;
				if (q.map != null && q.x != null && q.y != null) {
					const w = fromMap(q.map, q.x, q.y, q.f);
					if (w) add({ ...w, z: typeof q.z === 'number' ? q.z : null, kind, name: q.npcName || q.objName || q.location || q.target || q.title || q.text || null, factions: qSides, step, source: 'guide', zone: q.map, spread: spreadOf(q, kind) });
				}
				for (const cand of q.candidates || []) {
					const w = cand.map != null ? fromMap(cand.map, cand.x, cand.y, cand.f) : null;
					const cs = meet(qSides, sides(cand.faction));
					if (w && cs.length) add({ ...w, z: typeof cand.z === 'number' ? cand.z : null, kind, name: cand.npcName || null, factions: cs, step, source: 'guide', zone: cand.map });
				}
				if (q.t === 'fly' && q.node && taxi.has(q.node)) {
					const n = taxi.get(q.node);
					const at = (n.npc && npcAt(n.npc)) || { c: n.c, x: n.wx, y: n.wy, z: null };
					add({ ...at, kind: 'flight master', name: n.npcName || n.name, factions: qSides, step, source: 'guide', zone: n.map });
				}
			}
		});
	}
	// The Codex's service NPCs (every spawn of a flight master, innkeeper, trainer, vendor, banker, auctioneer or
	// stable master, its side's), mailboxes, the flight masters and inns of travel.json, the ways into dungeons and raids.
	const ROLES = [['flightmaster', 'flight master'], ['innkeeper', 'inn'], ['trainer', 'trainer'], ['banker', 'banker'], ['auctioneer', 'auctioneer'], ['stablemaster', 'stable master'], ['vendor', 'vendor'], ['repair', 'vendor']];
	for (const n of Object.values(codexNpcs)) {
		const role = ROLES.find(([r]) => (n.roles || []).includes(r));
		const s = sides(n.faction);
		if (!role || !s || !s.length) continue;
		const at = spawnz && spawnz.npc && spawnz.npc[String(n.id)];
		for (const sp of (at || []).slice(0, 3)) add({ c: sp[0], x: sp[1], y: sp[2], z: sp[3], kind: role[1], name: n.name, factions: s, step: null, source: 'codex', zone: n.spawns && n.spawns[0] ? n.spawns[0].map : null });
	}
	for (const o of Object.values(codexObjects)) {
		if (!/^mailbox$/i.test(o.name || '')) continue;
		const at = spawnz && spawnz.object && spawnz.object[String(o.id)];
		for (const sp of at || []) add({ c: sp[0], x: sp[1], y: sp[2], z: typeof sp[3] === 'number' ? sp[3] : null, kind: 'mailbox', name: 'Mailbox', factions: PROFILES.slice(), step: null, source: 'codex', zone: o.spawns && o.spawns[0] ? o.spawns[0].map : null });
	}
	for (const n of taxi.values()) {
		const at = (n.npc && npcAt(n.npc)) || { c: n.c, x: n.wx, y: n.wy, z: null };
		add({ ...at, kind: 'flight master', name: n.npcName || n.name, factions: n.faction === 1 ? ['Alliance'] : n.faction === 2 ? ['Horde'] : PROFILES.slice(), step: null, source: 'travel', zone: n.map });
	}
	for (const inn of travel.inns || []) {
		const at = (inn.npc && npcAt(inn.npc)) || { c: inn.c, x: inn.wx, y: inn.wy, z: null };
		add({ ...at, kind: 'inn', name: inn.npcName || inn.location, factions: PROFILES.slice(), step: null, source: 'travel', zone: inn.map });
	}
	for (const inst of Object.values(codexInstances)) {
		const e = inst.entrance;
		if (!e) continue;
		const ways = [{ ...e, f: e.f, sides: PROFILES.slice() }];
		if (e.A) ways.push({ ...e.A, sides: ['Alliance'] });
		if (e.H) ways.push({ ...e.H, sides: ['Horde'] });
		for (const d of e.doors || []) ways.push({ ...d, sides: PROFILES.slice() });
		for (const wy of ways) {
			const w = fromMap(wy.map, wy.x, wy.y, wy.f);
			if (w) add({ ...w, z: typeof wy.z === 'number' ? wy.z : null, kind: 'way in', name: inst.name, factions: wy.sides, step: null, source: 'codex', zone: wy.map });
		}
	}
	return mergePlaces(raw, geo);
}

// One place per point: goals within MERGE_XY yd whose heights are within MERGE_Z (or both without one).
function mergePlaces(raw, geo) {
	const cells = new Map();
	const places = [];
	const key = (c, i, j) => `${c}|${i}|${j}`;
	for (const p of raw) {
		const i = Math.floor(p.x / 4);
		const j = Math.floor(p.y / 4);
		let into = null;
		for (let di = -1; di <= 1 && !into; di++) {
			for (let dj = -1; dj <= 1 && !into; dj++) {
				for (const q of cells.get(key(p.c, i + di, j + dj)) || []) {
					if (Math.hypot(q.x - p.x, q.y - p.y) > MERGE_XY) continue;
					if ((q.z === null) !== (p.z === null)) continue;
					if (q.z !== null && Math.abs(q.z - p.z) > MERGE_Z) continue;
					into = q;
					break;
				}
			}
		}
		if (!into) {
			into = { c: p.c, x: p.x, y: p.y, z: p.z, kind: p.kind, name: p.name, factions: new Set(), stepSet: { Alliance: new Set(), Horde: new Set() }, sources: new Set(), kinds: new Set(), zone: null, spread: 0 };
			const k = key(p.c, i, j);
			if (!cells.has(k)) cells.set(k, []);
			cells.get(k).push(into);
			places.push(into);
		}
		// A guide's own name and kind win over the Codex's.
		if (p.source === 'guide' && !into.sources.has('guide')) {
			into.kind = p.kind;
			into.name = p.name || into.name;
		}
		into.kinds.add(p.kind);
		into.sources.add(p.source);
		for (const s of p.factions) {
			into.factions.add(s);
			if (p.step) into.stepSet[s].add(p.step);
		}
		if (!into.name && p.name) into.name = p.name;
		if (!into.zone && p.zone) into.zone = p.zone;
		if (p.spread) into.spread = Math.max(into.spread, p.spread);
	}
	return places.map((p) => {
		// The zone its source names (a goal's or spawn's map), else the smallest zone map round it.
		const hint = p.zone && geo.toMap(p.zone, p.c, p.x, p.y, 'l');
		const zone = hint && hint.x >= 0 && hint.x <= 100 && hint.y >= 0 && hint.y <= 100 ? { map: p.zone, x: hint.x, y: hint.y } : geo.containing(p.c, p.x, p.y)[0];
		return {
			id: `${p.c}:${Math.round(p.x)}:${Math.round(p.y)}:${p.z === null ? 'n' : Math.round(p.z)}`,
			c: p.c,
			x: p.x,
			y: p.y,
			z: p.z,
			kind: p.kind,
			kinds: [...p.kinds].sort(),
			name: p.name ? String(p.name).slice(0, 80) : null,
			zone: zone ? zone.map : null,
			zoneName: zone ? geo.zoneName(zone.map) : null,
			at: zone ? [+zone.x.toFixed(1), +zone.y.toFixed(1)] : null,
			factions: PROFILES.filter((s) => p.factions.has(s)),
			steps: { Alliance: p.stepSet.Alliance.size, Horde: p.stepSet.Horde.size },
			sources: [...p.sources].sort(),
			spread: p.spread,
		};
	});
}

// The walked ground's columns as world points: a column's middle.
const colWorld = (gi, gj) => [32 * ADT - (gj + 0.5) * CELL, 32 * ADT - (gi + 0.5) * CELL];

// Buildings and caves 3+ established players walked into (walked ground's door layer: the indoors flag flipped on a
// short line): the doorways clustered at 12 yd, each one's candidate insides (columns 3+ walked, 8-40 yd from it,
// the deepest first) for the maps to judge (an indoor surface).
function walkedDoors(walked) {
	const doors = [];
	for (const [c, names] of Object.entries(walked.index.continents || {})) {
		for (const name of names) {
			const [col, row] = name.split('_').map(Number);
			const t = walked.tile(+c, col, row);
			if (!t) continue;
			for (let k = 0; k < TILE_CELLS * TILE_CELLS; k++) {
				const v = t.door[k];
				if (v < MIN_VOTERS) continue;
				const gi = col * TILE_CELLS + (k % TILE_CELLS);
				const gj = row * TILE_CELLS + Math.floor(k / TILE_CELLS);
				doors.push({ c: +c, gi, gj, v });
			}
		}
	}
	doors.sort((a, b) => b.v - a.v);
	const R = Math.round(12 / CELL);
	const out = [];
	const grid = new Map();
	for (const d of doors) {
		const k = `${d.c}|${Math.floor(d.gi / R)}|${Math.floor(d.gj / R)}`;
		let near = false;
		for (let a = -1; a <= 1 && !near; a++) for (let b = -1; b <= 1 && !near; b++) for (const e of grid.get(`${d.c}|${Math.floor(d.gi / R) + a}|${Math.floor(d.gj / R) + b}`) || []) if (Math.hypot(e.gi - d.gi, e.gj - d.gj) <= R) near = true;
		if (near) continue;
		if (!grid.has(k)) grid.set(k, []);
		grid.get(k).push(d);
		const [x, y] = colWorld(d.gi, d.gj);
		// Candidate insides: walked columns 8-40 yd away, every 3rd column, deepest first.
		const cands = [];
		const r = Math.ceil(40 / CELL);
		for (let a = -r; a <= r; a += 3) {
			for (let b = -r; b <= r; b += 3) {
				const dist = Math.hypot(a, b) * CELL;
				if (dist < 8 || dist > 40) continue;
				const v = walked.voters(d.c, d.gi + a, d.gj + b, 'tight');
				if (v < MIN_VOTERS) continue;
				const [cx, cy] = colWorld(d.gi + a, d.gj + b);
				cands.push({ x: +cx.toFixed(1), y: +cy.toFixed(1), v, dist });
			}
		}
		cands.sort((p, q) => q.dist - p.dist || q.v - p.v);
		out.push({ c: d.c, x: +x.toFixed(1), y: +y.toFixed(1), people: d.v, cands: cands.slice(0, 12) });
	}
	return out;
}

// Local start candidates for a place: on the walked ground, the best column (voters, capped) of each of 8
// directions in the ring; without it, 8 points 100 yd out.
function startCandidates(place, walked) {
	if (!walked) {
		const out = [];
		for (let k = 0; k < 8; k++) {
			const a = (k * Math.PI) / 4;
			out.push({ x: +(place.x + 100 * Math.cos(a)).toFixed(1), y: +(place.y + 100 * Math.sin(a)).toFixed(1), voters: 0, d: 100 });
		}
		return out;
	}
	const [gi0, gj0] = walked.cell(place.x, place.y);
	const r = Math.ceil(START_MAX / CELL);
	const best = new Array(8).fill(null);
	for (let a = -r; a <= r; a += 3) {
		for (let b = -r; b <= r; b += 3) {
			const d = Math.hypot(a, b) * CELL;
			if (d < START_MIN || d > START_MAX) continue;
			const v = walked.voters(place.c, gi0 + a, gj0 + b, 'ground');
			if (v < MIN_VOTERS) continue;
			const score = Math.min(v, 40) * (d <= START_BEST ? 1 : 0.6);
			const [x, y] = colWorld(gi0 + a, gj0 + b);
			const oct = (Math.round((Math.atan2(y - place.y, x - place.x) / (Math.PI / 4)) + 8) % 8);
			if (!best[oct] || score > best[oct].score) best[oct] = { x: +x.toFixed(1), y: +y.toFixed(1), voters: v, d: Math.round(d), score };
		}
	}
	return best.filter(Boolean).sort((p, q) => q.score - p.score);
}

// The walked ground's shortest way (8 neighbours, columns 3+ people walked) from a start to within 5 yd of a
// place, in a box round both with 80 yd to spare: { yards, pts: [[x, y], ...] about every 4 yd, the start first }, or
// null.
function walkedWay(walked, c, from, to) {
	const [si, sj] = walked.cell(from.x, from.y);
	const [ti, tj] = walked.cell(to.x, to.y);
	const pad = Math.ceil(80 / CELL);
	const i0 = Math.min(si, ti) - pad;
	const j0 = Math.min(sj, tj) - pad;
	const W = Math.abs(si - ti) + 2 * pad + 1;
	const H = Math.abs(sj - tj) + 2 * pad + 1;
	if (W * H > 1500000) return null;
	const end = Math.ceil(5 / CELL);
	const dist = new Float64Array(W * H).fill(Infinity);
	const prev = new Int32Array(W * H).fill(-1);
	const ok = new Int8Array(W * H); // 0 unknown, 1 walked, -1 not
	const walkable = (i, j) => {
		const k = (i - i0) * H + (j - j0);
		if (!ok[k]) ok[k] = walked.voters(c, i, j, 'ground') >= MIN_VOTERS ? 1 : -1;
		return ok[k] === 1;
	};
	// A binary heap of [f, k].
	const hk = [];
	const hf = [];
	const push = (f, k) => {
		let n = hk.length;
		hk.push(k);
		hf.push(f);
		while (n > 0) {
			const p = (n - 1) >> 1;
			if (hf[p] <= f) break;
			hk[n] = hk[p];
			hf[n] = hf[p];
			n = p;
		}
		hk[n] = k;
		hf[n] = f;
	};
	const pop = () => {
		const top = hk[0];
		const lk = hk.pop();
		const lf = hf.pop();
		if (hk.length) {
			let n = 0;
			for (;;) {
				let m = 2 * n + 1;
				if (m >= hk.length) break;
				if (m + 1 < hk.length && hf[m + 1] < hf[m]) m++;
				if (hf[m] >= lf) break;
				hk[n] = hk[m];
				hf[n] = hf[m];
				n = m;
			}
			hk[n] = lk;
			hf[n] = lf;
		}
		return top;
	};
	const h = (i, j) => {
		const dx = Math.abs(i - ti);
		const dy = Math.abs(j - tj);
		return (Math.max(dx, dy) + (Math.SQRT2 - 1) * Math.min(dx, dy) - end) * CELL;
	};
	if (!walkable(si, sj)) return null;
	const s = (si - i0) * H + (sj - j0);
	dist[s] = 0;
	push(h(si, sj), s);
	const done = new Uint8Array(W * H);
	while (hk.length) {
		const k = pop();
		if (done[k]) continue;
		done[k] = 1;
		const i = i0 + Math.floor(k / H);
		const j = j0 + (k % H);
		if (Math.hypot(i - ti, j - tj) <= end) {
			const cells = [];
			for (let q = k; q >= 0; q = prev[q]) cells.push(q);
			cells.reverse();
			const pts = [];
			let last = -Infinity;
			cells.forEach((q, n) => {
				if (dist[q] - last < 4 && n !== cells.length - 1) return;
				last = dist[q];
				const [x, y] = colWorld(i0 + Math.floor(q / H), j0 + (q % H));
				pts.push([+x.toFixed(1), +y.toFixed(1), Math.round(dist[q])]);
			});
			return { yards: Math.round(dist[k]), pts };
		}
		for (let a = -1; a <= 1; a++) {
			for (let b = -1; b <= 1; b++) {
				if (!a && !b) continue;
				const ni = i + a;
				const nj = j + b;
				if (ni < i0 || nj < j0 || ni >= i0 + W || nj >= j0 + H) continue;
				if (!walkable(ni, nj)) continue;
				const nk = (ni - i0) * H + (nj - j0);
				const nd = dist[k] + (a && b ? Math.SQRT2 : 1) * CELL;
				if (nd < dist[nk]) {
					dist[nk] = nd;
					prev[nk] = k;
					push(nd + Math.max(0, h(ni, nj)), nk);
				}
			}
		}
	}
	return null;
}

const tileOf = (p) => `${p.c}|${Math.floor(p.x / ADT)}|${Math.floor(p.y / ADT)}`;
const spatial = (a, b) => a.c - b.c || Math.floor(a.x / ADT) - Math.floor(b.x / ADT) || Math.floor(a.y / ADT) - Math.floor(b.y / ADT) || a.x - b.x || a.y - b.y;

// The harness over many queries: shards of at most SHARD queries (each one process: a long run of queries keeps its
// router's caches, the router's own budgets bound them), JOBS at a time (worker threads, each waiting on its own).
const SHARD = 2000;
const JOBS = 4;
const WORKER = `
const { parentPort, workerData } = require('node:worker_threads');
const { runQueries } = require(workerData.run);
parentPort.postMessage(runQueries(workerData.args));
`;
function shard(args) {
	return new Promise((resolve, reject) => {
		const w = new Worker(WORKER, { eval: true, workerData: { run: require.resolve('./run'), args } });
		w.once('message', resolve);
		w.once('error', reject);
		w.once('exit', (code) => code && reject(new Error(`nav eval --reach: a harness shard stopped (${code})`)));
	});
}
async function runAll({ navDir, lua, queries, log, label, jobs = JOBS }) {
	const byId = new Map();
	const t0 = Date.now();
	const size = Math.max(1, Math.min(SHARD, Math.ceil(queries.length / jobs)));
	const parts = [];
	for (let i = 0; i < queries.length; i += size) parts.push(queries.slice(i, i + size));
	let next = 0;
	let done = 0;
	const run = async () => {
		while (next < parts.length) {
			const part = parts[next++];
			const r = await shard({ navDir, lua, queries: part });
			for (const x of r.results) byId.set(`${x.type}|${x.id}`, x);
			done += part.length;
			log(`nav eval --reach: ${label} ${done}/${queries.length} in ${((Date.now() - t0) / 1000).toFixed(0)} s`);
		}
	};
	await Promise.all(Array.from({ length: Math.min(jobs, parts.length) }, run));
	return { byId, seconds: (Date.now() - t0) / 1000 };
}

// CPU seconds of this process and of the harness processes it waited for (Linux: /proc/self/stat), null elsewhere.
function cpuSeconds() {
	const own = process.cpuUsage();
	let children = null;
	try {
		const f = fs.readFileSync('/proc/self/stat', 'utf8').split(') ')[1].split(' ');
		children = (Number(f[13]) + Number(f[14])) / 100;
	} catch {
		children = null;
	}
	return { node: (own.user + own.system) / 1e6, harness: children };
}

// keep(place): which of the walked buildings to sweep (all by default; a run over some zones keeps theirs).
async function sweep({ navDir, places, geo, walked = null, travel = {}, spawnz = null, lua = findInterpreter(), log = () => {}, keep = () => true, jobs = JOBS }) {
	const cpu0 = cpuSeconds();
	const t0 = Date.now();
	const phases = {};
	// Buildings and caves players walk into: the place inside each recorded door.
	const doors = walked ? walkedDoors(walked) : [];
	// 1. The maps' surfaces at every place, under every start candidate and every door's candidate insides.
	const surfQ = [];
	const cands = new Map();
	for (const p of places) {
		surfQ.push({ type: 'surfaces', id: `p|${p.id}`, map: p.c, at: [p.x, p.y], c: p.c, x: p.x, y: p.y });
		const list = startCandidates(p, walked).slice(0, 8);
		cands.set(p.id, list);
		list.forEach((s, k) => surfQ.push({ type: 'surfaces', id: `s|${p.id}|${k}`, map: p.c, at: [s.x, s.y], c: p.c, x: s.x, y: s.y }));
	}
	doors.forEach((d, n) => d.cands.forEach((s, k) => surfQ.push({ type: 'surfaces', id: `d|${n}|${k}`, map: d.c, at: [s.x, s.y], c: d.c, x: s.x, y: s.y })));
	surfQ.sort(spatial);
	const s1 = await runAll({ navDir, lua, log, jobs, label: 'surfaces', queries: surfQ.map(({ c, x, y, ...q }) => q) });
	phases.surfaces = s1.seconds;
	const surf = (id) => s1.byId.get(`surfaces|${id}`);
	// A place's floors: its height; without one, every dry surface of its cell (at most RETRY_SURFACES, as Path.lua's
	// runAny tries them for a goal without a height), none: the router's own pick.
	const floorsOf = (r) => {
		const dry = r ? r.surfaces.filter((s) => !(s.marks & 1)).map((s) => s.z) : [];
		return dry.length ? dry.slice(0, RETRY_SURFACES) : [null];
	};
	for (const p of places) p.floors = p.z !== null ? [p.z] : floorsOf(surf(`p|${p.id}`));
	// A door's place: its deepest candidate with an indoor surface (a cave or a building: the minimap's indoors), on
	// its indoor floors (the ground under a building is not its inside).
	const doorPlaces = [];
	doors.forEach((d, n) => {
		for (let k = 0; k < d.cands.length; k++) {
			const r = surf(`d|${n}|${k}`);
			if (!r || r.n < 1) continue;
			const indoor = r.surfaces.filter((s) => s.marks & 2 && !(s.marks & 1));
			if (!indoor.length) continue;
			const s = d.cands[k];
			const z = indoor.length === 1 ? indoor[0].z : null;
			const zone = geo.containing(d.c, s.x, s.y)[0];
			doorPlaces.push({
				id: `${d.c}:${Math.round(s.x)}:${Math.round(s.y)}:${z === null ? 'n' : Math.round(z)}`,
				c: d.c, x: s.x, y: s.y, z, floors: indoor.map((f) => f.z).slice(0, RETRY_SURFACES), kind: 'walked building', kinds: ['walked building'], name: indoor[0].name || null,
				zone: zone ? zone.map : null, zoneName: zone ? geo.zoneName(zone.map) : null, at: zone ? [+zone.x.toFixed(1), +zone.y.toFixed(1)] : null,
				factions: PROFILES.slice(), steps: { Alliance: 0, Horde: 0 }, sources: ['walked'], door: { x: d.x, y: d.y, people: d.people },
			});
			break;
		}
	});
	// A walked building already a guide's or the Codex's place (within 10 yd) is that place.
	const seen = new Map();
	for (const p of places) {
		const k = tileOf(p);
		if (!seen.has(k)) seen.set(k, []);
		seen.get(k).push(p);
	}
	for (const d of doorPlaces.filter(keep)) {
		const near = (seen.get(tileOf(d)) || []).some((p) => Math.hypot(p.x - d.x, p.y - d.y) <= 10);
		if (near) continue;
		places.push(d);
		const list = startCandidates(d, walked).slice(0, 8);
		cands.set(d.id, list);
	}
	// Start candidates of the walked buildings: one more surfaces pass.
	const surf2Q = [];
	for (const d of places.filter((p) => p.sources[0] === 'walked' && p.sources.length === 1)) {
		cands.get(d.id).forEach((s, k) => surf2Q.push({ type: 'surfaces', id: `s|${d.id}|${k}`, map: d.c, at: [s.x, s.y], c: d.c, x: s.x, y: s.y }));
	}
	surf2Q.sort(spatial);
	const s2 = surf2Q.length ? await runAll({ navDir, lua, log, jobs, label: 'surfaces (walked buildings)', queries: surf2Q.map(({ c, x, y, ...q }) => q) }) : { byId: new Map(), seconds: 0 };
	phases.surfaces += s2.seconds;
	const surfAny = (id) => s1.byId.get(`surfaces|${id}`) || s2.byId.get(`surfaces|${id}`);
	// Each place's starts: up to 3 candidates on one dry outdoor surface, then on one dry surface, then on any (its
	// floors left to the router: every one of them a start). A capital's streets stand over ground the maps keep in
	// a few columns only (Stormwind's Trade District: 133 people walk a column whose one surface lies 35 yd under the
	// street), so a single surface alone is no proof of the walked ground: the verdict reads the best of three.
	for (const p of places) {
		const list = cands.get(p.id) || [];
		const judged = list.map((s, k) => ({ s, r: surfAny(`s|${p.id}|${k}`) })).filter((e) => e.r && e.r.n >= 1);
		const pick = (test) => judged.filter((e) => test(e.r.surfaces.filter((x) => !(x.marks & 1)), e.r.surfaces));
		let chosen = pick((dry, all) => dry.length === 1 && all.length === 1 && !(dry[0].marks & 2));
		for (const test of [(dry) => dry.length === 1, (dry) => dry.length > 0]) {
			if (chosen.length < 3) chosen = chosen.concat(pick(test).filter((e) => !chosen.includes(e)));
		}
		p.starts = chosen.slice(0, 3).map(({ s, r }) => {
			const dry = r.surfaces.filter((x) => !(x.marks & 1));
			return { x: s.x, y: s.y, z: dry.length === 1 ? dry[0].z : null, zs: dry.map((x) => x.z), voters: s.voters, d: s.d };
		});
		p.people = walked ? walked.near(p.c, p.x, p.y, 5, 'ground') : null;
	}
	// Each side's flight master for a place: its zone's nearest (its NPC's spawn), else the nearest on its continent by
	// straight line (across water that can be one only a boat reaches: Rut'theran Village for Darkshore).
	const fms = ((travel.taxi && travel.taxi.nodes) || []).map((n) => {
		const s = n.npc && spawnz && spawnz.npc && spawnz.npc[String(n.npc)];
		const at = s && s.length ? { x: s[0][1], y: s[0][2], z: s[0][3] } : { x: n.wx, y: n.wy, z: null };
		return { id: n.id, name: n.name, c: n.c, zone: n.map, ...at, sides: n.faction === 1 ? ['Alliance'] : n.faction === 2 ? ['Horde'] : PROFILES.slice() };
	});
	// 2. Audits of every place's floors (walking in); then each place's walks in from its starts to each floor whose
	// audit is clean (one reverse batch per floor, priced for no side: a town hostile to one side is a way round for
	// that side's arrow, not a fault of the maps, and the sides' walks go the same ways), and each flight master's walks
	// to its places' floors (one batch per flight master and side; a place with no clean floor is walked to on its first, to see what the goal rescue would
	// have hidden). Starts are not audited: one the router moves off its floor stands a few yards away.
	places.sort(spatial);
	const pts = [];
	for (const p of places) {
		p.floorAudits = [];
		p.floors.forEach((z, f) => pts.push({ c: p.c, xyz: [p.x, p.y, z], set: (a) => (p.floorAudits[f] = a) }));
	}
	const auditAll = async (list, dirs, label) => {
		const q = [];
		for (const c of [0, 1]) {
			const here = list.filter((e) => e.c === c);
			for (let i = 0; i < here.length; i += AUDIT_BATCH) q.push({ q: { type: 'audit', id: `${dirs}|${c}|${i}`, map: c, pts: here.slice(i, i + AUDIT_BATCH).map((e) => e.xyz), profile: 'Alliance', style: 'balanced', keep: true, dirs }, part: here.slice(i, i + AUDIT_BATCH) });
		}
		const r = await runAll({ navDir, lua, log, jobs, label, queries: q.map((e) => e.q) });
		for (const { q: x, part } of q) {
			const a = r.byId.get(`audit|${x.id}`);
			part.forEach((e, n) => e.set(a ? a.pts[n] : null));
		}
		return r.seconds;
	};
	phases.audits = await auditAll(pts, 'in', 'audits');
	for (const p of places) {
		// okFloors: floors walked to, the clean ones first; besideFloors: those of them the rescue moves a few yards
		const cleanFloors = p.floors.map((z, f) => f).filter((f) => floorClass(p.floorAudits[f]) === 'clean');
		p.besideFloors = p.floors.map((z, f) => f).filter((f) => floorClass(p.floorAudits[f]) === 'beside');
		p.okFloors = cleanFloors.concat(p.besideFloors);
		p.audit = p.floorAudits[p.okFloors.length ? p.okFloors[0] : 0];
		const zone = p.audit && p.audit.zone ? p.audit.zone : p.zone;
		if (zone) {
			p.zone = zone;
			p.zoneName = geo.zoneName(zone);
			const m = geo.toMap(zone, p.c, p.x, p.y, 'l');
			p.at = m ? [+m.x.toFixed(1), +m.y.toFixed(1)] : p.at;
		}
	}
	const q3 = [];
	for (const p of places) {
		if (!p.starts.length) continue;
		for (const f of p.okFloors) q3.push({ type: 'many', id: `in|${p.id}|${f}`, map: p.c, from: [p.x, p.y, p.floors[f]], targets: p.starts.map((s) => [s.x, s.y, s.z]), reverse: true, profile: null, style: 'balanced', keep: true, sync: true });
	}
	const byFm = new Map();
	for (const p of places) {
		p.fm = {};
		for (const side of p.factions) {
			let best = null;
			for (const f of fms) {
				if (f.c !== p.c || !f.sides.includes(side)) continue;
				const d = Math.hypot(f.x - p.x, f.y - p.y);
				if (!best || (f.zone === p.zone) > (best.f.zone === p.zone) || ((f.zone === p.zone) === (best.f.zone === p.zone) && d < best.d)) best = { f, d };
			}
			if (!best || best.d < 30) continue;
			p.fm[side] = { id: best.f.id, name: best.f.name, straight: Math.round(best.d) };
			const k = `${best.f.id}|${side}`;
			if (!byFm.has(k)) byFm.set(k, { f: best.f, side, list: [] });
			for (const f of p.okFloors.length ? p.okFloors : [0]) byFm.get(k).list.push({ p, z: p.floors[f] });
		}
	}
	for (const [k, { f, side, list }] of byFm) q3.push({ type: 'many', id: `fm|${k}`, map: f.c, from: [f.x, f.y, f.z], targets: list.map(({ p, z }) => [p.x, p.y, z]), profile: null, style: 'balanced', keep: true, sync: true });
	const s3 = await runAll({ navDir, lua, log, jobs, label: 'walks', queries: q3 });
	phases.walks = s3.seconds;
	const better = (a, b) => (a.cost === null ? b : b.cost === null ? a : b.yards < a.yards ? b : a);
	for (const p of places) {
		const walks = (floors) => {
			let best = p.starts.map(() => ({ cost: null, yards: null }));
			for (const f of floors) {
				const r = s3.byId.get(`many|in|${p.id}|${f}`);
				if (r) best = best.map((b, k) => better(b, { cost: r.costs[k] === false ? null : r.costs[k], yards: r.yards && r.yards[k] !== false ? r.yards[k] : null }));
			}
			return best;
		};
		p.local = { walks: walks(p.okFloors.filter((f) => !p.besideFloors.includes(f))), beside: walks(p.besideFloors) };
	}
	for (const [k, { list }] of byFm) {
		const r = s3.byId.get(`many|fm|${k}`);
		const side = k.split('|')[1];
		list.forEach(({ p }, n) => {
			const got = { cost: r && r.costs[n] !== false ? r.costs[n] : null, yards: r && r.yards && r.yards[n] !== false ? r.yards[n] : null };
			const was = p.fm[side].cost === undefined ? { cost: null, yards: null } : { cost: p.fm[side].cost, yards: p.fm[side].yards };
			const b = better(was, got);
			p.fm[side].cost = b.cost;
			p.fm[side].yards = b.yards;
			if (!p.okFloors.length && got.cost !== null) p.fm[side].rescued = true;
		});
	}
	// 3. The players' way from each start (the walked ground), and each place's verdict.
	const tw = Date.now();
	for (const p of places) {
		p.ways = walked ? p.starts.map((s) => walkedWay(walked, p.c, s, p)) : [];
		judge(p);
	}
	phases.walkedWays = (Date.now() - tw) / 1000;
	// 4. The unreachable places once more, never through the rescue: their floor walking out (and a walk out of it,
	// when that floor reaches its entrances walking out), and the other floors of their cell walking in.
	const bad = places.filter((p) => p.verdict === 'unreachable' && p.audit && !p.audit.why);
	const own = (p) => p.floors[p.floorAudits.indexOf(p.audit)];
	const second = [];
	for (const p of bad) {
		p.again = { out: null, otherFloor: false };
		second.push({ c: p.c, xyz: [p.x, p.y, own(p)], set: (a) => a && !a.why && Object.assign(p.audit, { outMoved: a.outMoved, outDry: a.outDry }) });
		const z = p.audit.node[2];
		for (const other of (p.audit.zs || []).filter((h) => Math.abs(h - z) > 1)) second.push({ c: p.c, xyz: [p.x, p.y, other], dirs: 'in', set: (a) => clean(a) && (p.again.otherFloor = true) });
	}
	phases.again = await auditAll(second.filter((e) => !e.dirs), 'out', 'unreachable places walking out');
	phases.again += await auditAll(second.filter((e) => e.dirs), 'in', "unreachable places' other floors");
	const q4 = bad.filter((p) => p.starts.length && !(p.audit.outMoved || p.audit.outDry)).map((p) => ({ type: 'many', id: `out|${p.id}`, map: p.c, from: [p.x, p.y, own(p)], targets: p.starts.map((s) => [s.x, s.y, s.z]), profile: null, style: 'balanced', keep: true, sync: true }));
	if (q4.length) {
		const s4 = await runAll({ navDir, lua, log, jobs, label: 'unreachable places walking out', queries: q4 });
		phases.again += s4.seconds;
		for (const p of bad) {
			const out = s4.byId.get(`many|out|${p.id}`);
			if (out) p.again.out = out.costs.some((c) => c !== false);
		}
	}
	for (const p of bad) cause(p);
	// 4b. An unreachable area goal (AREA_KINDS) whose nearest connected ground (the rescue's node) lies inside its
	// spread is 'near' when a start's walk reaches that ground: the player gets into the area, not onto its point.
	const nearQ = [];
	for (const p of bad) {
		if (!p.spread || !p.starts.length) continue;
		let land = null;
		for (const a of p.floorAudits) if (a && a.inAt && (!land || a.inTo < land.inTo)) land = a;
		if (!land || Math.hypot(land.inAt[0] - p.x, land.inAt[1] - p.y) > p.spread) continue;
		p.landing = { at: land.inAt, yd: +Math.hypot(land.inAt[0] - p.x, land.inAt[1] - p.y).toFixed(1) };
		nearQ.push({ type: 'many', id: `near|${p.id}`, map: p.c, from: land.inAt, targets: p.starts.map((s) => [s.x, s.y, s.z]), reverse: true, profile: null, style: 'balanced', keep: true, sync: true });
	}
	if (nearQ.length) {
		const sn = await runAll({ navDir, lua, log, jobs, label: 'area goals: their nearest connected ground', queries: nearQ });
		phases.again += sn.seconds;
		for (const p of bad) {
			const r = sn.byId.get(`many|near|${p.id}`);
			if (r && r.costs.some((c) => c !== false)) p.verdict = 'near';
		}
	}
	// 5. Where the maps lose the players' way (an unreachable place or a detour, from the start its verdict was
	// judged from: p.way): every point of the way walked to from that start (any floor of its cell, never by the goal
	// rescue). Unreachable: past the last point reached (the next point, else the place itself); a detour: the first
	// point from which on the walk is DETOUR times the way's yards to it plus DETOUR_YD (that point and the next).
	const wayOf = (p) => (p.way !== null && p.way !== undefined ? p.ways[p.way] : null);
	const lost = places.filter((p) => (p.verdict === 'unreachable' || p.verdict === 'detour') && wayOf(p) && wayOf(p).pts.length > 1);
	const q5 = [];
	for (const p of lost) {
		const s = p.starts[p.way];
		const pts = wayOf(p).pts.map(([x, y]) => [x, y, null]);
		q5.push({ type: 'audit', id: `wa|${p.id}`, map: p.c, pts, profile: null, style: 'balanced', keep: true, dirs: 'in' });
		q5.push({ type: 'many', id: `wm|${p.id}`, map: p.c, from: [s.x, s.y, s.z], targets: pts, profile: null, style: 'balanced', keep: true, sync: true });
	}
	if (q5.length) {
		const s5 = await runAll({ navDir, lua, log, jobs, label: "the players' ways", queries: q5 });
		phases.ways = s5.seconds;
		for (const p of lost) {
			const a = s5.byId.get(`audit|wa|${p.id}`);
			const m = s5.byId.get(`many|wm|${p.id}`);
			if (!a || !m) continue;
			const pts = wayOf(p).pts;
			const ok = (i) => m.costs[i] !== false && clean(a.pts[i]);
			const long = (i) => ok(i) && m.yards && m.yards[i] > DETOUR * pts[i][2] + DETOUR_YD;
			const end = (i) => ({ x: pts[i][0], y: pts[i][1], zs: a.pts[i] && a.pts[i].zs ? a.pts[i].zs : [], area: a.pts[i] && a.pts[i].area, along: pts[i][2] });
			let A = null;
			let B = null;
			if (p.verdict === 'unreachable') {
				let last = -1;
				for (let i = 0; i < pts.length; i++) if (ok(i)) last = i;
				if (last < 0) continue;
				A = end(last);
				B = last + 1 < pts.length ? end(last + 1) : { x: p.x, y: p.y, zs: p.audit && p.audit.zs ? p.audit.zs : [], area: p.audit && p.audit.area, along: wayOf(p).yards };
			} else {
				let at = -1;
				for (let i = 1; i < pts.length && at < 0; i++) if (long(i) && (i + 1 >= pts.length || long(i + 1))) at = i;
				if (at < 1) continue;
				A = end(at - 1);
				B = end(at);
			}
			p.gap = { a: A, b: B, people: walked.near(p.c, B.x, B.y, 4, 'tight') };
		}
	}
	for (const p of places) {
		p.walked = wayOf(p) ? { yards: wayOf(p).yards, start: p.way } : null;
		delete p.ways;
		delete p.way;
	}
	const cpu = cpuSeconds();
	return { places, phases, seconds: (Date.now() - t0) / 1000, cpu: { node: +(cpu.node - cpu0.node).toFixed(1), harness: cpu.harness === null ? null : +(cpu.harness - cpu0.harness).toFixed(1) } };
}

// A place's verdict: reachable (one of its floors, from a start), unreachable (no start reaches it, or only by the
// goal rescue), beside (walked to, ending a few yards short on its floor) or no start. A detour: from every start
// with a players' way (the walked ground's, p.ways), the walk is DETOUR times it plus DETOUR_YD; from none with one,
// every start's walk is STRAIGHT times the straight line plus STRAIGHT_YD (both plus CLIMB times the height climbed).
// p.way: the start the verdict is judged from (the least excess; unreachable: the first with a way).
function judge(p) {
	const a = p.audit;
	const ways = p.ways || [];
	p.verdict = null;
	p.cause = null;
	p.way = null;
	if (!a || a.why) {
		p.verdict = 'unreachable';
		p.cause = 'data point off the maps';
		return;
	}
	const dz = p.z === null ? 0 : Math.abs(a.node[2] - p.z);
	const dxy = Math.hypot(a.node[0] - p.x, a.node[1] - p.y);
	p.snap = { xy: +dxy.toFixed(1), z: +dz.toFixed(1) };
	if (dxy > OFF_XY || dz > OFF_Z) p.offMaps = true;
	if (p.z !== null && dz > 4) p.wrongFloor = true;
	if (!p.starts.length) {
		p.verdict = 'no start';
		return;
	}
	const walks = p.local.walks;
	const found = (l) => !!l && l.some((r) => r.cost !== null);
	if (!found(walks)) {
		const k = ways.findIndex(Boolean);
		p.way = k < 0 ? null : k;
		if (found(p.local.beside)) {
			// walked to, ending a few yards short on its floor
			p.verdict = 'beside';
			p.shortBy = Math.min(...p.besideFloors.map((f) => p.floorAudits[f].inTo));
			return;
		}
		p.verdict = 'unreachable';
		p.rescueHid = !p.okFloors.length && Object.values(p.fm || {}).some((f) => f.rescued);
		return;
	}
	p.verdict = 'reachable';
	let best = null;
	walks.forEach((r, k) => {
		if (r.cost === null) return;
		const s = p.starts[k];
		const straight = Math.hypot(s.x - p.x, s.y - p.y);
		const w = ways[k];
		// the climb from the start's floor (a start without a height: its floor furthest from the place's, as the
		// players' 2D way runs under a platform or round a stair the maps walk up), allowed for: the players' yards
		// are then a lower bound, never a detour by themselves
		const zs = s.z === null ? s.zs || [] : [s.z];
		const dz = zs.length ? Math.max(...zs.map((z) => Math.abs(a.node[2] - z))) : 0;
		const climb = CLIMB * dz;
		const e = w ? { k, yards: r.yards, players: w.yards, climb: dz, excess: r.yards - (DETOUR * w.yards + DETOUR_YD + climb) } : { k, yards: r.yards, straight, climb: dz, excess: r.yards - (STRAIGHT * straight + STRAIGHT_YD + climb) };
		// a start with the players' way first; then the least excess
		if (!best || (!!w && !best.players) || (!!w === !!best.players && e.excess < best.excess)) best = e;
	});
	p.route = { yards: Math.round(best.yards), start: best.k };
	p.detour = best.players ? { yards: Math.round(best.yards), players: best.players, ratio: +(best.yards / best.players).toFixed(2), climb: Math.round(best.climb) } : { yards: Math.round(best.yards), straight: Math.round(best.straight), ratio: +(best.yards / Math.max(1, best.straight)).toFixed(2), climb: Math.round(best.climb) };
	p.way = best.players ? best.k : null;
	if (best.excess > 0) p.verdict = 'detour';
}

// Why an unreachable place is so (after the second look): off the maps (no surface near it, or the nearest far off);
// a wrong floor (a height none of the maps' floors there has: the router stands it on another); a floor joined to
// nothing either way (a pocket with no link; a missing stair or door link when it is indoors or another floor of its
// cell is reached); one way only (left, never entered: a one-way slope or step); its floor joins its cluster but no
// start reaches it (cut off further out: a whole area no way leads into).
function cause(p) {
	const a = p.audit;
	if (!a || a.why || p.offMaps) return (p.cause = 'data point off the maps');
	if (p.wrongFloor) return (p.cause = 'wrong floor');
	const g = p.again || {};
	const inNo = a.inMoved || a.inDry;
	const outNo = a.outMoved || a.outDry;
	if (inNo && !outNo) return (p.cause = 'one way: left, never entered');
	if (!inNo && g.out) return (p.cause = 'one way: left, never entered');
	if (inNo && outNo) {
		if (g.otherFloor || a.marks & 2) return (p.cause = 'missing stair or door link');
		return (p.cause = 'pocket with no link');
	}
	return (p.cause = 'cut off further out');
}

function summarize(places) {
	const count = (f) => places.filter(f).length;
	const byZone = {};
	for (const p of places) {
		const z = p.zoneName || 'unknown';
		byZone[z] = byZone[z] || { places: 0, reachable: 0, detour: 0, beside: 0, near: 0, unreachable: 0, noStart: 0 };
		byZone[z].places++;
		byZone[z][p.verdict === 'no start' ? 'noStart' : p.verdict]++;
	}
	const causes = {};
	for (const p of places) if (p.verdict === 'unreachable') causes[p.cause || 'unknown'] = (causes[p.cause || 'unknown'] || 0) + 1;
	return {
		places: places.length,
		reachable: count((p) => p.verdict === 'reachable'),
		detour: count((p) => p.verdict === 'detour'),
		beside: count((p) => p.verdict === 'beside'),
		near: count((p) => p.verdict === 'near'),
		unreachable: count((p) => p.verdict === 'unreachable'),
		rescueHid: count((p) => p.rescueHid),
		noStart: count((p) => p.verdict === 'no start'),
		wrongFloor: count((p) => p.wrongFloor),
		fmUnreachable: count((p) => (p.verdict === 'reachable' || p.verdict === 'detour') && Object.values(p.fm || {}).some((f) => f.cost === null || f.cost === undefined)),
		causes,
		byZone,
	};
}

// Impact: guide steps (both sides) times the players who reached the place (at least 1 each).
const impact = (p) => Math.max(1, p.steps.Alliance + p.steps.Horde) * Math.max(1, p.people || 0);

// Places reached on the baseline (reachable or a detour) and not now (unreachable, near or ending short beside), a
// place walked to on the baseline (ending short beside, or an area goal near) and unreachable now, those reached now
// and not then, and those a detour now and reachable then.
function compareReach(base, now) {
	const old = new Map(base.places.map((p) => [p.id, p]));
	const lost = [];
	const longer = [];
	const gained = [];
	for (const p of now.places) {
		const b = old.get(p.id);
		if (!b) continue;
		const was = b.verdict === 'reachable' || b.verdict === 'detour';
		const is = p.verdict === 'reachable' || p.verdict === 'detour';
		if ((was && !is) || ((b.verdict === 'near' || b.verdict === 'beside') && p.verdict === 'unreachable')) lost.push(p.id);
		else if (!was && is) gained.push(p.id);
		else if (b.verdict === 'reachable' && p.verdict === 'detour') longer.push(p.id);
	}
	return { lost, longer, gained, pass: lost.length === 0 };
}

module.exports = { loadGuides, collectPlaces, sweep, summarize, compareReach, impact, walkedWay, walkedDoors, startCandidates, floorClass, judge, cause };
