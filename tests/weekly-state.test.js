'use strict';
// A single character, a clock read from the server and the real quest-log and saved-instance readers.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function weekly(script) {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Maps/Maps.lua', 'Maps/Instances.lua', 'Dungeons/Dungeons.xml'] }],
		before: `
local w = stub.world
w.level = 60
local reset = GetServerTime() + 120
C_DateAndTime = { GetSecondsUntilWeeklyReset = function() return reset - GetServerTime() end }
local raids, requests = {}, 0
function RequestRaidInfo() requests = requests + 1 end
function GetNumSavedInstances() return #raids end
function GetSavedInstanceInfo(i)
	local r = raids[i]
	return r[1], i, r[4] or 120, 1, true, false, 1, true, 10, "", r[3], r[2]
end
`,
		script: `
stub.login()
local W = Polestar.Weekly
local function flush() stub.advance(0.1); stub.advance(0.1) end
${script}
`,
	});
	return emitted;
}

test('the weekly clock clears marks, skips and offers once, keeping choices per character', () => {
	const [before, after, alt, back] = weekly(`
W.SetEnabled("pvp", true)
W.SetEnabled("reals", false)
W.Hide("hyjal", true)
W.Mark("onyxia", true)
W.Skip("barrow", true)
w.questDetail(227853, 96075)
flush()
local function snap()
	emit({ W.Enabled("pvp"), W.Enabled("reals"), W.Row("hyjal").hidden, W.Row("onyxia").done,
		W.Row("barrow").skipped, W.Row("pix").quest or 0, #W.Rows(), #W.Rows(true) })
end
snap()
reset = reset + 604800
stub.advance(121)
snap()
local original = PolestarCharDB
PolestarCharDB = {}
W.Refresh()
snap()
PolestarCharDB = original
W.Refresh()
snap()`);
	assert.deepEqual(before, [true, false, true, true, true, 96075, 4, 6]);
	assert.deepEqual(after, [true, false, true, false, false, 0, 4, 6]);
	assert.deepEqual(alt, [false, true, false, false, false, 0, 5, 6]);
	assert.deepEqual(back, after);
});

test('one Pix quest at a time, with live objectives, turn-in and a lagging completion flag', () => {
	const [unknown, offered, collected, ready, done, rolled] = weekly(`
local function snap()
	local r = W.Row("pix")
	emit({ r.quest or 0, r.inLog, r.ready, r.done, r.cur or 0 })
end
snap()
w.gossip(227853, { available = { {questID=83934}, {questID=96076} } })
flush()
snap()
w.accept(96076, {{fulfilled=1}, 1, 1})
flush()
snap()
w.onQuest(96076, {{fulfilled=1}, {fulfilled=1}, {fulfilled=1}})
stub.fire("QUEST_LOG_UPDATE")
flush()
snap()
w.log[96076] = nil
stub.fire("QUEST_TURNED_IN", 96076)
flush()
snap()
reset = reset + 604800
stub.advance(121)
W.Refresh()
snap()`);
	assert.deepEqual(unknown, [0, false, false, false, 0]);
	assert.deepEqual(offered, [96076, false, false, false, 0]);
	assert.deepEqual(collected, [96076, true, false, false, 1]);
	assert.deepEqual(ready, [96076, true, true, false, 3]);
	assert.equal(done[3], true);
	assert.deepEqual(rolled, unknown);
});

test('raid saves are independent, elapse on the server clock and never complete a quest', () => {
	const [before, saved, expired] = weekly(`
W.Refresh(true)
emit({ requests, W.Row("barrow").done, W.Row("onyxia").done })
raids = { {"Barrow Deeps", 5, 8}, {"Onyxia's Lair", 1, 1}, {"Hyjal Summit", 0, 0} }
stub.fire("UPDATE_INSTANCE_INFO")
flush()
local b = W.Row("barrow")
emit({ b.cur, b.max, b.locked, b.done, W.Row("onyxia").done, W.Row("hyjal").done, W.Row("pix").done })
raids = {}
reset = reset + 604800
stub.advance(121)
emit({ W.Row("barrow").locked, W.Row("onyxia").done })`);
	assert.deepEqual(before, [2, false, false]);
	assert.deepEqual(saved, [5, 8, true, false, true, false, false]);
	assert.deepEqual(expired, [false, false]);
});

test('unavailable values stay unknown, daily reset never counts, unchanged refreshes stay quiet', () => {
	const [before, after] = weekly(`
C_DateAndTime = nil
GetQuestResetTime = function() return 1 end
W.Refresh()
local changed = 0
Polestar.On("WEEKLY_CHANGED", function() changed = changed + 1 end)
W.Refresh(true)
W.Refresh()
emit({ changed, W.ResetSeconds() == nil, W.Row("reals").cur == nil })
W.Skip("pix", true)
C_CurrencyInfo = { GetCurrencyInfo = function(id) if id == 3469 then return { quantity=148, maxQuantity=165 } end end }
stub.fire("CURRENCY_DISPLAY_UPDATE", 3469)
stub.advance(2)
W.Refresh()
emit({ changed, W.Row("pix").skipped, W.Row("reals").cur, W.Row("reals").max, W.Row("reals").done })`);
	assert.deepEqual(before, [0, true, true]);
	assert.deepEqual(after, [2, true, 148, 165, false]);
});

test('a saved raid supplies the reset when the weekly API is missing, never a five-player instance', () => {
	const [before, known, after] = weekly(`
C_DateAndTime = nil
W.Mark("hyjal", true)
raids = { { "Dire Maul", 1, 3, 10 } }
stub.fire("UPDATE_INSTANCE_INFO")
flush()
emit(W.ResetSeconds() == nil)
raids = { { "The Barrow Deeps", 2, 8, 119 } }
stub.fire("UPDATE_INSTANCE_INFO")
flush()
emit({ W.ResetSeconds(), W.Row("barrow").cur, W.Row("hyjal").manual })
stub.advance(121)
emit({ W.Row("barrow").locked, W.Row("hyjal").manual, W.ResetSeconds() == nil })
`);
	assert.equal(before, true);
	assert.deepEqual(known, [119, 2, true]);
	assert.deepEqual(after, [false, false, true]);
});

test('a successful raid encounter asks the server for fresh saves and ignores duplicate events', () => {
	const [before, after] = weekly(`
W.Refresh()
IsInInstance = function() return true, "raid" end
stub.fire("ENCOUNTER_END", 1, "", 1, 10, 0)
stub.advance(2)
emit(requests)
stub.fire("ENCOUNTER_END", 1, "", 1, 10, 1)
stub.fire("ENCOUNTER_END", 1, "", 1, 10, 1)
stub.advance(2)
emit(requests)`);
	assert.equal(before, 1);
	assert.equal(after, 2);
});

test('a raid save in an unknown language keeps unmatched lockouts uncertain', () => {
	const [known, unknown, clear] = weekly(`
W.Refresh()
raids = { {"Barrow Deeps", 3, 8}, {"?", 1, 13} }
stub.fire("UPDATE_INSTANCE_INFO")
flush()
emit(W.Row("barrow").status)
emit(W.Row("hyjal").status)
raids = {}
stub.fire("UPDATE_INSTANCE_INFO")
flush()
emit(W.Row("hyjal").status)`);
	assert.equal(known, '3 / 8 bosses');
	assert.equal(unknown, 'Check lockout');
	assert.equal(clear, 'No lockout');
});

test('a previous completion flag cannot finish a freshly accepted quest on a client without a clock', () => {
	const [done, active] = weekly(`
C_DateAndTime = nil
W.Refresh()
stub.fire("QUEST_TURNED_IN", 96076)
flush()
emit(W.Row("pix").done)
w.accept(96076, {1, 1, 1})
flush()
local r = W.Row("pix")
emit({r.done, r.inLog, r.quest})`);
	assert.equal(done, true);
	assert.deepEqual(active, [false, true, 96076]);
});

test('a lagging completion bit from last week stays stale until fresh evidence arrives', () => {
	const [done, stale, current] = weekly(`
w.complete({96088, 96912})
W.Refresh()
emit({ W.Row("pix").done, W.Row("pvp").done })
reset = reset + 604800
stub.advance(121)
emit({ W.Row("pix").done, W.Row("pix").quest or 0 })
w.accept(96088, {1, 1, 1})
w.accept(96913, {3})
flush()
emit({ W.Row("pix").inLog, W.Row("pix").done, W.Row("pvp").inLog, W.Row("pvp").quest })
`);
	assert.deepEqual(done, [true, false]);
	assert.deepEqual(stale, [false, 0]);
	assert.deepEqual(current, [true, false, true, 96913]);
});

test('Onyxia distinguishes the bank from bags, then prioritizes skips and a cleared save', () => {
	const [before, banked, carried, skipped, cleared] = weekly(`
W.Refresh()
local changed = 0
Polestar.On("WEEKLY_CHANGED", function() changed = changed + 1 end)
local function snap()
	flush()
	local r = W.Row("onyxia")
	emit({r.status, changed, r.done, r.skipped})
end
snap()
w.bank[16309] = 1
stub.fire("PLAYERBANKSLOTS_CHANGED")
snap()
w.bank[16309], w.items[16309] = 0, 1
stub.fire("BAG_UPDATE_DELAYED")
snap()
W.Skip("onyxia", true)
snap()
raids = { {"Onyxia's Lair", 1, 1} }
stub.fire("UPDATE_INSTANCE_INFO")
snap()`);
	assert.deepEqual(before, ['Needs amulet', 0, false, false]);
	assert.deepEqual(banked, ['Amulet in bank', 1, false, false]);
	assert.deepEqual(carried, ['Check lockout', 2, false, false]);
	assert.deepEqual(skipped, ['Skipped this week', 3, false, true]);
	assert.deepEqual(cleared, ['Cleared', 4, true, false]);
});

test('a Pix quest offered earlier in the week still marks done if the turn-in event was missed', () => {
	const [offered, completed] = weekly(`
w.gossip(227853, { available = { {questID=96087} } })
flush()
local r1 = W.Row("pix")
emit({ r1.quest, r1.done, r1.status })
w.complete({96087})
W.Refresh()
local r2 = W.Row("pix")
emit({ r2.quest, r2.done, r2.status })`);
	assert.deepEqual(offered, [96087, false, 'Pick up']);
	assert.deepEqual(completed, [96087, true, 'Turned in']);
});
