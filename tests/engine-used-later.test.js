'use strict';
// An untied `collect <item>` whose item is used on a later step (`use <item>`,
// #4356: Tender Strider Meat gathered at Thunderhorn Water Well and fed to Kyle
// on the Bloodhoof Village step after it) is done once that later `use` is done
// (or its quest handed in).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide, statuses } = require('./helpers/play-guide');

// Quest 7 (fixture): Kobold Camp Cleanup; item 2449 drops from NPC 6.
const CROSS_STEP = [
	'step Take it',
	'  accept 7',
	'step Gather the item',
	'  collect 2449',
	'step Use it in town',
	'  use 2449 quest 7.1 @48.9,41.6',
	'  turnin 7',
];

test('untied collect stays active while a later step still needs to use the item, and advances on loot', () => {
	const [before, looted] = playGuide(CROSS_STEP,
		`w.accept(7, { 1 })
		snap()
		w.addItem(2449, 1)
		snap()`);
	assert.equal(before.live, 2);
	assert.deepEqual(statuses(before, 2), ['active']);
	assert.equal(looted.live, 3);
	assert.deepEqual(statuses(looted, 2), ['done']);
});

test('untied collect completes when the later step use objective is already done (#4356)', () => {
	const [done] = playGuide(CROSS_STEP,
		`w.accept(7, { 1 })
		w.progress(7, 1, 1)
		snap()`);
	assert.equal(done.live, 3, 'skips the gather step and goes straight to the turn-in step');
	assert.deepEqual(statuses(done, 2), ['done']);
	assert.deepEqual(statuses(done, 3), ['done', 'active']);
});

test('untied collect completes when the later step use quest is already handed in (#4356)', () => {
	const [done] = playGuide(CROSS_STEP, 'snap()', 'w.completed[7] = true');
	assert.equal(done.live, 0, 'nothing left open');
	assert.deepEqual(statuses(done, 2), ['done']);
});

test('a non-applying later step with use does not close the collect', () => {
	const lines = [
		'step Take it',
		'  accept 7',
		'step Gather the item',
		'  collect 2449',
		'step Mage only use',
		'  only Mage',
		'  use 2449 quest 7.1 @48.9,41.6',
		'step End',
		'  task "Go on"',
	];
	const [out] = playGuide(lines, 'snap()', 'w.completed[7] = true');
	assert.equal(out.live, 2, 'Mage-only use step does not apply to a Warrior');
	assert.deepEqual(statuses(out, 2), ['active']);
});
