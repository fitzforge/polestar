'use strict';
// Herbalism + Mining 1-300 (tools/lib/professions/gathering/pair-gathering.js): one route for both gathering
// professions. Each gathering step names both targets and carries one skill goal per profession sharing its areas
// (docs/GUIDE_FORMAT.md "Gathering areas"), every area holds both veins and herbs, every step has a place for both
// factions, both professions' ranks are trained once both skills reach them, and an area's worth is the time both
// skills take to their targets there (the slower sets the pace).
const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { MINING_NODES, HERB_NODES } = require('../tools/lib/professions/gathering/tables');
const { bandParts, worth, MINE, HERB } = require('../tools/lib/professions/gathering/pair-gathering');
const { TIP_MAX } = require('../tools/lib/professions/tips');

const ROOT = path.join(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const hasData = fs.existsSync(path.join(DATA, 'professions.json')) && fs.existsSync(path.join(DATA, 'objects.json'));
const FILE = path.join(ROOT, 'guides', 'forever', 'professions', 'herbalism-mining.guide');
const text = fs.readFileSync(FILE, 'utf8');

// The guide's steps: { title, lines }.
function steps() {
	const out = [];
	for (const l of text.split('\n')) {
		if (/^step /.test(l)) out.push({ title: l.slice(5), lines: [] });
		else if (/^ {2}\S/.test(l) && out.length) out[out.length - 1].lines.push(l.trim());
	}
	return out;
}
const gathers = () => steps().filter((s) => s.lines.some((l) => /^area /.test(l)));

test('the header names both professions, Herbalism first as the title says it, as a paired profession guide', () => {
	assert.match(text, /^title Herbalism \+ Mining 1-300$/m);
	assert.match(text, /^kind profession$/m);
	assert.match(text, /^skills Herbalism, Mining$/m);
});

test('every gathering step: one row naming both targets, a skill goal per profession after its areas, both rising', () => {
	let m = 1;
	let h = 1;
	const list = gathers();
	assert.ok(list.length >= 8, `${list.length} gathering steps`);
	for (const s of list) {
		assert.match(s.title, /^Gather .+ and mine .+ until /, s.title);
		const skills = s.lines.filter((l) => /^skill /.test(l));
		assert.deepEqual(skills.map((l) => l.split(' ')[1]), ['Herbalism', 'Mining'], s.title);
		const [th, tm] = skills.map((l) => Number(l.split(' ')[2]));
		assert.ok(tm > m && th > h, `${s.title}: ${m}->${tm}, ${h}->${th}`);
		assert.ok(s.lines.indexOf(skills[0]) > s.lines.findLastIndex((l) => /^area /.test(l)), 'the skill goals come after the areas');
		const until = tm === th ? `until ${th}` : `until Herbalism ${th} and Mining ${tm}`;
		assert.ok(s.title.endsWith(until), `${s.title} ends with "${until}"`);
		m = tm;
		h = th;
	}
	assert.deepEqual([m, h], [300, 300]);
});

test('every step has a place for both factions, and every area holds both veins and herbs', () => {
	const mining = new Set(Object.keys(MINING_NODES));
	const herbs = new Set(Object.keys(HERB_NODES));
	for (const s of gathers()) {
		const areas = s.lines.filter((l) => /^area /.test(l));
		for (const side of ['Alliance', 'Horde']) {
			assert.ok(areas.some((a) => !/ only /.test(a) || new RegExp(` only [^ ]*\\b${side}\\b`).test(a)), `${s.title}: an area for the ${side}`);
		}
		for (const a of areas) {
			const nodes = (a.match(/ nodes "([^"]+)"/) || [])[1];
			assert.ok(nodes, `${s.title}: every area names its kinds (${a.slice(0, 60)})`);
			const kinds = nodes.split(',');
			assert.ok(kinds.some((k) => mining.has(k)) && kinds.some((k) => herbs.has(k)), `${s.title}: both kinds in ${a.slice(0, 80)}`);
			assert.match(a, / gain \d/, 'the shared areas count both skills\' points a sweep');
		}
	}
});

test('the first step offers every starting zone an area of its own a character below level 5 may roam (Shadowglen for a level 4 Night Elf)', () => {
	const first = gathers()[0];
	for (const zone of ['Elwynn Forest', 'Dun Morogh', 'Teldrassil', 'Durotar', 'Mulgore', 'Tirisfal Glades']) {
		const own = first.lines.filter((l) => l.startsWith(`area ${zone} "`) && / starter( |$)/.test(l)).map((l) => Number(l.match(/ lvl (\d+)/)[1]));
		assert.ok(own.some((lvl) => lvl < 5), `${zone}: a starting area's own below level 5 (levels ${own.join(', ') || 'none'})`);
	}
});

test('both professions\' ranks: trained once both skills reach them, on one visit each time, never past a cap', () => {
	const all = steps();
	const at = { Mining: 1, Herbalism: 1 };
	const ranks = { Mining: [], Herbalism: [] };
	const CAP = { Apprentice: 75, Journeyman: 150, Expert: 225, Artisan: 300 };
	const NEED = { Apprentice: 0, Journeyman: 50, Expert: 125, Artisan: 200 };
	for (const s of all) {
		const tr = s.lines.find((l) => /^train (Mining|Herbalism) /.test(l));
		if (tr) {
			const [, P, rank] = tr.split(' ');
			assert.ok(at.Mining >= NEED[rank] && at.Herbalism >= NEED[rank], `${s.title} at Mining ${at.Mining}, Herbalism ${at.Herbalism}`);
			ranks[P].push(rank);
		}
		for (const l of s.lines.filter((x) => /^skill /.test(x))) {
			const [, P, n] = l.split(' ');
			const cap = CAP[ranks[P][ranks[P].length - 1]];
			assert.ok(Number(n) <= cap, `${s.title}: ${P} ${n} past ${cap}`);
			at[P] = Number(n);
		}
	}
	assert.deepEqual(ranks.Mining, ['Apprentice', 'Journeyman', 'Expert', 'Artisan']);
	assert.deepEqual(ranks.Herbalism, ['Apprentice', 'Journeyman', 'Expert', 'Artisan']);
	const titles = all.map((s) => s.title);
	for (const r of ['Journeyman', 'Expert', 'Artisan']) assert.equal(titles.indexOf(`Train ${r} Mining`), titles.indexOf(`Train ${r} Herbalism`) + 1, `one visit for ${r}`);
});

test('tips: one short why, never an instruction', () => {
	const { INSTRUCTION } = require('../tools/lib/professions/tips');
	for (const s of steps()) {
		const tip = (s.lines.find((l) => /^tip /.test(l)) || '').slice(4);
		if (!tip) continue;
		assert.ok(tip.length <= TIP_MAX, `${s.title}: "${tip}" (${tip.length})`);
		assert.doesNotMatch(tip, INSTRUCTION, s.title);
	}
});

test('an area\'s worth is the time both skills take to their targets there: an area without one kind is none of the step\'s', () => {
	const part = { m: [65, 125], h: [70, 130] };
	const area = (veins, herbs) => ({ walk: 700, respawn: 100, up: veins + herbs, on: [...Array(veins)].map(() => ({ line: MINE, w: 0.5, up: 1 })).concat([...Array(herbs)].map(() => ({ line: HERB, w: 0.5, up: 1 }))) });
	assert.equal(worth(area(0, 20), part), null, 'herbs alone');
	assert.equal(worth(area(20, 0), part), null, 'veins alone');
	const few = worth(area(2, 20), part);
	const even = worth(area(10, 10), part);
	// 60 points each way: 2 veins (1 point a sweep) take 60 sweeps, 10 and 10 (5 a sweep each) 12.
	assert.equal(few.gain, 120 / 60);
	assert.equal(even.gain, 120 / 12);
	assert.ok(even.score > few.score, 'the veins set the pace where they are few');
});

test('a band splits where a common kind of either profession opens, at the matching point of the other skill', () => {
	const pts = (line, reqs) => reqs.flatMap(([req, n]) => [...Array(n)].map(() => ({ name: `k${req}`, req, up: 1, line })));
	const parts = bandParts({ mining: [65, 125], herbalism: [70, 125] }, pts(MINE, [[65, 30], [75, 1]]), pts(HERB, [[70, 20], [85, 20], [100, 20], [115, 20]]));
	assert.deepEqual(parts.map((p) => [p.m, p.h]), [
		[[65, 80], [70, 85]],
		[[80, 100], [85, 100]],
		[[100, 115], [100, 115]],
		[[115, 125], [115, 125]],
	], 'Silver (1 in 31) opens no part of its own; each herb cut has its Mining point on the band\'s line');
});

test('the guide compiles: both skill goals of a step share one list of areas', { skip: hasData ? false : 'data/forever not built' }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const { compileSources } = require('../tools/lib/dsl/project');
	const { format } = require('../tools/lib/dsl/diag');
	const ctx = context(DATA);
	const { diag, guides } = compileSources([{ file: 'guides/forever/professions/herbalism-mining.guide', source: 'forever/professions/herbalism-mining.guide', text }], ctx.data);
	assert.deepEqual(diag.errors.map(format), []);
	const g = guides[0];
	assert.deepEqual([g.kind, g.skillLines], ['profession', [182, 186]]);
	const paired = g.steps.filter((s) => s.goals.filter((x) => x.t === 'skill' && x.candidates).length === 2);
	assert.equal(paired.length, gathers().length);
	for (const s of paired) {
		const [a, b] = s.goals.filter((x) => x.t === 'skill');
		assert.equal(a.candidates, b.candidates, 'one list for both goals');
	}
});
