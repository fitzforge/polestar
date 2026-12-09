'use strict';
// Rewards chosen ahead in the guide window (qol.rewardPreselect,
// QoL/RewardPicks.lua, UI/GearPick.lua): one icon per reward choice under a
// turn-in goal; a click chooses. The choice changes which reward a turn-in
// takes, never whether Polestar hands a quest in: auto turn-in
// (Core/Automation.lua) takes it where it would otherwise stop at the panel.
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

// GUIDE_WANTS: the quests the guide's live step hands in.
const SETUP = `
Polestar.ItemDB.Quest = function(q)
	if q == 783 or q == 784 then return { id = q, name = "Quest " .. q, choices = { 101, 102, 103 }, rewards = {} } end
end
GUIDE_WANTS = { [783] = true }
local wants = Polestar.Engine.WantsQuest
Polestar.Engine.WantsQuest = function(kind, q)
	if kind == "turnin" then return GUIDE_WANTS[q] or false end
	return wants(kind, q)
end
Polestar.Set("behavior.autoTurnin", true)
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

test('auto turn-in takes the chosen reward instead of stopping at the panel', () => {
	const r = run(`
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
w.calls = {}
w.questComplete(197, 783)
emit({ calls = w.calls })`);
	assert.deepEqual(rewards(r.calls), [['GetQuestReward', 783, 2]], 'took the second choice, item 102');
});

test('a choice never hands in a quest the guide does not', () => {
	const r = run(`
GUIDE_WANTS = {}
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
w.calls = {}
w.questComplete(197, 783)
emit({ calls = w.calls })`);
	assert.deepEqual(rewards(r.calls), []);
});

test('a choice never hands in a quest with auto turn-in off', () => {
	const r = run(`
Polestar.Set("behavior.autoTurnin", false)
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
w.calls = {}
w.questComplete(197, 783)
emit({ calls = w.calls })`);
	assert.deepEqual(rewards(r.calls), []);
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

test('with the setting off, the choice is not taken', () => {
	const r = run(`
w.onQuest(783, {}); w.choices[783] = 3
Polestar.QoL.RewardPicks.Set(783, 102)
Polestar.Set("qol.rewardPreselect", false)
w.calls = {}
w.questComplete(197, 783)
emit({ calls = w.calls })`);
	assert.deepEqual(rewards(r.calls), []);
});

test('the guide window shows the choices under a turn-in goal; a click chooses, a second lets it go', () => {
	const r = run(`
w.onQuest(784, {})
local GP = Polestar.UI.GearPick
local row = Polestar.CreateFrameUnder("Frame")
local goal = { t = "turnin", quest = 784, status = "active" }
GP.Paint(row, goal)
local s = row.psRewardChoices
local shown = s and s:IsShown() or false
local count = s and s.psCount or 0
local h = GP.Measure(row, 200, 10, row)
s.Buttons[3]:GetScript("OnClick")(s.Buttons[3])
local picked = Polestar.QoL.RewardPicks.Get(784) or false
GP.Paint(row, goal)
local text = s.Text:GetText()
s.Buttons[3]:GetScript("OnClick")(s.Buttons[3])
local after = Polestar.QoL.RewardPicks.Get(784) or false
GP.Paint(row, { t = "accept", quest = 784, status = "active" })
emit({ shown = shown, count = count, h = h, picked = picked, text = text, after = after, onAccept = s:IsShown() })`);
	assert.equal(r.shown, true);
	assert.equal(r.count, 3, 'one icon per choice');
	assert.ok(r.h > 10, 'the strip takes room in the row');
	assert.equal(r.picked, 103);
	assert.match(r.text, /Your choice/);
	assert.equal(r.after, false, 'a click on the chosen one lets it go');
	assert.equal(r.onAccept, false, 'only under turn-ins');
});

test('the choice is forgotten once the quest is handed in', () => {
	const r = run(`
w.onQuest(784, {})
Polestar.QoL.RewardPicks.Set(784, 101)
stub.fire("QUEST_TURNED_IN", 784, 0, 0)
emit({ pick = Polestar.QoL.RewardPicks.Get(784) or false })`);
	assert.equal(r.pick, false);
});

// Prices 5, 30 and 10 copper for items 101, 102 and 103; Gear off, so auto-pick ranks by value.
const PRICED = `
Polestar.Gear.IsEnabled = function() return false end
local PRICE = { [101] = 5, [102] = 30, [103] = 10 }
C_Item = C_Item or {}
C_Item.GetItemInfo = function(item)
	local id = tonumber(tostring(item):match("(%d+)"))
	if not PRICE[id] then return nil end
	return "Item " .. id, "|cffffffff|Hitem:" .. id .. "|h[Item " .. id .. "]|h|r", 2, 10, 1, "Armor", "Cloth", 1, "INVTYPE_CHEST", 134400, PRICE[id]
end
`;

test('with Take the best reward on, the strip frames what auto-pick would take until a choice is made', () => {
	const r = run(`${PRICED}
w.onQuest(784, {})
local GP = Polestar.UI.GearPick
local row = Polestar.CreateFrameUnder("Frame")
local goal = { t = "turnin", quest = 784, status = "active" }
local function framed()
	local out = {}
	for i, b in ipairs(row.psRewardChoices.Buttons) do if b:IsShown() and b.Ring[1]:IsShown() then out[#out + 1] = b.psItem end end
	return out
end
Polestar.Set("qol.rewardAutoPick", false)
GP.Paint(row, goal)
local off, offText = framed(), row.psRewardChoices.Text:GetText()
Polestar.Set("qol.rewardAutoPick", true)
GP.Paint(row, goal)
local on, onText = framed(), row.psRewardChoices.Text:GetText()
local dimmed = row.psRewardChoices.Buttons[1].Icon:IsDesaturated() or false
Polestar.QoL.RewardPicks.Set(784, 101)
GP.Paint(row, goal)
local mine, mineText = framed(), row.psRewardChoices.Text:GetText()
emit({ best = Polestar.QoL.Rewards.BestOf({ 101, 102, 103 }), off = off, offText = offText, on = on, onText = onText,
	dimmed = dimmed, mine = mine, mineText = mineText })`);
	assert.equal(r.best, 102, 'the dearest, as the panel would rank it');
	assert.equal(Object.keys(r.off).length, 0, 'auto-pick off: nothing framed');
	assert.match(r.offText, /Choose a reward ahead/);
	assert.deepEqual(r.on, [102]);
	assert.match(r.onText, /Auto-pick/);
	assert.equal(r.dimmed, false, 'the others do not step back for auto-pick');
	assert.deepEqual(r.mine, [101], 'a choice made replaces auto-pick\'s');
	assert.match(r.mineText, /Your choice/);
});

test('auto-pick frames nothing while an item is not known yet', () => {
	const r = run(`${PRICED}
Polestar.Set("qol.rewardAutoPick", true)
emit({ best = Polestar.QoL.Rewards.BestOf({ 101, 999 }) or false })`);
	assert.equal(r.best, false);
});
