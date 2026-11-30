'use strict';
// Gathering areas (`area <zone> "<name>" … [skill <rank>] [nodes "<kind>,…"] at <x,y> …`, docs/GUIDE_FORMAT.md
// "Gathering areas"): each line becomes a candidate of its step's skill or collect goal, with its outline packed,
// the rank it asks and the node kinds gathered there, the middle
// of its outline as its place. The JS twin of forge-addontest's dsl-areas.rs; the engine side is
// tests/engine-area-choice.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { guideText, compile, plain } = require('./helpers/dsl');

const goalsOf = (r, s = 0) => plain(r.guides[0].steps)[s].goals;
const LINE = '  area Elwynn Forest "Fargodeep Mine" near lvl 3 count 12 lap 300 gain 4.5 levels 2-5 items 2770,2835 only Alliance starter respawn 300 skill 40 nodes "Copper Vein,Poor Copper Vein" at 40,80 42,80 41,83';

test('area lines become the skill goal\'s candidates, outline packed, with the rank and the node kinds', () => {
	const r = compile(guideText(['step Mine Copper', LINE, '  area map 1429 "Jasperlode Mine" lvl 6 count 8 lap 250 gain 3 at 60,50 62,50 61,53', '  skill Mining 50']));
	assert.deepEqual(r.errors, [], r.text);
	const [skill] = goalsOf(r);
	assert.deepEqual([skill.map, skill.x, skill.y, skill.f, skill.spots, skill.spread], [1429, 41, 81.5, 'e', undefined, undefined], 'the first area\'s middle, no spawn areas');
	assert.deepEqual(skill.candidates[0], {
		map: 1429, x: 41, y: 81.5, f: 'e', faction: 'A', lvl: { min: 3, max: 3 }, lap: 300, gain: 4.5, respawn: 300, starter: true,
		area: 'Fargodeep Mine', near: true, count: 12, levels: { min: 2, max: 5 }, items: '2770,2835', skill: 40, nodes: 'Copper Vein,Poor Copper Vein', poly: '40,80;42,80;41,83',
	});
	assert.deepEqual(skill.candidates[1], { map: 1429, x: 61, y: 51.5, f: 'e', faction: 'A', lvl: { min: 6, max: 6 }, lap: 250, gain: 3, area: 'Jasperlode Mine', count: 8, poly: '60,50;62,50;61,53' });
});

test('a collect goal\'s areas take `yield`', () => {
	const r = compile(guideText(['step Get Copper', LINE.replace('gain 4.5', 'yield 6'), '  collect 2770 "Copper Ore" x20']));
	assert.deepEqual(r.errors, [], r.text);
	assert.equal(goalsOf(r)[0].candidates[0].yield, 6);
});

test('an area line without its name, numbers or outline, beside gotos, or twice, is an error; a farming loop beside it is the gone loop\'s error', () => {
	const errors = (lines) => compile(guideText(['step S', ...lines])).errors.join('\n');
	assert.match(errors(['  area Elwynn Forest lvl 3 count 2 lap 3 gain 1 at 1,1 2,2 3,3', '  skill Mining 50']), /needs its name in quotes/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 lap 3 gain 1 at 1,1 2,2 3,3', '  skill Mining 50']), /`area` needs `count`/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 at 1,1 2,2', '  skill Mining 50']), /three points or more/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 levels 5-2 at 1,1 2,2 3,3', '  skill Mining 50']), /`levels` in `area` needs <min>-<max>/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 yield 1 at 1,1 2,2 3,3', '  skill Mining 50']), /takes `gain`, not `yield`/);
	assert.match(errors(['  goto 40,40', '  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 at 1,1 2,2 3,3', '  skill Mining 50']), /drop the step's `goto` lines/);
	assert.match(errors(['  loop Elwynn Forest lvl 6 lap 300 gain 2.5 at 40,40 45,45', '  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 at 1,1 2,2 3,3', '  skill Mining 50']), /farming loops are gone: write the places as gathering areas/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 at 1,1 2,2 3,3', '  area Elwynn Forest "X" lvl 3 count 2 lap 3 gain 1 at 1,1 2,2 3,3', '  skill Mining 50']), /listed twice/);
});

test('`nodes` takes the kinds in quotes; `dots` is no word of an area line', () => {
	const errors = (lines) => compile(guideText(['step S', ...lines])).errors.join('\n');
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 nodes Copper at 1,1 2,2 3,3', '  skill Mining 50']), /`nodes` in `area` needs the node kinds in quotes/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 at 1,1 2,2 3,3 dots 1,1', '  skill Mining 50']), /malformed `at` point "dots"/);
	assert.match(errors(['  area Elwynn Forest "X" lvl 3 count 1 lap 3 gain 1 skill 0 at 1,1 2,2 3,3', '  skill Mining 50']), /`skill` in `area` needs a positive number/);
});

test('a skinning area names its creatures (`beasts <npc>:<count>,…`, most first) for the window and the markers', () => {
	const r = compile(guideText(['step Skin', '  area Durotar "Razormane Grounds" lvl 6 count 138 lap 300 gain 3 levels 6-9 beasts 3121:62,3099:40 at 40,40 50,40 45,50', '  skill Skinning 50']));
	assert.deepEqual(r.errors, [], r.text);
	assert.equal(goalsOf(r)[0].candidates[0].beasts, '3121:62,3099:40');
	const errors = compile(guideText(['step S', '  area Durotar "X" lvl 3 count 1 lap 3 gain 1 beasts tigers at 1,1 2,2 3,3', '  skill Skinning 50'])).errors.join('\n');
	assert.match(errors, /`beasts` in `area` needs <npc>:<count>/);
});

test('a water names its fishing stands (`stands <x,y> …`, land at its shore): the arrow\'s targets, packed like the outline', () => {
	const r = compile(guideText(['step Fish', '  area Durotar "Darkspear Strand" lvl 5 count 3 lap 300 gain 4 stands 61.2,80.1 62.04,81.5 at 60,80 64,80 62,84', '  skill Fishing 75']));
	assert.deepEqual(r.errors, [], r.text);
	assert.equal(goalsOf(r)[0].candidates[0].stands, '61.2,80.1;62.04,81.5');
	const errors = compile(guideText(['step F', '  area Durotar "X" lvl 3 count 1 lap 3 gain 1 stands at 1,1 2,2 3,3', '  skill Fishing 50'])).errors.join('\n');
	assert.match(errors, /`stands` in `area` needs one point or more/);
});

test('a farming loop line is an error that names the area line to write instead', () => {
	const errors = compile(guideText(['step S', '  loop Elwynn Forest lvl 2 lap 300 gain 2.5 starter at 40,40 45,45', '  skill Mining 50'])).errors.join('\n');
	assert.match(errors, /farming loops are gone: write the places as gathering areas \(`area <zone> "<name>" …`\)/);
});
