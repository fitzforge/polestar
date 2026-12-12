'use strict';
// About's command list (addon/Polestar_Options/UI/Options.lua, buildAbout): each
// command is set apart from its description by a dash, so "/polestar next,
// prev, skip" does not read as the start of the sentence after it. Against the
// real addon's modules and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml'];

test('About lists each command, a dash, then what it does', () => {
	const out = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			Polestar.UI.ShowOptions("about")
			local found
			local function scan(f)
				for _, r in ipairs({ f:GetRegions() }) do
					local t = r.GetText and r:GetText()
					if type(t) == "string" and t:find("/polestar next, prev, skip", 1, true) then found = t end
				end
				for _, c in ipairs({ f:GetChildren() }) do scan(c) end
			end
			scan(Polestar.UI.Options.view)
			emit({ text = found or false })`,
	}).emitted[0].text;
	assert.ok(out, 'the commands block is on the About page');
	assert.match(out, /\/polestar guides\|r  —  choose a guide\n/);
	assert.match(out, /\/polestar next, prev, skip\|r  —  move through steps\n/);
});
