'use strict';
// The gathering safety rule: the character level a place asks, for the gathering areas (areas.js, build.js) and the
// fishing waters (fish-waters.js).
//
// pointLevels(ctx, map, points, faction) -> [level or null], one per point ({ pt }: a world point, route.js
// projector). The rule (levelAt): a place asks the lowest character level at which no hostile creature that can
// reach it is more than ABOVE levels above the player (Polestar's level bar: never a solo player at mobs 2+
// levels above). Within MOB_YARDS every creature can; out to FAR_YARDS one far above the player still can, as a
// creature's aggro reach grows a yard for every level it is above the player (AGGRO_YARDS at the player's level):
// it asks the level that puts the place out of its reach. A hostile elite within MOB_YARDS, or a town of the other
// faction within ENEMY_YARDS, makes the place unsafe at every level (null).

const { dist } = require('../../route/geo');
const { allPoints } = require('./route');

const ABOVE = 1;
const MOB_YARDS = 30;
const FAR_YARDS = 45;
const AGGRO_YARDS = 20;
const ENEMY_YARDS = 150;
const SIDE = { Alliance: 'A', Horde: 'H' };
// An elite (Blizzard rank 1) or boss (3).
const ELITE = new Set([1, 3]);

// Per data object: map -> [{ pt, level, faction, town }] for every spawn on the map of an NPC of a side,
// and of every creature without a side that drops something (items.json: one players kill; a messenger
// or emissary friendly to all drops nothing) other than a rare, but no service NPC. A creature whose levels span more than
// SCALING levels scales to the player: its lowest level counts. `town`: an NPC of a side with at least
// TOWN_MATES other kinds of NPC of its side within ENEMY_YARDS (a town or a guard post; the festival keepers the
// seasonal events put by a lake or in the other side's capital are none).
const SERVICE = new Set(['vendor', 'innkeeper', 'repair', 'flightmaster', 'banker', 'stablemaster', 'auctioneer', 'battlemaster', 'spirithealer', 'trainer', 'questgiver']);
const TOWN_MATES = 2;
const SCALING = 5;
const MAX_LEVEL = 63;
// Rare creatures (Blizzard ranks 2 rare elite, 4 rare) come and go; no place is ruled out for them.
const RARE = new Set([2, 4]);
// Per data object: the ids of the NPCs some item drops from.
const killCache = new WeakMap();
function killable(data) {
	if (!killCache.has(data)) {
		const ids = new Set();
		for (const it of Object.values(data.items || {})) for (const id of Object.keys((it && it.drops && it.drops.npc) || {})) ids.add(Number(id));
		killCache.set(data, ids);
	}
	return killCache.get(data);
}
// An NPC whose only source is QuestieDB's Forever store (npcs.json `source`).
function oneSource(n) {
	return Array.isArray(n.source) && n.source.length === 1 && n.source[0] === 'questie-forever';
}
const spawnCache = new WeakMap();
function mapSpawns(ctx, map) {
	let byMap = spawnCache.get(ctx.data);
	if (!byMap) spawnCache.set(ctx.data, (byMap = new Map()));
	if (!byMap.has(map)) {
		const kills = killable(ctx.data);
		const out = [];
		for (const n of Object.values(ctx.data.npcs)) {
			const s = n && n.spawns && n.spawns[String(map)];
			if (!s || (!n.faction && Array.isArray(n.roles) && n.roles.some((r) => SERVICE.has(r)))) continue;
			if (!n.faction && (!kills.has(Number(n.id)) || RARE.has(n.rank))) continue;
			const lo = Number(n.level) || 0;
			// Level 9999 (9000-9999) is the data's placeholder for event creatures that scale (Ashenvale's
			// battle NPCs): no level to go by, so a hostile one asks none ("Ashenvale lvl 9999"); one of a
			// side still marks its camp.
			if (!n.faction && lo > MAX_LEVEL) continue;
			// An elite only QuestieDB's Forever store places (no pfQuest record, no world-database spawn): the
			// Season of Discovery leftovers it carries, such as the Undying Laborers over Elwynn Forest and Westfall
			// (level 14 elites in Northshire), which would rule out every starting area patch. Two sources before an
			// elite counts.
			if (!n.faction && ELITE.has(n.rank) && oneSource(n)) continue;
			const hi = Math.min(MAX_LEVEL, Math.max(lo, Number(n.levelMax) || 0));
			const level = hi - lo > SCALING ? lo : hi;
			for (const [x, y] of allPoints(s)) out.push({ id: n.id, pt: ctx.project.point(map, x, y, s.f), level, faction: n.faction || null, elite: !n.faction && ELITE.has(n.rank) });
		}
		for (const s of out) {
			if (s.faction !== 'A' && s.faction !== 'H') continue;
			const mates = new Set();
			for (const o of out) if (o.id !== s.id && o.faction === s.faction && dist(o.pt, s.pt) < ENEMY_YARDS && mates.add(o.id).size >= TOWN_MATES) break;
			s.town = mates.size >= TOWN_MATES;
		}
		byMap.set(map, out);
	}
	return byMap.get(map);
}

// The spawns of `map` by ENEMY_YARDS grid cell (every spawn within ENEMY_YARDS of a point lies in its
// cell or the eight around it).
const gridCache = new WeakMap();
function spawnGrid(ctx, map) {
	let byMap = gridCache.get(ctx.data);
	if (!byMap) gridCache.set(ctx.data, (byMap = new Map()));
	if (!byMap.has(map)) {
		const grid = new Map();
		for (const s of mapSpawns(ctx, map)) {
			const k = `${s.pt.c}|${Math.floor(s.pt.wx / ENEMY_YARDS)}|${Math.floor(s.pt.wy / ENEMY_YARDS)}`;
			if (!grid.has(k)) grid.set(k, []);
			grid.get(k).push(s);
		}
		byMap.set(map, grid);
	}
	return byMap.get(map);
}

// The level a place asks (pointLevels) from the map's spawn grid (the safety rule above), or null.
function levelAt(grid, pt, other) {
	let top = 1;
	const gx = Math.floor(pt.wx / ENEMY_YARDS);
	const gy = Math.floor(pt.wy / ENEMY_YARDS);
	for (let dx = -1; dx <= 1; dx++) {
		for (let dy = -1; dy <= 1; dy++) {
			for (const s of grid.get(`${pt.c}|${gx + dx}|${gy + dy}`) || []) {
				const d = dist(s.pt, pt);
				if (other && s.faction === other && s.town && d < ENEMY_YARDS) return null;
				if (s.faction || d >= FAR_YARDS) continue;
				if (d < MOB_YARDS) {
					if (s.elite) return null;
					top = Math.max(top, s.level - ABOVE);
				} else top = Math.max(top, Math.ceil(s.level + AGGRO_YARDS - d));
			}
		}
	}
	return top;
}

// The level each point asks (levelAt: no hostile creature that can reach it more than ABOVE levels above
// the player, no elite within MOB_YARDS), or null for a point by an elite or within ENEMY_YARDS of the
// other faction (never safe).
function pointLevels(ctx, map, points, faction = null) {
	const other = faction ? (SIDE[faction] === 'A' ? 'H' : 'A') : null;
	const grid = spawnGrid(ctx, map);
	return points.map((p) => levelAt(grid, p.pt, other));
}

module.exports = { pointLevels };
