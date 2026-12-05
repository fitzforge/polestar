'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// The guide window's collect goal ends in its item's drop chance (UI.GoalDropChance):
// the goal's own mob first, else the range over droppers the data places.
test("DropChanceRange: the goal's own mob, else the range over placed droppers", () => {
	const fixture = require('node:path').join(__dirname, 'fixtures', 'questdb', 'expected');
	const f = (n) => JSON.stringify(require('node:path').join(fixture, n).replace(/\\/g, '/'));
	const out = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/LuaChunks.lua', 'Quests/QuestDB.lua'] }],
		script: `
		local Q = Polestar.QuestDB
		dofile(${f('Items.lua')})
		dofile(${f('Npcs.lua')})
		Q.SetMeta({})
		Q.IsRunning = function() return true end
		-- Item 750 (Tough Wolf Meat): Young Wolf 299 at 80%, placed; two more, one placed at 5%, one never placed at 100%.
		local function npc(id, placed)
			local fields = { "'Mob " .. id, "1", "0", "1" }
			if placed then fields[5], fields[6], fields[7] = "45.3", "30.3", "11" end
			Q.AddChunk("npcs", id, id, string.char(10) .. id .. string.char(9) .. table.concat(fields, ";") .. string.char(10))
		end
		npc(901001, true); npc(901002, false)
		Q.AddChunk("items", 901000, 901000, string.char(10) .. "901000" .. string.char(9) .. "'Pelt;3;299;80;901001;5;901002;100;0" .. string.char(10))
		emit({ one = { Q.DropChanceRange(750) }, range = { Q.DropChanceRange(901000) }, own = { Q.DropChanceRange(901000, 901001) },
			texts = { Q.ChanceText(20), Q.ChanceText(5, 80), Q.ChanceText(0.25), Q.ChanceText(4.5, 4.5) } })
		`,
	}).emitted;
	assert.deepEqual(out[0], { one: [80, 80], range: [5, 80], own: [5, 5], texts: ['20%', '5–80%', '0.25%', '4.5%'] });
});

test('the goal line puts the drop chance in front of its count', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
		local Q, UI = Polestar.QuestDB, Polestar.UI
		Q.SetMeta({})
		Q.IsRunning = function() return true end
		Q.AddChunk("npcs", 299, 299, string.char(10) .. "299" .. string.char(9) .. "'Young Wolf;1429;0;1;45.3;30.3;11" .. string.char(10))
		Q.AddChunk("items", 750, 750, string.char(10) .. "750" .. string.char(9) .. "'Tough Wolf Meat;1;299;20;0" .. string.char(10))
		local goal = { t = "collect", item = 750, quest = 33, text = "Tough Wolf Meat", status = "active", progress = { cur = 3, max = 8 } }
		local function plain(s) return (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
		emit(UI.GoalDropChance(goal) or false)
		emit(plain(UI.GoalLine(goal)):find("20% · 3/8", 1, true) ~= nil)
		emit(plain(UI.GoalLine(goal, nil, nil, true)):sub(-5) == "  20%")
		Polestar.Set("ui.goalDropChance", false)
		emit(UI.GoalDropChance(goal) or false)
		goal.status = "done"
		Polestar.Set("ui.goalDropChance", true)
		emit(plain(UI.GoalLine(goal)):find("%", 1, true) ~= nil)
		`,
	}).emitted;
	assert.deepEqual(out, ['20%', true, true, false, false]);
});

const SETUP = `
local Q, UI = Polestar.QuestDB, Polestar.UI
Q.SetMeta({})
Q.IsRunning = function() return true end
local function npc(id) Q.AddChunk("npcs", id, id, string.char(10) .. id .. string.char(9) .. "'Mob " .. id .. ";1429;0;1;45.3;30.3;11" .. string.char(10)) end
npc(299); npc(300); npc(301)
-- Item 750: 299 at 20%, 300 at 40%, 301 at 90% (all placed).
Q.AddChunk("items", 750, 750, string.char(10) .. "750" .. string.char(9) .. "'Tough Wolf Meat;3;299;20;300;40;301;90;0" .. string.char(10))
local function plain(s) return (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
`;

test('a goal naming two mobs shows the range over those two, not over every dropper', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
		local function goal(extra)
			local g = { t = "collect", item = 750, quest = 33, text = "Tough Wolf Meat", status = "active" }
			for k, v in pairs(extra) do g[k] = v end
			return g
		end
		emit({
			both = UI.GoalDropChance(goal({ fromId = 299, fromAlsoId = 300 })),
			one = UI.GoalDropChance(goal({ fromId = 299 })),
			unlisted = UI.GoalDropChance(goal({ fromId = 299, fromAlsoId = 12345 })),
			all = UI.GoalDropChance(goal({})),
		})`,
	}).emitted[0];
	assert.deepEqual(out, { both: '20–40%', one: '20%', unlisted: '20%', all: '20–90%' });
});

test('an item-starter collect row ("Kill X for its item") shows its mob\'s chance until the item is in the bags', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
		local accept = { quest = 77, subject = "Head of Shadumbra", note = "Starts a quest" }
		local view = { goals = { [5] = accept } }
		local goal = { t = "collect", item = 750, text = "Kill Shadumbra", fromId = 299, starterOf = 5, status = "active", progress = { cur = 0, max = 3 } }
		local reading = UI.ReadingGoal(view, goal)
		local line = plain(UI.GoalLine(reading))
		goal.status = "done"
		emit({ quest = reading.quest, chance = UI.GoalDropChance(reading), line = line, done = plain(UI.GoalLine(UI.ReadingGoal(view, goal))) })`,
	}).emitted[0];
	assert.equal(out.quest, 77);
	assert.equal(out.chance, '20%', "the goal's own mob's chance, not the range over every dropper");
	assert.match(out.line, /20% · 0\/3$/);
	assert.doesNotMatch(out.done, /%/, 'no chance once the item is in');
});

// UI.FitCounts keeps a count whole; the chance in front of it ("20% · 3/8") goes with it, never ending a line alone.
test('a narrow row moves the drop chance with its count to the next line', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
		-- A font string that wraps at WIDTH visible characters, at spaces.
		local WIDTH = 20
		local function fake()
			local fs = { text = "" }
			function fs:SetText(t) self.text = t end
			function fs:GetText() return self.text end
			function fs:GetLineHeight() return 10 end
			function fs:GetStringHeight()
				local lines, n = 1, 0
				local vis = self.text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
				for word, sep in vis:gmatch("([^ \\n]*)([ \\n]?)") do
					if n > 0 and n + #word > WIDTH then lines, n = lines + 1, 0 end
					n = n + #word + (sep == " " and 1 or 0)
					if sep == "\\n" then lines, n = lines + 1, 0 end
				end
				return lines * 10
			end
			return fs
		end
		local goal = { t = "collect", item = 750, quest = 33, text = "Tough Wolf Meat", fromId = 299, status = "active", progress = { cur = 3, max = 8 } }
		local fs = fake()
		UI.SetCounted(fs, UI.GoalLine(goal))
		UI.FitCounts(fs)
		emit({ text = plain(fs:GetText()) })`,
	}).emitted[0];
	assert.equal(out.text, 'Tough Wolf Meat\n20% · 3/8');
});
