'use strict';
// Missable quests (Core/Closes.lua, behavior.warnClosing) reads every installed guide for its index of what each
// quest closes for good. Read in one go on the first quest offered in a session, that read every guide in that
// frame. The index now builds a few guides per frame after login, never in combat and never while a quest is
// offered, and a guide pack loading adds its guides without reading the others again. Until it is built the
// offered quest's accept is left to the player. The shipped guides, a level 33 Tauren.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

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
-- What taking quest q closes, as the ids For lists.
function ids(q)
	local out = {}
	for _, c in ipairs(P.Closes.For(q) or {}) do out[#out + 1] = c.id end
	return out
end
function answers(qs)
	local out = {}
	for _, q in ipairs(qs) do out[tostring(q)] = ids(q) end
	return out
end
-- The guides the index reads (Guides.ReadSteps from Closes), and the guide sources it compiles, by frame.
reads, compiled, frameNo = 0, {}, 0
local readSteps = P.Guides.ReadSteps
P.Guides.ReadSteps = function(...)
	if debug.traceback():find("Core/Closes.lua", 1, true) then reads = reads + 1 end
	return readSteps(...)
end
local load = loadstring
loadstring = function(src, name, ...)
	if debug.traceback():find("Core/Closes.lua", 1, true) then
		compiled[#compiled + 1] = { id = name, bytes = #src, frame = frameNo, wanted = src:find("closedBy", 1, true) ~= nil }
	end
	return load(src, name, ...)
end
-- One frame: its timers.
function frame() frameNo = frameNo + 1; stub.now = stub.now + 0.016; stub.frameTimers() end
${script}`,
}).emitted;

// Every quest some installed guide's accept names in its closedBy, and what each closes, from the index built in
// one go.
const [whole] = run(`
local qs, seen = {}, {}
for _, h in ipairs(P.Guides.List()) do
	local steps, fresh = P.Guides.Peek(h.id)
	for _, st in ipairs(steps or {}) do
		for _, g in ipairs(st.goals) do
			for _, by in ipairs(g.t == "accept" and type(g.closedBy) == "table" and g.closedBy or {}) do
				if not seen[by] then seen[by] = true; qs[#qs + 1] = by end
			end
		end
	end
	P.Guides.Unpeek(h.id, fresh)
end
table.sort(qs)
if P.Closes.BuildNow then P.Closes.BuildNow() end
emit({ qs = qs, answers = answers(qs) })`);
const QS = `{ ${whole.qs.join(', ')} }`;

test("a quest's first offer reads no guide and builds nothing; the index then builds a few guides a frame, never in combat, with the same answers", () => {
	assert.ok(whole.qs.length > 50, `quests that close another: ${whole.qs.length}`);
	assert.ok(Object.values(whole.answers).filter((l) => l.length > 0).length > 20, 'many close a quest this Tauren can take');

	const [first, fight, built] = run(`
local qs = ${QS}
P.Set("behavior.warnClosing", true)
-- Every one of them offered at once after login, in one frame: the chat line's ask and Automation's (the quest
-- window stands open on each without its event, so only these two asks are measured).
collectgarbage("collect"); collectgarbage("stop")
local kb = collectgarbage("count")
local listed, held = 0, 0
for _, q in ipairs(qs) do
	if P.Closes.For(q) then listed = listed + 1 end
	stub.world.frame = { kind = "detail", npc = 1000, questID = q, title = "Offered" }
	if P.Closes.HoldsOffer() then held = held + 1 end
	stub.world.frame = nil
end
local mb = (collectgarbage("count") - kb) / 1024
collectgarbage("restart")
-- And one offered the game's way.
stub.world.questDetail(1000, qs[1], { title = "Offered" })
stub.world.close()
emit({ reads = reads, mb = mb, listed = listed, held = held, quests = #qs })
-- In a fight nothing is read.
stub.inCombat = true
for _ = 1, 30 do frame() end
emit({ reads = reads, ready = P.Closes.Ready() })
stub.inCombat = false; stub.fire("PLAYER_REGEN_ENABLED")
-- Out of it, a few guides a frame. The harness's clock stands still within a frame: here it runs with what a
-- frame allocates (1 ms per 256 KB), so the slices are the same on any machine.
local clock = debugprofilestop
debugprofilestop = function() return collectgarbage("count") / 256 end
collectgarbage("collect"); collectgarbage("stop")
local frames, worst, start = 0, 0, collectgarbage("count")
while not P.Closes.Ready() and frames < 5000 do
	local before = collectgarbage("count")
	frame()
	frames = frames + 1
	worst = math.max(worst, (collectgarbage("count") - before) / 1024)
end
local total = (collectgarbage("count") - start) / 1024
collectgarbage("restart")
debugprofilestop = clock
emit({ ready = P.Closes.Ready(), frames = frames, worst = worst, total = total, reads = reads, answers = answers(qs) })`);
	assert.equal(first.reads, 0, 'the first offers read no guide');
	assert.ok(first.mb < 2, `the first offers grew the Lua heap by ${first.mb.toFixed(1)} MB`);
	assert.equal(first.listed, 0, 'nothing listed until the index is built');
	assert.equal(first.held, first.quests, 'every accept is left to the player until then');
	assert.deepEqual(fight, { reads: 0, ready: false }, 'nothing is read in combat');
	assert.equal(built.ready, true, `built after ${built.frames} frames`);
	assert.ok(built.reads > 100, `every guide read once: ${built.reads}`);
	assert.ok(built.frames >= 10, `built over ${built.frames} frames (${built.total.toFixed(1)} MB in all)`);
	assert.ok(built.worst < 4, `the largest frame grew the Lua heap by ${built.worst.toFixed(1)} MB`);
	assert.deepEqual(built.answers, whole.answers, 'the same answers as the index built in one go');
});

test('with the setting off no index is built; a guide pack loading keeps the last index answering and reads only its own guides', () => {
	const [off] = run(`
stub.advance(10)
emit({ reads = reads, ready = P.Closes.Ready() })`);
	assert.deepEqual(off, { reads: 0, ready: false }, 'nothing is read with the setting off');

	const [out] = run(`
local qs = ${QS}
P.Closes.BuildNow()
local q, had
for _, x in ipairs(qs) do
	local l = ids(x)
	if #l > 0 then q, had = x, l; break end
end
reads = 0
P.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
P.RegisterGuide({ id = "test/more", pack = "test", title = "More", minLevel = 30, maxLevel = 40, steps = {
	{ goals = { { t = "accept", quest = 990001, title = "Test Breadcrumb", closedBy = { q } } } },
} })
P.Fire("PACKS_CHANGED")
local meanwhile = ids(q)
local readsMeanwhile = reads
local frames = 0
while not P.Closes.Ready() and frames < 100 do frame(); frames = frames + 1 end
emit({ had = had, meanwhile = meanwhile, readsMeanwhile = readsMeanwhile, ready = P.Closes.Ready(), reads = reads, after = ids(q) })`);
	assert.ok(out.had.length > 0);
	assert.deepEqual(out.meanwhile, out.had, 'the last index answers until the new one is built');
	assert.equal(out.readsMeanwhile, 0);
	assert.equal(out.ready, true);
	assert.equal(out.reads, 1, 'only the new guide is read');
	assert.deepEqual([...out.after].sort(), [...out.had, 990001].sort(), "the new guide's accept is listed");
});

// A profession guide's steps are a few hundred KB of source, mostly trainers and recipes: compiling one takes
// more than the index's share of a frame on its own, and most close no quest at all.
test("the build never compiles a guide source with no closedBy, and a large source is the first its frame compiles", () => {
	const [out] = run(`
local G = P.Guides
local player = P.Compat.GetPlayerInfo()
-- The shelf guides this character can take, by whether their source names a closedBy.
local without, with = 0, 0
for _, h in ipairs(G.List()) do
	local def = G.Get(h.id)
	local src = def and rawget(def, "stepsSrc")
	if type(src) == "string" and G.GuideMatches(def, player) then
		if src:find("closedBy", 1, true) then with = with + 1 else without = without + 1 end
	end
end
-- The build, with the frame clock running with what a frame allocates (1 ms per 256 KB), as above.
P.Set("behavior.warnClosing", true)
local clock = debugprofilestop
debugprofilestop = function() return collectgarbage("count") / 256 end
collectgarbage("collect"); collectgarbage("stop")
local frames = 0
while not P.Closes.Ready() and frames < 5000 do
	frame()
	frames = frames + 1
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
emit({ ready = P.Closes.Ready(), frames = frames, without = without, with = with, unwanted = unwanted, crowded = crowded })`);
	assert.equal(out.ready, true, `built after ${out.frames} frames`);
	assert.ok(out.without > 10, `shelf guides that close no quest: ${out.without}`);
	assert.ok(out.with > 10, `shelf guides that close some: ${out.with}`);
	assert.deepEqual(list(out.unwanted), [], 'sources with no closedBy compiled');
	assert.deepEqual(list(out.crowded), [], 'large sources compiled after another in the same frame');
});
