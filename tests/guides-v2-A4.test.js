'use strict';
// Regression tests for Alliance 52-60 (Band A4) route reorder, unified Azshara,
// pure Eastern Kingdoms Burning Steppes, safe Plaguelands order, clean Silithus
// finale (no Horde-only 6606, no late Azshara revisit), and danger pins.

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

describe('Alliance 52-60 (Band A4) route v2', () => {
	test('chains 50-60 in the new single-crossing order without renaming guide IDs', () => {
		const expectedChain = [
			['forever/alliance/50-60/02-felwood.guide', 'forever/alliance/50-60/03-winterspring'],
			['forever/alliance/50-60/03-winterspring.guide', 'forever/alliance/50-60/01-burning-steppes'],
			['forever/alliance/50-60/01-burning-steppes.guide', 'forever/alliance/50-60/04-western-plaguelands'],
			['forever/alliance/50-60/04-western-plaguelands.guide', 'forever/50-60/mount-hyjal'],
		];
		for (const [rel, nextId] of expectedChain) {
			const { ast } = readGuide(rel);
			assert.equal(ast.header.next && ast.header.next[0], nextId, `${rel} should chain to ${nextId}`);
		}
	});

	test('removes SW Azshara 45-48 quests from all 50-60 guides (owned by 40-50/04-tanaris)', () => {
		const swAzshara = [5535, 5536, 88807, 88857, 89001];
		for (const f of [
			'forever/alliance/50-60/02-felwood.guide',
			'forever/alliance/50-60/03-winterspring.guide',
			'forever/alliance/50-60/01-burning-steppes.guide',
			'forever/alliance/50-60/04-western-plaguelands.guide',
			'forever/alliance/50-60/06-silithus.guide',
		]) {
			const { ast } = readGuide(f);
			const list = allGoals(ast);
			for (const qid of swAzshara) {
				assert.ok(
					!list.some(({ goal }) => goal.quest === qid),
					`${f} should not include SW Azshara quest ${qid}`,
				);
			}
		}
	});

	test('02-felwood opens with Darnassus hand-ins, adds Morrow Stone, and gates Moontouched Wildkin', () => {
		const fel = readGuide('forever/alliance/50-60/02-felwood.guide');
		const list = allGoals(fel.ast);
		const idx3661 = fel.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 3661));
		const idx8460 = fel.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'accept' && g.quest === 8460));
		assert.ok(idx3661 >= 0 && idx8460 > idx3661, 'Darnassus/Rut\'theran hand-ins run before Felwood combat');
		assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 2942), '2942 The Morrow Stone accepted');
		assert.ok(list.some(({ goal }) => goal.verb === 'turnin' && goal.quest === 2942), '2942 The Morrow Stone turned in');
		const step978 = fel.ast.steps.find((s) => s.goals.some((g) => g.verb === 'accept' && g.quest === 978));
		assert.ok(step978, '978 accept step exists');
		assert.ok(
			!(step978.when || []).some((p) => p.k === 'level'),
			'978 accept relies on the quest minLevel (52) so levelWaits records it natively at 51',
		);
	});

	test('03-winterspring unifies Azshara 51-55, adds Later Satyr + Strange Sources, and pins elites', () => {
		const ws = readGuide('forever/alliance/50-60/03-winterspring.guide');
		const list = allGoals(ws.ast);
		for (const qid of [3601, 5534, 86746, 86796, 88812, 89038, 4906, 4842]) {
			assert.ok(list.some(({ goal }) => goal.quest === qid), `03-winterspring includes quest ${qid}`);
		}
		assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 88813 && goal.optional), '88813 stays optional');
		assert.match(ws.text, /goto 58\.10,27\.77 r 12[\s\S]*collect 10717 quest 3601\.1/, '3601 pinned to eastern crates loop');
		assert.match(ws.text, /goto 56\.2,20\.1 r 15[\s\S]*collect 235470 quest 86926\.1/, '86926.1 pinned away from Blackmaw Thrall');
		assert.match(ws.text, /goto 64\.0,17\.2 r 15[\s\S]*kill 236876 quest 86792\.3/, '86792.3 pinned away from Prince Halanox');
		assert.match(ws.text, /goto 49\.5,18\.0 r 15[\s\S]*collect 11173 quest 4084\.2/, '4084.2 pinned to northern Irontree rim');
		assert.match(ws.text, /goto 54\.75,82\.4 r 15[\s\S]*collect 11837 quest 4496\.1/, '4496.1 pinned to south-eastern Slithering Scar');
		assert.match(ws.text, /goto 58\.9,48\.4 r 15[\s\S]*collect 11018 quest 4496\.2/, '4496.2 pinned to eastern crater dirt piles');
	});

	test('01-burning-steppes is pure Eastern Kingdoms with verified solo Burning Steppes and Blasted Lands quests', () => {
		const bs = readGuide('forever/alliance/50-60/01-burning-steppes.guide');
		const list = allGoals(bs.ast);
		assert.ok(!bs.ast.steps.some((s) => s.zone === 'Azshara'), '01-burning-steppes has no Azshara steps');
		for (const qid of [3824, 3825, 4296, 4283, 3701, 81917, 96798, 96811, 96799, 96812]) {
			assert.ok(list.some(({ goal }) => goal.quest === qid), `01-burning-steppes includes quest ${qid}`);
		}
		for (const qid of [4183, 4184, 4185, 4186]) {
			assert.ok(!list.some(({ goal }) => goal.quest === qid), `01-burning-steppes does not add group quest ${qid}`);
		}
		const g3501 = list.filter(({ goal }) => goal.quest === 3501);
		assert.ok(g3501.length > 0 && g3501.every(({ goal }) => goal.optional), '3501 Kum\'isha stays optional');
		assert.match(bs.text, /goto 63\.05,54\.34 r 20[\s\S]*goto 89\.34,50\.65 r 20[\s\S]*collect 11467 quest 4283\.1 optional/, '4283.1 keeps the safe worg medallion loop optional so players are not forced to farm 50 medallions');
		assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 4283 && !goal.optional), '4283 is still accepted at Morgan\'s Vigil so medallions track as you quest');
		assert.ok(!list.some(({ goal }) => goal.verb === 'abandon' && goal.quest === 4283), '4283 is never auto-abandoned');
		const turnin4283Step = bs.ast.steps.find((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 4283));
		assert.ok(turnin4283Step && turnin4283Step.goals.every((g) => g.quest === 4283) && (turnin4283Step.when || []).some((p) => p.k === 'complete' && !p.neg && p.q === 4283), '4283 turn-in sits in its own when complete 4283 step at Oralius');
		assert.match(bs.text, /goto 57\.32,41\.66 r 15[\s\S]*interact 153556 quest 3701\.1/, '3701.1 pinned to southern Ruins of Thaurissan');
		const aerieOut = bs.ast.steps.find((s) => s.title === 'Fly to Nethergarde Keep' && s.goals.some((g) => /Aerie Peak/.test(g.text || g.label || '')));
		assert.ok(aerieOut, '01-burning-steppes has Aerie Peak departure after 2944 catch-up');
		assert.ok((aerieOut.when || []).some((p) => p.k === 'zone' && !p.neg && p.name === 'The Hinterlands'), 'Aerie Peak departure stays active while in The Hinterlands');
		assert.ok(!(aerieOut.when || []).some((p) => p.k === 'complete' && p.neg && p.q === 2944), 'Aerie Peak departure is not disabled when 2944 completes');
		const ifOut2944 = bs.ast.steps.find((s) => s.title === 'Fly to Nethergarde Keep' && s.goals.some((g) => /Ironforge/.test(g.text || g.label || '')) && (s.when || []).some((p) => p.k === 'complete' && !p.neg && p.q === 2944));
		assert.ok(ifOut2944 && (ifOut2944.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'The Hinterlands'), 'Ironforge 2944-complete departure does not trigger while still in The Hinterlands');
	});

	test('04-western-plaguelands removes mid-guide bounces, orders 57-58 targets last, runs pre-Hyjal Kalimdor sweep, and keeps 6182-6186 out', () => {
		const wpl = readGuide('forever/alliance/50-60/04-western-plaguelands.guide');
		const list = allGoals(wpl.ast);
		assert.ok(!wpl.ast.steps.slice(0, 10).some((s) => s.zone === 'Darnassus' || s.zone === 'Moonglade'), 'no Darnassus/Moonglade opener');
		for (const qid of [6182, 6183, 6184, 6185, 6186, 6164]) {
			assert.ok(!list.some(({ goal }) => goal.quest === qid), `04-wpl does not include ${qid}`);
		}
		for (const qid of [4808, 4809, 92859, 4864, 4441, 4442, 4507, 4508, 4510, 4906, 939, 5086, 5163]) {
			assert.ok(list.some(({ goal }) => goal.quest === qid), `04-wpl pre-Hyjal sweep includes quest ${qid}`);
		}
		assert.ok(list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 4901 && goal.optional), '4901 escort stays optional');
		assert.match(wpl.text, /goto 67\.4,35\.2 r 15[\s\S]*kill 7439 quest 8464\.1/, '8464.1 pinned to western Winterfall entrance');
		assert.match(wpl.text, /goto 58\.65,60\.31 r 15[\s\S]*collect 12524 quest 4864\.2/, '4864.2 pinned west of Mazthoril');
		assert.match(wpl.text, /goto 50\.4,22\.0 r 10[\s\S]*collect 12822 quest 5086\.1/, '5086.1 pinned to north-eastern Irontree edge');
		const idx5142 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 5142));
		const idx5149 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'accept' && g.quest === 5149));
		assert.ok(idx5142 >= 0 && idx5149 >= idx5142, '5142 Little Pamela turned in before accepting 5149');
		assert.ok(!list.some(({ goal }) => goal.quest === 5601), '5601 Sister Pamela omitted so 5142 Little Pamela stays open');
		const idx6389 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 6389));
		const idx5542_3 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.quest === 5542 && g.oi === 3));
		const idx5781 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.quest === 5781 && g.oi === 1));
		const idx6023 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.quest === 6023 && g.oi === 2));
		assert.ok(idx6389 >= 0 && idx5542_3 > idx6389 && idx5781 > idx6389 && idx6023 > idx6389,
			'5903-6389 runs before 5542.3, 5781.1, and 6023.2');
		const g5225 = list.filter(({ goal }) => goal.quest === 5225);
		assert.ok(g5225.length > 0 && g5225.every(({ goal }) => goal.optional), '5225 Soulwrath cauldron stays optional');
		assert.match(wpl.text, /use 11833 quest 4507\.1 @43\.5,81\.0 map 1449/, '4507.1 lure uses crystal spell-focus location');
		assert.match(wpl.text, /step Andorhal: Skeletal Fragments[\s\S]*loop[\s\S]*goto 42\.6,74\.9 map 1422 r 25[\s\S]*collect 14619 quest 5537\.1/, '5537 restricted to safe southern-edge loop of Andorhal away from Araj');
		assert.match(wpl.text, /collect 12771 @30\.9,36\.3 map 1452/, '12771 Empty Firewater Flask points to Frostfire Hot Springs furbolgs, not Donova');
		assert.match(wpl.text, /step Erelas Ambersky: Moontouched Wildkin[\s\S]*turnin 978[\s\S]*accept 979/, 'late 978 pickup turns in at Rut\'theran Village and chains into 979');
		assert.match(wpl.text, /step Ranshalla \(late catch-up\)[\s\S]*when onquest 979[\s\S]*turnin 979/, 'late 979 pickup can hand in to Ranshalla before Mount Hyjal');
		const flyRuth = wpl.ast.steps.find((s) => s.title === "Fly to Rut'theran Village");
		assert.ok(flyRuth && !(flyRuth.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(2944)), 'main Rut\'theran flight does not waste a trip for an incomplete 2944');
		const flyRuth2944 = wpl.ast.steps.find((s) => s.title === "Fly to Rut'theran Village: The Super Snapper FX");
		assert.ok(flyRuth2944 && (flyRuth2944.when || []).some((p) => p.k === 'complete' && !p.neg && p.q === 2944) && (flyRuth2944.when || []).some((p) => p.k === 'onquest' && p.neg && [].concat(p.q).includes(4986)), 'separate Rut\'theran flight triggers only for a carrier with 2944 complete and no other Darnassus quest');
		const idxDaryn = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 2944));
		const idxPortal = wpl.ast.steps.findIndex((s) => s.title === 'Portal to Darnassus');
		assert.ok(idxDaryn >= 0 && idxDaryn < idxPortal, 'late 2944 turn-in at Daryn sits in Rut\'theran Village before the Darnassus portal');
		assert.ok(!list.some(({ goal }) => goal.verb === 'accept' && goal.quest === 2943), 'late 2944 recovery does not offer 2943 after Feathermoon is past');
		const idx6004 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 6004));
		const idx5154 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === 5154));
		const idx5533 = wpl.ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'accept' && g.quest === 5533));
		assert.ok(idx6004 >= 0 && idx5154 > idx6004 && idx5533 > idx5154, '6004 and 5153/5154 complete before the level 55 Scholomance hold at Chillwind Camp');
	});

	test('route-order regressions: 727 Yagyin\'s Digest, 2944 Super Snapper FX chain, and Winterspring tips', () => {
		const fw = readGuide('forever/alliance/50-60/02-felwood.guide');
		assert.match(fw.text, /step Feathermoon Stronghold\s+zone Winterspring[\s\S]*goto 62\.33,36\.61[^\n]*\n\s*fly "Feathermoon"\s+zone Feralas/, 'Maethrya boarding pin stays in Winterspring before switching to Feralas');
		assert.match(fw.text, /goto 43\.3,42\.7 "Boat to Feathermoon Stronghold"/, 'Forgotten Coast boat dock uses era dock coords');
		const fwGoals = allGoals(fw.ast);
		assert.ok(fwGoals.some(({ goal }) => goal.verb === 'turnin' && goal.quest === 2944) && fwGoals.some(({ goal }) => goal.verb === 'accept' && goal.quest === 2943) && fwGoals.some(({ goal }) => goal.verb === 'turnin' && goal.quest === 2943), '02-felwood preserves normal 2944 -> 2943 -> Troyas path');

		// Follow Alliance 40-50 chain order to verify 727 is accepted strictly before its Ironforge delivery
		const chainRels = [
			'forever/alliance/40-50/01-stranglethorn-vale.guide',
			'forever/alliance/30-40/06-badlands.guide',
			'forever/alliance/40-50/01b-riverglades.guide',
			'forever/alliance/40-50/02-badlands.guide',
		];
		const chain = chainRels.map((rel) => ({ id: rel.replace(/\.guide$/, ''), ...readGuide(rel) }));
		for (let i = 0; i < chain.length - 1; i++) {
			const nexts = [].concat(chain[i].ast.header.next || []);
			assert.ok(nexts.includes(chain[i + 1].id), `${chain[i].id} chains into ${chain[i + 1].id}`);
		}
		assert.ok(!allGoals(chain[0].ast).some(({ goal }) => goal.verb === 'turnin' && goal.quest === 727), '40-50/01-stranglethorn-vale does not turn in 727 before pickup');
		const acceptIdx = chain.findIndex((g) => allGoals(g.ast).some(({ goal }) => goal.verb === 'accept' && goal.quest === 727));
		const turninIdx = chain.findIndex((g) => allGoals(g.ast).some(({ goal }) => goal.verb === 'turnin' && goal.quest === 727));
		assert.ok(acceptIdx >= 0 && turninIdx > acceptIdx, `727 accept (chain[${acceptIdx}]) strictly precedes turnin (chain[${turninIdx}])`);
		const flyIf = chain[3].ast.steps.find((s) => s.title === 'Fly to Ironforge');
		assert.ok(flyIf && (flyIf.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(727)), '40-50/02-badlands Ironforge flight triggers for 727 carriers');

		const ws = readGuide('forever/alliance/50-60/03-winterspring.guide');
		assert.doesNotMatch(ws.text, /Silithus guide/i, '03-winterspring has no stale tips pointing to the Silithus guide');
		assert.match(ws.text, /Hand Timbermaw Reinforcements to Gorn One Eye inside the tunnel/, '03-winterspring:979 notes 86798 turns in to Gorn now while Bloodmaw waits');
	});

	test('06-silithus removes Horde-only 6606 and 3rd Azshara revisit, preserves #6008 fixes, and pins elites', () => {
		const sil = readGuide('forever/alliance/50-60/06-silithus.guide');
		const list = allGoals(sil.ast);
		assert.ok(!list.some(({ goal }) => goal.quest === 6606), 'Horde-only quest 6606 removed');
		assert.ok(!sil.ast.steps.some((s) => s.zone === 'Azshara'), 'no Azshara revisit in 06-silithus');
		assert.ok(sil.ast.steps[0].goals.some((g) => g.verb === 'accept' && g.quest === 93406), 'starts at Everlook Innkeeper Vizzie (93406)');
		for (const qid of [93406, 969, 5163]) {
			assert.ok(list.some(({ goal }) => goal.quest === qid), `06-silithus includes quest ${qid}`);
		}
		assert.ok(
			sil.ast.steps.some((s) => s.title === "Fly to Marshal's Refuge" && (s.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'Winterspring')),
			'Fallback flight to Marshal\'s Refuge from Azshara/Felwood preserved',
		);
		assert.match(sil.text, /goto 58\.7,63\.6 r 15[\s\S]*collect 12334 x4 quest 969\.1/, '969.1 pinned to northern Frostwhisper lip');
	});

	test('seed copies match all 5 Band A4 guides byte-for-byte', () => {
		for (const f of [
			'01-burning-steppes.guide',
			'02-felwood.guide',
			'03-winterspring.guide',
			'04-western-plaguelands.guide',
			'06-silithus.guide',
		]) {
			const g = fs.readFileSync(path.join(ROOT, 'guides/forever/alliance/50-60', f), 'utf8');
			const s = fs.readFileSync(path.join(ROOT, 'forge/seed/guides/forever/alliance/50-60', f), 'utf8');
			assert.equal(g, s, `forge/seed copy of ${f} matches guides/`);
		}
	});
});
