'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.resolve(__dirname, '..');
const read = (rel) => fs.readFileSync(path.join(ROOT, rel), 'utf8');

test('H1 Mulgore: Dwarven Digging (746) and Sharing the Land (745) run before Galak centaurs (99080), and Rites of the Earthmother (776) is included', () => {
	const text = read('guides/forever/horde/tauren/01-mulgore.guide');
	const i746 = text.indexOf('step Dwarven Digging');
	const i745 = text.indexOf('step Sharing the Land');
	const i99080 = text.indexOf('step Galak centaurs');
	assert.ok(i746 > 0 && i745 > 0 && i99080 > 0);
	assert.ok(i746 < i99080, 'Dwarven Digging (746) must run before Herak the Pillager (99080)');
	assert.ok(i745 < i99080, 'Sharing the Land (745) must run before Herak the Pillager (99080)');
	assert.match(text, /accept 776/);
	assert.match(text, /collect 4841 quest 776\.1/);
	assert.match(text, /turnin 776/);
});

test('H1 Tirisfal Glades: The Family Crypt (408) is accepted, worked on the Agamand pass, and turned in at Brill', () => {
	const text = read('guides/forever/horde/undead/01-tirisfal-glades.guide');
	const iAcc = text.indexOf('accept 408');
	const iWork = text.indexOf('collect 3082 quest 408.3');
	const iTurn = text.indexOf('turnin 408');
	assert.ok(iAcc > 0 && iWork > iAcc && iTurn > iWork);
});

test('H1 02-the-barrens: Trial of the Lake (15877) uses terrace pin, Chen part 2 (821) and The Demon Seed (924) are included, and 883-884 remain optional', () => {
	const text = read('guides/forever/horde/02-the-barrens.guide');
	assert.match(text, /use 15877 @36\.2,40\.5/);
	assert.doesNotMatch(text, /use 15877 @36\.0,41\.4/);
	assert.match(text, /accept 821/);
	assert.match(text, /collect 4893 npc 3425 quest 821\.1/);
	assert.match(text, /collect 4894 npc 3245 quest 821\.2/);
	assert.match(text, /collect 4895 npc 3240 quest 821\.3/);
	assert.match(text, /turnin 821/);
	assert.match(text, /accept 822/);
	assert.match(text, /accept 924 only Orc,Troll/);
	assert.match(text, /interact 3525 quest 924\.1/);
	assert.match(text, /turnin 924/);
	assert.match(text, /accept 883 optional/);
	assert.match(text, /accept 884 optional/);
});

test('H1 04-the-barrens: Baeldun fortress (846) pins outer ramparts, Ordanus (1088) is group-gated, Isha Awak (873) runs after Stonetalon, and Chen part 3 (822) is included', () => {
	const text = read('guides/forever/horde/04-the-barrens.guide');
	assert.match(text, /collect 5017 npc 3377 quest 846\.1 @48\.3,84\.2 map 1413/);
	assert.match(text, /collect 5018 npc 3377 quest 846\.2 @48\.3,84\.2 map 1413/);
	assert.match(text, /collect 5019 npc 3377 quest 846\.3 @48\.3,84\.2 map 1413/);
	assert.match(text, /when group 1088[\s\S]*?accept 1088/);
	const iCharred = text.indexOf('step The Charred Vale');
	const iSeerethEnd = text.lastIndexOf('step Seereth Stonebreak');
	const iIsha = text.indexOf('step Isha Awak');
	assert.ok(iCharred > 0 && iSeerethEnd > iCharred && iIsha > iSeerethEnd, 'Isha Awak (873) must run after Stonetalon');
	assert.match(text, /collect 4896 quest 822\.3/);
	assert.match(text, /collect 4898 quest 822\.1/);
	assert.match(text, /collect 4897 quest 822\.2/);
	assert.match(text, /turnin 822/);
	assert.match(text, /accept 884 optional/);
	assert.match(text, /accept 885 optional/);
});

test('H1 07-ashenvale: Ordanus (1088) is group-gated, Incendia Agave (5062) loops NW nodes, Tear of the Moons (857) and Sharptalon (2/247) are included, and no forbidden starters', () => {
	const text = read('guides/forever/horde/07-ashenvale.guide');
	assert.match(text, /step Ordanus\n\s+when group 1088\n\s+when onquest 1088/);
	assert.match(text, /step Incendia Agave\n\s+zone Thousand Needles\n\s+loop[\s\S]*?goto 33\.3,32\.9 map 1441[\s\S]*?collect 12732 x10 quest 5062/);
	assert.match(text, /accept 857/);
	assert.match(text, /collect 5038 quest 857 @49\.1,84\.2 map 1413/);
	assert.match(text, /turnin 857/);
	assert.match(text, /step Fly to Splintertree Post[\s\S]*?when turnedin 6383[\s\S]*?when !turnedin 2[\s\S]*?turnin 247 direct/);
	assert.match(text, /accept 6504 optional/);
	assert.doesNotMatch(text, /\b(3513|1152|1159)\b/);
});

test('H1 seed copies match guides exactly', () => {
	for (const g of ['02-the-barrens.guide', '04-the-barrens.guide', '07-ashenvale.guide']) {
		assert.equal(
			read(`guides/forever/horde/${g}`),
			read(`forge/seed/guides/forever/horde/${g}`),
			`forge/seed copy of ${g} must match guides/`
		);
	}
});
