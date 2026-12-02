'use strict';
// The guide menu's details (addon/Polestar/UI/Picker.lua) say under a leveling guide's levels where players start
// and finish it (UI.GuideRouteLine, Core/RouteLevels.lua from data/route-levels.json): "Tanaris 46-48" was read as
// "takes you from 46 to 48". What enough players' recordings show, else what the level model expects, one decimal,
// for the side that plays the guide; nothing for a guide neither knows. The gamepad's A selects a row into the same
// details. Against the real Core, Theme and UI and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'];
const snapshot = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-levels.json'), 'utf8'));

const A_TANARIS = 'forever/alliance/40-50/04-tanaris';
const H_TANARIS = 'forever/horde/40-50/04-tanaris';
const SHARED = 'forever/40-50/shendralas';
const NONE = 'test/leveling/no-route';

const guide = (id, title, faction, lo, hi) => `
uistub.guides[${JSON.stringify(id)}] = { id = ${JSON.stringify(id)}, pack = "guides", title = ${JSON.stringify(title)},
	faction = ${faction ? JSON.stringify(faction) : 'nil'}, minLevel = ${lo}, maxLevel = ${hi}, category = "Leveling", zone = 1446,
	zoneName = "Tanaris", author = "Polestar", version = 1,
	steps = { { title = "Step 1", goals = { { t = "note", text = "Step 1", status = "pending" } } } } }
table.insert(uistub.order, ${JSON.stringify(id)})`;

// The details' line for each guide, for a character of `faction`: { [id]: text | false } and what UI.GuideRouteLine says.
function lines(faction, ids, script = '') {
	const [out] = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		script: `uistub.install()
uistub.player.faction = ${JSON.stringify(faction)}
-- The stub client's Compat answers nil for what it does not model: the player's faction is uistub.player's.
Polestar.Compat.GetPlayerFaction = function() return uistub.player.faction end
stub.login()
${guide(A_TANARIS, 'Tanaris', 'Alliance', 46, 48)}
${guide(H_TANARIS, 'Tanaris', 'Horde', 47, 49)}
${guide(SHARED, "Shen'dralar", null, 45, 46)}
${guide(NONE, 'Nowhere', 'Alliance', 46, 48)}
${script}
local UI = Polestar.UI
local P = UI.Picker
UI.ShowPicker()
P.SetView("browse")
P.SetCategory("Leveling")
local out = {}
for _, id in ipairs(${JSON.stringify(ids).replace('[', '{').replace(/\]$/, '}')}) do
	P.Select(id)
	P.Render()
	local d = P.details
	out[id] = { shown = d.RouteLine:IsShown(), text = d.RouteLine:IsShown() and d.RouteLine:GetText() or false,
		levels = d.Chips[1]:IsShown() and d.Chips[1].Text:GetText() or false, line = UI.GuideRouteLine(uistub.guides[id]) or false }
end
emit(out)`,
	}).emitted;
	return out;
}

const one = (x) => x.toFixed(1);
// What the details say for guide `id` played by `faction`, from the snapshot.
function expected(faction, id) {
	const r = (snapshot.recorded || {})[faction]?.[id];
	if (r) return `From players' recordings: most start around ${one(r[0])} and finish around ${one(r[1])}.`;
	const [a, e] = snapshot.routes[faction][id];
	return `Expected from our route model: start around ${one(a)}, finish around ${one(e)}.`;
}

test('Tanaris (Alliance): under its Levels chip, where players start and finish it, one decimal', () => {
	const out = lines('Alliance', [A_TANARIS]);
	assert.match(out[A_TANARIS].levels, /^Levels 46.48$/);
	assert.equal(out[A_TANARIS].text, expected('Alliance', A_TANARIS));
	assert.equal(out[A_TANARIS].line, out[A_TANARIS].text);
});

test('a Horde guide reads the Horde levels; a guide both factions play reads the player\'s side', () => {
	const horde = lines('Horde', [H_TANARIS, SHARED]);
	assert.equal(horde[H_TANARIS].text, expected('Horde', H_TANARIS));
	assert.equal(horde[SHARED].text, expected('Horde', SHARED));
	const alliance = lines('Alliance', [SHARED]);
	assert.equal(alliance[SHARED].text, expected('Alliance', SHARED));
	assert.notEqual(alliance[SHARED].text, horde[SHARED].text, 'each side its own levels');
});

test('recorded levels lead; the model\'s are said as the model\'s where the recordings are too few', () => {
	const out = lines('Alliance', [A_TANARIS, SHARED], `
Polestar.RouteLevels.Alliance[${JSON.stringify(A_TANARIS)}] = { 46.28, 47.52, rec = { 46.73, 48.03, 12 } }
Polestar.RouteLevels.Alliance[${JSON.stringify(SHARED)}] = { 45.18, 45.46 }`);
	assert.equal(out[A_TANARIS].text, 'From players\' recordings: most start around 46.7 and finish around 48.0.', 'how many people is not said');
	assert.equal(out[SHARED].text, 'Expected from our route model: start around 45.2, finish around 45.5.');
});

test('a guide with no route levels shows no line', () => {
	const out = lines('Alliance', [NONE]);
	assert.match(out[NONE].levels, /^Levels 46.48$/);
	assert.equal(out[NONE].shown, false);
	assert.equal(out[NONE].line, false);
});
