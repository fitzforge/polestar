'use strict';
// Regression for #5543: run the real guide engine and flight-map handler against the stub client.
// Run with node --test tests/flight-banked-items.test.js (Node 24 and Lua 5.1).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		before: `local w = stub.world
w.race, w.faction, w.class, w.className, w.level = "Human", "Alliance", "WARRIOR", "Warrior", 10`,
		saved: { Polestar: 'PolestarDB = { schema = 1, settings = { behavior = { autoSelectGuide = false } } }' },
		script: `${TEST_PACK}
${TEST_SOURCE}
local E, w = Polestar.Engine, stub.world
local function guide(id, goals)
	Polestar.RegisterGuide({ id = "test/" .. id, title = id, pack = "test", faction = "Alliance", minLevel = 1,
		maxLevel = 20, zone = 1429, steps = { { goals = { { t = "fly", location = "Sentinel Hill" } } }, { goals = goals } } })
end
guide("old", { { t = "task", text = "Continue" } })
guide("new", {
	{ t = "collect", quest = 783, oi = 1, item = 750, itemName = "Tough Wolf Meat", count = 4 },
	{ t = "turnin", quest = 783, title = "A Test Hand-in" },
	{ t = "collect", quest = 11, oi = 1, item = 774, itemName = "Malachite", count = 2,
		only = { classes = { "MAGE" } } },
})
guide("starter", { { t = "accept", quest = 790, title = "A Test Starter", item = 774, itemName = "Malachite" } })
-- The test guide's hand-in also requires an item with no explicit collect row.
local Q = Polestar.QuestDB
local getQuest = Q.GetQuest
function Q.GetQuest(id)
	if id == 783 then return { objectives = { { kind = "item", id = 750, count = 4 }, { kind = "item", id = 117, count = 1 } } } end
	return getQuest(id)
end
w.itemInfo[117] = { name = "Tough Jerky" }
stub.login()
w.accept(783, { { text = "Tough Wolf Meat", type = "item", required = 4 } })
stub.advance(0.5)
local function load(id)
	assert(E.SetGuide("test/" .. id), "could not load test/" .. id)
	stub.advance(0.5)
end
load("old")
load("new")
assert(E.GetLiveStep() == 1, "the current guide starts with a flight")
Polestar.Set("qol.flightAutoTake", true)

-- A reachable flight and a bank lookup; the addon supplies the mark, warning and button handler.
function NumTaxiNodes() return 1 end
function TaxiNodeName() return "Sentinel Hill, Westfall" end
function TaxiNodeGetType() return "REACHABLE" end
local taken, banked = 0, 0
function TakeTaxiNode() taken = taken + 1 end
function CloseTaxiMap() stub.fire("TAXIMAP_CLOSED") end
Polestar.Nav.nearby.Go = function(kind)
	assert(kind == "bank")
	banked = banked + 1
	return true
end
local function open()
	stub.fire("TAXIMAP_OPENED")
	stub.advance(0.2)
end
local function warning()
	for _, popup in ipairs(stub.popups) do
		if popup.which == "POLESTAR_FLIGHT_BANK" then return popup end
	end
end
${script}`,
	}).emitted;
}

test('switching guides warns before auto-flight and offers directions to the bank', () => {
	const [out] = run(`
w.items[750], w.bank[750], w.bank[117], w.bank[774] = 2, 1, 1, 2
open()
local p = warning()
if p then StaticPopupDialogs[p.which].OnAccept() end
emit({ taken = taken, banked = banked, warning = p and p.args[1] or "", open = Polestar.QoL.Flight.open == true })`);
	assert.equal(out.taken, 0);
	assert.equal(out.banked, 1);
	assert.equal(out.open, false);
	assert.match(out.warning, /1.*Tough Wolf Meat/);
	assert.match(out.warning, /Tough Jerky/);
	assert.doesNotMatch(out.warning, /Malachite/);
	assert.equal(out.warning.match(/Tough Wolf Meat/g).length, 1);
});

test('no bank warning for enough in bags, missing everywhere, or a finished quest', () => {
	const [out] = run(`
w.items[750], w.bank[750], w.bank[774] = 4, 4, 2
open()
CloseTaxiMap()
w.items[750], w.bank[750] = 0, 0
open()
CloseTaxiMap()
w.turnIn(783)
w.bank[750], w.bank[117] = 4, 1
open()
emit({ taken = taken, warned = warning() ~= nil })`);
	assert.deepEqual(out, { taken: 3, warned: false });
});

test('manual flight stays available, and auto-flight resumes after retrieving the items', () => {
	const [out] = run(`
w.bank[750], w.bank[117] = 4, 1
open()
local blocked = taken == 0
local manual = Polestar.QoL.Flight.Take()
CloseTaxiMap()
w.bank[750], w.bank[117] = 0, 0
w.items[750], w.items[117] = 4, 1
open()
emit({ blocked = blocked, manual = manual, taken = taken })`);
	assert.deepEqual(out, { blocked: true, manual: true, taken: 2 });
});

test('a banked quest starter warns even if the player turned the taxi map mark off', () => {
	const [out] = run(`
load("starter")
Polestar.Set("qol.flightHighlight", false)
w.bank[774] = 1
open()
local p = warning()
emit({ mark = Polestar.QoL.Flight.node or 0, text = p and p.args[1] or "" })`);
	assert.equal(out.mark, 0);
	assert.match(out.text, /Malachite/);
});

test('the taxi map for a separate trip, such as the trip to the bank, does not warn again', () => {
	const [out] = run(`
w.bank[750] = 4
assert(Polestar.Nav.SetTarget(1429, 40, 40, "Bank"))
open()
emit({ taken = taken, warned = warning() ~= nil })`);
	assert.deepEqual(out, { taken: 1, warned: false });
});
