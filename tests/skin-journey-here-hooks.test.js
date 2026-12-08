'use strict';
// Two parts of the guide window write or lay themselves out between two
// layouts of the window, where no guideLayout follows: the Journey (a route
// of the same shape as the last) and While you're here (a distance changed).
// A layout or a skin hears of both (hooks guideJourney and guideHere), and
// the Journey's frame is among the window's parts, its pieces by name on it.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A guide on screen and a layout that only counts what it is handed.
const SETUP = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({
	id = "test/probe", pack = "test", title = "Probe", minLevel = 1, maxLevel = 20,
	steps = {
		{ goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } },
		{ goals = { { t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } },
	},
})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local T, GF = Polestar.Theme, Polestar.UI.GuideFrame
local calls, seen = { layout = 0, journey = 0, here = 0 }, {}
assert(T.RegisterLayout("probe", { api = 2, name = "Probe", addon = "Polestar_Test", hooks = {
	guideLayout = function(parts) calls.layout = calls.layout + 1; seen.part = parts.journey end,
	guideJourney = function(journey)
		calls.journey = calls.journey + 1
		seen.journey = journey
		seen.text = journey.Rows[1].Text:GetText()
	end,
	guideHere = function(here, width) calls.here = calls.here + 1; seen.here, seen.width = here, width end,
} }))
Polestar.Set("ui.shown", true)
assert(T.SetLayout("probe"))
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(1)
`;

test('the Journey is among the parts, and a layout hears when its rows are written without a layout of the window', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local function legs(first)
	return {
		{ kind = "walk", label = first, seconds = 30, rest = 60, yards = 200,
			from = { c = 0, wx = 0, wy = 0 }, to = { c = 0, wx = 200, wy = 0 } },
		{ kind = "boat", label = "Take the boat", rideLabel = "Riding", seconds = 60, wait = 30, ride = 30, rest = 0, yards = 1000,
			transport = { id = "b1" }, side = "a", from = { c = 0, wx = 200, wy = 0 }, to = { c = 1, wx = -200, wy = 0 } },
	}
end
local route = legs("Walk to the pier")
Polestar.Nav.GetRoute = function() return route, 1 end
Polestar.Nav.travel = { Active = function() return true end, Progress = function() return 25, 180 end }
Polestar.Fire("ROUTE_CHANGED", route)
GF.Render()
stub.advance(0.2)
local JP = Polestar.UI.JourneyPanel
local out = {
	capability = T.HasCapability("guideParts.journey") and T.HasCapability("surfaces.guideJourney")
		and T.HasCapability("surfaces.guideHere"),
	part = T.GuideParts().journey == JP.frame and seen.part == JP.frame,
	handed = seen.journey == JP.frame,
	pieces = JP.frame.Head == JP.head and JP.frame.Dest == JP.dest and JP.frame.More == JP.more and JP.frame.Rows == JP.rows,
	along = T.GuideParts().along.Rows == GF.alongRows,
	row = JP.rows[1].Text ~= nil and JP.rows[1].Time ~= nil and JP.rows[1].Icon ~= nil and JP.rows[1].Num ~= nil,
	first = seen.text,
}
-- A new route of the same shape (a replan on a walk): the rows are written anew, the window is not laid out.
local layouts, journeys = calls.layout, calls.journey
route = legs("Walk to the dock")
Polestar.Fire("ROUTE_CHANGED", route)
stub.advance(0.2)
out.layouts, out.journeys, out.second = calls.layout - layouts, calls.journey - journeys, seen.text
-- The once-a-second countdown writes the times alone: no word to the layout.
journeys = calls.journey
JP.Refresh()
stub.advance(3)
out.ticks = calls.journey - journeys
emit(out)`,
	}).emitted;
	assert.equal(out.capability, true, 'the capabilities say so');
	assert.equal(out.part, true, "Theme.GuideParts().journey is the panel's frame, in guideLayout's parts too");
	assert.equal(out.handed, true, 'guideJourney is handed that frame');
	assert.equal(out.pieces, true, 'its header, destination, "more" line and rows are on it by name');
	assert.equal(out.along, true, "Along the way's rows are on its part, as While you're here's are");
	assert.equal(out.row, true, "a row's pieces by name");
	assert.equal(out.first, 'Walk to the pier');
	assert.equal(out.layouts, 0, 'a route of the same shape lays the window out no second time');
	assert.ok(out.journeys >= 1, 'and the layout still hears of it');
	assert.equal(out.second, 'Walk to the dock', 'after the rows were written');
	assert.equal(out.ticks, 0, 'the countdown alone calls no hook');
});

test("a layout hears when While you're here lays itself out alone", () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local E = Polestar.Engine
E.GetWhileHereList = function()
	return { { step = 2, index = 1, t = "loot", here = "work", text = "Collect Stolen Blasting Powder", status = "active",
		progress = { cur = 3, max = 16 }, map = 1429, x = 0.5, y = 0.5, yards = 40 } }
end
Polestar.Fire("WHILE_HERE_CHANGED")
stub.advance(1)
GF.Layout(); stub.advance(1)
local here = T.GuideParts().here
local out = { shown = here:IsShown(), inLayout = calls.here > 0 }
-- Only the distance changes: the panel lays itself out, its height holds, the window is not laid out.
local layouts, heres = calls.layout, calls.here
Polestar.Fire("WHILE_HERE_MOVED", 35, 1)
stub.advance(0.2)
out.layouts, out.heres = calls.layout - layouts, calls.here - heres
out.handed, out.width = seen.here == here, seen.width == T.GuideParts().window:GetWidth()
emit(out)`,
	}).emitted;
	assert.equal(out.shown, true, "While you're here shows");
	assert.equal(out.inLayout, true, "guideHere runs when the window's layout lays the panel out");
	assert.equal(out.layouts, 0, 'a changed distance lays the window out no second time');
	assert.ok(out.heres >= 1, 'and the layout still hears of it');
	assert.equal(out.handed, true, 'handed the panel');
	assert.equal(out.width, true, "and the window's width");
});
