'use strict';
// #4494: an accept or hand-in goal's waypoint carries who to talk to ("from Marshal
// McBride", "at Marshal McBride") as `who`, and the arrow says it under the label: two
// quest givers a few yards apart no longer read as one. Real Engine, stub world.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK, TEST_SOURCE } = require('./helpers/packs');

const WORLD = `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = -1000, right = -3000, top = -3000, bottom = -5000 })
w.race, w.raceName, w.faction, w.class, w.className = "Human", "Human", "Alliance", "WARRIOR", "Warrior"
w.level = 5
w.moveTo(1429, 50, 50)
w.zone, w.subzone = "Elwynn Forest", "Goldshire"
`;

function run(guide, script, before) {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		before: WORLD + (before || ''),
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		script: `${TEST_PACK}
${TEST_SOURCE}
Polestar.RegisterGuide({ id = "test/who", pack = "test", title = "Who", category = "Leveling", minLevel = 1, maxLevel = 60, steps = {
${guide}
} })
E = Polestar.Engine
stub.login()
E.SetGuide("test/who")
stub.advance(0.6)
${script}`,
	});
	return emitted[0];
}

test('an accept goal carries its giver as who: "from Marshal McBride"', () => {
	const out = run(`
	{ title = "Start", goals = {
		{ t = "accept", quest = 101, title = "Cutting Teeth", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48, y = 42 },
	} },`, `
	local wp = E.GetWaypoint()
	emit({ who = wp and wp.who, kind = wp and wp.kind, label = wp and wp.label })`);
	assert.equal(out.who, 'from Marshal McBride');
	assert.equal(out.kind, 'accept');
});

test('a quest named after its giver carries no who: the name is already in the label', () => {
	const out = run(`
	{ title = "Start", goals = {
		{ t = "accept", quest = 102, title = "Marshal McBride", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48, y = 42 },
	} },`, `
	local wp = E.GetWaypoint()
	emit({ who = wp and wp.who, label = wp and wp.label })`);
	assert.ok(out.who == null, 'no who line');
});

test('a goto goal carries no who', () => {
	const out = run(`
	{ title = "Go", goals = {
		{ t = "goto", text = "Goldshire", map = 1429, x = 42, y = 65 },
	} },
	{ title = "Talk", goals = {
		{ t = "talk", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48, y = 42 },
	} },`, `
	local wp = E.GetWaypoint()
	emit({ who = wp and wp.who, kind = wp and wp.kind })`);
	assert.equal(out.kind, 'goto');
	assert.ok(out.who == null, 'no who line');
});

test('a hand-in carries its ender as who: "at Marshal McBride"', () => {
	const out = run(`
	{ title = "Start", goals = {
		{ t = "turnin", quest = 104, title = "Cutting Teeth", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48, y = 42 },
	} },`, `
	local wp = E.GetWaypoint()
	emit({ who = wp and wp.who, kind = wp and wp.kind })`, `
w.accept(104, {})`);
	assert.equal(out.who, 'at Marshal McBride');
});

test('a hand-in at an object carries it as who: "at Wanted Poster"', () => {
	const out = run(`
	{ title = "Start", goals = {
		{ t = "turnin", quest = 106, title = "Wanted: Wolves", object = 555, objName = "Wanted Poster", map = 1429, x = 48, y = 42 },
	} },`, `
	local wp = E.GetWaypoint()
	emit({ who = wp and wp.who })`, `
w.accept(106, {})`);
	assert.equal(out.who, 'at Wanted Poster');
});

test('an accept from an item carries it as who: "from Bloodstained Letter"', () => {
	const out = run(`
	{ title = "Start", goals = {
		{ t = "accept", quest = 107, title = "The Letter", item = 777, itemName = "Bloodstained Letter", map = 1429, x = 48, y = 42 },
	} },`, `
	local wp = E.GetWaypoint()
	emit({ who = wp and wp.who })`);
	assert.equal(out.who, 'from Bloodstained Letter');
});

// The arrow itself: the who line rides under the label, the same newline the
// warnings take. Real Nav manifest, the stub world map.
test('the arrow says the who line under the label', () => {
	const { emitted } = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `
local nav = stub.nav
local m, x, y = nav.mapPoint(200, 0)
nav.setWaypoint({ map = m, x = x, y = y, label = "Accept Cutting Teeth", who = "from Marshal McBride", stepIndex = 1, goalIndex = 1, kind = "accept", r = 8 })
stub.advance(0.6)
local texts = {}
for _, fs in ipairs(stub.strings) do
	local gt = fs.GetText
	if gt then
		local ok, t = pcall(gt, fs)
		if ok and t and t:find("Marshal McBride") then texts[#texts + 1] = t end
	end
end
emit({ texts = texts })`,
	});
	const label = (emitted[0].texts || []).find((t) => t.includes('Accept Cutting Teeth'));
	assert.ok(label, 'a fontstring carries the label');
	assert.ok(label.includes('\nfrom Marshal McBride'), `the who line rides under the label, got: ${label}`);
});




