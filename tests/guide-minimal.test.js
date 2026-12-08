'use strict';
// Super compact (ui.minimal, UI/GuideFrameLayout.lua): the window keeps only the
// step's goals with the gear beside them, and While you're here under them,
// which folds to its heading (ui.hereFolded) in this mode alone.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.setLevel(5)
w.setZone("Elwynn Forest", "")
w.moveTo(1429, 47.6, 70.0)
w.onQuest(33, { 8 }, "Wolves Across the Border")
w.onQuest(7, { { required = 10, fulfilled = 8 } }, "Kobold Camp Cleanup")
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/here", pack = "test", title = "Here", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Wolves", goals = { { t = "kill", target = "Young Wolf", npc = 299, count = 8, quest = 33, oi = 1, map = 1429, x = 60, y = 60 } } },
	{ title = "Vermin", goals = { { t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 47.6, y = 35.1 } } },
} })
Polestar.CharState().welcomeSeen = 1
stub.login()
Polestar.Engine.SetGuide("test/here")
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.6)
Polestar.Set("ui.shown", true)
local GF, F = Polestar.UI.GuideFrame, PolestarGuideFrame
local P = GF.parts
local function px(v) return math.floor(v + 0.5) end
local function snap()
	GF.Layout()
	stub.advance(1)
	local here, rows = P.here, 0
	for _, r in ipairs(here.Rows) do if r:IsShown() then rows = rows + 1 end end
	return {
		nav = P.nav:IsShown(), strip = P.strip:IsShown(), foot = P.foot:IsShown(), person = P.person:IsShown(),
		grip = GF.grip:IsShown(), mini = GF.mini:IsShown(), fold = GF.mini.Fold:IsShown(), compact = GF.Compact(),
		height = px(F:GetHeight()), width = px(F:GetWidth()), cardW = px(P.card:GetWidth()),
		here = here:IsShown(), rows = rows, hereH = px(here:GetHeight()), label = here.Label:GetText() or "",
	}
end
-- Up by the vermin (a later step): While you're here offers them.
w.moveTo(1429, 47.6, 37.6)
stub.advance(0.6)
local out = { full = snap() }
Polestar.Set("ui.minimal", true)
out.mini = snap()
GF.mini.Fold:GetScript("OnClick")(GF.mini.Fold)
out.folded = snap()
out.foldedSetting = Polestar.Get("ui.hereFolded")
P.here.Head:GetScript("OnClick")(P.here.Head)
out.unfolded = snap()
Polestar.Set("ui.hereFolded", true)
Polestar.Set("ui.minimal", false)
out.back = snap()
emit(out)`;

test('super compact keeps the goals, the gear and While you are here, and leaves the bars out', () => {
	const { full, mini } = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.equal(full.here, true, 'While you are here shows by the vermin');
	assert.ok(full.rows >= 1);
	assert.deepEqual([full.nav, full.mini], [true, false], 'the full window: navigator, no gear bar');
	assert.deepEqual([mini.nav, mini.strip, mini.foot, mini.person, mini.grip], [false, false, false, false, false],
		'no navigator, tabs, progress bar, step header or grip');
	assert.deepEqual([mini.mini, mini.fold, mini.compact], [true, true, true], 'the gear and the fold show; compact trims hold');
	assert.ok(mini.cardW < mini.width, 'the goals leave room for the gear');
	assert.ok(mini.height < full.height, `the window shrinks (${mini.height} < ${full.height})`);
	assert.equal(mini.rows, full.rows, 'the same While you are here lines');
});

test('While you are here folds to its heading in super compact, and only there', () => {
	const { full, mini, folded, foldedSetting, unfolded, back } = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.equal(foldedSetting, true, 'the fold button saves the fold');
	assert.equal(folded.rows, 0, 'no lines while folded');
	assert.equal(folded.here, true, 'the heading stays');
	assert.match(folded.label, new RegExp(`\\(${mini.rows}\\)`), 'the heading counts the folded lines');
	assert.ok(folded.hereH < mini.hereH && folded.height < mini.height, 'the panel and the window shrink');
	assert.equal(unfolded.rows, mini.rows, 'a click on the heading opens it again');
	assert.equal(unfolded.height, mini.height);
	assert.deepEqual([back.nav, back.mini, back.grip], [true, false, true], 'leaving the mode brings the bars back');
	assert.equal(back.rows, full.rows, 'the fold applies in super compact alone');
	assert.equal(back.height, full.height, 'the window as it was');
});

test('super compact shows no tabs in any tab style', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
Polestar.Set("guideWindow.tabStyle", "edge")
GF.Layout()
local res = { full = GF.TabStyle() or false }
Polestar.Set("ui.minimal", true)
GF.Layout()
res.mini = GF.TabStyle() or false
emit(res)`) }).emitted.at(-1);
	assert.equal(out.full, 'edge', 'the edge tabs show out of the mode');
	assert.equal(out.mini, false, 'and not in super compact');
});

test('with no step card the gear stands in a row of its own, clear of the banner and its close button', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
Polestar.Set("ui.minimal", true)
GF.Layout()
local _, onRel = GF.mini.Menu:GetPoint(1)
Polestar.Engine.SetGuide(nil)
stub.advance(0.6)
GF.Layout()
local _, rel = GF.mini.Menu:GetPoint(1)
local _, _, _, _, by = P.banner:GetPoint(1)
emit({ state = GF.State(), onGoals = onRel ~= F, inCorner = rel == F, banner = P.banner:IsShown(), close = P.banner.Close:IsShown(), bannerY = by })`) }).emitted.at(-1);
	assert.equal(out.onGoals, true, 'with goals the gear sits by them');
	assert.deepEqual([out.state, out.inCorner, out.banner, out.close], ['noguide', true, true, true],
		'no guide: the gear in the corner, the closed tab banner with its close button');
	assert.ok(out.bannerY <= -30, `the banner starts under the gear's row (${out.bannerY})`);
});

// The bar: the gear on the first goal's first line with its glyph, and no room
// under the last row (the card's 6px under it read as the text sitting high).
test('super compact puts the gear on the glyph line and leaves no room under the goals', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
local function bar()
	GF.Layout()
	local r = GF.rows[1]
	local _, _, _, _, glyphY = r.Icon:GetPoint(1)
	local _, _, _, _, gearY = GF.mini.Menu:GetPoint(1)
	return { glyphY = glyphY, gearY = gearY, under = math.floor(P.card:GetHeight() - r:GetHeight() + 0.5) }
end
Polestar.Set("ui.minimal", true)
local mini = bar()
Polestar.Set("ui.guideTextSize", 1.5)
Polestar.Set("guideWindow.goalSize", 1.4)
local big = bar()
emit({ mini = mini, big = big })`) }).emitted.at(-1);
	assert.equal(out.mini.gearY, out.mini.glyphY, 'the gear on the glyph line');
	assert.equal(out.big.gearY, out.big.glyphY, 'and still there with bigger goals');
	assert.equal(out.mini.under, 0, 'no room under the last row in super compact');
});

// The pill bar (ui.minimalPill, UI/GuideFramePill.lua): the window bare, each goal and While you're here row
// on a pill, the gear inside the first goal's pill before its tick box; off, the slim bar as it was; with no
// step on screen, the window's ground again.
test('the pill bar puts each goal on a pill over a bare window, the gear before the tick box', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
local function pills()
	GF.Layout()
	stub.advance(1)
	local r = GF.rows[1]
	local p = rawget(r, "psPill")
	local _, rel = GF.mini.Menu:GetPoint(1)
	local hereRows, herePills = 0, 0
	for _, h in ipairs(P.here.Rows) do
		if h:IsShown() then
			hereRows = hereRows + 1
			local hp = rawget(h, "psPill")
			if hp and hp.rim.top:IsShown() then herePills = herePills + 1 end
		end
	end
	local m = GF.Metrics()
	local gearLeft = F:GetWidth() - (m.pad - 3 + m.checkIn) - m.check - 4 - 24
	return { bare = F.psBare or false, pill = p and p.rim.top:IsShown() or false, lit = p and p.lit or false,
		gearByTick = rel == r.Check, fold = GF.mini.Fold:IsShown(), fullW = px(P.card:GetWidth()) == px(F:GetWidth()), icon = GF.mini.Menu.psIconName,
		textW = px(r.Text:GetWidth()), clear = px(gearLeft - 4 - (m.textX + r.Text:GetWidth())), hereRows = hereRows, herePills = herePills,
		panel = select(4, P.here.Panel:GetVertexColor()), ring = P.here.psRing and P.here.psRing:IsShown() or false,
		mid = select(3, r.Icon:GetPoint(1)) .. "/" .. select(3, r.Check:GetPoint(1)) }
end
Polestar.Set("ui.hereFolded", false)
Polestar.Set("ui.minimal", true)
local res = { slim = pills() }
Polestar.Set("ui.minimalPill", true)
res.pill = pills()
Polestar.Engine.SetGuide(nil)
stub.advance(0.6)
GF.Layout()
res.noguide = F.psBare or false
Polestar.Engine.SetGuide("test/here")
stub.advance(0.6)
Polestar.Set("ui.minimalPill", false)
res.back = pills()
emit(res)`) }).emitted.at(-1);
	const { slim, pill, back } = out;
	assert.deepEqual([slim.bare, slim.pill, slim.fold, slim.gearByTick], [false, false, true, false], 'the slim bar: a ground, no pills, the fold');
	assert.deepEqual([pill.bare, pill.pill, pill.lit], [true, true, true], 'the pill bar: a bare window, the live goal on a lit pill');
	assert.deepEqual([pill.gearByTick, pill.fold, pill.fullW], [true, false, true], 'the menu button before the tick box, no fold, the goals full width');
	assert.deepEqual([slim.icon, pill.icon], ['gear', 'emblem'], "the pill bar's menu button is Polestar's star");
	assert.deepEqual([slim.mid, pill.mid, back.mid], ['TOPLEFT/TOPRIGHT', 'LEFT/RIGHT', 'TOPLEFT/TOPRIGHT'], "the glyph and the tick box on the pill's middle, on the first line again when it goes");
	assert.ok(pill.clear >= 0, `the goal's text stops short of the gear's hairline (${pill.clear} px)`);
	assert.ok(pill.hereRows >= 1 && pill.herePills === pill.hereRows, `every While you are here row on a pill (${pill.herePills}/${pill.hereRows}, slim ${slim.hereRows})`);
	assert.deepEqual([pill.panel, pill.ring], [0, true], 'no panel behind them; a ring by their heading');
	assert.equal(out.noguide, false, 'with no step on screen the window has its ground');
	assert.deepEqual([back.bare, back.pill, back.fold, back.ring, back.icon], [false, false, true, false, 'gear'], 'off again: the slim bar as it was');
	assert.equal(back.textW, slim.textW);
});

// Two people in one step: the full window reads the second on a "Then:" line;
// super compact shows the first person's goal alone.
test('super compact shows only the goals in front of you, no Then lines', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.setLevel(5)
w.setZone("Elwynn Forest", "")
w.moveTo(1429, 47.6, 70.0)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/then", pack = "test", title = "Then", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Northshire", goals = {
		{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48, y = 42 },
		{ t = "accept", quest = 5261, title = "Eagan Peltskinner", npc = 196, npcName = "Eagan Peltskinner", map = 1429, x = 48, y = 40 },
	} },
	{ title = "Wolves", goals = { { t = "kill", target = "Young Wolf", npc = 299, count = 8, quest = 33, oi = 1, map = 1429, x = 60, y = 60 } } },
} })
Polestar.CharState().welcomeSeen = 1
stub.login()
Polestar.Engine.SetGuide("test/then")
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.6)
Polestar.Set("ui.shown", true)
local GF, P = Polestar.UI.GuideFrame, Polestar.UI.GuideFrame.parts
local function texts()
	local seen = {}
	local function walk(f)
		if not f:IsShown() then return end
		for _, r in ipairs({ f:GetRegions() }) do
			if r.GetText and r:IsShown() and r:GetText() and r:GetText() ~= "" then seen[#seen + 1] = r:GetText() end
		end
		for _, c in ipairs({ f:GetChildren() }) do walk(c) end
	end
	walk(P.card)
	return table.concat(seen, "\\n")
end
GF.Render(); GF.Layout(); stub.advance(1)
local out = { full = texts() }
Polestar.Set("ui.minimal", true)
stub.advance(1)
out.mini = texts()
emit(out)` }).emitted;
	assert.match(out.full, /Then:/, 'the full window names the next person on a Then line');
	assert.match(out.mini, /A Threat Within/, 'super compact keeps the goal in front of you');
	assert.doesNotMatch(out.mini, /Then:|Eagan Peltskinner/, 'and leaves the next person out');
});
