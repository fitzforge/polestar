'use strict';
// Where a material's price comes from (addon/Polestar/Core/Materials.lua, Materials.Price): Polestar's own search
// first; else the newer of Auctionator's and Forever Profiteer's; else TSM's.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// Each addon's answer per item: Auctionator { price, days }, Forever Profiteer { price, quantity, age seconds },
// TSM a price (number for both sources, or { DBMarket = ..., DBMinBuyout = ... }). A false field throws.
const ADDONS = `
atr, fp, tsm = {}, {}, {}
Auctionator = { API = { v1 = {
	GetAuctionPriceByItemID = function(_, id) local a = atr[id]; if a == false then error("broken") end; return a and a[1] end,
	GetAuctionAgeByItemID = function(_, id) local a = atr[id]; return a and a[2] end,
} } }
ForeverProfiteer = { Market = { Current = function(id)
	local r = fp[id]
	if r == false then error("broken") end
	if r then return r[1], r[2], r[3], "Profiteer server" end
end } }
TSM_API = { GetCustomPriceValue = function(source, itemString)
	assert(source == "DBMarket" or source == "DBMinBuyout")
	local id = tonumber(itemString:match("^i:(%d+)$"))
	local v = tsm[id]
	if v == false then error("broken") end
	if type(v) == "table" then return v[source] end
	return v
end }
`;

function prices(script) {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		before: ADDONS,
		login: true,
		script: `
local M = Polestar.Materials
local function quote(item, count)
	local total, info = M.Price(item, count)
	return total and { total = total, each = info.each, age = info.age or -1, source = info.source } or "none"
end
${script}`,
	});
	return emitted[0];
}

test('the newer of Auctionator and Forever Profiteer wins (whole days compared at their midpoint); one with no age loses', () => {
	const out = prices(`
atr[1] = { 100, 2 }; fp[1] = { 90, 5, 3600 }      -- Profiteer an hour old, Auctionator two days
atr[2] = { 100, 0 }; fp[2] = { 90, 5, 3600 }      -- Auctionator today (midpoint 12h) vs Profiteer 1h old
atr[3] = { 100, 0 }; fp[3] = { 90, 5, 64800 }     -- Auctionator today (midpoint 12h) vs Profiteer 18h old
atr[4] = { 100 };    fp[4] = { 90, 5, 3600 }      -- Auctionator gives no age
atr[5] = { 100, 1 }; fp[5] = { 90, 5 }            -- Profiteer gives no age
emit({ quote(1, 3), quote(2, 3), quote(3, 3), quote(4, 3), quote(5, 3) })`);
	assert.deepEqual(out, [
		{ total: 270, each: 90, age: 3600, source: 'profiteer' },
		{ total: 270, each: 90, age: 3600, source: 'profiteer' },
		{ total: 300, each: 100, age: 0, source: 'auctionator' },
		{ total: 270, each: 90, age: 3600, source: 'profiteer' },
		{ total: 300, each: 100, age: 86400, source: 'auctionator' },
	]);
});

test('TSM prefers DBMarket and falls back to DBMinBuyout; a sold-out Profiteer price or a broken addon is skipped', () => {
	const out = prices(`
tsm[1] = 50; atr[1] = { 100, 1 }
tsm[2] = { DBMarket = 60, DBMinBuyout = 40 }
tsm[3] = { DBMinBuyout = 50 }; fp[3] = { 90, 0, 60 } -- a newer snapshot lists none; no DBMarket
atr[4] = false; fp[4] = false; tsm[4] = 70
atr[5] = { 100, 1 }; fp[5] = false; tsm[5] = false
emit({ quote(1, 2), quote(2, 2), quote(3, 2), quote(4, 2), quote(5, 2), quote(6, 2) })`);
	assert.deepEqual(out, [
		{ total: 200, each: 100, age: 86400, source: 'auctionator' },
		{ total: 120, each: 60, age: -1, source: 'tsm' },
		{ total: 100, each: 50, age: -1, source: 'tsm' },
		{ total: 140, each: 70, age: -1, source: 'tsm' },
		{ total: 200, each: 100, age: 86400, source: 'auctionator' },
		'none',
	]);
});

test('Auctionator.API.v1 provided by Forever Price Broker without Auctionator loaded is labelled broker', () => {
	const out = prices(`
atr[1] = { 202, 0 }
local loaded = { ForeverBagValue = true }
C_AddOns = { IsAddOnLoaded = function(name) return loaded[name] == true end }
local broker = quote(1, 2)
loaded.Auctionator = true
local real = quote(1, 2)
emit({ broker = broker, real = real })`);
	assert.deepEqual(out, {
		broker: { total: 404, each: 202, age: 0, source: 'broker' },
		real: { total: 404, each: 202, age: 0, source: 'auctionator' },
	});
});

test('a search the player made beats every addon', () => {
	const out = prices(`
atr[7] = { 100, 0 }; fp[7] = { 90, 5, 60 }; tsm[7] = 50
M.NoteSearch(7, { { price = 120, quantity = 1 }, { price = 130, quantity = 9 } })
emit({ quote(7, 3) })`);
	assert.equal(out[0].source, 'search');
	assert.equal(out[0].total, 120 + 130 * 2);
});
