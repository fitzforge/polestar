'use strict';
// Install's unified setup flow (Full Polestar vs Polestar Lite), Atlas default
// for brand-new accounts, Play Style + Group Quests/Dungeons, Helpers live HUD
// + 4 horizontal switch rows + Targeting, Pathing live Elwynn map, Look &
// Layout (Atlas vs Standard + Transparent), and New Alt Welcome back card
// (addon/Polestar/UI/Welcome.lua), against the real addon and tests/lua fakes.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const fs = require('node:fs');
const { runAddon, ADDONS } = require('./helpers/lua');

const run = (script, saved, opts = {}) => runAddon({
	stubs: ['stub_world.lua'],
	addons: opts.addons || ['Polestar'],
	before: opts.before,
	saved: saved && { Polestar: saved },
	login: true,
	script,
}).emitted[0];

function skinsTocMeta() {
	const toc = fs.readFileSync(path.join(ADDONS, 'Polestar_Skins', 'Polestar_Skins.toc'), 'utf8');
	const fields = {};
	for (const line of toc.split(/\r?\n/)) {
		const m = /^##\s*([^:]+):\s*(.*)$/.exec(line);
		if (m) fields[m[1].trim()] = m[2].trim();
	}
	return Object.entries(fields).map(([k, v]) => `[${JSON.stringify(k)}] = ${JSON.stringify(v)}`).join(', ');
}

test('Atlas default: brand-new account defaults to Atlas (Full and Lite), existing account stays Standard, disabled/missing Polestar_Skins falls back cleanly', () => {
	const skinsDir = path.join(ADDONS, 'Polestar_Skins');
	const meta = skinsTocMeta();

	// 1. Brand-new account with Polestar_Skins installed and loaded -> defaults to Atlas.
	const fresh = run(`
		local fullLayout = Polestar.Theme.LayoutId()
		local fullSetting = Polestar.Get("ui.layout")
		-- Verify Atlas works cleanly in Polestar Lite too.
		Polestar.SetLiteMode(true)
		local liteLayout = Polestar.Theme.LayoutId()
		local liteMode = Polestar.Mode()
		-- Switching to Standard clears ui.layout and persists cleanly.
		Polestar.Theme.SetLayout(nil)
		local afterStd = Polestar.Theme.LayoutId() or false
		emit({ fullLayout = fullLayout, fullSetting = fullSetting, liteLayout = liteLayout, liteMode = liteMode, afterStd = afterStd })
	`, undefined, {
		addons: ['Polestar', { name: 'Polestar_Skins', dir: skinsDir, files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }],
		before: `stub.addons = { { name = "Polestar", loaded = true }, { name = "Polestar_Skins", loaded = true } }
stub.addonMeta["Polestar_Skins"] = { ${meta} }`,
	});
	assert.equal(fresh.fullLayout, 'atlas', 'brand-new account activates Atlas layout');
	assert.equal(fresh.fullSetting, 'atlas', 'brand-new account stores ui.layout = "atlas"');
	assert.equal(fresh.liteLayout, 'atlas', 'Atlas stays active cleanly in Polestar Lite');
	assert.equal(fresh.liteMode, 'lite');
	assert.equal(fresh.afterStd, false, 'player can still switch back to Standard');

	// 2. Existing account updating from earlier version (PolestarDB already exists without ui.layout) -> MUST stay Standard!
	const existing = run(`
		emit({ layout = Polestar.Theme.LayoutId() or false, stored = Polestar.GetStored("ui.layout") or false, newAcc = Polestar.IsNewAccount() })
	`, 'PolestarDB = { schema = 1, settings = {}, welcomeSeen = 1 }', {
		addons: ['Polestar', { name: 'Polestar_Skins', dir: skinsDir, files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }],
		before: `stub.addons = { { name = "Polestar", loaded = true }, { name = "Polestar_Skins", loaded = true } }
stub.addonMeta["Polestar_Skins"] = { ${meta} }`,
	});
	assert.equal(existing.newAcc, false);
	assert.equal(existing.layout, false, 'existing account MUST stay on Standard layout');
	assert.equal(existing.stored, false, 'existing account ui.layout stays unset');

	// 3. Brand-new account with Polestar_Skins missing/disabled -> falls back cleanly to Standard.
	const missing = run(`
		emit({ layout = Polestar.Theme.LayoutId() or false, stored = Polestar.GetStored("ui.layout") or false, newAcc = Polestar.IsNewAccount() })
	`, undefined, {
		before: `stub.addons = { { name = "Polestar", loaded = true }, { name = "Polestar_Skins", loaded = false, enabled = false, reason = "DISABLED" } }
stub.addonMeta["Polestar_Skins"] = { ${meta} }`,
	});
	assert.equal(missing.newAcc, true);
	assert.equal(missing.layout, false, 'missing/disabled Polestar_Skins falls back to Standard');
	assert.equal(missing.stored, false, 'ui.layout not written when Atlas unavailable');
});

test('Step 1 offers Full Polestar vs Polestar Lite with primary Continue > and quiet Use defaults; Polestar Lite uses 4-step path (Setup -> Pathing -> Look & layout -> Start)', () => {
	const out = run(`local Wel = Polestar.UI.Welcome
Wel.Show("welcome")
stub.advance(0.5)
local F = Wel.frame
local r = {
	rest = F.Rest:IsShown(),
	restText = F.Rest.Label:GetText(),
	next = F.Next:IsShown(),
	nextText = F.Next.Label:GetText(),
	stop = F.Step:GetText(),
	cards = { F.ModePicker.Cards[1].Title:GetText(), F.ModePicker.Cards[2].Title:GetText() },
	cardRows = { #F.ModePicker.Cards[1].Rows, #F.ModePicker.Cards[2].Rows },
	fullCount = select(3, Wel.Page()),
}
-- Press 2 (Polestar Lite): selects Lite immediately, shrinks steps to 4, stays on Step 1 until Continue >.
F:GetScript("OnKeyDown")(F, "2")
r.mode, r.at = Polestar.Mode(), Wel.Page()
r.liteCount = select(3, Wel.Page())
-- Continue > moves to Pathing (route) -> Look & layout -> Start.
F.Next:Click()
r.lite2 = Wel.Page()
F.Next:Click()
r.lite3 = Wel.Page()
F.Next:Click()
r.lite4 = Wel.Page()
-- Back to Setup; clicking Full Polestar restores 5-step flow and Continue > moves to playstyle.
Wel.Show("welcome")
F.ModePicker.Cards[1]:Click("LeftButton")
r.restoredCount = select(3, Wel.Page())
F.Next:Click()
r.fullNext = Wel.Page()
-- Use defaults jumps straight to finish without writing anything.
Wel.Show("welcome")
local before = Polestar.GetStored("behavior.autoAccept")
F.Rest:Click()
r.rested, r.stored = Wel.Page(), Polestar.GetStored("behavior.autoAccept") == before
r.finish = F.Start:IsShown() or F.Finish:IsShown()
emit(r)`);
	assert.equal(out.rest, true, 'Step 1 offers quiet Use defaults');
	assert.equal(out.restText, 'Use defaults');
	assert.equal(out.next, true, 'Step 1 shows clear primary Continue > button');
	assert.equal(out.nextText, 'Continue');
	assert.equal(out.stop, 'Setup');
	assert.deepEqual(out.cards, ['Full Polestar', 'Polestar Lite']);
	assert.deepEqual(out.cardRows, [3, 3], 'each setup card has 3 scannable highlights');
	assert.equal(out.fullCount, 5);
	assert.equal(out.mode, 'lite');
	assert.equal(out.at, 'welcome', 'selecting a setup card stays on Step 1 until Continue >');
	assert.equal(out.liteCount, 4, 'Polestar Lite uses 4 steps (Setup -> Pathing -> Look & layout -> Start)');
	assert.equal(out.lite2, 'route');
	assert.equal(out.lite3, 'look');
	assert.equal(out.lite4, 'finish');
	assert.equal(out.restoredCount, 5);
	assert.equal(out.fullNext, 'playstyle');
	assert.equal(out.rested, 'finish');
	assert.equal(out.stored, true);
	assert.equal(out.finish, true);
});

test('Step 2 shows Group Quests strip under Guided Routes and hides it under Free Mode', () => {
	const out = run(`local Wel = Polestar.UI.Welcome
Wel.Show("playstyle")
stub.advance(0.5)
local F = Wel.frame
local guidedGQ = F.GroupQuests:IsShown()
-- Click "Skip" on Group quests segmented control
for _, b in ipairs(F.GroupQuests.Buttons) do
	if b.psValue == "skip" then b:Click() end
end
local afterSkip = Polestar.Get("behavior.groupQuests")
-- Switch to Free Mode: Group quests strip hides cleanly
F.Picks.playstyle.cards[2]:Click()
local freeGQ = F.GroupQuests:IsShown()
-- Switch back to Guided Routes: Group quests strip reappears
F.Picks.playstyle.cards[1]:Click()
local backGQ = F.GroupQuests:IsShown()
emit({ guidedGQ = guidedGQ, afterSkip = afterSkip, freeGQ = freeGQ, backGQ = backGQ })`);
	assert.equal(out.guidedGQ, true);
	assert.equal(out.afterSkip, 'skip');
	assert.equal(out.freeGQ, false);
	assert.equal(out.backGQ, true);
});

test('Step 2 offers Group Finder On/Off right under Group quests, in either style; Off turns the finder off', () => {
	const out = run(`local Wel = Polestar.UI.Welcome
Wel.Show("playstyle")
stub.advance(0.5)
local F = Wel.frame
local function y(seg) return select(5, seg:GetPoint()) end
local function pressed(seg)
	for _, b in ipairs(seg.Buttons) do if b:IsShown() and b.psSelected then return b.psValue end end
	return false
end
local function click(seg, v)
	for _, b in ipairs(seg.Buttons) do if b.psValue == v then b:Click() end end
end
local r = { shown = F.GroupFinder:IsShown(), label = F.GroupFinder.Label:GetText(), at = pressed(F.GroupFinder),
	under = y(F.GroupFinder) < y(F.GroupQuests) }
click(F.GroupFinder, "off")
r.off, r.offHint = Polestar.Get("groupFinder.enabled"), F.GroupFinder.Hint:GetText()
F.Picks.playstyle.cards[2]:Click()
r.free = F.GroupFinder:IsShown()
click(F.GroupFinder, "on")
r.on, r.onPressed = Polestar.Get("groupFinder.enabled"), pressed(F.GroupFinder)
emit(r)`);
	assert.equal(out.shown, true, 'Group Finder row on Step 2');
	assert.equal(out.label, 'Group Finder');
	assert.equal(out.at, 'on', 'on by default');
	assert.equal(out.under, true, 'right under Group quests');
	assert.equal(out.off, false, 'Off writes groupFinder.enabled = false');
	assert.equal(out.offHint, 'No group search; turn it on in Settings any time.');
	assert.equal(out.free, true, 'still offered under Free Mode');
	assert.equal(out.on, true);
	assert.equal(out.onPressed, 'on');
});

test('a pick card whose chip would cut its title short shows the whole title with the chip under it', () => {
	const out = run(`Polestar.L["Guided Routes"] = "Guided Routes, step by step"
Polestar.UI.Mode.SPECS[1].title = "Full Polestar, all helpers on"
local Wel = Polestar.UI.Welcome
local r = {}
local function card(c)
	local chip = rawget(c, "Chip")
	local point = chip and chip:IsShown() and chip:GetPoint() or false
	r[#r + 1] = { title = c.Title:GetText(), cut = c.Title:IsTruncated(), chip = point, h = c:GetHeight() }
end
Wel.Show("playstyle")
stub.advance(0.5)
for _, c in ipairs(Wel.frame.Picks.playstyle.cards) do card(c) end
Wel.Show("welcome")
stub.advance(0.5)
for _, c in ipairs(Wel.frame.ModePicker.Cards) do card(c) end
emit(r)`);
	const [guided, free, full, lite] = out;
	assert.deepEqual([guided.title, guided.cut, guided.chip], ['Guided Routes, step by step', false, 'TOPLEFT'], 'Guided Routes whole, Recommended under it');
	assert.deepEqual([free.cut, free.chip], [false, false]);
	assert.equal(guided.h, free.h, 'both play-style cards keep one height');
	assert.deepEqual([full.title, full.cut, full.chip], ['Full Polestar, all helpers on', false, 'TOPLEFT'], 'Full Polestar whole, its chip under it');
	assert.deepEqual([lite.cut, lite.chip], [false, 'RIGHT'], 'a title with room keeps its chip at the right');
	assert.equal(full.h, lite.h, 'both setup cards keep one height');
});

test('Finish page summarizes the 4 Full Polestar choices (Setup, How you level, Pathing, Look & layout)', () => {
	const out = run(`local Wel = Polestar.UI.Welcome
Wel.Show("finish")
stub.advance(0.5)
local F = Wel.frame
local rows = {}
local order = {}
for _, row in ipairs(F.pages.finish.Body.Rows) do
	if row:IsShown() then
		local k = row.Label:GetText()
		order[#order + 1] = k
		rows[k] = row.Value:GetText()
	end
end
emit({ order = order, rows = rows })`);
	assert.deepEqual(out.order, ['Setup', 'How you level', 'Pathing', 'Look & layout']);
	assert.equal(out.rows.Setup, 'Full Polestar');
	assert.equal(out.rows['How you level'], 'Guided Routes');
	assert.equal(out.rows.Pathing, 'Balanced \u00b7 Line');
});

test('a later character opens on the rich 1-screen Welcome back card with synced-setup pills, Class Spec picker, Start playing > and quiet Change setup', () => {
	const out = run(`stub.advance(10)
local Wel = Polestar.UI.Welcome
local F = Wel.frame
local key, at, n = Wel.Page()
local body = F.pages.finish.Body
local pills = {}
for _, b in ipairs(body.Pills) do
	if b:IsShown() then pills[#pills + 1] = b.Text:GetText() end
end
local r = {
	shown = F:IsShown(),
	key = key,
	step = at .. " of " .. n,
	head = body.Head:GetText(),
	pills = pills,
	specShown = F.GearSpec:IsShown(),
	back = F.Back:IsShown(),
	changeSetup = F.ChangeSetup:IsShown() and F.ChangeSetup.Label:GetText() or false,
	start = F.Start:IsShown() and F.Start.Label:GetText() or false,
}
F.ChangeSetup:Click()
stub.advance(0.5)
key, at, n = Wel.Page()
r.changed, r.count = key, n
emit(r)`, 'PolestarDB = { schema = 1, settings = {}, welcomeSeen = 1 }\nPolestarCharDB = { schema = 1, welcomeSeen = 0 }');
	assert.equal(out.shown, true);
	assert.equal(out.key, 'finish');
	assert.equal(out.step, '1 of 1');
	assert.match(out.head, /^Welcome back, .+$/);
	assert.deepEqual(out.pills, ['Full Polestar', 'Guided Routes', 'Balanced', 'Polestar']);
	assert.equal(out.specShown, true, 'New alt Welcome back shows per-character Class Spec picker');
	assert.equal(out.back, false, 'no Back on the 1-screen Welcome back card');
	assert.equal(out.changeSetup, 'Change setup');
	assert.equal(out.start, 'Choose a guide', 'without guides loaded, offers Choose a guide');
	assert.equal(out.changed, 'welcome', 'Change setup re-enters the wizard at Step 1');
	assert.equal(out.count, 5, 'Change setup brings every page back');
});

test('Step 4 Pathing switches routeStyle and lineStyle live; Step 5 Look & layout switches live preview between Atlas and Standard', () => {
	const skinsDir = path.join(ADDONS, 'Polestar_Skins');
	const meta = skinsTocMeta();
	const out = run(`
		local Wel = Polestar.UI.Welcome
		Wel.Show("route")
		stub.advance(0.5)
		local F = Wel.frame
		local routeTitle = select(4, Wel.Page())
		-- Click Fastest (card 1) and Dots (line card 2)
		F.Styles[1]:Click("LeftButton")
		F.Lines[2]:Click("LeftButton")
		local routeStyle = Polestar.Get("nav.routeStyle")
		local lineStyle = Polestar.Get("nav.lineStyle")
		-- Move to Look & layout: brand-new account starts on Atlas!
		F.Next:Click()
		stub.advance(0.5)
		local lookKey, _, _, lookTitle = Wel.Page()
		local p = F.pages.look.Body
		local function livePreviewState()
			local copy = rawget(p.Preview, "psGuideCopy")
			return {
				liveShown = p.Preview.Live and p.Preview.Live:IsShown() or false,
				hasCopy = type(copy) == "table" and copy.frame ~= nil,
				layout = Polestar.Theme.LayoutId() or false,
			}
		end
		local atlasLive = livePreviewState()
		atlasLive.layoutCards = {}
		for _, c in ipairs(F.LayoutPick.cards) do
			if c:IsShown() then atlasLive.layoutCards[#atlasLive.layoutCards + 1] = c.Name:GetText() end
		end
		-- Switch layout to Standard: live preview transforms immediately
		for _, c in ipairs(F.LayoutPick.cards) do
			if c:IsShown() and c.psValue == "" then c:Click("LeftButton") end
		end
		local stdLive = livePreviewState()
		-- Switch back to Atlas
		for _, c in ipairs(F.LayoutPick.cards) do
			if c:IsShown() and c.psValue == "atlas" then c:Click("LeftButton") end
		end
		local backAtlas = livePreviewState()
		emit({ routeTitle = routeTitle, routeStyle = routeStyle, lineStyle = lineStyle,
			lookKey = lookKey, lookTitle = lookTitle, atlasLive = atlasLive, stdLive = stdLive, backAtlas = backAtlas })
	`, undefined, {
		addons: ['Polestar', { name: 'Polestar_Skins', dir: skinsDir, files: ['Layouts/Atlas/AtlasDungeon.lua', 'Layouts/Atlas/Atlas.lua'] }],
		before: `stub.addons = { { name = "Polestar", loaded = true }, { name = "Polestar_Skins", loaded = true } }
stub.addonMeta["Polestar_Skins"] = { ${meta} }`,
	});
	assert.equal(out.routeTitle, 'Pathing');
	assert.equal(out.routeStyle, 'fastest');
	assert.equal(out.lineStyle, 'dots');
	assert.equal(out.lookKey, 'look');
	assert.equal(out.lookTitle, 'Look & layout');
	assert.equal(out.atlasLive.layout, 'atlas');
	assert.equal(out.atlasLive.liveShown, true, 'live preview shows real GuideFrame.Copy');
	assert.equal(out.atlasLive.hasCopy, true, 'live preview uses real GuideFrame.Copy');
	assert.deepEqual(out.atlasLive.layoutCards.slice(0, 2), ['Atlas', 'Standard']);
	assert.equal(out.stdLive.layout, false);
	assert.equal(out.stdLive.liveShown, true, 'live preview stays real GuideFrame.Copy on Standard');
	assert.equal(out.backAtlas.layout, 'atlas');
	assert.equal(out.backAtlas.liveShown, true, 'live preview switches back cleanly to Atlas');
});
