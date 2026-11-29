'use strict';
// A fishing step's lure row (`use <lure> optional lure`, docs/GUIDE_FORMAT.md `use`): the engine shows it only at
// the step's waters while the pole wears no lure (Fitz, try12: a lure put on before the trip ran out on the way).
// It compiles to the goal's `lure`; without `optional` it is an error (it never holds its step); on another verb
// `lure` does not apply.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { guideText, compile, plain } = require('./helpers/dsl');

test('`use <lure> optional lure` compiles to the use goal\'s lure; without optional, or on another verb, an error', () => {
	const r = compile(guideText(['step Fish', '  use 6530 "Nightcrawlers" optional lure', '  skill Fishing 150']));
	assert.deepEqual(r.errors, [], r.text);
	const goal = plain(r.guides[0]).steps[0].goals[0];
	assert.deepEqual([goal.t, goal.item, goal.optional, goal.lure], ['use', 6530, true, true]);
	assert.match(compile(guideText(['step Fish', '  use 6530 "Nightcrawlers" lure', '  skill Fishing 150'])).errors.join('\n'), /`lure` is a row the player may take or leave: the goal needs `optional`/);
	assert.match(compile(guideText(['step Fish', '  collect 6530 "Nightcrawlers" x1 lure'])).errors.join('\n'), /`lure` does not apply to `collect`/);
});
