'use strict';
// The detail panes on the right of the guide menu (UI/Picker.lua) and Lookup
// (UI/Lookup.lua) are drawn in the `pane` token: the panel colour in the house
// look, and in Classic the dialog box's black the rest of the big window reads
// as, not the tooltip navy of its panels. Against the real Core, Theme and UI
// and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Gear/Gear.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml'];

// Each look in a fresh session, set before the windows are built.
const run = (skin) => runAddon({
	stubs: ['stub_world.lua', 'stub_ui.lua'],
	addons: [{ name: 'Polestar', files: FILES }],
	script: `uistub.install()
Polestar.Set("ui.skin", ${JSON.stringify(skin)})
stub.login()
local UI, T = Polestar.UI, Polestar.Theme
-- The pane's own fill: W.Fill's BACKGROUND -6 texture on the pane itself.
local function ground(f)
	for _, t in ipairs({ f:GetRegions() }) do
		local layer, sub = t:GetDrawLayer()
		if t:GetObjectType() == "Texture" and layer == "BACKGROUND" and sub == -6 then
			return { t:GetVertexColor() }
		end
	end
	return false
end
UI.ShowPicker()
stub.advance(0.5)
local picker = ground(UI.Picker.details)
UI.ShowLookup()
stub.advance(0.5)
emit({ skin = T.SkinId(), picker = picker, lookup = ground(UI.Lookup.details), panel = { T.Color("panel") } })`,
}).emitted[0];

const out = { house: run('polestar'), classic: run('classic') };

const rgb = (c) => c.slice(0, 3).map((v) => Math.round(v * 255));

test('the house look: both detail panes in the panel colour', () => {
	assert.deepEqual(rgb(out.house.picker), rgb(out.house.panel), JSON.stringify(out.house));
	assert.deepEqual(rgb(out.house.lookup), rgb(out.house.panel), JSON.stringify(out.house));
});

test('Classic: both detail panes in the window\'s dialog black, not the tooltip navy', () => {
	assert.equal(out.classic.skin, 'classic');
	assert.deepEqual(rgb(out.classic.panel), [0x17, 0x17, 0x30], 'Classic panels stay the tooltip colour');
	assert.deepEqual(rgb(out.classic.picker), [0x05, 0x05, 0x0b], JSON.stringify(out.classic));
	assert.deepEqual(rgb(out.classic.lookup), [0x05, 0x05, 0x0b], JSON.stringify(out.classic));
});
