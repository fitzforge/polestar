'use strict';
// #6147, #6112: Blackhand's Command (7761) is a Blackrock Spire page quest started by an item only the Scarshield
// Quartermaster drops, and he is not there while Blackwing Lair is closed on Forever. The Blackwing Lair attunement
// is marked `open: false` (data/codex/attunements.json), so the Blackrock Spire pick-up guide leaves the quest out.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function pickup(open) {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "Human", "Human", "Alliance"
w.class, w.className = "PRIEST", "PRIEST"
w.moveTo(1428, 35.0, 27.9)
Polestar.Compat.MapToWorld = function(m, px, py) return 0, (px or 0) * 10 + m * 1000, (py or 0) * 10 end
Polestar.TravelCost = function() return 10 end
local NPCS = { [9046] = { id = 9046, name = "Scarshield Quartermaster", spawns = { { map = 1428, x = 34.9, y = 27.9 } } },
	[2000] = { id = 2000, name = "Quest Giver", spawns = { { map = 1428, x = 35.0, y = 28.0 } } } }
local QUESTS = {
	[7761] = { id = 7761, title = "Blackhand's Command", level = 60, minLevel = 55,
		start = { npc = { 9046 }, object = {}, item = {} }, ["end"] = { npc = { 9046 }, object = {} },
		objectives = {}, pre = {}, preAny = {} },
	[4000] = { id = 4000, title = "Another Quest", level = 58, minLevel = 55,
		start = { npc = { 2000 }, object = {}, item = {} }, ["end"] = { npc = { 2000 }, object = {} },
		objectives = {}, pre = {}, preAny = {} },
}
local function pq(id, title, st)
	return { id = id, title = title, level = 60, minLevel = 55, start = st, finish = st }
end
local PAGE = {
	key = "blackrock-spire", name = "Blackrock Spire", map = 229, kind = "dungeon", minLevel = 55, maxLevel = 60,
	entrance = { map = 1428, x = 29.4, y = 38.3 },
	quests = { pq(7761, "Blackhand's Command", { kind = "npc", id = 9046, name = "Scarshield Quartermaster", map = 1428, x = 34.9, y = 27.9 }),
		pq(4000, "Another Quest", { kind = "npc", id = 2000, name = "Quest Giver", map = 1428, x = 35.0, y = 28.0 }) },
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end
local D = Polestar.Dungeons
D.Get = function(key) return key == PAGE.key and PAGE or nil end
D.List = function() return { { key = PAGE.key }, { key = "blackwing-lair" } } end
D.Attunements = function(key)
	if key == "blackwing-lair" then return { { id = "blackhand", kind = "attunement", open = ${open}, goal = { 7761 } } } end
	return {}
end
D.Quests = function(key) return key == PAGE.key and PAGE.quests or {} end
D.Quest = function(key, id) for _, q in ipairs(PAGE.quests) do if q.id == id then return q end end end
local plan = D.PickupPlan(PAGE.key)
local ids = {}
for _, q in ipairs(plan and plan.take or {}) do ids[#ids + 1] = (q.quest or q).id end
emit(ids)`,
	}).emitted;
	return Object.values(out);
}

test('#6147: the Blackrock Spire pick-up guide leaves out Blackhand\'s Command while Blackwing Lair is closed', () => {
	assert.deepEqual(pickup('false'), [4000]);
});

test('#6147: Blackhand\'s Command is back once its raid is open', () => {
	assert.ok(pickup('true').includes(7761));
});
