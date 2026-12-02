'use strict';
// A doorway or a building's stairs (#5019: up and down the stairs of Southshore's Town Hall, "a crazy lagspike"): each
// step in or out sends ZONE_CHANGED and ZONE_CHANGED_INDOORS. Each of them planned the arrow's whole journey again
// (Southshore to Silverpine Forest, twice a step) and ranked every candidate place again. Standing within 50 yards of
// where the route was planned, on its map, the journey stands; walking on past that, or onto another map, plans again
// at once.
//
// The scene: a Human at level 33 at the Town Hall's door, the arrow on a point in Silverpine Forest, the journey on
// (nav.travel). The budget: the worst frame of a step in or out (the events and the frames after them), the fastest
// of ROUNDS rounds, under BUDGET ms, with the same reference and scale as perf.test.js (REFERENCE there).
//
// Needs data/forever (forge data build); skips without it.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { ROOT } = require('./helpers/lua');
const { needs } = require('./helpers/data');
const { buildSimPack, playGuide } = require('../tools/lib/playtest');
const { withinBudget } = require('./helpers/profile');
const { assertTiming } = require('./helpers/timing');

const GUIDE = 'forever/alliance/30-40/01-hillsbrad-foothills.guide';
const skip = needs('quests.json') || (!fs.existsSync(path.join(ROOT, 'guides', GUIDE)) && 'budget guide missing');

const BUDGET = 2; // ms, the worst frame of a step through the door
const ROUNDS = 3;
const STEPS = 20;
const REF_BASELINE = 5.3; // perf.test.js's

const REFERENCE = `
local refFrame = CreateFrame("Frame")
refFrame:RegisterEvent("POLESTAR_TEST_REFERENCE")
local refText = {
	"Kobold Vermin slain: 3/10", "Gold Dust: 1/5", "Tough Wolf Meat: 4/8", "Plainstrider Beak: 0/7",
	"Bring the meat to Grull Hawkwind", "Speak with Thrall in Orgrimmar", "Zhevra Hooves: 2/4", "Explore the Crossroads",
}
local refLine
refFrame:SetScript("OnEvent", function(_, _, i)
	local rows = {}
	for k = 1, #refText do
		local text = refText[k]
		local name, have, need = text:match("^(.-): (%d+)/(%d+)$")
		rows[k] = { name = name or text, done = have ~= nil and tonumber(have) >= tonumber(need),
			key = (text:lower():gsub("%W", "")) }
	end
	table.sort(rows, function(a, b) return a.key < b.key end)
	local dx, dy = i % 100 - 50, i % 37 - 18
	refLine = string.format("%s (%s) %.1f yd", rows[1].name, rows[1].done and "done" or "open", math.sqrt(dx * dx + dy * dy))
end)
local function reference()
	collectgarbage("collect")
	local t = stub.profile.total()
	for i = 1, 5000 do stub.fire("POLESTAR_TEST_REFERENCE", i) end
	out.refs[#out.refs + 1] = (stub.profile.total() - t) / 10
end
`;

// The scene, then `script` with `step(inside)` (a step through the door: the events and half a second of frames ->
// its worst frame) and `plans()` (the journey's plans so far).
function scene(p, g, script) {
	const [r] = playGuide(p, g, {
		race: 'Human', faction: 'Alliance', cls: 'WARRIOR',
		stubs: ['profile.lua'],
		before: 'stub.profile.start()',
		script: `
local P, E, N, w = stub.profile, Polestar.Engine, Polestar.Nav, stub.world
out = { refs = {} }
local c0, c1 = os.clock(), os.clock()
while c1 == c0 do c1 = os.clock() end
out.resolution = math.min((c1 - c0) * 1000, 1)
${REFERENCE}
w.setLevel(33)
Polestar.Set("nav.travel", true)
local planned = 0
local planRoute = N.PlanRoute
N.PlanRoute = function(...) planned = planned + 1 return planRoute(...) end
function plans() return planned end
w.moveTo(1424, 49.41, 59.12)
w.zone, w.subzone, w.indoors = "Hillsbrad Foothills", "Southshore", false
N.SetTarget(1421, 68.6, 45.2, "Image of Archmage Modera")
stub.advance(3)
function step(inside, x)
	local t = P.total()
	w.moveTo(1424, x or (inside and 49.17 or 49.41), 59.12)
	w.indoors = inside
	w.subzone = inside and "Southshore Town Hall" or "Southshore"
	stub.fire("ZONE_CHANGED")
	stub.fire("ZONE_CHANGED_INDOORS")
	local worst = P.total() - t
	for _ = 1, 10 do
		local f = P.total()
		stub.advance(0.05)
		local d = P.total() - f
		if d > worst then worst = d end
	end
	return worst
end
${script}
emit(out)`,
	});
	return r;
}

let pack, guide;
function load() {
	if (!pack) {
		pack = buildSimPack([GUIDE]);
		guide = pack.guides.find((x) => x._ast && x._ast.source === GUIDE);
	}
	return [pack, guide];
}
process.on('exit', () => pack && pack.dispose());

test(`up and down a building's stairs: no frame over ${BUDGET} ms, the journey planned again only on walking on`, { skip }, () => {
	const [p, g] = load();
	const rounds = [];
	for (let i = 0; i < ROUNDS; i++) {
		rounds.push(scene(p, g, `
reference()
collectgarbage("collect")
local before = plans()
out.worst, out.frames = 0, {}
for i = 1, ${STEPS} do
	local d = step(i % 2 == 1)
	out.frames[i] = d
	if d > out.worst then out.worst = d end
end
out.plans = plans() - before
reference()`));
	}
	const worst = Math.min(...rounds.map((r) => r.worst));
	const refNow = Math.min(...rounds.flatMap((r) => Object.values(r.refs)));
	const scale = Math.max(1, refNow / REF_BASELINE);
	const resolution = Math.max(...rounds.map((r) => r.resolution));
	const report = `worst stair-step frame ${worst.toFixed(2)} ms (fastest of ${ROUNDS}), budget ${BUDGET} ms, plans ${rounds.map((r) => r.plans).join(', ')} `
		+ `in ${STEPS} steps, refNow ${refNow.toFixed(3)} ms, clock step ${resolution.toFixed(3)} ms, scale ${scale.toFixed(3)}; `
		+ `frames ${rounds.map((r) => Object.values(r.frames).map((v) => v.toFixed(1)).join(' ')).join(' | ')}`;
	for (const r of rounds) assert.equal(r.plans, 0, `the journey stands while the player stays at the door: ${report}`);
	assertTiming(withinBudget(worst, BUDGET, scale, resolution), report);
	console.log(report);
});

test('walking on past 50 yards, or onto another map, plans the journey again at once', { skip }, () => {
	const [p, g] = load();
	const [out] = [scene(p, g, `
local n = plans()
step(true)
out.door = plans() - n
-- 3% of Hillsbrad's 3200 yd width: about 96 yd down the road, then a subzone change
n = plans()
step(false, 49.41 - 3)
out.walked = plans() - n
-- Alterac Mountains: another map
n = plans()
w.moveTo(1416, 40, 80)
w.setZone("Alterac Mountains", "")
stub.advance(0.5)
out.map = plans() - n`)];
	assert.equal(out.door, 0, 'a step in at the door plans nothing');
	assert.ok(out.walked >= 1, `a subzone change 96 yards on plans again (${out.walked})`);
	assert.ok(out.map >= 1, `another map plans again (${out.map})`);
});
