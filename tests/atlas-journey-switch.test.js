'use strict';
// Switching guideWindow.journeyStyle under the Atlas layout:
// - Leaving "folded" directly for "inside" or "rail" clears the folded leg
//   header on JP.head even while collapsed (#4518).
// - Re-entering "joined" or "folded" after "foot" hid the card shows it again
//   and keeps Journey visible across all five style transitions.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const LEGS = `
local LEGS = {
	{ kind = "walk", label = "Walk to pier", seconds = 30, rest = 60, yards = 200,
		from = { c = 0, wx = 0, wy = 0 }, to = { c = 0, wx = 200, wy = 0 } },
	{ kind = "boat", label = "Take the boat", rideLabel = "Riding", seconds = 60, wait = 30, ride = 30, rest = 0, yards = 1000,
		transport = { id = "b1" }, side = "a", from = { c = 0, wx = 200, wy = 0 }, to = { c = 1, wx = -200, wy = 0 } },
}
Polestar.Nav.GetRoute = function() return LEGS, 1 end
Polestar.Nav.travel = { Active = function() return true end, Progress = function() return 25, 180 end }
`;

test('Atlas clears the folded Journey header when switching directly to inside or rail while collapsed', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = { ui = { skin = "atlas", layout = "atlas", shown = true }, nav = { journeySteps = true, journeyOpen = false } } }' },
		addons: ['Polestar', 'Polestar_Skins'],
		script: `uistub.install()
			stub.login()
			if not Polestar.Theme.LayoutId() then Polestar.Theme.SetLayout("atlas") end
			uistub.setGuide("forever/alliance/human/01-elwynn-forest", 2)
			${LEGS}
			Polestar.Fire("ROUTE_CHANGED", LEGS)
			Polestar.UI.GuideFrame.Render()
			stub.advance(0.2)

			local JP = Polestar.UI.JourneyPanel
			local function extraShown()
				for _, r in ipairs({ JP.head:GetRegions() }) do
					if r ~= JP.head.Label and r ~= JP.head.Time and r ~= JP.head.Dist and r ~= JP.head.Dot and r:IsShown() then
						if r:GetObjectType() == "FontString" then return r:GetText() end
					end
				end
				return false
			end
			local res = {}
			for _, st in ipairs({ "folded", "inside", "rail", "folded", "foot", "joined", "folded" }) do
				Polestar.Set("guideWindow.journeyStyle", st)
				stub.advance(0.1)
				res[#res + 1] = {
					st = st,
					shown = JP.frame:IsShown(),
					vis = JP.frame:IsVisible(),
					label = JP.head.Label:GetText(),
					count = extraShown(),
				}
			end
			emit(res)`,
	}).emitted;

	assert.equal(out[0].label, 'Walk to pier');
	assert.equal(out[0].count, '1/2');
	assert.equal(out[1].shown && out[1].vis, true);
	assert.equal(out[1].label, 'Journey', 'inside restores the standard Journey heading');
	assert.equal(out[1].count, false, 'inside clears the folded leg count');
	assert.equal(out[2].shown && out[2].vis, true);
	assert.equal(out[2].label, 'Journey', 'rail restores the standard Journey heading');
	assert.equal(out[2].count, false, 'rail clears the folded leg count');
	assert.equal(out[3].label, 'Walk to pier');
	assert.equal(out[4].shown, false, 'foot hides the Journey panel for chips');
	assert.equal(out[5].shown && out[5].vis, true, 'joined shows the Journey panel again after foot');
	assert.equal(out[5].label, 'Journey');
	assert.equal(out[6].shown && out[6].vis, true);
});

test('Atlas guidePlace re-shows a Journey frame hidden by foot when switching back to joined or folded', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: ['Polestar', 'Polestar_Skins'],
		script: `uistub.install()
			stub.login()
			Polestar.Set("ui.skin", "atlas")
			Polestar.Theme.SetLayout("atlas")
			uistub.setGuide("forever/alliance/human/01-elwynn-forest", 2)
			local hooks = Polestar.ThemeInternal.LAYOUTS.atlas.hooks
			local J = CreateFrame("Frame", nil, PolestarGuideFrame)
			J:SetHeight(40)
			J:Show()
			Polestar.Set("guideWindow.journeyStyle", "foot")
			hooks.guidePlace("journey", J, 300, 40)
			local inFoot = J:IsShown()
			Polestar.Set("guideWindow.journeyStyle", "joined")
			hooks.guidePlace("journey", J, 300, 40)
			local inJoined = J:IsShown()
			Polestar.Set("guideWindow.journeyStyle", "foot")
			hooks.guidePlace("journey", J, 300, 40)
			Polestar.Set("guideWindow.journeyStyle", "folded")
			hooks.guidePlace("journey", J, 300, 40)
			local inFolded = J:IsShown()
			emit({ inFoot = inFoot, inJoined = inJoined, inFolded = inFolded })`,
	}).emitted;

	assert.equal(out.inFoot, false, 'foot hides the frame');
	assert.equal(out.inJoined, true, 'joined shows the frame even without caller pre-showing');
	assert.equal(out.inFolded, true, 'folded shows the frame even without caller pre-showing');
});

test('Atlas keeps progress at the visible foot through Journey and XP changes', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: ['Polestar', 'Polestar_Skins'],
		script: `uistub.install()
			stub.login()
			Polestar.Set("ui.skin", "atlas")
			Polestar.Theme.SetLayout("atlas")
			uistub.setGuide("forever/alliance/human/01-elwynn-forest", 2)
			local p, GF = Polestar.Theme.GuideParts(), Polestar.UI.GuideFrame
			local function position()
				GF.Layout()
				stub.advance(0.2)
				for _, r in ipairs({ p.nav:GetRegions() }) do
					if r:GetObjectType() == "Texture" and r:IsShown() and r:GetHeight() == 2 then
						local point, relative, relativePoint = r:GetPoint(1)
						local stripPoint, stripRelative, stripRelativePoint = relative:GetPoint(1)
						if point == "BOTTOMLEFT" then
							return { anchor = relative == p.window and "window" or relative == p.nav and "nav" or "strip",
								below = p.window.psBelow or 0, stripHeight = relative ~= p.window and relative ~= p.nav and relative:GetHeight() or 0,
								stripParent = relative:GetParent() == p.window, stripAttached = stripPoint == "TOPLEFT" and stripRelative == p.window and stripRelativePoint == "BOTTOMLEFT", relativePoint = relativePoint }
						end
					end
				end
				return { anchor = "missing" }
			end
			Polestar.Set("guideWindow.journeyStyle", "foot")
			local noRoute = position()
			${LEGS}
			Polestar.Fire("ROUTE_CHANGED", LEGS)
			Polestar.UI.GuideFrame.Render()
			local strip = position()
			GF.xp.psHas = true
			local xp = position()
			Polestar.Set("guideWindow.journeyStyle", "folded")
			local folded = position()
			Polestar.Set("guideWindow.journeyStyle", "foot")
			GF.xp.psHas = false
			local again = position()
			emit({ noRoute = noRoute, strip = strip, xp = xp, folded = folded, again = again })`,
	}).emitted;
	assert.equal(out.noRoute.anchor, 'window', 'without a route the edge stays on the window');
	assert.equal(out.noRoute.below, 0);
	assert.equal(out.strip.below, 28, 'the chips add a strip below the window');
	assert.equal(out.strip.anchor, 'strip', 'the edge follows the chips strip');
	assert.equal(out.strip.relativePoint, 'BOTTOMLEFT');
	assert.equal(out.strip.stripHeight, 28, 'the anchored strip is 28 pixels high');
	assert.equal(out.strip.stripParent, true, 'the strip belongs to the window');
	assert.equal(out.strip.stripAttached, true, 'the strip hangs from the window bottom');
	assert.equal(out.xp.below, 0, 'the XP row holds the chips without a strip');
	assert.equal(out.xp.anchor, 'window', 'the edge returns to the window with an XP row');
	assert.equal(out.folded.anchor, 'nav', 'folded shows progress on the title bar');
	assert.equal(out.again.anchor, 'strip', 'switching back restores the strip edge');
});
