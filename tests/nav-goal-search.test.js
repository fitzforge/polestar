'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const { findLua } = require('../tools/lib/lua');
const { ROOT } = require('./helpers/lua');

let lua;
try {
	lua = findLua();
} catch {
	// Some sparse test environments omit the Lua interpreter.
}

const setup = `
local ns = {}
assert(loadfile("addon/Polestar_Nav/Routing/GoalSearch.lua"))("Polestar_Nav", ns)
local G = assert(ns.GoalSearch)
local function reversed(edges)
	return function(v, visit)
		for _, e in ipairs(edges[v] or {}) do
			if not visit(e[1], e[2], e[3]) then return false end
		end
	end
end
`;

function check(name, code) {
	test(name, { skip: lua ? false : 'no Lua 5.1 interpreter' }, () => {
		const r = spawnSync(lua, ['-'], { cwd: ROOT, input: setup + code, encoding: 'utf8' });
		assert.equal(r.status, 0, r.stderr);
	});
}

check('a moved start reuses directed suffixes after a bounded pause', `
local f = G.New({[5]=.5}, {[5]=3}, 8)
local into = reversed({[5]={{4,2,12},{2,10,1}}, [4]={{2,1,7}}, [2]={{1,2,4}}})
local sources, yards = {[1]=1,[2]=8}, {[1]=9,[2]=1}
local _, _, _, used, why = G.Route(f,sources,yards,into,1)
assert(why == "budget" and used == 1)
local path,c,y = G.Route(f,sources,yards,into,10,nil,1e-8)
assert(table.concat(path,",") == "1,2,4,5" and c == 6.5 and y == 35)
assert(G.Unique(f,sources,yards,path,c,1e-8))
local p, cost, length, pops = G.Route(f,{[4]=3},{[4]=1},into,0)
assert(table.concat(p,",") == "4,5" and cost == 5.5 and length == 16 and pops == 0)
`);

check('another equal-cost next hop, including a zero-cost edge, declines the walking proof', `
local f = G.New({[4]=0},{[4]=0},8)
local into = reversed({[4]={{2,0,0},{3,0,0}}, [2]={{1,1,8}}, [3]={{1,1,5}}})
local s,y = {[1]=0},{[1]=0}
local route, cost = G.Route(f,s,y,into,8,nil,1e-8)
assert(cost==1 and not G.Unique(f,s,y,route,cost,1e-8))
`);

check('an interrupted predecessor scan and an exhausted node cap cannot certify a partial route', `
local s, sy = {[1]=0},{[1]=0}
local f = G.New({[3]=0},{[3]=0},3)
local function interrupted(v,visit)
	visit(1,20,20)
	coroutine.yield()
	visit(2,1,1)
end
local co = coroutine.create(function() return G.Route(f,s,sy,interrupted,8) end)
assert(coroutine.resume(co))
assert(select(5,G.Route(f,s,sy,interrupted,8))=="busy")
assert(select(6,coroutine.resume(co))=="busy")
local capped=G.New({[3]=0},{[3]=0},2)
local _,_,_,_,why = G.Route(capped,s,sy,reversed({[3]={{1,20,20},{2,1,1}}}),8)
assert(why=="limit" and capped.nodes==2)
`);
