'use strict';
// A profession guide's specialisation choice (docs/GUIDE_FORMAT.md, "Specialisations"; Core/KindCraft.lua's
// `choice`, UI/GuideFrameKindCraft.lua's "choice" region): the step's title, "Pick one way", a row per
// specialisation with its own icon, its name and what it gives, a small Guide me to its giver, the way of not
// choosing yet, and the note on how lasting the pick is, once. A click on a row picks it and the route forks.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SPECS = '{ 9787, 9788 }';
const GUIDE = `{ id = "test/smith", pack = "test", title = "Blacksmithing 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Blacksmithing", skillLine = 164, from = 200, to = 300 } },
	steps = {
		{ title = "Choose your specialisation", section = 1,
			when = { { k = "knows", neg = true, spell = 9788 }, { k = "knows", neg = true, spell = 9787 } },
			goals = {
				{ t = "spec", spell = 9788, spellName = "Armorsmith", specs = ${SPECS}, npc = 5164, npcName = "Grumnus Steelshaper", map = 1429, x = 49.4, y = 43.2,
					either = true, note = "Plate armour recipes, best for tanks" },
				{ t = "spec", spell = 9787, spellName = "Weaponsmith", specs = ${SPECS}, npc = 11146, npcName = "Ironus Coldsteel", map = 1429, x = 49.9, y = 43.5,
					either = true, note = "Weapon recipes, then an axe, hammer or sword master" },
				{ t = "task", text = "Not now", either = true },
				{ t = "note", text = "Its quest makes it final; only unlearning Blacksmithing undoes it." } } },
		{ title = "Accept The Art of the Armorsmith", section = 1, when = { { k = "spec", spell = 9788, specs = ${SPECS} } },
			goals = { { t = "task", text = "Armorsmith work" } } },
		{ title = "Accept The Way of the Weaponsmith", section = 1, when = { { k = "spec", spell = 9787, specs = ${SPECS} } },
			goals = { { t = "task", text = "Weaponsmith work" } } },
		{ title = "Everyone", section = 1, goals = { { t = "task", text = "Go on" } } },
	} }`;

// `atlas`: with Polestar_Skins' Atlas skin and layout loaded (tests/layout-atlas.test.js loads them the same way).
const ATLAS = { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] };
const run = (body, guide = GUIDE, atlas = false) => runAddon({ stubs: ['stub_world.lua'], addons: atlas ? ['Polestar', ATLAS] : ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(40)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 12, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${guide})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.SpellIcon = function(id) return "Interface/Icons/spell_" .. tostring(id) end
C.GetSkillRank = function(line) if line == 164 or line == "Blacksmithing" or line == 165 or line == "Leatherworking" then return 210, 300 end return nil end
local E = Polestar.Engine
E.SetGuide("test/smith")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
local function rows()
	local f, out = GF.RegionFrame("choice"), {}
	for _, r in ipairs(f and f.List or {}) do
		if r:IsShown() then
			if rawget(r, "psMeasure") then out[#out + 1] = { line = plain(r.Text:GetText()) }
			else
				local b, dot = rawget(r, "psButton"), rawget(r, "psDot")
				out[#out + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false,
					on = dot and dot:IsShown() or false, button = b and b:IsShown() and (b.Label:IsShown() and b.Label:GetText() or "glyph") or false,
					spellIcon = r.Icon:GetTexture() == (C.SpellIcon and C.SpellIcon(9788)) or r.Icon:GetTexture() == (C.SpellIcon and C.SpellIcon(9787)) }
			end
		end
	end
	return out
end
${body}` }).emitted[0];

test('the choice step: title, Pick one way, a row per specialisation with what it gives, Not now, the note once', () => {
	const out = run(`Polestar.Set("ui.width", 480); stub.advance(0.5); GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("choice")
local skip = f and f.List[5]
emit({ shown = f and f:IsShown() or false, rows = rows(), person = GF.parts.person:IsShown(),
	skipIcon = skip and tostring(skip.Icon:GetTexture()) or false, skipDot = skip and rawget(skip, "psDot") and skip.psDot:IsShown() or false })`);
	assert.equal(out.shown, true);
	assert.equal(out.person, false, 'the region stands for every goal of the step');
	assert.deepEqual(out.rows.map((r) => r.text || r.line), ['Choose your specialisation', 'Pick one way', 'Armorsmith', 'Weaponsmith', 'Not now', 'Its quest makes it final; only unlearning Blacksmithing undoes it.']);
	assert.deepEqual(out.rows[2], { text: 'Armorsmith', sub: 'Plate armour recipes, best for tanks', on: false, button: 'Guide me', spellIcon: true },
		'the label is the name; the sub-line what it gives; the spec\'s own icon; a Guide me on the row');
	assert.equal(out.rows[3].button, 'Guide me', 'every option row has its Guide me');
	assert.equal(out.rows[4].button, false, 'Not now has no Guide me');
	assert.equal(out.rows[4].spellIcon, false);
	assert.match(out.skipIcon, /skip$/, 'Not now wears the header Skip\'s glyph');
	assert.equal(out.skipDot, false, 'and no radio mark');
});

// (The stub measures text wider than the client: what gives way at 480 here gives way nearer 340 in the game; the
// renders judge the real widths.)
test('in a narrow window the options\' Guide me give way to their glyph alike, never pushing a row past two lines', () => {
	const out = run(`Polestar.Set("ui.width", 340); stub.advance(0.5); GF.Layout(); stub.advance(1)
local lines = {}
for _, r in ipairs(GF.RegionFrame("choice").List) do
	if r:IsShown() and not rawget(r, "psMeasure") then lines[#lines + 1] = r.Text:GetNumLines() end
end
emit({ rows = rows(), lines = lines })`);
	assert.deepEqual(out.rows.filter((r) => r.button).map((r) => r.button), ['glyph', 'glyph'], 'both give way, alike');
	for (const n of out.lines) assert.ok(n <= 2, `two lines max (${n})`);
});

test('a click on a row picks it: the route forks to its steps, and the pick is kept per character', () => {
	const out = run(`GF.Layout(); stub.advance(1)
GF.RegionFrame("choice").List[4]:Click()
stub.advance(0.5)
local live, state, weapon = E.GetLiveStep(), E.GetStepView(1).goals[2].specState or false, E.Applies(3)
E.Goto(1); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit({ live = live, state = state, weapon = weapon, rows = rows() })`);
	assert.deepEqual({ state: out.state, live: out.live, weapon: out.weapon }, { state: 'picked', live: 3, weapon: true },
		'Weaponsmith picked: the armorsmith\'s step passes, the weaponsmith\'s is next');
	assert.equal(out.rows[3].on, true, 'the pick wears the dot');
});

test('a specialisation named after its profession is said without it: the skill line names Leatherworking once', () => {
	const LW = '{ 10656, 10658, 10660 }';
	const guide = GUIDE.replace(/Blacksmithing/g, 'Leatherworking').replace('skillLine = 164', 'skillLine = 165').replace(/\{ 9787, 9788 \}/g, LW)
		.replace(/spell = 9788, spellName = "Armorsmith"/, 'spell = 10656, spellName = "Dragonscale Leatherworking"')
		.replace(/spell = 9787, spellName = "Weaponsmith"/, 'spell = 10658, spellName = "Elemental Leatherworking"')
		.replace(/spell = 9788/g, 'spell = 10656').replace(/spell = 9787/g, 'spell = 10658');
	const out = run(`GF.Layout(); stub.advance(1)
emit({ rows = rows() })`, guide);
	assert.deepEqual(out.rows.filter((r) => r.spellIcon !== undefined && r.sub).map((r) => r.text), ['Dragonscale', 'Elemental']);
});

test('before a pick the choice leads the arrow nowhere on its own; a row\'s Guide me aims at its giver', () => {
	const out = run(`GF.Layout(); stub.advance(1)
local before = E.GetWaypoint() and true or false
local r = GF.RegionFrame("choice").List[3]
r.psButton:Click()
stub.advance(0.5)
local wp = E.GetWaypoint()
emit({ before = before, after = wp and wp.map or false })`);
	assert.equal(out.before, false, 'no option is the guide\'s way until the player picks one');
	assert.equal(out.after, 1429, 'Guide me leads to Grumnus Steelshaper');
});

test('in Atlas the note is said once, under the choice: never again on the card of notes and optional goals', () => {
	const out = run(`Polestar.Theme.SetLayout("atlas")
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(1); GF.Layout(); stub.advance(1)
local notes = {}
local opt = PolestarGuideFrameCards and PolestarGuideFrameCards.opt
for _, fs in ipairs(opt and opt:IsShown() and opt.Notes or {}) do if fs:IsShown() then notes[#notes + 1] = fs:GetText() end end
emit({ rows = rows(), notes = #notes, first = notes[1] or false })`, GUIDE, true);
	assert.ok(out.rows.some((r) => r.line === 'Its quest makes it final; only unlearning Blacksmithing undoes it.'), 'under the choice');
	assert.deepEqual({ notes: out.notes, first: out.first }, { notes: 0, first: false }, 'not on the card of notes');
});
