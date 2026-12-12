'use strict';
// Opening All steps must not create invisible labels on every card (#6062).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');
const { TEST_PACK } = require('./helpers/packs');

test('step cards create optional labels on demand and hide them when reused', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `
${TEST_PACK}
local function register(id, profession)
	local steps = {}
	for i = 1, 25 do
		steps[i] = { title = "Step " .. i, goals = { { t = "note", text = "Work " .. i } } }
	end
	if profession then
		steps[1].section = 1
		steps[1].goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 10 } }
		for i = 2, 8 do steps[1].goals[i] = { t = "note", text = "Note " .. i } end
	end
	Polestar.RegisterGuide({ id = id, pack = "test", title = id, minLevel = 1, maxLevel = 60,
		kind = profession and "profession" or nil, steps = steps,
		sections = profession and { { skill = "Mining", skillLine = 186, from = 1, to = 65 } } or nil })
end
register("test/simple")
register("test/counts", true)
stub.login()
Polestar.Set("ui.shown", true)
local E, GF, SL = Polestar.Engine, Polestar.UI.GuideFrame, Polestar.UI.StepList
local function open(id)
	E.SetGuide(id)
	stub.advance(0.5)
	SL.Toggle(true)
	return SL.rows[1]
end
local text, labels = GF.Text, {}
GF.Text = function(parent, ...)
	local fs = text(parent, ...)
	if SL.scroll and parent:GetParent() == SL.scroll.Child then labels[#labels + 1] = fs end
	return fs
end
open("test/simple")
GF.Text = text
local cards = #SL.rows
local unused = 0
for _, fs in ipairs(labels) do if not fs:IsShown() then unused = unused + 1 end end
local r = open("test/counts")
local count = r.G[1].Count
local result = { labels = #labels, unused = unused, head = r.Head:IsShown(), more = r.More:IsShown(),
	count = count:IsShown() and count:GetText() }
assert(open("test/simple") == r)
result.cleared = not r.Head:IsShown() and not r.More:IsShown() and not count:IsShown()
open("test/counts")
result.reused = r.G[1].Count == count and count:IsShown()
result.cards = cards
emit(result)
`,
	}).emitted;
	assert.ok(out.cards > 0 && out.cards < 25);
	assert.ok(out.labels >= out.cards);
	assert.equal(out.unused, 0);
	assert.ok(out.head && out.more);
	assert.equal(out.count, '0/10');
	assert.ok(out.cleared && out.reused);
});
