'use strict';
// Performance budget: an evaluation with several guides open in tabs (Fitz's 0.4.4.2 perf probe: five tabs open;
// every evaluation while running, a subzone crossed or a quest updated, took every tab at once in one frame). The
// tab shown is evaluated in the frame that asks; the tabs behind it follow, one a frame, so no frame carries them all.
//
// The scene: the Barrens leveling guide in the active tab and four guides behind it (the next leveling guides,
// Mining and Cooking), a Tauren Warrior at level 20 with Mining and Cooking learnt, walking. The figure: the worst
// single frame from an evaluation asked for (Engine.RequestUpdate) to the end of what it schedules, the fastest of
// ROUNDS rounds, under BUDGET ms. The same reference and scale as perf.test.js (REFERENCE there): a slower or busier
// machine scales the budget.
//
// Needs data/forever (forge data build); skips without it.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { ROOT } = require('./helpers/lua');
const { needs } = require('./helpers/data');
const { buildSimPack, playGuide, luaValue } = require('../tools/lib/playtest');
const { withinBudget } = require('./helpers/profile');
const { assertTiming } = require('./helpers/timing');

const LEVELING = 'forever/horde/02-the-barrens.guide';
const BACKGROUND = ['forever/horde/05-stonetalon-mountains.guide', 'forever/horde/04-the-barrens.guide', 'forever/professions/mining.guide',
	'forever/professions/cooking.guide'];
const skip = needs('quests.json')
	|| ([LEVELING, ...BACKGROUND].some((g) => !fs.existsSync(path.join(ROOT, 'guides', g))) && 'budget guides missing');

const BUDGET = 1.2; // ms, the worst frame of an evaluation
const ROUNDS = 3;
const ASKS = 20;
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

let pack;
process.on('exit', () => pack && pack.dispose());

function measureRound(p, leveling, background) {
	const [r] = playGuide(p, leveling, {
		race: 'Tauren', faction: 'Horde', cls: 'WARRIOR',
		stubs: ['profile.lua'],
		before: 'stub.profile.start()',
		script: `
local P, E, w = stub.profile, Polestar.Engine, stub.world
out = { refs = {} }
-- The clock's step: a reading may be one step high (perf.test.js, at most 1 ms).
local c0, c1 = os.clock(), os.clock()
while c1 == c0 do c1 = os.clock() end
out.resolution = math.min((c1 - c0) * 1000, 1)
${REFERENCE}
w.setLevel(20)
w.learnSkill(186, "Mining", 60, 75)
w.learnSkill(185, "Cooking", 60, 75)
for _, id in ipairs(${luaValue(background)}) do E.OpenTab(id, false) end
stub.advance(3)
out.tabs = #E.GetTabs()
out.active = E.GetGuide() and E.GetGuide().id
reference()
local map, x, y = w.map, w.x, w.y
out.worst, out.frames = 0, {}
collectgarbage("collect")
for i = 1, ${ASKS} do
	w.moveTo(map, x + i * 0.05, y + i * 0.02)
	stub.advance(0.5)
	local t = P.total()
	E.RequestUpdate()
	local worst = P.total() - t
	for _ = 1, 10 do
		local f = P.total()
		stub.advance(0.05)
		local d = P.total() - f
		if d > worst then worst = d end
	end
	out.frames[i] = worst
	if worst > out.worst then out.worst = worst end
end
reference()
emit(out)`,
	});
	return r;
}

test(`an evaluation with four guides behind the tab shown: no frame over ${BUDGET} ms`, { skip }, () => {
	pack = buildSimPack([LEVELING, ...BACKGROUND]);
	const leveling = pack.guides.find((g) => g._ast && g._ast.source === LEVELING);
	const background = BACKGROUND.map((s) => pack.guides.find((g) => g._ast && g._ast.source === s).id);
	const rounds = [];
	for (let i = 0; i < ROUNDS; i++) rounds.push(measureRound(pack, leveling, background));
	for (const r of rounds) {
		assert.equal(r.tabs, 5, 'five tabs open');
		assert.equal(r.active, leveling.id, 'the leveling guide is the tab shown');
	}
	const worst = Math.min(...rounds.map((r) => r.worst));
	const refNow = Math.min(...rounds.flatMap((r) => Object.values(r.refs)));
	const scale = Math.max(1, refNow / REF_BASELINE);
	const resolution = Math.max(...rounds.map((r) => r.resolution));
	const report = `worst evaluation frame ${worst.toFixed(2)} ms (fastest of ${ROUNDS}), budget ${BUDGET} ms, refNow ${refNow.toFixed(3)} ms, clock step ${resolution.toFixed(3)} ms, `
		+ `scale ${scale.toFixed(3)}; frames ${rounds.map((r) => Object.values(r.frames).map((v) => v.toFixed(1)).join(' ')).join(' | ')}`;
	assertTiming(withinBudget(worst, BUDGET, scale, resolution), report);
	console.log(report);
});
