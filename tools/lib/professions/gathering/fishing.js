'use strict';
// Fishing's shared pieces for the Fishing 1-300 guide (routes/fishing.json, written by steps.js) and Fishing +
// Cooking (../pair-fishing.js): the lures, the catches a skill range takes, item prices and the skill an item asks,
// and Artisan Fishing (Nat Pagle's quest, his four fish at the waters that give them, the rank).
//
// Two Classic rules drive the numbers (Forever's notes say fishing is unchanged; the guides flag both as ASSUMED):
// - catches per skill point: every catch raises the skill below 75, then one catch in (skill - 50) / 25 does
//   (`catches`);
// - getaways: a water loses no fish from its base skill + 95 (fish-waters.js: the Forever TrinityCore DB's
//   skill_fishing_base_level, Classic values, + 95), the skill counting a lure on the pole.

const fs = require('node:fs');
const path = require('node:path');
const { money, zoneName, rankInfo } = require('./common');

const POLE = 6256;
const SHINY_BAUBLE = 6529;
const NIGHTCRAWLERS = 6530;
const BRIGHT_BAUBLES = 6532;
const FISH_ATTRACTOR = 6533;
const FISHING_RACK = 1262990;
// What each lure adds to the Fishing skill for ten minutes.
const LURE_BONUS = { [SHINY_BAUBLE]: 25, [NIGHTCRAWLERS]: 50, [BRIGHT_BAUBLES]: 75, [FISH_ATTRACTOR]: 100 };

// Nat Pagle's four fish (quest 6607): each bites only at its fishing-location object's spots (objects.json), about
// one catch in five there (the TDB's fishing loot, 20%). `full`: the zone's water loses no fish from it.
const PAGLE_FISH = [
	{ item: 16968, zone: 1443, object: 400008, full: 225 },
	{ item: 16967, zone: 1444, object: 400006, full: 300 },
	{ item: 16969, zone: 1434, object: 400009, full: 225 },
	{ item: 16970, zone: 1435, object: 400007, full: 225 },
];
const PAGLE_SHARE = 0.2;
const PAGLE = 6607;
const PAGLE_ISLAND = 'Nat Pagle, Dustwallow Marsh';

// Expected catches from skill `from` to `to` (Classic's rate, see the top).
function catches(from, to) {
	let n = 0;
	for (let s = Math.max(1, from); s < to; s++) n += s < 75 ? 1 : (s - 50) / 25;
	return n;
}

// An item's Codex record (data/forever/codex/items.json: vendor prices, the skill it asks for), or {} without the
// Codex.
const codexCache = new Map();
function codexItem(ctx, item) {
	const dir = ctx.data.dir || '';
	if (!codexCache.has(dir)) {
		const file = path.join(dir, 'codex', 'items.json');
		codexCache.set(dir, fs.existsSync(file) ? JSON.parse(fs.readFileSync(file, 'utf8')) : {});
	}
	return codexCache.get(dir)[String(item)] || {};
}

// The lowest vendor price of an item, or 0.
function price(ctx, item) {
	const costs = (codexItem(ctx, item).sources || []).filter((s) => s.type === 'vendor' && s.cost > 0).map((s) => s.cost);
	return costs.length ? Math.min(...costs) : 0;
}

// The Fishing skill an item asks before it can be used (Bright Baubles: 100), or 0.
function lureSkill(ctx, item) {
	const it = codexItem(ctx, item);
	return it.reqSkill === 356 && it.reqSkillRank > 0 ? it.reqSkillRank : 0;
}

function itemName(ctx, id) {
	return ctx.data.item(id).name;
}

// " (+50 from skill 50, 1s each)": a lure's or pole's bonus, the skill it asks for and its vendor price, whichever
// are known.
function note(ctx, id, bonus = 0, each = false) {
	const parts = [];
	const s = lureSkill(ctx, id);
	if (bonus) parts.push(`+${bonus}${s > 0 ? ` from skill ${s}` : ''}`);
	const p = price(ctx, id);
	if (p) parts.push(`${money(p)}${each ? ' each' : ''}`);
	return parts.length ? ` (${parts.join(', ')})` : '';
}

// Lures for `n` catches: one per ten minutes of casting (a catch about 15 s).
function luresFor(n) {
	return Math.max(1, Math.ceil((n * 15) / 600));
}

// Artisan Fishing as steps ({ title, tip, lines }, lines unindented): the capital trainers' errands while the data
// makes Nat Pagle's quest follow them (Forever's data does not: he offers it from level 35), his quest, each of his
// four fish at the waters of its fishing location (a Bright Bauble on the pole first where the water loses fish at
// 225), the hand-in and the rank. `level`: a level step first (Fishing + Cooking; the Fishing guide has its own).
function artisanSteps(ctx, { level = false } = {}) {
	const FW = require('./fish-waters');
	const artisan = rankInfo(ctx, 'Fishing', 'Artisan');
	const pagle = ctx.data.quest(PAGLE);
	const out = [];
	const step = (title, tip, lines) => out.push({ title, tip, lines });
	if (level) step(`Reach level ${pagle.minLevel}`, `Nat Pagle's quest needs level ${pagle.minLevel}.`, [`level ${pagle.minLevel}`]);
	const pre = new Set([...(pagle.pre || []), ...(pagle.preAny || []), ...(pagle.preAll || [])].map(Number));
	const errands = [
		['Alliance', 6609],
		['Horde', 6608],
	].filter(([, q]) => pre.has(q));
	for (const [side, id] of errands) {
		const q = ctx.data.quest(id);
		const npc = ctx.data.npc(q.start.npc[0]);
		step(`Accept ${q.title} · ${npc.name}, ${zoneName(ctx, Number(Object.keys(npc.spawns || {})[0]))}`, 'The fishing trainer sends you to Nat Pagle.', [`only ${side}`, `accept ${id}`]);
	}
	for (const [side, id] of errands) step(`Hand in ${ctx.data.quest(id).title} · ${PAGLE_ISLAND}`, 'His island lies off the coast south of Theramore.', [`only ${side}`, `turnin ${id}`]);
	step(`Accept ${pagle.title} · ${PAGLE_ISLAND}`, errands.length ? 'He teaches Artisan Fishing for four fish.' : 'His island lies off the coast south of Theramore.', [`accept ${PAGLE}`]);
	for (const f of PAGLE_FISH) {
		const name = itemName(ctx, f.item);
		const zone = zoneName(ctx, f.zone);
		const lure = f.full > artisan.minSkill ? BRIGHT_BAUBLES : null;
		// The lure is bought here; it goes on the pole at the water (the fish step's row, shown only there while the
		// pole wears none: a lure lasts ten minutes).
		if (lure) step(`Buy 2 ${itemName(ctx, lure)}`, `Fish get away in ${zone} below ${f.full}.`, [`buy ${lure} x2 nearest`]);
		const waters = FW.pickAll(ctx, { maps: [f.zone], object: f.object, minFull: 0, maxFull: 300, perZone: 3 });
		if (!waters.length) throw new Error(`Fishing: no safe water for ${name} in ${zone}`);
		const records = waters.map(({ w, factions }) => FW.waterRecord(ctx, w, factions, { skill: w.full - (lure ? LURE_BONUS[lure] : 0), per: 'yield', value: FW.CATCHES_A_LAP * PAGLE_SHARE, items: [f.item], nodes: null }));
		const lines = records.map((r) => FW.waterLine(ctx, r).trim());
		// `gather Fishing <rank>`: a catch of Fishing's in the bags (the engine picks its waters by the Fishing skill);
		// the quest takes it from the bags at the hand-in.
		const rank = Math.max(1, Math.min(...records.map((r) => r.skill)));
		step(`Fish a ${name} · ${zone}`, 'It bites only here, about one catch in five.', [`collect ${f.item} x1 gather Fishing ${rank}`, ...lines, ...(lure ? [`use ${lure} optional lure`] : [])]);
	}
	step(`Hand in ${pagle.title} · ${PAGLE_ISLAND}`, null, ['zone Dustwallow Marsh', `turnin ${PAGLE}`]);
	step('Train Artisan Fishing', 'Nat Pagle teaches it after his quest.', [...(artisan.minLevel > 1 ? [`level ${artisan.minLevel}`] : []), 'train Fishing Artisan']);
	return out;
}

module.exports = { file: 'fishing', skill: 'Fishing', PAGLE_FISH, LURE_BONUS, catches, luresFor, note, lureSkill, price, itemName, artisanSteps, POLE, SHINY_BAUBLE, NIGHTCRAWLERS, BRIGHT_BAUBLES, FISH_ATTRACTOR, FISHING_RACK };
