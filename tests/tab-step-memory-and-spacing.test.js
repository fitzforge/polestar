'use strict';
// Regression tests for:
// 1. Clicking a step in the step list jumps in a single Engine.LookAt evaluation
//    (one STEP_CHANGED, zero StepList layouts during the jump, skipped steps stay skipped).
// 2. Opening a tab renders once (no premature GUIDE_CHANGED draw) and scanning
//    non-current steps does not fire AREA_CHANGED storms.
// 3. Closing a deferred guide tab releases its steps, step tables, and goal tables
//    so Lua 5.1 GC collects them cleanly (no ephemeron/def-cache retention) and
//    reopening the same guide rebuilds section plans cleanly.
// 4. Folded profession train steps with a completed or open level prerequisite
//    (e.g. "Read Expert Fishing - The Bass and You") keep only the single shown
//    title row in the goals area with no hidden dead-space gap above or below it,
//    while regular multi-goal steps remain unaffected.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK } = require('./helpers/packs');

test('StepList click jumps directly via Engine.LookAt with one STEP_CHANGED and zero StepList relayouts', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		addons: ['Polestar'],
		script: `
${TEST_PACK}
local steps = {}
for i = 1, 25 do
	local step = { title = "Step " .. i, goals = { { t = "note", text = "Work " .. i } } }
	if i == 15 then step.only = { factions = { "Horde" } } end -- unapplicable step
	steps[i] = step
end
Polestar.RegisterGuide({ id = "test/jump", pack = "test", title = "Jump Guide", minLevel = 1, maxLevel = 60, steps = steps })
stub.login()
stub.advance(0.5)
local E, GF, SL = Polestar.Engine, Polestar.UI.GuideFrame, Polestar.UI.StepList
E.SetGuide("test/jump")
stub.advance(0.5)
Polestar.Set("ui.shown", true)
-- Skip step 10 so we verify LookAt does not un-skip it.
E.Goto(10)
E.Skip()
E.Goto(1)
stub.advance(0.5)

SL.Toggle(true)
stub.advance(0.2)

local stepChanges, slLayouts = 0, 0
Polestar.On("STEP_CHANGED", function() stepChanges = stepChanges + 1 end)
local origLayout = SL.Layout
SL.Layout = function(...)
	slLayouts = slLayouts + 1
	return origLayout(...)
end

-- Click row for step 21 (20 steps away)
Polestar.Widgets.ScrollTo(SL.scroll, SL.top[21])
local r21 = SL.rowOf[21]
assert(r21, "row 21 missing")
r21:GetScript("OnClick")(r21, "LeftButton")

local after21 = {
	step = E.GetStepIndex(),
	open = SL.On(),
	stepChanges = stepChanges,
	slLayouts = slLayouts,
}

-- Clicking step 10 (skipped) looks at it without un-skipping it.
stepChanges, slLayouts = 0, 0
SL.Toggle(true)
Polestar.Widgets.ScrollTo(SL.scroll, SL.top[10])
local r10 = SL.rowOf[10]
slLayouts = 0
r10:GetScript("OnClick")(r10, "LeftButton")
local v10 = E.GetStepView(10, true)
local after10 = {
	step = E.GetStepIndex(),
	skipped = v10 and v10.skipped == true,
	stepChanges = stepChanges,
	slLayouts = slLayouts,
}

-- Jumping onto an unapplicable step (15) from 10 lands on the next lookable step (16) in one jump.
stepChanges = 0
GF.LookAt(15)
local after15 = { step = E.GetStepIndex(), stepChanges = stepChanges }

-- Jumping onto step 15 from 21 lands on the previous lookable step (14) in one jump.
GF.LookAt(21)
stepChanges = 0
GF.LookAt(15)
local after15Back = { step = E.GetStepIndex(), stepChanges = stepChanges }

emit({ after21 = after21, after10 = after10, after15 = after15, after15Back = after15Back })
`,
	}).emitted;

	assert.deepEqual(out.after21, { step: 21, open: false, stepChanges: 1, slLayouts: 0 });
	assert.deepEqual(out.after10, { step: 10, skipped: true, stepChanges: 1, slLayouts: 0 });
	assert.deepEqual(out.after15, { step: 16, stepChanges: 1 });
	assert.deepEqual(out.after15Back, { step: 14, stepChanges: 1 });
});

test('OpenTab renders once and reading non-current area steps does not broadcast AREA_CHANGED', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		addons: ['Polestar'],
		script: `
${TEST_PACK}
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1415, { name = "Eastern Kingdoms", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(32)
w.learnSkill(356, "Fishing", 75, 150)

Polestar.RegisterGuide({ id = "test/base", pack = "test", title = "Base", minLevel = 1, maxLevel = 60,
	steps = { { title = "Base 1", goals = { { t = "note", text = "Here" } } } } })
Polestar.RegisterGuide({
	id = "test/prof-areas", pack = "test", title = "Fishing", category = "Professions", kind = "profession",
	skillLine = 356, minLevel = 1, maxLevel = 60,
	steps = {
		{ title = "Fish 1", goals = { { t = "skill", skill = "Fishing", skillLine = 356, level = 130,
			candidates = { { area = "Northshire", map = 1429, x = 48, y = 42, count = 4, lap = 300, gain = 5, lvl = 1, skill = 1 } } } } },
		{ title = "Fish 2", goals = { { t = "skill", skill = "Fishing", skillLine = 356, level = 150,
			candidates = { { area = "Crystal Lake", map = 1429, x = 52, y = 66, count = 5, lap = 300, gain = 5, lvl = 1, skill = 1 } } } } },
		{ title = "Fish 3", goals = { { t = "skill", skill = "Fishing", skillLine = 356, level = 200,
			candidates = { { area = "Mirror Lake", map = 1429, x = 28, y = 62, count = 5, lap = 300, gain = 5, lvl = 1, skill = 1 } } } } },
	},
})
stub.login()
stub.advance(0.5)
Polestar.Set("ui.shown", true)
local E, GF, SL = Polestar.Engine, Polestar.UI.GuideFrame, Polestar.UI.StepList
E.SetGuide("test/base")
stub.advance(0.5)

local guideChangedSkipped, stepChanged, areaChanged = 0, 0, 0
Polestar.On("GUIDE_CHANGED", function()
	if E.StepChangeFollows() then guideChangedSkipped = guideChangedSkipped + 1 end
end)
Polestar.On("STEP_CHANGED", function() stepChanged = stepChanged + 1 end)
Polestar.On("AREA_CHANGED", function() areaChanged = areaChanged + 1 end)

E.OpenTab("test/prof-areas", true)
local openStats = { guideChangedSkipped = guideChangedSkipped, stepChanged = stepChanged, areaChanged = areaChanged }

areaChanged = 0
-- Scanning non-current steps (e.g. StepList.Fill or future GetStepView) must not fire AREA_CHANGED.
E.GetStepView(2)
E.GetStepView(3)
SL.Toggle(true)
local scanAreaChanged = areaChanged

emit({ openStats = openStats, scanAreaChanged = scanAreaChanged })
`,
	}).emitted;

	assert.equal(out.openStats.guideChangedSkipped, 1, 'OpenTab marks StepChangeFollows during GUIDE_CHANGED');
	assert.equal(out.openStats.stepChanged, 1, 'OpenTab fires STEP_CHANGED once');
	assert.equal(out.openStats.areaChanged, 0, 'OpenTab does not fire redundant synchronous AREA_CHANGED');
	assert.equal(out.scanAreaChanged, 0, 'Scanning non-current steps does not fire AREA_CHANGED');
});

test('Closing a deferred profession guide releases its steps and goals for Lua 5.1 GC and reopens cleanly', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		addons: ['Polestar'],
		script: `
${TEST_PACK}
local w = stub.world
w.setLevel(32)
w.learnSkill(185, "Cooking", 60, 150)

local stepsSrc = [[return {
	{ section = 1, title = "Gather fish", goals = {
		{ t = "collect", item = 6289, itemName = "Raw Longjaw Mud Snapper", count = 20, gather = { skill = "Fishing", skillLine = 356, rank = 50 } },
	} },
	{ section = 1, title = "Cook fish", goals = {
		{ t = "craft", spell = 7752, spellName = "Longjaw Mud Snapper", item = 4592, itemName = "Longjaw Mud Snapper",
			skillLine = 185, untilSkill = 100, yellow = 80, grey = 110, reagents = { { item = 6289, count = 1 } } },
	} },
}]]

Polestar.RegisterGuide({ id = "test/base", pack = "test", title = "Base", minLevel = 1, maxLevel = 60,
	steps = { { title = "Stay", goals = { { t = "note", text = "Stay" } } } } })
Polestar.RegisterGuide({
	id = "test/deferred-prof", pack = "test", title = "Deferred Cooking", category = "Professions", kind = "profession",
	skillLine = 185, minLevel = 1, maxLevel = 60,
	sections = { { skill = "Cooking", skillLine = 185, from = 50, to = 100 } },
	stepCount = 2,
	stepsSrc = stepsSrc,
})
stub.login()
stub.advance(0.5)
Polestar.Set("ui.shown", true)
local E, G = Polestar.Engine, Polestar.Guides
E.SetGuide("test/base")
stub.advance(0.5)

local idx = E.OpenTab("test/deferred-prof", true)
stub.advance(0.5)
local def = G.Get("test/deferred-prof")
local st = rawget(def, "steps")
assert(type(st) == "table", "deferred steps should be materialized while open")
-- Exercise Materials.Index, KindCraft.Stretches, and Engine sectionPlans / layoutCache / stepNumbers
Polestar.Materials.Index(def)
Polestar.KindCraft.Stretches()
E.GetStepView(1, true)
E.GetStepView(2, true)

local weak = setmetatable({ steps = st, step1 = st[1], goal1 = st[1].goals[1], goal2 = st[2].goals[1] }, { __mode = "v" })
st = nil

E.CloseTab(idx, true)
stub.advance(0.2)
collectgarbage("collect")
collectgarbage("collect")

local afterClose = {
	rawStepsNil = rawget(def, "steps") == nil,
	stepsGC = weak.steps == nil,
	step1GC = weak.step1 == nil,
	goal1GC = weak.goal1 == nil,
	goal2GC = weak.goal2 == nil,
}

-- Reopen the same deferred guide and verify sectionPlans / views work with the new step/goal tables.
E.OpenTab("test/deferred-prof", true)
stub.advance(0.5)
local v1 = E.GetStepView(1, true)
local v2 = E.GetStepView(2, true)
emit({
	afterClose = afterClose,
	reopenedOk = rawget(def, "steps") ~= nil and v1 ~= nil and v2 ~= nil and v1.title == "Gather fish",
})
`,
	}).emitted;

	assert.deepEqual(out.afterClose, {
		rawStepsNil: true,
		stepsGC: true,
		step1GC: true,
		goal1GC: true,
		goal2GC: true,
	});
	assert.equal(out.reopenedOk, true);
});

test('Folded profession train step with done/open level goal leaves no hidden gap in goals area', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		addons: ['Polestar'],
		script: `
${TEST_PACK}
local w = stub.world
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1434, 27, 77)
w.setLevel(15)
w.learnSkill(356, "Fishing", 130, 150)
w.learnSkill(185, "Cooking", 75, 150)

Polestar.RegisterGuide({
	id = "test/fish-train", pack = "test", title = "Fishing + Cooking", category = "Professions", kind = "profession",
	skillLines = { 356, 185 }, minLevel = 1, maxLevel = 60,
	steps = {
		{
			title = "Read Expert Fishing - The Bass and You",
			note = "Old Man Heming sells it; it needs level 20.",
			goals = {
				{ t = "level", level = 20 },
				{ t = "train", skill = "Fishing", skillLine = 356, rank = 3, rankMax = 225,
					text = "Buy and read Expert Fishing - The Bass and You (Expert Fishing)",
					npc = 2626, npcName = "Old Man Heming", map = 1434, x = 27.38, y = 77.15 },
			},
		},
		{
			title = "Multi-goal step",
			goals = {
				{ t = "note", text = "First note" },
				{ t = "note", text = "Second note" },
			},
		},
	},
})
stub.login()
stub.advance(0.5)
Polestar.Set("ui.shown", true)
local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
E.SetGuide("test/fish-train")
stub.advance(1)

local function inspect()
	local items = GF.CardItems()
	local shownCount, sumH = 0, 0
	for _, f in ipairs(items) do
		if f:IsShown() then shownCount = shownCount + 1 end
		sumH = sumH + f:GetHeight()
	end
	local parts = Polestar.Theme.GuideParts()
	return {
		itemCount = #items,
		shownCount = shownCount,
		firstH = items[1] and items[1]:GetHeight() or 0,
		sumH = sumH,
		goalsH = parts.goals and parts.goals:GetHeight() or 0,
		personShown = parts.person and parts.person:IsShown() or false,
		tipShown = parts.tip and parts.tip:IsShown() or false,
		sub = items[1] and items[1].Sub and items[1].Sub:IsShown() and items[1].Sub:GetText() or nil,
	}
end

-- Case 1: Level 15 (level 20 open), standard focus mode -> folds with "needs level 20"
Polestar.Set("ui.wholeStep", false)
GF.Render()
local lvl15Focus = inspect()

-- Case 2: Level 32 (level 20 done), standard focus mode -> no hidden gap!
w.setLevel(32)
stub.fire("PLAYER_LEVEL_UP", 32)
E.RequestUpdate()
stub.advance(0.6)
GF.Render()
local lvl32Focus = inspect()

-- Case 3: Level 32 (level 20 done), wholeStep mode -> no hidden gap!
Polestar.Set("ui.wholeStep", true)
GF.Render()
local lvl32Whole = inspect()

-- Case 4: Regular multi-goal step still renders both rows
E.Goto(2)
stub.advance(0.5)
GF.Render()
local multiGoal = inspect()

emit({ lvl32Focus = lvl32Focus, lvl32Whole = lvl32Whole, lvl15Focus = lvl15Focus, multiGoal = multiGoal })
`,
	}).emitted;

	for (const key of ['lvl32Focus', 'lvl32Whole', 'lvl15Focus']) {
		const s = out[key];
		assert.equal(s.itemCount, 1, `${key}: only one item in goals area (no hidden dead-space line)`);
		assert.equal(s.shownCount, 1, `${key}: single item is shown`);
		assert.equal(s.goalsH, s.firstH, `${key}: goals height equals the single row height`);
		assert.equal(s.personShown, false, `${key}: step header folded into title row`);
		assert.equal(s.tipShown, true, `${key}: tip remains visible`);
	}
	assert.match(out.lvl15Focus.sub || '', /needs level 20/, 'under-level train step shows level requirement in subtitle');
	assert.equal(out.multiGoal.itemCount, 2, 'regular multi-goal step keeps all rows');
	assert.equal(out.multiGoal.shownCount, 2, 'regular multi-goal step shows all rows');
});
