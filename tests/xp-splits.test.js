'use strict';

// /polestar xp lists the newest five saved levels and says how many more are
// saved; /polestar xp all lists every one and their sum (addon/Polestar/QoL/XP.lua).

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function run(splits, arg) {
	const [said] = runAddon({
		stubs: ['stub_qol.lua'],
		before: 'stub.qol.level = 12',
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: String.raw`
local s = Polestar.QoL.State().xp
s.splits = {}
for _, sp in ipairs(${splits}) do s.splits[sp[1]] = { seconds = sp[2], kills = sp[3], quests = sp[4], partial = sp[5] } end
stub.messages = {}
Polestar.RunCommand(${JSON.stringify(arg)})
local out = {}
for _, m in ipairs(stub.messages) do
	m = m:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
	if m:find("Level %d+:") or m:find("level") or m:find("levels") then out[#out + 1] = m:gsub("^.-: ", "", 1) end
end
emit(out)`,
	}).emitted;
	return said;
}

// Levels 2..11 saved, level 2 partial (the tracker started mid-level).
const TEN = `{ { 2, 600, 5, 1, true }, { 3, 1200, 10, 2 }, { 4, 1800, 15, 3 }, { 5, 2400, 20, 4 }, { 6, 3000, 25, 5 },
	{ 7, 3600, 30, 6 }, { 8, 4200, 35, 7 }, { 9, 4800, 40, 8 }, { 10, 5400, 45, 9 }, { 11, 6000, 50, 10 } }`;

test('/polestar xp: the newest five levels, then how many more are saved', () => {
	const said = run(TEN, 'xp');
	assert.deepEqual(said.filter((l) => l.startsWith('Level ')).map((l) => l.split(':')[0]),
		['Level 11', 'Level 10', 'Level 9', 'Level 8', 'Level 7']);
	assert.equal(said.at(-1), '5 earlier levels saved: /polestar xp all');
});

test('/polestar xp all: every saved level, the partial one marked, and their sum', () => {
	const said = run(TEN, 'xp all');
	const levels = said.filter((l) => l.startsWith('Level '));
	assert.equal(levels.length, 10);
	assert.equal(levels.at(-1), 'Level 2: 10m, 5 kills, 1 quest (partial)');
	assert.equal(said.at(-1), '10 levels: 9h 10m, 275 kills, 55 quests');
});

test('/polestar xp all with nothing saved says when a level is saved', () => {
	const said = run('{}', 'xp all');
	assert.deepEqual(said, ['No finished level saved yet: each level is saved when you reach the next.']);
});

test('/polestar xp with five or fewer saved adds no hint', () => {
	const said = run('{ { 11, 60, 1, 0 } }', 'xp');
	assert.deepEqual(said, ['Level 11: 1m, 1 kill, 0 quests']);
});

// #6034: reaching a new level after a whole tracked level prints one private
// local chat line (never SendChatMessage), respecting xpTracker, Lite Mode,
// and ui.chatMessages, and skipping partial levels.
function runLevelUp({ before = 'stub.qol.level = 12; stub.qol.xp = 0; stub.qol.xpMax = 1000', script }) {
	const [res] = runAddon({
		stubs: ['stub_qol.lua'],
		before,
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] }],
		login: true,
		script: String.raw`
local q = stub.qol
local sent = {}
SendChatMessage = function(...) sent[#sent + 1] = { "global", ... } end
C_ChatInfo = C_ChatInfo or {}
C_ChatInfo.SendChatMessage = function(...) sent[#sent + 1] = { "C_ChatInfo", ... } end
stub.messages = {}
${script}
local said = {}
for _, m in ipairs(stub.messages) do
	said[#said + 1] = m:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
end
emit({ said = said, sent = sent, splits = Polestar.QoL.State().xp.splits })`,
	}).emitted;
	return res;
}

test('reaching a new level after a whole level prints one private local line and never sends public chat', () => {
	const res = runLevelUp({
		script: `
local s = Polestar.QoL.State().xp
s.levelKills, s.levelQuests = 40, 8
stub.advance(4320) -- 1h 12m
q.gainXP(1100)     -- level 12 -> 13 via PLAYER_XP_UPDATE
stub.fire("PLAYER_LEVEL_UP", 13, 0, 0, 0, 0, 0, 0, 0, 0) -- follow-up event must not double-print
`,
	});
	assert.deepEqual(res.said, ['Polestar: Level 13 in 1h 12m, 40 kills, 8 quests.']);
	assert.deepEqual(res.sent, {});
});

test('PLAYER_LEVEL_UP arriving before PLAYER_XP_UPDATE prints once and keeps XP intact', () => {
	const res = runLevelUp({
		script: `
stub.advance(100)
stub.fire("CHAT_MSG_COMBAT_XP_GAIN", "x")
q.gainXP(400)
stub.advance(200)
stub.fire("QUEST_TURNED_IN", 3, 700, 0)
-- Client fires PLAYER_LEVEL_UP while UnitXP/UnitXPMax have not wrapped yet, then PLAYER_XP_UPDATE.
q.level = 13
stub.fire("PLAYER_LEVEL_UP", 13, 0, 0, 0, 0, 0, 0, 0, 0)
q.xp = 100
q.xpMax = 1300
stub.fire("PLAYER_XP_UPDATE", "player")
`,
	});
	assert.deepEqual(res.said, ['Polestar: Level 13 in 5m, 1 kill, 1 quest.']);
	assert.deepEqual(res.sent, {});
	assert.equal(res.splits[12].seconds, 300);
	assert.equal(res.splits[12].kills, 1);
	assert.equal(res.splits[12].quests, 1);
	assert.equal(res.splits[13], undefined);
});

test('partial level (installed mid-level) does not print, but the next whole level does', () => {
	const res = runLevelUp({
		before: 'stub.qol.level = 12; stub.qol.xp = 250; stub.qol.xpMax = 1000',
		script: `
stub.advance(600)
q.gainXP(800) -- level 12 -> 13 (level 12 was partial)
stub.fire("PLAYER_LEVEL_UP", 13, 0, 0, 0, 0, 0, 0, 0, 0)
stub.advance(1200)
q.gainXP(1300) -- level 13 -> 14 (level 13 was seen whole)
stub.fire("PLAYER_LEVEL_UP", 14, 0, 0, 0, 0, 0, 0, 0, 0)
`,
	});
	assert.deepEqual(res.said, ['Polestar: Level 14 in 20m, 0 kills, 0 quests.']);
	assert.deepEqual(res.sent, {});
	assert.equal(res.splits[12].partial, true);
	assert.equal(res.splits[13].partial, undefined);
});

test('XP tracker off, Lite Mode, and Chat messages off stay silent on level-up', () => {
	const xpOff = runLevelUp({
		script: `
Polestar.Set("qol.xpTracker", false)
stub.advance(300)
q.gainXP(1100)
stub.fire("PLAYER_LEVEL_UP", 13, 0, 0, 0, 0, 0, 0, 0, 0)
`,
	});
	assert.deepEqual(xpOff.said, {});
	assert.deepEqual(xpOff.sent, {});

	const lite = runLevelUp({
		script: `
Polestar.SetLiteMode(true)
stub.advance(300)
q.gainXP(1100)
stub.fire("PLAYER_LEVEL_UP", 13, 0, 0, 0, 0, 0, 0, 0, 0)
`,
	});
	assert.deepEqual(lite.said, {});
	assert.deepEqual(lite.sent, {});

	const muted = runLevelUp({
		script: `
Polestar.Set("ui.chatMessages", false)
stub.advance(300)
q.gainXP(1100)
stub.fire("PLAYER_LEVEL_UP", 13, 0, 0, 0, 0, 0, 0, 0, 0)
`,
	});
	assert.deepEqual(muted.said, {});
	assert.deepEqual(muted.sent, {});
});

test('reaching max level via PLAYER_LEVEL_UP without PLAYER_XP_UPDATE still prints once', () => {
	const res = runLevelUp({
		before: 'stub.qol.level = 59; stub.qol.xp = 0; stub.qol.xpMax = 10000; stub.qol.maxLevel = 60',
		script: `
local s = Polestar.QoL.State().xp
s.levelKills, s.levelQuests = 12, 4
stub.advance(2700) -- 45m
q.level, q.xp, q.xpMax = 60, 0, 0
stub.fire("PLAYER_LEVEL_UP", 60, 0, 0, 0, 0, 0, 0, 0, 0)
`,
	});
	assert.deepEqual(res.said, ['Polestar: Level 60 in 45m, 12 kills, 4 quests.']);
	assert.deepEqual(res.sent, {});
	assert.equal(res.splits[59].seconds, 2700);
});
