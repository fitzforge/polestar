'use strict';
// #3007 (JimC; Fitz: "cap the whole window"): Maximum height capped only the step's goals area. The parts around it
// (an open tip, the class card, the journey, While you're here, Up next) came on top, so with them the window grew
// well past the cap. The cap now holds the whole window: past it the window stops at the cap and the whole body
// scrolls inside it (the wheel, the gamepad's focus, the current goal kept in sight), the goals shown whole; under
// it nothing changes. Standard and Atlas layouts. Against the real Core + Theme + UI manifests and the fake Engine
// (tests/lua/stub_ui.lua).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A step of nine goals (the `active` one current) with a long tip kept open and five steps of Up next, at a cap of
// 20 % of the 1080 px screen (216 px): the parts around the goals alone pass it.
const pre = (active) => `
uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
local CT = Polestar.UI.ClassToast
local F = PolestarGuideFrame
local function G(t, f) f.t = t; return f end
local goals = {}
for i = 1, 9 do
	goals[i] = G("kill", { verb = "Kill", subject = "Mottled Boar " .. i, subjectKind = "npc", npc = 3098 + i, progress = { cur = 0, max = 8 },
		status = i == ${active} and "active" or "pending" })
end
local steps = { { title = "Valley of Trials", goals = goals,
	note = string.rep("Kobolds wander the mine entrance. Pull them one at a time; the vermin hit softly but come in pairs. ", 6) } }
for i = 2, 8 do steps[i] = { title = "Later step " .. i, goals = { G("kill", { verb = "Kill", subject = "Boar " .. i, subjectKind = "npc", npc = 3000 + i, status = "pending" }) } } end
uistub.guides["test/durotar"] = { id = "test/durotar", pack = "guides", title = "Durotar", faction = "Horde", category = "Leveling",
	minLevel = 1, maxLevel = 12, zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = steps }
table.insert(uistub.order, "test/durotar")
uistub.guides["test/short"] = { id = "test/short", pack = "guides", title = "Short", faction = "Horde", category = "Leveling",
	minLevel = 1, maxLevel = 12, zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1,
	steps = { { title = "One boar", goals = { G("kill", { verb = "Kill", subject = "Mottled Boar", subjectKind = "npc", npc = 3098, status = "active" }) } } } }
table.insert(uistub.order, "test/short")
uistub.player.class, uistub.player.race, uistub.player.faction, uistub.player.level = "WARLOCK", "Orc", "Horde", 10
if LAYOUT == "atlas" then Polestar.Set("ui.layout", "atlas") end
Polestar.Set("ui.wholeStep", true)
Polestar.Set("ui.upcoming", 5)
Polestar.Set("ui.notesOpen", true)
Polestar.Set("ui.maxHeight", 0.2)
uistub.setGuide("test/durotar", 1)
stub.advance(1)
-- The stub does not lay frames out: the window's top edge at the top of the screen.
F.GetTop = function() return 1080 end
local view, body = GF.parts.view, GF.parts.body
-- Whether the current goal's row shows whole in the body's area (GF.Placed: window units, top down, the scroll
-- taken off), and the area under the bars.
function current()
	local barsH
	for _, p in ipairs(GF.Placed()) do if p[1] == "bars" then barsH = p[4] end end
	for _, p in ipairs(GF.Placed()) do
		local g = p[1] == "goals" and p[2].psGoal
		if g and g.status == "active" then return p[3] >= barsH - 0.5 and p[4] <= barsH + view:GetHeight() + 0.5 end
	end
	return "none"
end
local function state()
	return { h = F:GetHeight(), cap = GF.CapHeight() - CT.Reserved() - GF.Below(), view = view:GetHeight(), body = body:GetHeight(),
		over = view.psOver or false, wheel = view.mouseWheel or false, goalsOver = GF.parts.goals.psOver or false,
		scroll = view:GetVerticalScroll(), bars = F:GetHeight() - view:GetHeight(), current = current() }
end
`;

function run(layout, script, { active = 6, gamepad = false } = {}) {
	return runAddon({
		stubs: gamepad ? ['stub_ui.lua', 'stub_gamepad.lua'] : ['stub_ui.lua'],
		before: `LAYOUT = ${JSON.stringify(layout)}`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] },
			{ name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] }],
		// An account that has had Install: Polestar's own layout unless LAYOUT picks Atlas (a new account starts on Atlas).
		saved: { Polestar: 'PolestarDB = { schema = 1, welcomeSeen = 1 }' },
		script: pre(active) + script,
	}).emitted;
}

for (const layout of ['polestar', 'atlas']) {
	test(`${layout}: past the cap the whole window stays inside it and the body scrolls; a short step is as before`, () => {
		const [capped, wheeled, short] = run(layout, `
			emit(state())
			view:SetVerticalScroll(0)
			stub.RunScript(view, "OnMouseWheel", -1)
			local down = view:GetVerticalScroll()
			stub.RunScript(view, "OnMouseWheel", 1)
			emit({ down = down, up = view:GetVerticalScroll() })
			uistub.setGuide("test/short", 1)
			stub.advance(1)
			emit(state())`);
		// Nothing draws past the cap: the window (and what a layout hangs under it, GF.Below) is the cap's height;
		// every part of the body is inside its area, a scroll frame between the bars, which clips it.
		assert.ok(capped.h <= capped.cap + 0.5, `the window keeps to the cap: ${JSON.stringify(capped)}`);
		assert.equal(capped.over, true, 'the body scrolls');
		assert.ok(capped.body > capped.view + 100, `the body holds more than its area shows: ${JSON.stringify(capped)}`);
		assert.ok(capped.view + capped.bars <= capped.cap + 0.5, 'the area sits inside the window');
		assert.equal(capped.goalsOver, false, 'the goals show whole: one scroll, not one in another');
		assert.equal(capped.wheel, true, 'the wheel scrolls it');
		// The current goal (the last) kept in sight: Standard scrolls the body down to it (Atlas sets its goals
		// out so that it shows from the top).
		assert.equal(capped.current, true, `the current goal shows whole: ${JSON.stringify(capped)}`);
		if (layout === 'polestar') assert.ok(capped.scroll > 0, `scrolled to the current goal: ${JSON.stringify(capped)}`);
		assert.deepEqual(wheeled, { down: 48, up: 0 }, 'a notch down from the top, and back up');
		assert.ok(short.h < short.cap - 50, `a short step keeps the window short: ${JSON.stringify(short)}`);
		assert.deepEqual([short.over, short.wheel, short.scroll], [false, false, 0], 'nothing to scroll: the wheel stays the camera\'s');
		assert.equal(short.view, short.body, 'the area is the body\'s own size');
	});
}

// The gamepad's focus moving down the goals brings each into sight: through the goals area (whole, nothing to
// scroll) to the body's area that holds it. The stub lays nothing out: the rows' edges are given from their places.
test('the gamepad focus on a goal out of the body\'s view scrolls the body to it', () => {
	const [top, focused] = run('polestar', `
		local G = Polestar.Gamepad
		emit(state())
		-- Edges from the parts' places at scroll 0 (GF.Placed: window units, top down), the body's top under the bars.
		local barsH
		for _, p in ipairs(GF.Placed()) do if p[1] == "bars" then barsH = p[4] end end
		local TOP = 1000
		body.GetTop = function() return TOP - view:GetVerticalScroll() end
		for _, p in ipairs(GF.Placed()) do
			if p[1] == "goals" then
				local f, at, h = p[2], p[3] - barsH, p[4] - p[3]
				f.GetTop = function() return TOP - at - view:GetVerticalScroll() end
				f.GetBottom = function() return TOP - at - h - view:GetVerticalScroll() end
			end
		end
		local area = GF.parts.goals
		local child = area:GetScrollChild()
		local items = GF.CardItems()
		local first = GF.Placed()
		for _, p in ipairs(first) do if p[2] == items[1] then child.GetTop = function() return TOP - (p[3] - barsH) - view:GetVerticalScroll() end end end
		Polestar.Set("gamepad.withMouse", true)
		Polestar.Bindings.Focus()
		for _ = 1, 5 do stub.press("PADDDOWN") end
		local w = G.Focused(F)
		local s = state()
		s.goal = w and w.psGoal and w.psGoal.subject or false
		emit(s)`, { active: 1, gamepad: true });
	assert.equal(top.scroll, 0, `the first goal current: the body at its top: ${JSON.stringify(top)}`);
	assert.equal(focused.goal, 'Mottled Boar 6');
	assert.equal(focused.current, false, 'the first goal stays current');
	assert.ok(focused.scroll > 0, `the body scrolled to the focused goal: ${JSON.stringify(focused)}`);
});
