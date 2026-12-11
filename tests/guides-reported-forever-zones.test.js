'use strict';
// Player-reported guide fixes for Forever-specific zones (Zephras Isle, Riverglades, Shen'dralas, Mount Hyjal, experimental).
// Shared helpers: tests/helpers/guides-reported.js.

const { describe, test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { DATA } = require('../tools/lib/paths');
const { buildSimPack, playGuide } = require('../tools/lib/playtest');
const { tokeniseGuides } = require('../tools/lib/dsl/tokens');
const {
	skip,
	TELDRASSIL,
	ASHENVALE_HORDE,
	compiled,
	goals,
	allGuides,
	at,
	is,
	holdsQuest,
	located,
	everyone,
	forClass,
	stepView,
	collects,
	ZEPHRAS_HORDE,
	ZEPHRAS_ALLIANCE,
	close,
	H40,
	routes,
	where,
	stepTips,
	PLACES,
	required,
	whenQuestOf,
	refData,
} = require('./helpers/guides-reported');

// Found in the translation review: the Skyborne Alliance start's notes for a warlock name Briarthorn, Ironforge's
// warlock trainer (NPC 5172). The name alone took the token of the herb Briarthorn (item 2450), so a German client
// read "Wilddornrose in Eisenschmiede"; the notes carry the trainer's own token.
test("Zephras Isle (Alliance): the warlock's training notes name the trainer Briarthorn, not the herb", { skip }, () => {
	const guide = compiled('forever/alliance/skyborne/01-zephras-isle.guide');
	const notes = tokeniseGuides([guide], refData())
		.guides[0].steps.flatMap((step) => step.goals)
		.map((goal) => goal.note || '')
		.filter((note) => note.includes('has no warlock trainer'));
	assert.equal(notes.length, 2, 'both villages\' notes');
	for (const note of notes) assert.match(note, /^\{npc:5172\} in \{zone:1455\}; /, note);
});


// Horde 1-30 audit (#1414): Mercy Falls on Deaf Ears' ears drop from the Stormchasers and Footsoldiers of the camp beside
// Vayn Moongaze (70 ticks by 13 people around 63.7,37.1); the item's drop list pointed every spot at the cult's southern
// camps, 200 yd and more away (data/places.json 1414-zephras-alaketh-ears).
test('forever/horde/skyborne/01-zephras-isle.guide: the Al\'Aketh Cultist\'s Ears point at the camp beside Vayn Moongaze (#1414)', { skip }, () => {
	const list = goals('forever/horde/skyborne/01-zephras-isle.guide');
	const { goal } = list[at(list, 'collect 258771 (Al\'Aketh Cultist\'s Ear)', (g) => g.t === 'collect' && g.quest === 93165)];
	assert.equal(goal.map, 2521, 'on the Zephras Isle map');
	assert.ok(Math.hypot(goal.x - 63.7, goal.y - 37.1) < 1, `at Vayn's camp (${goal.x},${goal.y})`);
});


test(`EpicTibbles's report (#532): an objective that is talking to someone reads "Talk to", not "Kill": the Skyborne visits to the Horde leaders`, { skip }, () => {
	// Where the data counts these as kill credit on the NPC, the goal stays a `kill` tracking the
	// objective and its text is what the guide window shows; where the game's own objective list
	// makes them talks (#859), the goal is a `talk` tracking the objective, which reads "Talk to".
	const talks = [
		// (Zarrin's Camping 101: Cooking is now done by training Cooking from him: #743.)
		['forever/horde/03-silverpine-forest.guide', 93739, 1, 'Nazgrel'],
		['forever/horde/03-silverpine-forest.guide', 93739, 2, "Vol'jin"],
		// (Sylvanas is talked to on the Undercity stop at the end of the Silverpine guide, since the Horde 12-30 re-chain.)
		['forever/horde/03-silverpine-forest.guide', 93739, 4, 'Lady Sylvanas Windrunner'],
		[ASHENVALE_HORDE, 93739, 3, 'Cairne Bloodhoof'],
		// Visur (#802): the Alliance Skyborne's Welcome to Shen'dar Village and The Missing Scholar.
		['forever/alliance/skyborne/01-zephras-isle.guide', 93461, 1, 'Rathiril Sunlance'],
		['forever/alliance/skyborne/01-zephras-isle.guide', 93461, 2, 'Coriella Calmbreeze'],
		['forever/alliance/skyborne/01-zephras-isle.guide', 92849, 1, 'Fillion Flamebreeze'],
	];
	for (const [guide, quest, oi, name] of talks) {
		const { goal } = goals(guide)[at(goals(guide), `${quest}.${oi} (${name})`, (g) => (g.t === 'kill' || g.t === 'talk') && g.quest === quest && g.oi === oi)];
		if (goal.t === 'talk') assert.equal(goal.npcName, name, `${guide}: ${name}`);
		else assert.equal(goal.text, `Talk to ${name}`, `${guide}: ${name}`);
	}
	// Every kill goal whose note says to speak with someone says so itself.
	for (const guide of allGuides()) {
		for (const { goal } of goals(guide)) {
			if (goal.t === 'kill' && /^Speak with /.test(goal.note || '')) {
				assert.match(goal.text || '', /^Talk to /, `${guide}: ${goal.note}`);
			}
		}
	}
});


test(`Visur's report (#859): Desperate Times talks to Valennia, Ayessa and Elaadrin, in the order the game reveals them, on both Zephras Isle guides`, { skip }, () => {
	// The game lists one objective at the accept and reveals the next as each talk counts; the
	// data counted the three talks as kills.
	for (const guide of ['forever/alliance/skyborne/01-zephras-isle.guide', 'forever/horde/skyborne/01-zephras-isle.guide']) {
		const list = goals(guide);
		assert.equal(list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 92640).length, 0, `${guide}: no kill goal for Desperate Times`);
		const valennia = at(list, `${guide}: 92640.1 (Valennia)`, (g) => g.t === 'talk' && g.quest === 92640 && g.oi === 1 && g.npc === 252383);
		const ayessa = at(list, `${guide}: 92640.2 (Ayessa)`, (g) => g.t === 'talk' && g.quest === 92640 && g.oi === 2 && g.npc === 251968);
		// (Desperate Times' own talk: A Grand Adventure talks to Elaadrin before it, #956.)
		const elaadrin = at(list, `${guide}: Elaadrin`, (g) => g.t === 'talk' && g.quest === 92640 && g.npc === 252475);
		assert.ok(valennia < ayessa && ayessa < elaadrin, `${guide}: Valennia, then Ayessa, then Elaadrin`);
		assert.ok(located(list[ayessa]), `${guide}: the arrow leads to Ayessa, west of town`);
	}
});


// Desperate Times asks every Skyborne for both leaders, whatever their side: Horde players talk to Elaadrin Evengale,
// who shows hostile to them (recordings: 12 Horde people ticked his line). The Horde guide says so, so the red name
// doesn't look like the guide sending them to the other faction.
test('Zephras Isle (Horde): Desperate Times says the quest needs both leaders, the Alliance one included', { skip }, () => {
	const list = goals('forever/horde/skyborne/01-zephras-isle.guide');
	const elaadrin = at(list, 'Elaadrin', (g) => g.t === 'talk' && g.quest === 92640 && g.npc === 252475);
	const text = [list[elaadrin].step.note, list[elaadrin].step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /red to you/, 'the step says Elaadrin shows red but talks');
	assert.match(text, /needs both/, 'the step says the quest needs both leaders');
});


// Desperate Times on the Alliance Zephras guide (0.4.0 audit): Ayessa Dawnsinger, the Horde's leader the quest needs,
// shows hostile to every recorded Alliance Skyborne (10 people) and still talks to them (25 of 25 completions talked
// to both leaders). The step says so, as the Horde guide's step does for Elaadrin.
test('Zephras Isle (Alliance): Desperate Times says Ayessa shows red but talks to you, and the quest needs both leaders', { skip }, () => {
	const tips = stepTips('forever/alliance/skyborne/01-zephras-isle.guide', /^\s+talk 251968 quest 92640\.2\b/).join(' ');
	assert.match(tips, /Ayessa's name shows red to you, but she talks to you all the same, and the quest needs both/);
});

// Partially Digested Collar (93568) is started by the collar and counts the collar as its objective: the accept
// leaves it in the bags (players' recordings: 10 people, "item x1 Partially Digested Collar" at the accept, handed
// in to Liranne). So the Liranne step may wait on the collar and hold the accept and the hand-in together; the
// lint's gate-consumed check reads the objective and lets it be.
test('forever/40-50/shendralas.guide: Liranne\'s step keeps the collar, the objective of the quest it starts, through the hand-in', { skip }, () => {
	const st = compiled('forever/40-50/shendralas.guide').steps.find((s) => s.goals.some(is('accept', 93568)));
	assert.ok(refData().quests[93568].objectives.some((o) => o.type === 'item' && o.id === 259461), 'the collar is the quest\'s objective');
	assert.ok(st.goals.findIndex(is('accept', 93568)) < st.goals.findIndex(is('turnin', 93568)), 'accept, then the hand-in, in one step');
});

// Sekyno's report (#2946): Liranne is not there before Mordent's pylons chain is done, yet While you're here sent a
// player carrying the collar to her empty spot after only Strange Pylons. Her step (and so While you're here) waits
// for A Brief History Lesson (93016), as the route reaches her.
test('forever/40-50/shendralas.guide: Sekyno\'s report (#2946): Liranne\'s step waits for the pylons chain', { skip }, () => {
	const steps = compiled('forever/40-50/shendralas.guide').steps;
	const st = steps.find((s) => s.goals.some(is('turnin', 93568)));
	assert.ok((st.when || []).some((p) => p.k === 'turnedin' && !p.neg && [].concat(p.q).includes(93016)), 'only once A Brief History Lesson is handed in');
	const history = steps.findIndex((s) => s.goals.some(is('turnin', 93016)));
	assert.ok(history >= 0 && history < steps.indexOf(st), 'the route hands it in first');
});

// Shen'dralas western pylon (route review 0.4.3, both factions): the band's worst spot for players following the
// guide (players' recordings: 6 people, 15 deaths on Powering the Pylons there, all east of the pylon, where the
// Decrepit Pylon Protectors stand in twos and threes with the Corpsefeeder and the Magram Necrokhans, elites of 45).
// The repair step leads first to the quiet road just south of the pylon, on its west edge (no Protectors behind),
// names the pull and the side to keep off,
// and the earlier steps keep the Magram (Necrokhans included) neutral: the journal from the Outcast Necromancers,
// the fragment at Magram Village without a fight.
test('forever/40-50/shendralas.guide: the western pylon is repaired from its quiet south side, away from the elites', { skip }, () => {
	const steps = compiled('forever/40-50/shendralas.guide').steps;
	const st = steps.find((s) => s.goals.some((g) => g.t === 'use' && g.item === 271882 && g.quest === 96018 && g.oi === 2));
	assert.ok(st, 'the western pylon\'s repair step');
	const repair = st.goals.find((g) => g.t === 'use');
	const approach = steps[steps.indexOf(st) - 1];
	const pin = approach.goals.find((g) => g.t === 'goto');
	assert.ok(approach.label && pin, 'the road step comes right before the repair');
	assert.ok(pin.x <= repair.x && pin.y > repair.y, 'approach the west edge from the south');
	assert.deepEqual(repair.spots.map(({ x, y }) => [x, y]), [[43.97, 35.59], [43.89, 35.64]], 'both repair targets are on the west face');
	const crystal = steps.flatMap((s) => s.goals).find((g) => g.t === 'collect' && g.quest === 99257);
	assert.equal(crystal.npc, 252711);
	assert.deepEqual(crystal.spots.map(({ x, y }) => [x, y]), repair.spots.map(({ x, y }) => [x, y]), 'the heart uses the same west-side pulls');
	const tips = approach.note || '';
	assert.match(tips, /one Decrepit Pylon Protector at a time/, 'the pull');
	assert.match(tips, /Careful: stay off the pylon's east and north-east side/, 'the side to keep off');
	assert.match(tips, /Corpsefeeder \(level 45, elite\)/, 'names the Corpsefeeder');
	assert.match(tips, /Necrokhan/, 'names the Necrokhans');
	const journalStep = steps.find((s) => s.goals.some(is('accept', 93644)));
	const collect = journalStep.goals.find((g) => g.t === 'collect' && g.item === 260347);
	assert.deepEqual(collect.spots.map(({ x, y }) => [x, y]), [[27.30, 23.95], [26.59, 27.52]]);
	assert.equal(collect.npc, 11559, 'target Outcasts, not Magram');
	assert.match(journalStep.note, /Take it from the Outcast Necromancers and leave the Magram alone/, 'the journal keeps the Magram neutral');
	const village = steps.find((s) => s.goals.some((g) => g.t === 'collect' && g.item === 255656)).note || '';
	assert.match(village, /pick the fragment up without a fight/, 'so does the fragment');
});

test('Shen\'dralas: Mana Mania is only offered to groups after A Heart of Crystal', { skip }, () => {
	const steps = compiled('forever/40-50/shendralas.guide').steps;
	const heart = steps.findIndex((s) => s.goals.some((g) => g.t === 'turnin' && g.quest === 99257));
	const follow = steps.findIndex((s) => s.goals.some((g) => g.t === 'accept' && g.quest === 99258));
	assert.ok(heart >= 0 && follow > heart);
	for (const k of ['group', 'turnedin']) assert.ok(steps[follow].when.some((w) => w.k === k && !w.neg && [].concat(w.q).includes(k === 'group' ? 99258 : 99257)));
});

// #4135 (gidi_, 0.4.2.2): each pylon's line of Powering the Pylons ticks on Repair and Recharge Pylon, the spell of the
// Pile of Pylon Parts (271882) the quest hands over (players' recordings: 79 of 79 repairs; 25 with no Protector killed
// in the minute before). The repairs were `kill` goals on the Decrepit Pylon Protectors, so While you're here offered
// Protector kills for the quest, and the western repair waited for the road step south of the pylon: a player who
// repaired it from elsewhere was sent back to the road. The repairs are uses of the Pile, and the western one no longer
// waits for the road step (whose goto passes once the repair is done).
test('Shen\'dralas: the pylons are repaired with the Pile of Pylon Parts, and the road step never holds a repaired pylon (#4135)', { skip }, () => {
	const steps = compiled('forever/40-50/shendralas.guide').steps;
	for (const oi of [2, 3]) {
		const goal = steps.flatMap((s) => s.goals).find((g) => g.quest === 96018 && g.oi === oi);
		assert.ok(goal && goal.t === 'use' && goal.item === 271882, `pylon line ${oi} is a use of the Pile of Pylon Parts`);
	}
	assert.ok(!steps.flatMap((s) => s.goals).some((g) => g.t === 'kill' && g.quest === 96018), 'no Protector kill counts for the quest');
	const west = steps.find((s) => s.goals.some((g) => g.quest === 96018 && g.oi === 2));
	assert.ok(!(west.when || []).some((w) => w.k === 'done'), 'the western repair does not wait for the road step');
});

// #4138 (gidi_, 0.4.2.2): Mana Mania's Nascent Pylon Protector is an elite (every recorded kill, 23 of 23), but it comes
// alone, and 13 of the 20 players recorded killing it had no group. It stays a group choice; its tip says so.
test('Shen\'dralas: Mana Mania\'s tip says the elite comes alone and most players killed it without a group (#4138)', { skip }, () => {
	const steps = compiled('forever/40-50/shendralas.guide').steps;
	const st = steps.find((s) => s.goals.some((g) => g.t === 'accept' && g.quest === 99258));
	assert.match(st.note || '', /comes alone: most players in our recordings killed it without a group/);
});


// A Last Request (93927): the game's objective 1 is the Bloody Note ("Collect
// and read the note"), 2 is Skypriest Aanders (players' recordings, Forever's
// quest data). Written swapped, the note goal followed Aanders' line and stayed
// open after the note was read.
test('Zephras Isle: A Last Request\'s note and Skypriest Aanders count the objectives the game gives them (#825)', { skip }, () => {
	const order = fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'data', 'quest_objective.jsonl'), 'utf8').split('\n').filter(Boolean).map((l) => JSON.parse(l)).filter((o) => o.quest === 93927);
	const n = (target) => order.find((o) => o.target === target).n;
	assert.deepEqual([n(254871), n(256966)], [1, 2], 'Forever\'s quest data: the note first, Aanders second');
	for (const guide of ['forever/alliance/skyborne/01-zephras-isle.guide', 'forever/horde/skyborne/01-zephras-isle.guide']) {
		const list = goals(guide);
		const note = list[at(list, `${guide}: the Bloody Note`, (g) => g.t === 'collect' && g.item === 254871 && g.quest === 93927)].goal;
		const aanders = list[at(list, `${guide}: Skypriest Aanders`, (g) => g.t === 'kill' && g.npc === 256966 && g.quest === 93927)].goal;
		assert.deepEqual([note.oi, aanders.oi], [n(254871), n(256966)], guide);
	}
});

const SKYBORNE_HORDE = { race: 'Skyborne', raceName: 'Skyborne', faction: 'Horde', cls: 'ROGUE', className: 'Rogue', level: 6 };

const SKYBORNE_ALLIANCE = { race: 'Skyborne', raceName: 'Skyborne', faction: 'Alliance', cls: 'ROGUE', className: 'Rogue', level: 4 };


// Visur's report (#848): Valanaar turn-ins sent the player to Dondallion Whisperwind for The
// Missing Scholar (92850), but only Fillion Flamebreeze (253285), who stands beside him, takes it.
// A correction had added Dondallion as a second ender; with the corrections applied, as
// `data build` does, the hand-in leads to Fillion.
test(`${ZEPHRAS_ALLIANCE}: Visur's report (#848): The Missing Scholar is handed in to Fillion Flamebreeze, not Dondallion Whisperwind`, { skip }, () => {
	const corrected = loadData(DATA);
	const fix = loadCorrections().quests['92850'];
	if (fix) Object.assign(corrected.quest(92850), fix.set);
	assert.deepEqual(corrected.quest(92850).end.npc, [253285], 'Fillion Flamebreeze is the only ender');
	const file = path.join(OFFICIAL_DIR, ZEPHRAS_ALLIANCE);
	const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], corrected);
	const turnin = guides[0].steps.flatMap((step) => step.goals).find(is('turnin', 92850));
	assert.ok(turnin, 'The Missing Scholar is handed in');
	assert.equal(turnin.npc, 253285, 'handed in to Fillion Flamebreeze');
});


// The Great Outdoors: /sit by Raan's campfire for Boosted Rest; nothing to click.
test('Sato\'s report: The Great Outdoors on Zephras Isle is done by sitting at Raan\'s campfire, not by clicking it', { skip }, () => {
	const fire = refData().spawns('object', 460003).find((x) => x.map === 2521);
	for (const guide of [ZEPHRAS_HORDE, ZEPHRAS_ALLIANCE]) {
		const list = goals(guide);
		assert.deepEqual(list.filter(({ goal }) => goal.quest === 96101 && goal.t === 'interact').map(({ s }) => s), [], `${guide}: no click goal`);
		const take = at(list, `${guide}: accept 96101`, is('accept', 96101));
		const sit = at(list, `${guide}: complete 96101`, is('complete', 96101));
		assert.ok(take < sit && sit < at(list, `${guide}: turnin 96101`, is('turnin', 96101)), `${guide}: done between its accept and its turn-in`);
		assert.ok(close(list[sit].goal, { map: 2521, x: fire.pts[0][0], y: fire.pts[0][1] }, 0.3), `${guide}: the arrow leads to Raan's campfire`);
	}
});


// The Gift of Skysight and Reading the Ley Lines are the racial spells cast
// at the place: the line says so, and still counts from the quest log.
test('Sato\'s report: the Skysight and Read Ley Line objectives tell you to cast the racial, and tick from the quest log', { skip }, () => {
	for (const [guide, who, quest, spell] of [[ZEPHRAS_HORDE, SKYBORNE_HORDE, 92598, 'Skysight'], [ZEPHRAS_ALLIANCE, SKYBORNE_ALLIANCE, 92597, 'Read Leyline']]) {
		const list = goals(guide);
		const i = at(list, `${guide}: the objective of ${quest}`, (g) => g.quest === quest && g.oi === 1);
		const view = stepView(guide, who, list[i].s, `w.onQuest(${quest}, { { required = 1, fulfilled = 1 } })`);
		const line = view.goals.find((g) => g.quest === quest && g.t !== 'accept' && g.t !== 'turnin');
		assert.ok(!/^Click\b/.test(line.text) && line.text.includes(spell), `${guide}: "${line.text}" names ${spell}, not a click`);
		assert.equal(line.status, 'done', `${guide}: ticked once the quest log counts it`);
	}
});


// Welcome to Shen'dar Village: talking to Illaya before the step counts.
test(`${ZEPHRAS_HORDE}: Sato's report: Welcome to Shen'dar Village follows its objectives, and is taken before Illaya's talk`, { skip }, () => {
	const list = goals(ZEPHRAS_HORDE);
	assert.ok(at(list, 'accept 92514', is('accept', 92514)) < at(list, 'talk 251902 quest 92595.1 (Illaya)', is('talk', 92595)), 'taken before the talk to Illaya for The Windshapers, which counts for it too');
	// The step with the two talks (the village round's first step; Raan's profession Camping 101s split it, #1559).
	const step = list[at(list, 'talk for 92514', (g) => g.t === 'talk' && g.quest === 92514)].s;
	assert.deepEqual(list.filter(({ s, goal }) => s === step && goal.t === 'talk' && !goal.quest).map(({ goal }) => goal.npc), [], 'no bare talk goal that only counts during the step');
	const objectives = (illaya, coriella) => stepView(ZEPHRAS_HORDE, SKYBORNE_HORDE, step, `w.complete({ 92595 })
		w.onQuest(92514, { { required = 1, fulfilled = ${illaya} }, { required = 1, fulfilled = ${coriella} } })`)
		.goals.filter((g) => g.quest === 92514 && g.t !== 'turnin' && g.t !== 'accept').sort((a, b) => a.oi - b.oi).map((g) => g.status);
	// Objective 1 is Illaya, 2 Coriella, whichever line the step lists first.
	assert.deepEqual(objectives(1, 0).map((st) => st === 'done'), [true, false], 'Illaya done earlier, Coriella still to do');
	assert.ok(objectives(1, 1).every((st) => st === 'done'), 'both done: only the turn-in is left');
});


// --- Flow re-order (2026-11-07, #1093): Zephras Isle sent players back
// across the isle. Both factions walked past Fendaal Windstone and his
// assassins on the road to Valanaar and came back for them on the turncoat's
// trip; Horde Skyborne walked back to Raan's campfire from the hippogryph
// nests and from the far-north gyrozephyrs back to Aamelia's farm; the
// Alliance's last Valanaar stop went Elaadrin -> Talaanis -> Elaadrin -> the
// west gate; four along lists.
test('Zephras Isle, both factions: flow re-order: Fendaal on the road in, no along steps, no trip back to the campfire or the farm', { skip }, () => {
	for (const guide of [ZEPHRAS_ALLIANCE, ZEPHRAS_HORDE]) {
		const list = goals(guide);
		const { steps } = compiled(guide);
		assert.deepEqual(steps.filter((st) => st.along).map((st) => st.title), [], `${guide}: no along steps`);
		const fendaal = at(list, `${guide}: turnin 98512`, is('turnin', 98512));
		const valanaar = list.findIndex(({ goal }) => goal.t === 'turnin' && (goal.quest === 93948 || goal.quest === 92701));
		assert.ok(fendaal < valanaar, `${guide}: Al'Aketh Assassins done before the first Valanaar stop`);
		assert.ok(fendaal < at(list, `${guide}: accept 92643 (The Turncoat)`, is('accept', 92643)), `${guide}: not on the turncoat's trip`);
	}
	const horde = goals(ZEPHRAS_HORDE);
	const campfire = at(horde, 'complete 96101 (The Great Outdoors)', is('complete', 96101));
	assert.equal(horde[campfire].s, horde[at(horde, 'turnin 92472 (Aonda)', is('turnin', 92472))].s, 'Horde: the campfire on the first Shen\'dar stop');
	assert.ok(at(horde, 'turnin 92693 (Standing Our Ground)', is('turnin', 92693)) < at(horde, 'collect 260883 (Enchanted Gyrozephyr)', (g) => g.t === 'collect' && g.item === 260883), 'Horde: Aamelia\'s chain finished before the gyrozephyrs');
	const alliance = goals(ZEPHRAS_ALLIANCE);
	assert.ok(at(alliance, 'accept 93951 (Taleen)', is('accept', 93951)) < at(alliance, 'collect 6889 (Small Egg)', (g) => g.t === 'collect' && g.quest === 92553), 'Alliance: Taleen on the first Shen\'dar stop');
	assert.ok(at(alliance, 'accept 94896 (Ealaane)', is('accept', 94896)) < at(alliance, 'turnin 92699 (Elaadrin)', is('turnin', 92699)), 'Alliance: Ealaane on the first walk through Valanaar');
	const last = at(alliance, 'turnin 93835 (Confront Lorthuna)', is('turnin', 93835));
	const firstHalf = alliance.slice(last).findIndex(({ goal }) => goal.t === 'turnin' && goal.quest === 93089);
	assert.ok(alliance.slice(last, last + firstHalf).some(({ goal }) => goal.t === 'turnin' && goal.quest === 94896), 'Alliance: Ealaane before the last visit to Elaadrin');
});


// Aggressive Encroachment: the Scrawny Ursera are on the slope west of
// Thendal Village (Forever's quest data), not in the village. That spawn fix is
// in the maintainers' corrections overlay, so this needs it.
test('Sato\'s report: the Scrawny Ursera step leads to the slope west of Thendal Village', { skip }, (t) => {
	const fix = (loadCorrections().npcs[250926] || {}).addSpawns;
	if (!fix) return t.skip('maintainer-only input, skipped (the corrections overlay)');
	const fixed = fix[2521].pts;
	assert.ok(fixed.every(([x]) => x <= 41.6), 'the corrected spawns are all west of the village');
	for (const guide of [ZEPHRAS_HORDE, ZEPHRAS_ALLIANCE]) {
		const list = goals(guide);
		const { goal } = list[at(list, `${guide}: Scrawny Ursera Claw`, (g) => g.t === 'collect' && g.item === 251918)];
		assert.ok(fixed.some(([x, y]) => close(goal, { map: 2521, x, y }, 0.3)), `${guide}: the arrow's point ${goal.x},${goal.y} is at a Scrawny Ursera spawn`);
		for (const sp of (goal.spots || []).filter((o) => !o.alt)) assert.ok(sp.x <= 41.7, `${guide}: the spot ${sp.x},${sp.y} is west of the village`);
	}
});


// #2781 (Brumeire, Zephras Isle): Welcome to Azeroth (95350) is offered without The Earthen Ring (95349): players'
// recordings, 19 people. The data build re-added the server's previous-quest link, so a character carrying 95350
// counted the whole Zephras Isle story behind it as handed in (Own.chainPast): the guide ticked A Firm Response (93746)
// and waited on Blood for Blood, which Ayessa Dawnsinger offers only after it. The correction drops the link.
test('#2781: Welcome to Azeroth has no prerequisite, so carrying it proves nothing of the Zephras Isle story', () => {
	const fix = loadCorrections().quests['95350'];
	assert.deepEqual(fix && fix.set.pre, [], 'the correction drops The Earthen Ring (95349)');
	assert.deepEqual(fix.set.preAny, []);
});


// --- Thendal Grove (Alx-Ryan, #363): the guide walked you to Rorian, up the
// watchtower a few steps from Elatrell, then floated you back down to Rorian.
// The tower comes first now: The Anchors of Zephras and Falling With Style
// (both need level 2 and nothing else), then the Walk on Air glide down to
// Rorian, who takes Harmony in Balance and Falling With Style on one visit.
// Falling With Style counts the Walk on Air cast at the top of the tower (players' recordings: the line "Use Walk
// on Air" at every accept, done on the tower's top), so its goal is there, before Rorian's hand-ins.

test(`Alx-Ryan's report (#363): on Zephras Isle, the watchtower quests come before Rorian, who takes Harmony in Balance and Falling With Style on one visit`, { skip }, () => {
	for (const guide of [ZEPHRAS_ALLIANCE, ZEPHRAS_HORDE]) {
		const list = goals(guide);
		const harmony = at(list, `${guide}: turnin 92461`, is('turnin', 92461));
		const falling = at(list, `${guide}: turnin 92474`, is('turnin', 92474));
		for (const quest of [94414, 92474]) assert.ok(at(list, `${guide}: accept ${quest}`, is('accept', quest)) < harmony, `${guide}: ${quest} is taken on the tower before Harmony in Balance is handed in`);
		assert.ok(at(list, `${guide}: turnin 94414`, is('turnin', 94414)) < harmony, `${guide}: The Anchors of Zephras is done before Rorian`);
		assert.equal(Math.abs(falling - harmony), 1, `${guide}: Harmony in Balance and Falling With Style are handed in one after the other`);
		assert.equal(list[falling].s, list[harmony].s, `${guide}: on the same step`);
		assert.equal(list[falling].goal.npc, list[harmony].goal.npc, `${guide}: to the same NPC, Rorian`);
		const cast = at(list, `${guide}: complete 92474`, is('complete', 92474));
		assert.ok(cast < harmony, `${guide}: Walk on Air before Rorian's hand-ins`);
		assert.ok(Math.hypot(list[cast].goal.x - 43.7, list[cast].goal.y - 24.1) < 1, `${guide}: on the tower's top (${list[cast].goal.x},${list[cast].goal.y})`);
	}
});


// --- The Broken Construct (𝔄𝔫𝔫𝔦𝔢, #285): the Horde Zephras Isle guide sent
// you for the Air Construct Core and the Crystallized Lightning, but never for
// the Enchanted Gyrozephyr (93737.3), which lies only south-west of Windsong
// Lake: one objective was lost when the route's `complete` was split into a
// goal per objective. Every objective of a quest handed in on Zephras Isle has
// its goal (or a `complete` for the whole quest) before the turn-in.
// Traditions of the Bluff's Prepared Incense is made from the four parts
// bought just before and used up on Hunter Rise, so it is never in the bags
// at the turn-in.
const COVERED_ELSEWHERE = new Set(['97485.1']);


test(`𝔄𝔫𝔫𝔦𝔢's report (#285): on Zephras Isle, every objective of a quest is sent for before its turn-in; the Enchanted Gyrozephyr at its spawns`, { skip }, () => {
	for (const guide of [ZEPHRAS_ALLIANCE, ZEPHRAS_HORDE]) {
		const list = goals(guide);
		list.forEach(({ goal }, i) => {
			if (goal.t !== 'turnin') return;
			const q = refData().quest(goal.quest);
			if (!q || !q.objectives || !q.objectives.length) return;
			const before = list.slice(0, i).filter(({ goal: g }) => g.quest === goal.quest && g.t !== 'accept' && g.t !== 'turnin');
			if (before.some(({ goal: g }) => g.t === 'complete' && !g.oi)) return;
			const missing = q.objectives.map((_, k) => k + 1).filter((oi) => !COVERED_ELSEWHERE.has(`${goal.quest}.${oi}`) && !before.some(({ goal: g }) => g.oi === oi));
			assert.deepEqual(missing, [], `${guide}: ${goal.quest} (${q.title}) is handed in with objectives never sent for`);
		});
	}
	const list = goals(ZEPHRAS_HORDE);
	const gyro = at(list, 'collect 260883', (g) => g.t === 'collect' && g.item === 260883 && g.quest === 93737);
	assert.ok(gyro < at(list, 'turnin 93737', is('turnin', 93737)), 'before Riaani takes the quest');
	const spawns = refData().spawns('object', 616466).find((x) => x.map === 2521).pts;
	assert.ok(spawns.some(([x, y]) => close(list[gyro].goal, { map: 2521, x, y }, 1)), `the arrow's point ${list[gyro].goal.x},${list[gyro].goal.y} is at a gyrozephyr`);
});


// --- The Wounds of Betrayal (Phear, #395): the Alliance Zephras Isle guide
// wrote it as a bare `complete`, which has no place, so the step had no arrow
// into the Nightfang Den; the Horde guide points at the druids and Jorel.
// Standing Our Ground was the same. Each objective of these quests is its own
// goal with a place, before the turn-in, in both guides.

test(`Phear's report (#395): on Zephras Isle, The Wounds of Betrayal and Standing Our Ground lead to each objective, in both guides`, { skip }, () => {
	for (const guide of [ZEPHRAS_ALLIANCE, ZEPHRAS_HORDE]) {
		const list = goals(guide);
		for (const quest of [94489, 92693]) {
			const take = at(list, `${guide}: accept ${quest}`, is('accept', quest));
			const give = at(list, `${guide}: turnin ${quest}`, is('turnin', quest));
			const between = list.slice(take + 1, give).filter(({ goal }) => goal.quest === quest);
			assert.deepEqual(between.filter((x) => !located(x)).map(({ goal }) => goal.t), [], `${guide}: every goal of ${quest} has a place for the arrow`);
			const objectives = refData().quest(quest).objectives.map((_, i) => i + 1);
			assert.deepEqual(objectives.filter((oi) => !between.some(({ goal }) => goal.oi === oi)), [], `${guide}: every objective of ${quest} has its goal before the turn-in`);
		}
	}
});


// Alliance route round (0.4.3, AuditA40 5(b)): players who walk into the Riverglades on their own at about 38 die most
// at the Western Front (Carving a Path: 25 people, 42 deaths at 43.3) and the port's second wave; followers of the
// guide (entering at 41.4) are sound. The first quest step says the guide is written for 41-45 and what waits, and a
// step shown only below 44 warns before Sergeant Riftan's camp: Champions 43-44, Thralls 44, elite Enforcers 45 on
// patrol, Overlord Kilgar 46 for a group.
test('Riverglades (Alliance 0.4.3): early visitors are warned at the first step and before the Western Front', { skip }, () => {
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	const tips = (i) => [].concat(list[i].step.note || []).join(' ');
	assert.match(tips(at(list, 'accept 95147', is('accept', 95147))), /written for levels 41-45[^"]*Western Front[^"]*Enforcers \(45\)/, 'the first step says who the guide is for');
	const riftan = at(list, 'turnin 94886', is('turnin', 94886));
	// Fix round 2026-11-20: the port's top-up now also stops at 44 (`when level<44`), earlier in the guide; the Western
	// Front warning is the last such step before Sergeant Riftan.
	const below44 = ({ step }) => (step.when || []).some((p) => p.k === 'level' && p.op === '<' && p.n === 44 && !p.frac);
	const warn = list.slice(0, riftan).findLastIndex(below44);
	assert.ok(warn >= 0 && warn < riftan, 'a step below level 44 before Sergeant Riftan');
	assert.match(tips(warn), /Careful:[^"]*Champions are 43-44[^"]*Enforcers \(elites, 45\)[^"]*Kilgar \(46, elite\)/, 'it names the camps and elites');
	assert.ok(list[riftan].s - list[warn].s <= 1, 'right before the camp');
});


// Zephras Isle (Alliance): from the Ursera den the guide went to Hanaa first and walked back north to the
// grove; now the grove's hand-ins, then Hanaa on the way south to Shen'dar.
test(`${ZEPHRAS_ALLIANCE}: flow re-order: Aetheen and Valreaa before Hanaa, on the way south`, { skip }, () => {
	const list = goals(ZEPHRAS_ALLIANCE);
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	assert.ok(idx('turnin', 92470) < idx('accept', 92544), 'Aetheen before Hanaa');
	assert.ok(idx('turnin', 92473) < idx('accept', 92544), 'Valreaa before Hanaa');
	assert.ok(idx('turnin', 92544) < idx('turnin', 92472), 'Hanaa before Shen\'dar');
});


// Flow review, Zephras Isle (Horde): Hanaa's camp lies on the road south to Shen'dar; the guide went there
// from the den and walked back north to the village for Valreaa and Aetheen.
test('forever/horde/skyborne/01-zephras-isle.guide: flow review: the village hand-ins before Hanaa Nightwind', { skip }, () => {
	const list = goals('forever/horde/skyborne/01-zephras-isle.guide');
	const hanaa = at(list, 'accept 92544', is('accept', 92544));
	assert.ok(at(list, 'turnin 92470', is('turnin', 92470)) < hanaa && at(list, 'turnin 92473', is('turnin', 92473)) < hanaa);
	assert.ok(at(list, 'turnin 92470', is('turnin', 92470)) > at(list, "Urs'anah", (g) => g.t === 'kill' && g.quest === 92470), 'after the den');
});



// Final route review, Alliance 40-60: Loch Modan once each way (Ghak's quest from Thelsamar where the flight lands, the
// seed's order). Since 0.3.7 the loop is done from the Badlands at 43, where the route already is: Ghak's quest is taken
// in Thelsamar where the Riverglades guide's flight lands (the Badlands guide's first step; until fix round 1 the
// Stranglethorn guide flew there and back for it) and handed in where the Badlands guide flies
// out, and the Hinterlands guide only sets the hearth there. The Booty Bay flight after Nethergarde was only for The
// Monogrammed Sash's group; since 0.3.7 it is for everyone (MacKinley and the Bloodsail captains), and the Sash and
// Negolash steps stay group-only.
test('forever/alliance/40-50/05-the-hinterlands.guide: final review: Loch Modan once each way, the Sash and Negolash only for the group', { skip }, () => {
	const bad = goals('forever/alliance/40-50/02-badlands.guide');
	assert.ok(!goals('forever/alliance/40-50/01-stranglethorn-vale.guide').some(({ goal }) => goal.quest === 17), 'no Thelsamar trip on the Stranglethorn guide');
	assert.equal(bad[at(bad, 'accept 17', is('accept', 17))].step.title, 'Thelsamar', 'Ghak on the Badlands guide\'s opening Thelsamar step, where the flight lands');
	assert.ok(at(bad, 'accept 17', is('accept', 17)) < at(bad, 'accept 732', is('accept', 732)), 'before the Badlands');
	assert.match(fs.readFileSync(path.join(__dirname, '..', 'guides', 'forever', 'alliance', '40-50', '01b-riverglades.guide'), 'utf8'), /\n\s+fly "Thelsamar"\n(?![\s\S]*\nstep )/, 'the Riverglades guide ends on the flight to Thelsamar');
	const sb = (what, pred) => bad[at(bad, what, pred)].s;
	assert.ok(sb('turnin 706', is('turnin', 706)) < sb('turnin 739', is('turnin', 739)), 'the Badlands first, then Ironband');
	assert.ok(sb('turnin 739', is('turnin', 739)) < sb('urns', (g) => g.t === 'collect' && g.quest === 704), 'Ironband, then the dig');
	assert.equal(sb('urns', (g) => g.t === 'collect' && g.quest === 704), sb('mushrooms', (g) => g.t === 'collect' && g.quest === 17), 'urns and mushrooms in one step');
	assert.ok(sb('turnin 704', is('turnin', 704)) < sb('turnin 17', is('turnin', 17)), 'Ironband on the way back, then Ghak');
	assert.ok(sb('turnin 17', is('turnin', 17)) < sb('fly Southshore', (g) => g.t === 'fly' && /Southshore/.test(g.location || '')), 'before the flight out');
	const list = goals('forever/alliance/40-50/05-the-hinterlands.guide');
	assert.ok(!list.some(({ goal }) => [17, 739, 704].includes(goal.quest)), 'no second Loch Modan loop');
	assert.ok(list.some(({ goal }) => goal.t === 'sethome' && /Ironforge/.test(goal.location || goal.label || JSON.stringify(goal))), 'the hearth for the Searing Gorge guide (Ironforge since the 0.4.0 audit)');
	for (const q of [8552, 8554]) {
		const e = list[at(list, `accept ${q}`, is('accept', q))];
		assert.ok((e.step.when || []).some((w) => w.k === 'group'), `${q} only for the group`);
	}
});


// Recorded spots (2026-11-09): Aamelia Windfield's quests are given and handed in at her farmhouse (12-13 people each),
// not at her second spawn up the field; the cultist ears come from Vayn's own camp (13 people).
test(`${ZEPHRAS_ALLIANCE}: #1415: Aamelia's quests at her farmhouse; the cultist ears at Vayn's camp`, { skip }, () => {
	const list = goals(ZEPHRAS_ALLIANCE);
	for (const [t, q] of [['turnin', 92679], ['turnin', 92682], ['turnin', 92683], ['turnin', 92684], ['accept', 92685], ['turnin', 92685], ['turnin', 92698], ['accept', 92693]]) {
		const { goal } = list[at(list, `${t} ${q}`, is(t, q))];
		assert.ok(Math.hypot(goal.x - 46.7, goal.y - 81.95) < 0.5, `${t} ${q} at the farmhouse (${goal.x},${goal.y})`);
	}
	const ids = new Set(PLACES().map((p) => p.id));
	for (const id of ['zephras-aamelia-92679-ender', 'zephras-aamelia-92685-giver', 'zephras-aamelia-92693-giver']) assert.ok(ids.has(id), `data/places.json ${id}`);
	const ears = list[at(list, 'collect 258771', (g) => g.t === 'collect' && g.quest === 93165)].goal;
	assert.ok(Math.hypot(ears.x - 63.7, ears.y - 37.1) < 1.5, `the ears lead to Vayn's camp (${ears.x},${ears.y})`);
	const eggs = list[at(list, 'collect 6889', (g) => g.t === 'collect' && g.quest === 92553 && g.item === 6889)].goal;
	assert.ok(Math.hypot(eggs.x - 42.1, eggs.y - 39.4) < 1.5, `the Small Eggs lead to the Galestriders by the village (${eggs.x},${eggs.y})`);
});


test('Valanaar (Alliance): listen to Alvarion before hunting the skyhoppers', { skip }, () => {
	const list = goals(ZEPHRAS_ALLIANCE);
	const take = at(list, 'Blood Tithe', is('accept', 92679));
	const story = at(list, 'Alvarion’s story', (g) => g.t === 'talk' && g.quest === 92679);
	assert.ok(take < story && story < at(list, 'skyhoppers', is('kill', 93949)));
});


// Final route review 0.3.6: the group branch's WANTED: Vulgara the Insatiable (93318) was handed to Danarii Bellowveil
// after Valanaar's inn, a walk back north-west to Shen'dar and south-east again. It goes to her on the Shen'dar stop
// after the hippogryph loop, where her own quest (92551) is handed in, before the road to Fendaal and Valanaar.
test(`${ZEPHRAS_ALLIANCE}: the Vulgara bounty is handed in on the Shen'dar stop, before the road to Valanaar`, { skip }, () => {
	const list = goals(ZEPHRAS_ALLIANCE);
	const hand = at(list, 'turnin 93318', is('turnin', 93318));
	assert.ok((list[hand].step.when || []).some((p) => p.k === 'group' && !p.neg), 'on the group branch');
	assert.ok(list[at(list, 'turnin 92551 (Danarii Bellowveil)', is('turnin', 92551))].s < list[hand].s, 'after the hippogryph loop brings you back to Shen\'dar');
	assert.ok(hand < at(list, 'accept 98512 (Fendaal Windstone)', is('accept', 98512)), 'before the road south-east to Valanaar');
});


// Fix round 2 (0.4.0): the Stranglethorn top-ups (42.16 on the Skullsplitters for the skipped Nesingwary hunts, 42.16 on
// the basilisks, 42.46 in Dustwallow) sat before nothing in the jungle that needed them; they are one top-up to 44.4 on
// the Riverglades' first Eastsea camp (buccaneers and musketeers 41-43), right before the second wave (43-45). The
// reviewer's point holds: no grind block before Booty Bay.
test('Alliance 42-44: the solo top-up for the skipped Nesingwary hunts is one Riverglades top-up before the pirates\' second wave (reviewer: the grind block before Booty Bay)', { skip }, () => {
	const g = goals('forever/alliance/40-50/01-stranglethorn-vale.guide');
	assert.ok(!g.some(({ goal }) => goal.t === 'level'), 'no grind block in Stranglethorn');
	const rg = goals('forever/alliance/40-50/01b-riverglades.guide');
	const tops = rg.map((e, i) => ({ ...e, i })).filter(({ goal }) => goal.t === 'level');
	assert.equal(tops.length, 1, 'one top-up in the Riverglades');
	const [top] = tops;
	assert.ok(top.goal.level >= 44 && top.goal.grind === 257901, 'to 44.4 on the Eastsea Buccaneers (41-42)');
	assert.ok(top.i < at(rg, 'kill 257915', (x) => x.t === 'kill' && x.npc === 257915), 'right before the second wave');
	assert.ok(!(top.step.when || []).some((p) => p.k === 'group'), 'for anyone short of it');
});


// The Riverglades guides, in both factions' routes since 0.4.0 (guides/forever/horde/40-50/01b-riverglades.guide and
// guides/forever/alliance/40-50/01b-riverglades.guide; any left in Polestar Experimental, experimental/guides, too):
// facts from players' recordings the routes stand on, read from the guide text so they hold without reference data.
const RIVERGLADES = path.join(__dirname, '..', 'experimental', 'guides');

const RIVERGLADES_HORDE = path.join(__dirname, '..', 'guides', 'forever', 'horde', '40-50', '01b-riverglades.guide');

const RG_ALLIANCE = path.join(__dirname, '..', 'guides', 'forever', 'alliance', '40-50', '01b-riverglades.guide');

const riverglades = () => [...(fs.existsSync(RIVERGLADES) ? fs.readdirSync(RIVERGLADES) : []).filter((f) => /^riverglades-.*\.guide$/.test(f)).sort().map((f) => path.join(RIVERGLADES, f)), RIVERGLADES_HORDE, RG_ALLIANCE];

const codeOf = (line) => line.split('--')[0];


// Hurley (Helping Hands), the lost horse (Rescue Roundup), Fuzzle (Biting the Hand), Dunston Willis (Dunston
// Checks Out) and Jom-jom (Jom-jom's Escape) set off as soon as their quest is taken: recorded players who did
// something else first failed Helping Hands at Turner's Logging Camp and took it again.
test('Riverglades: an escort is taken and walked in one step, so its NPC never sets off without the player', () => {
	const ESCORTS = [94861, 94992, 94963, 94927, 94556];
	const seen = new Set();
	for (const f of riverglades()) {
		for (const step of fs.readFileSync(f, 'utf8').split(/\n(?=step\b)/)) {
			const lines = step.split('\n').map(codeOf);
			for (const q of ESCORTS) {
				const taken = lines.findIndex((l) => new RegExp(`^\\s+accept ${q}\\b`).test(l));
				if (taken < 0) continue;
				seen.add(q);
				const walked = lines.findIndex((l) => new RegExp(`^\\s+complete ${q}\\b`).test(l));
				assert.ok(walked > taken, `${path.basename(f)}: ${lines[0]}: escort ${q} is walked in the step that takes it`);
			}
		}
	}
	assert.deepEqual([...seen].sort(), [...ESCORTS].sort(), 'every escort of the zone is in the guides');
});


// Demar Brant offers The Western Front, and Ashe Amberhall A Small Favor, only once Curious Trinkets and Scraps of
// Knowledge are handed in (players' offer windows): in the keep, Ashe's hand-ins come first.
test("Riverglades: Ashe Amberhall's Sunnyglade hand-ins come before The Western Front and A Small Favor", () => {
	const lines = fs.readFileSync(RG_ALLIANCE, 'utf8').split('\n').map(codeOf);
	const first = (verb, q) => lines.findIndex((l) => new RegExp(`^\\s+${verb} ${q}\\b`).test(l));
	for (const q of [94886, 94907]) {
		assert.ok(first('accept', q) >= 0, `${q} is taken`);
		for (const t of [94881, 94879]) {
			assert.ok(first('turnin', t) >= 0 && first('turnin', t) < first('accept', q), `${t} is handed in before ${q} is taken`);
		}
	}
});


// A guide's steps as lists of code lines (comments cut): an experimental guide's file name, or a path.
const rivergladesSteps = (file) => fs.readFileSync(path.isAbsolute(file) ? file : path.join(RIVERGLADES, file), 'utf8').split(/\n(?=step\b)/).map((s) => s.split('\n').map(codeOf));

const anyLine = (lines, re) => lines.some((l) => re.test(l));


// Benjy Wheeler offers Freshwater Fiends before My Kingdom for a Horse (players' offer windows), and its Mudfin murlocs
// drop Halligan Turner's murloc heads: one sweep along the river does both, instead of a second murloc hunt later.
test("Riverglades: Benjy Wheeler's murlocs and Halligan Turner's murloc heads are one sweep", () => {
	const steps = rivergladesSteps(RG_ALLIANCE);
	const sweep = steps.findIndex((lines) => anyLine(lines, /^\s+collect 267266\b/));
	assert.ok(sweep >= 0, 'the murloc heads are collected');
	for (const npc of [258574, 258573]) {
		assert.ok(anyLine(steps[sweep], new RegExp(`^\\s+kill ${npc}\\b.*\\bquest 94614\\.`)), `the heads' step kills ${npc} for Freshwater Fiends`);
	}
	const taken = steps.findIndex((lines) => anyLine(lines, /^\s+accept 94614\b/));
	assert.ok(taken >= 0 && taken < sweep, 'Freshwater Fiends is taken before the sweep');
});


// No class trainer stands in the Riverglades, and the Badlands & Hinterlands guide passes none: the Alliance trains in
// Stormwind at the end of the Riverglades guide whatever quests they carry, shamans in Ironforge (Stormwind has none),
// then flies to Thelsamar for the Badlands.
test('Riverglades: the Alliance trains at the end of the Riverglades guide and flies on to Thelsamar', () => {
	const steps = rivergladesSteps(RG_ALLIANCE);
	const questGated = (lines) => anyLine(lines, /^\s+when !?(onquest|complete|turnedin|available|level)\b/);
	assert.ok(steps.some((l) => anyLine(l, /^\s+fly "Stormwind"/) && anyLine(l, /^\s+only !Shaman\b/) && !questGated(l)), 'everyone but shamans flies to Stormwind');
	assert.ok(steps.some((l) => anyLine(l, /^\s+train class only .*\bWarrior\b/) && !questGated(l)), 'the class trainer step');
	assert.ok(steps.some((l) => anyLine(l, /^\s+train class only Shaman\b/) && anyLine(l, /^\s+fly "Ironforge"/) && !questGated(l)), 'shamans train in Ironforge');
	assert.ok(anyLine(steps[steps.length - 1], /^\s+fly "Thelsamar"/), 'the guide ends with the flight to Thelsamar');
	assert.ok(!steps.some((l) => anyLine(l, /^\s+abandon\b/)), 'nothing carried in is dropped: the Stranglethorn and Badlands quests are handed in on the route');
});


// The new zones are part of the Alliance route instead of being offered beside it. The Riverglades come
// after Stranglethorn Vale (about 42.7 by the level model, the level of their port and Western Front; 1,160 -> ~300
// minutes of grinding in 40-50), Shen'dralas after the Badlands & Hinterlands, then Feralas; no Choose-your-path card
// for either. Shen'dralas players come into Feralas from Desolace, so the Feralas guide's Barrens/Thalanaar opening is
// theirs to skip and Thalanaar's flight path is picked up at the end.
test('Alliance route: Stranglethorn -> Riverglades -> Badlands & Hinterlands -> Shen\'dralas -> Feralas, no cards for them', () => {
	const G = path.join(__dirname, '..', 'guides', 'forever');
	const head = (rel) => fs.readFileSync(path.join(G, rel), 'utf8').split('\n# ')[0];
	const nexts = (rel) => head(rel).split('\n').filter((l) => l.startsWith('next ')).map((l) => l.slice(5).trim());
	assert.deepEqual(nexts('alliance/30-40/06-badlands.guide'), ['forever/alliance/30-40/06b-desolace']);
	assert.deepEqual(nexts('alliance/40-50/01-stranglethorn-vale.guide'), ['forever/alliance/40-50/01b-riverglades']);
	assert.deepEqual(nexts('alliance/40-50/01b-riverglades.guide'), ['forever/alliance/40-50/02-badlands']);
	assert.deepEqual(nexts('alliance/40-50/02-badlands.guide'), ['forever/40-50/shendralas']);
	assert.ok(nexts('40-50/shendralas.guide').includes('forever/alliance/40-50/03-feralas'));
	const retired = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'guides', 'retired.json'), 'utf8'));
	for (const id of ['polestar-experimental/riverglades-alliance-1', 'polestar-experimental/shendralas']) assert.ok(retired.includes(id), `${id}: a saved tab opens its successor`);
	const feralas = fs.readFileSync(path.join(G, 'alliance/40-50/03-feralas.guide'), 'utf8').split(/\n(?=step\b)/);
	for (const title of ['Into The Barrens', 'Thalanaar flight master']) {
		assert.ok(feralas.find((s) => s.startsWith(`step ${title}\n`)).includes('\n  when !turnedin 93394\n'), `${title}: not for a player coming from Shen'dralas`);
	}
	assert.ok(feralas.some((s) => s.includes('\n  when !taxi "Thalanaar"\n') && s.includes('getfp "Thalanaar"')), 'Thalanaar\'s flight path for those who have not learnt it');
});


// 0.4.0: the Riverglades are the Horde route after Stranglethorn Vale & Swamp of Sorrows (the guide ends at the
// Harborage, about 43): Stonard flies to Kargath, known since the Badlands, and the ride goes in through Twilight's
// Shroud; the boat from Tanaris is for a character without Kargath's flight path (R17r). The Badlands no longer
// offer the zone as a route choice.
test('Riverglades (Horde route): after Stranglethorn Vale, flown in from Stonard by Kargath, the boat only without its flight path', () => {
	const steps = rivergladesSteps(RIVERGLADES_HORDE);
	const header = steps[0];
	assert.ok(anyLine(header, /^guide forever\/horde\/40-50\/01b-riverglades$/), 'a guide of the Horde route');
	assert.ok(anyLine(header, /^next forever\/horde\/40-50\/02-feralas$/), 'Feralas & Tanaris next');
	assert.ok(!anyLine(header, /^(pitch|pro|con) /), 'no route-choice card copy: it is the route');
	const H = (n) => fs.readFileSync(path.join(__dirname, '..', 'guides', 'forever', 'horde', n), 'utf8').split('\n');
	assert.deepEqual(H('30-40/06-badlands.guide').filter((l) => l.startsWith('next ')), ['next forever/horde/40-50/01-stranglethorn-vale'], 'the Badlands offer no choice');
	assert.deepEqual(H('40-50/01-stranglethorn-vale.guide').filter((l) => l.startsWith('next ')), ['next forever/horde/40-50/01b-riverglades']);
	const fly = steps.findIndex((l) => anyLine(l, /^\s+fly "Kargath"/));
	assert.ok(fly > 0 && anyLine(steps[fly], /^\s+when zone "Swamp of Sorrows"/) && anyLine(steps[fly], /^\s+when taxi "Kargath"/), 'from the Swamp, the Kargath flight');
	const foot = steps.findIndex((l) => anyLine(l, /^\s+when taxi "Kargath"/) && anyLine(l, /^\s+goto /) && !anyLine(l, /^\s+fly /));
	assert.ok(foot > fly, 'then a step rides in from Kargath');
	for (const re of [/^\s+fly "Freewind Post"/, /^\s+getfp "Gadgetzan"/, /Boat to Powderfuse Port/]) {
		const i = steps.findIndex((l) => anyLine(l, re));
		assert.ok(i > 0 && anyLine(steps[i], /^\s+when !taxi "Kargath"/), `${re}: only for characters without Kargath's flight path`);
	}
	const sleebo = steps.map((l, i) => (anyLine(l, /^\s+accept 96063\b/) ? i : -1)).filter((i) => i >= 0);
	assert.equal(sleebo.length, 2, "Gaseous Gold is taken on either way in");
	const rogmar = steps.findIndex((l) => anyLine(l, /^\s+getfp "Rog'mar"/));
	assert.ok(sleebo[1] > rogmar && anyLine(steps[sleebo[1]], /^\s+when available 96063\b/), "the foot way takes it after Rog'mar, once");
});


// The route's stops on either side of the zone carry its errands, each recorded taken and handed in by players:
// Report to Rog'mar (95141) from Commander Aggro'gosh on Stranglethorn's last Grom'gol stop goes to Krom'rosh; On
// the Other Side (95033, Tan'jani) and Shipping and Handling (95296, Friz) go to Camp Mojache and Steamwheedle Port,
// both on the Feralas & Tanaris guide's way. Twice Misplaced Trust (97332) follows Lozgil's two Stranglethorn quests,
// which the route takes since the Horde 0.4.0 audit (round 2).
test("Riverglades (Horde route): the zone's errands are taken and handed in at stops the route makes", () => {
	const H = (n) => rivergladesSteps(path.join(__dirname, '..', 'guides', 'forever', 'horde', '40-50', n));
	const stepOf = (steps, verb, q) => steps.find((l) => anyLine(l, new RegExp(`^\\s+${verb} ${q}\\b`)));
	const stv = H('01-stranglethorn-vale.guide'), glades = rivergladesSteps(RIVERGLADES_HORDE), feralas = H('02-feralas.guide');
	for (const [q, from, to, at] of [[95141, stv, glades, /^step (Grom'gol Base Camp|Rog'mar)$/],
		[95033, glades, feralas, /^step (Rog'mar|Camp Mojache)$/], [95296, glades, feralas, /^step (Powderfuse Port|Steamwheedle Port)$/]]) {
		const take = stepOf(from, 'accept', q), give = stepOf(to, 'turnin', q);
		assert.ok(take && at.test(take[0]), `${q} taken: ${take && take[0]}`);
		assert.ok(give && at.test(give[0]), `${q} handed in: ${give && give[0]}`);
	}
	// Since the Horde 0.4.0 audit (round 2) the route does Anything of Value and Zimmix's Great Escape in the 30-40
	// Stranglethorn guide, so Lozgil's Twice Misplaced Trust (97332) is taken on the first Booty Bay stop and handed to
	// Wharfmaster Whizzbuzz on the first Powderfuse Port stop.
	const tw = stepOf(stv, 'accept', 97332), tg = stepOf(glades, 'turnin', 97332);
	assert.ok(tw && /^step Booty Bay$/.test(tw[0]), `Twice Misplaced Trust taken in Booty Bay: ${tw && tw[0]}`);
	assert.ok(tg && /^step Wharfmaster Whizzbuzz$/.test(tg[0]), `and handed in to Whizzbuzz: ${tg && tg[0]}`);
});


// Clugfist offers Might Makes Right and Unworthy Champion (95424, 95425) only after Land of Giants (95420): all 17
// recorded characters who took them had handed it in. Land of Giants comes from Tran'gul after Spread the Word
// (95418), Clubtoe's word once Twilight No More! (95427, Chogg'Zac) is done, after Tran'gul's and Clubtoe's
// Sunnyglade quests. So the guide does Sunnyglade whole, Rog'mar, then Bolder'ok, as those players did; Clugfist's
// Decree, the Ring and Da'grosh's camp follow from Might Makes Right. Since 0.4.3 Chogg'Zac (a level-41 elite) is a
// group choice (Fitz's call): the chain still hangs on him, in the same order, for whoever takes it.
test("Riverglades (Horde route): Sunnyglade and Land of Giants come before Clugfist's quests in Bolder'ok", () => {
	const lines = fs.readFileSync(RIVERGLADES_HORDE, 'utf8').split('\n').map(codeOf);
	const first = (verb, q) => lines.findIndex((l) => new RegExp(`^\\s+${verb} ${q}\\b`).test(l));
	const order = [['turnin', 94672], ['turnin', 94680], ['turnin', 94727], ['turnin', 95601], ['turnin', 95602], ['turnin', 95427], ['turnin', 95418], ['turnin', 95420], ['accept', 95424], ['accept', 95425], ['accept', 95428], ['accept', 94744]];
	const at = order.map(([v, q]) => first(v, q));
	order.forEach(([v, q], i) => assert.ok(at[i] >= 0, `${v} ${q} is in the guide`));
	for (let i = 1; i < at.length; i++) assert.ok(at[i - 1] < at[i], `${order[i - 1].join(' ')} before ${order[i].join(' ')}`);
	const steps = rivergladesSteps(RIVERGLADES_HORDE);
	const chogg = steps.find((l) => anyLine(l, /^\s+collect 265750\b/));
	assert.ok(chogg && anyLine(chogg, /^\s+when group 95427\b/), "Chogg'Zac's heads are a group choice");
	const last = steps.find((l) => anyLine(l, /^\s+accept 94965\b/));
	assert.ok(last && anyLine(last, /^\s+when turnedin 94737\b/), "the Ring's last bouts wait for Gobam's errands");
});


// #2264 (rhoot, Skyborne Druid 14): the walk from Thunder Bluff to the Barrens went by "Into Mulgore" at 42.1,20.2,
// down the north lift's ramp to the plain north-east of it and back up over the ledge south-east; rhoot stood at a
// spot with nothing there and turned round. From Elder Rise (Mulgore's) the quickest way is the north lift and the
// ledge east of its foot (0 s; 13 s by 42.1,20.2). The Skyborne opener no longer walks down at all: it flies from
// Thunder Bluff to Orgrimmar (2026-11-28).
test('#2264: the walk from Thunder Bluff to the Barrens takes the lift on its way, and the Skyborne fly instead, in the guides and their seeds', () => {
	const stepOf = (file, title) => fs.readFileSync(file, 'utf8').split(/\n(?=step )/).find((s) => s.startsWith(`step ${title}\n`));
	for (const [rel, at, lift] of [['forever/horde/tauren/01-mulgore.guide', '42.3,21.7', /north lift/]]) {
		for (const file of [path.join(OFFICIAL_DIR, rel), path.join(__dirname, '..', 'forge', 'seed', 'guides', rel)]) {
			const step = stepOf(file, 'Into Mulgore');
			assert.ok(step, `${file}: an Into Mulgore step`);
			assert.ok(step.includes(`\n  goto ${at} "Into Mulgore"\n`), `${file}: Into Mulgore at ${at}`);
			assert.match(step, lift, `${file}: the tip names the lift`);
			assert.doesNotMatch(step, /42\.1,20\.2/, `${file}: not the north lift's ramp`);
		}
	}
	const rel = 'forever/horde/skyborne/01-zephras-isle.guide';
	for (const file of [path.join(OFFICIAL_DIR, rel), path.join(__dirname, '..', 'forge', 'seed', 'guides', rel)]) {
		assert.equal(stepOf(file, 'Into Mulgore'), undefined, `${file}: no walk down into Mulgore`);
		assert.match(stepOf(file, 'Fly to Orgrimmar') || '', /\n {2}fly "Orgrimmar"\n/, `${file}: flies from Thunder Bluff to Orgrimmar`);
	}
});


// A player on X (0.4.3.1, Skyborne Shaman): long runs on Zephras Isle and the Shaman class quests late. Call of Fire's
// Faladiel stands 350 yd from Belathaan, and the route took her heart only on the East Pylon trip, then went back for
// Olariaan and Kuramaa after the turncoat: the Searing Totem came about 90 minutes after level 10. Now the heart is
// taken on Belathaan's trip and the chain is finished from Valanaar right after, before the East Pylon. After Thunder
// Bluff the opener walked Mulgore, Camp Taurajo, the Crossroads and Durotar to Orgrimmar; Skyborne know Orgrimmar's
// flight path from the start, so it flies.
test('Zephras Isle (Horde): Call of Fire finished before the East Pylon, and the opener flies from Thunder Bluff to Orgrimmar', { skip }, () => {
	const list = goals(ZEPHRAS_HORDE).filter(forClass('SHAMAN'));
	const pos = (verb, q) => at(list, `${verb} ${q}`, is(verb, q));
	const heart = at(list, 'collect Faladiel\'s Heart', (g) => g.t === 'collect' && g.item === 277267);
	assert.ok(pos('accept', 93737) < pos('accept', 97243), 'Call of Fire taken after Riaani, on the way out to the orchard');
	assert.ok(pos('accept', 93746) < heart && heart < pos('turnin', 93746), 'Faladiel\'s Heart on Belathaan\'s trip');
	assert.ok(pos('turnin', 97257) < pos('turnin', 92871), 'the Searing Totem before the East Pylon trip');
	assert.ok(pos('turnin', 97257) < pos('accept', 92643), 'and before the turncoat');
	const all = goals(ZEPHRAS_HORDE);
	const fly = at(all, 'fly Orgrimmar', (g) => g.t === 'fly' && /Orgrimmar/.test(g.location || g.name || g.to || ''));
	assert.ok(at(all, 'turnin 97485', is('turnin', 97485)) < fly && fly < at(all, 'accept 834', is('accept', 834)), 'flies after Thunder Bluff, before Rezlak');
	assert.ok(!all.some(({ goal }) => goal.t === 'getfp' && ['Camp Taurajo', 'Crossroads'].includes(goal.location)), 'no walk to the Barrens flight paths');
});


// Alliance 1-12 audit (0.4.0, #2025): class training skipped at a capital visit right after a ding. Night Elves
// trained last in Dolanaar (~11) and next in Goldshire (~14.5), though their last Darnassus visit (~12) walks past
// every Night Elf class's trainers (13 people trained there at 12 on their own, players' recordings); Alliance
// Skyborne trained last in Valanaar (~13.5) and next at Westfall's end (~16), though they walk Stormwind at ~14
// (5 trained there on their own).
test('Alliance starts: training on the last Darnassus visit (Night Elves) and the Stormwind walk (Skyborne)', { skip }, () => {
	for (const [guide, zone, map, from, classes] of [
		[TELDRASSIL, 'Darnassus', 1457, 12, ['WARRIOR', 'HUNTER', 'ROGUE', 'PRIEST', 'DRUID']],
		[ZEPHRAS_ALLIANCE, 'Stormwind City', 1453, 14, ['WARRIOR', 'HUNTER', 'ROGUE', 'MAGE', 'DRUID']],
	]) {
		for (const cls of classes) {
			const list = goals(guide).filter(forClass(cls));
			const gated = (step) => (step.when || []).some((p) => p.k === 'level' && p.op === '>=' && !p.neg && p.n === from);
			const train = list.filter(({ step, goal }) => goal.t === 'train' && gated(step));
			assert.equal(train.length, 1, `${guide}: a ${cls} trains once from level ${from} (in ${zone})`);
			assert.ok((train[0].goal.candidates || []).some((c) => c.map === map && c.classes.includes(cls)), `${guide}: ${cls}: a trainer in ${zone}`);
		}
	}
});


// 0.4.0 route audit (F14, the #1508/#1518 pattern): the way from Ironforge to Thelsamar at the end of the Stranglethorn
// guide went by race (Humans, Night Elves, Skyborne fly; Dwarves and Gnomes ride). It goes by the flight path the
// character knows, and whoever just rode out to Dun Morogh's riding trainers rides on through the tunnel. Since the 0.4.0
// fix round the Stranglethorn guide ends in Ironforge (Ghak's mushrooms are taken where the Riverglades guide's flight to
// Thelsamar lands), so the way to Thelsamar is the Riverglades guide's last leg: by the known flight path there too.
test('Stranglethorn Vale (Alliance 42): Ironforge to Thelsamar by the known flight path, not by race (0.4.0 audit)', { skip }, () => {
	assert.ok(!goals('forever/alliance/40-50/01-stranglethorn-vale.guide').some(({ goal }) => goal.t === 'fly' && goal.location === 'Thelsamar'), 'no Thelsamar trip and back in Stranglethorn');
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	const flights = list.filter(({ goal }) => goal.t === 'fly' && goal.location === 'Thelsamar');
	assert.ok(flights.length > 0, 'the Riverglades guide flies to Thelsamar');
	for (const fly of flights) {
		assert.ok(!fly.step.only, 'the flight is for every race');
		assert.ok((fly.step.when || []).some((w) => w.k === 'taxi' && !w.neg), 'the flight needs the flight path');
	}
	const rides = list.filter(({ step, goal }) => step.title === 'Loch Modan' && goal.t === 'goto');
	assert.ok(rides.some(({ step }) => (step.when || []).some((w) => w.k === 'taxi' && w.neg)), 'a ride for whoever lacks the flight path');
	assert.ok(rides.every(({ step }) => !step.only), 'no race split');
});


// 0.4.3 (Fitz, 2026-11-20: Mount Hyjal joins both factions' main route): the zone's guide is
// guides/forever/50-60/mount-hyjal.guide, for both factions, between the Western Plaguelands guide (Alliance) or the
// Eastern Plaguelands guide (Horde) and each faction's Silithus guide, at about 57 by the level model; no route choice
// offers it any more, and a saved tab of the experimental guide opens it. The Horde's Silithus guide flies back from
// Everlook to Marshal's Refuge first.
test('Mount Hyjal: in both routes before the Silithus guides, no route choice for it', () => {
	const G = path.join(__dirname, '..', 'guides', 'forever');
	const head = (rel) => fs.readFileSync(path.join(G, rel), 'utf8').split('\n# ')[0];
	const nexts = (rel) => head(rel).split('\n').filter((l) => l.startsWith('next ')).map((l) => l.slice(5).trim());
	assert.deepEqual(nexts('alliance/50-60/04-western-plaguelands.guide'), ['forever/50-60/mount-hyjal']);
	assert.deepEqual(nexts('horde/50-60/05-eastern-plaguelands.guide'), ['forever/50-60/mount-hyjal']);
	assert.deepEqual(nexts('50-60/mount-hyjal.guide').sort(), ['forever/alliance/50-60/06-silithus', 'forever/horde/50-60/06-silithus']);
	const hy = head('50-60/mount-hyjal.guide');
	assert.ok(!/^faction /m.test(hy), 'one guide for both factions');
	assert.match(hy, /^levels \d+-\d+ Alliance$/m);
	assert.match(hy, /^levels \d+-\d+ Horde$/m);
	assert.ok(!/^(pitch|pro|con) /m.test(hy), 'no route-choice card copy: it is the route');
	assert.ok(!/experimental|alpha/i.test(hy.split('\n').find((l) => l.startsWith('keywords '))), 'not tagged experimental');
	assert.ok(!fs.existsSync(path.join(__dirname, '..', 'experimental', 'guides', 'hyjal-1.guide')), 'gone from Polestar Experimental');
	const retired = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'guides', 'retired.json'), 'utf8'));
	assert.ok(retired.includes('polestar-experimental/hyjal-1'), 'a saved tab opens its successor');
	const six = fs.readFileSync(path.join(G, 'horde/50-60/06-silithus.guide'), 'utf8').split(/\n(?=step\b)/);
	const back = six.findIndex((s) => s.startsWith('step Back from Mount Hyjal\n'));
	// (2026-11-20: the Gadgetzan errands, Linken at Marshal's Refuge and Layo moved from the end of 50-60/05 to the start of
	// 50-60/06, so the flight back goes from Everlook to Gadgetzan, right before Gaeriyan.)
	assert.ok(back > 0 && six[back].includes('\n  when zone "Winterspring"\n') && six[back].includes('fly "Gadgetzan"'), 'the Horde flies back from Everlook');
	assert.ok(six[back + 1].startsWith('step Gaeriyan\n'), 'right before the Gadgetzan stop');
});


// #2575 (rockzors, 0.4.0, Alliance Riverglades): What We Lost's only objective is the five graves (Loose Soil), so the
// arrow went to them before the player had the Farmers' Mementos the Twilight Raiders drop; each grave takes one.
// The graves' goal says so on its line.
test('#2575: Riverglades (Alliance): the Loose Soil goal says to loot the Farmers\' Mementos from the Twilight Raiders first', { skip }, () => {
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	const { goal } = list[at(list, 'the Loose Soil goal', (g) => g.t === 'interact' && g.quest === 94829)];
	assert.match(goal.note || '', /Farmers' Mementos|\{item:266148\}/, goal.note);
	assert.match(goal.note || '', /Twilight Raiders|\{npc:256952\}/, goal.note);
});


// #2712 (stabaho, 0.4.0.1, Horde Riverglades): Stick 'Em's spears go on the Freshwater Crocolisks in the river; the
// goal pointed at 51.9,57.1 on the farmland south of it, where no recorded player impaled one. It points at the
// river now (recordings: 10 people at 51.75,51.97).
test('#2712: Riverglades (Horde): Stick \'Em points at the crocolisks in the river', { skip }, () => {
	const list = goals('forever/horde/40-50/01b-riverglades.guide');
	const { goal } = list[at(list, 'use 271639', (g) => g.t === 'use' && g.quest === 95955)];
	assert.equal(goal.map, 2548);
	assert.ok(Math.hypot(goal.x - 51.75, goal.y - 51.97) < 0.5, `on the river: ${goal.x},${goal.y}`);
});


// Route review 0.4.3 (Horde Riverglades, Fitz's call): Chogg'Zac, a level-41 elite, was a solo target on the main line
// (optional collects). Twilight No More! is now a group choice (`when group 95427`, its accept, both heads); the
// ogre story after it (Land of Giants, Bolder'ok, Da'grosh) runs only for whoever took it, and the solo player leaves
// by the Rog'mar flight to Kargath instead of walking out through Da'grosh's valley.
test('Riverglades (Horde): Chogg\'Zac is a group choice, and the solo route leaves by Rog\'mar', { skip }, () => {
	const steps = compiled('forever/horde/40-50/01b-riverglades.guide').steps;
	const grouped = (st, q) => (st.when || []).some((p) => p.k === 'group' && !p.neg && [].concat(p.q).includes(q));
	const work = steps.filter((st) => st.goals.some((g) => (g.t === 'accept' && g.quest === 95427) || (g.t === 'collect' && g.quest === 95427)));
	assert.ok(work.length >= 1, 'the accept and the heads');
	for (const st of work) assert.ok(grouped(st, 95427), `"${st.title}" asks for the group answer`);
	assert.match(work.map((st) => st.note || '').join(' '), /is an elite \(level 41\): grouping up is advised/, 'the house\'s elite tip');
	for (const q of [95420, 95424, 94744, 94745]) {
		for (const st of steps.filter((s) => s.goals.some((g) => g.quest === q && g.t !== 'accept'))) {
			assert.ok((st.when || []).length, `"${st.title}" (${q}) waits on the chain`);
		}
	}
	const flights = steps.filter((st) => st.goals.some((g) => g.t === 'fly' && /Kargath/.test(g.location || g.text || '')));
	assert.ok(flights.some((st) => (st.when || []).some((p) => p.k === 'turnedin' && p.neg && [].concat(p.q).includes(94744))), 'a flight to Kargath for whoever has no Da\'grosh work');
});


test('Riverglades (Horde): Bolder\'ok return quests and both final fights are conditional', { skip }, () => {
	const steps = compiled('forever/horde/40-50/01b-riverglades.guide').steps;
	const find = (t, q) => steps.find((s) => s.goals.some((g) => g.t === t && g.quest === q));
	assert.ok(whenQuestOf(find('accept', 94733), ['turnedin'], 94964));
	for (const q of [94734, 95183]) assert.ok(whenQuestOf(find('turnin', q), ['onquest'], q));
	for (const [q, pre] of [[94965, 94737], [95063, 94965]]) {
		const step = find('accept', q);
		assert.ok(whenQuestOf(step, ['group'], q) && whenQuestOf(step, ['turnedin'], pre));
	}
});


// #2825 (Thyndare, 0.4.0.1, Horde Riverglades): Jom-jom's spawn data holds his escort's walk, and the accept led to
// the walk's point nearest the player, not to the cave where he waits (22 of 22 recorded accepts at 73.3-74.0,
// 24.6-24.9). The sweep of escort givers found Melizza Brimbuzzle (Desolace) and Tooga (Tanaris) sent to their
// escorts' ends the same way. Since #3712 Tooga's accept searches the places he waits along the valley's west edge,
// 30.2,70.7 among them, none along his escort.
test('#2825: escort givers are looked for where they wait, not along their escort', { skip }, () => {
	const cases = [
		[H40('01b-riverglades'), 94556, 73.4, 24.7],
		['forever/alliance/30-40/06b-desolace.guide', 6132, 33.9, 53.5],
		['forever/horde/30-40/04-dustwallow-marsh.guide', 6132, 33.9, 53.5],
	];
	for (const [guide, quest, x, y] of cases) {
		const list = goals(guide);
		const { goal } = list[at(list, `accept ${quest}`, is('accept', quest))];
		assert.deepEqual([goal.x, goal.y], [x, y], `${guide}: accept ${quest}`);
	}
	for (const guide of ['forever/alliance/40-50/04-tanaris.guide', H40('04-tanaris')]) {
		const list = goals(guide);
		const { goal } = list[at(list, 'accept 1560', is('accept', 1560))];
		const spots = (goal.spots || []).map(({ x, y }) => [x, y]);
		assert.ok(spots.some(([x, y]) => Math.abs(x - 30.2) < 0.1 && Math.abs(y - 70.7) < 0.1), `${guide}: accept 1560 searches 30.2,70.7: ${JSON.stringify(spots)}`);
		assert.ok(spots.every(([x]) => x < 32), `${guide}: accept 1560 only at the valley's west edge: ${JSON.stringify(spots)}`);
	}
});


// #3266 (Riverglades, 0.4.1.1): the Twilight camps' tip said to free the captive Rog'mar Scouts but not that each cage
// opens only with a Twilight Key, which the Twilight Champions drop.
test('forever/horde/40-50/01b-riverglades.guide: the Rog\'mar Scouts step names the Twilight Key (#3266)', { skip }, () => {
	const list = goals('forever/horde/40-50/01b-riverglades.guide');
	const { step } = list[at(list, 'complete 94748', is('complete', 94748))];
	assert.match(step.note || '', /Twilight Champions drop the Twilight Key/);
});


// #3078 (PeptoBismo, 0.4.1.1): Fuzzle offers Biting the Hand from his cage (47.2,51.2), not from the middle of Sunnyglade
// where the arrow and the tip sent players.
for (const guide of ['forever/alliance/40-50/01b-riverglades.guide', 'forever/horde/40-50/01b-riverglades.guide']) {
	test(`${guide}: Biting the Hand is taken at Fuzzle's cage (#3078)`, { skip }, () => {
		const list = goals(guide);
		const { goal } = list[at(list, 'accept 94961', is('accept', 94961))];
		assert.ok(goal.map === 2548 && Math.hypot(goal.x - 47.2, goal.y - 51.2) <= 0.5, `the accept is at the cage (${goal.x},${goal.y})`);
	});
}


// #4187 (LaboredGuineaPig, 0.4.3): the first part's hand-in and the escort's accept are at Fuzzle's cage too, where 82
// recorded people did both. Without a point the arrow's spots were his spawns' (47.1,50.6 between two of them, then
// the middle of Sunnyglade, 45.6,47.8), and the arrow left the cage for them.
for (const guide of ['forever/alliance/40-50/01b-riverglades.guide', 'forever/horde/40-50/01b-riverglades.guide']) {
	test(`${guide}: Biting the Hand is handed in and the escort taken at Fuzzle's cage (#4187)`, { skip }, () => {
		const list = goals(guide);
		for (const [label, t, q] of [['turnin 94961', 'turnin', 94961], ['accept 94963', 'accept', 94963]]) {
			const { goal } = list[at(list, label, is(t, q))];
			assert.ok(goal.map === 2548 && Math.hypot(goal.x - 47.2, goal.y - 51.2) <= 0.5, `${label} is at the cage (${goal.x},${goal.y})`);
			const arrow = (goal.spots || []).filter((s) => !s.alt);
			assert.ok(arrow.length && arrow.every((s) => Math.hypot(s.x - 47.2, s.y - 51.2) <= 0.2), `${label}: the arrow leads to the cage alone: ${JSON.stringify(goal.spots)}`);
		}
	});
}


// #2923 (Gripps), #3167 (Petsq), #2714 (Unholy): Powering the Pylons needs four Coalesced Mana Crystals from the Unstable
// Mana Rifts, gathered with the Mana Sieve, before each pylon repair; the guide only said so in its tips. A step for them
// comes before each repair, held only while the quest still needs that pylon (the repair uses the crystals up).
test('Shen\'dralas: a Coalesced Mana Crystal step comes before each pylon repair (#2923, #3167)', { skip }, () => {
	const list = goals('forever/40-50/shendralas.guide');
	for (const oi of [2, 3]) {
		const repair = list[at(list, `pylon ${oi - 1}`, (g) => g.t === 'use' && g.item === 271882 && g.quest === 96018 && g.oi === oi)];
		const mana = list.filter(({ goal, s }) => goal.t === 'collect' && goal.item === 255667 && goal.count === 4 && s < repair.s);
		assert.ok(mana.length >= oi - 1, `four crystals before pylon ${oi - 1}`);
		const last = mana[mana.length - 1];
		assert.ok(whenQuestOf(last.step, ['onquest'], 96018), 'only while the quest is in the log');
	}
});


// The tip-only actions of the same sweep (use or click lines the steps left to their tips), worst first by players'
// recordings: each action's row sits right before the objective line it works, in the same step.
for (const [guide, item, quest, oi, verb] of [
	['forever/horde/04-the-barrens.guide', 5059, 868, 1, 'use'], // Egg Hunt: the Digging Claw on the mounds (47 of 122 abandoned)
	['forever/alliance/50-60/02-felwood.guide', 11914, 4512, 1, 'use'], // A Little Slime Goes a Long Way: the jars on the oozes' remains
	['forever/alliance/50-60/02-felwood.guide', 11948, 4512, 2, 'use'],
	['forever/horde/40-50/06-azshara.guide', 9530, 3062, 1, 'use'], // Dark Heart: the Horn of Hatetalon calls Edana
	['forever/alliance/50-60/04-western-plaguelands.guide', 15042, 5903, 1, 'use'], // A Plague Upon Thee: the termite jar
	['forever/horde/50-60/05-eastern-plaguelands.guide', 15042, 5901, 1, 'use'],
	['forever/alliance/50-60/01-burning-steppes.guide', 10445, 3449, 1, 'use'], // Arcane Runes: the Drawing Kit at each rune
	['forever/alliance/50-60/01-burning-steppes.guide', 10445, 3449, 4, 'use'],
	['forever/alliance/nightelf/02-darkshore.guide', 7586, 2118, 1, 'use'], // Plagued Lands: Tharnariun's Hope
	['forever/alliance/03-darkshore-return.guide', 5251, 944, 1, 'use'], // The Master's Glaive: the Phial of Scrying
	['forever/alliance/06-ashenvale.guide', 5456, 1016, 1, 'use'], // Elemental Bracers: the Divining Scroll
	['forever/alliance/02-westfall.guide', 254545, 92742, 2, 'use'], // Testing the Wells: the sample kit at each well
	['forever/horde/02-the-barrens.guide', 5165, 905, 1, 'use'], // The Angry Scytheclaws: a feather at each nest
	['forever/horde/02-the-barrens.guide', 5068, 877, 1, 'use'], // The Stagnant Oasis: the seeds at the fissure
	['forever/horde/tauren/01-mulgore.guide', 4702, 746, 1, 'use'], // Dwarven Digging: each pick at the forge
	['forever/horde/04-the-barrens.guide', 16208, 6381, 1, 'use'], // New Life: the seeds in the mounds
	['forever/alliance/03-darkshore.guide', 5338, 957, 1, 'use'], // Bashal'Aran: the seal at the flame
	['forever/horde/07-ashenvale.guide', 273015, 96241, 1, 'use'], // Talkin' bout Toxins, Mon: the extractor on the corpses
	['forever/reputation/orgrimmar.guide', 10327, 881, 1, 'use'], // Echeyakee: the horn at his lair
	// The sweep's second batch.
	['forever/horde/50-60/02-felwood.guide', 246683, 91568, 1, 'use'], // Long Walks on the Beach: the Treasure Trowel on the sands
	['forever/horde/50-60/07-felwood.guide', 12928, 5163, 1, 'use'], // Are We There, Yeti?: the yeti beside Legacki
	['forever/horde/undead/01-tirisfal-glades.guide', 16333, 6395, 1, 'use'], // Marla's Last Wish: the remains at the grave
	['forever/horde/07-ashenvale.guide', 12942, 5151, 1, 'use'], // Hypercapacitor Gizmo: the panther cage key
	['forever/alliance/50-60/03-winterspring.guide', 12891, 5245, 1, 'use'], // Troubled Spirits of Kel'Theril: Jaron's Pick at each fragment
	['forever/horde/30-40/04-dustwallow-marsh.guide', 14547, 5581, 1, 'use'], // Portals of the Legion: the Hand of Iruxos
	['forever/horde/50-60/06-silithus.guide', 11570, 4292, 1, 'use'], // The Bait for Lar'korwi: the pheromone mixture on the meat
	['forever/horde/04-the-barrens.guide', 5638, 1086, 1, 'use'], // The Flying Machine Airport: the Toxic Fogger
	['forever/horde/50-60/01-un-goro-crater.guide', 12807, 5096, 1, 'use'], // Scarlet Diversions: the banner by the tent
	['forever/alliance/03-darkshore.guide', 15844, 6122, 1, 'use'], // The Principal Source: the sampler at the falls
	['forever/alliance/50-60/03-winterspring.guide', 12906, 5165, 4, 'use'], // Dousing the Flames of Protection: the water at each brazier
	['forever/alliance/40-50/06-searing-gorge.guide', 10515, 3463, 1, 'use'], // Set Them Ablaze!: the torch at each brazier
	['forever/horde/undead/01-tirisfal-glades.guide', 286176, 99134, 1, 'use'], // Discipline: the Executor's Motivator
	['forever/horde/orc/01-durotar.guide', 16114, 5441, 1, 'use'], // Lazy Peons: the Foreman's Blackjack
	['forever/alliance/dwarf/01-dun-morogh.guide', 17117, 6661, 1, 'use'], // Deeprun Rat Roundup: the flute
	['forever/reputation/stormwind.guide', 12815, 5097, 1, 'use'], // All Along the Watchtowers: the Beacon Torch at each tower
	['forever/class/warlock/orb-of-orahil.guide', 12647, 4962, 1, 'use'], // Shard of a Felhound: the Felhas Ruby
	// The third batch.
	['forever/class/druid/dungeon-set-2.guide', 21946, 8924, 1, 'use'], // Hunting for Ectoplasm: the distiller among the ghosts
	['forever/class/warrior/dungeon-set-2.guide', 21946, 8924, 3, 'use'],
	['forever/alliance/02-westfall.guide', 6928, 1689, 1, 'use'], // The Binding: the Bloodstone Choker at the circle
	['forever/alliance/30-40/05-arathi-highlands.guide', 6913, 1739, 1, 'use'], // The Binding: the Heartswood Core
	['forever/class/warlock/incubus-horde.guide', 190187, 65604, 1, 'use'], // The Binding: the Withered Scarf
	['forever/horde/50-60/06-silithus.guide', 11804, 4491, 1, 'use'], // A Little Help From My Friends: Spraggle's Canteen
	['forever/50-60/mount-hyjal.guide', 271879, 96003, 1, 'use'], // Drawing Down the Malevolent: the Eye of Endless Influence
	// The fourth batch: objectives players' recordings show ticking on an item's use.
	['forever/alliance/40-50/01b-riverglades.guide', 266148, 94829, 1, 'use'], // What We Lost: the mementos in the soil
	['forever/horde/06-hillsbrad-foothills.guide', 7768, 1536, 1, 'use'], // Call of Water: the red waterskin
	['forever/alliance/human/01-elwynn-forest.guide', 7207, 1861, 1, 'use'], // Mirror Lake: Jennea's flask
	['forever/horde/04-the-barrens.guide', 5021, 849, 1, 'use'], // Revenge of Gann: the explosive stick
	['forever/reputation/centaur-clans.guide', 258661, 93062, 1, 'use'], // Bone Burying
	// The fifth batch.
	['forever/horde/50-60/01-un-goro-crater.guide', 11107, 3845, 1, 'use'], // It's a Secret to Everybody: A Small Pack opened (#4528)
	['forever/alliance/40-50/07-un-goro-crater.guide', 11107, 3845, 1, 'use'],
	['forever/40-50/shendralas.guide', 286648, 99258, 1, 'use'], // Mana Mania: the crystal heart into a rift
	['forever/50-60/mount-hyjal.guide', 267079, 92169, 2, 'use'], // Paying Back the Pact: Tiala's staff
	['forever/alliance/06-wetlands.guide', 279996, 98216, 1, 'use'], // the Goaz Stone by a Warder
	['forever/alliance/40-50/01b-riverglades.guide', 268647, 95267, 1, 'use'], // The Monster Surfaces: the bait
	['forever/horde/40-50/01b-riverglades.guide', 268647, 95267, 1, 'use'],
	['forever/alliance/dwarf/01-dun-morogh.guide', 15911, 6064, 1, 'use'], // Taming the Beast: each rod on its beast
	['forever/alliance/human/01-elwynn-forest.guide', 266158, 94792, 1, 'use'],
	['forever/alliance/nightelf/01-teldrassil.guide', 15921, 6063, 1, 'use'],
	['forever/class/hunter/taming-the-beast-horde.guide', 15917, 6062, 1, 'use'],
	['forever/class/rogue/plundering-the-plunderers.guide', 7970, 2381, 1, 'use'], // the E.C.A.C. on Polly
	['forever/class/shaman/darkreaver.guide', 18746, 8258, 1, 'use'], // the Divination Scryer
	['forever/horde/30-40/02-thousand-needles.guide', 6436, 1435, 1, 'use'], // the Burning Gem on a cultist
	['forever/horde/40-50/05-the-hinterlands.guide', 19036, 7843, 1, 'use'], // the message by Aerie Peak's well
	['forever/horde/50-60/02-felwood.guide', 249390, 91500, 1, 'use'], // An Explosive Gambit: the seals at a crystal
	['forever/reputation/centaur-clans.guide', 254870, 92873, 1, 'use'], // Proof of Concept: the necromancy staff
	['forever/reputation/timbermaw-hold.guide', 21144, 8481, 1, 'use'], // The Root of All Evil: the torch
]) {
	test(`${guide}: ${verb} ${item} right before the line of quest ${quest}.${oi} (tip-only actions sweep)`, { skip }, () => {
		const list = goals(guide);
		const row = at(list, `${verb} ${item} quest ${quest}.${oi}`, (g) => g.t === verb && (g.item === item || g.object === item) && g.quest === quest && g.oi === oi);
		const next = list[row + 1];
		assert.ok(next && next.goal.quest === quest && next.goal.t !== verb && next.s === list[row].s, `the objective's own line follows it in the step: ${next && next.goal.t}`);
	});
}


// #3172 (Yunra, 0.4.1.1): Admiral Lamora walks the middle ship's top deck and her loot chest is below deck (players'
// recordings: 40 of 40 Lamora's Loot ticks indoors); both sides' steps said the chest stands beside her.
for (const guide of ['forever/alliance/40-50/01b-riverglades.guide', 'forever/horde/40-50/01b-riverglades.guide']) {
	test(`${guide}: Lamora's loot chest is below deck (#3172)`, { skip }, () => {
		const list = goals(guide);
		const { step } = list[at(list, 'Lamora\'s Loot', (g) => g.quest === 95124 && g.oi === 2)];
		assert.match(step.note || '', /below deck/);
		assert.doesNotMatch(step.note || '', /chest beside her/);
	});
}


// #2900 (Gindry, 0.4.1.1): Apprentice Claire stands in a cave below Sunnyglade's eastern edge (npc-floors: z -45.8, about
// 78 yd under the town); her steps said only "at its eastern edge". Both name the cave and its entrance.
test('forever/alliance/40-50/01b-riverglades.guide: Apprentice Claire\'s steps name the cave entrance (#2900)', { skip }, () => {
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	for (const t of ['accept', 'turnin']) {
		const { step } = list[at(list, `${t} 95642`, is(t, 95642))];
		assert.match(step.note || '', /cave.*50\.0,46\.0/, `${t} 95642: ${step.title}`);
	}
});


// #3411 (Tendertail), #3388 (Yeq): Jom-jom waits at the back of a cave (73.4,24.7: 22 accepts by 19 people, indoors);
// the step's tip said only that he waits by the ogres' camp. It names the cave.
test('forever/horde/40-50/01b-riverglades.guide: Jom-jom\'s step says he is at the back of the cave (#3411)', { skip }, () => {
	const list = goals('forever/horde/40-50/01b-riverglades.guide');
	const take = list[at(list, 'accept 94556', is('accept', 94556))];
	assert.deepEqual([take.goal.x, take.goal.y], [73.4, 24.7]);
	assert.match(take.step.note || '', /back of the cave/);
});


// #3302 (Maerion's Misery, 0.4.1.1): Maerion's Misery (97009) was taken only after the Dae'gun sweep, so its twelve
// Felhound Spikes, from the same Defiling Hounds as Elaena's essence (92960), cost a second round of hound kills. It is
// taken at Maerion before the sweep, the sweep carries the spikes as an optional line, and the later Maerion step is the
// hand-in, shown only while the quest is in the log (ESp3cter's fix, #3257).
test('forever/50-60/mount-hyjal.guide: Maerion\'s Misery is taken before the Dae\'gun sweep and its spikes come with the essence (#3302)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const accept = at(list, 'accept 97009', is('accept', 97009));
	const essence = at(list, 'the essence line of 92960', (g) => g.t === 'collect' && g.quest === 92960);
	assert.ok(accept < essence, 'Maerion\'s Misery is taken before the Dae\'gun sweep');
	const sweep = list.filter(({ s }) => s === list[essence].s);
	const spikes = sweep.find(({ goal }) => goal.t === 'collect' && goal.quest === 97009);
	assert.ok(spikes && spikes.goal.optional, 'the sweep lists the Felhound Spikes as an optional line');
	const hand = list[at(list, 'turnin 97009', is('turnin', 97009))];
	assert.ok(hand.s > list[essence].s, 'handed in after the sweep');
	assert.ok(holdsQuest(hand.step, 97009), 'the hand-in step shows only while 97009 is in the log');
});


// #3400 (Stö, 0.4.2): the Ruined Ballista's seed (Violence Into Verdure 93747.1) pointed to 70.4,70.7 at the shrub
// field's north-eastern edge, where nothing can be planted. Players' recordings put the ballista's credit at
// 66.27,79.2 (16 of 17 voters), a little north of the flying machine, so all three wrecks are planted in one step.
test('forever/50-60/mount-hyjal.guide: the Ruined Ballista\'s seed is planted with the other two wrecks, at 66.3,79.2 (#3400)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const seeds = [1, 2, 3].map((oi) => list[at(list, `the seed of 93747.${oi}`, (g) => g.t === 'use' && g.item === 269944 && g.quest === 93747 && g.oi === oi)]);
	assert.deepEqual(seeds.map(({ goal }) => [goal.map, goal.x, goal.y]), [[2482, 66.3, 79.2], [2482, 62.9, 82.9], [2482, 66.1, 83.5]]);
	assert.equal(new Set(seeds.map(({ s }) => s)).size, 1, 'the three wrecks in one step');
	const field = list[at(list, 'the shrub field\'s Tainted Shrubbery', (g) => g.t === 'kill' && g.quest === 92594)];
	assert.ok(field.s > seeds[0].s, 'the wrecks before the shrub field');
	assert.ok(!list.some(({ goal, s }) => s === field.s && goal.quest === 93747), 'no seed left in the shrub field');
});


// #3512 #3492 #3489 #3486 #3481 (Stö, 0.4.2, Mount Hyjal): "talked with Whisperfur / Brie / Solstice / the Peasant /
// Elder Pinespeaker but the guide didn't mark it". A `talk` with no quest ticks only on something the player does in
// the NPC's window (a gossip choice, an accept, a hand-in: #741), but players' recordings show these lines tick with
// no such act: Shalla'kal's kittens (Kits and Cats 93615, 17 people) on sight, the elders (Meet the Elders 91697, 18
// people), the Peasant (More Work? 90750, 8 people) and Ortak's wounded (A Rest Without Pain 96622, 7 people) as
// their window opens. Each talk now reads its quest's line.
test('forever/50-60/mount-hyjal.guide: the kittens, elders, Peasant and wounded are ticked by their quest lines (#3512 #3492 #3489 #3486 #3481)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	for (const [npc, quest, oi] of [[256650, 91697, 1], [256627, 91697, 2], [255685, 93615, 1], [255771, 93615, 2], [255773, 93615, 3], [251320, 90750], [265895, 96622], [265862, 96622]]) {
		const { goal } = list[at(list, `talk ${npc}`, (g) => g.t === 'talk' && g.npc === npc)];
		assert.equal(goal.quest, quest, `talk ${npc} reads quest ${quest}`);
		if (oi) assert.equal(goal.oi, oi, `talk ${npc} reads line ${quest}.${oi}`);
	}
});


// #3436 (Stö, 0.4.2, Mount Hyjal): flying back from Everlook with Nami's crate, "Complete Crate Expectations" had no
// place, so there was no arrow. Its one line, "Shipment delivered to Mount Hyjal before it expires", ticks as
// Kaylaena's window opens (players' recordings: 18 people; every tick recorded beside an NPC came at her window), so the
// delivery is a talk to her: the arrow leads to Kaylaena, the hand-in's NPC, and no work goal sits among Ghansurok's patrol.
test('forever/50-60/mount-hyjal.guide: Crate Expectations leads to Kaylaena\'s workshop (#3436)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	assert.ok(!list.some(({ goal }) => goal.t === 'complete' && goal.quest === 92009), 'no complete goal for 92009');
	const talk = list[at(list, 'talk 249235 for 92009', (g) => g.t === 'talk' && g.npc === 249235 && g.quest === 92009)];
	const hand = list[at(list, 'turnin 92009', is('turnin', 92009))];
	assert.equal(talk.s, hand.s, 'the delivery and the hand-in in one step');
	assert.ok(talk.goal.x && talk.goal.y, 'the delivery has a place');
});


// #3394 (0.4.2, Riverglades): the Cubic Draconia for Proof of Profit lies at the back of the Cinderscale hollow;
// without a height the walk to 30,73.3 ended on the hill above it. The hollow's three goal points have its floor
// (data/goal-heights.json, from players' recordings: done indoors, the grid's floor walkable from the camp).
test('#3394: Riverglades: the Cinderscale hollow\'s goals are on the hollow\'s floor, not the hill above', { skip }, () => {
	for (const faction of ['horde', 'alliance']) {
		const list = goals(`forever/${faction}/40-50/01b-riverglades.guide`);
		const draconia = list[at(list, 'collect 271611', (g) => g.t === 'collect' && g.item === 271611)];
		const hollow = list.filter(({ s }) => s === draconia.s);
		assert.ok(hollow.length >= 3, `${faction}: the step has the kills and the Draconia`);
		for (const { goal } of hollow) assert.ok(goal.z != null && goal.z > 180 && goal.z < 195, `${faction} ${goal.t} ${goal.x},${goal.y}: the hollow's floor (185-190), not the hill (275-310): ${goal.z}`);
	}
});


// #3960 (AreChen): the Wharfmaster's hand-in showed with the Rot-Covered Harpoon still at 0/1. Both Riverglades
// guides hold it until WANTED: Old Rot-Chum is complete.
test('Riverglades (#3960): Old Rot-Chum is only handed in once the bounty is complete', { skip }, () => {
	for (const side of ['alliance', 'horde']) {
		const handIns = compiled(`forever/${side}/40-50/01b-riverglades.guide`).steps.filter((step) => step.goals.some(is('turnin', 95120)));
		assert.ok(handIns.length, `${side}: the hand-in is still on the route`);
		for (const step of handIns) {
			for (const kind of ['onquest', 'complete']) {
				assert.ok((step.when || []).some((p) => p.k === kind && !p.neg && [].concat(p.q).includes(95120)),
					`${side}: the hand-in requires ${kind} 95120`);
			}
		}
	}
});


// #3036 (Joogz): the Monstrous Threshadon is called up from what floats in the water at 74.4,72.4; the step followed
// his other possible spots instead. Both factions' Riverglades guides lead there and say how: the bait's use is a row
// of its own at that spot, right before the head (tip-only actions sweep).
test('The Monster Surfaces: the head is taken where the Threshadon is called up (#3036)', { skip }, () => {
	for (const file of ['forever/alliance/40-50/01b-riverglades.guide', 'forever/horde/40-50/01b-riverglades.guide']) {
		const list = goals(file);
		const head = at(list, 'the head', (g) => g.t === 'collect' && g.quest === 95267);
		const { goal } = list[head];
		assert.deepEqual([goal.map, goal.x, goal.y], [2548, 74.4, 72.4], file);
		const bait = list[head - 1];
		assert.ok(bait && bait.goal.t === 'use' && bait.goal.item === 268647 && bait.s === list[head].s, `${file}: the Big Ball o' Bait is used right before the head`);
		assert.deepEqual([bait.goal.x, bait.goal.y], [74.4, 72.4], `${file}: at the head's spot`);
	}
});


// #3550 (imp): While you're here offered Loose Soil before the player had a Farmers' Memento, which each grave takes.
// The graves are a step of their own, shown with a Memento in the bags, after the cult step that gathers five. The
// Memento's own use (Burying) is its row, after the grave's.
test('forever/alliance/40-50/01b-riverglades.guide: the Loose Soil only with a Farmers\' Memento (#3550)', { skip }, () => {
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	const soil = list[at(list, 'Loose Soil', (g) => g.t === 'interact' && g.quest === 94829)].step;
	assert.ok((soil.when || []).some((p) => p.k === 'has' && !p.neg && Number(p.item) === 266148), 'when has 266148');
	assert.ok(soil.goals.every((g) => g.t === 'interact' || g.t === 'note' || (g.t === 'use' && g.item === 266148)), 'the step holds only the graves and the Mementos\' use');
	assert.ok(at(list, 'Mementos', (g) => g.t === 'collect' && g.item === 266148) < list.findIndex((e) => e.step === soil), 'the Mementos first');
});


// #3537 (Stö): Drawing Down the Malevolent was a group choice, but Elaena's eye makes both bosses non-elite and
// players killed both once drained: a normal step for everyone, with the "drain first" tip kept.
test('forever/50-60/mount-hyjal.guide: Drawing Down the Malevolent is a normal step with the drain-first tip (#3537)', { skip }, () => {
	const { steps } = compiled('forever/50-60/mount-hyjal.guide');
	const its = steps.filter((st) => st.goals.some((g) => g.quest === 96003));
	assert.ok(its.length >= 3);
	for (const st of its) assert.ok(!(st.when || []).some((p) => p.k === 'group'), `"${st.title}": no group choice`);
	const accept = its.find((st) => st.goals.some(is('accept', 96003)));
	assert.match([accept.note, accept.tip].flat().filter(Boolean).join(' '), /drain each one first/);
});


// #3531 (Stö): Blademaster's Bonfires had no objectives in our data, so the Dae'gun step only led past the two
// bonfires and moved on with them unlit. The bonfires are goals of the step now, by the quest's two objectives.
test('forever/50-60/mount-hyjal.guide: Blademaster\'s Bonfires are lit before the hand-in (#3531)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const south = at(list, 'South Bonfire', (g) => g.t === 'interact' && g.object === 656668);
	const east = at(list, 'Southeast Bonfire', (g) => g.t === 'interact' && g.object === 656669);
	const turnin = at(list, 'turnin 96959', is('turnin', 96959));
	assert.ok(south < turnin && east < turnin);
	assert.deepEqual([list[south].goal.quest, list[east].goal.quest], [96959, 96959]);
});


// #3894 (fekz, 0.4.2.2): "Fly to Everlook" in Moonglade had no arrow. Everlook and Moonglade have a flight master per
// faction, so a `fly` written for both factions got no taxi node and the arrow had nowhere to lead once the flight
// path was known. Each flight is written per faction now and carries its own side's node.
test('forever/50-60/mount-hyjal.guide: every flight carries its taxi node (#3894)', { skip }, () => {
	const flights = goals('forever/50-60/mount-hyjal.guide').filter(({ goal }) => goal.t === 'fly');
	assert.ok(flights.length >= 10);
	for (const { goal, step } of flights) assert.ok(goal.node > 0, `"${step.title}": fly ${goal.location} has a taxi node`);
});


// #4003 (as210558, 0.4.2.2): Fraxinus offers Fine Feathered Friend only once Celastrus the Bitter (a group choice) is
// handed in as well as Bark Bite (players' recordings: 19 of 19 took it after both). The accept had sat with Bark
// Bite's hand-in, before Thylaen's, and held a player who skipped Celastrus there. Its own step waits for Celastrus.
test('forever/50-60/mount-hyjal.guide: Fine Feathered Friend waits for Celastrus the Bitter (#4003)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const { step, s } = list[at(list, 'accept 95766', is('accept', 95766))];
	assert.ok((step.when || []).some((p) => p.k === 'turnedin' && !p.neg && [].concat(p.q).includes(91923)), '`when turnedin 91923`');
	assert.ok(list[at(list, 'turnin 91923', is('turnin', 91923))].s < s, 'after Thylaen takes Celastrus');
	assert.ok(list[at(list, 'turnin 91770', is('turnin', 91770))].s < s, 'after Bark Bite');
});


// #4029 (Soggy, 0.4.2.2): the Deadwood camps lie in Malorne's Retreat, a sunken valley whose northern end runs under
// the cliffs; from Mourning's Rest the arrow led straight at it. Players' recordings (18 people) walk in from the
// valley's mouth in the south-east, west and then north. A step outside the Retreat leads in that way first.
test('forever/50-60/mount-hyjal.guide: the Deadwood camps are entered through the valley from the south (#4029)', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const kill = list[at(list, 'kill 252116', (g) => g.t === 'kill' && g.quest === 93826)];
	const way = compiled('forever/50-60/mount-hyjal.guide').steps[kill.s - 2];
	assert.ok((way.when || []).some((p) => p.k === 'subzone' && p.neg && p.name === "Malorne's Retreat"), 'only from outside the Retreat');
	const pins = way.goals.filter((g) => g.t === 'goto');
	assert.deepEqual(pins.map((g) => [g.x, g.y]), [[36.1, 75.4], [23.9, 66.5]], 'the valley mouth, then up the valley');
});


// #3822 (Ashwarden): Apprentice Claire stands in a cave below Sunnyglade (#2900); her map point is the town above her,
// and the way in (50.0,46.0) was only in the tips. Both her steps lead to the cave's entrance first.
test('#3822 Claire\'s cave: the arrow goes to the cave entrance before her accept and her hand-in', { skip }, () => {
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	for (const t of ['accept', 'turnin']) {
		const i = at(list, `${t} 95642`, is(t, 95642));
		const before = list[i - 1];
		assert.ok(before && before.goal.t === 'goto' && before.s === list[i].s, `${t}: a goto right before it, in its step`);
		assert.ok(Math.hypot(before.goal.x - 50, before.goal.y - 46) < 0.5, `${t}: at the entrance (${before.goal.x},${before.goal.y})`);
	}
});


// #3731 (gidi_): each charge is planted on board one of the three pirate ships, but every line read "Use Remote
// Explosive Charge". Each line names its ship, on both factions' Riverglades.
test('#3731 See Ya, Scallywags!: each charge line names its ship', { skip }, () => {
	for (const side of ['alliance', 'horde']) {
		const list = goals(`forever/${side}/40-50/01b-riverglades.guide`).filter(({ goal }) => goal.t === 'use' && goal.quest === 95165);
		assert.deepEqual(
			list.map(({ goal }) => [goal.oi, (goal.text || '').match(/on the (\w+) ship/)?.[1]]),
			[[3, 'southern'], [2, 'middle'], [1, 'northern']],
			`${side}: south to north, each ship named`,
		);
	}
});


test('#3858: Feralas & Tanaris (Horde) opened fresh starts in Feralas; carrying a Stranglethorn errand keeps Stranglethorn', { skip }, () => {
	const pack = buildSimPack(allGuides().filter((f) => f.startsWith('forever/horde/') || f === 'forever/40-50/shendralas.guide' || f === 'forever/50-60/mount-hyjal.guide'));
	try {
		const g = pack.guides.find((x) => x.id === 'forever/horde/40-50/02-feralas');
		const first = (before) => {
			const [out] = playGuide(pack, g, {
				race: 'Orc', faction: 'Horde', cls: 'WARRIOR', before: `w.moveTo(1444, 75.7, 44.3)\n${before}`,
				script: `stub.advance(11)
local E = Polestar.Engine
local i = E.GetStepIndex()
local maps = {}
for _, x in ipairs(E.GetGuide().steps[i].goals) do if x.map then maps[#maps + 1] = x.map end end
emit({ i = i, maps = maps })`,
			});
			return out;
		};
		const fresh = first('');
		assert.ok([].concat(fresh.maps).includes(1444), `a fresh open starts in Feralas: ${JSON.stringify(fresh)}`);
		const carrying = first('w.onQuest(609, {})');
		assert.ok([].concat(carrying.maps).includes(1434), `carrying Stranglethorn's Voodoo Dues keeps Stranglethorn: ${JSON.stringify(carrying)}`);
	} finally {
		pack.dispose();
	}
});


// #3927 (Sekyno): Mount Hyjal's walk to the ancients' outpost told players to kill the Tainted Shrubbery they passed
// for Kaylaena, before Hyacinth's Leaves to Ligatures (91755) was in the log. The shrubs drop the Verdant Leaves only
// with that quest (200 of 228 leaf ticks in players' recordings came with a shrub kill, none before the accept), so
// those kills were lost for the leaves. No step before the accept sends you at the shrubs; the shrub field after it
// does both quests.
test('#3927 Mount Hyjal: the Tainted Shrubbery are killed after Leaves to Ligatures is taken, not on the way to it', { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const accept = at(list, 'accept 91755', is('accept', 91755));
	const kill = at(list, 'kill 248395', (g) => g.t === 'kill' && g.npc === 248395);
	const leaves = at(list, 'collect 247892', (g) => g.t === 'collect' && g.item === 247892);
	assert.ok(kill > accept && leaves > accept, 'the shrub field comes after the accept');
	assert.equal(list[kill].s, list[leaves].s, 'the kills and the leaves in one step');
	for (const step of new Set(list.slice(0, accept + 1).map((e) => e.step))) {
		const tip = [step.note, step.tip].flat().filter(Boolean).join(' ');
		assert.doesNotMatch(tip, /\bkill[^.:;]*Tainted Shrubbery/i, `${step.title}: no shrub kills before the accept`);
	}
});


// #4439 (Meta, 0.4.3.1): the Veteran of the Third War (255009), who gives Anywhere But Here (92100), was not at the
// guide's one spot. Players' recordings open his window at 30 places across Mourning's Rest, from 19.9,59.6 to
// 25.1,51.5 (30 people); the step says so instead of "where the recording met him".
test("forever/50-60/mount-hyjal.guide: Meta's report: the step says where in Mourning's Rest the Veteran can be (#4439)", { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const { step } = list[at(list, 'accept 92100 (Anywhere But Here)', is('accept', 92100))];
	const tip = [step.tip, step.note].flat().filter(Boolean).join(' ');
	assert.doesNotMatch(tip, /where the recording met him/, tip);
	assert.match(tip, /\(20,60\).*25,51/, tip);
});


// #4540 (Meta, 0.4.3.1): Bethra'zel's marker stood outside his corner of Dae'gun, at the first of the data's spawn
// points (57.41,36.26). Players' recordings have 37 of his 38 kills (33 people) at 57.96-59.01, 31.94-33.24, median
// 58.58,32.30; the step's kill line carries that point.
test("forever/50-60/mount-hyjal.guide: Meta's report: Bethra'zel's marker is where players kill him (#4540)", { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	const { goal } = list[at(list, 'kill 263394 (Bethra\'zel the Feeble)', (g) => g.t === 'kill' && g.npc === 263394)];
	assert.equal(goal.map, 2482);
	assert.ok(Math.abs(goal.x - 58.6) < 0.5 && Math.abs(goal.y - 32.3) < 0.5, `Bethra'zel at ${goal.x},${goal.y}`);
});


// #4583 (king_iix, 0.4.3.1): Riverglades sent a player to Neza Bloodsnout to hand in WANTED: Scoutmaster Vargas (95882)
// at 0/1. The quest's only work, the elite's eye, is behind `when group 95882`; the hand-in step asked only for the
// quest in the log. A hand-in of a quest the guide works on only in group steps waits for the quest to be ready
// (`when complete`), unless the hand-in's step is a group step itself: the sweep found 14 more such hand-ins
// (Riverglades both sides, Azshara, Silithus, Burning Steppes, Mount Hyjal), all gated the same way.
test('a hand-in of a quest worked only in group steps waits for the quest to be ready, on every guide (#4583)', { skip }, () => {
	const WORK = new Set(['complete', 'kill', 'collect', 'use', 'interact', 'talk', 'explore', 'cast']);
	const has = (step, k, q) => (step.when || []).some((p) => p.k === k && !p.neg && [].concat(p.q).includes(q));
	const skipsUnready = (step, q) => [].concat(step.skipto || []).some((sk) => sk.when && sk.when.neg && sk.when.k === 'complete' && [].concat(sk.when.q).includes(q));
	const bare = [];
	for (const file of allGuides().filter((f) => !f.includes('/legacy/'))) {
		const list = goals(file);
		list.forEach(({ step, goal, s }, t) => {
			if (goal.t !== 'turnin' || goal.direct || goal.optional) return;
			const q = goal.quest;
			if (has(step, 'group', q) || has(step, 'complete', q) || skipsUnready(step, q)) return;
			const work = list.slice(0, t).filter((e) => WORK.has(e.goal.t) && e.goal.quest === q);
			if (work.length && work.every((e) => has(e.step, 'group', q))) bare.push(`${file} step ${s} "${step.title}": turnin ${q}`);
		});
	}
	assert.deepEqual(bare, []);
	const list = goals('forever/horde/40-50/01b-riverglades.guide');
	const neza = list[at(list, 'turnin 95882 (WANTED: Scoutmaster Vargas)', is('turnin', 95882))];
	assert.ok(has(neza.step, 'complete', 95882), 'Neza Bloodsnout: when complete 95882');
});


// #4952 (Shuurajou, Discord): at the Riverglades step "The lost horse" there was no Lost Horse (259254) to hand
// Wheeler's Fleeing Steeds (94618) to, and the step did not say it can be away; it came back later at the same spot.
// It has one spawn and gives the escort Rescue Roundup (94992), so it is gone while someone leads it home. The step's
// tip now says to wait for it.
test('Riverglades (#4952): the Lost Horse step says to wait when the horse is away', { skip }, () => {
	const list = goals('forever/alliance/40-50/01b-riverglades.guide');
	const hand = list[at(list, "turnin 94618 (Wheeler's Fleeing Steeds)", (g) => g.t === 'turnin' && g.quest === 94618)];
	const text = [hand.step.note, hand.step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /only one Lost Horse/, 'the tip says there is one horse');
	assert.match(text, /wait a few minutes/, 'and to wait for it');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.issue === 4952 && f.at?.quest === 94618 && f.at?.goal === 'turnin' && /wait a few minutes/.test(f.tip || '')), 'and its record');
});


// #4825 (Petsq, 0.4.3.1): Feathers in Flight's goal read "Collect Hyjal Owl Feather from Hyjal Owl Nest", and the
// player found the nests hard to spot and the feathers coming from the owls. Both give it: players' loot recordings
// (data/codex/recorded.json) have the nest (object 577746) at 100% and the Hyjal Owl (npc 249053) at about 41%, 15
// players each. The goal names one source only (an object and a creature are never named side by side), so the step's
// tip names the owls as droppers too, for both factions' quests (Alliance 95027, Horde 92609).
test("forever/50-60/mount-hyjal.guide: Petsq's report: the owl feathers step says the Hyjal Owls drop them too (#4825)", { skip }, () => {
	const list = goals('forever/50-60/mount-hyjal.guide');
	for (const quest of [95027, 92609]) {
		const { step } = list[at(list, `collect 253341 for ${quest}`, (g) => g.t === 'collect' && g.item === 253341 && g.quest === quest)];
		const text = [step.note, step.tip].flat().filter(Boolean).join(' ');
		assert.match(text, /Hyjal Owls[^.:]*\bdrop\b/, `${quest}: the step says the owls drop the feather: "${text}"`);
	}
});


describe('shared-zones: Mount Hyjal and Shen\'dralas', () => {
	test('forever/50-60/mount-hyjal.guide: Barkskin Breakout (91698) and Open Season (91696) run in Deadwood Den before Barkskin Burrow', { skip }, () => {
		const list = goals('forever/50-60/mount-hyjal.guide');
		const deadwood = at(list, 'kill 93826', (g) => g.t === 'kill' && g.quest === 93826);
		const a91698 = at(list, 'accept 91698', is('accept', 91698));
		const key = at(list, 'collect 272936', (g) => g.t === 'collect' && g.item === 272936 && g.quest === 91698);
		const t91698 = at(list, 'turnin 91698', is('turnin', 91698));
		const a91696 = at(list, 'accept 91696', is('accept', 91696));
		const c91696 = at(list, 'complete 91696', is('complete', 91696));
		const t91696 = at(list, 'turnin 91696', is('turnin', 91696));
		const t93826 = at(list, 'turnin 93826', is('turnin', 93826));
		assert.ok(deadwood < a91698 && a91698 < key && key < t91698 && t91698 < a91696 && a91696 < c91696 && c91696 < t91696);
		assert.equal(list[t91696].s, list[t93826].s, 'Open Season hands in at Barkskin Burrow with the other burrow turn-ins');
	});

	test('forever/50-60/mount-hyjal.guide: Blind Vengeance (97010) follows Maerion\'s Misery and detonates at the Horde Mage Tower', { skip }, () => {
		const list = goals('forever/50-60/mount-hyjal.guide');
		const t97009 = at(list, 'turnin 97009', is('turnin', 97009));
		const a97010 = at(list, 'accept 97010', is('accept', 97010));
		const u97010 = at(list, 'use 276145 for 97010', (g) => g.t === 'use' && g.item === 276145 && g.quest === 97010);
		const t97010 = at(list, 'turnin 97010', is('turnin', 97010));
		assert.ok(t97009 < a97010 && a97010 < u97010 && u97010 < t97010);
		assert.ok(Math.abs(list[u97010].goal.x - 53.5) < 0.3 && Math.abs(list[u97010].goal.y - 33.4) < 0.3, 'detonates at the Horde Mage Tower');
	});

	test('forever/50-60/mount-hyjal.guide: Cleansing Winds (92017) runs solo and unlocks Arch Absolution (96302)', { skip }, () => {
		const list = goals('forever/50-60/mount-hyjal.guide');
		const a92017 = at(list, 'accept 92017', is('accept', 92017));
		const t92017 = at(list, 'turnin 92017', is('turnin', 92017));
		const a96302 = at(list, 'accept 96302', is('accept', 96302));
		const c96302 = at(list, 'complete 96302', is('complete', 96302));
		const t96302 = at(list, 'turnin 96302', is('turnin', 96302));
		assert.ok(a92017 < t92017 && t92017 < a96302 && a96302 < c96302 && c96302 < t96302);
		for (const idx of [a92017, t92017, a96302, c96302, t96302]) {
			assert.ok(!(list[idx].step.when || []).some((p) => p.k === 'group'), `step "${list[idx].step.title}" is solo, not group`);
		}
		assert.ok(Math.abs(list[c96302].goal.x - 70.7) < 0.3 && Math.abs(list[c96302].goal.y - 40.5) < 0.3, 'Arch Absolution at Archimonde\'s remains');
	});

	test('forever/50-60/mount-hyjal.guide: binds at Summit of Eternity and returns to Tiala Whitemane without a hearth goal', { skip }, () => {
		const list = goals('forever/50-60/mount-hyjal.guide');
		const bind = at(list, 'sethome Summit of Eternity', (g) => g.t === 'sethome' && g.location === 'Summit of Eternity');
		const tiala = at(list, 'turnin 90647', is('turnin', 90647));
		assert.ok(bind < tiala, 'binds at Summit of Eternity before returning to Tiala Whitemane');
		assert.ok(!list.some(({ goal }) => goal.t === 'hearth'), 'no hearth goal (0.3.3 rule: the arrow decides)');
	});

	test('forever/40-50/shendralas.guide: collects Partially Digested Collar (93568) from Prowlers before Liranne', { skip }, () => {
		const list = goals('forever/40-50/shendralas.guide');
		const t93016 = at(list, 'turnin 93016', is('turnin', 93016));
		const collar = at(list, 'collect 259461', (g) => g.t === 'collect' && g.item === 259461 && g.npc === 255207);
		const a93568 = at(list, 'accept 93568', is('accept', 93568));
		const t93568 = at(list, 'turnin 93568', is('turnin', 93568));
		assert.ok(t93016 < collar && collar < a93568 && a93568 < t93568, 'history lesson -> collect collar -> Liranne accept+turnin');
		assert.ok(!(list[a93568].step.when || []).some((p) => p.k === 'has' && p.item === 259461), 'Liranne is no longer passive-only');
	});
});
