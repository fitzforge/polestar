'use strict';
// Ground Trail over docks and water (#5887): Booty Bay's docks sit 6-8 yd above bay water (z = 0, mark 1).
// Dry players must stay on dry dock surfaces (and bridge narrow water-only gaps along a pier) rather than
// dropping to water level or collapsing to camera-estimate, while swimming players track water surfaces.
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
	return runAddon({
		stubs: ['stub_world_trail.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		before,
		script: `
local NS = Polestar.WorldTrail
local Tr, R = NS.Terrain, NS.Render
local W = stub.worldTrail
W.install(); stub.login()
local CELL = 1600 / 3 / 128
local function middle(x) return (math.floor((x + 29.5 * 1600 / 3) / CELL) + 0.5) * CELL - 29.5 * 1600 / 3 end
local function enable() Polestar.Set("nav.worldTrail", true); stub.advance(2.1); stub.advance(0.5) end
local function frame(dt) stub.advance(dt or 0.05) end
${script}`,
	}).emitted;
}

test('Terrain.Seed, Closest and Nearest prefer dry dock over bay water when dry and water when swimming (#5887)', () => {
	const [out] = run(`
local dockCell = { n = 2, [1] = 0, [-1] = 1, [2] = 8, [-2] = 0 } -- bay water (0) + dock deck (8)
local waterOnly = { n = 1, [1] = 0, [-1] = 1 }
local swim = false
IsSwimming = function() return swim end

local drySeed, drySeedM = Tr.Seed(dockCell, false)
local dryClosest = Tr.Closest(dockCell, 2) -- closer numerically to water (0), but dry player is on the dock
local dryNearest = Tr.Nearest(dockCell, 4, 6)

swim = true
local wetSeed, wetSeedM = Tr.Seed(dockCell, false)
local wetClosest = Tr.Closest(dockCell, 6) -- closer numerically to dock (8), but swimmer is in the water
local wetNearest = Tr.Nearest(dockCell, 2, 10)

swim = false
local onlyWaterSeed = Tr.Seed(waterOnly, false)

-- Ghost walks on water: both dry and water surfaces remain eligible.
UnitIsGhost = function() return true end
local ghostClosestLow = Tr.Closest(dockCell, 2)
local ghostClosestHigh = Tr.Closest(dockCell, 6)

emit({
	drySeed = drySeed, drySeedM = drySeedM,
	dryClosest = dryClosest, dryNearest = dryNearest,
	wetSeed = wetSeed, wetSeedM = wetSeedM,
	wetClosest = wetClosest, wetNearest = wetNearest,
	onlyWaterSeed = onlyWaterSeed,
	ghostClosestLow = ghostClosestLow, ghostClosestHigh = ghostClosestHigh,
})`);
	assert.deepEqual(out, {
		drySeed: 8, drySeedM: 0,
		dryClosest: 8, dryNearest: 8,
		wetSeed: 0, wetSeedM: 1,
		wetClosest: 0, wetNearest: 0,
		onlyWaterSeed: 0,
		ghostClosestLow: 0, ghostClosestHigh: 8,
	});
});

test('Booty Bay dock strip stays on the deck across water-only pier gaps and without a floor seed, and switches cleanly when swimming (#5887)', () => {
	const [out] = run(`
local swim = false
IsSwimming = function() return swim end
for key, value in pairs({ Ahead = 6.5, Length = 20, Gap = 1.4, Width = 0, Fade = 0.5, Flow = 0 }) do
	Polestar.Set("nav.worldTrail" .. key, value)
end
-- Dock at z = 8 over bay water (z = 0, mark 1), with a 1-cell water-only gap around x = 22 (narrow pier / smoothed corner).
W.engine(function(c, x, y, out)
	local m = middle(x)
	if m >= 20 and m <= 25 then
		out[1], out[-1] = 0, 1
		return 1
	end
	out[1], out[-1], out[2], out[-2] = 0, 1, 8, 2 -- indoor/WMO dock over bay water
	return 2
end)
-- Case 1: no walk.Floor seed yet; dry player on the dock still samples z = 8 across the water-only gap.
Polestar.Nav.walk = { Floor = function() return nil end }
W.pitch = math.rad(20); W.marker = false
enable()
local noSeedSource = R.Probe().heightSource
local noSeedFloor = R.Probe().floor
local _, shown1 = R.Fades()
local minZ1, maxZ1, n1 = math.huge, -math.huge, 0
for i = 1, shown1.n do
	local z = shown1[i].z
	if z then n1 = n1 + 1; minZ1 = math.min(minZ1, z); maxZ1 = math.max(maxZ1, z) end
end

-- Case 2: walk.Floor = 8 on a z = 6 lower pier with a 1-cell water-only gap (abs(0 - 6) == STRIP_RISE):
-- must bridge at z = 6, never plunge into z = 0 water.
W.engine(function(c, x, y, out)
	local m = middle(x)
	if m >= 20 and m <= 25 then
		out[1], out[-1] = 0, 1
		return 1
	end
	out[1], out[-1], out[2], out[-2] = 0, 1, 6, 0
	return 2
end)
Polestar.Nav.walk = { Floor = function() return 6 end }
frame(0.5)
local lowSource = R.Probe().heightSource
local _, shown2 = R.Fades()
local minZ2, maxZ2, n2 = math.huge, -math.huge, 0
for i = 1, shown2.n do
	local z = shown2[i].z
	if z then n2 = n2 + 1; minZ2 = math.min(minZ2, z); maxZ2 = math.max(maxZ2, z) end
end

-- Case 3: player jumps into the bay and starts swimming: strip invalidates and tracks water (z = 0).
swim = true
Polestar.Nav.walk = { Floor = function() return 0 end }
frame(0.5)
local swimSource = R.Probe().heightSource
local swimFloor = R.Probe().floor

-- Case 4: player climbs back onto the dock: strip switches back to dry dock (z = 6).
swim = false
Polestar.Nav.walk = { Floor = function() return 6 end }
frame(0.5)
local backSource = R.Probe().heightSource
local backFloor = R.Probe().floor

emit({
	noSeedSource = noSeedSource, noSeedFloor = noSeedFloor, n1 = n1, minZ1 = minZ1, maxZ1 = maxZ1,
	lowSource = lowSource, n2 = n2, minZ2 = minZ2, maxZ2 = maxZ2,
	swimSource = swimSource, swimFloor = swimFloor,
	backSource = backSource, backFloor = backFloor,
})`, 'stub.cvars.cameraSavedPitch="20"');
	assert.equal(out.noSeedSource, 'walking-map samples');
	assert.ok(Math.abs(out.noSeedFloor - 8) < 0.01, `expected floor 8, got ${out.noSeedFloor}`);
	assert.ok(out.n1 >= 8 && Math.abs(out.minZ1 - 8) < 0.01 && Math.abs(out.maxZ1 - 8) < 0.01,
		`dry dock sparkles must stay at z=8 across gap: n=${out.n1}, range=[${out.minZ1}, ${out.maxZ1}]`);
	assert.equal(out.lowSource, 'walking-map samples');
	assert.ok(out.n2 >= 8 && Math.abs(out.minZ2 - 6) < 0.01 && Math.abs(out.maxZ2 - 6) < 0.01,
		`low pier sparkles must bridge at z=6, not dip to water: n=${out.n2}, range=[${out.minZ2}, ${out.maxZ2}]`);
	assert.equal(out.swimSource, 'walking-map samples');
	assert.ok(Math.abs(out.swimFloor - 0) < 0.01, `swimming floor must switch to 0, got ${out.swimFloor}`);
	assert.equal(out.backSource, 'walking-map samples');
	assert.ok(Math.abs(out.backFloor - 6) < 0.01, `climbing back onto dock must switch back to 6, got ${out.backFloor}`);
});

test('Terrain.Sees on an indoor/WMO dock is not blocked by open bay water below the sightline, while dry walls still block (#5887)', () => {
	const [out] = run(`
IsSwimming = function() return false end
-- WMO dock (z = 6, mark 2 indoor) on both sides of 10 yd of open bay water (z = 0, mark 1 outdoor water).
W.engine(function(c, x, y, out)
	if x >= 22 and x < 34 then
		out[1], out[-1] = 0, 1
		return 1
	end
	out[1], out[-1], out[2], out[-2] = 0, 1, 6, 2
	return 2
end)
Tr.Begin(0, 10, 0, 0, true)
local acrossWater = Tr.Sees(10, 0, 7.5, 45, 0, 6.5, true, 6)

-- Dry outdoor terrain (mark 0) at dock height between indoor piers still acts as a building wall.
W.engine(function(c, x, y, out)
	if x >= 22 and x < 34 then
		out[1], out[-1] = 6, 0
		return 1
	end
	out[1], out[-1] = 6, 2
	return 1
end)
Tr.Begin(0, 10, 0, 1, true)
local acrossWall = Tr.Sees(10, 0, 7.5, 45, 0, 6.5, true, 6)
emit({ acrossWater = acrossWater, acrossWall = acrossWall })`);
	assert.equal(out.acrossWater, true, 'open bay water below an indoor/WMO dock must not block sight');
	assert.equal(out.acrossWall, false, 'dry surface of opposite indoor class still blocks sight');
});
