'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const zlib = require('node:zlib');
const fs = require('node:fs');
const path = require('node:path');
const { certificate, addIncoming } = require('../tools/lib/nav/incoming');
const { ROOT, runAddon } = require('./helpers/lua');

const symbols = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
function digits(value, width) {
	return Array.from({length:width}, (_, i) => symbols[Math.floor(value / 64**(width-i-1)) % 64]).join('');
}
function tile(rows) {
	let graph = digits(rows.length,2);
	for (const row of rows) graph += 'AAAAAA' + digits(row.length,1);
	for (const row of rows) for (const [direction, end, cost] of row) {
		graph += digits(direction,1) + digits(end,2) + digits(cost,3).repeat(3) + digits(cost,2);
	}
	return zlib.deflateSync(Buffer.from(graph), {level:0});
}

test('directed incoming border exceptions read the original price, and a mismatched neighbor scans the actual graph', () => {
	const west = tile([[[5,0,73]], [[5,1,91]]]);
	const different = tile([[[5,0,73]], [[5,0,91]]]);
	assert.equal(west.length,different.length); // same size, different graph checksum
	const east = tile([[[3,0,17],[4,1,6]], []]);
	const cert = certificate(new Map([[0,[west]],[1,[east]]]),1,4);
	assert.deepEqual([...cert.extra], [[4097,[1]]]);
	const compressed = block => '"' + Array.from(block, b => '\\'+b.toString().padStart(3,'0')).join('') + '"';
	runAddon({stubs:['stub_encoding.lua'], script:`
local ns={}
assert(loadfile("addon/Polestar_Nav/Routing/Costs.lua"))("Polestar_Nav",ns)
assert(loadfile("addon/Polestar_Nav/Routing/PathGrid.lua"))("Polestar_Nav",ns)
local G=ns.PathGrid
local cert={nx=1,ny=4,directory="${cert.directory}",stamps="${cert.stamps}",[4097]={1}}
local function load(map, west, certificate)
 PolestarPathData[map]={cx0=0,cy0=0,nx=1,ny=4,cells=128,format=5,blocks="zlib",
   incomingGraph=certificate, packed={class={},graph={{west},{${compressed(east)}}}}}
 return G.State(map)
end
local function read(st, id)
 local k=math.floor(id/4096)
 local pairs=G.inbound(st,k,nil,id)[id] or {}
 local prices={}
 for i=1,#pairs,2 do local source,pos=pairs[i],pairs[i+1];local sk=math.floor(source/4096)
  G.nodesOf(st,sk)
  local graph=G.edges(st,source)
  assert(G.edgeTarget(st,graph,pos,sk)==id and not prices[source])
  prices[source]=G.edgeValue(st,graph,pos,1)
 end
 return prices
end
PolestarPathData={}
local st=load(0,${compressed(west)},cert)
assert(read(st,4096)[0]==73 and read(st,0)[4096]==17)
local incoming=read(st,4097)
assert(incoming[1]==91 and incoming[4096]==6 and not read(st,1)[4097])
assert(st.goalInbound[1] and not st.inbound[1])
for _,withCert in ipairs({true,false}) do
 local fallback=load(withCert and 1 or 2,${compressed(different)},withCert and cert or nil)
 local actual=read(fallback,4096)
 assert(actual[0]==73 and actual[1]==91 and not read(fallback,4097)[1])
 assert(fallback.inbound[1] and not fallback.goalInbound[1])
end
`});
});

test('all three shipped border indexes reproduce from their public graph pages', () => {
	const root = path.join(ROOT,'addon');
	const manifest = JSON.parse(fs.readFileSync(path.join(root,'Polestar_Nav/PACK.json'),'utf8'));
	addIncoming(root,manifest,true);
});
