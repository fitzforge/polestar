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

// Following a member's guide (Party.Follow).
test('following Ana shows her step as she moves, even steps you have done, and leaves your own live step alone', () => {
	const out = run(`
w.accept(783, {}, "A Threat Within")
stub.advance(0.5)
w.turnIn(783)
stub.advance(0.5)
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(0.5)
w.finish(7)
stub.advance(0.5)
w.turnIn(7)
stub.advance(1)
local live = E.GetLiveStep()
local g = E.GetGuide()
local function at(i)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|" .. G)
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|" .. G)
	stub.advance(0.5)
end
at(2)
P.Follow("an")
emit({ live = live, shown = E.GetStepIndex(), liveNow = E.GetLiveStep(), who = P.Following() and P.Following().name or false })
at(4)
emit(E.GetStepIndex())
P.Unfollow()
at(1)
emit({ shown = E.GetStepIndex(), following = P.Following() or false, said = stub.messages[#stub.messages] or false })`);
	assert.equal(out[0].live, 5);
	assert.equal(out[0].shown, 2);
	assert.equal(out[0].liveNow, 5);
	assert.equal(out[0].who, 'Ana');
	assert.equal(out[1], 4);
	assert.equal(out[2].shown, 5, 'stopped: back on your own live step');
	assert.equal(out[2].following, false);
});

test('following Ana into her next guide and on to another one moves your guide with her, and stopping closes the tabs it opened', () => {
	const out = run(`
Polestar.RegisterGuide({ id = "test/gold", pack = "test", title = "Goldshire", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Inn", goals = { { t = "goto", map = 1429, x = 43.0, y = 65.0, text = "Inn" } } },
	{ title = "Smith", goals = { { t = "goto", map = 1429, x = 41.0, y = 66.0, text = "Smith" } } },
} })
Polestar.RegisterGuide({ id = "test/west", pack = "test", title = "Westfall", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Sentinel", goals = { { t = "goto", map = 1429, x = 30.0, y = 80.0, text = "Sentinel" } } },
	{ title = "Farm", goals = { { t = "goto", map = 1429, x = 31.0, y = 82.0, text = "Farm" } } },
} })
local function at(id, i)
	local g = Polestar.Guides.Get(id)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|" .. id)
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|" .. id)
	stub.advance(0.5)
end
local function where() return { guide = E.GetGuide() and E.GetGuide().id or false, shown = E.GetStepIndex(), tabs = #E.GetTabs() } end
at(G, 3)
P.Follow("ana")
emit(where())
at("test/gold", 2)
emit(where())
at("test/west", 1)
emit(where())
P.Unfollow()
stub.advance(0.5)
emit(where())`);
	assert.deepEqual(out[0], { guide: 'test/north', shown: 3, tabs: 1 });
	assert.deepEqual(out[1], { guide: 'test/gold', shown: 2, tabs: 2 }, 'her next guide');
	assert.deepEqual(out[2], { guide: 'test/west', shown: 1, tabs: 2 }, 'another guide: the tab following opened before goes');
	assert.equal(out[3].guide, 'test/north');
	assert.equal(out[3].tabs, 1, 'stopped: only your own tab left');
});

test('Ana on a step that is not one for you: it shows as a preview of hers, not "Guide complete"', () => {
	const out = run(`
Polestar.RegisterGuide({ id = "test/when", pack = "test", title = "Westbrook", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Post", goals = { { t = "goto", map = 1429, x = 30.0, y = 80.0, text = "Post" } } },
	{ title = "Later", when = { { k = "level", op = ">=", n = 99 } }, goals = { { t = "goto", map = 1429, x = 31.0, y = 82.0, text = "Later" } } },
	{ title = "Farm", goals = { { t = "goto", map = 1429, x = 32.0, y = 84.0, text = "Farm" } } },
	{ title = "Only", when = { { k = "level", op = ">=", n = 99 } }, goals = { { t = "goto", map = 1429, x = 33.0, y = 85.0, text = "Only" } } },
} })
local g = Polestar.Guides.Get("test/when")
local function at(i)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|test/when")
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|test/when")
	stub.advance(0.5)
end
at(1)
P.Follow("ana")
emit(E.GetStepIndex())
at(2)
emit({ shown = E.GetStepIndex(), view = E.GetStepView(E.GetStepIndex() or -1) ~= nil, note = P.Following().note })
at(4)
emit(E.GetStepIndex())
at(3)
emit(P.Following().note or false)
-- Free mode's guide: not followed, said
p.receive("Ana-TestRealm", "1P|2|0.4.5|test|1|lookup/free/log")
p.receive("Ana-TestRealm", "2P|abc|lookup/free/log")
stub.advance(0.5)
emit({ note = P.Following().note, shown = E.GetStepIndex() })`);
	assert.equal(out[0], 1);
	assert.deepEqual(out[1], { shown: 2, view: true, note: { kind: 'preview', title: 'Later' } }, 'her step, as a preview');
	assert.equal(out[2], 4, 'the last one too');
	assert.equal(out[3], false, 'back on a step of yours: nothing to say');
	assert.deepEqual(out[4], { note: { kind: 'free' }, shown: 3 });
});

test('an item to use for a quest you finished long ago reads as hers while following: open till her quest is', () => {
	const out = run(`
Polestar.RegisterGuide({ id = "test/use", pack = "test", title = "Brazier", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Start", goals = { { t = "goto", map = 1429, x = 30.0, y = 80.0, text = "Start" } } },
	{ title = "Brazier", goals = { { t = "use", item = 2589, itemName = "Linen Cloth", quest = 7, title = "Kobold Camp Cleanup" } } },
} })
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(0.5)
w.finish(7)
stub.advance(0.5)
w.turnIn(7)
stub.advance(1)
local g = Polestar.Guides.Get("test/use")
p.receive("Ana-TestRealm", "1S|7:3/10")
p.receive("Ana-TestRealm", "1P|2|0.4.5|test|1|test/use")
p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, 2) .. "|test/use")
stub.advance(0.5)
if W.ModalShown() then _G.PolestarModal.Box.Cancel:Click() end
P.Follow("ana")
stub.advance(0.5)
local function goal1()
	local v = E.GetStepView(E.GetStepIndex())
	return v and v.goals[1] and v.goals[1].status or false
end
emit({ guide = E.GetGuide().id, shown = E.GetStepIndex(), status = goal1() })
p.receive("Ana-TestRealm", "1|7:10/10")
stub.advance(1)
emit(goal1())`);
	assert.equal(out[0].guide, 'test/use');
	assert.equal(out[0].shown, 2);
	assert.notEqual(out[0].status, 'done', 'not done for her: your old hand-in does not count');
	assert.equal(out[1], 'done');
});

test('following a mage whose step is in a capital: the card says to ask for a portal, not once you are there', () => {
	const out = run(`
stub.world.addMap(1454, { name = "Orgrimmar", c = 1414, left = 0, right = -1, top = 1, bottom = 0 })
Polestar.RegisterGuide({ id = "test/org", pack = "test", title = "Orgrimmar", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Road", goals = { { t = "goto", map = 1429, x = 30.0, y = 80.0, text = "Road" } } },
	{ title = "Trainer", goals = { { t = "goto", map = 1454, x = 40.0, y = 40.0, text = "Trainer" } } },
} })
local g = Polestar.Guides.Get("test/org")
local function at(i)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|test/org")
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|test/org")
	stub.advance(0.5)
end
p.receive("Ana-TestRealm", "2U|45|10|8|2|0.4.5")
at(1)
if W.ModalShown() then _G.PolestarModal.Box.Cancel:Click() end
P.Follow("ana")
emit(P.Following().help or false)
at(2)
emit(P.Following().help or false)
stub.world.moveTo(1454, 40, 40)
P.FollowHelp()
emit(P.Following().help or false)
-- a warlock (no zone of theirs known here): nothing said
stub.world.moveTo(1429, 48.5, 42.5)
p.receive("Ana-TestRealm", "2U|45|10|9|2|0.4.5")
stub.advance(0.5)
emit(P.Following().help or false)`);
	assert.equal(out[0], false, 'her step is no capital');
	assert.deepEqual(out[1], { kind: 'portal', city: 'Orgrimmar' });
	assert.equal(out[2], false, 'there already');
	assert.equal(out[3], false);
});

test('Ana on a Lookup guide you never opened (an item\'s sources): it is built for you, followed, and closed when you stop', () => {
	const out = run(`
local ID = "lookup/item/12662"
local built = 0
Polestar.Codex = Polestar.Codex or {}
Polestar.Codex.Load = function() return true end
Polestar.Lookup.BuildGuide = function(kind, id)
	built = built + 1
	return { id = "lookup/" .. kind .. "/" .. id, pack = "lookup", title = "Demonic Rune", steps = {
		{ title = "Hellcallers", goals = { { t = "goto", map = 1429, x = 30.0, y = 80.0, text = "Hellcallers" } } },
		{ title = "Satyrs", goals = { { t = "goto", map = 1429, x = 31.0, y = 82.0, text = "Satyrs" } } },
	} }
end
-- her copy, to read the key she sends (the same build as yours)
local key = P.StepKey(Polestar.Lookup.BuildGuide("item", 12662), 2)
built = 0
p.receive("Ana-TestRealm", "1P|2|0.4.5|test|1|" .. ID)
p.receive("Ana-TestRealm", "2P|" .. key .. "|" .. ID)
stub.advance(0.5)
if W.ModalShown() then _G.PolestarModal.Box.Cancel:Click() end
P.Follow("ana")
stub.advance(0.5)
emit({ guide = E.GetGuide() and E.GetGuide().id or false, shown = E.GetStepIndex(), built = built, note = P.Following().note or false })
P.Unfollow()
stub.advance(0.5)
local open = false
for _, t in ipairs(E.GetTabs()) do if t.guideId == ID then open = true end end
emit({ guide = E.GetGuide().id, lookupTab = open })`);
	assert.deepEqual(out[0], { guide: 'lookup/item/12662', shown: 2, built: 1, note: false });
	assert.deepEqual(out[1], { guide: 'test/north', lookupTab: false });
});

test('with no guide on, Ana\'s step brings Polestar\'s own offer to join her guide, once; accepting follows her', () => {
	const out = run(`
E.SetGuide(nil)
stub.advance(0.5)
local g = Polestar.Guides.Get(G)
local function at(i)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|" .. G)
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|" .. G)
	stub.advance(0.5)
end
local before = #stub.popups
at(3)
local f = _G.PolestarModal
emit({ asked = W.ModalShown() and 1 or 0, popups = #stub.popups - before, text = f and f.Box.Text:GetText() or false })
at(4)
emit(W.ModalShown() and 1 or 0)
f.Box.Action:Click()
stub.advance(0.5)
emit({ guide = E.GetGuide() and E.GetGuide().id or false, shown = E.GetStepIndex(), who = P.Following() and P.Following().name or false })`);
	assert.equal(out[0].asked, 1);
	assert.equal(out[0].popups, 0, 'not the game\'s popup');
	assert.match(out[0].text, /Ana runs Polestar and is on Northshire · Llane\./);
	assert.equal(out[1], 1);
	assert.equal(out[2].guide, 'test/north');
	assert.equal(out[2].shown, 4);
	assert.equal(out[2].who, 'Ana');
});

test('Ana\'s step arriving while another dialog is up is asked once that dialog is gone, not at her next step', () => {
	const out = run(`
local g = Polestar.Guides.Get(G)
W.Modal({ title = "Other", text = "Something else", action = "OK", cancel = "Close" })
p.receive("Ana-TestRealm", "1P|3|0.4.5|test|1|" .. G)
p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, 3) .. "|" .. G)
stub.advance(0.5)
emit(_G.PolestarModal.Box.Text:GetText())
_G.PolestarModal.Box.Cancel:Click()
stub.advance(4)
emit({ asked = W.ModalShown(), text = W.ModalShown() and _G.PolestarModal.Box.Text:GetText() or false })`);
	assert.equal(out[0], 'Something else');
	assert.equal(out[1].asked, true, 'asked without a new step from Ana');
	assert.match(out[1].text, /Ana runs Polestar/);
});

test('with a guide of your own on, the offer comes too; declined, nothing follows and it is not asked again', () => {
	const out = run(`
local g = Polestar.Guides.Get(G)
local function at(i)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|" .. G)
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|" .. G)
	stub.advance(0.5)
end
at(3)
emit({ asked = W.ModalShown(), following = P.Following() or false, shown = E.GetStepIndex() })
_G.PolestarModal.Box.Cancel:Click()
stub.advance(0.5)
at(4)
emit({ asked = W.ModalShown(), following = P.Following() or false })`);
	assert.equal(out[0].asked, true);
	assert.equal(out[0].following, false, 'nothing follows unasked');
	assert.equal(out[1].asked, false);
	assert.equal(out[1].following, false);
});

// Following ends (stop, a /reload) with your own guide back as you left it.
test('stopping, or a reload, puts your own guide back: the tab, and the step you were looking at', () => {
	const out = run(`
w.accept(783, {}, "A Threat Within")
stub.advance(0.5)
w.turnIn(783)
stub.advance(1)
local g = E.GetGuide()
local live = E.GetLiveStep()
-- you look back at step 1, then follow Ana on step 4
E.Goto(1)
stub.advance(0.5)
local function at(i)
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.4.5|test|1|" .. G)
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, i) .. "|" .. G)
	stub.advance(0.5)
end
at(4)
if W.ModalShown() then _G.PolestarModal.Box.Cancel:Click() end
P.Follow("ana")
stub.advance(0.5)
emit({ shown = E.GetStepIndex() })
P.Unfollow()
stub.advance(0.5)
emit({ shown = E.GetStepIndex(), saved = Polestar.CharState().followFrom or false })
-- a reload while following: following is gone, the view left on her step and the saved state come back
E.Goto(E.GetLiveStep())
stub.advance(0.5)
P.Follow("ana")
stub.advance(0.5)
local saved = {}
for k, v in pairs(Polestar.CharState().followFrom) do saved[k] = v end
P.Unfollow()
stub.advance(0.5)
E.Goto(4)
stub.advance(0.5)
Polestar.CharState().followFrom = saved
local who = P.RestoreOwn()
stub.advance(0.5)
emit({ shown = E.GetStepIndex(), live = live, who = who or false })`);
	assert.equal(out[0].shown, 4);
	assert.equal(out[1].shown, 1, 'back on the step you were looking at');
	assert.equal(out[1].saved, false);
	assert.equal(out[2].shown, out[2].live, 'back on your live step');
	assert.equal(out[2].who, 'Ana');
});

// While following, the guide is theirs: their step stays on screen when you finish it, its goals read their
// counts, and your own moves (steps, ticks, skips, tabs) do nothing until you stop.
test('following holds Ana\'s step when you finish it, shows her counts, and locks your moves until you stop', () => {
	const out = run(`
w.accept(783, {}, "A Threat Within")
stub.advance(0.5)
w.turnIn(783)
stub.advance(0.5)
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(1)
local g = E.GetGuide()
p.receive("Ana-TestRealm", "1S|783:-;7:3/10")
p.receive("Ana-TestRealm", "1P|4|0.4.5|test|1|" .. G)
p.receive("Ana-TestRealm", "2P|" .. P.StepKey(g, 4) .. "|" .. G)
stub.advance(0.5)
P.Follow("ana")
stub.advance(0.5)
local function goal1()
	local v = E.GetStepView(E.GetStepIndex())
	local gv = v and v.goals[1]
	return { status = gv and gv.status, cur = gv and gv.progress and gv.progress.cur or false }
end
emit({ shown = E.GetStepIndex(), live = E.GetLiveStep(), goal = goal1() })
-- you finish the kobolds: your live step moves on, the screen stays on hers
w.finish(7)
stub.advance(1)
local done, total = E.GetProgress()
emit({ shown = E.GetStepIndex(), live = E.GetLiveStep(), goal = goal1(), progress = done .. "/" .. total })
-- your moves do nothing
local n = #stub.messages
E.Next()
E.Prev()
E.Goto(1)
E.ToggleGoal(4, 1)
E.Skip()
emit({ shown = E.GetStepIndex(), said = stub.messages[n + 1] or false, saidOnce = #stub.messages - n })
-- her count goes up
p.receive("Ana-TestRealm", "1|7:10/10")
stub.advance(1)
emit(goal1())
P.Unfollow()
stub.advance(0.5)
local d2, t2 = E.GetProgress()
E.Next()
emit({ shown = E.GetStepIndex(), goal = goal1(), progress = d2 .. "/" .. t2 })`);
	assert.deepEqual(out[0], { shown: 4, live: 3, goal: { status: out[0].goal.status, cur: 3 } });
	assert.notEqual(out[0].goal.status, 'done');
	assert.equal(out[1].shown, 4);
	assert.equal(out[1].live, 5);
	assert.notEqual(out[1].goal.status, 'done');
	assert.equal(out[1].goal.cur, 3);
	// the bar is hers: the steps before her step 4 of 5, not your 4 done
	assert.equal(out[1].progress, '3/5');
	assert.equal(out[2].shown, 4);
	assert.match(out[2].said, /following Ana: the guide moves with them/);
	assert.equal(out[2].saidOnce, 1);
	assert.equal(out[3].status, 'done');
	assert.equal(out[4].shown, 5);
	assert.equal(out[4].progress, '4/5');
});
