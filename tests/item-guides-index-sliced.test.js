'use strict';
// An item's tooltip lists every guide whose quests still use it (Engine.ItemGuides, Own.ahead.all in
// Core/Engine.lua). The index of every guide builds after the first item tooltip a share of a frame at a time,
// as Unlocks' and Closes' do: never in combat, a side shelf read from its source only when it names an item,
// a large source compiled first in its frame. The shipped guides, a level 30 Human.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const list = (v) => (Array.isArray(v) ? v : Object.values(v ?? {}));

const run = (script) => runAddon({
	stubs: ['stub_world.lua'],
	before: `local w = stub.world
w.race, w.raceName, w.raceID, w.faction = "Human", "Human", 1, "Alliance"
w.setLevel(30)`,
	addons: ['Polestar', 'Polestar_Guides', 'Polestar_Guides_Alliance'],
	login: true,
	script: `
P, E, G = Polestar, Polestar.Engine, Polestar.Guides
-- The other indexes first, so the frames below are this one's alone.
P.Unlocks.BuildNow(); P.Closes.BuildNow()
local function ours() local t = debug.traceback(); return t:find("Engine.lua", 1, true) ~= nil end
reads, compiled, frameNo = 0, {}, 0
local readSteps = G.ReadSteps
G.ReadSteps = function(...) if ours() then reads = reads + 1 end; return readSteps(...) end
local load = loadstring
loadstring = function(src, name, ...)
	if ours() then
		compiled[#compiled + 1] = { id = name, bytes = #src, frame = frameNo, wanted = src:find("item = ", 1, true) ~= nil }
	end
	return load(src, name, ...)
end
function frame() frameNo = frameNo + 1; stub.now = stub.now + 0.016; stub.frameTimers() end
-- A quest's item from a guide this character can take, for the checks below.
function questItem()
	local player = P.Compat.GetPlayerInfo()
	for _, h in ipairs(G.List()) do
		local def = G.Get(h.id)
		if def and not rawget(def, "stepsSrc") and G.GuideMatches(def, player) then
			for _, st in ipairs(def.steps) do
				if not st.only then
					for _, g in ipairs(st.goals) do
						if g.t == "collect" and g.quest and type(g.item) == "number" and not g.only then return g.item, g.quest, h.id end
					end
				end
			end
		end
	end
end
${script}`,
}).emitted;

test('the first item tooltip reads no guide; the index builds a share of a frame at a time, never in combat, and keeps little', () => {
	const [out] = run(`
local item, quest, guide = questItem()
collectgarbage("collect"); collectgarbage("collect")
local base = collectgarbage("count")
E.ItemGuides(item)
local first = E.ItemGuidesPending()
local firstReads = reads
stub.inCombat = true
for _ = 1, 30 do frame() end
local fightReads = reads
stub.inCombat = false
-- The frame clock runs with what a frame allocates (1 ms per 256 KB), so the slices are the same on any machine.
local clock = debugprofilestop
debugprofilestop = function() return collectgarbage("count") / 256 end
collectgarbage("collect"); collectgarbage("stop")
local frames, worst = 0, 0
while E.ItemGuidesPending() and frames < 5000 do
	local before = collectgarbage("count")
	frame()
	frames = frames + 1
	worst = math.max(worst, (collectgarbage("count") - before) / 1024)
end
collectgarbage("restart")
debugprofilestop = clock
collectgarbage("collect"); collectgarbage("collect")
local kib = collectgarbage("count") - base
local listed = false
for _, e in ipairs(E.ItemGuides(item) or {}) do if e.guide.id == guide then listed = true end end
stub.world.completed[quest] = true
local after = false
for _, e in ipairs(E.ItemGuides(item) or {}) do if e.guide.id == guide and e.far then after = true end end
local crowded, last, unwanted = {}, {}, {}
for _, c in ipairs(compiled) do
	if c.bytes >= 256 * 1024 and last.frame == c.frame then crowded[#crowded + 1] = c.id end
	if not c.wanted then unwanted[#unwanted + 1] = c.id end
	last = c
end
emit({ firstReads = firstReads, scanning = first, fightReads = fightReads, frames = frames,
	worst = worst, kib = kib, reads = reads, compiled = #compiled, listed = listed, after = after,
	unwanted = unwanted, crowded = crowded })`);
	console.log(`first tooltip and index: ${out.kib.toFixed(0)} KiB kept, ${out.reads} guides read, ${out.compiled} sources compiled, ${out.frames} frames, worst ${out.worst.toFixed(2)} MB`);
	assert.equal(out.firstReads, 0, 'the first tooltip reads no guide');
	assert.equal(out.scanning, true, 'it says the guides are being looked through');
	assert.equal(out.fightReads, 0, 'nothing is read in combat');
	assert.ok(out.frames >= 5 && out.frames < 5000, `built over ${out.frames} frames`);
	assert.ok(out.reads > 100, `every guide looked at once: ${out.reads}`);
	assert.ok(out.worst < 4, `the largest frame grew the Lua heap by ${out.worst.toFixed(1)} MB`);
	assert.ok(out.kib < 1024, `the first tooltip and the index keep ${out.kib.toFixed(0)} KiB`);
	assert.deepEqual(list(out.unwanted), [], 'sources that name no item compiled');
	assert.deepEqual(list(out.crowded), [], 'large sources compiled after another in the same frame');
	assert.equal(out.listed, true, 'a quest item lists its guide');
	assert.equal(out.after, false, 'and no longer once the quest is handed in');
});
