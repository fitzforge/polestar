'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const id = 'lookup/weekly/current';
const fixture = `
stub.world.level = 60
local W, E = Polestar.Weekly, Polestar.Engine
local rows = {
	{ key="pix", name="In Demand", status="2 / 3" },
	{ key="barrow", name="The Barrow Deeps", status="5 / 8" },
	{ key="hyjal", name="Hyjal Summit", status="Cleared", done=true },
}
W.Rows = function() return rows end
W.Refresh = function() end
W.ResetText = function() return "Resets in 2d 14h" end
W.Route = function(row)
	if row.done or row.skipped then return nil end
	return { title=row.name, text="Go to "..row.name, map=1429, x=row.key=="pix" and 42 or 62, y=57 }
end
W.Skip = function(key, on)
	for _, r in ipairs(rows) do if key==r.key then r.skipped = on end end
	Polestar.Fire("WEEKLY_CHANGED")
end
stub.login()
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.6)
local GF = Polestar.UI.GuideFrame
local function flush() stub.advance(0.5); GF.Render() end
local function x() return E.GetWaypoint() and E.GetWaypoint().x end
`;
function run(script, saved) {
	return runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], saved: saved ? { Polestar: saved } : undefined,
		script: fixture + script }).emitted[0];
}

test('the weekly tab updates its destination in place and keeps activity progress separate', () => {
	const out = run(`
local id = W.Open("pix")
flush()
local first = x()
local frame = GF.RegionFrame("weekly")
local shown = frame and frame:IsShown()
local foot = GF.parts.foot:IsShown()
W.Open("barrow")
flush()
local second = x()
rows[2].done=true
Polestar.Fire("WEEKLY_CHANGED")
flush()
emit({id=id, kind=E.GuideKind(), shown=shown, foot=foot, first=first, second=second, tabs=#E.GetTabs(), back=x()})`);
	assert.deepEqual(out, { id, kind: 'weekly', shown: true, foot: false, first: 42, second: 62, tabs: 1, back: 42 });
});

test('skip lasts for this week and an idle tab starts again on reset', () => {
	const out = run(`
local id = W.Open("pix")
flush()
E.Skip()
flush()
local skip = x()
rows[2].done=true
Polestar.Fire("WEEKLY_CHANGED")
flush()
local idle = E.GetWaypoint()==nil and E.GetStepIndex()==1
rows[1].skipped=false
Polestar.Fire("WEEKLY_CHANGED")
flush()
emit({skip=skip,idle=idle,reset=x(),saved=not not Polestar.CharState().skipped[id]})`);
	assert.deepEqual(out, { skip: 62, idle: true, reset: 42, saved: false });
});

test('the saved weekly tab comes back without a separate guide pack', () => {
	const out = run(`
flush()
emit({kind=E.GuideKind(),tabs=#E.GetTabs(),x=x()})`,
	`PolestarCharDB = { tabs = { "${id}" }, activeTab=1 }`);
	assert.deepEqual(out, { kind: 'weekly', tabs: 1, x: 42 });
});

// Load the whole addon here. The menu, tab and arrow should all observe
// the same changes to the quest log without anyone reopening the guide.
function play(script, saved) {
	return runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'],
		saved: saved ? { Polestar: saved } : undefined,
		before: `
local w = stub.world
w.level = 60
local reset = GetServerTime() + 120
C_DateAndTime = { GetSecondsUntilWeeklyReset = function() return reset - GetServerTime() end }
local raids = {}
function GetNumSavedInstances() return #raids end
function GetSavedInstanceInfo(i)
	local r = raids[i]
	return r[1], i, reset-GetServerTime(), 1, true, false, 1, true, 10, "", r[3], r[2]
end`,
		script: `
local ns = Polestar
local E, W, EG, GF = ns.Engine, ns.Weekly, ns.UI.EndGame, ns.UI.GuideFrame
local function flush() stub.advance(.4); stub.advance(.2) end
local function frame() return GF.RegionFrame("weekly") end
local function x() return E.GetWaypoint() and E.GetWaypoint().x or 0 end
local function other(i)
	local key = "test/other-"..i
	ns.RegisterGuide({id=key, pack="test", category="Reputation", title="Reputation "..i,
		steps={{goals={{t="task", text="Reputation"}}}}})
	assert(E.OpenTab(key))
end
stub.login()
stub.fire("QUEST_LOG_UPDATE")
ns.RegisterPack({addon="Polestar_Test",id="test",format=1,title="Test",author="Test",version="1",license="MIT"})
flush()
${script}`,
	}).emitted;
}

test('menu to Pix, remaining wing, return to Pix and next raid with one live tab', () => {
	const [start, wing, compact, ready, next, locked, cleared, reset] = play(`
EG.Show("pix")
EG.details.Primary:Click()
flush()
emit({E.GuideKind(), x(), frame().psCount})
w.accept(96076, {{text="Felvine Seed", fulfilled=1}, {text="Earthstone Diamond Pinky Ring"},
	{text="Ancient Memento", fulfilled=1}}, "In Demand - Ancient Elven Curiosities")
flush()
emit({x(), frame().Rows[1].Name:GetText(), frame().Action:GetText(), frame().Rows[1].Status:GetText()})
ns.Set("ui.compact", true)
flush()
emit({frame().psCount, frame().Rows[1].Name:GetText(), frame().Note:IsShown()})
ns.Set("ui.compact", false)
w.finish(96076)
flush()
emit({x(), frame().Action:GetText()})
w.turnIn(96076)
flush()
emit({W.Row("pix").done, x(), #E.GetTabs()})
raids = {{"Barrow Deeps", 5, 8}, {"Hyjal Summit", 13, 13}}
stub.fire("UPDATE_INSTANCE_INFO")
flush()
emit({frame().Rows[2].Status:GetText(), W.Row("hyjal").done, x()})
raids[1][2] = 8
stub.fire("UPDATE_INSTANCE_INFO")
flush()
emit({frame().Rows[1].Name:GetText(), frame().psCount, frame().Attune and frame().Attune:IsShown(), x()})
W.Skip("onyxia", true)
W.Hide("hyjal", true)
raids = {}
reset = reset + 604800
stub.advance(121)
flush()
emit({x(), frame().psCount, W.Row("onyxia").skipped, W.Row("hyjal").hidden, #E.GetTabs()})`);
	assert.deepEqual(start, ['weekly', 28.45, 5]);
	assert.deepEqual(wing, [62.7, 'Dire Maul North', 'Defeat King Gordok.', '2 / 3']);
	assert.deepEqual(compact, [1, 'Dire Maul North', false]);
	assert.deepEqual(ready, [28.45, 'Turn in the weekly quest to Pix Xizzix.']);
	assert.deepEqual(next, [true, 49.79, 1]);
	assert.deepEqual(locked, ['5 / 8 bosses', true, 49.79]);
	assert.deepEqual(cleared, ["Onyxia's Lair", 2, true, 0]);
	assert.deepEqual(reset, [28.45, 4, false, true, 1]);
});

test('background updates respect the active guide and never replace a sixth tab', () => {
	const [active, returned, full] = play(`
W.Open("pix")
flush()
other(1)
w.accept(96076, {1, 1, 1})
flush()
emit({E.GetGuide().id, #E.GetTabs()})
E.SelectTab(1)
flush()
emit({E.GetGuide().id, x(), frame().Rows[1].Name:GetText()})
E.CloseTab(1)
for i = 2, 6 do other(i) end
local opened, reason = W.Open("barrow")
flush()
emit({opened or false, reason, #E.GetTabs(), E.GetGuide().id})`);
	assert.deepEqual(active, ['test/other-1', 2]);
	assert.deepEqual(returned, [id, 64.8, 'Dire Maul East']);
	assert.deepEqual(full, [false, 'tabs', 6, 'test/other-6']);
});

test('weekly checkmarks respect the selected activity and never mark the currency balance', () => {
	const [invalid, marked, reals, restored] = play(`
W.Open("barrow")
flush()
emit({E.ToggleGoal(2, 1), W.Row("barrow").done})
E.ToggleGoal(1, 1)
flush()
emit({W.Row("barrow").manual, x()})
W.Open("reals")
flush()
emit({E.ToggleGoal(1, 1), E.Skip() or false, W.Row("reals").done})
W.Mark("barrow", false)
flush()
frame().Rows[2]:Click()
flush()
emit({W.Row("barrow").done, x()})`);
	assert.deepEqual(invalid, [false, false]);
	assert.deepEqual(marked, [true, 28.45]);
	assert.deepEqual(reals, [false, false, false]);
	assert.deepEqual(restored, [false, 49.79]);
});

test('a reload keeps the chosen raid until the next reset, and a fresh week starts with Pix', () => {
	const [before, after] = play(`
emit({x(), W.GuideModel().active.key})
W.Open("hyjal")
flush()
reset = reset + 604800
stub.advance(121)
flush()
emit({x(), W.GuideModel().active.key})`,
	`PolestarCharDB = { tabs = { "${id}" }, activeTab = 1,
		weekly = {week = {since = GetServerTime(), reset = GetServerTime() + 120, focus = "barrow"}} }`);
	assert.deepEqual(before, [49.79, 'barrow']);
	assert.deepEqual(after, [28.45, 'pix']);
});

test('the Weekly view is reserved for its own tab and works in Lite Mode with Lookup off', () => {
	const [result] = play(`
ns.SetLiteMode(true)
ns.Set("lookup.enabled", false)
EG.Show("pix")
EG.details.Primary:Click()
flush()
emit({E.GetGuide().id, frame():IsVisible(), ns.GuideKinds.Of({kind="weekly",id="test/weekly",category="Reputation"})})`);
	assert.deepEqual(result, [id, true, 'reputation']);
});

test('one turn-in left shows the NPC, quest and balance, with no route reset commands', () => {
	const [last, menu, done] = play(`
W.SetEnabled("raids", false)
w.accept(96076, {1, 1, 1}, "In Demand - Ancient Elven Curiosities")
w.finish(96076)
W.Open("pix")
flush()
local f = frame()
emit({f.psCount, f.Rows[1].Name:GetText(), f.Rows[2].psActivity.key, f.Action:GetText(), x()})
local commands = {}
ns.Widgets.ShowMenu = function(_, items)
	for _, entry in ipairs(items) do if entry.text then commands[entry.text] = true end end
end
GF.OpenMenu(GF.menuButton)
emit(commands)
w.turnIn(96076)
flush()
emit({f.Action:GetText(), x(), E.Skip() or false, #ns.Errors()})`);
	assert.deepEqual(last, [2, 'Pix Xizzix', 'reals', 'In Demand - Ancient Elven Curiosities', 28.45]);
	assert.equal(menu['End Game'], true);
	for (const text of ['All steps', 'Reset everything', 'Reset guide progress']) assert.equal(menu[text], undefined);
	assert.deepEqual(done, ['No weekly activities left.', 0, false, 0]);
});
