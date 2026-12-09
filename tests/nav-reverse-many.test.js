'use strict';
// A reversed batch (Path.FindMany from a target to the places a walk to it can start from: each cost the walk from
// that place) walks the maps' edges backwards. Read out of each entrance, it walked a one-way edge back up its drop:
// from Mulgore to a goal in Shen'dralas (Feralas) it priced 1,812 yd, up the cliff of Shen'dralas's east way out
// that its people only jump down, while the walk (and the same batch forward) is 5,479 yd round by Desolace. Now it
// reads the edges into each entrance (Routing/PathGrid.lua's inbound) and prices each walk as the forward batch does.
//
// Needs luajit or lua5.1; skips without them.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const ROOT = path.join(__dirname, '..');
const lua = ['luajit', 'lua5.1'].find((b) => spawnSync(b, ['-e', 'io.write(_VERSION)'], { encoding: 'utf8' }).status === 0);

test('a reversed batch never walks up a drop: Mulgore to a goal in Shen\'dralas costs what the forward batch does', { skip: lua ? false : 'no luajit or lua5.1' }, () => {
	const { runQueries } = require('../tools/lib/nav/eval/run');
	const goal = [-2365.8, 1134.5, null]; // Shen'dralas
	const place = [-2112.5, -382.5, null]; // Mulgore, west of Bloodhoof Village
	const common = { type: 'many', map: 1, profile: 'Alliance', style: 'balanced', sync: true };
	const { results } = runQueries({ navDir: path.join(ROOT, 'addon', 'Polestar_Nav'), lua, queries: [
		{ ...common, id: 'into', from: goal, targets: [place], reverse: true },
		{ ...common, id: 'out', from: place, targets: [goal], reverse: false },
	] });
	const [into, out] = results;
	assert.equal(typeof out.costs[0], 'number', `the forward batch walks it (${out.reason})`);
	assert.ok(out.yards[0] > 4000, `the walk goes round the cliff: ${out.yards[0]} yd`);
	assert.ok(Math.abs(into.costs[0] - out.costs[0]) < 0.5, `reversed ${into.costs[0]} (${into.yards[0]} yd), forward ${out.costs[0]} (${out.yards[0]} yd)`);
});
