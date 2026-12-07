'use strict';
// #5454: a full garbage collection goes over every Lua object the client holds, so the pause it makes grows
// with their number more than with their bytes. Polestar_ItemDB's entries were one string an item in one table
// (the whole pack held 14,178 objects); each Register's entries are now one string with an index of numbers (3,740).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon, tocFiles } = require('./helpers/lua');

test('the item database holds a few Lua objects, not one an item (#5454)', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		before: `stub.packs.Polestar_ItemDB = { ${tocFiles('Polestar_ItemDB').map((f) => JSON.stringify(f)).join(', ')} }`,
		addons: ['Polestar'],
		script: `
-- Tables, strings and functions reachable from the globals and the registry.
local function objects()
	collectgarbage("collect"); collectgarbage("collect")
	local seen, n, stack = {}, 0, { _G, debug.getregistry() }
	while #stack > 0 do
		local o = table.remove(stack)
		local t = type(o)
		if (t == "table" or t == "string" or t == "function") and not seen[o] then
			seen[o] = true
			n = n + 1
			if t == "table" then
				for k, v in next, o do stack[#stack + 1] = k; stack[#stack + 1] = v end
				stack[#stack + 1] = getmetatable(o)
			elseif t == "function" then
				for i = 1, 255 do
					local name, v = debug.getupvalue(o, i)
					if not name then break end
					stack[#stack + 1] = v
				end
			end
		end
	end
	return n
end
local DB = Polestar.ItemDB
local items, register = 0, DB.Register
DB.Register = function(m, list) for _ in pairs(list) do items = items + 1 end return register(m, list) end
local before = objects()
C_AddOns.LoadAddOn("Polestar_ItemDB")
local rec = DB.Get(837)
emit({ items = items, held = objects() - before, armor = rec and rec.stats.armor })`,
	}).emitted;
	assert.ok(out.items > 10000, `the item database registers its items (${out.items})`);
	assert.equal(out.armor, 29, 'an item reads back');
	// The quest rewards and sources (Forever.lua's RegisterLeveling) are left as they are: about 3,600 objects.
	assert.ok(out.held < 5000, `the item database holds ${out.held} Lua objects for ${out.items} items, over 5000`);
});
