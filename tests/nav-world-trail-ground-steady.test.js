'use strict';
// Ground Trail low-and-steady regressions: ground-hugging elevation and pitch-foreshortened
// halos, bilinear terrain interpolation with cliff/bridge/class separation, and adaptive
// camera pitch/yaw/lift micro-stabilization with instant drag/turn response.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = [
	'Core/Init.lua',
	'Nav/WorldTrail.lua',
	'../Polestar_GroundTrail/Looks.lua',
	'Maps/RouteSparkle.lua',
	'../Polestar_GroundTrail/Math.lua',
	'../Polestar_GroundTrail/Terrain.lua',
	'../Polestar_GroundTrail/Render.lua',
];

function run(script, before = '') {
	const result = runAddon({
		stubs: ['stub_world_trail.lua'],
		before,
		addons: [{ name: 'Polestar', files: FILES }],
		script: `
local W = stub.worldTrail; W.install(); stub.login()
local NS = Polestar.WorldTrail
local R, T, Tr = NS.Render, NS.Trail, NS.Terrain
local function ok(c, m) if not c then error(m or "assertion failed", 2) end end
local function near(a, b, m, eps)
	eps = eps or 1e-3
	ok(type(a) == "number" and math.abs(a - b) <= eps, (m or "") .. ": got " .. tostring(a) .. ", expected " .. tostring(b))
end
${script}
ok(#Polestar.Errors() == 0, "no swallowed errors")
ok(W.writes == 0, "no waypoint writes")
emit(true)`,
	}).emitted;
	assert.equal(result[0], true);
}

test('ground trail hugs low along the road, respects manual Height lift, and foreshortens halos by camera pitch', () => {
	run(`
local projZ = {}
local baseProj = T.Project
T.Project = function(cam, x, y, z)
	projZ[#projZ + 1] = z
	return baseProj(cam, x, y, z)
end
Polestar.Set("nav.worldTrail", true)
stub.advance(2.5, 0.05)

-- Default Stardust: ground-hugging shimmer <= 0.22 yd above the road, starting 4.5 yd ahead.
near(NS.db.groundAhead, 4.5, "default stardust lead-in")
projZ = {}; stub.advance(0.05, 0.05)
local minZ, maxZ = 999, -999
for _, z in ipairs(projZ) do
	if z < minZ then minZ = z end
	if z > maxZ then maxZ = z end
end
near(minZ, 0, "core anchors stay on the road", 1e-4)
ok(maxZ > 0.05 and maxZ <= 0.22, "default stardust hugs low: maxZ=" .. maxZ)

-- Explicit Height slider (groundLift) still lifts the entire trail cleanly.
Polestar.Set("nav.worldTrailLift", 1.2)
projZ = {}; stub.advance(0.05, 0.05)
local liftedMin, liftedMax = 999, -999
for _, z in ipairs(projZ) do
	if z < liftedMin then liftedMin = z end
	if z > liftedMax then liftedMax = z end
end
near(liftedMin, 1.2, "manual Height slider lifts core glints", 1e-3)
ok(liftedMax <= 1.45, "manual Height slider adds cleanly without runaway lift: " .. liftedMax)
Polestar.Set("nav.worldTrailLift", 0)

-- Fairy lifts gently higher than Stardust while staying well below waist/head height.
NS.ApplyPreset("fairy")
projZ = {}; stub.advance(0.05, 0.05)
local fairyMax = -999
for _, z in ipairs(projZ) do if z > fairyMax then fairyMax = z end end
ok(fairyMax > maxZ and fairyMax <= 0.34, "fairy stays lively yet low: " .. fairyMax)

-- Pitch-foreshortened ground oval halos compress at shallow pitch and round out overhead.
NS.ApplyPreset("stardust")
W.marker = true
local ratios = {}
for _, c in ipairs({ { 10, 200 }, { 24, 200 }, { 45, 35 }, { 80, 15 } }) do
	local deg, pxPin = c[1], c[2]
	W.pin = { uiMapID = 1, position = { x = 0.5, y = (pxPin + 200) / 400 } }
	W.markerAt = { pxPin, 0 }
	W.pitch = math.rad(deg)
	stub.advance(0.35, 0.05)
	local g = R.GroundFrame()
	local hw, hh = g.halos[1]:GetWidth(), g.halos[1]:GetHeight()
	ok(hw > 0 and hh > 0, "halo drawn at " .. deg .. " deg")
	ratios[deg] = hh / hw
end
near(ratios[10], 0.38, "10 deg clamps at sleek ground oval", 0.01)
near(ratios[24], math.sin(math.rad(24)), "24 deg matches sin(pitch)", 0.02)
near(ratios[45], math.sin(math.rad(45)), "45 deg matches sin(pitch)", 0.02)
near(ratios[80], 0.95, "80 deg rounds out overhead", 0.01)
ok(ratios[10] < ratios[24] and ratios[24] < ratios[45] and ratios[45] < ratios[80], "aspect grows monotonically with pitch")
`);
});

test('bilinear terrain interpolation smooths 30 deg slopes across cell boundaries while keeping cliffs, bridges, water and indoor classes crisp', () => {
	run(`
local CELL = 1600 / 3 / 128
local function middle(x) return (math.floor((x + 29.5 * 1600 / 3) / CELL) + 0.5) * CELL - 29.5 * 1600 / 3 end
local tan30 = math.tan(math.rad(30))

-- 30-degree slope: bilinear height produces an exact linear ramp with zero cell-boundary staircase jumps.
W.engine(function(c, x, y, out)
	out[1], out[-1] = middle(x) * tan30, 0
	return 1
end)
ok(Tr.Begin(0, 10, 0, 0, true), "terrain ready")
local prev, maxJump = nil, 0
for i = 0, 100 do
	local x = 10 + i * 0.1
	local z, raw = Tr.HeightBilinear(x, 0, middle(x) * tan30)
	ok(z and raw, "bilinear returns interpolated and raw cell height")
	near(z, x * tan30, "exact 30 deg linear ramp at x=" .. x, 1e-6)
	if prev then
		local d = math.abs(z - prev)
		if d > maxJump then maxJump = d end
	end
	prev = z
end
ok(maxJump < 0.06, "no cell-boundary staircase jump on 30 deg slope: maxJump=" .. maxJump)

-- 5 yd cliff: neither side smears across the cliff edge.
local cliffX = math.floor((15 + 29.5 * 1600 / 3) / CELL) * CELL - 29.5 * 1600 / 3
W.engine(function(c, x, y, out)
	out[1], out[-1] = middle(x) >= cliffX and 5 or 0, 0
	return 1
end)
ok(Tr.Begin(0, 10, 0, 1, true))
near(Tr.HeightBilinear(cliffX - 0.05, 0, 0), 0, "base of 5 yd cliff stays crisp at 0", 1e-6)
near(Tr.HeightBilinear(cliffX + 0.05, 0, 5), 5, "top of 5 yd cliff stays crisp at 5", 1e-6)

-- Bridge (z=6) over road (z=0) ending at cliffX: bridge edge never sags toward road below.
W.engine(function(c, x, y, out)
	if middle(x) < cliffX then
		out[1], out[-1], out[2], out[-2] = 0, 0, 6, 0
		return 2
	end
	out[1], out[-1] = 0, 0
	return 1
end)
ok(Tr.Begin(0, 10, 0, 2, true))
near(Tr.HeightBilinear(cliffX - 0.05, 0, 6), 6, "bridge deck stays crisp at edge", 1e-6)
near(Tr.HeightBilinear(cliffX - 0.05, 0, 0), 0, "road beneath bridge stays at 0", 1e-6)

-- Water / indoor class separation: dry land next to water (even 1 yd below) never smears;
-- outdoor ground next to indoor floor never smears.
W.engine(function(c, x, y, out)
	if middle(x) < cliffX then out[1], out[-1] = 1, 0 else out[1], out[-1] = 0, 1 end
	return 1
end)
ok(Tr.Begin(0, 10, 0, 3, true))
near(Tr.HeightBilinear(cliffX - 0.05, 0, 1, false), 1, "dry shore never blends with adjacent water", 1e-6)

W.engine(function(c, x, y, out)
	if middle(x) < cliffX then out[1], out[-1] = 0, 0 else out[1], out[-1] = 1, 2 end
	return 1
end)
ok(Tr.Begin(0, 10, 0, 4, true))
near(Tr.HeightBilinear(cliffX - 0.05, 0, 0), 0, "outdoor ground never blends with adjacent indoor floor", 1e-6)

-- cachedOnly=true never invokes SurfacesAt for uncached cells.
local reads = 0
W.engine(function(c, x, y, out)
	reads = reads + 1
	out[1], out[-1] = 10, 0
	return 1
end)
ok(Tr.Begin(0, 10, 0, 5, true))
local before = reads
local uncached = Tr.HeightBilinear(40, 0, 10, false, true)
ok(uncached == nil and reads == before, "cachedOnly reads zero uncached cells from the engine")
`);
});

test('adaptive camera micro-stabilizer crushes +/-1 px marker jitter and 1-frame spikes while snapping instantly on drag or turn', () => {
	run(`
W.marker = true
W.pin = { uiMapID = 1, position = { x = 0.5, y = 1 } }
W.px, W.py, W.yaw, W.pitch, W.facing, W.zoom = 10, 0, 0, 0.42, 0, 15
Polestar.Set("nav.worldTrail", true)
local dt = 1 / 60
stub.advance(2.5, dt)

local f = T.Focal(90, 1080)
local function projMarker(px, py, yaw, pitch, mz)
	local cam = T.Camera(yaw or W.yaw, pitch or W.pitch, W.zoom, f, 1920, 1080, T.PivotHeight())
	return T.Project(cam, 200 - px, 0 - py, mz or 0)
end

-- 1. Standing still with +/- 1 px marker quantization jitter: screen-space sy jitter stays tiny (< 0.25 px vs ~1.22 px raw).
local prevSy, maxDyStand = nil, 0
for i = 1, 90 do
	local mx, my = projMarker(W.px, W.py)
	local j = (i % 2 == 0) and 1.0 or -1.0
	W.center = { mx + j, my + j }
	stub.advance(dt, dt)
	local _, sy = T.Project(R.CameraState().cam, 25, 0, 0)
	if i > 20 and prevSy then
		local dy = math.abs(sy - prevSy)
		if dy > maxDyStand then maxDyStand = dy end
	end
	prevSy = sy
end
ok(maxDyStand < 0.25, "standing +/-1 px marker jitter damped: maxDy=" .. maxDyStand)

-- 2. Single-frame 0.025 rad glitch spike while calm is rejected; 2 consecutive frames accept smoothly.
local steadyPitch = R.CameraState().pitch
local sx1, sy1 = projMarker(W.px, W.py, W.yaw, W.pitch + 0.025)
W.center = { sx1, sy1 }
stub.advance(dt, dt)
near(R.CameraState().pitch, steadyPitch, "single-frame glitch spike rejected", 1e-6)
-- Second consecutive frame at the new angle begins moving toward it.
stub.advance(dt, dt)
ok(R.CameraState().pitch > steadyPitch + 0.003, "sustained 2-frame change accepted: " .. R.CameraState().pitch)

-- 3. Mouse drag snaps immediately in 1 frame with zero lag.
W.looking = true; W.right = true; W.pitch = 0.45
local sxD, syD = projMarker(W.px, W.py, W.yaw, W.pitch)
W.center = { sxD, syD }
stub.advance(dt, dt)
near(R.CameraState().pitch, 0.45, "mouse drag snaps pitch instantly", 1e-4)
W.looking = false; W.right = false; W.pitch = 0.42
local sxR, syR = projMarker(W.px, W.py, W.yaw, W.pitch)
W.center = { sxR, syR }
stub.advance(0.25, dt)

-- 4. Keyboard facing turn snaps yaw immediately without damping lag.
W.facing = 0.015; W.yaw = 0.015
local sxT, syT = projMarker(W.px, W.py, W.yaw, W.pitch)
W.center = { sxT, syT }
stub.advance(dt, dt)
near(R.CameraState().yaw, 0.015, "keyboard facing turn snaps yaw instantly", 1e-4)
W.facing = 0; W.yaw = 0
local sx0, sy0 = projMarker(W.px, W.py, 0, W.pitch)
W.center = { sx0, sy0 }
stub.advance(0.25, dt)

-- 5. Walking straight with +/- 1 px marker quantization jitter: lift and screen-space sy stay rock-steady.
W.speed = 7
local prevLift, maxDlift, maxDyWalk = nil, 0, 0
prevSy = nil
for i = 1, 90 do
	W.px = W.px + 7 * dt
	local mx, my = projMarker(W.px, W.py, 0, W.pitch, 0)
	local j = (i % 2 == 0) and 1.0 or -1.0
	W.center = { mx + j, my + j }
	stub.advance(dt, dt)
	local cs = R.CameraState()
	local _, sy = T.Project(cs.cam, 25, 0, (cs.dz or 0) * (25 / (200 - W.px)))
	if i > 20 and prevSy then
		local dy = math.abs(sy - prevSy)
		if dy > maxDyWalk then maxDyWalk = dy end
		local dl = math.abs(cs.lift - prevLift)
		if dl > maxDlift then maxDlift = dl end
	end
	prevSy, prevLift = sy, cs.lift
end
ok(maxDyWalk < 0.25, "walking +/-1 px marker jitter damped: maxDy=" .. maxDyWalk)
ok(maxDlift < 0.06, "walking lift quantization jitter damped: maxDlift=" .. maxDlift)
`);
});
