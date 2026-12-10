'use strict';
// What the player chooses in Free mode stays chosen across its plans (Polestar_FreeMode/Free.lua). A plan that changes
// the guide gives the tab the new one placed afresh at its first quest (Engine.ReloadTab), so a quest picked in the
// list (Engine.Goto) is pinned: it stays first through another quest's progress, a zone change and a /reload's plan
// until it is handed in, abandoned or unpinned.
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

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 50, 50)`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
local Q = {
	[7001] = { { text = "Ridge Gnoll slain: 0/5", required = 5 } },
	[7002] = { { text = "Boar Tusk: 0/4", required = 4, type = "item" } },
	[7003] = { { text = "Marsh Lurker slain: 0/6", required = 6 } },
	[7006] = { { text = "Field Rat slain: 0/5", required = 5 } },
}
local TITLE = { [7001] = "Gnoll Trouble", [7002] = "Boar Hunt", [7003] = "Lurkers in the Marsh", [7006] = "Rat Problem" }
for _, q in ipairs({ 7001, 7002, 7003, 7006 }) do w.accept(q, Q[q], TITLE[q]) end
stub.advance(1)
assert(F.Start())
stub.advance(1)
local function titles()
	local out = {}
	for i = 1, E.GetStepCount() do out[i] = E.GetStepView(i).title end
	return out
end
local function stepOf(title)
	for i, t in ipairs(titles()) do if t == title then return i end end
end
local function live()
	local i = E.GetStepIndex()
	return i and E.GetStepView(i).title or nil
end
${script}`,
	}).emitted;
}

test('a quest picked in the list stays first through another quest\'s progress, a zone change and a new plan', () => {
	const [start, picked, other, zone, plan, handed] = run(`
emit({ titles = titles(), live = live() })
-- The marsh is the furthest: the plan puts it last. The player clicks it in the list.
E.Goto(stepOf("Lurkers in the Marsh"))
stub.advance(1)
emit({ live = live(), first = titles()[1], pinned = F.Pinned() })
-- Another quest becomes ready: a plan that changes the guide.
w.progress(7002, 1, 4)
stub.advance(1)
emit({ live = live(), first = titles()[1] })
-- Into the next zone and back: the plan runs again with the player far from everything.
w.moveTo(9002, 50, 50)
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(1)
emit({ live = live(), first = titles()[1] })
-- A /reload's plan reads the saved pin.
F.Plan(true)
stub.advance(1)
emit({ live = live(), saved = PolestarCharDB.free.pin })
-- Handed in, the quest takes its pin with it.
w.progress(7003, 1, 6)
w.turnIn(7003)
stub.advance(1)
emit({ pinned = F.Pinned() or false, titles = titles() })`);
	assert.notEqual(start.live, 'Lurkers in the Marsh', 'the marsh is not first by itself');
	assert.equal(picked.live, 'Lurkers in the Marsh');
	assert.equal(picked.first, 'Lurkers in the Marsh', 'the plan puts the picked quest first');
	assert.equal(picked.pinned, 7003);
	assert.equal(other.live, 'Lurkers in the Marsh', 'another quest ready does not take the arrow back');
	assert.equal(zone.live, 'Lurkers in the Marsh', 'no zone hint or nearer quest before the picked one');
	assert.equal(zone.first, 'Lurkers in the Marsh');
	assert.equal(plan.live, 'Lurkers in the Marsh');
	assert.equal(plan.saved, 7003, 'saved for the character');
	assert.equal(handed.pinned, false);
	assert.ok(!handed.titles.includes('Lurkers in the Marsh'), handed.titles.join(' | '));
});

test('looking back at the live step pins nothing', () => {
	const [out] = run(`
local first = live()
E.Goto(E.GetLiveStep())
stub.advance(1)
emit({ first = first, live = live(), pinned = F.Pinned() or false })`);
	assert.equal(out.live, out.first);
	assert.equal(out.pinned, false);
});
