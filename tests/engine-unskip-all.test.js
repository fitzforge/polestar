'use strict';
// Engine.UnskipAll: every step saved as skipped comes back at once, and no
// step is kept (unlike Engine.Unskip): a `when` step whose condition fails
// stays out.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/unskip", pack = "test", title = "Unskip", minLevel = 1, maxLevel = 20, steps = {
	{ goals = { { t = "accept", quest = 101, title = "One" } } },
	{ goals = { { t = "accept", quest = 102, title = "Two" } } },
	{ goals = { { t = "accept", quest = 103, title = "Three" } } },
	{ goals = { { t = "accept", quest = 104, title = "Four" } } },
} })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local E = Polestar.Engine
E.SetGuide("test/unskip")
stub.advance(0.5)
local out = { start = E.GetLiveStep() }
E.Skip(); stub.advance(0.2)
E.Skip(); stub.advance(0.2)
out.after = E.GetLiveStep()
out.list = E.SkippedSteps()
out.n = E.UnskipAll()
stub.advance(0.2)
out.back = E.GetLiveStep()
out.left = #E.SkippedSteps()
out.none = E.UnskipAll()
emit(out)`;

test('Unskip all brings every skipped step back', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.equal(out.start, 1);
	assert.equal(out.after, 3, 'two steps skipped');
	assert.deepEqual(out.list, [1, 2]);
	assert.equal(out.n, 2);
	assert.equal(out.back, 1, 'the first skipped step is live again');
	assert.equal(out.left, 0);
	assert.equal(out.none, 0, 'nothing left to bring back');
});
