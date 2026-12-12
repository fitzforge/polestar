'use strict';
// Tab styles (addon/Polestar/UI/TabStyles): with edge tabs the window's lines
// along the tabs' edge are cut under the active tab (drawn again as two
// pieces), and come back whole, at their own alpha, with another style.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SCRIPT = `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/tabs", pack = "test", title = "Tabs", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.border", true)
Polestar.Set("guideWindow.border", true)
Polestar.Set("guideWindow.tabs", true)
local GF = Polestar.UI.GuideFrame
local function draw() GF.Layout(); if GF.Render then GF.Render() end; stub.advance(1) end
local F = _G.PolestarGuideFrame
local function state()
	local top = F.psBorder and F.psBorder[1]
	local pieces, pieceAlpha = 0, nil
	for _, r in ipairs({ F:GetRegions() }) do
		if r ~= top and r:IsShown() and r.GetVertexColor and top and r:GetHeight() == top:GetHeight() and r:GetAlpha() ~= 0 then
			local a, b = { r:GetVertexColor() }, { top:GetVertexColor() }
			if a[1] == b[1] and a[2] == b[2] and a[3] == b[3] and r:GetDrawLayer() == top:GetDrawLayer() and select(2, r:GetDrawLayer()) == select(2, top:GetDrawLayer()) then pieces = pieces + 1; pieceAlpha = select(4, r:GetVertexColor()) end
		end
	end
	-- A texture's alpha is its colour's (as in the client).
	return { border = top ~= nil and top:IsShown(), alpha = top and select(4, top:GetVertexColor()), pieces = pieces, pieceAlpha = pieceAlpha }
end
local first = state()
Polestar.Set("guideWindow.tabStyle", "edge"); draw()
local edge = state()
Polestar.Set("guideWindow.tabStyle", "underline"); draw()
local underline = state()
-- The strip in compact mode stands as edge tabs; back out of it, the line
-- has its own alpha again.
Polestar.Set("guideWindow.tabStyle", "strip"); draw()
Polestar.Set("ui.compact", true); draw()
local compact = state()
Polestar.Set("ui.compact", false); draw()
local stripped = state()
Polestar.Set("guideWindow.tabStyle", "underline")
emit({ first = first, edge = edge, underline = underline, compact = compact, strip = stripped })`;

test('edge tabs cut the window border under the active tab; another style gives it back whole', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: SCRIPT }).emitted;
	assert.equal(out.edge.border, true, JSON.stringify(out));
	assert.equal(out.edge.alpha, 0, 'the whole line is hidden under edge tabs');
	assert.ok(out.edge.pieces >= 2, `two pieces stand for it: ${JSON.stringify(out)}`);
	assert.ok(out.first.alpha > 0, `the line's own alpha: ${out.first.alpha}`);
	assert.equal(out.underline.alpha, out.first.alpha, 'whole again with another style, at its own alpha (not 1)');
	assert.equal(out.edge.pieceAlpha, out.first.alpha, 'the pieces at the line\'s own alpha');
	assert.equal(out.compact.alpha, 0, 'compact mode: the strip as edge tabs cuts it');
	assert.equal(out.compact.pieceAlpha, out.first.alpha, 'and its pieces at its alpha');
	assert.ok(out.compact.pieces >= 2, 'two pieces stand for it');
	assert.equal(out.strip.alpha, out.first.alpha, 'out of compact mode: its own alpha again');
});

// The side strip and the edge tabs wear the window's own paint, in every
// look: the strip's line on the window's side is open, and the window's left
// line is cut beside the lit tab, so the two read as one shape.
test('the side strip and edge tabs take the window paint in every look, the lit tab joined to the window, no shadow of their own', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\); draw\(\)[\s\S]*$/, `
		local Theme = Polestar.Theme
		local out = {}
		for _, c in ipairs(Theme.SkinChoices()) do
			Polestar.Set("ui.skin", c.value)
			Polestar.Set("guideWindow.tabStyle", "strip"); draw()
			local own = GF.TabStyleFrames()
			local s = own.side
			local sb = rawget(s, "psBorder")
			local left = F.psBorder and F.psBorder[3]
			local below = not (rawget(s, "psShadow") and s.psShadow:IsShown())
			local leftCut = left == nil or left:GetAlpha() == 0
			Polestar.Set("guideWindow.tabStyle", "edge"); draw()
			local tab = own.edge.tabs[1]
			local tb = rawget(tab, "psBorder")
			out[#out + 1] = { skin = c.value, painted = s.psSkin ~= nil and s.psSkin.skin ~= nil, below = below,
				open = sb == nil or sb[4]:GetAlpha() == 0, leftCut = leftCut,
				tabPainted = tab.psSkin ~= nil, tabFoot = tb == nil or tb[2]:GetAlpha() == 0,
				tabBelow = not (rawget(tab, "psShadow") and tab.psShadow:IsShown()) }
		end
		Polestar.Set("guideWindow.tabStyle", "underline"); draw()
		emit({ looks = out, whole = F.psBorder and F.psBorder[3]:GetAlpha() })`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	assert.ok(out.looks.length >= 3, `looks tried: ${out.looks.length}`);
	for (const l of out.looks) {
		assert.deepEqual(l, { skin: l.skin, painted: true, below: true, open: true, leftCut: true, tabPainted: true, tabFoot: true, tabBelow: true }, l.skin);
	}
	assert.equal(out.whole, 1, 'with the underline style the left line is whole again');
});

// Down the right side: the same strip outside the window's right edge, in
// every look. Its line on the window's side (its left one) is open and the
// window's right line is cut beside the lit tab; the accent mark and the
// tab's menu are on the outer side. Switching sides gives each line back.
test('the right side strip stands outside the right edge, joined to the window; switching sides gives the lines back', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\); draw\(\)[\s\S]*$/, `
		Polestar.RegisterGuide({ id = "test/tabs2", pack = "test", title = "Tabs two", minLevel = 1, maxLevel = 20,
			steps = { { goals = { { t = "accept", quest = 33, title = "Wolves Across the Border" } } } } })
		Polestar.Engine.OpenTab("test/tabs2", false)
		stub.advance(0.6)
		local Theme = Polestar.Theme
		-- A line's alpha is its colour's (the client's; the stub's GetAlpha keeps only SetAlpha's).
		local function va(t) return select(4, t:GetVertexColor()) end
		local function at(f, point, relPoint)
			local p, rel, rp = f:GetPoint(1)
			return p == point and rel == F and rp == relPoint
		end
		local out = {}
		for _, c in ipairs(Theme.SkinChoices()) do
			Polestar.Set("ui.skin", c.value)
			Polestar.Set("guideWindow.tabStyle", "underline"); draw()
			local wb = F.psBorder
			local own3, own4 = wb and va(wb[3]), wb and va(wb[4])
			Polestar.Set("guideWindow.tabStyle", "strip"); draw()
			Polestar.Set("guideWindow.tabStyle", "stripRight"); draw()
			local s = GF.TabStyleFrames().side
			local sb = rawget(s, "psBorder")
			local on
			for _, b in ipairs(s.tabs) do if b:IsShown() and b.psActive then on = b end end
			local ol, ot, oR = GF.TabsOutside()
			local r = { skin = c.value,
				outside = at(s, "TOPLEFT", "TOPRIGHT"),
				open = sb == nil or va(sb[3]) == 0,
				outerLine = sb == nil or not sb[4]:IsShown() or va(sb[4]) == va(sb[1]),
				rightCut = wb == nil or va(wb[4]) == 0,
				leftBack = wb == nil or va(wb[3]) == own3,
				mark = on ~= nil and on.Bar:GetPoint(1) == "TOPRIGHT",
				menu = on ~= nil and on.psMenuAt.point == "TOPLEFT" and on.psMenuAt.relPoint == "TOPRIGHT",
				reach = ol == 0 and ot == 0 and oR > 0 }
			Polestar.Set("guideWindow.tabStyle", "strip"); draw()
			r.leftOpen = sb == nil or va(sb[4]) == 0
			r.rightBack = wb == nil or va(wb[4]) == own4
			r.leftOutside = at(s, "TOPRIGHT", "TOPLEFT")
			out[#out + 1] = r
		end
		Polestar.Set("guideWindow.tabStyle", "underline"); draw()
		emit({ looks = out })`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	assert.ok(out.looks.length >= 3, `looks tried: ${out.looks.length}`);
	for (const l of out.looks) {
		assert.deepEqual(l, { skin: l.skin, outside: true, open: true, outerLine: true, rightCut: true, leftBack: true, mark: true, menu: true, reach: true,
			leftOpen: true, rightBack: true, leftOutside: true }, l.skin);
	}
});

// Compact mode keeps the player's tab style: the strip down either side stands
// as the edge tabs above the window, edge and the switcher stay; underline
// gives way to the slim strip, and only with two guides open.
test('compact mode keeps the tab style; strip goes on the top edge; underline is the slim strip from two tabs', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\)[\s\S]*$/, `
Polestar.RegisterGuide({ id = "test/tabs2", pack = "test", title = "Tabs two", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 33, title = "Wolves Across the Border" } } } } })
local function at(style, compact)
	Polestar.Set("guideWindow.tabStyle", style)
	Polestar.Set("ui.compact", compact)
	draw()
	return { style = GF.TabStyle() or false, strip = GF.StripShown() }
end
local out = {}
for _, s in ipairs({ "underline", "switcher", "edge", "strip", "stripRight" }) do out[s .. "1"] = at(s, true) end
Polestar.Engine.OpenTab("test/tabs2", false)
stub.advance(0.6)
for _, s in ipairs({ "underline", "switcher", "edge", "strip", "stripRight" }) do
	out[s .. "2"] = at(s, true)
	out[s .. "Full"] = at(s, false)
end
emit(out)`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	assert.deepEqual(out.underline1, { style: false, strip: false }, 'one guide: the navigator names it');
	assert.deepEqual(out.underline2, { style: false, strip: true }, 'two guides: the slim strip');
	assert.deepEqual(out.underlineFull, { style: 'underline', strip: true });
	for (const s of ['switcher', 'edge']) {
		assert.deepEqual(out[`${s}2`], { style: s, strip: false }, `${s} in compact mode`);
		assert.deepEqual(out[`${s}Full`], { style: s, strip: false }, `${s} out of it`);
	}
	for (const s of ['strip', 'stripRight']) {
		assert.deepEqual(out[`${s}1`], { style: 'edge', strip: false }, `${s} in compact mode: the edge tabs`);
		assert.deepEqual(out[`${s}2`], { style: 'edge', strip: false });
		assert.deepEqual(out[`${s}Full`], { style: s, strip: false }, `${s} out of compact mode`);
	}
});

// The edge tabs join the window without a seam: they take its ground colour
// and border setting, the house look's shade under a tab's foot is gone, and
// the tabs not lit stand just past the window's own lines (a thick border, the
// shade), so its edge runs whole under them; the lit one stands on the edge.
test('edge tabs join the window: its ground and border, no shade at the foot, the unlit ones past its edge', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\)[\s\S]*$/, `
Polestar.RegisterGuide({ id = "test/tabs2", pack = "test", title = "Tabs two", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 33, title = "Wolves Across the Border" } } } } })
Polestar.Engine.OpenTab("test/tabs2", false)
stub.advance(0.6)
Polestar.Set("ui.skin", "polestar")
Polestar.Set("ui.borderSize", 3)
Polestar.Set("guideWindow.bgColor", { 0.2, 0.3, 0.4 })
local px = Polestar.Theme.Pixel(F)
local function at(style, compact)
	Polestar.Set("ui.style", style)
	Polestar.Set("ui.compact", compact)
	Polestar.Set("guideWindow.tabStyle", "edge"); draw(); draw()
	local e = GF.TabStyleFrames().edge
	local on, off
	for _, b in ipairs(e.tabs) do
		if b:IsShown() then if b.psActive then on = b else off = b end end
	end
	local function lift(b) return select(5, b:GetPoint(1)) end
	local sk = rawget(on, "psSkin")
	local shade = sk and sk.edge and sk.edge[3]
	local fe = rawget(F, "psSkin") and F.psSkin.edge
	return { bare = on.psBare == F.psBare, color = on.psBgColor == F.psBgColor and on.psBgColor ~= nil,
		noBorder = on.psNoBorder == F.psNoBorder, footShade = shade == nil or shade:GetAlpha() == 0,
		onLift = lift(on), offLift = lift(off), addLift = lift(e.Add),
		windowShade = fe and fe[2] and fe[2]:IsShown() or false }
end
local out = { opaque = at("standard", true), full = at("standard", false), clear = at("transparent", true) }
Polestar.Set("guideWindow.border", false)
out.noBorder = at("standard", true)
out.noBorder.tabBorder = GF.TabStyleFrames().edge.tabs[1].psNoBorder
out.px = px
emit(out)`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	for (const k of ['opaque', 'full', 'noBorder']) {
		const o = out[k];
		assert.equal(o.bare, true, `${k}: ${JSON.stringify(o)}`);
		assert.equal(o.color, true, `${k}: the window's ground colour on the tab`);
		assert.equal(o.noBorder, true, `${k}: the window's border setting on the tab`);
		assert.equal(o.footShade, true, `${k}: no shade under the tab's foot`);
		assert.equal(o.onLift, 0, `${k}: the lit tab stands on the window's edge`);
	}
	// A 3px border reaches two pixels past the edge, the shade one more.
	const past = 2 * out.px + (out.opaque.windowShade ? out.px : 0);
	assert.ok(Math.abs(out.opaque.offLift - past) < 1e-6, `unlit tab past the window's lines: ${JSON.stringify(out.opaque)}`);
	assert.ok(Math.abs(out.opaque.addLift - past) < 1e-6, 'the + tab too');
	assert.ok(Math.abs(out.full.offLift - past) < 1e-6, 'the same out of compact mode');
	assert.equal(out.clear.bare, true, 'transparent: the tab is bare with the window');
	assert.equal(out.clear.offLift, 0, 'transparent: no lines to stand past');
	assert.equal(out.noBorder.tabBorder, true, 'no window border: none on the tab');
	assert.ok(out.noBorder.offLift <= out.px + 1e-6, 'no border: past the shade alone');
});

test('Default tab style: nothing saved, so the layout\'s style shows and follows the layout', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
stub.login()
local P = Polestar
P.Set("guideWindow.tabStyle", "edge")
local saved = P.Get("guideWindow.tabStyle")
P.SetLayoutDefaults({ ["guideWindow.tabStyle"] = "strip" })
local kept = P.Get("guideWindow.tabStyle")
-- The Default choice: nothing stored.
P.Set("guideWindow.tabStyle", nil)
local layout = P.Get("guideWindow.tabStyle")
local stored = P.GetStored("guideWindow.tabStyle")
P.SetLayoutDefaults(nil)
emit({ saved = saved, kept = kept, layout = layout, stored = stored == nil, base = P.Get("guideWindow.tabStyle") })` }).emitted;
	assert.equal(out.saved, 'edge');
	assert.equal(out.kept, 'edge', 'a saved style beats the layout\'s default');
	assert.equal(out.layout, 'strip', 'Default shows the layout\'s style');
	assert.equal(out.stored, true, 'Default stores nothing');
	assert.equal(out.base, 'underline', 'and follows the layout back to Polestar\'s own');
});

// Three tabs in a narrow window: the tabs not in view keep a few letters of
// their title, the level range gives way first (a range with no name tells
// nothing).
test('a narrow tab keeps its title before its level range', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\)[\s\S]*$/, `
for i = 2, 3 do
	Polestar.RegisterGuide({ id = "test/tabs" .. i, pack = "test", title = "Westfall and the Dead Mines " .. i, minLevel = 10, maxLevel = 20,
		steps = { { goals = { { t = "accept", quest = 30 + i, title = "Quest " .. i } } } } })
end
Polestar.Set("guideWindow.tabStyle", "underline")
Polestar.Engine.OpenTab("test/tabs2", false)
Polestar.Engine.OpenTab("test/tabs3", false)
stub.advance(0.6)
F:SetWidth(300)
draw()
local strip
for _, c in ipairs({ F:GetChildren() }) do if type(c) == "table" and c.psCount then strip = c end end
local tabs = {}
for _, b in ipairs({ strip:GetChildren() }) do
	if type(b) == "table" and type(rawget(b, "Label")) == "table" and type(rawget(b, "Range")) == "table" and b:IsShown() then
		tabs[#tabs + 1] = { title = b.Label:IsShown() and b.Label:GetWidth() or 0, full = b.psTitleW, range = b.Range:IsShown(), w = b:GetWidth() }
	end
end
emit({ n = strip.psCount, tabs = tabs })`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	assert.equal(out.n, 3, JSON.stringify(out));
	assert.equal(out.tabs.length, 3, JSON.stringify(out));
	for (const t of out.tabs) {
		assert.ok(t.title >= 1, `every tab shows some of its title: ${JSON.stringify(out.tabs)}`);
		if (t.range) assert.ok(t.title >= Math.min(t.full, 30), `a range shows only beside a few letters of the title: ${JSON.stringify(t)}`);
	}
});

// A game look leaves its frame open on the window's side of the side strip
// (Theme.KitOpen), and in Classic stretches its tile there. In the
// transparent style the tabs are bare like the window, in every skin: no
// ground, no frame, on the strip, its unlit tabs and the edge tabs; the lit
// tab keeps only its mark.
test('transparent: the side strip and edge tabs draw no ground or frame in any skin', () => {
	const fs = require('node:fs');
	const path = require('node:path');
	// Our skins are folders of Polestar_Skins since 0.4.3 (#3507): one add-on, every skin inside.
	const ownSkins = fs.readdirSync(path.join(__dirname, '..', 'addon', 'Polestar_Skins', 'Skins')).sort();
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\)[\s\S]*$/, `
Polestar.RegisterGuide({ id = "test/tabs2", pack = "test", title = "Tabs two", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 33, title = "Wolves Across the Border" } } } } })
Polestar.Engine.OpenTab("test/tabs2", false)
stub.advance(0.6)
Polestar.Theme._testShowHidden = true
-- Every texture under f that would draw: shown up the chain, not clear.
local function painted(f, out, name)
	if not f:IsShown() then return end
	for _, r in ipairs({ f:GetRegions() }) do
		if r:GetObjectType() == "Texture" and r:IsShown() and (r:GetDrawLayer() == "BACKGROUND" or r:GetDrawLayer() == "BORDER") then
			local a = r:GetAlpha() * (select(4, r:GetVertexColor()) or 1)
			if a > 0.01 then out[#out + 1] = name .. ":" .. tostring(r:GetTexture()) end
		end
	end
	-- The lit tab keeps its mark (the accent bar, or a skin's own: Lanterns' pill).
	for i, c in ipairs({ f:GetChildren() }) do if not c.psActive then painted(c, out, name .. "." .. i) end end
end
local res = {}
for _, c in ipairs(Polestar.Theme.SkinChoices()) do
	Polestar.Set("ui.skin", c.value)
	for _, style in ipairs({ "standard", "transparent" }) do
		Polestar.Set("ui.style", style)
		for _, tabs in ipairs({ "strip", "stripRight", "edge" }) do
			Polestar.Set("guideWindow.tabStyle", tabs); draw(); draw()
			local fr = GF.TabStyleFrames()
			local f = tabs == "edge" and fr.edge or fr.side
			local out, own = {}, {}
			painted(f, out, tabs)
			-- What the window itself still draws (a skin's marks of its
			-- extent while transparent: Lumen's corner ticks): the tabs may
			-- draw that too, nothing else.
			local win = {}
			for _, r in ipairs({ F:GetRegions() }) do
				if r:GetObjectType() == "Texture" and r:IsShown() and (r:GetDrawLayer() == "BACKGROUND" or r:GetDrawLayer() == "BORDER") then
					local a = r:GetAlpha() * (select(4, r:GetVertexColor()) or 1)
					if a > 0.01 then win[tostring(r:GetTexture())] = true end
				end
			end
			for _, k in ipairs(out) do
				if not win[k:match(":(.*)$")] then own[#own + 1] = k end
			end
			res[#res + 1] = { skin = c.value, style = style, tabs = tabs, shown = f:IsShown(), bare = F.psBare and true or false, painted = out, own = own }
		end
	end
end
emit(res)`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar', 'Polestar_Skins'], script }).emitted;
	const skins = new Set(out.map((r) => r.skin));
	for (const k of ['polestar', 'classic', 'forever']) assert.ok(skins.has(k), `${k} among the skins: ${[...skins]}`);
	assert.ok(skins.size >= 4 + ownSkins.length, `every skin of Polestar_Skins: ${[...skins]}`);
	for (const r of out) {
		const at = `${r.skin} ${r.style} ${r.tabs}`;
		assert.equal(r.shown, true, `${at}: shown`);
		if (r.style === 'transparent') {
			assert.equal(r.bare, true, at);
			assert.deepEqual(Object.values(r.own), [], `${at}: nothing painted under the tabs the window does not paint`);
		}
	}
	// The opaque look has its ground (the check sees a painted ground).
	assert.ok(out.some((r) => r.style === 'standard' && Object.values(r.painted).length > 0), 'an opaque strip draws its ground');
});

// Lanterns' lit tab spills a pool of light: below a tab in a row, and out
// past the outer side of a side-strip tab (parts.side), its inner half
// ending inside the tab, so down either side none of it lies on the window.
test('a lit side-strip tab tells its side; Lanterns pours its pool outward, off the window, down either side', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\)[\s\S]*$/, `
Polestar.RegisterGuide({ id = "test/tabs2", pack = "test", title = "Tabs two", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 33, title = "Wolves Across the Border" } } } } })
Polestar.Engine.OpenTab("test/tabs2", false)
stub.advance(0.6)
Polestar.Set("ui.skin", "lanterns")
local res = {}
for _, tabs in ipairs({ "strip", "stripRight", "edge" }) do
	Polestar.Set("guideWindow.tabStyle", tabs); draw(); draw()
	local fr = GF.TabStyleFrames()
	local lit
	for _, b in ipairs((tabs == "edge" and fr.edge or fr.side).tabs) do if b:IsShown() and b.psActive then lit = b end end
	local pool = lit and Polestar.Theme.SkinKit.store(lit)["glow:pool"]
	local point, rel, relPoint, x, y
	if pool then point, rel, relPoint, x, y = pool:GetPoint(1) end
	res[tabs] = { side = lit and lit.psParts.side, shown = pool and pool:IsShown(), at = relPoint, onTab = rel == lit, x = x, y = y,
		w = pool and pool:GetWidth(), h = pool and pool:GetHeight(), tabW = lit and lit:GetWidth() }
end
emit(res)`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar', 'Polestar_Skins'], script }).emitted;
	assert.equal(out.strip.side, 'left', JSON.stringify(out));
	assert.equal(out.stripRight.side, 'right');
	assert.equal(out.edge.side, undefined, 'an edge tab stands on no side');
	for (const [tabs, outer, dir] of [['strip', 'LEFT', -1], ['stripRight', 'RIGHT', 1]]) {
		const p = out[tabs];
		assert.equal(p.shown, true, `${tabs}: the lit tab's pool`);
		assert.equal(p.onTab, true, `${tabs}: on the tab`);
		assert.equal(p.at, outer, `${tabs}: centred on the tab's outer side: ${JSON.stringify(p)}`);
		assert.ok(p.x * dir >= 0, `${tabs}: pushed outward, not in: ${p.x}`);
		// Its inner half reaches back over the tab, no further: the window starts past the tab.
		assert.ok(p.w / 2 - Math.abs(p.x) <= p.tabW, `${tabs}: the pool's inner half (${p.w / 2 - Math.abs(p.x)}) ends inside the tab (${p.tabW})`);
	}
	assert.equal(out.edge.at, 'BOTTOM', 'a tab on the top edge keeps its pool below it');
});

// A tab's menu moves it along its strip: up and down in the side strip,
// left and right in the styles along the top.
test('the tab menu moves a side-strip tab up and down, other tabs left and right', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\)[\s\S]*$/, `
Polestar.RegisterGuide({ id = "test/tabs2", pack = "test", title = "Tabs two", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 33, title = "Wolves Across the Border" } } } } })
Polestar.Engine.OpenTab("test/tabs2", false)
stub.advance(0.6)
Polestar.Widgets.ShowMenu = function(anchor, items) stub.lastMenu = items end
local function moves(tab)
	GF.TabMenu(tab)
	local out = {}
	for _, it in ipairs(stub.lastMenu or {}) do
		if it.text:find("^Move") then out[#out + 1] = { text = it.text, icon = it.icon } end
	end
	return out
end
Polestar.Set("guideWindow.tabStyle", "strip"); draw()
local strip = moves(GF.TabStyleFrames().side.tabs[1])
Polestar.Set("guideWindow.tabStyle", "stripRight"); draw()
local right = moves(GF.TabStyleFrames().side.tabs[1])
Polestar.Set("guideWindow.tabStyle", "edge"); draw()
local edge = moves(GF.TabStyleFrames().edge.tabs[1])
Polestar.Set("guideWindow.tabStyle", "underline"); draw()
local underline = moves(GF.tabs[1])
emit({ strip = strip, right = right, edge = edge, underline = underline })`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	const across = [{ text: 'Move left', icon: 'chevron-left' }, { text: 'Move right', icon: 'chevron-right' }];
	assert.deepEqual(out.strip, [{ text: 'Move up', icon: 'chevron-up' }, { text: 'Move down', icon: 'chevron-down' }]);
	assert.deepEqual(out.right, out.strip, 'the right side strip moves up and down too');
	assert.deepEqual(out.edge, across);
	assert.deepEqual(out.underline, across);
});

// The settings preview's copy over a stand-in engine with no step total (tests/lua/stub_ui.lua's) draws its
// navigator's count, a profession tab's section counter included, without an error.
test('a copy of the window draws its tabs and step count over an engine with no step total', () => {
	const [out] = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `uistub.install()
stub.login()
Polestar.UI.LoadOptions()
local GF = Polestar.UI.GuideFrame
uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 }, { uistub.stormwindRep, 2 } }, 2)
stub.advance(1)
local content = {}
for _, k in ipairs(GF.CONTENT) do
	content[k] = function(...) local E = Polestar.Engine; if E[k] then return E[k](...) end end
end
local copy = GF.Copy(UIParent, content)
Polestar.Set("guideWindow.tabStyle", "strip"); stub.advance(1)
copy.Draw()
emit({ count = copy.parts.nav.Steps.Count:GetText(), side = copy.parts.tabSide ~= nil and copy.parts.tabSide:IsShown() })`,
	}).emitted;
	assert.equal(typeof out.count, 'string');
	assert.equal(out.side, true);
});

// The strip's first cut after the window had no lines (the transparent
// style, or a look change with no repaint after the cut): the pieces above
// and below the lit tab, and the line given back afterwards, keep the
// line's own alpha, not 1 (a bright line down the window's left edge).
test('the side strip cut first made after the transparent style keeps the left line at its own alpha', () => {
	const script = SCRIPT.replace(/Polestar\.Set\("guideWindow\.tabStyle", "edge"\); draw\(\)[\s\S]*$/, `
		Polestar.Set("guideWindow.tabStyle", "strip")
		Polestar.Set("ui.style", "transparent"); draw()
		Polestar.Set("ui.style", "standard"); draw()
		local border = F.psBorder
		local left = border[3]
		local own = {}
		for _, t in ipairs(border) do own[t] = true end
		local cut = { line = select(4, left:GetVertexColor()), pieces = {} }
		for _, r in ipairs({ F:GetRegions() }) do
			if not own[r] and r:IsShown() and r.GetVertexColor and r:GetWidth() == left:GetWidth() and r:GetLeft() == left:GetLeft()
				and r:GetDrawLayer() == left:GetDrawLayer() and select(2, r:GetDrawLayer()) == select(2, left:GetDrawLayer()) then
				cut.pieces[#cut.pieces + 1] = select(4, r:GetVertexColor())
			end
		end
		Polestar.Set("guideWindow.tabStyle", "underline"); draw()
		emit({ cut = cut, whole = select(4, left:GetVertexColor()), first = first.alpha })`);
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script }).emitted;
	assert.ok(out.first > 0 && out.first < 1, `the line's own alpha: ${out.first}`);
	assert.equal(out.cut.line, 0, 'the whole line is hidden beside the strip');
	assert.equal(out.cut.pieces.length, 2, `two pieces stand for it: ${JSON.stringify(out)}`);
	for (const a of out.cut.pieces) assert.equal(a, out.first, 'each piece at the line\'s own alpha');
	assert.equal(out.whole, out.first, 'whole again with the underline style, at its own alpha');
});
