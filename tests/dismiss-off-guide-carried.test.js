'use strict';
// Dismissible carried off-guide row (UI/GuideFrame.lua, Core/RoutePlan.lua,
// UI/GamepadGuide.lua, Polestar_Skins/Layouts/Atlas/Atlas.lua):
// - Small × on the carried off-guide row ONLY (never on real Still to do / behind rows).
// - Stores the dismissed quest id set per character in CharState().carriedDismissed,
//   surviving /reload and relog.
// - Stays hidden when the count drops (one dismissed quest handed in), clears when empty,
//   and returns as soon as a new carried quest id joins.
// - Guide menu's "Hand in finished quests" stays available while dismissed.
// - Works in both Polestar default and Atlas layouts, and with gamepad focus mode.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ATLAS = { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] };

const BASE = `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({
	id = "test/carried", pack = "test", title = "Carried", minLevel = 1, maxLevel = 20,
	steps = {
		{ goals = { { t = "goto", map = 1429, x = 0.40, y = 0.30, text = "Go to the hill" } } },
		{ goals = { { t = "goto", map = 1429, x = 0.20, y = 0.20, text = "Go to the camp" } } },
	},
})
`;

const HELPERS = `
local GF = Polestar.UI.GuideFrame
local function findRows()
	local carried, behind = nil, nil
	for _, r in ipairs(GF.alongRows) do
		if r:IsShown() then
			if r.psCarried then carried = r end
			if r.psBehind then behind = r end
		end
	end
	return carried, behind
end
local function setKeys(t)
	local out = {}
	if type(t) == "table" then
		for k, v in pairs(t) do if v then out[#out + 1] = k end end
		table.sort(out)
	end
	return out
end
`;

test('dismissing the carried row isolates clicks, persists across /reload, and survives nil unloaded state', () => {
	// Session 1: verify row click opens QuestRoom without dismissing, while Close dismisses without opening QuestRoom.
	const [s1] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${BASE}
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
${HELPERS}
local opened = 0
Polestar.UI.ShowQuestRoom = function(mode) opened = opened + 1; lastMode = mode end
Polestar.RoutePlan.Carried = function()
	return {
		{ quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 },
		{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
	}
end
GF.Render(); stub.advance(0.5)
local row = findRows()
assert(row and row.Close and row.Close:IsShown(), "carried row and its dismiss button should show")
-- Clicking the row itself opens the hand-in list and does not dismiss.
stub.RunScript(row, "OnClick", "LeftButton")
local afterRowClick = { opened = opened, mode = lastMode, shown = row:IsShown() }
-- Clicking the × button dismisses only (no click-through to QuestRoom).
stub.RunScript(row.Close, "OnClick", "LeftButton")
stub.advance(0.2)
local afterClose = findRows()
emit({
	afterRowClick = afterRowClick,
	openedAfterClose = opened,
	hiddenAfterClose = afterClose == nil and not GF.parts.along:IsShown(),
	saved = setKeys(PolestarCharDB.carriedDismissed),
})`,
	}).emitted;

	assert.deepEqual(s1.afterRowClick, { opened: 1, mode: 'elsewhere', shown: true });
	assert.equal(s1.openedAfterClose, 1, 'clicking × must not click through to QuestRoom');
	assert.equal(s1.hiddenAfterClose, true, 'carried row and empty Still to do section hide');
	assert.deepEqual(s1.saved, [101, 102], 'dismissed quest ids saved per character');

	// Session 2: fresh /reload with PolestarCharDB.carriedDismissed restored.
	const savedLua = `{ ${s1.saved.map((q) => `[${q}] = true`).join(', ')} }`;
	const [s2] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		before: `PolestarCharDB = { carriedDismissed = ${savedLua} }`,
		script: `${BASE}
stub.login()
Polestar.Set("ui.shown", true)
${HELPERS}
-- Before QUEST_LOG_UPDATE populates the client's quest log on /reload, an empty
-- carried list must NOT wipe saved dismissal.
GF.Render(); stub.advance(0.2)
local savedBeforeLog = setKeys(PolestarCharDB.carriedDismissed)
-- Once QUEST_LOG_UPDATE arrives, while the plan cannot say yet (nil), saved dismissal stays intact.
Polestar.RoutePlan.Carried = function() return nil end
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
GF.Render(); stub.advance(0.2)
local savedAfterNil = setKeys(PolestarCharDB.carriedDismissed)
-- Once loaded with the same carried quest ids, the row stays hidden.
Polestar.RoutePlan.Carried = function()
	return {
		{ quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 },
		{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
	}
end
GF.Render(); stub.advance(0.2)
local row = findRows()
emit({
	savedBeforeLog = savedBeforeLog,
	savedAfterNil = savedAfterNil,
	hiddenAfterReload = row == nil and not GF.parts.along:IsShown(),
	savedAfterReload = setKeys(PolestarCharDB.carriedDismissed),
})`,
	}).emitted;

	assert.deepEqual(s2.savedBeforeLog, [101, 102], 'empty quest log before QUEST_LOG_UPDATE on /reload must not wipe saved dismissal');
	assert.deepEqual(s2.savedAfterNil, [101, 102], 'nil carried (unloaded) must not wipe saved dismissal');
	assert.equal(s2.hiddenAfterReload, true, 'carried row stays hidden after /reload');
	assert.deepEqual(s2.savedAfterReload, [101, 102]);
});

test('handing in a dismissed quest keeps the row hidden; empty clears saved state; a new quest id brings the row back', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${BASE}
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
${HELPERS}
local current = {
	{ quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 },
	{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
}
Polestar.RoutePlan.Carried = function() return current end
GF.Render(); stub.advance(0.2)
local r0 = findRows()
assert(r0 and r0.Close:IsShown())
stub.RunScript(r0.Close, "OnClick", "LeftButton")
stub.advance(0.2)

-- Hand in 101 (count drops from 2 -> 1): stays hidden, 101 pruned.
current = { { quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 } }
Polestar.Fire("CARRIED_CHANGED"); stub.advance(0.2)
local afterDrop = { shown = findRows() ~= nil, saved = setKeys(PolestarCharDB.carriedDismissed) }

-- Brand-new quest 103 finishes and joins {102}: row comes back and clears dismissal.
current = {
	{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
	{ quest = 103, title = "Red Linen Goods", status = "unplanned", xp = 950 },
}
Polestar.Fire("CARRIED_CHANGED"); stub.advance(0.2)
local rBack = findRows()
local afterNew = {
	shown = rBack ~= nil,
	closeShown = rBack and rBack.Close:IsShown() or false,
	count = rBack and rBack.psFacts and rBack.psFacts.count or 0,
	savedNil = PolestarCharDB.carriedDismissed == nil,
}

-- Dismiss again, then hand in all quests ({}): saved dismissed set clears cleanly.
stub.RunScript(rBack.Close, "OnClick", "LeftButton")
stub.advance(0.2)
local dismissedAgain = findRows() == nil
current = {}
Polestar.Fire("CARRIED_CHANGED"); stub.advance(0.2)
local clearedWhenEmpty = PolestarCharDB.carriedDismissed == nil

emit({ afterDrop = afterDrop, afterNew = afterNew, dismissedAgain = dismissedAgain, clearedWhenEmpty = clearedWhenEmpty })`,
	}).emitted;

	assert.deepEqual(out.afterDrop, { shown: false, saved: [102] }, 'count drop stays hidden and prunes handed-in id');
	assert.deepEqual(out.afterNew, { shown: true, closeShown: true, count: 2, savedNil: true }, 'new quest id brings the row back');
	assert.equal(out.dismissedAgain, true);
	assert.equal(out.clearedWhenEmpty, true, 'empty carried list clears CharState().carriedDismissed');
});

test('real Still to do (behind) rows have no dismiss button and stay visible when carried row is dismissed', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', ATLAS],
		script: `${BASE}
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
${HELPERS}
Polestar.Engine.GetBehind = function()
	return { { quest = 33, title = "Wolves Across the Border", zone = "Elwynn Forest", yards = 240 } }
end
Polestar.RoutePlan.Carried = function()
	return { { quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 } }
end
local function check(layout)
	Polestar.CharState().carriedDismissed = nil
	Polestar.Theme.SetLayout(layout)
	GF.Render(); GF.Layout(); stub.advance(0.3)
	local carried, behind = findRows()
	local before = {
		behindShown = behind ~= nil,
		behindHasClose = behind and behind.Close and behind.Close:IsShown() or false,
		carriedShown = carried ~= nil,
		carriedHasClose = carried and carried.Close and carried.Close:IsShown() or false,
	}
	stub.RunScript(carried.Close, "OnClick", "LeftButton")
	stub.advance(0.3)
	local c2, b2 = findRows()
	return {
		before = before,
		after = {
			carriedShown = c2 ~= nil,
			behindShown = b2 ~= nil,
			behindHasClose = b2 and b2.Close and b2.Close:IsShown() or false,
			sectionShown = GF.parts.along:IsShown(),
		},
	}
end
emit({ default = check("polestar"), atlas = check("atlas") })`,
	}).emitted;

	for (const layout of ['default', 'atlas']) {
		assert.deepEqual(out[layout].before, {
			behindShown: true,
			behindHasClose: false,
			carriedShown: true,
			carriedHasClose: true,
		}, `${layout}: only carried row gets × before dismiss`);
		assert.deepEqual(out[layout].after, {
			carriedShown: false,
			behindShown: true,
			behindHasClose: false,
			sectionShown: true,
		}, `${layout}: behind row stays visible without × after carried dismiss`);
	}
});

test('guide menu Hand in finished quests stays available while the carried row is dismissed', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${BASE}
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
${HELPERS}
Polestar.Handins.Ready = function() return { 101, 102 } end
Polestar.RoutePlan.Carried = function()
	return {
		{ quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 },
		{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
	}
end
local guided = false
Polestar.UI.GuideCarried = function() guided = true end
GF.Render(); stub.advance(0.2)
local row = findRows()
stub.RunScript(row.Close, "OnClick", "LeftButton")
stub.advance(0.2)
local hidden = findRows() == nil

local W, got = Polestar.Widgets, nil
local origShow = W.ShowMenu
W.ShowMenu = function(_, items) got = items end
GF.OpenMenu(CreateFrame("Button", nil, UIParent))
W.ShowMenu = origShow
local item
for _, it in ipairs(got or {}) do
	if it.icon == "icon-turnin" then item = it break end
end
if item and not item.disabled then item.onClick() end
emit({
	hidden = hidden,
	menuText = item and item.text or false,
	disabled = item and item.disabled or false,
	guided = guided,
})`,
	}).emitted;

	assert.equal(out.hidden, true);
	assert.equal(out.menuText, 'Hand in finished quests (2)');
	assert.equal(out.disabled, false);
	assert.equal(out.guided, true);
});

test('Atlas carried card dismisses cleanly with no duplicate card × and reappears on a new carried quest', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', ATLAS],
		script: `${BASE}
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "atlas")
Polestar.Theme.SetLayout("atlas")
${HELPERS}
local current = {
	{ quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 },
	{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
}
Polestar.RoutePlan.Carried = function() return current end
GF.Render(); GF.Layout(); stub.advance(0.5)
local row = findRows()
assert(row and row.Close and row.Close:IsShown(), "Atlas carried row shows ×")
local card = GF.parts.along:GetParent()
local dupCardClose = card and card.Close and card.Close:IsShown() or false
local m
for _, c in ipairs({ row:GetChildren() }) do
	if rawget(c, "Text") and c.Text:GetJustifyH() == "RIGHT" then m = c end
end
local _, _, _, xpRest = m.Text:GetPoint(1)
GF.parts.along.IsMouseOver = function() return true end
stub.advance(0.3)
local _, _, _, xpHover = m.Text:GetPoint(1)
local _, _, _, viewHover = m.ViewLabel:GetPoint(1)
local _, _, _, closeX = row.Close:GetPoint(1)

stub.RunScript(row.Close, "OnClick", "LeftButton")
stub.advance(0.3)
local afterDismiss = { row = findRows() ~= nil, along = GF.parts.along:IsShown(), saved = setKeys(PolestarCharDB.carriedDismissed) }

current = {
	{ quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 },
	{ quest = 102, title = "Goretusk Liver Pie", status = "unplanned", xp = 1200 },
	{ quest = 103, title = "Red Linen Goods", status = "unplanned", xp = 950 },
}
Polestar.Fire("CARRIED_CHANGED"); stub.advance(0.3)
local afterNew = { row = findRows() ~= nil, along = GF.parts.along:IsShown() }
emit({
	dupCardClose = dupCardClose,
	xpRest = -xpRest,
	xpHover = -xpHover,
	viewHover = -viewHover,
	closeRightEdge = -closeX,
	closeLeftEdge = -closeX + row.Close:GetWidth(),
	afterDismiss = afterDismiss,
	afterNew = afterNew,
})`,
	}).emitted;

	assert.equal(out.dupCardClose, false, 'no duplicate card-level × when carried is the only row');
	assert.ok(out.xpRest >= out.closeLeftEdge, `XP (${out.xpRest}) sits left of × (${out.closeLeftEdge})`);
	assert.ok(out.viewHover >= out.closeLeftEdge, `View (${out.viewHover}) sits left of × (${out.closeLeftEdge})`);
	assert.ok(out.xpHover > out.xpRest, 'XP steps left of View on hover');
	assert.deepEqual(out.afterDismiss, { row: false, along: false, saved: [101, 102] });
	assert.deepEqual(out.afterNew, { row: true, along: true });
});

test('gamepad focus activates View on A and Dismiss on X for carried rows in Default and Atlas, never dismissing behind rows', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', ATLAS],
		before: `
C_CVar = { GetCVar = function(k) if k == "GamePadEnable" then return "1" end end }
C_GamePad = { IsEnabled = function() return true end, GetAllDeviceIDs = function() return { 1 } end }
`,
		script: `${BASE}
Polestar.Set("gamepad.withMouse", true)
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
${HELPERS}
local G = Polestar.Gamepad
local function runLayout(layout)
	Polestar.CharState().carriedDismissed = nil
	Polestar.Theme.SetLayout(layout)
	Polestar.Engine.GetBehind = function()
		return { { quest = 33, title = "Wolves Across the Border", zone = "Elwynn Forest", yards = 240 } }
	end
	Polestar.RoutePlan.Carried = function()
		return { { quest = 101, title = "Westfall Stew", status = "missed", xp = 1450 } }
	end
	local opened = 0
	Polestar.UI.ShowQuestRoom = function(mode) opened = opened + 1 end
	GF.Render(); GF.Layout(); stub.advance(0.3)
	assert(G.StartFocus(), "focus mode starts")
	local F = PolestarGuideFrame
	local carried, behind = findRows()
	assert(carried and behind, "both rows present")
	-- Focus the behind row: X must NOT dismiss it.
	G.SetFocus(F, behind)
	local behindXLabel = behind.psPadXLabel or false
	stub.RunScript(PolestarPadInput, "OnGamePadButtonDown", "PAD3")
	stub.advance(0.1)
	local behindStill = behind:IsShown()
	-- Focus the carried row: A opens QuestRoom, X dismisses.
	G.SetFocus(F, carried)
	local carriedALabel = carried.psPadLabel
	local carriedXLabel = carried.psPadXLabel
	stub.RunScript(PolestarPadInput, "OnGamePadButtonDown", "PAD1")
	stub.advance(0.1)
	local afterA = { opened = opened, stillShown = carried:IsShown() }
	G.SetFocus(F, carried)
	stub.RunScript(PolestarPadInput, "OnGamePadButtonDown", "PAD3")
	stub.advance(0.2)
	local cAfter, bAfter = findRows()
	G.StopFocus()
	return {
		behindXLabel = behindXLabel,
		behindStill = behindStill,
		carriedALabel = carriedALabel,
		carriedXLabel = carriedXLabel,
		afterA = afterA,
		carriedDismissed = cAfter == nil,
		behindRemains = bAfter ~= nil,
		saved = setKeys(PolestarCharDB.carriedDismissed),
	}
end
emit({ default = runLayout("polestar"), atlas = runLayout("atlas") })`,
	}).emitted;

	for (const layout of ['default', 'atlas']) {
		assert.equal(out[layout].behindXLabel, false, `${layout}: behind row has no custom X dismiss`);
		assert.equal(out[layout].behindStill, true, `${layout}: pressing X on behind row keeps it visible`);
		assert.equal(out[layout].carriedALabel, 'View', `${layout}: A label on carried row`);
		assert.equal(out[layout].carriedXLabel, 'Dismiss', `${layout}: X label on carried row`);
		assert.deepEqual(out[layout].afterA, { opened: 1, stillShown: true }, `${layout}: A opens hand-in list without dismissing`);
		assert.equal(out[layout].carriedDismissed, true, `${layout}: X dismisses carried row`);
		assert.equal(out[layout].behindRemains, true, `${layout}: behind row remains after X dismiss`);
		assert.deepEqual(out[layout].saved, [101], `${layout}: saved dismissed set`);
	}
});
