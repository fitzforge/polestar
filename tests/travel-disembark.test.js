'use strict';
// Early disembark from a boat or transport (#4595): swimming away from the
// pier or jumping off mid-crossing, walking away inland after approaching the
// dock, or running on land under own speed after departure must clear the
// boarded state and replan instead of waiting for boardDeadline. Standing or
// shifting briefly on a moving deck must stay underway.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const NAV_FILES = ['Core/Init.lua', 'Nav/Nav.xml'];

const PRELUDE = `
local N = Polestar.Nav
local nav = stub.nav
nav.faction = "Alliance"
Polestar.CharState().flags.taxiSeen = { [0] = true, [1] = true }
nav.useTravelWorld(nil, 30)
local function route()
	local legs, ci = N.GetRoute()
	local out = {}
	for i = ci or 1, legs and #legs or 0 do
		out[#out + 1] = legs[i].kind .. "|" .. legs[i].label
	end
	return out
end
local function curLeg()
	local legs, ci = N.GetRoute()
	return legs and legs[ci] or nil
end
local function state()
	local s = N.Sample()
	local leg = curLeg()
	return {
		sample = s,
		route = route(),
		kind = leg and leg.kind or nil,
		underway = leg and leg.underway == true or false,
		caption = N.travel and N.travel.CurrentLabel() or nil,
	}
end
`;

function runNav(script) {
	return runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: NAV_FILES }],
		login: true,
		script: PRELUDE + '\n' + script,
	}).emitted[0];
}

test('Compat.GetPlayerSpeed reads active speed and hides secret or errored values', () => {
	const [out] = runAddon({
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua'] }],
		login: true,
		script: `
			local C = Polestar.Compat
			assert(type(C.GetPlayerSpeed) == "function", "missing Compat.GetPlayerSpeed")
			local speed = 0
			function GetUnitSpeed(u) return speed, 7, 0, 0 end
			local a = C.GetPlayerSpeed()
			speed = 7
			local b = C.GetPlayerSpeed()
			function GetUnitSpeed() error("blocked") end
			local c = C.GetPlayerSpeed()
			local secret = setmetatable({}, {})
			function issecretvalue(v) return v == secret end
			function GetUnitSpeed() return secret, 7, 0, 0 end
			local d = C.GetPlayerSpeed()
			emit({ a = a, b = b, errNil = c == nil, secretNil = d == nil })
		`,
	}).emitted;
	assert.deepEqual(out, { a: 0, b: 7, errNil: true, secretNil: true });
});

test('jumping off a sailing boat into water replans promptly instead of waiting for boardDeadline (#4595)', () => {
	const out = runNav(`
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		local atDock = state()
		-- Boat pulls away past LEAVE while standing on deck: underway.
		nav.place(-1050, 0, 0)
		local underway = state()
		-- Player jumps off the boat into the water: arrow Sample notices first, then ticker Refreshes.
		nav.swimming = true
		nav.place(-1060, 0, 0)
		local jumpedSample = state()
		stub.advance(1)
		local afterTick = state()
		emit({ atDock = atDock, underway = underway, jumpedSample = jumpedSample, afterTick = afterTick })
	`);
	assert.equal(out.atDock.route[0], 'boat|Take the boat to Farland Pier');
	assert.equal(out.underway.underway, true);
	assert.equal(out.underway.caption, 'Riding the boat to Farland Pier');
	assert.equal(out.jumpedSample.underway, false);
	assert.equal(out.afterTick.underway, false);
	assert.equal(out.afterTick.route[0], 'walk|Walk to the boat');
});

test('jumping off into water also replans on the Refresh ticker when Nav.Sample is not polled (#4595)', () => {
	const out = runNav(`
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		N.Sample()
		nav.place(-1050, 0, 0)
		N.Sample()
		assert(curLeg() and curLeg().underway == true, "expected underway")
		-- Only Refresh runs while arrow updates are paused/hidden: must still replan on water.
		nav.swimming = true
		nav.place(-1060, 0, 0)
		stub.advance(1)
		local leg = curLeg()
		emit({ route = route(), underway = leg and leg.underway == true or false })
	`);
	assert.equal(out.underway, false);
	assert.equal(out.route[0], 'walk|Walk to the boat');
});

test('swimming past BOARD from the dock clears boarded instead of marking the boat underway (#4595)', () => {
	const out = runNav(`
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		N.Sample()
		nav.swimming = true
		nav.place(-965, 0, 0) -- 65 yd from dock: > BOARD (60), < LEAVE (90)
		local at65 = state()
		stub.advance(1)
		local replanned = state()
		emit({ at65 = at65, replanned = replanned })
	`);
	assert.equal(out.at65.underway, false);
	assert.equal(out.replanned.route[0], 'walk|Walk to the boat');
});

test('walking away from the dock on foot past LEAVE clears boarded and replans (#4595)', () => {
	const out = runNav(`
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		N.Sample()
		-- Walk inland on dry ground past LEAVE (90 yd) under own power.
		nav.speed = 7
		nav.swimming = false
		nav.place(-750, 0, 0) -- 150 yd from Testshire Docks
		local walked = state()
		stub.advance(1)
		local replanned = state()
		emit({ walked = walked, replanned = replanned })
	`);
	assert.equal(out.walked.underway, false);
	assert.equal(out.replanned.underway, false);
	assert.equal(out.replanned.route[0], 'walk|Walk to the boat');
});

test('running continuously on dry land after departure clears underway after brief deck movement window (#4595)', () => {
	const out = runNav(`
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		N.Sample()
		nav.place(-1050, 0, 0)
		local underway = state()
		-- Brief 2 s step on deck: stays underway.
		nav.speed = 7
		stub.advance(2)
		N.Sample()
		local brief = state()
		nav.speed = 0
		stub.advance(1)
		N.Sample()
		-- Disembark onto dry shore/bridge without hitting water and run away for 6 s.
		nav.speed = 7
		N.Sample()
		stub.advance(6)
		N.Sample()
		stub.advance(1)
		local ran = state()
		emit({ underway = underway, brief = brief, ran = ran })
	`);
	assert.equal(out.underway.underway, true);
	assert.equal(out.brief.underway, true);
	assert.equal(out.ran.underway, false);
	assert.equal(out.ran.route[0], 'walk|Walk to the boat');
});

test('controls: standing on the departing ship stays underway and harbor swimming within BOARD waits cleanly', () => {
	const out = runNav(`
		-- Standing still while the boat sails away (own speed 0) keeps the ride underway (#3538).
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		N.Sample()
		nav.place(-1050, 0, 0)
		local s1 = state()
		stub.advance(5)
		nav.place(-1200, 0, 0)
		local s2 = state()
		-- Swimming right by the dock (d = 25 <= BOARD) must neither mark underway nor churn to walk.
		nav.place(-895, 0, 0)
		N.SetTarget(9001, 50, 50, "Farland quest")
		nav.swimming = true
		nav.place(-875, 0, 0)
		local s3 = state()
		stub.advance(1)
		local s4 = state()
		emit({ s1 = s1, s2 = s2, s3 = s3, s4 = s4 })
	`);
	assert.equal(out.s1.underway, true);
	assert.equal(out.s2.underway, true);
	assert.equal(out.s2.caption, 'Riding the boat to Farland Pier');
	assert.equal(out.s3.underway, false);
	assert.equal(out.s4.route[0], 'boat|Take the boat to Farland Pier');
});
