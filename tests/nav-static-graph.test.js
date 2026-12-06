'use strict';
// Nav/Travel.lua keeps the static part of a plan's graph (Travel.GraphCodes, Travel.graphMemo): a plain plan
// searches the graph the last plain plan with the same codes built, with only its start and target its own.
// These plans must be the ones a graph built afresh gives, leg for leg, and a change to the character's flight
// paths must build the graph again. A plan clears only what the last one wrote in the kept search arrays, so its
// plans must also be the ones a plan on arrays of its own (a cooperative plan's) gives. Runs on the shipped walking data (Polestar_Nav and its continent packs).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, tocFiles, ADDONS } = require('./helpers/lua');
const { navParts } = require('../tools/lib/nav/parts');

const run = (script) => {
	const parts = navParts(path.join(ADDONS, 'Polestar_Nav'));
	return runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua', 'stub_packs.lua'],
		before: parts.map((n) => `stub.packs[${JSON.stringify(n)}] = {${tocFiles(n).map((p) => JSON.stringify(p)).join(',')}}`).join('\n'),
		addons: ['Polestar', 'Polestar_Nav'],
		login: true,
		script: `
			local N = Polestar.Nav
			local T = N.travel
			-- The flight masters of both factions' continents, as places to start and end at.
			local nodes = {}
			for id = 1, 1000 do
				local node = N.GetTaxiNode(id)
				if node and node.wx and (node.c == 0 or node.c == 1) and (node.faction == 1 or node.faction == 3) then nodes[#nodes + 1] = node end
			end
			-- A fixed walk through them (no math.random: the same plans everywhere).
			local seed = 12345
			local function rnd(m)
				seed = (seed * 1103515245 + 12345) % 2147483648
				return seed % m + 1
			end
			local function place()
				local node = nodes[rnd(#nodes)]
				return node.c, node.wx + rnd(400) - 200, node.wy + rnd(400) - 200
			end
			local function plan(q, known, own)
				local p = { c = q[1], wx = q[2], wy = q[3], target = { c = q[4], wx = q[5], wy = q[6] }, faction = 1, known = known, speed = 7 }
				if own then p.work = function() return 0 end end -- a cooperative plan (its clock): search arrays of its own
				local legs, why = N.PlanRoute(p)
				if not legs then return "none: " .. tostring(why) end
				local out = {}
				for i, l in ipairs(legs) do
					local to = l.to or {}
					out[i] = string.format("%s %s %.1f %.1f %.3f %.3f", tostring(l.kind), tostring(to.c), to.wx or 0, to.wy or 0, l.seconds or -1, l.rest or -1)
				end
				return table.concat(out, "; ")
			end
			local known = {}
			for i, node in ipairs(nodes) do if i % 3 ~= 0 then known[node.id] = true end end
			local plans = {}
			for i = 1, 60 do
				local a, b, c = place()
				local d, e, f = place()
				plans[i] = { a, b, c, d, e, f }
			end
			local codes, kept = T.GraphCodes, 0
			T.GraphCodes = function(...)
				local graph, list = codes(...)
				if graph then kept = kept + 1 end
				return graph, list
			end
			local fresh, again, differ = {}, {}, {}
			for i, q in ipairs(plans) do
				T.graphMemo = {}
				fresh[i] = plan(q, known)
			end
			for i, q in ipairs(plans) do
				again[i] = plan(q, known)
				if again[i] ~= fresh[i] then differ[#differ + 1] = { i = i, fresh = fresh[i], kept = again[i] } end
			end
			local reused = kept
			local ownDiffer = {}
			for i, q in ipairs(plans) do
				local own = plan(q, known, true)
				if own ~= again[i] then ownDiffer[#ownDiffer + 1] = { i = i, own = own, kept = again[i] } end
			end
			-- A flight path learnt: the next plan builds its graph again, and plans as a fresh graph does.
			local more = {}
			for id in pairs(known) do more[id] = true end
			for _, node in ipairs(nodes) do more[node.id] = true end
			kept = 0
			local learnt = plan(plans[1], more)
			local learntKept = kept
			T.graphMemo = {}
			local learntFresh = plan(plans[1], more)
			local routes = 0
			for _, f in ipairs(fresh) do if not f:find("^none") then routes = routes + 1 end end
			emit({ plans = #plans, routes = routes, differ = #differ, firstDiffer = differ[1], ownDiffer = #ownDiffer, firstOwnDiffer = ownDiffer[1], reused = reused, learntKept = learntKept, learnt = learnt, learntFresh = learntFresh })`,
	}).emitted[0];
};

test('a plan on the kept static graph and search arrays is the plan fresh ones give; a flight path learnt builds it again', () => {
	const r = run();
	assert.ok(r.routes >= 50, `most of the plans find a route (${r.routes} of ${r.plans})`);
	assert.equal(r.differ, 0, `every plan on the kept graph matches the fresh one: ${JSON.stringify(r.firstDiffer)}`);
	assert.equal(r.ownDiffer, 0, `every plan on the kept search arrays matches one on arrays of its own: ${JSON.stringify(r.firstOwnDiffer)}`);
	assert.ok(r.reused >= r.plans - 3, `the kept graph is reused (${r.reused} of ${r.plans})`);
	assert.equal(r.learntKept, 0, 'a new flight path does not reuse the graph built without it');
	assert.equal(r.learnt, r.learntFresh);
});
