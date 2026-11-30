'use strict';
// Polestar.Hooks.PinLines: another addon adds lines to a map pin's tooltip
// (world map and minimap) after the pin's own, told the pin's layer and the
// pin as the layer was given it; an error in one callback costs no one else
// their lines, and removing the callback takes its lines away.
// Runs the real Core/Init.lua, Nav/Nav.xml and Core/Hooks.lua against tests/lua/stub_nav.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');

// Core/Hooks.lua after login, once stub_nav.lua has given Polestar its Compat.
const HOOKS = path.join(__dirname, '..', 'addon', 'Polestar', 'Core', 'Hooks.lua');

function run(script) {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `assert(loadfile(${JSON.stringify(HOOKS)}))("Polestar", Polestar)
local H, P, nav = Polestar.Hooks, Polestar.Pins, stub.nav
local m, x, y = nav.mapPoint(40, 0)
P.SetLayer("test.quests", { { map = m, x = x, y = y, kind = "available", refs = { 783 },
	tooltip = function(tt) tt:AddLine("A Threat Within") end } })
nav.showWorldMap(m)
local function hover(f, script)
	GameTooltip.lines = {}
	f:GetScript(script or "OnEnter")(f)
	return table.concat(GameTooltip.lines, " / ")
end
local function worldPin()
	for _, f in ipairs(nav.pins()) do if f.data.layer and f.data.layer.name == "test.quests" then return f end end
end
local function minimapPin() return P.GetMinimapFrames("test.quests")[1] end
${script}`,
	}).emitted[0];
}

test('world map and minimap: the callback\'s lines come after the pin\'s own, told the layer and the pin', () => {
	const out = run(`
		local seen = {}
		H.PinLines("Other", function(tt, layer, pin)
			seen[#seen + 1] = layer .. ":" .. tostring(pin.refs and pin.refs[1])
			tt:AddLine("Leads to: Kobold Camp Cleanup")
		end)
		local w, mm = worldPin(), minimapPin()
		emit({ world = w and hover(w) or false, minimap = mm and hover(mm) or false, seen = table.concat(seen, ",") })`);
	assert.equal(out.world, 'A Threat Within / Leads to: Kobold Camp Cleanup');
	assert.equal(out.minimap, 'A Threat Within / Leads to: Kobold Camp Cleanup');
	assert.equal(out.seen, 'test.quests:783,test.quests:783');
});

test('a callback that errors costs the others nothing; removing one takes its lines away', () => {
	const out = run(`
		local errs = 0
		local was = Polestar.NoteError
		Polestar.NoteError = function() errs = errs + 1 end
		H.PinLines("Broken", function() error("boom") end)
		H.PinLines("Other", function(tt) tt:AddLine("Breadcrumb") end)
		local f = minimapPin()
		local with = hover(f)
		H.PinLines("Other", nil)
		local without = hover(f)
		Polestar.NoteError = was
		emit({ with = with, without = without, errs = errs })`);
	assert.equal(out.with, 'A Threat Within / Breadcrumb');
	assert.equal(out.without, 'A Threat Within');
	assert.ok(out.errs >= 1, 'the error is noted');
});

test('no callback: a pin\'s tooltip is its own lines, as before', () => {
	const out = run(`emit(hover(minimapPin()))`);
	assert.equal(out, 'A Threat Within');
});
