'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function routes(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Dungeons/Dungeons.xml'] }],
		login: true,
		script: `
local W, D = Polestar.Weekly, Polestar.Dungeons
local function pix(id, a, b, c)
	return W.Route({ key = "pix", quest = id, inLog = true, objectives = {
		{ finished = a }, { finished = b }, { finished = c },
	} })
end
${script}`,
	}).emitted;
}

test('the weekly shows only Pix until pickup and returns to him when ready', () => {
	const out = routes(`
for _, row in ipairs({ { key = "pix" }, { key = "pix", quest = 96075 },
	{ key = "pix", quest = 96075, inLog = true, ready = true }, { key = "reals" } }) do
	local r = W.Route(row)
	emit({ r.npc, r.map, r.x, r.y, r.text })
end
assert(not W.Route({ key = "pix", done = true }))
assert(not W.Route({ key = "barrow", skipped = true }))
assert(not W.Route({ key = "unknown" }))
`);
	assert.equal(out.length, 4);
	for (const r of out) assert.deepEqual(r.slice(0, 4), [227853, 1434, 28.45, 75.84]);
	assert.match(out[2][4], /turn in/i);
	assert.match(out[3][4], /Reals/);
});

test('each of the twelve weekly targets works without the Codex, including out-of-order objectives', () => {
	const out = routes(`
for _, id in ipairs({ 96075, 96076, 96087, 96088 }) do
	for i = 1, 3 do
		local r = pix(id, i ~= 1, i ~= 2, i ~= 3)
		emit({ r.map, r.x, r.y, r.text })
	end
end
`);
	const expected = [
		[1427, 34.8, 85.3, 'Drakkisath'], [1427, 34.8, 85.3, 'Wyrmthalak'], [1427, 26.8, 72.6, 'Thaurissan'],
		[1444, 64.8, 30, 'Alzzin'], [1444, 62.7, 24.9, 'Gordok'], [1444, 60.3, 30.1, 'Tortheldrin'],
		[1422, 69.9, 74, 'Gandling'], [1423, 41.6, 16, 'Rivendare'], [1423, 26.6, 10.6, 'Dathrohan'],
		[1435, 69.9, 53.5, 'Eranikus'], [1447, 35, 23.5, 'Bleakhoof'], [1449, 48.2, 5.5, 'Nanaya'],
	];
	assert.equal(out.length, expected.length);
	for (const [i, [map, x, y, boss]] of expected.entries()) {
		assert.deepEqual(out[i].slice(0, 3), [map, x, y]);
		assert.ok(out[i][3].includes(boss), out[i][3]);
	}
});

test('honor reordered objective names, bag evidence, loaded dungeon doors and being inside', () => {
	const out = routes(`
D.Register("meta", {})
D.Register("dungeon", { ["dire-maul"] = { entrance = { map = 1444, x = 62.3, y = 25.5, doors = {
	{ map = 1444, wing = "west", x = 60.3, y = 30.1 }, { map = 1444, wing = "north", x = 62.7, y = 24.9 },
} } } })
local old = D.EntranceFor
D.EntranceFor = function(k, wing) emit({ k, wing }) return old(k, wing) end
local row = { key = "pix", quest = 96076, inLog = true, objectives = {
	{ text = "Felvine Seed: 1/1", finished = true },
	{ text = "Ancient Memento: 1/1", finished = true },
	{ text = "Earthstone Diamond Pinky Ring: 0/1", finished = false },
} }
local r = W.Route(row)
assert(r.x == 62.7 and r.y == 24.9)
row.objectives = nil
stub.world.items[272020], stub.world.items[272022] = 1, 1
assert(W.Route(row).x == 60.3)
Polestar.Compat.IsInInstance = function() return true end
assert(not W.Route(row).map)
`);
	assert.deepEqual(out.slice(0, 2), [['dire-maul', 'north'], ['dire-maul', 'west']]);
});

test('raids have separate entrances and an amulet in the bank does not unlock Onyxia', () => {
	const [barrow, hyjal, onyxia] = routes(`
local function point(key)
	local r = W.Route({ key = key, name = key })
	emit({r.map, r.x, r.y})
end
point("barrow")
point("hyjal")
stub.world.bank[16309] = 1
assert(not W.HasAmulet())
assert(not W.Route({ key = "onyxia" }).map)
stub.world.items[16309] = 1
assert(W.HasAmulet())
point("onyxia")
`);
	assert.deepEqual(barrow, [1452, 49.79, 47.16]);
	assert.deepEqual(hyjal, [2482, 89.81, 32.68]);
	assert.deepEqual(onyxia, [1445, 52.6, 76.8]);
});

test('attunement uses the current faction and falls back to the existing section if the guide is unavailable', () => {
	const out = routes(`
Polestar.UI = { Attunements = { Show = function() emit("section") end } }
D.Attune = function(k, id) emit({k, id}) return "guide" end
for _, side in ipairs({ "Alliance", "Horde" }) do
	stub.world.faction = side
	assert(W.OpenAttunement("onyxia") == "guide")
end
D.Attune = function() return nil, "missing" end
W.OpenAttunement("onyxia")
`);
	assert.deepEqual(out, [['onyxias-lair', 'drakefire-a'], ['onyxias-lair', 'drakefire-h'], 'section']);
});

test('Field of Honor routes to Gadgetzan only for pickup and turn-in', () => {
	const out = routes(`
for _, row in ipairs({ { key = "pvp" }, { key = "pvp", quest = 96913, inLog = true },
	{ key = "pvp", quest = 96913, inLog = true, ready = true } }) do
	local r = W.Route(row)
	emit({ r.npc or false, r.map or false, r.text })
end
`);
	assert.deepEqual(out[0].slice(0, 2), [267525, 1446]);
	assert.deepEqual(out[1].slice(0, 2), [false, false]);
	assert.match(out[1][2], /Warsong Gulch/);
	assert.deepEqual(out[2].slice(0, 2), [267525, 1446]);
});
