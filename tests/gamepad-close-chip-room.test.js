'use strict';
// With the game's gamepad interface on, the B chip sits on the settings window's close button, 4 left of it
// (UI/Gamepad.lua). The header's tools (the scale slider, the switch) stood only 14 left of the button, so the
// chip lay over the last word of "New settings page". The tools now keep clear of the chip. The stub has no
// layout (GetLeft is 0), so the gap is read from the anchors.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];

const PAD = `Enum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }
C_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }
C_GamePad = { IsEnabled = function() return true end, GetAllDeviceIDs = function() return { 1 } end,
	GetActiveDeviceID = function() return 1 end, GetDeviceMappedState = function() return { labelStyle = "Letters" } end }
stub.cvars.GamePadEmulateShift = "PADLTRIGGER"`;

test('the header tools stand clear of the gamepad close chip, not under it', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua', 'stub_gamepad.lua'],
		before: PAD,
		saved: { Polestar: 'PolestarDB = { settings = {} }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
uistub.install()
stub.login()
Polestar.UI.ShowOptions("gamepad")
stub.advance(0.3)
local f = Polestar.UI.Options.frame
local chip = PolestarPadBadge
-- The first header tool left of the close button, and where its right edge stands from the button's left edge.
local tool
for _, w in ipairs(f.psHeadTools) do
	local _, rel = w:GetPoint(1)
	if w:IsShown() and rel == f.Close then tool = w end
end
local _, rel, _, x = (tool or f.HeaderTools):GetPoint(1)
emit({ chip = chip:IsShown(), chipW = chip:GetWidth(), tool = tool ~= nil, anchoredToClose = rel == f.Close, gap = -(x or 0) })`,
	}).emitted;
	assert.equal(out.chip, true, 'the B chip is on the close button');
	assert.equal(out.anchoredToClose, true, 'a header tool stands next to the close button');
	// The chip is 4 left of the button and chipW wide; the tool needs a gap of its own beyond that.
	assert.ok(out.gap >= 4 + out.chipW + 4, `tool gap ${out.gap} leaves the ${out.chipW}px chip clear`);
});
