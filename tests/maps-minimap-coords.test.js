'use strict';
// The minimap's coordinate readout (maps.minimapCoords, Maps/Coords.lua): a 5 Hz tick that repaints only when the
// shown tenth changes. Standing still it does not read the map position again (each reading makes a table in the
// client): the player's world position (Compat.PlayerSpot) says nothing moved. A move reads it and repaints; where
// the client gives no world position (an instance, here no height), every tick reads the map position as before.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('standing still reads no map position; a move repaints the readout', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 41.23, 65.47, 12)
local reads = 0
-- The readout's own readings (other modules read the position too).
local C = Polestar.Compat
local pos = C.GetPlayerMapPosition
C.GetPlayerMapPosition = function(...)
	if debug.getinfo(2, "S").source:find("Maps/Coords.lua", 1, true) then reads = reads + 1 end
	return pos(...)
end
Polestar.Set("maps.minimapCoords", true)
stub.advance(1)
local text = PolestarMinimapCoords.Text
local r = { first = text:GetText() }
reads = 0
stub.advance(10)
r.still = reads
w.moveTo(1429, 42.71, 65.47, 12)
stub.advance(0.5)
r.moved = text:GetText()
-- No height: no world position to compare, so every tick reads the map position.
w.moveTo(1429, 43.5, 65.47, nil)
reads = 0
stub.advance(2)
r.blind = reads
r.blindText = text:GetText()
emit(r)`,
	}).emitted;
	assert.equal(out.first, '41.2, 65.5');
	assert.equal(out.still, 0, 'ten seconds standing still: no map position read');
	assert.equal(out.moved, '42.7, 65.5', 'a move repaints');
	assert.ok(out.blind >= 8, `no world position: read every tick (${out.blind})`);
	assert.equal(out.blindText, '43.5, 65.5');
});
