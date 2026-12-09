'use strict';
// Goals underground: the arrow leads to the cave's mouth before a target that
// lies inside a cave or mine, since a straight line to it ends on the ground
// above. Each case is a player report: the authored guide compiled with the
// real reference data, the last located goal before the target must be a
// `goto` at the mouth, and the step's tip must say the target is underground.
//
// Needs data/forever (forge data build); skips without it.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { DATA } = require('../tools/lib/paths');

const skip = needs('quests.json', 'npcs.json', 'objects.json');

const CASES = [
	{
		// Verium: the arrow sent him onto the hill above the Fargodeep Mine.
		guide: 'forever/alliance/human/01-elwynn-forest.guide',
		target: (g) => g.t === 'collect' && g.item === 981, // Bernice's Necklace, from Goldtooth
		mouth: { map: 1429, x: 39.5, y: 82.4 }, // players' reports (quests 87, 62) put the entrance near 39.5,82.4
		tip: /inside the Fargodeep Mine/,
	},
	{
		// Mightie: the Sapphires are in the tunnels to the Blackfathom Deeps portal, not on the strand.
		guide: 'forever/horde/07-ashenvale.guide',
		target: (g) => g.t === 'collect' && g.item === 16784, // Sapphire of Aku'Mai
		mouth: { map: 1440, x: 14.5, y: 14.2 }, // the client's Blackfathom Deeps entrance, the ruins' pit
		tip: /tunnels leading to the Blackfathom Deeps portal/,
	},
	...['dwarf', 'gnome'].map((race) => ({
		// Turesh: in Coldridge Valley the arrow pointed above ground, at Grik'nir inside the troll cave.
		guide: `forever/alliance/${race}/01-dun-morogh.guide`,
		target: (g) => g.t === 'collect' && g.item === 2004, // Grelin Whitebeard's Journal, from Grik'nir the Cold
		mouth: { map: 1426, x: 26.93, y: 80.03 }, // marked in game (PR #16)
		tip: /inside the troll cave/,
	})),
	{
		// Meta (#3996): the arrow led onto Dreadmaul Rock above Krom'Grul, who stands inside its caves.
		guide: 'forever/horde/50-60/01-un-goro-crater.guide',
		target: (g) => g.t === 'collect' && g.item === 11058, // Sha'ni's Nose-Ring, from Krom'Grul
		mouth: { map: 1428, x: 82.7, y: 38.9 }, // where the reporter went in, read with /polestar where
		tip: /caves and mine tunnels of Dreadmaul Rock/,
	},
	{
		// Onrevax (#392): the Whispering Elixir bottles are in the basement under Shadowvale's ruined house.
		guide: 'forever/horde/undead/01-tirisfal-glades.guide',
		target: (g) => g.t === 'collect' && g.item === 268801, // Bottle of Whispering Elixir
		mouth: { map: 1420, x: 12.9, y: 65.7 }, // players' notes on quest 95314 in Forever's quest data: "entrance to the basement at 12.9, 65.7"
		tip: /basement under the ruined house/,
	},
	{
		// The same basement: a Paladin's Faintly Glowing Bones drop from its Lurchers and Mystics.
		guide: 'forever/horde/undead/01-tirisfal-glades.guide',
		target: (g) => g.t === 'collect' && g.item === 286259, // Faintly Glowing Bone
		mouth: { map: 1420, x: 12.9, y: 65.7 }, // players' notes on quest 99152: "entrance is in a burned house at 13,65", "these NPCs can be found underground"
		tip: /basement under the ruined house/,
	},
	...[3940, 3941, 3942].map((npc) => ({
		// Bennistrov (#1336): Insane Druids' arrow led over the hill above The Dor'Danil Barrow Den, not into it.
		// (Optional since #1415's vWL4; the entrance step stays, as #1336 and #1341 promised.)
		guide: 'forever/alliance/06-wetlands.guide',
		target: (g) => g.t === 'kill' && g.quest === 1012 && g.npc === npc, // Taneel Darkwood, Uthil Mooncall, Mavoris Cloudsbreak
		mouth: { map: 1440, x: 75.95, y: 75.45 }, // players' recordings: where 2 people walked in and out of the barrow; the reporter stood there
		tip: /inside The Dor'Danil Barrow Den[^.]*go in at its mouth/,
	})),
	...[
		(g) => g.t === 'collect' && g.item === 3405, // Raven Claw Talisman, the first relic chest
		(g) => g.t === 'accept' && g.quest === 2541, // The Sleeping Druid, from Oben Rageclaw in its depths
	].map((target) => ({
		// #1336 sweep (Pynte, #583): the walking maps have no way into the Ban'ethil Barrow Den, so the arrow crossed the hill.
		guide: 'forever/alliance/nightelf/01-teldrassil.guide',
		target,
		mouth: { map: 1438, x: 44.3, y: 57.9 }, // players' recordings: where 18 people walked into the barrow
		tip: /sleeps in its depths, and the four relic chests sit in the lower rooms/,
	})),
	{
		// The same barrow in the Darnassus reputation guide's Dolanaar hub (#1336 sweep).
		guide: 'forever/reputation/darnassus.guide',
		target: (g) => g.t === 'collect' && g.item === 3405, // Raven Claw Talisman
		mouth: { map: 1438, x: 44.3, y: 57.9 },
		tip: /relics of Wakening lie in the Ban'ethil Barrow Den/,
	},
	{
		// #1506: the walking maps have no way into Algaz Station, Captain Rugelfuss's bunker at the tunnel post,
		// from anywhere in Loch Modan, so the arrow drew a straight line from the trogg site.
		guide: 'forever/alliance/03-loch-modan.guide',
		target: (g) => g.t === 'turnin' && g.quest === 86585, // Banner of the Fallen, to Captain Rugelfuss
		mouth: { map: 1432, x: 23.5, y: 75.6 }, // players' recordings: 16 people walked in at 23.33,75.75 -> 23.33,74.55
		tip: /inside the bunker at the tunnel post: go in by its door/,
	},
	{
		// Degen G. (#3642): the mine's mouth was only in the step before; past it, the arrow pointed straight at the
		// miners inside and left him on the hill over the tunnels (his report: about 20 yards above them). Darius
		// (#4238): the step's point then lay over the tunnel (28.5,55.0), and the arrow still left him on the hill; it
		// is the south-west mouth now, where players' recorded walks to the miners go in.
		guide: 'forever/horde/30-40/01-hillsbrad-foothills.guide',
		target: (g) => g.t === 'kill' && g.npc === 2269 && g.quest === 539, // Hillsbrad Miner, the mine step's first kill
		mouth: { map: 1424, x: 27.6, y: 59.6 }, // the mine's south-west mouth
		tip: /inside the Azurelode Mine, below the hill: go in at its mouth/,
	},
];

let data;
function compiled(guide) {
	data = data || loadData(DATA);
	const file = path.join(OFFICIAL_DIR, guide);
	const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], data);
	assert.equal(guides.length, 1, `${guide} compiles`);
	return guides[0];
}

for (const c of CASES) {
	test(`${c.guide}: the arrow reaches the target through the cave mouth at ${c.mouth.x},${c.mouth.y}`, { skip }, () => {
		const goals = compiled(c.guide).steps.flatMap((step) => step.goals.map((goal) => ({ step, goal })));
		const at = goals.findIndex(({ goal }) => c.target(goal));
		assert.ok(at > 0, 'the target goal is in the guide');
		// (Other work of the target's own step, done in the same basement after the mouth's goto, is
		// not a waypoint on the way in: the Shadowvale step's bottles before a Paladin's bones.)
		const before = goals.slice(0, at).reverse().find(({ step, goal }) => goal.map != null && goal.x != null && (step !== goals[at].step || goal.t === 'goto'));
		assert.ok(before, 'a located goal comes before the target');
		const { t, map, x, y } = before.goal;
		assert.deepEqual({ t, map, x, y }, { t: 'goto', ...c.mouth }, `the waypoint before "${goals[at].step.title}" is the mouth`);
		assert.match(goals[at].step.note || '', c.tip);
	});
}

// Fitz (#5818): The Swarm Grows pointed its Silithid Invader goal inside the Rustmaul hive. The arrow belongs at the
// entrance Fitz checked in game, from which the step's tip tells players to pull the Invaders one at a time.
test("forever/horde/30-40/02-thousand-needles.guide: Fitz's report: the Invader arrow points at the Rustmaul hive entrance (#5818)", { skip }, () => {
	const goals = compiled('forever/horde/30-40/02-thousand-needles.guide').steps.flatMap((step) => step.goals.map((goal) => ({ step, goal })));
	const found = goals.find(({ goal }) => goal.t === 'kill' && goal.quest === 1147 && goal.npc === 4131);
	assert.ok(found, 'the Silithid Invader goal is in the guide');
	assert.deepEqual(
		{ map: found.goal.map, x: found.goal.x, y: found.goal.y },
		{ map: 1441, x: 66.22, y: 86.18 },
		'the goal is the hive entrance Fitz checked in game',
	);
	assert.match(found.step.note || '', /pull the Invaders .* one at a time from the cave mouth/);
});

// Goals underground where the walking maps do join the cave or mine: the goal carries its floor's height, so the
// arrow's walk goes in through the mouth instead of ending on the hill over the target (heights.js: an objective's
// object or creature, or the objects its item comes out of; a collect's sources; a goto leading to a goal with one).
// Each case is a player report.
const FLOORS = [
	{
		// Pilsnerinn (#2126): the Filled Etched Phial is used on the Ancient Brazier deep in Splithoof Hold, and the
		// arrow went up the Great Lift to the hill over the cave instead of in at its mouth.
		guide: 'forever/horde/07-ashenvale.guide',
		target: (g) => g.t === 'use' && g.quest === 1197 && g.oi === 1,
		z: -70.5, // the Ancient Brazier's spawn (spawnz.json), the object the Cloven Hoof comes out of
	},
	{
		// Redrett (#1786): "Azurelode Mine" leads to the Hillsbrad Miners inside, not onto the hill over the tunnels:
		// past the mouth (#4238), the first miner's goal is on the tunnel's floor.
		guide: 'forever/horde/30-40/01-hillsbrad-foothills.guide',
		target: (g) => g.t === 'kill' && g.npc === 2269 && g.quest === 539,
		z: 7.1, // the nearest Hillsbrad Miner spawn's height (spawnz.json)
	},
	{
		// dloyd (#1945): the arrow led straight over the hill above the Vul'Gol Ogre Mound to Zzarc' Vul, below ground.
		guide: 'forever/alliance/07-thousand-needles.guide',
		target: (g) => g.t === 'collect' && g.item === 1968, // the Ogre's Monocle, from Zzarc' Vul
		z: 13.7, // Zzarc' Vul's spawn (spawnz.json)
	},
	...[
		[280502, 429], // the Relic of the Fang
		[280679, 439], // the Relic of the Claw
		[280680, 431], // the Relic of the Silent Shadow
	].map(([item, z]) => ({
		// ddos (#2005), Jaesais (#1919): the relics lie deep in the Stormrage Barrow Dens, and the arrow aimed at the hill
		// above them. Their objects have no spawn data: data/goal-heights.json's records, from players' recordings.
		guide: 'forever/class/druid/cat-form.guide',
		target: (g) => g.t === 'collect' && g.item === item && g.quest === 98342,
		z,
	})),
	{
		// Manafire Lightbound (#4390): the Mana Sieve is upstairs in Shen'dralas's temple, and the walk ended on the floor
		// below it. Its object has no spawn data: data/goal-heights.json's record, from players' recordings.
		guide: 'forever/40-50/shendralas.guide',
		target: (g) => g.t === 'collect' && g.item === 255662,
		z: 169,
	},
];

for (const c of FLOORS) {
	test(`${c.guide}: a goal underground carries its floor's height (${c.z})`, { skip }, () => {
		const goal = compiled(c.guide).steps.flatMap((step) => step.goals).find(c.target);
		assert.ok(goal, 'the target goal is in the guide');
		assert.equal(goal.z, c.z, JSON.stringify(goal));
	});
}

// Goals whose spawn spots lie off their spawns: each spot carries its floor's height (heights.js spotHeight), so the
// walk to the spot the arrow picks ends there, not on the ground above.
const SPOTS = [
	{
		// gidi_ (#4352): the Incendosaurs' camps are in the tunnels under Searing Gorge, their centres 19 to 26 yd from
		// the nearest spawn: each takes the nearest within its own radius.
		guide: 'forever/horde/40-50/04-tanaris.guide',
		target: (g) => g.t === 'kill' && g.npc === 9318,
		z: [136.1, 151.4, 166.3, 168.1],
	},
	{
		// gidi_ (#4363): Harbinger Balthazad walks round the Undercity's Trade Quarter; his spots take his one spawn's
		// height, not the ruins' above, and his point the floor players stand on there (a goal-heights.json record: the
		// spawn's -57.1 falls between the point's two floors, -62 and -52).
		guide: 'forever/horde/50-60/01-un-goro-crater.guide',
		target: (g) => g.t === 'accept' && g.npc === 10879,
		z: [-57.1, -57.1, -57.1],
		point: -62,
	},
];

for (const c of SPOTS) {
	test(`${c.guide}: every spawn spot of the goal carries its floor's height (${c.z.join(', ')})`, { skip }, () => {
		const goal = compiled(c.guide).steps.flatMap((step) => step.goals).find(c.target);
		assert.ok(goal, 'the target goal is in the guide');
		assert.deepEqual((goal.spots || []).map((s) => s.z), c.z, JSON.stringify(goal.spots));
		if (c.point !== undefined) assert.equal(goal.z, c.point, JSON.stringify(goal));
	});
}

// Redrett (#1782) had the Rod of Helcular used at the Flames of Azel and Veraz, in the Foothill Caverns under Darrow
// Hill, with each flame's floor height. Since the 0.4.0 level tidy Helcular's Revenge part 2 (553) is left out of the
// Horde route (#1925: its last flame stands among yetis 32-34 and its end inside Southshore), so no goal there needs
// a height any more.
test("forever/horde/30-40/01-hillsbrad-foothills.guide: Helcular's flames are no longer a goal (#1925)", { skip }, () => {
	const goals = compiled('forever/horde/30-40/01-hillsbrad-foothills.guide').steps.flatMap((step) => step.goals);
	assert.ok(!goals.some((g) => g.quest === 553), "no Helcular's Revenge goal");
});
