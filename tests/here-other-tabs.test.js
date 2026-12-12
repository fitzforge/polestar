'use strict';
// While you're here, items for your other guides (behavior.whileHereOtherTabs, Engine Own.hereTab, #4942): while the
// player follows one tab (a leveling guide), an open `collect` of another open tab's live step (a Cooking guide's
// Chunk of Boar Meat) whose item drops from creatures in reach is a line: "Cooking: Chunk of Boar Meat 2/5", under it
// the creature that drops it. Near the boars, never elsewhere; its count follows the loot; gone once that tab's step
// has the item; built on events, never on the poll.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Map 1429 is 3000 yd wide: 1 of x is 30 yd. The boars are at 50, 50 (levels 5-6); the hill's lions at 20, 50 are
// level 30. The leveling tab's step is far off at 10, 90.
const SCRIPT = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
local function at(x) w.moveTo(1429, x, 50) end
at(80)
w.setLevel(8)
w.itemInfo[769] = { name = "Chunk of Boar Meat" }
w.itemInfo[3731] = { name = "Lion Meat" }
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/lvl", pack = "test", title = "Elwynn Forest 1-10", category = "Leveling", minLevel = 1, maxLevel = 10,
	steps = { { goals = { { t = "goto", map = 1429, x = 10, y = 90, r = 5 } } } } })
Polestar.RegisterGuide({ id = "test/cooking", pack = "test", title = "Cooking 1-300", category = "Professions", minLevel = 1, maxLevel = 60,
	steps = {
		{ title = "Get 5 Chunks of Boar Meat", goals = {
			{ t = "collect", item = 769, itemName = "Chunk of Boar Meat", count = 5, gather = { min = 5, max = 17 }, candidates = {
				{ npc = 113, npcName = "Stonetusk Boar", map = 1429, x = 50, y = 50, lvl = { min = 5, max = 6 }, rate = 0.5, spawns = 8 } } },
			{ t = "collect", item = 3731, itemName = "Lion Meat", count = 5, gather = { min = 30, max = 40 }, candidates = {
				{ npc = 2384, npcName = "Starving Mountain Lion", map = 1429, x = 20, y = 50, lvl = { min = 30, max = 31 }, rate = 0.5, spawns = 8 } } } } },
		{ title = "Cook them", goals = { { t = "task", text = "Cook" } } },
	} })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local E = Polestar.Engine
E.OpenTab("test/lvl", true)
E.OpenTab("test/cooking", false)
stub.advance(0.6); stub.advance(0.6)
local function lines()
	local out = {}
	for _, v in ipairs(E.GetWhileHereList()) do
		if v.here == "tab" then out[#out + 1] = v.hereText .. " | " .. tostring(v.hereSub) end
	end
	return out
end
local function walk(x) at(x); stub.advance(1.1); stub.advance(1.1) end
`;

const run = (script) => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `${SCRIPT}\n${script}` }).emitted[0];
	const list = (v) => (Array.isArray(v) ? v : Object.values(v || {}));
	return Object.fromEntries(Object.entries(out).map(([k, v]) => [k, typeof v === 'object' && v !== null ? list(v) : v]));
};

test('near the boars the leveling tab shows the Cooking tab\'s meat, never far from them nor the lions above the player', () => {
	const out = run(`
local r = { far = lines() }
walk(53) r.near = lines()
local _, a = E.GetTabs(); r.active = E.GetTabs()[a].guideId
walk(21) r.lions = lines()
emit(r)`);
	assert.equal(out.active, 'test/lvl', 'the leveling tab stays the one followed');
	assert.deepEqual(out.far, [], 'not 900 yd from the boars');
	assert.deepEqual(out.near, ['Cooking: Chunk of Boar Meat 0/5 | Stonetusk Boar drops it']);
	assert.deepEqual(out.lions, [], 'level 30 lions are no place for a level 8 player');
});

test('its count follows the loot, and it goes once the Cooking step has the meat', () => {
	const out = run(`
walk(53)
w.addItem(769, 2); stub.advance(0.6); stub.advance(1.1)
local r = { two = lines() }
w.addItem(769, 3); stub.advance(0.6); stub.advance(1.1); stub.advance(1.1)
r.done = lines()
emit(r)`);
	assert.deepEqual(out.two, ['Cooking: Chunk of Boar Meat 2/5 | Stonetusk Boar drops it']);
	assert.deepEqual(out.done, [], 'five in the bags: the Cooking step has them');
});

test('the setting off: no line; a click leads the arrow to the boars', () => {
	const out = run(`
walk(53)
local r = { on = lines() }
for i, v in ipairs(E.GetWhileHereList()) do if v.here == "tab" then r.aimed = E.AimWhileHere(i) end end
local wp = E.GetWaypoint()
r.x = wp and wp.x or false
Polestar.Set("behavior.whileHereOtherTabs", false); stub.advance(0.6); stub.advance(1.1)
r.off = lines()
emit(r)`);
	assert.equal(out.on.length, 1);
	assert.equal(out.aimed, true);
	assert.equal(out.x, 50, 'the arrow leads to the boars');
	assert.deepEqual(out.off, []);
});

test('idle polls do no more with the line on than with the setting off: the candidates are built on events', () => {
	// The background tab's own evaluation reads its bag counts either way; the line adds no read of its own per poll.
	const idle = (on) => run(`
Polestar.Set("behavior.whileHereOtherTabs", ${on}); stub.advance(0.6)
walk(53)
local n = 0
local C = Polestar.Compat
local get = C.GetItemCount
C.GetItemCount = function(id, ...) if id == 769 then n = n + 1 end return get(id, ...) end
for _ = 1, 20 do stub.advance(1.1) end
emit({ idle = n, line = lines() })`);
	const on = idle(true);
	const off = idle(false);
	assert.equal(on.line.length, 1, 'the line shows');
	assert.equal(off.line.length, 0);
	assert.equal(on.idle, off.idle, '20 idle polls: the same bag reads as with the setting off');
});

test('an inside-instance collect goal pointing at the entrance stays out of While here (#5844)', () => {
	const out = run(`
w.itemInfo[11140] = { name = "Prison Cell Key" }
w.itemInfo[11141] = { name = "Relic Coffer Key" }
w.itemInfo[11142] = { name = "Outdoor Charm" }
Polestar.RegisterGuide({ id = "test/brd", pack = "test", title = "Blackrock Depths: pick up the quests", category = "Lookup", minLevel = 50, maxLevel = 60,
	steps = { { title = "Prison Cell Key", goals = {
		{ t = "collect", item = 11140, itemName = "Prison Cell Key", count = 1, map = 1429, x = 80, y = 50, inside = true },
		{ t = "collect", item = 11141, itemName = "Relic Coffer Key", count = 1, map = 1429, x = 80, y = 50, npc = 9018 },
		{ t = "collect", item = 11142, itemName = "Outdoor Charm", count = 1, candidates = {
			{ npc = 9019, npcName = "Outdoor Kobold", map = 1429, x = 80, y = 50, lvl = { min = 5, max = 6 }, rate = 0.5, spawns = 8 } } },
	} } } })
Polestar.Codex = Polestar.Codex or {}
Polestar.Codex.IsLoaded = function() return true end
Polestar.Codex.Npc = function(id) if id == 9018 then return { id = 9018, name = "Gerstahn", instance = "blackrock-depths" } end end
E.OpenTab("test/brd", false)
stub.advance(0.6); stub.advance(0.6)
walk(80)
emit({ lines = lines() })`);
	assert.deepEqual(out.lines, ['Blackrock Depths: pick up the quests: Outdoor Charm 0/1 | Outdoor Kobold drops it']);
});
