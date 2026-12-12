'use strict';
// The Lanterns skin's pill rim (Skins/Lanterns/Lanterns.lua) joins two 32x64
// cap-rim textures (2 px ring, so rim thickness h / 32 at height h) with top
// and bottom 1 px white strips; both horizontal strips must match h / 32 so
// active tab pills and buttons do not look thicker at the top and bottom.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const near = (a, b) => Math.abs(a - b) < 0.001;

test('Lanterns pill top and bottom rims match the cap-rim stroke thickness across tab heights', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Skins'],
		script: `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/elwynn", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 10,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "lanterns")
stub.advance(0.5)
local GF = Polestar.UI.GuideFrame
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(0.5)
local tab = GF.tabs[1]
assert(tab and tab:IsShown(), "expected active guide tab")
local rim = tab.psSkin and tab.psSkin.kit and tab.psSkin.kit.pillRim
assert(rim and rim[1] and rim[2] and rim[3] and rim[4], "expected Lanterns pill rim")
local normal = {
	h = tab:GetHeight(),
	capL = rim[1]:GetWidth(),
	capR = rim[2]:GetWidth(),
	top = rim[3]:GetHeight(),
	bottom = rim[4]:GetHeight(),
}
tab:SetHeight(22)
local resized = {
	h = tab:GetHeight(),
	capL = rim[1]:GetWidth(),
	capR = rim[2]:GetWidth(),
	top = rim[3]:GetHeight(),
	bottom = rim[4]:GetHeight(),
}
emit({ normal = normal, resized = resized })
`,
	}).emitted;

	for (const [label, s] of [['normal tab', out.normal], ['resized tab', out.resized]]) {
		const wantRim = s.h / 32;
		const wantCap = s.h / 2;
		assert.ok(near(s.capL, wantCap), `${label}: left cap width matches h / 2 (${s.capL} vs ${wantCap})`);
		assert.ok(near(s.capR, wantCap), `${label}: right cap width matches h / 2 (${s.capR} vs ${wantCap})`);
		assert.ok(near(s.top, wantRim), `${label}: top rim thickness matches h / 32 (${s.top} vs ${wantRim})`);
		assert.ok(near(s.bottom, wantRim), `${label}: bottom rim thickness matches h / 32 (${s.bottom} vs ${wantRim})`);
	}
});
