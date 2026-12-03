'use strict';
// A host can dock the live guide without changing its floating settings.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function run(script) {
	return runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
local F = PolestarGuideFrame
local dock = Polestar.API.GuideDock
-- This fixture represents a separate addon's own frame, not a Blizzard panel.
local source = debug.getinfo(1, "S").source
stub.addonSources[source] = true
local host = CreateFrame("Frame", nil, UIParent)
stub.addonSources[source] = nil
local function noChange() end
${script}`,
	}).emitted[0];
}

test('guide docking validates the host before touching the live guide', () => {
	const out = run(`
		local parent = F:GetParent()
		local child = CreateFrame("Frame", nil, F)
		local texture = F:CreateTexture()
		local setParent = F.SetParent
		F.SetParent = function(self, nextParent)
			assert(nextParent ~= self and nextParent ~= child and nextParent ~= texture, "a circular frame parent")
			setParent(self, nextParent)
		end
		local function rejects(value)
			local ok, result = pcall(dock.Mount, "test-host", value, 220, 200, noChange)
			return ok and result == false and F:GetParent() == parent and not GF.Docked()
		end
		emit({ boolean = rejects(true), self = rejects(F), child = rejects(child), texture = rejects(texture) })
	`);
	assert.deepEqual(out, { boolean: true, self: true, child: true, texture: true });
});

test('guide docking honours its owner and restores the floating guide', () => {
	const out = run(`
		local parent, width, scale = F:GetParent(), F:GetWidth(), F:GetScale()
		local floatingPoint, _, _, floatingX, floatingY = F:GetPoint(1)
		local notice
		local function changed(height) notice = height end
		stub.inCombat = true
		local combatMount = dock.Mount("test-host", host, 220, 200, changed)
		stub.inCombat = false
		local mount = dock.Mount("test-host", host, 220, 200, changed, true, noChange)
		local point, relative, relativePoint = F:GetPoint(1)
		local reparented = F:GetParent() == host and F:GetWidth() == 220
			and point == "TOPLEFT" and relative == host and relativePoint == "TOPLEFT"
		local other = dock.Unmount("other-host")
		stub.advance(0.1)
		local resized, height = dock.Resize("test-host", 200)
		local consistent = resized and height > 0 and height == notice
		local unmount = dock.Unmount("test-host")
		local restoredPoint, _, _, x, y = F:GetPoint(1)
		emit({ mount = mount, reparented = reparented, combatMount = combatMount, other = other,
			consistent = consistent, unmount = unmount, resetNotice = notice == 0,
			restored = F:GetParent() == parent and F:GetWidth() == width and F:GetScale() == scale
				and restoredPoint == floatingPoint and x == floatingX and y == floatingY })
	`);
	assert.deepEqual(out, { mount: true, reparented: true, combatMount: false, other: false,
		consistent: true, unmount: true, resetNotice: true, restored: true });
});


test('a narrow dock scrolls the active tab into view', () => {
	const out = run(`
		Polestar.Set("ui.compact", true)
		dock.Mount("test-host", host, 220, 250, noChange)
		uistub.openTabs({ { uistub.elwynn, 1 }, { uistub.tailoring, 1 }, { uistub.stormwindRep, 1 } }, 3)
		GF.RenderTabs()
		stub.advance(0.5)
		local strip = GF.parts.strip
		local vp = strip.ScrollViewport
		local right = vp:GetHorizontalScroll()
		stub.RunScript(vp, "OnMouseWheel", 100)
		stub.advance(0.5)
		emit({ overflowing = strip.ScrollRight:IsShown(),
			scrolledToActive = right > 0 and right == vp.psLimit,
			clampedAtStart = vp:GetHorizontalScroll() == 0 })
	`);
	assert.deepEqual(out, { overflowing: true, scrolledToActive: true, clampedAtStart: true });
});

test('an embedded guide places its heads-up inside, above all guide controls', () => {
	const out = run(`
		local CT = Polestar.UI.ClassToast
		host:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 650, -300)
		local calls, h = 0, 0
		local function changed(height) calls, h = calls + 1, height end
		Polestar.Set("ui.barsBottom", true)
		Polestar.Set("ui.growUp", true)
		CT.ShowCard({ title = "Defensive Stance", guideId = "class/warrior", quiet = true })
		dock.Mount("test-host", host, 220, 280, changed, false, nil, true)
		stub.advance(0.2)
		local banner = CT.frame
		local strip = GF.parts.strip
		local _, stripParent, _, _, offset = strip:GetPoint(1)
		local before = {
			visible = banner:IsVisible(), inline = banner:GetParent() == F and CT.side == "embedded",
			aboveBars = stripParent == F and offset <= -banner:GetHeight(),
			reservation = CT.Reserved() == 0, measured = calls > 0 and h == F:GetHeight() and h <= 280,
			action = banner.Open:IsShown()
		}
		host:Hide()
		local hidden = not banner:IsVisible()
		host:Show()
		local restored = banner:IsVisible()
		dock.Unmount("test-host")
		local floating = banner:IsVisible() and banner:GetParent() ~= F and CT.side ~= "embedded"
		dock.Mount("test-host", host, 220, 280, changed, false, nil, true)
		stub.advance(0.2)
		banner.Close:Click()
		stub.advance(0.2)
		local _, _, _, _, y = strip:GetPoint(1)
		emit({ before = before, hidden = hidden, restored = restored, floating = floating,
			dismissed = not banner:IsShown() and y == 0 })
	`);
	assert.deepEqual(out, { before: { visible: true, inline: true, aboveBars: true, reservation: true, measured: true,
		action: true }, hidden: true, restored: true, floating: true, dismissed: true });
});


test('the narrow embedded banner fits a long action and gives its room back on collapse', () => {
	const out = run(`
		local CT = Polestar.UI.ClassToast
		host:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 650, -300)
		dock.Mount("test-host", host, 200, 200, noChange, false, noChange, true)
		CT.ShowCard({ title = "Defensive Stance", quiet = true,
			act = { text = "In einer neuen Registerkarte öffnen und aktuelle Auswahl behalten", run = noChange } })
		stub.advance(0.2)
		local banner, strip = CT.frame, GF.parts.strip
		local function offset()
			local _, _, _, _, y = strip:GetPoint(1)
			return y
		end
		local _, _, actionPoint = banner.Act:GetPoint(1)
		local fits = banner.Act:IsShown() and actionPoint == "TOPLEFT"
			and banner.Act:GetWidth() < banner:GetWidth() and offset() < -banner:GetHeight()
		dock.Collapse("test-host", true)
		local collapsed = not banner:IsShown() and offset() == 0
		dock.Collapse("test-host", false)
		local expanded = banner:IsShown() and offset() < 0
		CT.ShowCard({ title = "Heads-up only", quiet = true, noAct = true })
		local noAct = not banner.Act:IsShown() and not banner.Open:IsShown() and not banner.ShowMe:IsShown()
		emit({ fits = fits, collapsed = collapsed, expanded = expanded, noAct = noAct })
	`);
	assert.deepEqual(out, { fits: true, collapsed: true, expanded: true, noAct: true });
});
