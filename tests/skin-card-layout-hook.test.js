'use strict';
// The heads-up card (UI/ClassToast.lua) lays its pieces out each time it is
// placed on the guide window's edge. A layout or a skin hears of it (the hook
// cardLayout), handed the card with its pieces on it by name, and the height
// the hook leaves the card is the one the placing uses.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const PRE = `
uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
local CT = Polestar.UI.ClassToast
local T = Polestar.Theme
local F = PolestarGuideFrame
GetSpellTexture = function(id) return "Interface\\\\Icons\\\\spell-" .. id end
Polestar.Compat.GetMapName = function(id) return ({ [1411] = "Durotar", [1454] = "Orgrimmar" })[id] end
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
	{ title = "Creature of the Void", goals = { q("turnin", 1506, "Gan'rul's Summons", "Gan'rul Bloodeye") } },
} })
add({ id = "test/durotar", pack = "guides", title = "Durotar", faction = "Horde", category = "Leveling", minLevel = 1, maxLevel = 12,
	zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = {
	{ title = "Valley of Trials", goals = { G("kill", { verb = "Kill", subject = "Mottled Boar", subjectKind = "npc", npc = 3098, progress = { cur = 0, max = 8 }, status = "active" }) } },
} })
uistub.player.class, uistub.player.race, uistub.player.faction, uistub.player.level = "WARLOCK", "Orc", "Horde", 10
uistub.setGuide("test/durotar", 1)
stub.advance(1)
`;

test('a layout hears each time the heads-up card laid itself out, and the height it leaves is the one placed', () => {
	const [out] = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'UI/UI.xml'] }],
		script: `${PRE}
local calls, seen = 0, {}
assert(T.RegisterLayout("probe", { api = 2, name = "Probe", addon = "Polestar_Test", hooks = {
	cardLayout = function(frame, kind, width)
		calls = calls + 1
		seen.frame, seen.kind, seen.width, seen.own = frame, kind, width, frame:GetHeight()
		seen.pieces = frame.Title ~= nil and frame.Head ~= nil and frame.Giver ~= nil and frame.Route ~= nil
			and frame.Close ~= nil and frame.Later ~= nil and frame.Act ~= nil and frame.More ~= nil
		-- (a layout of its own takes 40 more)
		frame:SetHeight(seen.own + 40)
	end,
} }))
assert(T.SetLayout("probe"))
-- (next has no class quest card any more: a heads-up that carries its own action, as the dungeon and update ones do)
CT.ShowCard({ head = "Heads-up", title = "Gan'rul's Summons", giver = "Ophek", route = "Durotar", act = { label = "Open", run = function() end } })
stub.advance(1)
local out = {
	capability = T.HasCapability("surfaces.cardLayout"),
	shown = CT.frame:IsShown(), called = calls > 0,
	handed = seen.frame == CT.frame, kind = seen.kind, pieces = seen.pieces,
	width = type(seen.width) == "number" and seen.width > 0,
	kept = CT.frame:GetHeight() - seen.own,
}
local before = calls
CT.Place(false)
out.again = calls - before
out.keptAgain = CT.frame:GetHeight() - seen.own
emit(out)`,
	}).emitted;
	assert.equal(out.capability, true, 'the capability says so');
	assert.equal(out.shown, true, 'the card shows');
	assert.equal(out.called, true, 'cardLayout ran');
	assert.equal(out.handed, true, 'handed the card');
	assert.equal(out.kind, 'headsup');
	assert.equal(out.pieces, true, "the card's pieces by name");
	assert.equal(out.width, true, 'and the width it was laid out at');
	assert.equal(out.kept, 40, "the height the hook left is the card's");
	assert.ok(out.again >= 1, 'placed again: laid out again, and the hook with it');
	assert.equal(out.keptAgain, 40);
});
