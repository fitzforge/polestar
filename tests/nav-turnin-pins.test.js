'use strict';
// No map pin for a hand-in (Nav/Layers.lua updateGoals, updateHere): the game marks a finished quest's NPC on the
// map itself, so a step's turn-in goals (leveling, dungeon and Free mode guides alike: the step view's `t`) and a
// While you're here hand-in line get no pin on the world map, OpenMap's map or the minimap. The arrow is unchanged:
// a hand-in it leads to keeps the target's own marker.
// Runs the real Core/Init.lua + Nav/Nav.xml against tests/lua/stub_nav.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function run(script) {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `local N, nav, P = Polestar.Nav, stub.nav, Polestar.Pins
local function wp(wx, wy, label, extra)
	local m, x, y = nav.mapPoint(wx, wy)
	local t = { map = m, x = x, y = y, label = label, stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 }
	for k, v in pairs(extra or {}) do t[k] = v end
	return t
end
local function pins()
	local out = {}
	for _, pin in ipairs(nav.pins()) do out[#out + 1] = pin.data.layer.name .. ":" .. tostring(nav.tooltipOf(pin)[1]) end
	table.sort(out)
	return out
end
${script}`,
	}).emitted[0];
}

test('a step with a kill and a hand-in pins only the kill; the hand-in has no pin', () => {
	const out = run(`
		local m, x, y = nav.mapPoint(100, 0)
		nav.engine.views[1] = { index = 1, goals = {
			{ index = 1, t = "kill", status = "active", text = "Kill Battleboar", map = m, x = x, y = y },
			{ index = 2, t = "kill", status = "pending", text = "Kill Bristleback", map = 9000, x = 60, y = 60 },
			{ index = 3, t = "turnin", status = "pending", text = "Turn in The Battleboars", map = 9000, x = 40, y = 40 },
		} }
		nav.setWaypoint(wp(100, 0, "Kill Battleboar"))
		nav.showWorldMap(9000)
		emit({ pins = pins() })`);
	assert.deepEqual(out.pins, ['nav.goals:Kill Bristleback', 'nav.target:Kill Battleboar']);
});

test('a hand-in-only step shows no goal pin: the arrow\'s target marker alone', () => {
	const out = run(`
		local m, x, y = nav.mapPoint(100, 0)
		nav.engine.views[1] = { index = 1, goals = {
			{ index = 1, t = "turnin", status = "active", text = "Turn in Break Sharptusk!", map = m, x = x, y = y },
			{ index = 2, t = "turnin", status = "pending", text = "Turn in Rite of Strength", map = 9000, x = 60, y = 60 },
		} }
		nav.setWaypoint(wp(100, 0, "Turn in Break Sharptusk!", { kind = "turnin" }))
		nav.showWorldMap(9000)
		emit({ pins = pins(), goals = #(P.GetLayer("nav.goals") or {}) })`);
	assert.deepEqual(out.pins, ['nav.target:Turn in Break Sharptusk!']);
	assert.equal(out.goals, 0);
});

test('a While you\'re here hand-in line gets no mark on either map; a kill line still does', () => {
	const out = run(`
		Polestar.Set("behavior.whileHerePopups", true)
		local lines = {
			{ step = 3, index = 2, here = "turnin", hereText = "Turn in A Task Unfinished", map = 9000, x = 30, y = 30, appeared = 1 },
		}
		function nav.Engine.GetWhileHereList() return lines end
		nav.showWorldMap(9000)
		N.layers.Update()
		local r = { world = #pins(), minimap = #P.GetMinimapFrames("nav.here") }
		lines = { { step = 4, index = 1, here = "kill", hereText = "Kill Bristleback Quilboar", map = 9000, x = 30, y = 30, appeared = 2 } }
		N.layers.Update()
		r.killWorld, r.killMinimap = pins(), #P.GetMinimapFrames("nav.here")
		emit(r)`);
	assert.equal(out.world, 0, 'no mark on the world map');
	assert.equal(out.minimap, 0);
	assert.deepEqual(out.killWorld, ['nav.here:While you\'re here: Kill Bristleback Quilboar']);
	assert.equal(out.killMinimap, 1);
});
