'use strict';
// #5218: Fire Plume Forged needs 2 Thorium Bars that the quest does not give; they were only in the step's note,
// so a player following the arrow reached Fire Plume Ridge's lava lake without them. The Codex's `bring` (from our
// public mechanics) makes them a goal of Lookup's quest step, before the work, counted in the bags.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('#5218: a quest\'s step gets the items it needs but does not give as goals before its work', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "Orc", "Orc", "Horde"
w.moveTo(1446, 51.0, 28.0)
local NPCS = {
	[5411] = { id = 5411, name = "Krinkle Goodsteel", faction = "AH", spawns = { { map = 1446, x = 51.4, y = 28.7 } } },
	[11057] = { id = 11057, name = "Apothecary Dithers", faction = "H", spawns = { { map = 1420, x = 83.2, y = 69.3 } } },
}
local QUEST = { id = 5802, title = "Fire Plume Forged", level = 57, minLevel = 55,
	start = { npc = { 5411 }, object = {}, item = {} }, ["end"] = { npc = { 11057 }, object = {} },
	objectives = { { type = "item", id = 14645, count = 1, text = "Unfinished Skeleton Key" } }, pre = {}, preAny = {},
	bring = { { item = 12359, count = 2 } } }
local C = Polestar.Codex
C.Ready = function() return true end
C.Quest = function(id) return id == 5802 and QUEST or nil end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end
local step = Polestar.Lookup.QuestStep(QUEST, { map = 1446, x = 51.0, y = 28.0 })
local out = {}
for i, g in ipairs(step.goals) do out[i] = { t = g.t, item = g.item or 0, count = g.count or 0, quest = g.quest or 0 } end
emit(out)`,
	}).emitted;
	const goals = Object.values(out);
	const bars = goals.findIndex((g) => g.t === 'collect' && g.item === 12359);
	const key = goals.findIndex((g) => g.t === 'collect' && g.item === 14645);
	assert.ok(bars > 0, JSON.stringify(goals));
	assert.equal(goals[bars].count, 2);
	assert.ok(bars < key, 'the bars come before the key');
});
