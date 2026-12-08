'use strict';
// Party sync between copies of a guide that differ (Quests/Party.lua): a step key of a guide the Engine planned for
// the character is its registered step's, so another character's request finds it; a member who can't follow says
// why ("2X|"); a key your copy lacks is found by the "2K|" quest hint; a place the client refused goes out again; with
// the gamepad interface the request is Polestar's own dialog, and leaving the party with it open closes it. The Rust
// party-sync tests hold the same cases on a guide compiled from DSL; these run with Node and Lua 5.1 alone.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const GAMEPAD = 'Enum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }\nC_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }';

// Logged in on a five-step guide, Ana in the party and heard running Polestar 0.3.6.
const run = (script, { gamepad = false } = {}) => runAddon({
	stubs: gamepad ? ['stub_world.lua', 'stub_party.lua', 'stub_gamepad.lua'] : ['stub_world.lua', 'stub_party.lua'],
	before: gamepad ? GAMEPAD : '',
	addons: ['Polestar'],
	script: `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/north", pack = "test", title = "Northshire", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Deputy", goals = { { t = "accept", quest = 783, title = "A Threat Within" } } },
	{ title = "Marshal", goals = { { t = "turnin", quest = 783, title = "A Threat Within" }, { t = "accept", quest = 7, title = "Kobold Camp Cleanup" } } },
	{ title = "Llane", goals = { { t = "goto", map = 1429, x = 50.2, y = 42.3, text = "Llane" } } },
	{ title = "Kobolds", goals = { { t = "complete", quest = 7, title = "Kobold Camp Cleanup" } } },
	{ title = "Goldshire", goals = { { t = "goto", map = 1429, x = 42.1, y = 65.9, text = "Goldshire" } } },
} })
stub.world.addMap(1429, { name = "Elwynn Forest", c = 1415, left = 1535.4166, right = -1941.6666, top = 1300.0, bottom = -1060.4166 })
stub.world.moveTo(1429, 48.5, 42.5)
stub.login()
stub.advance(0.5)
local w, p, P, E, W = stub.world, stub.party, Polestar.Party, Polestar.Engine, Polestar.Widgets
local G = "test/north"
E.SetGuide(G)
stub.advance(0.5)
p.join("Ana")
stub.advance(1)
p.receive("Ana-TestRealm", "1Y|0.3.6")
stub.advance(1)
local function sent(pattern)
	local out = {}
	for _, s in ipairs(p.sent) do if s.text:match(pattern or "^2[AXG]|") then out[#out + 1] = s.text end end
	return out
end
${script}`,
}).emitted;

test('a step the plan for your character trimmed keeps its registered key, and a step it left out is found at the next', () => {
	const [out] = run(`
local base = Polestar.Guides.Get(G)
local function copy(step, drop)
	local c = {}
	for k, v in pairs(step) do c[k] = v end
	c.goals = {}
	for _, goal in ipairs(step.goals) do if goal.quest ~= drop then c.goals[#c.goals + 1] = goal end end
	return c
end
-- The Engine's plan (Own.rebuilt): step 2 without its accept of quest 7, a feeder step after it, Llane left out.
local g2 = {}
for k, v in pairs(base) do if k ~= "steps" and k ~= "stepsSrc" then g2[k] = v end end
local s = base.steps
g2.steps = { s[1], copy(s[2], 7), { title = "Feeder", goals = { { t = "accept", quest = 9999, title = "Feeder" } } }, s[4], s[5] }
g2.fromBase, g2.base = { [1] = 1, [2] = 2, [4] = 4, [5] = 5 }, base
Polestar.Guides.Replace(G, g2)
local k = function(i) return P.StepKey(base, i) end
emit({ trimmed = P.StepKey(g2, 2) == k(2), kept = P.StepKey(g2, 4) == k(4), leftOut = P.StepAt(g2, k(3)),
	feeder = P.StepKey(g2, 3):match("%.f1$") ~= nil, offer = P.SyncOffer({ key = k(2), guide = G }) ~= nil })`);
	assert.deepEqual(out, { trimmed: true, kept: true, leftOut: 4, feeder: true, offer: true });
});

test('a request you cannot follow says why before its no, with both Polestar versions', () => {
	const out = run(`
Polestar.version = "0.4.4"
p.sent, stub.messages = {}, {}
p.receive("Ana-TestRealm", "2G|1a2b3c|test/nowhere")
emit({ sent = sent(), said = stub.messages[#stub.messages] or false })
stub.advance(31)
p.sent, stub.messages = {}, {}
p.receive("Ana-TestRealm", "2G|1a2b3c|" .. G)
emit({ sent = sent(), said = stub.messages[#stub.messages] or false })`);
	assert.deepEqual(out[0].sent, ['2X|g', '2A|x']);
	assert.match(out[0].said, /Ana asked you to sync to their guide \(test\/nowhere\), but you don't have it, or its guide pack is off\. They run Polestar 0\.3\.6; you run 0\.4\.4\./);
	assert.deepEqual(out[1].sent, ['2X|s', '2A|x']);
	assert.match(out[1].said, /your copy of it lacks their step/);
});

test('a member on another version of the guide is placed and synced by the quests of her step', () => {
	const out = run(`
w.accept(783, {}, "A Threat Within")
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(1)
p.receive("Ana-TestRealm", "1P|7|0.4.3|test|2|" .. G)
p.receive("Ana-TestRealm", "2K|0|w7")
p.receive("Ana-TestRealm", "2P|deadbeef|" .. G)
emit(P.StepLine() or false)
p.receive("Ana-TestRealm", "2K|0|w7")
p.receive("Ana-TestRealm", "2G|deadbeef|" .. G)
local last = stub.popups[#stub.popups]
emit(last and last.args[1] or false)
StaticPopupDialogs.POLESTAR_PARTY_SYNC.OnAccept(nil, last.args[3])
stub.advance(0.5)
emit(E.GetLiveStep())`);
	assert.match(out[0], /Ana: 2 steps ahead/);
	assert.match(out[1], /Their step: Kobolds/);
	assert.match(out[1], /Your copy of the guide differs from theirs: this is your step with the same quests\./);
	assert.equal(out[2], 4);
});

test('a place the client refused goes out again 10 seconds later, once', () => {
	const out = run(`
stub.advance(8)
local function places()
	local out = {}
	for _, s in ipairs(p.sent) do if s.text:match("^1P|") then out[#out + 1] = s.text:match("^1P|(%d+)") end end
	return out
end
p.result = Enum.SendAddonMessageResult.AddonMessageThrottle
p.sent = {}
w.accept(783, {}, "A Threat Within")
stub.advance(3)
emit(places())
p.result = 0
p.sent = {}
stub.advance(11)
emit(places())
p.sent = {}
stub.advance(30)
emit(places())`);
	assert.deepEqual(out[0], ['2']);
	assert.deepEqual(out[1], ['2']);
	assert.deepEqual(out[2], {});
});

test('with the gamepad interface a request is Polestar\'s dialog: it waits to be taken, B declines, Accept syncs', () => {
	const out = run(`
local key = P.StepKey(Polestar.Guides.Get(G), 2)
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. key .. "|" .. G)
local f = _G.PolestarModal
emit({ shown = W.ModalShown(), popups = #stub.popups, waiting = Polestar.Gamepad.Focused(f.Box) == nil, sent = #sent() })
emit({ Polestar.Gamepad.TakeWaiting(), Polestar.Gamepad.Focused(f.Box) ~= nil })
stub.press("PAD2")
stub.advance(0.5)
emit({ shown = W.ModalShown(), live = E.GetLiveStep(), sent = sent() })
stub.advance(31)
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. key .. "|" .. G)
f.Box.Action:Click()
stub.advance(0.5)
emit({ live = E.GetLiveStep(), sent = sent() })`, { gamepad: true });
	assert.deepEqual(out[0], { shown: true, popups: 0, waiting: true, sent: 0 });
	assert.deepEqual(out[1], [true, true]);
	assert.deepEqual(out[2], { shown: false, live: 1, sent: ['2A|n'] });
	assert.deepEqual(out[3], { live: 2, sent: ['2A|y'] });
});

for (const gamepad of [false, true]) {
	test(`leaving the party with a request open closes it without an error${gamepad ? ' (gamepad)' : ''}`, () => {
		const [out] = run(`
p.receive("Ana-TestRealm", "2G|" .. P.StepKey(Polestar.Guides.Get(G), 2) .. "|" .. G)
local open = W.ModalShown() or #stub.popups > 0
local ok, err = pcall(p.disband)
stub.advance(1)
emit({ open = open, ok = ok, err = tostring(err), modal = W.ModalShown() })`, { gamepad });
		assert.deepEqual(out, { open: true, ok: true, err: 'nil', modal: false });
	});
}

test('the party panel names a member\'s Polestar release when it is not yours', () => {
	const out = run(`
local PP = Polestar.UI.PartyPanel
Polestar.version = "0.4.4"
p.receive("Ana-TestRealm", "1P|1|0.4.3|test|1|" .. G)
local _, _, step = PP.RowText(P.Roster()[1])
emit(step)
p.receive("Ana-TestRealm", "1Y|0.4.4")
_, _, step = PP.RowText(P.Roster()[1])
emit(step)`);
	assert.match(out[0], /Polestar 0\.4\.3/);
	assert.doesNotMatch(out[1], /Polestar/, 'the same release: nothing said');
});
