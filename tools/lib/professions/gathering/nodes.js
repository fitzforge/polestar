'use strict';
// Where herb, ore and fishing pool nodes spawn on Forever, and what a node or a skinned beast gives
// (tools/lib/professions/gathering/gathering-nodes.json), for the gathering areas of the Herbalism,
// Mining and Skinning guides and the node spawn markers (addon/Polestar/Core/NodeData.lua, spawns.js):
//
//   node tools/polestar.js profession gathering nodes --recordings DIR [--tdb FILE]
//
// - `maps`: per zone map and node kind (every herb, ore and pool kind: nodeKinds), every spawn point
//   as "x,y,u" (map percent in the Era frame, or Forever's own frame on a map without an Era frame:
//   `f: "l"`; `u` the chance it is up) and the kind's respawn time in seconds. The sources:
//   1. the Forever TrinityCore world database's `gameobject` spawns, `u` from the spawn pools
//      (abundance.js poolOdds). A spawn that comes back only after a day or more (an event or one-off
//      node) is left out: an area cannot count on it. Each spawn counts for the zone of the nearest
//      gathering node of objects.json (as node-abundance.json does);
//   2. a kind the world database has no spawn of in a zone, but that MIN_PEOPLE players gathered there
//      (Forever's own Amber on Teldrassil, the Poor Copper Veins of Zephras Isle): its objects.json
//      spawns, each up as one of the kinds listed at its point (`src: "objects"`, no respawn);
//   3. the spawn points of node-import.json (import.js; MIT, THIRD_PARTY.md "node spawn points");
//   4. where players gathered a node (the recordings' herb and mine `drop` records).
//   They merge (merge()) with the import as the authority for each map and kind it lists: all its points
//   are kept where it puts them (each in the frame importFrames() finds for it), and another source's
//   point of that map and kind stays only when it is more than MERGE_YARDS from the import's points of
//   its kind's family and confirmed: by a source that agrees with the import on that map (DB_AGREE of
//   its spawns there within MERGE_YARDS of one), or by players: a spawn with a recorded gather beside
//   it, a gather that another player recorded within MERGE_YARDS too. A map or kind the import has no
//   point of keeps every source's points (one on an import point of its family left out).
//   A zone's kind the database or objects.json already had keeps its number up (the sum of `u`): an
//   import point takes the `u` of the spawn it stands on, other new points the median `u` of the old
//   ones, then every point's share is scaled to that sum, so more points spread the same nodes rather
//   than add to them. A zone's kind only steps 3 and 4 know takes the kind's median `u` elsewhere (else
//   UP_DEFAULT) and its median respawn.
// - `yields`: per node kind, what one node gives (items per node), from players' gathers in the
//   recordings archive (Polestar_Recorder `drop` records with `gather` herb or mine). A vein is mined
//   in several loot windows: the windows of one session at one node (same kind, within NODE_YARDS and
//   NODE_SECONDS of the one before) are one node.
// - `skins`: per beast level (npcs.json), what one skinning gives (`gather` skin records).
// Kinds and levels with fewer than MIN_NODES records are left out of `yields` / `skins`.

const fs = require('node:fs');
const path = require('node:path');
const { MINING_NODES, HERB_NODES, OTHER_NODES, FOREVER_KINDS, ZONES, bandWeight } = require('./tables');
const { poolOdds, nodeGrid, nearestMap } = require('./abundance');
const { peopleOf } = require('./waters');
const { dist } = require('../../route/geo');
const IM = require('./import');

const FILE = path.join(__dirname, 'gathering-nodes.json');
const ABOUT = 'Herb, ore and fishing pool nodes per zone map and kind: every spawn point as "x,y,u" (map percent, Era frame unless f is "l"; u = the chance it is up), merged from node-import.json (the authority for each map and kind it lists: all its points, each in the frame the other sources confirm), the Forever TrinityCore world database (u from its spawn pools), objects.json and players\' recorded gathers (on a map and kind node-import.json lists, only points more than 10 yards from its points and confirmed: by a source that agrees with it on the map, a recorded gather beside a spawn, or a gather two players recorded), points within 10 yards of one already taken left out, and the kind\'s respawn in seconds (spawns that return only after a day or more are left out); yields: items one node gives, and skins: items one skinning gives per beast level, from players\' gathers in Polestar_Recorder sessions. Written by `node tools/polestar.js profession gathering nodes` (tools/lib/professions/gathering/nodes.js); read by the gathering guides\' areas and the node spawn markers (spawns.js).';
const DAY = 86400;
const NODE_YARDS = 10;
const NODE_SECONDS = 120;
const MIN_NODES = 20;
const MIN_PEOPLE = 3;
const MIN_ITEM = 0.02;
const MERGE_YARDS = 10;
// Two of the import's points of one kind this close are one spawn it lists twice (once per map frame).
const TWIN_YARDS = 3;
// The share of a map's world database spawns (of the kinds the import lists there) within MERGE_YARDS of
// an import point for the database's other spawns there to count as confirmed.
const DB_AGREE = 0.5;
const UP_DEFAULT = 0.3;
const LINES = { herb: 182, mine: 186, fishing: 356 };

function round(v, d) {
	const k = 10 ** d;
	return Math.round(v * k) / k;
}

// A node kind's skill (tables.js; an ooze-covered vein its vein's; a pool 1), or undefined.
function skillOf(name, line, imported) {
	if (line === 356) return 1;
	const base = name.replace(/^Ooze Covered /, '');
	const own = MINING_NODES[base] ?? HERB_NODES[base] ?? OTHER_NODES[base];
	if (own !== undefined) return own;
	const im = imported.kinds[name] || imported.kinds[base];
	return im ? im.skill : undefined;
}

// Every gathering node kind: name -> { line, skill }. objects.json's kinds with a herb, mine or fishing role
// (Forever's own starting-area kinds by name: FOREVER_KINDS), the import's kinds and the tables' kinds; a kind
// with no skill anywhere is left out.
function nodeKinds(objects, imported = IM.load()) {
	const out = new Map();
	const add = (name, line) => {
		if (out.has(name)) return;
		const skill = skillOf(name, line, imported);
		if (skill !== undefined) out.set(name, { line, skill });
	};
	for (const name of Object.keys(MINING_NODES)) add(name, 186);
	for (const name of Object.keys(HERB_NODES)) add(name, 182);
	for (const name of Object.keys(OTHER_NODES)) add(name, 186);
	for (const o of Object.values(objects)) {
		if (!o || !o.name) continue;
		const role = (o.roles || []).find((r) => LINES[r]) || (FOREVER_KINDS.has(o.name) ? (MINING_NODES[o.name] !== undefined ? 'mine' : 'herb') : null);
		if (role) add(o.name, LINES[role]);
	}
	for (const [name, k] of Object.entries(imported.kinds)) add(name, k.line);
	return out;
}

// { <uiMap>: { f?, kinds: { <name>: { respawn, pts: "x,y,u ..." } } } } from the world DB: every spawn of the
// kinds `names` (Set; default: nodeKinds), chests and fishing holes.
function spawnTable(db, objects, project, frames, names = new Set(nodeKinds(objects).keys())) {
	const odds = poolOdds(db.prepare('SELECT entry, max_limit FROM pool_template').all(), db.prepare('SELECT type, spawnId, poolSpawnId, chance FROM pool_members WHERE type IN (1, 2)').all());
	const grid = nodeGrid(objects, project, names);
	const rows = db.prepare('SELECT g.guid, g.map, g.position_x AS x, g.position_y AS y, g.spawntimesecs AS respawn, t.name FROM gameobject g JOIN gameobject_template t ON t.entry = g.id WHERE t.type IN (3, 25) ORDER BY g.guid').all();
	const maps = {};
	for (const r of rows) {
		if (!names.has(r.name) || r.respawn >= DAY) continue;
		const map = nearestMap(grid, r.map, r.x, r.y);
		if (map === null) continue;
		const b = project.bounds(map);
		if (b.c !== r.map) continue;
		const u = odds(r.guid);
		if (!(u > 0)) continue;
		const z = (maps[map] = maps[map] || { live: !(frames.era && frames.era[String(map)]), kinds: {} });
		const k = (z.kinds[r.name] = z.kinds[r.name] || { respawn: [], pts: [] });
		k.respawn.push(r.respawn);
		k.pts.push([round(((r.y - b.left) / (b.right - b.left)) * 100, 1), round(((r.x - b.top) / (b.bottom - b.top)) * 100, 1), round(u, 2)]);
	}
	const out = {};
	for (const map of Object.keys(maps).sort((a, b) => a - b)) {
		const z = maps[map];
		const kinds = {};
		for (const name of Object.keys(z.kinds).sort()) {
			const k = z.kinds[name];
			const sorted = k.respawn.slice().sort((a, b) => a - b);
			const pts = k.pts.sort((a, b) => a[0] - b[0] || a[1] - b[1] || a[2] - b[2]);
			kinds[name] = { respawn: sorted[sorted.length >> 1], pts: pts.map((p) => p.join(',')).join(' ') };
		}
		out[map] = z.live ? { f: 'l', kinds } : { kinds };
	}
	return out;
}

// Every herb, ore and skinning record of the archive: { kind: 'herb'|'mine'|'skin', name (node kind,
// or the beast's level for skins), person, items: { item: n }, at (herb and ore on a map with bounds:
// the point where the player looted it, { x, y, f } as the projector gives it) }, one per node (a vein's
// loot windows joined) or skinning.
function readGathers(dir, objects, npcs, project) {
	const names = fs.readdirSync(dir).filter((n) => n.endsWith('.json') && n !== 'config.json').sort();
	const cfgFile = path.join(dir, 'config.json');
	const exclude = new Set(fs.existsSync(cfgFile) ? JSON.parse(fs.readFileSync(cfgFile, 'utf8')).exclude || [] : []);
	const P = peopleOf(names);
	const out = [];
	for (const name of names) {
		if (exclude.has(P.contributor(name))) continue;
		const text = fs.readFileSync(path.join(dir, name), 'utf8');
		if (!/"gather":\s*"(herb|mine|skin)"/.test(text)) continue;
		const s = JSON.parse(text);
		if (exclude.has(s.contributor)) continue;
		const person = P.person(name) || s.contributor;
		let last = null;
		for (const e of s.events || []) {
			if (!e || e.e !== 'drop' || !['herb', 'mine', 'skin'].includes(e.gather)) continue;
			const items = {};
			for (const i of e.items || []) items[i.item] = (items[i.item] || 0) + (i.count || 1);
			if (e.gather === 'skin') {
				const n = npcs[e.npc];
				if (n && n.level) out.push({ kind: 'skin', name: String(n.level), person, items });
				continue;
			}
			const o = objects[e.object];
			if (!o || !Number.isFinite(e.x) || !e.map) continue;
			const pt = project.point(e.map, e.x, e.y, 'l');
			if (last && last.object === e.object && e.t - last.t <= NODE_SECONDS && dist(last.pt, pt) <= NODE_YARDS) {
				for (const [item, n] of Object.entries(items)) last.rec.items[item] = (last.rec.items[item] || 0) + n;
				last.t = e.t;
				continue;
			}
			const rec = { kind: e.gather, name: o.name, map: e.map, person, items };
			if (pt.c >= 0) rec.at = { x: pt.x, y: pt.y, f: pt.f };
			out.push(rec);
			last = { object: e.object, t: e.t, pt, rec };
		}
	}
	return out;
}

// Records -> { <key>: { nodes, people, items: { item: per node } } }, keys with MIN_NODES records.
function perNode(records) {
	const by = new Map();
	for (const r of records) {
		if (!by.has(r.name)) by.set(r.name, { nodes: 0, people: new Set(), items: {} });
		const e = by.get(r.name);
		e.nodes++;
		e.people.add(r.person);
		for (const [item, n] of Object.entries(r.items)) e.items[item] = (e.items[item] || 0) + n;
	}
	const out = {};
	for (const key of [...by.keys()].sort((a, b) => (/^\d+$/.test(a) && /^\d+$/.test(b) ? a - b : a.localeCompare(b)))) {
		const e = by.get(key);
		if (e.nodes < MIN_NODES) continue;
		const items = {};
		for (const [item, n] of Object.entries(e.items).sort((a, b) => b[1] - a[1] || a[0] - b[0])) if (n / e.nodes >= MIN_ITEM) items[item] = round(n / e.nodes, 2);
		out[key] = { nodes: e.nodes, people: e.people.size, items };
	}
	return out;
}

const median = (list) => {
	const s = list.slice().sort((a, b) => a - b);
	return s[s.length >> 1];
};

// Kinds the world database lacks in a zone but players gather there: their objects.json spawns, a
// point within DEDUPE_YARDS of one already taken left out. Each is up as often as the kind's spawns are
// elsewhere in the database (their median), else as one of the kinds listed at its point.
const DEDUPE_YARDS = 5;
function fill(maps, records, objects, project, frames) {
	const upOf = new Map();
	for (const z of Object.values(maps)) {
		for (const [name, k] of Object.entries(z.kinds)) {
			if (!upOf.has(name)) upOf.set(name, []);
			for (const s of k.pts.split(' ')) upOf.get(name).push(Number(s.split(',')[2]));
		}
	}
	const seen = new Map();
	for (const r of records) {
		if (r.kind === 'skin') continue;
		const k = `${r.map}|${r.name}`;
		if (!seen.has(k)) seen.set(k, new Set());
		seen.get(k).add(r.person);
	}
	const names = new Set([...Object.keys(MINING_NODES), ...Object.keys(HERB_NODES)]);
	const listed = new Map();
	for (const o of Object.values(objects)) {
		if (!names.has(o.name)) continue;
		for (const [map, s] of Object.entries(o.spawns || {})) {
			for (const [x, y] of [...(s.pts || []), ...(s.more || [])]) {
				const pt = project.point(Number(map), x, y, s.f);
				const key = `${map}|${pt.x.toFixed(1)}|${pt.y.toFixed(1)}`;
				if (!listed.has(key)) listed.set(key, { map, pt, kinds: new Set() });
				listed.get(key).kinds.add(o.name);
			}
		}
	}
	const add = new Map();
	for (const { map, pt, kinds } of listed.values()) {
		if (!ZONES[map]) continue;
		for (const name of kinds) {
			const z = maps[map];
			if ((z && z.kinds[name]) || (seen.get(`${map}|${name}`) || new Set()).size < MIN_PEOPLE) continue;
			const k = `${map}|${name}`;
			if (!add.has(k)) add.set(k, []);
			const taken = add.get(k);
			if (taken.some((t) => dist(t.pt, pt) < DEDUPE_YARDS)) continue;
			const u = upOf.has(name) ? median(upOf.get(name)) : 1 / kinds.size;
			taken.push({ pt, row: [round(pt.x, 1), round(pt.y, 1), round(u, 2)] });
		}
	}
	for (const k of [...add.keys()].sort()) {
		const [map, name] = k.split('|');
		if (!maps[map]) maps[map] = frames.era && frames.era[map] ? { kinds: {} } : { f: 'l', kinds: {} };
		const pts = add.get(k).map((t) => t.row).sort((a, b) => a[0] - b[0] || a[1] - b[1] || a[2] - b[2]);
		maps[map].kinds[name] = { src: 'objects', pts: pts.map((p) => p.join(',')).join(' ') };
		maps[map].kinds = Object.fromEntries(Object.entries(maps[map].kinds).sort(([a], [b]) => a.localeCompare(b)));
	}
	const out = {};
	for (const map of Object.keys(maps).sort((a, b) => a - b)) out[map] = maps[map];
	return out;
}

// The kind a variant shares, for telling one spawn from another: "Poor Copper Vein" -> "Copper Vein", an ooze-covered
// vein -> its vein ("Small Thorium Vein" for "Ooze Covered Thorium Vein"), "Large Chunk of Amber" -> "Chunk of
// Amber" when `names` has that kind; else the kind itself.
function familyOf(name, names) {
	for (const t of [name.replace(/^Ooze Covered /, ''), name.replace(/^(Poor|Wilted|Stunted|Large) /, '')]) {
		if (t === name) continue;
		if (names.has(t)) return t;
		if (names.has(`Small ${t}`)) return `Small ${t}`;
	}
	return name;
}

// Points in world yards ({ c, wx, wy, … }), found by distance: add(p); near(p, yards, keep) -> the nearest within
// `yards` that `keep` (optional) accepts, or null.
function worldGrid() {
	const cells = new Map();
	const key = (c, gx, gy) => `${c}|${gx}|${gy}`;
	return {
		add(p) {
			const k = key(p.c, Math.floor(p.wx / MERGE_YARDS), Math.floor(p.wy / MERGE_YARDS));
			if (!cells.has(k)) cells.set(k, []);
			cells.get(k).push(p);
		},
		near(p, yards, keep = null) {
			const gx = Math.floor(p.wx / MERGE_YARDS);
			const gy = Math.floor(p.wy / MERGE_YARDS);
			const r = Math.ceil(yards / MERGE_YARDS);
			let best = null;
			let bestD = Infinity;
			for (let dx = -r; dx <= r; dx++) {
				for (let dy = -r; dy <= r; dy++) {
					for (const q of cells.get(key(p.c, gx + dx, gy + dy)) || []) {
						const d = dist(p, q);
						if (d <= yards && d < bestD && (!keep || keep(q))) {
							best = q;
							bestD = d;
						}
					}
				}
			}
			return best;
		},
	};
}

// The frame of each of the import's points ("e" Era, "l" Forever's), in order. On a map whose two frames differ the
// table mixes them (Mulgore, Redridge Mountains: some spawns in one, some in the other, a few in both): a point is in
// the frame that puts it within MERGE_YARDS of a spawn or a recorded gather of its kind's family (`evidence(map,
// family)`: a worldGrid, or null) when only one of the two does; one that neither or both put there is in the frame
// most of the map's points are found in. A map with one frame, or two alike, is in that one.
function importFrames(points, project, frames, evidence, family) {
	const era = frames.era || {};
	const forever = frames.forever || {};
	const differ = (map) => era[map] && forever[map] && ['left', 'right', 'top', 'bottom'].some((k) => era[map][k] !== forever[map][k]);
	const out = new Array(points.length);
	const byMap = new Map();
	points.forEach((p, i) => {
		const map = String(p.map);
		if (!byMap.has(map)) byMap.set(map, []);
		byMap.get(map).push(i);
	});
	for (const [map, idx] of byMap) {
		if (!differ(map)) {
			for (const i of idx) out[i] = era[map] ? 'e' : 'l';
			continue;
		}
		const found = idx.map((i) => {
			const p = points[i];
			const ev = evidence(map, family(p.name));
			const at = (f) => Boolean(ev && ev.near(project.point(Number(map), p.x, p.y, f), MERGE_YARDS));
			const e = at('e');
			return e === at('l') ? null : e ? 'e' : 'l';
		});
		const most = found.filter((f) => f === 'l').length > found.filter((f) => f === 'e').length ? 'l' : 'e';
		idx.forEach((i, j) => {
			out[i] = found[j] || most;
		});
	}
	return out;
}

// Merge the import's and the recorded points into `maps` (spawnTable and fill's shape, changed in place: the world
// database's and objects.json's points): `fn` = [{ map, name, x, y }] (node-import.json's points, in the frames
// importFrames finds), `recorded` = [{ map, name, x, y, f, person }]. The import is the authority for each map and kind
// it lists (the file's header). Returns per map and kind the points kept by source (`import`, `db`, `objects`,
// `recorded`), `twin` the import's points it lists twice, `matched` the database's or objects.json's spawns an import
// point of their kind stands on, `onImport` their others on an import point of their family (a second spawn, a
// variant), and `dropped` the points left out as unconfirmed: { map: { name: { import, db, …, dropped: { db, objects,
// recorded } } } } (zero counts left out).
function merge(maps, { fn = [], recorded = [] }, project, frames) {
	const names = new Set([...fn.map((p) => p.name), ...recorded.map((p) => p.name)]);
	for (const z of Object.values(maps)) for (const name of Object.keys(z.kinds)) names.add(name);
	const family = (name) => familyOf(name, names);
	const upOf = new Map();
	const respawnOf = new Map();
	const lists = new Map(); // "map|name" -> { map, name, olds, oldGrid, old: sum u | null, pts, taken, from, covered }
	const stats = {};
	const listOf = (map, name) => {
		const key = `${map}|${name}`;
		let l = lists.get(key);
		if (!l) {
			l = { map: String(map), name, olds: [], oldGrid: worldGrid(), old: null, pts: [], taken: worldGrid(), from: {}, covered: false };
			lists.set(key, l);
			((stats[map] = stats[map] || {})[name] = l.from);
		}
		return l;
	};
	const count = (o, key) => {
		o[key] = (o[key] || 0) + 1;
	};
	const place = (l, p) => {
		l.taken.add(p);
		l.pts.push(p);
		count(l.from, p.src);
	};
	const drop = (l, src) => count((l.from.dropped = l.from.dropped || {}), src);
	// "map|family" -> worldGrid: every source's points (the import's frames), the import's points, the recorded ones.
	const evidence = new Map();
	const imported = new Map();
	const gathered = new Map();
	const groupOf = (store, map, name) => {
		const key = `${map}|${family(name)}`;
		if (!store.has(key)) store.set(key, worldGrid());
		return store.get(key);
	};
	for (const [map, z] of Object.entries(maps)) {
		for (const [name, k] of Object.entries(z.kinds)) {
			const l = listOf(map, name);
			const src = k.src === 'objects' ? 'objects' : 'db';
			let sum = 0;
			for (const s of k.pts ? k.pts.split(' ') : []) {
				const [x, y, u] = s.split(',').map(Number);
				const pt = project.point(Number(map), x, y, z.f || 'e');
				const p = { x, y, u, c: pt.c, wx: pt.wx, wy: pt.wy, src };
				l.olds.push(p);
				l.oldGrid.add(p);
				groupOf(evidence, map, name).add(p);
				sum += u;
				if (!upOf.has(name)) upOf.set(name, []);
				upOf.get(name).push(u);
			}
			l.old = sum;
			if (k.respawn) {
				if (!respawnOf.has(name)) respawnOf.set(name, []);
				respawnOf.get(name).push(k.respawn);
			}
		}
	}
	const gathers = [];
	for (const p of recorded) {
		const live = !(frames.era && frames.era[String(p.map)]);
		const pt = project.point(Number(p.map), p.x, p.y, p.f || (live ? 'l' : 'e'));
		if (!(pt.c >= 0)) continue;
		const r = { map: String(p.map), name: p.name, person: p.person, x: round(pt.x, 2), y: round(pt.y, 2), u: null, c: pt.c, wx: pt.wx, wy: pt.wy, src: 'recorded' };
		gathers.push(r);
		groupOf(evidence, r.map, r.name).add(r);
		groupOf(gathered, r.map, r.name).add(r);
	}
	// The import's points, each where its frame puts it (two decimals: the markers' precision); a spawn it lists twice
	// once. Each takes the `u` of its kind's spawn it stands on.
	const fnFrames = importFrames(fn, project, frames, (map, fam) => evidence.get(`${map}|${fam}`) || null, family);
	fn.forEach((p, i) => {
		const pt = project.point(Number(p.map), p.x, p.y, fnFrames[i]);
		if (!(pt.c >= 0)) return;
		const l = listOf(p.map, p.name);
		l.covered = true;
		const q = { x: round(pt.x, 2), y: round(pt.y, 2), u: null, c: pt.c, wx: pt.wx, wy: pt.wy, src: 'import' };
		if (l.taken.near(q, TWIN_YARDS)) return count(l.from, 'twin');
		const on = l.oldGrid.near(q, MERGE_YARDS, (o) => !o.used);
		if (on) {
			on.used = true;
			q.u = on.u;
		}
		place(l, q);
		groupOf(imported, l.map, l.name).add(q);
	});
	const fnNear = (map, name, p) => {
		const g = imported.get(`${map}|${family(name)}`);
		return Boolean(g && g.near(p, MERGE_YARDS));
	};
	// Where a source agrees with the import: DB_AGREE of its spawns of the import's kinds on a map within MERGE_YARDS of
	// one ("map|src" -> { n, on }).
	const agree = new Map();
	for (const l of lists.values()) {
		if (!l.covered) continue;
		for (const o of l.olds) {
			const key = `${l.map}|${o.src}`;
			const a = agree.get(key) || { n: 0, on: 0 };
			a.n++;
			if (o.used || fnNear(l.map, l.name, o)) a.on++;
			agree.set(key, a);
		}
	}
	const agrees = (map, src) => {
		const a = agree.get(`${map}|${src}`);
		return Boolean(a && a.n && a.on / a.n >= DB_AGREE);
	};
	const gatheredNear = (map, name, p, keep = null) => {
		const g = gathered.get(`${map}|${family(name)}`);
		return Boolean(g && g.near(p, MERGE_YARDS, keep));
	};
	// The other sources' points: one on an import point of its family is that spawn; on a map and kind the import lists,
	// the rest stay only when confirmed: by a source that agrees with the import on the map, or by players' gathers there
	// (a database or objects.json spawn with one recorded beside it, a gather that two players recorded).
	for (const l of lists.values()) {
		for (const o of l.olds) {
			if (o.used) {
				count(l.from, 'matched');
				continue;
			}
			if (fnNear(l.map, l.name, o)) {
				count(l.from, 'onImport');
				continue;
			}
			if (!l.covered || agrees(l.map, o.src) || gatheredNear(l.map, l.name, o)) place(l, o);
			else drop(l, o.src);
		}
	}
	for (const r of gathers) {
		const l = listOf(r.map, r.name);
		if (fnNear(r.map, r.name, r) || l.taken.near(r, MERGE_YARDS)) continue;
		if (l.covered && !gatheredNear(r.map, r.name, r, (q) => q.person !== r.person)) drop(l, 'recorded');
		else place(l, r);
	}
	for (const l of lists.values()) {
		const z = (maps[l.map] = maps[l.map] || (frames.era && frames.era[l.map] ? { kinds: {} } : { f: 'l', kinds: {} }));
		if (!l.pts.length) {
			delete z.kinds[l.name];
			continue;
		}
		const k = (z.kinds[l.name] = z.kinds[l.name] || {});
		delete k.src;
		if (l.olds.length) {
			const start = median(l.olds.map((p) => p.u));
			for (const p of l.pts) if (p.u === null) p.u = start;
			const sum = l.pts.reduce((a, p) => a + p.u, 0);
			const scale = sum > 0 ? l.old / sum : 1;
			for (const p of l.pts) p.u = Math.max(0.01, round(p.u * scale, 2));
		} else {
			const u = upOf.has(l.name) ? median(upOf.get(l.name)) : UP_DEFAULT;
			for (const p of l.pts) p.u = u;
			if (respawnOf.has(l.name)) k.respawn = median(respawnOf.get(l.name));
		}
		if (l.pts.every((p) => p.src === 'objects')) k.src = 'objects';
		const pts = l.pts.map((p) => [p.x, p.y, p.u]).sort((a, b) => a[0] - b[0] || a[1] - b[1] || a[2] - b[2]);
		k.pts = pts.map((p) => p.join(',')).join(' ');
	}
	for (const z of Object.values(maps)) z.kinds = Object.fromEntries(Object.entries(z.kinds).sort(([a], [b]) => a.localeCompare(b)));
	const out = {};
	for (const map of Object.keys(maps).sort((a, b) => a - b)) if (Object.keys(maps[map].kinds).length) out[map] = maps[map];
	for (const key of Object.keys(maps)) delete maps[key];
	Object.assign(maps, out);
	return stats;
}

// The import's points of `kinds` (nodeKinds) as merge() points. Fishing pools (line 356) come from the world
// database alone: the third-party pool table mixes coastal and freshwater pool types at the same coordinates
// (Sagefish Schools off the Barrens, Westfall and Darkshore coasts; Oily Blackmouth Schools in Loch Modan and
// Silverpine's Lordamere Lake; Firefin and Oily Blackmouth in Stonetalon's Mirkfallon Lake).
function importPoints(imported, kinds) {
	const out = [];
	for (const [map, z] of Object.entries(imported.maps)) {
		for (const [name, pts] of Object.entries(z)) {
			const k = kinds.get(name);
			if (k && k.line !== 356) for (const [x, y] of pts) out.push({ map, name, x, y });
		}
	}
	return out;
}

// The recorded herb and ore gathers of `kinds` as merge() points.
function recordedPoints(records, kinds) {
	return records.filter((r) => r.at && kinds.has(r.name)).map((r) => ({ map: String(r.map), name: r.name, x: r.at.x, y: r.at.y, f: r.at.f, person: r.person }));
}

// The table: { maps, yields, skins } and, for the report, `stats` (merge()'s counts).
function derive({ tdbFile, recordingsDir, objects, npcs, project, frames, imported = IM.load() }) {
	const { DatabaseSync } = require('node:sqlite');
	const kinds = nodeKinds(objects, imported);
	const db = new DatabaseSync(tdbFile, { readOnly: true });
	let maps;
	try {
		maps = spawnTable(db, objects, project, frames, new Set(kinds.keys()));
	} finally {
		db.close();
	}
	const records = readGathers(recordingsDir, objects, npcs, project);
	maps = fill(maps, records, objects, project, frames);
	const stats = merge(maps, { fn: importPoints(imported, kinds), recorded: recordedPoints(records, kinds) }, project, frames);
	return { maps, yields: perNode(records.filter((r) => r.kind !== 'skin')), skins: perNode(records.filter((r) => r.kind === 'skin')), stats, kinds };
}

// The file's text: one line per zone map and node kind, per yield and per skin level.
function render(table) {
	const L = ['{', `\t"about": ${JSON.stringify(ABOUT)},`, '\t"maps": {'];
	const ids = Object.keys(table.maps);
	ids.forEach((map, i) => {
		const z = table.maps[map];
		const names = Object.keys(z.kinds);
		L.push(`\t\t${JSON.stringify(map)}: {${z.f ? ` "f": ${JSON.stringify(z.f)},` : ''} "kinds": {`);
		names.forEach((name, j) => L.push(`\t\t\t${JSON.stringify(name)}: ${JSON.stringify(z.kinds[name])}${j < names.length - 1 ? ',' : ''}`));
		L.push(`\t\t} }${i < ids.length - 1 ? ',' : ''}`);
	});
	L.push('\t},');
	for (const key of ['yields', 'skins']) {
		const keys = Object.keys(table[key]);
		L.push(`\t${JSON.stringify(key)}: {`);
		keys.forEach((k, i) => L.push(`\t\t${JSON.stringify(k)}: ${JSON.stringify(table[key][k])}${i < keys.length - 1 ? ',' : ''}`));
		L.push(`\t}${key === 'yields' ? ',' : ''}`);
	}
	L.push('}', '');
	return L.join('\n');
}

let cached = null;
// The committed table, or an empty one without it.
function load() {
	if (!cached) cached = fs.existsSync(FILE) ? JSON.parse(fs.readFileSync(FILE, 'utf8')) : { maps: {}, yields: {}, skins: {} };
	return cached;
}

// The spawns of `table`'s kinds on `map` as route points, weighted for the band [from, to):
// { name, req, up, w, pt }. `nodes`: a table in the file's shape (tests), else the committed one.
const pointCache = new WeakMap();
function nodePoints(project, { table, map, from, to, nodes = null }) {
	const t = nodes || load();
	const z = t.maps[String(map)];
	if (!z) return [];
	if (!pointCache.has(t)) pointCache.set(t, new Map());
	const cache = pointCache.get(t);
	const key = `${map}`;
	let all = cache.get(key);
	if (!all || all.project !== project) {
		all = { project, list: [] };
		for (const [name, k] of Object.entries(z.kinds)) {
			for (const s of k.pts ? k.pts.split(' ') : []) {
				const [x, y, u] = s.split(',').map(Number);
				all.list.push({ name, up: u, pt: project.point(Number(map), x, y, z.f || 'e') });
			}
		}
		cache.set(key, all);
	}
	const out = [];
	for (const p of all.list) {
		const req = table[p.name];
		if (req === undefined) continue;
		const bw = bandWeight(req, from, to);
		if (bw <= 0) continue;
		out.push({ name: p.name, req, up: p.up, w: bw * p.up, pt: p.pt });
	}
	return out;
}

// Seconds a kind takes to come back on `map` (the median spawn's), or null.
function respawnOf(map, name, nodes = null) {
	const z = (nodes || load()).maps[String(map)];
	return (z && z.kinds[name] && z.kinds[name].respawn) || null;
}

module.exports = { FILE, ABOUT, DAY, MIN_NODES, MIN_PEOPLE, MERGE_YARDS, nodeKinds, spawnTable, readGathers, perNode, fill, merge, importPoints, recordedPoints, derive, render, load, nodePoints, respawnOf };
