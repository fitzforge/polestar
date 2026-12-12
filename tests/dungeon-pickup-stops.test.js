'use strict';
// The pick-up guide's stops on the real dungeon pages (Dungeons/Pickup.lua, route): givers who stand within
// the leveling stop's reach (60 yards) of one another are one step, not one step each. Stratholme's Light's
// Hope givers (Betina Bigglezink, Smokey LaRue, Leonid Barthalomew, Duke Nicholas Zverenhoff stand within 2
// map units of each other) and its two givers in one spot (Lilith the Lithe, Seril Scourgebane). Their quests
// (Sweet Serenity, Corruption) are for Blacksmithing 250, so the character learns it; one without it gets
// neither giver (Lookup.QuestBlock). Needs the built Codex (local; skipped without it); a map unit is 10 yards
// here, the maps' own sizes are not in the test world. The rule on a world of our own:
// tests/dungeon-outside.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon, ADDONS } = require('./helpers/lua');
const { localPacks } = require('./helpers/profile');

const skip = !fs.existsSync(path.join(ADDONS, 'Polestar_Codex', 'Polestar_Codex.toc')) && 'the Codex is not built (forge data codex)';

function steps(faction, race, smith) {
	const packs = localPacks();
	const [out] = runAddon({
		stubs: ['stub_world.lua', ...packs.stubs],
		before: packs.before,
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
${smith ? 'w.learnSkill(164, "Blacksmithing", 300, 300)\nw.learnSpell(9787)' : ''}
Polestar.Dungeons.Load()
Polestar.Compat.MapToWorld = function(m, x, y) return 0, (x or 0) * 10, (y or 0) * 10 end
local def = Polestar.Dungeons.PickupGuide("stratholme")
local out = {}
for i, s in ipairs(def.steps) do
	local names = {}
	for _, g in ipairs(s.goals) do if g.t == "accept" and g.npcName then names[#names + 1] = g.npcName end end
	out[i] = names
end
emit(out)`,
	}).emitted;
	return out.map((n) => Object.values(n));
}

for (const [faction, race] of [['Horde', 'Orc'], ['Alliance', 'Human']]) {
	test(`Stratholme's givers who stand together are one step (${faction})`, { skip }, () => {
		const list = steps(faction, race, true);
		const has = (...names) => list.some((s) => names.every((n) => s.includes(n)));
		assert.ok(has('Betina Bigglezink', 'Smokey LaRue', 'Leonid Barthalomew the Revered', 'Duke Nicholas Zverenhoff'), JSON.stringify(list.slice(0, 4)));
		assert.ok(has('Lilith the Lithe', 'Seril Scourgebane'), JSON.stringify(list));
		// Not one step for them all: the two places are a continent apart.
		assert.ok(!has('Betina Bigglezink', 'Lilith the Lithe'));
		// Not a blacksmith (or missing Weaponsmith): their Blacksmithing weapon mastery quests are not offered.
		const plain = steps(faction, race, false).flat();
		assert.ok(!plain.includes('Lilith the Lithe') && !plain.includes('Seril Scourgebane'), JSON.stringify(plain));
	});
}

// A quest's step handed in at the NPC who gives the next quest, then that accept: one stop, one step (Maraudon:
// Word of the Woods handed in to Woodwyrd, then his Rot and Regret; it was a step of its own, at the same NPC).
// No page's guide has a step that only takes quests where the step before it ends, but for a quest named as one the
// step before takes there (Scarlet Monastery's two Down the Scarlet Path, from Brother Anton).
function split(faction, race, keys) {
	const packs = localPacks();
	const [out] = runAddon({
		stubs: ['stub_world.lua', ...packs.stubs],
		before: packs.before,
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
local D = Polestar.Dungeons
D.Load()
Polestar.Compat.MapToWorld = function(m, x, y) return 0, (x or 0) * 10, (y or 0) * 10 end
local function last(goals) for i = #goals, 1, -1 do if goals[i].map then return goals[i] end end end
local out = { split = {}, woods = false }
for _, key in ipairs({ ${keys.map((k) => JSON.stringify(k)).join(', ')} }) do
	local def = D.PickupGuide(key)
	for i, s in ipairs(def and def.steps or {}) do
		local onlyAccepts, first = #s.goals > 0, nil
		for _, g in ipairs(s.goals) do
			if g.t ~= "accept" and g.t ~= "note" then onlyAccepts = false end
			first = first or (g.map and g)
		end
		local p = i > 1 and last(def.steps[i - 1].goals)
		-- Two quests of one name from one giver stay apart (a step never shows one title twice at a giver).
		local twice = false
		for _, a in ipairs(i > 1 and def.steps[i - 1].goals or {}) do
			for _, g in ipairs(s.goals) do
				if a.t == "accept" and g.t == "accept" and a.title == g.title and a.quest ~= g.quest then twice = true end
			end
		end
		if onlyAccepts and not twice and p and first and p.map == first.map and math.abs(p.x - first.x) < 0.5 and math.abs(p.y - first.y) < 0.5 then
			out.split[#out.split + 1] = key .. " " .. (i - 1) .. "-" .. i .. " " .. tostring(s.title)
		end
		local turn, take = false, false
		for _, g in ipairs(s.goals) do
			if g.t == "turnin" and g.quest == 93594 then turn = true end
			if g.t == "accept" and g.quest == 93404 then take = true end
		end
		if key == "maraudon" and turn and take then out.woods = true end
	end
end
emit(out)`,
	}).emitted;
	return out;
}

const PAGES = ['wailing-caverns', 'city-of-dalaran', 'deadmines', 'scarlet-monastery', 'uldaman', 'zulfarrak', 'maraudon', 'sunken-temple', 'blackrock-depths', 'blackrock-spire', 'dire-maul', 'stratholme'];
for (const [faction, race] of [['Horde', 'Orc'], ['Alliance', 'Human']]) {
	test(`a turn-in at the NPC who gives the next quest and that accept are one step (${faction})`, { skip }, () => {
		const out = split(faction, race, PAGES);
		assert.equal(out.woods, true, 'Word of the Woods handed in and Rot and Regret taken on one step');
		assert.deepEqual(Array.isArray(out.split) ? out.split : [], []);
	});
}
