'use strict';
// The stub's debugprofilestop (tests/lua/wow_stub.lua). By default it reads game time, so it stands still within a
// frame and a slicer that stops at its budget never sees one spent. stub.clock("real") runs it with CPU time within
// a frame, stub.spend(ms) charges set work to it; both reach a copy of the function an addon file kept at load.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const BUSY = 'local function busy(ms) local t = os.clock() while (os.clock() - t) * 1000 < ms do end end';

test('the default clock stands still within a frame and moves 50 ms a frame', () => {
	const [out] = runAddon({
		script: `${BUSY}
local a = debugprofilestop(); busy(5); local b = debugprofilestop()
stub.advance(0.05)
emit({ within = b - a, frame = debugprofilestop() - b })`,
	}).emitted;
	assert.equal(out.within, 0);
	assert.equal(out.frame, 50);
});

test('stub.clock("real") runs within a frame, stub.spend charges set work, a kept copy reads both', () => {
	const [out] = runAddon({
		script: `${BUSY}
local kept = debugprofilestop
local s0 = kept(); stub.spend(3); local spent = kept() - s0
stub.clock("real")
local a = kept(); busy(5); local real = kept() - a
local b = kept(); stub.advance(0.05); local frame = kept() - b
stub.clock("frame")
local c = kept(); busy(5)
emit({ spent = spent, real = real, frame = frame, back = kept() - c, time = GetTime() })`,
	}).emitted;
	assert.equal(out.spent, 3);
	assert.ok(out.real >= 5, `real: the 5 ms of work shows (${out.real})`);
	assert.ok(out.frame >= 50, `real: a frame is its 50 ms and the work in it (${out.frame})`);
	assert.equal(out.back, 0, 'frame again: stands still');
	assert.equal(out.time, 0.05, 'GetTime stays the frame time');
});

// A slicer seen through the clock: Quality of Life's refresh pass (QoL.PASS_MS a frame). On the default clock four
// refreshes of 1.5 ms run in one frame however long they take; charged with stub.spend, two fill the pass.
test('stub.spend shows a slicer its budget: the refresh pass spreads 4 x 1.5 ms over two frames', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local QoL = Polestar.QoL
stub.advance(1)
local function runs(charge)
	local frames, frame = {}, 0
	local rs = {}
	for i = 1, 4 do
		rs[i] = QoL.Coalesce(function()
			if charge then stub.spend(1.5) end
			frames[#frames + 1] = frame
		end)
	end
	for i = 1, 4 do rs[i]() end
	for f = 1, 3 do frame = f; stub.advance(0.05) end
	return table.concat(frames, " ")
end
emit({ frozen = runs(false), charged = runs(true), budget = QoL.PASS_MS })`,
	}).emitted;
	assert.equal(out.budget, 2);
	assert.equal(out.frozen, '1 1 1 1', 'the default clock: the pass never sees its budget spent');
	assert.equal(out.charged, '1 1 2 2', 'charged: two of 1.5 ms fill a 2 ms pass, the rest go next frame');
});
