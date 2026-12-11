'use strict';
// Regression checks for Wave 5A hot-path CPU and allocation reductions:
// - Nav/Arrow: deduplicated UnitPosition/GetUnitSpeed/GetPlayerFacing, no GetSubZoneText in 20 Hz poll,
//   SetFormattedText distance matching ns.FormatDistance, lazy/guarded backing plate hook, sub-pixel deadband.
// - Nav/Nav, Bridges, Prompts: 1 s ticker skips redundant work when arrow is shown, bridges are off,
//   and no travel prompt is active, while keeping direct event refreshes and hidden-arrow recovery intact.
// - Maps/RouteLines: cached ui.reduceMotion (0 ns.Get calls/frame),
//   no redundant ClearAllPoints or per-sparkle pcall in sparkle().
// - QoL/Buttons: skips duplicate TargetInfo/paintCountsChanged after rebuild, skips duplicate ping macros
//   when PingLine() is nil (while keeping group right-click ping macros), and reuses scratch/row tables.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Arrow walking deduplicates API reads, avoids per-yard string churn, and keeps distance/backing behaviour', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_alloc.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N, A = stub.world, Polestar.Nav, stub.alloc
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 20, 50, 12)
Polestar.Set("nav.navRouting", false)
Polestar.Set("nav.travel", false)
Polestar.Set("nav.arrowBacking", false)
function GetUnitSpeed() return 7, 7, 7, 4.7 end

N.SetTarget(1429, 80, 50, "Goal Walk")
stub.advance(0.2)

local unitPos, unitSpeed, subZone, facing = 0, 0, 0, 0
local origUnitPos = UnitPosition
UnitPosition = function(...) unitPos = unitPos + 1; return origUnitPos(...) end
local origSpeed = GetUnitSpeed
GetUnitSpeed = function(...) unitSpeed = unitSpeed + 1; return origSpeed(...) end
local origSubZone = GetSubZoneText
GetSubZoneText = function(...) subZone = subZone + 1; return origSubZone(...) end
local origFacing = GetPlayerFacing
GetPlayerFacing = function(...) facing = facing + 1; return origFacing(...) end

-- Warm up once with a small step after wrapping UnitPosition so verification caches it.
w.moveTo(1429, 20.01, 50, 12)
stub.advance(0.05)
unitPos, unitSpeed, subZone, facing = 0, 0, 0, 0

local arrowFrame = N.arrow.frame
local onUpdate = arrowFrame:GetScript("OnUpdate")
local dt = 1 / 60
local totalKB, addonKB = A.measure(function()
	for i = 1, 600 do
		w.moveTo(1429, 20 + i * 0.05, 50 + math.sin(i * 0.03) * 0.5, 12)
		stub.now = stub.now + dt
		onUpdate(arrowFrame, dt)
	end
end)
local walkUnitPos, walkUnitSpeed, walkSubZone, walkFacing = unitPos, unitSpeed, subZone, facing
UnitPosition, GetUnitSpeed, GetSubZoneText, GetPlayerFacing = origUnitPos, origSpeed, origSubZone, origFacing

local ydText = N.arrow.distText:GetText()
local ydWant = Polestar.FormatDistance(900)

-- Metric formatting matches FormatDistance for both metres and kilometres.
Polestar.Set("nav.distanceUnit", "metres")
w.moveTo(1429, 50, 50, 12)
N.arrow:Refresh()
local mText = N.arrow.distText:GetText()
local mWant = Polestar.FormatDistance(900)

N.SetTarget(1429, 100, 50, "Far Metric")
w.moveTo(1429, 10, 50, 12)
N.arrow:Refresh()
local kmText = N.arrow.distText:GetText()
local kmWant = Polestar.FormatDistance(2700)

-- Backing plate installs lazily and refits when turned on.
Polestar.Set("nav.distanceUnit", "yards")
Polestar.Set("nav.arrowBacking", true)
N.SetTarget(1429, 80, 50, "Very Long Quest Objective Label That Exceeds The Default Arrow Frame Width Easily")
stub.advance(0.1)
local _, _, _, left = N.arrow.backing:GetPoint(1)
local _, _, _, right = N.arrow.backing:GetPoint(2)

emit({
	totalKB = totalKB,
	addonKB = addonKB,
	unitPos = walkUnitPos,
	unitSpeed = walkUnitSpeed,
	subZone = walkSubZone,
	facing = walkFacing,
	ydText = ydText, ydWant = ydWant,
	mText = mText, mWant = mWant,
	kmText = kmText, kmWant = kmWant,
	backingShown = N.arrow.backing:IsShown(),
	backingLeft = left,
	backingRight = right,
})`,
	}).emitted;
	assert.ok(out.unitPos <= 200, `expected <= 200 UnitPosition calls over 600 frames (1 per sample), got ${out.unitPos}`);
	assert.ok(out.unitSpeed <= 200, `expected <= 200 GetUnitSpeed calls over 600 frames, got ${out.unitSpeed}`);
	assert.equal(out.subZone, 0, 'GetSubZoneText must not be polled in OnUpdate');
	assert.ok(out.facing <= 600, `expected <= 600 GetPlayerFacing calls over 600 frames, got ${out.facing}`);
	assert.ok(out.addonKB < 20, `expected reduced addon allocations over 600 walking frames, got ${out.addonKB} KB`);
	assert.ok(out.totalKB < 90, `expected reduced total allocations over 600 walking frames, got ${out.totalKB} KB`);
	assert.equal(out.ydText, out.ydWant);
	assert.equal(out.mText, out.mWant);
	assert.equal(out.kmText, out.kmWant);
	assert.equal(out.backingShown, true);
	assert.ok(out.backingLeft < 0 && out.backingRight > 0, 'backing plate expands for wide labels once enabled');
});

test('RouteLines caches ui.reduceMotion and avoids sparkle ClearAllPoints/pcall churn', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_alloc.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N, R, A = stub.world, Polestar.Nav, Polestar.RouteLines, stub.alloc
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 50, 50, 12)
Polestar.Set("nav.travel", false)
Polestar.Set("nav.lineStyle", "dots")
Polestar.Set("ui.reduceMotion", false)
Polestar.Set("nav.drawIn", false)
local walk = {}
for i = 0, 40 do walk[#walk + 1] = { 0, -500 - i * 4, i * 3 } end
N.GetRouteGeometry = function() return { legs = { { kind = "walk", pts = walk, current = true } } } end
Polestar.Fire("NAV_ROUTE_GEOMETRY")
stub.advance(0.2)

local mm = R.GetMinimapFrame()
local driver
for _, fr in ipairs(stub.frames) do
	if fr.parent == mm and fr.scripts.OnUpdate then driver = fr end
end
local onUpdate = driver:GetScript("OnUpdate")

local getCalls, setStartCalls = 0, 0
local origGet = Polestar.Get
Polestar.Get = function(...) getCalls = getCalls + 1; return origGet(...) end
local origSetStart = stub.Methods.SetStartPoint
stub.Methods.SetStartPoint = function(self, ...) setStartCalls = setStartCalls + 1; return origSetStart(self, ...) end

local dt = 1 / 60
for i = 1, 600 do
	stub.now = stub.now + dt
	onUpdate(driver, dt)
end
local dotGet, dotStart = getCalls, setStartCalls

-- Setting ui.reduceMotion immediately stops the flowing-dot driver.
Polestar.Get = origGet
stub.Methods.SetStartPoint = origSetStart
Polestar.Set("ui.reduceMotion", true)
local driverAfterReduce = driver:IsShown()

-- Sparkles: no ClearAllPoints on already-anchored textures.
Polestar.Set("ui.reduceMotion", false)
Polestar.Set("nav.lineStyle", "sparkle")
stub.advance(0.1)
local clearCalls, rotCalls = 0, 0
local origClear = stub.Methods.ClearAllPoints
stub.Methods.ClearAllPoints = function(self, ...) clearCalls = clearCalls + 1; return origClear(self, ...) end
local origRot = stub.Methods.SetRotation
stub.Methods.SetRotation = function(self, ...) rotCalls = rotCalls + 1; return origRot(self, ...) end
for i = 1, 300 do
	stub.now = stub.now + dt
	onUpdate(driver, dt)
end
stub.Methods.ClearAllPoints = origClear
stub.Methods.SetRotation = origRot

emit({
	dotGet = dotGet,
	dotStart = dotStart,
	driverAfterReduce = driverAfterReduce,
	sparkleClears = clearCalls,
	sparkleRots = rotCalls,
})`,
	}).emitted;
	assert.equal(out.dotGet, 0, 'animated route-dot frames must not call ns.Get');
	assert.ok(out.dotStart > 0, `expected animated dots to update positions, got ${out.dotStart}`);
	assert.equal(out.driverAfterReduce, false, 'enabling ui.reduceMotion stops the flowing-dot driver');
	assert.equal(out.sparkleClears, 0, 'sparkle() must not call redundant ClearAllPoints before SetPoint');
	assert.ok(out.sparkleRots > 0, 'sparkle() still rotates textures when supported');
});

test('Nav 1 s ticks skip redundant Arrow/Bridges/Prompts work while shown, and keep event/recovery paths working', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_alloc.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N, C = stub.world, Polestar.Nav, Polestar.Compat
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 30, 50, 12)
Polestar.Set("nav.blizzardWaypoint", false)
Polestar.Set("nav.useTomTomArrow", false)
Polestar.Set("nav.worldTrail", false)
Polestar.Set("nav.travel", false)
Polestar.Set("nav.navRouting", false)

local tickFn
local origTicker = C_Timer.NewTicker
C_Timer.NewTicker = function(sec, fn, iter)
	if sec == 1 then tickFn = fn end
	return origTicker(sec, fn, iter)
end
N.SetTarget(1429, 70, 50, "Tick Target")
C_Timer.NewTicker = origTicker
stub.advance(0.2)
assert(N.arrow.frame:IsShown(), "arrow should be shown")

local sampleCalls, walkAimCalls, worldPosCalls, promptsWantedCalls = 0, 0, 0, 0
local origSample = N.Sample
N.Sample = function(...) sampleCalls = sampleCalls + 1; return origSample(...) end
if N.walk and N.walk.Aim then
	local origAim = N.walk.Aim
	N.walk.Aim = function(...) walkAimCalls = walkAimCalls + 1; return origAim(...) end
end
local origWorldPos = C.GetPlayerWorldPosition
C.GetPlayerWorldPosition = function(...) worldPosCalls = worldPosCalls + 1; return origWorldPos(...) end
local origWanted = N.prompts.Wanted
N.prompts.Wanted = function(...) promptsWantedCalls = promptsWantedCalls + 1; return origWanted(...) end

for i = 1, 60 do
	w.moveTo(1429, 30 + i * 0.2, 50, 12)
	stub.now = stub.now + 1
	tickFn()
end
local idleTick = {
	navSample = sampleCalls,
	walkAim = walkAimCalls,
	worldPos = worldPosCalls,
	promptsWanted = promptsWantedCalls,
}

-- Direct Nav.Refresh() (situation event) still hides immediately on entering an instance.
w.inInstance = true
N.Refresh()
local hiddenInInstance = not N.arrow.frame:IsShown()

-- Leaving the instance recovers the hidden arrow on the next 1 s tick.
w.inInstance = false
tickFn()
local shownAfterLeave = N.arrow.frame:IsShown()

emit({
	idleTick = idleTick,
	hiddenInInstance = hiddenInInstance,
	shownAfterLeave = shownAfterLeave,
})`,
	}).emitted;
	assert.deepEqual(out.idleTick, { navSample: 0, walkAim: 0, worldPos: 0, promptsWanted: 0 });
	assert.equal(out.hiddenInInstance, true, 'direct Nav.Refresh() hides shown arrow on instance entry');
	assert.equal(out.shownAfterLeave, true, '1 s tick still brings hidden arrow back after leaving instance');
});

test('Buttons refresh avoids duplicate TargetMacro/TargetInfo work solo while keeping group ping macros and count repaints', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_alloc.lua'],
		addons: ['Polestar'],
		before: 'SLASH_PING1 = nil',
		login: true,
		script: `
local w, E, B = stub.world, Polestar.Engine, Polestar.QoL.Buttons
w.faction, w.race, w.raceName, w.level = "Alliance", "Human", "Human", 10
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
Polestar.Set("ui.shown", true)
Polestar.Set("qol.targetSimple", false)
Polestar.Set("qol.targetButton", true)
Polestar.Set("qol.stepInteract", false)

local steps = {}
for i = 1, 52 do
	w.onQuest(1000 + i, { { required = 8, fulfilled = 0 } }, "Quest A " .. i)
	w.onQuest(2000 + i, { { required = 6, fulfilled = 0 } }, "Quest B " .. i)
	steps[i] = {
		title = "Step " .. i,
		goals = {
			{ t = "kill", quest = 1000 + i, oi = 1, count = 8, npc = 5000 + i, target = "Kobold Worker " .. i, map = 1429, x = 50, y = 50 },
			{ t = "kill", quest = 2000 + i, oi = 1, count = 6, npc = 6000 + i, target = "Defias Thug " .. i, map = 1429, x = 51, y = 51 },
			{ t = "accept", quest = 3000 + i, title = "Quest C " .. i, npc = 7000 + i, npcName = "Marshal Dughan " .. i, map = 1429, x = 42, y = 65 },
		},
	}
end
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/buttons-perf", pack = "test", title = "Buttons Perf", minLevel = 1, maxLevel = 60, steps = steps })
E.SetGuide("test/buttons-perf")
stub.advance(0.2)
E.Goto(1)
B.Refresh()

local macroCalls, infoCalls = 0, 0
local origMacro = B.TargetMacro
B.TargetMacro = function(...) macroCalls = macroCalls + 1; return origMacro(...) end
local origInfo = B.TargetInfo
B.TargetInfo = function(...) infoCalls = infoCalls + 1; return origInfo(...) end

for i = 2, 51 do
	E.Goto(i)
	B.Refresh()
end
local soloMacroCalls, soloInfoCalls = macroCalls, infoCalls
local soloRow1Left = B.rows[1]:GetAttribute("macrotext")
local soloRow1Right = B.rows[1]:GetAttribute("macrotext2")

-- Count-only update on the same step still updates progress text via the else path.
w.progress(1051, 1, 3)
stub.advance(0.1)
B.Refresh()
local updatedCount = B.rows[1].Count and B.rows[1].Count:GetText() or ""

-- With SLASH_PING1 present (group ping), right-click macro includes /ping while left-click stays plain.
SLASH_PING1 = "/ping"
E.Goto(52)
B.Refresh()
local groupRow1Left = B.rows[1]:GetAttribute("macrotext")
local groupRow1Right = B.rows[1]:GetAttribute("macrotext2")

emit({
	soloMacroCalls = soloMacroCalls,
	soloInfoCalls = soloInfoCalls,
	soloSameRight = soloRow1Left == soloRow1Right and soloRow1Left ~= nil,
	updatedCount = updatedCount,
	groupLeftHasPing = (groupRow1Left or ""):find("/ping", 1, true) ~= nil,
	groupRightHasPing = (groupRow1Right or ""):find("/ping [@target]", 1, true) ~= nil,
})`,
	}).emitted;
	// 50 steps * (1 target + 2 rows + 1 step) = 200 TargetMacro calls (down from 400 when ping was nil)
	assert.equal(out.soloMacroCalls, 200, `expected 200 solo TargetMacro calls (down from 400), got ${out.soloMacroCalls}`);
	// 50 steps * 2 listed mobs = 100 TargetInfo calls (down from 300)
	assert.equal(out.soloInfoCalls, 100, `expected 100 solo TargetInfo calls (down from 300), got ${out.soloInfoCalls}`);
	assert.equal(out.soloSameRight, true, 'when PingLine is nil, right-click macro still mirrors left-click macro');
	assert.equal(out.updatedCount, '3/8', 'count-only refresh on unchanged step updates row count');
	assert.equal(out.groupLeftHasPing, false, 'left-click stays plain when qol.pingTarget is off');
	assert.equal(out.groupRightHasPing, true, 'right-click includes /ping [@target] when PingLine is available');
});
