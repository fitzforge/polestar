'use strict';
// A While you're here line's click points the arrow at it over a point picked by hand (a map pin, a service, Lookup),
// as a step goal's row does (GuideFrame.AimGoal): the guide window's row, the toast and the minimap mark. The Engine's
// waypoint moved under the hand-set point, and the arrow stayed on that point.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Map 1429 is 3000 yd wide: 1 of x is 30 yd. The live step hands in an unfinished quest far off at 10, 90; Marshal
// Dughan, 60 yd from the player, takes the finished quest a later step hands in.
const SCRIPT = `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 50)
w.onQuest(100, {}, "The Fargodeep Mine")
w.onQuest(101, { { text = "Kobold Vermin slain: 0/10", type = "monster", required = 10, fulfilled = 0 } }, "Kobold Camp Cleanup")
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/here", pack = "test", title = "Elwynn Forest 1-10", minLevel = 1, maxLevel = 10,
	steps = {
		{ goals = { { t = "turnin", quest = 101, title = "Kobold Camp Cleanup", npc = 241, npcName = "Deputy Willem", map = 1429, x = 10, y = 90 } } },
		{ goals = { { t = "turnin", quest = 100, title = "The Fargodeep Mine", npc = 240, npcName = "Marshal Dughan", map = 1429, x = 50, y = 50 } } },
	} })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local E, GF, Nav = Polestar.Engine, Polestar.UI.GuideFrame, Polestar.Nav
E.OpenTab("test/here", true)
for _ = 1, 4 do stub.advance(0.6) end
GF.Layout(); if GF.Render then GF.Render() end; GF.Layout(); stub.advance(1)
local function target()
	local t = Nav.GetTarget()
	return { label = t and t.label, hand = Nav.IsOverride() }
end
local function handSet() Nav.SetTarget(1429, 0.1, 0.1, "My point"); stub.advance(0.5) end
local lines = {}
for _, v in ipairs(E.GetWhileHereList()) do lines[#lines + 1] = v.hereText end
`;

const run = (script) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `${SCRIPT}\n${script}` }).emitted[0];

test("a While you're here row's click points the arrow there over a point picked by hand", () => {
	const out = run(`
handSet()
local before = target()
stub.mouseClick(GF.here.Rows[1], nil, "LeftButton")
stub.advance(0.5)
emit({ lines = lines, before = before, after = target() })`);
	assert.equal(out.lines.length, 1, `one line: ${JSON.stringify(out.lines)}`);
	assert.match(out.lines[0], /Marshal Dughan/);
	assert.deepEqual(out.before, { label: 'My point', hand: true });
	assert.equal(out.after.hand, false, 'the hand-set point gave way');
	assert.match(out.after.label, /The Fargodeep Mine/, 'the arrow on the hand-in');
});

test("the While you're here toast's click does the same", () => {
	const out = run(`
local toast = Polestar.UI.WhileHereToast
toast.Show(E.GetWhileHereList()[1])
handSet()
stub.RunScript(toast.frame, "OnClick", "LeftButton")
stub.advance(0.5)
emit({ after = target() })`);
	assert.equal(out.after.hand, false, 'the hand-set point gave way');
	assert.match(out.after.label, /The Fargodeep Mine/);
});
