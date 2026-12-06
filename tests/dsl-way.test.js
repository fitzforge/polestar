'use strict';
// The compiler side of the `way` goal and when predicate (pack format 13; docs/GUIDE_FORMAT.md, "Ways"). The JS
// twin of forge-guide's tests/guide/dsl_way.rs; the engine side is tests/engine-way.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { guideText, compile, plain } = require('./helpers/dsl');
const { parseWhen } = require('../tools/lib/dsl/when');
const { emitGuides } = require('../tools/lib/dsl/emit');
const { formatFor, WAY_FORMAT, SPEC_FORMAT, FORMAT, NEEDS } = require('../tools/lib/pack/format');

const goalsOf = (r, s = 0) => plain(r.guides[0].steps)[s].goals;
const emit = (r) => emitGuides(r.guides.map((guide) => ({ guide, source: null })), false);
const CHOICE = ['step How do you get your ingredients?', '  way meat "Cook what you kill" item 769 either -- From the beasts on your route', '  way fish "Fish or buy them" either'];

test('`way`: one way of the guide\'s choice, its key, label, icon and line', () => {
	const r = compile(guideText([...CHOICE, 'step Meat', '  when way meat', '  task "Cook"']));
	assert.deepEqual(r.errors, [], r.text);
	const [meat, fish] = goalsOf(r);
	assert.deepEqual([meat.t, meat.way, meat.text, meat.item, meat.either, meat.note], ['way', 'meat', 'Cook what you kill', 769, true, 'From the beasts on your route']);
	assert.deepEqual([fish.way, fish.text, fish.item], ['fish', 'Fish or buy them', undefined]);
	assert.ok(emit(r).includes('{ t = "way", way = "fish", text = "Fish or buy them", either = true },\n'), emit(r));
	const bad = (lines) => compile(guideText(lines)).errors.join('\n');
	assert.match(bad(['step Pick', '  way']), /`way` needs a key and a label/);
	assert.match(bad(['step Pick', '  way Meat "Meat"']), /malformed way "Meat"/);
	assert.match(bad(['step Pick', '  way meat']), /`way meat` needs a label/);
	assert.match(bad(['step Pick', '  way meat "Meat" npc 197']), /`npc` does not apply to `way`/);
	assert.match(bad(['step Pick', '  way meat "Meat" either', '  way meat "Again" either']), /duplicate way "meat"/);
	assert.match(bad(['step Pick', '  way meat "Meat" either', '  way fish "Fish"']), /`way fish` is one of the step's ways: mark it `either`/);
	assert.match(bad(['step Pick', '  way meat "Meat" either', 'step Again', '  way fish "Fish" either']), /one choice of ways: put every `way` goal in one step/);
});

test('`when way` holds for the way the player picked; it names a way of the guide', () => {
	assert.deepEqual(parseWhen('!way fish').value, { k: 'way', neg: true, way: 'fish' });
	for (const bad of ['way', 'way Fish', 'way "fish"', 'way 2']) assert.ok(parseWhen(bad).error, bad);
	const r = compile(guideText([...CHOICE, 'step One', '  when way meat', '  accept 783', 'step Two', '  when !way meat', '  turnin 783']));
	assert.deepEqual(r.errors, [], r.text);
	assert.deepEqual(plain(r.guides[0].steps)[1].when, [{ k: 'way', way: 'meat' }]);
	assert.ok(emit(r).includes('\t\t\t\t\twhen = { { k = "way", way = "meat" } },\n'), emit(r));
	assert.match(compile(guideText([...CHOICE, 'step One', '  when way bread', '  accept 783'])).errors.join('\n'), /unknown way "bread"/);
	assert.match(compile(guideText(['step One', '  when way meat', '  accept 783'])).errors.join('\n'), /unknown way "meat"/);
});

test('a guide with a `way` goal or predicate is written in format 13, read by Polestar 0.4.5 and later; older formats stay', () => {
	assert.deepEqual([WAY_FORMAT, NEEDS[WAY_FORMAT]], [13, '0.4.5']);
	const way = { k: 'way', way: 'meat' };
	assert.equal(formatFor([{ steps: [{ goals: [{ t: 'accept', quest: 1 }] }] }]), FORMAT);
	assert.equal(formatFor([{ steps: [{ goals: [{ t: 'spec', spell: 9788 }] }] }]), SPEC_FORMAT, 'a guide without ways keeps its format');
	assert.equal(formatFor([{ steps: [{ goals: [{ t: 'way', way: 'meat' }] }] }]), 13);
	assert.equal(formatFor([{ steps: [{ when: [way], goals: [{ t: 'accept', quest: 1 }] }] }]), 13);
	assert.equal(formatFor([{ steps: [{ skipto: [{ to: 'end', when: way }], goals: [{ t: 'accept', quest: 1 }] }] }]), 13);
});
