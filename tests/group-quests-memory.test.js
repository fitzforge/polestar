'use strict';
// #5454: a full garbage collection goes over every Lua object the client holds. The group quests list (Options,
// Install's Groups page) needs each leveling guide's escorts; it got them from the guide's whole layout (its
// accepts, hand-ins, NPCs and step index), built and kept for every guide of the faction: 32 layouts, 2.8 MB.
// The escorts are now worked out on their own, and the list leaves no layout behind.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon, tocFiles } = require('./helpers/lua');

test('listing the group quests keeps no layout of every guide in memory (#5454)', () => {
	for (const [faction, race, cls] of [['Alliance', 'Human', 'WARRIOR'], ['Horde', 'Orc', 'WARRIOR']]) {
		const part = `Polestar_Guides_${faction}`;
		const [out] = runAddon({
			stubs: ['stub_world.lua', 'stub_packs.lua'],
			before: `stub.packs[${JSON.stringify(part)}] = { ${tocFiles(part).map((f) => JSON.stringify(f)).join(', ')} }
local w = stub.world
w.race, w.raceName, w.faction, w.class, w.className, w.level = "${race}", "${race}", "${faction}", "${cls}", "Warrior", 20`,
			addons: ['Polestar', 'Polestar_Guides'],
			login: true,
			script: `
local function full() for _ = 1, 4 do collectgarbage("collect") end return collectgarbage("count") end
local E = Polestar.Engine
local before = full()
local list = E.GroupQuests()
local escorts = 0
for _, q in ipairs(list) do if q.escort then escorts = escorts + 1 end end
emit({ quests = #list, escorts = escorts, kept = full() - before })`,
		}).emitted;
		assert.ok(out.quests > 10 && out.escorts > 0, `${faction}: the list has group quests and escorts: ${JSON.stringify(out)}`);
		assert.ok(out.kept < 256, `${faction}: the group quests list keeps ${out.kept.toFixed(0)} KiB, over 256`);
	}
});
