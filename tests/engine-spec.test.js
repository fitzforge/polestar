'use strict';
// The `spec` goal and when predicate (pack format 12; docs/GUIDE_FORMAT.md, "Specialisations") in the real
// Engine: the player's pick on the choice step forks the route, the pick can be taken back or changed until a
// specialisation is learned, and a character who knows one goes straight to its steps. Each guide is compiled
// from the fixture data and played against the stub world (tests/helpers/play-guide.js). The compiler side:
// tests/dsl-spec.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide } = require('./helpers/play-guide');

const GUIDE = [
	'step Choose your specialisation',
	'  when !knows 9788',
	'  when !knows 9787',
	'  spec 9788 npc 197 either',
	'  spec 9787 npc 197 either',
	'  task "Not now" either',
	'step The armorsmith quest',
	'  when spec 9788',
	'  task "Armorsmith work"',
	'step The weaponsmith quest',
	'  when spec 9787',
	'  task "Weaponsmith work"',
	'step Everyone',
	'  task "Go on"',
];

test('picking a specialisation forks the route: its steps apply, the other\'s do not', () => {
	const [open, picked] = playGuide(GUIDE, `snap()
		E.ToggleGoal(1, 1)
		snap()`);
	assert.equal(open.live, 1, 'the choice waits for a pick');
	assert.notEqual(open.steps[0].goals[0].status, 'done');
	assert.equal(picked.live, 2, 'Armorsmith picked: its quest is next');
	assert.equal(picked.steps[0].goals[0].status, 'done');
	assert.equal(picked.steps[0].goals[1].status, 'done', 'one of the set: the step is done');
	assert.equal(picked.steps[2].applies, false, 'the weaponsmith\'s step is not for an armorsmith');
});

test('a pick is changed or taken back until a specialisation is learned; then the learned one decides', () => {
	const [changed, back, learned] = playGuide(GUIDE, `E.ToggleGoal(1, 1)
		E.ToggleGoal(1, 2)
		snap()
		E.ToggleGoal(1, 2)
		emit({ step = E.GetStepView(1).goals[1].specState or "none", toggled = E.ToggleGoal(1, 2) and "yes" or "no" })
		stub.world.learnSpell(9788)
		stub.advance(0.5)
		emit({ armor = E.GetStepView(1).goals[1].specState or "none", weapon = E.GetStepView(1).goals[2].specState or "none", again = E.ToggleGoal(1, 2) and "yes" or "no" })`);
	assert.equal(changed.live, 3, 'Weaponsmith picked after Armorsmith: its quest is next');
	assert.equal(changed.steps[1].applies, false);
	assert.deepEqual(back, { step: 'none', toggled: 'yes' }, 'clicked again, the pick is taken back; clicked once more, picked');
	assert.deepEqual(learned, { armor: 'known', weapon: 'other', again: 'no' }, 'learned: the game decides, no pick changes it');
});

test('a character who already knows a specialisation never sees the choice and goes straight to its steps', () => {
	const [snap] = playGuide(GUIDE, 'snap()', 'w.learnSpell(9787)');
	assert.equal(snap.steps[0].applies, false);
	assert.equal(snap.steps[1].applies, false);
	assert.equal(snap.live, 3, 'the weaponsmith\'s step first');
});

test('"Not now" passes the choice with no pick: no specialisation\'s steps apply', () => {
	const [snap] = playGuide(GUIDE, `E.ToggleGoal(1, 3)
		snap()`);
	assert.equal(snap.live, 4);
	assert.equal(snap.steps[1].applies, false);
	assert.equal(snap.steps[2].applies, false);
});
