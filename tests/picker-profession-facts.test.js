'use strict';
// The Professions list's details (addon/Polestar/UI/Picker.lua): a profession guide's facts are about the profession,
// its skill range and the tools it has you get (item tiles), never the steps, quests or the zones of the loops it
// visits, which for a both-faction guide name the other side's zones too. Against the real Core, Theme and UI and the
// fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'];
const ID = 'test/professions/mining';

// Both factions' trainers and loops (Durotar, Elwynn Forest), the Mining Pick bought once, a lure bought too.
const GUIDE = `
uistub.guides[${JSON.stringify(ID)}] = { id = ${JSON.stringify(ID)}, pack = "guides", title = "Mining 1-300",
	minLevel = 5, maxLevel = 60, category = "Professions", zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1,
	steps = {
		{ title = "Learn Mining", goals = { { t = "train", map = 1411, status = "pending", text = "Learn Mining" } } },
		{ title = "Buy a Mining Pick", goals = { { t = "buy", item = 2901, itemName = "Mining Pick", count = 1, map = 1411, status = "pending", text = "Buy" } } },
		{ title = "Buy Shiny Baubles", goals = { { t = "buy", item = 6529, itemName = "Shiny Bauble", count = 1, map = 1411, status = "pending", text = "Buy" } } },
		{ title = "Mine Copper", goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 40, map = 1411, status = "pending", text = "Mine" } } },
		{ title = "Mine Copper", goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 40, map = 1429, status = "pending", text = "Mine" } } },
	} }
table.insert(uistub.order, ${JSON.stringify(ID)})`;

test('a profession guide\'s details: its skill range and its tools, no steps, quests or zones', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		script: `uistub.install()
stub.login()
${GUIDE}
local UI = Polestar.UI
local P = UI.Picker
UI.ShowPicker()
P.SetView("browse")
P.SetCategory("Professions")
P.Select(${JSON.stringify(ID)})
P.Render()
stub.advance(0.5)
local title = P.details.Title and P.details.Title:GetText() or false
local facts, tiles = {}, {}
for _, f in ipairs(P.details.Facts) do
	if f.Label:IsShown() then facts[#facts + 1] = { f.Label:GetText(), f.Value:IsShown() and f.Value:GetText() or false } end
end
for _, t in ipairs(P.details.Rewards or {}) do
	if t:IsShown() then tiles[#tiles + 1] = t.Name:GetText() end
end
emit({ facts = facts, tiles = tiles, title = title })`,
	}).emitted;
	assert.match(String(out.title), /Mining 1-300/, 'the profession guide is the one in the details');
	assert.deepEqual(out.facts, [['Skill', '1-300'], ['Tools', false]], 'Skill and Tools only: no Steps, Quests in or Passes through');
	assert.equal(out.tiles.length, 1, 'one tool: the Mining Pick (a lure bought once is no tool)');
	assert.match(out.tiles[0], /Mining Pick/);
});
