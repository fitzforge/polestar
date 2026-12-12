'use strict';
// While following a party member (Engine.SetFollow, Quests/Party.lua), the step on screen is theirs: the
// While you're here card reads from it as it does from the live step, and the progress bar counts the steps before it.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Map 1429 is 3000 yd wide: 1 of x is 30 yd. Your live step is a trip far off (step 1); the member is on step 2, a
// hand-in far off; Marshal Dughan, 60 yd from the player, takes the finished quest step 3 hands in.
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
		{ goals = { { t = "goto", map = 1429, x = 90, y = 10, text = "Far away" } } },
		{ goals = { { t = "turnin", quest = 101, title = "Kobold Camp Cleanup", npc = 241, npcName = "Deputy Willem", map = 1429, x = 10, y = 90 } } },
		{ goals = { { t = "turnin", quest = 100, title = "The Fargodeep Mine", npc = 240, npcName = "Marshal Dughan", map = 1429, x = 50, y = 50 } } },
	} })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local E = Polestar.Engine
E.OpenTab("test/here", true)
for _ = 1, 4 do stub.advance(0.6) end
local function lines()
	local out = {}
	for _, v in ipairs(E.GetWhileHereList()) do out[#out + 1] = v.hereText end
	return out
end
`;

const run = (script) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `${SCRIPT}\n${script}` }).emitted;

test("following: the While you're here card and the progress bar read from the member's step", () => {
	const out = run(`
local d, t = E.GetProgress()
emit({ live = E.GetLiveStep(), lines = lines(), progress = d .. "/" .. t })
-- looking ahead on your own: no card (Polestar's rule)
E.Goto(2)
for _ = 1, 3 do stub.advance(0.6) end
emit({ shown = E.GetStepIndex(), lines = lines() })
E.Goto(1)
stub.advance(0.6)
-- following a member on step 2
E.SetFollow({})
E.FollowRun(E.Goto, 2)
for _ = 1, 3 do stub.advance(0.6) end
local d2, t2 = E.GetProgress()
emit({ shown = E.GetStepIndex(), live = E.GetLiveStep(), lines = lines(), progress = d2 .. "/" .. t2 })
E.SetFollow(nil)
stub.advance(0.6)
local d3, t3 = E.GetProgress()
emit({ progress = d3 .. "/" .. t3 })`);
	assert.equal(out[0].live, 1);
	assert.equal(out[0].progress, '0/3');
	assert.equal(out[1].shown, 2);
	assert.equal(Object.keys(out[1].lines).length, 0, 'no card while looking ahead on your own');
	assert.equal(out[2].shown, 2);
	assert.equal(out[2].live, 1);
	assert.equal(out[2].lines.length, 1, `one line: ${JSON.stringify(out[2].lines)}`);
	assert.match(out[2].lines[0], /Marshal Dughan/);
	assert.equal(out[2].progress, '1/3');
	assert.equal(out[3].progress, '0/3');
});

test("following: a step you have done but the member has not still leads the arrow and shows open on the map", () => {
	const out = run(`
-- you hand in The Fargodeep Mine; the member has not
w.turnIn(100)
stub.advance(0.6)
emit({ before = E.GetLiveStep() or false })
local theirs = function(s, g, goal, done, cur, max, label, kind)
	if goal.quest == 100 then return false, cur, max, label, kind end
	return done, cur, max, label, kind
end
local function state()
	local wp = E.GetWaypoint()
	local v = E.GetStepView(E.GetStepIndex())
	return { shown = E.GetStepIndex(), arrow = wp and wp.label or false, status = v and v.goals[1].status or false }
end
E.SetFollow({})
E.FollowRun(E.Goto, 3)
for _ = 1, 3 do stub.advance(0.6) end
emit(state())
E.SetFollow({ done = theirs })
E.FollowRun(E.Goto, 3)
for _ = 1, 3 do stub.advance(0.6) end
emit(state())
emit({ live = E.GetLiveStep() })`);
	const before = out[0].before;
	assert.equal(out[1].shown, 3);
	assert.equal(out[1].status, 'done', 'your own state: done, so no arrow');
	assert.equal(out[2].shown, 3);
	assert.notEqual(out[2].status, 'done');
	assert.match(String(out[2].arrow), /Marshal Dughan|Fargodeep/);
	assert.equal(out[3].live ?? false, before, 'your live step is your own');
});
