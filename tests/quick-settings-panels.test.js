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
local pt, rel = f:GetPoint(1)
out.modal = { pt, rel == UIParent, PolestarQuickSettings:IsShown(), f.Dim:IsShown(), f.Close ~= nil, f.Page ~= nil }
local heads = {}
for _, h in ipairs(f.heads) do heads[#heads + 1] = h:GetText() end
out.heads = heads
local jr = f.rows["guideWindow.journeyStyle"]
out.journeyText = jr.Button.Label:GetText()
out.width = f:GetWidth()
f.Dim:Click()
out.dimClosed = { f:IsShown(), f.Dim:IsShown() }
QS.ShowPanel("atlas")
f.Close:Click()
out.closed = f:IsShown()
-- The guide menu's row: Atlas settings, the same dialog.
local items = QS.MenuItems(UIParent)
out.menu = { #items, items[1] and items[1].text or false, items[1] and items[1].icon or false }
items[1].onClick()
out.alone = { f:IsShown(), PolestarQuickSettings:IsShown() }
f:Hide()
T.SetLayout()
out.menuOther = #QS.MenuItems(UIParent)
T.SetLayout("atlas")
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

test('Atlas settings: only under Atlas, a dialog centred over a dimmed screen, in sections', () => {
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
	assert.deepEqual(out.modal, ['CENTER', true, false, true, true, true], 'centred, Quick settings closed, the screen dimmed, a ×, the settings link');
	assert.deepEqual(out.heads, out.hasCards ? ['JOURNEY', 'CARDS', 'STEP CARD SPACING'] : ['JOURNEY', 'STEP CARD SPACING'], 'a section with no row of its own shows no header');
	assert.deepEqual(out.dimClosed, [false, false], 'a click on the dimmed screen closes it');
	assert.equal(out.journeyText, 'Under the window, folded', "the dropdown names Atlas's default");
	assert.equal(out.width, 440);
	assert.equal(out.closed, false, 'its × closes it');
	assert.deepEqual(out.menu, [1, 'Atlas settings', 'palette'], 'a guide menu row');
	assert.deepEqual(out.alone, [true, false], 'from the guide menu: the dialog, Quick settings closed');
	assert.equal(out.menuOther, 0, 'no row under another layout');
	assert.deepEqual(out.mine, ['nav.arrow']);
	assert.equal(out.bad, false);
});
