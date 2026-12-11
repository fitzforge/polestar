'use strict';
// Wrapped notes in the big window (Lookup's detail pane and empty states, the Dungeons and Attunements
// "needs the Codex" notes, a dungeon quest's objective lines) leave a gap between lines like the rest of the
// window's wrapped text (SetSpacing 2-3); at none, the lines ran into each other (docs/preview/lookup-missing.svg,
// dungeons-small.svg). Against the real Core, Theme and UI and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Gear/Gear.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml'];

test('a wrapped note in Lookup, Dungeons and Attunements has a gap between its lines', () => {
	const out = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		script: `uistub.install()
stub.login()
local UI = Polestar.UI
local found = {}
local function walk(f)
	for _, r in ipairs({ f:GetRegions() }) do
		if r.GetObjectType and r:GetObjectType() == "FontString" and r:GetWordWrap() then
			local t = r:GetText() or ""
			if t:find("Polestar_Codex", 1, true) or t:find("Type a name", 1, true) then found[#found + 1] = { t = t:sub(1, 24), s = r:GetSpacing() } end
		end
	end
	for _, c in ipairs({ f:GetChildren() }) do walk(c) end
end
UI.ShowLookup()
stub.advance(0.5)
UI.DungeonsSection.Show()
stub.advance(0.5)
UI.Attunements.Show()
stub.advance(0.5)
walk(UI.Lookup.root:GetParent()); walk(UI.Lookup.root:GetParent():GetParent())
emit(found)`,
	}).emitted[0];
	assert.ok(out.length >= 3, 'the Lookup, Dungeons and Attunements notes were found: ' + JSON.stringify(out));
	for (const n of out) assert.ok(n.s >= 2, `"${n.t}" has line spacing ${n.s}`);
});
