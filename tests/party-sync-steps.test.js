'use strict';
// Party sync between characters whose copies of a guide differ (Quests/Party.lua): a step key of a guide the Engine
// planned for the character is its registered step's, so another character's request finds it, and on a feeder step
// the party is told the registered step after it. The Rust party-sync tests hold the same case on a guide compiled
// from DSL; this one runs with Node and Lua 5.1 alone.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const GAMEPAD = 'Enum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }\nC_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }';

// Logged in on a five-step guide, Ana in the party and heard running Polestar 0.3.6.
const run = (script, { gamepad = false } = {}) => runAddon({
	stubs: gamepad ? ['stub_world.lua', 'stub_party.lua', 'stub_gamepad.lua'] : ['stub_world.lua', 'stub_party.lua'],
	before: gamepad ? GAMEPAD : '',
	addons: ['Polestar'],
	script: `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/north", pack = "test", title = "Northshire", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Deputy", goals = { { t = "accept", quest = 783, title = "A Threat Within" } } },
	{ title = "Marshal", goals = { { t = "turnin", quest = 783, title = "A Threat Within" }, { t = "accept", quest = 7, title = "Kobold Camp Cleanup" } } },
	{ title = "Llane", goals = { { t = "goto", map = 1429, x = 50.2, y = 42.3, text = "Llane" } } },
	{ title = "Kobolds", goals = { { t = "complete", quest = 7, title = "Kobold Camp Cleanup" } } },
	{ title = "Goldshire", goals = { { t = "goto", map = 1429, x = 42.1, y = 65.9, text = "Goldshire" } } },
} })
stub.world.addMap(1429, { name = "Elwynn Forest", c = 1415, left = 1535.4166, right = -1941.6666, top = 1300.0, bottom = -1060.4166 })
stub.world.moveTo(1429, 48.5, 42.5)
stub.login()
stub.advance(0.5)
local w, p, P, E, W = stub.world, stub.party, Polestar.Party, Polestar.Engine, Polestar.Widgets
local G = "test/north"
E.SetGuide(G)
stub.advance(0.5)
p.join("Ana")
stub.advance(1)
p.receive("Ana-TestRealm", "1Y|0.3.6")
stub.advance(1)
local function sent(pattern)
	local out = {}
	for _, s in ipairs(p.sent) do if s.text:match(pattern or "^2[AXG]|") then out[#out + 1] = s.text end end
	return out
end
${script}`,
}).emitted;

test('a step the plan for your character trimmed keeps its registered key, and a step it left out is found at the next', () => {
	const [out, feederPos] = run(`
local base = Polestar.Guides.Get(G)
local function copy(step, drop)
	local c = {}
	for k, v in pairs(step) do c[k] = v end
	c.goals = {}
	for _, goal in ipairs(step.goals) do if goal.quest ~= drop then c.goals[#c.goals + 1] = goal end end
	return c
end
-- The Engine's plan (Own.rebuilt): step 2 without its accept of quest 7, a feeder step after it, Llane left out.
local g2 = {}
for k, v in pairs(base) do if k ~= "steps" and k ~= "stepsSrc" then g2[k] = v end end
local s = base.steps
g2.steps = { s[1], copy(s[2], 7), { title = "Feeder", goals = { { t = "accept", quest = 9999, title = "Feeder" } } }, s[4], s[5] }
g2.fromBase, g2.base = { [1] = 1, [2] = 2, [4] = 4, [5] = 5 }, base
Polestar.Guides.Replace(G, g2)
local k = function(i) return P.StepKey(base, i) end
emit({ trimmed = P.StepKey(g2, 2) == k(2), kept = P.StepKey(g2, 4) == k(4), leftOut = P.StepAt(g2, k(3)),
	feeder = P.StepKey(g2, 3):match("%.f1$") ~= nil, offer = P.SyncOffer({ key = k(2), guide = G }) ~= nil })
-- On the feeder step, the party is told the registered step after it.
E.GetGuide = function() return g2 end
E.GetLiveStep = function() return 3 end
emit(P.MyPos().key == k(4))`);
	assert.deepEqual(out, { trimmed: true, kept: true, leftOut: 4, feeder: true, offer: true });
	assert.equal(feederPos, true, 'no other plan has the feeder step');
});
