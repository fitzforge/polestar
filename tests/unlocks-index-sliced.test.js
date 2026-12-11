'use strict';
// What a quest unlocks (Core/Unlocks.lua) reads every installed guide for its index. Read in one go on the first
// quest tooltip of a session, that froze the game for about a third of a second (35 MB of garbage with the
// shipped guides). The index now builds a few guides per frame after login, never in combat and never in a
// tooltip, and a guide pack loading adds its guides without reading the others again. The shipped guides, a
// level 33 Tauren on the Thousand Needles guide.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const GUIDE = 'forever/horde/30-40/02-thousand-needles';
// A Lua list as emitted: an empty one comes out as {}.
const list = (v) => (Array.isArray(v) ? v : Object.values(v ?? {}));

const run = (script) => runAddon({
	stubs: ['stub_world.lua'],
	before: `local w = stub.world
w.race, w.raceName, w.raceID, w.faction = "Tauren", "Tauren", 6, "Horde"
w.setLevel(33)`,
	addons: ['Polestar', 'Polestar_Guides', 'Polestar_Guides_Horde'],
	login: true,
	script: `
P = Polestar
P.Engine.SetGuide("${GUIDE}")
-- The guide's accepts, and their unlock lines as the quest row's tooltip shows them.
qs = {}
for _, st in ipairs(P.Engine.GetGuide().steps) do
	for _, g in ipairs(st.goals) do if g.t == "accept" and g.quest then qs[#qs + 1] = g.quest end end
end
function lines(q)
	local out = {}
	for _, l in ipairs(P.UI.UnlockLines(q, {})) do out[#out + 1] = l.left .. " | " .. l.right end
	return out
end
function allLines()
	local out = {}
	for _, q in ipairs(qs) do out[tostring(q)] = lines(q) end
	return out
end
-- The guides the index reads (Guides.ReadSteps from Unlocks), and the guide sources it compiles, by frame.
reads, compiled, frameNo = 0, {}, 0
local readSteps = P.Guides.ReadSteps
P.Guides.ReadSteps = function(...)
	if debug.traceback():find("Core/Unlocks.lua", 1, true) then reads = reads + 1 end
	return readSteps(...)
end
local load = loadstring
loadstring = function(src, name, ...)
	if debug.traceback():find("Core/Unlocks.lua", 1, true) then
		compiled[#compiled + 1] = { id = name, bytes = #src, frame = frameNo,
			wanted = (src:find('"accept"', 1, true) or src:find('"turnin"', 1, true)) ~= nil }
	end
	return load(src, name, ...)
end
-- One frame: its timers.
function frame() frameNo = frameNo + 1; stub.now = stub.now + 0.016; stub.frameTimers() end
${script}`,
}).emitted;

test("a quest row's first tooltip reads no guide and builds nothing; the index then builds a few guides a frame, never in combat, and shows the same lines", () => {
	const [first, fight, built] = run(`
-- Every accept's tooltip, at once after login: in one frame.
collectgarbage("collect"); collectgarbage("stop")
local kb = collectgarbage("count")
local shown = 0
for _, q in ipairs(qs) do shown = shown + #lines(q) end
emit({ reads = reads, mb = (collectgarbage("count") - kb) / 1024, lines = shown, quests = #qs })
collectgarbage("restart")
-- In a fight nothing is read.
stub.inCombat = true
for _ = 1, 30 do frame() end
emit({ reads = reads, ready = P.Unlocks.Ready() })
stub.inCombat = false; stub.fire("PLAYER_REGEN_ENABLED")
-- Out of it, a few guides a frame. The harness's clock stands still within a frame: here it runs with what a
-- frame allocates (1 ms per 256 KB), so the slices are the same on any machine.
local clock = debugprofilestop
debugprofilestop = function() return collectgarbage("count") / 256 end
collectgarbage("collect"); collectgarbage("stop")
local frames, worst, start = 0, 0, collectgarbage("count")
while not P.Unlocks.Ready() and frames < 5000 do
	local before = collectgarbage("count")
	frame()
	frames = frames + 1
	worst = math.max(worst, (collectgarbage("count") - before) / 1024)
end
local total = (collectgarbage("count") - start) / 1024
collectgarbage("restart")
debugprofilestop = clock
emit({ ready = P.Unlocks.Ready(), frames = frames, worst = worst, total = total, reads = reads, lines = allLines() })`);
	assert.ok(first.quests > 10, `the guide's accepts: ${first.quests}`);
	assert.equal(first.reads, 0, 'the first tooltips read no guide');
	assert.ok(first.mb < 2, `the first tooltips grew the Lua heap by ${first.mb.toFixed(1)} MB`);
	assert.equal(first.lines, 0, 'no unlock lines until the index is built');
	assert.deepEqual(fight, { reads: 0, ready: false }, 'nothing is read in combat');
	assert.equal(built.ready, true, `built after ${built.frames} frames`);
	assert.ok(built.reads > 100, `every guide read once: ${built.reads}`);
	assert.ok(built.frames >= 10, `built over ${built.frames} frames (${built.total.toFixed(1)} MB in all)`);
	assert.ok(built.worst < 4, `the largest frame grew the Lua heap by ${built.worst.toFixed(1)} MB`);

	// The same lines as the index built in one go.
	const [whole] = run(`P.Unlocks.BuildNow(); emit(allLines())`);
	assert.deepEqual(built.lines, whole);
	assert.ok(Object.values(whole).some((l) => l.length > 0), 'some of the guide\'s quests lead somewhere');
});

test('a guide pack loading keeps the last index answering and reads only its own guides', () => {
	const [out] = run(`
P.Unlocks.BuildNow()
local q, had
for _, x in ipairs(qs) do
	local l = lines(x)
	if #l > 0 then q, had = x, l; break end
end
reads = 0
P.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
P.RegisterGuide({ id = "test/more", pack = "test", title = "More", minLevel = 30, maxLevel = 40, steps = {
	{ goals = { { t = "accept", quest = 990001, title = "Test Follow-up", pre = { q } } } },
} })
P.Fire("PACKS_CHANGED")
local meanwhile = lines(q)
local readsMeanwhile = reads
local frames = 0
while not P.Unlocks.Ready() and frames < 100 do frame(); frames = frames + 1 end
emit({ had = had, meanwhile = meanwhile, readsMeanwhile = readsMeanwhile, ready = P.Unlocks.Ready(), reads = reads, after = lines(q) })`);
	assert.ok(out.had.length > 0);
	assert.deepEqual(out.meanwhile, out.had, 'the last index answers until the new one is built');
	assert.equal(out.readsMeanwhile, 0);
	assert.equal(out.ready, true);
	assert.equal(out.reads, 1, 'only the new guide is read');
	assert.ok(out.after.some((l) => l.includes('Test Follow-up')), JSON.stringify(out.after));
});

// A profession guide's steps are a few hundred KB of source, mostly trainers and recipes: compiling one takes
// more than the index's share of a frame on its own, and most have no accept or turn-in at all.
test("the build never compiles a guide source with no accept or turn-in, and a large source is the first its frame compiles", () => {
	const [out] = run(`
local G = P.Guides
local player = P.Compat.GetPlayerInfo()
-- The shelf guides this character can take, by whether their source has an accept or turn-in.
local without, with = {}, 0
for _, h in ipairs(G.List()) do
	local def = G.Get(h.id)
	local src = def and rawget(def, "stepsSrc")
	if type(src) == "string" and G.GuideMatches(def, player) then
		if src:find('"accept"', 1, true) or src:find('"turnin"', 1, true) then with = with + 1 else without[#without + 1] = h.id end
	end
end
-- The build, with the frame clock running with what a frame allocates (1 ms per 256 KB), as above.
P.Unlocks.Rebuild()
local clock = debugprofilestop
debugprofilestop = function() return collectgarbage("count") / 256 end
collectgarbage("collect"); collectgarbage("stop")
local frames, worst = 0, 0
while not P.Unlocks.Ready() and frames < 5000 do
	local before = collectgarbage("count")
	frame()
	frames = frames + 1
	worst = math.max(worst, (collectgarbage("count") - before) / 1024)
end
collectgarbage("restart")
debugprofilestop = clock
-- A large source (compiling it alone takes the index's 4 ms: 256 KB and up) is the first its frame compiles.
local crowded, last = {}, {}
for _, c in ipairs(compiled) do
	if c.bytes >= 256 * 1024 and last.frame == c.frame then crowded[#crowded + 1] = { source = c.id, after = last.id } end
	last = c
end
local unwanted = {}
for _, c in ipairs(compiled) do if not c.wanted then unwanted[#unwanted + 1] = c.id end end
emit({ ready = P.Unlocks.Ready(), frames = frames, worst = worst, without = #without, with = with,
	compiled = #compiled, unwanted = unwanted, crowded = crowded })`);
	assert.equal(out.ready, true, `built after ${out.frames} frames`);
	assert.ok(out.without > 10, `shelf guides with no accept or turn-in: ${out.without}`);
	assert.ok(out.with > 10, `shelf guides with some: ${out.with}`);
	assert.deepEqual(list(out.unwanted), [], 'sources with no accept or turn-in compiled');
	assert.deepEqual(list(out.crowded), [], 'large sources compiled after another in the same frame');
});
