'use strict';
// Which guides use a quest (addon/Polestar/Quests/QuestGuides.lua,
// qol.questGuides): the guides for this character that pick a quest up,
// work it or hand it in, by their first level; another race's guide left
// out; the lines a tooltip gets. Against the real Core, Theme, Quests and UI.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Quests/Quests.xml', 'UI/UI.xml'];
const LATER_TITLE = "Later Zone, the Forgotten Marshes & the Southern Foothills";

const GUIDES = `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("behavior.suggestFrom", "test")
Polestar.RegisterGuide({
	id = "test/later", pack = "test", title = "${LATER_TITLE}", minLevel = 30, maxLevel = 32,
	steps = {
		{ goals = { { t = "kill", target = "Kobold Vermin", npc = 6, quest = 100, oi = 1, count = 5 } } },
		{ goals = { { t = "turnin", quest = 100, title = "Pre-quest" } } },
	},
})
Polestar.RegisterGuide({
	id = "test/early", pack = "test", title = "Early Zone", minLevel = 10, maxLevel = 12,
	steps = {
		{ goals = { { t = "accept", quest = 100, title = "Pre-quest" }, { t = "accept", quest = 200, title = "Other" } } },
	},
})
Polestar.RegisterGuide({
	id = "test/orc", pack = "test", title = "Orc Zone", minLevel = 1, maxLevel = 5, races = { "Orc" },
	steps = { { goals = { { t = "accept", quest = 100, title = "Pre-quest" } } } },
})
`;

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: FILES }],
		script: `${GUIDES}
stub.login()
local QG = Polestar.QuestGuides
QG.BuildNow()
${script}`,
	}).emitted[0];
}

test('For: the guides using a quest, by first level, with what each does; another race\'s guide left out', () => {
	const out = run(`local list = QG.For(100)
local rows = {}
for _, e in ipairs(list) do rows[#rows + 1] = { id = e.guide.id, roles = e.roles } end
emit({ rows = rows, none = #QG.For(999), other = #QG.For(200) })`);
	assert.deepEqual(out.rows, [
		{ id: 'test/early', roles: 1 },
		{ id: 'test/later', roles: 2 + 4 },
	]);
	assert.equal(out.none, 0);
	assert.equal(out.other, 1);
});

test('quest tooltip wraps long guide names and puts their roles underneath (#5276)', () => {
	const out = run(`GameTooltip:SetOwner(UIParent, "ANCHOR_RIGHT")
GameTooltip:SetText("Pre-quest")
local wrapped, add = {}, GameTooltip.AddLine
function GameTooltip:AddLine(text, r, g, b, wrap)
	if wrap then wrapped[#wrapped + 1] = text end
	add(self, text, r, g, b, wrap)
end
local added = QG.AddLines(GameTooltip, 100)
emit({ added = added, lines = GameTooltip.lines, wrapped = wrapped, none = QG.AddLines(GameTooltip, 999) })`);
	assert.equal(out.added, true);
	assert.equal(out.none, false);
	const text = out.lines.join('\n');
	assert.match(text, /Polestar guides/);
	assert.match(text, /Early Zone \(10.12\)\n  picks up/);
	const row = out.lines.findIndex((line) => line.includes(LATER_TITLE));
	assert.match(out.lines[row], /\(30.32\)$/);
	assert.equal(out.lines[row + 1], '  works, hands in');
	assert.ok(out.wrapped.includes(out.lines[row]), 'the long name can wrap without being shortened');
	assert.doesNotMatch(text, /Orc Zone/);
});

test('with the setting off, no lines', () => {
	const out = run(`Polestar.Set("qol.questGuides", false)
GameTooltip:SetOwner(UIParent, "ANCHOR_RIGHT")
emit({ added = QG.AddLines(GameTooltip, 100) })`);
	assert.equal(out.added, false);
});

test('an open guide comes first and is marked; the others follow unmarked', () => {
	const out = run(`local E = Polestar.Engine
E.OpenTab("test/later", true)
local tabs = E.GetTabs()
for i = #tabs, 1, -1 do if tabs[i].guideId == "test/early" then E.CloseTab(i, true) end end
local list = QG.For(100)
GameTooltip:SetOwner(UIParent, "ANCHOR_RIGHT")
GameTooltip:SetText("Pre-quest")
QG.AddLines(GameTooltip, 100)
emit({ first = list[1].guide.id, open = list[1].open, second = list[2].guide.id, lines = GameTooltip.lines })`);
	assert.equal(out.first, 'test/later');
	assert.equal(out.open, true);
	assert.equal(out.second, 'test/early');
	const text = out.lines.join('\n');
	assert.match(text, /\|T[^|]*guides[^|]*\|t Later Zone/);
	assert.doesNotMatch(text, /\|t Early Zone/);
});

test('labels: no levels twice when the title has them; the pack named when two packs share a title; same lines once', () => {
	const out = run(`Polestar.RegisterPack({ addon = "Polestar_Other", id = "other", format = 1, title = "Other Pack", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/el1", pack = "test", title = "6-11 Elwynn Forest", minLevel = 6, maxLevel = 11,
	steps = { { goals = { { t = "accept", quest = 300, title = "Q" } } } } })
Polestar.RegisterGuide({ id = "test/el2", pack = "test", title = "6-11 Elwynn Forest", minLevel = 6, maxLevel = 11,
	steps = { { goals = { { t = "accept", quest = 300, title = "Q" } } } } })
Polestar.RegisterGuide({ id = "other/el", pack = "other", title = "6-11 Elwynn Forest", minLevel = 6, maxLevel = 11,
	steps = { { goals = { { t = "turnin", quest = 300, title = "Q" } } } } })
Polestar.Set("behavior.suggestFrom", "test")
QG.BuildNow()
local labels = {}
for _, e in ipairs(QG.Shown(QG.For(300))) do labels[#labels + 1] = e.label end
emit({ labels = labels, plain = Polestar.UI.GuideLabel({ title = "Early Zone", minLevel = 10, maxLevel = 12 }) })`);
	assert.deepEqual(out.labels, ['6-11 Elwynn Forest · Test', '6-11 Elwynn Forest · Other Pack']);
	assert.match(out.plain, /^Early Zone \(10.12\)$/);
});

// Our guides as shipped: the index (each guide read once, as its source
// writes it, and not at all without a quest) is the one reading every guide
// in full gives, for a character of each side; no guide is left read in.
test('our guides: the index is the one reading every guide in full gives, and leaves no guide read in', () => {
	for (const [faction, race] of [['Horde', 'Orc'], ['Alliance', 'Human']]) {
		const [out] = runAddon({
			stubs: ['stub_world.lua'],
			before: `stub.world.faction, stub.world.race, stub.world.raceName = "${faction}", "${race}", "${race}"`,
			addons: ['Polestar', 'Polestar_Guides'],
			login: true,
			script: `
local QG, G, C = Polestar.QuestGuides, Polestar.Guides, Polestar.Compat
QG.BuildNow()
local player = C.GetPlayerInfo()
local tabs = Polestar.Engine.TabIds()
local stray, want, got = {}, {}, {}
for _, h in ipairs(G.List()) do
	local def = G.Get(h.id)
	if G.StepsDeferred(def) and rawget(def, "steps") ~= nil and not tabs[h.id] then stray[#stray + 1] = h.id end
end
for _, h in ipairs(G.List()) do
	if G.GuideMatches(h, player) then
		local steps, fresh = G.Peek(h.id)
		for _, step in ipairs(steps or {}) do
			if G.Matches(step.only, player) then
				for _, goal in ipairs(step.goals) do
					local q = goal.quest
					if type(q) == "number" and G.Matches(goal.only, player) then
						local bit = goal.t == "accept" and QG.ACCEPT or goal.t == "turnin" and QG.TURNIN or QG.WORK
						local k = q .. " " .. h.id
						local had = want[k] or 0
						if had % (bit * 2) < bit then want[k] = had + bit end
					end
				end
			end
		end
		G.Unpeek(h.id, fresh)
	end
end
local qs = {}
for k in pairs(want) do qs[tonumber(k:match("^%d+"))] = true end
for q in pairs(qs) do
	for _, e in ipairs(QG.For(q) or {}) do got[q .. " " .. e.guide.id] = e.roles end
end
local diff, n = {}, 0
for k, v in pairs(want) do n = n + 1 if got[k] ~= v then diff[#diff + 1] = k end end
for k in pairs(got) do if not want[k] then diff[#diff + 1] = k end end
emit({ n = n, diffs = #diff, diff = table.concat(diff, ", "):sub(1, 300), strays = #stray, stray = table.concat(stray, ", ") })`,
		}).emitted;
		assert.ok(out.n > 100, `${faction}: our guides' quests are indexed (${out.n})`);
		assert.equal(out.diffs, 0, `${faction}: the index differs from reading every guide in full: ${out.diff}`);
		assert.equal(out.strays, 0, `${faction}: guides left read in by the index: ${out.stray}`);
	}
});

test('a quest in many guides shows four of them and "+N more", so the tooltip stays on the screen', () => {
	const out = run(`for i = 1, 5 do
	Polestar.RegisterGuide({ id = "test/many" .. i, pack = "test", title = "Many " .. i, minLevel = 10 + i, maxLevel = 12 + i,
		steps = { { goals = { { t = "accept", quest = 100, title = "Pre-quest" } } } } })
end
QG.BuildNow()
GameTooltip:SetOwner(UIParent, "ANCHOR_RIGHT")
QG.AddLines(GameTooltip, 100)
emit({ lines = GameTooltip.lines, total = #QG.For(100) })`);
	assert.equal(out.total, 7);
	const at = out.lines.indexOf('Polestar guides');
	assert.equal(out.lines.length - at - 1, 4 * 2 + 1, out.lines.join('\n'));
	assert.equal(out.lines[out.lines.length - 1], '+3 more');
});

// The index builds a share of a frame at a time after login. A profession guide's source is a few hundred KB:
// compiling one takes more than the share on its own, so it must be the first source its frame compiles, never
// one on top of other guides' (frames of 9-10 ms a few seconds after login). A source with no quest is not
// compiled at all. The shipped guides, a level 33 Tauren.
test('the build never compiles a guide source with no quest, and a large source is the first its frame compiles', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		before: `local w = stub.world
w.race, w.raceName, w.raceID, w.faction = "Tauren", "Tauren", 6, "Horde"
w.setLevel(33)`,
		addons: ['Polestar', 'Polestar_Guides', 'Polestar_Guides_Horde'],
		script: `
local QG = Polestar.QuestGuides
-- off through the login, so the build below is the first
Polestar.Set("qol.questGuides", false)
stub.login()
Polestar.Set("qol.questGuides", true)
-- The guide sources the index compiles, by frame.
local compiled, frameNo = {}, 0
local load = loadstring
loadstring = function(src, name, ...)
	if debug.traceback():find("Quests/QuestGuides.lua", 1, true) then
		compiled[#compiled + 1] = { id = name, bytes = #src, frame = frameNo,
			wanted = (src:find("quest =", 1, true) or src:find("quest=", 1, true)) ~= nil }
	end
	return load(src, name, ...)
end
-- The frame clock runs with what a frame allocates (1 ms per 256 KB), so the slices are the same on any machine.
QG.Rebuild()
local clock = debugprofilestop
debugprofilestop = function() return collectgarbage("count") / 256 end
collectgarbage("collect"); collectgarbage("stop")
local frames = 0
while not QG.Ready() and frames < 5000 do
	frameNo = frameNo + 1; stub.now = stub.now + 0.016; stub.frameTimers()
	frames = frames + 1
end
collectgarbage("restart")
debugprofilestop = clock
loadstring = load
-- A large source (compiling it alone takes the index's 4 ms: 256 KB and up) is the first its frame compiles.
local crowded, unwanted, large, last = {}, {}, 0, {}
for _, c in ipairs(compiled) do
	if c.bytes >= 256 * 1024 then
		large = large + 1
		if last.frame == c.frame then crowded[#crowded + 1] = { source = c.id, after = last.id } end
	end
	if not c.wanted then unwanted[#unwanted + 1] = c.id end
	last = c
end
emit({ ready = QG.Ready(), frames = frames, compiled = #compiled, large = large, unwanted = unwanted, crowded = crowded })`,
	}).emitted;
	const list = (v) => (Array.isArray(v) ? v : Object.values(v ?? {}));
	assert.equal(out.ready, true, `built after ${out.frames} frames`);
	assert.ok(out.large > 0, `large sources compiled: ${out.large} of ${out.compiled}`);
	assert.deepEqual(list(out.unwanted), [], 'sources with no quest compiled');
	assert.deepEqual(list(out.crowded), [], 'large sources compiled after another in the same frame');
});

test('gossip, greeting and quest detail titles show a larger high-contrast parchment mark and restore cleanly', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_quests.lua', 'stub_questlog.lua'],
		before: `
local ql = stub.questlog
ql.quests[100] = { title = "Pre-quest", level = 10 }
ql.quests[200] = { title = "A Very Long Quest Title That Wraps On Gossip", level = 12 }
ql.quests[999] = { title = "Not In Any Guide", level = 15 }
ql.log = { 100, 200, 999 }`,
		addons: [{ name: 'Polestar', files: FILES }],
		script: `${GUIDES}
stub.login()
local QG, E, ql = Polestar.QuestGuides, Polestar.Engine, stub.questlog
QG.BuildNow()
E.OpenTab("test/later", true)
local tabs = E.GetTabs()
for i = #tabs, 1, -1 do if tabs[i].guideId == "test/early" then E.CloseTab(i, true) end end

-- Gossip: quest 100 is in open guide (sapphire), 200 is only in closed guide (umber), 999 has no mark.
local gossip = ql.gossip({ { 100, level = 10 }, { 200, level = 12 }, { 999, level = 15 } })
local gossipTexts = { gossip[1]:GetText(), gossip[2]:GetText(), gossip[3]:GetText() }

-- Greeting: quest 100 open, 200 closed, 999 none.
local greet = ql.greeting({ 100 }, { 200, 999 })
local greetTexts = { greet[1]:GetText(), greet[2]:GetText(), greet[3]:GetText() }

-- Quest detail (quest giver parchment): 100 marked, 200 marked, 999 unmarked.
local detailOpen = ql.detail(100, false)
local hover = QG.TitleHover()
local hoverShownOpen = hover and hover:IsShown() or false
if hover then stub.RunScript(hover, "OnEnter") end
local hoverTipShown = GameTooltip:IsShown()
local hoverTipLines = {}
for i, l in ipairs(GameTooltip.lines or {}) do hoverTipLines[i] = l end
if hover then stub.RunScript(hover, "OnLeave") end
local hoverTipAfterLeave = GameTooltip:IsShown()

local shownQuests = {}
local origShowQuest = Polestar.UI.Picker.ShowQuest
Polestar.UI.Picker.ShowQuest = function(id) shownQuests[#shownQuests + 1] = id return true end
if hover then stub.RunScript(hover, "OnClick", "LeftButton") end

local detailClosed = ql.detail(200, false)
-- Non-title template leaves QuestInfoTitleHeader untouched.
QuestInfo_Display(QUEST_TEMPLATE_MAP_REWARDS, QuestInfoFrame)
local afterNoTitle = QuestInfoTitleHeader:GetText()
local detailNone = ql.detail(999, false)
local hoverShownNone = hover and hover:IsShown() or false
-- Stone material uses dark-ground accent colour instead of parchment sapphire.
ql.npcQuest = 100
QuestInfo_Display(QUEST_TEMPLATE_DETAIL, QuestInfoFrame, nil, "Stone")
local detailStone = QuestInfoTitleHeader:GetText()
-- Back to parchment quest detail for restore test.
local detailLog = ql.detail(100, true)

-- Turning qol.questGuides off restores every title; turning it back on re-applies.
Polestar.Set("qol.questGuides", false)
local restored = { gossip[1]:GetText(), greet[1]:GetText(), QuestInfoTitleHeader:GetText() }
local hoverShownOff = hover and hover:IsShown() or false
if hover then stub.RunScript(hover, "OnClick", "LeftButton") end
Polestar.Set("qol.questGuides", true)
local reapplied = { gossip[1]:GetText(), greet[1]:GetText(), QuestInfoTitleHeader:GetText() }
local hoverShownOn = hover and hover:IsShown() or false
Polestar.UI.Picker.ShowQuest = origShowQuest

emit({
	gossip = gossipTexts,
	greet = greetTexts,
	detailOpen = detailOpen,
	hoverShownOpen = hoverShownOpen,
	hoverTipShown = hoverTipShown,
	hoverTipLines = hoverTipLines,
	hoverTipAfterLeave = hoverTipAfterLeave,
	shownQuests = shownQuests,
	detailClosed = detailClosed,
	afterNoTitle = afterNoTitle,
	detailNone = detailNone,
	hoverShownNone = hoverShownNone,
	detailStone = detailStone,
	detailLog = detailLog,
	restored = restored,
	hoverShownOff = hoverShownOff,
	reapplied = reapplied,
	hoverShownOn = hoverShownOn,
})`,
	}).emitted;

	const sapphire = /\|T[^|]*guides:16:16:0:0:64:64:0:64:0:64:20:76:173\|t$/;
	const umber = /\|T[^|]*guides:16:16:0:0:64:64:0:64:0:64:73:63:53\|t$/;

	assert.match(out.gossip[0], sapphire, 'open-guide gossip row gets 16px sapphire mark');
	assert.match(out.gossip[1], umber, 'closed-guide long gossip row keeps 16px umber mark without dropping on wrap');
	assert.doesNotMatch(out.gossip[2], /\|T/, 'non-guide gossip row stays unmarked');

	assert.match(out.greet[0], sapphire, 'open-guide greeting row gets 16px sapphire mark');
	assert.match(out.greet[1], umber, 'closed-guide greeting row gets 16px umber mark');
	assert.doesNotMatch(out.greet[2], /\|T/, 'non-guide greeting row stays unmarked');

	assert.match(out.detailOpen, sapphire, 'quest giver detail title gets 16px sapphire mark for open guide');
	assert.equal(out.hoverShownOpen, true, 'detail title hover frame shows for a quest in a guide');
	assert.equal(out.hoverTipShown, true, 'hovering the detail title shows GameTooltip');
	assert.match(out.hoverTipLines.join('\n'), /Polestar guides/, 'detail title tooltip includes Polestar guides');
	assert.match(out.hoverTipLines.join('\n'), /Later Zone/, 'detail title tooltip names the guide');
	assert.equal(out.hoverTipAfterLeave, false, 'leaving the detail title hides the tooltip');
	assert.deepEqual(out.shownQuests, [100], 'clicking the detail title opens Guides for that quest only while enabled');
	assert.match(out.detailClosed, umber, 'quest giver detail title gets 16px umber mark for closed guide');
	assert.equal(out.afterNoTitle, out.detailClosed, 'templates without QuestInfo_ShowTitle leave the title alone');
	assert.doesNotMatch(out.detailNone, /\|T/, 'non-guide quest detail title stays unmarked');
	assert.equal(out.hoverShownNone, false, 'detail title hover frame hides for a quest not in any guide');
	assert.match(out.detailStone, /\|T[^|]*guides:16:16:/, 'stone material still gets 16px mark');
	assert.doesNotMatch(out.detailStone, sapphire, 'stone material uses dark-ground accent colour instead of parchment sapphire');
	assert.match(out.detailLog, sapphire, 'quest log detail title gets 16px sapphire mark');

	assert.doesNotMatch(out.restored[0], /\|T/, 'gossip title restored when setting turns off');
	assert.doesNotMatch(out.restored[1], /\|T/, 'greeting title restored when setting turns off');
	assert.equal(out.restored[2], '[10] Pre-quest', 'detail title restored cleanly, keeping QuestLevels prefix');
	assert.equal(out.hoverShownOff, false, 'detail title hover frame hides when setting turns off');

	assert.match(out.reapplied[0], sapphire, 'gossip mark re-applied when setting turns back on');
	assert.match(out.reapplied[1], sapphire, 'greeting mark re-applied when setting turns back on');
	assert.match(out.reapplied[2], sapphire, 'detail title mark re-applied when setting turns back on');
	assert.equal(out.hoverShownOn, true, 'detail title hover frame shows again when setting turns back on');
});
