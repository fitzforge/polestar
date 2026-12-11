'use strict';
// KB+M, controller (C_GamePad), camera-pivot, active-motion framerate, and
// floating 3D magical dust tests for Polestar_GroundTrail/Render.lua and Math.lua.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const files = [
	'Core/Init.lua',
	'Nav/WorldTrail.lua', '../Polestar_GroundTrail/Looks.lua',
	'Maps/RouteSparkle.lua',
	'../Polestar_GroundTrail/Math.lua',
	'../Polestar_GroundTrail/Terrain.lua',
	'../Polestar_GroundTrail/Render.lua',
];

function runtime(script, before = '') {
	const result = runAddon({
		stubs: ['stub_world_trail.lua'],
		before,
		addons: [{ name: 'Polestar', files }],
		script: `
local W = stub.worldTrail; W.install()
local NS = Polestar.WorldTrail; local T, R = NS.Trail, NS.Render
local function ok(v, msg) assert(v, msg or 'assertion failed') end
local function near(a, b, msg, eps)
	eps = eps or 1e-4
	assert(type(a) == 'number' and math.abs(a - b) <= eps, (msg or 'mismatch') .. ': got ' .. tostring(a) .. ', expected ' .. tostring(b))
end
local function enable()
	stub.login()
	Polestar.Set('nav.worldTrail', true)
	Polestar.Set('nav.worldTrailSight', false)
end
local function frame(dt) stub.advance(dt or 0.05) end
local function pin(gx, gy)
	W.marker = true
	W.pin = { uiMapID = 1, position = { x = (200 - gy) / 400, y = (gx + 200) / 400 } }
	W.markerAt = { gx, gy }
end
` + script + `
assert(#Polestar.Errors() == 0, 'no swallowed runtime errors: ' .. tostring(Polestar.Errors()[1]))
emit(true)
`,
	}).emitted;
	assert.equal(result[0], true);
}

test('ground trail anchors and clips to WorldFrame (not full UIParent) when a viewport addon like Offhand shrinks or offsets the 3D screen', () => {
	runtime(`
-- Simulate Offhand: UIParent spans two monitors (3840x1080), while WorldFrame is the left monitor (1920x1080).
UIParent:SetSize(3840, 1080)
local clipped = false
WorldFrame = CreateFrame("Frame", "WorldFrame")
WorldFrame:SetSize(1920, 1080)
local origCreate = CreateFrame
-- Check left-half WorldFrame: gr gets 1920x1080 (centered at x=960, not x=1920 seam) and SetClipsChildren(true).
enable(); frame(2.1)
local gr = R.GroundFrame()
near(gr:GetWidth(), 1920, 'gr width matches WorldFrame, not dual-screen UIParent', 1e-4)
near(gr:GetHeight(), 1080, 'gr height matches WorldFrame', 1e-4)
ok(gr.used > 0, 'trail renders inside WorldFrame')
-- Every placed sparkle must sit inside WorldFrame's [0, 1920] horizontal bounds, centered around 960 (not 1920).
local sumX, count = 0, 0
for i = 1, gr.used do
	local _, _, _, x = gr.stars[i]:GetPoint(1)
	ok(x >= 0 and x <= 1920, 'sparkle x inside WorldFrame: ' .. tostring(x))
	sumX, count = sumX + x, count + 1
end
ok(count > 0 and math.abs(sumX / count - 960) < 120, 'trail centered on left monitor (~960), got ' .. tostring(sumX / count))
-- Simulate right-half WorldFrame (GetLeft() = 1920): marker screen-space x shifts into gr-local coordinates.
gr.GetLeft = function() return 1920 end
gr.GetBottom = function() return 0 end
local navFrame = C_Navigation.GetFrame()
local origCenter = navFrame.GetCenter
navFrame.GetCenter = function() return 1920 + 960, 540 end
W.marker = true; W.pin = { uiMapID = 1, position = { x = 0.5, y = 1.0 } }; W.markerAt = { 200, 0 }
W.clamped = false
frame(0.1)
local st = R.CameraState()
near(st.ax, 960, 'marker x subtracts WorldFrame GetLeft() offset', 1e-3)
near(st.ay, 540, 'marker y subtracts WorldFrame GetBottom() offset', 1e-3)
navFrame.GetCenter = origCenter
`);
});

test('dragging a UI window or slider with LeftButton never hides the trail or marks camera adrift', () => {
	runtime(`
local slider = {}
GetMouseFoci = function() return W.foci or {} end
W.cursor = { 0, 0 }
enable(); frame(2.1)
ok(R.GroundFrame().used > 0, 'trail starts visible')
ok(not R.CameraState().turned and not R.CameraState().adrift, 'starts clean')
-- Hold LeftButton on a UI slider for 0.6 s while moving cursor vertically.
W.foci = { slider }; W.left = true; W.cursor = { 0, -35 }
for i = 1, 12 do frame(0.05) end
ok(not R.CameraState().turned, 'UI drag must not mark camera turned')
ok(not R.CameraState().adrift, 'UI drag must not collapse trail to short mode')
ok(R.GroundFrame().used > 0, 'trail remains visible while dragging a slider')
near(R.CameraState().pitch, 0.42, 'pitch untouched by UI drag', 1e-6)
W.left = false; W.cursor = { 0, 0 }; frame(0.05)
ok(not R.CameraState().turned and not R.CameraState().adrift, 'still clean after release')
`);
});

test('stale yaw offset after marker leaves view decays smoothly when walking in follow-camera mode', () => {
	runtime(`
stub.cvars.cameraSmoothStyle = "1"
pin(200, 0); W.yaw = 0.45; W.facing = 0; W.pitch = 0.42
enable(); frame(2.1)
near(R.CameraState().offset, 0.45, 'marker measured non-zero yaw offset', 1e-2)
ok(not R.CameraState().turned, 'marker cleared turned flag')
-- Marker leaves screen and player runs forward: follow camera recenters behind character.
W.marker = false; W.speed = 7
for i = 1, 40 do frame(0.05) end
ok(math.abs(R.CameraState().offset) < 0.05, 'yaw offset decayed toward 0 while running: ' .. tostring(R.CameraState().offset))
-- In Never-follow mode (0), offset is preserved instead of forced to 0.
stub.cvars.cameraSmoothStyle = "0"
pin(200, 0); W.yaw = 0.45; W.facing = 0; frame(0.1)
near(R.CameraState().offset, 0.45, 'measured again', 1e-2)
W.marker = false; W.speed = 7
for i = 1, 20 do frame(0.05) end
near(R.CameraState().offset, 0.45, 'Never-follow keeps yaw offset', 1e-2)
`);
});

test('a controller orbit with no marker yet decays back behind the character when running', () => {
	runtime(`
local pad = { cx = 0, cy = 0 }
C_GamePad = {
	IsEnabled = function() return true end,
	GetActiveDeviceID = function() return 1 end,
	StickIndexToConfigName = function(i) return i == 0 and "Camera" or nil end,
	GetDeviceMappedState = function()
		return { stickCount = 1, sticks = { { x = pad.cx, y = pad.cy, len = math.sqrt(pad.cx * pad.cx + pad.cy * pad.cy) } }, buttons = {} }
	end,
}
stub.cvars.GamePadCameraYawSpeed = "1.3"
stub.cvars.gamepadInvertYaw = "0"
stub.cvars.GamePadTurnWithCamera = "3" -- standing still orbits the camera
stub.cvars.cameraSmoothStyle = "1"
enable(); frame(2.1)
-- Orbit with the right stick while no game waypoint has been read.
pad.cx = 0.8
for i = 1, 6 do frame(0.05) end
ok(math.abs(R.CameraState().offset) > 0.3, 'the orbit left a yaw offset: ' .. tostring(R.CameraState().offset))
pad.cx = 0; frame(0.05); frame(0.05)
-- Running in a follow camera: the view recentres, so the offset decays.
W.speed = 7
for i = 1, 40 do frame(0.05) end
ok(math.abs(R.CameraState().offset) < 0.05, 'yaw offset decayed toward 0 while running: ' .. tostring(R.CameraState().offset))
`);
});

test('controller right stick updates pitch while moving instead of dumping tilt into fake lift, and follows pitch off screen', () => {
	runtime(`
local pad = { cx = 0, cy = 0, mx = 0, my = 0 }
C_GamePad = {
	IsEnabled = function() return true end,
	GetActiveDeviceID = function() return 1 end,
	StickIndexToConfigName = function(i) return i == 0 and "Movement" or (i == 1 and "Camera" or nil) end,
	GetDeviceMappedState = function()
		return {
			stickCount = 2,
			sticks = {
				{ x = pad.mx, y = pad.my, len = math.sqrt(pad.mx * pad.mx + pad.my * pad.my) },
				{ x = pad.cx, y = pad.cy, len = math.sqrt(pad.cx * pad.cx + pad.cy * pad.cy) },
			},
			buttons = {},
		}
	end,
}
stub.cvars.GamePadCameraPitchSpeed = "1.0"
stub.cvars.gamepadInvertPitch = "0"
pin(200, 0); W.pitch = 0.35; W.yaw = 0; W.facing = 0
enable(); frame(2.1)
near(R.CameraState().pitch, 0.35, 'initial pitch measured', 1e-2)
-- Player runs forward AND tilts the camera down with the right stick (cy = -0.8 -> pitch rises).
W.speed = 7; pad.cy = -0.8
for i = 1, 10 do
	W.pitch = W.pitch + 0.04
	W.px = W.px + 0.35
	frame(0.05)
end
near(R.CameraState().pitch, W.pitch, 'right-stick tilt solved as pitch while running', 2e-2)
ok(math.abs(R.Probe().lift) < 1, 'right-stick tilt not dumped into fake lift: ' .. tostring(R.Probe().lift))
ok(R.Probe().gamepad == true, 'probe reports gamepad active')
-- Now marker leaves screen while right stick keeps tilting: pitch continues following smoothly.
W.marker = false
local before = R.CameraState().pitch
pad.cy = -0.8
for i = 1, 6 do frame(0.05) end
ok(R.CameraState().pitch > before + 0.15, 'off-screen right-stick tilt advances pitch: ' .. before .. ' -> ' .. R.CameraState().pitch)
ok(not R.CameraState().adrift, 'learned gamepad tilt keeps trail full instead of collapsing to short')
`);
});

test('controller right stick orbits camera when standing still and tracks character when GamePadTurnWithCamera=2', () => {
	runtime(`
local pad = { cx = 0, cy = 0 }
C_GamePad = {
	IsEnabled = function() return true end,
	GetActiveDeviceID = function() return 1 end,
	StickIndexToConfigName = function(i) return i == 0 and "Camera" or nil end,
	GetDeviceMappedState = function()
		return {
			stickCount = 1,
			sticks = { { x = pad.cx, y = pad.cy, len = math.sqrt(pad.cx * pad.cx + pad.cy * pad.cy) } },
			buttons = {},
		}
	end,
}
stub.cvars.GamePadCameraYawSpeed = "1.3"
stub.cvars.gamepadInvertYaw = "0"
stub.cvars.GamePadTurnWithCamera = "3" -- standing still orbits camera
enable(); frame(2.1)
near(R.CameraState().offset or 0, 0, 'starts behind character')
pad.cx = 0.8
for i = 1, 6 do frame(0.05) end
ok(math.abs(R.CameraState().offset) > 0.3, 'standing right-stick push orbits camera offset: ' .. tostring(R.CameraState().offset))
ok(R.GroundFrame().used > 0, 'trail remains drawn while orbiting with right stick')
-- GamePadTurnWithCamera=2 (Always): right stick turns character with camera, resetting offset to 0.
stub.cvars.GamePadTurnWithCamera = "2"
pad.cx = 0.8; frame(0.05)
near(R.CameraState().offset, 0, 'Always mode keeps camera behind character')
`);
});

test('controller jump button (PAD1) is recognized as an upward jump instead of a ledge fall', () => {
	runtime(`
local padJump = false
C_GamePad = {
	IsEnabled = function() return true end,
	GetActiveDeviceID = function() return 1 end,
	StickIndexToConfigName = function(i) return i == 0 and "Movement" or nil end,
	ButtonBindingToIndex = function(k) return k == "PAD1" and 0 or nil end,
	GetDeviceMappedState = function()
		return {
			stickCount = 1,
			sticks = { { x = 0, y = 0.5, len = 0.5 } },
			buttons = { [1] = padJump },
		}
	end,
}
W.jumpKey = "SPACE"; W.keys = {} -- keyboard SPACE is bound, NOT held
enable(); frame(2.1)
-- Press PAD1 on controller and leave the ground.
padJump = true; frame(0.05)
padJump = false; W.falling = true; frame(0.05)
ok(R.Probe().air == "jumping", 'controller PAD1 jump detected as jumping, not falling: ' .. tostring(R.Probe().air))
ok((R.Probe().airHeight or 0) > 0.1, 'upward jump height reckoned: ' .. tostring(R.Probe().airHeight))
`);
});

test('Trail.PivotHeight adjusts for race, mounts, and swimming while preserving Trail.PIVOT default', () => {
	runtime(`
near(T.PivotHeight(), T.PIVOT, 'default without race/mount globals')
UnitRace = function() return "Gnome", "Gnome" end
near(T.PivotHeight(), 1.25, 'Gnome pivot lower than default')
UnitRace = function() return "Tauren", "Tauren" end
near(T.PivotHeight(), 2.35, 'Tauren pivot higher than default')
IsMounted = function() return true end
near(T.PivotHeight(), 3.20, 'mounted Tauren adds mount height')
IsSwimming = function() return true end
near(T.PivotHeight(), 1.1, 'swimming uses swim pivot')
`);
});

test('width-bearing looks hug low along the ground with pitch-foreshortened halos, while Breadcrumbs stays flat', () => {
	runtime(`
local projected = {}
local baseProject = T.Project
T.Project = function(cam, x, y, z)
	projected[#projected + 1] = z
	return baseProject(cam, x, y, z)
end
enable(); frame(2.1)
-- Default Stardust (width=2.6): core sits at groundLift (0) and low shimmer stays <= 0.22 yd off the ground.
projected = {}; frame(0.05)
local minZ, maxZ, countLow = 999, -999, 0
for _, z in ipairs(projected) do
	if z < minZ then minZ = z end
	if z > maxZ then maxZ = z end
	if z > 0.01 then countLow = countLow + 1 end
end
near(minZ, 0, 'core glints stay grounded for clear 3D depth anchoring', 1e-3)
ok(maxZ > 0.05 and maxZ <= 0.22 and countLow > 5, 'default stardust hugs low along the ground: maxZ=' .. maxZ .. ', count=' .. countLow)
local g = R.GroundFrame()
local hw, hh = g.halos[1]:GetWidth(), g.halos[1]:GetHeight()
ok(hw > 0 and hh / hw < 0.55, 'ground halos are foreshortened ovals at default pitch: ratio=' .. (hh / hw))
-- Steep top-down pitch rounds the ground halo out toward a circle (near pin stays in view at 75 deg).
W.marker = true; pin(18, 0); W.pitch = math.rad(75); frame(0.05)
local hwSteep, hhSteep = g.halos[1]:GetWidth(), g.halos[1]:GetHeight()
ok(hwSteep > 0 and hhSteep / hwSteep > 0.85, 'steep pitch rounds ground halos out: ratio=' .. (hhSteep / hwSteep))
-- Breadcrumbs (width=0, speed=0): all glints stay flat at 0.
NS.ApplyPreset('breadcrumbs')
projected = {}; frame(0.05)
for _, z in ipairs(projected) do near(z, 0, 'Breadcrumbs stays grounded', 1e-6) end
`);
});

test('active camera or player motion paints every display frame while idle keeps the 40 Hz ceiling', () => {
	runtime(`
enable(); frame(2.1)
local baseEmit, draws = T.Emit, 0
T.Emit = function(...) draws = draws + 1; return baseEmit(...) end
-- Stationary: 40 Hz ceiling (<= 5 paints in 0.1 s).
for i = 1, 50 do frame(0.002) end
ok(draws > 0 and draws <= 5, 'stationary keeps 40 Hz cap: ' .. draws)
-- Actively moving: paints every single display frame (no 40 Hz stutter).
draws = 0; W.speed = 7
for i = 1, 20 do frame(0.008) end
T.Emit = baseEmit
ok(draws == 20, 'active motion paints every display frame: ' .. draws)
`);
});
