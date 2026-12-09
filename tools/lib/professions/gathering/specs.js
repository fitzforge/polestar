'use strict';
// Specs for the generated profession guides (see build.js). Mining, Herbalism
// and Skinning are band specs rendered by build.js; Fishing renders itself.
// scope: 'start' = each race's starting zone, 'next' = the zone after it,
// 'region' = per continent group, 'faction' = anywhere the faction can work.

const { MINING_NODES, HERB_NODES } = require('./tables');
const N = require('./nodes');
const { SKINNING_POINTS } = require('./skinning');
const { GATHERING_NOTE } = require('./notes');
const fishing = require('./fishing');
const secondary = require('./secondary');
const { money, zoneName } = require('./common');

// "Smelt Copper (orange to 25, grey at 70)".
function colours(r) {
	return `${r.name} (${r.yellow > r.learnedAt ? `orange to ${r.yellow}, ` : ''}grey at ${r.grey})`;
}

// The Camping 101 quest of every starting area and Zephras Isle teaches the
// profession's skill-20 camping recipe (Forever).
function campingTip(skill, camp) {
	return `If you sat at your starting area's campfire for The Great Outdoors, the camping guide there also offers Camping 101: ${skill}: hand it in to the ${skill.toLowerCase()} trainer it names once you reach skill 20, for the ${camp} recipe.`;
}

// Forever's gathering manuals: a reward choice of one early quest per starting
// area (quests.json reward choices 247840 / 247841 / 247846); the client spell
// of each adds 2 skill up to 15.
function manualTip(book) {
	return `The first-hour quest of each starting area (Rascally Rodents, Coldridge Valley Mail Delivery, The Woodland Protector, Galgar's Cactus Apple Surprise, A Humble Task, Marla's Last Wish) offers ${book} as a reward: reading it gives 2 skill, up to 15.`;
}

// Quests in a range's area zones that need the profession (quests.json
// `skill`), on the range's first step: " Quests in these zones need
// Skinning: Rough Wolf Pelts (level 7, Helene Peltskinner, Elwynn Forest;
// Alliance)." Camping 101 has its own tip.
function skillQuests(ctx, skillLine, e) {
	if (e.cont) return '';
	const zones = new Set(e.areas.map((l) => l.zone));
	const seen = new Set();
	const out = [];
	for (const q of Object.values(ctx.data.quests || {})) {
		if (!q || q.skill !== skillLine || !zones.has(q.zone) || /^Camping 101/.test(q.title)) continue;
		const races = q.races ? BigInt(q.races) : null;
		const side = races === null ? null : races & 1n && !(races & 2n) ? 'A' : races & 2n && !(races & 1n) ? 'H' : null;
		const giver = q.start && q.start.npc && q.start.npc.length ? (ctx.data.npc(q.start.npc[0]) || {}).name : null;
		const text = `${q.title} (level ${q.level}${giver ? `, ${giver}` : ''}, ${zoneName(ctx, q.zone)}${side ? `; ${side === 'A' ? 'Alliance' : 'Horde'}` : ''})`;
		if (seen.has(text)) continue;
		seen.add(text);
		out.push({ level: q.level, text });
	}
	if (!out.length) return '';
	out.sort((a, b) => a.level - b.level || a.text.localeCompare(b.text));
	const skill = { 182: 'Herbalism', 186: 'Mining', 393: 'Skinning' }[skillLine];
	return out.length > 1 ? ` Quests in these zones need ${skill}: ${out.map((q) => q.text).join(', ')}.` : ` A quest in these zones needs ${skill}: ${out[0].text}.`;
}

// Tier-1 camping item learned at skill 20 (Forever's camps: placed beside a
// campfire, it gives everyone at the camp a buff for an hour).
function campTip(skill, what) {
	return (r) => `${r.name}, Forever's camping item for ${skill}, is taught from skill ${r.learnedAt} (${money(r.cost)}, or free from Camping 101: ${skill}): ${what}, it gives points until ${r.grey}; placed beside a campfire it gives everyone at the camp a buff for an hour.`;
}

function list(nodes, short) {
	return nodes
		.filter((n) => n.color && n.color !== 'grey')
		.map((n) => (n.later ? `${short(n.name)} (from ${n.req}${n.rare ? ', rare' : ''})` : `${short(n.name)} (${n.req}, ${n.color}${n.rare ? ', rare' : ''})`))
		.join(', ');
}

// The node that gives the band the most skill-ups, and the next one when it
// gives at least a quarter as many (rare ones left out): what the band is
// about, lower requirement first.
function title(nodes, short) {
	const useful = nodes.filter((n) => n.gain > 0 && !n.rare);
	const ranked = (useful.length ? useful : nodes.filter((n) => n.gain > 0)).slice().sort((a, b) => b.gain - a.gain);
	const pick = ranked.filter((n, i) => i === 0 || (i === 1 && n.gain >= ranked[0].gain / 4)).sort((a, b) => a.req - b.req || a.name.localeCompare(b.name));
	return pick.map((n) => short(n.name)).join(' & ');
}

// "Peacebloom, Silverleaf 1, Earthroot 15, ...": the herb table by skill,
// Forever's starter herbs left out (they share Peacebloom's and Silverleaf's).
function herbSkills() {
	const by = new Map();
	for (const [name, req] of Object.entries(HERB_NODES)) {
		if (/^(Wilted|Stunted) /.test(name)) continue;
		if (!by.has(req)) by.set(req, []);
		by.get(req).push(name);
	}
	return [...by.entries()].map(([req, names]) => `${names.join(', ')} ${req}`).join(', ');
}

// Header comment lines of at most 76 characters.
function wrap(text) {
	const out = [''];
	for (const word of text.split(' ')) {
		const cur = out[out.length - 1];
		if (cur && cur.length + 1 + word.length > 76) out.push(word);
		else out[out.length - 1] = cur ? `${cur} ${word}` : word;
	}
	return out;
}

const shortOre = (n) => n.replace(/ (Mineral Vein|Vein|Deposit)$/, '');

const mining = {
	file: 'mining',
	skill: 'Mining',
	title: 'Mining 1-300',
	levels: '1-60',
	headerZone: 'Ironforge',
	role: 'mine',
	tool: { item: 2901, name: 'Mining Pick', why: 'keep it in your bags, you cannot mine without it.' },
	shortName: shortOre,
	// Area tuning (areas.js DEFAULTS), found by sweeping the knobs over every band, faction and race of the guide.
	// Ore is sparse, a few veins to a hill, so the areas start small and grow: patchYards 300 (the 400 default leaves a
	// hill's veins in one patch that an elite or the other faction's town at its edge rules out whole), minNodes 2 and
	// minUp 1 (a pair of veins is an area where ore is this sparse), mergeYards 1200 and maxSpan 2200 (neighbouring
	// patches of one name join while the ground stays clear), tierGrowth 0.1 (an area is offered again at a higher
	// level once it holds a tenth more veins), levelShare 0.85 and groundShare 0.4 (the share of its veins its level
	// covers, and the quantile of the ground between them it counts).
	areaTuning: { patchYards: 300, minNodes: 2, minUp: 1, mergeYards: 1200, maxSpan: 2200, tierGrowth: 0.1, levelShare: 0.85, groundShare: 0.4 },
	// Yards' worth of time to stop at a node and gather it (about 5 seconds at a run).
	stopYards: 35,
	points(ctx, map, from, to) {
		return N.nodePoints(ctx.project, { table: MINING_NODES, map, from, to });
	},
	bands: [
		{ from: 1, to: 65, scope: 'start' },
		{ from: 65, to: 125, scope: 'region' },
		{ from: 125, to: 155, scope: 'faction' },
		{ from: 155, to: 175, scope: 'faction' },
		{ from: 175, to: 230, scope: 'faction' },
		{ from: 230, to: 245, scope: 'faction' },
		{ from: 245, to: 275, scope: 'faction' },
		{ from: 275, to: 300, scope: 'faction' },
	],
	bandTitle(nodes) {
		return title(nodes, shortOre);
	},
	camp: 1230161,
	campTip: campTip('Mining', 'a Rough Stone and a Copper Bar each'),
	learnTip: `Turn on Find Minerals (spellbook, General tab) so veins show on the minimap. Forever's starting areas also have Poor Copper Veins (Copper Ore and Rough Stone, from skill 1). ${manualTip('Mining for Dummies')} Trade goods vendors and the junior trainers sell the Apprentice's Mining Pack, a four-slot bag for ore and stone (25c). ${campingTip('Mining', 'Lodestone')}`,
	trainerRecipes: (r) => r.focus === 'Forge' && /^Smelt /.test(r.name),
	recipesWhy: 'smelting at a forge raises Mining too, so smelt what you mine.',
	countNodes: 'nodes',
	// Crafting guides whose materials the band tips count (build.js partnerLine).
	partners: ['Blacksmithing', 'Engineering'],
	bandTip(nodes, e, ctx) {
		const p = ctx.data.professionNamed('Mining');
		const all = ((p && p.recipes) || []).filter((r) => r.source === 'trainer' && /Forge$/.test(r.focus || '') && /^Smelt /.test(r.name));
		const smelts = all.filter((r) => r.focus === 'Forge' && r.learnedAt <= e.from && r.grey > e.from).sort((a, b) => a.learnedAt - b.learnedAt);
		let smelt = smelts.length ? ` Smelt at a forge when your bags fill: ${smelts.map(colours).join(', ')} ${smelts.length > 1 ? 'give' : 'gives'} points too.` : ' Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore.';
		for (const r of smelts.filter((x) => x.reagents.length > 1)) {
			const what = r.reagents.map((g) => `${g.count > 1 ? `${g.count} ` : 'a '}${(ctx.data.item(g.item) || {}).name || `item ${g.item}`}`).join(' and ');
			smelt += ` ${r.name} takes ${what} each: keep bars from the smelts before it.`;
		}
		const names = new Set(nodes.filter((n) => n.color && n.color !== 'grey').map((n) => n.name));
		const dark = all.find((r) => r.focus === 'Black Forge');
		if (names.has('Dark Iron Deposit') && dark) smelt += ` Dark Iron Ore smelts only at the Black Forge in Blackrock Depths (${dark.reagents[0].count} ore a bar).`;
		return `Roam the area and mine every ${list(nodes, shortOre)} node you find until Mining ${e.to}.${smelt}${skillQuests(ctx, 186, e)}`;
	},
	header: [
		'Mining 1-300 for both factions: for each skill band, the areas to roam with',
		'the most nodes the skill can mine (expected skill-ups per yard of a sweep',
		'through them, with the time to mine each node and the nodes\' respawn), each',
		'at the lowest character level safe in it: no creature there more than a level',
		'above that level, no elite by the way between its nodes, and away from the other faction\'s',
		'towns. Nodes are the Forever server\'s own spawns with the chance its spawn',
		'pools keep each up, and what a node gives comes from players\' recorded',
		'gathers (tools/lib/professions/gathering/gathering-nodes.json).',
		'Skill needed per node: Copper 1, Tin and Incendicite 65, Silver and Lesser',
		'Bloodstone 75, Iron 125, Gold 155, Mithril 175, Truesilver and Dark Iron 230,',
		'Small Thorium 245, Rich Thorium 275.',
		'',
		...GATHERING_NOTE,
	],
};

// Zone map ids the Herbalism bands add (`also`).
const ZONE = { Redridge: 1433, Wetlands: 1437, Duskwood: 1431, Hillsbrad: 1424, Stonetalon: 1442, Ashenvale: 1440, Darkshore: 1439, Desolace: 1443, Swamp: 1435, Dustwallow: 1445, Stranglethorn: 1434, Feralas: 1444, Hinterlands: 1425, Azshara: 1447 };

const herbalism = {
	file: 'herbalism',
	skill: 'Herbalism',
	title: 'Herbalism 1-300',
	levels: '1-60',
	headerZone: 'Ironforge',
	role: 'herb',
	stopYards: 35,
	points(ctx, map, from, to) {
		return N.nodePoints(ctx.project, { table: HERB_NODES, map, from, to });
	},
	// `also`: zones the planner offers on top of its ranking (build.js zonePicks), so the paired and crafting guides
	// reach them as the gathering guide's route does: Kalimdor and Eastern Kingdoms places for the characters of
	// each continent who have the skill before the level for the ranked zones (areas keep to what is safe).
	bands: [
		{ from: 1, to: 50, scope: 'start' },
		{ from: 50, to: 100, scope: 'next' },
		{ from: 100, to: 125, scope: 'region', also: { Alliance: [ZONE.Darkshore] } },
		{ from: 125, to: 160, scope: 'faction', also: { Alliance: [ZONE.Redridge, ZONE.Wetlands, ZONE.Ashenvale], Horde: [ZONE.Ashenvale] } },
		{ from: 160, to: 185, scope: 'faction', also: { Alliance: [ZONE.Ashenvale, ZONE.Stonetalon, ZONE.Hillsbrad, ZONE.Desolace, ZONE.Duskwood], Horde: [ZONE.Ashenvale, ZONE.Stonetalon, ZONE.Hillsbrad, ZONE.Desolace] } },
		{ from: 185, to: 210, scope: 'faction', also: { Alliance: [ZONE.Ashenvale, ZONE.Stonetalon, ZONE.Hillsbrad, ZONE.Desolace, ZONE.Duskwood, ZONE.Swamp, ZONE.Dustwallow], Horde: [ZONE.Ashenvale, ZONE.Stonetalon, ZONE.Hillsbrad, ZONE.Desolace, ZONE.Swamp, ZONE.Dustwallow] } },
		{ from: 210, to: 230, scope: 'faction', also: { Alliance: [ZONE.Stranglethorn, ZONE.Swamp, ZONE.Dustwallow, ZONE.Desolace], Horde: [ZONE.Stranglethorn, ZONE.Swamp, ZONE.Dustwallow, ZONE.Desolace] } },
		{ from: 230, to: 260, scope: 'faction', also: { Alliance: [ZONE.Stranglethorn, ZONE.Dustwallow, ZONE.Feralas], Horde: [ZONE.Stranglethorn, ZONE.Dustwallow, ZONE.Feralas] } },
		{ from: 260, to: 285, scope: 'faction', also: { Alliance: [ZONE.Feralas, ZONE.Hinterlands, ZONE.Azshara], Horde: [ZONE.Feralas, ZONE.Hinterlands, ZONE.Azshara] } },
		{ from: 285, to: 300, scope: 'faction', also: { Alliance: [ZONE.Hinterlands, ZONE.Azshara], Horde: [ZONE.Hinterlands, ZONE.Azshara] } },
	],
	bandTitle(nodes) {
		return title(nodes, (n) => n);
	},
	camp: 1229705,
	campTip: campTip('Herbalism', 'a Peacebloom and a Silverleaf each'),
	learnTip: `Turn on Find Herbs (spellbook, General tab) so herbs show on the minimap. Forever's starting areas also have Wilted Peacebloom and Stunted Silverleaf (skill 1). ${manualTip('Wild Harvest')} Trade goods vendors sell the Apprentice's Herb Pouch, a four-slot bag for herbs (25c). ${campingTip('Herbalism', 'Incense Candle')}`,
	countNodes: 'herbs',
	partners: ['Alchemy'],
	bandTip(nodes, e, ctx) {
		const names = new Set(nodes.filter((n) => n.color && n.color !== 'grey').map((n) => n.name));
		const extra = [];
		if (names.has('Mageroyal') || names.has('Briarthorn')) extra.push('Mageroyal and Briarthorn sometimes give a Swiftthistle as well.');
		if (names.has('Stranglekelp')) extra.push('Stranglekelp grows underwater along the shore: watch your breath.');
		if (names.has('Grave Moss')) extra.push('Grave Moss grows in graveyards and crypts.');
		if (names.has('Ghost Mushroom')) extra.push('Ghost Mushroom grows in caves and dark hollows: look inside as well.');
		if (names.has('Purple Lotus')) extra.push('Purple Lotus sometimes gives a Wildvine as well.');
		if (names.has('Gromsblood')) extra.push('Gromsblood grows near demon and satyr camps: pull carefully.');
		// An area without the herb that is orange at the band's start gives fewer points a sweep; say which,
		// so the lower-level zone is a choice (Loch Modan at 125-150 has Bruiseweed, no Kingsblood).
		const orange = nodes.filter((n) => n.color === 'orange' && !n.rare && !n.later).map((n) => n.name);
		for (const herb of orange) {
			const zones = [...new Set(e.areas.filter((l) => !l.area.on.some((p) => p.name === herb)).map((l) => zoneName(ctx, l.zone)))];
			if (zones.length && zones.length < new Set(e.areas.map((l) => l.zone)).size) extra.push(`The areas in ${zones.join(', ')} have no ${herb}, so fewer points: worth it only when the zone suits your level better.`);
		}
		return `Roam the area and pick every ${list(nodes, (n) => n)} you find until Herbalism ${e.to}.${extra.length ? ` ${extra.join(' ')}` : ''}${skillQuests(ctx, 182, e)}`;
	},
	header: [
		'Herbalism 1-300 for both factions: for each skill band, the areas to roam with',
		'the most herbs the skill can pick (expected skill-ups per yard of a sweep',
		'through them, with the time to pick each herb and the herbs\' respawn), each',
		'at the lowest character level safe in it: no creature there more than a level',
		'above that level, no elite by the way between its herbs, and away from the other faction\'s',
		'towns. Herbs are the Forever server\'s own spawns with the chance its spawn',
		'pools keep each up, and what a herb gives comes from players\' recorded',
		'gathers (tools/lib/professions/gathering/gathering-nodes.json).',
		...wrap(`Skill needed per herb: ${herbSkills()}.`),
		'',
		...GATHERING_NOTE,
	],
};

const skinning = {
	file: 'skinning',
	skill: 'Skinning',
	title: 'Skinning 1-300',
	levels: '1-60',
	headerZone: 'Ironforge',
	tool: { item: 7005, name: 'Skinning Knife', why: 'keep it in your bags, you cannot skin without it.' },
	minPoints: 4,
	// Offer a zone's best areas for the levels across a skill band, with every tier of each (build.js zoneAreas).
	spanLevels: true,
	// The world database respawns most skinnable beasts in 300 seconds (the median spawn).
	respawn: 300,
	// Yields per skinning by beast level (gathering-nodes.json `skins`).
	skins: true,
	// Yards' worth of time to kill and skin one beast (about 15 seconds at a run).
	stopYards: 100,
	// Every beast kind is a camp of its own: a rare one may lead and name a
	// waypoint (for nodes, build.js `rareKinds` keeps rare kinds from leading).
	rareLeads: true,
	points: SKINNING_POINTS,
	bands: [
		{ from: 1, to: 50, scope: 'start' },
		// Two bands: the character levels between them (beasts of level 15 open at 50, of 17 at 75).
		// `also`: zones the band offers for a side besides the planner's picks, the places a character of the band's
		// levels skins (map ids: 1411 Durotar, 1412 Mulgore, 1413 The Barrens, 1420 Tirisfal Glades,
		// 1421 Silverpine Forest, 1424 Hillsbrad Foothills, 1426 Dun Morogh, 1429 Elwynn Forest, 1431 Duskwood, 1432
		// Loch Modan, 1433 Redridge Mountains, 1436 Westfall, 1437 Wetlands, 1438 Teldrassil, 1439 Darkshore, 1440
		// Ashenvale). Each starting zone stays while its race is level 5-10 there (a dwarf of 7 at Kharanos skins its boars
		// and bears at 50-75).
		{ from: 50, to: 75, scope: 'next', also: { Horde: [1411, 1412, 1420, 1421], Alliance: [1426, 1429, 1438, 1439, 1436] } },
		{ from: 75, to: 100, scope: 'next', also: { Horde: [1413, 1411, 1412, 1421], Alliance: [1426, 1432, 1439, 1436, 1433] } },
		{ from: 100, to: 125, scope: 'region', also: { Horde: [1413, 1421, 1440], Alliance: [1432, 1439, 1433, 1431] } },
		{ from: 125, to: 150, scope: 'region', also: { Horde: [1413, 1424, 1440], Alliance: [1437, 1424, 1440] } },
		// Kalimdor's beasts of level 20-30 (the Barrens, Stonetalon Mountains 1442, Ashenvale, Thousand Needles 1441),
		// where players' recordings put the Horde's skinners at 150-200 (the planner's picks lean to the Eastern
		// Kingdoms' denser camps, a boat away).
		{ from: 150, to: 175, scope: 'faction', also: { Horde: [1413, 1442, 1440, 1441], Alliance: [1440, 1442] } },
		{ from: 175, to: 200, scope: 'faction', also: { Horde: [1413, 1442, 1440, 1441], Alliance: [1440, 1442] } },
		{ from: 200, to: 225, scope: 'faction' },
		{ from: 225, to: 250, scope: 'faction' },
		{ from: 250, to: 275, scope: 'faction' },
		{ from: 275, to: 300, scope: 'faction' },
	],
	bandTitle(nodes) {
		const lv = nodes.map((n) => n.level);
		return `Beasts ${Math.min(...lv)}-${Math.max(...lv)}`;
	},
	camp: 1229517,
	campTip: campTip('Skinning', 'three Light Leather and two Simple Wood each'),
	learnTip: `${manualTip('Pelt Collecting for Beginners')} Trade goods vendors and the junior trainers sell the Apprentice's Skinning Satchel, a four-slot bag for leather and hides (25c). ${campingTip('Skinning', 'Camp Chair')}`,
	countNodes: 'beasts',
	partners: ['Leatherworking'],
	bandTip(nodes, e, ctx) {
		const names = nodes.filter((n) => n.color && n.color !== 'grey').map((n) => `${n.name} (${n.level}${n.later ? `, needs ${n.req}` : ''})`);
		return `Roam the area and kill and skin ${names.join(', ')} until Skinning ${e.to}; loot each corpse, then skin it, and skin the highest-level beasts your skill allows. A beast of level L needs skill (L-10)x10 up to level 20 and Lx5 above.${skillQuests(ctx, 393, e)}`;
	},
	header: [
		'Skinning 1-300 for both factions: for each skill band, the areas to roam with',
		'the most skinnable beasts of the right level (expected skill-ups per yard of',
		'a sweep through them, with the time to kill and skin each beast), each at the',
		'lowest character level safe in it: no beast or other creature there more than',
		'a level above that level, no elite by the way between its beasts, and away from the other',
		'faction\'s towns. Skill needed: 1 for level 10 and below, (level-10)x10 for',
		'11-20, level x5 above 20. Beast lists per zone are curated',
		'(tools/lib/professions/gathering/skinning.js); levels and spawns come from',
		'npcs.json, and what a skinning gives from players\' recorded gathers.',
		'',
		...GATHERING_NOTE,
	],
};

// The paired guides (a gathering profession with the crafting one it feeds, Fishing + Cooking among them,
// and Tailoring + Enchanting): built from the single guides' plans (../pairs.js).
const { PAIR_SPECS } = require('../pairs');
// Herbalism + Mining: two gathering professions on one route (pair-gathering.js).
const { GATHER_PAIR_SPECS } = require('./pair-gathering');

const SPECS = [mining, herbalism, skinning, fishing, secondary.cooking, secondary.firstAid, ...PAIR_SPECS, ...GATHER_PAIR_SPECS];

module.exports = { SPECS };
