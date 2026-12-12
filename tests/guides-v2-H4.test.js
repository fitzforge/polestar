'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.resolve(__dirname, '..');
const readGuide = (rel) => fs.readFileSync(path.join(ROOT, 'guides/forever', rel), 'utf8');

test('Horde 50-60/01-un-goro-crater: pure Kalimdor, Loop-2 Trappers loop, safe pins and Loop-2 Super Sticky', () => {
	const g01 = readGuide('horde/50-60/01-un-goro-crater.guide');
	assert.doesNotMatch(g01, /\b(accept|turnin) (3821|3822|4296|4726|4022|5094|5096|5021|5023)\b/);
	assert.doesNotMatch(g01, /Boat to Powderfuse Port/);
	assert.match(g01, /fly "Orgrimmar"/);
	assert.ok(g01.indexOf('turnin 4284') < g01.indexOf('kill 6512 quest 4145.2'), 'Bloodpetal Trappers run in Loop 2 after Refuge turn-ins');
	assert.match(g01, /goto 29\.85,44\.27 map 1449 r 30/);
	assert.match(g01, /use 12472 quest 974\.1 @49\.6,45\.0 map 1449/);
	assert.match(g01, /collect 11837 quest 4496\.1 npc 6551 @46\.37,74\.48 map 1449/);
	assert.ok(g01.indexOf('turnin 4284') < g01.indexOf('collect 11834 quest 4504'), 'Super Sticky runs in Loop 2');
	assert.match(g01, /kill 9167 quest 4501\.2 @26\.4,38\.4 map 1449/);
	assert.match(g01, /use 11804 quest 4491\.1 @49\.0,36\.0 map 1449/);
	assert.doesNotMatch(g01, /^\s*level \d+\b/m);
});

test('Horde 50-60/02-felwood: pure Kalimdor, Emerald Sanctuary turn-ins + one-pass Azshara with Ursolan/Legashi chains and Rimtori after Valormok', () => {
	const g02 = readGuide('horde/50-60/02-felwood.guide');
	assert.doesNotMatch(g02, /zone Western Plaguelands/);
	assert.doesNotMatch(g02, /\baccept 91610\b/, 'never add Winter Frontier Fishery');
	for (const q of [5535, 5536, 86746, 86752, 86791, 86799, 86804, 86925, 86926, 86927, 86777, 86792, 86796, 86797, 86812, 86813]) {
		assert.match(g02, new RegExp(`\\baccept ${q}\\b`), `accept ${q} present`);
		assert.match(g02, new RegExp(`\\bturnin ${q}\\b`), `turnin ${q} present`);
	}
	assert.match(g02, /\baccept 86798\b/);
	assert.match(g02, /collect 235470 quest 86926\.1 @57\.94,22\.11 map 1447/);
	assert.match(g02, /goto 62\.65,17\.86 map 1447 r 30/);
	assert.match(g02, /\baccept 91500\b/, 'Magus Rimtori accepted from Sin\'dorei Tome in 02-felwood');
	assert.doesNotMatch(g02, /collect 10597 quest 91500\.1/, 'Magus Rimtori (55) deferred to 04-azshara at 54+');
	assert.doesNotMatch(g02, /^\s*level \d+\b/m);
});

test('Horde 50-60/03-winterspring: safe loops on 4521.1/8461, Bloodvenom -> Ratchet -> Camp Mojache -> TB, optional Morrowgrain, defers 5082/87346 to 04', () => {
	const g03 = readGuide('horde/50-60/03-winterspring.guide');
	assert.match(g03, /goto 51\.32,33\.83 map 1452 r 30/);
	assert.match(g03, /goto 60\.9,8\.42 map 1448 r 30/);
	assert.match(g03, /\bturnin 4521\b/);
	assert.match(g03, /\bturnin 8461\b/);
	assert.match(g03, /\bcollect 15879 quest 6162\b/);
	assert.match(g03, /\bturnin 3804 direct optional\b/);
	assert.doesNotMatch(g03, /\baccept 87346\b/, 'Chieftain Bloodmaw (55-56) deferred to 04-azshara at 54+');
	assert.doesNotMatch(g03, /\bsethome\b/);
	assert.doesNotMatch(g03, /^\s*level \d+\b/m);
});

test('Horde 50-60/04-azshara: unchanged ID with 54+ Kalimdor opener (5082/87346/91500) + EK S->N sweep, 4061/4062/81900/2801 and 0 orphan 3568', () => {
	const g04 = readGuide('horde/50-60/04-azshara.guide');
	assert.match(g04, /^guide forever\/horde\/50-60\/04-azshara$/m);
	assert.match(g04, /^title Searing Gorge, Burning Steppes & Blasted Lands$/m);
	assert.match(g04, /goto 30\.34,36\.33 map 1452 r 30/);
	assert.match(g04, /\bturnin 6162\b/);
	assert.match(g04, /\bturnin 86798\b/);
	assert.match(g04, /\baccept 87346\b/);
	assert.match(g04, /\bturnin 87346\b/);
	assert.match(g04, /use 249390 quest 91500\.1 @60\.2,31\.4 map 1447/);
	assert.match(g04, /\bturnin 91500\b/);
	assert.match(g04, /Zeppelin to Grom'gol/);
	assert.match(g04, /fly "Kargath"/);
	assert.match(g04, /collect 10552 quest 3452\.1 @29\.6,26\.2 map 1427/);
	assert.match(g04, /\baccept 81900\b/);
	assert.match(g04, /\bturnin 81900\b/);
	assert.match(g04, /\baccept 4061\b/);
	assert.match(g04, /\bturnin 4061\b/);
	assert.match(g04, /\baccept 4062\b/);
	assert.match(g04, /\bturnin 4062\b/);
	assert.match(g04, /\baccept 2801\b/);
	assert.match(g04, /\bturnin 2801\b/);
	assert.match(g04, /goto 96\.0,31\.5 map 1428 r 15/);
	assert.match(g04, /goto 89\.47,43\.89 map 1428 r 30/);
	assert.match(g04, /goto 65\.87,36\.55 map 1428 r 30/);
	assert.match(g04, /goto 49\.1,36\.56 map 1419 r 30/);
	assert.match(g04, /\bturnin 3822\b/);
	assert.match(g04, /\bturnin 4022\b/);
	assert.match(g04, /\bturnin 2581\b/);
	assert.match(g04, /\bturnin 2583\b/);
	assert.match(g04, /\bturnin 2585\b/);
	assert.doesNotMatch(g04, /\baccept 3568\b/, 'no orphan Seeping Corruption accept after Azshara');
	assert.doesNotMatch(g04, /^\s*level \d+\b/m);
});

test('Horde 50-60/05-eastern-plaguelands: no Tarren Mill ping-pong, 5845/5846/4987/5204/5385/97403, east Terrordale pin, optional 5887 & 5235 & 13140', () => {
	const g04 = readGuide('horde/50-60/04-azshara.guide');
	assert.match(g04, /getfp "Moonglade" npc 12740/, '04-azshara teaches Moonglade flight path at Faustron');
	assert.match(g04, /collect 12771 @32\.4,37\.1 map 1452/, '12771 Empty Firewater Flask points to Frostfire Hot Springs Pathfinders/Totemics, not Donova');
	const g05 = readGuide('horde/50-60/05-eastern-plaguelands.guide');
	assert.doesNotMatch(g05, /fly "Tarren Mill"/);
	assert.ok(g05.indexOf('turnin 5845') < g05.indexOf('collect 15884 quest 6164'), 'Augustus runs after Of Lost Honor at 56.5+');
	assert.match(g05, /use 15042 quest 5901\.1 @21\.0,30\.36 map 1423 live/);
	assert.match(g05, /collect 15043 quest 5901 @21\.0,30\.36 map 1423 live/);
	assert.match(g05, /turnin 5887 direct optional/);
	assert.match(g05, /accept 5235 optional/);
	assert.match(g05, /collect 13140 optional/, 'Blood Red Key stays optional so Shadow Hold never forces farming a ~3% drop');
	for (const q of [4987, 5845, 5846, 5204, 5385, 97403]) {
		assert.match(g05, new RegExp(`\\baccept ${q}\\b`), `accept ${q} present`);
		assert.match(g05, new RegExp(`\\bturnin ${q}\\b`), `turnin ${q} present`);
	}
	assert.doesNotMatch(g05, /\baccept 4842\b/, '4842 Strange Sources runs once cleanly in 07-felwood rather than doubling back in 05-epl');
	assert.match(g05, /\bturnin 4808\b/);
	assert.match(g05, /\bturnin 4809\b/);
	assert.doesNotMatch(g05, /\baccept 5163\b/);
	assert.doesNotMatch(g05, /^\s*level \d+\b/m);
});

test('Horde 50-60/mount-hyjal -> 07-felwood -> 06-silithus chain: Everlook start, optional 8469, clean 4842/1123/5163/5527 endings', () => {
	const hy = readGuide('50-60/mount-hyjal.guide');
	const g07 = readGuide('horde/50-60/07-felwood.guide');
	const g06 = readGuide('horde/50-60/06-silithus.guide');
	assert.match(hy, /^next forever\/horde\/50-60\/07-felwood$/m);
	assert.match(hy, /^next forever\/alliance\/50-60\/06-silithus$/m);
	assert.match(hy, /only Horde[\s\S]*when onquest 1123[\s\S]*turnin 1123[\s\S]*accept 1124/, 'Mount Hyjal Moonglade stop handles Horde 1123 catch-up');
	assert.match(g07, /^next forever\/horde\/50-60\/06-silithus$/m);
	assert.match(g07, /\baccept 93406\b/);
	assert.match(g07, /collect 258323 x4 quest 93406/);
	assert.match(g07, /\baccept 4842\b[\s\S]*\bcomplete 4842\b[\s\S]*\bturnin 4842\b/, '4842 Strange Sources runs once in 07-felwood');
	assert.match(g07, /fly "Bloodvenom Post"/);
	assert.match(g07, /fly "Gadgetzan"/);
	assert.match(g07, /turnin 8469 direct optional/);
	assert.doesNotMatch(g06, /^next /m, '06-silithus is the final Horde guide');
	assert.doesNotMatch(g06, /\baccept (3942|6844)\b/, 'no orphaned Linken/Umber accepts at end of chain');
	assert.match(g06, /when complete 5163[\s\S]*turnin 5163/, 'existing 5163 carriers can finish at Umi');
	assert.match(g06, /when complete 5527[\s\S]*turnin 5527/, '5527 carriers have a reachable Moonglade turn-in');
	assert.doesNotMatch(g07, /^\s*level \d+\b/m);
	assert.doesNotMatch(g06, /^\s*level \d+\b/m);

	const h3002 = readGuide('horde/30-40/02-thousand-needles.guide');
	assert.match(h3002, /when level>=32[\s\S]*accept 5361/, '5361 Family Tree gated on level 32');
	assert.match(h3002, /collect 20310 x1 @54\.8,23\.5 map 1443 optional/, 'Flayed Demon Skin stays optional');
	const h4001b = readGuide('horde/40-50/01b-riverglades.guide');
	assert.ok(h4001b.indexOf('turnin 95951') < h4001b.indexOf('accept 95033'), '95033 taken on Tan\'jani return visit at 40+');
	assert.match(h4001b, /step Boss Tho'grun[\s\S]*loop[\s\S]*collect 4640 quest 782\.1/, 'Boss Tho\'grun uses patrol loop');
	const h4005 = readGuide('horde/40-50/05-the-hinterlands.guide');
	assert.match(h4005, /goto 61\.78,59\.18 "Zeppelin to Grom'gol"/, 'Undercity -> Grom\'gol zeppelin uses Hin Denburg dock');
});
