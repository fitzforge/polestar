'use strict';
// Engine.stepGroups asks "is this goal for this character?" once per goal, not once for the grouping
// and again for each of its later passes (blocking, position, optional-goal lookup). A step of many
// goals is the common case in a real leveling guide, and the answer is read on every evaluation
// (each quest-log or bag burst). The count: how often the goals' `only` is matched (goalApplies' first
// read) in one evaluation of a six-goal step. The groups, focus and statuses stay what they were.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide, statuses } = require('./helpers/play-guide');

const LIMIT = 50; // 41 with the one ask per goal in stepGroups, 67 with four
const GOALS = ['step Six goals', '  accept 783', '  accept 7', '  task "Ask the guard"', '  collect 750 x2', '  accept 33', '  task "Sort the bags"',
	'step Then', '  task "Go on"'];

test('one evaluation of a six-goal step matches each goal for the character a bounded number of times', () => {
	const [calls, view] = playGuide(GOALS, `
		stub.fire("QUEST_LOG_UPDATE")
		stub.advance(0.6)
		local G, n, orig = Polestar.Guides, 0, Polestar.Guides.Matches
		G.Matches = function(...) n = n + 1 return orig(...) end
		E.RequestUpdate()
		stub.advance(0.6)
		G.Matches = orig
		emit(n)
		snap()`);
	assert.ok(calls > 0, 'the evaluation reads the goals at all (the probe still sees them)');
	assert.ok(calls <= LIMIT, `${calls} matches in one evaluation of a six-goal step (at most ${LIMIT})`);
	// What the groups decide is unchanged: the first step is live, every goal still open.
	assert.equal(view.live, 1);
	assert.equal(statuses(view, 1).includes('done'), false);
});
