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

// WoW: Forever draws no Line region inside a frame that clips its children, so the route line's frame hangs on the
// Minimap outside the face's clipping, and the strokes keep inside a cropped square map's shown part themselves.
test('route strokes stop at a cropped square minimap\'s shown edge, with no clipping frame over them', () => {
	const out = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml', 'Maps/RouteStrokes.lua'] }],
		login: true,
		script: `local S = Polestar.RouteStrokes
-- A walk from the player 1000 yd north, far past the top of a 200 yd view.
local path = S.Path("walk", { { 1, 0, 0 }, { 1, 1000, 0 } })
local function top(style, square, cropY)
	local buffer = S.New()
	S.Minimap(buffer, { path }, { c = 1, x = 0, y = 0, radius = 200, facing = 0, width = 140, height = 140, scale = 1,
		square = square, cropX = 0, cropY = cropY, style = style, colors = { walk = { 1, 1, 1 } } })
	local y = -math.huge
	for i = 1, buffer.n do y = math.max(y, buffer.y1[i], buffer.y2[i]) end
	return y
end
GetMinimapShape = function() return "SQUARE" end
Minimap:SetHitRectInsets(0, 0, 17.5, 17.5)
stub.advance(0.5)
local clipped, f = false, Polestar.Pins.MinimapCover(3, true)
while f do clipped = clipped or f.clips == true; f = f:GetParent() end
emit({ line = top("line", true, 17.5), dots = top(nil, true, 17.5), whole = top("line", true, 0),
	round = top("line", false, 17.5), faceClips = Polestar.Pins.MinimapFace().clips, coverClipped = clipped })`,
	}).emitted[0];
	assert.ok(out.line <= -17.5 && out.line > -17.5 - 6, `the line stops at the shown edge (${out.line})`);
	assert.ok(out.dots <= -17.5 && out.dots > -17.5 - 12, `the dots stop at the shown edge (${out.dots})`);
	assert.ok(out.whole > -17.5, `uncropped: up to the canvas rim (${out.whole})`);
	assert.ok(out.round > -17.5, `a round map has no crop (${out.round})`);
	assert.equal(out.faceClips, true, 'the face still clips pins on a square map');
	assert.equal(out.coverClipped, false, 'the route line\'s frame has no clipping frame over it');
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
