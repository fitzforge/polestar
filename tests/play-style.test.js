'use strict';
// Play styles (addon/Polestar/Core/Automation.lua): Guided (the defaults) and
// Free mode (accepting, turning in and the NPCs' chat left to the player), as
// Install's "How you play" page (UI/Welcome.lua) and the Questing page's
// Play style dropdown (Polestar_Options/QoL/Options.lua) pick them. Against
// the real addon and the fakes of tests/lua/.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const KEYS = ['behavior.autoAccept', 'behavior.autoTurnin', 'behavior.closeSkipped', 'qol.skipGossip', 'qol.stepGossip', 'qol.instantQuestText'];
const keys = `local keys = { ${KEYS.map((k) => JSON.stringify(k)).join(', ')} }
local function snap() local t = {} for _, k in ipairs(keys) do t[k] = Polestar.Get(k) end return t end
local function stored() local n = 0 for _, k in ipairs(keys) do if Polestar.GetStored(k) ~= nil then n = n + 1 end end return n end`;
const all = (v) => Object.fromEntries(KEYS.map((k) => [k, v]));

test('Free mode turns its six switches off, a switch changed after reads as the player\'s own, and Guided puts each back to its default', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `${keys}
local A = Polestar.Automation
local r = { start = A.StyleOf(), defaults = snap() }
A.ApplyStyle("free")
r.free, r.freeOf = snap(), A.StyleOf()
Polestar.Set("qol.skipGossip", true)
r.custom = A.StyleOf() or false
A.ApplyStyle(nil)
r.guided, r.guidedOf, r.stored = snap(), A.StyleOf(), stored()
emit(r)`,
	}).emitted;
	assert.equal(out.start, 'guided', 'the defaults are Guided');
	assert.deepEqual(out.defaults, all(true));
	assert.deepEqual(out.free, all(false));
	assert.equal(out.freeOf, 'free');
	assert.equal(out.custom, false, 'one switch back on matches no style');
	assert.deepEqual(out.guided, all(true));
	assert.equal(out.guidedOf, 'guided');
	assert.equal(out.stored, 0, 'Guided stores nothing: a later default still reaches the player');
});

test('Install Step 2 asks how you level; a Free Mode pick writes its settings, turns to Helpers and the last page starts Free Mode, not the guide', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `${keys}
local UI, Free = Polestar.UI, Polestar.Free
local toggled, started = 0, 0
Free.Toggle = function() toggled = toggled + 1 end
Polestar.Engine.StartGuide = function() started = started + 1 end
UI.Welcome.Show("playstyle")
stub.advance(0.5)
local F = UI.Welcome.frame
local r = { pages = {} }
r.title = select(4, UI.Welcome.Page())
local pk = F.Picks.playstyle
for _, c in ipairs(pk.cards) do
	if c:IsShown() then r.pages[#r.pages + 1] = c.Title:GetText() end
end
for _, c in ipairs(pk.cards) do
	if c.psPick == "free" then c:Click() end
end
r.settings = snap()
r.chosen = pk.cards[2].psSelected
F.Next:Click()
r.after = UI.Welcome.Page()
-- On to the last page; a switch on the way back on does not undo the pick.
Polestar.Set("behavior.autoAccept", true)
UI.Welcome.Show("playstyle")
pk.cards[2]:Click()
F.Next:Click()
F.Next:Click()
F.Next:Click()
F.Next:Click()
r.last = UI.Welcome.Page()
r.start, r.startShown = F.Start.Label:GetText(), F.Start:IsShown()
F.Start:Click()
r.closed, r.toggled, r.started = not F:IsShown(), toggled, started
-- A new showing starts with no pick and Guided settings: the last page offers Start playing again.
Polestar.Automation.ApplyStyle("guided")
UI.Welcome.Show("finish")
stub.advance(0.5)
r.again = F.Start.Label:GetText()
emit(r)`,
	}).emitted;
	assert.equal(out.title, 'How do you want to level?');
	assert.deepEqual(out.pages, ['Guided Routes', 'Free Mode']);
	assert.equal(out.chosen, true, 'the pick shows chosen');
	assert.equal(out.after, 'helpers', 'the pick turns to Helpers');
	assert.equal(out.last, 'finish');
	assert.deepEqual(out.settings, all(false));
	assert.equal(out.start, 'Start Free Mode');
	assert.equal(out.startShown, true);
	assert.equal(out.closed, true);
	assert.equal(out.toggled, 1, 'Start Free Mode turns Free Mode on');
	assert.equal(out.started, 0, 'and starts no guide');
	assert.notEqual(out.again, 'Start Free Mode');
});

test('Settings > Questing has the Play style dropdown: the style in use, Custom while none matches, a pick writes it, a reset leaves other pages alone', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: ['Polestar'],
		login: true,
		script: `${keys}
Polestar.UI.LoadOptions()
uistub.install()
local O = Polestar.UI.Options
Polestar.UI.ShowOptions()
O.Select("questing", "Quests")
local _, t = O.Grouped.Current()
local c
for _, sec in ipairs(t.sections) do
	for _, x in ipairs(sec.controls) do if x.label == "Play style" then c = x end end
end
local function labels() local o = {} for _, ch in ipairs(c.choices()) do o[#o + 1] = ch.label end return o end
local r = { found = c ~= nil }
r.get, r.choices = c.get(), labels()
Polestar.Set("qol.stepGossip", false)
r.custom, r.customChoices = c.get(), labels()
c.set("custom")
r.unchanged = Polestar.Get("qol.stepGossip")
c.set("free")
r.free, r.freeGet = snap(), c.get()
-- A reset (right-click, the section's or the page's) writes nothing through the row: the page's own switches go
-- back, the two homed on other pages stay, and Undo brings back the style it showed.
c.set(nil)
r.reset = snap()
for _, x in ipairs(O.AllControls()) do if x.label == "Play style" then O.ResetPage(x.page) end end
r.page, r.pageGet = snap(), c.get()
O.Undo()
r.undone, r.undoneGet = snap(), c.get()
emit(r)`,
	}).emitted;
	assert.equal(out.found, true);
	assert.equal(out.get, 'guided');
	assert.deepEqual(out.choices, ['Guided', 'Free mode']);
	assert.equal(out.custom, 'custom');
	assert.deepEqual(out.customChoices, ['Guided', 'Free mode', 'Custom']);
	assert.equal(out.unchanged, false, 'Custom writes nothing');
	assert.deepEqual(out.free, all(false));
	assert.equal(out.freeGet, 'free');
	assert.deepEqual(out.reset, all(false), 'its own reset writes nothing');
	assert.deepEqual(out.page, { ...all(true), 'behavior.closeSkipped': false, 'qol.instantQuestText': false }, 'Reset page leaves the other pages\' switches');
	assert.equal(out.pageGet, 'custom');
	assert.deepEqual(out.undone, all(false), 'Undo brings every switch back');
	assert.equal(out.undoneGet, 'free');
});
