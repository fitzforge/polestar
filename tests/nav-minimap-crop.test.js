'use strict';
// A minimap addon that crops the square minimap canvas (EllesmereUI's Rectangular map, its WoW Forever square under
// a title bar) masks off a strip top and bottom and says so with the minimap's hit rect insets. What Polestar draws
// on the minimap sits on Pins.MinimapFace, the shown part: on a square map it clips to it, and an edge pin stops at
// its shown edge instead of the canvas's (where it showed over the clock and zone text below the map). A round map
// keeps the whole canvas, unclipped.
// Runs the real Core/Init.lua + Nav/Nav.xml against tests/lua/stub_nav.lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('a cropped square minimap clips the drawings and stops edge pins at its shown edge', () => {
	const out = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `local P, nav = Polestar.Pins, stub.nav
nav.viewRadius = 200
-- A pin 600 yd north of the player: past the rim, so an edge layer clamps it.
local m, x, y = nav.mapPoint(600, 0)
P.SetLayer("test.edge", { { map = m, x = x, y = y, icon = "map:rare", color = { 1, 1, 1, 1 } } },
	{ world = false, minimap = true, edge = true })
local function look()
	stub.advance(0.5)
	local f = P.GetMinimapFrames("test.edge")[1]
	local face = P.MinimapFace()
	local _, _, _, _, top = face:GetPoint(1)
	local _, _, _, _, py = f:GetPoint(1)
	return { y = py, onFace = f:GetParent() == face, clips = face:DoesClipChildren(), top = top }
end
local r = { round = look() }
GetMinimapShape = function() return "SQUARE" end
Minimap:SetHitRectInsets(0, 0, 17.5, 17.5)
r.cropped = look()
Minimap:SetHitRectInsets(0, 0, 0, 0)
r.square = look()
emit(r)`,
	}).emitted[0];
	const half = 70; // the stub minimap is 140 px
	assert.equal(out.round.onFace, true, 'pins draw on the face');
	assert.equal(out.round.clips, false, 'a round minimap is not clipped');
	assert.ok(out.round.y > half - 17.5 && out.round.y < half, `round: at the canvas rim (${out.round.y})`);
	assert.equal(out.cropped.clips, true, 'a square minimap clips what is drawn on it');
	assert.equal(out.cropped.top, -17.5, 'the face leaves the cropped strip off');
	assert.ok(out.cropped.y < half - 17.5, `cropped: inside the shown edge (${out.cropped.y})`);
	assert.ok(out.cropped.y > half - 17.5 - 15, `cropped: at the shown edge (${out.cropped.y})`);
	assert.ok(out.square.y > half - 17.5, `the crop gone: back at the canvas rim (${out.square.y})`);
	assert.equal(out.square.top, 0);
});

// EllesmereUI moves the Minimap out of MinimapCluster a frame after it loads. A frame anchored to the Minimap before
// the move has no size in the client and draws nothing (the route line's frame: no line on the minimap); the face and
// the covers on it are anchored again once the move is seen.
test('the minimap moving to another parent leaves the face and its covers drawable', () => {
	const out = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `local P, nav = Polestar.Pins, stub.nav
nav.viewRadius = 200
local m, x, y = nav.mapPoint(50, 0)
P.SetLayer("test.near", { { map = m, x = x, y = y, icon = "map:rare", color = { 1, 1, 1, 1 } } },
	{ world = false, minimap = true })
stub.advance(0.5)
local cover = P.MinimapCover(3)
local before = cover:IsRectValid()
Minimap:SetParent(CreateFrame("Frame", nil, UIParent))
local stale = cover:IsRectValid()
stub.advance(0.5)
emit({ before = before, stale = stale, face = P.MinimapFace():IsRectValid(), cover = cover:IsRectValid() })`,
	}).emitted[0];
	assert.equal(out.before, true);
	assert.equal(out.stale, false, 'the stub models the stale anchor');
	assert.equal(out.face, true, 'the face is anchored again');
	assert.equal(out.cover, true, 'the cover is anchored again');
});
