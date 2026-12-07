'use strict';
// Nav.EstimateTravel's cache (Nav/Travel.lua): a pick-up guide's rebuild asks about 170 pairs, some more than once,
// so the cache holds 512 and a pair asked again after 100 others answers without a plan. A given point to itself
// (one NPC's turn-in and the next quest's pick-up) is 0 s without a plan.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, tocFiles, ADDONS } = require('./helpers/lua');
const { navParts } = require('../tools/lib/nav/parts');

const run = () => {
	const parts = navParts(path.join(ADDONS, 'Polestar_Nav'));
	return runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua', 'stub_packs.lua'],
		before: parts.map((n) => `stub.packs[${JSON.stringify(n)}] = {${tocFiles(n).map((p) => JSON.stringify(p)).join(',')}}`).join('\n'),
		addons: ['Polestar', 'Polestar_Nav'],
		login: true,
		script: `
			local N = Polestar.Nav
			local nodes = {}
			for id = 1, 1000 do
				local node = N.GetTaxiNode(id)
				if node and node.wx and node.c == 0 and (node.faction == 1 or node.faction == 3) then nodes[#nodes + 1] = node end
			end
			local plans, plan = 0, N.PlanRoute
			N.PlanRoute = function(p) plans = plans + 1; return plan(p) end
			local function at(node, dx) return { c = node.c, wx = node.wx + dx, wy = node.wy } end
			-- 101 pairs from one place to 101 others, then the first pair again.
			local from = at(nodes[1], 30)
			local first = N.EstimateTravel(from, at(nodes[2], 30))
			for i = 1, 100 do N.EstimateTravel(from, at(nodes[2 + i % (#nodes - 1)], 31 + i)) end
			local before = plans
			local again = N.EstimateTravel(from, at(nodes[2], 30))
			local askedAgain = plans - before
			before = plans
			local self = N.EstimateTravel(from, { c = from.c, wx = from.wx + 0.5, wy = from.wy })
			local selfPlans = plans - before
			before = plans
			local floors = N.EstimateTravel({ c = from.c, wx = from.wx, wy = from.wy, z = 10 }, { c = from.c, wx = from.wx, wy = from.wy, z = 40 })
			emit({ nodes = #nodes, first = first, again = again, askedAgain = askedAgain, self = self, selfPlans = selfPlans,
				floorsPlans = plans - before, floors = floors })`,
	}).emitted[0];
};

test('the estimate cache keeps a rebuild\'s pairs; a point to itself is 0 s without a plan', () => {
	const r = run();
	assert.ok(r.nodes > 5, `flight masters to estimate between (${r.nodes})`);
	assert.ok(typeof r.first === 'number' && r.first > 0, `the first pair has an estimate (${r.first})`);
	assert.equal(r.askedAgain, 0, 'a pair asked again after 100 others answers from the cache');
	assert.equal(r.again, r.first);
	assert.equal(r.self, 0);
	assert.equal(r.selfPlans, 0, 'a point to itself plans nothing');
	assert.equal(r.floorsPlans, 1, 'one spot on two floors still plans');
});
