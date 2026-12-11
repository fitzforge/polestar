'use strict';
// Player-reported guide fixes for Alliance 30-60 leveling guides.
// Shared helpers: tests/helpers/guides-reported.js.

const { describe, test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { DATA } = require('../tools/lib/paths');
const { runAddon } = require('./helpers/lua');
const { writeTestPack } = require('./helpers/dsl');
const { buildSimPack, playGuide, SIMULATE } = require('../tools/lib/playtest');
const {
	skip,
	DWARF_DUN_MOROGH,
	ASHENVALE,
	compiled,
	goals,
	allGuides,
	at,
	is,
	levelFrom,
	holdsQuest,
	located,
	everyone,
	forClass,
	yards,
	engineRun,
	REDRIDGE,
	HILLSBRAD_ALLIANCE,
	ASHENVALE_30,
	ARATHI,
	DARKSHORE_RETURN,
	darkshoreBoth,
	THOUSAND_NEEDLES,
	WETLANDS,
	collects,
	BADLANDS,
	UN_GORO_ALLIANCE,
	forRaceOf,
	routes,
	where,
	stepTips,
	required,
	whenQuestOf,
	refData,
} = require('./helpers/guides-reported');

// Bennistrov's report (#1521): "FP horde town when playing alliance character". Alliance 30-40's walk east from
// Highperch to the Mirage Raceway pointed at 46.9,48.5, the foot of Freewind Post's lift (the Horde camp on the
// mesa), though the step's tip says to keep clear of it. The point is in the canyon north of the mesa (46.3,40.9,
// on the walking route from Highperch; ~300 yd from the camp), and no Thousand Needles goal of the guide is near it.
test('forever/alliance/30-40/03-ashenvale.guide: the walk east from Highperch keeps away from Freewind Post (#1521)', { skip }, () => {
	const list = goals('forever/alliance/30-40/03-ashenvale.guide');
	const near = list.filter(({ goal }) => goal.map === 1441 && Math.hypot(goal.x - 46.9, goal.y - 48.5) < 4);
	assert.deepEqual(near.map(({ goal }) => `${goal.t} ${goal.x},${goal.y}`), [], 'nothing at the Freewind Post lift');
	const { goal } = list.find(({ goal }) => goal.t === 'goto' && goal.map === 1441 && /canyons east of/.test(goal.text));
	assert.ok(Math.hypot(goal.x - 46.3, goal.y - 40.9) < 0.5, `in the canyon north of the mesa (${goal.x},${goal.y})`);
});


// The offer audit (#1116): Glorin Steelbrow offers Lightforge Ingots only after
// The Lost Ingots (324), which the 20-30 route never does, and our data had
// made it exclusive with 324 instead. Calor (#1114) offers Worgen in the Woods
// from level 23, a level above where the route reaches Darkshire.
test('Offer audit (#1116, #1114): Lightforge Ingots only after The Lost Ingots, and a level 23 gate before Worgen in the Woods', { skip }, () => {
	for (const guide of [ASHENVALE, WETLANDS, THOUSAND_NEEDLES]) {
		const list = goals(guide);
		const take = list.findIndex(({ goal }) => goal.quest === 526);
		if (take < 0) continue;
		assert.ok(at(list, `${guide}: turnin 324`, is('turnin', 324)) < take, `${guide}: Lightforge Ingots comes after The Lost Ingots is handed in`);
	}
	for (const guide of [ASHENVALE, WETLANDS, THOUSAND_NEEDLES, HILLSBRAD_ALLIANCE]) {
		// Taken on 06-wetlands' last Menethil stop, handed to Howin there or on a guide after it.
		const chain = guide === HILLSBRAD_ALLIANCE ? [WETLANDS, THOUSAND_NEEDLES, HILLSBRAD_ALLIANCE] : [guide];
		const list = chain.flatMap((g) => goals(g));
		const give = list.findIndex(({ goal }) => is('turnin', 98240)(goal));
		if (give >= 0) assert.ok(list.slice(0, give).some(({ goal }) => is('accept', 98240)(goal)), `${guide}: Crimson Crate Delivery is handed in only after it is taken`);
	}
	// Darkshire's visits open 04-redridge-mountains since the Alliance 20-30 re-order (Duskwood's first loop, then
	// Redridge's first pass): the gate and the accept are read where the accept is.
	const duskwood = ['forever/alliance/04-redridge-mountains.guide', 'forever/alliance/05-duskwood.guide'].map((g) => goals(g)).find((l) => l.some(({ goal }) => is('accept', 173)(goal)));
	const worgen = at(duskwood, 'accept 173', is('accept', 173));
	assert.ok(duskwood.slice(0, worgen).some(({ goal }) => goal.t === 'level' && goal.level >= 23), 'a level 23 gate comes before Worgen in the Woods');
	// The gate holds back only Calor's accept: it is the goal right before it, in its step, and the
	// accept comes on the second Darkshire visit (Sirra Von'Indi's hand-in), not the first.
	assert.ok(duskwood[worgen - 1].goal.t === 'level' && duskwood[worgen - 1].s === duskwood[worgen].s, 'the level 23 gate is the goal right before accept 173, in its step');
	assert.ok(at(duskwood, 'turnin 96139', is('turnin', 96139)) < worgen, 'Worgen in the Woods is taken on the second Darkshire visit');
});

test(`forever/alliance/40-50/05-the-hinterlands.guide: Mokk's heart waits for Unbagwa's ritual, its hand-in done (#2561 sweep)`, { skip }, () => {
	const { steps } = compiled('forever/alliance/40-50/05-the-hinterlands.guide');
	const ritual = steps.findIndex((st) => st.goals.some(is('turnin', 349)));
	const heart = steps.findIndex((st) => st.goals.some((g) => g.t === 'collect' && g.item === 2797));
	assert.ok(heart > ritual, 'the heart comes after the fangs are handed in');
	assert.ok((steps[heart].when || []).some((p) => p.k === 'turnedin' && !p.neg && [].concat(p.q).includes(349)), 'and only once Unbagwa has them: Mokk comes from his ritual');
});

// #3974 follow-up: Scholomance (5533) needs level 55; the level model reached its accept on 04-western-plaguelands'
// third Chillwind Camp stop at 54.93 in 21 of 28 Alliance runs (refused). A level 55 hold sits right before the
// accept in the same step, after the stop's hand-ins, so no player is sent to Valorfist below 55.
test('forever/alliance/50-60/04-western-plaguelands.guide: Scholomance waits for level 55 at its accept (#3974)', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const take = at(list, 'accept 5533', is('accept', 5533));
	const gate = list.slice(0, take).findLastIndex(({ goal, s }) => s === list[take].s && goal.t === 'level');
	assert.ok(gate >= 0, 'a level goal before the accept, in the same step');
	assert.ok(list[gate].goal.level >= refData().quests[5533].minLevel, `level ${list[gate].goal.level} >= the quest's minimum ${refData().quests[5533].minLevel}`);
	assert.equal(list[take + 1]?.goal.t === 'turnin' && list[take + 1].goal.quest, 5533, 'handed in on the same visit');
});


test(`${HILLSBRAD_ALLIANCE}: Lou-Saydus's report: Nek'rosh's Gambit, taken after From the Ashes in ${WETLANDS}, is handed in on the Wetlands loop (#225)`, { skip }, () => {
	const needles = goals(WETLANDS);
	assert.equal(needles.findIndex(({ goal }) => is('turnin', 465)(goal)), -1, 'the catapult is not lit in the guide that takes the quest');
	const plans = needles.filter(({ goal }) => is('interact', 98221)(goal));
	assert.equal(plans.length, 4, 'one goal per Attack Plan (#1312)');
	assert.ok(plans.every(located), 'each attack plan has a place');
	const list = goals(HILLSBRAD_ALLIANCE);
	assert.equal(list.findIndex(({ goal }) => is('accept', 98221)(goal)), -1, 'From the Ashes is not taken again');
	at(list, 'turnin 465', is('turnin', 465));
});


// --- Wetlands (julesbruu, #1705): 0.3.6 lit the catapult (465's hand-in) and then sent everyone to the Tattered
// Spellbook for Old Habits (98223), which offered nothing to a solo player who skipped the elite chieftain, with
// neither Nek'rosh's Gambit (465) nor Defeat Nek'rosh (474) in the log. Players' recordings: offered with 465 in the
// log, with 474 in the log, and once after 474's hand-in. Now it is taken before the catapult, and the step shows
// only while 465 or 474 is in the log (the route's gate).
test(`${HILLSBRAD_ALLIANCE}: julesbruu's report: Old Habits is taken while Nek'rosh's Gambit is still in the log, shown only with it or Defeat Nek'rosh in the log (#1705)`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const take = at(list, 'accept 98223', is('accept', 98223));
	assert.ok(take < at(list, 'turnin 465', is('turnin', 465)), 'the spellbook comes before the catapult is lit');
	const when = list[take].step.when || [];
	assert.ok(!when.some((p) => p.k === 'group'), 'not on the group branch: solo players take it too');
	const gate = when.find((p) => p.k === 'onquest' && !p.neg);
	assert.ok(gate, 'the step shows only while a quest of the chain is in the log');
	assert.deepEqual([gate.q].flat().sort((a, b) => a - b), [465, 474], 'Nek\'rosh\'s Gambit or Defeat Nek\'rosh');
	// The hand-in at Menethil holds only players who took the quest, in a step of its own: Red Jack Flint's accept
	// beside it stays for everyone.
	const back = list[at(list, 'turnin 98223', is('turnin', 98223))];
	assert.ok((back.step.when || []).some((p) => p.k === 'onquest' && !p.neg && [p.q].flat().includes(98223)), 'the hand-in step is when onquest 98223');
	assert.ok(!back.step.goals.some((g) => is('accept', 1132)(g)), 'Red Jack Flint is not in the hand-in step');
	assert.ok(list.some(({ step, goal }) => is('accept', 1132)(goal) && !(step.when || []).length), 'Red Jack Flint is taken by everyone');
	let seen = 0;
	for (const guide of allGuides()) seen += goals(guide).filter(({ goal }) => is('accept', 98223)(goal)).length;
	assert.equal(seen, 1, 'taken in one guide');
});


// --- Dun Modr (Fyurie, #1313): Spark of Freedom's Captive Fire Elemental is held at the far west of the Dark Iron
// ruins, among elites (27-30, Balgaras the Foul 34), and the escort walks back out through them; 0.3.5 sent solo
// players in without asking. It is a group quest now; the camp quests on the road stay for everyone.
test(`${HILLSBRAD_ALLIANCE}: Fyurie's report: Spark of Freedom is asked as a group quest; the Dun Modr camp quests are not (#1313)`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const mine = list.filter(({ goal }) => goal.quest === 87491);
	assert.deepEqual(mine.map(({ goal }) => goal.t), ['accept', 'complete', 'turnin'], 'the accept, the escort and the hand-in');
	for (const { step, goal } of mine) assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(87491) && !p.neg), `${goal.t} 87491 is under when group 87491`);
	for (const [t, q] of [['turnin', 472], ['accept', 631]]) {
		const { step } = list[at(list, `${t} ${q}`, is(t, q))];
		assert.ok(!(step.when || []).some((p) => p.k === 'group'), `${t} ${q} is for everyone`);
	}
});


// --- Never seen taken (#1314's pattern; the never-taken sweep, 2026-11-08): Hearts of the Lost turned
// out not to be in the game. Two more Forever quests nobody has been recorded taking or being offered, whose giver
// nobody has ever seen, from another addon's data and the web only, are optional, with a tip to skip them when the
// giver isn't there: every goal of theirs is optional, so nothing in the guide waits on them. (A goal on a step shown
// only with the quest in the log, `when onquest`, never waits for a player without it: #3545's net goals.)
for (const [q, title, giver, files] of [
	[93176, 'My Little Friends', 'Amaryllis Webb', ['forever/alliance/30-40/05-arathi-highlands.guide', 'forever/alliance/40-50/01-stranglethorn-vale.guide']],
]) {
	test(`${title} (${q}): every goal is optional and the accept says to skip it when ${giver} doesn't offer it (#1314)`, { skip }, () => {
		let n = 0;
		for (const file of files) {
			for (const { goal, step } of goals(file).filter(({ goal }) => goal.quest === q)) {
				n++;
				const carried = (step.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(q));
				assert.ok(goal.optional || (carried && goal.t !== 'accept' && goal.t !== 'turnin'), `${file}: ${goal.t} ${q} is optional`);
				if (goal.t === 'accept') assert.match(stepTips(file, new RegExp(`^\\s+accept ${q}\\b`)).join(' '), new RegExp(`${giver} may not be here on Forever: if ${giver} doesn't offer ${title}, skip it\\.`), `${file}: the accept's step says to skip it`);
			}
		}
		assert.ok(n >= 2, `the accept and the hand-in are found (${n})`);
	});
}


// --- Southshore (never-seen check, 2026-11-08): 4 Alliance people passed Barkeep Kelly and none was offered Talk of the
// Town (98463); the guide keeps it, optional at both ends, with a tip to skip it.
test(`Talk of the Town is optional at Southshore and at its Booty Bay hand-in, with a tip to skip it`, { skip }, () => {
	const take = goals(HILLSBRAD_ALLIANCE).filter(({ goal }) => goal.quest === 98463);
	const give = goals('forever/alliance/30-40/04-stranglethorn-vale.guide').filter(({ goal }) => goal.quest === 98463);
	assert.ok(take.length && give.length, 'taken in Southshore, handed in at Booty Bay');
	for (const { goal } of [...take, ...give]) assert.ok(goal.optional, `${goal.t} 98463 is optional`);
	assert.ok([take[0].step.note, take[0].step.tip].flat().filter(Boolean).join(' ').includes('Barkeep Kelly may not offer Talk of the Town'), 'the Southshore step says to skip it');
});

const DESOLACE_SOUTH = 'forever/alliance/30-40/06b-desolace.guide';

test(`${DESOLACE_SOUTH}: the same pattern as #89: Book of the Ancients is taken from Azore on the way to Karnitol's Chest, not on a walk back from it`, { skip }, () => {
	// Review (0.3.6): the first Desolace visit (02) opens the chest beside Azore's tower; the south loop (06b) keeps
	// the chain for a player who loads it without 02, and there Azore still comes before the chest.
	const list = goals(DESOLACE_SOUTH);
	const take = at(list, 'accept 6027 (Book of the Ancients)', is('accept', 6027));
	assert.ok(at(list, 'accept 1454 (Nijel\'s Point)', is('accept', 1454)) < take, 'after Nijel\'s Point');
	assert.ok(take < at(list, "turnin 1454 (Karnitol's Chest)", is('turnin', 1454)), 'before the chest');
});


// --- Flow re-order (2026-11-07, #1106): Alliance Badlands walked from the
// skeleton at Agmond's End west to Lotwil for his quest alone, back to Agmond's
// End for the sweep, and west again for the Lesser Rock Elementals; the
// Indurium flakes were an along list.
test(`${BADLANDS}: flow re-order: Agmond's End swept before Lotwil, Lotwil's elementals in one go, no along steps`, { skip }, () => {
	const list = goals(BADLANDS);
	assert.deepEqual(compiled(BADLANDS).steps.filter((st) => st.along).map((st) => st.title), [], 'no along steps');
	const lotwil = at(list, 'accept 710 (Lotwil)', is('accept', 710));
	assert.ok(at(list, 'Theldurin\'s accept', is('accept', 709)) < lotwil, 'Theldurin\'s accept before Lotwil');
	// Level tidy (0.4.0): the scrap comes from the Dustbelcher Ogres (38-39) on the Dustbowl's west side, where players
	// collect it in their recordings, on the Lesser Rock Elementals step: no walk back to Agmond's End's 41-43 camp.
	const stones = at(list, 'collect 4626 (Small Stone Shard)', (g) => g.t === 'collect' && g.item === 4626);
	assert.ok(stones > lotwil, 'the Small Stone Shards after Lotwil\'s accept');
	assert.ok(list.some(({ goal, s }) => s === list[stones].s && goal.t === 'collect' && goal.item === 7848), 'Ghak\'s Rock Elemental Shards with them');
	assert.ok(list.some(({ goal, s }) => s === list[stones].s && goal.t === 'collect' && goal.quest === 733), 'the scrap on the same Dustbowl step');
	assert.ok(at(list, 'the scrap', (g) => g.t === 'collect' && g.quest === 733) < at(list, 'turnin 733', is('turnin', 733)), 'before Sigrun takes it');
});


// --- Flow re-order (2026-11-07, #1100): Alliance Hillsbrad 30-40 walked
// from the Syndicate camp to a point in north-west Alterac and back to the
// camp for Syndicate Assassins, split Farren's Reassignment from Stormwind Ho!
// by a walk across Southshore, and listed the Syndicate on the way.
test(`${HILLSBRAD_ALLIANCE}: flow re-order: the Syndicate camp once, Reassignment with Stormwind Ho!, no along steps`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const { steps } = compiled(HILLSBRAD_ALLIANCE);
	assert.deepEqual(steps.filter((st) => st.along).map((st) => st.title), [], 'no along steps');
	// Level tidy (0.4.0): the camp (Thieves 33-34, Wizards 34-35) is worked in 30-40/05 at about 37, still in one stop;
	// Magistrate Maleb's quest is taken here, on the Southshore stop, and carried there.
	assert.ok(!list.some(({ goal }) => [505, 510, 511].includes(goal.quest) && !is('accept', 505)(goal)), 'no Syndicate camp at 31-32');
	const arathi = goals(ARATHI);
	const docs = at(arathi, 'accept 510 (Foreboding Plans)', is('accept', 510));
	const kills = arathi.filter(({ goal }) => goal.t === 'kill' && goal.quest === 505);
	assert.ok(kills.length && kills.every(({ s }) => s === arathi[docs].s), 'the Syndicate killed at the camp with the documents');
	assert.ok(!list.some(({ goal }) => goal.t === 'goto' && goal.x === 29.6 && goal.y === 37.5), 'no detour to north-west Alterac');
	assert.equal(list[at(list, 'accept 563', is('accept', 563))].s, list[at(list, 'turnin 562', is('turnin', 562))].s, 'Reassignment taken when Stormwind Ho! is handed in');
});


// The Lost Caravan's tip sent players to Watcher Biggs on the swamp's west road;
// the Caravan Chest (object 28024) that holds the Wizards' Reagents stands at the
// north end of the Fallow Sanctuary, beside Galen Goodward's cage, where the
// step's arrow already leads.
test(`${ARATHI}: The Lost Caravan's tip and arrow both lead to the Caravan Chest by Galen's cage, not to Watcher Biggs`, { skip }, () => {
	const list = goals(ARATHI);
	const reagents = list[at(list, "collect 6170 (Wizards' Reagents)", (g) => g.t === 'collect' && g.item === 6170)];
	const tips = [].concat(reagents.step.note || []).join(' ');
	assert.ok(!/near Biggs/.test(tips), `the tip no longer says the caravan is near Biggs: ${tips}`);
	assert.ok(/Galen/.test(tips), 'the tip names Galen\'s cage');
	const chest = refData().spawns('object', 28024).find((sp) => sp.map === reagents.goal.map);
	assert.ok(chest, 'the Caravan Chest has a spawn on the goal\'s map');
	const [x, y] = chest.pts[0];
	assert.ok(yards(reagents.goal, { map: chest.map, x, y }) < 60, `the arrow leads to the chest (${reagents.goal.x},${reagents.goal.y} vs ${x},${y})`);
});


// Thin-data audit (#1317): the Recovered Tome (540) and the Dirty Knucklebones (500) drop from every Crushridge ogre, and
// the Maulers, Mages, Enforcers and Warmongers are elite at 36-39 (the world DB's classification, players' recordings)
// while the guide starts at 36; the steps said nothing about it.
test(`${ARATHI}: thin-data audit: the Crushridge steps say which ogres are elite (#1317)`, { skip }, () => {
	const list = goals(ARATHI);
	for (const [what, pred] of [['collect 3658 (540.1)', (g) => g.t === 'collect' && g.quest === 540 && g.oi === 1], ['collect 2843 (500)', (g) => g.t === 'collect' && g.quest === 500]]) {
		const { step } = list[at(list, what, pred)];
		const tips = [].concat(step.note || []).join(' ');
		assert.match(tips, /Maulers, Mages, Enforcers and Warmongers \(36-39\) are elite/, `${what}: the elites are named`);
		assert.match(tips, /Ogres and Brutes \(34-35\) are not/, `${what}: and the ogres that are not`);
	}
});


// A bare `complete` that opens its step has no place of its own and nothing
// placed before it, so the arrow showed nothing until the quest was done
// (#303's leftovers; #632 and #646 place the Horde ones). Each now leads to
// its objective: the bears, the Faulk brothers (their `use` of the Symbol of
// Life since #956). Wandering Shay (2845, Rockbiter's camp) is out of the 44 Feralas
// guide since #979: Shay wanders among the level 49 harpies, at about 44 (#977). Since
// 2026-11-08 both quests are done on the late Feralas stop (50-60/04, about 56).
test('Alliance: a quest objective that opens its step leads the arrow to the objective (#303 leftovers)', { skip }, () => {
	const feralas = 'forever/alliance/40-50/03-feralas.guide';
	assert.ok(!goals(feralas).some(({ goal }) => goal.quest === 2845 || goal.quest === 2844), 'Wandering Shay and The Giant Guardian are out of the 44 Feralas guide');
	assert.match(fs.readFileSync(path.join(OFFICIAL_DIR, feralas), 'utf8'), /^# Left out: .*The Giant Guardian \(2844\) and Wandering Shay \(2845\) come on the later Feralas stop/m, 'the header says where they went');
	assert.ok(JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.include.some((s) => s.q === 2845 && /harpies|Giant Guardian/.test(s.reason)), 'the route fixes take Wandering Shay on the later stop, saying why');
	const late = goals('forever/alliance/50-60/02-felwood.guide');
	assert.ok(late.some(({ goal }) => goal.t === 'turnin' && goal.quest === 2845), 'Wandering Shay is handed in on the late Feralas stop (02-felwood since the 0.4.3 fix round, about 54)');
	const work = (quest) => (g) => g.quest === quest && ['complete', 'use'].includes(g.t);
	for (const [file, quest, target] of [
		['forever/alliance/03-darkshore.guide', 2118, { npc: 2164 }], // Plagued Lands: Rabid Thistle Bears
		[DWARF_DUN_MOROGH, 1783, { npc: 6177 }], // The Tome of Divinity: Narm Faulk
		[REDRIDGE, 1786, { npc: 6172 }], // The Tome of Divinity: Henze Faulk, on the road east to Redridge
	]) {
		const list = goals(file);
		const { goal } = list[at(list, `the objective of ${quest}`, work(quest))];
		assert.ok(located({ goal }), `${file}: ${goal.t} ${quest} has a place for the arrow`);
		const places = target.npc
			? refData().npcs[target.npc].spawns[goal.map].pts.map(([x, y]) => ({ map: goal.map, x, y }))
			: refData().quests[target.event].objectives.filter((o) => o.type === 'event').map((o) => ({ map: o.map, x: o.x, y: o.y }));
		const near = Math.min(...places.map((p) => yards(goal, p)));
		assert.ok(near < 30, `${file}: ${goal.t} ${quest} leads to its objective (${near.toFixed(0)} yd away)`);
	}
});


// Final route review 0.3.6 (Alliance 40-60): Of Lost Honor (5845) needs Of Forgotten Memories (5781). The 50-60 rework
// runs Of Forgotten Memories (5781) solo on the Plaguelands sweep; the lake walk for Of Lost Honor (5845) still waits
// for 5845 in the log so nobody rides across the Eastern Plaguelands without it.
test('Alliance 58-60: the walk to the lake for Of Lost Honor is only for players who have the quest', { skip }, () => {
	for (const guide of ['forever/alliance/50-60/04-western-plaguelands.guide', 'forever/alliance/50-60/06-silithus.guide']) {
		const list = goals(guide);
		const symbol = list.findIndex(({ goal }) => goal.t === 'collect' && goal.item === 14625);
		if (symbol >= 0) {
			const walk = list.slice(0, symbol).reverse().find(({ goal }) => goal.t === 'goto');
			assert.ok(walk && walk.s >= list[symbol].s - 1, `${guide}: a walk leads to the lake`);
			assert.ok((walk.step.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(5845)), `${guide}: "${walk.step.title}" waits for nobody without Of Lost Honor`);
		}
	}
});


// Final route review 0.3.6 (Alliance 40-60): a class's walk to a hand-in of a class quest carried from an earlier
// guide sent every player of that class there, with or without the quest (a Warrior without The Islander to Fray
// Island, a Warlock without Summon Felsteed to Ratchet, Priests and Mages across Azshara). Each such walk waits
// for the quest in the log.
test('Alliance 40-60: a class walk to a carried class quest waits for that quest in the log', { skip }, () => {
	for (const [guide, quest] of [
		['forever/alliance/40-50/01-stranglethorn-vale.guide', 1718],
		['forever/alliance/40-50/02-badlands.guide', 4488],
		['forever/alliance/50-60/01-burning-steppes.guide', 8254],
		['forever/alliance/50-60/01-burning-steppes.guide', 8255],
		['forever/alliance/50-60/01-burning-steppes.guide', 8251],
	]) {
		const steps = compiled(guide).steps;
		const hand = steps.findIndex((st) => st.goals.some(is('turnin', quest)));
		assert.ok(hand > 0, `${guide}: turnin ${quest} is in the guide`);
		let k = hand - 1;
		const walks = [];
		while (k >= 0 && steps[k].only && steps[k].goals.length && steps[k].goals.every((g) => g.t === 'goto')) walks.push(steps[k--]);
		assert.ok(walks.length > 0, `${guide}: a class walk leads to turnin ${quest}`);
		for (const st of walks) assert.ok((st.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(quest)), `${guide}: "${st.title}" waits for ${quest} in the log`);
	}
});


// Final route review 0.3.6 (Alliance 55-57, found with the Horde reviewer): Gregan Brewspewer gives the Videre
// Elixir only as the reward of his own errand, The Videre Elixir (4041: an Evoroot from a ruined building north of
// Rockbiter); he sells none. The Feralas stop collected the elixir for Donova's quest (3909) without the errand, so
// the step could never complete. Gaeriyan (3912) is a ghost seen only after drinking one: the step says so.
// (0.4.3 fix round: Gregan's errand is on the Felwood, Winterspring & Feralas guide's Feralas stop, Gaeriyan on the
// next guide's Gadgetzan stop.)
test('Alliance 55-57: the Videre Elixir comes from Gregan\'s Evoroot errand, and Gaeriyan\'s step says to drink one', { skip }, () => {
	const guide = 'forever/alliance/50-60/02-felwood.guide';
	const list = goals(guide);
	const root = at(list, `${guide}: collect 11242`, (g) => g.t === 'collect' && g.item === 11242);
	const hand = at(list, `${guide}: turnin 4041`, is('turnin', 4041));
	const elixir = at(list, `${guide}: collect 11243`, (g) => g.t === 'collect' && g.item === 11243);
	assert.ok(root < hand && hand < elixir, `${guide}: Evoroot, hand-in (on the spot, #1699), then the elixir`);
	assert.ok(located(list[root]), `${guide}: the Evoroot has a place`);
	const shay = at(list, `${guide}: Shay's escort`, is('complete', 2845));
	assert.ok(root < at(list, `${guide}: accept 2845`, is('accept', 2845)) || root > shay, `${guide}: the Evoroot is not picked up during Shay's timed escort`);
	const next = 'forever/alliance/50-60/03-winterspring.guide';
	const after = goals(next);
	const gaeriyan = after[at(after, `${next}: turnin 3912`, is('turnin', 3912))];
	assert.match([].concat(gaeriyan.step.note || []).join(' '), /Videre Elixir/, `${next}: "${gaeriyan.step.title}" says to drink the elixir`);
});


// Final route review 0.3.6 (Alliance 40-60, with the Horde reviewer): objectives the game credits as a "kill" of a
// friendly NPC you only listen to or question read "Kill Velarok Windblade", "Kill Tirion Fordring". They are talk
// goals now; the ones done with Umi's Mechanical Yeti say so, as Quixxil's already did.
test('Alliance 40-60: listening and questioning are talk goals, the yeti scares say what they are', { skip }, () => {
	const listen = [
		['forever/alliance/40-50/06-searing-gorge.guide', 8436, 3377],
		['forever/alliance/40-50/06-searing-gorge.guide', 8479, 3441],
		['forever/alliance/50-60/01-burning-steppes.guide', 8879, 3702],
		['forever/alliance/50-60/04-western-plaguelands.guide', 1855, 5742],
		['forever/alliance/50-60/06-silithus.guide', 15171, 8304],
		['forever/alliance/50-60/06-silithus.guide', 15170, 8304],
	];
	for (const [guide, npc, quest] of listen) {
		const list = goals(guide);
		at(list, `${guide}: talk ${npc} for ${quest}`, (g) => g.t === 'talk' && g.npc === npc && g.quest === quest);
		assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.npc === npc), `${guide}: no "Kill" of ${npc}`);
	}
	// Are We There, Yeti? part 3 (5163) was cut in the 50-60 rework (extra Silithus -> Everlook flyback for one quest):
	// if any scare goal ever returns, it must say what it is.
	for (const file of ['alliance/50-60/03-winterspring', 'alliance/50-60/04-western-plaguelands', 'alliance/50-60/06-silithus']) {
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, 'forever', `${file}.guide`), 'utf8');
		for (const line of text.split('\n').filter((l) => /^\s*kill \d+ quest 5163\./.test(l))) {
			assert.match(line, /"Scare [^"]+ with Umi's Mechanical Yeti"/, `${file}: ${line.trim()}`);
		}
	}
});


// Final route review 0.3.6 (Alliance 40-60): tips that sent the player the wrong way or to the wrong place. Linken
// stands in Marshal's Refuge (npc 8737 at 44.66,8.1), not by the tar pits west of it; the Hive'Ashi tower is in
// Southwind Village, south-west of Layo Starstrike, not east; A-Me 01 (67.7,16.8) is east of the northern pylon (since
// the 0.4.0 fix round, A-Me 01 is found on the Western Plaguelands guide's Un'Goro visit, right after that pylon).
// Cortello's scroll (object 2554) lay inside one of the three Bloodsail ships among 42-45 crews: since the 0.4.3 route
// round the Alliance route leaves the chain out (see the Cortello's Riddle case below), which keeps this review's
// point (no scroll step under "The Bloodsail captains" at 40) in the strongest form.
test('Alliance 40-60: tips point the right way (Linken, the Hive\'Ashi tower, A-Me 01)', { skip }, () => {
	const tipOf = (guide, pred) => {
		const list = goals(guide);
		return [].concat(list[at(list, guide, pred)].step.note || []).join(' ');
	};
	const ungoro = 'forever/alliance/50-60/03-winterspring.guide';
	const linken = tipOf(ungoro, is('turnin', 3914));
	assert.match(linken, /back of the refuge/);
	assert.doesNotMatch(linken, /Tar Pits/);
	assert.match(tipOf('forever/alliance/50-60/06-silithus.guide', (g) => g.t === 'collect' && g.item === 17346), /south-west/);
	const ungoroList = goals(ungoro);
	const ame = ungoroList[at(ungoroList, 'turnin 4243', is('turnin', 4243))];
	assert.match([].concat(ame.step.note || []).join(' '), /^Ride east/);
	assert.equal(ame.s, ungoroList[at(ungoroList, 'the Northern Pylon', (g) => g.quest === 4285 && g.t === 'interact')].s + 1, 'A-Me 01 right after the northern pylon');
});


// Alliance 40-50 route round (0.4.3, AuditA40 MUST-1): 40-50/01's optional "Cortello's scroll" step sent players at
// about 40 onto the Bloodsail ships' decks, among crews of 42-45 (three to five over them). The level-48 ship visit
// can't carry the chain (its hand-ins are in the Swamp of Sorrows' west and Dustwallow's Bloodfen Burrow), so the
// Alliance route leaves Cortello's Riddle out: no guide of the band takes, works or hands in any of its parts.
test('Alliance 40-50 (0.4.3): no Cortello\'s Riddle on the Bloodsail ships at 40', { skip }, () => {
	for (const name of ['01-stranglethorn-vale', '02-badlands']) {
		const list = goals(`forever/alliance/40-50/${name}.guide`);
		assert.deepEqual(list.filter(({ goal }) => [624, 625, 626].includes(goal.quest) || goal.item === 4056).map(({ goal }) => `${goal.t} ${goal.quest || goal.item}`), [], `${name}: no Cortello's Riddle at 40`);
	}
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const sg = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const un = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	at(hin, 'accept 624', is('accept', 624));
	assert.ok(at(sg, 'turnin 624', is('turnin', 624)) < at(sg, 'accept 625', is('accept', 625)), '624 -> 625 on 06 Swamp pass');
	at(un, 'turnin 625', is('turnin', 625));
	assert.ok(!un.some(({ goal }) => goal.quest === 626), 'part three (626) stays left out');
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	assert.ok(stv.some(({ goal }) => is('turnin', 93176)(goal) && goal.optional), "Amaryllis Webb's My Little Friends still handed in on the swamp stop");
});


// Alliance route round (0.4.3, AuditA30 MUST-2): Hostile Takeover's Tumbled Crystals were taken on 30-40/04b at about
// 35.7, among Venture Co. Agents of 39 (recorded followers: 6 people died 16 times). 40-50/01 takes it from Kebok with
// Skullsplitter Tusks on its first Booty Bay stop, gathers the crystals at Lake Nazferiti on the ride from Kurzen's
// Compound to the Zul'Mamwe ruins (about 41) and hands it in with the tusks on the last Booty Bay stop.
test('Alliance 40-50 (0.4.3): Hostile Takeover rides with Kebok\'s tusks, the crystals on the way from Kurzen\'s Compound', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const s = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	assert.equal(s('accept', 213), s('accept', 209), 'taken from Kebok with Skullsplitter Tusks');
	const crystals = at(list, 'collect 4106', (g) => g.t === 'collect' && g.item === 4106 && g.quest === 213);
	assert.ok(crystals > at(list, 'turnin 97047', is('turnin', 97047)), "after Kurzen's Compound");
	assert.ok(crystals < at(list, 'collect 1524', (g) => g.t === 'collect' && g.item === 1524), 'before the Zul\'Mamwe tusks');
	assert.doesNotMatch([].concat(list[crystals].step.note || []).join(' '), /Careful/, 'no warning: the Agents (39) are under the player at about 41');
	assert.ok(list.some(({ s: step, goal }) => step === s('turnin', 209) + 1 && is('turnin', 213)(goal)), 'the ordinary hand-in stays with the tusks');
});


test('Alliance Booty Bay: pay a carried Hostile Takeover at the first visit only when already ready', { skip }, () => {
	const file = 'forever/alliance/40-50/01-stranglethorn-vale.guide';
	const pack = buildSimPack([file]);
	try {
		const g = pack.guides[0];
		const step = (verb, quest) => 1 + g.steps.findIndex(s => s.goals.some(x => x.t === verb && x.quest === quest));
		const first = step('accept', 209), early = step('turnin', 213), lake = step('collect', 213), last = step('turnin', 209) + 1;
		assert.equal(early, first + 1);
		assert.ok(early < lake && lake < last);
		const tracked = SIMULATE.replace('local function act(i, g, r)', `local function act(i, g, r)
			if g.quest == 213 or (g.t == 'accept' and g.quest == 209) then emit({s=i, t=g.t, q=g.quest, npc=r.npc}) end`);
		for (const [state, setup, expected] of [
			['ready', 'w.onQuest(213,{})', [[early, 'turnin']]],
			['unfinished', 'w.onQuest(213,{{type="item",required=8,fulfilled=3}})', [[lake, 'collect'], [last, 'turnin']]],
			['empty', '', [[first, 'accept'], [lake, 'collect'], [last, 'turnin']]],
			['skipped', '', []], ['rewarded', 'w.complete({213})', []],
		]) {
			const play = playGuide(pack, g, { race: 'Human', faction: 'Alliance', cls: 'WARRIOR',
				before: `w.level=40;w.complete({189});${setup}`, script: (state === 'skipped' ? 'Polestar.Engine.SkipQuest(213,true);stub.advance(.6);' : '') + tracked });
			const result = play.pop();
			assert.ok(result.done && !result.stuck, `${state}: ${JSON.stringify(result.stuck)}`);
			assert.deepEqual(play.filter(x => x.q === 213).map(x => [x.s, x.t]), expected, state);
			assert.ok(play.some(x => x.q === 209 && x.npc === 737 && x.s === first), state);
			if (state === 'ready') assert.equal(play.find(x => x.q === 213).npc, 737);
		}
	} finally { pack.dispose(); }
});


// Alliance route round (0.4.3, AuditA50 MUST-1): Janice Felstone's farmhouse stands among Felstone Field's Jabbering
// Ghouls (54); 50-60/01 sent players there at about 51.7 (recorded followers' 25th percentile, 11 people; 2 of them
// died there). Better Late Than Never goes with the field's cauldron to 50-60/03 (about 55.6), on the same step, and its
// parcel still reaches Stormwind on 50-60/06.
// (0.4.3 fix round: the cauldron, Janice and the Stormwind hand-in are all on the Western & Eastern Plaguelands guide,
// at about 57: Felstone Field on its first loop out of Chillwind Camp, Stormwind on its way out.)
test('Alliance 50-60 (0.4.3): Janice Felstone on the Felstone Field cauldron stop at 55, not at 51', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	assert.ok(!bs.some(({ goal }) => [5021, 5022].includes(goal.quest)), 'no Janice on the Burning Steppes guide');
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const s = (t, q) => wpl[at(wpl, `${t} ${q}`, is(t, q))].s;
	assert.equal(s('accept', 5021), s('turnin', 5216), 'on the cauldron step');
	assert.equal(s('accept', 5022), s('turnin', 5216), 'the parcel taken there too');
	assert.ok(s('turnin', 5022) > s('turnin', 5216), 'handed in at Stormwind on the way out of the guide');
});


// Alliance route round (0.4.3, AuditA50 MUST-3): Davil's Libram lies in Hearthglen's town hall among Scarlet Paladins
// (55-56) and priests that are elite in our data, a level 63 High Clerist a few steps away; 50-60/04 sent players in
// from Tirion's hut at about 56. It is a group step, after the overlook, with a Careful tip naming the elites, and
// still handed to Carlin Redpath with Redpath's Shield. (0.4.3 fix round: the Plaguelands are one sweep on the Western
// & Eastern Plaguelands guide; the libram is its group step there.)
test('Alliance 50-60 (0.4.3): Davil\'s Libram on the Silithus guide\'s Hearthglen visit, with the elites named', { skip }, () => {
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	for (const { step } of wpl.filter(({ goal }) => goal.quest === 5168 && goal.t === 'collect')) {
		assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(5168)), `"${step.title}": no solo Hearthglen trip`);
	}
	const libram = at(wpl, 'collect 12954', (g) => g.t === 'collect' && g.item === 12954);
	assert.ok(wpl[libram].step.when.some((p) => p.k === 'group' && [p.q].flat().includes(5168)), 'no solo visit inside the elite hall');
	assert.ok(libram > at(wpl, 'complete 6025', (g) => g.quest === 6025 && g.t !== 'accept' && g.t !== 'turnin'), 'after the overlook');
	assert.ok(libram < at(wpl, 'collect 12955', (g) => g.t === 'collect' && g.item === 12955), "before Redpath's Shield");
	assert.ok(libram < at(wpl, 'turnin 5168', is('turnin', 5168)), 'before Carlin Redpath');
	assert.match([].concat(wpl[libram].step.note || []).join(' '), /Careful:[^"]*Paladins \(55-56\)[^"]*elite[^"]*High Clerist \(63/, 'the elites named');
	assert.ok(!(wpl[libram].step.when || []).some((p) => p.k === 'onquest' && p.q === 6025), 'not tied to the overlook quest');
});


// Alliance route round (0.4.3, AuditA50 MUST-2, 06 side): Strange Sources' Darkwhisper Gorge step said "pass them one at
// a time" of the elites on the way. The Frostmaul giants (59-60, elite) camp across the valley north of the gorge and
// the Hederine elites (57-60) line the gorge from just past its mouth (3 hyjal-1 users died there riding in). Since
// the 0.4.3 fix round Winterspring is done at 55-57 and the route leaves Strange Sources out (its header says so): no
// Alliance 50-60 guide sends a player to the gorge.
test('Alliance 50-60 (0.4.3): Darkwhisper Gorge is touched at its mouth, the Frostmaul and Hederine elites avoided', { skip }, () => {
	// Strange Sources (4842) is taken at Donova in 03-winterspring and touched only at the gorge mouth at 58+ in 06-silithus,
	// with a Careful tip warning of the Frostmaul and Hederine elites (never worked at 53 in 03-winterspring).
	assert.ok(!goals('forever/alliance/50-60/03-winterspring.guide').some(({ goal }) => goal.t === 'complete' && goal.quest === 4842), '03-winterspring does not enter Darkwhisper Gorge');
	const six = goals('forever/alliance/50-60/06-silithus.guide');
	const gorge = six[at(six, 'complete 4842', (g) => g.t === 'complete' && g.quest === 4842)];
	assert.match(gorge.step.note || '', /Frostmaul.*Hederine|Hederine.*Frostmaul/i, 'warns of the Frostmaul and Hederine elites');
});


// Alliance route round (0.4.3, AuditA40 FLOW-1): 40-50/01 took Akiris by the Bundle, Zanzil's Secret, Voodoo Dues and
// The Bloodsail Buccaneers at about 40 for the level-48 Booty Bay stop that does them, a stop the route makes anyway:
// carried for about 20 hours through the Riverglades they held its quest log at 36. The level-48 stop gives them.
test('Alliance 40-50 (0.4.3): the level-48 Booty Bay errands are taken at 48, not carried from 40', { skip }, () => {
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	assert.deepEqual(stv.filter(({ goal }) => goal.t === 'accept' && [617, 621, 609, 604].includes(goal.quest)).map(({ goal }) => goal.quest), [], 'none taken at 40');
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const stop = hin[at(hin, 'turnin 2874', is('turnin', 2874))].s;
	for (const q of [617, 621, 609, 604]) {
		const e = hin[at(hin, `accept ${q}`, is('accept', q))];
		assert.equal(e.s, stop, `accept ${q} on the level-48 Booty Bay stop`);
		assert.ok(!e.goal.optional, `accept ${q} is the route's own accept`);
	}
});


test('Voodoo Dues: Jon-Jon’s spyglass and Maury’s foot are on the same hill', { skip }, () => {
	const list = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const step = (item) => list[at(list, `collect ${item}`, (g) => g.t === 'collect' && g.item === item)].s;
	assert.equal(step(3925), step(3924));
	assert.notEqual(step(3925), step(3926));
});


test('Winterspring: Pristine Yeti Horns moved to 06-silithus at 58-59 where Matriarchs and Patriarchs are at level', { skip }, () => {
	const list = goals('forever/alliance/50-60/06-silithus.guide');
	const { goal } = list[at(list, 'Pristine Yeti Horn', (g) => g.item === 12367 && g.quest === 977 && g.t === 'collect')];
	assert.equal(goal.count, 2);
	assert.ok(!goals('forever/alliance/50-60/03-winterspring.guide').some(({ goal: g }) => g.t === 'collect' && g.quest === 977), '03 leaves the Matriarchs for 06');
});


// Back from Mount Hyjal in Everlook at 58-59, 06-silithus opens with Innkeeper Vizzie's mail errand (93406, after
// Mending Communications) and finishes the high-level Winterspring errands from Everlook before heading south (and
// keeps the direct Marshal's Refuge flight fallback for players without the Aquementas stop; no Ratchet flight).
test('Alliance Hyjal hand-back: Vizzie opener in Everlook, high-level Winterspring loop, Marshal\'s Refuge flight fallback', { skip }, () => {
	const list = goals('forever/alliance/50-60/06-silithus.guide');
	const [first] = list;
	assert.ok(is('accept', 93406)(first.goal), 'the opener is Vizzie\'s errand');
	assert.ok(first.step.when.some((p) => p.k === 'zone' && p.name === 'Winterspring'), 'only for a player in Winterspring');
	assert.ok(first.step.when.some((p) => p.k === 'turnedin' && !p.neg), 'only after Mending Communications');
	const fly = list.find(({ goal, step }) => goal.t === 'fly' && goal.location === "Marshal's Refuge" && step.when?.some((p) => p.k === 'zone' && p.name === 'Winterspring'));
	assert.ok(fly, 'straight to Marshal\'s Refuge fallback from Winterspring');
	assert.ok(!list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Ratchet'), 'no Ratchet route');
});


test('Alliance Hyjal return: the Everlook opener uses the character’s own level, location and hand-in', { skip }, () => {
	const file = 'forever/alliance/50-60/06-silithus.guide';
	const source = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8');
	const start = `${source.slice(0, source.indexOf('\nstep Layo Starstrike'))}\nstep Layo Starstrike\n  zone Silithus\n  task "Talk to Layo Starstrike" @81.76,18.92 live\n`;
	const pack = buildSimPack([{ file, text: start }]);
	try {
		assert.deepEqual(pack.diag.errors, []);
		const guide = pack.guides[0];
		const layoStep = guide.steps.length;
		const passStep = layoStep - 1;
		// Winterspring with 93197 -> step 1 (Vizzie); Un'Goro -> Layo via Into Silithus pass.
		for (const [level, map, zone, expected] of [
			[59, 1452, 'Winterspring', [1, null]], [58, 1452, 'Winterspring', [1, null]], [59, 1449, "Un'Goro Crater", [layoStep, passStep]],
		]) {
			const [first] = playGuide(pack, guide, { race: 'Human', faction: 'Alliance', cls: 'WARRIOR',
				before: `w.level=${level}; w.moveTo(${map}, 61, 38); w.zone=${JSON.stringify(zone)}; w.complete({93197})`,
				script: 'local E = Polestar.Engine; local wp = E.GetWaypoint(); emit({ E.GetStepIndex(), wp and wp.via or false })',
			});
			assert.deepEqual([first[0], first[1] || null], expected, `level ${level}, ${zone}`);
		}
	} finally { pack.dispose(); }
});


test('Alliance Ratchet departure: approach the flight master in the current zone; skip the gorge without work', { skip }, () => {
	const list = goals('forever/alliance/50-60/06-silithus.guide');
	const fly = list.find(({ goal, step }) => goal.t === 'fly' && goal.location === "Marshal's Refuge" && step.when?.some((p) => p.k === 'zone' && p.name === 'Winterspring'));
	const approach = list.find(({ goal, step }) => goal.t === 'goto' && goal.map === 1452 && goal.x === 62.33 && goal.y === 36.61 && step.when?.some((p) => p.k === 'zone' && p.name === 'Winterspring'));
	assert.ok(approach, 'approach the Everlook flight master from Winterspring');
	assert.deepEqual(approach.step.goals.map((g) => g.t), ['goto', 'fly']);
	assert.equal(approach.s, fly.s, 'the flight from the same step');
});


test('Alliance Ratchet boarding: Winterspring starts at Everlook errands, Un\'Goro goes by the pass into Silithus', { skip }, () => {
	const file = 'forever/alliance/50-60/06-silithus.guide';
	const src = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8');
	const text = `${src.slice(0, src.indexOf('\nstep Layo Starstrike'))}\nstep Layo Starstrike\n  zone Silithus\n  task "Talk to Layo Starstrike" @81.76,18.92 live\n`;
	const pack = buildSimPack([{ file, text }]);
	try {
		assert.deepEqual(pack.diag.errors, []);
		const layoStep = pack.guides[0].steps.length;
		const passStep = layoStep - 1;
		for (const [zone, map, x, y, expected] of [
			['Winterspring', 1452, 61.0, 38.0, { step: 2, via: false }],
			["Un'Goro Crater", 1449, 43.7, 8.3, { step: layoStep, via: passStep }],
		]) {
			const [v] = playGuide(pack, pack.guides[0], { race: 'Human', faction: 'Alliance', cls: 'WARRIOR',
				saved: 'PolestarCharDB={flags={taxi={[52]=true,[79]=true}}}',
				before: `w.level=59; w.moveTo(${map},${x},${y}); w.zone=${JSON.stringify(zone)}`,
				script: 'local E = Polestar.Engine; local wp = E.GetWaypoint(); emit({ step = E.GetStepIndex(), via = wp and wp.via or false })',
			});
			assert.deepEqual(v, expected, zone);
		}
	} finally { pack.dispose(); }
});


test("Alliance later Stranglethorn: Sin'Dall is a carried hunt, not a new camp trip", { skip }, () => {
	const file = 'forever/alliance/40-50/01-stranglethorn-vale.guide';
	const list = goals(file), guide = compiled(file);
	const hunt = list.find(({ goal }) => goal.quest === 188 && goal.item === 3879);
	const camp = list.find(({ goal }) => goal.quest === 188 && goal.t === 'turnin');
	assert.ok(hunt.s < camp.s && camp.goal.npc === 717);
	assert.ok(!list.some(({ goal }) => goal.quest === 188 && goal.t === 'accept'));
	assert.deepEqual(camp.step.goals.map((g) => g.quest), [188], 'other hunters’ hand-ins must not share the paw gate');
	const pack = writeTestPack([guide], refData());
	try {
		const loads = pack.scripts.map((p) => `assert(loadfile(${JSON.stringify(p)}))("Polestar_Guides", ns)`).join('\n');
		const { emitted } = runAddon({ stubs: ['stub_world.lua'], addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
			before: `local w=stub.world; w.level=40; w.race='Human'; w.faction='Alliance'; w.class='WARRIOR'; w.complete({187})`,
			script: `do local ns={} ${loads} end; stub.login(); stub.advance(.5); local E,w=Polestar.Engine,stub.world; E.SetGuide(${JSON.stringify(guide.id)})
				local function snap() stub.advance(.5);emit({hunt=E.Applies(${hunt.s}),handIn=E.Applies(${camp.s})}) end
				snap(); w.accept(188,{{type='item',text="Paw of Sin'Dall",required=1}}); snap(); w.finish(188); snap(); w.turnIn(188); snap()`,
		});
		assert.deepEqual(emitted, [{ hunt: false, handIn: false }, { hunt: true, handIn: false }, { hunt: false, handIn: true }, { hunt: false, handIn: false }]);
	} finally { fs.rmSync(pack.dir, { recursive: true, force: true }); }
});


// Insomniaq (#3722) + alliance-40-50 route rework: the Taskmasters' search keeps the surface ledges and Slag Pit as the
// last stop, and solo daggers come from the furnaces; Culling the Competition (7729) now runs solo (non-elite 44-47
// mobs) to replace the artificial Searing Gorge grinds.
test('Culling the Competition: Slag Pit is the Taskmasters\' last stop (#3722); solo daggers come from the furnaces', { skip }, () => {
	const list = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const bounty = list.filter(({ goal }) => goal.quest === 7729 && ['accept', 'kill'].includes(goal.t));
	assert.equal(bounty.length, 3);
	for (const { step } of bounty) assert.ok(!(step.when || []).some(p => p.k === 'group'));
	const target = id => list.find(({ goal }) => goal.npc === id && (goal.quest === 7729 || goal.item === 10551));
	for (const [id, radius, points] of [
		[5846, 12, [[43.12, 40.38], [44.79, 51.93], [34.28, 46.33], [40.52, 51.14], [40.6, 53.6]]],
		[5844, 10, [[42.81, 40.54], [43.2, 51.97], [35.32, 58.47]]],
		[5840, 10, [[38.15, 51.36], [37.69, 49.65], [40.58, 49.48], [40.01, 48.33]]],
	]) {
		const { goal, step } = target(id);
		assert.deepEqual(goal.spots.map(({ x, y, r }) => [x, y, r]), points.map(p => [...p, radius]));
		assert.equal(goal.count, id === 5840 ? 8 : 15);
		if (id === 5840) assert.ok(!step.when?.some(p => p.k === 'group'));
	}
	assert.ok(target(5840).s > list.find(({ goal }) => goal.item === 18959).s, 'finish missing daggers at the same furnaces');
});


// Final route review 0.3.6 (Alliance 40-60): two travel labels still read a bare zone name (#1450 gave the rest the
// place they lead to), and a bind's note said "the last guide binds here" where the last guide binds in Stormwind.
test('Alliance 40-60: travel labels name the place, bind notes do not claim an earlier bind', () => {
	const dir = path.join(OFFICIAL_DIR, 'forever', 'alliance');
	const files = ['40-50', '50-60'].flatMap((band) => fs.readdirSync(path.join(dir, band)).filter((f) => f.endsWith('.guide')).map((f) => path.join(dir, band, f)));
	const zones = new Set(files.flatMap((f) => [...fs.readFileSync(f, 'utf8').matchAll(/^\s*zone (.+)$/gm)].map((m) => m[1].trim())));
	for (const file of files) {
		const text = fs.readFileSync(file, 'utf8');
		for (const m of text.matchAll(/^\s*goto [\d.,]+(?: map \d+)? "([^"]+)"/gm)) assert.ok(!zones.has(m[1]), `${path.basename(file)}: goto labelled "${m[1]}", a zone`);
		assert.doesNotMatch(text, /the last guide binds here/, `${path.basename(file)}: no "the last guide binds here"`);
	}
});


// Final route review 0.3.6 (Alliance 48-52, from the Horde 1-30 reviewer's sweep of accepts waiting on a mob's drop):
// The Horn of the Beast (3181) starts from Margol the Rager's horn, on a step only players who chose the group quest
// see (all-optional goals there would leave them without an arrow, lint). The Burning Steppes guide's walk to
// Mountaineer Pebblebitty in Loch Modan waits for 3181 in the log, so a grouped player who never got the horn
// is not sent there.
test('Alliance 48-52: the walk to Pebblebitty only with The Horn of the Beast in the log', { skip }, () => {
	const sg = goals('forever/alliance/40-50/06-searing-gorge.guide');
	assert.ok((sg[at(sg, 'accept 3181', is('accept', 3181))].step.when || []).some((p) => p.k === 'group' && !p.neg), '3181 is a group quest');
	const steps = compiled('forever/alliance/50-60/01-burning-steppes.guide').steps;
	const hand = steps.findIndex((st) => st.goals.some(is('turnin', 3181)));
	assert.ok(hand > 0 && steps[hand - 1].goals.every((g) => g.t === 'goto'), 'a walk leads to Pebblebitty');
	assert.ok((steps[hand - 1].when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(3181)), 'the walk waits for 3181 in the log');
});


// --- Flight path sweep from #939 (the route walked past a flight master without learning its path,
// then needed it): the shared Alliance route boards the Booty Bay boat at Ratchet's dock at 40, about
// 100 yards from Bragok, and v1 learns Ratchet's flight path there; the route did not, so at 44 the
// Gnome Warlocks' Felsteed trip could not fly from Theramore to Strahad Farsan in Ratchet and walked
// there instead. The Gnome Warlocks learn the path at the dock and fly.
test("Flight path sweep (#939): Gnome Warlocks learn Ratchet's flight path at the Booty Bay boat and fly from Theramore to Strahad Farsan", { skip }, () => {
	const forGnome = ({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.races || o.races.includes('Gnome'));
	const list = ['forever/alliance/40-50/01-stranglethorn-vale.guide', 'forever/alliance/40-50/02-badlands.guide']
		.flatMap((g) => goals(g))
		.filter(forGnome)
		.filter(forClass('WARLOCK'));
	const felsteed = at(list, "Strahad Farsan's hand-in of 4488", is('turnin', 4488));
	const fp = list.findIndex(({ goal }) => goal.t === 'getfp' && goal.location === 'Ratchet');
	// Fix pass (2026-11-20): 40-50/01 now flies Theramore -> Ratchet for the Booty Bay boat, but only `when taxi "Ratchet"`
	// (a character who learnt it in 30-40/03); the Felsteed flight still comes after the dock's flight path.
	const early = list.filter(({ step, goal }, i) => i < fp && goal.t === 'fly' && goal.location === 'Ratchet');
	assert.ok(early.every(({ step }) => (step.when || []).some((p) => p.k === 'taxi' && !p.neg)), 'an earlier flight to Ratchet only with its flight path known');
	const fly = list.findIndex(({ goal }, i) => i > fp && i < felsteed && goal.t === 'fly' && goal.location === 'Ratchet');
	assert.ok(fp >= 0, "Ratchet's flight path is learned before 40-50/02-badlands");
	assert.ok(fp < fly, "the flight to Ratchet for Strahad Farsan comes after its flight path");
	const walks = list.slice(fp + 1, felsteed).filter(({ step, goal }) => step !== list[fp].step && goal.t === 'goto' && goal.text === 'Ratchet');
	assert.deepEqual(walks.map(({ step }) => step.title), [], 'no walk to Ratchet for the Felsteed');
});


// The Gnomes', Night Elves' and Skyborne's flight from Booty Bay to Darkshire was written before their
// own boat from Ratchet: Warriors, Mages, Warlocks and Druids were sent to Booty Bay's flight master
// from the Barrens. Every race's boat comes first.
test('Flight path sweep (#964): Stranglethorn 40: every race and class takes the Booty Bay boat before the flight to Darkshire', { skip }, () => {
	for (const race of ['Dwarf', 'Gnome', 'NightElf', 'Skyborne']) {
		for (const cls of ['WARRIOR', 'PALADIN', 'HUNTER', 'ROGUE', 'PRIEST', 'SHAMAN', 'MAGE', 'WARLOCK', 'DRUID']) {
			const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide').filter(forRaceOf(race)).filter(forClass(cls));
			const fly = list.findIndex(({ goal }) => goal.t === 'fly' && goal.location === 'Darkshire');
			if (fly < 0) continue;
			const boat = list.findIndex(({ goal }) => goal.t === 'goto' && goal.text === 'Boat to Booty Bay');
			assert.ok(boat >= 0 && boat < fly, `${race} ${cls}: the boat to Booty Bay comes before the flight to Darkshire`);
		}
	}
});


// Flow re-order (2026-11-07): Alliance Hillsbrad 30-40 took only the Captive Fire Elemental at Dun Modr
// on the way north and came back to the same camp for Longbraid, Rhag, Roggo and the Heart of Modr,
// walking past the Villards twice. #1565: the Villards' Hearts of the Lost is not in the live game, so the
// step after the camp is Ebenezer Rustlocke's corpse, on the way north.
test(`${HILLSBRAD_ALLIANCE}: flow re-order: Dun Modr in one stop, Ebenezer on the way north, before the crossing`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const stepOf = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	const dunModr = stepOf('turnin', 472);
	assert.equal(stepOf('accept', 631), dunModr, 'accept 631 on the Dun Modr stop');
	// Motley's and Ashlan's group accepts come right after the camp (#3871), then Spark of Freedom (#1313), then the
	// Heart of Modr.
	for (const [t, q] of [['accept', 87491], ['turnin', 87491]]) assert.equal(stepOf(t, q), dunModr + 3, `${t} ${q} right after the camp's accepts`);
	assert.ok(list.some(({ goal, s }) => s === dunModr + 4 && goal.t === 'collect' && goal.item === 280396), 'the Heart of Modr right after it (a group step since the final review)');
	// #1319: the crossing is the Cache of Explosives (MacKreel's Moonshine moved to the Arathi guide).
	const span = list[at(list, 'interact 2704 quest 633.1', (g) => g.t === 'interact' && g.quest === 633)].s;
	assert.ok(stepOf('turnin', 631) > dunModr && stepOf('turnin', 631) < span, 'Ebenezer between Dun Modr and the span');
	// #1565: Hearts of the Lost (87318) and its follow-ups (88757, 88758) are not in the live game: no guide takes them.
	assert.ok(!list.some(({ goal }) => [87318, 88757, 88758].includes(goal.quest)), 'no Hearts of the Lost in the Hillsbrad guide (#1565)');
	const root = path.join(OFFICIAL_DIR, 'forever');
	const left = [];
	for (const rel of fs.readdirSync(root, { recursive: true }).filter((f) => f.endsWith('.guide')).sort()) {
		const guide = parseGuide(fs.readFileSync(path.join(root, rel), 'utf8'), rel, new Diagnostics());
		for (const g of guide.steps.flatMap((s) => s.goals)) if ([87318, 88757, 88758].includes(g.quest)) left.push(`forever/${rel}:${g.line} ${g.verb} ${g.quest}`);
	}
	assert.deepEqual(left, [], 'no guide takes the Hearts of the Lost chain (#1565)');
	assert.equal(list.filter(({ goal }) => goal.t === 'turnin' && goal.quest === 472).length, 1, 'one Longbraid turn-in');
});


// --- #1319 (Fyurie): MacKreel's Moonshine (647) has a 15-minute limit. The Wetlands guide took it at the Thandol Span and
// handed it in at Southshore after Menethil and the boat, too late. The Arathi guide takes it after Kor'gresh's cave, on the
// way back to Skuerto at Refuge Pointe, and hands it in straight off the flight to Southshore, with a tip naming the limit.
test(`${ARATHI}: Fyurie's report (#1319): MacKreel's Moonshine is taken after Kor'gresh and handed in straight off the Southshore flight`, { skip }, () => {
	assert.equal(goals(HILLSBRAD_ALLIANCE).filter(({ goal }) => goal.quest === 647).length, 0, 'not in the Wetlands guide');
	const list = goals(ARATHI);
	const accept = at(list, 'accept 647', is('accept', 647));
	const turnin = at(list, 'turnin 647', is('turnin', 647));
	assert.ok(accept > at(list, "Kor'gresh's wand (693)", (g) => g.quest === 693 && g.t === 'collect'), "after Kor'gresh's cave");
	assert.ok(accept < at(list, 'turnin 693', is('turnin', 693)), 'before Skuerto at Refuge Pointe');
	const fly = list.findIndex(({ goal }, i) => i > accept && goal.t === 'fly');
	assert.ok(fly > accept && list[fly].goal.location === 'Southshore', 'the next flight is to Southshore');
	assert.equal(list[turnin].s, list[fly].s + 1, 'handed in in the step right after the flight');
	assert.ok(list.slice(accept + 1, turnin).every(({ goal }) => goal.t !== 'kill' && goal.t !== 'collect'), 'nothing to kill or collect in between');
	assert.ok([list[accept].step.note, list[accept].step.tip].flat().filter(Boolean).join(' ').includes('within 15 minutes'), 'the step names the time limit');
});


// --- #4788 (BestOfLazy, cameronmoten's #4043): the jump down to Foggy MacKreel on the broken Thandol Span needs a speed
// boost. Players of all nine classes take the quest (54 people in recordings), so the pickup stays for everyone and its tip
// names a boost per class and a Swiftness Potion for the rest, and how to pass it without one.
test(`${ARATHI}: BestOfLazy's report (#4788): MacKreel's pickup names a speed boost for every class`, { skip }, () => {
	const list = goals(ARATHI);
	const accept = list[at(list, 'accept 647', is('accept', 647))];
	const tips = [accept.step.note, accept.step.tip].flat().filter(Boolean).join(' ');
	for (const boost of ['Sprint', 'Travel Form', 'Aspect of the Cheetah', 'Swiftness Potion']) assert.ok(tips.includes(boost), `the tip names ${boost}: ${tips}`);
	assert.ok(tips.includes('skip this step'), 'and what to do without one');
	assert.ok(!accept.goal.only?.classes && !accept.step.only?.classes, 'no class filter');
});


// Flow re-order (2026-11-07): Alliance Desolace made the Scorpashi venom a stop of its own at Kormek's Hut
// after the Kodo Graveyard, then walked back to the graveyard for the last hides. Since #3385 the hides and venom are
// the step right after the taming (a skip touches one quest only), still at the graveyard on the same visit.
test('forever/alliance/30-40/02-desolace.guide: flow re-order: the Scorpashi venom with the kodos at the Kodo Graveyard, not a Kormek\'s Hut stop of its own', { skip }, () => {
	const list = goals('forever/alliance/30-40/02-desolace.guide');
	const kodos = list.filter(({ goal }) => goal.quest === 5561 && ['kill', 'talk', 'use'].includes(goal.t)).pop(); // #1458: a talk at Smeed's camp, not a kill
	const venom = list.filter(({ goal }) => goal.t === 'collect' && goal.item === 6248);
	const hides = list.filter(({ goal }) => goal.t === 'collect' && goal.item === 6249);
	assert.ok(kodos && venom.length === 1 && venom[0].s === kodos.s + 1, 'the venom on the Kodo Graveyard step right after the taming');
	assert.match(venom[0].step.title, /^Kodo Graveyard/, 'at the graveyard');
	assert.ok(hides.length === 1 && hides[0].s === venom[0].s, 'the hides there, once');
});


// Route audit (2026-11-20): Highway Robbery's campfire lies about 200 yards north of the Kodo Bones, its hand-in is
// Bibbly at Kormek's Hut (the Bone Collector stop) and On the Lam goes to Tokal in Booty Bay, 30-40/04b's last stop.
test('Alliance 30-40: Highway Robbery at the Kodo Bones, Bibbly on the way home, Tokal on 04b\'s Booty Bay stop', { skip }, () => {
	const des = goals('forever/alliance/30-40/02-desolace.guide');
	const s = (list, t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	assert.equal(s(des, 'accept', 79229), des[at(des, 'collect 13703', (g) => g.t === 'collect' && g.item === 13703)].s, 'the campfire on the Kodo Bones step');
	assert.equal(s(des, 'turnin', 79229), s(des, 'turnin', 5501), 'Bibbly takes it with the bones');
	assert.equal(s(des, 'accept', 79235), s(des, 'turnin', 5501), 'On the Lam taken there');
	const bb = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	assert.equal(s(bb, 'turnin', 79235), s(bb, 'turnin', 79236), 'Tokal takes both on one stop');
	assert.ok(at(bb, 'accept 79236', is('accept', 79236)) < at(bb, 'turnin 79236', is('turnin', 79236)), 'the grog quest taken first');
});


// Route audit (2026-11-20): the Sceptre of Light (level 33) rode five guides from Thunder Axe Fortress to the south loop;
// it goes back to Azore up his hill right after the fortress, and his Book of the Ancients is carried to 06b instead.
test('Alliance 30-40: the Sceptre of Light back to Azore on the first Desolace visit, the Book of the Ancients carried', { skip }, () => {
	const des = goals('forever/alliance/30-40/02-desolace.guide');
	const sceptre = at(des, 'collect 15750', (g) => g.t === 'collect' && g.item === 15750);
	const back = at(des, 'turnin 5741', is('turnin', 5741));
	assert.ok(sceptre < back && back < at(des, 'accept 5501', is('accept', 5501)), 'after the fortress, before Kormek\'s Hut');
	assert.equal(des[at(des, 'accept 6027', is('accept', 6027))].s, des[back].s, 'the Book of the Ancients taken there');
	assert.ok(goals(DESOLACE_SOUTH).some(({ goal }) => is('turnin', 6027)(goal)), '... and handed in on the south loop');
});


// Route audit (2026-11-20): The Stone Circle (3444) rode from 40-50/04 to 50-60/03, which made a Broken Pillar detour for
// alliance-40-50 route rework: The Stone Circle (3444) no longer bounces Theramore -> Ratchet -> Gadgetzan on
// 07-un-goro-crater for a single click; it waits for 50-60/03-winterspring's Ratchet and Broken Pillar pass.
test('Alliance 40-50: The Stone Circle skips the Ratchet bounce on 07-un-goro-crater and waits for 50-60/03', { skip }, () => {
	const ug = goals(UN_GORO_ALLIANCE);
	assert.ok(!ug.some(({ goal }) => goal.t === 'fly' && goal.location === 'Ratchet'), 'no Theramore -> Ratchet detour');
	assert.ok(!ug.some(({ goal }) => goal.quest === 3444), '3444 waits for 50-60/03');
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	at(ws, 'turnin 3444 in 50-60/03', is('turnin', 3444));
});


// Route audit: Umi's furs (3783) and Felnok's horns (4809) drop from the Rogue Ice Thistles and Fledgling Chillwinds
// (53-55) along the road between Donova and Everlook (not the hills east of Everlook). On the 50-60 rework, 03 grabs
// the Moontouched Feathers on the ride west at 52 and hunts the yetis and chimaeras on the return road east at 53.5+.
test('Alliance 50-60: Umi\'s furs and Felnok\'s horns on the road between Donova and Everlook', { skip }, () => {
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	const fur = at(ws, 'collect 12366', (g) => g.t === 'collect' && g.item === 12366);
	const horn = at(ws, 'collect 12444', (g) => g.t === 'collect' && g.item === 12444);
	const donova = at(ws, 'turnin 6603', is('turnin', 6603));
	const everlook = at(ws, 'turnin 3783', is('turnin', 3783));
	assert.ok(fur > donova && horn > donova && fur < everlook && horn < everlook, 'worked on the return road east to Everlook at 53.5+');
	assert.equal(ws[fur].s, ws[horn].s, 'furs and horns on the same road step');
	assert.ok(ws.filter(({ goal }) => goal.t === 'collect' && goal.item === 12366).every(({ goal }) => goal.x === undefined || goal.x < 55), 'no fur point in the hills east of Everlook');
});


// Route audit: 01-burning-steppes no longer detours to Chillwind Camp, so 04-western-plaguelands brings Courier
// Hammerfall (5090), Clear the Way (5092) and Felstone Field's cauldron (5216) directly for every character.
test('Alliance 50-60: the Plaguelands guide brings Chillwind Camp\'s feeders itself for every character', { skip }, () => {
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const a5090 = at(wpl, 'accept 5090', is('accept', 5090));
	const a5092 = at(wpl, 'accept 5092', is('accept', 5092));
	const a5216 = at(wpl, 'accept 5216', is('accept', 5216));
	assert.ok(a5090 < a5092 && a5092 < a5216 && a5216 < at(wpl, 'accept 5097', is('accept', 5097)), 'Ironforge, Clear the Way, the cauldrons, then the watchtowers');
	assert.ok(a5216 < at(wpl, 'turnin 5216', is('turnin', 5216)), 'before Felstone Field');
});


// #1579: the first Nijel's Point step had Vahlarriel's Vengeance taken with the first part of Vahlarriel's Search
// (1437), but she offers it with the third part (1438) when the Malem chest's part (1465) is handed back to her (the
// reporter in game, 2026-11-10, and every recorded window).
test('forever/alliance/30-40/02-desolace.guide: Vahlarriel\'s Vengeance is taken when the Malem chest\'s part of her search is handed back, not with its first part (#1579)', { skip }, () => {
	const fix = (loadCorrections().quests[97284] || {}).set || {};
	assert.deepEqual([fix.pre, fix.preAny], [[1465], [1465]], 'forever-db: 97284 comes after 1465');
	const list = goals('forever/alliance/30-40/02-desolace.guide');
	const stepOf = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	const take = at(list, 'accept 97284', is('accept', 97284));
	assert.ok(at(list, 'turnin 1437', is('turnin', 1437)) < take, 'after the first part is handed in at the Malem chest');
	assert.ok(at(list, 'turnin 1465', is('turnin', 1465)) < take, 'after the second part is handed back to Vahlarriel');
	assert.equal(list[take].s, stepOf('turnin', 1465), 'on the Nijel\'s Point stop that hands her 1465');
	assert.ok(take < at(list, 'kill 4663 (Burning Blade Augur)', is('kill', 97284)), 'before the cultists in Thunder Axe Fortress');
	if (((refData().quests[97284] || {}).pre || []).includes(1465)) assert.ok((list[take].goal.pre || []).includes(1465), `the accept waits for 1465: ${JSON.stringify(list[take].goal.pre)}`);
});


// Offer sweep with #1579: Alliance Tanaris (40-50/04) took and handed in Zamek's Distraction (1191) on its Mirage Raceway
// stop, but 1191 is a step of Keeping Pace (1190, its parent), which the Alliance left out, so Zamek never offered it.
// Fix round 2026-11-20: the stop now takes Keeping Pace from Pozzik once News for Fizzle (1137) is handed in, so the fix
// still holds in the new form: 1191 only ever comes after its parent 1190 is accepted, on the same raceway stop.
test('forever/alliance/40-50/04-tanaris.guide: no Zamek\'s Distraction without Keeping Pace (offer sweep, #1579)', { skip }, () => {
	const list = goals('forever/alliance/40-50/04-tanaris.guide');
	const fizzle = at(list, 'turnin 1137', is('turnin', 1137));
	const pace = at(list, 'accept 1190', is('accept', 1190));
	const zamek = at(list, 'turnin 1191', is('turnin', 1191));
	assert.ok(fizzle < pace && pace < zamek, 'News for Fizzle, then Keeping Pace, then Zamek\'s Distraction');
	assert.equal(list[zamek].s, list[pace].s, 'Zamek on the same raceway stop as Pozzik');
	assert.ok(at(list, 'turnin 1190', is('turnin', 1190)) > zamek, 'the plans after Zamek\'s diversion');
	assert.ok(!list.some(({ goal }, i) => goal.quest === 1191 && i < pace), 'no 1191 before its parent');
});


// Fix round 2026-11-20 (Alliance 40-50 route review): 40-50/01 walked back west from the Swamp of Sorrows to Darkshire and
// carried Mazen's Behest (1364) and Deliver the Shipment (1425) through six guides to a Nethergarde stop at 48. It now
// leaves the swamp south to Nethergarde Keep and hands both in there on the same trip.
test('forever/alliance/40-50/01-stranglethorn-vale.guide: the swamp leg ends at Nethergarde Keep with 1364 and 1425 handed in (route review 2026-11-20)', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const shipment = at(list, 'accept 1425', is('accept', 1425));
	const behest = at(list, 'turnin 1364', is('turnin', 1364));
	const deliver = at(list, 'turnin 1425', is('turnin', 1425));
	assert.ok(shipment < deliver && at(list, 'collect 1364', (g) => g.quest === 1364 && g.t !== 'accept' && g.t !== 'turnin') < behest, 'essays and Biggs before the keep');
	assert.equal(list[behest].s, list[deliver].s, 'both on the Nethergarde Keep stop');
	assert.ok(!list.slice(shipment, deliver).some(({ goal }) => goal.t === 'fly'), 'no flight between Biggs and the keep');
	assert.ok(!goals('forever/alliance/40-50/05-the-hinterlands.guide').some(({ goal }) => goal.t === 'turnin' && (goal.quest === 1364 || goal.quest === 1425)), 'nothing left for the level-48 guide');
});


// Fix round 2026-11-20 + alliance-40-50 route rework: the Bloodsail camp's Snuff and Dizzy's eye and Scaring Shaky's
// gorilla giblets still share one Booty Bay return (now after the northern loop, hills -> camp -> town, so all level-41
// targets are within +1).
test('forever/alliance/40-50/01-stranglethorn-vale.guide: Bloodsail snuff and the Mistvale giblets on one trip, one Booty Bay return (route review 2026-11-20)', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const giblets = stepOf('collect 3919', (g) => g.t === 'collect' && g.item === 3919);
	const snuff = stepOf('collect 3910', (g) => g.t === 'collect' && g.item === 3910);
	const back = stepOf('turnin 606', is('turnin', 606));
	assert.equal(stepOf('turnin 587', is('turnin', 587)), back, 'Deeg on the same return as Shaky');
	assert.equal(stepOf('turnin 576', is('turnin', 576)), back, 'Dizzy on the same return');
	const first = Math.min(giblets, snuff);
	assert.ok(first < back && Math.max(giblets, snuff) < back, 'hills and camp before town');
	assert.ok(!list.some(({ goal, s }) => s > first && s < back && goal.t === 'turnin'), 'no town stop between the hills and the camp');
});


// Flow re-order (2026-11-07): Alliance Stranglethorn 30-40 took Krazek's Cookery only on the second Rebel
// Camp visit and handed it in on the last Booty Bay stop. Since the 30-40 re-order the Rebel Camp's 37s (Bookie
// Herod's chain, Krazek's Cookery) are taken on the northern loop (30-40/04b) when it starts.
test('forever/alliance/30-40/04b-stranglethorn-vale.guide: flow re-order: Krazek\'s Cookery from the Rebel Camp visit to the Booty Bay stop of the same loop', { skip }, () => {
	const list = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	const stepOf = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	assert.equal(stepOf('accept', 210), stepOf('accept', 574), 'taken from Kaleb with Special Forces');
	assert.equal(stepOf('turnin', 210), stepOf('turnin', 601), 'handed to Krazek on the Booty Bay stop that ends the loop');
	assert.equal(stepOf('accept', 627), stepOf('turnin', 210), 'Favor for Krazek taken there');
	// Alliance 30-40 audit (0.3.7): the first loop now takes Krazek's Cookery from Kaleb and hands it to Krazek, and turns
	// in Herod's records; 04b's lines stay for players who load it fresh. Favor for Krazek
	// (Arathi's Lesser Bloodstone Deposits) still waits for 04b.
	assert.ok(!goals('forever/alliance/30-40/04-stranglethorn-vale.guide').some(({ goal }) => goal.quest === 627), 'Favor for Krazek not on the first loop at 33-34');
});


// #1550: the ore is mined with Mining 75 or obtained from another player, not looted from kobolds.
// These generated guides pick up the checkout records on the maintainer's next Forge build.
test("Fyurie's report (#1550): Favor for Krazek never holds the route, while Myzrael still does", { skip }, () => {
	const guides = [
		'forever/alliance/30-40/04b-stranglethorn-vale.guide',
		'forever/alliance/30-40/05-arathi-highlands.guide',
		'forever/alliance/40-50/01-stranglethorn-vale.guide',
	];
	for (const guide of guides) {
		const krazek = goals(guide).filter(({ goal }) => goal.quest === 627);
		assert.ok(krazek.length, `${guide}: Favor for Krazek remains available`);
		assert.ok(krazek.every(({ goal }) => goal.optional), `${guide}: taking, collecting and handing in the ore never hold the route`);
	}
	const gorge = goals(guides[1]);
	const ore = gorge.find(({ goal }) => goal.t === 'collect' && goal.item === 4278 && goal.quest === 627);
	const motes = gorge.find(({ goal }) => goal.t === 'collect' && goal.item === 4435 && goal.quest === 642);
	assert.ok(ore && motes && ore.s === motes.s, 'ore and motes stay on the same gorge visit');
	assert.ok(!motes.goal.optional, 'collecting the Motes of Myzrael still holds the step');
});


// shacklef00rd's tests from #2305, pinned to 0.4.0's fix (#2335): the group question. A player who answers "Skip it"
// never sees Zamael's steps, so nothing required (not even the hand-in of a Prayer to Elune already in the log) pulls
// him back into the Twilight camp; one who answers "Do it with a group" sees real goals, so the arrow leads him there.
test("Edet's report (#2300): Prayer to Elune never requires the elite camp, even with the quest already held", { skip }, () => {
	const grouped = ({ step }) => (step.when || []).some((p) => p.k === 'group' && !p.neg && [p.q].flat().includes(3377));
	const list = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const prayer = list.filter(({ goal }) => goal.quest === 3377);
	assert.deepEqual(prayer.map(({ goal }) => goal.t), ['accept', 'talk', 'turnin'], 'keep the quest available');
	assert.ok(prayer.every(grouped), 'pickup, talk and hand-in all wait for the group answer: "Skip it" hides them, carried quest or not');
	assert.ok(prayer.every(({ goal }) => !goal.optional), 'for a player who chose the group, each goal holds its step, so the arrow leads there');
	assert.deepEqual(list.filter(({ goal }) => goal.npc === 8436 && !grouped({ step: list.find((e) => e.goal === goal).step })).map(({ goal }) => `${goal.t} ${goal.quest}`), [], 'no other goal sends anyone to Zamael');
	const { goal: talk } = prayer[1];
	assert.deepEqual([talk.npc, talk.oi, talk.map, talk.x, talk.y], [8436, 1, 1427, 29.6, 26.3], 'keep the real talk target and coordinates');
	for (const [verb, quest] of [['kill', 7724], ['accept', 3441], ['talk', 3441], ['turnin', 3441]]) {
		const e = list[at(list, `${verb} ${quest}`, is(verb, quest))];
		assert.ok(!e.goal.optional && !grouped(e), `${verb} ${quest} remains required for everyone`);
	}
});


// Flow re-order (2026-11-07): Alliance Arathi took the tusks and pouches from the few Witherbark west of
// Refuge Pointe and made a second trip to Witherbark Village for the knife.
test(`${ARATHI}: flow re-order: Worth Its Weight in Gold in one visit to Witherbark Village`, { skip }, () => {
	const list = goals(ARATHI);
	const work = list.filter(({ goal }) => goal.t === 'collect' && goal.quest === 691);
	assert.deepEqual(work.map(({ goal }) => goal.item).sort(), [4503, 4522, 5040], 'tusks, pouches and knife listed once each');
	assert.equal(new Set(work.map(({ s }) => s)).size, 1, 'all three on one step');
});


// --- Alliance 20-30 re-order (Fitz, 2026-11-07: "Grinding from 21 to 23 purely sounds ridiculous"). The
// order the zones' quest levels fit: Ashenvale & Stonetalon 20-23, Wetlands 23, Duskwood & Redridge
// together 23-27, Wetlands 27-28, Ashenvale 28-29, then the Duskwood return at 29. Ashenvale's 27-32 quests now follow the 27-29 Wetlands visit by boat from Menethil (they were in
// 30-40/03 at 33-34), Making Do goes to Thundris on that trip, Pilot Longbeard comes after them with no
// top-up to 28, and the Thandol Span chain is worked on 30-40/01's Dun Modr visit instead of a walk back
// onto the span from 30-40/05 at 37-39.
test('Alliance 20-30 re-order: Wetlands 27-29 then Ashenvale 29-30 in 06-wetlands, Menethil and Stormwind in one pass each', { skip }, () => {
	const wet = goals(WETLANDS);
	const idx = (what, t, q) => at(wet, what, is(t, q));
	const ashes = idx('turnin 98221 (From the Ashes)', 'turnin', 98221);
	const making = idx('turnin 97926 (Making Do)', 'turnin', 97926);
	const shindrell = idx('accept 4581', 'accept', 4581);
	const branch = idx('turnin 1031', 'turnin', 1031);
	const pilot = idx('accept 1179', 'accept', 1179);
	assert.ok(ashes < making && making < shindrell && shindrell < branch && branch < pilot, 'Menethil, Thundris, Ashenvale, then Pilot Longbeard');
	// From the Ashes is taken with War Banners, its plans on the walk east from the dig, both handed in on one stop.
	const takeAshes = idx('accept 98221', 'accept', 98221);
	assert.equal(wet[takeAshes].s, wet[idx('accept 464', 'accept', 464)].s, 'From the Ashes taken with War Banners');
	assert.ok(idx('interact 98221 (plans)', 'interact', 98221) < idx('turnin 277 (Rethiel)', 'turnin', 277), 'the plans on the walk east, before Rethiel');
	assert.equal(wet[ashes].s, wet[idx('turnin 464', 'turnin', 464)].s, 'War Banners and From the Ashes handed in on one stop');
	assert.equal(wet[ashes].s, wet[idx('accept 465', 'accept', 465)].s, "and Nek'rosh's Gambit taken there");
	// Claws from the Deep and Spoils of War go in on 06-ashenvale's last Menethil stop, not on walks back for one hand-in.
	const low = goals(ASHENVALE);
	const lowIdx = (what, t, q) => at(low, what, is(t, q));
	for (const q of [279, 98197]) assert.equal(low[lowIdx(`turnin ${q}`, 'turnin', q)].s, low[lowIdx('turnin 484', 'turnin', 484)].s, `${q} handed in with the other Menethil hand-ins`);
	for (const q of [1026, 1035, 1046, 1022, 1140]) assert.ok(wet.some(({ goal }) => goal.t === 'turnin' && goal.quest === q), `${q} is handed in on the Ashenvale trip`);
	// The only written top-up is the fresh starter's (`when level<28`, Alliance 20-30 audit): the route player never stops.
	assert.ok(!wet.some(({ step, goal }) => goal.t === 'level' && !(step.when || []).some((p) => p.k === 'level')), 'no top-up the route player stops for in 06-wetlands');
	assert.ok(!wet.some(({ goal }) => goal.quest === 526), 'Lightforge Ingots (526, needs 324) is not taken at 27');
	const late = goals(ASHENVALE_30);
	assert.ok(!late.some(({ goal }) => [1026, 1035, 1046, 1022, 1140, 1031].includes(goal.quest)), '30-40/03 no longer carries the Ashenvale quests');
	const hills = goals(HILLSBRAD_ALLIANCE);
	assert.ok(!hills.some(({ goal }) => goal.quest === 97926), 'Thundris is not visited again for Making Do');
	// Level tidy 0.4.0: Lifting the Curse's chain (290 -> 292 -> 293) left 06-wetlands (Captain Halyndor 30 at a player's
	// 28) for 30-40/01's Menethil stop at about 31. Fix round 2026-11-20: 06-wetlands' second visit takes it again, but
	// Halyndor's step shows only from level 29 (the report's level gate holds), and 30-40/01 keeps it for anyone else.
	const curse = wet.filter(({ goal }) => goal.quest === 290 && goal.t !== 'accept' && goal.t !== 'turnin');
	assert.ok(curse.length > 0 && curse.every(({ step }) => (step.when || []).some((p) => p.k === 'level' && p.op === '>=' && !p.neg && p.n >= 29)), 'Lifting the Curse is worked in 06-wetlands only from level 29');
	assert.ok(goals(HILLSBRAD_ALLIANCE).some(({ goal }) => is('turnin', 290)(goal)), 'and 30-40/01 keeps it for a character without it');
});


// Town visits for one quest (2026-11-07, Alliance 20-30): Volcor's escort went to Auberdine on a walk north and back
// south for Kerlonian, Fall of Dun Modr took a walk north to Dun Modr and back, Astranaar had a stop for three hand-ins
// between two others, Ormer's dig a stop for one hand-in, and Lakeshire a stop for Keeshan after the other hand-ins.
test('Alliance 20-30: no town stop for one quest where the route comes back anyway', { skip }, () => {
	const dark = darkshoreBoth();
	assert.ok(!dark.filter(forClass('WARRIOR')).some(({ goal }) => goal.t === 'turnin' && goal.quest === 994), 'Volcor\'s escort is not taken back to Auberdine from Darkshore (Druids excepted)');
	const wet = goals(WETLANDS);
	const wetStep = (t, q) => wet[at(wet, `${t} ${q}`, is(t, q))].s;
	assert.ok(wet.some(({ goal }) => is('turnin', 994)(goal)), 'Volcor\'s escort to Terenthis on the Auberdine stop');
	// #1415: Selarin offers Trek to Ashenvale with no escort done (recordings: 17 people at 15-22), so it is taken on
	// 03-darkshore-return's first Auberdine stop and handed to Raene on 06-ashenvale's first Astranaar stop.
	// (06-wetlands keeps a hand-in to Raene only for a character still carrying it, `when onquest`, Alliance 20-30 audit.)
	// #1811: a player who missed Selarin there (she comes only for a few minutes) gets her offer again right after their
	// own escort hand-in to Terenthis; that optional accept is the only other 990 goal before Raene's `when onquest` step.
	assert.ok(!wet.some(({ step, goal, s }) => goal.quest === 990 && !(step.when || []).some((p) => p.k === 'onquest' && !p.neg) && !(goal.t === 'accept' && goal.optional && wet.some((e) => e.s === s && e.goal.t === 'turnin' && e.goal.quest === 994))), 'Trek to Ashenvale is no longer carried to 28');
	const dret = goals(DARKSHORE_RETURN);
	assert.equal(dret[at(dret, 'accept 990', is('accept', 990))].s, 1, 'taken on the first Auberdine stop of 03-darkshore-return');
	const ash0 = goals(ASHENVALE);
	assert.ok(!ash0[at(ash0, 'turnin 990', is('turnin', 990))].goal.only, 'handed to Raene by everyone on 06-ashenvale');
	// Fix round 2026-11-20: the Wetlands are finished on 06-wetlands at 28-29, so Fall of Dun Modr goes to Longbraid on
	// this guide's Dun Modr stop; 30-40/01's Dun Modr stop keeps it for a character who arrives without it.
	assert.ok(wetStep('accept', 472) < wetStep('turnin', 472) && wetStep('turnin', 472) < wetStep('turnin', 633), 'Fall of Dun Modr handed in at Dun Modr on this visit, before the Thandol Span');
	assert.ok(wetStep('turnin', 98245) > wetStep('turnin', 633) && wetStep('turnin', 98246) === wetStep('turnin', 98245), 'Howin\'s two hand-ins on the walk back south');
	const hills = goals(HILLSBRAD_ALLIANCE);
	assert.ok(hills.some(({ goal }) => goal.t === 'turnin' && goal.quest === 472), 'Longbraid still takes it on 30-40/01 for a character without it');
	// #1415 (flow audit: passed enders at 11-22 yd): Fallen Sky Lake and the Gleaming Crescent Necklace are done before
	// the Astranaar stop for Raene's next part (1029 -> 1030), so they go in there, not on the last stop.
	for (const q of [1035, 98027]) assert.equal(wetStep('turnin', q), wetStep('turnin', 1029), `${q} handed in on the Astranaar stop of 1029`);
	assert.ok(wetStep('turnin', 1029) < wetStep('accept', 1045) && wetStep('accept', 1045) < wetStep('turnin', 1046), 'two Astranaar stops: before Krolg and at the end of the Ashenvale trip');
	const ash = goals(ASHENVALE);
	const ashStep = (t, q) => ash[at(ash, `${t} ${q}`, is(t, q))].s;
	// Alliance 12-30 bracket review 0.3.6 kept a town stop for one quest out of 06-ashenvale. Ashenvale fix round
	// (2026-11-20, Twerkjob's back and forth): no Shael'dryn trip on the first visit; Pelturas's stardust (1034) goes in on
	// the hearth stop after the west sweep with Shindrell's and Raene's hand-ins, still no stop for one quest.
	assert.equal(ashStep('turnin', 1034), ashStep('turnin', 1008), '1034 handed in with The Zoram Strand on the hearth stop');
	assert.equal(ashStep('turnin', 1034), ashStep('turnin', 1023), 'and with Raene\'s gem');
	assert.ok(ashStep('turnin', 1034) > ash[at(ash, 'collect 5533 (Ilkrud)', (g) => g.t === 'collect' && g.item === 5533)].s, 'after the west sweep');
	// Level tidy 0.4.0 moved the Foulweald's Den Watcher and Ursas (24-25) and Dal Bloodclaw (25) to 06-wetlands at about 29
	// (2 over players at 23.3-23.5 then). Ashenvale fix round (2026-11-20): with Stonetalon before them they come at the end of
	// the first visit (about 24-25, at most one over, Careful tips): Raene gives Culling the Threat on the first stop and An
	// Aggressive Defense with the gem's hand-in; both go back to her on the last stop. 06-wetlands keeps both for a
	// character who arrives without them (`when !turnedin`).
	assert.equal(ashStep('accept', 1054), ashStep('accept', 1033), 'Culling the Threat taken on the first Astranaar stop');
	assert.equal(ashStep('accept', 1025), ashStep('turnin', 1023), 'An Aggressive Defense taken with the gem');
	assert.ok(ashStep('turnin', 1056) < ash[at(ash, 'Foulweald kills', (g) => g.t === 'kill' && g.quest === 1025)].s, 'the Foulweald after the Stonetalon Peak flight');
	for (const q of [1025, 1054]) assert.equal(ashStep('turnin', q), ashStep('turnin', 98027), `${q} handed in on the last Astranaar stop`);
	for (const q of [1025, 1054]) {
		const { step } = wet[at(wet, `accept ${q}`, is('accept', q))];
		assert.ok((step.when || []).some((p) => p.k === 'turnedin' && p.neg && [].concat(p.q).includes(1025)), `06-wetlands: ${q} only for a character without it`);
	}
	assert.ok(wetStep('turnin', 1140) < wet[at(wet, 'Dal Bloodclaw', (g) => g.t === 'collect' && g.item === 5544)].s, 'Dal Bloodclaw\'s catch-up after Maestra\'s Post');
	assert.ok(ashStep('turnin', 1008) > ash[at(ash, 'collect 5490 (Wrathtail Heads)', (g) => g.t === 'collect' && g.item === 5490)].s, 'The Zoram Strand handed to Shindrell on the last stop, by the flight master');
	assert.equal(ashStep('turnin', 294), ashStep('accept', 295), 'Ormer\'s second quest taken with the first hand-in');
	assert.ok(!ash.some(({ goal }) => goal.quest === 343), 'no walk into Stormwind Keep for Speaking of Fortitude');
	const red = goals('forever/alliance/04-redridge-mountains.guide');
	const redStep = (t, q) => red[at(red, `${t} ${q}`, is(t, q))].s;
	assert.equal(redStep('turnin', 219), redStep('turnin', 20), 'Keeshan and the rest of Lakeshire\'s hand-ins on one stop');
	assert.ok(red.some(({ goal }) => is('turnin', 34)(goal)) && !red.some(({ goal }) => goal.quest === 130), 'Bellygrub to Martie at 24; her own errand was done at 20 (03-loch-modan)');
});


// Flow review (2026-11-07) + alliance-40-50 route rework: Jungle Stalkers (40-41) run on the northern sweep right
// after Sin'Dall and hand in at Nesingwary before the Rebel Camp and final Booty Bay stop so they stay within +1.
test('forever/alliance/40-50/01-stranglethorn-vale.guide: flow re-order: Raptor Mastery handed in at Nesingwary on the way to the Rebel Camp', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const stalkers = stepOf('the Jungle Stalkers (196)', (g) => g.t === 'kill' && g.quest === 196);
	assert.ok(goals('forever/alliance/40-50/05-the-hinterlands.guide').some(({ goal }) => goal.t === 'collect' && goal.item === 3924), "Maury's foot on the level-48 Booty Bay stop");
	const turnin = stepOf('turnin 196', is('turnin', 196));
	assert.ok(stalkers < turnin, 'stalkers killed before Nesingwary turn-in');
	assert.ok(turnin < stepOf('turnin 622', is('turnin', 622)), 'handed in on the way to the Rebel Camp');
	assert.ok(turnin < stepOf('turnin 611', is('turnin', 611)), 'before the last Booty Bay stop');
});


// Flow review (2026-11-07) + alliance-40-50 route rework: Vital Supplies (1477) hands in at Darkshire on 40-50/01 and
// takes Supplies for Nethergarde (1395) straight through the Swamp of Sorrows to Quartermaster Lungertz at Nethergarde
// Keep (well within the 1-hour crate timer, zero detour).
test('forever/alliance/40-50: flow re-order: Vital Supplies and Supplies for Nethergarde handed in on 01 swamp ride', { skip }, () => {
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const s = (list, t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	assert.ok(s(stv, 'turnin', 1477) < s(stv, 'accept', 1398), 'handed to Sorigal before Watcher Biggs');
	assert.ok(s(stv, 'accept', 1395) < s(stv, 'turnin', 1395), 'Supplies for Nethergarde accepted at Darkshire and handed in at Nethergarde Keep');
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	assert.ok(!hin.some(({ goal }) => is('turnin', 1477)(goal)), 'not carried into the next guide');
	assert.ok(!hin.some(({ goal }) => is('accept', 1395)(goal)), '05: no crate taken there');
});


// Flow review (2026-11-07) + alliance-40-50 route rework: Lord Shalzaru (47) runs at the end of Feralas after Darnassus
// (hearth straight back to Feathermoon at 46+) so he is within +1; Rhapsody's Kalimdor Kocktail (1452) is dropped with
// the early Hinterlands detour.
test('forever/alliance/40-50/03-feralas.guide: flow re-order: Lord Shalzaru after the eastern loop and Darnassus; Zorbin giants left out', { skip }, () => {
	const list = goals('forever/alliance/40-50/03-feralas.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const relic = stepOf('the Mysterious Relic (2870)', (g) => g.t === 'collect' && g.quest === 2870);
	assert.ok(relic > stepOf('the yeti hides (2821)', (g) => g.t === 'collect' && g.quest === 2821), 'after the yetis');
	assert.ok(relic > stepOf('turnin 2972', is('turnin', 2972)), 'after the Darnassus hand-ins at 46+');
	assert.ok(relic < stepOf('turnin 2870', is('turnin', 2870)), 'handed in at Feathermoon right after');
	// Level tidy (0.4.0): Zorbin's giants (47-49, elite Striders around them) stay left out.
	assert.ok(!list.some(({ goal }) => [7003, 7721].includes(goal.quest)), "Zorbin's giants are left out");
});


// Flow review (2026-11-07): Alliance Un'Goro rode from Torwa to Marshal's Refuge and only came back south-east for the
// Lar'korwi glands and the wrecked raft, which lie just west of Torwa at the foot of the ramp. Since the 0.4.0 fix round
// Karna's A-Me 01 waits for the later Un'Goro visit, so the ride north is measured by the first refuge stop (Muigin).
test("forever/alliance/40-50/07-un-goro-crater.guide: flow re-order: the Lar'korwi glands and the wrecked raft on arrival, before the ride north", { skip }, () => {
	const list = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const glands = stepOf('the glands (4291)', (g) => g.t === 'collect' && g.quest === 4291);
	const refuge = stepOf('accept 4141', is('accept', 4141));
	assert.ok(glands < refuge, 'the glands before the ride north to the refuge');
	assert.equal(stepOf('turnin 3844', is('turnin', 3844)), glands, 'the raft with the glands');
	assert.equal(glands, stepOf('turnin 4290', is('turnin', 4290)) + 1, 'right after Torwa');
});


// Flow review: Alliance Felwood fills both Laris ooze jars on the southern loop (Cursed Oozes in the southern pool,
// Tainted Oozes beside Jaedenar; Jadefire Glen's 52-54 satyrs are deferred to 03-winterspring at 53+).
test('forever/alliance/50-60/02-felwood.guide: flow re-order: the ooze jars filled on the southern loop', { skip }, () => {
	const list = goals('forever/alliance/50-60/02-felwood.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const obj = (t, q, oi) => (g) => g.t === t && g.quest === q && g.oi === oi;
	assert.ok(stepOf('the Cursed Ooze jar', obj('collect', 4512, 1)) < stepOf('turnin 5157', is('turnin', 5157)), 'Cursed Oozes filled on the southern loop before leaving Felwood');
	assert.equal(stepOf('the Tainted Ooze jar', obj('collect', 4512, 2)), stepOf('the hounds (5155.1)', obj('kill', 5155, 1)), 'Tainted Oozes in Jaedenar');
	assert.ok(stepOf('the Tainted Ooze jar', obj('collect', 4512, 2)) < stepOf('turnin 5155', is('turnin', 5155)), 'before the first Sanctuary hand-ins');
});


// Flow review (2026-11-07): Alliance Winterspring picked up one Kel'Theril relic fragment on the first pass by the lake
// and came back for the other three, and rode back to Light's Hope between Corin's Crossing and the west only to hand
// in Defenders of Darrowshire, though the guide ends at the chapel.
test("forever/alliance/50-60/03-winterspring.guide: flow re-order: the four relic fragments on one pass, Defenders of Darrowshire on the last Light's Hope stop", { skip }, () => {
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const fragments = new Set(list.filter(({ goal }) => goal.t === 'collect' && goal.quest === 5245).map((e) => e.s));
	assert.equal(fragments.size, 1, 'all four fragments in one step');
	assert.ok(!list.some(({ goal }) => goal.quest === 5211), 'Defenders of Darrowshire is left out (level tidy 0.4.0: Corin\'s Crossing\'s Scourge are 57-60 at 55)');
});


// Alliance 50-60 rework: the Annals (5154) are taken from the town hall south door on the first Andorhal stop at 54.4,
// while the Temporal Parasites (4971, 55-57) are batched right after Skeletal Fragments (5537) on the return pass through
// Andorhal after Eastern Plaguelands at 55.3+ so the silo pack is at level.
test('forever/alliance/50-60/04-western-plaguelands.guide: flow re-order: the Temporal Parasites batched with Skeletal Fragments on the return pass at 55.3+', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	assert.equal(stepOf('the parasites (4971)', (g) => g.t === 'kill' && g.quest === 4971) - stepOf('Skeletal Fragments (5537)', (g) => g.t === 'collect' && g.quest === 5537), 1, 'silos straight after Skeletal Fragments on the return pass');
});


// Flow review (2026-11-07): Alliance Silithus handed Noggle's Last Hope to Beetix with Noggle standing beside him and
// only took Noggle's Lost Satchel on the next Cenarion Hold stop.
test("forever/alliance/50-60/06-silithus.guide: flow re-order: Noggle's Lost Satchel taken beside Beetix", { skip }, () => {
	const list = goals('forever/alliance/50-60/06-silithus.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	assert.equal(stepOf('accept 8282', is('accept', 8282)), stepOf('turnin 8278', is('turnin', 8278)), 'on the same stop');
});


// Final route review, Alliance 40-60 (2026-11-07): the riding trips go from the city the route already stops in (Night
// Elves from the first Stormwind stop, not a walk from the Swamp of Sorrows to Stormwind and back; Dwarves and Gnomes
// on the way out of Ironforge, not back from the Badlands); only Humans, coming from Eastvale, go by Darkshire to Booty
// Bay (the others came by boat and flew to Darkshire and back); the flight to Stormwind leaves from Booty Bay.
test('forever/alliance/40-50/01-stranglethorn-vale.guide: final review: riding trips from the city stops, no Darkshire round trip', { skip }, () => {
	const stv = 'forever/alliance/40-50/01-stranglethorn-vale.guide';
	const list = goals(stv);
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const train = (npc) => (g) => g.t === 'train' && JSON.stringify(g).includes(String(npc));
	const firstBB = stepOf('turnin 627', is('turnin', 627));
	const darkshire = list.filter(({ goal, s }) => goal.t === 'fly' && /Darkshire/.test(goal.location || '') && s < firstBB);
	assert.deepEqual(darkshire, [], 'no flight to Darkshire before the first Booty Bay stop');
	const toBB = list.filter(({ goal, s }) => goal.t === 'fly' && /Booty Bay/.test(goal.location || '') && s < firstBB);
	assert.ok(toBB.length > 0 && toBB.every(({ step }) => step.only && JSON.stringify(step.only).includes('Human')), 'the Darkshire flight to Booty Bay is the Humans\' way back from Eastvale');
	const jartsam = stepOf('Jartsam', train(4753));
	assert.ok(jartsam < stepOf('turnin 1477', is('turnin', 1477)), 'Night Elves ride from the first Stormwind stop, before Darkshire');
	assert.ok(jartsam > stepOf('turnin 1271', is('turnin', 1271)), 'after the Stormwind stop');
	for (const npc of [4772, 7954]) assert.ok(list.some(({ goal }) => train(npc)(goal)), `riding ${npc} on this guide, before the Riverglades and the Badlands`);
	const last = stepOf('turnin 600', is('turnin', 600));
	const sw = list.find(({ goal, s }) => s > last && goal.t === 'fly' && /Stormwind/.test(goal.location || ''));
	const gotoBefore = list.filter(({ s, goal }) => s === sw.s && goal.t === 'goto')[0];
	assert.equal(gotoBefore.goal.map, 1434, 'the Stormwind flight leaves from Booty Bay');
	assert.ok(!goals('forever/alliance/40-50/02-badlands.guide').some(({ goal }) => goal.t === 'fly' && /Thelsamar/.test(goal.location || '')), 'no flight back to Thelsamar in the Badlands guide');
});


// Final route review, Alliance 40-60: a player under 45 on Sardor Isle was sent to grind in Feral Scar Vale and then back
// to Feathermoon's dock for the boat to the coast. Since #1999 (0.4.0 audit) the level-45 grind comes on the mainland
// loop, before the Rage Scar yetis and the ride to Feathermoon, so it never sends you back across the water for it.
test('forever/alliance/40-50/03-feralas.guide: final review: the level-45 grind on the mainland, no boat back for it', { skip }, () => {
	const g = compiled('forever/alliance/40-50/03-feralas.guide');
	const grind = g.steps.findIndex((s) => s.goals.some((x) => x.t === 'level' && x.level === 45));
	assert.ok(grind > 0, 'the level-45 grind is in the guide');
	const fm = g.steps.findIndex((s, i) => i > grind && /Feathermoon Stronghold/.test(s.title || ''));
	assert.ok(fm > grind, 'Feathermoon after the grind');
});


// Final route review, Alliance 40-60: Suntara Stones is an escort that starts on accept; it was taken at the first
// outhouse stop and the guide left for Thorium Point. Caught! on the spot (as on the Horde side); no along lists.
test('forever/alliance/40-50/06-searing-gorge.guide: final review: Dorius taken with his escort, Caught! on the spot, no along lists', { skip }, () => {
	const list = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	assert.equal(stepOf('accept 3367', is('accept', 3367)), stepOf('complete 3367', is('complete', 3367)), 'accepted on the escort step');
	// Since 0.3.7 the escort follows the outhouse, where Dorius stands, instead of a ride back there at the end.
	assert.ok(stepOf('accept 3367', is('accept', 3367)) > stepOf('turnin 4449', is('turnin', 4449)), 'after the outhouse');
	assert.ok(stepOf('accept 3367', is('accept', 3367)) < stepOf('accept 7728', is('accept', 7728)), 'before Thorium Point');
	assert.equal(stepOf('turnin 4449', is('turnin', 4449)), stepOf('kill 5839', (g) => g.t === 'kill' && g.quest === 4449), 'Caught! with its geologists');
	assert.ok(stepOf('turnin 4449', is('turnin', 4449)) < stepOf('accept 7728', is('accept', 7728)), 'before Thorium Point');
	assert.ok(!list.some(({ step }) => step.along), 'no along lists');
});


// Final route review, Alliance 40-60: the pylon loop clockwise as the seed has it (the order crossed the crater from
// the north-east to the south-west and back east); Ironforge round the ring: Tymor before Archesonus. Since the 0.4.0
// fix round the pylons and the expedition's crate, hive and bones are worked on the second Un'Goro visit (since the
// 0.4.3 fix round on the Tanaris, Un'Goro Crater, Felwood & Winterspring guide, about 54; their mobs are 51-55): the
// loop runs one way round there. (0.4.3 fix round: Tymor's hand-in waits for the Plaguelands guide's Ironforge stop,
// so the Burning Steppes guide's opening Ironforge stop has Archesonus alone.)
test("forever/alliance/40-50/07-un-goro-crater.guide: final review: the pylon loop one way round, Ironforge in walking order", { skip }, () => {
	const first = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	assert.ok(!first.some(({ goal }) => [4288, 3881, 3882, 3883].includes(goal.quest)), 'no western pylon or expedition work on the first visit');
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const loop = [
		stepOf('the crate', (g) => g.t === 'collect' && g.quest === 3881 && g.item === 11113),
		stepOf('the Eastern Pylon', (g) => g.quest === 4287 && g.t !== 'accept' && g.t !== 'turnin'),
		stepOf('the hive wall', (g) => g.t === 'collect' && g.quest === 3883),
		stepOf('the bones', (g) => g.t === 'collect' && g.quest === 3882),
		stepOf('the Western Pylon', (g) => g.quest === 4288 && g.t !== 'accept' && g.t !== 'turnin'),
	];
	assert.deepEqual([...loop].sort((a, b) => a - b), loop, 'east side, south, south-west, west');
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	assert.ok(at(bs, 'turnin 3461', is('turnin', 3461)) < at(bs, 'accept 3702', is('accept', 3702)), 'Tymor before Archesonus on the Burning Steppes Ironforge stop');
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	assert.equal(wpl[at(wpl, 'turnin 3461', is('turnin', 3461))].s, wpl[at(wpl, 'turnin 4512', is('turnin', 4512))].s + 1, 'Tymor fallback on the Plaguelands Ironforge stop');
});


// Final route review, Alliance 40-60: the trip to Mountaineer Pebblebitty only for The Horn of the Beast's group; no
// along lists.
test('forever/alliance/50-60/01-burning-steppes.guide: final review: Pebblebitty only for the group, no along lists', { skip }, () => {
	const list = goals('forever/alliance/50-60/01-burning-steppes.guide');
	assert.ok(!list.some(({ step }) => step.along), 'no along lists');
	const trip = list.find(({ goal }) => goal.t === 'goto' && goal.map === 1432 && goal.x === 18.2);
	assert.ok(trip && (trip.step.when || []).some((w) => w.k === 'group' && [w.q].flat().includes(3181)), 'the Pebblebitty trip is the group\'s');
});


// Final route review, Alliance 40-60: Salfa where Timbermaw Hold's tunnel comes out (on 03-winterspring's return
// through Felpaw Village at 53.5+); Winterfall Activity (8464) is taken at the end of 03 for 06-silithus at 58+.
test('forever/alliance/50-60/03-winterspring.guide: final review: Salfa where the tunnel comes out, no along lists', { skip }, () => {
	const fel = goals('forever/alliance/50-60/02-felwood.guide');
	assert.ok(!fel.some(({ goal }) => goal.quest === 8464), 'no Winterfall Activity taken at 52');
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	assert.ok(!list.some(({ step }) => step.along) && !fel.some(({ step }) => step.along), 'no along lists');
	const salfa = at(list, 'turnin 8465', is('turnin', 8465));
	assert.ok(salfa < at(list, 'turnin 3783', is('turnin', 3783)), 'Salfa handed in on the way out of Timbermaw Hold before Everlook');
	const kills = new Set(list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 5082).map((e) => e.s));
	assert.equal(kills.size, 1, 'the western camp in one step');
});


// Final route review, Alliance 40-60: J.D. Collie stands 40 yd from Linken in Marshal's Refuge; A Gnome's Assistance was
// carried through Silithus. No along lists. (0.4.3 fix round: Linken's sword is on the second Un'Goro visit.)
test('forever/alliance/50-60/04-western-plaguelands.guide: final review: J.D. Collie on the first refuge stop, no along lists', { skip }, () => {
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	assert.equal(stepOf('turnin 3941', is('turnin', 3941)), stepOf('turnin 3914', is('turnin', 3914)), 'beside Linken');
	assert.ok(!list.some(({ step }) => step.along), 'no along lists');
});


// Final route review, Alliance 40-60: 04-western-plaguelands hearths from Darnassus to Ironforge (one Ironforge stop,
// no boat/flight backtrack, no tram) and makes one Stormwind stop at the end of the sweep with all cloth donations.
test('forever/alliance/50-60/04-western-plaguelands.guide: final review: Ironforge once, before Stormwind, the donations on one stop, no tram', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const sw = stepOf('turnin 7793', is('turnin', 7793));
	assert.equal(stepOf('turnin 7795', is('turnin', 7795)), sw, 'the Runecloth donation on the same stop');
	assert.equal(stepOf('turnin 7791', is('turnin', 7791)), sw, 'the Wool donation on the same stop');
	assert.ok(stepOf('turnin 7807', is('turnin', 7807)) < sw, 'Ironforge before Stormwind');
	assert.equal(list.filter(({ goal }) => goal.t === 'goto' && goal.map === 1455 && goal.x === 18.15).length, 1, 'one hearth to Ironforge');
	assert.ok(!list.some(({ goal }) => goal.t === 'goto' && /Tram/.test(goal.label || goal.text || '')), 'no tram between the two cities');
	assert.ok(!goals('forever/alliance/50-60/06-silithus.guide').some(({ goal }) => [1453, 1455].includes(goal.map)), 'no city visit on the Silithus guide');
});


// 50-60 rework: the mid-WPL Chillwind -> Stormwind -> Chillwind ping-pong (6182-6184) is cut; 04 flies to Stormwind
// once at the end of the sweep and turns in Janice's parcel (5022) there.
test('Alliance 50-60: one Stormwind flight at the end of 04-western-plaguelands, no mid-sweep ping-pong', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	for (const q of [6182, 6183, 6184]) assert.ok(!list.some(({ goal }) => goal.quest === q), `no mid-sweep ${q}`);
	const flySW = list.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Stormwind');
	assert.equal(flySW.length, 1, 'one flight to Stormwind, at the end of the sweep');
	const parcel = at(list, 'turnin 5022', is('turnin', 5022));
	assert.ok(parcel > list.indexOf(flySW[0]), 'Janice\'s parcel handed in on the one Stormwind stop');
});

// Final route review, 30-40 (2026-11-07): Alliance Stranglethorn walked from Booty Bay to the river crocolisks and back
// for one hand-in, reached the haunted island only on the northern loop, then walked from Booty Bay back to the island
// for the water elementals, on to Westfall and flew to Booty Bay; Druids trained in Stormwind by way of Ironforge and the
// tram and were then sent to Menethil's flight master; Raptor Mastery's level-40 Jungle Stalkers were an along list.
// Since the 30-40 re-order (2026-11-07) the northern loop is the second Stranglethorn visit, after Desolace (04b).
test('forever/alliance/30-40/04-stranglethorn-vale.guide: final review: the island on the first loop, crocolisks and elementals on the northern one, Druids train in Stormwind', { skip }, () => {
	const file = 'forever/alliance/30-40/04-stranglethorn-vale.guide';
	const list = goals(file);
	const stepOf = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	assert.ok(at(list, 'complete 578', is('complete', 578)) < at(list, 'turnin 605', is('turnin', 605)), 'the haunted island before the Booty Bay return');
	assert.equal(stepOf('turnin', 578), stepOf('turnin', 605), 'The Stone of the Tides handed in on that return');
	assert.ok(!list.some(({ goal }) => goal.t === 'fly' && /Booty Bay/.test(JSON.stringify(goal))), 'no flight back to Booty Bay from Westfall');
	assert.ok(!list.some(({ goal }) => [577, 601].includes(goal.quest) && goal.t !== 'accept'), 'the crocolisks and the elementals are worked on the northern loop');
	assert.equal(stepOf('accept', 577), stepOf('turnin', 578), 'their quests taken on the Booty Bay stop that ends the first loop, where Drizzlik and the Baron stand');
	assert.equal(stepOf('accept', 601), stepOf('turnin', 578), 'the elementals too');
	assert.deepEqual(compiled(file).steps.filter((st) => st.along).map((st) => st.title), [], 'no along steps');
	const druid = list.filter(forClass('DRUID'));
	assert.ok(!druid.some(({ goal }) => goal.t === 'goto' && /Ironforge|Tram/.test(JSON.stringify(goal))), 'no Ironforge or tram detour');
	const northFile = 'forever/alliance/30-40/04b-stranglethorn-vale.guide';
	const north = goals(northFile);
	const northDruid = north.filter(forClass('DRUID'));
	assert.ok(northDruid.some(({ goal }) => goal.t === 'train'), 'Druids train in Stormwind at the start of 04b-stranglethorn-vale');
	const northStep = (t, q) => north[at(north, `${t} ${q}`, is(t, q))].s;
	const croc = at(north, 'collect 4104', (g) => g.t === 'collect' && g.item === 4104);
	const elem = at(north, 'collect 3923', (g) => g.t === 'collect' && g.item === 3923);
	assert.ok(!north.some(({ goal }) => goal.t === 'accept' && [577, 601, 213].includes(goal.quest)), 'no Booty Bay stop at the start of the northern loop');
	assert.ok(croc > 0 && elem > 0, 'the crocolisks and the elementals worked on the northern loop');
	assert.equal(northStep('turnin', 577), northStep('turnin', 601), 'both handed in on the last Booty Bay stop');
	assert.ok(!north[croc].step.along && !north[elem].step.along, 'the northern loop takes the character to the crocolisks and elementals instead of leaving them as passing suggestions');
});

// Final route review, 30-40 (2026-11-07): Warriors walked from Stormwind's flight master to Wu Shen in Old Town, back to
// Elling Trias in the Trade District and on to Dashel in Old Town; the Ironforge stop, reached by flight from Southshore,
// told players to take the tram to Ironforge.
test('forever/alliance/30-40/01-hillsbrad-foothills.guide: final review: The Islander on the Dashel stop, the Ironforge tip fits the flight', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const islander = at(list, 'accept 1718', is('accept', 1718));
	assert.ok(islander > at(list, 'turnin 1447', is('turnin', 1447)) && islander < at(list, 'turnin 563', is('turnin', 563)), 'after Dashel, before the Keep');
	const hall = list[at(list, 'accept 1453', is('accept', 1453))];
	assert.doesNotMatch([].concat(hall.step.note || []).join(' '), /Deeprun Tram/, 'no tram in the Ironforge tip');
});


// Final route review, 30-40 (2026-11-07): Gleaning Our Future's four hearts drop only from level-32 elites the Goaz Stones
// call up (lint error with Forever's creature data), and the guide sent every player after them alone.
test('forever/alliance/30-40/01-hillsbrad-foothills.guide: final review: Gleaning Our Future is a group quest', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const mine = list.filter(({ goal }) => goal.quest === 98310);
	assert.ok(mine.length >= 5, 'the four hearts and the hand-in');
	for (const { step, goal } of mine) assert.ok((step.when || []).some((p) => p.k === 'group' && p.q === 98310 && !p.neg), `${goal.t} 98310 is under when group 98310`);
});

// Final route review, 30-40 (2026-11-07): Alliance Badlands 30-40 gathered the buzzard wings, then walked past Rigglefuzz
// from the Ancient Chest to Theldurin; he waited for the 40-50 Badlands guide. (Martek's Indurium is left out with
// Martek the Exiled, which Fizzle never offers on the route: Hardened Shells is skipped.)
test('forever/alliance/30-40/06-badlands.guide: final review: Rigglefuzz on the walk from the Ancient Chest to Theldurin', { skip }, () => {
	const list = goals('forever/alliance/30-40/06-badlands.guide');
	const chest = at(list, 'collect 4631', (g) => g.t === 'collect' && g.item === 4631);
	const theldurin = at(list, 'turnin 709', is('turnin', 709));
	for (const q of [703]) {
		const i = at(list, `turnin ${q}`, is('turnin', q));
		assert.ok(chest < i && i < theldurin, `turnin ${q} between the chest and Theldurin`);
	}
	assert.ok(!goals('forever/alliance/40-50/02-badlands.guide').some(({ goal }) => is('turnin', 703)(goal)), '703 not carried to 40-50');
});

// Final route review, 30-40 (2026-11-07): Alliance Wetlands & Hillsbrad put Druid training between Elling Trias's
// hand-in and accept, though Sheldras stands across the city; it now sits on the walk from the Mage Quarter, the last
// Stormwind stop before 30-40/03's flight to Menethil Harbor.
test('forever/alliance/30-40/01-hillsbrad-foothills.guide: final review: Druid training after the Mage Quarter, the last Stormwind stop', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide').filter(forClass('DRUID'));
	const train = list.findIndex(({ goal }) => goal.t === 'train');
	assert.equal(list[at(list, 'turnin 1245', is('turnin', 1245))].s, list[at(list, 'accept 1246', is('accept', 1246))].s, 'Elling Trias in one stop');
	assert.ok(train > at(list, 'accept 1301', is('accept', 1301)), 'after the Mage Quarter');
	assert.equal(list[train].s, list[list.length - 1].s, 'the last step of the guide');
	const next = goals('forever/alliance/30-40/03-ashenvale.guide');
	assert.ok(next[0].goal.t === 'goto' && /Tram to Ironforge/.test(next[0].goal.text || next[0].goal.location || ''), 'the next guide takes the Deeprun Tram from Stormwind to Ironforge');
	const firstFly = next.find(({ goal }) => goal.t === 'fly');
	assert.ok(firstFly && /Menethil/.test(JSON.stringify(firstFly.goal)), 'and flies from Ironforge to Menethil Harbor');
});


// --- J's report (#1643): the Mage Quarter stop asked for James Hyal (1301) after They Call Him Smiling Jim (1282) was
// handed in, and Connor Rivers no longer offers it: the world DB offers 1301 only while 1282 is not rewarded, both roads
// ending in Theramore. The correction closes 1301 on 1282 (forever-db/corrections/quests.json); with it applied, as
// `data build` does, the accept is passed with its reason once 1282 is done, and still asked for without it.
test(`${HILLSBRAD_ALLIANCE}: J's report (#1643): James Hyal is not asked for once They Call Him Smiling Jim is handed in`, { skip }, () => {
	const corrected = loadData(DATA);
	const fix = loadCorrections().quests['1301'];
	assert.ok(fix, 'the corrections correct 1301');
	Object.assign(corrected.quest(1301), fix.set);
	const shaman = { race: 'Dwarf', raceName: 'Dwarf', faction: 'Alliance', cls: 'SHAMAN', className: 'Shaman', level: 34 };
	const accepts = (before) => Object.values(engineRun(HILLSBRAD_ALLIANCE, shaman, {
		data: corrected,
		before,
		script: `local out = {}
			for i = 1, #E.GetGuide().steps do
				for _, g in ipairs(E.GetStepView(i).goals) do
					if g.t == "accept" and g.quest == 1301 then out[#out + 1] = g.status .. " " .. (g.unavailable or "-") .. " " .. (g.unavailableText or "") end
				end
			end
			emit(out)`,
	}));
	assert.deepEqual(accepts('w.complete({ 1282 })'), ['skipped closed No longer offered: you took “They Call Him Smiling Jim”']);
	assert.deepEqual(accepts(''), ['pending - '], 'asked for while Smiling Jim is not done');
});


// --- Alliance 30-40 re-order (2026-11-07, zone order the quest levels fit): Wetlands & Hillsbrad 30-32, then one
// crossing to Theramore for the Mirage Raceway and the Shady Rest quests (33-34; the Raceway was a crossing of its own
// at 30 in 07-thousand-needles), Stranglethorn's first loop, Desolace's first visit (it was at 32, where the route
// grinded for The Karnitol Shipwreck), Stranglethorn's northern loop (04b), then the Swamp of Sorrows, Arathi &
// Alterac and the Badlands with Desolace's south loop. High accepts wait for the visit that works them.
test('Alliance 30-40 re-order: the Mirage Raceway on the Theramore crossing, Desolace between the Stranglethorn loops, no early accepts of high quests', { skip }, () => {
	const chain = ['07-thousand-needles', '30-40/01-hillsbrad-foothills', '30-40/03-ashenvale', '30-40/04-stranglethorn-vale', '30-40/02-desolace', '30-40/04b-stranglethorn-vale', '30-40/05-arathi-highlands', '30-40/06-badlands', '30-40/06b-desolace', '40-50/01-stranglethorn-vale'];
	for (let i = 0; i + 1 < chain.length; i++) assert.equal(compiled(`forever/alliance/${chain[i]}.guide`).next, `forever/alliance/${chain[i + 1]}`, `${chain[i]} leads to ${chain[i + 1]}`);
	const dust = goals('forever/alliance/30-40/03-ashenvale.guide');
	for (const q of [1302, 1264, 1284, 1253, 1319, 1320, 1110, 1104, 1105, 1176, 1135]) assert.ok(dust.some(({ goal }) => is('turnin', q)(goal)), `30-40/03 hands in ${q}`);
	assert.ok(!dust.some(({ goal }) => goal.quest === 1175), 'A Bump in the Road\'s Saltstone Gazers (34-35) are left out at 32-33 (level tidy)');
	assert.equal(dust.filter(({ goal }) => goal.t === 'goto' && /Boat to/.test(goal.text || goal.location || '')).length, 2, 'one crossing: the boat there and the boat back');
	assert.ok(!goals(THOUSAND_NEEDLES).some(({ goal }) => [1110, 1104, 1179, 5762, 1106].includes(goal.quest)), '07 no longer crosses to the Mirage Raceway');
	// Martek the Exiled (1106) needs both 1104 and 1105 handed in (preAll): taken after them at the Raceway, worked in
	// the Badlands at the end of 30-40, and News for Fizzle (1137) handed in on 40-50/04's Raceway stop.
	assert.ok(at(dust, 'turnin 1105', is('turnin', 1105)) < at(dust, 'accept 1106', is('accept', 1106)) && at(dust, 'turnin 1104', is('turnin', 1104)) < at(dust, 'accept 1106', is('accept', 1106)), 'Martek the Exiled after Salt Flat Venom and Hardened Shells');
	const bad = goals(BADLANDS);
	const badStep = (t, q) => bad[at(bad, `${t} ${q}`, is(t, q))].s;
	assert.equal(badStep('turnin', 1106), badStep('accept', 703), 'Martek on the first Valley of Fangs stop, with Rigglefuzz');
	assert.equal(badStep('accept', 1108), badStep('accept', 703), 'Indurium accepted at Martek and deferred to 40-50/02-badlands');
	assert.ok(goals('forever/alliance/40-50/04-tanaris.guide').some(({ goal }) => is('turnin', 1137)(goal)), 'News for Fizzle handed in at the Raceway in 40-50/04');
	const late = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	for (const q of [1284, 1253, 1319, 1320]) assert.ok(!late.some(({ goal }) => goal.quest === q), `40-50/01 no longer carries ${q}`);
	assert.ok(late.some(({ goal }) => is('accept', 1265)(goal)), '40-50/01 takes The Missing Diplomat on at Theramore');
	// The Karnitol Shipwreck (1454-1455) opens on 30-40/02 and carries the satchel errand (1456) to 30-40/06b.
	assert.ok(goals('forever/alliance/30-40/02-desolace.guide').some(({ goal }) => is('accept', 1456)(goal)), 'The Karnitol Shipwreck satchel errand taken on the first Desolace visit');
	assert.ok(goals(DESOLACE_SOUTH).some(({ goal }) => goal.t === 'collect' && goal.quest === 1456), '06b works Karnitol\'s Satchel on the north-west coast');
	assert.ok(!goals(HILLSBRAD_ALLIANCE).some(({ goal }) => is('accept', 707)(goal)), 'Ironband Wants You! (37) is not taken at 32');
	assert.ok(goals(ARATHI).some(({ goal }) => is('accept', 707)(goal)), 'it is taken on the Ironforge stop before Loch Modan');
	assert.ok(!goals('forever/alliance/30-40/04b-stranglethorn-vale.guide').some(({ goal }) => is('accept', 209)(goal)), 'Skullsplitter Tusks (42) is not taken at 37');
	assert.ok(at(late, 'accept 209', is('accept', 209)) < at(late, 'turnin 209', is('turnin', 209)), 'it is taken in 40-50/01 before its trolls');
	for (const g of ['30-40/02-desolace', '30-40/03-ashenvale', '30-40/04b-stranglethorn-vale']) {
		const along = compiled(`forever/alliance/${g}.guide`).steps.filter((st) => st.along);
		const goals = along.map((st) => [st.along, st.goals.map((go) => [go.t, go.quest, go.item, go.optional])]);
		const tiger = [['rebel', [['turnin', 188, undefined, true]]]];
		assert.deepEqual(goals, g === '30-40/04b-stranglethorn-vale' ? tiger : [], `${g}: only the ready hand-in belongs on the camp's Along list`);
	}
});


test("Alliance: Ajeck's optional hand-in only appears at the hunters' camp once the paw is ready", { skip }, () => {
	const pack = buildSimPack(['forever/alliance/30-40/04b-stranglethorn-vale.guide']);
	try {
		const guide = pack.guides[0];
		const stepOf = (q, t) => guide.steps.findIndex(s => s.goals.some(g => g.quest === q && g.t === t)) + 1;
		const hunt = stepOf(195, 'kill'), camp = stepOf(195, 'turnin'), handIn = stepOf(188, 'turnin');
		const hill = stepOf(188, 'collect'), port = stepOf(577, 'turnin');
		assert.ok(hunt && camp && handIn);
		const [seen] = playGuide(pack, guide, { race: 'Human', cls: 'WARRIOR', faction: 'Alliance',
			before: `w.setLevel(36); w.complete({187,194}); w.accept(195,{10},"Raptor Mastery")
				w.accept(188,{{type="item",text="Paw of Sin'Dall",required=1}},"Tiger Mastery")`,
			script: `local E, w = Polestar.Engine, stub.world
				local function settle() stub.advance(.6); stub.advance(.6) end
				local function listed(verb)
					for _,row in ipairs(E.GetAlong()) do
						for _,g in ipairs(row.goals) do if g.quest==188 and g.t==(verb or "turnin") then return true end end
					end
					return false
				end
				w.moveTo(1434,24.8,13.0); E.SkipUpTo(${hill}); settle()
				assert(E.GetLiveStep()==${hill}, "a holder at 36 is actually led to the hill")
				local aim=E.GetWaypoint(); assert(aim and aim.map==1434 and aim.x and aim.y)
				local goal=E.GetGuide().steps[aim.stepIndex or E.GetLiveStep()].goals[aim.goalIndex]
				assert(goal.t=="goto" and math.abs(goal.x-31.47)<.02 and math.abs(goal.y-15.5)<.02)
				w.moveTo(aim.map,aim.x,aim.y); settle()
				assert(E.GetLiveStep()==${hunt}, "reaching the hill without a paw continues to the raptors")
				w.finish(195); settle()
				w.moveTo(1434,35.56,10.57); settle()
				assert(E.GetLiveStep()==${camp})
				local out = { premature=listed(), huntStillListed=listed("collect"), earlyAim=E.AimAlong(${handIn},1),
					earlyRow=E.GetStepView(${handIn}).goals[1].status }
				for _,row in ipairs(E.GetWhileHereList()) do assert(row.quest~=188 or row.t~="turnin") end
				w.turnIn(195); settle()
				local wp=E.GetWaypoint()
				out.nextQuest=E.GetGuide().steps[wp.stepIndex or E.GetLiveStep()].goals[wp.goalIndex].quest
				w.addItem(3879); w.progress(188,1,1); settle()
				out.ready=listed(); out.canAim=E.AimAlong(${handIn},1); settle()
				wp=E.GetWaypoint(); out.giver=E.GetGuide().steps[wp.stepIndex].goals[wp.goalIndex].npc
				w.turnIn(188); w.removeItem(3879); settle(); out.after=listed()
				emit(out)` });
		assert.deepEqual(seen, { premature: false, huntStillListed: false, earlyAim: false, earlyRow: 'na', nextQuest: 196,
			ready: true, canAim: true, giver: 717, after: false });
		const [left] = playGuide(pack, guide, { race: 'Human', cls: 'WARRIOR', faction: 'Alliance',
			before: `w.setLevel(36); w.complete({187,194}); w.accept(195,{10}); w.accept(188,{1}); w.moveTo(1434,24.8,13)`,
			script: `local E,w=Polestar.Engine,stub.world
				E.SkipUpTo(${hill}); stub.advance(1); local a=E.GetWaypoint(); assert(a and E.GetLiveStep()==${hill})
				w.moveTo(a.map,a.x,a.y); stub.advance(1); assert(E.GetLiveStep()==${hunt})
				w.moveTo(1434,28.3,77.6); E.SkipUpTo(${port}); stub.advance(1)
				for _,s in ipairs(E.GetAlong()) do for _,g in ipairs(s.goals) do
					assert(g.quest~=188, "no tiger hunt or unpaid paw follows the player to Booty Bay")
				end end
				emit(Polestar.Compat.IsOnQuest(188))` });
		assert.equal(left, true, 'leaving without a paw keeps Tiger Mastery for the later visit');
	} finally { pack.dispose(); }
});


// Fitz's pick on #3782 (with #3783 and #3786): three players found James Halloran no longer offers Crimson Crate
// Delivery (98240) once Razormaw Needling (98245), the quest it leads to, is done, and 06-wetlands asked for the crate
// after handing Needling in to Howin. The crate and its hand-in are left out of both Alliance guides. Sweep (every
// route, any accept after the route handed in the quest the data's `next` names) finds 39 more, listed in the pull
// request. A `next` link is no proof that a quest closes the one before it, so the case pins the reported pair and
// the others wait for a recordings check each.
const CLOSED_BY = [{ quest: 98240, by: 98245 }];

test('Every route (#3782, #3783, #3786): no quest is accepted after the route has handed in the quest that closes it', { skip }, () => {
	for (const side of ['Alliance', 'Horde']) {
		for (const { who, list } of routes(side)) {
			const done = new Set();
			for (const e of list) {
				if (e.goal.t === 'turnin') done.add(e.goal.quest);
				if (e.goal.t !== 'accept') continue;
				for (const { quest, by } of CLOSED_BY) {
					if (e.goal.quest === quest) assert.ok(!done.has(by), `${who}: ${where(e)} accepts ${quest} after ${by} was handed in`);
				}
			}
		}
	}
	for (const guide of [WETLANDS, HILLSBRAD_ALLIANCE]) {
		assert.ok(!goals(guide).some(({ goal }) => goal.quest === 98240), `${guide}: no Crimson Crate Delivery step`);
	}
});


test('Wetlands (#1184, #1206): Whelgar\'s and Rethiel\'s chain quests come after the hand-in that opens them', { skip }, () => {
	const wet = goals('forever/alliance/06-wetlands.guide');
	const hb = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const idx = (list, t, q) => at(list, `${t} ${q}`, (g) => g.t === t && g.quest === q);
	assert.ok(idx(wet, 'turnin', 299) < idx(wet, 'accept', 98216), 'Understanding Our Present after Uncovering the Past (#1206)');
	for (const t of ['collect', 'turnin']) {
		const g = wet.find(({ goal }) => goal.t === t && goal.quest === 98216);
		// #1415: the hand-in waits for the quest to be complete (an onquest gate held an incomplete keystone run there).
		assert.ok((g.step.when || []).some((p) => ['onquest', 'complete'].includes(p.k) && [].concat(p.q).includes(98216)), `the keystone's ${t} only with 98216 in the log`);
	}
	assert.ok(idx(wet, 'turnin', 98216) < idx(wet, 'accept', 98310), 'Gleaning Our Future after Understanding Our Present');
	assert.ok(wet[idx(wet, 'accept', 98310)].step.when.some((p) => p.k === 'turnedin' && [].concat(p.q).includes(98216)), 'Gleaning Our Future only once 98216 is handed in (98216 is optional)');
	assert.ok(idx(wet, 'turnin', 275) < idx(wet, 'accept', 98283), 'Carnage after Fen Creeper');
	assert.ok(!wet.some(({ goal }) => goal.t === 'accept' && goal.quest === 98313), 'For Further Study is not taken on the first dig visit');
	assert.ok(idx(hb, 'turnin', 98310) < idx(hb, 'accept', 98313), 'For Further Study after Gleaning Our Future');
	assert.ok(idx(hb, 'turnin', 637) < idx(hb, 'accept', 683), "Sara Balloo's Plea after Sully Balloo's Letter");
});


// --- Alliance 40-60 order: Burning Steppes opens with SW Azshara and Blasted Lands before Dreadmaul Rock (no
// Chillwind Camp detour in 01); Chillwind Camp starts directly on 04-western-plaguelands. High-level accepts wait
// for a later visit at the right level.
test('Alliance 40-60 order: no Chillwind detour in 01, high accepts on the later visit', { skip }, () => {
	const A = (g) => `forever/alliance/${g}.guide`;
	const bs = goals(A('50-60/01-burning-steppes'));
	const pos = (list, t, q) => at(list, `${t} ${q}`, is(t, q));
	assert.ok(!bs.some(({ goal }) => [5090, 5092, 5216].includes(goal.quest)), '01 no longer detours to Chillwind Camp');
	const wpl = goals(A('50-60/04-western-plaguelands'));
	assert.ok(pos(wpl, 'turnin', 5217) < pos(wpl, 'accept', 5219), 'the cauldron done on the Plaguelands sweep, before Dalson\'s Tears');
	assert.ok(!bs.some(({ goal }) => goal.t === 'collect' && goal.quest === 3661), 'no feather stop in the Burning Steppes guide');
	assert.ok(pos(bs, 'accept', 3702) < pos(bs, 'accept', 3823), 'Archesonus on the Ironforge stop before the Steppes');
	assert.ok(!goals(A('40-50/07-un-goro-crater')).some(({ goal }) => goal.quest === 3702 || goal.quest === 3701 || goal.quest === 4504), 'no 54s taken at 49 in Un\'Goro\'s guide');
	const ws = goals(A('50-60/03-winterspring'));
	assert.ok(pos(ws, 'turnin', 4493) <= pos(ws, 'accept', 4504), 'Super Sticky from Tran\'rek on the later Gadgetzan stop');
	assert.ok(pos(ws, 'accept', 6604) < pos(ws, 'turnin', 4863), 'Jaron\'s chain through Jaron\'s Wagon on the Winterspring loop');
	assert.ok(!ws.some(({ goal }) => goal.quest === 4864), '03 defers Jaron\'s Supplies (4864) to 06-silithus at 58+');
	assert.ok(!goals(A('50-60/02-felwood')).some(({ goal }) => [6604, 4861, 4863, 4864].includes(goal.quest)), 'not on the first pass through Winterspring at 52');
	assert.equal(wpl[pos(wpl, 'accept', 5281)].s, wpl[pos(wpl, 'turnin', 6021)].s, 'The Restless Souls from Caretaker Alen on the second Light\'s Hope stop at 55+');
	assert.ok(pos(wpl, 'turnin', 5281) > pos(wpl, 'accept', 5281), 'and handed to Egan in Terrordale');
	assert.ok(!goals(A('40-50/02-badlands')).some(({ goal }) => is('accept', 2877)(goal)), 'Skulk Rock Clean-up not at 42.6');
	assert.ok(goals(A('40-50/04-tanaris')).some(({ goal }) => is('accept', 2877)(goal)), 'but on the Aerie Peak landing after Tanaris');
});


test('Alliance 40-60 order: the quests the route passes are taken (... and Bugs, the Western Plaguelands givers on the way east)', { skip }, () => {
	const A = (g) => `forever/alliance/${g}.guide`;
	const stv = goals(A('40-50/01-stranglethorn-vale'));
	assert.ok(at(stv, 'turnin 1204', is('turnin', 1204)) <= at(stv, 'accept 1258', is('accept', 1258)), '... and Bugs with Mudrock Soup');
	assert.ok(stv.some(({ goal }) => goal.t === 'collect' && goal.quest === 1258), 'the crawler legs on the Swamp of Sorrows shore');
	assert.ok(goals(A('40-50/02-badlands')).some(({ goal }) => is('turnin', 1258)(goal)), 'back to Morgan Stern at Theramore');
	const wpl = goals(A('50-60/04-western-plaguelands'));
	for (const q of [5097, 5219, 4984]) assert.ok(wpl.some(({ goal }) => is('accept', q)(goal)), `${q} taken where the Plaguelands sweep passes its giver`);
});


// ... and Bugs' crawler legs drop from the Silt Crawlers (40-41) and the Monstrous Crawlers (43-44) of the Swamp of
// Sorrows' shore. With Stranglethorn's top-ups gone the level model plays this leg at about 40.7, and the unpinned goal
// led the arrow to the Monstrous Crawlers' stretch (94.6,28.6): it now points at the Silt Crawlers' north end, and the
// step's Careful line names the Monstrous Crawlers.
test('Alliance 40-50: ... and Bugs\' crawler legs come from the Silt Crawlers at the shore\'s north end', { skip }, () => {
	const guide = 'forever/alliance/40-50/01-stranglethorn-vale.guide';
	const list = goals(guide);
	const legs = list[at(list, 'collect 5938', (g) => g.t === 'collect' && g.quest === 1258)].goal;
	assert.ok(legs.x < 86 && legs.y < 16, `the legs' point among the Silt Crawlers (${legs.x},${legs.y})`);
	assert.match(stepTips(guide, /collect 5938 quest 1258/).join(' '), /Careful: .*Monstrous Crawlers \(43-44\)/);
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.at && f.at.quest === 1258 && /Monstrous Crawlers/.test(f.tip || '')), 'a guide-fixes record carries the tip');
});


// #934: Winterspring's "Level 55.05" top-up ground on "Timbermaw Mystic" during the Timbermaw quests; killing
// Timbermaw costs their reputation (Forever TDB creature_onkill_reputation: 11552 -25 with 576), and the
// point was a lone Winterfall Runner. The top-up ground the Winterfall camp by Frostfire Hot Springs
// (7441/7442 +5/+6 with 576). Since the 0.4.3 fix round there is no top-up at all: the camp is worked for Donova's
// quests, and no step of the Alliance 50-60 guides kills Timbermaw.
test('#934: Winterspring (Alliance): the level 55.05 top-up grinds Winterfall furbolgs, never Timbermaw', { skip }, () => {
	for (const name of ['02-felwood', '03-winterspring']) {
		const list = goals(`forever/alliance/50-60/${name}.guide`);
		assert.ok(!list.some(({ goal }) => goal.t === 'level'), `${name}: no top-up`);
		for (const { step, goal } of list) {
			if (goal.t === 'kill') assert.doesNotMatch(`${goal.text || ''} ${goal.npcName || ''}`, /Timbermaw/, `${step.label || step.title}: nothing kills Timbermaw`);
		}
	}
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	const camp = ws[at(ws, 'the Winterfall camp', (g) => g.t === 'kill' && g.quest === 5082)];
	assert.match(camp.step.title, /Frostfire/, 'the Frostfire Hot Springs camp');
});


// Final route review for 0.3.5 (Alliance Badlands 38-39): Lotwil's level 42 bracers were listed at his
// hand-in with no word on where they drop (the Greater Rock Elementals, 42-44, in the south-west); a note
// said Lotwil's next test needs crafted gear (that is Lucien's quest); and another said the skeleton's next
// task, Murdaloc, waits for a later guide right under the accept of Murdaloc itself.
test('Alliance Badlands: Lotwil\'s bracers, Lucien\'s crafted bracers and Murdaloc are described as they are', { skip }, () => {
	const guide = 'forever/alliance/30-40/06-badlands.guide';
	// Level tidy (0.4.0): the Bracers of Rock Binding (Greater Rock Elementals 42-44) are left out at 39.
	assert.ok(!goals(guide).some(({ goal }) => [712, 716].includes(goal.quest)), 'no Study of the Elements: Rock (712) or Lucien\'s trade (716)');
	const skips = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.skip;
	for (const q of [712, 716]) assert.ok(skips.some((e) => e.q === q), `route-fixes skips ${q}`);
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
	assert.doesNotMatch(text, /Lotwil's next test needs crafted gear/);
	assert.doesNotMatch(text, /The skeleton's next task, Murdaloc/);
});


// Final route review for 0.3.5 (Alliance Stranglethorn 33-35): the basilisk step's tip must say the way the route
// really takes there; it said to walk back north to a mine in the middle of the jungle. Since #2419 (0.4.1) the
// loop starts at Booty Bay and reaches the basilisks west of Nesingwary's camp, with no flight to Sentinel Hill.
test('Alliance Stranglethorn: the basilisk step\'s tip gives the way from Nesingwary\'s camp', { skip }, () => {
	const guide = 'forever/alliance/30-40/04-stranglethorn-vale.guide';
	const list = goals(guide);
	const nesingwary = at(list, 'turnin 194', is('turnin', 194));
	const shards = at(list, 'collect 3918 quest 605', (g) => g.t === 'collect' && g.quest === 605);
	assert.ok(shards < nesingwary, 'the lower-level Savage Coast basilisks run before Elder Tigers and the Nesingwary hand-ins');
	assert.ok(!list.some(({ goal }) => goal.t === 'fly' && /Sentinel Hill/.test(goal.location || '')), 'no flight to Sentinel Hill');
	const [tip] = stepTips(guide, /collect 3918 quest 605\b/);
	assert.doesNotMatch(tip, /back north|middle of the jungle|Sentinel Hill/);
	assert.match(tip, /Rebel Camp/);
});


// Final route review for 0.3.5 (Alliance 30-32): the route flies into Ironforge and hands in at the Hall of
// Explorers and to Magni on the High Seat, but both steps were titled "Deeprun Tram", which this visit
// never takes (it flies on to Stormwind).
test('Alliance Hillsbrad 30-32: the Ironforge steps are not titled after the tram', { skip }, () => {
	const steps = compiled('forever/alliance/30-40/01-hillsbrad-foothills.guide').steps;
	assert.deepEqual(steps.filter((s) => /Deeprun Tram/.test(s.title || '')).map((s) => s.title), []);
	const stormpike = steps.find((s) => s.goals.some((g) => g.t === 'accept' && g.quest === 1453));
	assert.equal(stormpike.title, 'Hall of Explorers');
});


// Final route review for 0.3.5 (Alliance 30-40): Bartolo's Yeti Fur Cloak (565) also wants a Hillman's
// Cloak and a Bolt of Woolen Cloth, which no vendor sells and no step gets. It is optional, with its yeti
// cave only for players who took it, and a route-fixes record keeps it so.
test('Alliance 30-40: Bartolo\'s Yeti Fur Cloak is optional and says what it needs', { skip }, () => {
	for (const item of [3719, 2997]) assert.deepEqual(refData().items[item].vendors || [], [], `${item} is not sold`);
	const first = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const acc = first[at(first, 'accept 565', is('accept', 565))];
	assert.ok(acc.goal.optional, 'the accept is optional');
	assert.match(acc.goal.note || '', /Hillman's Cloak/);
	const fur = first[at(first, 'collect 3720', (g) => g.t === 'collect' && g.quest === 565)];
	assert.ok(fur.goal.optional || /565/.test(JSON.stringify(fur.step.when || fur.step.conditions || '')), 'the yeti fur is only for those on it');
	assert.ok(['3719', '2997'].every((item) => (acc.step.when || []).some((p) => p.k === 'has' && !p.neg && String([p.item ?? p.q ?? p.id].flat()[0]) === item)), 'the accept step shows only with the cloak and the cloth in the bags');
	const last = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	const hand = last[at(last, 'turnin 565', is('turnin', 565))];
	assert.ok(hand.goal.optional || (hand.step.when || []).some((p) => ['complete', 'onquest'].includes(p.k) && !p.neg && [p.q].flat().includes(565)), 'the hand-in is only for those on it');
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.optional.find((o) => o.q === 565);
	assert.ok(rec, 'optional is a record');
});


// Final route review for 0.3.5 (Alliance 32-33): from the Mirage Raceway the guide walked back west to the
// Great Lift, north through the Barrens and east through Dustwallow to Theramore (about 5,800 yd). It now
// takes the road south to Gadgetzan (about 1,000 yd), learns the flight path and flies to Theramore.
test('Alliance Thousand Needles: from the Raceway to Gadgetzan and a flight to Theramore, not back through the Barrens', { skip }, () => {
	const list = goals('forever/alliance/30-40/03-ashenvale.guide');
	const race = at(list, 'turnin 1176', is('turnin', 1176));
	const fp = at(list, 'getfp Gadgetzan', (g) => g.t === 'getfp' && /Gadgetzan/.test(g.location || ''));
	const fly = at(list, 'fly Theramore', (g) => g.t === 'fly' && /Theramore/.test(g.location || ''));
	const fiora = at(list, 'turnin 1135', is('turnin', 1135));
	assert.ok(race < fp && fp < fly && fly < fiora, 'Raceway, Gadgetzan, the flight, then Theramore');
	assert.ok(!list.slice(race, fiora).some(({ goal }) => goal.t === 'goto' && goal.map === 1445 && goal.x < 40), 'no walk past the Shady Rest Inn');
});


// Final route review before 0.3.5, Alliance 40-60: the Gadgetzan stop told the player to skip Sprinkle's next
// ingredient ("the route never brings it back") right before accepting it. Level tidy 0.4.0: The Thirsty Goblin's
// Thistleshrub Valley (48-50) waits for the Un'Goro guide's Gadgetzan landing, after the route's last Hinterlands
// visit, so Sprinkle's Secret Ingredient is left out (route-fixes skip) and no step sends you for its water.
test('forever/alliance/40-50/04-tanaris.guide: final review: Sprinkle\'s Secret Ingredient runs across Tanaris, Hinterlands and Un\'Goro', { skip }, () => {
	const tan = goals('forever/alliance/40-50/04-tanaris.guide');
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const un = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	assert.ok(at(tan, 'turnin 2605', is('turnin', 2605)) < at(tan, 'turnin 2606', is('turnin', 2606)), '2605 -> 2606 handed in at Gadgetzan on 04-tanaris');
	assert.ok(at(tan, 'turnin 2606', is('turnin', 2606)) < at(tan, 'accept 2641', is('accept', 2641)), '2641 accepted at Sprinkle before leaving Tanaris');
	at(hin, 'collect 8526 (2641)', (g) => g.t === 'collect' && g.quest === 2641 && g.item === 8526);
	assert.ok(at(un, 'turnin 2641', is('turnin', 2641)) < at(un, 'turnin 2661', is('turnin', 2661)), '2641 -> 2661 -> 2662 finished on 07-un-goro-crater');
});


// Final route review before 0.3.5, Alliance 40-60: the Burning Steppes topped up to 51.39 on the Dreadmaul Rock
// ogres on the way to Flame Crest, then rode back to the same ogres for a top-up to 52 right after the Flame Crest
// accepts. Nothing between gives experience: one top-up to 52 on the way (guide-fixes level record). Level tidy 0.4.0:
// the one top-up comes before Extinguish the Firegut's kills (the rock's Brutes are 52-53), on the Firegut Ogres.
// 0.4.3 fix round: Azshara (whose top-up to 51.3 came first) moved to the end of the guide, and the top-up went with
// it: no ride back to the ogres and no grind between the Flame Crest accepts and their hand-ins; the Brutes (52) carry
// a Careful line.
test('forever/alliance/50-60/01-burning-steppes.guide: final review: one top-up to 52 at Dreadmaul Rock before its Brutes and Flame Crest, no ride back', { skip }, () => {
	const list = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const crest = at(list, 'accept 4726', is('accept', 4726));
	const kills = at(list, 'kill 7035 (Firegut Brute)', (g) => g.t === 'kill' && g.quest === 3823);
	const grinds = list.filter(({ goal }) => goal.t === 'level');
	assert.ok(grinds.filter(({ s }) => s > list[at(list, 'accept 3823', is('accept', 3823))].s && s < list[kills].s).length <= 1, 'at most one top-up before the Dreadmaul kills');
	const after = list.findIndex(({ goal }) => goal.t === 'turnin' && goal.quest === 4726);
	assert.ok(!grinds.some(({ s }) => s > list[crest].s && s < list[after].s), 'no top-up between the Flame Crest accepts and their hand-ins');
	assert.match([].concat(list[kills].step.note || []).join(' '), /Careful:[^"]*Brutes[^"]*52/, 'the Brutes named');
});


// Final route review before 0.3.5, Alliance 40-60: Searing Gorge starts at the Grimesilt outhouse in the south-east
// (Caught!), but the ride in from Thelsamar was described on the later Thorium Point step, and the outhouse step
// said to ride east across the Cauldron. Both tips are records now.
test('forever/alliance/40-50/06-searing-gorge.guide: final review: the ride in is on the first stop, Thorium Point from the dig site', { skip }, () => {
	const guide = 'forever/alliance/40-50/06-searing-gorge.guide';
	const list = goals(guide);
	const outhouse = list[at(list, 'accept 4449', is('accept', 4449))];
	const point = list[at(list, 'accept 7722', is('accept', 7722))];
	assert.ok(outhouse.s < point.s, 'the outhouse comes first');
	assert.match(outhouse.step.note, /Thelsamar/, 'the first stop says how to get in');
	assert.doesNotMatch(point.step.note, /Thelsamar/, 'Thorium Point starts from the dig site');
	const recs = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	for (const quest of [4449, 7722]) {
		const rec = recs.find((f) => f.at.quest === quest && f.at.goal === 'accept' && f.tip);
		assert.ok(rec, `${quest}: the tip is a record`);
		assert.deepEqual(stepTips(guide, new RegExp(`^  accept ${quest}\\b`)), [rec.tip]);
	}
});


// Final route review before 0.3.5, Alliance 40-60: the 58 Light's Hope stop handed Villains of Darrowshire to Carlin
// Redpath, walked to Caretaker Alen, and came back to Carlin for Heroes of Darrowshire, under a tip from an older
// order ("ride on north to Chillwind Camp and fly to Light's Hope Chapel"). Carlin's hand-ins are one visit now.
// (0.4.3 fix round: the Plaguelands sweep's first Light's Hope stop hands Uncle Carlin and Brother Carlin to Carlin
// together, then the Duke and Caretaker Alen; Villains comes back to him from the middle of the zone.)
test('forever/alliance/50-60/06-silithus.guide: final review: Carlin Redpath\'s two hand-ins in one visit, then Caretaker Alen', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	const [uncle, brother, villains, alen] = [idx('turnin', 5241), idx('turnin', 5210), idx('accept', 5181), idx('accept', 6021)];
	assert.ok(uncle < brother && brother < villains && villains < alen, 'Carlin, Carlin, Carlin, then Alen');
	assert.ok(!list.slice(uncle, alen + 1).some(({ goal }) => !['accept', 'turnin', 'getfp', 'note'].includes(goal.t)), 'one chapel visit, no travel or other work between');
	assert.ok(!list.slice(uncle, alen + 1).some(({ step }) => /Chillwind/.test(step.note || '')), 'no tip about riding to Chillwind Camp');
});


// Final route review before 0.3.5, Alliance 40-60: after Winterspring's top-up to 55.05 (before the Everlook
// hand-ins) the guide still said "Short of level 54 after the yetis? Run the Sunken Temple" and "keep killing yetis
// until level 54: Harlo's wildkin quests are red before that" (Harlo's quests are in the last guide, at 58-59).
// 0.4.3 fix round: the top-up is gone and the Winterspring loop is played at 55-57: no level-54 advice anywhere.
test('forever/alliance/50-60/03-winterspring.guide: final review: no level-54 advice after the top-up to 55', { skip }, () => {
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	const steps = list.filter(({ step }, i, a) => i === 0 || step !== a[i - 1].step).map(({ step }) => step);
	for (const step of steps) {
		const text = [step.note || '', ...step.goals.filter((g) => g.t === 'note').map((g) => g.text)].join(' ');
		assert.doesNotMatch(text, /level 54\b/, `"${step.title}" asks for a level the player already has`);
	}
});


// Final route review before 0.3.5, Alliance 40-60: texts in the last guide from an older order. The Felwood stop
// said to ride out of Astranaar (the route flies to Talrendis Point), Everlook said to ride back to Talrendis Point
// right after the flight from there, Ranshalla's hand-in said her escort comes later (it is the next goal), and the
// Dire Maul note pointed at a Rabid Shardtooth grind the guide doesn't have (its grind is in Terrordale).
// 0.4.3 fix round: Felwood's second visit is on the Tanaris, Un'Goro Crater, Felwood & Winterspring guide, by the
// flight to Astranaar; the Silithus guide is Silithus alone and needs no grind to 60.
test('forever/alliance/50-60/06-silithus.guide: final review: travel tips and notes match the route', { skip }, () => {
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	const texts = ({ step, goal }) => [step.note || '', goal.note || '', goal.t === 'note' ? goal.text : ''].join(' ');
	const sanctuary = list[at(list, 'turnin 5159', is('turnin', 5159))];
	const flight = list.slice(0, list.indexOf(sanctuary)).reverse().find(({ goal }) => goal.t === 'fly');
	assert.match(flight.goal.location || flight.step.title, /Talrendis Point/, 'the route lands at Talrendis Point (instead of overflying it to Astranaar)');
	const way = list.slice(list.indexOf(flight) + 1, list.indexOf(sanctuary) + 1);
	assert.ok(way.some((e) => /Azshara|Talrendis/.test(texts(e))) && !way.some((e) => /Astranaar/.test(texts(e))), 'and the Azshara/Felwood approach matches the flight');
	for (const name of ['03-winterspring', '04-western-plaguelands', '06-silithus']) {
		const g = goals(`forever/alliance/50-60/${name}.guide`);
		assert.ok(!g.some(({ goal }) => goal.t === 'note' && /Dire Maul/.test(goal.text)), `${name}: no Dire Maul note`);
	}
	// (0.4.3 fix round, Main's decision: the guide ends on its last hand-in, then one step for a player still under 60,
	// which sends them to a dungeon with a group and names no mob camp.)
	const six = goals('forever/alliance/50-60/06-silithus.guide');
	const lv = six.filter(({ goal }) => goal.t === 'level');
	assert.ok(lv.length === 1 && six.indexOf(lv[0]) === six.length - 1, 'one level-60 step, last');
	assert.ok(!lv[0].goal.grind && lv[0].step.when.some((p) => p.k === 'level'), 'no grind camp, only under 60');
	assert.match((lv[0].step.tips || []).join(' ') + JSON.stringify(lv[0].step), /run the Scholomance dungeon/, 'a dungeon with a group');
});


// Final route review before 0.3.5, Alliance 40-60: texts from an older order. Vital Supplies was "for Nethergarde
// Keep, keep it" though Watchmaster Sorigal in Darkshire takes it a few steps later; the Ironforge stop opened with
// the tram ride already taken and said the next guide flies to Thelsamar (this one does); Sigrun Ironhew's dig was two
// steps with the way in on the second; Feralas said you end at the dock with Thalanaar still to come; Felwood said
// to ride out of Astranaar on its second stop; Un'Goro's "Bind and train" binds nowhere. Since the 0.4.0 fix round
// Scrounging (733) is handed to Sigrun on 30-40/06, where it is taken (40-50/02 handed it in a second time): the
// Badlands guide's one Sigrun stop is Fiery Blaze Enchantments' accept, with the way in.
test('alliance 40-60: final review: travel tips, notes and titles match where the player is', { skip }, () => {
	const texts = ({ step, goal }) => [step.note || '', goal.note || '', goal.t === 'note' ? goal.text : ''].join(' ');
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const supplies = stv[at(stv, 'accept 1477', is('accept', 1477))];
	assert.ok(stv.some(({ goal }) => goal.t === 'turnin' && goal.quest === 1477), 'Vital Supplies is handed in on this guide');
	assert.doesNotMatch(supplies.goal.note || '', /Nethergarde/, 'so it is not "for Nethergarde Keep"');
	const roetten = stv[at(stv, 'turnin 1467', is('turnin', 1467))];
	assert.doesNotMatch(roetten.step.note || '', /Tram|next guide/, 'the Ironforge stop starts in Ironforge');
	const badlands = goals('forever/alliance/40-50/02-badlands.guide');
	assert.ok(!badlands.some(({ goal }) => goal.quest === 733), 'no second Scrounging hand-in');
	const b30 = goals('forever/alliance/30-40/06-badlands.guide');
	assert.ok(at(b30, 'accept 733', is('accept', 733)) < at(b30, 'turnin 733', is('turnin', 733)), 'Scrounging taken and handed in on 30-40/06');
	const sigrun = badlands.filter(({ goal }) => goal.quest === 706 && goal.t === 'accept');
	assert.equal(sigrun.length, 1, 'one stop at Sigrun Ironhew');
	assert.match(sigrun[0].step.note || '', /Badlands/, 'with the way in');
	const feralas = goals('forever/alliance/40-50/03-feralas.guide');
	const last = feralas[at(feralas, 'turnin 4281', is('turnin', 4281))];
	assert.ok(!feralas.some((e) => e.s < last.s && /You end at/.test(texts(e))), 'no "you end here" before Thalanaar');
	const felwood = goals('forever/alliance/50-60/02-felwood.guide');
	const firstNote = felwood.find(({ step }) => step.note);
	assert.match(firstNote.step.note, /Talrendis Point/, 'Felwood\'s way in (from Azshara since the 0.4.3 fix round) is on its first stop');
	assert.equal(felwood.filter(({ step }, i, a) => /Talrendis Point/.test(step.note || '') && (i === 0 || a[i - 1].step !== step)).length, 1, 'and only there');
	const ungoro = compiled('forever/alliance/40-50/07-un-goro-crater.guide');
	for (const step of ungoro.steps.filter((st) => /\bBind\b/.test(st.title))) assert.ok(step.goals.some((g) => g.t === 'sethome'), `"${step.title}" binds`);
});


// Final route review before 0.3.5, Alliance 40-60: the 56-58 guide spends about a quarter of its quest goals in
// Un'Goro Crater and Silithus, but its title named only the Plaguelands and Feralas. (0.4.3 fix round: Un'Goro is on
// the Tanaris, Un'Goro Crater, Felwood & Winterspring guide and Silithus has its own guide: each title names the
// zones its quests are in.)
test('forever/alliance/50-60/04-western-plaguelands.guide: final review: the title names Un\'Goro Crater and Silithus', { skip }, () => {
	const zonesOf = (file) => new Set(compiled(file).steps.flatMap((step) => step.goals.filter((g) => ['accept', 'turnin'].includes(g.t) && g.map).map((g) => g.map)));
	const three = compiled('forever/alliance/50-60/03-winterspring.guide');
	const z3 = zonesOf('forever/alliance/50-60/03-winterspring.guide');
	assert.ok(z3.has(1449) && z3.has(1446) && z3.has(1448) && z3.has(1452), 'it quests in Un\'Goro, Tanaris, Felwood and Winterspring');
	for (const name of [/Un'Goro Crater/, /Tanaris/, /Felwood/, /Winterspring/]) assert.match(three.title, name);
	const z6 = zonesOf('forever/alliance/50-60/06-silithus.guide');
	assert.ok(z6.has(1451), 'Silithus on its own guide');
	assert.match(compiled('forever/alliance/50-60/06-silithus.guide').title, /Silithus/);
	assert.match(compiled('forever/alliance/50-60/04-western-plaguelands.guide').title, /Western & Eastern Plaguelands/);
});


// Final route review before 0.3.5, Alliance 40-60: after the last Booty Bay stop, Stranglethorn rode back north for the
// Nesingwary hunts (Tethis, King Bangalash) or, solo, for top-ups on the Cold Eye Basilisks, then south again to fly.
// They come before that stop now, after the Crystalvein Mine. Since 0.3.7 the solo top-up is one step on the
// Skullsplitter trolls (tusks), with one fallback after the hunts.
test('forever/alliance/40-50/01-stranglethorn-vale.guide: final review: the northern hunts and solo top-ups before the last Booty Bay stop', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const last = at(list, 'turnin 611', is('turnin', 611));
	const fly = list.findIndex((e, i) => i > last && e.goal.t === 'fly');
	assert.ok(at(list, 'turnin 208', is('turnin', 208)) < last, 'Big Game Hunter before Booty Bay');
	assert.ok(at(list, 'collect 3877', (g) => g.t === 'collect' && g.quest === 197) < last, 'Tethis before Booty Bay');
	// Fix round 2 (0.4.0): Stranglethorn has no solo top-up any more: the one top-up of 40-50 Alliance's start is to
	// 44.4 on the Riverglades' first Eastsea camp, right before the pirates' second wave (see the Alliance 42-44 case).
	assert.ok(!list.some(({ goal }) => goal.t === 'level'), 'no top-up in Stranglethorn');
	assert.ok(!list.slice(last, fly).some(({ goal }) => goal.t === 'level'), 'no grind between Booty Bay and the flight');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.pairs;
	assert.ok(rf.some((p) => p.a[0] === 'turnin' && p.a[1] === 208 && p.b[0] === 'turnin' && p.b[1] === 611), 'a route-fixes pair keeps it');
});


// --- Hillsbrad's Hoard (98059, 2026-11-08): its one objective is to use the Sealed
// Company Request at the Hillsbrad council in the Hillsbrad Fields (players'
// recordings: 3 people completed it there; the server's quest record in players'
// caches has the same objective). The guide accepted and handed it in on the spot.
test(`${HILLSBRAD_ALLIANCE}: Hillsbrad's Hoard is delivered at the Hillsbrad council after the Syndicate camp, then handed in at Southshore (optional)`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const take = at(list, 'accept 98059', is('accept', 98059));
	const use = at(list, 'use 279386 (Sealed Company Request)', (g) => g.t === 'use' && g.item === 279386 && g.quest === 98059);
	const hand = at(list, 'turnin 98059', is('turnin', 98059));
	assert.ok(take < use && use < hand, 'accept, deliver, then hand in');
	assert.ok(list[use].s !== list[take].s && list[hand].s !== list[use].s, 'three stops, not one');
	assert.ok(!list.some(({ goal }) => is('accept', 511)(goal)), 'the Syndicate camp is in 30-40/05 now (level tidy): the delivery is its own short trip west');
	const g = list[use].goal;
	assert.ok(g.map === 1424 && Math.abs(g.x - 29.7) < 0.5 && Math.abs(g.y - 41.7) < 0.5, `at the Hillsbrad council (${g.map} ${g.x},${g.y})`);
	// Since 2026-12-11: Hillsbrad's Hoard (98059) is a core zero-combat delivery in 30-40/01.
	assert.ok(!list[take].goal.optional, 'accept 98059 is core');
});


// --- Alliance 30-40 audit (0.3.7, 2026-11-09) ----------------------------------------------------------------------
const A3040 = ['01-hillsbrad-foothills', '02-desolace', '03-ashenvale', '04-stranglethorn-vale', '04b-stranglethorn-vale', '05-arathi-highlands', '06-badlands', '06b-desolace'].map((f) => `forever/alliance/30-40/${f}.guide`);

const whenOn = (step, k, q) => (step.when || []).some((p) => p.k === k && !p.neg && [p.q].flat().includes(q));


// A step meant for players on a quest (`when onquest|complete Q`) whose goals are all optional is done at once (the
// Engine's goalsDone skips optional goals), so the guide moved past Carnage's flesh, the yeti fur, the Hillsbrad
// council and Bartolo's hand-in without leading anyone there. Sweep: ~/work/maintainer/optional-gated-sweep/allopt.py.
test('Alliance 30-40 audit: a main-route step for players on a quest holds them there', { skip }, () => {
	const bad = [];
	for (const guide of A3040) {
		for (const step of compiled(guide).steps) {
			if (step.along || !(step.when || []).some((p) => ['onquest', 'complete'].includes(p.k) && !p.neg)) continue;
			const work = step.goals.filter((g) => g.t !== 'note');
			if (work.length && work.every((g) => g.optional)) bad.push(`${guide}: "${step.title}"`);
		}
	}
	assert.deepEqual(bad, []);
});


test('Alliance 30-40 audit: Stranglethorn\'s first loop hands in what it walks past (Erlgadin, Herod\'s records, Kaleb to Krazek)', { skip }, () => {
	const list = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	const panther = at(list, 'turnin 191', is('turnin', 191));
	assert.ok(panther < at(list, 'accept 215', is('accept', 215)), 'Panther Mastery is handed in before the walk north to the Rebel Camp');
	const kurzen = list[at(list, 'kill 937 quest 203', (g) => g.t === 'kill' && g.quest === 203)].s;
	for (const [t, q] of [['turnin', 200], ['accept', 328]]) assert.equal(list[at(list, `${t} ${q}`, is(t, q))].s, kurzen, `${t} ${q} on the Kurzen stop`);
	const kaleb = list[at(list, 'accept 210', is('accept', 210))];
	assert.equal(kaleb.goal.npc, 770, 'from Corporal Kaleb');
	assert.ok(at(list, 'turnin 210', is('turnin', 210)) < at(list, 'fly Stormwind', (g) => g.t === 'fly' && /Stormwind/.test(g.location || '')), 'handed to Krazek on this loop, before the flight out');
	const grinds = list.filter(({ goal }) => goal.t === 'level').map(({ goal }) => goal.level);
	// Level tidy (0.4.0): one short top-up to 33 on the Kurzen Jungle Fighters (32-33), before the elder tigers (34-35):
	// recorded players there are at 34.3 (25th percentile), a level over the model, which the frozen level rule credits.
	assert.deepEqual(grinds, [33], `one top-up, to 33 (${grinds})`);
	const top = list.find(({ goal }) => goal.t === 'level').goal;
	assert.ok(top.npc === 937 || top.grind === 937 || JSON.stringify(top).includes('937'), 'on the Kurzen Jungle Fighters');
	assert.ok(list.findIndex(({ goal }) => goal.t === 'level') < at(list, 'kill 1085', (g) => g.t === 'kill' && g.npc === 1085), 'before the elder tigers');
});


test('Alliance 30-40 audit: Arathi hands in at Refuge Pointe on the way west, the Swamp of Sorrows ends at Watcher Biggs', { skip }, () => {
	const list = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	assert.ok(at(list, 'turnin 681', is('turnin', 681)) < at(list, 'accept 663', is('accept', 663)), 'Northfold Manor before Faldir\'s Cove');
	assert.ok(at(list, 'accept 693', is('accept', 693)) < at(list, 'accept 663', is('accept', 663)), "Trelane's Wand taken on the same stop");
	assert.ok(at(list, 'turnin 1389', is('turnin', 1389)) < at(list, 'turnin 1421', is('turnin', 1421)), 'the Harborage, then Watcher Biggs');
	assert.ok(!list[at(list, 'turnin 1392', is('turnin', 1392))].goal.optional, 'a quest the route makes you do (1392) is handed in');
	for (const q of [523, 537, 551]) assert.ok(!list.some(({ goal }) => goal.quest === q), `${q} (Vardus or Nagaz, 40) is left out at 38 (level tidy)`);
	// (#3545: the specimen is caught with the kit's Bug Catching Net, a `use` on its objective, not a collect.)
	const weevil = list[at(list, 'use 213562 quest 93176.2 (Hay Weevil Specimen)', (g) => g.t === 'use' && g.quest === 93176 && g.oi === 2)];
	assert.ok(whenOn(weevil.step, 'onquest', 93176), 'the Hay Weevil only for players on My Little Friends');
});


// The Howin round trip (98230) stays on the Defeat Nek'rosh group branch only (0.3.6's #1299 fix, kept: Main,
// 2026-11-09): a solo player never sees it. Word to Ironforge (98300), once taken on the same stop, is left out
// (route-fixes skip): Howin offers it only after Death to the Dragonmaw (98291) and Stopping the Cycle (98297),
// which the route does not take (QuestieDB 1.0.16, players' recordings).
test('Alliance 30-40 audit: Wetlands 30-32 sends only group players to Howin, Trying Times and Carnage are handed in only when done', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const mine = list.filter(({ goal }) => goal.quest === 98230);
	assert.ok(mine.length > 0, '98230 is on the group branch');
	for (const { step } of mine) assert.ok(whenOn(step, 'group', 474), '98230: only for group players');
	assert.deepEqual(list.filter(({ goal }) => goal.quest === 98300).map(({ goal }) => `${goal.t} 98300`), [], 'no Word to Ironforge');
	const eggs = list[at(list, 'collect 280132 quest 98246.1', (g) => g.t === 'collect' && g.quest === 98246)];
	assert.ok(whenOn(eggs.step, 'onquest', 98246), 'the eggs only for players on Trying Times');
	for (const q of [98246, 98283]) assert.ok(whenOn(list[at(list, `turnin ${q}`, is('turnin', q))].step, 'complete', q), `${q} handed in only when complete`);
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(!rf.overrides.skip.some((e) => e.q === 98230 && e.faction === 'Alliance'), 'no skip for 98230');
	assert.ok(rf.overrides.skip.some((e) => e.q === 98300 && !e.faction), 'route-fixes leaves 98300 out');
});


test('Alliance 30-40 audit: Lucien and Lotwil\'s bracers only for players who can do them', { skip }, () => {
	const list = goals('forever/alliance/30-40/06-badlands.guide');
	// Level tidy (0.4.0): left out of the solo route (Greater Rock Elementals 42-44 at 39); Lucien's trade needs them.
	for (const q of [712, 716]) assert.ok(!list.some(({ goal }) => goal.quest === q), `${q} is not in the guide`);
	at(list, 'turnin 711 (the slabs are still handed in)', is('turnin', 711));
});


test('Alliance 30-40 audit: Vahlarriel\'s Vengeance is done on the Thunder Axe Fortress visit', { skip }, () => {
	const list = goals('forever/alliance/30-40/02-desolace.guide');
	const fort = list[at(list, 'collect 6767 quest 1439', (g) => g.t === 'collect' && g.quest === 1439)].s;
	for (let n = 1; n <= 4; n++) assert.equal(list[at(list, `97284.${n}`, (g) => g.t === 'kill' && g.quest === 97284 && g.oi === n)].s, fort, `objective ${n} in the fortress step`);
	assert.ok(at(list, 'accept 97284', is('accept', 97284)) < at(list, 'turnin 97284', is('turnin', 97284)));
	const inc = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.include;
	assert.ok(inc.some((e) => e.q === 97284 && /Quest volume/.test(e.reason)), 'include recorded');
});


// Retrieval for Mauren (1078, level 26, accepted at the end of 06-ashenvale) had its scales farmed on gray basilisks in
// Stonetalon at 35 and was handed in at 35.5: the Saltstone Basilisks the Raceway step kills drop them too (Forever's
// item data, 20%: optional, no farm), and the first loop's Stormwind stop, when complete, is the next visit to Collin Mauren.
test('Alliance 30-40 audit: Retrieval for Mauren on the Raceway basilisks, handed in on the first Stormwind stop', { skip }, () => {
	const g03 = goals('forever/alliance/30-40/03-ashenvale.guide');
	const scales = g03[at(g03, 'collect 5675 quest 1078.1', (g) => g.t === 'collect' && g.quest === 1078)];
	assert.equal(scales.s, g03[at(g03, 'collect 5795 quest 1105', (g) => g.t === 'collect' && g.quest === 1105)].s, 'on the Raceway step, where the Saltstone Basilisks roam');
	const g04 = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	assert.ok(!g04.some(({ goal }) => goal.t === 'collect' && goal.quest === 1078), 'no scale farm in Stonetalon');
	const g04b = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	assert.ok(scales.goal.optional, 'no farm for a level-26 quest: the scales come with the basilisks the step kills anyway');
	assert.ok((g04b[at(g04b, 'turnin 1078', is('turnin', 1078))].step.when || []).some((p) => p.k === 'complete' && [p.q].flat().includes(1078)), 'Collin only when complete, on 04b Stormwind arrival');
});


// Fyurie's report (#1425): Private Thorsen gives Jungle Secrets and takes Supplies to Private Thorsen. The server's
// path for him (Forever's world database: creature 20002243, waypoint path 800022430) keeps him about 28 minutes at
// the top of the Rebel Camp's path and a few minutes at the road end, where the data's spawn (and the arrow) was.
test("Fyurie's report (#1425): Private Thorsen is looked for at the top of the Rebel Camp's path, with his walk in the tip", { skip }, () => {
	const guide = 'forever/alliance/30-40/04-stranglethorn-vale.guide';
	const list = goals(guide);
	// Jungle Secrets (215) is offered only at the road end since #1752 (its own case below).
	for (const [t, q] of [['turnin', 198]]) {
		const { goal, step } = list[at(list, `${t} ${q}`, is(t, q))];
		assert.ok(goal.map === 1434 && Math.abs(goal.x - 38.0) < 0.3 && Math.abs(goal.y - 3.4) < 0.3, `${t} ${q} at his camp spot (${goal.x},${goal.y})`);
		assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), /walks down it to the road/, `${t} ${q}: the tip says he walks`);
	}
	const pl = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places;
	assert.ok(pl.some((p) => p.quest === 198 && p.objective === 'ender' && p.issue === 1425), '198 ender place recorded');
	assert.ok(pl.some((p) => p.quest === 215 && p.objective === 'giver' && p.issue === 1752 && p.at.x === 40.3), '215 giver place at the road end (#1752)');
});


// --- Alliance 50-60 quest volume (2026-11-08): quests on stops the route already makes, counted as part of
// the route (not optional) where every solo player gets them; the group-only follow-ups stay behind `when group`.
// (0.4.3 fix round: Feralas' and Felwood's second visits moved to 02-felwood and 03-winterspring, the Plaguelands to 04.)
const ALLIANCE_5060_VOLUME = {
	'forever/alliance/50-60/01-burning-steppes.guide': [8250, 8251, 8252], // Magecraft; Magic Dust; The Siren's Coral (Mages)
	'forever/alliance/50-60/02-felwood.guide': [2844, 2845], // The Giant Guardian; Wandering Shay
	'forever/alliance/50-60/03-winterspring.guide': [5083, 5084], // Winterfall Firewater; Falling to Corruption
	'forever/alliance/50-60/04-western-plaguelands.guide': [5211, 5781, 5845], // Defenders of Darrowshire; Of Forgotten Memories; Of Lost Honor
	'forever/alliance/50-60/06-silithus.guide': [939, 4842, 5085, 5086, 5087, 88812], // Flute of Xavaric; Strange Sources; Mystery Goo; Toxic Horrors; Winterfall Runners; Reclaiming Ravencrest
};

for (const [guide, quests] of Object.entries(ALLIANCE_5060_VOLUME)) test(`${guide}: Alliance 50-60 quest volume: its quests are handed in as part of the route`, { skip }, () => {
	const here = goals(guide);
	for (const q of quests) assert.ok(here.some(({ goal }) => goal.t === 'turnin' && goal.quest === q && !goal.optional), `turnin ${q} is in ${guide}, not optional`);
});


// A level goal on the Plaguelands guide other than the level 55 gate right before Scholomance's accept (#3974: its
// minimum level, about 0.07 of a level for the model there) counts as a top-up.
const topUp04 = ({ goal }, i, list) => goal.t === 'level' && !(goal.level === 55 && !goal.grind && list[i + 1]?.goal.t === 'accept' && list[i + 1].goal.quest === 5533);


// The mid-WPL Stormwind hop (6182-6184) and Marris Stead (6185-6186: level 58-59 Blighthounds at 54-55 with no later
// Eastern Plaguelands pass) are left out, and 04-western-plaguelands has no grind top-up.
test('Alliance 50-60: 04-western-plaguelands leaves out Bolvar\'s Stormwind/Marris Stead chain (6182-6186) and has no grind top-up', { skip }, () => {
	const g = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	for (const q of [6182, 6183, 6184, 6185, 6186]) assert.ok(!g.some(({ goal }) => goal.quest === q), `no ${q} in 04`);
	assert.ok(!g.some(topUp04), 'no top-up on the Plaguelands guide');
});


test('Alliance 58-60: the Jaedenar key chain runs 5202-5203 on 03 and defers Rakaiah (5204/5385) to 06 at 59+', { skip }, () => {
	const g3 = goals('forever/alliance/50-60/03-winterspring.guide');
	const order3 = [
		['collect', 13140], ['accept', 5202], ['turnin', 5202], ['accept', 5203], ['complete', 5203], ['turnin', 5203], ['accept', 5204],
	].map(([t, q]) => {
		const i = g3.findIndex(({ goal }) => goal.t === t && (goal.quest === q || (t === 'collect' && goal.item === q)));
		assert.ok(i >= 0, `${t} ${q} is in 03`);
		assert.ok(!g3[i].goal.optional, `${t} ${q} is not optional`);
		return i;
	});
	for (let k = 1; k < order3.length; k++) assert.ok(order3[k - 1] < order3[k], `step ${k} of the chain comes in order on 03`);
	const g6 = goals('forever/alliance/50-60/06-silithus.guide');
	const order6 = [['turnin', 5204], ['accept', 5385], ['turnin', 5385]].map(([t, q]) => {
		const i = g6.findIndex(({ goal }) => goal.t === t && goal.quest === q);
		assert.ok(i >= 0, `${t} ${q} is in 06`);
		assert.ok(!g6[i].goal.optional, `${t} ${q} is not optional`);
		return i;
	});
	for (let k = 1; k < order6.length; k++) assert.ok(order6[k - 1] < order6[k], `step ${k} of Rakaiah comes in order on 06`);
	const fw = goals('forever/alliance/50-60/02-felwood.guide');
	for (const q of [5202, 5203, 5204, 5385]) assert.ok(!fw.some(({ goal }) => goal.quest === q), `02-felwood leaves ${q} to the later visits`);
});


test('Alliance 53-60: the ritual totems and Meilosh\'s Runecloth come from the route\'s furbolg kills and are handed in at Timbermaw Hold', { skip }, () => {
	const fw = goals('forever/alliance/50-60/02-felwood.guide');
	assert.ok(!fw.some(({ goal }) => goal.t === 'accept' && goal.quest === 6031), '02: Runecloth is not offered before Friendly');
	// Felpaw Village (8461/8470) and Frostfire (5082/8471) are both on 03-winterspring at 53.5+.
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	const deadwood = at(ws, 'accept 8470', is('accept', 8470));
	assert.ok(!ws[deadwood].goal.optional, '03: Deadwood Ritual Totem taken after Felpaw Village');
	assert.ok(deadwood < at(ws, 'turnin 8470', is('turnin', 8470)), '03: Deadwood Ritual Totem handed to Kernda');
	const camp = at(ws, 'kill for 5082', (x) => x.t === 'kill' && x.quest === 5082);
	const totem = at(ws, 'accept 8471', is('accept', 8471));
	assert.ok(camp < totem && !ws[totem].goal.optional, '03: the Winterfall totem is taken after the camp, counted');
	assert.ok(at(ws, 'turnin 8471', is('turnin', 8471)) > totem, '03: Winterfall Ritual Totem handed to Kernda after the camp');
	assert.ok(at(ws, 'accept 6031', is('accept', 6031)) < at(ws, 'turnin 6031', is('turnin', 6031)), '03: Meilosh Runecloth handed in at Timbermaw Hold');
});


test('Alliance 47-48: everyone flies from Nethergarde to Booty Bay for MacKinley and the Bloodsail captains', { skip }, () => {
	const tan = goals('forever/alliance/40-50/04-tanaris.guide');
	assert.ok(at(tan, 'turnin 2873', is('turnin', 2873)) < at(tan, 'accept 2874', is('accept', 2874)), '04: Deliver to MacKinley taken from Stoley');
	const g = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const pick = (t, q) => {
		const i = at(g, `${t} ${q}`, is(t, q));
		assert.ok(!(g[i].step.when || []).some((p) => p.k === 'group'), `${t} ${q} is for everyone`);
		return i;
	};
	const fly = g.findIndex(({ goal }) => goal.t === 'fly');
	assert.ok(fly >= 0 && !(g[fly].step.when || []).some((p) => p.k === 'group'), 'the flight to Booty Bay is for everyone');
	const a = pick('turnin', 2874), b = pick('accept', 608);
	const kills = [2550, 2548, 2546].map((npc) => at(g, `kill ${npc}`, (x) => x.t === 'kill' && x.npc === npc));
	const c = pick('turnin', 608);
	assert.ok(fly < a && a < c && b < Math.min(...kills) && Math.max(...kills) < c, 'Booty Bay, the captains, Booty Bay');
});


test('Alliance Un\'Goro, second visit: the Scent of Lar\'korwi, the Bait and The Apes of Un\'Goro are one Torwa stop', { skip }, () => {
	const second = goals('forever/alliance/50-60/03-winterspring.guide');
	const torwa = [is('turnin', 4291), is('accept', 4292), is('accept', 4289)].map((p, k) => second[at(second, `Torwa ${k}`, p)].s);
	assert.equal(new Set(torwa).size, 1, 'one stop at Torwa');
	const first = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	// Since the 0.3.6 flow review 07 takes it (min level 47) and keeps it: the pelts are taken on the second visit's
	// pass by Ironstone Plateau (03 since the 0.4.3 fix round, about 54), so Torwa's first stop there hands it in.
	assert.ok(first.some(({ goal }) => goal.t === 'accept' && goal.quest === 4289), '07 takes The Apes of Un\'Goro, for the second visit');
});


test('Alliance Winterspring and Feralas: the long top-ups are split onto the quest mobs', { skip }, () => {
	// 0.4.3 fix round: the Frostfire top-up is gone; the camp's furbolgs are killed for Donova's quests in one step.
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	at(ws, 'kill for 5082', (x) => x.t === 'kill' && x.quest === 5082);
	assert.ok(!ws.some(({ goal }) => goal.t === 'level'), '03: no top-up');
	// Feralas: since Bennistrov's report (#1999) the level-45 grind is on the Feral Scar yetis (43-45); since the level
	// tidy (0.4.0) the Rage Scar yetis' hides (46-49) are left out (see that case).
	const fe = goals('forever/alliance/40-50/03-feralas.guide');
	assert.ok(fe.some(({ goal }) => goal.t === 'level' && goal.grind === 5292), '03-feralas: the level-45 grind on the Feral Scar yetis');
});


// Alliance 40-60 flow pass (0.3.7): quest givers and hand-ins the route walked past and came back to later.
test('forever/alliance 40-60: givers and hand-ins taken when the route passes them', { skip }, () => {
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const boat = at(stv, 'the Theramore boat', (g) => g.t === 'goto' && g.x === 71.6 && g.y === 56.4);
	const vimes = at(stv, 'turnin 1287', is('turnin', 1287));
	// Since the 2026-11-20 fix pass every character ends the Dustwallow loop at Vimes (then the boat for Humans at 40,
	// the flight to Ratchet for the rest), so the report still comes before the boat, for everyone.
	assert.ok(vimes < boat && !stv[vimes].step.only, 'everyone reports to Vimes, before the Theramore boat');
	const thyntel = at(stv, 'turnin 1037', is('turnin', 1037));
	assert.ok(thyntel < at(stv, 'the walk to the riding trainer', (g) => g.t === 'goto' && g.x === 38.7 && g.y === 15.8), 'Night Elves see Thyn\'tel on the way in');
	const sg = 'forever/alliance/40-50/06-searing-gorge.guide';
	assert.ok(!/Kalaran/.test(fs.readFileSync(path.join(OFFICIAL_DIR, sg), 'utf8')), 'the Searing Gorge NPC is Velarok Windblade in Forever');
	const g6 = goals(sg);
	const s6 = (what, pred) => g6[at(g6, what, pred)].s;
	assert.ok(s6('turnin 3442', is('turnin', 3442)) < s6('dagger', (g) => g.t === 'collect' && g.quest === 3443), 'the dagger is hunted with Forging the Shaft in the log');
	assert.equal(s6('turnin 3443', is('turnin', 3443)), s6('dagger', (g) => g.t === 'collect' && g.quest === 3443) + 1, 'handed in right after');
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	assert.ok(!ws.some(({ goal }) => goal.quest === 5211), 'Defenders of Darrowshire is not in Winterspring');
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	assert.ok(wpl.some(({ goal }) => goal.t === 'turnin' && goal.quest === 5211), 'Defenders of Darrowshire worked on Infectis Scar / Blackwood Lake ghouls and handed in at Light\'s Hope');
	const sp = (what, pred) => wpl[at(wpl, what, pred)].s;
	assert.ok(sp('turnin 978', is('turnin', 978)) < sp('accept 1047', is('accept', 1047)), 'Erelas before the portal up to Darnassus');
	// Fix round 2 (0.4.0): Larksbane and Bor Wildmane are taken on the Silithus guide's first Cenarion Hold stop, a stop
	// the route makes anyway where their work and hand-ins are: carried from earlier they rode through Mount Hyjal.
	for (const q of [8284, 8318]) assert.ok(!wpl.some(({ goal }) => is('accept', q)(goal)), `${q} not carried from here`);
	const si = goals('forever/alliance/50-60/06-silithus.guide');
	const ss = (what, pred) => si[at(si, what, pred)].s;
	assert.ok(ss('turnin 1124', is('turnin', 1124)) < ss('accept 8277', is('accept', 8277)), 'Layo where the pass comes out, before Cenarion Hold');
	// Since the 0.4.3 fix round Silithus is one visit, over Secret Communication's (57) minimum: Bor Wildmane and
	// Larksbane are on the first Cenarion Hold stop. Dearest Natalia (8304) needs 58, which the corrected level model
	// reaches only after the first stop (57.94 there): Mar'alith gives it on the third, still before Bronzebeard's Encampment.
	for (const q of [8318, 8284]) assert.equal(ss(`accept ${q}`, is('accept', q)), ss('accept 8277', is('accept', 8277)), `${q} on the first Cenarion Hold stop of the Silithus guide`);
	assert.equal(ss('accept 8304', is('accept', 8304)), ss('accept 8282', is('accept', 8282)), 'Dearest Natalia on the third Cenarion Hold stop');
	assert.ok(ss('accept 8304', is('accept', 8304)) < ss('talk 15171', (g) => g.t === 'talk' && g.npc === 15171), 'before Bronzebeard\'s Encampment');
});


// Final route review 0.3.6, Alliance 32-33: Fiora Longears stands inside Theramore's inn (66.4,45.2, the innkeeper's
// spot), not on the docks where the Menethil boat lands; Red Jack Flint by Menethil Keep's door, as 30-40/01 says.
test('Alliance Theramore crossing: Fiora Longears is in the inn, Red Jack Flint by the keep door', { skip }, () => {
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/alliance/30-40/03-ashenvale.guide'), 'utf8');
	assert.doesNotMatch(text, /Fiora Longears[^\n]*docks/, 'no step puts Fiora on the docks');
	assert.match(text, /turnin 1132\s+-- Fiora Longears, inside the inn/, 'the hand-in says where she is');
	assert.match(text, /tip Red Jack Flint stands by Menethil Keep's door/, 'Red Jack Flint by the keep door');
});


// Final route review 0.3.6, Alliance 36-38: the Quae step came from the Stone of East Binding but said "north-east past
// Refuge Pointe" (she camps south of it, by Go'Shek Farm); the Alterac step put Baron Vardus on "the manor grounds",
// where none of his five spawn points is (Strahnbrad's inn cellar, the tent camps north and north-west).
test('Alliance Arathi & Alterac: Quae and Baron Vardus tips match the map', { skip }, () => {
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/alliance/30-40/05-arathi-highlands.guide'), 'utf8');
	assert.doesNotMatch(text, /north-east past Refuge Pointe; Quae/, 'Quae is south of the eastern circle');
	assert.doesNotMatch(text, /Baron Vardus walks the manor grounds/, 'Vardus is not on the manor grounds');
	assert.match(text, /Baron Vardus \(40\) turns up in one spot at a time/, 'the Alliance tip names his spots, as the Horde one does');
});


// Final route review 0.3.6, Alliance 38-39 Desolace: the Kodo Graveyard step held a bare `kill 217590` (Flesh Picker,
// for the optional My Little Friends), a check-off every player had to tick, quest or not. It is now its own step for
// players on 93176, with the specimen counted in the bags, as Arathi's Hay Weevil and Stranglethorn's Arbor Tarantula.
test('Alliance Desolace south loop: the Flesh Picker is only for players on My Little Friends', { skip }, () => {
	const list = goals('forever/alliance/30-40/06b-desolace.guide');
	assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.npc === 217590), 'no bare Flesh Picker check-off');
	// (#3545: caught with the kit's Bug Catching Net, a `use` on objective 93176.3.)
	const pick = list.filter(({ goal }) => goal.t === 'use' && goal.quest === 93176 && goal.oi === 3);
	assert.equal(pick.length, 1, 'one Flesh Picker Specimen goal');
	assert.ok((pick[0].step.when || []).some((p) => p.k === 'onquest' && !p.neg), 'only while My Little Friends is in the log');
});



// Travel sweep (0.3.6): four gotos on maps whose Era and live frames differ (Redridge, Stormwind, the Eastern
// Plaguelands) were typed with the live coordinates of their NPC but read as Era: the Lakeshire flight master
// 110 yd off (03-loch-modan, 05-duskwood), the Cathedral of Light 214 yd off (05-duskwood), Egan 219 yd off
// (50-60/06-silithus). They are marked `live`; Egan's, which then sat on Egan's own spot, is dropped: the turn-in leads there.
test('Alliance: gotos typed with an NPC\'s live coordinates are live-frame', { skip }, () => {
	const cases = [
		['forever/alliance/03-loch-modan.guide', 25.5, 59.4],
		// Duskwood's opening flight to Darkshire leaves from wherever you are since #3771: no goto to Lakeshire.
		['forever/alliance/05-duskwood.guide', 50.5, 47.5],
	];
	for (const [guide, x, y] of cases) {
		const hit = goals(guide).find(({ goal }) => goal.t === 'goto' && goal.x === x && goal.y === y);
		assert.ok(hit, `${guide}: goto ${x},${y}`);
		assert.notEqual(hit.goal.f, 'e', `${guide}: goto ${x},${y} is in the live frame`);
	}
	const egan = goals('forever/alliance/50-60/06-silithus.guide').find(({ goal }) => goal.t === 'goto' && goal.x === 11.4 && goal.y === 26.6);
	assert.ok(!egan || egan.goal.f !== 'e', 'no Era-read goto beside Egan');
});


// Position sweep (0.3.6, the Missing Diplomat check): Archmage Tervosh takes The Missing Diplomat (1265)
// at Sentry Point's tower, where its exploration ticks (4 of 4 people in players' recordings), and he and Lady Jaina
// take 1324 and 1267 beside North Point Tower once Private Hendel yields (3 of 3). Nobody handed them in in Theramore's
// tower, the only spot the data had: the guide hands them in on the spot instead of sending players back.
test('Dustwallow Marsh (Alliance 40): The Missing Diplomat handed in at Sentry Point and North Point Tower', { skip }, () => {
	const g = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const near = (i, x, y) => Math.abs(g[i].goal.x - x) < 0.5 && Math.abs(g[i].goal.y - y) < 0.5;
	const explore = at(g, 'complete 1265', is('complete', 1265));
	const t1265 = at(g, 'turnin 1265', is('turnin', 1265));
	const a1266 = at(g, 'accept 1266', is('accept', 1266));
	assert.ok(g[t1265].s === g[explore].s && g[a1266].s === g[explore].s, '1265 handed in and 1266 taken on the Sentry Point step');
	assert.ok(near(t1265, 59.7, 41.2) && near(a1266, 59.7, 41.2), 'Tervosh at Sentry Point');
	const yields = at(g, 'complete 1324', is('complete', 1324));
	for (const [what, pred, x, y] of [['turnin 1324', is('turnin', 1324), 45.2, 24.4], ['turnin 1267', is('turnin', 1267), 45.2, 24.3]]) {
		const i = at(g, what, pred);
		assert.equal(g[i].s, g[yields].s, `${what} on the North Point Tower step`);
		assert.ok(near(i, x, y), `${what} beside North Point Tower`);
	}
});


// Route audit (2026-11-20): since 30-40/03 does The Missing Diplomat's Sentry Point errand at about 32, its hand-in goal
// needs Sentry Point's coordinates (without them the arrow pointed at Theramore's tower), and Tervosh's next errand (1266)
// is taken there on the spot: he shows at the tower only right after the hand-in, so 40-50/01 at 39 can't count on him.
test('Dustwallow Marsh (Alliance 32): The Missing Diplomat handed in at Sentry Point, Private Hendel\'s errand taken there', { skip }, () => {
	const g = goals('forever/alliance/30-40/03-ashenvale.guide');
	const near = (i, x, y) => Math.abs(g[i].goal.x - x) < 0.5 && Math.abs(g[i].goal.y - y) < 0.5;
	const explore = at(g, 'complete 1265', is('complete', 1265));
	const t1265 = at(g, 'turnin 1265', is('turnin', 1265));
	const a1266 = at(g, 'accept 1266', is('accept', 1266));
	assert.ok(g[t1265].s === g[explore].s && g[a1266].s === g[explore].s && a1266 > t1265, '1265 handed in, then 1266 taken, on the Sentry Point step');
	assert.ok(near(t1265, 59.7, 41.2) && near(a1266, 59.7, 41.2), 'Tervosh at Sentry Point');
	const late = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	assert.ok(late.some(({ goal }) => is('turnin', 1266)(goal)), '1266 handed in at North Point Tower on 40-50/01');
});


// Position sweep (0.3.6, class B2: a walking NPC shown at one point): the Forsaken Courier walks the road from Go'Shek
// Farm west across Arathi (CMaNGOS: a 1,426 yd waypoint walk; 10 people met him anywhere from 61,59 to 24,43), and the
// step pointed only at his spawn. The arrow now searches his road, from the farm west.
test('Arathi Highlands (Alliance 36): the Forsaken Courier is searched for along his road', { skip }, () => {
	const list = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	const { goal } = list[at(list, 'collect 4482', (g) => g.t === 'collect' && g.item === 4482)];
	const spots = (goal.spots || []).filter((s) => !s.alt);
	assert.ok(spots.length >= 6, `the arrow searches his road: ${JSON.stringify(goal.spots)}`);
	assert.ok(spots[0].x > 55 && spots[spots.length - 1].x < 30, 'from Go\'Shek Farm west');
});


// Position sweep (0.3.6, class B2): Boss Tho'grun walks a long loop around the Badlands (the Forever TDB's waypoint
// path for him, 102 nodes; CMaNGOS a 642 yd walk); the step said he stands at Camp Boff, his spawn and the only
// point the data has. The arrow now searches his loop.
test('Badlands (Alliance 40): Boss Tho\'grun is searched for along his loop', { skip }, () => {
	const list = goals('forever/alliance/40-50/02-badlands.guide');
	const { goal } = list[at(list, 'collect 4640', (g) => g.t === 'collect' && g.item === 4640)];
	const spots = (goal.spots || []).filter((s) => !s.alt);
	assert.ok(spots.length >= 8, `the arrow searches his loop: ${JSON.stringify(goal.spots)}`);
	assert.ok(spots.some((s) => s.x > 55) && spots.some((s) => s.x < 15), 'from the east of the zone to Camp Boff');
});


// Travel (0.3.6, the held Alliance Winterspring exit, Plan 0.3.7 list): 50-60/03 bound the Hearthstone at Everlook
// and left Everlook by the flight to Theramore, the boat to Menethil Harbor and the flight to Southshore (about 15
// minutes to Chillwind Camp in the addon's planner) while the route's bind, Thelsamar's (Hinterlands guide, 47), was
// unused since the Blasted Lands: hearth, gryphon to Chillwind Camp, about 5 minutes. The level model's only Everlook
// hearth saves 5 minutes, so keeping Thelsamar nets about 5 minutes. A player bound at Thelsamar keeps that bind and
// leaves through it; anyone else binds at Everlook and leaves by Theramore and the boat, as before. Both fly to
// Chillwind Camp (flight path from 50-60/01), not Southshore and a ride north.
// 0.4.3 fix round: the Winterspring loop ends in Moonglade and the Plaguelands guide opens through Darnassus, so no guide
// of the band binds at Everlook before Mount Hyjal: the Ironforge bind from the Hinterlands guide is kept, and the way
// to Chillwind Camp from Ironforge is the Southshore flight with Lieutenant Haggerdin's hand-in on the road north.
test('forever/alliance/50-60/03-winterspring.guide: the Ironforge bind is kept and used, Everlook binds only without it', { skip }, () => {
	for (const name of ['02-felwood', '03-winterspring', '04-western-plaguelands']) {
		const list = goals(`forever/alliance/50-60/${name}.guide`);
		const bind = list.find(({ goal }) => goal.t === 'sethome');
		assert.ok(!bind || (bind.step.when || []).some((p) => p.k === 'bound' && p.neg), `${name}: the Ironforge bind is kept`);
	}
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const south = at(wpl, 'fly Southshore', (g) => g.t === 'fly' && g.location === 'Southshore');
	const camp = at(wpl, 'getfp Chillwind Camp', (g) => g.t === 'getfp' && g.location === 'Chillwind Camp');
	assert.ok(south < at(wpl, 'turnin 7261', is('turnin', 7261)) && at(wpl, 'turnin 7261', is('turnin', 7261)) < camp, 'Southshore, Haggerdin on the road, then Chillwind Camp');
});


// Review (0.3.6): Krolg (Raene's Cleansing 1030) only speaks to a furbolg; the step names Dartol's Rod. Pilot
// Xiggs (Arcane Runes 3449) comes on the flare gun; the step names it.
test('Ashenvale and Azshara: the Krolg and Ravencrest steps name the rod and the flare gun', { skip }, () => {
	const src = fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/alliance/06-wetlands.guide'), 'utf8');
	assert.match(src, /step Krolg\n  tip [^\n]*Dartol's Rod of Transformation/);
	assert.match(fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/alliance/50-60/01-burning-steppes.guide'), 'utf8'), /step Ravencrest Monument\n(?:  when [^\n]*\n)*  tip [^\n]*Standard Issue Flare Gun/);
});


// --- Alliance 50-60 quest volume, 0.3.6 audit #11 (2026-11-09): XP before Winterspring's last top-up. Every
// grind of 50-60/01-03 tops up to a level the next work needs, so only XP handed in before the 55.05 top-up
// shortens it; these hand-ins come on stops the route already makes, before it. #2460 (g4dz1n4): A Meeting with
// the Master is gone on Forever (Sanath's gossip teleports for free), so the route no longer takes it. Fix round 3
// (0.4.0): the hold that replaced it, on the Thunderhead Hippogryphs (46-48) around Sanath's camp, is gone too;
// Azshara's one top-up is on the Spitelash Myrmidons (50-51), at the player's level, with the dungeon line.
test('Alliance 50-53: no Meeting with the Master (#2460), the relics and the soil handed in on the way to Felwood', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	assert.ok(!bs.some(({ goal }) => goal.quest === 3381), 'A Meeting with the Master is not in the guide');
	assert.ok(!bs.some(({ goal }) => goal.t === 'level' && goal.grind === 6375), 'no top-up on the Thunderhead Hippogryphs');
	// 0.4.3 fix round: Azshara is the guide's last stop, at about 51.5-52 (Kim'jael's camp 51-53 is in range), so its
	// top-up on the Spitelash Myrmidons is gone; nothing grinds the naga or the hippogryphs.
	assert.ok(!bs.some(({ goal }) => goal.t === 'level' && goal.grind === 6196), 'no top-up on the Spitelash Myrmidons');
	const relics = at(bs, 'turnin 3701', is('turnin', 3701));
	assert.ok(at(bs, 'relic work', (g) => g.quest === 3701 && g.t !== 'accept' && g.t !== 'turnin') < relics, 'the relics are read first');
	assert.ok(at(bs, 'turnin 3501', is('turnin', 3501)) < relics, 'after the Steppes and the Blasted Lands, on the Ironforge stop');
	assert.ok(relics < at(bs, 'fly to Menethil', (g) => g.t === 'fly' && /Menethil/.test(g.location || '')), 'before the flight to Menethil and the boat to Kalimdor');
	// Since the 2026-11-20 fix pass the soil goes to Jenal on the Felwood guide's Darnassus stop (about 52.4), which
	// walks into the Cenarion Enclave anyway; the Burning Steppes guide no longer goes up to Darnassus. Still early,
	// still before Feralas, still not carried to 04.
	const fw = goals('forever/alliance/50-60/02-felwood.guide');
	const soil = at(fw, 'turnin 3764', is('turnin', 3764));
	assert.ok(everyone(fw[soil]), 'every class hands Jenal the soil');
	assert.ok(soil > at(fw, 'turnin 3661', is('turnin', 3661)), 'from the Rut\'theran stop');
	assert.ok(soil < at(fw, 'accept 7003', is('accept', 7003)), 'before Feralas');
	for (const g of ['04-western-plaguelands', '06-silithus']) {
		const late = goals(`forever/alliance/50-60/${g}.guide`);
		assert.ok(!late.some(({ goal, step }) => goal.t === 'turnin' && (goal.quest === 3701 || (goal.quest === 3764 && !(step.when || []).some((p) => p.k === 'complete')))), `neither waits unconditionally for ${g}`);
	}
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides;
	assert.ok(rf.skip.some((e) => e.q === 3381 && e.issue === '#2460') && !rf.include.some((e) => e.q === 3381), 'the route fixes leave A Meeting with the Master out');
	for (const q of [3701, 3764]) assert.ok(rf.pairs.some((p) => p.a[0] === 'turnin' && p.a[1] === q && p.faction === 'Alliance'), `a route-fix pair keeps the ${q} hand-in early`);
});


// Alliance 40-60 (0.3.6): a group that hands in The Flame's Casing (3452) stood next to the rest of
// Velarok Windblade's chain and walked away from it: The Torch of Retribution (3453, 3454), Squire Maltrake (3462),
// Set Them Ablaze! (3463, the four Sentry Braziers on the Cauldron's southern rim) and Trinkets... (3481), 13,710 XP,
// all given and taken at Velarok's spot. The chain now follows the hand-in, the braziers on the way south to the
// horn and the outhouse, Set Them Ablaze! handed in on the way back to Thorium Point.
test('Searing Gorge (Alliance 48-49): The Flame\'s Casing group carries on with the Torch of Retribution chain', { skip }, () => {
	const sg = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const casing = at(sg, 'turnin 3452', is('turnin', 3452));
	const gated = (i) => (sg[i].step.when || []).some((p) => !p.neg && ((p.k === 'group' && [p.q].flat().includes(3452)) || (p.k === 'onquest' && [].concat(p.q).some((q) => [3453, 3463].includes(q)))));
	let prev = casing;
	for (const [t, q] of [['accept', 3453], ['turnin', 3453], ['accept', 3454], ['turnin', 3454], ['accept', 3462], ['turnin', 3462], ['accept', 3463]]) {
		const i = at(sg, `${t} ${q}`, is(t, q));
		assert.ok(i > prev - (t === 'accept' && q === 3453 ? 1 : 0) && gated(i), `${t} ${q} follows the casing, only for its group`);
		prev = i;
	}
	const braziers = sg.filter(({ goal }) => goal.t === 'interact' && goal.quest === 3463);
	assert.equal(braziers.length, 4, 'all four Sentry Braziers');
	const done = at(sg, 'turnin 3463', is('turnin', 3463));
	assert.ok(gated(done) && done > at(sg, 'turnin 4451', is('turnin', 4451)), 'Set Them Ablaze! handed in after the outhouse');
	assert.ok(done < at(sg, 'turnin 7722', is('turnin', 7722)), 'before Thorium Point');
	assert.ok(at(sg, 'turnin 3481', is('turnin', 3481)) > done, 'Trinkets... at the hoard beside the squire');
});


// The same group, in Burning Steppes: Trinkets... (3481) gives the Hoard of the Black Dragonflight, which holds the Black
// Dragonflight Molt (quest reward data; the molt's sources list the hoard), and A Taste of Flame (4022, needs 3481, same
// XP as 4023) takes it at Cyrus with no elite drake. 4023 is not offered once 4022 is in the log or done, so its group
// steps are only for players without Trinkets.
test('Burning Steppes (Alliance 52): after Trinkets..., A Taste of Flame is 4022 with the hoard\'s molt, not the drake', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const cond = (i, k, neg) => (bs[i].step.when || []).some((p) => p.k === k && !!p.neg === neg && [].concat(p.q).includes(3481));
	for (const t of ['accept', 'turnin']) assert.ok(cond(at(bs, `${t} 4022`, is(t, 4022)), 'turnedin', false), `${t} 4022 only after Trinkets...`);
	for (const [t, q] of [['accept', 4023], ['collect', 4023], ['turnin', 4023]]) {
		const i = at(bs, `${t} ${q}`, (g) => g.t === t && g.quest === q);
		assert.ok(cond(i, 'turnedin', true), `${t} ${q} only without Trinkets...`);
	}
	assert.ok(at(bs, 'turnin 4022', is('turnin', 4022)) < at(bs, 'accept 4023', is('accept', 4023)), 'the molt hand-in comes first');
});


// Alliance 50-60 (0.3.6): the Blasted Lands stop lands at Nethergarde Keep, where Ambassador Ardalan
// gives Petty Squabbles (2783, 4,500 XP), and the Fallen Hero who takes it, and gives A Tale of Sorrow (2801, 600 XP),
// stands just over the Swamp of Sorrows border: both on the stop, before Kum'isha and the hearth.
test('Blasted Lands (Alliance 52): Petty Squabbles and A Tale of Sorrow on the Nethergarde stop', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const land = at(bs, 'fly to Nethergarde', (g) => g.t === 'fly' && /Nethergarde/.test(g.location || ''));
	const acc = at(bs, 'accept 2783', is('accept', 2783));
	const told = at(bs, 'turnin 2801', is('turnin', 2801));
	assert.ok(land < acc && acc < at(bs, 'turnin 2783', is('turnin', 2783)) && at(bs, 'turnin 2783', is('turnin', 2783)) < told, 'Ardalan after landing, then the Fallen Hero');
	assert.ok(everyone(bs[acc]) && everyone(bs[told]) && !bs[acc].step.when, 'for everyone');
	assert.ok(told < at(bs, 'turnin 3501', is('turnin', 3501)), 'before Kum\'isha and the hearth');
});


// Review (0.3.6, Alliance 30-40): Sully Balloo's Letter (637), Sara Balloo's Plea (683) and MacKreel's Moonshine (647) are
// open to every Alliance race (Forever's server data: race mask 77 for 637, all races for 683 and 647; a Dwarf took 683
// from Sara Balloo in the recordings), but the guides kept per-race filters from an old per-race route export: Humans
// never saw 637 or 647, and only Skyborne saw 683, although every race passes the givers on the same stops.
test('Alliance 30-40: the Balloo letters and MacKreel\'s Moonshine for every Alliance race', { skip }, () => {
	const wet = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	for (const [t, q] of [['accept', 637], ['turnin', 637], ['accept', 683], ['turnin', 683]]) {
		assert.ok(everyone(wet[at(wet, `${t} ${q}`, is(t, q))]), `${t} ${q} has no race filter`);
	}
	const ara = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	for (const t of ['accept', 'turnin']) {
		const { step, goal } = ara[at(ara, `${t} 647`, is(t, 647))];
		assert.ok(!step.only?.races && !goal.only?.races, `${t} 647 has no race filter`);
	}
});


// Final route review leftover, Alliance 40-43 (0.3.6): every Alliance race but Humans walks onto the Ratchet dock for the
// Booty Bay boat at 41, 30 yd from the flight master, and the Badlands guide sends Warlocks back to Strahad Farsan in
// Ratchet at 43 with `fly "Ratchet"` for Dwarves, Gnomes, Night Elves and Skyborne; only Gnome Warlocks learned the
// flight path. Every one of those Warlocks now learns it at the dock.
test('Stranglethorn Vale (Alliance 41): every Warlock who flies to Ratchet at 43 learns its flight path at the boat', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const fits = (o, race) => !o || ((!o.races || o.races.includes(race)) && (!o.classes || o.classes.includes('WARLOCK')));
	for (const race of ['Dwarf', 'Gnome', 'NightElf', 'Skyborne']) {
		const mine = list.filter(({ step, goal }) => fits(step.only, race) && fits(goal.only, race));
		const fp = mine.findIndex(({ goal }) => goal.t === 'getfp' && goal.location === 'Ratchet');
		const boat = mine.findIndex(({ goal }) => goal.t === 'goto' && goal.text === 'Boat to Booty Bay');
		assert.ok(fp >= 0 && boat >= 0 && fp <= boat, `${race} Warlocks learn the Ratchet flight path before the boat`);
	}
});


// Flow review, Alliance 40 (0.3.6): Mudrock Soup and Bugs (1204) was handed to Morgan Stern on a ride back from Sentry
// Point to Theramore and out past Sentry Point again; it now goes in on the second Theramore stop, with Stinky's
// Escape to the same NPC.
test('Dustwallow Marsh (Alliance 40): Mudrock Soup and Bugs handed in with Stinky\'s Escape, no ride back from Sentry Point', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const soup = at(list, 'turnin 1204', is('turnin', 1204));
	assert.equal(list[soup].step, list[at(list, 'turnin 1222', is('turnin', 1222))].step, 'on the stop that hands Stinky in');
	assert.equal(list[at(list, 'accept 1258', is('accept', 1258))].step, list[soup].step, '... and Bugs taken there');
	const sentry = at(list, 'turnin 1265', is('turnin', 1265));
	const manor = at(list, 'accept 1218', is('accept', 1218));
	assert.ok(!list.slice(sentry, manor).some(({ step }) => step.title === 'Theramore'), 'Sentry Point straight on to Swamplight Manor');
});


// Flow review, Alliance 49-51 (0.3.6): the Searing Gorge guide ends in Ironforge, where the Un'Goro guide's last stop
// came back for Curator Thorius (3368), Karnik/Tymor/Xiggs (3448-3451) and Laris (4512), all open at 48, after a hearth
// to Thelsamar and before Menethil, the boat and Auberdine to Astranaar. Those are now handed in and taken on the Searing
// Gorge guide's Ironforge stop, and only Priests and Mages (Cenarion Aid 8254, Magecraft 8250: level 50) still go back;
// everyone else flies from Marshal's Refuge to Astranaar and trains on the next guide's Ironforge stop.
test('Searing Gorge and Un\'Goro (Alliance 49-50): the Ironforge quests on the first Ironforge stop, Un\'Goro ends in the crater', { skip }, () => {
	const sg = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const flyIF = at(sg, 'fly to Ironforge', (g) => g.t === 'fly' && g.location === 'Ironforge');
	for (const [t, q] of [['turnin', 3368], ['accept', 3448], ['accept', 4512], ['turnin', 3448], ['accept', 3449], ['turnin', 3451]]) {
		assert.ok(at(sg, `${t} ${q}`, is(t, q)) > flyIF, `${t} ${q} on the Ironforge stop`);
	}
	const ug = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	assert.ok(!ug.some(({ goal }) => [3368, 3448, 3449, 3450, 3451, 4512].includes(goal.quest)), 'none left for Un\'Goro');
	// Fix round 2026-11-20: the Burning Steppes guide now opens with the hearth to Ironforge, where Priests and Mages take
	// Cenarion Aid and Magecraft and everyone trains, so Un'Goro ends at the refuge for every class: still no Ironforge
	// trip of its own, and nothing taken there that the next guide's Ironforge stop does.
	for (const cls of ['WARRIOR', 'PRIEST', 'MAGE']) {
		const list = ug.filter(forClass(cls));
		const refuge = list.findLastIndex(({ goal }) => goal.t === 'turnin' && goal.map === 1449);
		assert.ok(refuge >= 0, `${cls}: the crater's hand-ins are in the guide`);
		assert.ok(!list.slice(refuge).some(({ goal }) => ['fly', 'hearth', 'train'].includes(goal.t) || goal.quest === 8254 || goal.quest === 8250), `${cls}: no flight, hearth, training or class pickup after the crater's last hand-in`);
	}
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide').filter(forClass('WARRIOR'));
	const train = bs.findIndex(({ goal }) => goal.t === 'train');
	assert.ok(train >= 0 && train < bs.findIndex(({ goal }) => goal.t === 'fly' && goal.location === 'Nethergarde Keep'), 'Warriors train on the Burning Steppes guide\'s Ironforge stop before flying south');
});


// 50-60 rework: 01-burning-steppes opens with south-west Azshara from Marshal's Refuge (Astranaar flight), then
// hearths to Ironforge where Priests and Mages take Cenarion Aid (8254) and Magecraft (8250) before Blasted Lands.
test('Alliance 50-60/01: opens in south-west Azshara, then hearths to Ironforge for Cenarion Aid and Magecraft', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const [first] = bs;
	assert.ok(first.goal.t === 'fly' && first.goal.location === 'Astranaar', 'opens by flying from Marshal\'s Refuge to Astranaar for south-west Azshara');
	assert.ok(!bs.some(({ goal }) => goal.t === 'hearth'), 'no hearth goal');
	const toBL = bs.findIndex(({ goal }) => goal.t === 'fly' && goal.location === 'Nethergarde Keep');
	for (const [q, cls] of [[8254, 'PRIEST'], [8250, 'MAGE']]) {
		const mine = bs.filter(forClass(cls));
		const i = mine.findIndex(({ goal }) => is('accept', q)(goal));
		assert.ok(i >= 0 && bs.indexOf(mine[i]) < toBL, `${cls}: accept ${q} in Ironforge before Blasted Lands`);
	}
});


// Flow review, Alliance 49/54/59: The Apes of Un'Goro is taken on the first Torwa visit (40-50/07), the pelts on
// the second visit's pass by Ironstone Plateau next to the Northern Pylon (03-winterspring), handed in on the first
// Torwa stop there, and U'cha (4301) is accepted at Torwa and hunted on 06-silithus at 59+.
test('Un\'Goro (Alliance 54/59): the gorilla pelts on the northern pass, U\'cha deferred to 06-silithus at 59+', { skip }, () => {
	const first = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	assert.equal(first[at(first, 'accept 4289', is('accept', 4289))].step, first[at(first, 'accept 4291', is('accept', 4291))].step, 'taken with The Scent of Lar\'korwi');
	const list = goals('forever/alliance/50-60/03-winterspring.guide');
	const pelts = list.findIndex(({ goal }) => goal.t === 'collect' && goal.quest === 4289);
	assert.ok(pelts > at(list, 'pterrordax at the pylon', (g) => g.t === 'kill' && g.quest === 4501) && pelts < at(list, 'turnin 4501', is('turnin', 4501)), 'pelts between the pylon and the refuge');
	const hand = at(list, 'turnin 4289', is('turnin', 4289));
	assert.ok((list[hand].step.when || []).some((p) => p.k === 'complete' && !p.neg), 'handed in on the first Torwa stop once done');
	assert.ok(hand < at(list, 'accept 4301', is('accept', 4301)), '4301 accepted after 4289 hand-in');
	const fallback = list.filter(({ goal, step }) => goal.t === 'collect' && goal.quest === 4289 && (step.when || []).some((p) => p.k === 'onquest' && !p.neg));
	assert.ok(fallback.length >= 6, 'both pelt steps wait for 4289 in the log');
	const six = goals('forever/alliance/50-60/06-silithus.guide');
	assert.ok(at(six, 'collect 4301', (g) => g.t === 'collect' && g.quest === 4301) < at(six, 'turnin 4301', is('turnin', 4301)), 'U\'cha killed and handed in on 06-silithus');
});


// Alliance 30-40 Desolace (0.3.6): Karnitol's Chest lies beside Azore's tower, which the
// first Desolace visit (02) climbs for the Sceptre of Light, so the chain is opened there and its report goes in on that
// visit's last Kreldig stop. The south loop (06) then dives for the satchel on its one trip to the north-west coast, opens
// Rackmore's Chest (every race: the quest's race mask is all) right after the Serpent Statue, and visits Nijel's Point
// once at the end instead of walking back to it from the wreck in the middle of the loop.
test('Alliance Desolace: the Karnitol chest on the first visit, one Nijel\'s Point stop and Rackmore for every race on the south loop', { skip }, () => {
	const des = goals('forever/alliance/30-40/02-desolace.guide');
	assert.equal(des[at(des, 'accept 1454', is('accept', 1454))].s, des[at(des, 'turnin 1453', is('turnin', 1453))].s, 'taken from Kreldig with his letter');
	const azore = at(des, 'accept 5741', is('accept', 5741));
	const chest = at(des, 'turnin 1454', is('turnin', 1454));
	assert.equal(des[chest].s, des[azore].s + 1, 'the chest right after Azore');
	assert.ok(chest < at(des, 'turnin 1438', is('turnin', 1438)), 'before Thunder Axe Fortress');
	const report = at(des, 'turnin 1455', is('turnin', 1455));
	assert.equal(des[report].s, des[at(des, 'turnin 1459', is('turnin', 1459))].s, "on the last Kreldig stop");
	assert.equal(des[at(des, 'accept 1456', is('accept', 1456))].s, des[report].s, 'the satchel errand taken there');

	const sth = goals('forever/alliance/30-40/06b-desolace.guide');
	const satchel = at(sth, 'collect 6245', (g) => g.t === 'collect' && g.quest === 1456);
	const statue = at(sth, 'use 15766', (g) => g.t === 'use' && g.quest === 6027);
	const golden = at(sth, 'collect 15881', (g) => g.t === 'collect' && g.item === 15881);
	assert.ok(sth[satchel].s <= sth[golden].s && sth[golden].s <= sth[statue].s, 'the golden key on the naga coast, between the satchel and the statue');
	const claim = at(sth, 'turnin 6161', is('turnin', 6161));
	assert.equal(sth[claim].s, sth[statue].s + 1, "Rackmore's Chest right after the statue");
	for (const i of [at(sth, 'accept 6161', is('accept', 6161)), sth.findIndex(({ goal }) => goal.t === 'collect' && goal.quest === 6161), golden, claim]) {
		assert.ok(everyone(sth[i]), `${sth[i].goal.t} 6161 has no race filter`);
	}
	const kreldig = sth.map(({ goal }, i) => ((goal.t === 'turnin' && [1455, 1456, 1466].includes(goal.quest)) || (goal.t === 'accept' && [1457, 1467].includes(goal.quest)) ? i : -1)).filter((i) => i >= 0);
	assert.ok(kreldig.every((i) => i > satchel && sth[i].s === sth[kreldig[kreldig.length - 1]].s), "Kreldig's hand-ins on one stop after the coast");
	assert.ok(!sth.some(({ goal }) => is('accept', 1456)(goal)), 'the satchel errand comes from 02');
});


// Review (0.3.6, Alliance 30-40/03): Glorin Steelbrow spawns in the Deepwater Tavern (10.6,60.6), beside Mikhail,
// whom the next step visits; the tip sent players up Menethil Keep, where Captain Stoutfist stands.
test('Alliance Menethil 32: Glorin Steelbrow is in the Deepwater Tavern, not the keep', () => {
	const guide = 'forever/alliance/30-40/03-ashenvale.guide';
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.id === 'ba3040-menethil-glorin-in-the-tavern');
	assert.ok(rec, 'the tip is a record');
	const tips = stepTips(guide, /^\s+turnin 270\b/);
	assert.deepEqual(tips, [rec.tip]);
	assert.match(tips[0], /Deepwater Tavern/);
	assert.doesNotMatch(tips[0], /keep\./);
});


// Alliance 30-40 Arathi (0.3.6): from Northfold Manor the loop goes once round, east
// along the north to the Shards of Myzrael and Drywhisker Gorge, back to the Stone of East Binding, south to Witherbark
// Village and north-west to Quae. The guide went to the troll village in the south-east first, then north to the shards,
// east to the gorge and south again to Quae.
test('Alliance Arathi: Northfold, the shards and the gorge, then Witherbark Village on the way to Quae; the eastern circle after Kinelory', { skip }, () => {
	const list = goals(ARATHI);
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const northfold = stepOf('kill 2589', (g) => g.t === 'kill' && g.quest === 681);
	const shards = stepOf('accept 651', is('accept', 651));
	const east = stepOf('collect 4484', (g) => g.t === 'collect' && g.item === 4484);
	const trolls = stepOf('collect 5040', (g) => g.t === 'collect' && g.item === 5040);
	const quae = stepOf('turnin 659', is('turnin', 659));
	const kinelory = stepOf('turnin 660', is('turnin', 660));
	assert.ok(northfold < shards && shards < trolls && trolls < quae, `Northfold ${northfold}, shards ${shards}, Witherbark ${trolls}, Quae ${quae}`);
	assert.equal(trolls, shards + 1, 'Witherbark right after the shards');
	assert.equal(quae, trolls + 1, 'Quae right after the village');
	// Level tidy (0.4.0): the Cresting Exiles (38-39) at the eastern circle, at about 38 after Kinelory's errand, not at 37.
	assert.equal(east, kinelory + 1, 'the eastern circle right after Kinelory, by Quae\'s camp');
	assert.ok(east < stepOf('turnin 681', is('turnin', 681)), 'before Refuge Pointe');
});


// Alliance 30-40/04b (0.3.6): the Shadowmaw Panthers live around Lake Nazferiti and by
// the Skullsplitter ruins, the Tumbled Crystals' geologists on Lake Nazferiti's shore, none of them by the north-west
// tablets, where the guide listed them (the arrow went from Zul'Kunda south to 36,34 and back north), and the Rebel Camp
// was visited three times. Panther Mastery is now taken on the way in, the lake worked right after Kurzen's Compound,
// and the Rebel Camp's hand-ins made on one stop after the tablets.
// Since the 0.4.3 route review the lake's Tumbled Crystals (Hostile Takeover, 213) are worked on 40-50/01 at about 41
// (next case): the tablets follow the compound, and wherever the route gathers the crystals it is at Lake Nazferiti.
test('Alliance Stranglethorn 35: the tablets after Kurzen\'s Compound, the crystals only at Lake Nazferiti, the Rebel Camp once at the end', { skip }, () => {
	const list = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	const stepOf = (what, pred) => list[at(list, what, pred)].s;
	const kurzen = stepOf('kill 938', (g) => g.t === 'kill' && g.quest === 574);
	const tablets = list.filter(({ goal }) => goal.t === 'collect' && goal.quest === 207).map(({ s }) => s);
	assert.equal(Math.min(...tablets), kurzen + 1, 'the tablets right after the compound');
	for (const file of ['forever/alliance/30-40/04b-stranglethorn-vale.guide', 'forever/alliance/40-50/01-stranglethorn-vale.guide']) {
		for (const { goal } of goals(file).filter(({ goal }) => goal.t === 'collect' && goal.item === 4106)) {
			assert.ok(goal.map === 1434 && goal.x > 40 && goal.y > 15 && goal.y < 30, `${file}: ${goal.t} ${goal.quest} at Lake Nazferiti (${goal.x},${goal.y})`);
		}
	}
	// Level tidy (0.4.0, #2365): Panther Mastery (Shadowmaw 37-38) and Troll Witchery (Skullsplitters 39-42) are worked in 40-50/01.
	assert.ok(!list.some(({ goal }) => [192, 193, 205].includes(goal.quest) && goal.t !== 'accept'), 'no Panther Mastery or Troll Witchery work at 35-36');
	const rebel = list.filter(({ goal }) => goal.t === 'turnin' && [329, 330, 331, 574, 207].includes(goal.quest)).map(({ s }) => s);
	assert.equal(new Set(rebel).size, 1, 'every Rebel Camp hand-in on one stop');
	assert.ok(rebel[0] > Math.max(...tablets), 'after the last tablet');
});


// Route review 0.4.3 (Alliance 30-40): on 04b's loop, at about 35.7, Lake Nazferiti's Tumbled Crystals had players farm
// the Venture Co. Geologists among thirteen Venture Co. Agents (39). Six guide followers died 16 times on the quest;
// one on 0.4.0.1 died four times at level 37. Hostile Takeover (213) is no longer taken, worked or handed in on the two 30-40 loops: Kebok
// gives it on 40-50/01-stranglethorn-vale, which passes the lake at about 41.
test('Alliance Stranglethorn 33-36: Hostile Takeover (213) is not in the 30-40 loops (Venture Co. Agents 39 at the lake)', { skip }, () => {
	for (const file of ['forever/alliance/30-40/04-stranglethorn-vale.guide', 'forever/alliance/30-40/04b-stranglethorn-vale.guide']) {
		assert.ok(!goals(file).some(({ goal }) => goal.quest === 213 || (goal.t === 'collect' && goal.item === 4106)), `${file}: nothing of Hostile Takeover`);
	}
});


// Route review 0.4.3 (Alliance 30-40): at about 35.5, from Smeed's camp, the Kolkar Village step's ears and totems
// sent players into the Magram village (Magram Necromancers 42-43, Guardians 39-41); every death of a 0.4.x follower
// on Centaur Bounty was there. Both collects now stay in Kolkar Village (Kolkar 30-35), on the way back north, and
// each spot still names its own Kolkar (#1616).
test('Alliance Desolace: Centaur Bounty\'s ears and the Carved Centaur Totems are collected in Kolkar Village, not the Magram village (#1616 kept)', { skip }, () => {
	const list = goals('forever/alliance/30-40/02-desolace.guide');
	const local = new Set([4632, 4633, 4634, 4635, 4636, 4637, 5600, 12976, 12977]);
	for (const [quest, item] of [[1387, 6067], [93224, 254432]]) {
		const { goal } = list[at(list, `collect ${item} quest ${quest}`, (g) => g.t === 'collect' && g.item === item && g.quest === quest)];
		assert.ok(goal.spots.length >= 2, `${quest}: search more than one Kolkar camp`);
		const groups = goal.fromNpcsAt?.split(';');
		if (groups) assert.equal(groups.length, goal.spots.length, `${quest}: a target list for every spot`);
		for (const [i, spot] of goal.spots.entries()) {
			assert.ok(spot.x >= 67 && spot.x <= 76 && spot.y >= 38 && spot.y <= 53, `${quest}: spot ${spot.x},${spot.y} is in Kolkar Village`);
			const targets = groups ? groups[i].split(',').filter(Boolean).map(k => goal.fromNpcs[Number(k) - 1]) : goal.fromNpcs;
			assert.ok(targets.length && targets.every(n => local.has(n.npc)), `${quest}: every target at ${spot.x},${spot.y} belongs to the Kolkar camp`);
		}
	}
	const record = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places.find(p => p.id === 'desolace-alliance-kolkar-village-loop');
	assert.ok(record?.path?.points.length >= 2, 'the record keeps the shared loop, not a single point with distant alternatives');
});


// rockzors (#1602, 0.3.6): "include Carved Centaur Totems with the Centaur Bounty quest". Players' recordings
// (build 70862, 41 drops, 5 contributors) have Carved Centaur Totem (254432) dropping from six Kolkar and seven
// Magram kinds; the merged data listed only the Maraudine, so the quest waited for the south loop's Valley of
// Spears (30-40/06). A forever-db correction adds the droppers and the first visit takes it with Centaur Bounty.
test('rockzors (#1602): Alliance Desolace takes Carved Centaur Totems with Centaur Bounty at Kolkar Village', { skip }, () => {
	const kolkar = [4632, 4633, 4634, 4635, 4636, 4637];
	const magram = [4638, 4639, 4640, 4641, 4642, 4643, 4645];
	const corr = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'corrections', 'items.json'), 'utf8'))['254432'];
	assert.ok(corr, 'the drops are a correction');
	assert.deepEqual(corr.addDrops.npc, [...kolkar, ...magram]);
	assert.ok([corr.source].flat().some((s) => s.kind === 'recording'), 'cites the recordings');
	const droppers = Object.keys(refData().items[254432]?.drops?.npc || {}).map(Number);
	assert.ok(kolkar.every((n) => droppers.includes(n)), 'the data has the Kolkar droppers (rebuild data/forever with forge data build so the correction applies)');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(fixes.overrides.include.some((e) => e.q === 93224 && e.after?.[0] === 'accept' && e.after?.[1] === 1387), 'the route record');
	const list = goals('forever/alliance/30-40/02-desolace.guide');
	const step = (what, pred) => list[at(list, what, pred)].s;
	assert.equal(step('accept 93224', is('accept', 93224)), step('accept 1387', is('accept', 1387)), 'Pentigast with Melkins');
	const totems = at(list, 'collect 254432', (g) => g.t === 'collect' && g.quest === 93224);
	assert.equal(list[totems].s, step('collect 6067', (g) => g.t === 'collect' && g.quest === 1387), 'the totems with the ears');
	const handIn = at(list, 'turnin 93224', is('turnin', 93224));
	assert.ok(handIn > totems && list[handIn].s === step('turnin 1387', is('turnin', 1387)), 'both hand-ins on the last Nijel\'s Point stop');
	const south = goals('forever/alliance/30-40/06b-desolace.guide');
	at(south, 'accept 93224 (06b keeps it for a fresh start)', is('accept', 93224));
	at(south, 'turnin 93224 (06b)', is('turnin', 93224));
});


// Roaming-NPC sweep: the Alliance 'Fallow Sanctuary' step waited for Noboru the Cudgel (5477), who walks a 56-node path
// through the ruins: his cudgel and Noboru the Cudgel (1392) are optional; the hand-in at Magtoor stays a plain goal.
test('forever/alliance/30-40/05-arathi-highlands.guide: Noboru\'s cudgel and quest are optional, the hand-in is not', { skip }, () => {
	const list = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	assert.ok(list[at(list, 'collect 6196', (g) => g.t === 'collect' && g.item === 6196)].goal.optional, 'the cudgel never holds the step');
	assert.ok(list[at(list, 'accept 1392', is('accept', 1392))].goal.optional, 'nor its accept');
	assert.ok(!list[at(list, 'turnin 1392', is('turnin', 1392))].goal.optional, 'Magtoor takes it from whoever carries it');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.optional;
	assert.ok(rf.some((e) => e.q === 1392), 'route-fixes deliberate.optional 1392');
});



// Route review (0.3.7), label vs quest levels: Un'Goro Crater is labelled 49-50 but works level 51-53
// quests (the calibrated level model: Lar'korwi, the pylons and the expedition at +3.3 to +4.0), and Stranglethorn's
// second visit 35-36 works Troll Witchery (40) at 36. The label stays the route's character level; the guide says
// up front why its quests run higher and how hard the mobs hit (as Horde Hillsbrad & Arathi).
test('Alliance Un\'Goro and Stranglethorn 35-36: the guide says why its quests run above its label', { skip }, () => {
	for (const [file, lo, hi, levels] of [
		// 0.4.0: the label follows the route's level model, arrival to exit (fix round 1: the first Un'Goro visit 49.31 ->
		// 50.40; fix round 2, the model without accept-time grinding: Stranglethorn's second visit 35.03 -> 35.90).
		['forever/alliance/40-50/07-un-goro-crater.guide', 49, 50, /51-53/],
		['forever/alliance/30-40/04b-stranglethorn-vale.guide', 35, 36, /37-38/],
	]) {
		const g = compiled(file);
		assert.deepEqual([g.minLevel, g.maxLevel], [lo, hi], `${file}: the label stays the route's character levels`);
		assert.match(g.pitch || '', levels, `${file}: the pitch names the quest levels`);
		assert.match(g.pitch || '', /one at a time/);
	}
});


// #1542: Assassin's Contract (3668, starts 522) drops only from the Shadowy Assassin (2434), one stealthed mob on
// Southshore's edge that few players find, and the Southshore step held until he came: his kill, the contract and both
// quests of the chain (522, then Baron's Demise 523) are optional now, so home and Magistrate Henry Maleb's hand-in and
// next quest finish the step. Whoever carries a quest of the chain still hands it in.
test('Alliance Arathi Highlands: the Shadowy Assassin never holds the Southshore step (#1542)', { skip }, () => {
	const list = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	const { step } = list[at(list, 'kill 2434', (g) => g.t === 'kill' && g.npc === 2434)];
	const chain = (g) => (g.t === 'kill' && g.npc === 2434) || (g.t === 'collect' && g.item === 3668) || (g.t === 'accept' && g.quest === 522);
	assert.equal(step.goals.filter(chain).length, 3, 'the kill, the contract and the accept are on the step');
	for (const g of step.goals.filter(chain)) assert.ok(g.optional, `${g.t} ${g.quest || g.npc || g.item} never holds the step`);
	for (const g of step.goals.filter((g) => !chain(g) && g.t !== 'turnin')) assert.ok(!g.optional, `${g.t} ${g.quest || g.location || ''} still does`);
	assert.ok(!list[at(list, 'turnin 522', is('turnin', 522))].goal.optional, 'whoever carries 522 hands it in');
	// Level tidy (0.4.0): Baron's Demise (Baron Vardus, 40) and Dark Council (Nagaz, 40) are left out at 38.
	assert.ok(!list.some(({ goal }) => [523, 525, 537].includes(goal.quest)), 'no Baron\'s Demise, Further Mysteries or Dark Council');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(rf.deliberate.optional.some((e) => e.q === 522), 'route-fixes deliberate.optional 522');
	for (const q of [523, 537]) assert.ok(rf.overrides.skip.some((e) => e.q === q), `route-fixes skips ${q}`);
});


// mutaka's report (#1752): Private Thorsen did not offer Jungle Secrets (215) at the arrow, his camp spot. The game
// offers it only while he is out of the Rebel Camp (a quest condition on his area): at the foot of the path, where
// two Kurzen's Agents ambush him for a few minutes of each half-hour round. All 9 recorded offers were there, none at
// the camp. The accept points there, is optional (he is often not), and Bookie Herod after it goes with it.
test("mutaka's report (#1752): Jungle Secrets from Private Thorsen at the foot of the Rebel Camp's path, optional", { skip }, () => {
	const guide = 'forever/alliance/30-40/04-stranglethorn-vale.guide';
	const list = goals(guide);
	const take = list[at(list, 'accept 215', is('accept', 215))];
	assert.equal(take.goal.optional, true, 'optional: he offers it only a few minutes of each round');
	assert.ok(Math.abs(take.goal.x - 40.3) < 0.3 && Math.abs(take.goal.y - 8.4) < 0.3, `at the foot of the path, not the camp: ${take.goal.x},${take.goal.y}`);
	const s = take.s;
	const who = { race: 'Dwarf', raceName: 'Dwarf', faction: 'Alliance', cls: 'SHAMAN', className: 'Shaman', level: 37 };
	const view = engineRun(guide, who, {
		before: 'w.onQuest(210, { 1 }); w.onQuest(203, { 1 }); w.onQuest(204, { 1 })',
		script: `local out = {}
			for _, g in ipairs(E.GetStepView(${s}).goals) do if g.quest == 215 or g.quest == 200 then out[#out + 1] = g.t .. " " .. g.quest .. " " .. g.status end end
			emit(out)`,
	});
	// Without Jungle Secrets nothing of it holds the step: its hand-in is not this character's, Bookie Herod waits on it.
	assert.deepEqual(Object.values(view).filter((v) => !v.startsWith('accept 215')).map((v) => v.replace(/ (na|skipped)$/, ' passed')), ['turnin 215 passed', 'accept 200 passed']);
});


// 0.4.0 route audit (Refs #2025): Alliance 30-40/06 was the Badlands and then Desolace's south loop in one guide. It is
// split at Thelsamar, where the Badlands loop ends on Ghak Healtouch's hand-in: 06-badlands, then 06b-desolace (the
// south loop, unchanged), so Riverglades can join the route there as a choice. Every quest is in one of the two guides,
// once, and the chain still reaches 40-50/01 at Theramore.
test(`${BADLANDS}: split at Thelsamar: the Badlands, then Desolace's south loop as its own guide`, { skip }, () => {
	const bad = goals(BADLANDS);
	const south = goals(DESOLACE_SOUTH);
	assert.ok(bad.some(({ goal }) => is('turnin', 2500)(goal)), 'the Badlands guide still hands in Ghak Healtouch in Thelsamar');
	assert.equal(compiled(BADLANDS).next, 'forever/alliance/30-40/06b-desolace', 'Badlands leads to Desolace\'s south loop');
	assert.equal(compiled(DESOLACE_SOUTH).next, 'forever/alliance/40-50/01-stranglethorn-vale', 'and 06b leads to 40-50/01');
	assert.equal(south[0].goal.t, 'fly', 'the south loop opens with the flight to Menethil Harbor, from wherever you are (#3771)');
	assert.ok(south.some(({ goal }) => goal.t === 'fly' && /Nijel's Point/.test(goal.location || goal.text || '')), "the flight to Nijel's Point");
	for (const q of [6141, 261, 1466, 5501, 6132, 6134, 6161, 6027, 1456]) {
		assert.ok(south.some(({ goal }) => is('turnin', q)(goal)), `06b hands in ${q}`);
		assert.ok(!bad.some(({ goal }) => goal.quest === q), `06 no longer has ${q}`);
	}
	for (const q of [718, 719, 720, 1106, 738, 703, 710, 711, 2500]) assert.ok(bad.some(({ goal }) => is('turnin', q)(goal)), `06 still hands in ${q}`);
	const fly = south.filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location || goal.text);
	assert.equal(fly[fly.length - 1], 'Theramore', 'the south loop ends on the Theramore flight, where 40-50/01 starts');
});


// 0.4.0 route audit (Refs #2025): Scrounging (733) was collected at Agmond's End on the Badlands loop and handed in to
// Sigrun Ironhew only on 40-50/01's return to Hammertoe's Digsite at about 43. It is handed in on the loop itself, right
// after the second Valley of Fangs stop (Sigrun about 330 yd east of it), before Thelsamar ends the guide.
test(`${BADLANDS}: Scrounging is handed in on the Badlands loop, after the second Valley of Fangs stop`, { skip }, () => {
	const list = goals(BADLANDS);
	const back = at(list, 'turnin 733', is('turnin', 733));
	assert.ok(back > at(list, 'collect 4630 (Scrap Metal)', (g) => g.t === 'collect' && g.quest === 733), 'after the scrap');
	assert.ok(back > at(list, 'turnin 703', is('turnin', 703)), 'after the second Valley of Fangs stop');
	assert.ok(back < at(list, 'turnin 2500', is('turnin', 2500)), 'before Thelsamar');
	const pairs = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.pairs;
	assert.ok(pairs.some((p) => p.faction === 'Alliance' && `${p.a}` === 'turnin,703' && `${p.b}` === 'turnin,733'), 'a record the build keeps');
});


// 0.4.0 route audit (Refs #2025): between Ironforge's training in 30-40/01 (players at about 32.5) and Stormwind's in
// 30-40/05 (about 37.5) nobody but Druids trained, though 30-40/04's Stormwind stop (players at about 35) walks the
// Trade District for Blessed Arm. Every class that trains in Stormwind trains there.
test("forever/alliance/30-40/04b-stranglethorn-vale.guide: every class but Shamans trains on the Stormwind arrival stop", { skip }, () => {
	const list = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	const train = list.filter(({ goal }) => goal.t === 'train');
	assert.equal(train.length, 1, 'one training stop');
	const darkshire = list[at(list, 'fly Darkshire', (g) => g.t === 'fly' && /Darkshire/.test(g.location || g.text || ''))].s;
	assert.ok(train[0].s < darkshire, 'on the Stormwind arrival stop, before flying to Darkshire');
	for (const cls of ['WARRIOR', 'PALADIN', 'HUNTER', 'ROGUE', 'PRIEST', 'MAGE', 'WARLOCK', 'DRUID']) assert.ok(forClass(cls)(train[0]), `${cls} trains there`);
	assert.ok(!forClass('SHAMAN')(train[0]), 'Shamans train in Ironforge');
});


// 0.4.0 route audit (Refs #2025, the #1508 pattern): 30-40/05 walked every character from Ironforge through the Dun
// Morogh tunnel to Thelsamar, though every Alliance character has had the Thelsamar flight path since 03-loch-modan
// (Dwarves and Gnomes since their start). Players' recordings: 3 of 8 people flew it (1-2 minutes), 5 walked (9-27).
// The flight is for whoever knows the flight path, the walk for whoever Polestar hasn't seen learn it.
test(`${ARATHI}: Ironforge to Thelsamar by flight when you know the flight path, the tunnel when you don't`, { skip }, () => {
	const list = goals(ARATHI);
	const fly = list[at(list, 'fly Thelsamar', (g) => g.t === 'fly' && /Thelsamar/.test(g.location || g.text || ''))];
	assert.ok((fly.step.when || []).some((p) => p.k === 'taxi' && !p.neg), 'the flight is when taxi "Thelsamar"');
	const walk = list.find(({ step, goal }) => goal.t === 'goto' && /Thelsamar/.test(goal.text || goal.location || '') && (step.when || []).some((p) => p.k === 'taxi' && p.neg));
	assert.ok(walk, 'the tunnel walk is when !taxi "Thelsamar"');
	assert.ok(!list.some(({ step }) => step.only && step.only.races), 'no step of this guide goes by race');
});


// 0.4.0 route audit (Refs #2025): 30-40/03 sends players down the Great Lift into Thousand Needles for Highperch with no
// word on the lift; players' recordings show 11 deaths of 3 people there on this guide's way down, none with an attacker
// recorded (falls). The step says to wait for the lift. Since the 2026-11-20 fix round the first Thousand Needles step,
// the one active on the way down, is Lonebrow's Journal by the lift's foot: the warning is there.
test(`${ASHENVALE_30}: the Great Lift step says to wait for the lift`, { skip }, () => {
	const list = goals(ASHENVALE_30);
	const sac = list[at(list, 'accept 1100', is('accept', 1100))];
	const tip = [].concat(sac.step.note || []).join(' ');
	assert.match(tip, /Careful:.*lift is level/, tip);
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.id === '2025-great-lift-wait');
	assert.ok(rec, 'a record the build keeps');
	assert.equal(rec.tip, tip, 'the guide carries the record\'s tip');
});


// 0.4.0 route audit (Refs #2025): 30-40/04's Kurzen's Compound step sends players to the compound's outer edge for its
// level 32 Jungle Fighters, while Kurzen Elites and Witch Doctors (36) hold its eastern half; players' recordings: 3
// people killed 5 times by them at about 33. The step warns.
test("forever/alliance/30-40/04-stranglethorn-vale.guide: the Kurzen's Compound step warns of the Elites in its east", { skip }, () => {
	const list = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	const fight = list[at(list, 'kill 937', (g) => g.t === 'kill' && g.quest === 203)];
	const tip = [].concat(fight.step.note || []).join(' ');
	assert.match(tip, /Careful: Kurzen Elites and Witch Doctors \(36\)/, tip);
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.id === '2025-kurzen-compound-careful');
	assert.ok(rec, 'a record the build keeps');
});


// 0.4.0 route audit (Refs #2025, as 6558e6487 for 04b): 30-40/05 is labelled 36-38 (the levels the route plays it at),
// while its worked quests' median is 37 and its 80th percentile 40 (Faldir's Cove and the Alterac Syndicate). The
// pitch says the level 40 quests are there on purpose and how to take their fights.
test(`${ARATHI}: the pitch says why its quests run above its label`, { skip }, () => {
	const g = compiled(ARATHI);
	// Fix round 2 (0.4.0): the level model without accept-time grinding plays it at 35.9-37.4: labelled 35-37, and the
	// pitch still says why its level 40 quests are there. Fix round 2026-11-20: the route now plays it at 36.2-37.9
	// (the round's level model), labelled 36-38; the pitch still explains its level 40 quests.
	assert.match(g.pitch || '', /36 to 38.*Faldir's Cove.*group stop/, g.pitch);
	assert.equal(g.maxLevel, 38, 'the label is the levels the route plays it at');
});


// Alliance level tidy (0.4.0): never sent at mobs two or more levels over the player. The 30-40 spots that were:
// the Syndicate camp at 32 (Thieves 33-34, Wizards 34-35), the Saltstone Gazers at 32-33 (34-35), Sin'Dall (37) and
// the Lashtails (35-36) at 34, the Shadowmaw Panthers (37-38) and Skullsplitters (39-42, #2365) at 35-36, Vardus and
// Nagaz (40) at 38, Faldir's Cove (naga 38-40, water elementals 40) at 38, the Greater Rock Elementals (42-44) at 39.
test('Alliance level tidy 30-40: no solo quest sends players at mobs two levels over them', { skip }, () => {
	const g = (f) => goals(`forever/alliance/30-40/${f}.guide`);
	const has = (list, q) => list.some(({ goal }) => goal.quest === q);
	const hills = g('01-hillsbrad-foothills');
	const arathi = g('05-arathi-highlands');
	for (const q of [505, 510, 511, 514]) assert.ok(!hills.some(({ goal }) => goal.quest === q && !is('accept', 505)(goal)), `01: no ${q} work`);
	const shore = hills[at(hills, 'getfp Southshore', (x) => x.t === 'getfp' && /Southshore/.test(x.location || ''))].s;
	assert.equal(hills[at(hills, 'accept 505', is('accept', 505))].s, shore, '01: Maleb gives Syndicate Assassins on the Southshore stop (pick up now, work later)');
	const camp = at(arathi, 'kill 2241 quest 505', (x) => x.t === 'kill' && x.quest === 505);
	assert.ok(at(arathi, 'accept 505', is('accept', 505)) < camp && camp < at(arathi, 'getfp Refuge Pointe', (x) => x.t === 'getfp' && /Refuge Pointe/.test(x.location || '')), '05: the camp on the road from Southshore to Refuge Pointe');
	assert.ok(at(arathi, 'turnin 510', is('turnin', 510)) < at(arathi, 'collect 3505', (x) => x.t === 'collect' && x.quest === 512), '05: Noble Deaths taken before Strahnbrad');
	assert.ok(!has(g('03-ashenvale'), 1175), '03: no A Bump in the Road');
	const stv = g('04-stranglethorn-vale');
	const stv2 = g('04b-stranglethorn-vale');
	for (const q of [188, 195]) {
		assert.ok(!stv.some(({ goal }) => goal.quest === q && !['accept', 'turnin'].includes(goal.t)), `04: ${q} not worked at 34`);
		assert.ok(stv.some(({ goal }) => is('accept', q)(goal)), `04: ${q} taken where its giver hands in the elder tigers and raptors`);
		if (q === 195) assert.ok(at(stv2, `accept ${q}`, is('accept', q)) < at(stv2, `turnin ${q}`, is('turnin', q)), `04b: ${q} taken and handed in`);
		else {
			const paw = stv2[at(stv2, 'collect the paw', is('collect', 188))];
			assert.ok(paw.goal.optional, 'the paw never holds the raptor hunt');
			assert.ok(paw.step.when.some(p => p.k === 'level' && !p.neg && p.op === '>=' && p.n === 36), "no Sin'Dall hunt below 36");
			assert.ok(paw.step.when.some(p => p.k === 'onquest' && !p.neg && p.q.length === 1 && p.q[0] === 188), 'the tiger only shows for a player holding Tiger Mastery');
			assert.ok(stv2[at(stv2, 'turn in the paw', is('turnin', 188))].goal.optional, 'no paw needed to leave camp');
		}
	}
	const level = stv.filter(({ goal }) => goal.t === 'level').at(-1).goal;
	assert.notEqual(level.npc, 1085, '04: the top-up to 34 is not on the elder tigers (34-35)');
	for (const q of [192, 205]) assert.ok(!stv2.some(({ goal }) => goal.quest === q && goal.t !== 'accept'), `04b: no ${q} work`);
	assert.ok(stv.some(({ goal }) => is('accept', 192)(goal)), '04: Erlgadin gives Panther Mastery on the Panthers hand-in');
	assert.equal(stv2[at(stv2, 'accept 205', is('accept', 205))].s, stv2[at(stv2, 'turnin 207', is('turnin', 207))].s, '04b: Nimetz gives Troll Witchery on the Kurzen hand-in');
	const jungle = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	for (const [q, giver] of [[192, 196], [205, 622], [188, 196]]) {
		const work = jungle.findIndex(({ goal }) => goal.quest === q && ['kill', 'collect'].includes(goal.t));
		assert.ok(work >= 0 && work < at(jungle, `turnin ${q}`, is('turnin', q)), `40-50/01: ${q} worked before its hand-in`);
		assert.ok(Math.abs(jungle[at(jungle, `turnin ${q}`, is('turnin', q))].s - jungle[at(jungle, `turnin ${giver}`, is('turnin', giver))].s) <= 1, `40-50/01: ${q} handed in with ${giver}, on the ride north`);
	}
	assert.ok(g('02-desolace').some(({ goal }) => is('accept', 6161)(goal)), "02: Rackmore's Log taken beside Karnitol's Chest");
	const bad = g('06-badlands');
	assert.ok(at(bad, 'accept 97617', is('accept', 97617)) < at(bad, 'accept 719', is('accept', 719)), '06: Dorgaron gives Safety Checks at the foot of the pass');
	assert.ok(!bad.some(({ goal }) => goal.t === 'collect' && goal.item === 278404), "06: no Pristine Mattock among Agmond's End's Shamans and Murdaloc");
	const badlands2 = goals('forever/alliance/40-50/02-badlands.guide');
	const mattock = badlands2.findIndex(({ goal }) => goal.t === 'collect' && goal.item === 278404);
	assert.ok(mattock >= 0 && badlands2[mattock].s === badlands2[at(badlands2, 'kill quest 739', (x) => x.t === 'kill' && x.quest === 739)].s, '40-50/02: the mattock with Murdaloc');
	assert.ok(mattock < at(badlands2, 'turnin 97617', is('turnin', 97617)), '40-50/02: Dorgaron takes Safety Checks on the ride north');
	for (const q of [662, 664, 665, 666]) {
		for (const { step } of arathi.filter(({ goal }) => goal.quest === q)) assert.ok(whenOn(step, 'group', 665), `05: ${q} only on the Faldir's Cove group choice`);
	}
	for (const q of [523, 537, 551]) assert.ok(!has(arathi, q), `05: no ${q}`);
	const scrap = g('06-badlands').find(({ goal }) => goal.t === 'collect' && goal.quest === 733).goal;
	assert.ok(scrap.x < 35, `06: the scrap from the Dustbelcher Ogres west of Agmond's End (${scrap.x},${scrap.y})`);
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	for (const q of [1175, 523, 537, 551]) assert.ok(rf.overrides.skip.some((e) => e.q === q), `route-fixes skips ${q}`);
	assert.ok(rf.deliberate.group.some((e) => e.q === 665), 'Faldir\'s Cove is a group record');
});


test('Swamp of Sorrows (#2416, Yunra): Karana and Pelluk on the Harborage stop, the crystals are clicked', { skip }, () => {
	const list = goals(ARATHI);
	const harbor = list[at(list, 'accept 1389', is('accept', 1389))].s;
	for (const q of [93429, 93430]) {
		assert.equal(list[at(list, `accept ${q}`, is('accept', q))].s, harbor, `${q} taken with Magtoor`);
		assert.equal(list[at(list, `turnin ${q}`, is('turnin', q))].s, list[at(list, 'turnin 1389', is('turnin', 1389))].s, `${q} handed in with Magtoor`);
	}
	const crystals = list[at(list, 'collect 6071', (g) => g.t === 'collect' && g.quest === 1389)];
	assert.equal(list[at(list, 'collect 258530', (g) => g.t === 'collect' && g.quest === 93430)].s, crystals.s, 'the Lucky Lure on the Fallow Sanctuary step');
	assert.doesNotMatch(stepTips(ARATHI, /collect 6071 quest 1389/).join(' '), /mobs drop the crystals/, 'the crystals are not said to drop');
	assert.match(stepTips(ARATHI, /collect 6071 quest 1389/).join(' '), /blue crystals/);
});


test('Stranglethorn to Desolace (#2403, dloyd): players who know Stonetalon Peak fly there, warlocks to Astranaar for the Heartswood', { skip }, () => {
	const list = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	const peak = list.filter(({ goal }) => goal.t === 'fly' && /Stonetalon Peak/.test(goal.location || ''));
	assert.equal(peak.length, 1, 'one flight to Stonetalon Peak');
	assert.ok((peak[0].step.when || []).some((p) => p.k === 'taxi' && !p.neg), 'only for players who know the flight');
	const astr = list.filter(({ goal }) => goal.t === 'fly' && /Astranaar/.test(goal.location || ''));
	assert.ok(astr.some(({ step }) => (step.when || []).some((p) => p.k === 'taxi' && p.neg)), 'Astranaar for everyone else');
	assert.ok(at(list, 'collect 6912', (g) => g.t === 'collect' && g.quest === 1738) > 0, 'the Heartswood step stays');
});


test('Alliance level tidy 30-40: Lifting the Curse on 01\'s Menethil stop, Cleansing the Eye in its Stormwind', { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const take = at(list, 'accept 290', is('accept', 290));
	const box = at(list, 'turnin 290', is('turnin', 290));
	const glorin = at(list, 'turnin 292', is('turnin', 292));
	const boat = at(list, 'Boat to Southshore', (g) => g.t === 'goto' && /Boat to Southshore/.test(g.text || g.location || ''));
	assert.ok(take < box && box < glorin && glorin < boat, 'Fitzsimmons, the wreck, Glorin, then the boat');
	assert.ok(at(list, 'turnin 293', is('turnin', 293)) > boat, 'Benedictus on the Stormwind stop at the end');
});


// Fix round 1 (0.4.0 Alliance audit): the Cook in the Cage's key drops only from Kurzen's Subchiefs (35-36, three beside
// Colonel Kurzen, a 39-40 elite) and Elites (36-37), two over players on 04b at about 35: Wendel's quest is taken at his
// cage there and worked on 40-50/01's Rebel Camp stop at about 41, Returning to Port handed to Captain Aransas on its
// Booty Bay stop.
test('Alliance 30-40/40-50: The Cook in the Cage taken on 04b, worked from 40-50/01\'s Rebel Camp, Returning to Port at Booty Bay', { skip }, () => {
	const b = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	const take = at(b, 'accept 97047', is('accept', 97047));
	assert.ok(at(b, 'accept 574', is('accept', 574)) < take && take < at(b, 'kill 938', (g) => g.t === 'kill' && g.npc === 938), 'taken with Special Forces, at Wendel\'s cage');
	assert.ok(!b.some(({ goal }) => goal.quest === 97047 && goal.t !== 'accept'), 'no key, uniform or hand-in on 04b');
	const s = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const key = at(s, 'collect 216616', (g) => g.t === 'collect' && g.item === 216616);
	assert.ok(at(s, 'turnin 622 (Rebel Camp)', is('turnin', 622)) < key, 'after the Rebel Camp hand-in');
	const done = at(s, 'turnin 97047', is('turnin', 97047));
	assert.ok(key < done && done < at(s, 'accept 97048', is('accept', 97048)) && at(s, 'accept 97048', is('accept', 97048)) < at(s, 'turnin 97048', is('turnin', 97048)), 'Wendel freed, then Captain Aransas on the Booty Bay stop');
});


// Fix round 1 (0.4.0 Alliance audit): the Bloodscalp ruins' core (Berserkers, Headhunters, Witch Doctors 36-37) was three
// over players on 04's Savage Coast at about 34; Zimmix, Kebok's ears and the Stolen Shipments are worked in the ruins on
// 04b's Zul'Kunda step at about 36, handed in on its Booty Bay stop. Kebok's quest and the crate are taken on 04.
test('Alliance level tidy 30-40: Anything of Value, Zimmix and Kebok\'s ears in the Bloodscalp ruins on the second loop, handed in at Booty Bay', { skip }, () => {
	const first = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	at(first, 'accept 97328', is('accept', 97328));
	at(first, 'accept 189', is('accept', 189));
	assert.ok(!first.some(({ goal }) => [97329, 97331].includes(goal.quest) || (goal.quest === 189 && goal.t !== 'accept') || (goal.quest === 97328 && goal.t !== 'accept')), 'no ruin work on the first loop');
	const list = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	const ruins = list[at(list, 'collect 2007 (third tablet)', (g) => g.t === 'collect' && g.item === 2007)].s;
	for (const [what, pred] of [['accept 97329', is('accept', 97329)], ['collect 1519', (g) => g.t === 'collect' && g.item === 1519], ['collect 277953', (g) => g.t === 'collect' && g.item === 277953]]) assert.equal(list[at(list, what, pred)].s, ruins, `${what} on the Zul'Kunda step`);
	const lozgil = at(list, 'turnin 97328', is('turnin', 97328));
	assert.equal(list[lozgil].s, list[at(list, 'turnin 97331', is('turnin', 97331))].s, 'Lozgil takes both on the Booty Bay stop');
	assert.equal(list[lozgil].s, list[at(list, 'turnin 189', is('turnin', 189))].s, 'Kebok on the same stop');
});


// Fix round 1 (0.4.0 Alliance audit): three Cresting Exiles (38-39) guard the Stone of East Binding and attack together,
// two over players on 05 at about 37, with no later Arathi visit: Stones of Binding is a group choice.
test('Alliance Arathi: Stones of Binding is a group choice (the East stone\'s Cresting Exiles are 38-39)', { skip }, () => {
	for (const { step, goal } of goals(ARATHI).filter(({ goal }) => goal.quest === 651)) {
		assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(651) && !p.neg), `${goal.t} 651 is under when group 651`);
	}
});


// Fix round 1 (0.4.0 Alliance audit): the Buzzard Gizzard comes from the Starving Buzzards (35-37, 15%) north of
// Hammertoe's Digsite; the Giant Buzzards (39-41) in the far west were where players went for it, three over them.
test('Alliance Badlands: the Buzzard Gizzard points at the Starving Buzzards north of the digsite', { skip }, () => {
	const list = goals('forever/alliance/30-40/06-badlands.guide').filter(({ goal }) => goal.t === 'collect' && goal.item === 7847);
	assert.ok(list.length >= 1);
	assert.ok(Math.hypot(list[0].goal.x - 57.5, list[0].goal.y - 28.6) < 1, `first gizzard point at the Starving Buzzards (${list[0].goal.x},${list[0].goal.y})`);
	for (const { goal } of list) assert.ok(goal.x > 30, 'never the Giant Buzzards in the far west');
});


// 0.4.0 route audit (Refs #2025): 30-40/01 opened with a bare waypoint to Menethil's Deepwater Tavern, 100 yd from the
// flight master 07 lands at, with nothing to do there; the next step turned back south-east to the Angerfang
// Encampment. The guide opens on the catapult now.
test(`${HILLSBRAD_ALLIANCE}: the guide opens on the Dragonmaw catapult, no goal-less waypoint first`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	assert.ok(!list.some(({ goal }) => goal.t === 'goto' && /Deepwater Tavern/.test(goal.text || goal.location || '')), 'no waypoint to the Deepwater Tavern');
	const first = list.find(({ step }) => !step.when || !step.when.length);
	assert.ok(is('turnin', 465)(first.goal), `the first goal is the catapult (465), not ${first.goal.t}`);
});


// 0.4.0 route audit (Refs #2025): Retrieval for Mauren (1078) was taken in 06-ashenvale at about 25 and carried nine
// levels to the Saltstone Basilisks at the Mirage Raceway (30-40/03). Collin Mauren stands in the Slaughtered Lamb
// beside Archmage Malin, whom 30-40/01's Mage Quarter stop visits right before 30-40/03: the quest is taken there.
test(`${HILLSBRAD_ALLIANCE}: Retrieval for Mauren is taken on the Mage Quarter stop, with Archmage Malin`, { skip }, () => {
	const list = goals(HILLSBRAD_ALLIANCE);
	const take = at(list, 'accept 1078', is('accept', 1078));
	assert.equal(list[take].s, list[at(list, 'accept 690', is('accept', 690))].s, 'on the stop with Archmage Malin');
	assert.ok(goals(ASHENVALE_30).some(({ goal }) => goal.t === 'collect' && goal.quest === 1078), 'the scales at the Raceway in 30-40/03');
	const pairs = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.pairs;
	assert.ok(pairs.some((p) => p.faction === 'Alliance' && `${p.a}` === 'accept,690' && `${p.b}` === 'accept,1078'), 'a record the build keeps');
});


// 0.4.0 route audit (Refs #2025, danger at the spot #1575): Desolace's Valley of Bones step (Undead Ravagers, the Ghost
// Magnets): Magram Necrokhans and Corpsefeeders (45, elite) of Shen'dralas walk the bone fields with Magram Necromancers
// (42); players' recordings show 5 deaths around the old Ghost Magnets point. The Ravagers' arrow leads to the fields'
// clear western edge, the crate's to the spot players used it in the east, and the step warns of the elites between.
test(`${DESOLACE_SOUTH}: the Valley of Bones points away from the Shen'dralas elites and warns of them`, { skip }, () => {
	const list = goals(DESOLACE_SOUTH);
	const fight = list[at(list, 'kill 11561', (g) => g.t === 'kill' && g.quest === 261)];
	assert.ok(fight.goal.map === 1443 && Math.hypot(fight.goal.x - 61.1, fight.goal.y - 90.9) < 1, `the Ravagers: the fields' western edge (got ${fight.goal.map} ${fight.goal.x},${fight.goal.y})`);
	// Level tidy (0.4.0): Ghost-o-plasm Round Up is a group choice (route-fixes deliberate.group 6134, #2357's record); its
	// magnets still point at the fields' eastern side for the group.
	for (const [what, pred] of [['crate', (g) => g.t === 'use' && g.quest === 6134], ['ghost-o-plasm', (g) => g.t === 'collect' && g.quest === 6134]]) {
		const { goal, step } = list[at(list, what, pred)];
		assert.ok(goal.map === 1443 && Math.hypot(goal.x - 64.4, goal.y - 91.7) < 1, `${what}: the fields' eastern side (got ${goal.map} ${goal.x},${goal.y})`);
		assert.ok(whenOn(step, 'group', 6134), `${what}: only on the group choice`);
	}
	assert.match([].concat(fight.step.note || []).join(' '), /Careful: Magram Necrokhans and Corpsefeeders \(45, elite\) walk the bone fields/);
	assert.ok(JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.some((f) => f.id === '2025-valley-of-bones-careful'), 'the tip, a record the build keeps');
	const places = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places;
	for (const id of ['1575-desolace-alliance-undead-ravagers-west', '1575-desolace-alliance-ghost-magnets-east']) assert.ok(places.some((p) => p.id === id), `${id}: a record the build keeps`);
});


// 0.4.0 route audit (B26), Alliance 45-48: the Tanaris guide ended Gadgetzan -> Theramore -> boat -> Aerie Peak, and the
// Hinterlands guide went on Ironforge -> Stormwind -> Lakeshire -> Morgan's Vigil (a flight path only) -> Thelsamar (a
// bind only) -> Menethil -> boat -> Auberdine -> Darnassus -> boat -> Stormwind. Now Darnassus comes first, from
// Gadgetzan by the flight to Auberdine, then the boat to Menethil and Aerie Peak; Favored of Elune? (3661), taken in
// Rut'theran, has its Wildkin Feathers picked up in the Hinterlands visit; the hearth is set in Ironforge. Since the
// 0.4.0 fix round the Noxious Lair chain (Centipaar 48-50) is worked on the Un'Goro guide's Gadgetzan landing at about
// 49.5, so Rise of the Silithid (162) goes to Gracina on the next Darnassus stop, at the end of the Burning Steppes guide.
// alliance-40-50 route rework: Darnassus runs from Feathermoon in 03-feralas (hearthing back to Feathermoon), so
// 04-tanaris flies Gadgetzan -> Theramore -> boat Menethil -> Southshore -> Aerie Peak without crossing to Auberdine.
test('Feralas, Tanaris and the Hinterlands (Alliance 45-48): Darnassus before the Hinterlands, the feathers in the Hinterlands, the hearth in Ironforge (0.4.0 audit)', { skip }, () => {
	const fer = goals('forever/alliance/40-50/03-feralas.guide');
	const flyAub = at(fer, 'fly Auberdine', (g) => g.t === 'fly' && g.location === 'Auberdine');
	for (const [t, q] of [['turnin', 2939], ['accept', 3661], ['turnin', 2972], ['turnin', 4267], ['accept', 3764]]) {
		const i = at(fer, `${t} ${q}`, is(t, q));
		assert.ok(i > flyAub, `${t} ${q} after the flight from Feathermoon`);
	}
	const tan = goals('forever/alliance/40-50/04-tanaris.guide');
	assert.ok(!tan.some(({ goal }) => goal.t === 'fly' && goal.location === 'Auberdine'), 'no Gadgetzan -> Auberdine detour');
	assert.ok(!tan.some(({ goal }) => goal.quest === 162), 'no Noxious Lair chain at about 47');
	const ug = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	assert.ok(at(ug, 'accept 162', is('accept', 162)) >= 0, 'Rise of the Silithid taken on the Un\'Goro guide\'s Gadgetzan landing');
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const fw = goals('forever/alliance/50-60/02-felwood.guide');
	assert.ok(at(fw, 'turnin 162', is('turnin', 162)) > at(fw, 'Portal to Darnassus', (g) => g.t === 'goto' && /Darnassus/.test(g.text || g.label || '')), 'and handed to Gracina on the Felwood guide\'s Darnassus stop');
	assert.ok(!bs.some(({ goal }) => goal.quest === 162), 'not on the Burning Steppes guide');
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const feathers = at(hin, 'collect 10819', (g) => g.t === 'collect' && g.quest === 3661);
	assert.ok(feathers < at(hin, 'turnin 2877', is('turnin', 2877)), 'the feathers before Aerie Peak');
	assert.ok(!hin.some(({ goal }) => goal.t === 'getfp' && /Morgan/.test(goal.location || '')), "no Morgan's Vigil detour");
	assert.ok(!hin.some(({ goal }) => [2939, 3022, 2972, 162, 3763].includes(goal.quest)), 'no Darnassus stop left in the Hinterlands guide');
	assert.ok(!hin.some(({ goal }) => goal.t === 'sethome' && /Stoutlager/.test(JSON.stringify(goal))), 'no Thelsamar bind');
	const sg = goals('forever/alliance/40-50/06-searing-gorge.guide');
	assert.ok(sg.findIndex(({ goal }) => goal.t === 'fly' && goal.location === 'Thelsamar') >= 0, 'the Searing Gorge guide flies Ironforge -> Thelsamar');
});


// 0.4.0 route audit, binds sweep (the addon's own travel planner on every Alliance start): the Stormwind bind on the
// Stranglethorn guide's Stormwind stop and the Aerie Peak bind on the Badlands guide's first Aerie Peak visit are never
// hearthed to before the next bind; both are gone.
test('Stranglethorn and the Badlands (Alliance 42-43): no Stormwind or Aerie Peak bind the route never hearths to (0.4.0 audit)', { skip }, () => {
	const bind = (guide, re) => goals(guide).some(({ goal }) => goal.t === 'sethome' && re.test(goal.location || goal.label || JSON.stringify(goal)));
	assert.ok(!bind('forever/alliance/40-50/01-stranglethorn-vale.guide', /Stormwind/), 'no Stormwind bind in 40-50/01');
	assert.ok(!bind('forever/alliance/40-50/02-badlands.guide', /Aerie Peak/), 'no Aerie Peak bind in 40-50/02');
	assert.ok(bind('forever/alliance/40-50/01-stranglethorn-vale.guide', /Booty Bay/), 'the Booty Bay bind stays');
});


// 0.4.0 route audit (F3), Alliance 40: the Humans' riding branch (Jaina, the boat to Menethil, Stormwind, Eastvale) only
// shows from level 40, but its Darkshire -> Booty Bay flight did not, and Humans had no Ratchet step: the level model has
// them at 39.8 at Balos Jacken, so a Human under 40 was pointed at Darkshire from Dustwallow Marsh. Every race below 40
// now takes the Booty Bay boat from Ratchet (one step, no longer one pair per race and class mix), and everyone who
// passes Ratchet's gryphon master by the dock learns the flight path.
test('Stranglethorn Vale (Alliance 40): every race takes the Booty Bay boat from Ratchet below 40, and learns the flight path there (0.4.0 audit)', { skip }, () => {
	const all = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const firstBB = at(all, 'turnin 627', is('turnin', 627));
	for (const race of ['Human', 'Dwarf', 'Gnome', 'NightElf', 'Skyborne']) {
		const list = all.filter(forRaceOf(race)).filter(forClass('WARRIOR'));
		const boat = list.filter(({ goal }) => goal.t === 'goto' && goal.text === 'Boat to Booty Bay');
		assert.equal(new Set(boat.map(({ s }) => s)).size, 1, `${race}: one Booty Bay boat step`);
		assert.ok(list.some(({ goal }) => goal.t === 'getfp' && goal.location === 'Ratchet'), `${race}: Ratchet's flight path at the dock`);
	}
	const human = all.filter(forRaceOf('Human'));
	const lvl = (e, op) => (e.step.when || []).some((w) => w.k === 'level' && JSON.stringify(w).includes(op));
	const humanBoat = human.find(({ goal }) => goal.t === 'goto' && goal.text === 'Boat to Booty Bay');
	assert.ok(lvl(humanBoat, '<'), 'the Humans\' boat is for those under 40');
	for (const e of human.filter(({ goal, s }) => s < firstBB && goal.t === 'fly' && /Booty Bay/.test(goal.location || ''))) {
		assert.ok(lvl(e, '>='), 'the Darkshire flight to Booty Bay only for Humans who took the riding trip at 40');
	}
});


// 0.4.0 route audit (redo of a 0.3.7 grind fix), Alliance 49-50: Un'Goro's written grind ("Level 49.51" and the in-step
// top-ups to 49.6 and 49.79) sat before Marshal's Refuge, whose hand-ins cover it (up to 26.8k XP to go, 32.4k ready).
// One "Level 49.79" now follows the refuge's hand-ins, for whoever is still short. Since the 0.4.0 fix round the
// refuge's last hand-ins on this first visit are J.D. Collie's crystals and Muigin's petals (Making Sense of It waits for
// the later Un'Goro visit). Fix round 2026-11-20: the top-up after the refuge goes to 50 (the next guide opens in
// Ironforge with accepts of minimum 50), so the check takes any top-up from 49 to 50; the fix holds: it still follows
// the refuge's hand-ins.
test("Un'Goro Crater (Alliance 49-50): the written grind comes after Marshal's Refuge's hand-ins (0.4.0 audit)", { skip }, () => {
	const list = goals('forever/alliance/40-50/07-un-goro-crater.guide');
	const grind = list.map((e, i) => [e, i]).filter(([{ goal }]) => goal.t === 'level' && goal.level >= 49 && goal.level <= 50);
	assert.ok(!list.some(({ goal }) => goal.quest === 4321), 'Making Sense of It on the later visit');
	const refuge = Math.max(at(list, 'turnin 4141', is('turnin', 4141)), at(list, 'turnin 4284', is('turnin', 4284)));
	assert.ok(grind.length >= 1, 'a top-up to 49-50');
	for (const [, i] of grind) assert.ok(i > refuge, 'every Un\'Goro top-up comes after the refuge\'s hand-ins');
});


// Bennistrov's report (#1999): the Feralas High Wilderness step ground to level 44.5 on the Rage Scar yetis (46-48) at
// 43-44. The level-45 grind came first, on the Feral Scar yetis (43-45), and the Rage Scar yetis' hides after it. Level
// tidy 0.4.0: the Rage Scar yetis (46-49) are still two or more over the 45 player there, so Improved Quality and the
// Pristine Yeti Hide are left out: the guide never sends you to them.
test("Bennistrov's report (#1999): Feralas never grinds on Rage Scar yetis and keeps Improved Quality (7733) on outer 46-47 yetis after 46+", { skip }, () => {
	const list = goals('forever/alliance/40-50/03-feralas.guide');
	const at45 = list.findIndex(({ goal }) => goal.t === 'level' && goal.level >= 45);
	assert.ok(at45 >= 0, 'a level-45 grind');
	const rageScar = new Set([5296, 5297, 5299]);
	assert.ok(!list.some(({ goal }) => goal.t === 'level' && rageScar.has(goal.grind)), 'never grinds on Rage Scar yetis');
	assert.ok(!list.some(({ goal }) => goal.quest === 7735 || (goal.t === 'collect' && goal.item === 18969)), 'no Pristine Yeti Hide (7735) requirement');
	const c7733 = at(list, 'collect 18947 (7733)', (g) => g.t === 'collect' && g.quest === 7733 && g.item === 18947);
	const t2871 = at(list, 'turnin 2871', is('turnin', 2871));
	assert.equal(list[c7733].goal.npc, 5296, '7733 targets only outer Rage Scar Yetis (5296, 46-47)');
	assert.ok(list[c7733].goal.x && list[c7733].goal.x < 53, '7733 pinned to western outer ridge away from Elder Rage Scars');
	assert.ok(c7733 > t2871, '7733 runs after Isle of Dread when the player is 46+');
});



// 0.4.0 route audit (F5): the first Booty Bay loop runs at about 40 against level 40-43 Bloodsail casters; players died
// in the camp and on the Wild Shore (4 people, 9 deaths in players' recordings). Both steps warn. Since the 0.4.0 fix
// round the Wild Shore's charts and orders wait for the Hinterlands guide's Booty Bay leg (about 48), where those
// casters are under the player: the step there still names them.
test('Stranglethorn Vale (Alliance 40): the Bloodsail camp and the Wild Shore warn of the 40-43 casters (0.4.0 audit)', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	assert.match(JSON.stringify(list[at(list, 'collect 4027', (g) => g.t === 'collect' && g.quest === 610)].step), /Careful: the [^"]*4[0-3]/, 'collect 4027: a heads-up');
	assert.ok(!list.some(({ goal }) => goal.quest === 604 && goal.t !== 'accept'), 'no Wild Shore work at about 40');
	const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	assert.match(JSON.stringify(hin[at(hin, 'kill 1563', (g) => g.t === 'kill' && g.quest === 604)].step), /Swashbucklers \(4[0-3]-4[0-3]\)/, 'kill 1563: the casters named where they are worked');
});


// 0.4.0 route audit (R1) + alliance-40-50 route rework: with the early Hinterlands detour removed from 02-badlands,
// every player flies Menethil -> Southshore, hands in 1052/95786, rides to Aerie Peak, and learns Aerie Peak's flight path.
test('Tanaris (Alliance 47): lands at Southshore and rides to Aerie Peak to learn its flight path (0.4.0 audit)', { skip }, () => {
	const list = goals('forever/alliance/40-50/04-tanaris.guide');
	const ss = at(list, 'fly Southshore', (g) => g.t === 'fly' && g.location === 'Southshore');
	const fp = at(list, 'getfp Aerie Peak', (g) => g.t === 'getfp' && g.location === 'Aerie Peak');
	assert.ok(ss < fp, 'flies to Southshore then learns Aerie Peak on arrival');
});


// Pysch_MC's report (#2199): Forever names npc 5858 "Searing Lava Spider", and the Searing Gorge guide's step for Fiery
// Menace! (7724) called them Greater Lava Spiders, so the player looked for a mob that isn't there. The step, its goal's
// name and the seed's copy use the game's name.
test("Pysch_MC's report (#2199): the Searing Gorge guide names the Searing Lava Spiders as the game does", { skip }, () => {
	for (const file of ['forever/alliance/40-50/06-searing-gorge.guide']) {
		const list = goals(file);
		const spiders = list[at(list, 'kill 5858', (g) => g.t === 'kill' && g.npc === 5858)];
		assert.equal(spiders.step.title, 'Searing Lava Spiders', `${file}: the step's title`);
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8');
		assert.ok(!/Greater Lava Spider/.test(text), `${file}: no "Greater Lava Spider" left`);
	}
	const seed = fs.readFileSync(path.join(__dirname, '..', 'forge', 'seed', 'guides', 'forever', 'alliance', '40-50', '06-searing-gorge.guide'), 'utf8');
	assert.ok(!/Greater Lava Spider/.test(seed), 'the seed copy too');
});


// Felwood end at the tunnel (0.4.0 audit, Alliance 50-60/02): the Emerald Sanctuary's last hand-ins come before the
// Timbermaw block, so the guide ends at Timbermaw Hold, where 50-60/03 starts through the tunnel; the "Level 52.9" top-up
// comes after the Sanctuary's first hand-ins (5155, 4421) that cover most of it, only for a player still short.
// 0.4.3 fix round: the Felwood guide goes on through the tunnel to western Winterspring and on to Darnassus and Feralas,
// ending at Thalanaar; its top-ups are gone.
test('Alliance Felwood: ends at Timbermaw Hold, the Sanctuary hand-ins first; the 52.9 top-up after the hand-ins', { skip }, () => {
	const file = 'forever/alliance/50-60/02-felwood.guide';
	const list = goals(file);
	const last = (pred) => list.reduce((k, e, i) => (pred(e.goal) ? i : k), -1);
	for (const q of [5156, 4906, 5157, 939]) assert.ok(last(is('turnin', q)) < at(list, 'turnin 8462', is('turnin', 8462)), `${q} handed in before Nafien`);
	const steps = compiled(file).steps;
	assert.match(steps[steps.length - 1].title, /Feralas|Thalanaar/, 'the guide ends on the way to Thalanaar');
	assert.ok(!list.some(({ goal }) => goal.t === 'level'), 'no top-up');
});


// Breadcrumb safety (0.4.0 audit, #2025): The Ruins of Kel'Theril (5244) lists To Winterspring! (5249) as its
// prerequisite in the quest data. 5249 is taken from Ivy Leafrunner on Felwood's last Sanctuary stop and handed to Wynd
// Nightchaser right before 5244, so 5244 is offered whichever way the game treats 5249. (0.4.3 fix round: Ivy gives it
// on Felwood's second Sanctuary visit, on the Tanaris and Winterspring guide at about 54, over its minimum level 53.)
test('Alliance Winterspring: To Winterspring! (5249) from Felwood is handed in right before The Ruins of Kel\'Theril (5244)', { skip }, () => {
	const fel = goals('forever/alliance/50-60/03-winterspring.guide');
	assert.ok(at(fel, 'accept 5249', is('accept', 5249)) < at(fel, 'turnin 5249', is('turnin', 5249)), 'Felwood\'s Sanctuary stop takes To Winterspring!');
	assert.ok(!goals('forever/alliance/50-60/02-felwood.guide').some(({ goal }) => goal.quest === 5249), 'not on the first Felwood visit, under its minimum level');
	const ws = goals('forever/alliance/50-60/03-winterspring.guide');
	const t = at(ws, 'turnin 5249', is('turnin', 5249));
	const a = at(ws, 'accept 5244', is('accept', 5244));
	assert.ok(t < a, '5249 handed in before 5244 is taken');
	assert.equal(ws[t].s, ws[a].s, 'on the same Wynd Nightchaser step');
});


// 50-60 rework: 01-burning-steppes hearths once from Azshara to Ironforge's inn (where 40-50/05 binds), flies straight
// to Nethergarde Keep (no Chillwind/Southshore detour), Aerie Peak only for Gammerita's group, Morgan's Vigil by its
// flight path when known, and Thelsamar only for The Horn of the Beast's group.
test('Alliance 50-60/01: hearths to Ironforge, Aerie Peak only for Gammerita\'s group, flies to Nethergarde Keep', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const has = (e, k, neg) => (e.step.when || []).some((p) => p.k === k && !!p.neg === neg);
	assert.ok(!bs.some(({ goal }) => goal.t === 'goto' && /Stoutlager/.test(goal.text || goal.label || '')), 'no hearth to Thelsamar');
	assert.equal(bs.filter(({ goal }) => goal.t === 'goto' && goal.map === 1455 && goal.x === 18.15).length, 1, 'one hearth to Ironforge\'s inn from Azshara');
	const aerie = bs.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Aerie Peak');
	assert.ok(aerie.length === 1 && has(aerie[0], 'group', false), 'Aerie Peak only for the group');
	const nk = bs.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Nethergarde Keep');
	assert.ok(nk.some((e) => has(e, 'group', true)) && nk.some((e) => has(e, 'group', false)), 'Nethergarde Keep straight from Ironforge, or from Aerie Peak for the group');
	const mv = bs.find(({ goal }) => goal.t === 'fly' && goal.location === "Morgan's Vigil");
	assert.ok(mv && has(mv, 'taxi', false), "the flight to Morgan's Vigil when its flight path is known");
	const fp = bs.find(({ goal }) => goal.t === 'getfp' && /Morgan/.test(goal.location || ''));
	assert.ok(fp && has(fp, 'taxi', true), 'else Lakeshire, the pass and its flight path');
	const thel = bs.find(({ goal }) => goal.t === 'fly' && goal.location === 'Thelsamar');
	assert.ok(thel && has(thel, 'group', false), 'Thelsamar only for The Horn of the Beast\'s group');
});


// 0.4.0 audit (0.3.7's ac4485952, the part that never reached dev-040): 50-60/01 takes everyone up to Darnassus for Jenal
// and the Un'Goro Soil (3764), but a character without the soil (a fresh loader) has no business there unless a Druid
// (training): the portal up only with the soil or for Druids, the portal down only from Darnassus.
// (Fix pass 2026-11-20: 50-60/01 no longer goes up to Darnassus at all; the soil, the feathers and Gracina's quest go in
// on 50-60/02's Darnassus stop, which every character makes for Eridan's vial. So nobody is sent up without business.)
test('Alliance 50-60/01: no Darnassus trip without business there (now none at all; the deliveries on 02\'s stop)', { skip }, () => {
	const steps = compiled('forever/alliance/50-60/01-burning-steppes.guide').steps;
	assert.ok(!steps.some((st) => st.title === 'Portal to Darnassus' || st.title === 'Portal to Teldrassil'), 'no portal walk on 01');
	assert.ok(!steps.some((st) => st.goals.some((g) => g.t === 'fly' && /Rut'theran/.test(g.location || ''))), 'no flight to Rut\'theran on 01');
	const fw = compiled('forever/alliance/50-60/02-felwood.guide').steps;
	const up = fw.filter((st) => st.title === 'Portal to Darnassus');
	assert.ok(up.length === 1 && !(up[0].when || []).length && !up[0].only, '02 goes up once, for everyone (Eridan\'s vial)');
	assert.ok(fw.some((st) => st.goals.some(is('turnin', 3764))), 'Jenal takes the soil there');
});


// Danger at the spot (#1575, 0.4.0 audit), Alliance 50-60: level 60 Escaped Core Hounds and Firesworn roam the Burning
// Steppes, Vek'zol (55, elite) stands by Kum'isha's hill, and Ancient Irontree Walkers (59, elite) stand among Felwood's
// Irontree Stompers and Toxic Horrors: each step warns, and the arrows point where the targets are clear of them (the
// broodlings east of Flame Crest; the Toxic Horror at the camp's north-east tip).
test('Alliance 50-60: danger warnings at Dreadmaul Rock, the Blackrock camps, Kum\'isha, Irontree Woods and the Toxic Horrors', { skip }, () => {
	const stepOf = (file, pred) => { const l = goals(file); return l[at(l, 'goal', pred)].step; };
	const BS = 'forever/alliance/50-60/01-burning-steppes.guide';
	const L6 = 'forever/alliance/50-60/06-silithus.guide'; // Toxic Horrors moved to 06 at 58+
	const tipped = (st, re) => assert.ok([st.note, ...(st.notes || []), ...(st.tips || [])].concat(JSON.stringify(st)).some((t) => re.test(t || '')), `${st.title}: ${re}`);
	tipped(stepOf(BS, (g) => g.quest === 3823 && g.t === 'kill' && g.oi === 2), /Escaped Core Hounds/);
	// Level tidy 0.4.0: the Blackrock Stronghold step (Gor'tesh, the medallions) is left out (orcs 55-58 at 52-53), so
	// its Firesworn warning goes with it.
	assert.ok(!goals(BS).some(({ goal }) => goal.quest === 3824 || goal.quest === 4283), 'no Blackrock Stronghold work');
	tipped(stepOf(BS, (g) => g.quest === 3501 && g.t === 'collect'), /Vek'zol/);
	tipped(stepOf(L6, (g) => g.quest === 5086 && g.t === 'collect'), /Ancient Irontree Walkers/);
	const bs = goals(BS);
	const use = bs[at(bs, 'use 4726', (g) => g.t === 'use' && g.quest === 4726)].goal;
	assert.ok(use.x >= 80 && use.y < 40, 'the Draco-Incarcinatrix where the broodlings are');
	const six = goals(L6);
	const th = six[at(six, 'collect 5086', (g) => g.t === 'collect' && g.quest === 5086)].goal;
	assert.deepEqual([th.x, th.y], [50.6, 22.4], 'the Toxic Horror clear of the walkers');
});


// 0.4.0 audit (A1): the last top-up is ground in Terrordale while the route stands there for Egan, before the Marris
// Stead, the Undercroft, Caer Darrow and Chromie; it rode back north to Terrordale from Caer Darrow for it (about 3.4k yd).
// The hand-ins after it (6024, 5846, 5941 and Chillwind Camp's) take it to 60, so it stops at 59.85.
// 0.4.3 fix round: the Plaguelands sweep is at 55-57 on 04, Egan's Restless Souls with it, and Silithus comes last after
// Mount Hyjal: no top-up on either guide (the level model ends Silithus at about 59.5; 06 ends with one dungeon step,
// no mob camp, for a player still under 60).
test('Alliance 50-60/06: the last top-up right after Egan, before the Marris Stead', { skip }, () => {
	assert.ok(!goals('forever/alliance/50-60/04-western-plaguelands.guide').some(topUp04), '04: no top-up (only Scholomance\'s level 55 gate)');
	const six = goals('forever/alliance/50-60/06-silithus.guide').filter(({ goal }) => goal.t === 'level');
	assert.ok(six.every(({ goal }) => !goal.grind && goal.level === 60), '06: only the level-60 dungeon step, no grind camp');
	const g = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	assert.ok(at(g, 'turnin 5281', is('turnin', 5281)) < at(g, 'turnin 5226', is('turnin', 5226)), 'Egan before the final Chillwind hand-ins');
	assert.ok(!g.some(({ goal }) => goal.quest === 6185), 'Marris Stead (6185) left out');
});


// 0.4.0 audit (A2): Ancient Spirit (4261) is handed in at Forest Song on the ride from the Emerald Sanctuary back to
// Talrendis Point, right after Arei's escort, not on a Gadgetzan -> Talrendis Point -> Forest Song detour later.
// 0.4.3 fix round: Felwood's second visit is on the way north to Winterspring (03), which leaves Forest Song and
// Talrendis Point behind: Arei's escort and Ancient Spirit are left out, and no guide flies back for them.
test('Alliance 50-60/06: Ancient Spirit handed in at Forest Song on the way out of Felwood', { skip }, () => {
	for (const name of ['02-felwood', '03-winterspring', '04-western-plaguelands', '06-silithus']) {
		const g = goals(`forever/alliance/50-60/${name}.guide`);
		assert.ok(!g.some(({ goal }) => goal.quest === 4261), `${name}: no Ancient Spirit`);
		assert.ok(g.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Talrendis Point').length <= 1, `${name}: no second flight to Talrendis Point`);
	}
});


// 0.4.0 audit: with the Ratchet flight path known (the 40-50 Stranglethorn guide teaches it at the Booty Bay dock),
// the late Feralas stop flies Thalanaar -> Ratchet instead of Theramore and a ride up the Barrens coast; without it
// the old way stays. 0.4.3 fix round: the flight to Ratchet is from Talonbranch Glade, on 03's way to Tanaris.
test('Alliance 50-60/04: Thalanaar to Ratchet by flight path when known, else Theramore and the coast', { skip }, () => {
	const g = goals('forever/alliance/50-60/03-winterspring.guide');
	const has = (e, neg) => (e.step.when || []).some((p) => p.k === 'taxi' && !!p.neg === neg);
	const direct = g.find(({ goal }) => goal.t === 'fly' && goal.location === 'Ratchet');
	assert.ok(direct && has(direct, false), 'fly to Ratchet when known');
	const thera = g.find(({ goal }) => goal.t === 'fly' && goal.location === 'Theramore');
	assert.ok(thera && has(thera, true), 'Theramore otherwise');
});


// 0.4.0 audit (fold2 follow-up): Of Forgotten Memories (5781) is handed to Tirion on 06's first Eastern Plaguelands
// stop, and Of Lost Honor (5845, Of Love and Family after it) is only offered once it is. Its Taelan's Hammer drops
// from Mercutio Filthgorger at the Undercroft, which the folded 06 reaches only at its end: the hammer is taken on 04's
// Undercroft visit (the Torn Scroll), where Mercutio stands beside the scroll. 05's warnings for Mercutio's adds and
// the trolls on the way to Infiltrator Hameya stay on their steps. 0.4.3 fix round: the Plaguelands are one sweep (04):
// Tirion gives Of Forgotten Memories, the group fetches the hammer at the Undercroft with the adds warning and hands it in,
// then takes Of Lost Honor; the Torn Scroll and Hameya are left out (Zul'Mashar's trolls 57-59).
test('Alliance 50-60: Taelan\'s Hammer before Tirion\'s hand-in after the fold; Mercutio\'s and Hameya\'s warnings kept', { skip }, () => {
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const hammer = at(wpl, 'collect 5781.1', (g) => g.t === 'collect' && g.quest === 5781);
	assert.ok(at(wpl, 'accept 5781', is('accept', 5781)) < hammer, 'after Tirion gives the quest');
	const said = (st) => [st.note, ...(st.notes || []), JSON.stringify(st)].filter(Boolean).join(' ');
	assert.ok(said(wpl[hammer].step).includes('adds come with Mercutio'), 'with the adds warning');
	assert.ok(hammer < at(wpl, 'turnin 5781', is('turnin', 5781)) && at(wpl, 'turnin 5781', is('turnin', 5781)) < at(wpl, 'accept 5845', is('accept', 5845)), 'the hammer, Tirion: 5781 in, then Of Lost Honor');
	for (const name of ['04-western-plaguelands', '06-silithus']) assert.ok(!goals(`forever/alliance/50-60/${name}.guide`).some(({ goal }) => goal.quest === 6024), `${name}: Hameya left out`);
});


// 0.4.0 audit (lint): the Lakeshire way to Morgan's Vigil leads by its getfp alone; a goto 2 yards from the flight
// master on the same step only doubled the arrow's point.
test('Alliance 50-60/01: Morgan\'s Vigil flight path step without a second point', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const fp = bs.find(({ goal }) => goal.t === 'getfp' && /Morgan/.test(goal.location || ''));
	assert.ok(fp, 'the getfp step');
	assert.ok(!bs.some(({ goal, s }) => s === fp.s && goal.t === 'goto'), 'no goto beside it');
});


// Danger at the spot (#1575, 0.4.0 audit): the Broodling Essence point (81.0,28.0) has a Malfunctioning Reaver (56,
// rare) about 65 yd away and elite dragonspawn around the broodlings: the step warns, from its record.
test('Alliance 50-60/01: the Broodling Essence step warns of the Malfunctioning Reaver and the elite dragonspawn', { skip }, () => {
	const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const use = bs[at(bs, 'use 4726.1', (g) => g.t === 'use' && g.quest === 4726)];
	assert.match([use.step.note, ...(use.step.notes || []), JSON.stringify(use.step)].filter(Boolean).join(' '), /Malfunctioning Reaver \(level 56, rare\)/, 'the warning on the step');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.at && f.at.quest === 4726 && f.at.objective === 1 && /Malfunctioning Reaver/.test(f.tip || '')), 'and its record');
});


// Bennistrov's and Visur's report (#2207) + alliance-40-50 route rework: the Dunemaul 47.06 grind is gone (Thistleshrub
// Valley's quests already wait for 07-un-goro-crater), and the Dunemaul step keeps players on the safer south-end Ogres (45-46).
test("Bennistrov's and Visur's report (#2207): Dunemaul Compound has no 47.06 grind and points to the safer Ogres", { skip }, () => {
	const list = goals('forever/alliance/40-50/04-tanaris.guide');
	assert.ok(!list.some(({ goal }) => goal.t === 'level'), 'no written Dunemaul grind');
	const dune = list[at(list, 'collect 278186', (g) => g.t === 'collect' && g.quest === 97530)];
	assert.match(JSON.stringify(dune.step), /Ogres, 45-46/, 'the safer ogres');
});


// Route feel (0.4.0 audit) + alliance-40-50 route rework: Rut'theran's flight path is learned on the way up from the
// boat before Daryn and Erelas (now at the end of 03-feralas).
test("Feralas (Alliance 46): Rut'theran's flight path on the way up from the boat, then Daryn and Erelas (0.4.0 audit)", { skip }, () => {
	const list = goals('forever/alliance/40-50/03-feralas.guide');
	const fp = at(list, "getfp Rut'theran", (g) => g.t === 'getfp' && g.location === "Rut'theran Village");
	for (const [t, q] of [['turnin', 2939], ['accept', 3661]]) {
		const i = at(list, `${t} ${q}`, is(t, q));
		assert.ok(fp < i, `the flight path before ${t} ${q}`);
		assert.notEqual(list[fp].s, list[i].s, `the flight path in its own step, before the ${t} ${q} stop`);
	}
});


// 50-60 rework: Further Corruption (4906) and Flute of Xavaric (939) moved to 06-silithus at 59+ (Xavaric is 55);
// the step keeps the same order: kill Xavaric, loot the flute, take 939, then satyrs and Felbind.
test('Alliance 50-60/06: Xavaric killed when the route reaches him for the Flute of Xavaric', { skip }, () => {
	const fel = goals('forever/alliance/50-60/06-silithus.guide');
	const xav = at(fel, 'kill Xavaric', (g) => g.t === 'kill' && g.quest === 4906 && g.oi === 4);
	const flute = at(fel, 'collect 11668', (g) => g.t === 'collect' && g.item === 11668);
	assert.equal(fel[xav].s, fel[flute].s, 'the same step');
	assert.ok(xav < flute, 'killed before the flute is looted');
	for (const oi of [1, 2, 3]) assert.ok(xav < at(fel, `kill 4906.${oi}`, (g) => g.t === 'kill' && g.quest === 4906 && g.oi === oi), `before the other satyrs (4906.${oi})`);
	const felbind = at(fel, 'collect 939.1', (g) => g.t === 'collect' && g.quest === 939);
	for (const oi of [1, 2, 3]) assert.ok(at(fel, `kill 4906.${oi}`, (g) => g.t === 'kill' && g.quest === 4906 && g.oi === oi) < felbind, `the Felbind comes with the satyr kills, after 4906.${oi}`);
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.together;
	assert.ok(rf.some((r) => r.a[0] === 'task' && r.a[1] === 4906 && r.a[2] === 3 && r.b[0] === 'accept' && r.b[1] === 939), 'its record');
	const after = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.after;
	assert.ok(after.some((r) => r.a[0] === 'task' && r.a[1] === 4906 && r.b[0] === 'task' && r.b[1] === 939), 'and the Felbind\'s');
});


// 50-60 rework: Dalson's Tears cauldron (5219 -> 5220) is cleared on the first pass and handed in with the
// scourgestones on the next Chillwind stop; Farmer Dalson (56) and the cabinet (5058-5060) wait until the return pass
// past Dalson's Tears after Andorhal and Writhing Haunt at 54.8+.
test('Alliance 50-60/04: the Dalson\'s Tears cauldron on the first pass, Return to Chillwind Camp on the next camp stop', { skip }, () => {
	const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const p = (t, q) => at(wpl, `${t} ${q}`, is(t, q));
	assert.ok(p('turnin', 5219) < p('accept', 5220), 'cauldron cleared and Return to Chillwind Camp accepted');
	assert.ok(p('turnin', 5222) < p('turnin', 5060), 'Farmer Dalson (56) and cabinet done on the later pass after Writhing Haunt');
	const stones = wpl[p('turnin', 5402)].s;
	assert.ok(p('turnin', 5403) < p('turnin', 5220) && wpl[p('turnin', 5220)].s - stones <= 2, 'handed in with the scourgestones');
	const camp = compiled('forever/alliance/50-60/04-western-plaguelands.guide').steps.slice(stones - 1, wpl[p('turnin', 5220)].s);
	assert.ok(camp.every((st) => !st.goals.some((g) => ['fly', 'goto', 'hearth'].includes(g.t))), 'on the same camp stop: no travel in between');
	assert.equal(wpl[p('accept', 5222)].s, wpl[p('turnin', 5220)].s, 'Target: Writhing Haunt taken there');
	assert.ok(p('turnin', 5097) < p('turnin', 5220), 'the watchtowers on the camp stop before');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.together;
	assert.ok(rf.some((r) => r.a[0] === 'turnin' && r.a[1] === 5403 && r.b[0] === 'turnin' && r.b[1] === 5220), 'the hand-in record');
});


// chiboman (#2253, 0.3.7.2, Human Paladin 38): "Galen's Escape" pulls the Fallow Sanctuary's Lost One Riftseekers (37-38)
// and their pets onto Galen; too hard alone at 38, and the step gave no warning. Players' recordings: 20 people, 11 of 19
// finished on the first try, 8 failed the first escort at 36-39 and 5 of those finished on a retry. The step warns, says
// how to keep the attackers on the player, and that a failed escort is taken again at the cage.
test(`${ARATHI}: Galen's Escape warns of the Lost Ones the escort pulls onto Galen (#2253)`, { skip }, () => {
	const list = goals(ARATHI);
	const { step } = list[at(list, 'accept 1393', is('accept', 1393))];
	const tips = [].concat(step.note || []).join(' ');
	assert.match(tips, /Careful: on the walk out the camp's Lost One Riftseekers \(37-38\) and their pets/);
	assert.match(tips, /take it again at his cage/);
	assert.ok(JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.some((f) => f.id === '2253-galens-escape-careful'), 'a record the build keeps');
});


// #2327 (kevintm1011, Human Priest 36): Stranglethorn Vale (Alliance 30-40) ended on "The road to Nijel's Point", a
// goto at 33.7,72.8 in the Charred Vale, about 100 yards east of the road players walk (their positions run down x
// 31-31.5 at y 72-74 and through the pass at 30.0, 76-77.5, 21-26 people per half-unit cell). Past it at Nijel's
// Point, the guide sent the player back to it, and Desolace's first step then sent them back to Nijel's Point. The
// goto now stands in the pass, and like #2082's boat back to Auberdine the step drops once the player is in the next
// guide's zone. The same pattern, a guide's last step a lone goto into another zone with no such gate: Desolace's
// boat to Stormwind Harbor and Ashenvale's boat (Alliance 30-40; to Booty Bay since #2419).
test('#2327: a leveling guide that ends on the way into another zone drops that step once you are there', { skip }, () => {
	for (const [guide, zone] of [
		['forever/alliance/30-40/04-stranglethorn-vale.guide', 'Desolace'],
		['forever/alliance/30-40/02-desolace.guide', 'Stormwind City'],
		['forever/alliance/30-40/03-ashenvale.guide', 'Stranglethorn Vale'],
		['forever/alliance/03-loch-modan.guide', 'Darkshore'],
	]) {
		const steps = compiled(guide).steps;
		const last = steps[steps.length - 1];
		assert.ok(last.goals.every((g) => g.t === 'goto'), `${guide}: ends on a travel step (${last.title})`);
		assert.ok((last.when || []).some((p) => p.k === 'zone' && p.neg && p.name === zone), `${guide}: \`when !zone "${zone}"\` on ${last.title}`);
	}
	const steps = compiled('forever/alliance/30-40/04-stranglethorn-vale.guide').steps;
	const road = steps[steps.length - 1].goals[0];
	assert.equal(road.map, 1442, 'the road to Nijel\'s Point is in the Stonetalon Mountains');
	assert.ok(Math.hypot(road.x - 30.0, road.y - 76.5) < 0.05, `the pass players walk through, 30.0,76.5 (got ${road.x},${road.y})`);
});


// #2300 (Edet, Human Warlock 48): Searing Gorge (Alliance 40-50) sent the player alone to Zamael Lunthistle for Prayer
// to Elune, "the night elf stands alone west of Thorium Point"; he stands inside the Twilight camp at Firewatch Ridge
// among Twilight Fire Guards, Idolaters and Geomancers (level 48-49 elites in Forever's creature data) within 10 yards,
// with Highlord Mastrogonde (51, rare elite) beside him, and the player died there. Its second part (3378) is already a
// group quest of 4 for the same camp; the first part is one now: its three steps wait for the player's group answer,
// and the tip names the camp.
test('#2300: Searing Gorge (Alliance): Prayer to Elune waits for a group, among the Twilight camp\'s elites', { skip }, () => {
	const list = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const zamael = list.filter(({ goal }) => goal.quest === 3377);
	assert.deepEqual(zamael.map(({ goal }) => goal.t), ['accept', 'talk', 'turnin'], 'accept, talk and hand-in');
	for (const { step, goal } of zamael) {
		assert.ok((step.when || []).some((p) => p.k === 'group' && !p.neg && [p.q].flat().includes(3377)), `${goal.t} 3377 waits for \`when group 3377\``);
	}
	const talk = zamael.find(({ goal }) => goal.t === 'talk').goal;
	assert.equal(talk.group && talk.group.size, 4, 'the talk says a group of 4');
	const tip = [zamael[0].step.note, zamael[0].step.tip].flat().filter(Boolean).join(' ');
	assert.doesNotMatch(tip, /stands alone/, 'not "stands alone"');
	assert.match(tip, /Twilight camp/, 'the tip names the Twilight camp');
});


// Level tidy 0.4.0, Alliance 40-50 reports. PRDesrochers/Bennistrov (#1917): leaving Theramore without the Soothing
// Spices left Jarl's hand-in with no way to get them; the Swamplight Manor step buys them from Helenia Olden before
// the hand-in. Fyurie (#2448): the Tanaris guide ended with a ride to Rhapsody's camp for players without Rhapsody's
// Kalimdor Kocktail, then a trip to the Violet Tragan pool; the ride is only for players carrying 1452. Fyurie
// (#2396): the Sandsorrow pool step says to tap the pool and warns of the Scarabs that come out.
test('Alliance 40-50 reports: Jarl\'s spices bought before the hand-in (#1917), no empty Rhapsody ride (#2448), the pool\'s Scarabs (#2396)', { skip }, () => {
	const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const hand = at(stv, 'turnin 1218', is('turnin', 1218));
	const buy = stv.findIndex(({ goal, s }) => goal.t === 'buy' && goal.item === 3713 && s === stv[hand].s);
	assert.ok(buy >= 0 && stv[buy].s === stv[hand].s && buy < hand, 'the spices are bought on the Swamplight Manor step, before the hand-in');
	const tan = goals('forever/alliance/40-50/04-tanaris.guide');
	assert.ok(!tan.some(({ goal }) => goal.t === 'goto' && /Rhapsody/.test(goal.text || goal.label || JSON.stringify(goal))), 'no Rhapsody ride in Tanaris after removing 1452');
	assert.ok(!tan.some(({ goal }) => goal.t === 'collect' && goal.quest === 2641), 'no trip to the pool at the end of Tanaris');
	const pool = tan[at(tan, 'the Sandsorrow pool', (g) => g.quest === 992 && g.t === 'use')];
	const tip = [pool.step.note, pool.step.tip].flat().filter(Boolean).join(' ');
	assert.match(tip, /tap it/, 'says to tap the pool');
	assert.match(tip, /Scarabs/, 'warns of the Scarabs');
});


// Fyurie (#2490, #2491): Chasing A-Me 01 and Alien Ecology were on the Alliance's first Un'Goro visit at about 50, among
// mobs up to 53. Both are taken on the second Un'Goro visit (the Tanaris and Winterspring guide's since the 0.4.3 fix
// round, at about 53-54).
test('#2490, #2491: Alliance: A-Me 01 and Alien Ecology wait for the later Un\'Goro visit', { skip }, () => {
	const first = goals(UN_GORO_ALLIANCE);
	for (const q of [4243, 3883]) assert.ok(!first.some(({ goal }) => is('accept', q)(goal)), `no accept ${q} on the first visit`);
	const wpl = goals('forever/alliance/50-60/03-winterspring.guide');
	for (const q of [4243, 3883]) assert.ok(at(wpl, `accept ${q}`, is('accept', q)) < at(wpl, `turnin ${q}`, is('turnin', q)), `${q} taken and handed in on the later visit`);
});


// Fyurie (#1544): My Little Friends' critters are caught with the Entomology Starter Kit, not killed: each is a collect
// of its specimen, shown only with the quest in the log.
// (#3545 since: each specimen is caught with the kit's Bug Catching Net, a `use` on its objective, not a collect.)
test('#1544: Alliance: My Little Friends\' specimens are caught with the net, shown with the quest in the log', { skip }, () => {
	for (const [guide, oi] of [[ARATHI, 2], ['forever/alliance/40-50/01-stranglethorn-vale.guide', 1]]) {
		const list = goals(guide);
		const { step } = list[at(list, `${guide}: use 93176.${oi}`, (g) => g.t === 'use' && g.quest === 93176 && g.oi === oi)];
		assert.ok((step.when || []).some((p) => p.k === 'onquest' && !p.neg && [p.q].flat().includes(93176)), `${guide}: when onquest 93176`);
		assert.ok(!step.goals.some((g) => g.t === 'kill'), `${guide}: no kill on the specimen step`);
	}
});


// #2563 (Kiber_Mazai, 0.4.0): Harlo Barnaby stops offering Fall of Dun Modr (472) once A Grim Task (304) is handed
// in, and no prerequisite, exclusive group or breadcrumb in the quest data says so. The accept shared the Menethil
// Harbor step, which then waited on a quest nobody could take. It is a step of its own, shown only while A Grim Task
// is not handed in; every other Menethil goal stays where it was, ungated. The Dun Modr hand-in (30-40/01) needs no
// gate: a hand-in of a quest never taken does not apply.
test('#2563: Wetlands (Alliance): Fall of Dun Modr is taken on its own step, only while A Grim Task is not handed in', { skip }, () => {
	const wet = goals('forever/alliance/06-wetlands.guide');
	const grim = (step) => (step.when || []).some((p) => p.k === 'turnedin' && p.neg && [p.q].flat().includes(304));
	const harlo = wet[at(wet, 'accept 472', is('accept', 472))];
	assert.ok(grim(harlo.step), 'accept 472 only while 304 is not handed in');
	assert.deepEqual(wet.filter(({ s }) => s === harlo.s).map(({ goal }) => `${goal.t} ${goal.quest}`), ['accept 472'], 'Harlo\'s step holds Fall of Dun Modr alone');
	// Fix pass (2026-11-20): The Third Fleet (288) is a `when !turnedin 288` step of its own before the Menethil Harbor
	// step (06-ashenvale does it); the Menethil step is the one with Fitzsimmons' next quest (289).
	const menethil = wet[at(wet, 'accept 289', is('accept', 289))];
	assert.equal(menethil.s + 1, harlo.s, 'right after the Menethil Harbor step');
	for (const q of [289, 464, 98221, 281, 471, 98208]) {
		const e = wet[at(wet, `accept ${q}`, is('accept', q))];
		assert.equal(e.s, menethil.s, `accept ${q} stays on the Menethil Harbor step`);
		assert.ok(!grim(e.step), `accept ${q} is not gated on A Grim Task`);
	}
	const hills = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	assert.ok(at(hills, 'turnin 472', is('turnin', 472)) >= 0, 'Longbraid still takes it on the Dun Modr stop');
});


// #2604 (Amerigo, 0.4.0, Alliance Stranglethorn 40-50): the Skullsplitter Tusks goal's third spot sent a player north
// to Zul'Kunda, where only two named trolls drop them. Every Skullsplitter troll drops tusks, and their camp is the
// ruins of Zul'Mamwe (42-49,30-42); the goal points there, as the Horde one does, so Zul'Kunda is only an alternative.
test('#2604: Stranglethorn (Alliance): Skullsplitter Tusks are looked for in the trolls\' camp at Zul\'Mamwe', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const { goal } = list[at(list, 'collect 1524', (g) => g.t === 'collect' && g.quest === 209)];
	assert.equal(goal.map, 1434);
	assert.ok(goal.x >= 42 && goal.x <= 49 && goal.y >= 30 && goal.y <= 42, `the trolls' camp: ${goal.x},${goal.y}`);
	for (const s of goal.spots || []) assert.ok(s.alt || s.x > 35, `no spot the arrow picks far from the ruins: ${s.x},${s.y}`);
});


// #2711 (Soggy, 0.4.0.1, Alliance Hinterlands & Blasted Lands): Facing Negolash only said to kill him. Negolash
// comes only when Enticing Negolash (619) is handed in at the Ruined Lifeboat with 10 Barbecued Buzzard Wings and
// 5 Junglevine Wine; the step before the kill now gets both and hands them in there.
test('#2711: The Hinterlands (Alliance): Facing Negolash brings his food to the lifeboat before the kill', { skip }, () => {
	const list = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const wine = at(list, 'buy 4595', (g) => g.t === 'buy' && g.item === 4595 && g.count === 5);
	const wings = at(list, 'auction 4457', (g) => g.t === 'auction' && g.item === 4457 && g.count === 10);
	const bait = at(list, 'turnin 619 direct', (g) => is('turnin', 619)(g) && g.direct);
	const kill = at(list, 'collect 3935', (g) => g.t === 'collect' && g.item === 3935);
	assert.ok(wine < bait && wings < bait && bait < kill, 'the food first, then the lifeboat, then Negolash');
	assert.equal(list[bait].goal.object, 2289, 'handed in at the Ruined Lifeboat');
	for (const i of [wine, wings, bait]) assert.ok(list[i].step.when, 'only for a group taking Facing Negolash');
});


// #2694 (Xaden Ryan, 0.4.0.1, Alliance Stranglethorn 40-50): the Kurzen Supply Crate is deep in the cave of
// Kurzen's Compound; the goal had no height (the crate has none in the spawn data), so the walk ended on the hill
// above it. The goal points at the crate with the cave floor's height (data/goal-heights.json).
test('#2694: Stranglethorn (Alliance): the Cook in the Cage\'s supply crate is reached through the cave', { skip }, () => {
	const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const { goal } = list[at(list, 'collect 216617', (g) => g.t === 'collect' && g.item === 216617)];
	assert.ok(Math.hypot(goal.x - 49.6, goal.y - 7.7) < 0.2, `at the crate: ${goal.x},${goal.y}`);
	assert.ok(goal.z != null && goal.z < 40, `the cave's floor, not the hill above (about 96): ${goal.z}`);
});


// #2419 (Onrevax, 0.3.7.2, Alliance Stranglethorn 30-40): from Nesingwary's camp the guide walked the length of the
// jungle to Booty Bay for its quests and flight point, flew to Sentinel Hill and walked back in to do them in the
// north. 30-40/03 ends in Theramore: it goes on to Ratchet, and the Stranglethorn guide starts at Booty Bay off the
// boat, takes its quests and the inn bind, walks north once, and hearths back.
test('#2419: Stranglethorn (Alliance): the first loop starts at Booty Bay, never walks down the jungle and back', { skip }, () => {
	const ashenvale = goals('forever/alliance/30-40/03-ashenvale.guide');
	const last = ashenvale.at(-1);
	assert.ok(ashenvale.some(({ goal }) => goal.t === 'getfp' && goal.node === 80), 'Ratchet\'s flight point on the way');
	assert.equal(last.goal.t, 'goto');
	assert.ok(last.goal.map === 1413 && Math.abs(last.goal.x - 63.4) < 1 && Math.abs(last.goal.y - 38.5) < 1, `the guide ends at Ratchet's dock: ${last.goal.map} ${last.goal.x},${last.goal.y}`);
	const list = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	const bind = at(list, 'the Booty Bay bind', (g) => g.t === 'sethome');
	assert.ok(bind < at(list, 'accept 583', is('accept', 583)), 'Booty Bay first');
	for (const q of [575, 605, 198, 201, 578]) assert.ok(at(list, `accept ${q}`, is('accept', q)) < at(list, 'accept 583', is('accept', 583)), `${q} from Booty Bay first`);
	const nodes = list.filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.node);
	assert.ok(!nodes.includes(4) && !nodes.includes(12), `no flight to Sentinel Hill or Darkshire: ${nodes}`);
	assert.equal(list.filter(({ goal }) => goal.t === 'getfp' || goal.t === 'sethome').length, 2, 'one Booty Bay stop with the bind');
	// What Booty Bay sends north is done on the first visits there, not on a trip back.
	assert.ok(at(list, 'complete 201', is('complete', 201)) < at(list, 'accept 185', is('accept', 185)), 'Investigate the Camp on the first Nesingwary stop');
	assert.ok(at(list, 'turnin 198', is('turnin', 198)) < at(list, 'Kurzen kills', (g) => g.t === 'kill' && g.quest === 203), 'Thorsen\'s supplies on the first Rebel Camp stop');
});


// #4479 (a Discord report, Alliance Stranglethorn 32-45: "in Booty Bay I had to make the full trip like 3 times"): the
// second loop (30-40/04b) ends with the walk from the north of the jungle down to Booty Bay, about 8 minutes on foot,
// and 30-40/02-desolace between the loops bound the hearthstone at Nijel's Point, whose own walks back take 3 minutes or
// less. Players' recordings: 10 people walked that last leg, 9 of them bound at Nijel's Point with the stone ready. Booty
// Bay's bind from the first loop now stands through Desolace, and the step says to hearth back.
test('#4479: Stranglethorn (Alliance): the first loop\'s Booty Bay bind brings the second loop back from the north', { skip }, () => {
	const first = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	assert.deepEqual(first.filter(({ goal }) => goal.t === 'sethome').map(({ goal }) => goal.location), ['Booty Bay'], 'the first loop binds Booty Bay');
	assert.equal(compiled('forever/alliance/30-40/04-stranglethorn-vale.guide').next, 'forever/alliance/30-40/02-desolace');
	const desolace = goals('forever/alliance/30-40/02-desolace.guide');
	assert.deepEqual(desolace.filter(({ goal }) => goal.t === 'sethome').map(({ goal }) => goal.location), [], 'Desolace leaves the hearthstone in Booty Bay');
	assert.equal(compiled('forever/alliance/30-40/02-desolace.guide').next, 'forever/alliance/30-40/04b-stranglethorn-vale');
	const second = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
	const handIn = at(second, 'turnin 577 (Drizzlik)', is('turnin', 577));
	assert.ok(!second.slice(0, handIn).some(({ goal }) => goal.t === 'sethome'), 'no bind before the Booty Bay hand-ins');
	const crocs = second[at(second, 'the Snapjaw Crocolisk skins', (g) => g.t === 'collect' && g.quest === 577)];
	assert.match(crocs.step.note || '', /hearth back to Booty Bay/, 'the last northern step says to hearth back');
});


// #2587 (swork1, 0.4.0, Alliance Wetlands): the Dun Modr stop offered Spark of Freedom to a group but not Motley's The
// Dark Iron War or Ashlan's Bring Back a Bang, group quests among the same elite Dark Irons. They are asked the same way:
// only a player who chooses the group way gets them, the solo route never does.
test('#2587: Wetlands (Alliance): The Dark Iron War and Bring Back a Bang are group choices on the Dun Modr stop', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const group = (q) => ({ step }) => (step.when || []).some((p) => p.k === 'group' && p.q === q && !p.neg);
	for (const q of [303, 88756]) {
		const work = list.filter(({ goal }) => goal.quest === q && goal.t !== 'turnin');
		assert.ok(work.length >= 2, `${q}: accept and work in the guide`);
		for (const e of work) assert.ok(group(q)(e), `${q}: every accept and objective in a \`when group ${q}\` step (${e.goal.t})`);
		const handIn = list[at(list, `turnin ${q}`, is('turnin', q))];
		assert.ok((handIn.step.when || []).some((p) => p.k === 'complete'), `${q}: handed in by whoever completed it`);
	}
	const camp = list[at(list, 'turnin 472', is('turnin', 472))].s;
	const span = at(list, 'turnin 631', is('turnin', 631));
	for (const q of [303, 88756]) {
		const { goal, s } = list[at(list, `accept ${q}`, is('accept', q))];
		assert.ok(s > camp && goal.npc, `${q}: taken from its giver in the camp after the Dun Modr stop`);
		assert.ok(at(list, `accept ${q}`, is('accept', q)) < span, `${q}: before the Thandol Span`);
	}
	assert.ok(at(list, 'collect the explosives', (g) => g.t === 'collect' && g.quest === 88756) < span, 'Direforge Hill before the Thandol Span');
});


// #3871 (Merkanex, 0.4.2, Alliance Wetlands): Motley's The Dark Iron War and Ashlan's Bring Back a Bang were asked after
// Spark of Freedom's escort and the Heart of Modr, so the Dark Irons a group killed in the ruins on the escort counted for
// nothing. Both givers stand beside Rhag: their accepts come right after the camp, before the escort and Modr.
test('#3871: Wetlands (Alliance): The Dark Iron War and Bring Back a Bang are taken before the Dun Modr escort', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const camp = list[at(list, 'turnin 472', is('turnin', 472))].s;
	const escort = at(list, 'accept 87491', is('accept', 87491));
	const modr = at(list, 'collect the Heart of Modr', (g) => g.t === 'collect' && g.item === 280396);
	const kills = at(list, 'the first Dark Iron kill', (g) => g.t === 'kill' && g.quest === 303);
	for (const q of [303, 88756]) {
		const i = at(list, `accept ${q}`, is('accept', q));
		assert.ok(list[i].s <= camp + 2, `${q}: taken on arrival at the camp`);
		assert.ok(i < escort, `${q}: taken before the escort`);
		assert.ok(i < modr, `${q}: taken before the Heart of Modr`);
		assert.ok(i < kills, `${q}: taken before the Dark Iron kills`);
	}
});


// #2822 (swork1, 0.4.0.1, Alliance Wetlands): Howin Kindfeather's Death to the Dragonmaw was never in the guide. Its 16
// Dragonmaw (29-30) are all elite (players' recordings), so it is asked at Howin as a group quest after Razormaw Needling
// and Trying Times, the way the Dun Modr stop asks its group quests; the solo route never gets it. Stopping the Cycle
// (a level 34 elite) and Word to Ironforge after it stay out.
test('#2822: Wetlands (Alliance): Death to the Dragonmaw is a group choice at Howin', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const group = ({ step }) => (step.when || []).some((p) => p.k === 'group' && p.q === 98291 && !p.neg);
	const work = list.filter(({ goal }) => goal.quest === 98291);
	assert.deepEqual(work.map(({ goal }) => goal.t), ['accept', 'kill', 'kill', 'kill', 'turnin'], 'accept, the three kills, hand-in');
	for (const e of work) assert.ok(group(e), `every goal in a \`when group 98291\` step (${e.goal.t})`);
	const accept = at(list, 'accept 98291', is('accept', 98291));
	assert.equal(list[accept].goal.npc, 270637, 'from Howin Kindfeather');
	assert.ok(at(list, 'turnin 98245', is('turnin', 98245)) < accept && at(list, 'turnin 98246', is('turnin', 98246)) < accept, 'after both of his quests it needs');
	assert.ok(at(list, 'turnin 98291', is('turnin', 98291)) < at(list, 'accept 1132', is('accept', 1132)), 'handed in before the walk west to Menethil');
	assert.ok(!list.some(({ goal }) => goal.quest === 98297 || goal.quest === 98300), 'Stopping the Cycle and Word to Ironforge stay out');
});


// #2684 (Gilfy, 0.4.0.1, Alliance Hinterlands): Repurposed Totems' step said only to kill the Vilebranch Soothsayers,
// but Vilebranch Totems also lie on the ground among them (players' recordings: 30 totems from the ground object for 4
// people, 12 from the Soothsayers for 5). The step's tip says so.
test('#2684: Hinterlands (Alliance): Repurposed Totems says the totems also lie on the ground', { skip }, () => {
	const list = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const { step } = list[at(list, 'collect 279225', (g) => g.t === 'collect' && g.quest === 86616)];
	assert.match(step.note || '', /Totems lie on the ground/, step.note);
});


// #2801 (Gindry, 0.4.0.1, Alliance Desolace): Karnitol's Satchel drops from the Slitherblade Tidehunters and Sea
// Witches (recordings: every recorded loot came with one of their kills), not from the sea floor the tip named,
// and 11 of 28 people who took The Karnitol Shipwreck gave it up. The tip says where it drops, and the satchel and
// its hand-in never hold the route.
test('#2801: Desolace (Alliance): Karnitol\'s Satchel drops from the naga and never holds the route', { skip }, () => {
	const list = goals('forever/alliance/30-40/06b-desolace.guide');
	const satchel = list[at(list, 'collect 6245', (g) => g.t === 'collect' && g.quest === 1456)];
	assert.equal(satchel.goal.optional, true, 'the satchel is optional');
	assert.equal(list[at(list, 'turnin 1456', is('turnin', 1456))].goal.optional, true, 'so is its hand-in');
	const tip = [satchel.step.note, satchel.step.tip].flat().filter(Boolean).join(' ');
	assert.match(tip, /Tidehunters and Sea Witches/);
	assert.doesNotMatch(tip, /sea floor/);
});


// #3001 (Edet, 0.4.1): the second Counting Out Time (4973) is repeatable, and the game never flags a repeatable quest as
// completed, so after a relog the guide went back to it. The repeat is out of the route; the first one (4972) stays.
test('forever/alliance/50-60/04-western-plaguelands.guide: no repeatable Counting Out Time (#3001)', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	assert.ok(!list.some(({ goal }) => goal.quest === 4973), 'no goal on quest 4973');
	at(list, 'turnin 4972', is('turnin', 4972));
});


// #3205 (Stompsville, 0.4.1.1): from Terrordale, the walk to Tirion Fordring goes through the Terrorweb Tunnel, packed
// with crypt fiends of 53-58. Tirion's step right after Terrordale warns about it.
test('Tirion\'s step after Terrordale warns of the Terrorweb Tunnel (#3205)', { skip }, () => {
	const list = goals('forever/alliance/50-60/04-western-plaguelands.guide');
	const { step } = list[at(list, 'turnin 5543', is('turnin', 5543))];
	assert.match(step.note || '', /Terrorweb Tunnel/);
});


// #3067 (Shizo, 0.4.1.1): Pearl Diving's hand-in in the Valley of Fangs showed whether or not the Blue Pearl, from the
// guide before, was in the bags. Its step shows only once the quest is complete.
test('forever/alliance/40-50/02-badlands.guide: Pearl Diving is handed in only when complete (#3067)', { skip }, () => {
	const step = compiled('forever/alliance/40-50/02-badlands.guide').steps.find((s) => s.goals.some((g) => g.t === 'turnin' && g.quest === 705));
	assert.ok(step && whenQuestOf(step, ['complete'], 705), 'turnin 705 sits in a step with `when complete 705`');
});


// #3235 (Soggy, 0.4.1.1): the Snapshot of Gammerita comes from using the Super Snapper FX on her, not from her corpse;
// the step had a collect from her for a group of 2. Only the camera's use goal is left, and the tip says she need not die.
test('forever/alliance/50-60/01-burning-steppes.guide: Gammerita is photographed, not killed (#3235)', { skip }, () => {
	const list = goals('forever/alliance/50-60/01-burning-steppes.guide');
	assert.ok(!list.some(({ goal }) => goal.t === 'collect' && goal.item === 9330), 'no collect of the snapshot');
	const { step } = list[at(list, 'use 9328', (g) => g.t === 'use' && g.item === 9328 && g.quest === 2944)];
	assert.match(step.note || '', /need not die/);
});


// #2915 (Soggy, 0.4.1): a group that did the first Prayer to Elune got no step for its follow-up (3378, 5,900 XP), and
// the guide then suggested dropping it. The follow-up is taken from Zamael under the same group choice, its page comes from
// the camp's Twilight elites on the same run, and Astarii Starseeker takes it on the Felwood guide's Darnassus stop.
test('Alliance: Prayer to Elune\'s second part is taken under the group choice and handed in on a later guide (#2915)', { skip }, () => {
	const sg = goals('forever/alliance/40-50/06-searing-gorge.guide');
	const first = sg[at(sg, 'turnin 3377', is('turnin', 3377))];
	const take = sg[at(sg, 'accept 3378', is('accept', 3378))];
	assert.ok(take.s >= first.s && (take.step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(3377)), 'accepted after 3377 under the same group choice');
	const page = sg[at(sg, 'the Prayer to Elune page', (g) => g.t === 'collect' && g.item === 10458 && g.quest === 3378)];
	assert.ok(page.s > take.s && (page.step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(3377)), 'the page on the same group run');
	const fw = goals('forever/alliance/50-60/02-felwood.guide');
	const hand = fw[at(fw, 'turnin 3378', is('turnin', 3378))];
	assert.equal(hand.goal.npc, 4090, 'Astarii Starseeker takes it');
	assert.ok(whenQuestOf(hand.step, ['complete'], 3378), 'only once the page is in the bags');
});


// #3576 (Peanut): Kum'isha's step (3501) waited for an Imperfect Draenethyst Fragment, a random drop level 60 players
// farm (recordings: 20 people, 16 accepts, 9 abandons). It shows only with a fragment, as her Sphere step does.
test('forever/alliance/50-60/01-burning-steppes.guide: Kum\'isha\'s fragment step only with a fragment (#3576)', { skip }, () => {
	const { steps } = compiled('forever/alliance/50-60/01-burning-steppes.guide');
	const kum = steps.find((st) => st.goals.some(is('accept', 3501)));
	assert.ok((kum.when || []).some((p) => p.k === 'has' && !p.neg && p.item === 10593), 'when has 10593');
});


// #3337 (Dahai.Li): the Burning Steppes guide flew to Aerie Peak and Gammerita for The Super Snapper FX whenever the
// group answer was "do it", quest in the log or not. Those steps need the quest too; without it the guide flies
// from Ironforge straight to Southshore. The Horn of the Beast's flight back from Thelsamar needs its next part.
test('forever/alliance/50-60/01-burning-steppes.guide: the Hinterlands trip only with The Super Snapper FX in the log (#3337)', { skip }, () => {
	const { steps } = compiled('forever/alliance/50-60/01-burning-steppes.guide');
	const flies = (st, where) => st.goals.some((g) => g.t === 'fly' && String(g.name || g.to || g.label || '').includes(where)) || st.title === `Fly to ${where}`;
	const has = (st, k, q, neg = false) => (st.when || []).some((p) => p.k === k && !!p.neg === neg && [].concat(p.q).includes(q));
	const hinterlands = steps.filter((st) => has(st, 'group', 2944) && (flies(st, 'Aerie Peak') || st.goals.some(is('use', 2944)) || st.goals.some((g) => g.t === 'use' && g.item === 9328)));
	assert.ok(hinterlands.length >= 2, 'the Aerie Peak flight and Gammerita');
	for (const st of hinterlands) assert.ok(has(st, 'onquest', 2944), `"${st.title}": when onquest 2944`);
	const back = steps.filter((st) => st.title === 'Fly to Nethergarde Keep' && has(st, 'group', 2944));
	assert.ok(back.some((st) => has(st, 'onquest', 2944, true)), 'a straight flight to Nethergarde Keep for a "do it" answer without the quest');
	const thelsamar = steps.find((st) => st.title === 'Fly to Ironforge' && has(st, 'group', 3181));
	assert.ok(has(thelsamar, 'onquest', 3182), 'the flight back from Thelsamar only after Pebblebitty');
});


// #3545 (Rockout): My Little Friends' specimens are caught with the kit's Bug Catching Net, not killed for; the
// goal lines said "Kill". Each is a `use` of the net now, counted by its objective.
test('My Little Friends: each specimen is a use of the Bug Catching Net (#3545)', { skip }, () => {
	for (const [file, oi] of [['forever/alliance/30-40/05-arathi-highlands.guide', 2], ['forever/alliance/30-40/06b-desolace.guide', 3], ['forever/alliance/40-50/01-stranglethorn-vale.guide', 1]]) {
		const list = goals(file);
		assert.ok(!list.some(({ goal }) => goal.t === 'collect' && [213566, 213567, 213568].includes(goal.item)), `${file}: no specimen collect`);
		const { goal } = list[at(list, `93176.${oi}`, (g) => g.t === 'use' && g.quest === 93176 && g.oi === oi)];
		assert.equal(goal.item, 213562, `${file}: the Bug Catching Net`);
	}
});


// #3546 (Gindry): Oasis (97540) is offered by Tooga only after her escort, Tooga's Quest (1560), is handed in; While
// you're here offered it before, from data with no prerequisite (the data side adds `pre: [1560]`). The guide takes
// it right after 1560's hand-in at Torta, and must keep that order.
test('forever/alliance/40-50/04-tanaris.guide: Oasis only after Tooga\'s Quest is handed in (#3546)', { skip }, () => {
	const list = goals('forever/alliance/40-50/04-tanaris.guide');
	assert.ok(at(list, 'turnin 1560', is('turnin', 1560)) < at(list, 'accept 97540', is('accept', 97540)));
});


// --- 0.4.3 afternoon reports (2026-11-23) --------------------------------------------------------------------------

// #3804 (holyjezus): Carnage comes out only when the Malignant Rotclaw Flesh is used at his lair (players' recordings:
// the flesh's cast 13 times, all at Wetlands 70,29; 33 of 39 people with both items had the flesh first). The guide
// listed his head first and the flesh only for players who held the head.
test('#3804 Carnage: the Rotclaws\' flesh first, used at his lair to call him out, then his head', { skip }, () => {
	const list = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
	const flesh = at(list, 'collect 280331 (Malignant Rotclaw Flesh)', (g) => g.t === 'collect' && g.item === 280331);
	const use = at(list, 'use 280331 (the flesh at the lair)', (g) => g.t === 'use' && g.item === 280331);
	const head = at(list, 'collect 280330 (Carnage\'s Head)', (g) => g.t === 'collect' && g.item === 280330);
	assert.ok(flesh < use && use < head, `flesh ${flesh}, use ${use}, head ${head}`);
	const lair = list[use].goal;
	assert.equal(lair.map, 1437);
	assert.ok(Math.hypot(lair.x - 70, lair.y - 29) < 1.5, `the flesh is used at Carnage's lair (${lair.x},${lair.y})`);
	assert.ok(whenOn(list[use].step, 'group', 98283), 'Carnage (elite) for players who chose to do him');
	for (const { step } of list) assert.ok(!(step.when || []).some((p) => p.k === 'has' && p.item === 280330), `no step waits for the head (${step.title})`);
	const turnin = list[at(list, 'turnin 98283', is('turnin', 98283))].step;
	assert.ok(whenOn(turnin, 'complete', 98283), 'handed in when complete');
	assert.ok(whenOn(turnin, 'group', 98283), 'handed in by the players who chose to do him: a solo route never holds his head');
});


// #3843 (nick, 0.4.2.2): the Alliance tiger step's tip sent players south and west of Nesingwary's camp; about half
// the Stranglethorn Tigers are east of it, where the step's arrow leads.
test('#3843: Stranglethorn Vale (Alliance 30-40): the tiger tip names the eastern group the arrow leads to', { skip }, () => {
	const list = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
	const tigers = list[at(list, 'kill 682', (x) => x.t === 'kill' && x.quest === 186)];
	assert.match(tigers.step.note || '', /east of it/);
	assert.ok(tigers.goal.x > 36, `the arrow takes the eastern group: ${tigers.goal.x}`);
});


// #3567 (Winnersville, 0.4.2.1): a Night Elf who had learned riding was sent on the boat from Stormwind to Auberdine
// although the riding trip after it held nothing for them (its steps were skipped), and straight back. The boat is
// for a Night Elf who still has riding to learn, as the rest of the trip.
test('#3567: Stranglethorn Vale (Alliance 40-50): the boat to Auberdine is only for a Night Elf without riding', { skip }, () => {
	const g = compiled('forever/alliance/40-50/01-stranglethorn-vale.guide');
	const boat = g.steps.find((s) => s.title === 'Boat to Auberdine');
	assert.ok(boat, 'the boat step');
	assert.ok((boat.when || []).some((p) => p.k === 'skill' && p.neg), `only without riding: ${JSON.stringify(boat.when)}`);
});


// #3681 (MattMaximo): Witherbark Village sent players to farm tusks and pouches round the huts first and only then
// into the far end for the Shadow Hunter Knife, though the far end is where the tusk droppers are packed (all 16
// Shadow Hunters at 66-70,79-82 with most Headhunters and Zalas Witherbark) and most Witch Doctors stand among the
// huts. The knife and the tusks at the far end come first, the pouches among the huts on the way back out; the walk
// from Drywhisker Gorge to Quae is the same length either way (about 2,060 yd between the step's points).
test('#3681: Arathi Highlands (Alliance 30-40): Witherbark Village farms the far end first, the huts on the way out', { skip }, () => {
	const list = goals('forever/alliance/30-40/05-arathi-highlands.guide');
	const knife = at(list, 'collect 5040', (x) => x.t === 'collect' && x.item === 5040);
	const tusk = at(list, 'collect 4503', (x) => x.t === 'collect' && x.item === 4503);
	const pouch = at(list, 'collect 4522', (x) => x.t === 'collect' && x.item === 4522);
	assert.ok(knife < tusk && tusk < pouch, 'knife, tusks, then pouches');
	assert.ok(list[tusk].goal.y >= 78, `the tusks at the far end: ${list[tusk].goal.x},${list[tusk].goal.y}`);
	assert.ok(list[pouch].goal.y < 75, `the pouches among the huts: ${list[pouch].goal.x},${list[pouch].goal.y}`);
});


// #4231 (Pokey, 0.4.3): A Little Slime Goes a Long Way's jars are filled by using the empty jar on an ooze's remains.
// Jadefire Glen's step said so for the Cursed Oozes; Jaedenar's, where the Tainted Oozes are, only listed the jar
// (guide-fixes 4231-tainted-ooze-jar-use). Both ooze steps say how to fill their jar: since the tip-only actions sweep,
// with the empty jar's use as a row of its own before the filled jar.
test("forever/alliance/50-60/02-felwood.guide: Pokey's report: both ooze steps say to use the empty jar on the remains (#4231)", { skip }, () => {
	const list = goals('forever/alliance/50-60/02-felwood.guide');
	for (const [oi, empty] of [[1, 11914], [2, 11948]]) {
		const at4512 = at(list, `collect 4512.${oi}`, (g) => g.t === 'collect' && g.quest === 4512 && g.oi === oi);
		const use = list.findIndex(({ goal }) => goal.t === 'use' && goal.item === empty);
		assert.ok(use >= 0 && use < at4512 && list[use].step === list[at4512].step, `the jar of objective ${oi}: its step uses the empty jar (${empty}) first`);
	}
});


// #4253 (nepyanbin, zhCN): the note on Eridan's next task named the quest Ancient Spirit (4261), but the compiler took
// the words for the same-named creature, so other languages showed the creature's name there. The note writes the
// quest's token itself.
test("forever/alliance/50-60/06-silithus.guide: nepyanbin's report: Eridan's note names the quest Ancient Spirit (#4253)", { skip }, () => {
	const list = goals('forever/alliance/50-60/06-silithus.guide');
	const note = list.find(({ goal }) => goal.t === 'note' && /next task, .*Kayneth|next task, .*\{npc:3848\}/.test(goal.text || ''));
	assert.ok(note, "the note on Eridan's next task is in the guide");
	assert.match(note.goal.text, /next task, \{quest:4261\},/, note.goal.text);
});


// #4928 (mzry, Discord) + alliance-40-50 route rework: Witherbark Cages (2988) now runs in 05-the-hinterlands
// and opens The Altar of Zul (2989) right at Aerie Peak before the single Altar of Zul step, which runs before
// turnin 2989 and accept 2990 so every player visits the altar before the hand-in.
test('The Hinterlands (#4928): The Altar of Zul taken at Aerie Peak gets the altar before its hand-in', { skip }, () => {
	const list = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	const acc = at(list, 'accept 2989', is('accept', 2989));
	const altar = at(list, 'complete 2989', is('complete', 2989));
	const hand = at(list, 'turnin 2989', is('turnin', 2989));
	assert.ok(acc < altar && altar < hand, 'accept 2989 -> complete 2989 -> turnin 2989 run in order');
	assert.ok(holdsQuest(list[altar].step, 2989), 'the altar step is gated on carrying 2989');
	const hands = list.filter(({ s }) => s === list[hand].s);
	assert.ok(hands.some(({ goal }) => goal.t === 'accept' && goal.quest === 2990), 'Thadius Grimshade (2990) follows turnin 2989');
});


// #4436 (Feeshy, 0.4.3.1): Pilot Xiggs at Ravencrest Monument lands for Arcane Runes (3449) only when signalled with
// the Standard Issue Flare Gun, which Signal for Pickup (3451) hands out in Ironforge. The hand-in step waits for that
// quest (guide-fixes 4436-ravencrest-monument-flare-gun-gate), not for the gun in the bags: firing it on the island
// must not drop the step.
test("forever/alliance/50-60/01-burning-steppes.guide: Feeshy's report: Ravencrest Monument waits for Signal for Pickup (#4436)", { skip }, () => {
	const list = goals('forever/alliance/50-60/01-burning-steppes.guide');
	const { step } = list[at(list, 'turnin 3449 (Arcane Runes)', is('turnin', 3449))];
	const gate = step.when || [];
	assert.ok(gate.some((p) => p.k === 'turnedin' && !p.neg && [].concat(p.q).includes(3451)), 'the hand-in waits for Signal for Pickup');
	assert.ok(!gate.some((p) => p.k === 'has'), 'not for the flare gun in the bags');
});


describe('alliance-1-40 rework', () => {
	test('starter and 10-20 danger fixes: safer pins in Dun Morogh, Westfall, Darkshore, Loch Modan and smoother Teldrassil order', { skip }, () => {
		for (const file of ['forever/alliance/dwarf/01-dun-morogh.guide', 'forever/alliance/gnome/01-dun-morogh.guide']) {
			const list = goals(file);
			const ribs = list[at(list, 'collect 384.1', (g) => g.t === 'collect' && g.quest === 384)].goal;
			assert.ok(Math.abs(ribs.x - 36.4) < 0.3 && Math.abs(ribs.y - 54.2) < 0.3, `${file}: Crag Boars pinned safely`);
			const ichor = list[at(list, 'collect 418.3', (g) => g.t === 'collect' && g.quest === 418 && g.item === 3174)].goal;
			assert.ok(Math.abs(ichor.x - 27.7) < 0.3 && Math.abs(ichor.y - 41.9) < 0.3, `${file}: Forest Lurkers pinned safely`);
		}
		const tel = goals('forever/alliance/nightelf/01-teldrassil.guide');
		assert.ok(at(tel, 'turnin 2459', is('turnin', 2459)) < at(tel, 'kill Rageclaw', (g) => g.t === 'kill' && g.quest === 2561), 'Ferocitas before Rageclaw');
		assert.ok(at(tel, 'turnin 486', is('turnin', 486)) < at(tel, 'collect 2518', (g) => g.t === 'collect' && g.quest === 2518), 'Ursal before Lady Sathrah');
		const dark = goals('forever/alliance/03-darkshore.guide');
		const ath = dark[at(dark, 'collect 966.1', (g) => g.t === 'collect' && g.quest === 966)].goal;
		assert.ok(Math.abs(ath.x - 54.98) < 0.3 && Math.abs(ath.y - 27.72) < 0.3, 'Tower of Althalaxx pinned away from Voidcallers and Athrikus');
		const loch = goals('forever/alliance/03-loch-modan.guide');
		const banner = loch[at(loch, 'use 86585.1', (g) => g.t === 'use' && g.quest === 86585)].goal;
		assert.ok(Math.abs(banner.x - 31.3) < 0.3 && Math.abs(banner.y - 85.3) < 0.3, 'Banner of the Fallen pinned clear of Stonevault Cave Hunters');
	});

	test('Duskwood: Totem of Infliction finishes in 05-duskwood at ~28; Proving Your Worth stays in 05-duskwood on northern graves', { skip }, () => {
		const red = goals('forever/alliance/04-redridge-mountains.guide');
		assert.ok(!red.some(({ goal }) => is('turnin', 101)(goal)), '101 not turned in during 04-redridge-mountains');
		const dusk = goals('forever/alliance/05-duskwood.guide');
		assert.ok(dusk.some(({ goal }) => is('turnin', 101)(goal)), '101 turned in in 05-duskwood');
		const warder = dusk[at(dusk, 'kill 785', (g) => g.t === 'kill' && g.quest === 323 && g.npc === 785)].goal;
		assert.ok(Math.abs(warder.x - 16.8) < 0.3 && Math.abs(warder.y - 30.1) < 0.3, '323 pinned to northern graves');
	});

	test('Wetlands (#13): no Auberdine-Rut\'theran-Darnassus ping-pong for Velinde Starsong', { skip }, () => {
		const wet = goals('forever/alliance/06-wetlands.guide');
		assert.ok(!wet.some(({ goal }) => goal.quest === 1037 || goal.quest === 1038 || goal.quest === 1039), 'no 1037-1039 ping-pong');
		assert.ok(wet.some(({ goal }) => is('turnin', 161)(goal)), '161 handed in at Dun Modr');
		assert.ok(wet.some(({ goal }) => is('accept', 689)(goal)), 'A King\'s Tribute (689) opened in Ironforge');
	});

	test('Hillsbrad & Ashenvale (#14): Deeprun Tram replaces IF->SW and SW->Menethil overflights; zero-combat Hillsbrad errands added', { skip }, () => {
		const hill = goals('forever/alliance/30-40/01-hillsbrad-foothills.guide');
		assert.ok(!hill.some(({ goal }) => goal.t === 'fly' && /Stormwind/.test(goal.location || goal.text || '')), '01 no longer flies IF -> Stormwind');
		assert.ok(hill.some(({ goal }) => goal.t === 'goto' && /Tram to Stormwind/.test(goal.text || goal.location || '')), '01 uses Tram to Stormwind');
		assert.ok(hill.some(({ goal }) => is('turnin', 98071)(goal)), 'Brewer\'s Trade (98071) completed at Dun Garok');
		const ash = goals('forever/alliance/30-40/03-ashenvale.guide');
		assert.ok(at(ash, 'turnin 324', is('turnin', 324)) < at(ash, 'kill 1249', (g) => g.t === 'kill' && g.quest === 1249), 'Tapoke Jahn after Lightforge Ingots');
	});

	test('Stranglethorn & Arathi (#23 + danger pins): no Stormwind detour in 04, safer Kurzen/Swamp/Strahnbrad pins, linear 04b', { skip }, () => {
		const stv1 = goals('forever/alliance/30-40/04-stranglethorn-vale.guide');
		assert.ok(!stv1.some(({ goal }) => is('turnin', 322)(goal) || is('turnin', 1078)(goal)), '322 and 1078 moved off 04 Stormwind transit');
		const med = stv1[at(stv1, 'collect 204.1', (g) => g.t === 'collect' && g.quest === 204 && g.item === 2633)].goal;
		assert.ok(Math.abs(med.x - 44.1) < 0.3 && Math.abs(med.y - 9.4) < 0.3, '204.1 pinned to west Kurzen Medicine Men');
		assert.ok(at(stv1, 'collect 605', (g) => g.t === 'collect' && g.quest === 605) < at(stv1, 'kill 187', (g) => g.t === 'kill' && g.quest === 187), 'Savage Coast before Elder Tigers');
		const stv2 = goals('forever/alliance/30-40/04b-stranglethorn-vale.guide');
		assert.ok(at(stv2, 'complete 97331', (g) => g.t === 'complete' && g.quest === 97331) < at(stv2, 'collect 601', (g) => g.t === 'collect' && g.quest === 601), 'Water Elementals after Zul\'Kunda & Escort Zimmix');
		const ar = goals('forever/alliance/30-40/05-arathi-highlands.guide');
		const jag = ar[at(ar, 'kill 767', (g) => g.t === 'kill' && g.quest === 1396 && g.npc === 767)].goal;
		assert.ok(Math.abs(jag.x - 26.3) < 0.3 && Math.abs(jag.y - 60.7) < 0.3, 'Swamp Jaguars pinned near Watcher Biggs');
		const ring = ar[at(ar, 'collect 512', (g) => g.t === 'collect' && g.quest === 512)].goal;
		assert.ok(Math.abs(ring.x - 57.3) < 0.3 && Math.abs(ring.y - 31.0) < 0.3, 'Noble Deaths pinned in Strahnbrad');
		assert.ok(ar.some(({ goal }) => is('turnin', 322)(goal)), '322 turned in beside Stormwind tram in 05-arathi');
		assert.ok(ar.some(({ goal }) => is('turnin', 700)(goal)), 'A King\'s Tribute (689 -> 700) turned in in Ironforge');
	});

	test('Desolace & Badlands (#12 + #16): Badlands defers Agmond\'s End troggs without a grind hold; 06b-desolace runs one counter-clockwise loop', { skip }, () => {
		const des = goals('forever/alliance/30-40/02-desolace.guide');
		assert.ok(des.some(({ goal }) => is('turnin', 1382)(goal)), 'Strange Alliance (1382) finished in 02-desolace');
		assert.ok(des.some(({ goal }) => is('accept', 6027)(goal)), 'Book of the Ancients taken at Azore for 06b-desolace');
		const bad = goals(BADLANDS);
		assert.ok(!bad.some(({ goal }) => goal.t === 'collect' && goal.quest === 1108), '1108 trogg combat deferred to 40-50/02-badlands');
		assert.ok(!bad.some(({ goal }) => goal.t === 'kill' && goal.quest === 739), '739 Bonesnappers deferred to 40-50/02-badlands');
		assert.ok(!bad.some(({ goal }) => goal.t === 'level'), 'no grind hold in 06-badlands');
		assert.equal(compiled(BADLANDS).next, 'forever/alliance/30-40/06b-desolace', '06-badlands chains to 06b-desolace');
		const south = goals(DESOLACE_SOUTH);
		assert.ok(at(south, 'turnin 6027', is('turnin', 6027)) < at(south, 'accept 6132', is('accept', 6132)), '06b visits north-west coast before Melizza/south loop');
		const brain = south[at(south, 'collect 6250', (g) => g.t === 'collect' && g.item === 6250)].s;
		const wing = south[at(south, 'collect 6251', (g) => g.t === 'collect' && g.item === 6251)].s;
		const blood = south[at(south, 'collect 6252', (g) => g.t === 'collect' && g.item === 6252)].s;
		assert.ok(brain === wing && wing === blood, 'Mannoroc Coven reagents batched into one single pass');
		assert.ok(blood < south[at(south, 'kill 261', (g) => g.t === 'kill' && g.quest === 261)].s, 'Valley of Bones at the far south-east end before returning to Nijel\'s Point');
	});
});

describe('alliance-40-50 route rework', () => {
	test('01-stranglethorn-vale: adds 1182/97420/1395/580, runs northern loop before Bloodsail/gorillas, and gates Desolace hand-ins 1457/1467', { skip }, () => {
		const list = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
		const kur = at(list, 'turnin 622', is('turnin', 622));
		const gor = at(list, 'collect 606', (g) => g.t === 'collect' && g.quest === 606);
		const pir = at(list, 'collect 576', (g) => g.t === 'collect' && g.quest === 576);
		assert.ok(kur < gor && kur < pir, 'northern loop finishes before Gorilla hills and Bloodsail pirates');
		at(list, 'accept 1182', is('accept', 1182));
		at(list, 'turnin 97420', is('turnin', 97420));
		at(list, 'accept 580', is('accept', 580));
		const a1395 = at(list, 'accept 1395', is('accept', 1395));
		const t1395 = at(list, 'turnin 1395', is('turnin', 1395));
		assert.ok(a1395 < t1395, 'Supplies for Nethergarde runs Darkshire -> Nethergarde Keep');
		assert.match([list[a1395].step.tip, list[a1395].step.note].flat().filter(Boolean).join(' '), /1-hour/, 'Darkshire step warns of the 1-hour real-time crate timer');
		const t1457 = list[at(list, 'turnin 1457', is('turnin', 1457))];
		const t1467 = list[at(list, 'turnin 1467', is('turnin', 1467))];
		assert.ok(holdsQuest(t1457.step, 1457), 'turnin 1457 gated with when onquest 1457');
		assert.ok(holdsQuest(t1467.step, 1467), 'turnin 1467 gated with when onquest 1467');
	});

	test('01b-riverglades: removes level 44 grind, promotes 94885/96081/95267 solo, defers pirate wave 2 after Western Front', { skip }, () => {
		const list = goals('forever/alliance/40-50/01b-riverglades.guide');
		assert.ok(!list.some(({ goal }) => goal.t === 'level' && goal.level === 44), 'no level 44 grind hold');
		const wf = at(list, 'turnin 94889', is('turnin', 94889));
		const p2 = at(list, 'kill 95122', (g) => g.t === 'kill' && g.quest === 95122);
		assert.ok(wf < p2, 'pirates wave 2 runs after Western Front');
		at(list, 'turnin 94893', is('turnin', 94893));
		at(list, 'turnin 96084', is('turnin', 96084));
		at(list, 'turnin 95267', is('turnin', 95267));
		at(list, 'accept 95219', is('accept', 95219));
		at(list, 'accept 95296', is('accept', 95296));
	});

	test('02-badlands: cuts early Hinterlands detour, adds 712 and deferred 1108/1137/97617 trogg work, pins Agmond\'s End north of Zaricotl', { skip }, () => {
		const list = goals('forever/alliance/40-50/02-badlands.guide');
		assert.ok(!list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Southshore'), 'no early Southshore/Aerie Peak detour');
		assert.ok(!list.some(({ goal }) => goal.quest === 2880 || goal.quest === 2988), 'Witherbark quests moved to 05-the-hinterlands');
		at(list, 'turnin 712', is('turnin', 712));
		const k739 = list[at(list, 'kill 2893 (739)', (g) => g.t === 'kill' && g.quest === 739 && g.npc === 2893)];
		assert.ok(k739.goal.y && k739.goal.y < 66, 'Stonevault Bonebreakers pinned to northern entrance');
		const c1108 = at(list, 'collect 5797 (1108)', (g) => g.t === 'collect' && g.quest === 1108 && g.item === 5797);
		const t1108 = at(list, 'turnin 1108', is('turnin', 1108));
		const a1137 = at(list, 'accept 1137', is('accept', 1137));
		assert.equal(list[c1108].s, k739.s, 'Indurium Flakes collected on the Agmond\'s End trogg step');
		assert.ok(c1108 < t1108 && t1108 < a1137, 'Indurium flakes -> turnin 1108 -> accept 1137 at Martek');
		assert.ok(holdsQuest(list[t1108].step, 1108), 'Martek turnin 1108 gated with when onquest 1108');
		assert.ok((list[a1137].step.when || []).some((p) => p.k === 'turnedin' && !p.neg && [].concat(p.q).includes(1108)), 'Martek accept 1137 gated with when turnedin 1108');
		const c97617 = at(list, 'collect 278402 (97617)', (g) => g.t === 'collect' && g.quest === 97617 && g.item === 278402);
		assert.equal(list[c97617].s, k739.s, 'remaining Unstudied Artifacts finished on the Agmond\'s End step');
	});

	test('03-feralas: takes 95219, 2741 egg, and 7733 (after Isle of Dread at 46+), runs Darnassus then Isle of Dread after Thalanaar', { skip }, () => {
		const list = goals('forever/alliance/40-50/03-feralas.guide');
		at(list, 'turnin 95219', is('turnin', 95219));
		at(list, 'collect 8564 (Hippogryph Egg)', (g) => g.t === 'collect' && g.item === 8564);
		const t2972 = at(list, 'turnin 2972', is('turnin', 2972));
		const back = list.findIndex(({ step }) => step.title === 'To Feathermoon Stronghold');
		const shalz = at(list, 'collect 2870', (g) => g.t === 'collect' && g.quest === 2870);
		assert.ok(t2972 < back && back < shalz, 'Darnassus -> back to Feathermoon -> Isle of Dread');
		const a7733 = at(list, 'accept 7733', is('accept', 7733));
		const c7733 = at(list, 'collect 18947 (7733)', (g) => g.t === 'collect' && g.quest === 7733 && g.item === 18947);
		const t7733 = at(list, 'turnin 7733', is('turnin', 7733));
		assert.ok(a7733 < shalz && shalz < c7733 && c7733 < t7733, '7733 accepted at Pratt, collected after Isle of Dread, turned in before Thalanaar');
	});

	test('04-tanaris: cuts Auberdine/Darnassus cross-continent leg, adds 1183/1186/2741/97536/95753/2944/95296 chain, removes 47.06 grind', { skip }, () => {
		const list = goals('forever/alliance/40-50/04-tanaris.guide');
		assert.ok(!list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Auberdine'), 'no Gadgetzan -> Auberdine detour');
		assert.ok(!list.some(({ goal }) => goal.t === 'level'), 'no 47.06 Dunemaul grind');
		at(list, 'turnin 1183', is('turnin', 1183));
		at(list, 'turnin 2741', is('turnin', 2741));
		at(list, 'turnin 97536', is('turnin', 97536));
		at(list, 'turnin 95753', is('turnin', 95753));
		at(list, 'accept 2944', is('accept', 2944));
		at(list, 'turnin 95321', is('turnin', 95321));
		at(list, 'turnin 1052', is('turnin', 1052));
		at(list, 'accept 2880', is('accept', 2880));
	});

	test('05-the-hinterlands: runs Witherbark loop, 86615, 2944/580 coast, solo 348, 594 and 95295->95322, and keeps Ironforge hearth', { skip }, () => {
		const list = goals('forever/alliance/40-50/05-the-hinterlands.guide');
		at(list, 'turnin 86615', is('turnin', 86615));
		at(list, 'turnin 2880', is('turnin', 2880));
		at(list, 'turnin 2988', is('turnin', 2988));
		at(list, 'use 9328 (2944)', (g) => g.t === 'use' && g.quest === 2944);
		at(list, 'turnin 580', is('turnin', 580));
		const a594 = list[at(list, 'accept 594', is('accept', 594))];
		const t594 = list[at(list, 'turnin 594', is('turnin', 594))];
		assert.ok(a594.goal.optional, '594 accept is optional (25% bottle drop)');
		assert.ok(holdsQuest(t594.step, 594), '594 turn-in gated with when onquest 594');
		const a624 = list[at(list, 'accept 624', is('accept', 624))];
		assert.ok(a624.goal.optional, '624 accept is optional (shared world scroll)');
		at(list, 'turnin 95322', is('turnin', 95322));
		const a348 = list[at(list, 'accept 348', is('accept', 348))];
		assert.ok(!(a348.step.when || []).some((p) => p.k === 'group'), 'Stranglethorn Fever runs solo at 47-48');
		at(list, 'sethome Ironforge', (g) => g.t === 'sethome' && /Ironforge/.test(g.location || g.home || g.text || JSON.stringify(g)));
	});

	test('06-searing-gorge: returns to Ironforge before Thelsamar, runs 7729 solo, adds 4450 and 624->625, removes artificial grinds', { skip }, () => {
		const list = goals('forever/alliance/40-50/06-searing-gorge.guide');
		const toIf = at(list, 'goto Ironforge inn', (g) => g.t === 'goto' && /Ironforge inn/.test(g.label || g.text || JSON.stringify(g)));
		const fly = at(list, 'fly Thelsamar', (g) => g.t === 'fly' && g.location === 'Thelsamar');
		assert.ok(toIf < fly, 'returns to Ironforge before flying to Thelsamar');
		assert.ok(!list.some(({ goal }) => goal.t === 'hearth'), 'no hearth goal (0.3.3 rule)');
		assert.ok(!list.some(({ goal }) => goal.t === 'level'), 'no artificial group-compensation grinds');
		const a7729 = list[at(list, 'accept 7729', is('accept', 7729))];
		assert.ok(!(a7729.step.when || []).some((p) => p.k === 'group'), 'Culling the Competition (7729) runs solo');
		assert.ok(at(list, 'accept 4450', is('accept', 4450)) < at(list, 'collect 11725 (4450)', (g) => g.t === 'collect' && g.quest === 4450 && g.item === 11725), '4450 accepted at outhouse before Glassweb Spiders');
		assert.ok(at(list, 'collect 11723 (4450)', (g) => g.t === 'collect' && g.quest === 4450 && g.item === 11723) < at(list, 'turnin 624', is('turnin', 624)), 'Jarquia before A Soggy Scroll on Swamp pass');
	});

	test('07-un-goro-crater: cuts Ratchet bounce for 3444, finishes 2641/4450/625, adds pylons 4285/4287, holds at level 50', { skip }, () => {
		const list = goals('forever/alliance/40-50/07-un-goro-crater.guide');
		assert.ok(!list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Ratchet'), 'no Theramore -> Ratchet bounce');
		assert.ok(!list.some(({ goal }) => goal.quest === 3444), '3444 deferred to 50-60/03-winterspring');
		assert.ok(!list.some(({ goal }) => goal.quest === 2954), '2954 (requires Uldaman 2946) not offered');
		at(list, 'collect 11724 (4450)', (g) => g.t === 'collect' && g.quest === 4450 && g.item === 11724);
		at(list, 'turnin 625', is('turnin', 625));
		at(list, 'turnin 2641', is('turnin', 2641));
		at(list, 'turnin 4450', is('turnin', 4450));
		const t4284 = at(list, 'turnin 4284', is('turnin', 4284));
		const i4285 = at(list, 'interact 164955 (4285)', (g) => g.t === 'interact' && g.quest === 4285 && g.oi === 1);
		const i4287 = at(list, 'interact 164957 (4287)', (g) => g.t === 'interact' && g.quest === 4287 && g.oi === 1);
		const t4285 = at(list, 'turnin 4285', is('turnin', 4285));
		const t4287 = at(list, 'turnin 4287', is('turnin', 4287));
		assert.ok(t4284 < i4285 && i4285 < i4287 && i4287 < t4285 && t4285 < t4287, '4284 -> Northern Pylon -> Eastern Pylon -> turnins');
		const hold = list.find(({ goal }) => goal.t === 'level');
		assert.ok(hold && hold.goal.level === 50 && !hold.goal.frac, 'final Un\'Goro hold set to 50');
	});

	test('01-stv and 05-hinterlands: optional Partial Mystical Notes (95384) and Torn Mystical Scroll (95385) with onquest turn-ins', { skip }, () => {
		const stv = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
		const a95384 = at(stv, 'accept 95384', is('accept', 95384));
		const t95384 = at(stv, 'turnin 95384', is('turnin', 95384));
		assert.ok(a95384 < t95384, '95384 accepted at Zul\'Mamwe and turned in at Booty Bay');
		assert.ok(stv[a95384].goal.optional, '95384 accept is optional (unknown drop rate)');
		assert.ok(holdsQuest(stv[t95384].step, 95384), '95384 turn-in gated with when onquest 95384');
		const hin = goals('forever/alliance/40-50/05-the-hinterlands.guide');
		const a95385 = at(hin, 'accept 95385', is('accept', 95385));
		const t95385 = at(hin, 'turnin 95385', is('turnin', 95385));
		assert.ok(a95385 < t95385, '95385 accepted on Wild Shore and turned in at Booty Bay');
		assert.ok(hin[a95385].goal.optional, '95385 accept is optional (unknown drop rate)');
		assert.ok(holdsQuest(hin[t95385].step, 95385), '95385 turn-in gated with when onquest 95385');
	});
});

describe('alliance-50-60 route rework', () => {
	test('01-burning-steppes: south-west Azshara and Blasted Lands come before Dreadmaul Rock, with no Chillwind detour', { skip }, () => {
		const bs = goals('forever/alliance/50-60/01-burning-steppes.guide');
		const pos = (t, q) => at(bs, `${t} ${q}`, is(t, q));
		assert.ok(pos('turnin', 89013) < pos('turnin', 2783), 'Azshara Talrendis before Blasted Lands');
		assert.ok(pos('turnin', 88884) < pos('turnin', 2783), 'Saria Fairmoon tablets before Blasted Lands');
		assert.ok(pos('turnin', 2801) < pos('accept', 3823), 'Blasted Lands before Dreadmaul Rock');
		assert.ok(pos('turnin', 3461) < pos('accept', 3702), 'Return to Tymor (3461) in Ironforge before minLevel-50 quests');
		assert.ok(pos('turnin', 4726) < at(bs, 'kill 3823.3', (g) => g.t === 'kill' && g.quest === 3823 && g.oi === 3), 'Broodling Essence before Firegut Brutes');
		for (const q of [5090, 5092, 5216]) assert.ok(!bs.some(({ goal }) => goal.quest === q), `no Chillwind Camp detour (${q})`);
	});

	test('02-felwood: defers 52-55 Felwood camps to 03/06 and wires Feralas hand-offs', { skip }, () => {
		const fw = goals('forever/alliance/50-60/02-felwood.guide');
		for (const q of [4906, 939, 8465]) assert.ok(!fw.some(({ goal }) => goal.quest === q), `02 defers ${q}`);
		for (const q of [4421, 8461]) assert.ok(!fw.some(({ goal }) => goal.quest === q && goal.t !== 'accept'), `02 defers work/turnin of ${q}`);
		for (const q of [3022, 2944, 2943, 2879, 3764]) assert.ok(fw.some(({ goal }) => goal.quest === q), `02 carries ${q}`);
		assert.ok(at(fw, 'turnin 2944', is('turnin', 2944)) < at(fw, 'turnin 2879', is('turnin', 2879)), 'Super Snapper FX -> Stave of Equinex in Feralas');
		assert.ok(at(fw, 'turnin 3781', is('turnin', 3781)) < at(fw, 'accept 978', is('accept', 978)), 'Moontouched Wildkin (minLevel 52) taken after Darnassus hand-ins');
		const acc3781 = fw[at(fw, 'accept 3781', is('accept', 3781))];
		assert.ok(whenQuestOf(acc3781.step, ['turnedin'], 3764), 'Morrowgrain Research (3781) waits for Un\'Goro Soil (3764) turn-in');
	});

	test('03-winterspring: no tunnel ping-pong and defers 55-59 targets to 06-silithus', { skip }, () => {
		const ws = goals('forever/alliance/50-60/03-winterspring.guide');
		for (const q of [5086, 5087, 4864]) assert.ok(!ws.some(({ goal }) => goal.quest === q), `03 defers ${q} to 06-silithus`);
		assert.ok(!ws.some(({ goal }) => goal.quest === 5085 && goal.t !== 'accept'), '03 defers Mystery Goo turn-in to 06-silithus');
		assert.ok(!ws.some(({ goal }) => goal.t === 'collect' && goal.quest === 4301), '03 leaves U\'cha for 06');
		assert.ok(!ws.some(({ goal }) => goal.t === 'collect' && goal.quest === 4292), '03 leaves Lar\'korwi (56) for 06');
		assert.ok(!ws.some(({ goal }) => goal.t === 'collect' && goal.quest === 977), '03 leaves Pristine Yeti Horns for 06');
		assert.ok(!ws.some(({ goal }) => goal.t === 'kill' && goal.quest === 8464), '03 leaves Winterfall Activity kills for 06');
		assert.ok(ws.some(({ goal }) => goal.t === 'accept' && goal.quest === 4842), '03 takes Strange Sources (4842) for 06');
		assert.ok(ws.some(({ goal }) => goal.t === 'collect' && goal.quest === 3764 && goal.item === 11018), '03 collects Un\'Goro Soil (3764) during the Un\'Goro loop');
		for (const q of [86752, 86791, 86777, 86792, 86799, 86804, 86925, 86926, 86927, 86812, 86813]) {
			assert.ok(ws.some(({ goal }) => goal.t === 'turnin' && goal.quest === q), `03 hands in level 53-54 Azshara quest ${q}`);
		}
		assert.ok(at(ws, 'turnin 86813', is('turnin', 86813)) < at(ws, 'turnin 4421', is('turnin', 4421)), 'Azshara 53-54 Ursolan/Legashi pass before Felwood');
		assert.ok(at(ws, 'turnin 4421', is('turnin', 4421)) < at(ws, 'turnin 5082', is('turnin', 5082)), 'Felwood pass before Winterspring loop');
	});

	test('04-western-plaguelands: hearths from Darnassus to Ironforge, cuts mid-WPL Stormwind hop, gates Araj, adds solo EPL quests', { skip }, () => {
		const wpl = goals('forever/alliance/50-60/04-western-plaguelands.guide');
		assert.ok(!wpl.some(({ goal }) => goal.t === 'fly' && goal.location === 'Auberdine'), 'no Rut\'theran -> Auberdine backtrack');
		assert.equal(wpl.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Stormwind').length, 1, 'single Stormwind flight at end');
		const araj = wpl[at(wpl, 'collect 211.1', (g) => g.t === 'collect' && g.quest === 211)];
		assert.ok((araj.step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(211)), 'Alas, Andorhal (211) is group-gated');
		const annals = wpl[at(wpl, 'collect 5154.1', (g) => g.t === 'collect' && g.quest === 5154)].goal;
		assert.deepEqual([annals.x, annals.y], [43.4, 69.9], 'Annals pinned at town hall south door');
		for (const q of [5211, 6021, 5781, 5845, 5846, 5904, 6389]) assert.ok(wpl.some(({ goal }) => goal.t === 'turnin' && goal.quest === q), `solo EPL turnin ${q}`);
		assert.ok(at(wpl, 'turnin 5845', is('turnin', 5845)) < at(wpl, 'turnin 5222', is('turnin', 5222)), 'Writhing Haunt cauldron deferred after Eastern Plaguelands at 55.3+');
		assert.ok(at(wpl, 'turnin 5222', is('turnin', 5222)) < at(wpl, 'turnin 4971', is('turnin', 4971)), 'Andorhal grain silos (4971) deferred after Eastern Plaguelands at 55.3+');
		assert.ok(at(wpl, 'turnin 4972', is('turnin', 4972)) < at(wpl, 'turnin 5060', is('turnin', 5060)), 'Dalson\'s Tears cabinet after Andorhal return at 55.5+');
		assert.ok(at(wpl, 'turnin 5904', is('turnin', 5904)) < at(wpl, 'accept 6004', is('accept', 6004)), 'single Northridge sweep batches Termite Barrel with Kirsta Deepshadow');
	});

	test('06-silithus: finishes Winterspring, Felwood, Azshara, Un\'Goro, Moonglade and Darnassus chains in one sweep to 60', { skip }, () => {
		const si = goals('forever/alliance/50-60/06-silithus.guide');
		const pos = (t, q) => at(si, `${t} ${q}`, is(t, q));
		for (const q of [93406, 969, 92859, 977, 4864, 4842, 5085, 5086, 5087, 8464, 4906, 939, 5204, 5385, 5242, 88812, 88813, 89038, 89053, 89470, 4005, 3961, 4292, 4301, 6844, 6845, 1185, 4986]) {
			assert.ok(si.some(({ goal }) => goal.t === 'turnin' && goal.quest === q), `06 hands in ${q}`);
		}
		for (const q of [86752, 86791, 86777, 86792, 86799, 86804, 86925, 86926, 86927, 86812, 86813]) {
			assert.ok(!si.some(({ goal }) => goal.quest === q), `06 no longer carries level 53-54 quest ${q}`);
		}
		for (const q of [5163, 5527, 4441, 4442, 4507, 4508, 4510]) {
			assert.ok(!si.some(({ goal }) => goal.quest === q), `06 drops low-XP/min detour ${q}`);
		}
		const acc4901 = si[at(si, 'accept 4901', is('accept', 4901))];
		const comp4901 = si[at(si, 'complete 4901', (g) => g.t === 'complete' && g.quest === 4901)];
		assert.equal(acc4901.goal.optional, true, 'Guardians of the Altar (4901) accept is optional');
		assert.equal(comp4901.goal.optional, true, 'Guardians of the Altar (4901) escort is optional');
		assert.ok(holdsQuest(comp4901.step, 4901), '4901 escort gated on when onquest 4901');
		assert.ok(pos('turnin', 969) < pos('turnin', 5242) && pos('turnin', 5242) < pos('turnin', 88812) && pos('turnin', 88812) < pos('turnin', 3961), 'Winterspring -> Felwood -> Azshara -> Un\'Goro order');
		assert.ok(pos('turnin', 3961) < pos('turnin', 6845) && pos('turnin', 6845) < pos('turnin', 4986), 'Un\'Goro -> Silithus -> Moonglade -> Darnassus order');
	});

	test('06-silithus: a player leaving Azshara or Felwood without Aquementas (4005) still gets a flight to Marshal\'s Refuge before Into Silithus', { skip }, () => {
		const file = 'forever/alliance/50-60/06-silithus.guide';
		const src = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8');
		const text = `${src.slice(0, src.indexOf('\nstep Layo Starstrike'))}\nstep Layo Starstrike\n  zone Silithus\n  task "Talk to Layo Starstrike" @81.76,18.92 live\n`;
		const pack = buildSimPack([{ file, text }]);
		try {
			assert.deepEqual(pack.diag.errors, []);
			const guide = pack.guides[0];
			const intoIdx = guide.steps.findIndex((st) => st.title === 'Into Silithus') + 1;
			assert.ok(intoIdx > 0, 'Into Silithus step exists');
			for (const [label, map, x, y, zone] of [
				['Azshara (Talrendis Point)', 1447, 11.8, 78.3, 'Azshara'],
				['Felwood (Emerald Sanctuary)', 1448, 51.2, 82.1, 'Felwood'],
			]) {
				const [res] = playGuide(pack, guide, {
					race: 'Human', faction: 'Alliance', cls: 'WARRIOR',
					before: `w.level=59; w.moveTo(${map}, ${x}, ${y}); w.zone=${JSON.stringify(zone)}; w.complete({88807,88809,88812,88813,89037,89038,89053,89470})`,
					script: 'local E = Polestar.Engine; local wp = E.GetWaypoint(); emit({ E.GetStepIndex(), wp and wp.via or 0 })',
				});
				const viaIdx = res[1];
				const st = guide.steps[viaIdx - 1];
				assert.ok(viaIdx > 0 && viaIdx < intoIdx, `${label}: routes via flight step (${viaIdx} "${st?.title}") before Into Silithus (${intoIdx})`);
				assert.equal(st?.goals?.[0]?.t, 'fly', `${label}: via step is a fly goal`);
				assert.equal(st?.goals?.[0]?.location, "Marshal's Refuge", `${label}: flies to Marshal's Refuge`);
			}
		} finally { pack.dispose(); }
	});
});
