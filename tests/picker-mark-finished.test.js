'use strict';
// The guide list's right-click on a guide in no tab: Mark as finished (the
// player moved on before its end), then Mark as not finished
// (Engine.SetGuideFinished). Off for a guide open in a tab.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
for _, id in ipairs({ "test/a", "test/b" }) do
	Polestar.RegisterGuide({ id = id, pack = "test", title = id, minLevel = 1, maxLevel = 20,
		steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup" } } } } })
end
stub.login()
local E = Polestar.Engine
E.SetGuide("test/a")
local items
Polestar.Widgets.ShowMenu = function(_, rows) items = rows end
Polestar.UI.ShowPicker()
local P = Polestar.UI.Picker
P.SetView("browse"); P.SetCategory("All"); P.Render()
local function rowOf(id)
	for _, c in ipairs({ PolestarPicker.Body:GetChildren() }) do
		if c:IsShown() and rawget(c, "psGuide") and c.psGuide.id == id then return c end
	end
end
local function menu(id)
	items = nil
	local r = rowOf(id)
	if not r then return false end
	r:GetScript("OnClick")(r, "RightButton")
	return items and { items[1].text, items[1].disabled == true } or false
end
local out = { before = E.GetGuideState("test/b"), menuNew = menu("test/b") }
items[1].onClick()
out.marked = E.GetGuideState("test/b")
out.saved = Polestar.CharState().guideDone["test/b"] == true
P.Select("test/b"); P.Render()
out.markedPane = { P.detail.label, P.detail.tally or false }
out.menuDone = menu("test/b")
items[1].onClick()
out.unmarked = E.GetGuideState("test/b")
P.Select("test/b"); P.Render()
local d = P.detail
out.pane = { d.tally or false, d.mark or false }
E.Skip()
P.Select("test/a"); P.Render()
out.openPane = { P.detail.tally or false, P.detail.mark or false, P.detail.markOn }
out.openMenu = menu("test/a")
out.openRefused = E.SetGuideFinished("test/a", true)
emit(out)`;

test('a guide in no tab is marked finished and back from its right-click', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.equal(out.before, 'new');
	assert.deepEqual(out.menuNew, ['Mark as finished', false]);
	assert.equal(out.marked, 'done');
	assert.equal(out.saved, true, 'kept in the save, as the end of a guide keeps it');
	assert.deepEqual(out.markedPane, ['Marked as finished', '0 of 1 quests done'], 'marked by hand: said so, beside a tally that is not done');
	assert.deepEqual(out.menuDone, ['Mark as not finished', false]);
	assert.equal(out.unmarked, 'new');
	assert.deepEqual(out.pane, ['0 of 1 quests done', 'Mark as finished'], 'the tally and the button over Load guide');
	assert.deepEqual(out.openPane, ['1 of 1 steps done  ·  1 skipped', false, false], 'open in a tab: its steps, no button');
	assert.deepEqual(out.openMenu, ['Mark as not finished', true], 'off for a guide open in a tab');
	assert.equal(out.openRefused, false, 'not for a guide open in a tab');
});
