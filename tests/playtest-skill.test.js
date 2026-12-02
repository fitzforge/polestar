'use strict';
// playtest --skill <Profession>=<rank>: the simulated player starts with the
// profession at that rank, whether the guide teaches it or not, so the steps
// behind `when skill` play from the first step on — the coverage the
// professions epic's pilot needs (#681). The fixture (packs/skillstart) holds
// no train goal at all: only a started skill can open its steps, and which
// nowhere step holds the play says which rank band opened. Runs on the
// committed DSL data, in CI or a fresh clone alike; needs Lua 5.1 for the plays.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { quiet } = require('./helpers/cli');
const { findLua } = require('../tools/lib/lua');
const cmd = require('../tools/commands/playtest');

const PACK = path.join(__dirname, 'fixtures', 'packs', 'skillstart');
const DATA = path.join(__dirname, 'fixtures', 'dsl', 'data');
const hasLua = (() => {
	try {
		return !!findLua();
	} catch {
		return false;
	}
})();
const skip = !hasLua && 'no Lua 5.1';

const lines = (out) => out.split('\n').filter(Boolean);
const run = (args) => quiet(() => cmd.run(['--pack', PACK, '--data', DATA, '--context-data', DATA, ...args]));

test('--skill takes profession=rank pairs, whole ranks from 1 to 300', async () => {
	for (const bad of ['Mining', 'Mining=', 'Mining=abc', 'Mining=50,']) {
		const r = await quiet(() => cmd.run(['--skill', bad]));
		assert.equal(r.result, 2, bad);
		assert.match(r.out, /--skill takes profession=rank pairs separated by commas/);
	}
	for (const bad of ['Mining=0', 'Mining=301']) {
		const r = await quiet(() => cmd.run(['--skill', bad]));
		assert.equal(r.result, 2, bad);
		assert.match(r.out, /--skill takes ranks from 1 to 300/);
	}
	const honest = await quiet(() => cmd.run(['--honest', '--skill', 'Mining=50']));
	assert.equal(honest.result, 2);
	assert.match(honest.out, /--skill plays in the addon: it does not go with --honest/);
});

test('without --skill the profession steps stay closed and the guide plays through', { skip }, async () => {
	const r = await run(['--class', 'Warrior']);
	assert.equal(r.result, 0, r.out);
	assert.deepEqual(lines(r.out).filter((l) => /^(ok|stuck) /.test(l)), ['ok  skillstart/northshire (Human Warrior)']);
});

test('--skill Mining=50 opens the rank-1 step but not the rank-75 one, with no train goal in the guide', { skip }, async () => {
	const r = await run(['--class', 'Warrior', '--skill', 'Mining=50']);
	assert.equal(r.result, 1, r.out);
	assert.deepEqual(lines(r.out).filter((l) => /^(ok|stuck) /.test(l)), ['stuck skillstart/northshire (Human Warrior) at step 3 "Veins": goal 1 (goto "Go to Nowhere") stays active']);
});

test('--skill Mining=75 opens both bands, the rank-75 step first', { skip }, async () => {
	const r = await run(['--class', 'Warrior', '--skill', 'Mining=75']);
	assert.equal(r.result, 1, r.out);
	assert.deepEqual(lines(r.out).filter((l) => /^(ok|stuck) /.test(l)), ['stuck skillstart/northshire (Human Warrior) at step 2 "Rich veins": goal 1 (goto "Go to Far nowhere") stays active']);
});

test('--skill names a profession in the reference data', { skip }, async () => {
	const r = await run(['--class', 'Warrior', '--skill', 'Basketweaving=50']);
	assert.equal(r.result, 1);
	assert.match(r.out, /profession "Basketweaving" is not in the reference data/);
});
