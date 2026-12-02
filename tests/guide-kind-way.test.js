'use strict';
// A guide's choice of ways (docs/GUIDE_FORMAT.md, "Ways"; Core/KindCraft.lua's `choice`, UI/GuideFrameKindCraft.lua's
// "choice" region) in a profession guide's window: the step's title, "Pick one way", a row per way with its item's
// icon, its label and its line, no Guide me (a way has no giver), and the note once; a click on a row (or A on it
// with the gamepad) picks it and the route goes down that way. In the standard, compact and Atlas windows.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const GUIDE = `{ id = "test/cooking", pack = "test", title = "Cooking 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	kind = "profession",
	sections = { { skill = "Cooking", skillLine = 185, from = 1, to = 50 }, { skill = "Cooking", skillLine = 185, from = 1, to = 50 } },
	steps = {
		{ title = "How do you get your ingredients?",
			goals = {
				{ t = "way", way = "meat", text = "Cook what you kill", item = 769, either = true, note = "From the beasts on your route" },
				{ t = "way", way = "fish", text = "Fish or buy them", item = 6291, either = true, note = "From the water or the Auction House" },
				{ t = "note", text = "Switch any time: pick the other way on this step." } } },
		{ title = "Get meat", section = 1, when = { { k = "way", way = "meat" } }, goals = { { t = "task", text = "Meat" } } },
		{ title = "Get fish", section = 2, when = { { k = "way", way = "fish" } }, goals = { { t = "task", text = "Fish" } } },
		{ title = "Train Journeyman Cooking", section = 2, goals = { { t = "task", text = "Journeyman" } } },
	} }`;

const ATLAS = { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] };
const run = (body, { atlas = false, pad = false } = {}) => runAddon({ stubs: ['stub_world.lua', ...(pad ? ['stub_gamepad.lua'] : [])], addons: atlas ? ['Polestar', ATLAS] : ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(20)
w.itemInfo[769] = { name = "Chunk of Boar Meat", icon = "meat" }
w.itemInfo[6291] = { name = "Raw Brilliant Smallfish", icon = "fish" }
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 13, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${GUIDE})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.GetSkillRank = function(line) if line == 185 or line == "Cooking" then return 10, 75 end return nil end
local E = Polestar.Engine
E.SetGuide("test/cooking")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
local function rows()
	local f, out = GF.RegionFrame("choice"), {}
	for _, r in ipairs(f and f:IsShown() and f.List or {}) do
		if r:IsShown() then
			if rawget(r, "psMeasure") then out[#out + 1] = { line = plain(r.Text:GetText()) }
			else
				local b, dot = rawget(r, "psButton"), rawget(r, "psDot")
				out[#out + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false,
					on = dot and dot:IsShown() or false, button = b and b:IsShown() or false, icon = tostring(r.Icon:GetTexture() or "") }
			end
		end
	end
	return out
end
${body}` }).emitted;

test('the choice step: title, Pick one way, a row per way with its item\'s icon, label and line, the note once', () => {
	const [out] = run(`GF.Layout(); stub.advance(1)
emit({ rows = rows(), waypoint = E.GetWaypoint() and true or false })`);
	assert.deepEqual(out.rows.map((r) => r.text || r.line), ['How do you get your ingredients?', 'Pick one way', 'Cook what you kill', 'Fish or buy them', 'Switch any time: pick the other way on this step.']);
	assert.deepEqual(out.rows[2], { text: 'Cook what you kill', sub: 'From the beasts on your route', on: false, button: false, icon: 'meat' }, 'its item\'s icon, no Guide me: a way has no giver');
	assert.equal(out.rows[3].icon, 'fish');
	assert.equal(out.waypoint, false, 'no way is the guide\'s until the player picks one');
});

test('a click on a row picks it: the route goes down that way; back on the step the pick wears the dot and the other can be clicked', () => {
	const [picked, switched] = run(`GF.Layout(); stub.advance(1)
GF.RegionFrame("choice").List[4]:Click()
stub.advance(0.5)
local live = E.GetLiveStep()
E.Goto(1); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit({ live = live, rows = rows() })
GF.RegionFrame("choice").List[3]:Click()
stub.advance(0.5)
emit({ live = E.GetLiveStep() })`);
	assert.equal(picked.live, 3, 'fish: its steps');
	assert.deepEqual(picked.rows.filter((r) => r.on).map((r) => r.text), ['Fish or buy them'], 'the pick wears the dot');
	assert.equal(switched.live, 2, 'switched from the step: the meat way');
});

test('compact: the title and the way rows, no lines under them; a click still picks', () => {
	const [out] = run(`Polestar.Set("ui.compact", true); stub.advance(0.5); GF.Layout(); stub.advance(1)
local list = rows()
for _, r in ipairs(GF.RegionFrame("choice").List) do if r:IsShown() and r.Text:GetText() == "Cook what you kill" then r:Click() end end
stub.advance(0.5)
emit({ rows = list, live = E.GetLiveStep() })`);
	assert.deepEqual(out.rows.map((r) => r.text || r.line), ['How do you get your ingredients?', 'Cook what you kill', 'Fish or buy them']);
	assert.ok(out.rows.every((r) => r.sub === false));
	assert.equal(out.live, 2);
});

test('Atlas: the rows in the window, the note once under the choice and never on the card of notes', () => {
	const [out] = run(`Polestar.Theme.SetLayout("atlas")
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(1); GF.Layout(); stub.advance(1)
local notes = {}
local opt = PolestarGuideFrameCards and PolestarGuideFrameCards.opt
for _, fs in ipairs(opt and opt:IsShown() and opt.Notes or {}) do if fs:IsShown() then notes[#notes + 1] = fs:GetText() end end
emit({ rows = rows(), notes = #notes })`, { atlas: true });
	assert.deepEqual(out.rows.map((r) => r.text || r.line), ['How do you get your ingredients?', 'Pick one way', 'Cook what you kill', 'Fish or buy them', 'Switch any time: pick the other way on this step.']);
	assert.equal(out.notes, 0);
});

test('gamepad: in focus mode A on a way\'s row picks it', () => {
	const [out] = run(`GF.Layout(); stub.advance(1)
Polestar.Set("gamepad.withMouse", true)
local G = Polestar.Gamepad
G.StartFocus()
local seen = {}
for _ = 1, 8 do
	local f = G.Focused(PolestarGuideFrame)
	local text = f and rawget(f, "Text") and f.Text:GetText()
	seen[#seen + 1] = text or "?"
	if text == "Fish or buy them" then break end
	stub.press("PADDDOWN")
end
stub.press("PAD1")
stub.advance(0.5)
emit({ focusing = G.IsFocusing(), last = seen[#seen], live = E.GetLiveStep(), pick = E.GetStepView(1).goals[2].wayState or "none" })`, { pad: true });
	assert.deepEqual(out, { focusing: true, last: 'Fish or buy them', live: 3, pick: 'picked' });
});

test('no "Next step:" under the choice while no way is picked: the steps after it wait for the pick', () => {
	const after = 'local a = GF.parts.after; return { shown = a:IsShown() and true or false, text = plain(a.Text:GetText()) or "" }';
	const [open, picked] = run(`GF.Layout(); stub.advance(1)
local function foot() ${after} end
emit(foot())
GF.RegionFrame("choice").List[3]:Click()
stub.advance(0.5)
E.Goto(1); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit(foot())`);
	assert.deepEqual(open, { shown: false, text: '' }, 'never "Next step: Train Journeyman Cooking", as if the choice could be passed by');
	assert.deepEqual(picked, { shown: true, text: 'Next step: Get meat' }, 'once picked, the way\'s next step');
});
