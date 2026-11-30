'use strict';
// The guide menu's details for a guide whose reward has several choice lines (addon/Polestar/UI/Picker.lua): the
// Dungeon Set 2 guides give one piece of each slot, each in the cut the player picks, so each line is a row of its
// own under "Choose one per row", its tiles side by side and its names together; one choice line stays one
// "Choose one" list of tiles, as before. Against the real Core, Theme and UI and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'];

// A Class guide with `reward` entries as the compiler writes them.
const guide = (id, reward) => `
uistub.guides[${JSON.stringify(id)}] = { id = ${JSON.stringify(id)}, pack = "guides", title = "Battlegear", minLevel = 58, maxLevel = 60,
	category = "Class", classes = { "WARRIOR" }, zone = 1455, zoneName = "Ironforge", author = "Polestar", version = 1, why = "Gear.",
	reward = ${reward},
	steps = { { title = "Deliana", goals = { { t = "note", text = "Talk", status = "pending" } } } } }
table.insert(uistub.order, ${JSON.stringify(id)})`;

const details = (id, reward) => runAddon({
	stubs: ['stub_world.lua', 'stub_ui.lua'],
	addons: [{ name: 'Polestar', files: FILES }],
	script: `uistub.install()
stub.login()
${guide(id, reward)}
local UI = Polestar.UI
local P = UI.Picker
UI.ShowPicker()
P.SetView("browse")
P.SetCategory("Class")
P.Select(${JSON.stringify(id)})
P.Render()
stub.advance(0.5)
local tiles, texts = {}, {}
for _, t in ipairs(P.details.Rewards or {}) do
	if t:IsShown() then tiles[#tiles + 1] = { name = t.Name:IsShown() and t.Name:GetText() or false, id = t.psReward and t.psReward.item } end
end
for _, fs in ipairs(rawget(P.details, "ChoiceTexts") or {}) do
	if fs:IsShown() then texts[#texts + 1] = fs:GetText() end
end
local S = P.details.Scroll
local first = P.details.Rewards[1]
emit({ facts = P.detail.facts, reward = P.detail.reward, tiles = tiles, texts = texts,
	scroll = { content = rawget(S, "psContent"), view = rawget(S, "psView"), inChild = first ~= nil and first:GetParent() == S.Child } })`,
}).emitted[0];

test('several choice lines: a row each under "Choose one per row", the tiles side by side and the names together', () => {
	const out = details('test/rows', `{
		{ item = 226869, itemName = "Faceguard of Heroism", quality = 4, choice = true, group = 1 },
		{ item = 226860, itemName = "Crown of Heroism", quality = 4, choice = true, group = 1 },
		{ item = 226865, itemName = "Wristguards of Heroism", quality = 3, choice = true, group = 2 },
		{ item = 226863, itemName = "Bracers of Heroism", quality = 3, choice = true, group = 2 },
	}`);
	assert.deepEqual(out.facts[0], ['Choose one per row', 'Faceguard of Heroism or Crown of Heroism; Wristguards of Heroism or Bracers of Heroism']);
	assert.deepEqual(out.reward.map((r) => [r.id, r.row]), [[226869, 1], [226860, 1], [226865, 2], [226863, 2]]);
	assert.deepEqual(out.tiles, [{ name: false, id: 226869 }, { name: false, id: 226860 }, { name: false, id: 226865 }, { name: false, id: 226863 }], 'icon tiles, no name each');
	assert.deepEqual(out.texts, ['Faceguard of Heroism or Crown of Heroism', 'Wristguards of Heroism or Bracers of Heroism']);
});

test('one choice line (no group) stays one "Choose one" list of named tiles, and given items stay under "Reward"', () => {
	const out = details('test/one', `{
		{ item = 7133, itemName = "Brutal Hauberk", quality = 2 },
		{ item = 15108, itemName = "Orb of Dar'Orahil", quality = 2, choice = true },
		{ item = 15106, itemName = "Staff of Dar'Orahil", quality = 2, choice = true },
		{ item = 15107, itemName = "Orb of Noh'Orahil", quality = 2, choice = true },
	}`);
	assert.deepEqual(out.facts.slice(0, 2), [['Reward', 'Brutal Hauberk'], ['Choose one', "Orb of Dar'Orahil, Staff of Dar'Orahil, Orb of Noh'Orahil"]]);
	assert.deepEqual(out.tiles.map((t) => t.name), ['Brutal Hauberk', "Orb of Dar'Orahil", "Staff of Dar'Orahil", "Orb of Noh'Orahil"]);
	assert.ok(out.reward.every((r) => r.row === undefined), 'no rows');
	assert.equal(Object.keys(out.texts).length, 0, 'no row texts');
});

test('a reward list taller than the pane scrolls with the facts above the buttons, as the pitch does', () => {
	const many = Array.from({ length: 24 }, (_, i) => `{ item = ${7100 + i}, itemName = "Piece ${i + 1}" }`).join(', ');
	const tall = details('test/tall', `{ ${many} }`);
	assert.equal(tall.scroll.inChild, true, 'the tiles are in the scroll\'s content');
	assert.ok(tall.scroll.content > tall.scroll.view, `content ${tall.scroll.content} past the view ${tall.scroll.view}: it scrolls`);
	const short = details('test/short', '{ { item = 7133, itemName = "Brutal Hauberk" } }');
	assert.ok(short.scroll.content <= short.scroll.view, `a short card fits (${short.scroll.content} of ${short.scroll.view})`);
});
