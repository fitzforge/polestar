'use strict';
// Dragging the guide window (addon/Polestar/UI/GuideFrame.lua): on the drop
// the window is pinned where it stands, to the fraction of a unit, so it does
// not move and its text does not shift on the pixel grid. Against the real
// Core, Theme and UI and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'];

function run(script) {
	return runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		script: `uistub.install()\nstub.login()\nlocal GF = Polestar.UI.GuideFrame\n${script}`,
	}).emitted;
}

for (const growUp of [false, true]) {
	test(`the window stays exactly where it is dropped (${growUp ? 'grow upward' : 'grow downward'})`, () => {
		const [out] = run(`
			Polestar.Set("ui.growUp", ${growUp})
			local F = PolestarGuideFrame
			local nav = GF.parts.nav
			-- A drag (Polestar.DragWindow): the press, the pointer's travel, the release.
			stub.cursor = { 900, 500 }
			stub.RunScript(nav, "OnMouseDown", "LeftButton")
			-- Where the stub lays the window out at the drop, between whole units.
			F.x, F.y = 412.37, 288.62
			local left, corner = F:GetLeft(), ${growUp} and F:GetBottom() or F:GetTop()
			stub.cursor = { 910, 490 }
			stub.RunScript(nav, "OnMouseUp", "LeftButton")
			local point, _, _, x, y = F:GetPoint(1)
			local pos = Polestar.Get("ui.pos")
			emit({ left = left, corner = corner, point = point, x = x, y = y, pos = { pos[1], pos[2] } })`);
		assert.equal(out.point, growUp ? 'BOTTOMLEFT' : 'TOPLEFT');
		assert.equal(out.x, out.left, 'pinned at its left edge, unrounded');
		assert.equal(out.y, out.corner, 'pinned at its corner, unrounded');
		assert.deepEqual(out.pos, [out.left, out.corner], 'saved as it stands');
	});
}

// A hand's jitter on a press (under 4 physical pixels) is a click: nothing moves and nothing is saved (it put the
// heads-up card on a spot of its own, "free", in its own look).
test('a press that wanders under four pixels moves nothing; one past them moves the window', () => {
	const [out] = run(`
		local F = PolestarGuideFrame
		local nav = GF.parts.nav
		local function press(dx, dy)
			Polestar.Set("ui.pos", nil)
			GF.ApplyPosition()
			local before = { F:GetPoint(1) }
			stub.cursor = { 900, 500 }
			stub.RunScript(nav, "OnMouseDown", "LeftButton")
			stub.cursor = { 900 + dx, 500 + dy }
			stub.RunScript(nav, "OnMouseUp", "LeftButton")
			local after = { F:GetPoint(1) }
			return { moved = Polestar.DragMoved(nav), saved = Polestar.Get("ui.pos") ~= nil, same = before[4] == after[4] and before[5] == after[5] }
		end
		emit({ jitter = press(2, -2), move = press(5, 0) })`);
	assert.deepEqual(out.jitter, { moved: false, saved: false, same: true }, 'a 2px wander: a click');
	assert.deepEqual([out.move.moved, out.move.saved], [true, true], 'a 5px drag: the window moves and its spot is saved');
});

for (const growUp of [false, true]) {
	test(`a new scale keeps the window's corner where it stands, unrounded (${growUp ? 'grow upward' : 'grow downward'})`, () => {
		const [out] = run(`
			Polestar.Set("ui.growUp", ${growUp})
			local F = PolestarGuideFrame
			local nav = GF.parts.nav
			-- Dropped between whole units, as the drag test above leaves it.
			stub.cursor = { 900, 500 }
			stub.RunScript(nav, "OnMouseDown", "LeftButton")
			F.x, F.y = 412.37, 288.62
			stub.cursor = { 910, 490 }
			stub.RunScript(nav, "OnMouseUp", "LeftButton")
			local left, corner = F:GetLeft(), ${growUp} and F:GetBottom() or F:GetTop()
			Polestar.Set("ui.scale", 1.3)
			local point, _, _, x, y = F:GetPoint(1)
			local pos = Polestar.Get("ui.pos")
			emit({ left = left, corner = corner, point = point, x = x, y = y, pos = { pos[1], pos[2] } })`);
		assert.equal(out.point, growUp ? 'BOTTOMLEFT' : 'TOPLEFT');
		assert.ok(out.left > 0 && out.corner > 0, 'the window stands somewhere');
		assert.ok(Math.abs(out.x - out.left / 1.3) < 1e-9, `pinned at left / 1.3, unrounded (${out.x})`);
		assert.ok(Math.abs(out.y - out.corner / 1.3) < 1e-9, `pinned at its corner / 1.3, unrounded (${out.y})`);
		assert.deepEqual(out.pos, [out.x, out.y], 'saved as it is pinned');
	});
}

test('a readable floor: ui.scale is held inside UI.MIN_SCALE..UI.MAX_SCALE, and the height cap never goes under UI.MIN_HEIGHT', () => {
	const [out] = run(`
		local F, UI = PolestarGuideFrame, Polestar.UI
		Polestar.Set("ui.scale", 0.05)
		local low = F:GetScale()
		Polestar.Set("ui.scale", 9)
		local high = F:GetScale()
		Polestar.Set("ui.scale", 1.6)
		Polestar.Set("ui.maxHeight", 0.01)
		emit({ low = low, high = high, min = UI.MIN_SCALE, max = UI.MAX_SCALE, cap = GF.CapHeight(), minH = UI.MIN_HEIGHT })`);
	assert.equal(out.low, out.min);
	assert.equal(out.high, out.max);
	assert.equal(out.cap, out.minH, 'a tiny share of the screen still leaves MIN_HEIGHT');
});
