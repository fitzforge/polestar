'use strict';
// The hand-in trip after a run (Dungeons/Handin.lua, HandinGuide) with a page quest's work out in the world
// still to do: Corey's Maraudon (the run done; Shadowshard Fragments, Vyletongue Corruption and The Pariah's
// Instructions not finished) had only "Not finished yet" notes at the end. Their work (Dungeons.WorkLeft, the
// pick-up guide's goals) is a step before the turn-in when it is all that is left; with a part only the
// dungeon gives still missing (the Pariah's fourth gem) the note says what is left inside. Nothing unfinished:
// the trip as before. A world of our own first (Desolace, Orgrimmar and Moonglade), then the real pages
// (needs the built Codex; skipped without it).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon, ADDONS } = require('./helpers/lua');
const { localPacks } = require('./helpers/profile');
const { DATA, needs } = require('./helpers/data');

const DESCRIBE = `
function describe(def)
	if not def then return false end
	local out = {}
	for i, s in ipairs(def.steps) do
		local goals = {}
		for _, g in ipairs(s.goals) do
			goals[#goals + 1] = g.t .. ":" .. tostring(g.text or g.quest or "") .. (g.item and (":" .. g.item) or "")
		end
		out[i] = { title = s.title, note = s.note or false, goals = goals }
	end
	return out
end
`;

const WORLD = `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 48, "Orc", "Orc", "Horde"
w.class, w.className = "WARRIOR", "WARRIOR"
w.addMap(1443, { name = "Desolace", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1454, { name = "Orgrimmar", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.addMap(1450, { name = "Moonglade", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
-- After the run: at Maraudon's way in.
w.moveTo(1443, 31, 60.8)
-- Seconds: 4 per map unit within a zone; Desolace and Orgrimmar twenty minutes apart, Moonglade 25 from
-- Desolace, 15 from Orgrimmar.
local Z = { [1443] = "des", [1454] = "org", [1450] = "moon" }
local FAR = { des = { org = 1200, moon = 1500 }, org = { des = 1200, moon = 900 }, moon = { des = 1500, org = 900 } }
Polestar.TravelCost = function(a, b)
	local za, zb = Z[a.map], Z[b.map]
	if not (za and zb) then return nil end
	if za == zb then return 5 + 4 * (math.abs(a.x - b.x) + math.abs(a.y - b.y)) end
	return FAR[za][zb]
end
local INSIDE = "maraudon"
local function npc(id, name, map, x, y) return { id = id, name = name, faction = "H", spawns = { { map = map, x = x, y = y } } } end
local function mob(id, name, map, x, y) return { id = id, name = name, spawns = { { map = map, x = x, y = y } } } end
local function within(id, name) return { id = id, name = name, instance = INSIDE, spawns = {} } end
NPCS = {
	[90101] = npc(90101, "Uthel'nay", 1454, 38.8, 86.2),
	[90102] = npc(90102, "Vark Battlescar", 1443, 23.1, 70.2),
	[13717] = npc(13717, "Centaur Pariah", 1443, 46.1, 86.4),
	[90103] = npc(90103, "Willow", 1443, 62.1, 39.5),
	[11832] = npc(11832, "Keeper Remulos", 1450, 36.1, 41.8),
	[11783] = mob(11783, "Shadowshard Rumbler", 1443, 28.0, 57.0),
	[13742] = mob(13742, "Kolk", 1443, 29.8, 60.3),
	[90104] = mob(90104, "Cave Creeper", 1443, 30.0, 58.0),
	[9563] = npc(9563, "Ragged John", 1450, 60, 60),
	[13739] = within(13739, "Maraudos"),
	[13596] = within(13596, "Rotgrip"),
	[12201] = within(12201, "Princess Theradras"),
}
OBJECTS = {
	[90201] = { id = 90201, name = "Orange Crystal Pool", spawns = { { map = 1443, x = 33.2, y = 65.7 } } },
}
local function drop(id, name, from, chance) return { id = id, name = name, sources = { { type = "drop", npc = from, chance = chance or 60 } } } end
ITEMS = {
	[17756] = drop(17756, "Shadowshard Fragment", 11783),
	[17905] = { id = 17905, name = "Filled Cerulean Vial", sources = { { type = "object", object = 90201, chance = 100 } } },
	[17761] = drop(17761, "Gem of the First Khan", 13742, 100),
	[17764] = { id = 17764, name = "Gem of the Fourth Khan", sources = { { type = "drop", npc = 13739, chance = 100, instance = INSIDE } } },
	[17758] = { id = 17758, name = "Amulet of Union", sources = {} },
	[17684] = drop(17684, "Theradric Crystal Carving", 13596, 100),
	[90301] = { id = 90301, name = "Creeper Silk", sources = { { type = "drop", npc = 90104, chance = 40 }, { type = "drop", npc = 13596, chance = 40, instance = INSIDE } } },
}
ITEMS[17684].sources[1].instance = INSIDE
local function quest(id, title, giver, objectives, how)
	return { id = id, title = title, level = 45, minLevel = 38, faction = "H",
		start = { npc = { giver }, object = {}, item = {} }, ["end"] = { npc = { giver }, object = {} },
		objectives = objectives, pre = {}, preAny = {}, how = how }
end
QUESTS = {
	[7068] = quest(7068, "Shadowshard Fragments", 90101, { { type = "item", id = 17756, count = 10, text = "Shadowshard Fragment" } }),
	[7029] = quest(7029, "Vyletongue Corruption", 90102, { { type = "item", id = 17905, count = 8, text = "Filled Cerulean Vial" } },
		"Use the Coated Cerulean Vial at the orange crystal pool."),
	[7067] = quest(7067, "The Pariah's Instructions", 13717, { { type = "item", id = 17758, count = 1, text = "Amulet of Union", madeFrom = { 17761, 17764 } } }),
	[7028] = quest(7028, "Twisted Evils", 90103, { { type = "item", id = 17684, count = 15, text = "Theradric Crystal Carving" } }),
	[7066] = quest(7066, "Seed of Life", 11832, {}),
	[90401] = quest(90401, "Creeper Silk", 90103, { { type = "item", id = 90301, count = 6, text = "Creeper Silk" } }),
	-- Done before something wears off (the Codex's timed), its event at its ender.
	[4866] = quest(4866, "Mother's Milk", 9563, { { type = "event", count = 1, text = "Milked", map = 1450, x = 60, y = 60 } },
		"Go to Ragged John while the poison is still on you."),
}
QUESTS[4866].timed = true
local function pq(id) return { id = id, title = QUESTS[id].title, faction = "Horde", level = 45, minLevel = 38, chain = {} } end
PAGE = {
	key = INSIDE, name = "Maraudon", map = 2100, minLevel = 40, maxLevel = 49, floor = 30, players = 5,
	zone = 1443, zoneName = "Desolace", entrance = { map = 1443, x = 31, y = 60.8 },
	quests = { pq(7068), pq(7029), pq(7067), pq(7028), pq(7066), pq(90401), pq(4866) },
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Load = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function(id) return OBJECTS[id] end
C.Item = function(id) return ITEMS[id] end
C.Name = function(kind, id)
	local x = (kind == "item" and ITEMS[id]) or (kind == "npc" and NPCS[id]) or (kind == "object" and OBJECTS[id])
	return x and x.name or nil
end
C.FollowUps = function() return {} end
local BY_ID = {}
for _, q in ipairs(PAGE.quests) do BY_ID[q.id] = q end
local D = Polestar.Dungeons
D.Load = function() return true end
D.Get = function(key) return key == PAGE.key and PAGE or nil end
D.List = function() return { PAGE } end
D.ForMap = function(map) return map == PAGE.map and PAGE.key or nil end
D.Find = function(t) return (t == PAGE.name or t == PAGE.key) and PAGE.key or nil end
D.Quests = function(key) return key == PAGE.key and PAGE.quests or {} end
D.Quest = function(key, id) return key == PAGE.key and BY_ID[id] or nil end
D.Bosses = function() return {} end
D.BestAt = function() return 45 end
D.Entrance = function() local e = PAGE.entrance; return e.map, e.x, e.y end
D.Attunements = function() return {} end
D.AttunementState = function(a) return { done = a.done } end
-- A quest in the log with each objective done (true) or not.
function on(id, ...)
	local done, objs = { ... }, {}
	for i, o in ipairs(QUESTS[id].objectives) do
		objs[i] = { text = o.text, type = "item", required = o.count or 1, fulfilled = done[i] and (o.count or 1) or 0 }
	end
	w.onQuest(id, #objs > 0 and objs or nil, QUESTS[id].title)
end
-- The run done: Twisted Evils finished, Seed of Life in the log (a delivery).
on(7028, true)
on(7066)
${DESCRIBE}
`;

const run = (script) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], login: true, script: WORLD + script }).emitted;

const at = (steps, pred) => steps.findIndex(pred);
const has = (s, goal) => s.goals.includes(goal);
const notes = (steps) => steps.flatMap((s) => s.goals.filter((g) => g.startsWith('note:')));

test("after the run, the quests' work out in the world is a step before each turn-in; a part only the dungeon gives is a note", () => {
	const [steps] = run(`
on(7068, false); on(7029, false); on(7067, false)
emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))
`);
	const titles = steps.map((s) => s.title).join(' | ');
	const shards = at(steps, (s) => s.title === 'Shadowshard Fragments');
	const vials = at(steps, (s) => s.title === 'Vyletongue Corruption');
	assert.ok(shards >= 0 && has(steps[shards], 'collect:7068:17756'), titles);
	assert.ok(vials >= 0 && has(steps[vials], 'collect:7029:17905'), titles);
	assert.ok(shards < at(steps, (s) => has(s, 'turnin:7068')), titles);
	assert.ok(vials < at(steps, (s) => has(s, 'turnin:7029')), titles);
	assert.equal(steps[vials].note, 'Use the Coated Cerulean Vial at the orange crystal pool.', "the Codex's how on the step");
	// The work by the way in before the far turn-ins.
	const far = Math.min(at(steps, (s) => has(s, 'turnin:7066')), at(steps, (s) => has(s, 'turnin:7068')));
	assert.ok(shards < far && vials < far, titles);
	assert.equal(at(steps, (s) => s.title === "The Pariah's Instructions"), -1, 'its fourth gem is inside: no trip for the first');
	assert.equal(at(steps, (s) => has(s, 'turnin:7067')), -1);
	assert.deepEqual(notes(steps), ['note:Not finished yet: “The Pariah\'s Instructions”. Gem of the Fourth Khan: inside Maraudon.']);
});

test('with the inside gem in the bags, The Pariah\'s Instructions is led to the gem outside, then to the Centaur Pariah', () => {
	const [steps] = run(`
on(7067, false)
w.addItem(17764, 1)
emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))
`);
	const titles = steps.map((s) => s.title).join(' | ');
	const gem = at(steps, (s) => s.title === "The Pariah's Instructions");
	assert.ok(gem >= 0, titles);
	assert.deepEqual(steps[gem].goals.filter((g) => g.startsWith('collect')), ['collect::17761'], 'the gem in the bags is not asked for');
	assert.ok(gem < at(steps, (s) => s.title === 'Centaur Pariah' && has(s, 'turnin:7067')), titles);
	assert.deepEqual(notes(steps), []);
});

test('an objective the run gives too (sources inside and out) is no trip: "Not finished yet" says what it still needs', () => {
	const [steps] = run(`
w.onQuest(90401, { { text = "Creeper Silk", type = "item", required = 6, fulfilled = 2 } }, "Creeper Silk")
emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))
`);
	assert.equal(at(steps, (s) => s.title === 'Creeper Silk'), -1);
	assert.equal(at(steps, (s) => has(s, 'turnin:90401')), -1);
	assert.deepEqual(notes(steps), ['note:Not finished yet: “Creeper Silk”. Still to do: 4 Creeper Silk']);
});

test("a quest done before something wears off (Mother's Milk's poison) is led first, its how on the step; once done it waits its turn", () => {
	const [poisoned, milked] = run(`
on(4866, false)
emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))
on(4866, true)
stub.advance(1)
emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))
`);
	assert.deepEqual(poisoned.slice(0, 2), [
		{ title: 'Milked', note: 'Go to Ragged John while the poison is still on you.', goals: ['kill:4866'] },
		{ title: 'Ragged John', note: false, goals: ['turnin:4866'] },
	], poisoned.map((s) => s.title).join(' | '));
	assert.equal(milked[0].title, 'Willow', 'milked: Willow by the way in first');
});

// #4377 (imp): Rot and Regret's Woodwyrd is put out with the Vial of Earth Song Water the run gave, but the
// trip's step for its "Woodwyrd extinguished" line named no item, as for a kill. A placed event the Codex says is
// done with an item (its useItem) is a use of that item at its place, read by its line; one without stays as it was.
test("a placed event done with an item (Rot and Regret's vial on Woodwyrd) is a use of that item; a follow-up's too", () => {
	const [own, follow] = run(`
ITEMS[90302] = { id = 90302, name = "Vial of Earth Song Water", sources = { { type = "object", object = 90201, chance = 100, instance = INSIDE } } }
QUESTS[90402] = quest(90402, "Rot and Ruin", 90103, { { type = "item", id = 90302, count = 1, text = "Vial of Earth Song Water" },
	{ type = "event", count = 1, text = "Treant extinguished", map = 1443, x = 62.5, y = 40, useItem = 90302 } })
table.insert(PAGE.quests, pq(90402))
BY_ID[90402] = PAGE.quests[#PAGE.quests]
on(90402, true, false)
local def = Polestar.Dungeons.HandinGuide("maraudon")
local out = {}
for _, s in ipairs(def.steps) do
	for _, g in ipairs(s.goals) do
		if g.quest == 90402 and g.t ~= "turnin" then out[#out + 1] = { s.title, g.t, g.item or false, g.itemName or false, g.logLine or false } end
	end
end
emit(out)
stub.world.abandon(90402)
QUESTS[90613] = quest(90613, "Council at the Pool", 90103, { { type = "event", count = 1, text = "Pool cleansed", map = 1443, x = 60, y = 42, useItem = 90302 } })
QUESTS[90613].pre = { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90613] } or {} end
local t = {}
for _, s in ipairs(describe(Polestar.Dungeons.HandinGuide("maraudon"))) do t[#t + 1] = s.title .. ": " .. table.concat(s.goals, " ") end
emit(t)
`);
	assert.deepEqual(own, [['Treant extinguished', 'use', 90302, 'Vial of Earth Song Water', true]]);
	assert.ok(follow.includes('Council at the Pool: use:90613:90302'), follow.join(' | '));
});

// A follow-up the trip accepts after the run whose objectives only the dungeon gives needs another run: its accept
// says so. One with its work out in the world gets no such note.
const ACCEPT_NOTES = `
function acceptNotes(def)
	local out = {}
	for _, s in ipairs(def and def.steps or {}) do
		for _, g in ipairs(s.goals) do if g.t == "accept" then out[#out + 1] = { g.quest, g.note or false } end end
	end
	return out
end
QUESTS[90501] = quest(90501, "Twisted Again", 90103, { { type = "item", id = 17684, count = 5, text = "Theradric Crystal Carving" } })
QUESTS[90502] = quest(90502, "Shards Again", 90103, { { type = "item", id = 17756, count = 5, text = "Shadowshard Fragment" } })
QUESTS[90501].pre, QUESTS[90502].pre = { 7028 }, { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90501], QUESTS[90502] } or {} end
`;

test('a follow-up taken after the run that needs another run says what is inside where; one done outside says nothing', () => {
	const [accepts] = run(`${ACCEPT_NOTES}
emit(acceptNotes(Polestar.Dungeons.HandinGuide("maraudon")))
`);
	assert.deepEqual(accepts, [[90501, 'Next run: Theradric Crystal Carving in Maraudon.'], [90502, false]]);
});

test('a follow-up handed in on the trip opens the next at its ender; one whose ender is only inside says so on its accept', () => {
	const [accepts, titles] = run(`${ACCEPT_NOTES}
QUESTS[90601] = quest(90601, "Willow's Word", 90103, {})
QUESTS[90602] = quest(90602, "Willow's Next", 90103, {})
QUESTS[90601].pre, QUESTS[90602].pre = { 7028 }, { 90601 }
QUESTS[90602]["end"] = { npc = { 13596 }, object = {} }
Polestar.Codex.FollowUps = function(id)
	return (id == 7028 and { QUESTS[90601] }) or (id == 90601 and { QUESTS[90602] }) or {}
end
local def = Polestar.Dungeons.HandinGuide("maraudon")
emit(acceptNotes(def))
emit(describe(def)[1])
`);
	assert.deepEqual(accepts, [[90601, false], [90602, 'Next run: Rotgrip in Maraudon.']]);
	assert.deepEqual(titles, { title: 'Willow', note: false, goals: ['turnin:7028', 'accept:90601', 'turnin:90601', 'accept:90602'] });
});

test('a follow-up whose turn-in is a long detour is only taken, its accept saying where it goes; one on the way is handed in', () => {
	const [accepts, titles] = run(`${ACCEPT_NOTES}
QUESTS[90603] = quest(90603, "Word to Uthel'nay", 90103, {})
QUESTS[90603]["end"] = { npc = { 90101 }, object = {} }
QUESTS[90604] = quest(90604, "Word to Remulos", 90103, {})
QUESTS[90604]["end"] = { npc = { 11832 }, object = {} }
QUESTS[90605] = quest(90605, "Uthel'nay's Reply", 90101, {})
QUESTS[90603].pre, QUESTS[90604].pre, QUESTS[90605].pre = { 7028 }, { 7028 }, { 90603 }
Polestar.Codex.FollowUps = function(id)
	return (id == 7028 and { QUESTS[90603], QUESTS[90604] }) or (id == 90603 and { QUESTS[90605] }) or {}
end
local def = Polestar.Dungeons.HandinGuide("maraudon")
emit(acceptNotes(def))
local t = {}
for _, s in ipairs(describe(def)) do t[#t + 1] = s.title .. ": " .. table.concat(s.goals, " ") end
emit(t)
`);
	// Orgrimmar is 20 minutes from Desolace and no other stop of the trip; Moonglade is where Seed of Life goes anyway.
	assert.deepEqual(accepts, [
		[90603, "Hand it in to Uthel'nay, Orgrimmar. Leads to “Uthel'nay's Reply”."],
		[90604, false],
	]);
	assert.deepEqual(titles, ['Willow: turnin:7028 accept:90603 accept:90604', 'Keeper Remulos: turnin:7066 turnin:90604']);
});

// The trip has no fixed end: one follow-up whose turn-in is over the detour going on with the trip, but not on its
// own way, is led there as the trip's last stop; a second such one is only taken. Desolace is 4 s a map unit here.
const FAR_DESOLACE = `${ACCEPT_NOTES}
stub.world.abandon(7066)
NPCS[90110] = npc(90110, "Far Herder", 1443, 30, 80)
NPCS[90111] = npc(90111, "Far Walker", 1443, 95, 10)
QUESTS[90611] = quest(90611, "Word to the Herder", 90103, {})
QUESTS[90611]["end"] = { npc = { 90110 }, object = {} }
QUESTS[90612] = quest(90612, "Word to the Walker", 90103, {})
QUESTS[90612]["end"] = { npc = { 90111 }, object = {} }
QUESTS[90611].pre, QUESTS[90612].pre = { 7028 }, { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90611], QUESTS[90612] } or {} end
function trip()
	local def = Polestar.Dungeons.HandinGuide("maraudon")
	local t = {}
	for _, s in ipairs(describe(def)) do t[#t + 1] = s.title .. ": " .. table.concat(s.goals, " ") end
	return { acceptNotes(def), t }
end
`;

test('one follow-up over the detour may be the trip\'s last stop when its own way is within it; a second is only taken', () => {
	const [[accepts, titles]] = run(`${FAR_DESOLACE}
emit(trip())
`);
	// Willow to the Herder: 295 s, and 290 s back; to the Walker: 255 s, and 250 s back.
	assert.deepEqual(accepts, [[90611, false], [90612, 'Hand it in to Far Walker, Desolace.']]);
	assert.deepEqual(titles, ['Willow: turnin:7028 accept:90611 accept:90612', 'Far Herder: turnin:90611']);
});

test("a follow-up's talks and placed events are done on the way to its turn-in", () => {
	const [[accepts, titles]] = run(`${FAR_DESOLACE}
QUESTS[90613] = quest(90613, "Council at the Pool", 90103, { { type = "event", count = 1, text = "Council held", map = 1443, x = 60, y = 42 } })
QUESTS[90613].pre = { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90613] } or {} end
emit(trip())
`);
	assert.deepEqual(accepts, [[90613, false]]);
	assert.deepEqual(titles, ['Willow: turnin:7028 accept:90613', 'Council at the Pool: kill:90613', 'Willow: turnin:90613']);
});

test('a stop that only gives a quest the NPC before also gives (one NPC placed twice) joins that step; another giver next door does not', () => {
	const [[, titles]] = run(`${FAR_DESOLACE}
NPCS[90120] = npc(90120, "Willow", 1443, 62.2, 39.5)
NPCS[90121] = npc(90121, "Ash", 1443, 62.3, 39.5)
local shards = { { type = "item", id = 17756, count = 5, text = "Shadowshard Fragment" } }
QUESTS[90620] = quest(90620, "Word From the Twin", 90120, shards)
QUESTS[90620].start.npc = { 90120, 90103 }
-- As with Deliana, the planner takes the quest from the other placement, not from the NPC the turn-in is at.
local questEnd = Polestar.Lookup.QuestEnd
Polestar.Lookup.QuestEnd = function(ends, ...)
	if ends == QUESTS[90620].start then
		local s = NPCS[90120].spawns[1]
		return { npc = 90120, name = "Willow", spawn = { map = s.map, x = s.x, y = s.y } }
	end
	return questEnd(ends, ...)
end
QUESTS[90621] = quest(90621, "Word From Ash", 90121, shards)
QUESTS[90620].pre, QUESTS[90621].pre = { 7028 }, { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90620], QUESTS[90621] } or {} end
emit(trip())
`);
	// Desolace is 20 yards a map unit here: the second Willow 2 yards from the first, Ash 4.
	assert.deepEqual(titles, ['Willow: turnin:7028 accept:90620', 'Ash: accept:90621']);
});

test('a stop that only gives a quest from an NPC by the same name 2 yards off (one character under two ids, Mokvar) joins the step before', () => {
	const [[, titles]] = run(`${FAR_DESOLACE}
NPCS[90122] = npc(90122, "Willow", 1443, 62.2, 39.5)
local shards = { { type = "item", id = 17756, count = 5, text = "Shadowshard Fragment" } }
QUESTS[90622] = quest(90622, "Word From the Other Willow", 90122, shards)
QUESTS[90622].pre = { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90622] } or {} end
emit(trip())
`);
	assert.deepEqual(titles, ['Willow: turnin:7028 accept:90622']);
});

test("a follow-up's way off the trip counts the planner's Hearthstone or teleport (Nav.EstimateTravel's later)", () => {
	const [[accepts, titles]] = run(`${FAR_DESOLACE}
QUESTS[90614] = quest(90614, "Word to Uthel'nay", 90103, {})
QUESTS[90614]["end"] = { npc = { 90101 }, object = {} }
QUESTS[90614].pre = { 7028 }
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90614] } or {} end
-- A hearth bound in Orgrimmar: from anywhere, 30 s there; without it the fixture's 20 minutes.
Polestar.Nav.EstimateTravel = function(a, b, _, noHearth, _, later)
	if later and not noHearth and b and b.map == 1454 then return 30 end
	return Polestar.TravelCost(a, b)
end
emit(trip())
`);
	assert.deepEqual(accepts, [[90614, false]]);
	assert.deepEqual(titles, ['Willow: turnin:7028 accept:90614', "Uthel'nay: turnin:90614"]);
});

// The stop that offers a quest done in another run (Twisted Again: its carvings inside Maraudon) asks what to do
// with the chain before its accept: pick it up for the next run, or be done with the dungeon (a skip, undone by
// Unskip it). The trip's guide is the "handin" kind; its region "nextrun" covers the accept until a choice is made.
const CHOICE = `${ACCEPT_NOTES}
Polestar.Set("ui.shown", true)
local E, GF, KD = Polestar.Engine, Polestar.UI.GuideFrame, Polestar.KindDungeon
local function plain(t) return (tostring(t or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
assert(Polestar.Dungeons.HandIn("maraudon"))
stub.advance(0.5)
function card()
	GF.Render() GF.Layout()
	local f, shown = GF.RegionFrame("nextrun"), GF.RegionShown("nextrun")
	local rows = {}
	for _, r in ipairs(GF.rows) do
		if r:IsShown() and r.psGoal then rows[#rows + 1] = r.psGoal.t .. ":" .. tostring(r.psGoal.quest) end
	end
	local out = { kind = E.GuideKind(), step = E.GetStepIndex(), shown = shown, rows = rows }
	if shown then
		out.head = f.Head:IsShown() and plain(f.Head.Text:GetText()) or false
		local lines, left = {}, {}
		for i = 1, f.psLines or 0 do lines[i] = plain(f.Lines[i]:GetText()) end
		out.lines = #lines > 0 and lines or false
		out.pick = f.Pick:IsShown() and { plain(f.Pick.Text:GetText()), f.Pick.Sub:IsShown() and plain(f.Pick.Sub:GetText()) or false } or false
		out.done = f.Done:IsShown() and plain(f.Done.Text:GetText()) or false
		for _, r in ipairs(f.Left) do if r:IsShown() then left[#left + 1] = plain(r.Text:GetText()) end end
		out.left = #left > 0 and left or false
	end
	return out
end
function click(b) b:GetScript("OnClick")(b) stub.advance(0.2) end
`;

const UNDECIDED = {
	kind: 'handin', step: 1, shown: true, rows: ['turnin:7028', 'accept:90502'],
	head: 'This chain continues in another run',
	lines: ['“Twisted Again” is done inside Maraudon.'],
	pick: ['Pick it up for my next run', '+1 quest'],
	done: "I'm done with this dungeon",
	left: false,
};

test('the stop offering a quest for another run asks: pick it up for the next run, its accept shown again, kept over a rebuild', () => {
	const [before, picked, rebuilt, taken] = run(`${CHOICE}
emit(card())
click(GF.RegionFrame("nextrun").Pick)
emit(card())
assert(Polestar.Dungeons.HandIn("maraudon"))
stub.advance(0.5)
emit(card())
stub.world.onQuest(90501, nil, "Twisted Again")
stub.advance(0.5)
emit({ picks = Polestar.CharState().nextRunPicks, model = E.KindModel("nextrun", { index = 1, goals = {} }) ~= nil })
`);
	assert.deepEqual(before, UNDECIDED, 'undecided: the choice stands for the accept of Twisted Again');
	assert.deepEqual(picked, { kind: 'handin', step: 1, shown: false, rows: ['turnin:7028', 'accept:90501', 'accept:90502'] });
	assert.deepEqual(rebuilt, picked, 'the pick is the character\'s: the rebuilt trip keeps it');
	assert.deepEqual(taken, { picks: { 90501: true }, model: false });
});

test("I'm done with this dungeon leaves the chain out, one line with Unskip it, no skip banner; Unskip it brings the choice back", () => {
	const [done, back, other] = run(`${CHOICE}
click(GF.RegionFrame("nextrun").Done)
local d = card()
d.skipped = E.IsQuestSkipped(90501)
d.banner = GF.BannerNotice() or false
emit(d)
local f = GF.RegionFrame("nextrun")
f.Left[1].Link:GetScript("OnClick")(f.Left[1].Link)
stub.advance(0.2)
emit(card())
-- Any other skip of a quest keeps the banner's undo.
E.SkipQuest(90502)
stub.advance(0.2)
emit({ banner = GF.BannerNotice() or false })
`);
	assert.deepEqual(done, { kind: 'handin', step: 1, shown: true, rows: ['turnin:7028', 'accept:90502'], head: false, lines: false,
		pick: false, done: false, left: ['Left out: “Twisted Again”'], skipped: true, banner: false });
	assert.deepEqual(back, UNDECIDED);
	assert.deepEqual(other, { banner: 'questSkip' });
});

test('a trip whose follow-ups need no other run has no choice; nor has a repeatable one that does, its note kept', () => {
	const [none, repeatable] = run(`${CHOICE}
local function look()
	assert(Polestar.Dungeons.HandIn("maraudon"))
	stub.advance(0.5)
	local c = card()
	local any = false
	for _, s in ipairs(E.GetGuide().steps) do if s.nextRun then any = true end end
	return { shown = c.shown, any = any, rows = c.rows }
end
local carvings = QUESTS[90501].objectives
QUESTS[90501].objectives = {}
emit(look())
QUESTS[90501].objectives, QUESTS[90501].repeatable = carvings, true
local r = look()
r.note = acceptNotes(E.GetGuide())[1][2]
emit(r)
`);
	// With nothing to do, Twisted Again is handed in at Willow too.
	assert.deepEqual(none, { shown: false, any: false, rows: ['turnin:7028', 'accept:90501', 'accept:90502', 'turnin:90501'] });
	assert.deepEqual(repeatable, { shown: false, any: false, rows: ['turnin:7028', 'accept:90501', 'accept:90502'],
		note: 'Next run: Theradric Crystal Carving in Maraudon.' });
});

// The trip before outside work was led (origin/next 59369be43f), for this world with nothing unfinished.
const TODAY = [
	{ title: 'Willow', note: false, goals: ['turnin:7028'] },
	{ title: 'Keeper Remulos', note: false, goals: ['turnin:7066'] },
];

test('nothing unfinished: the trip as before', () => {
	const [steps] = run(`emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))`);
	assert.deepEqual(steps, TODAY);
});

// The real Maraudon page (Corey's report): the run's quests done, the three quests with work outside not.
const skip = !fs.existsSync(path.join(ADDONS, 'Polestar_Codex', 'Polestar_Codex.toc')) && 'the Codex is not built (forge data codex)';

function corey(faction, race, unfinished) {
	const H = faction === 'Horde';
	const packs = localPacks();
	const [out] = runAddon({
		stubs: ['stub_world.lua', ...packs.stubs],
		before: packs.before,
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 48, "${race}", "${race}", "${faction}"
w.class, w.className = "WARRIOR", "WARRIOR"
local D, C = Polestar.Dungeons, Polestar.Codex
D.Load()
Polestar.Compat.MapToWorld = function(m, x, y) return 0, (x or 0) * 10, (y or 0) * 10 end
w.complete({ 92914, 96010, 96018, 93016, 93394, 93341, 93594 })
local function on(id, fin)
	local r = C.Quest(id)
	local objs = {}
	for i, o in ipairs(r.objectives or {}) do
		local f = fin == true or (type(fin) == "table" and fin[i])
		objs[i] = { required = o.count or 1, fulfilled = f and (o.count or 1) or 0, text = o.text }
	end
	w.onQuest(id, #objs > 0 and objs or nil, r.title)
end
on(7028, true); on(${H ? 7064 : 7065}, true); on(93404, { true, false }); ${H ? 'on(96776, true);' : ''} on(7066, true)
${unfinished ? `on(${H ? 7068 : 7070}, false); on(${H ? 7029 : 7041}, { true, false }); on(7067, false)` : ''}
w.moveTo(1443, 31, 60.8)
${DESCRIBE}
emit(describe(D.HandinGuide("maraudon")))`,
	}).emitted;
	return out;
}

// The trips before outside work was led (origin/next 59369be43f), Corey's state without the three quests; but for
// Agamaggan's Blood (93604), which Kog'thug gives once Passing the Blame, a follow-up this trip hands in, is in:
// the trip now offers the follow-ups of the follow-ups it hands in; and Woodwyrd extinguished is a use of the Vial
// of Earth Song Water (#4377).
const step = (title, ...goals) => ({ title, note: false, goals });
const COREY_TODAY = {
	Horde: [step('Selendra', 'turnin:7064'), step('Woodwyrd extinguished', 'use:93404:258296'), step('Woodwyrd', 'turnin:93404', 'accept:93601'),
		step("Kog'thug the Brave", 'turnin:93601', 'accept:93604'), step('Willow', 'turnin:7028'), step('Keeper Remulos', 'turnin:7066'),
		step('Olana Brighthoof', 'turnin:96776')],
	Alliance: [step('Keeper Marandis', 'turnin:7065'), step('Woodwyrd extinguished', 'use:93404:258296'), step('Woodwyrd', 'turnin:93404', 'accept:93601'),
		step("Kog'thug the Brave", 'turnin:93601', 'accept:93604'), step('Willow', 'turnin:7028'), step('Keeper Remulos', 'turnin:7066')],
};

for (const [faction, race, shard, vial] of [['Horde', 'Orc', 7068, 7029], ['Alliance', 'Human', 7070, 7041]]) {
	test(`Corey's Maraudon after the run (${faction}): Shadowshard Fragments and Vyletongue Corruption led before their turn-ins, the Pariah's inside gems a note`, { skip }, () => {
		const steps = corey(faction, race, true);
		const titles = steps.map((s) => s.title).join(' | ');
		const shards = at(steps, (s) => s.title === 'Shadowshard Fragments');
		const vials = at(steps, (s) => s.title === 'Vyletongue Corruption');
		assert.ok(shards >= 0 && steps[shards].goals.some((g) => g.startsWith(`collect:${shard}:`)), titles);
		assert.ok(vials >= 0 && steps[vials].goals.some((g) => g.startsWith(`collect:${vial}:`)), titles);
		assert.ok(shards < at(steps, (s) => has(s, `turnin:${shard}`)), titles);
		assert.ok(vials < at(steps, (s) => has(s, `turnin:${vial}`)), titles);
		assert.equal(at(steps, (s) => has(s, 'turnin:7067')), -1);
		const pariah = notes(steps).filter((n) => n.includes("The Pariah's Instructions"));
		assert.equal(pariah.length, 1, notes(steps).join(' | '));
		assert.match(pariah[0], /Gem of the Fourth Khan.*Gem of the Fifth Khan: inside Maraudon\.$/);
		assert.ok(!notes(steps).some((n) => /Shadowshard|Vyletongue/.test(n)), notes(steps).join(' | '));
	});

	test(`Corey's Maraudon with nothing unfinished (${faction}): the trip as before`, { skip }, () => {
		assert.deepEqual(corey(faction, race, false), COREY_TODAY[faction]);
	});
}

// A real page's hand-in trip from its way in: `log` the quests in the log, "123" with nothing done, "123!" finished;
// `setup` more Lua before the trip is built (a hearth bound). The stub world has every map's frame (the live one
// where it differs, else Era's), so travel crosses the real distances and seas.
const tripSkip = skip || needs('map-frames.json', 'zones.json');
function maps() {
	const frames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const zones = JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'));
	return Object.entries({ ...frames.era, ...frames.forever })
		.map(([id, f]) => {
			const z = zones[id] || {};
			return `w.addMap(${id}, { name = ${JSON.stringify(z.name || '')}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom}, parent = ${z.parent || 0}, mapType = ${z.type || 3} })`;
		})
		.join('\n');
}
function trip(faction, race, key, log, accepts, setup = '') {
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
local D, C = Polestar.Dungeons, Polestar.Codex
D.Load()
${maps()}
${setup}
for tok in string.gmatch(${JSON.stringify(log.join(','))}, "[^,]+") do
	local id, fin = tonumber(tok:match("^%d+")), tok:sub(-1) == "!"
	local r = C.Quest(id)
	local objs = {}
	for i, o in ipairs(r.objectives or {}) do objs[i] = { required = o.count or 1, fulfilled = fin and (o.count or 1) or 0, text = o.text } end
	w.onQuest(id, #objs > 0 and objs or nil, r.title)
end
local e = D.Get("${key}").entrance
w.moveTo(e.map, e.x, e.y)
${DESCRIBE}
local def = D.HandinGuide("${key}")
local notes = {}
for _, s in ipairs(def and def.steps or {}) do
	for _, g in ipairs(s.goals) do if g.t == "accept" then notes[#notes + 1] = { g.quest, g.note or false } end end
end
emit(${accepts ? 'notes' : 'describe(def)'})`,
	}).emitted;
	return out;
}

// Mother's Milk (4866): after the run, still poisoned, the trip went to Kargath (Horde) or Kibler and Helendis
// Riverhorn (Alliance) and said "Not finished yet": Ragged John first now, saying the poison must still be on.
// Its place comes from forever-db/corrections (a data build, then the Codex): a Codex built from older data has none.
const codexDir = path.join(ADDONS, 'Polestar_Codex');
const milkSkip = tripSkip || (!fs.readdirSync(codexDir).some((f) => /^Quests\d*\.lua$/.test(f) && fs.readFileSync(path.join(codexDir, f), 'utf8').includes('e,1,Milked;p1428'))
	&& 'the Codex predates the Mother\'s Milk place (forge data build, then forge data codex)');
for (const [faction, race, done] of [['Horde', 'Orc', ['4724!', '4729!']], ['Alliance', 'Human', ['4701!', '4729!']]]) {
	test(`Mother's Milk after Blackrock Spire (${faction}): Ragged John first, while the poison is on`, { skip: milkSkip }, () => {
		const steps = trip(faction, race, 'blackrock-spire', ['4866', ...done]);
		const titles = steps.map((s) => s.title).join(' | ');
		assert.equal(steps[0].title, 'Milked', titles);
		assert.match(steps[0].note, /poison is still on you/);
		assert.deepEqual([steps[1].title, steps[1].goals[0]], ['Ragged John', 'turnin:4866'], titles);
		assert.ok(!notes(steps).some((n) => n.includes("Mother's Milk")), notes(steps).join(' | '));
	});
}

// The Love Potion (4201, Blackrock Depths): Gromsblood is a herb (sources inside and out), so the trip leads none of
// it; its note says what is still needed.
test('The Love Potion after Blackrock Depths: "Not finished yet" names what it still needs', { skip: tripSkip }, () => {
	const steps = trip('Horde', 'Orc', 'blackrock-depths', ['4201', '4123!']);
	const love = notes(steps).filter((n) => n.includes('The Love Potion'));
	assert.equal(love.length, 1, notes(steps).join(' | '));
	assert.match(love[0], /^note:Not finished yet: “The Love Potion”\. Still to do: .*\d+ Gromsblood/);
});

// Two runs (a quest the trip takes after the run that needs a run again): The Fate of the Kingdom after The Bearer of
// Bad News in Blackrock Depths; Hearts of Zeal, opened on Razorfen Kraul's Horde trip, in Scarlet Monastery.
// The Royal Rescue (4003), Blackrock Depths' Horde trip: offered after 4002, which the trip itself hands in at Thrall.
// Necklace Recovery, Take 2 (2284), Uldaman's Horde trip: no objectives, its ender (Remains of a Paladin) inside.
for (const [faction, race, key, log, id, re] of [
	['Alliance', 'Human', 'blackrock-depths', ['4361!'], 4362, /^Next run: .* in Blackrock Depths\.$/],
	['Horde', 'Orc', 'razorfen-kraul', ['1109!'], 1113, /^Next run: Heart of Zeal in Scarlet Monastery\.$/],
	['Horde', 'Orc', 'blackrock-depths', ['4001!'], 4003, /^Next run: Emperor Dagran Thaurissan, Princess Moira Bronzebeard in Blackrock Depths\.$/],
	['Horde', 'Orc', 'uldaman', ['2283!'], 2284, /^Next run: Remains of a Paladin in Uldaman\.$/],
	// Eitrigg's Wisdom, taken from Warlord Goretooth in Kargath, is handed in to Thrall in Orgrimmar (across the sea):
	// with no hearth there its accept says where, and where the chain goes next ("Next run:" names For The Horde!'s
	// work; no "Leads to" beside it).
	['Horde', 'Orc', 'blackrock-spire', ['4903!'], 4941,
		/^Hand it in to Thrall, Orgrimmar\. Next run: Head of Rend Blackhand in Blackrock Spire\.$/],
]) {
	test(`the trip's accept of quest ${id} (${key}, ${faction}) says which run it needs`, { skip: tripSkip }, () => {
		const notes = Object.fromEntries(trip(faction, race, key, log, true));
		assert.ok(id in notes, JSON.stringify(notes));
		assert.match(String(notes[id]), re);
	});
}

// The choice's figures are the pick-up guide's heads-up's for the same chain, though the run's quests are behind by
// then: Blackrock Depths, Alliance, The Fate of the Kingdom at Magni is The Princess's Surprise chain, two quests.
test('the choice at Magni gives the heads-up\'s figures for The Princess\'s Surprise chain', { skip: tripSkip }, () => {
	const out = trip('Alliance', 'Human', 'blackrock-depths', ['4361!'], true, `
local heads
for _, m in ipairs(D.RunPlan("blackrock-depths").more) do
	for _, id in ipairs(m.quests) do if id == 4362 then heads = { n = #m.quests, xp = m.xp } end end
end
local built = D.HandinGuide
D.HandinGuide = function(k)
	local def = built(k)
	for _, s in ipairs(def and def.steps or {}) do
		for _, c in ipairs(s.nextRun or {}) do
			if c.quest == 4362 then emit({ heads = heads or false, choice = { n = c.n, xp = c.xp }, run = { c.run, c.of } }) end
		end
	end
	return def
end`);
	assert.ok(out.heads, 'the heads-up has the chain');
	assert.deepEqual(out.choice, out.heads);
	assert.equal(out.choice.n, 2);
	assert.deepEqual(out.run, [2, 2]);
});

// Blackrock Spire, Alliance: our data has Deliana in Ironforge twice, 0.1 apart (230319 takes An Earnest
// Proposition, 16013 gives A Supernatural Device); the turn-in and the accept were two steps at one spot.
test('An Earnest Proposition and A Supernatural Device at Deliana are one step (Blackrock Spire, Alliance)', { skip: tripSkip }, () => {
	const steps = trip('Alliance', 'Human', 'blackrock-spire', ['84154!'], false);
	const at = steps.filter((s) => s.title === 'Deliana');
	assert.equal(at.length, 1, JSON.stringify(steps.map((s) => `${s.title}: ${s.goals.join(' ')}`)));
	assert.ok(at[0].goals.includes('turnin:84154') && at[0].goals.includes('accept:8922'), at[0].goals.join(' '));
});

// With the Hearthstone bound in Orgrimmar, Thrall is a cast and a short walk from Kargath (the planner's way, as the
// leveling route hearths): Eitrigg's Wisdom is led there, its council with Eitrigg, then Thrall, who gives For The
// Horde!, which needs Blackrock Spire again.
test('Eitrigg\'s Wisdom after Blackrock Spire (Horde): with the hearth in Orgrimmar, led to Thrall; without, only taken', { skip: tripSkip }, () => {
	const hearth = 'w.addItem(6948, 1)\nw.bind("Orgrimmar")';
	const steps = trip('Horde', 'Orc', 'blackrock-spire', ['4903!'], false, hearth);
	const titles = steps.map((s) => `${s.title}: ${s.goals.join(' ')}`).join(' | ');
	const thrall = at(steps, (s) => has(s, 'turnin:4941'));
	assert.ok(thrall > at(steps, (s) => has(s, 'accept:4941')), titles);
	assert.ok(at(steps, (s) => has(s, 'kill:4941')) < thrall, titles);
	assert.ok(has(steps[thrall], 'accept:4974'), titles);
	const without = trip('Horde', 'Orc', 'blackrock-spire', ['4903!']);
	assert.equal(at(without, (s) => has(s, 'turnin:4941')), -1, 'no hearth: only taken');
});

// A follow-up handed in on the trip opens the next one at its ender (the trip used to stop after one level): Ragefire
// Chasm's 5730 at Neeru Fireblade; the Ruins of Lordaeron's Unending Torment chain; Krol'dok's Curios of Curiosity,
// once Ashe Amberhall is in the detour's reach: on a mount (Riding 75) she is, on foot (about six minutes across the
// zone and as long back) she is not, so Lingering Essence (94997) is only taken.
const RIDING = 'w.learnSkill(762, "Riding", 75, 75)';
for (const [faction, race, key, log, want, setup] of [
	['Horde', 'Orc', 'ragefire-chasm', ['5728!'], [5729, 5730]],
	['Horde', 'Orc', 'ruins-of-lordaeron', ['97288!'], [97289, 97290, 97291, 97292]],
	['Alliance', 'Human', 'kroldok-stronghold', ['94983!'], [94997, 94998], RIDING],
	['Alliance', 'Human', 'kroldok-stronghold', ['94983!'], [94997]],
]) {
	test(`the trip offers the follow-ups of follow-ups it hands in (${key}, ${faction}${setup ? ', mounted' : ''})`, { skip: tripSkip }, () => {
		assert.deepEqual(trip(faction, race, key, log, true, setup).map(([id]) => id), want);
	});
}

// A follow-up's errand names where an item comes from, but not an object that has the item's own name: that
// object is the item lying there (#4929, YamanNekon, from the Lookup's quest guides: 从 Bundle of Hay 收集 一捆干草).
// On a zhCN client the item reads in Chinese and an object no names pack has stays English, so the names are
// compared in English (Codex.EnglishName), as Lookup/Guide.lua does.
test("a follow-up's errand names no object that has the item's own name, in any language (#4929, YamanNekon)", () => {
	const [froms] = run(`${FAR_DESOLACE}
OBJECTS[90202] = { id = 90202, name = "Bundle of Hay", spawns = { { map = 1443, x = 60, y = 42 } } }
OBJECTS[90203] = { id = 90203, name = "Sack of Oats", spawns = { { map = 1443, x = 61, y = 41 } } }
ITEMS[90302] = { id = 90302, name = "一捆干草", sources = { { type = "object", object = 90202, chance = 100 } } }
ITEMS[90303] = { id = 90303, name = "燕麦", sources = { { type = "object", object = 90203, chance = 100 } } }
local ENGLISH = { item = { [90302] = "Bundle of Hay", [90303] = "Oats" }, object = { [90202] = "Bundle of Hay", [90203] = "Sack of Oats" } }
Polestar.Codex.EnglishName = function(kind, id) return ENGLISH[kind] and ENGLISH[kind][id] end
QUESTS[90701] = quest(90701, "Stuffed Scarecrows", 90103, { { type = "item", id = 90302, count = 3, text = "一捆干草" },
	{ type = "item", id = 90303, count = 2, text = "燕麦" } })
QUESTS[90701].pre = { 7028 }
-- One of the page's quests, as Unending Torment's errand is (#2173).
local pageQuest = Polestar.Dungeons.Quest
Polestar.Dungeons.Quest = function(key, id)
	if key == "maraudon" and id == 90701 then return { id = 90701, title = "Stuffed Scarecrows", faction = "Horde", level = 45, minLevel = 38, chain = {} } end
	return pageQuest(key, id)
end
Polestar.Codex.FollowUps = function(id) return id == 7028 and { QUESTS[90701] } or {} end
local id, reason = Polestar.Lookup.Guide("handin", "maraudon")
assert(id, "not opened: " .. tostring(reason))
local E, out = Polestar.Engine, {}
for s, step in ipairs(E.GetGuide().steps) do
	for g, goal in ipairs(step.goals) do
		if goal.t == "collect" and goal.quest == 90701 then
			out[#out + 1] = { E.GetStepView(s).goals[g].text, goal.fromId or false, goal.fromKind or false }
		end
	end
end
emit(out)
`);
	// The object's id and kind stay (Dungeons/Pickup.lua atGiver, Engine latchCast); only the line leaves it out.
	assert.deepEqual(froms, [["Collect 一捆干草", 90202, "object"], ["Collect 燕麦 from Sack of Oats", 90203, "object"]]);
});

// #5408 (imp): a follow-up handed in at one talk (the Codex's `direct`: Bloodpetal Sprouts, from plants on the
// ground, never in the log) is a collect step and then its hand-in; its step says what the items are for (the
// Codex's how), as a carried quest's work does.
test("a direct follow-up's errand carries its how on the step (#5408)", () => {
	const [steps] = run(`
OBJECTS[90202] = { id = 90202, name = "Shard Sprout", spawns = { { map = 1454, x = 40, y = 80 } } }
ITEMS[90302] = { id = 90302, name = "Shard Sprout", sources = { { type = "object", object = 90202, chance = 100 } } }
QUESTS[90402] = quest(90402, "Shard Sprouts", 90101, { { type = "item", id = 90302, count = 3, text = "Shard Sprout" } },
	"Pick three Shard Sprouts by the gate, then bring them to Uthel'nay: he takes them in one talk.")
QUESTS[90402].direct, QUESTS[90402].pre = true, { 7068 }
C.FollowUps = function(id) if id == 7068 then return { QUESTS[90402] } end return {} end
on(7068, true)
emit(describe(Polestar.Dungeons.HandinGuide("maraudon")))
`);
	const titles = steps.map((s) => s.title).join(' | ');
	const sprouts = at(steps, (s) => s.title === 'Shard Sprouts');
	assert.ok(sprouts >= 0, titles);
	assert.equal(steps[sprouts].note, "Pick three Shard Sprouts by the gate, then bring them to Uthel'nay: he takes them in one talk.");
});
