'use strict';
// The way a material takes (addon/Polestar/Core/Materials.lua, Materials.Way): with no pick, a paired guide gathers
// what its gathering skill gathers whenever the character has that skill, even where a single guide would buy it
// (past its levels, a long farm) (docs/forge/professions.md, "The Materials way"); the player's own pick still buys
// it, and a material the guide's gathering skill does not gather (cloth from mobs) takes the automatic way.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A guide with a fish its Fishing gathers and cloth from mobs of level 20-40, both also bought at the Auction House.
const GUIDE = `
local function guide(id, skillLines)
	return { id = id, skillLines = skillLines, steps = {
		{ goals = { { t = "collect", item = 6308, count = 40, gather = { rank = 1, skill = "Fishing", skillLine = 356 } }, { t = "auction", item = 6308, count = 40 } } },
		{ goals = { { t = "collect", item = 4306, count = 20, gather = { min = 20, max = 40 } }, { t = "auction", item = 4306, count = 20 } } },
	} }
end
local player = { level = 30 }
stub.world.learnSkill(356, "Fishing", 120, 150)
local M = Polestar.Materials
-- A farm of 90 minutes for anything: past Materials.LONG.
local long = function() return 90 end
local function ways(g)
	local fish, why = M.Way(g, 6308, player, long)
	local cloth, clothWhy = M.Way(g, 4306, player, long)
	return { fish = fish, why = why, cloth = cloth, clothWhy = clothWhy }
end
local paired = guide("test/fishing-cooking", { 356, 185 })
local single = guide("test/cooking", { 185 })
`;

function run(script) {
	return runAddon({ stubs: ['stub_world.lua'], addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }], login: true, script: `${GUIDE}\n${script}` }).emitted;
}

test('a paired guide gathers what its gathering skill gathers even on a long farm; a single guide buys it', () => {
	const [out] = run(`emit({ paired = ways(paired), single = ways(single) })`);
	assert.deepEqual(out.paired, { fish: 'gather', why: 'paired', cloth: 'buy', clothWhy: 'long' });
	assert.deepEqual(out.single, { fish: 'buy', why: 'long', cloth: 'buy', clothWhy: 'long' });
});

test('in a paired guide the player\'s pick still buys the fish; without Fishing it is bought', () => {
	const [out] = run(`
local before = ways(paired)
M.SetWay(paired.id, 6308, "buy")
local picked = ways(paired)
stub.world.skills[356] = nil
local other = guide("test/fishing-cooking-2", { 356, 185 })
emit({ before = before.fish, picked = picked.fish, pickedWhy = picked.why, noSkill = ways(other).fish, noSkillWhy = ways(other).why })`);
	assert.deepEqual(out, { before: 'gather', picked: 'buy', pickedWhy: 'picked', noSkill: 'buy', noSkillWhy: 'skill' });
});
