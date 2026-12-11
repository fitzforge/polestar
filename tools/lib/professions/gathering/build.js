'use strict';
// Builds the six generated profession guides (Mining, Herbalism, Skinning,
// Fishing, Cooking, First Aid) from their specs (specs.js) and the reference
// data:
//
//   node tools/polestar.js profession gathering build    # rewrite guides/forever/professions/<those>.guide
//   node tools/polestar.js profession gathering check    # exit 1 when a guide is out of date
//   ... build|check --only fishing,skinning               # those guides alone, as the whole build writes them
//
// Herbalism, Mining and Skinning: each skill range is one step whose skill goal
// carries several gathering areas (`area <zone> "<name>" …`, docs/GUIDE_FORMAT.md
// "Gathering areas"); the engine picks one where the player is (travel plus the
// time the rest takes there, never creatures 2+ levels above them while another
// area is not). The areas offered are the best few of every zone a faction may
// use (areas.js: subzones and stretches of open ground with the most nodes up
// per yard of a sweep at a safe level), for a character at the range's start
// and at its end, plus each race's own zone for the first ranges and the best
// of each continent. A range splits where a common herb first becomes pickable
// inside it (#2892). Trainers and the tool vendor are smart targets
// (`train <Profession> <Rank>`, `buy … nearest`): the engine picks the nearest
// one of the player's faction at runtime.

const fs = require('node:fs');
const path = require('node:path');
const { ZONES, RANKS, color, bandWeight } = require('./tables');
const { RACE_GROUPS, REGIONS, SIDE, maxZoneLevel, raceCondition } = require('./groups');
const N = require('./nodes');
const { areasIn, rankScore, skillLevel, sweepSeconds, markedSpawns, groundOf, quantile, DEFAULTS } = require('./areas');
const { pointLevels } = require('./loop');
const { OUT_DIR, GUIDE_HEADER, FACTIONS, fmt, money, zoneName, rankInfo } = require('./common');
const { byBanners } = require('../sections');

// ------------------------------------------------------------------ planning

function continentOf(ctx, map) {
	const f = ctx.data.eraFrame(map);
	return f ? f.c : (ctx.project.bounds(map) || {}).c;
}

// The zones a faction may farm a range in: those of its side whose creatures
// start low enough for the range's skill (maxZoneLevel).
function zonesFor(faction, band) {
	const side = SIDE[faction];
	const max = maxZoneLevel(band.from);
	return Object.entries(ZONES)
		.filter(([, z]) => z.side.includes(side) && z.min <= max)
		.map(([id]) => Number(id));
}

// Whether some point still gives skill-ups at the band's top skill. A zone
// whose nodes all turn grey inside the band cannot take a player to its end,
// however dense they are: Teldrassil's Amber (requirement 1, grey from 101)
// for Mining 65-125.
function coversTop(points, band) {
	return points.some((p) => {
		const c = color(band.to - 1, p.req);
		return c !== null && c !== 'grey';
	});
}

// prof.points, one array per zone and band (areas.js memoises areas per points array).
const pointCache = new WeakMap();
function pointsOf(ctx, prof, map, from, to) {
	if (!pointCache.has(prof)) pointCache.set(prof, new Map());
	const c = pointCache.get(prof);
	const key = `${map}|${from}|${to}`;
	if (!c.has(key) || c.get(key).ctx !== ctx) c.set(key, { ctx, points: prof.points(ctx, map, from, to) });
	return c.get(key).points;
}

// The points of a part [at, next) of a range: those its starting skill can gather and that are not grey
// for it, weighted for the part (#2892, #3355: an area never leads to nodes or beasts the skill cannot take
// yet). One array per points array and part, for areas.js's memo.
const partCache = new WeakMap();
function partPoints(points, at, next) {
	if (!partCache.has(points)) partCache.set(points, new Map());
	const c = partCache.get(points);
	const key = `${at}|${next}`;
	if (!c.has(key)) {
		const here = [];
		for (const p of points) {
			if (p.req > at) continue;
			const w = bandWeight(p.req, at, next) * (p.up === undefined ? 1 : p.up);
			if (w > 0) here.push({ ...p, w });
		}
		c.set(key, here);
	}
	return c.get(key);
}

// The seconds the band's nodes take to come back in a zone (their spawns' median, weighted by how many
// are up; nodes.js), or the beasts' (`prof.respawn`).
function respawnIn(prof, map, points) {
	if (prof.respawn) return prof.respawn;
	let s = 0;
	let n = 0;
	for (const p of points) {
		const r = N.respawnOf(map, p.name);
		if (r === null) continue;
		s += r * p.up;
		n += p.up;
	}
	return n > 0 ? s / n : 300;
}

// The zone's gathering areas for these points and `faction` (areas.js), best first, or []. `groundCap`: the level the
// ground inside an area may ask at most (the starting areas' cut), else the outline is trimmed.
function areasFor(ctx, prof, map, points, faction, maxLevel = 60, groundCap = Infinity) {
	return areasIn(ctx, prof, map, points, { faction, respawn: respawnIn(prof, map, points), maxLevel, groundCap });
}

// The zones that can take a player through the band from its first point, best first by their best area's
// worth for a character of `level` (areas.js rankScore): [{ zone, points, best, score }].
function rankIn(ctx, prof, band, zones, faction, level) {
	const ranked = [];
	const min = prof.minPoints || 6;
	for (const id of zones) {
		const points = pointsOf(ctx, prof, id, band.from, band.to);
		const start = partPoints(points, band.from, band.to);
		if (start.length < min || !coversTop(start, band)) continue;
		const list = areasFor(ctx, prof, id, start, faction);
		if (!list.length) continue;
		const best = list.reduce((a, b) => (rankScore(b, level) > rankScore(a, level) ? b : a));
		ranked.push({ zone: id, points, best, score: rankScore(best, level) });
	}
	return ranked.sort((a, b) => b.score - a.score || a.zone - b.zone);
}

// The zones a faction's areas for a band come from: the TOP best for a character at the band's start,
// at its end and past every zone's level (the densest: Winterspring's Thorium and Icecap; the
// engine skips an area above the player), each race's own zone for the start and next
// bands, and on a continent the faction lives on with none of those, its best zone when that is worth
// WORTH of the best area at least. [zone id]
const TOP = 2;
const WORTH = 0.25;
const MAX_LEVEL = 60;
const NEXT_LEVEL = 20;
function zonePicks(ctx, prof, band, faction) {
	const zones = band.zones ? band.zones[faction] || [] : zonesFor(faction, band);
	const keep = [];
	const add = (r) => r && !keep.includes(r.zone) && keep.push(r.zone);
	const low = rankIn(ctx, prof, band, zones, faction, skillLevel(band.from));
	// For a character at the band's end, the zones workable at its end skill (Mining 175-230: the
	// Hinterlands' Mithril, 17 nodes up at once, opens at 40 where Alterac keeps 5).
	const high = rankIn(ctx, prof, band, band.zones ? zones : zonesFor(faction, { from: band.to }), faction, skillLevel(band.to));
	const top = rankIn(ctx, prof, band, band.zones ? zones : zonesFor(faction, { from: 300 }), faction, MAX_LEVEL);
	for (const r of [...low.slice(0, TOP), ...high.slice(0, TOP), ...top.slice(0, TOP)]) add(r);
	if (band.scope === 'start' || band.scope === 'next') for (const g of RACE_GROUPS[faction]) add(low.find((r) => g[band.scope].includes(r.zone)));
	// The first bands also offer each race's next zone (the Barrens, Westfall, Silverpine) while the band starts at
	// a level characters are still there (NEXT_LEVEL): a character past the starting area gathers there, never in
	// the starting area's own small patch, and an orc picking herbs at 70 finds the Barrens beside Stonetalon.
	if (band.scope === 'start' || skillLevel(band.from) <= NEXT_LEVEL) for (const g of RACE_GROUPS[faction]) add(low.find((r) => g.next.includes(r.zone)));
	for (const g of REGIONS[faction]) {
		if (keep.some((z) => continentOf(ctx, z) === g.c)) continue;
		add(low.find((r) => continentOf(ctx, r.zone) === g.c && r.score >= WORTH * low[0].score));
	}
	// A spec band's `also` ({ Alliance: [map id], Horde: [map id] }): zones its areas come from besides the picks,
	// for the paired guides and the crafting guides' Get steps too (a route's `zones` reach the gathering guide only).
	for (const z of (band.also || {})[faction] || []) if (!keep.includes(z)) keep.push(z);
	if (!keep.length) throw new Error(`${prof.skill} ${band.from}-${band.to}: no zone workable from ${band.from} for the ${faction}`);
	return keep;
}

// Trainer recipes worth learning (`prof.trainerRecipes`: the smelts of
// Mining): bought from a trainer (Smelt Copper comes with the skill) and
// giving points once learned. `recipesAt`: learnable since the last band start
// and still giving points past `from`; `recipesWithin`: first learnable inside
// the band, which splits it there (Smelt Silver at 75 in 65-125).
function trainerRecipes(ctx, prof) {
	if (!prof.trainerRecipes) return [];
	const p = ctx.data.professionNamed(prof.skill);
	return ((p && p.recipes) || []).filter((r) => r.source === 'trainer' && r.cost > 0 && prof.trainerRecipes(r)).sort((a, b) => a.learnedAt - b.learnedAt || a.spell - b.spell);
}

function recipesAt(ctx, prof, from, prevFrom) {
	return trainerRecipes(ctx, prof).filter((r) => r.learnedAt <= from && r.learnedAt > prevFrom && r.grey > from);
}

function recipesWithin(ctx, prof, from, to) {
	return trainerRecipes(ctx, prof).filter((r) => r.learnedAt > from && r.learnedAt < to && r.grey > r.learnedAt);
}

// Whether a trainer recipe is worth a trip of its own in a band: some reagent
// is no gathered material, or one the band's zones hold more than a
// twentieth of their nodes of (Smelt Gold where Gold Veins are one node in
// fifty is not).
function worthTrip(ctx, prof, recipe, zonePoints) {
	const P = ctx.data.professionNamed(prof.skill) || {};
	return recipe.reagents.some((g) => {
		const m = (P.materials || {})[g.item];
		const ids = m && m.gather ? Object.values(m.gather).flat() : [];
		if (!ids.length) return true;
		const kinds = new Set(ids.map((id) => (ctx.data.objects[id] || {}).name).filter(Boolean));
		return zonePoints.some((points) => {
			const up = (p) => (p.up === undefined ? 1 : p.up);
			const total = points.reduce((s, p) => s + up(p), 0);
			const mine = points.filter((p) => kinds.has(p.name)).reduce((s, p) => s + up(p), 0);
			return total > 0 && mine >= total / 20;
		});
	});
}

// The kinds under a twentieth of the nodes listed (nodeSummary's `rare`:
// Mulgore's Stunted Silverleaf, a Forever node a few spots carry). They
// count where they grow, but open no part of a range of their own and are
// left out of a step's title. None for a profession whose rare kinds may
// lead (skinning's beasts: `rareLeads`).
function rareKinds(prof, points) {
	if (prof.rareLeads) return new Set();
	const up = (p) => (p.up === undefined ? 1 : p.up);
	const byKind = new Map();
	for (const p of points) byKind.set(p.name, (byKind.get(p.name) || 0) + up(p));
	const total = [...byKind.values()].reduce((a, b) => a + b, 0);
	return new Set([...byKind].filter(([, n]) => n < total / 20).map(([k]) => k));
}

// A common kind first gathered inside [from, to) splits the range there
// (#2892): each part's areas take only points its starting skill can gather
// and that are not grey for it (partPoints). Rare kinds add no split.
// Skinning keeps its bands: its beasts' levels follow the bands already.
// -> [{ from, to }]
function startParts(prof, points, from, to) {
	if (prof.rareLeads) return [{ from, to }];
	const rare = rareKinds(prof, points);
	const cuts = [...new Set(points.filter((p) => !rare.has(p.name) && p.req > from && p.req < to).map((p) => p.req))].sort((a, b) => a - b);
	const parts = [];
	let at = from;
	for (const next of [...cuts, to]) {
		parts.push({ from: at, to: next });
		at = next;
	}
	return parts;
}

// The areas of one part of a range for both factions: per faction and zone its best ZONE_AREAS (and its
// lowest-level one, so a character new to the zone has one there), the same area for both factions once with
// no faction of its own. Best first for a character at the part's start. A range's first band (scope 'start')
// adds each starting area's own areas (`starter`): STARTER_AREAS a character of level 1 to STARTER_LEVEL may roam
// (starterPool), so a new character always has one at their level. Any area in a starting zone that
// asks no more than STARTER_LEVEL is a starter area too: the engine offers starter areas to low levels only (a
// level 26 in Durotar was sent to the Valley of Trials). -> [{ zone, area, factions, starter? }]
const STARTER_LEVEL = 5;
const ZONE_AREAS = 3;
const STARTER_AREAS = 3;
const START_MAPS = new Set(Object.values(RACE_GROUPS).flatMap((gs) => gs.map((x) => x.start[0])));
// Whether an area may be offered: one a starting area's own would be (a starting zone's, of STARTER_LEVEL or less)
// only when all the ground inside its outline is safe at STARTER_LEVEL (areas.js groundTop), not most of it: a new
// character walks all of it (Mulgore's two Thunder Bluff veins, an outline over the ground west of the mesa).
function starterSafe(zone, a) {
	return !(START_MAPS.has(zone) && a.level <= STARTER_LEVEL) || a.groundTop <= STARTER_LEVEL;
}
// `all`: every area of the picked zones (the part's pool, for the get steps of one material: the Barrens' tin areas
// beside the copper ones the skill ranks first), not each zone's best few.
function partAreas(ctx, prof, picks, part, all = false) {
	const level = skillLevel(part.from);
	const out = [];
	// One line for both factions only when the two sides' areas hold the same nodes: each side's is cut round its own
	// hazards, so one of a name, level and size may still lie by the other side's town.
	const nodes = (a) => a.on.map((p) => `${p.pt.c}|${p.pt.wx}|${p.pt.wy}|${p.name}`).sort().join(';');
	const add = (zone, a, faction, own) => {
		const starter = own || (START_MAPS.has(zone) && a.level <= STARTER_LEVEL);
		const same = out.find((l) => l.zone === zone && l.area.name === a.name && l.area.near === a.near && l.area.level === a.level && Math.abs(l.area.up - a.up) < 0.05 && (l.area === a || nodes(l.area) === nodes(a)));
		if (same) {
			if (!same.factions.includes(faction)) same.factions.push(faction);
			if (starter) same.starter = true;
		} else out.push({ zone, area: a, factions: [faction], ...(starter ? { starter: true } : {}) });
	};
	for (const faction of FACTIONS) {
		for (const zone of picks[faction]) {
			const pts = partPoints(pointsOf(ctx, prof, zone, part.band.from, part.band.to), part.from, part.to);
			if (pts.length < 2) continue;
			// In a starting zone of a first band starterAreas adds the areas of level STARTER_LEVEL or less: the zone's
			// own slots go to the rest (Durotar's Razormane Grounds, Skull Rock, Sen'jin beside the Valley of Trials).
			// An area whose nodes or beasts give no skill in the part (Darkshore's level 10 beasts past Skinning 75)
			// is none for it: its line would read `gain 0.0`.
			const list = areasFor(ctx, prof, zone, pts, faction).filter((a) => a.gain >= 0.05 && starterSafe(zone, a));
			const rest = part.band.scope === 'start' && START_MAPS.has(zone) ? list.filter((a) => a.level > STARTER_LEVEL) : list;
			const starter = (a) => START_MAPS.has(zone) && a.level <= STARTER_LEVEL;
			for (const a of all ? list : zoneAreas(rest.length ? rest : list, partLevels(prof, part), !!prof.spanLevels, starter)) add(zone, a, faction, false);
		}
	}
	for (const s of starterAreas(ctx, prof, part)) add(s.zone, s.area, s.faction, true);
	if (!out.length) throw new Error(`${prof.skill} ${part.from}-${part.to}: no area`);
	return out.sort((a, b) => rankScore(b.area, level) - rankScore(a.area, level) || a.zone - b.zone || a.area.name.localeCompare(b.area.name));
}

// A zone's areas a step offers: first its lowest-level usable one (not a starting area's own, which the engine offers
// new characters only), so every level the step covers has a place in the zone (Mulgore's Palemane Rock at 7 for a
// character of 8 in Skinning 50-75, beside Red Cloud Mesa's starter tiers), unless that asks more than LOW_SPAN levels
// under the part's (the Barrens' Merchant Coast, level 10, is no place for Herbalism 170); then, as before, the best
// ZONE_AREAS by rankScore for a character at each of `levels`. With `tiers` (a profession's `spanLevels`) every
// tier of a chosen area comes too (the same place cut at a lower level: the engine offers the largest one safe for the
// character, so a character below the larger's level gets the lower one). `starter(area)`: whether the area is a
// starting area's own.
const LOW_SPAN = 10;
function zoneAreas(list, levels, tiers = false, starter = () => false) {
	const best = [];
	const lv = [].concat(levels);
	const low = list.filter((a) => !starter(a)).reduce((a, b) => (!a || b.level < a.level || (b.level === a.level && b.score > a.score) ? b : a), null);
	if (low && low.level >= Math.min(...lv) - LOW_SPAN) best.push(low);
	for (const level of lv) {
		for (const a of list
			.slice()
			.sort((x, y) => rankScore(y, level) - rankScore(x, level))
			.slice(0, ZONE_AREAS)) {
			if (!best.includes(a)) best.push(a);
		}
	}
	if (tiers) for (const a of list) if (!best.includes(a) && best.some((b) => b.name === a.name && b.near === a.near)) best.push(a);
	return best;
}

// The levels a part of a range is planned for: its start, or with `prof.spanLevels` also its middle and end. One level
// only keeps the areas that rank best for the start level and pushes a zone's larger areas a few levels up (Mulgore's
// Thunderhorn at 8 behind Red Cloud Mesa's two tiers and Palemane Rock) out of the guide for the characters who need
// them.
function partLevels(prof, part) {
	const a = skillLevel(part.from);
	if (!prof.spanLevels) return [a];
	const b = skillLevel(part.to);
	return [...new Set([a, Math.round((a + b) / 2), b])];
}

// A starting area's own pool, STARTER_AREAS of its areas safe by STARTER_LEVEL: the safest first (the lowest level,
// the most nodes up there), then another place safe within STARTER_NEXT levels of it (a character of 2 whose valley is
// mined out has a next), then the most nodes up, one per place while other places are left (Tirisfal's Whispering
// Forest, 13 nodes at level 4, beside Deathknell).
const STARTER_NEXT = 2;
function starterPool(list) {
	if (!list.length) return [];
	const byUp = list.slice().sort((a, b) => b.up - a.up || a.level - b.level || a.name.localeCompare(b.name));
	const safest = byUp.reduce((a, b) => (b.level < a.level ? b : a));
	const out = [safest];
	const same = (a, b) => a.name === b.name && a.near === b.near;
	const near = byUp.find((a) => !same(a, safest) && a.level <= safest.level + STARTER_NEXT);
	if (near) out.push(near);
	for (const a of byUp) if (out.length < STARTER_AREAS && !out.includes(a) && !out.some((b) => same(a, b))) out.push(a);
	for (const a of byUp) if (out.length < STARTER_AREAS && !out.includes(a)) out.push(a);
	return out;
}

// Each starting area's own areas for a part of a range's first band (partAreas): [{ zone, faction, area }],
// and in `gaps` the areas of each faction with none (no nodes of the part there, or none safe by level 5). The pool
// draws on the areas cut for STARTER_LEVEL and on the zone's own areas that ask no more (a level 4 area cut from
// ground that opens wider at higher levels: Whispering Forest's 13 nodes).
function starterAreas(ctx, prof, part, gaps = null) {
	if (part.band.scope !== 'start') return [];
	const out = [];
	for (const faction of FACTIONS) {
		for (const g of RACE_GROUPS[faction]) {
			const zone = g.start[0];
			const pts = partPoints(pointsOf(ctx, prof, zone, part.band.from, part.band.to), part.from, part.to);
			const low = pts.length >= 2 ? [...areasFor(ctx, prof, zone, pts, faction, STARTER_LEVEL, STARTER_LEVEL), ...areasFor(ctx, prof, zone, pts, faction).filter((a) => a.level <= STARTER_LEVEL)] : [];
			const list = starterPool(low.filter((a) => a.gain >= 0.05 && starterSafe(zone, a)));
			for (const area of list) out.push({ zone, faction, area, key: g.key });
			if (!list.length && gaps) gaps.push({ key: g.key, zone, faction, points: pts.length });
		}
	}
	return out;
}

// Plan: a list of { kind: 'learn'|'train'|'recipes'|'band', ... } entries in guide order.
// A trainer recipe is learned on a rank visit, or on a visit of its own at a
// band start when its reagent is common there; else it is named in the
// band's tip (`soon`).
const planCache = new WeakMap();
function plan(ctx, prof) {
	let byProf = planCache.get(ctx);
	if (!byProf) {
		byProf = new Map();
		planCache.set(ctx, byProf);
	}
	if (byProf.has(prof)) return byProf.get(prof);
	const out = [{ kind: 'learn' }];
	let prevFrom = 0;
	for (const band of prof.bands) {
		const splits = RANKS.filter((r) => r.learnAt > band.from && r.learnAt < band.to);
		const rankAtStart = RANKS.find((r) => r.learnAt === band.from && r.learnAt > 0);
		const atStart = recipesAt(ctx, prof, band.from, prevFrom);
		const within = recipesWithin(ctx, prof, band.from, band.to);
		prevFrom = band.from;
		const picks = Object.fromEntries(FACTIONS.map((f) => [f, zonePicks(ctx, prof, band, f)]));
		const zones = [...new Set(FACTIONS.flatMap((f) => picks[f]))];
		const zonePts = zones.map((z) => pointsOf(ctx, prof, z, band.from, band.to));
		const recipes = rankAtStart ? atStart : atStart.filter((r) => worthTrip(ctx, prof, r, zonePts));
		const skipped = atStart.filter((r) => !recipes.includes(r));
		// A rank or recipes trained at the band's start open the band: under its banner (and section),
		// so a player whose skill is in the band but lacks the rank is held at its trainer there.
		if (rankAtStart) out.push({ kind: 'train', rank: rankAtStart, recipes, band });
		else if (recipes.length) out.push({ kind: 'recipes', recipes, at: band.from, band });
		let from = band.from;
		for (const stop of [...splits.map((r) => r.learnAt), band.to]) {
			const soon = [...(from === band.from ? skipped : []), ...within.filter((r) => r.learnedAt > from && r.learnedAt < stop)];
			for (const p of startParts(prof, zonePts.flat(), from, stop)) {
				const areas = partAreas(ctx, prof, picks, { ...p, band });
				const pool = partAreas(ctx, prof, picks, { ...p, band }, true);
				out.push({ kind: 'band', from: p.from, to: p.to, band, areas, pool, cont: p.from !== from, soon: p.from === from ? soon : [] });
			}
			const rank = splits.find((r) => r.learnAt === stop);
			if (rank) out.push({ kind: 'train', rank, recipes: within.filter((r) => r.learnedAt === stop) });
			from = stop;
		}
	}
	byProf.set(prof, out);
	return out;
}

// "Smelt Bronze (2s; orange to 90, grey at 115)".
function recipeLine(r) {
	const col = r.yellow > r.learnedAt ? `orange to ${r.yellow}, ` : '';
	return `${r.name} (${money(r.cost)}; ${col}grey at ${r.grey})`;
}

// Node kinds in a band's areas, lowest requirement first, each with its color at the
// band start (or at its own requirement when that is higher: `later`), the
// nodes of it up at a time (`up`; one per point when unpooled), its expected
// skill-ups per sweep over [from, to) (`gain`) and `rare` when it is under a
// twentieth of the nodes listed.
function nodeSummary(prof, points, from, to = from + 1) {
	const seen = new Map();
	for (const p of points) {
		const k = p.name;
		if (!seen.has(k)) seen.set(k, { name: k, req: p.req, level: p.level, n: 0, up: 0, gain: 0 });
		const s = seen.get(k);
		const up = p.up === undefined ? 1 : p.up;
		s.n++;
		s.up += up;
		s.gain += up * bandWeight(p.req, from, to);
	}
	const list = [...seen.values()];
	const total = list.reduce((a, s) => a + s.up, 0);
	return list
		.sort((a, b) => a.req - b.req || a.name.localeCompare(b.name))
		.map((s) => ({ ...s, color: color(Math.max(from, s.req), s.req), later: s.req > from, rare: s.up < total / 20 }));
}

// About how many nodes a band takes: the skill points over the mean chance of
// a point per node (color weights) across what the areas hold, to the nearest 10.
function nodesNeeded(nodes, from, to) {
	const up = nodes.reduce((a, s) => a + s.up, 0);
	const gain = nodes.reduce((a, s) => a + s.gain, 0);
	if (!(gain > 0)) return null;
	return Math.max(10, Math.round(((to - from) * up) / gain / 10) * 10);
}

// Who may take an area: its sides, and on Zephras Isle (the Skyborne's starting island, nobody else's) the
// Skyborne only. -> the `only` condition, or null for anyone.
function areaOnly(zone, factions) {
	if (zone === SKYBORNE_ISLE) return raceCondition(['Skyborne'], factions);
	return factions.length === 1 ? factions[0] : null;
}
const SKYBORNE_ISLE = 2521;

// A band's area (partAreas: { zone, area, factions, starter }) as the plain record areaLine writes, with
// `per`: 'gain' (skill points a sweep) or 'yield' and its `value`. `want`: what the step gathers there, for the
// area's `nodes` (the node kinds its markers show): { kinds } (the kinds a skill step's row names) or { item } (the
// item a get collects: the kinds whose node gives a quarter of one or more); neither: the kinds giving the area's
// `items`. Its `lvl` is at least what its markers ask (markedLevel), and it stays a starting area's own (`starter`)
// only while that is STARTER_LEVEL or less; null when one of them is by an elite or the other faction's town, or none
// lies inside it: no line for it.
const NODE_SHARE = 0.25;
function areaRecord(ctx, prof, l, per = 'gain', value = l.area.gain, want = {}) {
	const a = l.area;
	// What its nodes give, most first: the items at least a fifth of a sweep's yield, at most two (the arrow's line
	// names them: "Roam Red Cloud Mesa for Copper Ore").
	const sweep = ctx && !prof.skins ? bandYield(ctx, prof, a.on, a.up) : [];
	const total = sweep.reduce((s, x) => s + x.count, 0);
	const items = sweep.filter((x) => x.count >= total / 5).slice(0, 2).map((x) => x.item);
	const rec = {
		map: l.zone,
		name: a.name,
		near: a.near,
		lvl: a.level,
		count: a.up,
		lap: Math.round(sweepSeconds(prof, a)),
		per,
		value,
		levels: a.levels || null,
		items: items.length ? items : null,
		only: areaOnly(l.zone, l.factions),
		live: a.live,
		starter: !!l.starter,
		respawn: Math.round(a.respawn),
		nodes: prof.skins ? null : areaKinds(a.on, want.kinds || null, want.item ? [want.item] : items),
		beasts: prof.skins ? areaBeasts(a.on) : null,
		poly: a.poly,
	};
	const lvl = markedLevel(ctx, prof, l, rec);
	if (lvl === null) return null;
	rec.lvl = lvl;
	rec.starter = rec.starter && lvl <= STARTER_LEVEL;
	return rec;
}

// A step's area records with one line per area the compiler tells apart (zone, name, near, level and `only`): two cuts
// of one place whose markers ask the same level are one line, the one with the most nodes up; first-come order.
function distinctRecords(recs) {
	const key = (r) => `${r.map}|${r.name}|${r.near ? 1 : 0}|${r.lvl}|${r.only || ''}`;
	const by = new Map();
	for (const r of recs) if (r && (!by.has(key(r)) || r.count > by.get(key(r)).count)) by.set(key(r), r);
	return recs.filter((r) => r && by.get(key(r)) === r);
}

// An area as its markers show it (0.4.4): every spawn of the node kinds (`nodes`) or beasts (`beasts`) its line names
// inside its outline as written is one the player meets there, not only the nodes the outline was drawn round. The
// level LEVEL_SHARE of them ask for each side it is for (areas.js quantile), at least its own; null when one is by an
// elite or the other faction's town, or another zone's ground lies inside the outline as written (areas.js trims the
// outline for those it sees: this catches the rest, rounding to a tenth of a percent included), or none lies inside.
const levelCache = new WeakMap();
function markedLevel(ctx, prof, l, rec) {
	const names = rec.beasts ? [...new Set(l.area.on.filter((p) => p.id).map((p) => p.name))] : rec.nodes || [];
	const key = `${names.join(',')}|${l.factions.join(',')}|${rec.lvl}`;
	if (!levelCache.has(l.area)) levelCache.set(l.area, new Map());
	const memo = levelCache.get(l.area);
	if (memo.has(key)) return memo.get(key);
	const poly = rec.poly.map((q) => ({ x: Number(fmt(q.x)), y: Number(fmt(q.y)) }));
	const inside = (x, y) => {
		let inn = false;
		for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
			const p = poly[i];
			const q = poly[j];
			if (p.y > y !== q.y > y && x < ((q.x - p.x) * (y - p.y)) / (q.y - p.y) + p.x) inn = !inn;
		}
		return inn;
	};
	const spawns = markedSpawns(ctx, rec.map);
	const pts = [];
	for (const k of names) for (const s of spawns.get(k) || []) if (inside(s.x, s.y)) pts.push({ pt: s.pt });
	let level = pts.length ? rec.lvl : null;
	if (level !== null) {
		const world = poly.map((q) => ctx.project.point(rec.map, q.x, q.y, rec.live ? 'l' : 'e'));
		if (groundOf(ctx, rec.map, world, l.factions[0]).foreign.length) level = null;
	}
	const share = (prof.areaTuning && prof.areaTuning.levelShare) || DEFAULTS.levelShare;
	for (const side of level === null ? [] : l.factions) {
		const lv = pointLevels(ctx, rec.map, pts, side);
		if (lv.includes(null)) {
			level = null;
			break;
		}
		level = Math.max(level, quantile(lv, lv.map(() => 1), share));
	}
	memo.set(key, level);
	return level;
}

// The node kinds of an area's points `on` that the step gathers: those of `kinds`, else those whose node gives one
// of `items` (players' gathers, NODE_SHARE of a node or more). Sorted by name; null for none.
function areaKinds(on, kinds, items) {
	const yields = N.load().yields;
	const want = kinds ? new Set(kinds) : null;
	const out = new Set();
	for (const p of on) {
		if (out.has(p.name)) continue;
		const y = yields[p.name];
		if (want ? want.has(p.name) : y && items.some((i) => (y.items[i] || 0) >= NODE_SHARE)) out.add(p.name);
	}
	return out.size ? [...out].sort() : null;
}

// A skinning area's creatures: [{ npc (the lowest id of a name), count (its spawn points there) }], most first, then
// by id; null for none.
function areaBeasts(on) {
	const by = new Map();
	for (const p of on) {
		if (!p.id) continue;
		const e = by.get(p.name) || { npc: p.id, count: 0 };
		e.npc = Math.min(e.npc, p.id);
		e.count++;
		by.set(p.name, e);
	}
	const out = [...by.values()].sort((a, b) => b.count - a.count || a.npc - b.npc);
	return out.length ? out : null;
}

// One gathering area line: `area <zone> "<name>" [near] lvl <the least character level safe in it> count <nodes
// (beasts) up at once> lap <seconds a sweep of its nodes takes> gain|yield <per sweep> [levels <min>-<max>]
// [only <conditions>] [live] [starter] respawn <seconds> [skill <rank>] [nodes "<kind>,<kind>"] [beasts <npc>:<n>,…]
// at <x,y> …` (docs/GUIDE_FORMAT.md, "Gathering areas"): `near` for open ground named after the subzone nearest it,
// `levels` the beasts' levels (Skinning), `starter` for a starting area's own, `skill` the rank it asks (a water's),
// `nodes` the node kinds the step gathers there (their spawn markers), `beasts` the creatures it skins there, `at` its
// outline.
function areaLine(ctx, rec) {
	const pt = (p) => `${fmt(p.x)},${fmt(p.y)}`;
	const words = [`  area ${zoneName(ctx, rec.map)}`, `"${rec.name}"`];
	if (rec.near) words.push('near');
	words.push(`lvl ${rec.lvl}`, `count ${Math.max(1, Math.round(rec.count))}`, `lap ${rec.lap}`, `${rec.per} ${fmt(rec.value)}`);
	if (rec.levels) words.push(`levels ${rec.levels[0]}-${rec.levels[1]}`);
	if (rec.items) words.push(`items ${rec.items.join(',')}`);
	if (rec.only) words.push(`only ${rec.only}`);
	if (rec.live) words.push('live');
	if (rec.starter) words.push('starter');
	if (rec.respawn) words.push(`respawn ${rec.respawn}`);
	if (rec.skill) words.push(`skill ${rec.skill}`);
	if (rec.nodes) words.push(`nodes "${rec.nodes.join(',')}"`);
	if (rec.beasts) words.push(`beasts ${rec.beasts.map((b) => `${b.npc}:${b.count}`).join(',')}`);
	words.push('at', ...rec.poly.map(pt));
	return words.join(' ');
}

function render(ctx, prof) {
	const entries = plan(ctx, prof);
	const L = [];
	L.push(GUIDE_HEADER, `guide forever/professions/${prof.file}`);
	L.push(`title ${prof.title}`);
	L.push('category Professions');
	L.push('coords era');
	L.push(`levels ${prof.levels}`);
	L.push(`zone ${prof.headerZone}`);
	L.push('');
	for (const c of prof.header) L.push(c ? `# ${c}` : '#');
	let lastBand = null;
	const banner = (band) => {
		const key = `${band.from}-${band.to}`;
		if (lastBand === key) return;
		L.push('');
		L.push(`# ---------------------------------------------------------------- ${prof.skill} ${key}`);
		lastBand = key;
	};
	for (const e of entries) {
		if (e.kind === 'learn') {
			const ap = rankInfo(ctx, prof.skill, 'Apprentice');
			L.push('', '# ---------------------------------------------------------------- Apprentice', '');
			L.push(`step Learn ${prof.skill}`);
			L.push(`  tip Any ${prof.skill} trainer of your faction teaches Apprentice ${prof.skill} at any level${ap && ap.cost ? ` (${money(ap.cost)})` : ''}, and so does the Junior ${prof.skill} Trainer in each starting area; the arrow picks the nearest.${prof.tool ? ` Buy a ${prof.tool.name} from a trade goods or general vendor: ${prof.tool.why}` : ''}${prof.learnTip ? ` ${prof.learnTip}` : ''}`);
			L.push(`  train ${prof.skill} Apprentice`);
			if (prof.tool) L.push(`  buy ${prof.tool.item} x1 nearest`);
		} else if (e.kind === 'train') {
			if (e.band) banner(e.band);
			const info = rankInfo(ctx, prof.skill, e.rank.name) || {};
			const camp = e.rank.name === 'Journeyman' && prof.camp ? ctx.data.recipe(prof.camp) : null;
			const learnt = [...e.recipes, ...(camp ? [camp.recipe] : [])];
			L.push('');
			L.push(`step ${e.rank.name} ${prof.skill}`);
			let tip = `${e.rank.name} ${prof.skill} raises the cap to ${e.rank.max}; it needs skill ${e.rank.learnAt} and no character level${info.cost ? `, and costs ${money(info.cost)}` : ''}: train it as soon as you reach ${e.rank.learnAt}. The arrow picks the nearest ${prof.skill} trainer of your faction.`;
			if (e.recipes.length) tip += ` Learn ${e.recipes.map(recipeLine).join(' and ')} on the same visit: ${prof.recipesWhy}`;
			if (camp) tip += ` ${prof.campTip(camp.recipe)}`;
			L.push(`  tip ${tip}`);
			L.push(`  train ${prof.skill} ${e.rank.name}`);
			for (const r of learnt) L.push(`  learn ${r.spell}`);
		} else if (e.kind === 'recipes') {
			if (e.band) banner(e.band);
			L.push('');
			L.push(`step ${e.recipes.map((r) => r.name).join(' & ')}`);
			L.push(`  tip At ${e.at} a ${prof.skill} trainer teaches ${e.recipes.map(recipeLine).join(' and ')}: ${prof.recipesWhy}`);
			for (const r of e.recipes) L.push(`  learn ${r.spell}`);
		} else {
			banner(e.band);
			const on = e.areas.flatMap((l) => l.area.on);
			const nodes = nodeSummary(prof, on, e.from, e.to);
			L.push('');
			L.push(`step ${prof.bandTitle(nodes, e)} (${e.from}-${e.to})`);
			let tip = `${prof.bandTip(nodes, e, ctx)} ${PICK_TIP}`;
			const need = prof.countNodes ? nodesNeeded(nodes, e.from, e.to) : null;
			if (need) {
				const got = bandYield(ctx, prof, on, need)
					.map((x) => ({ ...x, count: Math.round(x.count / 5) * 5 }))
					.filter((x) => x.count >= 5);
				tip += ` Expect about ${need} ${prof.countNodes} for these ${e.to - e.from} points${got.length ? `: about ${listItems(got)}` : ''}.`;
				tip += partnerLine(ctx, prof, got);
			}
			for (const r of e.soon || []) tip += ` ${recipeLine(r)} is taught from ${r.learnedAt}: learn it if you pass a ${prof.skill} trainer, it is not worth a trip of its own.`;
			L.push(`  tip ${tip}`);
			for (const rec of distinctRecords(e.areas.map((l) => areaRecord(ctx, prof, l)))) L.push(areaLine(ctx, rec));
			L.push(`  skill ${prof.skill} ${e.to}`);
		}
	}
	L.push('');
	for (const line of prof.footer || []) L.push(line);
	// Each band's range is a section (the guide window's heading; the guide starts at the player's skill).
	return `${byBanners(L.join('\n').replace(/\n+$/, ''), prof.skill)}\n`;
}

const PICK_TIP = 'The window lists the areas for your level, best first: the arrow leads to the one you pick and rests once you are in it. Each keeps to creatures no more than a level above you and away from the other faction\'s towns.';

// A crafting partner's needs per gathered item, from the crafting guides' Get it steps
// (guide.js draftGuide `materials`, every rank bracket); a bar counts as the ore it is smelted from
// (Mining's smelts). -> Map(partner -> Map(item -> count))
const needCache = new WeakMap();
function partnerNeeds(ctx, prof) {
	if (!needCache.has(ctx)) needCache.set(ctx, new Map());
	const cache = needCache.get(ctx);
	if (!cache.has(prof.file)) {
		const { draftGuide, draftData } = require('../guide');
		const data = draftData(ctx.data.dir);
		const smelts = ((ctx.data.professionNamed('Mining') || {}).recipes || []).filter((r) => r.source === 'trainer' && /^Smelt /.test(r.name));
		const out = new Map();
		const add = (map, item, n) => {
			const r = smelts.find((s) => s.item === item);
			if (!r) return map.set(item, (map.get(item) || 0) + n);
			for (const g of r.reagents) add(map, g.item, (n * g.count) / (r.itemCount || 1));
		};
		for (const partner of prof.partners || []) {
			const map = new Map();
			for (const b of draftGuide(partner, data).materials) for (const x of b.items) add(map, x.item, x.count);
			out.set(partner, map);
		}
		cache.set(prof.file, out);
	}
	return cache.get(prof.file);
}

// " For Alchemy: about 75 Mageroyal and 150 Briarthorn in all." for the items a band's areas give that
// a crafting partner needs (from 1 to 300).
function partnerLine(ctx, prof, got) {
	let out = '';
	for (const [partner, needs] of partnerNeeds(ctx, prof)) {
		const used = got.filter((x) => needs.get(x.item) >= 5).map((x) => ({ ...x, count: Math.round(needs.get(x.item) / 5) * 5 }));
		if (used.length) out += ` For ${partner}: about ${listItems(used)} in all.`;
	}
	return out;
}

// What `n` gatherings among area points `on` give: [{ item, name, count }], most first. Each kind (or
// beast level) is gathered as often as it is up in the areas; a node gives what players' gathers of it
// gave (nodes.js `yields`, `skins`).
function bandYield(ctx, prof, on, n) {
	const T = N.load();
	const by = new Map();
	for (const p of on) {
		const key = prof.skins ? String(p.level) : p.name;
		by.set(key, (by.get(key) || 0) + (p.up === undefined ? 1 : p.up));
	}
	const total = [...by.values()].reduce((a, b) => a + b, 0);
	const table = prof.skins ? T.skins : T.yields;
	const items = new Map();
	for (const [key, up] of by) {
		const y = table[key];
		if (!y) continue;
		for (const [item, per] of Object.entries(y.items)) items.set(Number(item), (items.get(Number(item)) || 0) + (n * up * per) / total);
	}
	return [...items].map(([item, count]) => ({ item, name: (ctx.data.item(item) || {}).name || `item ${item}`, count })).sort((a, b) => b.count - a.count || a.item - b.item);
}

function listItems(got) {
	const parts = got.map((x) => `${x.count} ${x.name}`);
	return parts.length > 1 ? `${parts.slice(0, -1).join(', ')} and ${parts[parts.length - 1]}` : parts[0];
}

// Every range's areas as data for the crafting guides' Get it steps (`collect <item> xN` with `area`
// lines whose `yield` is that item): [{ item, kind: 'herb'|'ore'|'hide', skill: [from, to], factions, rec, picked }],
// one per area of the range's pool and item that is a twentieth or more of the area's yield. `rec`: the area as
// areaLine writes it (areaRecord) with `yield`: that item from one sweep (every node up in the area once);
// `factions`: the sides it is for; `picked`: one of the range's own areas (the gathering step's).
const KIND = { herbalism: 'herb', mining: 'ore', skinning: 'hide' };
function gatherAreas(ctx) {
	const { SPECS } = require('./specs');
	const out = [];
	for (const prof of SPECS.filter((p) => KIND[p.file])) {
		for (const e of plan(ctx, prof)) {
			if (e.kind !== 'band') continue;
			const own = new Set(e.areas.map((l) => l.area));
			for (const l of e.pool) {
				const sweep = bandYield(ctx, prof, l.area.on, l.area.up);
				const all = sweep.reduce((s, x) => s + x.count, 0);
				for (const x of sweep) {
					if (x.count < all / 20) continue;
					const rec = areaRecord(ctx, prof, l, 'yield', Math.round(x.count * 10) / 10, { item: x.item });
					if (rec) out.push({ item: x.item, kind: KIND[prof.file], skill: [e.from, e.to], factions: l.factions, picked: own.has(l.area), rec });
				}
			}
		}
	}
	return out;
}

// The gathering route files with no spec (Lockpicking: the route says everything), by file name.
function specless(SPECS, loadRoute) {
	const dir = path.join(__dirname, '..', 'routes');
	const out = [];
	for (const f of fs.readdirSync(dir).filter((x) => x.endsWith('.json')).sort()) {
		const file = f.slice(0, -5);
		if (SPECS.some((p) => p.file === file)) continue;
		const route = loadRoute(file);
		if (route.kind === 'gathering') out.push({ file, route });
	}
	return out;
}

// The names of the guides buildAll writes, without `.guide`, in its order.
function guideNames() {
	const { SPECS } = require('./specs');
	const { loadRoute } = require('../route');
	return [...SPECS.map((p) => p.file), ...specless(SPECS, loadRoute).map((s) => s.file)];
}

// Every generated profession guide: { 'mining.guide': text, ... }. A profession with a gathering route file
// (routes/<file>.json, `"kind": "gathering"`) is written from it (steps.js), and so is a gathering route with
// no spec (Lockpicking: the route says everything); `notes` collects the route zones that have no safe area.
// `only`: a Set of guide names (guideNames) to build, the others left out; each is built as in the whole build.
function buildAll(ctx, notes = [], only = null) {
	const { SPECS } = require('./specs');
	const { loadRoute } = require('../route');
	const { renderRoute } = require('./steps');
	const out = {};
	const put = (prof, route) => {
		const r = renderRoute(ctx, prof, route);
		notes.push(...r.notes);
		out[`${prof.file}.guide`] = r.text;
	};
	for (const prof of SPECS) {
		if (only && !only.has(prof.file)) continue;
		const route = prof.skill && prof.file ? loadRoute(prof.file) : null;
		if (route && route.kind === 'gathering') put(prof, route);
		else out[`${prof.file}.guide`] = prof.render ? prof.render(ctx) : render(ctx, prof);
	}
	for (const { file, route } of specless(SPECS, loadRoute)) {
		if (!only || only.has(file)) put({ file, skill: route.profession }, route);
	}
	// Every spell step's row says where the spell is (describe.js withSpellWhere).
	const { withSpellWhere } = require('../describe');
	for (const name of Object.keys(out)) out[name] = withSpellWhere(out[name]);
	return out;
}

module.exports = { START_MAPS, zoneAreas, partLevels, areaOnly, plan, render, buildAll, guideNames, gatherAreas, zonePicks, partAreas, starterAreas, partPoints, pointsOf, areasFor, rareKinds, startParts, bandYield, coversTop, areaLine, areaRecord, distinctRecords, starterSafe, nodeSummary, continentOf, STARTER_LEVEL, OUT_DIR };
