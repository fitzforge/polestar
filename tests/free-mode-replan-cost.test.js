'use strict';
// A Free mode plan's cost per frame (#b41c680e's perf log: the plan timer, 59 ms in one frame, 18 hitches over 50 ms in
// 9 minutes). Measured on the report's log with the 0.4.4.3-rc1 data: most of it was the guide window working out the
// quests "off the route" (RoutePlan.OffRoute), every guide's chain anew each time Free mode registered its guide, and
// the plan's travel estimates and the guide's reload shared one frame. Now Free mode's guide, made of the quest log,
// leaves nothing off its route without working anything out, and its guide is taken up the frame after the plan.
// The Codex is tests/fixtures/codex/free-mode.json (rust/crates/forge-addontest/tests/addontest/free-mode.rs).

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

test('a plan that changes the order: its frame plans, the next takes the guide up, and no route chain is worked out', () => {
	const [o] = runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 55, 55)`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, G, w = Polestar.Engine, Polestar.Free, Polestar.Guides, stub.world
w.accept(7003, { { text = "Marsh Lurker slain: 0/6", required = 6 } }, "Lurkers in the Marsh")
w.accept(7001, { { text = "Ridge Gnoll slain: 0/5", required = 5 } }, "Gnoll Trouble")
stub.advance(1)
assert(F.Start())
stub.advance(2)
local reloads, lists = 0, 0
local reload, list = E.ReloadTab, G.List
E.ReloadTab = function(...) reloads = reloads + 1; return reload(...) end
G.List = function(...) lists = lists + 1; return list(...) end
local before = E.GetStepView(1).title
-- Over to the marsh: the lurkers are nearer now than the gnolls.
w.moveTo(9001, 16, 16)
F.Plan(true)
local planFrame = { reloads = reloads, title = E.GetStepView(1).title }
stub.advance(0.1)
-- What the guide window asks on each step change (its "quests off your route" line).
local off = Polestar.RoutePlan.OffRoute()
emit({ before = before, planFrame = planFrame, reloads = reloads, after = E.GetStepView(1).title, lists = lists, off = #off })`,
	}).emitted;
	assert.notEqual(o.after, o.before, 'the order changed');
	assert.equal(o.planFrame.reloads, 0, "the plan's frame does not take the guide up");
	assert.equal(o.planFrame.title, o.before);
	assert.equal(o.reloads, 1, 'the next frame does');
	assert.equal(o.off, 0, "every quest in the log is Free mode's");
	assert.equal(o.lists, 0, 'no guide chain worked out for the quests off the route');
});
