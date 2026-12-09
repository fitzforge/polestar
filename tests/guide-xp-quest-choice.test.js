'use strict';
// The guide window's XP line opens Quest XP's menu (QoL/QuestXP.lua: which completed quests count) on a
// right-click, as the game's XP bar does: a UI that draws its own XP bars with no clicks (the game's bar hidden or
// gone, as here: no StatusTrackingBarManager at all) leaves the player no other way to it. Its tooltip says so only
// while the menu would open.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const HINT = 'Right-click to choose which quests count';

const run = (setup) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(5); w.setXP(1000, 2800)
function GetQuestLogRewardXP(id) return ({ [7] = 250, [8] = 400 })[id] end
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({ id = "test/xp", pack = "test", title = "Elwynn", minLevel = 1, maxLevel = 20,
	steps = { { goals = { { t = "accept", quest = 9, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
Polestar.Set("ui.shown", true)
w.accept(7, { 1 }, "Wolves Across the Border"); w.progress(7, 1, 1)
w.accept(8, { 1 }, "Brotherhood of Thieves")
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Engine.SetGuide("test/xp")
local GF = Polestar.UI.GuideFrame
GF.Layout(); stub.advance(1)
GF.UpdateXP({ rate = 12000, timeToLevel = 1800 })
${setup}
stub.advance(1)
local W = Polestar.Widgets
local menus = {}
local show = W.ShowMenu
W.ShowMenu = function(owner, items, opts)
	local rows = {}
	for _, it in ipairs(items) do rows[#rows + 1] = it.text end
	menus[#menus + 1] = { owner = owner == GF.xp, rows = rows }
end
stub.RunScript(GF.xp, "OnMouseUp", "LeftButton")
stub.RunScript(GF.xp, "OnMouseUp", "RightButton")
W.ShowMenu = show
stub.RunScript(GF.xp, "OnEnter")
emit({ shown = GF.xp:IsShown(), menus = menus, tip = GameTooltip.lines })` }).emitted[0];

test('a right-click on the guide window\'s XP line opens the quest XP menu, with no game XP bar to click', () => {
	const out = run('');
	assert.equal(out.shown, true);
	const menus = Object.values(out.menus);
	assert.equal(menus.length, 1, 'the right-click only');
	assert.equal(menus[0].owner, true, 'anchored on the XP line');
	assert.deepEqual(Object.values(menus[0].rows), ['Quests that count on the XP bar', 'Wolves Across the Border  |cff5b9550+250|r']);
	assert.ok(Object.values(out.tip).includes(HINT), Object.values(out.tip).join('\n'));
});

test('with quest XP off the XP line\'s right-click does nothing and its tooltip has no hint', () => {
	const out = run('Polestar.Set("qol.questXPOverlay", false)');
	assert.equal(out.shown, true);
	assert.deepEqual(Object.values(out.menus), []);
	assert.ok(!Object.values(out.tip).includes(HINT), Object.values(out.tip).join('\n'));
});

test('with no completed quest to choose the XP line\'s right-click does nothing and its tooltip has no hint', () => {
	const out = run('w.turnIn(7)');
	assert.equal(out.shown, true);
	assert.deepEqual(Object.values(out.menus), []);
	assert.ok(!Object.values(out.tip).includes(HINT), Object.values(out.tip).join('\n'));
});
