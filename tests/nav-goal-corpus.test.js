'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, ROOT } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');
const { routes } = require('../tools/lib/nav/eval/routes.json');

// Starting points on the shipped forward walks. Repeated Find calls all have
// the same destination, with a new start each time, as the arrow moves.
const cases = [
	{
		id: 'kharanos-thelsamar',
		starts: [[-5781.25, -1072.91666666667, 386], [-5622.91666666667, -2222.91666666667, 424]],
		scenario: 'a packed edge on which the forward A* heuristic is inconsistent',
	},
	{
		id: 'barrens-taurajo-northwatch',
		starts: [[-1843.75, -3089.58333333333, 92]],
		scenario: 'two equal-cost corridors with different drawn turns',
	},
];

function point([x, y, z]) {
	return `{x=${x},y=${y},z=${z}}`;
}

for (const { id, starts, scenario } of cases) {
	test(`destination reuse keeps the forward walk for ${scenario}`, () => {
		const route = routes.find(r => r.id === id);
		const sequence = [route.from, ...starts].map(point).join(', ');
		const script = `
local P = Polestar_NavEngine
local frames = {}
P.after = function(f) frames[#frames+1] = f end
P.budget = math.huge
for _, reuse in ipairs({false,true}) do
	P.ClearCaches()
	local options = {style="balanced", goalSearch=reuse and {} or nil}
	local to = ${point(route.to)}
	for _, from in ipairs({${sequence}}) do
		local answered
		P.Find(${route.map},from,to,function(line,cost,job)
			assert(line, tostring(cost))
			local vertices = {}
			for i,p in ipairs(line) do vertices[i]={p.x,p.y,p.z,p.rideFrom~=nil} end
			emit({cost=cost, yards=job.yards, vertices=vertices})
			answered = true
		end,options)
		while #frames>0 do table.remove(frames,1)() end
		assert(answered)
	end
end`;
		const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
		const { emitted } = runAddon({ stubs: ['stub_encoding.lua'], addons: [{ name: 'Polestar_Nav', files }], script });
		const count = starts.length + 1;
		assert.equal(emitted.length, count * 2);
		assert.deepEqual(emitted.slice(count), emitted.slice(0, count));
	});
}

test('a forward prefix meets a partial field only for a unique compatible walk', () => {
	const { emitted: [result] } = runAddon({script:`
local ns = {}
for _, name in ipairs({"GoalSearch", "GoalProof", "GoalMeet"}) do
	assert(loadfile("addon/Polestar_Nav/Routing/" .. name .. ".lua"))("Polestar_Nav", ns)
end
local function probe(extra, h, budget)
	-- The reverse pass settles 4 and 3. The competing connector at 5 is
	-- still open, so a walk can also win before entering the settled field.
	local rows = {[1]={{2,2,1}}, [2]={{3,2,4}}, [3]={{4,1,7}}, [4]={}, [5]={}}
	if extra then table.insert(rows[1], extra) end
	local back = {}
	for u, row in pairs(rows) do
		for _,edge in ipairs(row) do
			local v = edge[1]
			back[v] = back[v] or {}
			table.insert(back[v], {u,edge[2],edge[3]})
		end
	end
	local function adjacent(graph)
		return function(u, visit)
			for _, edge in ipairs(graph[u] or {}) do if not visit(unpack(edge)) then return false end end
			return true
		end
	end
	local source, target = {[1]=0}, {[4]=0,[5]=2}
	local field = ns.GoalSearch.New(target, target, 64)
	ns.GoalSearch.Route(field, {[99]=0}, {[99]=0}, adjacent(back), 2)
	local ids, cost, yards, pops = ns.GoalMeet.Route(field, source, source, adjacent(rows),
		h or function() return 0 end, budget or 32, nil, 1e-8, target, target)
	return ids and {line=ids,cost=cost,yards=yards} or false, pops
end
local best = probe(nil)
local direct = probe({5,1,8})
local tie = probe({5,3,8})
local inconsistent = probe(nil,function(id) return id==2 and 4 or 0 end)
local limited, pops = probe(nil,nil,1)
emit({best=best,direct=direct,tie=tie,inconsistent=inconsistent,limited=limited,pops=pops})`});
	assert.deepEqual(result, {
		best: {line:[1,2,3,4],cost:5,yards:12}, direct: {line:[1,5],cost:3,yards:10},
		tie:false, inconsistent:false, limited:false, pops:1,
	});
});

test('tile lower bound remains safe on partial rows and reopens an improved prefix', () => {
	const { emitted: [result] } = runAddon({script:`
local ns = {}
for _, name in ipairs({"GoalSearch", "GoalMeet"}) do
	assert(loadfile("addon/Polestar_Nav/Routing/" .. name .. ".lua"))("Polestar_Nav", ns)
end
-- The consistent reverse bound is not required by this API. This admissible
-- one closes vertex 3 at cost 4 before vertex 2 offers a cheaper cost of 2.
local bounds = {[1]=0,[2]=9,[3]=0,[4]=0,[5]=0}
ns.GoalSearch.Bounds = function(_, id) return bounds[id] end
local field = {labels={},heap={},pops=0}
local rows = {[1]={{3,4},{2,1}},[2]={{3,1}},[3]={{4,10}},[4]={},[5]={{4,30}}}
local function outgoing(u, visit)
	for _,edge in ipairs(rows[u]) do if not visit(unpack(edge)) then return false end end
	return true
end
local sources, target = {1,5}, {[4]=0}
local exact, pops = ns.GoalMeet.Lower(field,sources,outgoing,target,32)
local limited = ns.GoalMeet.Lower(field,sources,outgoing,target,2)
local incomplete = ns.GoalMeet.Lower(field,sources,function(u, visit)
	if u==1 then visit(3,4); return false end
	return outgoing(u,visit)
end,target,32)
local stale = ns.GoalMeet.Lower(field,sources,outgoing,target,32,function() field.pops=1 end)
emit({exact=exact,reopened=pops>5,limited=limited<=12,incomplete=incomplete<=12,stale=stale})`});
	assert.deepEqual(result, {exact:12,reopened:true,limited:true,incomplete:true,stale:0});
});

// The full corpus is available in a clean checkout:
// POLESTAR_GOAL_CORPUS=1 LUA=luajit node --test tests/nav-goal-corpus.test.js
// Run a selection in CI with the same projection, choice of origins and policies.
test('a changing origin keeps the ordinary walk across the shipped route corpora', t => {
	const { Geo } = require('../tools/lib/planner/geo');
	const { resolveRoutes } = require('../tools/lib/nav/eval/run');
	const { luaLiteral } = require('../tools/lib/travel/route');
	const { emitted: [frames] } = runAddon({script: `
local frames = {}
Polestar = { RegisterMapFrames=function(f) frames.era=f.era end }
dofile("addon/Polestar_Guides/MapFrames.lua")
local ns = {Nav={RegisterTravelData=function() end, RegisterCrossings=function(c) frames.forever=c.zones end}}
assert(loadfile("addon/Polestar/Nav/TravelData.lua"))("Polestar",ns)
emit(frames)`});
	// The guides only ship the Era frames they use. The reported Stormwind
	// walk starts on the Eastern Kingdoms continent map in the travel fixture.
	frames.era[1415] ??= require('./fixtures/travel/data/map-frames.json').era[1415];
	const geo = new Geo(frames);
	const selected = new Set(['goldshire-fargodeep', 'goldshire-sw-tradedistrict', 'sw-nwshore-grimand', 'b-uc-zinge-norman']);
	const full = process.env.POLESTAR_GOAL_CORPUS === '1';
	const raw = ['routes', 'acceptance', 'pathing'].flatMap(name => require(`../tools/lib/nav/eval/${name}.json`).routes);
	const queries = resolveRoutes(raw.filter(r => full || selected.has(r.id)), geo).map(({id, map, from, to, profile, level, danger}) =>
		({id, map, from, to, profile, level, danger}));
	if (!full) assert.equal(queries.length, selected.size);
	const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
	const { emitted: [result] } = runAddon({
		before:'stub.clientBuild = "70532"',
		stubs:['stub_encoding.lua'],
		addons:[{name:'Polestar_Nav', files}, {name:'Polestar', files:['Core/Init.lua']}],
		script:`
Polestar.Nav, Polestar.Maps = {}, {}
for _, name in ipairs({"Maps/WorldMap","Maps/ZoneLevels","Nav/Danger","Nav/GroundSafety"}) do
	assert(loadfile("addon/Polestar/" .. name .. ".lua"))("Polestar",Polestar)
end
assert(loadfile("tests/lua/nav_goal_corpus.lua"))(${luaLiteral(queries)})`,
	});
	assert.ok(result.queries >= queries.length * 2 && result.found > 0);
	assert.ok(result.hits > 0, 'at least one changed origin used the field');
	t.diagnostic(`${queries.length} routes, ${result.queries} comparisons, ${result.found} walks, ${result.hits} used the goal field`);
});

test('rounding at a large forward prefix can reverse the order of the two suffixes', () => {
	const {emitted:[got]} = runAddon({script:`
local ns = {}
for _, name in ipairs({"GoalSearch","GoalProof","GoalMeet"}) do
	assert(loadfile("addon/Polestar_Nav/Routing/" .. name .. ".lua"))("Polestar_Nav",ns)
end
local sources, sy = {[1]=2^53}, {[1]=1}
local target, ty = {[1]=1.1,[2]=1}, {[1]=1,[2]=1}
local function back(id,visit)
	if id==2 then return visit(1,1,1) end
	return true
end
local function nextEdge(id,visit)
	if id==1 then return visit(2,1,1) end
	return true
end
local function h() return 0 end
local f=ns.GoalSearch.New(target,ty,64)
local route=ns.GoalSearch.Route(f,sources,sy,back,64)
local meet=ns.GoalMeet.Route(f,sources,sy,nextEdge,h,64,nil,1e-8,target,ty)
emit({directIsDearer=(sources[1]+1.1)>((sources[1]+1)+1),
	certified=not not ns.GoalProof.Compatible(route,f,h,sources[1]),met=not not meet})`});
	assert.ok(got.directIsDearer);
	assert.equal(got.certified,false);
	assert.equal(got.met,false);
});
