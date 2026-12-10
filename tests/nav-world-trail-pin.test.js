'use strict';
// The ground trail's pin (#705; Nav/Bridges.lua): with the trail on, Polestar sets the game's waypoint to read
// the camera's tilt from its marker. That pin is never put over one the player or another addon set (it steps
// aside), the quest the game tracked before it is tracked again when it goes, and a logout or reload never
// leaves the game tracking it, nor a stale pin behind: one left all the same is taken away at the next login.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A game with one user waypoint and one super-tracked thing, as the client has (stub_nav.lua only logs).
const GAME = `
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

function run(script, saved, pre = '') {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		saved: saved && { Polestar: saved },
		before: GAME + pre,
		login: true,
		script: `
local N, nav = Polestar.Nav, stub.nav
if Polestar.Compat then Polestar.Compat.IsOnQuest = nil end
local function target(x, label) local m, mx, my = nav.mapPoint(x, -100); N.SetTarget(m, mx, my, label or "Target") end
local function pinAt() return game.pin and game.pin.position.x or false end
${script}`,
	}).emitted;
}

test('the trail\'s pin takes the quest\'s tracking while it is on and gives it back when the trail goes off', () => {
	const [out] = run(`
nav.place(0, 0); game.quest = 376
Polestar.Set("nav.worldTrail", true)
target(100)
local on = { pin = pinAt() ~= false, tracking = game.tracking, quest = game.quest }
Polestar.Set("nav.worldTrail", false)
emit({ on = on, off = { pin = pinAt(), tracking = game.tracking, quest = game.quest } })`);
	assert.deepEqual(out, { on: { pin: true, tracking: true, quest: 0 }, off: { pin: false, tracking: false, quest: 376 } });
});

test('a pin the player or another addon set is never replaced for the trail, and stays when the trail goes off', () => {
	const [out] = run(`
nav.place(0, 0)
local theirs = { uiMapID = 9000, position = CreateVector2D(0.2, 0.3) }
game.pin, game.tracking = theirs, true
Polestar.Set("nav.worldTrail", true)
target(100); target(150, "Next")
local kept = game.pin == theirs and game.tracking
local owns = N.bridges.OwnsPin()
Polestar.Set("nav.worldTrail", false)
emit({ kept = kept, owns = owns, after = game.pin == theirs })`);
	assert.deepEqual(out, { kept: true, owns: false, after: true });
});

test('another addon\'s pin put over the trail\'s is left alone: the trail steps aside', () => {
	const [out] = run(`
nav.place(0, 0)
Polestar.Set("nav.worldTrail", true)
target(100)
local theirs = { uiMapID = 9000, position = CreateVector2D(0.2, 0.3) }
game.pin = theirs
target(150, "Next")
emit({ kept = game.pin == theirs, owns = N.bridges.OwnsPin() })`);
	assert.deepEqual(out, { kept: true, owns: false });
});

test('a logout or reload with the trail on takes its pin away and gives the quest its tracking back', () => {
	const [out] = run(`
nav.place(0, 0); game.quest = 376
Polestar.Set("nav.worldTrail", true)
target(100)
local had = pinAt() ~= false
stub.fire("PLAYER_LOGOUT")
emit({ had = had, pin = pinAt(), quest = game.quest, tracking = game.tracking })`);
	assert.deepEqual(out, { had: true, pin: false, quest: 376, tracking: false });
});

test('a pin of the trail\'s left in the game across a login (a crash) is taken away, and the quest tracked again', () => {
	const [out] = run(`
emit({ pin = pinAt(), quest = game.quest })`, 'PolestarCharDB = { trailPin = { 9000, 0.45, 0.5, 376 } }',
	'\ngame.pin, game.tracking = { uiMapID = 9000, position = CreateVector2D(0.45, 0.5) }, true');
	assert.equal(out.pin, false);
	assert.equal(out.quest, 376);
});
