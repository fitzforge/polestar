'use strict';
// Lite Mode vs Full Mode: core gating across QoL/alerts/automation/extras,
// adaptive first-launch Install wizard (UI/Welcome.lua + UI/Mode.lua),
// trimmed Settings window (Polestar_Options), and slash commands.
// Against the real addon modules and the fakes of tests/lua/stub_ui.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = [
	'Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml',
	'Gear/Gear.xml', 'Maps/Maps.xml', 'QoL/QoL.xml', 'Lookup/Lookup.xml',
	'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Talents/Talents.xml',
	'Alts/Alts.xml',
];

function run(script, saved) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: saved ? { Polestar: saved } : undefined,
		addons: [{ name: 'Polestar', files: ALL }],
		script: `uistub.install()
			stub.login()
			${script}`,
	}).emitted;
}

test('defaults to Full Mode, switches cleanly via API and slash commands, and preserves underlying settings', () => {
	const [out] = run(`
		Polestar.Set("qol.sellJunk", false)
		Polestar.Set("qol.oldRanks", true)
		Polestar.Set("behavior.autoAccept", true)
		local flips = {}
		Polestar.On("MODE_CHANGED", function(lite) flips[#flips + 1] = lite end)

		local startFull = not Polestar.LiteMode() and Polestar.Mode() == "full"
		Polestar.RunCommand("lite")
		local inLite = Polestar.LiteMode() and Polestar.Mode() == "lite"
		local qolOffInLite = not Polestar.QoL.On("oldRanks") and not Polestar.QoL.On("levelUpSpells")
			and not Polestar.QoL.On("targetButton") and not Polestar.QoL.On("itemButton")
			and not Polestar.QoL.On("ridingReminder") and not Polestar.QoL.On("trainerPanel")
			and not Polestar.QoL.On("rewardHighlight") and not Polestar.QoL.On("wearOffer")

		Polestar.RunCommand("full")
		local backFull = not Polestar.LiteMode() and Polestar.Mode() == "full"
		local preserved = Polestar.Get("qol.sellJunk") == false
			and Polestar.Get("qol.oldRanks") == true
			and Polestar.Get("behavior.autoAccept") == true
			and Polestar.QoL.On("oldRanks") == true

		emit({ startFull = startFull, inLite = inLite, qolOffInLite = qolOffInLite,
			backFull = backFull, preserved = preserved, flips = flips })
	`);
	assert.equal(out.startFull, true);
	assert.equal(out.inLite, true);
	assert.equal(out.qolOffInLite, true);
	assert.equal(out.backFull, true);
	assert.equal(out.preserved, true);
	assert.deepEqual(out.flips, [true, false]);
});

test('Lite Mode gates automation, hooks, gear, questdb, group finder, rares, talents, alts, dungeons, arcade and toasts', () => {
	const [out] = run(`
		local hookRan = false
		Polestar.Hooks.ItemLines("liteTest", function() hookRan = true end)
		Polestar.SetLiteMode(true)
		Polestar.Hooks.OnItemTooltip(GameTooltip, { id = 1234 })

		local cardShown = Polestar.UI.ClassToast.ShowCard({
			head = "TEST", title = "Should not show", quiet = true,
		})
		local gfMenu = Polestar.GroupFinder.MenuItems()
		local freeMenu = Polestar.Free.MenuItems()
		local rowItem = Polestar.UI.RowItems.Of({ t = "use", item = 900, status = "active" })

		emit({
			hookRan = hookRan,
			gear = Polestar.Gear.IsEnabled(),
			questDBWanted = Polestar.QuestDB.IsWanted(),
			questDBEnabled = Polestar.QuestDB.IsEnabled(),
			gfMenuCount = #gfMenu,
			freeMenuCount = #freeMenu,
			rares = Polestar.Rares.Get("enabled"),
			talents = Polestar.Talents.Get("enabled"),
			alts = Polestar.Alts.Enabled(),
			dungeons = Polestar.Dungeons.IsEnabled(),
			arcade = Polestar.Arcade.MenuGame() ~= nil,
			cardShown = cardShown,
			rowItem = rowItem ~= nil,
			buttonsShown = Polestar.QoL.Buttons.Shown(),
		})
	`);
	assert.equal(out.hookRan, false, 'tooltip hooks do not run in Lite Mode');
	assert.equal(out.gear, false, 'Gear advice disabled in Lite Mode');
	assert.equal(out.questDBWanted, false, 'QuestDB not wanted in Lite Mode');
	assert.equal(out.questDBEnabled, false, 'QuestDB not enabled in Lite Mode');
	assert.equal(out.gfMenuCount, 0, 'Group Finder hidden from menu');
	assert.equal(out.freeMenuCount, 0, 'Free mode hidden from menu');
	assert.equal(out.rares, false, 'Rares disabled in Lite Mode');
	assert.equal(out.talents, false, 'Talents disabled in Lite Mode');
	assert.equal(out.alts, false, 'Alts disabled in Lite Mode');
	assert.equal(out.dungeons, false, 'Dungeons disabled in Lite Mode');
	assert.equal(out.arcade, false, 'Arcade hidden from menu in Lite Mode');
	assert.equal(out.cardShown, false, 'ClassToast/heads-up cards blocked in Lite Mode');
	assert.equal(out.rowItem, false, 'Row item buttons disabled in Lite Mode');
	assert.equal(out.buttonsShown, false, 'QoL action buttons hidden in Lite Mode');
});

test('Lite Mode strips Picker hub sections, GuideFrame header buttons and QuickSettings QoL rows', () => {
	const [out] = run(`
		local P = Polestar.UI.Picker
		local fullRail = #P.RailItems()
		Polestar.SetLiteMode(true)
		local liteRail = P.RailItems()
		P.ShowSection("Lookup")
		local activeAfterLookup = P.Section()

		-- GuideFrame header buttons
		local GF = Polestar.UI.GuideFrame
		GF.ApplyHeader()
		local nav = GF.menuButton:GetParent()
		local headerHidden = not nav.Lookup:IsShown() and not nav.Nearby:IsShown() and not nav.HandIn:IsShown()

		-- QuickSettings hides autoAccept, autoTurnin, compactParty in Lite Mode
		local QS = Polestar.UI.QuickSettings
		QS.Show()
		local qsPop = PolestarQuickSettings
		local qsAuto = qsPop.rows["behavior.autoAccept"]:IsShown()
		local qsTurnin = qsPop.rows["behavior.autoTurnin"]:IsShown()
		local qsParty = qsPop.rows["ui.compactParty"]:IsShown()
		local qsArrow = qsPop.rows["nav.arrow"]:IsShown()
		local qsRoute = qsPop.rows["nav.routeLines"]:IsShown()
		QS.Hide()

		emit({
			fullRail = fullRail,
			liteRailCount = #liteRail,
			liteRailFirst = liteRail[1] and liteRail[1].key,
			activeAfterLookup = activeAfterLookup,
			headerHidden = headerHidden,
			qsAuto = qsAuto, qsTurnin = qsTurnin, qsParty = qsParty,
			qsArrow = qsArrow, qsRoute = qsRoute,
		})
	`);
	assert.ok(out.fullRail > 1, 'Full Mode has extra hub sections');
	assert.equal(out.liteRailCount, 1, 'Lite Mode keeps only Guides in the hub rail');
	assert.equal(out.liteRailFirst, 'Guides');
	assert.equal(out.activeAfterLookup, 'Guides', 'ShowSection redirects to Guides in Lite Mode');
	assert.equal(out.headerHidden, true, 'Lookup, Nearby and HandIn header buttons hidden in Lite Mode');
	assert.equal(out.qsAuto, false, 'autoAccept hidden in QuickSettings');
	assert.equal(out.qsTurnin, false, 'autoTurnin hidden in QuickSettings');
	assert.equal(out.qsParty, false, 'compactParty hidden in QuickSettings');
	assert.equal(out.qsArrow, true, 'Arrow toggle stays in QuickSettings');
	assert.equal(out.qsRoute, true, 'Route lines toggle stays in QuickSettings');
});

test('first-launch Install offers Full Polestar vs Polestar Lite and trims Lite to Setup -> Pathing -> Look & layout -> Start', () => {
	const [out] = run(`
		local Wel = Polestar.UI.Welcome
		Wel.Show("mode")
		local keyFull, atFull, countFull = Wel.Page()
		local picker = Wel.frame.ModePicker
		local cardTitles = { picker.Cards[1].Title:GetText(), picker.Cards[2].Title:GetText() }
		-- Click Polestar Lite card (second card): trims to 4 pages, Continue > moves to Pathing.
		picker.Cards[2]:Click("LeftButton")
		local modeAfterClick = Polestar.Mode()
		local keyLite, atLite, countLite = Wel.Page()
		Wel.frame.Next:Click()
		local routeKey, routeAt, routeCount, routeTitle = Wel.Page()
		Wel.frame.Next:Click()
		local lookKey, lookAt, lookCount, lookTitle = Wel.Page()

		-- Step forward from Look & layout -> Start (finish)
		Wel.frame.Next:Click()
		local finishKey, finishAt, finishCount = Wel.Page()

		-- Switch back to Full Polestar: full 6-step install returns
		Wel.Show("mode")
		picker.Cards[1]:Click("LeftButton")
		local _, _, countRestored = Wel.Page()
		Wel.frame.Next:Click()
		local afterFullKey = Wel.Page()
		Wel.Hide()

		emit({
			cardTitles = cardTitles,
			keyFull = keyFull, atFull = atFull, countFull = countFull,
			modeAfterClick = modeAfterClick,
			keyLite = keyLite, atLite = atLite, countLite = countLite,
			routeKey = routeKey, routeAt = routeAt, routeCount = routeCount, routeTitle = routeTitle,
			lookKey = lookKey, lookAt = lookAt, lookCount = lookCount, lookTitle = lookTitle,
			finishKey = finishKey, finishAt = finishAt, finishCount = finishCount,
			countRestored = countRestored, afterFullKey = afterFullKey,
		})
	`);
	assert.deepEqual(out.cardTitles, ['Full Polestar', 'Polestar Lite']);
	assert.equal(out.keyFull, 'welcome');
	assert.equal(out.atFull, 1);
	assert.equal(out.countFull, 5);
	assert.equal(out.modeAfterClick, 'lite');
	assert.equal(out.keyLite, 'welcome');
	assert.equal(out.atLite, 1);
	assert.equal(out.countLite, 4, 'Polestar Lite trims Install to 4 pages (Setup -> Pathing -> Look & layout -> Start)');
	assert.equal(out.routeKey, 'route', 'Polestar Lite goes straight to Pathing');
	assert.equal(out.routeAt, 2);
	assert.equal(out.routeCount, 4);
	assert.equal(out.routeTitle, 'Pathing');
	assert.equal(out.lookKey, 'look');
	assert.equal(out.lookAt, 3);
	assert.equal(out.lookCount, 4);
	assert.equal(out.lookTitle, 'Look & layout');
	assert.equal(out.finishKey, 'finish');
	assert.equal(out.finishAt, 4);
	assert.equal(out.finishCount, 4);
	assert.equal(out.countRestored, out.countFull, 'Switching back to Full Polestar restores all 5 steps');
	assert.equal(out.afterFullKey, 'playstyle', 'Full Polestar advances to How you level');
});

test('Settings exposes Mode on Setup > General, trims non-Lite pages/sections in Lite Mode, and restores them in Full Mode', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local UI, O, K = Polestar.UI, Polestar.UI.Options, Polestar.UI.Options.Kit
			UI.ShowOptions("mode")
			local modePage = O.page and O.page.key
			local modeRow = O.Controls("language")["ui.mode"]
			local hasModeCards = modeRow ~= nil and modeRow.psMode ~= nil and #modeRow.psMode.Cards == 2

			local function visiblePages()
				local set = {}
				for _, p in ipairs(K.pages) do
					local has = false
					if p.custom or p.empty then
						has = true
					else
						for _, t in ipairs(K.shownTabs(p)) do
							for _, s in ipairs(t.sections) do
								if K.sectionShown(s) then
									for _, c in ipairs(s.controls) do
										if K.available(c) then has = true break end
									end
									if s.toggle and K.available(s.toggle) then has = true end
								end
								if has then break end
							end
							if has then break end
						end
					end
					if has then set[p.key] = true end
				end
				return set
			end

			local fullPages = visiblePages()
			-- Click Lite Mode card inside Settings
			modeRow.psMode.Cards[2]:Click("LeftButton")
			local litePages = visiblePages()

			-- Guide page in Lite Mode has no Dynamic Questing, Level pace, or Step errands
			UI.ShowOptions("guide")
			local guideBannerLink = O.view and O.view.XLink and O.view.XLink:IsShown() and O.view.XLink.psTarget and O.view.XLink.psTarget.page
			local guideHasWhileHere = false
			for _, t in ipairs(K.shownTabs(O.page)) do
				for _, s in ipairs(t.sections) do
					if K.sectionShown(s) and (s.name == "Dynamic Questing" or s.name == "Level pace" or s.name == "Step errands") then
						guideHasWhileHere = true
					end
				end
			end

			-- Search for "lite mode" finds ui.mode
			local groups = O.Search("lite mode")
			local foundMode = false
			for _, g in ipairs(groups) do
				for _, c in ipairs(g.controls or {}) do
					if c.key == "ui.mode" then foundMode = true end
				end
			end

			-- Switch back to Full Mode via Mode card
			UI.ShowOptions("mode")
			O.Controls("language")["ui.mode"].psMode.Cards[1]:Click("LeftButton")
			local restoredPages = visiblePages()

			emit({
				modePage = modePage,
				hasModeCards = hasModeCards,
				fullHasQol = fullPages.qualityoflife == true,
				litePages = litePages,
				guideBannerLink = guideBannerLink,
				guideHasWhileHere = guideHasWhileHere,
				foundMode = foundMode,
				restoredHasQol = restoredPages.qualityoflife == true,
			})`,
	}).emitted;
	assert.equal(out.modePage, 'language', 'options mode alias opens Setup > General');
	assert.equal(out.hasModeCards, true, 'Mode choice cards rendered on Setup > General');
	assert.equal(out.fullHasQol, true);
	for (const hidden of ['questing', 'discovery', 'qualityoflife', 'groupfinder', 'groundtrail', 'alerts', 'trackers', 'buttons']) {
		assert.equal(out.litePages[hidden], undefined, `${hidden} page hidden in Lite Mode`);
	}
	for (const kept of ['guide', 'map', 'guidewindow', 'theme', 'arrow', 'mappins', 'routelines', 'language', 'sounds', 'profiles', 'about']) {
		assert.equal(out.litePages[kept], true, `${kept} page kept in Lite Mode`);
	}
	assert.equal(out.guideBannerLink, 'language', 'Guide page links to Setup > General in Lite Mode');
	assert.equal(out.guideHasWhileHere, false, 'Dynamic Questing / Level pace / Step errands hidden on Guide in Lite Mode');
	assert.equal(out.foundMode, true, 'Settings search finds ui.mode');
	assert.equal(out.restoredHasQol, true, 'Switching back to Full Mode restores Quality of Life page');
});

test('Grouped Settings layout hides Quality of Life and Group Finder groups in Lite Mode and restores them in Full Mode', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = { ui = { mode = "lite" } }, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local UI, O = Polestar.UI, Polestar.UI.Options
			local G = O.Grouped
			UI.ShowOptions()
			local function groupKeys()
				local keys = {}
				for _, it in ipairs(G.NavItems()) do
					if type(it.key) == "string" and it.key:sub(1, 2) == "b:" then keys[it.key] = true end
				end
				return keys
			end
			local liteGroups = groupKeys()
			Polestar.SetLiteMode(false)
			local fullGroups = groupKeys()
			emit({ liteGroups = liteGroups, fullGroups = fullGroups })`,
	}).emitted;
	assert.equal(out.liteGroups['b:qol'], undefined, 'Quality of Life group hidden in Lite Mode');
	assert.equal(out.liteGroups['b:groupfinder'], undefined, 'Group Finder group hidden in Lite Mode');
	assert.equal(out.liteGroups['b:guiding'], true, 'Guiding group kept in Lite Mode');
	assert.equal(out.liteGroups['b:look'], true, 'Look group kept in Lite Mode');
	assert.equal(out.liteGroups['b:setup'], true, 'Setup group kept in Lite Mode');
	assert.equal(out.fullGroups['b:qol'], true, 'Quality of Life group restored in Full Mode');
	assert.equal(out.fullGroups['b:groupfinder'], true, 'Group Finder group restored in Full Mode');
});

test('Lite Mode turns off folded Group Finder: leaves channel, hides panel, and blocks Show/Search', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_party.lua', 'stub_groupfinder.lua'],
		addons: [{ name: 'Polestar', files: [...ALL, 'GroupFinder/GroupFinder.xml'] }],
		script: `stub.login()
			stub.advance(8)
			local GF = Polestar.GroupFinder
			local ns = GF.Private
			local joinedBefore = ns.Channels.ChannelId() ~= nil
			GF.Show()
			local shownBefore = ns.UI.IsShown()

			Polestar.SetLiteMode(true)
			stub.advance(2)
			local enabledInLite = ns.Get("enabled")
			local joinedInLite = ns.Channels.ChannelId() ~= nil
			local shownAfterLite = ns.UI.IsShown()
			GF.Show()
			local shownAfterShowInLite = ns.UI.IsShown()

			Polestar.SetLiteMode(false)
			stub.advance(8)
			local enabledBackFull = ns.Get("enabled")
			local joinedBackFull = ns.Channels.ChannelId() ~= nil
			emit({
				joinedBefore = joinedBefore,
				shownBefore = shownBefore,
				enabledInLite = enabledInLite,
				joinedInLite = joinedInLite,
				shownAfterLite = shownAfterLite,
				shownAfterShowInLite = shownAfterShowInLite,
				enabledBackFull = enabledBackFull,
				joinedBackFull = joinedBackFull,
			})`,
	}).emitted;
	assert.equal(out.joinedBefore, true, 'Group Finder joins its channel in Full Mode');
	assert.equal(out.shownBefore, true, 'Group Finder panel opens in Full Mode');
	assert.equal(out.enabledInLite, false, 'Group Finder reports disabled in Lite Mode');
	assert.equal(out.joinedInLite, false, 'Group Finder leaves its channel in Lite Mode');
	assert.equal(out.shownAfterLite, false, 'Group Finder panel closes when entering Lite Mode');
	assert.equal(out.shownAfterShowInLite, false, 'Group Finder Show() is blocked in Lite Mode');
	assert.equal(out.enabledBackFull, true, 'Group Finder re-enables when returning to Full Mode');
	assert.equal(out.joinedBackFull, true, 'Group Finder rejoins its channel when returning to Full Mode');
});

test('/polestar report includes Full Mode or Lite Mode on the version line and Discord bot parses it', () => {
	const { parseReport } = require('../tools/discord-bot/lib/report');
	const [out] = run(`
		uistub.setGuide(uistub.elwynn, 3)
		Polestar.RunCommand("report")
		local fullText = PolestarReport.Box:GetText()
		PolestarReport:Hide()

		Polestar.SetLiteMode(true)
		Polestar.RunCommand("report")
		local liteText = PolestarReport.Box:GetText()
		emit({ fullText = fullText, liteText = liteText })
	`);
	const fullLine = out.fullText.split('\n').find((l) => l.includes('client '));
	const liteLine = out.liteText.split('\n').find((l) => l.includes('client '));
	assert.ok(fullLine && fullLine.includes('Full Mode'), `Full Mode on report version line: ${fullLine}`);
	assert.ok(liteLine && liteLine.includes('Lite Mode'), `Lite Mode on report version line: ${liteLine}`);
	assert.ok(out.liteText.includes('ui.mode=full->lite'), 'Lite Mode recorded in report settings diff');

	const parsedFull = parseReport(out.fullText);
	assert.equal(parsedFull.details.mode, 'full');
	assert.equal(parsedFull.details.locale, 'enUS');
	assert.ok(parsedFull.details.client && parsedFull.details.build, 'client/build still parsed');

	const parsedLite = parseReport(out.liteText);
	assert.equal(parsedLite.details.mode, 'lite');
	assert.equal(parsedLite.details.locale, 'enUS');
	assert.ok(parsedLite.details.client && parsedLite.details.build, 'client/build still parsed in Lite Mode');
});

test('Lite Mode stamp and badges: hidden in Full Mode, live-toggle in Lite Mode, and click jumps to Mode settings', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local UI, O, P, QS = Polestar.UI, Polestar.UI.Options, Polestar.UI.Picker, Polestar.UI.QuickSettings

			-- Open Picker, Settings (on Guide), and QuickSettings in Full Mode.
			UI.ShowPicker()
			UI.ShowOptions("guide")
			QS.Show()

			local fullPicker = P.frame.LiteStamp:IsShown()
			local fullOptions = O.frame.LiteStamp:IsShown()
			local fullQS = PolestarQuickSettings.LiteBadge:IsShown()
			local fullTipTitle
			do
				local owner = CreateFrame("Button", nil, UIParent)
				Polestar.Maps.ButtonTip(owner)
				fullTipTitle = GameTooltip.lines and GameTooltip.lines[1]
			end

			-- Live switch to Lite Mode without reload: all badges appear immediately.
			Polestar.SetLiteMode(true)
			local litePicker = P.frame.LiteStamp:IsShown()
			local liteOptions = O.frame.LiteStamp:IsShown()
			local liteQS = PolestarQuickSettings.LiteBadge:IsShown()
			local liteTipTitle
			do
				local owner = CreateFrame("Button", nil, UIParent)
				Polestar.Maps.ButtonTip(owner)
				liteTipTitle = GameTooltip.lines and GameTooltip.lines[1]
			end

			-- Folding Settings sidebar to icons hides LiteStamp; expanding restores it.
			Polestar.Widgets.ShellNavRail(O.frame, true)
			local railHidden = O.frame.LiteStamp:IsShown()
			Polestar.Widgets.ShellNavRail(O.frame, false)
			local railRestored = O.frame.LiteStamp:IsShown()

			-- Clicking Picker LiteStamp jumps Settings to Setup > General ("language").
			UI.ShowOptions("guide")
			local beforePickerClick = O.page and O.page.key
			P.frame.LiteStamp:Click("LeftButton")
			local afterPickerClick = O.page and O.page.key

			-- Clicking Settings LiteStamp jumps Settings from Guide to Setup > General.
			UI.ShowOptions("guide")
			O.frame.LiteStamp:Click("LeftButton")
			local afterOptionsClick = O.page and O.page.key

			-- Clicking QuickSettings LiteBadge hides QuickSettings and opens Setup > General.
			UI.ShowOptions("guide")
			QS.Show()
			PolestarQuickSettings.LiteBadge:Click("LeftButton")
			local qsHiddenAfterClick = not QS.Shown()
			local afterQSClick = O.page and O.page.key

			-- Live switch back to Full Mode: all badges hide immediately.
			QS.Show()
			Polestar.SetLiteMode(false)
			local backFullPicker = P.frame.LiteStamp:IsShown()
			local backFullOptions = O.frame.LiteStamp:IsShown()
			local backFullQS = PolestarQuickSettings.LiteBadge:IsShown()

			emit({
				fullPicker = fullPicker, fullOptions = fullOptions, fullQS = fullQS, fullTipTitle = fullTipTitle,
				litePicker = litePicker, liteOptions = liteOptions, liteQS = liteQS, liteTipTitle = liteTipTitle,
				railHidden = railHidden, railRestored = railRestored,
				beforePickerClick = beforePickerClick, afterPickerClick = afterPickerClick,
				afterOptionsClick = afterOptionsClick,
				qsHiddenAfterClick = qsHiddenAfterClick, afterQSClick = afterQSClick,
				backFullPicker = backFullPicker, backFullOptions = backFullOptions, backFullQS = backFullQS,
				stampTex = P.frame.LiteStamp.Art:GetTexture(),
			})`,
	}).emitted;
	assert.equal(out.fullPicker, false, 'Picker LiteStamp hidden in Full Mode');
	assert.equal(out.fullOptions, false, 'Settings LiteStamp hidden in Full Mode');
	assert.equal(out.fullQS, false, 'QuickSettings LiteBadge hidden in Full Mode');
	assert.equal(out.fullTipTitle, 'Polestar', 'Minimap tooltip header is Polestar in Full Mode');
	assert.equal(out.litePicker, true, 'Picker LiteStamp shown live in Lite Mode');
	assert.equal(out.liteOptions, true, 'Settings LiteStamp shown live in Lite Mode');
	assert.equal(out.liteQS, true, 'QuickSettings LiteBadge shown live in Lite Mode');
	assert.equal(out.liteTipTitle, 'Polestar (Lite Mode)', 'Minimap tooltip header shows Lite Mode');
	assert.equal(out.railHidden, false, 'Settings LiteStamp hides when sidebar folds to icon rail');
	assert.equal(out.railRestored, true, 'Settings LiteStamp restores when sidebar expands');
	assert.equal(out.beforePickerClick, 'guide');
	assert.equal(out.afterPickerClick, 'language', 'Picker LiteStamp navigates to Setup > General');
	assert.equal(out.afterOptionsClick, 'language', 'Settings LiteStamp navigates to Setup > General');
	assert.equal(out.qsHiddenAfterClick, true, 'QuickSettings closes when LiteBadge is clicked');
	assert.equal(out.afterQSClick, 'language', 'QuickSettings LiteBadge navigates to Setup > General');
	assert.equal(out.backFullPicker, false, 'Picker LiteStamp hides live when returning to Full Mode');
	assert.equal(out.backFullOptions, false, 'Settings LiteStamp hides live when returning to Full Mode');
	assert.equal(out.backFullQS, false, 'QuickSettings LiteBadge hides live when returning to Full Mode');
	assert.ok(String(out.stampTex).includes('lite-stamp'), 'LiteStamp uses lite-stamp texture');
});
