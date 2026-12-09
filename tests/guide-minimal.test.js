'use strict';
// Super compact (ui.minimal, UI/GuideFrameLayout.lua): the window keeps only the
// goal in front of you with the gear beside it, and While you're here as one line
// under it whose rows open on a list (GF.HerePop) in this mode alone.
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
	for _, r in ipairs(here.Rows) do if r:IsVisible() then rows = rows + 1 end end
	return {
		nav = P.nav:IsShown(), strip = P.strip:IsShown(), foot = P.foot:IsShown(), person = P.person:IsShown(),
		grip = GF.grip:IsShown(), mini = GF.mini:IsShown(), compact = GF.Compact(),
		height = px(F:GetHeight()), width = px(F:GetWidth()), starRoom = GF.rows[1].psMiniRoom or 0,
		here = here:IsShown(), rows = rows, hereH = px(here:GetHeight()), label = here.Label:GetText() or "",
		pop = here.Pop:IsShown(), popAt = select(2, here.Pop:GetPoint(1)) == here.Head and "under" or (select(2, here.Pop:GetPoint(1)) == F and "over" or "none"),
	}
end
-- Up by the vermin (a later step): While you're here offers them.
w.moveTo(1429, 47.6, 37.6)
stub.advance(0.6)
local out = { full = snap() }
Polestar.Set("ui.minimal", true)
out.mini = snap()
local head, pop = P.here.Head, P.here.Pop
-- The pointer rests on the line: the list opens under it; off both, it closes after the grace.
head.GetBottom = function() return 400 end
head.IsMouseOver = function() return true end
-- With an idle fade set, the window stays awake while the pointer is on the list (outside the window).
Polestar.Set("guideWindow.idleAlpha", 0.4)
F.IsMouseOver = function() return true end
head:GetScript("OnEnter")(head)
out.hover = snap()
head.IsMouseOver = function() return false end
F.IsMouseOver = function() return false end
pop.IsMouseOver = function() return true end
stub.advance(1)
out.onList, out.alphaOnList = pop:IsShown(), px(F:GetAlpha() * 10)
pop.IsMouseOver = function() return false end
stub.advance(1)
out.left = snap()
out.alphaLeft = px(F:GetAlpha() * 10)
F.IsMouseOver = nil
Polestar.Set("guideWindow.idleAlpha", 1)
-- A click keeps it open with the pointer away; a second click closes it.
head:GetScript("OnClick")(head)
stub.advance(1)
out.pinned = snap()
head:GetScript("OnClick")(head)
out.unpinned = pop:IsShown()
-- Low on the screen: over the window instead.
head.GetBottom = function() return 10 end
Polestar.UI.GuideFrame.HerePop(true, true)
out.low = snap()
-- Dragged up again (no layout after a drag in the fixed height): the open list goes back under its line.
head.GetBottom = function() return 400 end
GF.DragStop()
out.dragged = { pop = pop:IsShown(), popAt = select(2, pop:GetPoint(1)) == head and "under" or "over" }
-- The window hidden and shown again brings no list back with it.
stub.cascadeVisibility = true
F:Hide()
F:Show()
out.again = { pop = pop:IsShown() }
stub.cascadeVisibility = false
head.GetBottom = nil
Polestar.Set("ui.minimal", false)
out.back = snap()
emit(out)`;

test('super compact keeps the goal, the gear and a While you are here line, and leaves the bars out', () => {
	const { full, mini } = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.equal(full.here, true, 'While you are here shows by the vermin');
	assert.ok(full.rows >= 1);
	assert.deepEqual([full.nav, full.mini], [true, false], 'the full window: navigator, no gear bar');
	assert.deepEqual([mini.nav, mini.strip, mini.foot, mini.person, mini.grip], [false, false, false, false, false],
		'no navigator, tabs, progress bar, step header or grip');
	assert.deepEqual([mini.mini, mini.compact], [true, true], 'the gear shows; compact trims hold');
	assert.ok(mini.starRoom >= 24, `the goal leaves room for the gear (${mini.starRoom} px)`);
	assert.ok(mini.height < full.height, `the window shrinks (${mini.height} < ${full.height})`);
	assert.deepEqual([mini.here, mini.rows, mini.pop], [true, 0, false], 'one line, no rows under it');
	assert.match(mini.label, new RegExp(`\\(${full.rows}\\)`), 'the line counts the rows');
});

test('While you are here opens its rows on a list from its line, in super compact alone', () => {
	const { full, mini, hover, onList, alphaOnList, left, alphaLeft, pinned, unpinned, low, dragged, again, back } = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted[0];
	assert.deepEqual([hover.pop, hover.popAt, hover.rows], [true, 'under', full.rows], 'the pointer on the line opens every row under it');
	assert.deepEqual([hover.height, hover.hereH], [mini.height, mini.hereH], 'the list stands over the world: the window keeps its size');
	assert.equal(onList, true, 'the pointer on the list keeps it open');
	assert.deepEqual([alphaOnList, alphaLeft], [10, 4], 'the window stays awake on the list, and fades to its idle alpha once the pointer leaves');
	assert.deepEqual([left.pop, left.rows], [false, 0], 'off both, it closes');
	assert.deepEqual([pinned.pop, pinned.rows], [true, full.rows], 'a click keeps it open with the pointer away');
	assert.equal(unpinned, false, 'a second click closes it');
	assert.deepEqual([low.pop, low.popAt], [true, 'over'], 'with no room under the window, over it');
	assert.deepEqual([dragged.pop, dragged.popAt], [true, 'under'], 'dragged where there is room, the open list goes back under its line');
	assert.equal(again.pop, false, 'the window hidden and shown again brings no list back, not even for its grace');
	assert.deepEqual([back.nav, back.mini, back.grip, back.pop], [true, false, true, false], 'leaving the mode brings the bars back');
	assert.equal(back.rows, full.rows, 'the rows in the window again');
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

// The bar: the star on the first goal's middle, with its tick box, and no room
// under the last row (the card's 6px under it read as the text sitting high).
test("super compact puts the star on the goal's middle and leaves no room under the goals", () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
local function bar()
	GF.Layout()
	local r = GF.rows[1]
	local _, rel, _, _, gearY = GF.mini.Menu:GetPoint(1)
	return { onMid = rel == r and gearY == 0, under = math.floor(P.card:GetHeight() - r:GetHeight() + 0.5) }
end
Polestar.Set("ui.minimal", true)
local mini = bar()
Polestar.Set("ui.guideTextSize", 1.5)
Polestar.Set("guideWindow.goalSize", 1.4)
local big = bar()
emit({ mini = mini, big = big })`) }).emitted.at(-1);
	assert.equal(out.mini.onMid, true, "the star on the goal's middle");
	assert.equal(out.big.onMid, true, 'and still there with bigger goals');
	assert.equal(out.mini.under, 0, 'no room under the last row in super compact');
});

// The goal's row is the whole bar: a press and drag on it moves the window there (its click skipped), not in the
// full window nor locked; the live goal's light at half, the row being the window.
test("super compact moves the window by its goal's row and lights the goal at half", () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
local function drag()
	GF.Layout()
	stub.advance(0.1)
	local r = GF.rows[1]
	local started, start = false, GF.DragStart
	GF.DragStart = function(...) started = true; return start(...) end
	stub.cursor = { 500, 500 }
	stub.RunScript(r, "OnMouseDown", "LeftButton")
	stub.cursor = { 540, 470 }
	stub.advance(0.1)
	stub.RunScript(r, "OnMouseUp", "LeftButton")
	GF.DragStart = start
	-- The click that ends the press: no aim after a move.
	local aimed, aim = false, GF.AimGoal
	GF.AimGoal = function(...) aimed = true; return aim(...) end
	stub.RunScript(r, "OnClick", "LeftButton")
	GF.AimGoal = aim
	return { moved = started, skipped = not aimed }
end
local function lit()
	local l = rawget(GF.rows[1].Mark, "psLit")
	return l and l:IsShown() and l:GetAlpha() or false
end
local res = { full = drag(), fullLit = lit() }
Polestar.Set("ui.minimal", true)
res.mini, res.miniLit = drag(), lit()
Polestar.Set("ui.locked", true)
res.locked = drag()
emit(res)`) }).emitted.at(-1);
	assert.deepEqual(out.mini, { moved: true, skipped: true }, 'super compact: the goal row drags the window, its click skipped');
	assert.deepEqual([out.full, out.locked], [{ moved: false, skipped: false }, { moved: false, skipped: false }], 'not in the full window, nor locked: a click there aims');
	assert.deepEqual([out.fullLit, out.miniLit], [1, 0.5], "the live goal's light at half in super compact");
});

// The pill bar (ui.minimalPill, UI/GuideFramePill.lua): the window bare, each goal and While you're here row
// on a pill, the menu button (Polestar's star, as on the slim bar) at the first goal's right edge, its tick box
// before it; off, the slim bar as it was; with no step on screen, the window's ground again.
test('the pill bar puts each goal on a pill over a bare window, the star at its right edge', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT.replace('emit(out)', `
local function pills()
	GF.Layout()
	stub.advance(1)
	local r = GF.rows[1]
	local p = rawget(r, "psPill")
	local _, rel, _, menuX, menuY = GF.mini.Menu:GetPoint(1)
	local hereRows, herePills = 0, 0
	for _, h in ipairs(P.here.Rows) do
		if h:IsShown() then
			hereRows = hereRows + 1
			local hp = rawget(h, "psPill")
			if hp and hp.rim.top:IsShown() then herePills = herePills + 1 end
		end
	end
	local m = GF.Metrics()
	local ground = 0
	for _, t in ipairs({ P.here.Pop:GetRegions() }) do if t:IsShown() then ground = ground + 1 end end
	local checkX = select(4, r.Check:GetPoint(1))
	local checkLeft = F:GetWidth() + checkX - m.check
	-- The gaps between the glyphs: the star's to the tick box, the tick box to the row's other buttons (the other
	-- giver's ↻), which stand with it; nothing drawn by the star but the star.
	local starIcon = GF.mini.Menu.Icon:GetWidth()
	local starGap = -checkX - (-menuX + GF.mini.Menu:GetWidth() - (GF.mini.Menu:GetWidth() - starIcon) / 2)
	r.Alt:Show()
	GF.Layout()
	local alt, _, _, altX = r.Alt:GetPoint(1)
	local altGap = -altX + (r.Alt:GetWidth() - r.Alt.Icon:GetWidth()) / 2 + checkX - m.check
	r.Alt:Hide()
	GF.Layout()
	local drawn = 0
	for _, t in ipairs({ GF.mini:GetRegions() }) do if t:IsShown() then drawn = drawn + 1 end end
	return { bare = F.psBare or false, pill = p and p.rim.top:IsShown() or false, lit = p and p.lit or false, alt = alt, drawn = drawn,
		starGap = starGap, altGap = altGap,
		menuAtEdge = rel == r and menuX == -(m.pad - 3), tickLeft = px(checkLeft + m.check + 4) <= px(F:GetWidth() - (m.pad - 3) - 24),
		fullW = px(P.card:GetWidth()) == px(F:GetWidth()), icon = GF.mini.Menu.psIconName,
		textW = px(r.Text:GetWidth()), clear = px(checkLeft - 4 - (m.textX + r.Text:GetWidth())), hereRows = hereRows, herePills = herePills,
		panel = select(4, P.here.Panel:GetVertexColor()), ring = P.here.psRing and P.here.psRing:IsShown() or false, ground = ground,
		mark = r.Mark:IsShown() and select(4, r.Mark:GetPoint(1)) .. "/" .. select(5, r.Mark:GetPoint(1)) or false,
		starMid = rel == r and menuY == 0 and select(5, r.Check:GetPoint(1)) == 0, starSize = starIcon,
		mid = select(3, r.Icon:GetPoint(1)) .. "/" .. select(3, r.Check:GetPoint(1)) }
end
Polestar.Set("ui.minimal", true)
local res = { slim = pills() }
-- The full window: the arrow's mark at the row's edge.
Polestar.Set("ui.minimal", false)
GF.Layout()
res.fullMark = GF.rows[1].Mark:IsShown() and select(4, GF.rows[1].Mark:GetPoint(1)) .. "/" .. select(5, GF.rows[1].Mark:GetPoint(1)) or false
GF.rows[1].Alt:Show()
GF.Layout()
res.fullAlt = select(1, GF.rows[1].Alt:GetPoint(1))
GF.rows[1].Alt:Hide()
Polestar.Set("ui.minimal", true)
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
	assert.deepEqual([slim.bare, slim.pill, slim.menuAtEdge, slim.fullW], [false, false, true, true], 'the slim bar: a ground, no pills, the star at the goal\'s edge as on the pill bar');
	assert.deepEqual([pill.bare, pill.pill, pill.lit], [true, true, true], 'the pill bar: a bare window, the live goal on a lit pill');
	assert.deepEqual([pill.menuAtEdge, pill.tickLeft, pill.fullW], [true, true, true], 'the menu button at the edge, the tick box left of it, the goal full width');
	assert.deepEqual([slim.icon, pill.icon], ['emblem', 'emblem'], "the menu button is Polestar's star on both bars");
	assert.deepEqual([slim.mid, pill.mid, back.mid], ['TOPLEFT/RIGHT', 'LEFT/RIGHT', 'TOPLEFT/RIGHT'], "the tick box on the goal's middle on both bars; the glyph on the pill's middle, on the first line again when it goes");
	assert.deepEqual([slim.starMid, back.starMid, slim.starSize], [true, true, 20], "the slim bar's star on the goal's middle, with the tick box, and a size up");
	assert.deepEqual([slim.alt, pill.alt, out.fullAlt], ['RIGHT', 'RIGHT', 'TOPRIGHT'], "the row's other buttons on the goal's middle with the tick box in super compact, on the first line in the full window");
	assert.deepEqual([slim.drawn, pill.drawn], [0, 0], 'no hairline by the star on either bar');
	for (const [bar, g] of [['slim', slim], ['pill', pill]]) {
		assert.equal(g.starGap, 8, `${bar}: the star's glyph 8 px from the tick box`);
		assert.ok(Math.abs(g.altGap - 8) <= 0.5, `${bar}: the ↻ glyph 8 px from the tick box (${g.altGap})`);
	}
	assert.ok(pill.clear >= 0, `the goal's text stops short of the tick box (${pill.clear} px)`);
	assert.ok(pill.hereRows >= 1 && pill.herePills === pill.hereRows, `every While you are here row on a pill (${pill.herePills}/${pill.hereRows}, slim ${slim.hereRows})`);
	assert.deepEqual([pill.panel, pill.ring], [0, true], 'no panel behind them; a ring by their heading');
	assert.equal(out.noguide, false, 'with no step on screen the window has its ground');
	assert.deepEqual([back.bare, back.pill, back.ring, back.icon], [false, false, false, 'emblem'], 'off again: the slim bar as it was');
	assert.equal(back.textW, slim.textW);
	assert.deepEqual([slim.mark, out.fullMark], ['3/-6', '0/-3'], "the arrow's mark in from the edge and short of the corners in super compact (a rounded window's), at the edge in the full window");
	assert.ok(slim.ground > 0, `the slim bar's list has the skin's panel under it (${slim.ground} regions)`);
	assert.equal(pill.ground, 0, "the pill bar's list has no ground: its rows are pills");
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

// A walk of waypoints (Mount Hyjal's way in): the full window lists every one;
// super compact the one the arrow leads to, then the next once it is reached.
test('super compact shows one goal, the next one once it is done', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.setLevel(5)
w.setZone("Elwynn Forest", "")
w.moveTo(1429, 47.6, 70.0)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/walk", pack = "test", title = "Walk", minLevel = 1, maxLevel = 10, steps = {
	{ title = "The way in", goals = {
		{ t = "goto", map = 1429, x = 40, y = 40, text = "The road" },
		{ t = "goto", map = 1429, x = 30, y = 30, text = "The mouth" },
		{ t = "goto", map = 1429, x = 20, y = 20, text = "Into the zone" },
	} },
	{ title = "Wolves", goals = { { t = "kill", target = "Young Wolf", npc = 299, count = 8, quest = 33, oi = 1, map = 1429, x = 60, y = 60 } } },
} })
Polestar.CharState().welcomeSeen = 1
stub.login()
Polestar.Engine.SetGuide("test/walk")
stub.advance(0.6)
Polestar.Set("ui.shown", true)
local GF = Polestar.UI.GuideFrame
local function rows()
	GF.Render(); GF.Layout(); stub.advance(1)
	local t = {}
	for _, r in ipairs(GF.rows) do if r:IsShown() then t[#t + 1] = r.Text:GetText() end end
	return t
end
local out = { full = rows() }
Polestar.Set("ui.minimal", true)
Polestar.Set("ui.minimalPill", true)
out.mini = rows()
w.moveTo(1429, 40, 40)
stub.advance(1)
out.next = rows()
-- A skin takes the current goal off the list (Skin API hooks.guideTakes): the first goal left shows instead.
local T = Polestar.Theme
local hookValue = T.SkinHookValue
T.SkinHookValue = function(name, goal, ...)
	if name == "guideTakes" then return true, goal.index == 2 or nil end
	return hookValue(name, goal, ...)
end
out.taken = rows()
emit(out)` }).emitted;
	assert.equal(out.full.length, 3, `the full window lists the walk (${out.full.join(' | ')})`);
	assert.equal(out.mini.length, 1, `super compact one goal (${out.mini.join(' | ')})`);
	assert.match(out.mini[0], /The road/);
	assert.equal(out.next.length, 1, `still one goal (${out.next.join(' | ')})`);
	assert.match(out.next[0], /The mouth/, 'the next waypoint once the first is reached');
	assert.equal(out.taken.length, 1, `a skin taking the current goal leaves the next one (${out.taken.join(' | ')})`);
	assert.doesNotMatch(out.taken[0], /The mouth/);
});

// Atlas dresses While you're here as a card of its own; in super compact it leaves the line to Polestar: the
// count on the heading, one line's height, the heading where Polestar puts it, and on the pill bar no panel
// behind it (Atlas gives its faded panel back solid; Polestar paints it again).
test('under Atlas, super compact keeps While you are here to one counted line', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar', { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] }],
		script: SCRIPT.replace('emit(out)', `
Polestar.Set("ui.skin", "atlas")
Polestar.Theme.SetLayout("atlas")
Polestar.Set("ui.compact", true)
local full = snap()
Polestar.Set("ui.minimal", true)
local mini = snap()
local _, rel = P.here.Label:GetPoint(1)
Polestar.Set("ui.minimalPill", true)
snap()
local panelA = select(4, P.here.Panel:GetVertexColor())
emit({ full = full, mini = mini, labelOnBody = rel == P.here.Body, panelA = panelA, failed = Polestar.Theme.LayoutInfo("atlas").failed or false })`) }).emitted.at(-1);
	assert.equal(out.failed, false, 'no hook failed');
	assert.match(out.mini.label, new RegExp(`^While you're here \\(${out.full.rows}\\)$`), `the heading counts the rows (${out.mini.label})`);
	assert.equal(out.labelOnBody, true, 'the heading stays on the panel, not on the hidden list');
	assert.ok(out.mini.hereH < out.full.hereH, `one line's height (${out.mini.hereH} < ${out.full.hereH})`);
	assert.equal(out.panelA, 0, 'the pill bar draws no panel behind the line');
});

// Atlas in super compact: an optional goal stays in the window, under its one-goal rule (no Optional card over
// it), and on a step with no goal the header's title keeps clear of the pill's star.
test('under Atlas, super compact keeps optional goals in the window and the title clear of the star', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar', { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] }], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.setLevel(5)
w.setZone("Elwynn Forest", "")
w.moveTo(1429, 47.6, 70.0)
w.onQuest(33, { { required = 8, fulfilled = 2 } }, "Wolves Across the Border")
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/atlas", pack = "test", title = "Atlas", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Wolves", goals = {
		{ t = "kill", target = "Young Wolf", npc = 299, count = 8, quest = 33, oi = 1, map = 1429, x = 60, y = 60 },
		{ t = "goto", map = 1429, x = 40, y = 40, text = "The side path", optional = true },
	} },
	{ title = "The Maclure Vineyards: kill these as you go by on the road", goals = { { t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 999, oi = 1, map = 1429, x = 47.6, y = 35.1 } } },
} })
Polestar.CharState().welcomeSeen = 1
stub.login()
Polestar.Engine.SetGuide("test/atlas")
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "atlas")
Polestar.Theme.SetLayout("atlas")
Polestar.Set("ui.minimal", true)
Polestar.Set("ui.minimalPill", true)
local GF = Polestar.UI.GuideFrame
local function draw() GF.Render(); GF.Layout(); stub.advance(1); GF.Layout() end
draw()
local out = { rows = {}, cards = {} }
for _, r in ipairs(GF.rows) do if r:IsShown() then out.rows[#out.rows + 1] = r.Text:GetText() end end
local function texts(f, list)
	for _, rg in ipairs({ f:GetRegions() }) do
		if rg:GetObjectType() == "FontString" and rg:IsVisible() and (rg:GetText() or "") ~= "" then list[#list + 1] = rg:GetText() end
	end
	for _, c in ipairs({ f:GetChildren() }) do if c:IsVisible() then texts(c, list) end end
end
if PolestarGuideFrameCards then texts(PolestarGuideFrameCards, out.cards) end
Polestar.Engine.Goto(2)
draw()
local name, star = GF.parts.person.Name, GF.mini.Menu
out.person = GF.parts.person:IsShown()
-- Offsets in the card: the star right of it (TOPLEFT at its TOPRIGHT), or on the header's right edge (RIGHT).
local _, _, _, nx = name:GetPoint(1)
local sp, _, _, sx = star:GetPoint(1)
local cw = GF.parts.card:GetWidth()
out.cw, out.nameRight, out.starLeft = cw, nx + name:GetWidth(), cw + sx - (sp:find("LEFT") and 0 or star:GetWidth())
out.failed = Polestar.Theme.LayoutInfo("atlas").failed or false
out.n, out.rows, out.cards = #out.rows, table.concat(out.rows, " | "), table.concat(out.cards, " | ")
emit(out)` }).emitted;
	assert.equal(out.failed, false, "no hook failed");
	assert.equal(out.n, 1, `one goal, the one in front of you (${out.rows})`);
	assert.match(out.rows, /Young Wolf/);
	assert.doesNotMatch(out.cards, /side path/i, "no card over the window repeats it");
	assert.equal(out.person, true, 'a step with no goal shows its header');
	assert.ok(out.cw > 200, `the card has its width (${out.cw})`);
	assert.ok(out.nameRight <= out.starLeft, `the title ends before the star (${out.nameRight} <= ${out.starLeft})`);
});
