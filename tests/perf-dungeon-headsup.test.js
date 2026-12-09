'use strict';
// The dungeon heads-up's login check (addon/Polestar/UI/DungeonToast.lua) for
// a level 60 Orc in Silithus, with Polestar's Codex and quest database loaded
// as in game: the CPU its handlers take from 4 s after login (when the check
// starts) to 20 s, and the slowest frame then (frames of 50 ms here). At level
// 60 most dungeons came due within the last two levels; each of the check's
// passes (at most two new route plans a frame) was thrown away at its first
// refused plan and worked every candidate out again: 0.4.4.2 spent 5.0 s
// here, its last frame 1.2 s. The check keeps every answer now and queues
// the refused plans: 0.9 s, frames under 0.2 s. It still shows the card it
// showed before, the first of DT.Candidates' answer. Needs data/forever (the
// maps) and the built Polestar_Codex; skips without them. Time budgets:
// tests/helpers/timing.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { DATA, needs } = require('./helpers/data');
const { localPacks } = require('./helpers/profile');
const { assertTiming } = require('./helpers/timing');

const packs = localPacks();
const skip = needs('map-frames.json', 'zones.json') || (!packs.present.includes('Polestar_Codex') && 'Polestar_Codex not built (forge build)');

const BUDGET = { checkMs: 2000, worstFrameMs: 400 };

function mapsLua() {
	const frames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const zones = JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'));
	const all = { ...(frames.forever || {}), ...(frames.era || {}) };
	return Object.entries(all)
		.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify((zones[id] && zones[id].name) || '')}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
		.join('\n');
}

test('the dungeon heads-up\'s login check at level 60 stays within its budget and shows the first candidate', { skip }, (t) => {
	const [got] = runAddon({
		stubs: ['stub_world.lua', ...packs.stubs, 'profile.lua'],
		before: `${packs.before}
local w = stub.world
${mapsLua()}
w.faction, w.race, w.raceName, w.class, w.className = "Horde", "Orc", "Orc", "WARRIOR", "Warrior"
w.level = 60
w.moveTo(1451, 51, 38)
w.zone, w.subzone = "Silithus", ""`,
		addons: ['Polestar', 'Polestar_Guides'],
		script: `
local P = stub.profile
P.start({})
-- A character who has had Install: it never holds the card back (UI/ClassToast.lua, #4738).
Polestar.CharState().welcomeSeen = 1
stub.login()
-- as the guide's engine or the hub would (the login check waits for it)
assert(Polestar.Codex.Load())
stub.advance(3.9)
local worst = 0
for _ = 1, 320 do
	local t0 = P.total()
	stub.advance(0.05)
	worst = math.max(worst, P.total() - t0)
end
local check = 0
for _, h in ipairs(P.report(400).handlers) do
	if h.key:find("UI/DungeonToast.lua", 1, true) then check = check + h.incl end
end
P.stop()
-- the card's dungeon, and the first candidate once it is not told any more
local seen = Polestar.CharState().dungeonToastSeen or {}
local shown
for key in pairs(seen) do shown = key end
if shown then seen[shown] = nil end
local first = Polestar.UI.DungeonToast.Candidates(nil, "login")[1]
emit({ check = check, worst = worst, shown = shown or false, first = first and first.key or false })`,
	}).emitted;
	t.diagnostic(`check ${got.check.toFixed(1)} ms, worst frame ${got.worst.toFixed(1)} ms; shown ${got.shown}, first candidate ${got.first}`);
	assert.notEqual(got.shown, false, 'a dungeon heads-up was shown at login');
	assert.equal(got.shown, got.first, 'the card is the first candidate');
	assertTiming(got.check <= BUDGET.checkMs, `the login check took ${got.check.toFixed(1)} ms, budget ${BUDGET.checkMs} ms`);
	assertTiming(got.worst <= BUDGET.worstFrameMs, `its slowest frame took ${got.worst.toFixed(1)} ms, budget ${BUDGET.worstFrameMs} ms`);
});
