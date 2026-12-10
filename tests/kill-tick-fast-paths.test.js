'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Parity and fast-path tests for kill/loot ticks across Engine (progressSlice,
// KeptItems, hereBuild), QoL/BagGlow, QoL/Buttons, and Quests/AuctionBuys.

const FIND_OWN = `
local function findOwn(E)
	for _, fn in pairs(E) do
		if type(fn) == "function" then
			for i = 1, 255 do
				local n, v = debug.getupvalue(fn, i)
				if not n then break end
				if n == "Own" and type(v) == "table" then return v end
			end
		end
	end
end
`;

test('Engine progressSlice, KeptItems, and BagGlow skip full-guide rescans on kill ticks and keep parity on structural changes', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q, BG = ns.Engine, ns.QuestDB, ns.QoL.BagGlow
			${FIND_OWN}
			local Own = assert(findOwn(E))

			Q.AddChunk("quests", 9101, 9105,
				"\\n9101\\t'Hunt;15;1;;;;;;;;;\\n" ..
				"9102\\t'Gather;15;1;;;;;;;;;{2,3102,5\\n" ..
				"9103\\t'Split;15;1;;;;;;;;;\\n" ..
				"9104\\t'Later;15;1;;;;;;;;;{2,3104,2\\n" ..
				"9105\\t'EarlyKeep;15;1;;;;;;;;;{2,3105,3\\n")
			Q.AddChunk("items", 3102, 3105,
				"\\n3102\\t'Beak;1;5101;50;0\\n3104\\t'Claw;1;5102;50;0\\n3105\\t'Fang;1;5103;50;0\\n")
			Q.SetMeta({})

			assert(ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" }))
			local steps = {
				{ title = "Early collect", goals = { { t = "collect", quest = 9105, oi = 1, item = 3105, itemName = "Fang", count = 3 } } },
				{ title = "Live step", goals = {
					{ t = "kill", quest = 9101, oi = 1, target = "Plainstrider", npc = 5101, npcName = "Plainstrider", count = 10 },
					{ t = "collect", quest = 9102, oi = 1, item = 3102, itemName = "Beak", count = 5 },
				} },
				{ title = "Split upto", goals = { { t = "kill", quest = 9103, oi = 1, target = "Raptor", npc = 5102, npcName = "Raptor", count = 10, upto = 3 } } },
				{ title = "Later collect", goals = { { t = "collect", item = 3104, itemName = "Claw", count = 2 } } },
				{ title = "When has", when = { { k = "has", item = 3199, n = 1 } }, goals = { { t = "use", item = 3198, itemName = "Trinket", text = "Use trinket" } } },
				{ title = "Turn in early", goals = { { t = "turnin", quest = 9105, title = "EarlyKeep" } } },
			}
			assert(ns.RegisterGuide({ id = "test/kill-prog", pack = "test", title = "Kill Prog", minLevel = 1, maxLevel = 60, steps = steps }))

			w.onQuest(9105, { { type = "item", required = 3, fulfilled = 3, text = "Fang" } }, "EarlyKeep")
			w.onQuest(9101, { { type = "monster", required = 10, text = "Plainstrider slain" } }, "Hunt")
			w.onQuest(9102, { { type = "item", required = 5, text = "Beak" } }, "Gather")
			w.onQuest(9103, { { type = "monster", required = 10, text = "Raptor slain" } }, "Split")
			ns.Set("qol.bagGlow", true)

			assert(E.SetGuide("test/kill-prog"))
			stub.fire("QUEST_LOG_UPDATE")
			stub.advance(2)

			-- Prime progress and kept caches.
			local d0, t0 = E.GetProgress()
			local k0 = E.KeptItems()
			BG.Refresh()

			local slices, origSlice = 0, Own.progressSlice
			Own.progressSlice = function(...) slices = slices + 1; return origSlice(...) end
			local bgRedraws, origRedraw = 0, BG.Redraw
			BG.Redraw = function(...) bgRedraws = bgRedraws + 1; return origRedraw(...) end

			-- 1) Plain kill ticks on live step: 0 progress slices, identical KeptItems ref, 0 BagGlow redraws.
			for i = 1, 5 do
				w.progress(9101, 1, i)
				w.setXP(100 * i, 10000)
				stub.advance(0.6)
			end
			local soonD, soonT = E.ProgressSoon(function() end)
			local kAfterKills = E.KeptItems()
			local killSameRef = (kAfterKills == k0)
			local killSlices, killRedraws = slices, bgRedraws

			-- 2) Non-finishing loot of current step's item (3102, not on any later step): 0 slices, same KeptItems ref.
			w.addItem(3102, 1)
			w.progress(9102, 1, 1)
			stub.advance(0.6)
			-- First bag tick seeds bagSnap; second bag tick hits fast path.
			slices, bgRedraws = 0, 0
			local kBeforeLoot2 = E.KeptItems()
			w.addItem(3102, 1)
			w.progress(9102, 1, 2)
			stub.advance(0.6)
			local loot2SameRef = (E.KeptItems() == kBeforeLoot2)
			local loot2Slices, loot2Redraws = slices, bgRedraws

			-- 3) Partial upto threshold crossed on later step 3 (quest 9103: 0 -> 3): progress MUST update!
			w.progress(9103, 1, 3)
			stub.advance(0.6)
			local dAfterUpto, tAfterUpto = E.GetProgress()

			-- 4) Looting untied item 3104 needed by later step 4: progress MUST update!
			w.addItem(3104, 2)
			stub.advance(0.6)
			local dAfterLaterLoot, tAfterLaterLoot = E.GetProgress()

			-- 5) Looting when-has item 3199: KeptItems MUST include 3198 now!
			local had3198Before = E.KeptItems()[3198] ~= nil
			w.addItem(3199, 1)
			stub.advance(0.6)
			local had3198After = E.KeptItems()[3198] ~= nil

			-- 6) Turning in early quest 9105: KeptItems MUST drop 3105!
			local had3105Before = E.KeptItems()[3105] ~= nil
			w.turnIn(9105)
			stub.advance(0.6)
			local had3105After = E.KeptItems()[3105] ~= nil
			local freshD, freshT = Own.countProgress(1, #steps, Own.numbersOf(E.GetGuide()).hidden)
			local cachedD, cachedT = E.GetProgress()

			emit({
				d0 = d0, t0 = t0,
				soon = { soonD, soonT },
				killSameRef = killSameRef, killSlices = killSlices, killRedraws = killRedraws,
				loot2SameRef = loot2SameRef, loot2Slices = loot2Slices, loot2Redraws = loot2Redraws,
				dAfterUpto = dAfterUpto, tAfterUpto = tAfterUpto,
				dAfterLaterLoot = dAfterLaterLoot, tAfterLaterLoot = tAfterLaterLoot,
				had3198Before = had3198Before, had3198After = had3198After,
				had3105Before = had3105Before, had3105After = had3105After,
				parity = (cachedD == freshD and cachedT == freshT),
			})
		`,
	});

	assert.deepEqual(emitted, [{
		d0: 1, t0: 6,
		soon: [1, 6],
		killSameRef: true, killSlices: 0, killRedraws: 0,
		loot2SameRef: true, loot2Slices: 0, loot2Redraws: 0,
		dAfterUpto: 2, tAfterUpto: 6,
		dAfterLaterLoot: 3, tAfterLaterLoot: 6,
		had3198Before: false, had3198After: true,
		had3105Before: true, had3105After: false,
		parity: true,
	}]);
});

test('Engine hereBuild skips current-step kill ticks but rebuilds on while-here kills, item loot, accept, abandon, and turn-in', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q = ns.Engine, ns.QuestDB
			${FIND_OWN}
			local Own = assert(findOwn(E))

			Q.AddChunk("quests", 9201, 9203,
				"\\n9201\\t'Current;15;1;;;;;;;;;\\n9202\\t'Future;15;1;;;;;;;;;\\n9203\\t'Third;15;1;;;;;;;;;{2,3203,5\\n")
			Q.AddChunk("items", 3203, 3203, "\\n3203\\t'Tooth;1;5203;50;0\\n")
			Q.AddChunk("npcs", 5201, 5203,
				"\\n5201\\t'CurrentMob;1411,4500,5000\\n5202\\t'FutureMob;1411,4510,5010\\n5203\\t'ThirdMob;1411,4520,5020\\n")
			Q.SetMeta({})

			assert(ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" }))
			local steps = {
				{ title = "Current", goals = {
					{ t = "kill", quest = 9201, oi = 1, target = "CurrentMob", npc = 5201, npcName = "CurrentMob", count = 10, map = 1411, x = 45, y = 50 },
					{ t = "collect", quest = 9203, oi = 1, item = 3203, itemName = "Tooth", count = 5, map = 1411, x = 45, y = 50 },
				} },
				{ title = "Future", goals = {
					{ t = "kill", quest = 9202, oi = 1, target = "FutureMob", npc = 5202, npcName = "FutureMob", count = 5, map = 1411, x = 45.1, y = 50.1 },
				} },
				{ title = "Turnin", goals = {
					{ t = "turnin", quest = 9202, title = "Future", npc = 5202, npcName = "FutureMob", map = 1411, x = 45.1, y = 50.1 },
				} },
			}
			assert(ns.RegisterGuide({ id = "test/here-skip", pack = "test", title = "Here Skip", minLevel = 1, maxLevel = 60, steps = steps }))
			w.addMap(1411, { name = "Durotar", c = 1, left = 1500, right = -1500, top = 500, bottom = -1500 })
			w.setLevel(15)
			w.onQuest(9201, { { type = "monster", required = 10, text = "CurrentMob slain" } }, "Current")
			w.onQuest(9202, { { type = "monster", required = 5, text = "FutureMob slain" } }, "Future")
			w.onQuest(9203, { { type = "item", required = 5, text = "Tooth" } }, "Third")
			w.moveTo(1411, 45, 50)
			w.setZone("Durotar", "Razor Hill")
			ns.Set("behavior.whileHere", true)

			assert(E.SetGuide("test/here-skip"))
			stub.fire("QUEST_LOG_UPDATE")
			stub.advance(2)

			local builds, origBuild = 0, Own.hereBuild
			Own.hereBuild = function(...) builds = builds + 1; return origBuild(...) end

			-- 1) Current-step kill ticks (9201 is not in hereAll): 0 hereBuild calls!
			for i = 1, 4 do
				w.progress(9201, 1, i)
				stub.advance(0.6)
			end
			local onCurrentKill = builds

			-- 2) While-you're-here candidate kill tick (9202 IS in hereAll): MUST rebuild & update e.left!
			builds = 0
			w.progress(9202, 1, 1)
			stub.advance(0.6)
			local onHereKill = builds
			local hereLeft
			for i = 1, Own.hereAllN do
				if Own.hereAll[i].goal.quest == 9202 then hereLeft = Own.hereAll[i].left end
			end

			-- 3) Item loot (tracked item 3203): MUST trigger hereBuild!
			builds = 0
			w.addItem(3203, 1)
			w.progress(9203, 1, 1)
			stub.advance(0.6)
			local onLoot = builds

			-- 4) Quest accept, abandon, turn-in: ALL MUST trigger hereBuild!
			builds = 0
			w.accept(9299, { { type = "monster", required = 3 } }, "Extra")
			stub.advance(0.6)
			local onAccept = builds

			builds = 0
			w.abandon(9299)
			stub.advance(0.6)
			local onAbandon = builds

			builds = 0
			w.turnIn(9202)
			stub.advance(0.6)
			local onTurnin = builds

			emit({
				onCurrentKill = onCurrentKill,
				onHereKill = onHereKill,
				hereLeft = hereLeft,
				onLoot = onLoot,
				onAccept = onAccept,
				onAbandon = onAbandon,
				onTurnin = onTurnin,
			})
		`,
	});

	assert.deepEqual(emitted, [{
		onCurrentKill: 0,
		onHereKill: 1,
		hereLeft: 4,
		onLoot: 1,
		onAccept: 1,
		onAbandon: 1,
		onTurnin: 1,
	}]);
});

test('QoL/Buttons fast path skips TargetNames on count-only ticks and falls back on usable item loot or goal completion', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q, B = ns.Engine, ns.QuestDB, ns.QoL.Buttons

			Q.AddChunk("quests", 9301, 9302,
				"\\n9301\\t'KillStep;15;1;;;;;;;;;\\n9302\\t'CollectStep;15;1;;;;;;;;;{2,3302,5\\n")
			Q.AddChunk("items", 3302, 3302, "\\n3302\\t'Beak;1;5302;50;0\\n")
			Q.AddChunk("npcs", 5301, 5302,
				"\\n5301\\t'Alpha Mob;1413,4500,5000\\n5302\\t'Beta Mob;1413,4510,5010\\n")
			Q.SetMeta({})
			w.itemInfo[3302] = { name = "Beak", classID = 12 }
			w.itemInfo[3399] = { name = "Quest Horn", classID = 12, spell = 12345 }

			assert(ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" }))
			assert(ns.RegisterGuide({ id = "test/btn-fast", pack = "test", title = "Btn Fast", minLevel = 1, maxLevel = 60, steps = {
				{ title = "Step 1", goals = {
					{ t = "kill", quest = 9301, oi = 1, target = "Alpha Mob", npc = 5301, npcName = "Alpha Mob", count = 5, map = 1413, x = 45, y = 50 },
					{ t = "collect", quest = 9302, oi = 1, item = 3302, itemName = "Beak", count = 5, map = 1413, x = 45.1, y = 50.1,
						fromNpcs = { { npc = 5302, name = "Beta Mob" } } },
					{ t = "use", item = 3399, itemName = "Quest Horn", text = "Blow the Quest Horn" },
				} },
			} }))

			w.onQuest(9301, { { type = "monster", required = 5, text = "Alpha Mob slain" } }, "KillStep")
			w.onQuest(9302, { { type = "item", required = 5, text = "Beak" } }, "CollectStep")
			w.moveTo(1413, 45, 50)
			ns.Set("qol.targetButton", true)
			ns.Set("qol.itemButton", true)

			assert(E.SetGuide("test/btn-fast"))
			stub.fire("QUEST_LOG_UPDATE")
			stub.advance(2)

			local targetCalls, stepActionCalls = 0, 0
			local origTN = B.TargetNames
			B.TargetNames = function(...) targetCalls = targetCalls + 1; return origTN(...) end
			local origSA = B.StepAction
			B.StepAction = function(...) stepActionCalls = stepActionCalls + 1; return origSA(...) end

			-- 1) Kill ticks (unfinished): 0 TargetNames / StepAction calls, progress updates!
			for i = 1, 3 do
				w.progress(9301, 1, i)
				stub.advance(0.6)
			end
			local pKill = B.TargetInfo("Alpha Mob") and B.TargetInfo("Alpha Mob").progress
			local killTN, killSA = targetCalls, stepActionCalls

			-- 2) Non-usable quest-item loot (unfinished collect): 0 TargetNames / StepAction calls, progress updates!
			targetCalls, stepActionCalls = 0, 0
			w.addItem(3302, 2)
			w.progress(9302, 1, 2)
			stub.advance(0.6)
			local pLoot = B.TargetInfo("Beta Mob") and B.TargetInfo("Beta Mob").progress
			local lootTN, lootSA = targetCalls, stepActionCalls

			-- 3) Usable quest item looted (3399): MUST take full path and update PolestarQuestItemButton!
			targetCalls, stepActionCalls = 0, 0
			w.addItem(3399, 1)
			stub.advance(0.6)
			local usableTN = targetCalls
			local itemBtnID = PolestarQuestItemButton and PolestarQuestItemButton.itemID or false

			-- 4) Finishing one goal (Alpha Mob 5/5) while CollectStep is still open: MUST take full path and drop Alpha Mob!
			targetCalls, stepActionCalls = 0, 0
			w.progress(9301, 1, 5)
			stub.advance(0.6)
			local finishTN = targetCalls
			local alphaStillThere = B.TargetInfo("Alpha Mob") ~= nil
			local betaStillThere = B.TargetInfo("Beta Mob") ~= nil

			emit({
				killTN = killTN, killSA = killSA,
				killCur = pKill and pKill.cur or false, killMax = pKill and pKill.max or false,
				lootTN = lootTN, lootSA = lootSA,
				lootCur = pLoot and pLoot.cur or false, lootMax = pLoot and pLoot.max or false,
				usableTookFull = usableTN > 0, itemBtnID = itemBtnID,
				finishTookFull = finishTN > 0, alphaStillThere = alphaStillThere, betaStillThere = betaStillThere,
			})
		`,
	});

	assert.deepEqual(emitted, [{
		killTN: 0, killSA: 0,
		killCur: 3, killMax: 5,
		lootTN: 0, lootSA: 0,
		lootCur: 2, lootMax: 5,
		usableTookFull: true, itemBtnID: 3399,
		finishTookFull: true, alphaStillThere: false, betaStillThere: true,
	}]);
});

test('AuctionBuys suppresses AUCTION_BUYS_CHANGED on step changes with no read list and still fires on quest accept or arrival', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
			local ns, w = Polestar, stub.world
			local E, Q, U = ns.Engine, ns.QuestDB, ns.UI
			local AB, GF = ns.AuctionBuys, U.GuideFrame
			Q.SetMeta({})
			assert(ns.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" }))
			assert(ns.RegisterGuide({ id = "test/ab-quiet", pack = "test", title = "AB Quiet", minLevel = 1, maxLevel = 60, steps = {
				{ title = "S1", goals = { { t = "accept", quest = 9401, title = "Q1" } } },
				{ title = "S2", goals = { { t = "accept", quest = 9402, title = "Q2" } } },
				{ title = "S3", goals = { { t = "accept", quest = 9403, title = "Q3" } } },
				{ title = "S4", goals = { { t = "accept", quest = 9404, title = "Q4" } } },
			} }))
			assert(E.SetGuide("test/ab-quiet"))
			stub.fire("QUEST_LOG_UPDATE")
			stub.advance(4)

			local fired, refills = 0, 0
			ns.On("AUCTION_BUYS_CHANGED", function() fired = fired + 1 end)
			local origRefill = GF.Refill
			GF.Refill = function(...) refills = refills + 1; return origRefill(...) end

			-- Step skips with no read auction list: 0 AUCTION_BUYS_CHANGED fires, 0 refills!
			E.Skip(); stub.advance(0.6)
			E.Skip(); stub.advance(0.6)
			local onSkips = { fired = fired, refills = refills }

			-- Explicit quest accept still notifies when no list was read before.
			fired, refills = 0, 0
			w.accept(9405, {}, "Q5")
			stub.advance(0.6)
			local onAccept = { fired = fired }

			emit({ onSkips = onSkips, onAccept = onAccept })
		`,
	});

	assert.deepEqual(emitted, [{
		onSkips: { fired: 0, refills: 0 },
		onAccept: { fired: 1 },
	}]);
});
