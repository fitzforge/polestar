'use strict';
// A player could not find how to turn Atlas off (Discord, 0.4.5): the Standard / Atlas choice is a layout card on
// Settings > Look > Guide window > Essentials > Presets, and searching "atlas" found only the fold-done-goals row.
// The row with layout cards answers for them: "atlas" and "turn off atlas" put it first, and its chevron goes there.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];

test('"atlas" and "turn off atlas" find the guide window\'s presets row first, the row with the Standard and layout cards', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {} }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local O = Polestar.UI.Options
			local r = {}
			for _, q in ipairs({ "atlas", "turn off atlas", "atlas layout" }) do
				local groups = O.Search(q)
				local first = groups[1] and groups[1].controls[1]
				local cards = {}
				if first and first.kind == "cards" then
					for _, c in ipairs(first.choices()) do cards[#cards + 1] = c.value end
				end
				r[q] = { title = groups[1] and groups[1].title or false, kind = first and first.kind or false, cards = table.concat(cards, " "),
					layouts = first and first.watch and first.watch["ui.layout"] == true or false }
			end
			emit(r)`,
	}).emitted;
	for (const q of ['atlas', 'turn off atlas', 'atlas layout']) {
		const hit = out[q];
		assert.equal(hit.kind, 'cards', `${q}: ${JSON.stringify(hit)}`);
		assert.match(hit.title, /Guide window.*Essentials.*Presets/, `${q}: ${hit.title}`);
				// The row that holds the layout cards (Atlas's when Polestar_Skins is installed; the stub has none) and Standard.
		assert.equal(hit.layouts, true, `${q}: the row with the layout cards`);
		assert.match(hit.cards, /\bstandard\b/, `${q}: the Standard card (${hit.cards})`);
	}
});
