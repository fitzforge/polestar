'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.resolve(__dirname, '..');
const readGuide = (rel) => fs.readFileSync(path.join(ROOT, 'guides/forever/horde', rel), 'utf8');

test('Horde 30-40/01-hillsbrad-foothills: adds 98094/98095, 533, 556, 1361, pins 552.1/556.1/671.1, orders 671 before 97539', () => {
	const g01 = readGuide('30-40/01-hillsbrad-foothills.guide');
	assert.match(g01, /\baccept 98094\b/);
	assert.match(g01, /\baccept 98095\b/);
	assert.match(g01, /\bturnin 98095\b/);
	assert.match(g01, /\bturnin 533\b/);
	assert.match(g01, /\bturnin 556\b/);
	assert.match(g01, /\baccept 1361\b/);
	assert.match(g01, /goto 45\.3,33\.6 map 1424[\s\S]*?collect 3708 quest 552\.1 npc 2248/);
	assert.match(g01, /goto 14\.2,88\.4 map 1416[\s\S]*?collect 3714 quest 556\.1 npc 2271/);
	assert.match(g01, /goto 29\.1,28\.4 map 1417[\s\S]*?collect 4495 quest 671\.1 npc 2586/);
	assert.ok(g01.indexOf('turnin 671') < g01.indexOf('collect 278225 quest 97539'), '671 turns in before 97539');
	assert.doesNotMatch(g01, /\baccept 557\b/, '557 is taken in 30-40/05, not carried from 30-40/01');
});

test('Horde 30-40/02-thousand-needles: zero grind holds, defers Southern Flats/5561/6143, orders 5741 after Sargeron', () => {
	const g02 = readGuide('30-40/02-thousand-needles.guide');
	assert.doesNotMatch(g02, /^\s*level 32\b/m);
	assert.doesNotMatch(g02, /\bkill 4145 quest 1175\.3\b/);
	assert.doesNotMatch(g02, /\bkill 4131 quest 1147\.3\b/);
	assert.doesNotMatch(g02, /\buse 13892\b/);
	assert.doesNotMatch(g02, /\bkill 4714 quest 6143\.1\b/);
	assert.ok(g02.indexOf('turnin 1434') < g02.indexOf('collect 15750 quest 5741'), '5741 runs after Sargeron at 32+');
});

test('Horde 30-40/03-stranglethorn-vale: zero grind holds, pins 213/189/97328/97329/629, defers 35-38 N.STV', () => {
	const g03 = readGuide('30-40/03-stranglethorn-vale.guide');
	assert.doesNotMatch(g03, /^\s*level 35\b/m);
	assert.match(g03, /\baccept 1112\b/);
	assert.match(g03, /goto 46\.3,21\.4 map 1434[\s\S]*?collect 4106 quest 213\.1 npc 1096/);
	assert.match(g03, /collect 1519 quest 189 npc 702 @31\.2,12\.8 map 1434/);
	assert.match(g03, /goto 24\.25,12\.24 map 1434[\s\S]*?collect 277953 quest 97328\.1/);
	assert.match(g03, /goto 24\.2,22\.4 map 1434[\s\S]*?collect 4094 quest 629\.1/);
	for (const q of [570, 582, 596, 97453]) {
		assert.doesNotMatch(g03, new RegExp(`\\b(accept|turnin) ${q}\\b`), `Q${q} deferred out of 30-40/03`);
	}
	assert.doesNotMatch(g03, /\bturnin 188\b/);
	assert.doesNotMatch(g03, /\bturnin 192\b/);
});

test('Horde 30-40/04-dustwallow-marsh: handles deferred Flats/Desolace II with safe pins, 1202/1270/1276/5821/1115 and direct flight', () => {
	const g04 = readGuide('30-40/04-dustwallow-marsh.guide');
	assert.match(g04, /\bturnin 1361\b/);
	assert.match(g04, /\bturnin 1362\b/);
	assert.match(g04, /\bturnin 1147\b/);
	assert.match(g04, /\bturnin 1175\b/);
	assert.match(g04, /\bturnin 1112\b/);
	assert.match(g04, /\bturnin 1114\b/);
	assert.match(g04, /\baccept 1115\b/);
	assert.match(g04, /goto 56\.2,20\.8 map 1445[\s\S]*?collect 5847 quest 1177\.1 npc 4358/);
	assert.match(g04, /goto 42\.72,13\.85 map 1445[\s\S]*?collect 5959 quest 1322\.1 npc 4413/);
	assert.match(g04, /goto 42\.12,26\.03 map 1445[\s\S]*?kill 4834 quest 1201\.1/);
	assert.match(g04, /goto 34\.4,25\.6 map 1445[\s\S]*?collect 5884 quest 1206\.1 npc 4376/);
	assert.match(g04, /collect 5882 quest 1202\.1 @71\.8,51\.2 map 1445/);
	assert.match(g04, /\baccept 1270\b/);
	assert.match(g04, /\bturnin 1276\b/);
	assert.match(g04, /fly "Shadowprey Village"/);
	assert.match(g04, /\bturnin 5561\b/);
	assert.match(g04, /\bturnin 6143\b/);
	assert.match(g04, /\bturnin 5821\b/);
	assert.match(g04, /goto 34\.5,56\.7 map 1443[\s\S]*?collect 254432 x5 quest 93225\.1 npc 4655/);
	assert.doesNotMatch(g04, /\baccept 1203\b(?!.*optional)/);
	assert.doesNotMatch(g04, /\baccept (1370|1373)\b/);
});

test('Horde 30-40/05-arathi-highlands and 06-badlands: Gromgol/Swamp opener, 1115/1116, 553, 1164 UC turnin, safe pins and Badlands reorder', () => {
	const g05 = readGuide('30-40/05-arathi-highlands.guide');
	const g06 = readGuide('30-40/06-badlands.guide');
	for (const q of [568, 569, 95748, 95773, 97047, 97048, 1115, 1116, 93429, 93430, 1389, 1393, 495, 553, 1164]) {
		assert.match(g05, new RegExp(`\\bturnin ${q}\\b`), `05-arathi turns in ${q}`);
	}
	assert.match(g05, /\baccept 1418\b/);
	assert.match(g05, /collect 3689 quest 544\.2 @19\.4,91\.0 map 1416/);
	assert.match(g05, /goto 17\.5,88\.7 map 1417[\s\S]*?collect 4492 quest 666\.1/);
	assert.match(g05, /collect 213526 "Hybrid Haunch" quest 79677\.1 .* optional/);
	assert.match(g05, /collect 213527 "Smuggler's Spice Blend" quest 79677\.2 @21\.28,83\.98 map 1417 optional/);
	assert.match(g06, /\bturnin 1418\b/);
	assert.match(g06, /goto 15\.1,37\.6 map 1418[\s\S]*?collect 7848 quest 2258\.3 npc 2735/);
	assert.ok(g06.indexOf('turnin 2258') < g06.indexOf('collect 4627 quest 711'), '2258 turns in before Rock Elementals 711');
	assert.ok(g06.indexOf('turnin 1419') < g06.indexOf('collect 5797 quest 1108'), '1419 turns in before Stonevault 1108');
	assert.doesNotMatch(g06, /^\s*level \d+\b/m);
});

test('Horde 40-50/01-stranglethorn-vale: Wave-1 seam receives deferred 570/582/596/97453 and guards 95748/195/1389/1393', () => {
	const g40 = readGuide('40-50/01-stranglethorn-vale.guide');
	for (const q of [570, 582, 596, 97453]) {
		assert.match(g40, new RegExp(`\\baccept ${q}\\b`));
		assert.match(g40, new RegExp(`\\bturnin ${q}\\b`));
	}
	assert.ok(g40.indexOf('turnin 570') < g40.indexOf('accept 572'));
	assert.ok(g40.indexOf('turnin 582') < g40.indexOf('accept 584'));
	assert.match(g40, /when !turnedin 95748/);
	assert.match(g40, /when !turnedin 1389/);
	assert.match(g40, /when !turnedin 1393/);
});
