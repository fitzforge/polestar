'use strict';
// `when party [N]` (pack format 14; docs/GUIDE_FORMAT.md) in the real Engine: the step applies while the
// character is in a party (never a raid) of the size or more, is looked at again when the roster moves, stays
// passed once the route went by it alone, and what the window says for it. The compiler side:
// tests/dsl-when-party.test.js. The client's three group calls stand in for the game here (the fuller party of
// tests/lua/stub_party.lua is Party.lua's).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { playGuide } = require('./helpers/play-guide');

// The client's group calls over `stub.party`: n the players of the group, the character among them; raid true of a raid.
const GROUP = `stub.party = { n = 0, raid = false }
function IsInGroup() return stub.party.n > 0 end
function IsInRaid() return stub.party.raid end
function GetNumGroupMembers() return stub.party.n end`;

test('`when party` and `when !party`: the step applies while the predicate holds', () => {
	const lines = ['step Start', '  task "A"', 'step With friends', '  when party', '  task "B"', 'step Alone', '  when !party', '  task "C"', 'step Three', '  when party 3', '  task "D"', 'step Few', '  when !party 3', '  task "E"'];
	const [alone, two, three, five, raid, left] = playGuide(lines,
		`snap()
		stub.party.n = 2; stub.fire("GROUP_ROSTER_UPDATE"); snap()
		stub.party.n = 3; stub.fire("GROUP_ROSTER_UPDATE"); snap()
		stub.party.n = 5; stub.fire("GROUP_ROSTER_UPDATE"); snap()
		stub.party.n = 5; stub.party.raid = true; stub.fire("GROUP_ROSTER_UPDATE"); snap()
		stub.party.n = 0; stub.party.raid = false; stub.fire("GROUP_LEFT"); snap()`,
		GROUP);
	const applies = (snapshot) => snapshot.steps.map((s) => s.applies);
	assert.deepEqual(applies(alone), [true, false, true, false, true], 'alone');
	assert.deepEqual(applies(two), [true, true, false, false, true], 'a party of two');
	assert.deepEqual(applies(three), [true, true, false, true, false], 'a party of three');
	assert.deepEqual(applies(five), [true, true, false, true, false], 'a party of five');
	assert.deepEqual(applies(raid), [true, false, true, false, true], 'a raid of five is no party');
	assert.deepEqual(applies(left), [true, false, true, false, true], 'the party left');
});

test('a client without the group calls: `!party` holds and `party` never does', () => {
	const [view] = playGuide(['step With friends', '  when party 3', '  task "A"', 'step Alone', '  when !party', '  task "B"'], 'snap()');
	assert.deepEqual([view.live, view.steps.map((s) => s.applies)], [2, [false, true]]);
});

test('a `when party` step the route passed while alone stays passed when the party forms later', () => {
	// Until the quest log can be read after login nothing is stored, and the step comes back when the party forms
	// (the buff test reads the same); once stored it is "skipped" (passed by the guide: Own.passedBy), as any `when`.
	const [alone, text, passed, grouped] = playGuide(['step With friends', '  when party', '  task "A"', 'step On', '  task "B"'],
		`snap()
		emit({ why = E.GetStepView(1).why })
		stub.fire("QUEST_LOG_UPDATE"); snap()
		stub.party.n = 3; stub.fire("GROUP_ROSTER_UPDATE"); snap()`,
		GROUP);
	assert.equal(text.why, 'Only in a party');
	assert.deepEqual([alone.live, alone.steps.map((s) => s.status)], [2, ['na', 'current']], 'alone');
	assert.deepEqual([passed.live, passed.steps.map((s) => s.status)], [2, ['skipped', 'current']], 'stored as passed by the guide');
	assert.deepEqual([grouped.live, grouped.steps.map((s) => s.status)], [2, ['skipped', 'current']], 'in a party of three: it stays passed');
});

test('the window says what a party step waits for', () => {
	const lines = ['step Any', '  when party', '  task "A"', 'step Three', '  when party 3', '  task "B"', 'step Alone', '  when !party', '  task "C"', 'step Few', '  when !party 3', '  task "D"'];
	const whys = `local function whys()
		local t = {}
		for s = 1, 4 do t[s] = E.GetStepView(s).why or false end
		emit({ why = t })
	end`;
	// The snapshots snap() emits between the lines are not looked at here.
	const [alone, , two, , three] = playGuide(lines, `${whys}
		whys()
		stub.party.n = 2; stub.fire("GROUP_ROSTER_UPDATE"); snap()
		whys()
		stub.party.n = 3; stub.fire("GROUP_ROSTER_UPDATE"); snap()
		whys()`, GROUP);
	const threeOrMore = 'Only in a party of 3 or more players';
	const notIn = 'Only while you are not in a party';
	const fewer = 'Only in a party of fewer than 3 players, or none';
	// A step whose `when` holds has no line.
	assert.deepEqual(alone.why, ['Only in a party', threeOrMore, false, false], 'alone');
	assert.deepEqual(two.why, [false, threeOrMore, notIn, false], 'a party of two');
	assert.deepEqual(three.why, [false, false, notIn, fewer], 'a party of three');
});

test('Guides.Validate reads the new key and refuses a malformed size', () => {
	const [out] = playGuide(['step One', '  task "A"'], `local V = Polestar.Guides.Validate
		local function def(when)
			return { id = "test/v", title = "V", steps = { { when = when, goals = { { t = "buff", spell = 1126, spellName = "Mark of the Wild" } } } } }
		end
		emit({
			bare = V(def({ { k = "party" } })) == nil,
			neg = V(def({ { k = "party", neg = true } })) == nil,
			sized = V(def({ { k = "party", n = 3 } })) == nil,
			text = V(def({ { k = "party", n = "3" } })) or "",
			one = V(def({ { k = "party", n = 1 } })) or "",
			six = V(def({ { k = "party", n = 6 } })) or "",
		})`);
	assert.deepEqual([out.bare, out.neg, out.sized], [true, true, true]);
	for (const k of ['text', 'one', 'six']) assert.match(out[k], /bad when/, k);
});

test('the roster events are listened to only while an open guide asks about a party', () => {
	// The group's roster moves nothing for a guide that never reads it: with both party features off, nothing
	// listens to the roster at all (the Party module's own rule).
	const listening = `local function listening()
		local t = {}
		for _, ev in ipairs({ "GROUP_ROSTER_UPDATE", "GROUP_LEFT" }) do
			for _, f in ipairs(stub.frames) do
				if f.events and f.events[ev] then t[#t + 1] = ev break end
			end
		end
		return t
	end`;
	// The names joined: an empty Lua table comes back as an empty object, not a list.
	const [none] = playGuide(['step Start', '  task "A"'], `${listening}
		emit({ events = table.concat(listening(), " ") })`);
	assert.equal(none.events, '', 'a guide without the predicate');
	const [asked, closed] = playGuide(['step With friends', '  when party', '  task "A"'], `${listening}
		emit({ events = table.concat(listening(), " ") })
		E.CloseTab(1)
		emit({ events = table.concat(listening(), " ") })`);
	assert.equal(asked.events, 'GROUP_ROSTER_UPDATE GROUP_LEFT', 'a guide with it');
	assert.equal(closed.events, '', 'its tab closed');
});
