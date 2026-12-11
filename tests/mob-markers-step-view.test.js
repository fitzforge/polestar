'use strict';
// The spawn markers (addon/Polestar/Maps/MobMarkers.lua) mark the current guide step's quests and rebuild after each
// step update and quest-log change. They read the step from the view the guide window builds for the same step
// message, not from one of their own built 0.2 s later in the rebuild: in the Barrens playthrough building that view
// was two thirds of the rebuild's time (#4082). A step update with the markers on builds no more step views than
// with them off (rust/crates/forge-addontest/tests/addontest/mob-markers.rs: what they mark).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const GUIDE = `Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/wolves", pack = "test", title = "Wolves", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Wolves and bears", goals = {
		{ t = "kill", target = "Wolf", npc = 1, quest = 100, oi = 1, count = 8 },
		{ t = "kill", target = "Bear", npc = 2, quest = 200, oi = 1, count = 5 },
		{ t = "collect", item = 900, itemName = "Bear Pelt", count = 5 },
	} },
	{ title = "Hand in", goals = { { t = "turnin", quest = 100, title = "Wolves" }, { t = "turnin", quest = 200, title = "Bears" } } },
} })`;

// One step update (an objective counts): the step views built for the current step from it until the rebuild that
// follows has run, and what the markers then mark.
const run = (markers) => runAddon({
	stubs: ['stub_world.lua'],
	addons: ['Polestar'],
	script: `
local w = stub.world
w.accept(100, { { text = "Wolf slain", required = 8 } })
w.accept(200, { { text = "Bear slain", required = 5 } })
w.accept(300, { { text = "Spider slain", required = 2 } })
${GUIDE}
Polestar.Set("mobMarkers.enabled", ${markers})
stub.login()
Polestar.Set("ui.shown", true)
local E, C = Polestar.Engine, Polestar.Codex
-- The Codex "loaded" with nothing in it: the markers rebuild, mark no spawn.
C.IsLoaded = function() return true end
C.Quest = function() return nil end
E.SetGuide("test/wolves")
stub.advance(2)
local builds = 0
local view = E.GetStepView
E.GetStepView = function(i, shared, ...)
	if not shared and i == E.GetStepIndex() then builds = builds + 1 end
	return view(i, shared, ...)
end
w.progress(100, 1, 3)
stub.advance(1)
local M = Polestar.MobMarkers
emit({ builds = builds, step = E.GetStepIndex(), marked = M and M.State().quests or 0 })`,
}).emitted[0];

test('a step update builds no step view for the spawn markers: they read the guide window\'s (#4082)', () => {
	const off = run(false);
	const on = run(true);
	assert.equal(on.step, 1);
	assert.ok(off.builds >= 1, `the step's view is built for the update: ${off.builds}`);
	assert.equal(on.builds, off.builds, `views built with the markers on: ${on.builds}, off: ${off.builds}`);
});
