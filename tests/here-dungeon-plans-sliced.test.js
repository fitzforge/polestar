'use strict';
// #5237: While you're here's dungeon quests (behavior.whileHereDungeons, Dungeons/Nearby.lua) build each
// dungeon's pick-up plan, and a plan prices its givers with whole travel plans (Dungeons.PickupPlan ->
// ns.TravelCost -> Nav.EstimateTravel). At level 58 by Mount Hyjal, with Nav's estimate cache cold, Blackrock
// Depths' plan alone was 118 travel plans, 14 MB and 290 ms in the one frame of the call that built it (one
// dungeon a call since #5045; every dungeon in one frame before it: 36 MB and 840 ms on a hand-in, the frame a
// player measured). A call now makes at most a few new estimates (Dungeons.WithKept), keeps every answer until
// the build is done, and builds the same list.
//
// Needs the Codex (addon/Polestar_Codex, built locally) and data/forever's maps; skips without them.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon, tocFiles, ADDONS } = require('./helpers/lua');
const { assertTiming } = require('./helpers/timing');
const { DATA, needs } = require('./helpers/data');

const skip = needs('map-frames.json', 'zones.json')
	|| (!fs.existsSync(path.join(ADDONS, 'Polestar_Codex', 'Polestar_Codex.toc')) && 'the Codex is not built (addon/Polestar_Codex)');

// Every map the stub world places points on (the givers' and their spawns'), as playtest's sim packs add them.
function mapsLua() {
	const frames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const zones = JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'));
	return Object.entries({ ...(frames.forever || {}), ...(frames.era || {}) })
		.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify((zones[id] && zones[id].name) || '')}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
		.join('\n');
}
const PACKS = ['Polestar_Guides_Alliance', 'Polestar_Codex', 'Polestar_Nav', 'Polestar_Nav_Kalimdor', 'Polestar_Nav_EK', 'Polestar_ItemDB'];

// The build at level 58 in Winterspring, Mount Hyjal's way in, from a cold estimate cache: `budgeted` false
// forces the whole-plan-a-call build (Dungeons.CanBudget false), as before. -> { list, calls, worst }
function build(budgeted) {
	const packs = PACKS.map((p) => `stub.packs[${JSON.stringify(p)}] = { ${tocFiles(p).map((f) => JSON.stringify(f)).join(', ')} }`).join('\n');
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua', 'stub_packs.lua'],
		before: `${packs}
-- Polestar_Nav's router slices on this clock, as in the client: elapsed time within a frame too.
local base0 = os.clock()
function debugprofilestop() return stub.now * 1000 + (os.clock() - base0) * 1000 end
local w = stub.world
${mapsLua()}
w.race, w.raceName, w.class, w.className, w.faction, w.level = "NightElf", "Night Elf", "MAGE", "Mage", "Alliance", 58
w.moveTo(1452, 61.31, 38.87)`,
		addons: ['Polestar', 'Polestar_Guides'],
		login: true,
		script: `
for _, name in ipairs({ ${PACKS.map((p) => JSON.stringify(p)).join(', ')} }) do C_AddOns.LoadAddOn(name) end
Polestar.Set("dungeons.headsUp", false)
Polestar.Engine.SetGuide("forever/50-60/mount-hyjal")
stub.advance(5)
local ns
for _, f in pairs(Polestar) do
	if type(f) == "function" then
		for i = 1, 60 do local n, v = debug.getupvalue(f, i); if not n then break end; if n == "ns" then ns = v end end
	end
	if ns then break end
end
local D = Polestar.Dungeons
${budgeted ? '' : 'D.CanBudget = function() return false end'}
-- New travel estimates (ones Nav's cache does not hold), counted where every caller reaches them.
local made, real = 0, ns.TravelCost
ns.TravelCost = function(from, to, coarse)
	if not ns.Nav.EstimateKnown(from, to) then made = made + 1 end
	return real(from, to, coarse)
end
stub.fire("QUEST_REMOVED", 1, false) -- the quest log changed: the list builds again
stub.now = stub.now + 60 -- Nav's estimates (5 s) gone
local worst, calls, idle, list = { kib = 0, ms = 0, estimates = 0 }, 0, 0, nil
while idle < 20 and calls < 3000 do
	calls = calls + 1
	collectgarbage("collect"); collectgarbage("stop")
	local m, k, t = made, collectgarbage("count"), os.clock()
	list = D.TakeNow(58)
	local kib, ms, e = collectgarbage("count") - k, (os.clock() - t) * 1000, made - m
	collectgarbage("restart")
	worst.kib, worst.ms, worst.estimates = math.max(worst.kib, kib), math.max(worst.ms, ms), math.max(worst.estimates, e)
	idle = (kib < 16 and e == 0) and idle + 1 or 0
	stub.now = stub.now + 0.05
end
local rows = {}
for _, t in ipairs(list) do
	local g = t.giver
	rows[#rows + 1] = table.concat({ t.quest, t.key, tostring(t.title), g.kind, g.id, g.map, g.x, g.y, t.forQuest and t.forQuest.id or "-" }, "|")
end
emit({ list = rows, calls = calls, worst = worst })`,
	}).emitted;
	return { ...out, list: Array.isArray(out.list) ? out.list : [] };
}

test('the dungeon quests on the way are built a few travel estimates a call, to the same list (#5237)', { skip }, () => {
	const before = build(false);
	const after = build(true);
	assert.ok(before.list.length > 0, 'the build finds dungeon quests at 58: ' + JSON.stringify(before));
	assert.deepEqual(after.list, before.list, 'the same quests, givers and chains');
	assert.ok(before.worst.estimates > 20, `a whole plan a call made ${before.worst.estimates} estimates in one call`);
	assert.ok(after.worst.estimates <= 4, `a call made ${after.worst.estimates} new travel estimates, over 4`);
	assert.ok(after.worst.kib <= 6400, `a call allocated ${after.worst.kib.toFixed(0)} KiB, over 6.25 MiB (a whole plan a call: ${before.worst.kib.toFixed(0)})`);
	assertTiming(after.worst.ms <= 60, `a call took ${after.worst.ms.toFixed(1)} ms, over 60 (a whole plan a call: ${before.worst.ms.toFixed(1)})`);
});
