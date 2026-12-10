'use strict';
// A crafting profession guide from its curated route (routes/<profession>.json; docs/forge/professions.md,
// "Route files"): the bands to craft (from, to, recipe, count, materials), the trainers of each rank's
// section, the tools and where they are sold, the forks where plans from the Auction House or a quest open
// a cheaper way, and how each material is got. The facts are checked against data/forever when the guide is
// built (checkRoute): every recipe, its reagents times the count, every trainer, vendor and quest.
//
// Steps, one action each, each with its place, its count and what finishes it (written for a player who has
// never levelled a profession):
//   Learn <Profession>            train <Profession> Apprentice (the nearest trainer)
//   Buy a <tool>                  buy <tool> x1 nearest, where the route says (at the first trainer visit)
//   Buy N <vendor good>           buy <item> xN nearest: a list's vendor goods at its first section; again in each
//                                 later group's section `when !has <item> xN` (that group's own need), for a
//                                 player who joined past the first
//   Get N <material>              the material's ways as choice rows: `collect … gather` with the gathering
//                                 guides' areas, `collect … nearest` farm spots, `auction`; sized to the
//                                 crafts up to the next trainer visit (gets of one material merge across
//                                 bands that only a recipe visit separates)
//   Train <Rank> <Profession>     train <Profession> <Rank>; a rank from a book: Buy <book> · <vendor>, Read
//                                 <book>; from a quest: Accept / Hand in <quest>; inside a dungeon: Go to
//                                 <dungeon>, Train … · <trainer> (or the trainer outside, where one is)
//   Learn <recipe>                learn <spell> npc <the section's trainers>, with every recipe a later band
//                                 of the rank uses that the skill already allows; or from plans in the bags
//   Buy <Pattern: X> · <vendor>   buy <recipe item> x1 npc <vendor>: a recipe vendors sell, before its band
//   Go to an anvil                goto … nearest over the stations of the recipe's spell focus in towns with
//                                 the profession's trainers or tool sellers (stations.json), before a craft
//                                 that needs one, unless the step before was a craft at one
//   Craft <recipe> until N        craft <spell> x<count> until N
//   Craft N <part>                craft <spell> xN: parts made for a later band, no skill; a tool the
//                                 profession makes itself (`tools` at "craft")
//   Buy <plans> at the Auction House / Hand in <quest>   the way into a fork or a quest's plans
// Tips are at most one short line of why or a heads-up (TIP_MAX), never an instruction: every action is a
// step or a goal.

const fs = require('node:fs');
const path = require('node:path');
const D = require('./describe');
const { INSTRUCTION, TIP_MAX } = require('./tips');

const DIR = path.join(__dirname, 'routes');
const SIDES = ['Alliance', 'Horde'];
const RANKS = ['Apprentice', 'Journeyman', 'Expert', 'Artisan'];
// Words that make a tip an instruction (an action belongs in a step or a goal; what to keep, in the craft's row).
const IMPERATIVE = /\b(buy|go to|learn|talk to|train|travel to|head to|visit|pick up|open|keep)\b/i;
// A station within this many yards of a trainer of the profession or a seller of its tool is the town's.
const TOWN_YARDS = 120;
// One station per this many yards (a town has one candidate).
const STATION_SPREAD = 250;
// Forever's Basic Campfire Kit: placed from the bags, it lights a cooking fire.
const CAMPFIRE_KIT = 279981;
// Stations only a camp has (a player's or a friend's, from a blueprint), never a town: a recipe that needs one
// cannot be pinned for a first-timer, so a route never crafts it.
const CAMP_STATIONS = ['Spinning Wheel', 'Loom', 'Tanning Rack', 'Sewing Machine'];

const slug = (name) => String(name).toLowerCase().replace(/[^a-z0-9]+/g, '-');

// A band's `only` (a starting area's races, or a faction): the sides it is for. Skyborne start on both.
const RACE_SIDE = { Human: 'Alliance', Dwarf: 'Alliance', Gnome: 'Alliance', NightElf: 'Alliance', Orc: 'Horde', Troll: 'Horde', Tauren: 'Horde', Undead: 'Horde', Skyborne: null };
// The races a band's `only` admits.
function onlyRaces(only) {
	const parts = String(only).split(',');
	const factions = parts.filter((x) => SIDES.includes(x));
	if (!factions.length) return parts;
	return Object.keys(RACE_SIDE).filter((r) => RACE_SIDE[r] === null || factions.includes(RACE_SIDE[r]));
}
function onlySides(only) {
	if (!only) return SIDES.slice();
	const parts = String(only).split(',');
	const factions = parts.filter((x) => SIDES.includes(x));
	if (factions.length) return factions;
	const out = new Set();
	for (const r of parts) {
		if (RACE_SIDE[r] === null) SIDES.forEach((x) => out.add(x));
		else if (RACE_SIDE[r]) out.add(RACE_SIDE[r]);
	}
	return SIDES.filter((x) => out.has(x));
}
// Two `only` conditions on one step (a band's races and a seller's faction): races and factions AND together
// (docs/GUIDE_FORMAT.md, "Conditions"); false where no character is both (Undead and Alliance).
function onlyJoin(a, b) {
	if (!a || !b || a === b) return a || b || null;
	if (SIDES.includes(b)) {
		if (!onlySides(a).includes(b)) return false;
		return String(a).split(',').some((x) => SIDES.includes(x)) ? b : `${a},${b}`;
	}
	if (SIDES.includes(a)) return onlyJoin(b, a);
	const both = String(a).split(',').filter((x) => String(b).split(',').includes(x));
	return both.length ? both.join(',') : false;
}

// The route file of a profession, or null.
function loadRoute(name) {
	const file = path.join(DIR, `${slug(name)}.json`);
	return fs.existsSync(file) ? JSON.parse(fs.readFileSync(file, 'utf8')) : null;
}

// Every band of a route, in order, with the section and fork way it is in: [{ band, section, way, fork }].
function bandsOf(route) {
	const out = [];
	const walk = (list, section, way, fork) => {
		for (const x of list) {
			if (x.fork) x.ways.forEach((w, i) => walk(w.route, section, i, x));
			else out.push({ band: x, section, way, fork });
		}
	};
	for (const s of route.sections) walk(s.route, s, null, null);
	return out;
}

// Throws on any fact the route states that the data does not bear out.
function checkRoute(route, prof, data) {
	const errs = [];
	const recipes = new Map((prof.recipes || []).map((r) => [r.spell, r]));
	const items = data.items || {};
	const npcs = data.npcs || {};
	const quests = data.quests || {};
	const sideOk = (npc, side) => !npc.faction || npc.faction === 'AH' || npc.faction === side[0];
	const sells = (vendor, item) => ((items[item] || {}).vendors || []).includes(vendor);
	// Vendors by side (`{ Alliance: [ids], Horde: [ids] }`) of `item`: each sells it and serves its side.
	const vendorsOk = (by, item, what) => {
		for (const side of SIDES) {
			for (const v of (by || {})[side] || []) {
				if (!npcs[v]) errs.push(`${what}: vendor ${v} is not in npcs.json`);
				else if (!sells(v, item)) errs.push(`${what}: ${npcs[v].name} does not sell it`);
				else if (!sideOk(npcs[v], side)) errs.push(`${what}: ${npcs[v].name} does not serve the ${side}`);
			}
		}
	};
	for (const t of route.tools || []) {
		if (t.at === 'craft') {
			if (!madeHere(prof, t.item)) errs.push(`tool ${t.item}: no ${prof.name} recipe makes it`);
		} else if (t.at === 'learn') vendorsOk(t.vendors, t.item, `tool ${t.item}`);
		else errs.push(`tool ${t.item}: \`at\` is "learn" (bought) or "craft" (made by a band), not "${t.at}"`);
	}
	// A seller standing where two zone maps overlap has a spawn on both; `npcMaps` names the zone's map it is in.
	for (const [id, map] of Object.entries(route.npcMaps || {})) {
		if (!npcs[id]) errs.push(`npcMaps: NPC ${id} is not in npcs.json`);
		else if (!(npcs[id].spawns || {})[map]) errs.push(`npcMaps: ${npcs[id].name} has no spawn on map ${map}`);
	}
	// The sides whose bands craft a recipe (a band's `only`): its item needs a vendor of each; one no band crafts, both.
	const usedBy = new Map();
	for (const { band } of bandsOf(route)) {
		const r = recipes.get(band.recipe || band.make);
		if (!r || !r.recipeItem) continue;
		const sides = usedBy.get(Number(r.recipeItem)) || new Set();
		for (const x of onlySides(band.only)) sides.add(x);
		usedBy.set(Number(r.recipeItem), sides);
	}
	for (const [item, by] of Object.entries(route.recipes || {})) {
		const what = `recipe item ${item}`;
		if (![...recipes.values()].some((r) => Number(r.recipeItem) === Number(item))) errs.push(`${what} teaches no ${prof.name} recipe`);
		const need = usedBy.get(Number(item)) || new Set(SIDES);
		for (const side of SIDES) if (need.has(side) && !((by || {})[side] || []).length) errs.push(`${what}: no ${side} vendor`);
		vendorsOk(by, Number(item), what);
		// Several sellers go to the nearest of every one the data knows: the step names them all.
		for (const side of SIDES) {
			const ids = (by || {})[side] || [];
			if (ids.length < 2) continue;
			for (const v of (items[item] || {}).vendors || []) if (npcs[v] && sideOk(npcs[v], side) && !ids.includes(v)) errs.push(`${what}: ${npcs[v].name} sells it to the ${side} too; list every seller (the step goes to the nearest)`);
		}
	}
	// Who teaches the profession: its trainers, and the NPCs of a rank from a quest (the Triage doctors teach
	// Artisan First Aid's bandages) or the sellers of a rank's book.
	const rankNpcs = (r) => SIDES.flatMap((s) => [...((r.trainers || {})[s] || []), ...(((r.quest || {}).npcs || {})[s] || []), ...(((r.book || {}).vendors || {})[s] || [])]);
	const known = new Set([...(prof.trainers ? SIDES.flatMap((s) => prof.trainers[s] || []) : []), ...(prof.ranks || []).flatMap(rankNpcs)]);
	for (const sec of route.sections) {
		if (!RANKS.includes(sec.rank)) errs.push(`section ${sec.from}-${sec.to}: unknown rank ${sec.rank}`);
		const rank = (prof.ranks || []).find((r) => r.name === sec.rank);
		// The level a rank asks: a quest's own minimum level; a book's is the route's (the data's is Classic's
		// generic one); a trainer's the data's.
		if (sec.by && sec.by.quest) {
			for (const side of SIDES) {
				const q = quests[sec.by.quest[side]];
				if (q && q.minLevel && sec.level !== q.minLevel) errs.push(`${sec.rank}: level ${sec.level}, the ${side} quest asks ${q.minLevel}`);
			}
		} else if (!(sec.by && sec.by.book) && rank && rank.minLevel && sec.level !== rank.minLevel) errs.push(`${sec.rank}: level ${sec.level}, the data says ${rank.minLevel}`);
		for (const side of SIDES) {
			for (const id of [...(sec.teachers[side] || []), ...((sec.outside || {})[side] || [])]) {
				const n = npcs[id];
				if (!n) errs.push(`${sec.rank}: trainer ${id} is not in npcs.json`);
				else if (!known.has(id)) errs.push(`${sec.rank}: ${n.name} trains no ${prof.name} in the data`);
				else if (!sideOk(n, side)) errs.push(`${sec.rank}: ${n.name} does not serve the ${side}`);
			}
		}
		if (sec.by && sec.by.book) {
			if (!rank || !rank.book || Number(rank.book.item) !== sec.by.book) errs.push(`${sec.rank}: the data has no book ${sec.by.book} for this rank`);
			for (const side of SIDES) if (!((sec.by.vendors || {})[side] || []).length) errs.push(`${sec.rank}: no ${side} seller of the book`);
			vendorsOk(sec.by.vendors, sec.by.book, `${sec.rank} book`);
		}
		if (sec.by && sec.by.quest) {
			if (!rank || !rank.quest) errs.push(`${sec.rank}: the data has no quest for this rank`);
			for (const side of SIDES) {
				const q = sec.by.quest[side];
				if (!quests[q]) errs.push(`${sec.rank}: ${side} quest ${q} is not in quests.json`);
			}
		}
		if (sec.dungeon) {
			const inside = SIDES.flatMap((s) => (rank && rank.trainers && rank.trainers[s]) || []).filter((id) => insideOnly(npcs[id]));
			if (!inside.length) errs.push(`${sec.rank}: \`dungeon\`, but no trainer of the rank stands inside a dungeon in the data`);
		}
	}
	for (const [item, side] of Object.entries(route.vendors || {}).flatMap(([i, by]) => SIDES.map((s) => [[i, by[s] || []], s]))) {
		for (const v of item[1]) if (!sells(v, Number(item[0]))) errs.push(`item ${item[0]}: ${(npcs[v] || {}).name || v} does not sell it (${side})`);
	}
	const plans = new Set(bandsOf(route).filter((x) => x.fork).flatMap((x) => x.fork.ways.flatMap((w) => w.plans || [])));
	const tools = new Set((route.tools || []).map((t) => t.item));
	const byQuest = new Set(bandsOf(route).filter((x) => (x.band.quests || []).length).map((x) => x.band.recipe || x.band.make));
	for (const { band } of bandsOf(route).filter((x) => !x.band.disenchant)) {
		const spell = band.recipe || band.make;
		const r = recipes.get(spell);
		const at = band.make ? `make ${spell}` : `${band.from}-${band.to}`;
		// `keep` is the row's short phrase after "keep" ("them for the belts"), never a sentence.
		if (band.keep && !/^[a-z0-9][^.:;]{0,39}$/.test(band.keep)) errs.push(`${at}: \`keep\` "${band.keep}" is the row's phrase after "keep" ("them for the belts"): lower case, at most 40 characters, no sentence`);
		if (!r) {
			errs.push(`${at}: recipe ${spell} is not ${prof.name}'s`);
			continue;
		}
		const want = {};
		for (const g of r.reagents || []) want[g.item] = g.count * band.count;
		const got = band.mats || {};
		for (const k of new Set([...Object.keys(want), ...Object.keys(got)])) {
			if (want[k] !== got[k]) errs.push(`${at} ${r.name}: ${band.count} crafts take ${want[k] || 0} of item ${k}, the route says ${got[k] || 0}`);
		}
		if (band.recipe && Number(r.learnedAt) > band.from) errs.push(`${at} ${r.name}: learned at ${r.learnedAt}, after the band starts`);
		if (band.recipe && Number(r.grey) > 0 && Number(r.grey) <= band.from && !(route.colours || {})[spell]) errs.push(`${at} ${r.name}: grey at ${r.grey} in the data; give its colour in \`colours\` with the evidence`);
		if (r.focus && CAMP_STATIONS.includes(r.focus)) errs.push(`${at} ${r.name}: needs a ${r.focus}, which only a camp has (no town has one), so no step can lead a player to it`);
		for (const t of r.tools || []) if (!tools.has(t)) errs.push(`${at} ${r.name}: needs tool ${t}, which \`tools\` does not list`);
		const item = Number(r.recipeItem) || 0;
		if (item && !(route.recipes || {})[item] && !plans.has(item) && !byQuest.has(spell) && !(route.taught || []).includes(spell)) errs.push(`${at} ${r.name}: taught by item ${item}; list its vendors in \`recipes\`, its quest in the band, the plans in a fork, or the spell in \`taught\``);
		for (const q of band.quests || []) if (!quests[q]) errs.push(`${at}: quest ${q} is not in quests.json`);
		for (const k of Object.keys(got)) {
			const ways = (route.materials || {})[k];
			if (!ways && !recipes.has(madeHere(prof, Number(k)))) errs.push(`${at}: material ${k} has no ways in \`materials\``);
			if (ways && ways.includes('auction') && (items[k] || {}).bop) errs.push(`material ${k} binds when picked up: no Auction House way`);
			if (ways && ways.includes('vendor') && !((items[k] || {}).vendors || []).length) errs.push(`material ${k}: no vendor sells it`);
		}
	}
	checkSpecs(route, prof, data, errs);
	checkWays(route, data, errs);
	if (errs.length) throw new Error(`${prof.name} route (tools/lib/professions/routes/${slug(prof.name)}.json):\n  ${errs.join('\n  ')}`);
}

// A choice's words: one short line, no colon or parenthesis (a sub-line is a fact, never a second label). 32
// characters keep a row's line on one line beside its Guide me at the window's default width (340 px); the note
// under the choice (its own text column, no button) keeps to two lines there at SPEC_NOTE_MAX.
const SPEC_LINE_MAX = 32;
const SPEC_NOTE_MAX = 72;
// The kinds of a specialisation's step entries (docs/forge/professions.md, "Specialisations").
const SPEC_ENTRY = ['accept', 'turnin', 'complete', 'use', 'get', 'make', 'level'];

// `specs`: the specialisation choices of a route, each a choice step at `at` and every option's own steps
// (docs/forge/professions.md, "Specialisations"). Pushes onto `errs` every fact the data does not bear out.
function checkSpecs(route, prof, data, errs) {
	const { specList } = require('../dsl/when');
	const recipes = new Map((prof.recipes || []).map((r) => [r.spell, r]));
	const npcs = data.npcs || {};
	const quests = data.quests || {};
	const items = data.items || {};
	const spells = new Set((route.specs || []).flatMap((b) => (b.options || []).map((o) => o.spell)));
	const line = (what, text) => {
		if (typeof text !== 'string' || !text) errs.push(`${what}: missing`);
		else if (text.length > SPEC_LINE_MAX) errs.push(`${what}: over ${SPEC_LINE_MAX} characters: "${text}"`);
		else if (/[:()]/.test(text)) errs.push(`${what}: no colon or parenthesis: "${text}"`);
	};
	for (const [bi, b] of (route.specs || []).entries()) {
		const at = `specs[${bi}]`;
		if (!b.title) errs.push(`${at}: no title`);
		if (!Number.isFinite(b.at)) errs.push(`${at}: \`at\` is the skill the choice comes at`);
		line(`${at} skip`, b.skip);
		if (b.note && b.note.length > SPEC_NOTE_MAX) errs.push(`${at} note: over ${SPEC_NOTE_MAX} characters`);
		if (b.requires && !spells.has(b.requires)) errs.push(`${at}: requires ${b.requires}, no option of this route`);
		const opts = b.options || [];
		if (opts.length < 2) errs.push(`${at}: a choice of two options or more`);
		const list = opts.length ? specList(opts[0].spell) : null;
		for (const o of opts) {
			const oat = `${at} spec ${o.spell}`;
			if (!list || !list.some(([s]) => s === o.spell)) errs.push(`${oat}: not one choice with spec ${opts[0].spell} (tools/lib/dsl/when.js SPECS)`);
			line(`${oat} gives`, o.gives);
			for (const side of SIDES) {
				const n = npcs[(o.npc || {})[side]];
				if (!n) errs.push(`${oat}: no ${side} giver in npcs.json`);
				else if (n.faction && n.faction !== 'AH' && n.faction !== side[0]) errs.push(`${oat}: ${n.name} does not serve the ${side}`);
			}
			// What the option's steps have made or got so far on each side, for the reagents of each make.
			const haves = { Alliance: new Map(), Horde: new Map() };
			for (const [ei, e] of (o.steps || []).entries()) {
				const eat = `${oat} step ${ei + 1}`;
				const kind = SPEC_ENTRY.find((k) => e[k] !== undefined);
				if (!kind) {
					errs.push(`${eat}: one of ${SPEC_ENTRY.join(', ')}`);
					continue;
				}
				if (e.at !== undefined && !Number.isFinite(e.at)) errs.push(`${eat}: \`at\` is a skill`);
				if (e.only && !SIDES.includes(e.only)) errs.push(`${eat}: only Alliance or Horde`);
				// A step's tip is a tip (TIP_MAX, and the build's tip rules when it is written), not a choice's line.
				if (e.tip && e.tip.length > TIP_MAX) errs.push(`${eat} tip: over ${TIP_MAX} characters: "${e.tip}"`);
				if (e.unless && !(Array.isArray(e.unless) && e.unless.length === 2 && items[e.unless[0]] && e.unless[1] > 0)) errs.push(`${eat}: \`unless\` is [item, count]`);
				if (e.when && !(Array.isArray(e.when) && e.when.every((w) => typeof w === 'string'))) errs.push(`${eat}: \`when\` is a list of predicates`);
				const sides = e.only ? [e.only] : SIDES;
				const add = (item, n) => {
					for (const s of sides) haves[s].set(item, Math.max(0, (haves[s].get(item) || 0) + n));
				};
				const least = (item) => Math.min(...sides.map((s) => haves[s].get(item) || 0));
				if (kind === 'accept' || kind === 'turnin' || kind === 'complete') {
					const q = quests[e[kind]];
					if (!q) errs.push(`${eat}: quest ${e[kind]} is not in quests.json`);
					// A hand-in takes the items it asks for (the Pledge's signed copy comes from its `use`).
					else if (kind === 'turnin') {
						for (const ob of q.objectives || []) {
							if (ob.type !== 'item' || o.steps.some((x) => x.use !== undefined && x.quest === e.turnin)) continue;
							if (least(ob.id) < ob.count) errs.push(`${eat}: ${q.title} asks for ${ob.count} of item ${ob.id}; the steps before get or make ${least(ob.id)}`);
							add(ob.id, -ob.count);
						}
					} else if (kind === 'complete') {
						// Its objectives done where the quest says (a boss's insignia): the items are in the bags.
						for (const ob of q.objectives || []) if (ob.type === 'item') add(ob.id, ob.count);
					}
				} else if (kind === 'use') {
					if (!items[e.use]) errs.push(`${eat}: item ${e.use} is not in items.json`);
					if (!quests[e.quest]) errs.push(`${eat}: the use is for quest ${e.quest}, not in quests.json`);
				} else if (kind === 'get') {
					if (!items[e.get] && !(prof.materials || {})[e.get]) errs.push(`${eat}: item ${e.get} is not in items.json`);
					if (!((e.ways || (route.materials || {})[e.get]) || []).length) errs.push(`${eat}: item ${e.get} has no ways (\`ways\` or \`materials\`)`);
					if (!(e.count > 0)) errs.push(`${eat}: a count`);
					add(e.get, e.count);
				} else if (kind === 'make') {
					const r = recipes.get(e.make);
					if (!r) {
						errs.push(`${eat}: recipe ${e.make} is not ${prof.name}'s`);
						continue;
					}
					if (!(e.count > 0)) errs.push(`${eat}: a count of items`);
					if (!['trainer', 'item', 'quest', 'known'].includes(e.learn || 'trainer')) errs.push(`${eat}: learn is trainer, item, quest or known`);
					if (e.learn === 'item' && r.recipeItem && !(route.recipes || {})[r.recipeItem] && !e.inBags) errs.push(`${eat}: ${r.name} is taught by item ${r.recipeItem}; list its vendors in \`recipes\` or mark it \`inBags\``);
					const crafts = Math.ceil(e.count / (r.itemCount || 1));
					for (const g of r.reagents || []) {
						const n = g.count * crafts;
						if (least(g.item) < n) errs.push(`${eat} ${r.name}: ${crafts} crafts take ${n} of item ${g.item}; the steps before get or make ${least(g.item)}`);
						add(g.item, -n);
					}
					add(r.item, crafts * (r.itemCount || 1));
				}
			}
		}
	}
}

// A way's label and the line under it: one line each (a way's row has no Guide me beside it, so a little longer
// than a specialisation's).
const WAY_LINE_MAX = 40;

// `ways`: the route's choice of ways, asked before its first section (docs/forge/professions.md, "Ways"), and the
// forks whose ways are its options (`way` on each); bands' `only` (a starting area's races or a faction). Pushes
// onto `errs` every fact that does not hold.
function checkWays(route, data, errs) {
	const { WAY_RE } = require('../dsl/when');
	const items = data.items || {};
	const keys = new Set();
	const c = route.ways;
	if (c) {
		if (!c.title) errs.push('ways: no title');
		if (c.note && c.note.length > SPEC_NOTE_MAX) errs.push(`ways note: over ${SPEC_NOTE_MAX} characters`);
		if (!((c.options || []).length >= 2)) errs.push('ways: a choice of two ways or more');
		for (const o of c.options || []) {
			const at = `ways ${o.way}`;
			if (!WAY_RE.test(o.way || '')) errs.push(`${at}: a key of lower-case letters, digits and -, a letter first`);
			if (keys.has(o.way)) errs.push(`${at}: twice`);
			keys.add(o.way);
			for (const [k, text] of [['label', o.label], ['gives', o.gives]]) {
				if (typeof text !== 'string' || !text) errs.push(`${at} ${k}: missing`);
				else if (text.length > WAY_LINE_MAX) errs.push(`${at} ${k}: over ${WAY_LINE_MAX} characters: "${text}"`);
				else if (/[:()]/.test(text)) errs.push(`${at} ${k}: no colon or parenthesis: "${text}"`);
			}
			if (o.item !== undefined && !items[o.item]) errs.push(`${at}: item ${o.item} is not in items.json`);
		}
	}
	for (const sec of route.sections) {
		for (const x of sec.route) {
			if (!x.fork) continue;
			const ways = x.ways.map((w) => w.way).filter((w) => w !== undefined);
			if (!ways.length) continue;
			if (ways.length !== x.ways.length) errs.push(`${sec.rank}: fork "${x.fork}": every way names its \`way\`, or none does`);
			if (!c) errs.push(`${sec.rank}: fork "${x.fork}" names ways, but the route has no \`ways\` choice`);
			for (const k of keys) if (!ways.includes(k)) errs.push(`${sec.rank}: fork "${x.fork}" has no way ${k}`);
			for (const k of ways) if (!keys.has(k)) errs.push(`${sec.rank}: fork "${x.fork}": way ${k} is not one of the route's \`ways\``);
		}
	}
	for (const { band, section } of bandsOf(route)) {
		if (band.only === undefined) continue;
		const bad = String(band.only).split(',').filter((x) => !SIDES.includes(x) && !Object.hasOwn(RACE_SIDE, x));
		if (bad.length || !onlySides(band.only).length) errs.push(`${section.rank} ${band.from}-${band.to}: \`only\` "${band.only}" is a faction or a list of races`);
	}
}

// An NPC who stands only inside a dungeon (no spawn on an outdoor map: Annora in Uldaman).
function insideOnly(npc) {
	return !!npc && (npc.instances || []).length > 0 && !Object.keys(npc.spawns || {}).length;
}

// The recipe of this profession that makes `item` (a grinding stone), or undefined. A material the route gets
// (`materials`: Mote of Magic, which Dust to Motes could make) is not one of its parts.
function madeHere(prof, item, route) {
	if (route && (route.materials || {})[item]) return undefined;
	const r = (prof.recipes || []).find((x) => x.item === item);
	return r ? r.spell : undefined;
}

// World yards of a zone point: [continent, x, y], or null on a map without a frame.
function worldOf(frames, map, x, y, f) {
	const fr = (f === 'l' ? frames.forever : frames.era)?.[map] || frames.era?.[map];
	if (!fr) return null;
	return [fr.c, fr.top + ((fr.bottom - fr.top) * y) / 100, fr.left + ((fr.right - fr.left) * x) / 100];
}

// Zone coordinates [x, y] of a world point on `map`, or null if outside [0, 100] or on another continent.
function zoneOf(frames, map, w, f) {
	const fr = (f === 'l' ? frames.forever : frames.era)?.[map] || frames.era?.[map];
	if (!fr || fr.c !== w[0]) return null;
	const x = ((w[2] - fr.left) / (fr.right - fr.left)) * 100;
	const y = ((w[1] - fr.top) / (fr.bottom - fr.top)) * 100;
	if (x < 0 || x > 100 || y < 0 || y > 100) return null;
	return [Math.round(x * 10) / 10, Math.round(y * 10) / 10];
}

const CITY_MAPS = new Set([1453, 1454, 1455, 1456, 1457, 1458]);

// The stations of a spell focus a profession's player is sent to: one per town that has a trainer of the
// profession or a seller of one of its tools, each for the factions that town serves.
// -> [{ map, x, y, f, side: 'Alliance'|'Horde'|null }]
function stationPlaces(focus, prof, route, data) {
	const ids = require('./stations').load()[focus];
	if (!ids) throw new Error(`no stations of "${focus}" in tools/lib/professions/stations.json (profession stations)`);
	const frames = data.mapFrames || {};
	const npcs = data.npcs || {};
	const anchors = [];
	const trainerIds = new Set([...SIDES.flatMap((s) => (prof.trainers || {})[s] || []), ...(prof.ranks || []).flatMap((r) => SIDES.flatMap((s) => (r.trainers || {})[s] || []))]);
	const toolIds = new Set((route.tools || []).flatMap((t) => (data.items[t.item] || {}).vendors || []));
	for (const id of new Set([...trainerIds, ...toolIds])) {
		const n = npcs[id];
		for (const [map, s] of Object.entries((n && n.spawns) || {})) {
			for (const p of s.pts || []) {
				const w = worldOf(frames, map, p[0], p[1], s.f);
				if (w) anchors.push({ w, faction: n.faction || 'AH', map: Number(map) });
			}
		}
	}
	const found = [];
	for (const id of ids) {
		const o = (data.objects || {})[id];
		for (const [map, s] of Object.entries((o && o.spawns) || {})) {
			for (const p of s.pts || []) {
				const w = worldOf(frames, map, p[0], p[1], s.f);
				if (!w) continue;
				const near = anchors.filter((a) => a.w[0] === w[0] && Math.hypot(a.w[1] - w[1], a.w[2] - w[2]) <= TOWN_YARDS);
				if (!near.length) continue;
				const f = new Set(near.map((a) => a.faction));
				const side = f.has('A') && !f.has('H') ? 'Alliance' : f.has('H') && !f.has('A') ? 'Horde' : null;
				const sf = s.f === 'l' ? 'l' : 'e';
				let m = Number(map);
				let x = Math.round(p[0] * 10) / 10;
				let y = Math.round(p[1] * 10) / 10;
				// An object whose spawn sits on an outer zone map (e.g. Undercity anvils stored on Tirisfal
				// Glades 1420) but whose nearby town trainers are in a capital city projects onto the city map.
				if (!CITY_MAPS.has(m)) {
					const city = near.find((a) => CITY_MAPS.has(a.map));
					if (city) {
						const pt = zoneOf(frames, city.map, w, sf);
						if (pt) {
							m = city.map;
							[x, y] = pt;
						}
					}
				}
				found.push({ map: m, x, y, f: sf, side, w, near: near.length });
			}
		}
	}
	// One per town: the station with the most of its town's trainers and sellers near it.
	// Prefer capital city maps over outer-zone projections (e.g. Undercity 1458 over Tirisfal 1420).
	found.sort((a, b) => b.near - a.near || (CITY_MAPS.has(b.map) - CITY_MAPS.has(a.map)) || a.map - b.map || a.x - b.x || a.y - b.y);
	const kept = [];
	for (const s of found) if (!kept.some((k) => k.w[0] === s.w[0] && Math.hypot(k.w[1] - s.w[1], k.w[2] - s.w[2]) < STATION_SPREAD)) kept.push(s);
	kept.sort((a, b) => a.map - b.map || a.x - b.x || a.y - b.y);
	return kept.map(({ map, x, y, f, side }) => ({ map, x, y, f, side }));
}

function routeGuide(name, data, opts = {}) {
	const { itemAreas } = require('./guide');
	const profs = data.professions || {};
	const prof = Object.values(profs).find((p) => p && String(p.name).toLowerCase() === String(name).toLowerCase());
	const route = opts.route || loadRoute(prof.name);
	checkRoute(route, prof, data);
	const P = prof.name;
	const pq = /\s/.test(P) ? `"${P}"` : P;
	const recipes = new Map((prof.recipes || []).map((r) => [r.spell, r]));
	const items = data.items || {};
	const mats = prof.materials || {};
	const itemName = (id) => (mats[id] || items[id] || {}).name || `item ${id}`;
	// "54 Empty Vials", "9 Silverleaf": a herb, ore or fish the data gathers is a mass noun (D.items).
	const countOf = (n, id) => {
		const g = (mats[id] || {}).gather || (items[id] || {}).gather || {};
		return D.items(n, itemName(id), !!(g.herb || g.mine || g.fishing));
	};
	const recipeName = (spell) => recipes.get(spell).name;
	const quests = data.quests || {};
	const mines = (profs[186] || {}).recipes || [];
	// A recipe the data marks as from an item that trainers teach (`taught`).
	const taught = (r) => (route.taught || []).includes(r.spell);
	const tipOf = (text) => {
		if (!text) return null;
		if (text.length > TIP_MAX) throw new Error(`${P}: a tip over ${TIP_MAX} characters: "${text}"`);
		if (IMPERATIVE.test(text) || INSTRUCTION.test(text)) throw new Error(`${P}: a tip that tells the player to do something (make it a step): "${text}"`);
		return text;
	};
	const stations = new Map();
	const stationLines = (focus) => {
		if (!stations.has(focus)) stations.set(focus, stationPlaces(focus, prof, route, data));
		return stations.get(focus).map((s) => `  goto ${s.x},${s.y} "${focus}" map ${s.map} ${s.f === 'l' ? 'live ' : ''}nearest${s.side ? ` only ${s.side}` : ''}`);
	};
	const article = (w) => (/^[aeiou]/i.test(w) ? 'an' : 'a');

	// ---------------------------------------------------------------- material ways
	// The gathering areas that give `item`: { skill, prof, lines }, or null. A bar Mining smelts takes the areas of
	// its ore (Bronze Bar: the scarcer of Copper and Tin; Steel Bar: Iron Ore, the Coal bought).
	// Where an item is gathered: the `gather` of any profession's materials table (an ore is Mining's).
	const mined = (id) => Object.values(profs).some((p) => (((p.materials || {})[id] || {}).gather || {}).mine);
	const areasFor = (item) => {
		const m = mats[item] || {};
		const it = items[item] || {};
		const name = m.name || it.name || '';
		const g = m.gather || it.gather || {};
		if (g.herb) {
			const l = itemAreas(data, item);
			return l && { ...l, prof: 'Herbalism' };
		}
		if (g.mine) {
			const l = itemAreas(data, item);
			return l && { ...l, prof: 'Mining' };
		}
		if (/(Leather|Hide|Scale|Leather Scraps)$/.test(name)) {
			const l = itemAreas(data, item);
			return l && { ...l, prof: 'Skinning' };
		}
		const smelt = mines.find((r) => r.item === item);
		if (!smelt) return null;
		const tries = [];
		for (const rg of smelt.reagents || []) {
			const ore = mined(rg.item) ? rg.item : null;
			if (ore) {
				tries.push({ ore, per: (smelt.itemCount || 1) / rg.count, rank: smelt.learnedAt || 1 });
				continue;
			}
			const sub = mines.find((r) => r.item === rg.item);
			const subOre = sub && (sub.reagents || []).find((x) => mined(x.item));
			if (subOre) tries.push({ ore: subOre.item, per: ((smelt.itemCount || 1) / rg.count) * ((sub.itemCount || 1) / subOre.count), rank: Math.max(smelt.learnedAt || 1, sub.learnedAt || 1) });
		}
		const found = tries.map((t) => ({ t, l: itemAreas(data, t.ore, t.per) })).filter((x) => x.l);
		if (!found.length) return null;
		found.sort((a, b) => a.l.lines.length - b.l.lines.length || a.t.ore - b.t.ore);
		const { t, l } = found[0];
		return { lines: l.lines, skill: Math.max(l.skill, t.rank), prof: 'Mining', smelt };
	};
	// The goal lines of a Get step: the ways of `materials`, in order.
	const getLines = (item, count) => {
		const ways = route.materials[item];
		const out = [];
		for (const way of ways) {
			if (way === 'gather') {
				const l = areasFor(item);
				if (!l) throw new Error(`${P}: no gathering area gives ${itemName(item)}`);
				// Areas of one faction only (Blindweed: a Horde zone): the other faction buys it.
				const sides = new Set(l.lines.flatMap((x) => (/ only (Alliance|Horde)\b/.exec(x) || [null, 'Alliance', 'Horde']).slice(1).filter(Boolean)));
				out.push(`  collect ${item} x${count} gather ${l.prof} ${l.skill}${sides.size === 1 ? ` only ${[...sides][0]}` : ''}`, ...l.lines);
			} else if (way === 'drop') {
				const f = data.farmable ? data.farmable(item) : null;
				const lv = D.CLOTH_LEVELS[itemName(item)];
				const lo = f ? Math.min(...SIDES.map((s) => f[s]).filter((x) => x != null)) : null;
				if (!lv && !(f && Number.isFinite(lo))) throw new Error(`${P}: no farm spot for ${itemName(item)}`);
				const levels = lv ? `${lv[0]}-${lv[1]}` : `${lo}-${Math.max(lo + 1, f.top || 0)}`;
				out.push(`  collect ${item} x${count} nearest gather levels ${levels}`);
			} else if (way === 'auction') {
				out.push(`  auction ${item} x${count}`);
			} else if (way === 'disenchant') {
				// The disenchant way: green armour of these "Requires Level"s breaks into it (the window's row).
				const t = D.disenchantLevels(itemName(item));
				if (!t) throw new Error(`${P}: ${itemName(item)} is not a disenchanted material`);
				out.push(`  collect ${item} x${count} anywhere gather Enchanting 1 levels ${t.min}-${t.max}`);
			} else if (way === 'vendor') {
				out.push(`  buy ${item} x${count} nearest`);
			} else throw new Error(`${P}: unknown way "${way}" for ${itemName(item)}`);
		}
		return out;
	};

	// ---------------------------------------------------------------- walk
	const out = [];
	const blocks = []; // { kind, lines, when, band?, items? } for pairs.js
	const segments = [];
	const materials = [];
	let when = []; // the current fork way's `when` lines
	let lastKind = null;
	let forks = 0;
	let curWay = null; // the fork way a step is on ("<fork>:<way>"), for pairs.js
	let curOnly = null; // the `only` of the bands being written (a starting area's races, a faction)
	let lastFocus = null;
	const step = (kind, title, { tip, lines = [], extra = {}, also = [], only = null } = {}) => {
		const t = tipOf(tip);
		// The band's characters and the step's own (a seller of one faction): a step no character is both of is none.
		const who = onlyJoin(curOnly, only);
		if (who === false) return;
		const text = [`step ${title}`, ...[...when, ...also].map((w) => `  when ${w}`), ...(who ? [`  only ${who}`] : []), ...(t ? [`  tip ${t}`] : []), ...lines];
		out.push('', ...text);
		blocks.push({ kind, title, lines: text, when: [...when, ...also], way: curWay, only: who, group: curOnly, ...extra });
		lastKind = kind;
		if (kind !== 'craft' && kind !== 'station') lastFocus = null;
	};
	// A band's steps after its gets: the recipe (a quest's plans after the hand-in), the quests, the craft. A
	// fork way keyed on plans in the bags holds on each recipe known once it is learned (`afterLearn`: spell ->
	// the `when` line it replaces and its replacement).
	const afterLearn = new Map();
	const bandSteps = (b, sec) => {
		catchUps(b, sec);
		const spell = b.recipe || b.make;
		const fromQuest = recipes.get(spell).recipeItem && (b.quests || []).length;
		if (!fromQuest) learnStep(b, sec);
		questSteps(b, sec);
		if (fromQuest) learnStep(b, sec);
		if (afterLearn.has(spell)) {
			const [from, to] = afterLearn.get(spell);
			when = when.map((w) => (w === from ? to : w));
			afterLearn.delete(spell);
		}
		craftStep(b, sec);
	};
	const learned = new Set();
	const done = new Set(); // quests handed in on every way so far
	const maybe = new Set(); // ... on some ways
	const stock = new Map(); // parts made earlier (grinding stones)
	const tools = new Set();
	const bought = new Map(); // recipe item -> the section of its last Buy step
	let level = 1;
	let skill = 1; // the skill the route has reached
	// Each section's bands outside forks, in order (learns are batched over them).
	const secBands = new Map(route.sections.map((s) => [s, bandsOf({ sections: [s] }).filter((x) => x.way === null && !x.band.disenchant).map((x) => x.band)]));
	const npcName = (id) => ((data.npcs || {})[id] || {}).name || `NPC ${id}`;
	// A pinned NPC (a seller, a rank's trainer), on its own zone's map where two maps overlap (`npcMaps`).
	const npcPin = (id) => `npc ${id}${(route.npcMaps || {})[id] ? ` map ${route.npcMaps[id]}` : ''}`;
	const orList = (xs) => (xs.length <= 1 ? xs.join('') : `${xs.slice(0, -1).join(', ')} or ${xs[xs.length - 1]}`);
	// "plans", "pattern", "recipe", "formula", "schematic", "manual": what a recipe item is called.
	const itemKind = (id) => {
		const m = /^(Plans|Pattern|Recipe|Formula|Schematic|Manual)\b/.exec(itemName(id));
		return m ? m[1].toLowerCase() : 'recipe';
	};
	// Something sold by vendors of each side, bought at one of them: one step when both sides share the vendors,
	// else one per side. A single vendor is pinned; several go to the nearest seller.
	const sellerSteps = (kind, item, by, opts = {}) => {
		const key = (s) => [...(by[s] || [])].sort((a, b) => a - b).join();
		const pin = npcPin;
		const one = (ids, only) => step(kind, `Buy ${itemName(item)} · ${orList(ids.map(npcName))}`, { ...opts, only, lines: [`  buy ${item} x1 ${ids.length === 1 ? pin(ids[0]) : 'nearest'}`] });
		if (key('Alliance') === key('Horde')) one(by.Alliance);
		// A side with no seller (a recipe only one side's bands craft) gets no step.
		else for (const s of SIDES) if ((by[s] || []).length) one(by[s], s);
	};
	// A recipe taught by an item a vendor sells: bought on the trip before its first craft, and again before its
	// use in a later section (the engine passes the section of the earlier buy once the skill is past it; #5299).
	const recipeBuy = (r) => {
		const by = (route.recipes || {})[r.recipeItem];
		if (!by || bought.get(r.recipeItem) === sectionNo()) return;
		bought.set(r.recipeItem, sectionNo());
		sellerSteps('recipe', r.recipeItem, by, { tip: by.note || null, also: [`!knows ${r.spell}`] });
	};
	// A recipe item used from the bags: done when its spell is cast, and the step it is in holds only while the
	// recipe is unknown (`!knows`), so a player who knows it never sees the row.
	const useLines = (r) => [`  use ${r.recipeItem}`];
	// Where each recipe was first learned ({ sec, skill, lines }) and the section a repeat of it is in: a player
	// who loads the guide past that section never saw the learn, so a later section that crafts the recipe
	// repeats it (done at once for everyone else; #3401).
	const taughtAt = new Map();
	const again = new Map();
	const sectionNo = () => blocks.filter((b) => b.kind === 'section').length;
	const learnStep = (band, sec) => {
		const r = recipes.get(band.recipe || band.make);
		if (learned.has(r.spell)) {
			const first = taughtAt.get(r.spell);
			const here = sectionNo();
			// A fork way that holds only while the recipe is known (Mithril Spurs) never repeats it: the repeat
			// would hold on `knows` and `!knows` at once, a step no player ever sees.
			if (first && first.sec !== here && again.get(r.spell) !== here && !when.includes(`knows ${r.spell}`)) {
				again.set(r.spell, here);
				// A trainer's recipe is learned again from this section's trainers (the master trainer of a later
				// rank teaches the earlier recipes too); one from an item is used from the bags as before.
				const item = r.recipeItem && !taught(r);
				const lines = item ? first.lines : [`  learn ${r.spell} npc ${[...new Set(SIDES.flatMap((s) => sec.teachers[s] || []))].join(',')}`];
				if (item) recipeBuy(r);
				// Shown only to a player who does not know it: one who does never sees or counts the step.
				step('learn', item ? `Use ${itemName(r.recipeItem)}` : `Learn ${r.name}`, { tip: `Taught at ${first.skill}, earlier in the guide.`, lines, also: [`!knows ${r.spell}`] });
			}
			return;
		}
		learned.add(r.spell);
		if (r.recipeItem && !taught(r)) {
			recipeBuy(r);
			// The recipe item, used from the bags (the guide window's item button); the step passes once known.
			const lines = useLines(r);
			taughtAt.set(r.spell, { sec: sectionNo(), skill: band.make ? skill : band.from, lines });
			step('learn', `Use ${itemName(r.recipeItem)}`, { tip: `It teaches ${r.name}.`, lines, also: [`!knows ${r.spell}`] });
			return;
		}
		const lines = [`  learn ${r.spell} npc ${teacherIds(sec).join(',')}`];
		taughtAt.set(r.spell, { sec: sectionNo(), skill: band.make ? skill : band.from, lines });
		step('learn', `Learn ${r.name}`, { lines });
		learnAhead(sec, band, band.make ? skill : band.from, false);
	};
	const teacherIds = (sec) => [...new Set(SIDES.flatMap((s) => sec.teachers[s] || []))];
	// On a trainer visit at skill `now`: every recipe a band of this rank from `band` on (after it, unless `self`)
	// uses that the skill already allows, so no recipe takes a second trip the first could have taught.
	const learnAhead = (sec, band, now, self) => {
		const list = secBands.get(sec);
		const i = list.indexOf(band);
		if (curWay || i < 0) return;
		for (const b of list.slice(self ? i : i + 1)) {
			const x = recipes.get(b.recipe || b.make);
			if (!x || learned.has(x.spell) || (x.recipeItem && !taught(x)) || Number(x.learnedAt) > now) continue;
			learned.add(x.spell);
			const use = b.make ? 'For parts later' : `For ${b.from}-${b.to}`;
			const xl = [`  learn ${x.spell} npc ${teacherIds(sec).join(',')}`];
			taughtAt.set(x.spell, { sec: sectionNo(), skill: now, lines: xl });
			step('learn', `Learn ${x.name}`, { tip: b === band ? null : `${use}: taught now, saving a trip.`, lines: xl });
		}
	};
	const craftStep = (band, sec) => {
		const r = recipes.get(band.recipe || band.make);
		for (const t of r.tools || []) if (!tools.has(t)) throw new Error(`${P}: ${r.name} needs ${itemName(t)}, which no step before it buys or crafts`);
		if (r.focus && !(lastKind === 'craft' && lastFocus === r.focus) && !(lastKind === 'station' && lastFocus === r.focus)) {
			// A cooking fire: a town's, or one the player lights from a Basic Campfire Kit (Forever).
			const camp = r.focus === 'Cooking Fire';
			const lines = camp ? [...stationLines(r.focus).map((l) => `${l} either`), `  use ${CAMPFIRE_KIT} either`] : stationLines(r.focus);
			step('station', `Go to ${article(r.focus)} ${r.focus.toLowerCase()}`, { tip: camp ? 'A Basic Campfire Kit placed from your bags counts too.' : null, lines });
			lastFocus = r.focus;
		}
		for (const [k, n] of Object.entries(band.mats)) {
			// Every crafted item the band uses comes off the bags' stock (a material also got: what is there).
			if (madeHere(prof, Number(k)) === undefined) continue;
			const have = stock.get(Number(k)) || 0;
			// A part that is also got (Light Leather: crafted for points, then gathered or bought): the bags'
			// crafts first, the get the rest.
			if (have < n && !route.materials[k]) throw new Error(`${P}: ${band.from || 'make'}-${band.to || ''} ${r.name} uses ${n} ${itemName(k)}, the bags hold ${have}`);
			stock.set(Number(k), Math.max(0, have - n));
		}
		// The row says what to keep (` · keep them for the belts`); a kept craft is done on its count, since later
		// steps use what it makes, and its tip says the skill it takes the player to. Otherwise the tip is the band's
		// heads-up: never a count of crafts, which the window's row counts live from the skill now. A craft to the skill
		// a disenchanting step just aimed at is only for those it left short.
		const tool = (route.tools || []).some((t) => t.at === 'craft' && t.item === r.item) && !tools.has(r.item);
		const fit = (a, b) => (a && b ? (`${a} ${b}`.length <= TIP_MAX ? `${a} ${b}` : b) : a || b);
		const parts = band.make && [`Parts for ${band.for}; no skill points from these.`, `Parts for ${band.for}.`].find((t) => t.length <= TIP_MAX);
		const own = band.note || (tool ? 'A tool: it stays in your bags for later recipes.' : band.make ? parts || 'Parts for later; no skill points from these.' : null);
		const shortOf = !band.make && disenchantTo === band.to ? `Only if disenchanting didn't get you to ${band.to}.` : null;
		const counted = !band.make && (band.keep || tool);
		const lead = band.make ? null : counted ? `${band.count === 1 ? 'It takes' : 'They take'} ${P} to about ${band.to}.` : shortOf;
		const tip = shortOf ? (own && `${shortOf} ${own}`.length <= TIP_MAX ? `${shortOf} ${own}` : shortOf) : fit(lead, own);
		const keep = band.keep ? ` · keep ${band.keep}` : '';
		// Food is cooked, as the paired Fishing + Cooking guide says it ("Cook 50 Brilliant Smallfish until 50").
		const verb = P === 'Cooking' ? 'Cook' : 'Craft';
		if (band.make || counted) {
			const title = `${verb} ${D.crafts(band.count, r.name)}${keep}`;
			// A kept craft whose product the route also gets (Light Leather, later gathered or bought): its count alone
			// is met by leather in the bags however it got there, bought ahead on the shopping list or skinned, and the
			// step passed with none of its skill (#5401). Its skill goal holds it until the band's skill too.
			const got = band.keep && r.item && (route.materials || {})[r.item];
			const lines = [`  craft ${r.spell} x${band.count}`, ...(got ? [`  skill ${P} ${band.to}`] : [])];
			step(band.make ? 'make' : 'craft', title, { tip, lines, extra: { band } });
		} else step('craft', `${verb} ${D.crafts(band.count, r.name)} until ${band.to}`, { tip, lines: [`  craft ${r.spell} until ${band.to}`], extra: { band } });
		if (!band.make) {
			segments.push({ from: band.from, to: band.to, recipe: r, count: band.count, count90: band.count, need: Object.entries(band.mats).filter(([k]) => madeHere(prof, Number(k), route) === undefined).map(([k, n]) => ({ item: Number(k), count: n })), make: [], tools: [], when: when.slice(), only: curOnly });
			skill = Math.max(skill, band.to);
			disenchantTo = null;
		}
		lastFocus = r.focus || null;
		if (r.item) {
			stock.set(r.item, (stock.get(r.item) || 0) + band.count * (r.itemCount || 1));
			madeIn.set(r.item, sectionNo());
		}
		if (tool) tools.add(r.item);
	};
	// A part a band uses that an earlier section made and kept (Cured Light Hides from 30-40 for the pants at 70): a
	// player who sold or used them, skipped those steps or loads the guide past that section has none, so the
	// band's part is made again first: the maker's materials, its recipe if unknown, its station, its craft. Each
	// step holds only while the bags hold fewer than the band needs (`!has`), so everyone who kept them never sees
	// them (#4930). A part made from another kept part (Unstable Triggers from Solid Blasting Powder) makes that one
	// first, under both conditions. A part also got (Light Leather) is the section's own get, not made again.
	const madeIn = new Map(); // part -> the section that last crafted it
	const catchUps = (band, sec) => {
		const here = sectionNo();
		let any = false;
		const again = (item, n, gate) => {
			const r = recipes.get(madeHere(prof, item, route));
			const crafts = Math.ceil(n / (r.itemCount || 1));
			const also = [...gate, `!has ${item} x${n}`];
			const why = `For ${D.crafts(crafts, r.name)}, if yours are gone.`;
			const tip = why.length <= TIP_MAX ? why : 'Only if the ones made earlier are gone.';
			for (const rg of r.reagents || []) {
				const k = rg.item;
				const need = rg.count * crafts;
				if (route.materials[k]) {
					if (vendorOnly(k)) step('catchup', `Buy ${countOf(need, k)}`, { tip, also, lines: [`  buy ${k} x${need} nearest`] });
					else step('catchup', `Get ${countOf(need, k)}`, { tip, also, lines: getLines(k, need) });
				} else if (madeHere(prof, k, route) !== undefined) again(k, need, also);
				else throw new Error(`${P}: ${r.name} needs ${itemName(k)}, which the route neither gets nor makes`);
			}
			const first = taughtAt.get(r.spell);
			// Not on a fork way that holds only while the recipe is known (as learnStep's repeat).
			// A trainer's recipe uses this section's trainers (a later rank's master teaches earlier recipes too, #3136).
			if (first && !when.includes(`knows ${r.spell}`)) {
				const fromItem = r.recipeItem && !taught(r);
				const lines = fromItem ? first.lines : [`  learn ${r.spell} npc ${teacherIds(sec).join(',')}`];
				step('catchup', fromItem ? `Use ${itemName(r.recipeItem)}` : `Learn ${r.name}`, { tip: `Taught at ${first.skill}, earlier in the guide.`, also: [...also, `!knows ${r.spell}`], lines });
			}
			if (r.focus) {
				const camp = r.focus === 'Cooking Fire';
				const lines = camp ? [...stationLines(r.focus).map((l) => `${l} either`), `  use ${CAMPFIRE_KIT} either`] : stationLines(r.focus);
				step('catchup', `Go to ${article(r.focus)} ${r.focus.toLowerCase()}`, { also, lines });
			}
			step('catchup', `Craft ${D.crafts(crafts, r.name)}`, { tip: 'Only if the ones made earlier are gone.', also, lines: [`  craft ${r.spell} x${crafts}`] });
			any = true;
		};
		const parts = Object.entries(band.mats || {})
			.map(([k, n]) => [Number(k), n])
			.filter(([item]) => !route.materials[item] && madeHere(prof, item, route) !== undefined && madeIn.has(item) && madeIn.get(item) !== here);
		// A part another of these parts is made from goes last (the bombs' Solid Blasting Powder after their Unstable
		// Triggers): making the triggers uses powder, and the powder's own step then tops up what that left short.
		const usedBy = (item, list) => list.some(([o]) => o !== item && recipes.get(madeHere(prof, o, route)).reagents.some((g) => g.item === item));
		for (let left = parts; left.length; ) {
			const next = left.filter(([i]) => !usedBy(i, left));
			const now = next.length ? next : left;
			for (const [item, n] of now) again(item, n, []);
			left = left.filter((x) => !now.includes(x));
		}
		// The band's own craft goes to its station again: a player who kept the parts never stood at the catch-up's.
		if (any) {
			lastKind = null;
			lastFocus = null;
		}
	};
	const questSteps = (band, sec) => {
		for (const q of band.quests || []) {
			const quest = quests[q];
			if (quest.minLevel > level) {
				step('level', `Reach level ${quest.minLevel}`, { tip: `${quest.title} asks for level ${quest.minLevel}.`, lines: [`  level ${quest.minLevel}`] });
				level = quest.minLevel;
			}
			// A hand-in straight from the giver's window takes its items from the bags: the step waits for them.
			const asks = (quest.objectives || []).filter((o) => o.type === 'item').map((o) => `has ${o.id} x${o.count}`);
			step('quest', `Hand in ${quest.title}`, { lines: [`  turnin ${q}${quest.direct ? ' direct' : ''}`], also: quest.direct ? asks : [] });
			done.add(q);
		}
	};
	// The items a band's quests ask to be handed in (Thorium Bars for plans): item -> { n }, for the quests not
	// handed in on every way here (after a fork, a way that already handed one in keeps a few spare bars).
	const questItems = (band) => {
		const need = new Map();
		for (const q of band.quests || []) {
			if (done.has(q) && !maybe.has(q)) continue;
			for (const o of quests[q].objectives || []) {
				if (o.type === 'item') need.set(o.id, (need.get(o.id) || 0) + o.count);
			}
		}
		return need;
	};
	const vendorOnly = (k) => {
		const w = route.materials[k];
		return !!w && w.length === 1 && w[0] === 'vendor';
	};
	// One Get step per material a group of bands needs (vendor goods are bought by vendorSteps; parts come from the bags).
	const getSteps = (group) => {
		const need = new Map(); // item -> { n }
		const add = (k, n) => need.set(k, { n: ((need.get(k) || {}).n || 0) + n });
		for (const b of group) {
			for (const [k, n] of Object.entries(b.mats)) if (route.materials[k] && !vendorOnly(k)) add(Number(k), n);
			for (const [k, n] of questItems(b)) add(k, n);
		}
		for (const [item, e] of need) {
			// What earlier crafts left in the bags of a material that is also got (Light Leather) comes off.
			const spare = madeHere(prof, item) !== undefined ? Math.min(stock.get(item) || 0, e.n) : 0;
			const n = e.n - spare;
			if (n <= 0) continue;
			const withSmelt = route.smelt && route.smelt[item];
			for (const [v, per] of Object.entries((withSmelt && withSmelt.with) || {})) {
				step('buy', `Buy ${countOf(n * per, Number(v))}`, { tip: `Smelting ${itemName(item)} takes ${per} ${itemName(v)} a bar.`, lines: [`  buy ${v} x${n * per} nearest`], also: [`skill Mining ${withSmelt.skill}`] });
			}
			const bar = !!(areasFor(item) || {}).smelt;
			const why = forWhat(group, item, bar);
			// Its goals count what the bags must hold, the crafts' kept ones too: counting the get alone, the 35
			// Light Leather kept from the craft met "Get 25 Light Leather" before any was got (#5401). The tip says
			// so where it fits ("For 20 Embossed Leather Gloves; your 35 count too.").
			const own = spare ? `${why.replace(/\.$/, '')}; your ${spare} count too.` : why;
			step('get', `Get ${countOf(n, item)}`, { tip: own.length <= TIP_MAX ? own : why, lines: getLines(item, n + spare), extra: { items: [{ item, count: n, held: spare }], bands: group } });
		}
	};
	// A get's why line: the crafts it is for (each recipe once), and the plans a quest hands over for it.
	const forWhat = (group, item, bar) => {
		const by = new Map();
		for (const b of group) if ((b.mats || {})[item]) by.set(b.recipe || b.make, (by.get(b.recipe || b.make) || 0) + b.count);
		const uses = [...by].map(([spell, n]) => D.crafts(n, recipeName(spell)));
		const quest = group.some((b) => (b.quests || []).some((q) => (quests[q].objectives || []).some((o) => o.id === item)));
		let text = `For ${D.list([...uses, ...(quest ? ['the plans'] : [])])}.`;
		if (text.length > TIP_MAX) text = `For the crafts to ${group[group.length - 1].to}.`;
		const extra = bar ? ' The bars, not the ore.' : '';
		return text.length + extra.length <= TIP_MAX ? text + extra : text;
	};
	// A list's vendor goods, bought at one stop before its first craft; with `restock`, a later group's, each
	// step only while the bags hold fewer than the group needs (`when !has`): the player who bought the list's
	// up front carries them on and passes it, one who joined past the first section is told (#5199).
	// Bands for some characters only (`only`) buy for those: one stop per set of characters, theirs.
	// Every character's bands (no `only`) are bought with each set's when the sets cover every race: one stop each.
	const vendorSteps = (all, restock = false) => {
		const was = curOnly;
		const sets = [...new Set(all.map((b) => b.only || null))];
		const covered = new Set(sets.filter(Boolean).flatMap(onlyRaces));
		const merge = sets.includes(null) && sets.length > 1 && Object.keys(RACE_SIDE).every((r) => covered.has(r));
		for (const only of merge ? sets.filter(Boolean) : sets) {
			const list = all.filter((b) => (b.only || null) === only || (merge && !b.only));
			curOnly = onlyJoin(was, only) || null;
			const need = new Map();
			for (const b of list) for (const [k, n] of Object.entries(b.mats || {})) if (vendorOnly(k)) need.set(Number(k), (need.get(Number(k)) || 0) + n);
			for (const [item, n] of need) step('buy', `Buy ${countOf(n, item)}`, { tip: forWhat(list, item, false), lines: [`  buy ${item} x${n} nearest`], also: restock ? [`!has ${item} x${n}`] : [] });
		}
		curOnly = was;
	};
	// Disenchanting raises Enchanting too (players' recordings: a point for nearly every item below 20, fewer
	// after, none from 60): the green items in the bags go first, so the crafts after it need fewer materials.
	// One step with three ways, each a row (`either`): the greens the player has, disenchanted until the band's top
	// (the skill finishes it); cheap low-level greens bought at the Auction House and broken (ticked); or the
	// band's way out (`skip`: no greens, the crafts next carry on; ticked).
	let disenchantTo = null; // the skill the last disenchanting step aimed at, until a craft passes it
	const disenchantStep = (b) => {
		disenchantTo = b.to;
		step('disenchant', `Disenchant green items until ${b.to}`, {
			tip: `Nearly every item gives a point below ${b.to}.`,
			lines: [
				`  skill ${pq} ${b.to} "Disenchant greens you have" either -- from quests and mobs`,
				'  task "Buy cheap greens" either -- Auction House · item level 5-15',
				`  task "${b.skip || 'Skip to the next crafts'}" either -- They get you to ${b.to}`,
			],
		});
	};
	// Bands into groups that share one get: consecutive bands whose gathered material is one and the same, and
	// parts crafted for a band (`make`) with that band.
	const groups = (list) => {
		const gathered = (b) => Object.keys(b.mats).filter((k) => route.materials[k] && !vendorOnly(k)).join();
		const out2 = [];
		let parts = [];
		for (const b of list) {
			if (b.disenchant) {
				out2.push([b]);
				continue;
			}
			if (b.make) {
				parts.push(b);
				continue;
			}
			const g = out2[out2.length - 1];
			const a = gathered(b);
			if (!parts.length && g && !(b.quests || []).length && !a.includes(',') && g.every((x) => !x.make && !x.disenchant && gathered(x) === a && (x.only || null) === (b.only || null))) g.push(b);
			else out2.push([...parts, b]);
			parts = [];
		}
		if (parts.length) out2.push(parts);
		return out2;
	};
	let lastSection = null;
	const section = (from, to) => {
		const key = `${from}-${to}`;
		if (lastSection === key) return;
		lastSection = key;
		out.push('', `section ${pq} ${from}-${to}`);
		blocks.push({ kind: 'section', from, to, lines: [`section ${pq} ${from}-${to}`] });
	};
	// The character level a rank asks: the data's (Journeyman 10, Expert 20, Artisan 35 for the crafts) or the route's
	// where higher; a rank from a book keeps the route's (`level`: the data's is Classic's).
	const rankLevel = (sec) => {
		if (sec.by && sec.by.book) return sec.level || 1;
		const r = (prof.ranks || []).find((x) => x.name === sec.rank) || {};
		return Math.max(sec.level || 1, r.minLevel || 1);
	};
	const trainStep = (sec, first = null) => {
		const ahead = () => first && learnAhead(sec, first, first.make ? skill : first.from, true);
		if (sec.rank === 'Apprentice') {
			step('train', `Learn ${P}`, { tip: 'No character level needed.', lines: [`  train ${P} Apprentice`] });
			// The recipes the rank teaches with it (Rough Sharpening Stone: learned at 1, free).
			for (const r of recipes.values()) if (r.source === 'trainer' && Number(r.learnedAt) <= 1 && !r.cost) learned.add(r.spell);
			for (const t of route.tools || []) {
				if (t.at !== 'learn' || tools.has(t.item)) continue;
				tools.add(t.item);
				step('tool', `Buy ${article(itemName(t.item))} ${itemName(t.item)}`, { tip: 'A tool: it stays in your bags; most recipes need it.', lines: [`  buy ${t.item} x1 nearest`] });
			}
		} else if (sec.by && sec.by.book) {
			// A rank from a book: bought from its sellers, then read (the rank is learned from the bags). The
			// section's recipes the trainers already teach at its start (Silk Bandage at 150) are learned first, on
			// the trainer visit before the trip; the recipes the book's sellers also sell come on the same visit.
			const list = secBands.get(sec) || [];
			const ids = [...new Set(SIDES.flatMap((s) => sec.teachers[s] || []))];
			for (const b of list) {
				const x = recipes.get(b.recipe || b.make);
				if (!x || learned.has(x.spell) || (x.recipeItem && !taught(x)) || Number(x.learnedAt) > sec.from) continue;
				learned.add(x.spell);
				step('learn', `Learn ${x.name}`, { tip: "The trainers teach it, not the book's seller.", lines: [`  learn ${x.spell} npc ${ids.join(',')}`] });
			}
			const needs = sec.level > level ? `Needs level ${sec.level} to read.` : null;
			const read = D.bookRead(P, sec.rank);
			sellerSteps('buy', sec.by.book, sec.by.vendors, { tip: needs, also: [read.when] });
			step('train', `Read ${itemName(sec.by.book)}`, { tip: `It teaches ${sec.rank} ${P} from your bags.`, lines: [`  ${read.label}`, ...(rankLevel(sec) > 1 ? [`  level ${rankLevel(sec)}`] : []), `  train ${P} ${sec.rank}`] });
			const seller = new Set(SIDES.flatMap((s) => sec.by.vendors[s] || []));
			for (const b of list) {
				const x = recipes.get(b.recipe || b.make);
				const by = x && x.recipeItem && (route.recipes || {})[x.recipeItem];
				if (by && SIDES.every((s) => (by[s] || []).some((v) => seller.has(v)))) recipeBuy(x);
			}
		} else if (sec.by && sec.by.quest) {
			// A rank from a quest: its items got first, the feeder the side's trainer hands out (the data
			// hides the quest without it), then the quest taken, done and handed in; one set per side where the
			// quests differ.
			const ids = SIDES.map((s) => sec.by.quest[s]);
			const npcSide = (id, side) => {
				const n = (data.npcs || {})[id];
				return !!n && (!n.faction || n.faction === 'AH' || n.faction === side[0]);
			};
			const feeder = (q, side) => (quests[q].pre || []).filter((p) => quests[p] && ((quests[p].start || {}).npc || []).some((id) => npcSide(id, side)));
			const lvTip = (q) => {
				const lv = Math.max(sec.level, quests[q].minLevel || 0);
				return lv > level ? `Needs level ${lv}.` : null;
			};
			const items = new Map();
			for (const q of new Set(ids)) for (const o of quests[q].objectives || []) if (o.type === 'item') items.set(o.id, Math.max(items.get(o.id) || 0, o.count));
			for (const [item, n] of items) {
				if (!route.materials[item]) throw new Error(`${P}: ${sec.rank}: the quest asks for ${itemName(item)}; give its ways in \`materials\``);
				step('get', `Get ${countOf(n, item)}`, { tip: `For ${quests[ids[0]].title}, which teaches ${sec.rank} ${P}.`, lines: route.materials[item].length === 1 && route.materials[item][0] === 'vendor' ? [`  buy ${item} x${n} nearest`] : getLines(item, n), extra: { items: [{ item, count: n }], bands: [] } });
			}
			const questSteps2 = (q, only) => {
				const quest = quests[q];
				step('quest', `Accept ${quest.title}`, { only, tip: feeder(q, only || 'Alliance').length ? null : lvTip(q), lines: [`  accept ${q}`] });
				// Its objective (Triage's patients) where the data places it, so the arrow leads there.
				const o = (quest.objectives || []).find((x) => x.type !== 'item');
				const at = o && o.map != null && o.x != null ? ` @${o.x},${o.y} ${o.f === 'l' ? 'live' : 'era'} map ${o.map}` : '';
				if (o) step('quest', `Complete ${quest.title}`, { only, tip: sec.by.tip || null, lines: [`  complete ${q}${at}`] });
				step('quest', `Hand in ${quest.title}`, { only, tip: `It teaches ${sec.rank} ${P}.`, lines: [`  turnin ${q}`] });
			};
			const same = ids[0] === ids[1];
			// The quests' level, reached before the first of them is taken (the window asks it once).
			const chain = ids.flatMap((q) => [q, ...feeder(q, 'Alliance'), ...feeder(q, 'Horde')]);
			const need = Math.max(sec.level, ...chain.map((q) => quests[q].minLevel || 0));
			if (need > level) {
				step('level', `Reach level ${need}`, { tip: `${quests[ids[0]].title} asks for level ${need}.`, lines: [`  level ${need}`] });
				level = need;
			}
			for (const [i, side] of SIDES.entries()) {
				const only = same && !feeder(ids[0], 'Alliance').length && !feeder(ids[0], 'Horde').length ? null : side;
				for (const p of feeder(ids[i], side)) {
					step('quest', `Accept ${quests[p].title}`, { only, tip: lvTip(p), lines: [`  accept ${p}`] });
					step('quest', `Hand in ${quests[p].title}`, { only, lines: [`  turnin ${p}`] });
				}
				if (!same) questSteps2(ids[i], side);
				if (!only) break;
			}
			if (same) questSteps2(ids[0], null);
		} else if (sec.dungeon) {
			// A rank only a trainer inside a dungeon teaches (Annora in Uldaman), or, where one exists, someone
			// outside who trains it too.
			const rank = (prof.ranks || []).find((r) => r.name === sec.rank) || {};
			const inside = [...new Set(SIDES.flatMap((s) => (rank.trainers || {})[s] || []))].filter((id) => insideOnly((data.npcs || {})[id]));
			const npc = (data.npcs || {})[inside[0]];
			const inst = (data.instances || {})[(npc.instances || [])[0]] || {};
			const where = typeof sec.dungeon === 'string' ? sec.dungeon : inst.name;
			if (!where) throw new Error(`${P}: ${sec.rank}: name the dungeon ${npc.name} stands in (\`dungeon: "<name>"\`)`);
			// The rank's level gate as a goal of the train step itself (rankLevel): the step holds until it.
			const gate = rankLevel(sec) > 1 ? [`  level ${rankLevel(sec)}`] : [];
			if (sec.outside) {
				for (const s of SIDES) {
					const ids = sec.outside[s] || [];
					// The rank's goal at that trainer (done once the rank is trained), as every other train step, so its row
					// says what is trained ("Artisan Enchanting"), not only whom to see.
					step('train', `Train ${sec.rank} ${P} · ${orList(ids.map(npcName))}`, { only: s, tip: `${npc.name} in ${where} teaches it too.`, lines: [...gate, `  train ${P} ${sec.rank} npc ${ids[0]}`] });
				}
			} else {
				const door = (inst.entrances || []).slice().sort((a, b) => b.n - a.n)[0];
				if (!door) throw new Error(`${P}: ${sec.rank}: no entrance of ${where} in instances.json`);
				step('goto', `Go to ${where}`, { tip: rankLevel(sec) > level ? `Needs level ${rankLevel(sec)}. Only ${npc.name} trains ${sec.rank}.` : `Only ${npc.name} trains ${sec.rank}, inside.`, lines: [`  goto ${door.x},${door.y} "${where}" map ${door.map}`] });
				// The heads-up rides on the goal line (` -- `), shown whole under the row; a step's tip folds to one line.
				const heads = tipOf(sec.dungeonTip || `${where} is a dungeon: grouping up is advised.`);
				step('train', `Train ${sec.rank} ${P} · ${npc.name}`, { lines: [...gate, `  train ${P} ${sec.rank} npc ${inside[0]} -- ${heads}`] });
				ahead();
			}
		} else {
			// A rank whose section has one teacher a side, each a trainer of the rank, is trained at that teacher (one
			// visit trains it and teaches the recipes): no other trainer of the rank the data lists (Charles Worth, whom
			// the data lists for Expert Tailoring and players meet in Alterac) is offered.
			const rank = (prof.ranks || []).find((x) => x.name === sec.rank) || {};
			const pins = SIDES.map((s) => sec.teachers[s] || []);
			const pinned = pins.every((ids, i) => ids.length === 1 && ((rank.trainers || {})[SIDES[i]] || []).includes(ids[0]));
			const lines = !pinned ? [`  train ${P} ${sec.rank}`] : pins[0][0] === pins[1][0] ? [`  train ${P} ${sec.rank} ${npcPin(pins[0][0])}`] : SIDES.map((s, i) => `  train ${P} ${sec.rank} ${npcPin(pins[i][0])} only ${s}`);
			// The rank's level gate as a goal of the step (the window says "Reach level 35" and the step holds until
			// then), never only a tip: a player under it is not sent to a trainer who refuses.
			step('train', `Train ${sec.rank} ${P}`, { lines: [...(rankLevel(sec) > 1 ? [`  level ${rankLevel(sec)}`] : []), ...lines] });
			ahead();
		}
		level = Math.max(level, rankLevel(sec));
		trained.add(sec.rank);
	};
	const trained = new Set();
	// A list of bands in order, a section per group: the list's vendor goods up front, and each later group's
	// again in its own section for a player who has not got them (the engine passes a section once the skill is
	// past its end, #5199); per group its gets, the rank when it is due (after the first gets, so one trip to the
	// trainer trains it and learns the recipe; Apprentice first), the learns, quests, stations and crafts.
	let prevOnly = null; // the `only` of the last group written
	const runList = (sec, list) => {
		curSec = sec;
		groups(list).forEach((g, i) => {
			if (!curWay) specSteps();
			const real = g.filter((b) => !b.make);
			if (real.length) section(real[0].from, real[real.length - 1].to);
			if (!trained.has(sec.rank) && sec.rank === 'Apprentice') trainStep(sec);
			vendorSteps(i === 0 ? list : g, i > 0);
			if (g[0].disenchant) return disenchantStep(g[0]);
			// A group of bands for some characters (`only`): its steps are theirs; a station steps' run starts again.
			const only = g[0].only || null;
			if (only !== prevOnly) lastKind = lastFocus = null;
			prevOnly = curOnly = only;
			getSteps(g);
			// A rank is every character's.
			curOnly = null;
			if (!trained.has(sec.rank)) trainStep(sec, g[0]);
			curOnly = only;
			for (const b of g) bandSteps(b, sec);
			curOnly = null;
		});
	};

	// ---------------------------------------------------------------- specialisations
	// `specs` (docs/forge/professions.md, "Specialisations"): each choice is one step where the route's skill first
	// reaches its `at` ("Choose your specialisation": a `spec` goal per option, what it gives as its note, its giver;
	// the way of not choosing yet; how lasting the pick is, once), and each option's own steps come where the route's
	// skill reaches their `at` (the choice's by default), each `when spec <its spell>`, so only a character who picked
	// it (or knows it) sees them. A character who knows a specialisation of the choice never sees its step. The steps
	// come between the route's groups, never inside a fork way; for pairs.js each option's run of steps is a way of
	// its own (`spec<N>:<option>`).
	let curSec = null;
	let specRuns = 0;
	const specQueue = [];
	(route.specs || []).forEach((b, bi) => {
		specQueue.push({ at: b.at, bi, oi: -1, ei: 0, block: b });
		b.options.forEach((o, oi) => o.steps.forEach((e, ei) => specQueue.push({ at: e.at !== undefined ? e.at : b.at, bi, oi, ei, block: b, option: o, entry: e })));
	});
	specQueue.sort((x, y) => x.at - y.at || x.bi - y.bi || x.oi - y.oi || x.ei - y.ei);
	const sideOf = (q) => {
		const f = new Set([...(q.start || {}).npc || [], ...(q.end || {}).npc || []].map((id) => ((data.npcs || {})[id] || {}).faction));
		return f.has('A') && !f.has('H') ? 'Alliance' : f.has('H') && !f.has('A') ? 'Horde' : null;
	};
	const specChoice = (b) => {
		const lines = [];
		for (const o of b.options) {
			for (const side of SIDES) lines.push(`  spec ${o.spell} npc ${o.npc[side]} only ${side} either -- ${o.gives}`);
		}
		lines.push(`  task "${b.skip}" either`);
		if (b.note) lines.push(`  note "${b.note}"`);
		const also = [...b.options.map((o) => `!knows ${o.spell}`), ...(b.requires ? [`spec ${b.requires}`] : [])];
		step('choice', b.title, { lines, also });
	};
	// The level each option's steps have asked for so far (a "Reach level" step comes once per option).
	const specLevel = new Map();
	// The station the option's last step crafted at ("<focus>|<side>"): the next craft there needs no step to go back.
	let specAt = null;
	const specEntry = (o, b, e) => {
		// Its option picked (or known) and not learned yet: once the character knows it, its quest steps are past. A
		// step for what the bags already hold (`unless`) passes too, and `when` adds the entry's own conditions.
		const also = [`spec ${o.spell}`, `!knows ${o.spell}`, ...(b.requires ? [`spec ${b.requires}`] : []), ...(e.when || []), ...(e.unless ? [`!has ${e.unless[0]} x${e.unless[1]}`] : [])];
		const q = (id) => quests[id];
		const only = (fallback) => e.only || fallback || null;
		const wasAt = specAt;
		specAt = null;
		const opt = (side, extra = {}) => ({ also, only: only(side), tip: e.tip || null, ...extra });
		if (e.accept !== undefined) {
			const quest = q(e.accept);
			const asked = Math.max(level, specLevel.get(o) || 0);
			if (quest.minLevel > asked) {
				// Once per option, for both sides: the sides' quests of an option ask the same level.
				step('level', `Reach level ${quest.minLevel}`, { also, tip: `The quests ask for level ${quest.minLevel}.`, lines: [`  level ${quest.minLevel}`] });
				specLevel.set(o, quest.minLevel);
			}
			step('quest', `Accept ${quest.title}`, opt(sideOf(quest), { lines: [`  accept ${e.accept}`] }));
		} else if (e.turnin !== undefined) {
			const quest = q(e.turnin);
			step('quest', `Hand in ${quest.title}`, opt(sideOf(quest), { lines: [`  turnin ${e.turnin}${quest.direct ? ' direct' : ''}`] }));
		} else if (e.complete !== undefined) {
			const quest = q(e.complete);
			// An objective that drops from a dungeon's boss (the weapon masters' quests) leads to the dungeon's door: the
			// entrance on a zone map players use most (instances.json), as a dungeon trainer's step does.
			let at = '';
			for (const ob of quest.objectives || []) {
				if (at || ob.type !== 'item') continue;
				for (const n of Object.keys(((data.items || {})[ob.id] || {}).drops?.npc || {})) {
					const inst = (data.instances || {})[(((data.npcs || {})[n] || {}).instances || [])[0]];
					const door = ((inst && inst.entrances) || []).filter((d) => d.map !== 1414 && d.map !== 1415).sort((a, b) => b.n - a.n)[0];
					if (door) {
						at = ` @${door.x},${door.y} map ${door.map}`;
						break;
					}
				}
			}
			step('quest', `Complete ${quest.title}`, opt(sideOf(quest), { lines: [`  complete ${e.complete}${at}`] }));
		} else if (e.use !== undefined) {
			step('quest', `Use ${itemName(e.use)}`, opt(sideOf(q(e.quest)), { lines: [`  use ${e.use} quest ${e.quest}.1`] }));
		} else if (e.level !== undefined) {
			if (e.level > Math.max(level, specLevel.get(o) || 0)) step('level', `Reach level ${e.level}`, opt(null, { lines: [`  level ${e.level}`] }));
			specLevel.set(o, Math.max(specLevel.get(o) || 0, e.level));
		} else if (e.get !== undefined) {
			const saved = route.materials[e.get];
			route.materials[e.get] = e.ways || saved;
			const lines = getLines(e.get, e.count);
			route.materials[e.get] = saved;
			// Its tip says what it is for, as the route's own gets do: the option's next craft or hand-in on its side
			// that takes it ("For 4 Steel Breastplates.", "For The Old Ways.").
			let tip = e.tip || null;
			for (const x of o.steps.slice(o.steps.indexOf(e) + 1)) {
				if (tip) break;
				if (e.only && x.only && x.only !== e.only) continue;
				if (x.make !== undefined) {
					const r = recipes.get(x.make);
					if (r && r.reagents.some((g) => g.item === e.get)) tip = `For ${D.crafts(Math.ceil(x.count / (r.itemCount || 1)), r.name)}.`;
				} else if (x.turnin !== undefined) {
					const quest = q(x.turnin);
					if ((quest.objectives || []).some((ob) => ob.type === 'item' && ob.id === e.get)) tip = `For ${quest.title}.`;
				}
			}
			if (tip && tip.length > TIP_MAX) tip = null;
			step('get', `Get ${countOf(e.count, e.get)}`, { ...opt(null, { lines, extra: { items: [{ item: e.get, count: e.count }], bands: [{ from: skill, to: skill, count: e.count }] } }), tip });
		} else if (e.make !== undefined) {
			const r = recipes.get(e.make);
			const crafts = Math.ceil(e.count / (r.itemCount || 1));
			const learn = e.learn || 'trainer';
			const unknown = [...also, `!knows ${r.spell}`];
			// A learn step comes between (a trainer, a plans seller, plans from the bags): the station step follows it, as
			// the route's own crafts have it.
			let away = false;
			if (learn === 'trainer') {
				step('learn', `Learn ${r.name}`, { also: unknown, only: only(), lines: [`  learn ${r.spell} npc ${teacherIds(curSec).join(',')}`] });
				away = true;
			} else if (learn === 'item') {
				const by = !e.inBags && (route.recipes || {})[r.recipeItem];
				if (by) sellerSteps('recipe', r.recipeItem, by, { also: unknown, tip: by.note || null });
				step('learn', `Use ${itemName(r.recipeItem)}`, { also: unknown, only: only(), lines: [`  use ${r.recipeItem}`] });
				away = true;
			}
			const here = `${r.focus}|${e.only || ''}`;
			if (r.focus && (away || wasAt !== here)) step('station', `Go to ${article(r.focus)} ${r.focus.toLowerCase()}`, { also, only: only(), lines: stationLines(r.focus) });
			step('make', `Craft ${D.crafts(crafts, r.name)}`, { also: [...also, `!has ${r.item} x${e.count}`], only: only(), tip: e.tip || null, lines: [`  craft ${r.spell} x${crafts}`] });
			if (r.focus) specAt = here;
		}
	};
	// The choices and option steps due at the route's skill now.
	function specSteps() {
		let run = null;
		specAt = null;
		while (specQueue.length && specQueue[0].at <= skill) {
			const x = specQueue.shift();
			if (x.oi < 0) {
				curWay = null;
				specChoice(x.block);
				run = null;
				continue;
			}
			if (!run) run = ++specRuns;
			curWay = `spec${run}:${x.oi}`;
			specEntry(x.option, x.block, x.entry);
		}
		curWay = null;
		// A craft of the route after them goes to its station again: a player of another option never stood there.
		lastKind = null;
		lastFocus = null;
	}

	// The route's choice of ways (`ways`), asked before anything else: a `way` goal per option, its label, icon and line,
	// and how to switch, once (docs/GUIDE_FORMAT.md, "Ways").
	if (route.ways) {
		const c = route.ways;
		const lines = c.options.map((o) => `  way ${o.way} "${o.label}"${o.item ? ` item ${o.item}` : ''} either -- ${o.gives}`);
		if (c.note) lines.push(`  note "${c.note}"`);
		step('choice', c.title, { lines });
	}
	for (const sec of route.sections) {
		const plain = [];
		for (const x of sec.route) {
			if (!x.fork) {
				plain.push(x);
				continue;
			}
			if (plain.length) runList(sec, plain.splice(0));
			curSec = sec;
			specSteps();
			runFork(sec, x);
		}
		if (plain.length) runList(sec, plain.splice(0));
	}
	specSteps();
	if (specQueue.length) throw new Error(`${P}: the route never reaches skill ${specQueue[0].at}, where a specialisation step is due`);

	// A fork: the rank if due, each way's plans bought at the Auction House when listed (or "none listed"),
	// learned now where the skill allows; then each way's bands, each step holding while its way does: the plans
	// known (or, learned later, in the bags), the earlier ways' not. Each way's sections start again at the fork.
	function runFork(sec, fork) {
		forks++;
		const first = fork.ways[0].route.find((b) => !b.make);
		const from = first.from;
		section(from, groups(fork.ways[0].route)[0].filter((b) => !b.make).slice(-1)[0].to);
		if (!trained.has(sec.rank)) trainStep(sec);
		const keys = fork.ways.map((w) => (w.plans ? recipesOfPlans(w.plans) : null));
		const late = (r) => Number(r.learnedAt) > from;
		const planned = new Set();
		fork.ways.forEach((w) => {
			for (const p of w.plans || []) {
				if (planned.has(p)) continue;
				planned.add(p);
				step('plans', `Buy ${itemName(p)} at the Auction House`, { tip: w.why, lines: [`  auction ${p} x1 either`, '  task "None listed, or too dear" either'] });
			}
		});
		fork.ways.forEach((w, i) => {
			for (const r of keys[i] || []) {
				if (late(r) || learned.has(r.spell)) continue;
				const lines = useLines(r);
				step('learn', `Use ${itemName(r.recipeItem)}`, { tip: `It teaches ${r.name}.`, lines, also: [`has ${r.recipeItem}`, `!knows ${r.spell}`] });
				learned.add(r.spell);
				taughtAt.set(r.spell, { sec: sectionNo(), skill: from, lines });
			}
		});
		const before = { learned: new Set(learned), done: new Set(done), maybe: new Set(maybe), stock: new Map(stock), bought: new Map(bought), level };
		// The ways of the route's choice: what each learned and bought; after the fork, what all of them did.
		const picks = [];
		const reset = (to, s) => {
			to.clear();
			for (const x of s) Array.isArray(x) ? to.set(x[0], x[1]) : to.add(x);
		};
		let after = null;
		const doneSets = [];
		fork.ways.forEach((w, i) => {
			reset(learned, before.learned);
			reset(done, before.done);
			reset(maybe, before.maybe);
			reset(stock, before.stock);
			level = before.level;
			// A way holds when all its plans are known (or, learned later, in the bags) and no earlier way does.
			// An earlier way not holding is one of its plans missing: of its plans this way lacks, an earlier way
			// that lacks a subset says it already, and what is left must be one plan each (`when` has no "or").
			const own = keys[i] || [];
			let sets = [];
			// A way of the route's choice (`ways`): the player's pick decides, never plans.
			if (w.way !== undefined) {
				reset(bought, before.bought);
				when = [`way ${w.way}`];
				afterLearn.clear();
				if (i > 0) lastSection = null;
				curWay = `${forks}:${i}`;
				runList(sec, w.route);
				doneSets.push(new Set(done));
				picks.push({ learned: new Set(learned), bought: new Map(bought) });
				if (i === 0) after = { learned: new Set(learned), stock: new Map(stock), level };
				return;
			}
			for (let j = 0; j < i; j++) {
				if (!keys[j]) continue;
				const s = keys[j].filter((r) => !own.includes(r));
				if (!s.length) throw new Error(`${P}: fork "${fork.fork}": way ${w.name} is never reached (way ${fork.ways[j].name} takes every player it would)`);
				if (!sets.some((t) => t.length === s.length && t.every((x) => s.includes(x)))) sets.push(s);
			}
			sets = sets.filter((s) => !sets.some((t) => t !== s && t.length < s.length && t.every((x) => s.includes(x))));
			const conds = [];
			for (const s of sets) {
				if (s.length > 1) throw new Error(`${P}: fork "${fork.fork}": way ${w.name} differs from an earlier way by ${s.length} plans; add a way with fewer of them first`);
				const r = s[0];
				conds.push(...(late(r) ? [`!has ${r.recipeItem}`, `!knows ${r.spell}`] : [`!knows ${r.spell}`]));
			}
			when = [...conds, ...own.map((r) => (late(r) ? `has ${r.recipeItem}` : `knows ${r.spell}`))];
			afterLearn.clear();
			for (const r of own) if (late(r)) afterLearn.set(r.spell, [`has ${r.recipeItem}`, `knows ${r.spell}`]);
			if (i > 0) lastSection = null;
			curWay = `${forks}:${i}`;
			runList(sec, w.route);
			afterLearn.clear();
			doneSets.push(new Set(done));
			if (i === 0) after = { learned: new Set(learned), stock: new Map(stock), level };
		});
		when = [];
		curWay = null;
		// After the fork: a quest every way handed in is done; one some ways did may be (its get comes in two).
		const every = [...doneSets[0]].filter((q) => doneSets.every((s) => s.has(q)));
		const some = new Set(doneSets.flatMap((s) => [...s]));
		reset(done, some);
		reset(maybe, [...some].filter((q) => !every.includes(q)));
		reset(learned, after.learned);
		reset(stock, after.stock);
		level = after.level;
		if (picks.length) {
			reset(learned, [...picks[0].learned].filter((x) => picks.every((p) => p.learned.has(x))));
			reset(bought, [...picks[0].bought].filter(([item, section]) => picks.every((p) => p.bought.get(item) === section)));
		}
		lastSection = null;
	}

	function recipesOfPlans(plans) {
		return plans.map((p) => [...recipes.values()].find((r) => r.recipeItem === p)).filter(Boolean);
	}

	// ---------------------------------------------------------------- header
	for (const sec of route.sections) {
		const list = bandsOf({ sections: [sec] }).filter((x) => x.way === null || x.way === 0).map((x) => x.band);
		const tally = new Map();
		for (const b of list) for (const [k, n] of Object.entries(b.mats || {})) if (madeHere(prof, Number(k), route) === undefined) tally.set(Number(k), (tally.get(Number(k)) || 0) + n);
		materials.push({ from: sec.from, cap: sec.to, items: [...tally].filter(([k]) => !(route.materials[k].length === 1 && route.materials[k][0] === 'vendor')).map(([item, count]) => ({ item, name: itemName(item), count, uses: [] })) });
	}
	const { header } = require('../generated');
	const head = [
		header('guide', opts.command || `profession draft ${P} --out`, `tools/lib/professions/routes/${slug(P)}.json and data/forever`),
		`guide forever/professions/${slug(P)}`,
		`title ${P} 1-300`,
		'category Professions',
		'levels 5-60',
		'zone Azeroth',
		// What the guide menu's search finds it by beside its title (the way a player names it: "cooking meat").
		...(route.keywords ? [`keywords ${route.keywords.join(', ')}`] : []),
		'',
		...(route.intro || []).flatMap((p, i) => [...(i ? ['#'] : []), ...comment(p)]),
		'#',
		...routeTable(route, recipes, itemName),
	];
	const text = `${[...head, ...out].join('\n').replace(/\n{3,}/g, '\n\n').replace(/\n+$/, '')}\n`;
	const plan = { profession: prof, segments, total: 0, reach: 300 };
	return { text, plan, alt: null, materials, blocks, route };
}

// The header's comment lines: the route, band by band, with each way of a fork.
function routeTable(route, recipes, itemName) {
	const lines = ['# The route (crafts are about what it takes; yellow and green recipes can take a few more):'];
	const band = (b, pad) => {
		if (b.disenchant) return `#${pad}  ${String(b.from).padStart(3)}-${String(b.to).padEnd(3)} disenchant green items (a point for nearly each)`;
		const r = recipes.get(b.recipe || b.make);
		const mats = Object.entries(b.mats).map(([k, n]) => `${n} ${itemName(k)}`).join(', ');
		const who = b.only ? ` (${b.only.replace(/,/g, ', ')})` : '';
		return b.make ? `#${pad}  make ${b.count} ${r.name}: ${mats}` : `#${pad}  ${String(b.from).padStart(3)}-${String(b.to).padEnd(3)} ${b.count} ${r.name}${who}: ${mats}`;
	};
	for (const s of route.sections) {
		lines.push(`# ${s.rank} (${s.from}-${s.to}), from level ${s.level}:`);
		for (const x of s.route) {
			if (!x.fork) lines.push(band(x, ''));
			else {
				for (const w of x.ways) {
					lines.push(`#   ${w.way !== undefined ? w.name : w.plans ? `with ${w.plans.map(itemName).join(' and ')}` : `${w.name} (no plans)`}:`);
					for (const b of w.route) lines.push(band(b, '  '));
				}
			}
		}
	}
	return lines;
}

// A paragraph as `#` comment lines of at most 100 characters.
function comment(text) {
	const out = [];
	let cur = '#';
	for (const w of text.split(' ')) {
		if (`${cur} ${w}`.length > 100 && cur !== '#') {
			out.push(cur);
			cur = `# ${w}`;
		} else cur = `${cur} ${w}`;
	}
	if (cur !== '#') out.push(cur);
	return out;
}

module.exports = { loadRoute, checkRoute, routeGuide, stationPlaces, bandsOf, onlySides, onlyRaces, TIP_MAX, IMPERATIVE };
