'use strict';
// A quest skipped in Free mode's list stays skipped across its plans (Polestar_FreeMode/Free.lua). Each plan orders
// the steps anew, so the Engine keeps a skip with its quest's step (the guide's `reorders`, Engine Own.matchKeys)
// rather than its number, and the plan puts the skipped quests last; the character keeps them (CharState().free.skip)
// for a /reload's first plan. Clicking the step, the skip's Undo or pinning the quest brings it back.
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

// A run: the four quests in the log from the start (`at`: where the player stands), Free mode on (`saved`: the
// character's saved state, as a /reload brings it back).
function run(script, { at = '50, 50', saved } = {}) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, ${at})
local Q = {
	[7001] = { { text = "Ridge Gnoll slain: 0/5", required = 5 } },
	[7002] = { { text = "Boar Tusk: 0/4", required = 4, type = "item" } },
	[7003] = { { text = "Marsh Lurker slain: 0/6", required = 6 } },
	[7006] = { { text = "Field Rat slain: 0/5", required = 5 } },
}
local TITLE = { [7001] = "Gnoll Trouble", [7002] = "Boar Hunt", [7003] = "Lurkers in the Marsh", [7006] = "Rat Problem" }
for _, q in ipairs({ 7001, 7002, 7003, 7006 }) do w.accept(q, Q[q], TITLE[q]) end`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		saved: saved ? { Polestar: saved } : undefined,
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
stub.fire("QUEST_LOG_UPDATE")
stub.advance(1)
if not F.IsOn() then assert(F.Start()) end
stub.advance(1)
local function titles()
	local out = {}
	for i = 1, E.GetStepCount() do out[i] = E.GetStepView(i).title end
	return out
end
local function live()
	local i = E.GetStepIndex()
	return i and E.GetStepView(i).title or nil
end
-- The saved variables as Lua source, for the next run's /reload.
local function dump(v)
	if type(v) == "table" then
		local parts = {}
		for k, x in pairs(v) do
			parts[#parts + 1] = "[" .. (type(k) == "string" and string.format("%q", k) or tostring(k)) .. "] = " .. dump(x)
		end
		return "{ " .. table.concat(parts, ", ") .. " }"
	end
	return type(v) == "string" and string.format("%q", v) or tostring(v)
end
${script}`,
	}).emitted;
}

function skipped() {
	return `
local function skipped()
	local o = {}
	for i = 1, E.GetStepCount() do
		local v = E.GetStepView(i)
		if v.skipped then o[#o + 1] = v.title end
	end
	return o
end`;
}

test('a skipped quest stays skipped and last through new plans and a zone change', () => {
	const [start, skip, plan, zone, pinned] = run(`${skipped()}
emit({ titles = titles(), live = live() })
E.Skip()
stub.advance(1)
emit({ live = live(), skipped = skipped() })
-- A few steps away the order changes: Boar Hunt's boars nearer than the rats.
w.moveTo(9001, 31, 50)
F.Plan(true)
stub.advance(1)
emit({ titles = titles(), live = live(), skipped = skipped(), saved = PolestarCharDB.free.skip })
w.moveTo(9002, 50, 50)
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.advance(1)
emit({ titles = titles(), live = live(), skipped = skipped() })
-- Pinned, it is back and first.
for i, t in ipairs(titles()) do if E.GetStepView(i).skipped then F.Pin(E.GetGuide().steps[i].goals[1].quest, true) end end
stub.advance(1)
emit({ live = live(), skipped = skipped(), saved = PolestarCharDB.free.skip or false })`);
	const first = start.live;
	assert.deepEqual(skip.skipped, [first]);
	assert.notEqual(skip.live, first);
	assert.notEqual(plan.titles[0], first, 'a new plan does not put it first again');
	assert.equal(plan.titles.at(-1), first, 'it comes last');
	assert.deepEqual(plan.skipped, [first], 'still skipped');
	assert.notEqual(plan.live, first);
	assert.ok(Object.values(plan.saved).length === 1, `kept for the character: ${JSON.stringify(plan.saved)}`);
	assert.deepEqual(zone.skipped, [first], 'a zone change keeps it skipped');
	assert.notEqual(zone.live, first);
	assert.equal(pinned.live, first, 'pinned: back and first');
	assert.equal(Object.keys(pinned.skipped).length, 0);
	assert.equal(pinned.saved, false);
});

test('a /reload keeps the skips: its first plan, made from the saved state alone, puts them last and skipped', () => {
	const [before] = run(`${skipped()}
local first = live()
-- Skipped, then a /reload at once: no plan in between, the step still first.
E.Skip()
stub.advance(1)
stub.fire("PLAYER_LOGOUT")
emit({ first = first, db = "PolestarDB = " .. dump(PolestarDB) .. "\\nPolestarCharDB = " .. dump(PolestarCharDB) })`);
	const first = before.first;
	// Back at the boars, where the order differs: each quest's step has another number than before.
	const [after, back] = run(`${skipped()}
emit({ titles = titles(), live = live(), skipped = skipped() })
-- A click on the skipped step brings it back.
for i, t in ipairs(titles()) do if t == "${first}" then E.Goto(i) end end
stub.advance(1)
F.Plan(true)
stub.advance(1)
emit({ skipped = skipped(), saved = PolestarCharDB.free.skip or false })`, { at: '31, 50', saved: before.db });
	assert.equal(after.titles.at(-1), first, after.titles.join(' | '));
	assert.deepEqual(after.skipped, [first]);
	assert.notEqual(after.live, first);
	assert.equal(Object.keys(back.skipped).length, 0, 'unskipped');
	assert.equal(back.saved, false);
});
