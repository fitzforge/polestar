'use strict';
// The quest guides index (addon/Polestar/Quests/QuestGuides.lua) after login
// and after a pack loads, with our guides (Polestar_Guides) as in game, for a
// level 30 Orc Warrior: the CPU time and the Lua memory it allocates (the
// collector stopped, so every byte made counts, garbage included). Through
// 0.4.4.2 every build read every guide's steps in and prepared them, right
// after the loading screen and again at each GUIDES_REGISTERED or
// PACKS_CHANGED: 253 ms and 27.8 MB here, each time. Now a guide is read once
// a session, as its source writes it, and only when it has a quest: 102 ms and
// 14.5 MB the first time, 3 ms and 0.2 MB a rebuild. The memory budgets are
// the allocator's count, the same on any machine; the time budgets follow
// tests/helpers/timing.js.

const { test } = require('node:test');
const { runAddon } = require('./helpers/lua');
const assert = require('node:assert/strict');
const { assertTiming } = require('./helpers/timing');

const BUDGET = { firstMs: 150, firstKB: 20 * 1024, againMs: 20, againKB: 1024 };

test('the quest guides index: the first build and a rebuild stay within their budgets', (t) => {
	const [got] = runAddon({
		stubs: ['stub_world.lua'],
		before: `local w = stub.world
w.faction, w.race, w.raceName, w.class, w.className = "Horde", "Orc", "Orc", "WARRIOR", "Warrior"
w.level = 30`,
		addons: ['Polestar', 'Polestar_Guides'],
		script: `
local QG = Polestar.QuestGuides
-- off through the login, so the first build below is the login's own
Polestar.Set("qol.questGuides", false)
stub.login()
Polestar.Set("qol.questGuides", true)
local function measure(fn)
	collectgarbage("collect")
	collectgarbage("stop")
	local k0, c0 = collectgarbage("count"), os.clock()
	fn()
	local ms, kb = (os.clock() - c0) * 1000, collectgarbage("count") - k0
	collectgarbage("restart")
	return ms, kb
end
local out = {}
out.firstMs, out.firstKB = measure(QG.BuildNow)
-- a pack loads: the index is built again
out.againMs, out.againKB = measure(function() Polestar.Fire("PACKS_CHANGED", "guides") QG.BuildNow() end)
out.quests = 0
for q = 1, 100000 do local l = QG.For(q) if l and #l > 0 then out.quests = out.quests + 1 end end
emit(out)`,
	}).emitted;
	const f = (v) => v.toFixed(1);
	t.diagnostic(`first build ${f(got.firstMs)} ms ${f(got.firstKB / 1024)} MB; rebuild ${f(got.againMs)} ms ${f(got.againKB / 1024)} MB; ${got.quests} quests indexed`);
	assert.ok(got.quests > 100, `the index has the guides' quests (${got.quests})`);
	assert.ok(got.firstKB <= BUDGET.firstKB, `first build allocates ${f(got.firstKB / 1024)} MB, budget ${BUDGET.firstKB / 1024} MB`);
	assert.ok(got.againKB <= BUDGET.againKB, `a rebuild allocates ${f(got.againKB / 1024)} MB, budget ${BUDGET.againKB / 1024} MB`);
	assertTiming(got.firstMs <= BUDGET.firstMs, `first build ${f(got.firstMs)} ms, budget ${BUDGET.firstMs} ms`);
	assertTiming(got.againMs <= BUDGET.againMs, `a rebuild ${f(got.againMs)} ms, budget ${BUDGET.againMs} ms`);
});
