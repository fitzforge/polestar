'use strict';
// Quests that start from an item, across every compiled guide (addon/Polestar_Guides*, Polestar/Experimental). The
// guide window shows such a quest as one row: until the item is in the bags, the collect of the item ("Kill Shadumbra
// for Shadumbra's Head", saying that it starts the quest), then the accept ("in your bags, right-click it"). That
// needs the guide to write the collect right before the accept, in the same step and among the same field work
// (Engine: the reading flow's `starterOf`). An accept the item starts with no such collect reads "Accept" with nothing
// to get first, and a player looks for a quest giver who isn't there (Fitz, Ashenvale, 0.4.4).
//
// Every accept of an item-started quest (the compiled accept's `item`, no giver) is folded into its collect, or its
// step shows only with the item in the bags (`when has <item>`), or UNFOLDED says why. An accept naming a giver for a
// quest forever-db says starts only from an item fails too, as does one the compiler gave an item for a quest whose
// known starts are all NPCs or objects. A listed accept that folds now, or is gone, fails until it is taken off.
//
// Needs Lua 5.1 (lua5.1 or luajit); skips without it.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
let lua = null;
try {
	lua = require('../tools/lib/lua').findLua();
} catch {
	lua = null;
}
const skip = lua ? false : 'no Lua 5.1 (lua5.1 or luajit)';

// "<guide id> <quest>": why that accept is not folded into a collect of its item.
const UNFOLDED = {
	'forever/alliance/02-westfall 184': 'a chance drop in Elwynn, optional: its note says to right-click it if it dropped',
	'forever/alliance/02-westfall 1642': 'the tome comes from the hand-in right before it, at the same NPC: nothing to get first',
	'forever/alliance/03-darkshore-return 968': 'a chance drop, optional: its note says to right-click it if it dropped',
	'forever/alliance/07-thousand-needles 96138': 'a chance drop, optional: its note says to right-click it if it dropped',
	'forever/alliance/30-40/04-stranglethorn-vale 635': "a rare's drop four levels over the player, optional: its note says to leave him unless grouped",
	'forever/alliance/40-50/01b-riverglades 94885': 'a chance drop, optional: its note says to take it only if it dropped',
	'forever/alliance/dwarf/01-dun-morogh 1646': 'the tome comes from the quest before it, handed over by its giver: nothing to get first',
	'forever/horde/40-50/04-tanaris 654': 'the power source is handed over by a quest (Another Power Source? right before it): nothing to get first',
	'forever/horde/40-50/04-tanaris 351': "a rare drop collected (optional) in the area where it drops, accepted at the robot's step",
	'forever/horde/40-50/04-tanaris 4451': 'a rare drop collected (optional) in the area where it drops, accepted later at the outhouse',
	'forever/horde/40-50/05-the-hinterlands 485': "a rare drop collected (optional) in the area where it drops, accepted at the robot's step",
};

const arr = (x) => (Array.isArray(x) ? x : x && typeof x === 'object' ? Object.keys(x).sort((a, b) => a - b).map((k) => x[k]) : []);

// Engine's Own.whoOf: the goals a step's group is made of, by whom they are done with.
const WHO_VERBS = new Set(['accept', 'turnin', 'talk', 'train', 'vendor', 'sethome', 'getfp', 'learn', 'buy', 'auction', 'interact', 'spec']);
function whoOf(g) {
	if (WHO_VERBS.has(g.t)) {
		if (g.npc) return `npc ${g.npc}`;
		if (g.object && !(g.t === 'interact' && g.quest)) return `object ${g.object}`;
	}
	return 'here';
}

// quest -> { item: Set, other: Set } from forever-db's quest_start.
function questStarts() {
	const out = new Map();
	for (const line of fs.readFileSync(path.join(ROOT, 'forever-db', 'data', 'quest_start.jsonl'), 'utf8').split('\n')) {
		if (!line) continue;
		const r = JSON.parse(line);
		if (!out.has(r.quest)) out.set(r.quest, { item: new Set(), other: new Set() });
		out.get(r.quest)[r.kind === 'item' ? 'item' : 'other'].add(r.id);
	}
	return out;
}

test('every quest an item starts reads as one row: the collect of its item right before the accept, or a reason', { skip }, () => {
	const { loadCompiled } = require('../tools/lib/flow/data');
	const { guides } = loadCompiled(path.join(ROOT, 'addon'));
	assert.ok(guides.length > 200, `the compiled guides load (${guides.length})`);
	const starts = questStarts();
	const unfolded = [];
	const givers = [];
	const noItemStart = [];
	const listedSeen = new Set();
	let folded = 0;
	for (const guide of guides) {
		for (const [s, step] of arr(guide.steps).entries()) {
			const goals = arr(step.goals);
			const has = new Set(arr(step.when).filter((w) => w.k === 'has' && !w.neg).map((w) => w.item));
			for (const [a, goal] of goals.entries()) {
				if (goal.t !== 'accept') continue;
				const known = starts.get(goal.quest);
				const at = `${guide.id} step ${s + 1} accept ${goal.quest}`;
				if (!goal.item || goal.npc || goal.object) {
					if (known && known.item.size && !known.other.size && (goal.npc || goal.object)) givers.push(`${at}: names ${goal.npcName || goal.objName}, starts from item ${[...known.item]}`);
					continue;
				}
				if (known && !known.item.size && known.other.size) noItemStart.push(`${at}: item ${goal.item}, but it starts from ${[...known.other]}`);
				let c = a - 1;
				while (c >= 0 && !(goals[c].t === 'collect' && goals[c].item === goal.item && !goals[c].quest)) c--;
				const sameGroup = c >= 0 && goals.slice(c, a + 1).every((g) => whoOf(g) === 'here');
				const key = `${guide.id} ${goal.quest}`;
				if (sameGroup) {
					folded++;
					if (UNFOLDED[key]) listedSeen.add(`${key} (folds now)`);
				} else if (has.has(goal.item)) {
					if (UNFOLDED[key]) listedSeen.add(`${key} (its step shows only with the item)`);
				} else if (UNFOLDED[key]) {
					listedSeen.add(key);
				} else {
					unfolded.push(c >= 0 ? `${at}: the collect of item ${goal.item} is in another group` : `${at}: no collect of item ${goal.item} before it in its step`);
				}
			}
		}
	}
	assert.ok(folded >= 60, `item-started quests fold into their collect (${folded})`);
	assert.deepEqual(unfolded, [], 'accepts an item starts that read as "Accept" with nothing to get first: write `collect <item>` right before them');
	assert.deepEqual(givers, [], 'accepts naming a giver for a quest an item starts: `accept <quest> item <item>`');
	assert.deepEqual(noItemStart, [], 'accepts given an item for a quest an NPC or object starts');
	const stale = Object.keys(UNFOLDED).filter((k) => !listedSeen.has(k)).concat([...listedSeen].filter((k) => k.includes('(')));
	assert.deepEqual(stale, [], 'UNFOLDED entries that fold now or are gone: take them off');
});
