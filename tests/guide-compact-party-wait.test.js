'use strict';
// Compact mode and the party line (UI/GuideFrameLayout.lua): the line is left
// out of the compact window, except while the group holds the step (then it
// says why the step waits and offers "Go on without them") or with
// ui.compactParty on.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({
	id = "test/party", pack = "test", title = "Party", minLevel = 1, maxLevel = 20,
	steps = {
		{ goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } },
		{ goals = { { t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } },
	},
})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local GF = Polestar.UI.GuideFrame
Polestar.Party = Polestar.Party or {}
local holding = false
Polestar.Party.StepLine = function()
	if holding then return "Waiting for Ana: 3/8 Kobold Vermin", true end
	return "2 of 3 on this step", false
end
Polestar.Set("ui.shown", true)
Polestar.Set("ui.compact", true)
local function shown()
	GF.UpdateParty(); GF.Layout(); stub.advance(1); GF.Layout()
	return { GF.party:IsShown(), GF.party.GoOn:IsShown() }
end
local out = { calm = shown() }
holding = true
out.wait = shown()
holding = false
out.after = shown()
Polestar.Set("ui.compactParty", true)
out.always = shown()
local QS = Polestar.UI.QuickSettings
QS.Show()
out.quick = QS.Rows()["ui.compactParty"] ~= nil
QS.Hide()
Polestar.Set("ui.compactParty", false)
Polestar.Set("ui.compact", false)
out.full = shown()
emit(out)`;

test('compact mode shows the party line only while the group holds the step', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.deepEqual(out.calm, [false, false], 'no wait: left out of the compact window');
	assert.deepEqual(out.wait, [true, true], 'the wait and Go on without them show');
	assert.deepEqual(out.after, [false, false], 'gone once the wait ends');
	assert.deepEqual(out.full, [true, false], 'the full window keeps the line as before');
});

test('Party line in compact mode keeps the line in the compact window, and Quick settings has it', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.deepEqual(out.always, [true, false], 'shown with no wait');
	assert.equal(out.quick, true, 'a row in Quick settings');
});
