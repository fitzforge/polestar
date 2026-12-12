'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK } = require('./helpers/packs');

const LONG_GUIDE = `${TEST_PACK}
local steps = {}
for i = 1, 160 do
	local text = i % 3 == 0 and string.rep("A longer line that wraps. ", 5) or "Short"
	steps[i] = { title = "Stop " .. i, goals = { { t = "note", text = text } } }
end
steps[1].goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup" } }
Polestar.RegisterGuide({ id = "test/long", pack = "test", title = "Long guide", steps = steps })
stub.login()
local E, SL, W = Polestar.Engine, Polestar.UI.StepList, Polestar.Widgets
E.SetGuide("test/long")
stub.advance(0.5)
Polestar.Set("ui.shown", true)`;

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		addons: ['Polestar'],
		script: LONG_GUIDE + '\n' + script,
	}).emitted[0];
}

test('All steps reuses cards across a long guide and a click follows the newly visible step', () => {
	const out = run(`
E.Goto(72)
local views, getView = 0, E.GetStepView
E.GetStepView = function(...)
	views = views + 1
	return getView(...)
end
SL.Toggle(true)
stub.advance(0.2)
E.GetStepView = getView
local sc = SL.scroll
local function card(i)
	local r = assert(SL.rowOf[i], "missing step " .. i)
	assert(r:IsShown() and r.psIndex == i and r.Tab:GetText():find("Stop " .. i, 1, true))
	local y = -select(5, r:GetPoint(1)) - sc:GetVerticalScroll()
	assert(y < sc.psView and y + r:GetHeight() > 0, "offscreen step " .. i)
	return r
end
local out = { count = SL.n, views = views, opened = sc.Child:GetNumChildren(), selected = card(72).View:IsShown() }
-- Visit the entire list so a pool that only grows on demand still fails.
for i = 1, 160 do
	W.ScrollTo(sc, SL.top[i] - 4)
	card(i)
end
-- A quest update must keep the same card under the reader's eyes, even
-- when the wrapped heights above it differ from the original estimates.
W.ScrollTo(sc, SL.top[90] + 5)
local function position(r) return -select(5, r:GetPoint(1)) - sc:GetVerticalScroll() end
local before = position(card(90))
SL.Refresh()
out.anchored = SL.rowOf[90] and position(card(90)) == before or false
W.ScrollTo(sc, sc.psContent)
out.stale = SL.rowOf[72] ~= nil
out.last = card(160).View:IsShown()
W.ScrollTo(sc, 0)
out.live = card(1).Mark:IsShown()
Polestar.Set("ui.compact", true)
W.ScrollTo(sc, sc.psContent)
local reads = 0
E.GetStepView = function(...) reads = reads + 1; return getView(...) end
W.ScrollTo(sc, sc.psContent)
E.GetStepView = getView
out.reads = reads
out.pooled = sc.Child:GetNumChildren()
card(160):Click("LeftButton")
out.step, out.open = E.GetStepIndex(), SL.On()
emit(out)`);
	assert.equal(out.count, 160);
	assert.ok(out.opened < 32, `opening created ${out.opened} card frames`);
	assert.ok(out.views < 32, `opening read ${out.views} step views`);
	assert.ok(out.pooled < 32, `scrolling created ${out.pooled} card frames`);
	assert.equal(out.selected, true);
	assert.equal(out.anchored, true);
	assert.equal(out.reads, 0);
	assert.equal(out.stale, false);
	assert.equal(out.last, false);
	assert.equal(out.live, true);
	assert.equal(out.step, 160);
	assert.equal(out.open, false);
});

test('a recycled Unskip link acts only on its new step', () => {
	const out = run(`
E.Goto(9); E.Skip()
E.Goto(99); E.Skip()
E.Goto(1)
SL.Toggle(true)
local function link(i)
	W.ScrollTo(SL.scroll, SL.top[i])
	return SL.rowOf[i].G[1].Unskip
end
local b = link(9)
assert(b:IsShown() and b.psStep == 9)
link(45)
assert(not b:IsShown() and not b.psStep)
local last = link(99)
assert(last:IsShown() and last.psStep == 99)
last:Click("LeftButton")
stub.advance(0.1)
emit({ first = E.GetStepView(9).skipped, last = E.GetStepView(99).skipped, open = SL.On() })`);
	assert.deepEqual(out, { first: true, last: false, open: true });
});
