'use strict';
// A quest abandoned while Free mode or the hand-in guide is open (#5360, Kyressa: Free mode asked about "the quest",
// no name, "no longer in your quest log", and asked again after Skip). Both guides are made of the quest log
// (`followsLog`): the quest just leaves them with their next build, nothing to ask, and it is not marked skipped
// for when the player takes it again (Engine.lua Own.retakeAsk).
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

function run(start, log) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 22, 72)`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, w = Polestar.Engine, stub.world
${log}
stub.advance(1)
assert(${start})
stub.advance(2)
local function snap()
	local q = E.LostQuestion()
	local skips = Polestar.CharState().skippedQuests
	emit({ lost = q or false, skipped = type(skips) == "table" and skips[7003] or false, steps = E.GetStepCount() })
end
snap()
w.abandon(7003)
stub.advance(0.1)
snap()
stub.advance(2)
snap()`,
	}).emitted;
}

test('Free mode: an abandoned quest leaves the plan, nothing asked (#5360)', () => {
	const out = run('Polestar.Free.Start()', `w.accept(7003, { { text = "Marsh Lurker slain: 0/6", required = 6 } }, "Lurkers in the Marsh")
w.accept(7001, { { text = "Boar slain: 0/6", required = 6 } }, "Boars")`);
	assert.equal(out[0].steps, 2);
	for (const o of out.slice(1)) {
		assert.equal(o.lost, false, 'no "no longer in your quest log" question');
		assert.equal(o.skipped, false, 'not skipped for when it is taken again');
	}
	assert.equal(out[2].steps, 1, 'its step gone');
});

test('the hand-in guide: an abandoned finished quest leaves it, nothing asked', () => {
	const out = run('Polestar.Handins.Start()', `w.accept(7003, { { text = "Marsh Lurker slain: 6/6", required = 6, fulfilled = 6, finished = true } }, "Lurkers in the Marsh")
w.accept(7001, { { text = "Boar slain: 6/6", required = 6, fulfilled = 6, finished = true } }, "Boars")`);
	for (const o of out.slice(1)) {
		assert.equal(o.lost, false, 'no "no longer in your quest log" question');
		assert.equal(o.skipped, false);
	}
});
