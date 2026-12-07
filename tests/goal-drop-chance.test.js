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

test('the line under a collect goal says how often its item drops; the goal line and its count stay as they are', () => {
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
		local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) or false end
		emit(UI.GoalDropChance(goal) or false)
		emit(plain(UI.GoalLine(goal)):find("%", 1, true) ~= nil)
		emit(plain(UI.GoalSubline(goal)))
		goal.spots, goal.spread = 39, true
		emit(plain(UI.GoalSubline(goal)))
		Polestar.Set("ui.goalDropChance", false)
		emit(UI.GoalDropChance(goal) or false)
		emit(plain(UI.GoalSubline(goal)))
		goal.status = "done"
		Polestar.Set("ui.goalDropChance", true)
		emit(UI.GoalDropChance(goal) or false)
		`,
	}).emitted;
	assert.deepEqual(out, ['20%', false, 'Drop chance 20%', 'Found all over this area: 39 spots  ·  drops 20%', false, 'Found all over this area: 39 spots', false]);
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
		local sub, chance = UI.GoalSubline(reading), UI.GoalDropChance(reading)
		goal.status = "done"
		emit({ quest = reading.quest, chance = chance, sub = sub and plain(sub) or false, done = UI.GoalDropChance(UI.ReadingGoal(view, goal)) or false })`,
	}).emitted[0];
	assert.equal(out.quest, 77);
	assert.equal(out.chance, '20%', "the goal's own mob's chance, not the range over every dropper");
	assert.match(out.sub, /20%/);
	assert.equal(out.done, false, 'no chance once the item is in');
});
