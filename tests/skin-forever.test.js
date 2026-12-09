'use strict';
// The WoW Forever skin (Theme/Looks/GameSkins.lua, Theme/Theme.lua, Theme/Looks/Parts.lua):
// - Guide window wears Forever's Quest Tracker parts (bare gold icons, unboxed
//   goal rows, double-rod header on the navigator, single-rod subheader with
//   gold title on the focus row, clean gold tabs on the divider) on the
//   toasts' translucent charcoal ground and thin bronze line; in the
//   Transparent style it floats frameless over the world (no fill, no outer
//   bronze box, outlined text)
// - Toasts (psLight) keep a dark ground and Forever's bronze HUD border
// - Big windows (Settings, Picker, Hub) wear Forever's bronze metal frame over
//   UI-Background-Rock + top streaks, with 128-RedButton text buttons
// - Palette meets Polestar's legibility floor

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SETUP = `
C_Texture = C_Texture or {}
C_Texture.GetAtlasInfo = function(name)
	-- Realistic Forever atlas dimensions: 2x red buttons, 300x40 tracker header,
	-- and 32x32 fallback for all other elements.
	if name:find("128%-RedButton%-Left") then
		return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 228, height = 256 }
	elseif name:find("128%-RedButton%-Right") then
		return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 584, height = 256 }
	elseif name == "UI-QuestTracker-Primary-Objective-Header" then
		return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 300, height = 40 }
	end
	return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 32, height = 32 }
end
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/forever", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 10,
	steps = { { goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "forever")
stub.advance(0.5)
`;

test('Forever guide window keeps its ground with Transparent off and floats frameless with it on', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local Theme, GF = Polestar.Theme, Polestar.UI.GuideFrame
local F = _G.PolestarGuideFrame
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(0.5)
local p = Theme.GuideParts()
local fKit = F.psSkin and F.psSkin.kit or {}
local navKit = p.nav.psSkin and p.nav.psSkin.kit or {}
local perKit = p.person.psSkin and p.person.psSkin.kit or {}
local r = GF.rows[1]
assert(r, "expected an active goal row")
local nr, ng, nb = p.person.Name:GetTextColor()
local gr, gg, gb = Theme.Color("personName")
local prevKit = p.nav.Prev.psSkin and p.nav.Prev.psSkin.kit or {}
local tabKit = GF.tabs[1] and GF.tabs[1].psSkin and GF.tabs[1].psSkin.kit or {}

-- Tier 1 primary banner sits on nav alone (3 pieces, single-row height); Tier 2
-- focus subheader uses Secondary-Objective-Header (6 pieces, indented 6px left).
local navParent = navKit.navHeader and navKit.navHeader[1] and navKit.navHeader[1]:GetParent()
local perBotH = perKit.header and perKit.header[4] and perKit.header[4]:GetHeight()
local perLeftIn = perKit.header and perKit.header[4] and select(4, perKit.header[4]:GetPoint(1))

-- Standalone toast (Alerts banner, psLight) keeps its dark ground and bronze border.
local toast = Polestar.Nav.alerts.NewBanner(UIParent)
assert(toast, "expected alert banner")
local tKit = toast.psSkin and toast.psSkin.kit or {}

-- The guide window's ground and edge, its text's outline.
local function ground()
	local _, _, _, a = F.psSkin.bg:GetVertexColor()
	local _, _, rowFlags = r.Text:GetFont()
	return {
		fill = F.psSkin.bg:IsShown(),
		alpha = a,
		edge = fKit.edge and fKit.edge:IsShown() and fKit.slim[1]:IsShown() or false,
		edgeTex = fKit.slim and fKit.slim[1]:GetTexture() or "",
		outlined = rowFlags and rowFlags:find("OUTLINE") ~= nil or false,
		navHeader = navKit.navHeader and navKit.navHeader[1] and navKit.navHeader[1]:IsShown() or false,
	}
end

local out = {
	opaque = ground(),
	navRuleShown = p.nav.Rule:IsShown(),
	personHeaderShown = perKit.header and perKit.header[1] and perKit.header[1]:IsShown() or false,
	personBottomRoom = p.person:GetHeight() - (10 + p.person.Name:GetStringHeight() + (p.person.Where:IsShown() and (3 + p.person.Where:GetStringHeight()) or 0)),
	personHoverBottom = select(5, p.person.Hover:GetPoint(2)),
	personMarkBottom = select(5, p.person.Mark:GetPoint(2)),
	tier1OnNavOnly = navParent == p.nav and #navKit.navHeader == 3,
	perBotH = perBotH,
	perLeftIn = perLeftIn,
	personGold = math.abs(nr - gr) < 0.01 and math.abs(ng - gg) < 0.01 and math.abs(nb - gb) < 0.01,
	rowKitLit = rawget(r, "psKitLit") and true or false,
	iconPlateShown = prevKit.plate and prevKit.plate:IsShown() or false,
	tabArtShown = tabKit.tabArt and tabKit.tabArt[1] and tabKit.tabArt[1]:IsShown() or false,
	tabLitShown = tabKit.tabLit and tabKit.tabLit:IsShown() or false,
	toastFillShown = toast.psSkin and toast.psSkin.bg and toast.psSkin.bg:IsShown() or false,
	toastSlimShown = tKit.slim and tKit.slim[1] and tKit.slim[1]:IsShown() or false,
}

-- The window's opacity setting thins the ground.
Polestar.Set("guideWindow.bgOpacity", 0.47); stub.advance(0.5)
out.thinned = ground()
-- Transparent on: frameless over the world.
Polestar.Set("ui.style", "transparent"); stub.advance(0.5)
out.transparent = ground()
-- Transparent off again: the ground comes back.
Polestar.Set("ui.style", "standard"); stub.advance(0.5)
out.back = ground()

emit(out)`,
	}).emitted;
	assert.equal(out.opaque.fill, true, 'Transparent off: the guide window draws its ground');
	assert.ok(Math.abs(out.opaque.alpha - 0.84) < 0.01, `Transparent off: the ground is the toasts' translucent charcoal (got alpha=${out.opaque.alpha})`);
	assert.equal(out.opaque.edge, true, 'Transparent off: the guide window wears the thin bronze line');
	assert.match(out.opaque.edgeTex, /UI-Frame-Inner/, 'the guide window\'s line is UI-Frame-Inner\'s');
	assert.equal(out.opaque.outlined, false, 'Transparent off: text on the ground is not outlined');
	assert.equal(out.opaque.navHeader, true, 'navigator bar wears the primary Quest Tracker header');
	assert.ok(Math.abs(out.thinned.alpha - 0.42) < 0.01, `the window's opacity setting thins the ground (got alpha=${out.thinned.alpha})`);
	assert.equal(out.transparent.fill, false, 'Transparent on: the guide window draws no fill');
	assert.equal(out.transparent.edge, false, 'Transparent on: the guide window draws no outer bronze border');
	assert.equal(out.transparent.outlined, true, 'Transparent on: text is outlined for readability over terrain');
	assert.equal(out.back.fill, true, 'Transparent off again: the ground comes back');
	assert.equal(out.back.edge, true, 'Transparent off again: the bronze line comes back');
	assert.equal(out.back.outlined, false, 'Transparent off again: the outline goes');
	assert.equal(out.navRuleShown, false, 'navigator rule hides under the Quest Tracker header');
	assert.equal(out.personHeaderShown, true, 'focus header wears the Quest Tracker subheader');
	assert.ok(out.personBottomRoom >= 11, `focus header leaves room above the bottom bronze rod (got ${out.personBottomRoom}px)`);
	assert.ok(out.personHoverBottom >= 7, `focus hover stops above the bottom bronze rod (got ${out.personHoverBottom}px)`);
	assert.ok(out.personMarkBottom >= 7, `focus mark stops above the bottom bronze rod (got ${out.personMarkBottom}px)`);
	assert.equal(out.tier1OnNavOnly, true, 'Tier 1 primary banner sits strictly on the navigator row');
	assert.equal(out.perBotH, 6, 'Tier 2 focus bottom bar keeps fixed native 6px height');
	assert.equal(out.perLeftIn, 6, 'Tier 2 focus subheader is indented under Tier 1');
	assert.equal(out.personGold, true, 'focus title is gold like the Quest Tracker zone header');
	assert.equal(out.rowKitLit, false, 'active goal row has no highlight card box');
	assert.equal(out.iconPlateShown, false, 'header icons are bare glyphs with no square plate');
	assert.equal(out.tabArtShown, false, 'guide tabs draw no boxy tab outline');
	assert.equal(out.tabLitShown, false, 'guide tabs draw no list highlight bar');
	assert.equal(out.toastFillShown, true, 'standalone toasts keep their dark fill');
	assert.equal(out.toastSlimShown, true, 'standalone toasts keep the bronze HUD border');
});

test('Forever big windows use translucent Options-style ground and sidebar with 128-RedButton', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Options'],
		script: `${SETUP}
local Theme, W = Polestar.Theme, Polestar.Widgets
Polestar.UI.ShowOptions()
local win = Polestar.UI.Options.frame
assert(win, "expected Options shell window")
local wKit = win.psSkin and win.psSkin.kit or {}
local _, _, _, bgAlpha = win.psSkin.bg:GetVertexColor()
local side = win.Sidebar
assert(side and side.psSkin and side.psSkin.bg, "expected Sidebar skin fill")
local sideTex = side.psSkin.bg:GetTexture() or ""
local _, _, _, sideAlpha = side.psSkin.bg:GetVertexColor()
local btn = W.Button(win, "Apply", function() end)
btn:SetSize(120, 22)
Theme.Repaint(btn)
local bKit = btn.psSkin and btn.psSkin.kit or {}
local texCoordsOk = true
if bKit.red then
	for i = 1, 3 do
		local c = bKit.red[i].texCoord
		if not c or c[1] < 0 or c[2] > 1 or c[1] > c[2] or c[3] < 0 or c[4] > 1 then texCoordsOk = false end
	end
end
-- Hovering 128-RedButton shows the inset BACKGROUND glow and turns the label pure white.
local litLayer = bKit.red and bKit.red.lit and select(1, bKit.red.lit:GetDrawLayer())
local litInsetX = bKit.red and bKit.red.lit and select(4, bKit.red.lit:GetPoint(1))
local litAtRest = bKit.red and bKit.red.lit and bKit.red.lit:IsShown() or false
stub.RunScript(btn, "OnEnter")
local litOnHover = bKit.red and bKit.red.lit and bKit.red.lit:IsShown() or false
local hr, hg, hb = btn.Label:GetTextColor()
stub.RunScript(btn, "OnLeave")
local litAfterLeave = bKit.red and bKit.red.lit and bKit.red.lit:IsShown() or false
local lr, lg, lb = btn.Label:GetTextColor()
local br, bg, bb = Theme.Color("buttonText")

-- Play next card inside the guide window uses the uniform translucent Options
-- charcoal ground inside Forever's thin UI-Frame-Inner bronze border (not
-- ActionBar-Frame's thick black 16x20 matte or chamfered common-dropdown-bg).
local pnCard = Polestar.UI.GuideFrame.PlayNext.card()
local pnEmpty = pnCard:GetParent()
pnEmpty:Show(); pnCard:Show()
Polestar.UI.GuideFrame.PlayNext.Style()
local pnKit = pnCard and pnCard.psSkin and pnCard.psSkin.kit or {}
assert(pnCard and pnCard.psSkin and pnCard.psSkin.bg, "expected Play next card skin fill")
local _, _, _, pnAlpha = pnCard.psSkin.bg:GetVertexColor()
local pnSlimShown = pnKit.slim and pnKit.slim[1] and pnKit.slim[1]:IsShown() or false
local pnSlimTex = pnKit.slim and pnKit.slim[1] and pnKit.slim[1]:GetTexture() or ""
local pnMenuBgShown = pnKit.menuBg and pnKit.menuBg[1] and pnKit.menuBg[1]:IsShown() or false
pnCard:Hide(); pnEmpty:Hide()

-- Settings group panels (W.RowPanel inside Options) use the clean subtle
-- translucent tint and thin UI-Frame-Inner bronze border, matching the sidebar.
local grp = W.RowPanel(win)
local gKit = grp.psSkin and grp.psSkin.kit or {}
local _, _, _, grpAlpha = grp.psSkin.bg:GetVertexColor()
local grpSlimTex = gKit.slim and gKit.slim[1] and gKit.slim[1]:GetTexture() or ""

-- Search dropdown rows ("listLit") still light with Forever's Options_List_Active,
-- while guide goal rows (nil / "rowLit") stay unboxed.
local listRow = CreateFrame("Button", nil, win)
local listLitOk = Theme.KitRowLit(listRow, true, "listLit", 4)
local listLitTex = listRow.psSkin and listRow.psSkin.kit and listRow.psSkin.kit.listLit and listRow.psSkin.kit.listLit:GetTexture() or ""
local goalRow = CreateFrame("Button", nil, win)
local goalLitOk = Theme.KitRowLit(goalRow, true, nil, 4)

-- Real Options shell tabs (flush = false) still draw Options_Tab art.
W.ShellTabs(win, { { key = "a", label = "One" }, { key = "b", label = "Two" } }, "a", function() end)
local bigTab = win.tabButtons and win.tabButtons[1]
local btKit = bigTab and bigTab.psSkin and bigTab.psSkin.kit or {}

emit({
	bgTex = win.psSkin and win.psSkin.bg and win.psSkin.bg:GetTexture() or "",
	bgAlpha = bgAlpha,
	streaksShown = wKit.streaks and wKit.streaks:IsShown() or false,
	metalShown = wKit.metal and wKit.metal:IsShown() or false,
	sideTex = sideTex,
	sideAlpha = sideAlpha,
	redButtonShown = bKit.red and bKit.red[1] and bKit.red[1]:IsShown() or false,
	texCoordsOk = texCoordsOk,
	litLayer = litLayer,
	litInsetX = litInsetX,
	litAtRest = litAtRest,
	litOnHover = litOnHover,
	litAfterLeave = litAfterLeave,
	hoverWhite = math.abs(hr - 1) < 0.01 and math.abs(hg - 1) < 0.01 and math.abs(hb - 1) < 0.01,
	leaveRestored = math.abs(lr - br) < 0.01 and math.abs(lg - bg) < 0.01 and math.abs(lb - bb) < 0.01,
	pnAlpha = pnAlpha or 0,
	pnSlimShown = pnSlimShown,
	pnSlimTex = pnSlimTex,
	pnMenuBgShown = pnMenuBgShown,
	grpAlpha = grpAlpha or 0,
	grpSlimTex = grpSlimTex,
	listLitOk = listLitOk,
	listLitTex = listLitTex,
	goalLitOk = goalLitOk,
	bigTabShown = btKit.tabArt and btKit.tabArt[1] and btKit.tabArt[1]:IsShown() or false,
	legibility = Theme.Legibility(Theme.Palette()),
})`,
	}).emitted;
	assert.doesNotMatch(out.bgTex, /UI-Background-Rock/, 'big windows drop the rock tile to match Forever Options');
	assert.ok(out.bgAlpha >= 0.80 && out.bgAlpha <= 0.90, `big window ground is translucent charcoal grey (got alpha=${out.bgAlpha})`);
	assert.equal(out.streaksShown, false, 'big windows hide top streaks');
	assert.equal(out.metalShown, true, 'big windows show Forever metal frame');
	assert.doesNotMatch(out.sideTex, /UI-Background-Marble/, 'sidebar drops noisy marble texture to match Forever Options');
	assert.ok(out.sideAlpha > 0 && out.sideAlpha < 0.5, `sidebar uses subtle translucent dark tint (got alpha=${out.sideAlpha})`);
	assert.equal(out.redButtonShown, true, 'text buttons use 128-RedButton atlas art');
	assert.equal(out.texCoordsOk, true, '128-RedButton cap texcoords stay in [0, 1]');
	assert.equal(out.litLayer, 'BACKGROUND', '128-RedButton hover glow draws behind the label');
	assert.ok(out.litInsetX >= 1, `128-RedButton hover glow stays inset inside the bevel (got ${out.litInsetX}px)`);
	assert.equal(out.litAtRest, false, '128-RedButton hover glow is hidden at rest');
	assert.equal(out.litOnHover, true, '128-RedButton hover glow shows on hover');
	assert.equal(out.hoverWhite, true, '128-RedButton label turns crisp white on hover');
	assert.equal(out.litAfterLeave, false, '128-RedButton hover glow hides on leave');
	assert.equal(out.leaveRestored, true, '128-RedButton label restores gold on leave');
	assert.ok(out.pnAlpha >= 0.75 && out.pnAlpha <= 0.88, `Play next card uses translucent charcoal ground (got alpha=${out.pnAlpha})`);
	assert.equal(out.pnSlimShown, true, 'Play next card wears Forever rectangular bronze frame');
	assert.match(out.pnSlimTex, /UI-Frame-Inner/, 'Play next card uses thin UI-Frame-Inner border with no dark matte');
	assert.equal(out.pnMenuBgShown, false, 'Play next card does not wear chamfered menu art');
	assert.ok(out.grpAlpha > 0 && out.grpAlpha < 0.5, `Settings group box uses subtle translucent tint (got alpha=${out.grpAlpha})`);
	assert.match(out.grpSlimTex, /UI-Frame-Inner/, 'Settings group box uses thin UI-Frame-Inner border with no dark matte');
	assert.equal(out.listLitOk, true, 'Search dropdown rows draw Forever list highlight');
	assert.match(out.listLitTex, /Options_List_Active/, 'Search dropdown rows use Options_List_Active');
	assert.equal(out.goalLitOk, false, 'Guide goal rows stay unboxed under Forever');
	assert.equal(out.bigTabShown, true, 'big-window tabs keep Options_Tab art');
	assert.ok(out.legibility >= 1, `Forever palette meets legibility floor (got ${out.legibility})`);
});

test('WoW Forever dropdown menus match vanilla Forever menus', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP}
local Theme, W = Polestar.Theme, Polestar.Widgets
local label
for _, c in ipairs(Theme.SkinChoices()) do
	if c.value == "forever" then label = c.text end
end
local host = PolestarGuideFrame
W.ShowMenu(host, {
	{ bar = { { text = "Lock", icon = "lock", checked = true }, { text = "Pause", icon = "pause", checked = false } } },
	{ separator = true },
	{ text = "Show:", heading = true },
	{ text = "Choose guide", icon = "search" },
	{ text = "Compact mode", checked = true },
}, { short = true })
local m = _G.PolestarMenu
local mKit = m.psSkin and m.psSkin.kit or {}
local rHead, rAction, rCheck = m.rows[1], m.rows[2], m.rows[3]
local hr, hg, hb = rHead.Text:GetTextColor()
local tr, tg, tb = Theme.Color("title")
local ar, ag, ab = rAction.Text:GetTextColor()
local wr, wg, wb = Theme.Color("text")
local rKit = rAction.psSkin and rAction.psSkin.kit or {}
local sep = m.seps[1]
local barBtn = m.Bar.buttons[1]
local _, bgSub = m.psSkin.bg:GetDrawLayer()
local _, artSub = mKit.menuBg[1]:GetDrawLayer()
local out = {
	label = label,
	artAboveBg = artSub > bgSub,
	menuHoverTex = rKit.menuHover and rKit.menuHover:GetTexture() or "",
	headingGold = math.abs(hr - tr) < 0.01 and math.abs(hg - tg) < 0.01 and math.abs(hb - tb) < 0.01,
	actionWhite = math.abs(ar - wr) < 0.01 and math.abs(ag - wg) < 0.01 and math.abs(ab - wb) < 0.01,
	checkTex = rCheck.Check:GetTexture() or "",
	sepTex = sep:GetTexture() or "",
	barLitTex = barBtn.Lit:GetTexture() or "",
}
W.HideMenu()
emit(out)`,
	}).emitted;
	assert.equal(out.label, 'WoW Forever', 'skin display name stays "WoW Forever"');
	assert.equal(out.artAboveBg, true, 'common-dropdown-bg sits above the opaque menuBg fill');
	assert.match(out.menuHoverTex, /Options_List_Active/, 'menu row hover uses Forever golden highlight');
	assert.equal(out.headingGold, true, 'menu headings are gold');
	assert.equal(out.actionWhite, true, 'resting menu rows are crisp white');
	assert.match(out.checkTex, /checkmark-minimal/, 'checked menu rows use Forever checkmark');
	assert.match(out.sepTex, /Options_HorizontalDivider/, 'menu separators use Forever fading divider');
	assert.match(out.barLitTex, /Options_List_Active/, 'checked bar toggles use Forever golden glow');
});
