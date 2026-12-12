'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function run(script) {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `local N, API, nav = Polestar.Nav, Polestar.Nav.API, stub.nav
local function label() local t = N.GetTarget(); return t and t.label or false end
local function wp(label, step)
	nav.setWaypoint({ map = 9000, x = 50, y = 50, label = label, stepIndex = step, goalIndex = 1, kind = "goto", r = 8 })
end
wp("First", 1)
${script}`,
	}).emitted[0];
}

test('suppression is owner-specific and retains changing Engine waypoints (#2713)', () => {
	const out = run(`
local r = { original = label(), available = type(API.SuppressEngine) == "function" }
if API.SuppressEngine then
	r.a = API.SuppressEngine("A", true)
	r.hidden = label()
	r.b = API.SuppressEngine("B", true)
	wp("Second", 2)
	r.stillHidden = label()
	API.SuppressEngine("A", false)
	r.oneLeft = label()
	API.SuppressEngine("B", false)
	r.back = label()
	r.invalid = API.SuppressEngine("", true)
end
emit(r)`);
	assert.deepEqual(out, { original: 'First', available: true, a: true, hidden: false, b: true,
		stillHidden: false, oneLeft: false, back: 'Second', invalid: false });
});

test('overrides and holds still work and an owner can cancel beneath a hold', () => {
	const out = run(`
local r = {}
if API.SuppressEngine then API.SuppressEngine("A", true) end
API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
r.override = label()
N.Hold(9000, 70, 50, "Corpse")
r.hold = label()
r.other = API.Cancel("Someone")
r.cancel = API.Cancel("Helper")
r.stillHeld = label()
N.Unhold()
r.after = label()
if API.SuppressEngine then API.SuppressEngine("A", false) end
r.back = label()
emit(r)`);
	assert.deepEqual(out, { override: 'Camp', hold: 'Corpse', other: false, cancel: true, stillHeld: 'Corpse',
		after: false, back: 'First' });
});

test('an override set beneath a hold returns, but a replaced override does not belong to the old owner', () => {
	const out = run(`
API.SuppressEngine("A", true)
N.HoldNothing()
API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
local r = { held = label() }
N.Unhold()
r.released = label()
N.SetTarget(9000, 25, 75, "Replacement")
N.Hold(9000, 70, 50, "Corpse")
r.stale = API.Cancel("Helper")
N.Unhold()
r.replaced = label()
N.ReleaseTarget()
r.hidden = label()
API.SuppressEngine("A", false)
r.restored = label()
emit(r)`);
	assert.deepEqual(out, { held: false, released: 'Camp', stale: false, replaced: 'Replacement',
		hidden: false, restored: 'First' });
});
