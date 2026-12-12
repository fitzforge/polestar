'use strict';
// Player-reported guide fixes for Horde 30-60 leveling guides.
// Shared helpers: tests/helpers/guides-reported.js.

const { describe, test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { buildSimPack, playGuide } = require('../tools/lib/playtest');
const { makeProjector, dist } = require('../tools/lib/route/geo');
const {
	skip,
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
	forClass,
	yards,
	engineRun,
	STRANGLETHORN_HORDE,
	close,
	H40,
	routes,
	where,
	stepTips,
	required,
	whenQuestOf,
	lowestLevel,
	refData,
} = require('./helpers/guides-reported');

test('Horde objective follow-ups: camp discovery and cooking point at their actual objective', { skip }, () => {
	// Betrayed (3505): the camp, where the Kaldorei Tome of Summoning takes the hand-in. The game counts only
	// the two kill lines (players' recordings, #2585), so the data may have no event line for it.
	const camp = { f: 'e', x: 59.53, y: 31.47 };
	for (const [file, quest, map, npc] of [
		['forever/horde/50-60/02-felwood.guide', 3505, 1447, null], // Azshara moved into the Felwood guide (2026-11-20)
		['forever/horde/tauren/01-mulgore.guide', 96661, 1412, 3067],
	]) {
		const { goal } = goals(file).find(({ goal }) => goal.t === 'complete' && goal.quest === quest);
		assert.equal(goal.map, map, `${quest}: the unfinished objective has an arrow on its map`);
		const event = npc ? null : refData().quests[quest].objectives.find((o) => o.type === 'event') || camp;
		const spawn = npc ? refData().npcs[npc].spawns[map] : null;
		assert.equal(goal.f || 'l', spawn ? spawn.f : event.f, `${quest}: keep the source coordinate frame`);
		assert.equal(goal.x, spawn ? spawn.pts[0][0] : event.x);
		assert.equal(goal.y, spawn ? spawn.pts[0][1] : event.y);
	}
});


// #3868 (gidi_): from the beach below the Holy Spring (Stranglethorn Vale 24.57,64.61) the arrow drew a straight line at
// the cliff for Mok'thardin's Enchantment's spring water. The step pointed at 29.0,61.9, 7 yd off the spring onto the
// rocks above it, which no walk on the walking maps reaches, with its height or without. At the spring itself (its spawn,
// 28.9,61.96, where 11 people's recordings fill the water; data/places.json 3868-573-2) the walk goes up the hill
// (nav-reported.rs holds the walk).
test("forever/horde/40-50/02-feralas.guide: Holy Spring Water points at the Holy Spring itself, not the rocks above it (#3868)", { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const { goal } = list[at(list, 'collect 737 (Holy Spring Water)', (g) => g.t === 'collect' && g.quest === 573 && g.item === 737)];
	const spring = { map: 1434, x: 28.9, y: 61.96 };
	assert.ok(yards(goal, spring) < 2, `at the spring (${goal.x},${goal.y}: ${yards(goal, spring).toFixed(1)} yd off)`);
	assert.ok(Math.abs(goal.z - 93.7) < 1, `on the spring's floor (z ${goal.z})`);
});


// Flow audit, Horde Hillsbrad (#1079): Battle of Hillsbrad was walked out in one visit, Tarren Mill ->
// Hillsbrad Fields -> Tarren Mill five times, the last two for Magistrate Burnside and Foreman Bonds (both
// level 30) at 25-27. Parts 4 and 5 (532, 539) and Dangerous!'s clerk and miner come on the Tarren Mill
// visit at 30-31 (30-40/01-hillsbrad-foothills): the town hall, Tarren Mill, then the mine (level tidy 2026-11-15:
// Helcular's Revenge and the Dalaran crater left this visit, so nothing comes between).
test('forever/horde/06-hillsbrad-foothills.guide: Battle of Hillsbrad parts 4 and 5 wait for the Tarren Mill visit at 32', { skip }, () => {
	const early = goals('forever/horde/06-hillsbrad-foothills.guide');
	assert.deepEqual(early.filter(({ goal }) => [532, 539].includes(goal.quest)).map(({ goal }) => `${goal.t} ${goal.quest}`), [], 'nothing of parts 4 and 5 at 25-27');
	// Since the 0.4.0 level tidy Dangerous! (level 28) waits for the 30-40 visit as a whole: Kalaba and Wilkes come with it.
	assert.deepEqual(early.filter(({ goal }) => goal.quest === 567).map(({ goal }) => `${goal.t} ${goal.npc || ''}`), [], 'nothing of Dangerous! at 23-25');
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const idx = (what, pred) => at(list, what, pred);
	const accept = idx('accept 532', is('accept', 532));
	const hall = idx('Magistrate Burnside', (g) => g.t === 'kill' && g.quest === 532 && g.npc === 2335);
	const back = idx('turnin 532', is('turnin', 532));
	const bonds = idx('Foreman Bonds', (g) => g.t === 'kill' && g.quest === 539 && g.npc === 2305);
	assert.ok(accept < hall && hall < back && back < bonds, 'Tarren Mill, the town hall, Tarren Mill, the mine');
	for (const q of [539, 567]) assert.ok(idx(`turnin ${q}`, is('turnin', q)) > bonds, `${q} is handed in after the mine`);
});


// Fitz (2026-12-03, the Hillsbrad back-and-forth, #5241): a levelling guide binds the Hearthstone in the town it quests
// from. Hillsbrad 30-40 had kept 07-ashenvale's Freewind Post bind for the next guide's way from the Undercity to
// Freewind (0.4.0 audit: 4.8 minutes a branch); players' recordings show this guide walking back into Tarren Mill 7.5
// times a play (median, 37 people), 22 of 317 such walks by Hearthstone. It binds Tarren Mill on arrival, with Lydon in
// the inn, so the arrow hearths back from the mine and the town hall when the stone is ready.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: binds Tarren Mill on arrival (Fitz, 2026-12-03)', { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const binds = list.filter(({ goal }) => goal.t === 'sethome');
	assert.deepEqual(binds.map(({ goal }) => goal.location), ['Tarren Mill'], 'one bind, at Tarren Mill');
	assert.equal(binds[0].s, list[at(list, 'accept 509 (Lydon, in the inn)', is('accept', 509))].s, 'on the arrival stop, with Lydon in the inn');
	assert.equal(binds[0].goal.npc, 2388, 'Innkeeper Shay');
	assert.ok(!binds[0].step.only && !(binds[0].step.when || []).length, 'for everyone');
});


// Horde 21-40 audit (0.4.0) and level tidy (2026-11-15): Elixir of Agony's first two parts (509, 513) come on the 30-31
// Hillsbrad visit (the Mudsnout blossoms, then Faranell on the Undercity stop at its end); 515 needs a Lesser Troll's
// Blood Elixir no vendor sells and could only start after Hillsbrad, so it is left out (route-fixes skip 515).
test('forever/horde/30-40/01-hillsbrad-foothills.guide: Elixir of Agony is offered in the Undercity only with the elixir in the bags', { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	assert.equal(list.filter(({ goal }) => goal.quest === 515).length, 0, 'no 515: it would start after Hillsbrad');
	const blossoms = at(list, 'the Mudsnout blossoms', (g) => g.t === 'collect' && g.quest === 509);
	const fly = list.findIndex(({ step }) => step.title === 'Fly to Undercity');
	const faranell = at(list, 'turnin 513 (Faranell)', is('turnin', 513));
	assert.ok(blossoms < fly && fly < faranell, 'the blossoms in Hillsbrad, Faranell on the Undercity stop at the end');
});


// Horde 30-40 audit (0.4.0): the Badlands bound the hearthstone at Kargath, and nothing hearths back to it: the guide
// ends at Kargath, and Stranglethorn Vale & Swamp of Sorrows binds at Grom'gol before its first hearth (the addon's
// travel planner over every Horde branch never hearths to Kargath).
test('forever/horde/30-40/06-badlands.guide: no bind at Kargath', { skip }, () => {
	const list = goals('forever/horde/30-40/06-badlands.guide');
	assert.deepEqual(list.filter(({ goal }) => goal.t === 'sethome').map(({ goal }) => goal.location), [], 'no sethome in the Badlands');
	at(list, 'getfp Kargath', (g) => g.t === 'getfp');
});


// Horde 30-40 audit (0.4.0): Bracers of Binding (557) and Dalaran Patrols (545) were taken at Tarren Mill at about 31
// and worked only on the 38-39 visit, carried through four guides; players' recordings show 3 people abandoning
// Bracers of Binding on the way. Since the level tidy (2026-11-15) their openers (556, 544, 93680) are worked on the
// 38-39 visit too: Bel'varil and Voidglare give them on the Tarren Mill stop after the Dalaran crater, before the ruins.
test('forever/horde/30-40: Bracers of Binding and Dalaran Patrols are taken on the 38-39 visit, not carried from 31', { skip }, () => {
	const early = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	assert.deepEqual(early.filter(({ goal }) => goal.t === 'accept' && [545, 557].includes(goal.quest)).map(({ goal }) => goal.quest), [], 'not taken at 30-31');
	// Horde 30-40 v2: 544 and 93680 are only accepted at 30-31 (worked at 37+); 556 (Stone Tokens) is worked on the safe southern Dalaran ruins and turned in at 30-31 so nothing sits idle.
	assert.deepEqual([...new Set(early.filter(({ goal }) => [544, 93680].includes(goal.quest)).map(({ goal }) => goal.t))], ['accept'], '544 and 93680 are only taken at 30-31');
	assert.ok(early.some(({ goal }) => is('turnin', 556)(goal)), '556 is completed and turned in on 30-40/01');
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	const crater = at(list, 'the first Bloodstone piece', (g) => g.t === 'collect' && g.quest === 544);
	for (const q of [545, 557]) {
		const acc = at(list, `accept ${q}`, is('accept', q));
		assert.ok(crater < acc, `${q} after the crater`);
		assert.ok(acc < at(list, 'the Dalaran Summoners', (g) => g.t === 'kill' && g.quest === 545), `${q} before the ruins`);
	}
});


// Horde 30-40 audit (0.4.0): Centaur Bounty (1366) was taken at the end of the first Desolace visit (33-35) and worked
// only on the second (38), carried through Stranglethorn; players' recordings show 4 people abandoning it on the way.
// Horde 30-40 (2026-11-20): the first visit now works the north-east first, with Ghost Walker Post as its hub, so
// Felgur's Centaur Bounty and Gurda's Carved Centaur Totems (93225; both drop from the Magram, 32-34, at the camp's
// north-western edge) are taken, worked and handed in on that visit, before the walk west to Shadowprey: nothing rides
// through Stranglethorn. The second visit keeps both at Ghost Walker Post for a character who loads it fresh.
// Route rework: Khan Dez'hepah (1365), Centaur Bounty (1366), and Carved Centaur Totems (93225) are deferred
// to the second Desolace visit (30-40/04) at about 37 so players aren't sent into 32-36 centaurs at 32;
// nothing is carried through Stranglethorn.
test('forever/horde/30-40: Centaur Bounty and the centaur totems are done on the second Desolace visit, never carried through Stranglethorn', { skip }, () => {
	const first = goals('forever/horde/30-40/02-thousand-needles.guide');
	for (const q of [1365, 1366, 93225]) {
		assert.ok(!first.some(({ goal }) => goal.quest === q), `${q}: deferred out of the first Desolace visit`);
	}
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const khan = at(list, 'turnin 1365', is('turnin', 1365));
	for (const q of [1366, 93225]) {
		const acc = at(list, `accept ${q}`, is('accept', q));
		const work = at(list, `collect for ${q}`, (g) => g.t === 'collect' && g.quest === q);
		const tin = at(list, `turnin ${q}`, is('turnin', q));
		assert.equal(list[acc].step.title, 'Ghost Walker Post', `${q}: taken at Ghost Walker Post`);
		assert.ok(acc < work && work < tin, `${q}: accepted, worked, and turned in on the second Desolace visit`);
		assert.equal(list[tin].step.title, 'Ghost Walker Post', `${q}: handed in at Ghost Walker Post`);
	}
	assert.ok(khan < at(list, 'accept 1366', is('accept', 1366)), 'Khan Dez\'hepah handed in before Centaur Bounty');
});


// Hand-in sweep (2026-11-16, after Kerlonian's escort): The Vile Reef step reached the Drowned City's entrance with a
// goto, done on arrival whether the quest's find counted or not, ~40 yards from the find's point. The step waits for
// Locating the Lost City (95770) itself, at the same point.
test("forever/horde/40-50/01-stranglethorn-vale.guide: The Vile Reef waits for Locating the Lost City's find, not only the arrival", { skip }, () => {
	const list = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const work = at(list, 'complete 95770', is('complete', 95770));
	assert.ok(work < at(list, 'turnin 95770', is('turnin', 95770)), 'before the hand-in at Kin\'weelay');
	const { goal, step } = list[work];
	assert.equal(step.title, 'The Vile Reef');
	assert.ok(goal.map === 1434 && Math.hypot(goal.x - 21.8, goal.y - 27.6) < 0.2, `at the entrance (${goal.map} ${goal.x},${goal.y})`);
});


// Horde 30-40/40-50 audit (0.4.0): The Green Hills of Stranglethorn's chapters (338-342) were accepted at Nesingwary's
// camp at 35 and turned in only on the next Stranglethorn visit at 40, five quest log slots for a 1% drop; the pages
// drop without the quests, so the chapters are accepted and turned in together on that visit. Goblin Sponsorship
// (1183, Revilgaz -> Pozzik) is taken on 40-50's first Booty Bay stop, closer to Pozzik.
test('forever/horde/30-40/03-stranglethorn-vale.guide: no Green Hills chapters or Goblin Sponsorship carried to 40', { skip }, () => {
	const list = goals('forever/horde/30-40/03-stranglethorn-vale.guide');
	assert.deepEqual(list.filter(({ goal }) => goal.t === 'accept' && [338, 339, 340, 341, 342, 1183].includes(goal.quest)).map(({ goal }) => goal.quest), [], 'none accepted at 35');
	assert.deepEqual(list.filter(({ goal }) => goal.t === 'collect' && [338, 339, 340, 341, 342].includes(goal.quest)).length, 0, 'no page goals for chapters not in the log');
	at(list, 'turnin 583 (Welcome to the Jungle, which the chapters need)', is('turnin', 583));
	// Since the Horde 0.4.0 audit (round 2) Goblin Sponsorship part 4 (1182) is left out of the solo route: Foreman
	// Cozzle (38) and the Venture Co. Agents (39) keep the key four and five levels over players here.
	assert.ok(!list.some(({ goal }) => [1182, 1183].includes(goal.quest)), 'no Goblin Sponsorship part 4 or 5 here');
});


// #1976 (TriageNav) and the Horde 30-40/40-50 audit (0.4.0): Gadgetzan's flight path is learned on the way back
// from the Mirage Raceway (the walk to Gadgetzan and the flight to Freewind Post beat the walk west across the flats:
// the addon's travel planner takes that way itself), so the 40-50 guide can fly to Gadgetzan. Since the level tidy
// (2026-11-15) that is the first raceway visit's hand-ins (1104, 1105); the flats' south comes after Desolace.
test('forever/horde/30-40/02-thousand-needles.guide: Gadgetzan\'s flight path on the way back from the raceway (#1976)', { skip }, () => {
	const list = goals('forever/horde/30-40/02-thousand-needles.guide');
	const raceway = at(list, 'turnin 1105 (the raceway)', is('turnin', 1105));
	const fp = at(list, 'getfp Gadgetzan', (g) => g.t === 'getfp' && /Gadgetzan/.test(JSON.stringify(g)));
	const sunRock = at(list, 'fly Sun Rock Retreat', (g) => g.t === 'fly' && /Sun Rock Retreat/.test(JSON.stringify(g)));
	assert.ok(raceway < fp && fp < sunRock, 'after the raceway, before flying straight to Sun Rock Retreat');
});


// Horde 30-40 audit (0.4.0): Battle of Hillsbrad (541) and Humbert's Sword (547) are elite group quests at Dun Garok,
// offered at Tarren Mill, and players took and dropped them (players' recordings: 547 abandoned by 5 people, 541 by
// 3): the hand-in that opens 541 says they want a group.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: the Tarren Mill hand-in says Dun Garok is group work', { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const { goal } = list[at(list, 'turnin 539', is('turnin', 539))];
	assert.match(goal.note || '', /Dun Garok/);
	assert.match(goal.note || '', /group/);
});


// #2025 (unclear breadcrumbs, PrereqCrumbs040): the Badlands take Report to Helgrum (1420) from Neeka Bloodscar without
// Neeka Bloodscar (1418), which the data listed as both its prerequisite and its breadcrumb. Players' recordings: Neeka
// offered 1420 to 7 people, none of whom ever had 1418 (two recorded from level 1): a breadcrumb only.
test('#2025: Report to Helgrum has no prerequisite; the Badlands take it at Kargath', { skip }, () => {
	const fix = loadCorrections().quests['1420'];
	assert.deepEqual(fix && fix.set.pre, [], 'the correction drops 1418 as a prerequisite');
	const list = goals('forever/horde/30-40/06-badlands.guide');
	// Horde 30-40 v2: 1418 is accepted in Stonard on 30-40/03 and handed in opportunistically at Kargath (when onquest 1418), while 1420 still accepts unconditionally.
	at(list, 'accept 1420 at Kargath', is('accept', 1420));
});


// Danger at the spot (#1575, release gate #2042), Horde 30-40 v2: Dustwallow & Desolace pins Valley of Spears totems
// strictly to the eastern edge (34.5,56.7 to 35.3,53.6, clear of Marauders/elites) and Ghost-o-plasm to the northern
// entrance of the Valley of Bones (64.6,85.7, clear of level 45 Magram Necrokhans and Corpsefeeders further south).
test('forever/horde/30-40/04-dustwallow-marsh.guide: the Valley of Spears points away from the high Magram, and over-level 6134 is skipped', { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	for (const [what, pred] of [['totems', (g) => g.t === 'collect' && g.quest === 93225]]) {
		const { goal } = list[at(list, what, pred)];
		assert.ok(goal.map === 1443 && Math.hypot(goal.x - 34.5, goal.y - 56.7) < 2, `${what}: the Valley of Spears' eastern edge (got ${goal.map} ${goal.x},${goal.y})`);
	}
	assert.ok(!list.some(({ goal }) => goal.quest === 6134), '6134 (38-39 spectres by 45 elites) is skipped at zero-grind 34.8');
});


// Phenyx on Discord (#2357): in Horde 30-40 v2 zero-grind routing Desolace II runs at ~34.8, so Ghost-o-plasm Round Up
// (6134, 38-39 spectres beside 45 elites) is skipped in 30-40/04 while Valley of Spears totems (93225) stay pinned with elites named.
test('forever/horde/30-40/04-dustwallow-marsh.guide: Phenyx (#2357): over-level 6134 is skipped and Valley of Spears names the elites', { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	assert.ok(!list.some(({ goal }) => goal.quest === 6134), '6134 skipped rather than sending 34-35 players into 38-39 spectres beside 45 elites');
	const text = (i) => [list[i].step.note, list[i].step.tip].flat().filter(Boolean).join(' ');
	assert.match(text(at(list, 'totems', (g) => g.t === 'collect' && g.quest === 93225)), /Khan Hratha and the Rock Worms \(41-42, elite\)/, 'the valley\'s elites are named');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(rf.overrides.skip.some((s) => s.q === 6134 && s.faction === 'Horde'), '6134 skip recorded in route-fixes');
	assert.ok(!rf.overrides.skip.some((s) => s.q === 93225 && s.faction === 'Horde'), 'the totems are not skipped');
});


// Level tidy (2026-11-15): Questioning Reethe's fight (Private Hallan and the Theramore Skirmishers, 36; 4 people died
// there in players' recordings) came on the first walk out of Brackenwall at about 35 (calibrated level model). Ogron
// is now met on the second walk east to the Swamplight Manor, after Brackenwall's hand-ins, and Krog takes it on the
// last Brackenwall stop.
test('forever/horde/30-40/04-dustwallow-marsh.guide: Questioning Reethe comes on the second walk east, after Brackenwall\'s hand-ins', { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const take = at(list, 'accept 1273', is('accept', 1273));
	for (const q of [1201, 1322, 1323, 1218]) assert.ok(at(list, `turnin ${q}`, is('turnin', q)) < take, `${q} is handed in first`);
	assert.ok(take < at(list, 'turnin 1206', is('turnin', 1206)), 'on the way to Jarl');
	assert.equal(list[at(list, 'turnin 1273', is('turnin', 1273))].s, list[at(list, 'turnin 1239', is('turnin', 1239))].s, 'Krog, on the last Brackenwall stop');
	const pairs = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.pairs;
	assert.ok(pairs.some((p) => p.faction === 'Horde' && `${p.a}` === 'turnin,1323' && `${p.b}` === 'accept,1273'), 'a record the build keeps');
});


// Level tidy (2026-11-15): from the Mudsnout blossoms (Hillsbrad 64,61) the straight line to Hillsbrad's smithy crosses
// Southshore, whose guards (55) stand at 47-55,49-62. The walk now goes back north along the river, north-east of the
// town, and Lydon takes the blossoms with Darthalia's Battle of Hillsbrad on the Tarren Mill stop after the smithy.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: from the Mudsnout blossoms to the smithy north of Southshore', { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const blossoms = at(list, 'collect 3502', (g) => g.t === 'collect' && g.quest === 509);
	const smithy = at(list, 'kill 2404', (g) => g.t === 'kill' && g.quest === 529);
	const way = list.findIndex(({ goal }, i) => i > blossoms && i < smithy && goal.map === 1424 && goal.y < 49 && goal.x > 55);
	assert.ok(way > 0, 'a point north-east of Southshore\'s guards between the blossoms and the smithy');
	assert.ok(!list.some(({ goal }, i) => i > blossoms && i < smithy && goal.map === 1424 && goal.x > 46 && goal.x < 56 && goal.y > 48 && goal.y < 63), 'no goal inside Southshore');
	assert.ok(Math.abs(list[at(list, 'turnin 509', is('turnin', 509))].s - list[at(list, 'turnin 529', is('turnin', 529))].s) <= 1, 'Lydon and Darthalia on one Tarren Mill stop (Darthalia\'s hand-in a step of its own, for whoever carries the smithy)');
});


// Level tidy (2026-11-15): Masoj's Scout Support and Valuable Vantages (98094, 98095, level 25) left the 22-25 Hillsbrad
// guide (the western peak's yetis, 30-32, were five over there). Horde 0.4.0 audit: at 30 the western vial's peak
// (Alterac 38.6,94.8, where 33 of the 34 recorded players placed it) is still among Ferocious Yetis (31-32) and Mountain Lions
// (32-34), so both are left out of this guide too. Soothing Turtle Bisque (7321) comes in their place: Christoph
// Jeffcoat on the first Tarren Mill stop, the Snapjaws (29) on the river walk south, the hand-in after the mine.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: Soothing Turtle Bisque on the river walk and Valuable Vantages at 30+', { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const i = (what, pred) => at(list, what, pred);
	// Horde 30-40 v2: 98094 -> 98095 added at 30+ (on-level) alongside Soothing Turtle Bisque (7321).
	for (const q of [98094, 98095]) assert.ok(list.some(({ goal }) => goal.quest === q), `${q} included at 30+`);
	const meat = i('collect 3712', (g) => g.t === 'collect' && g.item === 3712);
	assert.ok(i('accept 7321', is('accept', 7321)) < meat && meat < i('collect 3502', (g) => g.t === 'collect' && g.quest === 509), 'the meat on the river walk south, before the blossoms');
	assert.ok(i('kill 2305', (g) => g.t === 'kill' && g.npc === 2305) < i('turnin 7321', is('turnin', 7321)), 'handed in after the mine');
	assert.ok(Math.abs(list[i('turnin 7321', is('turnin', 7321))].s - list[i('turnin 539', is('turnin', 539))].s) <= 1, 'on the Tarren Mill stop with Darthalia (her hand-in a step of its own, for whoever carries the mine)');
});


// Horde 30-40 v2: northern Shimmering Flats (30-32) stay in 30-40/02 without a level-32 grind hold; the southern flats
// (Gazers 34-35) and Rustmaul Dig Site (Silithid Invaders 34-35) defer to 30-40/04 via Gadgetzan at 35+ so every mob is on-level.
test('forever/horde/30-40/02-thousand-needles.guide: northern flats in 02 without level-32 hold, southern flats deferred to 04 at 35+', { skip }, () => {
	const tn = goals('forever/horde/30-40/02-thousand-needles.guide');
	assert.equal(tn.filter(({ goal }) => goal.t === 'level').length, 0, 'no level-32 grind hold in 02');
	assert.ok(!tn.some(({ goal }) => goal.t === 'kill' && goal.quest === 1175 && goal.oi === 3), 'Gazers deferred out of 02');
	assert.ok(!tn.some(({ goal }) => goal.t === 'kill' && goal.quest === 1147), 'Rustmaul dig deferred out of 02');
	const dust = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	for (const [what, pred] of [
		['dig 1147', (g) => g.t === 'kill' && g.quest === 1147],
		['Gazers', (g) => g.t === 'kill' && g.quest === 1175 && g.oi === 3],
		['turnin 1147', is('turnin', 1147)],
		['turnin 1175', is('turnin', 1175)],
	]) assert.ok(at(dust, what, pred) >= 0, `${what} runs on-level in 30-40/04`);
});


// Danger at the spot (#1575, release gate #2042), Horde 30-40 audit (0.4.0): where the gate found mobs well above the
// route at a goal and players' recordings confirm them (Kirin Tor Guards and Arcane Sentries, 55, met as hostile by 56
// and 26 Horde players, 11 deaths), or the camp is crowded, the step's tip names them.
test('forever/horde/30-40: the steps warn of the high mobs the danger gate finds at their goals', { skip }, () => {
	for (const [file, quest, names, item] of [
		['01-hillsbrad-foothills', 527, ['Kirin Tor Guard']],
		['05-arathi-highlands', 544, ['Arcane Sentries', 'Kirin Tor Guards']],
		['03-stranglethorn-vale', 213, ['Venture Co. Agents']],
		['05-arathi-highlands', 545, ['Arcane Sentries', 'Kirin Tor Guards']],
		['06-badlands', 2258, ['Malevolent Mirage'], 7847],
		['06-badlands', 711, ['Malevolent Mirage']],
	]) {
		const list = goals(`forever/horde/30-40/${file}.guide`);
		const { step } = list[at(list, `${file}: work for ${quest}`, (g) => ['kill', 'collect', 'use'].includes(g.t) && g.quest === quest && (!item || g.item === item))];
		const tip = [step.note, step.tip].flat().filter(Boolean).join(' ');
		for (const name of names) assert.ok(tip.includes(name), `${file} "${step.title}": the tip names ${name}`);
	}
});


// #2561's sweep: Horde Silithus' Gadgetzan stop was The Super Egg-O-Matic's
// hand-in alone (2741, at the Egg-O-Matic straight from the bags), for a
// player still carrying the Hippogryph Egg from Azshara. A player loading the
// guide without the egg stood on a hand-in the machine never offers. The step
// shows only with the egg in the bags.
test('forever/horde/50-60/06-silithus.guide: the Egg-O-Matic stop shows only with the Hippogryph Egg in the bags (#2561 sweep)', { skip }, () => {
	const { steps } = compiled('forever/horde/50-60/06-silithus.guide');
	const egg = steps.filter((st) => st.goals.some((g) => g.t === 'turnin' && g.quest === 2741));
	assert.equal(egg.length, 1, 'one Egg-O-Matic hand-in');
	assert.ok(egg[0].goals.find((g) => g.quest === 2741).direct, 'handed in without entering the quest log');
	assert.ok((egg[0].when || []).some((p) => p.k === 'has' && !p.neg && p.item === 8564 && (p.n || 1) === 1), 'shown only with the Hippogryph Egg in the bags');
});

test('forever/horde/50-60/06-silithus.guide: Gaeriyan waits for Meet at the Grave (#2561 sweep)', { skip }, () => {
	// The elixir comes only from Gregan's Evoroot hand-in, gated on the Evoroot since #2561's sweep: a player without
	// it never hands The Videre Elixir to Donova or takes Meet at the Grave, and the Gaeriyan step (drink the elixir)
	// must not hold the route. Not `when has 11243`: drinking it there would drop the step before Gaeriyan.
	// (2026-11-20: the Gadgetzan stop moved from the end of 50-60/05 to the start of 50-60/06, after Mount Hyjal.)
	const { steps } = compiled('forever/horde/50-60/06-silithus.guide');
	const st = steps.find((s) => s.goals.some((g) => g.t === 'use' && g.item === 11243));
	assert.ok(st && st.goals.some(is('turnin', 3912)), 'the elixir is drunk on the Gaeriyan step');
	const when = st.when || [];
	assert.ok(when.some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(3912)), 'only with Meet at the Grave in the log');
});


// --- Tarren Mill (refusal gate's hand-in-first step, 2026-11-08): all 6 people who took Dalaran Patrols (545) had just
// handed in Key to the City (93680) to Magus Wordeen Voidglare, and nobody took it without; the route left 93680 out
// and accepted 545 right after Prison Break In. Key to the City is taken with 544 and handed in before 545's accept,
// all on the 38-39 visit since the level tidy (2026-11-15).
test('forever/horde/30-40/01-hillsbrad-foothills.guide: Key to the City is handed in before Dalaran Patrols is accepted', { skip }, () => {
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	const take = at(list, 'accept 93680', is('accept', 93680));
	const key = at(list, 'collect 279469', (g) => g.t === 'collect' && g.item === 279469);
	const done = at(list, 'turnin 93680', is('turnin', 93680));
	assert.ok(at(list, 'accept 544', is('accept', 544)) < take, 'taken with Prison Break In');
	assert.ok(take < key && key < done, 'the key, then its hand-in');
	assert.ok(done < at(list, 'accept 545', is('accept', 545)), 'Dalaran Patrols after the hand-in');
	// The Grimy Key is looted from an object the data has no spawn for: the step carries the recorded spot.
	const g = list[key].goal;
	assert.ok(g.map === 1416 && Math.hypot(g.x - 16.4, g.y - 89.3) < 0.5, `the key's step points at Alterac 16.4,89.3 (got ${g.map} ${g.x},${g.y})`);
});


// Hate the Hatefury (97265): #1314's never-seen sweep left it out ("Aka'rai was never seen"), but #2785 (MrHatts) showed
// her there, and players' recordings to 2026-11-20 have 40 runs by 30 people taken and handed in at Aka'rai. Desolace's
// first visit (30-40/02) works Sargeron before it reaches Shadowprey, so the quest is on the second visit (30-40/04):
// taken on the way out of Shadowprey, the satyrs at Sargeron after Thunder Axe Fortress, the hand-in back at Shadowprey.
test("Hate the Hatefury (97265) is taken from Aka'rai on the second Desolace visit, worked at Sargeron and handed in (#2785)", { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const acc = at(list, 'accept 97265', is('accept', 97265));
	const kills = list.map((e, i) => [e, i]).filter(([{ goal }]) => goal.t === 'kill' && goal.quest === 97265).map(([, i]) => i);
	const tin = at(list, 'turnin 97265', is('turnin', 97265));
	assert.equal(kills.length, 5, 'all five Hatefury kinds');
	assert.ok(kills.every((k) => k > acc && k < tin), 'accept, then Sargeron, then the hand-in');
	for (const i of [acc, tin, ...kills]) assert.ok(!list[i].goal.optional, `${list[i].goal.t} 97265 is a plain goal`);
	assert.ok(!goals('forever/horde/30-40/02-thousand-needles.guide').some(({ goal }) => goal.quest === 97265), 'not on the first visit, which reaches Shadowprey after Sargeron');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(!rf.overrides.skip.some((s) => s.q === 97265), 'no skip record');
	assert.ok(rf.overrides.include.some((s) => s.q === 97265 && /#2785/.test(s.issue)), 'an include record for #2785');
});


// --- Hammerfall (never-taken check, 2026-11-08): the Defiler's Basic Care Package (8263) needs Friendly with the
// Defilers (the game's quest data: RequiredMinRepFaction 510, 3000), which the leveling route never earns; Rutherford
// Twing refused it to a level 28 player. The hand-in (straight from his window: #1699) is optional and the step says why.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: the Defiler\'s Basic Care Package is optional and says it needs Defilers reputation', { skip }, () => {
	const file = 'forever/horde/30-40/05-arathi-highlands.guide';
	const list = goals(file).filter(({ goal }) => goal.quest === 8263);
	assert.ok(list.length >= 1, 'the hand-in');
	for (const { goal } of list) assert.ok(goal.optional, `${goal.t} 8263 is optional`);
	assert.match(stepTips(file, /^\s+turnin 8263\b/).join(' '), /Friendly with the Defilers/);
});


// --- Flow re-order (2026-11-07): Desolace killed Other Fish to Fry's naga at
// Sar'theris Strand and walked past Drulzegar Skraghook in Shadowprey with the
// quest done, carrying it into the Dustwallow guide, whose Desolace visit
// killed the naga again and handed it in about nine hours later. Since the 0.4.0 audit the quest is on the
// second Desolace visit (Myrmidons 34-35 and Sea Witches 34-36 were two over at 33): taken and handed in at Shadowprey,
// the naga killed once, between them. The first visit offers it only to a character already at 33.5 on the
// Shadowprey stop, and its naga from level 34, in the strand's southern half (mobs at most one over).
test('forever/horde/30-40/04-dustwallow-marsh.guide: flow re-order: Other Fish to Fry is handed to Drulzegar on the Shadowprey stop after the naga, on one Desolace visit', { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const kills = list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 6143);
	assert.equal(kills.length, 3, 'the three naga kinds are killed on the second Desolace visit');
	const turnin = at(list, 'turnin 6143 (Other Fish to Fry)', is('turnin', 6143));
	assert.ok(kills.every(({ s }) => s < list[turnin].s && s > list[at(list, 'accept 6143', is('accept', 6143))].s), 'taken, the naga, then handed in');
	assert.equal(list[turnin].s, list[at(list, 'turnin 97265 (Hate the Hatefury)', is('turnin', 97265))].s, 'on the closing Shadowprey stop beside Aka\'rai and Drulzegar');
	for (const { step, goal } of goals('forever/horde/30-40/02-thousand-needles.guide').filter(({ goal }) => goal.quest === 6143)) {
		if (goal.t === 'accept') assert.ok(levelFrom(step) >= 33.5, 'the first visit offers it only from 33.5');
		else if (goal.t === 'turnin') assert.ok(holdsQuest(step, 6143), 'the first visit hands it in only for whoever has it');
		else assert.ok(levelFrom(step) >= 34 && holdsQuest(step, 6143), `its ${goal.t} on the first visit only from 34, for whoever took it`);
	}
});


// --- Quests moved later for their mobs' level come back on the first visit for a character already high enough
// (players walked past the giver and came back for the quest on a later visit). The steps hold the real level, the
// route below it is unchanged: Desolace's southern strand naga (32-35) from 34, on the walk the first visit already
// makes for Rackmore's key.
test('level-ready steps: Other Fish to Fry runs on the second Desolace visit at 36+ instead of at 33', { skip }, () => {
	// Horde 30-40 v2: 6143 (Slitherblade Myrmidon 34-35) runs cleanly on 30-40/04's second Desolace visit at 36+ (no 33.0 +2 target).
	const des = goals('forever/horde/30-40/02-thousand-needles.guide');
	assert.equal(des.filter(({ goal }) => goal.t === 'kill' && goal.quest === 6143).length, 0, 'no early 6143 kills at 33 in 02');
	const dust = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	assert.equal(dust.filter(({ goal }) => goal.t === 'kill' && goal.quest === 6143).length, 3, 'all three naga kinds on 30-40/04');
});


// --- Flow re-order (2026-11-07, #1104): Horde Badlands ground the Lesser
// Rock Elementals before Kargath, where Jarkal gives Badlands Reagent Run, and
// came back to the Dustbowl for his Rock Elemental Shards after Agmond's End;
// the buzzard wings were a stop of their own at Agmond's End.
test('forever/horde/30-40/06-badlands.guide: flow re-order: Jarkal\'s shards with the Dustbowl elementals, coyotes/wings/ogres before Agmond\'s End so Rock Elementals run at 38+', { skip }, () => {
	const list = goals('forever/horde/30-40/06-badlands.guide');
	const jarkal = at(list, 'accept 2258 (Badlands Reagent Run)', is('accept', 2258));
	const stones = at(list, 'collect 4626 (Small Stone Shard)', (g) => g.t === 'collect' && g.item === 4626);
	assert.ok(jarkal < stones, 'Badlands Reagent Run taken before the Lesser Rock Elementals');
	assert.ok(list.some(({ goal, s }) => s === list[stones].s && goal.t === 'collect' && goal.item === 7848), 'the Rock Elemental Shards collected with the Small Stone Shards');
	const wings = list.filter(({ goal }) => goal.t === 'collect' && goal.item === 3404);
	assert.equal(wings.length, 1, 'the wings listed once');
	const theldurin = at(list, 'accept 709 (Theldurin)', is('accept', 709));
	const rigglefuzz = at(list, 'turnin 703 (Rigglefuzz)', is('turnin', 703));
	assert.ok(wings[0].s < list[rigglefuzz].s && rigglefuzz < theldurin, 'the wings and Rigglefuzz turn-in come before Agmond\'s End so players hit 38+ for Rock Elementals and Stonevault troggs');
});


// --- Flow re-order (2026-11-07, #1109): Horde Stranglethorn 30-40 had six
// along lists, each duplicating a step that already does the work, and listed
// the Shadowmaw Panthers on the Savage Coast, where none live (they are by
// Grom'gol and the Mosh'Ogg camp, around 42,32).
test(`${STRANGLETHORN_HORDE}: flow re-order: no along steps, Shadowmaw Panthers (37-38) deferred to 40-50/01`, { skip }, () => {
	assert.deepEqual(compiled(STRANGLETHORN_HORDE).steps.filter((st) => st.along).map((st) => st.title), [], 'no along steps');
	// Horde 30-40 v2: Shadowmaw Panthers (37-38) defer to 40-50/01 (accepted in 30-40/03, killed in 40-50/01).
	assert.equal(goals(STRANGLETHORN_HORDE).filter(({ goal }) => goal.t === 'kill' && goal.quest === 192).length, 0, 'no 37-38 Shadowmaw Panthers in 30-40/03');
	const shadowmaw = goals(H40('01-stranglethorn-vale')).filter(({ goal }) => goal.t === 'kill' && goal.quest === 192);
	assert.ok(shadowmaw.length > 0, 'Shadowmaw Panthers run in 40-50/01');
	for (const { goal } of shadowmaw) assert.ok(goal.x > 38 && goal.y > 25, `Shadowmaw Panthers by Grom'gol, not on the Savage Coast (${goal.x},${goal.y})`);
});


// #4479: the riding trainer trip at 40 (Orgrimmar, Sen'jin, Bloodhoof, Valanaar or Brill) comes back to Grom'gol; with
// the hearthstone left at Tarren Mill it came back by zeppelin (players' recordings), so the first Grom'gol stop binds
// there and the riding steps say to hearth back. Camp Mojache stays bound once on 40-50/02 (0.4.0 route audit).
test('Horde 40-50 binds: Stranglethorn binds Grom\'gol on its first stop for the riding trip back, Camp Mojache is bound once (#4479)', { skip }, () => {
	const list = goals(H40('01-stranglethorn-vale'));
	const stv = list.filter(({ goal }) => goal.t === 'sethome');
	assert.deepEqual(stv.map(({ goal }) => goal.location), ["Grom'gol Base Camp"], '40-50/01 binds once, at Grom\'gol');
	const bind = at(list, 'the Grom\'gol bind', (g) => g.t === 'sethome');
	assert.equal(list[bind].s, list[at(list, 'turnin 1240 (Kin\'weelay)', is('turnin', 1240))].s, 'on the first Grom\'gol stop');
	const trips = [...new Set(list.slice(bind).filter(({ step }) => step.title === 'Riding at 40').map(({ step }) => step))];
	assert.ok(trips.length >= 5, `every race's riding step comes after the bind (${trips.length})`);
	for (const step of trips) assert.match(step.note || '', /hearth back to Grom'gol/, `${(step.only && step.only.races || []).join(',')}: the riding step says to hearth back`);
	const binds = goals(H40('02-feralas')).filter(({ goal }) => goal.t === 'sethome');
	assert.deepEqual(binds.map(({ goal }) => goal.location), ['Camp Mojache'], '40-50/02 binds Camp Mojache once, at Innkeeper Greul');
});


test("Horde 40-50/06: Un'Goro Soil comes after Assisting Arch Druid Runetotem is handed to Hamuul (#2025, #2085)", { skip }, () => {
	const list = goals(H40('06-azshara'));
	const take = at(list, 'accept 3762 (Innkeeper Pala)', is('accept', 3762));
	const handIn = at(list, 'turnin 3762 (Hamuul)', is('turnin', 3762));
	const soil = at(list, "accept 3761 (Un'Goro Soil)", is('accept', 3761));
	assert.ok(take < handIn && handIn < soil, 'the breadcrumb is out of the log before its target is asked for');
	assert.equal(list[take].s, list[soil].s, 'all on the one Thunder Bluff stop');
});


test('Horde 40-50/05: Venom Bottles is taken and handed in at Tarren Mill on the exit flight (Routes v2)', { skip }, () => {
	const list = goals(H40('05-the-hinterlands'));
	assert.ok(at(list, 'accept 2933', is('accept', 2933)) < at(list, 'turnin 2933', is('turnin', 2933)), '05-the-hinterlands accepts and turns in Venom Bottles (2933)');
	assert.deepEqual(goals(H40('06-azshara')).filter(({ goal }) => goal.quest === 2933).map(({ goal }) => goal.t), [], '06-azshara: no Venom Bottles goal');
});


test('Horde 40-50/01: the Wild Shore pass comes after the Cape of Stranglethorn coast, not at 40 (#2102)', { skip }, () => {
	// Since the 0.4.0 level tidy the Wild Shore (Bloodsail 43-45) is still taken on the Booty Bay stop after the coast,
	// but its pirates are fought on 40-50/02's Grom'gol stop at about 45 (after the Riverglades), where they fit.
	const list = goals(H40('01-stranglethorn-vale'));
	// The Booty Bay stop after the coast is the one that hands in Scaring Shaky (606).
	const coastStop = at(list, 'turnin 606 (Shaky Phillipe)', is('turnin', 606));
	for (const q of [604, 587, 576]) {
		const take = at(list, `accept ${q}`, is('accept', q));
		assert.ok(take > coastStop, `${q} is taken on the Booty Bay stop after the coast, not on the first visit`);
	}
	assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.quest === 604), 'no swashbuckler kills in 40-50/01');
	const st = goals(H40('02-feralas'));
	const swash = at(st, 'the Bloodsail Swashbucklers (604.1)', (g) => g.t === 'kill' && g.quest === 604);
	const back = at(st, 'turnin 573 (Mok\'thardin, end of the Stranglethorn stop)', is('turnin', 573));
	assert.ok(swash < back, 'the swashbuckler kills on the Grom\'gol stop of 40-50/02');
	assert.ok(at(list, 'accept 348 (Fin Fizracket)', is('accept', 348)) >= 0, 'Stranglethorn Fever is taken in 40-50/01');
	const fang = at(st, 'the gorilla fang for 348', (g) => g.quest === 348 && g.t === 'collect');
	assert.ok(fang < back, 'and its heart is fetched on that stop');
});


test('Horde 40-50/01: the Green Hills chapters and Goblin Sponsorship are taken here, with 30-40/03 no longer carrying them (0.4.0 audit)', { skip }, () => {
	const list = goals(H40('01-stranglethorn-vale'));
	const when = (e, k) => (e.step.when || []).filter((p) => p.k === k);
	const book = list[at(list, 'accept 338', is('accept', 338))];
	assert.ok(when(book, 'turnedin').some((p) => [p.q].flat().includes(583)), '338 only after Welcome to the Jungle');
	for (const q of [339, 340, 341, 342]) {
		const take = list[at(list, `accept ${q}`, is('accept', q))];
		assert.ok(when(take, 'has').length >= 3, `${q}: only with its pages in the bags`);
		assert.ok(list.some((e) => is('turnin', q)(e.goal) && e.s === take.s), `${q}: handed in on the spot`);
	}
	// Since the Horde 0.4.0 audit (round 2) Goblin Sponsorship part 4 (1182) is left out of the solo route, and its
	// part 5 (1183) with it.
	// Fix round 2026-11-20: Goblin Sponsorship part 4 (1182) is taken here at 40, where Foreman Cozzle (38) and the
	// Venture Co. Agents (39) no longer stand over the player (the 0.4.0 audit's reason was 30-40/03 at 34): Revilgaz
	// gives it after part 3, the footlocker step waits for it, and part 5 (1183) comes on the second Booty Bay stop.
	const part4 = at(list, 'accept 1182', is('accept', 1182));
	assert.ok(at(list, 'turnin 1181', is('turnin', 1181)) < part4 && list[part4].s === list[at(list, 'turnin 1181', is('turnin', 1181))].s, '1182 from Revilgaz after part 3');
	const box = list[at(list, 'collect 5852 quest 1182', (g) => g.t === 'collect' && g.item === 5852)];
	assert.ok((box.step.when || []).some((p) => p.k === 'onquest' && [p.q].flat().includes(1182)), 'the footlocker step only with 1182 in the log');
	assert.ok(at(list, 'accept 1183', is('accept', 1183)) > list.indexOf(box), '1183 after the footlocker');
});


test('Horde 40-50: Feralas & Tanaris opens from Stonard or from Kargath, and every Stonard flight has a way in without its flight path (R17r)', { skip }, () => {
	// The Riverglades guide hands over at Kargath (about 45); a character who starts Feralas & Tanaris fresh in the
	// Badlands may not know Stonard's flight path.
	const whenOf = (step, k) => (step.when || []).filter((p) => p.k === k);
	const opener = goals(H40('02-feralas')).filter(({ goal }) => goal.t === 'fly' && goal.location === "Grom'gol").slice(0, 2);
	assert.equal(opener.length, 2, 'two ways to the Grom\'gol flight at the start');
	const zones = opener.map(({ step }) => whenOf(step, 'zone').map((p) => `${p.neg ? '!' : ''}${p.zone || p.name || p.v}`).join());
	assert.ok(zones.some((z) => /Swamp of Sorrows/.test(z)) && zones.some((z) => /Badlands/.test(z)), `one from Stonard, one from Kargath: ${zones}`);
	// Horde 40-50 v2: 05-the-hinterlands no longer visits Stonard (Swamp II / Blasted Lands moved to 50-60/04); 02-feralas keeps the Stonard taxi guard.
	for (const n of ['02-feralas']) {
		const list = goals(H40(n));
		const fly = list.find(({ goal }) => goal.t === 'fly' && goal.location === 'Stonard');
		assert.ok(fly && whenOf(fly.step, 'taxi').some((p) => !p.neg), `${n}: the Stonard flight is for characters who know it`);
		const learn = list.find(({ goal }) => goal.t === 'getfp' && /Stonard/.test(goal.location || ''));
		assert.ok(learn && whenOf(learn.step, 'taxi').some((p) => p.neg), `${n}: the others get there another way and learn it`);
	}
});


// Malifax's report (#4524): from Stonard the Undercity flight goes the long way round (about 12½ minutes with the
// flight paths a level 47 player knows), and its tip still named Kargath. Grom'gol's flight and zeppelin take about
// 8 minutes on average (the travel planner, addon/Polestar/Nav/TravelData.lua's flight and zeppelin times).
test("Horde 40-50/02: from Stonard to the Undercity, Grom'gol's zeppelin with its flight path, the flight without it, and no tip names Kargath (#4524)", { skip }, () => {
	const taxi = (st, neg) => (st.when || []).some((p) => p.k === 'taxi' && !!p.neg === neg && p.name === "Grom'gol");
	const list = goals(H40('02-feralas'));
	const stonard = at(list, 'turnin 1430 (Dar, Stonard)', is('turnin', 1430));
	const zinge = at(list, 'accept 232 (Apothecary Zinge)', is('accept', 232));
	const between = list.slice(stonard + 1, zinge);
	const toGromgol = between.findIndex(({ goal }) => goal.t === 'fly' && goal.location === "Grom'gol");
	assert.ok(toGromgol >= 0 && taxi(between[toGromgol].step, false), "the flight to Grom'gol, for characters who know its flight path");
	const zeppelin = between.findIndex(({ goal }) => goal.t === 'goto' && /Zeppelin to the Undercity/.test(goal.label || goal.text || ''));
	assert.ok(zeppelin > toGromgol && taxi(between[zeppelin].step, false), "then Grom'gol's zeppelin to the Undercity");
	const toUndercity = between.findIndex(({ goal }) => goal.t === 'fly' && goal.location === 'Undercity');
	assert.ok(toUndercity >= 0 && taxi(between[toUndercity].step, true), "the Undercity flight only without Grom'gol's flight path");
	const tips = between.flatMap(({ step }) => [step.tip].flat()).filter(Boolean).join(' ');
	assert.doesNotMatch(tips, /Kargath/, 'no tip on the way names Kargath');
});


test('Horde 40-50/01: the classes the Undercity trains do their level 40 training there on the way to Grom\'gol (R17)', { skip }, () => {
	// Horde 40-60 route rework: every class flies directly Kargath -> Grom'gol (players arrive at ~39.5, before level 40
	// spells), avoiding the 9-minute Undercity hop for To Steal From Thieves (1164).
	const list = goals(H40('01-stranglethorn-vale'));
	const firstGromgol = at(list, 'turnin 1240 (Kin\'weelay)', is('turnin', 1240));
	for (const cls of ['WARRIOR', 'MAGE', 'PRIEST', 'HUNTER', 'SHAMAN']) {
		const mine = list.slice(0, firstGromgol).filter(forClass(cls));
		assert.ok(mine.some(({ goal }) => goal.t === 'fly' && goal.location === "Grom'gol"), `${cls}: flies straight to Grom'gol`);
		assert.ok(!mine.some(({ goal }) => goal.t === 'fly' && goal.location === 'Undercity'), `${cls}: no Undercity detour`);
	}
});


test('Horde 40-50: grind tips name a dungeon only when its run is in the same or the next guide on that continent', { skip }, () => {
	// The dungeons-in-the-route rule (0.4.0): Uldaman and Maraudon have no run in the route; the Sunken Temple's is in
	// 50-60/01, two guides after 40-50/05; Zul'Farrak's is in 40-50/04, right after 40-50/03.
	const tipsOf = (n) => fs.readFileSync(path.join(OFFICIAL_DIR, H40(n)), 'utf8').split('\n').filter((l) => /^\s+tip /.test(l)).join('\n');
	for (const n of ['01-stranglethorn-vale', '03-feralas', '05-the-hinterlands', '06-azshara']) {
		for (const d of ['Uldaman', 'Maraudon', 'Sunken Temple']) assert.ok(!new RegExp(`run the ${d} dungeon`).test(tipsOf(n)), `${n}: no "run the ${d} dungeon" tip`);
	}
	// Horde 40-50 v2: 03-feralas removes its dead Level 45.37 grind step completely.
	assert.ok(!goals(H40('03-feralas')).some(({ goal }) => goal.t === 'level'), '03-feralas has no grind hold');
});


test('Horde 40-50/05: the Slag Pit plans come with the gorge sweep and go back on the first Thorium Point return (Routes v2)', { skip }, () => {
	// Horde 40-50 v2: Searing Gorge I moved from 04-tanaris to 05-the-hinterlands (right off the Powderfuse Port boat).
	const list = goals(H40('05-the-hinterlands'));
	const plans = at(list, 'the Secret Plans (7722)', (g) => g.t === 'collect' && g.quest === 7722);
	const incendosaurs = at(list, 'the Incendosaurs (7727)', (g) => g.t === 'kill' && g.quest === 7727);
	assert.equal(list[plans].s, list[incendosaurs].s, 'the plans are on the sweep step with the Incendosaurs');
	const flux = at(list, 'turnin 7722', is('turnin', 7722));
	const fat = at(list, 'turnin 7723', is('turnin', 7723));
	assert.equal(list[flux].s, list[fat].s, 'What the Flux? is handed in on the first Thorium Point return');
});


test('Horde 40-50/05 and 06: Stranglethorn finale runs on 05-the-hinterlands, and 06-azshara flies straight Orgrimmar -> Thunder Bluff -> Feralas (Routes v2)', { skip }, () => {
	const hin = goals(H40('05-the-hinterlands'));
	const nimboya = at(hin, 'turnin 2932', is('turnin', 2932));
	const seahorn = at(hin, 'turnin 608', is('turnin', 608));
	assert.ok(nimboya < seahorn, '05-the-hinterlands hands in Grim Message at Grom\'gol, then Booty Bay finale');
	const az = goals(H40('06-azshara'));
	const zeppelin = at(az, 'the zeppelin to Orgrimmar', (g) => g.t === 'goto' && /Zeppelin to Orgrimmar/.test(g.label || g.text || ''));
	const flights = az.filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
	assert.ok(zeppelin >= 0, '06-azshara opens on the Grom\'gol zeppelin to Orgrimmar');
	assert.deepEqual(flights.slice(0, 2), ['Thunder Bluff', 'Camp Mojache'], 'Orgrimmar -> Thunder Bluff -> Camp Mojache');
});


// #4857: Message in a Bottle (594) was handed in to Princess Poobah on Jaguero Isle and its second part (630), King
// Mukla (level 51, elite) on the same island for 7,350 XP, was never offered.
test('Horde 40-50/05: King Mukla (Message in a Bottle, 630) is a group choice right after 594\'s hand-in on Jaguero Isle (#4857)', { skip }, () => {
	const list = goals(H40('05-the-hinterlands'));
	const poobah = at(list, 'turnin 594', is('turnin', 594));
	const take = at(list, 'accept 630', is('accept', 630));
	const key = at(list, 'the Shackle Key (630.1)', (g) => g.t === 'collect' && g.quest === 630);
	const back = at(list, 'turnin 630', is('turnin', 630));
	assert.equal(list[take].s, list[poobah].s + 1, 'on the step right after the 594 hand-in');
	assert.ok(take < key && key < back && list[back].s === list[take].s, 'accept, the key and the hand-in on that one step');
	const when = list[take].step.when || [];
	assert.ok(when.some((p) => p.k === 'group' && !p.neg && p.q === 630), 'a group choice');
	assert.ok(when.some((p) => p.k === 'turnedin' && !p.neg && [p.q].flat().includes(594)), 'only once 594 is handed in');
});


// Since the 0.4.0 audit the Orgrimmar stop after Feralas opens 40-50/03 (the flight from Shen'dralas lands there).
test('Horde 40-50/06: A Grim Discovery is handed in once, on the Orgrimmar stop after Feralas, not asked for again in Orgrimmar', { skip }, () => {
	assert.ok(goals(H40('03-feralas')).some(({ goal }) => is('turnin', 2976)(goal)), '03 hands it to Belgrom');
	assert.ok(!goals(H40('06-azshara')).some(({ goal }) => is('turnin', 2976)(goal)), '06 has no second hand-in');
});


// g4dz1n4's report (#2460): A Meeting with the Master is no longer a quest on Forever (Sanath Lim-yo's teleport is
// free). The Alliance guide left it out; the Horde Azshara guide asked for it too, with a feather hunt.
test('Horde 40-50/06: no Meeting with the Master or its feathers at Valormok (#2460)', { skip }, () => {
	const list = goals(H40('06-azshara'));
	assert.ok(!list.some(({ goal }) => goal.quest === 3381), 'A Meeting with the Master is not in the guide');
	// Azshara is unified into 50-60/02-felwood (no two-quest stub in 40-50/06), where Valormok's flight path is learnt.
	const az = goals('forever/horde/50-60/02-felwood.guide');
	assert.ok(!az.some(({ goal }) => goal.quest === 3381), 'A Meeting with the Master is not in 50-60/02 either');
	assert.ok(az.some(({ goal }) => goal.t === 'getfp' && /Valormok/.test(goal.location || goal.name || JSON.stringify(goal))), "Valormok's flight path is learnt on the unified Azshara visit");
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides;
	assert.ok(rf.skip.some((e) => e.q === 3381 && e.faction === 'Horde' && e.issue === '#2460'), 'the route fixes leave it out for the Horde');
});


// Ice's report (Discord): Witch Doctor Unbagwa's gorilla waves for Stranglethorn Fever come back to back, then Mokk,
// and were hard alone. The step that hands him the fangs (Horde 40-50/02's Grom'gol stop since the 0.4.0 audit) warns
// before it starts.
test('Horde 40-50/02: the Stranglethorn Fever waves step warns of three back-to-back gorilla waves and Mokk', { skip }, () => {
	const list = goals(H40('02-feralas'));
	const hand = list[at(list, 'turnin 349', is('turnin', 349))];
	const text = [hand.step.note, hand.step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /Careful: three waves of gorillas/, 'the Careful tip on the hand-in step');
	assert.match(text, /a friend makes it easy/, 'it says a friend makes it easy');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.at && f.at.quest === 349 && f.at.goal === 'turnin' && /three waves of gorillas/.test(f.tip || '')), 'and its record');
});


test('Horde 40-50/02: a character who knows Gadgetzan flies there instead of Freewind Post (#1976)', { skip }, () => {
	// 30-40/02 learns Gadgetzan's flight path beside the Shimmering Flats; each way to Freewind Post has its twin.
	const steps = compiled(H40('02-feralas')).steps;
	const taxi = (st, neg) => (st.when || []).some((p) => p.k === 'taxi' && !!p.neg === neg && p.name === 'Gadgetzan');
	const flies = (st, where) => st.goals.some((g) => g.t === 'fly' && g.location === where);
	const freewind = steps.filter((st) => flies(st, 'Freewind Post')).slice(0, -1); // the last one flies out of Gadgetzan
	assert.ok(freewind.length >= 5, 'the class and race ways to Freewind Post');
	for (const st of freewind) assert.ok(taxi(st, true), `${st.title}: only without Gadgetzan's flight path`);
	assert.equal(steps.filter((st) => flies(st, 'Gadgetzan') && taxi(st, false)).length, freewind.length, 'each has a Gadgetzan twin');
});


// Route feel (0.4.0 audit): flown in to Gadgetzan, the player lands beside Tran'rek, so Gadgetzan's quests come first and
// the raceway after, with no ride back into town; the Freewind Post way keeps the road order (raceway, then the town).
test('Horde 40-50/02: flown in to Gadgetzan, its quests come before the Mirage Raceway', { skip }, () => {
	const steps = compiled(H40('02-feralas')).steps;
	const taxi = (st, neg) => (st.when || []).some((p) => p.k === 'taxi' && !!p.neg === neg && p.name === 'Gadgetzan');
	const has = (t, q) => (st) => st.goals.some((g) => g.t === t && g.quest === q);
	const raceway = steps.findIndex((st) => st.title === 'Mirage Raceway');
	const landed = steps.findIndex(has('turnin', 2864));
	assert.ok(landed >= 0 && landed < raceway, 'Tran\'rek before the raceway');
	assert.ok(taxi(steps[landed], false), 'for those who flew in');
	for (const q of [992, 1690, 1707]) assert.ok(has('accept', q)(steps[landed]), `accept ${q} on landing`);
	const zf = steps.findIndex((st, i) => i < raceway && taxi(st, false) && has('accept', 2865)(st));
	assert.ok(zf > landed && (steps[zf].when || []).some((p) => p.k === 'dungeon' && !p.neg), "the Zul'Farrak pick-ups too, for its runners");
	const back = steps.findIndex((st) => st.title === 'To Gadgetzan');
	assert.ok(back > raceway && taxi(steps[back], true), 'the ride back into town is only for the Freewind Post way');
	assert.ok(steps.findIndex((st, i) => i > raceway && has('turnin', 2864)(st)) > back, 'the Freewind Post way hands in at the town after the raceway');
});


test('Horde 40-50: the steps beside the elites and level 60 roamers the danger gate reviewed warn about them (#1575)', { skip }, () => {
	// Fix round 2026-11-20: Natural Materials' logs (objective 1, west of Camp Mojache) are gathered on 06's forest walker step.
	for (const [n, quest, name] of [['02-feralas', 2975, "Ohk'zi"], ['02-feralas', 2974, 'Namida Grimtotem'], ['02-feralas', 699, 'Methuselah Crab'], ['06-azshara', '3128.1', 'Vale Screamer']]) {
		const steps = fs.readFileSync(path.join(OFFICIAL_DIR, H40(n)), 'utf8').split(/\n(?=step )/);
		const step = steps.find((t) => new RegExp(`^\\s+(kill|collect) \\d+ quest ${quest}\\b`, 'm').test(t));
		assert.ok(step, `${n}: the objective of ${quest} is in the guide`);
		const tips = step.split('\n').filter((l) => /^\s+tip /.test(l)).join(' ');
		assert.ok(tips.includes(name), `${n}: the ${quest} step names ${name}`);
	}
});


// Corrupted Sabers (Gripps, #4095): the kitten is let go at the Jadefire moonwell, and the saber it turns into
// is clicked beside Winna Hazzard at Bloodvenom Post. The `use` at the moonwell claims the quest's objective,
// so the `complete` needs Winna's place of its own: without one its arrow fell back to the moonwell while
// the player stood at Winna.
test("forever/horde/50-60/02-felwood.guide: Gripps's report: Corrupted Sabers' complete leads back to Winna Hazzard, not the moonwell (#4095)", { skip }, () => {
	const list = goals('forever/horde/50-60/02-felwood.guide');
	const use = list[at(list, 'the kitten carrier at the moonwell', (g) => g.t === 'use' && g.quest === 4506)];
	const complete = list[at(list, 'complete 4506 (Corrupted Sabers)', is('complete', 4506))];
	assert.equal(complete.step, use.step, 'one step: the moonwell, then back to Winna');
	assert.ok(located(complete), 'the complete has a place of its own');
	const winna = refData().quests[4506].objectives.find((o) => o.type === 'event');
	assert.ok(yards(complete.goal, winna) < 30, `the complete leads to Winna (${complete.goal.x},${complete.goal.y})`);
	assert.ok(yards(use.goal, complete.goal) > 300, 'the moonwell is not where the saber goes');
});


// Syrael (#575): "Collect the ghost plasma is in the wrong spot, it shows the
// same spot as for the collect the kodo bone quest above it." The Horde guide
// had a bare `complete 6134` in the Kodo Graveyard step, so it had no place
// and the step showed the bones' point; the Magrami Spectres the Crate of
// Ghost Magnets draws are in the Valley of Bones, where the report finished
// the quest (63.77,91.60). The ghosts now come on the Mannoroc Coven trip,
// and Hornizz is handed the plasm afterwards (on the second Desolace stop of
// 30-40/04-dustwallow-marsh since the 2026-11-07 Horde 30-40 re-order, after
// Melizza's escort: Bone Collector and its kodo bones are left out).

test('forever/horde/30-40/04-dustwallow-marsh.guide: Syrael\'s report (#575): Melizza runs on-level and over-level 6134 is skipped at 34.8', { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	assert.ok(list.some(({ goal }) => is('turnin', 6132)(goal)), "Melizza's escort runs on the second Desolace visit");
	assert.ok(!list.some(({ goal }) => goal.quest === 6134), '6134 (38-39 spectres beside 45 elites) is skipped at zero-grind 34.8');
});


test('Tincho on Discord (#1575), Maazias (#1925): Helcular\'s flames stay out of 29-31 Hillsbrad and run on-level at 37+ in 05-arathi', { skip }, () => {
	// Horde 30-40 v2: 553 stays out of 30-40/01 (where the 32-34 yetis were over-level) and runs at 37+ in 30-40/05.
	assert.equal(goals('forever/horde/30-40/01-hillsbrad-foothills.guide').filter(({ goal }) => goal.quest === 553).length, 0, '01-hillsbrad: no Helcular\'s flames at 30');
	assert.ok(goals('forever/horde/30-40/05-arathi-highlands.guide').some(({ goal }) => is('turnin', 553)(goal)), '05-arathi: Helcular\'s Revenge runs at 37+');
});


test('Kolbi on Discord (#1695): Helcular\'s Rod is farmed on the Foothill Caverns\' 30-32 yetis, never toured into the 32-34 cave', { skip }, () => {
	const places = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8'));
	assert.ok(places.places.some((p) => p.quest === 552 && p.objective === 1 && (p.at || p.path)), 'the point is a places.json record');
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const rod = list.filter(({ goal }) => goal.t === 'collect' && goal.quest === 552);
	assert.ok(rod.length > 0, 'the rod is farmed in the Hillsbrad guide');
	for (const { step, goal } of rod) {
		// The Cave (2248) and Ferocious (2249) Yetis stand at Hillsbrad 42-47,25-34; the 32-34 yetis north of y 14.
		assert.equal(goal.map, 1424);
		for (const p of [goal, ...(goal.spots || [])]) assert.ok(p.x >= 42 && p.x <= 47 && p.y >= 25 && p.y <= 34, `every point is in the caverns (${p.x},${p.y})`);
		const from = (goal.fromNpcs || []).map((n) => n.npc);
		assert.ok(!from.includes(2250) && !from.includes(2251), `the Mountain and Giant Yetis are not the rod's targets (${from.join(', ')})`);
		assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), /Stay in these caverns/, `"${step.title}" says to stay in the caverns`);
	}
	const rodAt = at(list, 'collect 3708', (g) => g.t === 'collect' && g.quest === 552);
	assert.ok(rodAt > at(list, 'kill 2305 (Foreman Bonds)', (g) => g.quest === 539 && g.t === 'kill' && g.npc === 2305), 'deferred after Azurelode Mine so the player is higher for the yetis');
	assert.ok(Math.abs(list[at(list, 'turnin 552', is('turnin', 552))].s - list[at(list, 'turnin 539', is('turnin', 539))].s) <= 1, 'handed in on the mine trip\'s Tarren Mill stop (Darthalia\'s hand-in a step of its own)');
});


test('Danger at the spot (#1575, #1695): the Syndicate missives fallback comes when the Syndicate are under you', { skip }, () => {
	// 32-35 Syndicate; recordings: 4 people died there at about 32. Zero-combat Valik stout (533/535) is done at 30-31;
	// the Syndicate missive fallback stays on the 38-39 visit only.
	assert.ok(!goals('forever/horde/30-40/01-hillsbrad-foothills.guide').some(({ goal }) => goal.t === 'collect' && goal.quest === 533), 'no Syndicate missive farming at 30-31');
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	const steps = list.filter(({ goal }) => goal.t === 'collect' && goal.quest === 533);
	assert.ok(steps.length > 0, 'the missive fallback is on the 38-39 visit');
	assert.ok(at(list, 'turnin 533', is('turnin', 533)) < at(list, 'accept 503', is('accept', 503)), 'Gol\'dir after it, on the same visit');
});


// #1149 (Corin's Crossing): the step's goto pointed at Nathanos's camp (26.5,74.7), far west of the town where
// Living Rot drops. The town's point lives in the seed now, so every Forge build writes it; it counts within 150 yd,
// the town's edge, where the tip sends players to fight (#4645).
test("Fitz's report (#1149): Eastern Plaguelands' Corin's Crossing step leads to the town, in the guide and its seed", () => {
	const rel = 'forever/horde/50-60/05-eastern-plaguelands.guide';
	for (const file of [path.join(OFFICIAL_DIR, rel), path.join(__dirname, '..', 'forge', 'seed', 'guides', rel)]) {
		const text = fs.readFileSync(file, 'utf8');
		const step = text.split(/\n(?=step )/).find((s) => s.startsWith("step Corin's Crossing\n"));
		assert.ok(step, `${file}: a Corin's Crossing step`);
		assert.match(step, /\n\s+goto 52\.3,58\.2 r 150 "Corin's Crossing" live\n/, `${file}: the goto is the town, reached at its edge`);
		assert.match(step, /\n\s+kill 8530 quest 5211 optional /, `${file}: the spirit kills carry Defenders of Darrowshire (#4644)`);
		assert.doesNotMatch(step, /goto 26\.5,74\.7/, `${file}: not Nathanos's camp`);
	}
});


// Flow review, Horde 40-60 (#1166): "Sea Wolf" MacKinley offers Scaring Shaky on the first Booty Bay stop; it waited for
// the next Booty Bay stop after the Bloodsail note. Stoley's Debt (minimum level 40) is taken from him with Return to
// MacKinley since the Horde 40-60 accept-level fix (2026-11-08): the route lands from Kargath at about 39.7. Fix pass
// 2026-11-20: it moved to the next step of the same Booty Bay stop, the level 40 pick-ups (`when level>=40`), with
// the Feralas & Tanaris guide's Booty Bay catch-up for anyone still under 40 there.
test('forever/horde/40-50/01-stranglethorn-vale.guide: flow re-order: Scaring Shaky on the first Booty Bay stop, Stoley\'s Debt with Return to MacKinley', { skip }, () => {
	const list = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const shaky = list[at(list, 'accept 606', is('accept', 606))];
	const stoley = list[at(list, 'accept 2872', is('accept', 2872))];
	assert.ok(shaky.s < list[at(list, 'turnin 595', is('turnin', 595))].s, 'Scaring Shaky before the Bloodsail note');
	assert.equal(stoley.s, list[at(list, 'turnin 607', is('turnin', 607))].s + 1, 'Stoley\'s Debt on the Booty Bay stop that hands MacKinley Return to MacKinley, in its level 40 step');
	assert.ok(stoley.step.when.some((p) => p.k === 'level' && p.n === 40), 'Stoley\'s Debt from level 40');
	const fer2 = goals('forever/horde/40-50/02-feralas.guide');
	// #3574: Stranglethorn Fever is a group choice, its accept the catch-up's next step, right after Stoley's Debt.
	assert.equal(fer2[at(fer2, 'accept 2872', is('accept', 2872))].s + 1, fer2[at(fer2, 'accept 348', is('accept', 348))].s, 'the catch-up offers it right before Stranglethorn Fever');
});


// Flow review, Horde 40-60 (#1166): the last loop out of Camp Mojache is one sweep west: the Writhing Deep, the Ruins
// of Isildien, Feral Scar Vale, then one Mojache stop for every hand-in. The ruins went with the Grimtotem loop and
// the hive had a Mojache return of its own; the beacon (any Feralas mob drops it) had a ride to the Forgotten Coast.
test('forever/horde/40-50/02-feralas.guide: flow re-order: Ruins of Isildien and Feral Scar Vale sweep, Writhing Deep deferred to 03 hearth (Routes v2)', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const ruins = at(list, 'kill 5236 quest 2980', (g) => g.t === 'kill' && g.quest === 2980);
	const yetis = at(list, 'collect 8973 quest 2822', (g) => g.t === 'collect' && g.item === 8973);
	const handIn = at(list, 'turnin 2980', is('turnin', 2980));
	assert.ok(ruins < yetis && yetis < handIn, 'the ruins, the yetis, then Mojache');
	assert.equal(list[at(list, 'turnin 2822', is('turnin', 2822))].s, list[handIn].s, '2822 on the same Mojache stop');
	assert.ok(!list.some(({ goal }) => goal.map === 1444 && goal.x != null && goal.x < 35), 'no ride to the Forgotten Coast');
	// Horde 40-50 v2: The Writhing Deep (7730, 7731, Stinglasher 47) runs on 40-50/03's Camp Mojache hearth at 46+.
	const f3 = goals('forever/horde/40-50/03-feralas.guide');
	assert.ok(at(f3, 'collect 18961 quest 7730', (g) => g.t === 'collect' && g.item === 18961) < at(f3, 'turnin 7730', is('turnin', 7730)), '7730 completed on 03 hearth');
});


// Flow review, Horde 40-60 (#1166): the Pool of Tears on the ride east before Misty Reed Post (it went Misty Reed,
// pool, Misty Reed); Natural Materials' minerals with the logs and the sinew with the fragments; Improved Quality
// (taken on the previous Feralas visit) done on the ride back from the harpies and handed in on the last Mojache stop.
// Fix round 2026-11-20 (Feralas in two visits): the materials and the yetis ride on 40-50/06's Feralas loop; each
// material comes on the Muisek hunt that already walks its creatures (the sinew and fragments together on the
// hippogryphs), and the yetis still come on the ride back from the harpies, before the last Mojache stop.
test('Horde Swamp and Feralas flow re-order (#1166): the Pool of Tears before Misty Reed, the Rage Scar yetis on the way back', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide'); // the swamp's second stay on 02 since the fix round (2026-11-20)
	assert.ok(at(list, 'collect 6175 quest 1424', (g) => g.t === 'collect' && g.item === 6175) < at(list, 'turnin 699', is('turnin', 699)), 'the pool before Misty Reed Post');
	const az = goals('forever/horde/40-50/06-azshara.guide');
	const stepOf = (item) => az[at(az, `collect ${item}`, (g) => g.t === 'collect' && g.item === item)].s;
	assert.equal(stepOf(9591), stepOf(9592), 'sinew and fragments on one step');
	assert.equal(stepOf(9591), stepOf(9595), 'with the hippogryphs\' Muisek');
	assert.equal(stepOf(9589), stepOf(9596), 'minerals with the sprite darters\' Muisek');
	assert.equal(stepOf(9590), stepOf(9593), 'logs with the forest walkers\' Muisek');
	const harpies = at(az, 'kill 5366 quest 3063', (g) => g.t === 'kill' && g.quest === 3063);
	const yetis = at(az, 'collect 18947 quest 7734', (g) => g.t === 'collect' && g.item === 18947);
	const turnin = at(az, 'turnin 7734', is('turnin', 7734));
	assert.ok(harpies < yetis && yetis < turnin && turnin < at(az, 'turnin 3063', is('turnin', 3063)) + 1, 'harpies, Rage Scar yetis, then Mojache');
	assert.ok(!goals('forever/horde/40-50/03-feralas.guide').some(({ goal }) => goal.quest === 7734), 'no yetis on 03');
	assert.ok(goals('forever/horde/40-50/02-feralas.guide').some(({ goal }) => is('accept', 7734)(goal)), 'Improved Quality comes from the first Feralas visit');
});


// Flow review, Horde 40-60 (#1166): Caught! is handed in at the outhouse right after its work (the guide came back to
// the dig site at the end), and the Smithing Tuyere drops from the same Steamsmiths as the Thorium Plated Daggers.
test('forever/horde/40-50/05-the-hinterlands.guide: flow re-order: Caught! on the spot, the tuyere with the daggers (Routes v2)', { skip }, () => {
	// Horde 40-50 v2: Searing Gorge I moved from 04-tanaris to 05-the-hinterlands.
	const list = goals('forever/horde/40-50/05-the-hinterlands.guide');
	const caught = list[at(list, 'turnin 4449', is('turnin', 4449))];
	assert.equal(caught.s, list[at(list, 'collect 4306 quest 4449', (g) => g.t === 'collect' && g.item === 4306 && g.quest === 4449)].s, 'handed in on the dig site step');
	assert.ok(caught.s < list[at(list, 'accept 7728', is('accept', 7728))].s, 'before Thorium Point');
	const step = (item) => list[at(list, `collect ${item}`, (g) => g.t === 'collect' && g.item === item)].s;
	assert.equal(step(18959), step(10551), 'the tuyere on the daggers step');
});


// Flow review, Horde 40-60 (#1166): Salfa stands where Timbermaw Hold's tunnel comes out; Speak to Salfa was carried
// to Everlook and back west.
test('forever/horde/50-60/03-winterspring.guide: flow re-order: Salfa where the tunnel comes out', { skip }, () => {
	const list = goals('forever/horde/50-60/03-winterspring.guide');
	const salfa = at(list, 'turnin 8465', is('turnin', 8465));
	assert.ok(salfa < at(list, 'turnin 4521', is('turnin', 4521)), 'Salfa at the tunnel mouth before riding down to Bloodvenom Post');
	// Winterfall Activity (8464: the village's Shamans and Ursas 56-58) waits for the last Winterspring loop since the
	// 0.4.0 level tidy: taken from Salfa there, not here.
	assert.ok(!list.some(({ goal }) => goal.quest === 8464), 'no Winterfall Activity at 53');
	const fw = goals('forever/horde/50-60/07-felwood.guide');
	assert.equal(fw[at(fw, 'accept 8464', is('accept', 8464))].goal.npc, 11556, 'taken from Salfa in 07');
});


// Flow review, Horde 40-60 (#1166): the flight lands in Ratchet, so Liv and Islen come first; it rode north to the
// Crossroads and back to Ratchet. Since #3265 the Crossroads crates are out of the route and Orgrimmar is flown to
// from Ratchet.
test('forever/horde/50-60/04-azshara.guide: flow re-order: Ratchet first, then Orgrimmar', { skip }, () => {
	// Ratchet (Liv and Islen) now runs before Thunder Bluff at the end of 50-60/03-winterspring so 04 flies straight TB -> Orgrimmar.
	const ws = goals('forever/horde/50-60/03-winterspring.guide');
	const tb = ws.findIndex(({ goal }) => goal.t === 'fly' && goal.location === 'Thunder Bluff');
	assert.ok(at(ws, 'turnin 4147', is('turnin', 4147)) < tb && at(ws, 'turnin 5158', is('turnin', 5158)) < tb, 'Liv and Islen in Ratchet before flying to Thunder Bluff');
	const list = goals('forever/horde/50-60/04-azshara.guide');
	assert.ok(list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Orgrimmar'), '04 flies straight to Orgrimmar');
});


// Flow review, Horde 40-60 (#1166): Corin's Crossing on the ride south from Quel'Lithien Lodge, all three hand-ins to
// Nathanos in one visit (it rode from the Marris Stead to the crossing and back); The Everlook Report at the Bulwark on
// the way in (it waited two guides for another Bulwark stop).
test('forever/horde/50-60/05-eastern-plaguelands.guide: flow re-order: Corin\'s Crossing before Nathanos, The Everlook Report at the Bulwark', { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const rot = at(list, 'collect 15447', (g) => g.t === 'collect' && g.item === 15447);
	// Since 2026-11-20 The Ranger Lord's Behest (6133, Rangers 59-60) is left out of the Horde route (one Plaguelands sweep
	// at 55-57, no later ride); To Kill With Purpose and Un-Life's Little Annoyances go in here on one visit.
	const nathanos = at(list, 'turnin 6022', is('turnin', 6022));
	assert.ok(rot < nathanos, 'Corin\'s Crossing before Nathanos');
	// Routes v2: Plaguewood (5542.3 & 6042) runs in Phase 2 at 56.1+ after Kirsta & Northridge, then hands 6042 in at Nathanos.
	assert.ok(at(list, 'turnin 6042', is('turnin', 6042)) > nathanos, 'Un-Life\'s Little Annoyances handed in at Nathanos after Plaguewood');
	assert.ok(!list.some(({ goal }) => is('accept', 6133)(goal)), 'no Rangers accept at 56');
	// Since 0.3.7 the Bulwark and Felstone Farm close 50-60/04 (fresh start: 05 opens at Light's Hope Chapel's flight).
	const az = goals('forever/horde/50-60/04-azshara.guide');
	assert.ok(at(az, 'turnin 6029', is('turnin', 6029)) < at(az, 'turnin 5229', is('turnin', 5229)), 'the Bulwark on the way to Felstone Field');
	assert.ok(!goals('forever/horde/50-60/06-silithus.guide').some(({ goal }) => is('turnin', 6029)(goal)), 'not carried to the Silithus guide');
});


// Flow review, Horde 40-60 (#1166): Chromie offers Counting Out Time on A Matter of Time's hand-in and the lockboxes are
// around her inn; it waited for a return to Chromie later in the guide.
test('forever/horde/50-60/05-eastern-plaguelands.guide: flow re-order: Counting Out Time on the first Chromie visit', { skip }, () => {
	// (2026-11-20: Andorhal and the Bulwark moved from 50-60/06 into 05's Western Plaguelands loop.)
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	assert.equal(list[at(list, 'accept 4972', is('accept', 4972))].s, list[at(list, 'turnin 4971', is('turnin', 4971))].s, 'taken on A Matter of Time\'s hand-in');
	assert.ok(at(list, 'collect 12638', (g) => g.t === 'collect' && g.item === 12638) < at(list, 'turnin 5098', is('turnin', 5098)), 'the lockboxes before the Bulwark');
});

// Final route review, 30-40 (2026-11-07): the step after the flight into Grom'gol told the player to follow the road south to
// Grom'gol.
test('forever/horde/30-40/03-stranglethorn-vale.guide: final review: no walk to Grom\'gol after the flight there', { skip }, () => {
	const steps = compiled('forever/horde/30-40/03-stranglethorn-vale.guide').steps;
	const s = steps.findIndex((st) => st.goals.some((g) => g.t === 'turnin' && g.quest === 581));
	assert.ok(s > 0, 'turnin 581 is in the guide');
	assert.doesNotMatch([].concat(steps[s].note || []).join(' '), /road south to Grom'gol/, 'the tip names where the NPC stands, not a walk to the town');
});

// Final route review, 30-40 (2026-11-07): Blackmoore's Legacy's hand-in, right after the Tarren Mill hand-ins to Keeper
// Bel'varil, told the player to head back south to Tarren Mill (on the 38-39 Alterac visit since the Horde 30-40 re-order).
test('forever/horde/30-40/05-arathi-highlands.guide: final review: no walk to Tarren Mill from Tarren Mill', { skip }, () => {
	const steps = compiled('forever/horde/30-40/05-arathi-highlands.guide').steps;
	const s = steps.findIndex((st) => st.goals.some((g) => g.t === 'turnin' && g.quest === 506));
	assert.ok(s > 0, 'turnin 506 is in the guide');
	assert.doesNotMatch([].concat(steps[s].note || []).join(' '), /back south to Tarren Mill/, 'the tip names where the NPC stands, not a walk to the town');
});

// Final route review, 30-40 (2026-11-07): Horde Desolace & Hillsbrad sent Undead Paladins to an Orgrimmar step that
// pointed at Thunder Bluff, then flew them Tarren Mill -> Undercity -> Tarren Mill for Garen Largo; Druids and Paladins
// skipped their level-30 training; Druids at 32 flew Orgrimmar -> Thunder Bluff -> Orgrimmar; the Undercity shopping
// note and the Shamans' Sepulcher trip came after the flight to Tarren Mill.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: final review: training in the cities the walk passes', { skip }, () => {
	// Since the Horde 30-40 re-order the Druids train in Thunder Bluff on the flight from Orgrimmar to Freewind Post
	// (32-33; since 2026-11-20 their training at 28 is on forever/horde/07-ashenvale's Thunder Bluff stop, so 30-40/01,
	// which starts at Camp Taurajo at 29, has none), the Paladins with Garen Largo in the Undercity on the way to
	// Tarren Mill (30) and on the way back from Arathi (32-33).
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const flies = (l, dest) => l.findIndex(({ goal }) => goal.t === 'fly' && JSON.stringify(goal).includes(dest));
	const trains = (l) => l.map((e, i) => (e.goal.t === 'train' ? i : -1)).filter((i) => i >= 0);
	const tm = (l) => flies(l, 'Tarren Mill');
	const dru = list.filter(forClass('DRUID'));
	assert.ok(flies(dru, 'Thunder Bluff') < 0, 'Druids: no Thunder Bluff detour at 29, between two training levels');
	const pal = list.filter(forClass('PALADIN'));
	assert.ok(trains(pal)[0] < tm(pal), 'Paladins: Garen Largo before the flight to Tarren Mill');
	assert.equal(pal.filter(({ goal }) => goal.t === 'fly' && JSON.stringify(goal).includes('Tarren Mill')).length, 1, 'Paladins: one flight to Tarren Mill');
	const sham = list.filter(forClass('SHAMAN'));
	assert.ok(flies(sham, 'The Sepulcher') < tm(sham), 'Shamans: the Sepulcher before Tarren Mill');
	// #1322: the Lesser Troll's Blood Elixir tip went with Elixir of Agony 515 (left out in the level tidy, 2026-11-15);
	// nothing in this guide sends you for the elixir now.
	assert.equal(list.filter(({ goal }) => goal.quest === 515).length, 0, 'no 515, so no elixir tip');
	const next = goals('forever/horde/30-40/02-thousand-needles.guide').filter(forClass('DRUID'));
	assert.ok(flies(next, 'Thunder Bluff') < flies(next, 'Freewind Post') || flies(next, 'Freewind Post') < 0, 'Druids at 32: Orgrimmar -> Thunder Bluff -> Freewind Post');
});



// Final route review, Horde 40-60: the Aged Gorilla Sinew drops from the Mistvale gorillas whose fangs Unbagwa wants,
// not on the Wild Shore; and the guide opened with a vendor step titled Booty Bay while still in Ratchet and a note
// about Tarren Mill, both carried over from the 30-40 guide's last Booty Bay stop.
test('forever/horde/40-50/01-stranglethorn-vale.guide: final review: the sinew with the gorilla fangs, no stray vendor or Tarren Mill note', { skip }, () => {
	const list = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const sinew = list[at(list, 'collect 3862', (g) => g.t === 'collect' && g.item === 3862)];
	assert.equal(sinew.s, list[at(list, 'collect 2799', (g) => g.t === 'collect' && g.item === 2799)].s, 'with the gorilla fangs');
	// The Bloodsail charts (3920) are looted on 40-50/03's Wild Shore stop since the 0.4.0 level tidy.
	assert.ok(!list.some(({ goal }) => goal.t === 'collect' && goal.item === 3920), 'not with the Bloodsail charts');
	const arrive = at(list, 'fly Booty Bay', (g) => g.t === 'fly' && /Booty Bay/.test(JSON.stringify(g)));
	assert.ok(!list.slice(0, arrive).some(({ goal }) => goal.t === 'vendor'), 'no vendor before the flight to Booty Bay (from Kargath since the Horde 30-40 re-order)');
	assert.ok(!list.some(({ goal }) => goal.t === 'note' && /Tarren Mill/.test(goal.text || goal.note || '')), 'no note about the next guide flying to Tarren Mill');
});


// Final route review, Horde 40-60: Zukk'ash Report is ready on the Orgrimmar stop after the Feralas guide, which
// passes Zilzibin Drumlore; it was carried to the Azshara guide's Orgrimmar stop. Since the 0.4.0 audit that stop opens
// 40-50/03 (the flight from Shen'dralas lands in Orgrimmar).
test('forever/horde/40-50/03-feralas.guide and 06-azshara.guide: Zukk\'ash Report handed in on 06-azshara after 03 hearth clears Stinglasher (Routes v2)', { skip }, () => {
	// Horde 40-50 v2: Stinglasher (7731, level 47) runs on 03's Camp Mojache hearth at 46+, so 7732 hands in on 06's Orgrimmar stop (03 keeps a catch-up turnin).
	const f3 = goals('forever/horde/40-50/03-feralas.guide');
	assert.ok(at(f3, 'turnin 7731', is('turnin', 7731)) < at(f3, 'accept 7732', is('accept', 7732)), '03 accepts 7732 after Stinglasher');
	const az = goals('forever/horde/40-50/06-azshara.guide');
	assert.ok(az.some(({ goal }) => is('turnin', 7732)(goal)), '06 hands in Zukk\'ash Report in Orgrimmar');
});


// Final route review, Horde 40-60: the snapper claws were an "along the way" list from the Pool of Tears; the
// snappers share the east coast's strand with the Monstrous Crawlers, so both are the coast step's work. A tip at
// Misty Reed Post said the next guide starts there, and a note about The Sunken Temple came before its accept.
test('forever/horde/40-50/03-feralas.guide: final review: the snapper claws on the coast step, no stray next-guide tip or Sunken Temple note', { skip }, () => {
	const file = 'forever/horde/40-50/02-feralas.guide'; // the coast step is on 02's swamp stay since the fix round (2026-11-20)
	const list = goals(file);
	assert.deepEqual(compiled(file).steps.filter((step) => step.along && step.goals.some((g) => [699, 1430, 1426, 1428].includes(g.quest))).map((step) => step.title), [], 'no "along the way" lists on the swamp stay');
	const claws = list[at(list, 'collect 6168', (g) => g.t === 'collect' && g.item === 6168)];
	assert.equal(claws.s, list[at(list, 'collect 6184', (g) => g.t === 'collect' && g.item === 6184)].s, 'with the crawler legs');
	assert.ok(!compiled(file).steps.some((step) => /next guide starts here/.test(step.note || '')), 'no next-guide tip mid-guide');
	assert.ok(!list.some(({ goal }) => goal.t === 'note' && /Sunken Temple/.test(goal.text || goal.note || '')), 'no Sunken Temple note');
	// Fix round 2026-11-20 (Feralas in two visits): the yetis and Jangdor's hand-in are on 06's loop; Jangdor still comes
	// on the last Mojache stop, the one after the ride back from the north-west.
	const az = goals('forever/horde/40-50/06-azshara.guide');
	const jang = at(az, 'turnin 7734', is('turnin', 7734));
	assert.equal(az[jang].s, az[at(az, 'turnin 3063', is('turnin', 3063))].s, 'Jangdor on the last Mojache stop, with Talo');
	assert.ok(at(az, 'collect 18947 quest 7734', (g) => g.t === 'collect' && g.item === 18947) < jang, 'coming in from the yetis in the north-west');
});


// Final route review, Horde 40-60: Tooga's escort ends at Steamwheedle Port, but the Noxious Lair sat between the
// escort and its hand-in (a ride from the port back west and east again); the gorge had two "along the way" lists
// (the taskmasters, slavers and golems are now killed on the ride from Thorium Point to Kalaran, where it crosses them); two tips spoke of Kargath and of the next guide.
test('forever/horde/40-50/04-tanaris.guide and 05-the-hinterlands.guide: final review: Noxious Lair before 2605/Tooga, Searing Gorge Dark Irons on 05, no along lists (Routes v2)', { skip }, () => {
	const file = 'forever/horde/40-50/04-tanaris.guide';
	const list = goals(file);
	const escort = at(list, 'accept 1560', is('accept', 1560));
	// Horde 40-50 v2: Noxious Lair (82) runs before Thistleshrub Valley (2605.1) and Tooga so 2605.1 runs at 46.8+.
	assert.ok(at(list, 'collect 8587', (g) => g.t === 'collect' && g.item === 8587) < escort, 'Noxious Lair before Tooga');
	const done = list[at(list, 'complete 1560', is('complete', 1560))].goal;
	assert.deepEqual([done.map, Math.round(done.x), Math.round(done.y)], [1446, 67, 26], 'the escort points at Torta in the port');
	const hin = goals('forever/horde/40-50/05-the-hinterlands.guide');
	const kalaran = at(hin, 'accept 3441', is('accept', 3441));
	const flaw = at(hin, 'accept 3442', is('accept', 3442));
	for (const npc of [5846, 5844]) assert.ok(at(hin, `kill ${npc}`, (g) => g.t === 'kill' && g.npc === npc) < kalaran, `${npc} on the ride from Thorium Point to Velarok`);
	assert.ok(at(hin, 'kill 5854', (g) => g.t === 'kill' && g.npc === 5854) > flaw, '5854 runs right after Flawless Flame so golems and Golem Oil share one rim loop');
	assert.deepEqual(compiled(file).steps.filter((step) => step.along).map((step) => step.title), [], 'no "along the way" lists');
	assert.ok(!compiled(file).steps.some((step) => /Kargath|next guide starts/.test(step.note || '')), 'no tip about Kargath or the next guide');
});


// Final route review, Horde 40-60: the stalkers and the scalpers were listed "along the way" ahead of the temples
// step that does them, and the Revantusk stop before the Blasted Lands said the next guide starts there.
test('forever/horde/40-50/05-the-hinterlands.guide: final review: no along lists, no next-guide tip mid-guide', { skip }, () => {
	const file = 'forever/horde/40-50/05-the-hinterlands.guide';
	assert.deepEqual(compiled(file).steps.filter((step) => step.along).map((step) => step.title), [], 'no "along the way" lists');
	const list = goals(file);
	assert.equal(list[at(list, 'kill 4466', (g) => g.t === 'kill' && g.npc === 4466)].s, list[at(list, 'kill 2926', (g) => g.t === 'kill' && g.npc === 2926)].s + 1, 'Shaol\'watha Vilebranch loop sits right beside the hills step (no along list)');
	assert.ok(!compiled(file).steps.some((step) => /next guide starts/.test(step.note || '')), 'no next-guide tip');
});


// Final route review, Horde 40-60: the Orgrimmar stop comes off the flight from Valormok but told you to take the
// zeppelin back, and the Camp Mojache stop before the muisek chain said the next guide starts there.
test('forever/horde/40-50/06-azshara.guide: final review: tips that match the way in', { skip }, () => {
	const file = 'forever/horde/40-50/06-azshara.guide';
	const steps = compiled(file).steps;
	assert.ok(!steps.some((step) => /zeppelin back to Orgrimmar/.test(step.note || '')), 'no zeppelin tip after the Valormok flight');
	assert.ok(!steps.some((step) => /next guide starts with the flight to Gadgetzan/.test(step.note || '')), 'no next-guide tip at Camp Mojache');
});


// Final route review, Horde 40-60: the flight into the Undercity lands beside Harbinger Balthazad, but the order went
// to Oran Snakewrithe first and came back; the pterrordax step carried the Gorishi hive's title and tip; two tips
// still sent you by the Grom'gol zeppelin; a note said to skip Pawn Captures Queen right before accepting it.
test('forever/horde/50-60/01-un-goro-crater.guide and 04-azshara.guide: final review: Balthazad first, tips that match the way', { skip }, () => {
	const file = 'forever/horde/50-60/01-un-goro-crater.guide';
	const list = goals(file);
	const az = goals('forever/horde/50-60/04-azshara.guide');
	assert.ok(at(az, 'accept 5094', is('accept', 5094)) < at(az, 'turnin 2782', is('turnin', 2782)), 'Balthazad before Oran on 04\'s Undercity stop');
	const scale = list[at(list, 'collect 11831', (g) => g.t === 'collect' && g.item === 11831)];
	assert.ok(!/hive/i.test(scale.step.title) && !/silithid hive/.test(scale.step.note || ''), 'the pterrordax step is not titled or tipped for the hive');
	assert.ok(!compiled(file).steps.some((step) => /Grom'gol/.test(step.note || '')), 'no Grom\'gol zeppelin in the tips');
	// Pawn Captures Queen is taken on the Gadgetzan stop before its Un'Goro loop: 50-60/05's end until 2026-11-20, now
	// the start of 50-60/06 after Mount Hyjal.
	const ep = goals('forever/horde/50-60/06-silithus.guide');
	const queen = at(ep, 'accept 4507', is('accept', 4507));
	assert.ok(!ep[queen].step.goals.some((g) => g.t === 'note' && /Skip it/.test(g.text || '')), 'no skip note beside the accept');
});


// Final route review, Horde 40-60: in from Tarren Mill at Sorrow Hill, the order rode north to Mulgris and back south
// to Marlene; Kirsta's Scarlets were an "along the way" list; the Bloodvenom flight path sat in the step for the
// optional Blood Red Key, which players without the key skip.
test('forever/horde/50-60/02-felwood.guide: final review: Marlene before Mulgris, no along list, the flight path at Bloodvenom Post', { skip }, () => {
	const file = 'forever/horde/50-60/02-felwood.guide';
	const list = goals(file);
	// Since the 0.3.6 flow pass Marlene and Chromie open 50-60/05 with the rest of Darrowshire: 02 opens at Mulgris.
	const ep = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	assert.ok(ep.some(({ goal }) => is('turnin', 5152)(goal)), 'Marlene in the Eastern Plaguelands guide');
	assert.ok(!list.some(({ goal }) => is('turnin', 5152)(goal)), 'not here');
	// Routes v2: 02-felwood is pure Kalimdor (Azshara + Felwood + Everlook yetis); Mulgris (4984) moved to 04-azshara's WPL pass.
	assert.ok(goals('forever/horde/50-60/04-azshara.guide').some(({ goal }) => is('accept', 4984)(goal)), 'Mulgris in 04-azshara');
	assert.deepEqual(compiled(file).steps.filter((step) => step.along).map((step) => step.title), [], 'no "along the way" lists');
	const fp = list[at(list, 'getfp Bloodvenom Post', (g) => g.t === 'getfp' && g.location === 'Bloodvenom Post')];
	assert.equal(fp.s, list[at(list, 'accept 6162', is('accept', 6162))].s, 'with the Bloodvenom Post quests');
	assert.ok(!fp.step.goals.some((g) => g.optional), 'not in an optional step');
});


// Final route review, Horde 40-60: Morrowgrain Research was accepted, completed and handed in on one Thunder Bluff
// step, but it wants ten Morrowgrain from an Evergreen Pouch with a ten-minute cooldown and soil the route has
// spent: optional, as on the Alliance side. The Den Watchers and owlbeasts were "along the way" lists.
test('forever/horde/50-60/03-winterspring.guide: final review: Morrowgrain optional, no along lists', { skip }, () => {
	const file = 'forever/horde/50-60/03-winterspring.guide';
	const list = goals(file);
	for (const t of ['accept', 'complete']) assert.ok(list[at(list, `${t} 3786`, is(t, 3786))].goal.optional, `${t} 3786 is optional`);
	// Morrowgrain to Thunder Bluff is handed in on the spot (#1699): its ten Morrowgrain are an optional collect.
	assert.ok(list[at(list, 'collect 11040', (g) => g.t === 'collect' && g.item === 11040 && g.count === 10)].goal.optional, 'the Morrowgrain is optional');
	assert.deepEqual(compiled(file).steps.filter((step) => step.along).map((step) => step.title), [], 'no "along the way" lists');
	const bashana = list[at(list, 'turnin 3782', is('turnin', 3782))].step;
	assert.ok(!/Gorishi/.test(bashana.note || ''), 'no Gorishi warning in Thunder Bluff');
});


// Final route review, Horde 40-60: every class flew Orgrimmar -> Bloodvenom Post -> Thunder Bluff -> Bloodvenom Post,
// though only Druids and Paladins train there (the cloth donations, carried in the bags, now go in when they are
// taken in the Winterspring guide); the Plaguebats and grubs were "along the way" lists.
test('forever/horde/50-60/05-eastern-plaguelands.guide: final review: Thunder Bluff gated to 4987/1000 or Druid/Paladin training, no along lists', { skip }, () => {
	const file = 'forever/horde/50-60/05-eastern-plaguelands.guide';
	const list = goals(file);
	const trip = list.filter(({ step }) => /Thunder Bluff/.test(step.title) && list.findIndex((e) => e.step === step) > at(list, 'turnin 5181', is('turnin', 5181)));
	assert.ok(trip.some(({ step }) => /Thunder Bluff/.test(step.title)), 'the Thunder Bluff trip is there');
	// Routes v2: non-Druid/Paladin classes only fly to Thunder Bluff while carrying 4987 (Nara Wildmane) or when 1000 is open.
	const gated = (step) => (step.when || []).some((p) => !p.neg && ((p.k === 'available' && [].concat(p.q).includes(1000)) || (p.k === 'onquest' && [].concat(p.q).some((q) => q === 1000 || q === 4987)) || p.k === 'zone'));
	for (const { step, goal } of trip) {
		for (const cls of ['WARRIOR', 'ROGUE', 'MAGE']) assert.ok(!forClass(cls)({ step, goal }) || gated(step), `${step.title}: gated for ${cls}`);
	}
	assert.deepEqual(compiled(file).steps.filter((step) => step.along).map((step) => step.title), [], 'no "along the way" lists');
	const ws = goals('forever/horde/50-60/03-winterspring.guide');
	for (const q of [7820, 7821, 7822]) assert.ok(ws[at(ws, `turnin ${q}`, is('turnin', q))].goal.direct, `${q} handed in at Rumstag on the spot`);
	assert.ok(!list.some(({ goal }) => goal.quest === 7820), 'no donation stop in this guide');
	const az = goals('forever/horde/50-60/04-azshara.guide');
	const bulwark = at(az, 'turnin 5094', is('turnin', 5094));
	const prevTravel = az.slice(0, bulwark).reverse().find(({ goal }) => goal.t !== 'note');
	assert.deepEqual([prevTravel.goal.t, prevTravel.goal.map], ['goto', 1420], 'a travel line out of the Undercity before the Bulwark (the end of 50-60/04 since 0.3.7)');
});


// Final route review, Horde 40-60: the flayer stingers were an "along the way" list; the refuge tip was cut at
// "J.D." with "Collie is inside it." on a later step; the mid-guide Bulwark stop said the next guide starts nearby.
test('forever/horde/50-60/06-silithus.guide: final review: no along list, whole tips, no next-guide tip mid-guide', { skip }, () => {
	const file = 'forever/horde/50-60/06-silithus.guide';
	const steps = compiled(file).steps;
	assert.deepEqual(steps.filter((step) => step.along).map((step) => step.title), [], 'no "along the way" lists');
	assert.ok(!steps.some((step) => /J\.D\.$|^Collie/.test(step.note || '')), 'no tip cut at J.D.');
	assert.ok(!steps.some((step) => /next guide starts/.test(step.note || '')), 'no next-guide tip');
});


// Final route review, Horde 40-60: two level top-ups in the Felwood part sent players to the Winterfall Totemics in
// Winterspring (through Timbermaw Hold and back) before Bloodvenom Post; the Winterspring top-up later does it.
test('forever/horde/50-60/07-felwood.guide: final review: no Winterspring grind while in Felwood', { skip }, () => {
	const list = goals('forever/horde/50-60/07-felwood.guide');
	assert.ok(list.some(({ goal }) => goal.t === 'train'), 'the guide reaches Moonglade for Druid training');
	assert.deepEqual(list.filter(({ goal }) => goal.t === 'level').map(({ step }) => step.title), [], 'no grind anywhere: the route reaches 60 on quests');
});


// Final route review, Horde 40-60: Prompt Potion Runner (level 16) waited for the Undercity stop at 56; the Hillsbrad
// guide takes it on its Undercity visit (#1175).
test('forever/horde/50-60/04-azshara.guide: final review: no level 16 Prompt Potion Runner at 56', { skip }, () => {
	const list = goals('forever/horde/50-60/04-azshara.guide');
	assert.ok(!list.some(({ goal }) => goal.quest === 97891), 'not in this guide');
	assert.ok(at(list, 'turnin 3568', is('turnin', 3568)) >= 0, 'the Apothecarium stop stays');
});


// Horde level tidy, round 3 (0.4.0): Kim'jael's "Missing" Equipment (5534, 6,550 XP) was left out because Eldarath
// comes before the base camp. Its rune drops from the Spitelash at the ruins' northern edge, about 800 yd south of
// Kim'jael: taken with Kim'jael Indeed!'s hand-in, the rune there, back to Kim'jael, then Ekkal on the road home.
test("forever/horde/50-60/02-felwood.guide: level tidy: Kim'jael's rune on a short ride from his camp", { skip }, () => {
	// (Azshara moved from 50-60/04 into 50-60/02, before Felwood, on 2026-11-20.)
	const list = goals('forever/horde/50-60/02-felwood.guide');
	const handin = at(list, 'turnin 3601', is('turnin', 3601));
	const accept = at(list, 'accept 5534', is('accept', 5534));
	assert.equal(list[accept].step, list[handin].step, "taken with Kim'jael Indeed!'s hand-in");
	const rune = at(list, 'collect 13815', (g) => g.t === 'collect' && g.item === 13815 && g.quest === 5534);
	const { goal } = list[rune];
	assert.ok(goal.map === 1447 && Math.abs(goal.x - 47.5) < 2 && Math.abs(goal.y - 44.5) < 2, "the Ruins of Eldarath's northern edge");
	const turnin = at(list, 'turnin 5534', is('turnin', 5534));
	assert.ok(rune < turnin, "back to Kim'jael after the rune");
	assert.ok(turnin < at(list, 'turnin 91568', is('turnin', 91568)), 'before Valormok');
});


// Horde level tidy, round 4 (0.4.0): the Blood Red Key drops only in Shadow Hold (Jaedenar Enforcers, Darkweavers,
// Warlocks, Legionnaires, Ulathek), and Arko'narin's cage stands among Legionnaires (55): 50-60/02 at 53 sent a player
// who strayed north into the cave for a hand-in. Shadow Hold is cleared later (50-60/07 at about 59.7 until 2026-11-20,
// now 50-60/05's Felwood stop at about 56.4): the key is taken and handed in there, after A Final Blow's bosses and
// before Greta.
test('Horde Felwood: A Strange Red Key on the later Shadow Hold visit, not at 53', { skip }, () => {
	const early = goals('forever/horde/50-60/02-felwood.guide');
	assert.ok(!early.some(({ goal }) => goal.quest === 5202), '02 (about 53) never sends you to the cage');
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const take = at(list, 'accept 5202', is('accept', 5202));
	const cage = at(list, 'turnin 5202', is('turnin', 5202));
	assert.ok(list[take].step.when.some((p) => p.k === 'has'), 'only with the key');
	assert.ok(list[cage].step.when.some((p) => p.k === 'onquest'), 'the cage only with the quest');
	assert.ok(at(list, 'kill 9860', (g) => g.t === 'kill' && g.npc === 9860) < take, 'after the Shadow Hold bosses');
	assert.ok(take < cage && cage < at(list, 'turnin 5242', is('turnin', 5242)), 'handed in before the ride back to Greta');
});


// Horde 50-60 audit (0.4.0): Venom Bottles (2933, level 43) was handed in to Apothecary Lydon at about 52.4, which gives
// 20% of its experience (about 720 XP), and the flight from Kargath landed at Tarren Mill only for it. It is out of
// the route (taken in neither guide); the flight from Kargath goes straight to the Undercity.
test('forever/horde/50-60/04-azshara.guide: no Tarren Mill landing for Venom Bottles, Kargath flies south to Stonard then Undercity', { skip }, () => {
	const list = goals('forever/horde/50-60/04-azshara.guide');
	assert.ok(!list.some(({ goal }) => goal.quest === 2933), 'no Venom Bottles');
	assert.ok(!list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Tarren Mill'), 'no flight to Tarren Mill');
	const kargath = at(list, 'turnin 3822 at Kargath', is('turnin', 3822));
	const after = list.slice(kargath).filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
	assert.deepEqual(after, ['Stonard', 'Undercity'], 'Kargath flies to Stonard for Swamp/Blasted Lands, then straight to the Undercity');
});


// #3123 (Zack): sent through Blackrock Mountain to learn Flame Crest's flight path he already had. The walk into the
// mountain is for a character without it; one who has it goes on to Flame Crest by the travel planner's way. The
// Velarok steps before it, Overmaster Pyron and Blackrock Depths inside keep their own conditions.
test('forever/horde/50-60/04-azshara.guide: the walk through Blackrock Mountain is only for a character without Flame Crest\'s flight path (#3123)', { skip }, () => {
	const steps = compiled('forever/horde/50-60/04-azshara.guide').steps;
	const into = steps.find((st) => st.goals.some((g) => g.t === 'goto' && /Bridge into Blackrock Mountain/.test(g.label || g.text || '')));
	assert.ok(into, 'the walk into the mountain');
	assert.ok((into.when || []).some((p) => p.k === 'taxi' && p.neg && /Flame Crest/.test(p.name || p.location || '')), 'only without Flame Crest\'s flight path');
	const crest = steps.find((st) => st.goals.some((g) => g.t === 'getfp' && /Flame Crest/.test(g.location || g.name || '')));
	assert.ok(crest && !(crest.when || []).some((p) => p.k === 'taxi'), 'Flame Crest\'s own step is for everyone');
});


// Horde 50-60 audit (0.4.0), travel sweep of the Hearthstone binds: Winterspring bound at Everlook and no step hearthed
// back there; the guide leaves Everlook by flight for Camp Mojache, which the Gadgetzan bind (set in the Azshara guide
// at 50 and still in force) makes about 5 minutes shorter (Hearthstone to Gadgetzan, then the flight), and dropping it
// changes nothing outside the guide. The Orgrimmar bind of the next guide stays (its hearth from Valormok). Since the
// 2026-11-20 round the guide reaches Camp Mojache by the flight from Bloodvenom Post after Felwood; the check that
// Winterspring binds nowhere still holds.
test('forever/horde/50-60/03-winterspring.guide: no Everlook bind, Orgrimmar stays bound for the next guide', { skip }, () => {
	assert.ok(!goals('forever/horde/50-60/03-winterspring.guide').some(({ goal }) => goal.t === 'sethome'), 'no bind in the Winterspring guide');
	assert.ok(goals('forever/horde/50-60/04-azshara.guide').some(({ goal }) => goal.t === 'sethome' && goal.location === 'Orgrimmar'), 'Orgrimmar is still bound in the Azshara guide');
	assert.ok(goals('forever/horde/40-50/06-azshara.guide').some(({ goal }) => goal.t === 'sethome' && goal.location === 'Gadgetzan'), 'the Gadgetzan bind it relies on');
});


// Horde 50-60 audit (0.4.0), travel sweep: after the Plaguelands loop the guide flew Light's Hope Chapel -> the Undercity
// and took the zeppelin to Orgrimmar. With the Orgrimmar bind from the Azshara guide kept (no chapel bind), the
// Hearthstone lands at the Orgrimmar flight master instead: about 4 minutes less for every class but Mage. A Mage
// teleports to Orgrimmar anyway and would lose the chapel's two hearths, so only Mages bind at the chapel.
test('forever/horde/50-60/05-eastern-plaguelands.guide: only Mages bind at Light\'s Hope, the rest hearth to Orgrimmar after Carlin', { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const binds = list.filter(({ goal }) => goal.t === 'sethome');
	assert.equal(binds.length, 1, 'one bind line');
	assert.equal(binds[0].goal.location, "Light's Hope Chapel");
	for (const cls of ['WARRIOR', 'DRUID', 'PALADIN', 'ROGUE']) assert.ok(!forClass(cls)(binds[0]), `no chapel bind for ${cls}`);
	assert.ok(forClass('MAGE')(binds[0]), 'Mages bind at the chapel');
	const carlin = at(list, 'turnin 5211', is('turnin', 5211));
	const flight = list.findIndex((e, i) => i > carlin && e.goal.t === 'fly');
	assert.ok(['Bloodvenom Post', 'Thunder Bluff'].includes(list[flight].goal.location), 'the next flight leaves from Orgrimmar');
	assert.ok(!list.slice(carlin, flight).some(({ goal }) => goal.t === 'goto' && goal.text === 'Zeppelin to Orgrimmar'), 'no zeppelin');
	assert.ok(!list.some(({ goal }) => goal.t === 'fly' && goal.location === 'Undercity'), 'no flight to the Undercity');
});


// Horde 50-60 audit (0.4.0): Winterfall Activity (8464) is complete at the end of the Winterspring guide and waited for
// the Felwood guide (about 59.7); Salfa stands where Timbermaw Hold's tunnel comes out into Winterspring, which the
// Eastern Plaguelands guide rides out of from Moonglade to Donova Snowden. Handed in there, three levels earlier.
// Since the 0.4.0 level tidy (the village's Shamans and Ursas are 56-58, over the Winterspring guide's 55) Winterfall
// Activity is taken, worked and handed in on the last guide's Winterspring loop (about 59.7): nothing is carried.
test('forever/horde/50-60/07-felwood.guide: Winterfall Activity on the last Winterspring loop, Salfa to Salfa', { skip }, () => {
	for (const n of ['03-winterspring', '05-eastern-plaguelands']) assert.ok(!goals(`forever/horde/50-60/${n}.guide`).some(({ goal }) => goal.quest === 8464), `no Winterfall Activity in ${n}`);
	const fw = goals('forever/horde/50-60/07-felwood.guide');
	const take = at(fw, 'accept 8464', is('accept', 8464));
	const village = at(fw, 'kill 8464', (g) => g.t === 'kill' && g.quest === 8464);
	const hand = at(fw, 'turnin 8464', is('turnin', 8464));
	assert.ok(take < village && village < hand, 'Salfa, the village, Salfa');
	assert.equal(fw[hand].goal.npc, 11556, 'Salfa');
	assert.ok(hand < at(fw, 'turnin 8469', (g) => g.t === 'turnin' && g.quest === 8469), 'Beads for Salfa after it (8469 needs it handed in)');
});



// Danger at the spot (#1575), Horde 50-60 (0.4.0 base): three goals sent the arrow among elites well above the route.
// Each arrow now points where the objective's mobs stand clear of them, and the step names them.
test('Horde 50-60: arrows away from the Blackmaw Thrall, the Hailspite and the Ancient Irontree Walkers, with a warning (#1575)', { skip }, () => {
	for (const [file, quest, oi, x, y, mob] of [
		['forever/horde/50-60/02-felwood.guide', 3505, 2, 56.2, 29.9, /Blackmaw Thrall/], // Azshara in 02 since 2026-11-20
		['forever/horde/50-60/05-eastern-plaguelands.guide', 4741, 1, 64.9, 17.8, /Hailspite/],
		['forever/horde/50-60/07-felwood.guide', 5086, 1, 50.6, 22.4, /Ancient Irontree Walkers/],
	]) {
		const list = goals(file);
		const e = list[at(list, `${quest}.${oi}`, (g) => (g.t === 'kill' || g.t === 'collect') && g.quest === quest && g.oi === oi)];
		assert.deepEqual([e.goal.x, e.goal.y], [x, y], `${file}: ${quest}.${oi} points clear of the elites`);
		assert.match([e.step.note, e.step.tip].flat().filter(Boolean).join(' '), mob, `${file}: the step names them`);
	}
});


// Horde 50-60 audit (0.4.0): class ranks come only at even levels (training.json: 50, 52, ..., 60 for every class).
// Several training stops came where the route has no new rank: Orgrimmar at about 53.3 (with the Druids sent to Mulgore
// and the Paladins to Brill, a level after the Undercity's 52), a second Orgrimmar training 20 minutes after the
// first in the Azshara guide, and the Druids' Moonglade training right after their Thunder Bluff one (gone: the
// guide ends below 58; the Felwood guide's Moonglade stop trains them). The other stops now hold only from the next rank's level, so a player above the model still trains there; and the Plaguelands guide
// trains Warriors to Warlocks on its way through Orgrimmar at about 56.6 instead of two levels later.
test('Horde 50-60: training stops hold only from the level of the next class rank', { skip }, () => {
	const gate = (e) => ((e.step.when || []).find((p) => p.k === 'level') || {});
	const trains = (file) => goals(file).filter(({ goal }) => goal.t === 'train' && goal.class);
	for (const e of trains('forever/horde/50-60/02-felwood.guide')) assert.ok(gate(e).n >= 54, `02 ${e.step.title}: from 54`);
	// (2026-11-20: Azshara moved into 50-60/02 before Felwood; 04 now reaches Orgrimmar from the Crossroads at about 54.9.)
	const az = trains('forever/horde/50-60/04-azshara.guide');
	assert.ok(!(az[0].step.when || []).some((p) => p.k === 'level'), '04: the first Orgrimmar training stays for everyone (54)');
	for (const e of az.slice(1)) assert.ok(gate(e).n >= 56, `04 ${e.step.title}: from 56`);
	const epl = trains('forever/horde/50-60/05-eastern-plaguelands.guide');
	const org = epl.find((e) => forClass('WARRIOR')(e));
	assert.ok(org && gate(org).n === 56, '05: Warriors to Warlocks train in Orgrimmar from 56');
	assert.ok(!epl.some((e) => forClass('DRUID')(e) && !forClass('PALADIN')(e)), '05: no second Druid training in Moonglade (Thunder Bluff trained 56; 58 comes in the Felwood guide\'s Moonglade stop)');
});


// Final route review, Horde 40-60: each race learns to ride where the route already passes its trainer's city:
// Trolls from the Orgrimmar stop (not a flight and boat from Stonard to Durotar and back), Undead on the next
// guide's Undercity stop (not Gadgetzan -> Orgrimmar -> Brill -> Gadgetzan), Taurens, Druids, Paladins and Warlocks
// from Orgrimmar on the way out (not a flight back from Gadgetzan).
test('forever/horde/40-50: final review: riding at 40 and class trips where the route already passes', { skip }, () => {
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	// Since the 0.4.0 audit every race may learn to ride from the Grom'gol stop at about 41, by zeppelin, before the
	// Riverglades; still never from the Swamp of Sorrows.
	const swamp = at(stv, 'Into the Swamp of Sorrows', is('accept', 1389));
	assert.ok(!stv.slice(swamp).some(({ goal }) => goal.t === 'train' && goal.npc === 7953), 'no Troll riding trip from the Swamp of Sorrows');
	const fer = goals('forever/horde/40-50/02-feralas.guide');
	const gadgetzan = at(fer, 'getfp Gadgetzan', (g) => g.t === 'getfp' && g.location === 'Gadgetzan');
	for (const [what, pred] of [['Troll riding', (g) => g.t === 'train' && g.npc === 7953], ['Tauren riding', (g) => g.t === 'train' && g.npc === 3690], ['the Felsteed', is('turnin', 3631)]]) {
		assert.ok(at(fer, what, pred) < gadgetzan, `${what} before Gadgetzan`);
	}
	assert.deepEqual(fer.slice(gadgetzan).filter(({ goal }) => goal.t === 'fly' && /Thunder Bluff|Ratchet/.test(goal.location || goal.text || '')).map(({ step }) => step.title), [], 'no flight back from Gadgetzan to Thunder Bluff or Ratchet');
	// Horde 40-60 route rework: 02 flies Stonard -> Grom'gol -> zeppelin Undercity (~6m faster than the 4-hop flight)
	// and takes Undead riding on that Undercity stop before the Orgrimmar zeppelin.
	const ride = at(fer, 'Undead riding', (g) => g.t === 'train' && g.npc === 4773);
	assert.ok(at(fer, 'accept 232', is('accept', 232)) < ride && ride < at(fer, 'Zeppelin to Orgrimmar', (g) => g.t === 'goto' && /Orgrimmar/.test(g.text || '')) && ride < gadgetzan, 'Undead ride from the Undercity stop');
});


// Final route review, Horde 40-60: Cortello's Riddle's scroll lies on the Bloodsail ships (crews 42-45) at level 41:
// optional, its later parts only with the part before. The Gorishi Hive Queen is not elite in Forever (Fitz, in game):
// no elite warning on Pawn Captures Queen.
test('forever/horde/40-50: final review: Cortello\'s Riddle optional, no elite warning for the Hive Queen', { skip }, () => {
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	// Since the 0.4.0 audit the scroll is a group step (`when group 624`: decks of 42-45 pirates, captains 45-48).
	assert.ok((stv[at(stv, 'accept 624', is('accept', 624))].step.when || []).some((p) => p.k === 'group' && !p.neg), '624 a group step');
	// Fix round 2026-11-20: the Soggy Scroll (625) is on 02's swamp stay, the Musty Scroll (626) still on 03's Dustwallow loop.
	for (const [q, pre, n] of [[625, 624, '02'], [626, 625, '03']]) {
		const fer = goals(`forever/horde/40-50/${n}-feralas.guide`);
		const a = fer[at(fer, `accept ${q}`, is('accept', q))];
		assert.ok(a.goal.optional && a.step.when.some((p) => p.k === 'onquest' && p.q.includes(pre)), `${q} only with ${pre}`);
	}
	const sil = goals('forever/horde/50-60/06-silithus.guide');
	assert.doesNotMatch(sil[at(sil, 'use 11833', (g) => g.t === 'use' && g.item === 11833)].step.note || '', /elite/);
});


// --- Horde 40-60 (0.3.7): the written grind sits on mobs a quest in the log still needs, so the kills count twice
// (a player's report from Stranglethorn: "grind on Lashtail Raptor" with Raptor Hunting open). The top-ups that stood
// on mobs no open quest wanted are folded into the quest step whose kills they were next to, where those mobs give at
// least as much experience; the last one before 60 moves to mobs of the player's level.
test('Horde 40-60: grind steps sit on mobs an open quest needs', { skip }, () => {
	// (The level 53.02 top-up on the Diseased Grizzlies, 55-56, is a stand-alone one to 53 on the Carrion Lurkers,
	// 52-53, on the way to Mulgris before them: the danger gate's grind rule, #2207, wants a camp at most a level over
	// the player, and the quest mobs nearby, the wolves (53-54) and the bears, are both higher.)
	// (2026-11-20, Horde 50-60 flow: Un'Goro's top-up to 51 and Felwood's to 54 and 55 are gone: the model enters
	// Un'Goro at 51.4, and Azshara's quests now come before Felwood in place of the Felwood grinding. No written grind
	// is left in those guides, so there is nothing to pin here; the last top-up, to 59.9, is checked below.)
	const cases = [];
	for (const [guide, lv, work, what, line] of cases) {
		assert.ok(goals(guide).some(({ step, goal }) => goal.t === 'level' && goal.level === lv && step.goals.some(work)), `${guide}: the level ${lv} grind is in the step for ${what}`);
		// the grind policy: a written grind offers the dungeons at its level, in the quest step too
		assert.match(stepTips(guide, line).join(' '), /Or, with a group, run the [A-Z][^.]* dungeon( \([A-Za-z ]+\))? instead\./, `${guide}: ${what} offers a dungeon`);
	}
	const fel = goals('forever/horde/50-60/02-felwood.guide');
	for (const lv of [[53, 0.2], [54, 0.1], [54, 0.45]]) {
		assert.ok(!fel.some(({ step, goal }) => goal.t === 'level' && goal.level === lv[0] && Math.abs((goal.frac || 0) - lv[1]) < 1e-6 && !step.goals.some((g) => g.quest)), `no stand-alone ${lv[0] + lv[1]} top-up on mobs no quest wants`);
	}
	// The 2026-12-11 route rework removed the closing 59.72 grind in 07-felwood (Horde now reaches 60 on quests).
	const end = goals('forever/horde/50-60/07-felwood.guide');
	assert.ok(!end.some(({ goal }) => goal.t === 'level'), 'no closing grind in 07-felwood');
});


// --- Horde 40-60 flow pass (0.3.7, Fitz: "none of this running past quest givers"): a giver or ender the route walks
// past (the flow audit's walked-past list) is visited then, not on a later trip.
test('Horde 40-60 flow pass: givers and enders are visited when the route passes them', { skip }, () => {
	const H = (g) => `forever/horde/${g}.guide`;
	const before = (g, a, b, why) => {
		const list = goals(H(g));
		assert.ok(at(list, `${a[0]} ${a[1]}`, is(a[0], a[1])) < at(list, `${b[0]} ${b[1]}`, (x) => x.t === b[0] && (x.quest === b[1] || x.item === b[1])), `${g}: ${a.join(' ')} before ${b.join(' ')} (${why})`);
	};
	// Horde 40-50 v2: Speaking with Gan'zulah (586, Ana'thek 45) -> 588 -> 589 and Booty Bay finale (580, 608) run on 40-50/05 at 49+.
	const hin = goals(H('40-50/05-the-hinterlands'));
	assert.equal(hin[at(hin, 'accept 588', is('accept', 588))].s, hin[at(hin, 'turnin 586', is('turnin', 586))].s, "The Fate of Yenniku at the cauldron with 586's hand-in");
	assert.ok(hin.some(({ goal }) => goal.t === 'turnin' && goal.quest === 588), '588 handed in in Stranglethorn finale on 05');
	assert.ok(!goals(H('40-50/06-azshara')).some(({ goal }) => goal.quest === 588), 'no Fate of Yenniku stop left in 06');
	const az = goals(H('40-50/06-azshara'));
	assert.equal(hin[at(hin, 'turnin 580', is('turnin', 580))].s, hin[at(hin, 'accept 608', is('accept', 608))].s, "Whiskey Slim on the Booty Bay stop on 05");
	// Since 2026-11-20 the Marshal's Refuge landing opens 50-60/06 after Mount Hyjal (Gadgetzan, then Linken and J.D.
	// Collie, then Valor's Rest), and Lost! is taken on 50-60/01's refuge stop between the two loops.
	const epl = goals(H('50-60/06-silithus'));
	const refuge = epl[at(epl, 'turnin 3914', is('turnin', 3914))].s;
	// Beware of Pterrordax: its Pterrordax (50-52) on the crater's first loop, its Frenzied Pterrordax (51-54) on the
	// pylon loop at about 52 since the 0.4.0 level tidy, handed in to Spraggle with J.D. Collie's pylons.
	const ug = goals(H('50-60/01-un-goro-crater'));
	assert.ok(at(ug, 'accept 4501', is('accept', 4501)) < at(ug, 'turnin 4501', is('turnin', 4501)), 'Beware of Pterrordax in 50-60/01');
	assert.ok(at(ug, 'turnin 4285', is('turnin', 4285)) - at(ug, 'kill 9167', (x) => x.t === 'kill' && x.quest === 4501) > 0, 'the Frenzied Pterrordax before the pylons\' hand-in');
	assert.equal(ug[at(ug, 'turnin 4501', is('turnin', 4501))].s, ug[at(ug, 'turnin 4285', is('turnin', 4285))].s, "with J.D. Collie's pylons");
	for (const n of ['50-60/05-eastern-plaguelands', '50-60/06-silithus']) assert.ok(!goals(H(n)).some(({ goal }) => goal.quest === 4501), `no Beware of Pterrordax in ${n}`);
	const ug4492 = at(ug, 'accept 4492', is('accept', 4492));
	assert.ok(ug4492 >= 0 && ug4492 < at(ug, 'turnin 4491', is('turnin', 4491)), 'Lost! on the Un\'Goro guide, Ringo at the end of loop 2');
	assert.ok(refuge < epl[at(epl, 'turnin 1124', is('turnin', 1124))].s, "Linken's Sword to Linken on the landing before Valor's Rest");
	// The rest of the flow pass (Routes v2: 589 and Searing Gorge run on 05-the-hinterlands).
	assert.equal(hin[at(hin, 'accept 589', is('accept', 589))].s, hin[at(hin, 'turnin 588', is('turnin', 588))].s, "The Singing Crystals with The Fate of Yenniku");
	assert.ok(at(hin, 'collect 3911 quest 589', (x) => x.t === 'collect' && x.quest === 589) < at(hin, 'turnin 589', is('turnin', 589)), 'the basilisks handed in at Grom\'gol at the end of 05');
	assert.ok(!az.some(({ goal }) => goal.quest === 589), 'no Singing Crystals left in 06');
	before('40-50/04-tanaris', ['accept', 5863], ['turnin', 992], 'Gadgetzan on landing, before Sandsorrow Watch');
	before('40-50/05-the-hinterlands', ['turnin', 3442], ['turnin', 7729], 'Velarok on the way back north to Thorium Point');
	// Routes v2: Everlook's yetis (3783) close 50-60/02, well before the Frostfire camps (5082) on 50-60/04's 54+ opener.
	assert.ok(goals(H('50-60/02-felwood')).some(({ goal }) => is('turnin', 3783)(goal)), 'Everlook yetis done in 02-felwood');
	assert.ok(goals(H('50-60/04-azshara')).some(({ goal }) => is('turnin', 5082)(goal)), 'Frostfire camps done in 04-azshara at 54+');
	assert.ok(!goals(H('50-60/03-winterspring')).some(({ goal }) => goal.quest === 6603), "no Everlook pointer to Donova");
	// Since 2026-11-20 the Bulwark, Kirsta and the Northridge Scarlets are on 50-60/05's Plaguelands sweep.
	const wpl = goals(H('50-60/05-eastern-plaguelands'));
	const barrel = at(wpl, 'turnin 5902', is('turnin', 5902));
	// Kirsta's Scarlets (6004): the barrel goes into the lumber mill on that trip, still before Radley's hand-in to
	// Kirsta (the flow audit's backtrack to the mill after Radley is gone).
	assert.equal(wpl[barrel].s, wpl[at(wpl, 'kill 6004', (x) => x.t === 'kill' && x.quest === 6004)].s, 'the termite barrel on the Northridge Scarlet trip');
	assert.ok(barrel < at(wpl, 'turnin 6023', is('turnin', 6023)), 'before Radley goes back to Kirsta');
	assert.ok(Math.abs(wpl[at(wpl, 'turnin 6390', is('turnin', 6390))].s - wpl[at(wpl, 'turnin 5236', is('turnin', 5236))].s) <= 1, 'Mickey on the next Bulwark stop (right beside optional 5236)');
	assert.ok(!wpl.some(({ goal }) => goal.quest === 6024), "no Hameya's Plea (Hameya 60 among Mossflayers 57-59) on the sweep");
	const sil = goals(H('50-60/06-silithus'));
	// Encrypted Twilight Texts: one source says they drop without the quest, the item data marks them quest items, and no
	// recording settles it: the guide asks for them only once Secret Communication is in the log (safe either way).
	const accept8318 = at(sil, 'accept 8318', is('accept', 8318));
	for (const [i, e] of sil.entries()) {
		if (e.goal.t === 'collect' && e.goal.item === 20404) assert.ok(i > accept8318 && (e.goal.quest || (e.step.when || []).length), `Encrypted Twilight Texts collected after ${8318} and gated (step ${e.s})`);
	}
	assert.ok(at(sil, 'turnin 8318', is('turnin', 8318)) > accept8318, 'Bor Wildmane hand-in after the accept');
	assert.ok(!compiled(H('40-50/04-tanaris')).steps.some((step) => /Kalaran/.test(step.title)), "NPC 8479 is Velarok Windblade in Forever's data");
});


// --- Every guide stands on its own (Fitz, 2026-11-08), Horde 40-60 (0.3.7): a player loading a guide at its level
// with no quest from our earlier guides meets no blocked accept in its first steps. The fixes: a later stop at the
// same giver, a cheap feeder at the hub the guide opens in, or the guide boundary moved to a self-contained hub.
test('Horde 40-60 fresh start: the guides open at hubs that stand on their own', { skip }, () => {
	const H = (g) => `forever/horde/${g}.guide`;
	const g = (n) => goals(H(n));
	const stv = g('40-50/01-stranglethorn-vale');
	// Horde 40-50 v2: Split Bone Necklace (598) is taken at Grom'gol after 596 turns in (584 defers to 02-feralas at 42+).
	const necklace = stv.filter(({ goal }) => is('accept', 598)(goal));
	assert.ok(necklace.length >= 1, 'Split Bone Necklace taken at Grom\'gol');
	// Horde 0.4.0 audit (round 2): Kebok offers the tusks on the first Booty Bay stop to a player who handed in Bloodscalp
	// Ears (the route's players); the second stop keeps it for one who starts here.
	const tusks = stv.filter(({ goal }) => is('accept', 209)(goal));
	assert.equal(tusks.at(-1).s, stv[at(stv, 'turnin 600', is('turnin', 600))].s, 'Skullsplitter Tusks on the second Booty Bay stop');
	assert.ok(tusks.slice(0, -1).every(({ step }) => (step.when || []).some((p) => p.k === 'turnedin' && [p.q].flat().includes(189))), 'an earlier take only after Bloodscalp Ears');
	const fer = g('40-50/02-feralas'); // Dar's quests on 02's Stonard landing since the fix round (2026-11-20)
	assert.ok(at(fer, 'accept 698', is('accept', 698)) < at(fer, 'turnin 698', is('turnin', 698)), "Dar's quests on the Stonard landing");
	// (2026-11-20: Azshara moved from 50-60/04 into 50-60/02.)
	const az = g('50-60/02-felwood');
	assert.ok(!az.some(({ goal }) => goal.quest === 3504), '#2390: Betrayed starts at Ag\'tor (3505); Belgrom no longer offers 3504');
	assert.ok(at(az, 'accept 3505', is('accept', 3505)) < at(az, 'turnin 3505', is('turnin', 3505)), '#2390: 3505 taken at Ag\'tor before the base camp');
	const barrens = g('50-60/04-azshara');
	assert.equal(barrens[barrens.length - 1].goal.quest, 5051, 'the Bulwark and Felstone Farm close the Barrens guide');
	// Since 2026-11-20 the Eastern Plaguelands guide opens at the Bulwark, next to Felstone Farm where 04 ends, with the
	// Western Plaguelands cauldrons; Light's Hope Chapel's flight path is still the first it learns.
	const epl = g('50-60/05-eastern-plaguelands');
	assert.equal(epl.find(({ goal }) => goal.t === 'getfp').goal.location, "Light's Hope Chapel", "the Eastern Plaguelands guide learns Light's Hope Chapel's flight path");
	assert.ok(epl.findIndex(({ goal }) => goal.t === 'accept' && goal.quest === 5542) < epl.findIndex(({ goal }) => goal.t === 'getfp'), "Tirion's hunts on the ride east (where their work is), before the chapel");
	const six = g('50-60/06-silithus');
	assert.equal(six.find(({ goal }) => goal.t === 'fly').goal.location || six.find(({ goal }) => goal.t === 'fly').goal.to, 'Gadgetzan', 'Silithus opens with the flight from Everlook to Gadgetzan after Mount Hyjal');
	assert.ok(six.some(({ goal }) => is('accept', 8277)(goal)), 'Cenarion Hold is still in it');
	const fel = g('50-60/02-felwood');
	assert.ok(!fel.some(({ goal }) => [5402, 5403].includes(goal.quest)), "no Alliance Scourgestone turn-ins at Chillwind Camp");
	for (const q of [5202, 5203, 5204, 5385]) assert.ok(fel.filter(({ goal }) => goal.quest === q).every(({ step }) => (step.when || []).length), `${q}: only for players with the key`);
});


// Etienne (#3656): Mudsprocket's Wyrmbog quests (Whelps are the Worst!, Dragon Scales, Post Burnt Tails, Active
// Ingredient) were in the Alliance guide only; the Horde Dustwallow visit walked the same bog. They are taken and
// handed in at Mudsprocket around the Dragonmurk step, before the ride back to Brackenwall.
test('Horde Dustwallow (#3656): Mudsprocket\'s three Wyrmbog quests ride with the Dragonmurk', { skip }, () => {
	const list = goals('forever/horde/40-50/03-feralas.guide');
	const murk = list.find(({ step }) => step.title.startsWith('The Dragonmurk')).s;
	for (const q of [98205, 98215, 98231]) {
		assert.ok(list[at(list, `accept ${q}`, is('accept', q))].s < murk, `${q} taken before the Dragonmurk`);
		const hand = list[at(list, `turnin ${q}`, is('turnin', q))].s;
		assert.ok(hand > murk && hand < list.find(({ step, s }) => s > murk && step.title === 'Brackenwall Village').s, `${q} handed in before Brackenwall`);
	}
});


test('The Hinterlands (Horde 48): Thorium Point flies straight to Tarren Mill, no stop at Hammerfall (#1191)', { skip }, () => {
	const list = goals('forever/horde/40-50/05-the-hinterlands.guide');
	const flights = list.filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
	assert.equal(flights[0], 'Tarren Mill');
	assert.ok(!flights.includes('Hammerfall'));
});


test('Eastern Plaguelands (Horde 55): Orgrimmar flies through Thunder Bluff to Valormok, not through Bloodvenom Post (#1191)', { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	// Routes v2: every class carrying 4987 (and Druids/Paladins training) flies Orgrimmar -> Thunder Bluff -> Valormok (3564) -> Felwood.
	const catchUp = ({ step }) => (step.when || []).some((p) => !p.neg && p.k === 'available' && [].concat(p.q).includes(1000));
	for (const cls of ['DRUID', 'PALADIN', 'MAGE']) {
		const flights = list.filter(forClass(cls)).filter((e) => !catchUp(e)).filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
		const from = flights.lastIndexOf("Light's Hope Chapel");
		const after = flights.slice(from + 1);
		assert.ok(after.includes('Thunder Bluff') && after.includes('Valormok'), `${cls}: ${flights.join(', ')}`);
		assert.ok(after.indexOf('Thunder Bluff') < after.indexOf('Valormok'), `${cls}: Thunder Bluff before Valormok (${after.join(', ')})`);
		assert.ok(!after.slice(0, after.indexOf('Valormok')).includes('Bloodvenom Post'), `${cls}: no Bloodvenom Post hop before Valormok`);
	}
});


// Since the Horde 30-40 re-order Desolace is entered at 33 from the Shimmering Flats (30-40/02-thousand-needles).
test('Desolace (Horde 33): a Shaman flies from Freewind Post straight to Sun Rock Retreat, not back to Orgrimmar first (#1191)', { skip }, () => {
	const list = goals('forever/horde/30-40/02-thousand-needles.guide').filter(forClass('SHAMAN'));
	const flights = list.filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
	// Since the 0.4.0 audit (#1976) the raceway visit ends with a flight from Gadgetzan back to Freewind Post: the
	// flight after the last one into Freewind Post goes on to Sun Rock Retreat.
	const at = flights.lastIndexOf('Freewind Post');
	assert.ok(at >= 0, flights.join(', '));
	assert.equal(flights[at + 1], 'Sun Rock Retreat', flights.join(', '));
	assert.ok(!flights.slice(at + 1).includes('Orgrimmar') || flights.indexOf('Sun Rock Retreat', at) < flights.indexOf('Orgrimmar', at), flights.join(', '));
});


// --- Horde 30-40 re-order (2026-11-07, the 30-40 review: 379 minutes of grind in Desolace &
// Hillsbrad and 310 in Stranglethorn, a top-up to 32.2 at Sargeron right after arriving at 30). The
// zones in the order their quest levels fit: Hillsbrad and a first
// Arathi visit 30-32, the Shimmering Flats and Desolace's 33-36 quests 32-34, Stranglethorn, Dustwallow
// with a short second Desolace stop for its 38-40 quests, Alterac and Arathi, the Badlands, then the
// flight to Booty Bay for 40-50. Martek the Exiled is taken once Hardened Shells is in (the game's
// prerequisites), and Stolen Freewind Supplies goes with Stop the Screeching.
const H3040 = ['01-hillsbrad-foothills', '02-thousand-needles', '03-stranglethorn-vale', '04-dustwallow-marsh', '05-arathi-highlands', '06-badlands'].map((n) => `forever/horde/30-40/${n}.guide`);

test('Horde 30-40 re-order: the chain runs Hillsbrad, the Flats and Desolace, Stranglethorn, Dustwallow, Alterac and Arathi, the Badlands', { skip }, () => {
	const header = (g) => fs.readFileSync(path.join(__dirname, '..', 'guides', g), 'utf8');
	const nextOf = (g) => (header(g).match(/^next (.*)$/m) || [])[1];
	assert.equal(nextOf('forever/horde/07-ashenvale.guide'), 'forever/horde/30-40/01-hillsbrad-foothills');
	for (let i = 0; i < H3040.length - 1; i++) assert.equal(nextOf(H3040[i]), H3040[i + 1].replace(/\.guide$/, ''), `${H3040[i]} leads to the next zone`);
	assert.equal(nextOf(H3040[5]), 'forever/horde/40-50/01-stranglethorn-vale');
	const retired = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'guides', 'retired.json'), 'utf8'));
	for (const id of ['01-desolace', '02-stranglethorn-vale', '03-arathi-highlands']) assert.ok(retired.includes(`forever/horde/30-40/${id}`), `${id} is retired`);
	const [hills, tn, , dust, alterac] = H3040.map((g) => goals(g));
	const has = (list, t, q) => list.some(({ goal }) => goal.t === t && goal.quest === q);
	// Level tidy (2026-11-15): Hillsbrad keeps its 26-30 quests at 30; Tarren Mill's 33-36 quests and Hammerfall's chain
	// come on the 38-39 visit; the Hand of Iruxos goes with the portals on the second Desolace stop.
	for (const q of [529, 532, 539, 567]) assert.ok(has(hills, 'turnin', q), `${q} in the 29-31 guide`);
	assert.ok(!has(hills, 'turnin', 1434) && has(tn, 'turnin', 1434), 'Desolace is not entered at 30'); // Khan Dez'hepah (1365) moved to the 36-38 visit in the level tidy
	for (const q of [1105, 1176, 1150, 98070]) assert.ok(has(tn, 'turnin', q), `${q} with the Flats and Desolace`);
	for (const q of [1175, 1147]) assert.ok(has(dust, 'turnin', q), `${q} (southern flats 34-35) handed in on 30-40/04`);
	assert.ok(has(tn, 'accept', 5361) && has(dust, 'turnin', 5361), '5361 taken at Freewind Post and handed in on the second Desolace visit');
	for (const q of [5561, 6143, 1365, 1366, 93225]) assert.ok(has(dust, 'turnin', q) && !has(tn, 'turnin', q), `${q} on the second Desolace stop`);
	for (const q of [5581, 5381]) assert.ok(!has(dust, 'turnin', q) && !has(tn, 'turnin', q), `${q} skipped at zero-grind 34.8`);
	for (const q of [503, 533, 544, 651, 677]) assert.ok(has(alterac, 'turnin', q), `${q} on the 38-39 Alterac and Arathi visit`);
	const shells = at(tn, 'turnin 1105', is('turnin', 1105));
	assert.ok(shells < at(tn, 'accept 1106', is('accept', 1106)), 'Martek the Exiled taken after Hardened Shells');
	assert.ok(!has(goals('forever/horde/07-ashenvale.guide'), 'accept', 1106), 'not after Salt Flat Venom alone');
	// Short written grind steps (2026-11-07, Fitz): each skipped once the player is at its level, none above the next zone's quests.
	for (const g of H3040) {
		for (const { step, goal } of goals(g).filter(({ goal }) => goal.t === 'level')) {
			const want = (goal.level || 0) + (goal.frac || 0);
			assert.ok((step.when || []).some((p) => p.k === 'level' && p.op === '<' && !p.neg && Math.abs((p.n || 0) + (p.frac || 0) - want) < 0.6), `${g}: "${step.title}" is skipped at level ${want}`);
			assert.ok(want <= 37.5, `${g}: "${step.title}" stays a short top-up (${want})`);
		}
	}
	assert.ok(!dust.some(({ goal }) => [1166, 1168, 1169].includes(goal.quest) && goal.t === 'accept'), 'the level-43 Brackenwall quests are left for the 40-50 Dustwallow visit');
});


// Since the 0.4.0 level tidy Jandia's two harpy quests were worked on the next Freewind visit at about 31 (30-40/02):
// Roguefeather Den's harpies and Grenka (31) were met at 29 in 07-ashenvale with a harpy grind before them. Since the
// 0.4.2 route round 07 works the harpies (28-29) on the walk back from Whitereach, after the western loop's quests,
// and leaves Grenka for Test of Endurance at about 30 in 30-40/02: the pairing holds where they are taken and worked.
test('Horde: Stolen Freewind Supplies with Stop the Screeching, in the same harpy den', { skip }, () => {
	const guides = ['forever/horde/07-ashenvale.guide', 'forever/horde/30-40/01-hillsbrad-foothills.guide', 'forever/horde/30-40/02-thousand-needles.guide'];
	const ga = guides.find((f) => goals(f).some(({ goal }) => goal.t === 'accept' && goal.quest === 98070));
	const g = guides.find((f) => goals(f).some(({ goal }) => goal.t === 'kill' && goal.quest === 98070));
	assert.ok(ga && g, 'a Horde guide takes Stop the Screeching and one works it');
	assert.ok(!goals('forever/horde/07-ashenvale.guide').some(({ goal }) => goal.quest === 1150 && goal.t !== 'accept'), 'Grenka (31) is not fought at 29 in 07-ashenvale');
	const al = goals(ga);
	assert.equal(al[at(al, 'accept 98069', is('accept', 98069))].s, al[at(al, 'accept 98070', is('accept', 98070))].s, 'taken from Jandia with Stop the Screeching');
	const list = goals(g);
	const step = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	assert.equal(list[at(list, 'collect 279383', (x) => x.t === 'collect' && x.quest === 98069)].s, list[at(list, 'kill 4101', (x) => x.t === 'kill' && x.quest === 98070)].s, 'the supplies in the Screeching Canyon step');
	assert.equal(step('turnin', 98069), step('turnin', 98070), 'handed in with it');
});


// Final route review for 0.3.5 (Horde 30-40): Call of Air (1531) is offered from level 30, and the
// 30-40/01 Orgrimmar stop comes at about 29.4, so Searn Firewarder had nothing for the Shaman the step
// sent there. The accept is on 30-40/02's Orgrimmar stop (about 31.7, after Alliance Relations, also
// from 30), before Prate Cloudseer takes it at Freewind Post; a route-fixes pair keeps it there.
test('Horde 30-40: Call of Air is taken on the Orgrimmar stop at 31, not at 29', { skip }, () => {
	assert.equal(refData().quests[1531].minLevel, 30, 'Call of Air is offered from level 30');
	const first = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	assert.ok(!first.some(({ goal }) => goal.t === 'accept' && goal.quest === 1531), 'no Call of Air on the 29.4 Orgrimmar stop');
	const list = goals('forever/horde/30-40/02-thousand-needles.guide').filter(forClass('SHAMAN'));
	const relations = at(list, 'accept 1431', is('accept', 1431));
	const air = at(list, 'accept 1531', is('accept', 1531));
	const prate = at(list, 'turnin 1531', is('turnin', 1531));
	const fly = at(list, 'fly to Freewind Post', (g) => g.t === 'fly' && /Freewind/.test(g.location || ''));
	assert.ok(relations < air && air < fly && fly < prate, 'Alliance Relations, Call of Air, the flight, then Prate');
	const pair = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.pairs
		.find((p) => p.a[0] === 'accept' && p.a[1] === 1431 && p.b[0] === 'accept' && p.b[1] === 1531);
	assert.ok(pair, 'the order is a record');
});


// Final route review for 0.3.5 (Horde Stranglethorn 34-37): the step that lands from the zeppelin was
// titled "Fly to Grom'gol"; the tigers' tip put them east of Nesingwary's camp along the lake (they are
// around and south of it, the panthers west); the Venture Co. step sent you north past Nesingwary's camp
// (the geologists' lake is south-east of it). The tigers' tip is a guide-fixes record, the other two are
// seed lines.
test('Horde Stranglethorn: the Grom\'gol landing, the tigers and the Venture Co. camp are where the steps say', { skip }, () => {
	const guide = 'forever/horde/30-40/03-stranglethorn-vale.guide';
	const list = goals(guide);
	const fp = at(list, 'getfp Grom\'gol', (g) => g.t === 'getfp' && /Grom'gol/.test(g.location || ''));
	assert.doesNotMatch(list[fp].step.title || '', /^Fly/, 'the zeppelin landing is not titled as a flight');
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.at.quest === 186 && f.faction === 'Horde' && f.tip);
	assert.ok(rec, 'the tigers\' tip is a record');
	assert.deepEqual(stepTips(guide, /kill 682 quest 186\b/), [rec.tip]);
	assert.doesNotMatch(rec.tip, /hills east of the camp|along the lake shore/);
	// Since the Horde 30-40 audit (2026-11-09) the Tumbled Crystals are only gathered on that loop, by Lake
	// Nazferiti, and handed to Kebok on the next Booty Bay stop: no second Venture Co. trip after it.
	assert.match(rec.tip, /Lake Nazferiti/);
	const crystals = list.filter(({ goal }) => goal.t === 'collect' && goal.item === 4106);
	assert.equal(crystals.length, 1, 'the crystals are gathered once');
	assert.ok(list.findIndex(({ goal }) => goal === crystals[0].goal) < at(list, 'turnin 213', is('turnin', 213)), 'Hostile Takeover is handed in in this guide, after the crystals');
});


// Final route review for 0.3.5 (Horde 30-32): the level 31 top-up said Hammerfall's quests start at 31
// (they are offered from 29-30; the top-up kept their 32-36 levels within reach), and the level 30 top-up
// by Tarren Mill had no dungeon to run instead of the yetis. Since the level tidy (2026-11-15) Hammerfall's quests
// and Tarren Mill's 33-36 quests come on the 38-39 visit; Hillsbrad keeps one top-up, to 30, for the quests offered
// from 30 on its last Tarren Mill stop and the next guide's first (Horde 0.4.0 audit, round 2). Round 4: the dungeon
// it offers is one whose floor fits the player there (the Excavation Site, 28.2; the City of Dalaran's is 31.5), and
// it grinds on the Torn Fin murlocs (28-30) on the coast below the mine, not the mine's Foremen (27-28).
test('Horde Hillsbrad 30-32: the level 30 and 31 top-ups say why, and the first offers a dungeon at its level', { skip }, () => {
	const guide = 'forever/horde/30-40/01-hillsbrad-foothills.guide';
	// Horde 0.4.0 audit (round 2): one top-up to 30 near the last Tarren Mill stop (since 2026-11-20 after its hand-ins, on
	// the river's Snapjaws, 29-31), so Voidglare's quests there and Alliance Relations in the next guide's Orgrimmar (both offered from 30) are open.
	const tops = goals(guide).filter(({ goal }) => goal.t === 'level');
	assert.deepEqual(tops.map(({ goal }) => goal.level), [30], 'one top-up in Hillsbrad, to 30');
	const tip = [tops[0].step.note, tops[0].step.tip].flat().filter(Boolean).join(' ');
	assert.match(tip, /offered from level 30/, 'it says why');
	assert.match(tip, /run the Excavation Site dungeon/, 'it offers the Excavation Site, whose floor (28.2) is under the player');
	assert.ok(refData().npcs[tops[0].goal.grind].level >= 28, 'its camp is at the player\'s level, not the mine\'s Foremen (27-28)');
	const arathi = goals('forever/horde/30-40/05-arathi-highlands.guide');
	for (const q of [655, 672, 677, 97539]) {
		assert.ok(refData().quests[q].minLevel <= 30, `${q} is offered below 31`);
		assert.ok(arathi.some(({ goal }) => goal.t === 'accept' && goal.quest === q), `${q} is taken on the 38-39 visit`);
	}
});


// --- Final route review before 0.3.5, Horde 40-60 (2026-11-08) ---

// Stranglethorn Vale 39-43 starts at Kargath since the 30-40 rework: it flew to Booty Bay, on to Grom'gol for
// Kin'weelay, the Jungle Stalkers and Mok'thardin, and back to Booty Bay. Now Kargath flies to Grom'gol first and on to
// Booty Bay: one flight less. The zone-entry arrow that pointed 1,000 yd past the Bloodsail cove is gone too.
test('forever/horde/40-50/01-stranglethorn-vale.guide: final review: Grom\'gol before Booty Bay on the flight from Kargath', { skip }, () => {
	const list = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const cove = at(list, 'turnin 595', is('turnin', 595));
	// 0.4.0 audit (R17): the classes the Undercity trains fly Kargath to the Undercity and take the zeppelin to Grom'gol;
	// Hunters, Shamans and Druids fly Kargath to Grom'gol. Either way two flights before the cove, the second to Booty Bay.
	for (const cls of ['WARRIOR', 'MAGE', 'HUNTER', 'SHAMAN', 'DRUID']) {
		const flights = list.slice(0, cove).filter(forClass(cls)).filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
		assert.equal(flights.length, 2, `${cls}: two flights before the cove: ${flights}`);
		assert.equal(flights[1], 'Booty Bay', `${cls}: the second flight goes to Booty Bay`);
	}
	const bay = at(list, 'turnin 577', is('turnin', 577));
	// Horde 40-50 v2: Kin'weelay (1240) and N.STV run on Grom'gol arrival before Booty Bay; 571 follows 572 after Booty Bay.
	assert.ok(at(list, 'turnin 1240', is('turnin', 1240)) < bay && at(list, 'turnin 570', is('turnin', 570)) < bay, "Grom'gol before the first Booty Bay stop");
	assert.ok(!list.some(({ goal, s }) => s > list[bay].s && s < list[cove].s && goal.t === 'goto'), 'straight from Booty Bay to the Bloodsail cove');
});


// The Swamp of Sorrows part of Stranglethorn's guide told you to "keep going north into Duskwood" after the Duskwood
// stop, and its second Stonard step opened with "You start in Stonard", a leftover of a split guide. One Stonard stop
// for Dar's two quests, the bind and the flight path.
test('forever/horde/40-50/01-stranglethorn-vale.guide: final review: the swamp tips match the way in, one Stonard stop', { skip }, () => {
	const file = 'forever/horde/40-50/01-stranglethorn-vale.guide';
	assert.doesNotMatch(stepTips(file, /accept 1389/).join(' '), /north into Duskwood/);
	assert.doesNotMatch(stepTips(file, /accept 1430/).join(' '), /You start in/);
	const list = goals(file);
	const stonard = list[at(list, 'accept 698', is('accept', 698))].s;
	for (const q of [1430, 1424]) assert.equal(list[at(list, `accept ${q}`, is('accept', q))].s, stonard, `${q} on the one Stonard stop`);
});


// Tips that pointed the wrong way: the Ironjaw Basilisks lie north of Booty Bay on the road back to Grom'gol ("follow
// the road south"); the Altar of Zul is south-west of Valorwind Lake ("on the way back east"); Rogue Vale opens just
// north of Zorbin's dock ("ride west into the middle of Feralas"); Felstone Farm is reached from the Bulwark, where the
// step before ends ("leave the Undercity"). Marvon's step had the same direction twice.
test('Horde 40-60 final review: tips point the way the route goes', { skip }, () => {
	const H = (n) => `forever/horde/${n}.guide`;
	// Horde 40-50 v2: The Singing Crystals (589) moved to 40-50/05's STV finale at 49+.
	const basilisks = stepTips(H('40-50/05-the-hinterlands'), /collect 3911 quest 589/).join(' ');
	assert.match(basilisks, /Ironjaw Basilisks/);
	assert.doesNotMatch(basilisks, /north out of Booty Bay/);
	assert.equal(stepTips(H('40-50/06-azshara'), /turnin 3380/).length, 1, "one tip at Marvon's camp");
	assert.doesNotMatch(stepTips(H('40-50/05-the-hinterlands'), /kill 2925 quest 7828/).join(' '), /back east/);
	assert.doesNotMatch(stepTips(H('40-50/02-feralas'), /(kill|talk) 8612 quest 3520/).join(' '), /Ride west/); // the screechers on 02's west sweep since the fix round
	assert.doesNotMatch(stepTips(H('50-60/04-azshara'), /accept 5021/).join(' '), /Leave the Undercity/);
});


// Felwood & Western Plaguelands: the top-up to 52.63 ground on Northridge's Scarlet Mages, then walked on to Kirsta
// Deepshadow on the hill above for Unfinished Business, which wants those Scarlets. Kirsta first: the grind counts.
test('forever/horde/50-60/05-eastern-plaguelands.guide: Kirsta before the Northridge Scarlets, no Scarlet grind in Felwood', { skip }, () => {
	// Since the 0.4.0 level tidy Unfinished Business (Scarlet Mages 55-56) is done on the later Plaguelands ride: 50-60/06
	// until 2026-11-20, now 50-60/05's single sweep.
	assert.ok(!goals('forever/horde/50-60/02-felwood.guide').some(({ goal }) => goal.t === 'level' && goal.level === 52), 'no Scarlet top-up in 02');
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	assert.ok(at(list, 'accept 6004', is('accept', 6004)) < at(list, 'kill 6004', (g) => g.t === 'kill' && g.quest === 6004), 'Unfinished Business before the Scarlets');
});


// Winterspring ended in Orgrimmar taking the Wool, Silk and Mageweave donations, and the Azshara guide landed in
// Orgrimmar again between the Crossroads and Valormok just to hand them in, from the Valley of Spirits to the Valley of
// Honor. They are handed in on the stop that takes them, as the Thunder Bluff ones are; the Runecloth ones are taken
// there and still handed in at the end of the route.
test('Horde 55-56 final review: the Orgrimmar cloth donations are handed in where they are taken', { skip }, () => {
	// (2026-11-20: Winterspring ends in Thunder Bluff and the Orgrimmar stop opens 50-60/04 after Ratchet and the
	// Crossroads, with the bind, Blackhoof and training: the donations are handed in there, the stop that offers them.)
	const az = goals('forever/horde/50-60/04-azshara.guide');
	// (Handed in on the spot, #1699: nothing to take first.)
	for (const q of [7833, 7834, 7835, 7826, 7827, 7831]) assert.ok(az[at(az, `turnin ${q}`, is('turnin', q))].goal.direct, `${q} handed in on the Orgrimmar stop`);
	const ws = goals('forever/horde/50-60/03-winterspring.guide');
	assert.ok(!ws.some(({ goal }) => [7833, 7834, 7835, 7836, 7826, 7827, 7831, 7824].includes(goal.quest)), 'no Orgrimmar donation stop in the Winterspring guide');
	const orgStops = az.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Orgrimmar');
	assert.equal(orgStops.length, 1, 'one Orgrimmar landing in 04');
	assert.ok(az.indexOf(orgStops[0]) < at(az, 'turnin 7833', is('turnin', 7833)), 'Orgrimmar landing directly before the donations');
});


// Silithus: Dearest Natalia comes from Commander Mar'alith (the top-up named Bor Wildmane), its two dwarves are
// questioned, not killed (the step had only two kill goals and no tip), and two notes said to skip what the guide had
// just taken: Dearest Natalia itself and Dithers' Skeletal Fragments.
test('forever/horde/50-60/06-silithus.guide: final review: Dearest Natalia from Mar\'alith, questioned not killed, no stale skip notes', { skip }, () => {
	const file = 'forever/horde/50-60/06-silithus.guide';
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.at.quest === 8304 && f.tip && f.faction === 'Horde');
	assert.ok(rec, 'the tip is a record');
	assert.deepEqual(stepTips(file, /talk 15171 quest 8304/), [rec.tip]);
	assert.match(rec.tip, /Question them/);
	// (2026-11-20: the top-up to 58 that named the wrong NPC is gone: Silithus follows Mount Hyjal at 58.3.)
	assert.ok(!goals(file).some(({ goal }) => goal.t === 'level'), 'no Silithus top-up left');
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8');
	assert.doesNotMatch(text, /Dearest Natalia needs level 58 and leads/);
	assert.doesNotMatch(text, /Skeletal Fragments \(Scholomance\)\. Skip it/);
	// Dithers' Skeletal Fragments is handed in on the Plaguelands sweep (50-60/05 since 2026-11-20).
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	at(list, 'turnin 964', is('turnin', 964));
});


// Felwood, Moonglade & Winterspring: two Donova Snowden steps in a row, the way there on the second.
test('forever/horde/50-60/07-felwood.guide: final review: one Donova stop with the way there', { skip }, () => {
	const file = 'forever/horde/50-60/07-felwood.guide';
	const list = goals(file);
	const donova = list[at(list, 'turnin 980', is('turnin', 980))].s;
	assert.equal(list[at(list, 'accept 5087', is('accept', 5087))].s, donova, 'Toxic Horrors on the same stop');
	assert.match(stepTips(file, /turnin 980/).join(' '), /Timbermaw tunnel/);
});


// The Hinterlands: Separation Anxiety, Kidnapped Elder Torntusk! and Dark Vessels are group quests in Forever's data,
// and every Vilebranch troll in Jintha'Alor is elite; the guide sent a solo player at about 48 up through them. They
// are taken, done and handed in only with a group, and the top-up after Revantusk covers them when skipped.
test('forever/horde/40-50/05-the-hinterlands.guide: final review: Jintha\'Alor only with a group', { skip }, () => {
	const list = goals('forever/horde/40-50/05-the-hinterlands.guide');
	for (const q of [7849, 7845, 7850]) {
		const steps = list.filter(({ goal }) => goal.quest === q);
		assert.ok(steps.length >= 2, `${q} is in the guide`);
		for (const { step, goal } of steps) assert.ok((step.when || []).some((w) => w.k === 'group' && w.q === 7849), `${goal.t} ${q} is on a 'when group 7849' step`);
	}
	// Horde 40-50 v2: Level 49.02 hold is removed completely (zero grind).
	assert.ok(!list.some(({ goal }) => goal.t === 'level'), 'no Level 49 hold in 05-the-hinterlands');
	const groups = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).deliberate.group;
	for (const q of [7849, 7845, 7850]) assert.ok(groups.some((g) => g.q === q && g.size >= 2 && g.size <= 4), `${q} is a group quest record`);
});


// --- Final route review follow-ups, Horde 40-60 (2026-11-08) ---

// Feralas & Tanaris: the four Steamwheedle Port quests are finished at Lost Rigger Cove on the first Tanaris visit but
// waited for the 45-47 guide, whose flight from Brackenwall went to Gadgetzan, rode to the port and back, and flew on
// to Camp Mojache for them alone. They are handed in on the way back to Gadgetzan, Yeh'kinya's Screecher Spirits taken
// there; the 45-47 guide flies Brackenwall to Camp Mojache.
test('Horde 43-47 follow-up: the Steamwheedle Port hand-ins on the first Tanaris visit, no Tanaris detour from Brackenwall', { skip }, () => {
	const fer = goals('forever/horde/40-50/02-feralas.guide');
	// Horde 40-50 v2: Waterspring Field (1691) runs before Lost Rigger Cove, and Andre Firebeard (2875, 45) defers to 04-tanaris.
	const cove = at(fer, 'kill 7855 quest 8366', (g) => g.t === 'kill' && g.quest === 8366);
	for (const [t, q] of [['turnin', 8365], ['turnin', 2873], ['turnin', 8366]]) {
		const i = at(fer, `${t} ${q}`, is(t, q));
		assert.ok(i > cove, `${t} ${q} after Lost Rigger Cove`);
	}
	assert.ok(at(fer, 'accept 3520', is('accept', 3520)) < cove, 'accept 3520 on the first Steamwheedle Port stop');
	const sw = goals('forever/horde/40-50/03-feralas.guide');
	assert.ok(!sw.some(({ goal }) => goal.map === 1446), 'no Tanaris stop in the 45-47 guide');
	// Fix round 2026-11-20: 03 ends at Brackenwall and 04 flies on to Gadgetzan for the Tanaris guide itself, not for these.
	assert.ok(!sw.some(({ goal }) => goal.t === 'fly' && goal.location === 'Gadgetzan'), 'no flight to Gadgetzan in the 45-47 guide');
	const pairs = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.pairs;
	assert.ok(!pairs.some((p) => p.b[0] === 'accept' && p.b[1] === 3520), 'the swamp-stay pairs anchor on the screecher work, not the accept');
});


// Swamp of Sorrows, first stay: the Fallow Sanctuary, the Harborage in the far west, back east to Galen's strongbox,
// then the far south-east coast for Lack of Surplus alone. Since 0.3.5 one pass: the strongbox on the way back west,
// then the Harborage. Fix round 2026-11-20: from the Harborage one ride east finishes the stay (the Pool of Tears,
// Tok'Kar at Misty Reed Post, the snappers, Fel'zerul in Stonard) instead of carrying 698 and 1424 to 47; the 0.3.5
// fix (no strongbox after the Harborage, no second trip west) still holds.
test('Horde Swamp of Sorrows follow-up: the first stay is one pass west, then one ride east to Misty Reed Post and Stonard', { skip }, () => {
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const harborage = at(stv, 'turnin 1389', is('turnin', 1389));
	assert.ok(at(stv, 'turnin 1393', is('turnin', 1393)) < harborage, 'the strongbox before the Harborage');
	const pool1 = at(stv, 'collect 6175 quest 1424', (g) => g.t === 'collect' && g.item === 6175);
	const tok1 = at(stv, 'turnin 698', is('turnin', 698));
	// Horde 40-50 v2: Sawtooth Snappers (699, level 41-42) defer to 02-feralas's Swamp stay at 42+.
	assert.ok(harborage < pool1 && pool1 < tok1, 'the Harborage, the pool, then Tok\'Kar');
	assert.equal(stv[stv.length - 1].goal.quest, 1424, 'the guide ends with Fel\'zerul in Stonard, by the flight master');
	const sw = goals('forever/horde/40-50/02-feralas.guide'); // the second swamp stay is on 02 since the fix round
	const pool = at(sw, 'collect 6175 quest 1424', (g) => g.t === 'collect' && g.item === 6175);
	const tok = at(sw, 'turnin 698', is('turnin', 698));
	assert.ok(pool < tok && tok < at(sw, 'collect 6168 quest 699', (g) => g.t === 'collect' && g.item === 6168), 'the pool, Tok\'Kar, then the snappers');
});


// --- Horde 30-40 audit (2026-11-09): Lydon's Shindigger keg is in Dun Garok's elite cellar, so Elixir
// of Agony's second part was a group choice; since the level tidy (2026-11-15) the route leaves 515 and everything after
// it out (route-fixes skip 515), so no step sends a solo player into the cellar. The Shaman's Water Sapta is used at the
// brazier; Desolace's Demon Pick and clams are lines of their own; Portals of the Legion uses the Hand of Iruxos, not a
// "Rod of Banishing".
test('Horde 30-40 audit: Hillsbrad\'s Shindigger keg is a group choice, in Dun Garok, and its steps lead', { skip }, () => {
	const guide = 'forever/horde/30-40/01-hillsbrad-foothills.guide';
	assert.equal(goals(guide).filter(({ goal }) => [515, 517, 524].includes(goal.quest)).length, 0, 'no Elixir of Agony after 513, so no keg');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(fixes.overrides.skip.some((s) => s.q === 515 && s.faction === 'Horde'), 'skip 515');
	const sham = goals(guide).filter(forClass('SHAMAN'));
	const use = at(sham, 'use 6637', (g) => g.t === 'use' && g.item === 6637);
	assert.ok(use < at(sham, 'collect 7812', (g) => g.t === 'collect' && g.item === 7812), 'the Water Sapta is drunk before the bracers');
});


test('Horde 30-40 audit: Desolace\'s quest items are used where the game needs them', { skip }, () => {
	const first = goals('forever/horde/30-40/02-thousand-needles.guide');
	assert.ok(at(first, 'use 15874', (g) => g.t === 'use' && g.item === 15874) < at(first, 'turnin 6142', is('turnin', 6142)), 'the Soft-shelled Clams before the hand-in');
	assert.equal(first.filter(({ goal }) => goal.quest === 6027).length, 0, 'the Book of the Ancients is not on the first visit');
	assert.deepEqual(first.filter(({ goal }) => goal.quest === 5381).map(({ goal }) => goal.t), [], 'the Hand of Iruxos is not taken on the first visit');
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	assert.ok(at(list, 'use 13892', (g) => g.t === 'use' && g.item === 13892) < at(list, 'turnin 5561', is('turnin', 5561)), 'the Kodo Kombobulator is used on the second Desolace visit before Kodo Roundup turn-in');
	assert.equal(list.filter(({ goal }) => [5381, 5581].includes(goal.quest)).length, 0, 'over-level 5381/5581 are skipped at zero-grind 34.8');
});

// Gol'dir (503): the data asked to kill Gol'dir, who takes the hand-in; the game's record and every recorded accept list
// the key and "Find where Gol'dir is being held" only (correction 503).
test('Horde 30-40 audit: Gol\'dir is found, not killed', { skip }, () => {
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.npc === 2316), 'no kill of Gol\'dir');
	const find = at(list, 'complete 503', is('complete', 503));
	assert.ok(find < at(list, 'turnin 503', is('turnin', 503)));
});


// Badlands: Lotwil's Large Stone Slabs come from the Rock Elementals beside Agmond's End, where the route goes for
// Theldurin, and Lotwil takes them on the walk back to Kargath (no walk back to his camp from the basin in between).
test('Horde 30-40 audit: Badlands slabs beside Agmond\'s End, Lotwil on the way back', { skip }, () => {
	const list = goals('forever/horde/30-40/06-badlands.guide');
	const slabs = at(list, 'collect 4627', (g) => g.t === 'collect' && g.item === 4627);
	assert.ok(list[slabs].goal.y > 70, 'the slabs\' Rock Elementals are the group beside Agmond\'s End');
	assert.ok(at(list, 'turnin 709', is('turnin', 709)) < at(list, 'turnin 711', is('turnin', 711)), 'Lotwil after Theldurin');
	assert.ok(!list.some(({ goal }) => goal.quest === 712 || goal.quest === 716), 'Lotwil\'s level 42 bracers left out');
	const [kargath] = stepTips('forever/horde/30-40/06-badlands.guide', /^\s+turnin 1419\b/);
	assert.match(kargath, /west back to Kargath/);
});


// Mokii's report (#1431): Dustwallow's level 37.5 grind on the far Mirefin coast came before the Brackenwall hand-ins
// the player already had ready. A written grind comes after the ready hand-ins it would otherwise hold back (the same
// in Thousand Needles' raceway and Stranglethorn's two Grom'gol stops, and since 2026-11-20 Hillsbrad's level 30
// top-up, which came before the last Tarren Mill stop's four hand-ins).
test("Mokii's report (#1431): Horde 30-40 grinds are eliminated in 02-06 and 01's safety guard comes after ready hand-ins", { skip }, () => {
	// Horde 30-40 v2 eliminates written level-grind holds in 02..06; 01-hillsbrad keeps its level-30 safety guard (0m active) after the ready Tarren Mill hand-ins.
	for (const g of H3040.slice(1)) {
		assert.equal(goals(g).filter(({ goal }) => goal.t === 'level').length, 0, `${g}: no written level-grind holds`);
	}
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const grind = at(list, 'forever/horde/30-40/01-hillsbrad-foothills.guide: level 30', (g) => g.t === 'level' && g.level + (g.frac || 0) === 30);
	for (const q of [7321, 539, 567, 546]) assert.ok(at(list, `turnin ${q}`, is('turnin', q)) < grind, `01-hillsbrad: turnin ${q} before the level 30 safety guard`);
});


// Valik's report (2026-11-09, Discord): at level 30 Henchman Valik showed no quest. Valik (535) is a child of Infiltration
// (533): offered only while 533 is in the log, and its reward is the Syndicate Missive 533 asks for. The step is shown
// only with Infiltration in the log, and the stout is handed in at once, before any missive farming.
test("Valik's report: Valik only with Infiltration in the log, handed in at once", { skip }, () => {
	const guide = 'forever/horde/30-40/05-arathi-highlands.guide';
	const steps = compiled(guide).steps;
	const s = steps.find((st) => st.goals.some((g) => g.t === 'accept' && g.quest === 535));
	assert.ok(s && (s.when || []).some((p) => p.k === 'onquest'), 'the Valik step is gated on Infiltration in the log');
	assert.ok(s.goals.some((g) => g.t === 'turnin' && g.quest === 535), 'the stout is handed in on the same step');
	const list = goals(guide);
	assert.ok(at(list, 'turnin 535', is('turnin', 535)) < at(list, 'collect 3601', (g) => g.t === 'collect' && g.item === 3601), 'Valik before the missive drops');
});


// aVikingTrex's detail on #1661 (Discord, 2026-11-11): waiting at Valik's camp he killed the Syndicate around it and
// the missive dropped; from then on Valik's step could not progress (Valik hostile, no errand). With the missive in
// the bags Infiltration is ready to hand in and Valik's errand, whose reward is that missive, is moot: the step
// applies only while Infiltration is in the log and not yet complete.
test("#1661: with the Syndicate Missive already in the bags the guide passes Henchman Valik", { skip }, (t) => {
	const guide = 'forever/horde/30-40/05-arathi-highlands.guide';
	const steps = compiled(guide).steps;
	const s = steps.findIndex((st) => st.goals.some((g) => g.t === 'accept' && g.quest === 535)) + 1;
	assert.ok((steps[s - 1].when || []).some((p) => p.k === 'complete' && p.neg && p.q === 533), 'gated on Infiltration not complete');
	const file = path.join(OFFICIAL_DIR, guide);
	const { diag } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], refData());
	const missing = diag.errors.filter((e) => / is not in data/.test(e.message));
	if (missing.length) return t.skip(`this data lacks what ${guide} names (${missing[0].message.replace(/;.*$/, '')}, ${missing.length} lines): the Engine cannot open it`);
	const who = { race: 'Tauren', raceName: 'Tauren', faction: 'Horde', cls: 'SHAMAN', className: 'Shaman', level: 38 };
	const applies = (before) => engineRun(guide, who, { before, script: `emit({ applies = E.Applies(${s}) })` }).applies;
	assert.equal(applies('w.onQuest(533, { 1 })'), true, 'Infiltration in the log, no missive yet: Valik');
	assert.equal(applies('w.onQuest(533, { 1 }); w.finish(533)'), false, 'the missive dropped: Valik is passed');
	assert.equal(applies('w.onQuest(533, { 1 }); w.onQuest(535, { 1 }); w.finish(533)'), false, 'his errand taken, then the missive dropped');
});


// Steffen's report (#1466): Infiltration (533, level 34; Syndicate 32-34) was worked at 30, right after the first Tarren
// Mill stop, on every start, and the pace line called it hard. 0.3.7 moved Valik and the missive to the walk back from
// Southshore at about 31-32; the level tidy (2026-11-15) moves the whole quest to the 38-39 visit: accepted on the first
// Tarren Mill stop, Valik on the road north, and Krusk takes it with the Dalaran crater's hand-ins. Valik's gate (above)
// keeps working.
test("#1466: Infiltration is accepted at 30 with zero-combat Valik stout, and the missive fallback stays on the 37+ visit", { skip }, () => {
	const hills = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	assert.ok(!hills.some(({ goal }) => goal.t === 'collect' && goal.quest === 533), 'no Syndicate missive farming at 30');
	assert.ok(at(hills, 'accept 533', is('accept', 533)) < at(hills, 'turnin 535', is('turnin', 535)), 'Infiltration taken before Valik');
	assert.ok(at(hills, 'turnin 535', is('turnin', 535)) < at(hills, 'turnin 533', is('turnin', 533)), 'Valik stout handed in before Krusk');
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	const valik = at(list, 'accept 535', is('accept', 535));
	const missive = at(list, 'collect 3601', (g) => g.t === 'collect' && g.item === 3601);
	const dalaran = at(list, 'the first Bloodstone piece', (g) => g.t === 'collect' && g.quest === 544);
	const hand = at(list, 'turnin 533', is('turnin', 533));
	const goldir = at(list, 'accept 503', is('accept', 503));
	assert.ok(valik < missive && missive < dalaran && dalaran < hand && hand < goldir, 'Valik fallback, missive fallback, crater, Krusk hand-in, then Gol\'dir');
	const pairs = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.pairs;
	assert.ok(!pairs.some((p) => p.a[0] === 'turnin' && p.a[1] === 533 && p.b[1] === 539), 'no #1079 pair hands it in before the mine');
});


// Final route review 0.3.6, Horde 38-39: Guile of the Raptor's last two parts (702 to Gor'mul, 847 back to Tor'gan, 2,850 XP)
// were written into the 'when group 679' step of the Stromgarde ogres, so a player who answered "Skip it" never handed
// them in. They are solo hand-ins on the Hammerfall stop; only the elite ogre quests stay on the group step.
test('Horde Arathi 38-39: Guile of the Raptor is handed in on the Hammerfall stop, not only on the group step', { skip }, () => {
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	for (const [t, q] of [['turnin', 702], ['accept', 847], ['turnin', 847]]) {
		const { step } = list[at(list, `${t} ${q}`, is(t, q))];
		assert.ok(!(step.when || []).some((p) => p.k === 'group' || p.k === 'dungeon'), `${t} ${q} is for everyone`);
	}
	assert.ok(at(list, 'accept 702', is('accept', 702)) < at(list, 'turnin 702', is('turnin', 702)), 'taken before it is handed in');
});


// Final route review, Horde 40-60 (0.3.6): a quest ready to hand in is handed in on the city stop that walks past its
// ender. A Grim Discovery (2976) went to Belgrom in the Valley of Honor five levels later, and Bone-Bladed Weapons
// (4300, ravasaur claws from Un'Goro) to Jes'rimon three levels later, though the route trains in Orgrimmar first.
test('Horde 45 and 53 Orgrimmar stops: Belgrom and Jes\'rimon take their ready hand-ins on the way through', { skip }, () => {
	const fer = goals('forever/horde/40-50/03-feralas.guide');
	const grim = fer[at(fer, 'turnin 2976', is('turnin', 2976))].s;
	assert.equal(grim, fer[at(fer, 'turnin 3121', is('turnin', 3121))].s, 'Belgrom and Neeru on the Orgrimmar stop after Feralas');
	const fel = goals('forever/horde/50-60/02-felwood.guide');
	const jes = fel[at(fel, 'turnin 4300', is('turnin', 4300))];
	assert.ok(jes.step.when.some((p) => (p.k === 'onquest' || p.k === 'complete') && !p.neg), 'only with the claws\' quest in the log (ready, since #3529\'s sweep)');
	assert.ok(jes.s < fel[at(fel, 'turnin 91735 (Valormok)', is('turnin', 91735))].s, 'before leaving Orgrimmar for Valormok');
});


// Final route review, Horde 40-60 (0.3.6): an objective that is listening to or questioning a friendly NPC was
// written as a kill goal, so the window read "Kill Velarok Windblade", "Kill Fallen Hero of the Horde", "Kill Frankal
// Stonebridge". They are talk goals.
test('Horde 40-60: listen and question objectives say Talk to, never Kill', { skip }, () => {
	for (const [file, quest, npcs] of [
		['forever/horde/40-50/05-the-hinterlands.guide', 3441, [8479]],
		['forever/horde/50-60/06-silithus.guide', 8304, [15171, 15170]],
	]) {
		const list = goals(file);
		assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.quest === quest), `${file}: no kill goal for ${quest}`);
		for (const npc of npcs) at(list, `${file}: talk ${npc} quest ${quest}`, (g) => g.t === 'talk' && g.npc === npc && g.quest === quest);
	}
});


// Final route review, Horde 50-60 (0.3.6): Gregan Brewspewer makes the Videre Elixir (3909) only from an Evoroot,
// through his own quest (4041), and the root is a quest item north of his camp; the guide sent the player to Gregan
// with nothing to give him. And Gaeriyan (3912) is seen only by drinking the elixir, which the step never said.
test('Horde Winterspring guide: the Videre Elixir comes from the Evoroot, and Gaeriyan from drinking it', { skip }, () => {
	const ws = goals('forever/horde/50-60/03-winterspring.guide');
	const root = at(ws, 'collect 11242', (g) => g.t === 'collect' && g.item === 11242);
	const tin = at(ws, 'turnin 4041', is('turnin', 4041));
	assert.ok(root < tin, 'the Evoroot, then Gregan for the elixir (handed in on the spot, #1699)');
	const got = at(ws, 'collect 11243', (g) => g.t === 'collect' && g.item === 11243 && g.quest === 3909);
	assert.equal(ws[got].s, ws[tin].s, 'the elixir is Gregan\'s reward on the same step');
	const g = ws[root].goal;
	assert.ok(g.map === 1444 && Math.abs(g.x - 44.5) < 1 && Math.abs(g.y - 10.2) < 1, `the Evoroot in northern Feralas (${g.x},${g.y})`);
	const epl = goals('forever/horde/50-60/06-silithus.guide'); // Gadgetzan opens 50-60/06 after Mount Hyjal since 2026-11-20
	const drink = at(epl, 'use 11243', (g) => g.t === 'use' && g.item === 11243);
	const meet = at(epl, 'turnin 3912', is('turnin', 3912));
	assert.ok(drink < meet && epl[drink].s === epl[meet].s, 'the elixir is drunk on the step that meets Gaeriyan');
});


// Travel sweep (0.3.6 plan) and final route review, Horde 50-60: travel text written for a leg the player has
// already made. Vehena's Runecloth hand-in was titled "Zeppelin to Orgrimmar" with a zeppelin tip after the zeppelin
// had landed; the Undercity's Sylvanas step and the Egg-O-Matic nests told the player to travel to where they stood, and
// Everlook's bind claimed the previous guide had bound there.
test('Horde 50-60: no stale travel text on steps the player has already travelled to', { skip }, () => {
	const src = (f) => fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8');
	assert.doesNotMatch(src('forever/horde/50-60/07-felwood.guide'), /step Zeppelin to Orgrimmar\n  when complete 7836/);
	assert.doesNotMatch(src('forever/horde/50-60/04-azshara.guide'), /Take the zeppelin from the tower outside Orgrimmar to Tirisfal Glades and ride into the Undercity\. Lady Sylvanas/);
	assert.doesNotMatch(src('forever/horde/50-60/05-eastern-plaguelands.guide'), /tip Fly to Camp Mojache\. The hippogryph nests/);
	// Everlook: no earlier guide binds there (the last bind is Light's Hope Chapel), and no Harlo quest is taken.
	assert.doesNotMatch(src('forever/horde/50-60/03-winterspring.guide'), /the last guide binds here|Gregor's and Harlo's/);
});


// Final route review, Horde 40-60 (0.3.6): a bare walk to a stop that only some players have work at. The walk to
// the Musty Scroll (Cortello's Riddle, optional) and the walk to Orgrimmar's flight master ahead of the Runecloth
// hand-ins sent everyone there; each now holds only for the players the stop is for.
test('Horde 40-60: walks to an optional stop are gated like the stop', { skip }, () => {
	const fer = compiled('forever/horde/40-50/03-feralas.guide').steps;
	const scroll = fer.find((st) => st.goals.some((g) => g.t === 'goto' && g.x === 31.1 && g.y === 66.1));
	assert.ok(scroll && (scroll.when || []).some((p) => p.k === 'onquest' && !p.neg), 'the Musty Scroll walk only with Cortello\'s Riddle in the log');
});


// Final route review, Horde 40-50 (0.3.6): Zilzibin Drumlore stands in the Drag (his quests say so), not the Valley
// of Spirits; the Orgrimmar stop after Feralas goes Cleft, Drag, Valley of Honor from the flight master. And 40-50/06
// rides through Orgrimmar to the flight master on the way to Azshara with Rise of the Silithid (32) and Ripple
// Delivery (81) ready: both are handed in then, before the top-up to 50, not on the stop after Azshara.
test('Horde 45-50 Orgrimmar: Zilzibin in the Drag, and the ready reports handed in on the way to Azshara', { skip }, () => {
	const src = (f) => fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8');
	for (const f of ['forever/horde/40-50/02-feralas.guide', 'forever/horde/40-50/06-azshara.guide']) assert.doesNotMatch(src(f), /Zilzibin Drumlore, Valley of Spirits/, f);
	// Since the 0.4.0 audit the Orgrimmar stop after Feralas opens 40-50/03 (the flight from Shen'dralas lands there).
	const fer = goals('forever/horde/40-50/03-feralas.guide');
	const i = (what, pred) => at(fer, what, pred);
	assert.ok(i('turnin 3121', is('turnin', 3121)) < i('turnin 2976', is('turnin', 2976)), 'Cleft, Valley of Honor');
	const az = goals('forever/horde/40-50/06-azshara.guide');
	const tb = az[at(az, 'fly Thunder Bluff', (g) => g.t === 'fly' && g.location === 'Thunder Bluff')].s;
	for (const q of [32, 81]) {
		const first = az[at(az, `turnin ${q}`, is('turnin', q))];
		assert.ok(first.s < tb, `${q} handed in before leaving Orgrimmar`);
		assert.ok(first.step.when.some((p) => p.k === 'onquest' && !p.neg && p.q.includes(q)), `${q}: only while carried`);
	}
});


// Travel sweep (0.3.6): Horde 40-50/02-feralas's Warlock step to Ratchet for the Felsteed put its "Orgrimmar flight
// master" goto (45.3,63.7, Orgrimmar's coordinates) under `zone The Barrens`, so the arrow led Warlocks from Orgrimmar
// to a spot by Camp Taurajo before the flight to Ratchet.
test('forever/horde/40-50/02-feralas.guide: the Felsteed trip starts at Orgrimmar\'s flight master', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const strahad = at(list, 'turnin 3631', is('turnin', 3631));
	const fm = list.slice(0, strahad).reverse().find(({ goal }) => goal.t === 'goto' && goal.x === 45.3 && goal.y === 63.7);
	assert.ok(fm, 'a goto to the flight master before Strahad');
	assert.equal(fm.goal.map, 1454, 'on the Orgrimmar map');
});


// Travel sweep (0.3.6): Horde 50-60/01's walk from Tarren Mill to Sorrow Hill pointed at WPL 43.0,83.5, Argent
// Officer Pureheart's spot inside the Alliance's Chillwind Camp (Commander Ashlam Valorfist, Weldon Barov, Flint
// Shadowmore within 40 yd). It now leads to Sorrow Hill itself.
test('forever/horde/50-60/05-eastern-plaguelands.guide: the walk to Sorrow Hill keeps out of Chillwind Camp', { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const marlene = at(list, 'turnin 5152', is('turnin', 5152));
	// Sorrow Hill is reached from Writhing Haunt/Darrowshire rather than Tarren Mill; no goto ever points into Chillwind Camp.
	const chillwind = list.slice(0, marlene).filter(({ goal }) => goal.t === 'goto' && goal.map === 1422 && Math.abs(goal.x - 43) < 2 && Math.abs(goal.y - 84) < 2);
	assert.deepEqual(chillwind, [], 'no walk through Chillwind Camp');
});


// Final route review, Horde 40-60 (0.3.6 leftovers): Winna's kitten (Corrupted Sabers, 4506). The moonwell step held
// `complete 4506` with the Kitten Carrier's use on the NEXT step, so no item button showed at the moonwell and the use
// line was dead once the cat reached Winna. The use is now on the moonwell step, before the completion.
test('forever/horde/50-60/02-felwood.guide: the Kitten Carrier is used on the moonwell step', { skip }, () => {
	// Routes v2: Winna's kitten runs on 50-60/02's Felwood loop after Azshara at 52.9+.
	const list = goals('forever/horde/50-60/02-felwood.guide');
	const use = list.filter(({ goal }) => goal.t === 'use' && goal.item === 12565);
	assert.equal(use.length, 1, 'one use of the Kitten Carrier');
	const done = list[at(list, 'complete 4506', is('complete', 4506))];
	assert.equal(use[0].s, done.s, 'on the step that completes Corrupted Sabers');
	assert.ok(list.indexOf(use[0]) < list.indexOf(done));
	assert.ok(use[0].goal.x === 32.3 && use[0].goal.y === 66.6 && use[0].goal.map === 1448, 'the use leads to the Jadefire moonwell');
});


// Breadcrumb sweep (0.3.6): Horde 50-60/01 took Defenders of Darrowshire (5211) from Carlin Redpath on
// its first Light's Hope stop and Uncle Carlin (5241) later at Pamela. The server data and the quest data name 5241 as
// 5211's prerequisite (the Alliance route takes them in that order): 5211 comes after 5241 is handed in on the Light's
// Hope stop after Darrowshire (50-60/05 since the 0.3.6 flow pass), its spirits freed at Corin's Crossing later in
// 50-60/05, handed in with Villains of Darrowshire.
test('Horde Darrowshire: Defenders of Darrowshire after Uncle Carlin', { skip }, () => {
	const ep = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const acc = at(ep, 'accept 5211', is('accept', 5211));
	assert.ok(at(ep, 'turnin 5241', is('turnin', 5241)) < acc, 'Uncle Carlin handed in before Defenders of Darrowshire is taken');
	// The spirits are freed by talking to them (#2543: a talk objective, no longer a kill).
	assert.ok(acc < at(ep, 'the spirits', (g) => g.t === 'talk' && g.quest === 5211), 'taken before the spirits');
	const spirits = at(ep, 'the spirits', (g) => g.t === 'talk' && g.quest === 5211);
	assert.ok(spirits < at(ep, 'turnin 5211', is('turnin', 5211)), 'spirits before the hand-in');
	assert.equal(ep[at(ep, 'turnin 5211', is('turnin', 5211))].s, ep[at(ep, 'turnin 5181', is('turnin', 5181))].s, 'with Villains of Darrowshire');
});


// Fresh-start sweep (0.3.6, every guide stands on its own): a Horde player loading 40-50/06 Azshara or
// 50-60/04 Azshara fresh, without March of the Silithid (4494, from the Feralas guides' Rise of the Silithid) or
// Better Late Than Never (5023, from 50-60/01), was shown "Requires ..." on Bungle in the Jungle (4496) and on
// Good Luck Charm and Two Halves Become One (5050, 5051). Each accept now waits for its quest to be available, and
// the hand-ins and the charm's work for it to be in the log, as 50-60/02 Felwood does for Arko'narin.
test('Horde Azshara guides: chain accepts from an earlier guide wait until the quest is available', { skip }, () => {
	const holds = (steps, q, k) => steps.some((st) => st.goals.some((g) => g.quest === q && g.t === 'accept') && (st.when || []).some((p) => p.k === k && !p.neg && [].concat(p.q).includes(q)));
	const az = compiled('forever/horde/40-50/06-azshara.guide').steps;
	assert.ok(holds(az, 4496, 'available'), 'Bungle in the Jungle only when available');
	const az2 = compiled('forever/horde/50-60/04-azshara.guide').steps;
	// Routes v2: 5023 is accepted and turned in inside 04-azshara itself; 5050 and 5051 stay gated on their active quest.
	const janice = az2.find((st) => st.goals.some((g) => g.t === 'turnin' && g.quest === 5050));
	assert.ok((janice.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(5050)), '5050 only with 5050 in the log');
	const work = az2.find((st) => st.goals.some((g) => g.t === 'turnin' && g.quest === 5051));
	assert.ok((work.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(5051)), 'the charm\'s work only with 5051 in the log');
});


// Flow pass (0.3.6, Horde 50-60/05): Camp Mojache (7492, 1500 XP) was the only reason left to fly Gadgetzan -> Camp
// Mojache -> Marshal's Refuge (the Egg-O-Matic's nests moved to 40-50/06): about 6 minutes of flying for five kills'
// worth of XP. The guide flies straight from Gadgetzan to Marshal's Refuge on the way to Silithus.
test('Horde 56: Gadgetzan straight to Marshal\'s Refuge, no Camp Mojache detour for Gorlach\'s delivery', { skip }, () => {
	const g = goals('forever/horde/50-60/06-silithus.guide'); // the Gadgetzan stop opens 06 after Mount Hyjal since 2026-11-20
	assert.ok(!g.some(({ goal }) => goal.quest === 7492), 'Camp Mojache is not routed');
	const flights = g.filter(({ goal }) => goal.t === 'fly').map(({ goal }) => goal.location);
	assert.ok(!flights.some((l) => /Camp Mojache/.test(l || '')), `no flight to Camp Mojache (${flights.join(', ')})`);
	const i = flights.findIndex((l) => /Marshal/.test(l || ''));
	assert.ok(i > 0 && /Gadgetzan/.test(flights[i - 1] || ''), 'the Marshal\'s Refuge flight follows the Gadgetzan one');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides;
	assert.ok(rf.skip.some((r) => r.q === 7492 && r.faction === 'Horde'), 'a route-fix skip keeps it out');
});


// Position sweep (0.3.6, the patrol check): Craven Drok walks the Drag (TDB waypoint path; 46 people met
// him across it, the 3 who took Alliance Relations at three different spots); the tip said he waits there.
test('Orgrimmar (Horde 30): Craven Drok\'s step says he walks the Drag', { skip }, () => {
	const g = goals('forever/horde/30-40/02-thousand-needles.guide');
	at(g, 'accept 1431', is('accept', 1431));
	const src = fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/horde/30-40/02-thousand-needles.guide'), 'utf8');
	assert.match(src, /tip [^\n]*Craven Drok walks the Drag/);
	assert.doesNotMatch(src, /Craven Drok waits in the Drag/);
});


// Final route review leftovers, Horde 40-60 (0.3.6): The Super Egg-O-Matic (2741, level 47) was taken at about 56.5 in
// 50-60/05 (about a fifth of its 4200 XP there) with a Camp Mojache -> southern nests -> Camp Mojache ride. 40-50/04
// passes the Egg-O-Matic at 47 and 40-50/06 kills the Frayfeather hippogryphs a short ride north of the nests, then
// flies to Gadgetzan: taken, worked and handed in there, the 50-60/05 nests step is only for a character still carrying it.
test('Horde 40-50: The Super Egg-O-Matic is taken in Tanaris at 47 and finished in 40-50/06, not with a Feralas ride at 56', { skip }, () => {
	const tan = goals('forever/horde/40-50/04-tanaris.guide');
	assert.ok(!tan.some(({ goal }) => is('accept', 2741)(goal)), 'handed in on the spot (#1699): nothing to take in Tanaris');
	const az = goals('forever/horde/40-50/06-azshara.guide');
	const fray = at(az, 'the Frayfeather hippogryphs', (g) => g.t === 'use' && g.quest === 3124);
	const egg = at(az, 'the Hippogryph Egg', (g) => g.t === 'collect' && g.item === 8564);
	const uzeri = at(az, "turnin 3124 (Uzer'i)", is('turnin', 3124));
	assert.ok(fray < egg && egg < uzeri, 'the nests right after the hippogryphs, before Camp Mojache');
	assert.ok((az[egg].step.when || []).some((p) => p.k === 'available' && !p.neg), 'the nests only while the Egg-O-Matic takes an egg');
	const tin = az[at(az, 'turnin 2741', is('turnin', 2741))];
	// The Gadgetzan stop is split in steps (Pestlezugg's `when available` accept is its own step since the E1 sweep,
	// the Egg-O-Matic's hand-in its own since #2561's sweep): the hand-in is on the stop that hands March of the
	// Silithid to Pestlezugg, at most three steps after it, with no travel in between.
	const march = az[at(az, 'turnin 4494', is('turnin', 4494))];
	// (#3529's sweep: Sprinkle's hand-in is a step of its own too, so the stop holds one more step.)
	assert.ok(tin.s >= march.s && tin.s - march.s <= 4, 'on the Gadgetzan stop');
	const between = compiled('forever/horde/40-50/06-azshara.guide').steps.slice(march.s - 1, tin.s);
	assert.ok(between.every((st) => !st.goals.some((g) => ['fly', 'goto', 'hearth'].includes(g.t))), 'no travel between Pestlezugg and the Egg-O-Matic');
	const epl = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	assert.ok(!epl.some(({ goal }) => is('accept', 2741)(goal)), '50-60/05 no longer takes it');
	assert.ok(!epl.some(({ goal }) => goal.t === 'collect' && goal.item === 8564), 'no nests step in 50-60/05');
});


// Players' recordings (0.3.6, Forever-new quest near the path): Kin'weelay offers Locating the Lost City (95770, 3150 XP) once
// The Gurubashi Legends of Old is handed in on 40-50/01's cauldron stop; the cavern entrance is under the Vile Reef just
// west of Grom'gol (2 recorded people found it within 3 minutes), and Kin'weelay is visited again for the trophy skulls.
test('Horde Stranglethorn 40: Locating the Lost City after the legend, the reef on the way south, handed in with the skulls', { skip }, () => {
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const legend = at(stv, 'turnin 95748', is('turnin', 95748));
	const acc = at(stv, 'accept 95770', is('accept', 95770));
	// Horde 40-50 v2: 95748 is normally completed in 30-40/05, and 95770 runs on the N.STV opener before Booty Bay and Jungle Stalkers.
	assert.ok(stv[acc].s >= 0 && stv[legend].s >= 0, 'both 95770 and 95748 catch-up are in 01-stranglethorn-vale');
	const reef = at(stv, 'the Vile Reef goal', (g) => (g.t === 'goto' || is('complete', 95770)(g)) && g.map === 1434 && Math.abs(g.x - 21.8) < 1 && Math.abs(g.y - 27.6) < 1);
	assert.ok(stv[reef].s > stv[acc].s, 'the cavern entrance under the Vile Reef after the accept');
	assert.ok(stv[reef].step.when.some((p) => p.k === 'onquest' && !p.neg && p.q.includes(95770)), 'only with the quest in the log');
	assert.ok(reef < at(stv, 'kill 687', (x) => x.t === 'kill' && x.npc === 687), 'before the jungle stalkers south of the camp');
	const tin = at(stv, 'turnin 95770', is('turnin', 95770));
	assert.ok(tin > reef, 'handed in to Kin\'weelay after the reef');
});


// Players' recordings (0.3.6): Horde 30-40 Hillsbrad's travel step into the Dalaran crater pointed at
// Ricter's own spot, in the middle of the linked guard pairs. Of 6 people on 0.3.5+, 3 worked the camp for 12-35
// minutes with only that travel step showing (the goals, NPCs and the linked-pairs warning are on the next step), 2
// died there, and one person in the whole archive ever stood on Ricter's spot. The step now ends at the
// crater's eastern rim, on the path players walk in from the east, outside the guards' reach (the crater is on the
// 38-39 visit since the level tidy, 2026-11-15).
test('Horde Hillsbrad 30: the walk to the Dalaran crater ends at its rim, not on Ricter', { skip }, () => {
	const steps = compiled('forever/horde/30-40/05-arathi-highlands.guide').steps;
	const crater = steps.findIndex((st) => st.goals.some((g) => g.t === 'collect' && g.quest === 544));
	assert.ok(crater > 0, 'the crater step');
	const walk = steps[crater - 1].goals.find((g) => g.t === 'goto');
	assert.ok(walk && walk.map === 1416, 'the step before is the walk there');
	const yd = (x, y) => Math.hypot((walk.x - x) / 100 * 2800, (walk.y - y) / 100 * 1866.667);
	for (const [who, x, y] of [['Ricter', 20.16, 84.28], ['Alina', 20.34, 86.4], ['Dermot', 19.91, 85.97]]) {
		assert.ok(yd(x, y) >= 60, `${who} is ${Math.round(yd(x, y))} yd from the walk's end`);
	}
	assert.ok(yd(20.16, 84.28) <= 200, 'still at the crater');
});


// Review (0.3.6, Horde Stranglethorn 34, flow): the guide came in by zeppelin and walked from Nesingwary's camp all the way
// down the vale (2,900 yd) to take Booty Bay's quests and flight path, then flew back. It now flies to Ratchet (Gazlowe's
// 1178 and Dizzywig's 1111 handed in on the way), takes the boat to Booty Bay and walks north once: Goblin Sponsorship
// 1180-1182 ride along (Lozgil on the pier, Revilgaz upstairs, Cozzle's footlocker by the geologists' lake), 1183 for the Raceway.
test('Horde Stranglethorn 34: Ratchet and the boat to Booty Bay first, one walk north, Goblin Sponsorship on the way to Revilgaz', { skip }, () => {
	const list = goals(STRANGLETHORN_HORDE);
	const ratchet = at(list, 'fly Ratchet', (g) => g.t === 'fly' && /Ratchet/.test(g.location || ''));
	const hand = at(list, 'turnin 1178', is('turnin', 1178));
	const take = at(list, 'accept 1180', is('accept', 1180));
	assert.ok(ratchet < hand && list[take].s === list[hand].s && take > hand, 'Gazlowe offers 1180 on the 1178 hand-in, in Ratchet');
	assert.ok(at(list, 'turnin 1111', is('turnin', 1111)) < at(list, 'getfp Booty Bay', (g) => g.t === 'getfp' && /Booty Bay/.test(g.location || '')), 'Dizzywig before the boat');
	const bb = at(list, 'turnin 1180', is('turnin', 1180));
	const gromgol = at(list, "getfp Grom'gol", (g) => g.t === 'getfp' && /Grom'gol/.test(g.location || ''));
	for (const q of [1181, 575, 605, 213, 189, 201]) assert.ok(at(list, `accept ${q}`, is('accept', q)) < gromgol, `${q} taken in Booty Bay before the walk north`);
	assert.ok(bb < gromgol, 'Lozgil and Revilgaz on the first Booty Bay stop');
	// Since the Horde 0.4.0 audit (round 2) Goblin Sponsorship part 4 (1182: Foreman Cozzle 38 and the Venture Co.
	// Agents 39 at about 34) is left out of the solo route.
	assert.ok(!list.some(({ goal }) => goal.quest === 1182), 'no Cozzle errand');
	const flights = list.filter(({ goal }) => goal.t === 'fly' && /Booty Bay/.test(goal.location || ''));
	assert.ok(flights.length >= 1, 'flights to Booty Bay for hand-ins and the Ratchet boat');
	// Since the 0.4.0 audit Goblin Sponsorship's last part (1183, to Pozzik at 43) is taken on the 40-50 guide's first
	// Booty Bay stop, not carried from here through four guides.
	assert.ok(!list.some(({ goal }) => is('accept', 1183)(goal)), '1183 is not taken at 36');
	const h04 = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	assert.ok(!h04.some(({ goal }) => [1178, 1111, 1180].includes(goal.quest)), 'Dustwallow\'s Ratchet stop keeps only Mebok');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides;
	assert.ok(rf.include.some((e) => e.q === 1180), 'a route-fix include keeps 1180');
	assert.ok(rf.include.some((e) => e.q === 1182 && /^Horde route\b/.test(e.reason)), 'a route-fix include routes 1182 at 40 (fix round 2026-11-20)');
});


// Seam Horde 30-40/40-50 (0.3.6, with the 30-40 owner): Gazlowe in Ratchet gives Goblin Sponsorship part 2 (1180) on
// 30-40/04's stop; its ender Wharfmaster Lozgil and part 3's ender Baron Revilgaz (1181) stand in Booty Bay, so both go
// in on 40-50/01's first Booty Bay stop, beside MacKinley. Part 4 (1182) stays off the loop.
test('Horde Stranglethorn 40: Goblin Sponsorship parts 2 and 3 handed in on the first Booty Bay stop', { skip }, () => {
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const lozgil = at(stv, 'turnin 1180', is('turnin', 1180));
	const take = at(stv, 'accept 1181', is('accept', 1181));
	const baron = at(stv, 'turnin 1181', is('turnin', 1181));
	const mack = at(stv, 'accept 606', is('accept', 606));
	assert.ok(lozgil < take && take < baron, 'Lozgil, then Revilgaz');
	for (const i of [lozgil, take, baron]) assert.equal(stv[i].s, stv[mack].s, "on MacKinley's Booty Bay stop");
	assert.ok(at(stv, 'accept 1182', is('accept', 1182)) > baron, 'part 4 after Revilgaz takes part 3 (routed at 40 since the fix round, 2026-11-20)');
});


// Final route review (0.3.6): Tanaris Field Sampling (654) runs on a two-hour timer from the moment its power source is
// used. It was started on the first Gadgetzan stop, with Marvon, Scrimshank's hive and OOX-17/TN's optional escort under
// the timer (80-100 minutes); the power source is now used on the way back north, the dunes south of Gadgetzan sampled,
// and the kit handed in on the stop right after.
test('Horde Tanaris 46: Tanaris Field Sampling started after Scrimshank, handed in right after the dunes', { skip }, () => {
	const tan = goals('forever/horde/40-50/04-tanaris.guide');
	const take = at(tan, 'accept 654', is('accept', 654));
	const gear = at(tan, 'collect 8593 (Scrimshank)', (g) => g.t === 'collect' && g.quest === 10);
	const marvon = at(tan, 'turnin 3161', is('turnin', 3161));
	const ox = tan.findIndex(({ goal }) => is('accept', 648)(goal));
	assert.ok(marvon < take && gear < take && ox < take, 'Marvon, the hive and the escort come before the timer starts');
	const sample = tan.findIndex(({ goal }) => goal.t === 'collect' && goal.quest === 654);
	assert.equal(tan[sample].s, tan[take].s, 'sampled on the step that starts it');
	const tin = at(tan, 'turnin 654', is('turnin', 654));
	assert.equal(tan[tin].s, tan[sample].s + 1, 'handed in on the next step');
});


// Horde 40-50/01 (0.3.6): Excelsior (628, 2850 XP) from Drizzlik with the Snapjaw skins on the first
// Booty Bay stop; the Elder Saltwater Crocolisk (level 38 elite, shared spawns) lives on the coast the route walks from
// Zul'Kunda back to Grom'gol, so its skin is an optional goal there and goes in on the next Booty Bay stop.
test('Horde Stranglethorn 40: Excelsior from Drizzlik, the elder crocolisk on the Zul\'Kunda coast, optional', { skip }, () => {
	const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
	const take = at(stv, 'accept 628', is('accept', 628));
	assert.equal(stv[take].s, stv[at(stv, 'turnin 577', is('turnin', 577))].s + 1, 'right after the Snapjaw skins');
	// Horde 40-50 v2: Zul'Kunda (584) moved to 02-feralas, so Excelsior's optional crocolisk skin and Drizzlik turnin follow there.
	const fer = goals('forever/horde/40-50/02-feralas.guide');
	const skin = at(fer, 'collect 4105', (g) => g.t === 'collect' && g.quest === 628);
	assert.ok(fer[skin].goal.optional, 'the croc may be down: optional');
	const tin = at(fer, 'turnin 628', is('turnin', 628));
	assert.ok(tin > skin && fer[tin].goal.optional, 'handed in on 02\'s Booty Bay stop, optional');
});


// Review (0.3.6, Horde Desolace 34): Claim Rackmore's Treasure (6161, 2,800 XP) was left out although its log, both keys
// and its chest lie on the coast the guide works: the silver key from the clam beds' Drysnap crabs, the golden key from the
// Slitherblade naga, the chest beside the Serpent Statue. The coast is now one walk north after Thunder Axe Fortress.
// Level tidy (2026-11-15): the Book of the Ancients (6027) left the Horde route, so the chest has its own step.
test('Horde Desolace 34: Rackmore\'s Treasure on one walk north along the coast, after Thunder Axe Fortress', { skip }, () => {
	const list = goals('forever/horde/30-40/02-thousand-needles.guide');
	assert.equal(list.filter(({ goal }) => goal.quest === 6027).length, 0, 'no Book of the Ancients');
	const take = at(list, 'accept 6161', is('accept', 6161));
	const silver = at(list, 'silver key', (g) => g.t === 'collect' && g.item === 15878);
	const gold = at(list, 'golden key', (g) => g.t === 'collect' && g.item === 15881);
	const chest = at(list, 'turnin 6161', is('turnin', 6161));
	assert.ok(at(list, 'turnin 5741', is('turnin', 5741)) < take, 'after the Sceptre is back with Azore');
	assert.ok(take < silver && silver < gold && gold < chest, 'log, crabs, naga, chest');
	assert.ok(at(list, 'interact 177784 (clams)', (g) => g.t === 'interact' && g.object === 177784) > take, 'the clams come after the log');
	assert.ok(list.every(({ goal }) => !goal.only), 'no race or class filter');
});


// Hand-in order sweep (0.3.6, Horde 40-60): talk goals are taken in written order. On 40-50/02's Undercity stop
// (reached via Stonard -> Grom'gol -> zeppelin Undercity), Zinge's errand runs Zinge -> Alessandro Luca -> Zinge,
// and Keeper Bel'dugur (728) stands between Luca and Zinge.
test('Horde Undercity 45: Yagyin\'s Digest to Bel\'dugur between Luca and Zinge', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const luca = at(list, 'turnin 232', is('turnin', 232));
	const bel = at(list, 'turnin 728', is('turnin', 728));
	const zinge = at(list, 'turnin 238', is('turnin', 238));
	assert.ok(luca < bel && bel < zinge && list[bel].s === list[luca].s && list[zinge].s === list[luca].s, 'Luca, Bel\'dugur, Zinge on one stop');
});


// Horde 50-60/07 (0.3.6): Salve via Hunting (5887, 4200 XP) from Maybess at the Emerald Sanctuary once
// Cleansing Felwood is done; its Corrupted Soul Shards drop from the Jaedenar and Shadow Hold cultists the guide fights
// for Greta, and Maybess stands on the way out and back. The XP comes off the closing grind to 60.
test('Horde Felwood 59: Salve via Hunting on the way to Jaedenar, shards in Shadow Hold, handed in before Greta', { skip }, () => {
	const fw = goals('forever/horde/50-60/05-eastern-plaguelands.guide'); // Greta's chain on 05's Felwood stop since 2026-11-20
	// Handed in on the spot (#1699): nothing to take from Maybess first.
	assert.ok(!fw.some(({ goal }) => is('accept', 5887)(goal)), 'no accept');
	const shards = at(fw, 'collect 11515', (g) => g.t === 'collect' && g.item === 11515 && g.count === 6);
	assert.equal(fw[shards].s, fw[at(fw, 'kill 9861', (g) => g.t === 'kill' && g.quest === 5242)].s, 'with A Final Blow in Shadow Hold');
	const tin = at(fw, 'turnin 5887', is('turnin', 5887));
	assert.ok(tin > shards && tin < at(fw, 'turnin 5242', is('turnin', 5242)), 'handed in on the way back to Greta');
	assert.ok((fw[tin].step.when || []).some((p) => p.k === 'available' && !p.neg), 'only when Maybess takes it');
});


// Flow (0.3.6, Horde 40-50/03): the solo top-up that stands in for Mok'Morokk's group challenge was written after the
// Brood of Onyxia hand-in at Brackenwall, but it grinds the Firemane scouts on the Wyrmbog's northern edge: a ride
// back south and north again (about 1,200 yd each way). It now comes right after the eggs, in the Wyrmbog, before the
// ride back, with its level lowered by the hand-in's 4850 XP.
test('Horde Dustwallow 45: no solo grind top-up needed in the Wyrmbog (Routes v2)', { skip }, () => {
	const list = goals('forever/horde/40-50/03-feralas.guide');
	assert.equal(list.filter(({ goal }) => goal.t === 'level').length, 0, 'no level grind hold in 03-feralas');
});


// Flow (0.3.6, Horde 50-60/02): Maybess Riverbreeze stands in the Emerald Sanctuary with Greta and Taronn. Cleansing
// Felwood had a Sanctuary stop of its own each way: Deadwood -> Sanctuary -> Jaedenar to take it, and Ror (south end of
// Deadwood) -> Sanctuary -> the Deadwood top-up to hand it in. Both now ride on the Sanctuary stops the guide makes.
test('Horde Felwood 53: Cleansing Felwood taken and handed in on the Sanctuary stops, no extra trips', { skip }, () => {
	const fw = goals('forever/horde/50-60/02-felwood.guide');
	const take = at(fw, 'accept 4102', is('accept', 4102));
	assert.equal(fw[take].s, fw[at(fw, 'accept 5156', is('accept', 5156))].s, 'on the arrival stop');
	// (2026-11-20: the hand-ins moved to 50-60/03's ride north from Splintertree Post, Ror at the border first, then the
	// Sanctuary: still one Sanctuary stop each way.)
	const ws = goals('forever/horde/50-60/03-winterspring.guide');
	const tin = at(ws, 'turnin 4102', is('turnin', 4102));
	// Routes v2: 03 rides south from Bloodvenom through Emerald Sanctuary (5156/4102) to Overlord Ror (6162) at the border.
	const taronn = at(ws, 'turnin 5156', is('turnin', 5156));
	assert.ok(ws[tin].s > ws[taronn].s && ws[tin].s - ws[taronn].s <= 4, "on Taronn's Sanctuary stop");
	const ror = at(ws, 'collect 15879', (g) => g.t === 'collect' && g.quest === 6162);
	assert.ok(ror > tin, 'Ror at the border on the way south from the Sanctuary');
	assert.ok(![...fw, ...ws].some(({ goal }) => goal.t === 'level' && goal.grind === 7155), 'no Deadwood top-up');
});


// Seam Horde 30-40/40-50 (0.3.6, with the 30-40 owner): Baron Revilgaz's Goblin Sponsorship part 5 (1183, taken on
// Horde 30-40/03's second Booty Bay stop) goes to Pozzik on 40-50/02's Mirage Raceway stop; The Eighteenth Pilot
// (1186) is a word with Razzeric beside him. Razzeric's Tweaking (1187) sends you to south Tanaris and back: left out.
test('Horde Raceway 43: Goblin Sponsorship to Pozzik and The Eighteenth Pilot on the Raceway stop', { skip }, () => {
	// Since the Horde 0.4.0 audit (round 2) Goblin Sponsorship part 4 (1182) is left out of the solo route, so its
	// parts 5 and 6 (1183 to Pozzik, 1186 to Razzeric) are not routed either.
	const fl = goals('forever/horde/40-50/02-feralas.guide');
	// Fix round 2026-11-20: 1182 is routed on 40-50/01 at 40, so 1183 and 1186 go to Pozzik and Razzeric here; 1187 stays out.
	const race = fl[at(fl, 'turnin 1183', is('turnin', 1183))].s;
	assert.equal(fl[at(fl, 'turnin 1186', is('turnin', 1186))].s, race, 'The Eighteenth Pilot on the same raceway stop');
	// Horde 40-50 v2: Razzeric's Tweaking (1187) is accepted here, gathered in Dustwallow (03), and turned in on 04.
	assert.equal(fl[at(fl, 'accept 1187', is('accept', 1187))].s, race, '1187 accepted on the raceway stop');
	const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides;
	assert.ok(rf.include.some((e) => e.q === 1182 && /^Horde route\b/.test(e.reason)), 'a route-fix include routes 1182 at 40 (fix round 2026-11-20)');
});


// Flow pass (0.3.6, Horde 50-60): Darrowshire (Pamela's doll, Zaeldarr, Uncle Carlin) and the Marlene/Chromie chain
// closed 50-60/01 at about level 52.4 among Darrowshire's level 54-57 mobs. They now
// open 50-60/05 (about 56): Light's Hope Chapel on the road in (flight path, bind), Darrowshire, back to the chapel,
// the flight to Tarren Mill for Marlene and Chromie, the flight back to Carlin for Heroes and Villains of Darrowshire.
// Terrordale (Augustus' book, A Plague Upon Thee's termites) moved from 01 to 02's Tirion stop, a river away.
test('Horde Plaguelands: Darrowshire at 56 in the Eastern Plaguelands guide, not at 52 in the Un\'Goro guide', { skip }, () => {
	const un = goals('forever/horde/50-60/01-un-goro-crater.guide');
	assert.ok(!un.some(({ goal }) => [5149, 5152, 5241, 5153, 5154, 5210, 6021, 6164].includes(goal.quest)), 'none of it in 01');
	assert.ok(!un.some(({ goal }) => goal.t === 'getfp' && /Light's Hope/.test(goal.location || '')), 'no Light\'s Hope flight path in 01');
	// Routes v2: 01-un-goro is pure Kalimdor; the Bulwark/Scarlet/Janice pass runs at the end of 04-azshara (ending on 5051).
	const a4 = goals('forever/horde/50-60/04-azshara.guide');
	assert.equal(a4.filter(({ goal }) => goal.quest).pop().goal.quest, 5051, '04 ends at Janice Felstone, after the Scarlet camp');
	// Terrordale: termites (5901) run in Phase 1 after Tirion; Augustus's book (6164) runs in Phase 2 after Of Lost Honor (5845) at 56.5+.
	const tep = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const tirion = at(tep, 'accept 5542', is('accept', 5542));
	const book = at(tep, 'collect 15884', (g) => g.t === 'collect' && g.quest === 6164);
	const termites = at(tep, 'collect 15043', (g) => g.t === 'collect' && g.quest === 5901);
	assert.ok(tirion < at(tep, 'accept 6164', is('accept', 6164)) && tirion < termites && termites < book, 'Terrordale after Tirion');
	assert.ok(at(tep, 'turnin 5901', is('turnin', 5901)) > termites, 'the termites to the Bulwark on the ride west (05 since 2026-11-20)');
	const ep = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const fp = at(ep, 'getfp LHC', (g) => g.t === 'getfp' && /Light's Hope/.test(g.location || ''));
	const pam = at(ep, 'turnin 5149', is('turnin', 5149));
	const marlene = at(ep, 'turnin 5152', is('turnin', 5152));
	const brother = at(ep, 'turnin 5210', is('turnin', 5210));
	const villains = at(ep, 'accept 5181', is('accept', 5181));
	// Darrowshire + Marlene + Chromie run before Light's Hope Chapel so Andorhal is visited once (no mid-EPL Tarren Mill ping-pong).
	assert.ok(pam < marlene && marlene < fp && fp < brother && brother < villains, 'Darrowshire, Marlene and Chromie, then Light\'s Hope and Carlin');
	const flyBack = ep.slice(0, fp).some(({ goal }) => goal.t === 'fly');
	assert.ok(!flyBack, 'no flight to Light\'s Hope before its flight path is learnt');
	assert.ok(at(ep, 'turnin 6164', is('turnin', 6164)) > villains, 'Augustus takes the book back on the Terrordale stop');
});


// rockzors (#1616): "Centaur Bounty: the arrow moves through all the centaur camps but the target button names
// the same five everywhere (Magram Scout and four Kolkar)." Centaur Ears drop from every tribe in Desolace and the
// collect's spots run through all their camps: the goal now says which mobs spawn at each spot (`fromNpcsAt`), and
// the button names the spot the arrow takes. A camp of each tribe names its own centaurs first and no other tribe's.
// Alliance Desolace (30-40/02) works the ears in Kolkar Village only since the 0.4.3 route review (next case): its
// spots are the Kolkar camps, and each still names its own Kolkar, which is what this report asked for. The Maraudine
// (36-39) are 3 or more levels above the level 31 quest and drop the ears beside the near tribes, so the collect
// passes their camps over (#2744): no spot names them.
test('Desolace: Centaur Bounty: pinned to the Valley of Spears away from Mulara (#1616)', { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const { goal } = list[at(list, 'collect 6067 quest 1366', (g) => g.t === 'collect' && g.item === 6067 && g.quest === 1366)];
	assert.ok(goal.map === 1443 && Math.hypot(goal.x - 34.5, goal.y - 56.7) < 2, `1366 pinned at the Valley of Spears eastern edge (${goal.map} ${goal.x},${goal.y})`);
});


// creazy231's report (#1660): a Tauren Druid at 29 who skipped the 22-25 Hillsbrad guide opened Horde 30-40/01 with
// Battle of Hillsbrad 532, 539, 541 and Infiltration 533 hidden ("needs Battle of Hillsbrad / The Rescue from Hillsbrad
// Foothills"). The guide brings Battle of Hillsbrad 527-528 and The Rescue back for that character. Since #5241 (Fitz,
// Horde 30, 3 Dec: "a lot of quests I'm repeating at this location") the catch-up rides the three loops the guide walks
// anyway, as each part opens on the hand-in of the one before at Tarren Mill: The Rescue (Durnholde Keep, east of the
// river) and the fields (527) on the river loop, the peasants (528) on the yeti loop, the smithy (529) on the way to the
// mine. Players' recordings: catch-up characters walked out of Tarren Mill and back 12 times in this guide (median, 10
// people), the others 5 (10 people). The town hall (532) and the mine's foreman (539) would be two more walks for them:
// their steps are only for whoever carries the part before. The Rescue stays: the quest data gives Infiltration (533) it
// as its prerequisite, and Durnholde is a short detour from the river.
const HILLSBRAD_3040 = 'forever/horde/30-40/01-hillsbrad-foothills.guide';

const TAUREN_DRUID_29 = { race: 'Tauren', raceName: 'Tauren', faction: 'Horde', cls: 'DRUID', className: 'Druid', level: 29 };

// Per quest of the Hillsbrad chains: the statuses of its accept goals, and what the plan left out (guide.hidden).
function hillsbradChains(before) {
	return engineRun(HILLSBRAD_3040, TAUREN_DRUID_29, {
		before,
		script: `local out, hidden = {}, {}
			for i = 1, #E.GetGuide().steps do
				for _, g in ipairs(E.GetStepView(i).goals) do
					if g.t == "accept" and ({ [527] = 1, [528] = 1, [529] = 1, [532] = 1, [533] = 1, [539] = 1, [541] = 1 })[g.quest] then
						out[tostring(g.quest)] = (out[tostring(g.quest)] and out[tostring(g.quest)] .. "," or "") .. g.status
					end
				end
			end
			for q in pairs(E.GetGuide().hidden or {}) do hidden[#hidden + 1] = q end
			table.sort(hidden)
			emit({ accepts = out, hidden = hidden })`,
	});
}


test("#5241 (and #1660): Hillsbrad 30-40's catch-up rides the loops the guide walks anyway", { skip }, () => {
	const list = goals(HILLSBRAD_3040);
	const first = (what, pred, from = 0) => {
		const i = list.findIndex((e, k) => k >= from && pred(e.goal));
		assert.ok(i >= 0, `${what} is in the guide`);
		return i;
	};
	const blossoms = first('the Mudsnout blossoms', (g) => g.t === 'collect' && g.quest === 509);
	const rod = first("Helcular's Rod", (g) => g.t === 'collect' && g.quest === 552);
	const skulls = first("Samsa's skulls in the mine", (g) => g.t === 'collect' && g.quest === 546);
	const fields = first('the fields (527)', (g) => g.t === 'kill' && g.quest === 527);
	const peasants = first('the peasants (528)', (g) => g.t === 'kill' && g.quest === 528);
	const in527 = first('turnin 527', is('turnin', 527));
	const in528 = first('turnin 528', is('turnin', 528));
	assert.ok(blossoms < fields && fields < in527 && in527 < peasants, 'the fields on the loop to the smithy, handed in before the peasants');
	assert.ok(peasants < in528 && in528 < skulls && skulls < rod, 'the peasants handed in before the mine, and Helcular\'s Rod deferred after the mine');
	const smithy = first('the smithy for the catch-up', (g) => g.t === 'kill' && g.quest === 529, in528);
	assert.ok(smithy < skulls, 'the catch-up smithy on the way to the mine');
	for (const [i, q] of [[fields, 527], [peasants, 528], [smithy, 529]]) assert.ok(holdsQuest(list[i].step, q), `${q}'s work only while it is carried`);
	const river = first('the river loop', (g) => g.t === 'collect' && g.quest === 7321);
	const lock = first("Durnholde's locks (498)", (g) => g.t === 'interact' && g.quest === 498);
	const in498 = first('turnin 498', is('turnin', 498));
	assert.ok(river < lock && lock < blossoms && blossoms < in498 && in498 < rod, 'The Rescue on the river loop: Durnholde between the river and the gnolls, handed in before the yeti loop');
	assert.ok(holdsQuest(list[lock].step, 498) && holdsQuest(list[in498].step, 498), "Durnholde and Krusk's hand-in only while The Rescue is carried");
	for (const { step, goal } of list.filter(({ goal }) => [532, 539].includes(goal.quest))) {
		assert.ok([529, 532, 539].some((q) => holdsQuest(step, q)), `${goal.t} ${goal.quest}: only for a character carrying the part before`);
	}
	assert.ok(at(list, 'turnin 529', is('turnin', 529)) < at(list, 'accept 532', is('accept', 532)), '529 handed in before 532 is taken');
	const out = hillsbradChains('');
	assert.deepEqual(Object.values(out.hidden), [], 'nothing shown as needing another guide'); // an empty Lua table comes back as {}
	assert.ok(!/skipped|na/.test(out.accepts['527']), `527 is open: ${out.accepts['527']}`);
});


test("creazy231's report (#1660): a player who did the 22-25 Hillsbrad guide sees none of the catch-up", { skip }, () => {
	// The 22-25 guide hands in 527, 528 and 498; 529 is this guide's.
	const out = hillsbradChains('w.complete({ 527, 528, 498 })');
	assert.deepEqual(Object.values(out.hidden), []);
	// Not in the guide, or in a step that does not apply to them ("na").
	for (const q of ['527', '528']) assert.ok(/^(na,?)*$/.test(out.accepts[q] || ''), `no ${q} step for them: ${out.accepts[q]}`);
	const arrival = (out.accepts['529'] || '').split(',')[0];
	assert.ok(arrival && !/skipped|na/.test(arrival), `529 is open on arrival: ${out.accepts['529']}`);
});


// #5241: the catch-up takes 529 at the yeti loop's return, when the first return's 529 hand-in is already behind it;
// that step must not pull the arrow back to Tarren Mill for a hand-in of a part not done yet (the smithy comes on the
// way to the mine). Played to the end in the addon, as a catch-up character and as one who did the 22-25 guide.
test('#5241: Hillsbrad 30-40 plays to the end for a catch-up character, the arrow never back for an unfinished 529', { skip }, () => {
	const pack = buildSimPack([HILLSBRAD_3040]);
	try {
		const g = pack.guides.find((x) => x.id === HILLSBRAD_3040.slice(0, -6));
		for (const [who, before] of [['catch-up', ''], ['did the 22-25 guide', 'w.complete({ 527, 528, 498 })']]) {
			const [out] = playGuide(pack, g, { race: 'Orc', faction: 'Horde', cls: 'WARRIOR', before });
			assert.equal(out.stuck, undefined, `${who}: ${JSON.stringify(out.stuck)}`);
			assert.ok(out.done, `${who}: reaches the end`);
		}
	} finally {
		pack.dispose();
	}
});


// Kolbi's report (#1776, Skyborne Druid 31, 0.3.6): "Dangerous! makes you split 4 kills between a few steps". Since the
// level tidy (2026-11-15) Dangerous! (567) is taken from the Tarren Mill poster in this guide: Farmer Kalaba and Citizen
// Wilkes come with Battle of Hillsbrad 529 at the smithy, the clerk and the miner with this guide's town hall (532) and
// Azurelode Mine (539) visits, as players' recordings show. A character who carried it from an older 22-25 guide with
// 529 already handed in keeps the clerk and the miner open.
function dangerousKills(before) {
	return engineRun(HILLSBRAD_3040, TAUREN_DRUID_29, {
		before,
		script: `local out = {}
			for i, step in ipairs(E.GetGuide().steps) do
				for k, g in ipairs(step.goals) do
					if g.t == "kill" and g.quest == 567 then
						local key = tostring(g.oi)
						out[key] = (out[key] and out[key] .. "," or "") .. E.GetStepView(i).goals[k].status
					end
				end
			end
			emit(out)`,
	});
}


test("Kolbi's report (#1776): Hillsbrad 30-40's catch-up kills Dangerous!'s Kalaba with the peasants and Wilkes at the smithy", { skip }, () => {
	const list = goals(HILLSBRAD_3040);
	const stepOf = (pred, what) => list[at(list, what, pred)].step;
	const kill = (npc, q, oi) => (g) => g.t === 'kill' && g.quest === q && g.oi === oi && g.npc === npc;
	assert.ok(at(list, 'accept 567', is('accept', 567)) < at(list, 'Farmer Kalaba', kill(2451, 567, 4)), 'taken from the poster first');
	// Since #5241 the catch-up's fields (527) ride the loop to the town, so Kalaba, south-east of the town, comes with
	// them for a catch-up character and with the smithy (529) for everyone else.
	const stepsWith = (pred) => new Set(list.filter(({ goal }) => pred(goal)).map(({ step }) => step));
	const kalaba = stepsWith(kill(2451, 567, 4));
	for (const step of stepsWith(kill(2404, 529, 1))) assert.ok(kalaba.has(step), 'Kalaba with every smithy step');
	for (const step of stepsWith(kill(2266, 527, 1))) assert.ok(kalaba.has(step), "Kalaba with the catch-up's fields");
	assert.equal(stepOf(kill(2449, 567, 2), 'Citizen Wilkes'), stepOf(kill(2404, 529, 1), 'the smithy'), 'Wilkes at the smithy');
	assert.equal(stepOf(kill(2448, 567, 1), 'the clerk'), stepOf(kill(2387, 532, 2), 'the town hall'), 'the clerk in the town hall, with 532');
	const miner = at(list, 'the miner', kill(2450, 567, 3));
	const foreman = at(list, "the mine's foreman (539)", kill(2269, 539, 2));
	assert.ok(Math.abs(list[miner].s - list[foreman].s) <= 1, 'the miner in the mine, beside the foreman for 539');
	// Carried from the 22-25 guide with nothing killed, Battle of Hillsbrad caught up to the smithy part (529): every
	// kill has an open step.
	const carried = dangerousKills('w.complete({ 527, 528 }); w.onQuest(529, { 1 }); w.onQuest(567, { 1, 1, 1, 1 })');
	for (const oi of ['1', '2', '3', '4']) assert.ok(carried[oi] && carried[oi].split(',').some((s) => !/skipped|na|done/.test(s)), `567.${oi} is open: ${carried[oi]}`);
	// A character who did the 22-25 guide and this guide's smithy (529 handed in) sees no catch-up step: Kalaba and
	// Wilkes are behind them.
	const followed = dangerousKills('w.complete({ 527, 528, 529, 498 }); w.onQuest(567, { { required = 1, fulfilled = 0 }, { required = 1, fulfilled = 1 }, { required = 1, fulfilled = 0 }, { required = 1, fulfilled = 1 } })');
	assert.ok(/^(na,?)*$/.test(followed['2']), `no Wilkes step for them: ${followed['2']}`);
	assert.ok(/^(na,?)*$/.test(followed['4']), `no Kalaba step for them: ${followed['4']}`);
	for (const oi of ['1', '3']) assert.ok(followed[oi].split(',').some((s) => !/skipped|na|done/.test(s)), `567.${oi} is open: ${followed[oi]}`);
});

// Discord (Bright and others, 2026-11-09): Hillsbrad & Arathi was labelled 29-32 (29-33 since #1660) but most of its
// quests were 32-34 ("the group one"). Since the level tidy (2026-11-15) the Hillsbrad guide keeps only the quests at
// its 29-31 label (Tarren Mill's 33-36 quests and Hammerfall's chain moved to the 38-39 visit), and its pitch says so.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: Discord: the guide says why its quests run above its 29-33 label', { skip }, () => {
	const g = compiled('forever/horde/30-40/01-hillsbrad-foothills.guide');
	assert.deepEqual([g.minLevel, g.maxLevel], [29, 31], 'the label stays the route\'s character levels');
	assert.match(g.pitch || '', /at or under your level/, 'the pitch says its quests fit the label');
	const hills = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	for (const q of [553, 677]) assert.ok(!hills.some(({ goal }) => goal.quest === q), `${q} is not in the 29-31 guide`);
	for (const q of [544, 676]) assert.deepEqual(hills.filter(({ goal }) => goal.quest === q).map(({ goal }) => goal.t), ['accept'], `${q} is only taken in the 29-31 guide (pick up now, do later)`);
});


// #1556's follow-up (#1797's triage): an item whose only sources are one or two creatures (no object, no vendor) names
// them whatever their drop chance. Kron's Amulet (4891, 10% from the two Dreadmaw Crocolisks), Rackmore's Silver Key
// (15878, 15% from the Drysnap Crawlers and Pincers) and the Pristine Yeti Horn (12367, 10% from the Ice Thistle
// Matriarch and Patriarch) read "Collect" with no source under the 20% bar.
test("#1556's follow-up: an item only one or two creatures drop names them at any chance", { skip }, () => {
	for (const [guide, item, ids] of [
		['forever/horde/orc/01-durotar.guide', 4891, [3110, 3231]],
		['forever/horde/30-40/02-thousand-needles.guide', 15878, [11562, 11563]],
	]) {
		const list = goals(guide);
		const { goal } = list[at(list, `${guide}: collect ${item}`, (g) => g.t === 'collect' && g.item === item)];
		assert.equal(goal.fromKind, 'npc', `${guide}: ${item} names its droppers`);
		assert.deepEqual([goal.fromId, goal.fromAlsoId].filter((x) => x != null).sort((a, b) => a - b), ids.filter((id) => refData().spawns('npc', id).length), `${guide}: ${item} names every located dropper`);
	}
});


// Helcular's Revenge (553, Horde 30-40/01-hillsbrad-foothills): the grave lies inside Southshore, an Alliance town
// (4 abandons in players' recordings), between level 55 guards. Since the level tidy (2026-11-15, #1925) the quest is
// left out of the Horde route (its yetis were over the players too), so no Horde guide sends anyone into Southshore's
// graveyard.
test('forever/horde/30-40/01-hillsbrad-foothills.guide: Helcular\'s grave is approached from the north-east, clear of Southshore guards', { skip }, () => {
	// Horde 30-40 v2: 553 stays out of 01-hillsbrad (at 30) and runs at 37+ in 05-arathi with a north-east approach warning.
	assert.ok(!goals('forever/horde/30-40/01-hillsbrad-foothills.guide').some(({ goal }) => goal.quest === 553), '01-hillsbrad: no Helcular\'s grave at 30');
	const g05 = goals('forever/horde/30-40/05-arathi-highlands.guide');
	const grave = g05[at(g05, 'turnin 553', is('turnin', 553))];
	assert.match([grave.step.note, grave.step.tip].flat().filter(Boolean).join(' '), /north-east.*clear of Southshore/i, 'warns to approach from the north-east clear of Southshore guards');
});


// The #1791 sweep: Alas, Andorhal's shard (105) comes from Araj's Phylactery at Araj the Summoner's feet, a level
// 61 elite among elite Skeletal Warlords, and the Horde 50-60 route sent every character there. It is asked as a
// group quest, accept to turn-in. Since the 2026-11-20 Horde 50-60 flow rework the Western Plaguelands work is one sweep
// in 50-60/05, whose Andorhal tower hand-in (5098, Alas, Andorhal's prerequisite) is taken in 02: a character starting
// the route at 05 could never be offered it, so the quest is left out of the Horde route and no character is sent to Araj.
test('the #1791 sweep: no solo Horde character is sent to Araj for Alas, Andorhal', { skip }, () => {
	for (const n of ['01-un-goro-crater', '02-felwood', '03-winterspring', '04-azshara', '05-eastern-plaguelands', '06-silithus', '07-felwood']) {
		const guide = `forever/horde/50-60/${n}.guide`;
		for (const { step, goal } of goals(guide).filter(({ goal }) => goal.quest === 105)) {
			assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(105) && !p.neg), `${guide}: ${goal.t} 105 is under when group 105`);
		}
	}
});


// mylons's report (#1893): Stranglethorn Vale's Cozzle's Footlocker step showed to a player without Goblin
// Sponsorship's footlocker part (1182), whose accept on the Booty Bay stop was hidden because the chain before it
// was not done, and its Cozzle's Key line (5851, not tied to the quest) sent them to farm Foreman Cozzle. The key
// drops only while 1182 is in the log (players' recordings; CMaNGOS has it as a quest-only drop). A guide-fixes
// record gives the step `when onquest 1182`, which holds every line of the step, the key's too. The guide is
// generated: until the maintainer's build writes the record in, the check plays the guide with it written in
// the way the writer does (after the step's title and its `only`/`zone` lines).
test("mylons's report (#1893): the Cozzle's Footlocker step waits until Goblin Sponsorship (1182) is in the log", { skip }, () => {
	const guide = 'forever/horde/30-40/03-stranglethorn-vale.guide';
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	const rec = fixes.find((f) => f.issue === 1893);
	assert.ok(rec, 'the gate is a guide-fixes record');
	assert.deepEqual([rec.faction, rec.at, rec.when], ['Horde', { quest: 1182, goal: 'objective', objective: 1 }, 'onquest 1182']);
	// Since the Horde 0.4.0 audit (round 2) Goblin Sponsorship part 4 is left out of the solo route (Foreman Cozzle 38
	// and the Venture Co. Agents 39 at about 34): with no Cozzle step, the record stays for a build that brings it back.
	if (!goals(guide).some(({ goal }) => goal.quest === 1182)) {
		const rf = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides;
		const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide'); // 1182 is routed at 40 since the fix round (2026-11-20)
		const box = stv[at(stv, 'collect 5852 quest 1182', (g) => g.t === 'collect' && g.item === 5852 && g.quest === 1182)];
		assert.ok((box.step.when || []).some((p) => p.k === 'onquest' && [p.q].flat().includes(1182)), 'the 40-50 footlocker step waits for 1182');
		assert.equal(stv[at(stv, "collect 5851 (Cozzle's Key)", (g) => g.t === 'collect' && g.item === 5851)].s, box.s, "Cozzle's Key on the footlocker's step");
		return;
	}
	// The key's line shares the anchored objective's step, so the step's gate holds it too.
	const list = goals(guide);
	const blueprints = list[at(list, 'collect 5852 quest 1182', (g) => g.t === 'collect' && g.item === 5852 && g.quest === 1182)];
	const key = list[at(list, "collect 5851 (Cozzle's Key)", (g) => g.t === 'collect' && g.item === 5851)];
	assert.equal(key.s, blueprints.s, "Cozzle's Key is on the blueprints' step");
	// The guide as a build writes it.
	const lines = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8').split('\n');
	const anchor = lines.findIndex((l) => /^\s+collect 5852 quest 1182(\.1)?(\s|$)/.test(l));
	let title = anchor;
	while (!/^step\s/.test(lines[title])) title--;
	let end = anchor;
	while (end + 1 < lines.length && /^\s/.test(lines[end + 1])) end++;
	if (!lines.slice(title + 1, end + 1).some((l) => l.trim() === `when ${rec.when}`)) {
		let k = title + 1;
		while (/^\s+(only|zone|when)\s/.test(lines[k])) k++;
		lines.splice(k, 0, `  when ${rec.when}`);
	}
	const who = { race: 'Scourge', raceName: 'Undead', faction: 'Horde', cls: 'PALADIN', className: 'Paladin', level: 35 };
	const view = (before) => Object.values(engineRun(guide, who, {
		text: lines.join('\n'),
		before,
		script: `local out = {}
			for _, g in ipairs(E.GetStepView(${key.s}).goals) do out[#out + 1] = g.t .. " " .. tostring(g.item or g.quest) .. " " .. g.status end
			emit(out)`,
	}));
	// Without 1182 nothing of the step is for this character: no farming Cozzle for a key that never drops.
	const without = view('');
	assert.ok(without.length >= 2 && without.every((v) => / (na|skipped)$/.test(v)), `without 1182: ${without.join(', ')}`);
	// With it in the log, the key and the blueprints are the step's work.
	const onQuest = view('w.onQuest(1182, { 1 })');
	assert.ok(onQuest.some((v) => /^collect 5851 /.test(v) && !/ (na|skipped)$/.test(v)), `with 1182, the key: ${onQuest.join(', ')}`);
	assert.ok(onQuest.some((v) => /^collect 5852 /.test(v) && !/ (na|skipped)$/.test(v)), `with 1182, the blueprints: ${onQuest.join(', ')}`);
});


// #1985: Dustwallow Marsh's venom-sac step named only the Darkfang Venomspitters; every Darkfang spider drops the
// Acidic Venom Sacs for The Black Shield (1322), the Giant Darkfang Spiders too (drop data, players' recordings). The
// record alone never reached the guide (0.4.0 was not rebuilt from it): the guide's goal line carries the note.
test('Dustwallow Marsh (Horde): the venom-sac goal says every Darkfang spider drops them, in the guide and its record (#1985)', { skip }, () => {
	const { fixes } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8'));
	const r = fixes.find((f) => f.at && f.at.quest === 1322 && f.at.goal === 'objective' && f.at.objective === 1);
	assert.ok(r && /Giant Darkfang Spiders/.test(r.goalNote) && /Lurkers/.test(r.goalNote), 'a goal note on 1322.1 naming every Darkfang kind');
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const { goal } = list[at(list, 'collect 5959 quest 1322', (g) => g.t === 'collect' && g.item === 5959 && g.quest === 1322)];
	for (const kind of ['Lurkers', 'Spiders', 'Venomspitters', 'Giant Darkfang Spiders']) assert.match(goal.note || '', new RegExp(kind), `the guide's goal names the ${kind}`);
});


// #2199 (Searing Gorge): Fiery Menace!'s spiders (npc 5858) are Searing Lava Spiders in Forever; players' quest log
// reads "Searing Lava Spider slain" and every recorded objective tick is a kill of 5858. The Horde gorge step names
// them so, in the guide and its seed.
test('#2199: the Horde Searing Gorge step names the Searing Lava Spiders, in the guide and its seed', () => {
	// Horde 40-50 v2: Searing Gorge I moved from 04-tanaris to 05-the-hinterlands.
	const rel = 'forever/horde/40-50/05-the-hinterlands.guide';
	for (const file of [path.join(OFFICIAL_DIR, rel), path.join(__dirname, '..', 'forge', 'seed', 'guides', rel)]) {
		const text = fs.readFileSync(file, 'utf8');
		assert.match(text, /\n\s+tip The Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge\.\n/, `${file}: the tip names them`);
		assert.doesNotMatch(text, /Greater Lava Spider/, `${file}: no Greater Lava Spiders`);
	}
});


// #2211 (Sekyno, Scourge Warrior 41): the Bloodsail Charts and Orders (604) also lie in the rowboat beside the larger
// camp on the Wild Shore; players' recordings loot them at the data's three spots, two of them by that camp's shore.
test("#2211: Stranglethorn Vale's Wild Shore step says the charts and orders also lie in the rowboat, in the guide and its seed", () => {
	// The Wild Shore is fought on 40-50/02's Grom'gol stop at about 45 since the 0.4.0 audit.
	const rel = 'forever/horde/40-50/02-feralas.guide';
	for (const file of [path.join(OFFICIAL_DIR, rel), path.join(__dirname, '..', 'forge', 'seed', 'guides', rel)]) {
		const step = fs.readFileSync(file, 'utf8').split(/\n(?=step )/).find((s) => s.startsWith('step The Wild Shore\n'));
		assert.ok(step, `${file}: a Wild Shore step`);
		assert.match(step, /the charts and the orders lie in their tents and in the rowboat beside the larger camp/, `${file}: the rowboat`);
	}
});


// #2222 (JohnSalchi, Orc Warrior 36): a death at the Theramore Docks, where the Captain's Footlocker lies under Theramore's
// level 53-57 guards, is a long corpse run (his was 1,585 yards); the step says so, in the guide and its seed.
test("#2222: Dustwallow Marsh's Theramore Docks step warns that a death there is a long run back, in the guide and its seed", () => {
	const rel = 'forever/horde/30-40/04-dustwallow-marsh.guide';
	for (const file of [path.join(OFFICIAL_DIR, rel), path.join(__dirname, '..', 'forge', 'seed', 'guides', rel)]) {
		const step = fs.readFileSync(file, 'utf8').split(/\n(?=step )/).find((s) => s.startsWith('step The Theramore Docks\n'));
		assert.ok(step, `${file}: a Theramore Docks step`);
		assert.match(step, /guards are level 53-57.*long run back from the spirit healer/, `${file}: the corpse run`);
	}
});


// #1933: Thundering Hearts (97985) was in no Horde guide. Calder Gray gives it and takes it back in the Undercity's
// Apothecarium; Stormheart, who carries the heart, walks the canyon floor east of Freewind Post. The route takes it
// on the Undercity stop that ends the 30-40 Hillsbrad guide, right after Varimathras (550), from where the Thousand
// Needles guide leaves (the 0.4.0 rebuild applies the record).
test('route-fixes takes Thundering Hearts on the Undercity stop before Thousand Needles (#1933)', { skip }, () => {
	const { overrides } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	const rec = overrides.include.find((r) => r.q === 97985);
	assert.ok(rec && /#1933/.test(`${rec.issue}`), 'route-fixes includes 97985 for #1933');
	assert.deepEqual(rec.after, ['turnin', 550], 'its accept goes right after Varimathras');
	assert.ok(!overrides.skip.some((r) => r.q === 97985), 'no skip record leaves it out');
	// The anchor is the route's last hand-in before the Thousand Needles guide, in the city Calder Gray stands in.
	const hills = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const last = hills.filter(({ goal }) => goal.t === 'turnin').pop();
	assert.ok(last.goal.t === 'turnin' && last.goal.quest === 550 && last.goal.map === 1458, "Varimathras's hand-in in the Undercity closes the Hillsbrad guide's quests");
	assert.equal(compiled('forever/horde/30-40/01-hillsbrad-foothills.guide').next.replace(/\.guide$/, ''), 'forever/horde/30-40/02-thousand-needles', 'the Thousand Needles guide comes next');
});


// The danger gate's grind rule (#2207): a top-up whose camp stands 2+ levels over the player when it starts. Five Horde
// top-ups move to a camp at most a level over the player, at the same place or a short ride off; the top-up on the
// Diseased Grizzlies (55-56) becomes one to 53 on the Carrion Lurkers (52-53) on the way to Mulgris, who sends you to
// the bears, so they are fought at 53. (Level tidy 0.4.0: Ashenvale's top-up to 29.49 on the Screeching Harpies left
// with Roguefeather Den, which Thousand Needles' first Freewind visit now does at 31.)
test('Horde grind top-ups stand on camps at most a level over the player (#2207)', { skip }, () => {
	// Horde 30-40 v2: neither 02-thousand-needles nor 03-stranglethorn-vale carries a written grind hold.
	for (const g of ['forever/horde/30-40/02-thousand-needles.guide', 'forever/horde/30-40/03-stranglethorn-vale.guide']) {
		assert.equal(goals(g).filter(({ goal }) => goal.t === 'level').length, 0, `${g}: no written level-grind hold`);
	}
	// Since the 0.4.0 level tidy Mulgris' Diseased Grizzlies (55-56) wait for the later Writhing Haunt stop (50-60/05's
	// Western Plaguelands loop at about 55.3 since 2026-11-20).
	const fel = compiled('forever/horde/50-60/02-felwood.guide').steps;
	assert.ok(!fel.some((s) => s.goals.some((g) => g.quest === 4985)), 'no Diseased Grizzlies in 02');
	assert.ok(goals('forever/horde/50-60/05-eastern-plaguelands.guide').some(({ goal }) => is('turnin', 4985)(goal)), 'handed in on the Plaguelands sweep');
});


// #2326 (Stompsville): Screecher Spirits (3520) counts a Screecher Spirit that rises when Yeh'kinya's Bramble is used on
// a dead screecher, and the spirit is friendly: players' recordings (10 people) tick each spirit right after the
// bramble's cast (12699) with the spirit's own window open, and nobody ever killed one; the game's data credits the
// objective on the spirit's gossip. Feralas (Horde 40-50) told the player to kill the spirit. The goal is a talk now,
// after the bramble's use, and the tip says so.
test('#2326: Feralas (Horde): the Screecher Spirits are talked to, after the bramble', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide'); // the screechers on 02's west sweep since the fix round (2026-11-20)
	const use = at(list, 'use 10699', (g) => g.t === 'use' && g.item === 10699 && g.quest === 3520);
	const talk = at(list, 'talk 8612', (g) => g.t === 'talk' && g.npc === 8612 && g.quest === 3520);
	assert.ok(use < talk && list[use].step === list[talk].step, 'the bramble first, then the spirit, in one step');
	assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.npc === 8612), 'no kill of a Screecher Spirit');
	const tip = [list[talk].step.note, list[talk].step.tip].flat().filter(Boolean).join(' ');
	assert.match(tip, /talk to the spirit that rises/, 'the tip says to talk to it');
});


// Zack (#2394): Water Pouch Bounty asks for 5 Wastewander Water Pouches; the guide asked for 10, so the step never ticked.
test('#2394: Horde Feralas & Tanaris: Water Pouch Bounty counts the quest\'s 5 pouches', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const pouches = list.filter(({ goal }) => goal.t === 'collect' && goal.quest === 1707 && goal.item === 8483);
	assert.ok(pouches.length, 'the pouches are collected');
	for (const { goal } of pouches) assert.equal(goal.count, 5, 'five pouches');
});


// #2615 (xstevan, 0.4.0, Horde Ashenvale & Thousand Needles): Test of Faith puts the player on a high cliff far west
// of Dorn Plainstalker; the leap counts only from the end of the wooden planks there. The complete goal had no
// point, so the arrow led back to Dorn, 1,250 yd away, and the player jumped from the wrong spot and died.
// #5519 (Lele): the Thousand Needles guide's catch-up step for a character who skipped Ashenvale had the same bare
// complete, and a tip putting the planks beside Dorn: on the cliff the arrow led back to him, and with Freewind Post
// as home the travel advice was the hearthstone. Every Test of Faith step points at the planks and says so.
test('#2615, #5519: Horde: every Test of Faith leap points at the end of the planks', { skip }, () => {
	for (const guide of ['forever/horde/07-ashenvale.guide', 'forever/horde/30-40/02-thousand-needles.guide']) {
		const list = goals(guide);
		const { goal, step } = list[at(list, 'complete 1149', is('complete', 1149))];
		assert.equal(goal.map, 1441, guide);
		assert.ok(Math.abs(goal.x - 26.43) < 0.2 && Math.abs(goal.y - 32.93) < 0.2, `${guide}: the planks, not Dorn: ${goal.x},${goal.y}`);
		assert.match(step.note || '', /end of the wooden planks/, `${guide}: the tip says where to step off`);
	}
});


// #2650 (Sable, 0.4.0, Horde Hillsbrad): Citizen Wilkes was not at the guide's spot, his Classic spawn at
// 32.62,39.79; players kill him on the west side of Hillsbrad Fields' town (recordings: 72 people, 29-31,38-43).
test('#2650: Hillsbrad (Horde): Citizen Wilkes is looked for on the west side of the town', { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const { goal } = list[at(list, 'kill 2449', (g) => g.t === 'kill' && g.npc === 2449)];
	assert.equal(goal.map, 1424);
	assert.ok(goal.x >= 29 && goal.x <= 31.5 && goal.y >= 38 && goal.y <= 43, `where players meet him: ${goal.x},${goal.y}`);
});


test('Horde Azshara: the first Orgrimmar stop and level-50 return use different conditions', { skip }, () => {
	const steps = compiled('forever/horde/40-50/06-azshara.guide').steps;
	const matches = (step, t, q) => step.goals.some((g) => g.t === t && g.quest === q);
	const stops = steps.filter((s) => matches(s, 'accept', 4494));
	assert.equal(stops.length, 1, 'single Orgrimmar opening stop with no Azshara stub bounce');
	assert.ok(stops[0].when.some((w) => w.k === 'level' && w.op === '>=' && w.n === 50));
	assert.ok(!steps.some((s) => matches(s, 'accept', 5535)), '5535 moved to 50-60/02 full Azshara visit');
	assert.ok(steps.some((s) => matches(s, 'accept', 4300)));
});


test('Horde Stranglethorn (#3004, #3071, #3124): the warriors give tusks and necklaces together; Booty Bay pays only finished errands, after the Wild Shore', { skip }, () => {
	const first = compiled('forever/horde/40-50/01-stranglethorn-vale.guide').steps;
	const has = (s, t, q) => s.goals.some((g) => g.t === t && g.quest === q);
	const camp = first.find((s) => has(s, 'collect', 209) && has(s, 'collect', 598));
	assert.ok(camp && lowestLevel(camp) >= 39, 'tusks and necklaces from the same warrior camp, from 39');
	const second = compiled('forever/horde/40-50/02-feralas.guide').steps;
	const idx = (t, q) => second.findIndex((s) => has(s, t, q));
	for (const q of [209, 576, 587, 604, 617]) assert.ok(whenQuestOf(second[idx('turnin', q)], ['complete'], q), `${q} handed in only when complete`);
	assert.ok(idx('kill', 604) < idx('accept', 2864), 'the Wild Shore before Krazek in town');
});


test('Horde Feralas in two visits: 03 ends in Dustwallow; Natural Materials and both Zorbin rounds ride on 06\'s loop', { skip }, () => {
	const has = (s, t, q) => s.goals.some((g) => g.t === t && g.quest === q);
	const d = compiled('forever/horde/40-50/03-feralas.guide').steps;
	for (const q of [3128, 7003, 7721, 7734]) assert.ok(!d.some((s) => s.goals.some((g) => g.quest === q && g.t !== 'accept')), `03 works no ${q}`);
	assert.ok(d.some((s) => has(s, 'accept', 3128)), '03 still takes Natural Materials from Uzer\'i');
	const f = compiled('forever/horde/40-50/06-azshara.guide').steps;
	const idx = (t, q) => f.findIndex((s) => has(s, t, q));
	assert.ok(idx('turnin', 7003) >= 0 && idx('turnin', 7003) <= idx('accept', 7725), 'Zorbin\'s first round before his second');
	assert.ok(idx('turnin', 3128) >= 0 && idx('turnin', 3128) < idx('accept', 7003), 'the materials before the coast');
	assert.ok(idx('accept', 3063) < idx('kill', 3063), 'Northspring taken on 06\'s camp stop');
	const t = compiled('forever/horde/40-50/04-tanaris.guide').steps;
	assert.ok(t.some((s) => s.goals.some((g) => g.t === 'fly' && g.location === 'Gadgetzan') && (s.when || []).some((w) => w.k === 'zone' && !w.neg && w.name === 'Feralas')), '04 flies from Camp Mojache');
});


// Acen (#2512, Tauren Hunter 30, 0.3.7.2): the Durnholde Keep step went straight to the two locked balls and chains,
// and each needs its jailor's key (players' recordings: Jailor Eston's loot held the Dull Iron Key for 37 people,
// Jailor Marlgen's the Burnished Gold Key for 40). The keys are goals of their own before the locks, on the same
// step, Tog'thar's lock beside the jailors first and Drull's on the way back west. The keys sit on the keyring:
// Compat.GetItemCount counts it (forge-addontest compat.rs).
test("forever/horde/30-40/01-hillsbrad-foothills.guide: Acen's report (#2512): the jailors' keys before their locks", { skip }, () => {
	const list = goals('forever/horde/30-40/01-hillsbrad-foothills.guide');
	const key = (item, npc) => {
		const i = at(list, `collect ${item}`, (g) => g.t === 'collect' && g.item === item);
		assert.equal(list[i].goal.fromId, npc, `collect ${item} leads to its jailor ${npc}`);
		return i;
	};
	const lock = (object) => at(list, `interact ${object}`, (g) => g.t === 'interact' && g.object === object && g.quest === 498);
	const dull = key(3467, 2427);
	const gold = key(3499, 2428);
	const drull = lock(1721);
	const togthar = lock(1722);
	assert.ok(dull < drull && gold < togthar, 'each key before its lock');
	assert.ok(togthar < drull, "Tog'thar's lock beside the jailors first, Drull's on the way back");
	assert.ok([dull, gold, drull, togthar].every((i) => list[i].s === list[drull].s), 'one step');
});


// #2792 (Petsq, 0.4.0.1, Horde Stranglethorn 40-50): a player who reached the guide with Panther Mastery (192)
// still open got its hand-in at Nesingwary's camp and no step for the Shadowmaw Panthers; Raptor Mastery (195),
// handed in at the same stop, had the same gap. Each now has a step, only while the quest is in the log, before
// its hand-in.
test('#2792: Stranglethorn (Horde 40-50): Panther and Raptor Mastery left open get their mobs before the hand-in', { skip }, () => {
	const list = goals(H40('01-stranglethorn-vale'));
	for (const [quest, npc] of [[192, 684], [195, 686]]) {
		const kill = at(list, `kill ${npc} quest ${quest}`, (g) => g.t === 'kill' && g.quest === quest && g.npc === npc);
		const turnin = at(list, `turnin ${quest}`, is('turnin', quest));
		assert.ok(kill < turnin, `${quest}: the mobs before the hand-in`);
		const when = list[kill].step.when || [];
		assert.ok(when.some((p) => p.k === 'onquest' && (p.q || []).includes(quest)), `${quest}: only while it is in the log`);
	}
});


// #3275 (Archmage Xylem, 0.4.1.1): the Azshara step sent players straight up the cliff to Xylem; Sanath Lim-yo, who
// teleports you up, stands at the cliff's foot (28.02,50.13; players' recordings: seen by 29 people), not in Valormok.
// A step at Sanath comes before Xylem's hand-in, as on the Alliance's Burning Steppes guide.
test('forever/horde/50-60/02-felwood.guide: Sanath Lim-yo before Archmage Xylem (#3275)', { skip }, () => {
	const list = goals('forever/horde/50-60/02-felwood.guide');
	const xylem = list[at(list, 'turnin 3561', is('turnin', 3561))];
	const before = list.filter(({ s }) => s === xylem.s - 1);
	assert.ok(before.some(({ goal }) => goal.t === 'goto' && Math.abs(goal.x - 28.1) < 0.2 && Math.abs(goal.y - 50.1) < 0.2), 'the step before the hand-in goes to Sanath Lim-yo at 28.1,50.1');
});


// #3023 (Feralas, 0.4.1.1): the first Camp Mojache stop bound the hearth between Jangdor and Hadoken, both on the camp's
// north side, while the inn is on its south side with Orwin and Rok Orhan: the camp was walked twice. The bind comes
// right after Orwin, before Rok Orhan.
test('forever/horde/40-50/02-feralas.guide: Camp Mojache\'s bind comes before Rok Orhan (#3023)', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const rok = list[at(list, 'turnin 2981', is('turnin', 2981))];
	const bind = list.findIndex(({ goal, s }) => goal.t === 'sethome' && s === rok.s);
	assert.ok(bind >= 0 && bind < list.indexOf(rok), 'the sethome goal comes before turnin 2981 in the same step');
});


// #3265 (Zack, 0.4.1.1): the Barrens stop sent players to Dokimi in the Crossroads with Sealed Apprentice Crates, which
// come from the trade camps' Merchant's Favor system: nothing on the route gives one. The crates' hand-ins are out of the
// Horde route, and the flight to Orgrimmar leaves from Ratchet.
test('Horde 50-60: no Sealed Crate hand-ins at Dokimi, Orgrimmar flown to from Ratchet (#3265)', { skip }, () => {
	for (const guide of allGuides().filter((g) => g.startsWith('forever/horde/50-60/'))) {
		for (const { goal } of goals(guide)) {
			assert.ok(!(goal.t === 'collect' && [248765, 248770].includes(goal.item)), `${guide}: no Sealed Apprentice Crate`);
			assert.ok(![91899, 91904].includes(goal.quest), `${guide}: no A Sealed Crate (${goal.t} ${goal.quest})`);
		}
	}
	const list = goals('forever/horde/50-60/04-azshara.guide');
	const fly = list.findIndex(({ goal }) => goal.t === 'fly' && /Orgrimmar/.test(JSON.stringify(goal)));
	assert.ok(fly >= 0, 'a direct flight from Thunder Bluff to Orgrimmar');
});


// #3104 (Sugawolf), #3270 (Dehra), 0.4.1.1: Rabine Saturna offers A Reliquary of Purity only after a visit inside Dire
// Maul, so the Moonglade step held players he offered nothing to. The accept is optional and the tip says why.
test('Horde 50-60/04-azshara: Rabine\'s A Reliquary of Purity is optional and says it needs a Dire Maul visit (#3104)', { skip }, () => {
	const list = goals('forever/horde/50-60/04-azshara.guide');
	const { step, goal } = list[at(list, 'accept 5527', is('accept', 5527))];
	assert.equal(goal.optional, true, 'the accept never holds the guide');
	assert.match(step.note || '', /Dire Maul/);
});


// #3221 (DexeeXI, 0.4.1.1): Tarren Mill's Southshore Stout, for Henchman Valik's errand on Krusk's Infiltration (533),
// was bought on the inn stop whether or not the player already had the Syndicate Missive. The buy has its own step, shown
// only while Infiltration is in the log and not complete, as Valik's own step is.
test('Tarren Mill\'s Southshore Stout buy shows only while Infiltration is in the log, not complete (#3221)', { skip }, () => {
	const steps = compiled('forever/horde/30-40/05-arathi-highlands.guide').steps;
	const buys = steps.filter((s) => s.goals.some((g) => g.t === 'buy' && g.item === 3703));
	assert.equal(buys.length, 1, 'one Southshore Stout buy');
	assert.ok(whenQuestOf(buys[0], ['onquest'], 533), '`when onquest 533`');
	assert.ok((buys[0].when || []).some((p) => p.k === 'complete' && p.neg && [p.q].flat().includes(533)), '`when !complete 533`');
});


// #3188 (devanpy, 0.4.1.1): Caught! asks for 15 Silk Cloth, and the guide said the Auction House sells it only at the
// Grimesilt Dig Site, far from any. Gadgetzan's last stop before the Searing Gorge has the cloth at its Auction House.
test('Horde Tanaris: Silk Cloth for Caught! is bought in Gadgetzan before the Searing Gorge (#3188)', { skip }, () => {
	// Horde 40-50 v2: Gadgetzan buys 15 Silk Cloth at the end of 04-tanaris right before boarding the boat for 05-the-hinterlands' Searing Gorge opener.
	const tan = goals('forever/horde/40-50/04-tanaris.guide');
	const buy = tan.find(({ goal }) => goal.t === 'collect' && goal.item === 4306 && goal.count === 15 && !goal.quest);
	assert.ok(buy, 'a bag count of 15 Silk Cloth before leaving Tanaris');
	assert.ok(buy.goal.map === 1446 && buy.goal.npc === 8661, 'at Auctioneer Beardo in Gadgetzan');
	assert.ok(goals('forever/horde/40-50/05-the-hinterlands.guide').some(({ goal }) => is('accept', 4449)(goal)), 'Caught! opens Searing Gorge on 05-the-hinterlands');
});


// #3026 (Petsq, 0.4.1.1): Orwin's Shovel's line, at one fixed mound, came before the Gordunni Cobalt's collect, so the
// arrow stayed on that mound until all 12 were in. The collect, whose spots are the Gordunni Dirt Mounds, comes first.
test('forever/horde/40-50/02-feralas.guide: the Gordunni Cobalt goes from mound to mound (#3026)', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const cobalt = at(list, 'collect 9463', (g) => g.t === 'collect' && g.item === 9463 && g.quest === 2987);
	const shovel = at(list, 'use 9466', (g) => g.t === 'use' && g.item === 9466);
	assert.ok(cobalt < shovel && list[cobalt].s === list[shovel].s, 'the collect precedes the shovel in the same step');
	assert.ok((list[cobalt].goal.spots || []).length > 1, 'the collect goes round more than one mound');
});


// #3211 (budzyS, 0.4.1.1): Seeping Corruption's step pointed at the Ruins of Eldarath with a bare complete, so the arrow
// never led to Cuely's four tide pools on the shore. Each vial is a goal at its pool, south to north.
test('forever/horde/50-60/02-felwood.guide: Cuely\'s four vials, each at its tide pool (#3211)', { skip }, () => {
	const list = goals('forever/horde/50-60/02-felwood.guide');
	const pools = [[10691, 48.0, 60.6], [10692, 48.0, 51.2], [10693, 48.7, 48.4], [10694, 47.4, 46.3]];
	const idx = pools.map(([item, x, y], n) => {
		const i = at(list, `vial ${n + 1}`, (g) => g.t === 'collect' && g.item === item && g.quest === 3568);
		const { goal } = list[i];
		assert.ok(goal.map === 1447 && Math.hypot(goal.x - x, goal.y - y) <= 1, `vial ${n + 1} at ${x},${y} (${goal.x},${goal.y})`);
		return i;
	});
	assert.deepEqual(idx, [...idx].sort((a, b) => a - b), 'in order, south to north');
});


// CurseForge (0.4.3, 2026-11-27): about two hours on Tanaris Field Sampling. Nothing drops the acceptable samples
// it counts: each is made by using an Untested Sample (9437, 9439, 9442) the beasts drop, which passes or is lost
// (players' recordings: the three lines tick on the samples' casts, 11759-11761). The step listed only the counts and
// kept the use in its tip. Each sample is now looted (the beasts' row, `fromNpcs`), used (the quest item button and
// the step key take a `use` goal's item) and counted, in that order and in one step; the tip only says why it
// repeats, and the power source's note stays on the accept (#3619).
test('Tanaris Field Sampling: each untested sample is looted, used and counted on rows of its own; the tip gives no order (CurseForge, 0.4.3)', { skip }, () => {
	const list = goals('forever/horde/40-50/04-tanaris.guide');
	const accept = at(list, 'accept 654', is('accept', 654));
	for (const [untested, acceptable, oi] of [[9439, 9441, 2], [9437, 9440, 1], [9442, 9438, 3]]) {
		const loot = at(list, `collect ${untested}`, (g) => g.t === 'collect' && g.item === untested && g.quest === undefined);
		const use = at(list, `use ${untested}`, (g) => g.t === 'use' && g.item === untested && g.quest === 654 && g.oi === oi);
		const count = at(list, `collect ${acceptable}`, (g) => g.t === 'collect' && g.item === acceptable && g.quest === 654 && g.oi === oi);
		assert.deepEqual([use, count], [loot + 1, loot + 2], `${untested}: looted, used, then counted`);
		assert.ok([loot, use, count].every((i) => list[i].s === list[accept].s), `${untested}: in the accept's step`);
		assert.ok((list[loot].goal.fromNpcs || []).length > 0, `${untested}: the loot row names the beasts that drop it`);
	}
	const tip = list[accept].step.note || '';
	assert.doesNotMatch(tip, /\b(use|kill|right-click|power source)\b/i, `the tip gives no order: ${tip}`);
	assert.match(list[accept].goal.note || '', /Another Power Source\?/, 'the power source note stays on the accept');
});


// #3707 (fekz) and #3857: the pools are spell-focus objects, so clicking one does nothing; each Empty Vial Labeled #N
// (10687-10690, from the Box of Empty Vials the quest hands over) is used at its own pool. The accept says to open the
// box, and each pool has the vial's `use` right before its collect, in the same step.
test('Seeping Corruption: each empty vial used at its own pool (#3707, #3857)', { skip }, () => {
	// Routes v2: accept 3568 is no longer taken after Azshara (no orphan), while 02-felwood keeps all four vials for carriers.
	const list = goals('forever/horde/50-60/02-felwood.guide');
	[10687, 10688, 10689, 10690].forEach((item, n) => {
		const use = at(list, `use vial ${n + 1}`, (g) => g.t === 'use' && g.item === item && g.quest === 3568);
		const fill = at(list, `vial ${n + 1}`, (g) => g.t === 'collect' && g.item === 10691 + n && g.quest === 3568);
		assert.equal(use, fill - 1, `vial ${n + 1}: used right before its collect`);
		assert.equal(list[use].s, list[fill].s, `vial ${n + 1}: in the same step`);
		assert.ok(Math.hypot(list[use].goal.x - list[fill].goal.x, list[use].goal.y - list[fill].goal.y) <= 0.1, `vial ${n + 1}: at its pool`);
	});
});


// #3277: Nimboya's Laden Pike (item 9319, Grim Message 2932) can only be planted inside a Witherbark village;
// the earlier point at 29.5,58.5 was in dead ground between Zun'watha and Hiri'watha. Players' recordings: the
// planting (spell 11547) credited the quest at 31.85,57.91 (Hiri'watha) and 23.65,58.36 (Zun'watha).
test('#3277: Grim Message plants Nimboya\'s Laden Pike inside Hiri\'watha (31.9, 58.0)', { skip }, () => {
	const places = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places;
	const rec = places.find((p) => p.quest === 2932 && p.objective === 1);
	assert.ok(rec, 'data/places.json places Grim Message objective 1');
	assert.deepEqual(rec.at, { map: 1425, x: 31.9, y: 58.0, frame: 'era' });
	const naming = allGuides().filter((g) => /\b9319\b/.test(fs.readFileSync(path.join(OFFICIAL_DIR, g), 'utf8')));
	const plants = naming.flatMap((g) => goals(g).filter(({ goal }) => goal.t === 'use' && goal.item === 9319).map(({ goal }) => [g, goal.map, goal.x, goal.y]));
	assert.deepEqual(plants, [['forever/horde/40-50/05-the-hinterlands.guide', 1425, 31.9, 58]], 'the one step that plants it points into Hiri\'watha');
});


// #3365 (0.4.1.1, Felwood): the Corrupted Sabers line read only "Complete Corrupted Sabers" while the arrow led to
// Winna Hazzard at Bloodvenom Post; its one objective is returning the cat to her. The line names her.
test('forever/horde/50-60/02-felwood.guide: the Corrupted Sabers line names Winna Hazzard (#3365)', { skip }, () => {
	const list = goals('forever/horde/50-60/02-felwood.guide');
	const { goal } = list[at(list, 'complete 4506', is('complete', 4506))];
	assert.match(goal.note || '', /Winna Hazzard/);
});


// #3309 (Zack, 0.4.1.1): Defenders of Darrowshire's spirits are not in the world: each rises where one of Corin's
// Crossing's Scourge dies, so the target button, which looked for the spirits, found nothing. The step names the three
// mobs (optional kills): the target button targets them.
test('forever/horde/50-60/05-eastern-plaguelands.guide: the Darrowshire step targets the Scourge that leave the spirits (#3309)', { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const { step } = list[at(list, 'talk 11064', (g) => g.t === 'talk' && g.npc === 11064)];
	for (const npc of [8530, 8531, 8532]) assert.ok(step.goals.some((g) => g.t === 'kill' && g.npc === npc && g.optional), `kill ${npc} optional on the spirits' step`);
});


// #3457 (siu_sang, 0.4.1.1, zhTW, Horde Feralas & Tanaris step 3): the pirate ghosts' step asked a character without
// Voodoo Dues (609) to kill Chucky, Maury and Jon-Jon, and those kills never ticked: they were plain `kill` goals,
// which wait for the player's own tick. Each ghost is now the place of its Voodoo Dues line, so the step is only for
// a character carrying the quest and ticks from its lines.
test('forever/horde/40-50/02-feralas.guide: the pirate ghosts are Voodoo Dues lines, not kills of their own (#3457)', { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	for (const [npc, oi] of [[2537, 3], [2535, 1], [2536, 2]]) {
		assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.npc === npc), `no plain kill of ${npc}`);
		const { goal } = list[at(list, `the line 609.${oi}`, (g) => g.t === 'collect' && g.quest === 609 && g.oi === oi)];
		assert.ok(goal.x && goal.y, `609.${oi} has a place`);
	}
});


// #3619 (Yeeshak, Discord, Tauren Druid 51): Tanaris Field Sampling (654) starts from the Model 4711-FTZ Power Source
// (8524), Slake That Thirst's (379) reward. Another Power Source? (841, Chief Engineer Bilgewhizzle, repeatable) is
// not a prerequisite but the way to a new source when the first is gone or its two hours ran out, and the step said
// nothing of it. The accept's note names the quest and who gives it (the step's tip until the samples got rows of
// their own: an instruction is no tip).
test('forever/horde/40-50/04-tanaris.guide: Tanaris Field Sampling\'s step says how to get another power source (#3619)', { skip }, () => {
	const list = goals('forever/horde/40-50/04-tanaris.guide');
	const { step, goal } = list[at(list, 'accept 654', is('accept', 654))];
	const text = [step.note, step.tip, goal.note].flat().filter(Boolean).join(' ');
	assert.match(text, /Another Power Source\?|\{quest:841\}/, 'the step names Another Power Source?');
	assert.match(text, /Bilgewhizzle|\{npc:7407\}/, 'and who gives it');
	assert.match(text, /Wastewander Water Pouches|\{item:8483\}/, 'and what it takes');
});


// #4577 (Feels): after an abandon the step waited on 654's accept from a power source the player no longer had.
// Another Power Source? (841) is optional rows before that accept: its accept, the ten pouches and the hand-in at
// Bilgewhizzle, which the Engine leads through while the bags lack the power source (engine-field-route #4577).
test('forever/horde/40-50/04-tanaris.guide: Another Power Source? rows lead back to Tanaris Field Sampling after an abandon (#4577)', { skip }, () => {
	const list = goals('forever/horde/40-50/04-tanaris.guide');
	const accept = at(list, 'accept 654', is('accept', 654));
	const rows = ['accept 841', 'collect 8483 quest 841', 'turnin 841'].map((what, k) => {
		const i = at(list, what, k === 1 ? (g) => g.t === 'collect' && g.item === 8483 && g.quest === 841 : is(what.split(' ')[0], 841));
		assert.ok(i < accept && list[i].s === list[accept].s, `${what} before 654's accept, in its step`);
		assert.ok(list[i].goal.optional, `${what} is optional`);
		return i;
	});
	assert.ok(rows[0] < rows[1] && rows[1] < rows[2], 'accept, pouches, hand-in');
	assert.equal(list[rows[1]].goal.count, 10, 'ten pouches');
	assert.equal(list[accept].goal.item, 8524, '654 starts from the power source');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.issue === 4577 && f.at.quest === 654 && f.at.goal === 'accept' && f.rows), 'and its record');
});


// #3279 (beardedoak): the Horde Un'Goro guide hands Lines of Communication (2995) in at Oran Snakewrithe, but its three
// Highvale objectives are only in the Hinterlands guide's Highvale step, which the player had already left; the arrow
// went to the Undercity for a quest he could not finish there. The hand-in says where the work is (bumblei3, #3305).
test('forever/horde/50-60/04-azshara.guide: the Lines of Communication hand-in says where its work is (#3279)', { skip }, () => {
	const list = goals('forever/horde/50-60/04-azshara.guide');
	const { goal } = list[at(list, 'turnin 2995', is('turnin', 2995))];
	assert.match(goal.note || '', /Hinterlands/, 'the note names the guide with the work');
	assert.match(goal.note || '', /Highvale/, 'and its step');
	const hin = goals('forever/horde/40-50/05-the-hinterlands.guide');
	assert.ok(hin.some(({ goal }) => goal.t === 'interact' && goal.quest === 2995), 'the Hinterlands guide holds the Highvale objectives');
});


// #3529 (FeelTheGurn): Arathi's Calder Gray step asked for Thundering Hearts' hand-in with Stormheart not killed.
// #3339 (Darian): Stranglethorn 40-50 sent a player to Kebok with Hostile Takeover's crystals not gathered.
// A hand-in of a quest the guide neither takes nor works on (carried from an earlier guide) waits for the quest
// to be ready (`when complete`, or the item in the bags): the sweep found 47 more such hand-ins, all gated the
// same way. Hand-ins a guide can't miss (the giver's object takes the items directly, a starter item, an
// optional line, an objective that is the ender itself) are left alone.
test('a carried hand-in waits for its quest to be ready, on every guide (#3529, #3339)', { skip }, () => {
	const qOf = (id) => refData().quest(id);
	const WORK = new Set(['complete', 'kill', 'collect', 'use', 'interact', 'talk', 'explore', 'cast']);
	const worksFor = (goal, q) => WORK.has(goal.t) && (goal.quest === q.id || (goal.quest == null && (q.objectives || []).some((o) => o.id != null && (
		(o.type === 'item' && goal.item === o.id) || ((o.type === 'kill' || o.type === 'talk') && goal.npc === o.id) || (o.type === 'object' && goal.object === o.id)))));
	const ready = (step, q) => (step.when || []).some((p) => !p.neg && ((p.k === 'complete' && [].concat(p.q).includes(q.id))
		|| (p.k === 'has' && (q.objectives || []).some((o) => o.type === 'item' && o.id === Number(p.item)))))
		|| [].concat(step.skipto || []).some((sk) => sk.when && sk.when.neg && sk.when.k === 'complete' && [].concat(sk.when.q).includes(q.id));
	const atEnder = (q, open) => open.every((o) => o.id != null && ((['kill', 'talk'].includes(o.type) && (q.end?.npc || []).includes(o.id)) || (o.type === 'object' && (q.end?.object || []).includes(o.id))));
	const bare = [];
	for (const file of allGuides().filter((f) => !f.includes('/legacy/'))) {
		const list = goals(file);
		list.forEach(({ step, goal, s }, t) => {
			if (goal.t !== 'turnin' || goal.direct || goal.optional) return;
			const q = qOf(goal.quest);
			const open = (q?.objectives || []).filter((o) => !(o.type === 'item' && q.sourceItem && o.id === q.sourceItem));
			if (!q || !open.length || (q.start?.item || []).length || atEnder(q, open)) return;
			const before = list.slice(0, t);
			if (before.some((e) => (e.goal.t === 'accept' && e.goal.quest === q.id) || worksFor(e.goal, q))) return;
			if (!ready(step, q)) bare.push(`${file} step ${s} "${step.title}": turnin ${q.id} ${q.title}`);
		});
	}
	assert.deepEqual(bare, []);
	const arathi = compiled('forever/horde/30-40/05-arathi-highlands.guide').steps.find((st) => st.goals.some(is('turnin', 97985)));
	assert.ok(holdsQuest(arathi, 97985) && arathi.when.some((p) => p.k === 'complete'), 'Calder Gray: when complete 97985');
	const stv = compiled('forever/horde/40-50/01-stranglethorn-vale.guide').steps;
	const excelsior = stv.find((st) => st.goals.some(is('accept', 628)));
	assert.ok(!holdsQuest(excelsior, 577), 'Excelsior is offered to a player who handed Some Assembly Required in elsewhere');
});


// #3623 (ODAHZ): Moktar Krin's step showed only while The Swarm Grows' second part was in the log; handed in
// before the guide got there, the third part (its carapace drops only with it) was never offered. A step shown
// only while a quest from an earlier guide is in the log, that hands it in and takes its follow-up, has a step
// after it for a player who handed it in already (`when available <follow-up>`): 28 more found and given one.
test('a follow-up is offered when its carried prerequisite was handed in before the guide (#3623)', { skip }, () => {
	const missing = [];
	for (const file of allGuides().filter((f) => !f.includes('/legacy/'))) {
		const list = goals(file);
		list.forEach(({ step, goal, s }, t) => {
			if (goal.t !== 'turnin') return;
			const x = goal.quest;
			if (!holdsQuest(step, x) || list.slice(0, t).some((e) => is('accept', x)(e.goal))) return;
			for (const y of step.goals.filter((g) => g.t === 'accept')) {
				if (!(refData().quest(y.quest)?.pre || []).includes(x)) continue;
				if (!list.some((e) => e.step !== step && is('accept', y.quest)(e.goal))) missing.push(`${file} step ${s} "${step.title}": ${x} -> ${y.quest}`);
			}
		});
	}
	assert.deepEqual(missing, []);
	const steps = compiled('forever/horde/30-40/02-thousand-needles.guide').steps;
	const moktar = steps.findIndex((st) => st.goals.some(is('turnin', 1146)));
	const again = steps.findIndex((st, i) => i > moktar && st.goals.some(is('accept', 1147)));
	assert.ok(again > moktar, 'a second Moktar Krin step takes the third part');
	assert.ok(steps[again].when.some((p) => p.k === 'available' && p.q === 1147), 'when available 1147');
});


// #3299 (fekz): the Bulwark step named the Box of Incendiaries in a note and never asked for the Flame in a Bottle
// that torches the Scarlet tent; taken from the crate next to Derrington, it is a goal now on both guides that take
// Scarlet Diversions there.
test('Scarlet Diversions: the Flame in a Bottle from the crate next to Derrington is a goal (#3299)', { skip }, () => {
	for (const file of ['forever/horde/50-60/04-azshara.guide']) {
		const list = goals(file);
		const take = at(list, 'accept 5096', is('accept', 5096));
		const flame = list.findIndex(({ goal }) => goal.t === 'collect' && goal.item === 12814);
		assert.ok(flame > take, `${file}: the flame after the accept`);
		const { goal } = list[flame];
		assert.deepEqual([goal.map, Math.round(goal.x), Math.round(goal.y)], [1420, 83, 69], `${file}: at the Box of Incendiaries`);
		assert.ok(flame < at(list, 'complete 5096', is('complete', 5096)), `${file}: before the tent`);
	}
});


// #4136 (rcmitchell583, 0.4.2.2): Jes'rimon stands upstairs in The Drag (the reporter's position beside him reads
// "Orgrimmar, The Drag"); the steps said the Cleft of Shadow. #3884's case covers the Felwood guide's hand-ins; this
// one the Azshara guide's accept.
test('Jes\'rimon: the steps place him in The Drag, not the Cleft of Shadow (#4136)', { skip }, () => {
	for (const guide of ['forever/horde/50-60/02-felwood.guide', 'forever/horde/40-50/06-azshara.guide']) {
		for (const st of compiled(guide).steps.filter((s) => s.goals.some((g) => g.npc === 8659))) {
			const note = [].concat(st.note || []).join(' ');
			if (/8659|Jes'rimon/.test(note)) {
				assert.match(note, /The Drag/, `${guide} "${st.title}"`);
				assert.doesNotMatch(note, /Jes'rimon[^.;]*Cleft of Shadow/, `${guide} "${st.title}"`);
			}
		}
	}
});


// #3825 (Meta): the Filled Soul Gem comes from using the Soul Gem on Yenniku while he is alive; the step read "Kill
// Yenniku for Filled Soul Gem" before "Use Soul Gem".
test('#3825 Saving Yenniku: one goal, use the Soul Gem on him; nothing says to kill him', { skip }, () => {
	// Horde 40-50 v2: STV finale (including Saving Yenniku 592) moved from 06-azshara to 05-the-hinterlands.
	const list = goals('forever/horde/40-50/05-the-hinterlands.guide').filter(({ goal }) => goal.quest === 592 && goal.t !== 'accept' && goal.t !== 'turnin');
	assert.deepEqual(list.map(({ goal }) => `${goal.t} ${goal.item || ''}`.trim()), ['use 3912'], 'one use of the Soul Gem');
	assert.match(list[0].goal.text, /Soul Gem on Yenniku/);
	assert.ok(!list.some(({ goal }) => /\bKill\b/.test(goal.text || '')), 'no "Kill Yenniku"');
	const mech = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'mechanics-public.json'), 'utf8')).quests['592'];
	assert.deepEqual(mech.params, [{ kind: 'use-item-on-mob', item: 3912, npcs: [2530] }], 'the record the build writes the use from');
});


// #3884 (FurkanZhlp): the Horde 50-60 steps checked against the quests: where the NPCs stand (our spawn data) and the
// items the quests hand over. A sample of the records, as the compiled guides show them.
test('Horde 50-60 (#3884): NPC places and quest items as the data has them', { skip }, () => {
	const text = (list, i) => [list[i].step.note, list[i].step.tip, list[i].goal.note].flat().filter(Boolean).join(' ');
	const felwood = goals('forever/horde/50-60/02-felwood.guide');
	const t4300 = text(felwood, at(felwood, 'turnin 4300', is('turnin', 4300)));
	assert.match(t4300, /The Drag/, "4300: Jes'rimon is in The Drag");
	assert.doesNotMatch(t4300, /Jes'rimon[^.;]*Cleft of Shadow/, '4300: not in the Cleft of Shadow');
	const azshara = goals('forever/horde/50-60/04-azshara.guide');
	const t3541 = text(azshara, at(azshara, 'turnin 3541', is('turnin', 3541)));
	assert.match(t3541, /The Drag/, "3541: Jes'rimon is in The Drag");
	assert.doesNotMatch(t3541, /Jes'rimon[^.;]*Cleft of Shadow/, '3541: not in the Cleft of Shadow');
	assert.match(text(azshara, at(azshara, 'Head of Magus Rimtori', (g) => g.t === 'collect' && g.item === 10597)), /Seals of the Sin'dorei[^.]*crystal/, 'Rimtori comes to the seals at a crystal');
	const ws = goals('forever/horde/50-60/03-winterspring.guide');
	assert.match(text(ws, at(ws, 'turnin 5158', is('turnin', 5158))), /south of Ratchet/, 'Islen is south of Ratchet');
	assert.match(text(azshara, at(azshara, 'turnin 3542', is('turnin', 3542))), /Apothecarium/, 'Andron Gant is by the Apothecarium');
	assert.match(text(azshara, at(azshara, 'brazier', (g) => g.t === 'interact' && g.quest === 5165)), /Purified Moonwell Water/, 'the braziers take the Purified Moonwell Water');
	const silithus = goals('forever/horde/50-60/06-silithus.guide');
	assert.match(text(silithus, at(silithus, 'turnin 3913', is('turnin', 3913))), /Conspicuous Gravestone/, 'A Grave Situation ends at the gravestone');
});


// #4013 (asdmasa, 0.4.2.2): a Horde player without Gol'dir (503: its feeder The Rescue comes from the Hillsbrad
// guide) walked from Tarren Mill to Strahnbrad for a stop hidden from him, while the Bracers of Binding are at the
// Dalaran ruins. The walk to Gol'dir is for whoever carries the quest, as the stop is (guide-fixes 4013).
test("forever/horde/30-40/05-arathi-highlands.guide: asdmasa's report: the walk to Gol'dir is only for Gol'dir's carriers (#4013)", { skip }, () => {
	const list = goals('forever/horde/30-40/05-arathi-highlands.guide');
	const goldir = list[at(list, 'turnin 503 (Gol\'dir)', is('turnin', 503))];
	const steps = compiled('forever/horde/30-40/05-arathi-highlands.guide').steps;
	const walk = steps[steps.indexOf(goldir.step) - 1];
	assert.ok(walk.goals.length && walk.goals.every((g) => g.t === 'goto'), `the step before Gol'dir is the walk there (${walk.title})`);
	assert.ok(holdsQuest(walk, 503), 'the walk shows only with Gol\'dir in the log');
});


// #3983 (EmberVixen, 0.4.2.2): off the Shadowprey flight master the stop took Taiga Wisemane at the village's far
// end, back to Drulzegar Skraghook on the docks, then out past Taiga again to Aka'rai. Drulzegar, by the flight
// master, comes first; Taiga and Aka'rai, side by side, on the way out east (guide-fixes 3983).
test("forever/horde/30-40/04-dustwallow-marsh.guide: EmberVixen's report: Shadowprey is walked docks first, then inland to Aka'rai (#3983)", { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const drulzegar = at(list, 'accept 6143 (Drulzegar Skraghook)', is('accept', 6143));
	const akarai = at(list, 'accept 97265 (Aka\'rai)', is('accept', 97265));
	assert.ok(drulzegar < akarai, 'Drulzegar on the docks, then inland to Aka\'rai');
});


// #4430 (Oscure3, 0.4.3.1): the Cracked Silithid Carapace that starts Parts of the Swarm (1148) drops only for a player
// on The Swarm Grows (1147): in players' recordings all 96 accepts of 1148 came with 1147 in the log. The dig site's
// step asked a player without 1147 to kill silithid for a carapace that never dropped; it shows only with 1147 now
// (guide-fixes 4430-parts-of-the-swarm-carapace-gate).
test("forever/horde/30-40/04-dustwallow-marsh.guide: Oscure3's report: the carapace for Parts of the Swarm is asked only on The Swarm Grows (#4430)", { skip }, () => {
	// Horde 30-40 v2: Rustmaul Dig Site (1147/1148) moved from 30-40/02 to 30-40/04 at 35+, keeping the #4430 gate intact.
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const carapace = list[at(list, 'collect 5877 (Cracked Silithid Carapace)', (g) => g.t === 'collect' && g.item === 5877)];
	const take = list[at(list, 'accept 1148 (Parts of the Swarm)', is('accept', 1148))];
	for (const { step } of [carapace, take]) assert.ok(holdsQuest(step, 1147), `${step.title}: only with The Swarm Grows (1147) in the log`);
});


// #4435 (foggel), #4487 (Akuma), #4491 (ArcticWildWolf), 0.4.3.1: Hadoken Swiftstrider doesn't offer Stinglasher (7731)
// while Tabetha's Task (2861) is in the quest log; once it is handed in or abandoned he does (players' recordings: of
// the 34 people offered Zukk'ash Infestation, the 31 without 2861 in the log were offered Stinglasher with it, the 3
// with it were not). The route never takes Tabetha's Task, so the accept's step says what to do (guide-fixes
// 4487-stinglasher-tabethas-task-tip).
test("forever/horde/40-50/02-feralas.guide: Stinglasher's step says to hand in or abandon Tabetha's Task first (#4435, #4487, #4491)", { skip }, () => {
	const list = goals('forever/horde/40-50/02-feralas.guide');
	const take = list[at(list, 'accept 7731 (Stinglasher)', is('accept', 7731))];
	const text = [take.step.note, take.step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /Tabetha's Task/, 'the step names Tabetha\'s Task');
	assert.match(text, /hand it in to Tabetha in Dustwallow Marsh or abandon it/, 'and what to do with it');
});


// #4551 (Scarylucky, 0.4.3.1): the Shadow Hold cultists drop Corrupted Soul Shards only while the player carries a
// Cenarion Beacon, which Maybess Riverbreeze gives on asking once Cleansing Felwood is done. A Final Blow held a player
// without one at its six shards; the shard line is optional (as on the Alliance side) and the tip says where the
// beacon comes from (guide-fixes audit-5242-soul-shards-need-the-beacon).
test("forever/horde/50-60/05-eastern-plaguelands.guide: Scarylucky's report: A Final Blow doesn't wait for shards without a beacon (#4551)", { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const shards = list[at(list, 'collect 11515 (Corrupted Soul Shard)', (g) => g.t === 'collect' && g.item === 11515)];
	assert.equal(shards.goal.optional, true, 'the shards never hold the step');
	assert.ok(shards.step.goals.some((g) => g.quest === 5242), 'on A Final Blow\'s step');
	const tip = [shards.step.tip, shards.step.note].flat().filter(Boolean).join(' ');
	assert.match(tip, /Cenarion Beacon, which Maybess Riverbreeze hands out on request once Cleansing Felwood is done/, tip);
});


// #4644, #4645 (FurkanZhlp's notes on #4310): on Corin's Crossing's step the three kills that leave Darrowshire
// Spirits carried no quest, so the Engine ticked them once any later quest goal of the step was done (the Mortar and
// Pestle's 6022.1): the rows went at 2 of 15 spirits. They belong to Defenders of Darrowshire (5211) and stay until it
// is ready. The goto kept the default 8 yd arrival at the town's middle while the tip sends players to its outskirts:
// it is reached within 150 yd. Sweep: every other kill row without a quest stands before goals of the one quest it
// serves (Rift Spawn, Surena Caledon, Sunderbark, Ulathek) or is a reputation or profession kill.
test("forever/horde/50-60/05-eastern-plaguelands.guide: Corin's Crossing's spirit kills wait for Defenders of Darrowshire, and the town counts as reached at its edge (#4644, #4645)", { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const talk = list[at(list, 'talk 11064 quest 5211.1 (Darrowshire Spirit)', (g) => g.t === 'talk' && g.quest === 5211)];
	const kills = talk.step.goals.filter((g) => g.t === 'kill');
	assert.deepEqual(kills.map((g) => [g.npc, g.quest, g.oi, g.optional]), [8530, 8531, 8532].map((npc) => [npc, 5211, undefined, true]));
	const go = talk.step.goals.find((g) => g.t === 'goto');
	assert.equal(go.r, 150, "the goto counts within 150 yd of Corin's Crossing's middle");
});


// #4850 (PierreAnken, 0.4.3.1): Velarok Windblade asked a level 51 Orc Hunter to hand in The Flame's Casing (3452,
// carried from Tanaris) at 0/1. The Symbol of Ragnaros step is shown from level 52 (its elite cultists, 47-50, two or
// more under the player), but the hand-in had no gate, so under 52 the guide went straight to it. The hand-in and the
// rest of Velarok's chain, through the Hoard (3481), are shown from 52 too; under it the route rides on to Blackrock
// Mountain with the quest carried. Sweep: Mok'thardin's and Shaky's hand-ins in 40-50/01 (571, 606) follow gorilla steps
// gated at 39-40 the same way, listed on the issue.
test("forever/horde/50-60/04-azshara.guide: PierreAnken's report: Velarok's hand-in and chain wait for level 52, as the Symbol of Ragnaros does (#4850)", { skip }, (t) => {
	const guide = 'forever/horde/50-60/04-azshara.guide';
	const list = goals(guide);
	const symbol = list[at(list, 'collect 10552 quest 3452.1 (Symbol of Ragnaros)', (g) => g.t === 'collect' && g.item === 10552)];
	const handIn = at(list, 'turnin 3452', is('turnin', 3452));
	const hoard = at(list, 'turnin 3481', is('turnin', 3481));
	assert.equal(levelFrom(symbol.step), 52, 'the Symbol from level 52');
	assert.ok(symbol.s < list[handIn].s, 'the Symbol before the hand-in');
	for (const { step, s } of list.slice(handIn, hoard + 1)) assert.equal(levelFrom(step), 52, `step ${s} "${step.title}" from level 52`);
	// CI's public data lacks quests this guide names (Forever-only ones: 87492, 87494): there the Engine opens no guide
	// and both read false at any level. Skip on such data, saying so; the release data has them.
	const file = path.join(OFFICIAL_DIR, guide);
	const { diag } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], refData());
	const missing = diag.errors.filter((e) => / is not in data/.test(e.message));
	if (missing.length) return t.skip(`this data lacks what ${guide} names (${missing[0].message.replace(/;.*$/, '')}, ${missing.length} lines): the Engine cannot open it`);
	const who = { race: 'Orc', raceName: 'Orc', faction: 'Horde', cls: 'HUNTER', className: 'Hunter' };
	const shown = (level, before) => engineRun(guide, { ...who, level }, { before: `w.complete({ 3441, 3442, 3443 }); ${before}`, script: `emit({ symbol = E.Applies(${symbol.s}), handIn = E.Applies(${list[handIn].s}) })` });
	assert.deepEqual(shown(51, 'w.onQuest(3452, { 1 })'), { symbol: false, handIn: false }, 'at 51 with the quest at 0/1: neither the Symbol nor Velarok');
	assert.deepEqual(shown(52, 'w.onQuest(3452, { 1 })'), { symbol: true, handIn: true }, 'at 52: the Symbol, then Velarok');
	assert.equal(shown(52, 'w.onQuest(3452, { 1 }); w.finish(3452)').handIn, true, 'at 52 with the Symbol: Velarok');
});


// #4924 (PierreAnken, 0.4.4.1): Thal'trak Proudtusk asked a level 52 Orc Hunter to hand in Krom'Grul (3822) at 0/1. The
// game offers it from 48 in Sha'ni Proudtusk's window right after Dreadmaul Rock (3821) is handed in, while the guide
// takes it from 53: taken there under 53, the guide had passed Krom'Grul's step (`when onquest`) and showed the hand-in.
// Krom'Grul's step now waits for 53 as the accept does, and the hand-in for the quest ready. Sweep: every leveling
// guide's level-gated accept of a quest the game offers below the gate, with later work or a hand-in of it not gated
// the same way: the other four are deliveries with no work to miss (269, 292, 5048, 2).
test("forever/horde/50-60/04-azshara.guide: PierreAnken's report: Krom'Grul waits for 53 and Thal'trak's hand-in for the quest ready (#4924)", { skip }, (t) => {
	const guide = 'forever/horde/50-60/04-azshara.guide';
	const list = goals(guide);
	const work = list[at(list, 'collect 11058 quest 3822', (g) => g.t === 'collect' && g.quest === 3822)];
	const handIn = list[at(list, 'turnin 3822', is('turnin', 3822))];
	assert.ok(work.s < handIn.s, "Krom'Grul before Thal'trak");
	const file = path.join(OFFICIAL_DIR, guide);
	const { diag } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], refData());
	const missing = diag.errors.filter((e) => / is not in data/.test(e.message));
	if (missing.length) return t.skip(`this data lacks what ${guide} names (${missing[0].message.replace(/;.*$/, '')}, ${missing.length} lines): the Engine cannot open it`);
	const who = { race: 'Orc', raceName: 'Orc', faction: 'Horde', cls: 'HUNTER', className: 'Hunter' };
	const shown = (level, before) => engineRun(guide, { ...who, level }, { before: `w.complete({ 3821 }); ${before}`, script: `emit({ work = E.Applies(${work.s}), handIn = E.Applies(${handIn.s}) })` });
	assert.deepEqual(shown(52, 'w.onQuest(3822, { 1 })'), { work: false, handIn: false }, "at 52 with the quest at 0/1: neither Krom'Grul nor Thal'trak");
	assert.deepEqual(shown(53, 'w.onQuest(3822, { 1 })'), { work: true, handIn: false }, "at 53 at 0/1: Krom'Grul, not yet Thal'trak");
	assert.equal(shown(53, 'w.onQuest(3822, { 1 }); w.finish(3822)').handIn, true, "with Sha'ni's nose-ring: Thal'trak");
});


// #4863 (utricularian, 0.4.3.1): the Horde Plaguelands guide's "Go to Light's Hope Chapel" point was 71.0,52.0 typed
// in the guide's Era frame, though they are Forever-frame numbers (the map the game shows): read in the Era frame they
// lie some 450 yd west-north-west of the chapel. The point is the chapel itself, from the spawns of Duke Nicholas
// Zverenhoff, Carlin Redpath and Betina Bigglezink inside it (npcs.json, Forever frame 71.54-71.6,49.95-50.04; Era
// 81.3-81.4,59.7-59.8). Sweep: the two frames differ on four maps (Mulgore, the Eastern Plaguelands, Redridge, Stormwind);
// no other typed Era-frame goto of any guide reads nearer the NPCs and objects of its own and the next step, or a flight
// point its label names, in the Forever frame.
test("forever/horde/50-60/05-eastern-plaguelands.guide: utricularian's report: the Light's Hope Chapel point is inside the chapel (#4863)", { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const duke = list[at(list, 'turnin 6030 (Duke Nicholas Zverenhoff)', is('turnin', 6030))];
	const go = list.find(({ goal, s }) => goal.t === 'goto' && s === duke.s - 1);
	assert.ok(go, 'the walk to the chapel is the step before the chapel stop');
	const { point } = makeProjector(refData().mapFrames);
	// A compiled goal's point is in the Era frame with `f: "e"` (typed in the guide), else in the Forever frame (the data's).
	const where = (g) => point(g.map, g.x, g.y, g.f === 'e' ? null : 'l');
	assert.equal(go.goal.map, duke.goal.map, 'the same map as the Duke');
	const yd = dist(where(go.goal), where(duke.goal));
	assert.ok(yd <= 15, `within 15 yd of Duke Nicholas Zverenhoff inside the chapel (${yd.toFixed(0)} yd)`);
});


// The same, in the compiled guide: the talk line's arrow stays in Corin's Crossing, by the step's own goto, and never
// leads to the north-east first sighting (57.3,33.7).
test("forever/horde/50-60/05-eastern-plaguelands.guide: Defenders of Darrowshire's spirits are freed in Corin's Crossing (#3309 follow-up, #4310)", { skip }, () => {
	const list = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
	const { step, goal } = list[at(list, 'talk 11064 (Darrowshire Spirit)', (g) => g.t === 'talk' && g.quest === 5211)];
	const town = step.goals.find((g) => g.t === 'goto');
	assert.ok(town && goal.map === town.map, `a point on the step's map (${goal.map})`);
	assert.ok(yards(goal, town) < 150, `in Corin's Crossing (${goal.x},${goal.y})`);
});


// #5046 (Horde Felwood and Eastern Plaguelands): Kernda's Deadwood and Winterfall Ritual Totem hand-ins (8470, 8471)
// sat alone in steps gated on carrying the totem's quest and on Neutral with the Timbermaw, written `optional`, and a
// step of optional goals is done once it is reached, so a player holding the totem was never led to Kernda. The
// hand-in is required there; the gates keep it from holding anyone below Neutral or without the quest.
for (const [guide, quest] of [['forever/horde/50-60/03-winterspring.guide', 8470], ['forever/horde/50-60/04-azshara.guide', 8471]]) {
	test(`#5046: ${guide}: Kernda takes the totem (${quest}) as a required hand-in, only at Neutral and while carrying it`, { skip }, () => {
		const g = compiled(guide);
		const steps = g.steps.filter((s) => s.goals.some((x) => x.t === 'turnin' && x.quest === quest));
		assert.equal(steps.length, 1, 'one Kernda hand-in');
		const [step] = steps;
		const goal = step.goals.find((x) => x.t === 'turnin' && x.quest === quest);
		assert.ok(!goal.optional, 'required, so the step leads to Kernda');
		const when = step.when || [];
		assert.ok(when.some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(quest)), 'only while the quest is in the log');
		assert.ok(when.some((p) => p.k === 'rep' && !p.neg), 'only at Neutral with the Timbermaw');
	});
}

describe('horde-1-40 route rework', () => {
	test('02-the-barrens: Ratchet precedes Orgrimmar/Thunder Bluff with no Crossroads bounce, keeping 3923 and 1069', { skip }, () => {
		const list = goals('forever/horde/02-the-barrens.guide');
		const ratchet = at(list, 'turnin 896 (Ratchet)', is('turnin', 896));
		const rilli = at(list, 'turnin 3923 (Orgrimmar)', is('turnin', 3923));
		const eggsAcc = at(list, 'accept 1069', is('accept', 1069));
		const eggsCol = at(list, 'collect 5570 quest 1069', (g) => g.t === 'collect' && g.quest === 1069);
		assert.ok(ratchet < rilli, 'Orgrimmar visit comes after Ratchet');
		assert.ok(eggsAcc < eggsCol, 'Deepmoss Spider Eggs accepted at Ratchet before Webwinder Path');
		const g = list[eggsCol].goal;
		assert.ok(g.map === 1442 && Math.hypot(g.x - 61.4, g.y - 56.7) < 0.5, `1069 pinned clear of Besseleth (${g.map} ${g.x},${g.y})`);
	});

	test('05-stonetalon-mountains: flies direct Zoram\'gar -> Orgrimmar with no Thunder Bluff detour, while 04-the-barrens restores 1063 -> 1064', { skip }, () => {
		const stone = goals('forever/horde/05-stonetalon-mountains.guide');
		assert.ok(!stone.some(({ goal }) => goal.t === 'fly' && /Thunder Bluff/.test(goal.location || '')), 'no Zoram\'gar -> Thunder Bluff detour');
		const barrens4 = goals('forever/horde/04-the-barrens.guide');
		const t1063 = at(barrens4, 'turnin 1063', is('turnin', 1063));
		const a1064 = at(barrens4, 'accept 1064', is('accept', 1064));
		const t1064 = at(barrens4, 'turnin 1064', is('turnin', 1064));
		assert.ok(t1063 <= a1064 && a1064 < t1064, '1063 -> 1064 handed in on 04-the-barrens Thunder Bluff stop');
	});

	test('06-hillsbrad-foothills: Magistrate Burnside (528) comes after Durnholde (498) and points away from town guards', { skip }, () => {
		const list = goals('forever/horde/06-hillsbrad-foothills.guide');
		const durnholde = at(list, 'interact 498', (g) => g.t === 'interact' && g.quest === 498);
		const peasants = at(list, 'kill 528.1', (g) => g.t === 'kill' && g.quest === 528);
		assert.ok(durnholde < peasants, '528 deferred after Durnholde');
		const g = list[peasants].goal;
		assert.ok(g.map === 1424 && Math.hypot(g.x - 35.4, g.y - 42.0) < 0.5, `528 pinned on southern field (${g.map} ${g.x},${g.y})`);
	});

	test('07-ashenvale -> 30-40/02: Ordanus (1088) is killed after Mystral Lake and handed in at Sun Rock Retreat', { skip }, () => {
		const ash = goals('forever/horde/07-ashenvale.guide');
		const lake = at(ash, 'complete 25', is('complete', 25));
		const ord = at(ash, 'collect 5686 quest 1088', (g) => g.t === 'collect' && g.quest === 1088);
		assert.ok(lake < ord, 'Ordanus killed after Mystral Lake');
		const tn = goals('forever/horde/30-40/02-thousand-needles.guide');
		assert.ok(at(tn, 'turnin 1088', is('turnin', 1088)) > at(tn, 'fly Sun Rock Retreat', (g) => g.t === 'fly' && /Sun Rock/.test(g.location || '')), 'handed in at Sun Rock Retreat');
	});

	test('30-40/02-thousand-needles: no Orgrimmar -> Crossroads bounce and no Gadgetzan -> Freewind return', { skip }, () => {
		const list = goals('forever/horde/30-40/02-thousand-needles.guide');
		assert.ok(!list.some(({ goal }) => goal.quest === 1145), 'The Swarm Grows opener (1145) is already done in 30-40/01');
		const gadg = at(list, 'getfp Gadgetzan', (g) => g.t === 'getfp' && /Gadgetzan/.test(JSON.stringify(g)));
		assert.ok(!list.slice(gadg).some(({ goal }) => goal.t === 'fly' && /Freewind/.test(goal.location || '')), 'no flight back to Freewind Post after Gadgetzan');
	});

	test('30-40/03-stranglethorn-vale & 40-50/01: L36-38 northern STV (582/596/570/97453) deferred to 40-50/01 on-level', { skip }, () => {
		const g03 = goals('forever/horde/30-40/03-stranglethorn-vale.guide');
		assert.ok(!g03.some(({ goal }) => [570, 582, 596, 97453].includes(goal.quest)), 'L36-38 N.STV quests deferred out of 30-40/03');
		const g40 = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
		const head = at(g40, 'collect 1532 quest 582', (g) => g.t === 'collect' && g.quest === 582);
		const weed = at(g40, 'kill 269175 quest 97453', (g) => g.t === 'kill' && g.quest === 97453);
		const gh = g40[head].goal;
		assert.ok(gh.map === 1434 && Math.hypot(gh.x - 20.1, gh.y - 13.5) < 0.5, `582 pinned to southern shore (${gh.map} ${gh.x},${gh.y})`);
		const gw = g40[weed].goal;
		assert.ok(gw.map === 1434 && Math.hypot(gw.x - 35.7, gw.y - 27.3) < 0.5, `97453 pinned clear of elite crocolisk (${gw.map} ${gw.x},${gw.y})`);
	});

	test('30-40/04-dustwallow-marsh: direct Brackenwall -> Shadowprey flight, Theramore Docks pinned at 71.8,51.2, Stinky all-class at 36+, Desolace adds 5386/5501/5561/5821', { skip }, () => {
		const all = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
		const nonWar = all.filter(forClass('MAGE'));
		assert.ok(nonWar.some(({ goal }) => is('turnin', 1270)(goal)), 'Stinky\'s Escape is available to all classes at 36+');
		const war = all.filter(forClass('WARRIOR'));
		assert.ok(war.some(({ goal }) => is('turnin', 1270)(goal)), 'Warriors keep Stinky\'s Escape on the Ratchet stop');
		for (const q of [5361, 5386, 5501, 5561, 5821]) assert.ok(all.some(({ goal }) => is('turnin', q)(goal)), `${q} turned in on second Desolace visit`);
		const docks = all[at(all, 'collect 5882 quest 1202', (g) => g.t === 'collect' && g.quest === 1202)];
		assert.ok(docks.goal.map === 1445 && Math.hypot(docks.goal.x - 71.8, docks.goal.y - 51.2) < 0.5, 'Theramore Docks pinned to outer east pilings');
	});

	test('30-40/05-arathi-highlands & 06-badlands: Stromgarde elites (679/680) group-gated, 1164/553/495/79242/97663 added, 79624-79678 optional', { skip }, () => {
		const arathi = goals('forever/horde/30-40/05-arathi-highlands.guide');
		assert.ok(arathi.some(({ goal }) => is('accept', 1164)(goal)), 'To Steal From Thieves (1164) taken in Undercity and worked along Arathi road');
		assert.ok(arathi.some(({ goal }) => is('accept', 671)(goal)) && arathi.some(({ goal }) => is('turnin', 671)(goal)), 'Foul Magics (671) catch-up stays in Arathi');
		assert.ok(arathi.some(({ goal }) => is('accept', 79624)(goal) && goal.optional), 'Anyone Can Cook (79624) accept is optional');
		assert.ok(arathi.some(({ goal }) => goal.t === 'collect' && goal.item === 213422 && goal.optional), 'Illegible Recipe (213422) collect is optional');
		for (const q of [639, 679, 680]) {
			const ti = arathi.find(({ goal }) => is('turnin', q)(goal));
			assert.ok(ti && (ti.step.when || []).some((p) => p.k === 'complete' && !p.neg && [].concat(p.q).includes(q)), `${q} hand-in gated on when complete ${q}`);
		}
		for (const q of [679, 680]) {
			const work = arathi.filter(({ goal }) => goal.quest === q && ['kill', 'collect'].includes(goal.t));
			assert.ok(work.length > 0 && work.every(({ step }) => (step.when || []).some((p) => p.k === 'group' && !p.neg)), `${q} combat is group-gated`);
		}
		const bad = goals('forever/horde/30-40/06-badlands.guide');
		assert.ok(bad.some(({ goal }) => is('accept', 97663)(goal)) && bad.some(({ goal }) => is('turnin', 97663)(goal)), 'Supplies and Studies (97663) accepted and turned in at Kargath');
	});

	test('Round 4: Highway Robbery chain (79229-79242) in 02->03->05, Sacred Flame (1195) required, no hearth in 02-the-barrens', { skip }, () => {
		const bar = goals('forever/horde/02-the-barrens.guide');
		assert.ok(!bar.some(({ goal }) => goal.t === 'hearth'), '02-the-barrens has no hearth goal');
		const b04 = goals('forever/horde/04-the-barrens.guide');
		assert.ok(b04.some(({ goal }) => is('accept', 1195)(goal) && !goal.optional), '1195 required on Thunder Bluff stop');
		const tn = goals('forever/horde/30-40/02-thousand-needles.guide');
		assert.ok(tn.some(({ goal }) => is('accept', 79229)(goal)) && tn.some(({ goal }) => is('turnin', 79229)(goal)) && tn.some(({ goal }) => is('accept', 79235)(goal)), '79229->79235 in 30-40/02');
		const stv = goals('forever/horde/30-40/03-stranglethorn-vale.guide');
		assert.ok(stv.some(({ goal }) => is('turnin', 79235)(goal)) && stv.some(({ goal }) => is('turnin', 79236)(goal)) && stv.some(({ goal }) => is('accept', 79242)(goal)), '79235->79236->79242 in 30-40/03 Booty Bay');
		const arathi = goals('forever/horde/30-40/05-arathi-highlands.guide');
		assert.ok(arathi.some(({ goal }) => goal.t === 'collect' && goal.quest === 79242) && arathi.some(({ goal }) => is('turnin', 79242)(goal)), '79242 completed and turned in in 30-40/05 Arathi');
	});

	test('Round 6: Barrens patrols (883-885) optional with when-onquest turn-ins, Desolace Corrupter (1480-1484), and Skonk follow-ups (79677-79678) gated', { skip }, () => {
		const b04 = goals('forever/horde/04-the-barrens.guide');
		for (const q of [884, 885]) {
			const acc = b04.filter(({ goal }) => is('accept', q)(goal));
			assert.ok(acc.length > 0 && acc.every(({ goal }) => goal.optional), `${q} accept is optional in 04-the-barrens`);
		}
		for (const q of [883, 884, 885]) {
			const ti = b04.filter(({ goal }) => is('turnin', q)(goal));
			assert.ok(ti.length > 0 && ti.every(({ step }) => (step.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(q))), `${q} turnin gated on when onquest ${q}`);
		}
		const tn = goals('forever/horde/30-40/02-thousand-needles.guide');
		const ti1480 = at(tn, 'turnin 1480', is('turnin', 1480));
		const ac1481 = at(tn, 'accept 1481', is('accept', 1481));
		const scalp = at(tn, 'collect 6441 quest 1481', (g) => g.t === 'collect' && g.quest === 1481);
		const ti1481 = at(tn, 'turnin 1481', is('turnin', 1481));
		const ac1482 = at(tn, 'accept 1482', is('accept', 1482));
		assert.ok(ti1480 < ac1481 && ac1481 < scalp && scalp < ti1481 && ti1481 < ac1482, '1480 -> 1481 -> Sargeron scalp -> 1482 in 30-40/02');
		const dm = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
		const oracle = at(dm, 'collect 6442 quest 1482', (g) => g.t === 'collect' && g.quest === 1482);
		const ti1482 = at(dm, 'turnin 1482', is('turnin', 1482));
		const ti1484 = at(dm, 'turnin 1484', is('turnin', 1484));
		assert.ok(oracle < ti1482 && ti1482 < ti1484, '1482 Oracle Crystal -> 1484 at Ghost Walker Post in 30-40/04');
		const arathi = goals('forever/horde/30-40/05-arathi-highlands.guide');
		for (const q of [79677, 79678]) {
			const qs = arathi.filter(({ goal }) => goal.quest === q);
			assert.ok(qs.length > 0 && qs.every(({ step }) => (step.when || []).some((p) => (p.k === 'onquest' || p.k === 'turnedin') && !p.neg)), `${q} steps are gated on 79624/79677/79678`);
		}
	});
});

describe('horde-40-60 route rework', () => {
	test('40-50/01: direct Kargath -> Grom\'gol flight for all classes; Venture Co. Mining after Jungle Stalkers pinned to Strip Miners', { skip }, () => {
		const stv = goals('forever/horde/40-50/01-stranglethorn-vale.guide');
		assert.ok(!stv.some(({ goal }) => is('turnin', 1164)(goal)), 'no Undercity turn-in for 1164');
		assert.ok(!stv.some(({ goal }) => goal.t === 'fly' && goal.location === 'Undercity'), 'no Kargath -> Undercity flight');
		const stalkers = at(stv, 'Jungle Stalkers (572)', (g) => g.t === 'collect' && g.quest === 572);
		const mining = at(stv, 'Venture Co. Mining (600)', (g) => g.t === 'collect' && g.quest === 600);
		assert.ok(mining > stalkers, 'Venture Co. Mining comes after Jungle Stalkers');
		assert.ok(Math.abs(stv[mining].goal.x - 41.7) < 0.5 && Math.abs(stv[mining].goal.y - 43.9) < 0.5, 'pinned to Crystalvein Mine camp');
		const riding = at(stv, 'accept 97194 (Orc riding)', is('accept', 97194));
		assert.ok(riding > mining, 'Riding at 40 comes after Booty Bay and Venture Co. Mining');
	});

	test('40-50/02: Stonard -> Grom\'gol -> zeppelin Undercity; Marsh Oracles on Misty Reed Strand; Waterspring before Lost Rigger Cove', { skip }, () => {
		const fer = goals('forever/horde/40-50/02-feralas.guide');
		const ucFlights = fer.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Undercity');
		assert.ok(ucFlights.every(({ step }) => (step.when || []).some((p) => p.k === 'taxi' && p.neg && p.name === "Grom'gol")), 'no unconditional 4-hop Stonard -> Undercity flight (fallback only when !taxi Grom\'gol)');
		assert.ok(fer.some(({ goal }) => goal.t === 'goto' && /Zeppelin to (the )?Undercity/.test(goal.text || '')), 'reaches Undercity via Grom\'gol zeppelin');
		assert.ok(fer.some(({ goal }) => is('accept', 232)(goal)) && fer.some(({ goal }) => is('accept', 2995)(goal)), 'keeps Zinge (232) and Lines of Communication (2995)');
		const oracle = at(fer, 'Marsh Oracle (1428.3)', (g) => g.t === 'kill' && g.quest === 1428 && g.oi === 3);
		assert.ok(fer[oracle].goal.x > 90 && fer[oracle].goal.map === 1435, 'Marsh Oracles pinned to Misty Reed Strand');
		assert.ok(fer.some(({ goal }) => is('accept', 97530)(goal)), 'Dunemaul Dues (97530) taken in Steamwheedle Port');
		const waterspring = at(fer, 'turnin 1691', is('turnin', 1691));
		const cove = at(fer, 'Lost Rigger Cove (8366)', (g) => g.t === 'kill' && g.quest === 8366);
		assert.ok(waterspring < cove, 'Waterspring Field turned in before Lost Rigger Cove');
	});

	test('40-50/03 and 04-tanaris: Dustwallow before Camp Mojache return (no hearth goal); pure Kalimdor Tanaris with Caliph/Andre/Noxious Lair', { skip }, () => {
		const f3 = goals('forever/horde/40-50/03-feralas.guide');
		const bracken = at(f3, 'fly Brackenwall Village', (g) => g.t === 'fly' && g.location === 'Brackenwall Village');
		const brok = at(f3, 'turnin 1172', is('turnin', 1172));
		const uzeri = at(f3, 'turnin 3122', is('turnin', 3122));
		assert.ok(bracken < brok && brok < uzeri, 'Dustwallow first, then return to Camp Mojache for Uzer\'i');
		assert.ok(!f3.some(({ goal }) => goal.t === 'hearth'), 'no hearth goal in 03-feralas (arrow decides)');

		const tan = goals('forever/horde/40-50/04-tanaris.guide');
		for (const q of [97530, 97540, 97534, 2781, 2875]) assert.ok(tan.some(({ goal }) => is('turnin', q)(goal)), `Tanaris turns in ${q}`);
		const noxious = at(tan, 'Noxious Lair (82)', (g) => g.t === 'collect' && g.quest === 82);
		const dew = at(tan, 'The Thirsty Goblin (2605.1)', (g) => g.t === 'collect' && g.quest === 2605);
		assert.ok(noxious < dew, 'Noxious Lair before Thistleshrub Valley');
		assert.ok(Math.abs(tan[noxious].goal.x - 32.0) < 0.5 && Math.abs(tan[noxious].goal.y - 45.6) < 0.5, 'Noxious Lair pinned to Centipaar Tunneler rim');
	});

	test('40-50/05 and 06: Witch Doctor Ti\'ik, Saltwater Snapjaws after Revantusk, no Blasted Lands at 49, no Azshara stub', { skip }, () => {
		const hin = goals('forever/horde/40-50/05-the-hinterlands.guide');
		assert.ok(hin.some(({ goal }) => is('turnin', 98203)(goal)), 'turns in Witch Doctor Ti\'ik (98203)');
		assert.ok(!hin.some(({ goal }) => [2581, 2583, 2585, 2623].includes(goal.quest)), 'Blasted Lands and Swamp Talker removed from 05 at 49');
		const snap = at(hin, 'Saltwater Snapjaws (7815)', (g) => g.t === 'kill' && g.quest === 7815);
		const rev = at(hin, 'turnin 7828', is('turnin', 7828));
		assert.ok(snap > rev, 'Saltwater Snapjaws after first Revantusk hand-ins');

		const az = goals('forever/horde/40-50/06-azshara.guide');
		assert.ok(!az.some(({ goal }) => is('accept', 5535)(goal)), '40-50/06 drops Azshara stub (5535)');
		assert.ok(az.some(({ goal }) => is('accept', 4120)(goal)), '40-50/06 keeps The Strength of Corruption (4120)');
		assert.ok(az.some(({ goal }) => goal.t === 'kill' && goal.quest === 5863), '40-50/06 runs Dunemaul Compound (5863) at 50+');
	});

	test('50-60/01, 02, 03, 04: Un\'Goro pins, unified Azshara, Ratchet -> Camp Mojache -> Gregan -> TB -> hearth Orgrimmar', { skip }, () => {
		const ung = goals('forever/horde/50-60/01-un-goro-crater.guide');
		const sticky = at(ung, 'Super Sticky (4504)', (g) => g.t === 'collect' && g.quest === 4504);
		const crystals = at(ung, 'turnin 4284', is('turnin', 4284));
		assert.ok(sticky > crystals, 'Super Sticky moved to Loop 2');
		assert.ok(Math.abs(ung[sticky].goal.x - 46.6) < 0.5 && Math.abs(ung[sticky].goal.y - 33.4) < 0.5, 'Super Sticky pinned to western Tar Beasts');
		const diem = at(ung, 'Diemetradon Scales (4503.1)', (g) => g.t === 'collect' && g.quest === 4503 && g.oi === 1);
		assert.ok(Math.abs(ung[diem].goal.x - 52.3) < 0.5 && Math.abs(ung[diem].goal.y - 59.0) < 0.5, 'Diemetradon Scales pinned to Diemetradon basin');

		const fw = goals('forever/horde/50-60/02-felwood.guide');
		assert.ok(!fw.some(({ goal }) => is('turnin', 5058)(goal)), 'Dalson\'s Tears farmhouse (5058-5060) moved out of 02-felwood');
		for (const q of [5535, 5536, 91488, 91608]) assert.ok(fw.some(({ goal }) => is('turnin', q)(goal)), `02-felwood completes ${q} in one Azshara visit`);
		assert.ok(!fw.some(({ goal }) => is('accept', 3563)(goal)), 'no Valormok bounce for 3563');
		assert.ok(fw.some(({ goal }) => goal.t === 'sethome' && /Orgrimmar/.test(goal.location || '')), 'binds Orgrimmar before Felwood for 04 hearth');

		const ws = goals('forever/horde/50-60/03-winterspring.guide');
		const ratchet = at(ws, 'fly Ratchet', (g) => g.t === 'fly' && g.location === 'Ratchet');
		const mojache = at(ws, 'fly Camp Mojache', (g) => g.t === 'fly' && g.location === 'Camp Mojache');
		const tb = at(ws, 'fly Thunder Bluff', (g) => g.t === 'fly' && g.location === 'Thunder Bluff');
		assert.ok(ratchet < mojache && mojache < tb, 'Bloodvenom -> Ratchet -> Camp Mojache -> Gregan -> Shadowprey -> Thunder Bluff');
		assert.ok(ws.some(({ goal }) => is('turnin', 4120)(goal)) && ws.some(({ goal }) => is('turnin', 4041)(goal)), 'keeps 4120 and 4041 (Videre Elixir -> Linken chain)');
		const yeti = at(fw, 'Yetis (3783)', (g) => g.t === 'collect' && g.quest === 3783);
		assert.ok(Math.abs(fw[yeti].goal.x - 33.8) < 0.5 && Math.abs(fw[yeti].goal.y - 44.0) < 0.5, 'Yetis pinned to Rogue Ice Thistle west of Lake Kel\'Theril');
		const epl4809 = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
		const chim = at(epl4809, 'Chimaeras (4809)', (g) => g.t === 'collect' && g.quest === 4809);
		assert.ok(Math.abs(epl4809[chim].goal.x - 33.8) < 0.5 && Math.abs(epl4809[chim].goal.y - 44.6) < 0.5, 'Chimaeras pinned to Fledgling Chillwind west of Lake Kel\'Theril');

		const a4 = goals('forever/horde/50-60/04-azshara.guide');
		assert.ok(!a4.some(({ goal }) => goal.t === 'fly' && goal.location === 'Ratchet'), '04-azshara has no TB -> Ratchet bounce');
		assert.ok(!a4.some(({ goal }) => goal.t === 'hearth'), '04-azshara has no hearth goal (arrow decides; fly fallback when !bound)');
	});

	test('50-60/05 and 07: single Andorhal visit, no mid-EPL Tarren Mill loop, no closing grind, Shroud of the Winter Wilds added', { skip }, () => {
		const epl = goals('forever/horde/50-60/05-eastern-plaguelands.guide');
		assert.ok(!epl.some(({ goal }) => goal.t === 'fly' && goal.location === 'Tarren Mill'), 'no mid-EPL Tarren Mill flight ping-pong');
		const dalson = at(epl, 'Dalson\'s Tears (5058)', is('turnin', 5058));
		const pamela = at(epl, 'Little Pamela (5142)', is('accept', 5142));
		const temporal = at(epl, 'Temporal Parasite (4971)', (g) => g.t === 'kill' && g.quest === 4971);
		const annals = at(epl, 'Annals of Darrowshire (5154)', (g) => g.t === 'collect' && g.quest === 5154);
		assert.ok(dalson < pamela && pamela < temporal, 'Dalson\'s Tears and Darrowshire precede Andorhal');
		assert.ok(Math.abs(epl[annals].s - epl[temporal].s) <= 2, 'Annals and Temporal Parasites done in one Andorhal visit');
		assert.ok(Math.abs(epl[annals].goal.x - 43.4) < 0.5 && Math.abs(epl[annals].goal.y - 70.0) < 0.5, 'Annals pinned to south-west town hall entrance');
		const key = at(epl, 'collect 13140 (Blood Red Key)', (g) => g.t === 'collect' && g.item === 13140);
		const redKeyAccept = at(epl, 'accept 5202', is('accept', 5202));
		assert.ok(key < redKeyAccept && epl[key].goal.optional && !epl[redKeyAccept].goal.optional, 'collects Blood Red Key optionally on Shadow Hold clear and activates 5202-5385 when carried');

		const f7 = goals('forever/horde/50-60/07-felwood.guide');
		assert.ok(!f7.some(({ goal }) => goal.t === 'level'), 'no closing grind in 07-felwood');
		assert.ok(f7.some(({ goal }) => is('turnin', 92859)(goal)), 'adds Shroud of the Winter Wilds (92859)');
	});
});

// #5818 (Fitz, 0.4.5 Beta): The Swarm Grows' Silithid Invader objective (quest 1147.3, npc 4131) pointed at 64.8,86.0
// (and its spots inside the hive at 65.21,85.89), past the entrance. Fitz's /polestar where put the hive mouth at
// map 1441, 66.22,86.18 live (data/places.json 5818-rustmaul-invader-hive-entrance). Assert both the compiled guide
// goal and the Horde place record point at the hive mouth in live coordinates.
test("forever/horde/30-40/04-dustwallow-marsh.guide: Fitz's report: the Invader arrow points at the Rustmaul hive entrance (#5818)", { skip }, () => {
	const list = goals('forever/horde/30-40/04-dustwallow-marsh.guide');
	const found = list[at(list, 'kill 4131 quest 1147.3 (Silithid Invader)', (g) => g.t === 'kill' && g.quest === 1147 && g.npc === 4131)];
	assert.match(found.step.note || '', /pull the Invaders .* one at a time from the cave mouth/);
	const entrance = { map: 1441, x: 66.22, y: 86.18 };
	assert.ok(
		close(found.goal, entrance, 0.01) && (found.goal.f || 'l') === 'l',
		`the compiled Invader goal (${found.goal.map} @${found.goal.x},${found.goal.y}, frame=${found.goal.f || 'l'}) must point at the Rustmaul hive entrance (1441 @66.22,86.18 live)`,
	);
	const places = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places;
	const rec = places.find((p) => p.faction === 'Horde' && p.quest === 1147 && p.objective === 3);
	assert.ok(
		rec && rec.at && close(rec.at, entrance, 0.01) && rec.at.frame === 'live',
		'data/places.json must keep the Horde 1147.3 hive entrance record (1441 @66.22,86.18 live)',
	);
});
