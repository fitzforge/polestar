'use strict';
// The `way` goal and when predicate (pack format 13; docs/GUIDE_FORMAT.md, "Ways") in the real Engine: the guide
// asks its choice before anything else, the pick sends the route down that way's steps, it is kept per character
// and guide (a /reload keeps it), and switching at any skill moves the route to the other way's open steps at that
// skill with nothing done lost. Each guide is compiled from the fixture data and played against the stub world
// (tests/helpers/play-guide.js). The compiler side: tests/dsl-way.test.js; the window: tests/guide-kind-choice.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide, SAVED_ID } = require('./helpers/play-guide');

// A profession guide shaped as the generated Cooking guide: the choice first, then per rank each way's sections
// (they start again for each way, as a fork's do).
const band = (way, from, to) => [
	`section Cooking ${from}-${to}`,
	`step Get ${way} for ${to}`,
	`  when way ${way}`,
	`  task "${way} ${from}-${to}"`,
	`step Cook ${way} until ${to}`,
	`  when way ${way}`,
	`  skill Cooking ${to}`,
];
const GUIDE = [
	'kind profession',
	'step How do you get your ingredients?',
	'  way meat "Cook what you kill" item 769 either -- From the beasts on your route',
	'  way fish "Fish or buy them" either -- From the water or the Auction House',
	...band('meat', 1, 50),
	...band('fish', 1, 50),
	...band('meat', 50, 100),
	...band('fish', 50, 100),
	...band('meat', 100, 150),
	...band('fish', 100, 150),
];
// Steps (1-based): 1 the choice; meat 1-50: 2, 3; fish 1-50: 4, 5; meat 50-100: 6, 7; fish 50-100: 8, 9;
// meat 100-150: 10, 11; fish 100-150: 12, 13.
const COOKING = 'w.learnSkill(185, "Cooking", 1, 300)';
const skill = (n) => `w.skillUp(185, ${n}, 300)`;
// The quest log read, as in the game soon after login: from then on the route stores the \`when\` of what it passes.
const play = (script, before = COOKING, saved = '') => playGuide(GUIDE, `stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.5)\n${script}`, before, saved);

test('a fresh character is asked first: no way\'s steps apply, the arrow leads nowhere until a pick', () => {
	const [fresh, way] = play(`snap()
		emit({ waypoint = E.GetWaypoint() and true or false, state = E.GetStepView(1).goals[1].wayState or "none" })`);
	assert.equal(fresh.live, 1, 'the choice waits for a pick');
	assert.notEqual(fresh.steps[0].goals[0].status, 'done');
	for (const s of [2, 3, 4, 5, 6, 8]) assert.equal(fresh.steps[s - 1].applies, false, `step ${s} waits for the pick`);
	assert.deepEqual(way, { waypoint: false, state: 'none' });
});

test('picking a way sends the route down its steps; picked again, it is taken back and the guide asks again', () => {
	const [meat, back] = play(`E.ToggleGoal(1, 1)
		snap()
		E.ToggleGoal(1, 1)
		snap()`);
	assert.equal(meat.live, 2, 'meat: its first step');
	assert.equal(meat.steps[0].goals[0].status, 'done');
	assert.equal(meat.steps[0].goals[1].status, 'done', 'one of the set: the choice is answered');
	assert.equal(meat.steps[3].applies, false, 'the fish way is not this player\'s');
	assert.equal(back.live, 1, 'no pick: the choice again');
});

test('switching at several skills moves the route to the other way\'s open steps there, and nothing done is lost', () => {
	const [start, at70, toMeat, at120, toFish] = play(`E.ToggleGoal(1, 1)
		E.ToggleGoal(2, 1)
		${skill(50)}
		E.ToggleGoal(6, 1)
		${skill(70)}
		E.ToggleGoal(1, 2)
		snap()
		E.ToggleGoal(1, 2)
		snap()
		E.ToggleGoal(1, 1)
		snap()
		${skill(120)}
		snap()
		E.ToggleGoal(1, 2)
		snap()`);
	assert.equal(start.live, 8, 'fish at 70: its 50-100 steps (the fish way\'s 1-50 is past: Cooking 70)');
	assert.equal(start.steps[3].status, 'done', 'fish 1-50 is done by the skill');
	assert.equal(at70.live, 1, 'the fish row clicked again: taken back');
	assert.equal(toMeat.live, 7, 'back to meat: the 50-100 get the player ticked stays ticked, the cook is next');
	assert.equal(toMeat.steps[5].goals[0].status, 'done', 'the meat tick was kept while on the fish way');
	assert.equal(at120.live, 10, 'meat at 120: its 100-150 steps');
	assert.equal(toFish.live, 12, 'fish at 120: the fish way\'s 100-150 steps, never back to its 50-100');
	assert.equal(toFish.steps[7].applies, true, 'the fish 50-100 step applies (never stored as passed), done by the skill');
	assert.equal(toFish.steps[7].status, 'done');
});

test('a way passed on the other way is never stored: picking it later brings its open steps back', () => {
	const [snap] = play(`E.ToggleGoal(1, 2)
		E.ToggleGoal(4, 1)
		${skill(30)}
		E.ToggleGoal(1, 1)
		snap()`);
	assert.equal(snap.live, 2, 'meat from Cooking 30: its 1-50 get, passed while on fish, comes back');
});

test('the pick is kept per character and guide: what the session saves is what a /reload reads', () => {
	const [saved] = play(`E.ToggleGoal(1, 2)
		emit({ pick = PolestarCharDB.wayPicks and PolestarCharDB.wayPicks["${SAVED_ID}"] or "none" })`);
	assert.deepEqual(saved, { pick: 'fish' });
	const [reloaded] = play('snap()', `${COOKING}\n${skill(60)}`, `PolestarCharDB = { schema = 1, wayPicks = { ["${SAVED_ID}"] = "fish" } }`);
	assert.equal(reloaded.live, 8, 'the fish way at Cooking 60, without asking again');
	assert.equal(reloaded.steps[0].goals[1].status, 'done');
	assert.equal(reloaded.steps[5].applies, false);
});
