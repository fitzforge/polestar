'use strict';
// While you're here and a mob or NPC in sight (a nameplate, the target, the mouseover; Engine Own.hereSaw):
// #5252 (imp): a work line here because Old Grizzlegut was in sight led the arrow to his data spot, about 1 km
// off; it now leads to where the player saw him. #5422 (imp): Crier Goodman walks a round through Stormwind,
// and the pick-up line sent the player to one point of it; a giver who walks a long round (Own.herePatrol)
// is offered only while seen, and leads to where he was seen.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const script = (body, pre = '') => `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 42.5, 36.0)
w.setLevel(20)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
-- Crier Goodman's round: three points about 200 yd apart (a map percent is 30 yd here).
local SPAWNS = { [2198] = { { map = 1429, x = 42.6, y = 36.0 }, { map = 1429, x = 50.0, y = 36.0 }, { map = 1429, x = 35.0, y = 36.0 } } }
Polestar.Codex.Npc = function(id) return SPAWNS[id] and { id = id, spawns = SPAWNS[id] } or nil end
${pre}
Polestar.RegisterGuide({ id = "test/lvl", pack = "test", title = "Leveling", category = "Leveling", minLevel = 1, maxLevel = 60,
	steps = {
		{ goals = { { t = "task", text = "Wait for the boat" } } },
		{ goals = { { t = "accept", quest = 7494, title = "Feathermoon Stronghold", npc = 2198, npcName = "Crier Goodman", map = 1429, x = 42.6, y = 36.0 } } },
		{ goals = { { t = "kill", quest = 1452, target = "Old Grizzlegut", npc = 5260, count = 1, map = 1429, x = 80, y = 80,
			spots = { { x = 80, y = 80, r = 10, n = 1 } } } } },
	} })
stub.login()
w.accept(1452, { 1 }, "Rhapsody's Kalimdor Kocktail")
Polestar.Set("behavior.whileHereTurnins", true); Polestar.Set("ui.shown", true)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
E = Polestar.Engine
E.OpenTab("test/lvl", true)
stub.advance(0.6); stub.advance(0.6)
function lines()
	local out = {}
	for i, v in ipairs(E.GetWhileHereList()) do out[#out + 1] = { i = i, here = v.here, quest = v.quest or 0 } end
	return out
end
function line(q)
	for i, v in ipairs(E.GetWhileHereList()) do if v.quest == q then return i end end
end
function target(npc)
	w.units.target = npc and w.npcGUID(npc) or nil
	stub.fire("PLAYER_TARGET_CHANGED"); stub.advance(0.6); stub.advance(0.6)
end
function aimAt(q)
	local i = line(q)
	if not (i and E.AimWhileHere(i)) then return nil end
	stub.advance(0.6)
	local wp = E.GetWaypoint()
	return wp and { map = wp.map, x = wp.x, y = wp.y } or nil
end
${body}`;

const run = (body, pre) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: script(body, pre) }).emitted[0];

test("#5422: a giver who walks a long round is offered only while seen, and the arrow leads to where he was seen", () => {
	const out = run(`
local before = line(7494) ~= nil
target(2198)
local seen = line(7494) ~= nil
local wp = aimAt(7494)
emit({ before = before, seen = seen, wp = wp or false })`);
	assert.equal(out.before, false, 'not in sight: no line for him');
	assert.equal(out.seen, true, 'in sight: the line shows');
	assert.ok(out.wp, 'the line can be aimed at');
	assert.equal(out.wp.map, 1429);
	assert.ok(Math.abs(out.wp.x - 42.5) < 0.5 && Math.abs(out.wp.y - 36.0) < 0.5, JSON.stringify(out.wp));
});

test('#5252: a work line here by its mob in sight leads to where it was seen, not to its far spawn data', () => {
	const out = run(`
target(5260)
local wp = aimAt(1452)
emit({ wp = wp or false, list = lines() })`);
	assert.ok(out.wp, JSON.stringify(out.list));
	assert.ok(Math.abs(out.wp.x - 42.5) < 0.5 && Math.abs(out.wp.y - 36.0) < 0.5, `the arrow at ${out.wp.x},${out.wp.y}, not at the spot at 80,80`);
});

// With Lookup off the patrol check reads no Codex that is not loaded (as the death helper, QoL/Death.lua): each
// such read is a load (Codex.Npc loads the Codex first). Loaded by something else, it is read.
test('#5422: with Lookup off the patrol check loads no Codex, and reads it once something else loaded it', () => {
	const pre = `
Polestar.Set("lookup.enabled", false)
codexLoaded, loads = false, 0
Polestar.Codex.IsLoaded = function() return codexLoaded end
local npc = Polestar.Codex.Npc
Polestar.Codex.Npc = function(id)
	if not codexLoaded and debug.traceback():find("herePatrol", 1, true) then loads = loads + 1 end
	return npc(id)
end`;
	const off = run(`emit({ loads = loads })`, pre);
	assert.equal(off.loads, 0, 'not loaded for the patrol check');
	const loaded = run(`emit({ shown = line(7494) ~= nil })`, `${pre}\ncodexLoaded = true`);
	assert.equal(loaded.shown, false, 'loaded: a giver who walks a long round waits until he is seen');
});
