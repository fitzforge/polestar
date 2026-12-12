'use strict';
// #5278: Rabine Saturna offers A Reliquary of Purity only after the character has been inside Dire Maul once
// (the Codex's `enterFirst`, from data/mechanics-public.json), and the Dire Maul pick-up guide sent players to
// her first: she turned it down for 39 people who could take it. The guide now goes in once first
// (Dungeons.VisitFirst), unless the character has been inside (Dungeons.Entered).

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

function pickup(before = '') {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local w = stub.world
w.level, w.race, w.raceName, w.faction = 60, "Human", "Human", "Alliance"
w.class, w.className = "PRIEST", "PRIEST"
w.moveTo(1450, 51.6, 44.2)
local CONT = { [1450] = 1, [1444] = 1, [1451] = 1 }
Polestar.Compat.MapToWorld = function(m, px, py)
	if not CONT[m] then return nil end
	return CONT[m], (px or 0) * 10 + m * 1000, (py or 0) * 10
end
Polestar.TravelCost = function(a, b)
	local _, ax, ay = Polestar.Compat.MapToWorld(a.map, a.x, a.y)
	local _, bx, by = Polestar.Compat.MapToWorld(b.map, b.x, b.y)
	if not (ax and bx) then return nil end
	return math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2) / 7
end
local NPCS = { [11801] = { id = 11801, name = "Rabine Saturna", faction = "A", spawns = { { map = 1450, x = 51.6, y = 45.0 } } } }
local QUESTS = {
	[5527] = { id = 5527, title = "A Reliquary of Purity", level = 60, minLevel = 56, enterFirst = 429,
		how = "Rabine Saturna offers A Reliquary of Purity only after you have been inside Dire Maul once.",
		start = { npc = { 11801 }, object = {}, item = {} }, ["end"] = { npc = { 11801 }, object = {} },
		objectives = {}, pre = {}, preAny = {} },
	[5526] = { id = 5526, title = "Shards of the Felvine", level = 60, minLevel = 56,
		start = { npc = { 11801 }, object = {}, item = {} }, ["end"] = { npc = { 11801 }, object = {} },
		objectives = { { type = "item", id = 18540, count = 1, text = "Sealed Reliquary of Purity" } }, pre = { 5527 }, preAny = {} },
}
local PAGE = {
	key = "dire-maul", name = "Dire Maul", map = 429, kind = "dungeon", minLevel = 54, maxLevel = 60,
	entrance = { map = 1444, x = 62.3, y = 25.5 },
	quests = { { id = 5526, title = "Shards of the Felvine", level = 60, minLevel = 56, chain = { 5527 },
		start = { kind = "npc", id = 11801, name = "Rabine Saturna", map = 1450, x = 51.6, y = 45.0 },
		finish = { kind = "npc", id = 11801, name = "Rabine Saturna", map = 1450, x = 51.6, y = 45.0 } } },
}
local C = Polestar.Codex
C.Ready = function() return true end
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Object = function() return nil end
C.Item = function() return nil end
local D = Polestar.Dungeons
D.Get = function(key) return key == PAGE.key and PAGE or nil end
D.Quests = function(key) return key == PAGE.key and PAGE.quests or {} end
D.Quest = function(key, id) return key == PAGE.key and id == 5526 and PAGE.quests[1] or nil end
${before}
local guide = D.PickupGuide(PAGE.key)
local out = {}
for i, s in ipairs(guide and guide.steps or {}) do
	local g = s.goals[1]
	out[i] = { title = s.title, note = g and g.note or "", t = g and g.t or "", quest = g and g.quest or 0, visit = g and g.visit or "" }
end
emit(out)`,
	}).emitted;
	return Object.values(out);
}

test('#5942: translate the visit and acceptance tips, keeping unknown text in English', () => {
	assert.match(pickup('Polestar.L[QUESTS[5527].how] = "Visite requise"')[0].note, /Visite requise/);
	const steps = pickup(`
local q = QUESTS[5527]
Polestar.L[q.how] = "Visite requise"
q.howAccept = "Speak to Rabine"
Polestar.L[q.howAccept] = "Parler à Rabine"
local goal = {}
Polestar.Lookup.AcceptPre(goal, q)
assert(goal.note == "Parler à Rabine")
local other = {}
Polestar.Lookup.AcceptPre(other, { howAccept = "Untranslated" })
assert(other.note == "Untranslated")
`);
	assert.match(steps[0].note, /Parler à Rabine/);
});

test('#5278: the Dire Maul pick-up guide goes inside once before Rabine Saturna', () => {
	const steps = pickup();
	assert.equal(steps[0].visit, 'dire-maul', JSON.stringify(steps));
	const rabine = steps.findIndex((s) => s.t === 'accept' && s.quest === 5527);
	assert.ok(rabine > 0, JSON.stringify(steps));
});

test('#5278: a character who has been inside Dire Maul goes straight to Rabine', () => {
	const steps = pickup('Polestar.CharState().dungeonsEntered = { ["dire-maul"] = true }');
	assert.ok(steps.every((s) => s.visit === ''), JSON.stringify(steps));
	assert.equal(steps[0].quest, 5527);
});
