'use strict';

// The Characters page's Leveling view: each character copies its XP tracker's finished levels into its account-wide
// snapshot (addon/Polestar/Alts/Snapshot.lua), Alts.Leveling lines them up as levels x characters, and the view
// (Alts/Leveling.lua) draws them as a grouped bar chart with a table under it.

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A level 18 Night Elf Mage resting in Darkshore.
const WORLD = `
local w = stub.world
w.class, w.className, w.race, w.raceName = "MAGE", "Mage", "NightElf", "Night Elf"
w.level, w.xp, w.xpMax = 18, 1000, 4000
w.zone, w.subzone = "Darkshore", ""
w.money = 1240
GetXPExhaustion = function() return nil end
IsResting = function() return true end
`;

const CORE = ['Core/Core.xml', 'Theme/Theme.xml', 'QoL/QoL.xml', 'Alts/Alts.xml'];
const UI = ['Core/Core.xml', 'Theme/Theme.xml', 'QoL/QoL.xml', 'UI/UI.xml', 'Alts/Alts.xml'];

function run({ files = CORE, ui = false, saved, script }) {
	return runAddon({
		stubs: ['stub_world.lua', ...(ui ? ['stub_ui.lua'] : [])],
		before: WORLD,
		addons: [{ name: 'Polestar', files }],
		saved: saved ? { Polestar: saved } : undefined,
		login: true,
		script: `Polestar.Engine.GetTabs = function() return {}, 0 end\n${script}`,
	}).emitted;
}

// Levels 15-17 saved before this version: 15 partial (the tracker started mid-level).
const OLD_SPLITS = `PolestarCharDB = { qol = { xp = { level = 18, splits = {
	[15] = { seconds = 300, xp = 1200, kills = 4, quests = 1, at = 100, partial = true },
	[16] = { seconds = 2400, xp = 9000, kills = 30, quests = 6, at = 200 },
	[17] = { seconds = 3000, xp = 9800, kills = 41, quests = 5, at = 300 },
} } } }`;

test('the first login copies every saved level into the snapshot, small: seconds, kills, quests, partial', () => {
	const [out] = run({
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
local e = PolestarDB.alts.chars[Polestar.Alts.Key()]
emit(e.splits)`,
	});
	assert.deepEqual(out, {
		15: { seconds: 300, kills: 4, quests: 1, partial: true },
		16: { seconds: 2400, kills: 30, quests: 6 },
		17: { seconds: 3000, kills: 41, quests: 5 },
	});
});

test('later writes follow the splits: a new or changed level is copied, an unchanged one kept, a dropped one removed', () => {
	const [out] = run({
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
local Alts = Polestar.Alts
local e = PolestarDB.alts.chars[Alts.Key()]
local kept = e.splits[16]
local s = Polestar.CharState().qol.xp.splits
s[18] = { seconds = 3600, xp = 10000, kills = 50, quests = 7 }
s[17].kills = 42
s[15] = nil
Alts.Write(true)
emit({ levels = e.splits, same = e.splits[16] == kept })`,
	});
	assert.deepEqual(out.levels, {
		16: { seconds: 2400, kills: 30, quests: 6 },
		17: { seconds: 3000, kills: 42, quests: 5 },
		18: { seconds: 3600, kills: 50, quests: 7 },
	});
	assert.equal(out.same, true);
});

test('leaving the world and logout leave the saved splits alone', () => {
	const [out] = run({
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
local stored = PolestarDB.alts.chars[Polestar.Alts.Key()].splits
Polestar.CharState().qol.xp.splits[17].seconds = 4000
stub.fire("PLAYER_LEAVING_WORLD")
local leaving = stored[17].seconds
stub.fire("PLAYER_LOGOUT")
emit({ leaving, stored[17].seconds })`,
	});
	assert.deepEqual(out, [3000, 3000]);
});

test('with the XP tracker off the snapshot holds no levels', () => {
	const [out] = run({
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
local Alts = Polestar.Alts
local before = PolestarDB.alts.chars[Alts.Key()].splits ~= nil
Polestar.Set("qol.xpTracker", false)
local off = PolestarDB.alts.chars[Alts.Key()].splits == nil
Polestar.Set("qol.xpTracker", true)
emit({ before = before, off = off, restored = PolestarDB.alts.chars[Alts.Key()].splits[15].partial })`,
	});
	assert.deepEqual(out, { before: true, off: true, restored: true });
});

test('Alts.Leveling: the levels any character saved, totals from each one\'s first level, the quickest whole level', () => {
	const [out] = run({
		script: `
local list = {
	{ key = "A", name = "Ana", splits = { [2] = { seconds = 300, kills = 5, quests = 1 }, [3] = { seconds = 600, kills = 9, quests = 2 } } },
	{ key = "B", name = "Bo" },
	{ key = "C", name = "Cy", splits = { [3] = { seconds = 400, kills = 7, quests = 2, partial = true }, [5] = { seconds = 900, kills = 12, quests = 3 } } },
	{ key = "D", name = "Di", splits = { [2] = { seconds = 200, kills = 4, quests = 1 }, [3] = { seconds = 700, kills = 9, quests = 2 } } },
}
local d = Polestar.Alts.Leveling(list)
local names = function(t) local o = {} for i, e in ipairs(t) do o[i] = e.name end return o end
emit({ chars = names(d.chars), missing = names(d.missing), levels = d.levels, totals = d.totals,
	fastest = d.fastest })`,
	});
	assert.deepEqual(out.chars, ['Ana', 'Cy', 'Di']);
	assert.deepEqual(out.missing, ['Bo']);
	assert.deepEqual(out.levels, [2, 3, 5]);
	assert.deepEqual(out.totals, [{ 2: 300, 3: 900 }, { 3: 400, 5: 1300 }, { 2: 200, 3: 900 }]);
	// Level 3: Cy's 400 is partial, so Ana's 600 is the quickest whole one; level 5 has one character only.
	assert.deepEqual(out.fastest, { 2: 3, 3: 1 });
});

// The playing character (levels 15-17) and two others: one with levels 16-18, one with none.
const ALTS = `
local now = Polestar.Compat.Now()
PolestarDB.alts.chars["Alt-Test Realm"] = { key = "Alt-Test Realm", name = "Alt", realm = "Test Realm", class = "WARRIOR", race = "Orc",
	level = 19, xp = 1, xpMax = 5000, seen = now - 60, splits = {
		[16] = { seconds = 1800, kills = 25, quests = 7 }, [17] = { seconds = 3300, kills = 40, quests = 4 }, [18] = { seconds = 3900, kills = 48, quests = 6 } } }
PolestarDB.alts.chars["Bare-Test Realm"] = { key = "Bare-Test Realm", name = "Bare", realm = "Test Realm", class = "PRIEST", level = 5, seen = now - 120 }
`;

test('the Leveling tab: one bar per character per level, the table under it, who has none named', () => {
	const [out] = run({
		files: UI,
		ui: true,
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
${ALTS}
Polestar.Set("alts.sort", "leveling")
Polestar.Fire("SHOW_ALTS")
local V, LV = Polestar.UI.AltsSection, Polestar.UI.AltsLeveling
local f = LV.frame
local levels, cells, legend = {}, {}, {}
for i, row in ipairs(f.rows) do
	levels[i] = tonumber(row.Level:GetText())
	cells[i] = { levels[i], { row.times[1]:GetText(), row.times[2]:GetText() } }
end
for i, item in ipairs(f.legend) do legend[i] = { item.Name:GetText(), item.Check:GetChecked() } end
local tabs = {}
for _, b in ipairs(PolestarPicker.tabButtons) do if b:IsShown() then tabs[#tabs + 1] = b.psKey end end
emit({ tabs = tabs, rowShown = V.rows[1] ~= nil and V.rows[1]:IsShown() or false, levels = levels, bars = #f.bars,
	counts = LV.frame.rows[2].subs[2]:GetText(), note = LV.frame.Note:GetText(),
	cells = cells, range = f.Range:GetText(), legend = legend })`,
	});
	assert.deepEqual(out.tabs, ['seen', 'rested', 'level', 'leveling']);
	assert.equal(out.rowShown, false, 'the character rows give way to the chart');
	assert.deepEqual(out.levels, [15, 16, 17, 18]);
	assert.equal(out.bars, 6, 'Testchar 15-17, Alt 16-18');
	assert.equal(out.range, 'Levels 15\u201318');
	assert.equal(out.counts, '25 kills · 7 quests');
	assert.match(out.note, /No levels saved: Bare\./);
	assert.match(out.note, /\* partial/);
	assert.deepEqual(out.legend, [['Testchar', true], ['Alt', true]]);
	assert.deepEqual(out.cells, [
		[15, ['5m *', '\u2013']],
		[16, ['40m', '30m']],
		[17, ['50m', '55m']],
		[18, ['\u2013', '1h 05m']],
	]);
});

test('hovering a bar names the character, level, time, kills, quests and total; a partial level says so', () => {
	const [out] = run({
		files: UI,
		ui: true,
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
${ALTS}
Polestar.Set("alts.sort", "leveling")
Polestar.Fire("SHOW_ALTS")
local LV = Polestar.UI.AltsLeveling
local out = {}
-- Bars go level by level: Testchar's 15 (partial), then Testchar's 16 and Alt's 16.
for _, i in ipairs({ 1, 2 }) do
	local frame = LV.frame.bars[i]
	stub.RunScript(frame, "OnEnter")
	local lines = {}
	for j, l in ipairs(GameTooltip.lines) do lines[j] = (l:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
	out[#out + 1] = lines
	stub.RunScript(frame, "OnLeave")
end
emit(out)`,
	});
	assert.deepEqual(out[0], ['Testchar', 'Level 15 (partial)', 'Time | 5m', 'Kills | 4', 'Quests | 1', 'Recorded total | 5m']);
	assert.deepEqual(out[1], ['Testchar', 'Level 16', 'Time | 40m', 'Kills | 30', 'Quests | 6', 'Recorded total | 45m']);
});

test('Total time draws a line per character through its totals in place of the bars', () => {
	const [out] = run({
		files: UI,
		ui: true,
		saved: OLD_SPLITS,
		script: `
stub.advance(6)
${ALTS}
PolestarDB.alts.chars["Alt-Test Realm"].splits[17] = nil
Polestar.Set("alts.sort", "leveling")
Polestar.Fire("SHOW_ALTS")
local f = Polestar.UI.AltsLeveling.frame
local before = { #f.lines, f.bars[1].Fill:IsShown() }
f.Totals:SetChecked(true)
stub.RunScript(f.Totals, "OnClick")
emit({ before = before, after = { #f.lines, f.bars[1].Fill:IsShown() } })`,
	});
	assert.deepEqual(out.before, [0, true]);
	// Only Testchar's two segments: Alt has a gap between 16 and 18.
	assert.deepEqual(out.after, [2, false]);
});

test('many levels page sideways; four characters fit at once and a filter change swaps columns', () => {
	const [out] = run({
		files: UI,
		ui: true,
		script: `
stub.advance(6)
local now = Polestar.Compat.Now()
for c = 1, 8 do
	local splits = {}
	for lvl = 1, 40 do splits[lvl] = { seconds = 60 * lvl + c, kills = lvl, quests = 1 } end
	PolestarDB.alts.chars["C" .. c] = { key = "C" .. c, name = "C" .. c, class = "ROGUE", level = 41, seen = now - c, splits = splits }
end
Polestar.Set("alts.sort", "leveling")
Polestar.Fire("SHOW_ALTS")
local f = Polestar.UI.AltsLeveling.frame
local first = { levels = #f.rows, firstLevel = tonumber(f.rows[1].Level:GetText()), columns = #f.Head.names, legend = #f.legend }
stub.RunScript(f.Next, "OnClick")
local paged = tonumber(f.rows[1].Level:GetText())
local capped = not f.legend[7]:IsEnabled()
stub.RunScript(f.legend[2], "OnClick")
stub.RunScript(f.legend[7], "OnClick")
emit({ first = first, paged = paged, capped = capped, columns = #f.Head.names, ticked7 = f.legend[7].Check:GetChecked() })`,
	});
	assert.ok(out.first.levels >= 1 && out.first.levels < 40, `a page of levels, not all 40 (${out.first.levels})`);
	assert.equal(out.first.firstLevel, 1);
	assert.equal(out.first.columns, 4);
	assert.equal(out.first.legend, 8);
	assert.equal(out.paged, 1 + out.first.levels, 'the next page starts after the last level shown');
	assert.equal(out.capped, true);
	assert.equal(out.columns, 4);
	assert.equal(out.ticked7, true);
});

test('no character with a level saved: a note in place of the chart', () => {
	const [out] = run({
		files: UI,
		ui: true,
		script: `
stub.advance(6)
Polestar.Set("alts.sort", "leveling")
Polestar.Fire("SHOW_ALTS")
local f = Polestar.UI.AltsLeveling.frame
emit({ empty = f.Empty:IsShown(), note = f.Note:GetText() })`,
	});
	assert.deepEqual(out, { empty: true, note: 'No levels saved: Testchar.' });
});
