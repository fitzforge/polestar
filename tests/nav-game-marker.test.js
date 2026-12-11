'use strict';
// "Show the way with the game's marker" (nav.gameMarker, Nav/Bridges.lua): the
// game's own waypoint set where the arrow leads and tracked, the marker the
// game draws in the world for it made visible (Forever gives it the "invalid"
// state, which Blizzard's SuperTrackedFrame draws clear), and the arrow
// stepping aside while the marker shows the way; the arrow back where the game
// takes no pin, and everything put back when the option goes off. Runs the real
// Core/Init.lua + Nav/Nav.xml against tests/lua/stub_nav.lua.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const BEFORE = `
Enum = Enum or {}
Enum.NavigationState = { Invalid = 0, Occluded = 1, InRange = 2, Disabled = 3 }
markerAlpha = { [0] = 0, [1] = 0.6, [2] = 1, [3] = 0 }
SuperTrackedFrame = { SetTargetAlphaForState = function(_, state, alpha) markerAlpha[state] = alpha end }
`;

const run = (script) => runAddon({
	stubs: ['stub_nav.lua'],
	before: BEFORE,
	addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
	login: true,
	script: `
local N = Polestar.Nav
local A = N.arrow
local nav = stub.nav
local function wp(wx, wy, label, extra)
	local m, x, y = nav.mapPoint(wx, wy)
	local t = { map = m, x = x, y = y, label = label, stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 }
	for k, v in pairs(extra or {}) do t[k] = v end
	return t
end
Polestar.Set("nav.navRouting", false)
${script}`,
}).emitted[0];

test("the game's marker: its pin set and tracked where the arrow leads, the marker made visible, the arrow aside", () => {
	const out = run(`
local out = {}
nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", { kind = "kill", quest = 376 }))
N.Refresh()
out.off = { pins = #nav.userWaypoints, shows = N.GameMarkerShows(), arrow = A.frame:IsShown(), alpha = markerAlpha[0] }
Polestar.Set("nav.gameMarker", true)
N.Refresh()
local pins = {}
for i, p in ipairs(nav.userWaypoints) do pins[i] = p end
out.on = { pins = pins, shows = N.GameMarkerShows(), arrow = A.frame:IsShown(), alpha = markerAlpha[0],
	others = { markerAlpha[1], markerAlpha[2], markerAlpha[3] } }
-- A map the game takes no pin on: no marker for this target, the arrow back.
local can = C_Map.CanSetUserWaypointOnMap
C_Map.CanSetUserWaypointOnMap = function() return false end
nav.setWaypoint(wp(100, 0, "Talk to Executor Arren"))
N.Refresh()
out.noPin = { shows = N.GameMarkerShows(), arrow = A.frame:IsShown() }
C_Map.CanSetUserWaypointOnMap = can
nav.setWaypoint(wp(0, 100, "Walk to Brill"))
N.Refresh()
out.again = { shows = N.GameMarkerShows(), arrow = A.frame:IsShown() }
-- Off: the marker clear again as Blizzard has it, the arrow back, our pin cleared.
Polestar.Set("nav.gameMarker", false)
N.Refresh()
out.back = { shows = N.GameMarkerShows(), arrow = A.frame:IsShown(), alpha = markerAlpha[0],
	last = nav.userWaypoints[#nav.userWaypoints] }
emit(out)`);
	assert.deepEqual(out.off, { pins: 0, shows: false, arrow: true, alpha: 0 }, 'off: nothing of it');
	assert.deepEqual(out.on.pins, [['set', 9000, 0.45, 0.5], ['track', true]], 'the pin set where the arrow leads, tracked');
	assert.equal(out.on.shows, true);
	assert.equal(out.on.arrow, false, 'the arrow steps aside');
	assert.equal(out.on.alpha, 1, 'the "invalid" state drawn in full');
	assert.deepEqual(out.on.others, [0.6, 1, 0], "the marker's other states left as Blizzard has them");
	assert.deepEqual(out.noPin, { shows: false, arrow: true }, 'no pin: the arrow is back');
	assert.deepEqual(out.again, { shows: true, arrow: false });
	assert.equal(out.back.shows, false);
	assert.equal(out.back.arrow, true);
	assert.equal(out.back.alpha, 0, 'the marker clear again for that state');
	assert.deepEqual(out.back.last, ['clear'], 'our pin cleared');
});

test("the game's marker with the plain Blizzard waypoint off and on: the waypoint alone hides no arrow", () => {
	const out = run(`
Polestar.Set("nav.blizzardWaypoint", true)
nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", { kind = "kill", quest = 376 }))
N.Refresh()
emit({ shows = N.GameMarkerShows(), arrow = A.frame:IsShown(), alpha = markerAlpha[0], pins = #nav.userWaypoints })`);
	assert.deepEqual(out, { shows: false, arrow: true, alpha: 0, pins: 2 });
});

// A game with one user waypoint and one super-tracked thing, as the client has (as tests/nav-world-trail-pin.test.js).
const GAME = BEFORE + `
game = { pin = nil, quest = 0, tracking = false, log = { [376] = true } }
function C_Map.SetUserWaypoint(p) local x, y = p.position:GetXY(); game.pin = { uiMapID = p.uiMapID, position = CreateVector2D(x, y) } end
function C_Map.ClearUserWaypoint() game.pin = nil; game.tracking = false end
function C_Map.GetUserWaypoint() return game.pin end
function C_SuperTrack.SetSuperTrackedUserWaypoint(on) game.tracking = on and true or false; if on then game.quest = 0 end end
function C_SuperTrack.IsSuperTrackingUserWaypoint() return game.tracking end
function C_SuperTrack.GetSuperTrackedQuestID() return game.quest end
function C_SuperTrack.SetSuperTrackedQuestID(q) game.quest = q; if q ~= 0 then game.tracking = false end end
C_QuestLog = C_QuestLog or {}
function C_QuestLog.IsOnQuest(q) return game.log[q] == true end`;

const play = (script, saved) => runAddon({
	stubs: ['stub_nav.lua'],
	before: GAME,
	addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
	saved: saved && { Polestar: saved },
	login: true,
	script: `
local N, A, nav = Polestar.Nav, Polestar.Nav.arrow, stub.nav
if Polestar.Compat then Polestar.Compat.IsOnQuest = nil end
Polestar.Set("nav.navRouting", false)
local function target(x, label) local m, mx, my = nav.mapPoint(x, -100); N.SetTarget(m, mx, my, label or "Target"); N.Refresh() end
local function pinAt() return game.pin and game.pin.position.x or false end
${script}`,
}).emitted[0];

test("a pin the player set is never replaced for the marker: the marker steps aside and the arrow stays", () => {
	const out = play(`
nav.place(0, 0)
local theirs = { uiMapID = 9000, position = CreateVector2D(0.2, 0.3) }
game.pin, game.tracking = theirs, true
Polestar.Set("nav.gameMarker", true)
target(100)
emit({ kept = game.pin == theirs and game.tracking, shows = N.GameMarkerShows(), arrow = A.frame:IsShown() })`);
	assert.deepEqual(out, { kept: true, shows: false, arrow: true });
});

test("the marker's pin takes the quest's tracking and gives it back when the option goes off", () => {
	const out = play(`
nav.place(0, 0); game.quest = 376
Polestar.Set("nav.gameMarker", true)
target(100)
local on = { pin = pinAt() ~= false, tracking = game.tracking, quest = game.quest, shows = N.GameMarkerShows() }
Polestar.Set("nav.gameMarker", false)
emit({ on = on, off = { pin = pinAt(), tracking = game.tracking, quest = game.quest, arrow = A.frame:IsShown() } })`);
	assert.deepEqual(out.on, { pin: true, tracking: true, quest: 0, shows: true });
	assert.deepEqual(out.off, { pin: false, tracking: false, quest: 376, arrow: true });
});

test("something else tracked over the marker (a quest the player picked) brings the arrow back at once", () => {
	const out = play(`
nav.place(0, 0)
Polestar.Set("nav.gameMarker", true)
target(100)
local before = { shows = N.GameMarkerShows(), arrow = A.frame:IsShown() }
C_SuperTrack.SetSuperTrackedQuestID(376)
stub.fire("SUPER_TRACKING_CHANGED")
local picked = { shows = N.GameMarkerShows(), arrow = A.frame:IsShown(), quest = game.quest }
target(150, "Next")
emit({ before = before, picked = picked, next = { shows = N.GameMarkerShows(), arrow = A.frame:IsShown() } })`);
	assert.deepEqual(out.before, { shows: true, arrow: false });
	assert.deepEqual(out.picked, { shows: false, arrow: true, quest: 376 }, 'the arrow back, the quest left tracked');
	assert.deepEqual(out.next, { shows: true, arrow: false }, 'the next target: the marker again');
});

test("a logout or reload takes the marker's pin away; one left all the same is taken away at the next login", () => {
	const out = play(`
nav.place(0, 0)
Polestar.Set("nav.gameMarker", true)
target(100)
local had = pinAt() ~= false
stub.fire("PLAYER_LOGOUT")
emit({ had = had, pin = pinAt(), tracking = game.tracking })`);
	assert.deepEqual(out, { had: true, pin: false, tracking: false });
	const left = runAddon({
		stubs: ['stub_nav.lua'],
		before: GAME + '\ngame.pin, game.tracking = { uiMapID = 9000, position = CreateVector2D(0.45, 0.5) }, true',
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		saved: { Polestar: 'PolestarDB = { schema = 1, settings = { nav = { gameMarker = true } } }\n'
			+ 'PolestarCharDB = { trailPin = { 9000, 0.45, 0.5 } }' },
		login: true,
		script: `
local N, nav = Polestar.Nav, stub.nav
Polestar.Set("nav.navRouting", false)
local gone = game.pin == nil
nav.place(0, 0)
local m, mx, my = nav.mapPoint(100, -100); N.SetTarget(m, mx, my, "Target"); N.Refresh()
emit({ gone = gone, ours = N.bridges.OwnsPin(), shows = N.GameMarkerShows() })`,
	}).emitted[0];
	assert.deepEqual(left, { gone: true, ours: true, shows: true }, 'the old pin gone, the marker set anew');
});

test("the marker with the ground trail on: one pin of Polestar's, tracked, and the arrow aside", () => {
	const out = play(`
nav.place(0, 0)
Polestar.Set("nav.worldTrail", true)
Polestar.Set("nav.gameMarker", true)
target(100)
local both = { ours = N.bridges.OwnsPin(), tracking = game.tracking, shows = N.GameMarkerShows() }
Polestar.Set("nav.gameMarker", false)
emit({ both = both, trail = { ours = N.bridges.OwnsPin(), shows = N.GameMarkerShows(), arrow = A.frame:IsShown() } })`);
	assert.deepEqual(out.both, { ours: true, tracking: true, shows: true });
	assert.deepEqual(out.trail.ours, true, "the trail keeps its pin");
	assert.equal(out.trail.shows, false);
});

test("Bridges:Refresh() sets the marker after a foreign pin is cleared with blizzardWaypoint and worldTrail off", () => {
	const out = play(`
nav.place(0, 0)
local theirs = { uiMapID = 9000, position = CreateVector2D(0.2, 0.3) }
game.pin, game.tracking = theirs, true
Polestar.Set("nav.blizzardWaypoint", false)
Polestar.Set("nav.worldTrail", false)
Polestar.Set("nav.gameMarker", true)
target(100)
local blocked = { ours = N.bridges.OwnsPin(), shows = N.GameMarkerShows(), arrow = A.frame:IsShown() }
C_Map.ClearUserWaypoint()
N.bridges:Refresh()
emit({
	blocked = blocked,
	after = { ours = N.bridges.OwnsPin(), tracking = game.tracking, shows = N.GameMarkerShows(), arrow = A.frame:IsShown() },
})`);
	assert.deepEqual(out.blocked, { ours: false, shows: false, arrow: true });
	assert.deepEqual(out.after, { ours: true, tracking: true, shows: true, arrow: false });
});
