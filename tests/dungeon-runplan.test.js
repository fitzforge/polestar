'use strict';
// Dungeons.RunPlan (Dungeons/Pickup.lua): what one run of a dungeon does, and the chains it opens out in the
// world that need an instance again: Blackrock Depths' The Bearer of Bad News is handed in to King Magni
// Bronzebeard, whose The Fate of the Kingdom sends the player back for Emperor Dagran Thaurissan. The
// pick-up guide says it before the run and the hand-in trip's end offers those chains, with the same numbers.
// A world of our own first, then the real pages (needs the built Codex; skipped without it).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon, ADDONS } = require('./helpers/lua');
const { localPacks } = require('./helpers/profile');

// Deep Hold, its entrance in Tirisfal: The Bad News (its boss inside) is handed in to Herald Ul outside; his
// The Fate (another boss inside, handed in inside to the Crown Keeper) needs a second run, and the Crown
// Keeper's The Crown goes with it. The Errand, from Herald Ul too, is done outside; Far Away, its follow-up,
// needs the Other Hold. The Toll, a page quest given inside, is done in the first run.
const WORLD = `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 30, "Scourge", "Undead", "Horde"
w.class, w.className = "WARRIOR", "WARRIOR"
w.addMap(1420, { name = "Tirisfal Glades", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.moveTo(1420, 50, 50)
local KEY, OTHER = "deep-hold", "other-hold"
local function npc(id, name, x, y) return { id = id, name = name, faction = "H", spawns = { { map = 1420, x = x, y = y } } } end
local function inside(id, name, key) return { id = id, name = name, instance = key or KEY, spawns = {} } end
NPCS = {
	[90701] = npc(90701, "Watcher Ka", 40, 40),
	[90702] = npc(90702, "Herald Ul", 60, 60),
	[90703] = npc(90703, "Courier Po", 45, 70),
	[90711] = inside(90711, "Gate Boss"),
	[90712] = inside(90712, "Throne Boss"),
	[90713] = inside(90713, "Crown Keeper"),
	[90714] = inside(90714, "Far Boss", OTHER),
}
local function quest(id, title, giver, ender, objectives, pre, xp)
	return { id = id, title = title, level = 30, minLevel = 25, faction = "H", xp = xp,
		start = { npc = { giver }, object = {}, item = {} }, ["end"] = { npc = { ender }, object = {} },
		objectives = objectives, pre = pre or {}, preAny = {} }
end
local function kill(id) return { { type = "kill", id = id, count = 1, text = NPCS[id].name } } end
QUESTS = {
	[90721] = quest(90721, "The Bad News", 90701, 90702, kill(90711), {}, 1000),
	[90722] = quest(90722, "The Fate", 90702, 90713, kill(90712), { 90721 }, 2000),
	[90723] = quest(90723, "The Crown", 90713, 90713, kill(90713), { 90722 }, 500),
	[90724] = quest(90724, "The Errand", 90702, 90703, {}, { 90721 }, 100),
	[90725] = quest(90725, "Far Away", 90703, 90703, kill(90714), { 90724 }, 800),
	[90726] = quest(90726, "The Toll", 90713, 90713, kill(90712), {}, 300),
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Load = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end
C.FollowUps = function(id)
	local out = {}
	for _, q in pairs(QUESTS) do
		for _, p in ipairs(q.pre) do if p == id then out[#out + 1] = q end end
	end
	table.sort(out, function(a, b) return a.id < b.id end)
	return out
end
local PAGES = {
	[KEY] = { key = KEY, name = "Deep Hold", quests = { { id = 90721, title = "The Bad News", faction = "Horde" }, { id = 90726, title = "The Toll", faction = "Horde" } } },
	[OTHER] = { key = OTHER, name = "Other Hold", quests = {} },
}
local D = Polestar.Dungeons
D.Get = function(key) return PAGES[key] end
D.Quests = function(key) return PAGES[key] and PAGES[key].quests or {} end
PLAN = { take = { { quest = { id = 90721 }, rec = QUESTS[90721] } }, carried = {} }
function describe(rp)
	if not rp then return false end
	local more = {}
	for _, m in ipairs(rp.more) do more[#more + 1] = { m.title, m.quest, m.quests, m.xp, m.runs, m.dungeon, m.finalTitle } end
	return { one = { rp.one.n, rp.one.xp }, more = more }
end
`;

// An empty Lua table comes back as {}.
const list = (x) => (Array.isArray(x) ? x : []);
const run = (script) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: WORLD + script }).emitted;

test('one run: the takes and what is given inside with them; the chains opened outside that need an instance again, with their quests, XP and runs', () => {
	const [rp] = run('emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))');
	assert.deepEqual(rp, {
		one: [2, 1300],
		more: [
			['The Fate', 90722, [90722, 90723], 2500, 1, 'deep-hold', 'The Crown'],
			['Far Away', 90725, [90725], 800, 1, 'other-hold', 'Far Away'],
		],
	});
});

test('runs are counted per chain: handed in outside, a quest the instance gives after it is one more run', () => {
	const [rp] = run(`
QUESTS[90722]["end"].npc = { 90702 }
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))`);
	assert.deepEqual(rp.more[0], ['The Fate', 90722, [90722, 90723], 2500, 2, 'deep-hold', 'The Crown']);
});

test('the errands out in the world before a chain are after the run: a follow-up of theirs in the same dungeon is a second run', () => {
	const [rp] = run(`
QUESTS[90725].objectives = { { type = "kill", id = 90711, count = 1, text = "Gate Boss" } }
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))`);
	assert.deepEqual(rp.more[1], ['Far Away', 90725, [90725], 800, 1, 'deep-hold', 'Far Away']);
});

test('a chain done or in the log already is no more runs; a quest of the other side is none either', () => {
	const [done, other] = run(`
w.complete({ 90722 })
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))
QUESTS[90725].faction = "A"
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))`);
	assert.deepEqual(list(done.more).map((m) => m[1]), [90725], 'The Fate done: Far Away stays');
	assert.deepEqual(list(other.more), [], 'Far Away is the Alliance\'s');
});

test('a quest above the character\'s level still counts: it will be taken by the second run', () => {
	const [rp] = run(`
QUESTS[90722].minLevel = 40
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))`);
	assert.deepEqual(list(rp.more).map((m) => m[1]), [90722, 90725]);
});

test('nothing opened that needs a run: no more runs', () => {
	const [rp] = run(`
QUESTS[90722], QUESTS[90723], QUESTS[90725] = nil, nil, nil
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))`);
	assert.deepEqual(rp.one, [2, 1300]);
	assert.deepEqual(list(rp.more), []);
});

test('a repeatable is no chain: one the game offers again once handed in is left out, its follow-ups with it', () => {
	const [rp] = run(`
QUESTS[90722].repeatable = true
QUESTS[90725].repeatable = true
emit(describe(Polestar.Dungeons.RunPlan("deep-hold", PLAN)))`);
	assert.deepEqual(list(rp.more), []);
});

test('ChainRun: the run of its instance a quest is done in, of the runs its chain needs, from its start whatever is done; the rest of the chain from it', () => {
	const [two, rest, three] = run(`
local D = Polestar.Dungeons
local function cr(id) local r, o, w = D.ChainRun(id); return { r, o, w } end
emit({ cr(90721), cr(90722), cr(90723), cr(90725), cr(90724) })
local _, _, _, rest = D.ChainRun(90722)
emit({ rest.quests, rest.xp })
QUESTS[90722]["end"].npc = { 90702 }
w.complete({ 90721, 90722 })
emit({ cr(90721), cr(90722), cr(90723) })`);
	assert.deepEqual(two, [[1, 2, 'deep-hold'], [2, 2, 'deep-hold'], [2, 2, 'deep-hold'], [1, 1, 'other-hold'], {}],
		'The Bad News in the first run, The Fate and The Crown in the second; Far Away in the Other Hold\'s first; The Errand needs none');
	assert.deepEqual(rest, [[90722, 90723], 2500], 'from The Fate on: it and The Crown, as RunPlan\'s chain');
	assert.deepEqual(three, [[1, 3, 'deep-hold'], [2, 3, 'deep-hold'], [3, 3, 'deep-hold']], 'The Fate handed in outside: The Crown is a third run, done or not');
});

// The real pages at their level.
const skip = !fs.existsSync(path.join(ADDONS, 'Polestar_Codex', 'Polestar_Codex.toc')) && 'the Codex is not built (forge data codex)';

function real(faction, race, level, keys) {
	const packs = localPacks();
	const [out] = runAddon({
		stubs: ['stub_world.lua', ...packs.stubs],
		before: packs.before,
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = ${level}, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
local D = Polestar.Dungeons
D.Load()
local out = {}
for _, key in ipairs(${JSON.stringify(keys).replace('[', '{').replace(/]$/, '}')}) do
	local rp = D.RunPlan(key)
	local more = {}
	for _, m in ipairs(rp and rp.more or {}) do more[#more + 1] = { m.quest, m.final, m.runs, m.dungeon } end
	out[key] = more
end
emit(out)`,
	}).emitted;
	return out;
}

test('the real pages, Alliance at 60: The Fate of the Kingdom after Blackrock Depths, The God Hakkar after Zul\'Farrak in the Sunken Temple; nothing after Gnomeregan', { skip }, () => {
	const out = real('Alliance', 'Human', 60, ['blackrock-depths', 'zulfarrak', 'gnomeregan']);
	assert.ok(out['blackrock-depths'].some((m) => m.join() === [4362, 4363, 1, 'blackrock-depths'].join()), JSON.stringify(out['blackrock-depths']));
	assert.deepEqual(out.zulfarrak, [[3528, 3528, 1, 'sunken-temple']]);
	assert.deepEqual(list(out.gnomeregan), []);
});

test('the real pages, Horde: The Royal Rescue after Blackrock Depths; Hearts of Zeal after Razorfen Kraul in Scarlet Monastery', { skip }, () => {
	const out = real('Horde', 'Orc', 60, ['blackrock-depths', 'razorfen-kraul']);
	assert.ok(out['blackrock-depths'].some((m) => m[0] === 4003 && m[3] === 'blackrock-depths'), JSON.stringify(out['blackrock-depths']));
	assert.deepEqual(out['razorfen-kraul'], [[1113, 1113, 1, 'scarlet-monastery']]);
});

// The whole chain, as the hand-in trip follows it: Uldaman's Amulet of Secrets (its amulet out in the world, handed
// in to Hammertoe Grez after the run) opens six quests in the Badlands and Ironforge before The Lost Tablets of
// Will, whose tablet is inside Uldaman; the trip says "Next run: Tablet of Will in Uldaman", so does the heads-up.
// A quest nothing gives (Blackfathom Deeps' second Amongst the Ruins, 908) is no chain.
test('the real pages: a chain six quests out in the world after a quest handed in after the run (Uldaman, Alliance); none from a quest nothing gives', { skip }, () => {
	const A = real('Alliance', 'Human', 60, ['uldaman']);
	assert.ok(A.uldaman.some((m) => m[0] === 1139 && m[1] === 1139 && m[2] === 1 && m[3] === 'uldaman'), JSON.stringify(A.uldaman));
	const H = real('Horde', 'Orc', 60, ['blackfathom-deeps']);
	assert.ok(!(Array.isArray(H['blackfathom-deeps']) ? H['blackfathom-deeps'] : []).some((m) => m[0] === 908), JSON.stringify(H['blackfathom-deeps']));
});

// The chains of three runs and more (both sides where both have them): Scholomance's Krastinov's Bag of
// Horrors to The Lich, Ras Frostwhisper; Blackrock Depths' Officials to Operation: Death to Angerforge
// (Horde); Blackrock Spire's For The Horde! to the Blood of the Black Dragon Champion (Horde: Rend in the
// second run, Oculus Illusions' Black Dragonspawn Eyes, which only the spire's dragonkin drop, in the third,
// General Drakkisath in the fourth); Dire Maul's Libram of Rapidity (Horde's 7478), given inside once Elven
// Legends is handed in, its Blood of Heroes out in the world. The Alliance's Librams (7483-7485) are
// repeatable in our data: no chain.
test('the real pages, chains of three runs and more: the runs after the first', { skip }, () => {
	const H = real('Horde', 'Orc', 60, ['scholomance', 'blackrock-depths', 'blackrock-spire', 'dire-maul']);
	const A = real('Alliance', 'Human', 60, ['scholomance', 'dire-maul']);
	const has = (list, quest, final, runs) => (Array.isArray(list) ? list : []).some((m) => m[0] === quest && m[1] === final && m[2] === runs);
	assert.ok(has(H.scholomance, 5515, 5466, 3), JSON.stringify(H.scholomance));
	assert.ok(has(A.scholomance, 5515, 5466, 3), JSON.stringify(A.scholomance));
	assert.ok(has(H['blackrock-depths'], 4082, 4132, 2), JSON.stringify(H['blackrock-depths']));
	assert.ok(has(H['blackrock-spire'], 4974, 6602, 3), JSON.stringify(H['blackrock-spire']));
	assert.ok(has(H['dire-maul'], 7478, 7478, 2), JSON.stringify(H['dire-maul']));
	assert.ok(!has(A['dire-maul'], 7483, 7483, 2), JSON.stringify(A['dire-maul']));
});

test('the real pages, ChainRun along a chain of three runs and more: run N of M at each quest', { skip }, () => {
	const at = (faction, race, ids) => runAddon({
		stubs: ['stub_world.lua', ...localPacks().stubs],
		before: localPacks().before,
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
local D = Polestar.Dungeons
D.Load()
local out = {}
for _, id in ipairs({ ${ids.join(', ')} }) do local r, o, w = D.ChainRun(id); out[#out + 1] = { r, o, w } end
local _, _, _, rest = D.ChainRun(4362)
out[#out + 1] = rest and rest.quests or false
emit(out)`,
	}).emitted[0];
	assert.deepEqual(at('Horde', 'Orc', [4081, 4082, 4132]).slice(0, 3), [[1, 3, 'blackrock-depths'], [2, 3, 'blackrock-depths'], [3, 3, 'blackrock-depths']]);
	const A = at('Alliance', 'Human', [5382, 5515, 5384, 5466]);
	assert.deepEqual(A.slice(0, 4), [[1, 4, 'scholomance'], [2, 4, 'scholomance'], [3, 4, 'scholomance'], [4, 4, 'scholomance']]);
	assert.deepEqual(A[4], [4362, 4363], 'The Fate of the Kingdom on: it and The Princess\'s Surprise, the pick-up guide\'s chain');
});

// The pick-up guide's heads-up (Core/KindDungeon.lua's runs model, UI/GuideFrameKindDungeon.lua's "runs" region):
// on the step the guide opens at, what one run does and a line a chain, as the window shows them; nothing on the
// steps after it, nor on a page whose run opens no such chain.
const PLAIN = `
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local function shown()
	local GF = Polestar.UI.GuideFrame
	GF.Render() GF.Layout()
	local f = GF.RegionFrame("runs")
	if not (f and GF.RegionShown("runs")) then return false end
	local lines = {}
	for i = 1, f.psLines or 0 do
		local l = f.Lines[i]
		if l:IsShown() then lines[#lines + 1] = plain(l.Text:GetText()) .. " | " .. plain(l.Fig:GetText()) end
	end
	return { head = f.Head:IsShown() and (plain(f.Head.Text:GetText()) .. " | " .. plain(f.Head.Fig:GetText())) or false, lines = lines }
end
`;
function window(faction, race, key, then) {
	const packs = localPacks();
	return runAddon({
		stubs: ['stub_world.lua', ...packs.stubs],
		before: packs.before,
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
Polestar.Set("ui.shown", true)
local D, E = Polestar.Dungeons, Polestar.Engine
D.Load()
${PLAIN}
D.PickUp("${key}")
stub.advance(0.5)
local rp = E.GetGuide().runPlan
emit({ at = E.GetStepIndex(), window = shown(), more = rp and #rp.more or 0 })
${then || ''}`,
	}).emitted;
}

test('the pick-up guide says before the run what one run does and which chains need another (Blackrock Depths, Alliance)', { skip }, () => {
	const [open, next] = window('Alliance', 'Human', 'blackrock-depths', `
E.Goto(E.GetStepIndex() + 1)
stub.advance(0.5)
emit({ window = shown() })`);
	assert.ok(open.more > 0);
	assert.match(open.window.head, /^One run: \d+ quests \| \d+k XP$/);
	assert.ok(open.window.lines.some((l) => /^“The Princess's Surprise” needs a second run \| \+\d+k XP$/.test(l)), JSON.stringify(open.window.lines));
	assert.ok(open.window.lines.length <= 4, JSON.stringify(open.window.lines));
	assert.equal(next.window, false, 'not on the step after it');
});

test('chains of more runs and of another dungeon say so (Scholomance; Razorfen Kraul, Horde)', { skip }, () => {
	const [scholo] = window('Horde', 'Orc', 'scholomance');
	assert.ok(scholo.window.lines.some((l) => /^“The Lich, Ras Frostwhisper” needs 3 more runs \| \+\d+k XP$/.test(l)), JSON.stringify(scholo.window));
	const [rfk] = window('Horde', 'Orc', 'razorfen-kraul');
	assert.ok(rfk.window.lines.some((l) => /^“Hearts of Zeal” needs a run of Scarlet Monastery \| \+\d+k XP$/.test(l)), JSON.stringify(rfk.window));
});

test('a page whose run opens no chain that needs another run: no heads-up (Gnomeregan)', { skip }, () => {
	const [gnomer] = window('Alliance', 'Human', 'gnomeregan');
	assert.equal(gnomer.more, 0);
	assert.equal(gnomer.window, false);
});

test('the XP figure: whole thousands, hundreds under a thousand, none for 0', () => {
	const [xp] = run(`
local x = Polestar.Dungeons.RunXP
emit({ x(24400), x(950), x(640), x(40), x(0) or false, x(nil) or false })`);
	assert.deepEqual(xp, ['24k', '1k', '600', '100', false, false]);
});

test('the lines and their XP column, without XP data, and a chain of another dungeon needing more than one run', () => {
	const [lines] = run(`
local KD = Polestar.KindDungeon
local function both(a, b) return { a or false, b or false } end
emit({ both(KD.RunHead({ n = 3, xp = 0 })), both(KD.RunHead({ n = 7, xp = 24400 })), KD.RunHead({ n = 0, xp = 0 }) or false,
	both(KD.RunLine({ n = 1, xp = 0, runs = 1 }, "X")), both(KD.RunLine({ n = 2, xp = 0, runs = 3 }, "X")),
	both(KD.RunLine({ n = 1, xp = 0, runs = 1, other = "Y" }, "X")), both(KD.RunLine({ n = 4, xp = 9000, runs = 2, other = "Y" }, "X")),
	KD.RunFacts({ n = 2, xp = 9000 }), KD.RunFacts({ n = 1, xp = 0 }) })`);
	assert.deepEqual(lines, [['One run: 3 quests', false], ['One run: 7 quests', '24k XP'], false,
		['X needs a second run', false], ['X needs 3 more runs', false], ['X needs a run of Y', false], ['X needs 2 runs of Y', '+9k XP'],
		'+2 quests, about 9k XP', '+1 quest']);
});

// Five chains (Blackrock Spire, Alliance, has five): the most XP first, three of them and "2 more chains" with the rest's
// XP together; a chain without XP data has no figure.
test('past four chains the heads-up keeps three, most XP first, and counts the rest', () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/runs", pack = "test", title = "Deep Hold", kind = "dungeon", category = "Dungeons", minLevel = 20, maxLevel = 30,
	steps = { { title = "S", goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride" } } } } })
stub.login()
local chains = {}
for i, xp in ipairs({ 3000, 12000, 0, 8000, 26000 }) do chains[i] = { title = "Q" .. i, n = 1, xp = xp, runs = 1 } end
Polestar.Engine.KindModels.runs = function() return { key = "deep-hold", one = { n = 9, xp = 50000 }, chains = chains } end
Polestar.Set("ui.shown", true)
Polestar.Engine.SetGuide("test/runs")
stub.advance(0.5)
${PLAIN}
emit(shown())` }).emitted;
	assert.equal(out.head, 'One run: 9 quests | 50k XP');
	assert.deepEqual(out.lines, ['“Q5” needs a second run | +26k XP', '“Q2” needs a second run | +12k XP', '“Q4” needs a second run | +8k XP',
		'2 more chains | +3k XP']);
});

// The heads-up and the hand-in trip's choice say the same: for every chain RunPlan gives on the real pages, ChainRun
// at its first quest gives the run after this one and the same runs in all, and the same quests from there.
test('the real pages: ChainRun agrees with RunPlan on every chain (runs, quests)', { skip }, () => {
	for (const [faction, race] of [['Horde', 'Orc'], ['Alliance', 'Human']]) {
		const packs = localPacks();
		const [bad] = runAddon({
			stubs: ['stub_world.lua', ...packs.stubs],
			before: packs.before,
			addons: ['Polestar'],
			login: true,
			script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
local D, C = Polestar.Dungeons, Polestar.Codex
D.Load()
local bad = {}
for _, d in ipairs(D.List()) do
	local rp = D.RunPlan(d.key)
	for _, m in ipairs(rp and rp.more or {}) do
		local run, of, where, rest = D.ChainRun(m.quest)
		local total = m.dungeon == d.key and m.runs + 1 or m.runs
		-- One given inside is never offered on the trip (The Love Potion, taken from Mistress Nagmara in this run and
		-- handed in in the next; Dire Maul's Librams, given in the next; A Crumpled Up Note, an item that drops in this one): its
		-- run is not checked.
		local st = C.Quest(m.quest).start
		local giver = st.npc[1]
		local inside = (giver and C.Npc(giver) and C.Npc(giver).instance == d.key) or (#st.npc == 0 and #st.item > 0)
		local first = m.dungeon == d.key and 2 or 1
		if not ((inside or run == first) and of == total and where == m.dungeon and rest and table.concat(rest.quests, ",") == table.concat(m.quests, ",")) then
			bad[#bad + 1] = d.key .. " " .. m.quest .. ": RunPlan " .. first .. "/" .. total .. " [" .. table.concat(m.quests, ",") .. "], ChainRun " .. tostring(run) .. "/" .. tostring(of) .. " [" .. (rest and table.concat(rest.quests, ",") or "") .. "]"
		end
	end
end
emit(bad)`,
		}).emitted;
		assert.deepEqual(Array.isArray(bad) ? bad : [], [], faction);
	}
});

// The heads-up and the trip agree on an item only the instance gives that the guide never sends the player to loot
// before the quest (Naxxramas' Icebane quests, Frozen Rune: a run after Omarion's Handbook, which drops inside after
// The Dread Citadel's attunement); Gnome Improvement's Moss Agate drops out in the world too: no run on either side.
test('the real pages: the Icebane quests need a second run in the heads-up as on the trip; Gnome Improvement needs none on either', { skip }, () => {
	for (const [faction, race] of [['Horde', 'Orc'], ['Alliance', 'Human']]) {
		const packs = localPacks();
		const [out] = runAddon({
			stubs: ['stub_world.lua', ...packs.stubs],
			before: packs.before,
			addons: ['Polestar'],
			login: true,
			script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
local D = Polestar.Dungeons
D.Load()
local heads = {}
for _, key in ipairs({ "naxxramas", "gnomeregan" }) do
	for _, m in ipairs(D.RunPlan(key).more) do heads[#heads + 1] = m.quest end
end
local trip = {}
for _, id in ipairs({ 9234, 9235, 9236, 9237, 2948, 2950 }) do
	local run, of, where = D.ChainRun(id)
	trip[#trip + 1] = run and (id .. ":" .. run .. "/" .. of .. "@" .. where) or (id .. ":-")
end
emit({ heads = heads, trip = trip })`,
		}).emitted;
		const heads = Array.isArray(out.heads) ? out.heads : [];
		for (const id of [9234, 9235, 9236, 9237]) assert.ok(heads.includes(id), `${faction} heads-up lists ${id}: ${JSON.stringify(heads)}`);
		assert.ok(!heads.includes(2948) && !heads.includes(2950), `${faction}: no Gnome Improvement / Nogg's Ring Redo`);
		const trip = out.trip;
		for (const id of [9234, 9235, 9236, 9237]) assert.ok(trip.includes(`${id}:2/2@naxxramas`), `${faction}: ${JSON.stringify(trip)}`);
		assert.ok(trip.includes('2948:-') && trip.includes('2950:-'), `${faction}: ${JSON.stringify(trip)}`);
	}
});
