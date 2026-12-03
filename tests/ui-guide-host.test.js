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
