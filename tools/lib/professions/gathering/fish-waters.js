'use strict';
// Fishing waters as gathering areas (docs/GUIDE_FORMAT.md, "Gathering areas"): the places a character fishes, each
// a subzone's water or a stretch of shore named after the subzone nearest it, with the Fishing skill from which no
// fish get away there, the least character level safe at it and its shape. The Fishing guide and Fishing + Cooking
// write them as `area` lines with `skill`: the window offers a water only to a character whose Fishing reaches its
// skill and whose level is safe there, nearest first, the one they stand in first ("you're here"), and the arrow
// rests once they are in it.
//
// waters(ctx, map, faction) -> [water]: every water of a zone map for one faction.
//   1. Points: the stands players fished from (fishing-waters.json: catch positions of three or more people) and
//      the zone's fishing pools (objects.json, role fishing).
//   2. areas.js areasIn groups them into subzones and stretches of open shore, with the least character level safe
//      at each (no hostile creature that can reach it more than a level above you, no elite, never by the other
//      faction's towns or guards), its outline and its name; a water's name is kept once, at its lowest level.
//   3. Each water: what bites there (its stands' recorded catches at RECORDED_MIN or more, else the zone's fishing
//      loot), the pools in it, and `full`: the skill from which it loses no fish (the zone's, or its subzone's own
//      where the server data has one: FULL_BY_AREA).
// pickWaters(ctx, { faction, minFull, maxFull, maxLevel, want, perZone }) -> [water] for a step: the side's waters
//   whose `full` lies in [minFull, maxFull] and asks at most `maxLevel`, giving `want` where set, at most
//   `perZone` a zone (the most fished, then the lowest level; a second one only far from the first).
// waterRecord(ctx, w, factions, { skill, per, value, items, nodes }) -> the plain record build.js areaLine writes.

const W = require('./waters');
const R = require('./route');
const { areasIn, subzonesOf, groundOf, DEFAULTS } = require('./areas');
const { pointLevels } = require('./loop');
const { ZONES } = require('./tables');
const { SIDE, RACE_GROUPS } = require('./groups');
const { dist } = require('../../route/geo');
const { areaNamed } = require('../../data/areas');
const { FACTIONS } = require('./common');

// Subzones with a base skill of their own in the server data (skill_fishing_base_level by area, + 95): Jaguero Isle
// off Stranglethorn Vale (base 205), Feralas's Jademir Lake and Azshara's Hetaera's Clutch, Bay of Storms and
// Scalebeard's Cave (base 330). A water with a point in one of them asks the highest.
const FULL_BY_AREA = { 297: 300, 1112: 425, 1222: 425, 1227: 425, 3140: 425 };
// Zones whose base skill the server data leaves out. Zephras Isle (Forever's Skyborne starting island) is fished
// as the other starting areas are (base -70: no fish lost from 25); Riverglades (Forever, 38-47) is not offered
// until its base skill is known. ASSUMED for Zephras Isle; in-game check: fish lost at skill 1-24 there.
const FULL_ASSUMED = { 2521: 25 };
// Waters of the capitals: their faction's.
const CITY_SIDE = { 1453: 'A', 1455: 'A', 1457: 'A', 1454: 'H', 1456: 'H', 1458: 'H' };
// What a pool gives, by its name (the server's gameobject loot: 85% the school's fish, the wreckage 60% a crate).
const POOL_FISH = {
	'Oily Blackmouth School': 6358,
	'Firefin Snapper School': 6359,
	'Oil Spill': 6359,
	'Sagefish School': 21071,
	'Greater Sagefish School': 21153,
	'Stonescale Eel Swarm': 13422,
	'School of Deviate Fish': 6522,
};
// What a water's own catches say: at this many recorded catches its stands' fish, else the zone's loot.
const RECORDED_MIN = 100;
// Below RECORDED_MIN the zone's loot stands in for the water, but a fish the zone's loot would have bitten this many
// times or more over the water's own recorded catches, and none was caught, is not offered: Faldir's Cove in Arathi
// Highlands is salt water (39 catches, 10 people, no Mithril Head Trout where the zone's table says 60%, #5958).
// At 5 the chance of that many misses is under 1 in 140.
const CONTRADICTED = 5;
// A fish the water gives: this share of its catches or more (a pool of it counts too).
const BITES = 0.03;
// Fish that bite in one season only (Winter Squid, Summer Bass): never what a step asks for.
const SEASONAL = new Set([13755, 13756]);
// Points a stand weighs (its catches) and a pool spot (one pool is fished out in a few casts).
const POOL_WEIGHT = 5;
// A subzone name that is a water's own (the client names the spot by it when the player stands at that water).
const { WATER_NAME } = W;
// The areas.js knobs for waters: stands lie along a shore, a few to a lake, so a water is one stand or more.
const TUNING = { patchYards: 250, mergeYards: 700, minNodes: 1, minUp: 1, goodUp: 3, tierGrowth: 0.5, levelShare: 0.8, groundShare: 0.5, maxSpan: 1200 };
const PROF = { file: 'fishing', areaTuning: TUNING, stopYards: 0 };
// A subzone's track (where the client put players in it) is one water along its length; the zone's stands and pools
// within TRACK_REACH yards of it are its own.
const TRACK_PROF = { file: 'fishing', areaTuning: { ...TUNING, patchYards: 800, mergeYards: 4000, maxSpan: 6000, goodUp: 1000 }, stopYards: 0 };
const TRACK_REACH = 60;
// Open shore named after a subzone is at most this far from it (the engine's AREA_NEAR: "near" means within reach).
const NAME_YARDS = 150;
// Two waters of one zone in a step only this far apart (the other end of a long zone: east and west Ashenvale).
const APART_YARDS = 900;
// A lap of a water as the window counts it: five minutes of casting.
const LAP_SECONDS = 300;
const CATCH_SECONDS = 15;

function sideOf(map) {
	return (ZONES[map] && ZONES[map].side) || CITY_SIDE[map] || '';
}

// The skill from which a zone map (or its subzone `aid`) loses no fish, or null when the data has none.
function fullOf(map, aid = null) {
	if (aid && FULL_BY_AREA[aid]) return FULL_BY_AREA[aid];
	const w = W.load()[map];
	if (w && w.full) return w.full;
	return FULL_ASSUMED[map] || null;
}

// The zone's points: stands and pool spots (pools of several kinds at one spot are one point). With `object`: the
// spots of that fishing-location object only (Nat Pagle's quest fish bite there).
const pointCache = new WeakMap();
function pointsOf(ctx, map, object = null) {
	let byMap = pointCache.get(ctx.data);
	if (!byMap) pointCache.set(ctx.data, (byMap = new Map()));
	const key = `${map}|${object}`;
	if (byMap.has(key)) return byMap.get(key);
	if (object) {
		const o = ctx.data.objects[String(object)];
		const s = o && o.spawns && o.spawns[String(map)];
		const pts = s ? R.allPoints(s).map(([x, y]) => ({ name: 'spot', w: 1, up: 1, pt: ctx.project.point(map, x, y, s.f) })) : [];
		byMap.set(key, pts);
		return pts;
	}
	const w = W.load()[map] || {};
	const pts = (w.stands || []).map((s) => ({ name: 'stand', w: s.catches, up: 1, stand: s, pt: ctx.project.point(map, s.x, s.y, s.f || 'e') }));
	const spots = new Map();
	for (const o of Object.values(ctx.data.objects)) {
		if (!o.roles || !o.roles.includes('fishing')) continue;
		const s = o.spawns && o.spawns[String(map)];
		if (!s) continue;
		for (const [x, y] of R.allPoints(s)) {
			const k = `${x.toFixed(1)},${y.toFixed(1)}`;
			if (!spots.has(k)) spots.set(k, { name: 'pool', w: POOL_WEIGHT, up: 1, pools: new Set(), pt: ctx.project.point(map, x, y, s.f) });
			spots.get(k).pools.add(o.name);
		}
	}
	pts.push(...spots.values());
	byMap.set(key, pts);
	return pts;
}

// What bites at a water: { item: share }. Its stands' recorded catches at RECORDED_MIN or more, else the zone's
// fishing loot; its pools' fish added at their share of the water's points.
function fishOf(map, on) {
	const stands = on.filter((p) => p.stand);
	const catches = stands.reduce((s, p) => s + p.stand.catches, 0);
	const fish = {};
	if (catches >= RECORDED_MIN) {
		for (const p of stands) for (const [item, n] of Object.entries(p.stand.fish || {})) fish[item] = (fish[item] || 0) + n / catches;
	} else {
		for (const [item, pc] of Object.entries((W.load()[map] || {}).loot || {})) {
			const seen = stands.reduce((s, p) => s + ((p.stand.fish || {})[item] || 0), 0);
			if (!seen && (catches * pc) / 100 >= CONTRADICTED) continue;
			fish[item] = pc / 100;
		}
	}
	const spots = on.filter((p) => p.pools);
	for (const p of spots) {
		for (const name of p.pools) {
			const item = POOL_FISH[name];
			if (item) fish[item] = Math.max(fish[item] || 0, (0.85 * spots.length) / on.length / p.pools.size);
		}
	}
	return fish;
}

// The fish that bites at a fishing-location object's spots (fishing.js PAGLE_FISH), or null.
function objectItem(object) {
	const f = require('./fishing').PAGLE_FISH.find((x) => x.object === Number(object));
	return f ? f.item : null;
}

// Nat Pagle's fish at a water of its fishing location's spots `on` (pointsOf with `object`: no stand of their own):
// the catches of `item` recorded at the zone's stands (fishing-waters.json) within STAND_REACH yards of a spot, and
// the people at those stands. -> { catches, people }. Without it the waters of a step tie at no catches and the
// first by name is taken: Stranglethorn's Blue Sailfin went to the Gurubashi Arena shore, where no Sailfin is
// recorded, ahead of the coast by Grom'gol, where the most are (#4968).
function recordedCatches(ctx, map, on, item) {
	let catches = 0;
	let people = 0;
	for (const s of (W.load()[map] || {}).stands || []) {
		const n = (s.fish || {})[item] || 0;
		if (!n) continue;
		const pt = ctx.project.point(map, s.x, s.y, s.f || 'e');
		if (!on.some((p) => dist(p.pt, pt) <= STAND_REACH)) continue;
		catches += n;
		people += s.people;
	}
	return { catches, people };
}

const waterCache = new WeakMap();
function waters(ctx, map, faction, object = null) {
	let byKey = waterCache.get(ctx.data);
	if (!byKey) waterCache.set(ctx.data, (byKey = new Map()));
	const key = `${map}|${faction}|${object}`;
	if (byKey.has(key)) return byKey.get(key);
	const out = [];
	const pts = pointsOf(ctx, map, object);
	if (fullOf(map)) {
		const found = pts.length ? areasIn(ctx, PROF, map, pts, { faction, respawn: 0, maxLevel: 60 }) : [];
		// One water per name: the lowest level it opens at (the most fished of that level). A water keeps its subzone
		// (the engine's "you're here" is the client's subzone text) only where the subzone is the water itself
		// (Crystal Lake, The Loch, Misty Reed Strand); one named after a town, a farm or the zone (the city canals,
		// the lake by Bloodhoof Village, whose shore the client calls Stonebull Lake) is open shore (`near`): the
		// player is at it within the engine's reach of its outline, whatever the client calls the spot.
		const zoneName = ((ctx.data.zones || {})[String(map)] || {}).name;
		const near = (a) => a.near || a.name === zoneName || !WATER_NAME.test(a.name);
		const byName = new Map();
		// A fishing location's spots carry no stand: their water counts that fish's recorded catches by them.
		const item = object ? objectItem(object) : null;
		for (const a of found) {
			const k = `${a.name}|${near(a)}`;
			const b = byName.get(k);
			const catches = (x) => (item ? recordedCatches(ctx, map, x.on, item).catches : x.on.reduce((s, p) => s + (p.stand ? p.stand.catches : 0), 0));
			if (!b || a.level < b.level || (a.level === b.level && catches(a) > catches(b))) byName.set(k, a);
		}
		const subs = subzonesOf(ctx, map);
		const onOf = new Map();
		for (const a of byName.values()) {
			const w = asWater(map, a, a.name, near(a), subs);
			onOf.set(w, a.on);
			out.push(w);
		}
		// A water-named subzone with no water of its own from the stands and pools (a river no map overlay draws, the
		// Falfarren River; a lake in a zone with no recorded catches), where the client put players in it
		// (fishing-waters.json `tracks`): a water of its own name, which the engine's "you're here" finds by the
		// client's subzone text, with the zone's stands and pools along it. Open shore it takes in whole, or named after
		// it, goes (a pool on the river was "near Fallen Sky Lake", the subzone box nearest).
		if (!object) {
			for (const [sub, t] of Object.entries((W.load()[map] || {}).tracks || {})) {
				if (out.some((w) => w.name === sub && !w.near)) continue;
				const along = t.pts.map(([x, y]) => ({ name: 'track', w: 1, up: 1, pt: ctx.project.point(map, x, y, t.f || 'e') }));
				const by = pts.filter((p) => along.some((q) => dist(p.pt, q.pt) <= TRACK_REACH));
				const cut = areasIn(ctx, TRACK_PROF, map, [...along, ...by], { faction, respawn: 0, maxLevel: 60 });
				const tracked = (a) => a.on.filter((p) => p.name === 'track').length;
				const a = cut.slice().sort((x, y) => tracked(y) - tracked(x) || x.level - y.level)[0];
				if (!a) continue;
				const taken = new Set(a.on);
				for (let i = out.length - 1; i >= 0; i--) {
					const w = out[i];
					if (w.near && (w.name === sub || onOf.get(w).every((p) => taken.has(p)))) out.splice(i, 1);
				}
				// The subzone's own base skill counts (Jademir Lake: 425, never offered at 300).
				const own = areaNamed(ctx.data.areas, sub, ((ctx.data.zones || {})[String(map)] || {}).areaId);
				const w = asWater(map, a, sub, false, subs);
				out.push({ ...w, aid: null, people: t.people, full: Math.max(w.full, own ? fullOf(map, own.id) : 0) });
			}
		}
		// Open shore keeps its subzone's name only within NAME_YARDS of that subzone's box (the engine's reach): one
		// farther off (a pool on the coast "near Fenris Isle", 270 yd from the isle) is named after the water-named
		// subzone the client puts players in nearest it, else the nearest box, within NAME_YARDS; else the zone.
		const tracks = (W.load()[map] || {}).tracks || {};
		const edge = (s, c) => Math.hypot(Math.max(s.ax - c.wx, 0, c.wx - s.bx), Math.max(s.ay - c.wy, 0, c.wy - s.by));
		for (const w of out) {
			if (!w.near || w.name === zoneName) continue;
			const c = w.centre;
			const own = subs.filter((s) => s.c === c.c && s.name === w.name);
			if (own.some((s) => edge(s, c) <= NAME_YARDS)) continue;
			let best = null;
			for (const [sub, t] of Object.entries(tracks))
				for (const [x, y] of t.pts) {
					const d = dist(ctx.project.point(map, x, y, t.f || 'e'), c);
					if (d <= NAME_YARDS && (!best || d < best.d)) best = { name: sub, d };
				}
			if (!best) for (const s of subs) if (s.c === c.c && edge(s, c) <= NAME_YARDS && (!best || edge(s, c) < best.d)) best = { name: s.name, d: edge(s, c) };
			w.name = best ? best.name : zoneName;
			w.aid = null;
			// Shore by a subzone with a base skill of its own (the Bay of Storms: 425) loses fish below it too.
			const named = best && areaNamed(ctx.data.areas, best.name, ((ctx.data.zones || {})[String(map)] || {}).areaId);
			if (named) w.full = Math.max(w.full, fullOf(map, named.id));
		}
		// Nat Pagle's fish: the waters players caught it at come first (most fished), not the first by name (#4968).
		if (item) for (const w of out) Object.assign(w, recordedCatches(ctx, map, w.on, item));
	}
	// A water the arrow can lead to: its outline safe (outlineSafe) and a fishing stand at its shore (standsOf).
	const safe = out.filter((w) => outlineSafe(ctx, w, faction) && (w.stands = standsOf(ctx, w)).length > 0);
	safe.sort((a, b) => b.catches - a.catches || b.people - a.people || a.level - b.level || a.name.localeCompare(b.name));
	byKey.set(key, safe);
	return safe;
}

// A water's fishing stands, where the arrow leads (Fitz: a walkable land point at the shore within cast range,
// never the middle of the lake): its recorded stands (where players stood while they caught fish), then the shore
// points of the walking grid (fishing-waters.json `shores`, shores.js) by each of its pools (the stand nearest it) and
// along it (within STAND_REACH yards of its stands, pools and track points), one per STAND_SPACING yards, at most
// MAX_STANDS. -> [[x, y]] in the map's frame (as its outline)
const STAND_REACH = 40;
const STAND_SPACING = 25;
const MAX_STANDS = 12;
const shoreCache = new WeakMap();
function shoresOf(ctx, map) {
	let byMap = shoreCache.get(ctx.data);
	if (!byMap) shoreCache.set(ctx.data, (byMap = new Map()));
	if (!byMap.has(map)) {
		const pts = ((W.load()[map] || {}).shores || []).map(([x, y]) => ({ x, y, pt: ctx.project.point(map, x, y, w0Frame(ctx, map)) }));
		byMap.set(map, pts);
	}
	return byMap.get(map);
}
// The frame shores.js wrote a map's points in: Era where the map has Era bounds, else live.
function w0Frame(ctx, map) {
	return ctx.data.mapFrames && ctx.data.mapFrames.era && ctx.data.mapFrames.era[String(map)] ? 'e' : 'l';
}
function standsOf(ctx, w) {
	const out = [];
	// One per STAND_SPACING yards, on the water's own map (a shore past its edge is another zone's).
	const onMap = (x, y) => x >= 0 && x <= 100 && y >= 0 && y <= 100;
	const room = (s) => onMap(s.x, s.y) && !out.some((q) => dist(q.pt, s.pt) < STAND_SPACING);
	for (const p of w.on || []) {
		if (out.length >= MAX_STANDS) break;
		// A recorded stand the grid moved to the shore (a dock it leaves out) stands there; one with no shore near goes.
		if (!p.stand || p.stand.gone) continue;
		const [x, y] = p.stand.moved || [p.stand.x, p.stand.y];
		const pt = p.stand.moved ? ctx.project.point(w.map, x, y, w0Frame(ctx, w.map)) : p.pt;
		if (room({ x, y, pt })) out.push({ x, y, pt });
	}
	const shores = shoresOf(ctx, w.map);
	const seeds = (w.on || []).filter((p) => !p.stand);
	// Each pool's nearest shore point first, then the rest of the shore by the water.
	for (const p of seeds.filter((q) => q.pools)) {
		if (out.length >= MAX_STANDS) break;
		let best = null;
		for (const s of shores) {
			const d = dist(s.pt, p.pt);
			if (d <= STAND_REACH && (!best || d < best.d)) best = { s, d };
		}
		if (best && room(best.s)) out.push(best.s);
	}
	const near = [...(w.on || [])];
	for (const s of shores) {
		if (out.length >= MAX_STANDS) break;
		if (room(s) && near.some((p) => dist(s.pt, p.pt) <= STAND_REACH)) out.push(s);
	}
	return out.map((s) => [s.x, s.y]);
}

// The gathering areas' outline rule (tests/profession-gathering.test.js), on the water as its line draws it: the
// spawns of its pools inside the outline (else its corners drawn halfway to the middle) are checked for `faction`. A
// water with one by an elite or the other faction's town goes; else its level rises to what all but a fifth of
// them ask (areas.js levelShare, one spare).
function outlineSafe(ctx, w, faction) {
	const poly = w.poly.map((p) => [Math.round(Math.min(100, Math.max(0, p.x)) * 10) / 10, Math.round(Math.min(100, Math.max(0, p.y)) * 10) / 10]);
	const inside = (x, y) => {
		let c = false;
		for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
			const [ax, ay] = poly[i];
			const [bx, by] = poly[j];
			if (ay > y !== by > y && x < ((bx - ax) * (y - ay)) / (by - ay) + ax) c = !c;
		}
		return c;
	};
	let pts = [];
	// Its pools: the kinds with a spawn inside the outline (its `nodes`, the markers); the others go from the water.
	const kinds = new Set();
	for (const kind of poolsFor(w) || [])
		for (const s of poolSpawns(ctx, w.map, kind))
			if (inside(...(w.live ? s.own : [s.pt.x, s.pt.y]))) {
				pts.push({ pt: s.pt });
				kinds.add(kind);
			}
	for (const kind of [...w.pools.keys()]) if (!kinds.has(kind)) w.pools.delete(kind);
	if (!pts.length) {
		const mx = poly.reduce((s, p) => s + p[0], 0) / poly.length;
		const my = poly.reduce((s, p) => s + p[1], 0) / poly.length;
		pts = poly.map(([x, y]) => ({ pt: ctx.project.point(w.map, (x + mx) / 2, (y + my) / 2, w.live ? 'l' : 'e') }));
	}
	const lv = pointLevels(ctx, w.map, pts, faction);
	if (lv.includes(null)) return false;
	const spare = Math.floor(pts.length * (1 - DEFAULTS.levelShare) + 1);
	const sorted = lv.slice().sort((a, b) => a - b);
	if (sorted.length > spare) w.level = Math.max(w.level, sorted[sorted.length - 1 - spare]);
	// The ground under the outline (areas.js groundOf, its SAMPLE_YARDS grid): none of another zone's (a shore drawn
	// over the next zone's land leads the arrow through that zone's creatures), and a starting area's water asked at
	// starter level is safe at that level all over (build.js starterSafe), else it asks the level its ground does.
	const { starterSafe } = require('./build');
	const ground = groundOf(ctx, w.map, poly.map(([x, y]) => ctx.project.point(w.map, x, y, w.live ? 'l' : 'e')), faction);
	if (ground.foreign.length) return false;
	if (!starterSafe(w.map, { level: w.level, groundTop: ground.top })) {
		if (ground.top === Infinity) return false;
		w.level = ground.top;
	}
	return true;
}

// The spawn points of fishing pool `kind` on `map`: { pt (projected), own (as listed) }. gathering-nodes.json's points
// where it lists the kind (the spawn markers and the area test read those), else the world database's pool objects.
function poolSpawns(ctx, map, kind) {
	const z = (require('./nodes').load().maps || {})[map];
	if (z && z.kinds[kind]) {
		return z.kinds[kind].pts.split(' ').map((s) => {
			const [x, y] = s.split(',').map(Number);
			return { pt: ctx.project.point(map, x, y, z.f || 'e'), own: [x, y] };
		});
	}
	const out = [];
	for (const o of Object.values(ctx.data.objects)) {
		if (o.name !== kind || !o.roles || !o.roles.includes('fishing')) continue;
		const s = o.spawns && o.spawns[String(map)];
		if (s) for (const [x, y] of R.allPoints(s)) out.push({ pt: ctx.project.point(map, x, y, s.f), own: [x, y] });
	}
	return out;
}

// A water from an areas.js area `a` of `map`, under `name` (`near`: open shore named after the nearest subzone).
function asWater(map, a, name, near, subs) {
	const stands = a.on.filter((p) => p.stand).map((p) => p.stand);
	const pools = new Map();
	for (const p of a.on) for (const n of p.pools || []) pools.set(n, (pools.get(n) || 0) + 1);
	return {
		map,
		name,
		aid: a.aid,
		on: a.on,
		near,
		level: a.level,
		live: a.live,
		poly: a.poly,
		centre: a.centre,
		count: a.on.filter((p) => p.name !== 'track').length || 1,
		stands: stands.length,
		catches: stands.reduce((s, x) => s + x.catches, 0),
		people: stands.reduce((s, x) => s + x.people, 0),
		deaths: stands.reduce((s, x) => s + (x.deaths || 0), 0),
		pools,
		fish: fishOf(map, a.on.filter((p) => p.name !== 'track')),
		full: Math.max(fullOf(map, a.aid), ...a.on.map((p) => fullOf(map, inSubzone(subs, p.pt)))),
	};
}

// The subzone a world point lies in (the smallest overlay box holding it), its area id or null.
function inSubzone(subs, pt) {
	let best = null;
	for (const s of subs) if (s.c === pt.c && pt.wx >= s.ax && pt.wx <= s.bx && pt.wy >= s.ay && pt.wy <= s.by && (!best || s.size < best.size)) best = s;
	return best ? best.id : null;
}

// Whether a water gives `item`: BITES of its catches or more, in every season.
function bites(w, item) {
	return !SEASONAL.has(Number(item)) && (w.fish[item] || 0) >= BITES;
}

// The pools of a water that give one of `items` (all its pools without `items`), by name.
function poolsFor(w, items = null) {
	const names = [...w.pools.keys()].filter((n) => !items || items.some((i) => POOL_FISH[n] === Number(i)));
	return names.length ? names.sort() : null;
}

// The waters a step offers one side: see the top. With `object`: the waters of that fishing-location object's spots
// on `maps` (Nat Pagle's fish), whoever's zone it is.
function pickWaters(ctx, { faction, minFull = 0, maxFull = 300, maxLevel = 60, want = null, perZone = 6, maps = null, object = null }) {
	const out = [];
	for (const key of object ? maps.map(String) : Object.keys(W.load())) {
		const map = Number(key);
		if (maps && !maps.includes(map)) continue;
		if (!object && !sideOf(map).includes(SIDE[faction])) continue;
		const list = waters(ctx, map, faction, object).filter((w) => w.full && w.full >= minFull && w.full <= maxFull && w.level <= maxLevel && (!want || want.every((i) => bites(w, i))));
		// A subzone's own water is always one of its own ("you're here" is its subzone); open shore too near a water
		// kept already adds nothing.
		const kept = [];
		for (const w of list) {
			if (kept.length >= perZone) break;
			if (w.near && kept.some((k) => dist(k.centre, w.centre) < APART_YARDS)) continue;
			kept.push(w);
		}
		out.push(...kept);
	}
	return out;
}

// pickWaters for both sides, each water once: the sides that get the same water (name, level, outline) share
// its line. -> [{ w, factions }]
function pickAll(ctx, opts) {
	const byKey = new Map();
	for (const faction of FACTIONS) {
		for (const w of pickWaters(ctx, { ...opts, faction })) {
			const k = `${w.map}|${w.name}|${w.near}|${w.level}|${w.poly.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(' ')}`;
			if (!byKey.has(k)) byKey.set(k, { w, factions: [] });
			byKey.get(k).factions.push(faction);
		}
	}
	return [...byKey.values()];
}

// A step's home waters past the first band: each race's own starting area's waters (RACE_GROUPS `start`: Tirisfal's
// for the Undead, Elwynn's for Humans) at any level, for that race only (another race's starting area never: the
// engine's rule for areas). A catch raises the skill at the same rate in any water that loses no fish, so the lake by
// a capital is as good as the coast farther off. -> pickAll's entries with `races`; none for the first band.
function homeWaters(ctx, { minFull = 0, maxLevel = 60 }) {
	const out = [];
	if (minFull <= 0) return out;
	for (const faction of FACTIONS) {
		for (const g of RACE_GROUPS[faction]) {
			for (const w of pickWaters(ctx, { faction, maps: g.start, maxFull: minFull - 1, maxLevel })) out.push({ w, factions: [faction], races: g.races });
		}
	}
	return out;
}

// A new character keeps to its starting area: a race group whose own starting area's waters ask a higher level than
// another starting area's (Zephras Isle's from 8, Mulgore's from 1) takes the other's from that level only, so a level
// 5 Skyborne's window says Zephras' opens at 8 instead of sending it off the island. `entries`: pickAll's; a water
// one side shares by race comes back as one entry per level, with its `races`.
function startGuard(entries) {
	const out = [];
	for (const e of entries) {
		if (e.factions.length !== 1) {
			out.push(e);
			continue;
		}
		const [faction] = e.factions;
		const byLevel = new Map();
		for (const g of RACE_GROUPS[faction]) {
			const own = entries.filter((x) => x.factions.includes(faction) && g.start.includes(x.w.map));
			const floor = own.length && !g.start.includes(e.w.map) ? Math.min(...own.map((x) => x.w.level)) : 0;
			const level = Math.max(e.w.level, floor);
			if (!byLevel.has(level)) byLevel.set(level, []);
			byLevel.get(level).push(...g.races);
		}
		if (byLevel.size === 1) out.push(e);
		else for (const [level, races] of byLevel) out.push({ w: level === e.w.level ? e.w : { ...e.w, level }, factions: e.factions, races });
	}
	return out;
}

// Points a catch gives on average from skill `from` to `to` (fishing.js catches: Classic's rate).
function perCatch(from, to) {
	const { catches } = require('./fishing');
	return (to - from) / Math.max(1, catches(from, to));
}

// The record build.js areaLine writes for a water: `skill` (the rank from which it is offered: its `full` less
// the lure the guide has on the pole), `per`/`value` (gain: skill points a lap; yield: of the step's fish), the
// fish it gives most (`items`, at most two) and its pools (`nodes`).
function waterRecord(ctx, w, factions, { skill, per = 'gain', value = 0, items = null, nodes = undefined, races = null }) {
	const { areaOnly } = require('./build');
	const top = Object.entries(w.fish)
		.filter(([item, s]) => s >= 0.2 && !SEASONAL.has(Number(item)))
		.sort((a, b) => b[1] - a[1])
		.slice(0, 2)
		.map(([item]) => Number(item));
	return {
		map: w.map,
		name: w.name,
		near: w.near,
		lvl: w.level,
		count: Math.max(1, w.count),
		lap: LAP_SECONDS,
		per,
		value,
		levels: null,
		items: items || (top.length ? top : null),
		// A water a side shares by race (startGuard) names its races and its side.
		only: races ? [...new Set(races), ...factions].join(',') : areaOnly(w.map, factions),
		live: w.live,
		starter: false,
		respawn: 0,
		skill: Math.max(1, skill),
		nodes: nodes === undefined ? poolsFor(w) : nodes,
		// The outline on its map: a shore at the map's edge padded past it stays on the map.
		poly: w.poly.map((p) => ({ x: Math.min(100, Math.max(0, p.x)), y: Math.min(100, Math.max(0, p.y)) })),
		dots: [],
		// Its fishing stands (standsOf): where the arrow leads.
		stands: w.stands || [],
	};
}

// Catches a lap of LAP_SECONDS brings.
const CATCHES_A_LAP = LAP_SECONDS / CATCH_SECONDS;

// A water's `area` line: build.js areaLine over its record, with its `skill` and its pools (`nodes`) before `at`
// where that areaLine does not write them itself; a water has no node spots (no `dots`).
function waterLine(ctx, rec) {
	const { areaLine } = require('./build');
	let line = areaLine(ctx, rec).replace(/ dots$/, '');
	const insert = (word, before) => {
		const i = line.lastIndexOf(before);
		line = `${line.slice(0, i)} ${word}${line.slice(i)}`;
	};
	if (rec.nodes && !/ nodes "/.test(line)) insert(`nodes "${rec.nodes.join(',')}"`, ' at ');
	if (rec.skill && !/ skill \d+ /.test(line)) insert(`skill ${rec.skill}`, rec.nodes ? ' nodes "' : ' at ');
	// Stands to a hundredth of a percent (a yard or two): the arrow stands the player at the water's edge.
	const r2 = (v) => String(Math.round(v * 100) / 100);
	if (rec.stands && rec.stands.length) insert(`stands ${rec.stands.map(([x, y]) => `${r2(x)},${r2(y)}`).join(' ')}`, ' at ');
	return line;
}

module.exports = { fishOf, waters, pickWaters, pickAll, startGuard, homeWaters, standsOf, recordedCatches,waterRecord, waterLine, bites, poolsFor, fullOf, perCatch, sideOf, POOL_FISH, FULL_BY_AREA, FULL_ASSUMED, CATCHES_A_LAP, LAP_SECONDS, BITES };
