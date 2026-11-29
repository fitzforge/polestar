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

// The guide window's header: Unskip all only with the step browser open and a
// step skipped; its click asks first, and only yes unskips.
test('Unskip all is in the header with All steps open, and asks before it unskips', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('out.n = E.UnskipAll()', `
local UI, W = Polestar.UI, Polestar.Widgets
local GF = UI.GuideFrame
local N = GF.parts.nav
GF.Render()
out.normal = N.UnskipAll:IsShown()
UI.StepList.Toggle(true)
out.open = N.UnskipAll:IsShown()
local spec
local modal = W.Modal
W.Modal = function(s) spec = s return modal(s) end
N.UnskipAll:Click()
out.title = spec and spec.title
W.HideModal()
out.cancelled = #E.SkippedSteps()
N.UnskipAll:Click()
spec.onAccept()
out.n = 2
stub.advance(0.2)
GF.Render()
out.gone = N.UnskipAll:IsShown()
UI.StepList.Toggle(false)`) }).emitted[0];
	assert.equal(out.normal, false, 'the normal view has none');
	assert.equal(out.open, true, 'with All steps open');
	assert.equal(out.title, 'Unskip all 2 steps?');
	assert.equal(out.cancelled, 2, 'Cancel leaves the skips');
	assert.equal(out.left, 0, 'yes brings them back');
	assert.equal(out.gone, false, 'nothing skipped: no button');
});

// A step the route passed for this character (its `when` failed, #4158) is
// "Not for you" in the step browser, not a skip of the player's: Unskip all
// neither counts nor shows for it.
test('a when step the route passed is not counted as skipped; a hand skip still is', () => {
	const run = (handSkip) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/passed", pack = "test", title = "Passed", minLevel = 1, maxLevel = 20, steps = {
	{ goals = { { t = "accept", quest = 101, title = "One" } } },
	{ when = { { k = "zone", name = "Durotar" } }, goals = { { t = "accept", quest = 102, title = "Two" } } },
	{ goals = { { t = "accept", quest = 103, title = "Three" } } },
} })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local E = Polestar.Engine
E.SetGuide("test/passed")
stub.advance(0.5)
${handSkip ? 'E.Skip()' : 'stub.world.accept(101); stub.fire("QUEST_LOG_UPDATE")'}
stub.advance(0.6)
local wp = Polestar.CharState().whenPassed["test/passed"]
emit({ live = E.GetLiveStep(), passed = wp and wp[2] == true or false, list = E.SkippedSteps(), n = #E.SkippedSteps() })` }).emitted[0];
	const routed = run(false);
	assert.equal(routed.live, 3);
	assert.equal(routed.passed, true, 'the route passed step 2');
	assert.equal(routed.n, 0, 'nothing the player skipped');
	const hand = run(true);
	assert.equal(hand.live, 3);
	assert.deepEqual(hand.list, [1], 'the hand skip only');
});
