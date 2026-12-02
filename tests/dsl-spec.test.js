'use strict';
// The compiler side of the `spec` goal and when predicate (pack format 12; docs/GUIDE_FORMAT.md,
// "Specialisations"). The JS twin of forge-guide's tests/guide/dsl_spec.rs; the engine side is
// tests/engine-spec.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { guideText, compile, plain } = require('./helpers/dsl');
const { parseWhen } = require('../tools/lib/dsl/when');
const { emitGuides } = require('../tools/lib/dsl/emit');
const { formatFor, SPEC_FORMAT, FORMAT, NEEDS } = require('../tools/lib/pack/format');

const goalsOf = (r, s = 0) => plain(r.guides[0].steps)[s].goals;
const emit = (r) => emitGuides(r.guides.map((guide) => ({ guide, source: null })), false);

test('`spec`: a specialisation to pick, named with its choice and its giver', () => {
	const r = compile(guideText(['step Choose your specialisation', '  spec 9788 npc 197 either -- plate armour', '  spec 9787 either', '  task "Not now" either']));
	assert.deepEqual(r.errors, [], r.text);
	const [armor, weapon] = goalsOf(r);
	assert.deepEqual([armor.t, armor.spell, armor.spellName, armor.specs, armor.npc, armor.either], ['spec', 9788, 'Armorsmith', [9787, 9788], 197, true]);
	assert.deepEqual([weapon.spellName, weapon.specs, weapon.npc], ['Weaponsmith', [9787, 9788], undefined]);
	assert.ok(emit(r).includes('{ t = "spec", spell = 9787, spellName = "Weaponsmith", specs = { 9787, 9788 }, either = true },\n'), emit(r));
	assert.equal(goalsOf(compile(guideText(['step Pick', '  spec 20222 "Goblin"'])))[0].spellName, 'Goblin');
	assert.deepEqual(goalsOf(compile(guideText(['step Pick', '  spec 17040'])))[0].specs, [17039, 17040, 17041]);
	assert.ok(compile(guideText(['step Pick', '  spec 100'])).errors.some((e) => e.includes('spell 100 is no profession specialisation')));
	assert.ok(compile(guideText(['step Pick', '  spec'])).errors.some((e) => e.includes('`spec` needs a spell id')));
	assert.ok(compile(guideText(['step Pick', '  spec 9788 group'])).errors.some((e) => e.includes('`group [N]` does not apply to `spec`')));
});

test('`when spec` holds for a specialisation known or picked', () => {
	assert.deepEqual(parseWhen('!spec 10660').value, { k: 'spec', neg: true, spell: 10660 });
	for (const bad of ['spec', 'spec Tribal', 'spec 0']) assert.ok(parseWhen(bad).error, bad);
	const r = compile(guideText(['step One', '  when spec 20219', '  accept 783', 'step Two', '  when !spec 20219', '  turnin 783']));
	assert.deepEqual(r.errors, [], r.text);
	assert.deepEqual(plain(r.guides[0].steps)[0].when, [{ k: 'spec', spell: 20219, specs: [20219, 20222] }]);
	assert.ok(emit(r).includes('\t\t\t\t\twhen = { { k = "spec", spell = 20219, specs = { 20219, 20222 } } },\n'), emit(r));
	assert.ok(compile(guideText(['step One', '  when spec 100', '  accept 783'])).errors.some((e) => e.includes('spell 100 is no profession specialisation')));
});

test('a guide with a `spec` goal or predicate is written in format 12, read by Polestar 0.4.4 and later', () => {
	assert.deepEqual([SPEC_FORMAT, NEEDS[SPEC_FORMAT]], [12, '0.4.4']);
	const spec = { k: 'spec', spell: 9788, specs: [9787, 9788] };
	assert.equal(formatFor([{ steps: [{ goals: [{ t: 'accept', quest: 1 }] }] }]), FORMAT);
	assert.equal(formatFor([{ steps: [{ goals: [{ t: 'spec', spell: 9788 }] }] }]), 12);
	assert.equal(formatFor([{ steps: [{ when: [spec], goals: [{ t: 'accept', quest: 1 }] }] }]), 12);
	assert.equal(formatFor([{ steps: [{ skipto: [{ to: 'end', when: spec }], goals: [{ t: 'accept', quest: 1 }] }] }]), 12);
	assert.equal(formatFor([{ steps: [{ goals: [{ t: 'accept', quest: 1 }] }], nextWhen: { 'a/b': [spec] } }]), 12);
});
