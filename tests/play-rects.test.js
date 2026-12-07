'use strict';
// The playground driver's geometry (tools/play/driver.lua rectOf, behind
// GetRect, GetWidth, GetLeft... in the playground, the previews and the skin
// audit): a frame's rect comes from its anchors' frames' rects. Each frame is
// worked out once per question, however many of its anchors lead to the same
// frame. SetAllPoints down a chain used to work each frame out once per path,
// doubling with every link; the settings window's look previews spent seconds
// a repaint there. The rects are the same as before, an anchor cycle's too.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, ROOT } = require('./helpers/lua');

const SCRIPT = `
local f = UIParent
for i = 1, 16 do
	local c = CreateFrame("Frame", nil, f)
	c:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -2)
	c:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -3, 4)
	f = c
end
local steps = 0
debug.sethook(function() steps = steps + 1 end, "", 100)
local chain = { f:GetRect() }
debug.sethook()
-- An anchor cycle (the client refuses one; the driver cuts it at the frame it
-- meets again), and a frame anchored into it.
local a, z = CreateFrame("Frame", nil, UIParent), CreateFrame("Frame", nil, UIParent)
a:SetSize(50, 60)
z:SetSize(70, 80)
a:SetPoint("TOPLEFT", z, "BOTTOMRIGHT", 5, -5)
z:SetPoint("TOPLEFT", a, "BOTTOMLEFT", 7, 0)
z:SetPoint("RIGHT", UIParent, "RIGHT", -10, 0)
local q = CreateFrame("Frame", nil, z)
q:SetPoint("TOPLEFT", a, "TOPLEFT")
q:SetPoint("BOTTOMRIGHT", z, "BOTTOMRIGHT")
io.stdout:write("@@JSON ", stub.json({ chain = chain, steps = steps, a = { a:GetRect() }, z = { z:GetRect() }, q = { q:GetRect() } }), "\\n")`;

test("a frame's rect is worked out once a question: a chain of SetAllPoints in a few hundred steps, the rects unchanged", () => {
	const before = ['tools/preview/stub.lua', 'tools/play/driver.lua'].map((f) => `dofile(${JSON.stringify(path.join(ROOT, f))})`).join('\n');
	const [r] = runAddon({ stubs: ['stub_ui.lua'], before, script: SCRIPT }).emitted;
	// 16 frames, each 1 in from the left, 2 from the top, 3 from the right and 4 from the bottom of the one before.
	assert.deepEqual(r.chain, [16, 64, 1920 - 16 * 4, 1080 - 16 * 6]);
	// The old walk took 205,480 hundred-instruction steps here (once per path: 2^16); once per frame takes 89.
	assert.ok(r.steps < 1000, `${r.steps} hundred-instruction steps for one rect`);
	// What the driver answered for the cycle before the change, number for number.
	assert.deepEqual({ a: r.a, z: r.z, q: r.q }, { a: [1915, 935, 50, 60], z: [12, 935, 1898, 80], q: [1915, 935, -5, 60] });
});
