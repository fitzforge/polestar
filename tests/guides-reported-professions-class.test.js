'use strict';
// Player-reported guide fixes for class and profession guides.
// Shared helpers: tests/helpers/guides-reported.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData, Data } = require('../tools/lib/dsl/data');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { DATA } = require('../tools/lib/paths');
const { runAddon } = require('./helpers/lua');
const { writeTestPack } = require('./helpers/dsl');
const { writeCodexPack } = require('./helpers/codex');
const { makeProjector, dist } = require('../tools/lib/route/geo');
const {
	skip,
	DUN_MOROGHS,
	compiled,
	goals,
	allGuides,
	at,
	is,
	located,
	everyone,
	yards,
	headers,
	where,
	required,
	refData,
} = require('./helpers/guides-reported');

// These approaches contain only explicit coordinates and quest-state predicates, so
// exercise their actual source without the optional reference data. The task after
// each approach makes its applicability observable without the later chain's work.
for (const [verb, quest] of [['accept', 98393], ['turnin', 98397]]) {
	test(`Cat Form: the entrance before ${verb} ${quest} is needed only until that visit is done (#2294)`, async (t) => {
		const file = path.join(OFFICIAL_DIR, 'forever/class/druid/cat-form.guide');
		const text = fs.readFileSync(file, 'utf8');
		const diag = new Diagnostics();
		const ast = parseGuide(text, file, diag);
		assert.deepEqual(diag.errors, []);
		const isVisit = (s) => s.goals.some((g) => g.verb === verb && g.quest === quest);
		assert.equal(ast.steps.filter(isVisit).length, 1, 'the visit is unambiguous');
		const visit = ast.steps.findIndex(isVisit);
		assert.ok(visit > 0, `the ${quest} visit has an approach`);
		const lines = text.split('\n');
		const source = [
			...lines.slice(0, ast.steps[0].line - 1),
			...lines.slice(ast.steps[visit - 1].line - 1, ast.steps[visit].line - 1),
			'step Continue after the visit', '  task "Continue"',
		].join('\n');
		const maps = new Data({ zones: {
			1450: { id: 1450, name: 'Moonglade', type: 3 },
			1457: { id: 1457, name: 'Darnassus', type: 3 },
		} });
		const compiled = compileSources([{ file, text: source }], maps);
		assert.deepEqual(compiled.diag.list, []);
		const approach = compiled.guides[0].steps[0];
		const door = approach.goals.find((g) => g.t === 'goto');
		assert.ok(door, 'keep the entrance needed to reach the upstairs trainer (#1338)');
		assert.deepEqual([door.map, door.x, door.y], [1457, 35.8, 11.6]);
		if (verb === 'accept') assert.ok(approach.goals.some((g) => g.t === 'level' && g.level === 20));
		const pack = writeTestPack(compiled.guides, maps);
		try {
			const loads = pack.scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
			const states = ['untaken', 'held', 'turnedIn'].map((state) => ({ state, level: 20 }));
			if (verb === 'accept') states.push({ state: 'untaken', level: 19 });
			for (const race of ['NightElf', 'Skyborne']) {
				for (const { state, level } of states) {
					await t.test(`${race}, ${state}, level ${level}`, () => {
						const [out] = runAddon({
							stubs: ['stub_world.lua'],
							before: `local w = stub.world
								w.race, w.raceName, w.faction, w.class, w.className = "${race}", "${race}", "Alliance", "DRUID", "Druid"
								w.level = ${level}
								w.addMap(1450, {name="Moonglade", c=1, left=-1381.25, right=-3689.583, top=8491.666, bottom=6952.083})
								w.addMap(1457, {name="Darnassus", c=1, left=2938.363, right=1880.03, top=10238.316, bottom=9532.587})
								w.moveTo(1450, 40, 60)`,
							addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
							saved: { Polestar: 'PolestarDB = {schema=1, settings={behavior={autoSelectGuide=false}}}' },
							script: `do local ns = {}
								${loads}
								end
								local w = stub.world
								${state !== 'untaken' ? `w.accept(${quest}, {})` : ''}
								${state === 'turnedIn' ? `w.turnIn(${quest})` : ''}
								stub.login(); stub.advance(0.5)
								local E = Polestar.Engine
								E.SetGuide("forever/class/druid/cat-form"); stub.advance(0.5)
								emit({step=E.GetStepIndex(), point=E.GetWaypoint(), firstDone=E.GetStepView(1).goals[1].status=="done"})`,
						}).emitted;
						const completed = state === 'turnedIn' || (verb === 'accept' && state === 'held');
						assert.equal(out.step, completed ? 2 : 1, 'only completed work makes this visit unnecessary');
						if (!completed && level === 20) assert.deepEqual([out.point.map, out.point.x, out.point.y], [1457, 35.8, 11.6]);
						if (level === 19) assert.equal(out.firstDone, false, 'the level goal still holds the approach');
					});
				}
			}
		} finally {
			fs.rmSync(pack.dir, { recursive: true, force: true });
		}
	});
}


// This regression needs no local reference build: compile the actual headers,
// whose index Lookup uses, with one inert step. Display names and zone ids are
// from the checked-in guide packs; quest mechanics are not part of this fixture.
const TOTEMS = [[5175, 'earth'], [5176, 'fire'], [5177, 'water'], [5178, 'air']];

function totemHeaders() {
	const items = Object.fromEntries([
		[5175, 'Earth Totem'], [5176, 'Fire Totem'], [5177, 'Water Totem'], [5178, 'Air Totem'],
		[6637, 'Water Sapta'], [263412, 'Totem of Charged Flames'],
		[280607, "Lightning's Grasp"], [280605, "Tidebringer's Claw"],
		[280604, 'Rage of the Storm'], [280696, "Elementalist's Guard"],
	].map(([id, name]) => [id, { id, name }]));
	const zones = Object.fromEntries([
		[1426, 'Dun Morogh'], [1411, 'Durotar'], [1413, 'The Barrens'],
		[1455, 'Ironforge'], [1454, 'Orgrimmar'],
	].map(([id, name]) => [id, { id, name }]));
	const headerData = new Data({ items, zones });
	const sources = TOTEMS.flatMap(([, element]) => ['alliance', 'horde'].map((side) => {
		const file = path.join(OFFICIAL_DIR, `forever/class/shaman/call-of-${element}-${side}.guide`);
		const text = fs.readFileSync(file, 'utf8');
		const firstStep = text.search(/^step(?:\s|$)/m);
		assert.ok(firstStep > 0, `${file}: the authored header ends before the steps`);
		return { file, text: text.slice(0, firstStep) + 'step\n  note Header lookup test\n' };
	}));
	const { guides, diag } = compileSources(sources, headerData);
	assert.deepEqual(diag.sorted(), []);
	assert.equal(guides.length, 8);
	return { guides, headerData };
}


for (const [side, race] of [['Alliance', 'Dwarf'], ['Horde', 'Orc']]) {
	test(`${side} Shaman totems: item Lookup opens the authored class guide (#2331, Logan)`, () => {
		const { guides, headerData } = totemHeaders();
		const pack = writeTestPack(guides, headerData);
		// A real serialized Codex pack lets the public action load normally.
		// It intentionally has no totem records: this tests curated selection,
		// not the generated quest chain or its unavailable Forever-only facts.
		const codex = writeCodexPack(require('./fixtures/codex/lookup.json'));
		try {
			const [opened, fallback] = runAddon({
				stubs: ['stub_world.lua', 'stub_encoding.lua'],
				before: `local w = stub.world
					w.race, w.raceName, w.faction = "${race}", "${race}", "${side}"
					w.class, w.className, w.classID, w.level = "SHAMAN", "Shaman", 7, 30
					${codex.stubLua}`,
				addons: ['Polestar', { name: 'Polestar_Guides', files: pack.scripts }],
				login: true,
				script: `local L, E, G = Polestar.Lookup, Polestar.Engine, Polestar.Guides
					local result = {}
					for _, item in ipairs({5175, 5176, 5177, 5178}) do
						local id, reason = L.Guide("item", item)
						result[#result + 1] = { opened = id or false, reason = reason or false,
							active = E.GetGuide() and E.GetGuide().id or false }
					end
					emit(result)
					-- Another class gets none of them: 0.4.0 never offers a guide of another class (#2462).
					stub.world.class, stub.world.className, stub.world.classID = "WARRIOR", "Warrior", 1
					local curated = L.CuratedGuide("item", 5177)
					local id = L.Guide("item", 5177)
					emit({ curated = curated or false, opened = id or false,
						matches = curated and G.GuideMatches(G.Get(curated), Polestar.Compat.GetPlayerInfo()) or false,
						active = E.GetGuide() and E.GetGuide().id or false })`,
			}).emitted;
			assert.deepEqual(opened.map((r) => r.opened), TOTEMS.map(([, element]) => `forever/class/shaman/call-of-${element}-${side.toLowerCase()}`));
			for (const row of opened) assert.equal(row.active, row.opened, 'the selected guide is active');
			for (const [item, element] of TOTEMS) for (const faction of ['alliance', 'horde']) {
				assert.deepEqual(guides.find((g) => g.id.endsWith(`call-of-${element}-${faction}`)).collects, [item], 'only the primary totem is indexed');
			}
			assert.equal(fallback.curated, false, 'a Warrior is never sent to a Shaman guide (#2462)');
			assert.notEqual(fallback.opened, `forever/class/shaman/call-of-water-${side.toLowerCase()}`);
		} finally {
			fs.rmSync(pack.dir, { recursive: true, force: true });
			codex.cleanup();
		}
	});
}


test("Tyr's Watch: Tanis Alderwood's goals carry his Undercity floor's height, from the Forever TDB when classic-db lacks him (#855)", { skip: skip || needs('spawnz.json') }, () => {
	const list = goals('forever/class/paladin/tyrs-watch.guide');
	for (const pred of [is('turnin', 94434), is('accept', 94435)]) {
		const { goal } = list[at(list, 'Tanis Alderwood', pred)];
		assert.equal(goal.npc, 257648);
		assert.ok(Math.abs(goal.z - -43) < 3, `${goal.t} ${goal.quest}: z ${goal.z} is the city level, not the ruins above`);
	}
});


// Blitz's report (#2898): Forsaken paladins get their warhorse from a quest chain, not the riding trainer, and have a
// Class guide for it: Report to Danitha (97022, Garen Largo in the Undercity), then A Paladin's Steed (94971, Danitha
// Morr at Bandarion Keep), whose hand-in teaches Summon Warhorse. Only Undead Paladins see the guide.
// Forever's warhorse quests and their givers are in the release data only (the public data's quest and NPC sets
// predate them): without them the guide cannot resolve its givers.
const warhorseData = !skip && (() => {
	const has = (file, ids) => { const t = JSON.parse(fs.readFileSync(path.join(DATA, file), 'utf8')); return ids.every((id) => t[id]); };
	return has('quests.json', [97022, 94971]) && has('npcs.json', [260093, 246378]);
})();

test('Paladin Warhorse (Forsaken): only Undead Paladins see it, and it ends handing in A Paladin\'s Steed (#2898, Blitz)', { skip: skip || (!warhorseData && 'release data only: no Forsaken warhorse quests or givers in this data') }, () => {
	const id = 'forever/collectibles/mounts/horde/paladin-warhorse';
	const guide = compiled(`${id}.guide`);
	const list = goals(`${id}.guide`);
	const report = at(list, 'Report to Danitha from Garen Largo', is('accept', 97022));
	assert.equal(list[report].goal.npc, 260093, 'Garen Largo, the Undercity\'s paladin trainer');
	const handIn = at(list, 'Report to Danitha handed in', is('turnin', 97022));
	assert.deepEqual(list[handIn].step.when.map((p) => [p.k, p.neg || false]), [['onquest', false]], 'only while it is in the log: Danitha gives the mount quest without it');
	const take = at(list, 'A Paladin\'s Steed taken', is('accept', 94971));
	const done = at(list, 'A Paladin\'s Steed handed in', is('turnin', 94971));
	assert.ok(report < handIn && handIn < take && take < done);
	assert.equal(done, list.length - 1, 'the guide ends on the hand-in that teaches the mount');
	for (const i of [handIn, take, done]) assert.equal(list[i].goal.npc, 246378, 'Danitha Morr');
	const pack = writeTestPack([guide], refData());
	try {
		const players = [['Scourge', 'Horde', 'PALADIN', 'Paladin'], ['Scourge', 'Horde', 'WARRIOR', 'Warrior'], ['Human', 'Alliance', 'PALADIN', 'Paladin'], ['Dwarf', 'Alliance', 'PALADIN', 'Paladin'], ['Tauren', 'Horde', 'WARRIOR', 'Warrior']];
		const [seen] = runAddon({
			stubs: ['stub_world.lua'],
			before: 'stub.world.level = 40',
			addons: ['Polestar', { name: 'Polestar_Guides', files: pack.scripts }],
			login: true,
			script: `local G, w, out = Polestar.Guides, stub.world, {}
				for _, p in ipairs(${JSON.stringify(players).replace(/\[/g, '{').replace(/\]/g, '}')}) do
					w.race, w.raceName, w.faction, w.class, w.className = p[1], p[1], p[2], p[3], p[4]
					out[#out + 1] = G.GuideMatches(G.Get("${id}"), Polestar.Compat.GetPlayerInfo()) and true or false
				end
				emit(out)`,
		}).emitted;
		assert.deepEqual(seen, [true, false, false, false, false], 'Undead Paladin only');
	} finally {
		fs.rmSync(pack.dir, { recursive: true, force: true });
	}
});


// Read each actual entrance block so these quest-state regressions run even without
// optional reference data. A task after the block makes its applicability observable
// independently of the later chain; the original race, level and coordinates stay.
for (const [name, verb, quest, level, races] of [
	['aquatic-form', 'accept', 26, 16, ['NightElf', 'Skyborne']],
	['aquatic-form', 'turnin', 5061, 16, ['NightElf', 'Skyborne']],
	['cure-poison', 'accept', 6121, 14, ['NightElf']],
	['cure-poison', 'accept', 6121, 14, ['Skyborne']],
	['cure-poison', 'turnin', 6125, 14, ['NightElf', 'Skyborne']],
]) {
	test(`${name}: ${races.join('/')} entrance before ${verb} ${quest} follows quest progress (#2299)`, async (t) => {
		const file = path.join(OFFICIAL_DIR, `forever/class/druid/${name}.guide`);
		const text = fs.readFileSync(file, 'utf8');
		const diag = new Diagnostics();
		const ast = parseGuide(text, file, diag);
		assert.deepEqual(diag.errors, []);
		const isVisit = (s) => s.goals.some((g) => g.verb === verb && g.quest === quest)
			&& s.only.races.length === races.length && races.every((race) => s.only.races.includes(race));
		assert.equal(ast.steps.filter(isVisit).length, 1, 'the quest and races identify one visit');
		const visit = ast.steps.findIndex(isVisit);
		assert.ok(visit > 0, `the ${quest} visit has an approach`);
		const lines = text.split('\n');
		const source = [
			...lines.slice(0, ast.steps[0].line - 1),
			...lines.slice(ast.steps[visit - 1].line - 1, ast.steps[visit].line - 1),
			'step Continue after the visit', '  task "Continue"',
		].join('\n');
		const maps = new Data({ items: {
			// Header rewards, from forever-db/data/item.jsonl; no quest data are needed.
			15866: { id: 15866, name: 'Veildust Medicine Bag' },
			16608: { id: 16608, name: 'Aquarius Belt' },
			263411: { id: 263411, name: 'Idol of Shifting Tides' },
		}, zones: {
			1450: { id: 1450, name: 'Moonglade', type: 3 },
			1457: { id: 1457, name: 'Darnassus', type: 3 },
		} });
		const compiled = compileSources([{ file, text: source }], maps);
		assert.deepEqual(compiled.diag.list, []);
		const approach = compiled.guides[0].steps[0];
		const door = approach.goals.find((g) => g.t === 'goto');
		assert.ok(door, 'the upstairs trainer still has an entrance (#1338)');
		assert.deepEqual([door.map, door.x, door.y], [1457, 35.8, 11.6]);
		if (verb === 'accept') assert.ok(approach.goals.some((g) => g.t === 'level' && g.level === level));
		const pack = writeTestPack(compiled.guides, maps);
		try {
			const loads = pack.scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
			const states = ['untaken', 'held', 'turnedIn'].map((state) => ({ state, playerLevel: level }));
			if (verb === 'accept') states.push({ state: 'untaken', playerLevel: level - 1 });
			for (const race of races) {
				for (const { state, playerLevel } of states) {
					await t.test(`${race}, ${state}, level ${playerLevel}`, () => {
						const [out] = runAddon({
							stubs: ['stub_world.lua'],
							before: `local w = stub.world
								w.race, w.raceName, w.faction, w.class, w.className = "${race}", "${race}", "Alliance", "DRUID", "Druid"
								w.level = ${playerLevel}
								w.addMap(1450, {name="Moonglade", c=1, left=-1381.25, right=-3689.583, top=8491.666, bottom=6952.083})
								w.addMap(1457, {name="Darnassus", c=1, left=2938.363, right=1880.03, top=10238.316, bottom=9532.587})
								w.moveTo(1450, 40, 60)`,
							addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
							saved: { Polestar: 'PolestarDB = {schema=1, settings={behavior={autoSelectGuide=false}}}' },
							script: `do local ns = {}
								${loads}
								end
								local w = stub.world
								${state !== 'untaken' ? `w.accept(${quest}, {})` : ''}
								${state === 'turnedIn' ? `w.turnIn(${quest})` : ''}
								stub.login(); stub.advance(0.5)
								local E = Polestar.Engine
								E.SetGuide("forever/class/druid/${name}"); stub.advance(0.5)
								emit({step=E.GetStepIndex(), point=E.GetWaypoint(), firstDone=E.GetStepView(1).goals[1].status=="done"})`,
						}).emitted;
						const completed = state === 'turnedIn' || (verb === 'accept' && state === 'held');
						assert.equal(out.step, completed ? 2 : 1, 'quest progress skips only an unnecessary visit');
						if (!completed && playerLevel === level) assert.deepEqual([out.point.map, out.point.x, out.point.y], [1457, 35.8, 11.6]);
						if (playerLevel < level) assert.equal(out.firstDone, false, 'the level goal still holds the approach');
					});
				}
			}
		} finally {
			fs.rmSync(pack.dir, { recursive: true, force: true });
		}
	});
}


// Mouchoir (#2018, Tailoring 75-150 in Stormwind): the vendor goods step sent a player standing beside Alexandra
// Bolero (Tailoring Supplies, Mage Quarter, by the trainers) to Edna Mullby in the Trade District, 235 yards away.
// `buy … nearest` kept one seller per 250 yards, one for the whole city; on a capital city's map each district keeps
// its own, so the arrow can pick the one beside the player.
test('forever/professions/tailoring.guide: #2018, the 75-150 vendor goods can be bought from Alexandra Bolero in the Mage Quarter', { skip }, () => {
	const buys = goals('forever/professions/tailoring.guide').filter(({ goal }) => goal.t === 'buy' && [2321, 2324, 2604].includes(goal.item));
	assert.ok(buys.length >= 3, 'the Fine Thread, Bleach and Red Dye buys');
	for (const { goal } of buys) {
		const stormwind = (goal.candidates || []).filter((c) => c.map === 1453).map((c) => c.npc);
		assert.ok(stormwind.includes(1347), `item ${goal.item}: Alexandra Bolero (Mage Quarter) is one to pick: ${stormwind}`);
		assert.ok(stormwind.includes(1286), `item ${goal.item}: Edna Mullby (Trade District) stays one: ${stormwind}`);
	}
});


// Discord (a Rogue on The Horn of Xelthos): C's payment (78307) is handed in at the Dead Drop with nothing to
// accept. Players' recordings: five people handed it in there, none accepted it, 13 minutes to 2 hours after the horn
// (78261). The guide asked for an accept that never comes; the payment is a `direct` hand-in at the same chest.
test('forever/class/rogue/the-horn-of-xelthos.guide: C\'s payment is handed in at the Dead Drop with no accept', { skip }, () => {
	const list = goals('forever/class/rogue/the-horn-of-xelthos.guide');
	assert.deepEqual(list.filter(({ goal }) => goal.t === 'accept' && goal.quest === 78307).map(({ goal }) => goal.t), [], 'no accept for the payment');
	const pay = at(list, 'turnin 78307', is('turnin', 78307));
	assert.equal(list[pay].goal.direct, true, 'a direct hand-in');
	assert.equal(list[pay].goal.object, 410369, 'at the Dead Drop');
	assert.ok(at(list, 'turnin 78261', is('turnin', 78261)) < pay, 'after the horn');
});


// #3161 (ys), #3213 (Traesheur): Goblin Lockpicks (78270) never enters the log. Players' recordings: 10 people
// handed it in to Veenix with no accept, so the Work Order is picked first and handed in at one talk; every window
// of his that listed it came from a Rogue with The Horn of Xelthos (78261) in the log, and the step says so.
test('forever/class/rogue/the-horn-of-xelthos.guide: the Work Order first, then Goblin Lockpicks handed in to Veenix at one talk (#3161, #3213)', { skip }, () => {
	const list = goals('forever/class/rogue/the-horn-of-xelthos.guide');
	assert.deepEqual(list.filter(({ goal }) => goal.t === 'accept' && goal.quest === 78270), [], 'no accept for Goblin Lockpicks');
	const hand = at(list, 'turnin 78270', is('turnin', 78270));
	assert.equal(list[hand].goal.direct, true, 'a direct hand-in');
	assert.ok(list.findIndex(({ goal }) => goal.t === 'collect' && goal.item === 210187) < hand, 'the Work Order before the hand-in');
	assert.match(list[hand].step.note || '', /only while .*in your quest log/);
	assert.ok(at(list, 'accept 78261', is('accept', 78261)) < hand, 'the horn comes first');
});


// #3362 (kevqon, 0.4.1.1): a Rogue got into Shadowfang Keep without Veenix's Breaching Charge, handed the horn in and
// took C's ring, and the guide then sent them to Veenix, who offers Goblin Lockpicks only while The Horn of Xelthos
// (78261) is in the log (players' recordings: the 2 people offered it both had 78261 in the log): a step that could
// never finish. The Veenix step applies only while the horn is neither in hand nor handed in.
test('forever/class/rogue/the-horn-of-xelthos.guide: Veenix only while the horn is still to get (#3362)', { skip }, () => {
	const list = goals('forever/class/rogue/the-horn-of-xelthos.guide');
	const { step } = list[at(list, 'turnin 78270', is('turnin', 78270))];
	const holds = (k) => (step.when || []).some((p) => p.k === k && p.neg && [p.q].flat().includes(78261));
	assert.ok(holds('turnedin'), 'not once 78261 is handed in');
	assert.ok(holds('complete'), 'not once the horn is in hand');
});


// #978: Alfina Nightgaze (270459), beside the Skyborne Portal west of Dalaran, does not give Lessons
// Anew (6121): players' recordings show her window at level 14 listing Child of Nature and never
// Lessons Anew for Alliance Skyborne Druids, and the game's quest starter data lists only Mathrengyl
// Bearwalker (4217) in Darnassus. The guide sent Alliance Skyborne at 14 through level 30-40 country
// to her.
test(`#978: the druid Cure Poison guide sends Alliance Skyborne to Mathrengyl Bearwalker in Darnassus for Lessons Anew, not Alfina Nightgaze in Alterac`, { skip }, () => {
	const fix = loadCorrections().quests['6121'];
	assert.deepEqual(fix && fix.set.start && fix.set.start.npc, [4217], 'the correction leaves Mathrengyl Bearwalker as the only giver');
	const fits = (o, race) => !o || ((!o.races || o.races.includes(race)) && (!o.factions || o.factions.includes('Alliance')));
	for (const race of ['NightElf', 'Skyborne']) {
		const list = goals('forever/class/druid/cure-poison.guide').filter(({ step, goal }) => fits(step.only, race) && fits(goal.only, race));
		const accepts = list.filter(({ goal }) => is('accept', 6121)(goal));
		assert.equal(accepts.length, 1, `${race}: one Lessons Anew accept`);
		assert.equal(accepts[0].goal.npc, 4217, `${race}: from Mathrengyl Bearwalker`);
		assert.equal(accepts[0].goal.map, 1457, `${race}: in Darnassus`);
	}
});

for (const [guide, quest, items, also, keep] of [
	['forever/alliance/40-50/04-tanaris.guide', 1878, { 8483: 5 }, [], [['turnin', 1691]]],
	['forever/alliance/40-50/05-the-hinterlands.guide', 349, { 2799: 10 }, [], []],
	['forever/alliance/50-60/04-western-plaguelands.guide', 5402, { 12840: 20 }, [], [['turnin', 5220], ['accept', 5222]]],
	['forever/alliance/50-60/04-western-plaguelands.guide', 5403, { 12841: 10 }, [], [['turnin', 5220], ['accept', 5222]]],
	['forever/alliance/50-60/02-felwood.guide', 4041, { 11242: 1 }, ['collect 11243'], []],
	['forever/horde/40-50/06-azshara.guide', 2741, { 8564: 1 }, [], [['turnin', 2641], ['accept', 4504], ['turnin', 2661], ['accept', 2662], ['turnin', 2662]]],
	['forever/horde/50-60/03-winterspring.guide', 4041, { 11242: 1 }, ['collect 11243'], []],
	['forever/horde/50-60/05-eastern-plaguelands.guide', 5887, { 11515: 6 }, [], []], // Greta's chain and the shards moved from 07 to 05's Felwood stop (2026-11-20)
	['forever/horde/50-60/07-felwood.guide', 8469, { 21383: 5 }, [], []],
	['forever/class/warrior/whirlwind-weapon.guide', 1714, { 4479: 8, 4480: 8, 4481: 8 }, ['level', 'collect 6851'], []],
	['forever/collectibles/pets/bitter-baitling.guide', 8193, { 19807: 40 }, ['collect 274026'], []],
	['forever/horde/50-60/03-winterspring.guide', 3804, { 11040: 10 }, [], [['turnin', 3782], ['turnin', 3786]]],
]) {
	test(`${guide}: hand-in ${quest} straight from the bags shows only while they hold what it asks for (#2561 sweep)`, { skip }, () => {
		const { steps } = compiled(guide);
		const at = steps.filter((st) => st.goals.some((g) => g.t === 'turnin' && g.quest === quest));
		assert.equal(at.length, 1, `one hand-in of ${quest}`);
		const [st] = at;
		assert.ok(st.goals.find((g) => g.quest === quest && g.t === 'turnin').direct, `${quest} is handed in straight from the bags`);
		for (const [item, n] of Object.entries(items)) {
			assert.ok((st.when || []).some((p) => p.k === 'has' && !p.neg && p.item === Number(item) && (p.n || 1) === n), `"${st.title}" shows only with ${n} of item ${item} in the bags`);
		}
		// Nothing else holds the step but what the hand-in itself gives (its reward taken as a goal) or a level.
		const rest = st.goals.filter((g) => !(g.t === 'turnin' && g.quest === quest)).map((g) => (g.t === 'level' ? 'level' : `${g.t} ${g.item || g.quest}`));
		assert.deepEqual(rest, also, `"${st.title}" holds only the hand-in`);
		for (const [t, q] of keep) {
			const other = steps.find((s) => s.goals.some(is(t, q)));
			assert.ok(other && other !== st && !(other.when || []).some((p) => p.k === 'has'), `${t} ${q} still holds the route for everyone`);
		}
	});
}


// gabriel pasternak's report (#1760, Orc Shaman at Freewind Post): Razorfen Kraul's page and pick-up guide
// showed Elemental Aid (79360) as given by Rau Cliffrunner and handed in to Bath'rah the Windwatcher in Alterac
// Mountains, with no prerequisite: the Season of Discovery chain's NPCs, listed first in the merged data. Prate
// Cloudseer gives it once Call of Air (1531, 1532 or Skyborne's 96136) is handed in to her, and Rau takes it
// (players' recordings: taken from Prate by 2 people, handed in to Rau by 3, never offered by Rau). The same
// Season of Discovery NPC led Storm, Earth, and Fire's enders (79361, Prate) and Heed My Call's givers (79366,
// Prate). The Horde Shaman class guide already went that way; the records make the data agree with it.
test("gabriel pasternak's report (#1760): the Horde Elemental Aid chain's givers and enders, and Call of Air first", { skip }, () => {
	const q = loadCorrections().quests;
	const npcs = (rec, end) => rec && rec.set && rec.set[end] && rec.set[end].npc;
	assert.deepEqual(npcs(q['79360'], 'start'), [5905], 'Elemental Aid: Prate Cloudseer alone gives it');
	assert.deepEqual(npcs(q['79360'], 'end'), [4722], 'Elemental Aid: Rau Cliffrunner alone takes it');
	assert.deepEqual([...q['79360'].set.preAny].sort((a, b) => a - b), [1531, 1532, 96136], 'Elemental Aid: after any Call of Air');
	assert.deepEqual(npcs(q['79361'], 'end'), [5905], 'Storm, Earth, and Fire: handed in to Prate Cloudseer');
	assert.deepEqual(npcs(q['79366'], 'start'), [5905], 'Heed My Call: given by Prate Cloudseer');
	const list = goals('forever/class/shaman/call-of-air-horde.guide');
	const accept = at(list, 'accept 79360', is('accept', 79360));
	assert.equal(list[accept].goal.npc, 5905, 'the class guide takes Elemental Aid from Prate');
	assert.equal(list[at(list, 'turnin 79360', is('turnin', 79360))].goal.npc, 4722, 'and hands it in to Rau');
	for (const air of [1531, 1532, 96136]) assert.ok(at(list, `turnin ${air}`, is('turnin', air)) < accept, `Call of Air ${air} is handed in before Elemental Aid is taken`);
	assert.equal(list[at(list, 'turnin 79361', is('turnin', 79361))].goal.npc, 5905, 'Storm, Earth, and Fire to Prate');
	assert.equal(list[at(list, 'accept 79366', is('accept', 79366))].goal.npc, 5905, 'Heed My Call from Prate');
});


// Fitz's level rule (0.4.0), after #1667 (devanpy: Enchanted Gold Bloodrobe sent an Orc Warlock of 31 to the Burning
// Exiles, 38-39) and Kapu's report (an Alliance Warrior of 21 sent from Fire Hardened Mail to Roogug, a level 28 elite
// in Razorfen Kraul): a class guide never sends you to mobs, or hands you a quest to fight for, more than 1 level above
// you. Every step that works a quest waits on its OWN `level` hold (the guide's opening level is the floor), so skipping
// a waiting step never runs on into the next one; a timed quest's steps wait at its accept instead (the timer must not
// run while the guide waits). The per-spot +0 for dense camps, casters and elites is the danger gate's (tools/lib/danger.js).
// A group quest the guide splits into a `when group` step and a `when !group` solo way (the Rogues' Poisons towers, the
// lead's call for 0.4.0: Poisons from 20 with a friend) is taken at the floor; its group step is the party's, and its
// solo way waits on its own level like any other step.
test('class guides: every step waits on its own level for mobs and quests at most 1 above it (Fitz\'s rule, #1667, Kapu)', { skip }, () => {
	const top = (id) => refData().npcs[id] && (refData().npcs[id].levelMax || refData().npcs[id].level);
	const fights = (q) => ((refData().quests[q] || {}).objectives || []).some((o) => ['kill', 'item', 'object'].includes(o.type));
	for (const G of allGuides().filter((g) => g.startsWith('forever/class/'))) {
		const floor = compiled(G).minLevel || 1;
		const timedAt = {};
		const groupChoice = new Set(compiled(G).steps.flatMap((s) => (s.when || []).filter((w) => w.k === 'group' && w.neg).map((w) => w.q)));
		for (const step of compiled(G).steps) {
			if ((step.when || []).some((w) => w.k === 'group' && !w.neg && groupChoice.has(w.q))) continue;
			let own = Math.max(floor, ...step.goals.filter((g) => g.t === 'level').map((g) => g.level));
			for (const goal of step.goals) if (goal.quest && timedAt[goal.quest] && goal.t !== 'accept') own = Math.max(own, timedAt[goal.quest]);
			for (const goal of step.goals) {
				const q = goal.quest && refData().quests[goal.quest];
				if (goal.t === 'accept' && q && fights(goal.quest) && !groupChoice.has(goal.quest)) assert.ok(q.level <= own + 1, `${G}, ${step.title}: accept ${goal.quest} (level ${q.level}) waits only for ${own}`);
				if (q && !['accept', 'turnin'].includes(goal.t)) assert.ok(q.level <= own + 1, `${G}, ${step.title}: ${goal.t} for ${goal.quest} (level ${q.level}) waits only for ${own}`);
				const item = goal.t === 'collect' ? refData().items[goal.item] : null;
				// Droppers with a real chance (1% or more): a quest giver "drops" the item he hands out.
				const droppers = item && item.drops && !(item.vendors || []).length ? Object.entries(item.drops.npc || {}).filter(([, chance]) => typeof chance === 'number' && chance >= 1).map(([id]) => top(id)).filter(Boolean) : [];
				// A kill objective on a side's own NPC is a heal or a talk (the priest robes' wounded guards); raid bosses
				// (63, the game's boss sentinel) and anything at the level cap are past what a hold can wait for.
				const friend = goal.t === 'kill' && refData().npcs[goal.npc] && refData().npcs[goal.npc].faction;
				const mob = friend ? null : goal.t === 'kill' ? top(goal.npc) : droppers.length ? Math.min(...droppers) : null;
				if (mob && mob < 63 && own < 60) assert.ok(mob <= own + 1, `${G}, ${step.title}: ${goal.t} ${goal.item || goal.npc}, mobs up to ${mob}, the step waits only for ${own}`);
				if (goal.t === 'accept' && q && q.limit) timedAt[goal.quest] = own;
			}
		}
	}
});


// The lead's call (0.4.0): Rogues get Poisons from 20 with a friend. The chain opens at 20 with no hold up to the tower's
// quest; the tower (Gallywix, a level 23 elite, drones 25; Klaven Mortwake, a level 26 elite, Sentries 24) is a group
// choice, its solo way held at the tower's level.
for (const [G, q, solo] of [['forever/class/rogue/poisons-horde.guide', 2478, 25], ['forever/class/rogue/poisons-alliance.guide', 2359, 24]]) test(`${G}: Poisons from 20 with a group; the tower solo waits for ${solo}`, { skip }, () => {
	const steps = compiled(G).steps;
	const held = (s) => Math.max(0, ...s.goals.filter((g) => g.t === 'level').map((g) => g.level));
	const take = steps.findIndex((s) => s.goals.some((g) => g.t === 'accept' && g.quest === q));
	assert.ok(take >= 0 && steps.slice(0, take + 1).every((s) => held(s) <= 20), `accept ${q} waits for no more than 20`);
	const group = steps.filter((s) => (s.when || []).some((w) => w.k === 'group' && !w.neg && w.q === q));
	const alone = steps.filter((s) => (s.when || []).some((w) => w.k === 'group' && w.neg && w.q === q));
	assert.equal(group.length, 1, 'one group step for the tower');
	assert.equal(alone.length, 1, 'one solo way for the tower');
	assert.equal(held(group[0]), 0, 'the group step has no hold');
	assert.equal(held(alone[0]), solo, `the solo way waits for ${solo}`);
	assert.deepEqual(group[0].goals.filter((g) => g.quest === q).map((g) => `${g.t} ${g.item || g.npc}`), alone[0].goals.filter((g) => g.quest === q).map((g) => `${g.t} ${g.item || g.npc}`), 'both ways do the same objectives');
});


// Ensvey's report (#4710): Call of Water (Horde) held Islen Waterseer's letter and first errand at 22, two levels past
// where the chain opens. The class guides' rule above holds a step only to one level under its quest: the letters and
// Call of Water (1530) wait for nothing past 20, the Watering Hole (1535, 22) for 21, and only the level 23 quests (the
// Ruins of Stardust, 1534, and the brazier, 63) for 22.
test('forever/class/shaman/call-of-water-horde.guide: Ensvey\'s report (#4710): Islen\'s errand from 20, nothing waits past 22', { skip }, () => {
	const steps = compiled('forever/class/shaman/call-of-water-horde.guide').steps;
	const held = (s) => Math.max(0, ...s.goals.filter((g) => g.t === 'level').map((g) => g.level));
	const at = (t, q) => steps.find((s) => s.goals.some((g) => g.t === t && g.quest === q));
	assert.equal(held(at('accept', 1530)), 20, 'Islen gives Call of Water at 20');
	for (const q of [1528, 1529, 2985, 2986]) assert.equal(held(at('turnin', q)), 20, `the letter ${q} is handed in at 20`);
	assert.equal(held(at('use', 1535)), 21, 'the Watering Hole at 21');
	assert.equal(Math.max(...steps.map(held)), 22, 'nothing waits past 22');
});


// #2462 (TAKODACHI: an Alliance Warrior followed the Horde-only Brutal Armor guide to Camp Taurajo and died), the side
// guides' sweep: no guide sends a character to a quest giver, ender, trainer or vendor of the other faction. A guide
// with no `faction` line is for both sides, so its one-side NPCs need an `only` (Celestial Orb's Tabetha's Task went to
// Deino in Orgrimmar for every mage). Leveling guides have their own checks.
test('side guides: no step sends a character to an NPC of the other faction (#2462)', { skip }, () => {
	const { applicable } = require('../tools/lib/dsl/conditions');
	const SIDE = { Human: 'Alliance', Dwarf: 'Alliance', NightElf: 'Alliance', Gnome: 'Alliance', Orc: 'Horde', Scourge: 'Horde', Tauren: 'Horde', Troll: 'Horde' };
	const exp = path.join(__dirname, '..', 'experimental', 'guides');
	const side = allGuides().filter((g) => !/^forever\/(alliance|horde)\//.test(g)).map((g) => compiled(g));
	for (const f of fs.existsSync(exp) ? fs.readdirSync(exp).filter((f) => f.endsWith('.guide')) : []) side.push(compileSources([{ file: path.join(exp, f), text: fs.readFileSync(path.join(exp, f), 'utf8') }], refData()).guides[0]);
	const wrong = [];
	for (const g of side) {
		const head = { factions: g.faction ? [g.faction] : null, races: g.races || null, classes: g.classes || null };
		for (const step of g.steps) {
			for (const goal of step.goals) {
				const n = goal.npc && goal.t !== 'kill' && refData().npcs[goal.npc];
				if (!n || (n.faction !== 'A' && n.faction !== 'H')) continue;
				const own = n.faction === 'A' ? 'Alliance' : 'Horde';
				const set = applicable([head, step.only, goal.only]);
				const others = set.factions.includes(own === 'Alliance' ? 'Horde' : 'Alliance') ? set.races.filter((r) => (SIDE[r] ? SIDE[r] !== own : r === 'Skyborne')) : [];
				if (others.length) wrong.push(`${g.id}, ${step.title}: ${goal.t} at ${n.name} (${own}) for ${others.join('/')}`);
			}
		}
	}
	assert.deepEqual(wrong, []);
	const tabetha = goals('forever/class/mage/celestial-orb.guide').filter(({ goal }) => goal.t === 'accept' && goal.quest === 2861);
	assert.deepEqual(tabetha.map(({ goal }) => `${goal.only.factions} ${goal.npc}`), ['Alliance 5497', 'Horde 5885'], 'Tabetha\'s Task from each side\'s own trainer');
});


test('forever/class/warrior/fire-hardened-armor.guide: Kapu\'s report: Fire Hardened Mail is taken at 27, not at 20, and Roogug waits for 28', { skip }, () => {
	const G = 'forever/class/warrior/fire-hardened-armor.guide';
	const list = goals(G);
	const held = (s) => Math.max(0, ...compiled(G).steps[s - 1].goals.filter((g) => g.t === 'level').map((g) => g.level));
	const shield = list[at(list, 'turnin 1702', is('turnin', 1702))];
	const mail = list[at(list, 'accept 1701', is('accept', 1701))];
	assert.notEqual(mail.s, shield.s, 'the shield is handed out at 20-22, Fire Hardened Mail in a step of its own');
	assert.ok(held(mail.s) >= 27, `Fire Hardened Mail (level 28) waits for 27 (waits for ${held(mail.s)})`);
	const roogug = list.find(({ goal }) => goal.t === 'collect' && goal.item === 6841);
	assert.ok(held(roogug.s) >= 28, `Roogug's step waits on its own level for 28 (waits for ${held(roogug.s)})`);
	assert.ok(roogug.goal.group && roogug.goal.group.size === 5, 'Roogug is a group of five');
	for (const item of [6838, 6839, 6840]) {
		const { s } = list.find(({ goal }) => goal.t === 'collect' && goal.item === item);
		assert.ok(held(s) >= 28, `collect ${item} waits on its own level for 28`);
	}
});


// #2859 (Logan, Dwarf Shaman of 30): Call of Air (94789, level 30, no objectives) shared its step with Elemental Aid
// (96264, level 33, Charlga Razorflank's Tattered Note), so the Air Totem waited for the follow-up's 32. The hand-in now
// has its own step at 30, as the Horde guide's hand-ins to Prate Cloudseer do, and Elemental Aid still waits for 32.
test('forever/class/shaman/call-of-air-alliance.guide: #2859: the Air Totem at 30, Elemental Aid at 32', { skip }, () => {
	const G = 'forever/class/shaman/call-of-air-alliance.guide';
	const list = goals(G);
	const held = (s) => Math.max(0, ...compiled(G).steps[s - 1].goals.filter((g) => g.t === 'level').map((g) => g.level));
	const totem = list[at(list, 'turnin 94789', is('turnin', 94789))];
	const aid = list[at(list, 'accept 96264', is('accept', 96264))];
	assert.notEqual(aid.s, totem.s, 'Call of Air is handed in in a step of its own');
	assert.ok(totem.s < aid.s, 'the hand-in comes before Elemental Aid');
	assert.equal(held(totem.s), 30, `the Air Totem's step waits for 30 (waits for ${held(totem.s)})`);
	assert.ok(held(aid.s) >= 32, `Elemental Aid (level 33) waits for 32 (waits for ${held(aid.s)})`);
});


// --- Strays (#175, Phear): a mob or two on their own, hundreds of yards from the camp
// that holds the rest, drew the point and the arrow away from the camp the step is about.

test('Phear\'s report: a kill or collect leads to the camp that holds its mobs, not a stray one or two far from it', { skip }, () => {
	// [guide, the goal, the camp's x and y range (map percent), its strays are another dropper's]
	// The Grizzled Scalp's far place is the Den Mother (6788), a different dropper alone at 51.5,38.3:
	// the step pins the bears' camp, so she is not marked at all (#273), rather than kept as an alternative.
	const cases = [
		...DUN_MOROGHS.map((guide) => [guide, 'Frostmane Headhunter (Frostmane Hold)', (g) => g.t === 'kill' && g.npc === 1123 && g.quest === 287, [20, 27, 49, 56]]),
		['forever/alliance/03-darkshore-return.guide', 'Grizzled Scalp', (g) => g.t === 'collect' && g.item === 5414, [37, 46, 69, 83], true],
		['forever/alliance/50-60/02-felwood.guide', 'Jadefire Hellcaller (Jadefire Run)', (g) => g.t === 'kill' && g.npc === 7111, [38, 44, 13, 23]],
		['forever/horde/04-the-barrens.guide', 'Stonetalon Sap', (g) => g.t === 'collect' && g.item === 5582, [32, 41, 9, 21]],
		['forever/horde/50-60/01-un-goro-crater.guide', 'Bloodpetal Lasher (east side)', (g) => g.t === 'kill' && g.npc === 6509, [55, 77, 20, 50]],
		['forever/horde/50-60/01-un-goro-crater.guide', 'Bloodpetal Thresher (east side)', (g) => g.t === 'kill' && g.npc === 6511, [55, 77, 20, 50]],
		['forever/horde/40-50/02-feralas.guide', 'Marsh Flesheater (huts on the western shore)', (g) => g.t === 'kill' && g.npc === 751, [60, 75, 75, 100]], // the swamp's second stay on 02 since the fix round
	];
	const inCamp = ([x0, x1, y0, y1]) => (p) => p.x >= x0 && p.x <= x1 && p.y >= y0 && p.y <= y1;
	for (const [guide, what, pred, camp, otherDropper] of cases) {
		for (const { goal } of goals(guide).filter(({ goal }) => pred(goal))) {
			assert.ok(inCamp(camp)(goal), `${guide}: ${what}: the point ${goal.x},${goal.y} is at the camp`);
			const arrow = goal.spots.filter((s) => !s.alt);
			assert.ok(arrow.length && arrow.every(inCamp(camp)), `${guide}: ${what}: the arrow picks only the camp: ${JSON.stringify(goal.spots)}`);
			if (otherDropper) assert.ok(!goal.spots.some((s) => !inCamp(camp)(s)), `${guide}: ${what}: the other dropper's place is not marked`);
			else assert.ok(goal.spots.some((s) => s.alt && !inCamp(camp)(s)), `${guide}: ${what}: the strays stay alternatives`);
		}
		assert.ok(goals(guide).some(({ goal }) => pred(goal)), `${guide}: ${what} is in the guide`);
	}
	// Not strays: a sparse trail of single spawns (the Lingering Highborne through the ruins), spawns all
	// over a zone (Scourgestones, the OOX beacon) and a target with six spawns or fewer (Pristine Black
	// Diamond). The walk still starts at the spawn nearest the previous goal, a spot the arrow searches.
	const kept = [
		['forever/alliance/50-60/01-burning-steppes.guide', 7972],
		['forever/class/priest/blood-of-morphaz.guide', 7972],
		// (forever/alliance/50-60/03-winterspring.guide's Scourgestones went with Corin's Crossing, left out at 55 in the
		// level tidy 0.4.0: its Scourge are 57-60.)
		['forever/horde/50-60/05-eastern-plaguelands.guide', 12840],
		['forever/horde/40-50/02-feralas.guide', 8705],
		['forever/class/shaman/darkreaver.guide', 18335],
	];
	for (const [guide, item] of kept) {
		const list = goals(guide);
		const { goal } = list[at(list, `${guide}: collect ${item}`, (g) => g.t === 'collect' && g.item === item)];
		const first = goal.spots[0];
		assert.ok(!first.alt && first.n === 1 && Math.hypot(first.x - goal.x, first.y - goal.y) <= 0.1, `${guide}: collect ${item}: the walk starts at the point ${goal.x},${goal.y}: ${JSON.stringify(first)}`);
	}
	const ichor = goals('forever/alliance/50-60/01-burning-steppes.guide').find(({ goal }) => goal.item === 7972).goal;
	const trail = ichor.spots.filter((s) => s.x >= 34 && s.x <= 41 && s.y >= 45 && s.y <= 62);
	assert.equal(trail.length, 6, JSON.stringify(ichor.spots));
	assert.ok(trail.every((s) => !s.alt), 'every spot of the Highborne trail is searched');
});


// --- Hearts of the Lovers (Phyz, #412): QuestieDB lists only Isaac's Heart,
// so the Ratchet step read the quest log's first line, which is Avelina's
// Heart, and passed as soon as the Silverpine heart was in the bags.
// Forever's quest data lists Avelina's Heart first, then Isaac's Heart
// (corrections.json 65593). With that correction applied, as `data build`
// does, each heart's goal reads its own line.
test("forever/class/warlock/incubus-horde.guide: Phyz's report (#412): Avelina's and Isaac's hearts each read their own line of Hearts of the Lovers", { skip }, () => {
	const corrected = loadData(DATA);
	const fix = loadCorrections().quests['65593'];
	assert.ok(fix, 'the corrections correct 65593');
	Object.assign(corrected.quest(65593), fix.set);
	const file = path.join(OFFICIAL_DIR, 'forever/class/warlock/incubus-horde.guide');
	const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], corrected);
	const list = guides[0].steps.flatMap((step) => step.goals);
	const heart = (item) => list.find((g) => g.t === 'collect' && g.quest === 65593 && g.item === item);
	assert.deepEqual(corrected.quest(65593).objectives.map((o) => o.id), [190179, 190180], "Avelina's Heart is the first objective, Isaac's the second");
	assert.equal(heart(190179).oi, 1, "Avelina's Heart reads line 1");
	assert.equal(heart(190180).oi, 2, "Isaac's Heart reads line 2");
});


// Hand-in sweep (2026-11-16, after Kerlonian's escort): The Windshaper's Wrath (96204) is an escort whose step held
// only its accept, so the window went from the accept to the hand-in at the Sepulcher. The step waits for the escort.
test("forever/class/paladin/lumina-windsinger.guide: Free Lumina waits for the escort before the hand-in", { skip }, () => {
	const list = goals('forever/class/paladin/lumina-windsinger.guide');
	const accept = at(list, 'accept 96204', is('accept', 96204));
	const escort = at(list, 'complete 96204', is('complete', 96204));
	assert.equal(list[escort].s, list[accept].s, "in the accept's step");
	assert.equal(list[escort].goal.escort, true, 'marked as an escort');
	assert.ok(escort < at(list, 'turnin 96204', is('turnin', 96204)), 'before the hand-in');
	const { goal } = list[escort];
	assert.ok(goal.map === 1421 && Math.hypot(goal.x - 65.7, goal.y - 29.7) < 1, `leads where the escort ends (${goal.map} ${goal.x},${goal.y})`);
});


// Found by the playtest's hand-in check (2026-11-17): A Grim Fate (91860) is handed in at the Charred Remains on
// Fenris Isle (all 14 recorded hand-ins), but the data also named Deathguard Baldren, its giver, as an ender, so the
// pyre step's hand-in pointed back to the Sepulcher. It names the remains.
test("forever/class/paladin/lumina-windsinger.guide: A Grim Fate is handed in at the Charred Remains, not back at the Sepulcher", { skip }, () => {
	const list = goals('forever/class/paladin/lumina-windsinger.guide');
	const { goal, step } = list[at(list, 'turnin 91860', is('turnin', 91860))];
	assert.equal(step.title, 'The pyre on Fenris Isle');
	assert.equal(goal.object, 566037, 'the Charred Remains');
	assert.ok(goal.map === 1421 && Math.hypot(goal.x - 64.9, goal.y - 34.3) < 1, `on Fenris Isle (${goal.map} ${goal.x},${goal.y})`);
});


test("forever/professions: Schpune's report (#620): Skinning, Mining and Herbalism are learned at level 1, from the Junior trainers in the starting zones too", { skip: skip || needs('professions.json') }, () => {
	// Junior trainers in Northshire Valley and The Den, by profession guide.
	const juniors = { skinning: [247227, 267327], mining: [247226, 267328], herbalism: [247223, 267329] };
	for (const [file, npcs] of Object.entries(juniors)) {
		const guide = `forever/professions/${file}.guide`;
		const learn = compiled(guide).steps[0];
		assert.match(learn.title, /^Learn /, `${guide}: the first step learns the profession`);
		assert.ok(!learn.goals.some((g) => g.t === 'level'), `${guide}: no level goal before Apprentice`);
		const train = learn.goals.find((g) => g.t === 'train');
		assert.equal(train.rank, 1, `${guide}: Apprentice`);
		const ids = train.candidates.map((c) => c.npc);
		for (const npc of npcs) assert.ok(ids.includes(npc), `${guide}: Junior trainer ${npc} is a candidate`);
	}
});


test(`Hotline's report (#718): the Undead's Silverpine fishing step leads to Lordamere Lake, not the Great Sea coast`, { skip }, () => {
	// The Horde's 75-150 step offers Silverpine's waters (areas): one of them is the lake by the ferry, its outline
	// holding Fenwick Thatros at the Decrepit Ferry or passing within 80 yards of him.
	const list = goals('forever/professions/fishing.guide');
	const skill = list.find(({ goal }) => goal.t === 'skill' && goal.skill === 'Fishing' && (goal.candidates || []).some((c) => c.map === 1421));
	assert.ok(skill, 'a fishing step offers Silverpine water');
	const { point } = makeProjector(refData().mapFrames);
	const [x, y] = refData().npcs[6570].spawns[1421].pts[0];
	const ferry = point(1421, x, y, refData().npcs[6570].spawns[1421].f);
	const corners = (c) => (typeof c.poly === 'string' ? c.poly.split(';').map((p) => p.split(',').map(Number)) : (c.poly || []).map((p) => (Array.isArray(p) ? p : [p.x, p.y])));
	const inside = (pts) => {
		let odd = false;
		for (let i = 0, j = pts.length - 1; i < pts.length; j = i++) {
			const [xi, yi] = pts[i];
			const [xj, yj] = pts[j];
			if (yi > y !== yj > y && x < ((xj - xi) * (y - yi)) / (yj - yi) + xi) odd = !odd;
		}
		return odd;
	};
	const lake = skill.goal.candidates.filter((c) => c.map === 1421).find((c) => {
		const pts = corners(c);
		return inside(pts) || pts.some(([px, py]) => dist(point(1421, px, py, c.f || 'l'), ferry) < 80);
	});
	assert.ok(lake, 'a Silverpine water by Fenwick Thatros at the Decrepit Ferry on the lake');
	assert.notEqual(lake.area, 'The Great Sea');
});


// Erá's report (#948): Arantir offers no Horns of Nez'ra (2358) after Alther's
// Mill; the quest is not in the game on Forever. The Rogue's Certificate of
// Thievery ends when Lucius takes the token back.
test("Erá's report (#948): the Rogue's Certificate of Thievery ends at Lucius, with no Horns of Nez'ra", { skip }, () => {
	const list = goals('forever/class/rogue/certificate-of-thievery.guide');
	assert.equal(list.findIndex(({ goal }) => goal.quest === 2358), -1, 'no goal for Horns of Nez\'ra');
	assert.ok(is('turnin', 2282)(list[list.length - 1].goal), 'the guide ends with Alther\'s Mill handed in to Lucius');
});


test("Snowiee's report (#1003): the Great Cat Spirit's accepts and turn-ins point to where it stands in Moonglade, by the bridge", { skip }, () => {
	// Recorded hand-ins of 98394 and 98396 at Moonglade 54.30,75.01 and 54.69,75.01; the reporter stood
	// by it at 54.60,75.07. The merged data had 58.39,73.52, about 90 yards east.
	const spirit = { map: 1450, x: 54.5, y: 75 };
	const spawn = (loadCorrections().npcs[11957] || {}).addSpawns;
	assert.deepEqual(spawn && spawn[spirit.map].pts, [[spirit.x, spirit.y]], 'the correction places the spirit');
	// The generated guides keep the point through a build from data/places.json (giver and ender of each quest).
	const { places } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8'));
	for (const [quest, objective] of [[98394, 'ender'], [98396, 'giver'], [98396, 'ender'], [98731, 'giver'], [98405, 'ender'], [98342, 'giver'], [98342, 'ender'], [98739, 'giver']]) {
		const rec = places.find((p) => p.quest === quest && p.objective === objective);
		assert.deepEqual(rec && rec.at, { ...spirit, frame: 'era' }, `data/places.json places the ${objective} of ${quest}`);
	}
	for (const guide of ['forever/class/druid/cat-form.guide', 'forever/alliance/03-darkshore-return.guide', 'forever/horde/02-the-barrens.guide']) {
		const list = goals(guide).filter(({ goal }) => goal.npc === 11957 && ['accept', 'turnin'].includes(goal.t));
		assert.ok(list.length >= 4, `${guide}: the spirit's goals are in the guide`);
		for (const { goal } of list) {
			assert.deepEqual({ map: goal.map, x: goal.x, y: goal.y }, spirit, `${guide}: ${goal.t} ${goal.quest}`);
		}
	}
});


// Erá's report (#1130): the Venture Co. Work Order for Goblin Lockpicks is picked from the Venture Co. Loggers'
// pockets, but the collect goal's text, built from the item's NPC source, said "Kill Venture Co. Logger for
// Venture Co. Work Order". Every rogue collect whose item comes by Pick Pocket says so.
test("Erá's report (#1130): rogue items that come by Pick Pocket say Pick Pocket, not Kill", { skip }, () => {
	for (const [guide, item] of [
		['forever/class/rogue/the-horn-of-xelthos.guide', 210187],
		['forever/class/rogue/blade-of-cunning-alliance.guide', 7675],
		['forever/class/rogue/blade-of-cunning-alliance.guide', 7737],
		['forever/class/rogue/blade-of-cunning-horde.guide', 7208],
		['forever/class/rogue/poisons-alliance.guide', 7923],
		['forever/class/rogue/poisons-horde.guide', 8072],
		['forever/class/rogue/ravenholdt.guide', 17124],
		['forever/class/rogue/ravenholdt.guide', 275482],
	]) {
		const found = goals(guide).find(({ goal }) => goal.t === 'collect' && goal.item === item);
		assert.ok(found, `${guide}: collect ${item} is in the guide`);
		assert.match(found.goal.text || '', /^Pick Pocket /, `${guide}: collect ${item} says Pick Pocket`);
	}
});


// A Paladin's report on Discord (2026-11-07): the level 12 Redemption chain came up again and again though it was
// done. Duthorian Rall's The Tome of Divinity (1641; Tiza Battleforge's 1645) is a repeatable quest he takes back
// straight from the quest window: players' recordings have its hand-in and no accept, and the client never flags it
// completed, so an `accept` goal for it reopened after every reload. Such quests are `turnin <id> direct` (the
// Tomes of Valor, the Saptas too).
test('Repeatable quests handed straight back at their giver are direct turn-ins with no accept (the Tome of Divinity)', { skip }, () => {
	for (const [guide, quests] of [
		['forever/class/paladin/tome-of-divinity.guide', [1641, 1645]],
		['forever/alliance/02-westfall.guide', [1641]],
		['forever/class/paladin/verigans-fist.guide', [1793, 1794]],
		['forever/class/shaman/call-of-earth-alliance.guide', [94472]],
		['forever/class/shaman/call-of-earth-horde.guide', [1462, 1463]],
		['forever/class/shaman/call-of-fire-alliance.guide', [94473]],
		['forever/class/shaman/call-of-fire-horde.guide', [1464]],
		['forever/class/shaman/call-of-water-horde.guide', [972]],
	]) {
		const list = goals(guide);
		for (const q of quests) {
			assert.ok(!list.some(is('accept', q)), `${guide}: no accept ${q}`);
			const turnin = list.find(({ goal }) => is('turnin', q)(goal));
			assert.ok(turnin && turnin.goal.direct === true, `${guide}: turnin ${q} direct`);
		}
	}
});


// Fenn's report (#1699, Orc Warrior 30): Whirlwind Weapon said "Accept Essence of the Exile" at Bath'rah's Cauldron,
// but the cauldron opens straight on its hand-in window (his screenshot: the three charms it wants, then Continue)
// and the quest never enters the log, so the accept, and the charm goals tracked as its objectives, never ticked and
// held the guide. The game's data marks such quests as handed in on the spot, and players' recordings have never
// shown one accepted (66 of them handed in, none taken). The sweep over the hand-written guides: each is a
// `turnin <id> direct`, with no accept and no goal tracking it in the log (`quest <id>.<n>`); the generated
// leveling guides' cases are listed on the issue.
test("Fenn's report (#1699): quests handed in on the spot are direct turn-ins, never accepts or tracked objectives", { skip }, () => {
	for (const [guide, quests] of [
		['forever/class/warrior/whirlwind-weapon.guide', [1714]],
		['forever/class/rogue/ravenholdt.guide', [6701]],
		['forever/class/warlock/enchanted-gold-bloodrobe.guide', [4785]],
		['forever/collectibles/pets/bitter-baitling.guide', [8193]],
		['forever/reputation/argent-dawn.guide', [5227]],
		['forever/reputation/brood-of-nozdormu.guide', [8579]],
		['forever/reputation/darkspear-trolls.guide', [7833, 7834, 7835, 7836]],
		['forever/reputation/orgrimmar.guide', [7826, 7827, 7831, 7824]],
		['forever/reputation/thunder-bluff.guide', [7820, 7821, 7822, 7823]],
		['forever/reputation/undercity.guide', [7813, 7814, 7817, 7818]],
		['forever/reputation/nightclaw-druids.guide', [93459]],
		['forever/reputation/ravenholdt.guide', [6701, 8249]],
		['forever/reputation/steamwheedle-cartel.guide', [5525, 7429]],
	]) {
		const list = goals(guide);
		for (const q of quests) {
			const mine = list.filter(({ goal }) => goal.quest === q);
			assert.ok(mine.length > 0, `${guide}: ${q} is in the guide`);
			for (const { goal } of mine) assert.ok(goal.t === 'turnin' && goal.direct === true, `${guide}: ${goal.t} ${q} is a direct turn-in, nothing that waits on the log`);
		}
	}
	const list = goals('forever/class/warrior/whirlwind-weapon.guide');
	const essence = list.find(({ goal }) => is('turnin', 1714)(goal));
	assert.equal(essence.goal.object, 89931, "Essence of the Exile is handed in at Bath'rah's Cauldron");
	for (const charm of [4479, 4480, 4481]) {
		const at = list.findIndex(({ goal }) => goal.t === 'collect' && goal.item === charm && goal.count === 8);
		assert.ok(at >= 0 && at < list.indexOf(essence), `charm ${charm}: 8 collected before the cauldron`);
	}
});


// Erá's report (#1160): The Eye of Bhossca, C's second job, comes with C's letter in a capital city's mailbox at
// level 30 (after the horn job), not at the quest data's 25: its correction goes by 30. The quest itself is level 35
// (the Scarlet Monastery), so under Fitz's level rule (0.4.0) the guide holds its accept at the Dead Drop for 34.
test("Erá's report (#1160): The Eye of Bhossca opens at 30 and holds its level 35 quest for 34", { skip }, () => {
	const guide = 'forever/class/rogue/the-eye-of-bhossca.guide';
	assert.match(fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8'), /^levels 30-35$/m);
	const list = goals(guide);
	const accept = at(list, 'accept 78676', is('accept', 78676));
	const gate = list.find(({ step, goal }) => step === list[accept].step && goal.t === 'level');
	assert.equal(gate && gate.goal.level, 34, 'a level 34 gate before the Dead Drop');
	const corrections = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'corrections', 'quests.json'), 'utf8'));
	assert.equal(corrections[78676].set.minLevel, 30, 'the correction a data build applies');
});


// #1531 pattern (an item that only drops while you have a quest, listed where you might not have it), swept over
// every non-leveling guide against the Forever TDB's loot conditions: the Dragonmaw Shinbone (7131) drops only with
// Dragonmaw Shinbones (1846) in the log (TDB condition on every Dragonmaw orc; players' recordings: 281 Dragonmaw loot
// windows without the quest, no shinbone). The Warrior's Brutal Armor step that farms them shows only on the quest.
test('#1531 pattern: Brutal Armor\'s Dragonmaw Shinbone step shows only with Dragonmaw Shinbones in the log', { skip }, () => {
	const list = goals('forever/class/warrior/brutal-armor.guide');
	const take = at(list, 'accept 1846', is('accept', 1846));
	for (const i of list.map((e, k) => k).filter((k) => list[k].goal.t === 'collect' && [7131, 7134].includes(list[k].goal.item))) {
		assert.ok(take < i, 'Velora gives the quest before the shinbones are farmed');
		assert.ok([].concat(list[i].step.when || []).some((w) => w.k === 'onquest' && !w.neg), `"${list[i].step.title}" waits for the quest`);
	}
});


test('Bear Form approaches follow completed visits without dropping carried work (#2306)', async (t) => {
	const file = path.join(OFFICIAL_DIR, 'forever/class/druid/bear-form.guide');
	const text = fs.readFileSync(file, 'utf8');
	const diag = new Diagnostics();
	const ast = parseGuide(text, file, diag);
	assert.deepEqual(diag.errors, []);
	const lines = text.split('\n');
	const zones = new Data({ zones: {
		1450: { id: 1450, name: 'Moonglade' }, 1457: { id: 1457, name: 'Darnassus' },
		1416: { id: 1416, name: 'Alterac Mountains' }, 1412: { id: 1412, name: 'Mulgore' },
	} });
	const islandStates = [
		['chain untaken', [], [], false],
		['94006 held', [94006], [], false],
		['94006 handed in, final untaken', [], [94006], false],
		['94638 held', [94638], [94006], false],
		['94638 handed in', [], [94006, 94638], true],
	];
	const visits = [
		{ name: 'later Night Elf doorway', quest: 6001, race: 'NightElf', faction: 'Alliance', point: [1457, 35.8, 11.6], states: [
			['visit untaken', [], [], false],
			['5931 held', [5931], [], false],
			['5931 handed in, 6001 untaken', [], [5931], false],
			['6001 held', [6001], [5931], true],
			['6001 handed in', [], [5931, 6001], true],
		] },
		{ name: 'first Night Elf doorway', quest: 5921, race: 'NightElf', faction: 'Alliance', point: [1457, 35.8, 11.6], states: [
			['visit untaken', [], [], false],
			['5921 held without a letter', [5921], [], true],
			['5921 handed in without a letter', [], [5921], true],
			...[5923, 5924, 5925].flatMap((letter) => [
				[`${letter} letter held, 5921 untaken`, [letter], [], false],
				[`${letter} letter and 5921 held`, [letter, 5921], [], false],
				[`${letter} letter held after 5921 hand-in`, [letter], [5921], false],
			]),
		] },
		{ name: 'Alliance skyboat', race: 'Skyborne', faction: 'Alliance', point: [1416, 12.5, 51.8], states: islandStates },
		{ name: 'Horde skyboat', race: 'Skyborne', faction: 'Horde', point: [1412, 34.3, 25.8], states: islandStates },
	];
	for (const visit of visits) {
		const identifies = visit.quest
			? (s) => s.goals.some((g) => g.verb === 'accept' && g.quest === visit.quest)
			: (s) => s.title.startsWith('Skyboat') && s.only.factions.includes(visit.faction);
		assert.equal(ast.steps.filter(identifies).length, 1, `${visit.name} has one source block`);
		const approach = (s) => s.goals.length === 1 && s.goals[0].verb === 'goto';
		let end = ast.steps.findIndex(identifies) + (visit.quest ? 0 : 1);
		// Trainer hand-ins can sit between the entrance and its quest pickup.
		if (visit.quest) while (end > 0 && !approach(ast.steps[end - 1])) end--;
		let start = end - 1;
		// Include every contiguous approach to exercise their interaction on arrival.
		if (visit.quest) while (start > 0 && approach(ast.steps[start - 1])) start--;
		assert.ok(start >= 0 && end < ast.steps.length);
		// Compile the actual approaches, retaining the guide header and restrictions. A sentinel
		// task exposes whether the Engine leaves it, without optional quest/reference data.
		const source = [
			...lines.slice(0, ast.steps[0].line - 1),
			...lines.slice(ast.steps[start].line - 1, ast.steps[end].line - 1),
			'step Continue after the visit', '  task "Continue"',
		].join('\n');
		const compiled = compileSources([{ file, text: source }], zones);
		assert.deepEqual(compiled.diag.list, []);
		const pack = writeTestPack(compiled.guides, zones);
		const loads = pack.scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
		const continuation = compiled.guides[0].steps.length;
		const snapshot = 'emit({step=E.GetStepIndex(), point=E.GetWaypoint()})';
		const runState = (held, completed, after = '') => runAddon({
			stubs: ['stub_world.lua'],
			addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
			saved: { Polestar: 'PolestarDB = {schema=1, settings={behavior={autoSelectGuide=false}}}' },
			before: `local w = stub.world
				w.race, w.raceName, w.faction, w.class, w.className = "${visit.race}", "${visit.race}", "${visit.faction}", "DRUID", "Druid"
				w.level = 10
				w.addMap(1450, {name="Moonglade", c=1, left=-1381.25, right=-3689.583, top=8491.666, bottom=6952.083})
				w.addMap(1457, {name="Darnassus", c=1, left=2938.363, right=1880.03, top=10238.316, bottom=9532.587})
				w.moveTo(1450, 40, 50)`,
			script: `do local ns = {}
				${loads}
				end
				local w = stub.world
				${held.map((q) => `w.accept(${q}, {})`).join('\n')}
				w.complete({${completed.join(',')}})
				stub.login(); stub.advance(0.5)
				local E = Polestar.Engine
				E.SetGuide("forever/class/druid/bear-form"); stub.advance(0.5)
				${snapshot}
				${after}`,
		}).emitted;
		const atDoor = (out) => {
			assert.ok(out.step >= 1 && out.step < continuation, 'the approach stays active');
			assert.deepEqual([out.point.map, out.point.x, out.point.y], visit.point, 'retain the original doorway or port');
		};
		try {
			for (const [state, held, completed, continues] of visit.states) {
				await t.test(`${visit.name}: ${state}`, () => {
					const [out] = runState(held, completed);
					if (continues) assert.equal(out.step, continuation, 'a finished visit removes its approach');
					else atDoor(out);
				});
			}
			if (visit.quest === 5921) {
				for (const [name, held, action] of [
					['arrive with a letter', [5925], ''],
					['arrive without a letter', [], ''],
					['abandon the letter before arrival', [5925], 'w.abandon(5925)'],
					['take a letter before arrival', [], 'w.accept(5925, {})'],
					['abandon Moonglade while carrying a letter', [5925, 5921], 'w.abandon(5921)'],
				]) {
					await t.test(`first Night Elf doorway: ${name}`, () => {
						const [before, changed, arrived] = runState(held, [], `
							${action}
							stub.advance(0.5); ${snapshot}
							w.moveTo(1457, 35.8, 11.6); stub.advance(2); ${snapshot}`);
						atDoor(before);
						atDoor(changed);
						assert.equal(arrived.step, continuation, 'one arrival completes the approach, even when both reasons apply');
					});
				}
			}
		} finally {
			fs.rmSync(pack.dir, { recursive: true, force: true });
		}
	}
});


// --- Class guide audit (0.3.7) ----------------------------------------------------------------------

// Aquatic Form (Tauren, Horde Skyborne): the Barrens half (Sludge Fen, outside Orgrimmar) on the way to the zeppelin,
// then Silverpine, then Moonglade: one sea crossing instead of Silverpine first and back to the Barrens.
test('Class audit: Aquatic Form (Horde) takes the Sludge Fen half before the zeppelin to Silverpine', { skip }, () => {
	const list = goals('forever/class/druid/aquatic-form.guide').filter(({ step }) => step.only && step.only.races && step.only.races.includes('Tauren'));
	const agility = at(list, 'collect 15883', (g) => g.t === 'collect' && g.item === 15883);
	const zeppelin = at(list, 'Zeppelin to Undercity', (g) => g.t === 'goto' && /Zeppelin to Undercity/.test(g.label || g.text || ''));
	const endurance = at(list, 'collect 15882', (g) => g.t === 'collect' && g.item === 15882);
	assert.ok(agility < zeppelin && zeppelin < endurance, 'Barrens half, zeppelin, Silverpine half');
});


test('Bear Form hands in each carried alternative trainer letter (#2310)', async (t) => {
	const file = path.join(OFFICIAL_DIR, 'forever/class/druid/bear-form.guide');
	const text = fs.readFileSync(file, 'utf8');
	const diag = new Diagnostics();
	const ast = parseGuide(text, file, diag);
	assert.deepEqual(diag.errors, []);
	const letters = [5923, 5924, 5926, 5927];
	const sides = [
		{ quests: [5923, 5924], race: 'NightElf', npc: 4217, name: 'Mathrengyl Bearwalker', map: 1457, zone: 'Darnassus', x: 35.4, y: 8.4, next: 5921 },
		{ quests: [5926, 5927], race: 'Tauren', npc: 3033, name: 'Turak Runetotem', map: 1456, zone: 'Thunder Bluff', x: 76.5, y: 27.2, next: 5922 },
	];
	// Canonical distinct IDs/enders (forever-db quest_end.jsonl:2623-2628), with
	// published giver positions. This fixture tests ready client windows, not eligibility.
	const quests = {}, npcs = {}, zones = { 1450: { id: 1450, name: 'Moonglade' } };
	for (const side of sides) {
		for (const id of side.quests) quests[id] = { id, title: 'Heeding the Call', end: { npc: [side.npc] }, objectives: [] };
		npcs[side.npc] = { id: side.npc, name: side.name, spawns: { [side.map]: { f: 'e', pts: [[side.x, side.y]] } } };
		zones[side.map] = { id: side.map, name: side.zone };
	}
	const data = new Data({ quests, npcs, zones });
	const lines = text.split('\n');
	const handins = ast.steps.flatMap((s, i) => s.goals.some((g) => g.verb === 'turnin' && letters.includes(g.quest))
		? lines.slice(s.line - 1, ast.steps[i + 1]?.line - 1 || lines.length) : []);
	const compiled = compileSources([{ file, text: [
		...lines.slice(0, ast.steps[0].line - 1), ...handins,
		'step Continue after trainer letters', '  task "Continue"',
	].join('\n') }], data);
	assert.deepEqual(compiled.diag.list, []);
	const pack = writeTestPack(compiled.guides, data);
	const loads = pack.scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
	const sentinel = compiled.guides[0].steps.length;
	const run = (side, q, { state = 'held', race = side.race, mode = 'gossip', auto = true, action = '' } = {}) => runAddon({
		stubs: ['stub_world.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		saved: { Polestar: 'PolestarDB={schema=1,settings={behavior={autoSelectGuide=false,autoAccept=false,autoTurnin=true}}}' },
		before: `local w = stub.world
			w.race, w.raceName, w.faction, w.class, w.className = "${race}", "${race}", "${race === 'NightElf' ? 'Alliance' : 'Horde'}", "DRUID", "Druid"
			w.level = 10
			w.addMap(1457, {name="Darnassus", c=1, left=2938.363, right=1880.03, top=10238.316, bottom=9532.587})
			w.addMap(1456, {name="Thunder Bluff", c=1, left=516.667, right=-527.083, top=-850, bottom=-1545.833})
			w.moveTo(${side.map}, ${side.x}, ${side.y})`,
		script: `do local ns = {}
			${loads}
			end
			local w, E = stub.world, Polestar.Engine
			${state === 'held' ? `w.onQuest(${q}, {})` : state === 'done' ? `w.complete({${q}})` : ''}
			stub.login(); stub.advance(0.5)
			E.SetGuide("forever/class/druid/bear-form"); stub.advance(0.5)
			Polestar.Set("behavior.autoTurnin", ${auto})
			${action}
			stub.advance(0.5)
			emit({step=E.GetStepIndex(), wanted=E.WantsQuest("turnin",${q}), wants={${letters.map((id) => `[${id}]=E.WantsQuest("turnin",${id})`).join(',')}}})
			w.calls={}
			${mode === 'gossip' || mode === 'greeting'
				? `w.${mode}(${side.npc}, {active={{questID=${q}, isComplete=true}}, available={}})`
				: `w.quest${mode === 'progress' ? 'Progress' : 'Complete'}(${side.npc}, ${q})`}
			stub.advance(1)
			emit({step=E.GetStepIndex(), held=w.log[${q}]~=nil, done=w.completed[${q}]==true, calls=#w.calls})`,
	}).emitted;
	try {
		for (const side of sides) for (const q of side.quests) {
			for (const mode of ['gossip', 'greeting', 'progress', 'complete']) {
				await t.test(`${q}: ready letter through ${mode}`, () => {
					const [before, after] = run(side, q, { mode });
					assert.equal(before.wanted, true, 'the carried alternative is an exact wanted hand-in');
					for (const id of letters) assert.equal(before.wants[id], id === q, 'unheld alternatives are not wanted');
					assert.equal(after.done, true, 'the ready NPC window hands in the letter');
					assert.equal(after.held, false);
					assert.equal(after.step, sentinel, 'no other letter is required');
					const turnin = ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'turnin' && g.quest === q));
					const accept = ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'accept' && g.quest === side.next));
					assert.ok(turnin >= 0 && turnin < accept, 'hand in a carried letter before accepting Moonglade');
					if (side.race === 'NightElf') {
						const entrance = ast.steps.findIndex((s) => s.goals.some((g) => g.verb === 'goto' && g.x === 35.8 && g.y === 11.6));
						assert.ok(entrance >= 0 && entrance < turnin, 'reach the Cenarion entrance before the upstairs hand-in');
					}
				});
			}
			for (const [name, opts, held, done] of [
				['absent', { state: 'absent' }, false, false],
				['already handed in', { state: 'done' }, false, true],
				['wrong race', { race: side.race === 'NightElf' ? 'Tauren' : 'NightElf' }, true, false],
				['skipped quest', { action: `E.SkipQuest(${q}, true)` }, true, false],
				['abandoned before the window', { action: `w.abandon(${q})` }, false, false],
			]) {
				await t.test(`${q}: ${name}`, () => {
					const [before, after] = run(side, q, opts);
					assert.equal(before.wanted, false);
					assert.equal(before.step, sentinel, 'an inapplicable letter does not hold the guide');
					assert.equal(after.held, held);
					assert.equal(after.done, done);
					assert.equal(after.calls, 0, 'no unwanted hand-in action');
				});
			}
			await t.test(`${q}: auto-turn-in disabled`, () => {
				const [before, after] = run(side, q, { auto: false });
				assert.equal(before.wanted, true, 'manual hand-in stays in the guide');
				assert.equal(after.held, true);
				assert.equal(after.done, false);
				assert.equal(after.calls, 0, 'respect the automation setting');
			});
		}
	} finally {
		fs.rmSync(pack.dir, { recursive: true, force: true });
	}
});


// Tyr's Watch: a step gated `when onquest 99152,99153` whose hand-ins were all optional counted done at once, so
// nobody was led back to Hilda or Ephram. Each hand-in now has its own step, gated on its own quest, and holds it.
test("Class audit: Tyr's Watch leads back to Hilda and Ephram for their hand-ins", { skip }, () => {
	const list = goals('forever/class/paladin/tyrs-watch.guide');
	for (const quest of [99152, 99153]) {
		const { step, goal } = list[at(list, `turnin ${quest}`, is('turnin', quest))];
		assert.ok(!goal.optional, `${quest}: the hand-in holds its step`);
		assert.ok(step.when.some((p) => p.k === 'onquest' && !p.neg && [p.q].flat().length === 1 && [p.q].flat()[0] === quest), `${quest}: gated on its own quest`);
	}
});


// Spellfire Robes (1962): Josef Gregorian offers it after Gathering Materials (recordings: 2 people, EG Link live);
// Rhiannon Davis never did. The accept points at Josef.
test('Class audit: Spellfire Robes is taken from Josef Gregorian', { skip }, () => {
	const list = goals('forever/class/mage/spellfire-robes.guide');
	assert.equal(list[at(list, 'accept 1962', is('accept', 1962))].goal.npc, 4576);
	const corrections = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'corrections', 'quests.json'), 'utf8'));
	assert.deepEqual(corrections[1962].set.start.npc, [4576], 'the correction a data build applies');
});


// Almighty972 (#2151): "Ca n'indique pas le bon endroit pour ramasser les
// étoffe de lin" on the Human Paladin's Tome of Divinity. Only pfQuest lists
// Lisan Pierce (1414), a Stormwind NPC, as a Linen Cloth dropper (100%), so the
// arrow went to her; QuestieDB does not. General Marcus Jonathan (466) is the
// same case for Runecloth. Both are friendly to the Alliance players these
// guides are for (forever-db/corrections/items.json removeDrops). Without them
// the nearest dropper to a city step is still a mob of the wrong level or in
// another city, so the cloth goals in a city point at its Auction House, as
// the steps' tips say (Auctioneer Fitch 8719, Auctioneer Redmuse 8720).
test('#2151: Linen Cloth and Runecloth goals in Alliance guides lead to the Auction House, not to a Stormwind NPC', { skip }, () => {
	const auction = [8719, 8720];
	for (const [guide, quest, item, npc] of [
		['forever/class/paladin/tome-of-divinity.guide', 1644, 2589, 1414],
		['forever/class/paladin/tome-of-divinity.guide', 1648, 2589, 1414],
		['forever/class/mage/manaweave-robe.guide', 1921, 2589, 1414],
		['forever/collectibles/mounts/alliance/paladin-charger.guide', 7642, 14047, 466],
		['forever/alliance/50-60/04-western-plaguelands.guide', undefined, 14047, 466],
	]) {
		const found = goals(guide).filter(({ goal }) => goal.t === 'collect' && goal.quest === quest && goal.item === item);
		assert.ok(found.length > 0, `${guide}: the ${item} collect for ${quest} is in the guide`);
		for (const { goal } of found) {
			const ids = (goal.fromNpcs || []).map((n) => n.npc);
			assert.ok(!ids.includes(npc), `${guide} ${quest}: npc ${npc} is not named as a dropper (${ids.join(', ')})`);
			const near = auction.some((a) => {
				const spawn = refData().npcs[a].spawns[goal.map];
				return spawn && yards(goal, { map: goal.map, x: spawn.pts[0][0], y: spawn.pts[0][1] }) <= 15;
			});
			assert.ok(near, `${guide} ${quest}: the arrow at ${goal.map} ${goal.x},${goal.y} is at an Auction House`);
		}
	}
});


// #2311 (kaeldrin-gh, Human Warrior 22): "Complete The Rethban Gauntlet" had no place and nothing placed before it in
// its step, so the arrow showed nothing while the player ran to the Rethban Caverns (the hand-in after it waits for
// the quest). The same pattern, a `complete` with no place leading its step while its objective has one (lint: "the
// arrow has nowhere to point"), in three more guides: The Balance of Light and Shadow (Benediction), How Big a
// Threat? (Darnassus reputation) and Discipline (Undercity reputation). Each now has its objective's place: the
// Rethban Caverns' first fork, where 6 people's recordings tick the objective (14.07-14.35, 25.17-25.45, live), after
// a goto at the cave's mouth where they walk in; the others the quest data's objective points (984: 50+ people tick
// it at 39-40.5, 52.5-54.5; 99134: 100+ around Brill, 58.5-61.5, 51.5-53.5).
test('#2311: a complete that leads its step has a place for the arrow', { skip }, () => {
	for (const [guide, quest, map, x, y] of [
		['forever/class/warrior/fire-hardened-armor.guide', 1699, 1433, 14.2, 25.3],
		['forever/class/priest/benediction.guide', 7622, 1423, 17.42, 12.24],
		['forever/reputation/darnassus.guide', 984, 1439, 39.9, 53.9],
		['forever/reputation/undercity.guide', 99134, 1420, 60.7, 52.0],
	]) {
		const list = goals(guide);
		const i = at(list, `${guide}: complete ${quest}`, is('complete', quest));
		const { goal } = list[i];
		assert.ok(located(list[i]), `${guide}: complete ${quest} has a place`);
		assert.equal(goal.map, map, `${guide}: complete ${quest} on map ${map}`);
		assert.ok(Math.hypot(goal.x - x, goal.y - y) < 0.05, `${guide}: complete ${quest} at ${x},${y} (got ${goal.x},${goal.y})`);
	}
	const list = goals('forever/class/warrior/fire-hardened-armor.guide');
	const i = at(list, 'complete 1699', is('complete', 1699));
	const mouth = list[i - 1];
	assert.equal(mouth.step, list[i].step, 'the cave mouth is in the same step');
	assert.equal(mouth.goal.t, 'goto', 'a goto at the Rethban Caverns before the fork inside');
	assert.ok(Math.hypot(mouth.goal.x - 15.0, mouth.goal.y - 27.3) < 0.05 && mouth.goal.f !== 'e', `the mouth at 15.0,27.3, live frame (got ${mouth.goal.x},${mouth.goal.y} ${mouth.goal.f})`);
});


// Profession guides built on Forever's own recipe and trainer data. Conjure and Piggyslam (#190, #297): Minor Healing
// Potion is a First Aid recipe on Forever, so Alchemy 1-75 runs on Forever's alchemy recipes: Elixir of Minor Force to
// 10, then Elixir of Minor Defense. twisted (#1958): Thick Leather is
// taught from 175; the guide crafted it from 155, and it is gathered or bought instead. Quiz (#1808): Enchant Boots -
// Lesser Agility (160) is taught by the Expert trainers only, Kitta Firewind and Hgarth.
test('#190, #297, #1958, #1808: profession guides craft and learn what Forever\'s trainers teach', { skip }, () => {
	const alchemy = goals('forever/professions/alchemy.guide');
	assert.ok(!alchemy.some(({ goal }) => goal.spell === 2330), 'no Minor Healing Potion in Alchemy');
	const crafts = alchemy.filter(({ goal }) => goal.t === 'craft' && goal.untilSkill).map(({ goal }) => goal.spell);
	assert.deepEqual(crafts.slice(0, 2), [1245250, 7183], 'Alchemy 1-55: Elixir of Minor Force, then Elixir of Minor Defense');
	const leather = goals('forever/professions/leatherworking.guide');
	assert.ok(!leather.some(({ goal }) => goal.t === 'craft' && goal.item === 4304), 'Thick Leather is never crafted');
	const enchanting = goals('forever/professions/enchanting.guide');
	// The learn is a smart target or, since the Expert bracket's visits go to one trainer per side, one pinned
	// learn per side: either way only Kitta Firewind and Hgarth.
	const { s } = enchanting[at(enchanting, 'learn 13637', (g) => g.t === 'learn' && g.spell === 13637)];
	const npcs = enchanting.filter((e) => e.s === s && e.goal.t === 'learn' && e.goal.spell === 13637).flatMap(({ goal }) => (goal.candidates ? goal.candidates.map((c) => c.npc) : [goal.npc]));
	assert.deepEqual([...new Set(npcs)].sort((a, b) => a - b), [11072, 11074], 'Kitta Firewind and Hgarth only');
});


// Encrypt512bit (#3140) and Sylliad (#3272): Magnus Frostwake's house in Caer Darrow was empty. He is a ghost: the
// server gives him the Caer Darrow Ghosts invisibility aura, seen through only with the Spectral Essence on, the reward
// of a level 55 Scholomance chain. Since the 0.4.4 profession fixes the route takes no plans of his at all: Derotain
// Mudsipper's Imperial Plate plans (Gadgetzan, from Blacksmithing 240) and the Radiant plans from the Auction House
// take fewer Thorium Bars than his battleaxe, so no step sends a player to look for him.
test('#3140, #3272: Blacksmithing: no step sends a player to Magnus Frostwake for plans', { skip }, () => {
	const bs = goals('forever/professions/blacksmithing.guide');
	for (const item of [12819, 12823]) assert.ok(!bs.some(({ goal }) => goal.t === 'buy' && goal.item === item), `no buy ${item}`);
	for (const spell of [16969, 16971]) assert.ok(!bs.some(({ goal }) => (goal.t === 'learn' || goal.t === 'craft') && goal.spell === spell), `no learn or craft ${spell}`);
	assert.ok(!fs.readFileSync(path.join(OFFICIAL_DIR, 'forever/professions/blacksmithing.guide'), 'utf8').split('\n').some((l) => /^ {2}tip .*Magnus Frostwake/.test(l)), 'no step tip names him');
});


// #2691 (Requis, 0.4.0.1, Engineering): Schematic: Thorium Tube led to one of eight points the data gave Kor'gar
// around Powderfuse Port; 35 people opened his goods, all at 77.6-77.7,50.9-51.0. The correction gives him that one
// spot; the guide's vendor point follows it once the data is built with it.
test('#2691: Engineering: Kor\'gar is looked for where he sells, at Powderfuse Port 77.6,50.95', { skip }, () => {
	const fix = ((loadCorrections().npcs[260565] || {}).set || {}).spawns;
	assert.deepEqual(fix && fix[2548], { f: 'l', pts: [[77.6, 50.95]] }, 'the correction places him');
	const base = loadData(DATA);
	const ref = Object.assign(Object.create(Object.getPrototypeOf(base)), base, { npcs: { ...base.npcs, 260565: { ...base.npcs[260565], spawns: fix } } });
	const file = path.join(OFFICIAL_DIR, 'forever/professions/engineering.guide');
	const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], ref);
	const buy = guides[0].steps.flatMap((s) => s.goals).find((g) => g.t === 'buy' && g.item === 16047);
	const korgar = (buy && buy.candidates || []).find((c) => c.npc === 260565);
	assert.ok(korgar, 'Kor\'gar sells it');
	assert.deepEqual([korgar.map, korgar.x, korgar.y], [2548, 77.6, 50.95]);
});


// #2529 (0.3.7.2, Undead Warlock in Orgrimmar): Fishing 1-50 sent each race to its own starting area's water, so an
// Undead in Orgrimmar was sent across the sea to Brightwater Lake with the Durotar coast next door. Every starting-area
// shore loses no fish from skill 25 and below 75 every catch raises the skill, so the band is one step whose waters are
// all of each side's starting areas' shores: the window lists the nearest first. Zephras Isle's shore is for Skyborne
// only, and a Skyborne takes the other starting areas' shores only from the level Zephras' asks (a level 5 Skyborne
// waits for Zephras Isle rather than going off the island). Pairs with #976 (a Gnome in Darkshore sent back to Dun Morogh).
test('#2529: Fishing 1-50 leads to the nearest of the faction\'s starting-area shores, wherever the character is', { skip }, () => {
	const list = goals('forever/professions/fishing.guide');
	// The starting-area band runs to 75 (every catch below 75 raises the skill): one step, its waters each side's.
	const first = list.filter(({ goal }) => goal.t === 'skill' && goal.skill === 'Fishing' && goal.level === 75);
	assert.equal(first.length, 1, 'one step, the waters per side');
	const { step, goal } = first[0];
	const level = (c) => (c.lvl && (c.lvl.min || c.lvl[1])) || 1;
	const skyborne = (c) => (c.races || []).includes('Skyborne');
	const shores = { Alliance: [1426, 1429, 1438], Horde: [1411, 1412, 1420] };
	for (const side of ['Alliance', 'Horde']) {
		const mine = goal.candidates.filter((c) => c.faction === side[0] && !skyborne(c));
		assert.deepEqual([...new Set(mine.map((c) => c.map))].sort(), shores[side], `${side}: every starting-area shore, for every race of the side but Skyborne`);
		const isle = goal.candidates.filter((c) => skyborne(c) && c.map === 2521);
		assert.ok(isle.length, 'Zephras Isle for Skyborne');
		const floor = Math.min(...isle.map(level));
		for (const c of goal.candidates.filter((x) => skyborne(x) && x.map !== 2521 && x.faction.includes(side[0]))) assert.ok(level(c) >= floor, `${side}: a Skyborne takes ${c.area} from level ${floor} (Zephras Isle's) only`);
	}
	assert.ok(goal.candidates.filter((c) => c.map === 2521).every((c) => (c.races || []).join() === 'Skyborne'), 'Zephras Isle for Skyborne only');
	assert.ok(!step.goals.some((g) => g.t === 'goto'), 'the shores are the goal\'s places, no goto of its own');
});


// #3405 (Cip1337, 0.4.2): Heavy Silk Bandage (7929) and Mageweave Bandage (10840) are learned from manuals the Expert
// First Aid step has the player buy; their steps' learn lines have no place, and nothing said to read the manual.
// Since the routed guide (0.4.4), the manual is bought in a step of its own at its seller (with the book, on the same
// visit), and a later step uses it from the bags ("Use Manual: Heavy Silk Bandage").
test('forever/professions/first-aid.guide: the manual bandages are bought, then used from the bags (#3405)', { skip }, () => {
	const list = goals('forever/professions/first-aid.guide');
	for (const manual of [16112, 16113]) {
		const i = at(list, `use ${manual}`, (g) => g.t === 'use' && g.item === manual);
		assert.ok(list.slice(0, i).some(({ goal }) => goal.t === 'buy' && goal.item === manual), `a step before its use buys manual ${manual}`);
	}
});


// #3401 (Cip1337, 0.4.2): Heavy Wool Bandage is learned in the 115-125 step; a player who reached 125 on Wool Bandages
// had that section passed, so its learn never showed, and the 125-150 step only asked to craft. Every profession guide:
// a craft whose recipe an earlier section teaches has its learn again in its own section, in its own step or (a guide
// of one action per step, built from a route file) a step before it in that section.
test('forever/professions: a recipe taught in an earlier section is learned again where a later section crafts it (#3401)', { skip }, () => {
	const learnedHere = (list, i, spell) => {
		const { step } = list[i];
		if (step.goals.some((g) => g.t === 'learn' && g.spell === spell)) return true;
		for (let j = i - 1; j >= 0 && list[j].step.section === step.section; j--) if (list[j].goal.t === 'learn' && list[j].goal.spell === spell) return true;
		return false;
	};
	for (const guide of allGuides().filter((g) => g.startsWith('forever/professions/'))) {
		const list = goals(guide);
		const taught = new Map(); // spell -> section of its first learn
		for (const { step, goal } of list) if (goal.t === 'learn' && goal.spell && !taught.has(goal.spell)) taught.set(goal.spell, step.section);
		list.forEach(({ step, goal, s }, i) => {
			if (goal.t !== 'craft' || !taught.has(goal.spell) || taught.get(goal.spell) === step.section) return;
			assert.ok(learnedHere(list, i, goal.spell), `${guide} step ${s}: craft ${goal.spell} has its learn in its section`);
		});
	}
	const fa = goals('forever/professions/first-aid.guide');
	const i = fa.findIndex(({ goal }) => goal.t === 'craft' && goal.spell === 3278 && goal.untilSkill === 150);
	assert.ok(i >= 0 && learnedHere(fa, i, 3278), 'Heavy Wool Bandage to 150 learns it in its section');
});


// #3099 (rAmandaK, 0.4.1.1): a Horde Skyborne druid still on Zephras Isle walked off the isle's edge following the
// arrow to Muln Earthfury's airship. A step before Child of Nature, while the player is on the isle, leads to the
// Valanaar Skydocks, where the skycutter to Mulgore leaves.
test('forever/class/druid/bear-form.guide: a Horde Skyborne druid on Zephras Isle is led to the Valanaar Skydocks first (#3099)', { skip }, () => {
	const list = goals('forever/class/druid/bear-form.guide');
	const dock = list[at(list, 'goto Valanaar Skydocks', (g) => g.t === 'goto' && g.map === 2521 && Math.hypot(g.x - 58.0, g.y - 81.0) < 1)];
	assert.ok(dock.s < list[at(list, 'accept 94911', is('accept', 94911))].s, 'before Child of Nature');
	assert.ok((dock.step.when || []).some((p) => p.k === 'zone' && !p.neg), 'only while on the isle');
});


// #3346 (Bussincider): What Is Love?'s figurine is taken by throwing the lit torch onto the archaeologist's cart
// outside the house; the steps said only where the figurine lies. Since the tip-only actions sweep the throw is the
// Burning Torch's use, a row of its own in the figurine's step, and the tip names the cart.
test('What Is Love?: the figurine steps say to throw the lit torch onto the cart (#3346)', { skip }, () => {
	for (const file of ['forever/class/warlock/incubus-alliance.guide', 'forever/alliance/30-40/04-stranglethorn-vale.guide']) {
		const st = compiled(file).steps.find((s) => s.goals.some((g) => g.t === 'collect' && g.item === 190309));
		assert.ok(st.goals.some((g) => g.t === 'use' && g.item === 190308), `${file}: the Burning Torch's use is a row`);
		assert.match([st.note, st.tip].flat().filter(Boolean).join(' '), /archaeologist's cart/i, file);
	}
});


// #3985 (Aireil), #4080 (Clownfondre), 0.4.2.2: Archmage Xylem stands at the top of his tower on the cliff; Sanath
// Lim-yo, at its foot (28.1,50.1), teleports you up. Every Xylem hand-in or accept the player walks back to leads to
// Sanath first, in the Mage class guides as in the leveling guides (#3275).
test('Archmage Xylem: every walk back to him leads to Sanath Lim-yo first (#3985, #4080, #4632)', { skip }, () => {
	const xylem = new Set([8234, 8235, 8251, 8252, 8253, 9362, 9364, 3561]);
	for (const guide of ['forever/class/mage/polymorph-pig.guide', 'forever/class/mage/destroy-morphaz.guide', 'forever/alliance/50-60/01-burning-steppes.guide', 'forever/horde/50-60/02-felwood.guide', 'forever/class/rogue/the-azure-key.guide', 'forever/reputation/ravenholdt.guide']) {
		const { steps } = compiled(guide);
		steps.forEach((st, i) => {
			const xi = st.goals.findIndex((g) => (g.t === 'turnin' || g.t === 'accept') && xylem.has(g.quest) && g.npc === 8379);
			if (xi < 0) return;
			const sanath = (g) => (g.t === 'goto' && Math.hypot(g.x - 28.1, g.y - 50.1) < 0.3) || g.npc === 8395;
			assert.ok(st.goals.slice(0, xi).some(sanath) || (i > 0 && steps[i - 1].goals.some(sanath)), `${guide} "${st.title}": Sanath before Xylem`);
		});
	}
});


// #3823 (charlesketchup): Cooking 1-300, step 63 "Hot Lion Chops (130-175)": `learn 3398` waits for the recipe in
// the bags but had no place, so the arrow had nowhere to go once the shopping step three steps earlier was passed
// without the recipe. The routed guide (0.4.4) buys Recipe: Roast Raptor (12228) in a step that holds until the
// recipe is known (`when !knows`) and leads to its vendor, then uses it from the bags in the next step ("Use
// Recipe: Roast Raptor", the item button), which needs no place. The release data
// only: the public data has no professions.json (its trainer lists are not public), so the guide's learn and craft
// lines do not resolve and the pack has no Cooking guide to open.
test('#3823 Cooking 1-300: the recipe is bought at its vendor, then used from the bags', { skip: skip || needs('professions.json') }, () => {
	const file = path.join(OFFICIAL_DIR, 'forever/professions/cooking.guide');
	const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], refData());
	const { dir, scripts } = writeTestPack(guides, refData());
	try {
		const loads = scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `local w = stub.world
				w.race, w.raceName, w.faction, w.class, w.className, w.level = "Troll", "Troll", "Horde", "WARLOCK", "Warlock", 32`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
			saved: { Polestar: 'PolestarDB = { schema = 1, settings = { behavior = { autoSelectGuide = false } } }' },
			script: `do local ns = {}
				${loads}
				end
				stub.login(); stub.advance(0.5)
				local E = Polestar.Engine
				E.SetGuide("forever/professions/cooking")
				local function find(t, key, id)
					for i, step in ipairs(E.GetGuide().steps) do
						for j, g in ipairs(step.goals) do
							if g.t == t and g[key] == id then
								for _, v in ipairs(E.GetStepView(i).goals) do if v.index == j then return i, v end end
							end
						end
					end
				end
				local function at(v) return v and v.map and { v.map, v.x, v.y } or false end
				local ls, learn = find("use", "item", 12228)
				local bs, buy = find("buy", "item", 12228)
				local out = { step = ls, shopping = bs, learn = at(learn), buy = at(buy) }
				emit(out)`,
		});
		const out = emitted[0];
		assert.ok(out.step, 'the guide uses the recipe from the bags (the report\'s step 63, before the Get it steps)');
		assert.ok(out.shopping < out.step, 'the shopping step comes before it');
		assert.ok(out.buy, `the shopping step's vendor has a place: ${JSON.stringify(out)}`);
		assert.equal(out.learn, false, 'the use row asks nothing of the arrow: the shopping step before it led to the vendor');
	} finally {
		fs.rmSync(dir, { recursive: true, force: true });
	}
});


// #3907 (Grim): Elemental Mastery's Elemental Water led to the Summoned Guardian, the elite with a single spawn far to
// the south-west of Arathi Highlands, the item's top dropper by the reference data's chance. Players' recordings have
// no loot window of his; 13 of 62 Cresting Exile loot windows (9 people) held Elemental Water. The water now leads to
// the Cresting Exiles at the Circle of East Binding, where the other exiles' elements are farmed the same way.
test('#3907 Elemental Mastery: Elemental Water leads to the Cresting Exiles, not the elite Summoned Guardian', { skip }, () => {
	const list = goals('forever/class/shaman/spirit-totem.guide');
	const water = list[at(list, 'collect 7070', (g) => g.t === 'collect' && g.item === 7070)].goal;
	assert.equal(water.map, 1417, 'in Arathi Highlands');
	const near = (id) => Math.min(...refData().spawns('npc', id).filter((s) => s.map === 1417).flatMap((s) => s.pts).map(([x, y]) => Math.hypot(x - water.x, y - water.y)));
	assert.ok(near(2761) <= 3, `at the Cresting Exiles (${water.x},${water.y})`);
	assert.ok(near(2794) > 20, 'not at the Summoned Guardian');
});


// Type1Insulin (#4040): the Tailoring guide's 225-300 shopping sent a player to Helenia Olden in Theramore for Rune
// Thread, and its tip named Edna Mullby in Stormwind; neither sells it on Forever (players' merchant windows: 42 and
// 125 people, none listing it; Forever's world data has no such sale). forever-db/corrections/items.json takes such
// sellers off an item's vendor list, for Rune Thread and ten more items the profession guides buy. No profession
// guide's `buy` offers one of them to pick, and no shopping tip names one for the items its step buys. The `buy`
// candidates come from the data's vendor lists, so that half needs data built with the corrections: on an older build
// (its list still holds a removed seller) it waits for the next one; the tips, written by the generator, are checked
// on any data.
test('#4040: profession guides never send a shopping step to a vendor who does not sell the item on Forever', { skip }, () => {
	const off = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'forever-db', 'corrections', 'items.json'), 'utf8'));
	const removed = (item) => new Set((off[item] && off[item].removeVendors) || []);
	const items = JSON.parse(fs.readFileSync(path.join(DATA, 'items.json'), 'utf8'));
	const npcs = JSON.parse(fs.readFileSync(path.join(DATA, 'npcs.json'), 'utf8'));
	const sells = (npc, item) => ((items[item] || {}).vendors || []).includes(npc) && !removed(item).has(npc);
	let checked = 0;
	for (const guide of allGuides().filter((g) => g.startsWith('forever/professions/'))) {
		for (const { goal, s } of goals(guide)) {
			if (goal.t !== 'buy') continue;
			if (((items[goal.item] || {}).vendors || []).some((n) => removed(goal.item).has(n))) continue;
			const bad = (goal.candidates || []).filter((c) => removed(goal.item).has(c.npc)).map((c) => c.npc);
			assert.deepEqual(bad, [], `${guide} step ${s}: buy ${goal.item} offers sellers who do not sell it`);
		}
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
		for (const block of text.split(/\nstep /).slice(1)) {
			const bought = [...block.matchAll(/\n {2}buy (\d+)/g)].map((m) => m[1]);
			const tip = [...block.matchAll(/\n {2}tip (.*)/g)].map((m) => m[1]).join(' ');
			for (const item of bought) {
				for (const npc of removed(item)) {
					const name = (npcs[npc] || {}).name;
					if (!name || bought.some((other) => sells(npc, other))) continue;
					checked++;
					assert.ok(!tip.includes(name), `${guide} step "${block.split('\n')[0]}": the tip names ${name}, who does not sell item ${item}`);
				}
			}
		}
	}
	assert.ok(checked > 0, 'some shopping steps buy an item the corrections take sellers off');
});


// Dima (#3923) and divo2000 (#3708): the Tailoring guide sent players to Timothy Worthington or Daryl Stack for Black
// Mageweave Headband at 197; they teach nothing below 200 (players' recordings: every recipe learned from them at 200 or
// more). Every profession guide: a recipe only a later rank's trainers teach is learned once the skill reaches that rank's.
test('#3708, #3923: profession guides learn a recipe only the Artisan trainers teach from their skill on', { skip }, () => {
	const { SPECS } = require('../tools/lib/professions/specs');
	const profs = JSON.parse(fs.readFileSync(path.join(DATA, 'professions.json'), 'utf8'));
	let checked = 0;
	for (const [name, spec] of Object.entries(SPECS)) {
		const prof = Object.values(profs).find((p) => p && p.name === name);
		if (!prof || !spec.taughtBy) continue;
		const text = fs.readFileSync(path.join(OFFICIAL_DIR, `forever/professions/${name.toLowerCase()}.guide`), 'utf8');
		let skill = 1;
		for (const line of text.split('\n')) {
			const reach = line.match(/^ {2}(?:craft \d+ until|skill \S+) (\d+)/);
			if (reach) skill = Math.max(skill, Number(reach[1]));
			const learn = line.match(/^ {2}learn (\d+)/);
			const rank = learn && prof.ranks.find((r) => r.name === spec.taughtBy[learn[1]]);
			if (!rank) continue;
			checked++;
			assert.ok(skill >= rank.minSkill, `${name}: learn ${learn[1]} at ${skill}, below ${rank.name}'s ${rank.minSkill}`);
		}
	}
	assert.ok(checked > 0, 'the Artisan-only recipes the guides learn');
});


// #4773 (a player's report, 0.4.3.1): the Duskwood Chest in Klaven's Tower needs 80 Lockpicking in game (the guide's
// tips said about 70-75), and a Rogue under it cannot open the chest. Both tower ways (group and solo) now say 80.
test("forever/class/rogue/poisons-alliance.guide: both ways through Klaven's Tower say the Duskwood Chest needs 80 Lockpicking (#4773)", { skip }, () => {
	const steps = compiled('forever/class/rogue/poisons-alliance.guide').steps.filter((s) => s.goals.some((g) => g.t === 'collect' && g.item === 7908));
	assert.equal(steps.length, 2, 'the group way and the solo way');
	for (const step of steps) {
		const text = [step.note, step.tip].flat().filter(Boolean).join(' ');
		assert.match(text, /80 Lockpicking/, `${step.title} names the 80 Lockpicking`);
		assert.doesNotMatch(text, /70-75/, `${step.title} no longer says 70-75`);
	}
});

// #5888: The Eye of Bhossca (Rogue class quest) asked players to equip the Scarlet Initiate's Uniform (210955) without
// first looting it from the Supply Locker (412147) in the stables behind the Scarlet Monastery.
test("forever/class/rogue/the-eye-of-bhossca.guide: loots the Scarlet Initiate's Uniform before equipping it (#5888)", { skip }, () => {
	const list = goals('forever/class/rogue/the-eye-of-bhossca.guide');
	const loot = list.findIndex(({ goal }) => goal.t === 'collect' && goal.item === 210955);
	const equip = list.findIndex(({ goal }) => goal.t === 'equip' && goal.item === 210955);
	assert.ok(loot >= 0, 'has a collect goal for Scarlet Initiate\'s Uniform (210955)');
	assert.equal(list[loot].goal.map, 1420, 'collect goal resolves to Tirisfal Glades (1420)');
	assert.ok(equip > loot, 'equip comes after collecting the Scarlet Initiate\'s Uniform');
});

