'use strict';
// #5996: Mount vendors (Harb Clawhoof and the other racial, reputation and PvP mount vendors) keep their
// `vendor` role in the Codex for item-seller lookups (Nearby.Sellers, Lookup), but must stay out of everyday
// vendor suggestions ("Sell before heading out", `/polestar near vendor`, Go to) because they do not open a
// merchant window without Riding or rank.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('mount vendors stay out of Nearby vendor, GoTo vendor, and While here sell reminders (#5996)', () => {
	const [result] = runAddon({
		stubs: ['stub_world.lua'],
		before: `
local w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 2000, right = -4000, top = 0, bottom = -4000 })
w.faction = "Horde"
w.level = 6
w.zone, w.subzone = "Mulgore", "Bloodhoof Village"
w.resting = true
w.moveTo(1412, 46.66, 62.02)
w.onQuest(748, { 6 }, "Poison Water")
C_Container = C_Container or {}
C_Container.GetContainerNumSlots = function(bag) return bag == 0 and 16 or 0 end
C_Container.GetContainerNumFreeSlots = function(bag) return bag == 0 and 2 or 0, 0 end
`,
		addons: ['Polestar'],
		script: `
Polestar.MapFrames.era[1412] = { c = 1, left = 2000, right = -4000, top = 0, bottom = -4000 }
local npcs = {
	[3685] = { id = 3685, name = "Harb Clawhoof", subName = "Kodo Mounts", faction = "H", spawns = { { map = 1412, x = 46.65, y = 62.08 } } },
	[3081] = { id = 3081, name = "Wunna Darkmane", subName = "Trade Goods", faction = "H", spawns = { { map = 1412, x = 45.56, y = 61.73 } } },
	[384]  = { id = 384,  name = "Katie Hunter", subName = "Horse Breeder", faction = "A", spawns = { { map = 1412, x = 46.6, y = 62.0 } } },
}
local roles = { vendor = { 384, 3081, 3685 } }
local items = {
	[15277] = { id = 15277, name = "Gray Kodo", sources = { { type = "vendor", npc = 3685 } } },
}
Polestar.Codex = {
	IsLoaded = function() return true end,
	Load = function() return true end,
	WithRole = function(r) return roles[r] or {} end,
	Npc = function(id) return npcs[id] end,
	Item = function(id) return items[id] end,
	Name = function(kind, id)
		if kind == "npc" and npcs[id] then return npcs[id].name end
	end,
	Each = function(kind, fn)
		if kind == "npc" then
			for id, n in pairs(npcs) do
				if fn(id, n.name) == false then break end
			end
		end
	end,
}

Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({
	id = "test/mulgore", pack = "test", title = "Mulgore", minLevel = 1, maxLevel = 13,
	steps = {
		{ title = "Bloodhoof Village", goals = { { t = "goto", map = 1412, x = 46.66, y = 62.02 } } },
		{ title = "Poison Water", goals = {
			{ t = "collect", item = 4758, itemName = "Prairie Wolf Paw", count = 6, quest = 748, map = 1412, x = 49.0, y = 67.4 },
			{ t = "collect", item = 4759, itemName = "Plainstrider Talon", count = 4, quest = 748, map = 1412, x = 50.2, y = 67.0 },
		} },
	},
})
Polestar.Set("guide", "test/mulgore")
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Engine.OpenTab("test/mulgore", true)
stub.advance(0.6)

-- Step 1 done -> step 2 (Poison Water, out on the plains) while standing 5 yd from Harb Clawhoof.
stub.world.moveTo(1412, 46.66, 62.02)
stub.advance(0.6)
-- Move slightly so the step completes and step 2 is live, still in Bloodhoof Village.
stub.world.moveTo(1412, 46.65, 62.05)
stub.advance(0.6); stub.advance(0.6)

local E, Near, GoTo = Polestar.Engine, Polestar.Nav.nearby, Polestar.Nav.goTo
local sellSub
for _, v in ipairs(E.GetWhileHereList()) do
	if v.here == "sell" then sellSub = v.hereSub; break end
end

local nearVendor = Near.Find("vendor")
local places = Near.PlacesOn("vendor", 1) or {}
local placeIds = {}
for _, p in ipairs(places) do placeIds[#placeIds + 1] = p.id end

local sellers = Near.Sellers(15277, 1) or {}
local sellerIds = {}
for _, p in ipairs(sellers) do sellerIds[#sellerIds + 1] = p.id end

local goVendor = GoTo.Search("vendor")
local goVendorIds = {}
for _, r in ipairs(goVendor or {}) do goVendorIds[#goVendorIds + 1] = r.id end

Polestar.Search = nil
local goHarb = GoTo.Search("Harb Clawhoof")
local goHarbIds = {}
for _, r in ipairs(goHarb or {}) do goHarbIds[#goHarbIds + 1] = r.id end

local hasHarb = Near.MOUNT_VENDORS and Near.MOUNT_VENDORS[3685] or false

emit({
	live = E.GetLiveStep(),
	sellSub = sellSub,
	nearVendor = nearVendor and nearVendor.id,
	placeIds = placeIds,
	sellerIds = sellerIds,
	goVendorIds = goVendorIds,
	goHarbIds = goHarbIds,
	hasHarb = hasHarb,
})
`,
	}).emitted;

	assert.equal(result.live, 2);
	assert.equal(result.nearVendor, 3081, 'Nearby.Find("vendor") skips Harb Clawhoof and picks Wunna Darkmane');
	assert.deepEqual(result.placeIds, [3081], 'Nearby.PlacesOn("vendor", 1) leaves Harb Clawhoof out');
	assert.equal(result.sellSub, 'Wunna Darkmane (Trade Goods)', 'Sell before heading out picks Wunna Darkmane, never Harb Clawhoof');
	assert.deepEqual(result.goVendorIds, [3081], 'GoTo "vendor" search skips Harb Clawhoof');
	assert.deepEqual(result.sellerIds, [3685], 'Nearby.Sellers still finds Harb Clawhoof for Gray Kodo');
	assert.deepEqual(result.goHarbIds, [3685], 'GoTo name search still finds Harb Clawhoof');
	assert.equal(result.hasHarb, true);
});

test('MOUNT_VENDORS covers all racial, reputation and PvP mount vendors (#5996)', () => {
	const [missingCount] = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml'] }],
		script: `
local expected = { 384, 1261, 1460, 2357, 3362, 3685, 4730, 4731, 4885, 7747, 7748, 7952, 7955, 10618, 12783, 12796 }
local out = {}
local t = Polestar.Nav.nearby.MOUNT_VENDORS or {}
for _, id in ipairs(expected) do
	if not t[id] then out[#out + 1] = id end
end
emit(#out)
`,
	}).emitted;

	assert.equal(missingCount, 0);
});
