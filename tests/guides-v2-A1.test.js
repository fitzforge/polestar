'use strict';
// Band A1 (Alliance 1-32) route safety and pacing regression tests.

const { describe, test } = require('node:test');
const assert = require('node:assert/strict');
const { skip, goals, at, is, levelFrom } = require('./helpers/guides-reported');

describe('routes-v2 Band A1 (Alliance 1-32)', () => {
	test('nightelf/01-teldrassil: players finish level 9-10 quests and Lake Al\'Ameth before level 12 bosses (486, 98392.3, 2518)', { skip }, () => {
		const tel = goals('forever/alliance/nightelf/01-teldrassil.guide');
		const shayla = at(tel, 'turnin 490', is('turnin', 490));
		const byancie = at(tel, 'turnin 99050', is('turnin', 99050));
		const ursal = at(tel, 'kill 486.1', (g) => g.t === 'kill' && g.quest === 486);
		const turninUrsal = at(tel, 'turnin 486', is('turnin', 486));
		const arysa = at(tel, 'collect 98392.3', (g) => g.t === 'collect' && g.quest === 98392 && g.oi === 3);
		const sathrah = at(tel, 'collect 2518.1', (g) => g.t === 'collect' && g.quest === 2518);
		assert.ok(shayla < byancie && byancie < ursal, '490 and 99050 turn in before Ursal the Mauler');
		assert.ok(ursal < turninUrsal && turninUrsal < arysa && turninUrsal < sathrah, 'Ursal turns in before Witchmother Arysa and Lady Sathrah');
	});

	test('nightelf/02-darkshore: Moonstalkers stay in safe 14-15 hills and Anaya Dawnrunner waits for level 15 after Auberdine turn-ins', { skip }, () => {
		const ds = goals('forever/alliance/nightelf/02-darkshore.guide');
		const fangs = ds.filter(({ goal }) => goal.t === 'collect' && goal.quest === 1002);
		assert.ok(fangs.length >= 2, 'Moonstalker fangs on along step and Buzzbox 323 step');
		for (const { goal } of fangs) {
			assert.ok(Array.isArray(goal.spots) && goal.spots.length >= 2, '1002 uses an explicit safe search loop');
			assert.ok(goal.spots.every((s) => !s.alt), '1002 loop drops Moonstalker Sire alt spots');
		}
		const auberdine = at(ds, 'turnin 985', is('turnin', 985));
		const anaya = at(ds, 'collect 963.1', (g) => g.t === 'collect' && g.quest === 963);
		assert.ok(auberdine < anaya, 'Anaya Dawnrunner runs after the second-loop Auberdine turn-in');
		assert.ok(levelFrom(ds[anaya].step) >= 15, 'Anaya step requires level 15+');
	});

	test('dwarf & gnome 01-dun-morogh: Stonesplinter Seers loop stays north of level 15-16 troggs', { skip }, () => {
		for (const file of ['forever/alliance/dwarf/01-dun-morogh.guide', 'forever/alliance/gnome/01-dun-morogh.guide']) {
			const list = goals(file);
			const pouch = list[at(list, 'collect 94466.2', (g) => g.t === 'collect' && g.quest === 94466 && g.oi === 2)].goal;
			assert.ok(Array.isArray(pouch.spots) && pouch.spots.length >= 2, `${file}: 94466.2 uses an explicit loop`);
			assert.ok(pouch.spots.every((s) => !s.alt && s.y < 83), `${file}: 94466.2 stays north of south-end troggs`);
		}
	});

	test('02-westfall: Tome of Divinity Linen Cloth uses bag count anywhere, and Reading Room is on the Stormwind stop', { skip }, () => {
		const wf = goals('forever/alliance/02-westfall.guide');
		const cloth = wf[at(wf, 'collect 2589', (g) => g.t === 'collect' && g.item === 2589)].goal;
		assert.equal(cloth.map, undefined, '1644 Linen Cloth does not point at Stormwind Old Town or canal mobs');
		assert.equal(cloth.count, 10, 'collects 10 Linen Cloth');
		assert.ok(at(wf, 'accept 97234', is('accept', 97234)) < at(wf, 'turnin 97234', is('turnin', 97234)), 'Reading Room accepted and turned in on Stormwind stop');
	});

	test('03-darkshore: Trial of the Lake guides to the Shrine of Remulos and Tower of Althalaxx stays on the western base slope', { skip }, () => {
		const ds = goals('forever/alliance/03-darkshore.guide');
		const bauble = ds[at(ds, 'use 15877', (g) => g.t === 'use' && g.item === 15877)].goal;
		assert.equal(bauble.map, undefined, 'use 15877 follows the Shrine goto without flagging neutral sanctuary NPCs');
		const parch = ds[at(ds, 'collect 966.1', (g) => g.t === 'collect' && g.quest === 966)].goal;
		assert.ok(Array.isArray(parch.spots) && parch.spots.length >= 2 && parch.spots.every((s) => !s.alt), '966.1 uses an explicit safe base-slope loop');
	});

	test('03-loch-modan: Banner of the Fallen Headsplitter loop stays north of the Badlands pass', { skip }, () => {
		const lm = goals('forever/alliance/03-loch-modan.guide');
		const kill = lm[at(lm, 'kill 86585.1', (g) => g.t === 'kill' && g.quest === 86585)].goal;
		assert.ok(Array.isArray(kill.spots) && kill.spots.length >= 2, '86585.1 uses an explicit northern loop');
		assert.ok(kill.spots.every((s) => !s.alt && s.y < 85), '86585.1 stays clear of the Badlands pass Cave Hunters');
	});

	test('05-duskwood: Ghoul Ribs (58/133) and Proving Your Worth (323) loops compile on Duskwood (map 1431) and stay clear of Felstrom, Morbent Fel, and Mor\'Ladim', { skip }, () => {
		const dw = goals('forever/alliance/05-duskwood.guide');
		const ribs = dw[at(dw, 'collect 133', (g) => g.t === 'collect' && g.quest === 133)].goal;
		assert.equal(ribs.map, 1431, '133 Ghoul Ribs compiles on Duskwood (1431), not Westfall (1436)');
		const spreader = dw[at(dw, 'kill 58.1', (g) => g.t === 'kill' && g.quest === 58)].goal;
		assert.equal(spreader.map, 1431, '58.1 Plague Spreader compiles on Duskwood (1431), not Westfall (1436)');
		assert.ok(Array.isArray(spreader.spots) && spreader.spots.length >= 2 && spreader.spots.every((s) => !s.alt && s.x >= 23), '58.1 stays on the north-eastern cemetery edge');
		for (const npc of [1110, 787, 785]) {
			const g = dw[at(dw, `kill 323 npc ${npc}`, (x) => x.t === 'kill' && x.quest === 323 && x.npc === npc)].goal;
			assert.equal(g.map, 1431, `323 npc ${npc} compiles on Duskwood (1431), not Westfall (1436)`);
			assert.ok(Array.isArray(g.spots) && g.spots.length >= 2 && g.spots.every((s) => !s.alt && s.y <= 30.2), `323 npc ${npc} stays on the northern graves`);
		}
	});

	test('06-wetlands: Whelgar\'s Excavation Site relics stick to outer northern/western dig edges', { skip }, () => {
		const wl = goals('forever/alliance/06-wetlands.guide');
		for (const oi of [1, 2, 3, 4]) {
			const g = wl[at(wl, `collect 299.${oi}`, (x) => x.t === 'collect' && x.quest === 299 && x.oi === oi)].goal;
			assert.ok(Array.isArray(g.spots) && g.spots.length >= 2 && g.spots.every((s) => !s.alt), `299.${oi} uses outer dig loop`);
		}
	});
});
