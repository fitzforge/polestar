'use strict';
// A kill or a loot (STEP_UPDATED): the Engine's evaluation and the guide window's update shared that frame
// (#5789, 0.4.5 RC4: 8-11.5 ms of a 12-18 ms kill frame). The window updates on the next frame, once for any
// number of updates in a frame, and not at all when a render (STEP_CHANGED) drew it first.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('a step update redraws the guide window on the next frame, once, and not after a render', () => {
	const [out] = runAddon({
		stubs: ['stub_ui.lua', 'stub_qol.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
uistub.setGuide(uistub.elwynn, 3)
stub.advance(0.1)
-- Every draw of the window (an update or a render) fills its While you're here panel.
local draws, real = 0, GF.FillHere
GF.FillHere = function(...) draws = draws + 1 return real(...) end
local out = {}
Polestar.Fire("STEP_UPDATED"); Polestar.Fire("STEP_UPDATED"); Polestar.Fire("STEP_UPDATED")
out.killFrame = draws
stub.advance(0.02)
out.nextFrame = draws
Polestar.Fire("STEP_UPDATED"); GF.Render()
local rendered = draws
stub.advance(0.02)
out.afterRender = draws - rendered
emit(out)`,
	}).emitted;
	assert.equal(out.killFrame, 0, 'the frame of the update does not redraw the window');
	assert.equal(out.nextFrame, 1, 'the next frame redraws it once for three updates');
	assert.equal(out.afterRender, 0, 'a render in the same frame drew it: no update after it');
});
