'use strict';
// The hub's section rail (W.ShellRail, addon/Polestar/Theme/Widgets.lua) lists
// every registered section in every skin: when the window is too short for
// every row at full height, the rows share the room instead of the last
// sections dropping off the rail (Characters went missing in the skins whose
// hub is 640 tall).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function hub(skin) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: skin ? { Polestar: `PolestarDB = { settings = { ui = { skin = ${JSON.stringify(skin)} } } }` } : undefined,
		addons: ['Polestar', 'Polestar_Skins'],
		script: `uistub.install()
stub.login()
local Theme, P = Polestar.Theme, Polestar.UI.Picker
local skins = {}
for _, c in ipairs(Theme.SkinChoices()) do skins[#skins + 1] = c.value end
Polestar.UI.ShowPicker()
stub.advance(0.5)
local F = PolestarPicker
local want, on = {}, {}
for _, it in ipairs(P.RailItems()) do want[#want + 1] = it.key end
for _, b in ipairs(F.railButtons) do
	if b:IsShown() then on[#on + 1] = b.psKey end
end
emit({ skin = Theme.SkinId(), skins = skins, height = F:GetHeight(), want = want, on = on })`,
	}).emitted[0];
}

test('every skin lists every registered section on the hub rail', () => {
	const first = hub(null);
	assert.ok(first.skins.length >= 10, `skins found: ${first.skins.join(', ')}`);
	for (const skin of first.skins) {
		const r = hub(skin);
		assert.equal(r.skin, skin, `${skin} is not in use`);
		assert.ok(r.want.includes('Characters'), `${skin}: Characters is registered`);
		for (const key of r.want) assert.ok(r.on.includes(key), `${skin} (hub ${r.height} tall): ${key} is on the rail (shown: ${r.on.join(', ')})`);
	}
});
