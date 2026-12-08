'use strict';
// Load the affected modules as the client does, with the existing client stubs.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const part = (files, stubs, script, before) => runAddon({
	addons: [{ name: 'Polestar', files }], stubs, script, before,
}).emitted[0];

test('tooltip owner suppresses only covered lines; errors and release restore native lines', () => {
	const out = part(['Core/Core.xml', 'Theme/Theme.xml', 'Quests/Quests.xml', 'Gear/Gear.xml'],
		['stub_world.lua', 'stub_quests.lua'], `
		local P, Q, sq = Polestar, Polestar.QuestDB, stub.quests
		stub.login()
		Q.IsRunning = function() return true end
		Q.AddItemLines = function(tip) tip:AddLine("native item") end
		Q.AddUnitLines = function(tip) tip:AddLine("native unit") end
		P.Gear.TooltipLines = function() return { { "native gear" } } end
		P.Set("qol.questTooltips", true)
		local A = P.API.TooltipPresentation
		local function hover() sq.hoverItem(42); return GameTooltip.lines end
		local r = { native = hover(), refused = not A.SetOwner("", function() return true end) }
		r.acquired = A.SetOwner("host", function(tip, kind) return tip == GameTooltip and kind == "gear" end)
		r.competitor = not A.SetOwner("other", nil)
		r.covered = hover()
		A.SetOwner("host", function() error("presenter failed") end)
		r.errorFallback = hover()
		r.released = A.SetOwner("host", nil)
		r.restored = hover()
		Q.ObjectivesForNpc = function() return { { q = 7 } } end
		P.Set("qol.questTooltipsReplace", true)
		local rows = { { type = "QuestTitle", id = 7, leftText = "game title" },
			{ type = "QuestObjective", leftText = "game objective" } }
		r.nativeUnit = sq.hoverUnit(123, false, rows)
		A.SetOwner("host", function(_, kind) return kind == "unit" end)
		r.coveredUnit = sq.hoverUnit(123, false, rows)
		emit(r)
	`);
	assert.deepEqual(out, {
		native: ['?', 'native gear', 'native item'], refused: true, acquired: true, competitor: true,
		covered: ['?', 'native item'], errorFallback: ['?', 'native gear', 'native item'],
		released: true, restored: ['?', 'native gear', 'native item'],
		nativeUnit: ['?', 'native unit'], coveredUnit: ['?', 'game title', 'game objective'],
	});
});

test('transport fallback keeps elapsed time; stale dismissal cannot close a new alert', () => {
	const out = part(['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml'], ['stub_nav.lua'], `
		stub.login()
		local P, shown, hides = Polestar, {}, 0
		local alerts, A = P.Nav.alerts, P.Nav.API.TransportAlerts
		local enabled, shouldError, dismissNow = true, false, false
		local function show(title, caption, progress, seconds, dismiss)
			shown[title] = dismiss
			if dismissNow then dismiss() end
			if shouldError then error("presenter failed") end
			return enabled
		end
		local function hide() hides = hides + 1 end
		local function visible() return PolestarAlert and PolestarAlert:IsShown() or false end
		local r = { acquired = A.SetPresenter("host", show, hide) }
		r.competitor = not A.SetPresenter("other", show, hide)
		alerts.ShowBanner("first", "Arrives in %s", 30)
		r.notDuplicated = not visible()
		alerts.ShowBanner("second", "Arrives in %s", 30)
		shown.first()
		r.staleWasIgnored = hides == 1
		stub.advance(3)
		shouldError = true
		stub.advance(1)
		r.fallback = visible() and PolestarAlert.Title:GetText() == "second"
		r.remaining = math.floor(PolestarAlert.arriveAt - GetTime() + 0.5)
		r.hidAfterError = hides == 2
		shouldError, dismissNow = false, true
		alerts.ShowBanner("dismissed", "Arrives in %s", 30)
		r.syncDismiss = not visible() and hides == 3
		dismissNow = false
		alerts.ShowBanner("active", "Arrives in %s", 30)
		r.release = A.SetPresenter("host", nil, nil)
		r.releaseFallback = visible() and PolestarAlert.Title:GetText() == "active"
		r.newOwner = A.SetPresenter("other", show, hide)
		alerts.ShowBanner("hidden", "Arrives in %s", 30)
		P.SetHidden(true)
		r.hidden = not visible() and hides == 5
		emit(r)
	`);
	assert.deepEqual(out, { acquired: true, competitor: true, notDuplicated: true, staleWasIgnored: true,
		fallback: true, remaining: 26, hidAfterError: true, syncDismiss: true, release: true,
		releaseFallback: true, newOwner: true, hidden: true });
});

test('flight presenter can cover a real taxi timer without duplicating or stopping it', () => {
	const { emitted: [out] } = runAddon({ addons: ['Polestar'], stubs: ['stub_world.lua', 'stub_maps.lua'], login: true, script: `
		local P, m = Polestar, stub.maps
		m.useWorld()
		m.place(0, 800)
		P.Nav.RegisterTravelData(m.travel, true)
		P.CharState().flags.taxi = { [1] = true, [2] = true, [3] = true }
		P.Set("maps.flightTimer", true)
		m.openTaxi(1, { 3, 2 }); TakeTaxiNode(2); m.board(); stub.advance(0.5)
		local f, A = PolestarFlightTimer, P.Maps.FlightDisplay
		local r = { began = f:IsShown(), acquired = A.SetPresenter("host", function() return true end) }
		r.hidden = not f:IsShown()
		r.contested = not A.SetPresenter("other", nil)
		stub.advance(2)
		A.SetPresenter("host", function() error("presenter failed") end)
		r.errorFallback = f:IsShown()
		r.released = A.SetPresenter("host", nil)
		r.restored = f:IsShown()
		m.land(); stub.advance(0.5)
		r.ended = not f:IsShown()
		emit(r)
	` });
	assert.deepEqual(out, { began: true, acquired: true, hidden: true, contested: true,
		errorFallback: true, released: true, restored: true, ended: true });
});

test('target marker coverage is independent on each map and releases cleanly', () => {
	const out = part(['Core/Init.lua', 'Core/API.lua', 'Nav/Nav.xml'], ['stub_nav.lua'], `
		stub.login()
		local P, nav = Polestar, stub.nav
		local N, Pins, A = P.Nav, P.Pins, P.API.TargetMarkers
		local map, x, y = nav.mapPoint(200, 0)
		P.Engine.GetGuide = function() return { steps = { { goals = { { t = "accept", quest = 7 } } } } } end
		nav.setWaypoint({ map = map, x = x, y = y, label = "Quest", stepIndex = 1, goalIndex = 1, kind = "accept", quest = 7 })
		nav.showWorldMap(9000)
		local function counts()
			local n = 0
			for _, pin in ipairs(nav.pins()) do if pin.data.layer.name == "nav.target" then n = n + 1 end end
			return { n, #Pins.GetMinimapFrames("nav.target") }
		end
		local cover, info = true
		local r = { native = counts() }
		r.acquired = A.SetPresenter("host", function(i) info = i; return cover, false end)
		r.info = info
		r.covered = counts()
		r.wrong = not A.SetPresenter("other", nil) and not A.Refresh("other")
		cover = false
		A.Refresh("host")
		r.restored = counts()
		A.SetPresenter("host", function() error("presenter failed") end)
		r.errorFallback = counts()
		r.released = A.SetPresenter("host", nil)
		r.after = counts()
		emit(r)
	`);
	assert.equal(out.native[0], 1);
	assert.ok(out.native[1] > 0);
	assert.ok(out.acquired && out.wrong && out.released);
	assert.equal(out.info.questID, 7);
	assert.equal(out.info.x, 0.5);
	assert.deepEqual(out.covered, [0, out.native[1]]);
	for (const k of ['restored', 'errorFallback', 'after']) assert.deepEqual(out[k], out.native);
});

test('target caption keeps the existing secure button and defers geometry in combat', () => {
	const out = part(['Core/Init.lua', 'Core/API.lua', 'Core/Compat.lua', 'Theme/Theme.xml',
		'QoL/QoL.lua', 'QoL/Data.lua', 'QoL/Buttons.lua'], ['stub_qol.lua'], `
		stub.login()
		local P, q = Polestar, stub.qol
		P.Set("qol.targetSimple", false)
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		local A, b = P.API.TargetCaption, PolestarTargetButton
		local oldParent = b:GetParent()
		q.combat(true)
		local r = { accepted = A.Set("host", true, 100, 200, 24), deferred = b:GetParent() == oldParent }
		local other, otherReason = A.Set("other", false)
		r.otherRefused = not other and otherReason == "owned"
		q.combat(false); stub.runTimers()
		local holder = b:GetParent()
		local _, _, _, x, y = holder:GetPoint()
		r.placed = holder ~= oldParent and x == 100 and y == 200 and b:GetWidth() == 24
		r.sameButton = PolestarTargetButton == b
		r.savedMode = P.Get("qol.targetSimple") == false
		local invalid, geometryReason = A.Set("host", true, math.huge, 200, 24)
		r.invalidGeometry = not invalid and geometryReason == "geometry"
		local partial, partialReason = A.Set("host", true, nil, 200, 24)
		local _, _, _, stillX, stillY = holder:GetPoint()
		r.partialPreserved = not partial and partialReason == "geometry" and
			b:IsShown() and stillX == x and stillY == y
		local bad, badReason = A.Set("host", "true")
		r.invalidArguments = not bad and badReason == "arguments"
		local driver = RegisterStateDriver
		RegisterStateDriver = nil
		local missing, missingReason = A.Set("host", true, 111, 222, 24)
		local _, _, _, afterMissingX = holder:GetPoint()
		r.unavailablePreserved = not missing and missingReason == "unavailable" and
			b:IsShown() and afterMissingX == x
		RegisterStateDriver = driver
		A.Set("host", true)
		r.noGeometry = not b:IsShown()
		r.reset = A.Set("host", false) and b:GetParent() == oldParent
		emit(r)
	`, `function RegisterStateDriver(frame, state, rule)
		assert(not stub.inCombat and state == "visibility" and rule == "[combat] hide; show")
	end`);
	assert.deepEqual(out, { accepted: true, deferred: true, otherRefused: true, placed: true,
		sameButton: true, savedMode: true, invalidGeometry: true, partialPreserved: true, invalidArguments: true,
		unavailablePreserved: true, noGeometry: true, reset: true });
});

test('target tooltip keeps native docking hints and the caption binding', () => {
	const out = part(['Core/Init.lua', 'Core/API.lua', 'Core/Compat.lua', 'Theme/Theme.xml',
		'QoL/QoL.lua', 'QoL/Data.lua', 'QoL/QuickBind.lua', 'QoL/Buttons.lua'], ['stub_qol.lua'], `
		stub.login()
		local P, q = Polestar, stub.qol
		P.Set("qol.targetSimple", true)
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		local b = PolestarTargetButton
		local function hint()
			stub.RunScript(b, "OnEnter")
			return GameTooltip.lines[#GameTooltip.lines]
		end
		P.Set("ui.lockHud", true); stub.runTimers()
		local r = { locked = hint() }
		P.Set("ui.lockHud", false); stub.runTimers()
		r.floating = hint()
		P.UI = P.UI or {}
		local f = CreateFrame("Frame", nil, UIParent)
		f:SetSize(400, 200); f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 600, 400)
		P.UI.GuideFrame = { frame = f }
		P.Set("qol.buttonDock", true); stub.runTimers()
		r.docked = hint()
		q.bindings["CLICK PolestarTargetButton:LeftButton"] = { "F8" }
		P.API.TargetCaption.Set("host", true, 100, 200, 24); stub.runTimers()
		r.caption = hint()
		P.API.TargetCaption.Set("host", false); stub.runTimers()
		r.released = hint()
		emit(r)
	`, `function RegisterStateDriver() assert(not stub.inCombat) end`);
	assert.equal(out.locked, 'Click again for the next name. Shift-drag to move.');
	assert.equal(out.floating, 'Click again for the next name. Drag to move.');
	assert.equal(out.docked, 'Click again for the next name.');
	assert.match(out.caption, /F8/);
	assert.equal(out.released, out.docked);
});

test('native button docking preserves caption ownership through movement and combat release', () => {
	const out = part(['Core/Init.lua', 'Core/API.lua', 'Core/Compat.lua', 'Theme/Theme.xml',
		'QoL/QoL.lua', 'QoL/Data.lua', 'QoL/Buttons.lua'], ['stub_qol.lua'], `
		stub.login()
		local P, q = Polestar, stub.qol
		P.UI = P.UI or {}
		local f = CreateFrame("Frame", nil, UIParent)
		f:SetSize(400, 200); f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 600, 400)
		P.UI.GuideFrame = { frame = f }
		P.Set("qol.buttonDock", true)
		P.Set("qol.targetSimple", false)
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		local B, A, b = P.QoL.Buttons, P.API.TargetCaption, PolestarTargetButton
		local r = { nativeDock = B.Docked() }
		A.Set("host", true, 100, 200, 24); stub.runTimers()
		local host = b:GetParent()
		local function hosted()
			local _, relative = b:GetPoint()
			return b:GetParent() == host and relative == host and b:GetWidth() == 24
		end
		r.hosted = hosted()
		P.Fire("GUIDE_WINDOW_PLACED", true); stub.runTimers()
		r.afterMove = hosted()
		q.combat(true)
		A.Set("host", true, 120, 220, 28)
		P.Fire("GUIDE_WINDOW_PLACED", true); stub.runTimers()
		local _, _, _, x, y = host:GetPoint()
		r.combatDeferred = hosted() and x == 100 and y == 200
		A.Set("host", false)
		r.releaseDeferred = b:GetParent() == host
		q.combat(false); stub.runTimers()
		local _, relative = b:GetPoint()
		r.nativeRestored = b:GetParent() == UIParent and relative ~= host and B.Docked()
		r.sameButton = PolestarTargetButton == b
		r.savedMode = P.Get("qol.targetSimple") == false
		emit(r)
	`, `function RegisterStateDriver() assert(not stub.inCombat) end`);
	assert.deepEqual(out, { nativeDock: true, hosted: true, afterMove: true,
		combatDeferred: true, releaseDeferred: true, nativeRestored: true, sameButton: true, savedMode: true });
});

test('the hosted target button follows Hide All without protecting the hideable layer', () => {
	const out = part(['Core/Init.lua', 'Core/API.lua', 'Core/Compat.lua', 'Theme/Theme.xml',
		'QoL/QoL.lua', 'QoL/Data.lua', 'QoL/Buttons.lua'], ['stub_qol.lua'], `
		stub.login()
		local P, q = Polestar, stub.qol
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		local b, A = PolestarTargetButton, P.API.TargetCaption
		A.Set("host", true, 100, 200, 24); stub.runTimers()
		local parent = b:GetParent()
		local r = { shown = b:IsVisible(), separateLayer = parent:GetParent() == UIParent }
		P.SetHidden(true); stub.runTimers(); r.hidden = not b:IsVisible()
		P.SetHidden(false); stub.runTimers(); r.restored = b:IsVisible()
		q.combat(true)
		P.SetHidden(true); stub.runTimers()
		r.sameParentInCombat = b:GetParent() == parent
		q.combat(false); stub.runTimers(); r.hiddenAfterCombat = not b:IsVisible()
		q.combat(true)
		P.SetHidden(false); stub.runTimers(); r.waitsForCombat = not b:IsVisible()
		q.combat(false); stub.runTimers(); r.restoredAfterCombat = b:IsVisible()
		r.sameButton = PolestarTargetButton == b
		emit(r)
	`, `function RegisterStateDriver() assert(not stub.inCombat) end`);
	assert.deepEqual(out, { shown: true, separateLayer: true, hidden: true, restored: true,
		sameParentInCombat: true, hiddenAfterCombat: true, waitsForCombat: true,
		restoredAfterCombat: true, sameButton: true });
});
