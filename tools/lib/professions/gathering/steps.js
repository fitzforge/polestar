'use strict';
// A gathering profession guide (Mining, Herbalism, Skinning) from its route file, the gathering form
// (tools/lib/professions/routes/<profession>.json with `"kind": "gathering"`; docs/forge/professions.md,
// "Gathering route files"). The route says what a first-timer does, in order; the gathering areas are the
// gathering planner's (build.js plan(): the subzones and open ground with the most nodes up per yard at a safe
// level, per band), so the paired guides and the crafting guides' Get steps keep the same areas. A route zone
// the planner did not pick adds its own areas, built the same way, or is reported when no safe area exists there.
//
// Steps, one action each:
//   Learn <Profession> / Train <Rank> <Profession>   train <Profession> <Rank>     { "train": "<Rank>" }
//   Buy a <tool>                     buy <tool> x1 nearest                         { "tool": <item> }
//   Turn on <tracking>               cast <spell>                                  { "track": <spell>, "name" }
//   Learn <recipe>                   learn <spell> (the trainer visit's)           { "learn": <spell> }
//   Get N <ore>                      collect … gather with the band's areas, auction { "get": <item>, "count" }
//   Go to a forge                    goto … nearest over the forges by trainers     (before a smelt)
//   Smelt N <bars>                   craft <spell> xN                              { "smelt": <spell>, "count", "to" }
//   Mine/Gather/Skin … until N       skill <Profession> N in the band's areas      { "gather": N, "zones"?, "mobs"? }
// Checked when built (the build stops): a rank before its skill or past the cap, a recipe learned before its
// skill or not learned on the first visit that could teach it, a trainer recipe that gives points left out of
// a visit, a smelt without its ore in the bags, a gather target that is no band end, a tool vendor who does not
// sell it or serve the side, a tip over TIP_MAX or one that tells the player to do something.

const { FACTIONS, zoneName, fmt } = require('./common');
const { header } = require('../../generated');
const { ZONES, HERB_NODES, MINING_NODES } = require('./tables');
const { INSTRUCTION, TIP_MAX } = require('../tips');
const { bookRead } = require('../describe');

// A node kind as a row names it: the vein or deposit word dropped, Forever's starter kinds (Wilted Peacebloom,
// Poor Copper Vein, Large Chunk of Amber) under the kind they share.
const shortNode = (n) => n.replace(/ (Mineral Vein|Vein|Deposit)$/, '').replace(/^(Wilted|Stunted|Poor|Large) /, '');
const listed = (names) => (names.length > 1 ? `${names.slice(0, -1).join(', ')} and ${names[names.length - 1]}` : names[0] || '');

const CAP = { Apprentice: 75, Journeyman: 150, Expert: 225, Artisan: 300 };
// Herbs are gathered (the word the window's own rows use: "Gather it"), never "picked".
const VERB = { Mining: 'Mine', Herbalism: 'Gather', Skinning: 'Skin' };
// A get's areas: those that give the item at least this share of their sweep's yield.
const MIN_SHARE = 0.05;
// ...and of those, per zone and side, this many by the item a second (and the zone's lowest-level one).
const GET_AREAS = 3;

// The header's last paragraph: how a gathering step's areas are chosen (build.js, areas.js).
const AREAS_NOTE = 'Each gathering step offers areas to roam with the most of what the skill can gather (the server\'s own spawns, how often each is up, and what players\' recorded gathers gave): the window lists those for your level, best first, the arrow leads to the one you pick and rests once you are in it, never among creatures two or more levels above you, and away from the other faction\'s towns and guards. Waypoints are Era-frame; a map without one (Zephras Isle) compiles live.';
// Fishing's: how its waters are chosen (fish-waters.js).
const WATERS_NOTE = "Each fishing step offers waters: the subzones and shores where players' recorded catches and the zone's fishing pools are, each with the Fishing skill from which no fish get away there (the server's base skill + 95, counting the lure the stretch puts on the pole). The window lists those your skill and level reach, nearest first and the water you stand in first; the arrow leads to the one you pick and rests once you are in it, never among creatures two or more levels above you, and away from the other faction's towns and guards. Waypoints are Era-frame; a map without one (Zephras Isle) compiles live.";

function comment(text) {
	const out = [''];
	for (const w of String(text).split(' ')) {
		const cur = out[out.length - 1];
		if (cur && cur.length + 1 + w.length > 100) out.push(w);
		else out[out.length - 1] = cur ? `${cur} ${w}` : w;
	}
	return out.map((l) => (l ? `# ${l}` : '#'));
}

// A zone's map id by its name: the gathering zone table's, else any zone of the data (the capitals' water).
function zoneId(ctx, name) {
	const id = Object.keys(ZONES).find((z) => zoneName(ctx, Number(z)) === name) || Object.keys(ctx.data.zones).find((z) => zoneName(ctx, Number(z)) === name);
	if (!id) throw new Error(`gathering route: unknown zone "${name}"`);
	return Number(id);
}

// -> { text, notes }: the guide and the route zones without a safe area (for the build's report).
function renderRoute(ctx, prof, route) {
	const B = require('./build');
	const { IMPERATIVE, stationPlaces } = require('../route');
	const P = prof.skill;
	const pq = /\s/.test(P) ? `"${P}"` : P;
	const pd = ctx.data.professionNamed(P);
	const recipes = new Map((pd.recipes || []).map((r) => [r.spell, r]));
	const itemName = (id) => (ctx.data.item(id) || {}).name || `item ${id}`;
	const errs = [];
	const notes = [];
	const bands = prof.bands ? B.plan(ctx, prof).filter((e) => e.kind === 'band') : [];

	// ------------------------------------------------------------- the route's own facts
	for (const t of route.tools || []) {
		for (const side of FACTIONS) {
			for (const v of (t.vendors || {})[side] || []) {
				const n = ctx.data.npc(v);
				const sells = ((ctx.data.item(t.item) || {}).vendors || []).includes(v);
				if (!n) errs.push(`tool ${t.item}: vendor ${v} is not in npcs.json`);
				else if (!sells) errs.push(`tool ${t.item}: ${n.name} does not sell it`);
				else if (n.faction && n.faction !== 'AH' && n.faction !== side[0]) errs.push(`tool ${t.item}: ${n.name} does not serve the ${side}`);
			}
		}
	}
	if (route.starter) {
		const q = ctx.data.quest(route.starter.quest);
		if (!q || !((q.rewards || {}).choices || []).includes(route.starter.item)) errs.push(`starter: quest ${route.starter.quest} offers no item ${route.starter.item}`);
	}

	// ------------------------------------------------------------- steps
	const out = [];
	// Fishing's tips keep the old one-line limit of 120 until its rounds' rework shortens them.
	const max = P === 'Fishing' ? 120 : TIP_MAX;
	const tipOf = (text) => {
		if (!text) return null;
		if (text.length > max) errs.push(`a tip over ${max} characters: "${text}"`);
		if (IMPERATIVE.test(text) || INSTRUCTION.test(text)) errs.push(`a tip that tells the player to do something (make it a step): "${text}"`);
		return text;
	};
	let lastKind = null;
	// A gathering step's tip names no herb or ore its row leaves out, and gives no beast levels (the row's range
	// is what the loops skin): the row says what to gather, the tip only why.
	const NODES = Object.keys(P === 'Mining' ? MINING_NODES : P === 'Herbalism' ? HERB_NODES : {}).map(shortNode);
	const step = (kind, title, tip, lines) => {
		const t = tipOf(tip);
		if (kind === 'gather' && t) {
			for (const n of new Set(NODES)) if (new RegExp(`\\b${n}\\b`).test(t) && !title.includes(n)) errs.push(`"${title}": the tip names ${n}, which the row does not`);
			if (prof.skins && /\blevel \d/.test(t)) errs.push(`"${title}": beast levels belong in the row, not the tip: "${t}"`);
		}
		out.push('', `step ${title}`, ...(t ? [`  tip ${t}`] : []), ...lines);
		lastKind = kind;
	};
	let skill = 1;
	let rank = null;
	const known = new Set((pd.recipes || []).filter((r) => r.source === 'trainer' && !(r.cost > 0) && Number(r.learnedAt) <= 1).map((r) => r.spell));
	const visits = []; // skill at each trainer visit
	let visit = null; // { skill, learned: Set }
	const closeVisit = () => {
		if (!visit) return;
		// A trainer recipe that gives points from here is learned on this visit (no second trip for it).
		for (const r of pd.recipes || []) {
			if (r.source !== 'trainer' || !(r.cost > 0) || known.has(r.spell) || !prof.trainerRecipes || !prof.trainerRecipes(r)) continue;
			if (Number(r.learnedAt) <= visit.skill && Number(r.grey) > visit.skill && (route.unused || []).indexOf(r.spell) < 0) errs.push(`${r.name} gives points from ${visit.skill} and is taught on this visit: learn it here (or list it in \`unused\` with why)`);
		}
		visits.push(visit.skill);
		visit = null;
	};
	const openVisit = () => {
		if (!visit) visit = { skill };
	};
	const stock = new Map();
	const stations = new Map();
	const stationData = { npcs: ctx.data.npcs, objects: ctx.data.objects, items: new Proxy({}, { get: (o, k) => ctx.data.item(Number(k)) }), mapFrames: ctx.data.mapFrames || ctx.data['map-frames'] || {} };
	const stationLines = (focus) => {
		if (!stations.has(focus)) stations.set(focus, stationPlaces(focus, pd, route, stationData));
		return stations.get(focus).map((s) => `  goto ${s.x},${s.y} "${focus}" map ${s.map} ${s.f === 'l' ? 'live ' : ''}nearest${s.side ? ` only ${s.side}` : ''}`);
	};
	// The areas of a band, with the route's own zones added (each for its side). A zone with its own beasts
	// (`mobs`: zone -> beast names, Skinning) gets areas over those beasts in place of the planner's there.
	const areasOf = (b, e) => {
		let areas = b.areas.map((l) => ({ ...l, factions: l.factions.slice() }));
		for (const side of FACTIONS) {
			for (const name of ((e && e.zones) || {})[side] || []) {
				const map = zoneId(ctx, name);
				const mobs = (e.mobs || {})[name];
				const raw = mobs ? require('./skinning').SKINNING_POINTS(ctx, map, b.band.from, b.band.to, mobs) : B.pointsOf(ctx, prof, map, b.band.from, b.band.to);
				const pts = B.partPoints(raw, b.from, b.to);
				if (!mobs && areas.some((l) => l.zone === map && l.factions.includes(side))) continue;
				// An area that gives no skill in the part is none (partAreas' rule: no `gain 0.0` line).
				const list = pts.length >= 2 ? B.areasFor(ctx, prof, map, pts, side).filter((a) => a.gain >= 0.05 && B.starterSafe(map, a)) : [];
				if (!list.length) {
					notes.push(`${P} ${b.from}-${b.to}: ${name} has no safe area for the ${side}${mobs ? ` on ${mobs.join(', ')}` : ''}`);
					continue;
				}
				if (mobs) {
					for (const l of areas) if (l.zone === map) l.factions = l.factions.filter((x) => x !== side);
					areas = areas.filter((l) => l.factions.length);
				}
				const starter = (a) => B.START_MAPS.has(map) && a.level <= B.STARTER_LEVEL;
				for (const a of B.zoneAreas(list, B.partLevels(prof, b), !!prof.spanLevels, starter)) areas.push({ zone: map, area: a, factions: [side], ...(starter(a) ? { starter: true } : {}) });
			}
		}
		return areas;
	};
	const bandAt = (to, from) => {
		const b = bands.filter((x) => x.to === to && x.from >= from - 0).pop() || bands.find((x) => x.to === to);
		if (!b) errs.push(`${P}: ${to} is no band end of the planner (${bands.map((x) => x.to).join(', ')})`);
		return b;
	};
	// A level step, once per level the route asks (the character's level only rises).
	let charLevel = 1;
	const reach = (n, tip) => {
		if (n <= charLevel) return;
		step('level', `Reach level ${n}`, tip, [`  level ${n}`]);
		charLevel = n;
	};
	// Fishing: each skill step's waters (fish-waters.js: subzones and shores by the stands players fished from and the
	// zone's pools, the least character level safe at each), every one of the side's zones whose water loses no fish
	// at the step's skill counting the lure the section puts on the pole (`poleLure`, a `use` of a lure: `lureItem`).
	// The lure is no step of its own: each fishing step after it carries it as a row (`use <lure> optional lure`)
	// the window shows only at the step's waters while the pole wears none (a lure lasts ten minutes: put on in town,
	// it ran out on the way).
	const F = P === 'Fishing' ? require('./fishing') : null;
	const FW = P === 'Fishing' ? require('./fish-waters') : null;
	let poleLure = 0;
	let lureItem = null;

	for (const sec of route.sections) {
		closeVisit();
		poleLure = 0;
		lureItem = null;
		out.push('', `section ${P} ${sec.from}-${sec.to}`);
		for (const e of sec.steps) {
			if (e.train) {
				const r = (pd.ranks || []).find((x) => x.name === e.train);
				if (!r) errs.push(`unknown rank ${e.train}`);
				else if (r.minSkill > skill) errs.push(`${e.train} needs skill ${r.minSkill}; the route is at ${skill}`);
				openVisit();
				rank = e.train;
				const title = e.train === 'Apprentice' ? `Learn ${P}` : `Train ${e.train} ${P}`;
				const tip = e.tip || (e.train === 'Apprentice' ? 'No character level needed.' : `Needs ${P} skill ${r.minSkill}${r.minLevel > 1 ? ` and level ${r.minLevel}` : ''}.`);
				// The rank's level gate (Forever's data: Fishing's Journeyman 10) as a goal of the step, never only a tip.
				step('train', title, tip, [...(r.minLevel > 1 ? [`  level ${r.minLevel}`] : []), `  train ${pq} ${e.train}`]);
			} else if (e.learn) {
				const r = recipes.get(e.learn);
				if (!r) {
					errs.push(`recipe ${e.learn} is not ${P}'s`);
					continue;
				}
				if (Number(r.learnedAt) > skill) errs.push(`${r.name} is taught from ${r.learnedAt}; the route is at ${skill}`);
				const earlier = visits.find((v) => v >= Number(r.learnedAt));
				if (earlier !== undefined) errs.push(`${r.name} was learnable on the visit at ${earlier}: learn it there`);
				openVisit();
				known.add(r.spell);
				step('learn', `Learn ${r.name}`, e.tip, [`  learn ${r.spell}`]);
			} else {
				closeVisit();
				if (e.tool) {
					const name = itemName(e.tool);
					step('tool', `Buy ${/s$/.test(name) ? '' : /^[aeiou]/i.test(name) ? 'an ' : 'a '}${name}`, e.tip, [`  buy ${e.tool} x1 nearest`]);
				} else if (e.track) {
					step('track', `Turn on ${e.name}`, e.tip, [`  cast ${e.track} "${e.name}"`]);
				} else if (e.get) {
					const b = bands.find((x) => x.from <= skill && skill < x.to) || bands[0];
					// The part's pool (every area of its zones), per zone and side its best GET_AREAS by the item a second
					// and its lowest-level one: the Barrens' tin areas, not the copper ones the skill ranks first.
					const { sweepSeconds } = require('./areas');
					const byZone = new Map();
					for (const l of b.pool) {
						const sweep = B.bandYield(ctx, prof, l.area.on, l.area.up);
						const all = sweep.reduce((s, x) => s + x.count, 0);
						const mine = sweep.find((x) => x.item === e.get);
						if (!mine || mine.count < all * MIN_SHARE) continue;
						const k = `${l.zone}|${l.factions.join()}`;
						if (!byZone.has(k)) byZone.set(k, []);
						byZone.get(k).push({ l, count: mine.count, rate: mine.count / sweepSeconds(prof, l.area) });
					}
					const got = [];
					for (const list of byZone.values()) {
						const best = list.slice().sort((x, y) => y.rate - x.rate).slice(0, GET_AREAS);
						const low = list.reduce((x, y) => (!x || y.l.area.level < x.l.area.level ? y : x), null);
						if (low && !best.includes(low)) best.push(low);
						got.push(...best);
					}
					const lines = B.distinctRecords(got.sort((x, y) => y.rate - x.rate).map((c) => B.areaRecord(ctx, prof, c.l, 'yield', c.count, { item: e.get }))).map((rec) => B.areaLine(ctx, rec));
					if (!lines.length) errs.push(`no ${P} area at ${skill} gives ${itemName(e.get)}`);
					stock.set(e.get, (stock.get(e.get) || 0) + e.count);
					// The guide's own material is gathered, never bought: no Auction House row, so the Materials setting
					// leaves it gathered and the Shopping list (what a player buys) never lists it.
					step('get', `${VERB[P]} ${e.count} ${itemName(e.get)}`, e.tip, [`  collect ${e.get} x${e.count} gather ${pq} ${e.rank || b.from}`, ...lines]);
				} else if (e.smelt) {
					const r = recipes.get(e.smelt);
					if (!r) {
						errs.push(`recipe ${e.smelt} is not ${P}'s`);
						continue;
					}
					if (!known.has(r.spell)) errs.push(`${r.name} is smelted before any step learns it`);
					for (const g of r.reagents) {
						const have = stock.get(g.item) || 0;
						if (have < g.count * e.count) errs.push(`${e.count} ${r.name} take ${g.count * e.count} ${itemName(g.item)}; the bags hold ${have}`);
						stock.set(g.item, have - g.count * e.count);
					}
					stock.set(r.item, (stock.get(r.item) || 0) + e.count);
					if (r.focus && lastKind !== 'smelt' && lastKind !== 'station') step('station', `Go to ${/^[aeiou]/i.test(r.focus) ? 'an' : 'a'} ${r.focus.toLowerCase()}`, null, stationLines(r.focus));
					step('smelt', `Smelt ${e.count} ${itemName(r.item)}s${e.row ? ` · ${e.row}` : ''}`, e.tip, [`  craft ${r.spell} x${e.count}`]);
					if (e.to) skill = Math.max(skill, e.to);
				} else if (e.gather && P === 'Fishing') {
					// Every water of the side whose skill (no fish lost, less the lure on the pole) the step reaches, safe at
					// the step's character levels (`waters`: { minFull, maxFull, maxLevel }); the window offers those the
					// player's skill and level reach, nearest first.
					if (rank && e.gather > CAP[rank]) errs.push(`${e.gather} is past the ${rank} cap (${CAP[rank]})`);
					// The band's waters, and each race's own starting area's (FW.homeWaters: Brightwater Lake by the Undercity).
					const waters = [...FW.startGuard(FW.pickAll(ctx, e.waters || {})), ...FW.homeWaters(ctx, e.waters || {})];
					for (const side of FACTIONS) if (!waters.some((x) => x.factions.includes(side))) errs.push(`Fishing ${skill}-${e.gather}: no safe water for the ${side}`);
					for (const { w } of waters) if (w.full - poleLure >= e.gather) errs.push(`Fishing ${skill}-${e.gather}: ${w.name} (${zoneName(ctx, w.map)}) opens only at ${w.full - poleLure}`);
					const gain = Math.round(FW.CATCHES_A_LAP * FW.perCatch(skill, e.gather) * 10) / 10;
					const lines = waters.map(({ w, factions, races }) => FW.waterLine(ctx, FW.waterRecord(ctx, w, factions, { skill: w.full - poleLure, value: gain, races })));
					step('gather', `Fish lakes and coasts until ${e.gather}`, e.tip, [...(e.how ? [`  note ${e.how}`] : []), ...lines, ...(lureItem ? [`  use ${lureItem} optional lure`] : []), `  skill ${pq} ${e.gather}`]);
					skill = e.gather;
				} else if (e.gather) {
					const b = bandAt(e.gather, skill);
					if (!b) continue;
					if (rank && e.gather > CAP[rank]) errs.push(`${e.gather} is past the ${rank} cap (${CAP[rank]})`);
					const areas = areasOf(b, e);
					const nodes = B.nodeSummary(prof, areas.flatMap((l) => l.area.on), b.from, b.to);
					// The row names what the areas gather: every kind that still gives points there (rare ones aside), or
					// for Skinning the levels of the beasts the areas hold.
					const live = nodes.filter((n) => n.color && n.color !== 'grey' && n.gain > 0);
					const lv = live.map((n) => n.level);
					const named = live.some((n) => !n.rare) ? live.filter((n) => !n.rare) : live;
					const kinds = [...new Set(named.map((n) => ({ req: n.req, name: shortNode(n.name) })).sort((a, b) => a.req - b.req || a.name.localeCompare(b.name)).map((n) => n.name))];
					const what = e.title || (prof.skins ? `beasts of level ${Math.min(...lv)}-${Math.max(...lv)}` : listed(kinds));
					// Each area's `nodes`: the kinds the row names (their spawn markers), none of the rare ones it leaves out.
					const want = { kinds: named.map((n) => n.name) };
					const lines = B.distinctRecords(areas.map((l) => B.areaRecord(ctx, prof, l, 'gain', l.area.gain, want))).map((rec) => B.areaLine(ctx, rec));
					if (!lines.length) errs.push(`no ${P} area at ${skill}-${e.gather} is safe at its markers`);
					step('gather', `${VERB[P]} ${what} until ${e.gather}`, e.tip, [...lines, `  skill ${pq} ${e.gather}`]);
					skill = e.gather;
				} else if (e.buy) {
					step('buy', `Buy ${e.count} ${e.plural || itemName(e.buy)}`, e.tip, [`  buy ${e.buy} x${e.count} nearest`]);
				} else if (e.lure) {
					// Enough lures for the section's fishing step: every catch to its end, ten minutes each.
					const next = sec.steps.slice(sec.steps.indexOf(e) + 1).find((x) => x.gather);
					if (!next) errs.push(`lure ${e.lure}: no fishing step after it in the section`);
					if (F.lureSkill(ctx, e.lure) > skill) errs.push(`lure ${e.lure} asks Fishing ${F.lureSkill(ctx, e.lure)}; the route is at ${skill}`);
					const n = F.luresFor(F.catches(skill, next ? next.gather : skill));
					step('buy', `Buy ${n} ${n > 1 ? e.plural || itemName(e.lure) : itemName(e.lure)}`, e.tip || `A lure: +${F.LURE_BONUS[e.lure]} Fishing for ten minutes.`, [`  buy ${e.lure} x${n} nearest`]);
				} else if (e.equip) {
					step('equip', `Equip the ${itemName(e.equip)}`, e.tip, [`  equip ${e.equip}`]);
				} else if (e.use) {
					// A lure counts in the section's waters' skill and goes on the pole at the water (the fishing steps' row).
					if (F && F.LURE_BONUS[e.use]) {
						poleLure = F.LURE_BONUS[e.use];
						lureItem = e.use;
					} else step('use', e.title || `Use ${/^[aeiou]/i.test(itemName(e.use)) ? 'an' : 'a'} ${itemName(e.use)}`, e.tip, [`  use ${e.use} anywhere`]);
				} else if (e.level) {
					reach(e.level, e.tip);
				} else if (e.spell) {
					// A class spell that opens the skill (Pick Lock): the class trainer, skipped once known.
					reach(e.minLevel || 1, e.levelTip);
					step('train', `Learn ${e.name}`, e.tip, [`  when !knows ${e.spell}`, ...((e.minLevel || 1) > 1 ? [`  level ${e.minLevel}`] : []), '  train class']);
				} else if (e.pick) {
					// Lockpicking: boxes to pick at their places (each object's spawns on its map, from the data); the skill
					// stops at `levelCap` times the character level, so a level step comes first where the target asks it.
					if (route.levelCap) reach(Math.ceil(e.pick / route.levelCap), `Needs level ${Math.ceil(e.pick / route.levelCap)}: the skill stops at ${route.levelCap} times it.`);
					// One step per side where the sides pick different boxes (each `at` with its `only`): the row names the
					// boxes and the place.
					const groups = new Map();
					for (const a of e.at) {
						if (!groups.has(a.only || '')) groups.set(a.only || '', []);
						groups.get(a.only || '').push(a);
					}
					for (const [only, list] of groups) {
						const lines = [];
						for (const a of list) {
							const o = ctx.data.objects[a.object];
							const s = o && o.spawns && o.spawns[String(a.map)];
							if (!s) {
								errs.push(`object ${a.object} has no spawn on map ${a.map}`);
								continue;
							}
							const pts = [...(s.pts || []), ...(s.more || [])];
							const x = pts.reduce((t, p) => t + p[0], 0) / pts.length;
							const y = pts.reduce((t, p) => t + p[1], 0) / pts.length;
							lines.push(`  goto ${fmt(x)},${fmt(y)} "${a.place}" map ${a.map}${s.f === 'l' ? ' live' : ''} r 30`);
						}
						const boxes = [...new Set(list.map((a) => a.boxes))].join(' and ');
						step('gather', `Pick the ${boxes} until ${e.pick} · ${list.map((a) => a.place).join(' or ')}`, list[0].tip || e.tip, [...(only ? [`  only ${only}`] : []), ...lines, `  skill ${pq} ${e.pick}${lines.length > 1 ? ' nearest' : ''}`]);
					}
					skill = e.pick;
				} else if (e.book) {
					// A rank taught by a book (professions.json rank `book`): buy it, then read it.
					const r = (pd.ranks || []).find((x) => x.book && x.book.item === e.book);
					if (!r) {
						errs.push(`no rank of ${P} is taught by item ${e.book}`);
						continue;
					}
					if (r.minSkill > skill) errs.push(`${r.name} needs skill ${r.minSkill}; the route is at ${skill}`);
					const read = bookRead(P, r.name);
					step('buy', `Buy ${itemName(e.book)}${e.row ? ` · ${e.row}` : ''}`, e.tip, [`  when ${read.when}`, `  buy ${e.book} x1 nearest`, `  auction ${e.book} x1`]);
					step('train', `Read ${itemName(e.book)}`, `Teaches ${r.name} ${P}: skill ${r.minSkill}, level ${r.minLevel}.`, [`  ${read.label}`, ...(r.minLevel > 1 ? [`  level ${r.minLevel}`] : []), `  train ${pq} ${r.name} "Read ${itemName(e.book)}"`]);
					rank = r.name;
				} else if (e.pagle) {
					for (const s of F.artisanSteps(ctx)) step('quest', s.title, s.tip, s.lines.map((l) => `  ${l}`));
					rank = 'Artisan';
				} else errs.push(`unknown route step ${JSON.stringify(e)}`);
			}
		}
	}
	closeVisit();
	if (errs.length) throw new Error(`${P} route (tools/lib/professions/routes/${P.toLowerCase()}.json):\n  ${errs.join('\n  ')}`);

	const L = [header('guide', 'profession gathering build', `tools/lib/professions/routes/${prof.file}.json and data/forever`), `guide forever/professions/${prof.file}`, `title ${route.title || prof.title}`, 'category Professions', ...(route.class ? [`class ${route.class}`] : []), 'coords era', `levels ${route.levels || prof.levels}`, `zone ${route.zone || prof.headerZone}`, ''];
	for (const para of route.intro || []) L.push(...comment(para), '#');
	if (VERB[P]) L.push(...comment(AREAS_NOTE));
	else if (P === 'Fishing') L.push(...comment(WATERS_NOTE));
	return { text: `${[...L, ...out].join('\n').replace(/\n+$/, '')}\n`, notes };
}

module.exports = { renderRoute };
