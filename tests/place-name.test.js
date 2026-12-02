'use strict';
// A place the data puts on a continent's own map (no zone map of its own: Maraudon's outer caves, Techbot outside
// Gnomeregan, the Deadmines' outer mine) is named for the window by UI.PlaceName: never "Kalimdor". Near the open
// dungeon guide's way in it is "<dungeon>, outside the instance", with no continent coordinates in its Location line;
// a zone's place keeps its zone's name and coordinates.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon, ADDONS } = require('./helpers/lua');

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

// The real pages (needs the built Codex; skipped without it), with the client's own map tree and bounds (its
// WorldMapArea for the continents and the entrances' zones, as the game answers C_Map): Techbot outside Gnomeregan,
// Maraudon's outer caves and the Deadmines' outer mine are named by their dungeon, never by the continent.
const fs = require('node:fs');
const path = require('node:path');

const { localPacks } = require('./helpers/profile');
const skip = !fs.existsSync(path.join(ADDONS, 'Polestar_Codex', 'Dungeons1.lua')) && 'needs the built Codex';
const CLIENT_MAPS = `
local w = stub.world
w.addMap(1414, { name = "Kalimdor", c = 1, left = 17066.6, right = -19733.211, top = 12799.9, bottom = -11733.3, mapType = 2 })
w.addMap(1415, { name = "Eastern Kingdoms", c = 0, left = 16000, right = -19199.9, top = 7466.6, bottom = -16000, mapType = 2 })
w.addMap(1426, { name = "Dun Morogh", c = 0, left = 1802.083, right = -3122.917, top = -3877.083, bottom = -7160.417, parent = 1415, mapType = 3 })
w.addMap(1443, { name = "Desolace", c = 1, left = 4233.333, right = -262.5, top = 452.083, bottom = -2545.833, parent = 1414, mapType = 3 })
w.addMap(1436, { name = "Westfall", c = 0, left = 3016.667, right = -483.333, top = -9400, bottom = -11733.333, parent = 1415, mapType = 3 })
local getInfo = C_Map.GetMapInfo
function C_Map.GetMapInfo(id)
	local info = getInfo(id)
	local m = w.maps[id]
	if info and m and m.mapType then info.mapType = m.mapType end
	return info
end
`;
for (const [faction, race, key, level, want] of [
	['Alliance', 'Human', 'gnomeregan', 38, 'Gnomeregan, outside the instance'],
	['Horde', 'Orc', 'maraudon', 55, 'Maraudon, outside the instance'],
	['Alliance', 'Human', 'deadmines', 26, 'Deadmines, outside the instance'],
]) {
	test(`${key} (${faction}): its steps on the continent's map are named by the dungeon`, { skip }, () => {
		const packs = localPacks();
		const [names] = runAddon({ stubs: ['stub_world.lua', ...packs.stubs], before: packs.before, addons: ['Polestar'], login: true, script: `
${CLIENT_MAPS}
w.level, w.race, w.raceName, w.faction = ${level}, "${race}", "${race}", "${faction}"
local D = Polestar.Dungeons
D.Load()
D.PickUp("${key}")
stub.advance(0.5)
local out = {}
for _, s in ipairs(Polestar.Engine.GetGuide().steps) do
	for _, g in ipairs(s.goals) do
		if g.map == 1414 or g.map == 1415 then out[#out + 1] = Polestar.UI.PlaceLocation(g) end
	end
end
emit(out)` }).emitted;
		assert.ok(names.length > 0, `${key}: no step on the continent's map`);
		for (const n of names) assert.equal(n, want);
	});
}
