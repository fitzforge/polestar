'use strict';
// Resolver: turns a parsed guide into the compiled structure of
// docs/ARCHITECTURE.md ("Guide data"), filling titles, names, entities,
// coordinates, objective indexes and counts from reference data
// (docs/GUIDE_FORMAT.md, "What the compiler fills in").
//
// resolveGuide(ast, data, diag, { pack, author }) -> guide (`author`: the pack's, for a guide without one)
// Compiled goals and steps carry non-enumerable `_line` (source line) for the
// validator; everything enumerable is part of the compiled schema.

const SPAWN_CHECK_YARDS = 50;
// The fix hint for an id that is not in the reference data.
const FIND_ID_HINT = 'find the id with `polestar find <name>`, or give its name in quotes';

const { buildCandidates } = require('./candidates');
const { farmSpots } = require('./farmspots');
const { applicable, raceSides, characterKeys, whoLabel } = require('./conditions');
const { objectiveLabel } = require('./data');
const { checkLocation } = require('./places');
const { blockingPrereqs, closedByOf } = require('../data/prereqs');
const { clusterPoints, scaleOf } = require('../questdb/cluster');
const { groupOf, isElite, isRare, hostileTo, dungeonNamed } = require('./group');
const { escortOf } = require('./escort');
const { goalHeight, spotHeight, gotoHeights } = require('./heights');
const { goalArea, goalNode, goalInnkeeper, goalFlightMaster } = require('./places');
const { areaNamed } = require('../data/areas');
const { levelRange, SPECS, specList } = require('./when');
const { taughtSpellName } = require('./tokens');
// The spells of the specialisation choice `spell` is one of (when.js SPECS), ascending: what a `spec` goal or
// predicate carries as `specs`, the engine's key for the player's pick. null for a spell that is none.
const specSpells = (spell) => {
	const list = specList(spell);
	return list ? list.map(([s]) => s).sort((a, b) => a - b) : null;
};
// "9788 (Armorsmith), 9787 (Weaponsmith), ...": every specialisation spell, for the error on any other.
const specChoices = () => SPECS.flat().map(([s, n]) => `${s} (${n})`).join(', ');

// A collect's sources are named only for an item that few creatures or
// objects drop (at 2% or more, with spawns); past this it drops everywhere.
const MAX_NAMED_SOURCES = 8;

// An item only one or two located sources of one kind drop is named after
// them when each drops it at this percentage or more (#1556); under it, or at
// an unknown chance (0), the data's drop list is no guide to where to farm it.
const FEW_SOURCES_BAR = 20;

// A rare that tops an item's droppers gives way to the normal ones (rareLeads)
// when one of them drops it at this percentage or more: the common mobs are
// where it is farmed (#3578).
const COMMON_SOURCE_BAR = 5;

// `fromNpcs` on a collect: the mobs its point and spots belong to, for the
// target button, which cycles at most this many names.
const MAX_SOURCE_NPCS = 5;
// With `fromNpcsAt` (spotNpcs), `fromNpcs` goes on up to the import string's
// cap (pack/importstring.js LIMITS.fromNpcs), and the string stays under its
// text cap (LIMITS.text).
const MAX_SPOT_NPCS = 32;
const MAX_SPOT_NPCS_TEXT = 4096;

// A collect's droppers this many levels or more above its quest (by their
// lowest level) do not set the likely-dropper bar where they would crowd out
// the droppers nearer the quest's level (levelSplit): a level 7 player farms
// the level 5 Timberlings beside Denalan, not the level 10 Elder Timberlings
// 1,400 yards away (#327).
const ABOVE_QUEST_LEVELS = 3;

// Standard rank caps and the skill each rank can first be trained at (Classic).
const RANK_CAPS = [75, 150, 225, 300];
const RANK_MIN_SKILL = [0, 50, 125, 225];
const RANK_NAMES = ['Apprentice', 'Journeyman', 'Expert', 'Artisan'];

function round2(n) {
	const r = Math.round(n * 100) / 100;
	return Object.is(r, -0) ? 0 : r;
}

function hidden(obj, key, value) {
	Object.defineProperty(obj, key, { value, enumerable: false, writable: true, configurable: true });
	return obj;
}

function setIf(obj, key, value) {
	if (value !== undefined && value !== null && value !== '') obj[key] = value;
}

function nameOf(data, kind, id) {
	const e = kind === 'npc' ? data.npc(id) : kind === 'object' ? data.object(id) : kind === 'item' ? data.item(id) : null;
	return e && e.name ? String(e.name) : null;
}

// Distance between two points on one map: yards when the map's size is
// known, else map percent.
function distance(data, map, ax, ay, bx, by) {
	const size = data.mapSize(map);
	const dx = (ax - bx) * (size ? size.w / 100 : 1);
	const dy = (ay - by) * (size ? size.h / 100 : 1);
	return Math.sqrt(dx * dx + dy * dy);
}

// Pick an entity and a point for it. candidates: [{ kind, id }] in priority
// order (e.g. by drop chance). -> { cand, map, x, y, f, sources, elites } |
// { cand } (no usable spawns) | null (no candidates). `sources`: the
// candidates the point was chosen among on its map (the likely droppers
// there), `elites`: the elite droppers there passed over for them (see onMap).
// opts: { usedMaps, sides, rares, qlvl } (`sides`: the factions the goal
// applies to, for passing over elite droppers; `qlvl`: a collect's quest
// level, for passing over droppers far above it).
//
// Maps are tried in this order: the current zone, then maps the guide has
// already used (most recent first). On the first map where any candidate
// spawns, the spawn nearest the previous goal wins when that goal is on the
// same map; otherwise the centroid of the highest-priority candidate there.
// Only when no candidate spawns on any of those maps does the first candidate
// with spawns fall back to its largest map.
function pickSpawn(data, candidates, zoneMap, prev, opts = {}) {
	if (!candidates.length) return null;
	const all = candidates.map((cand) => ({ cand, spawns: data.spawns(cand.kind, cand.id) }));
	const centroid = (cand, s) => {
		let sx = 0;
		let sy = 0;
		for (const p of s.pts) {
			sx += p[0];
			sy += p[1];
		}
		return point(cand, s.map, sx / s.pts.length, sy / s.pts.length, s.f);
	};
	const maps = [];
	if (zoneMap != null) maps.push(zoneMap);
	for (const m of opts.usedMaps || []) if (!maps.includes(m)) maps.push(m);
	for (const m of maps) {
		const { on, elites } = onMap(data, all, m, opts.sides, opts.rares, opts.qlvl);
		if (!on.length) continue;
		const found = { sources: on.map((o) => o.cand), elites: elites.map((o) => o.cand) };
		if (prev && prev.map === m) {
			let best = null;
			for (const { cand, s } of on) {
				for (const p of s.pts) {
					const d = distance(data, m, p[0], p[1], prev.x, prev.y);
					if (!best || d < best.d) best = { d, cand, x: p[0], y: p[1], f: s.f };
				}
			}
			return { ...point(best.cand, m, best.x, best.y, best.f), ...found };
		}
		return { ...centroid(on[0].cand, on[0].s), ...found };
	}
	for (const { cand, spawns } of all) {
		if (!spawns.length) continue;
		const s = spawns.reduce((a, b) => (b.pts.length > a.pts.length ? b : a));
		return { ...centroid(cand, s), sources: [cand] };
	}
	return { cand: candidates[0] };
}

// The candidates ([{ cand, spawns }]) that spawn on `map`, with their spawns
// there. -> { on: [{ cand, s }], elites: [{ cand, s }] }
//
// With `sides` (the factions the goal applies to): where elites (group.js
// isElite) drop it beside normal sources (a non-elite npc hostile to a side,
// or an object), each at 1% or more (any chance when nothing here drops it
// at 1%), only the normal ones count, at any chance the elites have: a
// player farms the normal mobs, not the elite camp beside them. The elites
// passed over are `elites` (spawnSpots keeps the arrow out of their camps).
// An item only elites drop here keeps them. With `rares` (see rareLeads) a
// rare (isRare) is passed over the same way. With `qlvl` (a collect's quest
// level), droppers ABOVE_QUEST_LEVELS or more above it are passed over where
// they would crowd out the droppers nearer its level, or would be named beside
// them (levelSplit).
//
// Sources with a drop chance: only the likely ones count (at least half the
// best chance here; sub-1% drops only when nothing better drops here).
function onMap(data, all, map, sides, rares = false, qlvl) {
	let on = [];
	let elites = [];
	for (const { cand, spawns } of all) {
		const s = spawns.find((sp) => sp.map === map);
		if (s) on.push({ cand, s });
	}
	const chanceOf = (o) => o.cand.chance || 0;
	const split = sides ? eliteSplit(data, on.map((o) => o.cand), sides, rares) : null;
	if (split) {
		elites = on.filter((o) => split.elites.includes(o.cand));
		on = on.filter((o) => split.normal.includes(o.cand));
	}
	const level = levelSplit(data, on.map((o) => o.cand), qlvl);
	if (level) on = on.filter((o) => level.near.includes(o.cand));
	if (on.some((o) => typeof o.cand.chance === 'number')) {
		const best = Math.max(...on.map(chanceOf));
		const likely = on.filter((o) => chanceOf(o) >= best / 2 && (chanceOf(o) >= 1 || best < 1));
		if (likely.length) on = likely;
	}
	return { on, elites };
}

// The NPC sources a goal's point and spawn areas belong to (pickSpawn's
// `sources`, onMap's likely droppers on that map), `first` (the source the
// point itself belongs to, when it is one of them) leading: the mobs the
// arrow leads to. The target button names them, which the item's own droppers
// cannot give it, as those rank over the whole world: the best droppers of an
// item many creatures drop are usually in other zones (Small Spider Leg's are
// in Elwynn Forest, Loch Modan and Silverpine, not the Teldrassil spiders a
// Teldrassil goal points at). Objects are left out: a macro can only target a
// creature.
// -> [{ npc, npcName }] | undefined
function sourceNpcs(data, first, sources) {
	const list = sources || [];
	const out = [];
	const seen = new Set();
	for (const s of list.includes(first) ? [first, ...list] : list) {
		if (out.length >= MAX_SOURCE_NPCS) break;
		if (!s || s.kind !== 'npc' || seen.has(s.id)) continue;
		seen.add(s.id);
		const rec = data.npc(s.id);
		if (rec && rec.name) out.push({ npc: s.id, npcName: String(rec.name) });
	}
	return out.length ? out : undefined;
}

// A collect's target names follow each spot's connected spawn areas (#1869):
// overlapping bear populations share targets, while separate centaur camps
// stay apart (#1616). The spot's own sources (radius + 1 yd) lead, then other
// kinds linked through eligible NPC spawns within STRAY_YARDS. Only emitted
// when a source was missing from `fromNpcs`; its original order and caps stay.
// If the expanded mapping exceeds the text cap, retain the local mapping.
// `linked` (default: every source): the sources an area may add. A
// hand-placed point passes the droppers at the point: the author chose that
// camp over the others, so a chain of spawns must not bring the others back
// (Hillsbrad's 32-34 yetis beside the Foothill Caverns, #1695).
function spotNpcs(data, goal, sources, map, f, linked) {
	const spots = goal.spots || [];
	if (spots.length < 2 || !data.mapSize(map)) return;
	const mobs = [];
	for (const s of sources || []) {
		if (!s || s.kind !== 'npc') continue;
		const name = nameOf(data, 'npc', s.id);
		const pts = spawnPointsOf(data, [s], map, f);
		if (name && pts.length) mobs.push({ id: s.id, name, pts });
	}
	const initial = goal.fromNpcs || [];
	if (mobs.every((m) => initial.some((n) => n.npc === m.id))) return;
	const at = spots.map((spot) => {
		const here = [];
		mobs.forEach((m, i) => {
			const n = m.pts.filter((p) => distance(data, map, p[0], p[1], spot.x, spot.y) <= spot.r + 1).length;
			if (n > 0) here.push([i, n]);
		});
		return here.sort((a, b) => b[1] - a[1] || a[0] - b[0]);
	});
	const local = packSpotNpcs(initial, mobs, at);
	const links = mobs.map((m) => !linked || linked.some((s) => s && s.kind === 'npc' && s.id === m.id));
	const pts = mobs.flatMap((m) => m.pts);
	const owners = mobs.flatMap((m, i) => m.pts.map(() => i));
	const areas = spawnAreas(pts, data.frame(map));
	const expanded = spots.map((spot, si) => {
		const counts = mobs.map(() => 0);
		for (const area of areas) {
			if (!area.some((p) => distance(data, map, pts[p][0], pts[p][1], spot.x, spot.y) <= spot.r + 1)) continue;
			for (const p of area) counts[owners[p]]++;
		}
		const localIds = new Set(at[si].map(([i]) => i));
		const extra = counts.map((n, i) => [i, n]).filter(([i, n]) => n > 0 && links[i] && !localIds.has(i));
		extra.sort((a, b) => b[1] - a[1] || a[0] - b[0]);
		return [...at[si], ...extra];
	});
	// Reserve every original local name before connected additions: the 32-name
	// cap must not evict a creature that spawns at one of the marker circles.
	const joined = packSpotNpcs(local.list, mobs, expanded);
	if (!local.missingSources && !joined.missingSources) return;
	const result = joined.packed.length <= MAX_SPOT_NPCS_TEXT ? joined : local;
	if ((!local.missingSources && result === local) || result.packed.length > MAX_SPOT_NPCS_TEXT) return;
	goal.fromNpcs = result.list;
	goal.fromNpcsAt = result.packed;
}

function packSpotNpcs(initial, mobs, at) {
	const list = [...initial];
	const ids = list.map((n) => n.npc);
	const total = mobs.map(() => 0);
	for (const here of at) for (const [i, n] of here) total[i] += n;
	const left = mobs.map((_, i) => i).filter((i) => total[i] > 0 && !ids.includes(mobs[i].id));
	left.sort((a, b) => total[b] - total[a] || a - b);
	for (const i of left) {
		if (list.length >= MAX_SPOT_NPCS) break;
		list.push({ npc: mobs[i].id, npcName: mobs[i].name });
		ids.push(mobs[i].id);
	}
	const packed = at.map((here) => here.map(([i]) => ids.indexOf(mobs[i].id)).filter((k) => k >= 0).map((k) => k + 1).join(',')).join(';');
	return { list, packed, missingSources: left.length > 0 };
}

// A `loop` collect's target names: the droppers at each of the author's points
// (#1616), not the map's best ones the arrow would otherwise pick from (Kolkar
// Village's search named Gelkis and Magram centaurs from across Desolace once
// recorded chances reordered them). The likely droppers on the map (onMap's)
// that spawn within a point's radius lead, the most spawns first; a point none
// of them spawns at names every dropper spawning there, so a camp whose mobs a
// better chance elsewhere passed over still has its targets; a point no
// dropper spawns at names the loop's others. Points that all name the same mobs,
// five at most, share the plain list; otherwise each has its own (`fromNpcsAt`). With no
// dropper at any point, the goal keeps the map's.
function loopNpcs(data, goal, drops, map, f) {
	const spots = goal.spots || [];
	if (!spots.length || !data.mapSize(map)) return;
	const mobsOf = (list) => list
		.filter((s) => s && s.kind === 'npc')
		.map((s) => ({ id: s.id, name: nameOf(data, 'npc', s.id), pts: spawnPointsOf(data, [s], map, f) }))
		.filter((m) => m.name && m.pts.length);
	const likely = mobsOf(drops.likely);
	const every = mobsOf(drops.all);
	const at = (mobs, spot) => mobs
		.map((m) => ({ m, n: m.pts.filter((p) => distance(data, map, p[0], p[1], spot.x, spot.y) <= spot.r + 1).length }))
		.filter((x) => x.n > 0)
		.sort((a, b) => b.n - a.n)
		.map((x) => x.m);
	const per = spots.map((spot) => {
		const own = at(likely, spot);
		return own.length ? own : at(every, spot);
	});
	const list = [];
	for (const here of per) for (const m of here) if (!list.some((n) => n.npc === m.id)) list.push({ npc: m.id, npcName: m.name });
	if (!list.length) return;
	const ids = per.map((here) => (here.length ? here.map((m) => m.id) : list.map((n) => n.npc)));
	delete goal.fromNpcsAt;
	if (list.length <= MAX_SOURCE_NPCS && ids.every((l) => l.length === list.length)) {
		goal.fromNpcs = list.slice(0, MAX_SOURCE_NPCS);
		return;
	}
	const kept = list.slice(0, MAX_SPOT_NPCS);
	const packed = ids.map((l) => l.map((id) => kept.findIndex((n) => n.npc === id) + 1).filter((k) => k > 0).join(',')).join(';');
	if (packed.length > MAX_SPOT_NPCS_TEXT) {
		goal.fromNpcs = list.slice(0, MAX_SOURCE_NPCS);
		return;
	}
	goal.fromNpcs = kept;
	goal.fromNpcsAt = packed;
}

// The quests that hand item `item` over when taken (their `sourceItem`), by
// quest id; the index is built once per data object.
const handedOver = new WeakMap();
function questsHandingOver(data, item) {
	let by = handedOver.get(data);
	if (!by) {
		by = new Map();
		for (const [id, q] of Object.entries(data.quests)) {
			if (q && typeof q.sourceItem === 'number') {
				if (!by.has(q.sourceItem)) by.set(q.sourceItem, []);
				by.get(q.sourceItem).push(Number(id));
			}
		}
		handedOver.set(data, by);
	}
	return by.get(item) || [];
}

// The creatures a `kill` or `use` goal's quest objective credits when the
// data lists several (#1614): Kodo Roundup counts a tamed Aged, Dying or
// Ancient Kodo, and the Kodo Kombobulator the quest hands over works on all
// three. A `kill` bound to such an objective, or a `use` bound to one or of
// the item such a quest hands over (its `sourceItem`), gets them as
// `fromNpcs`, the goal's own creature first, so the target button names
// each. -> [{ npc, npcName }] | undefined
function creditNpcs(data, goal) {
	const credited = (quest, oi) => {
		const q = data.quest(quest);
		const objs = (q && Array.isArray(q.objectives) && q.objectives) || [];
		const picked = oi === undefined ? objs : Number.isInteger(oi) && oi >= 1 && objs[oi - 1] ? [objs[oi - 1]] : [];
		return picked.filter((o) => o && o.type === 'kill' && Array.isArray(o.credit) && o.credit.length > 1).flatMap((o) => o.credit);
	};
	let ids = [];
	if (goal.t === 'kill' && goal.quest !== undefined && goal.oi !== undefined) ids = credited(goal.quest, goal.oi);
	else if (goal.t === 'use' && goal.quest !== undefined) ids = credited(goal.quest, goal.oi);
	else if (goal.t === 'use' && goal.item !== undefined) ids = questsHandingOver(data, goal.item).flatMap((q) => credited(q, undefined));
	if (!ids.length) return undefined;
	const order = ids.includes(goal.npc) ? [goal.npc, ...ids] : ids;
	const seen = new Set();
	const out = [];
	for (const id of order) {
		if (out.length >= MAX_SOURCE_NPCS) break;
		if (seen.has(id)) continue;
		seen.add(id);
		const name = nameOf(data, 'npc', id);
		if (name) out.push({ npc: id, npcName: name });
	}
	return out.length ? out : undefined;
}

// The sources a hand-placed point stands among: those with a spawn within
// `near` yards of it (handSpots' own test for a point the data knows),
// nearest spawn first. The point is the author's, so the creature it belongs
// to is the nearest one, not the best dropper pickSpawn would have chosen.
// -> [{ kind, id, chance? }]
function pointSources(data, sources, map, f, x, y, near) {
	const out = [];
	for (const src of sources) {
		let d = Infinity;
		for (const p of spawnPointsOf(data, [src], map, f)) d = Math.min(d, distance(data, map, p[0], p[1], x, y));
		if (d <= near) out.push({ src, d });
	}
	out.sort((a, b) => a.d - b.d);
	return out.map((o) => o.src);
}

// Sources ([{ kind, id, chance? }]) that elites (group.js isElite, and rares
// with `rares`) and normal sources (a non-elite npc hostile to one of
// `sides`, or an object) both drop at 1% or more (any chance when none drops
// it at 1%, or none has a chance).
// -> { normal, elites } | null (not both)
function eliteSplit(data, cands, sides, rares = false) {
	const chances = cands.some((c) => typeof c.chance === 'number');
	const best = Math.max(0, ...cands.map((c) => c.chance || 0));
	const real = cands.filter((c) => !chances || (c.chance || 0) >= 1 || best < 1);
	const elites = real.filter((c) => eliteSource(data, c, sides, rares));
	const normal = real.filter((c) => normalSource(data, c, sides, rares));
	return elites.length && normal.length ? { normal, elites } : null;
}

// Sources ([{ kind, id, chance? }], by chance) whose likely ones (at least
// half the best chance; sub-1% drops only when nothing drops it at 1%) leave
// out droppers near a quest's level `qlvl` only because an npc whose lowest
// level is ABOVE_QUEST_LEVELS or more above it drops it at a higher chance:
// `near`, the likely ones among the droppers near the quest's level (their
// own best chance sets the bar), `above`, those far above it. A far-above
// dropper likely beside the near ones is passed over too (#2744: the Elder
// Timberling, level 10, at 100% beside the level 5 Timberlings' 53% for the
// level 5 Timberling Seeds named the Elder on the goal).
// -> { near, above } | null (no quest level, no chances, nothing near the
// quest's level drops it at 1% while something does, or no far-above dropper
// among the likely ones and none near crowded out)
function levelSplit(data, cands, qlvl) {
	if (!(qlvl > 0) || !cands.some((c) => typeof c.chance === 'number')) return null;
	const chanceOf = (c) => c.chance || 0;
	const likely = (list) => {
		const best = Math.max(0, ...list.map(chanceOf));
		return list.filter((c) => chanceOf(c) >= best / 2 && (chanceOf(c) >= 1 || best < 1));
	};
	const above = cands.filter((c) => {
		const n = c.kind === 'npc' ? data.npc(c.id) : null;
		return !!n && Number(n.level) >= qlvl + ABOVE_QUEST_LEVELS;
	});
	const rest = cands.filter((c) => !above.includes(c));
	if (!above.length || !rest.length) return null;
	if (Math.max(...rest.map(chanceOf)) < 1 && Math.max(...cands.map(chanceOf)) >= 1) return null;
	const all = likely(cands);
	const near = likely(rest);
	return near.some((c) => !all.includes(c)) || above.some((c) => all.includes(c)) ? { near, above } : null;
}

// Whether a rare drops the item at the highest chance while normal sources
// drop it at COMMON_SOURCE_BAR% or more: the goal would name the rare ("Kill
// <rare>", or "Kill <rare> or <normal>"), and the arrow would lead to the
// rare's spawns, which are the camps of other mobs (Ribchaser stands among the
// Redridge Mongrels, who drop nothing) or a spot the rare is often away from
// (Alshirr Banebreath, 80%, while every Jadefire satyr drops the Felbind at
// 23%: #3578). Not for an item that drops all over the world.
function rareLeads(data, cands, sides) {
	const top = cands.reduce((a, b) => (b.chance > a.chance ? b : a), cands[0] || { chance: 0 });
	const n = top.kind === 'npc' ? data.npc(top.id) : null;
	if (!n || !isRare(n.rank, n.faction, sides)) return false;
	return cands.some((c) => c.chance >= COMMON_SOURCE_BAR && normalSource(data, c, sides, true));
}

function eliteSource(data, cand, sides, rares) {
	const n = cand.kind === 'npc' ? data.npc(cand.id) : null;
	return !!(n && (isElite(n.rank, n.faction, sides) || (rares && isRare(n.rank, n.faction, sides))));
}

function normalSource(data, cand, sides, rares) {
	if (cand.kind !== 'npc') return true;
	const n = data.npc(cand.id);
	return !!(n && hostileTo(n.faction, sides) && !isElite(n.rank, n.faction, sides) && !(rares && isRare(n.rank, n.faction, sides)));
}

function point(cand, map, x, y, f) {
	return { cand, map, x: round2(x), y: round2(y), f: f === 'e' ? 'e' : undefined };
}

// Spawn areas of a goal whose target is an npc or object (docs/GUIDE_FORMAT.md,
// "Spawn areas"): the spawns of its sources on the goal's map and in its frame,
// clustered with the quest database's clusterPoints. Every spawn lies in a
// spot: the ones the arrow picks by itself come first, the rest follow as
// alternatives (`alt = true`), which the world map marks and the arrow button
// reaches, so a player who finds no target where the arrow led can try every
// other place it spawns. Fewer than two spawns there: none (a single spawn
// stays a point).
//
// Places: a target with at most SPOT_CAP spawns is found at one of a few
// places (a named NPC or a quest object that appears at one of them, or the
// handful of mobs the objective needs), so every place is a spot the arrow
// may pick: spawns within SPOT_CLUSTER_YARDS of each other are one place, at
// least SPOT_MIN_RADIUS wide. Places that reach further than SPREAD_YARDS are
// searched (`spread`, a walk from the goal's point); closer ones are camps,
// nearest to the goal's point first.
//
// Otherwise the cluster radius is the quest database's 70 yd, widened for
// targets that spawn far apart to twice the median spacing between
// neighbouring spawns (at most SPOT_MAX_CLUSTER_YARDS).
//
// Camps: 90% of the spawns within SPREAD_YARDS of their centre. The arrow
// picks among the clusters of two or more spawns (all clusters when none has
// two), nearest to the goal's point first, at most SPOT_CAP; lone spawns and
// clusters past the cap are alternatives.
//
// Area objectives (`spread`): the spawns reach further. Every cluster counts,
// lone spawns too, each at least as wide as the spacing between spawns
// (SPREAD_MIN_RADIUS..SPREAD_MAX_MIN_RADIUS); beyond SPREAD_CAP the searched
// ones are spread evenly over the area (farthest-point picks, from the cluster
// nearest the goal's point), ordered as a walk from the goal's point (each
// next spot the nearest one not yet in the walk); the others are alternatives.
//
// Alternatives come nearest to the goal's point first.
//
// Strays: a target with more than SPOT_CAP spawns whose spawns, linked
// wherever two lie within STRAY_YARDS of each other, mostly (STRAY_SHARE)
// form one area: a group of at most STRAY_MAX spawns apart from the rest is a
// stray (a mob or two on their own, hundreds of yards from the camps). The
// arrow never picks a place of strays while it has another place, and a goal
// point there (the spawn nearest the previous goal) moves to the nearest other
// place (`at`).
//
// Elite camps: `elites` are elite droppers passed over for the normal sources
// (onMap). A place of the sources with more of their spawns than its own
// within its radius (at least SPOT_CLUSTER_YARDS) is in their camp: the
// arrow never picks it while it has another place, and a goal point there
// moves to the nearest other place (`at`), as for strays.
//
// -> { spots: [{ x, y, r, n, alt? }], spread: bool, at?: { x, y } } (map
// percent, radius in yards, spawn count) | undefined
const SPOT_CAP = 6;
const SPOT_CLUSTER_YARDS = 70;
const SPOT_MAX_CLUSTER_YARDS = 250;
const SPOT_MIN_RADIUS = 15;
const SPREAD_YARDS = 250;
const SPREAD_CAP = 12;
const SPREAD_MIN_RADIUS = 40;
const SPREAD_MAX_MIN_RADIUS = 150;
const STRAY_YARDS = 300;
const STRAY_MAX = 2;
const STRAY_SHARE = 0.75;

// Median distance in yards from a spawn to its nearest neighbour.
function medianSpacing(pts, frame) {
	const { sx, sy } = scaleOf(frame);
	// Each spawn's nearest neighbour: a sweep along x, stopping once the x gap
	// alone exceeds the best found (the same distances as all pairs).
	const ax = Math.abs(sx);
	const order = pts.map((_, i) => i).sort((a, b) => pts[a][0] - pts[b][0]);
	const nn = new Array(pts.length);
	for (let r = 0; r < order.length; r++) {
		const p = pts[order[r]];
		let best = Infinity;
		for (const step of [-1, 1]) {
			for (let s = r + step; s >= 0 && s < order.length; s += step) {
				const q = pts[order[s]];
				if (Math.abs(p[0] - q[0]) * ax > best) break;
				const d = Math.hypot((p[0] - q[0]) * sx, (p[1] - q[1]) * sy);
				if (d < best) best = d;
			}
		}
		nn[r] = best;
	}
	nn.sort((a, b) => a - b);
	return nn[Math.floor(nn.length / 2)];
}

// Yards from the spawns' centre within which 90% of them lie.
function extent90(pts, frame) {
	const { sx, sy } = scaleOf(frame);
	let cx = 0;
	let cy = 0;
	for (const p of pts) {
		cx += p[0] / pts.length;
		cy += p[1] / pts.length;
	}
	const ds = pts.map((p) => Math.hypot((p[0] - cx) * sx, (p[1] - cy) * sy)).sort((a, b) => a - b);
	return ds[Math.min(ds.length - 1, Math.floor(ds.length * 0.9))];
}

// Up to `cap` clusters spread evenly: start from the one nearest (x, y), then
// repeatedly the one farthest from every pick (ties: more spawns, then position).
function evenly(data, map, clusters, cap, x, y) {
	if (clusters.length <= cap) return clusters.slice();
	const dist = (a, b) => distance(data, map, a.x, a.y, b.x, b.y);
	const here = { x, y };
	const tie = (a, b) => b.n - a.n || a.x - b.x || a.y - b.y;
	const rest = clusters.slice().sort((a, b) => dist(a, here) - dist(b, here) || tie(a, b));
	const picked = [rest.shift()];
	const gap = new Map(rest.map((c) => [c, dist(c, picked[0])]));
	while (picked.length < cap && rest.length) {
		let bi = 0;
		for (let i = 1; i < rest.length; i++) {
			const d = gap.get(rest[i]) - gap.get(rest[bi]);
			if (d > 0 || (d === 0 && tie(rest[i], rest[bi]) < 0)) bi = i;
		}
		const next = rest.splice(bi, 1)[0];
		picked.push(next);
		for (const c of rest) gap.set(c, Math.min(gap.get(c), dist(c, next)));
	}
	return picked;
}

// The spots as a walk from (x, y): each next one the nearest left.
function walk(data, map, spots, x, y) {
	const left = spots.slice();
	const out = [];
	let at = { x, y };
	while (left.length) {
		let bi = 0;
		for (let i = 1; i < left.length; i++) {
			const d = distance(data, map, left[i].x, left[i].y, at.x, at.y) - distance(data, map, left[bi].x, left[bi].y, at.x, at.y);
			if (d < 0 || (d === 0 && (left[i].n > left[bi].n || (left[i].n === left[bi].n && (left[i].x - left[bi].x || left[i].y - left[bi].y) < 0)))) bi = i;
		}
		at = left.splice(bi, 1)[0];
		out.push(at);
	}
	return out;
}

// Connected spawn areas, including small groups: point indices, so one NPC
// kind appearing in two distant camps does not connect those camps.
function spawnAreas(pts, frame) {
	const { sx, sy } = scaleOf(frame);
	const root = pts.map((_, i) => i);
	const find = (i) => (root[i] === i ? i : (root[i] = find(root[i])));
	// Every pair within STRAY_YARDS linked: a sweep along x, each spawn against
	// the ones after it until the x gap alone is too wide (the same links as all pairs).
	const ax = Math.abs(sx);
	const order = pts.map((_, i) => i).sort((a, b) => pts[a][0] - pts[b][0]);
	for (let r = 0; r < order.length; r++) {
		const i = order[r];
		for (let s = r + 1; s < order.length; s++) {
			const j = order[s];
			if ((pts[j][0] - pts[i][0]) * ax > STRAY_YARDS) break;
			if (Math.hypot((pts[i][0] - pts[j][0]) * sx, (pts[i][1] - pts[j][1]) * sy) <= STRAY_YARDS) root[find(i)] = find(j);
		}
	}
	const groups = new Map();
	pts.forEach((_, i) => {
		const g = find(i);
		if (!groups.has(g)) groups.set(g, []);
		groups.get(g).push(i);
	});
	return [...groups.values()];
}

// The stray spawns of `pts` (see spawnSpots, "Strays"): the groups of at most
// STRAY_MAX spawns, linked within STRAY_YARDS, beside one group holding at
// least STRAY_SHARE of them. -> Set of points
function strayPoints(pts, frame) {
	const strays = new Set();
	if (pts.length <= SPOT_CAP) return strays;
	const groups = spawnAreas(pts, frame);
	if (Math.max(...groups.map((g) => g.length)) < STRAY_SHARE * pts.length) return strays;
	for (const g of groups) if (g.length <= STRAY_MAX) for (const i of g) strays.add(pts[i]);
	return strays;
}

// Every known spawn point of `sources` on `map` in frame `f`: the reference
// data's spread points and the ones its cap left out.
function spawnPointsOf(data, sources, map, f) {
	const pts = [];
	for (const src of sources) {
		for (const s of data.spawns(src.kind, src.id)) {
			if (s.map === map && (s.f === 'e' ? 'e' : undefined) === f) pts.push(...s.pts, ...s.more);
		}
	}
	return pts;
}

// A gathering node (mine, herb or fishing object): the real source of what
// it yields at any chance.
const GATHER_ROLES = ['mine', 'herb', 'fishing'];
function gatherNode(data, src) {
	const o = src.kind === 'object' ? data.object(src.id) : null;
	return !!(o && Array.isArray(o.roles) && o.roles.some((r) => GATHER_ROLES.includes(r)));
}

function spawnSpots(data, sources, map, f, x, y, elites = []) {
	const pts = spawnPointsOf(data, sources, map, f);
	if (pts.length < 2) return undefined;
	const frame = data.frame(map);
	const spread = extent90(pts, frame) > SPREAD_YARDS;
	let clusters;
	if (pts.length <= SPOT_CAP) clusters = clusterPoints(pts, frame, { radius: SPOT_CLUSTER_YARDS, cap: Infinity, minRadius: SPOT_MIN_RADIUS });
	else {
		const spacing = medianSpacing(pts, frame);
		const radius = Math.min(SPOT_MAX_CLUSTER_YARDS, Math.max(SPOT_CLUSTER_YARDS, 2 * spacing));
		const minRadius = spread ? Math.round(Math.min(SPREAD_MAX_MIN_RADIUS, Math.max(SPREAD_MIN_RADIUS, spacing))) : SPOT_MIN_RADIUS;
		clusters = clusterPoints(pts, frame, { radius, cap: Infinity, minRadius });
	}
	// The places the arrow may pick: outside elite camps, then not strays, each
	// while any place is left; the goal's point leaves any other place for the
	// nearest of them.
	const { sx, sy } = scaleOf(frame);
	const yards = (a, b) => Math.hypot((a.x - b.x) * sx, (a.y - b.y) * sy);
	const keep = (list, out) => {
		const rest = list.filter((c) => !out(c));
		return rest.length ? rest : list;
	};
	const elitePts = spawnPointsOf(data, elites, map, f).map(([ex, ey]) => ({ x: ex, y: ey }));
	const inCamp = (c) => elitePts.filter((p) => yards(p, c) <= Math.max(c.r, SPOT_CLUSTER_YARDS)).length > c.n;
	let open = elitePts.length ? keep(clusters, inCamp) : clusters;
	const strays = strayPoints(pts, frame);
	if (strays.size) {
		const settled = pts.filter((p) => !strays.has(p)).map(([px, py]) => ({ x: px, y: py }));
		open = keep(open, (c) => !settled.some((p) => yards(p, c) <= c.r));
	}
	let at;
	if (open.length < clusters.length) {
		const here = { x, y };
		const nearest = (list) => list.reduce((a, b) => (yards(b, here) < yards(a, here) ? b : a));
		if (!open.includes(nearest(clusters))) {
			const to = nearest(open);
			x = to.x;
			y = to.y;
			at = { x, y };
		}
	}
	const nearestFirst = (spots) => {
		const d = new Map(spots.map((s) => [s, distance(data, map, s.x, s.y, x, y)]));
		return spots.sort((a, b) => d.get(a) - d.get(b) || b.n - a.n || a.x - b.x || a.y - b.y);
	};
	// The clusters the arrow picks from first, then every other one as an alternative.
	const withRest = (picked) => [...picked, ...nearestFirst(clusters.filter((c) => !picked.includes(c))).map((c) => ({ ...c, alt: true }))];
	let spots;
	if (pts.length <= SPOT_CAP) spots = withRest(spread ? walk(data, map, open, x, y) : nearestFirst(open.slice()));
	else if (spread) spots = withRest(walk(data, map, evenly(data, map, open, SPREAD_CAP, x, y), x, y));
	else {
		const camps = open.some((s) => s.n > 1) ? open.filter((s) => s.n > 1) : open;
		spots = withRest(nearestFirst(camps.slice()).slice(0, SPOT_CAP));
	}
	return at ? { spots, spread, at } : { spots, spread };
}

// A hand-placed goal (`@x,y`) whose target spawns at several places: the
// author's point is the spot the arrow takes, and every place the data knows
// is an alternative (a place within SPOT_MIN_RADIUS of the point joins it,
// the point's radius growing to cover that place's spawns; when every place
// joins, the point is the goal's only spot). Only while the point lies where
// the data has the target, within `near` yards of a known spawn: a point
// further from every spawn places the target where the data does not (Forever
// moved it), and the data's places would mislead. `altSources` (default:
// `sources`): the sources whose other places are offered as alternatives.
// -> spots | undefined
function handSpots(data, sources, map, f, x, y, near, altSources = sources) {
	if (!data.mapSize(map)) return undefined;
	const pts = spawnPointsOf(data, sources, map, f);
	if (!pts.some((p) => distance(data, map, p[0], p[1], x, y) <= near)) return undefined;
	const sp = spawnSpots(data, sources, map, f, x, y);
	if (!sp) return undefined;
	const own = { x, y, r: SPOT_MIN_RADIUS, n: 0 };
	const alts = [];
	for (const s of sp.spots) {
		const d = distance(data, map, s.x, s.y, x, y);
		if (d <= s.r + SPOT_MIN_RADIUS) {
			own.r = Math.max(own.r, Math.ceil(d + s.r));
			own.n += s.n;
		} else if (altSources === sources) alts.push({ x: s.x, y: s.y, r: s.r, n: s.n, alt: true, d });
	}
	if (altSources !== sources) {
		const asp = altSources.length ? spawnSpots(data, altSources, map, f, x, y) : null;
		for (const s of asp ? asp.spots : []) {
			const d = distance(data, map, s.x, s.y, x, y);
			if (d > s.r + SPOT_MIN_RADIUS) alts.push({ x: s.x, y: s.y, r: s.r, n: s.n, alt: true, d });
		}
	}
	alts.sort((a, b) => a.d - b.d || a.x - b.x || a.y - b.y);
	return [own, ...alts.map(({ d, ...s }) => s)];
}

// A `loop` step (docs/GUIDE_FORMAT.md, "Spawn areas"): its `goto` points, in
// order, are the places to search. Each eligible goal the author did not
// place (`@x,y`) and that picks no place at runtime gets them as its spawn
// areas, searched one after another (`spread`), its point
// at the first; the gotos leave the step. A spot's radius is its goto's `r`,
// else LOOP_RADIUS yards.
const LOOP_RADIUS = 30;
// `skill`: a gathering round. The herbs or veins that raise the skill are
// found by walking the points, and nothing in the data places a skill.
const LOOP_VERBS = new Set(['kill', 'collect', 'interact', 'skill']);
// A quest item follows the circuit while its objective is open. A one-off
// item use beside a search is not itself a target of the search.
function loopTarget(g) {
	return LOOP_VERBS.has(g.t) || (g.t === 'use' && g.quest !== undefined && g.oi !== undefined);
}
// A step with none of those: the loop is where to look for someone who walks,
// the NPC of its accept, turnin and talk goals (a quest giver on a patrol).
const LOOP_NPC_VERBS = new Set(['accept', 'turnin', 'talk']);
function applyLoop(step, s, data, err) {
	const ln = s.loop;
	const gotos = step.goals.filter((g) => g.t === 'goto');
	if (gotos.some((g) => g.x === undefined)) return; // its coordinates' error is reported
	if (gotos.length < 2) return err(ln, '`loop` needs at least two `goto` points in its step', 'list the places to search as `goto x,y` lines, in the order to walk them');
	const first = gotos[0];
	if (gotos.some((g) => g.map !== first.map)) return err(ln, '`loop` points must all be on one map', 'split the search into a step per map');
	if (gotos.some((g) => g.f !== first.f)) return err(ln, '`loop` points must all be in one map frame: all Era, or all `live`');
	const own = gotos.find((g) => g.only || g.optional);
	if (own) return err(own._line, 'a `loop` point cannot be `optional` or have `only`: every goal of the loop searches it');
	const searches = step.goals.some(loopTarget) ? loopTarget : (g) => LOOP_NPC_VERBS.has(g.t);
	const targets = step.goals.filter((g, i) => searches(g) && !s.goals[i].explicitCoords && !s.goals[i].anywhere && !g.candidates);
	if (!targets.length) {
		return err(ln, '`loop` needs an unpinned kill, collect, interact, skill or `use … quest Q.O` goal, or with none of those an accept, turnin or talk', 'a goal placed with `@x,y` keeps its point; drop `loop` to walk the gotos as a path');
	}
	for (const goal of targets) {
		goal.map = first.map;
		goal.x = first.x;
		goal.y = first.y;
		if (first.f) goal.f = first.f;
		else delete goal.f;
		goal.spots = gotos.map((g) => ({ x: g.x, y: g.y, r: g.r !== undefined ? g.r : LOOP_RADIUS }));
		goal.spread = true;
		delete goal.z;
		setIf(goal, 'z', goalHeight(data, goal));
		for (const p of goal.spots) setIf(p, 'z', spotHeight(data, goal, p));
		if (goal.t === 'collect' && goal._drops) loopNpcs(data, goal, goal._drops, first.map, first.f);
	}
	step.goals = step.goals.filter((g) => g.t !== 'goto');
}

// `skill <Profession> <N> nearest` (docs/GUIDE_FORMAT.md, "Smart targets"; #2529): the step's `goto` points
// are the places to do it, each for the characters its own `only` and the step's name (faction, races).
// They become the goal's `candidates`, so the arrow leads to the one nearest the player when the step comes
// up, as for `train … nearest`; the gotos leave the step.
const SIDE_TAG = { Alliance: 'A', Horde: 'H' };
function applyNearest(step, s, err, faction) {
	const at = s.goals.findIndex((g) => g.verb === 'skill' && g.nearest);
	if (at < 0) return;
	const ln = s.goals[at].line;
	if (s.loop) return err(ln, '`skill … nearest` picks one of the step\'s points, `loop` walks them all: drop one of the two');
	if (s.goals[at].explicitCoords) return err(ln, '`skill … nearest` takes its places from the step\'s `goto` points: drop `@x,y`');
	const gotos = step.goals.filter((g) => g.t === 'goto');
	if (gotos.some((g) => g.x === undefined)) return; // its coordinates' error is reported
	if (gotos.length < 2) return err(ln, '`skill … nearest` needs at least two `goto` points in its step', 'list the places as `goto x,y` lines; for one place, drop `nearest`');
	const own = gotos.find((g) => g.optional);
	if (own) return err(own._line, 'a `skill … nearest` point cannot be `optional`: it is one of the places the arrow may pick');
	step.goals[at].candidates = placeCandidates(gotos, step, faction);
	step.goals = step.goals.filter((g) => g.t !== 'goto');
}

// The places of `gotos` as smart-target candidates, each for the characters its own `only` and the step's
// name (faction, races, classes).
function placeCandidates(gotos, step, faction) {
	const outer = step.only || {};
	return gotos.map((g) => {
		const o = g.only || {};
		const c = { map: g.map, x: g.x, y: g.y };
		if (g.f) c.f = g.f;
		const sides = o.factions || outer.factions || (faction ? [faction] : null);
		c.faction = sides && sides.length === 1 ? SIDE_TAG[sides[0]] : 'AH';
		const races = o.races || outer.races;
		if (races) c.races = races;
		const classes = o.classes || outer.classes;
		if (classes) c.classes = classes;
		return c;
	});
}

// `goto x,y ["Text"] nearest` (docs/GUIDE_FORMAT.md, "Smart targets"): the step's `nearest` gotos are one
// goal, a place of a kind with many spots (a profession guide's "Go to an anvil"). They become the first
// one's `candidates`, so the arrow leads to the one nearest the player when the step comes up, and
// arriving at any of them finishes it; the goal keeps no place of its own.
function applyGotoNearest(step, s, err, faction) {
	const idx = s.goals.map((g, i) => (g.verb === 'goto' && g.nearest ? i : -1)).filter((i) => i >= 0);
	if (!idx.length) return;
	const ln = s.goals[idx[0]].line;
	if (s.loop) return err(ln, '`goto … nearest` picks one of the step\'s points, `loop` walks them all: drop one of the two');
	if (s.goals.some((g) => g.verb === 'skill' && g.nearest)) return err(ln, '`goto … nearest` and `skill … nearest` both take the step\'s points: use one');
	const gotos = idx.map((i) => step.goals[i]);
	if (gotos.some((g) => g.x === undefined)) return; // its coordinates' error is reported
	if (gotos.length < 2) return err(ln, '`goto … nearest` needs at least two `nearest` points in its step', 'for one place, drop `nearest`');
	const own = idx.find((i) => s.goals[i].optional);
	if (own !== undefined) return err(s.goals[own].line, 'a `goto … nearest` point cannot be `optional`: it is one of the places the arrow may pick');
	const goal = gotos[0];
	goal.candidates = placeCandidates(gotos, step, faction);
	for (const k of ['map', 'x', 'y', 'f', 'z', 'area', 'only']) delete goal[k];
	const drop = new Set(gotos.slice(1));
	step.goals = step.goals.filter((g) => !drop.has(g));
}

// `area <zone> "<name>" … at …` lines (parse.js parseAreaCandidate; resolve.rs apply_area_candidates): gathering
// areas the step's `skill` goal (with `gain`) or unpinned `collect` goal (with `yield`) picks from at runtime,
// the Engine's farm ranking (pickFor): one `candidates` entry per area, { map, x, y, f, faction, races, classes,
// lvl: { min, max }, lap, gain | yield, respawn?, starter?, area: its name, aid: its AreaTable id (the client
// names it in the player's language), near?, count, levels?: { min, max }, items?, skill? (the rank it asks),
// nodes?: "<kind>,<kind>" (the node kinds the step gathers there), beasts?: "<npc>:<count>,…" (the creatures it skins
// there), poly: "x,y;x,y;…" (its outline) }, x, y the
// middle of its outline. The goal's own place is the first area's
// until the Engine picks; an area goal has no spawn areas. Two unpinned `skill` goals of two professions (a paired
// gathering step: Mining and Herbalism in one sweep) share the areas: each gets the same `candidates`.
function applyAreaCandidates(step, s, err, faction, resolveZone, data) {
	const { luaNumber } = require('./emit');
	const firstLine = s.areas[0].line;
	if (s.loop) return err(firstLine, 'gathering areas (`area <zone> "<name>" …`) and a bare `loop` are two kinds of place: use one kind in a step');
	const targets = [];
	step.goals.forEach((g, i) => {
		const free = !s.goals[i].explicitCoords && !s.goals[i].anywhere && !g.candidates;
		if (free && g.t === 'skill') targets.push([g, 'gain']);
		else if (free && g.t === 'collect') targets.push([g, 'yield']);
	});
	// Two or more: only `skill` goals, each of its own profession (a paired gathering step), share the areas.
	const lines = targets.map(([g]) => String(g.skillLine || g.skill));
	const shared = targets.length >= 2 && targets.every(([, p]) => p === 'gain') && new Set(lines).size === lines.length;
	if (targets.length !== 1 && !shared) return err(firstLine, 'gathering areas (`area <zone> "<name>" …`) need exactly one unpinned `skill` or `collect` goal in their step, or `skill` goals of different professions', "the areas pick the place of that one goal (or of every profession's skill goal in a paired gathering step)");
	if (step.goals.some((g) => g.t === 'goto')) return err(firstLine, 'gathering areas (`area <zone> "<name>" …`) carry their own outline: drop the step\'s `goto` lines');
	const [goal, per] = targets[0];
	const out = [];
	const seen = new Set();
	const pack = (pts) => pts.map(([x, y]) => `${luaNumber(x, 2)},${luaNumber(y, 2)}`).join(';');
	for (const a of s.areas) {
		if (!a[per]) {
			err(a.line, `an area for a \`${goal.t}\` goal takes \`${per}\`, not \`${per === 'gain' ? 'yield' : 'gain'}\``);
			continue;
		}
		const zone = resolveZone(a.zone);
		if (!zone) continue;
		const o = a.only || {};
		const key = `${zone.id}|${a.name}|${a.near ? 1 : 0}|${a.lvl}|${(o.factions || []).join(',')}|${(o.races || []).join(',')}`;
		if (seen.has(key)) {
			err(a.line, `the area "${a.name}" at level ${a.lvl} is listed twice in this step for the same characters`);
			continue;
		}
		seen.add(key);
		const xs = a.poly.map((p) => p[0]);
		const ys = a.poly.map((p) => p[1]);
		const mid = (v) => Math.round(((Math.min(...v) + Math.max(...v)) / 2) * 100) / 100;
		const c = { map: zone.id, x: mid(xs), y: mid(ys) };
		if (!a.live) c.f = 'e';
		const sides = o.factions || (faction ? [faction] : null);
		c.faction = sides && sides.length === 1 ? SIDE_TAG[sides[0]] : 'AH';
		if (o.races) c.races = o.races;
		if (o.classes) c.classes = o.classes;
		c.lvl = { min: a.lvl, max: a.lvl };
		c.lap = a.lap;
		c[per] = a[per];
		if (a.respawn) c.respawn = a.respawn;
		if (a.starter) c.starter = true;
		c.area = a.name;
		const sub = data && data.areas ? areaNamed(data.areas, a.name, zone.areaId) : null;
		if (sub) c.aid = sub.id;
		if (a.near) c.near = true;
		c.count = a.count;
		if (a.levels) c.levels = { min: a.levels[0], max: a.levels[1] };
		if (a.items) c.items = a.items.join(',');
		if (a.skill) c.skill = a.skill;
		if (a.nodes) c.nodes = a.nodes.join(',');
		if (a.beasts) c.beasts = a.beasts;
		c.poly = pack(a.poly);
		// A water's fishing stands (land at its shore): the arrow's targets, "x,y;x,y".
		if (a.stands) c.stands = pack(a.stands);
		out.push(c);
	}
	if (!out.length) return;
	const c0 = out[0];
	for (const [g] of targets) {
		g.map = c0.map;
		g.x = c0.x;
		g.y = c0.y;
		if (c0.f) g.f = c0.f;
		else delete g.f;
		delete g.spots;
		delete g.spread;
		delete g.lvl;
		delete g.z;
		g.candidates = out;
	}
}

// The levels a guide's header spans: its plain `levels` and every `levels <min>-<max> <Faction>` together. -> [min, max] | null
function guideLevels(h) {
	const ranges = [h.levels, ...Object.values(h.factionLevels || {})].filter(Boolean);
	if (!ranges.length) return null;
	return [Math.min(...ranges.map((r) => r.min)), Math.max(...ranges.map((r) => r.max))];
}

function onlyOf(c) {
	if (!c) return undefined;
	const o = {};
	setIf(o, 'classes', c.classes);
	setIf(o, 'races', c.races);
	setIf(o, 'factions', c.factions);
	return Object.keys(o).length ? o : undefined;
}

function resolveGuide(ast, data, diag, opts = {}) {
	const file = ast.file;
	const err = (ln, msg, hint) => diag.error(file, ln, msg, hint);
	const warn = (ln, msg, hint) => diag.warn(file, ln, msg, hint);
	const h = ast.header;
	const zoneCache = new Map();

	const resolveZone = (spec) => {
		if (!spec) return null;
		if (zoneCache.has(spec)) return zoneCache.get(spec);
		let out = null;
		if (spec.map !== undefined) {
			const z = data.zone(spec.map);
			if (!z && nonEmpty(data.zones)) warn(spec.line, `map ${spec.map} is not in zones.json`);
			out = { id: spec.map, name: z && z.name ? String(z.name) : undefined };
		} else {
			const found = data.zoneNamed(spec.name);
			if (!found) {
				err(spec.line, `unknown zone "${spec.name}" (not in zones.json; use \`zone map <uiMapID>\`)`);
			} else {
				if (found.ambiguous) {
					warn(spec.line, `zone "${spec.name}" matches maps ${found.ambiguous.map((z) => z.id).join(', ')}; using ${found.zone.id} (write \`zone map <uiMapID>\` to choose)`);
				}
				out = { id: found.zone.id, name: String(found.zone.name) };
			}
		}
		zoneCache.set(spec, out);
		return out;
	};

	const guide = { id: ast.id };
	guide.pack = opts.pack || 'guides';
	guide.title = h.title;
	setIf(guide, 'faction', h.faction);
	setIf(guide, 'races', h.races);
	setIf(guide, 'classes', h.classes);
	// `levels <min>-<max> <Faction>` (parse.js): each faction's range in `factionLevels`, the plain one standing in for a
	// faction without its own; minLevel/maxLevel span them all (what a Polestar that reads no `factionLevels` shows).
	const levels = guideLevels(h);
	if (levels) [guide.minLevel, guide.maxLevel] = levels;
	if (h.factionLevels) {
		guide.factionLevels = {};
		for (const f of ['Alliance', 'Horde']) {
			const r = h.factionLevels[f] || h.levels;
			if (r) guide.factionLevels[f] = { min: r.min, max: r.max };
		}
	}
	guide.category = canonicalCategory(h.category, ast, warn);
	// `kind`: what the guide window shows for it (docs/GUIDE_FORMAT.md, "Guide kind"); written out only when set,
	// the addon takes it from the category otherwise.
	if (h.kind !== undefined) {
		if (KINDS.includes(h.kind)) guide.kind = h.kind;
		else err(ast.lines.kind, `unknown kind "${h.kind}" (known: ${KINDS.join(', ')})`);
	}
	// `skills`: the skill lines the guide levels (docs/GUIDE_FORMAT.md, "Guide kind"), as `skillLines`; a paired
	// profession guide names both, so the window can show two skill bars.
	if (h.skills && data.hasProfessions) {
		const lines = [];
		for (const name of h.skills) {
			const p = data.professionNamed(name);
			if (p) lines.push(p.id);
			else err(ast.lines.skills, `unknown profession "${name}" in \`skills\``);
		}
		if (lines.length === h.skills.length) guide.skillLines = lines;
	}
	setIf(guide, 'folder', h.folder);
	setIf(guide, 'keywords', h.keywords);
	if (h.collects) {
		guide.collects = h.collects.slice();
		// Validated only when items.json is loaded: a missing data directory already warns.
		const haveItems = nonEmpty(data.items);
		for (const id of h.collects) {
			if (haveItems && !data.item(id)) warn(ast.lines.collects, `\`collects\` item ${id} is not in data (new Forever content?)`);
		}
	}
	// `reward` / `why`: what the guide's goal gives and why it is worth it,
	// shown in the guide menu. Display only: an item's name from the line,
	// else items.json (an id with neither is an error); a spell needs its name.
	if (h.reward) {
		// A guide with more than one choice line (one piece of each slot, a cut per spec) numbers its choice
		// entries by line (`group`), so the guide menu shows each line as a row of its own; with one choice
		// line they stay one list, as before.
		const choiceLines = [...new Set(h.reward.filter((e) => e.choice).map((e) => e.line))];
		guide.reward = h.reward.map((e) => {
			if (e.text !== undefined) return { text: e.text };
			if (e.spell !== undefined) {
				if (!e.spellName) err(e.line, `reward spell ${e.spell} needs its name: \`reward spell ${e.spell} "Spell name"\``);
				return { spell: e.spell, spellName: e.spellName };
			}
			const known = data.item(e.item);
			const out = { item: e.item };
			const name = e.itemName || (known && known.name ? String(known.name) : null);
			if (!name) err(e.line, `reward item ${e.item} is not in data; give its name: \`${e.item} "Item name"\``, FIND_ID_HINT);
			else out.itemName = name;
			setIf(out, 'quality', e.quality);
			if (e.choice) {
				out.choice = true;
				if (choiceLines.length > 1) out.group = choiceLines.indexOf(e.line) + 1;
			}
			return out;
		});
	}
	setIf(guide, 'why', h.why);
	if (guide.category === 'Class') {
		if (!h.reward) warn(ast.line, 'a Class guide needs `reward`: what its chain gives (`reward item <id>`, `reward spell <id> "Name"` or `reward text <words>`), shown in the guide menu');
		if (!h.why) warn(ast.line, 'a Class guide needs `why`: one short line on why the chain is worth doing, shown in the guide menu');
	}
	const hz = resolveZone(h.zone);
	if (hz) {
		guide.zone = hz.id;
		setIf(guide, 'zoneName', hz.name);
	}
	// `next`: the default route; with several, `nextChoices` lists every
	// option in the author's order (the default first) for the route choice.
	// `next <id> when ...`: `nextWhen` maps such an option to its predicate
	// (as a step's `when`, the subzone looked up where the guide ends), and
	// the options are listed in `nextChoices` even when there is one, for the
	// engine to check at the hand-off.
	if (h.next && h.next.length) {
		guide.next = h.next[0];
		if (h.next.length > 1 || h.nextWhen) guide.nextChoices = h.next.slice();
	}
	if (h.nextWhen) {
		const lastStep = ast.steps[ast.steps.length - 1];
		const lastGoal = lastStep && lastStep.goals[lastStep.goals.length - 1];
		const endZone = resolveZone((lastStep && lastStep.zone) || (lastGoal && lastGoal.zone)) || hz;
		// The factions the guide is for, narrowed by its races (a `taxi` predicate's flight master), when asked.
		const guideSides = () => smartSides(sidesFor([h.faction ? [h.faction] : null]), applicable([{ factions: h.faction ? [h.faction] : null, races: h.races || null, classes: h.classes || null }]));
		guide.nextWhen = {};
		for (const id of h.next) {
			const p = h.nextWhen[id];
			if (!p) continue;
			// `done` names a step of the guide being played; the options are also listed from other guides.
			if (p.k === 'done') err(p.line, '`done` checks a step of the guide being played: it cannot decide a `next` option', 'use a predicate on the character, such as `turnedin <quest>`');
			else if (p.k === 'group') err(p.line, '`group` asks the player at a step of the guide: it cannot decide a `next` option', 'put `when group <quest>` on the steps of that quest');
			else if (p.k === 'way') err(p.line, '`way` is the pick made in the guide being played: it cannot decide a `next` option', 'offer the guides of each way with a predicate on the character');
			else guide.nextWhen[id] = resolveWhen([p], endZone ? endZone.id : null, null, data, warn, guideSides, err);
		}
	}
	setIf(guide, 'pitch', h.pitch);
	setIf(guide, 'pros', h.pros);
	setIf(guide, 'cons', h.cons);
	// A guide without `author` is its pack's author's (opts.author, from
	// pack.json); ours when no pack author is given.
	guide.author = h.author || opts.author || 'Polestar';
	guide.version = h.version !== undefined ? h.version : 1;
	// `section <Profession> <from>-<to>`: { skill, skillLine, from, to } per heading (a step's `section`
	// is its index, 1-based); the engine starts a profession guide at the section the player's skill is in.
	if (ast.sections) {
		let prev = null;
		// A guide whose `skills` names two professions (a paired guide) alternates their sections: each
		// profession's own sections rise in order.
		const paired = (h.skills || []).length > 1 ? new Set(h.skills.map((s) => s.toLowerCase())) : null;
		const prevOf = new Map();
		const starts = new Set();
		guide.sections = ast.sections.map((sec) => {
			const out = {};
			const p = data.professionNamed(sec.skill);
			if (p) {
				out.skill = String(p.name);
				out.skillLine = p.id;
			} else if (sec.skillQuoted) {
				out.skill = sec.skill;
				warn(sec.line, `profession "${sec.skill}" is not in data${data.hasProfessions ? '' : ' (professions.json missing)'}; using the explicit name (new Forever content?)`);
			} else {
				err(sec.line, `unknown profession "${sec.skill}"; quote the name to use it anyway: \`section "${sec.skill}" ${sec.from}-${sec.to}\``);
			}
			// Another way of a fork starts again where an earlier section started (`when` keeps its steps apart).
			const again = starts.has(`${sec.skill}|${sec.from}`);
			const own = paired && paired.has(String(sec.skill).toLowerCase()) ? String(sec.skill).toLowerCase() : null;
			if (own) {
				const before = prevOf.get(own);
				if (before && sec.from < before.from && !again) warn(sec.line, `section ${sec.skill} ${sec.from}-${sec.to} comes after ${before.skill} ${before.from}-${before.to}: each profession's sections rise in order`);
				prevOf.set(own, sec);
			} else if (prev && (prev.skill !== sec.skill || (sec.from < prev.from && !again))) warn(sec.line, `section ${sec.skill} ${sec.from}-${sec.to} comes after ${prev.skill} ${prev.from}-${prev.to}: a guide's sections are one profession's skill ranges in rising order`);
			starts.add(`${sec.skill}|${sec.from}`);
			prev = sec;
			out.from = sec.from;
			out.to = sec.to;
			return out;
		});
	}
	guide.steps = [];
	hidden(guide, '_ast', ast);

	// Every zone the guide sets anywhere (header and `zone` directives).
	const zonesSet = new Set();
	if (hz) zonesSet.add(hz.id);
	for (const s of ast.steps) {
		for (const g of s.goals) {
			const z = resolveZone(g.zone);
			if (z) zonesSet.add(z.id);
		}
	}

	// Where the next goal's spawn is picked from: the last goal with coordinates (`prev`) and the maps used, most
	// recent first. Two cursors: the dungeon runner's takes in every step, the solo route's leaves out a dungeon's
	// steps (`when dungeon "<Name>"`), which a character who skips the dungeon never walks. A step for the runners
	// is placed from the runner's cursor and every other step from the solo route's, so the solo route compiles as
	// it would without the dungeon steps (Skip keeps the solo route's steps).
	const runner = { prev: null, usedMaps: [] };
	const solo = { prev: null, usedMaps: [] };
	const use = (cursors, m) => {
		for (const c of cursors) {
			const i = c.usedMaps.indexOf(m);
			if (i >= 0) c.usedMaps.splice(i, 1);
			c.usedMaps.unshift(m);
		}
	};
	// A `zone` line holds for the steps after it, also when its step is for
	// some characters only: a Druid trip's `zone Moonglade` would hold for the
	// rest of a Darkshore guide. Typed coordinates without `map` are on the zone
	// in effect, so they warn when characters who see them skip the step that
	// set it and are in another zone (the last `zone` line of the steps they
	// see, or the header's).
	const classesOf = (race, side) => data.raceClasses(race, side);
	const headLayer = { factions: h.faction ? [h.faction] : null, races: h.races || null, classes: h.classes || null };
	const setters = ast.steps.filter((s) => s.zone).map((s) => ({ spec: s.zone, only: s.only, who: characterKeys([headLayer, s.only], classesOf) }));
	const zoneOfOthers = (s, g) => {
		const own = setters.find((z) => z.spec === g.zone);
		const here = resolveZone(g.zone);
		if (!own || !here) return null;
		for (const k of characterKeys([headLayer, s.only, g.only], classesOf)) {
			if (own.who.has(k)) continue;
			let spec = h.zone || null;
			for (const z of setters) {
				if (z.spec.line > g.line) break;
				if (z.who.has(k)) spec = z.spec;
			}
			const there = resolveZone(spec);
			if (there && there.id !== here.id) return { here, there, own };
		}
		return null;
	};
	const frameDefault = { frame: h.coords || 'era', explicit: h.coords !== undefined };
	// Per skill line, in step order: the last `skill`/`until` target and the last rank trained.
	const profProgress = new Map();
	for (const s of ast.steps) {
		const step = {};
		setIf(step, 'title', s.title);
		setIf(step, 'note', s.tip);
		// The picture's path in the pack's addon folder, as the client writes
		// paths; its file and size are checked against the pack folder later
		// (images.js checkImages), which fills in a size the author left out.
		if (s.image) {
			step.image = s.image.w ? { file: s.image.path.split('/').join('\\'), w: s.image.w, h: s.image.h } : { file: s.image.path.split('/').join('\\') };
			hidden(step, '_imageSpec', s.image);
		}
		setIf(step, 'only', onlyOf(s.only));
		const stepZone = resolveZone(s.zone || (s.goals[0] && s.goals[0].zone));
		// The factions the step is for, narrowed by its races as a goal's (a `taxi` predicate's flight master), when asked.
		const stepSides = () => smartSides(sidesFor([h.faction ? [h.faction] : null, s.only && s.only.factions]), applicable([headLayer, s.only]));
		setIf(step, 'when', resolveWhen(s.when, stepZone ? stepZone.id : null, levels, data, warn, stepSides, err));
		setIf(step, 'label', s.label);
		setIf(step, 'along', s.along);
		setIf(step, 'section', s.section);
		// `skipto <label> when <predicate>`: { to, when } in the step's order, `when` one predicate.
		if (s.routeLoop) step.loop = { to: s.routeLoop.to, mode: s.routeLoop.mode };
		if (s.skipto) step.skipto = s.skipto.map((k) => ({ to: k.to, when: resolveWhen([k.when], stepZone ? stepZone.id : null, null, data, warn, stepSides, err)[0] }));
		step.goals = [];
		hidden(step, '_line', s.line);
		hidden(step, '_only', s.only);
		const forRunners = (step.when || []).some((p) => p.k === 'dungeon' && !p.neg);
		const at = forRunners ? runner : solo;
		const moves = forRunners ? [runner] : [runner, solo];
		for (const g of s.goals) {
			const zone = resolveZone(g.zone);
			const zoneId = zone ? zone.id : null;
			const ctx = {
				sides: sidesFor([h.faction ? [h.faction] : null, s.only && s.only.factions, g.only && g.only.factions]),
				usedMaps: at.usedMaps,
				frame: g.frame ? { frame: g.frame, explicit: true } : frameDefault,
				layers: [{ factions: h.faction ? [h.faction] : null, races: h.races || null, classes: h.classes || null }, s.only, g.only],
				prof: profProgress,
				zoneId,
				loop: !!s.loop,
				areas: !!s.areas,
			};
			const goal = resolveGoal(g, zoneId, at.prev, data, err, warn, ctx);
			hidden(goal, '_line', g.line);
			hidden(goal, '_only', g.only || null);
			step.goals.push(goal);
			// Leveling guides are for every character: a goal only those with a
			// profession see should be optional, unless the guide trains it first
			// (and levels it to the quest's rank above 1).
			if (guide.category === 'Leveling' && goal.profLine !== undefined && !goal.optional) {
				const prog = profProgress.get(goal.profLine);
				if (!prog || !(prog.target >= goal.profRank || (prog.rank >= 1 && goal.profRank <= 1))) {
					const prof = `${goal.profName || `skill ${goal.profLine}`} ${goal.profRank}`;
					warn(
						g.line,
						`quest ${goal.quest} (${goal.title || 'untitled'}) needs ${prof}, and the guide does not train it before here: characters without it never see this goal`,
						`make the goal \`optional\`, or \`train ${goal.profName || '<Profession>'}\` earlier in the guide`,
					);
				}
			}
			// A `skill … nearest` step's gotos are its places, each on its own map: no zone to match.
			const nearestPlace = g.verb === 'goto' && (g.nearest || s.goals.some((x) => x.verb === 'skill' && x.nearest));
			// A step on the world map (`zone Azeroth`: a profession guide's trainer visit, which pins each faction
			// to its teacher in another zone) spans every zone.
			const worldStep = zoneId !== null && ((data.zone(zoneId) || {}).type ?? 3) <= 1;
			if (goal.map !== undefined && zoneId !== null && goal.map !== zoneId && !zonesSet.has(goal.map) && !nearestPlace && !worldStep) {
				const name = (id) => {
					const z = data.zone(id);
					return z && z.name ? `${id} (${z.name})` : String(id);
				};
				warn(
					g.line,
					`coordinates on map ${name(goal.map)}, but this step's zone is ${name(zoneId)} and the guide never sets zone ${goal.map}; check the target, or add \`zone map ${goal.map}\` if the route really goes there`,
				);
			}
			const other = g.explicitCoords && g.coordMap === undefined ? zoneOfOthers(s, g) : null;
			if (other) {
				const o = other.own.only || {};
				const who = whoLabel({ faction: o.factions ? o.factions.join('/') : null, races: o.races, classes: o.classes });
				warn(
					g.line,
					`coordinates on ${other.here.name}, the zone line ${g.zone.line} sets in a step for ${who} only; the others who see this goal are in ${other.there.name}`,
					`add \`zone ${other.there.name}\` to this step (or to the first step after the ${who} ones), or \`map ${other.there.id}\` to the goal`,
				);
			}
			if (zoneId !== null) use(moves, zoneId);
			if (goal.x !== undefined) {
				const here = { map: goal.map, x: goal.x, y: goal.y };
				for (const c of moves) c.prev = here;
				use(moves, goal.map);
			}
		}
		// `either` marks a set: with one goal alone there is nothing to choose between.
		const set = s.goals.filter((g) => g.either);
		for (const g of set) {
			if (g.optional) err(g.line, 'a goal cannot be both `either` and `optional`: an optional goal never holds its step', 'drop `optional`: once another `either` goal of the step is done, this one no longer holds it');
		}
		if (set.length === 1) err(set[0].line, '`either` needs a second `either` goal in its step: the step is done when any one of them is', 'mark every alternative `either`, or drop it');
		if (s.loop) {
			applyLoop(step, s, data, err);
			const last = step.goals.findLast((goal) => goal.x !== undefined);
			if (last) for (const c of moves) c.prev = { map: last.map, x: last.x, y: last.y };
		}
		if (s.areas) applyAreaCandidates(step, s, err, guide.faction, resolveZone, data);
		applyNearest(step, s, err, guide.faction);
		applyGotoNearest(step, s, err, guide.faction);
		guide.steps.push(step);
	}
	// The guide menu's "Group" chip (#1358): some goal on the route every player follows needs a group:
	// not an `optional` one, not one in a step only the group way follows (`when group`, `when dungeon`)
	// or of a quest accepted only in one, not a dungeon or raid quest's turn-in (the run was the group
	// content), not an object's work among elites (`near`: a warning on the step, #1778).
	const optIn = (s) => (s.when || []).some((p) => !p.neg && (p.k === 'group' || p.k === 'dungeon'));
	const onlyOptIn = new Map();
	for (const s of guide.steps) {
		for (const goal of s.goals) {
			if (goal.t === 'accept' && goal.quest !== undefined) onlyOptIn.set(goal.quest, onlyOptIn.get(goal.quest) !== false && optIn(s));
		}
	}
	const needs = (goal) =>
		goal.group &&
		!goal.optional &&
		!(goal.quest !== undefined && onlyOptIn.get(goal.quest) === true) &&
		!(goal.t === 'turnin' && (goal.group.kind === 'dungeon' || goal.group.kind === 'raid')) &&
		!goal.group.near;
	if (guide.steps.some((s) => !optIn(s) && s.goals.some(needs))) guide.group = true;
	gotoHeights(data, guide.steps);
	const loopSteps = checkLabels(ast.steps, err);
	checkWays(ast.steps, err);
	checkAlongGoals(guide.steps, warn);
	checkBackground(ast.steps, guide.steps, err);
	checkMaterials(guide.steps, warn);
	markVias(guide, ast.steps, warn, loopSteps);
	return guide;
}

// A leveling guide's step of places only (every goal but its notes a `goto`, `fly` or `enter`) is no step of its
// own: the route gets there however is quickest (#4467). It is marked `via`, a hidden hint the Engine reads on
// the way to the next step's work (docs/GUIDE_FORMAT.md, "Steps of places only"); its index stays, so saves, legs
// and labels keep pointing where they did. `keep <kind> <reason>` keeps one as a step (its kind emitted as `keep`).
// An `along` step is passed already. Other categories keep every step as written. A trailing run of them, with no
// step of work after it in the guide, is where the guide goes, not a way to a step: it stays as written (a pack made
// only of places, `polestar new`'s template, still ends and hands over).
const PLACE_VERBS = new Set(['goto', 'fly', 'enter']);
function placesOnly(step) {
	let any = false;
	for (const goal of step.goals) {
		if (goal.t === 'note') continue;
		if (!PLACE_VERBS.has(goal.t)) return false;
		any = true;
	}
	return any;
}
function markVias(guide, astSteps, warn, loopSteps) {
	const leveling = guide.category === 'Leveling';
	const travel = guide.steps.map((step) => leveling && step.along === undefined && placesOnly(step));
	// The last step a via could lead to: one with work, a kept one (not an along step).
	let lastReal = -1;
	guide.steps.forEach((step, i) => {
		if (step.along === undefined && !(travel[i] && !astSteps[i].keep && !loopSteps.has(i))) lastReal = i;
	});
	guide.steps.forEach((step, i) => {
		const keep = astSteps[i].keep;
		if (keep && !travel[i]) {
			warn(keep.line, leveling
				? '`keep` is for a step of places only (gotos, a flight, `enter`): this step has work of its own and stays a step anyway'
				: '`keep` is for a leveling guide\'s step of places only: this guide keeps every step as written');
		} else if (keep) {
			step.keep = keep.kind;
		} else if (travel[i] && i < lastReal && !loopSteps.has(i)) {
			step.via = true;
		}
	});
}

// Step labels are guide-wide: each names one step, `along until <label>` and
// `skipto <label>` name a step after their own, and `done <label>` (in a
// step's `when` or a `skipto`) names any step of the guide (ast.steps and the
// compiled steps share their indexes).
function checkLabels(steps, err) {
	const labels = new Map(); // name -> { index, line }
	steps.forEach((s, i) => {
		if (!s.label) return;
		if (labels.has(s.label)) err(s.labelLine, `duplicate label "${s.label}" (first at line ${labels.get(s.label).line})`);
		else labels.set(s.label, { index: i, line: s.labelLine });
	});
	steps.forEach((s, i) => {
		if (typeof s.along !== 'string') return;
		const t = labels.get(s.along);
		if (!t) err(s.alongLine, `unknown label "${s.along}"`, 'name it on a later step with `label <name>`');
		else if (t.index <= i) err(s.alongLine, `\`along until ${s.along}\` must name a later step (the label is on line ${t.line})`);
	});
	const loopSteps = new Set();
	let lastLoop = -1;
	steps.forEach((s, i) => {
		const loop = s.routeLoop;
		if (loop) {
			const start = labels.get(loop.to);
			if (!start || start.index >= i) err(loop.line, '`loop` must name an earlier step in this guide');
			else if (start.index <= lastLoop) err(loop.line, 'labeled loops cannot overlap');
			else {
				for (let j = start.index; j <= i; j++) loopSteps.add(j);
				lastLoop = i;
			}
		}
		for (const k of s.skipto || []) {
			const t = labels.get(k.to);
			if (!t) err(k.line, `unknown label "${k.to}"`, 'name it on a later step with `label <name>`');
			else if (t.index <= i) err(k.line, `\`skipto ${k.to}\` must name a later step (the label is on line ${t.line})`);
		}
		for (const p of [...(s.when || []), ...(s.skipto || []).map((k) => k.when)]) {
			if (p.k === 'done' && !labels.has(p.label)) err(p.line, `unknown label "${p.label}"`, 'name a step with `label <name>`');
		}
	});
	return loopSteps;
}

// A guide's `way` goals are its one choice (docs/GUIDE_FORMAT.md, "Ways"): all in one step, each key once, each
// `either` when there are several (one pick is the choice), and every `when way <key>` names one of them.
function checkWays(steps, err) {
	const ways = new Map(); // key -> line
	let at = null; // the step of the first way
	steps.forEach((s, i) => {
		for (const g of s.goals || []) {
			if (g.verb !== 'way') continue;
			if (at === null) at = i;
			else if (at !== i) err(g.line, 'a guide offers one choice of ways: put every `way` goal in one step', `the first is on line ${ways.values().next().value}`);
			if (ways.has(g.way)) err(g.line, `duplicate way "${g.way}" (first at line ${ways.get(g.way)})`);
			else ways.set(g.way, g.line);
		}
	});
	if (at !== null && ways.size > 1) {
		for (const g of steps[at].goals) if (g.verb === 'way' && !g.either) err(g.line, `\`way ${g.way}\` is one of the step's ways: mark it \`either\``);
	}
	steps.forEach((s) => {
		for (const p of [...(s.when || []), ...(s.skipto || []).map((k) => k.when)]) {
			if (p && p.k === 'way' && !ways.has(p.way)) err(p.line, `unknown way "${p.way}"`, 'offer it in the guide with `way <key> "<Label>"`');
		}
	});
}

// Goals Polestar checks off only on the step the route is on: arrivals, NPC
// visits, flights, hearths, and tasks and kills, clicks and uses without a
// quest (the player ticks those). In an along step they never check off.
const ON_STEP_ONLY = new Set(['goto', 'talk', 'hearth', 'die', 'getfp', 'fly', 'vendor', 'task']);
function onStepOnly(goal) {
	// A quest talk is an objective the game counts wherever the player is.
	if (goal.t === 'talk' && goal.quest !== undefined) return false;
	if (ON_STEP_ONLY.has(goal.t)) return true;
	if (goal.t === 'train') return goal.skillLine === undefined;
	return (goal.t === 'kill' || goal.t === 'interact' || goal.t === 'use') && goal.quest === undefined;
}

function checkAlongGoals(steps, warn) {
	for (const step of steps) {
		if (!step.along) continue;
		for (const goal of step.goals) {
			if (!onStepOnly(goal)) continue;
			const what = goal.quest === undefined && ['kill', 'interact', 'use'].includes(goal.t) ? `\`${goal.t}\` without \`quest\`` : `\`${goal.t}\``;
			warn(goal._line, `${what} in an \`along\` step never checks off: Polestar checks it only on the step the route is on, so it stays listed${typeof step.along === 'string' ? ` until the step labelled ${step.along}` : ''}`, 'put it in a step of its own, or track something the game counts (a quest objective, a bag count)');
		}
	}
}

// `background` (#1135) marks an `along until` step of zone-wide, slow goals:
// each quest objective in it needs a finish step before the step that hands
// its quest in (a later step, not an along one, working the same objective).
// Mirrors forge-guide's resolve.rs check_background.
function checkBackground(steps, compiled, err) {
	steps.forEach((s, i) => {
		if (!s.background) return;
		if (typeof s.along !== 'string') {
			err(s.backgroundLine, '`background` goes on an `along until <label>` step', 'add `along until <label>`, the label on the step that hands the quest in');
			return;
		}
		const step = compiled[i];
		if (!step) return;
		for (const goal of step.goals) {
			if (!['kill', 'collect', 'interact', 'use'].includes(goal.t) || goal.quest === undefined || goal.oi === undefined) continue;
			let handIn = -1;
			for (let k = i + 1; k < compiled.length && handIn < 0; k++) {
				if (compiled[k].goals.some((g) => g.t === 'turnin' && g.quest === goal.quest)) handIn = k;
			}
			if (handIn < 0) continue;
			const finished = compiled.slice(i + 1, handIn).some((st) => !st.along && st.goals.some((g) => g.t === goal.t && g.quest === goal.quest && g.oi === goal.oi));
			if (!finished) {
				err(goal._line, `background goal for quest ${goal.quest}.${goal.oi} has no finish step before its hand-in (line ${compiled[handIn]._line})`, 'add a step that works it, at the densest spot, right before the step that hands the quest in');
			}
		}
	});
}

// A profession material is gathered or bought, one way at a time (Core/Materials.lua): a `collect … gather`
// needs an `auction` goal for its item in the same section (the same guide without sections), or a player who
// buys it would find nothing that buys this range's share. Mirrors forge-guide's resolve.rs check_materials.
// An item the guide never buys anywhere is gathered only, on purpose (a gathering guide's own ore or herbs, or
// what a paired guide's gathering profession gathers: Core/Materials.lua leaves it gathered and off the Shopping
// list); an item bought in some section but not in this one is the slip this catches.
function checkMaterials(steps, warn) {
	const bought = new Set(); // "section:item"
	const boughtAnywhere = new Set();
	for (const step of steps) {
		for (const goal of step.goals) {
			if (goal.t !== 'auction') continue;
			bought.add(`${step.section || 0}:${goal.item}`);
			boughtAnywhere.add(goal.item);
		}
	}
	for (const step of steps) {
		for (const goal of step.goals) {
			if (goal.t !== 'collect' || !goal.gather || !boughtAnywhere.has(goal.item) || bought.has(`${step.section || 0}:${goal.item}`)) continue;
			warn(goal._line, `\`gather\` with no \`auction\` goal for item ${goal.item} in its ${step.section ? 'section' : 'guide'}: a player who buys materials has nothing that buys it here`, 'add `auction <item> xN` to the Auction House step of this section, or drop `gather` (the item is then always gathered)');
		}
	}
}

// What an accept of quest `id` (record `q`, or null) waits on, for the
// engine: blocking prerequisites only (breadcrumbs dropped: `pre` = one of
// them suffices, `preAll` = every one is needed), the quests that close it
// for good once taken or done (closedByOf: the quest a breadcrumb leads to,
// also when only that quest's `breadcrumbs` name it, and its exclusive group:
// another race's or class's version of the same chain), its `parent` (a child
// quest, offered only while the parent is in the log, #1661), and their
// titles for the engine's "needs <quest> first" / "you took <quest>" text.
function acceptGate(q, id, data) {
	const out = {};
	const { all, any, parent: parentId } = blockingPrereqs(q, (p) => data.quest(p));
	if (any.length) out.pre = any;
	if (all.length) out.preAll = all;
	const closedBy = closedByOf(id, data.quests || {});
	if (closedBy.length) out.closedBy = closedBy;
	// The parent as blockingPrereqs gives it: not the quest itself, one
	// exclusive with it, or one nobody can start.
	const parent = parentId !== undefined ? [parentId] : [];
	if (parent.length) out.parent = parent[0];
	const titles = {};
	for (const p of [...all, ...any, ...closedBy, ...parent]) {
		const pq = data.quest(p);
		if (pq && pq.title) titles[p] = String(pq.title);
	}
	if (Object.keys(titles).length) out.preTitles = titles;
	return out;
}

// Whether a data table has any entry, once per table (listing the keys of
// the full tables on every `when` cost seconds per compile).
const NON_EMPTY = new WeakSet();
function nonEmpty(o) {
	if (!o || typeof o !== 'object') return false;
	if (NON_EMPTY.has(o)) return true;
	for (const _ in o) {
		NON_EMPTY.add(o);
		return true;
	}
	return false;
}

// A step's `when` predicates (tools/lib/dsl/when.js) as the engine reads them
// (docs/PACK_FORMAT.md, "Format 4"): quest and item ids (`has`, `upgrade`)
// checked against the data; `available` with what an accept of the quest waits on (minLevel,
// pre, preAll, closedBy); a zone, subzone or bind location with its area
// (places.js, "Places by ID"), the subzone looked up in the step's zone; a
// dungeon with its Map.csv id (group.js dungeonNamed), the key of the
// player's choice; a profession with its skill line (`skill`); a `cooldown`
// item checked against the data; a `group` quest checked as one; a flight
// point (`taxi`) checked as a getfp's, with its taxi node for the factions
// `sides()` gives (places.js goalNode). `levels`: the
// guide's [min, max], to warn about a step no character in that range sees.
// A `rep` faction the data cannot give an id is an error (`err`): the engine reads a standing by faction id.
function resolveWhen(list, zoneId, levels, data, warn, sides, err) {
	if (!list || !list.length) return undefined;
	const haveQuests = nonEmpty(data.quests);
	const haveItems = nonEmpty(data.items);
	const haveZones = nonEmpty(data.zones);
	const out = list.map((p) => {
		const w = { k: p.k };
		if (p.neg) w.neg = true;
		switch (p.k) {
			case 'level':
				w.op = p.op;
				w.n = p.n;
				if (p.frac) w.frac = p.frac;
				break;
			case 'money':
				w.op = p.op;
				w.n = p.n;
				break;
			case 'onquest':
			case 'complete':
			case 'turnedin':
			case 'available':
			case 'group': {
				w.q = Array.isArray(p.q) ? p.q.slice() : p.q;
				for (const id of [].concat(p.q)) {
					if (haveQuests && !data.quest(id)) warn(p.line, `quest ${id} is not in data (new Forever content?)`);
				}
				if (p.k === 'available') {
					const q = data.quest(p.q);
					if (q && q.minLevel > 0) w.minLevel = Number(q.minLevel);
					const gate = acceptGate(q, p.q, data);
					setIf(w, 'pre', gate.pre);
					setIf(w, 'preAll', gate.preAll);
					setIf(w, 'closedBy', gate.closedBy);
					setIf(w, 'parent', gate.parent);
				}
				break;
			}
			case 'has':
				w.item = p.item;
				w.n = p.n;
				if (haveItems && !data.item(p.item)) warn(p.line, `item ${p.item} is not in data (new Forever content?)`);
				break;
			case 'upgrade':
				w.item = p.item;
				if (haveItems && !data.item(p.item)) warn(p.line, `item ${p.item} is not in data (new Forever content?)`);
				break;
			case 'zone': {
				w.name = p.name;
				const found = data.zoneNamed(p.name);
				if (found && found.zone.areaId) w.area = Number(found.zone.areaId);
				else if (!found && haveZones) warn(p.line, `zone "${p.name}" is not in zones.json: the game never reports that zone name, so the predicate never holds there`, 'write the zone as the game names it: the zone text it shows when you walk in');
				break;
			}
			case 'subzone': {
				w.name = p.name;
				const z = zoneId != null ? data.zone(zoneId) : null;
				const area = areaNamed(data.areas, p.name, z && z.areaId);
				if (area) w.area = area.id;
				else if (data.areas) warn(p.line, `subzone "${p.name}" names no single area${z && z.name ? ` in ${z.name}` : ''}: the predicate compares the subzone text as written, in English only`);
				break;
			}
			case 'done':
				w.label = p.label;
				break;
			case 'skill': {
				const prof = data.professionNamed(p.name);
				w.name = prof ? String(prof.name) : p.name;
				if (prof) w.skillLine = prof.id;
				else warn(p.line, `profession "${p.name}" is not in data: the predicate reads the skill by that name, in English only`);
				w.n = p.n;
				break;
			}
			case 'cooldown':
				if (p.item) {
					w.item = p.item;
					if (haveItems && !data.item(p.item)) warn(p.line, `item ${p.item} is not in data (new Forever content?)`);
				} else w.spell = p.spell;
				break;
			case 'knows':
				w.spell = p.spell;
				break;
			case 'spec': {
				w.spell = p.spell;
				const list = specSpells(p.spell);
				if (list) w.specs = list;
				else err(p.line, `spell ${p.spell} is no profession specialisation; \`spec\` takes ${specChoices()}`);
				break;
			}
			case 'way':
				w.way = p.way;
				break;
			case 'buff':
				w.spell = p.spell;
				break;
			case 'rep': {
				// The engine reads a standing by faction id: a name must be one the data knows.
				const where = data.hasFactions ? '' : ' (factions.json missing)';
				if (p.faction !== undefined) {
					const f = data.faction(p.faction);
					w.faction = p.faction;
					if (f && f.name) w.name = String(f.name);
					else warn(p.line, `faction ${p.faction} is not in data${where} (new Forever content?)`);
				} else {
					const found = data.factionNamed(p.name);
					if (found) {
						w.name = String(found.faction.name);
						w.faction = found.faction.id;
						if (found.ambiguous) warn(p.line, `faction "${p.name}" matches ids ${found.ambiguous.map((f) => f.id).join(', ')}; using ${found.faction.id} (write \`rep <factionId> <Standing>\` to choose)`);
					} else {
						w.name = p.name;
						err(p.line, `unknown faction "${p.name}"${where}; give its id: \`rep <factionId> <Standing>\``);
					}
				}
				w.standing = p.standing;
				if (p.points) w.points = p.points;
				break;
			}
			case 'indoors':
				break;
			case 'equipped':
				w.item = p.item;
				if (haveItems && !data.item(p.item)) warn(p.line, `item ${p.item} is not in data (new Forever content?)`);
				break;
			case 'dungeon': {
				w.name = p.name;
				const run = dungeonNamed(data, p.name);
				if (run) w.map = run.map;
				else if (data.instances) warn(p.line, `dungeon "${p.name}" is not a dungeon in the client's instance tables: no character can choose it, so \`when dungeon\` never holds and \`when !dungeon\` always does`, 'write the dungeon as the game names it, as the guide window\'s "Dungeon:" line shows it ("Ragefire Chasm")');
				break;
			}
			case 'taxi': {
				// A flight point named as for `getfp`: its taxi node for the step's factions, else the name alone.
				w.name = p.name;
				const bad = checkLocation(data, 'getfp', p.name);
				if (bad) warn(p.line, `taxi "${p.name}": no flight point has that name, so Polestar never counts its flight path as known`, bad.hint);
				const node = goalNode(data, { t: 'getfp', location: p.name }, sides ? sides() : []);
				if (node !== undefined) w.node = node;
				break;
			}
			default: {
				// bound
				w.name = p.name;
				const bad = checkLocation(data, 'sethome', p.name);
				if (bad) warn(p.line, bad.message.replace(/^sethome/, 'bound'), bad.hint);
				const area = areaNamed(data.areas, p.name);
				if (area) w.area = area.id;
			}
		}
		return w;
	});
	// No character in the guide's levels sees a step whose `level` predicates
	// leave no level; nor any character a step that asks for one state both ways.
	const lv = list.filter((p) => p.k === 'level');
	if (lv.length && levels) {
		let [lo, hi] = levels;
		for (const p of lv) {
			const [a, b] = levelRange(p);
			lo = Math.max(lo, a);
			hi = Math.min(hi, b);
		}
		if (lo > hi) warn(lv[lv.length - 1].line, `the step's \`when level\` never holds for this guide's levels (${levels[0]}-${levels[1]}): no character sees the step`);
	}
	const key = (p) => JSON.stringify({ ...p, neg: undefined, line: undefined });
	for (const p of list) {
		if (p.k !== 'level' && list.some((o) => o !== p && !!o.neg !== !!p.neg && key(o) === key(p))) {
			warn(p.line, `the step asks for \`${p.k}\` and \`!${p.k}\` of the same ${p.k === 'has' || p.k === 'upgrade' ? 'item' : p.k === 'onquest' || p.k === 'complete' || p.k === 'turnedin' || p.k === 'available' || p.k === 'group' ? 'quest' : p.k === 'dungeon' ? 'dungeon' : p.k === 'done' ? 'step' : p.k === 'skill' ? 'profession and rank' : p.k === 'cooldown' ? (p.item ? 'item' : 'spell') : p.k === 'knows' ? 'spell' : p.k === 'spec' ? 'specialisation' : p.k === 'way' ? 'way' : p.k === 'taxi' ? 'flight path' : 'place'}: no character sees it`);
			break;
		}
	}
	return out;
}

function objectiveFor(q, kind, id) {
	if (!q || !Array.isArray(q.objectives)) return null;
	const idx = q.objectives.findIndex((o) => o && o.id === id && (kind === null || o.type === kind));
	return idx < 0 ? null : idx + 1;
}

const CATEGORIES = ['Leveling', 'Class', 'Professions', 'Reputation', 'Legacy', 'Exploration', 'Collectibles', 'Miscellaneous', 'Dungeons'];

// Guide kinds (`kind`), each a set of guide window parts and menu entries (addon Core/GuideKinds.lua).
const KINDS = ['leveling', 'profession', 'reputation', 'dungeon', 'class', 'collectible', 'exploration', 'misc'];

// Documented categories are matched case-insensitively; others pass through with a warning.
function canonicalCategory(raw, ast, warn) {
	if (raw === undefined) return 'Leveling';
	const known = CATEGORIES.find((c) => c.toLowerCase() === raw.toLowerCase());
	if (known) return known;
	warn(ast.lines.category, `unknown category "${raw}" (known: ${CATEGORIES.join(', ')})`);
	return raw;
}

// Factions a smart goal serves: the goal's factions, narrowed by the races it
// can apply to (a Human-only guide needs no Horde trainers). Skyborne and
// unknown races (new Forever races) keep both.
function smartSides(sides, chars) {
	const fromRaces = new Set(chars.races.flatMap(raceSides));
	const narrowed = sides.filter((s) => fromRaces.has(s));
	return narrowed.length ? narrowed : sides;
}

function progressOf(ctx, skillLine) {
	if (!ctx.prof) return { target: undefined, rank: 0 };
	if (!ctx.prof.has(skillLine)) ctx.prof.set(skillLine, { target: undefined, rank: 0 });
	return ctx.prof.get(skillLine);
}

// `train <Profession> [Rank]`. Without a rank: the highest rank whose minimum
// skill the guide's last `skill`/`until` target for that profession reaches
// (Apprentice when there is none), and always above a rank trained earlier in
// the guide.
function trainProfession(g, goal, data, ctx, err, warn, smart) {
	const ln = g.line;
	const p = data.professionNamed(g.profession);
	if (!p) {
		err(ln, `unknown profession "${g.profession}" (write \`train <Profession> [Apprentice|Journeyman|Expert|Artisan]\`, \`train class\` or \`train <npcId>\`)`);
		return;
	}
	const full = data.profession(p.id) || p;
	const ranks = Array.isArray(full.ranks) ? full.ranks : [];
	const minSkill = (r) => (ranks[r - 1] && Number.isFinite(Number(ranks[r - 1].minSkill)) ? Number(ranks[r - 1].minSkill) : RANK_MIN_SKILL[r - 1]);
	const prog = progressOf(ctx, p.id);
	let rank = g.rank;
	if (rank === undefined) {
		rank = 1;
		if (prog.target !== undefined) {
			for (let r = 4; r >= 1; r--) {
				if (minSkill(r) <= prog.target) {
					rank = r;
					break;
				}
			}
		}
		if (rank <= prog.rank) rank = prog.rank + 1;
		if (rank > 4) {
			err(ln, `\`train ${p.name}\`: Artisan is already trained earlier in this guide`);
			return;
		}
		const have = prog.target === undefined ? 0 : prog.target;
		if (minSkill(rank) > have) {
			warn(ln, `\`train ${p.name}\` means ${RANK_NAMES[rank - 1]} here (needs skill ${minSkill(rank)}), but no earlier \`skill ${p.name}\` target reaches ${minSkill(rank)}; name the rank or add the skill goal`);
		}
	}
	goal.skill = String(p.name);
	goal.skillLine = p.id;
	goal.rank = rank;
	goal.rankMax = ranks[rank - 1] && Number(ranks[rank - 1].max) > 0 ? Number(ranks[rank - 1].max) : RANK_CAPS[rank - 1];
	prog.rank = Math.max(prog.rank, rank);
	if (g.npc !== undefined) return; // an explicit trainer stays fixed
	const rk = ranks[rank - 1] || {};
	const entries = [];
	const addSides = (bySide) => {
		for (const side of Object.keys(bySide || {}).sort()) {
			const tag = side === 'Alliance' || side === 'A' ? 'A' : side === 'Horde' || side === 'H' ? 'H' : undefined;
			for (const id of Array.isArray(bySide[side]) ? bySide[side] : []) entries.push({ npc: Number(id), side: tag });
		}
	};
	let what = `${p.name} ${RANK_NAMES[rank - 1]} trainer`;
	if (rk.trainers) {
		addSides(rk.trainers);
		trainsAt(full, entries, minSkill(rank));
	} else if (rk.book && rk.book.vendors) {
		addSides(rk.book.vendors);
		what = `vendor of the ${p.name} ${RANK_NAMES[rank - 1]} book`;
	} else if (rk.quest && rk.quest.npcs) {
		addSides(rk.quest.npcs);
		what = `${p.name} ${RANK_NAMES[rank - 1]} quest giver`;
	} else {
		addSides(full.trainers);
		trainsAt(full, entries, minSkill(rank));
	}
	smart(goal, entries, `${what}${data.hasProfessions ? '' : ' (professions.json missing)'}`);
}

// Leaves out the trainers who don't train at `skill` yet: professions.json's `trainerSkill`
// (creature -> the skill its "Train me." option asks for; Doctor Herbert Halsey trains Alchemy from
// 125, so Journeyman, taken at 50, is Doctor Marsh's: #1708).
function trainsAt(prof, entries, skill) {
	const gates = prof && prof.trainerSkill;
	if (!gates) return;
	const keep = entries.filter((e) => gates[e.npc] === undefined || Number(gates[e.npc]) <= skill);
	entries.splice(0, entries.length, ...keep);
}

// Factions a goal can apply to, from the guide faction and step/goal conditions.
function sidesFor(lists) {
	let sides = ['Alliance', 'Horde'];
	for (const l of lists) if (l) sides = sides.filter((s) => l.includes(s));
	return sides;
}

function resolveGoal(g, zoneMap, prev, data, err, warn, ctx = { sides: ['Alliance', 'Horde'] }) {
	const ln = g.line;
	const v = g.verb;
	const goal = { t: v };
	let candidates = []; // entities whose spawns give coordinates
	let checkKinds = null; // entities for the explicit-coordinates check
	let questFields = false;
	let passRares = false; // a collect whose rare tops its few droppers: the common ones lead (see onMap)
	let dropLevel; // a collect's quest level: droppers far above it are passed over (see onMap)

	const requireName = (kind, id, explicit, label) => {
		const name = explicit || nameOf(data, kind, id);
		const known = kind === 'npc' ? data.npc(id) : kind === 'object' ? data.object(id) : data.item(id);
		if (!name) {
			err(ln, `${kind} ${id} is not in data; give its name: \`${v} ${id} "${label}"\``, FIND_ID_HINT);
		} else if (!known) {
			warn(ln, `${kind} ${id} is not in data; using the explicit name (new Forever content?)`);
		}
		return name;
	};
	const optionalName = (kind, id) => {
		const name = nameOf(data, kind, id);
		const known = kind === 'npc' ? data.npc(id) : kind === 'object' ? data.object(id) : data.item(id);
		if (!known) warn(ln, `${kind} ${id} is not in data; its name and position cannot be filled`);
		return name;
	};
	// A location the game never reports (places.js): a warning with the closest names.
	const placeWarning = (verb, location) => {
		const bad = checkLocation(data, verb, location);
		if (bad) warn(ln, bad.message, bad.hint);
	};

	// Smart targets: a candidate set the engine chooses from at runtime, for
	// the factions this goal can apply to, ranked from the previous goal (else
	// the zone centre).
	const smart = (target, entries, what) => {
		const chars = applicable(ctx.layers || []);
		const sides = smartSides(ctx.sides, chars);
		const ref = prev || (ctx.zoneId != null ? { map: ctx.zoneId, x: 50, y: 50 } : null);
		const built = buildCandidates(data, entries, { sides, ref });
		if (!built.candidates.length) {
			err(ln, `\`${v}\` found no ${what} in data for ${sides.join(' or ')} characters; name one with an npc id instead`);
			return;
		}
		target.candidates = built.candidates;
		for (const s of sides) {
			if (!built.coverage[s]) warn(ln, `no ${what} for ${s} in data, but this goal applies to ${s} characters`);
		}
		if (target.class) {
			for (const s of sides) {
				for (const c of chars.classes) {
					// Only classes a race of this side can be (data/forever/races.json, the Forever client's CharBaseInfo).
					const possible = chars.races.some((r) => data.raceClasses(r, s).includes(c));
					if (!possible) continue;
					const tag = s === 'Alliance' ? 'A' : 'H';
					const has = built.candidates.some((cand) => (cand.faction === tag || cand.faction === 'AH') && (cand.classes || []).includes(c));
					if (!has) warn(ln, `no ${c[0]}${c.slice(1).toLowerCase()} trainer for ${s} in data (trainers.json)`);
				}
			}
		}
	};

	// `collect … gather`: the item's gather way, which Core/Materials.lua weighs against the section's `auction`
	// goal for it: true, or what the way takes ({ skill, skillLine, rank } a profession at that rank, { min, max }
	// the levels of the mobs it drops from).
	const gatherWay = () => {
		if (g.quest !== undefined) err(ln, '`collect … gather` is a profession material, a bag count: drop `quest` (quest objectives use the quest’s own targets)');
		if (g.count === undefined) err(ln, '`collect … gather` needs a count: `collect <item> xN … gather`');
		const way = {};
		if (g.gatherSkill !== undefined) {
			const p = data.professionNamed(g.gatherSkill);
			if (p) {
				way.skill = String(p.name);
				way.skillLine = p.id;
			} else if (g.gatherSkillQuoted) {
				way.skill = g.gatherSkill;
				warn(ln, `profession "${g.gatherSkill}" is not in data${data.hasProfessions ? '' : ' (professions.json missing)'}; using the explicit name (new Forever content?)`);
			} else {
				err(ln, `unknown profession "${g.gatherSkill}"; quote the name to use it anyway: \`gather "${g.gatherSkill}" ${g.gatherRank}\``);
			}
			way.rank = g.gatherRank;
		}
		if (g.gatherMin !== undefined) {
			way.min = g.gatherMin;
			way.max = g.gatherMax;
		}
		return Object.keys(way).length ? way : true;
	};

	switch (v) {
		case 'accept':
		case 'turnin':
		case 'complete':
		case 'abandon': {
			const q = data.quest(g.quest);
			goal.quest = g.quest;
			const title = g.title || (q && q.title ? String(q.title) : null);
			if (!title) err(ln, `quest ${g.quest} is not in data; give its title: \`${v} ${g.quest} "Title"\``, FIND_ID_HINT);
			else if (!q) warn(ln, `quest ${g.quest} is not in data; using the explicit title (new Forever content?)`);
			goal.title = title || undefined;
			if (v === 'complete' || v === 'abandon') break;
			const ends = v === 'accept' ? q && q.start : q && q.end;
			if (g.npc !== undefined) {
				candidates = [{ kind: 'npc', id: g.npc }];
				optionalName('npc', g.npc);
			} else if (g.object !== undefined) {
				candidates = [{ kind: 'object', id: g.object }];
				optionalName('object', g.object);
			} else if (g.item !== undefined) {
				goal.item = g.item;
				setIf(goal, 'itemName', optionalName('item', g.item));
			} else if (ends) {
				for (const id of ends.npc || []) candidates.push({ kind: 'npc', id });
				for (const id of ends.object || []) candidates.push({ kind: 'object', id });
				if (!candidates.length && v === 'accept' && (ends.item || []).length) {
					goal.item = ends.item[0];
					setIf(goal, 'itemName', nameOf(data, 'item', goal.item));
				}
			}
			if (v === 'accept') {
				const ml = g.minLevel !== undefined ? g.minLevel : q && q.minLevel > 0 ? q.minLevel : undefined;
				setIf(goal, 'minLevel', ml);
				// For the engine's grey-quest skipping.
				if (q && Number(q.level) > 0) goal.qlvl = Number(q.level);
				Object.assign(goal, acceptGate(q, goal.quest, data));
			}
			if (v === 'turnin') {
				const rewards = {};
				// Display only: names and qualities from the line, else items.json;
				// an id with neither name is an error, an unknown named id is fine.
				const entries = (list) =>
					list.map((it) => {
						const known = data.item(it.item);
						const out = { item: it.item };
						const name = it.itemName || (known && known.name ? String(known.name) : null);
						if (!name) err(ln, `reward item ${it.item} is not in data; give its name: \`${it.item} "Item name"\``, FIND_ID_HINT);
						else out.itemName = name;
						const quality = it.quality !== undefined ? it.quality : known && Number.isInteger(known.quality) ? known.quality : undefined;
						setIf(out, 'quality', quality);
						return out;
					});
				if (g.rewardItems) rewards.items = entries(g.rewardItems);
				if (g.rewardChoices) rewards.choices = entries(g.rewardChoices);
				if (g.rewardXp !== undefined) rewards.xp = g.rewardXp;
				if (g.rewardMoney !== undefined) rewards.money = g.rewardMoney;
				if (Object.keys(rewards).length) goal.rewards = rewards;
			}
			checkKinds = candidates;
			break;
		}
		case 'kill': {
			if (g.npc !== undefined) {
				goal.target = requireName('npc', g.npc, g.target, 'Target name') || undefined;
				goal.npc = g.npc;
				candidates = [{ kind: 'npc', id: g.npc }];
			} else {
				goal.target = g.target;
			}
			questFields = true;
			checkKinds = candidates;
			break;
		}
		case 'collect': {
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			if (g.gather) goal.gather = gatherWay();
			const it = data.item(g.item);
			const sources = [];
			if (it && it.drops) {
				for (const kind of ['npc', 'object']) {
					for (const [id, chance] of Object.entries(it.drops[kind] || {})) sources.push({ kind, id: Number(id), chance: Number(chance) || 0 });
				}
			}
			sources.sort((a, b) => b.chance - a.chance || (a.kind === b.kind ? a.id - b.id : a.kind === 'npc' ? -1 : 1));
			// Every dropping source with spawns, by drop chance; pickSpawn prefers ones on
			// the current zone and on maps the guide already uses, then the likely sources
			// on that map (see pickSpawn), nearest first. Vendors are not sources here:
			// `buy … nearest` is the vendor path.
			// `anywhere`: a bag count with no place (cloth a profession guide counts as you
			// loot it while levelling): no source is picked, so the arrow never leads to one
			// dropper of hundreds; the step's tip says where it comes from.
			if (g.anywhere) {
				if (g.quest !== undefined) err(ln, '`collect … anywhere` is a bag count; drop `quest` (quest objectives use the quest’s own targets)');
				if (g.count === undefined) err(ln, '`collect … anywhere` needs a count: `collect <item> xN anywhere`');
				if (g.nearest || g.explicitCoords || g.npc !== undefined) err(ln, '`collect … anywhere` has no place: drop `nearest`, `npc` or the coordinates');
				break;
			}
			if (g.nearest) {
				// Farm spots: the engine picks one by level, safety and travel time.
				if (g.quest !== undefined) err(ln, '`collect … nearest` farms by bag count; drop `quest` (quest objectives use the quest’s own targets)');
				if (g.count === undefined) err(ln, '`collect … nearest` needs a count: `collect <item> xN nearest`');
				const chars = applicable(ctx.layers || []);
				const sides = smartSides(ctx.sides, chars);
				const spots = farmSpots(data, g.item).filter((sp) => sides.some((s) => sp.faction === 'AH' || sp.faction === (s === 'Alliance' ? 'A' : 'H')));
				if (!spots.length) {
					err(ln, `\`collect ${g.item} nearest\` found no farm spot (normal mobs dropping it at 2% or more, outside towns) for ${sides.join(' or ')} characters; give @x,y or a gathering step instead`);
				} else {
					goal.candidates = spots;
					for (const s of sides) {
						if (!spots.some((sp) => sp.faction === 'AH' || sp.faction === (s === 'Alliance' ? 'A' : 'H'))) {
							warn(ln, `no farm spot for item ${g.item} that is safe for ${s}, but this goal applies to ${s} characters`);
						}
					}
				}
				break;
			}
			// `npc <id>`: the NPC who hands the item over, for an item the data
			// has no source for — a quest report given in a gossip window, where
			// `drops` is empty, so nothing names anyone to target. The target
			// button and the step key read a collect's `npc` (QoL/Buttons.lua,
			// `TargetNames`), and the point is that NPC's spawn unless the author
			// places it.
			if (g.npc !== undefined) {
				goal.npc = g.npc;
				setIf(goal, 'npcName', optionalName('npc', g.npc));
				candidates = [{ kind: 'npc', id: g.npc }];
				checkKinds = candidates;
				questFields = true;
				break;
			}
			candidates = sources.filter((s) => data.spawns(s.kind, s.id).length);
			// A quest item nothing drops, whose data lists an NPC as its "vendor":
			// he hands it over in his gossip window (the Warsong Scout's update),
			// and no dropper can give the target button that name. Only for a
			// quest objective of a quest item, so a trade good a vendor happens to
			// stock (Rugged Leather, farmed at a spot) names nobody. Named, never
			// placed: `buy … nearest` is the vendor path.
			if (!candidates.length && g.quest !== undefined && it && it.questItem) {
				const handover = (it.vendors || []).map((id) => ({ kind: 'npc', id: Number(id) })).filter((h) => data.spawns('npc', h.id).length);
				setIf(goal, 'fromNpcs', sourceNpcs(data, handover[0], handover));
			}
			// The sources that matter, named for the reading flow ("Kill Aean
			// Swiftriver (rare elite)", "Kill Grell or Grellkin"): the item's
			// game objective only says "Fel Moss: 0/8", so quest objectives get
			// them too. Named only when a single located source has it or one
			// drops it at 50% or more; a second of the same kind at 50% or more
			// is named beside it (`fromAlso`). An item that only one or two
			// located sources of one kind drop, each at FEW_SOURCES_BAR% or more,
			// names them whatever their chance: they are where it comes from
			// (the Wooden Key, 44% from the Crazed and 45% from the Withered
			// Ancients, #1556); one or two creatures that are its only sources
			// (no object, no vendor) are named at any chance (Kron's Amulet, 10%
			// from two crocolisks) when they spawn on a map in common and their
			// chances are all known or all unknown (an unknown one beside a known
			// one is a stray record, often in another zone). Not for an item that drops all
			// over the world (cloth: hundreds of droppers, where a guard's 100%
			// says nothing about where to farm it). `fromFaction` lets the
			// engine tell an enemy from a friend of the character's faction.
			// Where normal droppers and elites both drop it, only the normal
			// ones are named, as the arrow leads to them (onMap); so are they
			// where a rare tops the droppers (rareLeads), and the ones near the
			// quest's level where others are far above it (levelSplit).
			const widespread = candidates.filter((s) => s.chance >= 2).length > MAX_NAMED_SOURCES;
			passRares = !widespread && rareLeads(data, candidates, ctx.sides);
			const q = g.quest !== undefined ? data.quest(g.quest) : null;
			if (q && Number(q.level) > 0) dropLevel = Number(q.level);
			const split = eliteSplit(data, candidates, ctx.sides, passRares);
			const normal = split ? split.normal : candidates;
			const level = levelSplit(data, normal, dropLevel);
			const named = level ? level.near : normal;
			const mapsOf = (s) => data.spawns('npc', s.id).map((sp) => sp.map);
			const known = sources.filter((s) => s.chance > 0).length;
			const only = sources.length > 0 && sources.length <= 2 && candidates.length === sources.length && sources.every((s) => s.kind === 'npc') && !((it && it.vendors) || []).length
				&& (known === 0 || known === sources.length) && mapsOf(sources[0]).some((m) => sources.every((s) => mapsOf(s).includes(m)));
			const few = candidates.length <= 2 && named.length === candidates.length && named.every((c) => c.kind === named[0].kind && (only || c.chance >= FEW_SOURCES_BAR));
			if (!widespread && named.length && (candidates.length === 1 || named[0].chance >= 50 || few)) {
				const top = named[0];
				const rec = top.kind === 'npc' ? data.npc(top.id) : data.object(top.id);
				if (rec && rec.name) {
					goal.from = String(rec.name);
					goal.fromId = top.id;
					goal.fromKind = top.kind;
					if (top.kind === 'npc') {
						if (Number(rec.rank) > 0) goal.fromRank = Number(rec.rank);
						if (['A', 'H', 'AH'].includes(rec.faction)) goal.fromFaction = rec.faction;
					}
					const next = named[1];
					const nrec = next && next.kind === top.kind && (next.chance >= 50 || few) && (next.kind === 'npc' ? data.npc(next.id) : data.object(next.id));
					if (nrec && nrec.name && String(nrec.name) !== goal.from) {
						goal.fromAlso = String(nrec.name);
						goal.fromAlsoId = next.id;
					}
				}
			}
			// The 50-yard check only compares with real sources: anything dropping the
			// item at 2% or more (a rare boss at 0.2% is not where it is farmed) and
			// gathering nodes at any chance (a gem from a Copper Vein is 1% per node, yet
			// the real source; a chest at 0.5% is not).
			checkKinds = sources.filter((s) => s.chance >= 2 || gatherNode(data, s));
			questFields = true;
			break;
		}
		case 'interact': {
			goal.object = g.object;
			goal.objName = requireName('object', g.object, g.objName, 'Object name') || undefined;
			candidates = [{ kind: 'object', id: g.object }];
			checkKinds = candidates;
			questFields = true;
			break;
		}
		case 'use': {
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			questFields = true;
			break;
		}
		case 'destroy': {
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			break;
		}
		case 'deposit': {
			// Into the bank: until the bags hold none, or with `xN` until the bank holds N.
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			if (g.count !== undefined) goal.count = g.count;
			break;
		}
		case 'equip': {
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			if (g.off) goal.off = true;
			break;
		}
		case 'talk': {
			goal.npc = g.npc;
			goal.npcName = requireName('npc', g.npc, g.npcName, 'NPC name') || undefined;
			candidates = [{ kind: 'npc', id: g.npc }];
			checkKinds = candidates;
			questFields = true;
			break;
		}
		case 'sethome':
		case 'getfp':
		case 'train':
		case 'vendor': {
			if (g.location !== undefined) goal.location = g.location;
			if (g.location !== undefined && (v === 'sethome' || v === 'getfp')) placeWarning(v, g.location);
			if (v === 'train' && g.profession !== undefined) trainProfession(g, goal, data, ctx, err, warn, smart);
			if (v === 'train' && g.classTrain) {
				goal.class = true;
				const set = applicable(ctx.layers);
				const entries = data
					.classTrainers()
					.map((t) => ({ npc: t.id, classes: t.classes.filter((c) => set.classes.includes(c)) }))
					.filter((e) => e.classes.length);
				smart(goal, entries, `class trainer`);
				// The step's zone: the Engine ranks its trainers first wherever the player stands (#1357).
				if (ctx.zoneId != null && goal.candidates) goal.zone = ctx.zoneId;
			}
			if (g.nearest && v === 'sethome') smart(goal, data.npcsWithRole('innkeeper').map((id) => ({ npc: id })), 'innkeeper');
			// A located `sethome` naming no npc: its inn's innkeeper, for the
			// factions the goal applies to, so the arrow leads there (places.js).
			// A located `getfp` naming no npc: its taxi node's flight master,
			// the same way (places.js).
			if ((v === 'sethome' || v === 'getfp') && g.npc === undefined && !g.nearest) {
				const sides = smartSides(ctx.sides, applicable(ctx.layers || []));
				const host = v === 'sethome' ? goalInnkeeper(data, g.location, sides) : goalFlightMaster(data, g.location, sides);
				if (host) {
					goal.npc = host.npc;
					setIf(goal, 'npcName', nameOf(data, 'npc', host.npc) || host.npcName || undefined);
					candidates = [{ kind: 'npc', id: host.npc }];
					checkKinds = candidates;
				}
			}
			// Sell junk and repair: every repairer also buys junk, a plain vendor may not repair.
			if (g.nearest && v === 'vendor') smart(goal, data.npcsWithRole('repair').map((id) => ({ npc: id })), 'repair vendor');
			if (g.npc !== undefined) {
				goal.npc = g.npc;
				if (g.npcName) {
					goal.npcName = g.npcName;
					if (!data.npc(g.npc)) warn(ln, `npc ${g.npc} is not in data; using the explicit name (new Forever content?)`);
				} else if ((v === 'train' || v === 'vendor') && !g.npcExplicit) {
					// `train <npcId> ["Name"]` / `vendor <npcId> ["Name"]` can be named, so a bare unknown id is an error.
					setIf(goal, 'npcName', requireName('npc', g.npc, null, 'NPC name'));
				} else {
					setIf(goal, 'npcName', optionalName('npc', g.npc));
				}
				candidates = [{ kind: 'npc', id: g.npc }];
				checkKinds = candidates;
			}
			break;
		}
		case 'hearth':
		case 'fly':
			goal.location = g.location;
			placeWarning(v, g.location);
			break;
		case 'die':
			// A deathskip: the graveyard's name, at its Spirit Healer (the typed coordinates,
			// checked against the healers' spawns).
			goal.location = g.location;
			if (!g.explicitCoords) err(ln, '`die` needs @x,y at the graveyard\'s Spirit Healer');
			candidates = data.npcsWithRole('spirithealer').map((id) => ({ kind: 'npc', id }));
			checkKinds = candidates;
			break;
		case 'enter':
			// A zone or an area the game names: its area ID (goalArea) makes the check the client's language.
			goal.location = g.location;
			// Without the client's area table (no `sources` beside the data) an area name cannot be checked.
			if (data.areas && !data.zoneNamed(g.location) && !data.areas.byName.has(g.location.trim().toLowerCase())) {
				warn(ln, `enter "${g.location}": no zone or area has that name; the game never reports it, so the goal never checks off by itself`, 'write the place as the game names it: the zone or subzone text the minimap shows there');
			}
			break;
		case 'buy': {
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			if (g.count !== undefined) goal.count = g.count;
			if (g.npc !== undefined) {
				optionalName('npc', g.npc);
				candidates = [{ kind: 'npc', id: g.npc }];
			} else if (g.nearest) {
				const it = data.item(g.item);
				smart(goal, ((it && it.vendors) || []).map((id) => ({ npc: Number(id) })), `vendor of item ${g.item}`);
			} else {
				const it = data.item(g.item);
				candidates = ((it && it.vendors) || []).slice().sort((a, b) => a - b).map((id) => ({ kind: 'npc', id }));
			}
			checkKinds = candidates;
			break;
		}
		case 'auction': {
			// Bought at the Auction House: the arrow leads to the nearest auctioneer of the player's faction (the
			// neutral houses are another market and carry no faction).
			goal.item = g.item;
			goal.itemName = requireName('item', g.item, g.itemName, 'Item name') || undefined;
			if (g.count === undefined) err(ln, '`auction` needs a count: `auction <item> xN`');
			else goal.count = g.count;
			if ([...data.professions.values()].some((p) => p.materials && p.materials[g.item] && p.materials[g.item].bop)) {
				err(ln, `item ${g.item} binds when picked up: the Auction House never has it`, 'gather it with a `collect` step instead');
			}
			smart(goal, data.npcsWithRole('auctioneer').map((id) => ({ npc: id })), 'auctioneer');
			break;
		}
		case 'level':
			goal.level = g.level;
			if (g.frac) goal.frac = g.frac;
			// `grind <npc>`: the mob's spawn areas place the goal (below), so the
			// arrow leads to the nearest of them; without spawns, the step's goto.
			if (g.grind !== undefined) {
				goal.grind = g.grind;
				setIf(goal, 'npcName', optionalName('npc', g.grind));
				candidates = [{ kind: 'npc', id: g.grind }];
			}
			break;
		case 'money':
			goal.money = g.money;
			break;
		case 'note':
		case 'task':
			break;
		case 'goto':
			break;
		case 'skill': {
			const p = data.professionNamed(g.skill);
			if (p) {
				goal.skill = String(p.name);
				goal.skillLine = p.id;
			} else if (g.skillQuoted) {
				goal.skill = g.skill;
				warn(ln, `profession "${g.skill}" is not in data${data.hasProfessions ? '' : ' (professions.json missing)'}; using the explicit name (new Forever content?)`);
			} else {
				err(ln, `unknown profession "${g.skill}"; quote the name to use it anyway: \`skill "${g.skill}" ${g.level}\``);
			}
			goal.level = g.level;
			if (goal.skillLine !== undefined) progressOf(ctx, goal.skillLine).target = g.level;
			break;
		}
		case 'buff': {
			// An aura: its name from the client's spell tables, else the author's.
			const name = g.spellName || taughtSpellName(data, g.spell);
			if (!name) err(ln, `spell ${g.spell} is not in data; give its name: \`buff ${g.spell} "Name"\``);
			goal.spell = g.spell;
			goal.spellName = name || undefined;
			if (g.off) goal.off = true;
			break;
		}
		case 'cast': {
			// Any spell: its name from the professions data (a recipe), else the author's.
			const found = data.recipe(g.spell);
			const name = g.spellName || (found && found.recipe.name ? String(found.recipe.name) : null);
			if (!name) err(ln, `spell ${g.spell} is not in data; give its name: \`cast ${g.spell} "Name"\``);
			goal.spell = g.spell;
			goal.spellName = name || undefined;
			break;
		}
		case 'spec': {
			// A specialisation to pick: one of when.js SPECS, named as the client names it; `npc` who starts it (the
			// row's Guide me).
			goal.spell = g.spell;
			const found = (specList(g.spell) || []).find(([s]) => s === g.spell);
			if (found) {
				goal.spellName = g.spellName || found[1];
				goal.specs = specSpells(g.spell);
			} else err(ln, `spell ${g.spell} is no profession specialisation; \`spec\` takes ${specChoices()}`);
			if (g.npc !== undefined) {
				goal.npc = g.npc;
				setIf(goal, 'npcName', optionalName('npc', g.npc));
				candidates = [{ kind: 'npc', id: g.npc }];
				checkKinds = candidates;
			}
			break;
		}
		case 'way': {
			// One way of the guide's choice: its key (the pick `when way` reads), its label (the row), its icon item.
			goal.way = g.way;
			if (g.text === undefined) err(ln, `\`way ${g.way}\` needs a label: way ${g.way} "<Label>"`);
			if (g.item !== undefined) {
				goal.item = g.item;
				setIf(goal, 'itemName', optionalName('item', g.item));
			}
			break;
		}
		case 'learn':
		case 'craft': {
			const found = data.recipe(g.spell);
			const r = found ? found.recipe : null;
			// A learn is checked in the spellbook, so a spell no recipe has that a
			// skill line of the client teaches (a class spell) is known, by its
			// client name. A craft needs the recipe: its item and reagents.
			const taught = !found && v === 'learn' ? taughtSpellName(data, g.spell) : null;
			const where = data.hasProfessions ? '' : ' (professions.json missing)';
			goal.spell = g.spell;
			const name = g.spellName || (r && r.name ? String(r.name) : null) || taught;
			if (!name) err(ln, `spell ${g.spell} is not in data${where}; give its name: \`${v} ${g.spell} "Name"\``);
			else if (!found && !taught) warn(ln, `spell ${g.spell} is not in data${where}; using the explicit name (new Forever content?)`);
			goal.spellName = name || undefined;
			if (found) goal.skillLine = found.profession.id;
			if (v === 'learn') {
				// The item the recipe makes: what the client's profession window draws for it (the window's row
				// shows the item's icon); a recipe that makes none (an enchant) leaves it out.
				if (r && Number(r.item) > 0) goal.makes = Number(r.item);
				const recipeItem = g.item !== undefined ? g.item : r && Number(r.recipeItem) > 0 ? Number(r.recipeItem) : undefined;
				if (recipeItem !== undefined) {
					goal.item = recipeItem;
					setIf(goal, 'itemName', g.item !== undefined ? optionalName('item', recipeItem) : nameOf(data, 'item', recipeItem));
				}
				if (g.npcs !== undefined) {
					// `learn <spell> npc <id>,<id>…`: the trainers who teach it (a profession guide's tier: the
					// trainer a player started with teaches only the first recipes); the arrow takes the nearest
					// of the character's faction.
					smart(goal, g.npcs.map((id) => ({ npc: id })), 'named trainer');
				} else if (g.npc !== undefined) {
					goal.npc = g.npc;
					setIf(goal, 'npcName', optionalName('npc', g.npc));
					candidates = [{ kind: 'npc', id: g.npc }];
					checkKinds = candidates;
				} else if (r && (r.source === 'trainer' || !r.source) && recipeItem === undefined && !g.explicitCoords) {
					// Trainer-taught: every trainer of the rank that teaches this skill level,
					// both factions tagged; the engine picks the nearest own-faction one.
					const prof = found.profession;
					const ranks = Array.isArray(prof.ranks) ? prof.ranks : [];
					const at = Number(r.learnedAt) || 0;
					const rank = ranks.find((rk) => rk && rk.trainers && Number(rk.max) >= at);
					const bySide = rank ? rank.trainers : prof.trainers || {};
					const entries = [];
					for (const side of Object.keys(bySide).sort()) {
						const tag = side === 'Alliance' ? 'A' : side === 'Horde' ? 'H' : undefined;
						for (const id of Array.isArray(bySide[side]) ? bySide[side] : []) entries.push({ npc: Number(id), side: tag });
					}
					trainsAt(prof, entries, at);
					smart(goal, entries, `${prof.name}${rank && rank.name ? ` ${rank.name}` : ''} trainer`);
				} else if (g.nearest && recipeItem !== undefined) {
					const it = data.item(recipeItem);
					smart(goal, ((it && it.vendors) || []).map((id) => ({ npc: Number(id) })), `vendor of item ${recipeItem}`);
				} else if (g.nearest) {
					err(ln, `\`learn ${g.spell} nearest\`: no trainer or recipe vendor for this spell in data`);
				}
			} else {
				const made = r && Number(r.item) > 0 ? Number(r.item) : null;
				if (made) {
					goal.item = made;
					setIf(goal, 'itemName', nameOf(data, 'item', made));
				}
				// `x<N>` counts crafts; the engine counts created items.
				if (g.count !== undefined) goal.count = g.count * (r && Number(r.itemCount) > 1 ? Number(r.itemCount) : 1);
				if (g.untilSkill !== undefined) {
					goal.untilSkill = g.untilSkill;
					if (found) progressOf(ctx, found.profession.id).target = g.untilSkill;
					if (!found) {
						warn(ln, `\`until\` needs the recipe's profession, but spell ${g.spell} is not in professions.json; the engine cannot check the skill`);
					} else if (Number(r.grey) > 0 && g.untilSkill > Number(r.grey)) {
						warn(ln, `${goal.spellName} turns grey at ${r.grey}; crafting it gives no skill up to ${g.untilSkill}`);
					}
					// Its skill-up colours: the engine counts the crafts still to make from the player's
					// skill (Classic chance (grey - skill) / (grey - yellow)), so a section's materials
					// shrink as the skill rises.
					if (found && Number(r.yellow) > 0 && Number(r.grey) > Number(r.yellow)) {
						goal.yellow = Number(r.yellow);
						goal.grey = Number(r.grey);
					}
				}
				if (r && Array.isArray(r.reagents) && r.reagents.length) {
					goal.reagents = r.reagents
						.filter((x) => x && Number(x.item) > 0)
						.map((x) => {
							const reagent = { item: Number(x.item) };
							setIf(reagent, 'itemName', nameOf(data, 'item', reagent.item));
							reagent.count = Number(x.count) > 0 ? Number(x.count) : 1;
							return reagent;
						});
				}
			}
			break;
		}
		case 'rep': {
			const where = data.hasFactions ? '' : ' (factions.json missing)';
			if (g.factionId !== undefined) {
				const f = data.faction(g.factionId);
				goal.faction = g.factionId;
				const name = g.factionName || (f && f.name ? String(f.name) : null);
				if (!name) err(ln, `faction ${g.factionId} is not in data${where}; give its name: \`rep ${g.factionId} "Name" <Standing>\``);
				else if (!f) warn(ln, `faction ${g.factionId} is not in data${where}; using the explicit name (new Forever content?)`);
				goal.factionName = name || undefined;
			} else {
				const found = data.factionNamed(g.factionName);
				if (found) {
					goal.faction = found.faction.id;
					goal.factionName = String(found.faction.name);
					if (found.ambiguous) {
						warn(ln, `faction "${g.factionName}" matches ids ${found.ambiguous.map((f) => f.id).join(', ')}; using ${found.faction.id} (write \`rep <factionId> <Standing>\` to choose)`);
					}
				} else {
					// The engine tracks reputation by faction id, so a name alone cannot work.
					goal.factionName = g.factionName;
					err(ln, `unknown faction "${g.factionName}"${where}; give its id with the name: \`rep <factionId> "${g.factionName}" <Standing>\``);
				}
			}
			goal.standing = g.standing;
			break;
		}
		case 'explore':
			break;
		case 'achieve':
			goal.achievement = g.achievement;
			// No achievement data exists, so the name always comes from the guide.
			if (!g.achievementName) err(ln, `achievement ${g.achievement} has no reference data; give its name: \`achieve ${g.achievement} "Name"\``);
			goal.achievementName = g.achievementName;
			if (g.criteria !== undefined) goal.criteria = g.criteria;
			break;
	}

	if (questFields && g.quest !== undefined) {
		const q = data.quest(g.quest);
		goal.quest = g.quest;
		if (q && q.title) goal.title = String(q.title);
		let oi = g.oi;
		if (q && Array.isArray(q.objectives)) {
			// "7.1 = kill Kobold Vermin x10, 7.2 = ...": what `quest Q.O` can name.
			const listed = () => data.questObjectives(g.quest).map((o) => objectiveLabel(g.quest, o)).join(', ');
			// An index past a list the data has names no quest-log line: the goal
			// never counts. An error; with no list in the data (a quest whose
			// objectives it does not know) only a warning.
			if (oi !== undefined && oi > q.objectives.length) {
				(q.objectives.length ? err : warn)(
					ln,
					`quest ${g.quest} has ${q.objectives.length} objective(s) in data, not ${oi}${q.objectives.length ? `: ${listed()}` : ''}`,
					q.objectives.length ? `write \`quest ${g.quest}.<n>\` with one of these (\`polestar find ${g.quest}\` lists them)` : `drop the \`.${oi}\`: write \`quest ${g.quest}\``,
				);
			}
			const kind = v === 'kill' ? 'kill' : v === 'collect' ? 'item' : v === 'interact' ? 'object' : v === 'talk' ? 'talk' : null;
			const id = v === 'kill' || v === 'talk' ? g.npc : v === 'interact' ? g.object : g.item;
			const noun = v === 'kill' || v === 'talk' ? 'npc' : v === 'interact' ? 'object' : 'item';
			// Kill and talk on the same npc are one credit: a talk objective is data
			// kind `talk`, or the legacy `kill` credit; older kill lines may name a
			// `talk` objective.
			const other = v === 'talk' ? 'kill' : v === 'kill' ? 'talk' : null;
			const sameKind = (k) => k === kind || (other !== null && k === other);
			const find = (id) => objectiveFor(q, kind, id) || (other !== null ? objectiveFor(q, other, id) : null);
			// `quest Q.O` naming another objective than the line's own target:
			// progress and count would follow that one. When the target is
			// another objective of the quest, the index is swapped, which is
			// always wrong, whatever kind the named objective is (a kill written
			// on an item's line): an error (#214 shipped two that a warning let
			// pass). Another target of the same kind that is no objective: a
			// warning. An item the quest uses without counting it (Sunscale
			// Feather on the Scytheclaw nests, the Fresh Zhevra Carcass that
			// lures Ishamuhale, #538): no line of the quest log counts it, so only
			// the bags can say it is there.
			const used = v === 'collect' && id !== undefined && ((q.requiredItems || []).includes(id) || q.sourceItem === id);
			const bagHint = `the quest uses item ${id} without counting it: drop \`quest ${g.quest}${oi !== undefined ? `.${oi}` : ''}\` so the step counts it in the bags`;
			const named = oi !== undefined && kind && id !== undefined ? data.questObjectives(g.quest)[oi - 1] : null;
			const right = named ? find(id) : null;
			// Two lines of a quest may share one target (report to the same officer
			// before and after the patrol): `find` gives the first, but the line
			// named is right whenever its own target is the goal's.
			const namesOwn = !!named && sameKind(named.kind) && named.id === id;
			const swapped = !!right && right !== oi && !namesOwn;
			if (swapped || (named && sameKind(named.kind) && named.id != null && named.id !== id)) {
				const own = right ? data.questObjectives(g.quest)[right - 1] : null;
				(swapped ? err : warn)(
					ln,
					`${objectiveLabel(g.quest, named).replace(/^(\S+) = /, 'quest $1 is ')}, not this ${noun}${own ? `; ${own.name || `${noun} ${id}`} is ${g.quest}.${right}` : ''}`,
					right ? `write \`quest ${g.quest}.${right}\`, or \`quest ${g.quest}\` to take the index from the ${noun}` : used ? bagHint : `its objectives: ${listed()}`,
				);
			}
			if (named && !swapped && v === 'collect' && named.kind !== 'item') {
				warn(ln, `${objectiveLabel(g.quest, named).replace(/^(\S+) = /, 'quest $1 is ')}, not an item`, used ? bagHint : `its objectives: ${listed()}`);
			}
			if (oi === undefined) {
				if (id !== undefined) oi = find(id) || undefined;
				if (oi === undefined && q.objectives.length) {
					warn(ln, `quest ${g.quest} has no objective for this ${noun}${used ? '' : `; write \`quest ${g.quest}.<objective>\``}`, used ? bagHint : `its objectives: ${listed()}`);
				}
			}
			if (oi !== undefined && g.count === undefined && (v === 'kill' || v === 'collect')) {
				const o = q.objectives[oi - 1];
				if (o && Number(o.count) > 0) goal.count = Number(o.count);
			}
		} else if (!q) {
			warn(ln, `quest ${g.quest} is not in data; objective index and count cannot be filled`);
		}
		if (oi !== undefined) goal.oi = oi;
	}
	if ((v === 'kill' || v === 'collect') && g.count !== undefined) goal.count = g.count;
	// A quest only characters with a profession can take (quests.json `skill`
	// and `skillLevel`, rank 1 when the level is unknown): every goal of it is
	// for them only, as another class's goals are not this character's.
	if (goal.quest !== undefined) {
		const q = data.quest(goal.quest);
		const line = q ? Number(q.skill) : 0;
		if (Number.isInteger(line) && line > 0) {
			const p = data.profession(line);
			goal.profLine = line;
			setIf(goal, 'profName', p && p.name ? String(p.name) : undefined);
			goal.profRank = Number(q.skillLevel) > 0 ? Number(q.skillLevel) : 1;
		}
	}

	// Explicit display text, note, flags.
	if (g.text !== undefined) goal.text = g.text;

	// Coordinates.
	const map = g.coordMap !== undefined ? g.coordMap : zoneMap;
	if (g.explicitCoords) {
		if (g.x < 0 || g.x > 100 || g.y < 0 || g.y > 100) {
			err(ln, `coordinates ${g.x},${g.y} are outside 0-100`);
		} else if (map == null) {
			err(ln, 'coordinates need a zone (`zone` in the header or step, or `map <uiMapID>`)');
		} else {
			goal.map = map;
			goal.x = round2(g.x);
			goal.y = round2(g.y);
			// Hand-typed coordinates are Era-frame unless the guide or goal says `live`.
			// A map with no Era bounds has no Era frame to be in (new Forever zones).
			const frame = ctx.frame || { frame: 'era', explicit: false };
			const hasEra = !!data.eraFrame(map);
			const anyFrames = nonEmpty(data.mapFrames.era);
			if (frame.frame === 'era' && (hasEra || !anyFrames)) goal.f = 'e';
			else if (frame.frame === 'era' && frame.explicit) {
				warn(ln, `\`era\` coordinates on map ${map}, but map-frames.json has no Era bounds for it; compiling them as live-frame`);
			}
			if (checkKinds && checkKinds.length) checkNear(data, checkKinds, map, goal.x, goal.y, goal.f === 'e' ? 'e' : 'l', ln, warn);
		}
	}
	if (g.frame && !g.explicitCoords) err(ln, `\`${g.frame}\` only applies to explicit coordinates (@x,y)`);
	if (g.explicitCoords && v !== 'goto' && (g.nearest || g.classTrain || (g.profession !== undefined && g.npc === undefined))) {
		err(ln, 'smart targets pick their NPC and position at runtime; drop the coordinates, or name an npc id');
	}
	// A collect's droppers: the normal ones over elites beside them, the ones
	// near its quest's level over those far above it (onMap).
	const dropSides = v === 'collect' ? ctx.sides : undefined;
	const picked = pickSpawn(data, candidates, map, prev, { usedMaps: ctx.usedMaps, sides: dropSides, rares: passRares, qlvl: dropLevel });
	if (picked) {
		const c = picked.cand;
		if (v === 'accept' || v === 'turnin') {
			if (c.kind === 'npc') {
				goal.npc = c.id;
				setIf(goal, 'npcName', nameOf(data, 'npc', c.id));
			} else {
				goal.object = c.id;
				setIf(goal, 'objName', nameOf(data, 'object', c.id));
			}
		} else if (v === 'buy') {
			goal.npc = c.id;
			setIf(goal, 'npcName', nameOf(data, 'npc', c.id));
		}
		if (!g.explicitCoords && picked.x !== undefined) {
			goal.map = picked.map;
			goal.x = picked.x;
			goal.y = picked.y;
			if (picked.f) {
				// An Era point is only usable with that map's Era bounds; without them
				// the client reads it as live-frame, so say so and emit it that way.
				const anyFrames = nonEmpty(data.mapFrames.era);
				if (data.eraFrame(picked.map) || !anyFrames) goal.f = picked.f;
				else warn(ln, `Era-frame coordinates on map ${picked.map}, but map-frames.json has no Era bounds for it; compiled as live-frame`);
			}
		}
		// Every place the target spawns, so a player who finds nothing where
		// the arrow led can move it on to the others (spawnSpots). Kill,
		// collect and interact goals may be area objectives (`spread`, searched
		// spot by spot); the others go to the nearest place.
		const area = v === 'kill' || v === 'collect' || v === 'interact' || goal.grind !== undefined;
		if (!g.explicitCoords && picked.x !== undefined) {
			const sp = spawnSpots(data, area ? picked.sources || [c] : [c], picked.map, picked.f, picked.x, picked.y, area ? picked.elites : undefined);
			if (sp) {
				// A grind keeps its mob's places the arrow picks, not the alternatives (other places it spawns, walked
				// by hand for a quest target): any of the mob will do, and a grind's spots cost memory (#1392).
				const kept = goal.grind !== undefined ? sp.spots.filter((s) => !s.alt) : sp.spots;
				goal.spots = kept.length ? kept : sp.spots;
				if (sp.spread && area) goal.spread = true;
				if (sp.at) {
					goal.x = sp.at.x;
					goal.y = sp.at.y;
				}
			}
			// An authored `npc` already names the one creature to target.
			if (v === 'collect' && goal.npc === undefined) {
				setIf(goal, 'fromNpcs', sourceNpcs(data, c, picked.sources));
				// A `loop` step's goals take its gotos as their spots, and the droppers there as their targets
				// (applyLoop, loopNpcs).
				if (ctx.loop) hidden(goal, '_drops', { likely: picked.sources || [c], all: candidates });
				else spotNpcs(data, goal, area ? picked.sources || [c] : [c], picked.map, picked.f);
			}
		} else if (g.explicitCoords && goal.x !== undefined) {
			// Hand-placed: the sources known to give the item (a drop chance, or a
			// gathering node; not loot of unknown odds). A mob or object spawns
			// around a farming point (SPREAD_YARDS); one NPC more than
			// SPAWN_CHECK_YARDS away has moved (the lint's own threshold).
			// Gathering nodes respawn over the zone's whole pool, so a route's
			// point anywhere in it lists every node place.
			// No source with known odds (the data's droppers without a chance):
			// the droppers that spawn at the author's point, with every place
			// they spawn; not the other droppers, whose places the author chose
			// against (the Savannah Lion Hide's Matriarchs by Ratchet, #273).
			// With known odds (the release data) the point's own spot stays as it
			// was, and the alternatives are still only the other places of the
			// droppers at the point.
			const unknownOdds = area && candidates.length > 0 && candidates.every((s) => s.chance === 0);
			const known = area ? candidates.filter((s) => s.chance === undefined || s.chance > 0 || unknownOdds || gatherNode(data, s)) : [c];
			const all = known.map((cand) => ({ cand, spawns: data.spawns(cand.kind, cand.id) }));
			let sources = onMap(data, all, goal.map, dropSides, passRares, dropLevel).on.map((o) => o.cand);
			let altSources = sources;
			if (area) {
				const atPin = new Set(pointSources(data, sources, goal.map, goal.f, goal.x, goal.y, SPREAD_YARDS));
				const pinned = sources.filter((s) => gatherNode(data, s) || atPin.has(s));
				if (unknownOdds) sources = altSources = pinned;
				else if (atPin.size && pinned.length < sources.length) altSources = pinned;
			}
			const near = !area ? SPAWN_CHECK_YARDS : sources.length && sources.every((s) => gatherNode(data, s)) ? Infinity : SPREAD_YARDS;
			setIf(goal, 'spots', handSpots(data, sources, goal.map, goal.f, goal.x, goal.y, near, altSources));
			if (v === 'collect' && goal.npc === undefined) {
				const own = pointSources(data, sources, goal.map, goal.f, goal.x, goal.y, near);
				setIf(goal, 'fromNpcs', sourceNpcs(data, own[0], own));
				spotNpcs(data, goal, sources, goal.map, goal.f, own);
			}
		}
	}
	if (g.r !== undefined) goal.r = g.r;
	if (g.points) goal.points = g.points;
	// `upto <N>`: part of a quest objective's count. Without the objective's line there is nothing
	// to count; at the whole of its count the goal is the objective itself.
	if (g.upto !== undefined) {
		const line = goal.oi !== undefined ? data.questObjectives(goal.quest)[goal.oi - 1] : null;
		if (goal.quest === undefined || goal.oi === undefined) err(ln, '`upto` counts part of a quest objective: the goal needs `quest <id>.<objective>`');
		else {
			goal.upto = g.upto;
			if (line && line.count !== null && g.upto >= line.count) warn(ln, `\`upto ${g.upto}\` is the whole of quest ${goal.quest}.${goal.oi} (x${line.count}): the goal is done with the objective, as without it`, 'drop `upto`, or give the part of the count this step is for');
		}
	}
	if (g.optional) goal.optional = true;
	if (g.either) goal.either = true;
	// `use <lure> optional lure`: a fishing lure for the step's waters (the engine shows the row only at one of them
	// while the pole wears no lure); it never holds its step.
	if (g.lure) {
		if (!g.optional) err(ln, '`lure` is a row the player may take or leave: the goal needs `optional`', 'write `use <lure> optional lure`');
		goal.lure = true;
	}
	// `turnin ... direct`: handed in from the giver's window with no accept;
	// carry its minimum level and quest level for eligibility and grey-quest skipping.
	if (g.direct) {
		goal.direct = true;
		const q = goal.quest !== undefined ? data.quest(goal.quest) : null;
		if (q && Number(q.minLevel) > 0) goal.minLevel = Number(q.minLevel);
		if (q && Number(q.level) > 0) goal.qlvl = Number(q.level);
		// What its giver waits on, as for an accept: the engine lets the goal go when the guide's accept of
		// that quest is skipped or never taken (Stranglethorn Fever 349 wants Fin Fizracket's 348 in the log).
		const gate = acceptGate(q, goal.quest, data);
		setIf(goal, 'pre', gate.pre);
		setIf(goal, 'preAll', gate.preAll);
		setIf(goal, 'parent', gate.parent);
	}
	// A kill's or use's credited creatures (#1614).
	if ((v === 'kill' || v === 'use') && goal.fromNpcs === undefined) setIf(goal, 'fromNpcs', creditNpcs(data, goal));
	// Group content (group.js): the author's `group [N]`, else derived.
	setIf(goal, 'group', groupOf(goal, g.group, ctx.sides, data));
	// An escort quest's accept and objectives (escort.js).
	setIf(goal, 'escort', escortOf(goal, data));
	setIf(goal, 'only', onlyOf(g.only));
	setIf(goal, 'note', g.note);
	// The height of the NPC or object the goal's point stands for, and of each
	// of its spawn spots (heights.js).
	setIf(goal, 'z', goalHeight(data, goal));
	for (const s of goal.spots || []) setIf(s, 'z', spotHeight(data, goal, s));
	// The area its place name stands for, and a getfp's or fly's taxi node
	// (places.js), for the factions its races can be (a Tauren-only step: Horde).
	setIf(goal, 'area', goalArea(data, goal));
	setIf(goal, 'node', goalNode(data, goal, smartSides(ctx.sides, applicable(ctx.layers || []))));

	// An authored search will place its targets after all its gotos are resolved. A lure row has no place: it shows at the step's waters.
	if ((v === 'kill' || v === 'collect' || v === 'interact' || v === 'use') && goal.x === undefined && !goal.candidates && !g.nearest && !g.anywhere && !g.lure && !(ctx.loop && loopTarget(goal)) && !(ctx.areas && v === 'collect')) {
		warn(ln, `\`${v}\` has no coordinates (no known spawns; add @x,y)`, 'add @x,y where the player finds the target (the map coordinates the game shows), so the arrow can lead there');
	}
	if (goal.grind !== undefined && goal.x === undefined) warn(ln, `\`grind ${goal.grind}\` has no known spawns here: the arrow keeps the step's goto`);
	return goal;
}

// Warn when explicit coordinates are far from every known spawn (the capped-out
// ones too). Only spawns recorded in the same map frame (`frame`: "e" | "l")
// are comparable.
function checkNear(data, kinds, map, x, y, frame, ln, warn) {
	let any = false;
	let onMap = false;
	let otherFrame = false;
	for (const k of kinds) {
		for (const s of data.spawns(k.kind, k.id)) {
			any = true;
			if (s.map !== map) continue;
			if ((s.f === 'l' ? 'l' : 'e') !== frame) {
				otherFrame = true;
				continue;
			}
			onMap = true;
			if (!data.mapSize(map)) return; // cannot measure yards on this map
			for (const p of [...s.pts, ...s.more]) if (distance(data, map, p[0], p[1], x, y) <= SPAWN_CHECK_YARDS) return;
		}
	}
	if (!any) return;
	if (!onMap && otherFrame) return; // known spawns on this map are in the other frame: not comparable
	const what = kinds.length === 1 ? `${kinds[0].kind} ${kinds[0].id}` : 'the target';
	const look = kinds.length === 1 ? `\`polestar find ${kinds[0].id} --kind ${kinds[0].kind}\`` : '`polestar find <id>`';
	const hint = `${look} prints a known spawn: check the coordinates against it, or keep them when the target stands elsewhere in Forever`;
	if (!onMap) warn(ln, `explicit coordinates ${x},${y}: ${what} has no known spawn on map ${map}`, hint);
	else warn(ln, `explicit coordinates ${x},${y} are more than ${SPAWN_CHECK_YARDS} yards from every known spawn of ${what}`, hint);
}

module.exports = { resolveGuide, pickSpawn, round2 };
