'use strict';
// Nearby services' Auction house is a page of its own: Any (the quickest auctioneer, as before), Friendly
// (the character's own side's auction house) and Neutral (the goblins', open to both sides: the Codex's
// "AH"). The other side's auctioneers are never offered.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Nearby auction house offers Any, Friendly and Neutral, each on the character\'s side', () => {
	const [result] = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		before: 'stub.maps.useWorld(); stub.maps.place(0, 0); stub.world.faction = "Alliance"',
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Lookup/Codex.lua'] }],
		script: `
local C, Near = Polestar.Codex, Polestar.Nav.nearby
C.Register("meta", { sources = {} })
C.Register("npc", "\\n" .. [[
7\t\tVendor
201\t\tHorde Auctioneer
202\t\tGoblin Auctioneer
203\t\tAlliance Auctioneer]], "\\n" .. [[
7\t20;20;A;;;vendor;;9000,l,700,500
201\t60;60;H;;;auctioneer;;9000,l,505,500
202\t60;60;AH;;;auctioneer;;9000,l,530,500
203\t60;60;A;;;auctioneer;;9000,l,600,500]], 7, 203)
C.Register("role", "\\n" .. [[
vendor\t\t7
auctioneer\t\t201,202,203]])

local function keysOf(page)
	local out = {}
	for _, p in ipairs(page or {}) do out[#out + 1] = p.key .. "=" .. p.label end
	return out
end

local auctionPage
for _, item in ipairs(Near.MenuItems()) do
	if item.key == "auction" then auctionPage = item.page end
end

local any = Near.Find("auction")
local friendly = Near.Find("auction-friendly")
local neutral = Near.Find("auction-neutral")
local goOk = Near.Go("auction-friendly")
local said = stub.messages[#stub.messages]

stub.world.faction = "Horde"
Polestar.Fire("NAMES_LOADED")
local hordeFriendly = Near.Find("auction-friendly")
local hordeNeutral = Near.Find("auction-neutral")

emit({
	page = keysOf(auctionPage),
	any = any and any.id,
	friendly = friendly and friendly.id,
	neutral = neutral and neutral.id,
	goOk = goOk,
	said = said,
	hordeFriendly = hordeFriendly and hordeFriendly.id,
	hordeNeutral = hordeNeutral and hordeNeutral.id,
})`,
	}).emitted;

	assert.deepEqual(result.page, ['auction=Any', 'auction-friendly=Friendly', 'auction-neutral=Neutral']);
	assert.equal(result.any, 202, 'Any: the nearest auctioneer on the character\'s side, the neutral one here');
	assert.equal(result.friendly, 203, 'Friendly: the Alliance auctioneer, past the nearer neutral one');
	assert.equal(result.neutral, 202, 'Neutral: the goblins\' auctioneer');
	assert.equal(result.goOk, true);
	assert.match(result.said, /Nearest friendly auction house: Alliance Auctioneer,/);
	assert.equal(result.hordeFriendly, 201, 'Horde: their own auctioneer, never the Alliance one');
	assert.equal(result.hordeNeutral, 202);
});
