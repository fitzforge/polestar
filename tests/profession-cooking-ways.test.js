'use strict';
// The Cooking guide's two ways (#4942; routes/cooking.json `ways`, route.js; docs/forge/professions.md, "Route
// files"): it asks first, "Cook what you kill while leveling" or "Fish / Auction House", and every step after is one
// way's or every way's; the meat way's recipes use meat that drops from the beasts of the leveling route at the band's
// levels, for the characters of each band, each with its Auction House way; the Skinning + Cooking guide is that
// way blended with the Skinning areas whose beasts drop the meat; the guide menu's search finds both by the words
// players use.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const skip = !fs.existsSync(path.join(DATA, 'professions.json')) && 'needs data/forever';
const { loadRoute, onlySides } = require('../tools/lib/professions/route');
const read = (name) => fs.readFileSync(path.join(ROOT, 'guides', 'forever', 'professions', `${name}.guide`), 'utf8');

// The guide's steps: { title, when: [...], only, goals: [{ verb, rest }] }.
function stepsOf(text) {
	const out = [];
	let cur = null;
	for (const l of text.split('\n')) {
		if (l.startsWith('step ')) out.push((cur = { title: l.slice(5), when: [], only: null, tip: '', goals: [] }));
		else if (/^\S/.test(l)) cur = null;
		else if (cur && /^ {2}\S/.test(l)) {
			const [, verb, rest = ''] = /^ {2}(\S+)\s*(.*)$/.exec(l);
			if (verb === 'when') cur.when.push(rest);
			else if (verb === 'only') cur.only = rest;
			else if (verb === 'tip') cur.tip = rest;
			else if (verb !== 'zone') cur.goals.push({ verb, rest });
		}
	}
	return out;
}
const wayOf = (s) => (s.when.find((w) => /^way /.test(w)) || '').slice(4) || null;

test('the Cooking guide asks its way first; every later step is one way\'s, or every way\'s when it trains a rank', () => {
	const steps = stepsOf(read('cooking'));
	const [choice, ...rest] = steps;
	assert.deepEqual(choice.goals.filter((g) => g.verb === 'way').map((g) => g.rest.split(' ')[0]), ['meat', 'fish']);
	assert.ok(choice.goals.filter((g) => g.verb === 'way').every((g) => / either -- /.test(g.rest)), 'one of the set, with its line');
	assert.ok(read('cooking').indexOf('step Choose how you get your ingredients') < read('cooking').indexOf('\nsection '), 'before the first section');
	// A rank (its trainer, book, quest and the quest's items) is every way's; everything else is one way's.
	const rank = (s) => s.goals.some((g) => ['train', 'accept', 'turnin', 'level'].includes(g.verb)) || /^Buy Expert Cookbook /.test(s.title) || /which teaches Artisan Cooking/.test(s.tip);
	for (const s of rest) {
		if (rank(s)) assert.equal(wayOf(s), null, `${s.title}: every way's`);
		else assert.ok(['meat', 'fish'].includes(wayOf(s)), `${s.title}: one way's`);
	}
	const crafts = (way) => rest.filter((s) => wayOf(s) === way && s.goals.some((g) => g.verb === 'craft' && / until 300$/.test(g.rest)));
	assert.equal(crafts('meat').length, 1, 'the meat way reaches 300');
	assert.equal(crafts('fish').length, 1, 'the fish way reaches 300');
});

test('every meat get offers its farm and the Auction House; the meat way never buys fish', () => {
	const steps = stepsOf(read('cooking')).filter((s) => wayOf(s) === 'meat' && /^Get /.test(s.title));
	assert.ok(steps.length >= 12);
	for (const s of steps) {
		assert.ok(s.goals.some((g) => g.verb === 'collect' && / nearest gather levels \d+-\d+$/.test(g.rest)), `${s.title}: its farm`);
		assert.ok(s.goals.some((g) => g.verb === 'auction'), `${s.title}: its Auction House way`);
		assert.doesNotMatch(s.title, /Raw /, s.title);
	}
});

test('the meat way: every band\'s meat drops from beasts of the leveling route at its levels, for each of its characters', { skip }, () => {
	const items = require(path.join(DATA, 'items.json'));
	const npcs = require(path.join(DATA, 'npcs.json'));
	const zones = require(path.join(DATA, 'zones.json'));
	const levels = require(path.join(ROOT, 'data', 'route-levels.json')).routes;
	const route = loadRoute('Cooking');
	// The leveling guides each side's route takes, with their levels, races and zone map.
	const guides = {};
	for (const side of ['Alliance', 'Horde']) {
		guides[side] = Object.entries(levels[side]).map(([id, [from, to]]) => {
			const text = fs.readFileSync(path.join(ROOT, 'guides', `${id}.guide`), 'utf8');
			const zone = (/^zone (.+)$/m.exec(text) || [])[1];
			const races = ((/^race (.+)$/m.exec(text) || [])[1] || '').split(',').map((r) => r.trim()).filter(Boolean);
			return { id, from, to, races, map: (Object.values(zones).find((z) => z.name === zone && z.type === 3) || {}).id };
		});
	}
	const bands = route.sections.flatMap((s) => s.route.flatMap((x) => (x.ways || []).filter((w) => w.way === 'meat').flatMap((w) => w.route)));
	assert.ok(bands.length >= 10);
	const misses = [];
	for (const b of bands) {
		const races = b.only && !/^(Alliance|Horde)$/.test(b.only) ? b.only.split(',') : null;
		for (const item of Object.keys(b.mats).filter((k) => (route.materials[k] || []).includes('drop'))) {
			for (const side of onlySides(b.only)) {
				// A starting area's band: the starting guides of its races; else every guide of the side.
				const on = guides[side].filter((g) => !races || !g.races.length || g.races.some((r) => races.includes(r)));
				const drops = Object.entries(((items[item] || {}).drops || {}).npc || {}).filter(([, c]) => c >= 25);
				const hit = on.some((g) => drops.some(([id]) => {
					const n = npcs[id];
					return n && g.map && (n.spawns || {})[g.map] && n.level >= g.from - 3 && n.level <= g.to + 2;
				}));
				if (!hit) misses.push(`${b.from}-${b.to} item ${item} (${side}${races ? `, ${b.only}` : ''})`);
			}
		}
	}
	assert.deepEqual(misses, []);
});

test('Skinning + Cooking: the meat way\'s recipes, no choice asked, its meat skinned for where the beasts drop it', () => {
	const text = read('skinning-cooking');
	assert.match(text, /^skills Skinning, Cooking$/m);
	const steps = stepsOf(text);
	assert.ok(!steps.some((s) => s.goals.some((g) => g.verb === 'way') || wayOf(s)), 'one way: no choice, no way gate');
	const route = loadRoute('Cooking');
	const meat = new Set(route.sections.flatMap((s) => s.route.flatMap((x) => (x.ways || []).filter((w) => w.way === 'meat').flatMap((w) => w.route.map((b) => b.recipe)))));
	const crafted = new Set(steps.flatMap((s) => s.goals.filter((g) => g.verb === 'craft').map((g) => Number(g.rest.split(' ')[0]))));
	assert.deepEqual([...crafted].sort(), [...meat].sort(), 'the same recipe picks as the Cooking guide\'s meat way');
	const skins = steps.filter((s) => /^Skin beasts for \d+ /.test(s.title) && !/Leather|Hide|Scraps/.test(s.title));
	assert.ok(skins.length >= 4, 'stretches whose meat is skinned for');
	for (const s of skins) assert.ok(s.goals.some((g) => g.verb === 'collect' && / gather Skinning \d+/.test(g.rest)), `${s.title}: gathered while skinning`);
	assert.ok(steps.some((s) => s.goals.some((g) => g.verb === 'craft' && / until 300$/.test(g.rest))), 'Cooking reaches 300');
	assert.ok(steps.some((s) => s.goals.some((g) => g.verb === 'skill' && /^Skinning 300\b/.test(g.rest))), 'Skinning reaches 300');
});

test('the guide menu\'s search finds both guides by "cooking meat" and "cook what I kill"', () => {
	// Each guide's own header (title, keywords) with a step of its own, registered as Polestar's pack registers it.
	const { compile, writeTestPack, fixtureData } = require('./helpers/dsl');
	const { runAddon } = require('./helpers/lua');
	const head = (name) => read(name).split('\n').filter((l) => /^(guide|title|category|levels|zone|keywords|skills) /.test(l)).join('\n');
	const r = compile(Object.fromEntries(['cooking', 'skinning-cooking'].map((n) => [`${n}.guide`, `${head(n)}\n\nstep Learn it\n  task "Go on"\n`])));
	assert.deepEqual(r.errors, []);
	const { scripts } = writeTestPack(r.guides, fixtureData());
	const loads = scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
	const { emitted } = runAddon({ stubs: ['stub_world.lua'], addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }], script: `do local ns = {}
		${loads}
		end
		stub.login(); stub.advance(0.5)
		local out = {}
		for _, q in ipairs({ "cooking meat", "cook what I kill" }) do
			local ids = {}
			for _, x in ipairs(Polestar.Search.Query(q, { kinds = { guide = true } }) or {}) do if x.kind == "guide" then ids[#ids + 1] = x.id end end
			table.sort(ids)
			out[q] = ids
		end
		emit(out)` });
	for (const q of ['cooking meat', 'cook what I kill']) assert.deepEqual(Object.values(emitted[0][q]), ['forever/professions/cooking', 'forever/professions/skinning-cooking'], q);
});
