'use strict';
// A place the data puts on a continent's own map (no zone map of its own: Maraudon's outer caves, Techbot outside
// Gnomeregan, the Deadmines' outer mine) is named for the window by UI.PlaceName: never "Kalimdor". Near the open
// dungeon guide's way in it is "<dungeon>, outside the instance", with no continent coordinates in its Location line;
// a zone's place keeps its zone's name and coordinates.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('a place on the continent map near a dungeon\'s way in is named by the dungeon, a zone\'s place by its zone', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: `
local w = stub.world
w.addMap(1443, { name = "Desolace", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1414, { name = "Kalimdor", c = 1, left = 10000, right = -10000, top = 10000, bottom = -10000 })
local C, UI = Polestar.Compat, Polestar.UI
C.IsWideMap = function(map) return map == 1414 end
-- Desolace 29, 62 (the way in) and Kalimdor 38.3, 57.3 (the outer caves) 100 yards apart; Kalimdor 60, 20 far away.
C.MapToWorld = function(map, x, y)
	if map == 1443 then return 1, 0, 0 end
	if x == 38.3 then return 1, 60, 80 end
	return 1, 5000, 5000
end
Polestar.Dungeons.Get = function(key) return key == "maraudon" and { name = "Maraudon", entrance = { map = 1443, x = 29, y = 62 } } or nil end
Polestar.Engine.GetGuide = function() return { dungeon = "maraudon", steps = {} } end
local cave, far, zone = { map = 1414, x = 38.3, y = 57.3 }, { map = 1414, x = 60, y = 20 }, { map = 1443, x = 29, y = 62 }
local n1, xy1 = UI.PlaceName(cave)
local n2, xy2 = UI.PlaceName(zone)
emit({ n1, xy1, UI.PlaceLocation(cave), n2, xy2, UI.PlaceLocation(zone), (UI.PlaceName(far)) })` }).emitted;
	assert.deepEqual(out, ['Maraudon, outside the instance', false, 'Maraudon, outside the instance', 'Desolace', true, 'Desolace  29.0, 62.0', 'Kalimdor']);
});
