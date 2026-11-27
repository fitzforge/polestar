'use strict';
// Quick settings panels (QS.RegisterPanel): a layout's own settings behind a
// button over All settings…, opened in a second popover beside Quick
// settings. Atlas registers "Atlas settings", shown while it is the layout.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const own = (...files) => ({ name: 'Polestar_Skins', files });

const SCRIPT = `
stub.login()
local T, QS = Polestar.Theme, Polestar.UI.QuickSettings
local out = {}
T.SetLayout()
QS.Show()
local b = QS.PanelButton("atlas")
out.other = b ~= nil and b:IsShown() or false
QS.Hide()
T.SetLayout("atlas")
QS.Show()
b = QS.PanelButton("atlas")
out.atlas = { b ~= nil and b:IsShown(), b and b.Label and b.Label:GetText() or false }
b:Click()
local f = QS.Panel("atlas")
local keys = {}
for k in pairs(f.rows) do keys[#keys + 1] = k end
table.sort(keys)
out.panel = { f:IsShown(), f.Title:GetText(), keys }
out.hasCards = Polestar.GetDefault("guideWindow.cardsPlace") ~= nil
local _, rel = f:GetPoint(1)
out.beside = rel == PolestarQuickSettings
b:Click()
out.toggled = f:IsShown()
b:Click()
QS.Hide()
out.closed = f:IsShown()
-- An addon's own panel, every row's setting known; a row of no setting is left out.
QS.RegisterPanel("mine", { label = "Mine", rows = {
	{ kind = "toggle", key = "nav.arrow", label = "Arrow" },
	{ kind = "toggle", key = "nope.none", label = "Nothing" },
} })
QS.Show()
QS.PanelButton("mine"):Click()
local mk = {}
for k in pairs(QS.Panel("mine").rows) do mk[#mk + 1] = k end
out.mine = mk
out.bad = QS.RegisterPanel("x", {})
emit(out)`;

test('Atlas settings in Quick settings: only under Atlas, a second popover beside it', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar', own('Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua')], script: SCRIPT }).emitted[0];
	assert.equal(out.other, false, "Polestar's own layout: no Atlas button");
	assert.deepEqual(out.atlas, [true, 'Atlas settings…']);
	assert.equal(out.panel[0], true);
	assert.equal(out.panel[1], 'Atlas settings');
	// Cards only where this Polestar has the setting (guideWindow.cardsPlace).
	const want = ['guideWindow.journeyStyle', 'guideWindow.stepSpace', 'guideWindow.tipPadding',
		'guideWindow.tipSpace', 'guideWindow.titleSpace', 'guideWindow.xpRowHeight'];
	if (out.hasCards) want.unshift('guideWindow.cardsPlace'); // sorted: first
	assert.deepEqual(out.panel[2], want, out.hasCards ? 'Cards in: the setting exists' : 'Cards left out: no such setting');
	assert.equal(out.beside, true, 'beside Quick settings');
	assert.equal(out.toggled, false, 'its button again closes it');
	assert.equal(out.closed, false, 'closes with Quick settings');
	assert.deepEqual(out.mine, ['nav.arrow']);
	assert.equal(out.bad, false);
});
