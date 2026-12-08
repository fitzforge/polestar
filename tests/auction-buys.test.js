'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('quest buying keeps the farming gate and prices only what is still needed', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		before: `
			local w = stub.world
			w.itemInfo[3712] = { name = "Turtle Meat", classID = 7, subclassID = 8 }
			w.itemInfo[769] = { name = "Chunk of Boar Meat", classID = 7, subclassID = 8 }
			w.itemInfo[3713] = { name = "Soothing Spices", classID = 7, subclassID = 8 }
			w.itemInfo[9998] = { name = "Bound Token", classID = 12, bind = 4 }
			quotes = { [769] = 35, [3713] = 165, [9998] = 100 }
			Auctionator = { API = { v1 = {
				GetAuctionPriceByItemID = function(caller, id)
					assert(caller == "Polestar")
					return quotes[id]
				end,
				RegisterForDBUpdate = function(caller, callback)
					assert(caller == "Polestar")
					updatePrices = callback
				end,
			} } }
		`,
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local AB, AU, E, Q = ns.AuctionBuys, ns.UI.AuctionBuys, ns.Engine, ns.QuestDB
			local goals = {
				{ t = "collect", quest = 555, item = 3712, count = 10, status = "active" },
				{ t = "collect", quest = 556, item = 769, count = 4, status = "active" },
				{ t = "collect", quest = 555, item = 3713, count = 1, status = "active" },
				{ t = "collect", quest = 555, item = 9998, count = 1, status = "active" },
				{ t = "buy", item = 3712, count = 10, only = { factions = { "Horde" } } },
			}
			local records = {
				[3712] = { "Turtle Meat", 1, 2408, 40, 0 },
				[769] = { "Chunk of Boar Meat", 1, 113, 80, 0 },
				[3713] = { "Soothing Spices", 0, 0, 2381 },
				[9998] = { "Bound Token", 1, 2408, 10, 0 },
			}
			Q.IsLoaded = function() return true end
			Q.ItemRecord = function(id) return records[id] end
			Q.HandsOver = function() return false end
			Q.GetQuestTitle = function(id) return id == 555 and "Soothing Turtle Bisque" or "Boar Meat" end
			E.GetGuide = function() return { id = "test/market", steps = { { goals = goals } } } end
			E.GetLiveStep = function() return 1 end
			E.Applies = function(_, i)
				return ns.Guides.Matches(goals[i].only, { faction = "Alliance" })
			end
			local function capture()
				AU.Show()
				local f = PolestarAuctionBuys
				local rows = {}
				for i, e in ipairs(AB.List("guide")) do
					rows[i] = { e.item, e.need, e.why, f.rows[i].Price:GetText() }
				end
				emit({ rows = rows, total = f.Total:GetText(), turtle = AU.CanBuyGoal(goals[1]), boar = AU.CanBuyGoal(goals[2]) })
			end

			w.addItem(3712, 3)
			AB.Changed()
			capture()

			quotes[3712] = 210
			updatePrices()
			stub.advance(0.5)
			capture()

			ns.Materials.NoteSearch(3712, { { price = 200, quantity = 2 } })
			stub.advance(0.5)
			capture()
		`,
	});

	assert.deepEqual(emitted, [
		{ rows: [[3712, 7, 'farm', 'No cached price']], total: 'No cached prices for the remaining quest items.', turtle: true, boar: false },
		{ rows: [[3712, 7, 'farm', 'Auctionator estimate: 14s 70c']], total: 'Estimated total for remaining quest items: 14s 70c', turtle: true, boar: false },
		{ rows: [[3712, 7, 'farm', '≈ 4s (5 still unpriced)']], total: 'Partial estimate for remaining quest items: 4s', turtle: true, boar: false },
	]);
});

test('complete and turn-in goals surface item requirements in the guide and legacy auction UI', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q, U = ns.Engine, ns.QuestDB, ns.UI
			local AB, GF, AU = ns.AuctionBuys, U.GuideFrame, U.AuctionBuys
			local function records(kind, first, last, lines)
				Q.AddChunk(kind, first, last, "\\n" .. table.concat(lines, "\\n") .. "\\n")
			end

			records("quests", 9011, 9013, {
				"9011\\t'Materials for supper;30;1;;;;;;;;;{2,3712,10,2,3713,1,1,2408,4",
				"9012\\t'Cloth delivery;30;1;;;;;;;;;{2,4306,3,2,9000,1",
				"9013\\t'Out of the guide;30;1;;;;;;;;;{2,769,4",
			})
			records("items", 769, 9000, {
				"769\\t'Chunk of Boar Meat;1;113;80;0",
				"3712\\t'Turtle Meat;1;2408;40;0",
				"3713\\t'Soothing Spices;0;0;2381",
				"4306\\t'Silk Cloth;1;5839;10;0",
				"9000\\t'Account Token;1;113;5;0",
			})
			Q.SetMeta({})
			w.itemInfo[769] = { name = "Chunk of Boar Meat", classID = 7 }
			w.itemInfo[3712] = { name = "Turtle Meat", classID = 7 }
			w.itemInfo[3713] = { name = "Soothing Spices", classID = 7 }
			w.itemInfo[4306] = { name = "Silk Cloth", classID = 7 }
			w.itemInfo[9000] = { name = "Account Token", classID = 15, bind = 7 }
			w.onQuest(9011, { { type = "item", required = 10, text = "Turtle Meat" } })
			w.onQuest(9012, { { type = "item", required = 3, text = "Silk Cloth" } })
			w.onQuest(9013, { { type = "item", required = 4, text = "Chunk of Boar Meat" } })
			w.addItem(3712, 3)

			local quotes = { [3712] = 210, [3713] = 165, [4306] = 195, [9000] = 500, [769] = 35 }
			Auctionator = { API = { v1 = {
				GetAuctionPriceByItemID = function(_, id) return quotes[id] end,
				MultiSearchAdvanced = function(caller, terms) emit({ caller = caller, search = terms[1] }) end,
			} } }
			ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
			ns.RegisterGuide({
				id = "test/auction-objectives", pack = "test", title = "Auction Objectives", minLevel = 1, maxLevel = 60,
				steps = {
					{ title = "Cook supper", goals = { { t = "complete", quest = 9011, title = "Materials for supper" } } },
					{ title = "Deliver the cloth", goals = { { t = "turnin", quest = 9012, title = "Cloth delivery" } } },
				},
			})
			E.SetGuide("test/auction-objectives")
			stub.advance(2)

			local rows = {}
			for _, e in ipairs(AB.List("guide")) do rows[#rows + 1] = { e.item, e.need } end
			emit(rows)
			local guideRow
			for _, row in ipairs(GF.rows) do
				if row:IsShown() and row.psGoal and row.psGoal.quest == 9011 then guideRow = row end
			end
			assert(guideRow and guideRow.Sub:IsShown(), "complete goal's subline is visible")
			emit(guideRow.Sub:GetText())
			emit(AU.CanBuyGoal({ t = "turnin", quest = 9012, status = "active" }))
			emit(AU.CanBuyGoal({ t = "kill", quest = 9011, status = "active" }))

			guideRow:Click("RightButton")
			for _, row in ipairs(PolestarMenu.rows) do
				if row:IsShown() and row.Text:GetText() == "Auction house buys" then row:Click(); break end
			end
			local f = assert(PolestarAuctionBuys)
			local function visibleRows()
				local out = {}
				for i, r in ipairs(f.rows) do if r:IsVisible() then out[#out + 1] = r.Title:GetText() end end
				return out
			end
			emit({ shown = f:IsVisible(), rows = visibleRows(), total = f.Total:GetText() })

			AuctionFrame = CreateFrame("Frame", "AuctionFrame", UIParent)
			stub.fire("AUCTION_HOUSE_SHOW")
			stub.advance(0.5)
			local _, dock = f:GetPoint()
			emit({ docked = dock == AuctionFrame, search = f.rows[1].Search:IsVisible(), go = f.Go:IsShown() })
			f.rows[1].Search:Click()

			Auctionator = nil
			AU.Layout()
			emit({ shown = f:IsVisible(), search = f.rows[1].Search:IsShown() })
			AuctionFrame:Hide()
			stub.fire("AUCTION_HOUSE_CLOSED")
			emit(f:IsShown())

			AuctionHouseFrame = CreateFrame("Frame", "AuctionHouseFrame", UIParent)
			function AuctionHouseFrame:SelectBrowseResult(result) emit({ native = result.itemKey.itemID }) end
			AuctionHouseFrameMixin = { Event = { CommoditiesQuantitySelectionChanged = "quantity" } }
			function AuctionHouseFrame:TriggerEvent(event, count) emit({ event = event, count = count }) end
			C_AuctionHouse = {
				MakeItemKey = function(id) return { itemID = id } end,
				GetItemKeyInfo = function() return {} end,
				GetNumCommoditySearchResults = function() return 1 end,
				GetCommoditySearchResultInfo = function() return { unitPrice = 200, quantity = 10 } end,
			}
			stub.fire("AUCTION_HOUSE_SHOW")
			stub.advance(0.5)
			local _, modernDock = f:GetPoint()
			emit({ docked = modernDock == AuctionHouseFrame, search = f.rows[1].Search:IsVisible() })
			f.rows[1].Search:Click()
			stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 3712)
			stub.advance(0.5)

			C_PlayerInfo = C_PlayerInfo or {}
			C_PlayerInfo.IsSelfFoundActive = function() return true end
			AB.Changed()
			AU.Show()
			emit({ rows = visibleRows(), hint = f.Hint:GetText() })
		`,
	});

	assert.deepEqual(emitted, [
		[[3712, 7], [4306, 3]],
		'Optional: buy at the auction house (/polestar ah)',
		true,
		false,
		{ shown: true, rows: ['7 Turtle Meat', '3 Silk Cloth'], total: 'Estimated total for remaining quest items: 20s 55c' },
		{ docked: true, search: true, go: false },
		{ caller: 'Polestar', search: { searchString: 'Turtle Meat', isExact: true, quantity: 7 } },
		{ shown: true, search: false },
		false,
		{ docked: true, search: true },
		{ native: 3712 },
		{ event: 'quantity', count: 7 },
		{ rows: {}, hint: 'The auction house is unavailable to Self-Found characters.' },
	]);
});


test('current-guide-only buys follow guide switches while Caught! stays in the quest log', () => {
	runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q, AU = ns.Engine, ns.QuestDB, ns.UI.AuctionBuys
			Q.AddChunk("quests", 4449, 4449, "\\n4449\\t'Caught!;48;1;;;;;;;;;{2,4306,15\\n")
			Q.AddChunk("items", 4306, 4306, "\\n4306\\t'Silk Cloth;1;5839;10;0\\n")
			Q.SetMeta({})
			w.itemInfo[4306] = { name = "Silk Cloth", classID = 7 }
			w.onQuest(4449, { { type = "item", required = 15, text = "Silk Cloth" } })

			ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
			assert(ns.RegisterGuide({
				id = "test/searing-gorge", pack = "test", title = "Searing Gorge", minLevel = 1, maxLevel = 60,
				steps = { { title = "The Grimesilt outhouse", goals = {
					{ t = "collect", quest = 4449, item = 4306, itemName = "Silk Cloth", count = 15, map = 1427, x = 63.9, y = 60.4 },
				} } },
			}))
			assert(ns.RegisterGuide({
				id = "test/un-goro", pack = "test", title = "Tanaris & Un'Goro Crater", minLevel = 1, maxLevel = 60,
				steps = { { title = "Enter Un'Goro", goals = { { t = "goto", map = 1449, x = 40, y = 40 } } } },
			}))
			E.SetGuide("test/un-goro")
			stub.advance(1)
			AU.Show()
			local frame = PolestarAuctionBuys
			local function showsSilk()
				local row = frame.rows[1]
				return row and row:IsVisible() and row.Title:GetText() == "15 Silk Cloth"
			end
			assert(showsSilk() and AU.MenuItem(), "the default includes open quests outside the current guide")

			ns.Set("qol.auctionBuysGuideOnly", true)
			stub.advance(0.5)
			assert(not showsSilk() and not AU.MenuItem(), "the open list and menu follow the new scope")
			assert(ns.Compat.IsOnQuest(4449), "Caught! remains in the quest log")

			AU.Hide()
			AuctionHouseFrame = CreateFrame("Frame", "AuctionHouseFrame", UIParent)
			AuctionHouseFrame:Show()
			stub.fire("AUCTION_HOUSE_SHOW")
			stub.advance(0.1)
			assert(not frame:IsShown(), "an unrelated quest alone cannot open the docked list")

			E.SetGuide("test/searing-gorge")
			stub.advance(0.5)
			assert(E.GetGuide().id == "test/searing-gorge", "Searing Gorge is active")
			assert(AU.MenuItem(), "Caught! counts toward the shopping menu in Searing Gorge")
			stub.fire("AUCTION_HOUSE_SHOW")
			stub.advance(0.1)
			assert(showsSilk(), "the docked list shows Silk Cloth in Searing Gorge")

			E.SetGuide("test/un-goro")
			stub.advance(0.5)
			assert(not showsSilk() and not AU.MenuItem(), "the docked list follows guide switches")
			ns.Set("qol.auctionBuysGuideOnly", false)
			stub.advance(0.5)
			assert(showsSilk() and AU.MenuItem(), "turning off the setting restores quest-log buys")
		`,
	});
});

test('optional goals and optional-only quests stay out across collect, complete, turn-in and log paths', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'], addons: ['Polestar'], login: true,
		script: `
			local ns, w = Polestar, stub.world
			local AB, AU, E, Q = ns.AuctionBuys, ns.UI.AuctionBuys, ns.Engine, ns.QuestDB
			w.itemInfo[4306] = { name = "Silk Cloth", classID = 7 }
			w.onQuest(9021, { { type = "item", required = 10, text = "Silk Cloth" } })
			Q.IsLoaded = function() return true end
			Q.ItemRecord = function() return { "Silk Cloth", 1, 5839, 10, 0 } end
			Q.QuestRecord = function() return { [Q.F.OBJ] = { 2, 4306, 10 } } end
			Q.HandsOver = function() return false end
			Q.GetQuestTitle = function() return "Optional delivery" end
			E.GetLiveStep = function() return 1 end
			E.Applies = function() return true end
			for _, kind in ipairs({ "collect", "complete", "turnin" }) do
				for _, stepOptional in ipairs({ false, true }) do
					local goal = { t = kind, quest = 9021, item = 4306, count = 10, optional = not stepOptional, status = "active" }
					local step = { optional = stepOptional, goals = { goal } }
					E.GetGuide = function() return { id = "test/optional", steps = { step } } end
					AB.Changed()
					assert(#AB.List("guide") == 0, kind .. ": no optional guide buy")
					assert(#AB.List("all") == 0, kind .. ": log cannot reintroduce optional-only quest")
					assert(not AU.CanBuyGoal(goal), kind .. ": no buy hint")
					assert(not AU.CheckGuide("test/optional"), kind .. ": no guide-open card")
				end
			end
			-- A quest-less required collect must not reintroduce an optional-only quest through lookahead.
			E.GetGuide = function() return { steps = { { goals = {
				{ t = "collect", item = 4306, count = 10 }, { t = "turnin", quest = 9021, optional = true },
			} } } } end
			AB.Changed()
			assert(#AB.List("guide") == 0 and #AB.List("all") == 0)
			-- A required goal for the same quest keeps it eligible; its optional collect stays out.
			E.GetGuide = function() return { steps = { { goals = {
				{ t = "accept", quest = 9021 }, { t = "collect", quest = 9021, item = 4306, count = 10, optional = true },
			} } } } end
			AB.Changed()
			assert(#AB.List("guide") == 0)
			assert(#AB.List("all") == 1, "a required quest in the log is still eligible")
			emit(true)
		`,
	});
	assert.deepEqual(emitted, [true]);
});

// A burst of bag and quest-log updates (the game sends dozens on looting, selling, moving items) refilled the guide
// window through AUCTION_BUYS_CHANGED each time, though nothing a list says had changed (#4066: the quest-log burst
// doubled in 0.4.4). Only a change to what a list says is announced.
test('a bag update that changes nothing the lists say announces nothing; a count that changes still does', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'], addons: ['Polestar'], login: true,
		script: `
			local ns, w = Polestar, stub.world
			local AB, AU, E, Q = ns.AuctionBuys, ns.UI.AuctionBuys, ns.Engine, ns.QuestDB
			w.itemInfo[3712] = { name = "Turtle Meat", classID = 7, subclassID = 8 }
			w.itemInfo[2589] = { name = "Linen Cloth", classID = 7 }
			local goal = { t = "collect", quest = 555, item = 3712, count = 10, status = "active" }
			Q.IsLoaded = function() return true end
			Q.ItemRecord = function(id) return id == 3712 and { "Turtle Meat", 1, 2408, 40, 0 } or nil end
			Q.HandsOver = function() return false end
			Q.GetQuestTitle = function() return "Soothing Turtle Bisque" end
			E.GetGuide = function() return { id = "test/burst", steps = { { goals = { goal } } } } end
			E.GetLiveStep = function() return 1 end
			E.Applies = function() return true end
			local fired = 0
			ns.On("AUCTION_BUYS_CHANGED", function() fired = fired + 1 end)
			AB.Changed()
			stub.advance(0.5)
			local function need() local l = AB.List("guide"); return l[1] and l[1].need or 0 end
			local out = { first = fired, need = need(), canBuy = AU.CanBuyGoal(goal) }
			fired = 0
			for _ = 1, 3 do
				for i = 1, 20 do
					stub.fire("QUEST_LOG_UPDATE")
					stub.fire("BAG_UPDATE", i % 5)
				end
				stub.fire("BAG_UPDATE_DELAYED")
				stub.advance(0.5)
			end
			w.addItem(2589, 4) -- an item no list asks for
			stub.advance(0.5)
			out.idle, out.idleNeed = fired, need()
			fired = 0
			w.addItem(3712, 3) -- one the list asks for
			stub.advance(0.5)
			out.bought, out.boughtNeed = fired, need()
			emit(out)
		`,
	});
	assert.deepEqual(emitted, [{ first: 1, need: 10, canBuy: true, idle: 0, idleNeed: 10, bought: 1, boughtNeed: 7 }]);
});

// Each step change judged the lists again and refilled the guide window 0.2 s later, though a step change mostly
// leaves them as they were (#4082: about 6 ms a step on the Barrens playthrough, for nothing). AUCTION_BUYS_CHANGED
// still fires (the town reminder looks again), with `same` when every list handed out reads the same; the window
// refills only without it, and does when a list changed in the burst.
test('a step change that leaves the lists as they were says so, and the guide window keeps its card', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q, U = ns.Engine, ns.QuestDB, ns.UI
			local AB, GF = ns.AuctionBuys, U.GuideFrame
			Q.AddChunk("quests", 9011, 9011, "\\n9011\\t'Materials for supper;30;1;;;;;;;;;{2,3712,10\\n")
			Q.AddChunk("items", 3712, 3712, "\\n3712\\t'Turtle Meat;1;2408;40;0\\n")
			Q.SetMeta({})
			w.itemInfo[3712] = { name = "Turtle Meat", classID = 7 }
			w.onQuest(9011, { { type = "item", required = 10, text = "Turtle Meat" } })
			ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
			ns.RegisterGuide({
				id = "test/auction-steps", pack = "test", title = "Auction Steps", minLevel = 1, maxLevel = 60,
				steps = {
					{ title = "Look around", goals = { { t = "goto", map = 1411, x = 50, y = 50, text = "Look around" } } },
					{ title = "Look again", goals = { { t = "goto", map = 1411, x = 51, y = 51, text = "Look again" } } },
					{ title = "Look once more", goals = { { t = "goto", map = 1411, x = 52, y = 52, text = "Look once more" } } },
					{ title = "Look a last time", goals = { { t = "goto", map = 1411, x = 53, y = 53, text = "Look a last time" } } },
					{ title = "Cook supper", goals = { { t = "complete", quest = 9011, title = "Materials for supper" } } },
				},
			})
			E.SetGuide("test/auction-steps")
			stub.advance(4)
			local fired, refills = {}, 0
			ns.On("AUCTION_BUYS_CHANGED", function(arrived, same) fired[#fired + 1] = { arrived = arrived, same = same or false } end)
			local refill = GF.Refill
			GF.Refill = function(...) refills = refills + 1; return refill(...) end
			local function need() local l = AB.List("guide"); return l[1] and l[1].need or 0 end
			local out = { need = need(), step = E.GetStepIndex() }
			-- A reader asks for the list after the step change (as a row that can be bought does).
			E.Skip()
			need()
			stub.advance(0.5)
			out.moved = { step = E.GetStepIndex(), need = need(), fired = fired, refills = refills }
			fired, refills = {}, 0
			E.Skip()
			need()
			w.addItem(3712, 4) -- in the same burst: the list reads otherwise
			stub.fire("BAG_UPDATE_DELAYED")
			stub.advance(0.5)
			out.bought = { step = E.GetStepIndex(), need = need(), fired = fired, refills = refills }
			-- No reader since the change: the lists are not judged again only to compare, the window refills.
			fired, refills = {}, 0
			E.Skip()
			stub.advance(0.5)
			out.unread = { step = E.GetStepIndex(), fired = fired, refills = refills }
			emit(out)
		`,
	});
	assert.deepEqual(emitted, [{
		need: 10, step: 1,
		moved: { step: 2, need: 10, fired: [{ arrived: false, same: true }], refills: 0 },
		bought: { step: 3, need: 6, fired: [{ arrived: false, same: false }], refills: 1 },
		unread: { step: 4, fired: [{ arrived: false, same: false }], refills: 1 },
	}]);
});
