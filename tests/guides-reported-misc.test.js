'use strict';
// Player-reported guide fixes for reputation, collectibles, miscellaneous and legacy guides.
// Shared helpers: tests/helpers/guides-reported.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { DATA } = require('../tools/lib/paths');
const { runAddon } = require('./helpers/lua');
const {
	skip,
	DUROTARS,
	MULGORE,
	TIRISFAL,
	STONETALON,
	ASHENVALE,
	ASHENVALE_HORDE,
	compiled,
	goals,
	allGuides,
	at,
	is,
	yards,
	engineRun,
	WESTFALL,
	REDRIDGE,
	HILLSBRAD_HORDE,
	SILVERPINE,
	HILLSBRAD_ALLIANCE,
	ASHENVALE_30,
	ARATHI,
	DARKSHORE,
	DARKSHORE_RETURN,
	LOCH_MODAN,
	WETLANDS,
	collects,
	routes,
	where,
	refData,
	forRace,
} = require('./helpers/guides-reported');

test('Forever follow-ups are taken only once the quests before them are handed in', { skip }, () => {
	for (const [guide, quest, after, optional] of [
		[MULGORE, 99081, [99079]],
		[MULGORE, 99101, [99081]],
		[MULGORE, 99080, [99101]],
		[MULGORE, 99082, [99080]],
		[MULGORE, 98435, [760]],
		[TIRISFAL, 96899, [96897, 96898]],
		[TIRISFAL, 99156, [356], true],
		[[LOCH_MODAN, REDRIDGE], 98386, [89]],
		[WESTFALL, 92745, [92742, 92744]],
		[[WESTFALL, LOCH_MODAN], 92747, [92745, 92744]],
		// Scout Support leads to Valuable Vantages, left out since the 0.4.0 level tidy (data/route-fixes.json skip).
		[HILLSBRAD_HORDE, 98094, [528], true],
		[SILVERPINE, 91920, [430]],
		[SILVERPINE, 91921, [91920], true],
		[HILLSBRAD_ALLIANCE, 98209, [98208], true],
		[HILLSBRAD_ALLIANCE, 88758, [88757], true],
		[HILLSBRAD_ALLIANCE, 98297, [98291], true],
		[ASHENVALE_30, 98418, [98417], true],
		[ARATHI, 92459, [92458], true],
		// The #51 sweep: Holy Diver after all nine beached remains, Ivar the
		// Foul after Return to Quinn (Again); 92911 and 98298 are left out.
		[[DARKSHORE, DARKSHORE_RETURN], 87760, [4722, 4723, 4725, 4727, 4728, 4730, 4731, 4732, 4733]],
		[SILVERPINE, 425, [91921]],
		[SILVERPINE, 98298, [99], true],
		[WESTFALL, 92911, [92910], true],
		// Lou-Saydus (#225): Forever puts From the Ashes before Nek'rosh's Gambit, so Captain
		// Stoutfist did not offer 465 when War Banners was handed in. From the Ashes itself is
		// offered together with War Banners (players' recordings), so it has no row here.
		[WETLANDS, 465, [98221]],
		// mtbhuskies, Soulevoker and mcclaskiem (#792): Executor Arren did not
		// offer The Adventurer at level 4 with Night Web's Hollow still open.
		[TIRISFAL, 96656, [382]],
		// Livnthedream (#800): Apothecary Holland offers Tomb Weed once Doom
		// Weed is handed in; the recordings show Sarvis giving the Paladin's
		// A Difficult Path only after The Mindless Ones.
		[TIRISFAL, 99142, [5482]],
		[TIRISFAL, 98601, [364]],
		// kieran1188 (#796): Master Vornal offers Forgotten Loa Idols once
		// Report to Sen'jin Village is handed in. Rohkin (#807): Rezlak offers
		// Stormy Potential once A Simmering Storm (the Dull Storm Orb's) is
		// handed in, so it is an optional extra.
		...DUROTARS.map((g) => [g, 97225, [805]]),
		...[...DUROTARS, 'forever/reputation/orgrimmar.guide', 'forever/reputation/darkspear-trolls.guide'].map((g) => [g, 97282, [97281], true]),
		// DexeeXI (#872): Shadow Priest Allister offers Watching the Roads only once Dalaran's Intentions
		// is handed in to him: Dalaran's Intentions is handed in in the Silverpine stay (12-15), Watching the
		// Roads taken on the ride to Hillsbrad at 22 (05-stonetalon-mountains, after it in every chain).
		// DexeeXI (#891): Yelmak offers Whuut's the Rush once Yelmak's Medley
		// is handed in to Kor'geld beside him.
		[SILVERPINE, 97275, [97242]],
		// The #872 sweep: James Halloran's Crocs of the Sky is his last favor
		// after Apprentice's Duties, and Lord Grayson Shadowbreaker's The
		// Shamed Lieutenant thanks you for the statuette A Friend of the Family
		// brings him.
		[WETLANDS, 98072, [471], true],
		[WETLANDS, 98072, [471]],
		[WETLANDS, 98219, [98191]],
		// Bennistrov (#1354): Bolvar offers his A Friend of the Family once Captain Stoutfist's is handed in to him.
		[WETLANDS, 98191, [98190]],
		// soockee (#1002) and jiskim (#984): Va'xug Firefure offers A Void Path
		// only once Never Coming Back is handed in to him.
		[STONETALON, 98252, [98251]],
		// The offer audit of players' recordings (2026-11-07): Karl Boran offers
		// Return the Statuette (98189) once the old one (286) is handed in
		// (#1113, #1118); Muln Earthfury offers The Broodmother once Defending the
		// Dead is handed in (#1083); Thrall offers a Skyborne Journey to the
		// Crossroads once Welcome to Azeroth is handed in.
		[WETLANDS, 98189, [286]],
		[ASHENVALE_HORDE, 96261, [96259]],
		['forever/reputation/thunder-bluff.guide', 96261, [96259]],
		[SILVERPINE, 98024, [95350]],
		[SILVERPINE, 93739, [95350], true],
		// #1134: James Halloran offers Crimson Crate Delivery only after Crocs of
		// the Sky; since #3782 no Alliance guide takes it (the breadcrumb test below).
		[ASHENVALE, 98240, [98072], true],
		[WETLANDS, 98240, [98072], true],
		[HILLSBRAD_ALLIANCE, 98240, [98072], true],
	]) {
		const list = [].concat(guide).flatMap((g) => goals(g));
		const take = list.findIndex(({ goal }) => is('accept', quest)(goal));
		if (take < 0 && optional) continue;
		assert.ok(take >= 0, `${guide}: accept ${quest} is in the guide`);
		for (const pre of after) {
			assert.ok(at(list, `${guide}: turnin ${pre}`, is('turnin', pre)) < take, `${guide}: ${quest} is taken after ${pre} is handed in`);
		}
	}
});


// Rohkin (#807): Stormy Potential follows A Simmering Storm, which only a
// chance drop (the Storm Witches' Dull Storm Orb) starts: never a must-do, and
// its hand-in at Rezlak only for those who took it.
test('Rohkin\'s report (#807): Stormy Potential is an optional extra after the Dull Storm Orb\'s quest', { skip }, () => {
	for (const guide of [...DUROTARS, 'forever/reputation/orgrimmar.guide', 'forever/reputation/darkspear-trolls.guide']) {
		const accepts = goals(guide).filter(({ goal }) => is('accept', 97282)(goal));
		assert.ok(accepts.length > 0, `${guide}: Stormy Potential is offered`);
		for (const { goal } of accepts) assert.equal(goal.optional, true, `${guide}: accept 97282 is optional`);
		assert.ok(goals(guide).some(({ goal }) => is('accept', 97281)(goal) && goal.optional), `${guide}: the orb's quest is optional too`);
	}
});


// TadusPro (#5208): a Troll Priest with Cutting Teeth (788) done and The New Horde (787) never taken was still sent
// to Eitrigg for 787 and to Gornek to hand it in, and could not pick it up. 787 is a lead-in to 788, as Your Place
// in the World (4641) is, so its accept is closed once 788 is in the log or done, and its hand-in goes with it.
// The data carries the correction from the next data build, so the guides are compiled here with it applied.
test('TadusPro\'s report (#5208): the city reputation guides drop The New Horde once Cutting Teeth is taken', { skip }, () => {
	const fix = loadCorrections().quests['787'];
	assert.equal(fix && fix.set.breadcrumbFor, 788, 'the correction makes 787 a lead-in to Cutting Teeth');
	const fixed = loadData(DATA);
	fixed.quests[787] = { ...fixed.quests[787], ...fix.set };
	for (const guide of ['forever/reputation/orgrimmar.guide', 'forever/reputation/darkspear-trolls.guide']) {
		const file = path.join(OFFICIAL_DIR, guide);
		const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], fixed);
		assert.equal(guides.length, 1, `${guide} compiles`);
		const list = guides[0].steps.flatMap((step, s) => step.goals.map((goal) => ({ step, goal, s: s + 1 })));
		for (const lead of [787, 4641]) {
			const { goal } = list[at(list, `accept ${lead}`, is('accept', lead))];
			assert.deepEqual(goal.closedBy, [788], `${guide}: accept ${lead} is closed by Cutting Teeth`);
			assert.ok(at(list, `turnin ${lead}`, is('turnin', lead)) < at(list, 'accept 788', is('accept', 788)), `${guide}: ${lead} is handed in before Cutting Teeth is taken`);
		}
		const { goal: teeth } = list[at(list, 'accept 788', is('accept', 788))];
		assert.ok(!(teeth.pre || []).includes(787) && !(teeth.preAll || []).includes(787), `${guide}: Cutting Teeth does not wait for The New Horde`);
	}
});

// The Archivist (5251) has two lines, both in Stratholme: kill Archivist Galford and burn the Scarlet Archive
// (players' recordings list "monster x1 slain; object x1 Archive Burned" at the accept). The guide worked only the
// kill, so its window went from Galford to the hand-in with the archive still to burn (lint `handin-unworked`).
test('forever/reputation/argent-dawn.guide: The Archivist burns the Scarlet Archive with Galford, before the hand-in', { skip }, () => {
	const list = goals('forever/reputation/argent-dawn.guide');
	const galford = at(list, 'kill 10811 (5251.1)', (g) => g.t === 'kill' && g.quest === 5251 && g.npc === 10811);
	const archive = at(list, 'interact 176245 (5251.2)', (g) => g.t === 'interact' && g.quest === 5251 && g.object === 176245);
	assert.equal(list[archive].s, list[galford].s, 'in the Stratholme step');
	assert.ok(archive < at(list, 'turnin 5251', is('turnin', 5251)), 'before the hand-in');
});

// #3974 (0.4.4 route round): the Blackmaw furbolgs of Ursolan (Azshara) give their quests only from Neutral with the
// Timbermaw (players' recordings to 2026-11-20: 10 people met them hostile below Neutral, the 2 who did the chain
// were just past it; 0 of 32 recorded characters were Neutral by level 53). The leveling routes pass Azshara before
// any Timbermaw quest, so the chain lives in the reputation guide, after its Neutral goal: every accept and hand-in
// of it, in the chain's order, with its first accepts held for Neutral.
test('forever/reputation/timbermaw-hold.guide: the Blackmaw chain comes after Neutral, accepts before hand-ins (#3974)', { skip }, () => {
	const G = 'forever/reputation/timbermaw-hold.guide';
	const list = goals(G);
	const neutral = at(list, 'rep 576 Neutral', (g) => g.t === 'rep' && g.faction === 576 && g.standing === 4);
	const chain = [86752, 86799, 86791, 86804, 86925, 86926, 86777, 86792, 86796, 86797, 86927, 86798, 86812, 86813, 87346];
	for (const q of chain) {
		const take = at(list, `accept ${q}`, is('accept', q));
		const hand = at(list, `turnin ${q}`, is('turnin', q));
		assert.ok(take > neutral, `${q}: taken after the Neutral goal`);
		assert.ok(take < hand, `${q}: accepted before its hand-in`);
	}
	const neutralGate = (step) => (step.when || []).some((p) => p.k === 'rep' && !p.neg && p.faction === 576 && p.standing >= 4);
	for (const q of [86752, 86799, 86791, 86796]) {
		const { step } = list[at(list, `accept ${q}`, is('accept', q))];
		assert.ok(neutralGate(step), `${q}: its step shows only from Neutral with the Timbermaw`);
	}
	for (const [q, pre] of [[86791, 86752], [86804, 86799], [86925, 86804], [86926, 86925], [86927, 86926], [86812, 86927], [86813, 86812], [86797, 86777], [86798, 86797], [87346, 86798]]) {
		assert.ok(at(list, `turnin ${pre}`, is('turnin', pre)) < at(list, `accept ${q}`, is('accept', q)), `${q} after ${pre} is handed in`);
	}
});

// #4883: Blackmaw Counter-Offensive (86814), the chain's last quest, sends you to Prince Halanox, a level 55 elite,
// and Gatekeeper Rageroar offers Blackmaw Reclamation only once it is handed in to him. Like the other elite quests
// it is a group choice: Gorn One Eye's accept, the kill and the hand-in at Rageroar show only to a player who chose
// to do it with a group, after Chieftain Bloodmaw (87346) is handed in.
test('forever/reputation/timbermaw-hold.guide: Blackmaw Counter-Offensive is a group choice, after Chieftain Bloodmaw (#4883)', { skip }, (t) => {
	const list = goals('forever/reputation/timbermaw-hold.guide');
	const grouped = ({ step }) => (step.when || []).some((p) => p.k === 'group' && !p.neg && p.q === 86814);
	const take = at(list, 'accept 86814', is('accept', 86814));
	const kill = at(list, 'kill 235892', (g) => g.t === 'kill' && g.npc === 235892 && g.quest === 86814);
	const hand = at(list, 'turnin 86814', is('turnin', 86814));
	assert.ok(at(list, 'turnin 87346', is('turnin', 87346)) < take, 'taken after Chieftain Bloodmaw is handed in');
	assert.ok(take < kill && kill < hand, 'accept, Prince Halanox, then the hand-in');
	for (const [name, i] of [['accept', take], ['kill', kill], ['turnin', hand]]) assert.ok(grouped(list[i]), `${name}: only with a group`);
	// The Blackmaw quests are in the release data only (CI's public data predates them).
	if (!refData().quests[86814]) return t.skip('release data only: no Blackmaw Counter-Offensive in this data');
	assert.deepEqual(refData().quests[86814].end.npc, [236573], 'handed in to Gatekeeper Rageroar');
});

// #5435: Kernda takes the Ritual Totems only from Neutral with the Timbermaw, and the levelling guides send players
// at 53-55 to this guide for it. Its Winterfall Village step held them at level 58 (Winterfall Activity, 8464) before
// the Unfriendly-to-Neutral grind (level 53). No hold above 55 comes before the Neutral goal; Winterfall Village waits
// for 58 after the Blackmaw part.
test('forever/reputation/timbermaw-hold.guide: no level 58 hold before Neutral (#5435)', { skip }, () => {
	const list = goals('forever/reputation/timbermaw-hold.guide');
	const neutral = at(list, 'rep 576 Neutral', (g) => g.t === 'rep' && g.faction === 576 && g.standing === 4);
	const holds = list.slice(0, neutral).filter(({ goal }) => goal.t === 'level' && goal.level > 55);
	assert.deepEqual(holds.map(({ goal }) => goal.level), [], 'no level hold above 55 before Neutral');
	assert.ok(at(list, 'kill 7439 quest 8464', (g) => g.t === 'kill' && g.quest === 8464) > neutral, 'Winterfall Village after Neutral');
});

// SumnDaiy (#5959, Night Elf Druid 60): Winterfall Spirit Beads (21383) are a quest item for Beads for Salfa
// (8469, requires Winterfall Activity 8464 handed in) and do not drop while 8464 is still in the log. When #5435
// moved Unfriendly to Neutral before Winterfall Village, it left `collect 21383` on the level 53 Neutral step
// before `turnin 8464`. Every `collect 21383` in the guides comes only after Winterfall Activity is handed in.
test('Winterfall Spirit Beads (21383) are collected only after Winterfall Activity (8464) is handed in (#5959)', { skip }, () => {
	const checked = [];
	for (const guide of allGuides()) {
		const list = goals(guide);
		const firstBeads = list.findIndex(({ goal }) => goal.t === 'collect' && goal.item === 21383);
		if (firstBeads < 0) continue;
		checked.push(guide);
		const handIn = at(list, `${guide}: turnin 8464`, is('turnin', 8464));
		assert.ok(handIn < firstBeads, `${guide}: Winterfall Activity (8464) is handed in before collecting 21383`);
	}
	assert.ok(checked.includes('forever/reputation/timbermaw-hold.guide'), 'checks Timbermaw Hold');
});


// Gindry (#2778): a Dwarf Paladin in Stormwind was sent to Ironforge for the Tome of Nobility breadcrumb and back to
// Duthorian Rall. Rall offers The Tome of Nobility (1661) without it (players' recordings: a Dwarf at 40 offered it with
// neither breadcrumb taken), so the breadcrumb is taken only by a Dwarf who is in Ironforge; the hand-in stays Rall's.
test('Paladin Warhorse: the Ironforge breadcrumb only while in Ironforge, the Tome of Nobility from Duthorian Rall (#2778)', { skip }, () => {
	const guide = 'forever/collectibles/mounts/alliance/paladin-warhorse.guide';
	const list = goals(guide);
	const crumb = list[at(list, 'accept 4485', is('accept', 4485))].step;
	assert.ok((crumb.when || []).some((w) => w.k === 'zone' && w.name === 'Ironforge'), 'only in Ironforge');
	assert.equal(list[at(list, 'accept 1661', is('accept', 1661))].goal.npc, 6171, 'The Tome of Nobility from Duthorian Rall');
	assert.equal(list[at(list, 'turnin 1661', is('turnin', 1661))].goal.npc, 6171, 'handed in to Duthorian Rall');
});


// --- DexeeXI's report (#1322, client 70862): Elixir of Agony (515) takes item 3388, which the game calls Lesser Troll's
// Blood Elixir (players' recordings: the objective reads so and ticks with it); the quest's own text still says Strong. The
// Undercity step told players to buy a Strong Troll's Blood Potion, the item's old name. Since the level tidy (2026-11-15)
// the route leaves 515 out (it could start only after Hillsbrad), so no Horde guide asks for the elixir at all. The
// Craftsman's Writs of the Supply Factions Reputation guide named old item names the same way (one, Elixir of Greater
// Defense, is now another item).
test("DexeeXI's report (#1322): the guides name the elixirs the quests take by their names in the game", { skip }, () => {
	assert.equal(refData().items[3388].name, "Lesser Troll's Blood Elixir");
	assert.ok(refData().quests[515].objectives.some((o) => o.type === 'item' && o.id === 3388), 'Elixir of Agony takes item 3388');
	for (const file of ['forever/horde/06-hillsbrad-foothills.guide', 'forever/horde/30-40/01-hillsbrad-foothills.guide']) {
		const said = goals(file).map(({ step }) => [step.tip, step.note, ...step.goals.map((g) => g.text)].flat().filter(Boolean).join(' ')).join(' ');
		assert.doesNotMatch(said, /Strong Troll's Blood Potion/, `${file}: never the old name`);
	}
	// Each writ's hand-in says which item it takes: one of the quest's item objectives, by the game's name (a note may
	// write it as an {item:ID} token, which the game shows as that item's name).
	const writs = goals('forever/reputation/merchants-favor.guide').filter(({ goal }) => goal.t === 'turnin' && /^Craftsman's Writ/.test(refData().quests[goal.quest]?.title || ''));
	assert.ok(writs.length > 0, 'the writ hand-ins');
	for (const { goal } of writs) {
		const item = (goal.note || '').replace(/, \d+ reputation$/, '').replace(/^\{item:(\d+)\}$/, (_, id) => refData().items[id]?.name ?? `item ${id} unknown`);
		const takes = refData().quests[goal.quest].objectives.filter((o) => o.type === 'item').map((o) => refData().items[o.id]?.name);
		assert.ok(takes.includes(item), `writ ${goal.quest}: "${item}" is one of ${takes.join(', ')}`);
	}
});


// --- Level sweep over the guides the level model doesn't play (2026-11-08): the centaur reputation guide
// opens at level 30, and its clans reach Honored on quests from level 30 and tradeable totems, but Valley of Bones and
// every quest after it (Gelkis 93034..., Magram 92841...) need level 35 (Forever's quest data and the page agree). The
// steps took them at Honored alone, so a level 30-34 player stood at a giver who offered nothing.
test('forever/reputation/centaur-clans.guide: no accept comes before the guide waits for its quest\'s level', { skip }, () => {
	const G = 'forever/reputation/centaur-clans.guide';
	let reached = compiled(G).minLevel || 1;
	for (const { goal } of goals(G)) {
		if (goal.t === 'level') reached = Math.max(reached, goal.level);
		if (goal.t === 'accept') assert.ok((goal.minLevel || 1) <= reached, `accept ${goal.quest} (from level ${goal.minLevel}) comes after the guide waits for that level (${reached})`);
	}
});


// Fitz's level rule (0.4.0) on the reputation, collectible, exploration, miscellaneous and legacy guides, as on the class
// guides above: every step that fights waits on its own `level` hold (the guide's opening level is the floor) for mobs at
// most 1 above it, 2 for a group step's elites. A city reputation guide of 12-60 sent a level 12 straight to the
// Plaguelands' cauldron lords (53-58); Gelkis and Magram's valley (38-43) waited only for 35. Left as they are, on
// purpose: raid and level 61+ bosses (past what a hold can wait for), the Legacy checklist's dungeon bands (held at each
// band's first level), one dropper among many (any thunder lizard drops the horn, any Shardtooth the meat), the Barrens'
// Echeyakee (the data's 60 is a summon's range), Chol'aruk (an optional group kill in a solo hub) and the Timbermaw
// feather and bead farms (any Deadwood or Winterfall furbolg). Warned instead of held: the Gelkis valley's Undead
// Ravagers, 37 to 45 in Shen'dralas (players' recordings), whose step waits for 39 and says how high they go.
test('side guides: every fighting step waits on its own level for mobs at most 1 above it (Fitz\'s rule, #2462)', { skip }, () => {
	const top = (id) => refData().npcs[id] && (refData().npcs[id].levelMax || refData().npcs[id].level);
	const LEFT = new Set(['legacy/legacy-challenges', 'reputation/orgrimmar 3475', 'reputation/orgrimmar 5832', 'reputation/orgrimmar 267307', 'reputation/wintersaber-trainers 7446', 'reputation/timbermaw-hold 7442']);
	// Felpaw Village asks for 53 (#5434): Deadwood of the North needs its Avengers, and its tip warns of them and Bloodmaw.
	const WARNED = new Set(['reputation/centaur-clans 11561', 'reputation/timbermaw-hold 7157', 'reputation/timbermaw-hold 9462']);
	const wrong = [];
	for (const G of allGuides().filter((g) => /^forever\/(reputation|collectibles|exploration|miscellaneous|legacy)\//.test(g))) {
		const id = G.replace(/^forever\//, '').replace(/\.guide$/, '');
		if (LEFT.has(id)) continue;
		const floor = compiled(G).minLevel || 1;
		for (const step of compiled(G).steps) {
			const own = Math.max(floor, ...step.goals.filter((g) => g.t === 'level').map((g) => g.level));
			for (const goal of step.goals) {
				const item = goal.t === 'collect' && !goal.gather && goal.fromKind !== 'object' ? refData().items[goal.item] : null;
				const droppers = item && item.drops && !(item.vendors || []).length && !Object.keys(item.drops.object || {}).length ? Object.entries(item.drops.npc || {}).filter(([, chance]) => typeof chance === 'number' && chance >= 1).map(([npc]) => Number(npc)).filter(top) : [];
				const mob = goal.t === 'kill' ? goal.npc : droppers.length ? droppers.reduce((a, b) => (top(b) < top(a) ? b : a)) : null;
				const n = mob && refData().npcs[mob];
				if (!n || n.faction || LEFT.has(`${id} ${mob}`) || top(mob) >= 61 || own >= 60) continue;
				const allow = goal.group ? 2 : 1;
				if (top(mob) <= own + allow) continue;
				if (WARNED.has(`${id} ${mob}`)) assert.ok(JSON.stringify([step.note, step.tip, step.tips]).includes(`up to level ${top(mob)}`), `${G}, ${step.title}: a tip warns of ${n.name} up to level ${top(mob)}`);
				else wrong.push(`${G}, ${step.title}: ${goal.t} ${goal.item || goal.npc}, ${n.name} up to ${top(mob)}, the step waits for ${own}`);
			}
		}
	}
	assert.deepEqual(wrong, []);
});


test('the cloth the guides tell you to buy leads to the Auction House: the capitals\' cloth donations and Grimand\'s Runecloth', { skip }, () => {
	// The auctioneers: Stormwind's Trade District (live frame) and Ironforge's (Era frame).
	const ah = { 1453: { x: 61.2, y: 71.3 }, 1455: { x: 24.2, y: 74.7 } };
	const cases = [
		['forever/alliance/50-60/04-western-plaguelands.guide', [7793, 7794, 7795, 7807, 7808, 7809, 7811, 7802, 7803, 7804, 7805]], // the city stops moved to 04 (0.4.3 fix round)
		['forever/collectibles/mounts/alliance/paladin-charger.guide', [7642]],
	];
	for (const [guide, quests] of cases) {
		for (const quest of quests) {
			// (The donations are handed in on the spot, #1699: their cloth is collected on the step that hands them in.)
			const at_step = goals(guide).filter(({ goal }) => is('turnin', quest)(goal)).map(({ step }) => step);
			const list = goals(guide).filter(({ goal, step }) => goal.t === 'collect' && (goal.quest === quest || (goal.quest === undefined && at_step.includes(step))) && [2592, 4306, 4338, 14047].includes(goal.item));
			assert.ok(list.length, `${guide}: the cloth of ${quest}`);
			for (const { goal } of list) {
				const at_ = ah[goal.map];
				assert.ok(at_ && goal.x === at_.x && goal.y === at_.y, `${guide}: ${quest} ${goal.itemName}: the point ${goal.map} ${goal.x},${goal.y} is the Auction House`);
				for (const s of (goal.spots || []).filter((o) => !o.alt)) assert.deepEqual([s.x, s.y], [at_.x, at_.y], `${guide}: ${quest}: the arrow picks only the Auction House`);
			}
		}
	}
});


test('legacy-challenges: Return to Bodley is turned in before Back to the Beginning is taken', { skip }, () => {
	const list = goals('forever/legacy/legacy-challenges.guide');
	const bodley = at(list, 'turnin 8996', (g) => g.t === 'turnin' && g.quest === 8996);
	for (const quest of [8997, 8998]) assert.ok(bodley < at(list, `accept ${quest}`, (g) => g.t === 'accept' && g.quest === quest), `8996 before ${quest}`);
});


// dgc1980 (#563), Alliance: on Cozy Sleeping Bag's Stonetalon step the arrow
// pointed straight from the Barrens (1413 42.08,32.49) at the path into the
// Stonetalon hills, a line through Honor's Stand, the Horde post on the road
// west. Since #1813 Alliance come in from the north (the Talondeep Path), and
// every straight arrow of theirs from that waypoint to the path keeps out of
// Honor's Stand and Sun Rock Retreat, the shipped walking maps' hostile hubs.

test("forever/miscellaneous/cozy-sleeping-bag.guide: dgc1980's report (#563): Alliance keep out of Honor's Stand on the way to Stonetalon, Horde go straight", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const hills = at(list, 'the path into the hills', (g) => g.t === 'goto' && g.map === 1442);
	const step = list[hills].s;
	// The way in is its own step just before the hills since #1496 (skipped once in Stonetalon).
	const before = list.filter(({ s, goal }, i) => (s === step || s === step - 1) && i < hills && goal.t === 'goto');
	const side = (faction) => ({ step: st, goal }) => [st.only, goal.only].every((o) => !o || !o.factions || o.factions.includes(faction));
	const alliance = before.filter(side('Alliance'));
	const horde = before.filter(side('Horde'));
	const [hubs] = runAddon({
		stubs: ['stub_encoding.lua'],
		addons: ['Polestar_Nav'],
		script: `
local out = {}
for _, h in ipairs(PolestarPathData[1].hubs) do
	if h.id == "horde-honors-stand" or h.id == "horde-sun-rock-retreat" then
		for _, d in ipairs(h.disks) do out[#out + 1] = { d[1], d[2], d[3], h.id } end
	end
end
emit(out)`,
	}).emitted;
	for (const id of ['horde-honors-stand', 'horde-sun-rock-retreat']) assert.ok(hubs.some((d) => d[3] === id), `the walking maps know ${id}`);
	// A map point in the world frame the maps use: x north, y west.
	const world = ({ map, x, y }) => {
		const f = refData().eraFrame(map);
		return { x: f.top + ((f.bottom - f.top) * y) / 100, y: f.left + ((f.right - f.left) * x) / 100 };
	};
	// How far (yd) the line from a to b stays outside the hubs' disks.
	const clear = (a, b) => {
		const [p, q] = [world(a), world(b)];
		const dx = q.x - p.x;
		const dy = q.y - p.y;
		const l2 = dx * dx + dy * dy;
		return Math.min(...hubs.map(([x, y, r]) => {
			const t = Math.max(0, Math.min(1, ((x - p.x) * dx + (y - p.y) * dy) / l2));
			return Math.hypot(p.x + dx * t - x, p.y + dy * t - y) - r;
		}));
	};
	assert.ok(alliance.length > 0, 'Alliance get a waypoint before the path');
	const stops = [...alliance.map(({ goal }) => goal), list[hills].goal];
	for (let i = 1; i < stops.length; i++) {
		const [a, b] = [stops[i - 1], stops[i]];
		const off = clear(a, b);
		assert.ok(off > 50, `the arrow from ${a.x},${a.y} (map ${a.map}) to ${b.x},${b.y} (map ${b.map}) passes ${Math.round(off)} yd outside Honor's Stand and Sun Rock Retreat`);
	}
	assert.equal(horde.length, 0, 'Horde get none');
});


// #1813 (Alliance, Cozy Sleeping Bag): the Barrens' way into Stonetalon runs through Honor's Stand, and the road
// on to the hills past Malaka'jin and Sun Rock Retreat. Players' recordings of Stepping Stones (79192, Alliance):
// about 40 runs, most entering Stonetalon from the Barrens at 83.5,97, 7 people dead at Honor's Stand (one of them
// after the old "North of Honor's Stand" detour) and one in Sun Rock; the 3 runs by the Talondeep Path and the 3
// off the Stonetalon Peak flight lost nobody there. Alliance now come in from the north: the Talondeep Path's
// Ashenvale mouth, with no waypoint left in the Barrens.
test("forever/miscellaneous/cozy-sleeping-bag.guide: #1813: Alliance come into Stonetalon from the north, by the Talondeep Path", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const hills = at(list, 'the path into the hills', (g) => g.t === 'goto' && g.map === 1442);
	const plank = at(list, 'accept 79192 at the Barrens plank', (g) => is('accept', 79192)(g) && g.object === 417072);
	const alliance = list.filter(({ step, goal }, i) => i > plank && i < hills && goal.t === 'goto' && [step.only, goal.only].some((o) => o && o.factions && o.factions.includes('Alliance')));
	assert.ok(!alliance.some(({ goal }) => goal.map === 1413), 'no Alliance waypoint in the Barrens');
	const talondeep = alliance.find(({ goal }) => goal.map === 1440 && yards(goal, { map: 1440, x: 42.4, y: 71.0 }) <= 40);
	assert.ok(talondeep, "Alliance go by the Talondeep Path's Ashenvale mouth");
	assert.ok((talondeep.step.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'Stonetalon Mountains'), 'only while the character is not yet in Stonetalon');
	assert.match([].concat(talondeep.step.note || []).join(' '), /Stonetalon Peak/, 'the tip names the Stonetalon Peak flight');
});


// T-J (#5336), Dwarf Hunter 20 on the Gold Road (Barrens 50.04,41.92) after the Barrens hand-in: the arrow to the
// Talondeep Path's Ashenvale mouth went west through the pass at Honor's Stand and up the tunnel from Stonetalon, the
// way #1813 keeps Alliance out of. On our walking maps the road north into Ashenvale and west to the tunnel is the
// shorter walk from there (about 5,160 yd against 5,700), and players' recordings have 34 Alliance players crossing
// into Ashenvale on that road (Ashenvale about 69.0,86.9). Alliance still in the Barrens get that border crossing as a
// goto first, in its own step that applies only while they are in the Barrens.
test("forever/miscellaneous/cozy-sleeping-bag.guide: T-J's report (#5336): Alliance in the Barrens go north into Ashenvale before the Talondeep Path", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const talondeep = at(list, "the Talondeep Path's Ashenvale mouth", (g) => g.t === 'goto' && g.map === 1440 && yards(g, { map: 1440, x: 42.4, y: 71.0 }) <= 40);
	const border = list.findIndex(({ goal }) => goal.t === 'goto' && goal.map === 1440 && yards(goal, { map: 1440, x: 69.0, y: 86.9 }) <= 60);
	assert.ok(border >= 0, 'a goto where the road north crosses into Ashenvale');
	const way = list[border];
	assert.equal(way.s, list[talondeep].s - 1, 'the step right before the Talondeep Path');
	assert.deepEqual((way.step.only || way.goal.only || {}).factions, ['Alliance'], 'Alliance only');
	assert.ok((way.step.when || []).some((p) => p.k === 'zone' && !p.neg && p.name === 'The Barrens'), 'only while the character is in the Barrens');
	// The road crosses the border through the Mor'shan Rampart, whose Barrens Guards (level 40) attack Alliance.
	assert.match([].concat(way.step.note || []).join(' '), /Mor'shan Rampart.*guards attack Alliance/, 'the step warns of the Mor\'shan guards');
});


// #3386 (Hnrq, 0.4.1.1): Scramble's Mound of Dirt (39.56,49.86) lies on a ledge below the Stonetalon camp; the tip said
// to drop down the slope, but the arrow walked the long way round. The step leads first to the drop at the camp's
// western edge (39.9,52.2, the reporter's spot), then to the mound.
test('forever/miscellaneous/cozy-sleeping-bag.guide: Scramble\'s hand-in leads to the drop at 39.9,52.2 first (#3386)', { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const hand = at(list, 'turnin 79980', is('turnin', 79980));
	const drop = list.slice(0, hand).filter(({ s, goal }) => s === list[hand].s && goal.t === 'goto');
	assert.deepEqual(drop.map(({ goal }) => [goal.x, goal.y]), [[39.9, 52.2]], 'one waypoint, the drop, before the hand-in');
	assert.match(list[hand].step.note || '', /drop/);
});


// shatteredeagle (#1496), Alliance: the "North of Honor's Stand" safe spot was the first goal of
// the Stonetalon step, so a character already in Stonetalon (on foot or off the Stonetalon Peak
// flight) was sent 3,114 yd back to the Barrens. The way in (since #1813 the Talondeep Path) is its
// own Alliance step that applies only while the character is not yet in the Stonetalon Mountains.
test("forever/miscellaneous/cozy-sleeping-bag.guide: shatteredeagle's report (#1496): the Alliance way in only applies before Stonetalon", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const way = list[at(list, 'the Alliance way into Stonetalon', (g) => g.t === 'goto' && g.map === 1440 && yards(g, { map: 1440, x: 42.4, y: 71.0 }) <= 40)];
	const hills = list[at(list, 'the path into the hills', (g) => g.t === 'goto' && g.map === 1442)];
	assert.notEqual(way.s, hills.s, 'the way in is not a goal of the Stonetalon step');
	assert.ok((way.step.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'Stonetalon Mountains'), 'its step applies only outside the Stonetalon Mountains');
	assert.deepEqual((way.step.only || way.goal.only || {}).factions, ['Alliance'], 'Alliance only');
	assert.ok(!(hills.step.when || []).some((p) => p.k === 'zone'), 'the Stonetalon step itself applies wherever the character is');
});


// Schenkee (#1982), Orc Warlock 19 on the Savage Coast (Stranglethorn 23.52,21.41): the arrow to Westfall's
// twin note led north through Stranglethorn's level 30+ jungle and Duskwood. Players' recordings: 20 Horde
// followed Stranglethorn's west coast into Westfall, 16 took the road through Duskwood; from Grom'gol the coast is
// the shorter walk too. Horde now get a goto on the coast (about 12.5,12.7) before the Westfall hand-in, only while
// they are not in Westfall yet.
test("forever/miscellaneous/cozy-sleeping-bag.guide: Schenkee's report (#1982): Horde go to Westfall along Stranglethorn's west coast", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const twin = at(list, 'turnin 79007 in Westfall', is('turnin', 79007));
	const coast = list.findIndex(({ goal }) => goal.t === 'goto' && goal.map === 1434 && yards(goal, { map: 1434, x: 12.5, y: 12.7 }) <= 40);
	assert.ok(coast >= 0, "a goto on Stranglethorn's west coast");
	const way = list[coast];
	assert.equal(way.s, list[twin].s - 1, 'the step right before the Westfall hand-in');
	assert.deepEqual((way.step.only || way.goal.only || {}).factions, ['Horde'], 'Horde only');
	assert.ok((way.step.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'Westfall'), 'only while the character is not in Westfall yet');
});


// Cozy Sleeping Bag, Horde at the Stonewrought Dam: players' recordings (2026-11-27) hold 34 Horde players on this guide
// who died 75 times to Mountaineers (level 30) at both ends of the Dun Algaz pass and along the dam's top, 33 of them
// at levels 14 to 25; of the 14 who came through without dying, 12 were 27 or higher. The Horde dam step says so; the
// Alliance one (Mountaineers are friendly to them) keeps its plain tip.
test('forever/miscellaneous/cozy-sleeping-bag.guide: the Horde dam step warns of the Mountaineers at Dun Algaz and on the dam', { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const dam = list.filter(({ goal }) => is('turnin', 79974)(goal));
	const side = (f) => dam.filter(({ step, goal }) => [step.only, goal.only].some((o) => o && o.factions && o.factions.includes(f)));
	assert.equal(side('Horde').length, 1, 'one Horde hand-in at the dam');
	assert.equal(side('Alliance').length, 1, 'one Alliance hand-in at the dam');
	const horde = side('Horde')[0].step.note || '';
	assert.match(horde, /Mountaineers \(level 30\)/);
	assert.match(horde, /Dun Algaz/);
	assert.match(horde, /27/, 'the level that got through');
	assert.doesNotMatch(side('Alliance')[0].step.note || '', /Mountaineer/);
});


// --- Cozy Sleeping Bag (Hotline, #698): every quest of the chain needs level
// 14, and a level 13 Horde Paladin was sent to the Barrens for a note it could
// not take yet. Polestar holds back only Class guides at their gate by itself,
// so the guide waits for the level before each faction sets out.
test(`Hotline's report (#698): the Cozy Sleeping Bag chain waits for level 14 before either faction sets out`, { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	for (const faction of ['Alliance', 'Horde']) {
		const mine = list.filter(({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.factions || o.factions.includes(faction)));
		let reached = 1;
		let accepts = 0;
		for (const { goal } of mine) {
			if (goal.t === 'level') reached = Math.max(reached, goal.level);
			if (goal.t !== 'accept') continue;
			accepts++;
			assert.ok((goal.minLevel || 1) <= reached, `${faction}: accept ${goal.quest} (from level ${goal.minLevel}) comes after the guide waits for that level`);
			reached = Math.max(reached, goal.minLevel || 1);
		}
		assert.ok(accepts > 0, `${faction}: the chain is offered`);
		assert.ok(reached >= 14, `${faction}: the chain's level 14 is reached before it starts`);
	}
});


// --- Flight path sweep (#964), travel tips: tips kept from the seed sent players on
// flights they can't take where they stand: from a flight master in another zone, or
// to or from a flight path no chain of that side has learned by then (Ratchet and
// Talonbranch Glade for the Alliance at those levels, Zoram'gar, Undercity and Tarren
// Mill for the Horde, Stormwind for Humans in Westfall). Each tip now names the way
// the guide goes. Read from the guide files: a step is found by a line it holds.
test('flight path sweep (#972): travel tips name only flights the player can take there', () => {
	const cases = [
		// (Super Sticky 4504 is taken on the later Gadgetzan stop since the Alliance 40-60 order, #1228: the arrival step is found by Gaeriyan's hand-in.)
		['alliance/40-50/07-un-goro-crater', 'turnin 2941', /From Ratchet/],
		['alliance/50-60/03-winterspring', 'turnin 5156', /Talonbranch/],
		['alliance/50-60/04-western-plaguelands', 'turnin 6028', /Timbermaw|Auberdine/],
		['alliance/50-60/03-winterspring', 'turnin 5158', /^Fly to Ratchet/],
		// Volcanic Activity (4502) was dropped in the route rework.
		['alliance/40-50/02-badlands', 'turnin 4488', /^Fly to Ratchet|Fly back to Theramore/],
		['alliance/02-westfall', 'accept 1638', /Fly or walk/],
		['alliance/02-westfall', 'turnin 94774', /Fly or walk/],
		['alliance/02-westfall', 'train class only Warrior,Paladin,Hunter,Rogue,Priest,Mage,Warlock,Druid', /Fly or walk/],
		['horde/05-stonetalon-mountains', 'accept 6442', /Fly from Ratchet/],
		['horde/05-stonetalon-mountains', 'accept 95883', /Tarren Mill flight path|fly from the Undercity/],
		['horde/07-ashenvale', 'accept 4542', /Fly from Thunder Bluff/],
		['horde/07-ashenvale', 'turnin 1534', /Fly from Thunder Bluff/],
		['horde/40-50/05-the-hinterlands', 'turnin 2932', /Valormok/],
		['horde/40-50/02-feralas', 'Alodan the Hopeful (Paladins).', /from Gadgetzan/],
		// (Since the Horde 30-40 re-order the Druids fly from Orgrimmar and Shadowprey Village straight to Thunder Bluff.)
		['horde/30-40/03-stranglethorn-vale', 'only Druid\n  zone Thunder Bluff\n  tip Fly from', /from Orgrimmar/],
		['horde/50-60/05-eastern-plaguelands', 'train class only Druid,Paladin', /Fly to the Undercity/],
	];
	for (const [guide, anchor, wrong] of cases) {
		const text = fs.readFileSync(path.join(__dirname, '..', 'guides', 'forever', `${guide}.guide`), 'utf8');
		const steps = text.split('\nstep ').filter((s) => anchor.split('|').some((a) => s.includes(a)));
		assert.ok(steps.length > 0, `${guide}: a step with "${anchor}"`);
		for (const s of steps) {
			const tip = (s.match(/^\s+tip (.*)$/m) || [])[1] || '';
			assert.doesNotMatch(tip, wrong, `${guide}, step "${s.split('\n')[0]}": tip "${tip}"`);
		}
	}
});


test('Image of Archmage Modera is met at the Kirin Tor camp in Silverpine Forest, never by the Dalaran sewer entrance in Alterac (#1305)', { skip }, () => {
	// Players' windows with her are all at Silverpine 68.57-68.66,45.09-45.25; the merged data also had a point in
	// Alterac Mountains 14.3,59.57 (about 186 yd east), which the Arathi hand-in of An Alarming Request (92432) used.
	for (const [file, pred] of [
		['forever/alliance/30-40/05-arathi-highlands.guide', is('turnin', 92432)],
		['forever/reputation/kirin-tor.guide', is('turnin', 92432)],
		['forever/reputation/kirin-tor.guide', is('accept', 92458)],
	]) {
		const list = goals(file);
		const { goal } = list[at(list, `${file}: ${pred.toString()}`, pred)];
		assert.equal(goal.npc, 269127, `${file}: Image of Archmage Modera`);
		assert.equal(goal.map, 1421, `${file} ${goal.t} ${goal.quest}: Silverpine Forest, not Alterac Mountains`);
		assert.ok(Math.abs(goal.x - 68.6) < 0.5 && Math.abs(goal.y - 45.2) < 0.5, `${file} ${goal.t} ${goal.quest}: at the camp (${goal.x},${goal.y})`);
	}
});


// Fyurie's report (#1458): Kodo Roundup (5561) was written `kill 4700 quest 5561.1`, so the guide window said "Kill
// Aged Kodo"; the kodos are tamed with Smeed's Kodo Kombobulator (13892) and counted when the tamed kodo is talked to
// at Smeed's camp (players' recordings: every tick at 60-61,62 with the kodo's window). The same class, swept over
// every guide (~/work/maintainer/kill-for-use-sweep): a kill goal whose objective is a use, tame, cure, scare or capture
// names the action.
test("Fyurie's report (#1458): Kodo Roundup uses the Kombobulator and counts at Smeed's camp, never 'Kill Aged Kodo'", { skip }, () => {
	for (const guide of ['forever/alliance/30-40/02-desolace.guide', 'forever/horde/30-40/04-dustwallow-marsh.guide']) {
		const list = goals(guide);
		assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.quest === 5561), `${guide}: no kill goal for 5561`);
		const use = at(list, 'use 13892', (g) => g.t === 'use' && g.item === 13892);
		const talk = at(list, 'talk 4700 quest 5561.1', (g) => g.t === 'talk' && g.quest === 5561);
		assert.ok(use < talk, `${guide}: the Kombobulator, then the tamed kodo at the camp`);
		const g = list[talk].goal;
		assert.ok(g.map === 1443 && Math.abs(g.x - 60.6) < 1 && Math.abs(g.y - 61.6) < 1, `${guide}: at Smeed's camp (${g.x},${g.y})`);
	}
	const src = (f) => fs.readFileSync(path.join(OFFICIAL_DIR, f), 'utf8');
	for (const [f, re] of [
		['forever/horde/02-the-barrens.guide', /kill 12296 quest 6129\.1 "Cure Sickly Gazelle"/],
		['forever/alliance/03-darkshore-return.guide', /kill 12298 quest 6124\.1 "Cure Sickly Deer"/],
		['forever/reputation/orgrimmar.guide', /kill 10556 x5 quest 5441\.1 "Wake Lazy Peon"/],
		['forever/alliance/dwarf/01-dun-morogh.guide', /kill 13016 x5 quest 6661\.1 "Catch Deeprun Rat"/],
	]) assert.match(src(f), re, `${f} names the action`);
});


// Players' recordings (2026-11-09 pull): after Eagle's Fist (79975) on the Stonewrought Dam's ledge, most players drop
// into the river below it and follow the arrow north; 22 contributors died at its waterfall (Wetlands about 65.0,77.4),
// while those who left the river on its west bank lived and took the road over Thandol Span. The step that is live
// on the way, the next note's, says so.
test("forever/miscellaneous/cozy-sleeping-bag.guide: the step after the dam's note warns of the waterfall below it and gives the way out", { skip }, () => {
	const guide = 'forever/miscellaneous/cozy-sleeping-bag.guide';
	const list = goals(guide);
	// The dam's note is a step per side (the Horde one warns of the Mountaineers): the step after the last one.
	const dam = list.findLastIndex(({ goal }) => is('accept', 79975)(goal));
	assert.ok(dam >= 0, 'accept 79975 is in the guide');
	const next = list.find(({ s }) => s === list[dam].s + 1);
	assert.ok(next, 'a step follows the dam');
	const tip = [].concat(next.step.note || []).join(' ');
	assert.match(tip, /waterfall/, tip);
	assert.match(tip, /west bank/, tip);
	assert.match(tip, /Thandol Span/, tip);
});


// The same recordings (the 0.3.7 audit's waterfall row): the tip alone left players following the arrow down the
// river, and they kept dying at the waterfall (Wetlands about 65.0,77.4 and 66.7,75.1). The survivors' tracks leave
// the river at about 64.4,79.4 and go on along the west bank by 62.2,76.8; those who died turned back north-east
// into the river there. The step after the dam's note now walks that bank before the road north.
test("forever/miscellaneous/cozy-sleeping-bag.guide: off the dam's ledge the arrow leads out of the river on its west bank, before the waterfall", { skip }, () => {
	const guide = 'forever/miscellaneous/cozy-sleeping-bag.guide';
	const list = goals(guide);
	const dam = at(list, 'accept 79975', is('accept', 79975));
	const cart = at(list, 'the fallen cart', (g) => g.t === 'goto' && /cart/i.test(g.text || ''));
	const gotos = list.slice(dam + 1, cart).filter(({ goal }) => goal.t === 'goto' && goal.map === 1437);
	const steps = [...new Set(gotos.map(({ s }) => s))];
	assert.ok(steps.length >= 1, 'a step on the Wetlands bank before the cart');
	for (const s of steps) {
		const bank = gotos.filter((e) => e.s === s);
		assert.equal(bank.length, 2, `two gotos on the Wetlands bank (step ${s})`);
		assert.ok(yards(bank[0].goal, { map: 1437, x: 64.4, y: 79.4 }) <= 20, 'first where the survivors leave the river');
		assert.ok(yards(bank[1].goal, { map: 1437, x: 62.2, y: 76.8 }) <= 20, 'then along the west bank');
		for (const fall of [{ map: 1437, x: 65.0, y: 77.4 }, { map: 1437, x: 66.7, y: 75.1 }]) {
			for (const { goal } of bank) assert.ok(goal.x < fall.x, `${goal.x},${goal.y} lies west of the waterfall at ${fall.x},${fall.y}`);
		}
	}
});


// #4602 (Arche, 0.4.2.2): bound at Tarren Mill (#1994's step), the player can hearth straight off the dam's ledge, yet
// the guide still sent them down into the river to its west bank first. The river steps are for a player not bound
// there, or bound with the Hearthstone still cooling; bound with it ready, none applies and the wall's arrow hearths.
test("forever/miscellaneous/cozy-sleeping-bag.guide: Arche's report: bound at Tarren Mill with the Hearthstone ready, no walk out of the river (#4602)", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const dam = at(list, 'accept 79975', is('accept', 79975));
	const cart = at(list, 'the fallen cart', (g) => g.t === 'goto' && /cart/i.test(g.text || ''));
	const river = [...new Map(list.slice(dam + 1, cart).filter(({ goal }) => goal.map === 1437).map((e) => [e.s, e.step])).values()];
	const whens = river.map((step) => (step.when || []).map((w) => `${w.neg ? '!' : ''}${w.k} ${w.name ?? w.item}`).join(', '));
	assert.deepEqual(whens, ['!bound Tarren Mill', 'bound Tarren Mill, cooldown 6948']);
});


// Schenkee (#1994): a Horde player walks east through Hillsbrad to the Stonewrought Dam, and the chain ends at
// Thoradin's Wall, a short ride from Tarren Mill; the walk back from the dam crosses the Wetlands and Arathi. Horde
// bind at Tarren Mill on the way, unless already bound there or past it; the arrow then hearths back.
test("forever/miscellaneous/cozy-sleeping-bag.guide: #1994: Horde bind at Tarren Mill on the way to the dam", { skip }, () => {
	const list = goals('forever/miscellaneous/cozy-sleeping-bag.guide');
	const home = at(list, 'the Tarren Mill bind', (g) => g.t === 'sethome' && g.location === 'Tarren Mill');
	assert.ok(home > at(list, 'accept 79974', is('accept', 79974)) && home < at(list, 'turnin 79974', is('turnin', 79974)), 'between Wet Job\'s accept and the dam');
	const { step, goal } = list[home];
	assert.deepEqual(step.only, { factions: ['Horde'] });
	assert.equal(goal.npc, 2388, 'Innkeeper Shay');
	const when = step.when.map((w) => `${w.neg ? '!' : ''}${w.k} ${w.name}`);
	assert.deepEqual(when, ['!bound Tarren Mill', '!zone Loch Modan', '!zone Wetlands']);
});


// Centaur reputation, Magram (Discord, 2026-11-10: "Magram rep missing from the guide"): the guide went to the Magram
// half only with Brutal Politics or Magram Alliance in the log, so a player who took only Buying Friendship: Magram,
// or had handed the choice quest in, stayed on the Gelkis steps; a Gelkis player who had handed in only Buying
// Friendship: Gelkis went on into the Magram half. Both Buying Friendships wait for Carved Centaur Totems
// (players' recordings).
const CENTAURS = 'forever/reputation/centaur-clans.guide';

const TAUREN_WARRIOR_40 = { race: 'Tauren', raceName: 'Tauren', faction: 'Horde', cls: 'WARRIOR', className: 'Warrior', level: 40 };

// The title of the live step once the clan's quests are taken and the totems handed in (`before`: the world).
function centaurLive(before) {
	return engineRun(CENTAURS, TAUREN_WARRIOR_40, {
		before: `w.complete({ 93225 }); ${before}`,
		// The quest log read (a jump waits for it), then the clan task ticked.
		after: `stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
			for g, v in ipairs(E.GetStepView(1).goals) do if v.t == "task" then E.ToggleGoal(1, g) end end`,
		script: 'emit({ live = E.GetGuide().steps[E.GetLiveStep()].title })',
	}).live;
}


test('Centaur reputation: Buying Friendship of either clan alone picks the clan, Gelkis first, and the totems come first', { skip }, () => {
	const list = goals(CENTAURS);
	for (const [totems, bf] of [[93224, 93226], [93224, 93227], [93225, 94872], [93225, 94873]]) {
		assert.ok(at(list, `turnin ${totems}`, is('turnin', totems)) < at(list, `accept ${bf}`, is('accept', bf)), `${totems} before ${bf}`);
	}
	assert.equal(centaurLive('w.onQuest(94872, {})'), 'Magram Village: Warug and Gorhak', 'Buying Friendship: Magram alone');
	assert.equal(centaurLive('w.complete({ 1367 })'), 'Magram Village: Warug and Gorhak', 'Magram Alliance handed in');
	// Gelkis Buying Friendship without the choice quest: the Gelkis half asks for Gelkis Alliance first, which
	// Uthek's quests need (the playtest stuck at the Kolkar camps without it).
	assert.equal(centaurLive('w.onQuest(94872, {}); w.onQuest(94873, {})'), 'Gelkis: the choice quest', 'both clans: the Gelkis');
	assert.equal(centaurLive('w.onQuest(94873, {})'), 'Gelkis: the choice quest', 'Buying Friendship: Gelkis alone');
	assert.equal(centaurLive('w.onQuest(1368, {})'), 'Gelkis Village: Uthek and Molkar');
});


test('Centaur reputation: a Gelkis player at the end of the Gelkis half goes to the recipes, not the Magram half', { skip }, () => {
	const list = goals(CENTAURS);
	const router = list.find(({ step }) => step.title === 'Gelkis done').step;
	const to = (q) => router.skipto.some((k) => k.to === 'recipes' && [].concat(k.when.q).includes(q));
	for (const q of [1382, 93227, 1368, 94873]) assert.ok(to(q), `${q} handed in or carried: the recipes`);
	assert.ok(list.findIndex(({ step }) => step === router) < list.findIndex(({ step }) => step.label === 'magram'), 'before the Magram half');
});


// Plan audit D36: the Darkspear Islands bases each have the side's mark taker beside the portal. The Horde Warbringer
// stands at the Merchant Coast (64.77,35.1, QuestieDB 1.0.14; 23 people met him on the map, 8 opened his window
// there); the Alliance Brigadier General at Northwatch Hold (63.64,58.64, the npcs correction: 4 people and the
// collector). The data had neither, so the arrow went to Mor'shan and Refuge Pointe and the tips named those.
test('Darkspear Islands Reputation: the mark quests point at the Warbringer and the Brigadier General beside each base\'s portal', { skip }, () => {
	const G = 'forever/reputation/darkspear-islands.guide';
	const list = goals(G);
	for (const [npc, quests, x, y] of [
		[15350, [98887, 98889, 98891, 98893], 64.8, 35.1],
		[15351, [98895, 98897, 98899, 98901], 63.6, 58.6],
	]) {
		const at = list.filter(({ goal }) => (['accept', 'turnin'].includes(goal.t) && quests.includes(goal.quest)) || (goal.t === 'talk' && goal.npc === npc));
		assert.equal(at.length, 12, `npc ${npc}: 4 accepts, 4 turn-ins and 4 reputation talks`);
		for (const { goal } of at) {
			assert.ok(goal.map === 1413 && Math.abs(goal.x - x) < 0.5 && Math.abs(goal.y - y) < 0.5, `npc ${npc} ${goal.t} ${goal.quest || ''}: at the base (${goal.map} ${goal.x},${goal.y})`);
		}
	}
	const src = fs.readFileSync(path.join(OFFICIAL_DIR, G), 'utf8');
	assert.doesNotMatch(src, /The nearest stand at Mor'shan/);
	assert.equal((src.match(/One stands here at the Merchant Coast, beside the portal/g) || []).length, 4);
	assert.equal((src.match(/One stands here at Northwatch Hold, beside the portal/g) || []).length, 4);
});


// Item-started quests whose item comes from an earlier step (the "lost item" persona sweep, 0.4.1): a player who
// skipped that step, or lost or sold the item, was held at an accept nothing at that place can start. The accept is
// a step of its own, shown only with the item in the bags; the quest's later goals there need it, so they drop out by
// its prerequisite. The accept uses the item up, so nothing follows it in its step.
for (const [guide, quest, item] of [
	['forever/collectibles/pets/mechanical-chicken.guide', 2766, 8705],
	['forever/collectibles/pets/mechanical-chicken.guide', 351, 8623],
	['forever/collectibles/pets/mechanical-chicken.guide', 485, 8704],
	['forever/reputation/stormwind.guide', 91741, 247834],
]) {
	test(`${guide}: the item-started accept of ${quest} shows only with item ${item} in the bags`, { skip }, () => {
		const { steps } = compiled(guide);
		const at = steps.filter((st) => st.goals.some(is('accept', quest)));
		assert.equal(at.length, 1, `one accept of ${quest}`);
		const [st] = at;
		assert.ok((st.when || []).some((p) => p.k === 'has' && !p.neg && p.item === item), `"${st.title}" shows only with item ${item}`);
		assert.deepEqual(st.goals.map((g) => `${g.t} ${g.quest}`), [`accept ${quest}`], `"${st.title}" holds only the accept`);
		const rest = steps.find((s) => s !== st && s.goals.some(is('turnin', quest)));
		assert.ok(rest && !(rest.when || []).some((p) => p.k === 'has'), `${quest}'s hand-in step needs no item gate: it needs the accept`);
	});
}

// Companion pets from a quest (0.4.1 persona sweep): a player who did the quest before the guide, or used the cage
// right after the hand-in, was held at "Collect <pet>". The hand-in step shows only while the quest is not handed in;
// the Mechanical Chicken's only with the three rescues handed in, since An OOX of Your Own needs them.
for (const [guide, quest, pet, needs] of [
	['forever/collectibles/pets/mechanical-chicken.guide', 3721, 10398, [2767, 648, 836]],
	['forever/collectibles/pets/smolderweb-carrier.guide', 4862, 12529, []],
	['forever/collectibles/pets/worg-carrier.guide', 4729, 12264, []],
	['forever/collectibles/pets/spectral-bear-cub.guide', 96383, 277714, []],
]) {
	test(`${guide}: the pet's step shows only while ${quest} is still to hand in`, { skip }, () => {
		const { steps } = compiled(guide);
		const st = steps.find((s) => s.goals.some((g) => g.t === 'collect' && g.item === pet));
		assert.ok(st && st.goals.some(is('turnin', quest)), 'the pet is collected on its quest\'s hand-in step');
		const when = st.when || [];
		assert.ok(when.some((p) => p.k === 'turnedin' && p.neg && [].concat(p.q).includes(quest)), `only while ${quest} is not handed in`);
		for (const q of needs) assert.ok(when.some((p) => p.k === 'turnedin' && !p.neg && [].concat(p.q).includes(q)), `and only once ${q} is`);
	});
}


// #3333: the Gnomeregan Exiles and Ironforge reputation guides sent Fully explore Frostmane Hold to 22.4,51.8, on
// the hill short of the cave; players' recordings tick it at the cave's far end (Dun Morogh 21.1-21.5, 53.9-54.7,
// forever-db/corrections/quests.json 287), where the leveling guides already lead.
for (const guide of ['forever/reputation/gnomeregan-exiles.guide', 'forever/reputation/ironforge.guide']) {
	test(`${guide}: Frostmane Hold's exploration leads to the cave's far end (#3333)`, { skip }, () => {
		const list = goals(guide);
		const { goal } = list[at(list, 'complete 287', is('complete', 287))];
		assert.equal(goal.map, 1426, 'in Dun Morogh');
		assert.ok(goal.x >= 21.1 && goal.x <= 21.5 && goal.y >= 53.9 && goal.y <= 54.7, `at the recorded spot (${goal.x},${goal.y})`);
	});
}


// #3522 (Fitz's decision, 22 Nov): Duke Hydraxis's chain is not offered on Forever (live quest scans of builds
// 70959 and 71037, no recorded quest window). The Waterlords guide drops its quest steps and keeps the reputation
// kills to Honored, with one line saying the chain comes back when the Molten Core opens.
test('forever/reputation/hydraxian-waterlords.guide: no Duke Hydraxis quest, the reputation kills stay (#3522)', { skip }, () => {
	const file = 'forever/reputation/hydraxian-waterlords.guide';
	const list = goals(file);
	const chain = [6804, 6805, 6821, 6822, 6823, 6824, 7486, 7848];
	assert.deepEqual(list.filter(({ goal }) => chain.includes(goal.quest)).map(({ goal }) => `${goal.t} ${goal.quest}`), []);
	const kills = list.filter(({ goal }) => goal.t === 'kill').map(({ goal }) => goal.npc);
	for (const npc of [11744, 11746, 14478, 9017, 9816]) assert.ok(kills.includes(npc), `the reputation kill of ${npc} stays`);
	assert.ok(list.some(({ goal }) => goal.t === 'rep'), 'the reputation goals stay');
	const tips = compiled(file).steps.flatMap((st) => [st.tip, st.note]).flat().filter(Boolean).join(' ');
	assert.match(tips, /come back when the Molten Core opens/);
});


// #3338 (Zack): nobody was offered Report to General Kirika (9416) or Report to Marshal Bluewall (9415), nor the
// Silithyst quests after them (9419, 9422): Scout Bloodfist and Rifleman Torrig were never seen, 0 runs in players'
// recordings while the other Cenarion Hold quests are recorded many times, and the reporter checked a second layer.
// The two Silithus guides and the Cenarion Circle guide leave all four out.
test('Silithus and Cenarion Circle: the scouts\' reports and Scouring the Desert are left out (#3338)', { skip }, () => {
	for (const file of ['forever/horde/50-60/06-silithus.guide', 'forever/alliance/50-60/06-silithus.guide', 'forever/reputation/cenarion-circle.guide']) {
		const left = goals(file).filter(({ goal }) => [9415, 9416, 9419, 9422].includes(goal.quest)).map(({ goal }) => `${goal.t} ${goal.quest}`);
		assert.deepEqual(left, [], file);
	}
});


// #4343 (Sekyno, 0.4.3.1): A Little Luck (6606, Harlo Wigglesworth) only sends you to Witch Doctor Mau'ari, who gives
// Luck Be With You (969) without it: players' recordings have 969 taken at Mau'ari by 15 people and 6606 by none. A
// player who already had 969 was held at Harlo's accept with no way on. The lead-in is optional (guide-fixes
// 4343-a-little-luck-optional), so the step is done once 969 is taken; the Darkspear Trolls reputation guide the same.
for (const guide of ['forever/horde/50-60/07-felwood.guide', 'forever/reputation/darkspear-trolls.guide']) {
	test(`${guide}: Sekyno's report: A Little Luck never holds the step at Harlo Wigglesworth (#4343)`, { skip }, () => {
		const list = goals(guide);
		const take = list[at(list, 'accept 6606 (A Little Luck)', is('accept', 6606))];
		const give = list[at(list, 'turnin 6606 (A Little Luck)', is('turnin', 6606))];
		const luck = list[at(list, 'accept 969 (Luck Be With You)', is('accept', 969))];
		assert.ok(take.goal.optional && give.goal.optional, 'the lead-in\'s accept and hand-in are optional');
		assert.ok(!luck.goal.optional, 'Luck Be With You is still taken');
		assert.equal(luck.step, take.step, 'on the same visit to Everlook');
	});
}


// #4819 (Endecs, 0.4.3.1, via Discord): the Thunder Bluff guide's Shy-Rotam step marked the Sacred Frostsaber Meat
// optional, though the quest cannot be done without it: Shy-Rotam is summoned by the meat (forever-db's mechanics:
// summon-by-item for quest 5056; quests.json lists 12733 under its requiredItems), used at the Stone of Shy-Rotam
// (object 103819, a spell focus, spawned at 49.67,9.76 in Winterspring). The step now holds for the meat and has its
// use at the stone before the kill, as the Barrens guide does for Ishamuhale's Fresh Zhevra Carcass; once used, the
// use is latched and the collect goes with it (Engine Own.usedLaterDone), so the spent meat never sends the player back.
// Parsed from the source, so it runs without the reference data.
test('forever/reputation/thunder-bluff.guide: Endecs\'s report: Shy-Rotam needs the Sacred Frostsaber Meat, used at the stone (#4819)', () => {
	const file = path.join(OFFICIAL_DIR, 'forever/reputation/thunder-bluff.guide');
	const diag = new Diagnostics();
	const ast = parseGuide(fs.readFileSync(file, 'utf8'), file, diag);
	assert.deepEqual(diag.errors, []);
	const step = ast.steps.find((s) => s.goals.some((g) => g.verb === 'kill' && g.npc === 10737));
	assert.ok(step, 'a step kills Shy-Rotam');
	const at = (pred, what) => {
		const i = step.goals.findIndex(pred);
		assert.ok(i >= 0, what);
		return i;
	};
	const meat = at((g) => g.verb === 'collect' && g.item === 12733, 'the step collects the meat');
	const use = at((g) => g.verb === 'use' && g.item === 12733, 'the step uses the meat');
	const kill = at((g) => g.verb === 'kill' && g.npc === 10737, 'the step kills Shy-Rotam');
	assert.ok(!step.goals[meat].optional, 'the meat holds the step');
	assert.ok(meat < use && use < kill, 'meat, then its use, then the kill');
	const u = step.goals[use];
	assert.equal(u.quest, 5056, 'the use counts for Shy-Rotam');
	assert.ok(!u.optional, 'the use holds the step');
	assert.ok(Math.abs(u.x - 49.67) < 0.5 && Math.abs(u.y - 9.76) < 0.5, `the use is at the Stone of Shy-Rotam (${u.x},${u.y})`);
});


// #5435 (Kinrath, Human Warrior 55, Unfriendly with the Timbermaw): the Alliance Winterspring guide sent him to
// Kernda with Deadwood Ritual Totem (8470), which she takes only from Neutral (the quest's reputation, Timbermaw
// Hold 0). Every Kernda hand-in of the two totem quests (8470, 8471) shows only from Neutral: by its step's own
// `when rep "Timbermaw Hold" Neutral`, after a step that holds the player until Neutral (the reputation guide's
// `rep 576 Neutral`), or, in a generated guide, by a data/guide-fixes.json record for that guide that writes the
// `when` there on the next build.
test('every Kernda hand-in of a Timbermaw totem shows only from Neutral with the Timbermaw (#5435)', () => {
	const GATE = 'rep "Timbermaw Hold" Neutral';
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	const bare = [];
	for (const file of allGuides()) {
		const steps = fs.readFileSync(path.join(OFFICIAL_DIR, file), 'utf8').split(/\n(?=step )/);
		let neutral = false;
		for (const step of steps) {
			if (neutral) continue;
			if (/^\s+rep (576|"Timbermaw Hold") Neutral\s*(--.*)?$/m.test(step)) neutral = true;
			for (const q of [8470, 8471]) {
				if (!new RegExp(`^\\s+turnin ${q}\\b`, 'm').test(step)) continue;
				const own = step.split('\n').some((l) => l.trim() === `when ${GATE}`);
				const id = file.replace(/\.guide$/, '');
				const rec = fixes.some((r) => r.at && r.at.quest === q && r.at.goal === 'turnin' && r.at.guide === id && r.when === GATE);
				if (!own && !rec) bare.push(`${file}: turnin ${q}`);
			}
		}
	}
	assert.deepEqual(bare, []);
});


test('#5434: Timbermaw Hold reputation: the grind to Neutral comes before the level-58 Winterfall Village', { skip }, () => {
	const list = goals('forever/reputation/timbermaw-hold.guide');
	const neutral = at(list, 'rep Neutral', (g) => g.t === 'rep' && g.faction === 576 && g.standing === 4);
	const gate = at(list, 'level 58', (g) => g.t === 'level' && g.level === 58);
	assert.ok(neutral < gate, 'Unfriendly to Neutral (level 53) is not held behind Winterfall Village (level 58)');
	// Nor behind Felpaw Village's: no level gate above 53 before Neutral.
	const above = list.slice(0, neutral).filter(({ goal }) => goal.t === 'level' && goal.level > 53).map(({ goal }) => goal.level);
	assert.deepEqual(above, [], 'a level-53 player reaches the grind to Neutral');
});


// The free first mount (Blizzard support, December 2026: buy Riding, then take the mount vendor's quest). Each race's
// riding trainer gives Learning to Ride, handed in at the race's mount vendor beside the trainer, who then gives the
// mount quest: talk to each mount on show, pick one as the reward. Players' recordings to 2026-11-19: 140 people took
// Learning to Ride and 130 handed in their race's mount quest; none was offered to another race. The leveling guides'
// riding steps and the race mount guides lead there; a guide that only trains Riding leaves the mount behind.
const FREE_MOUNT = [
	// race, trainer, Learning to Ride, vendor, mount quest
	['Human', 4732, 97170, 384, 97045], ['NightElf', 4753, 97074, 4730, 95511], ['Dwarf', 4772, 97018, 1261, 97017],
	['Gnome', 7954, 97188, 7955, 97046], ['Orc', 4752, 97194, 3362, 96994], ['Troll', 7953, 97200, 7952, 96989],
	['Tauren', 3690, 97204, 3685, 96982], ['Scourge', 4773, 97203, 4731, 96997], ['Skyborne', 265756, 97205, 265756, 96996],
];

for (const guide of ['forever/alliance/40-50/01-stranglethorn-vale.guide', 'forever/horde/40-50/01-stranglethorn-vale.guide',
	'forever/horde/40-50/02-feralas.guide', ...['horse', 'saber', 'ram', 'mechanostrider'].map((m) => `forever/collectibles/mounts/alliance/${m}.guide`),
	...['wolf', 'raptor', 'kodo', 'skeletal-horse'].map((m) => `forever/collectibles/mounts/horde/${m}.guide`), 'forever/collectibles/mounts/neutral/galestrider.guide']) {
	test(`${guide}: Riding at 40 leads on to the mount vendor's quest for the free first mount`, { skip }, () => {
		const all = goals(guide);
		let checked = 0;
		for (const [race, trainer, lq, vendor, fq] of FREE_MOUNT) {
			const list = all.filter(forRace(race));
			const train = list.findIndex(({ goal }) => goal.t === 'train' && goal.npc === trainer);
			// The Horde Skyborne's Learning to Ride is Alliance-only in the data build: their riding step names the quests.
			if (train < 0 || (race === 'Skyborne' && guide.includes('/horde/'))) continue;
			checked++;
			const where = (pred, what) => {
				const i = list.findIndex(({ goal }, i) => i > (what === 'accept Learning to Ride' ? -1 : train) && pred(goal));
				assert.ok(i >= 0, `${race}: ${what}`);
				return i;
			};
			const take = where(is('accept', lq), 'accept Learning to Ride');
			assert.ok(take < train, `${race}: Learning to Ride is taken before training`);
			const handIn = where((g) => is('turnin', lq)(g) && g.npc === vendor, 'Learning to Ride handed in at the vendor');
			const accept = where((g) => is('accept', fq)(g) && g.npc === vendor, 'the mount quest taken at the vendor');
			const pick = where((g) => is('turnin', fq)(g) && g.npc === vendor, 'the mount quest handed in');
			assert.ok(handIn < accept && accept < pick, `${race}: hand-in, then the mount quest`);
			// The mounts on show are talk rows of the quest; in the Galestrider guide, for both sides' Skyborne, the quest's
			// `complete` at the stables (the data has two of the Galestriders on show as Alliance NPCs).
			const work = list.slice(accept, pick).filter(({ goal }) => goal.quest === fq && (goal.t === 'talk' || goal.t === 'complete'));
			assert.ok(work.some(({ goal }) => goal.t === 'complete') || (work.length >= 3 && work.every(({ goal }) => goal.oi)), `${race}: each mount on show is a talk row of the quest, or the quest is completed there`);
			// A riding step gated on not having Riding drops out as the player trains: the vendor's steps must not be in it.
			const gatedOnRiding = (step) => (step.when || []).some((p) => p.k === 'skill' && p.neg);
			assert.ok(![handIn, accept, pick].some((i) => gatedOnRiding(list[i].step)), `${race}: the vendor's goals outlive the riding gate`);
		}
		assert.ok(checked > 0, 'a riding trainer step');
	});
}
