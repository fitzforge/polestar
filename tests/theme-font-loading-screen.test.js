'use strict';
// #5293 (Schtenk): at a first login most of the guide window's text stayed blank until a tab switch set it
// again. The #4560 fix set a string's text again a frame after its addon-shipped face was first used, but behind
// the login's loading screen the face may still not be loaded a frame on. Here a face loads only once the loading
// screen has gone and a frame has passed: a string that took it behind the loading screen is set again after.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('#5293: a string that took an addon face behind the loading screen is set again once it has gone', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
local T = Polestar.Theme
local gone -- when the loading screen went
local drawn = {}
-- A face is loaded a frame after the loading screen went.
local function loaded() return gone ~= nil and stub.now > gone end
local fs = UIParent:CreateFontString()
local setText = fs.SetText
fs.SetText = function(self, text, ...)
	setText(self, text, ...)
	drawn[self] = loaded() and text or ""
end
stub.fire("PLAYER_LOGIN")
T.SetFace(fs, "Interface\\\\AddOns\\\\Polestar\\\\Media\\\\Fonts\\\\FiraSans-Medium.ttf", 12, "")
fs:SetText("Innkeeper Heather")
stub.advance(0.1)
stub.fire("PLAYER_ENTERING_WORLD", true, false)
stub.advance(0.1)
local behind = drawn[fs]
gone = stub.now
stub.fire("LOADING_SCREEN_DISABLED")
stub.advance(0.1)
stub.advance(1.5)
emit({ behind = behind, after = drawn[fs] })`,
	}).emitted;
	assert.equal(out.behind, '', 'behind the loading screen the string stands blank, even a frame on');
	assert.equal(out.after, 'Innkeeper Heather', 'once the loading screen has gone it is set again and draws');
});
