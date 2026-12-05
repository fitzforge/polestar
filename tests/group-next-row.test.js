'use strict';
// The guide window's group quest banner (UI/GuideFrameBanner.lua): the first
// group quest or escort asked on an account also asks about the next ones
// (Ask me each time, Always skip them, Always do them), once, and never with
// an answer already chosen for all of them.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SETUP = (groupQuests) => `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/g", pack = "test", title = "G", minLevel = 1, maxLevel = 20, steps = { { goals = { { t = "note", text = "One" } } } } })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local GF = Polestar.UI.GuideFrame
Polestar.Set("ui.shown", true)
Polestar.Set("behavior.groupQuests", "${groupQuests}")
local E = Polestar.Engine
E.GroupQuestion = function()
	if Polestar.CharState().groupQuests[7] ~= nil then return nil end
	return 7, "Test quest"
end
local function look()
	GF.Render(); GF.Layout(); stub.advance(1)
	local B = GF.parts.banner
	local row = B.psGroupNext
	local links = {}
	if row then for i, b in ipairs(row.links) do links[i] = { b:IsShown(), b.Label:GetText() } end end
	return { kind = B.psKind or false, q = row and row.Q:IsShown() or false, links = links, h = B:GetHeight() }
end`;

test('the first group quest asks about the next ones; Always skip them answers it and the row stays away', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP('ask')}
local first = look()
local B = GF.parts.banner
B.psGroupNext.links[2]:GetScript("OnClick")(B.psGroupNext.links[2])
stub.advance(1)
local after = look()
emit({ first = first, setting = Polestar.Get("behavior.groupQuests"), seen = Polestar.DB().groupNextSeen, answer = E.GroupAnswer(7), after = after })`,
	}).emitted;
	assert.equal(out.first.kind, 'group');
	assert.equal(out.first.q, true);
	assert.deepEqual(out.first.links.map((l) => l[1]), ['Ask me each time', 'Always skip them', 'Always do them']);
	assert.ok(out.first.links.every((l) => l[0] === true));
	assert.equal(out.setting, 'skip');
	assert.equal(out.seen, true);
	assert.equal(out.answer, 'skip');
	assert.equal(out.after.q, false);
});

test('Ask me each time keeps ask and hides the row; answering the quest itself also counts as seen', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP('ask')}
look()
local B = GF.parts.banner
B.psGroupNext.links[1]:GetScript("OnClick")(B.psGroupNext.links[1])
stub.advance(1)
local ask = look()
Polestar.DB().groupNextSeen = nil
Polestar.CharState().groupQuests[7] = nil
look()
B.Jump:GetScript("OnClick")(B.Jump)
emit({ setting = Polestar.Get("behavior.groupQuests"), ask = ask, seen = Polestar.DB().groupNextSeen })`,
	}).emitted;
	assert.equal(out.setting, 'ask');
	assert.equal(out.ask.kind, 'group');
	assert.equal(out.ask.q, false);
	assert.equal(out.seen, true);
});

test('with "Always do them" already set there is no row', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		script: `${SETUP('do')}
E.GroupQuestion = function() return 7, "Test quest" end
emit(look())`,
	}).emitted;
	assert.equal(out.q, false);
});
