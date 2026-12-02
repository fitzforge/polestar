'use strict';
// Free mode's plans (Polestar_FreeMode/Free.lua rebuild, Core/Engine.lua Engine.ReloadTab). A plan that holds what
// the guide in the tab holds already leaves it there; one that changes it gives the tab the new guide in place (one
// evaluation; the tab neither closes nor opens, no other tab is made active in between) instead of closing the tab
// and opening it again (two evaluations, the window drawn for the neighbouring guide in between: up to 170 ms and
// 6 MB a plan in a 0.4.4 test build). A kill count that finishes no line plans nothing.
// The Codex is the synthetic tests/fixtures/codex/free-mode.json (rust/crates/forge-addontest/tests/addontest/free-mode.rs
// describes it): a level 20 Human Warrior at Marshal Hale's camp.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
const pack = writeCodexPack(codex);
after(() => pack.cleanup());

const maps = Object.entries(codex.frames)
	.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
	.join('\n');

function run(script, ui = false) {
	return runAddon({
		stubs: ui ? ['stub_world.lua', 'stub_ui.lua'] : ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 50, 50)`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml', ...(ui ? ['UI/UI.xml'] : [])] }],
		login: !ui,
		script: `${ui ? "Polestar.DB().welcomeSeen = 1; Polestar.CharState().welcomeSeen = 1; stub.login()" : ""}
local E, F, w = Polestar.Engine, Polestar.Free, stub.world
local Q = {
	[7001] = { { text = "Ridge Gnoll slain: 0/5", required = 5 } },
	[7002] = { { text = "Boar Tusk: 0/4", required = 4, type = "item" } },
	[7003] = { { text = "Marsh Lurker slain: 0/6", required = 6 } },
	[7006] = { { text = "Field Rat slain: 0/5", required = 5 } },
}
local TITLE = { [7001] = "Gnoll Trouble", [7002] = "Boar Hunt", [7003] = "Lurkers in the Marsh", [7006] = "Rat Problem" }
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
assert(Polestar.RegisterGuide({ id = "test/route", pack = "test", title = "Route", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Go west", goals = { { t = "goto", map = 9001, x = 10, y = 90, text = "West camp" } } },
} }))
E.SetGuide("test/route")
for _, q in ipairs({ 7001, 7002, 7003, 7006 }) do w.accept(q, Q[q], TITLE[q]) end
stub.advance(1)
assert(F.Start())
stub.advance(1)
-- What a plan does: the guide registered, the tab reloaded, closed or opened, the guide changed.
calls = { register = 0, reload = 0, close = 0, open = 0, changed = 0 }
local function count(t, name, key, only)
	local f = t[name]
	t[name] = function(a, ...)
		if not only or only(a) then calls[key] = calls[key] + 1 end
		return f(a, ...)
	end
end
count(Polestar, "RegisterGuide", "register", function(def) return def and def.id == "lookup/free/log" end)
count(E, "ReloadTab", "reload")
count(E, "CloseTab", "close")
count(E, "OpenTab", "open")
Polestar.On("GUIDE_CHANGED", function() calls.changed = calls.changed + 1 end)
local function titles()
	local out = {}
	for i = 1, E.GetStepCount() do out[i] = E.GetStepView(i).title end
	return table.concat(out, " | ")
end
local function state()
	local tabs, active = E.GetTabs()
	local ids = {}
	for i, t in ipairs(tabs) do ids[i] = t.guideId end
	local r = { tabs = table.concat(ids, " "), active = active, guide = E.GetGuide().id, step = E.GetStepIndex(), titles = titles() }
	for k, v in pairs(calls) do r[k] = v; calls[k] = 0 end
	return r
end
${script}`,
	}).emitted;
}

test('a kill that finishes no line plans nothing; a plan that changes nothing keeps the guide in its tab', () => {
	const [tick, same] = run(`
local before = E.GetGuide()
w.progress(7001, 1, 2)
stub.advance(1)
local r = state()
r.kept = E.GetGuide() == before
emit(r)
-- A plan now (its why line may say "started"), then the same plan again.
F.Plan(true)
stub.advance(1)
state()
before = E.GetGuide()
F.Plan(true)
stub.advance(1)
r = state()
r.kept = E.GetGuide() == before
emit(r)`);
	assert.equal(tick.register, 0, 'no plan for a kill count');
	assert.equal(tick.reload, 0);
	assert.equal(tick.kept, true);
	assert.equal(same.register, 0, 'the same plan: nothing registered');
	assert.equal(same.reload, 0);
	assert.equal(same.changed, 0, 'the window is not redrawn for it');
	assert.equal(same.kept, true);
});

test('a plan that changes the guide gives the tab the new one in place, active where it was, in one evaluation', () => {
	const [before, turned] = run(`
emit(state())
w.progress(7001, 1, 5)
w.turnIn(7001)
stub.advance(1)
emit(state())`);
	assert.equal(before.guide, 'lookup/free/log');
	assert.equal(turned.register, 1, 'one plan for the hand-in');
	assert.equal(turned.reload, 1, 'reloaded in its tab');
	assert.equal(turned.close, 0, 'never closed');
	assert.equal(turned.open, 0, 'nor opened again');
	assert.equal(turned.changed, 1, 'one GUIDE_CHANGED, for Free mode');
	assert.equal(turned.tabs, before.tabs, 'the tabs in the same order');
	assert.equal(turned.active, before.active, 'Free mode still the active tab');
	assert.equal(turned.guide, 'lookup/free/log');
	assert.equal(turned.step, 1, 'placed afresh: its first open quest live');
	assert.ok(!turned.titles.includes('Gnoll Trouble'), `the handed-in quest left the plan: ${turned.titles}`);
	assert.equal(turned.titles.split(' | ').length, before.titles.split(' | ').length - 1);
});

test('a changed first quest reports the reason once, not a replan of the same quest (#5117)', () => {
	const [out] = run(`
F.Pin(7001, true)
stub.advance(1)
local notices = {}
Polestar.On("FREE_QUEST_CHANGED", function(text) notices[#notices + 1] = text end)
F.Plan(true)
stub.advance(1)
local same = #notices
w.progress(7001, 1, 5)
w.turnIn(7001)
stub.advance(1)
F.Plan(true)
stub.advance(1)
emit({ same = same, notices = notices })`);
	assert.equal(out.same, 0);
	assert.equal(out.notices.length, 1);
	assert.match(out.notices[0], /^Next: .*Gnoll Trouble handed in$/);
});

test('the Free mode quest change appears in the banner and expires', () => {
	const [out] = run(`
local GF = Polestar.UI.GuideFrame
F.Pin(7001, true)
stub.advance(1)
w.progress(7001, 1, 5)
w.turnIn(7001)
stub.advance(1)
local kind, n = GF.BannerNotice()
stub.advance(6)
emit({ kind = kind or false, text = n and n.text or false, after = GF.BannerNotice() or false })`, true);
	assert.equal(out.kind, 'freeQuest');
	assert.match(out.text, /^Next: .*Gnoll Trouble handed in$/);
	assert.notEqual(out.after, 'freeQuest');
});

test('a new quest says it was taken, and pinning an already held quest does not', () => {
	const [out] = run(`
local notices = {}
Polestar.On("FREE_QUEST_CHANGED", function(text) notices[#notices + 1] = text end)
w.accept(7007, {{ text = "Gnoll slain: 0/5", required = 5 }}, "Gnoll Bounty")
F.Pin(7007, true)
stub.advance(1)
F.Pin(7002, true)
stub.advance(1)
emit(notices)`);
	assert.match(out[0], /^Next: Gnoll Bounty · you took it$/);
	assert.match(out[1], /^Next: Boar Hunt · /);
	assert.doesNotMatch(out[1], /you took it/);
});

test('a newly ready quest is identified as ready to hand in', () => {
	const [out] = run(`
F.Pin(7001, true)
stub.advance(1)
local notices = {}
Polestar.On("FREE_QUEST_CHANGED", function(text) notices[#notices + 1] = text end)
w.progress(7002, 1, 4)
F.Pin(7002, true)
stub.advance(1)
emit(notices)`);
	assert.match(out[0], /^Next: Boar Hunt · Boar Hunt is ready to hand in$/);
});
