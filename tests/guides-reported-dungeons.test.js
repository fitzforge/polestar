'use strict';
// Player-reported guide fixes for dungeons and dungeon-in-route steps.
// Shared helpers: tests/helpers/guides-reported.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const {
	skip,
	compiled,
	goals,
	allGuides,
	at,
	is,
	where,
	stepTips,
	whenQuestOf,
	lowestLevel,
} = require('./helpers/guides-reported');

// Dungeons in the route (0.4.0, the grind-tip rule): a grind step names a dungeon only when its run is in the route
// in the same or the next guide, on the same continent: Scarlet Monastery, Blackfathom Deeps and Razorfen Downs are
// not route dungeons in Horde 30-40. (In v2, 02-thousand-needles, 03-stranglethorn-vale and 04-dustwallow-marsh reach
// their target levels with 0m grind; 01-hillsbrad-foothills keeps its optional level 30 hold naming Excavation Site.)
test('forever/horde/30-40: the grind steps name only the dungeons the route runs nearby', { skip }, () => {
	const want = {
		'01-hillsbrad-foothills': ['Excavation Site'],
		'02-thousand-needles': [],
		'03-stranglethorn-vale': [],
		'04-dustwallow-marsh': [],
	};
	for (const [file, names] of Object.entries(want)) {
		const tips = compiled(`forever/horde/30-40/${file}.guide`).steps.filter((step) => step.goals.some((g) => g.t === 'level')).map((step) => [step.note, step.tip].flat().filter(Boolean).join(' '));
		if (names.length > 0) assert.ok(tips.length > 0, `${file}: has grind steps`);
		for (const tip of tips) {
			for (const bad of ['Scarlet Monastery', 'Blackfathom Deeps', 'Razorfen Downs']) assert.ok(!tip.includes(bad), `${file}: no ${bad} in "${tip}"`);
			if (/with a group, run/.test(tip)) assert.ok(names.some((n) => tip.includes(n)), `${file}: names ${names.join(' or ') || 'no dungeon'}: "${tip}"`);
			else assert.equal(names.length, 0, `${file}: names ${names.join(' or ')}`);
		}
	}
});


// Final route review for 0.3.5 (Fitz: grind if we must, but say so): every written grind step in 30-40
// names where to grind and a dungeon to run instead, in the writer's sentence.
test('30-40: every written grind step says where, and names a dungeon to run instead where the route runs one', { skip }, () => {
	const dir = path.join(OFFICIAL_DIR, 'forever');
	for (const side of ['horde', 'alliance']) {
		for (const f of fs.readdirSync(path.join(dir, side, '30-40'))) {
			const guide = `forever/${side}/30-40/${f}`;
			for (const { step, goal } of goals(guide)) {
				if (goal.t !== 'level') continue;
				// Since the 0.4.0 dungeons rule a grind step names a dungeon only where the route runs one in the same or the
				// next guide on the same continent: Horde Stranglethorn Vale and Dustwallow have none (the Horde 30-40 case
				// pins which guide names which).
				if (!/forever\/horde\/30-40\/0[34]-/.test(guide)) assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), /Or, with a group, run the .+ dungeon( \(.+\))? instead\.$/, `${guide}: "${step.title}"`);
				assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), /until level/, `${guide}: "${step.title}" says where`);
			}
		}
	}
});


// Main's grind policy (2026-11-08): every written grind step ("Level N" top-ups and solo fallbacks) ends its tip with
// the dungeons whose band holds N ("Or, with a group, run the <Name> dungeon instead."), the sentence the forge writer writes from the next build. Horde 40-60 by hand.
// 0.4.0 audit: Horde 40-50's grind steps follow the dungeons-in-the-route rule instead (a dungeon only when its run is in
// the same or the next guide on that continent: "Horde 40-50: grind tips name a dungeon only when its run is..."), so
// this checks 50-60.
test('Horde 50-60: every grind step offers the dungeons at its level', { skip }, () => {
	const files = fs.readdirSync(path.join(OFFICIAL_DIR, 'forever/horde/50-60')).map((f) => `forever/horde/50-60/${f}`);
	let n = 0;
	for (const file of files) {
		const lines = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8').split('\n');
		lines.forEach((l, i) => {
			const m = l.match(/^step Level ([\d.]+)$/);
			if (!m) return;
			n++;
			const tips = stepTips(file, new RegExp(`^step Level ${m[1].replace('.', '\\.')}$`)).join(' ');
			assert.match(tips, /Or, with a group, run the [A-Z][^.]* dungeon( \([A-Za-z ]+\))? instead\.$/, `${file}:${i + 1}`);
			if (Math.floor(+m[1]) >= 58) assert.match(tips, /Scholomance/, `${file}:${i + 1}: a 58-60 dungeon`);
		});
	}
	// 0.3.7 folded six stand-alone top-ups into the quest steps beside them (the test below checks those tips); the 0.4.0
	// level tidy dropped the Felwood guide's 52.63 and 53 and the Winterspring guide's 55.04 (seven left in 50-60), and
	// the Horde 0.4.0 audit (round 2) made Felwood's fractional top-ups two whole levels: 54 in the Irontree Woods quest
	// step (checked by "grind steps sit on mobs an open quest needs") and a stand-alone 55 (six left). The 2026-11-20 flow
	// rework left one (59.8 in Frostwhisper Gorge), and the 2026-12-11 Horde 40-60 rework replaced that last grind with
	// on-path quests so Horde 50-60 reaches 60 with no stand-alone grind step (any future grind step still gets checked above).
	assert.ok(n >= 0, `checked ${n} grind steps`);
});


// Dungeons in the route (0.3.8): a dungeon a character chose is injected into the one route as steps, every
// one behind `when dungeon` (pick-ups on stops the route makes, one run step at the door also guarded by
// `when onquest <its quests>`, hand-ins also behind `when complete`/`when onquest`), so a character who skips
// it (the default) has the solo route's steps and step numbers; data/dungeon-runs.json records each one so a
// Forge round reproduces the hand edits. One case per recorded dungeon: the guides hold what its record says.
const DUNGEON_RUNS = () => JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'dungeon-runs.json'), 'utf8')).runs;

const dungeonKey = (s) => String(s).trim().toLowerCase().replace(/^the\s+/, '');

const whenDungeonOf = (step, name) => (step.when || []).some((p) => p.k === 'dungeon' && !p.neg && dungeonKey(p.name) === dungeonKey(name));

for (const run of fs.existsSync(path.join(__dirname, '..', 'data', 'dungeon-runs.json')) ? DUNGEON_RUNS() : []) {
	test(`dungeons in the route: ${run.dungeon} (${run.faction}): the recorded pick-ups, the guarded run at the door and the hand-ins are in the guides`, { skip }, () => {
		const steps = (guide) => compiled(`${guide}.guide`).steps;
		const runs = steps(run.run.guide).filter((s) => whenDungeonOf(s, run.dungeon) && s.goals.some((g) => g.t === 'enter'));
		assert.equal(runs.length, 1, `${run.run.guide}: one run step`);
		const [step] = runs;
		for (const quest of run.run.objectives) assert.ok(whenQuestOf(step, ['onquest'], quest), `the run waits for a quest of it held (${quest}): no empty trip to the door`);
		const enter = step.goals.find((g) => g.t === 'enter');
		assert.equal(enter.map, run.run.entrance.map, 'the run enters on the entrance\'s map');
		assert.ok(Math.hypot(enter.x - run.run.entrance.x, enter.y - run.run.entrance.y) < 1, `at the entrance (${enter.x},${enter.y})`);
		const pickups = [...(run.pickups || []).map((p) => [p.quest, (p.after && p.after.guide) || p.guide]), ...(run.runStop || []).map((q) => [q, run.run.guide])];
		for (const [quest, guide] of pickups) {
			assert.ok(steps(guide).some((s) => whenDungeonOf(s, run.dungeon) && s.goals.some(is('accept', quest))), `${guide}: ${quest} is picked up only by a character who chose ${run.dungeon}`);
		}
		for (const h of run.handins || []) {
			const ends = steps(h.guide).filter((s) => s.goals.some(is('turnin', h.quest)));
			assert.ok(ends.length >= 1, `${h.guide}: ${h.quest} is handed in`);
			for (const s of ends) {
				assert.ok(whenQuestOf(s, ['complete', 'onquest'], h.quest), `${h.guide}: the hand-in of ${h.quest} waits for the quest (complete or held)`);
				assert.ok(whenDungeonOf(s, run.dungeon), `${h.guide}: the hand-in of ${h.quest} is behind \`when dungeon\`: a character who skips ${run.dungeon} keeps the solo route's steps`);
			}
		}
		// Fitz, 2026-11-13: never a dungeon too low. A record with gates: the run applies from the dungeon's floor (its
		// `gate`, the Codex's floor, which forge guide lint checks), each pick-up from the floor less the levels the
		// route plans before the run (its own `gate`), and a pick-up at the run's own stop with the run. A quest picked up
		// on several stops of a guide (Mebok's at each Raptor Horns hand-in, then the Ratchet catch-up) has a record
		// entry per stop: each of its steps carries one of their gates, and each gate is on a step.
		if (run.run.gate != null) {
			assert.equal(lowestLevel(step), run.run.gate, `${run.run.guide}: the run is gated \`when level>=${run.run.gate}\``);
			const gated = new Map();
			for (const [quest, guide, gate] of [...(run.pickups || []).map((p) => [p.quest, (p.after && p.after.guide) || p.guide, p.gate]), ...(run.runStop || []).map((q) => [q, run.run.guide, run.run.gate])]) {
				assert.ok(gate != null, `${guide}: the pick-up of ${quest} has its gate in the record`);
				const key = `${guide}|${quest}`;
				if (!gated.has(key)) gated.set(key, { quest, guide, gates: new Set() });
				gated.get(key).gates.add(gate);
			}
			for (const { quest, guide, gates } of gated.values()) {
				const on = steps(guide).filter((x) => whenDungeonOf(x, run.dungeon) && x.goals.some(is('accept', quest))).map(lowestLevel);
				for (const g of on) assert.ok(gates.has(g), `${guide}: the pick-up of ${quest} is gated \`when level>=${g}\`, which its record doesn't give (${[...gates].join(', ')})`);
				for (const g of gates) assert.ok(on.includes(g), `${guide}: no pick-up of ${quest} is gated \`when level>=${g}\`, as its record says`);
			}
			// And never under the level its quests ask for: the game refuses an accept under its quest's minimum, and the
			// route comes back to the step once the character gets there (the Ruins of Lordaeron's Silverpine pick-up).
			for (const guide of new Set(pickups.map(([, g]) => g))) {
				for (const s of steps(guide).filter((x) => whenDungeonOf(x, run.dungeon) && x.goals.some((g) => g.t === 'accept'))) {
					const asks = Math.max(0, ...s.goals.filter((g) => g.t === 'accept' && g.minLevel).map((g) => g.minLevel));
					assert.ok(lowestLevel(s) >= asks, `${guide}: "${s.title}" is gated \`when level>=${lowestLevel(s)}\`, under the level its quests ask for (${asks})`);
				}
			}
		}
	});
}


// The dungeons measured and left out of the route (data/dungeon-runs.json `notInRoute`): each says why, none of them
// also has a run recorded for that side, and no leveling guide of that side has a step for it.
test('dungeons in the route: the dungeons left out say why and have no steps in the leveling guides', { skip }, () => {
	const file = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'dungeon-runs.json'), 'utf8'));
	const sides = (f) => (f === 'Both' ? ['Alliance', 'Horde'] : [f]);
	for (const n of file.notInRoute || []) {
		assert.ok(n.dungeon && n.why && n.why.length > 20, `${n.dungeon}: a reason`);
		for (const faction of sides(n.faction)) {
			assert.ok(!file.runs.some((r) => r.faction === faction && dungeonKey(r.dungeon) === dungeonKey(n.dungeon)), `${n.dungeon} (${faction}) is both run and left out`);
			const dir = faction.toLowerCase();
			for (const guide of allGuides().filter((g) => g.startsWith(`forever/${dir}/`))) {
				const text = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
				for (const m of text.matchAll(/^\s*when dungeon "([^"]+)"/gm)) assert.notEqual(dungeonKey(m[1]), dungeonKey(n.dungeon), `${guide}: a step for ${n.dungeon}, which is left out`);
			}
		}
	}
});


// The other way round: every `when dungeon` step of the leveling guides belongs to a recorded run (its dungeon
// recorded for that guide's faction, and that guide named in the record), so no injected step is left without the
// record a Forge round needs. Gnomeregan stays out of the route: its pick-up and hand-in guides on its Dungeons page
// cover it, so no leveling guide has a step for it.
test('dungeons in the route: every `when dungeon` step of the leveling guides is explained by data/dungeon-runs.json', { skip }, () => {
	const runs = DUNGEON_RUNS();
	assert.ok(!runs.some((r) => dungeonKey(r.dungeon) === 'gnomeregan'), 'no Gnomeregan run is recorded');
	const bad = [];
	for (const guide of allGuides().filter((g) => /^forever\/(alliance|horde)\//.test(g))) {
		const id = guide.replace(/\.guide$/, '');
		const faction = guide.startsWith('forever/alliance/') ? 'Alliance' : 'Horde';
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
		for (const m of text.matchAll(/^\s*when dungeon "([^"]+)"/gm)) {
			const name = dungeonKey(m[1]);
			const ok = runs.some((r) => r.faction === faction && dungeonKey(r.dungeon) === name &&
				[r.run.guide, ...(r.pickups || []).map((p) => (p.after && p.after.guide) || p.guide), ...(r.handins || []).map((h) => h.guide)].includes(id));
			if (!ok) bad.push(`${id}: ${m[1]}`);
		}
	}
	assert.deepEqual([...new Set(bad)], []);
});


// 0.4.0 audit with the dungeons owner: Alliance 50-60's grind tips name a dungeon only where its run is in the same or
// the next guide on that continent (the Sunken Temple from 01's Swamp of Sorrows stop; Scholomance and Stratholme
// from 06's Caer Darrow and Terrordale stops), and 06's two goal-less dungeon notes, shown to every player, are gone.
test('Alliance 50-60: grind tips name only the dungeons the route can run there; no goal-less dungeon notes', { skip }, () => {
	const allowed = { '01-burning-steppes': ['Sunken Temple'], '06-silithus': ['Scholomance', 'Stratholme'] };
	for (const g of ['01-burning-steppes', '02-felwood', '03-winterspring', '04-western-plaguelands', '06-silithus']) {
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, `forever/alliance/50-60/${g}.guide`), 'utf8');
		for (const m of text.matchAll(/run the ([A-Z][^.]*?) dungeon/g)) {
			for (const name of m[1].split(/ dungeon or the /)) assert.ok((allowed[g] || []).some((a) => name.startsWith(a)), `${g}: names ${name}`);
		}
		assert.doesNotMatch(text, /^step (Dire Maul|Scholomance) \(optional\)$/m, `${g}: no goal-less dungeon note`);
	}
});
