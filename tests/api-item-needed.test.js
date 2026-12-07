'use strict';
// Polestar.API.IsItemNeeded (docs/API.md, Core/API.lua): whether a quest in
// the log, or one ahead in the running guide, still asks for an item, for
// another addon to ask. true or false, never nil; false while the quest
// database is not there to say, and with only Core loaded.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('IsItemNeeded answers as the quest database does, true or false', () => {
	const out = runAddon({
		before: `C_QuestLog = {
				IsOnQuest = function() return false end,
				IsQuestFlaggedCompleted = function() return false end,
			}`,
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/LuaChunks.lua', 'Core/BagSlots.lua', 'Core/API.lua', 'Quests/QuestDB.lua', 'Quests/BagMarks.lua'] }],
		script: `
		local API, Q = Polestar.API, Polestar.QuestDB
		-- The quest database is not running: nothing is known to be needed.
		Q.IsRunning = function() return false end
		Q.ObjectivesForItem = function(id) if id == 772 then return {} end end
		Q.IsItemNeededAhead = function(id) return id == 901 end
		emit(API.IsItemNeeded(772))
		Q.IsRunning = function() return true end
		-- 772: a quest in the log asks for it. 901: one ahead in the guide does. 750: none.
		emit({ API.IsItemNeeded(772), API.IsItemNeeded(901), API.IsItemNeeded(750) })
		-- Not a number: false, never an error or nil.
		emit({ API.IsItemNeeded("772"), API.IsItemNeeded(nil), API.IsItemNeeded({}) })
		`,
	}).emitted;
	assert.equal(out[0], false, 'the quest database not running');
	assert.deepEqual(out[1], [true, true, false]);
	assert.deepEqual(out[2], [false, false, false]);
});

test('IsItemNeeded is there with only Core loaded, and answers false', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		script: `emit({ kind = type(Polestar.API.IsItemNeeded), answer = Polestar.API.IsItemNeeded(772) })`,
	}).emitted;
	assert.deepEqual(out, { kind: 'function', answer: false });
});
