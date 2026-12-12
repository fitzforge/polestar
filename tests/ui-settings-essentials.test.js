'use strict';
// Duplicate Essentials tabs have been retired so every setting lives once at
// its home tab. Cross-tab reference links (G.EssentialsLinks) remain active for
// Quality of Life > Tooltips.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];

function run(script, saved) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: saved || 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local O = Polestar.UI.Options
			local G = O.Grouped
			${script}`,
	}).emitted;
}

test('no Settings page generates or displays a duplicate Essentials tab', () => {
	const [out] = run(`
		Polestar.UI.ShowOptions()
		local found = 0
		for _, p in ipairs(O.Kit.pages) do
			if G.EssentialsTab(p) ~= nil then found = found + 1 end
			for _, t in ipairs(G.Tabs(p)) do
				if t.name == "Essentials" then found = found + 1 end
			end
		end
		emit({ found = found })`);
	assert.equal(out.found, 0, 'zero Essentials tabs across all pages');
});

test('Quality of Life has a Tooltips row in the sidebar: every tooltip setting, each linking home', () => {
	const [out] = run(`
		Polestar.UI.ShowOptions()
		O.Select("b:qol")
		local qol = O.Kit.pageByKey("qualityoflife")
		local navKeys = {}
		for _, it in ipairs(G.NavItems()) do
			if it.indent then navKeys[#navKeys + 1] = it.label end
		end
		O.Select("qualityoflife", "Tooltips")
		local linked = 0
		for c, row in pairs(O.view.cache or {}) do
			if row:IsShown() and rawget(c, "essentials") and rawget(row, "psAfter") then linked = linked + 1 end
		end
		emit({ navKeys = navKeys, linked = linked })`);
	assert.ok(out.navKeys.includes('Tooltips'), `QoL sidebar lists Tooltips (${out.navKeys.join(', ')})`);
	assert.ok(!out.navKeys.includes('Essentials'), 'QoL sidebar does not list duplicate Essentials');
	assert.ok(out.linked >= 4, `Tooltips rows keep their muted links home (${out.linked})`);
});
