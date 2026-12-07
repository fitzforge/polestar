'use strict';
// Polestar.API.PaintBagButton (docs/API.md, Core/BagSlots.lua Slots.Paint): a
// bag window Polestar has no hook for hands each item button over as it
// fills it. Every painter paints it as it does the client's own (view
// "client"), an empty slot takes the marks off, and Polestar repaints the
// buttons on screen when a mark changes (Slots.Redraw).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test("another addon's bag buttons are painted as it hands them over, and repainted while on screen", () => {
	const out = runAddon({
		before: `local LINK = "|cffffffff|Hitem:772::::::::|h[Large Fang]|h|r"
			C_Container = {
				GetContainerItemLink = function(bag, slot) if bag == 0 and slot == 3 then return LINK end end,
			}`,
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/LuaChunks.lua', 'Core/BagSlots.lua', 'Core/API.lua'] }],
		script: `
		local API, Slots = Polestar.API, Polestar.BagSlots
		local LINK = C_Container.GetContainerItemLink(0, 3)
		local seen = {}
		Slots.Painter("probe", function(button, view, id, link)
			seen[#seen + 1] = { name = button.name, view = view, id = id or false, link = link ~= nil }
		end)
		local function take() local out = seen; seen = {}; return out end
		local function button(name, shown)
			return { name = name, IsVisible = function() return shown end }
		end
		local a, b = button("a", true), button("b", false)
		-- With its link; without one, read from the slot; an empty slot: no item.
		API.PaintBagButton(a, 0, 3, LINK)
		API.PaintBagButton(b, 0, 3)
		API.PaintBagButton(b, 0, 4)
		emit(take())
		-- A mark changes: the buttons on screen are painted again with what they showed.
		API.PaintBagButton(b, 0, 3)
		take()
		Slots.Redraw("probe")
		emit(take())
		-- Another owner's marks changing leaves this painter alone.
		Slots.Redraw("other")
		emit(take())
		-- Not a frame: ignored.
		API.PaintBagButton(nil, 0, 3)
		API.PaintBagButton("a", 0, 3)
		emit(take())
		`,
	}).emitted;
	assert.deepEqual(out[0], [
		{ name: 'a', view: 'client', id: 772, link: true },
		{ name: 'b', view: 'client', id: 772, link: true },
		{ name: 'b', view: 'client', id: false, link: false },
	]);
	assert.deepEqual(out[1], [{ name: 'a', view: 'client', id: 772, link: true }], 'only the button on screen');
	assert.equal(Object.keys(out[2]).length, 0, "another owner's redraw");
	assert.equal(Object.keys(out[3]).length, 0, 'not a frame');
});

test('PaintBagButton is there with only Core loaded', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		script: `emit(type(Polestar.API.PaintBagButton))`,
	}).emitted;
	assert.equal(out, 'function');
});
