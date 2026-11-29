'use strict';
// Fishing + Cooking as a paired guide (pairs.js renderPair, like the other pairs). The gathering side is the
// Fishing bands and the waters each fishes (gathering/fish-rounds.js: per band and faction, the planned water and
// every water of the side that gives the band's fish, each an `area` line offered from the skill at which it
// loses no fish, counting the lure the band puts on the pole); the crafting side is the cooking those bands' fish
// carry (fish-rounds.js plan: per band, its `cook` stretches, each the first of its recipes whose fish the band's
// water gives or the bags hold), cut at the Cooking ranks' caps into sections. The blend is pairs.js's: before
// each cooking stretch a fishing step sized to the fish it still needs (the window lists the band's waters the
// player's skill and level reach, nearest first), then the cooking.
//
// Where the cooking differs between groups of characters (the starting areas: Brilliant Smallfish by some
// starting waters, Slitherskin Mackerel by others), each group's stretches are a variant (`variant <only>`
// lines, which pairs.js turns into the steps' `only`): each starts from the same state, and the route goes
// on from what all of them leave (the least of each fish, the lowest skill). A band then has a track entry
// per variant (`who`) and one over all its waters for the steps every group shares (`shadowed` while a
// variant runs).
//
// Fishing's ranks are their own steps where the Fishing guide has them (Journeyman at a trainer from level
// 10, Expert from Old Man Heming's book, Artisan from Nat Pagle's quests), never folded into a cooking
// trainer visit; Cooking's are the sections' first steps (Expert from its book, Artisan from Clamlette
// Surprise).
//
//   fishingSide(ctx) -> { prof, track, draft, header, coords, gatherNote } for renderPair

const FR = require('./gathering/fish-rounds');
const FW = require('./gathering/fish-waters');
const fishing = require('./gathering/fishing');
const secondary = require('./gathering/secondary');
const { FACTIONS, rankInfo } = require('./gathering/common');
const { raceCondition } = require('./gathering/groups');
const { ERA_NOTE } = require('./gathering/notes');
const D = require('./describe');

// The Cooking ranks' sections: [rank, from, to].
const SECTIONS = [
	['Apprentice', 1, 75],
	['Journeyman', 75, 150],
	['Expert', 150, 225],
	['Artisan', 225, 300],
];

// The `only` of a set of plan entries: their races (with the side for a two-sided race of one faction), else
// their factions.
function whoOf(entries) {
	const factions = [...new Set(entries.map((e) => e.group.faction))];
	if (entries.every((e) => e.group.races)) return raceCondition(entries.flatMap((e) => e.group.races), factions);
	return factions.join(',');
}

// A band's track entry over some plan entries' waters: every water once (the sides that share it on one line),
// each offered from its `full` less the lure its side's entry puts on the pole, and the rates pairs.js simulates
// with (per catch: Fishing points, the share of each fish; a lap's seconds and catches), averaged over the waters.
function bandEntry(ctx, band, entries, who, shadowed) {
	const byKey = new Map();
	for (const e of entries) {
		const lure = e.shop.lure ? e.shop.lure[1] : 0;
		for (const w of e.loops) {
			const k = `${w.map}|${w.name}|${w.near}|${w.level}|${w.full - lure}|${w.poly.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(' ')}`;
			if (!byKey.has(k)) byKey.set(k, { w, lure, factions: new Set() });
			byKey.get(k).factions.add(e.group.faction);
		}
	}
	const perCatch = (band.to - band.from) / fishing.catches(band.from, band.to);
	const casts = FW.CATCHES_A_LAP;
	const loops = [...byKey.values()].map(({ w, lure, factions }) => ({
		...w,
		casts,
		seconds: FW.LAP_SECONDS,
		line: `  ${FR.waterLine(ctx, w, FACTIONS.filter((f) => factions.has(f)), { lure, value: Math.round(casts * perCatch * 10) / 10 }).trim()}`,
	}));
	const perLoop = loops.map((w) => new Map(Object.entries(w.fish).filter(([item]) => FR.bitesAt(w, item)).map(([item, s]) => [Number(item), s * w.casts])));
	// The band's rates: over the waters with recorded catches (a subzone's water from where the client put players
	// has only the zone's loot, fish-waters.js tracks), else over all.
	const rated = loops.some((w) => w.catches > 0) ? loops.flatMap((w, i) => (w.catches > 0 ? [i] : [])) : loops.map((w, i) => i);
	const items = new Map();
	for (const i of rated) for (const [item, n] of perLoop[i]) items.set(item, (items.get(item) || 0) + n / loops[i].casts / rated.length);
	const name = (id) => (ctx.data.item(id) || {}).name || `item ${id}`;
	// The band's lures (pairs.js `lead`): per lure the groups take (the waters of some lose fish below `full`), bought
	// once right before the band's first fishing step, and a row on each of its fishing steps (`use <lure> optional
	// lure`: the window shows it only at the step's waters while the pole wears none; a lure lasts ten minutes),
	// whose bonus the waters' `skill` counts. A variant's band (`who`) writes them for its own group (pairs.js adds
	// the variant's `only`); the shared one names the groups when only some take a lure.
	const sets = new Map();
	for (const e of entries) {
		if (!e.shop.lure) continue;
		const k = `${e.shop.lure[0]}|${e.shop.lures}|${e.shop.full}`;
		if (!sets.has(k)) sets.set(k, []);
		sets.get(k).push(e);
	}
	const lead = [...sets.values()].map((es) => {
		const shop = es[0].shop;
		const only = who || es.length === entries.length ? [] : [`only ${whoOf(es)}`];
		const lure = name(shop.lure[0]);
		return {
			groups: es.map((e) => e.group.key),
			steps: [[`Buy ${D.crafts(shop.lures, lure)}`, [...only, ...FR.lureLines(ctx, band, shop, es.some((e) => e.loops.length > 1), true)]]],
			row: `use ${shop.lure[0]} optional lure${only.length ? ` ${only[0]}` : ''}`,
		};
	});
	return {
		kind: 'band',
		key: band.key,
		from: band.from,
		to: band.to,
		who,
		shadowed,
		loops,
		perLoop,
		rate: { gain: perCatch, items, lap: FW.LAP_SECONDS, up: casts },
		lead,
		title: `${D.list(band.want.map(name))} water`,
	};
}

// A Fishing rank as a track entry with its own steps.
function rankEntry(ctx, rank, steps) {
	const info = rankInfo(ctx, 'Fishing', rank);
	return { kind: 'train', rank: { name: rank, learnAt: info.minSkill, max: info.max }, steps };
}

function fishingSide(ctx) {
	const plans = FR.plan(ctx);
	const P = ctx.data.professionNamed('Cooking') || {};
	const itemName = (id) => (ctx.data.item(id) || {}).name || `item ${id}`;

	// ------------------------------------------------------------ the fishing track
	const byBand = new Map(FR.BANDS.map((b) => [b.key, []]));
	for (const f of FACTIONS) for (const e of plans[f]) if (e.kind === 'band') byBand.get(e.band.key).push(e);
	const track = [{ kind: 'learn' }];
	const cooking = [];
	for (const band of FR.BANDS) {
		if (band.key === 'city') track.push(rankEntry(ctx, 'Journeyman', FR.rankSteps(ctx, 'Fishing', 'Journeyman', true)));
		if (band.key === 'catfish') track.push(rankEntry(ctx, 'Expert', FR.rankSteps(ctx, 'Fishing', 'Expert', true)));
		if (band.key === 'trout') {
			const steps = fishing.artisanSteps(ctx, { level: true }).map((s) => [s.title, [...(s.tip ? [`tip ${s.tip}`] : []), ...s.lines]]);
			track.push(rankEntry(ctx, 'Artisan', steps));
		}
		const list = byBand.get(band.key);
		// Groups with the same cooking share a variant (one variant is none).
		const sig = new Map();
		for (const e of list) {
			const key = e.cook
				.filter((c) => !c.rank)
				.map((c) => `${c.recipe.spell}:${c.from}-${c.to}`)
				.join(' ');
			if (!sig.has(key)) sig.set(key, []);
			sig.get(key).push(e);
		}
		const variants = [...sig.values()].map((entries) => ({ who: sig.size > 1 ? whoOf(entries) : null, entries }));
		for (const v of variants) if (v.who) track.push(bandEntry(ctx, band, v.entries, v.who, false));
		track.push(bandEntry(ctx, band, list, null, variants.length > 1));
		cooking.push({ band, variants, entries: list });
	}

	// ------------------------------------------------------------ the cooking draft
	const L = [];
	const step = (title, lines) => L.push('', `step ${title}`, ...lines.map((l) => `  ${l}`));
	const segments = [];
	L.push(
		'# Cooking turns the fish into food: each recipe here is a vendor recipe whose fish the band you fish',
		'# then gives, the one with the best chance of a skill-up at each point (orange first, the one already',
		'# on when two tie). Recipes and spices are bought from the vendor nearest you; Expert Cooking is a',
		'# book and Artisan Cooking is Clamlette Surprise in Tanaris.',
	);
	let sec = -1;
	const open = (i) => {
		const [rank, from, to] = SECTIONS[i];
		L.push('', `# ---------------------------------------------------------------- ${rank} (${from}-${to})`, `section Cooking ${from}-${to}`);
		if (i === 0) {
			step('Learn Cooking', ['tip No character level needed.', 'train Cooking Apprentice']);
		} else if (i === 3) {
			for (const s of secondary.clamletteSteps(ctx)) step(s.title, s.raw);
		} else for (const [t, lines] of FR.rankSteps(ctx, 'Cooking', rank, true)) step(t, lines);
	};
	// The cooking fires a cook step goes to (route.js stationPlaces over Cooking's trainers), each `either`
	// beside a Basic Campfire Kit placed from the bags.
	let fires = null;
	const fireLines = () => {
		if (!fires) {
			const { draftData } = require('./guide');
			const { stationPlaces } = require('./route');
			const data = draftData(ctx.data.dir);
			const cook = Object.values(data.professions).find((p) => p && p.name === 'Cooking');
			fires = [...stationPlaces('Cooking Fire', cook, { tools: [] }, data).map((s) => `goto ${s.x},${s.y} "Cooking Fire" map ${s.map} ${s.f === 'l' ? 'live ' : ''}nearest${s.side ? ` only ${s.side}` : ''} either`), 'use 279981 either'];
		}
		return fires;
	};
	// The recipes each variant's characters hold ('' for every character).
	const owned = new Map([['', new Set()]]);
	const learnedIn = new Map(); // recipe spell -> the section its first learn is in
	const holds = (who, spell) => owned.get('').has(spell) || (who !== null && (owned.get(who) || new Set()).has(spell));
	const own = (who, spell) => {
		const k = who || '';
		if (!owned.has(k)) owned.set(k, new Set());
		owned.get(k).add(spell);
	};
	// A cooking stretch cut at the rank caps.
	const pieces = (c) => {
		const out = [];
		let a = c.from;
		for (const [, , cap] of SECTIONS) {
			if (a >= cap || a >= c.to) continue;
			const b = Math.min(c.to, cap);
			out.push({ from: a, to: b });
			a = b;
		}
		return out;
	};
	let last = null;
	for (const { band, variants } of cooking) {
		for (const v of variants) {
			const tag = v.who ? [`variant ${v.who}`] : [];
			for (const c of v.entries[0].cook.filter((x) => !x.rank)) {
				const r = c.recipe;
				for (const piece of pieces(c)) {
					while (sec + 1 < SECTIONS.length && piece.from >= SECTIONS[sec + 1][1]) {
						if (v.who && sec >= 0) throw new Error(`Fishing + Cooking: the ${v.who} cooking of Fishing ${band.from}-${band.to} crosses Cooking ${SECTIONS[sec + 1][1]} (a variant stays in one section)`);
						open(++sec);
					}
					const fresh = !holds(v.who, r.spell);
					const count = secondary.expectedCrafts(r, piece.from, piece.to);
					const count90 = secondary.crafts90(r, piece.from, piece.to);
					const extras = r.extra.map((x) => ({ item: x.item, count: Math.ceil(count * x.count) }));
					// A recipe learned in an earlier section is used again here (a player who came into this section past
					// that one never saw its step, #3401); both are held while the recipe is unknown.
					const again = !fresh && learnedIn.get(r.spell) !== sec;
					if (fresh) {
						step(`Buy ${itemName(r.recipeItem)}`, [...tag, '@hold', `when !knows ${r.spell}`, 'tip The next Cooking recipe.', `buy ${r.recipeItem} x1 nearest`]);
						own(v.who, r.spell);
						learnedIn.set(r.spell, sec);
					}
					if (fresh || again) step(`Use ${itemName(r.recipeItem)}`, [...tag, '@hold', `when !knows ${r.spell}`, 'tip Using it teaches the recipe.', `use ${r.recipeItem}`]);
					for (const x of extras) step(`Buy ${x.count} ${itemName(x.item)}`, [...tag, '@hold', `tip For ${D.crafts(count, r.name)}.`, `buy ${x.item} x${x.count} nearest`]);
					step('Go to a cooking fire', [...tag, '@hold', 'tip Cooking needs a fire or a Basic Campfire Kit.', ...fireLines()]);
					// The row counts the crafts live: the tip says only why, where there is one (orange: a point a craft).
					step(`Cook ${D.crafts(count, r.name)} until Cooking ${piece.to}`, [...tag, ...(piece.from < r.yellow && piece.to <= r.yellow ? ['tip Orange: a point every craft.'] : []), `craft ${r.spell} until ${piece.to}`]);
					segments.push({ recipe: r, from: piece.from, to: piece.to, count, count90, need: [...r.fish.map((g) => ({ item: g.item, count: count90 * g.count })), ...extras] });
					last = piece.to;
				}
			}
			// A variant's band ends inside it: the steps every group shares fish other waters.
			if (v.who) step(`@raise ${band.to}`, tag);
		}
	}
	if (last !== 300) throw new Error(`Fishing + Cooking: the cooking ends at ${last}`);

	const pole = `Buy a Fishing Pole${fishing.note(ctx, fishing.POLE)} and equip it: you can only fish with a pole in your hands.`;
	return {
		prof: { tool: { item: fishing.POLE, text: pole } },
		track,
		draft: { text: `${L.join('\n')}\n`, plan: { segments }, alt: null },
		coords: 'era',
		gatherNote: 'The arrow rests once you are at the water: stay while you catch fish.',
		header: [
			'Fishing and Cooking 1-300 together, for both factions: each Cooking stretch starts with a Fishing step sized to the fish that stretch still needs, which also raises Fishing, and the cooking follows with the fish in your bags. Spares carry to the next stretch, and when a stretch needs a fish Fishing cannot catch yet, Fishing catches up first. Fishing reaches 300 before the last Cooking stretch.',
			"Each Fishing step offers its band's waters: the subzones and shores where players' recorded catches (Polestar_Recorder sessions, three or more players at each spot) and the zone's fishing pools are, each with the Fishing skill from which it loses no fish (counting the lure the band puts on the pole) and the least character level safe at it (no creature that can reach it more than a level above you, no elite, away from the other faction's towns and guards). The window lists the waters your skill and level reach that give the fish, nearest first and the one you stand in first. Starting areas to 75, the capitals and other Longjaw Mud Snapper water to 130, catfish water to 205, Mithril Head Trout water to 225, Nat Pagle for Artisan, trout water to 255, then Feralas to 300 for Redgill and Nightfin Snapper.",
			"What bites at a water: the recorded catches at its stands (100 or more), else the zone's fishing loot from Forever's server data; when a water loses no fish: its base fishing skill + 95 (Forever's server data). Recipes, their skill colours, prices and sellers are the data's (professions.json, Cooking). The fish can be bought at the Auction House instead of caught (Gather, Buy or Mix).",
			"ASSUMED: catches per point follow Classic's rate (every catch below 75, then one in (skill - 50) / 25), averaged over each band; cooking skill-ups the Classic chance; a water's lap is five minutes of casting, a catch every 15 seconds.",
			'Not routed: the Ravaged Fishing Pole (one source, no loot row in the server data), Recipe: Plated Armorfish (one source), the Winter Frontier Fishery quests (Winter Squid only bites in winter).',
			ERA_NOTE.join(' '),
		],
	};
}

module.exports = { fishingSide, whoOf };
