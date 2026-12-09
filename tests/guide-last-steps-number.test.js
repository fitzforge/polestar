'use strict';
// The steps before (guideWindow.lastSteps; UI/GuideFrame.lua GF.FillLast): each row's number column fits the widest
// number shown, as Up next's does (GF.FitNumColumn), so step 130's row reads "129", never "1…" — in Polestar's own
// layout and in Atlas, which shows one step before by default; with Up next's text at twice its size too.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const own = (...files) => ({ name: 'Polestar_Skins', files });

const run = (atlas) => runAddon({
	stubs: ['stub_world.lua'],
	addons: atlas ? ['Polestar', own('Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua')] : ['Polestar'],
	script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
local steps = {}
for i = 1, 140 do steps[i] = { title = "Step " .. i, goals = { { t = "accept", quest = 9000 + i, title = "Quest " .. i, npc = 197, npcName = "Marshal McBride" } } } end
Polestar.RegisterGuide({ id = "test/long", pack = "test", title = "Long", minLevel = 1, maxLevel = 20, steps = steps })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
-- Up next's text at twice its size: "129" wider than the 22 px the column starts at.
Polestar.Set("guideWindow.upSize", 2)
${atlas ? 'Polestar.Set("ui.skin", "atlas")\nPolestar.Theme.SetLayout("atlas")' : 'Polestar.Set("guideWindow.lastSteps", 1)'}
local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
E.SetGuide("test/long")
stub.advance(1)
E.Goto(130)
stub.advance(1)
GF.Layout(); if GF.Render then GF.Render() end
stub.advance(1)
local r = GF.LastRow(1)
emit({ num = r.Num:GetText(), cut = r.Num:GetUnboundedStringWidth() > r.Num:GetWidth() + 0.01, shown = r:IsShown() })`,
}).emitted[0];

for (const atlas of [false, true]) {
	test(`a step past 99 (${atlas ? 'Atlas' : "Polestar's layout"}): the row before it shows its whole number`, () => {
		const out = run(atlas);
		assert.equal(out.shown, true, 'the step before shows');
		assert.equal(out.num, '129');
		assert.equal(out.cut, false, 'its number is not cut short');
	});
}
