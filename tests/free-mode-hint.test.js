'use strict';
// Free mode's zone hint ("Quests for your level", Polestar_FreeMode/Free.lua hintStep): what its goal's line says
// (#5347: "Go to Cassandra Wheeler · For Elling Trias's quests", read off the step after it by the Engine's travel
// purpose) and which quests it counts (#5391: Field Captain Korlian's quests, not seen on Forever yet).
// The Codex is tests/fixtures/codex/free-mode.json (rust/crates/forge-addontest/tests/addontest/free-mode.rs
// describes it); `unseen` marks quests of Merrow Fields as not seen on Forever yet.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const packs = [];
after(() => { for (const p of packs) p.cleanup(); });

function run(script, unseen = []) {
	const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
	for (const q of unseen) codex.quests[q].unseen = true;
	const pack = writeCodexPack(codex);
	packs.push(pack);
	const maps = Object.entries(codex.frames)
		.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
		.join('\n');
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 10, 90)
w.complete({ 7001, 7002, 7003, 7004, 7005, 7106, 7110 })`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
${script}`,
	}).emitted;
}

test('the hint\'s goal says nothing of a quest after it that it does not lead to (#5347)', () => {
	// A quest in the log the Codex cannot place: its step comes after the hint, and is not what the hub is for.
	const [o] = run(`
w.accept(99001, { { text = "Somewhere: 0/1", required = 1 } }, "The Missing Diplomat")
stub.advance(1)
assert(F.Start())
stub.advance(2)
local v = E.GetStepView(1)
emit({ title = v.title, purpose = v.goals[1].purposeText or false, steps = E.GetStepCount() })`);
	assert.equal(o.title, 'Quests for your level');
	assert.equal(o.steps, 2, 'the unplaced quest after it');
	assert.equal(o.purpose, false, `no "For …" line: ${o.purpose}`);
});

test('quests not seen on Forever yet are not counted, nor led to (#5391)', () => {
	const [all, unseen] = [
		run(`assert(F.Start()) stub.advance(2) emit({ note = E.GetStepView(1).note })`)[0],
		run(`assert(F.Start()) stub.advance(2) emit({ note = E.GetStepView(1).note })`, ['7101', '7102'])[0],
	];
	assert.equal(all.note, '4 quests for your level, 3 of them here.');
	assert.equal(unseen.note, '2 quests for your level, 1 of them here.', unseen.note);
});
