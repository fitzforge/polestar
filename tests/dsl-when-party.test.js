'use strict';
// `when party [N]` (docs/GUIDE_FORMAT.md, "Conditions checked during play"): the JS compiler side of
// forge-guide's dsl_when_party.rs test (rust/crates/forge-guide/tests/parity.sh keeps the two compilers'
// output equal). The predicate, its size, its errors, the warning for a step that asks for a party and
// for no party, the emitted table and pack format 14. The engine: tests/engine-when-party.test.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { guideText, lineOf, compile, plain } = require('./helpers/dsl');
const { parseWhen, KINDS } = require('../tools/lib/dsl/when');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { emitGuides } = require('../tools/lib/dsl/emit');
const { formatFor, NEEDS, PARTY_FORMAT } = require('../tools/lib/pack/format');

const parse = (text) => {
	const diag = new Diagnostics();
	const ast = parseGuide(text, 'x.guide', diag);
	return { ast, errors: diag.sorted().filter((d) => d.severity === 'error').map((d) => `${d.line}: ${d.message}`) };
};
const whens = (r) => plain(r.guides[0].steps).map((s) => s.when);

test('when party parses bare, with a size, or negated', () => {
	assert.deepEqual([parseWhen('party'), parseWhen('PARTY')], [{ value: { k: 'party' } }, { value: { k: 'party' } }]);
	assert.deepEqual(parseWhen('!party'), { value: { k: 'party', neg: true } });
	assert.deepEqual(parseWhen('party 3'), { value: { k: 'party', n: 3 } });
	assert.deepEqual(parseWhen('!party 5'), { value: { k: 'party', neg: true, n: 5 } });
	assert.equal(KINDS[KINDS.length - 1], 'party');
	const text = guideText(['step One', '  when party', '  accept 783', 'step Two', '  when !party 3', '  note Alone, or with one friend.']);
	const { ast, errors } = parse(text);
	assert.deepEqual(errors, []);
	assert.deepEqual(plain(ast.steps[0].when), [{ k: 'party', line: lineOf(text, 'when party') }]);
	assert.deepEqual(plain(ast.steps[1].when), [{ k: 'party', neg: true, n: 3, line: lineOf(text, 'when !party 3') }]);
});

test('a size outside 2 to 5, or anything but a size after it, is an error at its line', () => {
	const size = '`party` takes nothing or the least size of the party: party [N]';
	for (const [line, message] of [['when party 1', 'malformed party size "1" (2 to 5 players)'], ['when party 6', 'malformed party size "6" (2 to 5 players)'],
		['when party 039', 'malformed party size "039" (2 to 5 players)'], ['when party three', size], ['when party 3 4', size], ['when party 2.5', size], ['when party 3x', size]]) {
		assert.deepEqual(parseWhen(line.slice(5)), { error: message }, line);
		const text = guideText(['step One', `  ${line}`, '  accept 783']);
		assert.deepEqual(parse(text).errors, [`${lineOf(text, line)}: ${message}`], line);
	}
	assert.deepEqual(parseWhen('!party 1'), { error: 'malformed party size "1" (2 to 5 players)' });
	assert.deepEqual(parseWhen('!party now'), { error: size });
});

test('the predicate keeps its size through the compiler, on a step, a skipto or a next option, and the pack is written in format 14', () => {
	const r = compile(guideText(['step One', '  when party 3', '  note Together.', 'step Two', '  when !party', '  note Alone, or with a friend.']));
	assert.deepEqual([r.errors, r.warnings], [[], []], r.text);
	assert.deepEqual(whens(r), [[{ k: 'party', n: 3 }], [{ k: 'party', neg: true }]]);
	assert.match(emitGuides(r.guides.map((guide) => ({ guide }))), /\n\t\t\t\t\twhen = \{ \{ k = "party", n = 3 \} \},\n/);
	assert.equal(formatFor(r.guides), PARTY_FORMAT);
	assert.deepEqual([PARTY_FORMAT, NEEDS[PARTY_FORMAT]], [14, '0.5.0']);
	const jump = compile(guideText(['step One', '  skipto grouped when !party', '  accept 783', 'step Walk', '  turnin 783', 'step Grouped', '  label grouped', '  note Together.']));
	assert.deepEqual([jump.errors, jump.warnings], [[], []], jump.text);
	assert.deepEqual(plain(jump.guides[0].steps)[0].skipto, [{ to: 'grouped', when: { k: 'party', neg: true } }]);
	assert.equal(formatFor(jump.guides), PARTY_FORMAT);
	const friend = ['guide t/friend', 'title Friend', 'faction Alliance', 'levels 10-20', 'zone Elwynn Forest', 'pitch With a friend.', '', 'step Start', '  note Go on.', ''].join('\n');
	const main = ['guide t/main', 'title Main', 'faction Alliance', 'levels 1-10', 'zone Elwynn Forest', 'next t/friend when party 2', '', 'step Start', '  note Go on.', ''].join('\n');
	const n = compile({ 'main.guide': main, 'friend.guide': friend });
	assert.deepEqual([n.errors, n.warnings], [[], []], n.text);
	assert.deepEqual(plain(n.guides.find((g) => g.id === 't/main').nextWhen), { 't/friend': [{ k: 'party', n: 2 }] });
	assert.equal(formatFor(n.guides), PARTY_FORMAT);
});

test('a step that asks for a party and for no party warns that no character sees it', () => {
	const bare = guideText(['step One', '  when party', '  when !party', '  note Go on.']);
	assert.ok(compile(bare).warnings.includes(`test.guide:${lineOf(bare, 'when party')}: the step asks for \`party\` and \`!party\` of the same party: no character sees it`), bare);
	// The same size both ways: never both. Other sizes can both hold (a party of three).
	const sized = guideText(['step One', '  when party 3', '  when !party 3', '  note Go on.']);
	assert.ok(compile(sized).warnings.includes(`test.guide:${lineOf(sized, 'when party 3')}: the step asks for \`party\` and \`!party\` of the same party: no character sees it`), sized);
	const mixed = guideText(['step One', '  when party 3', '  when !party 4', '  note Go on.']);
	assert.deepEqual(compile(mixed).warnings, []);
});
