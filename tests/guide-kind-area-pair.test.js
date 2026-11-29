'use strict';
// A paired gathering step (Herbalism + Mining 1-300; docs/GUIDE_FORMAT.md "Gathering areas": one unpinned `skill` goal
// per profession sharing the areas): the window draws one action row naming both kinds with both skills counted in
// its count column, the areas once with their herbs and veins together, the step's spawns line names both, the guide
// is gathering only (no Shopping list), listed with the paired guides and its tab wears Herbalism's glyph (the herbs
// first everywhere, as the guide's title). The Engine's
// area calls stand in as the core hands them over (tests/guide-kind-areas.test.js); the Engine's own side of a pair
// (one pick for both goals, the points both still need, a section never passing a pair) is tested at the end.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const POLY = 'poly = "40,78;46,76;48,84;42,86"';
const CANDS = [
	'area = "Red Cloud Mesa", items = "2770,2447", nodes = "Copper Vein,Peacebloom,Silverleaf"',
	'area = "The Golden Plains", items = "2447,2770", nodes = "Copper Vein,Peacebloom,Silverleaf"',
].map((n) => `{ map = 1412, x = 44, y = 80, ${n}, lvl = { min = 1, max = 1 }, lap = 300, gain = 4, count = 12, ${POLY} }`);
const GUIDE = `{ id = "test/hm", pack = "test", title = "Herbalism + Mining 1-300", minLevel = 1, maxLevel = 60, category = "Professions", kind = "profession",
	skillLines = { 182, 186 },
	sections = { { skill = "Herbalism", skillLine = 182, from = 1, to = 50 } },
	steps = {
		{ title = "Gather Peacebloom and Silverleaf and mine Copper until 50", section = 1, goals = {
			{ t = "skill", skill = "Herbalism", skillLine = 182, level = 50, candidates = PAIR },
			{ t = "skill", skill = "Mining", skillLine = 186, level = 50, candidates = PAIR } } },
		{ title = "Train Journeyman Mining", section = 1, goals = { { t = "train", skill = "Mining", skillLine = 186, rank = "Journeyman" } } },
	} }`;

const ENGINE = `
local E = Polestar.Engine
E.IsAreaGoal = function(g) local c = g and g.candidates and g.candidates[1]; return c ~= nil and c.poly ~= nil end
AREAS = { verb = "herb", pair = true, list = {
	{ i = 1, name = "Red Cloud Mesa", zone = "Mulgore", map = 1412, count = 30, safeFrom = 1, minutes = 0, here = true, best = true, current = true },
	{ i = 2, name = "The Golden Plains", zone = "Mulgore", map = 1412, count = 21, safeFrom = 6, minutes = 6 },
} }
E.AreaChoices = function(s, gi) return AREAS end
`;

const script = (ranks, body) => `
w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 2047.917, right = -3089.583, top = -272.917, bottom = -3697.917 })
w.moveTo(1412, 45.5, 83.8)
w.setLevel(9)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
PAIR = { ${CANDS.join(', ')} }
Polestar.RegisterGuide(${GUIDE})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
local ranks = { [186] = ${ranks[0]}, [182] = ${ranks[1]} }
C.GetSkillRank = function(line)
	if line == "Mining" then line = 186 elseif line == "Herbalism" then line = 182 end
	if ranks[line] then return ranks[line], 75 end
	return nil
end
C.GetSkillLineName = function(line) return line == 186 and "Mining" or line == 182 and "Herbalism" or nil end
${ENGINE}
E.SetGuide("test/hm")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local function at(n) E.Goto(n); stub.advance(0.5); Polestar.Fire("AREA_CHANGED"); stub.advance(0.2); GF.Layout(); stub.advance(0.5) end
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
local function rows(id)
	local f, out = GF.RegionFrame(id), {}
	for _, r in ipairs(f and f.List or {}) do
		if r:IsShown() and not r.psMeasure and r ~= f.psSpawns then
			out[#out + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false, count = r.psCountText or false }
		end
	end
	return out
end
${body}`;

const run = (ranks, body) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: script(ranks, body) }).emitted[0];

test('a paired gathering step: one row naming the herbs and the veins, both skills counted, the areas once with herbs and veins together', () => {
	const out = run([23, 31], `at(1)
local f = GF.RegionFrame("areas")
local K = Polestar.GuideKinds
local G = Polestar.Guides.Get("test/hm")
emit({ rows = rows("areas"), shown = f:IsShown(), spawns = f.psSpawns and f.psSpawns:IsShown() and plain(f.psSpawns.Text:GetText()) or false,
	only = K.GatheringOnly(G), glyph = Polestar.UI.ProfessionGlyph(G), group = select(2, Polestar.UI.ProfessionGroup(G)) })`);
	assert.equal(out.shown, true);
	const r = out.rows;
	assert.equal(r[0].text, 'Gather Peacebloom and Silverleaf and mine Copper', 'both skills\' kinds, the herbs first as the guide\'s title and the ore by its metal as the step titles say it, no "until 50"');
	assert.equal(r[0].count, '31/50\n23/50', 'Herbalism\'s count over Mining\'s, in the count column, as the skill lines stand');
	assert.deepEqual(r.slice(1).map((a) => [a.text, a.sub]), [
		['Red Cloud Mesa', '30 herbs and veins  ·  you\'re here'],
		// One line at the default width: "safe from 6" gives way first (areaSubs), as for one kind's areas.
		['The Golden Plains', '21 herbs and veins  ·  6 min'],
	]);
	assert.match(out.spawns, /^Herb and ore spawns/, 'the spawns line names both kinds, the herbs first');
	assert.equal(out.only, true, 'gathering only: no Shopping list, no Auction House way');
	assert.equal(out.glyph, 'prof-herbalism', 'the tab wears the first profession\'s glyph (Herbalism\'s sprig)');
	assert.equal(out.group, 'Paired guides');
});

test('one skill met: the row stays until both are, the met count in the success colour', () => {
	const out = run([23, 52], `at(1)
local r = GF.RegionFrame("areas").List[1]
emit({ text = plain(r.Text:GetText()), count = r.psCountText })`);
	assert.equal(out.text, 'Gather Peacebloom and Silverleaf and mine Copper', 'still both: Herbalism keeps rising there');
	assert.match(out.count, /^\|c[0-9a-f]{8}50\/50\|r\n23\/50$/, 'Herbalism met, Mining to go');
});

test('the row names a kind of its own (no starting-area variant) and leaves out one the rank cannot gather yet', () => {
	// Earthroot has no Forever variant (NodeData `base` 0); Iron Deposits ask Mining 125, Briarthorn Herbalism 70.
	const out = run([23, 31], `for _, c in ipairs(PAIR) do c.nodes = "Copper Vein,Iron Deposit,Earthroot,Briarthorn" end
at(1)
emit(plain(GF.RegionFrame("areas").List[1].Text:GetText()))`);
	assert.equal(out, 'Gather Earthroot and mine Copper');
});

test('the step list: a paired step is one line naming both kinds with its target, never a second line for the other skill', () => {
	const out = run([23, 31], `at(1)
local SL = Polestar.UI.StepList
SL.Toggle(true)
stub.advance(0.5)
local card
for i = 1, SL.n or 0 do if SL.rows[i].psIndex == 1 then card = SL.rows[i] end end
local lines = {}
for j = 1, card.psN do lines[j] = plain(card.G[j].Text:GetText()) end
emit(lines)`);
	assert.deepEqual(out, ['Gather Peacebloom and Silverleaf and mine Copper until 50']);
});

test('the row wears the first kind it names: Peacebloom\'s icon for "Gather Peacebloom and …", never the ore\'s', () => {
	const item = (nodes) => run([23, 31], `${nodes ? `for _, c in ipairs(PAIR) do c.nodes = "${nodes}" end` : ''}
at(1)
local G = Polestar.Guides.Get("test/hm")
emit(Polestar.KindCraft.GatherItem({ index = 1, title = G.steps[1].title }, G.steps[1].goals[1], E.AreaChoices(1, 1)))`);
	assert.equal(item(), 2447, 'Peacebloom, though the areas list Copper Ore first');
	assert.equal(item('Copper Vein,Iron Deposit,Earthroot,Briarthorn'), 2449, 'Earthroot: the one herb the rank names');
});

test('the arrow at rest in a paired area: the herbs one by one, then the veins, over the minimap line, herbs first', () => {
	const out = run([23, 31], `at(1)
local G = Polestar.Guides.Get("test/hm")
local what = Polestar.KindCraft.GatherObject({ index = 1, title = G.steps[1].title }, G.steps[1].goals[1], nil, 2)
local a, b = Polestar.Nav.arrow.RoamLines({ name = "Red Cloud Mesa", verb = "herb", pair = true, what = what })
emit({ what = what or false, a = a or false, b = b or false })`);
	assert.equal(out.what, 'Peacebloom, Silverleaf and Copper Veins', 'the arrow\'s object (Nav/Arrow.lua, `most` 2): each herb, then the veins');
	assert.equal(out.a, 'Roam Red Cloud Mesa for Peacebloom, Silverleaf and Copper Veins');
	assert.equal(out.b, 'Herbs and veins show on your minimap');
});

test('"Next step:" after a paired step whose next step gathers the same: "the same, until 70", never the row again', () => {
	const out = run([23, 31], `Polestar.RegisterGuide({ id = "test/hm2", pack = "test", title = "Herbalism + Mining 1-300", minLevel = 1, maxLevel = 60,
	category = "Professions", kind = "profession", skillLines = { 182, 186 },
	sections = { { skill = "Herbalism", skillLine = 182, from = 1, to = 70 } },
	steps = {
		{ title = "Gather Peacebloom and Silverleaf and mine Copper until 50", section = 1, goals = {
			{ t = "skill", skill = "Herbalism", skillLine = 182, level = 50, candidates = PAIR },
			{ t = "skill", skill = "Mining", skillLine = 186, level = 50, candidates = PAIR } } },
		{ title = "Gather Peacebloom and Silverleaf and mine Copper until 70", section = 1, goals = {
			{ t = "skill", skill = "Herbalism", skillLine = 182, level = 70, candidates = PAIR },
			{ t = "skill", skill = "Mining", skillLine = 186, level = 70, candidates = PAIR } } },
	} })
E.SetGuide("test/hm2")
stub.advance(1)
at(1)
emit({ row = plain(GF.RegionFrame("areas").List[1].Text:GetText()), after = plain(GF.parts.after.Text:GetText()) })`);
	assert.equal(out.row, 'Gather Peacebloom and Silverleaf and mine Copper');
	assert.equal(out.after, 'Next step: the same, until 70');
});

test('the Engine: one pick for both goals, the points both still need, and the section never passes the step', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 2047.917, right = -3089.583, top = -272.917, bottom = -3697.917 })
w.moveTo(1412, 45.5, 83.8)
w.setLevel(9)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
PAIR = { ${CANDS.join(', ')} }
Polestar.RegisterGuide(${GUIDE})
local C = Polestar.Compat
ranks = { [186] = 20, [182] = 60 }
C.GetSkillRank = function(line)
	if line == "Mining" then line = 186 elseif line == "Herbalism" then line = 182 end
	if ranks[line] then return ranks[line], 75 end
	return nil
end
stub.login()
local E = Polestar.Engine
E.SetGuide("test/hm")
stub.advance(1)
local v = E.GetStepView(1)
local before = E.AreaChoices(1, 2)
E.PickArea(1, 1, 2)
stub.advance(0.5)
local a, b = E.AreaChoices(1, 1), E.AreaChoices(1, 2)
emit({ current = E.GetLiveStep(), herb = v.goals[1].status, mining = v.goals[2].status,
	pair = before and before.pair or false, verb = b and b.verb or false,
	pickA = a and a.picked or false, pickB = b and b.picked or false })`,
	}).emitted[0];
	assert.equal(out.herb, 'done', 'Herbalism 60 of 50');
	assert.notEqual(out.mining, 'done', 'Mining 20 of 50');
	assert.equal(out.current, 1, 'the step holds, though its section (Herbalism 1-50) has passed');
	assert.equal(out.pair, true);
	assert.equal(out.verb, 'herb', 'the lead\'s verb, Herbalism\'s (the rest glyph stays the guide\'s)');
	assert.equal(out.pickB, out.pickA, 'a pick on one goal is the other\'s');
	assert.ok(out.pickA, 'the pick is listed');
});
