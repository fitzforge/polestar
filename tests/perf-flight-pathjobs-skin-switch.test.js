'use strict';
// Regression tests for:
//   1. Pausing Polestar_Nav/Routing/PathJobs.lua and Nav/Walk.lua walking-path
//      searches while UnitOnTaxi("player") is true, with immediate resume on landing.
//   2. Coalescing skin, layout, and preset switches in Settings so Preview bands,
//      Presets cards, Theme.Refresh, and GuideFrame run once instead of cascading.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon, tocFiles } = require('./helpers/lua');

function navCoreFiles() {
	return tocFiles('Polestar_Nav').filter((f) => /Routing\/(?:Costs|PathGrid|Path|PathJobs)\.lua$/.test(f) || /API\.lua$/.test(f));
}

test('PathJobs pauses queued and newly-enqueued walking jobs while UnitOnTaxi("player") is true and resumes immediately on landing', () => {
	const [out] = runAddon({
		addons: [{ name: 'Polestar_Nav', files: navCoreFiles() }],
		login: false,
		script: `
local Path = Polestar_NavEngine
local onTaxi = false
UnitOnTaxi = function(unit) return unit == "player" and onTaxi or false end

-- Install a deterministic multi-slice coroutine search on PathSearch.start
-- by replacing the job's coroutine body through Path.Find -> PathJobs.
local sliceRuns = 0
local afterCalls = 0
local realAfter = Path.after
Path.after = function(fn)
	afterCalls = afterCalls + 1
	return realAfter(fn)
end

-- Build a tiny synthetic map so Path.Find executes real slices over multiple frames.
-- Use Path.Find's coroutine yield loop via a slow search hook: wrap Path.Find's queue via
-- a stubbed PathGrid.State / PathSearch.start? PathJobs cached Search.start as an upvalue,
-- so find the upvalue to run a controlled 4-slice search that yields 3 times then returns points.
local function findUp(fn, want)
	for i = 1, 20 do
		local k, v = debug.getupvalue(fn, i)
		if not k then break end
		if k == want then return i, v end
	end
end
-- Path.Find calls enqueue, which creates coroutine.create(start).
local enqueueIdx, enqueueFn = findUp(Path.Find, "enqueue")
local startIdx = findUp(enqueueFn, "start")
debug.setupvalue(enqueueFn, startIdx, function(job)
	if job.notify then
		job.notify(job.points, job.cost, job.owner)
		return
	end
	for step = 1, 4 do
		sliceRuns = sliceRuns + 1
		if step < 4 then coroutine.yield("load") end
	end
	return { { x = job.from.x, y = job.from.y }, { x = job.to.x, y = job.to.y } }, 42
end)

-- 1. Start a walking search on foot, let 1 slice run, then board a flight path.
local done1, done2 = nil, nil
Path.Find(1, { x = 0, y = 0 }, { x = 100, y = 0 }, function(pts, cost) done1 = { n = pts and #pts or 0, cost = cost } end)
stub.advance(0.05) -- 1 frame -> 1 slice runs, yields "load", schedules next pump

local slicesBeforeFlight = sliceRuns
assert(slicesBeforeFlight >= 1 and done1 == nil, "search should be mid-flight before boarding taxi")

-- Board taxi: next scheduled pump sees UnitOnTaxi("player") and pauses without rescheduling.
onTaxi = true
stub.advance(0.05) -- consumes the already-armed pump from pre-takeoff, which returns immediately
local afterAtPause = afterCalls
local slicesAtPause = sliceRuns

-- Advance 5 seconds (~100 frames) in mid-air: zero Path.after calls and zero slices!
stub.advance(5.0)
local afterMidFlight = afterCalls - afterAtPause
local slicesMidFlight = sliceRuns - slicesAtPause

-- Enqueue a second walking search while still on the taxi: still zero Path.after calls and zero slices!
Path.Find(1, { x = 50, y = 0 }, { x = 150, y = 0 }, function(pts, cost) done2 = { n = pts and #pts or 0, cost = cost } end)
stub.advance(5.0)
local afterAfterEnqueueMidFlight = afterCalls - afterAtPause
local slicesAfterEnqueueMidFlight = sliceRuns - slicesAtPause
local doneWhileFlying = (done1 ~= nil) or (done2 ~= nil)

-- 2. Land: PLAYER_CONTROL_GAINED fires with UnitOnTaxi("player") == false -> resumes immediately!
onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(1.0)

-- 3. Edge case: PLAYER_CONTROL_GAINED fires a frame before UnitOnTaxi("player") clears.
local done3 = nil
onTaxi = true
Path.Find(1, { x = 10, y = 10 }, { x = 20, y = 20 }, function(pts, cost) done3 = { n = pts and #pts or 0, cost = cost } end)
stub.fire("PLAYER_CONTROL_GAINED") -- still on taxi!
stub.advance(0.05)
local done3Early = done3 ~= nil
onTaxi = false
stub.advance(0.5) -- 0.2s retry timer wakes schedule() and finishes job 3

emit({
	slicesBeforeFlight = slicesBeforeFlight,
	afterMidFlight = afterMidFlight,
	slicesMidFlight = slicesMidFlight,
	afterAfterEnqueueMidFlight = afterAfterEnqueueMidFlight,
	slicesAfterEnqueueMidFlight = slicesAfterEnqueueMidFlight,
	doneWhileFlying = doneWhileFlying,
	done1 = done1,
	done2 = done2,
	done3Early = done3Early,
	done3 = done3,
})`,
	}).emitted;

	assert.ok(out.slicesBeforeFlight >= 1, 'pre-flight search starts slicing normally');
	assert.equal(out.afterMidFlight, 0, 'zero Path.after calls while riding a flight path');
	assert.equal(out.slicesMidFlight, 0, 'zero coroutine slices while riding a flight path');
	assert.equal(out.afterAfterEnqueueMidFlight, 0, 'enqueuing a job mid-flight arms zero Path.after calls');
	assert.equal(out.slicesAfterEnqueueMidFlight, 0, 'enqueuing a job mid-flight runs zero slices');
	assert.equal(out.doneWhileFlying, false, 'walking jobs stay paused until landing');
	assert.deepEqual(out.done1, { n: 2, cost: 42 }, 'pre-takeoff paused job resumes and completes on landing');
	assert.deepEqual(out.done2, { n: 2, cost: 42 }, 'mid-flight queued job resumes and completes on landing');
	assert.equal(out.done3Early, false, 'delayed UnitOnTaxi clear stays paused until UnitOnTaxi is false');
	assert.deepEqual(out.done3, { n: 2, cost: 42 }, 'job resumes cleanly once UnitOnTaxi clears after PLAYER_CONTROL_GAINED');
});

test('Nav/Walk skips kicking off mid-air walking searches on a taxi, keeps flight leg intact, and resumes on landing', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, Nav, Walk = Polestar, Polestar.Nav, Polestar.Nav.walk
local w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 2000, right = -4000, top = -500, bottom = -4500 })
w.moveTo(1412, 45, 50)

local findCalls, manyCalls, coarseCalls, cancelCalls, wakeCalls = 0, 0, 0, 0, 0
local lastJob
Nav.Path = {
	Available = function() return true end,
	Resident = function() return true end,
	Find = function(map, from, to, cb)
		findCalls = findCalls + 1
		lastJob = { kind = "find", cb = cb }
		return lastJob
	end,
	FindCoarse = function()
		coarseCalls = coarseCalls + 1
		return { kind = "coarse" }
	end,
	FindMany = function()
		manyCalls = manyCalls + 1
		return { kind = "many" }
	end,
	Cancel = function(j)
		cancelCalls = cancelCalls + 1
		j.cancelled = true
	end,
	Wake = function()
		wakeCalls = wakeCalls + 1
	end,
}

local onTaxi = false
UnitOnTaxi = function(unit) return unit == "player" and onTaxi or false end

-- Start a walk search on foot so a live token exists, then take off on a taxi.
local pc, px, py = P.Compat.GetPlayerWorldPosition()
Walk.Aim(pc, px, py, pc, px + 500, py, false)
local findsOnFoot = findCalls

-- Board taxi: Walk:Refresh drops the pre-takeoff walking search, and further Aim/Measure/Probe/Refresh calls do zero Path calls!
onTaxi = true
Walk:Refresh()
local cancelledOnTakeoff = cancelCalls
findCalls, manyCalls, coarseCalls = 0, 0, 0

Nav.SetTarget(1412, 80, 80, "Desolace")
local sampleOnTaxi = Nav.Sample()
Walk.Aim(pc, px + 200, py + 100, pc, px + 1000, py + 500, false)
Walk.Measure(pc, px + 1000, py + 500, false, {
	{ wx = px + 200, wy = py + 100, start = true },
	{ wx = px + 900, wy = py + 450 },
})
local probeOnTaxi = Walk.Probe(pc, px + 200, py + 100, px + 1000, py + 500, nil, function() end)
Walk:Refresh()

local midAirFinds, midAirMany, midAirCoarse = findCalls, manyCalls, coarseCalls

-- Land: PLAYER_CONTROL_GAINED + Walk:Refresh wakes PathJobs and resumes walking search from landing position!
onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
Walk:Refresh()
Walk.Aim(pc, px + 900, py + 450, pc, px + 1000, py + 500, false)

emit({
	findsOnFoot = findsOnFoot,
	cancelledOnTakeoff = cancelledOnTakeoff,
	sampleOnTaxi = sampleOnTaxi,
	probeOnTaxiNil = probeOnTaxi == nil,
	midAirFinds = midAirFinds,
	midAirMany = midAirMany,
	midAirCoarse = midAirCoarse,
	findsAfterLanding = findCalls,
	wakeCallsAfterLanding = wakeCalls,
})`,
	}).emitted;

	assert.equal(out.findsOnFoot, 1, 'on-foot Walk.Aim kicks off a search');
	assert.ok(out.cancelledOnTakeoff >= 1, 'boarding a taxi cancels pre-takeoff walking search');
	assert.equal(out.sampleOnTaxi, 'taxi', 'Nav.Sample still reports taxi state during flight');
	assert.equal(out.probeOnTaxiNil, true, 'Walk.Probe returns nil while on a taxi');
	assert.equal(out.midAirFinds, 0, 'zero Path.Find calls while on a taxi');
	assert.equal(out.midAirMany, 0, 'zero Path.FindMany calls while on a taxi');
	assert.equal(out.midAirCoarse, 0, 'zero Path.FindCoarse calls while on a taxi');
	assert.ok(out.wakeCallsAfterLanding >= 1, 'landing wakes PathJobs');
	assert.ok(out.findsAfterLanding >= 1, 'walking search resumes immediately after landing');
});

test('Settings skin, layout, and preset switches coalesce Preview layouts, Presets card redraws, and Theme.Refresh', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Options', 'Polestar_Skins'],
		login: true,
		script: `
local P, T, UI, O = Polestar, Polestar.Theme, Polestar.UI, Polestar.UI.Options
P.Set("ui.shown", true)
UI.ShowOptions("guideWindow")
stub.advance(0.2)

local function findUp(f, want)
	for i = 1, 20 do
		local k, v = debug.getupvalue(f, i)
		if not k then break end
		if k == want then return v end
	end
end

local function measure(fn)
	local counts = { refreshes = 0, bandLayouts = 0, presetValues = 0, gfRenders = 0, unrelated = 0 }
	local origRefresh = T.Refresh
	local origPresetValues = O.PresetValues
	local origRender = UI.GuideFrame.Render
	local origFire = P.Fire
	T.Refresh = function(...) counts.refreshes = counts.refreshes + 1; return origRefresh(...) end
	O.PresetValues = function(...) counts.presetValues = counts.presetValues + 1; return origPresetValues(...) end
	UI.GuideFrame.Render = function(...) counts.gfRenders = counts.gfRenders + 1; return origRender(...) end
	P.Fire = function(ev, ...)
		if ev == "ALTS_UPDATED" or ev == "GEAR_UPDATED" or ev == "MATERIALS_CHANGED" then
			counts.unrelated = counts.unrelated + 1
		end
		return origFire(ev, ...)
	end
	local bands = findUp(UI.Preview.IsBand, "bands")
	local origBL = {}
	for b in pairs(bands or {}) do
		origBL[b] = b.Layout
		b.Layout = function(...) counts.bandLayouts = counts.bandLayouts + 1; return origBL[b](...) end
	end
	fn()
	for b, f in pairs(origBL) do b.Layout = f end
	P.Fire = origFire
	UI.GuideFrame.Render = origRender
	O.PresetValues = origPresetValues
	T.Refresh = origRefresh
	return counts
end

local presetsCtrl, cardCount = nil, 0
for _, s in ipairs(O.view.psTab.sections) do
	for _, ctrl in ipairs(s.controls) do
		if ctrl.presets then
			local list = ctrl.choices() or {}
			cardCount = cardCount + #list
			for _, choice in ipairs(list) do
				if choice.value == "compact" then presetsCtrl = ctrl end
			end
		end
	end
end

local atlasOn = measure(function() T.SetLayout("atlas") end)
local atlasOff = measure(function() T.SetLayout(nil) end)
local lazySkin = measure(function() P.Set("ui.skin", "atlas") end)
local builtinSkin = measure(function() P.Set("ui.skin", "classic") end)
local sameFontSkin = measure(function() P.Set("ui.skin", "forever") end)
local compactPreset = measure(function() presetsCtrl.set("compact") end)

O.Select("mappins")
PolestarDB.optionsPreviewHidden = false
O.Grouped.Relayout()
stub.advance(0.2)
local previewAtlasOn = measure(function() T.SetLayout("atlas") end)
local previewAtlasOff = measure(function() T.SetLayout(nil) end)
local previewSkin = measure(function() P.Set("ui.skin", "hearth") end)

O.Select("theme")
stub.advance(0.2)
local themeAtlasOn = measure(function() T.SetLayout("atlas") end)
local themeSkin = measure(function() P.Set("ui.skin", "forever") end)

emit({
	cardCount = cardCount,
	atlasOn = atlasOn,
	atlasOff = atlasOff,
	lazySkin = lazySkin,
	builtinSkin = builtinSkin,
	sameFontSkin = sameFontSkin,
	compactPreset = compactPreset,
	previewAtlasOn = previewAtlasOn,
	previewAtlasOff = previewAtlasOff,
	previewSkin = previewSkin,
	themeAtlasOn = themeAtlasOn,
	themeSkin = themeSkin,
	finalLayout = T.LayoutId(),
	finalSkin = T.SkinId(),
})`,
	}).emitted;

	assert.ok(out.cardCount >= 4, `guideWindow page has preset cards (${out.cardCount})`);
	// SetLayout("atlas") and SetLayout(nil) on GuideWindow page: 1 refresh, 1 redraw per card.
	assert.equal(out.atlasOn.refreshes, 1, 'SetLayout("atlas") runs Theme.Refresh once');
	assert.equal(out.atlasOn.presetValues, out.cardCount, `SetLayout("atlas") redraws each preset card once (was 68, got ${out.atlasOn.presetValues})`);
	assert.equal(out.atlasOff.refreshes, 1, 'SetLayout(nil) runs Theme.Refresh once');
	assert.equal(out.atlasOff.presetValues, out.cardCount, `SetLayout(nil) redraws each preset card once (was 68, got ${out.atlasOff.presetValues})`);
	// First-time lazy skin load ("atlas"): 1 refresh, 1 redraw per card.
	assert.equal(out.lazySkin.refreshes, 1, 'first-time lazy skin switch runs Theme.Refresh once (was 2)');
	assert.equal(out.lazySkin.presetValues, out.cardCount, 'first-time lazy skin switch redraws each preset card once (was 12)');
	// Built-in skin switch ("classic") + same-font skin switch ("forever"):
	assert.equal(out.builtinSkin.refreshes, 1, 'built-in skin switch runs Theme.Refresh once');
	assert.equal(out.builtinSkin.presetValues, out.cardCount, 'built-in skin switch redraws each preset card once (was 8)');
	assert.equal(out.sameFontSkin.refreshes, 1, 'same-font skin switch runs Theme.Refresh once');
	assert.equal(out.sameFontSkin.presetValues, out.cardCount, 'same-font skin switch redraws each preset card once (was 8)');
	// Preset click ("compact"): 1 redraw per card, zero unrelated subsystem wakes.
	assert.equal(out.compactPreset.presetValues, out.cardCount, 'preset switch redraws each preset card once (was 8)');
	assert.equal(out.compactPreset.unrelated, 0, 'preset switch does not wake Alts/Gear/Materials');
	assert.ok(out.compactPreset.gfRenders <= 2, `preset switch coalesces GuideFrame renders (was 5, got ${out.compactPreset.gfRenders})`);
	// Page with live Preview band (Map pins): SetLayout and ui.skin each lay out Preview band once and run Theme.Refresh once.
	assert.equal(out.previewAtlasOn.refreshes, 1, 'Map pins SetLayout("atlas") runs Theme.Refresh once');
	assert.equal(out.previewAtlasOn.bandLayouts, 1, `Map pins SetLayout("atlas") lays out Preview band once (was 18, got ${out.previewAtlasOn.bandLayouts})`);
	assert.equal(out.previewAtlasOff.refreshes, 1, 'Map pins SetLayout(nil) runs Theme.Refresh once');
	assert.equal(out.previewAtlasOff.bandLayouts, 1, `Map pins SetLayout(nil) lays out Preview band once (was 17, got ${out.previewAtlasOff.bandLayouts})`);
	assert.equal(out.previewSkin.refreshes, 1, 'Map pins skin switch runs Theme.Refresh once');
	assert.equal(out.previewSkin.bandLayouts, 1, `Map pins skin switch lays out Preview band once (got ${out.previewSkin.bandLayouts})`);
	// Theme page: SetLayout("atlas") and ui.skin -> "forever" each run 1 Theme.Refresh.
	assert.equal(out.themeAtlasOn.refreshes, 1);
	assert.equal(out.themeSkin.refreshes, 1);
	assert.equal(out.finalLayout, 'atlas');
	assert.equal(out.finalSkin, 'forever');
});
