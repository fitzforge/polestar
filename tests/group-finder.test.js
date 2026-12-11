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
-- A searcher with auto-group on, for a quest of our search: expected while the option is on.
heard("Ana", "gA")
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

test('with Same zone only off, auto-group sticks to players within reach (same zone or within 10 levels), while still listing further players', () => {
	const [listedFar, invitedFar, askedFar, acceptedFar, listedGap11, invitedGap11, invitedGap10, invitedSameZone, acceptedSameZone] = run(`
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
-- Level 55 in EPL (other zone, 15 levels apart): NOT auto-grouped, still listed.
g.search("Far-TestRealm", "S|a1b2c3|1423|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
-- Also send a G request and an invite from Far (e.g. an older client): neither acts.
g.whisper("Far-TestRealm", "G|a1b2c3|7")
stub.fire("PARTY_INVITE_REQUEST", "Far-TestRealm")
stub.advance(3)
emit(GF.Found())
emit(#g.invited)
emit(sent("WHISPER", "G") - beforeG)
emit(accepted)
-- Level 51 in EPL (other zone, 11 levels apart): still outside reach.
g.search("Gap11-TestRealm", "S|a1b2c4|1423|||51|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(GF.Found())
emit(#g.invited)
-- Level 50 in EPL (other zone, 10 levels apart): within reach -> auto-invited.
g.search("Gap10-TestRealm", "S|a1b2c5|1423|||50|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(#g.invited)
-- Level 55 in STV (same zone, 15 levels apart): within reach -> auto-invited and expected for accept.
g.search("Near-TestRealm", "S|a1b2c6|1434|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(#g.invited)
stub.fire("PARTY_INVITE_REQUEST", "Near-TestRealm")
stub.advance(3)
emit(accepted)
`);
	assert.deepEqual(listedFar, ['Far-TestRealm'], 'out-of-reach player stays in the list for a manual invite');
	assert.equal(invitedFar, 0, 'out-of-reach player is not auto-invited');
	assert.equal(askedFar, 0, 'out-of-reach player is not asked to invite');
	assert.equal(acceptedFar, 0, 'out-of-reach player invite is not auto-accepted');
	assert.equal(listedGap11.length, 2, '11-level-gap other-zone player stays listed');
	assert.equal(invitedGap11, 0, '11-level-gap other-zone player is not auto-grouped');
	assert.equal(invitedGap10, 1, '10-level-gap other-zone player is auto-grouped');
	assert.equal(invitedSameZone, 2, 'same-zone player with larger level gap is auto-grouped');
	assert.equal(acceptedSameZone, 1, 'same-zone player invite is auto-accepted');
});

test('with Same zone only off, auto-group handles unknown/zero player level gracefully (same zone still works, other zone does not)', () => {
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
stub.advance(3)
emit(#g.invited)
UnitLevel = origUnitLevel
`);
	assert.equal(otherZoneInvited, 0, 'unknown player level does not auto-group across zones');
	assert.equal(sameZoneInvited, 1, 'same zone still auto-groups when level is unknown');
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
-- Same zone: listed and auto-grouped.
g.search("Local-TestRealm", "S|c1b2c4|1434|||42|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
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
	assert.deepEqual(invitedOn, ['Local-TestRealm'], 'only same-zone player is auto-invited');
	assert.equal(acceptedOn, 0, 'other-zone player invite is not auto-accepted');
	assert.deepEqual(foundOff, ['Local-TestRealm', 'Other-TestRealm'], 'toggling off shows other-zone match again');
});

test('auto-group peer-invites side, with Same zone only off: out-of-reach is not asked with G; turning Same zone only on blocks a pending accept', () => {
	const [askedFar, askedGap10, acceptedBlocked, acceptedSameZone] = run(`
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
g.search("Far-TestRealm", "S|a1b2c3|1423|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(sent("WHISPER", "G") - beforeG)
-- Other zone within 10 levels -> asks with G and expects invite.
g.search("Gap10-TestRealm", "S|a1b2c4|1423|||50|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
emit(sent("WHISPER", "G") - beforeG)
-- Turning Same zone only on before their invite lands stops auto-accept.
Polestar.Set("groupFinder.sameZoneOnly", true)
stub.fire("PARTY_INVITE_REQUEST", "Gap10-TestRealm")
stub.advance(1)
emit(accepted)
-- Same-zone peer invite is still accepted with Same zone only on.
g.search("Local-TestRealm", "S|a1b2c5|1434|||55|MAGE|0|gA|e|7:k@3/10")
stub.advance(3)
stub.fire("PARTY_INVITE_REQUEST", "Local-TestRealm")
stub.advance(1)
emit(accepted)
`);
	assert.equal(askedFar, 0, 'out-of-reach player is not asked with G');
	assert.equal(askedGap10, 1, 'within-10-levels other-zone player is asked with G');
	assert.equal(acceptedBlocked, 0, 'enabling Same zone only blocks auto-accept of other-zone invite');
	assert.equal(acceptedSameZone, 1, 'same-zone invite is auto-accepted');
});
