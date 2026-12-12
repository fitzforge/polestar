'use strict';
// Several dungeons' pick-up guide (addon/Polestar/Dungeons/Pickup.lua, Dungeons.PickupsGuide and
// Dungeons.PickUpAll; the Dungeons hub's selection): every chosen dungeon's quests on one route with no
// fixed end, a giver two dungeons share one stop, each dungeon's own lines named on the last step.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A synthetic world on one map of one continent, every place on a line (y = 50), travel the distance in x:
//   the player at x 0; Dungeon A's givers at x 10 and 40, Dungeon B's at x 20 and 30, and at x 50 one
//   NPC who gives a quest of each. The entrances lie far off (A at x 90, B at x 95), so a route that
//   finished at one would end there. Each dungeon on its own would go 10 then 40 (A), 20 then 30 (B):
//   one after the other, 10 -> 40 -> 20 -> 30 is 70 x; the two together, 10 -> 20 -> 30 -> 40 -> 50.
// Quest ids 990xx are made up for this world.
function runPickups(script, opts = {}) {
	const { logged = '' } = opts;
	const setup = `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 30, "Human", "Human", "Alliance"
w.class, w.className = "PALADIN", "PALADIN"
w.moveTo(9001, 0, 50)
${logged}

Polestar.Compat.MapToWorld = function(m, px, py)
	if m ~= 9001 then return nil end
	return 0, (px or 0) * 10, (py or 0) * 10
end
Polestar.TravelCost = function(a, b)
	if a.map ~= 9001 or b.map ~= 9001 then return nil end
	return math.abs(a.x - b.x) * 10 + math.abs(a.y - b.y) * 10
end

local function npc(id, name, x)
	return { id = id, name = name, faction = "A", spawns = { { map = 9001, x = x, y = 50 } } }
end
local NPCS = {
	[99001] = npc(99001, "Giver Ten", 10),
	[99002] = npc(99002, "Giver Twenty", 20),
	[99003] = npc(99003, "Giver Thirty", 30),
	[99004] = npc(99004, "Giver Forty", 40),
	[99005] = npc(99005, "Giver Fifty", 50),
}
local function quest(id, title, giver)
	return {
		id = id, title = title, level = 30, minLevel = 25, faction = "A",
		start = { npc = { giver }, object = {}, item = {} },
		["end"] = { npc = { giver }, object = {} },
		objectives = { { type = "kill", id = 99900, count = 1, text = "Boss" } },
		pre = {}, preAny = {},
	}
end
local QUESTS = {
	[99011] = quest(99011, "A at Ten", 99001),
	[99014] = quest(99014, "A at Forty", 99004),
	[99015] = quest(99015, "A at Fifty", 99005),
	[99022] = quest(99022, "B at Twenty", 99002),
	[99023] = quest(99023, "B at Thirty", 99003),
	[99025] = quest(99025, "B at Fifty", 99005),
	[99026] = quest(99026, "B carried", 99003),
}
local function pq(id)
	local q = QUESTS[id]
	return { id = id, title = q.title, faction = "Alliance", level = 30, minLevel = 25, chain = {} }
end
local PAGES = {
	["dungeon-a"] = { key = "dungeon-a", name = "Dungeon A", map = 9101, minLevel = 25, maxLevel = 35,
		entrance = { map = 9001, x = 90, y = 50 }, quests = { pq(99011), pq(99014), pq(99015) } },
	["dungeon-b"] = { key = "dungeon-b", name = "Dungeon B", map = 9102, minLevel = 25, maxLevel = 35,
		entrance = { map = 9001, x = 95, y = 50 }, quests = { pq(99022), pq(99023), pq(99025), pq(99026) } },
}

local C = Polestar.Codex
C.Ready = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end

local D = Polestar.Dungeons
D.Get = function(key) return PAGES[key] end
D.Quests = function(key) return PAGES[key] and PAGES[key].quests or {} end
D.Quest = function(key, id)
	for _, q in ipairs(PAGES[key] and PAGES[key].quests or {}) do if q.id == id then return q end end
end
D.Attunements = function() return {} end
D.AttunementState = function() return { done = true } end
D.Entrance = function(key) local e = PAGES[key] and PAGES[key].entrance; if e then return e.map, e.x, e.y end end
D.Bosses = function() return {} end
D.ForMap = function() return nil end
D.IsEnabled = function() return true end
D.Load = function() return true end

-- A quest in the log, its objective done or not.
function logged(id, finished)
	w.onQuest(id, { { text = "Boss", type = "monster", required = 1, fulfilled = finished and 1 or 0 } }, QUESTS[id].title)
end

-- The guide's steps: { title, accepts = { questId, ... }, turnins = { questId, ... }, entrance = bool, notes = { text, ... } }
local function shape(def)
	local out = {}
	for _, s in ipairs(def and def.steps or {}) do
		local row = { title = s.title, accepts = {}, turnins = {}, notes = {}, entrance = false }
		for _, g in ipairs(s.goals) do
			if g.t == "turnin" then row.turnins[#row.turnins + 1] = g.quest end
			if g.t == "accept" then row.accepts[#row.accepts + 1] = g.quest end
			if g.t == "goto" and g.entrance then row.entrance = true end
			if g.t == "note" then row.notes[#row.notes + 1] = g.text end
		end
		out[#out + 1] = row
	end
	return out
end
`;
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		saved: opts.restore ? { Polestar: setup + opts.restore } : undefined,
		script: opts.restore ? script : setup + script,
	}).emitted;
	return out;
}

function acceptsInOrder(steps) {
	const ids = [];
	for (const s of steps) for (const q of s.accepts) ids.push(q);
	return ids;
}

test('the chosen dungeons are one route: their givers in the cheapest order, not one dungeon after the other', () => {
	const out = runPickups(`
local def = D.PickupsGuide("dungeon-a,dungeon-b")
emit({ title = def and def.title, steps = shape(def), first = def and def.steps[1].goals[1].note })
`);
	assert.equal(out.title, '2 dungeons: pick up the quests', 'how many, never read as one dungeon\'s guide');
	assert.match(out.first, /^Dungeons: Dungeon A, Dungeon B\./, 'the dungeons by name on the first goal');
	assert.deepEqual(out.steps.map((s) => s.title), ['Giver Ten', 'Giver Twenty', 'Giver Thirty', 'Giver Forty', 'Giver Fifty']);
	assert.deepEqual(acceptsInOrder(out.steps).slice().sort(), [99011, 99014, 99015, 99022, 99023, 99025, 99026]);
});

test('a giver both dungeons share is one stop with both accepts', () => {
	const out = runPickups(`
emit({ steps = shape(D.PickupsGuide("dungeon-a,dungeon-b")) })
`);
	const fifty = out.steps.filter((s) => s.accepts.includes(99015) || s.accepts.includes(99025));
	assert.equal(fifty.length, 1);
	assert.deepEqual(fifty[0].accepts.slice().sort(), [99015, 99025]);
});

test('the route has no fixed end: it ends at its last giver, not at an entrance', () => {
	const out = runPickups(`
local one = shape(D.PickupGuide("dungeon-a"))
emit({ several = shape(D.PickupsGuide("dungeon-a,dungeon-b")), one = one[#one] })
`);
	assert.ok(out.several.every((s) => !s.entrance));
	assert.equal(out.several.at(-1).title, 'Giver Fifty');
	// One dungeon's own guide still ends at its way in.
	assert.ok(out.one.entrance);
});

test('each dungeon\'s own lines are notes on the last step, named by the dungeon', () => {
	const out = runPickups(`
emit({ steps = shape(D.PickupsGuide("dungeon-a,dungeon-b")) })
`, { logged: 'w.onQuest(99026, { 1 }, "B carried")' });
	const notes = out.steps.at(-1).notes;
	assert.ok(notes.some((n) => n.startsWith('Dungeon B: ') && n.includes('B carried')), notes.join(' | '));
	assert.ok(!acceptsInOrder(out.steps).includes(99026));
});

test('the keys: each dungeon with a page once, in the order given', () => {
	const out = runPickups(`
emit({ keys = D.PickupKeys("dungeon-b,dungeon-a,dungeon-b,no-such-dungeon"), list = D.PickupKeys({ "dungeon-a" }) })
`);
	assert.deepEqual(out.keys, ['dungeon-b', 'dungeon-a']);
	assert.deepEqual(out.list, ['dungeon-a']);
});

test('nothing to take in any chosen dungeon builds no guide', () => {
	const out = runPickups(`
local def, why = D.PickupsGuide("dungeon-a,dungeon-b")
emit({ def = def ~= nil, why = why })
`, { logged: 'w.complete({ 99011, 99014, 99015, 99022, 99023, 99025, 99026 })' });
	assert.deepEqual(out, { def: false, why: 'nothing' });
});

test('a Lookup planner kind: "lookup/pickups/<key>,<key>" builds it, as a saved tab after /reload does', () => {
	const out = runPickups(`
local def = Polestar.Lookup.BuildGuide("pickups", "dungeon-a,dungeon-b")
emit({ id = def and def.id, n = def and #def.steps })
`);
	assert.equal(out.id, 'lookup/pickups/dungeon-a,dungeon-b');
	assert.ok(out.n > 0);
});

test('#6160: a restored combined pickup tab plans from the position first available at world entry', () => {
	const gid = 'lookup/pickups/dungeon-a,dungeon-b';
	const out = runPickups(`
local guide = Polestar.Engine.GetGuide()
emit({ id = guide.id, first = guide.steps[1].title })
`, { restore: `
PolestarCharDB = { schema = 1, tabs = { "${gid}" }, activeTab = 1 }
C.Load = function() return true end
local fire = stub.fire
w.moveTo(nil, nil, nil)
stub.fire = function(event, ...)
	if event == "PLAYER_ENTERING_WORLD" then w.moveTo(9001, 60, 50) end
	return fire(event, ...)
end
` });
	assert.deepEqual(out, { id: gid, first: 'Giver Fifty' });
});

// Several dungeons' hand-in trip (Dungeons/Handin.lua, Dungeons.HandinsGuide and Dungeons.HandInAll): after the
// runs, every chosen dungeon's quests in the log on one route.
const AFTER_RUNS = `
for _, id in ipairs({ 99011, 99014, 99015, 99022, 99023, 99025 }) do logged(id, true) end
logged(99026, false)
`;

test('after the runs, the chosen dungeons\' quests are handed in on one route, a shared ender once', () => {
	const out = runPickups(`
${AFTER_RUNS}
local def = D.HandinsGuide("dungeon-a,dungeon-b")
emit({ title = def and def.title, kind = def and def.kind, steps = shape(def), first = def and def.steps[1].goals[1].note })
`);
	assert.equal(out.title, '2 dungeons: hand in the quests');
	assert.match(out.first, /^Dungeons: Dungeon A, Dungeon B\./);
	assert.equal(out.kind, 'handin');
	assert.deepEqual(out.steps.map((s) => s.title), ['Giver Ten', 'Giver Twenty', 'Giver Thirty', 'Giver Forty', 'Giver Fifty']);
	assert.deepEqual(out.steps.at(-1).turnins.slice().sort(), [99015, 99025]);
	// The one not finished is a note, not a turn-in.
	assert.ok(!out.steps.some((s) => s.turnins.includes(99026)));
	assert.ok(out.steps.at(-1).notes.some((n) => n.includes('B carried')), out.steps.at(-1).notes.join(' | '));
});

test('one dungeon\'s hand-in guide is as before: its own title, its dungeon, its quests only', () => {
	const out = runPickups(`
${AFTER_RUNS}
local def = D.HandinGuide("dungeon-a")
local ids = {}
for _, s in ipairs(shape(def)) do for _, q in ipairs(s.turnins) do ids[#ids + 1] = q end end
table.sort(ids)
emit({ title = def and def.title, dungeon = def and def.dungeon, ids = ids })
`);
	assert.deepEqual(out, { title: 'Dungeon A: hand in the quests', dungeon: 'dungeon-a', ids: [99011, 99014, 99015] });
});

test('a Lookup planner kind: "lookup/handins/<key>,<key>" builds the trip', () => {
	const out = runPickups(`
${AFTER_RUNS}
local def = Polestar.Lookup.BuildGuide("handins", "dungeon-a,dungeon-b")
emit({ id = def and def.id })
`);
	assert.equal(out.id, 'lookup/handins/dungeon-a,dungeon-b');
});

test('several dungeons\' guides wear the dungeon mark on their tab, as one dungeon\'s do', () => {
	const out = runPickups(`
local UI = Polestar.UI
emit({ pickups = UI.GuideGlyph("lookup/pickups/dungeon-a,dungeon-b"), handins = UI.GuideGlyph("lookup/handins/dungeon-a,dungeon-b"),
	one = UI.CategoryIcon({ id = "lookup/pickup/dungeon-a", dungeon = "dungeon-a" }, true) })
`);
	assert.deepEqual(out, { pickups: 'icon-dungeon', handins: 'icon-dungeon', one: 'icon-dungeon' });
});

test('the first combined pickup step estimates peak log use and names the first stop over capacity (#6173)', () => {
	const out = runPickups(`
Polestar.Compat.GetLogCap = function() return 6 end
local function forecast()
	local def = D.PickupsGuide("dungeon-a,dungeon-b")
	return def.steps[1].goals[1].note
end
local tight = forecast()
Polestar.Compat.GetLogCap = function() return 7 end
emit({ tight = tight, fits = forecast() })
`, { logged: 'w.onQuest(99026, { 1 }, "B carried")' });
	assert.match(out.tight, /1\/6.*estimated peak 7.*step 5.*Giver Fifty/);
	assert.match(out.fits, /1\/7.*estimated peak 7/);
	assert.doesNotMatch(out.fits, /step 5/);
});

test('the estimate counts shared quests once and frees only occupied slots, in goal order (#6173)', () => {
	const out = runPickups(`
Polestar.Compat.GetLogCap = function() return 2 end
local steps = {
	{ title = "A", goals = { { t = "accept", quest = 99026 }, { t = "turnin", quest = 99011 },
		{ t = "accept", quest = 99014 }, { t = "accept", quest = 99014 } } },
	{ title = "B", goals = { { t = "turnin", quest = 99026 }, { t = "turnin", quest = 99026 },
		{ t = "accept", quest = 99015, item = 1 }, { t = "accept", quest = 99026 } } },
	{ title = "C", goals = { { t = "accept", quest = 99022 }, { t = "turnin", quest = 99014 } } },
}
emit(D.PickupLogEstimate(steps))
`, { logged: 'w.onQuest(99026, { 1 }, "B carried")' });
	assert.match(out, /1\/2.*estimated peak 3.*step 3.*C/);
});
