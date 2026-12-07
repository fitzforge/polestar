'use strict';
// Rewards chosen ahead of the turn-in (qol.rewardPreselect, QoL/RewardPicks.lua):
// the chooser opens when a quest with reward choices turns ready, and the
// quest giver's turn-in (Core/Automation.lua) takes the chosen item, whatever
// the guide's step and auto turn-in. Shift, or a panel without the item,
// leaves the turn-in to the player.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Quest 783 offers items 101, 102 and 103; the reward panel shows them in that order.
const BEFORE = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
CHOICES = { 101, 102, 103 }
function GetQuestItemInfo(kind, i)
	if kind == "choice" and CHOICES[i] then return "Item " .. CHOICES[i], 134400, 1, 2, true, CHOICES[i] end
end
`;

const SETUP = `
Polestar.ItemDB.Quest = function(q)
	if q == 783 or q == 784 then return { id = q, name = "Quest " .. q, choices = { 101, 102, 103 } } end
end
Polestar.Set("behavior.autoTurnin", false)
stub.login()
stub.advance(3)
`;

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		before: BEFORE,
		addons: ['Polestar'],
		script: SETUP + script,
	}).emitted[0];
}

function rewards(calls) {
	return Object.values(calls || {}).filter((c) => c[0] === 'GetQuestReward');
}

test('a chosen reward is taken at the quest giver, off the guide and with auto turn-in off', () => {
	const r = run(`
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
w.calls = {}
w.gossip(197, { active = { { questID = 783, isComplete = true } } })
emit({ calls = w.calls, frame = w.frame and w.frame.kind or false, left = Polestar.QoL.RewardPicks.Get(783) or false })`);
	assert.deepEqual(rewards(r.calls), [['GetQuestReward', 783, 2]], 'took the second choice, item 102');
	assert.equal(r.frame, false, 'the turn-in finished');
	assert.equal(r.left, false, 'the choice is forgotten once handed in');
});

test('Shift held at the quest giver leaves the turn-in to the player', () => {
	const r = run(`
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
stub.keys.shift = true
w.calls = {}
w.questComplete(197, 783)
emit({ calls = w.calls })`);
	assert.deepEqual(rewards(r.calls), []);
});

test('a reward panel that does not offer the chosen item asks the player', () => {
	const r = run(`
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 999)
w.calls = {}
stub.messages = {}
w.questComplete(197, 783)
emit({ calls = w.calls, said = stub.messages })`);
	assert.deepEqual(rewards(r.calls), []);
	assert.ok(Object.values(r.said).some((m) => m.includes('Choose a reward to finish the turn-in.')));
});

test('with the setting off, nothing is taken', () => {
	const r = run(`
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
Polestar.Set("qol.rewardPreselect", false)
w.calls = {}
w.questComplete(197, 783)
emit({ calls = w.calls })`);
	assert.deepEqual(rewards(r.calls), []);
});

test('the chooser opens when a quest with choices turns ready, and a click there chooses', () => {
	const r = run(`
local RC = Polestar.UI.RewardChoice
w.accept(784, { 1 })
stub.advance(0.1)
local before = RC.Quest() or false
w.progress(784, 1, 1)
stub.advance(0.1)
local asked = RC.Quest() or false
RC.Choose(103)
emit({ before = before, asked = asked, shown = RC.IsShown(), pick = Polestar.QoL.RewardPicks.Get(784) or false })`);
	assert.equal(r.before, false, 'not while the quest is under way');
	assert.equal(r.asked, 784, 'asked once its objectives are done');
	assert.equal(r.shown, false, 'choosing closes it');
	assert.equal(r.pick, 103);
});

test('quests already ready at login are not asked about', () => {
	const r = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		before: BEFORE + 'w.onQuest(784, {})',
		addons: ['Polestar'],
		script: `${SETUP}
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.1)
emit({ shown = Polestar.UI.RewardChoice.IsShown() })`,
	}).emitted[0];
	assert.equal(r.shown, false);
});

test('the notice\'s Undo link puts the choice back and reopens the chooser', () => {
	const r = run(`
local RC = Polestar.UI.RewardChoice
w.onQuest(784, {})
RC.Show(784)
stub.messages = {}
RC.Choose(103)
local said = table.concat(stub.messages, "\\n")
local link = said:match("|H(addon:Polestar:rewardUndo:[%d:]+)|h")
local hidden = not RC.IsShown()
RC.OnLink(link)
emit({ said = said, link = link or false, hidden = hidden, shown = RC.IsShown(), quest = RC.Quest() or false,
	pick = Polestar.QoL.RewardPicks.Get(784) or false })`);
	assert.equal(r.link, 'addon:Polestar:rewardUndo:784:0');
	assert.ok(r.said.includes('[Undo]'));
	assert.equal(r.hidden, true, 'choosing closed it');
	assert.equal(r.shown, true, 'undo reopens it');
	assert.equal(r.quest, 784);
	assert.equal(r.pick, false, 'the choice is taken back');
});

test('undo after changing a choice restores the earlier one', () => {
	const r = run(`
local RC = Polestar.UI.RewardChoice
w.onQuest(784, {})
Polestar.QoL.RewardPicks.Set(784, 101)
RC.Show(784)
RC.Choose(103)
RC.OnLink("addon:Polestar:rewardUndo:784:101")
emit({ pick = Polestar.QoL.RewardPicks.Get(784) or false, shown = RC.IsShown() })`);
	assert.equal(r.pick, 101);
	assert.equal(r.shown, true);
});
