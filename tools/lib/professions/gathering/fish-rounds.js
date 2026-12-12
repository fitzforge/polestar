'use strict';
// The fishing side of Fishing + Cooking 1-300 (the paired guide: ../pair-fishing.js, blended by ../pairs.js):
// the Fishing bands, the waters each band fishes (fish-waters.js: subzones and shores, each with the skill from
// which it loses no fish and the least character level safe at it), and the cooking those bands' fish carry.
//
// Each fishing band plans its cooking on one water per group of characters (by starting area, then faction:
// BANDS `waters`, the zone's water that gives the most of the band's fish, `want`), and offers beside it every
// water of the side that gives the fish the band's cooking takes, asks at most the band's `maxLevel` and loses no
// fish at the band's start counting the lure it puts on the pole (candidateWaters): the window lists those the
// player's skill and level reach, nearest first, and the arrow rests once they are in one.
//
// Pairing: each band also takes the cooking to `cookTo` with the fish it catches, as the band's `cook` says: per
// stretch, the first of its recipes whose fish the planned water gives (fish-waters.js: its stands' recorded
// catches, else the zone's fishing loot) or the bags kept from earlier bands hold, with the crafts the Classic
// chance asks (always below yellow, then (grey - skill) / (grey - yellow)).
//
//   plan(ctx) -> per faction, the bands in order: { kind: 'band', band, group, round, loops, need, kept,
//     catches, cook, shop } (round: the planned water; loops: the band's waters for the group, the planned one
//     first), with { kind: 'rank' } and { kind: 'artisan' } between them.

const W = require('./waters');
const FW = require('./fish-waters');
const fishing = require('./fishing');
const { RACE_GROUPS, raceCondition } = require('./groups');
const { FACTIONS, money, zoneName, rankInfo, vendorSpawns, npcSpawn } = require('./common');
const { bookRead } = require('../describe');

// Fish that bite only in one season (Classic: Winter Squid in winter, Summer Bass in summer): never a
// band's cooking, whatever the recordings of one month say.
const SEASONAL = new Set([13755, 13756]);

// The bands. `by`: race (RACE_GROUPS key) or faction; `level`: the least character level the band asks
// (rank gates); `want`: the fish the band's cooking is after (they pick the planned water); `cookTo`: the
// cooking skill the band's fish take you to; `cook`: that cooking, in order: { spells, from, to }, the first
// recipe of `spells` whose fish the band's water gives or the bags hold; `waters`: the zone of the water the
// band's cooking is planned on. Every other water of the faction whose fish match, asks at most `maxLevel` and
// loses no fish from the band's start plus its `lure` (the strongest lure usable then, on the pole) is offered
// beside it (candidateWaters).
// - Starting areas to Fishing 75: below 75 every catch raises the skill wherever you fish, and their
//   water loses no fish from 25; Brilliant Smallfish or Slitherskin Mackerel to Cooking 50.
// - Capitals to 130: city water loses nothing from 75 and gives Longjaw Mud Snapper (Cooking 50-100) and
//   the first Bristle Whisker Catfish, beside the cooking trainer and supplies; no creatures.
// - Catfish water to 205, for Cooking 100-175: Ashenvale (Alliance), where the Expert Cookbook and
//   Nightcrawlers are sold; Stonetalon Mountains (Horde), a flight from the cookbook in Desolace.
// - Stranglethorn Vale (Alliance) or Desolace (Horde) to 225 (no cooking: Nat Pagle, Angler Extreme is taken at
//   225), then on to 255 for Mithril Head Trout, Cooking 175-225.
// - Feralas to 300 with Bright Baubles (its water loses fish below 300): the trout kept from before to
//   Cooking 250, then Filet of Redgill to 285 and Nightfin Soup to 300.
const BANDS = [
	{ key: 'start', from: 1, to: 75, cookTo: 50, by: 'race', level: 1, maxLevel: 12, lure: 25, want: [6291, 6303], cook: [{ spells: [7751, 7752], from: 1, to: 50 }], waters: { human: 1429, 'dwarf-gnome': 1426, nightelf: 1438, 'skyborne-a': 2521, 'orc-troll': 1411, tauren: 1412, undead: 1420, 'skyborne-h': 2521 } },
	{ key: 'city', from: 75, to: 130, cookTo: 100, by: 'faction', level: 10, maxLevel: 22, lure: 75, want: [6289, 6308], cook: [{ spells: [7753], from: 50, to: 100 }], waters: { Alliance: 1453, Horde: 1454 } },
	{ key: 'catfish', from: 130, to: 205, cookTo: 175, by: 'faction', level: 20, maxLevel: 32, lure: 75, want: [6308], cook: [{ spells: [7755], from: 100, to: 175 }], waters: { Alliance: 1440, Horde: 1442 } },
	{ key: 'swamp', from: 205, to: 225, cookTo: 175, by: 'faction', level: 30, maxLevel: 45, lure: 75, want: [8365], cook: [], waters: { Alliance: 1434, Horde: 1443 } },
	{ key: 'trout', from: 225, to: 255, cookTo: 225, by: 'faction', level: 35, maxLevel: 45, lure: 0, want: [8365], cook: [{ spells: [20916], from: 175, to: 225 }], waters: { Alliance: 1434, Horde: 1443 } },
	{ key: 'late', from: 255, to: 300, cookTo: 300, by: 'faction', level: 35, maxLevel: 52, lure: 75, want: [13758, 13759], cook: [{ spells: [20916], from: 225, to: 250 }, { spells: [18241], from: 250, to: 285 }, { spells: [18243], from: 285, to: 300 }], waters: { Alliance: 1444, Horde: 1444 } },
];

// Lures (fishing.js): the cheapest one usable at the band's first skill (Bright Baubles ask Fishing 100)
// that closes the gap between that skill and its waters' `full`, else the strongest usable one.
const LURES = [fishing.SHINY_BAUBLE, fishing.NIGHTCRAWLERS, fishing.BRIGHT_BAUBLES, fishing.FISH_ATTRACTOR].map((id) => [id, fishing.LURE_BONUS[id]]);
// A catch takes a cast, the wait and the loot, about 15 s; a lure lasts ten minutes.
const CATCH_SECONDS = 15;
const LURE_SECONDS = 600;

function itemName(ctx, id) {
	return (ctx.data.item(id) || {}).name || `item ${id}`;
}

function named(list) {
	return list.length > 1 ? `${list.slice(0, -1).join(', ')} and ${list[list.length - 1]}` : list[0] || '';
}

// --------------------------------------------------------------------- waters

// Share of a water's catches that are one of `want`.
function wantedShare(w, want) {
	return want.reduce((s, item) => s + (w.fish[item] || 0), 0);
}

// The water a group's band plans its cooking on: the zone's water safe at the band's `maxLevel` (else its
// lowest-level one) that gives the most of the band's fish, then the most fished. Waters with recorded catches
// first: a subzone's water from where the client put players (fish-waters.js tracks) has only the zone's loot.
function plannedWater(ctx, map, faction, band) {
	const zone = FW.waters(ctx, map, faction);
	if (!zone.length) throw new Error(`Fishing + Cooking: no water for the ${faction} in ${zoneName(ctx, map)}`);
	const recorded = zone.filter((w) => w.catches > 0);
	const all = recorded.length ? recorded : zone;
	const safe = all.filter((w) => w.level <= band.maxLevel);
	const list = safe.length ? safe : [all.slice().sort((a, b) => a.level - b.level)[0]];
	return list.slice().sort((a, b) => wantedShare(b, band.want) - wantedShare(a, band.want) || b.catches - a.catches)[0];
}

// Whether a water gives `item`: fish-waters.js BITES of its catches or more, in every season.
function bitesAt(w, item) {
	return FW.bites(w, item);
}

// The bonus of the strongest lure usable at the band's first skill, at most the band's `lure`.
function lureReach(ctx, band) {
	return Math.min(band.lure, Math.max(0, ...LURES.filter(([id]) => fishing.lureSkill(ctx, id) <= band.from).map(([, b]) => b)));
}

// The band's waters for `faction`: the planned one, then every other water of the side that gives every fish of
// `need`, asks at most the band's `maxLevel` and loses no fish from the band's start plus the lure it can use.
function candidateWaters(ctx, band, faction, planned, need) {
	const want = Object.keys(need).map(Number);
	const rest = FW.pickWaters(ctx, { faction, minFull: 0, maxFull: band.from + lureReach(ctx, band), maxLevel: band.maxLevel, want: want.length ? want : null }).filter(
		(w) => !(w.map === planned.map && w.name === planned.name && w.near === planned.near),
	);
	return [planned, ...rest];
}

// --------------------------------------------------------------------- cooking

// The sellers of a recipe for `faction`: professions.json's vendors for that faction (it lists neutral
// goblins such as Gikkix for both, whose NPC record carries no side), else the item's vendors of the side.
function sellersOf(ctx, mats, item, faction) {
	const ids = ((mats[item] || {}).vendors || {})[faction];
	if (ids && ids.length) return ids.map((id) => npcSpawn(ctx, id)).filter(Boolean);
	return vendorSpawns(ctx, item, faction);
}

// The cooking recipes for fish: vendor recipes with a reagent some water gives, sold to the faction.
// Each with `fish` (its fish reagents) and `extra` (the rest: spices, water).
function fishRecipes(ctx, faction) {
	const P = ctx.data.professionNamed('Cooking') || {};
	const mats = P.materials || {};
	const fishItems = new Set();
	for (const w of Object.values(W.load())) {
		for (const id of Object.keys(w.loot || {})) fishItems.add(Number(id));
		for (const s of w.stands || []) for (const id of Object.keys(s.fish)) fishItems.add(Number(id));
	}
	return (P.recipes || [])
		.filter((r) => r.source === 'vendor' && r.recipeItem && r.grey > r.learnedAt && r.reagents.some((g) => fishItems.has(g.item)))
		.filter((r) => sellersOf(ctx, mats, r.recipeItem, faction).length > 0)
		.map((r) => ({ ...r, fish: r.reagents.filter((g) => fishItems.has(g.item)), extra: r.reagents.filter((g) => !fishItems.has(g.item)) }))
		.sort((a, b) => a.learnedAt - b.learnedAt || a.spell - b.spell);
}

// Chance of a skill-up at skill s.
function chance(r, s) {
	if (s >= r.grey) return 0;
	return s < r.yellow ? 1 : (r.grey - s) / (r.grey - r.yellow);
}

// A band's cooking (its `cook` stretches): [{ recipe, from, to, crafts }], and the fish they take
// ({ item: n }). `bites(item)`: the round gives it; `kept`: { item: n } in the bags from earlier bands.
// Throws when no recipe of a stretch has its fish.
function bandCooking(recipes, band, bites, kept) {
	const segs = [];
	const used = {};
	const craftsOf = (r, from, to) => {
		let n = 0;
		for (let s = from; s < to; s++) {
			const p = chance(r, s);
			if (p <= 0) throw new Error(`Fishing + Cooking: ${r.name} is grey at Cooking ${s}`);
			n += 1 / p;
		}
		return n;
	};
	for (const c of band.cook) {
		const r = c.spells
			.map((spell) => recipes.find((x) => x.spell === spell))
			.filter(Boolean)
			.find((x) => x.fish.every((g) => bites(g.item) || (kept[g.item] || 0) - (used[g.item] || 0) >= craftsOf(x, c.from, c.to) * g.count));
		if (!r) throw new Error(`Fishing + Cooking: no fish for Cooking ${c.from}-${c.to} (recipes ${c.spells.join(', ')}) in Fishing ${band.from}-${band.to}`);
		const crafts = craftsOf(r, c.from, c.to);
		for (const g of r.fish) used[g.item] = (used[g.item] || 0) + crafts * g.count;
		segs.push({ recipe: r, from: c.from, to: c.to, crafts: Math.ceil(crafts) });
	}
	return { segs, used };
}

// --------------------------------------------------------------------- plan

// Who a band's group is: { key, races, faction, cond }.
function groupsOf(by, faction) {
	if (by === 'race') return RACE_GROUPS[faction].map((g) => ({ key: g.key, races: g.races, faction, cond: raceCondition(g.races, [faction]) }));
	return [{ key: faction, races: null, faction, cond: faction }];
}

// The plan: per faction, the entries the renderer writes, in order:
//   { kind: 'band', band, group, round, need: { item: n }, catches, cook: [seg | { rank }], shop }
//   { kind: 'rank', skill, rank } and { kind: 'artisan' }.
function plan(ctx) {
	const out = {};
	const jm = rankInfo(ctx, 'Cooking', 'Journeyman');
	for (const faction of FACTIONS) {
		const recipes = fishRecipes(ctx, faction);
		// What each race group holds after a band: the fish kept and the recipes bought. A faction band
		// takes what all its races hold in common (the least of each fish).
		const kept = new Map(RACE_GROUPS[faction].map((g) => [g.key, { inv: {}, owned: new Set() }]));
		const entries = [];
		let cooking = 1;
		for (const band of BANDS) {
			if (band.key === 'city') entries.push({ kind: 'rank', skill: 'Fishing', rank: 'Journeyman' });
			if (band.key === 'catfish') entries.push({ kind: 'rank', skill: 'Fishing', rank: 'Expert' }, { kind: 'rank', skill: 'Cooking', rank: 'Expert' });
			if (band.key === 'trout') entries.push({ kind: 'artisan' });
			for (const g of groupsOf(band.by, faction)) {
				const members = RACE_GROUPS[faction].filter((r) => !g.races || r.races.some((x) => g.races.includes(x))).map((r) => kept.get(r.key));
				const inv = {};
				for (const item of new Set(members.flatMap((m) => Object.keys(m.inv)))) inv[item] = Math.min(...members.map((m) => m.inv[item] || 0));
				const owned = new Set([...members[0].owned].filter((s) => members.every((m) => m.owned.has(s))));
				const round = plannedWater(ctx, band.waters[g.key], faction, band);
				const bites = (item) => bitesAt(round, item);
				const { segs, used } = bandCooking(recipes, band, bites, inv);
				// The fish to hold before cooking: all the band's cooking takes (the bags count what was kept).
				const need = {};
				for (const [item, n] of Object.entries(used)) need[item] = Math.ceil(n);
				// Catches: what the skill takes, or what the fish take at their shares, whichever is more.
				let catches = fishing.catches(band.from, band.to);
				for (const [item, n] of Object.entries(need)) if (bites(item)) catches = Math.max(catches, (n - (inv[item] || 0)) / round.fish[item]);
				const after = { ...inv };
				for (const [item, share] of Object.entries(round.fish)) after[item] = (after[item] || 0) + catches * share;
				for (const [item, n] of Object.entries(used)) after[item] -= n;
				// Journeyman Cooking where the cooking reaches its skill.
				const cook = [];
				const journeyman = () => {
					if (owned.has('Journeyman')) return;
					cook.push({ rank: 'Journeyman' });
					owned.add('Journeyman');
				};
				for (const seg of segs) {
					if (seg.from >= jm.minSkill) journeyman();
					cook.push(seg);
				}
				if (band.cookTo >= jm.minSkill) journeyman();
				const shopRecipes = [...new Map(segs.map((s) => s.recipe).filter((r) => !owned.has(r.spell)).map((r) => [r.spell, r])).values()];
				const extras = new Map();
				for (const s of segs) for (const x of s.recipe.extra) extras.set(x.item, (extras.get(x.item) || 0) + x.count * s.crafts);
				// The band's waters (the planned one first), and the lure for the water among them that loses fish
				// longest. The other waters give what the band cooks and the fish it is after for later (the
				// capitals' catfish).
				const wanted = [...new Set([...Object.keys(need), ...band.want.map(String)])].filter((item) => bites(item));
				let loops = candidateWaters(ctx, band, faction, round, Object.fromEntries(wanted.map((item) => [item, need[item] || 0])));
				// A race group's band (the starting areas): another starting area's waters from the level its own ask at
				// least, so a new character is not sent off its starting area (fish-waters.js startGuard).
				if (band.by === 'race') {
					const home = loops.filter((w) => w.map === band.waters[g.key]);
					const floor = home.length ? Math.min(...home.map((w) => w.level)) : 0;
					loops = loops.map((w) => (w.map !== band.waters[g.key] && w.level < floor ? { ...w, level: floor } : w));
				}
				const full = Math.max(0, ...loops.map((w) => w.full || 0));
				const gap = full > band.from ? full - band.from : 0;
				const usable = LURES.filter(([id]) => fishing.lureSkill(ctx, id) <= band.from);
				const lure = gap && usable.length ? usable.find(([, b]) => b >= gap) || usable[usable.length - 1] : null;
				// Enough lures for every catch below the water's `full` (the skill's catches, Classic's rate).
				const lures = lure ? Math.max(1, Math.ceil((fishing.catches(band.from, Math.min(full, band.to)) * CATCH_SECONDS) / LURE_SECONDS)) : 0;
				entries.push({ kind: 'band', band, group: g, round, loops, need, kept: inv, catches, cook, shop: { recipes: shopRecipes, extras: [...extras], lure, lures, full } });
				for (const m of members) {
					m.inv = Object.fromEntries(Object.entries(after).filter(([item, v]) => v >= 1 && !SEASONAL.has(Number(item))));
					for (const r of shopRecipes) m.owned.add(r.spell);
					if (owned.has('Journeyman')) m.owned.add('Journeyman');
				}
			}
			cooking = band.cookTo;
		}
		if (cooking !== 300) throw new Error(`Fishing + Cooking: the ${faction} route ends at Cooking ${cooking}`);
		out[faction] = entries;
	}
	return out;
}

// --------------------------------------------------------------------- what the pair's steps say

// A water's `area` line for a band (build.js areaLine): offered from its `full` less the lure the band puts on
// the pole (`lure`: its bonus), `gain` skill points or `yield` of one fish a lap.
function waterLine(ctx, w, factions, { lure = 0, per = 'gain', value = 0, items = null } = {}) {
	return FW.waterLine(ctx, FW.waterRecord(ctx, w, factions, { skill: w.full - lure, per, value, items, nodes: items ? FW.poolsFor(w, items) : FW.poolsFor(w) }));
}

// A rank of Fishing or Cooking as steps ([title, lines]): Journeyman at a trainer, Expert from its book.
function rankSteps(ctx, skill, rank, single = false) {
	const info = rankInfo(ctx, skill, rank);
	if (rank === 'Journeyman') {
		// `single`: one action a step, one short line of why (Fishing + Cooking); the rank's level gate a goal of the
		// step (the step holds until it), never only a tip.
		if (single) return [[`Train Journeyman ${skill}`, [...(info.minLevel > 1 ? [`tip Needs level ${info.minLevel}.`, `level ${info.minLevel}`] : []), `train ${skill} Journeyman`]]];
		const gate = info.minLevel > 1 ? ` and character level ${info.minLevel} (Forever's trainer lists ask for that level)` : ' and no character level';
		return [[`Journeyman ${skill}`, [`tip Journeyman ${skill} raises the cap to ${info.max}; it needs skill ${info.minSkill}${gate}, and costs ${money(info.cost)}. The arrow picks the nearest ${skill} trainer of your faction.`, ...(info.minLevel > 1 ? [`level ${info.minLevel}`] : []), `train ${skill} Journeyman`]]];
	}
	const book = info.book;
	const name = itemName(ctx, book.item);
	const P = ctx.data.professionNamed(skill) || {};
	const cost = ((P.materials || {})[book.item] || {}).buy || fishing.price(ctx, book.item);
	const sellers = FACTIONS.map((f) => npcSpawn(ctx, book.vendors[f][0]));
	const same = book.vendors.Alliance[0] === book.vendors.Horde[0];
	if (single) {
		const read = bookRead(skill, rank);
		const who = same ? `${sellers[0].name} sells it` : `${named(sellers.map((s) => s.name))} sell it`;
		// Forever's Expert Cookbook asks no level (ItemSparse RequiredLevel 0); Expert Fishing asks 20.
		const lv = skill === 'Fishing' ? info.minLevel : 1;
		const buys = same
			? [[`Buy ${name} · ${sellers[0].name}, ${zoneName(ctx, sellers[0].map)}`, [`when ${read.when}`, 'tip Sold there only, or at the Auction House.', `buy ${book.item} x1 nearest`, `auction ${book.item} x1`]]]
			: sellers.map((s, i) => [`Buy ${name} · ${s.name}`, [`when ${read.when}`, `only ${FACTIONS[i]}`, `buy ${book.item} x1 npc ${s.id}`]]);
		return [...buys, [`Read ${name}`, [lv > 1 ? `tip ${who}; it needs level ${lv}.` : `tip ${who}.`, read.label, ...(lv > 1 ? [`level ${lv}`] : []), `train ${skill} Expert "Read ${name} (Expert ${skill})"`]]];
	}
	const sold = same ? `${sellers[0].name} (${zoneName(ctx, sellers[0].map)}) sells it to both factions` : `sold by ${named(sellers.map((s, i) => `${s.name} (${zoneName(ctx, s.map)}) for the ${FACTIONS[i]}`))}`;
	let tip = `Expert ${skill} (cap ${info.max}) is a book, not a trainer rank: ${name}${cost ? ` (${money(cost)})` : ''}, ${sold}. Buy it and read it; it needs skill ${info.minSkill} and level ${info.minLevel}.`;
	if (skill === 'Fishing') {
		const rack = ctx.data.recipe(fishing.FISHING_RACK);
		tip += ` At level 20 the safe way to Booty Bay is the boat from Ratchet in The Barrens. ${sellers[0].name} also sells Bright Baubles${fishing.note(ctx, fishing.BRIGHT_BAUBLES, 75, true)}, the lure for harder water.`;
		if (rack && rack.recipe) tip += ` Forever's ${rack.recipe.name} (a camping item, from Fishing ${rack.recipe.learnedAt}) is a blueprint that drops from Gelihast in Blackfathom Deeps.`;
	}
	return [[`Expert ${skill}`, [`tip ${tip}`, `level ${info.minLevel}`, `train ${skill} Expert "Buy and read ${name} (Expert ${skill})"`]]];
}

// The lines of a band's lure step (`shop`: plan's), for one water or several. `single`: one short line of why.
function lureLines(ctx, band, shop, several, single = false) {
	const to = Math.min(shop.full, band.to);
	if (single) return [`when !skill Fishing ${shop.full}`, `tip ${several ? 'Some waters here lose' : 'This water loses'} fish below Fishing ${shop.full}.`, `buy ${shop.lure[0]} x${shop.lures} nearest`];
	return [
		`when !skill Fishing ${shop.full}`,
		`tip ${several ? 'Some of these waters lose' : 'This water loses'} fish below Fishing ${shop.full}: a lure on the pole adds to your skill for ten minutes. ${itemName(ctx, shop.lure[0])}${fishing.note(ctx, shop.lure[0], shop.lure[1], true)}${shop.lure[1] >= shop.full - band.from ? ` closes the gap from ${band.from}` : ` is the strongest you can use at ${band.from}`}: about ${shop.lures} ${shop.lures > 1 ? 'see' : 'sees'} you to ${to} (${Math.round((fishing.catches(band.from, to) * CATCH_SECONDS) / 60)} minutes of fishing).`,
		`buy ${shop.lure[0]} x${shop.lures} nearest`,
	];
}

module.exports = { BANDS, CATCH_SECONDS, plan, plannedWater, candidateWaters, bitesAt, bandCooking, fishRecipes, sellersOf, chance, waterLine, rankSteps, lureLines };
