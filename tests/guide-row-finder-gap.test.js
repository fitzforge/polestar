'use strict';
// A goal row's Group Finder button and its count (UI/GuideFrame.lua's row layout): the count never touches the
// button. Standard's count (the line's end) stands 8 left of the button, as beside Skip and Share; Atlas's count column (its skin's, at the
// row's edge) keeps the button left of it with a gap, as it does Skip and Share. Kobold Camp Cleanup's kill goal
// (0/10) with the finder on, at UI scale 1.0.
const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const run = (layout, { transparent = false, total = 10 } = {}) => runAddon({
	stubs: ['stub_world.lua', 'stub_party.lua', 'stub_groupfinder.lua'],
	addons: ['Polestar', { name: 'Polestar_Skins', files: ['Skins/Atlas/Atlas.lua', 'Layouts/Atlas/Atlas.lua'] }],
	login: true,
	script: `
${transparent ? 'Polestar.Set("ui.style", "transparent"); Polestar.Set("guideWindow.checkSize", 1.5)' : ''}
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48.5, 42.5)
w.accept(7, { { text = "Kobold Vermin slain: 0/${total}", required = ${total} } }, "Kobold Camp Cleanup")
stub.advance(1)
${layout ? `Polestar.Theme.SetLayout("${layout}"); stub.advance(1)` : ''}
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/kobolds", pack = "test", title = "Kobolds", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Kobolds", goals = { { t = "kill", quest = 7, oi = 1, target = "Kobold Vermin", count = ${total}, map = 1429, x = 47, y = 35 } } },
} })
Polestar.Engine.SetGuide("test/kobolds")
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("ui.shown", true)
stub.advance(8)
local GF = Polestar.UI.GuideFrame
GF.Layout(); stub.advance(1)
-- An anchor's inset from the row's right edge.
local function inset(region, point)
	for i = 1, region:GetNumPoints() do
		local p, _, _, x = region:GetPoint(i)
		if p == point then return -x end
	end
end
for _, r in ipairs(Polestar.Theme.GuideParts().rows or {}) do
	if r:IsShown() and r.psGoal and r.psGoal.t == "kill" then
		local f = r.psFinder
		GF.MeasureRow(r, 320)
		local count = (r.psSkinCount and r.psSkinCount:IsShown() and r.psSkinCount) or (r.psCountCol and r.psCountCol:IsShown() and r.psCountCol)
		local cw, cr, text
		if count then
			cw, cr, text = math.ceil(count:GetUnboundedStringWidth()), inset(count, "RIGHT"), count:GetText()
		else
			-- Standard's count ends the goal's line: the text's right edge, as wide as the row leaves it.
			local _, _, _, x = r.Text:GetPoint(1)
			cr = 320 - x - r.Text:GetWidth()
			cw, text = 0, (r.Text:GetText() or ""):match("(%d+/%d+)")
		end
		emit({ tick = r.Check:IsShown(), finder = f ~= nil and f:IsShown(), count = text, skin = count ~= nil and count == r.psSkinCount,
			finderLeft = inset(f, "TOPRIGHT") + f:GetWidth(), finderRight = inset(f, "TOPRIGHT"), countLeft = cr + cw, countRight = cr })
	end
end`,
}).emitted[0];

test('Standard: the count column stands clear of the Group Finder button', () => {
	const out = run();
	assert.equal(out.finder, true);
	assert.equal(out.count, '0/10');
	assert.equal(out.skin, false);
	assert.ok(out.countRight - out.finderLeft >= 8, JSON.stringify(out));
});

test('Atlas: the Group Finder button stands clear of the count at the row\'s edge', () => {
	const out = run('atlas');
	assert.equal(out.finder, true);
	assert.equal(out.skin, true, 'Atlas\'s own count column');
	assert.ok(out.finderRight - out.countLeft >= 4, JSON.stringify(out));
});

test('Atlas hides the checkbox behind the count even with a larger tick in transparent mode (#6158)', () => {
	const out = run('atlas', { transparent: true, total: 1 });
	assert.equal(out.skin, true);
	assert.equal(out.count, '0/1');
	assert.equal(out.tick, false);
});
