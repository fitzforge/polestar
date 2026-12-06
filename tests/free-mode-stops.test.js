'use strict';
// Quests done at one place are one stop in Free mode (#5078; Polestar_FreeMode/Order.lua Order.Stops, Free.lua): Fitz
// at Roguefeather Den with Test of Endurance (Grenka Bloodscreech) and Stop the Screeching (the den's Windcallers and
// Roguefeathers) had them as two steps, the arrow going from one to the other as kills counted. Now one step with each
// quest's objectives under its name, the step named by the place; once a quest is finished its hand-in is a stop of
// its own.
// The Codex is tests/fixtures/codex/free-mode.json plus the den, scaled down into Hale's Reach (map 9001): Grenka and
// the harpies around 20,70, Dorn Plainstalker (Test of Endurance's hand-in) at 70,30, Jandia (Stop the Screeching's)
// at 45,55.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
const npc = (id, name, x, y) => ({ id, name, level: 20, levelMax: 20, faction: null, rare: false, elite: false, boss: false, instance: null, roles: [],
	spawns: [{ map: 9001, x, y, f: 'e' }] });
Object.assign(codex.npcs, {
	5301: npc(5301, 'Grenka Bloodscreech', 20, 70), 5302: npc(5302, 'Screeching Windcaller', 21, 71), 5303: npc(5303, 'Screeching Roguefeather', 19, 69),
	5304: npc(5304, 'Dorn Plainstalker', 70, 30), 5305: npc(5305, 'Jandia', 45, 55),
});
const quest = (id, title, end, objectives, xp) => ({ id, title, level: 20, minLevel: 15, faction: 'A', races: null, classes: null,
	start: { npc: [end], object: [], item: [] }, end: { npc: [end], object: [] }, objectives, pre: [], preAny: [], zone: 9001, rewards: [], choices: [], xp });
Object.assign(codex.quests, {
	7301: quest(7301, 'Test of Endurance', 5304, [{ type: 'kill', id: 5301, count: 1, text: 'Grenka Bloodscreech' }], 2450),
	7302: quest(7302, 'Stop the Screeching', 5305, [{ type: 'kill', id: 5302, count: 5, text: 'Screeching Windcaller' }, { type: 'kill', id: 5303, count: 5, text: 'Screeching Roguefeather' }], 2450),
});
const pack = writeCodexPack(codex);
after(() => pack.cleanup());

const maps = Object.entries(codex.frames)
	.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
	.join('\n');

function run(script, explored = true) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 22, 72)
${explored ? 'w.addArea(9001, 15, 65, 25, 75, 4100); w.areas[4100] = "Roguefeather Den"; w.explore(4100)' : ''}`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
w.accept(7301, { { text = "Grenka Bloodscreech slain: 0/1", required = 1 } }, "Test of Endurance")
w.accept(7302, { { text = "Screeching Windcaller slain: 0/5", required = 5 }, { text = "Screeching Roguefeather slain: 0/5", required = 5 } }, "Stop the Screeching")
w.accept(7003, { { text = "Marsh Lurker slain: 0/6", required = 6 } }, "Lurkers in the Marsh")
stub.advance(1)
assert(F.Start())
stub.advance(1)
local function titles()
	local out = {}
	for i = 1, E.GetStepCount() do out[i] = E.GetStepView(i).title end
	return out
end
local function goals(i)
	local out = {}
	for _, g in ipairs(E.GetGuide().steps[i].goals) do out[#out + 1] = g.t .. (g.quest and (" " .. g.quest) or "") .. (g.heading and (" " .. g.text) or "") end
	return out
end
${script}`,
	}).emitted;
}

test('two quests at one den are one stop, named by the den, each quest\'s objectives under its name (#5078)', () => {
	const [o] = run(`emit({ titles = titles(), goals = goals(1), live = E.GetStepView(E.GetStepIndex()).title, quests = E.GetStepView(1).quests })`);
	assert.equal(o.titles[0], 'Roguefeather Den', o.titles.join(' | '));
	assert.equal(o.quests, 2, '"2 quests" under the title');
	assert.deepEqual(o.goals, ['note Test of Endurance', 'kill 7301', 'note Stop the Screeching', 'kill 7302', 'kill 7302']);
	assert.equal(o.live, o.titles[0]);
	assert.ok(o.titles.includes('Lurkers in the Marsh'), 'the marsh, far off, is its own stop');
});

test('kills counting keep the one stop; a quest finished leaves it for its own hand-in', () => {
	const [kills, done] = run(`
w.progress(7302, 1, 3)
w.progress(7302, 2, 4)
stub.advance(1)
emit({ titles = titles() })
w.progress(7301, 1, 1)
stub.advance(1)
emit({ titles = titles(), goals = goals(1) })`);
	assert.equal(kills.titles[0], 'Roguefeather Den');
	assert.ok(!done.titles.includes('Roguefeather Den'), done.titles.join(' | '));
	assert.ok(done.titles.includes('Stop the Screeching'));
	assert.ok(done.titles.includes('Test of Endurance'), 'its hand-in at Dorn, a stop of its own');
});

test('a stop where no area is explored is named by its zone', () => {
	const [o] = run(`emit({ titles = titles() })`, false);
	assert.equal(o.titles[0], "Hale's Reach", o.titles.join(' | '));
});
