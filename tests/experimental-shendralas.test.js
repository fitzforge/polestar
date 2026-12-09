'use strict';
// The Shen'dralas guide (guides/forever/40-50/shendralas.guide, both factions' route), compiled with the
// reference data: the order players' recordings support, pinned so an edit can't undo it unseen.
//
// Needs data/forever (forge data build); skips without it.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { DATA, ROOT } = require('../tools/lib/paths');
const { buildSimPack, playGuide } = require('../tools/lib/playtest');

const skip = needs('quests.json', 'npcs.json', 'objects.json', 'items.json', 'map-frames.json');

let list;
// The guide's goals in order, as { step, goal }.
function goals() {
	if (!list) {
		const file = path.join(ROOT, 'guides', 'forever', '40-50', 'shendralas.guide');
		const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], loadData(DATA));
		assert.equal(guides.length, 1, 'the guide compiles');
		list = guides[0].steps.flatMap((step) => step.goals.map((goal) => ({ step, goal })));
	}
	return list;
}
const first = (pred, what) => {
	const i = goals().findIndex(({ goal }) => pred(goal));
	assert.ok(i >= 0, `${what} is in the guide`);
	return i;
};
const is = (t, quest) => (g) => g.t === t && g.quest === quest;

test("Shen'dralas: Mordent's pylons come in the order he offers them, each after the hand-in before it", { skip }, () => {
	const order = [
		[is('accept', 92914), 'Strange Pylons taken'],
		[is('turnin', 92914), 'Strange Pylons handed in'],
		[is('accept', 96010), 'Fragments of the Pylons taken'],
		[is('turnin', 96010), 'Fragments of the Pylons handed in'],
		[is('accept', 96018), 'Powering the Pylons taken'],
		[is('turnin', 96018), 'Powering the Pylons handed in'],
		[is('accept', 93016), 'A Brief History Lesson taken'],
		[is('accept', 93394), 'Meeting the Magister taken'],
		[is('turnin', 93394), 'Meeting the Magister handed in'],
	].map(([pred, what]) => first(pred, what));
	assert.deepEqual([...order].sort((a, b) => a - b), order, 'each comes after the one before it');
	assert.equal(goals()[order[0]].goal.object, 577959, 'Strange Pylons starts at the western pylon');
});

test("Shen'dralas: the temple's quests wait for Meeting the Magister, as the only recorded player had them", { skip }, () => {
	const met = first(is('turnin', 93394), 'Meeting the Magister handed in');
	assert.ok(first(is('accept', 93341), 'Forlorn Gardens taken') > met, 'Mithera after Kirandis');
	const lateBiraxas = goals().findIndex(({ goal }, i) => i > met && is('accept', 99257)(goal));
	assert.ok(lateBiraxas > met, 'Biraxas is offered again after Kirandis');
	// 0.4.0 fix round: A Heart of Crystal (a non-elite Decrepit Pylon Protector by the road, 3,600 XP; 2 recorded players
	// did it) is part of both routes, no longer optional.
	for (const { goal } of goals().filter(({ goal }) => is('accept', 99257)(goal))) assert.ok(!goal.optional, 'taken by the route');
});

// Each repair is its own quest log line, done with the Pile of Pylon Parts (271882): Forever's quest data has it as
// the item Powering the Pylons hands over, the client's item effect table ties Repair and Recharge Pylon (1289727) to
// it, with four Coalesced Mana Crystals as the spell's reagent, and 7 people's recordings show the Pile used at the
// pylons. All 79 recorded repairs ticked on that spell, 25 with no Decrepit Pylon Protector killed in the minute
// before, so the line is a use of the Pile, not a kill (#4135).
test("Shen'dralas: each pylon repair is a use of the Pile of Pylon Parts at that pylon, counted by its quest log line, after the Mana Sieve (#4135)", { skip }, () => {
	const sieve = first((g) => g.t === 'collect' && g.item === 255662, 'the Mana Sieve');
	const repairs = goals().map(({ goal }, i) => ({ goal, i })).filter(({ goal }) => goal.quest === 96018 && (goal.oi === 2 || goal.oi === 3));
	assert.ok(!goals().some(({ goal }) => goal.t === 'kill' && goal.quest === 96018), 'no Protector kill counts for the quest');
	assert.equal(repairs.length, 2, 'two repairs');
	for (const { goal, i } of repairs) {
		assert.ok(i > sieve, 'after the Mana Sieve');
		assert.equal(goal.t, 'use');
		assert.equal(goal.item, 271882, 'the Pile of Pylon Parts');
		assert.equal(goal.map, 2652);
	}
	assert.deepEqual(repairs.map(({ goal }) => goal.oi), [2, 3], 'Western pylon repaired, then Eastern pylon repaired');
	assert.ok(repairs[0].goal.x < 50 && repairs[1].goal.x > 70, 'the western pylon, then the eastern one');
});

// Strange Pylons' second quest log line, Eastern pylon found, ticks as the player rides up to the eastern pylon
// (forever-db/corrections/quests.json). Its step of places only became a hidden via in 0.4.4 (#4467), and the
// arrow dropped it once the player stood nearer the temple, so the guide went from the western pylon straight to
// the temple (#5279, #5164): it stays a step, and the guide passes it at the pylon.
// CI's public data predates Shen'dralas' quests: the guide compiles there only with the release data.
const pylons = !skip && Boolean(JSON.parse(fs.readFileSync(path.join(DATA, 'quests.json'), 'utf8'))[92914]);
test("Shen'dralas: after Strange Pylons, the eastern pylon before the temple (#5279, #5164)", { skip: skip || (!pylons && "release data only: no Shen'dralas quests in this data") }, () => {
	const pack = buildSimPack(['forever/40-50/shendralas.guide']);
	try {
		// Compiled alone, its `next` guides are not in the pack.
		assert.deepEqual(pack.diag.errors.filter((e) => !e.message.startsWith('`next`')), []);
		const guide = pack.guides[0];
		const east = guide.steps.findIndex((s) => s.goals.some((g) => g.t === 'goto' && g.x === 73.2 && g.y === 23.2));
		assert.ok(east >= 0, 'the eastern pylon step is in the guide');
		assert.ok(guide.steps[east + 1].goals.some(is('complete', 92914)), 'the temple step comes right after it');
		const [atWest, atEast] = playGuide(pack, guide, { race: 'Human', faction: 'Alliance', cls: 'ROGUE',
			before: 'w.level = 44; w.moveTo(2652, 43.61, 34.29)',
			script: `local E, w = Polestar.Engine, stub.world
				local n = 0
				while E.GetStepIndex() < ${east} and n < 50 do E.Skip(); stub.advance(0.3); n = n + 1 end
				w.accept(92914, { { type = "event", fulfilled = 1 }, { type = "event" }, { type = "event" } }, "Strange Pylons")
				stub.advance(1)
				local wp = E.GetWaypoint()
				emit({ step = E.GetStepIndex(), x = wp and wp.x, y = wp and wp.y })
				w.moveTo(2652, 73.01, 23.64); w.progress(92914, 2, 1); stub.advance(1)
				emit({ step = E.GetStepIndex() })`,
		});
		assert.deepEqual(atWest, { step: east + 1, x: 73.2, y: 23.2 }, 'the arrow leads to the eastern pylon');
		assert.deepEqual(atEast, { step: east + 2 }, 'on to the temple once the pylon is found');
	} finally { pack.dispose(); }
});
