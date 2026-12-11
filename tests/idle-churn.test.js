'use strict';
// Idle memory churn and quest-log CheckCarried allocations:
// - Compat.MapToWorld caches linear live map bounds and falls back for non-linear or swapped C_Map APIs.
// - Compat.GetPlayerWorldPosition uses UnitPosition outdoors once verified against C_Map, falling back
//   indoors, in instances, on secret values, or when UnitPosition disagrees with C_Map.
// - Nav/Arrow skips world sampling while standing still with UnitPosition and wakes immediately on
//   movement, facing turns, speed changes, or target updates.
// - Nav/Pins keeps its stillness fast path when only minimap view watchers are active.
// - RoutePlan.CheckCarried computes carriedSig without building display rows or unpacking Codex quest
//   records, and skips/clears when no guide is open.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Compat.MapToWorld interpolates from cached live bounds and handles non-linear and swapped APIs', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_alloc.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, C, A = stub.world, Polestar.Compat, stub.alloc
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
local calls = 0
local orig = C_Map.GetWorldPosFromMapPos
C_Map.GetWorldPosFromMapPos = function(map, pos)
	calls = calls + 1
	return orig(map, pos)
end
local c1, x1, y1 = C.MapToWorld(1429, 25, 75)
local afterFirst = calls
local _, churn = A.measure(function()
	for i = 1, 200 do
		local c, x, y = C.MapToWorld(1429, 25, 75)
		assert(c == c1 and x == x1 and y == y1)
	end
end)
local afterLoop = calls

-- Swapping C_Map.GetWorldPosFromMapPos invalidates cached bounds; a non-linear map falls back to live calls.
local nlCalls = 0
C_Map.GetWorldPosFromMapPos = function(map, pos)
	nlCalls = nlCalls + 1
	return 0, CreateVector2D(pos.y * pos.y * 100, pos.x * 100)
end
local _, nx1, ny1 = C.MapToWorld(1429, 50, 50)
local nlAfterFirst = nlCalls
local _, nx2, ny2 = C.MapToWorld(1429, 50, 20)
emit({
	first = { c1, x1, y1 },
	afterFirst = afterFirst,
	afterLoop = afterLoop,
	churn = churn,
	nl = { nx1, ny1, nx2, ny2, nlAfterFirst, nlCalls },
})`,
	}).emitted;
	assert.deepEqual(out.first, [0, -1000, 750]);
	assert.equal(out.afterLoop, out.afterFirst, 'cached linear map makes no further C_Map.GetWorldPosFromMapPos calls');
	assert.equal(out.churn, 0, '200 MapToWorld calls allocate nothing once bounds are cached');
	assert.equal(out.nl[0], 25, 'non-linear map evaluates live at (50, 50)');
	assert.equal(out.nl[2], 4, 'non-linear map evaluates live at (50, 20)');
	assert.ok(out.nl[5] > out.nl[4], 'non-linear map falls back to live C_Map calls');
});

test('Compat.GetPlayerWorldPosition uses zero-alloc UnitPosition outdoors and falls back cleanly', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_alloc.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, C, A = stub.world, Polestar.Compat, stub.alloc
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 40, 60, 12)
local mapCalls = 0
local origPos = C_Map.GetPlayerMapPosition
C_Map.GetPlayerMapPosition = function(map, unit)
	mapCalls = mapCalls + 1
	return origPos(map, unit)
end
local c0, x0, y0 = C.GetPlayerWorldPosition()
local afterVerify = mapCalls
local _, churn = A.measure(function()
	for i = 1, 200 do
		local c, x, y = C.GetPlayerWorldPosition()
		assert(c == c0 and x == x0 and y == y0)
	end
end)
local afterFast = mapCalls

-- Indoors falls back to C_Map.
w.indoors = true
local ci, xi, yi = C.GetPlayerWorldPosition()
local afterIndoors = mapCalls
w.indoors = false

-- In an instance returns nil.
w.inInstance = true
local inst = { C.GetPlayerWorldPosition() }
w.inInstance = false

-- Mismatched UnitPosition (e.g. a height-only mock) falls back to C_Map and returns the map position.
local origUnitPos = UnitPosition
function UnitPosition(unit) if unit == "player" then return 0, 0, 12, 0 end end
local cm, xm, ym = C.GetPlayerWorldPosition()
UnitPosition = origUnitPos

emit({
	outdoors = { c0, x0, y0 },
	afterVerify = afterVerify,
	afterFast = afterFast,
	churn = churn,
	indoors = { ci, xi, yi, afterIndoors },
	inst = inst,
	mismatch = { cm, xm, ym },
})`,
	}).emitted;
	assert.deepEqual(out.outdoors, [0, -700, 300]);
	assert.equal(out.afterFast, out.afterVerify, 'outdoors steady-state makes no C_Map.GetPlayerMapPosition calls');
	assert.equal(out.churn, 0, '200 outdoors GetPlayerWorldPosition calls allocate nothing');
	assert.deepEqual(out.indoors.slice(0, 3), [0, -700, 300]);
	assert.ok(out.indoors[3] > out.afterFast, 'indoors falls back to C_Map.GetPlayerMapPosition');
	assert.deepEqual(out.inst, {}, 'in-instance returns nil');
	assert.deepEqual(out.mismatch, [0, -700, 300], 'mismatched UnitPosition falls back to C_Map');
});

test('Arrow skips idle world sampling while standing still and wakes on movement, facing, speed or target change', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, N = stub.world, Polestar.Nav
local A = N.arrow
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
Polestar.Set("nav.navRouting", false)
local runSpd = 7
function GetUnitSpeed() return 0, runSpd, 7, 4.7 end

N.SetTarget(1429, 60, 60, "Goal A")
stub.advance(1) -- settle initial arrow and still baseline

local samples = 0
local origSample = N.Sample
N.Sample = function(...)
	-- Count samples originating from Nav/Arrow.lua.
	local src = debug.getinfo(2, "S").source
	if src:find("Arrow.lua", 1, true) then samples = samples + 1 end
	return origSample(...)
end

stub.advance(5)
local whileStill = samples

-- Movement wakes immediately.
w.moveTo(1429, 49, 42, 12)
stub.advance(0.1)
local afterMove = samples
stub.advance(2)
local settledAgain = samples

-- Facing change wakes immediately.
w.facing = 1.2
stub.advance(0.1)
local afterTurn = samples

-- Run speed change (mount up) wakes immediately.
runSpd = 11.2
stub.advance(0.1)
local afterMount = samples

-- Target change wakes immediately.
N.SetTarget(1429, 70, 70, "Goal B")
local afterTarget = samples

emit({
	whileStill = whileStill,
	afterMove = afterMove,
	settledAgain = settledAgain,
	afterTurn = afterTurn,
	afterMount = afterMount,
	afterTarget = afterTarget,
})`,
	}).emitted;
	assert.equal(out.whileStill, 0, 'five seconds standing still triggers zero Arrow Nav.Sample calls');
	assert.ok(out.afterMove > 0, 'movement wakes Arrow sampling immediately');
	assert.equal(out.settledAgain - out.afterMove, 0, 'stops sampling again once still');
	assert.ok(out.afterTurn > out.settledAgain, 'facing turn wakes Arrow sampling');
	assert.ok(out.afterMount > out.afterTurn, 'run speed change wakes Arrow sampling');
	assert.ok(out.afterTarget > out.afterMount, 'target change wakes Arrow sampling');
});

test('Pins minimap watcher stays on its UnitPosition fast path with only view watchers and no pins', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, C, Pins = stub.world, Polestar.Compat, Polestar.Pins
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
-- Ensure no minimap pins exist so redraw leaves dirty=true while a view watcher runs.
Pins.ClearTrail()
local calls = 0
local orig = C.GetPlayerWorldPosition
C.GetPlayerWorldPosition = function(...)
	local src = debug.getinfo(2, "S").source
	if src:find("Pins.lua", 1, true) then calls = calls + 1 end
	return orig(...)
end
local seen = 0
Pins.WatchMinimapView("test.idle", function() seen = seen + 1 end)
stub.advance(1) -- driver settles and hides
calls = 0
stub.advance(3) -- 30 watcher ticks while standing still
local stillCalls = calls
w.moveTo(1429, 55, 42, 12)
stub.advance(0.3)
local movedSeen = seen
Pins.WatchMinimapView("test.idle", nil)
emit({ stillCalls = stillCalls, movedSeen = movedSeen })`,
	}).emitted;
	assert.equal(out.stillCalls, 0, 'watcher skips GetPlayerWorldPosition while standing still with viewWatchers only');
	assert.ok(out.movedSeen >= 2, 'moving wakes the minimap view watcher');
});

test('RoutePlan.CheckCarried avoids Codex/row allocations, still fires CARRIED_CHANGED, and clears with no guide', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w, E, C, P = stub.world, Polestar.Engine, Polestar.Compat, Polestar.RoutePlan
w.faction, w.race, w.raceName, w.level = "Alliance", "Human", "Human", 12
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42, 12)
w.onQuest(40, {}, "A Fishy Peril")
w.onQuest(41, {}, "Handed In Later")
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/carried-sig", pack = "test", title = "Carried Sig", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Step 1", goals = { { t = "turnin", quest = 41, title = "Handed In Later", npc = 99, map = 1429, x = 50, y = 50 } } },
} })
E.SetGuide("test/carried-sig")
stub.fire("QUEST_LOG_UPDATE")
stub.advance(1)

local codexCalls, titleCalls, infoCalls = 0, 0, 0
local function fromRoutePlan()
	local src = debug.getinfo(3, "S")
	return src and src.source and src.source:find("RoutePlan.lua", 1, true) ~= nil
end
Polestar.Codex.Quest = function(q) if fromRoutePlan() then codexCalls = codexCalls + 1 end return { id = q, level = 10, xp = 1000 } end
local origTitle, origInfo = C.GetQuestTitle, C.GetPlayerInfo
C.GetQuestTitle = function(...) if fromRoutePlan() then titleCalls = titleCalls + 1 end return origTitle(...) end
C.GetPlayerInfo = function(...) if fromRoutePlan() then infoCalls = infoCalls + 1 end return origInfo(...) end
local list = P.Carried()
assert(#list == 1 and list[1].quest == 40)

codexCalls, titleCalls, infoCalls = 0, 0, 0
local changes = 0
local atFire = {}
local origFire = Polestar.Fire
Polestar.Fire = function(ev, ...)
	if ev == "CARRIED_CHANGED" then
		changes = changes + 1
		atFire[changes] = { codex = codexCalls, title = titleCalls, info = infoCalls }
	end
	return origFire(ev, ...)
end

-- Stable CheckCarried: no Codex, title, or player-info calls and no event.
P.CheckCarried()
local stable = { changes = changes, codex = codexCalls, title = titleCalls, info = infoCalls }

-- Completing/removing an off-route quest fires CARRIED_CHANGED without Codex/title/info reads in CheckCarried.
local held = w.log[40]
w.log[40] = nil
codexCalls, titleCalls, infoCalls = 0, 0, 0
P.CheckCarried()
local removed = { changes = changes, codex = atFire[1].codex, title = atFire[1].title, info = atFire[1].info }
w.log[40] = held
codexCalls, titleCalls, infoCalls = 0, 0, 0
P.CheckCarried()
local restored = { changes = changes, codex = atFire[2].codex, title = atFire[2].title, info = atFire[2].info }
Polestar.Fire = origFire

-- Closing all guides skips CheckCarried without reading the quest log.
while #E.GetTabs() > 0 do E.CloseTab(1) end
local logCalls = 0
local origLog = C.GetLogQuests
C.GetLogQuests = function(...) logCalls = logCalls + 1; return origLog(...) end
P.CheckCarried()
local noGuideLog = logCalls

emit({ stable = stable, removed = removed, restored = restored, noGuideLog = noGuideLog })`,
	}).emitted;
	assert.deepEqual(out.stable, { changes: 0, codex: 0, title: 0, info: 0 });
	assert.deepEqual(out.removed, { changes: 1, codex: 0, title: 0, info: 0 });
	assert.deepEqual(out.restored, { changes: 2, codex: 0, title: 0, info: 0 });
	assert.equal(out.noGuideLog, 0, 'no active guide skips CheckCarried without reading the quest log');
});
