'use strict';
// Herbalism + Mining 1-300: one route that levels the two gathering professions together, the way players take
// them (the veins and the herbs of one place in one sweep: Copper with Peacebloom and Silverleaf in the starting
// areas, Tin with Briarthorn and Mageroyal in the next zones, Iron with Kingsblood and Liferoot, Mithril with
// Goldthorn and Firebloom, Thorium with Dreamfoil). Built by `profession gathering build` beside the single guides.
//
// Each band (PAIR.bands) names a Mining range and a Herbalism range that are gathered in the same places; a band
// splits where a common vein or herb of either profession first becomes gatherable (build.js startParts' rule), at
// the matching point of the other skill on the band's straight line. Each part is one step: one action row naming
// both targets, the areas that hold BOTH kinds (areas.js areasIn over the veins and the herbs of the part together),
// and two skill goals, Herbalism first (the `skills` header order, the guide's title), which share the areas (docs/GUIDE_FORMAT.md,
// "Gathering areas": two skill goals of two gathering professions). An area's worth is the time it takes to reach
// both targets there: the slower of the two skills sets the pace (the veins' points per sweep against the herbs'),
// so an area with herbs and no veins is no area of the step. Its `gain` is both skills' points per sweep at that
// pace, the Engine's farm ranking of the step's areas (pickFor: the points still to go over the gain, times the lap).
// The rank steps of both professions come at the points both reach their next rank's skill (50, 125, 200), so no
// points are lost at a rank cap. Smelting is left to the Mining guide: the route only gathers.

const B = require('./build');
const N = require('./nodes');
const { areasIn, rankScore, skillLevel, sweepSeconds } = require('./areas');
const { MINING_NODES, HERB_NODES, bandWeight, color } = require('./tables');
const { RACE_GROUPS } = require('./groups');
const { FACTIONS, zoneName, rankInfo } = require('./common');
const { header } = require('../../generated');
const { INSTRUCTION, TIP_MAX } = require('../tips');

const MINE = 186;
const HERB = 182;

// The guide. `bands`: { mining: [from, to], herbalism: [from, to], scope (build.js zonePicks' scope for the
// starting areas), tip } or { train: <rank> } (both professions' rank, one step each). A band's tip is said on its
// first step, the parts after it say `more`.
const PAIR = {
	file: 'herbalism-mining',
	title: 'Herbalism + Mining 1-300',
	levels: '1-60',
	zone: 'Azeroth',
	intro: [
		'Herbalism and Mining 1-300 together, for both factions: each step roams the places that hold both the veins and the herbs the two skills still learn from, so one sweep raises both. Copper grows beside Peacebloom and Silverleaf in the starting areas, Tin beside Mageroyal and Briarthorn in the next zones, Iron beside Kingsblood and Liferoot, Mithril beside Goldthorn and Firebloom, and Thorium beside Sungrass and Dreamfoil.',
		'Ranks: Apprentice of both at any level; Journeyman from skill 50, Expert from 125 and Artisan from 200, at the trainers in the capitals and the larger towns, both on one visit. The trainers in the starting areas teach only up to 75. Herbalism needs no tool; Mining needs a Mining Pick in the bags.',
		'The game tracks one kind at a time: Find Minerals shows the veins up on the minimap, and while the guide is open the map and the minimap mark where both the veins and the herbs grow. Smelting is the Mining guide\'s: this route only gathers.',
	],
	tools: [{ item: 2901, tip: 'A tool: it stays in your bags, and every vein needs it.' }],
	// Both skills keep the same targets (a row reads "until 125"): a kind of one profession opening a few points from a
	// band's start waits for the next band's (Tin at 65 comes with Briarthorn at 70; Copper is still green till then).
	bands: [
		{ mining: [1, 50], herbalism: [1, 50], scope: 'start', tip: 'Starting-area herbs and veins come back fast.', more: 'Earthroot opens at 15, more points a sweep.' },
		{ train: 'Journeyman', tips: { Herbalism: 'Needs skill 50; starting-area trainers stop at 75.', Mining: 'Needs skill 50, as Herbalism did.' } },
		{ mining: [50, 70], herbalism: [50, 70], scope: 'next', tip: 'The next zones hold more herbs and veins.' },
		{ mining: [70, 125], herbalism: [70, 125], scope: 'region', tip: 'The next zones hold Briarthorn and Tin.', more: 'Herbs outnumber veins: the veins set the pace.' },
		{ train: 'Expert', tips: { Herbalism: 'Needs skill 125; no points past 150 without it.', Mining: 'Needs skill 125, as Herbalism did.' } },
		{ mining: [125, 175], herbalism: [125, 175], scope: 'faction', tip: 'Kingsblood and Iron open at 125.', more: 'The areas get busier as both skills rise.' },
		{ mining: [175, 200], herbalism: [175, 200], scope: 'faction', tip: 'Mithril opens at 175.' },
		{ train: 'Artisan', tips: { Herbalism: 'Needs skill 200; no points past 225 without it.', Mining: 'Needs skill 200, as Herbalism did.' } },
		{ mining: [200, 230], herbalism: [200, 230], scope: 'faction', tip: 'Higher zones: their creatures ask your level.', more: 'The areas get busier as both skills rise.' },
		{ mining: [230, 275], herbalism: [230, 275], scope: 'faction', tip: 'Sungrass opens at 230.', more: 'Small Thorium opens at 245.' },
		{ mining: [275, 300], herbalism: [275, 300], scope: 'faction', tip: 'Rich Thorium opens at 275.' },
	],
	track: { spell: 2580, name: 'Find Minerals', tip: 'One kind at a time; the map marks both.' },
};

// The combined areas' knobs: Mining's (areas.js DEFAULTS, specs.js mining.areaTuning): veins are the sparse kind,
// and its levelShare (85%) is the stricter, so the herbs beside them keep to the same safety.
const CP = {
	file: PAIR.file,
	skill: 'Mining',
	stopYards: 35,
	areaTuning: { patchYards: 300, minNodes: 3, minUp: 2, mergeYards: 1200, maxSpan: 2200, tierGrowth: 0.1, levelShare: 0.85, groundShare: 0.4 },
};
// The starting areas' own cut (all ground safe at STARTER_LEVEL): veins and herbs together spread wider than veins alone,
// so patches of Mining's 300 yards take in ground a new character may not walk and no outline trims clean (Camp
// Narache had none); half-size patches keep to the valley (Red Cloud Mesa: about 6 veins and 7 herbs up at level 2).
const CP_START = { ...CP, areaTuning: { ...CP.areaTuning, patchYards: 150, mergeYards: 300, maxSpan: 600, minNodes: 2, minUp: 1 } };
// Where that cut leaves a character below STARTER_LEVEL nothing, patches a fifth smaller: Shadowglen's herbs and its
// amber lie apart, so 150-yard patches hold one kind each and only Dolanaar (level 5) kept both.
const CP_START_SMALL = { ...CP, areaTuning: { ...CP_START.areaTuning, patchYards: 120, mergeYards: 240, maxSpan: 480 } };
// An area of a step keeps at least this many of each kind up at once (a lone vein among herbs is no Mining area).
const MIN_KIND_UP = 1;
// A zone's areas per side and level (build.js ZONE_AREAS), and a starting area's own (STARTER_AREAS).
const ZONE_AREAS = 3;
const STARTER_AREAS = 3;
// Two parts closer than this on either skill are one.
const MIN_PART = 10;
// A step names (and marks) each profession's kinds that give at least this share of its leading kind's points there,
// ROW_KINDS at most: what the step is about, never every green kind the areas still hold.
const KIND_SHARE = 0.25;
const ROW_KINDS = 3;

const SPECS = () => {
	const all = require('./specs').SPECS;
	return { mining: all.find((p) => p.file === 'mining'), herbalism: all.find((p) => p.file === 'herbalism') };
};

const shortNode = (n) => n.replace(/ (Mineral Vein|Vein|Deposit)$/, '').replace(/^(Wilted|Stunted|Poor|Large) /, '');
const listed = (names) => (names.length > 1 ? `${names.slice(0, -1).join(', ')} and ${names[names.length - 1]}` : names[0] || '');
const up = (p) => (p.up === undefined ? 1 : p.up);

// The kinds under a twentieth of a profession's nodes in the band's zones (build.js rareKinds): no split of their own,
// left out of the row.
function rareOf(points) {
	const by = new Map();
	for (const p of points) by.set(p.name, (by.get(p.name) || 0) + up(p));
	const total = [...by.values()].reduce((a, b) => a + b, 0);
	return new Set([...by].filter(([, n]) => n < total / 20).map(([k]) => k));
}

// A band's parts: [{ m: [at, next], h: [at, next] }]. The cuts are the requirements of the common kinds of each
// profession inside its range, each put on the other skill along the band's straight line, rounded to 5.
function bandParts(band, mPoints, hPoints) {
	const [m0, m1] = band.mining;
	const [h0, h1] = band.herbalism;
	const toH = (m) => h0 + ((m - m0) * (h1 - h0)) / (m1 - m0);
	const toM = (h) => m0 + ((h - h0) * (m1 - m0)) / (h1 - h0);
	const r5 = (v) => Math.round(v / 5) * 5;
	const cuts = [];
	const add = (points, own) => {
		const rare = rareOf(points);
		for (const req of new Set(points.filter((p) => !rare.has(p.name)).map((p) => p.req))) {
			if (own === MINE && req > m0 && req < m1) cuts.push({ m: req, h: r5(toH(req)) });
			if (own === HERB && req > h0 && req < h1) cuts.push({ m: r5(toM(req)), h: req });
		}
	};
	add(mPoints, MINE);
	add(hPoints, HERB);
	cuts.sort((a, b) => a.m - b.m || a.h - b.h);
	const parts = [];
	let at = { m: m0, h: h0 };
	for (const c of [...cuts, { m: m1, h: h1 }]) {
		const last = c.m === m1 && c.h === h1;
		if (!last && (c.m - at.m < MIN_PART || c.h - at.h < MIN_PART || m1 - c.m < MIN_PART || h1 - c.h < MIN_PART)) continue;
		parts.push({ m: [at.m, c.m], h: [at.h, c.h] });
		at = c;
	}
	return parts;
}

// One profession's points on a map for a part [at, next) of its band (build.js partPoints' rule: those the part's
// starting skill gathers and that are not grey for it, weighted for the part), tagged with the skill line.
function linePoints(ctx, table, line, map, band, part) {
	const out = [];
	for (const p of N.nodePoints(ctx.project, { table, map, from: band[0], to: band[1] })) {
		if (p.req > part[0]) continue;
		const w = bandWeight(p.req, part[0], part[1]) * up(p);
		if (w > 0) out.push({ ...p, w, line });
	}
	return out;
}

// The part's veins and herbs on a map, one array per map and part (areas.js memoises areas per points array).
const pointCache = new Map();
function partPoints(ctx, map, band, part) {
	const key = `${map}|${part.m}|${part.h}`;
	if (!pointCache.has(key) || pointCache.get(key).ctx !== ctx) {
		const points = [...linePoints(ctx, MINING_NODES, MINE, map, band.mining, part.m), ...linePoints(ctx, HERB_NODES, HERB, map, band.herbalism, part.h)];
		pointCache.set(key, { ctx, points });
	}
	return pointCache.get(key).points;
}

// An area's worth for a part: each skill's points per sweep (`gm`, `gh`), the sweeps both take to their targets
// (the slower sets it), and from them its `gain` (both skills' points per sweep at that pace) and `score` (points a
// second of a sweep, rankScore's), or null when it lacks one of the kinds.
function worth(a, part) {
	let gm = 0;
	let gh = 0;
	let um = 0;
	let uh = 0;
	for (const p of a.on) {
		if (p.line === MINE) {
			gm += p.w;
			um += up(p);
		} else {
			gh += p.w;
			uh += up(p);
		}
	}
	if (um < MIN_KIND_UP || uh < MIN_KIND_UP || !(gm > 0) || !(gh > 0)) return null;
	const dm = part.m[1] - part.m[0];
	const dh = part.h[1] - part.h[0];
	const sweeps = Math.max(dm / gm, dh / gh);
	const gain = (dm + dh) / sweeps;
	return { ...a, gm, gh, gain, score: gain / sweepSeconds(CP, a) };
}

// The zones a band's areas come from for a side: every zone the Mining and the Herbalism guides pick for their own
// bands over the band's ranges (build.js zonePicks: the best for its start and end, each race's own zones for the
// first bands, each continent's best). [map id]
const zoneCache = new Map();
function bandZones(ctx, band, faction) {
	const key = `${band.mining}|${band.herbalism}|${faction}`;
	if (!zoneCache.has(key) || zoneCache.get(key).ctx !== ctx) {
		const S = SPECS();
		const out = new Set();
		for (const [prof, [a, b]] of [
			[S.mining, band.mining],
			[S.herbalism, band.herbalism],
		]) {
			for (const sb of prof.bands.filter((x) => x.from < b && x.to > a)) for (const z of B.zonePicks(ctx, prof, sb, faction)) out.add(z);
		}
		zoneCache.set(key, { ctx, zones: [...out].sort((x, y) => x - y) });
	}
	return zoneCache.get(key).zones;
}

// The part's areas for both factions (build.js partAreas' rule, on both kinds): per side and zone its lowest-level
// area and its best ZONE_AREAS for a character at the part's start; each starting area's own STARTER_AREAS in the
// first band; one line for both sides where their areas hold the same nodes. Best first.
// -> [{ zone, area (with gm, gh, gain, score), factions, starter? }]
function partAreas(ctx, band, part) {
	const level = Math.round((skillLevel(part.m[0]) + skillLevel(part.h[0])) / 2);
	const out = [];
	const nodes = (a) => a.on.map((p) => `${p.pt.c}|${p.pt.wx}|${p.pt.wy}|${p.name}`).sort().join(';');
	const add = (zone, a, faction, starter) => {
		const same = out.find((l) => l.zone === zone && l.area.name === a.name && l.area.near === a.near && l.area.level === a.level && Math.abs(l.area.up - a.up) < 0.05 && nodes(l.area) === nodes(a));
		if (same) {
			if (!same.factions.includes(faction)) same.factions.push(faction);
			if (starter) same.starter = true;
		} else out.push({ zone, area: a, factions: [faction], ...(starter ? { starter: true } : {}) });
	};
	const scored = (list) => list.map((a) => worth(a, part)).filter((a) => a && a.gain >= 0.05);
	for (const faction of FACTIONS) {
		const starts = new Set(RACE_GROUPS[faction].map((g) => g.start[0]));
		for (const zone of bandZones(ctx, band, faction)) {
			const pts = partPoints(ctx, zone, band, part);
			if (pts.length < 2) continue;
			const list = scored(B.areasFor(ctx, CP, zone, pts, faction)).filter((a) => B.starterSafe(zone, a));
			const starter = (a) => B.START_MAPS.has(zone) && a.level <= B.STARTER_LEVEL;
			const rest = band.scope === 'start' && B.START_MAPS.has(zone) ? list.filter((a) => !starter(a)) : list;
			for (const a of zoneAreasOf(rest.length ? rest : list, level, starter)) add(zone, a, faction, starter(a));
		}
		// A starting area's own (build.js starterAreas): the areas a character of 1 to STARTER_LEVEL may roam there.
		if (band.scope !== 'start') continue;
		for (const zone of starts) {
			const pts = partPoints(ctx, zone, band, part);
			if (pts.length < 2) continue;
			let low = scored([...B.areasFor(ctx, CP_START, zone, pts, faction, B.STARTER_LEVEL, B.STARTER_LEVEL), ...B.areasFor(ctx, CP, zone, pts, faction).filter((a) => a.level <= B.STARTER_LEVEL)]).filter((a) => B.starterSafe(zone, a));
			// Fresh copies of the points: a cut marks the points it hands out, and the cuts above took them.
			if (!low.some((a) => a.level < B.STARTER_LEVEL)) low = low.concat(scored(B.areasFor(ctx, CP_START_SMALL, zone, pts.map((p) => ({ ...p })), faction, B.STARTER_LEVEL, B.STARTER_LEVEL)).filter((a) => B.starterSafe(zone, a)));
			const pool = [];
			for (const a of low.sort((x, y) => x.level - y.level || y.score - x.score || x.name.localeCompare(y.name))) {
				if (pool.length >= STARTER_AREAS) break;
				if (!pool.some((b) => b.name === a.name && b.near === a.near && b.level === a.level)) pool.push(a);
			}
			for (const a of pool) add(zone, a, faction, true);
		}
	}
	return out.sort((x, y) => rankScore(y.area, level) - rankScore(x.area, level) || x.zone - y.zone || x.area.name.localeCompare(y.area.name));
}

// A zone's areas a step offers (build.js zoneAreas): its lowest-level one that is no starting area's own, then its
// best ZONE_AREAS for a character at `level` and at the level of the zone's best (the larger cut of a place a few
// levels up).
function zoneAreasOf(list, level, starter) {
	const best = [];
	const low = list.filter((a) => !starter(a)).reduce((a, b) => (!a || b.level < a.level || (b.level === a.level && b.score > a.score) ? b : a), null);
	if (low && low.level >= level - 10) best.push(low);
	for (const a of list
		.slice()
		.sort((x, y) => rankScore(y, level) - rankScore(x, level))
		.slice(0, ZONE_AREAS))
		if (!best.includes(a)) best.push(a);
	return best;
}

// The kinds a step is about, per profession: those of the part's areas that give points there, rare ones aside, each
// giving KIND_SHARE or more of the leading kind's points (Forever's starter variants counted with the kind they share),
// ROW_KINDS at most: { mine: [names], herb: [names] }, by requirement then name (nodeSummary's order), each as the
// game names its object. The row, its markers (`nodes`) and the window name the same kinds.
const baseKind = (n) => n.replace(/^(Wilted|Stunted|Poor) /, '').replace(/^Large (Chunk of Amber)$/, '$1');
function rowKinds(areas, part) {
	const all = areas.flatMap((l) => l.area.on);
	const out = {};
	for (const [line, key, range] of [
		[MINE, 'mine', part.m],
		[HERB, 'herb', part.h],
	]) {
		const pts = all.filter((p) => p.line === line);
		const rare = rareOf(pts.map((p) => ({ ...p, name: baseKind(p.name) })));
		const by = new Map();
		for (const p of pts) {
			const name = baseKind(p.name);
			const c = color(Math.max(range[0], p.req), p.req);
			if (!c || c === 'grey') continue;
			if (!by.has(name)) by.set(name, { name, req: p.req, gain: 0 });
			by.get(name).gain += p.w;
		}
		const live = [...by.values()];
		const common = live.filter((k) => !rare.has(k.name));
		const list = (common.length ? common : live).sort((a, b) => b.gain - a.gain);
		const top = list.length ? list[0].gain : 0;
		out[key] = list
			.filter((k) => k.gain >= top * KIND_SHARE)
			.slice(0, ROW_KINDS)
			.sort((a, b) => a.req - b.req || a.name.localeCompare(b.name))
			.map((k) => k.name);
	}
	return out;
}

// -> { text, notes, debug } (`debug`: each step's areas with each kind's nodes up and points a sweep, for review)
// `lax`: the checks' findings come back in `notes` and the guide is still written (a review run), not thrown.
function renderPairGathering(ctx, { lax = false } = {}) {
	const errs = [];
	const notes = [];
	const debug = [];
	const out = [];
	const tipOf = (text, kinds = null, title = '') => {
		if (!text) return null;
		if (text.length > TIP_MAX) errs.push(`a tip over ${TIP_MAX} characters: "${text}"`);
		if (INSTRUCTION.test(text)) errs.push(`a tip that tells the player to do something (make it a step): "${text}"`);
		// A gathering step's tip names no vein or herb its row leaves out (steps.js's rule).
		if (kinds) {
			for (const n of new Set([...Object.keys(MINING_NODES), ...Object.keys(HERB_NODES)].map(shortNode))) {
				if (new RegExp(`\\b${n}\\b`).test(text) && !title.includes(n)) errs.push(`"${title}": the tip names ${n}, which the row does not`);
			}
		}
		return text;
	};
	const step = (title, tip, lines) => out.push('', `step ${title}`, ...(tip ? [`  tip ${tip}`] : []), ...lines);
	const skill = { Mining: 1, Herbalism: 1 };
	const train = (rank, tips) => {
		for (const P of ['Herbalism', 'Mining']) {
			const r = rankInfo(ctx, P, rank);
			if (!r) {
				errs.push(`${P} has no rank ${rank}`);
				continue;
			}
			if (r.minSkill > skill[P]) errs.push(`${rank} ${P} needs skill ${r.minSkill}; the route is at ${skill[P]}`);
			const title = rank === 'Apprentice' ? `Learn ${P}` : `Train ${rank} ${P}`;
			step(title, tipOf(tips[P]), [...(r.minLevel > 1 ? [`  level ${r.minLevel}`] : []), `  train ${P} ${rank}`]);
		}
	};
	// The rank cap a skill target may not pass before the next rank is trained.
	const CAP = { Apprentice: 75, Journeyman: 150, Expert: 225, Artisan: 300 };
	let rank = null;

	// Sections are Herbalism's ranges (the `skills` header's first, as the title says it). A paired step is done by its
	// two skill goals, never by its section (Engine Own.sectionPassed): the other skill may still be short.
	out.push('', `section Herbalism 1-${PAIR.bands[0].herbalism[1]}`);
	train('Apprentice', { Mining: 'No level needed; a Zephras Isle book teaches it too.', Herbalism: 'No level needed; a Zephras Isle book teaches it too.' });
	rank = 'Apprentice';
	for (const t of PAIR.tools) {
		const vendors = (ctx.data.item(t.item) || {}).vendors || [];
		if (!vendors.length) errs.push(`tool ${t.item}: no vendor sells it`);
		step(`Buy a ${(ctx.data.item(t.item) || {}).name || `item ${t.item}`}`, tipOf(t.tip), [`  buy ${t.item} x1 nearest`]);
	}
	step(`Turn on ${PAIR.track.name}`, tipOf(PAIR.track.tip), [`  cast ${PAIR.track.spell} "${PAIR.track.name}"`]);

	let sectionOpen = true;
	for (const band of PAIR.bands) {
		if (band.train) {
			train(band.train, band.tips);
			rank = band.train;
			continue;
		}
		if (band.mining[0] !== skill.Mining || band.herbalism[0] !== skill.Herbalism) errs.push(`band ${band.mining}/${band.herbalism} starts where the route is not (Mining ${skill.Mining}, Herbalism ${skill.Herbalism})`);
		if (band.mining[1] > CAP[rank] || band.herbalism[1] > CAP[rank]) errs.push(`band ${band.mining}/${band.herbalism} passes the ${rank} cap (${CAP[rank]})`);
		if (!sectionOpen) out.push('', `section Herbalism ${band.herbalism[0]}-${band.herbalism[1]}`);
		sectionOpen = false;
		// The band's parts, cut on the kinds of every zone either side gathers in.
		const zones = [...new Set(FACTIONS.flatMap((f) => bandZones(ctx, band, f)))];
		const mAll = zones.flatMap((z) => N.nodePoints(ctx.project, { table: MINING_NODES, map: z, from: band.mining[0], to: band.mining[1] }));
		const hAll = zones.flatMap((z) => N.nodePoints(ctx.project, { table: HERB_NODES, map: z, from: band.herbalism[0], to: band.herbalism[1] }));
		bandParts(band, mAll, hAll).forEach((part, i) => {
			const areas = partAreas(ctx, band, part);
			for (const side of FACTIONS) if (!areas.some((l) => l.factions.includes(side))) errs.push(`Mining ${part.m.join('-')} / Herbalism ${part.h.join('-')}: no area for the ${side}`);
			const kinds = rowKinds(areas, part);
			// Teldrassil's Chunks of Amber are its Copper (steps.js: Forever's starter kinds under the kind they share).
			const veins = kinds.mine.map((n) => (/Chunk of Amber$/.test(n) ? 'Copper' : shortNode(n))).filter((v, k, a) => a.indexOf(v) === k);
			const herbs = kinds.herb.map(shortNode).filter((v, k, a) => a.indexOf(v) === k);
			const until = part.m[1] === part.h[1] ? `${part.h[1]}` : `Herbalism ${part.h[1]} and Mining ${part.m[1]}`;
			const title = `Gather ${listed(herbs)} and mine ${listed(veins)} until ${until}`;
			// The areas' `nodes`: the kinds the row names (their spawn markers), Forever's starter variants with them
			// (Teldrassil's Chunks of Amber are its Copper). An area holding none of the named kinds of one profession is
			// none of the step's: the window names what the areas offer, so a Tin-only area in an Iron step would put Tin
			// on the row, which the step is not about.
			const want = new Set([...kinds.mine, ...kinds.herb]);
			if (want.has('Copper Vein')) want.add('Chunk of Amber');
			for (const k of [...Object.keys(MINING_NODES), ...Object.keys(HERB_NODES)]) if (want.has(baseKind(k))) want.add(k);
			const named = areas.filter((l) => [MINE, HERB].every((line) => l.area.on.some((p) => p.line === line && want.has(p.name))));
			// Each area's `items`: what its veins give most, then what its herbs give most (the arrow's roam line and the
			// row's icon), never a share cut that can leave a mixed area with none.
			const itemsOf = (a) => [MINE, HERB].map((line) => (B.bandYield(ctx, CP, a.on.filter((p) => p.line === line), 1)[0] || {}).item).filter(Boolean);
			const recs = B.distinctRecords(
				named.map((l) => {
					const r = B.areaRecord(ctx, CP, l, 'gain', Math.round(l.area.gain * 100) / 100, { kinds: [...want] });
					if (r) r.items = itemsOf(l.area);
					return r;
				}),
			);
			if (!recs.length) errs.push(`${title}: no area is safe at its markers`);
			for (const side of FACTIONS) if (!recs.some((r) => !r.only || String(r.only).split(',').includes(side))) errs.push(`${title}: no area line for the ${side}`);
			// The band's tip on its first step, its `more` on the second only: a tip is never said twice in a row.
			step(title, tipOf(i === 0 ? band.tip : i === 1 ? band.more || null : null, true, title), [...recs.map((r) => B.areaLine(ctx, r)), `  skill Herbalism ${part.h[1]}`, `  skill Mining ${part.m[1]}`]);
			debug.push({ title, m: part.m, h: part.h, areas: areas.map((l) => ({ zone: zoneName(ctx, l.zone), name: l.area.name, near: l.area.near, lvl: l.area.level, sides: l.factions.join(','), starter: !!l.starter, um: Math.round(l.area.on.filter((p) => p.line === MINE).reduce((s, p) => s + up(p), 0) * 10) / 10, uh: Math.round(l.area.on.filter((p) => p.line === HERB).reduce((s, p) => s + up(p), 0) * 10) / 10, gm: Math.round(l.area.gm * 100) / 100, gh: Math.round(l.area.gh * 100) / 100, gain: Math.round(l.area.gain * 100) / 100, lap: Math.round(sweepSeconds(CP, l.area)) })), lines: recs.length });
			skill.Mining = part.m[1];
			skill.Herbalism = part.h[1];
		});
	}
	if (skill.Mining !== 300 || skill.Herbalism !== 300) errs.push(`the route ends at Mining ${skill.Mining}, Herbalism ${skill.Herbalism}`);
	if (errs.length && lax) notes.push(...errs.map((e) => `CHECK: ${e}`));
	else if (errs.length) throw new Error(`Herbalism + Mining (tools/lib/professions/gathering/pair-gathering.js):\n  ${errs.join('\n  ')}`);

	const comment = (text) => {
		const lines = [''];
		for (const w of String(text).split(' ')) {
			const cur = lines[lines.length - 1];
			if (cur && cur.length + 1 + w.length > 100) lines.push(w);
			else lines[lines.length - 1] = cur ? `${cur} ${w}` : w;
		}
		return lines.map((l) => `# ${l}`);
	};
	const L = [
		header('guide', 'profession gathering build', 'tools/lib/professions/gathering/pair-gathering.js and data/forever'),
		`guide forever/professions/${PAIR.file}`,
		`title ${PAIR.title}`,
		'category Professions',
		'kind profession',
		'skills Herbalism, Mining',
		'coords era',
		`levels ${PAIR.levels}`,
		`zone ${PAIR.zone}`,
		'',
	];
	for (const para of PAIR.intro) L.push(...comment(para), '#');
	L.push(...comment(AREAS_NOTE));
	return { text: `${[...L, ...out].join('\n').replace(/\n+$/, '')}\n`, notes, debug };
}

const AREAS_NOTE = "Each step offers areas to roam that hold both the veins and the herbs it gathers (the server's own spawns, how often each is up, and what players' recorded gathers gave), ranked by the time both skills take to reach the step's targets there: the window lists those for your level, best first, the arrow leads to the one you pick and rests once you are in it, never among creatures two or more levels above you, and away from the other faction's towns and guards. Waypoints are Era-frame; a map without one (Zephras Isle) compiles live.";

const GATHER_PAIR_SPECS = [{ file: PAIR.file, render: (ctx) => renderPairGathering(ctx).text }];

module.exports = { PAIR, GATHER_PAIR_SPECS, renderPairGathering, bandParts, worth, partAreas, MINE, HERB };
