'use strict';
// Regression tests for Alliance 45-52 (Band A3) SW Azshara move, solo XP additions,
// travel guards, danger pins, and removal of the Un'Goro level-50 grind hold.

const { describe, test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { parseGuide } = require('../tools/lib/dsl/parse');

const ROOT = path.join(__dirname, '..');

function readGuide(rel) {
	const file = path.join(OFFICIAL_DIR, rel);
	const text = fs.readFileSync(file, 'utf8');
	return { text, ast: parseGuide(text, file) };
}

function allGoals(ast) {
	const out = [];
	for (const step of ast.steps) {
		for (const goal of step.goals) out.push({ step, goal });
	}
	return out;
}

describe('Alliance 45-52 (Band A3) route v2', () => {
	test('04-tanaris absorbs south-west Azshara (45-48) with safe pins and Auberdine crossing', () => {
		const tan = readGuide('forever/alliance/40-50/04-tanaris.guide');
		const list = allGoals(tan.ast);

		for (const qid of [5535, 5536, 88807, 88857, 89001]) {
			assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === qid), `04-tanaris accepts ${qid}`);
			assert.ok(list.some(({ goal }) => goal.verb === 'turnin' && goal.quest === qid), `04-tanaris turns in ${qid}`);
		}
		for (const qid of [88809, 88821, 92345, 89013]) {
			assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === qid), `04-tanaris accepts follow-up ${qid} for later passes`);
		}

		// Danger pins keep SW Azshara clear of Mosshoof Stags (49-51) and northern Blackmaw elites.
		assert.match(tan.text, /goto 19\.2,67\.4 map 1447 r 12/, 'Mosshoof Runners pinned to SW slopes');
		assert.match(tan.text, /goto 28\.9,59\.8 map 1447 r 12/, 'Spitelash Warriors pinned to SW shore');
		assert.match(tan.text, /goto 30\.0,60\.6 map 1447 r 12/, 'Spitelash Screamers pinned to SW shore');

		// Crosses Talrendis Point -> Auberdine -> Menethil Harbor -> Southshore cleanly (no Theramore backtrack).
		const flyAub = list.findIndex(({ goal }) => goal.verb === 'fly' && goal.location === 'Auberdine');
		const boatMen = list.findIndex(({ goal }) => goal.verb === 'goto' && /Boat to Menethil Harbor/.test(goal.text || ''));
		const flySS = list.findIndex(({ goal }) => goal.verb === 'fly' && goal.location === 'Southshore');
		assert.ok(flyAub > 0 && boatMen > flyAub && flySS > boatMen, 'Azshara exits via Auberdine -> Menethil -> Southshore');
		assert.ok(!list.some(({ goal }) => goal.verb === 'fly' && goal.location === 'Theramore'), 'no Gadgetzan -> Theramore bounce');

		// Picks up The Orphan (96797) outside Dalaran and Razzeric's Tweaking (1187) at Mirage Raceway.
		assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 96797), 'accepts 96797 The Orphan');
		assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 1187), 'accepts 1187 Razzeric\'s Tweaking');
	});

	test('03-feralas, 05-the-hinterlands, and 06-searing-gorge add verified solo XP without group traps or hearth goals', () => {
		const fer = readGuide('forever/alliance/40-50/03-feralas.guide');
		const hin = readGuide('forever/alliance/40-50/05-the-hinterlands.guide');
		const sg = readGuide('forever/alliance/40-50/06-searing-gorge.guide');

		// 03-feralas: conditional Night Elf Sisters In Duty (98096) gated on 98067.
		const g98096 = allGoals(fer.ast).find(({ goal }) => goal.verb === 'accept' && goal.quest === 98096);
		assert.ok(g98096, '03-feralas accepts 98096 Sisters In Duty');
		assert.ok((g98096.step.when || []).some((p) => p.k === 'turnedin' && p.q === 98067), '98096 gated on turnedin 98067');

		// 05-the-hinterlands: Our Man in Theramore (95194) and Rumors for Kravel (1117).
		const hinGoals = allGoals(hin.ast);
		assert.ok(hinGoals.some(({ goal }) => goal.verb === 'accept' && goal.quest === 95194), '05-the-hinterlands accepts 95194');
		const g1117 = hinGoals.find(({ goal }) => goal.verb === 'accept' && goal.quest === 1117);
		assert.ok(g1117 && (g1117.step.when || []).some((p) => p.k === 'turnedin' && p.q === 1116), '1117 gated on turnedin 1116');

		// 06-searing-gorge: Burning Beast (81900), Dwarven Justice (3371, never 3372!), The Orphan turn-in (96797), and Priest/Mage 8254/8250.
		const sgGoals = allGoals(sg.ast);
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'accept' && goal.quest === 81900), '06-searing-gorge accepts 81900');
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'turnin' && goal.quest === 81900), '06-searing-gorge turns in 81900');
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'accept' && goal.quest === 3371), '06-searing-gorge accepts 3371');
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'turnin' && goal.quest === 3371), '06-searing-gorge turns in 3371');
		assert.ok(!sgGoals.some(({ goal }) => goal.quest === 3372), '06-searing-gorge never takes group follow-up 3372');
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'turnin' && goal.quest === 96797), '06-searing-gorge turns in 96797');
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'accept' && goal.quest === 8254), '06-searing-gorge accepts Priest 8254');
		assert.ok(sgGoals.some(({ goal }) => goal.verb === 'accept' && goal.quest === 8250), '06-searing-gorge accepts Mage 8250');

		// Respects the 0.3.3 no-hearth-goal rule (Ironforge return via inn goto + tip).
		assert.ok(!sgGoals.some(({ goal }) => goal.verb === 'hearth'), '06-searing-gorge uses no hearth goal');
		assert.equal(sg.ast.steps[0].title, 'To Ironforge', '06-searing-gorge opens with Ironforge return');
	});

	test('07-un-goro-crater removes the level 50 grind hold, finishes Theramore/Raceway solo XP, and preserves A-S3 carried quests', () => {
		const ug = readGuide('forever/alliance/40-50/07-un-goro-crater.guide');
		const list = allGoals(ug.ast);

		assert.ok(!list.some(({ goal }) => goal.verb === 'level'), '07-un-goro-crater has no level 50 grind hold');
		for (const qid of [95194, 95196, 95198, 1187, 1188, 1117]) {
			assert.ok(list.some(({ goal }) => goal.verb === 'turnin' && goal.quest === qid), `07-un-goro-crater turns in ${qid}`);
		}
		// Never takes elite follow-up 95262 (Blazeroar).
		assert.ok(!list.some(({ goal }) => goal.quest === 95262), '07-un-goro-crater skips elite 95262');

		// Preserves A-S3 carried quests and skips Ratchet bounce (3444 waits for 50-60/03).
		for (const qid of [4289, 4291, 4285, 4287, 3908, 4142, 162]) {
			assert.ok(list.some(({ goal }) => goal.quest === qid), `07-un-goro-crater preserves quest ${qid}`);
		}
		assert.ok(!list.some(({ goal }) => goal.verb === 'fly' && goal.location === 'Ratchet'), 'no Theramore -> Ratchet -> Gadgetzan overflight');
	});

	test('all 5 Band A3 guides match their forge/seed copies byte for byte', () => {
		for (const name of ['03-feralas', '04-tanaris', '05-the-hinterlands', '06-searing-gorge', '07-un-goro-crater']) {
			const g = fs.readFileSync(path.join(ROOT, `guides/forever/alliance/40-50/${name}.guide`), 'utf8');
			const s = fs.readFileSync(path.join(ROOT, `forge/seed/guides/forever/alliance/40-50/${name}.guide`), 'utf8');
			assert.equal(g, s, `${name}.guide matches forge/seed copy`);
		}
	});
});
