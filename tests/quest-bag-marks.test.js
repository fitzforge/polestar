'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');

test('obsolete quest item marks require every known quest to be turned in and non-repeatable', () => {
	const fixture = path.join(__dirname, 'fixtures', 'questdb', 'expected', 'Quests.lua');
	const out = runAddon({
		before: `state = { items = {}, done = {}, log = {}, repeatable = {} }
			C_QuestLog = {
				IsOnQuest = function(id) return state.log[id] == true end,
				IsQuestFlaggedCompleted = function(id) return state.done[id] == true end,
				IsRepeatableQuest = function(id) return state.repeatable[id] == true end,
			}`,
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/LuaChunks.lua', 'Core/BagSlots.lua', 'Quests/QuestDB.lua', 'Quests/BagMarks.lua'] }],
		script: `
		local Q, q = Polestar.QuestDB, state
		dofile(${JSON.stringify(fixture.replace(/\\/g, '/'))})
		local fields = {}
		for i = 1, 20 do fields[i] = "" end
		fields[1], fields[12] = "'After an event", "{4,1,,2,901,"
		Q.AddChunk("quests", 9000, 9000, string.char(10) .. "9000" .. string.char(9) .. table.concat(fields, ";") .. string.char(10))
		Q.SetMeta({})
		Q.IsRunning = function() return true end
		Q.ObjectivesForItem = function() return nil end
		Q.IsItemNeededAhead = function() return false end
		Q.LogHandsOver = function() return false end
		Polestar.QoL = { Client = { CLASS_QUEST = 12, ItemClass = function(id) return q.items[id] end }, Kept = function() return nil end }
		for _, id in ipairs({ 750, 1972, 772, 901, 999 }) do q.items[id] = 12 end
		-- The index is built over the next frames (Q.ITEM_SLICE quests each).
		Q.ItemQuests(750)
		stub.advance(0.5)
		emit({ Q.ItemQuests(750), Q.ItemQuests(1972), Q.ItemQuests(772), Q.ItemQuests(901) or false, Q.ItemQuests(999) or false })
		q.done[33] = true
		emit(Q.IsObsoleteQuestItem(750))
		q.log[33] = true
		emit(Q.IsObsoleteQuestItem(750))
		q.log[33] = nil
		q.repeatable[33] = true
		emit(Q.IsObsoleteQuestItem(750))
		q.repeatable[33] = nil
		q.items[750] = 0
		emit(Q.IsObsoleteQuestItem(750))
		q.items[750] = 12
		emit(Q.IsObsoleteQuestItem(772))
		q.done[19], q.done[60] = true, true
		emit(Q.IsObsoleteQuestItem(772))
		q.done[9000] = true
		emit(Q.IsObsoleteQuestItem(901))
		local needed = Q.ObjectivesForItem
		Q.ObjectivesForItem = function(id) if id == 772 then return {} end end
		emit(Q.IsObsoleteQuestItem(772))
		Q.ObjectivesForItem = needed
		local kept = Polestar.QoL.Kept
		Polestar.QoL.Kept = function(id) if id == 772 then return 1 end end
		emit(Q.IsObsoleteQuestItem(772))
		Polestar.QoL.Kept = kept
		emit(Q.IsObsoleteQuestItem(999))
		C_QuestLog.IsRepeatableQuest = nil
		emit(Q.IsObsoleteQuestItem(750))
		C_QuestLog.IsRepeatableQuest = function() return false end
		local item = 750
		C_Container = { GetContainerItemID = function() return item end }
		local frame = CreateFrame("Frame")
		local button = CreateFrame("Button", nil, frame)
		button:SetSize(37, 37)
		button:SetID(1)
		button.GetBagID = function() return 0 end
		frame.UpdateItems = function() end
		frame.EnumerateValidItems = function() return ipairs({ button }) end
		ContainerFrameContainer = { ContainerFrames = { frame } }
		Polestar.SafeCall = function(fn, ...) return fn(...) end
		Q.RedrawBagMarks()
		local border = button:GetRegions()
		emit(border and border:IsShown() or false)
		item = 999
		Q.RedrawBagMarks()
		emit(border:IsShown())
		local hook, lines = nil, {}
		Polestar.Hooks = {
			ItemLines = function(_, fn) hook = fn end,
			AddLine = function(_, line) lines[#lines + 1] = line end,
		}
		Polestar.Set("qol.questTooltips", false)
		Q.RedrawBagMarks()
		hook({}, nil, 750)
		hook({}, nil, 999)
		emit(lines)
		Polestar.Set("qol.questBagMarks", false)
		Q.RedrawBagMarks()
		emit(hook == nil)
	` }).emitted;
	assert.deepEqual(out, [
		[[33], [17], [19, 60], [9000], false], true, false, false, false, false, true, true, false, false, false, false, true, false,
		['Related quests completed (likely safe to delete)'], true,
	]);
});

// Fitz's 0.4.3-rc probe: the bags' first paint after login read every quest record for the leftover borders' index
// (Q.ItemQuests) in one 130 ms frame. The index is built Q.ITEM_SLICE quests a frame; until it is in, an item has no
// quests (no border), and once it is the bags repaint (QUESTDB_ITEM_QUESTS).
test('the item-to-quests index is built a slice of quests a frame and the bags repaint once it is in', () => {
	const fixture = path.join(__dirname, 'fixtures', 'questdb', 'expected', 'Quests.lua');
	const out = runAddon({
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/LuaChunks.lua', 'Core/BagSlots.lua', 'Quests/QuestDB.lua', 'Quests/BagMarks.lua'] }],
		script: `
		local Q = Polestar.QuestDB
		dofile(${JSON.stringify(fixture.replace(/\\/g, '/'))})
		Q.SetMeta({})
		local n = #Q.QuestIds()
		Q.ITEM_SLICE = 1
		local redraws = 0
		Polestar.On("QUESTDB_ITEM_QUESTS", function() redraws = redraws + 1 end)
		local first = Q.ItemQuests(772)
		local frames = 0
		while Q.ItemQuests(772) == nil and frames < n + 5 do stub.advance(0.05); frames = frames + 1 end
		emit({ first = first or false, frames = frames >= n - 1 and frames <= n + 1, quests = Q.ItemQuests(772), redraws = redraws })
	` }).emitted;
	assert.deepEqual(out, [{ first: false, frames: true, quests: [19, 60], redraws: 1 }]);
});

test('the item-to-quests index scans raw chunks without decoding quest records and matches full decode', () => {
	const fixture = path.join(__dirname, 'fixtures', 'questdb', 'expected', 'Quests.lua');
	const out = runAddon({
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/LuaChunks.lua', 'Core/BagSlots.lua', 'Quests/QuestDB.lua', 'Quests/BagMarks.lua'] }],
		script: `
		local Q = Polestar.QuestDB
		dofile(${JSON.stringify(fixture.replace(/\\/g, '/'))})
		local function row(id, cols)
			local fields = {}
			local last = 1
			for k in pairs(cols) do if k > last then last = k end end
			for i = 1, last do fields[i] = cols[i] or "" end
			return string.char(10) .. id .. string.char(9) .. table.concat(fields, ";")
		end
		-- Edge cases across raw fields: short record, field 9/12 at end of payload,
		-- startItem list, sparse objectives with empty counts/ids, handed-over single
		-- and list, and deduplication when one quest references the same item in all three.
		local extra = table.concat({
			row(9001, { [1] = "'Short quest", [2] = "5" }),
			row(9002, { [1] = "'Start list at end", [9] = "{801,802" }),
			row(9003, { [1] = "'Obj at end", [12] = "{4,1,,2,901" }),
			row(9004, { [1] = "'Sparse obj and single handed-over", [12] = "{3,55,,2,,8,2,902,4", [13] = "1429", [19] = "810" }),
			row(9005, { [1] = "'Dedup same item", [9] = "820", [12] = "{2,820,1,2,820,3", [19] = "{820,821" }),
			row(9006, { [1] = "'Shared across slices", [9] = "801", [12] = "{4,1,,2,901,", [19] = "772" }),
		}) .. string.char(10)
		Q.AddChunk("quests", 9001, 9006, extra)
		Q.SetMeta({})

		local mt = getmetatable(Q._data.quests)
		local get, reads = mt.__index, 0
		mt.__index = function(t, id) reads = reads + 1; return get(t, id) end
		Q.ITEM_SLICE = 2
		local redraws = 0
		Polestar.On("QUESTDB_ITEM_QUESTS", function() redraws = redraws + 1 end)
		Q.ItemQuests(750)
		local frames = 0
		while Q.ItemQuests(750) == nil and frames < 50 do stub.advance(0.05); frames = frames + 1 end

		-- Adding another chunk mid-session rebuilds cleanly, still with zero record decodes.
		Q.AddChunk("quests", 9010, 9010, row(9010, { [1] = "'Late chunk", [12] = "{2,901,2", [19] = "810" }) .. string.char(10))
		Q.ItemQuests(901)
		local frames2 = 0
		while Q.ItemQuests(901) == nil and frames2 < 50 do stub.advance(0.05); frames2 = frames2 + 1 end
		mt.__index = get

		-- Reference index via full record decode for every quest id.
		local expected, ids = {}, Q.QuestIds()
		local function addExp(item, q)
			if not item then return end
			local list = expected[item]
			if not list then list = {}; expected[item] = list end
			if list[#list] ~= q then list[#list + 1] = q end
		end
		for _, q in ipairs(ids) do
			local rec = Q._data.quests[q]
			for _, it in Q.Each(rec and rec[Q.F.START_ITEM]) do addExp(it, q) end
			for _, it in Q.Each(rec and rec[Q.F.ITEMS]) do addExp(it, q) end
			local obj = rec and rec[Q.F.OBJ]
			if type(obj) == "table" then
				for i, kind in pairs(obj) do if i % 3 == 1 and kind == 2 then addExp(obj[i + 1], q) end end
			end
		end

		local mismatches = {}
		for item, want in pairs(expected) do
			local got = Q.ItemQuests(item)
			local same = type(got) == "table" and #got == #want
			if same then
				for i = 1, #want do if got[i] ~= want[i] then same = false; break end end
			end
			if not same then mismatches[#mismatches + 1] = item end
		end
		emit({
			reads = reads,
			redraws = redraws,
			multiSlice = frames > 1 and frames2 > 1,
			mismatches = mismatches,
			startSingle = Q.ItemQuests(1972),
			startList = Q.ItemQuests(801),
			sparseObj = Q.ItemQuests(901),
			sparseAfterNilId = Q.ItemQuests(902),
			handedOver = Q.ItemQuests(810),
			dedup = Q.ItemQuests(820),
			mixed = Q.ItemQuests(772),
			missing = Q.ItemQuests(99999) or false,
		})
	` }).emitted;
	assert.deepEqual(out, [{
		reads: 0,
		redraws: 2,
		multiSlice: true,
		mismatches: {},
		startSingle: [17],
		startList: [9002, 9006],
		sparseObj: [9003, 9006, 9010],
		sparseAfterNilId: [9004],
		handedOver: [9004, 9010],
		dedup: [9005],
		mixed: [19, 60, 9006],
		missing: false,
	}]);
});
