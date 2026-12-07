'use strict';
// What the ground trail costs while it is on (#705): a paint makes no new tables. Its cameras, camera
// solutions and sparkle function are filled again on each paint, and the gamepad's state is read once a
// paint, so walking with the trail on makes next to no garbage for the collector, at the default look and
// at the most sparkles the settings allow, with the waypoint's marker in view (the camera solved on each
// paint) or not. The stub's own widgets keep their anchors and colours in new tables; those are
// neutralised here, so what is counted is the painter's own.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const files = ['Core/Init.lua', 'Nav/WorldTrail.lua', '../Polestar_GroundTrail/Looks.lua', 'Maps/RouteSparkle.lua',
	'../Polestar_GroundTrail/Math.lua', '../Polestar_GroundTrail/Terrain.lua', '../Polestar_GroundTrail/Render.lua'];
// Bytes of garbage a paint may make: what is left is the client's own returns (a cursor or map
// read) and the sight test's few numbers, a few hundred bytes. Before, it was 46 KB a paint.
const BUDGET = 1024;

function paint(setup) {
	const [r] = runAddon({
		stubs: ['stub_world_trail.lua'],
		addons: [{ name: 'Polestar', files }],
		script: `
local W=stub.worldTrail; W.install()
W.engine(function(c,x,y,out) out[1],out[-1]=0,0; return 1 end)
stub.login()
W.speed=7; W.yaw=0; W.pitch=.42; W.facing=0
${setup}
Polestar.Set('nav.worldTrail',true)
local dt=1/60
local function step() W.px=W.px+7*dt; stub.advance(dt,dt) end
stub.advance(2.5,dt)
for _=1,60 do step() end
local M=stub.Methods
M.ClearAllPoints, M.SetPoint, M.SetVertexColor = function() end, function() end, function() end
collectgarbage("collect"); collectgarbage("stop")
local k0=collectgarbage("count")
for _=1,300 do step() end
local k1=collectgarbage("count")
collectgarbage("restart")
emit({ bytes=(k1-k0)*1024/300, used=Polestar.WorldTrail.Render.GroundFrame().used, why=tostring(Polestar.WorldTrail.Render.Why()), errors=#Polestar.Errors() })`,
	}).emitted;
	return r;
}

const PIN = `W.marker=true; W.pin={uiMapID=1,position={x=.5,y=1}}`;
for (const [name, setup] of [
	['the default look, no marker read', ''],
	['the default look, the waypoint\'s marker in view', PIN],
	['the most sparkles the settings allow, the marker in view', `${PIN}; Polestar.Set('nav.worldTrailMax',400); Polestar.Set('nav.worldTrailLength',200); Polestar.Set('nav.worldTrailGap',0.3)`],
]) {
	test(`a walking paint with the trail on makes no new tables: ${name}`, () => {
		const r = paint(setup);
		assert.ok(r.used > 0, `the trail is drawn (${r.why})`);
		assert.equal(r.errors, 0);
		assert.ok(r.bytes < BUDGET, `${Math.round(r.bytes)} bytes of garbage a paint, budget ${BUDGET} (${r.used} sparkles)`);
	});
}
