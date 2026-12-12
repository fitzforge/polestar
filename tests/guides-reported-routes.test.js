'use strict';
// Player-reported guide fixes spanning multiple routes, whole-tree invariants, travel and data checks.
// Shared helpers: tests/helpers/guides-reported.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileProject, compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { DATA, SOURCES } = require('../tools/lib/paths');
const { loadWeb } = require('../tools/lib/codex/web');
const { buildSimPack, playGuide, SIMULATE } = require('../tools/lib/playtest');
const { makeProjector, dist } = require('../tools/lib/route/geo');
const { greyLevel } = require('../tools/lib/game/xp');
const {
	skip,
	DUROTARS,
	DUN_MOROGHS,
	ORC_DUROTAR,
	TROLL_DUROTAR,
	DWARF_DUN_MOROGH,
	TELDRASSIL,
	ELWYNN,
	MULGORE,
	TIRISFAL,
	ASHENVALE,
	ASHENVALE_HORDE,
	compiled,
	goals,
	allGuides,
	at,
	is,
	levelFrom,
	holdsQuest,
	working,
	located,
	everyone,
	dungeonOnly,
	forClass,
	yards,
	engineRun,
	stepView,
	BARRENS,
	REDRIDGE,
	HILLSBRAD_HORDE,
	SILVERPINE,
	WETLANDS,
	collects,
	headers,
	BADLANDS,
	STRANGLETHORN_HORDE,
	UN_GORO_ALLIANCE,
	ZEPHRAS_HORDE,
	ZEPHRAS_ALLIANCE,
	STONETALON_HORDE,
	chainFrom,
	forAllOnly,
	routes,
	where,
	stepTips,
	required,
	stepsHolding,
	notesOf,
	refData,
} = require('./helpers/guides-reported');

test(`${MULGORE}: Sharing the Land leads to each gnoll objective and resumes partial progress`, { skip }, () => {
	// The Horde chain runs through the shared Shen'dralas guide since the 0.4.0 level tidy, and the shared Mount Hyjal
	// guide since 0.4.3; their Alliance `next` is not in this Horde pack.
	const pack = buildSimPack(allGuides().filter(f => f.startsWith('forever/horde/') || f === 'forever/40-50/shendralas.guide' || f === 'forever/50-60/mount-hyjal.guide'));
	try {
		assert.deepEqual(pack.diag.errors.filter((e) => !/`next` points to unknown guide "forever\/alliance\//.test(e.message)), []);
		const g = pack.guides.find(g => g.id === MULGORE.slice(0, -6));
		const si = g.steps.findIndex(s => s.goals.some(v => v.quest === 745 && ['kill', 'complete'].includes(v.t))) + 1;
		assert.ok(si > 0);
		for (const cls of ['SHAMAN', 'WARRIOR', 'DRUID']) {
			const [out] = playGuide(pack, g, {
				race: 'Tauren', faction: 'Horde', cls,
				before: 'w.level=12;w.onQuest(745,{{required=10},{required=8},{required=5}})',
				script: `
local E=Polestar.Engine;E.Goto(${si})
local function snap()
 local p=E.GetWaypoint();local v=p and E.GetGuide().steps[p.stepIndex].goals[p.goalIndex]
 return p and {map=p.map,x=p.x,y=p.y,quest=v.quest,npc=v.npc,oi=v.oi}or false
end
local out={snap()}
for _,row in ipairs({{1,9},{1,10},{2,7},{2,8},{3,4}})do w.progress(745,row[1],row[2]);stub.advance(.6);out[#out+1]=snap()end
w.progress(745,3,5);stub.advance(.6)
local done=true;for _,v in ipairs(E.GetStepView(${si}).goals)do if v.quest==745 and v.status~='done'then done=false end end
emit({points=out,done=done})`,
			});
			assert.equal(out.points.length, 6);
			for (const [i, p] of out.points.entries()) {
				assert.ok(p, `${cls}: the active gnoll objective has an arrow`);
				assert.equal(p.map, 1412);
				assert.equal(p.quest, 745);
				// The objectives finished by snapshot i: 2949 (oi 1) after the second, 2950 (oi 2) after the fourth.
				// The arrow leads to an unfinished one, never a finished one (PR #632), in whichever order.
				const open = [[2949, 2950, 2951], [2949, 2950, 2951], [2950, 2951], [2950, 2951], [2951], [2951]][i];
				assert.ok(open.includes(p.npc), `${cls}: arrow ${i} leads to an unfinished objective ${open}, not ${p.npc}`);
				assert.equal(p.oi, [2949, 2950, 2951].indexOf(p.npc) + 1, `${cls}: arrow ${i}'s objective is ${p.npc}'s`);
				assert.equal(typeof p.x, 'number');
				assert.equal(typeof p.y, 'number');
			}
			assert.equal(out.done, true, `${cls}: all three counts finish the work`);
		}
	} finally {
		pack.dispose();
	}
});


// --- Level tidy 0.4.0: three field steps whose drops also come from higher mobs point at the low camp.
test('Horde starts: level tidy: Strider Meat, Poison Water and Darkhound goals point at the low camps', { skip }, () => {
	const near = (g, x, y) => g.x != null && Math.abs(g.x - x) < 0.6 && Math.abs(g.y - y) < 0.6;
	const cases = [
		['forever/horde/skyborne/01-zephras-isle.guide', 92553, 2, 38.6, 43.6],
		[MULGORE, 748, 2, 50.2, 67.0],
		[MULGORE, 766, 3, 50.2, 67.0],
		[MULGORE, 766, 1, 49.8, 65.3],
		[MULGORE, 771, 2, 48.7, 64.5],
		[TIRISFAL, 367, 1, 51.1, 50.5],
		[TIRISFAL, 97558, 2, 51.1, 50.5],
		[TIRISFAL, 375, 1, 60.5, 43.1],
		[TIRISFAL, 97558, 1, 60.5, 43.1],
		[TIRISFAL, 368, 1, 60.8, 28.4],
		[TIRISFAL, 97558, 3, 60.8, 28.4],
	];
	for (const [guide, q, oi, x, y] of cases) {
		const list = goals(guide);
		const { goal } = list[at(list, `${q}.${oi}`, (g) => g.t === 'collect' && g.quest === q && g.oi === oi)];
		assert.ok(near(goal, x, y), `${q}.${oi} points at ${x},${y} (got ${goal.x},${goal.y})`);
	}
});


const CAVES = [
	// Thazz'ril's Pick and Yarrog Baneshadow: "Go in the cave (45 56)".
	...DUROTARS.flatMap((guide) => [
		{ cave: 'the Burning Blade Coven (the pick)', guide, target: (g) => g.t === 'collect' && g.item === 16332, mouth: { map: 1411, x: 45, y: 56 } },
		{ cave: 'Skull Rock', guide, target: (g) => g.t === 'collect' && g.item === 4871, mouth: { map: 1411, x: 55, y: 10 } },
	]),
	...DUN_MOROGHS.flatMap((guide) => [
		// The troll cave's mouth as marked in game (thmastin, PR #16); players' reports put it near 26,79.
		{ cave: 'the Coldridge troll cave', guide, target: (g) => g.t === 'collect' && g.item === 2004, mouth: { map: 1426, x: 26.93, y: 80.03 } },
		// The Grizzled Den's mouth: first marked in game by thmastin at 42.57,54.68, on the slope where a player with no
		// height from the game counted as arrived on the hill above (#5266); now the reporter's mouth, 42.42,54.45, on
		// the den's own floors. Since the level tidy (0.4.0) Frosthowl's fish, at the back of the same den, is taken on
		// this one visit (no second visit from Brewnall).
		{ cave: 'the Grizzled Den', guide, target: (g) => g.t === 'collect' && g.item === 280413, mouth: { map: 1426, x: 42.42, y: 54.45 } },
		// Frostmane Hold's mouth as marked in game (thmastin); its Headhunters guard the way in.
		{ cave: 'Frostmane Hold', guide, target: (g) => g.t === 'kill' && g.quest === 287, mouth: { map: 1426, x: 25.1, y: 50.94 } },
	]),
	// The Mining Tools lie along the tunnel from the entrance: the first goal inside (#612).
	{ cave: 'the Jasperlode Mine', guide: ELWYNN, target: (g) => g.t === 'collect' && g.item === 247816, mouth: { map: 1429, x: 61.6, y: 54.1 } },
	// Pynte (#328): both mouths where the walk in reaches the cave's floor on the navigation grid, not a Classic comment's point beside it.
	{ cave: 'Shadowthread Cave', guide: TELDRASSIL, target: (g) => g.t === 'collect' && g.item === 5167, mouth: { map: 1438, x: 56.69, y: 31.29 } },
	{ cave: 'Fel Rock', guide: TELDRASSIL, target: (g) => g.t === 'collect' && g.item === 5221, mouth: { map: 1438, x: 54.59, y: 52.12 } },
	// The Webbed Forsaken are freed inside the cave: the cocoons' kill goal (#735).
	{ cave: "Night Web's Hollow", guide: TIRISFAL, target: (g) => g.t === 'kill' && g.npc === 271961, mouth: { map: 1420, x: 26, y: 60 } },
];


for (const c of CAVES) {
	test(`${c.guide}: Tom's report: the arrow reaches ${c.cave} through its mouth at ${c.mouth.x},${c.mouth.y}`, { skip }, () => {
		const list = goals(c.guide);
		const i = at(list, c.cave, c.target);
		const before = list.slice(0, i).reverse().find(located);
		assert.ok(before, 'a located goal comes before the target');
		const { t, map, x, y } = before.goal;
		assert.deepEqual({ t, map, x, y }, { t: 'goto', ...c.mouth }, `the waypoint before "${list[i].step.title}" is the mouth`);
	});
}


// Maazias's report (#1450): "walks you to a spot to do nothing": a travel-only step labelled with just the zone's name
// ("The Barrens", a goto south of Camp Taurajo on the way back from the Great Lift, where the hearth is bound) led a
// player who was already in Camp Taurajo back 1,200 yd. Guard over every leveling guide: a step whose only goal is a
// `goto` says where the walk leads (a town, an NPC, a camp), never just the zone's name (or "Back to"/"To" + the name).
// "Into <zone>" labels name a border crossing and stay. Exceptions go in ZONE_GOTO_ALLOW, "file|label" -> the reason.
// The same check for the release: ~/work/maintainer/zone-goto-sweep/srcsteps.py.
const ZONE_GOTO_ALLOW = {};

test('every leveling guide: no travel-only step is labelled with just a zone name (#1450)', { skip: skip || needs('zones.json') }, () => {
	const zones = new Set(['Orgrimmar', 'Thunder Bluff', 'Undercity', 'Stormwind City', 'Ironforge', 'Darnassus']);
	for (const z of Object.values(JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8')))) if (z && z.type === 3 && z.name) zones.add(z.name);
	const GOAL = /^\s+(accept|turnin|kill|collect|interact|use|complete|escort|goto|talk|task|buy|fly|getfp|sethome|hearth|level|train|vendor|explore|enter|cast|money|rep|skill|achieve|die|abandon|destroy|learn)\b/;
	const files = allGuides().filter((f) => /^forever\/(horde|alliance)\//.test(f));
	assert.ok(files.length > 50, `the leveling guides (${files.length})`);
	const bad = [];
	for (const f of files) {
		for (const s of fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8').split(/\n(?=step\b)/)) {
			if (!s.startsWith('step')) continue;
			const goals = s.split('\n').filter((l) => GOAL.test(l));
			const m = goals.length === 1 && goals[0].match(/^\s+goto [\d.]+,[\d.]+(?: map \d+)?(?: (?:era|live))?(?: "([^"]*)")?/);
			if (!m) continue;
			const label = m[1] || s.split('\n')[0].slice(4).trim();
			if (zones.has(label.replace(/^(Back to|To) /, '')) && !ZONE_GOTO_ALLOW[`${f}|${label}`]) bad.push(`${f}: ${s.split('\n')[0]} -> "${label}"`);
		}
	}
	assert.deepEqual(bad, []);
});


// Horde 1-30 audit (#1414): a step gated `when group <quest>` holds only players who answered "Do it with a group",
// but a step whose every goal is `optional` is done at once (Engine Own.holds), so those players were walked past the
// accept, the elite and the hand-in with no arrow (WANTED: Bruuz, Aggor the Young, WANTED: Vulgara). Every Horde
// 1-30 guide: no `when group` step of optional goals only (sweep: ~/work/maintainer/group-optional-sweep).
test('Horde 1-30: a `when group` step has a goal that holds it, so a player who chose the group way is led through it (#1414)', () => {
	const GOAL = /^\s+(accept|turnin|kill|collect|interact|use|complete|escort|goto|talk|task|buy|fly|level|train|vendor|enter|die)\b/;
	const files = allGuides().filter((f) => /^forever\/horde\/(0[2-7]-|orc\/|troll\/|tauren\/|undead\/|skyborne\/)/.test(f));
	assert.ok(files.length >= 11, 'the Horde 1-30 guides are found');
	const bad = [];
	for (const f of files) {
		const steps = fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8').split(/\n(?=step\b)/);
		for (const s of steps) {
			const lines = s.split('\n');
			const goalLines = lines.filter((l) => GOAL.test(l));
			if (lines.some((l) => /^\s+when\s+group\b/.test(l)) && goalLines.length && goalLines.every((l) => /\boptional\b/.test(l.split('--')[0]))) bad.push(`${f}: ${lines[0]}`);
		}
	}
	assert.deepEqual(bad, []);
});


// The same pattern as #365: a quest item bought steps before its turn-in is
// asked for again on the turn-in step, from the same vendor (`nearest`: a
// vendor of the guide's faction), so a player who passed the first buy is
// not sent to the giver empty-handed. Done at once with the item in the bags.
// A buy earlier in the same town visit (every stop from it to the giver
// within a town's reach, no flight or hearth), or a tip on the turn-in step
// saying where to buy another, does the same.
const TOWN_YARDS = 200;

const BUY_AT_TURNIN = [
	// [guide, quest, item, count, vendor npc or 'H' for `nearest` on the Horde, what]
	['forever/alliance/30-40/01-hillsbrad-foothills.guide', 555, 3713, 1, 2381, 'the Soothing Spices for Chef Jessen'],
	['forever/alliance/40-50/01-stranglethorn-vale.guide', 1218, 3713, 3, 4897, 'the Soothing Spices for "Swamp Eye" Jarl, from Theramore'],
	['forever/horde/30-40/04-dustwallow-marsh.guide', 1218, 3713, 3, 'H', 'the Soothing Spices for "Swamp Eye" Jarl, bought in Orgrimmar at the start of the Dustwallow guide'],
	[TELDRASSIL, 99050, 3371, 1, 3614, 'the Empty Vial for Byancie'],
	[TELDRASSIL, 99050, 159, 1, 6736, 'the Refreshing Spring Water for Byancie'],
	['forever/collectibles/mounts/alliance/paladin-charger.guide', 7645, 13724, 20, 10857, 'the Enriched Manna Biscuits for Merideth Carlson, from Chillwind Camp'],
	['forever/collectibles/mounts/neutral/warlock-dreadsteed.guide', 7625, 18687, 1, 14522, "the Xorothian Stardust for Gorzeeki Wildeyes, from Ur'dan in Felwood"],
];

for (const [guide, quest, item, count, vendor, what] of BUY_AT_TURNIN) {
	test(`${guide}: the same pattern as #365, ${what}: asked for again on the step that hands in ${quest}`, { skip }, () => {
		const list = goals(guide);
		const hand = at(list, `turnin ${quest}`, is('turnin', quest));
		const buy = list.slice(0, hand).findLastIndex(({ goal }) => goal.t === 'buy' && goal.item === item);
		assert.ok(buy >= 0, `item ${item} is bought before handing in ${quest}`);
		const sameVisit = list.slice(buy, hand + 1).every(({ goal }) => !['fly', 'hearth'].includes(goal.t)
			&& (!['accept', 'turnin', 'buy', 'goto', 'train'].includes(goal.t) || !located({ goal })
				|| (goal.map === list[hand].goal.map && yards(goal, list[hand].goal) < TOWN_YARDS)));
		const tip = typeof list[hand].step.note === 'string' && /\bbuy\b/i.test(list[hand].step.note);
		assert.ok(list[buy].s === list[hand].s || sameVisit || tip, `the turn-in step, its town visit or its tip buys item ${item} before handing in ${quest}`);
		const { goal } = list[buy];
		assert.ok((goal.count || 1) >= count, `at least the ${count} the quest needs`);
		if (vendor === 'H') {
			assert.ok(goal.candidates && goal.candidates.length > 0, 'vendors to pick the nearest from');
			assert.ok(goal.candidates.some((c) => c.faction && c.faction.includes('H')), 'some of them sell to the Horde');
		} else {
			assert.equal(goal.npc, vendor, `from npc ${vendor}`);
		}
	});
}


// Fyurie's reports (#2535, #2539, #2543, Blackrock Depths' pick-up guide): stories heard from friendly NPCs said
// "Kill". The data build's talk rule (forge-data talk.rs) and forever-db corrections type them as talks, so the
// Codex, the quest database and every guide say "Talk to"; 273's phantom kill and 1560's "Kill Torta" are gone.
test('#2535 #2539 #2543: stories heard from friendly NPCs are talks in the data, not kills', { skip }, () => {
	const kind = (q, i) => ((refData().quests[q] || {}).objectives || [])[i - 1]?.type;
	for (const [q, i, npc] of [[3702, 1, 8879], [4185, 1, 1749], [4224, 1, 9563], [3441, 1, 8479], [3453, 1, 8479], [4022, 2, 9459],
		[4001, 1, 9021], [4342, 1, 9021], [93016, 1, 253471], [93739, 1, 3230], [91294, 4, 246378], [5211, 1, 11064], [96989, 3, 267298]]) {
		assert.equal(kind(q, i), 'talk', `${q}.${i}`);
		assert.equal(refData().quests[q].objectives[i - 1].id, npc, `${q}.${i} is a talk to ${npc}`);
	}
	assert.equal(kind(4022, 1), 'item', 'A Taste of Flame keeps its molt');
	assert.deepEqual(refData().quests[273].objectives.map((o) => o.type), ['event'], 'Resupplying the Excavation: the game lists only its event');
	assert.deepEqual(refData().quests[1560].objectives.map((o) => o.type), ['event'], "Tooga's Quest is the escort to Torta");
	assert.deepEqual(refData().quests[96204].objectives.map((o) => o.type), ['talk', 'event'], "The Windshaper's Wrath: talk to Lumina, then the escort");
	// Fights stay kills: the NPC turns hostile and gives in.
	for (const q of [590, 1447, 1640]) assert.equal(kind(q, 1), 'kill', `${q}`);
});


test(`EpicTibbles's report (#565): a Hunter's Taming the Beast beast reads "Tame", not "Kill", in every guide`, { skip }, () => {
	// The data counts the tame as kill credit on the beast, so the goal stays
	// a `kill` tracking the objective; its text is what the guide window shows.
	const tames = [
		[TELDRASSIL, 6063, 'Webwood Lurker'],
		[DWARF_DUN_MOROGH, 6064, 'Large Crag Boar'],
		[ELWYNN, 94792, 'Rockhide Boar'],
		['forever/alliance/skyborne/01-zephras-isle.guide', 94978, 'Windsong Crawler'],
		[MULGORE, 6061, 'Adult Plainstrider'],
		...DUROTARS.map((guide) => [guide, 6062, 'Dire Mottled Boar']),
	];
	for (const [guide, quest, name] of tames) {
		const { goal } = goals(guide)[at(goals(guide), `${quest}.1 (${name})`, (g) => g.t === 'kill' && g.quest === quest && g.oi === 1)];
		assert.equal(goal.text, `Tame ${name}`, `${guide}: ${name}`);
	}
	// Every kill goal on a Taming Rod objective says so itself.
	let seen = 0;
	for (const guide of allGuides()) {
		for (const { goal } of goals(guide)) {
			const q = goal.t === 'kill' && goal.quest && refData().quests[goal.quest];
			if (q && /Taming Rod to tame/.test(q.objectiveText || '')) {
				assert.match(goal.text || '', /^Tame /, `${guide}: ${goal.quest}.${goal.oi}`);
				seen++;
			}
		}
	}
	assert.ok(seen >= 21, `the seven Hunter starting guides' 21 tames (found ${seen})`);
});


// The data counts the salve's cure and the yeti's fright as kill credit, so the goal stays a `kill`
// tracking the objective; its text says what to do. The hand-written druid guide says it itself; the
// generated leveling guides get it from data/places.json on the next build.
const USE_ITEM_873 = {
	'6124.1': 'Use the Curative Animal Salve on Sickly Deer',
	'6129.1': 'Use the Curative Animal Salve on Sickly Gazelles',
	'5163.1': "Use Umi's Mechanical Yeti beside Legacki",
	'5163.2': "Use Umi's Mechanical Yeti beside Sprinkle",
	'5163.3': "Use Umi's Mechanical Yeti beside Quixxil",
};


test(`#873: data/places.json labels the Curing the Sick and Are We There, Yeti? objectives with the item use, not "Kill"`, () => {
	const { places } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8'));
	for (const [key, label] of Object.entries(USE_ITEM_873)) {
		const [quest, objective] = key.split('.').map(Number);
		assert.equal(places.find((p) => p.quest === quest && p.objective === objective && p.label)?.label, label, `data/places.json labels ${key}`);
	}
});


test(`#873: the druid Cure Poison guide's Curing the Sick goal reads the salve use, not "Kill"`, { skip }, () => {
	for (const quest of [6124, 6129]) {
		const list = goals('forever/class/druid/cure-poison.guide');
		const { goal } = list[at(list, `${quest}.1`, (g) => g.t === 'kill' && g.quest === quest && g.oi === 1)];
		assert.equal(goal.text, USE_ITEM_873[`${quest}.1`]);
	}
});


test(`a Priest's report: an event or escort objective holds its step until the quest is complete`, { skip }, () => {
	// (A Light in the Darkness, 98389, frees the Webbed Forsaken with a kill goal of the cocoons: #735.)
	for (const [guide, quest] of [[TIRISFAL, 99134], [TIRISFAL, 99144], ...DUROTARS.map((guide) => [guide, 99123]), [TELDRASSIL, 99053]]) {
		const list = goals(guide);
		const accept = at(list, `${guide}: accept ${quest}`, is('accept', quest));
		const complete = at(list, `${guide}: complete ${quest}`, is('complete', quest));
		const turnin = at(list, `${guide}: turnin ${quest}`, is('turnin', quest));
		assert.ok(accept < complete && complete < turnin, `${guide}: ${quest} is completed between its accept and its turn-in`);
	}
});


// #2706 (cameronmoten): the Young Panther arrow started at a lone spawn west of the river; players' recordings put most
// Young Panther kills across it at 39-45, 9-15 on both routes. Stranglethorn Tigers come in two groups of about the same
// size, west and east of Nesingwary's camp: the Horde step that also takes the geologists by Lake Nazferiti points at
// the eastern group, and its tip names both. The quest order stays as it was.
test('Stranglethorn Vale 30-40: the Young Panther arrow points across the river, the Horde tiger arrow east toward the lake (#2706)', { skip }, () => {
	const near = (g, x, y) => g.x != null && Math.abs(g.x - x) < 0.6 && Math.abs(g.y - y) < 0.6;
	const cases = [
		['forever/alliance/30-40/04-stranglethorn-vale.guide', 683, 190, 39.81, 11],
		['forever/horde/30-40/03-stranglethorn-vale.guide', 683, 190, 39.81, 11],
		['forever/horde/30-40/03-stranglethorn-vale.guide', 682, 186, 45, 15],
	];
	for (const [guide, npc, q, x, y] of cases) {
		const list = goals(guide);
		const { goal } = list[at(list, `kill ${npc} quest ${q}`, (g) => g.t === 'kill' && g.npc === npc && g.quest === q)];
		assert.ok(near(goal, x, y), `${guide}: kill ${npc} for ${q} points at ${x},${y} (got ${goal.x},${goal.y})`);
	}
});


// #2561's sweep, the whole class: a hand-in the giver takes straight from the
// bags (`turnin ... direct`, never in the log) can only be done with what the
// quest asks for in the bags, and nothing in the quest log tells the guide
// whether they are. A required one holds the route there, so its step must
// either gather the items itself before the hand-in or show only while the
// bags hold them (`when has <item> xN`); work that shared its step and holds
// the route for everyone moves to a step of its own. Each fixed stop is
// pinned below (with the work that must still hold), and every guide is
// checked for the class.
function directNeeds(quest) {
	const out = new Map();
	for (const o of refData().quests[quest].objectives || []) if (o.type === 'item' && o.id) out.set(o.id, o.count || 1);
	return out;
}

// Why step `st`'s required direct hand-in `goal` may sit there without its items, or null.
function directStuck(st, goal) {
	const before = st.goals.slice(0, st.goals.indexOf(goal));
	for (const [item, n] of directNeeds(goal.quest)) {
		const gated = (st.when || []).some((p) => p.k === 'has' && !p.neg && p.item === item && (p.n || 1) >= n);
		// The goals that get it, as the lint's direct-gate reads them (play_rules.rs got_item): a collect, a buy,
		// a craft or an Auction House buy (Negolash's wings, #2711), each a bag count.
		const gathered = before.some((g) => ['collect', 'buy', 'craft', 'auction'].includes(g.t) && g.item === item && !g.optional);
		if (!gated && !gathered) return `item ${item} x${n}: neither gathered in the step nor a \`when has\``;
	}
	return null;
}

// A step shown only while the bags hold an item (`when has I`) stops applying the moment the item is used up, so
// nothing may follow the goal that uses it up (a `use`, an accept the item starts, a hand-in that takes it) but what
// that goal hands over (a collect of its reward): the rest of the step would be passed half done. A goal of the same
// quest objective as a `use` is no rest: the use is what ticks it (each Farmers' Memento at its grave, What We Lost).
test('Every guide: a step gated on carrying an item holds no work after the goal that uses the item up (#2561 sweep)', { skip }, () => {
	const bad = [];
	for (const guide of allGuides()) {
		for (const st of compiled(guide).steps) {
			for (const p of (st.when || []).filter((w) => w.k === 'has' && !w.neg)) {
				const uses = (g) => (g.t === 'use' && g.item === p.item) || (g.t === 'accept' && g.item === p.item)
					|| (g.t === 'turnin' && refData().quests[g.quest] && directNeeds(g.quest).has(p.item));
				const at = st.goals.findIndex(uses);
				if (at < 0) continue;
				const used = st.goals[at];
				const sameObjective = (g) => used.t === 'use' && used.quest && g.quest === used.quest && g.oi === used.oi;
				const after = st.goals.slice(at + 1).filter((g) => !g.optional && g.t !== 'collect' && g.t !== 'note' && !uses(g) && !sameObjective(g));
				if (after.length) bad.push(`${guide} "${st.title}" (has ${p.item}): ${after.map((g) => `${g.t} ${g.quest || g.item || ''}`).join(', ')}`);
			}
		}
	}
	assert.deepEqual(bad, []);
});

test('Every guide: no required hand-in straight from the bags can hold the route without its items (#2561 sweep)', { skip }, () => {
	const bad = [];
	for (const guide of allGuides()) {
		for (const st of compiled(guide).steps) {
			for (const goal of st.goals) {
				if (goal.t !== 'turnin' || !goal.direct || goal.optional || !refData().quests[goal.quest]) continue;
				const why = directStuck(st, goal);
				if (why) bad.push(`${guide} "${st.title}" turnin ${goal.quest}: ${why}`);
			}
		}
	}
	assert.deepEqual(bad, []);
});


// Objective numbers written against an older objective list: A Moon-Kissed
// Blade (95036) has four lines, Trevan's notes first; The Tarnished (91317)
// lists Rudolph Gelhardt's Head first; both copies of Storm, Earth, and Fire
// (79358, 79361) list the Water, Earth, Fire and Air totems; Defending the
// Dead (96259) lists the Hatchlings first (players' recordings, Forever's
// quest data). A goal on another line's number ticks with that line. Read
// from the guide text, so it runs without data/forever.
test('Objective numbers point at the line the game counts for each target: A Moon-Kissed Blade, The Tarnished, Storm, Earth, and Fire, Defending the Dead', () => {
	const QUESTS = [95036, 91317, 79358, 79361, 96259];
	const order = fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'data', 'quest_objective.jsonl'), 'utf8').split('\n').filter(Boolean).map((l) => JSON.parse(l)).filter((o) => QUESTS.includes(o.quest));
	const n = (quest, target) => (order.find((o) => o.quest === quest && o.target === target) || {}).n;
	assert.deepEqual([n(95036, 267454), n(95036, 6994), n(95036, 267361), n(95036, 272448)], [1, 2, 3, 4], "Forever's quest data: the notes, the lumber, the ingot, the gem");
	assert.deepEqual([n(91317, 270435), n(91317, 259434), n(91317, 259433)], [1, 2, 3], "Forever's quest data: the head, the Drudges, the Zealots");
	for (const q of [79358, 79361]) assert.deepEqual([n(q, 274046), n(q, 274045), n(q, 274044), n(q, 274047)], [1, 2, 3, 4], `Forever's quest data: ${q} lists water, earth, fire, air`);
	assert.deepEqual([n(96259, 264079), n(96259, 264083)], [1, 2], "Forever's quest data: the Hatchlings, then the Soldiers");
	const target = { kill: 'npc', talk: 'npc', collect: 'item', interact: 'object' };
	const wrong = [];
	let checked = 0;
	const root = path.join(OFFICIAL_DIR, 'forever');
	for (const rel of fs.readdirSync(root, { recursive: true }).filter((f) => f.endsWith('.guide')).sort()) {
		const guide = parseGuide(fs.readFileSync(path.join(root, rel), 'utf8'), rel, new Diagnostics());
		for (const g of guide.steps.flatMap((s) => s.goals)) {
			if (!QUESTS.includes(g.quest) || g.oi === undefined || !target[g.verb]) continue;
			checked++;
			const want = n(g.quest, g[target[g.verb]]);
			if (g.oi !== want) wrong.push(`forever/${rel}:${g.line} quest ${g.quest}.${g.oi} for ${target[g.verb]} ${g[target[g.verb]]}: the game counts it on ${g.quest}.${want}`);
		}
	}
	assert.deepEqual(wrong, []);
	assert.equal(checked, 17, 'the lines of every guide that number these objectives');
});


// --- Silverpine (Wyatt R, #161; Rupert, #229): Dalar Dawnweaver did not offer
// Stop the Spread to an Undead at 19 or a Tauren at 21 on the route, though
// the data gives it to every Horde race with no prerequisite.

test(`Rupert's and Wyatt R's reports: no guide sends you to Dalar Dawnweaver or the refugees for Stop the Spread (#229, #161)`, { skip }, () => {
	for (const guide of allGuides()) {
		const asked = goals(guide).filter(({ goal }) => goal.quest === 98299);
		assert.deepEqual(asked.map(({ goal }) => goal.t), [], `${guide} has no goal for 98299`);
	}
});


// RyxY's report (#4597): the Burning Steppes guide asked for To Serve Kum'isha (2521) when a Flawless Draenethyst
// Sphere dropped, but Kum'isha never gives that old copy (players' recordings): her Forever version (93685) comes after
// The Found One (93684), a chain the route does not take. No guide asks for 2521 or 2522. The old copies stay in the
// data: the old Kum'isha's Endeavors (2522) follows 2521 and is the Emerald Encrusted Chest's only quest source until
// the rewards of its Forever copy (93686) are known.
test('RyxY\'s report (#4597): no guide asks for the old To Serve Kum\'isha', { skip }, () => {
	for (const G of allGuides()) {
		for (const { goal } of goals(G)) assert.ok(![2521, 2522].includes(goal.quest), `${G}: ${goal.t} ${goal.quest}`);
	}
});


// --- Darkshore (lax, #924): "Level 20" said "grind on Elder Darkshore
// Thresher" but its arrow led to 33.3,40.7 by Auberdine, a camp of the lower
// Darkshore Threshers (both drop the Thresher Eyes worked there). The Elders
// spawn only on the south and north coasts; players' recordings see them only
// there. The same pattern everywhere: a grind's arrow is at the mob it names.

test(`lax's report (#924): every grind's arrow leads to a spawn of the mob it names`, { skip }, () => {
	const byName = new Map();
	for (const n of Object.values(refData().npcs)) if (n.name) byName.set(n.name, [...(byName.get(n.name) || []), n.id]);
	const world = (map, x, y, f) => {
		const fr = (f === 'e' ? refData().mapFrames.era : refData().mapFrames.forever || {})[map] || refData().eraFrame(map);
		return fr && { c: fr.c, wx: fr.top + ((fr.bottom - fr.top) * y) / 100, wy: fr.left + ((fr.right - fr.left) * x) / 100 };
	};
	const offenders = [];
	let grinds = 0;
	for (const guide of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		for (const step of compiled(guide).steps) {
			step.goals.forEach((goal, i) => {
				const next = step.goals[i + 1];
				if (goal.t !== 'goto' || goal.map == null || !next || next.t !== 'level' || next.note !== `grind on ${goal.text}`) return;
				grinds++;
				const g = world(goal.map, goal.x, goal.y, goal.f);
				const yd = Math.min(...(byName.get(goal.text) || []).flatMap((id) => refData().spawns('npc', id)).flatMap((s) => s.pts.map((p) => {
					const w = world(s.map, p[0], p[1], s.f);
					return w && g && w.c === g.c ? Math.hypot(w.wx - g.wx, w.wy - g.wy) : Infinity;
				})));
				if (!(yd <= 400)) offenders.push(`${guide} step ${step.title}: ${goal.text} at ${goal.x},${goal.y} map ${goal.map} (${Math.round(yd)} yd off)`);
			});
		}
	}
	assert.ok(grinds > 10, 'the grinds are found');
	assert.deepEqual(offenders, [], 'grind arrows away from the mob they name');
});

const TANARIS_ALLIANCE = 'forever/alliance/40-50/04-tanaris.guide';


test('#213: quests whose giver the route already stands at are taken there, not on a walk back', { skip }, () => {
	// Each case: the quest, and the goals of a step at its giver the route stands at, any one of which may
	// hold its accept. Simmer stands beside Calvin at Solliden: Fields of Grief at either pass by him.
	for (const [guide, quest, withGoals, what] of [
		[TIRISFAL, 365, [is('accept', 590), is('accept', 8)], "Calvin's duel at Solliden or Calvin's letter on the walk in from Deathknell"],
		[TANARIS_ALLIANCE, 2781, [is('accept', 2875)], "Andre Firebeard's poster at Steamwheedle Port"],
		[STRANGLETHORN_HORDE, 192, [is('turnin', 191)], "Panther Mastery's second turn-in"],
	]) {
		const list = goals(guide);
		const take = at(list, `${guide}: accept ${quest}`, is('accept', quest));
		const steps = withGoals.map((p) => list.findIndex(({ goal }) => p(goal))).filter((i) => i >= 0).map((i) => list[i].step);
		assert.ok(steps.length > 0, `${guide}: ${what} is in the guide`);
		assert.ok(steps.includes(list[take].step), `${guide}: ${quest} is taken at ${what}`);
	}
});


// --- Sweep from Rohkin's #957 (PR #970): an item collected from mobs before the
// quest that kills the same mobs is taken, then those mobs cleared again for it.
// Badlands: Hammertoe's Digsite asked for the Rock Elemental Shards (Badlands
// Reagent Run, 2500.3), whose only droppers are rock elementals far from the dig;
// the Dustbowl's Lesser Rock Elementals are killed after Lotwil's Study of the
// Elements: Rock (710) at Agmond's End. Stranglethorn (Horde): Nesingwary's step
// asked for all 25 Bloody Bone Necklaces (596) from the Bloodscalps that Bloodscalp
// Ears (189) and Headhunting (582) kill again later; the Ruins of Zul'Kunda step,
// before the hand-in, finishes them.
test('Sweep from #957: a drop is collected with the later quest that kills the same mobs, not in a clear before it', { skip }, () => {
	for (const [guide, item, quest, take, what] of [
		[BADLANDS, 7848, 2500, 710, "Rock Elemental Shards after Lotwil's Study of the Elements: Rock"],
		['forever/horde/40-50/01-stranglethorn-vale.guide', 3915, 596, 582, "Bloody Bone Necklaces after Nimboya's Headhunting"],
	]) {
		const list = working(goals(guide));
		const accept = at(list, `${guide}: accept ${take}`, is('accept', take));
		const work = list.map((e, i) => [e, i]).filter(([{ goal }]) => goal.t === 'collect' && goal.quest === quest && goal.item === item);
		assert.ok(work.length > 0, `${guide}: the ${what} have a goal`);
		for (const [{ step }, i] of work) assert.ok(i > accept, `${guide}: ${what}, not in "${step.title}"`);
	}
});


// Every leveling guide with a profession quest still plays to the end for a
// character who already has the profession (tests/guides.test.js plays them
// all without one).
test('the leveling guides with profession quests play to the end for a character with the profession', { skip }, () => {
	const pack = buildSimPack([...DUROTARS, ...DUN_MOROGHS, TELDRASSIL, ELWYNN]);
	try {
		const learn = (line, name) => `w.skills[${line}] = { name = "${name}", rank = 1, maxRank = 75 }`;
		const cook = `${learn(185, 'Cooking')} ${learn(164, 'Blacksmithing')}`;
		for (const [guide, race, faction, skills, quest] of [
			[ORC_DUROTAR, 'Orc', 'Horde', learn(333, 'Enchanting'), null],
			[TROLL_DUROTAR, 'Troll', 'Horde', learn(333, 'Enchanting'), null],
			[DUN_MOROGHS[0], 'Dwarf', 'Alliance', cook, 384],
			[DUN_MOROGHS[1], 'Gnome', 'Alliance', cook, 384],
			[TELDRASSIL, 'NightElf', 'Alliance', learn(185, 'Cooking'), 4161],
			[ELWYNN, 'Human', 'Alliance', learn(393, 'Skinning'), null],
		]) {
			const g = pack.guides.find((x) => `${x.id}.guide` === guide);
			assert.ok(g, `${guide} compiles`);
			const [out, done] = playGuide(pack, g, { race, faction, cls: 'WARRIOR', before: skills, script: `${SIMULATE}\nemit({ quest = ${quest || 0} > 0 and C_QuestLog.IsQuestFlaggedCompleted(${quest || 0}) or false })` });
			assert.equal(out.stuck, undefined, `${guide} (${race}) is not stuck: ${JSON.stringify(out.stuck)}`);
			assert.ok(out.done, `${guide} (${race}) plays to the end`);
			if (quest) assert.equal(done.quest, true, `${guide}: a cook does ${quest}`);
		}
	} finally {
		pack.dispose();
	}
});


test('a quest with objectives is completed or collected between its accept and its turn-in', { skip }, () => {
	for (const [guide, quest, t, count] of [
		[MULGORE, 96661, 'complete', 1],
		...DUN_MOROGHS.map((guide) => [guide, 96629, 'complete', 1]),
		[UN_GORO_ALLIANCE, 3845, 'collect', 3],
	]) {
		const list = goals(guide);
		const accept = at(list, `${guide}: accept ${quest}`, is('accept', quest));
		const turnin = at(list, `${guide}: turnin ${quest}`, is('turnin', quest));
		const between = list.slice(accept + 1, turnin).filter(({ goal }) => is(t, quest)(goal));
		assert.equal(between.length, count, `${guide}: ${count} ${t} goal(s) for ${quest} between its accept and its turn-in`);
	}
});


// Escorts and events start at their NPC in the step before and follow it, so
// a bare `complete` is right there: the arrow has the NPC to lead to.
const FOLLOWS_AN_NPC = new Set([
	5821, // Bodyguard for Hire: the Gizelton caravan escort (Desolace)
	665, // Sunken Treasure: escort Doctor Draxlegauge (Arathi Highlands)
	660, // Hints of a New Plague?: escort Kinelory (Arathi Highlands)
	4491, // A Little Help From My Friends: escort Ringo (Un'Goro Crater)
	863, // The Escape: escort Wizzlecrank (The Barrens)
	7622, // The Balance of Light and Shadow: the event at Eris Havenfire
]);


test('every step with a quest objective to do has a goal the arrow can lead to', { skip }, () => {
	const offenders = [];
	for (const guide of allGuides()) {
		const steps = [...new Set(goals(guide).map(({ step }) => step))];
		steps.forEach((step, i) => {
			const open = step.goals.filter((g) => g.t === 'complete' && !FOLLOWS_AN_NPC.has(g.quest));
			if (open.length && !step.goals.some((g) => g.map != null && g.x != null)) offenders.push(`${guide} step ${i + 1} (${step.title}): complete ${open.map((g) => g.quest).join(', ')}`);
		});
	}
	assert.deepEqual(offenders, [], 'steps whose objectives have no place');
});


// A turn-in's place does not lead to the objective (Dun Morogh, Rumbleshot's
// Ammo: the arrow sent players to Hegnar while the Ammo Crate stands by
// Mountaineer Gretchen). When the data knows where every objective of a quest
// is (an item that drops from a spawned NPC or object, an object to use, or a
// place to reach: an area trigger with a position, like The Red Crystal's
// "Locate the large, red crystal", #241), a bare `complete` is not enough: the
// step needs a placed goal of its own for that quest (`collect <item> quest
// <id>.<n>`, `interact`, `complete <id> @x,y`) or a questless one (`goto`,
// `use @x,y`).
const OBJECTIVE_WITHOUT_A_PLACE = new Set([
	339, 340, 341, 342, // Green Hills of Stranglethorn: pages drop at random across the zone
	96605, 96608, // The Great Outdoors: the campfire is built with a spell, not clicked
	6134, // Ghost-o-plasm Round Up: the spectres come to the Ghost Magnets in the Kodo Graveyard, not their data spawn
	1699, // The Rethban Gauntlet: the trigger is at the first fork inside the Rethban Caverns, and its mouth is not marked yet (tests/guides-caves.test.js)
]);


test('Rumbleshot\'s Ammo, The Red Crystal: every objective the data can place has a goal of its own, not only the turn-in', { skip }, () => {
	const placed = (g) => g.map != null && g.x != null;
	const spawned = (x) => !!x && Object.keys(x.spawns || {}).length > 0;
	const knownPlace = (o) =>
		o.type === 'item'
			? Object.keys(refData().items[o.id]?.drops?.npc || {}).some((n) => spawned(refData().npcs[n])) || Object.keys(refData().items[o.id]?.drops?.object || {}).some((n) => spawned(refData().objects[n]))
			: o.type === 'object'
				? spawned(refData().objects[o.id])
				: o.type === 'event' && o.id != null && placed(o); // an area trigger; an escort's or a script's event has no id
	const offenders = [];
	for (const guide of allGuides()) {
		compiled(guide).steps.forEach((step, i) => {
			for (const g of step.goals) {
				if (g.t !== 'complete' || placed(g) || OBJECTIVE_WITHOUT_A_PLACE.has(g.quest)) continue;
				const objectives = refData().quests[g.quest]?.objectives || [];
				if (!objectives.length || !objectives.every(knownPlace)) continue;
				const leads = (o) => placed(o) && (o.quest === g.quest ? o.t !== 'accept' && o.t !== 'turnin' : o.quest == null && (o.t === 'goto' || o.t === 'use'));
				if (step.goals.some(leads)) continue;
				offenders.push(`${guide} step ${i + 1} (${step.title}): complete ${g.quest}`);
			}
		});
	}
	assert.deepEqual(offenders, [], 'objectives led to only by their turn-in, or not at all');
});


// --- Boats in open water (Fitz's playtest at the Auberdine pier): a boat's
// stop in travel.json is where the ship stands (TaxiPathNode), most of them in
// open water 12-14 yd off the pier. A goto there completes only within 8 yd of
// it, so the step cannot finish without swimming and the arrow points into the
// sea. Every goto at a transport (within 40 yd of its stop) is on walkable
// ground: dry deck, pier or platform within 8 yd, on the navigation grid.

const NAV = path.join(__dirname, '..', 'data', 'local', 'nav');

const navIndex = fs.existsSync(path.join(NAV, 'index.json')) ? JSON.parse(fs.readFileSync(path.join(NAV, 'index.json'), 'utf8')) : null;

const navSkip =
	skip ||
	needs('travel.json', 'zones.json') ||
	(!navIndex ? 'no navigation build in data/local/nav (node tools/polestar.js nav build)' : navIndex.version !== require('../tools/lib/nav/grid/format').VERSION ? `data/local/nav is tile version ${navIndex.version}: rebuild it (node tools/polestar.js nav build)` : false);


test("Fitz's playtest: every goto at a boat, zeppelin or tram stop is on its deck or pier, not in the water", { skip: navSkip }, () => {
	const { openNav } = require('../tools/lib/nav/path');
	const { FLAG, TILE_CELLS, cellOf } = require('../tools/lib/nav/grid/format');
	const { Geo } = require('../tools/lib/planner/geo');
	const read = (f) => JSON.parse(fs.readFileSync(path.join(DATA, f), 'utf8'));
	const nav = openNav({ dir: NAV });
	const geo = new Geo(read('map-frames.json'), read('zones.json'));
	const stops = read('travel.json').transports.flatMap((t) => ['a', 'b'].map((side) => ({ id: `${t.id} (${t[side].name})`, ...t[side] })));
	// A dry walkable surface in the cell at (wx, wy): not swim or blocked, above any water there, in a region the
	// router snaps to (not a pocket under the deck).
	const dry = (c, wx, wy) => {
		const a = cellOf(wx, wy);
		const t = nav.tile(c, a.col, a.row);
		if (!t) return false;
		const k = a.j * TILE_CELLS + a.i;
		const s = [];
		for (let e = t.first[k]; e < t.first[k + 1]; e++) s.push({ e, z: t.z[e], f: t.flags[e] });
		const water = Math.max(-Infinity, ...s.filter((q) => q.f & FLAG.SWIM).map((q) => q.z));
		return s.some((q) => !(q.f & (FLAG.SWIM | FLAG.BLOCKED)) && q.z > water && (nav.regionSize(c, a.col, a.row, q.e) ?? 1000) >= 1000);
	};
	const nearDry = (c, wx, wy) => {
		if (dry(c, wx, wy)) return true;
		for (let r = 2; r <= 8; r += 2) for (let deg = 0; deg < 360; deg += 15) if (dry(c, wx + r * Math.cos((deg * Math.PI) / 180), wy + r * Math.sin((deg * Math.PI) / 180))) return true;
		return false;
	};
	const offenders = new Set();
	let checked = 0;
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (goal.t !== 'goto') continue;
			const w = geo.toWorld(goal.map, goal.x, goal.y, goal.f || 'l');
			if (!w) continue;
			const stop = stops.find((s) => s.c === w.c && Math.hypot(s.wx - w.wx, s.wy - w.wy) <= 40);
			if (!stop) continue;
			checked++;
			if (!nearDry(w.c, w.wx, w.wy)) offenders.add(`${guide} step "${step.title}": goto ${goal.x},${goal.y} "${goal.text}" by ${stop.id}`);
		}
	}
	assert.ok(checked >= 10, `the guides' transport gotos are found (${checked})`);
	assert.deepEqual([...offenders], [], 'transport gotos with no deck or pier within 8 yd');
});


// #2876 (Shuurajou, Wetlands): "Boat to Auberdine" at Menethil pointed at 4.5,56.7, the boat's own stop in the
// water 11 yd off the end of the pier; standing on the pier where the boat docks the player never came within the
// goto's 8 yd, and the arrow kept sending them on. The test above needs a navigation build and skips without
// one; this one needs only travel.json: every goto at a transport stop with a boarding point (`board`, the deck or
// pier the walk to the ship ends on) is within the 8 yd a goto completes in of that point.
test('#2876: every goto at a boat or airship stop with a boarding point completes standing on it', { skip: skip || needs('travel.json', 'zones.json') }, (t) => {
	const { Geo } = require('../tools/lib/planner/geo');
	const read = (f) => JSON.parse(fs.readFileSync(path.join(DATA, f), 'utf8'));
	const geo = new Geo(read('map-frames.json'), read('zones.json'));
	const stops = read('travel.json').transports.flatMap((t) => ['a', 'b'].map((side) => ({ id: `${t.id} (${t[side].name})`, ...t[side] }))).filter((s) => s.board);
	if (!stops.length) return t.skip('travel.json has no boarding points (public build without navigation grid)');
	const offenders = [];
	let checked = 0;
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (goal.t !== 'goto') continue;
			const w = geo.toWorld(goal.map, goal.x, goal.y, goal.f || 'l');
			if (!w) continue;
			const stop = stops.find((s) => s.c === w.c && Math.hypot(s.wx - w.wx, s.wy - w.wy) <= 40);
			if (!stop) continue;
			checked++;
			const d = Math.hypot(stop.board.wx - w.wx, stop.board.wy - w.wy);
			if (d > 8) offenders.push(`${guide} step "${step.title}": goto ${goal.x},${goal.y} "${goal.text}" is ${Math.round(d)} yd from ${stop.id}'s boarding point`);
		}
	}
	assert.ok(checked >= 10, `the guides' transport gotos are found (${checked})`);
	assert.deepEqual(offenders, [], 'transport gotos out of reach from the boarding point');
});


// #2881 (gidi, Horde Dustwallow Marsh): Questioning Reethe (1273) is an escort (Ogron walks to Reethe with whoever took
// it), but its text never says escort, so the guide window showed no escort line under its accept. The correction marks
// it; the compiled guides carry it from the next data build.
test('#2881: Questioning Reethe is an escort', { skip }, () => {
	const { isEscort } = require('../tools/lib/dsl/escort');
	const fix = loadCorrections().quests['1273'];
	assert.equal(fix && fix.set.escort, true, 'the correction marks 1273 an escort');
	assert.ok(isEscort({ ...refData().quests[1273], ...fix.set }), 'the compiler reads it as one');
});


// #2927 (Emil, Alliance Riverglades): Helping Hands (94861) is an escort (Hurley walks to Curly with whoever took it,
// and it fails if he does not make it), but its text never says escort, so While you're here offered "go with Hurley
// to save Curly" at Curly's spot, where nothing happens without Hurley. The sweep over every quest whose event
// objective or text reads like an escort found Supplies to Auberdine (976, Feero Ironhand: 6 of 12 recorded runs
// failed). The corrections mark them; the compiled guides carry it from the next data build.
test('#2927: Helping Hands and Supplies to Auberdine are escorts', { skip }, () => {
	const { isEscort } = require('../tools/lib/dsl/escort');
	for (const q of [94861, 976]) {
		const fix = loadCorrections().quests[q];
		assert.equal(fix && fix.set.escort, true, `the correction marks ${q} an escort`);
		assert.ok(isEscort({ ...refData().quests[q], ...fix.set }), `the compiler reads ${q} as one`);
	}
});


// #2948 (Boxbonny123, Alcaz Prison's pick-up guide): Our Man in Theramore (95194) asks you to find Shaw's agent, Sully
// McCleary, in Theramore: players' recordings tick the line while his window is open (8 people). The data counted it a
// kill of npc 4396, the server's credit id and also the Mudrock Tortoise, so the guide said to kill turtles. The
// correction makes it a talk to him; the Codex carries it from the next data build.
test('#2948: Our Man in Theramore is a talk to Sully McCleary, not a kill', () => {
	const fix = loadCorrections().quests['95194'];
	assert.deepEqual(fix && fix.set.objectives.map((o) => [o.type, o.id]), [['talk', 260146]]);
});


// #2631 (rodriso, Booty Bay): Nearby services listed Zarena Cromwind, a weaponsmith, as a food and drink vendor: the data
// had Friendship Bread (23160) and Freshly-Squeezed Lemonade (23161), Love is in the Air goods, as everyday stock. Her
// shop has no food (the reporter's screenshot; 12 people recorded her stock), and every vendor row of the two goods is
// conditional on the server. The correction takes both off the eight vendors.
test('#2631: the Love is in the Air food is off the everyday stock of Zarena Cromwind and the other seven', () => {
	const items = loadCorrections().items;
	for (const item of ['23160', '23161']) {
		const gone = (items[item] && items[item].removeVendors) || [];
		for (const npc of [2482, 3044, 4165, 5173, 5698, 11038, 14450, 15006]) assert.ok(gone.includes(npc), `${item} off npc ${npc}`);
	}
});


// #2882 (Redrett, Krol'dok Stronghold's pick-up guide): Chogg'Zac (256899) stands in one spot in the Sunnyglade cave;
// the data listed 14 points spread east of him, and the arrow led about 80-90 yards off. Players' recordings: 51 people
// killed him at 44.9,51.2 (median of each person's spots).
test("#2882: Chogg'Zac's spot is where players kill him", { skip }, () => {
	const fix = (loadCorrections().npcs[256899] || {}).set;
	const pts = fix && fix.spawns && fix.spawns[2548] && fix.spawns[2548].pts;
	assert.ok(pts && pts.length === 1, 'one spot');
	assert.ok(Math.hypot(pts[0][0] - 44.9, pts[0][1] - 51.2) < 0.3, `at 44.9,51.2 (got ${pts[0]})`);
});


// #2882's class: elites players kill in one spot while the data's points spread around them (players' recordings: the
// median of each person's kill spots; four in five people within 0.3-0.84 of it). Each gets that one spot. Camps of
// several spawns (the Razormane, Scarlet and Sandfury ones) and elites that walk a path (Uruson, Timber, Heartrazor) keep
// their points.
test("#2882's sweep: the elites players kill in one spot have that spot", { skip }, () => {
	const spots = {
		255906: [2548, 16.2, 73.1], // Snargl
		256891: [2548, 29.8, 41.2], // Executioner Morg
		263615: [2548, 59.5, 29.0], // Krek the Noxious
		272116: [1438, 51.4, 44.8], // Xethorr the Wicked
		271458: [1437, 60.9, 22.0], // Neru
		271462: [1437, 67.6, 71.2], // Golm
		271338: [1437, 77.4, 47.1], // Ados
		259897: [1421, 49.7, 87.9], // Old Fire-Eye
		222233: [1444, 74.9, 25.4], // Ohk'zi
		222286: [1444, 66.7, 38.7], // Namida Grimtotem
		218032: [1417, 69.3, 81.7], // Witherbark Goliath
	};
	const npcs = loadCorrections().npcs;
	for (const [id, [map, x, y]] of Object.entries(spots)) {
		const pts = (((npcs[id] || {}).set || {}).spawns || {})[map];
		assert.ok(pts && pts.pts.length === 1, `${id}: one spot on map ${map}`);
		assert.ok(Math.hypot(pts.pts[0][0] - x, pts.pts[0][1] - y) < 0.3, `${id}: at ${x},${y} (got ${pts.pts[0]})`);
	}
	for (const camp of [267314, 267308, 4280, 5646, 14428, 1132, 5934]) assert.ok(!(npcs[camp] || {}).set, `${camp}: left as it is`);
});


// --- Typed coordinates on the wrong map (Fitz's playtest: Darkshore's "Boat to
// Stormwind" pointed into Moonglade). Coordinates without `map` are on the zone
// in effect, and a `zone` line holds for the steps after it, even when its step
// is for some characters only: the Night Elf Druids' Moonglade trip set zone
// Moonglade for the rest of Darkshore, and a Paladin trip set Thunder Bluff for
// the Barrens Warlocks' summoning circle in Orgrimmar. Each such goal is on the
// zone every character who sees it is in: the last `zone` line of the steps
// that character sees.

test("Fitz's playtest: typed coordinates are on the zone of every character who sees them", { skip: skip || needs('races.json') }, () => {
	const { characterKeys } = require('../tools/lib/dsl/conditions');
	const races = JSON.parse(fs.readFileSync(path.join(DATA, 'races.json'), 'utf8'));
	const classesOf = (race, side) => (races[race] && races[race][side] ? races[race][side].classes : null);
	const offenders = [];
	for (const guide of allGuides()) {
		const g = compiled(guide);
		const ast = g._ast;
		const lines = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8').split(/\r?\n/);
		const zoneAt = (ln) => (ln ? lines[ln - 1].trim() : 'no zone');
		const head = { factions: ast.header.faction ? [ast.header.faction] : null, races: ast.header.races || null, classes: ast.header.classes || null };
		// Every step's `zone` lines, with who sees the step.
		const zoneLines = ast.steps.flatMap((s, i) => {
			const end = i + 1 < ast.steps.length ? ast.steps[i + 1].line : lines.length + 1;
			const who = characterKeys([head, s.only], classesOf);
			const out = [];
			for (let ln = s.line + 1; ln < end; ln++) if (/^\s+zone\b/.test(lines[ln - 1])) out.push({ ln, who });
			return out;
		});
		ast.steps.forEach((s, si) => {
			s.goals.forEach((ag, gi) => {
				if (!ag.explicitCoords || ag.coordMap !== undefined) return;
				const compiledZone = zoneAt(ag.zone && ag.zone.line);
				const elsewhere = new Set();
				for (const k of characterKeys([head, s.only, ag.only], classesOf)) {
					let ln = ast.header.zone ? ast.header.zone.line : null;
					for (const z of zoneLines) if (z.ln < ag.line && z.who.has(k)) ln = z.ln;
					if (zoneAt(ln) !== compiledZone) elsewhere.add(zoneAt(ln));
				}
				const goal = g.steps[si].goals[gi];
				if (elsewhere.size) offenders.push(`${guide}:${ag.line} (${goal.t} ${goal.x},${goal.y}) is on ${compiledZone}, for characters in ${[...elsewhere].join(', ')}`);
			});
		});
	}
	assert.deepEqual(offenders, [], 'typed coordinates on a zone some of their characters are not in');
});


// Tirion's quests have two givers in the data: Tirion Fordring (1855) at his
// hut on the Thondroril, and Lord Tirion Fordring (12126), who stands in
// Hearthglen only during the In Dreams event. On Western Plaguelands' map the
// compiler picked the one spawned there, 12126, and sent players into the
// Scarlet town (the Alliance Western Plaguelands and Horde Felwood guides).
test('#246: every goal with Tirion leads to Tirion Fordring at his hut, never to Lord Tirion Fordring in Hearthglen', { skip }, () => {
	const tirion = [5542, 5543, 5544, 5742, 5781];
	const found = [];
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (!tirion.includes(goal.quest) || !['accept', 'turnin'].includes(goal.t)) continue;
			found.push(`${guide} ${goal.t} ${goal.quest}`);
			const picked = { npc: goal.npc, map: goal.map };
			assert.deepEqual(picked, { npc: 1855, map: 1423 }, `${guide} (step ${step.title}) ${goal.t} ${goal.quest}: Tirion Fordring on the Eastern Plaguelands' map`);
		}
	}
	// Horde: since the 0.4.0 level tidy Tirion's hunts are taken on 50-60/05's ride east past his hut, where they are done.
	for (const guide of ['forever/alliance/50-60/04-western-plaguelands.guide', 'forever/horde/50-60/05-eastern-plaguelands.guide']) {
		for (const q of [5542, 5543, 5544]) assert.ok(found.includes(`${guide} accept ${q}`), `${guide} takes ${q} from Tirion`);
	}
});


// The same pattern everywhere: where the zone maps overlap, the data spawns an
// NPC or object at one spot on both maps, and the step's zone picks the map.
// A goal on the map of a zone Forever's quest data does not list it in, while
// the data has it at that spot on a map of one it lists, routes the player
// standing beside it through the crossing to the other zone and back (the
// travel planner takes the target's zone from its map). Drops count when no
// dropper is listed in the goal's zone. Needs Forever's list cache
// (data/sources/web/codex, `polestar codex build`).
const NEIGHBOUR_MAP = new Set([
	// The optional hand-in at Garush shares a step with the Alliance's at Pureheart in Western Plaguelands.
	'forever/reputation/argent-dawn.guide talk npc 10839',
]);

const webLists = fs.existsSync(path.join(SOURCES, 'web', 'codex', 'lists', 'npc.json'));


test('#246: no NPC or object goal is on a neighbouring zone\'s map where the two maps overlap', { skip: skip || (!webLists && 'no Forever list cache (data/sources/web/codex/lists)') }, () => {
	const wh = loadWeb(SOURCES).listed;
	const area = (map) => refData().zone(map) && refData().zone(map).areaId;
	const world = (map, x, y, f) => {
		const fr = (f === 'e' ? refData().mapFrames.era : refData().mapFrames.forever || {})[map] || refData().eraFrame(map);
		return fr && { c: fr.c, wx: fr.top + ((fr.bottom - fr.top) * y) / 100, wy: fr.left + ((fr.right - fr.left) * x) / 100 };
	};
	const listedIn = (kind, id) => (wh[kind] && wh[kind][id] && wh[kind][id].location) || [];
	const offenders = [];
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (goal.map == null || goal.x == null) continue;
			let sources = ['npc', 'object'].filter((k) => typeof goal[k] === 'number').map((k) => [k, goal[k]]);
			if (!sources.length && goal.t === 'collect' && goal.item) {
				const drops = (refData().item(goal.item) || {}).drops || {};
				sources = ['npc', 'object'].flatMap((k) => Object.keys(drops[k] || {}).map((id) => [k, Number(id)]));
			}
			const zone = area(goal.map);
			if (!sources.length || sources.some(([k, id]) => listedIn(k, id).length === 0 || listedIn(k, id).includes(zone))) continue;
			const points = [goal, ...(goal.spots || [])].map((p) => world(goal.map, p.x, p.y, goal.f)).filter(Boolean);
			const elsewhere = sources.some(([k, id]) => refData().spawns(k, id).some((s) => s.map !== goal.map && listedIn(k, id).includes(area(s.map))
				&& s.pts.some((p) => {
					const w = world(s.map, p[0], p[1], s.f);
					return w && points.some((g) => g.c === w.c && Math.hypot(g.wx - w.wx, g.wy - w.wy) <= 60);
				})));
			const key = `${guide} ${goal.t} ${sources.length === 1 ? sources[0].join(' ') : `item ${goal.item}`}`;
			if (elsewhere && !NEIGHBOUR_MAP.has(key)) offenders.push(`${key} (step ${step.title}, map ${goal.map})`);
		}
	}
	assert.deepEqual([...new Set(offenders)], [], 'goals on the map of a zone Forever\'s quest data does not place them in');
});


// --- Ashenvale (Zerkness #383, Ioney #396, soockee #1117; QuestieDB 1.0.14 check, 0.3.8): Alonso's Dragonslayer
// quests (78132-78134, Warriors only: corrections) are handed in at his window with the item each names, as the
// server's quest records in players' caches say: a helm from Shadowfang Keep, a wall-mounted shield the data places
// nowhere and a lance only the Dark Iron Entrepreneur in the Wetlands sells. The Ashenvale routes led Warriors to him
// to take and hand them in on the spot, which nobody can without the items and no recorded player has done; the
// route fixes leave all three out, so the Warriors-only step at Mystral Lake goes with them.

test('Alonso\'s Dragonslayer quests are left out of both Ashenvale guides: each needs an item a leveling route never gets (#383, #1117, QuestieDB 1.0.14)', { skip }, () => {
	const chain = [78132, 78133, 78134];
	const { overrides } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	for (const q of chain) assert.ok(overrides.skip.some((s) => s.q === q && !s.faction), `route-fixes leaves ${q} out on both sides`);
	for (const guide of [ASHENVALE, ASHENVALE_HORDE]) {
		const left = goals(guide).filter(({ goal }) => chain.includes(goal.quest)).map(({ goal }) => `${goal.t} ${goal.quest}`);
		assert.deepEqual(left, [], `${guide}: no Dragonslayer quest`);
	}
});


// --- Battleworn Axe (Tazul, #286): the Redridge guide typed the orcs' camp at
// Alther's Mill as @55.9,43.6, a live-frame spot from the data, in a guide
// whose coordinates are Era-frame by default. Redridge's Forever map is
// shifted 5 units from Classic's, so the arrow led into the tarantulas in the
// middle of the mill, 68 yd west of the nearest orc. A typed coordinate on a
// goal the data can place is near one of its spawns in the frame it is
// compiled in, not only in the other one.
test("#286: a typed coordinate is near its target's spawns in its own map frame, not only in the other one", { skip }, () => {
	const { point } = makeProjector(refData().mapFrames);
	const offenders = [];
	for (const guide of allGuides()) {
		const g = compiled(guide);
		g._ast.steps.forEach((as, si) => as.goals.forEach((ag, gi) => {
			const goal = g.steps[si] && g.steps[si].goals[gi];
			if (!ag.explicitCoords || !goal || goal.map == null || goal.x == null) return;
			const targets = [];
			if (goal.t === 'collect') {
				const item = refData().item(goal.item);
				for (const id of Object.keys((item && item.drops && item.drops.npc) || {})) targets.push(['npc', id]);
				for (const id of Object.keys((item && item.drops && item.drops.object) || {})) targets.push(['object', id]);
			} else if (goal.npc) targets.push(['npc', goal.npc]);
			else if (goal.object) targets.push(['object', goal.object]);
			const pts = targets.flatMap(([kind, id]) => refData().spawns(kind, Number(id)).filter((s) => s.map === goal.map).flatMap((s) => s.pts.map((p) => point(s.map, p[0], p[1], s.f))));
			if (!pts.length) return;
			const f = goal.f || 'l';
			const near = (q) => Math.min(...pts.map((p) => Math.hypot(p.wx - q.wx, p.wy - q.wy)));
			const own = near(point(goal.map, goal.x, goal.y, f));
			const other = near(point(goal.map, goal.x, goal.y, f === 'l' ? 'e' : 'l'));
			if (own > 40 && other < 10) offenders.push(`${guide}:${ag.line} ${goal.t} @${goal.x},${goal.y} (step ${g.steps[si].title}) is ${Math.round(own)} yd from its target in its ${f === 'l' ? 'live' : 'Era'} frame, ${Math.round(other)} yd in the other`);
		}));
	}
	assert.deepEqual(offenders, [], 'typed coordinates written in the other map frame');
});


// --- Raider's Bow (Lyngtoft, #289): the Durotar guide sent the arrow 124 yd
// south-west of the bow, to where QuestieDB 1.0.5 had it; 1.0.6 moved it to
// 59.4,56.4, where the player found it. A quest item that lies on the ground
// at a few fixed spots is collected where one of them is: the arrow leads
// within 1 map unit of its object's spawn, both points in the same map frame
// (Augustus' Receipt Book, #423: the Un'Goro guide's 17.4,31.1 is the Era
// frame's name for the spawn the data gives as 14.04,24.22 live).
const AWAY_FROM_ITS_OBJECTS = new Set([
	// Fish from pools: the schools drift along the shore, and the step points at a stretch of it.
	'forever/professions/fishing.guide 16968',
	'forever/professions/fishing.guide 16969',
	'forever/professions/fishing.guide 16970',
	'forever/professions/fishing-cooking.guide 16968',
	'forever/professions/fishing-cooking.guide 16969',
	'forever/professions/fishing-cooking.guide 16970',
]);

test("#289: a quest item picked up from objects is collected at one of the objects' spawns", { skip }, () => {
	const { point } = makeProjector(refData().mapFrames);
	const offenders = [];
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (goal.t !== 'collect' || goal.map == null || goal.x == null) continue;
			const item = refData().item(goal.item);
			if (!item || !item.questItem || !item.drops) continue;
			const objects = Object.keys(item.drops.object || {});
			if (!objects.length || Object.keys(item.drops.npc || {}).length) continue;
			const pts = objects.flatMap((id) => refData().spawns('object', Number(id)).filter((s) => s.map === goal.map).flatMap((s) => s.pts.map((p) => point(s.map, p[0], p[1], s.f))));
			if (!pts.length) continue;
			const near = Math.min(...[goal, ...(goal.spots || [])].flatMap((g) => {
				const q = point(goal.map, g.x, g.y, goal.f || 'l');
				return pts.map((p) => Math.hypot(p.x - q.x, p.y - q.y));
			}));
			if (near > 1 && !AWAY_FROM_ITS_OBJECTS.has(`${guide} ${goal.item}`)) offenders.push(`${guide} collect ${goal.item} @${goal.x},${goal.y} (step ${step.title}) is ${near.toFixed(2)} from its objects`);
		}
	}
	assert.deepEqual(offenders, [], 'quest items collected away from the objects that hold them');
});


// --- "Ride through SW? (I am lvl 12)" (Pynte, #404): riding comes at level
// 40 (tools/lib/nav/move.js MOUNT_LEVEL), so a guide that starts below it
// never tells the player to ride somewhere. Riding a boat, zeppelin, tram,
// lift, airship, flight or Zephras Isle's wind currents is fine ("ride it"
// names the transport just before). A step gated to level 40 or more
// (`when level>=40`), or any step after a `level` goal of 40 or more, is
// played with riding learned, so it may say ride.
const RIDING_LEVEL = 40;

const RIDE_TRANSPORT = /\bride (?:it\b|(?:the |a |on the |up a |down the )?(?:boat|ferry|zeppelin|tram|Deeprun Tram|lift|elevator|airship|flight|hippogryph|gryphon|wind rider|wind current|bat|taxi))/gi;

test("Pynte's report (#404): guides played below riding level never tell you to ride somewhere", { skip }, () => {
	const offenders = [];
	for (const guide of allGuides()) {
		if (guide.startsWith('forever/collectibles/')) continue;
		const g = compiled(guide);
		if (!(g.minLevel < RIDING_LEVEL)) continue;
		let mounted = false;
		for (const step of g.steps) {
			const gated = (step.when || []).some((p) => p.k === 'level' && p.op === '>=' && !p.neg && p.n >= RIDING_LEVEL);
			if (!mounted && !gated) {
				for (const text of [step.note, ...step.goals.map((goal) => goal.note)]) {
					if (typeof text !== 'string') continue;
					if (/\b(?:ride|rides|riding|rode)\b/i.test(text.replace(RIDE_TRANSPORT, ''))) offenders.push(`${guide} (from level ${g.minLevel}), step ${step.title}: ${text}`);
				}
			}
			if (step.goals.some((goal) => goal.t === 'level' && goal.level >= RIDING_LEVEL)) mounted = true;
		}
	}
	assert.deepEqual(offenders, [], 'travel by riding in a guide played before level 40');
});


test('#327: Pirate Hats Ahoy! names every pirate that drops the hat, not the Southsea Kidnapper alone, in both guides', { skip }, () => {
	for (const guide of [TANARIS_ALLIANCE, 'forever/horde/40-50/02-feralas.guide']) {
		const list = goals(guide);
		const { goal } = list[at(list, `${guide}: the Southsea Pirate Hat collect`, (g) => g.t === 'collect' && g.quest === 8365 && g.item === 20519)];
		const ids = (goal.fromNpcs || []).map((n) => n.npc);
		for (const pirate of [7855, 7856, 7857, 7858]) assert.ok(ids.includes(pirate), `${guide}: pirate ${pirate} is among the droppers (${ids.join(', ')})`);
		assert.notEqual(goal.from, 'Southsea Kidnapper', `${guide}: the goal does not send the player after the Kidnapper alone`);
	}
});


// gidi_'s report (#2648): Zimmix's Great Escape (97331) was accepted at his cell with the escort only in a note, so the
// step was done on the accept and the guide moved on while Zimmix walked out of Zul'Kunda. The merged data had no
// objective for it (players' recordings: one event line, "Escort Zimmix Sputterspark to safety", done east of the
// ruins), so no check saw a hand-in without work. Both Stranglethorn guides wait for the escort in the accept's step.
test("gidi_'s report (#2648): Zimmix's escort is a goal of his step in both Stranglethorn guides, before the hand-in", { skip }, () => {
	for (const file of [STRANGLETHORN_HORDE, 'forever/alliance/30-40/04b-stranglethorn-vale.guide']) {
		const list = goals(file);
		const accept = at(list, `${file}: accept 97331`, is('accept', 97331));
		const escort = at(list, `${file}: complete 97331`, is('complete', 97331));
		assert.equal(list[escort].s, list[accept].s, `${file}: in Zimmix's step`);
		assert.ok(accept < escort && escort < at(list, `${file}: turnin 97331`, is('turnin', 97331)), `${file}: accept, the escort, then the hand-in`);
		const { goal } = list[escort];
		assert.ok(goal.map === 1434 && Math.hypot(goal.x - 26.8, goal.y - 11.4) < 1, `${file}: where the escort ends (${goal.map} ${goal.x},${goal.y})`);
	}
});


// The same gap as Zimmix's (#2648), found by comparing the data with players' recordings: quests whose objectives the
// merged data lacks (two escorts, two spell casts, a ghost elixir) were taken and handed in with nothing between, so
// the step was done on the accept. Each guide now has the work as a goal between the accept and the hand-in, where
// players' recordings have it done.
test('quests the data had no objectives for: their work is a goal between the accept and the hand-in', { skip }, () => {
	const cases = [
		['forever/alliance/30-40/01-hillsbrad-foothills.guide', 87491, 'complete', { map: 1437, x: 47.8, y: 16.8 }], // Spark of Freedom, escort
		['forever/alliance/30-40/05-arathi-highlands.guide', 93585, 'complete', { map: 1435, x: 26.0, y: 31.7 }], // This Light of Mine, escort
		['forever/alliance/skyborne/01-zephras-isle.guide', 92474, 'complete', { x: 43.7, y: 24.1 }], // Falling With Style, on the watchtower
		['forever/horde/skyborne/01-zephras-isle.guide', 92474, 'complete', { x: 43.7, y: 24.1 }],
		['forever/alliance/nightelf/01-teldrassil.guide', 97979, 'complete', null], // The Goddess Provides, two casts at Shanda
		['forever/alliance/50-60/03-winterspring.guide', 3912, 'use', { map: 1446, x: 54.0, y: 28.7 }], // Meet at the Grave: the Videre Elixir (on 03's Gadgetzan stop since the 0.4.3 fix round)
	];
	for (const [file, q, t, at_] of cases) {
		const list = goals(file);
		const work = at(list, `${file}: ${t} for ${q}`, (g) => g.t === t && (t === 'use' ? g.item === 11243 : g.quest === q));
		const tin = at(list, `${file}: turnin ${q}`, is('turnin', q));
		assert.ok(work < tin, `${file}: the work before the hand-in of ${q}`);
		const acc = list.findIndex(({ goal }) => is('accept', q)(goal));
		if (acc >= 0) assert.ok(acc < work, `${file}: after the accept of ${q}`);
		if (at_) {
			const { goal } = list[work];
			if (at_.map) assert.equal(goal.map, at_.map, `${file}: ${q} on map ${at_.map}`);
			assert.ok(Math.hypot(goal.x - at_.x, goal.y - at_.y) < 1, `${file}: ${q} where players do it (${goal.map} ${goal.x},${goal.y})`);
		}
	}
});


// A bare `complete` gave the window no target, spawn area or progress for a
// quest whose objective is a plain one (#956). The Tome of Divinity's
// objective is a kill credit for using the Symbol of Life on Henze Faulk: the
// step uses it on him, tracked from the quest log, and never reads "Kill".
// The Northern Pylon is an object to click.
test(`${REDRIDGE}: the Henze Faulk step tracks 1786.1 with an objective goal, not \`complete\` (#956)`, { skip }, () => {
	const list = goals(REDRIDGE);
	assert.ok(!list.some(({ goal }) => is('complete', 1786)(goal)), 'no bare complete 1786');
	const i = at(list, 'use 6866 quest 1786.1', (g) => g.t === 'use' && g.quest === 1786 && g.oi === 1);
	assert.equal(list[i].step.title, 'Henze Faulk');
	assert.equal(list[i].goal.item, 6866, 'the Symbol of Life');
	const paladin = { race: 'Human', raceName: 'Human', faction: 'Alliance', cls: 'PALADIN', className: 'Paladin', level: 12 };
	const line = (fulfilled) => stepView(REDRIDGE, paladin, list[i].s, `w.onQuest(1786, { { required = 1, fulfilled = ${fulfilled} } })`).goals.find((g) => g.quest === 1786 && g.t === 'use');
	assert.ok(!/\bKill\b/.test(line(0).text), `"${line(0).text}" does not read Kill`);
	assert.notEqual(line(0).status, 'done', 'open while the quest log has Henze to do');
	assert.equal(line(1).status, 'done', 'done once the quest log counts him');
	// (Fix round 1, 0.4.0: the Alliance's Northern Pylon is on the second Un'Goro visit: 50-60/03 since the 0.4.3 fix round.)
	for (const guide of ['forever/alliance/50-60/03-winterspring.guide', 'forever/horde/50-60/01-un-goro-crater.guide']) {
		const pylon = goals(guide);
		assert.ok(!pylon.some(({ goal }) => is('complete', 4285)(goal)), `${guide}: no bare complete 4285`);
		const { goal } = pylon[at(pylon, 'interact 164955 quest 4285.1', (g) => g.t === 'interact' && g.quest === 4285 && g.oi === 1)];
		assert.equal(goal.object, 164955, `${guide}: the Northern Crystal Pylon`);
	}
});


// --- mariusch's elite blocks (#639): the optional elites of the start zones
// and the Barrens are asked (`when group`), accept to turn-in, not offered
// to a solo player as bare optional goals.
test("mariusch's report (#639): Vulgara, Aggor the Young and Bruuz are asked as group quests, every goal of them", { skip }, () => {
	for (const [guide, quest] of [
		[ZEPHRAS_ALLIANCE, 93318],
		[ZEPHRAS_HORDE, 93318],
		...DUROTARS.map((guide) => [guide, 99052]),
		[BARRENS, 92706],
	]) {
		const mine = goals(guide).filter(({ goal }) => goal.quest === quest);
		assert.deepEqual([...new Set(mine.map(({ goal }) => goal.t))].sort(), ['accept', 'collect', 'turnin'], `${guide}: ${quest} accepted, done and handed in`);
		for (const { step, goal } of mine) {
			assert.ok((step.when || []).some((p) => p.k === 'group' && p.q === quest && !p.neg), `${guide}: ${goal.t} ${quest} is under when group ${quest}`);
		}
	}
});


// --- Snowiee's report (#912): the Night Elves' Goldshire training stop has no
// Druid trainer, so the Druids walked from Stormwind Harbor to Goldshire, back
// to Stormwind to train and back to Goldshire. A class the stop cannot train
// trains in the town the way to it passes, a few hundred yards from its
// trainer, before the way leaves that town: the Druids in Stormwind, the
// Paladins of the Felwood stop in Brill before the zeppelin to Orgrimmar.
test("Snowiee's report (#912): a class the training stop cannot train trains in the town the way passes with its trainer, before leaving it", { skip }, () => {
	for (const [guide, cls, after, before] of [
		['forever/alliance/nightelf/02-darkshore.guide', 'DRUID', (g) => g.t === 'getfp' && g.location === 'Stormwind', (g) => g.t === 'goto' && g.text === 'Goldshire'],
		// Horde 50-60/02-felwood no longer detours through Brill/Undercity in v2 (pure Kalimdor Azshara/Felwood/Winterspring).
	]) {
		const mine = goals(guide).filter(forClass(cls));
		const into = at(mine, `${guide}: the way into town`, after);
		const train = mine.findIndex(({ goal }, i) => i > into && goal.t === 'train' && goal.class);
		assert.ok(train >= 0, `${guide}: the ${cls}s train after the way reaches the town`);
		assert.ok(train < at(mine, `${guide}: the way out of town`, before), `${guide}: the ${cls}s train before the way leaves the town`);
	}
});


// --- Found by Fitz (2026-11-06): after the Moonglade quests (Umber's Under the
// Chitin Was..., 1185) the Silithus guide hearthed everyone to Cenarion Hold, flew
// them to Rut'theran Village and sent them back into Moonglade for its flight
// path, 600 yards from Umber. The flight path comes straight after Umber,
// with no hearth or flight between, and its flight is the way on: straight to
// Rut'theran Village, so neither the flight path's step nor Erelas Ambersky's
// hand-in (4901) sends the player by Auberdine (its old way, the boat from there).
// Since the 0.4.3 fix round the Alliance's first Moonglade stop ends the Tanaris, Un'Goro, Felwood & Winterspring guide
// on Sindrayl's flight path, and the Western & Eastern Plaguelands guide opens with the flight from there to
// Rut'theran Village for Erelas's hand-in (978); Rabine Saturna (6762, from Darnassus) is on that guide's flight back
// through Moonglade. The same rule holds across the two guides.
test("Fitz's find (2026-11-06): after the Moonglade quests the guide takes Moonglade's flight path without leaving Moonglade first", { skip }, () => {
	const guide = 'forever/alliance/50-60/03-winterspring.guide';
	const list = goals(guide);
	const fp = list.findIndex(({ goal }) => goal.t === 'getfp' && goal.location === 'Moonglade');
	assert.ok(fp >= 0, `${guide}: learns Moonglade's flight path`);
	const lastOut = list.reduce((k, { goal }, i) => (i < fp && goal.map != null && goal.map !== 1450 ? i : k), -1);
	for (const { goal, step } of list.slice(lastOut + 1, fp)) assert.ok(goal.t !== 'hearth' && goal.t !== 'fly', `${guide}: "${step.title}" ${goal.t}s out of Moonglade before its flight path`);
	const hand = at(list, `${guide}: Erelas Ambersky's hand-in of 978`, is('turnin', 978));
	assert.ok(hand > fp, `${guide}: flies on from Moonglade to Erelas Ambersky`);
	assert.ok(list.slice(fp + 1, hand).every(({ goal }) => goal.t !== 'hearth' && !(goal.t === 'fly' && goal.location !== "Rut'theran Village")), `${guide}: straight from Moonglade to Rut'theran Village`);
	const next = 'forever/alliance/50-60/04-western-plaguelands.guide';
	const after = goals(next);
	// Fix pass (2026-11-20): Rabine Saturna (6762) no longer costs 04 a flight back into Moonglade and out again; she
	// takes the letter on Mount Hyjal's own Moonglade errand (Alliance), between its flight in and its flight out, and
	// the rule still holds there: nothing flies out of Moonglade before that guide's Moonglade flight-path step.
	assert.ok(!after.some(({ goal }) => goal.t === 'fly' && goal.location === 'Moonglade'), `${next}: no flight back into Moonglade`);
	const hy = goals('forever/50-60/mount-hyjal.guide').filter(({ step, goal }) => !/HORDE|Horde/.test(JSON.stringify(step.only || goal.only || '')));
	const rabine = at(hy, 'mount-hyjal: Rabine\'s hand-in of 6762', is('turnin', 6762));
	const into = hy.slice(0, rabine).reverse().find(({ goal }) => goal.t === 'fly');
	assert.equal(into.goal.location, 'Moonglade', 'mount-hyjal: Rabine on the flight into Moonglade');
	const out = hy.findIndex(({ goal }, i) => i > rabine && goal.t === 'fly');
	assert.ok(hy.slice(rabine, out).some(({ goal }) => goal.t === 'getfp' && goal.location === 'Moonglade'), 'mount-hyjal: Moonglade\'s flight path before flying out');
	for (const { step } of [list[fp], after[hand]]) {
		const tip = [].concat(step.note || []).join(' ');
		assert.doesNotMatch(tip, /Auberdine/, `"${step.title}" tip: ${tip}`);
	}
});


// --- Fitz (0.4.0): "every time I go to Moonglade" the guides said to learn the
// flight path in Nighthaven, where Silva Fil'naveth (Alliance) and Bunthen
// Plainswind (Horde) only fly Druids from their gossip (travel.json class DRUID,
// taxi nodes 62 and 63) and teach no flight path. Moonglade's flight path is
// Sindrayl's (node 49, Alliance) or Faustron's (node 69, Horde). Every getfp in
// Moonglade resolves to the one of its side, with the arrow on him, never to
// Nighthaven's; a step tip that speaks of the flight path by Nighthaven names him.
test("Fitz (0.4.0): Moonglade's flight path is Sindrayl's or Faustron's, never Nighthaven's Druid flight masters", { skip: skip || needs('travel.json') }, () => {
	const master = { Alliance: [49, 10897, 'Sindrayl'], Horde: [69, 12740, 'Faustron'] };
	let seen = 0;
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (goal.t !== 'getfp' || !/moonglade|nighthaven/i.test(goal.location)) continue;
			seen++;
			const where = `${guide}: "${step.title}" getfp ${goal.location}`;
			const sides = [goal.only, step.only].map((o) => o && o.factions).find(Boolean) || [];
			const side = goal.node === 69 ? 'Horde' : 'Alliance';
			assert.deepEqual([goal.node, goal.npc, goal.npcName], master[side], `${where}: Sindrayl or Faustron`);
			assert.ok(!sides.length || sides.includes(side), `${where}: ${master[side][2]} serves ${side}, the goal is for ${sides}`);
			assert.equal(goal.map, 1450, `${where}: the arrow points at him`);
			const tip = [].concat(step.note || []).join(' ');
			if (/flight path/i.test(tip) && /Nighthaven/.test(tip)) assert.match(tip, /Sindrayl|Faustron/, `${where}: tip: ${tip}`);
		}
	}
	assert.ok(seen >= 6, `${seen} Moonglade flight path goals`);
});


// Final route review 0.3.6 (1-30, the same sweep): the class walks to a class quest carried from an earlier guide in
// Westfall (Human Priests to Laurena, 94774), Duskwood (Rogues to Agent Kearnen, 2360) and the Barrens (Orc and Troll
// Shamans to Telf Joolam, 1525; Shamans to Brine, 1536) wait for that quest in the log.
test('Leveling 1-30: a class walk to a carried class quest waits for that quest in the log', { skip }, () => {
	for (const [guide, quest] of [
		['forever/alliance/02-westfall.guide', 94774],
		['forever/alliance/05-duskwood.guide', 2360],
		['forever/horde/02-the-barrens.guide', 1525],
		['forever/horde/04-the-barrens.guide', 1536],
	]) {
		const steps = compiled(guide).steps;
		const hand = steps.findIndex((st) => st.goals.some(is('turnin', quest)));
		assert.ok(hand > 0, `${guide}: turnin ${quest} is in the guide`);
		const walk = steps[hand - 1];
		assert.ok(walk.only && walk.goals.length && walk.goals.every((g) => g.t === 'goto'), `${guide}: a class walk leads to turnin ${quest}`);
		assert.ok((walk.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(quest)), `${guide}: "${walk.title}" waits for ${quest} in the log`);
	}
});


// Alliance 50-60 rework: A Reliquary of Purity (5527) was dropped to cut the extra 7.5m Timbermaw -> Moonglade -> Timbermaw
// detour before Felwood; Nighthaven still batches Umber's entire archive chain (6844 -> 6845 -> 1185) in one stop.
test('Southwind Village: Nighthaven batches Umber\'s archive chain without a pre-Felwood Moonglade detour for 5527', { skip }, () => {
	const six = goals('forever/alliance/50-60/06-silithus.guide');
	assert.ok(!six.some(({ goal }) => goal.quest === 5527), 'no 5527 pre-Felwood Moonglade bounce');
	const u1 = at(six, 'turnin 6844', is('turnin', 6844));
	const u2 = at(six, 'turnin 6845', is('turnin', 6845));
	const u3 = at(six, 'turnin 1185', is('turnin', 1185));
	assert.equal(six[u1].s, six[u2].s, '6844 and 6845 turned in on the same Nighthaven stop');
	assert.equal(six[u1].s, six[u3].s, '1185 turned in on the same Nighthaven stop');
});


// #960, after #941: the givers the data puts on an upper floor (spawn heights from classic-db and
// the Forever server agree; the walking grid has a floor under them and the ground floor below).
// The arrow has no height, so every step at one of them says to go up, in a goal note or the tip.
// #961 (Verium, Human Mage): the first `train class` in Northshire led a Mage to the Abbey's ground
// floor under Khelden Bremen. A `train class` step whose nearest trainer for a class (to the step's
// other goals) stands upstairs says so too.
test('Upper-floor givers (#960, #961): every step at one says to go up, train-class steps included', { skip: skip || needs('spawnz.json') }, () => {
	const givers = {
		2104: 'Stoutfist', 4964: 'Samaul', 7879: 'Quintis', 2316: "Gol'dir", 2501: 'MacKinley', 3391: 'Gazlowe',
		377: 'Josetta', 328: 'Zaldimar', 198: 'Khelden', 7880: 'Ginro', 7907: 'Daryn', 2107: 'Gaerolas',
		11802: 'Dendrite', 15189: 'Beetix', 15190: 'Noggle', 5394: 'Neeka', 14736: 'Primal Torntusk',
		// Class trainers: Goldshire's inn, Brill's inn, the ramps of Aldrassil.
		917: 'Keryn Sylvius', 2128: 'Cain Firesong', 2129: 'Beryl', 2127: 'Rupert Boch', 2130: 'Marion Call',
		3593: 'Alyissia', 3594: 'Frahun Shadewhisper', 3595: 'Shanda', 3596: 'Ayanna Everstride', 3597: 'Mardant Strongoak',
	};
	const near = (a, b) => {
		const f = a.map === b.map && (a.f || 'l') === (b.f || 'l') && refData().eraFrame(a.map);
		return f ? Math.hypot(((f.right - f.left) * (a.x - b.x)) / 100, ((f.bottom - f.top) * (a.y - b.y)) / 100) : Infinity;
	};
	const up = /\b(upstairs|top floor|upper level|second level|on top of)\b/i;
	const said = (step, npc) => {
		const key = givers[npc];
		const sentences = [].concat(step.note || []).join(' ').split(/(?<=\.)\s+/);
		const he = /^(He|Dendrite) stands upstairs/;
		return step.goals.some((g) => g.npc === npc && up.test(g.note || '')) || sentences.some((s) => up.test(s) && (s.includes(key) || (he.test(s) && sentences.join(' ').includes(key))));
	};
	const missing = [];
	let seen = 0;
	for (const guide of allGuides()) {
		for (const step of compiled(guide).steps) {
			if (step.along) continue;
			const atNpc = new Set(step.goals.filter((g) => (g.t === 'accept' || g.t === 'turnin') && givers[g.npc]).map((g) => g.npc));
			// The trainer each class walks to: the nearest candidate to the step's other goals, within 120 yd.
			const here = step.goals.filter((g) => g.t !== 'train' && g.map != null && g.x != null);
			for (const g of step.goals.filter((g) => g.t === 'train' && g.class && here.length)) {
				const byClass = new Map();
				for (const c of g.candidates || []) {
					const d = Math.min(...here.map((h) => near(h, c)));
					for (const cls of c.classes || []) if (!byClass.has(cls) || d < byClass.get(cls).d) byClass.set(cls, { npc: c.npc, d });
				}
				for (const { npc, d } of byClass.values()) if (d <= 120 && givers[npc]) atNpc.add(npc);
			}
			for (const npc of atNpc) {
				seen++;
				if (!said(step, npc)) missing.push(`${guide}: step "${step.title}" at ${givers[npc]}`);
			}
		}
	}
	assert.ok(seen > 50, `the givers' steps are found (${seen})`);
	assert.deepEqual(missing, []);
});


// --- Fyurie's report (#977, Discord): Redridge "suddenly jumped from level 20/21 mobs to Fangore
// and a bunch of 24-25 mobs". The route took WANTED: Lieutenant Fangore (180, Fangore 26) and
// Solomon's Law (91) in Galardell Valley, whose Shadowhide gnolls are a median 24 (22-26), at the
// model's 21.4, and Bellygrub (34, level 24) at 20.3; the Old Lion Statue of A Watchful Eye (94) and
// Looking Further (248) stands among the same gnolls. The writer's level fit (docs/forge/writer.md,
// "Work at the player's level") leaves out work more than two levels above the player when the route
// never comes back to it at a level that fits; the statue's quests are route-fixes skips.
const LEVEL_FIT = [
	// [guide, quests left out, npcs no goal may send the player to]
	['forever/alliance/07-thousand-needles.guide', [1105, 1175, 1176], [4147, 4150, 4151]],
	['forever/horde/07-ashenvale.guide', [1105, 1175, 1176], [4147, 4150, 4151]],
	['forever/alliance/40-50/03-feralas.guide', [2844, 2845], [7774]],
	['forever/horde/50-60/01-un-goro-crater.guide', [5509], []],
];

for (const [guide, gone, mobs] of LEVEL_FIT) {
	test(`Fyurie's report (#977): ${guide.replace(/^forever\//, '')} sends nobody to work far above their level`, { skip }, () => {
		for (const { step, goal } of goals(guide)) {
			assert.ok(!gone.includes(goal.quest), `${guide}: "${step.title}" ${goal.t} ${goal.quest} is left out for the level`);
			assert.ok(!mobs.includes(goal.npc), `${guide}: "${step.title}" ${goal.t} targets npc ${goal.npc}`);
			const from = goal.fromNpcs || [];
			assert.ok(!(from.length && from.every((n) => mobs.includes(n.npc))), `${guide}: "${step.title}" ${goal.t} ${goal.item} drops only from ${from.map((n) => n.npcName).join(', ')}`);
		}
	});
}


// Danger-at-the-spot sweep (#1575): every leveling guide's kill/collect/use goal against the mobs around it (spawn data),
// the route's level there (the calibrated level model) and players' recordings (deaths at the spot, the levels the goal
// was done at). The clear cases are warned about at the step, each with a guide-fixes record, in every leveling guide
// that holds the goal.
test('Danger at the spot (#1575): the steps players died at among elites say so, in every leveling guide holding the goal', { skip }, () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	const cases = [
		// [quest, objective, what the tip names, leveling guides holding the goal]
		[91723, 1, /Mother Fang \(7-10\)[^.]*elites/, ['forever/alliance/human/01-elwynn-forest.guide']],
		[87, 1, /Nimsy \(6\)[^.]*elite/, ['forever/alliance/human/01-elwynn-forest.guide']],
		[21, 1, /Shinyfinder Narf \(3\) is elite/, ['forever/alliance/human/01-elwynn-forest.guide']],
		[806, 1, /Halikor, a level 12 elite/, ['forever/horde/orc/01-durotar.guide', 'forever/horde/troll/01-durotar.guide']],
		[827, 1, /Gazz'uz \(14\)[^.]*own/, ['forever/horde/orc/01-durotar.guide', 'forever/horde/troll/01-durotar.guide']],
		[96821, 2, /Ukorsbane \(8\) is elite/, ['forever/horde/orc/01-durotar.guide', 'forever/horde/troll/01-durotar.guide']],
		[371, 2, /Riptear \(13\) is elite/, ['forever/horde/undead/01-tirisfal-glades.guide']],
		[1504, 1, /the voidwalker you summon hits hard/, ['forever/horde/orc/01-durotar.guide', 'forever/horde/troll/01-durotar.guide']],
		[1498, 1, /Halikor, a level 12 elite/, ['forever/horde/orc/01-durotar.guide', 'forever/horde/troll/01-durotar.guide', 'forever/horde/tauren/01-mulgore.guide']],
		[5041, 1, /Flesheaters and Berserkers \(18-19\) are elites/, ['forever/horde/02-the-barrens.guide']],
		[872, 1, /Flesheaters and Berserkers \(18-19\) are elites/, ['forever/horde/02-the-barrens.guide']],
		[966, 1, /Voidcallers \(28-29\)[^.]*Athrikus Narassin \(31\)/, ['forever/alliance/03-darkshore.guide']],
		[86585, 1, /Stonevault Cave Hunters \(36, elite\)/, ['forever/alliance/03-loch-modan.guide']],
	];
	for (const [quest, oi, says, files] of cases) {
		assert.ok(fixes.some((f) => f.at && f.at.quest === quest && f.at.objective === oi && says.test(f.tip || '')), `${quest}.${oi}: the tip is a guide-fixes record`);
		for (const file of files) {
			const here = goals(file).filter(({ goal }) => goal.quest === quest && goal.oi === oi && goal.t !== 'accept' && goal.t !== 'turnin');
			assert.ok(here.length > 0, `${file}: ${quest}.${oi} is worked`);
			for (const { step } of here) assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), says, `${file}, "${step.title}": the step warns`);
		}
	}
});


test('Danger at the spot (#1575): goals an item several mobs drop point at the ones at the route\'s level, not a camp 4+ levels over (#1695\'s pattern)', { skip }, () => {
	const places = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places;
	for (const [file, quest, oi, box, notFrom] of [
		// Yeti Fur (Alliance, route level 31): the Foothill Caverns' Cave and Ferocious Yetis, not the northern cave's 32-34 yetis and Greench (36 elite).
		['forever/alliance/30-40/01-hillsbrad-foothills.guide', 565, 4, [42, 47, 25, 34], [2250, 2251]],
		// The Burning of Spirits (route level 33): Thunder Axe Fortress' cultists (30-33), not the Mannoroc Coven's Summoners and Invokers (38-40).
		['forever/horde/30-40/02-thousand-needles.guide', 1435, 1, [52, 58, 21, 34], [4668, 4705]],
	]) {
		assert.ok(places.some((p) => p.quest === quest && p.objective === oi && p.at), `${quest}.${oi}: the point is a places.json record`);
		const here = goals(file).filter(({ goal }) => goal.t === 'collect' && goal.quest === quest && goal.oi === oi);
		assert.ok(here.length > 0, `${file}: ${quest}.${oi} is collected`);
		for (const { goal } of here) {
			const [x0, x1, y0, y1] = box;
			for (const p of [goal, ...(goal.spots || [])]) assert.ok(p.x >= x0 && p.x <= x1 && p.y >= y0 && p.y <= y1, `${quest}.${oi}: every point is at the camp meant (${p.x},${p.y})`);
			const from = (goal.fromNpcs || []).map((n) => n.npc);
			for (const id of notFrom) assert.ok(!from.includes(id), `${quest}.${oi}: npc ${id} is not a target (${from.join(', ')})`);
		}
	}
});


// #1024 (Pilk, Tauren Druid): Apothecary Zamah's arrow led up out of the Pools of Vision, the cave under
// Spirit Rise in Thunder Bluff. The NPCs down there (spawn heights 97 to 112; Spirit Rise above them at about
// 135-138): every step at one says so, since the arrow cannot tell the floors apart. Birgitte Cranston's tip
// had her "with the mage trainers on Spirit Rise".
test('Pools of Vision NPCs (#1024): every step at one says they stand down in the cave under Spirit Rise', { skip: skip || needs('spawnz.json') }, () => {
	const below = {
		3419: 'Apothecary Zamah', 3044: 'Miles Welsh', 3045: 'Malakai Cross', 3046: 'Father Cobb', 3047: 'Archmage Shymm',
		3048: 'Ursyn Ghull', 3049: 'Thurston Xane', 5543: 'Clarice Foster', 5957: 'Birgitte Cranston',
	};
	const down = /\b(Pools of Vision|cave under Spirit Rise)\b/;
	const missing = [];
	let seen = 0;
	for (const guide of allGuides()) {
		for (const step of compiled(guide).steps) {
			const at = step.goals.filter((g) => ['accept', 'turnin', 'talk', 'train'].includes(g.t) && below[g.npc]);
			if (at.length === 0) continue;
			seen++;
			const text = [].concat(step.note || [], at.map((g) => g.note || '')).join(' ');
			if (!down.test(text)) missing.push(`${guide}: step "${step.title}" at ${below[at[0].npc]}`);
			if (/\bon Spirit Rise\b/.test(text)) missing.push(`${guide}: step "${step.title}" puts ${below[at[0].npc]} on Spirit Rise`);
		}
	}
	assert.ok(seen >= 3, `the steps at them are found (${seen})`);
	assert.deepEqual(missing, []);
});


// Fitz's report (#1149): The Barrens' "The Zhevra" step sent the arrow to `goto 52.5,27.5 "Zhevra"` by the
// Crossroads, then 432 yards on to the nearest Zhevra Runner: a goto from the hand-written v1 route with nothing to
// do at it. In a written guide a goto right before a kill or collect leads to that work: its nearest spot is within
// 200 yards, or the goto is a way in (a cave or subzone, with its area). The others (the Razormane camp's prowler
// claws, Feralas' forest walkers, Corin's Crossing pointing at Nathanos) went with it.
test("Fitz's report (#1149): a goto before a kill or collect in a written guide leads to that work", { skip }, () => {
	const { point } = makeProjector(refData().mapFrames);
	const at2 = (map, x, y, f) => point(map, x, y, f === 'e' ? 'e' : 'l');
	const bad = [];
	for (const guide of allGuides()) {
		if (!fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8').startsWith('# Generated')) continue;
		for (const step of compiled(guide).steps) {
			const gs = step.goals;
			for (let i = 0; i + 1 < gs.length; i++) {
				const a = gs[i], b = gs[i + 1];
				if (a.t !== 'goto' || a.map == null || a.area || !['kill', 'collect'].includes(b.t)) continue;
				const spots = b.spots && b.spots.length ? b.spots.map((p) => ({ map: p.map || b.map, ...p })) : b.map != null ? [b] : [];
				const from = at2(a.map, a.x, a.y, a.f);
				let best = Infinity;
				for (const p of spots) {
					const to = at2(p.map || b.map, p.x, p.y, p.f || b.f);
					if (to.c === from.c) best = Math.min(best, dist(from, to));
				}
				if (best > 200 && best < Infinity) bad.push(`${guide}: step "${step.title}": goto ${a.x},${a.y} is ${Math.round(best)} yd from ${b.t} ${b.quest || ''} ${b.item || b.npc || ''}`);
			}
		}
	}
	assert.deepEqual(bad, []);
});


// The #1699 sweep over the generated leveling guides, and the writer rule that keeps it (forge-writer
// post::direct_hand_ins, from quests.json `direct`: the server's quest type for a quest handed in on the
// spot). These quests never enter the log, so in every generated guide each is only a `direct` turn-in:
// no accept (it never ticks and held its step until the hand-in: the Videre Elixir, the Scourgestones,
// Salve via Hunting, Beads for Salfa), no objective bound to it (its collects are plain, with its count:
// Unbagwa's ten Gorilla Fangs) and no `when onquest`/`when complete` on it (never true: the Runecloth
// donations' steps read `when has 14047 x60`).
const HANDED_IN_ON_THE_SPOT = [
	247, 349, 1185, 1191, 1267, 1271, 1878, 2399, 2741, 2881, 3570, 3721, 3803, 3804, 4041, 5058, 5059, 5060, 5237, 5238, 5401,
	5402, 5403, 5405, 5407, 5408, 5503, 5505, 5509, 5510, 5658, 5676, 5680, 5887, 6383, 7791, 7793, 7794, 7795, 7802, 7803,
	7804, 7805, 7807, 7808, 7809, 7811, 7820, 7821, 7822, 7824, 7826, 7827, 7831, 7833, 7834, 7835, 7836, 8263, 8273, 8466,
	8467, 8469, 91899, 91904,
];

test('generated leveling guides: quests handed in on the spot are direct turn-ins, with no accept, bound objective or quest condition (#1699 sweep)', { skip }, () => {
	const generated = allGuides().filter((g) => fs.readFileSync(path.join(OFFICIAL_DIR, g), 'utf8').startsWith('# Generated by forge'));
	assert.ok(generated.length > 40, 'the generated guides are found');
	const lists = generated.map((g) => [g, goals(g)]);
	const spot = new Set(HANDED_IN_ON_THE_SPOT);
	for (const [q, rec] of Object.entries(refData().quests)) if (rec && rec.direct === true) spot.add(Number(q));
	const bad = [];
	for (const [g, list] of lists) {
		for (const { step, goal } of list) {
			if (spot.has(goal.quest) && !(goal.t === 'turnin' && goal.direct === true)) bad.push(`${g} ${step.title}: ${goal.t} ${goal.quest}`);
			for (const w of [].concat(step.when || [])) {
				if ((w.k === 'onquest' || w.k === 'complete') && [].concat(w.q).some((q) => spot.has(q))) bad.push(`${g} ${step.title}: when ${w.k} ${w.q}`);
			}
		}
	}
	assert.deepEqual(bad, []);
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	assert.ok(stv.some(({ goal }) => goal.t === 'collect' && goal.item === 2799 && goal.count === 10), "Unbagwa's ten Gorilla Fangs");
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	assert.ok(wpl.some(({ goal }) => goal.t === 'collect' && goal.item === 12840 && goal.count === 20), 'twenty Minion\'s Scourgestones');
});


// #1117 (soockee, Tauren Shaman; #383 and #396 before it, Dwarf Paladins): Alonso's Dragonslayer quests
// at Mystral Lake are for Warriors; other classes find no Alonso there. The lock lived only in
// data/rules.json, which Forge does not read, so the generated Horde Ashenvale guide sent every class to
// him. The record is the class in forever-db/corrections/quests.json. Since the QuestieDB 1.0.14 check
// (0.3.8) no class is sent to him: each quest needs an item the route never gets (the test above).
test("soockee's report (#1117): only Warriors are sent to Alonso for the Dragonslayer quests", { skip }, () => {
	const corrections = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'corrections', 'quests.json'), 'utf8'));
	const ALONSO = [78132, 78133, 78134];
	for (const q of ALONSO) assert.equal(corrections[q] && corrections[q].set.classes, 1, `${q}: the Warrior class is a correction the build applies`);
	for (const guide of allGuides().filter((f) => /^forever\/(horde|alliance)\//.test(f))) {
		const list = goals(guide).filter(({ goal }) => ALONSO.includes(goal.quest));
		for (const cls of ['PALADIN', 'SHAMAN', 'DRUID', 'HUNTER', 'ROGUE', 'PRIEST', 'MAGE', 'WARLOCK']) {
			assert.deepEqual(list.filter(forClass(cls)).map(({ goal }) => `${goal.t} ${goal.quest}`), [], `${guide}: no Alonso quest for a ${cls}`);
		}
	}
});


// --- Timed-quest check (2026-11-08, #1319's pattern): A Meal Served Cold (212) must be back with Angus Stern in Stormwind
// within 30 minutes. The route took it in Stormwind in 30-40/05 and handed it in two guides later: it always ran out. Left out.
test('A Meal Served Cold (30-minute limit) is in no leveling guide', { skip }, () => {
	for (const guide of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		assert.equal(goals(guide).filter(({ goal }) => goal.quest === 212).length, 0, `${guide}: no 212`);
	}
});


// The whole pattern: a child quest (the data's `parent`) is offered only while its parent is in the log, so no leveling
// guide accepts one unless that guide, or a guide that leads into it, accepts the parent first.
test('Leveling guides: a child quest is accepted only after its parent (offer sweep, #1579)', { skip }, () => {
	const guides = allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g));
	const read = (g) => fs.readFileSync(path.join(OFFICIAL_DIR, g), 'utf8');
	const accepts = new Map(guides.map((g) => [g, [...read(g).matchAll(/^\s*accept (\d+)/gm)].map((m) => Number(m[1]))]));
	const before = new Map(guides.map((g) => [g, new Set()]));
	for (const g of guides) {
		const next = (read(g).match(/^next (\S+)/m) || [])[1];
		if (next && before.has(`${next}.guide`)) before.get(`${next}.guide`).add(g);
	}
	const ancestors = (g, seen = new Set()) => {
		for (const p of before.get(g)) if (!seen.has(p)) { seen.add(p); ancestors(p, seen); }
		return seen;
	};
	const offenders = [];
	for (const g of guides) {
		const earlier = new Set([...ancestors(g)].flatMap((p) => accepts.get(p)));
		accepts.get(g).forEach((q, i) => {
			const parent = Number((refData().quests[q] || {}).parent) || 0;
			if (parent > 0 && !earlier.has(parent) && !accepts.get(g).slice(0, i).includes(parent)) offenders.push(`${g}: accept ${q} without its parent ${parent}`);
		});
	}
	assert.deepEqual(offenders, [], 'child quests accepted without their parent');
});


test("Edet's report (#2300): the route records keep the elite-camp quest a group quest, and available", () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(fixes.deliberate.group.some((r) => r.q === 3377 && r.size === 4), 'a build writes the group question for it');
	assert.ok(!fixes.overrides.skip.some((r) => r.q === 3377), 'the quest remains available for players who choose to do it');
});


// Final route review before 0.3.5, Horde 1-30: three walks back to a town between two pieces of work on one road
// (Jorn in Camp Taurajo between his thunderhawks and the Field of Giants' eggs south of them; Tarren Mill between the
// bears on the slope down to Hillsbrad Fields and the fields; the Sepulcher and the Decrepit Ferry, a boat the later
// shore walk to Ambermill passes), and texts that sent players the wrong way or to the wrong guide.
test('Final route review (Horde 1-30, 0.3.5): Jorn after the eggs, Lydon after Hillsbrad Fields, the Decrepit Ferry on the shore walk; tips that match the route', { skip }, () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	for (const [a, b] of [[['task', 527], ['turnin', 496]], [['task', 91920], ['turnin', 438]], [['turnin', 438], ['task', 479]]]) {
		assert.ok(fixes.overrides.pairs.some((p) => p.faction === 'Horde' && `${p.a}` === `${a}` && `${p.b}` === `${b}`), `pair ${a} before ${b} is a record the build keeps`);
	}
	const barrens = goals(BARRENS);
	const wings = at(barrens, 'collect 5164', (g) => g.t === 'collect' && g.item === 5164);
	const jorn = at(barrens, 'turnin 913', is('turnin', 913));
	// Since the 0.4.0 level tidy the eggs are in 04-the-barrens: the thunderhawks, then Jorn on the way back north.
	assert.ok(wings < jorn, 'the thunderhawks, then Jorn on the way back north');
	const warrior = barrens.filter(forClass('WARRIOR'));
	assert.ok(warrior[at(warrior, 'turnin 1824', is('turnin', 1824))].s < warrior[at(warrior, 'collect 5164', (g) => g.t === 'collect' && g.item === 5164)].s, "Ruga's stop before the thunderhawks");
	// Ingest 2026-11-08: 8 of 14 players abandoned Egg Hunt, taken at 17 and carried to the eggs at 21. Since the 0.4.0 level
	// tidy the eggs are on 04-the-barrens' walk south at 25; Korran gives it on 02's last Crossroads stop (the route walks
	// past him there anyway), so 04's flight from Orgrimmar no longer lands at the Crossroads only for him, and no Crossroads
	// stop comes between the accept and the eggs (the digging claw's use at the mounds is the eggs' own row).
	const later = goals('forever/horde/04-the-barrens.guide');
	const egg = at(barrens, 'accept 868', is('accept', 868));
	const eggs = at(later, 'the eggs', (g) => (g.t === 'collect' && g.item === 5058) || (g.t === 'use' && g.quest === 868));
	assert.ok(jorn < egg, 'Egg Hunt on the last Crossroads stop, after the Field of Giants pass');
	assert.ok(!barrens.slice(egg + 1).some(({ goal }) => goal.quest === 868 || goal.npc === 3338), 'no other Crossroads stop in 02 after the accept');
	assert.ok(!later.slice(0, eggs).some(({ goal }) => goal.quest === 868 || goal.npc === barrens[egg].goal.npc || goal.npc === 3338), 'no Crossroads stop (Korran, Sergra) in 04 before the eggs');
	assert.match(barrens[at(barrens, 'accept 855', is('accept', 855))].step.note, /^West to Regthar/, 'Regthar is west of the Crossroads');
	assert.doesNotMatch(barrens[at(barrens, 'accept 1512', is('accept', 1512))].goal.note, /end of this guide/, 'The Binding is on the next guide\'s Orgrimmar stop');
	const hills = goals(HILLSBRAD_HORDE);
	const bears = at(hills, 'collect 3476', (g) => g.t === 'collect' && g.item === 3476);
	const farmers = at(hills, 'kill 2266 quest 527.1', (g) => g.t === 'kill' && g.quest === 527);
	assert.ok(bears < farmers && farmers < at(hills, 'turnin 496', is('turnin', 496)), 'the bears, the fields, then Lydon');
	assert.deepEqual(hills.slice(bears + 1, farmers).filter(({ goal }) => ['accept', 'turnin'].includes(goal.t)).map(({ goal }) => `${goal.t} ${goal.quest}`), [], 'no Tarren Mill stop between the bears and the fields');
	const pine = goals(SILVERPINE);
	const ferry = at(pine, 'turnin 438', is('turnin', 438));
	// Since the 0.4.0 level tidy Ambermill waits for the ride at 22: the boat on the shore walk after the murlocs, then the Sepulcher.
	assert.ok(at(pine, 'collect 730', (g) => g.t === 'collect' && g.item === 730) < ferry, 'the boat after the murlocs');
	assert.equal(pine[at(pine, 'turnin 439', is('turnin', 439))].s, pine[at(pine, 'turnin 91920', is('turnin', 91920))].s, 'Rot Hide Clues on the Sepulcher stop after the shore');
	assert.doesNotMatch(goals(TIRISFAL).find(({ goal }) => is('accept', 86784)(goal)).goal.note, /walks/, 'Bartholomew stays beside Dillinger (#1046)');
	assert.match(goals(ZEPHRAS_HORDE).find(({ goal }) => is('accept', 94913)(goal)).step.note, /the Barrens guide/, 'the Cat Form trip is in the Barrens 15-21 guide (#3137: named by its title)');
	const grind = compiled('forever/horde/07-ashenvale.guide').steps.find((step) => step.title === 'Level 28');
	assert.match(grind.note, /Or, with a group, run the Blackfathom Deeps dungeon instead\.$/, 'the top-up names the dungeons that fit, in the writer\'s sentence');
	// Razorfen Kraul's floor (30.9, the recorded p25 of boss-killers) is above this guide's ~29: its run left 07 for
	// forever/horde/30-40/02-thousand-needles, so neither top-up names it, and the Barrens' Ratchet stop no longer offers its tubers.
	assert.ok(!compiled('forever/horde/07-ashenvale.guide').steps.some((step) => /Razorfen Kraul|Scarlet Monastery/.test(step.note || '') || step.title === 'Razorfen Kraul'), 'no Razorfen Kraul run or mention in 07');
	assert.ok(!goals('forever/horde/04-the-barrens.guide').some(({ goal }) => goal.quest === 1221), 'no Blueleaf Tubers pick-up in 04');
	// The Warsong Reports: its walks east of Night Run and back to Kadrak cost more than its XP (measured): left out.
	assert.ok(fixes.overrides.skip.some((r) => r.q === 6543 && r.faction === 'Horde'), 'the skip is a record');
	assert.ok(!goals(STONETALON_HORDE).some(({ goal }) => goal.quest === 6543), 'no Warsong Reports in Ashenvale at 21');
});

test('Guide end: no leveling guide\'s last step for everyone waits on a vendor visit', { skip }, () => {
	const offenders = [];
	for (const guide of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		const c = compiled(guide);
		if (c.category && c.category !== 'Leveling') continue;
		const last = [...c.steps].reverse().find((st) => forAllOnly(st.only) && !st.along && st.goals.some((g) => g.t !== 'note' && !g.optional));
		if (last && last.goals.some((g) => g.t === 'vendor' && !g.optional && forAllOnly(g.only))) offenders.push(`${guide}: ${last.title}`);
	}
	assert.deepEqual(offenders, [], 'last steps with a vendor goal');
});


// Follow-ups a giver offers only once the quest before them is handed in: the route asked for both on one
// visit and the giver had nothing. A route may leave the follow-up out; it may never take it early.
const FOLLOW_UPS = [
	{ side: 'Horde', quest: 96656, after: [382], says: 'The Adventurer is never accepted before The Red Messenger is handed in (#792)' },
	{ side: 'Horde', quest: 99142, after: [5482], says: 'Tomb Weed is never accepted before Doom Weed is handed in (#800)' },
	{ side: 'Horde', quest: 98601, after: [364], says: 'A Difficult Path is never accepted before The Mindless Ones is handed in (#830)' },
	{ side: 'Horde', quest: 97225, after: [805], says: "Forgotten Loa Idols is never accepted before Report to Sen'jin Village is handed in (#796)" },
	{ side: 'Horde', quest: 97282, after: [97281], says: 'Stormy Potential is never accepted before A Simmering Storm is handed in (#807)' },
	{ side: 'Horde', quest: 95981, after: [482], says: "Watching the Roads is never accepted before Dalaran's Intentions is handed in (#872)" },
	{ side: 'Horde', quest: 97275, after: [97242], says: "Whuut's the Rush is never accepted before Yelmak's Medley is handed in (#891)" },
	{ side: 'Horde', quest: 98252, after: [98251], says: 'A Void Path is never accepted before Never Coming Back is handed in (#984, #1002)' },
	{ side: 'Horde', quest: 96261, after: [96259], says: 'The Broodmother is never accepted before Defending the Dead is handed in (#1083)' },
	{ side: 'Alliance', quest: 98189, after: [286], says: 'Karl Boran\'s second Return the Statuette is never accepted before the first is handed in (#1113)' },
	{ side: 'Alliance', quest: 98190, after: [286, 98189], says: 'A Friend of the Family is never accepted before both Return the Statuette quests are handed in (#1118)' },
	{ side: 'Alliance', quest: 526, after: [324], says: 'Lightforge Ingots is never accepted before The Lost Ingots is handed in (#1116)' },
	{ side: 'Alliance', quest: 98240, after: [98072], says: 'Crimson Crate Delivery is never accepted before Crocs of the Sky is handed in (#1134)' },
	{ side: 'Alliance', quest: 98310, after: [98216], says: 'Gleaning Our Future is never accepted before Understanding Our Present is handed in (#1184, #1206)' },
	{ side: 'Alliance', quest: 98313, after: [98310], says: 'For Further Study is never accepted before Gleaning Our Future is handed in (#1184)' },
];

for (const { side, quest, after, says, todo } of FOLLOW_UPS) test(`Every ${side} route: ${says}`, { skip, todo }, () => {
	for (const { who, list } of routes(side)) {
		list.forEach((e, i) => {
			if (!is('accept', quest)(e.goal)) return;
			for (const pre of after) assert.ok(list.slice(0, i).some(({ goal }) => is('turnin', pre)(goal)), `${who}: ${where(e)} accepts ${quest} before ${pre} is handed in`);
		});
	}
});


// cjtylr (#3771): Searing Gorge opened with "To Ironforge" and "Go to Ironforge flight master" before its flight to
// Thelsamar, so a player in Redridge, a flight from Thelsamar, was sent home through Stormwind and the tram first.
// Every leveling guide stands on its own: a guide whose first travel is a flight names no flight master to walk
// to, and the arrow takes the way from wherever the player is. A step only for a player in a given zone (`when zone`)
// may name that zone's flight master. (Sweep: Searing Gorge, Un'Goro, Duskwood and ten more guides opened so; the
// ten other fixed Ironforge flight-master steps come after the guide's own Ironforge stop.)
test('Every leveling guide (#3771): an opening flight sends the player to no fixed flight master', { skip }, () => {
	const walks = [];
	for (const guide of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		for (const step of compiled(guide).steps) {
			const ts = step.goals.map((g) => g.t);
			if (ts.some((t) => t !== 'goto' && t !== 'fly' && t !== 'note')) break;
			const inZone = (step.when || []).some((p) => p.k === 'zone' && !p.neg);
			const fly = ts.indexOf('fly');
			if (fly > 0 && !inZone && ts.slice(0, fly).includes('goto')) walks.push(`${guide}: ${step.title}`);
		}
	}
	assert.deepEqual(walks, [], 'opening flights that walk to a fixed flight master first');
});


// Redrett (#3712): Tooga wanders six places along the Thistleshrub Valley's west edge, and the accept showed one.
// The step searches them in turn, both factions.
test('Tanaris (#3712): Tooga\'s accept searches his places along the valley', { skip }, () => {
	for (const guide of [TANARIS_ALLIANCE, 'forever/horde/40-50/04-tanaris.guide']) {
		const list = goals(guide);
		const { goal } = list[at(list, 'accept 1560', is('accept', 1560))];
		assert.ok((goal.spots || []).length >= 5, `${guide}: ${JSON.stringify(goal.spots)}`);
	}
});


// poro (#1065): Escorting Erland, a level 11 quest, came in the 16-19 Silverpine guide after a level 16.51
// target. Players run about a level above the route's targets (their recordings), so the level reached is
// rounded up: at 17 the quest is grey. It is taken while it still gives experience.
test('Every Horde route (#1065): Escorting Erland is taken before the route reaches the level at which it is grey', { skip }, () => {
	const qlvl = refData().quest(435).level;
	for (const { who, list } of routes('Horde')) {
		list.forEach((e, i) => {
			if (!is('accept', 435)(e.goal)) return;
			const targets = list.slice(0, i).filter(({ goal }) => goal.t === 'level').map(({ goal }) => goal.level + (goal.frac || 0));
			const reached = Math.max(compiled(e.guide).minLevel || 0, ...targets);
			assert.ok(greyLevel(Math.ceil(reached)) < qlvl, `${who}: ${where(e)} takes Escorting Erland (level ${qlvl}) at level ${reached}, where it is grey`);
		});
	}
});


// Calor (#1114): Calor offers Worgen in the Woods from level 23; the guide asked a level 22 character for it.
test('Every Alliance route (#1114): Worgen in the Woods is accepted only behind a level 23 gate', { skip }, () => {
	const gate = ({ goal, step }) => (goal.t === 'level' && goal.level >= 23) || (step.when || []).some((p) => p.k === 'level' && !p.neg && ['>=', '>'].includes(p.op) && p.n >= 23);
	for (const { who, list } of routes('Alliance')) {
		list.forEach((e, i) => {
			if (is('accept', 173)(e.goal)) assert.ok(gate(e) || list.slice(0, i).some(gate), `${who}: ${where(e)} takes Worgen in the Woods with no level 23 gate before it`);
		});
	}
});


// DexeeXI (#907): Gilthares Firebough walks straight back to Ratchet, so Northwatch Hold's kills come before
// his escort is accepted, and nothing else is worked between the accept and its end.
test("Every Horde route (DexeeXI, #907): Northwatch Hold is cleared before Gilthares's escort, which runs straight to Ratchet", { skip }, () => {
	for (const { who, list } of routes('Horde')) {
		list.forEach((e, i) => {
			if (!is('accept', 898)(e.goal)) return;
			const late = list.slice(i).find(({ goal }) => goal.quest === 891 && ['kill', 'collect'].includes(goal.t));
			assert.ok(!late, `${who}: ${late && where(late)} works Northwatch Hold (891) after the escort is taken at ${where(e)}`);
			const end = list.findIndex(({ goal }, j) => j > i && goal.quest === 898 && ['complete', 'turnin'].includes(goal.t));
			assert.ok(end > i, `${who}: the escort taken at ${where(e)} has an end`);
			for (const x of list.slice(i + 1, end)) assert.ok(!x.goal.quest || x.goal.quest === 898, `${who}: ${where(x)} works ${x.goal.t} ${x.goal.quest} during the escort`);
		});
	}
});


// Rohkin (#957), aVikingTrex (#1040): Mankrik's tusks were collected in the Bristleback camps before Tribes
// at War, then the same camps cleared again for it. Every Bristleback it asks for drops the tusks.
test('Every Horde route (Rohkin, #957): the Bristleback tusks are collected on the Tribes at War kills, never before it', { skip }, () => {
	for (const { who, list } of routes('Horde')) {
		const accept = list.findIndex(({ goal }) => is('accept', 878)(goal));
		if (accept < 0) continue;
		list.forEach((e, i) => {
			if (e.goal.quest !== 899 || e.goal.t !== 'collect') return;
			assert.ok(i > accept, `${who}: ${where(e)} collects the tusks before Tribes at War is taken at ${where(list[accept])}`);
			assert.ok(list.some((x) => x.guide === e.guide && x.s === e.s && x.goal.quest === 878 && x.goal.t === 'kill'), `${who}: ${where(e)} collects the tusks on a step without the Tribes at War kills`);
		});
	}
});


// soockee (#1051), Konky88 (#1150): Valuable Vantages was handed back in the step that took it, before its
// three vials were placed.
test('Every Horde route (#1051, #1150): Valuable Vantages is handed in only after each of its vials is placed', { skip }, () => {
	const objectives = refData().questObjectives(98095).map((o) => o.index);
	assert.equal(objectives.length, 3, 'the three vial objectives are in the data');
	for (const { who, list } of routes('Horde')) {
		list.forEach((e, i) => {
			if (!is('turnin', 98095)(e.goal)) return;
			const accept = list.slice(0, i).findLastIndex(({ goal }) => is('accept', 98095)(goal));
			assert.ok(accept >= 0, `${who}: ${where(e)} hands in Valuable Vantages that was never taken`);
			assert.ok(!(list[accept].guide === e.guide && list[accept].s === e.s), `${who}: ${where(e)} hands it in on the step that takes it`);
			for (const oi of objectives) assert.ok(list.slice(accept + 1, i).some(({ goal }) => goal.quest === 98095 && goal.oi === oi), `${who}: ${where(e)} hands it in with vial ${oi} never placed`);
		});
	}
});


// Zerkness (#383), Ioney (#396), soockee (#1117): Alonso's Dragonslayer quests are for Warriors only; a
// Paladin and a Shaman were sent to Mystral Lake for nothing.
test('Every route (#1117): only Warriors are sent to Alonso for the Dragonslayer quests', { skip }, () => {
	const ALONSO = 210995;
	for (const side of ['Horde', 'Alliance']) {
		for (const { who, cls, list } of routes(side)) {
			if (cls === 'WARRIOR') continue;
			const sent = list.find(({ goal }) => [78132, 78133, 78134].includes(goal.quest) || goal.npc === ALONSO);
			assert.ok(!sent, `${who}: ${sent && where(sent)} sends a ${cls} to Alonso`);
		}
	}
});


// Konky88 (#1212): from Zoram'gar the guide flew a Troll Shaman to Camp Taurajo and walked on into Mulgore,
// for the Earthen Ring and Thunder Bluff. A character who knows Thunder Bluff's flight path flies there.
test('Every Horde route (#1212): no flight to Camp Taurajo on the way to Mulgore or Thunder Bluff when Thunder Bluff\'s flight path is known', { skip }, () => {
	const hops = [];
	for (const { who, list } of routes('Horde')) {
		const known = new Set();
		list.forEach((e, i) => {
			const { goal } = e;
			if (goal.t === 'fly' && goal.location === 'Camp Taurajo' && known.has('Thunder Bluff')) {
				const next = list.slice(i + 1).find((x) => x.goal.map != null && x.goal.t !== 'fly');
				if (next && [1412, 1456].includes(next.goal.map)) hops.push(`${who}: ${where(e)} flies to Camp Taurajo and then walks to ${where(next)} (map ${next.goal.map}), though Thunder Bluff's flight path is known`);
			}
			// Only a learnt path counts: a druid's flight from Nighthaven to Thunder Bluff teaches none.
			if (goal.t === 'getfp') known.add(goal.location);
		});
	}
	assert.deepEqual(hops, []);
});


// Bennistrov (#1191): the guide brought a Night Elf Druid back to Astranaar from the west only to fly to
// Auberdine. A flight out of Astranaar is taken on a visit that does something there.
test('Every Alliance route (#1191): Astranaar is never walked to only for a flight out of it', { skip }, () => {
	const { point } = makeProjector(refData().mapFrames);
	const spawn = refData().spawns('npc', 4267).find((sp) => sp.map === 1440);
	const fm = point(1440, spawn.pts[0][0], spawn.pts[0][1], spawn.f === 'e' ? 'e' : 'l');
	const yd = ({ goal }) => {
		if (goal.map == null || goal.x == null) return Infinity;
		const p = point(goal.map, goal.x, goal.y, goal.f === 'e' ? 'e' : 'l');
		return p.c === fm.c ? dist(p, fm) : Infinity;
	};
	for (const { who, list } of routes('Alliance')) {
		list.forEach((e, i) => {
			if (e.goal.t !== 'fly') return;
			const before = list.slice(0, i).reverse();
			const from = before.find((x) => x.goal.map != null && x.goal.x != null);
			if (!from || yd(from) > 60) return;
			const work = before.find(({ goal }) => goal.quest != null);
			assert.ok(work && yd(work) <= 250, `${who}: ${where(e)} flies out of Astranaar after walking there from ${work ? where(work) : 'nowhere'} (${work ? Math.round(yd(work)) : '?'} yd away) with nothing done in it`);
		});
	}
});


// Bill (#1004): at Ratchet the guide sent you up to the inn to bind, then back down to Mebok Mizzyrix, who
// stands by the WANTED poster you had just read. The bind never splits two stops that stand side by side.
test('Every Horde route (Bill, #1004): the Ratchet bind never sends you back to where you stood before it', { skip }, () => {
	const { point } = makeProjector(refData().mapFrames);
	const pos = ({ goal }) => (goal.map != null && goal.x != null ? point(goal.map, goal.x, goal.y, goal.f === 'e' ? 'e' : 'l') : null);
	const yd = (a, b) => (a && b && a.c === b.c ? dist(a, b) : Infinity);
	for (const { who, list } of routes('Horde')) {
		list.forEach((e, i) => {
			if (e.goal.t !== 'sethome' || e.goal.location !== 'Ratchet') return;
			const prev = list.slice(0, i).reverse().find(pos);
			const next = list.slice(i + 1).find(pos);
			const bind = pos(e);
			if (!prev || !next || !bind) return;
			const back = yd(pos(prev), pos(next)) <= 40 && yd(pos(prev), bind) > 40;
			assert.ok(!back, `${who}: ${where(e)} binds at Ratchet's inn between ${prev.goal.t} ${prev.goal.quest || ''} and ${next.goal.t} ${next.goal.quest || ''}, which stand side by side`);
		});
	}
});


// Rohkin (#947), Darian (#992): after Regthar a Warlock walked into Stonetalon Mountains and straight back to
// the Barrens with nothing to do there. The same sweep found Tauren Druids walked from the Moonkin Stone to the
// Crossroads, back into Mulgore and out to the Crossroads again.
test('Every Horde route (Rohkin, #947): nobody is sent into another zone and straight back with nothing done there', { skip }, () => {
	const back = new Set();
	for (const { who, list } of routes('Horde')) {
		const steps = [];
		for (const e of list) {
			const last = steps.at(-1);
			if (last && last.guide === e.guide && last.s === e.s) last.goals.push(e.goal);
			else steps.push({ guide: e.guide, s: e.s, goals: [e.goal] });
		}
		const travel = (step) => step.goals.every((g) => g.t === 'goto' || g.t === 'fly');
		const mapOf = (step) => (step.goals.findLast((g) => g.map != null) || {}).map;
		for (let i = 1; i < steps.length; i++) {
			const from = mapOf(steps[i - 1]);
			if (from == null || mapOf(steps[i]) == null || !travel(steps[i]) || mapOf(steps[i]) === from) continue;
			for (let j = i + 1; j < steps.length && travel(steps[j]); j++) {
				if (mapOf(steps[j]) === from) back.add(`${who}: ${where(steps[i])} to ${where(steps[j])}: into map ${mapOf(steps[i])} and back to map ${from} with nothing done there`);
			}
		}
	}
	assert.deepEqual([...back], []);
});


// Fyurie (#977): Redridge "suddenly jumped from level 20/21 mobs to Fangore and a bunch of 24-25 mobs".
// WANTED: Lieutenant Fangore (Fangore 26) and Solomon's Law (Shadowhide gnolls, a median 24) were worked at
// about 21. Work more than two levels above the player waits until the route reaches it.
test('Every Alliance route (Fyurie, #977): Fangore and the Shadowhide gnolls of Solomon\'s Law are worked only from level 22', { skip }, () => {
	const gate = ({ goal, step }) => (goal.t === 'level' && goal.level >= 22) || (step.when || []).some((p) => p.k === 'level' && !p.neg && ['>=', '>'].includes(p.op) && p.n >= 22);
	for (const { who, list } of routes('Alliance')) {
		list.forEach((e, i) => {
			if (![180, 91].includes(e.goal.quest) || !['kill', 'collect'].includes(e.goal.t)) return;
			assert.ok(compiled(e.guide).minLevel >= 22 || gate(e) || list.slice(0, i).some(gate), `${who}: ${where(e)} works ${e.goal.t} ${e.goal.quest} with nothing holding it to level 22`);
		});
	}
});


// Wetlands report (2026-11-07, Discord; #1184, #1206): on 0.3.4 "pretty much all the quests" the guide asked
// for at Menethil and the dig were chain quests nobody could take yet. Every leveling path (each start,
// each `next` option) is played as every race and class, and no accept may come before its blocking
// prerequisites are handed in on that path (tools/lib/route/prereq-order.js; lint's check counts a hand-in
// on any branch into the guide). Since #1299 it also takes the prerequisites players' recordings teach
// (data/recorded/quests.json): the data named none for This Land Was Their Land, so 0.3.5 passed this test
// while its accept came before Defeat Nek'rosh.
test('every leveling path hands in each accept\'s prerequisites before the accept, for every start, race and class', { skip }, () => {
	const { prereqOrder, recordedPrereqs } = require('../tools/lib/route/prereq-order');
	const { guides, data: all } = compileProject({ packDir: OFFICIAL_DIR, manifest: { id: 'guides', author: 'Polestar' }, dataDir: DATA });
	const learned = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'recorded', 'quests.json'), 'utf8'));
	const recorded = recordedPrereqs(learned, loadCorrections().quests);
	const found = prereqOrder(guides, all, { recorded }).map(
		(v) => `${path.relative(OFFICIAL_DIR, v.file).split(path.sep).join('/')}:${v.line} accept ${v.quest} (${v.title}) needs ${v.missing.join(v.any ? ' or ' : ' and ')} handed in first (${v.race} ${v.cls || ''}, path from ${v.path[0]}${v.groups === 'do' ? ', group quests on' : ''}${v.recorded ? '; players\' recordings show it offered only after one of these' : ''})`
	);
	assert.deepEqual(found, []);
});

// --- end of flights with nothing to do in between

// Horde 12-30 re-chain (2026-11-07): Silverpine Forest 12-15, the Barrens and Stonetalon's road 15-21,
// Ashenvale and the Silverpine ride 21-22, Hillsbrad 22-24, the Barrens and Sun Rock 24-26, Ashenvale and
// Thousand Needles 26-30. A quest whose objectives are not done yet never rides out of the guide (the zone
// stay) that takes it into the next one, for any start: a delivery (also one whose only objective is speaking to
// its ender) or a finished quest may wait for its hand-in, and class quests and optional tours may run on, but zone work is done in its stay. On the old
// chain Troll Charm, Between a Rock and a Thistlefur and Stonetalon Standstill rode from the 23 Ashenvale
// visit through Stonetalon and Hillsbrad to the 27 one.
test('Horde 1-30: no unfinished zone quests carried into the next zone', { skip }, () => {
	const starts = { Orc: ORC_DUROTAR, Troll: TROLL_DUROTAR, Tauren: MULGORE, Undead: TIRISFAL, Skyborne: ZEPHRAS_HORDE };
	const WORK = new Set(['kill', 'collect', 'interact', 'use', 'complete', 'escort', 'talk']);
	for (const [race, start] of Object.entries(starts)) {
		const chain = chainFrom(start).filter((g) => !/\/(30-40|40-50|50-60)\//.test(g));
		assert.deepEqual(chain.slice(1).map((g) => g.replace('forever/horde/', '')), ['03-silverpine-forest.guide', '02-the-barrens.guide', '05-stonetalon-mountains.guide', '06-hillsbrad-foothills.guide', '04-the-barrens.guide', '07-ashenvale.guide'], `${race}: the 12-30 chain`);
		const fits = (o) => !o || !o.races || o.races.includes(race);
		const cls = (o) => o && o.classes;
		// The solo route: a dungeon's quests may ride to its run in the next guide (Razorfen Kraul's tubers from
		// the Barrens' Ratchet stop to the Great Lift road), for a character who runs it.
		const list = chain.flatMap((g) => goals(g).map((e) => ({ ...e, g })))
			.filter(({ step, goal }) => fits(step.only) && fits(goal.only) && !cls(step.only) && !cls(goal.only) && !dungeonOnly(step));
		const classQuest = (q) => !!(refData().quests[q] && refData().quests[q].classes);
		// A delivery whose only objective is speaking to the NPC who takes it (the campfires' profession
		// Camping 101s for the Orgrimmar and Undercity trainers, #1559): its `complete` is the hand-in visit.
		const delivery = (q) => {
			const d = refData().quests[q];
			return !!(d && d.objectives && d.objectives.length && d.objectives.every((o) => o.type === 'kill' && (d.end.npc || []).includes(o.id)));
		};
		// A profession quest whose only objective is a skill level (Camping 101: Skinning, "Raise your skinning skill
		// to 20", #1952): like a class quest it waits for the skill, and the trainer's step turns it in once complete.
		const skillLevel = (q) => {
			const d = refData().quests[q];
			return !!(d && d.skill && d.objectives && d.objectives.length && d.objectives.every((o) => o.type === 'event'));
		};
		const lastWork = new Map();
		list.forEach(({ goal }, i) => { if (WORK.has(goal.t) && goal.quest != null && !goal.optional) lastWork.set(goal.quest, i); });
		// Pick up now, do later: Chen's Empty Keg (822) from Brewmaster Drohn on 02's Ratchet stop to southern Barrens in 04; Egg Hunt (868) from 02's last Crossroads stop to 04; Ordanus (1088) from Braelyn in 04 to Raynewood Retreat in 07; The Sacred Flame (1195) from Zangen in 04/06 to Raynewood Retreat in 07.
		const pickedUpEarly = new Set([822, 868, 1088, 1195]);
		const open = new Map();
		list.forEach(({ goal, g }, i) => {
			if (goal.t === 'accept' && !goal.optional && !classQuest(goal.quest) && !delivery(goal.quest) && !skillLevel(goal.quest) && !pickedUpEarly.has(goal.quest)) open.set(goal.quest, g);
			if (goal.t === 'turnin') open.delete(goal.quest);
			const nextG = list[i + 1] && list[i + 1].g;
			if (nextG && nextG !== g) {
				for (const [q, from] of open) {
					assert.ok(!(lastWork.get(q) > i), `${race}: ${q} (${refData().quests[q] && refData().quests[q].title}) rides from ${from} into ${nextG} with its objectives still to do`);
				}
			}
		});
	}
});


// --- Horde 40-60 accept levels (2026-11-08). The level model ground before accepts it could not take at the route's
// level (a minimum level above it, or a quest 5+ levels over): 1,287 minutes for an Orc Warrior, 409 of them in Feralas
// at 46 for The Strength of Corruption (minimum 47). Each is now taken on a later stop at the same giver, or a written
// top-up at the spot before it brings the level.
test('Horde 40-60 accept levels: quests are taken where the route reaches their level', { skip }, () => {
	const g = (n) => goals(`forever/horde/${n}.guide`);
	const step = (list, t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	const stv = g('40-50/01-stranglethorn-vale');
	// #2102 (0.4.0 audit): the Wild Shore pass moved after the Cape coast. Horde 0.4.0 audit (round 2): Stranglethorn
	// Fever is offered from level 40 and the route reaches the cove's Booty Bay stop at 39.9 (level model), so it is
	// taken on the second Booty Bay stop with Shaky Phillipe; Mistvale's gorilla fangs are kept in the bags before it.
	// Fix round 2026-11-20: the level 40 pick-ups come after that stop's hand-ins (its own step, from 40), still on the
	// second Booty Bay stop, after Shaky Phillipe.
	const fever = stv[at(stv, 'accept 348', is('accept', 348))];
	assert.ok(fever.step.when.some((p) => p.k === 'level' && p.n === 40) && step(stv, 'accept', 348) > step(stv, 'turnin', 606) && step(stv, 'accept', 348) < step(stv, 'turnin', 1393), 'Stranglethorn Fever on the second Booty Bay stop, from 40');
	// Since the 0.4.0 audit Tran'rek and Kebok's tusks are on 40-50/02's Booty Bay call (Stranglethorn after the
	// Riverglades), and Speaking with Gan'zulah (level 46) is taken at the cauldron there, right before its
	// Skullsplitters, so no top-up to 41 at Zul'Kunda.
	for (const q of [348, 2872]) assert.ok(step(stv, 'accept', q) > step(stv, 'turnin', 595), `${q} not on arrival`);
	assert.ok(!stv.some(({ goal }) => is('accept', 586)(goal) || is('accept', 2864)(goal)), "586 and Tran'rek are not taken at 40-42");
	const fer2 = g('40-50/02-feralas');
	// Fix round 2026-11-20 (#3071): Kebok's hand-in waits for all 18 tusks in its own step; Krazek's Tran'rek is the
	// next step, upstairs beside him.
	assert.equal(step(fer2, 'accept', 2864), step(fer2, 'turnin', 209) + 1, "Tran'rek with Kebok's tusks");
	const hin5 = g('40-50/05-the-hinterlands');
	assert.ok(at(hin5, 'accept 586', is('accept', 586)) < at(hin5, 'kill 586', (x) => x.t === 'kill' && x.quest === 586), '586 taken before its Skullsplitters on 40-50/05 (at 49+)');
	assert.ok(!g('40-50/03-feralas').some(({ goal }) => is('accept', 4120)(goal)), 'The Strength of Corruption is not taken at 46');
	const azs = g('40-50/06-azshara');
	// (#3529's sweep: Uzer'i's Testing the Vessel hand-in is a step of its own, shown with the muisek ready, right before.)
	assert.equal(step(azs, 'accept', 4120), step(azs, 'turnin', 3123) + 1, "The Strength of Corruption from Talo on the Mojache stop at 49-50");
	// Since the 0.4.0 level tidy there is no grind to 50 in Azshara for one delivery: March of the Silithid is taken in
	// Orgrimmar only once you are 50 (50-60/04's Orgrimmar stop offers it again).
	const t50z = azs.findIndex(({ goal }) => goal.t === 'level' && goal.level === 50);
	assert.ok(t50z < 0 || t50z > at(azs, 'accept 4494', is('accept', 4494)), 'no top-up to 50 before the Orgrimmar stop');
	assert.ok(azs[at(azs, 'accept 4494', is('accept', 4494))].step.when.some((p) => p.k === 'level'), 'March of the Silithid only once level 50');
	// (2026-11-20: Un'Goro's top-up to 51 and Silithus' to 57 and 58 are gone. The level model enters Un'Goro at 51.4,
	// and Silithus at 58.3 since it follows Mount Hyjal, so Dearest Natalia (minimum 58) and Secret Communication
	// (minimum 57) are taken at their level without a grind; the model's refused list is empty.)
	const ung = g('50-60/01-un-goro-crater');
	assert.ok(!ung.some(({ goal }) => goal.t === 'level'), "no written grind in Un'Goro");
	const chain = chainFrom('forever/horde/50-60/05-eastern-plaguelands.guide');
	assert.ok(chain.indexOf('forever/50-60/mount-hyjal.guide') > 0 && chain.indexOf('forever/50-60/mount-hyjal.guide') < chain.indexOf('forever/horde/50-60/06-silithus.guide'), 'the Silithus guide follows Mount Hyjal');
	const sil = g('50-60/06-silithus');
	assert.ok(!sil.some(({ goal }) => goal.t === 'level'), 'no written grind in Silithus');
	assert.ok(at(sil, 'accept 8304', is('accept', 8304)) >= 0 && at(sil, 'accept 8318', is('accept', 8318)) >= 0, 'Dearest Natalia and Secret Communication are still taken');
});


// Starting-zone review 0.3.6 (Alliance 1-12): the profession Camping 101 quests from each start campfire (270 XP,
// one per profession), handed in on a stop the guide already makes (route-fixes include). #1559: auto-accept never
// takes an optional accept, and the campfire step's required accept ends the step before it, so each is a required
// accept in its own `when skill` step right after the campfire's steps, and each hand-in a required turn-in in a
// `when onquest` step at the trainer: the profession-holder's auto-accept and auto turn-in take them, everyone else
// never sees them (same form as the Horde starts).
test('Alliance starting zones: profession Camping 101s from the campfire, for those with the skill, handed in on existing stops', { skip }, () => {
	const sets = [
		['forever/alliance/human/01-elwynn-forest.guide', 95998, [97924, 97922, 97920, 97919, 97916]],
		['forever/alliance/nightelf/01-teldrassil.guide', 96606, [97938, 97944, 97942, 97949, 97946]],
		['forever/alliance/dwarf/01-dun-morogh.guide', 96608, [96044, 96047, 96046, 96058]],
		['forever/alliance/gnome/01-dun-morogh.guide', 96608, [96044, 96047, 96046, 96058]],
		['forever/alliance/skyborne/01-zephras-isle.guide', 96101, [97963, 97964, 97965, 97967, 97969, 97970, 97971, 97973, 98286]],
	];
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	// Eric Brighthammer offers Blacksmithing only once Supplies to Tannok is handed in: its step follows that stop.
	const waitsFor = { 96044: 2160 };
	for (const [guide, sit, quests] of sets) {
		const list = goals(guide);
		const sat = at(list, `${guide}: turnin ${sit}`, is('turnin', sit));
		for (const q of quests) {
			assert.ok(fixes.overrides.include.some((r) => r.q === q), `${q} is a route-fixes include`);
			const take = at(list, `${guide}: accept ${q}`, is('accept', q));
			const give = at(list, `${guide}: turnin ${q}`, is('turnin', q));
			assert.ok(sat < take && take < give, `${guide}: ${q} is taken after the /sit quest and handed in later`);
			assert.ok(!list[take].goal.optional && !list[give].goal.optional, `${guide}: ${q} is required, so auto-accept and auto turn-in take it (#1559)`);
			const when = (i) => [].concat(list[i].step.when || []);
			assert.ok(when(take).some((w) => w.k === 'skill' && !w.neg), `${guide}: ${q} is offered only with the profession`);
			assert.ok(when(give).some((w) => w.k === 'onquest' && !w.neg && [].concat(w.q).includes(q)), `${guide}: ${q}'s hand-in shows only with the quest in the log`);
			const from = waitsFor[q] ? at(list, `${guide}: turnin ${waitsFor[q]}`, is('turnin', waitsFor[q])) : sat;
			const between = list.slice(from + 1, take);
			assert.ok(between.every(({ step }) => step === list[from].step || [].concat(step.when || []).some((w) => w.k === 'skill')), `${guide}: ${q}'s step follows the campfire step directly (or the stop its giver waits for)`);
		}
	}
});


// Gray's report (#1234): Kodo Roundup counts a tamed kodo only once you talk to it at Smeed's camp, and
// the Kombobulator tames no other until then (players' recordings: each of the five ticks came with the
// kodo's window). The tips said "five times" and nothing about talking to it. The tip is a guide-fixes
// record for each side, so a build writes it again.
test("Gray's report (#1234): Kodo Roundup's tip says to talk to each tamed kodo at Smeed's, one at a time", { skip }, () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	for (const [guide, faction, re] of [
		['forever/horde/30-40/04-dustwallow-marsh.guide', 'Horde', /quest 5561\.1\b/],
		['forever/alliance/30-40/02-desolace.guide', 'Alliance', /quest 5561\.1\b/],
	]) {
		const rec = fixes.find((f) => f.at.quest === 5561 && f.faction === faction && f.tip);
		assert.ok(rec, `${faction}: the tip is a record`);
		assert.deepEqual(stepTips(guide, re), [rec.tip], `${faction}: the step's tip is the record's`);
		assert.match(rec.tip, /talk to the kodo/);
		assert.match(rec.tip, /one at a time/);
	}
});


// Final route review for 0.3.5 (Arathi 36-39, both sides): Sunken Treasure's escort step said the
// professor goes down to the shore and naga ambush him; he walks up to the cave above Faldir's Cove and
// summons two water elementals there (the server's script), as the writer's own 'Careful' tip said.
// One guide-fixes tip for both sides.
test('Sunken Treasure: the escort tip sends you up to the cave, where two water elementals come', { skip }, () => {
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.at.quest === 665 && f.tip);
	assert.ok(rec, 'the tip is a record');
	assert.match(rec.tip, /cave/);
	assert.match(rec.tip, /water elementals/);
	assert.doesNotMatch(rec.tip, /naga|shore|beach/);
	for (const guide of ['forever/horde/30-40/05-arathi-highlands.guide', 'forever/alliance/40-50/01-stranglethorn-vale.guide']) {
		assert.deepEqual(stepTips(guide, /^\s+complete 665\b/), [rec.tip], `${guide}: the step's tip is the record's`);
	}
});


// Final route review before 0.3.5 (Main's grind policy): every written grind step of Alliance 40-60 ("Level N" top-ups,
// solo fallbacks, "Grind to N") ends its tip with the dungeon a group can run instead, the writer's sentence.
test('alliance 40-50: final review: every written grind step names only a dungeon the route runs nearby', { skip }, () => {
	// Since the 0.4.0 audit, Alliance 40-50's grind tips follow the dungeons-in-the-route rule: a tip names a dungeon
	// only when its run is in the same or the next guide, on the same continent (Uldaman for Stranglethorn, whose next
	// guide runs it from the Badlands; Zul'Farrak for Feralas, whose next guide runs it from Tanaris; none elsewhere).
	// 50-60 has its own case for the same rule.
	const near = { '01-stranglethorn-vale': 'the Uldaman dungeon', '03-feralas': "the Zul'Farrak dungeon" };
	for (const guide of allGuides().filter((g) => /^forever\/alliance\/40-50\//.test(g))) {
		for (const step of compiled(guide).steps) {
			if (!/^(?:Level [\d.]+|Grind to \d+)$/.test(step.title)) continue;
			const d = near[/\/40-50\/([^/]+)\.guide$/.exec(guide)[1]];
			if (d) assert.ok((step.note || '').endsWith(`Or, with a group, run ${d} instead.`), `${guide} "${step.title}": ${step.note}`);
			else assert.ok(!/run the [^.]* dungeon/.test(step.note || ''), `${guide} "${step.title}": no dungeon off the route: ${step.note}`);
		}
	}
});


// --- Level sweep (2026-11-08, #1320's class of report: a guide asks for a quest the character is too low to take).
// The calibrated level model, run at every accept of every start, had these taken 0.05-0.6 below the quest's
// minimum level; players' recordings had 8 Scourge Paladins at Aramis Hammerhand's Coming to Terms at levels 2-3
// (minimum 4). Each is now taken where every start is at its level, or behind a `level` gate for the players it is
// for (guide-fixes `only`); Tanaris (Horde 40-50) and the Barrens (Horde 15-21) start where every start enters them.
test('Level sweep: accepts below their minimum level are moved or gated', { skip }, () => {
	const step = (list, t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	// A level goal of at least `n` for `cls` (none other) before the accept, in its step.
	const gated = (file, q, n, cls) => {
		const list = goals(file);
		const i = at(list, `${file}: accept ${q}`, is('accept', q));
		const gate = list.slice(0, i).reverse().find(({ goal, s }) => s === list[i].s && goal.t === 'level');
		assert.ok(gate && gate.goal.level >= n, `${file}: a level ${n} gate before accept ${q}`);
		if (cls) assert.match(JSON.stringify(gate.goal.only), new RegExp(cls, 'i'), `${file}: the gate before ${q} is for ${cls}`);
		else assert.equal(gate.goal.only, undefined, `${file}: the gate before ${q} is for everyone`);
	};
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	// Level tidy (0.4.0): Stranglethorn Fever (minimum 40) is taken on the level-48 Booty Bay stop of 40-50/05, where Mokk is fought.
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	assert.ok(!stv.some(({ goal }) => is('accept', 348)(goal)), 'Stranglethorn Fever is not taken at 41');
	assert.equal(step(hin, 'accept', 348), step(hin, 'turnin', 2874) + 1, 'Stranglethorn Fever on the level-48 Booty Bay stop, its group choice the step after (#3574)');
	// Fix pass 2026-11-20: the corrected level model reached that stop at 39.95-39.99 in 11 of 28 runs (refused), so
	// Stoley's Debt has a `when level>=40` step of its own right after it, and the last Booty Bay stop offers it again.
	const stoleys = stv.filter(({ goal }) => is('accept', 2872)(goal));
	assert.equal(stoleys[0].s, step(stv, 'turnin', 606) + 1, "Stoley's Debt right after the Booty Bay stop after the gorilla hills");
	assert.ok(stoleys.length >= 1 && stoleys.every(({ step: st }) => levelFrom(st) >= 40), "from level 40, after the gorilla hills Booty Bay stop");
	const ungoro = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	const searing = goals('forever/alliance/40-50/06-searing-gorge.guide');
	// Routes v2: Cenarion Aid (8254) and Magecraft (8250), minimum 50, sit on 40-50/06's Ironforge stop behind
	// `when level>=50` so they are never offered below 50, and 07-un-goro reaches 50+ natively with 0m grind.
	for (const q of [8254, 8250]) {
		const hit = searing[at(searing, `06-searing-gorge: accept ${q}`, is('accept', q))];
		assert.ok(levelFrom(hit.step) >= 50, `accept ${q} is gated to level >= 50`);
	}
	assert.ok(!ungoro.some(({ goal }) => goal.t === 'accept' && (goal.quest === 8254 || goal.quest === 8250)), 'the class quests are not taken in Un\'Goro');
	// Fix round 2 (0.4.0): Dwarf and Gnome Priests no longer wait in Kharanos for level 10 for Maxan Anvol's letters
	// (5637, 94824): they take their trainers' own copies (5639 Rohan, 94817 Mims) and hand them straight back on the
	// Ironforge Mystic Ward stop, reached past level 13, so no accept is offered below its minimum level.
	for (const [file, own, letter] of [
		['forever/alliance/dwarf/01-dun-morogh.guide', 5639, 5637],
		['forever/alliance/gnome/01-dun-morogh.guide', 94817, 94824],
	]) {
		const list = goals(file);
		assert.ok(!list.some(({ goal }) => is('accept', letter)(goal)), `${file}: Maxan Anvol's letter ${letter} is not taken`);
		assert.ok(!list.some(({ goal }) => goal.t === 'level' && /priest/i.test(JSON.stringify(goal.only))), `${file}: no Priest level wait`);
		const take = at(list, `${file}: accept ${own}`, is('accept', own));
		assert.equal(list[take].s, step(list, 'turnin', own), `${file}: ${own} taken and handed in on one step`);
		assert.equal(list[take].goal.map, 1455, `${file}: ${own} in Ironforge`);
	}
	for (const side of ['alliance', 'horde']) {
		gated(`forever/${side}/skyborne/01-zephras-isle.guide`, 94003, 10, 'Warrior');
		gated(`forever/${side}/skyborne/01-zephras-isle.guide`, 94978, 10, 'Hunter');
	}
	gated('forever/horde/skyborne/01-zephras-isle.guide', 97243, 10, 'Shaman');
	gated('forever/horde/tauren/01-mulgore.guide', 264, 12);
	const tirisfal = goals('forever/horde/undead/01-tirisfal-glades.guide');
	assert.equal(step(tirisfal, 'accept', 91208), step(tirisfal, 'turnin', 3902), 'Coming to Terms after Scavenging Deathknell');
	assert.ok(step(tirisfal, 'accept', 91209) >= step(tirisfal, 'turnin', 91208), 'Continue Your Training once Coming to Terms is handed in');
	const all = headers();
	// Since 0.4.0 the Riverglades come before Feralas, and every start enters Tanaris at 48.91 (it was 45.96).
	assert.ok(all['forever/horde/40-50/04-tanaris'].min <= 48, 'Tanaris starts at 48: every start enters it at 48.91');
	assert.ok(all['forever/horde/02-the-barrens'].min <= 15, 'the Barrens start at 15: every start now enters at 15.13+');
});


// FlyHifiGuy's report (#1327): on Trial of the Lake (28/29, a 30-minute quest timer) a teleport reset the trial, and the
// trial's step opened with "Cast Teleport: Moonglade" for the whole step. The arrow plans no Hearthstone or class
// teleport while a quest timer runs (Nav/Travel.lua; forge-addontest travel-transit.rs). The guides: every trial step
// says no teleport or Hearthstone until Tajarri has it (the leveling guides' tips are guide-fixes records, so a build
// writes them again, and no longer say to cast the teleport: the step before does), and no guide puts a `hearth` goal
// between a timed quest's accept and its hand-in.
test("FlyHifiGuy's report (#1327): no teleport or Hearthstone while Trial of the Lake runs, no hearth goal inside a timed quest", { skip: skip || needs('mechanics.json') }, () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	for (const [file, q, record] of [
		['forever/alliance/03-darkshore.guide', 29, 'upstairs-dendrite-starblaze-turnin-26'],
		['forever/horde/02-the-barrens.guide', 28, 'upstairs-dendrite-starblaze-turnin-27'],
		['forever/class/druid/aquatic-form.guide', 29, null],
		['forever/class/druid/aquatic-form.guide', 28, null],
	]) {
		const tips = stepTips(file, new RegExp(`^\\s+accept ${q}\\b`));
		assert.match(tips.join(' '), /no teleport or Hearthstone until Tajarri has it/, `${file}: quest ${q}'s step`);
		if (!record) continue;
		const rec = fixes.find((f) => f.id === record);
		assert.deepEqual(tips, [rec.tip], `${file}: the step's tip is the record's`);
		assert.doesNotMatch(rec.tip, /Cast Teleport/, `${file}: the step before casts it`);
	}
	const read = (f) => JSON.parse(fs.readFileSync(path.join(DATA, f), 'utf8'));
	const quests = read('quests.json');
	const timed = new Set((Array.isArray(quests) ? quests : Object.values(quests)).filter((q) => q.limit > 0).map((q) => q.id));
	for (const [id, m] of Object.entries(read('mechanics.json').quests || {})) {
		if ((m.params || []).some((p) => p.kind === 'timed' && p.what === 'quest timer' && p.seconds > 0)) timed.add(Number(id));
	}
	assert.ok(timed.has(28) && timed.has(29), 'Trial of the Lake is timed in the data');
	let windows = 0;
	for (const file of allGuides()) {
		const open = new Map(); // timed quest -> line of its accept
		fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8').split('\n').forEach((line, i) => {
			const m = line.match(/^\s+(accept|turnin|complete|hearth)\b\s*(\d+)?/);
			if (!m) return;
			const q = Number(m[2]);
			if (m[1] === 'accept' && timed.has(q)) {
				open.set(q, i + 1);
				windows++;
			} else if ((m[1] === 'turnin' || m[1] === 'complete') && open.has(q)) {
				open.delete(q);
			} else if (m[1] === 'hearth') {
				assert.equal(open.size, 0, `${file}:${i + 1}: a hearth while timed quest ${[...open.keys()].join(', ')} runs (accepted at line ${[...open.values()].join(', ')})`);
			}
		});
	}
	assert.ok(windows >= 30, `the timed accepts are found (${windows})`);
});


// --- Windshear Mine (Emil, #1370): Gerenzo's Orders is Piznik's five-minute defence at the bottom of the mine,
// with kobold waves (19-23) and a fail when he dies. Players lost it alone at 23 and 25; both routes reach it at
// 20-23. It is asked as a group quest in both guides, with what the defence is, Ziz's hand-in of the follow-up
// with it; Super Reaper 6000 (1093) and the crag's quests stay for everyone, and the Alliance arrow into
// Stonetalon no longer leads into the mine.
test("Emil's report (#1370): Gerenzo's Orders is asked as a group quest; Windshear Crag's other quests are not", { skip }, () => {
	for (const guide of [ASHENVALE, BARRENS]) {
		const list = goals(guide);
		const gerenzo = list.filter(({ goal }) => goal.quest === 1090 || goal.quest === 1092);
		assert.deepEqual(gerenzo.map(({ goal }) => `${goal.t} ${goal.quest}`).sort(), ['accept 1090', 'accept 1092', 'complete 1090', 'turnin 1090', 'turnin 1092'], `${guide}: Gerenzo's Orders' goals`);
		for (const { step, goal } of gerenzo) {
			assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(1090) && !p.neg), `${guide}: ${goal.t} ${goal.quest} is under when group 1090`);
			if (goal.quest === 1090) assert.equal(step.title, 'Piznik', `${guide}: ${goal.t} 1090 on Piznik's step`);
		}
		assert.match(stepTips(guide, /^step Piznik$/).join(' '), /grouping up is encouraged[\s\S]*If he dies, the quest fails/, `${guide}: the step says what the defence is`);
		const reaper = list.filter(({ goal }) => goal.quest === 1093);
		assert.ok(reaper.length >= 2, `${guide}: Super Reaper 6000 is still taken`);
		for (const { step, goal } of reaper) assert.ok(!(step.when || []).some((p) => p.k === 'group'), `${guide}: ${goal.t} 1093 is for everyone`);
	}
	const ally = goals(ASHENVALE);
	const into = ally[at(ally, 'goto Windshear Crag', ({ t, text }) => t === 'goto' && /Windshear Crag/.test(text || ''))].goal;
	assert.ok(Math.hypot(into.x - 71.9, into.y - 60.0) > 10, `the Stonetalon arrow (${into.x},${into.y}) is not Piznik's spot in the mine`);
});


// #1357 (MrBackus, Skyborne Shaman 30): Hillsbrad & Arathi's Orgrimmar training step came up while he
// stood in the Barrens by Ratchet, and the Engine took the Shaman trainer nearest him, Shikrik in the
// Valley of Trials. The Undercity training step of the Arathi guide comes up at Orgrimmar's zeppelin tower
// the same way. A `train class` goal carries its step's zone, whose trainers the Engine ranks first
// wherever the player stands: each of these steps names its town, and the town has a trainer of every
// class the step trains.
test('#1357: a training step carries its town, and the town has a trainer of each class it trains', { skip }, () => {
	const cases = [
		['forever/horde/30-40/01-hillsbrad-foothills.guide', /^Train$/, 1454],
		['forever/horde/30-40/05-arathi-highlands.guide', /^(Undercity|\{zone:1458\}) trainers$/, 1458],
		['forever/alliance/02-westfall.guide', /^Shaman training$/, 1455],
		// Fix pass 2026-11-20: the Burning Steppes guide's Darnassus stop is gone; the Druid training the case watched is
		// on the Felwood guide's Darnassus stop (the same trainer's town), where the fix still has to hold.
		['forever/alliance/50-60/02-felwood.guide', /^Mathrengyl Bearwalker$/, 1457],
	];
	for (const [guide, title, town] of cases) {
		const list = goals(guide).filter(({ step, goal }) => title.test(step.title) && goal.t === 'train' && goal.class);
		assert.ok(list.length > 0, `${guide}: the "${title}" step trains`);
		for (const { step, goal } of list) {
			assert.equal(goal.zone, town, `${guide}, "${title}": the step's town`);
			const classes = (goal.only && goal.only.classes) || (step.only && step.only.classes) || [];
			for (const cls of classes) {
				const side = guide.includes('/horde/') ? 'H' : 'A';
				const there = goal.candidates.filter((c) => c.map === town && (c.faction === side || c.faction === 'AH') && (c.classes || []).includes(cls.toUpperCase()));
				assert.ok(there.length > 0, `${guide}, "${title}": a ${cls} trainer in the town`);
			}
		}
	}
});


// A step gated on a quest whose goals are all optional is done at once (the Alliance 30-40 audit's sweep): the Goaz Warders and
// Whelgar's hand-in (the elite keystone behind `when group`, the hand-in once complete), and the Gol'Bolar smith's
// hand-in (12 Copper Bars: gated on the quest being complete); Elwynn's and Zephras Isle's `when group` steps.
test('#1415: no quest- or group-gated step in the Alliance 1-30 guides is made only of optional goals', { skip }, () => {
	for (const guide of [WETLANDS, ...DUN_MOROGHS, ELWYNN, ZEPHRAS_ALLIANCE, REDRIDGE]) {
		for (const s of fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8').split(/\n(?=step )/)) {
			if (!/^\s+when (onquest|complete|group) \d+$/m.test(s)) continue;
			const g = s.split('\n').filter((l) => /^\s+(accept|turnin|collect|kill|interact|complete|talk|use)\b/.test(l));
			assert.ok(!g.length || g.some((l) => !/\boptional\b/.test(l)), `${guide}: ${s.split('\n')[0]} has a goal that holds it`);
		}
	}
});


// Quest volume, Felwood (both sides, 0.3.6 plan): the Deadwood Ritual Totem (8470, 5.65k XP) drops from the Felpaw
// Village furbolgs (Den Watchers, Avengers, Shamans, about one kill in thirty) that Deadwood of the North (8461) and
// the level top-up there already kill by the dozen. The Felpaw step goes on until it drops and takes the quest;
// Kernda takes it on the next pass of Timbermaw Hold, or by the cave right away if the Timbermaw are Neutral then.
// Fix round 2026-11-20: the quest needs Neutral with the Timbermaw, which almost no player on the route has (recordings:
// none of 32 characters by 53, Kernda hostile to 29 people), so where a guide gates the totem's farm and accept with
// `when rep "Timbermaw Hold" Neutral` that step comes right after the Felpaw kills instead of being part of it; the
// quest-volume fix holds for the players who can take it.
test('Felwood, both sides: the Deadwood Ritual Totem is worked in the Felpaw Village step and handed in to Kernda on the later pass', { skip }, () => {
	for (const [felwood, later] of [
		['forever/alliance/50-60/03-winterspring.guide', 'forever/alliance/50-60/03-winterspring.guide'], // Felpaw Village deferred to 03 at 53-54+
		['forever/horde/50-60/03-winterspring.guide', 'forever/horde/50-60/07-felwood.guide'],
	]) {
		const list = goals(felwood);
		const totem = list[at(list, `${felwood}: collect 20741`, (g) => g.t === 'collect' && g.item === 20741)];
		// Horde fix pass (2026-11-20): Kernda takes it only from Neutral, which almost no Horde character has at 53, so
		// on the Horde side the totem and its accept are optional goals of the same step (as Winterspring's 8471).
		if (felwood.includes('/horde/')) assert.ok(totem.goal.optional, `${felwood}: the totem is optional in the Felpaw step`);
		else assert.ok(!totem.goal.optional, `${felwood}: the totem holds the step until it drops`);
		const neutral = (st) => (st.when || []).some((p) => p.k === 'rep' && !p.neg && /timbermaw/i.test(String(p.name || '')) && p.standing >= 4);
		const killStep = neutral(totem.step) ? totem.s - 1 : totem.s;
		const kills = list.filter(({ s, goal }) => s === killStep && goal.t === 'kill' && goal.quest === 8461).map(({ goal }) => goal.npc);
		assert.deepEqual(kills.sort(), [7156, 7157, 7158], `${felwood}: in (or, gated to Neutral, right after) the Felpaw step with Deadwood of the North's kills`);
		const accept = list[at(list, `${felwood}: accept 8470`, is('accept', 8470))];
		assert.ok(accept.s === totem.s && !!accept.goal.optional === felwood.includes('/horde/'), `${felwood}: the totem's quest is taken in the same step (optional on the Horde side)`);
		const turnin = goals(later).find(({ goal }) => is('turnin', 8470)(goal));
		assert.ok(turnin && !turnin.goal.optional, `${later}: Kernda takes the totem on the later pass`);
		assert.ok(turnin.step.when.some((p) => p.k === 'onquest' && !p.neg), `${later}: only while the totem's quest is still in the log`);
	}
});


// Final route review 0.3.6, Alliance 38-39 Desolace: the Book of the Ancients (6027) was a bare collect with a tip calling
// Lord Kragaru "a centaur chieftain" who "camps" on the coast. He is the naga lord the Gem of the Serpent (15766, the
// quest's source item) summons at the Serpent Statue on Ranazjar Isle. Horde level tidy (2026-11-15): the Horde
// guide left the quest out (Kragaru, 38, at about 34 on its only Desolace coast walk), with a route-fixes skip.
test('Desolace, both sides: the Book of the Ancients uses the Gem of the Serpent at the statue first', { skip }, () => {
	for (const guide of ['forever/alliance/30-40/06b-desolace.guide']) {
		const list = goals(guide);
		const use = at(list, `${guide}: use 15766`, (g) => g.t === 'use' && g.item === 15766 && g.quest === 6027);
		const book = at(list, `${guide}: collect 15803`, (g) => g.t === 'collect' && g.item === 15803);
		assert.ok(use <= book, `${guide}: the gem before the book`);
		const g = list[use].goal;
		assert.ok(g.map === 1443 && Math.abs(g.x - 28.2) < 1 && Math.abs(g.y - 6.7) < 1, `${guide}: at the Serpent Statue (${g.x},${g.y})`);
	}
	assert.equal(goals('forever/horde/30-40/02-thousand-needles.guide').filter(({ goal }) => goal.quest === 6027).length, 0, 'Horde: not on the first Desolace visit');
	assert.equal(goals('forever/horde/30-40/04-dustwallow-marsh.guide').filter(({ goal }) => goal.quest === 6027).length, 0, 'Horde: left out on 04-dustwallow-marsh too in v2 (Lord Kragaru 38)');
	assert.doesNotMatch(fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/alliance/30-40/06b-desolace.guide'), 'utf8'), /Kragaru, a centaur/, 'Kragaru is no centaur');
});


// Review (0.3.6): the `when group` steps at Nesingwary's camp were titled after the wrong hunter (Panther
// Mastery is Sir S. J. Erlgadin's, Raptor Mastery and Big Game Hunter are Hemet Nesingwary's). Class guard over every
// leveling guide: a step of only accepts and hand-ins, titled with an NPC's name, talks to that NPC.
test('Leveling guides: a step titled with an NPC\'s name takes or hands in at least one quest at that NPC', { skip }, () => {
	const bad = [];
	for (const f of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		const names = new Map();
		for (const step of compiled(f).steps) {
			const qs = step.goals.filter((g) => g.t === 'accept' || g.t === 'turnin');
			if (!qs.length || qs.length !== step.goals.length || !qs.every((g) => g.npc)) continue;
			if (!names.has(step.title)) names.set(step.title, Object.values(refData().npcs).some((n) => n.name === step.title));
			if (names.get(step.title) && !qs.some((g) => refData().npcs[g.npc] && refData().npcs[g.npc].name === step.title)) bad.push(`${f}: ${step.title}`);
		}
	}
	assert.deepEqual(bad, []);
});


// Quest-gated loot sweep (0.3.6, every guide stands on its own): four `use` lines for an item a quest
// from an earlier guide gives (the Beacon Torch, Umi's Mechanical Yeti, Yeh'kinya's Bramble) named no quest, so a
// player who loads the guide fresh without that quest was shown "Use <item>" to tick by hand. Each is bound to its
// objective now and goes with its quest.
test('use lines for an earlier guide\'s quest item are bound to the objective', { skip }, () => {
	for (const [guide, item, quest] of [
		['forever/alliance/50-60/04-western-plaguelands.guide', 12815, 5097],
		// (Umi's Mechanical Yeti, 12928 for 5163: the scares left the Alliance route in the 0.4.3 fix round; any use line
		// left for it in the Alliance 50-60 guides must still go with the quest.)
		['forever/horde/40-50/02-feralas.guide', 10699, 3520],
		['forever/horde/50-60/05-eastern-plaguelands.guide', 12815, 5098], // Andorhal's towers on 05's sweep since 2026-11-20
	]) {
		const uses = goals(guide).filter(({ goal }) => goal.t === 'use' && goal.item === item);
		assert.ok(uses.length > 0, `${guide}: use ${item}`);
		for (const { goal } of uses) assert.equal(goal.quest, quest, `${guide}: use ${item} goes with quest ${quest}`);
	}
	for (const name of ['03-winterspring', '04-western-plaguelands', '06-silithus']) {
		for (const { goal } of goals(`forever/alliance/50-60/${name}.guide`).filter(({ goal: g }) => g.t === 'use' && g.item === 12928)) assert.equal(goal.quest, 5163, `${name}: use 12928 goes with quest 5163`);
	}
});


// Position sweep (0.3.6, class B2): elites that walk a path from the step's point (Forever TDB waypoint paths):
// Gammerita walks the Hinterlands shore up to 319 yd away, Grel'borg the Ruins of Alterac up to 217 yd. Their
// group steps say so.
test('Walking elites: Gammerita\'s and Grel\'borg\'s steps say where they walk', { skip }, () => {
	const src = (f) => fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8');
	for (const f of ['forever/alliance/50-60/01-burning-steppes.guide', 'forever/horde/40-50/05-the-hinterlands.guide']) assert.match(src(f), /tip Gammerita walks the [^\n]*shore below the Overlook Cliffs/, f);
	assert.match(src('forever/alliance/30-40/05-arathi-highlands.guide'), /tip Grel'borg walks from the arrow north-east/);
});


// Travel sweep (0.3.6, displaced binds): binds the route never hearthed to replaced one it would have used next
// (addon planner over the Warrior/Mage/Druid walks, sweep-travel/displaced_binds.py): Alliance 50-60/04's Cenarion
// Hold (Ratchet's hearth at 05's start, 5.8 min), 04-redridge's Lakeshire (Darkshire's hearth in 05-duskwood, 2.9 min)
// and Horde 03-silverpine's Sepulcher (Razor Hill's hearth to Orgrimmar for Orcs and Trolls, 2.3 min). They are gone.
// (Alliance 50-60/06 binds Cenarion Hold again since 2026-12-03: Silithus now follows Mount Hyjal, no Ratchet hearth
// is left to displace, and a levelling guide binds in the town it quests from.)
test('leveling guides: no unused bind that displaces the one the route hearths to next', { skip }, () => {
	for (const [guide, place] of [
		['forever/alliance/50-60/04-western-plaguelands.guide', 'Cenarion Hold'],
		['forever/alliance/04-redridge-mountains.guide', 'Lakeshire'],
		['forever/horde/03-silverpine-forest.guide', 'The Sepulcher'],
	]) {
		assert.ok(!goals(guide).some(({ goal }) => goal.t === 'sethome' && goal.location === place), `${guide}: no bind at ${place}`);
	}
	assert.ok(goals('forever/alliance/04-redridge-mountains.guide').some(({ goal }) => goal.t === 'sethome' && goal.location === 'Darkshire'), 'Darkshire is still bound');
});


// Review (0.3.6), class "a required action never named" (after the review's Videre Elixir and Book of
// the Ancients): steps whose objective needs an item the step never mentioned. Durnholde's locks need the jailors'
// keys (The Rescue 498), the Scytheclaw nests need Sunscale Feathers (905), the flying machine needs Gann's
// Explosive Stick (849), and the Scrying Bowl only appears once the Phial of Scrying is used (944).
test('Steps name the item their objective needs (jailor keys, feathers, explosive stick, phial)', { skip }, () => {
	const src = (f) => fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8');
	assert.match(src('forever/horde/06-hillsbrad-foothills.guide'), /Jailor Eston carries the Dull Iron Key and Jailor Marlgen the Burnished Gold Key/);
	assert.match(src('forever/horde/02-the-barrens.guide'), /step Raptor nests\n  tip [^\n]*Sunscale Feather/);
	assert.match(src('forever/horde/04-the-barrens.guide'), /step The flying machine\n  tip [^\n]*Explosive Stick of Gann/);
	assert.match(src('forever/alliance/03-darkshore-return.guide'), /step The Master's Glaive\n  tip [^\n]*Phial of Scrying/);
});


// Review (0.3.6): every Horde start campfire also offers a profession Camping 101 (270 XP, needs the skill at
// accept). Each variant is a required accept on a step of its own gated `when skill <Prof> 1` right after the campfire
// (#1559: Automation never takes an optional accept, and the step read done once Cooking was taken); its hand-in a
// required turn-in on a carrier-only step (`when onquest`) where the trainer stands on a stop the route makes
// (Orgrimmar and Undercity trainers: 03-silverpine-forest). Recordings: Tirisfal First Aid 14 accepts, Mining 13,
// Durotar Skinning 12, Mulgore Skinning 7.
test('Horde starts: the profession Camping 101 quests, each on its profession\'s own step after the campfire, handed in on carrier-only steps', { skip }, () => {
	const starts = {
		'forever/horde/tauren/01-mulgore.guide': [96661, [97936, 97934, 97931, 97932, 97933, 97935, 97927, 97928, 97929, 97937], []],
		'forever/horde/orc/01-durotar.guide': [96655, [97907, 97902, 97903], [97908, 97906, 96102, 97905, 97901, 97899]],
		'forever/horde/troll/01-durotar.guide': [96655, [97907, 97902, 97903], [97908, 97906, 96102, 97905, 97901, 97899]],
		'forever/horde/undead/01-tirisfal-glades.guide': [96658, [97955, 97953, 97957, 97951, 97960, 97958, 97961], [97959, 97952, 97954]],
		'forever/horde/skyborne/01-zephras-isle.guide': [96646, [97971, 97965, 97969, 97970, 97963, 97964, 97967], []],
	};
	for (const [file, [cooking, here, later]] of Object.entries(starts)) {
		const list = goals(file);
		const cook = at(list, `accept ${cooking}`, is('accept', cooking));
		for (const q of [...here, ...later]) {
			const take = at(list, `${file}: accept ${q}`, is('accept', q));
			assert.ok(take > cook, `${file}: ${q} after the Cooking variant`);
			assert.ok(!list[take].goal.optional && list[take].goal.profLine, `${file}: ${q} a required accept that carries its profession`);
			assert.ok((list[take].step.when || []).some((p) => p.k === 'skill' && !p.neg && p.skillLine === list[take].goal.profLine), `${file}: ${q} on a step for its profession`);
			const hand = list.findIndex(({ goal }) => goal.t === 'turnin' && goal.quest === q);
			if (here.includes(q)) {
				assert.ok(hand > take && !list[hand].goal.optional, `${file}: ${q} handed in later in the guide, a required turn-in`);
				assert.ok((list[hand].step.when || []).some((p) => p.k === 'onquest' && !p.neg && p.q.includes(q)), `${file}: ${q} handed in on a carrier-only step`);
			}
			else assert.equal(hand, -1, `${file}: ${q} goes to the next guide's trainer`);
		}
	}
});


// rockzors (#1614): "Kodo Roundup: the target button only names Aged Kodo; Dying and Ancient Kodos also give
// credit when tamed." The quest's objective credits all three (the data's credit list), and the Kodo
// Kombobulator it hands over works on each: the `use` goal names them (`fromNpcs`), so the button does.
test('Desolace: Kodo Roundup: the Kodo Kombobulator step names the Aged, Dying and Ancient Kodos it tames (#1614)', { skip }, () => {
	for (const file of ['forever/horde/30-40/04-dustwallow-marsh.guide', 'forever/alliance/30-40/02-desolace.guide']) {
		const list = goals(file);
		const { goal } = list[at(list, 'use 13892', (g) => g.t === 'use' && g.item === 13892)];
		assert.deepEqual((goal.fromNpcs || []).map((n) => n.npc).sort((a, b) => a - b), [4700, 4701, 4702], `${file}: the Kombobulator's kodos`);
	}
});


// Second visits (#2635, from a Discord suggestion, 16 Nov): a character who starts the route between two visits to a
// zone never had the first visit's chain starter, so the second visit's follow-ups were hidden (Test of Endurance,
// 1150, in the Thousand Needles harpy den). Where the starter is quick, pays near-full XP and opens work on this
// visit, the second visit brings it back first, shown only to characters without it (`forge guide lint` checks the
// rest have a `leftout` record). `done` is what the earlier guide leaves a full-route character with: handed in, or
// carried in the log.
const SECOND_VISITS = [
	{ guide: 'forever/horde/30-40/02-thousand-needles.guide', who: { race: 'Tauren', raceName: 'Tauren', faction: 'Horde', cls: 'HUNTER', className: 'Hunter', level: 30 }, starters: [1149], opens: [1150], done: 'w.complete({ 1149 })' },
	{ guide: 'forever/horde/40-50/01-stranglethorn-vale.guide', who: { race: 'Orc', raceName: 'Orc', faction: 'Horde', cls: 'WARRIOR', className: 'Warrior', level: 39 }, starters: [583], opens: [338], done: 'w.complete({ 583 })' },
	{ guide: 'forever/alliance/nightelf/02-darkshore.guide', who: { race: 'NightElf', raceName: 'Night Elf', faction: 'Alliance', cls: 'HUNTER', className: 'Hunter', level: 12 }, starters: [3524, 4681], opens: [4722, 4723, 4728], done: 'w.complete({ 3524 }); w.onQuest(4681, { { required = 1 } })' },
	// (Horde 50-60/04: Scarlet Diversions 5096 is accepted and turned in in one sweep on 04-azshara, opening 5098 directly.)
	// (Alliance 50-60/04: since the 0.4.3 fix round the Plaguelands are one sweep, so 4984 is taken on its only visit.)
	{ guide: 'forever/horde/50-60/05-eastern-plaguelands.guide', who: { race: 'Scourge', raceName: 'Undead', faction: 'Horde', cls: 'PRIEST', className: 'Priest', level: 56 }, starters: [4984], opens: [4985], done: 'w.complete({ 4984 })' }, // Mulgris moved from 06 to 05's Western Plaguelands loop (2026-11-20)
	{ guide: 'forever/alliance/07-thousand-needles.guide', who: { race: 'Dwarf', raceName: 'Dwarf', faction: 'Alliance', cls: 'HUNTER', className: 'Hunter', level: 29 }, starters: [173], opens: [221], done: 'w.onQuest(173, { { required = 6 } })' },
	{ guide: 'forever/alliance/40-50/01-stranglethorn-vale.guide', who: { race: 'Gnome', raceName: 'Gnome', faction: 'Alliance', cls: 'MAGE', className: 'Mage', level: 39 }, starters: [606], opens: [607], done: 'w.onQuest(606, { { required = 5 } })' },
	// (Alliance 40-50/07: 2605 -> 2606 now finishes on 40-50/04-tanaris's northern Thistleshrub rim at 46.8+ to unlock 2641 in 05-the-hinterlands.)
	{ guide: 'forever/horde/40-50/04-tanaris.guide', who: { race: 'Orc', raceName: 'Orc', faction: 'Horde', cls: 'SHAMAN', className: 'Shaman', level: 48 }, starters: [992], opens: [82], done: 'w.onQuest(992, { { required = 1 } })' },
];

// The statuses of the accepts of `quests` (comma-joined per quest when the guide has several), and what the plan left out.
function acceptStatuses(sv, before) {
	const set = [...sv.starters, ...sv.opens].map((q) => `[${q}] = 1`).join(', ');
	return engineRun(sv.guide, sv.who, {
		before,
		script: `local out, hidden = {}, {}
			for i = 1, #E.GetGuide().steps do
				for _, g in ipairs(E.GetStepView(i).goals) do
					if g.t == "accept" and ({ ${set} })[g.quest] then
						out[tostring(g.quest)] = (out[tostring(g.quest)] and out[tostring(g.quest)] .. "," or "") .. g.status
					end
				end
			end
			for q in pairs(E.GetGuide().hidden or {}) do hidden[#hidden + 1] = q end
			table.sort(hidden)
			emit({ accepts = out, hidden = hidden })`,
	});
}


function missingInData(guide) {
	const file = path.join(OFFICIAL_DIR, guide);
	const { diag } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], refData());
	return diag.errors.filter((e) => / is not in data/.test(e.message));
}

for (const sv of SECOND_VISITS) {
	const name = sv.guide.replace(/^forever\/|\.guide$/g, '');
	test(`second visits (#2635): ${name} brings back ${sv.starters.join(', ')} for a character who started the route after the first visit`, { skip }, (t) => {
		const list = goals(sv.guide);
		// Every catch-up accept waits on the character lacking the chain.
		const takes = list.filter(({ goal }) => goal.t === 'accept' && sv.starters.includes(goal.quest));
		assert.ok(takes.length >= sv.starters.length, 'the starters are taken in the guide');
		for (const { step, goal } of takes) assert.ok((step.when || []).some((p) => p.k === 'turnedin' && p.neg), `accept ${goal.quest}: only without the chain handed in`);
		const missing = missingInData(sv.guide);
		if (missing.length) return t.skip(`this data lacks what ${sv.guide} names (${missing[0].message.replace(/;.*$/, '')}, ${missing.length} lines): the Engine cannot open it`);
		const out = acceptStatuses(sv, '');
		// The follow-ups are not left out (a step that waits on the starter with `when` shows once it is handed in).
		for (const q of sv.opens) {
			assert.ok(!(Object.values(out.hidden) || []).includes(q), `${q} is not left out`);
			assert.ok(out.accepts[q] && !/skipped/.test(out.accepts[q]), `${q} is not skipped: ${out.accepts[q]}`);
		}
		for (const q of sv.starters) assert.ok(out.accepts[q] && /active|pending/.test(out.accepts[q]), `${q} is taken here: ${out.accepts[q]}`);
	});
	test(`second visits (#2635): ${name} shows none of the catch-up to a character who did the first visit`, { skip }, (t) => {
		const missing = missingInData(sv.guide);
		if (missing.length) return t.skip(`this data lacks what ${sv.guide} names (${missing[0].message.replace(/;.*$/, '')}, ${missing.length} lines): the Engine cannot open it`);
		const out = acceptStatuses(sv, sv.done);
		for (const q of sv.starters) assert.ok([undefined, 'na', 'na,na'].includes(out.accepts[q]), `no ${q} step for them: ${out.accepts[q]}`);
		for (const q of sv.opens) assert.ok(out.accepts[q] && !/skipped|na/.test(out.accepts[q]), `${q} is open: ${out.accepts[q]}`);
	});
}


test('#1867: every start guide\'s Camping 101 step waits only while its camp item is unknown', { skip }, () => {
	const starts = allGuides().filter((f) => /\/01-[a-z-]+\.guide$/.test(f) && /forever\/(alliance|horde)\/[a-z]+\//.test(f));
	let n = 0;
	for (const file of starts) {
		for (const { step, goal } of goals(file)) {
			if (goal.t !== 'accept' || !/^Camping 101: (?!Cooking)/.test(goal.title || '')) continue;
			n += 1;
			const when = step.when || [];
			assert.ok(when.some((p) => p.k === 'skill' && !p.neg), `${file}: accept ${goal.quest} keeps its skill condition`);
			assert.ok(when.some((p) => p.k === 'knows' && p.neg), `${file}: accept ${goal.quest} waits only while the camp item is unknown`);
		}
	}
	assert.ok(n >= 70, `${n} Camping 101 accepts found`);
});


// The same report in the hand-written guides (reputation, class, legacy): quests a player holds finished at their
// hand-in (a delivery of an item the quest hands over or starts from, a "speak with" errand, or one whose objectives
// the guide asks with goals that hold) were handed in only by an `optional` goal, so a player who had one walked past
// its ender carrying it. The route writer keeps such a hand-in a goal that holds in the leveling guides (an
// item-started quest's beside other work at its NPC); these hold now too, hidden for anyone without the quest. A hand-in
// whose quest may still be unfinished there (raid drops, a reputation to reach, objectives the guide asks optionally)
// or a repeatable done in a loop stays optional. The pattern, over every hand-written guide: no hand-in of a delivery
// started from an item (its only objective that item, not repeatable) is optional.
test("jaff's report, hand-written guides: a quest held finished is handed in by a goal that holds", { skip }, () => {
	const R = (g) => `forever/reputation/${g}.guide`;
	const holds = [
		['forever/class/druid/bear-form.guide', [5925, 5928]],
		['forever/class/hunter/taming-the-beast-alliance.guide', [94007]],
		['forever/class/hunter/taming-the-beast-horde.guide', [94007]],
		['forever/class/mage/celestial-orb.guide', [2861]],
		['forever/class/mage/staff-or-orb-alliance.guide', [93791]],
		['forever/legacy/legacy-challenges.guide', [8997, 8998]],
		[R('brood-of-nozdormu'), [8575, 8577, 8597, 8598, 8599, 8584, 8587, 8733, 8734, 8741, 8801]],
		[R('cenarion-circle'), [8275, 8276, 8307, 8313, 8308, 1000, 1047, 6761, 1123, 6762, 1124, 6844, 6845, 8800, 8331, 8349, 8343, 8351, 8791]],
		[R('darkspear-trolls'), [97281]],
		[R('orgrimmar'), [97281, 4882]],
		[R('darnassus'), [2159]],
		[R('stormwind'), [35]],
		[R('gnomeregan-exiles'), [96408]],
		[R('ironforge'), [96408]],
		[R('thorium-brotherhood'), [7704, 3801]],
		[R('thunder-bluff'), [781, 98424]],
		[R('zandalar-tribe'), [8183]],
	];
	for (const [guide, quests] of holds) {
		for (const q of quests) {
			const turnins = goals(guide).filter(({ goal }) => is('turnin', q)(goal));
			assert.ok(turnins.length > 0, `${guide}: turnin ${q} is in the guide`);
			for (const { goal } of turnins) assert.ok(!goal.optional, `${guide}: turnin ${q} is a goal that holds`);
		}
	}
	const generated = new Set(Object.keys(JSON.parse(fs.readFileSync(path.join(OFFICIAL_DIR, 'GENERATED.json'), 'utf8')).files));
	for (const file of allGuides().filter((f) => !generated.has(f))) {
		for (const { goal } of goals(file)) {
			if (goal.t !== 'turnin' || !goal.optional || goal.direct) continue;
			const q = refData().quest(goal.quest);
			if (!q || q.repeatable) continue;
			const start = q.start || {};
			const fromItem = (start.item || []).length > 0 && !(start.npc || []).length && !(start.object || []).length;
			const own = new Set([...(start.item || []), q.sourceItem].filter(Boolean));
			const delivery = (q.objectives || []).every((o) => o.type === 'item' && own.has(o.id)) && (q.requiredItems || []).every((i) => own.has(i));
			assert.ok(!(fromItem && delivery), `${file}: turnin ${goal.quest} (${q.title}) is optional, but a player holding it has it finished`);
		}
	}
});


// Fyurie's report (#1791): Solution to Doom's Ancient Chest (126260, one spawn) lies just inside Uldaman's cave
// mouth, 17-18 yd from Magregan Deepshadow and the Obsidian Golems (38, elite), where a level 39 warrior met them on
// the solo route. Recordings: 2 people looted it (a rogue and a druid, both able to stealth), and the rogue died at
// the chest. The quest is asked as a group quest in both Badlands 30-40 guides, accept to turn-in and the follow-up,
// and the chest's goal says "Elite: group advised" (the compiler's object-among-elites rule, #1778).
test("Fyurie's report (#1791): Solution to Doom is a group quest in the Badlands, its chest marked elite", { skip }, () => {
	for (const [guide, next] of [
		['forever/alliance/30-40/06-badlands.guide', 727],
		['forever/horde/30-40/06-badlands.guide', 728],
	]) {
		const mine = goals(guide).filter(({ goal }) => goal.quest === 709 || (goal.t === 'accept' && goal.quest === next));
		assert.deepEqual(mine.map(({ goal }) => `${goal.t} ${goal.quest}`), ['accept 709', 'collect 709', 'turnin 709', `accept ${next}`], `${guide}: accepted, done, handed in, then the follow-up`);
		for (const { step, goal } of mine) {
			assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(709) && !p.neg), `${guide}: ${goal.t} ${goal.quest} is under when group 709`);
		}
		const chest = mine.find(({ goal }) => goal.t === 'collect').goal;
		assert.deepEqual(chest.group, { kind: 'elite', rank: 1, lvl: 38, near: true }, `${guide}: the chest's goal says the elites`);
	}
});


// #2493 (the same report as #1984, 0.3.7.2): the guides themselves still waited on the accept at Theramore; no Alliance
// guide asks for Vimes's Report (20 people in players' recordings handed in The Deserters, none was offered 1288).
test('no Alliance guide waits on Vimes\'s Report (#1984, #2493)', { skip }, () => {
	for (const g of allGuides().filter((f) => f.startsWith('forever/alliance/'))) {
		assert.ok(!goals(g).some(({ goal }) => goal.quest === 1288), `${g}: no Vimes's Report`);
	}
});


// #1952: a Camping 101 profession quest asks for the profession at 20 before its trainer takes it; at skill 1-5 the
// Horde start guides' trainer step right after the campfire waited for an objective the player could not finish
// there. Each in-zone trainer hand-in step now shows only once the quest is complete (`when complete <q>`), and the
// accept step says the trainer takes it at 20; While-here offers the hand-in on a later pass.
test('#1952: the Horde start guides\' Camping 101 trainer steps wait until the quest is complete', { skip }, () => {
	const starts = [ORC_DUROTAR, TROLL_DUROTAR, MULGORE, TIRISFAL, 'forever/horde/skyborne/01-zephras-isle.guide'];
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	let n = 0;
	for (const file of starts) {
		const list = goals(file);
		for (const { step, goal } of list) {
			if (goal.t !== 'turnin' || !/^Camping 101: (?!Cooking)/.test(goal.title || '')) continue;
			n += 1;
			const when = step.when || [];
			assert.ok(when.some((p) => p.k === 'complete' && !p.neg && p.q === goal.quest), `${file}: turnin ${goal.quest} waits until the quest is complete`);
			assert.ok(fixes.some((f) => f.at && f.at.quest === goal.quest && f.at.goal === 'turnin' && f.when === `complete ${goal.quest}`), `${goal.quest}: a record the build keeps`);
			const take = list.find((e) => e.goal.t === 'accept' && e.goal.quest === goal.quest);
			assert.match([take.step.note, take.step.tip].flat().filter(Boolean).join(' '), / skill is 20/, `${file}: accept ${goal.quest} says the trainer takes it at 20`);
		}
	}
	assert.ok(n >= 30, `${n} in-zone Camping 101 hand-ins found`);
});


// #2000 and the 0.4.0 start audit: a flight path is learnt on the walk that passes its master. The Undead casters walk
// down into the Undercity past Michael Garrett, the bat handler, for their class turn-ins at the end of Tirisfal Glades.
// The Skyborne used to pass Omusa Thunderhorn at Camp Taurajo on the road from Mulgore to the Crossroads; they now fly
// from Thunder Bluff to Orgrimmar (2026-11-28), and the Barrens guide learns Camp Taurajo's on its first stop there.
test('#2000: the Undercity flight path on the Undead casters\' Undercity stop, Camp Taurajo\'s on the first stop that passes Omusa', { skip }, () => {
	for (const cls of ['WARLOCK', 'PRIEST', 'MAGE']) {
		const list = goals(TIRISFAL).filter(forClass(cls));
		const fp = at(list, `${cls}: getfp Undercity`, (g) => g.t === 'getfp' && g.location === 'Undercity');
		const first = list.findIndex(({ goal }) => goal.map === 1458);
		assert.ok(first >= 0 && list[fp].s === list[first].s, `${cls}: learnt on the first Undercity stop`);
	}
	const sky = goals('forever/horde/skyborne/01-zephras-isle.guide');
	assert.ok(!sky.some(({ goal }) => goal.map === 1413), 'the Skyborne opener no longer walks through the Barrens');
	const barrens = goals('forever/horde/02-the-barrens.guide');
	const taurajo = at(barrens, 'getfp Camp Taurajo', (g) => g.t === 'getfp' && g.location === 'Camp Taurajo');
	const first = barrens.findIndex(({ goal }) => goal.map === 1413 && Math.hypot(goal.x - 44.45, goal.y - 59.12) <= 1.5);
	assert.ok(first >= 0 && barrens[taurajo].s === barrens[first].s, 'Camp Taurajo\'s flight path on the Barrens guide\'s first stop beside Omusa');
	for (const [file, name] of [['undead/01-tirisfal-glades', 'Undercity'], ['02-the-barrens', 'Camp Taurajo']]) {
		const seed = fs.readFileSync(path.join(__dirname, '..', 'forge', 'seed', 'guides', 'forever', 'horde', `${file}.guide`), 'utf8');
		assert.match(seed, new RegExp(`getfp "${name}"`), `${file}: the seed carries the getfp, so the build writes it where the seed has it`);
	}
});


// sesgoe (#227): Moon Priestess Amara rides up and down the road west of Dolanaar, and the arrow pointed at one spot
// of it with nothing saying she moves; the same check found Private Thorsen, who walks the Rebel Camp's path down to
// the road and back. Every step at either of them says they move: the Darnassus reputation guide's Dolanaar hub, added
// after the fix, took and handed in The Road to Darnassus with no word of it until its tips said so.
test('Walking givers (#227): every step at Moon Priestess Amara or Private Thorsen says they move along their road', { skip }, () => {
	const walkers = { 2151: 'Moon Priestess Amara', 738: 'Private Thorsen' };
	for (const [npc, name] of Object.entries(walkers)) assert.equal(refData().npc(Number(npc)).name, name, `npc ${npc} is ${name}`);
	const moves = /\b(patrols?|walks?|wanders?|roams?|rides?)\b/i;
	const silent = stepsHolding((g) => walkers[g.npc] && ['accept', 'turnin', 'talk'].includes(g.t))
		.filter(({ step, goal }) => !moves.test(notesOf(step, goal)))
		.map(({ guide, step, goal }) => `${guide} "${step.title}": ${goal.t} ${goal.quest || ''} at ${walkers[goal.npc]}, with no word that they move`);
	assert.deepEqual(silent, []);
});


// Fitz on Discord (#504): the Kul Tiras Marines round Corporal Adamore, where Trouble in the Valley's Benedict's Orders
// are taken, come as one: pulling one calls the rest. The step that sends you there says so.
test("Trouble in the Valley (#504): the step at Corporal Adamore's camp says his marines come together", { skip }, () => {
	const silent = stepsHolding((g) => g.quest === 95621 && ['collect', 'kill', 'complete'].includes(g.t))
		.filter(({ step, goal }) => !/\blinked\b|pull(?:ing)? one|calls? the rest|come together|pull together/i.test(notesOf(step, goal)))
		.map(({ guide, step, goal }) => `${guide} "${step.title}": ${goal.t} for 95621 with no word that the marines come together`);
	assert.deepEqual(silent, []);
});


// SUBDUBBUB (#874): Tyr's Watch's last hand-in, A Lesson in Divinity to Danitha Morr, came right after Deathguard
// Billmuth downstairs in the keep, and nothing said she is back upstairs (the arrow can't tell the keep's floors apart).
// Any goal at Danitha that follows one at Billmuth says she is upstairs.
test("Tyr's Watch (#874): a goal at Danitha Morr right after Deathguard Billmuth downstairs says she is back upstairs", { skip }, () => {
	const BILLMUTH = 257655;
	const DANITHA = 246378;
	assert.equal(refData().npc(BILLMUTH).name, 'Deathguard Billmuth');
	assert.equal(refData().npc(DANITHA).name, 'Danitha Morr');
	const missing = [];
	for (const guide of allGuides()) {
		const list = goals(guide).filter(located);
		list.forEach((e, i) => {
			if (e.goal.npc !== DANITHA || i === 0 || list[i - 1].goal.npc !== BILLMUTH) return;
			if (!/\bupstairs\b/i.test(notesOf(e.step, e.goal))) missing.push(`${guide} step ${e.s}: ${e.goal.t} ${e.goal.quest} at Danitha Morr after Billmuth, with no word that she is upstairs`);
		});
	}
	assert.deepEqual(missing, []);
});


// Phear (#875), Fyurie (#910): a `use` with no quest before the line that collects what it makes (the Crystal Phial at
// the moonwell, the sample bottle at the Cliffspring River) is a check-off nothing ticks, so the step held after the
// objective was done. Such a use is bound to the collect's quest in every guide (lint only warns).
test('A use before the line that collects for a quest is bound to that quest, in every guide (#875, #910)', { skip }, () => {
	const bare = [];
	for (const guide of allGuides()) {
		for (const step of compiled(guide).steps) {
			step.goals.forEach((goal, i) => {
				const next = step.goals[i + 1];
				if (goal.t !== 'use' || goal.quest != null || goal.optional || !next || next.t !== 'collect' || next.quest == null) return;
				bare.push(`${guide} "${step.title}": use ${goal.item} has no quest, and the next line collects for quest ${next.quest}`);
			});
		}
	}
	assert.deepEqual(bare, []);
});


// #1933, written into the guides by hand for 0.4.0, as the writer lays out the record above: Stormheart is an elite
// the data knows, so the quest is a group family (`when group 97985`, the player chooses it, the solo route skips
// it): Calder Gray's accept on a step of its own after Varimathras (whose step shows only with 550 in the log),
// Stormheart's heart with the family's tip on the canyon road from Freewind Post's lift before Moktar Krin, and
// the hand-in on the next Undercity stop, the one the Arathi guide opens with, before its flight to Tarren Mill.
test('Thundering Hearts: taken after Varimathras, the heart on the way to Moktar Krin, handed in on the next Undercity stop (#1933)', { skip }, () => {
	const H = (g) => `forever/horde/30-40/${g}.guide`;
	const group = (step) => (step.when || []).some((p) => p.k === 'group' && !p.neg && [].concat(p.q).includes(97985));
	const hills = goals(H('01-hillsbrad-foothills'));
	const take = at(hills, 'accept 97985', is('accept', 97985));
	assert.ok(take > at(hills, 'turnin 550', is('turnin', 550)), 'the accept comes after Varimathras');
	assert.ok(group(hills[take].step) && hills[take].goal.map === 1458, 'the accept, in the Undercity, for a player who chooses the group quest');
	const needles = goals(H('02-thousand-needles'));
	const heart = at(needles, "Stormheart's heart", (g) => g.t === 'collect' && g.item === 279186 && g.quest === 97985);
	assert.ok(group(needles[heart].step), 'the heart, behind the same choice');
	assert.ok(heart < at(needles, 'turnin 1146', is('turnin', 1146)), 'the heart comes on the way to Moktar Krin');
	const arathi = goals(H('05-arathi-highlands'));
	const back = at(arathi, 'turnin 97985', is('turnin', 97985));
	assert.ok(arathi[back].goal.map === 1458 && back < at(arathi, 'the flight to Tarren Mill', (g) => g.t === 'fly' && g.location === 'Tarren Mill'), 'handed in on the Undercity stop, before the flight to Tarren Mill');
});


// #1952: a Camping 101 profession quest asks for the profession at 20 before its trainer takes it; at skill 1-5 the
// Alliance start guides' trainer step right after the campfire waited for an objective the player could not finish
// there. Each in-zone trainer hand-in step now shows only once the quest is complete (`when complete <q>`), and the
// accept step says the trainer takes it at 20; While-here offers the hand-in on a later pass.
test('#1952: the Alliance start guides\' Camping 101 trainer steps wait until the quest is complete', { skip }, () => {
	const starts = [ELWYNN, 'forever/alliance/dwarf/01-dun-morogh.guide', 'forever/alliance/gnome/01-dun-morogh.guide', TELDRASSIL, ZEPHRAS_ALLIANCE];
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	let n = 0;
	for (const file of starts) {
		const list = goals(file);
		for (const { step, goal } of list) {
			if (goal.t !== 'turnin' || !/^Camping 101: (?!Cooking)/.test(goal.title || '')) continue;
			n += 1;
			const when = step.when || [];
			assert.ok(when.some((p) => p.k === 'complete' && !p.neg && p.q === goal.quest), `${file}: turnin ${goal.quest} waits until the quest is complete`);
			assert.ok(fixes.some((f) => f.faction === 'Alliance' && f.at && f.at.quest === goal.quest && f.at.goal === 'turnin' && f.when === `complete ${goal.quest}`), `${goal.quest}: a record the build keeps`);
			const take = list.find((e) => e.goal.t === 'accept' && e.goal.quest === goal.quest);
			assert.match([take.step.note, take.step.tip].flat().filter(Boolean).join(' '), / skill is 20/, `${file}: accept ${goal.quest} says the trainer takes it at 20`);
		}
	}
	assert.ok(n >= 27, `${n} in-zone Camping 101 hand-ins found`);
});


// The same check over every leveling guide: a boat or zeppelin step that opens or closes a guide keeps sending the
// player to the dock or tower until it ticks there, so it carries `when !zone "<where it goes>"` and drops once the
// player is there (#2082 and the Westfall boat above).
test('every leveling guide: a boat or zeppelin step at the start or end of a guide drops once the player is at its destination', { skip }, () => {
	const files = allGuides().filter((f) => /^forever\/(horde|alliance)\//.test(f));
	assert.ok(files.length > 50, `the leveling guides (${files.length})`);
	const bad = [];
	for (const f of files) {
		const steps = fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8').split(/\n(?=step\b)/).filter((s) => s.startsWith('step'));
		for (const s of new Set([steps[0], steps[steps.length - 1]])) {
			if (!s || !/^\s+goto [^\n]*"(Boat|Zeppelin|Ship|Ferry) to [^"]*"/m.test(s)) continue;
			if (!/^\s+when !zone "[^"]+"/m.test(s)) bad.push(`${f}: ${s.split('\n')[0]}`);
		}
	}
	assert.deepEqual(bad, []);
});


// 0.4.0 audit (fold2): 50-60/05's Eastern Kingdoms round trip at 58 is folded into 06. 04 leads straight to 06, which
// opens at Ratchet (Volcanic Activity, the Stone Circle); an Ironforge detour from Talrendis Point before Un'Goro
// hands A Little Slime Goes a Long Way in and takes its second part, whose jars are filled on Fire Plume Ridge;
// 05's Stormwind, Ironforge and Light's Hope work joins 06's Eastern Kingdoms finale. Training moves to the
// Ironforge hearth leaving Winterspring (03) and Darnassus (04) for the classes it trains there.
// 0.4.3 fix round: the Plaguelands are one sweep on 04 (Stormwind, Ironforge and Light's Hope with it), Mount Hyjal
// follows 04, and 06 is Silithus alone; 04 trains on its Ironforge stop and Druids in Darnassus on its way in.
test('Alliance 50-60: 05 folded into 06, the training stops at 55 and 57', { skip }, () => {
	const fsx = require('node:fs');
	assert.ok(!fsx.existsSync(path.join(OFFICIAL_DIR, 'forever/alliance/50-60/05-silithus.guide')), '05 is gone');
	const retired = JSON.parse(fsx.readFileSync(path.join(OFFICIAL_DIR, 'retired.json'), 'utf8'));
	assert.ok(retired.includes('forever/alliance/50-60/05-silithus'), 'its saved tabs open a successor');
	// Since 0.4.3 Mount Hyjal comes between them (Fitz, 2026-11-20): 04 -> forever/50-60/mount-hyjal -> 06.
	assert.equal(compiled('forever/alliance/50-60/04-western-plaguelands.guide').next, 'forever/50-60/mount-hyjal');
	const hy = compiled('forever/50-60/mount-hyjal.guide');
	assert.ok([hy.next, ...(hy.nextChoices || [])].includes('forever/alliance/50-60/06-silithus'), 'then 06');
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const p = (t, q) => at(wpl, `${t} ${q}`, is(t, q));
	for (const [t, q] of [['turnin', 5022], ['turnin', 5281]]) assert.ok(p(t, q) >= 0, `${t} ${q} in 04`);
	const six = goals('forever/alliance/50-60/06-silithus.guide');
	assert.ok(!six.some(({ goal }) => [1453, 1455, 1422, 1423].includes(goal.map)), 'no EK city or Plaguelands stop on the Silithus guide');
	const trains = wpl.filter(({ goal }) => goal.t === 'train');
	assert.ok(trains.some(({ step, goal }) => [step.only, goal.only].some((o) => o && o.classes && o.classes.includes('WARRIOR'))), 'Ironforge trains its classes');
	assert.ok(trains.some(({ step, goal }) => [step.only, goal.only].some((o) => o && o.classes && o.classes.includes('DRUID'))), 'Darnassus trains Druids');
});


// 0.4.0 audit (route-feel, Mount Hyjal): the game's quest log holds 40. An Alliance character coming into Mount Hyjal
// after the Western Plaguelands guide carries about 28 quests in from the 50-60 guides, and the zone's second and
// third stretches took up to 42 at once: the Shrine of Aviana's three quests on top of two breadcrumbs for Dae'gun and
// the Summit picked up in the Cradle. Since 0.4.3 the zone is both factions' route (the Horde in after the Eastern
// Plaguelands guide, with its own Elderwild quests). Walk each faction's default chain (Human Warrior, Orc Warrior)
// through the Mount Hyjal guide and count the log (accepts in, hand-ins out, optional and group goals left aside, as
// the route-feel audit counts them): it never goes over 40.
for (const [faction, race, start] of [['Alliance', 'Human', 'forever/alliance/human/01-elwynn-forest.guide'], ['Horde', 'Orc', 'forever/horde/orc/01-durotar.guide']]) {
	test(`${faction} Mount Hyjal: the quest log never holds more than 40 with what the 50-60 guides carry in`, { skip }, () => {
		const chain = chainFrom(start);
		const end = chain.indexOf('forever/50-60/mount-hyjal.guide');
		assert.ok(end > 0, 'the chain reaches the Mount Hyjal guide');
		const fits = (o) => !o || ((!o.races || o.races.includes(race)) && (!o.classes || o.classes.includes('WARRIOR')) && (!o.factions || o.factions.includes(faction)));
		const solo = (st) => !(st.when || []).some((p) => !p.neg && (p.k === 'group' || p.k === 'dungeon'));
		const log = new Set();
		let peak = 0;
		let where = '';
		for (const id of chain.slice(0, end + 1)) {
			for (const st of compiled(id).steps) {
				if (!fits(st.only) || !solo(st)) continue;
				for (const goal of st.goals) {
					if (!fits(goal.only) || goal.optional) continue;
					if (goal.t === 'accept') log.add(goal.quest);
					else if (goal.t === 'turnin') log.delete(goal.quest);
					if (log.size > peak) [peak, where] = [log.size, `${id} "${st.title}"`];
				}
			}
		}
		assert.ok(peak <= 40, `the log peaks at ${peak} (${where})`);
	});
}


// Camping 101 accepts and their givers' prerequisites: Eric Brighthammer offers Blacksmithing (96044) only once
// Supplies to Tannok (2160) is handed in, Brakk offers Tailoring (96102) only once A Peon's Burden (2161) and
// Camping 101: Cooking (96655) are (players' recordings). A Camping step placed before those hand-ins was
// passed with the quest not offered, and the guide never came back to it.
test('Start zones: a Camping 101 accept comes after the hand-ins its giver waits for', { skip }, () => {
	const cases = [...DUN_MOROGHS.map((g) => [g, 96044, [2160]]), ...DUROTARS.map((g) => [g, 96102, [2161, 96655]])];
	for (const [guide, quest, pres] of cases) {
		const list = goals(guide);
		const take = at(list, `accept ${quest}`, is('accept', quest));
		for (const pre of pres) {
			assert.ok(at(list, `turnin ${pre}`, is('turnin', pre)) < take, `${guide}: ${pre} is handed in before ${quest} is taken`);
		}
		const hand = list.findIndex(({ goal }) => is('turnin', quest)(goal));
		assert.ok(hand < 0 || take < hand, `${guide}: ${quest} is taken before its hand-in`);
	}
});


// Quests their givers do not offer on Forever stay out of every guide: Vimes's Report (#1926: Captain Garran Vimes
// never offers it) and Awaiting Word (#2148: Watcher Dodds never offers it, though the map showed it).
test('#1926, #2148: Vimes\'s Report and Awaiting Word, which their givers do not offer on Forever, are in no guide', { skip }, () => {
	const out = { 1288: '#1926', 1289: '#1926', 236: '#2148' };
	const found = [];
	for (const guide of allGuides()) {
		for (const { goal } of goals(guide)) if (goal.quest in out && goal.t === 'accept') found.push(`${guide}: accept ${goal.quest} (${out[goal.quest]})`);
	}
	assert.deepEqual(found, []);
});


// --- Bare `complete`s away from the giver (#703): with no place of its own, a
// `complete` leads the arrow to the quest's giver (#303). For these quests the
// work is somewhere else: Coriella Calmbreeze north-west of Shen'dar Village,
// Frankal and Rutgar at Bronzebeard's Encampment while the giver is in
// Cenarion Hold, the Aged Kodos in the Kodo Graveyard. Each objective is its
// own goal with a place, before the turn-in, or the `complete` has a place
// (Ayessa Dawnsinger, as Elaadrin in the Horde guide: the data has her for
// the other faction only, so a `kill` of her reads as an elite to fight).
// (Restored after 0.4.0: the case was lost while the place records, data/places.json's 703-*, still hold.)
const AWAY_FROM_THE_GIVER = [
	[ZEPHRAS_ALLIANCE, 93461], // Welcome to Shen'dar Village
	[ZEPHRAS_ALLIANCE, 92849], // The Missing Scholar
	[ZEPHRAS_ALLIANCE, 92640], // Desperate Times
	['forever/alliance/50-60/06-silithus.guide', 8304], // Dearest Natalia
	['forever/alliance/30-40/02-desolace.guide', 5561], // Kodo Roundup
	[MULGORE, 833], // A Sacred Burial
];


test('#703: quests whose objectives are away from the giver lead to each objective', { skip }, () => {
	for (const [guide, quest] of AWAY_FROM_THE_GIVER) {
		const list = goals(guide);
		const take = at(list, `${guide}: accept ${quest}`, is('accept', quest));
		const give = at(list, `${guide}: turnin ${quest}`, is('turnin', quest));
		const between = list.slice(take + 1, give).filter(({ goal }) => goal.quest === quest);
		assert.deepEqual(between.filter((x) => !located(x)).map(({ goal }) => goal.t), [], `${guide}: every goal of ${quest} has a place for the arrow`);
		const objectives = refData().quest(quest).objectives.map((_, i) => i + 1);
		const placedComplete = between.some(({ goal }) => goal.t === 'complete');
		assert.deepEqual(placedComplete ? [] : objectives.filter((oi) => !between.some(({ goal }) => goal.oi === oi)), [], `${guide}: every objective of ${quest} has its goal before the turn-in`);
	}
});


// #2612 (JeromeM, 0.4.0, Westfall): "Find the Lost Guards" sent the hand-in to Guard Thomas, who only gives it; the
// half-eaten body takes it. The build had added the giver to the quest's enders from the in-game dialog captures,
// on eight quests handed in at an object (players' recordings: none of their hand-ins in an NPC's window). Each
// is corrected to its object alone, and every guide's hand-in of them goes to the object. Find the Gems (2201) had
// Talvash del Kissel beside his Scrying Bowl as an ender the same way, from QuestieDB (#2546 sweep).
const OBJECT_ENDERS = { 37: 55, 67: 3643, 944: 10076, 983: 17182, 2201: 112877, 4812: 175524, 91860: 566037, 94467: 61934, 94502: 619896 };

test('#2612: quests handed in at an object are never handed in to their giver', { skip }, () => {
	const corrections = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'corrections', 'quests.json'), 'utf8'));
	for (const [quest, object] of Object.entries(OBJECT_ENDERS)) {
		assert.deepEqual(corrections[quest].set.end, { npc: [], object: [object] }, `${quest}: ended by object ${object} alone`);
	}
	let seen = 0;
	for (const guide of allGuides()) {
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
		if (!Object.keys(OBJECT_ENDERS).some((q) => new RegExp(`^\\s+turnin ${q}\\b`, 'm').test(text))) continue;
		for (const { goal } of goals(guide)) {
			const object = goal.t === 'turnin' && OBJECT_ENDERS[goal.quest];
			if (!object) continue;
			seen++;
			assert.equal(goal.npc, undefined, `${guide}: turnin ${goal.quest} goes to no NPC`);
			assert.equal(goal.object, object, `${guide}: turnin ${goal.quest} at object ${object}`);
		}
	}
	assert.ok(seen >= 10, `the guides' hand-ins of these quests were checked (${seen})`);
});


// #2358 (kevintoshi0208, Gemini1661): Deep Sea Salvage's charts and logs lie deep inside Faldir's Cove's sunken wrecks, a
// long dive with no water breathing; neither side's reef step gave a heads-up.
for (const [guide, label, pred] of [
	['forever/alliance/40-50/01-stranglethorn-vale.guide', 'the Maiden\'s Folly Charts', (g) => g.quest === 662 && g.oi === 1],
	['forever/horde/30-40/05-arathi-highlands.guide', 'Smuggler\'s Spice Blend', (g) => g.quest === 79677 && g.oi === 2],
]) {
	test(`${guide}: the Drowned Reef step warns about breath in the wrecks (#2358)`, { skip }, () => {
		const list = goals(guide);
		const { step } = list[at(list, label, pred)];
		assert.match(step.note || '', /watch your breath/);
	});
}


// #3231 (0.4.1.1): The Twilight Mystery's tablet fragments lie mostly on the ground around the Twilight camp in Silithus'
// far north-west; the arrow led to the elementals further east. The goal's point is on the ground fragments.
for (const guide of ['forever/alliance/50-60/06-silithus.guide', 'forever/horde/50-60/06-silithus.guide']) {
	test(`${guide}: the tablet fragments' point is at the Twilight camp's ground fragments (#3231)`, { skip }, () => {
		const list = goals(guide);
		const { goal } = list[at(list, 'the Twilight Tablet Fragments', (g) => g.t === 'collect' && g.item === 20378 && g.quest === 8284)];
		assert.ok(goal.map === 1451 && Math.hypot(goal.x - 22.0, goal.y - 14.5) <= 0.5, `the point is at 22.0,14.5 (${goal.x},${goal.y})`);
	});
}


// #3354 (Horde) and #3761 (Soggy, Alliance): A-Me 01 asks for a Mithril Casing before her escort, and the guides said so
// only at her, in Un'Goro, with no auction house near. Gadgetzan's step, the last auction house before the crater on
// both routes, says to buy one there.
for (const guide of ['forever/horde/40-50/06-azshara.guide', 'forever/alliance/50-60/03-winterspring.guide']) {
	test(`${guide}: Gadgetzan's step says to buy a Mithril Casing for A-Me 01 (#3354)`, { skip }, () => {
		const list = goals(guide);
		const { step } = list[at(list, 'accept 4504', is('accept', 4504))];
		assert.match(step.note || '', /Mithril Casing/);
		assert.ok(list.findIndex(({ goal }) => goal.t === 'turnin' && goal.quest === 4243) < 0 || at(list, 'turnin 4243', is('turnin', 4243)) > at(list, 'accept 4504', is('accept', 4504)), 'before A-Me 01');
	});
}


// The pattern behind #3512 and the others: no guide has a `talk` with no quest to an NPC who is a line of a quest
// the guide has taken and not handed in yet; such a talk waits for a gossip choice the line may never need.
test('#3512: a talk to an NPC who is a line of a quest in the log reads that line', { skip }, () => {
	const bare = [];
	for (const guide of allGuides()) {
		const open = new Set();
		for (const { goal, s } of goals(guide)) {
			if (goal.t === 'accept') open.add(goal.quest);
			else if (goal.t === 'turnin') open.delete(goal.quest);
			else if (goal.t === 'talk' && !goal.quest && !goal.optional) {
				for (const q of open) {
					const objs = (refData().quests[q] || {}).objectives || [];
					if (objs.some((o) => (o.type === 'talk' || o.type === 'kill') && o.id === goal.npc)) bare.push(`${guide} step ${s}: talk ${goal.npc} is a line of ${q}`);
				}
			}
		}
	}
	assert.deepEqual(bare, []);
});


// #3383 (SumnDaiy, 0.4.2, Alliance Badlands): the guide said to sell at Prospector Ryedol, who sells nothing. 50
// people opened his window (126 quest windows), none a merchant window, and the game's data has no goods for him:
// the correction drops the vendor role the merged data gave him.
test('#3383: Prospector Ryedol (2910) is no vendor', { skip }, () => {
	assert.deepEqual(((loadCorrections().npcs[2910] || {}).set || {}).roles, [], 'the correction clears his roles');
	assert.ok(!(loadData(DATA).npcs[2910].roles || []).includes('vendor'), 'the built data has no vendor role for him');
});


// #3470 (Shuurajou, 0.4.1.1, Thousand Needles): the nearest-vendor arrow led to Wizzle Brassbolts at the Mirage
// Raceway, who sells nothing: 165 contributors opened his window, none a merchant window. The correction clears the
// vendor role; the built data carries it from the next data build on, so only the record is checked here.
test('#3470: Wizzle Brassbolts (4453) is no vendor', () => {
	assert.deepEqual(((loadCorrections().npcs[4453] || {}).set || {}).roles, [], 'the correction clears his roles');
});


// #3557 (Gindry, deDE): on Tooga's escort the Alliance arrow pointed back at the valley, 3,379 yd behind, while Tooga
// walked to Torta: the escort's bare `complete` took its giver's place. It ends at Torta, as the Horde route's does.
test('forever/alliance/40-50/04-tanaris.guide: Tooga\'s escort points at Torta in the port (#3557)', { skip }, () => {
	for (const file of ['forever/alliance/40-50/04-tanaris.guide', 'forever/horde/40-50/04-tanaris.guide']) {
		const list = goals(file);
		const done = list[at(list, 'complete 1560', is('complete', 1560))].goal;
		assert.deepEqual([done.map, Math.round(done.x), Math.round(done.y)], [1446, 67, 26], `${file}: the escort ends at Torta`);
	}
	const places = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places;
	const rec = places.find((p) => p.id === 'final-tanaris-tooga-torta');
	assert.ok(rec && !rec.faction, 'its place record holds for both factions');
});


// #3574 (Koobi, deDE): Mokk the Savage was no solo fight. Players' recordings: 27 people started Unbagwa's waves, 12 of
// them died there (19 deaths). Stranglethorn Fever is a group choice on both routes: its accept's step and every step
// of the waves ask, and a player who skips it is never sent to Unbagwa or held at Fin's hand-in.
test('Stranglethorn Fever (348) is a group choice on both routes, with the heads-up (#3574)', { skip }, () => {
	const grouped = (st) => (st.when || []).some((p) => p.k === 'group' && !p.neg && [].concat(p.q).includes(348));
	for (const file of ['forever/horde/40-50/01-stranglethorn-vale.guide', 'forever/horde/40-50/02-feralas.guide', 'forever/alliance/40-50/05-the-hinterlands.guide']) {
		const { steps } = compiled(file);
		const accepts = steps.filter((st) => st.goals.some(is('accept', 348)));
		assert.ok(accepts.length > 0, `${file}: takes it`);
		for (const st of accepts) {
			assert.ok(grouped(st), `${file}: "${st.title}" asks first`);
			assert.equal(st.goals.length, 1, `${file}: "${st.title}" holds only the accept`);
			assert.match([st.note, st.tip].flat().filter(Boolean).join(' '), /Group quest: .*three waves of gorillas/, `${file}: with the heads-up`);
		}
		for (const st of steps.filter((s) => s.goals.some((g) => is('turnin', 349)(g) || (g.t === 'collect' && [2797, 2799].includes(g.item) && !g.optional)))) {
			assert.ok(grouped(st), `${file}: "${st.title}" (the waves) only for a group`);
		}
	}
	for (const file of ['forever/horde/40-50/02-feralas.guide', 'forever/alliance/40-50/05-the-hinterlands.guide']) {
		for (const st of compiled(file).steps.filter((s) => s.goals.some(is('turnin', 348)))) {
			assert.ok((st.when || []).some((p) => p.k === 'complete' && [].concat(p.q).includes(348)), `${file} "${st.title}": Fin's hand-in only with the quest ready`);
		}
	}
});


// #3796 (pagb666, 0.4.2.2): Terrordale was a death trap at Egan's hut; a Nerubian Overseer (60, elite) walks Terrordale
// and the Terrorweb Tunnel (players' recordings: 11 people met him between 8,23 and 18,30). Egan's step names him.
test('Egan in Terrordale: the step warns of the Nerubian Overseer (#3796)', { skip }, () => {
	for (const guide of ['forever/horde/50-60/05-eastern-plaguelands.guide', 'forever/alliance/50-60/04-western-plaguelands.guide']) {
		const list = goals(guide);
		const { step } = list[at(list, 'turnin 5281', is('turnin', 5281))];
		assert.match([].concat(step.note || []).join(' '), /\(60, elite\) walks/, guide);
	}
});


// #4102 (Myringains, 0.4.2.2): Miblon Snarltooth guards the Evoroot's door, and Gregan's Bait draws him off (players'
// recordings: 6 of the 12 people who looted the Evoroot used it). The step names that way as well as the broken wall.
test('Evoroot: the step names the Bait for Miblon as well as the wall (#4102)', { skip }, () => {
	for (const guide of ['forever/alliance/50-60/02-felwood.guide', 'forever/horde/50-60/03-winterspring.guide']) {
		const list = goals(guide);
		const { step } = list[at(list, 'collect 11242', (g) => g.t === 'collect' && g.item === 11242)];
		assert.match([].concat(step.note || []).join(' '), /front door/, guide);
	}
});


// #3992 (Liquidor, 0.4.2.2): Garments of the Light counts only Lesser Heal (Rank 2); a priest reached Guard Roberts
// without it. The Garments accepts whose step trains nobody say to learn it from the giver, a priest trainer.
test('Garments quests: the accept says to learn Lesser Heal (Rank 2) from the giver (#3992)', { skip }, () => {
	for (const [guide, q] of [['forever/alliance/human/01-elwynn-forest.guide', 5624], ['forever/alliance/nightelf/01-teldrassil.guide', 5621], ['forever/horde/troll/01-durotar.guide', 5648]]) {
		const list = goals(guide);
		const { step } = list[at(list, `accept ${q}`, is('accept', q))];
		assert.match([].concat(step.note || []).join(' '), /counts only/, guide);
	}
});


// #3192 (PierreAnken): Stinky Ignatz offered nothing at 35; nobody took Stinky's Escape below 36 in the recordings.
// #3347 (Cobra), #2755 (Gindry): Get Me Out of Here!'s six attackers are said up front, and a player who skips the
// escort is not sent to Hornizz for its hand-in.
test('Dustwallow & Desolace: Stinky from 36, the escort\'s heads-up and Hornizz only with the escort done (#3192, #3347, #2755)', { skip }, () => {
	const stinky = compiled('forever/horde/30-40/04-dustwallow-marsh.guide').steps.find((st) => st.goals.some(is('accept', 1270)));
	assert.equal(levelFrom(stinky), 36);
	for (const file of ['forever/horde/30-40/04-dustwallow-marsh.guide', 'forever/alliance/30-40/06b-desolace.guide']) {
		const { steps } = compiled(file);
		const escort = steps.find((st) => st.goals.some(is('accept', 6132)));
		assert.match([escort.note, escort.tip].flat().filter(Boolean).join(' '), /six centaurs attack during the escort/, file);
		const hornizz = steps.find((st) => st.goals.some(is('turnin', 6132)));
		assert.ok((hornizz.when || []).some((p) => p.k === 'complete' && [].concat(p.q).includes(6132)), `${file}: Hornizz only with the escort done`);
	}
});


// #3385 (Tilman): skipping the kodo-taming step at the Kodo Graveyard skipped Reagents for Reclaimers Inc.'s venom
// too, since both were in one step. A skip only touches its own quest (Fitz, 22 Nov): an escort or a taming, the
// work a player may skip on its own, has a step of its own, with no other quest's work beside it.
test('an escort or taming has a step of its own, so skipping it skips no other quest (#3385)', { skip }, () => {
	const WORK = new Set(['complete', 'kill', 'collect', 'use', 'interact', 'talk', 'explore', 'cast']);
	for (const [file, quest] of [
		['forever/alliance/30-40/02-desolace.guide', 5561], // Kodo Roundup
		['forever/alliance/03-darkshore-return.guide', 945], // Therylune's Escape
		['forever/alliance/03-darkshore-return.guide', 994], // Escape Through Force (Volcor)
		['forever/alliance/30-40/04b-stranglethorn-vale.guide', 97331], // Zimmix's Great Escape
		['forever/horde/30-40/03-stranglethorn-vale.guide', 97331],
		['forever/horde/07-ashenvale.guide', 6482], // Freedom to Ruul
		['forever/horde/07-ashenvale.guide', 4904], // Free at Last
		['forever/horde/07-ashenvale.guide', 4770], // Homeward Bound
	]) {
		const steps = compiled(file).steps.filter((st) => st.goals.some((g) => g.quest === quest && WORK.has(g.t)));
		assert.ok(steps.length > 0, `${file}: ${quest} is worked`);
		for (const st of steps) {
			const others = st.goals.filter((g) => WORK.has(g.t) && g.quest != null && g.quest !== quest && !g.optional);
			assert.deepEqual(others.map((g) => `${g.t} ${g.quest}`), [], `${file} "${st.title}": only ${quest}'s work`);
		}
	}
});


// #3858 (gidi_, 0.4.2.2) and the sweep #3859: a leveling guide opened fresh (no quest history, at its level, in its
// zone) sent the player out of the zone it is named for, to the carried errands and stops on the way that are there
// for players coming from the guides before it (Horde Feralas & Tanaris: the second Stranglethorn visit, the Swamp
// of Sorrows, the Undercity and Orgrimmar). Those stops now jump, for a player holding none of the quests the guide
// hands in from earlier guides, to the guide's first step in its own zone; a player carrying them keeps the route.
const FRESH_OPEN = [
	'forever/horde/04-the-barrens.guide',
	'forever/horde/30-40/02-thousand-needles.guide',
	'forever/horde/30-40/04-dustwallow-marsh.guide',
	'forever/horde/40-50/02-feralas.guide',
	'forever/horde/40-50/03-feralas.guide',
	'forever/alliance/06-ashenvale.guide',
	'forever/alliance/40-50/07-un-goro-crater.guide',
	'forever/alliance/50-60/04-western-plaguelands.guide',
];

for (const guide of FRESH_OPEN) {
	test(`#3859: ${guide} opened with none of its carried quests jumps to its own zone`, { skip }, () => {
		const g = compiled(guide);
		const jumps = g.steps.flatMap((s, i) => (s.skipto || []).map((k) => ({ i, k })));
		assert.ok(jumps.length, 'the stops before the zone carry a jump');
		assert.ok(g.steps[0].skipto && g.steps[0].skipto.length, 'the first step carries one');
		for (const { i, k } of jumps) {
			assert.ok(k.when.k === 'onquest' && k.when.neg, `step ${i + 1}: jumps only while none of the carried quests is in the log`);
			const to = g.steps.findIndex((s) => s.label === k.to);
			assert.ok(to > i, `step ${i + 1}: the jump goes forward`);
			assert.ok(g.steps[to].goals.some((x) => x.map === g.zone), `step ${i + 1}: it lands in ${g.zoneName}`);
			const handed = new Set(g.steps.flatMap((s) => s.goals.filter((x) => x.t === 'turnin').map((x) => x.quest)));
			assert.ok([].concat(k.when.q).every((q) => handed.has(q)), `step ${i + 1}: every quest it waits on is handed in by this guide`);
		}
	});
}


// The sweep's last two (#3859): Hillsbrad Foothills 30-40 (Horde) and Duskwood & Redridge (Alliance) open on the
// previous guide's road (Camp Taurajo, the Crossroads and Orgrimmar; Stormwind and Elwynn). Their openings carry
// quests the chain takes on, so a jump on "none of the carried quests" cut them for chain players too. They jump, for
// a player who has not handed in the previous guide's last quest, to the guide's first step in its own zone.
const FRESH_AFTER = [
	{ guide: 'forever/horde/30-40/01-hillsbrad-foothills.guide', before: 'forever/horde/07-ashenvale.guide', quest: 1153 },
	{ guide: 'forever/alliance/04-redridge-mountains.guide', before: 'forever/alliance/06-ashenvale.guide', quest: 1075 },
];

for (const { guide, before, quest } of FRESH_AFTER) {
	test(`#3859: ${guide} opened without the previous guide's last hand-in jumps to its own zone`, { skip }, () => {
		const g = compiled(guide);
		const prev = compiled(before);
		assert.equal(prev.next, g.id, `${before} leads into it`);
		const last = prev.steps.flatMap((s) => s.goals.filter((x) => x.t === 'turnin').map((x) => x.quest)).pop();
		assert.equal(last, quest, `${quest} is the previous guide's last hand-in`);
		const jumps = g.steps.flatMap((s, i) => (s.skipto || []).map((k) => ({ i, k })));
		const first = g.steps.findIndex((s) => !s.when);
		assert.ok(jumps.some(({ i }) => i === first), `the first step every character reaches carries a jump (step ${first + 1})`);
		for (const { i, k } of jumps) {
			assert.ok(k.when.k === 'turnedin' && k.when.neg && [].concat(k.when.q).includes(quest), `step ${i + 1}: jumps only without ${quest} handed in`);
			const to = g.steps.findIndex((s) => s.label === k.to);
			assert.ok(to > i, `step ${i + 1}: the jump goes forward`);
			assert.ok(g.steps[to].goals.some((x) => x.map === g.zone) || g.steps[to].zone === g.zone, `step ${i + 1}: it lands in ${g.zoneName}`);
		}
	});
}


test('#3859: Hillsbrad Foothills 30-40 (Horde) opened fresh starts in Tarren Mill; off the previous guide it keeps the Barrens road', { skip }, () => {
	const pack = buildSimPack(allGuides().filter((f) => f.startsWith('forever/horde/')));
	try {
		const g = pack.guides.find((x) => x.id === 'forever/horde/30-40/01-hillsbrad-foothills');
		const first = (setup) => {
			const [out] = playGuide(pack, g, {
				race: 'Orc', faction: 'Horde', cls: 'WARRIOR', before: `w.moveTo(1424, 62.0, 20.0)\n${setup}`,
				script: `stub.advance(11)
local E = Polestar.Engine
local i = E.GetStepIndex()
local maps = {}
for _, x in ipairs(E.GetGuide().steps[i].goals) do if x.map then maps[#maps + 1] = x.map end end
emit({ i = i, title = E.GetGuide().steps[i].title, maps = maps })`,
			});
			return out;
		};
		const fresh = first('');
		assert.equal(fresh.title, 'Tarren Mill', `a fresh open starts in Tarren Mill: ${JSON.stringify(fresh)}`);
		const chain = first('w.complete({ 1153 })');
		assert.notEqual(chain.title, 'Tarren Mill', `off the previous guide the opening stays: ${JSON.stringify(chain)}`);
	} finally {
		pack.dispose();
	}
});


// #3578 (Soggy, 0.4.2.1): "Kill Alshirr Banebreath (rare) for Jadefire Felbind": the rare drops it most often but is
// often not there, and every Jadefire satyr drops it (23%). A rare that tops an item's droppers gives way to the
// common ones whenever one of them drops it at 5% or more; the same held for Rackmore's Golden Key (the Slitherblade
// naga), the Ironfur Liver (the Ironfur bears) and the Thunder Lizard Horn (the thunder lizards).
test('#3578: a collect a rare and common mobs both drop leads to the common mobs', { skip }, () => {
	const cases = [
		['forever/alliance/50-60/04-western-plaguelands.guide', 11674, 14340],
		['forever/alliance/30-40/02-desolace.guide', 15881, 14229],
		['forever/horde/30-40/02-thousand-needles.guide', 15881, 14229],
	];
	for (const [guide, item, rare] of cases) {
		const list = goals(guide);
		const g = list[at(list, `collect ${item}`, (x) => x.t === 'collect' && x.item === item)].goal;
		assert.notEqual(g.fromId, rare, `${guide}: item ${item} is not named after the rare`);
	}
});


// #2749 (Liquidor): each start's campfire offers a Camping 101 for every profession the character knows, but the
// guides took only those whose trainer stood on a stop the route already made. Now every one the campfire gives (the
// quest data's Camping 101s of that giver and side, Cooking aside) is accepted in its start guide in a `when skill`
// step, and handed in, in that guide or the next one of its chain, in a `when onquest` step at its trainer: a player
// without the profession never sees either, one with it gets the trip to the trainer. In Dun Morogh two Ironforge
// trainers give their own (Alchemy, Enchanting); on Zephras Isle the Strange Hermit gives the engineers'.
test('#2749: every Camping 101 a start campfire gives is taken in a `when skill` step and handed in on the way on', { skip }, () => {
	const SIDE = { Alliance: 77n | (1n << 32n), Horde: 178n | (1n << 33n) };
	const starts = [
		['forever/alliance/human/01-elwynn-forest.guide', 263399, 'Alliance', ['forever/alliance/02-westfall.guide'], []],
		['forever/alliance/dwarf/01-dun-morogh.guide', 265813, 'Alliance', [], [96045, 96059]],
		['forever/alliance/gnome/01-dun-morogh.guide', 265813, 'Alliance', [], [96045, 96059]],
		['forever/alliance/nightelf/01-teldrassil.guide', 265811, 'Alliance', ['forever/alliance/nightelf/02-darkshore.guide'], []],
		['forever/alliance/skyborne/01-zephras-isle.guide', 263664, 'Alliance', [], [98285]],
		['forever/horde/orc/01-durotar.guide', 265809, 'Horde', ['forever/horde/03-silverpine-forest.guide'], []],
		['forever/horde/troll/01-durotar.guide', 265809, 'Horde', ['forever/horde/03-silverpine-forest.guide'], []],
		['forever/horde/tauren/01-mulgore.guide', 265810, 'Horde', [], []],
		['forever/horde/undead/01-tirisfal-glades.guide', 265812, 'Horde', ['forever/horde/03-silverpine-forest.guide'], []],
		['forever/horde/skyborne/01-zephras-isle.guide', 263664, 'Horde', [], [98285]],
	];
	compiled(starts[0][0]);
	const when = (step) => [].concat(step.when || []);
	for (const [guide, camp, side, later, own] of starts) {
		const offered = Object.values(refData().quests).filter((q) => /^Camping 101: /.test(q.title) && !/Cooking/.test(q.title)
			&& (q.start?.npc || []).includes(camp) && (q.races == null || (BigInt(q.races) & SIDE[side]) !== 0n)).map((q) => q.id);
		assert.ok(offered.length >= 9, `${guide}: the campfire's professions (${offered.length})`);
		const list = goals(guide);
		const after = later.flatMap((g) => goals(g));
		for (const q of [...offered, ...own]) {
			const take = list.findIndex(({ goal }) => goal.t === 'accept' && goal.quest === q);
			assert.ok(take >= 0, `${guide}: accept ${q} (${refData().quests[q].title})`);
			assert.ok(when(list[take].step).some((w) => w.k === 'skill' && !w.neg), `${guide}: ${q} only with the profession`);
			const give = [...list.slice(take + 1), ...after].find(({ goal }) => goal.t === 'turnin' && goal.quest === q);
			assert.ok(give, `${guide}: ${q} is handed in later in the guide or the next one`);
			assert.ok(when(give.step).some((w) => w.k === 'onquest' && !w.neg && [].concat(w.q).includes(q)), `${guide}: ${q}'s hand-in only with the quest in the log`);
			assert.ok((refData().quests[q].end?.npc || []).includes(give.goal.npc), `${guide}: ${q} goes to its trainer (${give.goal.npcName})`);
		}
	}
});


// #3046 (Nostaroi): A Matter of Time's Temporal Displacer had one pin (45.1,62.3), though the parasites come out at
// every grain silo of Andorhal. Both sides now search four silos on the north side of town (the Temporal Parasite's
// spawn points there, where most players drew them out in their recordings) with the displacer and the kill, and
// no other goal of the step is pulled onto that circuit.
test('#3046 A Matter of Time: the Temporal Displacer and its parasites search four silos, nothing else moves there', { skip }, () => {
	const silos = [[45.15, 62.28], [46.38, 62.33], [47.83, 63.45], [48.45, 62.81]];
	for (const guide of ['forever/alliance/50-60/04-western-plaguelands.guide', 'forever/horde/50-60/05-eastern-plaguelands.guide']) {
		const list = goals(guide);
		const use = list[at(list, 'use 12627', (g) => g.t === 'use' && g.item === 12627)];
		const kill = list[at(list, 'kill 10717', (g) => g.t === 'kill' && g.npc === 10717)];
		assert.equal(use.s, kill.s, `${guide}: one step`);
		for (const { goal } of [use, kill]) {
			assert.equal(goal.map, 1422, `${guide}: ${goal.t} in Western Plaguelands`);
			assert.deepEqual((goal.spots || []).map(({ x, y }) => [x, y]), silos, `${guide}: ${goal.t} searches the four silos in order`);
		}
		for (const { goal } of list.filter((g) => g.s === use.s && g.goal !== use.goal && g.goal !== kill.goal)) {
			assert.ok(!(goal.spots || []).some(({ x, y }) => silos.some(([sx, sy]) => sx === x && sy === y)), `${guide}: ${goal.t} ${goal.npc || goal.item || goal.quest} keeps its own place`);
		}
	}
});


// Found while fixing #4863: these points were the game map's own numbers (the live frame), typed with no frame, so the
// guides read them in the Era frame. On Stormwind, the Eastern Plaguelands and Mulgore the two frames differ, and the
// arrows ended 90 to 460 yd from the place. Each point is now where our data has its NPC, object or objective, in the
// live frame, and must lie within 15 yd of that spawn. (Two other suspects of the sweep, Mulgore's Winterhoof Water Well
// and Kyle the Frenzied, are right as typed or match neither frame: left as they are.)
const FRAME_CASES = [
	['forever/reputation/argent-dawn.guide', 'the Valor Tokens at Quartermaster Miranda Breechlock', (g) => g.t === 'collect' && g.item === 12844, 2, ['npcs', 11536]],
	['forever/alliance/02-westfall.guide', 'Camping 101: Mining at Gelman Stonehand', (g) => g.t === 'complete' && g.quest === 97923, 1, ['npcs', 5513]],
	['forever/alliance/02-westfall.guide', 'Camping 101: Engineering at Sprite Jumpsprocket', (g) => g.t === 'complete' && g.quest === 97918, 1, ['npcs', 11026]],
	['forever/alliance/02-westfall.guide', 'Camping 101: Enchanting at Betty Quin', (g) => g.t === 'complete' && g.quest === 97917, 1, ['npcs', 11068]],
	['forever/alliance/06-wetlands.guide', "the Stockade's way in at Warden Thelwater", (g) => g.t === 'enter' && g.location === 'The Stockade', 1, ['npcs', 1719]],
	['forever/class/shaman/call-of-earth-horde.guide', "Kodo Rock's Earth Sapta at the Minor Manifestation of Earth", (g) => g.t === 'use' && g.item === 6635 && g.map === 1412, 1, ['npcs', 5891]],
];

for (const [guide, what, pred, count, [kind, id]] of FRAME_CASES) test(`${guide}: ${what}: the point is read in the game map's frame (#4863's sweep)`, { skip }, () => {
	const found = goals(guide).filter(({ goal }) => pred(goal));
	assert.equal(found.length, count, `${count} such goal(s)`);
	const { point } = makeProjector(refData().mapFrames);
	// A compiled goal's point is in the Era frame with `f: "e"` (typed in the guide), else in the live frame.
	const where = (g) => point(g.map, g.x, g.y, g.f === 'e' ? null : 'l');
	for (const { goal, s } of found) {
		const spawn = refData()[kind][id].spawns[goal.map];
		assert.ok(spawn, `${kind} ${id} has spawns on map ${goal.map}`);
		const yd = Math.min(...spawn.pts.map(([x, y]) => dist(where(goal), point(goal.map, x, y, spawn.f === 'e' ? null : 'l'))));
		assert.ok(yd <= 15, `step ${s}: within 15 yd of ${kind} ${id} (${yd.toFixed(0)} yd)`);
	}
});


// #4178 (mgbagwojuanya, 0.4.2.2): Grant's Shield (79362) and Silvia's Sword (79363), Forever's Duskwood quests from the
// Lost Knights' and Lost Defenders' drops, were in no guide. Both are open to every Alliance race and class (forever-db
// corrections) and only Sirra Von'Indi (268) in Darkshire takes them; the merged data also named Bath'rah the
// Windwatcher (6176), the Shaman chain's npc in Alterac, as their giver and ender. The route takes both (route-fixes
// include): taken on the Duskwood loops and handed to Sirra after. The guides change when Forge next builds.
test("Duskwood (#4178): Grant's Shield and Silvia's Sword are taken in Duskwood and handed to Sirra Von'Indi", { skip }, () => {
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	for (const q of [79362, 79363]) {
		assert.ok(rf.overrides.include.some((s) => s.q === q && s.issue === '#4178'), `an include record for ${q}`);
		assert.ok(!rf.overrides.skip.some((s) => s.q === q), `no skip record for ${q}`);
	}
	const duskwood = ['04-redridge-mountains', '05-duskwood', '07-thousand-needles'].flatMap((g) => goals(`forever/alliance/${g}.guide`));
	for (const q of [79362, 79363]) {
		const acc = at(duskwood, `accept ${q}`, is('accept', q));
		const tin = at(duskwood, `turnin ${q}`, is('turnin', q));
		assert.ok(acc < tin, `${q} is taken before it is handed in`);
		assert.equal(duskwood[tin].goal.npc, 268, `${q} is handed to Sirra Von'Indi`);
	}
});


// #4750 (Fyurie, 0.4.3.1, Feralas): Nearest Repair Vendor led to Quartermaster Valdane at the Twin Colossals, and
// there was no such NPC. He and the Duskwood, Ashenvale and Hinterlands quartermasters stand in the Nightmare Incursion camps
// whose Field Captains no recording shows on Forever, and none has a recorded merchant window. The corrections clear
// their roles; the built data carries it from the next data build on, so only the record is checked here.
test('#4750: the Nightmare Incursion quartermasters (222684-222687) are no repairers or vendors', () => {
	for (const id of [222684, 222685, 222686, 222687]) {
		assert.deepEqual(((loadCorrections().npcs[id] || {}).set || {}).roles, [], `the correction clears npc ${id}'s roles`);
	}
});


// Follow-up to #3309 (0.4.3): Defenders of Darrowshire's talk line had no place, so on Corin's Crossing's step its
// arrow took the first spot a spirit was seen at, 57.3,33.7 in the north-east, and said Arrived there. The spirits
// are freed in Corin's Crossing, among the Gibbering Ghouls (data/places.json darrowshire-spirits-corins-crossing),
// and the line says where they come from (data/guide-fixes.json darrowshire-spirits-rise-from-kills-note).
test('#3309 follow-up: Defenders of Darrowshire\'s spirits are freed in Corin\'s Crossing, and the line says they rise from the kills', () => {
	const read = (file) => JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', file), 'utf8'));
	const place = read('places.json').places.find((p) => p.quest === 5211 && p.objective === 1);
	assert.ok(place, 'data/places.json places Defenders of Darrowshire objective 1');
	assert.equal(place.at.map, 1423, 'in the Eastern Plaguelands');
	assert.equal(place.at.frame, 'live', 'in the live frame, as the goto of the step (52.3,58.2 live) and the spots of its kill lines');
	assert.ok(Math.hypot(place.at.x - 52.3, place.at.y - 58.2) < 3, `in Corin's Crossing, by the step's goto (${place.at.x},${place.at.y})`);
	const fix = read('guide-fixes.json').fixes.find((f) => f.at && f.at.quest === 5211 && f.at.goal === 'objective' && f.at.objective === 1 && f.goalNote);
	assert.ok(fix, 'data/guide-fixes.json notes the talk line');
	for (const mob of ['Cannibal Ghoul', 'Gibbering Ghoul', 'Diseased Flayer']) assert.match(fix.goalNote, new RegExp(mob), `the note names the ${mob}`);
});


// #5004 (YamanNekon, in game): quest 600's Singing Blue Crystals had no point of their own, so the arrow took one of the
// item's droppers, Foreman Cozzle on the Lake Nazferiti shore (42.6,18.4), where no crystals drop. They drop from the
// Venture Co. Strip Miners, Surveyors, Foremen and Tinkerers at the Crystalvein Mine (places.json
// 5004-venture-co-singing-blue-crystals).
for (const STV of ['forever/alliance/40-50/01-stranglethorn-vale.guide', 'forever/horde/40-50/01-stranglethorn-vale.guide']) test(`${STV}: YamanNekon's report: the Singing Blue Crystals are collected at the Crystalvein Mine (#5004)`, { skip }, () => {
	const list = goals(STV);
	const { goal } = list[at(list, 'collect 3917 (Singing Blue Crystal)', (g) => g.t === 'collect' && g.item === 3917)];
	assert.ok(yards(goal, { map: 1434, x: 41.7, y: 43.9 }) < 60, `at the Venture Co. camp (${goal.x},${goal.y})`);
});


// #5420 (noktulo, Orc Shaman 16): the Horde Silverpine guide's `accept 440 -- Magistrate Sevren in Brill, ...`
// read as if Sevren gives The Engraved Ring, but High Executor Hadrec (1952) gives it at the Sepulcher and Sevren
// (1499) only takes it. Every accept of 440 names Hadrec in its note: the line's own, or, in a generated guide,
// a data/guide-fixes.json goalNote record for that guide that writes it there on the next build.
test('every accept of The Engraved Ring names High Executor Hadrec, who gives it (#5420)', () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	const wrong = [];
	for (const file of allGuides()) {
		const id = file.replace(/\.guide$/, '');
		for (const line of fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8').split('\n')) {
			const m = /^\s+accept 440\b[^-]*(?:--\s*(.*))?$/.exec(line);
			if (!m) continue;
			const rec = fixes.find((r) => r.at && r.at.quest === 440 && r.at.goal === 'accept' && (!r.at.guide || r.at.guide === id) && typeof r.goalNote === 'string');
			const note = rec ? rec.goalNote : m[1] || '';
			if (!note.startsWith('High Executor Hadrec')) wrong.push(`${file}: ${note}`);
		}
	}
	assert.deepEqual(wrong, []);
});


// The OOX robots (Fitz, 0.4.5): Find OOX-…! starts from a distress beacon, a rare drop, and the robot's step holds only
// a player on that quest (`when onquest <beacon quest>,<escort>`). Its goals were all `optional`, and a step of optional
// goals only is done at once, so a player holding the quest was never led to the robot: the route went straight past
// it. A player on the beacon's quest who reaches the robot's step stays there, the robot's hand-in the live goal; the
// escort's own step holds them the same way, and the Booty Bay reward and the Ship Schedule hand-in hold the player who
// carries them. Without the quest the steps are passed as before.
const OOX_STEPS = [
	{ guide: 'forever/alliance/40-50/03-feralas.guide', quest: 2766, faction: 'Alliance' },
	{ guide: 'forever/alliance/40-50/05-the-hinterlands.guide', quest: 485, faction: 'Alliance' },
	{ guide: 'forever/alliance/40-50/05-the-hinterlands.guide', quest: 2767, faction: 'Alliance', complete: true },
	{ guide: 'forever/alliance/40-50/05-the-hinterlands.guide', quest: 836, faction: 'Alliance', complete: true },
	{ guide: 'forever/alliance/40-50/04-tanaris.guide', quest: 2876, faction: 'Alliance' },
	{ guide: 'forever/horde/40-50/02-feralas.guide', quest: 2766, faction: 'Horde' },
	{ guide: 'forever/horde/40-50/04-tanaris.guide', quest: 351, faction: 'Horde' },
	{ guide: 'forever/horde/40-50/05-the-hinterlands.guide', quest: 485, faction: 'Horde' },
];

for (const { guide, quest, faction, complete } of OOX_STEPS) {
	test(`${guide}: a player holding ${quest} is led to its hand-in, not passed by (OOX robots)`, { skip }, (t) => {
		const list = goals(guide);
		const hand = list[at(list, `turnin ${quest}`, is('turnin', quest))];
		assert.ok(holdsQuest(hand.step, quest), `the hand-in's step holds only a player with ${quest}`);
		const missing = missingInData(guide);
		if (missing.length) return t.skip(`this data lacks what ${guide} names (${missing[0].message.replace(/;.*$/, '')}, ${missing.length} lines): the Engine cannot open it`);
		const who = faction === 'Alliance'
			? { race: 'Human', raceName: 'Human', faction, cls: 'WARRIOR', className: 'Warrior', level: 50 }
			: { race: 'Orc', raceName: 'Orc', faction, cls: 'WARRIOR', className: 'Warrior', level: 50 };
		const live = (held) => engineRun(guide, who, {
			before: held ? `w.onQuest(${quest}, {})${complete ? `; w.finish(${quest})` : ''}` : '',
			script: `E.SkipUpTo(${hand.s}); stub.advance(1)
				local s = E.GetLiveStep(); local v = s and E.GetStepView(s); local g = v and v.current and v.goals[v.current]
				emit({ s = s or 0, t = g and g.t or "", q = g and g.quest or 0 })`,
		});
		assert.deepEqual(live(true), { s: hand.s, t: 'turnin', q: quest }, `with ${quest} in the log: its hand-in at step ${hand.s} is the live goal`);
		const off = live(false);
		assert.ok(off.s === 0 || off.s > hand.s, `without it: the step is passed (0: the guide is done) (${JSON.stringify(off)})`);
	});
}


// #5434 (winsys) leftovers: the levelling guides' Timbermaw tips sent players to grind reputation ("the reputation
// guide gets you there"), and that guide held a level-53 player at Winterfall Village's level 58 before its
// level-53 Unfriendly to Neutral grind. A levelling route's tip never sends the player to a reputation guide, and
// the grind to Neutral comes before the level-58 village.
test('#5434: levelling tips never send the player to grind reputation', { skip }, () => {
	const found = [];
	for (const guide of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		for (const step of compiled(guide).steps) {
			if (/reputation guide/i.test(step.note || '')) found.push(`${guide}: ${step.title}`);
		}
	}
	assert.deepEqual([...new Set(found)], []);
});


// #5142 (Dee, Winterspring, Felwood, Tanaris & Un'Goro): the Gaeriyan step had the player drink the Videre Elixir
// at Gadgetzan's graveyard though the elixir and Meet at the Grave come from the previous guide's Feralas visit; a
// player who opened this guide without them was sent to drink an elixir they never had. Every step that turns in
// Meet at the Grave holds only a player on it, as the Horde's Silithus guide does.
test('Meet at the Grave: the Videre Elixir step holds only a player on the quest (#5142)', { skip }, () => {
	const found = [];
	for (const guide of allGuides()) {
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
		if (!/^\s+turnin 3912\b/m.test(text)) continue;
		for (const { step, goal } of goals(guide)) {
			if (goal.t !== 'turnin' || goal.quest !== 3912) continue;
			found.push(guide);
			assert.ok(holdsQuest(step, 3912), `${guide}: "${step.title}" waits for Meet at the Grave in the log`);
		}
	}
	assert.ok(found.length >= 2, `both factions' Gaeriyan steps are checked (${found.join(', ')})`);
});


// #5517: the Gadgetzan tip tells players to buy a Mithril Casing for Chasing A-Me 01, but the route handed in its
// first part (4243) and never took the rest. With the casing in the bags, A-Me 01 takes it (4244) and is escorted
// back to Karna Remtravel (4245), right after the first part's hand-in; without one nothing waits.
for (const guide of ['forever/horde/50-60/01-un-goro-crater.guide', 'forever/alliance/50-60/03-winterspring.guide']) {
	test(`#5517: ${guide}: with a Mithril Casing, A-Me 01's casing and escort follow her first part`, { skip }, () => {
		const g = compiled(guide);
		const at = (t, q) => g.steps.findIndex((s) => s.goals.some((x) => x.t === t && x.quest === q));
		const [first, casing, escort] = [at('turnin', 4243), at('accept', 4244), at('accept', 4245)];
		assert.ok(first >= 0 && casing > first && escort > casing, `in order: ${first}, ${casing}, ${escort}`);
		assert.ok((g.steps[casing].when || []).some((p) => p.k === 'has' && !p.neg), 'the casing step holds only a player with the casing');
		assert.ok((g.steps[escort].when || []).some((p) => p.k === 'turnedin' && !p.neg), 'the escort only once the casing is handed in');
		assert.ok(g.steps[escort].goals.some((x) => x.t === 'turnin' && x.quest === 4245), 'handed in to Karna Remtravel');
	});
}

// #3917 (Tripts) and nnybom on Discord: a hundred Scourge and more killed on Sorrow Hill without one Minion's
// Scourgestone. The Scourgestones (12840, 12841, 12843) drop only while the Argent Dawn Commission (12846) is worn,
// and the guides said so only in tips. Every step that hands the Commission over (5401, 5405, 5503) or farms the
// stones asks for it worn (`equip 12846`, kept once worn): required beside required work, so the stones are never
// farmed without it. Never gated on `when !has 12846`: the hand-in puts the trinket in the bags, and that dropped
// the step before it was put on.
test('#3917: every Scourgestone farm and Argent Dawn Commission hand-in asks for the Commission worn', { skip }, () => {
	const STONES = [12840, 12841, 12843];
	const COMMISSION = 12846;
	const seen = new Set();
	for (const guide of allGuides()) {
		if (!/\b(collect 1284[013]|turnin (5401|5405|5503))\b/.test(fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8'))) continue;
		for (const st of compiled(guide).steps) {
			const farms = st.goals.filter((g) => g.t === 'collect' && STONES.includes(g.item));
			const hands = st.goals.filter((g) => g.t === 'turnin' && [5401, 5405, 5503].includes(g.quest));
			if (!farms.length && !hands.length) continue;
			seen.add(guide);
			const where = `${guide} "${st.title}"`;
			const equip = st.goals.find((g) => g.t === 'equip' && g.item === COMMISSION && !g.off);
			assert.ok(equip, `${where}: asks for the Argent Dawn Commission worn`);
			if ([...farms, ...hands].some((g) => !g.optional)) assert.ok(!equip.optional, `${where}: the Commission holds the step beside its required work`);
			for (const h of hands) assert.ok(st.goals.indexOf(equip) > st.goals.indexOf(h), `${where}: put on after the hand-in that gives it`);
			assert.ok(!(st.when || []).some((p) => p.k === 'has' && p.neg && p.item === COMMISSION), `${where}: not dropped once the trinket is in the bags`);
		}
	}
	for (const guide of ['forever/alliance/50-60/04-western-plaguelands.guide', 'forever/horde/50-60/04-azshara.guide', 'forever/horde/50-60/05-eastern-plaguelands.guide', 'forever/class/paladin/holy-mightstone.guide', 'forever/reputation/argent-dawn.guide']) {
		assert.ok(seen.has(guide), `${guide}: its Commission or Scourgestone steps are checked`);
	}
});
