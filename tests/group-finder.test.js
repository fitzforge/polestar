'use strict';
// The group finder (Polestar/Quests/GroupFinder.lua, Polestar/GroupFinder/; docs/ARCHITECTURE.md,
// "Group Finder") on the whole addon in Elwynn Forest: you on Kobold Camp Cleanup (0/10), Ana and Bo who run
// Polestar on it too, their messages arriving on the finder's hidden channel (tests/lua/stub_groupfinder.lua).
// What leaves the client (addon messages, chat lines, invitations) is read from the stubs, never the settings.

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const SETUP = `
w, p, g = stub.world, stub.party, stub.groupfinder
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48.5, 42.5)
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(1)
GF = Polestar.GroupFinder
origStepQuests = GF.Private.PolestarStepQuests
GF.Private.PolestarStepQuests = function() return { 7 } end
-- A search (S) from a player who runs it: their quest 7 at 3/10, the same language and faction as you.
function heard(name, flags, size, quests)
	g.search(name .. "-TestRealm", "S|" .. (name == "Ana" and "a1b2c3" or "d4e5f6") .. "|1429|490|430|5|MAGE|" .. (size or 0) .. "|" .. (flags or "A") .. "|e|" .. (quests or "7:k@3/10"))
	stub.advance(3)
end
function sent(chatType, kind)
	local n = 0
	for _, m in ipairs(p.sent) do
		if m.prefix == "PSGF" and m.chatType == chatType and (not kind or m.text:sub(1, 1) == kind) then n = n + 1 end
	end
	return n
end
function said(chatType)
	local out = {}
	for _, c in ipairs(p.chat) do if c.chatType == chatType then out[#out + 1] = c.text end end
	return out
end
`;

function run(script, opts = {}) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_party.lua', 'stub_groupfinder.lua'],
		addons: ['Polestar'],
		login: true,
		saved: opts.saved,
		script: `${SETUP}\n${script}`,
	}).emitted;
}

test('on by default: loaded at login, joins hidden channel, sends nothing on its own, shows guide menu row; turned off, hides row and leaves channel', () => {
	const [loaded, joined, sentAny, row, offJoined, offRows, explicitOffLoaded] = run(`
stub.advance(8)
emit(GF.loaded == true)
emit(g.channels.PSGroupFinder ~= nil)
emit(#p.sent)
emit(GF.MenuItems()[1].text)
Polestar.Set("groupFinder.enabled", false)
stub.advance(1)
emit(g.channels.PSGroupFinder ~= nil)
emit(#GF.MenuItems())
emit(Polestar.Get("groupFinder.enabled"))
`);
	assert.equal(loaded, true);
	assert.equal(joined, true);
	assert.equal(sentAny, 0);
	assert.equal(row, 'Group Finder');
	assert.equal(offJoined, false);
	assert.equal(offRows, 0);
	assert.equal(explicitOffLoaded, false);
});

test('off at login when saved false: nothing joined or sent, menu and row buttons hidden', () => {
	const [loaded, joined, sentAny, rows, rowWanted] = run(`
stub.advance(8)
emit(GF.loaded == true)
emit(g.channels.PSGroupFinder ~= nil)
emit(#p.sent)
emit(#GF.MenuItems())
emit(GF.RowWanted({ t = "kill", quest = 7 }))
`, { saved: { Polestar: 'PolestarDB = { schema = 1, migrations = { groupFinderOn = true }, settings = { groupFinder = { enabled = false } } }' } });
	assert.equal(loaded, true);
	assert.equal(joined, false);
	assert.equal(sentAny, 0);
	assert.equal(rows, 0);
	assert.equal(rowWanted, false);
});

test('the message box switch is the messages\' too: off, no whisper on Invite and no Announce button', () => {
	const [whispers, announce] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
heard("Ana")
Polestar.Set("groupFinder.partyBox", false)
GF.Private.Widgets.Invite(GF.Private.Matcher.Get("Ana-TestRealm"))
emit(#said("WHISPER"))
GF.Show()
GF.Private.UI.Refresh()
emit(GF.Private.UI.AnnounceButton():IsShown())
`);
	assert.equal(whispers, 0);
	assert.equal(announce, false);
});

test('turned on: joins its hidden channel, and still sends nothing on its own', () => {
	const [loaded, joined, sentAny] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
emit(GF.loaded == true)
emit(g.channels.PSGroupFinder ~= nil)
emit(#p.sent)
`);
	assert.equal(loaded, true);
	assert.equal(joined, true);
	assert.equal(sentAny, 0);
});

test('on at login: loaded with Polestar, as the player left it', () => {
	const [loaded] = run('emit(GF.loaded == true)', { saved: { Polestar: 'PolestarDB = { schema = 1, settings = { groupFinder = { enabled = true } } }' } });
	assert.equal(loaded, true);
});

test('a player searching for your quest is listed; answered only with "Let others find me" on', () => {
	const [found, answeredOn, answeredOff] = run(`
stub.advance(8)
heard("Ana")
emit(GF.Found())
emit(sent("WHISPER", "R"))
Polestar.Set("groupFinder.autoReply", false)
heard("Bo")
emit(sent("WHISPER", "R"))
`);
	assert.deepEqual(found, ['Ana-TestRealm']);
	assert.equal(answeredOn, 1);
	assert.equal(answeredOff, 1);
});

test('Find a group sends your quests on the hidden channel, only on the click', () => {
	const [before, after, text] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
emit(sent("CHANNEL", "S"))
GF.Search()
emit(sent("CHANNEL", "S"))
local last
for _, m in ipairs(p.sent) do if m.text:sub(1, 1) == "S" then last = m.text end end
emit(last:match("|([^|]*)$"))
`);
	assert.equal(before, 0);
	assert.equal(after, 1);
	assert.equal(text, '7:k@0/10');
});

test('Invite: the invitation and its whisper; the group forms, the box offers hello, and Say hello says it', () => {
	const [invited, whisper, mode, hello] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GF.Search()
heard("Ana")
local W = GF.Private.Widgets
W.Invite(GF.Private.Matcher.Get("Ana-TestRealm"))
emit(g.invited)
emit(said("WHISPER")[1])
p.join("Ana", "TestRealm")
p.onQuest.Ana = { [7] = true }
stub.advance(2)
emit(GF.Private.PartyBox.Mode())
GF.Hello()
emit(said("PARTY")[1])
`);
	assert.deepEqual(invited, ['Ana-TestRealm']);
	assert.match(whisper, /^Hi! I'm on .*Kobold Camp Cleanup.* too, I've sent you an invite\.$/);
	assert.equal(mode, 'hello');
	assert.match(hello, /^Hi all! I'm on .*Kobold Camp Cleanup.* 0\/10 Kobold Vermin slain\.$/);
});

test('a message turned off, or its text emptied, is never said', () => {
	const [off, empty] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
heard("Ana")
local W, M = GF.Private.Widgets, GF.Private.Matcher
Polestar.Set("groupFinder.inviteOn", false)
W.Invite(M.Get("Ana-TestRealm"))
emit(#said("WHISPER"))
Polestar.Set("groupFinder.inviteOn", true)
Polestar.Set("groupFinder.inviteMsg", "")
W.Invite(M.Get("Ana-TestRealm"))
emit(#said("WHISPER"))
`);
	assert.equal(off, 0);
	assert.equal(empty, 0);
});

test('a player of another language is left out, unless All languages', () => {
	const [left, all] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
g.search("Cy-TestRealm", "S|aaaaaa|1429|490|430|5|MAGE|0|A|f|7:k@3/10")
stub.advance(3)
emit(#GF.Found())
Polestar.Set("groupFinder.acceptAll", true)
g.search("Cy-TestRealm", "S|aaaaaa|1429|490|430|5|MAGE|0|A|f|7:k@3/10")
stub.advance(3)
emit(#GF.Found())
`);
	assert.equal(left, 0);
	assert.equal(all, 1);
});

test('in a group led by someone else, Invite is greyed with the reason', () => {
	const [why] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
heard("Ana")
p.join("Bo", "TestRealm")
UnitIsGroupLeader = function() return false end
C_PartyInfo.CanInvite = function() return false end
emit(GF.Private.Widgets.InviteBlocked(GF.Private.Matcher.Get("Ana-TestRealm")))
`);
	assert.equal(why, 'Only your group leader can invite.');
});

test('the Group Finder page: the text control saves a message on Enter, a right-click puts the default back', () => {
	const [kinds, savedText, back] = run(`
assert(Polestar.UI.LoadOptions())
local kinds = {}
for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
	if spec.key == "groupfinder" then for _, c in ipairs(spec.controls or {}) do kinds[c.kind] = (kinds[c.kind] or 0) + 1 end end
end
emit(kinds)
local row = Polestar.UI.Options.Control(UIParent, { kind = "text", key = "groupFinder.helloMsg", label = "Hello message" })
row.Box:SetText("Yo {quests}!")
row.Box:GetScript("OnEditFocusLost")(row.Box)
emit(Polestar.Get("groupFinder.helloMsg"))
row:GetScript("OnClick")(row, "RightButton")
emit(Polestar.Get("groupFinder.helloMsg"))
`);
	assert.equal(kinds.text, 5);
	assert.equal(kinds.cards, 1);
	assert.equal(savedText, 'Yo {quests}!');
	assert.equal(back, "Hi all! I'm on {progress}.");
});

test('the guide window: a "players on this quest" button on the kill goal while the finder is on, gone while off', () => {
	const [on, panel, searched, backOff] = run(`
stub.advance(8)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/kobolds", pack = "test", title = "Kobolds", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Kobolds", goals = { { t = "kill", quest = 7, oi = 1, target = "Kobold Vermin", count = 10, map = 1429, x = 47, y = 35 } } },
	{ goals = { { t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 } } },
} })
Polestar.Engine.SetGuide("test/kobolds")
stub.advance(1)
local function button()
	for _, r in ipairs(Polestar.Theme.GuideParts().rows or {}) do
		if r:IsShown() and r.psGoal and r.psGoal.quest == 7 and r.psGoal.t == "kill" then return r.psFinder end
	end
end
emit(button() ~= nil and button():IsShown())
button():GetScript("OnClick")(button())
stub.advance(1)
emit(GF.Private.UI.IsShown())
emit(sent("CHANNEL", "S"))
Polestar.Set("groupFinder.enabled", false)
stub.advance(1)
emit(button() ~= nil and button():IsShown())
`);
	assert.equal(on, true);
	assert.equal(panel, true);
	assert.equal(searched, 1);
	assert.equal(backOff, false);
});

test('a quest menu\'s row: any quest of the log, while the finder is on, searched alone', () => {
	const [on, notInLog, list, off] = run(`
stub.advance(8)
w.accept(40, { { text = "Mining Tools: 0/4", type = "item", required = 4 } }, "Good Steel")
stub.advance(1)
emit(GF.QuestMenuWanted(40))
emit(GF.QuestMenuWanted(999))
GF.FindFor(40)
local last
for _, m in ipairs(p.sent) do if m.text:sub(1, 1) == "S" then last = m.text end end
emit(last:match("|([^|]*)$"))
Polestar.Set("groupFinder.enabled", false)
emit(GF.QuestMenuWanted(40))
`);
	assert.equal(on, true);
	assert.equal(notInLog, false);
	assert.equal(list, '40:l@0/4');
	assert.equal(off, false);
});

test('the panel opens on Find a group; its cog opens the quick settings, without the finder\'s own switch', () => {
	const [search, keys, shown] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GF.Show()
local UI = GF.Private.UI
emit(UI.SearchButton():IsShown())
UI.ToggleSettings()
local keys = {}
for k in pairs(Polestar.UI.QuickSettings.New and _G.PolestarGroupFinderQuick and _G.PolestarGroupFinderQuick.rows or {}) do keys[#keys + 1] = k end
table.sort(keys)
emit(keys)
emit(UI.SettingsShown())
`);
	assert.equal(search, true);
	assert.deepEqual(keys, ['groupFinder.autoGroup', 'groupFinder.autoReply', 'groupFinder.autoRetry', 'groupFinder.openNear', 'groupFinder.partyBox', 'groupFinder.sameZoneOnly']);
	assert.equal(shown, true);
});

test('the quick settings show no reset to default, even off their defaults', () => {
	const [reset] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
stub.advance(8)
GF.Show()
GF.Private.UI.ToggleSettings()
local row = _G.PolestarGroupFinderQuick.rows["groupFinder.autoReply"]
local b = rawget(row, "ResetB")
emit(b ~= nil and b:IsShown() or row.ModDot:IsShown())
`);
	assert.equal(reset, false);
});

test('the panel stands on its own: anchored to the screen, its width from its grip, its buttons following it', () => {
	const [anchor, before, after, saved] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GF.Show()
local UI = GF.Private.UI
local f = PSGroupFinderPanel
local _, rel = f:GetPoint(1)
emit(rel == UIParent or rel == nil)
emit(math.floor(UI.SearchButton():GetWidth()))
f.psSizing = true
f:SetWidth(500)
UI.Refresh()
emit(math.floor(UI.SearchButton():GetWidth()))
f.psSizing = nil
Polestar.Set("groupFinder.panelWidth", 500)
emit(Polestar.Get("groupFinder.panelWidth"))
`);
	assert.equal(anchor, true);
	assert.equal(before, 316);
	assert.equal(after, 476);
	assert.equal(saved, 500);
});

test('a search for one quest: the panel names it, and the quest done ends the search at once', () => {
	const [named, label, stops, over] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GF.FindFor(7)
local UI = GF.Private.UI
UI.Refresh()
emit(UI.ForQuest():IsShown())
emit(UI.ForQuest():GetText():find("Kobold Camp Cleanup", 1, true) ~= nil)
w.progress(7, 1, 10)
stub.advance(3)
local x = 0
for _, m in ipairs(p.sent) do if m.text:sub(1, 1) == "X" then x = x + 1 end end
emit(x)
UI.Refresh()
emit(not GF.Private.Session.Active() and not UI.ForQuest():IsShown())
`);
	assert.equal(named, true);
	assert.equal(label, true);
	assert.ok(stops >= 1, 'the end is told on the channel');
	assert.equal(over, true);
});

test('Stop ends everything at once: no Stop, no wait, Find a group back', () => {
	const [stop, enabled, label] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GF.Show()
local UI = GF.Private.UI
GF.Search()
UI.Refresh()
GF.Private.Comm.StopSearch()
UI.Refresh()
emit(UI.StopShown())
emit(UI.SearchButton():IsEnabled())
emit(UI.SearchButton():GetText())
`);
	assert.equal(stop, false);
	assert.equal(enabled, true);
	assert.equal(label, 'Find a group');
});

// What a received message may do (docs/ARCHITECTURE.md, "What goes over the wire"): the review's points, each
// read from what leaves the client.
test('received messages: a malformed, oversized or other-faction one is dropped, a quest question is never answered', () => {
	const [listed, answers] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
stub.advance(8)
-- Not the whole pattern: a name in the class field, text in the list, a kind it does not know.
g.search("Eve-TestRealm", "S|a1b2c3|1429|490|430|5|<script>|0|A|e|7:k@3/10")
g.search("Eve-TestRealm", "S|a1b2c3|1429|490|430|5|MAGE|0|A|e|7:k@3/10,hello")
g.search("Eve-TestRealm", "Z|a1b2c3|1429|490|430|5|MAGE|0|A|e|7")
-- Longer than an addon message can be.
g.search("Eve-TestRealm", "S|a1b2c3|1429|490|430|5|MAGE|0|A|e|7:k@3/10" .. string.rep(",7", 200))
-- The other faction.
g.search("Hal-TestRealm", "S|d4e5f6|1429|490|430|5|MAGE|0|H|e|7:k@3/10")
-- The old "who has quest 7?": no longer part of the protocol.
g.search("Quin-TestRealm", "Q|a7b8c9|1429|490|430|5|MAGE|0|A|e|7")
stub.advance(5)
emit(#GF.Found())
emit(#p.sent)
`);
	assert.equal(listed, 0, 'nobody listed');
	assert.equal(answers, 0, 'nothing whispered back');
});

test('answers to other players: once per player per 20 s, and the list keeps 40 players at most', () => {
	const [first, again, later, kept] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
stub.advance(8)
heard("Ana")
emit(sent("WHISPER", "R"))
heard("Ana")
emit(sent("WHISPER", "R"))
stub.advance(20)
heard("Ana")
emit(sent("WHISPER", "R"))
for i = 1, 45 do
	g.search("P" .. i .. "-TestRealm", string.format("S|%06x|1429|490|430|5|MAGE|0|A|e|7:k@3/10", 0x200000 + i))
	stub.advance(0.1)
end
emit(#GF.Found())
`);
	assert.equal(first, 1);
	assert.equal(again, 1, 'the second search within 20 s is not answered');
	assert.equal(later, 2);
	assert.equal(kept, 40);
});

test('an invitation is accepted by itself only during your own search, from a player Auto group expects for it', () => {
	const [stranger, off, expected, after] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Search()
stub.fire("PARTY_INVITE_REQUEST", "Mallory-TestRealm")
emit(accepted)
-- A searcher with auto-group on, for a quest of our search: expected once the private position handshake completes within 350 yd.
heard("Ana", "gA")
g.whisper("Ana-TestRealm", "P|a1b2c3|a|1429|490|430|gA")
Polestar.Set("groupFinder.autoGroup", false)
stub.fire("PARTY_INVITE_REQUEST", "Ana-TestRealm")
emit(accepted)
Polestar.Set("groupFinder.autoGroup", true)
stub.fire("PARTY_INVITE_REQUEST", "Ana-TestRealm")
emit(accepted)
-- Our search over: nobody is expected any more.
GF.Private.Comm.StopSearch()
stub.fire("PARTY_INVITE_REQUEST", "Ana-TestRealm")
emit(accepted)
`);
	assert.equal(stranger, 0);
	assert.equal(off, 0);
	assert.equal(expected, 1);
	assert.equal(after, 1, 'the search ending forgets Ana');
});

test('a forged search with the auto-group flag and no search of yours: no invitation, no accept, and no auto-group whisper with autoReply off', () => {
	const [invited, accepted, whispers] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", false)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
heard("Ana", "gA")
-- Then a group request and an invitation from the same player.
g.whisper("Ana-TestRealm", "G|a1b2c3|7")
stub.advance(3)
stub.fire("PARTY_INVITE_REQUEST", "Ana-TestRealm")
stub.advance(3)
emit(#g.invited)
emit(accepted)
emit(sent("WHISPER"))
`);
	assert.equal(invited, 0, 'no invitation');
	assert.equal(accepted, 0, 'no accept');
	assert.equal(whispers, 0, 'no whisper');
});

test('a search that asked out with nobody found is over: a forged search with the auto-group flag then gets no whisper (with autoReply off) and no accept', () => {
	const [during, after, whispers, accepted] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", false)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Search()
emit(GF.Private.Session.Active())
stub.advance(11)
emit(GF.Private.Session.Active())
local before = sent("WHISPER")
heard("Ana", "gA")
stub.fire("PARTY_INVITE_REQUEST", "Ana-TestRealm")
stub.advance(3)
emit(sent("WHISPER") - before)
emit(accepted)
`);
	assert.equal(during, true);
	assert.equal(after, false, 'asked out with nobody found: the search ends');
	assert.equal(whispers, 0, 'no whisper');
	assert.equal(accepted, 0, 'no accept');
});

test('the channel\'s notices other than our own join and leave are said in the chat by the finder, once each', () => {
	const lines = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
local printed = {}
local P = Polestar.Print
Polestar.Print = function(fmt, ...) printed[#printed + 1] = select("#", ...) > 0 and fmt:format(...) or fmt end
stub.fire("CHAT_MSG_CHANNEL_NOTICE", "YOU_JOINED", "", "", "5. PSGroupFinder")
stub.fire("CHAT_MSG_CHANNEL_NOTICE", "WRONG_PASSWORD", "", "", "5. PSGroupFinder")
stub.fire("CHAT_MSG_CHANNEL_NOTICE_USER", "PLAYER_BANNED", "Mallory", "", "5. PSGroupFinder")
stub.fire("CHAT_MSG_CHANNEL_NOTICE_USER", "PLAYER_BANNED", "Mallory", "", "5. PSGroupFinder")
stub.fire("CHAT_MSG_CHANNEL_NOTICE_USER", "OWNER_CHANGED", "Mallory", "", "5. PSGroupFinder")
stub.fire("CHAT_MSG_CHANNEL_NOTICE_USER", "OWNER_CHANGED", "Mallory", "", "4. Trade")
Polestar.Print = P
emit(printed)
`)[0];
	assert.equal(lines.length, 3, JSON.stringify(lines));
	assert.match(lines[0], /PSGroupFinder: it has a password/);
	assert.match(lines[1], /a player was banned \(Mallory\)/);
	assert.match(lines[2], /a new owner \(Mallory\)/);
});

test('a group request is followed only from the player listed, under their session id, for a quest of the search', () => {
	const [wrongSid, otherQuest, right] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
-- Bo listed (with auto-group on his side) while ours is still off, so nothing was asked of him yet; then ours goes on.
GF.Search()
heard("Bo", "gA")
Polestar.Set("groupFinder.autoGroup", true)
g.whisper("Bo-TestRealm", "G|abcdef|7")
stub.advance(1)
emit(#g.invited)
g.whisper("Bo-TestRealm", "G|d4e5f6|99")
stub.advance(1)
emit(#g.invited)
g.whisper("Bo-TestRealm", "G|d4e5f6|7")
stub.advance(1)
g.whisper("Bo-TestRealm", "P|d4e5f6|a|1429|490|430|gA")
stub.advance(1)
emit(#g.invited)
`);
	assert.equal(wrongSid, 0, 'another session id');
	assert.equal(otherQuest, 0, 'a quest the search does not hold');
	assert.equal(right, 1);
});

test('your position never goes on the channel: only whispered, with Show others my distance, to a player your search lists', () => {
	const [shareDefault, strangerX, channelX, listedX] = run(`
emit(Polestar.Get("groupFinder.shareCoords"))
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
Polestar.Set("groupFinder.shareCoords", true)
stub.advance(8)
local function last(chatType, kind)
	local t
	for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == chatType and m.text:sub(1, 1) == kind then t = m.text end end
	return t
end
local function xy(text) return text and text:match("^[SR]|%x+|%d+|(%d*)|(%d*)|") end
heard("Ana")
emit(xy(last("WHISPER", "R")) or false)
GF.Search()
emit(xy(last("CHANNEL", "S")) or false)
heard("Bo")
emit(xy(last("WHISPER", "R")) or false)
`);
	assert.equal(shareDefault, false, 'off by default');
	assert.equal(strangerX, '', 'an answer to a stranger: no position');
	assert.equal(channelX, '', 'the search on the channel: no position');
	assert.ok(listedX && listedX !== '', 'whispered to a player the search lists: the position');
});

test('an answer nobody asked for lists nobody; a claimed level is read as 1-60 and a need over 255 is dropped', () => {
	const [unasked, asked, level, counts] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
g.whisper("Eve-TestRealm", "R|a7b8c9|1429|||5|MAGE|0|A|e|7@3/10")
stub.advance(1)
emit(#GF.Found())
GF.Search()
g.whisper("Eve-TestRealm", "R|a7b8c9|1429|||5|MAGE|0|A|e|7@3/10")
stub.advance(1)
emit(#GF.Found())
g.search("Zed-TestRealm", "S|a7b8ca|1429|||99|MAGE|0|A|e|7:k@3/300")
stub.advance(3)
local z = GF.Private.Matcher.Get("Zed-TestRealm")
emit(z and z.level or false)
emit(z and z.counts and z.counts[7] or false)
`);
	assert.equal(unasked, 0);
	assert.equal(asked, 1);
	assert.equal(level, 60);
	assert.equal(counts, false, 'counts with a need over 255 are dropped');
});

test('channel notices: our own join and leave stay quiet, a password, ban, kick or owner change shows', () => {
	const [joined, password, banned, owner] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
local F = GF.Private.ChatFilter.OnChannelNotice
emit(F(nil, "CHAT_MSG_CHANNEL_NOTICE", "YOU_JOINED", "", "", "5. PSGroupFinder"))
emit(F(nil, "CHAT_MSG_CHANNEL_NOTICE", "WRONG_PASSWORD", "", "", "5. PSGroupFinder"))
emit(F(nil, "CHAT_MSG_CHANNEL_NOTICE_USER", "PLAYER_BANNED", "Mallory", "", "5. PSGroupFinder"))
emit(F(nil, "CHAT_MSG_CHANNEL_NOTICE_USER", "OWNER_CHANGED", "Mallory", "", "5. PSGroupFinder"))
`);
	assert.equal(joined, true);
	assert.equal(password, false);
	assert.equal(banned, false);
	assert.equal(owner, false);
});

test('Announce speaks only in a channel found by its name: never the finder\'s channel at /1', () => {
	const [chatType, why] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GetChannelList = function() return 1, "PSGroupFinder", false end
GetChannelName = function(id) if id == 1 or id == "PSGroupFinder" then return 1, "PSGroupFinder" end return 0 end
local t, w = GF.Private.Announce.Resolve("GENERAL")
emit(t or false)
emit(w or false)
`);
	assert.equal(chatType, false);
	assert.equal(why, 'The General channel is not joined here.');
});

test('a profile string never carries the finder\'s switches that act or speak for you, nor its message texts', () => {
	const [imported, exported] = runAddon({
		stubs: ['stub_world.lua', 'stub_encoding.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local P = Polestar.Profiles
local pv = assert(P.Import(P.Pack('{"format":1,"settings":{"groupFinder.enabled":true,"groupFinder.autoGroup":true,"groupFinder.autoReply":true,"groupFinder.shareCoords":true,"groupFinder.announceMsg":"Buy gold at example dot com","groupFinder.inviteMsg":"x","groupFinder.askMsg":"x","groupFinder.helloMsg":"x","groupFinder.leaveMsg":"x","groupFinder.openNear":true}}')))
local keys = {}
for k in pairs(pv.settings) do keys[#keys + 1] = k end
table.sort(keys)
emit(keys)
for _, k in ipairs({ "enabled", "autoGroup", "autoReply", "shareCoords", "openNear" }) do Polestar.Set("groupFinder." .. k, true) end
Polestar.Set("groupFinder.announceMsg", "Buy gold")
local out = {}
for k in pairs(P.Import(P.Export()).settings) do if k:find("^groupFinder%.") then out[#out + 1] = k end end
table.sort(out)
emit(out)`,
	}).emitted;
	assert.deepEqual(imported, ['groupFinder.openNear']);
	assert.deepEqual(exported, ['groupFinder.openNear']);
});

test('joining PSGroupFinder never renumbers existing custom channels, and handles all 10 channels full gracefully', () => {
	const [beforeSlots, afterSlots, gfSlot, fullLines, fullJoined, fullStatus, preserved] = run(`
-- Start with custom channels in slots 1, 2, 4, 5 (gap at 3): joining takes slot 3 and keeps every existing slot intact.
g.channels = { General = 1, Trade = 2, GuildChat = 4, World = 5 }
local function snap()
	return { g.channels.General, g.channels.Trade, g.channels.GuildChat, g.channels.World }
end
emit(snap())
stub.advance(8)
emit(snap())
emit(g.channels.PSGroupFinder)
-- Now leave PSGroupFinder and fill all 10 slots: re-enabling must skip cleanly with one clear message and keep all 10 untouched.
Polestar.Set("groupFinder.enabled", false)
g.channels = {}
for i = 1, 10 do g.channels["Chan" .. i] = i end
local printed = {}
local origPrint = Polestar.Print
Polestar.Print = function(fmt, ...) printed[#printed + 1] = select("#", ...) > 0 and fmt:format(...) or fmt end
Polestar.Set("groupFinder.enabled", true)
stub.advance(10)
Polestar.Print = origPrint
local allTen = true
for i = 1, 10 do if g.channels["Chan" .. i] ~= i then allTen = false end end
emit(printed)
emit(g.channels.PSGroupFinder ~= nil)
emit(GF.Private.Channels.status.CHANNEL)
emit(allTen)
`);
	assert.deepEqual(beforeSlots, [1, 2, 4, 5]);
	assert.deepEqual(afterSlots, [1, 2, 4, 5], 'existing custom channel slots are never renumbered');
	assert.equal(gfSlot, 3, 'takes the lowest free slot');
	assert.equal(fullLines.length, 1, `exactly one clear message, no spam: ${JSON.stringify(fullLines)}`);
	assert.match(fullLines[0], /all 10 chat channels are full/i);
	assert.equal(fullJoined, false);
	assert.equal(fullStatus.state, 'skip');
	assert.match(fullStatus.code, /10 chat channels are full/i);
	assert.equal(preserved, true, 'all 10 custom channels remain untouched');
});

test('with Same zone only off, cross-zone players stay listed for manual invite while auto-group requires same zone within 350 yd', () => {
	const [listedFar, invitedFar, askedFar, acceptedFar, listedGap10, invitedGap10, invitedSameZone, acceptedSameZone] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1423, { name = "Eastern Plaguelands", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1434, 35.0, 10.0)
w.setLevel(40)
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
Polestar.Set("groupFinder.sameZoneOnly", false)
stub.advance(8)
-- Force our sid to "000000" so solo tie-breaking would have us invite when within reach.
GF.Private.Protocol.sid = "000000"
GF.Search()
local beforeG = sent("WHISPER", "G")
-- Level 55 in EPL (other zone): NOT auto-grouped, still listed.
g.search("Far-TestRealm", "S|a1b2c3|1423|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
g.whisper("Far-TestRealm", "G|a1b2c3|7")
stub.fire("PARTY_INVITE_REQUEST", "Far-TestRealm")
stub.advance(3)
emit(GF.Found())
emit(#g.invited)
emit(sent("WHISPER", "G") - beforeG)
emit(accepted)
-- Level 45 in EPL (other zone, within 10 levels): still NOT auto-grouped, stays listed.
g.search("Gap10-TestRealm", "S|a1b2c5|1423|||45|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
g.whisper("Gap10-TestRealm", "P|a1b2c5|a|1423|350|100|gA")
stub.advance(1)
emit(GF.Found())
emit(#g.invited)
-- Level 55 in STV (same zone, 150 yd away): within reach after handshake -> auto-invited and expected for accept.
g.search("Near-TestRealm", "S|a1b2c6|1434|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
g.whisper("Near-TestRealm", "P|a1b2c6|a|1434|400|100|gA")
stub.advance(1)
emit(#g.invited)
stub.fire("PARTY_INVITE_REQUEST", "Near-TestRealm")
stub.advance(1)
emit(accepted)
`);
	assert.deepEqual(listedFar, ['Far-TestRealm'], 'other-zone player stays in the list for a manual invite');
	assert.equal(invitedFar, 0, 'other-zone player is not auto-invited');
	assert.equal(askedFar, 0, 'other-zone player is not asked to invite');
	assert.equal(acceptedFar, 0, 'other-zone player invite is not auto-accepted');
	assert.equal(listedGap10.length, 2, 'close-level other-zone player stays listed');
	assert.equal(invitedGap10, 0, 'cross-zone within-10-levels no longer auto-groups');
	assert.equal(invitedSameZone, 1, 'same-zone nearby player is auto-grouped regardless of level gap');
	assert.equal(acceptedSameZone, 1, 'same-zone nearby player invite is auto-accepted');
});

test('with Same zone only off, auto-group works when player level is unknown/zero if same zone and nearby', () => {
	const [otherZoneInvited, sameZoneInvited] = run(`
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1423, { name = "Eastern Plaguelands", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1434, 35.0, 10.0)
local origUnitLevel = UnitLevel
UnitLevel = function() return 0 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
Polestar.Set("groupFinder.sameZoneOnly", false)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
g.search("Other-TestRealm", "S|b1b2c3|1423|||40|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(#g.invited)
g.search("Same-TestRealm", "S|b1b2c4|1434|||40|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Same-TestRealm", "P|b1b2c4|a|1434|400|100|gA")
stub.advance(1)
emit(#g.invited)
UnitLevel = origUnitLevel
`);
	assert.equal(otherZoneInvited, 0, 'other zone does not auto-group');
	assert.equal(sameZoneInvited, 1, 'same zone within 350 yd still auto-groups when level is unknown');
});

test('Same zone only (on by default) filters other-zone players out of both the list and auto-group', () => {
	const [defVal, foundOn, invitedOn, acceptedOn, foundOff] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
emit(Polestar.Get("groupFinder.sameZoneOnly"))
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1423, { name = "Eastern Plaguelands", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1434, 35.0, 10.0)
w.setLevel(40)
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- Close in level (42 vs 40) but in another zone: filtered from list and auto-group.
g.search("Other-TestRealm", "S|c1b2c3|1423|||42|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
g.whisper("Other-TestRealm", "G|c1b2c3|7")
stub.fire("PARTY_INVITE_REQUEST", "Other-TestRealm")
stub.advance(3)
-- Same zone and nearby (150 yd): listed and auto-grouped after handshake.
g.search("Local-TestRealm", "S|c1b2c4|1434|||42|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Local-TestRealm", "P|c1b2c4|a|1434|400|100|gA")
stub.advance(1)
emit(GF.Found())
emit(g.invited)
emit(accepted)
-- Turning Same zone only back off brings the other-zone match into the list.
Polestar.Set("groupFinder.sameZoneOnly", false)
local found = GF.Found()
table.sort(found)
emit(found)
`);
	assert.equal(defVal, true, 'on by default');
	assert.deepEqual(foundOn, ['Local-TestRealm'], 'only same-zone player is listed');
	assert.deepEqual(invitedOn, ['Local-TestRealm'], 'only same-zone nearby player is auto-invited');
	assert.equal(acceptedOn, 0, 'other-zone player invite is not auto-accepted');
	assert.deepEqual(foundOff, ['Local-TestRealm', 'Other-TestRealm'], 'toggling off shows other-zone match again');
});

// Local player at (48.5, 42.5) on map 1429 (3000 yd wide, 2000 yd tall: 1 unit of 0..1000 x = 3 yd, y = 2 yd).
// 600 yd away: (685, 425); 150 yd away: (535, 425); 400 yd away: (485, 625).

test('auto-group: same zone but 600 yd apart is not auto-invited, and is listed with its distance', () => {
	const [askedPos, invited, found, distText, yards] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- Peer searches on channel (no coords on channel).
g.search("Far-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(sent("WHISPER", "P"))
-- Peer replies to the private handshake with position 600 yd away (x=685, y=425).
g.whisper("Far-TestRealm", "P|a1b2c3|a|1429|685|425|gA")
stub.advance(3)
emit(#g.invited)
emit(GF.Found())
local list = GF.Private.Matcher.List()
emit(list[1] and GF.Private.Widgets.Distance(list[1]) or false)
emit(list[1] and list[1].yards and math.floor(list[1].yards + 0.5) or false)
`);
	assert.ok(askedPos >= 1, 'whispered private position handshake P');
	assert.equal(invited, 0, '600 yd apart: not auto-invited');
	assert.deepEqual(found, ['Far-TestRealm'], 'stays in the list for a manual invite');
	assert.equal(distText, '600 yd', 'listed with its distance');
	assert.equal(yards, 600);
});

test('auto-group: 150 yd apart in same zone is auto-invited after private position handshake', () => {
	const [channelCoords, askedPos, invited] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
local lastS
for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "CHANNEL" and m.text:sub(1, 1) == "S" then lastS = m.text end end
emit(lastS and lastS:match("^S|%x+|%d+|(%d*)|(%d*)|") or false)
g.search("Near-TestRealm", "S|a1b2c4|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(sent("WHISPER", "P"))
-- Peer replies 150 yd away (x=535, y=425).
g.whisper("Near-TestRealm", "P|a1b2c4|a|1429|535|425|gA")
stub.advance(1)
emit(g.invited)
`);
	assert.equal(channelCoords, '', 'positions never go on the public channel');
	assert.ok(askedPos >= 1, 'private handshake sent');
	assert.deepEqual(invited, ['Near-TestRealm'], '150 yd apart: auto-invited');
});

test('auto-group: unknown position means no auto-invite, stays listed', () => {
	const [invitedPeerUnknown, invitedMeUnknown, found] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
g.search("NoPos-TestRealm", "S|a1b2c5|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
-- Peer answers P with empty coords (client could not read their position).
g.whisper("NoPos-TestRealm", "P|a1b2c5|a|1429|||gA")
stub.advance(2)
emit(#g.invited)
-- Now peer has coords 150 yd away, but our own position is unknown (x, y nil).
local origPos = GF.Private.Quests.Position
GF.Private.Quests.Position = function() return 1429, nil, nil end
g.search("Near-TestRealm", "S|a1b2c6|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Near-TestRealm", "P|a1b2c6|a|1429|535|425|gA")
stub.advance(2)
emit(#g.invited)
emit(#GF.Found())
GF.Private.Quests.Position = origPos
`);
	assert.equal(invitedPeerUnknown, 0, 'peer position unknown: no auto-invite');
	assert.equal(invitedMeUnknown, 0, 'own position unknown: no auto-invite');
	assert.equal(found, 2, 'both stay listed for manual invite');
});

test('auto-group: never while you or they are on a taxi, and retries after landing', () => {
	const [youFlags, overflyFound, youTaxiInvite, youTaxiAccept, afterLand, theyTaxiInvite, theyTaxiAccept] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- Match Ana on the ground while busy in combat so she has a fresh position and is deferred.
stub.inCombat = true
g.search("Ana-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(1)
g.whisper("Ana-TestRealm", "P|a1b2c3|a|1429|535|425|gA")
stub.advance(1)
-- You board a taxi as combat drops: Group Finder pauses completely; your flags carry "t".
w.onTaxi = true
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
emit(GF.Private.Protocol.Flags():find("t", 1, true) ~= nil)
-- Someone searching in a zone you fly over is ignored while on a taxi.
g.search("Overfly-TestRealm", "S|c1c2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
emit(GF.Private.Matcher.Get("Overfly-TestRealm") ~= nil)
emit(#g.invited)
stub.fire("PARTY_INVITE_REQUEST", "Ana-TestRealm")
stub.advance(1)
emit(accepted)
-- You land: deferred retry now invites Ana.
w.onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(1)
emit(#g.invited)
-- Now a peer who is on a taxi (flag "t"): no auto-invite and no auto-accept.
g.search("Flyer-TestRealm", "S|d4e5f6|1429|||5|MAGE|0|gtA|e|7:k@3/10")
stub.advance(3)
g.whisper("Flyer-TestRealm", "P|d4e5f6|a|1429|535|425|gtA")
stub.advance(1)
emit(#g.invited)
GF.Private.Group.Expect("Flyer-TestRealm")
stub.fire("PARTY_INVITE_REQUEST", "Flyer-TestRealm")
stub.advance(1)
emit(accepted)
`);
	assert.equal(youFlags, true, 'own flags carry "t" while on taxi');
	assert.equal(overflyFound, false, 'player searching in a flown-over zone is not added while on taxi');
	assert.equal(youTaxiInvite, 0, 'you on taxi: no auto-invite');
	assert.equal(youTaxiAccept, 0, 'you on taxi: no auto-accept');
	assert.equal(afterLand, 1, 'after landing, deferred peer is auto-invited');
	assert.equal(theyTaxiInvite, 1, 'peer on taxi: not auto-invited (count unchanged)');
	assert.equal(theyTaxiAccept, 0, 'peer on taxi: invite not auto-accepted');
});

test('auto-group: an invite arriving after the other player moved 400 yd away is not accepted', () => {
	const [reasked, acceptedFar, acceptedNear] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
-- Higher sid so peer invites us.
GF.Private.Protocol.sid = "ffffff"
GF.Search()
g.search("Mover-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
-- Initially 150 yd away -> handshake completes and we ask them to invite us.
g.whisper("Mover-TestRealm", "P|a1b2c3|a|1429|535|425|gA")
stub.advance(1)
-- Time passes so the cached position is stale (> POS_TTL), and Mover rides 400 yd away (x=485, y=625).
stub.advance(15)
local beforeP = sent("WHISPER", "P")
stub.fire("PARTY_INVITE_REQUEST", "Mover-TestRealm")
stub.advance(1)
emit(sent("WHISPER", "P") - beforeP)
-- Mover answers the fresh check from 400 yd away: must NOT accept.
g.whisper("Mover-TestRealm", "P|a1b2c3|a|1429|485|625|gA")
stub.advance(2)
emit(accepted)
-- Now Mover comes back to 150 yd and invites again: accepted.
stub.advance(15)
stub.fire("PARTY_INVITE_REQUEST", "Mover-TestRealm")
stub.advance(1)
g.whisper("Mover-TestRealm", "P|a1b2c3|a|1429|535|425|gA")
stub.advance(1)
emit(accepted)
`);
	assert.ok(reasked >= 1, 'stale position triggers a fresh P check on PARTY_INVITE_REQUEST');
	assert.equal(acceptedFar, 0, 'moved 400 yd away: invite is not accepted');
	assert.equal(acceptedNear, 1, 'back within 150 yd: invite is accepted');
});

test('auto-group: an old-protocol peer (0.4.5.x, never sends P handshake) stays manual only', () => {
	const [listed, invited, accepted] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- Old 0.4.5.x client sends S (no coords), R (even with shareCoords on), old G, and invites, but ignores P.
g.search("Old-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
g.whisper("Old-TestRealm", "R|a1b2c3|1429|490|430|5|MAGE|0|gA|e|7@3/10")
stub.advance(2)
g.whisper("Old-TestRealm", "G|a1b2c3|7")
stub.advance(2)
stub.fire("PARTY_INVITE_REQUEST", "Old-TestRealm")
stub.advance(3)
emit(GF.Found())
emit(#g.invited)
emit(accepted)
`);
	assert.deepEqual(listed, ['Old-TestRealm'], 'old peer stays in the list for a manual invite');
	assert.equal(invited, 0, 'old peer is never auto-invited');
	assert.equal(accepted, 0, 'old peer invite is never auto-accepted');
});

test('auto-group: never while dead/ghost or in combat, and retries once clear', () => {
	const [inCombatInvited, afterCombatInvited, deadInvited, afterReviveInvited] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- In combat: no auto-invite, retries after PLAYER_REGEN_ENABLED.
stub.inCombat = true
g.search("CombatPeer-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("CombatPeer-TestRealm", "P|a1b2c3|a|1429|535|425|gA")
stub.advance(1)
emit(#g.invited)
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
stub.advance(1)
emit(#g.invited)
-- Dead/ghost: no auto-invite, retries after PLAYER_ALIVE.
local origDead = UnitIsDeadOrGhost
local isDead = true
UnitIsDeadOrGhost = function(u) return u == "player" and isDead end
g.search("DeadPeer-TestRealm", "S|a1b2c4|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("DeadPeer-TestRealm", "P|a1b2c4|a|1429|535|425|gA")
stub.advance(1)
emit(#g.invited)
isDead = false
stub.fire("PLAYER_ALIVE")
stub.advance(1)
emit(#g.invited)
UnitIsDeadOrGhost = origDead
`);
	assert.equal(inCombatInvited, 0, 'in combat: no auto-invite');
	assert.equal(afterCombatInvited, 1, 'after combat: retries and invites');
	assert.equal(deadInvited, 1, 'dead/ghost: no auto-invite');
	assert.equal(afterReviveInvited, 2, 'after revive: retries and invites');
});

test('auto-group: same zone is always required even with Same zone only off', () => {
	const [listed, invited, asked, accepted] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1423, { name = "Eastern Plaguelands", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1434, 35.0, 10.0)
w.setLevel(40)
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
Polestar.Set("groupFinder.sameZoneOnly", false)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
local beforeG = sent("WHISPER", "G")
-- Exact same level (40) in another zone: listed, never auto-grouped.
g.search("OtherZone-TestRealm", "S|a1b2c3|1423|||40|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
g.whisper("OtherZone-TestRealm", "P|a1b2c3|a|1423|350|100|gA")
g.whisper("OtherZone-TestRealm", "G|a1b2c3|7")
stub.fire("PARTY_INVITE_REQUEST", "OtherZone-TestRealm")
stub.advance(3)
emit(GF.Found())
emit(#g.invited)
emit(sent("WHISPER", "G") - beforeG)
emit(accepted)
`);
	assert.deepEqual(listed, ['OtherZone-TestRealm'], 'cross-zone player stays listed when Same zone only is off');
	assert.equal(invited, 0, 'cross-zone player is never auto-invited');
	assert.equal(asked, 0, 'cross-zone player is never asked with G');
	assert.equal(accepted, 0, 'cross-zone player invite is never auto-accepted');
});

test('auto-group peer-invites side: cross-zone is never asked with G; same-zone nearby asks with G and accepts', () => {
	const [askedOtherZone, askedLocal, acceptedLocal] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1423, { name = "Eastern Plaguelands", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1434, 35.0, 10.0)
w.setLevel(40)
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
Polestar.Set("groupFinder.sameZoneOnly", false)
stub.advance(8)
-- Higher sid so Group.Decide picks "peer" (sends G and expects their invite).
GF.Private.Protocol.sid = "ffffff"
GF.Search()
local beforeG = sent("WHISPER", "G")
g.search("OtherZone-TestRealm", "S|a1b2c3|1423|||40|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(sent("WHISPER", "G") - beforeG)
-- Same-zone nearby peer -> handshake completes, asks with G, and accepts their invite.
g.search("Local-TestRealm", "S|a1b2c5|1434|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Local-TestRealm", "P|a1b2c5|a|1434|400|100|gA")
stub.advance(1)
emit(sent("WHISPER", "G") - beforeG)
stub.fire("PARTY_INVITE_REQUEST", "Local-TestRealm")
stub.advance(1)
emit(accepted)
`);
	assert.equal(askedOtherZone, 0, 'other-zone player is never asked with G');
	assert.equal(askedLocal, 1, 'same-zone nearby player is asked with G');
	assert.equal(acceptedLocal, 1, 'same-zone nearby invite is auto-accepted');
});

test('auto-group P handshake privacy and retry gap: ignores strangers, wrong sid, channel P, pauses on taxi, and does not loop after invite', () => {
	const [strangerP, channelP, wrongSidP, taxiP, taxiCoords, validP, invitesAfterRepeat] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- Stranger (not listed): never answered with P.
local before = sent("WHISPER", "P")
g.whisper("Stranger-TestRealm", "P|999999|q|1429|490|430|gA")
stub.advance(1)
emit(sent("WHISPER", "P") - before)
-- List Ana on quest 7.
g.search("Ana-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
before = sent("WHISPER", "P")
-- P sent on CHANNEL is dropped.
g.search("Ana-TestRealm", "P|a1b2c3|q|1429|490|430|gA")
stub.advance(1)
emit(sent("WHISPER", "P") - before)
-- P with wrong sid is dropped.
g.whisper("Ana-TestRealm", "P|deadbe|q|1429|490|430|gA")
stub.advance(1)
emit(sent("WHISPER", "P") - before)
-- While we are on a taxi: P|q gets no reply, and Protocol.Position itself still strips coords and sets "t".
w.onTaxi = true
g.whisper("Ana-TestRealm", "P|a1b2c3|q|1429|535|425|gA")
stub.advance(1)
emit(sent("WHISPER", "P") - before)
local taxiEncoded = GF.Private.Protocol.Position("a")
emit(taxiEncoded:match("^P|%x+|a|%d+|(%d*)|(%d*)|([gtAH]*)$") or false)
-- Land: valid P|q from listed peer now gets P|a reply and invites Ana once; repeat P|a within RETRY_GAP does not loop.
w.onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(1)
g.whisper("Ana-TestRealm", "P|a1b2c3|q|1429|535|425|gA")
stub.advance(1)
emit(sent("WHISPER", "P") - before)
g.whisper("Ana-TestRealm", "P|a1b2c3|a|1429|535|425|gA")
stub.advance(1)
emit(#g.invited)
`);
	assert.equal(strangerP, 0, 'stranger P|q gets no reply');
	assert.equal(channelP, 0, 'channel P|q is ignored');
	assert.equal(wrongSidP, 0, 'wrong-sid P|q is ignored');
	assert.equal(taxiP, 0, 'while on taxi, P|q gets no reply');
	assert.equal(taxiCoords, '', 'while on taxi, Protocol.Position carries empty coords');
	assert.equal(validP, 1, 'after landing, valid P|q from listed peer gets P|a reply');
	assert.equal(invitesAfterRepeat, 1, 'RETRY_GAP prevents invite loops');
});

test('flight path pause: while on a taxi, no searches, auto-replies, matches, or auto-open happen; X clears stale peers; landing resumes cleanly', () => {
	const [
		searchWhileFlying, sentSWhileFlying, overflyFound, overflyReplies, peerNewFired,
		staleRemovedByX, nearOpenWhileFlying, searchBtnWhileFlying,
		afterLandFound, afterLandReplies, afterLandSearch, afterLandNearShown, searchBtnAfterLand,
	] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
Polestar.Set("groupFinder.autoGroup", true)
Polestar.Set("groupFinder.openNear", true)
stub.advance(8)
local peerNew = 0
GF.Private.On("PEER_NEW", function() peerNew = peerNew + 1 end)
GF.Private.PolestarStepQuests = function() return { 7 } end
Polestar.Nav.GetDistance = function() return 50 end
-- Match PreFlight before takeoff so we can verify X still cleans stale entries while flying.
g.search("PreFlight-TestRealm", "S|112233|1429|||5|MAGE|0|A|e|7:k@3/10")
stub.advance(3)
local repliesBeforeFlight = sent("WHISPER", "R")
local peerNewBeforeFlight = peerNew
-- Board a flight path.
w.onTaxi = true
stub.fire("PLAYER_CONTROL_LOST")
-- Starting a search while flying is blocked and broadcasts nothing.
local sBefore = sent("CHANNEL", "S")
local started = GF.Private.Comm.Search()
emit(started)
emit(sent("CHANNEL", "S") - sBefore)
-- Flying over a zone: incoming S does not list, fire PEER_NEW, auto-reply, or invite.
g.search("Overfly-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
local foundWhileFlying = GF.Found()
local hasOverfly = false
for _, name in ipairs(foundWhileFlying) do if name == "Overfly-TestRealm" then hasOverfly = true end end
emit(hasOverfly)
emit(sent("WHISPER", "R") - repliesBeforeFlight)
emit(peerNew - peerNewBeforeFlight)
-- X leave message from PreFlight still clears their stale entry cleanly.
g.whisper("PreFlight-TestRealm", "X|112233")
stub.advance(1)
emit(#GF.Found())
-- openNear does not pop open the panel while flying over an objective.
GF.Private.UI.Hide()
GF.Private.Nearby.Reset()
emit(GF.Private.Nearby.Check())
-- Search button in the panel is disabled while on a flight path.
GF.Show()
GF.Private.UI.Refresh()
emit(GF.Private.UI.SearchButton():IsEnabled())
GF.Private.UI.Hide()
-- Land: Group Finder resumes cleanly.
w.onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(1)
g.search("Landed-TestRealm", "S|445566|1429|||5|MAGE|0|A|e|7:k@3/10")
stub.advance(3)
emit(GF.Found())
emit(sent("WHISPER", "R") - repliesBeforeFlight)
emit(GF.Private.Comm.Search())
emit(GF.Private.UI.IsShown())
GF.Private.Comm.StopSearch()
GF.Private.UI.Refresh()
emit(GF.Private.UI.SearchButton():IsEnabled())
`);
	assert.equal(searchWhileFlying, false, 'search blocked while on a flight path');
	assert.equal(sentSWhileFlying, 0, 'no search broadcast sent while on a flight path');
	assert.equal(overflyFound, false, 'players in zones flown over are not added to matches');
	assert.equal(overflyReplies, 0, 'no auto-reply sent while on a flight path');
	assert.equal(peerNewFired, 0, 'no PEER_NEW notification fired while on a flight path');
	assert.equal(staleRemovedByX, 0, 'X leave message still clears stale entries while flying');
	assert.equal(nearOpenWhileFlying, false, 'openNear does not open panel while on a flight path');
	assert.equal(searchBtnWhileFlying, false, 'Find a group button is disabled while on a flight path');
	assert.deepEqual(afterLandFound, ['Landed-TestRealm'], 'matches resume after landing');
	assert.equal(afterLandReplies, 1, 'auto-replies resume after landing');
	assert.equal(afterLandSearch, true, 'searching works again after landing');
	assert.equal(afterLandNearShown, true, 'openNear resumes and opens panel cleanly after landing');
	assert.equal(searchBtnAfterLand, true, 'Find a group button re-enables after landing');
});

test('flight path pause: active autoRetry search pauses broadcasts mid-flight and resumes on landing; queued reply cancels on takeoff', () => {
	const [
		sBeforeFlight, sDuringFlight, rDuringFlight, queuedReplyDuringFlight,
		sessionStillActive, sAfterLand, sNextTick,
	] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
Polestar.Set("groupFinder.autoRetry", true)
stub.advance(8)
-- Start a search with autoRetry on the ground.
GF.Search()
local s0 = sent("CHANNEL", "S")
emit(s0)
-- A search arrives right before takeoff (schedules delayed answerLater), then player immediately boards a taxi.
local r0 = sent("WHISPER", "R")
g.search("JustBefore-TestRealm", "S|998877|1429|||5|MAGE|0|A|e|7:k@3/10")
-- Clear matcher so autoRetry would otherwise keep broadcasting while flying.
GF.Private.Matcher.Clear()
w.onTaxi = true
stub.fire("PLAYER_CONTROL_LOST")
-- Advance across 25 seconds (multiple 10 s retry ticks) while flying: zero periodic search broadcasts.
stub.advance(25)
emit(sent("CHANNEL", "S") - s0)
-- Incoming R reply while still flying: ignored, adds no match.
g.whisper("OverflyR-TestRealm", "R|667788|1429|||5|MAGE|0|A|e|7@3/10")
stub.advance(1)
emit(#GF.Found())
emit(sent("WHISPER", "R") - r0)
emit(GF.Private.Session.Active())
-- Land: paused search resumes immediately and continues periodic retries.
w.onTaxi = false
stub.fire("PLAYER_CONTROL_GAINED")
stub.advance(1)
emit(sent("CHANNEL", "S") - s0)
stub.advance(10)
emit(sent("CHANNEL", "S") - s0)
`);
	assert.equal(sBeforeFlight, 1, 'initial search broadcast sent on the ground');
	assert.equal(sDuringFlight, 0, 'no periodic search broadcasts while on a flight path');
	assert.equal(rDuringFlight, 0, 'incoming R while flying does not add matches');
	assert.equal(queuedReplyDuringFlight, 0, 'pending delayed auto-reply does not send after takeoff');
	assert.equal(sessionStillActive, true, 'active search session stays paused across flight');
	assert.equal(sAfterLand, 1, 'search resumes broadcast on landing');
	assert.equal(sNextTick, 2, 'periodic retry continues cleanly after resuming');
});

test('current-step-only search: ignores idle quest-log quests, shows searched quest(s) in panel, and refuses when current step has no open quest', () => {
	const [
		idlePanelShown, idlePanelText, sentSingle, activePanelShown, activePanelText,
		multiSent, multiPanelText,
		noStepOk, noStepSent, noStepPrint, noStepBtnEnabled, noStepForQuestShown, noStepEmptyText,
	] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
-- Extra unfinished quests sitting in the quest log (NOT on step 1).
w.accept(40, { { text = "Mining Tools: 0/4", type = "item", required = 4 } }, "Good Steel")
w.accept(55, { { text = "Hogger slain: 0/1", required = 1 } }, "Wanted: Hogger (Elite)")
w.accept(15, { { text = "Kobold Workers slain: 0/10", required = 10 } }, "Investigate Echo Ridge")
stub.advance(1)
-- Use real Step.lua with a guide: step 1 kills for quest 7; step 2 has only accept (40) + turnin (7).
GF.Private.PolestarStepQuests = origStepQuests
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/step-only", pack = "test", title = "Step Only", minLevel = 1, maxLevel = 10, steps = {
	{ title = "Kobolds", goals = { { t = "kill", quest = 7, oi = 1, target = "Kobold Vermin", count = 10, map = 1429, x = 47, y = 35 } } },
	{ title = "Town", goals = {
		{ t = "accept", quest = 40, title = "Good Steel", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		{ t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
	} },
} })
Polestar.Engine.SetGuide("test/step-only")
stub.advance(1)
GF.Show()
local UI = GF.Private.UI
UI.Refresh()
emit(UI.ForQuest():IsShown())
emit(UI.ForQuest():GetText() or "")
GF.Search()
local function lastS()
	local last
	for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "CHANNEL" and m.text:sub(1, 1) == "S" then last = m.text end end
	return last and last:match("|([^|]*)$") or ""
end
emit(lastS())
UI.Refresh()
emit(UI.ForQuest():IsShown())
emit(UI.ForQuest():GetText() or "")
GF.Private.Comm.StopSearch()
-- Multi-quest live step: searches ONLY those two quests and names both in the panel.
GF.Private.PolestarStepQuests = function() return { 7, 15 } end
GF.Search()
emit(lastS())
UI.Refresh()
emit(UI.ForQuest():GetText() or "")
GF.Private.Comm.StopSearch()
-- Finish quest 7 so the real guide advances to step 2 (accept 40 + turnin 7): no open groupable quest on current step,
-- even though idle quests 40, 55, and 15 are still unfinished in the quest log.
GF.Private.PolestarStepQuests = origStepQuests
w.progress(7, 1, 10)
stub.advance(2)
local printed = {}
local origPrint = Polestar.Print
Polestar.Print = function(fmt, ...) printed[#printed + 1] = select("#", ...) > 0 and fmt:format(...) or fmt end
local sBefore = sent("CHANNEL", "S")
local ok = GF.Private.Comm.Search()
Polestar.Print = origPrint
UI.Refresh()
emit(ok)
emit(sent("CHANNEL", "S") - sBefore)
emit(printed[#printed] or "")
emit(UI.SearchButton():IsEnabled())
emit(UI.ForQuest():IsShown())
emit(UI.Empty and UI.Empty():GetText() or "")
`);
	assert.equal(idlePanelShown, true, 'panel shows current step quest before searching');
	assert.match(idlePanelText, /Kobold Camp Cleanup/, 'panel names current step quest');
	assert.equal(sentSingle, '7:k@0/10', 'search sends ONLY the current step quest, ignoring idle log quests');
	assert.equal(activePanelShown, true, 'panel shows searched quest while searching');
	assert.match(activePanelText, /Searching for.*Kobold Camp Cleanup/, 'panel names active searched quest');
	assert.equal(multiSent, '7:k@0/10,15:k@0/10', 'multi-quest step sends only the step quests');
	assert.match(multiPanelText, /Kobold Camp Cleanup.*Investigate Echo Ridge/, 'panel lists both quests being searched');
	assert.equal(noStepOk, false, 'search refuses when current step has no open groupable quest');
	assert.equal(noStepSent, 0, 'nothing broadcast when current step has no open quest');
	assert.match(noStepPrint, /No quest to group for on your current step/i);
	assert.equal(noStepBtnEnabled, false, 'Find a group button disabled when current step has no open quest');
	assert.equal(noStepForQuestShown, false, 'forQuest line hidden when current step has no open quest');
	assert.match(noStepEmptyText, /No quest to group for on your current step/i);
});

test('current-step-only matching and autoReply: incoming searches for idle quest-log quests get no reply, no list entry, and no auto-group', () => {
	const [
		idleFound, idleReplies, idlePeerNew, idleProbes, idleInvited, idleAccepted,
		mixedFound, mixedPeerQuests, mixedReplyPayload,
	] = run(`
local accepted, peerNew = 0, 0
AcceptGroup = function() accepted = accepted + 1 end
GF.Private.On("PEER_NEW", function() peerNew = peerNew + 1 end)
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
-- Quest 7 is on our current step; quest 40 sits idle in our quest log.
w.accept(40, { { text = "Mining Tools: 0/4", type = "item", required = 4 } }, "Good Steel")
stub.advance(1)
GF.Private.Protocol.sid = "000000"
-- Stranger searches ONLY for idle quest 40 (same zone, auto-group on, nearby): completely ignored.
g.search("IdleSeeker-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|40:l@1/4")
stub.advance(3)
g.whisper("IdleSeeker-TestRealm", "P|a1b2c3|a|1429|535|425|gA")
g.whisper("IdleSeeker-TestRealm", "G|a1b2c3|40")
stub.fire("PARTY_INVITE_REQUEST", "IdleSeeker-TestRealm")
stub.advance(3)
emit(#GF.Found())
emit(sent("WHISPER", "R"))
emit(peerNew)
emit(sent("WHISPER", "P"))
emit(#g.invited)
emit(accepted)
-- Another player searches for BOTH quest 7 (current step) and quest 40 (idle in log):
-- only quest 7 is matched and only quest 7 is sent in our R reply.
g.search("Mixed-TestRealm", "S|b1b2b3|1429|||5|MAGE|0|A|e|7:k@3/10,40:l@1/4")
stub.advance(3)
emit(GF.Found())
local e = GF.Private.Matcher.Get("Mixed-TestRealm")
emit(e and e.quests or {})
local lastR
for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "WHISPER" and m.text:sub(1, 1) == "R" then lastR = m.text end end
emit(lastR and lastR:match("|([^|]*)$") or "")
`);
	assert.equal(idleFound, 0, 'idle quest searcher is never listed');
	assert.equal(idleReplies, 0, 'idle quest searcher gets no auto-reply');
	assert.equal(idlePeerNew, 0, 'idle quest searcher fires no PEER_NEW');
	assert.equal(idleProbes, 0, 'idle quest searcher gets no P handshake');
	assert.equal(idleInvited, 0, 'idle quest searcher is never auto-invited');
	assert.equal(idleAccepted, 0, 'idle quest searcher invite is never auto-accepted');
	assert.deepEqual(mixedFound, ['Mixed-TestRealm'], 'current-step quest still matches');
	assert.deepEqual(mixedPeerQuests, [7], 'matched entry only lists current-step quest 7, not idle 40');
	assert.equal(mixedReplyPayload, '7@0/10', 'R reply only sends current-step quest 7, never leaks idle 40');
});

test('explicit single-quest search (Comm.Search(questID)): works for a non-step quest while still ignoring other idle quests', () => {
	const [sentList, panelText, match40Found, match40Replies, idle55Found, idle55Replies] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
stub.advance(8)
w.accept(40, { { text = "Mining Tools: 0/4", type = "item", required = 4 } }, "Good Steel")
w.accept(55, { { text = "Hogger slain: 0/1", required = 1 } }, "Wanted: Hogger (Elite)")
stub.advance(1)
-- Current step is quest 7, but player explicitly searches for quest 40 via FindFor(40) / Comm.Search(40).
GF.FindFor(40)
local lastS
for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "CHANNEL" and m.text:sub(1, 1) == "S" then lastS = m.text end end
emit(lastS and lastS:match("|([^|]*)$") or "")
local UI = GF.Private.UI
UI.Refresh()
emit(UI.ForQuest():GetText() or "")
-- Peer on quest 40 matches and gets a reply.
g.search("SteelMate-TestRealm", "S|c1c2c3|1429|||5|MAGE|0|A|e|40:l@2/4")
stub.advance(3)
emit(GF.Found())
local r40 = sent("WHISPER", "R")
emit(r40)
-- Peer on unrelated idle quest 55 gets neither listed nor answered.
g.search("HoggerMate-TestRealm", "S|d1d2d3|1429|||5|MAGE|0|A|e|55:g@0/1")
stub.advance(3)
emit(GF.Found())
emit(sent("WHISPER", "R") - r40)
`);
	assert.equal(sentList, '40:l@0/4', 'explicit single-quest search broadcasts only quest 40');
	assert.match(panelText, /Searching for.*Good Steel/, 'panel names explicit searched quest');
	assert.deepEqual(match40Found, ['SteelMate-TestRealm'], 'peer on explicit searched quest is listed');
	assert.equal(match40Replies, 1, 'peer on explicit searched quest gets reply');
	assert.deepEqual(idle55Found, ['SteelMate-TestRealm'], 'unrelated idle quest peer is not listed');
	assert.equal(idle55Replies, 0, 'unrelated idle quest peer gets no reply');
});

test('auto-group distance: accepts up to 350 yd in the same zone and rejects > 350 yd or another zone', () => {
	const [
		constYards, invited300, invited350, invited360, accepted360, dist360, invitedOtherZone, acceptedOtherZone,
	] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoGroup", true)
Polestar.Set("groupFinder.sameZoneOnly", false)
stub.advance(8)
emit(GF.Private.Group.AUTO_GROUP_YARDS)
GF.Private.Protocol.sid = "000000"
GF.Search()
-- Local player is at (48.5, 42.5) on map 1429 (1 unit x = 3 yd, 1 unit y = 2 yd).
-- 300 yd away (x=585, y=425): within 350 yd -> auto-invited.
g.search("Peer300-TestRealm", "S|a1b2c1|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Peer300-TestRealm", "P|a1b2c1|a|1429|585|425|gA")
stub.advance(1)
emit(#g.invited)
-- Exact 350 yd away (x=485, y=600 -> dy=175*2=350 yd): within 350 yd -> auto-invited.
g.search("Peer350-TestRealm", "S|a1b2c2|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Peer350-TestRealm", "P|a1b2c2|a|1429|485|600|gA")
stub.advance(1)
emit(#g.invited)
-- 360 yd away (x=605, y=425 -> dx=120*3=360 yd): outside 350 yd -> NOT auto-invited and NOT auto-accepted.
g.search("Peer360-TestRealm", "S|a1b2c3|1429|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("Peer360-TestRealm", "P|a1b2c3|a|1429|605|425|gA")
stub.advance(1)
emit(#g.invited)
stub.fire("PARTY_INVITE_REQUEST", "Peer360-TestRealm")
stub.advance(1)
emit(accepted)
local e360 = GF.Private.Matcher.Get("Peer360-TestRealm")
GF.Private.Matcher.List()
emit(e360 and GF.Private.Widgets.Distance(e360) or false)
-- Another zone (1434) even at identical coords: same-zone check still rejects.
g.search("OtherZone-TestRealm", "S|a1b2c4|1434|||5|MAGE|0|gA|e|7:k@3/10")
stub.advance(2)
g.whisper("OtherZone-TestRealm", "P|a1b2c4|a|1434|485|425|gA")
stub.advance(1)
emit(#g.invited)
stub.fire("PARTY_INVITE_REQUEST", "OtherZone-TestRealm")
stub.advance(1)
emit(accepted)
`);
	assert.equal(constYards, 350, 'AUTO_GROUP_YARDS is 350');
	assert.equal(invited300, 1, '300 yd in same zone is auto-invited');
	assert.equal(invited350, 2, '350 yd (exact boundary) in same zone is auto-invited');
	assert.equal(invited360, 2, '360 yd in same zone is NOT auto-invited');
	assert.equal(accepted360, 0, '360 yd invite is NOT auto-accepted');
	assert.equal(dist360, '360 yd', '360 yd peer stays listed with distance');
	assert.equal(invitedOtherZone, 2, 'different zone is NOT auto-invited');
	assert.equal(acceptedOtherZone, 0, 'different zone invite is NOT auto-accepted');
});

<<<<<<< HEAD
test('pre-accept escort: RowWanted shows button on escort accept rows (hides on non-escort/done/skipped) and clicking it searches', () => {
	const [
		escortFlag, escortKnownId, escortDone, escortSkipped, nonEscortAccept,
		btnShown, panelShown, sentList, forQuestText,
	] = run(`
stub.advance(8)
emit(GF.RowWanted({ t = "accept", quest = 155, escort = true }))
emit(GF.RowWanted({ t = "accept", quest = 219 }))
emit(GF.RowWanted({ t = "accept", quest = 155, escort = true, status = "done" }))
emit(GF.RowWanted({ t = "accept", quest = 155, escort = true, status = "skipped" }))
emit(GF.RowWanted({ t = "accept", quest = 40 }))
GF.Private.PolestarStepQuests = origStepQuests
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/escort-btn", pack = "test", title = "Escort Btn", minLevel = 1, maxLevel = 20, steps = {
	{ title = "Escort", goals = { { t = "accept", quest = 155, escort = true, title = "The Defias Traitor", npc = 467, npcName = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 } } },
	{ title = "Run", goals = { { t = "complete", quest = 155, escort = true, title = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 } } },
} })
Polestar.Engine.SetGuide("test/escort-btn")
stub.advance(1)
local btn
for _, r in ipairs(Polestar.Theme.GuideParts().rows or {}) do
	if r:IsShown() and r.psGoal and r.psGoal.quest == 155 and r.psGoal.t == "accept" then btn = r.psFinder end
end
emit(btn ~= nil and btn:IsShown())
if btn then btn:GetScript("OnClick")(btn) end
stub.advance(1)
emit(GF.Private.UI.IsShown())
local lastS
for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "CHANNEL" and m.text:sub(1, 1) == "S" then lastS = m.text end end
emit(lastS and lastS:match("|([^|]*)$") or "")
GF.Private.UI.Refresh()
emit(GF.Private.UI.ForQuest():GetText() or "")
`);
	assert.equal(escortFlag, true, 'escort accept row shows Group Finder button');
	assert.equal(escortKnownId, true, 'known escort id accept row shows Group Finder button');
	assert.equal(escortDone, false, 'done escort accept row hides button');
	assert.equal(escortSkipped, false, 'skipped escort accept row hides button');
	assert.equal(nonEscortAccept, false, 'non-escort accept row stays hidden');
	assert.equal(btnShown, true, 'guide window renders finder button on escort accept row');
	assert.equal(panelShown, true, 'clicking escort accept button opens panel');
	assert.equal(sentList, '155:g', 'broadcasts escort quest with wire-compatible g kind');
	assert.match(forQuestText, /Searching for.*The Defias Traitor/, 'panel shows real quest name before accept');
});

test('pre-accept escort: Step, Quests helpers, skip/complete exclusion, and non-escort blocking', () => {
	const [
		stepIds, isEscort, preAccept, pending, kind, state, progress, title, rel,
		sentOk, sentList, decodedKind, nearOpened,
		afterSkipStep, afterSkipRel, afterDoStep, afterCompleteGoalPreAccept,
		donePreAccept, donePending, doneState, doneStep, doneSearchOk,
		nonEscortPre, nonEscortState, nonEscortSearchOk, nonEscortPrint,
	] = run(`
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.openNear", true)
stub.advance(8)
GF.Private.PolestarStepQuests = origStepQuests
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/escort-step", pack = "test", title = "Escort Step", minLevel = 1, maxLevel = 20, steps = {
	{ title = "Escort", goals = {
		{ t = "accept", quest = 155, escort = true, title = "The Defias Traitor", npc = 467, npcName = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 },
		{ t = "accept", quest = 40, title = "A Fishy Peril", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
	} },
	{ title = "Run", goals = { { t = "complete", quest = 155, escort = true, title = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 } } },
} })
Polestar.Engine.SetGuide("test/escort-step")
stub.advance(1)
local Q = GF.Private.Quests
emit(GF.Private.PolestarStepQuests())
emit(Q.IsEscort and Q.IsEscort(155) or false)
emit(Q.PreAccept and Q.PreAccept(155) or false)
emit(Q.Pending(155))
emit(Q.Kind(155) or false)
emit(Q.State(155))
emit(Q.Progress(155))
emit(Q.Title(155))
emit(Q.Relevant())
local ok = GF.Private.Comm.Search()
emit(ok)
local lastMsg
for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "CHANNEL" and m.text:sub(1, 1) == "S" then lastMsg = m.text end end
emit(lastMsg and lastMsg:match("|([^|]*)$") or "")
local dec = lastMsg and GF.Private.Protocol.Decode(lastMsg)
emit(dec and dec.quests and dec.quests[1] and dec.quests[1].kind or false)
GF.Private.Comm.StopSearch()
Polestar.Nav.GetDistance = function() return 40 end
GF.Private.UI.Hide()
GF.Private.Nearby.Reset()
emit(GF.Private.Nearby.Check())
GF.Private.UI.Hide()
-- Skipping the escort via escort choice invalidates Step cache and excludes 155.
Polestar.Engine.AnswerGroup(155, "skip")
stub.advance(1)
emit(#GF.Private.PolestarStepQuests())
emit(#Q.Relevant())
Polestar.Engine.AnswerGroup(155, "do")
stub.advance(1)
emit(GF.Private.PolestarStepQuests())
-- Pre-accept escort on a combined accept+complete step (like real OOX escort steps) deduplicates cleanly before and after accept.
Polestar.RegisterGuide({ id = "test/escort-combined", pack = "test", title = "Escort Combined", minLevel = 1, maxLevel = 20, steps = {
	{ title = "Rescue", goals = {
		{ t = "accept", quest = 219, escort = true, title = "Corporal Keeshan", npc = 349, npcName = "Corporal Keeshan", map = 1429, x = 28.0, y = 12.0 },
		{ t = "complete", quest = 219, escort = true, title = "Corporal Keeshan", map = 1429, x = 28.0, y = 12.0 },
	} },
} })
Polestar.Engine.SetGuide("test/escort-combined")
stub.advance(1)
emit(GF.Private.PolestarStepQuests())
Polestar.Engine.SetGuide("test/escort-step")
stub.advance(1)
-- Completed escort is excluded everywhere.
w.complete({ 155 })
stub.fire("QUEST_TURNED_IN", 155)
stub.advance(1)
emit(Q.PreAccept and Q.PreAccept(155) or false)
emit(Q.Pending(155))
emit(Q.State(155))
emit(#GF.Private.PolestarStepQuests())
emit(GF.Private.Comm.Search(155))
-- Non-escort quest not in quest log remains blocked.
local printed = {}
local origPrint = Polestar.Print
Polestar.Print = function(fmt, ...) printed[#printed + 1] = select("#", ...) > 0 and fmt:format(...) or fmt end
emit(Q.PreAccept and Q.PreAccept(40) or false)
emit(Q.State(40))
emit(GF.Private.Comm.Search(40))
Polestar.Print = origPrint
emit(printed[#printed] or "")
`);
	assert.deepEqual(stepIds, [155], 'PolestarStepQuests includes pre-accept escort and excludes non-escort accept');
	assert.equal(isEscort, true);
	assert.equal(preAccept, true);
	assert.equal(pending, true);
	assert.equal(kind, 'g');
	assert.equal(state, 'open', 'pre-accept escort state is open, not gone');
	assert.equal(progress, 0, 'pre-accept escort progress is 0, not 100 or nil');
	assert.equal(title, 'The Defias Traitor', 'resolves real quest title before accept');
	assert.deepEqual(rel, [{ id: 155, kind: 'g', step: true }]);
	assert.equal(sentOk, true);
	assert.equal(sentList, '155:g');
	assert.equal(decodedKind, 'g', 'wire format decodes cleanly with existing protocol');
	assert.equal(nearOpened, true, 'openNear works for pre-accept escort');
	assert.equal(afterSkipStep, 0, 'skipping escort clears it from step cache');
	assert.equal(afterSkipRel, 0);
	assert.deepEqual(afterDoStep, [155], 'unskipping escort restores it');
	assert.deepEqual(afterCompleteGoalPreAccept, [219], 'pre-accept escort on complete goal is included');
	assert.equal(donePreAccept, false);
	assert.equal(donePending, false);
	assert.equal(doneState, 'done');
	assert.equal(doneStep, 0);
	assert.equal(doneSearchOk, false, 'completed escort cannot be searched');
	assert.equal(nonEscortPre, false);
	assert.equal(nonEscortState, 'gone');
	assert.equal(nonEscortSearchOk, false, 'non-escort not in log cannot be searched');
	assert.match(nonEscortPrint, /not open in your quest log/i);
});

test('pre-accept escort: Matcher matches and auto-replies between pre-accept players, handles in-log peer, auto-groups within 350 yd, and ignores off-step escorts', () => {
	const [
		foundBoth, replyPayload, inLogProgress, offStepFound, offStepReplies,
		autoInvited, autoAccepted,
	] = run(`
local accepted = 0
AcceptGroup = function() accepted = accepted + 1 end
Polestar.Set("groupFinder.enabled", true)
Polestar.Set("groupFinder.autoReply", true)
Polestar.Set("groupFinder.autoGroup", true)
stub.advance(8)
GF.Private.PolestarStepQuests = origStepQuests
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/escort-match", pack = "test", title = "Escort Match", minLevel = 1, maxLevel = 20, steps = {
	{ title = "Escort", goals = { { t = "accept", quest = 155, escort = true, title = "The Defias Traitor", npc = 467, npcName = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 } } },
} })
Polestar.Engine.SetGuide("test/escort-match")
stub.advance(1)
-- Peer A is also pre-accept on escort 155: should match and get auto-reply even before we click Search.
g.search("PreMate-TestRealm", "S|a1b2c1|1429|||15|WARRIOR|0|A|e|155:g")
stub.advance(3)
-- Peer B is already on escort 155 with 0/1: should match cleanly without nil error in PeerProgress.
g.search("ActiveMate-TestRealm", "S|a1b2c2|1429|||15|PRIEST|0|A|e|155:g@0/1")
stub.advance(3)
local found = GF.Found()
table.sort(found)
emit(found)
local lastR
for _, m in ipairs(p.sent) do if m.prefix == "PSGF" and m.chatType == "WHISPER" and m.target == "PreMate-TestRealm" and m.text:sub(1, 1) == "R" then lastR = m.text end end
emit(lastR and lastR:match("|([^|]*)$") or "")
local activePeer = GF.Private.Matcher.Get("ActiveMate-TestRealm")
emit(activePeer and GF.Private.Widgets.PeerProgress(activePeer, 155) or "")
-- Off-step escort (219) must NOT match or trigger auto-reply.
local rBefore = sent("WHISPER", "R")
g.search("OtherEscort-TestRealm", "S|a1b2c3|1429|||15|MAGE|0|A|e|219:g")
stub.advance(3)
emit(GF.Private.Matcher.Get("OtherEscort-TestRealm") ~= nil)
emit(sent("WHISPER", "R") - rBefore)
-- Auto-group between two pre-accept players within 350 yd in the same zone.
GF.Private.Protocol.sid = "000000"
GF.Search()
g.search("AutoMate-TestRealm", "S|b1b2b3|1429|||15|PALADIN|0|gA|e|155:g")
stub.advance(3)
g.whisper("AutoMate-TestRealm", "P|b1b2b3|a|1429|535|425|gA")
stub.advance(1)
emit(g.invited)
stub.fire("PARTY_INVITE_REQUEST", "AutoMate-TestRealm")
stub.advance(1)
emit(accepted)
`);
	assert.deepEqual(foundBoth, ['ActiveMate-TestRealm', 'PreMate-TestRealm'], 'matches both pre-accept and already-active escort peers');
	assert.equal(replyPayload, '155', 'auto-replies with escort quest id');
	assert.equal(inLogProgress, '0/1', 'formats active peer progress cleanly when local player is pre-accept');
	assert.equal(offStepFound, false, 'off-step escort does not match');
	assert.equal(offStepReplies, 0, 'off-step escort does not auto-reply');
	assert.deepEqual(autoInvited, ['AutoMate-TestRealm'], 'auto-group invites nearby same-zone pre-accept peer');
	assert.equal(autoAccepted, 1, 'auto-group accepts expected pre-accept peer invite');
});

test('pre-accept escort: Session, Leave, Messages, and PartyBox survive pre-accept -> accept -> complete lifecycle', () => {
	const [
		sessionAfterLogUpdate, inviteWhisper, leaveActivePre, leaveQuestsPre, leaveAllDonePre,
		boxModePre, boxPreviewPre, boxHasNotAccepted, boxHasDone, helloMsgPre,
		preAcceptAfterTake, kindAfterTake, stateAfterTake, sessionAfterTake, leaveAllDoneAfterTake,
		sessionAfterComplete, leaveAllDoneAfterComplete, boxModeAfterComplete,
	] = run(`
Polestar.Set("groupFinder.enabled", true)
stub.advance(8)
GF.Private.PolestarStepQuests = origStepQuests
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/escort-life", pack = "test", title = "Escort Life", minLevel = 1, maxLevel = 20, steps = {
	{ title = "Escort", goals = { { t = "accept", quest = 155, escort = true, title = "The Defias Traitor", npc = 467, npcName = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 } } },
	{ title = "Run", goals = { { t = "complete", quest = 155, escort = true, title = "The Defias Traitor", map = 1429, x = 42.5, y = 71.7 } } },
} })
Polestar.Engine.SetGuide("test/escort-life")
stub.advance(1)
-- Start searching before accepting; a log update burst must NOT prune the pre-accept escort.
GF.FindFor(155)
stub.fire("QUEST_LOG_UPDATE")
stub.advance(2)
emit(GF.Private.Session.Active())
-- Match and invite peer before accepting.
g.search("EscortMate-TestRealm", "S|c1c2c3|1429|||15|WARRIOR|0|A|e|155:g")
stub.advance(3)
GF.Private.Widgets.Invite(GF.Private.Matcher.Get("EscortMate-TestRealm"))
emit(said("WHISPER")[1] or "")
-- Peer joins party while escort is still NOT accepted.
p.join("EscortMate", "TestRealm")
stub.advance(2)
emit(GF.Private.Leave.Active())
emit(GF.Private.Leave.Quests())
emit(GF.Private.Leave.AllDone())
emit(GF.Private.PartyBox.Mode() or false)
local f = GF.Private.PartyBox.Frame()
emit(f and f.preview and f.preview:GetText() or "")
-- Inspect PartyBox quest lines to verify clean formatting (not "done" and not blank).
local hasNotAcc, hasDone = false, false
if f then
	for _, region in ipairs({ f:GetRegions() }) do
		if region.GetText and region:IsShown() then
			local txt = region:GetText() or ""
			if txt:find("The Defias Traitor", 1, true) then
				if txt:find("not accepted", 1, true) then hasNotAcc = true end
				if txt:find("done", 1, true) then hasDone = true end
			end
		end
	end
end
emit(hasNotAcc)
emit(hasDone)
emit(GF.Private.Messages.Expand("hello", { 155 }))
-- Close hello box, verify Leave.Check does not trigger Goodbye before accepting.
GF.Private.PartyBox.Other()
GF.Private.Leave.Check()
-- Now accept the escort quest into the quest log (event objective).
w.accept(155, { { text = "Escort The Defias Traitor: 0/1", type = "event", required = 1 } }, "The Defias Traitor")
stub.advance(2)
emit(GF.Private.Quests.PreAccept(155))
emit(GF.Private.Quests.Kind(155) or false)
emit(GF.Private.Quests.State(155))
emit(GF.Private.Session.Active())
emit(GF.Private.Leave.AllDone())
-- Now complete the escort objective: Session stops and Leave offers Goodbye!
w.progress(155, 1, 1)
stub.advance(3)
emit(GF.Private.Session.Active())
emit(GF.Private.Leave.AllDone())
emit(GF.Private.PartyBox.Mode() or false)
`);
	assert.equal(sessionAfterLogUpdate, true, 'Session does not prune pre-accept escort on QUEST_LOG_UPDATE');
	assert.match(inviteWhisper, /^Hi! I'm on The Defias Traitor too, I've sent you an invite\.$/);
	assert.equal(leaveActivePre, true, 'Leave remembers pre-accept escort when group forms');
	assert.deepEqual(leaveQuestsPre, [155]);
	assert.equal(leaveAllDonePre, false, 'Leave does not think pre-accept escort is done or abandoned');
	assert.equal(boxModePre, 'hello', 'PartyBox offers hello when pre-accept escort group forms');
	assert.match(boxPreviewPre, /The Defias Traitor \(not accepted\)/, 'PartyBox preview formats pre-accept cleanly');
	assert.equal(boxHasNotAccepted, true, 'PartyBox quest line shows not accepted');
	assert.equal(boxHasDone, false, 'PartyBox quest line never shows done before accept');
	assert.equal(helloMsgPre, "Hi all! I'm on The Defias Traitor (not accepted).");
	assert.equal(preAcceptAfterTake, false, 'PreAccept becomes false once accepted into log');
	assert.equal(kindAfterTake, 'g', 'in-log escort with event objective keeps kind g');
	assert.equal(stateAfterTake, 'open');
	assert.equal(sessionAfterTake, true, 'Session stays active after accepting escort');
	assert.equal(leaveAllDoneAfterTake, false, 'Leave stays open after accepting escort');
	assert.equal(sessionAfterComplete, false, 'Session stops once escort completes');
	assert.equal(leaveAllDoneAfterComplete, true, 'Leave detects escort completion');
	assert.equal(boxModeAfterComplete, 'goodbye', 'PartyBox offers goodbye once escort completes');
});

test('the Group Finder panel step label and default chat messages follow the client locale across locales', () => {
	const cases = [
		['esES', 'Paso actual: Terremotos', /^Busco grupo para .*Kobold Camp Cleanup.*, ¡susúrrame!$/, '¡Hola! También estoy con {quests}, te he enviado una invitación.'],
		['deDE', 'Aktueller Schritt: Terremotos', /^Suche Gruppe für .*Kobold Camp Cleanup.*, flüstert mir!$/, 'Hallo! Ich bin auch bei {quests}, habe dir eine Einladung geschickt.'],
		['frFR', 'Étape actuelle : Terremotos', /^LFG .*Kobold Camp Cleanup.*, chuchotez-moi !$/, "Salut ! Je fais aussi {quests}, je t'ai envoyé une invitation."],
		['zhCN', '当前步骤：Terremotos', /^求组 .*Kobold Camp Cleanup.*，请密语我！$/, '你好！我也在做 {quests}，已向你发送组队邀请。'],
	];
	for (const [loc, wantStep, wantAnnounce, wantInvite] of cases) {
		const [panelLabel, announced, inviteDefault] = runAddon({
			before: `function GetLocale() return "${loc}" end`,
			stubs: ['stub_world.lua', 'stub_party.lua', 'stub_groupfinder.lua'],
			addons: ['Polestar', { name: `Polestar_${loc}`, files: ['Interface.lua'] }],
			login: true,
			script: `${SETUP}
GetChannelList = function() return 1, "General - Badlands", false end
emit(Polestar.L["Current step: %s"]:format("Terremotos"))
GF.Announce()
emit(said("CHANNEL")[1] or false)
emit(GF.Private.Messages.Default("invite"))
`,
		}).emitted;
		assert.equal(panelLabel, wantStep, `${loc}: step label`);
		assert.match(announced, wantAnnounce, `${loc}: announce message`);
		assert.equal(inviteDefault, wantInvite, `${loc}: invite message default`);
	}
});
