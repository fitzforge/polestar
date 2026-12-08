'use strict';
// A collect of an item an earlier step of the guide collects too (a "regathered" bag count: Shen'dralas'
// second four Coalesced Mana Crystals, after the western repair used up the first four, #5253). Its bag
// count is stored done only by the live route, never by a look ahead, and a pass while it was not the live
// step is stored only once the bags still hold enough a second later. Every other bag count latches as
// before. The cases are willsarg's three on #5253.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide } = require('./helpers/play-guide');

// Quest 7 stands for the western repair, 9400 for the eastern one; Linen Cloth (2589) for the crystals.
const PYLONS = [
	'step Take',
	'  accept 7',
	'  accept 9400',
	'step Gather west',
	'  collect 2589 x4',
	'step Repair west',
	'  complete 7',
	'step Gather east',
	'  when !complete 9400',
	'  collect 2589 x4',
	'step Repair east',
	'  complete 9400',
	'step Then',
	'  task "Go on"',
];
const TAKEN = 'w.accept(7, { 10 }); w.accept(9400, { 1 })';

test('#5253: looking ahead at the second gather with the first four in the bags does not store it', () => {
	const [before, after] = playGuide(PYLONS, `${TAKEN}
		w.addItem(2589, 4)
		snap()
		E.Goto(4); stub.advance(0.5)
		E.Goto(3); stub.advance(0.5)
		w.removeItem(2589)
		w.progress(7, 1, 10)
		stub.advance(1.5)
		snap()`);
	assert.equal(before.live, 3);
	assert.equal(after.live, 4, 'the repair used the four up: gather four more');
	assert.notEqual(after.steps[3].goals[0].status, 'done');
});

test('#5253: gathering the first four while looking at the second gather does not store it', () => {
	const [before, after] = playGuide(PYLONS, `${TAKEN}
		w.addItem(2589, 2)
		snap()
		E.Goto(4); stub.advance(0.5)
		w.addItem(2589, 2); stub.advance(0.5)
		E.Goto(3); stub.advance(0.5)
		w.removeItem(2589)
		w.progress(7, 1, 10)
		stub.advance(1.5)
		snap()`);
	assert.equal(before.live, 2);
	assert.equal(after.live, 4);
});

test('#5253: the repair credited before the bags lose the crystals does not pass the second gather', () => {
	const [before, after] = playGuide(PYLONS, `${TAKEN}
		w.addItem(2589, 4)
		snap()
		w.progress(7, 1, 10)
		stub.advance(0.1)
		w.removeItem(2589)
		stub.advance(1.5)
		snap()`);
	assert.equal(before.live, 3);
	assert.equal(after.live, 4);
});

test('#5253: eight gathered at once: the second gather passes, and stays passed once the eastern repair spends them', () => {
	const [passed, spent] = playGuide(PYLONS, `${TAKEN}
		w.addItem(2589, 8)
		stub.advance(0.5)
		w.progress(7, 1, 10)
		w.items[2589] = 4
		stub.fire("BAG_UPDATE", 0); stub.fire("BAG_UPDATE_DELAYED")
		stub.advance(1.5)
		snap()
		w.removeItem(2589)
		stub.advance(1.5)
		snap()`);
	assert.equal(passed.live, 5);
	assert.equal(spent.live, 5, 'the gather was stored once the bags still held four');
});

test('a bag count no earlier step gathers still latches from a look ahead, as before', () => {
	const [after] = playGuide([
		'step Take',
		'  accept 7',
		'step Fight',
		'  complete 7',
		'step Meat',
		'  collect 750 x2',
		'step Then',
		'  task "Go on"',
	], `w.accept(7, { 10 })
		w.addItem(750, 2)
		stub.advance(0.5)
		E.Goto(3); stub.advance(0.5)
		E.Goto(2); stub.advance(0.5)
		w.removeItem(750)
		w.progress(7, 1, 10)
		stub.advance(1.5)
		snap()`);
	assert.equal(after.live, 4);
	assert.equal(after.steps[2].goals[0].status, 'done');
});
