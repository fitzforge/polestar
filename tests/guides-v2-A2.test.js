'use strict';
// Regression tests for Alliance 32-45 (Band A2) route reorder, solo XP additions,
// travel guards, and danger pins.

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

describe('Alliance 32-45 (Band A2) route v2', () => {
	test('zone order chains cleanly from Hillsbrad to Shen\'dralas without backtracking', () => {
		const expectedChain = [
			['forever/alliance/30-40/01-hillsbrad-foothills.guide', 'forever/alliance/30-40/04-stranglethorn-vale'],
			['forever/alliance/30-40/04-stranglethorn-vale.guide', 'forever/alliance/30-40/03-ashenvale'],
			['forever/alliance/30-40/03-ashenvale.guide', 'forever/alliance/30-40/02-desolace'],
			['forever/alliance/30-40/02-desolace.guide', 'forever/alliance/30-40/04b-stranglethorn-vale'],
			['forever/alliance/30-40/04b-stranglethorn-vale.guide', 'forever/alliance/30-40/05-arathi-highlands'],
			['forever/alliance/30-40/05-arathi-highlands.guide', 'forever/alliance/30-40/06b-desolace'],
			['forever/alliance/30-40/06b-desolace.guide', 'forever/alliance/40-50/01-stranglethorn-vale'],
			['forever/alliance/40-50/01-stranglethorn-vale.guide', 'forever/alliance/30-40/06-badlands'],
			['forever/alliance/30-40/06-badlands.guide', 'forever/alliance/40-50/01b-riverglades'],
			['forever/alliance/40-50/01b-riverglades.guide', 'forever/alliance/40-50/02-badlands'],
			['forever/alliance/40-50/02-badlands.guide', 'forever/40-50/shendralas'],
		];
		for (const [rel, nextId] of expectedChain) {
			const { ast } = readGuide(rel);
			assert.equal(ast.header.next && ast.header.next[0], nextId, `${rel} should chain to ${nextId}`);
		}
	});

	test('removes level 33.2 and 38.6 grind holds in Stranglethorn Vale and Desolace', () => {
		const stv = readGuide('forever/alliance/30-40/04-stranglethorn-vale.guide');
		assert.ok(!allGoals(stv.ast).some(({ goal }) => goal.verb === 'level'), '04-stranglethorn-vale has no grind hold');

		const des = readGuide('forever/alliance/30-40/06b-desolace.guide');
		assert.ok(!allGoals(des.ast).some(({ goal }) => goal.verb === 'level'), '06b-desolace has no grind hold');
	});

	test('adds verified solo quests across 32-45 and keeps Faldir\'s Cove mounted at 41+', () => {
		const checks = [
			['forever/alliance/30-40/04-stranglethorn-vale.guide', [74, 75, 78, 79, 80, 97, 98]],
			['forever/alliance/30-40/03-ashenvale.guide', [98155, 98156, 1175, 1112]],
			['forever/alliance/30-40/02-desolace.guide', [1012, 98418, 1031, 5821]],
			['forever/alliance/30-40/05-arathi-highlands.guide', [651, 525, 95315]],
			['forever/alliance/30-40/06b-desolace.guide', [94841]],
			['forever/alliance/40-50/01-stranglethorn-vale.guide', [1114, 1115, 1116, 663, 662, 664, 665, 666, 668, 669, 670, 94929]],
			['forever/alliance/40-50/02-badlands.guide', [667, 537, 551, 554]],
		];
		for (const [rel, qids] of checks) {
			const { ast } = readGuide(rel);
			const list = allGoals(ast);
			for (const qid of qids) {
				assert.ok(list.some(({ goal }) => goal.quest === qid), `${rel} should include quest ${qid}`);
			}
		}
		// Faldir's Cove moved off 30-40/05-arathi-highlands to 40-50/01-stranglethorn-vale.
		const arathi = readGuide('forever/alliance/30-40/05-arathi-highlands.guide');
		for (const qid of [663, 662, 664, 665, 666, 668, 669]) {
			assert.ok(!allGoals(arathi.ast).some(({ goal }) => goal.quest === qid), `05-arathi no longer runs Faldir's Cove quest ${qid}`);
		}
	});

	test('pins Manor Mistmantle, Kurzen, Witherbark Village and Valley of Bones safely', () => {
		const stv = readGuide('forever/alliance/30-40/04-stranglethorn-vale.guide');
		assert.match(stv.text, /collect 3629 quest 98 @77\.0,38\.0 map 1431/, 'Stalvan pinned away from Mistmantle Prowler');
		assert.match(stv.text, /collect 2633 quest 204\.1 @44\.1,9\.4 map 1434 era/, 'Bad Medicine pinned to western Kurzen edge');

		const arathi = readGuide('forever/alliance/30-40/05-arathi-highlands.guide');
		assert.match(arathi.text, /collect 4503 quest 691\.1 @66\.0,68\.0 map 1417 era/, 'Witherbark Village pinned to northern edge');

		const des = readGuide('forever/alliance/30-40/06b-desolace.guide');
		assert.match(des.text, /kill 11561 quest 261 @58\.3,90\.2 map 1443/, 'Valley of Bones Undead Ravagers pinned to western edge');
		// 6134 stays group-gated because Magrami Spectres summon beside eastern 45 elites.
		const g6134 = allGoals(des.ast).filter(({ goal }) => goal.quest === 6134);
		assert.ok(g6134.length > 0, '6134 remains in 06b-desolace');
		for (const { step } of g6134) {
			assert.ok((step.when || []).some((p) => p.k === 'group' && !p.neg && p.q === 6134), '6134 stays behind when group 6134');
		}
	});

	test('keeps moved-boundary travel guards and optional/carried seam quests intact', () => {
		const stv = readGuide('forever/alliance/30-40/04-stranglethorn-vale.guide');
		const lakeFly = stv.ast.steps.find((s) => s.title === 'Fly to Darkshire from Lakeshire');
		assert.ok(lakeFly, 'Lakeshire flight step present');
		assert.ok(!(lakeFly.when || []).some((p) => p.k === 'zone' && !p.neg && p.zone === 'Elwynn Forest'),
			'Lakeshire flight does not drop when crossing into Redridge Mountains');

		const bad = readGuide('forever/alliance/30-40/06-badlands.guide');
		const flyThel = bad.ast.steps.find((s) => s.title === 'Fly to Thelsamar');
		assert.ok(flyThel, '06-badlands opening flight present');
		assert.ok(!flyThel.goals.some((g) => g.verb === 'goto'), '06-badlands opening flight has no fixed flight master goto');

		const stv40 = readGuide('forever/alliance/40-50/01-stranglethorn-vale.guide');
		assert.ok(allGoals(stv40.ast).some(({ goal }) => goal.verb === 'accept' && goal.quest === 95384 && goal.optional), '95384 stays optional');
		for (const qid of [1449, 2864, 2872]) {
			assert.ok(allGoals(stv40.ast).some(({ goal }) => goal.verb === 'accept' && goal.quest === qid), `A-S2 seam quest ${qid} accepted`);
		}
		assert.ok(stv40.text.includes('1-hour'), '1395 timer warning preserved');

		const riv = readGuide('forever/alliance/40-50/01b-riverglades.guide');
		for (const qid of [95219, 95295, 95296]) {
			assert.ok(allGoals(riv.ast).some(({ goal }) => goal.verb === 'accept' && goal.quest === qid), `A-S2 seam quest ${qid} accepted`);
		}

		const bad2 = readGuide('forever/alliance/40-50/02-badlands.guide');
		assert.ok(allGoals(bad2.ast).some(({ goal }) => goal.verb === 'accept' && goal.quest === 1137), 'A-S2 seam quest 1137 accepted');
	});

	test('keeps seed guides synced with Band A2 changes', () => {
		const seedRoot = path.join(ROOT, 'forge', 'seed', 'guides');
		const rels = [
			'forever/alliance/30-40/01-hillsbrad-foothills.guide',
			'forever/alliance/30-40/04-stranglethorn-vale.guide',
			'forever/alliance/30-40/03-ashenvale.guide',
			'forever/alliance/30-40/02-desolace.guide',
			'forever/alliance/30-40/04b-stranglethorn-vale.guide',
			'forever/alliance/30-40/05-arathi-highlands.guide',
			'forever/alliance/30-40/06b-desolace.guide',
			'forever/alliance/40-50/01-stranglethorn-vale.guide',
			'forever/alliance/30-40/06-badlands.guide',
			'forever/alliance/40-50/01b-riverglades.guide',
			'forever/alliance/40-50/02-badlands.guide',
		];
		for (const rel of rels) {
			const g = parseGuide(fs.readFileSync(path.join(OFFICIAL_DIR, rel), 'utf8'), rel);
			const s = parseGuide(fs.readFileSync(path.join(seedRoot, rel), 'utf8'), rel);
			assert.deepEqual(s.header.next, g.header.next, `seed next matches guide next for ${rel}`);
		}
	});
});
