'use strict';
// The fishing guides' waters (guides/forever/professions/fishing.guide and fishing-cooking.guide, written by
// tools/lib/professions/gathering/steps.js and pair-fishing.js over gathering/fish-waters.js): each water is an
// `area` line with `skill`, the Fishing rank it is offered from. Fitz's rules for them (2026-11-28):
//   1. a water is offered only from the skill at which it loses no fish (the server's base skill + 95, a subzone's
//      own where it has one), counting a lure only where the guide has the player put one on the pole;
//   2. it is safe for the side and level it names (the builder's own derivation agrees with the line);
//   3. nearest first: from where a side levels, the nearest water its skill and level reach is that side's, never a
//      capital far off while a nearer one qualifies (the Falfarren River report: Fishing 135, level 27, Horde, east
//      Ashenvale was sent to Orgrimmar).
// They read the committed guides and data/forever.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { DATA, needs } = require('./helpers/data');

const DIR = path.join(__dirname, '..', 'guides', 'forever', 'professions');
const skip = needs('npcs.json', 'items.json', 'zones.json', 'map-frames.json', 'objects.json');
const LURES = { 6529: 25, 6530: 50, 6532: 75, 6533: 100 };

// A guide's steps: { title, section, only, lure (the bonus of the step's lure row, `use <lure> optional lure`: the
// lure goes on the pole at the step's waters), target (skill Fishing N), collect: { item, count, skill }, waters:
// [{ zone, name, near, lvl, skill, only, live, items, nodes, poly }] }.
function stepsOf(file) {
	const out = [];
	let s = null;
	for (const l of fs.readFileSync(path.join(DIR, file), 'utf8').split('\n')) {
		const m = /^step (.*)$/.exec(l);
		if (m) {
			s = { title: m[1], only: null, lure: 0, target: null, collect: null, waters: [] };
			out.push(s);
			continue;
		}
		if (!s) continue;
		const only = /^ {2}only (.+)$/.exec(l);
		if (only) s.only = only[1];
		const use = /^ {2}use (\d+) optional lure\b/.exec(l);
		if (use && LURES[use[1]]) s.lure = LURES[use[1]];
		const sk = /^ {2}skill Fishing (\d+)/.exec(l);
		if (sk) s.target = Number(sk[1]);
		const c = /^ {2}collect (\d+) x(\d+)(?: quest \d+)?(?: gather Fishing (\d+))?/.exec(l);
		if (c && !s.collect) s.collect = { item: Number(c[1]), count: Number(c[2]), skill: Number(c[3] || 0) };
		const a = /^ {2}area (.+?) "([^"]+)"( near)? lvl (\d+) .*?(?:items ([\d,]+) )?(?:only (\S+) )?(live )?(?:respawn \d+ )?skill (\d+)(?: nodes "([^"]+)")?(?: stands ([\d., ]+?))? at (.+)$/.exec(l);
		if (/^ {2}area /.test(l)) {
			assert.ok(a, `${file}: ${s.title}: unreadable area line ${l.slice(0, 100)}`);
			const pts = (t) => t.split(' ').map((p) => p.split(',').map(Number));
			s.waters.push({ zone: a[1], name: a[2], near: !!a[3], lvl: Number(a[4]), items: (a[5] || '').split(',').filter(Boolean).map(Number), only: a[6] || null, live: !!a[7], skill: Number(a[8]), nodes: a[9] ? a[9].split(',') : [], stands: a[10] ? pts(a[10]) : [], poly: pts(a[11]) });
		}
	}
	return out;
}

// Whether a character of `race` and `faction` may take something under `only` (races, then the side).
function takes(only, race, faction) {
	if (!only) return true;
	const t = only.split(',');
	const sides = t.filter((x) => x === 'Alliance' || x === 'Horde');
	const races = t.filter((x) => x !== 'Alliance' && x !== 'Horde');
	return (!sides.length || sides.includes(faction)) && (!races.length || races.includes(race));
}

let cache = null;
function world() {
	if (cache) return cache;
	const { context } = require('../tools/lib/professions/gathering/common');
	const ctx = context(DATA);
	const maps = new Map(Object.values(ctx.data.zones).filter((z) => !z.system).map((z) => [z.name, z.id]));
	cache = { ctx, maps, guides: { fishing: stepsOf('fishing.guide'), 'fishing-cooking': stepsOf('fishing-cooking.guide') } };
	return cache;
}
const centre = (w, water) => {
	const map = w.maps.get(water.zone);
	const x = water.poly.reduce((s, p) => s + p[0], 0) / water.poly.length;
	const y = water.poly.reduce((s, p) => s + p[1], 0) / water.poly.length;
	return w.ctx.project.point(map, x, y, water.live ? 'l' : 'e');
};

test('fishing guides: every water is offered from its no-getaway skill less the lure on the pole, never lower, and opens before its step ends', { skip }, () => {
	const FW = require('../tools/lib/professions/gathering/fish-waters');
	const w = world();
	const bad = [];
	let seen = 0;
	for (const [file, steps] of Object.entries(w.guides)) {
		for (const s of steps) {
			for (const water of s.waters) {
				seen++;
				const map = w.maps.get(water.zone);
				assert.ok(map, `${file}: unknown zone ${water.zone}`);
				const zoneFull = FW.fullOf(map);
				if (!zoneFull) bad.push(`${file}: ${s.title}: ${water.name} (${water.zone}) has no known fishing level`);
				// Its skill is at least the zone's level less the lure the section put on the pole (a subzone of its own may ask more).
				else if (water.skill < Math.max(1, zoneFull - s.lure)) bad.push(`${file}: ${s.title}: ${water.name} (${water.zone}) offered from ${water.skill}; it loses fish below ${zoneFull}${s.lure ? ` (${zoneFull - s.lure} with the lure)` : ''}`);
				if (s.target && water.skill >= s.target) bad.push(`${file}: ${s.title}: ${water.name} opens only at ${water.skill}`);
			}
		}
	}
	assert.ok(seen > 100, `${seen} waters`);
	assert.deepEqual(bad, []);
});

test('fishing guides: every water is the builder\'s own (fish-waters.js) for each side it names, at the level it says: safe there', { skip }, () => {
	const FW = require('../tools/lib/professions/gathering/fish-waters');
	const w = world();
	const bad = [];
	const seen = new Set();
	for (const [file, steps] of Object.entries(w.guides)) {
		for (const s of steps) {
			for (const water of s.waters) {
				const map = w.maps.get(water.zone);
				const RACES = { Alliance: ['Human', 'Dwarf', 'Gnome', 'NightElf', 'Skyborne'], Horde: ['Orc', 'Troll', 'Tauren', 'Undead', 'Skyborne'] };
				for (const faction of ['Alliance', 'Horde'].filter((f) => RACES[f].some((r) => takes(water.only, r, f)))) {
					const key = `${map}|${water.name}|${water.near}|${faction}|${water.lvl}`;
					if (seen.has(key)) continue;
					seen.add(key);
					const pagle = (require('../tools/lib/professions/gathering/fishing').PAGLE_FISH.find((f) => water.items.length === 1 && f.item === water.items[0]) || {}).object || null;
					const own = FW.waters(w.ctx, map, faction, pagle).find((x) => x.name === water.name && x.near === water.near);
					if (!own) bad.push(`${file}: ${s.title}: ${water.zone} "${water.name}" is no water of the ${faction}'s`);
					else if (own.level > water.lvl) bad.push(`${file}: ${s.title}: ${water.zone} "${water.name}" asks level ${own.level} for the ${faction}, the line says ${water.lvl}`);
				}
			}
		}
	}
	assert.deepEqual(bad, []);
});

// Subzones with a base skill of their own (Jademir Lake, Azshara's Bay of Storms...: 425) are never offered.
test('fishing guides: no water in a subzone that loses fish below 425 (Jademir Lake, Azshara\'s coves)', { skip }, () => {
	const FW = require('../tools/lib/professions/gathering/fish-waters');
	const w = world();
	for (const [file, steps] of Object.entries(w.guides)) for (const s of steps) for (const water of s.waters) assert.ok(!['Jademir Lake', "Hetaera's Clutch", 'Bay of Storms', "Scalebeard's Cave"].includes(water.name), `${file}: ${s.title}: ${water.name}`);
	assert.equal(FW.FULL_BY_AREA[1112], 425);
});

// Every race of each side has a water for every fishing step it takes (skill and fish steps), and every water of a
// fish step gives that fish (fish-waters.js: its catches, a pool of it, or the fish's own fishing location).
const RACES = { Alliance: ['Human', 'Dwarf', 'Gnome', 'NightElf', 'Skyborne'], Horde: ['Orc', 'Troll', 'Tauren', 'Undead', 'Skyborne'] };
test('fishing guides: every race of each side has a water for every fishing step it takes', { skip }, () => {
	const FW = require('../tools/lib/professions/gathering/fish-waters');
	const { PAGLE_FISH } = require('../tools/lib/professions/gathering/fishing');
	const w = world();
	const missing = [];
	for (const [file, steps] of Object.entries(w.guides)) {
		const fishSteps = steps.filter((s) => s.waters.length || /^Fish /.test(s.title));
		assert.ok(fishSteps.length >= 5, `${file}: ${fishSteps.length} fishing steps`);
		for (const s of fishSteps) {
			for (const [faction, races] of Object.entries(RACES)) {
				for (const race of races) {
					if (!takes(s.only, race, faction)) continue;
					if (!s.waters.some((x) => takes(x.only, race, faction))) missing.push(`${file}: ${race} ${faction}: ${s.title}`);
				}
			}
			if (!s.collect || !s.collect.item || PAGLE_FISH.some((f) => f.item === s.collect.item)) continue;
			for (const x of s.waters) {
				const faction = (x.only || '').includes('Horde') ? 'Horde' : 'Alliance';
				const own = FW.waters(w.ctx, w.maps.get(x.zone), faction).find((o) => o.name === x.name && o.near === x.near);
				if (!own || !FW.bites(own, s.collect.item)) missing.push(`${file}: ${s.title}: ${x.name} (${x.zone}) gives no ${s.collect.item}`);
			}
		}
	}
	assert.deepEqual(missing, []);
});

// From where a side levels: [guide, the step's row, faction, race, level, Fishing skill, zone, x, y (Era), the zone of
// the water the nearest-first list puts first, and a zone that must not be first].
const FROM = [
	// Fitz's report: Fishing 135, level 27, Horde, at the Falfarren River in east Ashenvale.
	['fishing', /^Fish lakes and coasts until 150\b/, 'Horde', 'Orc', 27, 135, 'Ashenvale', 62.2, 71.0, 'Ashenvale', 'Orgrimmar'],
	['fishing', /^Fish lakes and coasts until 150\b/, 'Alliance', 'Dwarf', 15, 90, 'Loch Modan', 41.3, 38.8, 'Loch Modan'],
	['fishing', /^Fish lakes and coasts until 75\b/, 'Horde', 'Orc', 60, 1, 'Orgrimmar', 69.5, 29.1, 'Durotar'],
	['fishing', /^Fish lakes and coasts until 75\b/, 'Alliance', 'Human', 60, 1, 'Stormwind City', 55.0, 69.4, 'Elwynn Forest'],
	['fishing', /^Fish lakes and coasts until 300\b/, 'Horde', 'Tauren', 50, 260, 'Feralas', 74.8, 43.0, 'Feralas'],
	['fishing', /^Fish lakes and coasts until 300\b/, 'Alliance', 'NightElf', 48, 285, 'Feralas', 30.6, 43.3, 'Feralas'],
	['fishing-cooking', /^Fish \d+ Raw Bristle Whisker Catfish/, 'Horde', 'Orc', 27, 135, 'Ashenvale', 62.2, 71.0, 'Ashenvale', 'Orgrimmar'],
];
test('fishing guides: from where each side levels, the nearest water its skill and level reach is first (the Falfarren River report)', { skip }, () => {
	const { dist } = require('../tools/lib/route/geo');
	const w = world();
	for (const [file, row, faction, race, level, skill, zone, x, y, want, not] of FROM) {
		const s = w.guides[file].find((st) => row.test(st.title) && takes(st.only, race, faction) && st.waters.length);
		assert.ok(s, `${file}: ${row} for ${race} ${faction}`);
		const map = w.maps.get(zone);
		const live = map >= 1453 && map <= 1458;
		const at = w.ctx.project.point(map, x, y, live ? 'l' : 'e');
		const open = s.waters.filter((x) => takes(x.only, race, faction) && x.lvl <= level && x.skill <= skill);
		assert.ok(open.length, `${s.title}: no water for ${race} ${faction} at level ${level}, skill ${skill}`);
		const near = open
			.map((x) => ({ x, c: centre(w, x) }))
			.filter((o) => o.c.c === at.c)
			.sort((a, b) => dist(at, a.c) - dist(at, b.c));
		assert.ok(near.length, `${s.title}: no water on ${zone}'s continent`);
		assert.equal(near[0].x.zone, want, `${s.title} from ${zone}: first ${near[0].x.zone} "${near[0].x.name}"`);
		if (not) assert.notEqual(near[0].x.zone, not);
	}
});

// #4968 (georg-nikola): Nat Pagle's fish bite only at their fishing location's spots, which carry no recorded stand,
// so every water of a fish step tied at no catches and the first by name was taken: Stranglethorn's Blue Sailfin went
// to the Gurubashi Arena shore, where no Sailfin is recorded, while the reporter caught it on the coast by Grom'gol
// (31.9,32.1), the spot with the most recorded Sailfin. A water of those spots now counts that fish's recorded catches
// within reach of them (fish-waters.js recordedCatches), and the most fished comes first.
test('Nat Pagle\'s fish: a water of its fishing location counts that fish\'s recorded catches by its spots (#4968)', { skip }, () => {
	const FW = require('../tools/lib/professions/gathering/fish-waters');
	const { PAGLE_FISH } = require('../tools/lib/professions/gathering/fishing');
	const { ctx } = world();
	const f = PAGLE_FISH.find((x) => x.item === 16969);
	const s = ctx.data.objects[String(f.object)].spawns[String(f.zone)];
	const spots = (pts) => pts.map(([x, y]) => ({ pt: ctx.project.point(f.zone, x, y, s.f) }));
	const gromgol = FW.recordedCatches(ctx, f.zone, spots([[31.9, 32.1]]), f.item);
	const arena = FW.recordedCatches(ctx, f.zone, spots([[25.3, 45.2], [25.4, 49.3], [26.2, 48.5], [27, 39.7], [27.1, 40.5]]), f.item);
	assert.ok(gromgol.catches >= 6 && gromgol.people > 0, `by Grom'gol: ${JSON.stringify(gromgol)}`);
	assert.deepEqual(arena, { catches: 0, people: 0 }, 'the Gurubashi Arena shore');
});

// The committed guides, once rebuilt: every side's waters for each of Nat Pagle's fish include one where that fish is
// recorded (a stand on its line within reach of a recorded catch). Before #4968 the Blue Sailfin waters (Gurubashi
// Arena, Nek'mani Wellspring, The Vile Reef) had none.
test('fishing guides: each side\'s waters for each of Nat Pagle\'s fish include one where players caught it (#4968)', { skip }, () => {
	const W = require('../tools/lib/professions/gathering/waters');
	const { PAGLE_FISH } = require('../tools/lib/professions/gathering/fishing');
	const { dist } = require('../tools/lib/route/geo');
	const w = world();
	const bad = [];
	for (const [file, steps] of Object.entries(w.guides)) {
		for (const f of PAGLE_FISH) {
			const s = steps.find((st) => st.collect && st.collect.item === f.item);
			assert.ok(s, `${file}: no step for ${f.item}`);
			const caught = ((W.load()[f.zone] || {}).stands || []).filter((x) => (x.fish || {})[f.item]).map((x) => w.ctx.project.point(f.zone, x.x, x.y, x.f || 'e'));
			for (const faction of ['Alliance', 'Horde']) {
				const mine = s.waters.filter((x) => RACES[faction].some((r) => takes(x.only, r, faction)));
				const at = (x) => x.stands.some(([sx, sy]) => caught.some((c) => dist(c, w.ctx.project.point(f.zone, sx, sy, x.live ? 'l' : 'e')) <= 40));
				if (!mine.some(at)) bad.push(`${file}: ${s.title}: ${faction}: ${mine.map((x) => x.name).join(', ')}`);
			}
		}
	}
	assert.deepEqual(bad, []);
});

// badwater37's report (and cross-zone sweep): the third-party node-import table conflated coastal and freshwater
// fishing pools, injecting Sagefish Schools off the Barrens/Ratchet, Westfall, Darkshore and Silverpine coasts,
// Oily Blackmouth Schools in Loch Modan and Silverpine's Lordamere Lake, and Firefin/Oily Blackmouth in Stonetalon's
// Mirkfallon Lake. Fishing pools come from Forever's world DB alone: Ratchet and The Merchant Coast (y < 55) have
// Oily Blackmouth School and Floating Debris, Firefin Snapper School only south on the Barrens coast (y >= 55), and
// no bogus cross-biome pool kinds anywhere.
test('fishing pool spawns match Forever biomes: Ratchet/Barrens coast has Oily Blackmouth (no Sagefish, no Firefin off Ratchet), and no cross-biome pools in any zone (badwater37)', { skip }, () => {
	const N = require('../tools/lib/professions/gathering/nodes');
	const table = N.load();
	const ptsOf = (map, kind) => {
		const k = table.maps[String(map)] && table.maps[String(map)].kinds[kind];
		return k && k.pts ? k.pts.split(' ').filter(Boolean).map((s) => s.split(',').slice(0, 2).map(Number)) : [];
	};
	// The Barrens (1413): Oily Blackmouth off Ratchet/Merchant Coast (y < 55) and south coast; Firefin only south (y >= 55); no Sagefish.
	const barrensBlackmouth = ptsOf(1413, 'Oily Blackmouth School');
	const barrensFirefin = ptsOf(1413, 'Firefin Snapper School');
	assert.ok(barrensBlackmouth.filter(([, y]) => y < 55).length >= 18, `Oily Blackmouth off Ratchet & Merchant Coast: ${barrensBlackmouth.length}`);
	assert.ok(barrensFirefin.length > 0 && barrensFirefin.every(([, y]) => y >= 55), `Firefin only on south Barrens coast: ${JSON.stringify(barrensFirefin)}`);
	assert.deepEqual(ptsOf(1413, 'Sagefish School'), [], 'no Sagefish School on The Barrens coast');
	// Sweep: no cross-biome pools in Loch Modan, Westfall, Darkshore, Stonetalon Mountains, or Silverpine Forest.
	assert.deepEqual(ptsOf(1432, 'Oily Blackmouth School'), [], 'no Oily Blackmouth School in freshwater Loch Modan');
	assert.deepEqual(ptsOf(1436, 'Sagefish School'), [], 'no Sagefish School on Westfall coast');
	assert.deepEqual(ptsOf(1439, 'Sagefish School'), [], 'no Sagefish School on Darkshore coast');
	assert.deepEqual(ptsOf(1442, 'Firefin Snapper School'), [], 'no Firefin Snapper School in Stonetalon');
	assert.deepEqual(ptsOf(1442, 'Oily Blackmouth School'), [], 'no Oily Blackmouth School in Stonetalon');
	assert.ok(ptsOf(1421, 'Oily Blackmouth School').every(([x]) => x < 50), 'Silverpine Oily Blackmouth only on west ocean coast');
	assert.ok(ptsOf(1421, 'Sagefish School').every(([x]) => x >= 50), 'Silverpine Sagefish only in Lordamere Lake');
	// importPoints leaves fishing pools (line 356) out of third-party merges so a future rebuild cannot re-inject them.
	const kinds = new Map([['Copper Vein', { line: 186, skill: 1 }], ['Sagefish School', { line: 356, skill: 1 }]]);
	const imported = { maps: { 1413: { 'Copper Vein': [[50, 50]], 'Sagefish School': [[63.5, 38.8]] } } };
	assert.deepEqual(N.importPoints(imported, kinds), [{ map: '1413', name: 'Copper Vein', x: 50, y: 50 }]);
});

// #5958: Faldir's Cove (Arathi Highlands) is salt water: the recordings have 39 catches of 10 people there and no
// Mithril Head Trout, but below the 100 catches a water needs to speak for itself the builder took the zone's
// (fresh water) table, 60% trout, and the Fishing + Cooking guide sent players there for it.
test('fishing waters: a water with too few catches for its own table does not offer a fish its catches rule out (Faldir\'s Cove trout, #5958)', () => {
	const { fishOf } = require('../tools/lib/professions/gathering/fish-waters');
	const W = require('../tools/lib/professions/gathering/waters');
	const stands = W.load()[1417].stands.filter((s) => s.x > 29 && s.x < 34 && s.y > 80 && s.y < 82 || s.x === 29.78);
	assert.equal(stands.reduce((n, s) => n + s.catches, 0), 39, 'the cove\'s two stands');
	const fish = fishOf(1417, stands.map((s) => ({ name: 'stand', stand: s })));
	assert.equal(fish[8365], undefined, 'Mithril Head Trout was never caught there');
	assert.equal(fish[6308], undefined, 'nor Bristle Whisker Catfish, 33% of the zone\'s table');
	// A fish the catches do not contradict stays (a thin sample is no proof against a rare fish).
	const thin = [{ name: 'stand', stand: { x: 1, y: 1, people: 3, catches: 3, fish: { 3820: 3 } } }];
	assert.equal(fishOf(1417, thin)[8365], 0.601, '3 catches expect 1.8 trout: not ruled out');
});
