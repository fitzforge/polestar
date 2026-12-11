'use strict';
// Regression tests for Lookup search & source-list rendering efficiency,
// Atlas layout/theme repaint efficiency, and Theme.Font text-scope resolution
// without O(N^2) child-tree walks.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Lookup.Sources bounds route plans on wide NPC spawns while keeping nearest spawn ranked first', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, C, Lk = Polestar, Polestar.Codex, Polestar.Lookup
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1411, { name = "Durotar", c = 1, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
C.Register("meta", { sources = { "test" } })

local pts1, pts2 = {}, {}
for i = 1, 50 do
	-- Spawn #25 sits right next to the player (48.0, 42.0).
	local x = i == 25 and 480 or (100 + i * 15)
	local y = i == 25 and 420 or (100 + i * 12)
	pts1[#pts1 + 1] = tostring(x)
	pts1[#pts1 + 1] = tostring(y)
end
for i = 1, 10 do
	pts2[#pts2 + 1] = tostring(200 + i * 20)
	pts2[#pts2 + 1] = tostring(200 + i * 20)
end
C.Register("npc", "\\n1\\t\\tStormwind Guard",
	"\\n1\\t30;35;A;;;;;1429,," .. table.concat(pts1, ",") .. ";1411,," .. table.concat(pts2, ","), 1, 1)

local routeCalls, directCalls = 0, 0
P.TravelCost = function(a, b)
	routeCalls = routeCalls + 1
	return P.DirectTravelCost(a, b)
end
local realDirect = P.DirectTravelCost
P.DirectTravelCost = function(a, b)
	directCalls = directCalls + 1
	if a.map == b.map then
		return math.abs(a.x - b.x) + math.abs(a.y - b.y)
	end
	return realDirect and realDirect(a, b) or 600
end

local list = Lk.Sources("npc", 1)
local untimed = 0
for _, r in ipairs(list) do if r.travel == nil then untimed = untimed + 1 end end
emit({
	total = #list,
	routeCalls = routeCalls,
	directCalls = directCalls,
	untimed = untimed,
	bestX = list[1] and list[1].x,
	bestY = list[1] and list[1].y,
	bestMap = list[1] and list[1].map,
})`,
	}).emitted;
	assert.equal(out.total, 60, 'every spawn is still listed');
	assert.ok(out.routeCalls <= 13, `route plans stay bounded (${out.routeCalls}, expected <= 13)`);
	assert.equal(out.untimed, 0, 'every spawn still gets a travel estimate');
	assert.equal(out.bestMap, 1429);
	assert.equal(out.bestX, 48);
	assert.equal(out.bestY, 42);
});

test('UI.Lookup renders once per search and virtualizes large source lists without dropping detail rows', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, C, UI = Polestar, Polestar.Codex, Polestar.UI
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
C.Register("meta", { sources = { "test" } })

local pts = {}
for i = 1, 100 do
	pts[#pts + 1] = tostring(100 + (i * 7) % 800)
	pts[#pts + 1] = tostring(100 + (i * 11) % 800)
end
C.Register("npc", "\\n1\\t\\tStormwind Guard", "\\n1\\t30;35;A;;;;;1429,," .. table.concat(pts, ","), 1, 1)
C.RegisterIndex("npc", "\\2stormwind guard\\0011,,,15\\n")

UI.ShowLookup({ query = "" })
local renders = 0
local realRender = UI.Lookup.Render
UI.Lookup.Render = function(...)
	renders = renders + 1
	return realRender(...)
end

UI.Picker.SetQuery("stormwind guard")
stub.advance(0.2)

local d = UI.Lookup.details
local firstShown = 0
for _, r in ipairs(d.Rows) do if r:IsShown() then firstShown = firstShown + 1 end end

-- Scrolling down repaints later source indices using the same pooled rows.
local beforePool = #d.Rows
Polestar.Widgets.ScrollTo(d.Scroll, 1200)
d.psPaintSources()
local scrolledIndex = d.Rows[1] and d.Rows[1]:IsShown() and d.Rows[1].psIndex or 0

emit({
	renders = renders,
	detailSources = #(UI.Lookup.detail and UI.Lookup.detail.sources or {}),
	poolCreated = beforePool,
	poolAfterScroll = #d.Rows,
	firstShown = firstShown,
	scrolledIndex = scrolledIndex,
	selectedKind = UI.Lookup.Selected() and UI.Lookup.Selected().kind,
	selectedId = UI.Lookup.Selected() and UI.Lookup.Selected().id,
})`,
	}).emitted;
	assert.equal(out.renders, 1, 'typing a search runs LK.Render once, not twice');
	assert.equal(out.selectedKind, 'npc');
	assert.equal(out.selectedId, 1);
	assert.equal(out.detailSources, 100, 'all 100 sources are preserved in LK.detail.sources');
	assert.ok(out.poolCreated <= 14, `source row pool stays virtualized (${out.poolCreated} frames for 100 sources)`);
	assert.ok(out.poolAfterScroll <= 16, `scrolling reuses the pool (${out.poolAfterScroll} frames)`);
	assert.ok(out.scrolledIndex > 10, `scrolling updates rows to later sources (index ${out.scrolledIndex})`);
});

test('Theme.SetLayout announces each moved default while coalescing GuideFrame and Theme refreshes', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Skins'],
		login: false,
		// An account that has had Install: on Polestar's own layout, so SetLayout("atlas") moves Atlas's defaults.
		saved: { Polestar: 'PolestarDB = { schema = 1, welcomeSeen = 1 }' },
		script: `
local P, T, UI = Polestar, Polestar.Theme, Polestar.UI
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
stub.login()
P.Set("ui.shown", true)

local events, heard, refreshes, layouts, renders = {}, {}, 0, 0, 0
local origFire = P.Fire
P.Fire = function(ev, p, ...)
	events[ev] = (events[ev] or 0) + 1
	if ev == "SETTING_CHANGED" and type(p) == "string" then heard[p] = true end
	return origFire(ev, p, ...)
end
local origRefresh = T.Refresh
T.Refresh = function(...) refreshes = refreshes + 1; return origRefresh(...) end
local origLayout = UI.GuideFrame.Layout
UI.GuideFrame.Layout = function(...) layouts = layouts + 1; return origLayout(...) end
local origRender = UI.GuideFrame.Render
UI.GuideFrame.Render = function(...) renders = renders + 1; return origRender(...) end

T.SetLayout("atlas")
local onAtlas = {
	tabStyle = P.Get("guideWindow.tabStyle"),
	stepNum = P.Get("guideWindow.stepNumberSize"),
	upcoming = P.Get("ui.upcomingOpen"),
	heardTabStyle = heard["guideWindow.tabStyle"] == true,
	heardStepNum = heard["guideWindow.stepNumberSize"] == true,
	heardUpcoming = heard["ui.upcomingOpen"] == true,
	refreshes = refreshes,
	layouts = layouts,
	renders = renders,
	unrelated = (events.ALTS_UPDATED or 0) + (events.GEAR_UPDATED or 0) + (events.MATERIALS_CHANGED or 0),
}

events, heard, refreshes, layouts, renders = {}, {}, 0, 0, 0
T.SetLayout(nil)
local offAtlas = {
	tabStyle = P.Get("guideWindow.tabStyle"),
	stepNum = P.Get("guideWindow.stepNumberSize"),
	heardTabStyle = heard["guideWindow.tabStyle"] == true,
	heardStepNum = heard["guideWindow.stepNumberSize"] == true,
	refreshes = refreshes,
	layouts = layouts,
	renders = renders,
	unrelated = (events.ALTS_UPDATED or 0) + (events.GEAR_UPDATED or 0) + (events.MATERIALS_CHANGED or 0),
}
emit({ onAtlas = onAtlas, offAtlas = offAtlas })`,
	}).emitted;
	assert.equal(out.onAtlas.tabStyle, 'strip');
	assert.equal(out.onAtlas.stepNum, 0.75);
	assert.equal(out.onAtlas.upcoming, true);
	assert.equal(out.onAtlas.heardTabStyle, true, 'each changed layout default is announced');
	assert.equal(out.onAtlas.heardStepNum, true);
	assert.equal(out.onAtlas.heardUpcoming, true);
	assert.equal(out.onAtlas.refreshes, 1, 'SetLayout("atlas") runs Theme.Refresh once');
	assert.ok(out.onAtlas.layouts <= 5, `SetLayout("atlas") coalesces GF.Layout (${out.onAtlas.layouts}, was 16)`);
	assert.ok(out.onAtlas.renders <= 3, `SetLayout("atlas") coalesces GF.Render (${out.onAtlas.renders}, was 14)`);
	assert.equal(out.onAtlas.unrelated, 0, 'SetLayout("atlas") does not wake Alts/Gear/Materials');
	assert.equal(out.offAtlas.heardTabStyle, true);
	assert.equal(out.offAtlas.heardStepNum, true);
	assert.equal(out.offAtlas.refreshes, 1, 'SetLayout(nil) runs Theme.Refresh once');
	assert.ok(out.offAtlas.layouts <= 5, `SetLayout(nil) coalesces GF.Layout (${out.offAtlas.layouts}, was 16)`);
	assert.ok(out.offAtlas.renders <= 3, `SetLayout(nil) coalesces GF.Render (${out.offAtlas.renders}, was 14)`);
	assert.equal(out.offAtlas.unrelated, 0, 'SetLayout(nil) does not wake Alts/Gear/Materials');
	assert.notEqual(out.offAtlas.stepNum, 0.75, 'leaving Atlas restores Polestar defaults');
});

test('Atlas steady-state layout caches fonts and avoids double GF.Layout on steps without optionals', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Skins'],
		login: false,
		script: `
local P, T, UI = Polestar, Polestar.Theme, Polestar.UI
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
P.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "T", version = "1", license = "MIT" })
P.Set("behavior.suggestFrom", "test")
P.RegisterGuide({
	id = "test/atlas", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 20,
	steps = {
		{ goals = { { t = "kill", target = "Kobold Vermin", count = 8, map = 1429, x = 50, y = 38 } } },
		{ goals = { { t = "kill", target = "Timber Wolf", count = 6, map = 1429, x = 47, y = 40 } } },
		{ goals = { { t = "kill", target = "Defias Thug", count = 5, map = 1429, x = 45, y = 44 } } },
	},
})
stub.login()
P.Engine.SetGuide("test/atlas")
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
P.Set("ui.skin", "atlas")
T.SetLayout("atlas")
P.Set("ui.shown", true)
P.Engine.Goto(2)
UI.GuideFrame.Render()

local fontCalls, layoutCalls = 0, 0
local realFont, realLayout = T.Font, UI.GuideFrame.Layout
T.Font = function(...) fontCalls = fontCalls + 1; return realFont(...) end
UI.GuideFrame.Layout = function(...) layoutCalls = layoutCalls + 1; return realLayout(...) end

for _ = 1, 10 do realLayout() end
local steadyFonts = fontCalls

fontCalls, layoutCalls = 0, 0
for i = 1, 6 do
	P.Engine.Goto((i % 3) + 1)
end
local stepLayouts, stepFonts = layoutCalls, fontCalls

-- Changing text size invalidates Atlas's cached probe fonts and updates header size.
local _, sizeBefore = T.GuideParts().person.Name:GetFont()
P.Set("ui.textSize", 1.3)
realLayout()
local _, sizeAfter = T.GuideParts().person.Name:GetFont()

emit({
	steadyFonts = steadyFonts,
	stepLayouts = stepLayouts,
	stepFonts = stepFonts,
	sizeBefore = sizeBefore,
	sizeAfter = sizeAfter,
})`,
	}).emitted;
	assert.equal(out.steadyFonts, 0, 'steady-state Atlas layouts do not re-call Theme.Font');
	assert.equal(out.stepFonts, 0, 'step transitions do not re-call Theme.Font on unchanged theme');
	assert.ok(out.stepLayouts <= 7, `6 step transitions without optionals avoid double GF.Layout (${out.stepLayouts})`);
	assert.ok(out.sizeAfter > out.sizeBefore, `theme font change still updates Atlas step title (${out.sizeBefore} -> ${out.sizeAfter})`);
});

test('Theme.Font text-scope resolution is O(1) without GetChildren sweeps and preserves nested scopes', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, T = Polestar, Polestar.Theme
P.Set("ui.textSize", 1.0)
P.Set("ui.guideTextSize", 1.4)

local root = CreateFrame("Frame", nil, UIParent)
local inner = CreateFrame("Frame", nil, root)
T.TextScope(root, "ui.guideTextSize")
T.TextScope(inner, false)

local getChildrenCalls = 0
local origGetChildren = root.GetChildren
root.GetChildren = function(self, ...)
	getChildrenCalls = getChildrenCalls + 1
	return origGetChildren(self, ...)
end

-- Create 150 child rows under root and 10 under inner (nested false scope).
local outerFs, innerFs
for i = 1, 150 do
	local row = CreateFrame("Frame", nil, root)
	local fs = row:CreateFontString(nil, "OVERLAY")
	T.Font(fs, "body")
	if i == 150 then outerFs = fs end
end
for i = 1, 10 do
	local row = CreateFrame("Frame", nil, inner)
	local fs = row:CreateFontString(nil, "OVERLAY")
	T.Font(fs, "body")
	if i == 10 then innerFs = fs end
end

-- A string parented to a frame on a mock WorldMapFrame canvas never calls GetParent on the canvas.
local canvasParentCalls = 0
local mockCanvas = CreateFrame("Frame", nil, UIParent)
mockCanvas.GetParent = function() canvasParentCalls = canvasParentCalls + 1; return UIParent end
WorldMapFrame = { GetCanvas = function() return mockCanvas end }
local pin = CreateFrame("Frame", nil, mockCanvas)
local pinFs = pin:CreateFontString(nil, "OVERLAY")
T.Font(pinFs, "body")
WorldMapFrame = nil

local _, outerSize = outerFs:GetFont()
local _, innerSize = innerFs:GetFont()
local _, pinSize = pinFs:GetFont()
emit({
	getChildrenCalls = getChildrenCalls,
	canvasParentCalls = canvasParentCalls,
	outerSize = outerSize,
	innerSize = innerSize,
	pinSize = pinSize,
})`,
	}).emitted;
	assert.equal(out.getChildrenCalls, 0, 'Theme.Font never sweeps scoped trees with GetChildren');
	assert.equal(out.canvasParentCalls, 0, 'Theme.Font never calls GetParent on WorldMapFrame canvas');
	assert.ok(out.outerSize > out.innerSize, `outer scoped frame takes guideTextSize (${out.outerSize}) while nested false scope takes base textSize (${out.innerSize})`);
	assert.equal(out.pinSize, out.innerSize, 'world map pin takes base textSize');
});

test('GuideFrame batch flush preserves explicit ui.pos and ui.heightMode alongside coupled settings', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P, GF = Polestar, Polestar.UI.GuideFrame
local batch = P.ThemeInternal.batch
local F = GF.frame

-- Explicit ui.pos with ui.growUp and ui.scale, plus ui.maxHeight with ui.heightMode = "auto".
batch(function()
	P.Set("ui.growUp", true)
	P.Set("ui.scale", 1.4)
	P.Set("ui.maxHeight", 0.7)
	P.Set("ui.heightMode", "auto")
	P.Set("ui.pos", { 86, 48 })
end)
local pos1 = P.Get("ui.pos")
local pt1, _, _, x1, y1 = F:GetPoint(1)
local scale1 = F:GetScale()
local mode1 = P.Get("ui.heightMode")

-- Resetting ui.pos to nil alongside ui.growUp and ui.scale keeps ui.pos unset.
batch(function()
	P.Set("ui.growUp", false)
	P.Set("ui.scale", 1.0)
	P.Set("ui.pos", nil)
end)
local pos2 = P.Get("ui.pos")
local scale2 = F:GetScale()

-- Changing ui.growUp and ui.scale without ui.pos still preserves the frame's screen spot.
F.x, F.y = 100, 200
batch(function()
	P.Set("ui.growUp", true)
	P.Set("ui.scale", 1.25)
end)
local pos3 = P.Get("ui.pos")

emit({
	pos1 = pos1,
	pt1 = pt1,
	x1 = x1,
	y1 = y1,
	scale1 = scale1,
	mode1 = mode1,
	pos2Nil = pos2 == nil,
	scale2 = scale2,
	pos3 = pos3,
})`,
	}).emitted;
	assert.deepEqual(out.pos1, [86, 48], 'ui.pos survives a batch that also writes ui.growUp and ui.scale');
	assert.equal(out.pt1, 'BOTTOMLEFT', 'frame anchors to BOTTOMLEFT for ui.growUp = true');
	assert.equal(out.x1, 86);
	assert.equal(out.y1, 48);
	assert.ok(Math.abs(out.scale1 - 1.4) < 1e-6, `frame takes the batched scale (${out.scale1})`);
	assert.equal(out.mode1, 'auto', 'ui.heightMode = "auto" is not flipped to "fixed" by batched ui.maxHeight');
	assert.equal(out.pos2Nil, true, 'resetting ui.pos to nil in a batch is not undone by ui.growUp');
	assert.ok(Math.abs(out.scale2 - 1.0) < 1e-6, `frame resets to scale 1.0 (${out.scale2})`);
	assert.deepEqual(out.pos3, [80, 160], 'without ui.pos in the batch, ui.growUp + ui.scale still re-pins and rescales the window');
});
