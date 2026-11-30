'use strict';
// A heads-up card (UI/ClassToast.lua, which also carries the dungeon heads-up
// of UI/DungeonToast.lua) holds while Install (UI/Welcome.lua) is up or due,
// and shows once Install closes (WELCOME_CLOSED), as What's new does (#4738).
// Against the real Core + Theme + UI manifests and the fake Engine
// (tests/lua/stub_ui.lua).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const PRE = `
uistub.install()
stub.login()
local CT = Polestar.UI.ClassToast
local Wel = Polestar.UI.Welcome
GetSpellTexture = function(id) return "Interface\\\\Icons\\\\spell-" .. id end
Polestar.Compat.GetMapName = function(id) return ({ [1411] = "Durotar" })[id] end
IsPlayerSpell = function() return false end
GetItemCount = function() return 0 end
Polestar.Compat.IsQuestCompleted = function() return false end
Polestar.Compat.IsOnQuest = function() return false end
local function G(t, f) f.t = t; return f end
local function q(t, id, title, npc) return G(t, { verb = t == "accept" and "Accept" or "Turn in", subject = title, subjectKind = "quest", quest = id, npcName = npc, status = "pending" }) end
local function add(g) uistub.guides[g.id] = g; table.insert(uistub.order, g.id) end
add({ id = "test/class/warlock", pack = "guides", title = "Warlock demons", category = "Class", classes = { "WARLOCK" }, minLevel = 1, maxLevel = 30,
	zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = {
	{ title = "Ophek", goals = { q("accept", 1506, "Gan'rul's Summons", "Ophek") } },
} })
add({ id = "test/durotar", pack = "guides", title = "Durotar", faction = "Horde", category = "Leveling", minLevel = 1, maxLevel = 12,
	zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = { { title = "Valley of Trials",
	goals = { G("kill", { verb = "Kill", subject = "Mottled Boar", subjectKind = "npc", npc = 3098, progress = { cur = 0, max = 8 }, status = "active" }) } } } })
uistub.player.class, uistub.player.race, uistub.player.faction, uistub.player.level = "WARLOCK", "Orc", "Horde", 10
uistub.setGuide("test/durotar", 1)
stub.advance(1)
`;

function run(script) {
	return runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: PRE + script,
	}).emitted;
}

test('a heads-up due while Install is up waits, then shows once Install closes (#4738)', () => {
	const [during, after] = run(`
		Wel.Show()
		stub.advance(1)
		CT.Show(1506)
		stub.advance(1)
		emit({ install = Wel.frame:IsShown(), card = CT.frame:IsShown(), held = CT.current ~= nil })
		Wel.frame:Hide()
		stub.advance(1)
		emit({ install = Wel.frame:IsShown(), card = CT.frame:IsShown() })`);
	assert.equal(during.install, true, 'Install is up');
	assert.equal(during.held, true, 'the card is kept for later');
	assert.equal(during.card, false, 'no card over Install');
	assert.equal(after.install, false);
	assert.equal(after.card, true, 'the card shows once Install closes');
});

test('a heads-up with a time limit does not run out unseen while Install holds it', () => {
	const [after, later, gone] = run(`
		Wel.Show()
		stub.advance(1)
		CT.ShowCard({ title = "Test", head = "Test", hideAfter = 5 })
		stub.advance(30)
		Wel.frame:Hide()
		stub.advance(1)
		emit({ card = CT.frame:IsShown(), held = CT.current ~= nil })
		stub.advance(3)
		emit({ card = CT.frame:IsShown() })
		stub.advance(5)
		emit({ card = CT.frame:IsShown(), held = CT.current ~= nil })`);
	assert.equal(after.held, true, 'still waiting after its time on screen would have run out');
	assert.equal(after.card, true, 'and shows once Install closes');
	assert.equal(later.card, true, 'with its whole time on screen');
	assert.equal(gone.card, false, 'then it hides as before');
	assert.equal(gone.held, false);
});

test('with Install closed a heads-up shows at once, as before', () => {
	const [shown] = run(`
		CT.Show(1506)
		stub.advance(1)
		emit({ install = Wel.IsShown(), card = CT.frame:IsShown() })`);
	assert.equal(shown.install, false);
	assert.equal(shown.card, true);
});
