'use strict';
// Player-reported guide fixes for Alliance 1-30 leveling guides.
// Shared helpers: tests/helpers/guides-reported.js.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./helpers/data');
const { compileSources, OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { loadData } = require('../tools/lib/dsl/data');
const { loadCorrections } = require('../tools/lib/data/corrections');
const { DATA } = require('../tools/lib/paths');
const { runAddon } = require('./helpers/lua');
const { writeTestPack } = require('./helpers/dsl');
const { buildSimPack, playGuide, SIMULATE } = require('../tools/lib/playtest');
const { makeProjector, dist } = require('../tools/lib/route/geo');
const {
	skip,
	DUN_MOROGHS,
	DWARF_DUN_MOROGH,
	TELDRASSIL,
	ELWYNN,
	ASHENVALE,
	compiled,
	goals,
	allGuides,
	at,
	is,
	levelFrom,
	working,
	located,
	everyone,
	dungeonOnly,
	forClass,
	yards,
	engineRun,
	questGoalStatus,
	stepView,
	WESTFALL,
	REDRIDGE,
	HILLSBRAD_HORDE,
	SILVERPINE,
	DARKSHORE,
	DARKSHORE_RETURN,
	LOCH_MODAN,
	darkshoreBoth,
	THOUSAND_NEEDLES,
	WETLANDS,
	collects,
	headers,
	close,
	forRaceOf,
	chainFrom,
	forAllOnly,
	routes,
	where,
	stepTips,
	PLACES,
	required,
	stepsHolding,
	notesOf,
	refData,
} = require('./helpers/guides-reported');

// doctor-house's report (#1509): "Route has you walk into the Tower of Azora for no reason". Loch Modan's walk east
// through Elwynn to Redridge pointed at 65.2,69.7, Theocritus's spot inside the tower, ~90 yd north of the road.
// The point is on the road below it (the walking route passes 65.8,74.0), in Elwynn.
test('forever/alliance/03-loch-modan.guide: the road east to Redridge points at the road, not into the Tower of Azora (#1509)', { skip }, () => {
	const list = goals('forever/alliance/03-loch-modan.guide');
	const { goal } = list.find(({ goal }) => goal.t === 'goto' && goal.text === 'The road east to Redridge');
	assert.equal(goal.map, 1429, 'in Elwynn Forest');
	assert.ok(Math.hypot(goal.x - 65.2, goal.y - 69.7) > 3, `not at the tower (${goal.x},${goal.y})`);
	assert.ok(Math.hypot(goal.x - 65.8, goal.y - 74.0) < 0.5, `on the road (${goal.x},${goal.y})`);
});


// --- The starting glens: one delivery quest no longer sends you off and back.

test(`${TELDRASSIL}: Dolanaar Delivery is taken from Porthannius after the Shadowglen quests, on the way out to Dolanaar`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const take = at(list, 'accept 2159 (Dolanaar Delivery)', is('accept', 2159));
	// Shadowglen's last turn-ins: Crown of the Earth at Tenaron, Iverron's Antidote.
	for (const q of [921, 3522, 917, 457, 456]) assert.ok(at(list, `turnin ${q}`, is('turnin', q)) < take, `turnin ${q} comes before the delivery`);
	const keldamyr = list[at(list, 'turnin 2159', is('turnin', 2159))].goal;
	const tenaron = list[at(list, 'turnin 921', is('turnin', 921))].goal;
	const porthannius = list[take].goal;
	// Porthannius stands between the tree and Dolanaar, and the next stop is Dolanaar.
	assert.ok(yards(porthannius, keldamyr) < yards(tenaron, keldamyr), 'Porthannius is on the way down to Dolanaar');
	const next = list.slice(take + 1).filter(located).find(everyone);
	assert.ok(yards(next.goal, keldamyr) < yards(next.goal, tenaron), `the next stop (${next.goal.t} ${next.goal.quest}) is in Dolanaar`);
});


// --- Timed-quest sweep (2026-11-08): Iverron's Antidote (3522) lasts five minutes. It was taken from Dirania at the foot of
// Aldrassil before Tenaron's turn-in at the top, the moonwell and the climb back to Tenaron; players' recordings show 2 timer
// fails and 4 abandons among 24 characters. It is taken on the way down after Crown of the Earth (921), in the hand-in's step.
test(`${TELDRASSIL}: Iverron's Antidote is taken after the last Tenaron visit and carried straight to Iverron`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const take = at(list, 'accept 3522 (Iverron\'s Antidote)', is('accept', 3522));
	const hand = at(list, 'turnin 3522', is('turnin', 3522));
	assert.ok(at(list, 'turnin 921 (Crown of the Earth)', is('turnin', 921)) < take, 'the antidote is taken after the last climb to Tenaron');
	assert.equal(list[take].s, list[hand].s, 'taken in the step that hands it in');
	assert.deepEqual(list.slice(take + 1, hand).map(({ goal }) => `${goal.t} ${goal.quest}`), [], 'nothing between the accept and the hand-in');
	// Final route review 0.3.6: the moonwell step before Tenaron no longer meets Iverron, and its title says so.
	const phial = fs.readFileSync(path.join(OFFICIAL_DIR, TELDRASSIL), 'utf8').split(/\n(?=step )/).find((s) => /use 5185 /.test(s));
	assert.ok(!/^step .*Iverron/.test(phial), `the moonwell step's title doesn't name Iverron (${phial.split('\n')[0]})`);
});


test(`${TELDRASSIL}: Pynte's report (#647): Teldrassil is taken from the Oracle Tree Bark on The Oracle Tree's turn-in and handed to Fandral with Crown of the Earth`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const bark = at(list, 'turnin 98398 (The Oracle Tree)', is('turnin', 98398));
	const take = at(list, 'accept 940 (Teldrassil)', is('accept', 940));
	assert.equal(take, bark + 1, 'taken straight after The Oracle Tree is handed in');
	assert.ok(everyone(list[take]), 'for every class');
	assert.ok(yards(list[take].goal, list[bark].goal) < 5, 'at the same Oracle Tree Bark, not back at Arynia');
	const fandral = at(list, 'turnin 935 (Crown of the Earth)', is('turnin', 935));
	const hand = at(list, 'turnin 940 (Teldrassil)', is('turnin', 940));
	assert.equal(list[hand].step, list[fandral].step, 'handed in on the Darnassus visit that already goes to Fandral');
	assert.ok(yards(list[hand].goal, list[fandral].goal) < 5, 'to Fandral himself');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: Supplies to Tannok is taken from Hands Springsprocket at the tunnel, leaving Coldridge Valley`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const take = at(list, 'accept 2160 (Supplies to Tannok)', is('accept', 2160));
	// After the valley's last quests (Bring Back the Mug at Nori, the journal at Grelin).
	for (const q of [3365, 218, 170, 183]) assert.ok(at(list, `turnin ${q}`, is('turnin', q)) < take, `turnin ${q} comes before Supplies to Tannok`);
	// Beside Mountaineer Thalos at the tunnel's mouth.
	const thalos = list[at(list, 'turnin 282 (Mountaineer Thalos)', is('turnin', 282))].goal;
	assert.ok(yards(list[take].goal, thalos) < 40, 'Hands Springsprocket is taken at the tunnel, beside Thalos');
	const before = list.slice(0, take).reverse().filter(located).find(everyone);
	assert.ok(yards(before.goal, thalos) < 40, 'the stop before it is at the tunnel too');
});


// --- Coldridge Valley (thmastin, PR #16): the valley is never walked back to.

for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Grik'nir comes after Anvilmar, and the journal and Nori's mug are handed in on one camp visit`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const griknir = at(list, "Grelin Whitebeard's Journal (Grik'nir)", (g) => g.t === 'collect' && g.item === 2004);
	assert.ok(at(list, 'turnin 3364 (Scalding Mornbrew Delivery, Anvilmar)', is('turnin', 3364)) < griknir, 'Anvilmar comes before Grik\'nir');
	const journal = at(list, 'turnin 218 (The Stolen Journal)', is('turnin', 218));
	const mug = at(list, 'turnin 3365 (Bring Back the Mug)', is('turnin', 3365));
	assert.ok(griknir < journal && griknir < mug, 'both are handed in after Grik\'nir');
	assert.equal(list[journal].step, list[mug].step, 'the journal and the mug are handed in on one visit to Grelin\'s camp');
	// Grund and Gozwin is done in the valley, not on a return after Rumbleshot. Since the level tidy (0.4.0) it
	// comes after the troll cave (its Snow Leopard Prowler is level 6), from Anvilmar on the way to the tunnel.
	assert.ok(at(list, 'turnin 97277 (Grund and Gozwin)', is('turnin', 97277)) < at(list, 'turnin 282 (Thalos)', is('turnin', 282)), 'Grund and Gozwin is handed in before the tunnel out of the valley');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: The Adventurer is taken from Thalos at the tunnel and turned in at Eric before The Great Outdoors`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const take = at(list, 'accept 96628 (The Adventurer)', is('accept', 96628));
	const thalos = at(list, 'turnin 282 (Senir\'s Observations, Thalos)', is('turnin', 282));
	assert.equal(list[take].step, list[thalos].step, 'taken at the tunnel, on the way out of the valley');
	const give = at(list, 'turnin 96628 (The Adventurer)', is('turnin', 96628));
	assert.equal(list[give].goal.npcName, 'Eric Brighthammer', 'turned in at Eric');
	assert.ok(give < at(list, 'accept 96608 (The Great Outdoors)', is('accept', 96608)), 'before The Great Outdoors, which it leads to');
});


// --- Kharanos to Brewnall (thmastin, recorded runs): no NPC is walked away from and back to.

const LETTERS = [3106, 3112, 3107, 3108, 3109, 3113, 3110, 98574, 98581, 3114, 3115];


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Sten's quests and the class letter are taken before Balir, then Anvilmar is entered once`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const balir = at(list, 'accept 170 (A New Threat, Balir)', is('accept', 170));
	assert.ok(at(list, 'accept 233 (Coldridge Valley Mail Delivery, Sten)', is('accept', 233)) < balir, 'the mail delivery before Balir');
	// The race's own letters (Forever's race mask: Dwarf 4, Gnome 64).
	const mask = DUN_MOROGH === DWARF_DUN_MOROGH ? 4 : 64;
	for (const q of LETTERS.filter((q) => refData().quests[q].races & mask)) {
		const take = at(list, `accept ${q} (class letter)`, is('accept', q));
		const give = at(list, `turnin ${q} (class letter)`, is('turnin', q));
		assert.ok(take < balir && balir < give, `letter ${q}: taken from Sten before Balir, handed in inside after him`);
		assert.equal(list[take].step, list[balir].step, `letter ${q} on the same visit`);
	}
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Bring Back the Mug is taken from Durnan with the Mornbrew, before Felix`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const mornbrew = at(list, 'turnin 3364 (Scalding Mornbrew Delivery)', is('turnin', 3364));
	assert.equal(at(list, 'accept 3365 (Bring Back the Mug)', is('accept', 3365)), mornbrew + 1, 'Durnan\'s follow-up right after the Mornbrew');
	assert.ok(mornbrew < at(list, 'turnin 3361 (A Refugee\'s Quandary, Felix)', is('turnin', 3361)), 'Felix after Durnan, at the door');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Kharanos is done outside first (Eric before Tharek), then the distillery, training last`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const eric = at(list, 'turnin 96628 (The Adventurer, Eric)', is('turnin', 96628));
	const tharek = at(list, 'accept 400 (Tools for Steelgrill, Tharek)', is('accept', 400));
	const tannok = at(list, 'turnin 2160 (Supplies to Tannok)', is('turnin', 2160));
	assert.ok(eric < tharek && tharek < tannok, 'Eric\'s campfire, then Tharek\'s forge, then inside');
	const inside = list.filter(({ step }) => step === list[tannok].step);
	assert.equal(inside[inside.length - 1].goal.t, 'train', 'class training is the last goal of the distillery visit');
	// The bind is made on a Kharanos visit (the first or the return), for the arrow's hearth back to it.
	const bind = at(list, 'sethome (the Thunderbrew Distillery)', (g) => g.t === 'sethome');
	assert.ok(located(list[bind]), 'the bind leads to the innkeeper');
	assert.ok(tannok < bind, 'bound in Kharanos');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Camping 101: Cooking waits for the return to Kharanos, the lesson before the turn-in`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const lesson = at(list, 'train Cooking', (g) => g.t === 'train' && g.skillLine === 185);
	const camping = at(list, 'turnin 96629 (Camping 101: Cooking)', is('turnin', 96629));
	assert.ok(lesson < camping, 'Gremlock teaches Cooking before taking the quest');
	assert.ok(at(list, 'Crag Boar Rib', (g) => g.t === 'collect' && g.item === 2886) < lesson, 'on the return with the ribs, not on arrival');
	assert.equal(list[camping].step, list[at(list, 'turnin 384 (Beer Basted Boar Ribs)', is('turnin', 384))].step, 'on the same visit as the ribs');
});


// --- Flow audit (2026-11-07): Dun Morogh's quarry was stopped at up to six
// times (each of Those Blasted Troggs!, the powder keg, the powder, the smith's
// hides and The Public Servant handed in on a stop of its own), with the
// Bonesnappers listed along the way though they share the quarry with the
// Skullthumpers; Kharanos was entered four times in a row for Senir, the malt,
// Tognus, the malt again and the cooking lesson; Razzle's cogs were listed along
// the whole walk west and twice more. Now the quarry troggs are one step,
// Foreman Stonebrow, Senator Mehr and Thesten take their quests on the first
// return before Helm's Bed Lake, Kharanos is one stop with one malt, and the
// cogs are collected with the Leper Gnomes.
for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: flow audit: the quarry troggs in one step and handed in on the first return, Kharanos once, no along lists for the cogs or the Bonesnappers`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const skull = at(list, 'kill 1115 (Skullthumpers)', (g) => g.t === 'kill' && g.quest === 432);
	const bone = at(list, 'kill 1117 (Bonesnappers)', (g) => g.t === 'kill' && g.quest === 433);
	assert.equal(list[bone].step, list[skull].step, 'the Bonesnappers with the Skullthumpers');
	const t432 = at(list, 'turnin 432', is('turnin', 432));
	assert.equal(list[at(list, 'turnin 433', is('turnin', 433))].step, list[t432].step, 'Stonebrow and Mehr on one stop');
	assert.ok(t432 < at(list, 'the Stolen Blasting Powder', (g) => g.t === 'collect' && g.item === 267415), 'before the powder');
	assert.ok(t432 < at(list, 'kill 6123 (Dark Iron Spies)', (g) => g.t === 'kill' && g.quest === 96390), 'before the spies');
	assert.equal(list.filter(({ goal }) => goal.t === 'buy' && goal.item === 2894).length, 1, 'one Rhapsody Malt');
	const senir = at(list, 'turnin 98323', is('turnin', 98323));
	assert.equal(list[senir].step, list[at(list, 'accept 287', is('accept', 287))].step, 'Senir once: Secure the Mountain in, Frostmane Hold out');
	const { steps } = compiled(DUN_MOROGH);
	assert.deepEqual(steps.filter((st) => st.along && st.goals.some((g) => [412, 433].includes(g.quest))).map((st) => st.title), [], 'no along list for the cogs or the Bonesnappers');
	assert.equal(list.filter(({ goal }) => goal.t === 'collect' && goal.item === 3083).length, 1, 'the cogs listed once');
});


// Dwarf Hunters (0.4.0 audit): Taming the Beast (6064) is taken on the walk back to Grif Wildheart after Misty Pine,
// where the Hunter is past level 10, not at the Kharanos east stop, where the guide made them wait for level 10.
test(`${DWARF_DUN_MOROGH}: a Hunter takes Taming the Beast on the return to Kharanos, with no wait for level 10 on the way east`, { skip }, () => {
	const list = goals(DWARF_DUN_MOROGH);
	const take = at(list, 'accept 6064', is('accept', 6064));
	assert.equal(list[take].s, list[at(list, 'kill 1126 (tame)', (g) => g.t === 'kill' && g.quest === 6064)].s, 'taken on the Taming the Beast step');
	assert.ok(take > at(list, 'turnin 99161 (Father Gavin)', is('turnin', 99161)), 'after Misty Pine Refuge');
	const kharanos = list[at(list, 'turnin 412 (Razzle)', is('turnin', 412))].step;
	assert.ok(!kharanos.goals.some((g) => g.t === 'level' && /HUNTER|Hunter/.test(JSON.stringify(g.only || {}))), 'no level gate for Hunters on the Kharanos east stop');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: The Reports is taken from Senir with Frostmane Hold and handed to the senator on the way to the tram`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const accept = at(list, 'accept 291 (The Reports)', is('accept', 291));
	assert.equal(accept, at(list, 'turnin 287 (Frostmane Hold)', is('turnin', 287)) + 1, 'taken right after Frostmane Hold is handed in');
	const turnin = at(list, 'turnin 291 (Senator Barin Redstone)', is('turnin', 291));
	assert.ok(turnin > accept, 'handed in later');
	// Final route review (2026-11-08): Ironforge is one round of the city, so the senator is a stop of that round,
	// in Ironforge before the tram, not a step of its own after it.
	const tram = at(list, 'goto Deeprun Tram', (g) => g.t === 'goto' && g.text === 'Deeprun Tram');
	assert.ok(turnin < tram, 'handed in before the tram');
	assert.equal(list[turnin].goal.map, 1455, 'in Ironforge');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: kills on the way are counted on the way and finished after`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	for (const [quest, npc, along, name] of [
		// A Favor for Evershine's bears were also counted on the walk to Frostmane Hold; since the level tidy (0.4.0)
		// the Hold comes after Brewnall's second visit, and the bears are a step of their own on the first.
		[99160, 276003, (g) => g.t === 'collect' && g.quest === 99162, "Rime's Wrath's elementals, with Treacherous Cold's rifles"],
	]) {
		const kills = list.filter(({ goal }) => (goal.t === 'kill' || goal.t === 'collect') && goal.quest === quest && goal.npc === npc);
		const early = kills.find(({ goal }) => goal.optional);
		assert.ok(early, `${name}: an optional kill goal`);
		// Counted on the way: in that step, or in an `along` list open through it (from before it to its label after it).
		const there = at(list, name, along);
		const until = early.step.along && list.findIndex(({ step }) => step.label === early.step.along);
		assert.ok(early.step === list[there].step || (early.step.along && list.indexOf(early) < there && until > there), `${name}: in that step, or listed along the way through it`);
		const later = kills.find(({ goal }) => !goal.optional);
		assert.ok(later && later.step !== early.step && !later.step.along && list.indexOf(later) > list.indexOf(early), `${name}: a required kill goal in a later step finishes it`);
	}
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Ammo for Rumbleshot is taken beside Beldin and handed in before the walk back to Kharanos`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	assert.equal(at(list, 'accept 5541 (Loslor Rudge)', is('accept', 5541)), at(list, 'turnin 400 (Beldin)', is('turnin', 400)) + 1, 'Loslor right after Beldin');
	assert.ok(at(list, 'turnin 5541 (Hegnar Rumbleshot)', is('turnin', 5541)) < at(list, 'turnin 98321 (Tognus Flintfire)', is('turnin', 98321)), 'Hegnar before the walk back to Kharanos');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Gretchen comes first and the Grizzled Den is walked once for the shipments and Cornelius`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const shipments = at(list, "Flintfire's Shipment", (g) => g.t === 'collect' && g.item === 280413);
	assert.ok(at(list, 'accept 98319 (Secure the Mountain, Gretchen)', is('accept', 98319)) < shipments, 'Gretchen before the den');
	assert.equal(list[at(list, 'complete 98319 (Cornelius)', is('complete', 98319))].step, list[shipments].step, 'Cornelius on the same trip');
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: at Brewnall Gretta's dock comes first, and the village before Frostmane Hold`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const rejold = at(list, 'turnin 318 (Evershine, Rejold)', is('turnin', 318));
	const village = list.filter(({ step }) => step === list[rejold].step);
	assert.deepEqual([village[0].goal.t, village[0].goal.quest], ['accept', 98326], 'Gretta\'s Frosthowl first');
	assert.ok(at(list, 'accept 319 (A Favor for Evershine)', is('accept', 319)) < at(list, 'Frostmane Headhunter', (g) => g.t === 'kill' && g.target === 'Frostmane Headhunter'), 'Evershine\'s animals are in the log on the way to the Hold');
});


// --- Darkshore (Wogi): a Human at 20 was sent to grey quests.

// Darkshore and the guides after it, played by the Engine for a level-`level`
// Human with "Skip grey quests" on: the accepts it leaves out as grey
// (`skipped`), and each grey accept it keeps with the quest it says it opens
// and that line (`kept`).
function greyInDarkshore(level) {
	const files = ['03-darkshore', '03-loch-modan', '03-darkshore-return', '04-redridge-mountains', '05-duskwood', '06-ashenvale', '07-thousand-needles']
		.map((n) => path.join(OFFICIAL_DIR, 'forever/alliance', `${n}.guide`));
	const { guides } = compileSources(files.map((file) => ({ file, text: fs.readFileSync(file, 'utf8') })), refData());
	const { dir, scripts } = writeTestPack(guides, refData());
	try {
		const loads = scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `local w = stub.world
				w.race, w.raceName, w.faction, w.class, w.className = "Human", "Human", "Alliance", "WARRIOR", "Warrior"
				w.level = ${level}`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
			saved: { Polestar: 'PolestarDB = { schema = 1, settings = { behavior = { skipGrey = true, autoSelectGuide = false } } }' },
			script: `do local ns = {}
				${loads}
				end
				stub.login(); stub.advance(0.5)
				local E = Polestar.Engine
				E.SetGuide("forever/alliance/03-darkshore")
				local skipped, kept = {}, {}
				for i = 1, #E.GetGuide().steps do
					for _, g in ipairs(E.GetStepView(i).goals) do
						if g.skippedGrey then skipped[#skipped + 1] = g.quest end
						if g.keptGrey then kept[tostring(g.quest)] = { g.keptGrey, g.keptGreyText } end
					end
				end
				emit({ skipped = skipped, kept = kept })`,
		});
		// An empty Lua table comes back as {}.
		const { skipped, kept } = emitted[0];
		return { skipped: Object.values(skipped), kept };
	} finally {
		fs.rmSync(dir, { recursive: true, force: true });
	}
}


test('forever/alliance/03-darkshore.guide: Wogi\'s report: with Skip grey quests on, a Human at 20 leaves out the grey quests, keeps the Buzzbox chain, and one on the route\'s level keeps them all', { skip }, () => {
	// At 20, quests of level 13 and below are grey. Buzzbox 827 (983, level
	// 10) and Buzzbox 411 (1001, 12) open Buzzbox 323 and 525, the first
	// Washed Ashore (3524, 13) the second, and the two grey beached remains
	// (4722, 4723) Holy Diver: they stay.
	assert.deepEqual(greyInDarkshore(20).skipped.sort((a, b) => a - b), [953, 954, 955, 956, 957, 958, 98025]);
	// The simulator's Human reaches Darkshore at 16 to 18: Buzzbox 827 is
	// already grey then, and stays for its chain.
	assert.deepEqual(greyInDarkshore(17).skipped, []);
});


test('forever/alliance/03-darkshore.guide: XooVe\'s report (#216): a grey quest Skip grey quests keeps says which quest it opens', { skip }, () => {
	// At 20 Buzzbox 323 (1002, level 14) is the nearest quest still worth
	// doing that 827 and 411 lead to; at 22 only Buzzbox 525 (1003, 16) is.
	const at20 = greyInDarkshore(20).kept;
	assert.deepEqual(at20['983'], [1002, 'Grey, kept: opens “Buzzbox 323”']);
	assert.deepEqual(at20['1001'], [1002, 'Grey, kept: opens “Buzzbox 323”']);
	const at22 = greyInDarkshore(22).kept;
	assert.deepEqual(at22['983'], [1003, 'Grey, kept: opens “Buzzbox 525”']);
	// At 23 the whole chain is grey and left out: nothing kept says so.
	const at23 = greyInDarkshore(23);
	assert.equal(at23.kept['983'], undefined);
	assert.ok(at23.skipped.includes(983));
});


// Recipe of the Kaldorei (4161) is offered to cooks only (QuestieDB's Forever
// store: Cooking 1): Teldrassil teaches Cooking at Zarrin's door first.
test(`${TELDRASSIL}: Recipe of the Kaldorei is taken after the guide teaches Cooking`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const take = at(list, 'accept 4161', is('accept', 4161));
	assert.equal(list[take].goal.profName, 'Cooking', '4161 needs Cooking');
	assert.ok(at(list, 'turnin 96634 (Camping 101: Cooking)', is('turnin', 96634)) < take, '4161 after the cooking lesson');
	assert.ok(at(list, 'train Cooking', (g) => g.t === 'train' && g.skillLine === 185) < take, '4161 after training Cooking');
});


// --- Dun Morogh (thmastin): Beer Basted Boar Ribs (384) is for everyone.

// Ragnar Thunderbrew offers it to a Dwarf Paladin without Cooking (Camping
// 101: Cooking still in the log). QuestieDB's Forever store lists no skill for
// it; only pfQuest's Classic data lists Cooking, which does not gate.
for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: thmastin's report: Beer Basted Boar Ribs is offered without Cooking, on arrival in Kharanos`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const ribs = list.filter(({ goal }) => goal.quest === 384);
	assert.deepEqual(ribs.map(({ goal }) => [goal.t, goal.profLine]), [
		['accept', undefined],
		['collect', undefined],
		['turnin', undefined],
	]);
	const take = at(list, 'accept 384', is('accept', 384));
	assert.ok(take < at(list, 'turnin 96629 (Camping 101: Cooking)', is('turnin', 96629)), '384 is taken before the cooking lesson');
	// A Dwarf Paladin; Gnomes have no Paladins, so a Gnome Warrior.
	const who = DUN_MOROGH === DWARF_DUN_MOROGH
		? { race: 'Dwarf', raceName: 'Dwarf', faction: 'Alliance', cls: 'PALADIN', className: 'Paladin', level: 6 }
		: { race: 'Gnome', raceName: 'Gnome', faction: 'Alliance', cls: 'WARRIOR', className: 'Warrior', level: 6 };
	const status = questGoalStatus(DUN_MOROGH, 384, who);
	assert.equal(status.length, 3);
	assert.ok(status.every((s) => !s.endsWith(' na')), `a ${who.race} without Cooking sees 384: ${status.join(', ')}`);
});


// Floki's report (#1523): from the Greenwarden's Grove the step back to Captain Stoutfist said "Back west along the road",
// about 1.9 km, though the guide binds the Hearthstone at Menethil's Deepwater Tavern and never uses it before. The arrow
// takes the Hearthstone when it saves the walk; the tip now says so too. Sweep (long walks back to the town of the
// guide's own unused bind, Alliance 12-30): 06-ashenvale's walk from Ironbeard's Tomb to Menethil and 05-duskwood's walk
// from Sven's camp to Darkshire (bound on 04's first Darkshire stop).
test(`${WETLANDS}: Floki's report (#1523): long walks back to the bind's town say to hearth`, { skip }, () => {
	for (const [guide, home, quest, says] of [
		[WETLANDS, WETLANDS, 464, /^Hearth back to Menethil Harbor/],
		[ASHENVALE, ASHENVALE, 306, /^Hearth back to Menethil Harbor/],
		['forever/alliance/05-duskwood.guide', REDRIDGE, 262, /^Hearth back to Darkshire/],
	]) {
		const list = goals(guide);
		const hand = at(list, `${guide}: turnin ${quest}`, is('turnin', quest));
		assert.ok(goals(home).some(({ goal }) => goal.t === 'sethome'), `${home} binds the Hearthstone`);
		assert.ok(!list.slice(0, hand).some(({ goal }) => goal.t === 'hearth'), `${guide}: the Hearthstone is not used before`);
		assert.match(list[hand].step.note || '', says, `${guide}: the step says to hearth back`);
	}
});


// Bennistrov (#1354): a Night Elf Druid at 30 had skipped Captain Stoutfist's A Friend of the Family (98190). At
// Stormwind Keep the turn-in read "You skipped this quest", but the guide still sent them to Bolvar for his A
// Friend of the Family (98191), which he offers only once 98190 is handed in to him: the data had no
// prerequisite (correction 98191, from the follow-up sweep of players' recordings).
test(`${WETLANDS}: Bennistrov's report (#1354): Bolvar's A Friend of the Family goes with the skipped one before it`, { skip }, () => {
	const druid = { race: 'NightElf', raceName: 'Night Elf', faction: 'Alliance', cls: 'DRUID', className: 'Druid', level: 30 };
	const skipped = questGoalStatus(WETLANDS, 98191, druid, { after: 'E.SkipQuest(98190)' });
	assert.ok(skipped.length >= 2, `98191's goals: ${skipped.join(', ')}`);
	assert.ok(skipped.every((s) => / (skipped|na)$/.test(s)), `with 98190 skipped, 98191 is not open: ${skipped.join(', ')}`);
	const done = questGoalStatus(WETLANDS, 98191, druid, { skills: 'w.complete({ 98190 })' });
	assert.ok(done.every((s) => !/ (skipped|na)$/.test(s)), `with 98190 handed in, 98191 is open: ${done.join(', ')}`);
	const list = goals(WETLANDS);
	assert.deepEqual(list[at(list, 'accept 98191', is('accept', 98191))].goal.pre, [98190], 'Bolvar\'s A Friend of the Family needs Captain Stoutfist\'s');
});


// The offer audit: A Warrior's Training (1638) is open to every Alliance
// warrior, but it shares an exclusive group with Muren Stormpike, Elanaria and
// the Defensive Stance chains' first quests, and it only leads to Harry
// Burlguard, who gives Bartleby the Drunk (1639) without it (players'
// recordings: a Human and a Night Elf took 1639 straight from Harry). So the
// Dwarf, Gnome and Human warrior steps never hold Bartleby behind it, and tell
// the player to go straight to Harry if Ilsa Corbin doesn't offer it.
test('Offer audit: Bartleby the Drunk never waits on A Warrior\'s Training, and the step says to go to Harry if Ilsa doesn\'t offer it', { skip }, () => {
	for (const guide of [...DUN_MOROGHS, WESTFALL]) {
		const list = goals(guide);
		const take = at(list, `${guide}: accept 1638`, is('accept', 1638));
		const bartleby = at(list, `${guide}: accept 1639`, is('accept', 1639));
		assert.ok(!(list[bartleby].goal.pre || []).includes(1638), `${guide}: accept 1639 needs nothing before it`);
		assert.equal(list[bartleby].goal.npc, 6089, `${guide}: Bartleby the Drunk comes from Harry Burlguard`);
		assert.match(list[take].step.note || '', /If Ilsa doesn't offer A Warrior's Training, go straight to Harry/, `${guide}: the step says what to do if Ilsa doesn't offer it`);
		// Westfall's Warrior step rides the Thor flight's Old Town stop (Alliance 12-30 bracket review 0.3.6): it says where
		// Ilsa and Harry stand from Osric's shop.
		assert.match(list[take].step.note || '', guide === WESTFALL ? /near Osric's shop/ : /the tram from Ironforge arrives in the Dwarven District/, `${guide}: the step keeps its own travel line`);
	}
	// A build writes the guide-fixes record's tip over every Alliance warrior's step: it must carry the
	// Dwarf and Gnome tram line and Westfall's Old Town line (Humans land there for Osric on Thor's flight since
	// 0.3.6), so a rebuild loses neither hand fix; Westfall's step is the record's tip word for word.
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	const tips = fixes.filter((r) => r.at && r.at.quest === 1638 && r.at.goal === 'accept' && r.tip).map((r) => r.tip);
	assert.equal(tips.length, 1, 'one tip record for the Defensive Stance step');
	for (const want of [/the tram from Ironforge arrives in the Dwarven District/, /near Osric's shop/, /go straight to Harry/]) assert.match(tips[0], want);
	const west = goals(WESTFALL);
	assert.equal(west[at(west, 'accept 1638', is('accept', 1638))].step.note, tips[0], 'Westfall\'s step carries the record\'s tip');
});


// Onrevax (#820) and bob (#823): the Applejack Still (91736) never enters the
// quest log: clicking it with four Shiny Red Apples hands it in on the spot
// and gives the Thunder Applejack, which Sergeant De Vries needs for An Apple
// Treat. The still comes once, after Homer Stonefield sells the apples, and no
// step waits on `when onquest 91736`, which never holds. GrosGorey (#2312)
// saw While Here offer An Apple Treat before collecting the Applejack: neither
// quest has an accept window, so both must be direct hand-ins. twisted (#2561,
// 0.4.0) stood beside De Vries on a hand-in he never offered: the Applejack
// was not in the bags (players' recordings: the still skipped, the Applejack
// drunk, the guide placed past the still). The hand-in is a step of its own,
// shown only while the Applejack is in the bags, and the still's step only
// with four apples and An Apple Treat still to do.
test(`${ELWYNN}: Applejack reports (#820, #823, #2312, #2561): direct hand-ins after the Stonefield apples, with no early accept`, { skip }, () => {
	const { steps } = compiled(ELWYNN);
	const has = (st, pred) => st.goals.some(pred);
	const still = steps.map((st, i) => [st, i]).filter(([st]) => has(st, (g) => g.quest === 91736));
	assert.equal(still.length, 1, 'one step for the still');
	const [step, at] = still[0];
	assert.ok(has(step, is('turnin', 91736)) && has(step, (g) => g.t === 'collect' && g.item === 247824), 'the still hands in and gives the Applejack in that step');
	for (const quest of [91736, 91738]) {
		const mine = steps.flatMap((st) => st.goals).filter((g) => g.quest === quest);
		assert.equal(mine.length, 1, `${quest}: one hand-in, with no accept or tracked objective`);
		assert.ok(mine[0].t === 'turnin' && mine[0].direct, `${quest}: handed in without entering the quest log`);
		for (const st of steps) assert.ok(!(st.when || []).some((p) => ['onquest', 'complete'].includes(p.k) && [].concat(p.q).includes(quest)), `${quest}: no condition waits on the quest log`);
	}
	const apples = steps.findIndex((st) => has(st, (g) => g.t === 'buy' && g.item === 4536));
	const deVries = steps.findIndex((st) => has(st, is('turnin', 91738)));
	assert.ok(steps.findIndex((st) => has(st, is('turnin', 87))) <= apples && apples < at && at < deVries, 'Stonefield apples, the still, then De Vries');
	const gate = (st) => st.when || [];
	const holds = (st, item, n) => gate(st).some((p) => p.k === 'has' && !p.neg && p.item === item && (p.n || 1) === n);
	assert.ok(holds(step, 4536, 4), 'the still shows only with four Shiny Red Apples in the bags');
	assert.ok(gate(step).some((p) => p.k === 'turnedin' && p.neg && [].concat(p.q).includes(91738)), 'and only while An Apple Treat is still to do');
	const dv = steps[deVries];
	assert.ok(holds(dv, 247824, 1), "De Vries' step shows only with the Thunder Applejack in the bags");
	assert.deepEqual(dv.goals.map((g) => `${g.t} ${g.quest}`), ['turnin 91738'], "the hand-in is De Vries' step alone");
	const rainer = steps.findIndex((st) => has(st, is('turnin', 239)));
	assert.ok(rainer >= 0 && rainer < deVries && !gate(steps[rainer]).some((p) => p.k === 'has'), "Deputy Rainer's quests hold the route whatever the bags hold");
	for (const pred of [is('accept', 109), is('accept', 11)]) assert.ok(has(steps[rainer], pred), "Rainer's accepts stay on his step");
});


// Hand-in sweep (2026-11-16, after Kerlonian's escort): Shhh! We're Hunting Kobolds (91772) had its six Kobold Tracks
// only in the accept's note, so after Tordrin the window went on to Marshal Dughan's hand-in. The tracks are a goal of
// the accept's step, on the road to Goldshire.
test(`${ELWYNN}: Shhh! We're Hunting Kobolds counts the Kobold Tracks before the hand-in to Marshal Dughan`, { skip }, () => {
	const list = goals(ELWYNN);
	const accept = at(list, 'accept 91772', is('accept', 91772));
	const tracks = at(list, 'interact 563442 (91772.1)', (g) => g.t === 'interact' && g.quest === 91772 && g.object === 563442);
	assert.equal(list[tracks].s, list[accept].s, "in the accept's step");
	assert.ok(accept < tracks && tracks < at(list, 'turnin 91772', is('turnin', 91772)), 'accept, the tracks, then the hand-in');
});


// Eykko (#2742): Rest and Relaxation (2158) was taken from Falkhaan Isenstrider, at the stables south-west of the
// Abbey, before the group-quest hand-ins sent the player back north-east to Marshal McBride and Tordrin Sternblade,
// then south again on the kobold tracks. Who did The Big Picture takes Falkhaan after Tordrin, before the tracks;
// the step after it takes him for everyone else, after the Abbey as before (already done for the group), so no
// hand-in waits on a `when`-only accept (data/route-fixes.json pairs, #2742). Since the 2026-11-20 round The Big
// Picture is solo from level 5 and its hand-in step reads `when complete 91752` instead of `when group 91752`: the
// branch that did it is that step, and the fix holds there.
test(`${ELWYNN}: Falkhaan Isenstrider after Tordrin Sternblade and before the kobold tracks (#2742)`, { skip }, () => {
	const list = goals(ELWYNN);
	const group = (e) => (e.step.when || []).some((w) => (w.k === 'group' || w.k === 'complete') && (w.q === 91752 || (w.qs || []).includes(91752)) && !w.neg);
	const falkhaan = list.filter(({ goal }) => goal.t === 'accept' && goal.quest === 2158);
	const abbey = list[at(list, 'turnin 21', is('turnin', 21))].s;
	assert.ok(!falkhaan.some((e) => e.s === abbey), 'not in the Abbey step, before the group hand-ins');
	const grouped = list.indexOf(falkhaan.find(group));
	assert.ok(grouped >= 0, 'the group branch takes Falkhaan');
	assert.ok(at(list, 'turnin 91758', is('turnin', 91758)) < grouped, 'after Tordrin Sternblade');
	const tracks = at(list, 'interact 563442 (91772.1)', (g) => g.t === 'interact' && g.quest === 91772);
	assert.ok(grouped < tracks, 'before the kobold tracks on the road south');
	const everyone = falkhaan.find((e) => !(e.step.when || []).length);
	assert.ok(everyone && list.indexOf(everyone) > tracks, 'a step everyone plays takes Falkhaan after the group branch');
});


// Croaky (level 11 elite) killed players 4 times at levels 8-9 on the Downstream
// step (players' recordings; 12 deaths in the archive by #977). His head stays an
// optional extra (#221), collected only in the steps for players who group for it
// (#979); the river step everyone plays still says he is an elite and to leave him
// without a group (an elite is a group choice at any level: 0.4.0 level tidy).
test(`${ELWYNN}: Croaky's Head is collected only by groups, and the river step warns he is a level 11 elite, for a group only`, { skip }, () => {
	const steps = compiled(ELWYNN).steps;
	const heads = steps.filter((st) => st.goals.some((g) => g.t === 'collect' && g.item === 247826));
	assert.ok(heads.length > 0, 'the head is still an optional goal');
	for (const st of heads) assert.ok((st.when || []).some((p) => p.k === 'group'), `"${st.title}" collects the head without asking for a group`);
	const river = steps.find((st) => !(st.when || []).length && st.goals.some(is('collect', 91733)));
	assert.ok(river, "the river step of Ormin Pelford's Waterlogged tools");
	const tip = [].concat(river.note || []).join(' ');
	assert.match(tip, /level 11 elite/, tip);
	assert.match(tip, /Only go for his head with a group;/, tip);
	assert.doesNotMatch(tip, /once you're level 10/, tip);
});


// Swelling Forces (98013, level 20 naga) needs Return to Onu (950), which only
// the shared Darkshore hands in: the Night Elf start's own Darkshore left it
// unoffered at about 13 and walked to the naga for it.
test('Night Elf Darkshore: Swelling Forces waits for the shared Darkshore visit, after Return to Onu', { skip }, () => {
	assert.ok(!goals('forever/alliance/nightelf/02-darkshore.guide').some(({ goal }) => goal.quest === 98013), 'not in the Night Elf start\'s own Darkshore');
	const list = darkshoreBoth();
	assert.ok(at(list, 'turnin 950', is('turnin', 950)) < at(list, 'accept 98013', is('accept', 98013)), 'the shared Darkshore takes it after Return to Onu');
});


// --- Wetlands (Bennistrov, #1299): 0.3.5 took This Land Was Their Land (98230) on the first Menethil visit,
// where Captain Stoutfist doesn't offer it. Players' recordings: refused to 9 people who could take it, none of
// whom had handed in Defeat Nek'rosh (474); offered to the one character right after 474's hand-in.
test(`Bennistrov's report: This Land Was Their Land is taken only after Defeat Nek'rosh is handed in, on its group branch (#1299)`, { skip }, () => {
	assert.ok(!goals(WETLANDS).some(({ goal }) => goal.quest === 98230), `${WETLANDS} does not take it on the first Menethil visit`);
	let seen = 0;
	for (const guide of allGuides()) {
		const list = goals(guide);
		for (const { step, goal } of list.filter(({ goal }) => goal.quest === 98230)) {
			seen++;
			assert.ok((step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(474) && !p.neg), `${guide}: ${goal.t} 98230 is under when group 474`);
		}
		const take = list.findIndex(({ goal }) => is('accept', 98230)(goal));
		if (take < 0) continue;
		assert.ok(at(list, 'turnin 474', is('turnin', 474)) < take, `${guide}: Defeat Nek'rosh is handed in before 98230 is taken`);
		assert.ok(take < at(list, 'turnin 98230', is('turnin', 98230)), `${guide}: handed in to Howin after it is taken`);
	}
	assert.equal(seen, 2, 'one accept and one hand-in');
});


test('Alliance 12-21: Westfall, Darkshore and Loch Modan start where Humans enter them, within one level', () => {
	const all = headers();
	for (const [id, human, top] of [['forever/alliance/02-westfall', 11.35, 17.54], ['forever/alliance/03-darkshore', 15.27, 19.38], ['forever/alliance/03-loch-modan', 17.77, 21.61]]) {
		assert.ok(all[id].min <= human + 1 && all[id].min >= Math.floor(human), `${id} starts at ${all[id].min}; Humans enter at ${human}`);
		assert.ok(all[id].max >= Math.floor(top), `${id} ends at ${all[id].max}; the last start leaves at ${top}`);
	}
});


// --- Quest data checked against players' recordings and EG Link (2026-11-08, 0.3.6 round 3): Kerlonian's escort ends
// at his bag in southern Darkshore, Slimy Menace's lines are Murloc x7 then Streamrunner x4, Desperate Prayer goes to
// High Priest Rohan in Ironforge, and Frostmane Hold is explored at the cave's far end.
test('round 3 data: Kerlonian ends at his bag, Slimy Menace line order, Desperate Prayer to Rohan, Frostmane Hold point', { skip }, () => {
	const ash = goals(ASHENVALE);
	const note = ash.find(({ goal }) => is('accept', 5321)(goal));
	const said = [note && note.step.note, note && note.step.tip].flat().filter(Boolean).join(' ');
	assert.ok(/southern edge of Darkshore/.test(said), 'the Kerlonian step says the escort ends at his bag in Darkshore');
	assert.ok(!/Maestra's Post in Ashenvale/.test(said), "not to Maestra's Post in Ashenvale");
	const elw = goals(ELWYNN);
	const oi = (npc) => elw.find(({ goal }) => goal.t === 'kill' && goal.quest === 99128 && goal.npc === npc).goal.oi;
	assert.deepEqual([oi(285), oi(735)], [1, 2], 'Murloc is line 1, Murloc Streamrunner line 2');
	// Fix round 2 (0.4.0): Dwarf Priests take Rohan's own copy (5639) on the Ironforge stop instead of Maxan Anvol's letter.
	const hand = goals(DUN_MOROGHS[0]).find(({ goal }) => is('turnin', 5639)(goal));
	assert.ok(hand && hand.goal.npc === 11406, 'Desperate Prayer to High Priest Rohan');
	assert.ok(!/Stormwind/.test(JSON.stringify(hand.step.zone || '')), 'in Ironforge, not Stormwind');
	for (const file of DUN_MOROGHS) {
		const go = goals(file).find(({ goal }) => goal.t === 'goto' && goal.x != null && goal.x < 24 && goal.y > 50 && goal.y < 56);
		assert.ok(go && Math.hypot(go.goal.x - 21.3, go.goal.y - 54.2) < 0.5, `${file}: the Frostmane Hold point at 21.3,54.2`);
	}
});


// --- Wetlands (Bennistrov, #1312): From the Ashes' step pointed at Chieftain Nek'rosh (53.5,54.5), where none of the
// four Attack Plans lie. Players' recordings tick each plan at its own spot in the Dragonmaw camp north of the dig.
test(`${WETLANDS}: Bennistrov's report: From the Ashes points at each of the four Attack Plans, not at Nek'rosh (#1312)`, { skip }, () => {
	const list = goals(WETLANDS).filter(({ goal }) => goal.quest === 98221 && goal.t !== 'accept' && goal.t !== 'turnin');
	const near = (g, x, y) => Math.hypot(g.x - x, g.y - y) < 1;
	for (const [n, x, y] of [[1, 45.6, 42.7], [2, 49.4, 46.8], [3, 45.4, 45.7], [4, 38.5, 46.1]]) {
		const g = list.find(({ goal }) => goal.t === 'interact' && goal.oi === n);
		assert.ok(g && g.goal.map === 1437 && near(g.goal, x, y), `98221.${n} at ${x},${y}`);
	}
	assert.ok(!list.some(({ goal }) => goal.x != null && near(goal, 53.5, 54.5)), 'nothing points at Nek\'rosh');
});


// Thin-data audit (#1317): War Banners' goal had no place, and the banner's drop list includes the elite Forever
// Dragonmaw (29-30) east of the camp; players' recordings tick it on the Raiders and Swamprunners around 45.5,44.7.
test(`${WETLANDS}: thin-data audit: War Banners points at the Raiders' and Swamprunners' camp, not among the elite Dragonmaw (#1317)`, { skip }, () => {
	const list = goals(WETLANDS);
	const { goal } = list[at(list, 'collect 3337 (War Banners)', (g) => g.t === 'collect' && g.quest === 464)];
	assert.equal(goal.map, 1437, 'on the Wetlands map');
	assert.ok(Math.hypot(goal.x - 45.5, goal.y - 44.7) < 1, `at the camp (${goal.x},${goal.y})`);
});


// Thin-data audit (#1317): Uncovering the Past's relics and Loose Soil lie among the elite Goaz Warders (32) Forever
// added at Whelgar's dig; the step mentioned them only for the optional Titanic Keystone.
test(`${WETLANDS}: thin-data audit: Uncovering the Past warns of the elite Goaz Warders among the relics (#1317)`, { skip }, () => {
	const list = goals(WETLANDS);
	const { step } = list[at(list, 'collect 2661 (Loose Soil)', (g) => g.t === 'collect' && g.quest === 299 && g.item === 2661)];
	assert.match([].concat(step.note || []).join(' '), /Goaz Warders \(elite, 32\)/);
});


// --- Westfall (#144, lifted 2026-11-08): Alba Fairmoon's Toxic Soil chain is for
// every Alliance race, Humans included. Players' recordings show Human characters
// taking and handing it in (9 people for Testing the Wells, 7 for Moonbrook
// Espionage), and the server's race mask in players' caches has Human.

test(`${WESTFALL}: Alba Fairmoon's chain is given to Humans too (#144 lifted by players' recordings)`, { skip }, () => {
	const chain = new Set([92742, 92744, 92745, 92747, 92748]);
	const list = goals(WESTFALL).filter(({ goal }) => chain.has(goal.quest));
	assert.ok(list.length > 0, 'the chain is in the guide');
	for (const { step, goal } of list) {
		const races = [step.only, goal.only].flatMap((o) => (o && o.races) || []);
		assert.ok(!races.length || races.includes('Human'), `${goal.t} ${goal.quest} is open to Humans`);
	}
});


// --- Darkshore (XooVe, #213): the first loop walked past a Beached Sea
// Creature from Asterion to Buzzbox 411 and the second loop came back for it.

test(`${DARKSHORE}: XooVe's report: the Beached Sea Creature by Bashal'Aran is taken on the walk from Asterion to Buzzbox 411 (#213)`, { skip }, () => {
	const list = darkshoreBoth();
	const take = at(list, 'accept 4723 (Beached Sea Creature)', is('accept', 4723));
	assert.equal(list[take].step.title, "Bashal'Aran", "it is taken in the Bashal'Aran step");
	assert.ok(at(list, 'accept 957 (Asterion)', is('accept', 957)) < take, 'after Asterion');
	assert.ok(take < at(list, 'turnin 1001 (Buzzbox 411)', is('turnin', 1001)), 'before Buzzbox 411');
	// Handed in at the first hearth, with the Beached Sea Turtle, before the second loop.
	const handIn = at(list, 'turnin 4723', is('turnin', 4723));
	assert.equal(list[handIn].step, list[at(list, 'turnin 4722', is('turnin', 4722))].step, 'handed in with 4722');
	assert.ok(handIn < at(list, 'accept 4728', is('accept', 4728)), 'before the second loop');
});


test('Darkshore coast: Elissa gives the tower letter on the Night Elf rewards stop, or beside the other races’ first Terenthis offer', { skip }, () => {
	for (const race of ['NightElf', 'Dwarf', 'Gnome', 'Human', 'Skyborne']) {
		const list = goals(DARKSHORE).filter(forRaceOf(race));
		const letters = list.filter(({ goal }) => is('accept', 965)(goal));
		assert.equal(letters.length, 1, race);
		assert.equal(letters[0].step, list[at(list, 'Terenthis', is('accept', race === 'NightElf' ? 4761 : 984))].step, race);
		assert.ok(letters[0].s < list[at(list, 'Balthule', is('turnin', 965))].s, race);
	}
});


test(`${TELDRASSIL}: Pynte's report: Zenn's Bidding is taken on the walk down to Dolanaar that passes Zenn (#89)`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const take = at(list, "accept 488 (Zenn's Bidding)", is('accept', 488));
	assert.ok(at(list, 'accept 2159 (Porthannius, leaving Shadowglen)', is('accept', 2159)) < take, 'after Porthannius');
	assert.ok(take < at(list, 'turnin 96630 (Lyreena Duskblade in Dolanaar)', is('turnin', 96630)), 'before the first Dolanaar stop');
});


// --- Shadowglen (Pynte, 0.2.4): the first pickups, the totems and the class sigils.

// Conservator Ilthalaine stands beside the start, on the line from Melithar
// down to Tarindrella: the guide no longer sends you past him first.
test(`${TELDRASSIL}: Pynte's report: Conservator Ilthalaine's quest is taken before Melithar's`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const ilthalaine = at(list, 'accept 456 (The Balance of Nature)', is('accept', 456));
	const melithar = at(list, 'accept 458 (The Woodland Protector)', is('accept', 458));
	assert.equal(list[ilthalaine].s, 1, 'taken in the opening step');
	assert.ok(ilthalaine < melithar, 'Ilthalaine before Melithar');
	assert.equal(list.find(located).goal.npc, 2079, 'the arrow first leads to Conservator Ilthalaine');
});


// The Gnarlpine Totems are collected in the field like the Fel Moss, from
// both totem objects, so the window shows them with the kills, not after.
test(`${TELDRASSIL}: Pynte's report: the Gnarlpine Totems are open together with the kills and the Fel Moss, at both totem objects`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const totems = list[at(list, 'the Gnarlpine Totems (97977)', (g) => g.quest === 97977 && g.t !== 'accept' && g.t !== 'turnin')];
	const spots = totems.goal.spots || [];
	for (const object of [668482, 668493]) {
		for (const sp of refData().spawns('object', object).filter((x) => x.map === 1438)) {
			for (const [x, y] of [...sp.pts, ...sp.more]) {
				const pt = { map: 1438, x, y };
				assert.ok(spots.some((o) => yards({ map: 1438, x: o.x, y: o.y }, pt) <= o.r + 1), `the totem ${object} at ${x},${y} lies in one of the goal's spots`);
			}
		}
	}
	// The report's state: one boar kill left to do, the boars and the moss done, one totem of four.
	const nightElf = { race: 'NightElf', raceName: 'Night Elf', faction: 'Alliance', cls: 'ROGUE', className: 'Rogue', level: 2 };
	const view = stepView(TELDRASSIL, nightElf, totems.s, `w.complete({ 458 })
		w.onQuest(456, { { required = 7, fulfilled = 3 }, { required = 4, fulfilled = 4 } })
		w.onQuest(459, { { required = 8, fulfilled = 8 } })
		w.onQuest(97977, { { required = 4, fulfilled = 1 } })`);
	assert.equal(view.groups.length, 1, `the step is one group: ${JSON.stringify(view.groups)}`);
	const open = view.goals.filter((g) => g.status === 'active').map((g) => g.quest);
	assert.deepEqual(open, [456, 97977], 'the Nightsabers and the totems are open at the same time');
});


// The sigil is taken once The Balance of Nature is in, and handed to the
// trainer on the visit after Shadowthread Cave, with the class training.
test(`${TELDRASSIL}: Pynte's report: each class's sigil is handed to its trainer at the training stop after Shadowthread Cave`, { skip }, () => {
	for (const [quest, cls] of [[3116, 'WARRIOR'], [3117, 'HUNTER'], [3118, 'ROGUE'], [3119, 'PRIEST'], [3120, 'DRUID']]) {
		const list = goals(TELDRASSIL).filter(forClass(cls));
		const take = at(list, `accept ${quest} (${cls})`, is('accept', quest));
		const give = at(list, `turnin ${quest} (${cls})`, is('turnin', quest));
		assert.ok(at(list, 'turnin 456 (The Balance of Nature)', is('turnin', 456)) < take, `${cls}: the sigil is taken once The Balance of Nature is handed in`);
		assert.ok(take < at(list, 'Webwood Venom Sacs (916)', (g) => g.t === 'collect' && g.quest === 916), `${cls}: taken before the cave`);
		assert.ok(at(list, 'turnin 916 (Webwood Venom)', is('turnin', 916)) < give, `${cls}: handed in after the cave`);
		const train = list.findIndex(({ goal }, i) => i > give && goal.t === 'train' && goal.class);
		assert.ok(train > give && list[train].s === list[give].s, `${cls}: handed in on the training stop, before the training`);
		assert.ok(!list.slice(take, give).some(({ goal }) => goal.t === 'train' && goal.class), `${cls}: no class training between the sigil's accept and its turn-in`);
	}
});


// Escaping Ban'ethil is an escort: taken first, Lynessa sets off before the
// den is done. It is taken once the relics and The Sleeping Druid's chain are.
test(`${TELDRASSIL}: Pynte's report: Escaping Ban'ethil is taken after the relics and The Sleeping Druid's chain (#334)`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const escort = at(list, "accept 99053 (Escaping Ban'ethil)", is('accept', 99053));
	assert.ok(at(list, 'accept 2541 (The Sleeping Druid)', is('accept', 2541)) < escort, 'The Sleeping Druid is taken first');
	assert.ok(at(list, 'turnin 2561 (Druid of the Claw)', is('turnin', 2561)) < escort, 'the chain is handed in before the escort');
	for (const item of [3405, 3406, 3407, 3408]) assert.ok(at(list, `relic ${item}`, (g) => g.t === 'collect' && g.item === item) < escort, `relic ${item} before the escort`);
	assert.ok(escort < at(list, 'complete 99053', is('complete', 99053)), 'taken before the walk out');
});


// --- Darkshire (Yendi, 0.2.3): part 1 of Look to the Stars needs a Bronze Tube.


// nikilok (#1792): the Darkshire buy sent players to Herble Baubbletump, who never had a tube in players' recordings (44
// merchant windows of 28 people). Darkshire has no buy now; the tube comes from the Stormwind Auction House (below) or,
// on the way, from Gearcutter Cogspinner in Tinker Town, on 06-ashenvale's Ironforge stop beside Lomac Gearstrip.
test(`${REDRIDGE}: nikilok's report (#1792): no Bronze Tube from Herble; Gearcutter Cogspinner's on the Ironforge stop before, optional`, { skip }, () => {
	const red = goals(REDRIDGE);
	assert.ok(!red.some(({ goal }) => goal.t === 'buy' && goal.item === 4371), 'no buy in 04-redridge-mountains');
	// (#2243: without a tube the guide passes Viktori's step on its own; see Acrylic's report below.)
	const take = at(red, 'accept 174 (Look to the Stars)', is('accept', 174));
	assert.ok((red[take].step.when || []).some((p) => p.k === 'has' && !p.neg && p.item === 4371), "Viktori's step only with a Bronze Tube");
	const ash = goals('forever/alliance/06-ashenvale.guide');
	const buy = at(ash, 'buy 4371 (Bronze Tube)', (g) => g.t === 'buy' && g.item === 4371);
	assert.equal(ash[buy].goal.npc, 5175, 'from Gearcutter Cogspinner');
	assert.equal(ash[buy].goal.optional, true, 'optional: often sold out, and a player with a tube is not held');
	assert.equal(ash[buy].s, ash[at(ash, 'turnin 1072 (Lomac Gearstrip)', is('turnin', 1072))].s, 'on the Tinker Town stop with Lomac Gearstrip');
});


// uNBEx and Bennistrov (#1348): Herble keeps one Bronze Tube and is nearly always sold out (no tube in 30
// merchant windows of 19 players' recordings; Billibub Cogspinner in Stormwind none in 20 of 14). The players
// who handed Look to the Stars in bought it at the Stormwind Auction House, so the Stormwind stop before
// Darkshire sends them there, without holding anyone who has no use for it.
const STORMWIND_AH = { map: 1453, x: 61.2, y: 71.3 };

const atAuctionHouse = (g) => g.map === STORMWIND_AH.map && Math.hypot(g.x - STORMWIND_AH.x, g.y - STORMWIND_AH.y) <= 1;

test(`${REDRIDGE}: uNBEx's report (#1348): the Bronze Tube comes from the Stormwind Auction House before Darkshire`, { skip }, () => {
	const list = goals(REDRIDGE);
	const ah = at(list, 'collect 4371 at the Auction House', (g) => g.t === 'collect' && g.item === 4371);
	assert.ok(atAuctionHouse(list[ah].goal), 'the arrow leads to the Trade District Auction House');
	assert.equal(list[ah].goal.optional, true, 'optional: a player with a tube, or without the money, is not held');
	const take = at(list, 'accept 174 (Look to the Stars)', is('accept', 174));
	assert.ok(list[ah].s < list[take].s, 'on a stop before Darkshire, where Look to the Stars is taken');
});


// Alliance 12-30 bracket review 0.3.6: Dusky Crab Cakes (93, 780 XP) is Chef Grual's follow-up to Jitters' Growling Gut
// (5), handed to him on 04's last Darkshire stop; its Gooey Spider Legs drop from Duskwood's spiders without the quest.
// Fix round 2026-11-20: the six legs are collected on the Hushed Bank on the way to Raven Hill, so 93 is handed in on
// the same stop for everyone and Return to Jitters (240, 975 XP) is taken there, for Jitters on 05's Raven Hill stop;
// 05 keeps the legs and Chef Grual for a character still carrying 93.
test(`${REDRIDGE} / 05-duskwood: Dusky Crab Cakes taken and handed in with Jitters' Growling Gut's hand-in, Return to Jitters handed in at Raven Hill`, { skip }, () => {
	const red = goals(REDRIDGE);
	const grual = at(red, 'turnin 5', is('turnin', 5));
	const take = at(red, 'accept 93', is('accept', 93));
	assert.ok(take > grual && red[take].s === red[grual].s, 'taken from Chef Grual right after Jitters\' Growling Gut');
	const legs04 = at(red, 'collect 2251 on the Hushed Bank', (g) => g.t === 'collect' && g.item === 2251);
	assert.ok(legs04 < grual && !red[legs04].goal.optional, 'the six legs collected on the way, before Chef Grual');
	const now = at(red, 'turnin 93', is('turnin', 93));
	assert.ok(red[now].s === red[take].s && !red[now].goal.optional, 'handed in on the same stop');
	assert.equal(red[at(red, 'accept 240', is('accept', 240))].s, red[take].s, 'Return to Jitters taken there');
	const onquest = (e, q) => (e.step.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(q));
	const dusk = goals('forever/alliance/05-duskwood.guide');
	const legs = at(dusk, 'collect 2251 quest 93', (g) => g.t === 'collect' && g.item === 2251 && g.quest === 93);
	const hand = at(dusk, 'turnin 93', is('turnin', 93));
	const jitters = at(dusk, 'turnin 240', is('turnin', 240));
	assert.ok(onquest(dusk[legs], 93) && onquest(dusk[hand], 93), 'the legs and Chef Grual only for a character carrying it');
	assert.ok(onquest(dusk[jitters], 240), 'Return to Jitters only for a character carrying it');
	assert.ok(jitters > at(dusk, 'turnin 453 (Jitters)', is('turnin', 453)) && jitters < at(dusk, 'turnin 268 (Sven)', is('turnin', 268)), 'handed in on the Raven Hill stop');
});


// Alliance 12-30 bracket review 0.3.6: Howling in the Hills (126, 2000 XP) from Verner Osgood on the Lakeshire stop; Yowler
// stands at the top of the Redridge Canyons on the walk up to Render's Valley, Verner on the way back through town.
test(`${REDRIDGE}: Howling in the Hills taken in Lakeshire, Yowler on the walk to Render's Valley, handed in on the way back`, { skip }, () => {
	const list = goals(REDRIDGE);
	const take = at(list, 'accept 126', is('accept', 126));
	assert.equal(list[take].s, list[at(list, 'turnin 150 (Baren)', is('turnin', 150))].s, 'on the Lakeshire stop with Dockmaster Baren');
	const paw = at(list, 'collect 3614 quest 126', (g) => g.t === 'collect' && g.item === 3614 && g.quest === 126);
	assert.ok(located(list[paw]) && list[paw].goal.y < 25, 'Yowler has a point at the top of the canyons');
	assert.ok(paw > take && paw < at(list, 'kill 435 (Render\'s Valley)', (g) => g.t === 'kill' && g.npc === 435), 'on the walk up to Render\'s Valley');
	const hand = at(list, 'turnin 126', is('turnin', 126));
	assert.ok(hand > at(list, 'accept 219 (Keeshan)', is('accept', 219)) && list[hand].s === list[at(list, 'turnin 219', is('turnin', 219))].s, 'handed in on the way back through Lakeshire');
});


// Alliance 12-30 bracket review 0.3.6 (talk-order sweep): on the Duskwood return's last Darkshire stop the Weathered Grave's
// hand-in at Commander Althea (town hall) sat between Sirra Von'Indi's goals (house behind it), one round trip more; it now
// goes with Althea's other hand-in after Sirra.
test(`${THOUSAND_NEEDLES}: the Darkshire stop finishes at Sirra Von'Indi before going back to the town hall`, { skip }, () => {
	const list = goals(THOUSAND_NEEDLES);
	const lastSirra = Math.max(...[251, 225, 96138, 401].map((q) => at(list, `turnin ${q}`, is('turnin', q))), at(list, 'accept 252', is('accept', 252)));
	const grave = at(list, 'turnin 227', is('turnin', 227));
	// Fix round 2026-11-20: a character who finished 58 on 05-duskwood hands it in on the first Darkshire stop (`when
	// complete 58`); the stop after Sirra keeps The Night Watch's hand-in for everyone else.
	assert.ok(grave > lastSirra && grave > at(list, 'turnin 252', is('turnin', 252)) && list.some(({ goal, s }) => is('turnin', 58)(goal) && s === list[grave].s), 'Althea\'s Weathered Grave hand-in with The Night Watch, after Sirra');
});


// Level tidy 0.4.0: Worgen in the Woods (222) sent players at Nightbane Tainted Ones (30-31) on 07's first loop south
// of Darkshire, at 29 (recordings: 25th percentile 29.8; 5 people died there). Its kills now come after the west loop
// and Lord Ello's hand-in, right before the flight out, with Calor's hand-in and 223 on the way back to the flight master.
test(`${THOUSAND_NEEDLES}: level tidy 0.4.0: Worgen in the Woods is hunted at the end of the Duskwood visit`, { skip }, () => {
	const list = goals(THOUSAND_NEEDLES);
	const tainted = at(list, 'kill 920 for 222', (g) => g.t === 'kill' && g.quest === 222 && g.npc === 920);
	assert.ok(tainted > at(list, 'turnin 252', is('turnin', 252)), 'after Lord Ello\'s hand-in');
	assert.ok(tainted > at(list, 'turnin 323', is('turnin', 323)), 'after the west loop (Sven)');
	assert.ok(at(list, 'turnin 223', is('turnin', 223)) > tainted && at(list, 'turnin 223', is('turnin', 223)) < at(list, 'fly Menethil', (g) => g.t === 'fly'), 'Calor and Carevin before the flight');
	assert.ok(at(list, 'collect 1946 for 177', (g) => g.t === 'collect' && g.item === 1946) < at(list, 'accept 181', is('accept', 181)), 'the Insane Ghoul stays on the first loop (181 is done at the ogre mound)');
});


// The sweep for #1348: a Bronze Tube is never a buy that holds a step (every vendor of it keeps one or two),
// and a goal that must get one sends the player to the Stormwind Auction House, not to a vendor.
test('Every guide (#1348): no Bronze Tube buy holds a step; a required tube comes from the Auction House', { skip }, () => {
	let seen = 0;
	for (const guide of allGuides()) {
		if (!fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8').includes('4371')) continue;
		for (const { goal } of goals(guide)) {
			if (goal.item !== 4371 || (goal.t !== 'buy' && goal.t !== 'collect')) continue;
			seen++;
			if (goal.t === 'buy') assert.equal(goal.optional, true, `${guide}: buy 4371 is optional`);
			else if (!goal.optional) assert.ok(atAuctionHouse(goal), `${guide}: a required Bronze Tube is collected at the Auction House`);
			assert.ok(![5519, 3133].includes(goal.npc), `${guide}: not Billibub Cogspinner or Herble Baubbletump, sold out in every recorded window (#1348, #1792)`);
		}
	}
	assert.ok(seen >= 4, `the Bronze Tube goals were found (${seen})`);
});


// The goals the stray rule moved, checked against their steps (#175 review): the
// Grizzled Scalps are taken where the bears are, and cloth the guide says to buy
// leads to the Auction House, not to the guards and mobs that happen to drop it.

test('forever/alliance/03-darkshore-return.guide: the Grizzled Scalps are collected in the step at the Grove, where the bears are and Buzzbox 525 takes them', { skip }, () => {
	const list = goals(DARKSHORE_RETURN);
	const i = at(working(list), 'Grizzled Scalp', (g) => g.t === 'collect' && g.item === 5414);
	const turnin = at(list, 'turnin 1003', is('turnin', 1003));
	assert.equal(list[i].step, list[turnin].step, 'one step: the bears and Buzzbox 525');
	assert.ok(i < turnin);
	assert.ok(yards(list[i].goal, list[turnin].goal) < 300, `the scalps' point ${list[i].goal.x},${list[i].goal.y} is near Buzzbox 525`);
});


// --- Steps the arrow cannot lead (rikette, #140): an objective step written
// only as bare `complete` lines has no place, so the arrow points nowhere.
// The objectives go on kill, collect and interact goals (or a placed
// `complete` for a place to reach), which the data locates.

for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: rikette's report: the Grizzled Den leads the arrow to the wendigo cave`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const den = list.filter(({ step }) => step.title === 'The Grizzled Den');
	assert.ok(den.length, 'the Grizzled Den step is in the guide');
	for (const quest of [98321, 313]) {
		const goal = den.find(({ goal: g }) => g.quest === quest && g.t === 'collect');
		assert.ok(goal && located(goal), `the den's objective of ${quest} has a place`);
		// The cave lies south-west of Kharanos (46,51), around 41-44,47-50.
		assert.ok(yards(goal.goal, { map: goal.goal.map, x: 42, y: 48.5 }) < 250, `${quest} leads into the den (${goal.goal.x},${goal.goal.y})`);
	}
});


test(`${DARKSHORE}: Twerkjob's report: The Red Crystal leads the arrow to the crystal on the eastern ridge (#241)`, { skip }, () => {
	const list = goals(DARKSHORE);
	const complete = list[at(list, 'complete 4811 (The Red Crystal)', is('complete', 4811))];
	// The step's first placed goal for the quest, past its accept: where the arrow leads.
	const lead = list.find(({ step, goal: g }) => step === complete.step && g.quest === 4811 && g.t !== 'accept' && g.t !== 'turnin' && located({ goal: g }));
	assert.ok(lead, 'the red crystal step has a goal the arrow can lead to');
	// "Locate the large, red crystal on Darkshore's eastern mountain range", the quest's area trigger.
	const crystal = refData().quests[4811].objectives.find((o) => o.type === 'event');
	assert.ok(yards(lead.goal, crystal) < 30, `the arrow leads to the crystal (${lead.goal.x},${lead.goal.y})`);
});


// The same shape found by #4095's sweep: The Master's Glaive's complete ("Enter the Master's Glaive", at the
// bottom of the crater where the Scrying Bowl appears) had no place, so its arrow led to the Moonstalker pelts'
// spot in the same step, about 240 yards north.
test("forever/alliance/03-darkshore-return.guide: The Master's Glaive's complete leads into the crater, not to the pelts (#4095)", { skip }, () => {
	const list = goals('forever/alliance/03-darkshore-return.guide');
	const complete = list[at(list, "complete 944 (The Master's Glaive)", is('complete', 944))];
	assert.ok(located(complete), 'the complete has a place of its own');
	const glaive = refData().quests[944].objectives.find((o) => o.type === 'event');
	assert.ok(yards(complete.goal, glaive) < 30, `the complete leads to the bottom of the crater (${complete.goal.x},${complete.goal.y})`);
});


// The Blackwood Corrupted's only objective is the Talisman of Corruption, but
// Xabraxxis' Demon Bag holds it only once the satyr is summoned: the Empty
// Cleansing Bowl filled at the Auberdine Moonwell, a sample from each of the
// Blackwood Nut, Fruit and Grain Stores, and the mixed bowl used by the
// bonfire (the quest's text; its required items in the data).
test(`${DARKSHORE}: XooVe's report (#302): The Blackwood Corrupted fills the bowl and gathers the three samples before the Talisman, and uses the bowl where Xabraxxis comes`, { skip }, () => {
	const list = goals(DARKSHORE);
	const accept = at(list, 'accept 4763 (The Blackwood Corrupted)', is('accept', 4763));
	const talisman = at(list, 'the Talisman of Corruption', (g) => g.t === 'collect' && g.quest === 4763 && g.item === 12355);
	const quest = refData().quests[4763];
	const spawn = (kind, id) => {
		const [x, y] = refData()[kind][id].spawns[1439].pts[0];
		return { map: 1439, x, y };
	};
	// The samples and the filled bowl: what the quest needs beyond the bowl it hands over.
	const needed = quest.requiredItems.filter((item) => item !== quest.sourceItem);
	assert.deepEqual([...needed].sort(), [12341, 12342, 12343, 12347], 'the data lists the three samples and the filled bowl');
	const got = needed.map((item) => {
		const i = at(list, `collect ${item} (${refData().items[item].name})`, (g) => g.t === 'collect' && g.item === item);
		assert.ok(i > accept && i < talisman, `${refData().items[item].name} is collected after the accept and before the Talisman`);
		const [source] = Object.keys(refData().items[item].drops.object);
		assert.ok(located(list[i]) && yards(list[i].goal, spawn('objects', source)) < 5, `${refData().items[item].name} leads to ${refData().objects[source].name}`);
		return i;
	});
	const fill = got[needed.indexOf(12347)];
	assert.equal(list[fill].step, list[accept].step, 'the bowl is filled in Auberdine, where Thundris gives the quest');
	const use = at(list, 'use 12347 (Filled Cleansing Bowl)', (g) => g.t === 'use' && g.item === 12347);
	assert.ok(got.every((i) => i < use) && use < talisman, 'the bowl is used with every sample in the bags, before the Talisman');
	assert.ok(yards(list[use].goal, spawn('npcs', 10373)) < 10, `the bowl is used where Xabraxxis comes (${list[use].goal.x},${list[use].goal.y})`);
});


for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: Rumbleshot's Ammo leads to the Ammo Crate by Mountaineer Gretchen, not to Hegnar`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const ammo = list.find(({ goal: g }) => g.t === 'collect' && g.quest === 5541);
	assert.ok(ammo && located(ammo), 'the ammo has a place');
	assert.ok(yards(ammo.goal, { map: ammo.goal.map, x: 44.13, y: 56.95 }) < 30, `the ammo is at the crate (${ammo.goal.x},${ammo.goal.y})`);
});


// #2871 (Shuurajou, Alliance Wetlands): the guide sent them to hand in Fire Taboo (277) at Rethiel with 0 of its 9
// Crude Flint: 06-ashenvale takes the quest and gets the flint, and a player who reached 06-wetlands without it had only
// the hand-in. A step for the flint, only while the quest is in the log, now comes before the hand-in.
test('#2871: Wetlands (Alliance): Fire Taboo left short of its flint gets the gnolls before the hand-in', { skip }, () => {
	const list = goals('forever/alliance/06-wetlands.guide');
	const flint = at(list, 'collect 2611 quest 277', (g) => g.t === 'collect' && g.item === 2611 && g.quest === 277);
	assert.ok(flint < at(list, 'turnin 277', is('turnin', 277)), 'the flint before the hand-in');
	assert.ok((list[flint].step.when || []).some((p) => p.k === 'onquest' && (p.q || []).includes(277)), 'only while Fire Taboo is in the log');
});


// Route review 0.4.3: Fire Taboo's flint pointed at 51.2,30.9, on the Green Belt among the Maddened Rotclaws (25-26,
// none west of x 50), where players following the guide died 26 times at 24.0-24.8. Both flint steps (06-ashenvale at
// about 24, #2871's catch-up in 06-wetlands) point at the Fenrunners' and Trappers' camp by the river at 43-46,32-35
// and name the Rotclaws in a Careful tip.
test('Fire Taboo (Alliance): the flint is hunted west of the Maddened Rotclaws, with a Careful tip (route review 0.4.3)', { skip }, () => {
	for (const guide of [ASHENVALE, WETLANDS]) {
		const list = goals(guide);
		const { step, goal } = list[at(list, 'collect 2611', (g) => g.t === 'collect' && g.item === 2611)];
		assert.ok(goal.x >= 42 && goal.x <= 47 && goal.y >= 31 && goal.y <= 36, `${guide}: the flint at the river camp, not ${goal.x},${goal.y}`);
		assert.ok(goal.spots?.length >= 2 && goal.spots.every(({ x, y }) => x >= 43 && x <= 46 && y >= 32 && y <= 35), 'no Rotclaw or high-level gnoll camps among the map markers');
		assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), /Careful: Maddened Rotclaws/, `${guide}: the Rotclaws named`);
	}
});


// --- Hearth advice is the arrow's (Fitz, 0.3.3): the guides never tell the
// player to hearth. The route still plans its hearth legs and the guide binds
// (`sethome`), but the step after leads straight to the next stop; whether to
// hearth there is the arrow's call, by the Hearthstone's cooldown and where it
// is set. Westfall's "Hearth to Sentinel Hill" after Moonbrook was one of 64.
// (This replaces #171's check that every hearth went to an inn the guide bound
// at: there are no hearths left to check.)
test('Fitz (0.3.3): no guide of ours has a hearth goal; Westfall walks from Moonbrook back to Sentinel Hill', { skip }, () => {
	const offenders = [];
	for (const guide of allGuides()) {
		for (const { step, goal } of goals(guide)) {
			if (goal.t === 'hearth') offenders.push(`${guide} (step ${step.title})`);
		}
	}
	assert.deepEqual(offenders, [], 'hearth goals');
	const list = goals(WESTFALL);
	assert.ok(!list.some(({ step }) => /^Hearth to/.test(step.title)), 'no "Hearth to" step');
	assert.ok(list.some(({ goal }) => goal.t === 'sethome' && goal.location === 'Sentinel Hill'), 'the bind at Sentinel Hill stays');
	// #1415 (vW1): the Moonbrook step moved to the 19-20 Westfall walk (03-loch-modan); it still walks on, no hearth.
	const loch = goals(LOCH_MODAN);
	const moonbrook = loch.findIndex(({ step }) => step.title === 'Moonbrook and the Defias hills');
	assert.ok(moonbrook >= 0, 'the Moonbrook step is in 03-loch-modan');
	assert.ok(!loch.some(({ step }) => /^Hearth to/.test(step.title)), 'no "Hearth to" step there');
	const back = loch.slice(moonbrook).findIndex(({ step }) => step.title === 'Sentinel Hill');
	assert.ok(back > 0, 'the walk goes on back to Sentinel Hill');
});


// An Enticing Offer: the quest log lists the blood before the petals, so each
// collect counts its own objective (Bashidian Twotao, #279).
test(`${ELWYNN}: Bashidian Twotao's report (#279): the bait ingredients count their own objectives`, { skip }, () => {
	const oi = (item) => goals(ELWYNN).find(({ goal }) => goal.t === 'collect' && goal.quest === 99130 && goal.item === item).goal.oi;
	assert.equal(oi(286215), 1, 'Vial of Animal Blood is objective 1');
	assert.equal(oi(286214), 2, 'Duskweed Petal is objective 2');
});


// --- Northshire Abbey (Zepheriel, #310): Skirmish at Echo Ridge is taken from
// Marshal McBride when Investigate Echo Ridge is handed in to him, not after
// Brother Paxton in the library and a walk back.
test(`${ELWYNN}: Zepheriel's report (#310): Skirmish at Echo Ridge is taken from McBride before Brother Paxton, with nobody between`, { skip }, () => {
	const list = goals(ELWYNN);
	const handed = at(list, 'turnin 15 (Investigate Echo Ridge)', is('turnin', 15));
	const take = at(list, 'accept 21 (Skirmish at Echo Ridge)', is('accept', 21));
	assert.ok(handed < take, 'Investigate Echo Ridge is handed in first');
	assert.equal(list[take].goal.npc, list[handed].goal.npc, 'both at Marshal McBride');
	assert.deepEqual(list.slice(handed + 1, take).filter(located).map(({ goal }) => `${goal.t} ${goal.quest} at ${goal.npcName || goal.npc}`), [], 'nobody else between them');
	assert.ok(take < at(list, 'turnin 91743 (Rascally Rodents)', is('turnin', 91743)), 'Skirmish at Echo Ridge is taken before Brother Paxton');
});


// --- Croaky's Head (Syfin, #221): Croaky, a named elite, roams the murloc
// shore south of the Eastvale bridge, along the river where the first east
// loop searches for Ormin Pelford's Waterlogged tools. Its head starts Croaky's
// Head for Merell Ross at Ridgepoint Tower, a short way east. The loot is an
// optional goal of a step of its own for players who group for it (#979: in the
// river step for everyone it cost 12 recorded deaths at 8-9); the accept
// (optional) and the Ridgepoint Tower turn-in are steps of their own for a
// player who answers the group question with "do" (as one who loots the head
// does when the route asks), and the turn-in holds only a player who took the
// quest (an optional accept vouches for nobody who did not).

test(`${ELWYNN}: Syfin's report (#221): Croaky's Head is an optional extra; Ridgepoint Tower holds and leads the arrow only with the head`, { skip }, () => {
	const pack = buildSimPack([ELWYNN]);
	try {
		const g = pack.guides[0];
		const [x, y] = refData().npcs[248277].spawns[1429].pts[0];
		// Recorded from the simulated player's own actions, once the engine has
		// settled: the first Waterlogged tool (the river step is live; with the
		// head, it is looted and right-clicked there), and any hand-in of
		// Croaky's Head (the step it is handed in from, and where the arrow
		// leads). The game takes no turn-in for a quest the player does not hold.
		const watch = (head) => `
			local E, w = Polestar.Engine, stub.world
			local murlocs, ridge = false, false
			local progress, turnIn = w.progress, w.turnIn
			w.progress = function(q, ...)
				if q == 91733 and not murlocs then
					murlocs = {}
					if ${head} then
						w.addItem(247826, 1)
						w.accept(91740, {}, "Croaky's Head")
						stub.advance(0.6)
					end
					for _, v in ipairs(E.GetStepView(E.GetStepIndex()).goals) do
						if v.quest == 91740 or v.item == 247826 then murlocs[#murlocs + 1] = v.t .. " " .. tostring(v.optional) end
					end
					for i, s in ipairs(SIM_GUIDE.steps) do
						for _, v in ipairs(s.goals) do
							if v.t == "accept" and v.quest == 91740 then murlocs[#murlocs + 1] = "accept " .. tostring(v.optional) end
						end
					end
				end
				return progress(q, ...)
			end
			w.turnIn = function(q, ...)
				if q == 91740 then
					local i, wp = E.GetStepIndex(), E.GetWaypoint()
					ridge = { title = E.GetStepView(i).title, status = E.GetStepView(i).goals[1].status, wp = wp and { map = wp.map, x = wp.x, y = wp.y } or false }
					if not w.log[q] then return end
				end
				return turnIn(q, ...)
			end
			${SIMULATE}
			local view
			for i, s in ipairs(SIM_GUIDE.steps) do if s.title == "Ridgepoint Tower" then view = E.GetStepView(i).goals[1].status end end
			emit({ murlocs = murlocs, ridge = ridge, later = view or false, done = C_QuestLog.IsQuestFlaggedCompleted(91740) })`;
		// Without the head, skipping the group quest; with it, as one who does it. (#1415: a player who answers "Do it
		// with a group" is led to Croaky, whose head the step now waits for, so "do" without the head is no longer a path.)
		for (const [head, groups] of [[false, 'skip'], [true, 'do']]) {
			const [out, got] = playGuide(pack, g, { race: 'Human', faction: 'Alliance', cls: 'WARRIOR', groups, script: watch(head) });
			const who = `${head ? 'with the head' : 'without the head'}, answering ${groups}`;
			assert.equal(out.stuck, undefined, `${who}: not stuck: ${JSON.stringify(out.stuck)}`);
			assert.ok(out.done, `${who}: plays to the end`);
			assert.deepEqual(got.murlocs, ['accept true'], `${who}: the head is no goal of the river step (groups only, #979), its accept optional`);
			assert.equal(got.done, head, `${who}: Croaky's Head ${head ? 'is' : 'is not'} handed in`);
			if (head) {
				assert.equal(got.ridge && got.ridge.title, 'Ridgepoint Tower', 'with the head: handed in at the Ridgepoint Tower step');
				assert.equal(got.ridge.status, 'active', 'the turn-in holds the step');
				assert.ok(got.ridge.wp && yards(got.ridge.wp, { map: 1429, x, y }) <= 5, `the arrow leads to Merell Ross at Ridgepoint Tower: ${JSON.stringify(got.ridge.wp)}`);
				assert.equal(got.later, 'done');
			} else {
				assert.equal(got.ridge, false, `${who}: Ridgepoint Tower is passed, nothing is handed in there`);
				assert.ok(['na', 'skipped'].includes(got.later), `${who}: the turn-in is not this player's: ${got.later}`);
			}
		}
	} finally {
		pack.dispose();
	}
});


// --- Elwynn (zeike, #553): the Gold Pickup Schedule that starts The Collector
// (123) drops from Gruff Swiftbite, a rare (86%; the Runts and Outrunners of
// Riverpaw Gnoll Bounty 3%), at Forest's Edge, the last stop before Westfall.
// The step waits for the armbands, not for him. The Collector's turn-in
// (Marshal Dughan, Goldshire) and Manhunt (147, Morgan the Collector in the
// east) would each be a trip back across Elwynn, so both are left out
// (c17 wrote 123's turn-in into Westfall with no way back).
test(`${ELWYNN}: zeike's report (#553): Forest's Edge does not wait for the rare Gruff Swiftbite; The Collector and Manhunt are left out`, { skip }, () => {
	const list = goals(ELWYNN);
	const s = list[at(list, 'the armbands (782)', (g) => g.t === 'collect' && g.item === 782)].s;
	assert.ok(list.some(({ s: n, goal }) => n === s && goal.t === 'collect' && goal.quest === 11 && !goal.optional), 'the armbands hold the step');
	assert.deepEqual(list.filter(({ goal }) => goal.item === 1307 || goal.item === 2239 || [123, 147].includes(goal.quest)).map(({ goal }) => `${goal.t} ${goal.quest || goal.item}`), [], 'no Schedule, Collector or Manhunt goal');
});


// Avtom (#280): "Kill Ribchaser (rare) or Redridge Brute for Iron Pike" led to
// the Redridge Mongrels' camp, where no Brute stands. Ribchaser, a rare, shares
// the Mongrels' spawn points and drops the quest's Iron Pike and Iron Rivet at
// 80%, the common Brutes, Mystics, Bashers and Drudgers at 65%: the highest
// chance put the rare first and the arrow led to its camp. A rare is passed
// over for the common droppers beside it, as elites are.

test(`${LOCH_MODAN}: Avtom's report (#280): Iron Pike and Iron Rivet lead to the gnolls that drop them, not to the rare Ribchaser's camp among the Mongrels`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const ribchaser = 14271;
	const camp = refData().spawns('npc', ribchaser).filter((s) => s.map === 1433).flatMap((s) => s.pts);
	assert.ok(camp.length, 'Ribchaser spawns in Redridge Mountains');
	for (const item of [2856, 1013]) {
		const i = at(list, `item ${item}`, (g) => g.t === 'collect' && g.quest === 89 && g.item === item);
		const g = list[i].goal;
		assert.notEqual(g.from, 'Ribchaser', `item ${item} names a common dropper, not the rare`);
		assert.notEqual(g.fromAlso, 'Ribchaser');
		assert.equal(g.fromRank, undefined, `item ${item} names a common dropper (rank ${g.fromRank})`);
		const dropper = new Set(Object.keys(refData().item(item).drops.npc).map(Number).filter((id) => id !== ribchaser));
		const spawns = [...dropper].flatMap((id) => refData().spawns('npc', id).filter((s) => s.map === 1433).flatMap((s) => s.pts));
		const near = (a, pts, r) => pts.some(([x, y]) => yards({ map: 1433, x: a.x, y: a.y }, { map: 1433, x, y }) <= r);
		const points = [g, ...(g.spots || []).filter((s) => !s.alt)];
		for (const p of points) {
			assert.ok(!near(p, camp, 60), `item ${item}: ${p.x},${p.y} is in Ribchaser's camp`);
			assert.ok(near(p, spawns, 120), `item ${item}: ${p.x},${p.y} is by a common dropper`);
		}
	}
});


// nikilok (#1339): "not clickable" two yards from the arrow. The Discarded Fishing Toolbox that
// offers Silver of the Waves lies at one of four places on the loch bed; the data knew one, so a
// player whose toolbox was at another stood at an empty spot with nowhere else to look. The
// correction places all four (players' recordings), and the goal's spawn areas cover each.

test(`${LOCH_MODAN}: nikilok's report (#1339): Silver of the Waves' toolbox is looked for at all four places players took it`, { skip }, (t) => {
	const taken = [[48.06, 39.7], [45.69, 43.36], [48.74, 54.42], [50.63, 53.29]];
	const fix = ((loadCorrections().objects || {})[665289] || {}).addSpawns;
	assert.ok(fix && fix[1432], 'forever-db places the toolbox on the loch bed');
	for (const [x, y] of taken) assert.ok(fix[1432].pts.some(([px, py]) => Math.hypot(px - x, py - y) <= 0.3), `the correction has the place ${x},${y}`);
	const list = goals(LOCH_MODAN);
	const { goal } = list[at(list, 'accept 86614 (Silver of the Waves)', is('accept', 86614))];
	assert.equal(goal.object, 665289, 'the toolbox offers the quest itself');
	const known = refData().spawns('object', 665289).filter((s) => s.map === 1432).flatMap((s) => [...s.pts, ...(s.more || [])]);
	if (known.length < taken.length) return t.skip(`data/forever predates the toolbox correction (${known.length} place): rebuild it`);
	for (const [x, y] of taken) {
		const pt = { map: 1432, x, y };
		assert.ok([goal, ...(goal.spots || [])].some((o) => yards({ map: 1432, x: o.x, y: o.y }, pt) <= (o.r || 15) + 1), `${x},${y} lies in one of the goal's spots: ${JSON.stringify(goal.spots)}`);
	}
});


// scalatrava (#1352): "can't pick up the Twilight Tome". The tome in the Master's Glaive offers
// It's All Fun and Games Until... (98042) only once The Twilight Camp (949) is handed in to it (every
// one of 19 people in the recordings took it seconds after that hand-in), and the step sent players
// to it for 98042 first.

test(`${DARKSHORE_RETURN}: scalatrava's report (#1352): the Twilight Tome's quest is taken after The Twilight Camp is handed in to it`, { skip }, () => {
	const fix = (loadCorrections().quests[98042] || {}).set || {};
	assert.deepEqual([fix.pre, fix.preAny], [[949], [949]], 'forever-db: 98042 comes after 949');
	const list = goals(DARKSHORE_RETURN);
	const accept = at(list, 'accept 98042', is('accept', 98042));
	assert.ok(at(list, 'turnin 949 (the tome)', is('turnin', 949)) < accept, 'The Twilight Camp is handed in to the tome before its next quest is taken');
	const { goal } = list[accept];
	if (refData().quests[98042].pre.includes(949)) assert.ok((goal.pre || []).includes(949), `the accept waits for 949: ${JSON.stringify(goal.pre)}`);
});


// --- Elemental Bracers (Tazul | Robin, #391): the step asked only for the
// Divined Scroll, which the Divining Scroll makes from five Intact Elemental
// Bracers. With no goal for the bracers, the target button had no elementals
// to target and the bracers were not counted. The bracer goal is optional:
// the Divined Scroll holds the step.

for (const guide of [ASHENVALE, WETLANDS]) test(`${guide}: Tazul's report: Elemental Bracers counts the five bracers before the Divined Scroll`, { skip }, () => {
	// Ashenvale fix round (2026-11-20): the quest is on 06-ashenvale's south-east loop again; 06-wetlands keeps a catch-up step.
	const list = goals(guide);
	const bracers = at(list, 'collect 12220', (g) => g.t === 'collect' && g.item === 12220);
	const scroll = at(list, 'collect 5455', (g) => g.t === 'collect' && g.item === 5455 && g.quest === 1016);
	assert.equal(list[bracers].goal.count, 5);
	assert.equal(list[bracers].goal.quest, undefined, 'counted in the bags: the Divining Scroll uses them up');
	assert.equal(list[bracers].goal.optional, true, 'a scroll made before the step does not wait on bracers it used up');
	assert.ok(bracers < scroll && list[bracers].s === list[scroll].s, 'the bracers come first, in the same step');
});


// --- Harvesting the Harvesters (Smuve, #298): the Precessive Autocognition
// Assembly that starts it drops about once in 900 kills of the Molsen Farm
// golems and watchers (Forever's quest data, item 255155: 161 of 187,474 Harvest
// Watchers, 54 of 46,307 Rusty Harvest Golems, checked 2026-10-17). The loot
// and the accept are optional goals of the farm step, so it does not wait for
// a drop most players never see; the turn-in at Saldean's Farm is plain and
// holds only a player who looted it.

test(`${WESTFALL}: Smuve's report (#298): the Molsen Farm step does not wait for the Precessive Autocognition Assembly; with one, it is handed in at Saldean's`, { skip }, () => {
	const pack = buildSimPack([WESTFALL]);
	try {
		const g = pack.guides[0];
		// The simulated player kills the farm's golems for Ozwin's parts (92909).
		// Without the Assembly it never drops; with it, it is looted and
		// right-clicked there. Recorded: the farm step's goals for the Assembly
		// and its quest, and where Harvesting the Harvesters is handed in.
		const watch = (assembly) => `
			local E, w = Polestar.Engine, stub.world
			local farm, turnedIn = false, false
			local addItem, progress, turnIn = w.addItem, w.progress, w.turnIn
			w.addItem = function(item, ...)
				if item == 255155 and not ${assembly} then return end
				return addItem(item, ...)
			end
			w.progress = function(q, ...)
				if q == 92909 and not farm then
					farm = {}
					if ${assembly} then
						addItem(255155, 1)
						w.accept(92910, {}, "Harvesting the Harvesters")
						stub.advance(0.6)
					end
					for _, v in ipairs(E.GetStepView(E.GetStepIndex()).goals) do
						if v.quest == 92910 or v.item == 255155 then farm[#farm + 1] = v.t .. " " .. tostring(v.optional) end
					end
				end
				return progress(q, ...)
			end
			w.turnIn = function(q, ...)
				if q == 92910 then
					turnedIn = E.GetStepView(E.GetStepIndex()).title
					if not w.log[q] then return end
				end
				return turnIn(q, ...)
			end
			${SIMULATE}
			emit({ farm = farm, turnedIn = turnedIn, done = C_QuestLog.IsQuestFlaggedCompleted(92910) })`;
		for (const assembly of [false, true]) {
			const [out, got] = playGuide(pack, g, { race: 'Human', faction: 'Alliance', cls: 'WARRIOR', script: watch(assembly) });
			const who = assembly ? 'with the Assembly' : 'without the Assembly';
			assert.equal(out.stuck, undefined, `${who}: not stuck: ${JSON.stringify(out.stuck)}`);
			assert.ok(out.done, `${who}: plays to the end`);
			assert.deepEqual(got.farm, ['collect true', 'accept true'], `${who}: the Assembly and its accept are optional goals of the farm step`);
			assert.equal(got.done, assembly, `${who}: Harvesting the Harvesters ${assembly ? 'is' : 'is not'} handed in`);
			assert.equal(got.turnedIn, assembly ? "Saldean's Farm" : false, `${who}: ${assembly ? "handed in at the Saldean's Farm step" : 'nothing is handed in'}`);
		}
	} finally {
		pack.dispose();
	}
});


// --- Flight to Auberdine (Pynte, #402, #403): Vesprystus flies you to
// Auberdine for free once you have the quest ("speak with me again when you
// are ready to fly"), so the guide takes his flight, not the boat. Return to
// Nessa (6343) is taken from Laird and handed to Nessa in Rut'theran by every
// class (Druids on their own Rut'theran stop).
test(`${TELDRASSIL}: Pynte's report: Flight to Auberdine is flown with Vesprystus, not the boat, and Return to Nessa is handed in (#402, #403)`, { skip }, () => {
	for (const cls of ['WARRIOR', 'HUNTER', 'ROGUE', 'PRIEST', 'DRUID']) {
		const list = goals(TELDRASSIL).filter(forClass(cls));
		const take = at(list, 'accept 6342 (Flight to Auberdine)', is('accept', 6342));
		const travel = list.slice(take + 1).find(({ goal }) => ['goto', 'fly', 'hearth'].includes(goal.t));
		assert.ok(travel && travel.goal.t === 'fly' && travel.goal.location === 'Auberdine', `${cls}: the travel after accepting 6342 is the flight to Auberdine`);
		const give = at(list, 'turnin 6342 (Flight to Auberdine)', is('turnin', 6342));
		assert.ok(list.indexOf(travel) < give, `${cls}: 6342 is handed in after the flight`);
		assert.ok(!list.slice(take, give).some(({ goal }) => goal.t === 'goto'), `${cls}: no walk to a boat between taking 6342 and handing it in`);
		const back = at(list, 'accept 6343 (Return to Nessa)', is('accept', 6343));
		assert.ok(give < back, `${cls}: Return to Nessa is taken from Laird after 6342`);
		assert.ok(back < at(list, 'turnin 6343 (Return to Nessa)', is('turnin', 6343)), `${cls}: Return to Nessa is handed in`);
	}
});


// --- Gnoll Paws (Bashidian Twotao, #385): Westfall's Gnoll Paws had no
// point, so the arrow searched every camp of every Gnoll Paw dropper in the
// zone, down to the level 16-19 Bandits, Taskmasters and Mystics in the
// south. A quest item whose droppers span level bands is hand-placed on the
// low ones the step means: the arrow leads to a camp of droppers at most two
// levels above the quest, not a search over the whole zone. The same
// held for Westfall's north coast murlocs, Darkshore's crawlers and
// threshers below Auberdine, the Barrens' plainstriders by the Crossroads,
// Silverpine's worgs and Vile Fins by the Yoricks' house and Hillsbrad's
// bears and lions west of Tarren Mill.
// (#1415: Westfall's murloc gills and eyes moved to a loop along the whole north coast, data/places.json's
// 385-westfall-murloc-gills path; their own test checks the loop stays on the north coast.)
const BY_LEVEL = [
	[WESTFALL, 725, 102],
	[DARKSHORE, 5385, 983],
	[DARKSHORE, 5412, 1001],
	['forever/horde/02-the-barrens.guide', 5087, 844],
	[SILVERPINE, 3164, 429],
	[SILVERPINE, 730, 91920],
	[HILLSBRAD_HORDE, 3476, 496],
	[HILLSBRAD_HORDE, 3496, 501],
];

test("Bashidian Twotao's report (#385): a quest drop from droppers of several level bands leads to the low ones' camp, not over the whole zone", { skip }, () => {
	for (const [guide, item, quest] of BY_LEVEL) {
		// The step that does the work: an along list (the Barrens' beaks, worked on the way, #1135) has
		// its place on the finish step.
		const list = working(goals(guide));
		const { goal } = list[at(list, `${guide} collect ${item}`, (g) => g.t === 'collect' && g.item === item && g.quest === quest)];
		const qlvl = refData().quest(quest).level;
		const what = `${guide} collect ${item} (quest ${quest}, level ${qlvl})`;
		assert.ok(located({ goal }) && !goal.spread, `${what} has a point and is no zone-wide search`);
		const droppers = Object.keys(refData().item(item).drops.npc).map((id) => refData().npc(Number(id))).filter((n) => n && n.spawns && n.spawns[goal.map]);
		const here = droppers.filter((n) => n.spawns[goal.map].pts.some((p) => Math.hypot(p[0] - goal.x, p[1] - goal.y) < 3));
		assert.ok(here.length && here.every((n) => n.level <= qlvl + 2), `${what} leads to droppers at most two levels above the quest (${here.map((n) => `${n.name} ${n.level}`).join(', ')})`);
	}
	const paws = goals(WESTFALL).find(({ goal }) => goal.t === 'collect' && goal.item === 725).goal;
	assert.ok(paws.y < 35, `the Gnoll Paws lead into the north hills (${paws.x},${paws.y})`);
});


// --- The walk into Westfall (Pynte, #416): every start guide reaches
// Westfall on foot down the road from Elwynn, past the Jansen Stead and
// Saldean's Farm. The guide went to Sentinel Hill first and then back north
// to those farms. Their quests and Report to Gryan Stoutmantle are taken on
// the way south, so the hill is reached with them and the road in is walked
// one way; Elwynn ends at Deputy Rainer on that road, not at the hill.

test(`${WESTFALL}: Pynte's report (#416): the farm quests and Report to Gryan Stoutmantle are taken on the road in, before Sentinel Hill`, { skip }, () => {
	const list = goals(WESTFALL);
	const report = at(list, 'turnin 109', is('turnin', 109));
	const hill = list[report];
	assert.equal(hill.goal.npc, 234, 'Report to Gryan Stoutmantle is handed to Gryan');
	assert.equal(hill.step, list[at(list, "Gryan's first goal", (g) => g.npc === 234)].step, 'Report to Gryan Stoutmantle is handed in on the first Sentinel Hill stop');
	for (const q of [109, 36, 151, 64, 9, 22, 92909]) {
		// On Westfall's map: Dwarves and Gnomes take Report to Gryan Stoutmantle from Deputy Rainer at the end of east Elwynn.
		const i = at(list, `accept ${q}`, (g) => is('accept', q)(g) && g.map === hill.goal.map);
		assert.ok(i < report, `${q} is taken before Sentinel Hill`);
		assert.ok(list[i].goal.y < hill.goal.y - 10, `${q} is taken north of the hill, on the road in`);
	}
	assert.ok(at(list, 'turnin 36', is('turnin', 36)) < report && at(list, 'accept 38', is('accept', 38)) < report, 'Westfall Stew is handed to Salma on the way south');
	// The road in runs south: no step before the hill sends the arrow back north.
	const before = list.slice(0, report).filter(located).filter(everyone);
	before.forEach((g, i) => i && g.step !== before[i - 1].step && assert.ok(g.goal.y >= before[i - 1].goal.y - 3, `${g.step.title} is not north of ${before[i - 1].step.title}`));
	const elwynn = goals(ELWYNN).filter(everyone);
	const rainer = elwynn[at(elwynn, 'accept 109 from Deputy Rainer', (g) => g.t === 'accept' && g.quest === 109 && g.npc === 963)].goal;
	// Elwynn's last stop is the Westbrook Garrison on the road west (Deputy Rainer, or Sergeant De Vries beside him).
	const last = elwynn.filter(located).at(-1).goal;
	assert.ok(yards(last, rainer) < 50, `Elwynn ends by Deputy Rainer on the road west, not at the hill: ${last.t} ${last.quest} at ${last.npcName || last.npc}`);
	assert.ok(!elwynn.some(({ goal }) => goal.t === 'getfp' && goal.node === hill.step.goals.find((g) => g.t === 'getfp').node), 'Elwynn leaves the Sentinel Hill flight path to Westfall');
});


// Final route review 0.3.6: Report to Gryan Stoutmantle (109) is for every Alliance race, and Farmer Furlbrow gives it on the
// road in; Night Elves and Skyborne passed him without it (Humans have it from Deputy Rainer, Dwarves and Gnomes from Marshal
// Dughan). Every race takes it before its first Sentinel Hill stop and hands it to Gryan there.
test(`${WESTFALL}: Report to Gryan Stoutmantle for every race, Night Elves and Skyborne from Farmer Furlbrow`, { skip }, () => {
	for (const race of ['Human', 'Dwarf', 'Gnome', 'NightElf', 'Skyborne']) {
		const mine = goals(WESTFALL).filter(({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.races || o.races.includes(race)));
		const take = mine.findIndex(({ goal }) => is('accept', 109)(goal));
		const hand = mine.findIndex(({ goal }) => is('turnin', 109)(goal));
		assert.ok(take >= 0 && hand > take, `${race}: takes it, then hands it in`);
		assert.equal(mine[hand].goal.npc, 234, `${race}: to Gryan Stoutmantle`);
		assert.ok(mine.slice(0, hand).every(({ goal }) => goal.npc !== 234), `${race}: on the first Sentinel Hill stop`);
		if (race === 'NightElf' || race === 'Skyborne') assert.equal(mine[take].goal.npc, 237, `${race}: from Farmer Furlbrow`);
	}
});


// Final route review 0.3.6: Stormpike's Delivery (353, 1050 XP) follows Elmore's Task (1097) at Grimand Elmore, whom Humans
// visit before the boat; its ender, Mountaineer Stormpike, is on 03-loch-modan's first Algaz Station stop.
test(`${WESTFALL} / ${LOCH_MODAN}: Stormpike's Delivery taken with Elmore's Task's hand-in, handed to Stormpike at the Algaz Station`, { skip }, () => {
	const west = goals(WESTFALL);
	const elmore = at(west, 'turnin 1097', is('turnin', 1097));
	const take = at(west, 'accept 353', is('accept', 353));
	assert.ok(take > elmore && west[take].s === west[elmore].s, 'taken from Grimand Elmore right after Elmore\'s Task');
	const loch = goals(LOCH_MODAN);
	const hand = at(loch, 'turnin 353', is('turnin', 353));
	assert.ok((loch[hand].step.when || []).some((p) => p.k === 'onquest' && !p.neg), 'only for a character carrying it');
	assert.ok(hand < at(loch, 'turnin 307 (Filthy Paws)', is('turnin', 307)), 'on the first Algaz Station stop');
});


// Alliance 12-30 bracket review 0.3.6: Keeper of the Flame (103, 1150 XP): its Flasks of Oil drop from Westfall's Harvest
// Watchers without the quest; 02-westfall says to keep five, 03-loch-modan's lighthouse stop takes and hands it in at
// once, only for a player carrying them.
test(`${WESTFALL} / ${LOCH_MODAN}: Keeper of the Flame's flasks kept from the Harvest Watchers, handed to Captain Grayson on the lighthouse stop`, { skip }, () => {
	const west = goals(WESTFALL);
	const keep = at(west, 'collect 814', (g) => g.t === 'collect' && g.item === 814);
	assert.ok(west[keep].goal.optional && west[keep].s === west[at(west, 'kill 114', (g) => g.t === 'kill' && g.npc === 114)].s, 'an optional keep-five line on the Harvest Watchers step');
	const loch = goals(LOCH_MODAN);
	const take = at(loch, 'accept 103', is('accept', 103));
	const hand = at(loch, 'turnin 103', is('turnin', 103));
	assert.ok(loch[take].s === loch[hand].s && take < hand, 'taken and handed in on one step');
	assert.ok((loch[hand].step.when || []).some((p) => p.k === 'has' && !p.neg && p.item === 814), 'only for a player carrying the flasks');
	assert.equal(loch[hand].s, loch[at(loch, 'turnin 104', is('turnin', 104))].s + 1, 'right after Old Murk-Eye, at the lighthouse');
});


// Alliance 12-30 bracket review 0.3.6: Thor's free flight takes Humans to Stormwind at about 13 for Osric Strang in Old Town,
// where Ilsa Corbin, Harry Burlguard and Bartleby stand, and back past Cathedral Square, where High Priestess Laurena is.
// Human Warriors' Defensive Stance and Human Priests' Divine Grace are done on that visit, not on a detour at about 16.
test(`${WESTFALL}: Human Warriors' Defensive Stance and Human Priests' Divine Grace on the Thor flight's Stormwind visit`, { skip }, () => {
	const list = goals(WESTFALL);
	const osric = at(list, 'turnin 6281', is('turnin', 6281));
	const dungar = at(list, 'turnin 6261', is('turnin', 6261));
	const stance = at(list, 'turnin 1665', is('turnin', 1665));
	const grace = at(list, 'turnin 94774', is('turnin', 94774));
	assert.ok(osric < stance && stance < at(list, 'accept 399 (Baros)', is('accept', 399)), 'Defensive Stance in Old Town, right after Osric');
	assert.ok(at(list, 'accept 399 (Baros)', is('accept', 399)) < grace && grace < dungar, 'Divine Grace on Cathedral Square, before the gryphon back');
	assert.equal(list.filter(({ goal }) => is('turnin', 1665)(goal)).length, 1, 'no second Defensive Stance stop at the end of the guide');
});


// --- Handful of Oats (Xaden Ryan, #621): the oats were the first step's last
// goal, unplaced, so before Saldean's the arrow searched every Sack of Oats
// in the zone, down to Moonbrook, and the far sacks were empty. They are
// gathered on the return to the Jansen Stead, in its fields, beside the
// turn-in. This compile (tools/lib/dsl) has no players' recorded areas, which
// once grew the farms into one zone-wide search in the shipped pack: forge's
// recorded_areas keeps the author's point at a farm players use (forge-guide
// recorded_areas.rs, #621), and the forge-judge seed of this case checks it.
test(`${WESTFALL}: Xaden Ryan's report (#621): the oats are gathered in the Jansen Stead's fields on the way back, not searched over the zone on the road in`, { skip }, () => {
	const list = goals(WESTFALL);
	const oats = at(list, 'collect 1528', (g) => g.t === 'collect' && g.item === 1528);
	const turnin = at(list, 'turnin 151', is('turnin', 151));
	assert.ok(oats > at(list, 'turnin 109', is('turnin', 109)), 'the oats are not gathered on the road in, before Sentinel Hill');
	assert.ok(oats < turnin && list[oats].step === list[turnin].step, 'the oats are gathered on the turn-in stop, before Verna');
	const { goal } = list[oats];
	assert.ok(located(list[oats]) && !goal.spread, 'the oats have a point and are no zone-wide search');
	assert.ok(yards(goal, list[turnin].goal) < 250, `the oats lead into the Jansen Stead's fields (${goal.x},${goal.y})`);
});


// --- Flow audit (2026-11-07): Westfall's north loop came back to Saldean's
// in its middle for two hand-ins, then went west for the livers and the
// vulture meat, north again, and back to Saldean's a second time; Dwarves,
// Gnomes, Night Elves and Skyborne walked up to the Jansen Stead's well alone
// before the loop. Now one loop from Sentinel Hill: the Molsen Farm fields
// (watchers, okra, livers, snouts, vulture meat), the Defias by Jangolode
// Mine, the north hills and coast, the Jansen Stead (oats and well), then
// every Saldean's hand-in at once on the way back to the hill.
// Route review (2026-11-08, W3; #1415): the loop's two long "kill these as you meet them" lists (twelve goals,
// then five) made players flip between the two steps to find what came next (the most frequent manual moves on
// 0.3.4, 32 people). The same walk is now one target per step in walking order: the Defias fields, Molsen Farm's
// well, the gnoll hills, the murloc coast, Furlbrow's Wardrobe, the Jansen Stead, then the Harvest Watchers.
// Level tidy 0.4.0: the Harvest Watchers (14-15) came right after the well, where players were at 13 (recordings:
// 25th percentile 13.3, 18 people died there); their biggest field lies between the Jansen Stead and Saldean's Farm,
// so they are killed on the walk back south, after the loop's other quests, at about 14 (25th percentile 14.3-14.5).
// The livers, the vulture meat and the bandanas, which drop all over the loop, are worked in the background with a
// finish step before their hand-in.
test(`${WESTFALL}: flow audit: one north loop, one target per step in walking order, Saldean's handed in once on the way back`, { skip }, () => {
	const list = working(goals(WESTFALL));
	const collects = (item) => (g) => g.t === 'collect' && g.item === item;
	const paws = at(list, 'the Gnoll Paws', collects(725));
	for (const [what, item] of [['the Goretusk Snouts', 731], ['the Okra', 732]]) {
		assert.ok(list.filter(({ goal }) => collects(item)(goal)).length === 1, `${what} listed once`);
	}
	assert.ok(at(list, 'the Goretusk Snouts', collects(731)) < paws, 'the Goretusk Snouts before the north hills');
	const watchers = at(list, 'the Harvest Watchers', (g) => g.t === 'kill' && g.quest === 9);
	assert.equal(list[at(list, 'the Okra', collects(732))].step, list[watchers].step, 'the Okra with the Harvest Watchers');
	const order = [
		['the Defias Trappers', (g) => g.t === 'kill' && g.quest === 12 && g.npc === 504],
		["Molsen Farm's well", collects(254547)],
		['the Gnoll Paws', collects(725)],
		['the murloc gills', collects(254548)],
		["Furlbrow's Wardrobe", collects(841)],
		['the oats', collects(1528)],
		['the Harvest Watchers', (g) => g.t === 'kill' && g.quest === 9],
	].map(([what, pred]) => [what, at(list, what, pred)]);
	order.forEach(([what, i], k) => k && assert.ok(i > order[k - 1][1] && list[i].step !== list[order[k - 1][1]].step, `${what} in its own step after ${order[k - 1][0]}`));
	const steps = compiled(WESTFALL).steps;
	const background = new Set(JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.filter((r) => r.background).map((r) => `${r.at.quest}.${r.at.objective}`));
	for (const [item, quest] of [[723, 22], [729, 38], [829, 153]]) {
		const bg = steps.find((st) => st.along && st.goals.some((g) => g.t === 'collect' && g.item === item));
		assert.ok(bg && bg.goals.every((g) => background.has(`${g.quest}.${g.oi}`)), `item ${item} is worked in the background (data/guide-fixes.json)`);
		const finish = at(list, `the finish step of ${item}`, collects(item));
		assert.ok(finish < at(list, `turnin ${quest}`, is('turnin', quest)), `item ${item} has a finish step before quest ${quest}'s hand-in`);
	}
	const oats = order.at(-2)[1];
	const saldean = list[at(list, 'turnin 9', is('turnin', 9))].step;
	for (const q of [9, 92909, 38, 22]) {
		const i = at(list, `turnin ${q}`, is('turnin', q));
		assert.ok(i > oats, `turnin ${q} after the Jansen Stead`);
		assert.equal(list[i].step, saldean, `turnin ${q} on the one Saldean's stop after the loop`);
	}
	assert.ok(at(list, 'turnin 9', is('turnin', 9)) < at(list, 'turnin 12', is('turnin', 12)), 'then Sentinel Hill');
	assert.equal(list[at(list, 'the Jansen Stead well', collects(254546))].step, list[oats].step, 'the well vial with the oats');
	assert.deepEqual(steps.filter((st) => st.along && !st.goals.every((g) => background.has(`${g.quest}.${g.oi}`))).map((st) => st.title), [], 'no along-the-way lists but the background ones');
});


// --- Battleworn Axe (Tazul | Robin, #340): the axes were collected east of
// Alther's Mill, about ten normal Blackrock spawns that Tazul found too few
// and too slow to respawn. The camps at the south end of Galardell Valley,
// east of Stonewatch Keep, hold some forty, with no elite among them. The
// arrow leads there, on the way south-east from the mill, not to the mill.
// Galardell Valley's own gnolls (Solomon's Law, Fangore) are out of the route
// since #979: 22-26 at about 21 (#977).
test(`${REDRIDGE}: Tazul's report (#340): the Battleworn Axes lead to the Blackrock camps east of Stonewatch Keep, not to Alther's Mill`, { skip }, () => {
	const { point } = makeProjector(refData().mapFrames);
	const list = goals(REDRIDGE);
	const axes = at(list, 'Battleworn Axe', (g) => g.t === 'collect' && g.item === 3014);
	const { goal } = list[axes];
	assert.ok(at(list, "Alther's Mill tarantulas", is('kill', 98386)) < axes, "after Alther's Mill, on the way south-east");
	// Galardell Valley comes after the camps, on the way back west (Redridge is entered at about 24.5 since
	// Duskwood's first loop comes first, 2026-11-07); Fangore at the valley's north end on the same loop.
	assert.ok(!list[axes].step.goals.some((g) => g.t === 'level'), 'no top-up at the camps');
	assert.ok(list.every(({ goal: g }, i) => g.quest !== 91 || g.t === 'accept' || i > axes), "Solomon's Law's pendants after the camps");
	assert.ok(list.every(({ goal: g }, i) => g.quest !== 180 || g.t === 'accept' || i > axes), "Fangore's paw after the camps");
	const here = point(goal.map, goal.x, goal.y, goal.f || 'l');
	const near = { normal: 0, elite: 0 };
	for (const id of Object.keys(refData().item(3014).drops.npc)) {
		const npc = refData().npc(Number(id));
		for (const s of refData().spawns('npc', Number(id)).filter((sp) => sp.map === goal.map)) {
			for (const p of s.pts) {
				const q = point(s.map, p[0], p[1], s.f);
				if (Math.hypot(q.wx - here.wx, q.wy - here.wy) < 150) near[npc && npc.rank ? 'elite' : 'normal']++;
			}
		}
	}
	assert.equal(near.elite, 0, 'no elite axe carrier within 150 yd of the arrow');
	assert.ok(near.normal >= 20, `at least 20 normal axe carriers within 150 yd (${near.normal})`);
});


// --- Making Do (Nittepitte, #453): Baros Alexston offers Making Do only to a
// player who handed him Expanding Horizons (97914), taken at the end of
// Darkshore. The project data has no prerequisite for it, and the sources
// disagree, so the accept and its turn-in in Auberdine (on 06-wetlands' boat
// trip to Ashenvale since the 2026-11-07 Alliance 20-30 re-order) are
// optional: a player without Expanding Horizons is not held at Baros or
// Thundris.
test(`Nittepitte's report (#453): Making Do is optional in Redridge and on the way back through Auberdine, and taken only after Expanding Horizons is handed in`, { skip }, () => {
	const list = goals(ASHENVALE);
	const take = at(list, 'accept 97926', is('accept', 97926));
	assert.ok(list[take].goal.optional, 'accept 97926 is optional');
	assert.ok(at(list, 'turnin 97914', is('turnin', 97914)) < take, 'Expanding Horizons is handed in first');
	const auberdine = goals(WETLANDS);
	const back = auberdine[at(auberdine, 'turnin 97926', is('turnin', 97926))];
	assert.ok(back.goal.optional || (back.step.when || []).some((p) => p.k === 'onquest'), 'turnin 97926 holds nobody without it (optional, or only with it in the log: #1415)');
});


// Ioney (#524): "quest not available from Tarrel Rockweaver until completing
// 'Unrequited Love' first, which was in the questlog from earlier." Hollee's
// note (98461, Forever) is handed to Tarrel before he gives In Search of the
// Excavation Team (305); both are optional, so a player without the note is
// not held.

test(`${ASHENVALE}: Ioney's report (#524): Unrequited Love is handed to Tarrel Rockweaver before In Search of the Excavation Team, and taken in Auberdine before the boat`, { skip }, () => {
	// Hollee's note is taken in Auberdine on the Darkshore guide and carried through Ashenvale to
	// Menethil: the list is the chain from Darkshore.
	const list = ['03-darkshore', '03-loch-modan', '03-darkshore-return', '06-ashenvale'].flatMap((g) => goals(`forever/alliance/${g}.guide`));
	const take = at(list, 'accept 98461', is('accept', 98461));
	assert.equal(list[take].step, list[at(list, 'turnin 731 (Hollee in Auberdine)', is('turnin', 731))].step, 'taken from Hollee on the Auberdine stop');
	const give = at(list, 'turnin 98461', is('turnin', 98461));
	const excavation = at(list, 'accept 305', is('accept', 305));
	assert.ok(take < give && give < excavation, 'the note is taken, then handed in, then 305 is taken');
	assert.equal(list[give].step, list[excavation].step, 'the hand-in is in the same Menethil step as 305');
	assert.ok(list[take].goal.optional && list[give].goal.optional, 'both goals are optional');
});


// Ioney (#614): "No Oozes at the two spots in the east". Digging Through the
// Ooze sends the player to the oozes at Ironbeard's Tomb (its quest text), but
// the step searched every ooze spawn of the Wetlands, 21 spots from Menethil
// to the eastern hills, and started in the east. The arrow now takes the tomb.

test(`${ASHENVALE}: Ioney's report (#614): Sida's Bag is searched for at Ironbeard's Tomb, not at the oozes across the Wetlands`, { skip }, () => {
	const list = goals(ASHENVALE);
	// The step that searches for the bag, not the passive `along` list before it.
	const { goal } = list[at(working(list), 'collect 3349', (g) => g.t === 'collect' && g.item === 3349 && g.quest === 470)];
	const tomb = ({ x, y }) => x >= 42 && x <= 49 && y >= 23 && y <= 30;
	assert.ok(goal.map === 1437 && tomb(goal), `the point ${goal.x},${goal.y} is at Ironbeard's Tomb`);
	const arrow = (goal.spots || []).filter((s) => !s.alt);
	assert.ok(arrow.length && arrow.every(tomb), `the arrow picks only the tomb: ${JSON.stringify(goal.spots)}`);
});


// Ioney (#617): "guide wants me to grind till level 28, i just reached level
// 27". The grind to 28 for Pilot Longbeard's quest (1179, from level 28) came
// at the Dragonmaw camp before the hearth to Menethil, so the hand-ins there
// (about 7,200 XP) never counted towards it. It now comes after them, at the
// same camp on the walk east to Dun Algaz.

test(`${WETLANDS}: Ioney's report (#617): Pilot Longbeard (level 28) is taken after the Wetlands hand-ins, a top-up to 28 only between them, and the 20-24 guide has no grind for it`, { skip }, () => {
	const low = goals(ASHENVALE);
	assert.ok(!low.some(({ goal }) => is('accept', 1179)(goal)), 'Pilot Longbeard is not in the 20-24 guide');
	assert.ok(!low.some(({ goal }) => goal.t === 'level' && goal.level >= 25), 'the 20-24 guide has no grind to 25 or more');
	const list = goals(WETLANDS);
	const take = at(list, 'accept 1179', is('accept', 1179));
	const home = at(list, 'turnin 98221', is('turnin', 98221));
	assert.ok(home < take, 'the Wetlands hand-ins count before Pilot Longbeard');
	const grind = list.findIndex(({ goal }) => goal.t === 'level' && goal.level === 28);
	if (grind >= 0) assert.ok(home < grind && grind < take, 'a top-up to 28 comes after the Wetlands hand-ins, before Pilot Longbeard');
});


// Pynte (#327): "Timberling Seeds quest points me to the north of Teldrassil
// instead of just around the quest giver." XrayAlpha's diagnosis: QuestieDB's
// server drop table gives the Elder Timberling (level 10) 100% for the seed and
// the Timberlings round Denalan (level 5) 37%, so only the Elder counted as
// likely and the arrow went 1,400 yards north. A dropper 3 or more levels above
// the quest no longer sets the likely-dropper bar where it would crowd out the
// ones near the quest's level (resolve.js, levelSplit). The Southsea Kidnapper
// stood alone on Pirate Hats Ahoy! with pfQuest's 50% against 10% for the other
// pirates; it does not drop the hat (corrections.json removeDrops). Both tests
// are XrayAlpha's.

test(`${TELDRASSIL}: Pynte's report (#327): the Timberling Seed arrow stays round Denalan with the Timberlings, not with the Elder Timberlings in the north`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const { goal } = list[at(list, 'the Timberling Seed collect', (g) => g.t === 'collect' && g.quest === 918 && g.item === 5168)];
	const ids = (goal.fromNpcs || []).map((n) => n.npc);
	assert.notEqual(goal.from, 'Elder Timberling', 'the goal names the Timberlings, not the Elder');
	assert.ok(ids.includes(2022), `the Timberlings (2022) are among the droppers (${ids.join(', ')})`);
	assert.ok(!ids.includes(2030), 'the Elder Timberling (2030) is not');
	const denalan = { map: 1438, x: 60.9, y: 68.49 };
	assert.ok(yards(goal, denalan) <= 150, `the arrow at ${goal.x},${goal.y} is by Denalan, not ${Math.round(yards(goal, denalan))} yd off`);
});


// --- Teldrassil (#555): Soft Saber Pelts (87288) accepted from Aldia on first Dolanaar
// stop so both Nightsaber quests are done in one east loop
test(`${TELDRASSIL}: #555: Soft Saber Pelts accept comes before Zenn's Bidding turn-in, so both Nightsaber quests share the first east loop`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const accept87288 = list.find(({ goal }) => goal.t === 'accept' && goal.quest === 87288);
	const turnin488 = list.find(({ goal }) => goal.t === 'turnin' && goal.quest === 488);
	assert.ok(accept87288, 'accept 87288 is in the guide');
	assert.ok(accept87288.s < turnin488.s, 'accept 87288 (Soft Saber Pelts) comes before turnin 488 (Zenn\'s Bidding), not after it');
	// Both collect goals are in the same step
	const coll488 = list.find(({ goal }) => goal.t === 'collect' && goal.quest === 488 && goal.item === 3409);
	const coll87288 = list.find(({ goal }) => goal.t === 'collect' && goal.quest === 87288);
	assert.ok(coll87288, 'collect 280087 quest 87288.1 is in the guide');
	assert.equal(coll488.s, coll87288.s, 'Nightsaber Fang (488.1) and Nightsaber Pelt (87288.1) are in the same step');
});


// --- Teldrassil (#619): Ferocitas drops the Gnarlpine Necklace, and Tallonkai's
// Jewel is only in the bags once the necklace is opened.
test(`${TELDRASSIL}: #619: the Gnarlpine Necklace is looted from Ferocitas before the jewel is collected`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const necklace = at(list, 'collect 8049 (Gnarlpine Necklace)', (g) => g.t === 'collect' && g.item === 8049 && !g.quest);
	const jewel = at(list, 'collect 8050 quest 2459 (Tallonkai\'s Jewel)', (g) => g.t === 'collect' && g.item === 8050 && g.quest === 2459);
	assert.ok(necklace < jewel, 'the necklace comes before the jewel');
	assert.equal(list[necklace].s, list[jewel].s, 'on the Ferocitas step');
	assert.ok(located(list[necklace]), 'the arrow leads to Ferocitas for the necklace');
});


// --- Flow audit (2026-11-07): Teldrassil killed Ferocitas' mystics, went on
// to the Oracle Glade, Ursal and Lake Al'Ameth, then walked back east to the
// same camp for Ferocitas' necklace and the jewel, and back to Dolanaar for
// Tallonkai alone. The necklace and the jewel come with the mystics; Tallonkai
// takes the jewel as the walk west to the Oracle Glade passes through
// Dolanaar (#1087). The guide's last step told Night Elves to take the boat to
// Stormwind before their own Darkshore guide: it goes, the boat is that guide's.
test(`${TELDRASSIL}: flow audit: Ferocitas' camp once, Tallonkai's jewel on the way through Dolanaar, no boat before Darkshore`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const mystics = at(list, 'kill 7235 (Gnarlpine Mystics)', (g) => g.t === 'kill' && g.quest === 2459);
	const jewel = at(list, 'collect 8050 (Tallonkai\'s Jewel)', (g) => g.t === 'collect' && g.item === 8050);
	assert.equal(list[jewel].s, list[mystics].s, 'the jewel on the mystics\' step');
	const tallonkai = at(list, 'turnin 2459', is('turnin', 2459));
	assert.ok(jewel < tallonkai, 'the jewel is handed in after the camp');
	assert.ok(tallonkai < at(list, 'accept 937 (The Enchanted Glade)', is('accept', 937)), 'on the way to the Oracle Glade, before Arynia');
	const { steps } = compiled(TELDRASSIL);
	assert.ok(!steps.some((st) => /boat/i.test(st.title || '')), 'no boat step in Teldrassil');
	assert.ok(steps.at(-1).goals.length > 0, 'the last step has something to do');
});


// --- Flow re-order (2026-11-07, #1087): Teldrassil sent players back and
// forth. Aldrassil -> north for The Balance of Nature's kills -> back to
// Ilthalaine -> north again to the cave; Dolanaar -> the Fel Cones east ->
// back to Dolanaar to train -> west; the Oracle Glade's moonwell visited three
// times before the Amethyst Phial was filled; two along lists. Now one trip
// north (kills, venom sacs, Iverron), the cones on the road east to Zenn after
// the west loop, training on the Dolanaar stop, the phial on arrival, a
// Warrior's Nessa Shadowsong on the first walk into Darnassus, and no along
// steps.
test(`${TELDRASSIL}: flow re-order: one trip north from Aldrassil, the cones on the road east, the phial on arrival, no along steps`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const { steps } = compiled(TELDRASSIL);
	assert.deepEqual(steps.filter((st) => st.along).map((st) => st.title), [], 'no along steps');
	const kills = at(list, 'kill 2032 (Mangy Nightsabers)', (g) => g.t === 'kill' && g.quest === 457);
	const sacs = at(list, 'collect 5166 (Webwood Venom Sacs)', (g) => g.t === 'collect' && g.quest === 916);
	assert.equal(list[sacs].s, list[kills].s, 'the north kills and the venom sacs in one step');
	assert.equal(list[at(list, 'turnin 457', is('turnin', 457))].s, list[at(list, 'turnin 916', is('turnin', 916))].s, 'The Balance of Nature handed in with the venom sacs');
	const cones = at(list, 'collect 3418 (Fel Cones)', (g) => g.t === 'collect' && g.quest === 489);
	assert.ok(at(list, 'turnin 483 (The Relics of Wakening)', is('turnin', 483)) < cones, 'the cones after the west loop');
	assert.equal(list[cones].s, list[at(list, 'turnin 489', is('turnin', 489))].s, 'the cones on Zenn\'s step');
	const relics = at(list, 'accept 483', is('accept', 483));
	assert.ok(list.some(({ goal, s }) => s === list[relics].s && goal.t === 'train' && goal.class), 'training on the Dolanaar stop that gives the relics');
	const phial = at(list, 'collect 18151 (Amethyst Phial)', (g) => g.t === 'collect' && g.quest === 7383);
	assert.equal(list[phial].s, list[at(list, 'accept 937', is('accept', 937))].s, 'the phial filled on the first moonwell stop');
	const warrior = list.filter(forClass('WARRIOR'));
	assert.ok(at(warrior, 'accept 6344 (Warrior)', is('accept', 6344)) < at(warrior, 'turnin 1684 (Elanaria)', is('turnin', 1684)), 'a Warrior takes Nessa Shadowsong on the first walk into Darnassus');
});


// Deadshot (#560): "Location for the furbolg camp showing way off of the
// location needed to satisfy the quest." QuestieDB lists four furbolg camps
// for How Big a Threat? (984); the data build kept the first, at 50.9,34.7
// north-east of Auberdine, so the quest's map marker sat 1,200 yards from the
// camp by the bears where the report completed it (39.77,57.07), and the
// guide's bare `complete 984` had no place of its own. The data now keeps the
// camp nearest the giver (data-questie.test.js) and the guide places the goal
// at that camp (39.9,53.9; pfQuest's area trigger 232).

test('forever/alliance/03-darkshore.guide: Deadshot\'s report (#560): How Big a Threat? points at the furbolg camp by the bears, not the one north-east of Auberdine', { skip }, () => {
	const list = goals(DARKSHORE);
	const { goal } = list[at(list, 'complete 984', is('complete', 984))];
	const completed = { map: 1439, x: 39.77, y: 57.07 };
	assert.equal(goal.map, 1439, 'the goal is on Darkshore');
	assert.ok(yards(goal, completed) <= 200, `the arrow at ${goal.x},${goal.y} is by the camp the report completed at, not ${Math.round(yards(goal, completed))} yd off`);
});


// Nittepitte (#613): "Since Collecting Kelp starts an RP events, it should be
// suggested to be turned in [...] before turning in Baited for Success."
// Handing in Collecting Kelp (112) starts William Pestle's brewing scene before
// he offers The Escape (114); cmangos classic-db's quest-end script runs it
// for 5 seconds. Helene and Jason stand on the lake shore on the way in, so
// they stay first, and Marshal Dughan's turn-ins, a few yards from William,
// fill the wait.

test(`${ELWYNN}: Nittepitte's report (#613): Marshal Dughan's turn-ins come between Collecting Kelp and The Escape, while William Pestle brews`, { skip }, () => {
	const list = goals(ELWYNN);
	const kelp = at(list, 'turnin 112', is('turnin', 112));
	const escape = at(list, 'accept 114', is('accept', 114));
	const dughan = at(list, 'turnin 39', is('turnin', 39));
	assert.ok(at(list, 'turnin 99131', is('turnin', 99131)) < kelp, 'Baited for Success is handed to Jason on the way in');
	assert.ok(kelp < dughan && dughan < escape, 'Collecting Kelp, then Dughan, then The Escape');
	assert.equal(list[kelp].s, list[escape].s, 'all in the same Goldshire step');
});


// Nittepitte (#612): "it should tell you to pick up Mining Tools while
// discovering the Jasperlode Mine." The step led to the mine's far end first,
// then out to the Kobold Geomancers, and only then back in for the Mining
// Tools, which lie along the tunnel from the entrance. The tools now come
// first, on the walk in; the geomancers on the way out.

test(`${ELWYNN}: Nittepitte's report (#612): the Mining Tools are picked up on the walk into the Jasperlode Mine, before its far end`, { skip }, () => {
	const list = goals(ELWYNN);
	const tools = at(list, 'collect 247816', (g) => g.t === 'collect' && g.item === 247816 && g.quest === 91732);
	const explore = at(list, 'complete 76', is('complete', 76));
	const geomancers = at(list, 'kill 476', is('kill', 91723));
	assert.equal(list[tools].s, list[explore].s, 'one step in the mine');
	assert.ok(tools < explore && explore < geomancers, 'the tools, then the far end, then the geomancers');
	const entrance = list.slice(0, tools).reverse().find(({ goal }) => goal.t === 'goto');
	assert.ok(entrance, 'the step before is the walk to the entrance');
	const spots = list[tools].goal.spots || [list[tools].goal];
	for (const s of spots) {
		assert.ok(yards(entrance.goal, { map: list[tools].goal.map, ...s }) < yards(entrance.goal, list[explore].goal), `the tools at ${s.x},${s.y} lie between the entrance and the far end`);
	}
});


// #424 sent players to Kerlonian's Chest for the Horn of Awakening. Since Blizzard's 2026-11-06 hotfix the quest hands
// the horn over on accept and its one objective is the escort (recordings: every objective list uploaded from
// 2026-11-06 23:08 on), so a `collect 13536` would name a line the quest no longer has and send players to the chest.
// The horn's use (it wakes him) is a row of its own since the tip-only actions sweep; no line picks it up.
test(`${ASHENVALE}: The Sleeper Has Awakened gives the Horn of Awakening on accept: no chest step (2026-11-06 hotfix)`, { skip }, () => {
	const list = goals(ASHENVALE);
	assert.ok(!list.some(({ goal }) => goal.item === 13536 && goal.t !== 'use'), 'no goal that picks up the Horn of Awakening');
	const accept = at(list, 'accept 5321 (Kerlonian Evershade)', is('accept', 5321));
	const said = [list[accept].step.tip, list[accept].step.note].flat().filter(Boolean).join(' ');
	assert.ok(/quest gives the Horn of Awakening/.test(said), 'the tip says the quest gives the horn');
	assert.ok(!/chest/i.test(said), 'and no longer sends you to his chest');
});


// Thin-data audit (#1317): Elemental Bracers' Divined Scroll is made where the elementals are; the goal pointed at the
// lake's west edge, ~70 yd from every recorded tick (7 people, middle at 49.6,71.3).
for (const guide of [ASHENVALE, WETLANDS]) test(`${guide}: thin-data audit: Elemental Bracers points where players make the Divined Scroll (#1317)`, { skip }, () => {
	const list = goals(guide);
	const { goal } = list[at(list, 'collect 5455 (1016)', (g) => g.t === 'collect' && g.quest === 1016)];
	assert.equal(goal.map, 1440, 'Ashenvale');
	assert.ok(Math.hypot(goal.x - 49.6, goal.y - 71.3) < 1, `among the elementals (${goal.x},${goal.y})`);
});


// Fyurie (#920): The Sleeper Has Awakened (5321) was taken from Kerlonian
// Evershade on the Darkshore visit at about 19, but his escort waits for the
// Ashenvale guide at about 26, so players carried a timed escort for hours.
// The Horn of Awakening lasts 25 minutes (item 13536, duration 1500 s). The
// quest is taken from Kerlonian in the Ashenvale guide's Grove step, right
// before the escort, and no step waits for it in the log first.
test(`${ASHENVALE}: Fyurie's report (#920): The Sleeper Has Awakened is taken from Kerlonian right before the escort, not on the Darkshore visit`, { skip }, () => {
	assert.ok(!goals(DARKSHORE).some(({ goal }) => goal.quest === 5321), 'the Darkshore visit leaves Kerlonian alone');
	const list = goals(ASHENVALE);
	const accept = at(list, 'accept 5321 (Kerlonian Evershade)', is('accept', 5321));
	const turnin = at(list, 'turnin 5321', is('turnin', 5321));
	assert.ok(accept < turnin, 'accept at the Grove, then the hand-in at Maestra\'s Post');
	assert.ok(!(list[accept].step.when || []).some((p) => p.k === 'onquest' && [].concat(p.q).includes(5321)), 'the step does not wait for 5321 in the quest log');
	assert.equal(list[accept].goal.npc, 11218, 'from Kerlonian Evershade');
});


// A player's report (2026-11-16): right after taking The Sleeper Has Awakened (5321), the guide window sent them
// on to Maestra's Post and the hand-in, with the escort not done. The Kerlonian step held the accept, a goto at his
// spot and a note, so it was done on the accept; the escort was a goal nowhere. The step now waits for the escort
// (`complete 5321`), which leads to his bag on the road south, and the hand-in comes after it.
test(`${ASHENVALE}: Kerlonian's step waits for the escort before the hand-in at Maestra's Post`, { skip }, () => {
	const list = goals(ASHENVALE);
	const accept = at(list, 'accept 5321 (Kerlonian Evershade)', is('accept', 5321));
	const escort = at(list, 'complete 5321', is('complete', 5321));
	const turnin = at(list, 'turnin 5321', is('turnin', 5321));
	assert.ok(accept < escort && escort < turnin, 'accept, the escort, then the hand-in');
	assert.equal(list[escort].s, list[accept].s, "in Kerlonian's own step");
	const { goal } = list[escort];
	assert.equal(goal.escort, true, 'marked as an escort');
	assert.ok(goal.map === 1439 && Math.hypot(goal.x - 41.6, goal.y - 89.9) < 1, `leads to his bag in southern Darkshore (${goal.map} ${goal.x},${goal.y})`);
});


// Alliance 12-30 bracket review 0.3.6: Human Paladins do Henze Faulk on 03-loch-modan's walk east through Elwynn (the same
// road 04 walks at about 23) and learn Redemption at the Cathedral on 03's last Stormwind stop, about five levels earlier;
// 04's and 05's steps stay only for a Paladin still carrying the quests.
test(`${LOCH_MODAN}: Human Paladins' Tome of Divinity on the Elwynn walk, Redemption on the last Stormwind stop`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const carried = (e, qs) => (e.step.when || []).some((p) => p.k === 'onquest' && !p.neg && qs.every((q) => [].concat(p.q).includes(q)));
	const henze = at(list, 'use 6866 quest 1786.1', (g) => g.t === 'use' && g.quest === 1786);
	assert.ok(henze > at(list, 'goto the road east to Redridge', (g) => g.t === 'goto' && Math.abs(g.x - 65.8) < 0.1 && Math.abs(g.y - 74.0) < 0.1) && henze < at(list, 'accept 244 (Three Corners)', is('accept', 244)), 'on the walk east through Elwynn, before Three Corners');
	assert.ok(carried(list[henze], [1786, 1787]) && list[at(list, 'collect 6846', (g) => g.t === 'collect' && g.item === 6846)].s === list[henze].s, 'the script on the same step, shown while 1786 or 1787 is carried');
	const gazin = at(list, 'turnin 1788', is('turnin', 1788));
	assert.ok(carried(list[gazin], [1787, 1788]) && gazin > at(list, 'turnin 97914 (Baros)', is('turnin', 97914)), 'Redemption on the last Stormwind stop, after Baros on Cathedral Square');
	const red = goals(REDRIDGE);
	assert.ok(carried(red[at(red, 'use 6866', (g) => g.t === 'use' && g.quest === 1786)], [1786, 1787]), '04\'s Henze step only for a Paladin still carrying it');
	const dusk = goals('forever/alliance/05-duskwood.guide');
	// (#3529's sweep: Gazin's step takes the script only when it is ready, and Redemption's hand-in at Duthorian Rall is
	// a step of its own for a Paladin carrying 1788, so a Paladin who handed the script in earlier still gets it.)
	const rall = dusk[at(dusk, 'turnin 1788', is('turnin', 1788))];
	assert.ok(carried(rall, [1788]), '05\'s Redemption step only for a Paladin still carrying it');
	assert.ok((dusk[at(dusk, 'turnin 1787', is('turnin', 1787))].step.when || []).some((p) => p.k === 'complete' && !p.neg && [].concat(p.q).includes(1787)), '05\'s Gazin step only with the script');
});


// --- The Quarry's Smith (TP1186, #727): Frast Dokner asks for 12 Copper
// Bars, then 4 Toughened Boar Hides. The merged data kept only the hides,
// so `quest 95217.1` tracked the hides against the Copper Bars line
// (corrections.json 95217 restores both, as `data build` applies it).
for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: TP1186's report (#727): the Toughened Boar Hides read their own line of The Quarry's Smith, not the Copper Bars`, { skip }, () => {
	const corrected = loadData(DATA);
	const fix = loadCorrections().quests['95217'];
	assert.ok(fix, 'the corrections correct 95217');
	Object.assign(corrected.quest(95217), fix.set);
	const file = path.join(OFFICIAL_DIR, DUN_MOROGH);
	const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], corrected);
	const hides = guides[0].steps.flatMap((step) => step.goals).find((g) => g.t === 'collect' && g.item === 267416);
	assert.deepEqual(corrected.quest(95217).objectives.map((o) => o.id), [2840, 267416], 'Copper Bars first, the hides second');
	assert.equal(hides.quest, 95217);
	assert.equal(hides.oi, 2, 'the hides read line 2');
});


// --- TP1186's route report (#727). The Westfall and Darkshore seeds carry
// the order into the built routes: Sentinel Hill's tower before Thor's
// flight path and the inn at its foot, and no boat goto in Darkshore before
// the Druids' Cat Form trip (the route's own boat step follows it).
test("TP1186's report (#727): Sentinel Hill's tower before its flight path and inn; no boat to Stormwind before Darkshore's Druid trip", { skip }, () => {
	const westfall = goals(WESTFALL);
	const danuvin = at(westfall, 'accept 102', is('accept', 102));
	for (const t of ['getfp', 'sethome']) {
		assert.ok(at(westfall, `${t} Sentinel Hill`, (g) => g.t === t && g.location === 'Sentinel Hill') > danuvin, `${t} after the tower quests`);
	}
	const darkshore = darkshoreBoth();
	const cat = at(darkshore, 'turnin 98397', is('turnin', 98397));
	assert.ok(!darkshore.slice(0, cat).some(({ goal }) => goal.t === 'goto' && /Boat to Stormwind/.test(goal.text)), 'no boat to Stormwind before Cat Form');
});


// Dingus's report (#844): Josetta does not offer Desperate Prayer to Human priests; they take Divine Grace.
test(`${ELWYNN}: no Desperate Prayer for a Human priest (#844)`, { skip }, () => {
	for (const g of [ELWYNN, 'forever/alliance/02-westfall.guide']) {
		const list = goals(g).filter(forClass('PRIEST'));
		assert.equal(list.findIndex(({ goal }) => goal.quest === 5635), -1, `${g}: no 5635`);
	}
	assert.ok(goals(ELWYNN).filter(forClass('PRIEST')).some(({ goal }) => is('accept', 94774)(goal)), 'Divine Grace is still taken from Josetta');
});


// Fitz's in-game check (2026-11-06): Wizbang Cranktoggle (Buzzbox 827) stands
// upstairs in Auberdine's inn; the arrow has no height and counted the ground
// floor as arrived. The step that offers his quest says he is upstairs, and his
// goal keeps the upper floor's height.
test("Fitz's in-game check (2026-11-06): Darkshore's step offering Buzzbox 827 says Wizbang Cranktoggle is upstairs in the inn", { skip: skip || needs('spawnz.json') }, () => {
	for (const guide of [DARKSHORE, 'forever/alliance/nightelf/02-darkshore.guide']) {
		const step = compiled(guide).steps.find((st) => st.goals.some((g) => g.t === 'accept' && g.quest === 983));
		assert.ok(step, `${guide}: Buzzbox 827 is offered`);
		const tip = [].concat(step.note || []).join(' ');
		assert.match(tip, /Wizbang Cranktoggle stands upstairs in the inn/, `${guide}: ${tip}`);
		assert.match(tip, /The boat docks west of the village/, `${guide}: the old tip is kept`);
		const goal = step.goals.find((g) => g.t === 'accept' && g.quest === 983);
		assert.ok(Math.abs(goal.z - 24) < 3, `${guide}: z ${goal.z} is the inn's upper floor`);
	}
});


// --- Flow audit (2026-11-07): the Night Elf start's own Darkshore took the
// boat to Stormwind for Goldshire's training and A Fishy Peril, then sent every
// Night Elf back across the sea for the last part of Bashal'Aran (957: the
// Ancient Flame at Ameth'Aran, then Asterion) and took the boat out again. 957
// is open from the first Bashal'Aran visit: the second loop passes Ameth'Aran
// and ends at Asterion before Auberdine, so the sea is crossed once. The first
// loop captured a Plagued Lands bear 700 yards north-east and walked a thousand
// back south for it: the bears south of Auberdine are on the way to the
// furbolg camp (players' recordings tick it at either place).
const NE_DARKSHORE = 'forever/alliance/nightelf/02-darkshore.guide';

const nightElf = ({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.races || o.races.includes('NightElf'));

// The bones for Washed Ashore are picked on the Long Wash south of Auberdine at
// the end of Teldrassil, and the walk back north passes Gwennyth first: she
// takes them then, not on the next guide's first stop after the Return to
// Nessa flight.
test(`${TELDRASSIL}: flow audit: Washed Ashore is handed to Gwennyth on the walk back from the Long Wash`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const bones = at(list, 'the Sea Creature Bones', (g) => g.t === 'collect' && g.item === 12242);
	const turnin = at(list, 'turnin 3524', is('turnin', 3524));
	assert.ok(bones < turnin, 'the bones, then Gwennyth');
	assert.ok(turnin < at(list, 'accept 954', is('accept', 954)), 'Gwennyth first on the way into Auberdine, before Thundris');
	// Not again in the Night Elf Darkshore, except as its catch-up (#2635) for a Night Elf who skipped Teldrassil.
	const again = goals(NE_DARKSHORE).filter(({ goal }) => is('turnin', 3524)(goal));
	assert.ok(again.every(({ step }) => (step.when || []).some((p) => p.k === 'turnedin' && p.neg && p.q === 3524)), 'not again in the Night Elf Darkshore for a Night Elf who handed it in');
});

test(`${NE_DARKSHORE}: flow audit: Bashal'Aran is finished before the boat, and the sea is crossed once`, { skip }, () => {
	for (const cls of ['WARRIOR', 'HUNTER', 'ROGUE', 'PRIEST', 'DRUID', 'MAGE', 'PALADIN', 'WARLOCK', 'SHAMAN']) {
		const list = goals(NE_DARKSHORE).filter(nightElf).filter(forClass(cls));
		const boats = list.map((e, i) => (e.goal.t === 'goto' && /^Boat to /.test(e.goal.text || '') ? i : -1)).filter((i) => i >= 0);
		assert.equal(boats.length, 1, `a ${cls} takes one boat`);
		const flame = at(list, `the Ancient Flame for a ${cls}`, (g) => g.t === 'interact' && g.quest === 957);
		const asterion = at(list, `turnin 957 for a ${cls}`, is('turnin', 957));
		const terenthis = at(list, `turnin 985 for a ${cls}`, is('turnin', 985));
		assert.ok(at(list, `accept 4728 for a ${cls}`, is('accept', 4728)) < flame, `a ${cls}: the southern beach, then Ameth'Aran's flame`);
		assert.ok(flame < asterion && asterion < terenthis && terenthis < boats[0], `a ${cls}: the flame, Asterion and Auberdine before the boat`);
		assert.ok(list.slice(boats[0] + 1).every(({ goal }) => goal.map == null || goal.map !== list[flame].goal.map), `a ${cls}: nothing in Darkshore after the boat`);
		const bear = at(list, `the Plagued Lands bear for a ${cls}`, (g) => g.t === 'complete' && g.quest === 2118);
		const camp = at(list, `the furbolg camp for a ${cls}`, (g) => g.t === 'complete' && g.quest === 984);
		assert.equal(list[bear].step, list[camp].step, `a ${cls}: the bear is captured on the way to the furbolg camp`);
		assert.ok(camp < at(list, `accept 953 for a ${cls}`, is('accept', 953)), `a ${cls}: before Ameth'Aran`);
	}
});


test("Fitz's report: Darkshore's Fine Crab Chunks are a goal at Cliffspring Falls, by the crabs that drop them, not a list along ten stops", { skip }, () => {
	// Only Reef Crawlers and Encrusted Tide Crawlers drop the chunks, on the north coast and the far
	// south. Listed along the way, the chunks were open for ten stops of which three had crabs; the
	// stop with most of them near is Cliffspring Falls, where they are collected, the note saying where.
	const steps = compiled('forever/alliance/03-darkshore.guide').steps;
	assert.ok(!steps.some((s) => s.along && s.goals.some(is('collect', 1138))), 'no along step lists the chunks');
	const accept = steps.findIndex((s) => s.goals.some(is('accept', 1138)));
	const falls = steps.findIndex((s) => s.title === 'Cliffspring Falls');
	assert.ok(accept >= 0 && falls > accept, 'Fruit of the Sea is taken before Cliffspring Falls');
	const goal = steps[falls].goals.find(is('collect', 1138));
	assert.ok(goal && goal.item === 12237, 'Cliffspring Falls collects the Fine Crab Chunks');
	assert.match(goal.note || '', /Reef Crawler/, 'its note names the crabs and where they are');
	const { point } = makeProjector(refData().mapFrames);
	const crabs = Object.keys(refData().items[12237].drops.npc).flatMap((npc) => {
		const sp = refData().npcs[npc].spawns[1439];
		return sp ? sp.pts.map(([x, y]) => point(1439, x, y, sp.f)) : [];
	});
	const here = steps[falls].goals.filter((g) => located({ goal: g }) && g !== goal);
	const nearest = Math.min(...here.flatMap((g) => crabs.map((c) => dist(point(g.map, g.x, g.y, g.f || 'l'), c))));
	assert.ok(nearest <= 200, `Cliffspring Falls is ${Math.round(nearest)} yd from the nearest crab that drops the chunks`);
});


test("Recordings (#977): Croaky's Head, a level 11 elite's drop, is collected only by players grouping for it, not in Elwynn's step for everyone", { skip }, () => {
	// 12 recorded deaths to Croaky at levels 8-9 with the optional head in the solo step.
	const list = goals('forever/alliance/human/01-elwynn-forest.guide');
	const heads = list.filter(({ goal }) => goal.t === 'collect' && goal.item === 247826);
	assert.ok(heads.length > 0, "the head is still collected by groups");
	for (const { step } of heads) {
		assert.ok([].concat(step.when || []).some((w) => w.k === 'group'), `"${step.title}" collects the head without asking for a group`);
	}
});


test('Recordings (starting-zone review 0.3.6): Crystal Lake\'s murloc step warns that the murlocs pull in groups', { skip }, () => {
	// 30 recorded deaths of 17 people at Elwynn's murloc camp (Slimy Menace 99128, about level 6-7 on the route).
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8'));
	assert.ok(fixes.fixes.some((f) => f.at && f.at.quest === 99128 && /one at a time/.test(f.tip || '')), 'the tip is a guide-fixes record');
	const list = goals('forever/alliance/human/01-elwynn-forest.guide');
	const kills = list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 99128);
	assert.ok(kills.length > 0, 'the murlocs are killed in Elwynn');
	for (const { step } of kills) {
		assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), /one at a time/, `"${step.title}" warns about pulling several murlocs`);
	}
});


// --- Flow audit (2026-11-07, Elwynn Forest): the first Goldshire stop zig-zagged (the inn, Remy, back to the
// inn, then Dughan across the road); Baited for Success was carried past Jason Mathers on the walk east and
// handed in on the walk back, as was the kelp from the murlocs that walk passes; Princess waited for a second
// trip south after the logging camp; and the end went Goldshire -> Westbrook -> back to Goldshire -> the
// gnolls -> Westbrook -> Maybell and the Stonefield Farm -> the still -> Westbrook. Now: Dughan, Remy, then the
// inn; Jason and the kelp on the walk east; Princess with Downstream; and Goldshire -> Maybell -> the
// Stonefield Farm -> the still -> Westbrook -> the gnolls -> Westbrook, as the seed has it.
test(`${ELWYNN}: flow audit: Goldshire in walking order, Jason and the kelp on the walk east, Princess with Downstream, one pass to Westbrook`, { skip }, () => {
	const list = goals(ELWYNN);
	const idx = (what, t, q) => at(list, what, is(t, q));
	const farley = idx('turnin 2158', 'turnin', 2158);
	for (const [t, q] of [['turnin', 54], ['accept', 47]]) {
		const i = idx(`${t} ${q}`, t, q);
		assert.ok(i < farley && list[i].s === list[farley].s, `${t} ${q} before Innkeeper Farley on the first Goldshire stop`);
	}
	const tower = idx('accept 91723', 'accept', 91723);
	assert.ok(idx('turnin 99131', 'turnin', 99131) < tower, 'Baited for Success handed to Jason on the walk east');
	assert.ok(at(list, 'the kelp', (g) => g.t === 'collect' && g.item === 1256) < tower, 'the kelp on the walk east');
	const collar = list[at(list, 'the Brass Collar', (g) => g.t === 'collect' && g.item === 1006)];
	const saw = list[at(list, 'the Waterlogged Saw', (g) => g.t === 'collect' && g.item === 247813)];
	assert.equal(collar.s, saw.s, 'Princess in the Downstream step');
	const westbrook = idx('turnin 239', 'turnin', 239);
	for (const [t, q] of [['turnin', 114], ['turnin', 87], ['turnin', 88], ['accept', 1685]]) assert.ok(idx(`${t} ${q}`, t, q) < westbrook, `${t} ${q} before Westbrook Garrison`);
	assert.deepEqual(list.slice(westbrook).filter(({ step }) => /Goldshire/.test(step.title || '')).map(({ s }) => s), [], 'no walk back to Goldshire after Westbrook');
	assert.deepEqual(compiled(ELWYNN).steps.filter((st) => st.along).map((st) => st.title), [], 'no along-the-way lists');
});


// --- Flow audit (2026-11-07, Duskwood; geezki on Discord: "back and forth with one quest"): the guide
// walked back north into Darkshire from the Tranquil Gardens Cemetery for The Night Watch alone before
// the road west, carried Look to the Stars ready past Viktori until the Duskwood return, sent the
// player back west from the Yorgen Farmstead for the Totem's spider venom, and had three along lists.
// Now: The Night Watch is handed in on the big visit after the first loop (its Horrors with the Rot
// Blossoms, its Fiends on the cemetery walk to Jitters, handed in on the return where 58 starts), Look to
// the Stars is handed in on the first visit and 175 at Blind Mary on the Embalmer chain's visit, the
// venom drops from the Hushed Bank's spiders, and the level-27 worgen wait for the return. Since the
// Alliance 20-30 re-order (2026-11-07) the first loop opens 04-redridge-mountains and the second
// loop opens 05-duskwood.
test(`05-duskwood: flow audit: no walk back into Darkshire for The Night Watch, Look to the Stars on the first visit, no along lists`, { skip }, () => {
	const FIRST = 'forever/alliance/04-redridge-mountains.guide';
	const DUSK = 'forever/alliance/05-duskwood.guide';
	const one = goals(FIRST);
	const list = goals(DUSK);
	const stepIn = (l, what, t, q) => l[at(l, what, is(t, q))].s;
	const stepOf = (what, t, q) => stepIn(list, what, t, q);
	const first = stepIn(one, 'accept 101', 'accept', 101);
	// (#2243: Viktori's goals are steps of their own right after the main Darkshire step, gated on the Bronze Tube.)
	const viktori = stepIn(one, 'turnin 174', 'turnin', 174);
	assert.equal(viktori, first + 1, 'Look to the Stars handed in on the first Darkshire visit, right after its main step');
	assert.equal(stepIn(one, 'accept 175', 'accept', 175), viktori + 1, 'and its second part taken there');
	assert.equal(stepOf('turnin 175', 'turnin', 175), stepOf('turnin 149', 'turnin', 149), '175 handed to Blind Mary with Ghost Hair Thread');
	const big = stepIn(one, 'turnin 101', 'turnin', 101);
	assert.equal(stepIn(one, 'turnin 56', 'turnin', 56), big - 1, 'The Night Watch handed in on the Darkshire visit with the Totem of Infliction (the town hall, then Madame Eva)');
	assert.equal(stepIn(one, 'accept 57', 'accept', 57), big - 1, 'and 57 taken there');
	const venom = one.find(({ goal }) => goal.t === 'collect' && goal.item === 1130);
	const spiders = one.find(({ goal }) => goal.t === 'kill' && goal.quest === 245);
	assert.equal(venom.s, spiders.s, 'the spider venom with the Pygmy Venom Web Spiders');
	// Fix round 2026-11-20: 57's Fiends and Horrors in one Raven Hill Cemetery step on the first west trip (Abercrombie
	// to Sven), handed in on the Darkshire stop after it, where 58 is taken for the second trip's ghouls.
	const horrors = list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 57 && goal.npc === 202);
	const fiends = list.find(({ goal }) => goal.t === 'kill' && goal.quest === 57 && goal.npc === 531);
	assert.ok(horrors.length === 1 && horrors[0].s === fiends.s, "57's Horrors with its Fiends");
	assert.ok(fiends.s > stepOf('turnin 157', 'turnin', 157) && fiends.s < stepOf('turnin 230 (Sven)', 'turnin', 230), "on the first west trip, Abercrombie to Sven");
	assert.ok(stepOf('turnin 57', 'turnin', 57) === stepOf('turnin 265', 'turnin', 265) && stepOf('accept 58', 'accept', 58) === stepOf('turnin 57', 'turnin', 57), '57 handed to Althea on the next Darkshire stop, 58 taken there');
	const spreaders = list.find(({ goal }) => goal.t === 'kill' && goal.quest === 58 && goal.npc === 604);
	assert.ok(spreaders && spreaders.s === list.find(({ goal }) => goal.t === 'collect' && goal.item === 884).s, "58's Plague Spreaders with Abercrombie's ghoul ribs");
	assert.ok(![...one, ...list].some(({ goal }) => goal.quest === 173 && goal.t === 'kill'), 'the level-27 Shadow Weavers wait for the Duskwood return');
	for (const g of [FIRST, DUSK]) assert.deepEqual(compiled(g).steps.filter((st) => st.along).map((st) => st.title), [], `${g}: no along-the-way lists`);
	const ret = goals('forever/alliance/07-thousand-needles.guide');
	assert.ok(at(ret, 'turnin 57 on the return', is('turnin', 57)) < at(ret, 'accept 58', is('accept', 58)), '57 handed in on the return before 58');
	assert.ok(!ret.some(({ goal }) => goal.quest === 174 || goal.quest === 175), 'the return no longer carries 174/175');
});


// Fix round 2026-11-20 (Duskwood): the Insane Ghoul (177, level 26, the Tranquil Gardens' crypt right below Blind Mary)
// is done on 05-duskwood's opening, at about 27.5, and handed to Viktori on the way into town, where Look to the Stars'
// fourth part (181) is taken for the Duskwood return's ogres; Proving Your Worth (323) is worked at Sven's camp from
// level 28 (its Warders are 28-29; 14 of 76 recorded takers died there), and Seeking Wisdom (269) goes to Bishop Farthing
// on the Stormwind walk, whose The Doomed Fleet (270) is for Glorin in Menethil. 07 keeps every step for a character
// without them.
test(`05-duskwood: the Insane Ghoul on the opening, Proving Your Worth at Sven's from 28, Bishop Farthing on the way north`, { skip }, () => {
	const list = goals('forever/alliance/05-duskwood.guide');
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	const glass = at(list, 'collect 1946 (177)', (g) => g.t === 'collect' && g.item === 1946);
	assert.ok(idx('accept', 177) < glass && glass < idx('turnin', 177) && idx('turnin', 177) < idx('turnin', 154), 'Mary, the crypt, Viktori, then Madame Eva');
	assert.equal(list[idx('accept', 181)].s, list[idx('turnin', 177)].s, '181 taken from Viktori with the glass');
	const raiders = list.find(({ goal }) => goal.t === 'kill' && goal.quest === 323 && goal.npc === 1110);
	assert.ok(raiders && (raiders.step.when || []).some((p) => p.k === 'level' && p.op === '>=' && p.n >= 28), 'the skeletons only from 28');
	assert.ok(raiders.s > list[idx('accept', 323)].s && list[idx('turnin', 323)].s > raiders.s && list[idx('accept', 269)].s === list[idx('turnin', 323)].s, 'worked and handed back at Sven, 269 taken');
	const farthing = list[idx('turnin', 269)];
	assert.ok((farthing.step.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(269)) && list[idx('accept', 270)].s === farthing.s, 'Bishop Farthing on the Stormwind walk, The Doomed Fleet taken');
	const ret = goals('forever/alliance/07-thousand-needles.guide');
	for (const q of [177, 323, 58]) assert.ok(ret.some(({ goal }) => goal.quest === q && goal.t === 'turnin'), `07 keeps ${q} for a character without it`);
});


// --- Flow re-order (2026-11-07, Alliance starts 1-20): the walks below crossed back over ground for one
// hand-in. Northshire: Garrick's head went to Willem on a trip back to the Abbey steps between Garrick's camp
// and Milly in the vineyard; now Milly first, Willem with Skirmish at Echo Ridge on the Abbey visit after the
// mine.
test(`${ELWYNN}: flow re-order: Milly's Harvest at Milly, Garrick's head on the Abbey visit after the mine`, { skip }, () => {
	const list = goals(ELWYNN);
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	assert.ok(idx('turnin', 3904) < idx('turnin', 6), "Milly's Harvest before Garrick's head");
	assert.equal(list[idx('turnin', 6)].s, list[idx('turnin', 21)].s, 'Garrick handed in with Skirmish at Echo Ridge');
});


// Coldridge and Kharanos: the Dwarf guide took the five-minute Scalding Mornbrew before the troll whelps and
// Felix's parts, and both starts walked to Steelgrill's Depot for Stocking Jetsteam alone, then came back after
// the Grizzled Den for The Grizzled Den. Now the Mornbrew is the last thing taken at Grelin's camp before Anvilmar.
// Since the level tidy (0.4.0) the den comes after Brewnall (its Elder Wendigos and Shamans are level 8), so The
// Grizzled Den is handed to Pilot Stonegear on the depot stop that already hands Return to Bellowfiz to the pilot
// beside him: still no depot stop of its own.
for (const guide of DUN_MOROGHS) {
	test(`${guide}: flow re-order: the Mornbrew taken last at Grelin's camp, no depot stop for one pilot`, { skip }, () => {
		const list = goals(guide);
		const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
		const brew = idx('accept', 3364);
		assert.ok(idx('turnin', 182) < brew, 'the whelps are handed in before the Mornbrew is taken');
		assert.ok(list.slice(brew + 1, idx('turnin', 3364)).every(({ goal }) => !['kill', 'collect'].includes(goal.t)), 'no field work while the Mornbrew cools');
		assert.equal(list[idx('turnin', 320)].s, list[idx('turnin', 313)].s, 'Return to Bellowfiz and The Grizzled Den on one depot stop');
		assert.ok(at(list, 'the Wendigo Manes', (g) => g.t === 'collect' && g.item === 2671) < idx('turnin', 313), 'after the den');
	});
}


// #1224 (Dwarf Hunter, Coldridge Valley): the Frostmane Troll Whelps for The Troll Cave were an along list
// before Grelin's hand-in, and the field step held only for Felix's three parts, so the route moved on to Grelin
// with the whelp count short. The whelps are now goals of the Coldridge field step, with Felix's parts.
for (const guide of DUN_MOROGHS) {
	test(`${guide}: #1224: the troll whelps are worked in the Coldridge field step with Felix's parts, before Grelin`, { skip }, () => {
		const list = goals(guide);
		const whelps = at(list, 'kill 706 (Frostmane Troll Whelp) for 182', (g) => g.t === 'kill' && g.npc === 706 && g.quest === 182);
		assert.ok(!list[whelps].step.along, 'the whelps are not an along list');
		assert.equal(list[whelps].s, list[at(list, "Felix's Chest", (g) => g.t === 'collect' && g.item === 16313)].s, "in the step with Felix's parts");
		assert.ok(whelps < at(list, 'turnin 182', is('turnin', 182)), 'before Grelin takes The Troll Cave back');
		assert.equal(list.filter(({ goal }) => goal.t === 'kill' && goal.npc === 706 && goal.quest === 182).length, 1, 'one whelp goal');
	});
}


// Darkshore: Fruit of the Sea's crab chunks come with Cliffspring Falls; the walk passed Gubber Blump with them
// on the next Auberdine visit and handed them in a loop later.
test(`${DARKSHORE}: flow re-order: Fruit of the Sea handed in on the Auberdine visit after Cliffspring Falls`, { skip }, () => {
	const list = goals(DARKSHORE);
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	assert.equal(list[idx('turnin', 1138)].s, list[idx('turnin', 4762)].s, 'with the Cliffspring River sample');
	assert.ok(idx('turnin', 1138) < idx('turnin', 1001), 'before the north loop');
});


// --- A player's Discord report (PR #1052): "on a 20-24 guide, almost at the end, still 3 levels to
// go". Redridge's quests ended at about 21.6 while Duskwood's start at 24. Since the Alliance 20-30
// re-order (2026-11-07) Ashenvale, Stonetalon and the first Wetlands visit come first (20-23),
// then Duskwood and Redridge together, so Redridge comes at 23+: Duskwood's first loop,
// Redridge with its elites and Fangore on the same loop through the Blackrock camps, Galardell Valley and
// Stonewatch Keep (04-redridge-mountains), then Duskwood's second loop (05-duskwood). Redridge is
// entered at about 24.5, so Galardell Valley, Fangore and Bellygrub need no written top-up.
test('Redridge level gap (PR #1052): Duskwood\'s first loop comes before Redridge\'s first pass, and Galardell Valley and Bellygrub need no top-up', { skip }, () => {
	const list = goals('forever/alliance/04-redridge-mountains.guide');
	const loop = at(list, 'turnin 148 (Darkshire, end of the first loop)', is('turnin', 148));
	assert.ok(loop < at(list, 'accept 128 (Guard Howe, by the Lakeshire gryphons)', is('accept', 128)), 'Duskwood\'s first loop before Redridge\'s first pass');
	const worgen = at(list, 'accept 173', is('accept', 173));
	assert.ok(list.slice(0, worgen).some(({ goal }) => goal.t === 'level' && goal.level >= 23), 'a level 23 gate comes before Worgen in the Woods');
	assert.ok(!list.some(({ goal }, i) => goal.t === 'level' && i > loop), 'no written top-up on Redridge\'s first pass');
	for (const q of [91, 94, 248, 34, 98387]) assert.ok(list.some(({ goal }) => goal.t === 'turnin' && goal.quest === q), `${q} is handed in`);
});


test('Redridge level gap (PR #1052): Redridge\'s Gath\'Ilzogg, Gar\'im and Fangore on its one loop, Duskwood\'s second loop after it', { skip }, () => {
	const list = goals('forever/alliance/04-redridge-mountains.guide');
	const camps = at(list, 'Battleworn Axe', (g) => g.t === 'collect' && g.item === 3014);
	const back = at(list, 'turnin 20 (Back to Lakeshire)', is('turnin', 20));
	for (const q of [169, 95999, 180]) {
		assert.ok(at(list, `accept ${q}`, is('accept', q)) < camps, `${q} is taken in Lakeshire before the camps`);
		// #1415: the elite posters' hand-ins are steps of their own behind the group choice, right before that stop.
		const ts = list[at(list, `turnin ${q}`, is('turnin', q))].s;
		assert.ok(ts <= list[back].s && list[back].s - ts <= 2, `${q} is handed in on the stop back in Lakeshire (${ts} vs ${list[back].s})`);
	}
	const dusk = goals('forever/alliance/05-duskwood.guide');
	assert.ok(!dusk.some(({ goal }) => goal.quest === 101 || goal.quest === 174), 'the first loop is in 04-redridge-mountains');
	assert.ok(!dusk.some(({ goal }) => [19, 115, 169, 95999, 180].includes(goal.quest)), 'no second Redridge pass (19 and 115 are left out)');
});


// --- Flow audit (2026-11-07, Redridge): after Lakeshire's accepts at the west end of town the guide swam
// east for the Sunken Chest, walked back west past the town to Three Corners and the gnoll hills, then
// went Martie (west end) -> Foreman Oslow (bridge) -> south over the bridge to Deputy Feldon -> north to
// the Brutes. Now: the gnoll hills, Feldon, the chest on the way back, Oslow, Martie, and the Brutes
// just north of her garden; no along list for the Spotted Sunfish.
// Since the Alliance 12-20 re-order (2026-11-07) the gnoll hills, Feldon, the chest, Oslow and Martie are Redridge's
// first visit at 19-20 (03-loch-modan); the murlocs, Baren, Bellygrub and Martie's second errand stay at 24.
test(`${LOCH_MODAN}: flow audit: the Sunken Chest on the way from Feldon, Lakeshire crossed east to west once, no along lists`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const idx = (what, pred) => at(list, what, pred);
	const feldon = idx('turnin 246', is('turnin', 246));
	const chest = idx('the Sunken Chest', (g) => g.t === 'collect' && g.item === 1309);
	const oslow = idx('turnin 125', is('turnin', 125));
	const martie = idx('turnin 130', is('turnin', 130));
	assert.ok(feldon < chest && chest < oslow && oslow < martie, 'Feldon, the chest, Oslow, then Martie');
	assert.equal(list[oslow].s, list[martie].s, 'Oslow and Martie on one pass through town');
	assert.ok(idx('the gnolls', is('kill', 246)) < feldon, 'the gnoll hills before Feldon');
	const red = goals(REDRIDGE);
	const fins = red.find(({ goal }) => goal.t === 'collect' && goal.item === 1468);
	const baren = at(red, 'turnin 150', is('turnin', 150));
	assert.ok(fins.s < red[baren].s && baren < at(red, 'turnin 34 (Martie)', is('turnin', 34)), 'the murlocs, Baren, then Martie');
	const sun = at(list, 'the Spotted Sunfish', (g) => g.t === 'collect' && g.item === 1467);
	assert.equal(list[sun].s, list[chest].s, 'Selling Fish\'s sunfish with the Sunken Chest at 20');
	assert.equal(list[at(list, 'turnin 127', is('turnin', 127))].s, list[oslow].s, 'Selling Fish handed to Baren on the pass through town');
	for (const g of [LOCH_MODAN, REDRIDGE]) assert.deepEqual(compiled(g).steps.filter((st) => st.along).map((st) => st.title), [], `${g}: no along-the-way lists`);
});


// Teldrassil: Zenn's Bidding is handed in on the walk east from Dolanaar, before Starbreeze and the lake; the step's tip
// sent players to Zenn "north from the lake", which comes after.
test(`${TELDRASSIL}: Zenn's hand-in step does not send players there from Lake Al'Ameth, which comes after it`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const zenn = at(list, 'turnin 488', is('turnin', 488));
	assert.ok(zenn < at(list, 'turnin 997', is('turnin', 997)), 'Zenn before Denalan at the lake');
	assert.ok(!/from the lake/i.test(String(list[zenn].step.note || '')), 'the tip matches the walk');
});


// Westfall's Stormwind stop: Fishin' Time's Nightcrawlers are bought with the Shiny Bauble from Catherine Leland in one
// stop, after Woo Ping; they were bought in a stop of their own before Woo Ping and the walk came back for the bauble.
test(`${WESTFALL}: flow re-order: the Nightcrawlers bought once, with the Shiny Bauble`, { skip }, () => {
	const list = goals(WESTFALL);
	const crawlers = list.filter(({ goal }) => goal.t === 'buy' && goal.item === 6530);
	assert.equal(crawlers.length, 1, 'one Nightcrawlers purchase');
	const bauble = at(list, 'buy 6529', (g) => g.t === 'buy' && g.item === 6529);
	assert.equal(crawlers[0].s, list[bauble].s, 'in the Shiny Bauble\'s stop');
	assert.ok(list.findLastIndex(({ step }) => step.title === 'Woo Ping') < bauble, 'after Woo Ping');
});


// Final route review, Alliance 1-20 (2026-11-07): Auberdine's first visit starts at the pier the boat lands on
// (Cerellean), goes up to Hollee and Thundris at the north end and down the main street to the inn, Gwennyth and
// Gubber, by the beach the next step starts on; it crossed to Thundris first and came back from the pier to Hollee.
// Since the Alliance 12-20 re-order (2026-11-07) Hollee's prospector (729) is taken on the return
// (03-darkshore-return), where its work is.
test(`${DARKSHORE}: flow re-order: Auberdine's first visit from the pier, Thundris at the north end, Gubber last`, { skip }, () => {
	const list = goals(DARKSHORE);
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	const visit = list[idx('accept', 963)].s;
	for (const q of [954, 983, 3524, 1138]) assert.equal(list[idx('accept', q)].s, visit, `accept ${q} on the same visit`);
	assert.ok(idx('accept', 963) < idx('accept', 954), 'Cerellean, then Thundris');
	assert.ok(!list.some(({ goal }) => is('accept', 729)(goal)), 'Hollee\'s prospector is taken on the return');
	assert.ok(idx('accept', 954) < idx('accept', 984) && idx('accept', 984) < idx('accept', 983), 'the north end, then down the main street to the inn');
	assert.ok(idx('accept', 3524) < idx('accept', 1138), 'Gubber Blump last, by the beach');
	assert.ok(list.every(({ goal, s }, i) => s !== visit || goal.t !== 'accept' || i <= idx('accept', 1141)), 'nothing taken after Gubber');
});


// The Auberdine visit after Bashal'Aran: Terenthis by the road in, Thundris and the moonwell, Glynda, Gwennyth, and
// Gubber on the pier on the way out to Mist's Edge; it went Gwennyth, Glynda, up to Thundris, back to the moonwell.
test(`${DARKSHORE}: flow re-order: the Auberdine visit after Bashal'Aran in walking order, Gubber last`, { skip }, () => {
	const list = goals(DARKSHORE);
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	const order = [['turnin', 985], ['turnin', 4762], ['turnin', 4813], ['turnin', 4727], ['turnin', 1138]].map(([t, q]) => idx(t, q));
	for (const i of order) assert.equal(list[i].s, list[order[0]].s, `${list[i].goal.t} ${list[i].goal.quest} on the same visit`);
	order.slice(1).forEach((i, k) => assert.ok(order[k] < i, `${list[order[k]].goal.quest} before ${list[i].goal.quest}`));
	const bowl = at(list, 'the Filled Cleansing Bowl', (g) => g.t === 'collect' && g.item === 12347);
	assert.ok(idx('turnin', 4762) < bowl && bowl < idx('turnin', 4813), 'the moonwell between Thundris and Glynda');
});


// The Beached Sea Creatures at 32.7,80.8 and 36.0,70.9 are taken on the fourth loop, with the remains past Remtravel's
// Excavation and on the walk north from the Grove; the second loop walked down the coast to them and back north.
test(`${DARKSHORE}: flow re-order: Beached Sea Creatures 4730 and 4728 on the fourth loop, no second-loop walk down the coast`, { skip }, () => {
	const list = darkshoreBoth();
	const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
	assert.equal(list[idx('accept', 4730)].s, list[idx('accept', 4731)].s, '4730 with the remains past Remtravel\'s Excavation');
	assert.ok(idx('accept', 4730) < at(list, 'Murkdeep', (g) => g.t === 'kill' && g.quest === 4740), 'on the way to Murkdeep\'s camp');
	assert.ok(idx('accept', 98013) < idx('accept', 4728) && idx('accept', 4728) < idx('turnin', 4731), '4728 on the walk north from the Grove');
	assert.ok(idx('turnin', 1138) < idx('accept', 4730) && idx('turnin', 1138) < idx('accept', 4728), 'neither before the third loop');
	assert.equal(list[idx('turnin', 4730)].s, list[idx('accept', 87760)].s, 'handed in on the Holy Diver visit');
	assert.equal(list[idx('turnin', 4728)].s, list[idx('accept', 87760)].s, 'handed in on the Holy Diver visit');
});


// --- fudgeyogurt's report (#4682): a Dwarf hunter who did Grif Wildheart's Taming the Beast in Dun Morogh came to
// Goldshire, and the Elwynn Forest guide sent them to Josephine Carson for hers, which she refuses to hunters who did
// their own start zone's chain (players' recordings). The correction makes her chain exclusive with the Dwarf, Night
// Elf and Skyborne ones (forever-db/corrections/quests.json); with it applied, as `data build` does, her chain is
// passed for that hunter and still asked of a hunter who did none.
test(`${ELWYNN}: fudgeyogurt's report (#4682): Josephine Carson's Taming the Beast is not asked of a hunter who did their own start zone's`, { skip }, () => {
	const corrected = loadData(DATA);
	const fix = loadCorrections().quests['94792'];
	assert.ok(fix, 'the corrections correct 94792');
	Object.assign(corrected.quest(94792), fix.set);
	const hunter = { race: 'Dwarf', raceName: 'Dwarf', faction: 'Alliance', cls: 'HUNTER', className: 'Hunter', level: 12 };
	const chain = (before) => Object.values(engineRun(ELWYNN, hunter, {
		data: corrected,
		before,
		script: `local out = {}
			for i = 1, #E.GetGuide().steps do
				for _, g in ipairs(E.GetStepView(i).goals) do
					if g.quest == 94792 and (g.t == "accept" or g.t == "turnin") then out[#out + 1] = g.t .. " " .. g.status end
				end
			end
			emit(out)`,
	}));
	assert.deepEqual(chain('w.complete({ 6064, 6084, 6085, 6086 })'), ['accept skipped', 'turnin skipped'], 'not asked after Grif Wildheart\'s chain');
	assert.deepEqual(chain(''), ['accept pending', 'turnin pending'], 'asked of a hunter who did no other chain');
});


// --- Alliance quest volume (2026-11-07): quests whose givers, work and enders lie on visits our route
// already makes (a giver it passes, work on its loops, an ender it reaches later) are in the route
// (data/route-fixes.json, overrides.include, "Quest volume"). Each is taken in the guide named here and
// handed in there or in a guide after it in the chain; ALLIANCE_VOLUME_HANDIN lists the hand-ins of quests
// taken in an earlier guide.

const ALLIANCE_VOLUME = {
	'forever/alliance/02-westfall.guide': [6281, 6261, 6285, 97894], // Continue to Stormwind; Dungar Longdrink; Return to Lewis; Business in Auberdine
	'forever/alliance/04-redridge-mountains.guide': [163, 5], // Raven Hill; Jitters' Growling Gut
	'forever/alliance/06-wetlands.guide': [469], // Daily Delivery
	'forever/alliance/30-40/01-hillsbrad-foothills.guide': [632, 633, 634], // The Thandol Span; The Thandol Span; Plea to the Alliance
	'forever/alliance/30-40/03-ashenvale.guide': [1319, 1320, 1132], // The Black Shield; The Black Shield (on the Theramore crossing since the 30-40 re-order); Fiora Longears
	// 40-50/07: Noggenfogger Elixir (2662) left out in the level tidy 0.4.0 with Sprinkle's Secret Ingredient (2641):
	// The Thirsty Goblin waits for the Un'Goro guide's Gadgetzan landing, after the route's last Hinterlands visit.
	'forever/alliance/dwarf/01-dun-morogh.guide': [414, 224, 267, 416, 418, 1339, 307, 1338, 6387, 6391, 6388, 6661, 6662, 399], // Stout to Kadrell; In Defense of the King's Lands; The Trogg Threat; Rat Catching; Thelsamar Blood Sausages; Mountaineer Stormpike's Task; Filthy Paws; Stormpike's Order; Honor Students; Ride to Ironforge; Gryth Thurden; Deeprun Rat Roundup; Me Brother, Nipsy; Humble Beginnings
	'forever/alliance/gnome/01-dun-morogh.guide': [414, 224, 267, 416, 418, 1339, 307, 1338, 6387, 6391, 6388, 6661, 6662, 399], // Stout to Kadrell; In Defense of the King's Lands; The Trogg Threat; Rat Catching; Thelsamar Blood Sausages; Mountaineer Stormpike's Task; Filthy Paws; Stormpike's Order; Honor Students; Ride to Ironforge; Gryth Thurden; Deeprun Rat Roundup; Me Brother, Nipsy; Humble Beginnings
	'forever/alliance/human/01-elwynn-forest.guide': [1097], // Elmore's Task
	'forever/alliance/nightelf/01-teldrassil.guide': [490, 923, 2519, 2518, 2520, 98067, 938], // Bounty: Gnarlpine Furbolg; Tumors; The Temple of the Moon; Tears of the Moon; Sathrah's Sacrifice; Eyes of the Sentinels; Mist
	'forever/alliance/nightelf/02-darkshore.guide': [399, 97220, 97222], // Humble Beginnings; Philmor's Favor; Gatehouse Goods
	'forever/alliance/skyborne/01-zephras-isle.guide': [399], // Humble Beginnings
};

const ALLIANCE_VOLUME_HANDIN = {
	'forever/alliance/02-westfall.guide': [399, 1097], // Humble Beginnings; Elmore's Task
	'forever/alliance/03-darkshore.guide': [97894], // Business in Auberdine
	'forever/alliance/30-40/05-arathi-highlands.guide': [634], // Plea to the Alliance
};


for (const [guide, quests] of Object.entries(ALLIANCE_VOLUME)) test(`${guide}: Alliance quest volume: the quests on its visits are taken there and handed in`, { skip }, () => {
	const here = goals(guide);
	const later = chainFrom(guide).flatMap((g) => goals(g));
	for (const q of quests) {
		// (A quest handed in on the spot, #1699, has no accept: its direct hand-in takes it.)
		assert.ok(here.some(({ goal }) => (goal.t === 'accept' || (goal.t === 'turnin' && goal.direct)) && goal.quest === q && !goal.optional), `accept ${q} is in ${guide}`);
		assert.ok(later.some(({ goal }) => goal.t === 'turnin' && goal.quest === q && !goal.optional), `turnin ${q} is in ${guide} or a guide after it`);
	}
});


for (const [guide, quests] of Object.entries(ALLIANCE_VOLUME_HANDIN)) test(`${guide}: Alliance quest volume: the quests taken earlier in the chain are handed in here`, { skip }, () => {
	const here = goals(guide);
	for (const q of quests) assert.ok(here.some(({ goal }) => goal.t === 'turnin' && goal.quest === q && !goal.optional), `turnin ${q} is in ${guide}`);
});


test('Alliance quest volume: every added quest has its include record in the route fixes', () => {
	const inc = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.include;
	for (const q of new Set(Object.values(ALLIANCE_VOLUME).flat())) assert.ok(inc.some((e) => e.q === q && /Quest volume/.test(e.reason)), `include ${q} is recorded`);
});

// --- end of Alliance quest volume

// --- Alliance 12-20 zone order (2026-11-07). Darkshore is played in two parts around an Eastern Kingdoms
// loop at 18-20 (03-loch-modan: Loch Modan, Redridge and the Defias chain in Westfall), where those
// zones' 15-20 quests give full XP; before, the route never went to Loch Modan after the starts, did
// Redridge's 15-18 quests at 24 and entered Ashenvale at 20 with a grind there. Dwarves and Gnomes do
// east Elwynn on the walk from Goldshire to Westfall (Humans in their start guide; Night Elves and
// Skyborne arrive at 14.5, where its level 9-10 quests turn grey).
const A1220_LOCH = ['forever/alliance/03-loch-modan.guide', [127, 250, 199, 86614, 436, 297, 298, 301, 86613, 86758, 257, 258, 86585, 244, 246, 98407, 118, 119, 120, 121, 125, 89, 129, 130, 131, 92, 3741, 122, 124, 132, 135, 141, 142, 155, 104]];

const A1220_ELWYNN = [40, 35, 37, 52, 45, 71, 39, 83, 5545, 91732, 91733, 91723, 91725];


test('Alliance 12-20 zone order: Darkshore, the Eastern Kingdoms loop, Darkshore again, then Ashenvale', { skip }, () => {
	const next = (g) => String(compiled(g).next).replace(/\.guide$/, '');
	assert.equal(next('forever/alliance/02-westfall.guide'), 'forever/alliance/03-darkshore');
	assert.equal(next('forever/alliance/03-darkshore.guide'), 'forever/alliance/03-loch-modan');
	assert.equal(next('forever/alliance/03-loch-modan.guide'), 'forever/alliance/03-darkshore-return');
	assert.equal(next('forever/alliance/03-darkshore-return.guide'), 'forever/alliance/06-ashenvale');
});


test('forever/alliance/03-loch-modan.guide: Alliance 12-20 zone order: Loch Modan, Redridge and the Defias chain are taken and handed in on the loop', { skip }, () => {
	const [guide, quests] = A1220_LOCH;
	const list = goals(guide);
	for (const q of quests) {
		assert.ok(list.some(({ goal }) => is('accept', q)(goal) && !goal.optional), `accept ${q}`);
		assert.ok(list.some(({ goal }) => is('turnin', q)(goal) && !goal.optional), `turnin ${q}`);
	}
	assert.ok(list.some(({ goal }) => is('turnin', 65)(goal)), 'The Defias Brotherhood (65, from Westfall) goes to Wiley the Black here');
	for (const race of ['Human', 'NightElf', 'Skyborne']) assert.ok(list.filter(forRaceOf(race)).some(({ goal }) => is('turnin', 307)(goal)), `${race}: Filthy Paws at the Algaz Station`);
	for (const race of ['Dwarf', 'Gnome']) assert.ok(!list.filter(forRaceOf(race)).some(({ goal }) => is('accept', 307)(goal)), `${race}: Filthy Paws was done in Dun Morogh`);
});


test('forever/alliance/04-redridge-mountains.guide: Alliance 12-20 zone order: Redridge\'s 15-20 quests are no longer taken at 24; Murloc Poachers comes with you from the first visit, the Blackrock quests are taken on this visit (Alliance 20-30 audit)', { skip }, () => {
	const list = goals('forever/alliance/04-redridge-mountains.guide');
	for (const q of [244, 246, 98407, 125, 89, 129, 130, 131, 92, 65, 127]) assert.ok(!list.some(({ goal }) => goal.quest === q && (goal.t === 'accept' || goal.t === 'turnin')), `${q} is not in 04-redridge-mountains`);
	const first = goals(LOCH_MODAN);
	// Murloc Poachers is taken from Baren at 20: its murlocs come before this visit's Lakeshire stop.
	assert.ok(first.some(({ goal }) => is('accept', 150)(goal)), 'accept 150 at 20');
	assert.ok(!list.some(({ goal }) => is('accept', 150)(goal)) && list.some(({ goal }) => is('turnin', 150)(goal)), '150 handed in at 24');
	// Alliance 20-30 audit (0.4.0, #2025): Marshal Marris's Blackrock quests and Alther's Mill are taken on this visit's
	// Lakeshire stop, on the way to their camps, instead of being carried for four hours from the first visit.
	const lakeshire = list.find(({ goal }) => is('turnin', 150)(goal)).s;
	for (const q of [20, 98387, 98386]) {
		assert.ok(!first.some(({ goal }) => is('accept', q)(goal)), `${q} is not taken at 20`);
		const acc = list.find(({ goal }) => is('accept', q)(goal));
		assert.ok(acc && acc.s === lakeshire, `accept ${q} on the Lakeshire stop`);
		assert.ok(list.findIndex(({ goal }) => is('accept', q)(goal)) < list.findIndex(({ goal }) => is('turnin', q)(goal)), `${q} handed in after`);
	}
	const fins = list.find(({ goal }) => goal.t === 'collect' && goal.item === 1468);
	const baren = list.find(({ goal }) => is('turnin', 150)(goal));
	const howe = list.find(({ goal }) => is('accept', 128)(goal));
	assert.ok(howe.s < fins.s && fins.s < baren.s && baren.s === list.find(({ goal }) => is('accept', 91)(goal)).s, 'the murlocs on the way in, Baren on the first Lakeshire stop');
});


test('forever/alliance/02-westfall.guide: Alliance 12-20 zone order: Dwarves and Gnomes do east Elwynn on the way to Westfall, the later starts don\'t', { skip }, () => {
	const list = goals('forever/alliance/02-westfall.guide');
	for (const race of ['Dwarf', 'Gnome']) {
		const mine = list.filter(forRaceOf(race));
		for (const q of A1220_ELWYNN.filter((q) => q !== 91723 && q !== 91732)) assert.ok(mine.some(({ goal }) => is('turnin', q)(goal)), `${race}: turnin ${q}`);
		// The Jasperlode Mine (76) needs The Fargodeep Mine (62), which they never take (players' recordings): not asked for.
		// 0.4.0 audit: Delicate Instruments and Good Steel (91723, 91732: level 7-8 at about 14.5) and their mine are left out.
		for (const q of [76, 239, 11, 91723, 91732]) assert.ok(!mine.some(({ goal }) => goal.quest === q), `${race}: no ${q}`);
		assert.ok(!mine.some(({ goal }) => goal.t === 'goto' && goal.map === 1429 && Math.abs(goal.x - 61.6) < 0.5 && Math.abs(goal.y - 54.1) < 0.5), `${race}: no trip into the Jasperlode Mine`);
		const goldshire = mine.filter(({ goal }) => goal.npc === 240).map(({ s }) => s);
		assert.equal(new Set(goldshire).size, 2, `${race}: Marshal Dughan on the way in and on the way west, nowhere else`);
		const elwynnEnd = mine.findIndex(({ goal }) => is('accept', 109)(goal));
		const jansen = mine.findIndex(({ goal }) => is('accept', 36)(goal));
		assert.ok(elwynnEnd >= 0 && elwynnEnd < jansen, `${race}: east Elwynn before the Jansen Stead`);
	}
	for (const race of ['Human', 'NightElf', 'Skyborne']) {
		const mine = list.filter(forRaceOf(race));
		for (const q of A1220_ELWYNN.filter((q) => q !== 35 && q !== 40)) assert.ok(!mine.some(({ goal }) => goal.quest === q), `${race}: no ${q}`);
	}
});


test('forever/alliance/03-darkshore-return.guide: Alliance 12-20 zone order: the southern loops\' quests are taken on the return, not carried through the Eastern Kingdoms', { skip }, () => {
	const first = goals('forever/alliance/03-darkshore.guide');
	const back = goals('forever/alliance/03-darkshore-return.guide');
	for (const q of [986, 729, 4740]) {
		assert.ok(!first.some(({ goal }) => is('accept', q)(goal)), `${q} is not taken on the first visit`);
		assert.ok(back.some(({ goal }) => is('accept', q)(goal)) && back.some(({ goal }) => is('turnin', q)(goal)), `${q} is taken and handed in on the return`);
	}
	// Onu is offered with Cave Mushrooms' hand-in: taken from Barithras there, handed to Onu on the return.
	const mush = first.find(({ goal }) => is('turnin', 947)(goal));
	assert.ok(mush && first.some(({ goal, s }) => is('accept', 948)(goal) && s === mush.s) && back.some(({ goal }) => is('turnin', 948)(goal)), 'Onu taken with Cave Mushrooms');
	// The Tower of Althalaxx stands by Buzzbox 323 on the north loop: done there, Delgren's letter carried to Ashenvale.
	const buzz = at(first, 'turnin 1002 (Buzzbox 323)', is('turnin', 1002));
	const tower = at(first, 'turnin 966', is('turnin', 966));
	assert.ok(buzz < tower && tower < at(first, 'turnin 4763', is('turnin', 4763)), 'the tower between Buzzbox 323 and the northern Blackwood camp');
	assert.ok(!back.some(({ goal }) => goal.quest === 965 || goal.quest === 966), 'the return does not walk to the tower');
});


test('Alliance 12-20 zone order: every quest the Eastern Kingdoms loop adds has its include record', () => {
	const inc = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8')).overrides.include;
	for (const q of [127, 250, 199, 86614, 436, 297, 298, 301, 86613, 86758, 257, 258, 86585, 118, 119, 122, 124, 120, 121, 3741, 132, 135, 141, 142, 155, 104]) {
		assert.ok(inc.some((e) => e.q === q && /Alliance 12-20 re-order/.test(e.reason)), `include ${q} is recorded`);
	}
});

const waitsOnVendor = (st) => st.goals.some((g) => g.t === 'vendor' && !g.optional && forAllOnly(g.only)) && st.goals.some((g) => !['vendor', 'note'].includes(g.t) && !g.optional);


test('Alliance 12-20 zone order: no step waits on a vendor visit once its real goals are done', { skip }, () => {
	const offenders = [];
	for (const guide of ['02-westfall', '03-darkshore', '03-loch-modan', '03-darkshore-return', '04-redridge-mountains'].map((g) => `forever/alliance/${g}.guide`)) {
		for (const st of compiled(guide).steps) if (forAllOnly(st.only) && waitsOnVendor(st)) offenders.push(`${guide}: ${st.title}`);
	}
	assert.deepEqual(offenders, [], 'steps holding on a vendor visit');
});


// Flow (Alliance 12-20, 2026-11-07): players reach the 22-24 Wetlands visit about two levels higher since the
// Eastern Kingdoms loop, so Rethiel's Fire Taboo (level 23) is taken when Tramping Paws is handed in, its flint
// from the Fenrunners on the walk to Ironbeard's Tomb, and handed in on the first Rethiel stop at 27-29 with
// Blisters on the Land: no second Rethiel stop for it.
test('Alliance 12-20: Fire Taboo is taken from Rethiel at 22-24, its flint on the way to the tomb, handed in on the first Rethiel stop at 27-29', { skip }, () => {
	const low = goals(ASHENVALE);
	const paws = low.find(({ goal }) => is('turnin', 276)(goal));
	assert.ok(low.some(({ goal, s }) => is('accept', 277)(goal) && s === paws.s), 'taken with Tramping Paws');
	const flint = low.find(({ goal }) => goal.t === 'collect' && goal.item === 2611);
	const bag = low.find(({ goal }) => goal.t === 'collect' && goal.item === 3349);
	assert.ok(flint && bag && flint.s === bag.s, 'the flint on the walk to Ironbeard\'s Tomb');
	const wet = goals(WETLANDS);
	const hand = wet.find(({ goal }) => is('turnin', 277)(goal));
	assert.ok(hand && wet.some(({ goal, s }) => is('accept', 275)(goal) && s === hand.s), 'handed in with Blisters on the Land taken');
	// #2871 added a flint step for a character who reaches 06-wetlands still carrying Fire Taboo short of its flint
	// (`when onquest 277`); the route player arrives with it done, so it is neither taken nor worked again there.
	const carriedOnly = (step) => (step.when || []).some((p) => p.k === 'onquest' && !p.neg && (p.q || []).includes(277));
	assert.ok(!wet.some(({ step, goal }) => ((goal.t === 'collect' && goal.item === 2611) && !carriedOnly(step)) || is('accept', 277)(goal)), 'not taken or worked again at 27-29');
	assert.equal(wet.filter(({ step, goal }) => goal.npc === 1244 && !dungeonOnly(step)).map(({ s }) => s).filter((v, i, a) => a.indexOf(v) === i).length, 2, 'Rethiel on two stops of the solo route (Fire Taboo and Blisters in, Blisters out)');
});


// Flow (2026-11-08, Alliance 12-20): A Watchful Eye and the Rogues' Mathias and the Defias (both from level 20) are
// not taken on the Eastern Kingdoms loop: players pass Theocritus and SI:7 at 19-20 there, and a level 20 step on
// those stops cost the level model a grind (#1219's round on 60c8c38dc). They stay at 24 and on 06-ashenvale.
test('forever/alliance/03-loch-modan.guide: A Watchful Eye and Mathias and the Defias wait for the 24 visit and Ashenvale\'s Stormwind stop', { skip }, () => {
	const list = goals(LOCH_MODAN);
	for (const q of [94, 2360]) assert.ok(!list.some(({ goal }) => is('accept', q)(goal)), `${q} is not taken on the loop`);
	assert.ok(goals(REDRIDGE).some(({ goal }) => is('accept', 94)(goal)), 'A Watchful Eye at 24');
	assert.ok(goals('forever/alliance/06-ashenvale.guide').some(({ goal }) => is('accept', 2360)(goal)), 'Mathias and the Defias on 06-ashenvale');
});


// --- Alliance quest volume, flow follow-up (2026-11-08): the stops the added quests cost are folded
// into walks the route makes anyway (the release audit's flow findings on the quest-volume batch).
test('Alliance quest volume follow-up: the added quests ride on walks the route already makes', { skip }, () => {
	const first = (list, pred) => list.findIndex(({ goal }) => pred(goal));
	const tel = goals('forever/alliance/nightelf/01-teldrassil.guide');
	const shayla = first(tel, is('turnin', 490));
	assert.ok(shayla > first(tel, is('turnin', 98398)) && shayla < first(tel, (g) => g.t === 'kill' && g.quest === 486), 'Teldrassil: the fang bounty is handed to Shayla on the walk south from the Oracle Glade to Ursal');
	assert.ok(first(tel, is('accept', 931)) < first(tel, (g) => g.t === 'collect' && g.quest === 2518), 'Teldrassil: the Strange Fronded Plant is taken on the walk north to Lady Sathrah');
	const owl = first(tel, (g) => g.t === 'use' && g.quest === 98067 && g.oi === 1);
	assert.ok(owl > first(tel, is('accept', 98046)) && owl < first(tel, is('turnin', 923)), 'Darnassus: the tunnel-mouth owl is placed on the walk south from the Enclave');
	const wet = goals('forever/alliance/06-wetlands.guide');
	assert.ok(first(wet, is('turnin', 469)) > first(wet, is('accept', 465)), 'Wetlands: Halloran after Stoutfist');
});


// Starting-zone review 0.3.6 (Alliance 1-12): the level 5 Priest robe chains ride on stops the start guides
// already make: the trainer's letter on the start area's last stop at 5, the town trainer on the first town
// stop (with a quest everyone takes there), the wounded NPC on a walk the route makes, the robe on the next
// stop at the town trainer. Priests only (route-fixes include 5621-5626).
test('Alliance starting zones: the level 5 Priest robe quests ride on stops the route already makes', { skip }, () => {
	const chains = [
		['forever/alliance/human/01-elwynn-forest.guide', 5623, 5624, is('accept', 60)],
		['forever/alliance/dwarf/01-dun-morogh.guide', 5626, 5625, is('accept', 99158)],
		['forever/alliance/gnome/01-dun-morogh.guide', 5626, 5625, is('accept', 99158)],
		['forever/alliance/nightelf/01-teldrassil.guide', 5622, 5621, is('accept', 98391)],
	];
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	for (const [guide, letter, garments, townGoal] of chains) {
		for (const q of [letter, garments]) assert.ok(fixes.overrides.include.some((r) => r.q === q), `${q} is a route-fixes include`);
		const list = goals(guide);
		const take = at(list, `${guide}: accept ${letter}`, is('accept', letter));
		const deliver = at(list, `${guide}: turnin ${letter}`, is('turnin', letter));
		const accept = at(list, `${guide}: accept ${garments}`, is('accept', garments));
		const heal = at(list, `${guide}: heal the wounded NPC`, (g) => g.t === 'kill' && g.quest === garments);
		const robe = at(list, `${guide}: turnin ${garments}`, is('turnin', garments));
		assert.ok(take < deliver && deliver < accept && accept < heal && heal < robe, `${guide}: letter, town trainer, wounded NPC, robe in that order`);
		for (const i of [take, deliver, accept, heal, robe]) {
			assert.ok(forClass('PRIEST')(list[i]) && !forClass('WARRIOR')(list[i]), `${guide}: ${list[i].goal.t} ${list[i].goal.quest} is for Priests only`);
		}
		const town = at(list, `${guide}: the town stop`, townGoal);
		assert.equal(list[deliver].step, list[town].step, `${guide}: the letter goes in on the town stop everyone makes`);
		assert.ok(list.slice(heal + 1, robe).some(everyone), `${guide}: the robe waits for the next town stop, no trip back for it`);
	}
});


// Starting-zone review 0.3.6: Elwynn's last Goldshire stop goes Dughan, Smith Argus beside him, then back into the
// inn for William Pestle's The Escape (after the #613 brewing scene) and the inn's class letters: one pass.
test('Elwynn: the last Goldshire stop takes Smith Argus with Dughan, before going back into the inn for William Pestle', { skip }, () => {
	const list = goals('forever/alliance/human/01-elwynn-forest.guide');
	const dughan = at(list, 'turnin 39', is('turnin', 39));
	const argus = at(list, 'accept 1097', is('accept', 1097));
	const escape = at(list, 'accept 114', is('accept', 114));
	assert.ok(dughan < argus && argus < escape, 'Dughan, Argus, then William');
	assert.equal(list[argus].step, list[escape].step, 'one Goldshire stop');
});


// #1257 (Dwarf Shaman 24, Duskwood): the arrow sought the Pygmy Venom Web Spiders by Sven's camp in the
// north, where few spawn among the wolves and bigger spiders, and the tip put them east of the cemetery.
// Half their western spawns lie on the Hushed Bank west of Raven Hill: the arrow goes there (places
// record) and the tip says so (guide-fixes record).
test('#1257: Duskwood\'s Pygmy Venom Web Spiders are sought on the Hushed Bank west of Raven Hill', { skip }, () => {
	const guide = 'forever/alliance/04-redridge-mountains.guide';
	const place = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'places.json'), 'utf8')).places.find((p) => p.quest === 245 && p.objective === 1);
	assert.ok(place, 'the spot is a record');
	const { goal } = goals(guide)[at(goals(guide), 'kill 539 quest 245', (g) => g.t === 'kill' && g.quest === 245)];
	assert.equal(goal.map, 1431);
	assert.ok(Math.abs(goal.x - place.at.x) < 0.5 && Math.abs(goal.y - place.at.y) < 0.5, `the arrow goes to ${place.at.x},${place.at.y}, not ${goal.x},${goal.y}`);
	const spawns = refData().npcs[539].spawns[1431];
	const near = [...spawns.pts, ...(spawns.more || [])].filter((p) => Math.hypot(p[0] - goal.x, p[1] - goal.y) < 7).length;
	assert.ok(near >= 8, `most western spawns are near the spot (${near})`);
	const rec = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes.find((f) => f.at.quest === 245 && f.tip);
	assert.ok(rec, 'the tip is a record');
	assert.deepEqual(stepTips(guide, /kill 539 quest 245/), [rec.tip]);
	assert.doesNotMatch(rec.tip, /east of the cemetery/);
});


// Final route review, Alliance 1-30 (2026-11-08): Night Elves took Further Concerns (35) from Marshal Dughan at the
// end of their Darkshore guide (level 14) and handed it to Guard Thomas on 03-loch-modan's Elwynn road at about 21:
// a level 10 quest carried through two guides for a fraction of its XP. 0.4.0 route audit (B5): nightelf/02-darkshore
// no longer takes it, and neither 03-loch-modan nor 04-redridge-mountains waits for it.
test('forever/alliance/03-loch-modan.guide: Further Concerns is no longer carried to the Elwynn road for Night Elves', { skip }, () => {
	for (const g of ['forever/alliance/03-loch-modan.guide', 'forever/alliance/04-redridge-mountains.guide']) {
		assert.ok(!goals(g).some(({ goal }) => goal.quest === 35), `${g}: no Further Concerns`);
	}
});


// Final route review, Alliance 1-30 (2026-11-08): 06-ashenvale walked from Menethil Harbor through Dun Algaz, Loch
// Modan and the North Gate pass to Ironforge for Lomac Gearstrip, though every Alliance character has had both the
// Menethil Harbor and the Ironforge flight paths since 03-loch-modan (06-wetlands flies the same leg).
test('forever/alliance/06-ashenvale.guide: final review: Menethil Harbor to Ironforge by gryphon', { skip }, () => {
	const list = goals('forever/alliance/06-ashenvale.guide');
	const boran = at(list, 'turnin 279', is('turnin', 279));
	const lomac = at(list, 'turnin 1072', is('turnin', 1072));
	const between = list.slice(boran + 1, lomac).map(({ goal }) => goal);
	assert.ok(between.some((g) => g.t === 'fly'), 'a flight to Ironforge');
	assert.ok(!between.some((g) => g.t === 'goto' && (g.map === 1432 || g.map === 1426)), 'no walk through Loch Modan or Dun Morogh');
});


// Final route review, Alliance 1-30 (2026-11-08): in 06-ashenvale the walk into Stonetalon ("Head south past Mystral
// Lake into the Talondeep Path") was the tip of the Kaela and Gaxim step, after Piznik's mine, and Ziz Fizziks' hand-in
// and his next quest were two steps at one hut.
test('forever/alliance/06-ashenvale.guide: final review: the Talondeep Path tip before Piznik, Ziz Fizziks in one step', { skip }, () => {
	const guide = 'forever/alliance/06-ashenvale.guide';
	const list = goals(guide);
	at(list, 'accept 1090', is('accept', 1090));
	const lines = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8');
	assert.ok(lines.indexOf('Talondeep Path tunnel') >= 0 && lines.indexOf('Talondeep Path tunnel') < lines.indexOf('accept 1090'), 'the tunnel tip comes before Piznik');
	assert.ok(!stepTips(guide, /turnin 1070/).some((t) => /Talondeep/.test(t)), 'not on the Kaela and Gaxim step');
	// #1370: the hand-in of Gerenzo's Orders (1092) is a group-quest step of its own, right before the Super Reaper
	// step: still one stop at Ziz Fizziks.
	const ziz = at(list, 'turnin 1092', is('turnin', 1092));
	const reaper = at(list, 'accept 1093', is('accept', 1093));
	assert.ok(list[reaper].s - list[ziz].s <= 1 && list[reaper].s >= list[ziz].s, 'one stop at Ziz Fizziks');
});


// Final route review, Alliance 1-30 (2026-11-08): The Weathered Grave (225) and Morgan Ladimore (227) are talk-only
// (level 35, from 28) and the Duskwood return walks past the grave at 29-30, but an old race filter offered them to
// Dwarves and Skyborne only. Every race takes them (optional, offered from 28).
test('forever/alliance/07-thousand-needles.guide: final review: The Weathered Grave for every race from 28', { skip }, () => {
	const list = goals('forever/alliance/07-thousand-needles.guide');
	for (const [t, q] of [['accept', 225], ['turnin', 225], ['accept', 227], ['turnin', 227]]) {
		const { step, goal } = list[at(list, `${t} ${q}`, is(t, q))];
		assert.ok(!(goal.only && goal.only.races) && !(step.only && step.only.races), `${t} ${q} has no race filter`);
	}
	assert.ok(list[at(list, 'accept 225', is('accept', 225))].goal.optional, 'optional: offered from 28');
});


// Ingest report (2026-11-08): 7 of the 13 players who took The Family and the Fishing Pole (1141) on 0.3.4 abandoned it
// at 13-24; the accept said "only with Fishing" but was offered to everyone. It is a step of its own for characters
// with Fishing now.
test('Auberdine: The Family and the Fishing Pole is offered only to characters with Fishing', { skip }, () => {
	for (const guide of ['forever/alliance/nightelf/01-teldrassil.guide', 'forever/alliance/03-darkshore.guide']) {
		const list = goals(guide);
		const { step } = list[at(list, 'accept 1141', is('accept', 1141))];
		assert.ok((step.when || []).some((p) => p.k === 'skill' && !p.neg && /fishing/i.test(JSON.stringify(p))), `${guide}: under when skill Fishing`);
		assert.ok(step.goals.every((g) => g.quest === 1141), `${guide}: nothing else waits on the gate`);
	}
});


// Final route review follow-up (2026-11-08): the Dwarf and Gnome starts crossed Ironforge five times after the
// Thelsamar gryphon (a bare goto to Tinker Town's mailbox, back to the Great Forge for the flight path, the Hall of
// Arms, the Forlorn Cavern, the Military Ward, the High Seat, then the tram). Now one round: Great Forge, Tinker Town,
// the Forlorn Cavern, the Mystic Ward, the High Seat, the Military Ward, the tram.
for (const DUN_MOROGH of DUN_MOROGHS) test(`${DUN_MOROGH}: final review: Ironforge in one round of the city`, { skip }, () => {
	const list = goals(DUN_MOROGH);
	const gryth = at(list, 'turnin 6388', is('turnin', 6388));
	const fp = at(list, 'getfp Ironforge', (g) => g.t === 'getfp' && /Ironforge/.test(g.location || g.text || ''));
	assert.equal(list[fp].step, list[gryth].step, 'the flight path with Gryth');
	const tram = at(list, 'goto Deeprun Tram', (g) => g.t === 'goto' && g.text === 'Deeprun Tram');
	const city = list.slice(gryth, tram + 1);
	assert.ok(!city.some(({ goal }) => goal.t === 'goto' && goal.text === 'Ironforge'), 'no bare goto into Tinker Town');
	const order = [is('accept', 97263), is('turnin', 97263), is('turnin', 291)].map((p, k) => at(list, `stop ${k}`, p));
	assert.ok(gryth < order[0] && order[0] < order[1] && order[1] < order[2] && order[2] < tram, 'Tinker Town, Eldrun, the senator, the tram');
	const trains = city.filter(({ goal }) => goal.t === 'train' && goal.class === true).map(({ goal }) => goal);
	assert.ok(trains.every((g) => g.only), 'each trainer stop names its classes');
});


// --- Raene's Cleansing (1045, 2026-11-08): kill four Bloodtooth Guards and bring Ran
// Bloodtooth's Skull (players' recordings and the server's quest record agree); the
// guide asked for four kills of Ran Bloodtooth himself.
test(`${WETLANDS}: Raene's Cleansing asks for four Bloodtooth Guards and Ran Bloodtooth's Skull, not four Ran Bloodtooths`, { skip }, () => {
	const list = goals(WETLANDS);
	at(list, 'kill 3932 quest 1045.1 (Bloodtooth Guard)', (g) => g.t === 'kill' && g.quest === 1045 && g.npc === 3932);
	at(list, "collect 5388 quest 1045.2 (Ran Bloodtooth's Skull)", (g) => g.t === 'collect' && g.quest === 1045 && g.item === 5388);
	assert.ok(!list.some(({ goal }) => goal.t === 'kill' && goal.quest === 1045 && goal.npc === 3696), 'no kill goal for Ran Bloodtooth x4');
});

// Every compiled point of a goal (its own and its spots), in world yards from a recorded point.
function nearestYards(goal, map, x, y) {
	const pts = [goal, ...(goal.spots || [])].filter((o) => o.x != null);
	return Math.min(...pts.map((o) => yards({ map, x: o.x, y: o.y }, { map, x, y })));
}


// vW1: People's Militia part 2 and Moonbrook Espionage left 02-westfall's second half (Sentinel -> Moonbrook ->
// Sentinel at 16) for 03-loch-modan's 19-20 Westfall walk, where the messenger and the traitor already go to Moonbrook.
test(`${WESTFALL} / ${LOCH_MODAN}: #1415 (vW1): People's Militia part 2 and Alba's crates ride on the 19-20 Moonbrook walk`, { skip }, () => {
	const west = goals(WESTFALL);
	for (const q of [14, 92747, 92748]) assert.ok(!west.some(({ goal }) => goal.quest === q), `02-westfall no longer has ${q}`);
	for (const q of [13, 92745]) assert.ok(west.some(({ goal }) => is('turnin', q)(goal)), `02-westfall still hands in ${q}`);
	const loch = goals(LOCH_MODAN);
	const i = (what, t, q) => at(loch, what, is(t, q));
	assert.equal(loch[i('accept 14', 'accept', 14)].step, loch[i('turnin 132', 'turnin', 132)].step, '14 taken with Wiley\'s report at Sentinel Hill');
	assert.equal(loch[i('accept 92747', 'accept', 92747)].step, loch[i('turnin 132', 'turnin', 132)].step, '92747 taken there too');
	const work = at(loch, "14's Defias", (g) => g.t === 'kill' && g.quest === 14);
	assert.ok(work < at(loch, 'the messenger', (g) => g.t === 'collect' && g.quest === 142), 'Moonbrook before the messenger');
	assert.equal(loch[i('turnin 14', 'turnin', 14)].step, loch[i('accept 155', 'accept', 155)].step, 'handed in when the traitor is taken');
	assert.ok(i('turnin 92748', 'turnin', 92748) > i('turnin 155', 'turnin', 155), 'Sprite Jumpsprocket on the Stormwind stop before the boat');
});


// vLM1: Crocolisk Hunting (385) with Twisting the Knife at the Farstrider Lodge (Loch Crocolisks drop its meat and
// skins: recordings show 5 people looting skins in Loch Modan). vLM2: a player without The Defias Brotherhood (65) from
// 02-westfall never sees Wiley's chain, so the Westfall stretch is gated on it and the fresh starter goes from
// Goldshire to General Marcus at Stormwind's gate and flies back to Lakeshire.
test(`${LOCH_MODAN}: #1415 (vLM1, vLM2): Crocolisk Hunting at the lodge; the Westfall stretch only with The Defias Brotherhood`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const take = at(list, 'accept 385', is('accept', 385));
	assert.equal(list[take].step, list[at(list, 'accept 86758', is('accept', 86758))].step, '385 with Twisting the Knife');
	for (const item of [2924, 2925]) assert.equal(list[at(list, `collect ${item}`, (g) => g.t === 'collect' && g.item === item)].step, list[at(list, 'Daggerfang', (g) => g.quest === 86758 && g.t === 'collect')].step, `item ${item} with Daggerfang`);
	assert.equal(list[at(list, 'turnin 385', is('turnin', 385))].step, list[at(list, 'turnin 86758', is('turnin', 86758))].step, 'handed in with Twisting the Knife');
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, LOCH_MODAN), 'utf8').split(/\n(?=step )/);
	const westfall = text.filter((s) => /^\s+zone Westfall/m.test(s) || /quest (14|92747|142|155)\b|accept (104|14)\b|turnin (132|141|142|155)\b/.test(s));
	assert.ok(westfall.length >= 8, 'the Westfall stretch is there');
	for (const s of westfall) assert.match(s, /^\s+when turnedin 65$/m, `gated on 65: ${s.split('\n')[0]}`);
	const fresh = text.filter((s) => /^\s+when !turnedin 65$/m.test(s));
	assert.ok(fresh.some((s) => /turnin 120\b/.test(s)) && fresh.some((s) => /fly "Lakeshire"/.test(s)), 'the fresh starter hands Solomon\'s letter to Marcus and flies back');
});


// Recorded spots (2026-11-09): Old Murk-Eye is killed on the beach by the lighthouse (5 people), not at his one spawn
// point 240 yd north; the gills come from the whole north coast (31 people), not only its west end.
test(`${LOCH_MODAN} / ${WESTFALL}: #1415: Old Murk-Eye and the murloc gills where players get them`, { skip }, () => {
	const loch = goals(LOCH_MODAN);
	const scale = loch[at(loch, 'collect 3636', (g) => g.t === 'collect' && g.item === 3636)].goal;
	assert.ok(nearestYards(scale, 1436, 33.7, 83.9) < 60, `the scale leads to the lighthouse beach (${scale.x},${scale.y})`);
	assert.ok(PLACES().some((p) => p.id === 'westfall-old-murk-eye'), 'data/places.json keeps it');
	const gills = PLACES().find((p) => p.quest === 92744 && p.objective === 1);
	assert.ok(gills && gills.path && gills.path.points.length >= 4, 'the gill place walks the coast');
	const xs = gills.path.points.map(([x]) => x);
	assert.ok(Math.min(...xs) <= 43 && Math.max(...xs) >= 55, 'from the mine to the Jansen Stead');
});


// vWL4: Insane Druids (the Dor'Danil Barrow Den, Kayneth before and after) is optional (#1336 and #1341 promised its
// barrow-entrance step publicly); Trying Times with Razormaw Needling at Howin; the Fen Creepers along the river.
// (The Eye of Paleth, which this case also pinned to the last Menethil stop, moved to 30-40/01 with Lifting the Curse in
// the 0.4.0 level tidy.)
test(`${WETLANDS}: #1415 (vWL4): Insane Druids optional, Trying Times at Howin, creepers on the river`, { skip }, () => {
	const list = goals(WETLANDS);
	const druids = list.filter(({ goal }) => goal.quest === 1012);
	assert.ok(druids.length >= 5 && druids.find(({ goal }) => goal.t === 'accept').goal.optional, 'Insane Druids is there, its accept optional');
	assert.ok(druids.filter(({ goal }) => goal.t !== 'accept').every(({ step }) => (step.when || []).some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(1012))), 'its steps only for those who took it');
	assert.equal(list[at(list, 'accept 98246', is('accept', 98246))].step, list[at(list, 'accept 98245', is('accept', 98245))].step, 'Trying Times with Razormaw Needling');
	const creepers = PLACES().find((p) => p.id === '610-wetlands-fen-creepers');
	assert.ok(creepers.path && creepers.path.points[0][0] > 45, 'the creeper place starts on the river by Einar');
	const kill = list[at(list, 'kill 1040', (g) => g.t === 'kill' && g.quest === 275)];
	assert.ok(nearestYards(kill.goal, 1437, 40.6, 32.9) < 150, `the creepers lead along the river (${kill.goal.x},${kill.goal.y})`);
});


// Level tidy 0.4.0: Geltharis (The Branch of Cenarius, 1031) and the three Insane Druids (1012) are level 32, three
// over a player at 06-wetlands' Xavian and Forest Song stretch (recordings: 25th percentile about 29). No later visit
// fits them, so both are group choices: their offers never hold a step, and their work waits for "Do it with a group".
// Fix round 1 (0.4.0): a solo player who took either anyway is told to abandon it, on a step only for the solo branch.
test(`${WETLANDS}: level tidy 0.4.0: The Branch of Cenarius and Insane Druids are group choices, never solo work at 29`, { skip }, () => {
	const list = goals(WETLANDS);
	const grouped = (step, q) => (step.when || []).some((p) => p.k === 'group' && !p.neg && [].concat(p.q).includes(q));
	for (const q of [1031, 1012]) {
		const mine = list.filter(({ goal }) => goal.quest === q);
		assert.ok(mine.length > 0, `${q} is in the guide`);
		assert.ok(mine.filter(({ goal }) => goal.t === 'accept').every(({ goal }) => goal.optional), `${q}: the accept is optional`);
		const work = mine.filter(({ goal }) => !['accept', 'turnin', 'abandon'].includes(goal.t));
		assert.ok(work.length > 0 && work.every(({ step }) => grouped(step, q)), `${q}: its objectives are on the group branch`);
		const drop = mine.filter(({ goal }) => goal.t === 'abandon');
		assert.ok(drop.every(({ goal, step }) => goal.optional && (step.when || []).some((p) => p.k === 'group' && p.neg && [].concat(p.q).includes(q))), `${q}: the abandon only on the solo branch`);
		assert.ok(mine.filter(({ goal }) => goal.t === 'turnin').every(({ step }) => grouped(step, q) || (step.when || []).some((p) => p.k === 'complete' && !p.neg)), `${q}: handed in only after the group work`);
	}
});


// #1386 sweep (Plan line, 0.3.7): a Night Elf Druid loading 06-wetlands fresh without Trial of the Sea Lion (272) was
// sent to Moonglade for a pendant they can't make. Split by quest state, as horde/06-hillsbrad-foothills does. The
// steps are for Skyborne Druids too (#1775: Forever opens the chain to them): the same gates hold for both.
test(`${WETLANDS}: #1415: the Night Elf and Skyborne Druid Moonglade opening only with Trial of the Sea Lion or Aquatic Form in hand`, { skip }, () => {
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, WETLANDS), 'utf8').split(/\n(?=step )/);
	const druid = text.filter((s) => /only NightElf,Skyborne,Druid\n/.test(s) && /Moonglade|Darnassus/.test(s) && !/Boat to/.test(s));
	assert.ok(druid.length >= 4, `the Druid Moonglade and Darnassus steps, for Night Elves and Skyborne (${druid.length})`);
	assert.ok(!text.some((s) => /only NightElf,Druid\n/.test(s) && /Moonglade|Darnassus/.test(s)), 'none of them leaves Skyborne Druids out');
	for (const s of druid) assert.match(s, /^\s+when (onquest 272|turnedin 272|onquest 5061)$/m, `gated: ${s.split('\n')[0]}`);
	const pendant = text.find((s) => /turnin 272\b/.test(s));
	assert.ok(!/accept 5061/.test(pendant), 'the Aquatic Form accept is its own step (a when onquest 272 turns false at the hand-in)');
	assert.match(pendant, /Shrine of Remulos/, 'the halves are joined at the shrine (recordings: Moonglade 36,41-42), not in Stormwind');
});


// Redridge's elite Wanted posters (169, 95999): their steps were all-optional and ungated, so the route passed them at
// once and nobody was led to Gar'im's cave or the keep (players' recordings: 14-15 people handed each in, most at
// 22-23). Now the player opts in with "Do it with a group" and the step holds until the head and the staff are in.
test(`${REDRIDGE}: #1415: Gath'Ilzogg and Incinerator Gar'im are steps the player opts into, not steps passed at once`, { skip }, () => {
	const text = fs.readFileSync(path.join(OFFICIAL_DIR, REDRIDGE), 'utf8').split(/\n(?=step )/);
	for (const [q, item] of [[169, 3633], [95999, 271872]]) {
		const s = text.find((t) => new RegExp(`collect ${item} quest ${q}\\b`).test(t));
		assert.ok(s, `the ${item} step is there`);
		assert.match(s, new RegExp(`^\\s+when group ${q}$`, 'm'), `${q}'s step waits for the player's choice`);
		assert.ok(!new RegExp(`collect ${item} quest ${q} optional`).test(s), `${q}'s collect holds the step`);
	}
});


// Alther's Mill (98386) asks for 12 Greater Tarantulas AND 6 Tarantula Eggs (an object objective in the data since the
// Forge cutover); the step listed only the spiders, so the eggs had no goal and the hand-in at Oslow waited on them
// unannounced. Players' recordings: 32 people clicked the eggs around the mill (46-49,38-45). Sweep over every leveling
// guide (an objective of a handed-in quest with no goal anywhere on the faction's route): no other real case (the
// rest are bought items: buy goals).
test(`${REDRIDGE}: #1415: Alther's Mill's Tarantula Eggs have their goal beside the spiders`, { skip }, () => {
	const list = goals(REDRIDGE);
	const spiders = at(list, 'kill 505 (98386)', (g) => g.t === 'kill' && g.quest === 98386);
	const eggs = at(list, 'the Tarantula Eggs', (g) => g.t === 'interact' && g.quest === 98386 && g.object === 673101);
	assert.equal(list[eggs].step, list[spiders].step, 'eggs and spiders in one step');
	assert.ok(eggs < at(list, 'turnin 98386', is('turnin', 98386)), 'before the hand-in');
});


// Expanding Horizons (97914) is taken from Thundris at 15-16 and was handed to Baros on 06-ashenvale's Stormwind stop
// at ~25, its reply (97926) back to Thundris on 06-wetlands' Auberdine stop at ~28: two guides of carry each. The route
// passes Baros on 03-loch-modan's last Stormwind stop, right before the boat that lands at Thundris (03-darkshore-return):
// both go in there now (#1415, flow audit: a passed ender at 86 yd). 06-ashenvale and 06-wetlands keep optional fallbacks.
test(`${LOCH_MODAN} / ${DARKSHORE_RETURN}: #1415: Expanding Horizons goes to Baros before the boat, Making Do to Thundris where it lands`, { skip }, () => {
	const loch = goals(LOCH_MODAN);
	const baros = at(loch, 'turnin 97914', is('turnin', 97914));
	const boat = loch.findLastIndex(({ goal }) => goal.t === 'goto' && /Boat to/.test(goal.text || ''));
	assert.ok(boat > 0 && baros < boat, 'Baros before the last boat, back to Auberdine');
	assert.ok(loch[at(loch, 'accept 97926', is('accept', 97926))].goal.optional, 'Making Do taken there, optional (#453)');
	const dark = goals(DARKSHORE_RETURN);
	assert.equal(dark[at(dark, 'turnin 97926', is('turnin', 97926))].s, 1, 'Making Do handed to Thundris on the first Auberdine stop');
	const ash = goals(ASHENVALE);
	assert.ok(ash[at(ash, 'turnin 97914', is('turnin', 97914))].step.when.some((p) => p.k === 'onquest'), '06-ashenvale keeps only a fallback for a character still carrying it');
});


// Night Elves landed in Auberdine at the end of Teldrassil and killed Tide Crawlers on the Long Wash for Gwennyth's
// bones, but Buzzbox 827 (983, Crawler Legs) was taken from Wizbang in the next guide and its legs gathered on the same
// beach in 03-darkshore at 15 (flow audit: Wizbang passed at 5 yd, a missed merge on the crawlers). Taken and done on
// that first beach walk now (#1415).
test(`${TELDRASSIL}: #1415: Buzzbox 827 is taken on the first Auberdine stop and its crawler legs gathered on the Long Wash`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const take = at(list, 'accept 983', is('accept', 983));
	assert.equal(list[take].step, list[at(list, 'accept 3524', is('accept', 3524))].step, 'with Gwennyth\'s quest');
	const legs = at(list, 'collect 5385', (g) => g.t === 'collect' && g.item === 5385);
	assert.equal(list[legs].step, list[at(list, 'the bones', (g) => g.t === 'collect' && g.item === 12242)].step, 'on the bones step');
	assert.ok(legs < at(list, 'turnin 983', is('turnin', 983)), 'handed to the Buzzbox there');
});


// doctor-house (#1429): a Night Elf Hunter who had just trained in the Dwarven District was sent to "Go to Stormwind
// City", a point in the Trade District, then back to the Dwarven District for the errands. The goto was a zone-entry
// line the route had placed after the training step, when every class but the Shaman is already in the city.
// It is gone; the Shaman's return from Ironforge ends where the tram comes out.
test(`${WESTFALL}: doctor-house's report (#1429): no "Go to Stormwind City" after training in Stormwind`, { skip }, () => {
	const list = goals(WESTFALL);
	const train = list.findIndex(({ step, goal }) => goal.t === 'train' && step.title === 'Stormwind' && !(step.only && step.only.classes && step.only.classes.join() === 'SHAMAN'));
	assert.ok(train >= 0, 'the Stormwind training step is in the guide');
	const next = list.slice(train + 1).find(({ step }) => step !== list[train].step && !(step.only && step.only.classes && step.only.classes.includes('SHAMAN') && step.only.classes.length === 1));
	assert.notEqual(next.goal.t, 'goto', `the step after the training is the errands, not a goto: ${next.step.title}`);
	for (const { step, goal } of list) if (goal.t === 'goto' && goal.map === 1453 && step.only && step.only.classes && step.only.classes.join() === 'SHAMAN' && /Stormwind City/.test(goal.text || '') && goal.x < 70) assert.ok(goal.y < 15, `the Shaman's tram return ends at the tram (${goal.x},${goal.y})`);
});


// frostyends (#1442): a level-17 Night Elf Hunter on 03-darkshore could not take the Beached Sea Turtle (4727): the
// turtles offer their quests only once Washed Ashore (4681) is handed in (players' recordings: 30 of 32 accepts by
// characters with 4681 done, no recorded offer without it). 03-darkshore had Gwennyth's two quests for every race but
// Night Elves, who get them in Teldrassil and their own Darkshore guide; a Night Elf without them (a skipped step, or
// the guide loaded fresh) was sent to a turtle that offers nothing. Now everyone without them takes them in Auberdine,
// beside the steps that need them; a Night Elf who has them passes the goals as done.
test(`${DARKSHORE}: frostyends's report (#1442): Washed Ashore is on the Auberdine stop for every race before the Beached Sea Turtles`, { skip }, () => {
	const list = goals(DARKSHORE);
	for (const [t, q] of [['accept', 3524], ['turnin', 3524], ['accept', 4681], ['turnin', 4681]]) {
		const { step, goal } = list[at(list, `${t} ${q}`, is(t, q))];
		assert.ok(![step.only, goal.only].some((o) => o && o.races && !o.races.includes('NightElf')), `${t} ${q} applies to Night Elves too`);
	}
	for (const q of [4727, 4725]) assert.ok(at(list, 'turnin 4681', is('turnin', 4681)) < at(list, `accept ${q}`, is('accept', q)), `Washed Ashore is handed in before ${q}`);
});

// #1508/#1518 (0.3.6): after the tunnel post, 03-loch-modan sent everyone through the tunnel into Dun Morogh, a
// waypoint for players who walk to Ironforge. Dwarves and Gnomes have the Ironforge flight path from their Dun Morogh
// guide, so the arrow then turned them back to Thelsamar to fly. 0.4.0 (#2025): the flight is for whoever knows the
// Ironforge flight path, whatever the race (players' recordings: Humans, Night Elves and Skyborne who had it flew),
// and the tunnel walk for whoever doesn't, a Dwarf or Gnome without it included.
test('forever/alliance/03-loch-modan.guide: the flight to Ironforge goes by the Ironforge flight path, the tunnel walk for the rest (#1508, #1518)', { skip }, () => {
	const list = goals('forever/alliance/03-loch-modan.guide');
	const post = at(list, 'turnin 86585', is('turnin', 86585));
	const stormpike = at(list, 'turnin 301', is('turnin', 301));
	const between = list.slice(post + 1, stormpike).filter(({ step }) => !dungeonOnly(step));
	const taxi = (step, neg) => (step.when || []).some((p) => p.k === 'taxi' && !!p.neg === neg && /Ironforge/.test(p.name || p.location || JSON.stringify(p)));
	const fly = between.find(({ goal }) => goal.t === 'fly');
	assert.ok(fly, 'a flight to Ironforge');
	assert.ok(taxi(fly.step, false), 'the flight step is `when taxi "Ironforge"`');
	assert.ok(!fly.step.only || !fly.step.only.races, 'for every race');
	const walks = between.filter(({ goal }) => goal.t === 'goto' && (goal.map === 1426 || goal.map === 1455));
	assert.ok(walks.some(({ goal }) => goal.map === 1426), 'the tunnel into Dun Morogh');
	for (const { step } of walks) {
		assert.ok(taxi(step, true), `${step.title}: \`when !taxi "Ironforge"\``);
		assert.ok(!step.only || !step.only.races, `${step.title}: for every race`);
	}
});


// Position sweep (0.3.6, the patrol check): Mountaineer Kadrell walks the road through Thelsamar (his
// spawn 34.17,47.84, a 97 yd walk). The data's point, 32.63,49.74, is the south end of the road, 55 yd from his spawn,
// so his goals got no walk circle and players met him 60-90 yd from the arrow (35 people, most at 34-36,46-48). His
// goals point within 15 yd of his spawn, where the compiler draws his walk.
test('Loch Modan (Dwarf, Gnome): Mountaineer Kadrell\'s goals point at his walk through Thelsamar', { skip }, () => {
	for (const f of ['forever/alliance/dwarf/01-dun-morogh.guide', 'forever/alliance/gnome/01-dun-morogh.guide']) {
		const g = goals(f);
		for (const [what, pred] of [['turnin 414', is('turnin', 414)], ['accept 416', is('accept', 416)], ['accept 1339', is('accept', 1339)], ['turnin 416', is('turnin', 416)]]) {
			const goal = g[at(g, what, pred)].goal;
			assert.ok(goal.map === 1432 && Math.abs(goal.x - 33.8) < 0.3 && Math.abs(goal.y - 48.3) < 0.3, `${f} ${what} at Kadrell's walk (${goal.x},${goal.y})`);
		}
	}
});


// Position sweep (0.3.6, the patrol check): Sentinel Shayla Nightbreeze walks the road west of Dolanaar
// (10 people took her bounty and 13 handed it in along the road from 41.3,50.8 to 38.2,54.4, half of them 70-130 yd
// from the arrow); the steps said she stands beside the gate.
test('Teldrassil: Shayla\'s steps say she walks the road', { skip }, () => {
	const g = goals('forever/alliance/nightelf/01-teldrassil.guide');
	for (const [what, pred] of [['accept 490', is('accept', 490)], ['turnin 490', is('turnin', 490)]]) {
		const step = g[at(g, what, pred)].step;
		assert.match(step.note || '', /walks (?:this stretch of )?(?:the )?road/, `${what}: the tip says she walks`);
		assert.doesNotMatch(step.note || '', /stands beside/, `${what}: not "stands beside"`);
	}
});


// #1508 follow-up (0.3.6): about half of the Humans, Night Elves and Skyborne recorded on 03-loch-modan (0.3.5) also
// had the Ironforge flight path and flew Thelsamar -> Ironforge from the tunnel waypoints; landing in the Great
// Forge, "Into Ironforge" (the city gate) then led them back out. The two walking waypoints drop in Ironforge.
test('forever/alliance/03-loch-modan.guide: the tunnel and gate waypoints drop once the player is in Ironforge (#1508)', { skip }, () => {
	const steps = compiled('forever/alliance/03-loch-modan.guide').steps.filter((st) => st.goals.some((g) => g.t === 'goto' && (g.map === 1426 || (g.map === 1455 && g.x === 21.6))));
	assert.equal(steps.length, 2, 'Into Dun Morogh and Into Ironforge');
	for (const st of steps) assert.ok((st.when || []).some((p) => p.k === 'zone' && p.neg && /Ironforge/.test(p.name)), `${st.title}: when !zone "Ironforge"`);
});


// Players' route (0.3.6): Bloom of the Heavens (98208, 98209; 2950 XP) is taken from Sylessa
// Duskwhisper by Menethil's docks on 06-wetlands' first Menethil stop, Nord'el picked up on the shore just south of
// the town (players' recorded spot), handed in on the next Menethil stop, and the follow-up handed to Thundris
// Windweaver in Auberdine when the boat lands there.
test(`${WETLANDS}: Bloom of the Heavens rides on the Menethil stops and the boat to Auberdine`, { skip }, () => {
	const list = goals(WETLANDS);
	const take = at(list, 'accept 98208', is('accept', 98208));
	assert.equal(list[take].s, list[at(list, 'accept 471', is('accept', 471))].s, 'taken on the first Menethil stop, beside James Halloran');
	const nordel = at(list, "collect Nord'el", (g) => g.t === 'collect' && g.quest === 98208);
	assert.ok(take < nordel && nordel < at(list, 'turnin 281', is('turnin', 281)), "Nord'el before the walk north to the hovels");
	assert.ok(located(list[nordel]) && yards(list[nordel].goal, { map: 1437, x: 12.2, y: 63.8 }) < 30, "the arrow leads to the recorded spot");
	const back = at(list, 'turnin 98208', is('turnin', 98208));
	const next = at(list, 'accept 98209', is('accept', 98209));
	assert.ok(back < next && list[back].s === list[at(list, 'turnin 471', is('turnin', 471))].s, 'handed in on the next Menethil stop, then the follow-up taken');
	const thundris = at(list, 'turnin 98209', is('turnin', 98209));
	const boat = at(list, 'Menethil boat to Auberdine', (g) => g.t === 'goto' && g.map === 1437 && /Auberdine/.test(g.text || ''));
	assert.ok(next < boat && boat < thundris, 'take the follow-up in Menethil and hand it in after the crossing');
	assert.ok(thundris < at(list, 'turnin 994', is('turnin', 994)), 'on the Auberdine stop, before Terenthis and the flight to Astranaar');
	assert.ok((list[thundris].step.when || []).some((p) => p.k === 'onquest' && !p.neg), 'only for a character carrying it');
});


// Players' route (0.3.6): Vengeful Trail (98417, 1700 XP) is taken from Maseara Autumnmoon on the first
// Forest Song stop; Satyrnaar (the Circle of Imprisonment, Kurothel's Knapsack beside it) is walked between Fallen Sky
// Lake and Kayneth Stillwind's hand-in, where the scroll goes to Maseara. Shared Fury (98418) is not taken.
test(`${WETLANDS}: Vengeful Trail's scroll is picked up at Satyrnaar on the way back to Forest Song`, { skip }, () => {
	const list = goals(WETLANDS);
	const take = at(list, 'accept 98417', is('accept', 98417));
	assert.equal(list[take].s, list[at(list, 'turnin 4581', is('turnin', 4581))].s, 'taken on the first Forest Song stop');
	const lake = at(list, 'collect 5508 (Fallen Moonstone)', (g) => g.t === 'collect' && g.quest === 1035);
	const scroll = at(list, 'collect Vine-Wrapped Scroll', (g) => g.t === 'collect' && g.quest === 98417);
	const circle = at(list, "Satyrnaar's circle", (g) => g.t === 'interact' && g.quest === 1140 && g.oi === 2);
	const kayneth = at(list, 'turnin 1011', is('turnin', 1011));
	assert.ok(lake < circle && circle < kayneth && list[scroll].s === list[circle].s, 'Satyrnaar between Fallen Sky Lake and Kayneth, the scroll with the circle');
	assert.ok(located(list[scroll]) && yards(list[scroll].goal, { map: 1440, x: 81.7, y: 49.2 }) < 30, 'the arrow leads to the recorded knapsack');
	assert.equal(list[at(list, 'turnin 98417', is('turnin', 98417))].s, list[kayneth].s, "handed to Maseara on Kayneth's stop");
	assert.ok(!list.some(({ goal }) => goal.quest === 98418), 'Shared Fury is left out');
});


// Players' route (0.3.6): Twisted Hatred (98403, 900 XP), Tallonkai's Forever follow-up to Twisted Hatred
// (932), is a group quest (Xethorr the Wicked is a level 12 elite): offered on the jewel's hand-in to Tallonkai, its
// Befouled Webwoods and Xethorr sit north-west of Dolanaar on the way to the Oracle Glade once Shayla's hand-in moved to the
// walk south from the glade to Ursal (shorter for everyone). 0.4.0 audit: the accept is for groups only, like the other
// group quests (with it in a solo log, While you're here could offer the elite), and it goes back to Tallonkai on the
// next Dolanaar stop, upstairs in the same inn, before Lake Al'Ameth and Ursal.
test(`${TELDRASSIL}: Twisted Hatred's webwoods on the way to the Oracle Glade for groups, handed in on the next Dolanaar stop`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const take = at(list, 'accept 98403', is('accept', 98403));
	const jewel = at(list, 'turnin 2459', is('turnin', 2459));
	assert.ok(jewel < take && list[take].s === list[jewel].s + 1, "offered right after the jewel's hand-in");
	assert.ok((list[take].step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(98403) && !p.neg), 'the accept is under when group 98403');
	const webs = at(list, 'kill 272096', (g) => g.t === 'kill' && g.quest === 98403);
	const moss = at(list, 'collect 281023', (g) => g.t === 'collect' && g.quest === 98403);
	const glade = at(list, 'accept 937', is('accept', 937));
	assert.ok(jewel < webs && webs < glade && list[moss].s === list[webs].s, 'between the jewel hand-in at Dolanaar and the glade');
	assert.ok((list[webs].step.when || []).some((p) => p.k === 'group' && [p.q].flat().includes(98403) && !p.neg), 'Xethorr is elite: under when group 98403');
	const hand = at(list, 'turnin 98403', is('turnin', 98403));
	assert.ok(hand > at(list, 'accept 99050 (Byancie)', is('accept', 99050)), 'handed to Tallonkai on the Dolanaar stop after the glade');
	assert.ok(hand < at(list, 'kill 486 (Ursal)', (g) => g.t === 'kill' && g.quest === 486), 'before Lake Al\'Ameth and Ursal');
	assert.ok((list[hand].step.when || []).some((p) => p.k === 'complete' && !p.neg), 'only once the quest is done');
});


// #1556: Dartol's Rod's Wooden Key (5475) drops only from the Crazed (3834, 44%) and Withered Ancients (3919, 45%)
// north of the moonwell, and its line named neither: the compiler named a source only when it drops the item at 50%
// or more. An item only one or two located sources of one kind drop, each at 20% or more, names them both now.
test('Alliance Wetlands & Ashenvale: the Wooden Key line names the Ancients that drop it (#1556)', { skip }, () => {
	const list = goals('forever/alliance/06-wetlands.guide');
	const { goal } = list[at(list, 'collect 5475', (g) => g.t === 'collect' && g.item === 5475)];
	assert.deepEqual([goal.fromId, goal.fromAlsoId].sort((a, b) => a - b), [3834, 3919], 'both Ancients are named');
	assert.equal(goal.fromKind, 'npc');
});


// #1833 (Ami2, NightElf Druid 19, 0.3.7): A Hunter's Challenge (258) must be back at Daryl the Youngling within 12
// minutes, and the boars' step also carried Crocolisk Hunting's crocolisks and Daggerfang, so the timer ran on the
// shore (recordings on 0.3.5+: 3 fails at 12:00 in 17 accepts). Now the boars come alone, 258 goes straight back to
// Daryl, then the shore.
test(`${LOCH_MODAN}: #1833: A Hunter's Challenge is handed in before the crocolisks and Daggerfang`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const take = at(list, 'accept 258', is('accept', 258));
	const back = at(list, 'turnin 258', is('turnin', 258));
	assert.ok(take < back, 'taken before it is handed in');
	assert.ok(list.slice(take + 1, back).every(({ goal }) => !['kill', 'collect', 'interact', 'use'].includes(goal.t) || goal.quest === 258), 'no other quest\'s field work while A Hunter\'s Challenge runs');
	assert.ok(back < at(list, 'Crocolisk Meat', (g) => g.t === 'collect' && g.item === 2924), 'the crocolisks after the hand-in');
	assert.ok(back < at(list, "Marek's Croc-Hunting Knife", (g) => g.t === 'collect' && g.item === 279591), 'Daggerfang after the hand-in');
});


// #1866 (ǝxǝ.ozuǝɹnɐๅ, NightElf Druid 28, 0.3.7): the Tome of Mel'Thandris (The Howling Vale, 1022) was read on the
// first visit to Shael'dryn's moonwell, among the Terrowulf packs (28-30) and their rare Packlord (32), with no warning
// (players' recordings: reads at 28-32, median 29; 2 deaths in the vale at 28 and 29). It is read on the later visit,
// after the Hidden Shrine (1055 handed in at 29-30), and the step warns of the packs and the Packlord.
test(`${WETLANDS}: #1866: the Tome of Mel'Thandris is read on the later moonwell visit, with a warning`, { skip }, () => {
	const list = goals(WETLANDS);
	const tome = at(list, 'interact 19027 (Tome of Mel\'Thandris)', (g) => g.t === 'interact' && g.object === 19027 && g.quest === 1022);
	assert.ok(tome > at(list, 'turnin 1055 (the Hidden Shrine)', is('turnin', 1055)), 'after the Hidden Shrine, on the later moonwell visit');
	assert.ok(tome > at(list, 'turnin 1026', is('turnin', 1026)), 'not on the first visit');
	assert.ok(tome < at(list, 'turnin 1022', is('turnin', 1022)), 'before Melyria takes it');
	const tip = [].concat(list[tome].step.note || []).join(' ');
	assert.match(tip, /Careful:.*Packlord/, tip);
	assert.match(tip, /tunnel/, tip);
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(fixes.deliberate.pairs.some((p) => p.faction === 'Alliance' && `${p.a}` === 'turnin,1055' && `${p.b}` === 'task,1022'), 'a record the build keeps');
});


// #1867 (Teldrassil, Camping 101: Skinning, 97949): Lyreena didn't offer it because the character already knew Camp
// Chair, the Skinning camp item a trainer teaches from skill 20, yet the step waited for the quest. Every start
// guide's Camping 101 step now applies only while its profession's camp item is unknown (`when !knows <spell>`),
// besides `when skill <profession> 1`.
test(`${TELDRASSIL}: #1867: Camping 101: Skinning is skipped once Camp Chair is known`, { skip }, () => {
	const elf = { race: 'NightElf', raceName: 'Night Elf', faction: 'Alliance', cls: 'DRUID', className: 'Druid', level: 6 };
	const skinner = 'w.skills[393] = { name = "Skinning", rank = 1, maxRank = 75 }';
	const open = questGoalStatus(TELDRASSIL, 97949, elf, { skills: skinner });
	const known = questGoalStatus(TELDRASSIL, 97949, elf, { skills: `${skinner}; w.spells[1229517] = true` });
	const accept = (list) => list.find((v) => v.startsWith('accept '));
	assert.ok(accept(open) && !/ (na|skipped)$/.test(accept(open)), `a skinner without Camp Chair still gets the step: ${accept(open)}`);
	assert.match(accept(known) || '', / (na|skipped)$/, 'with Camp Chair known the step does not apply');
});


// #1984: Captain Garran Vimes never offers Vimes's Report (1288) after The Deserters (1287): at least 10 recorded
// hand-ins of 1287 and no run of 1288 at all. The 40-50 Alliance Theramore steps waited on its accept; the route
// leaves it out (the 0.4.0 rebuild applies the record).
test('route-fixes leaves Vimes\'s Report out on the Alliance side (#1984)', () => {
	const { overrides } = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'route-fixes.json'), 'utf8'));
	assert.ok(overrides.skip.some((r) => r.q === 1288 && r.faction === 'Alliance'), 'route-fixes leaves 1288 out on the Alliance side');
});


// 大地瓜 (#1089), mrdick47 (#1811), CircusCyaneus (#2413): Sentinel Selarin, who gives Trek to Ashenvale in Auberdine,
// was not beside Terenthis. She isn't killed and respawning: she stays only a few minutes, after someone hands in
// Volcor's escort (caltman24 watched her come and leave about 5 minutes later; players' recordings: 19 of 27 players on
// the 0.3.6+ route left the step without her quest, some after 12-45 minutes, and players who handed in the escort
// themselves took it within 1-3 minutes). So every step that takes it says she comes and goes, never holds the player
// (optional), and a second chance follows the player's own hand-in of Escape Through Force (994).
test('Trek to Ashenvale (#1089, #1811): Sentinel Selarin comes and goes; her quest never holds a step and is offered again after the escort', { skip }, () => {
	assert.equal(refData().npc(3694).name, 'Sentinel Selarin');
	const held = stepsHolding((g) => g.t === 'accept' && g.quest === 990);
	assert.ok(held.length > 0, 'the route takes Trek to Ashenvale');
	const bad = held
		.filter(({ step, goal }) => !goal.optional || !/\b(few minutes|once she comes|comes)\b/i.test(notesOf(step, goal)) || /\brespawns?\b/i.test(notesOf(step, goal)))
		.map(({ guide, step }) => `${guide} "${step.title}": accept 990 holds the step, or says she respawns, or doesn't say she comes and goes`);
	assert.deepEqual(bad, []);
	const afterEscort = held.filter(({ step, goal }) => {
		const i = step.goals.indexOf(goal);
		return i > 0 && step.goals[i - 1].t === 'turnin' && step.goals[i - 1].quest === 994;
	});
	assert.ok(afterEscort.some(({ guide }) => guide === ASHENVALE), '06-ashenvale offers it right after the escort hand-in to Terenthis');
});


test('Dwarf Paladin: carry ten linen before the Ironforge flight; farm only the shortfall after taking 1648', { skip }, () => {
	const file = path.join(OFFICIAL_DIR, DWARF_DUN_MOROGH);
	const guide = compiled(DWARF_DUN_MOROGH);
	const supply = guide.steps.findIndex(s => s.goals.some(g => g.t === 'collect' && g.item === 2589 && !g.quest));
	const fallback = guide.steps.findIndex(s => s.goals.some(g => g.t === 'collect' && g.quest === 1648));
	const flight = guide.steps.findIndex(s => s.goals.some(g => g.t === 'fly' && g.location === 'Ironforge'));
	const take = guide.steps.findIndex(s => s.goals.some(is('accept', 1648)));
	const hand = guide.steps.findIndex(s => s.goals.some(is('turnin', 1648)));
	assert.ok(supply >= 0 && supply < flight && flight < take && take < fallback && fallback < hand);
	const blocks = fs.readFileSync(file, 'utf8').split(/^step /m).slice(1);
	const text = `guide forever/alliance/dwarf/01-dun-morogh\ntitle Dun Morogh\nfaction Alliance\nrace Dwarf\nlevels 1-14\nzone Ironforge\nstep ${blocks[supply]}step ${blocks[fallback]}step Continue\n  zone Ironforge\n  task "Continue"\n`;
	const pack = buildSimPack([{ file, text }], refData());
	try {
		assert.deepEqual(pack.diag.list, []);
		const g = pack.guides[0];
		for (const [bags, carried, done, step, map] of [
			[0, false, false, 1, 1432], [10, false, false, 3, null], [3, true, false, 2, 1426],
			[10, true, false, 3, null], [0, false, true, 3, null],
		]) {
			const [r] = playGuide(pack, g, { race: 'Dwarf', faction: 'Alliance', cls: 'PALADIN',
				before: `w.level=12;w.addItem(2589,${bags});${carried ? 'w.moveTo(1455,24.2,74.7);w.setZone("Ironforge")' : ''}\n${carried ? 'w.onQuest(1648,{{required=10,type="item"}})' : ''}\n${done ? 'w.complete({1648})' : ''}`,
				script: `local E=Polestar.Engine;local p=E.GetWaypoint();local gate=p and p.map
					if gate==1455 then stub.world.moveTo(1426,51.6,34.0);stub.world.setZone("Dun Morogh");stub.advance(1) end
					p=E.GetWaypoint();emit({step=E.GetStepIndex(),gate=gate,map=p and p.map,held=C_QuestLog.IsOnQuest(1648)})`,
			});
			assert.equal(r.step, step, `bags=${bags}, carried=${carried}, turned in=${done}`);
			if (carried && bags < 10) assert.equal(r.gate, 1455, 'leave by the Ironforge gate first');
			if (map) assert.equal(r.map, map);
			assert.equal(r.held, carried, 'collecting for a future visit must not grant the quest');
		}
	} finally { pack.dispose(); }
});


// Alliance 1-12 audit (0.4.0, #2025) had dropped the Night Elves' first Auberdine bind (nightelf/02-darkshore): 1 of 6
// recorded people who bound there hearthed back. Since 2026-12-03 (Fitz: a levelling guide binds in the town it quests
// from) it binds Auberdine again, in the inn on the first stop: the guide comes back to Auberdine twice, once after a
// walk of about 3.5 minutes (route model), and the arrow takes the Hearthstone for such walks by itself.
test(`${NE_DARKSHORE}: binds Auberdine on the first stop; Teldrassil's Dolanaar and Westfall's Sentinel Hill binds stay`, { skip }, () => {
	const list = goals(NE_DARKSHORE);
	const binds = list.filter(({ goal }) => goal.t === 'sethome');
	assert.deepEqual(binds.map(({ goal }) => goal.location), ['Auberdine'], 'one bind, at Auberdine');
	assert.equal(binds[0].s, list[at(list, 'accept 983 (Wizbang Cranktoggle, in the inn)', is('accept', 983))].s, 'on the first Auberdine stop, beside Wizbang in the inn');
	assert.ok(goals(TELDRASSIL).some(({ goal }) => goal.t === 'sethome' && goal.location === 'Dolanaar'), 'Teldrassil binds Dolanaar');
	assert.ok(goals(WESTFALL).some(({ goal }) => goal.t === 'sethome' && goal.location === 'Sentinel Hill'), 'Westfall binds Sentinel Hill');
});


// Alliance 1-12 audit (0.4.0, #2025): Night Elves took Marshal Dughan's Further Concerns (35) at the end of their
// Darkshore guide, but nothing in the Night Elf route works Guard Thomas' chain (Westfall's east-Elwynn loop is the Dwarves'
// and Gnomes'); in players' recordings 12 Night Elves took it and 1 handed it in. A Fishy Peril (40) stays: Remy and
// Dughan stand side by side.
test(`${NE_DARKSHORE}: Night Elves no longer take Further Concerns; A Fishy Peril stays`, { skip }, () => {
	const list = goals(NE_DARKSHORE).filter(nightElf);
	assert.ok(!list.some(({ goal }) => is('accept', 35)(goal)), 'no accept 35 in the Night Elf Darkshore');
	assert.ok(at(list, 'accept 40', is('accept', 40)) < at(list, 'turnin 40', is('turnin', 40)), 'A Fishy Peril taken and handed in');
});


// Alliance 1-12 audit (0.4.0, #2025): a Night Elf who loads nightelf/02-darkshore without Teldrassil's Long Wash
// took Buzzbox 827 (983) from Wizbang and carried it, a level 10 quest, to 03-darkshore at about 17. The crawlers
// and Buzzbox 827 are on the beach the guide's turtle step already walks: the legs and the hand-in are there, only
// while the quest is carried (Teldrassil's players hand it in on the Long Wash).
test(`${NE_DARKSHORE}: Buzzbox 827 is handed in on the beach before the first loop, only while carried`, { skip }, () => {
	const list = goals(NE_DARKSHORE).filter(nightElf);
	const take = at(list, 'accept 983', is('accept', 983));
	const give = at(list, 'turnin 983', is('turnin', 983));
	assert.ok(take < give && give < at(list, 'turnin 954', is('turnin', 954)), 'taken in Auberdine, handed in before Bashal\'Aran');
	assert.ok(list[give].step.when.some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(983)), 'only while 983 is carried');
	assert.ok(list.slice(take, give).some(({ goal }) => goal.t === 'collect' && goal.item === 5385), 'the Crawler Legs first');
});


test('Alliance starter travel: the tram stays inside until Nipsy, and druids leave from the hippogryphs', { skip }, () => {
	for (const guide of DUN_MOROGHS) {
		const list = goals(guide);
		const monty = at(list, 'Monty', is('accept', 6661));
		const nipsy = at(list, 'Nipsy', is('turnin', 6662));
		const rat = list[at(list, 'catch Deeprun Rat', (g) => g.t === 'kill' && g.npc === 13016 && g.quest === 6661)].goal;
		assert.ok(rat.x == null && rat.y == null, 'the rats are inside the tram, not outside Tinker Town');
		const position = ({ map, x, y, f }) => [map, x, y, f];
		assert.deepEqual(position(list[monty].goal), [1455, 78, 51.4, 'e'], 'Monty uses the Ironforge entrance');
		assert.deepEqual(position(list[nipsy].goal), [1453, 64.5, 7.5, 'e'], 'Nipsy uses the Era-frame Stormwind entrance, not a point under the keep');
		assert.ok(list.slice(0, monty).some(({ goal }) => goal.t === 'enter' && goal.location === 'Deeprun Tram'));
		const exit = list.slice(nipsy + 1, at(list, 'Furen', is('turnin', 1338))).find(({ goal }) => goal.t === 'enter' && goal.location === 'Stormwind City');
		assert.deepEqual(position(exit.goal), position(list[nipsy].goal), 'leave the tram only after speaking to Nipsy');
	}
	const list = goals(TELDRASSIL);
	const stone = at(list, 'Moonkin Stone', (g) => g.t === 'use' && g.item === 15208);
	const bear = at(list, 'Bear Form', is('turnin', 6001));
	for (const [from, to, x, y] of [[at(list, 'Body and Heart', is('accept', 6001)), stone, 58.4, 93.9], [stone, bear, 36.4, 45.6], [bear, list.length, 58.4, 93.9]]) {
		const leg = list.slice(from, to);
		assert.ok(at(leg, 'flight master', (g) => g.t === 'goto' && g.x === x && g.y === y) < at(leg, 'flight', (g) => g.t === 'fly'));
	}
});


// Alliance 1-12 audit (0.4.0, #2025): a Gnome Warlock walked from Gakin in Stormwind to Surena Caledon at the
// Brackwell Pumpkin Patch and back for The Binding, then Westfall's east-Elwynn loop walked the same road to the
// bridge and Brackwell again. The Dun Morogh guides now end with 1688 taken from Gakin; Surena's Choker and The
// Binding are on 02-westfall's east-Elwynn loop (about 1,000 yd less walking).
test('Dun Morogh (Gnome): Surena Caledon is taken from Gakin, her choker and The Binding are left to Westfall', { skip }, () => {
	for (const guide of ['forever/alliance/gnome/01-dun-morogh.guide', 'forever/alliance/dwarf/01-dun-morogh.guide']) {
		const list = goals(guide).filter(forClass('WARLOCK'));
		assert.ok(at(list, 'turnin 1715', is('turnin', 1715)) < at(list, 'accept 1688', is('accept', 1688)), `${guide}: 1715, then 1688 at Gakin`);
		assert.ok(!list.some(({ goal }) => goal.quest === 1689 || (goal.t === 'collect' && goal.item === 6810) || is('turnin', 1688)(goal)), `${guide}: no Surena walk or Binding`);
	}
});


// Danger at the spot (#1575), Alliance 1-12 audit (0.4.0): warnings where players died on the current route.
test('Alliance starts: Careful tips at Frostmane Hold, Stonesplinter Valley, Ban\'ethil Barrow and Elder Finseer\'s river', { skip }, () => {
	for (const [guide, pred, says] of [
		['forever/alliance/dwarf/01-dun-morogh.guide', (g) => g.t === 'kill' && g.quest === 287, /Frostmane Hideskinners/],
		['forever/alliance/gnome/01-dun-morogh.guide', (g) => g.t === 'kill' && g.quest === 287, /Frostmane Hideskinners/],
		['forever/alliance/dwarf/01-dun-morogh.guide', (g) => g.t === 'kill' && g.quest === 224, /Headsplitter/],
		['forever/alliance/gnome/01-dun-morogh.guide', (g) => g.t === 'kill' && g.quest === 224, /Headsplitter/],
		[TELDRASSIL, (g) => g.t === 'collect' && g.quest === 483, /Gnarlpine Defenders/],
		[ELWYNN, (g) => g.t === 'collect' && g.quest === 91751, /Elder Finseer/],
	]) {
		const list = goals(guide);
		const { step } = list[at(list, `${guide}: ${says}`, pred)];
		assert.match([step.note, step.tip].flat().filter(Boolean).join(' '), says, `${guide}: "${step.title}" warns`);
	}
});


// 0.4.0 route audit, Alliance 12-21 (B1): Humans trained at Goldshire (about 11) and next at the Stormwind
// stop before the boat (about 16); the Thor flight's Stormwind visit at about 13 passes Old Town, Cathedral
// Square and the Mage Quarter, so the level 12 spells are learned there.
test(`${WESTFALL}: Humans train on the Thor flight's Stormwind visit`, { skip }, () => {
	const list = goals(WESTFALL).filter(forRaceOf('Human'));
	const osric = at(list, 'turnin 6281', is('turnin', 6281));
	const back = at(list, 'fly back to Sentinel Hill', (g) => g.t === 'fly' && g.location === 'Sentinel Hill');
	const train = list.findIndex(({ goal }, i) => i > osric && i < back && goal.t === 'train' && goal.class);
	assert.ok(train > 0, 'a class training goal between Osric Strang and the flight back');
	for (const cls of ['WARRIOR', 'PALADIN', 'HUNTER', 'ROGUE', 'PRIEST', 'MAGE', 'WARLOCK']) assert.ok(forClass(cls)(list[train]), `${cls} trains there`);
});


// 0.4.0 route audit, Alliance 12-21 (B7): after the last Westfall hand-ins the guide said to walk to Stormwind
// (about 2,300 yd). Every start knows both flight paths by then; players' recordings (0.3.5+): of 19 people
// measured there, 15 flew Sentinel Hill -> Stormwind and 4 used the Hearthstone, none walked.
test(`${WESTFALL}: the last Sentinel Hill stop flies to Stormwind`, { skip }, () => {
	const list = goals(WESTFALL);
	const last = at(list, 'turnin 92745', is('turnin', 92745));
	const fly = list.findIndex(({ goal }, i) => i > last && goal.t === 'fly');
	assert.ok(fly > last && list[fly].step === list[last].step, 'the flight is on the Sentinel Hill stop');
	assert.equal(list[fly].goal.location, 'Stormwind');
	assert.ok(!compiled(WESTFALL).steps.some((st) => /Walk to Stormwind/.test(st.note || '')), 'no tip says to walk there');
});


// 0.4.0 route audit, Alliance 12-21 (B9, #2082): a player with the Hearthstone in Auberdine hearthed at the end of
// 03-loch-modan and the guide still sent him to the Stormwind dock. The gryphon, the Stormwind errands and the boat
// stay the default way back (the level model reads the end without them as slower), and every step of it drops once
// the player is in Darkshore; training is added to that stop (the next train step was 06-ashenvale's, at 25-27).
test(`${LOCH_MODAN}: #2082: the way back to Auberdine drops once in Darkshore, with training on the way`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const lastLakeshire = list.findLastIndex(({ goal }) => is('turnin', 89)(goal));
	const back = list.slice(lastLakeshire + 1).filter(({ step }) => step !== list[lastLakeshire].step);
	assert.ok(back.some(({ goal }) => goal.t === 'goto' && /Boat to Auberdine/.test(goal.text || goal.label || '')), 'the boat is the default way back');
	for (const { step } of back) assert.ok((step.when || []).some((p) => p.k === 'zone' && p.neg && /Darkshore/.test(p.name)), `${step.title}: \`when !zone "Darkshore"\``);
	const train = back.find(({ goal }) => goal.t === 'train' && goal.class);
	assert.ok(train, 'a training stop in Stormwind before the boat');
	for (const cls of ['WARRIOR', 'PALADIN', 'HUNTER', 'ROGUE', 'PRIEST', 'MAGE', 'WARLOCK']) assert.ok(forClass(cls)(train), `${cls} trains there`);
	for (const q of [92748, 97914, 1788]) assert.ok(back.some(({ goal }) => is('turnin', q)(goal)), `turnin ${q} on that stop`);
});


// A player on 0.4.1.1 went to the Westfall guide's boat to Auberdine, landed in Darkshore and was sent back to
// Stormwind: the boat was the last goal of Gilbert Gray's fishing step, which only counted at the Stormwind dock, so the
// guide held the player there until they sailed back (#2082's bug, at the end of another guide). The boat is a step of
// its own and, with the fishing errand before it, drops once the player is in Darkshore; the Darkshore guide's own
// opening boat does too, so the hand-over doesn't send them back either.
test(`${WESTFALL}: the boat to Auberdine and the harbour's fishing errand drop once in Darkshore, and so does the Darkshore guide's opening boat`, { skip }, () => {
	const darkshoreGate = (step) => (step.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'Darkshore');
	const steps = compiled(WESTFALL).steps;
	const boat = steps[steps.length - 1];
	assert.ok(boat.goals.some((g) => g.t === 'goto' && /Boat to Auberdine/.test(g.text || g.label || '')), 'the guide ends on the boat');
	assert.ok(boat.goals.every((g) => g.t === 'goto'), 'the boat is a step of its own');
	assert.ok(darkshoreGate(boat), 'the boat: `when !zone "Darkshore"`');
	const fishing = steps.find((st) => st.goals.some((g) => is('accept', 95065)(g)));
	assert.ok(fishing && darkshoreGate(fishing), 'Fishin\' Time: `when !zone "Darkshore"`');
	const opening = compiled('forever/alliance/03-darkshore.guide').steps[0];
	assert.ok(opening.goals.some((g) => g.t === 'goto' && /Boat to Auberdine/.test(g.text || g.label || '')) && darkshoreGate(opening), 'the Darkshore guide\'s opening boat: `when !zone "Darkshore"`');
});


// 0.4.0 route audit, Alliance 12-21 (F2, with 03-darkshore-return's Cat Form trip): Night Elf and Skyborne Druids
// took Trial of the Sea Lion (272) at about 17 and fetched the Westfall half on a gryphon of its own to Sentinel Hill
// in 04-redridge-mountains (about 25), then joined the halves on a Moonglade trip of its own in 06-wetlands (about
// 28). The Westfall stretch of 03-loch-modan passes the Gold Coast Quarry, close to the Strange Lockbox (Westfall
// 17.9,33.2): the half is collected there, so the Cat Form trip can finish 272 and Aquatic Form at about 22.
test(`${LOCH_MODAN}: Druids collect the Westfall half pendant on the Westfall stretch`, { skip }, () => {
	const list = goals(LOCH_MODAN);
	const half = at(list, 'collect 15882', (g) => g.t === 'collect' && g.item === 15882);
	const { step } = list[half];
	assert.ok(step.when.some((p) => p.k === 'onquest' && !p.neg && [p.q].flat().includes(272)), 'only with Trial of the Sea Lion in the log');
	assert.ok(forClass('DRUID')(list[half]) && !forClass('WARRIOR')(list[half]), 'Druids only');
	assert.ok(half > at(list, 'the Defias Messenger', (g) => g.t === 'collect' && g.quest === 142) && half < at(list, 'accept 104', is('accept', 104)), 'between the messenger\'s road and the lighthouse');
});


// 0.4.0 route audit (B9, with the 21-30 audit's numbers): the Menethil tip said the Wetlands visit comes "at about 22"; it
// comes after Ashenvale and the Stonetalon Mountains, where players are 24-27.
test(`${LOCH_MODAN}: the Menethil tip names when the Wetlands visit comes, not a wrong level`, { skip }, () => {
	const step = compiled(LOCH_MODAN).steps.find((st) => st.title === 'Menethil Harbor');
	assert.ok(step && /after Ashenvale/.test(step.note || ''), 'the tip says the Wetlands come after Ashenvale');
	assert.ok(!/about 22/.test(step.note || ''), 'no "about 22"');
});


// 0.4.0 route audit (B2/B3, with the start guides): Gnome Warlocks took Surena's Choker on a walk of its own from
// Stormwind to the Brackwell Pumpkin Patch and back at the end of Dun Morogh; 02-westfall's east Elwynn loop walks
// past her (the Downstream river). The choker is taken there, The Binding on a Goldshire -> Stormwind hop before Westfall.
test(`${WESTFALL}: Gnome Warlocks take Surena's Choker on the east Elwynn loop and summon the voidwalker before Westfall`, { skip }, () => {
	const list = goals(WESTFALL).filter(forRaceOf('Gnome')).filter(forClass('WARLOCK'));
	const choker = at(list, 'collect 6810', (g) => g.t === 'collect' && g.item === 6810);
	const goldshire = at(list, 'turnin 39 (Goldshire)', is('turnin', 39));
	const binding = at(list, 'turnin 1689', is('turnin', 1689));
	assert.ok(at(list, 'Downstream', (g) => g.t === 'collect' && g.quest === 91733) < choker && choker < goldshire, 'the choker after Downstream, before Goldshire');
	assert.ok(goldshire < at(list, 'turnin 1688', is('turnin', 1688)) && binding < at(list, 'accept 36 (the Jansen Stead)', is('accept', 36)), 'the summoning after Goldshire, before Westfall');
	for (const i of [choker, binding]) assert.ok(list[i].step.when.some((p) => p.k === 'onquest' && !p.neg), `${list[i].step.title}: only while The Binding is carried`);
	assert.ok(!goals(WESTFALL).filter(forClass('WARRIOR')).some(({ goal }) => goal.quest === 1688 || goal.quest === 1689), 'Warlocks only');
});


// Alliance 20-30 audit (0.4.0, #2025): 06-wetlands bound at the Deepwater Tavern on its first Menethil stop and again at
// Astranaar on the Ashenvale visit. With the Astranaar bind gone the Hearthstone stays on Menethil, where the guide
// goes after Ashenvale (the flight to Auberdine and the boat): the addon's route planner over nine race and class runs
// finds it 1.5 minutes shorter per run, the Deepwater hearths taking the place of the Astranaar ones one for one.
test(`${WETLANDS}: the last bind before the Duskwood return is the Deepwater Tavern (Alliance 20-30 audit)`, { skip }, () => {
	const binds = goals(WETLANDS).filter(({ goal }) => goal.t === 'sethome');
	assert.ok(binds.length >= 1, 'the guide binds the Hearthstone');
	assert.equal(binds[binds.length - 1].goal.location, 'Deepwater Tavern', 'the last bind is the Deepwater Tavern');
	assert.ok(!binds.some(({ goal }) => goal.location === 'Astranaar'), 'no bind at Astranaar');
	assert.ok(goals(ASHENVALE).some(({ goal }) => goal.t === 'sethome' && goal.location === 'Astranaar'), "06-ashenvale's Astranaar bind stays");
});


// Alliance 20-30 audit (0.4.0, #2025): Gathering the Cure's Lunar Fungal Blooms grow in the moonkin caves just east
// of Auberdine, on the way south; 03-darkshore-return went to Onu at the Grove first and walked back north for them.
test(`${DARKSHORE_RETURN}: the Lunar Fungus is picked on the way south, before Onu (Alliance 20-30 audit)`, { skip }, () => {
	const list = goals(DARKSHORE_RETURN);
	const fungus = at(list, 'Lunar Fungus (6123)', (g) => g.t === 'collect' && g.quest === 6123 && g.item === 15851);
	const onu = at(list, 'Onu (948)', is('turnin', 948));
	assert.ok(fungus < onu, 'the blooms come before Onu');
});


// Alliance 20-30 audit (0.4.0, #2025): 06-ashenvale trains every class but Druids in Ironforge and rides the tram to
// Stormwind, where 04-redridge-mountains begins; its Shaman steps sent Shamans back on the tram to the same trainer,
// at the same level, and back again.
test(`${REDRIDGE}: no tram back to Ironforge for Shamans trained there on 06-ashenvale's last stops (Alliance 20-30 audit)`, { skip }, () => {
	const ironforge = goals(ASHENVALE).find(({ step, goal }) => goal.t === 'train' && goal.class && ((goal.only && goal.only.classes) || (step.only && step.only.classes) || []).includes('SHAMAN'));
	assert.ok(ironforge, "06-ashenvale's Ironforge stop trains Shamans");
	const back = compiled(REDRIDGE).steps.filter((st) => /Tram to Ironforge|Shaman training/.test(st.title));
	assert.deepEqual(back.map((st) => st.title), [], 'no Shaman tram steps');
});


// Alliance 20-30 audit (0.4.0, #2025): Druids end 03-darkshore-return at Mathrengyl Bearwalker in Darnassus, a Druid
// trainer, at about 22-23; their next training was 04-redridge-mountains' Stormwind stop at about 25.
test(`${DARKSHORE_RETURN}: Druids train at Mathrengyl Bearwalker on the Cat Form hand-in (Alliance 20-30 audit)`, { skip }, () => {
	const list = goals(DARKSHORE_RETURN);
	const catForm = at(list, 'Cat Form (98397) to Mathrengyl', is('turnin', 98397));
	const step = list[catForm].step;
	assert.ok(step.goals.some((g) => g.t === 'train' && g.class), 'the Mathrengyl step trains the class');
	assert.ok(step.only && step.only.classes && step.only.classes.join() === 'DRUID', 'a Druid step');
});


// Alliance 20-30 audit (0.4.0, #2025): Escape Through Force (994) is finished at the end of 03-darkshore-return and
// was handed in only on 06-wetlands' Auberdine stop, six levels on; 06-ashenvale lands at Auberdine's flight master,
// beside Terenthis, on its way to the Menethil boat.
test(`${ASHENVALE}: Escape Through Force goes to Terenthis on the Auberdine landing, before Menethil (Alliance 20-30 audit)`, { skip }, () => {
	const list = goals(ASHENVALE);
	const fly = at(list, 'the flight to Auberdine', (g) => g.t === 'fly' && g.location === 'Auberdine');
	const terenthis = at(list, 'Escape Through Force (994)', is('turnin', 994));
	const menethil = at(list, "Karl Boran's Claws from the Deep (279)", is('accept', 279));
	assert.ok(fly < terenthis && terenthis < menethil, 'flight, Terenthis, then Menethil');
	assert.ok(goals(WETLANDS).some(({ goal }) => goal.t === 'turnin' && goal.quest === 994), "06-wetlands keeps a hand-in for carriers");
});


// Alliance 20-30 audit (0.4.0, #2025; first made for the 0.3.7 stranded-quests plan): four Darkshore and Stormwind
// quests that a character from an older route or a guide left early still carries are handed in on stops 06-wetlands
// already makes at their enders, each only while carried.
test(`${WETLANDS}: carried Darkshore quests are handed in on the stops at their enders (Alliance 20-30 audit)`, { skip }, () => {
	const steps = compiled(WETLANDS).steps;
	for (const q of [990, 945, 967, 97914]) {
		const st = steps.find((s) => s.goals.some((g) => g.t === 'turnin' && g.quest === q));
		assert.ok(st, `${q} is handed in`);
		assert.ok((st.when || []).some((p) => (p.k === 'onquest' || p.k === 'complete') && !p.neg), `${q}: only while carried (when onquest, or complete since #3529's sweep)`);
	}
});


// Alliance 20-30 audit (0.4.0, #2025): with both half pendants of Trial of the Sea Lion in the bags, Night Elf and
// Skyborne Druids join them and take Aquatic Form on 03-darkshore-return's Cat Form trip to Moonglade and Darnassus,
// at about 22, instead of on 06-wetlands' own trip at about 28 (which stays for a Druid still on 272).
test(`${DARKSHORE_RETURN}: Trial of the Sea Lion and Aquatic Form on the Cat Form trip (Alliance 20-30 audit)`, { skip }, () => {
	const list = goals(DARKSHORE_RETURN);
	const sea = at(list, 'Trial of the Sea Lion (272) to Dendrite', is('turnin', 272));
	const aquatic = at(list, 'Aquatic Form (5061) to Mathrengyl', is('turnin', 5061));
	const catForm = at(list, 'Cat Form (98397) to Mathrengyl', is('turnin', 98397));
	assert.ok(sea < aquatic && aquatic < catForm, '272 at Dendrite, then 5061 and Cat Form at Mathrengyl');
	// The halves are joined in a step of their own (the joining uses them up), and the hand-in waits for the pendant.
	const join = at(list, 'use 15883 (the halves joined)', (g) => g.t === 'use' && g.item === 15883);
	assert.ok(join < sea, 'the halves joined before the hand-in');
	const joinWhen = list[join].step.when || [];
	for (const item of [15882, 15883]) assert.ok(joinWhen.some((p) => p.k === 'has' && !p.neg && p.item === item), `only with half pendant ${item}`);
	assert.ok((list[sea].step.when || []).some((p) => p.k === 'has' && !p.neg && p.item === 15885), 'the hand-in only with the Pendant of the Sea Lion');
	assert.ok(goals(WETLANDS).some(({ goal }) => goal.t === 'turnin' && goal.quest === 272), "06-wetlands keeps its trip for a Druid still on 272");
});


// Alliance 20-30 audit (0.4.0, #2025): at Mystral Lake, Tideress (27) killed 4 people and the Befouled Water
// Elementals 5 at about 23 (players' recordings). Fix round 1 moved the quest to 06-wetlands' Krolg leg at about 29.7.
// Ashenvale fix round (2026-11-20): it is back on 06-ashenvale's first visit, but on the south-east loop after the
// Stonetalon Peak flight (about 24-25, elementals 23-25 at most one over), and the step still names Tideress as the
// one to leave alone; 06-wetlands keeps it only for a character who arrives without it.
test(`${ASHENVALE}: Elemental Bracers comes after Stonetalon Peak, and the step names Tideress`, { skip }, () => {
	const list = goals(ASHENVALE);
	assert.ok(at(list, 'turnin 1056 (Stonetalon Peak)', is('turnin', 1056)) < at(list, 'accept 1016', is('accept', 1016)), 'after the Stonetalon trip');
	const { step } = list[at(list, 'Elemental Bracers (1016)', is('accept', 1016))];
	assert.match([step.tip, step.note].flat().filter(Boolean).join(' '), /Tideress, a level 27 water elemental/);
	const wet = goals(WETLANDS);
	const catchUp = wet[at(wet, 'Elemental Bracers (1016)', is('accept', 1016))].step;
	assert.ok((catchUp.when || []).some((p) => p.k === 'turnedin' && p.neg && [].concat(p.q).includes(1016)), '06-wetlands: only for a character without it');
});


// Alliance 20-30 audit (0.4.0, #2025, with the Alliance 30-40 slice): Retrieval for Mauren (1078) was taken on
// 06-ashenvale's Stormwind stop at about 25 and carried thirteen levels to its scales in Thousand Needles; it is taken
// on 30-40/01-hillsbrad-foothills' Mage Quarter stop (Collin Mauren is in the Slaughtered Lamb there), right before.
test(`${ASHENVALE}: Retrieval for Mauren is no longer taken at 25 (Alliance 20-30 audit)`, { skip }, () => {
	assert.ok(!goals(ASHENVALE).some(({ goal }) => is('accept', 1078)(goal)), 'no accept 1078 in 06-ashenvale');
	assert.ok(goals(ASHENVALE).some(({ goal }) => is('turnin', 1075)(goal)), 'A Scroll from Mauren still goes to Collin Mauren');
});


// Alliance 20-30 audit (0.4.0, #2025; first made for the 0.3.7 fresh-start plan): a character starting 06-wetlands
// without 06-ashenvale's quests tops up to 28 by Menethil before the boat to Ashenvale's 28-32 quests; the route
// player, past 28 there, never stops.
test(`${WETLANDS}: a fresh starter tops up to 28 by Menethil before the boat to Auberdine (Alliance 20-30 audit)`, { skip }, () => {
	const list = goals(WETLANDS);
	const top = at(list, 'level 28', (g) => g.t === 'level' && g.level === 28);
	const step = list[top].step;
	assert.ok((step.when || []).some((p) => p.k === 'level'), 'only below 28 (when level<28)');
	assert.ok(at(list, 'Daily Delivery hand-in (469)', is('turnin', 469)) < top, 'after the last Menethil hand-in');
	// (A Night Elf Priest's Darnassus detour at the guide's start has its own "Boat to Auberdine" in Stormwind.)
	const boat = list.findIndex(({ goal }, i) => i > top && goal.t === 'goto' && /Boat to Auberdine/.test(goal.text || ''));
	assert.ok(boat > top && boat < at(list, 'Bloom of the Heavens to Thundris (98209)', is('turnin', 98209)), 'before the boat to Auberdine');
});


// Alliance 20-30 audit (0.4.0, #2025): 03-loch-modan's last Stormwind stop is skipped by a player who hearths to
// Auberdine, so Explosive Consultation (92748) goes to Sprite Jumpsprocket when 06-ashenvale's tram comes in at the
// Dwarven District, only while carried.
test(`${ASHENVALE}: Sprite Jumpsprocket takes Explosive Consultation when the tram comes in (Alliance 20-30 audit)`, { skip }, () => {
	const list = goals(ASHENVALE);
	const sprite = at(list, 'Explosive Consultation (92748)', is('turnin', 92748));
	assert.ok((list[sprite].step.when || []).some((p) => p.k === 'onquest' && !p.neg), 'only while carried');
	assert.ok(at(list, 'the tram to Stormwind', (g) => g.t === 'goto' && /Tram to Stormwind/.test(g.text || '')) < sprite, 'after the tram');
});


// Alliance 1-12 route feel (0.4.0, #2025): The Red Crystal (4811) waited for Night Elf Darkshore's first steps, a
// second walk to Sentinel Glynda in Auberdine's main street. It is taken on Teldrassil's first Auberdine stop, with
// the WANTED poster a few steps from her (level 12 needed; the route reaches that stop at 12.5 or more), not at the
// end of the second stop, which then walked back past the poster. Night Elf Darkshore keeps its accept for a player
// who loads it fresh.
test(`${TELDRASSIL}: The Red Crystal is taken on the first Auberdine stop, with the WANTED poster`, { skip }, () => {
	const list = goals(TELDRASSIL).filter(forClass('WARRIOR'));
	const take = list[at(list, 'accept 4811', is('accept', 4811))];
	assert.ok(take.step.goals.some(is('accept', 98025)) && take.step.goals.some(is('turnin', 6342)), 'the first stop: Laird and the WANTED poster');
	assert.ok(at(list, 'accept 4811', is('accept', 4811)) < at(list, 'accept 954', is('accept', 954)), 'before the second stop');
	const ne = goals(NE_DARKSHORE).filter(nightElf);
	// Since the 0.4.1 data the game lists one objective (the event at the crystal), led to by `complete 4811 @`.
	assert.ok(at(ne, 'accept 4811', is('accept', 4811)) < at(ne, 'crystal', (g) => g.quest === 4811 && g.t === 'complete'), 'Night Elf Darkshore keeps the accept before the crystal');
});


// Level tidy (0.4.0): For Love Eternal's (963) Anaya Dawnrunner is level 16, and Night Elf Darkshore reaches
// Ameth'Aran at about 13 (recorded 25th percentile 13.5): 3 levels above the player. The quest stays with
// 03-darkshore, which hands it in at about 17 (this replaced the #2025 case that took it on the pier).
// 0.4.3 route round: a Night Elf already at 15 takes it on Night Elf Darkshore's second Auberdine stop (Anaya +1) and
// does it on the second loop's Ameth'Aran pass. Fix pass (2026-11-20): the accept (a talk on the pier) is taken by
// everyone and carried; the pendant work, the part the level tidy is about, waits for 14.5 (Anaya +1.5, with a Careful
// line), so a carried quest still cannot send a level-13 or 14 player after her: the fix holds at the work step.
test(`${NE_DARKSHORE}: For Love Eternal's pendant only from level 14.5 in Night Elf Darkshore, else in 03-darkshore where Anaya Dawnrunner (16) is at the player's level`, { skip }, () => {
	const ne = goals(NE_DARKSHORE).filter(nightElf);
	assert.ok(ne.filter(({ goal }) => goal.quest === 963 && goal.t === 'accept').length === 1, 'one accept');
	const pendant = at(ne, 'collect 5382', (g) => g.t === 'collect' && g.item === 5382);
	const work = ne[pendant].step.when || [];
	assert.ok(levelFrom(ne[pendant].step) >= 14.5 && work.some((p) => p.k === 'onquest' && [p.q].flat().includes(963) && !p.neg), 'a carried quest cannot send a player under 14.5 after Anaya');
	assert.match(JSON.stringify(ne[pendant].step), /Careful/, 'the pendant step warns');
	const hand = ne[at(ne, 'turnin 963', is('turnin', 963))];
	assert.ok(at(ne, 'accept 963', is('accept', 963)) < pendant && pendant < at(ne, 'turnin 963', is('turnin', 963)), 'taken, done on the second loop and handed in on the pier');
	assert.ok((hand.step.when || []).some((p) => p.k === 'complete' && p.q === 963 && !p.neg), 'the hand-in only when the pendant is ready');
	const shared = goals(DARKSHORE);
	const stake = at(shared, 'accept 963', is('accept', 963));
	const spendant = at(shared, 'collect 5382', (g) => g.t === 'collect' && g.item === 5382);
	assert.ok(stake < spendant && spendant < at(shared, 'turnin 963', is('turnin', 963)), '03-darkshore takes, does and hands it in for everyone else');
});


// Route review 0.4.3 (Night Elves walked 03-darkshore's first loop again for two quests): Cleansing of the Infected
// (2138) is taken from Tharnariun on Night Elf Darkshore's second Auberdine stop, its bears hunted on the second loop and
// handed in on the last stop; Grove of the Ancients (952) goes to Onu on the southern beaches step instead of being
// carried about 8 hours to 03-darkshore-return (which keeps a step for a character still carrying it).
test(`${NE_DARKSHORE}: Cleansing of the Infected on the second loop, Grove of the Ancients to Onu on the southern beaches`, { skip }, () => {
	const ne = goals(NE_DARKSHORE).filter(nightElf);
	const idx = (t, q) => at(ne, `${t} ${q}`, is(t, q));
	assert.equal(ne[idx('accept', 2138)].s, ne[idx('turnin', 2118)].s, '2138 taken when Plagued Lands is handed in');
	const kills = ne.filter(({ goal }) => goal.t === 'kill' && goal.quest === 2138).map(({ s }) => s);
	assert.ok(kills.length && kills.every((s) => s > ne[idx('accept', 2138)].s && s < ne[idx('turnin', 2138)].s), 'bears between the accept and the hand-in');
	assert.equal(ne[idx('turnin', 2138)].s, ne[idx('turnin', 985)].s, 'handed in on the last Auberdine stop, with Terenthis');
	assert.equal(ne[idx('turnin', 952)].s, ne[idx('accept', 4728)].s + 1, 'Onu right after the southern beaches');
	const dret = goals(DARKSHORE_RETURN);
	assert.ok((dret[at(dret, 'turnin 952', is('turnin', 952))].step.when || []).some((p) => p.k === 'onquest' && !p.neg), '03-darkshore-return keeps it only while carried');
});


// Twerkjob (back and forth in Darkshore) and the 2026-11-20 fix round: Night Elf Darkshore walked past Buzzbox 411 and
// 323, Thundris Windweaver and The Cliffspring River and a Beached Sea Turtle (1001, 1002, 4761, 4762, 4725: 3,575 XP at
// mobs 12-15, on the shore and hills its two loops walk), and 03-darkshore handed the same NPCs' quests out after the
// Westfall trip. Now they are worked on Night Elf Darkshore, and every quest its Auberdine stops walk past that goes on
// to 03-darkshore is taken there: Deep Ocean, Vast Sea (982) on the second stop, The Tower of Althalaxx, Tharnariun's
// Hope and Cave Mushrooms (965, 2139, 947) on the last; Expanding Horizons (97914) goes to Baros on the Stormwind walk.
// Turtle 4727 (mobs 18-20) and Buzzbox 525 (1003) stay on 03-darkshore, which keeps every line for a player who skipped them.
test(`${NE_DARKSHORE}: Buzzbox, Thundris and the Cliffspring River are done on the loops that walk them; the Tower, Deep Ocean and Tharnariun's Hope are taken for 03-darkshore`, { skip }, () => {
	const ne = goals(NE_DARKSHORE).filter(nightElf);
	const idx = (t, q) => at(ne, `${t} ${q}`, is(t, q));
	assert.ok(idx('accept', 1001) < idx('turnin', 1001) && idx('turnin', 1001) < idx('turnin', 984), 'Buzzbox 411 handed in at the end of the first loop');
	assert.ok(idx('accept', 1002) < idx('turnin', 1002) && idx('turnin', 1002) < idx('turnin', 985), 'Buzzbox 323 handed in at the end of the second loop');
	assert.equal(ne[idx('accept', 4761)].s, ne[idx('turnin', 984)].s, 'Thundris Windweaver taken with Terenthis\'s hand-in');
	assert.ok(idx('accept', 4762) < at(ne, 'Cliffspring sample', (g) => g.t === 'collect' && g.item === 12349) && idx('turnin', 4762) > idx('turnin', 1002), 'the Cliffspring sample on the second loop');
	assert.ok(idx('accept', 4725) < idx('turnin', 4725), 'turtle 4725 taken and handed in');
	assert.ok(!ne.some(({ goal }) => goal.quest === 4727 || goal.quest === 1003), 'turtle 4727 and Buzzbox 525 stay on 03-darkshore');
	for (const q of [965, 2139, 947, 982]) {
		const stop = q === 982 ? idx('turnin', 984) : idx('turnin', 985);
		assert.equal(ne[idx('accept', q)].s, ne[stop].s, `${q} taken on the Auberdine stop that walks past its giver`);
		assert.ok(!ne.some(({ goal }) => goal.quest === q && goal.t !== 'accept'), `${q} worked on 03-darkshore`);
	}
	assert.ok(idx('accept', 97914) < idx('turnin', 97914), 'Expanding Horizons handed to Baros on the Stormwind walk');
	const shared = goals(DARKSHORE);
	for (const q of [1001, 1002, 4761, 4762, 4725, 965, 982, 2139]) assert.ok(shared.some(({ goal }) => goal.quest === q && goal.t === 'turnin'), `03-darkshore keeps ${q} for a player without it`);
});


// Level tidy (0.4.0), Dun Morogh: the Snow Leopard Prowler (6) came at a recorded 4.8, the Grizzled Den's Elder
// Wendigos and Shamans (8) at 6.3, the Leper Gnomes (8-10) and Frostmane Hold's Hideskinners (9-10) at 8.3, and
// Call of Fire's Stonesplinter Seers (13-14) right after the tunnel at 12. Grund comes after Grik'nir, the den once
// after Brewnall with Frosthowl's fish, the gnomes and the Hold after Brewnall's second visit, and the Shamans' Fire
// Tar and Reagent Pouch after the Silver Stream Mine.
for (const guide of DUN_MOROGHS) {
	test(`${guide}: level tidy: Gozwin, the Grizzled Den, the Leper Gnomes, Frostmane Hold and Call of Fire at the player's level`, { skip }, () => {
		const list = goals(guide);
		const idx = (t, q) => at(list, `${t} ${q}`, is(t, q));
		assert.ok(idx('turnin', 218) < idx('accept', 97277), 'Grund and Gozwin after The Stolen Journal');
		const manes = at(list, 'the Wendigo Manes', (g) => g.t === 'collect' && g.item === 2671);
		assert.ok(idx('turnin', 319) < manes, 'the den after Brewnall\'s first visit');
		assert.equal(list[manes].s, list[at(list, 'Sack of Fish', (g) => g.t === 'collect' && g.item === 280426)].s, 'one den visit, with Frosthowl');
		assert.ok(list.filter(({ goal }) => goal.t === 'collect' && goal.item === 2671).length === 1, 'the den is entered once');
		for (const [what, pred] of [['the cogs', (g) => g.t === 'collect' && g.item === 3083], ['the Headhunters', (g) => g.t === 'kill' && g.quest === 287]]) {
			assert.ok(idx('turnin', 315) < at(list, what, pred), `${what} after Brewnall's second visit`);
		}
		const mine = idx('collect', 307);
		const shaman = list.filter(({ goal }) => goal.quest === 94466 && goal.t === 'collect');
		assert.equal(shaman.length, 2, 'the Fire Tar and the Reagent Pouch');
		for (const e of shaman) assert.ok(list.indexOf(e) > mine, `Call of Fire's ${e.goal.item} after the Silver Stream Mine's crates`);
	});
}


// Level tidy (0.4.0), Elwynn Forest: the grind top-ups named Kobold Miners (6-7) at 5.77 and Prowlers (9-10) at
// 8.85, and the river step sent players at the Prowlers at a recorded 8.5. The grinds are on Stonetusk Boars (5-6)
// and Gray Forest Wolves (7-8), and the Prowlers wait for the walk back to Guard Thomas.
test(`${ELWYNN}: level tidy: grinds at the player's level, the Prowlers on the walk back to Guard Thomas`, { skip }, () => {
	const list = goals(ELWYNN);
	const grind = (title) => list.find(({ step, goal }) => step.title === title && goal.t === 'level');
	// Alliance starts fix round (2026-11-20): The Big Picture (91752, Shinyfinder Narf: a level 3 elite, two under the player
	// at about 5.3) is solo content now, so the 5.48 and 5.77 top-ups that replaced it for solo players are gone.
	assert.ok(!grind('Level 5.48') && !grind('Level 5.77'), 'no top-up in place of The Big Picture');
	const narf = list[at(list, 'Shinyfinder Narf', (g) => g.t === 'collect' && g.quest === 91752)];
	assert.ok(!(narf.step.when || []).some((p) => p.k === 'group'), 'The Big Picture is on the solo route');
	assert.ok((narf.step.when || []).some((p) => p.k === 'level' && p.op === '>=' && !p.neg && p.n >= 5), 'from level 5, two over Narf');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.id === 'a-fix-elwynn-narf-from-5' && /two levels under you/.test([f.tip].flat().join(' '))), 'and the step says how to take Narf');
	assert.equal(grind('Level 8.85').goal.note, 'grind on Gray Forest Wolf');
	const prowlers = list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 52 && goal.npc === 118);
	assert.equal(prowlers.length, 1, 'the Prowlers in one step');
	assert.ok(list.indexOf(prowlers[0]) > at(list, 'turnin 91723', is('turnin', 91723)), 'after the Jasperlode Mine, with Guard Thomas');
	assert.match(JSON.stringify(list[at(list, 'accept 5545', is('accept', 5545))].step), /Elmpaw/, 'the logging camp warns about Elmpaw, a level 12 elite');
});


// Level tidy (0.4.0), Teldrassil: the Grells (2-3) came in one field step with the level 1 beasts, Ursal (12)
// at a recorded 10.8 and Witchmother Arysa (12) at 10.5. The Grells come after The Balance of Nature's kills,
// Ursal after Lake Al'Ameth, and Arysa after Lady Sathrah.
test(`${TELDRASSIL}: level tidy: the Grells, Ursal and Witchmother Arysa at the player's level`, { skip }, () => {
	const list = goals(TELDRASSIL);
	const moss = at(list, 'Fel Moss', (g) => g.t === 'collect' && g.item === 3297);
	assert.ok(list.filter(({ goal }) => goal.t === 'kill' && goal.quest === 456).every((e) => list.indexOf(e) < moss && e.s < list[moss].s), 'the beasts first, in their own step');
	assert.ok(at(list, 'turnin 930', is('turnin', 930)) < at(list, 'kill Ursal', (g) => g.t === 'kill' && g.quest === 486), 'Ursal after Lake Al\'Ameth');
	assert.ok(at(list, 'Silvery Spinnerets', (g) => g.t === 'collect' && g.item === 8344) < at(list, "Arysa's Amulet", (g) => g.t === 'collect' && g.item === 280834), 'Arysa after Lady Sathrah');
	const rage = at(list, 'kill Rageclaw', (g) => g.t === 'kill' && g.quest === 2561);
	assert.ok(list[rage].s > list[at(list, 'relic 3408', (g) => g.t === 'collect' && g.item === 3408)].s, 'Rageclaw in a step of his own, after the relics');
});


// #2268 (thmastin, Dwarf Shaman 11): the Empty Powder Keg's quest, Stolen Blasting Powder (95213), was handed in on the
// quarry stop as an optional line beside Those Blasted Troggs! and The Public Servant; with those two in, nothing held
// the step, and the window moved on to Helm's Bed Lake while 95213 sat complete in the log, Thesten's follow-up (95214)
// never taken. The hand-in and the follow-up's accept now have a step of their own, shown while 95213 is carried.
test('#2268: Dun Morogh holds Quarrymaster Thesten for the powder keg\'s quest before Helm\'s Bed Lake', { skip }, () => {
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.at && f.at.quest === 95213 && f.at.goal === 'turnin' && f.split), 'a split record the build keeps');
	assert.ok(fixes.some((f) => f.at && f.at.quest === 95213 && f.at.goal === 'turnin' && f.when === 'onquest 95213'), 'a when record the build keeps');
	for (const guide of DUN_MOROGHS) {
		const list = goals(guide);
		const give = at(list, 'turnin 95213', is('turnin', 95213));
		const take = at(list, 'accept 95214', is('accept', 95214));
		const { step } = list[give];
		assert.ok(step.when.some((p) => p.k === 'onquest' && !p.neg && [].concat(p.q).includes(95213)), `${guide}: shown while 95213 is carried`);
		assert.ok(!list[give].goal.optional && !list[take].goal.optional, `${guide}: the hand-in and the follow-up hold the step`);
		assert.equal(list[take].step, step, `${guide}: 95214 taken on the same step`);
		assert.ok(take < at(list, 'powder at the lake', (g) => g.t === 'collect' && g.item === 267415), `${guide}: before Helm's Bed Lake`);
	}
});


// Acrylic (#2243, Gnome Warlock 26) and one more player: 04-redridge-mountains' first Darkshire stop held them on Look
// to the Stars' hand-in (174, a Bronze Tube) and told them to skip it by hand; Herble had no tube in 44 merchant windows
// of 28 people (#1792) and the Auction House buy before Darkshire is optional. Viktori's goals are a step of their own,
// shown only with a tube (174) or once 174 is handed in (175); without it the chain's later goals in 05-duskwood and
// 07-thousand-needles don't hold either.
test(`${REDRIDGE}: Acrylic's report (#2243): Look to the Stars is a step of its own, only with a Bronze Tube; the chain drops out without one`, { skip }, () => {
	const red = goals(REDRIDGE);
	const take = at(red, 'accept 174', is('accept', 174));
	const part2 = at(red, 'accept 175', is('accept', 175));
	assert.notEqual(red[take].s, red[at(red, 'accept 163', is('accept', 163))].s, "not on the main Darkshire step");
	assert.ok((red[take].step.when || []).some((p) => p.k === 'has' && !p.neg && p.item === 4371), 'only with a Bronze Tube');
	assert.equal(red[at(red, 'turnin 174', is('turnin', 174))].s, red[take].s, 'handed in on the same step');
	assert.ok((red[part2].step.when || []).some((p) => p.k === 'turnedin' && !p.neg), '175 only once 174 is handed in');
	const warlock = { race: 'Gnome', raceName: 'Gnome', faction: 'Alliance', cls: 'WARLOCK', className: 'Warlock', level: 26 };
	const without = questGoalStatus(REDRIDGE, 174, warlock);
	assert.ok(without.length >= 2 && without.every((s) => / (skipped|na)$/.test(s)), `without a tube 174 is passed: ${without.join(', ')}`);
	const withTube = questGoalStatus(REDRIDGE, 174, warlock, { skills: 'w.addItem(4371, 1)' });
	assert.ok(withTube.every((s) => !/ (skipped|na)$/.test(s)), `with a tube 174 is open: ${withTube.join(', ')}`);
	for (const [guide, q] of [['forever/alliance/05-duskwood.guide', 175], ['forever/alliance/05-duskwood.guide', 177], [THOUSAND_NEEDLES, 177], [THOUSAND_NEEDLES, 181]]) {
		const st = questGoalStatus(guide, q, { ...warlock, level: q === 181 ? 30 : 27 });
		assert.ok(st.length >= 1 && st.every((s) => / (skipped|na)$/.test(s)), `${guide}: ${q} drops out without the chain: ${st.join(', ')}`);
	}
});


// Erik (#1483): the Human Warlock's trip to Stormwind read only "Go to Stormwind"; it names where it leads.
test('#1483: Elwynn Forest: the Warlock\'s Stormwind walk names Gakin the Darkbinder', { skip }, () => {
	const list = goals(ELWYNN);
	const walk = list.find(({ goal }) => goal.t === 'goto' && goal.map === 1453 && /Gakin/.test(goal.text || ''));
	assert.ok(walk, 'a goto named for Gakin');
	assert.ok(at(list, 'turnin 1685', is('turnin', 1685)) > list.indexOf(walk), 'then the hand-in to him');
});


// #3597 (Tilman, 0.4.2.1): Harlo Barnaby doesn't offer Fall of Dun Modr while A Grim Task (304) is in the log either
// (abandoning A Grim Task brings the offer back), so the step waited on an accept nobody could take for a player who
// had picked A Grim Task up at Dun Modr first. Harlo's step is shown only while 304 is neither in the log nor handed in.
test('#3597: Wetlands (Alliance): Fall of Dun Modr is not asked for while A Grim Task is in the log', { skip }, () => {
	const wet = goals('forever/alliance/06-wetlands.guide');
	const harlo = wet[at(wet, 'accept 472', is('accept', 472))];
	const when = harlo.step.when || [];
	assert.ok(when.some((p) => p.k === 'onquest' && p.neg && [p.q].flat().includes(304)), 'not while A Grim Task is in the log');
	assert.ok(when.some((p) => p.k === 'turnedin' && p.neg && [p.q].flat().includes(304)), 'nor once it is handed in (#2563)');
});


// A character opening Wetlands can start with none, some, or all of Raene's earlier work.
// Exercise the engine's catch-up plan with the actual guides leading to Wetlands.
test('Alliance Wetlands: Raene’s delivery continues after the Glowing Gem, including for carried and rewarded quests', { skip }, () => {
	const pack = buildSimPack([ASHENVALE, REDRIDGE, 'forever/alliance/05-duskwood.guide', WETLANDS], refData());
	try {
		const wet = pack.guides.find(g => g.id === 'forever/alliance/06-wetlands');
		const seq = ['accept:991', 'turnin:991', 'accept:1023', 'collect:1023', 'turnin:1023', 'accept:1024', 'turnin:1024', 'accept:1026', 'turnin:1046'];
		const stop = (q,t) => wet.steps.findIndex(s => s.goals.some(g => g.quest === q && g.t === t));
		assert.ok(stop(990,'turnin') < stop(991,'accept') && stop(991,'turnin') < stop(1022,'accept') && stop(1022,'accept') < stop(1023,'turnin'), 'pay the carried delivery on arrival; visit the western posts before bringing the gem back east');
		for (const [state, seed, start] of [
			['fresh', '', 0],
			['at Teronis', 'w.onQuest(991,{})', 1],
			['Teronis already found', 'w.complete({991})', 2],
			['gem already held', 'w.complete({991});w.onQuest(1023,{{type="item",required=1,fulfilled=1}});w.addItem(5463,1)', 4],
			['gem delivered', 'w.complete({991,1023})', 5],
			['delivery held', 'w.complete({991,1023});w.onQuest(1024,{})', 6],
			['delivery rewarded', 'w.complete({991,1023,1024})', 7],
			['chain finished', 'w.complete({991,1023,1024,1026,1027,1028,1055,1029,1030,1045,1046})', 9],
		]) {
			const observed = `local events={}
				for i,s in ipairs(G.steps) do for _,h in ipairs(s.goals) do
					if h.t=="accept" and h.quest==95737 then E.SkipUpTo(i) end
				end end
				local function act(i, g, r)
					if r.quest==991 or r.quest==1023 or r.quest==1024 or (r.quest==1026 and r.t=="accept") or (r.quest==1046 and r.t=="turnin") then
						if r.t=="turnin" then assert(w.log[r.quest], "hand-in not held") end
						if r.t=="accept" and r.quest==1024 then assert(w.completed[1023], "gem not delivered") end
						if r.t=="accept" and r.quest==1026 then assert(w.completed[1024], "message not delivered") end
						events[#events+1]=r.t..":"..r.quest
					end`;
			const script = SIMULATE.replace('local function act(i, g, r)', observed)
				.replace('visited = count, steps = #G.steps', 'events=table.concat(events,","), finished=w.completed[1046], visited = count, steps = #G.steps');
			const [result] = playGuide(pack, wet, { race: 'Dwarf', faction: 'Alliance', cls: 'PALADIN', before: `w.level=28;${seed}`, script });
			assert.equal(result.events, seq.slice(start).join(','), state);
			assert.equal(result.finished, true, state);
		}
	} finally { pack.dispose(); }
});


// Twerkjob ("running back and forth in ashenvale"): 06-ashenvale's first visit went Astranaar -> Lake Falathim (west) ->
// Elune's Tear (east) -> Astranaar -> Stonetalon -> Stardust -> Shael'dryn (far east, one talk hand-in) -> Astranaar ->
// Ilkrud and the Zoram Strand (west), with Raene's two hunts offered on every Astranaar stop and left. Ashenvale fix round
// (2026-11-20): Elune's Tear, then one sweep up the west and the hearth to Astranaar, then Stonetalon north to the Peak
// and its flight back, then the south-east and Dal Bloodclaw. Raene's Cleansing 1024 (the walk to Shael'dryn) is taken
// on 06-wetlands' walk east through Astranaar after the western posts and handed in where Shael'dryn gives 1026. #2837: Ilkrud is at the Fire Scar Shrine.
test('Ashenvale: one sweep up the west on the first visit, Shael\'dryn on the second, Ilkrud at the Fire Scar Shrine (Twerkjob, #2837)', { skip }, () => {
	const list = goals(ASHENVALE);
	assert.ok(!list.some(({ goal }) => goal.quest === 1024), 'no Shael\'dryn trip on the first visit');
	const step = (t, q) => list[at(list, `${t} ${q}`, is(t, q))].s;
	const tear = list[at(list, 'Elune\'s Tear', (g) => g.t === 'collect' && g.item === 5493)].s;
	const stardust = list[at(list, 'stardust', (g) => g.t === 'collect' && g.item === 5494)].s;
	const tome = at(list, 'collect the tome', (g) => g.t === 'collect' && g.item === 5533);
	const heads = list[at(list, 'Wrathtail Heads', (g) => g.t === 'collect' && g.item === 5490)].s;
	assert.ok(tear < stardust && stardust < list[tome].s && list[tome].s < step('turnin', 945) && step('turnin', 945) < step('turnin', 991)
		&& step('turnin', 991) < step('turnin', 973) && step('turnin', 973) < heads, 'Elune\'s Tear, then Stardust, Ilkrud, Therysil, Teronis, Delgren and the Zoram Strand');
	assert.ok(heads < step('turnin', 1070), 'the west before Stonetalon');
	assert.ok(step('turnin', 1070) < step('turnin', 1056) && step('turnin', 1056) < list[at(list, 'Foulweald kills', (g) => g.t === 'kill' && g.quest === 1025)].s, 'Stonetalon Peak, then the south-east');
	assert.equal(list[at(list, 'turnin 1023', is('turnin', 1023))].goal.npc, 3691);
	const wet = goals(WETLANDS);
	const take = wet[at(wet, 'take the delivery', is('accept', 1024))];
	const hand = at(wet, 'deliver to Shael’dryn', is('turnin', 1024));
	assert.ok(take.s < wet[hand].s && wet[hand].goal.npc === 3916, '06-wetlands takes Raene\'s message and hands it to Shael\'dryn');
	assert.ok(wet[hand].s < wet[at(wet, 'accept 1026', is('accept', 1026))].s, 'before her next part');
	const tip = [list[tome].step.note, list[tome].step.tip].flat().filter(Boolean).join(' ');
	assert.match(tip, /Fire Scar Shrine/);
	assert.doesNotMatch(tip, /Ordil'Aran/);
});


for (const guide of DUN_MOROGHS) test(`${guide}: the Trogg Threat only marks the north valley camps`, { skip }, () => {
	const list = goals(guide);
	const { goal } = list[at(list, 'the Trogg Stone Tooth', (g) => g.t === 'collect' && g.item === 2536)];
	assert.ok(goal.spots?.length >= 2, 'more than one camp to search');
	assert.ok(goal.spots.every(({ x, y }) => x >= 29 && x <= 34 && y >= 70 && y <= 75), 'no high-level camps among the alternatives');
});


// #3002 (Wetlands, 0.4.1): Raene's Cleansing's Iron Pommel comes from the Rusty Chests the Rotting Slimes leave when
// they die, in and around the Dor'Danil Barrow Den; the tip sent players to the furbolg camps for chests.
test('forever/alliance/06-wetlands.guide: the Iron Pommel step names the Rotting Slimes (#3002)', { skip }, () => {
	const list = goals('forever/alliance/06-wetlands.guide');
	const { step } = list[at(list, 'the Iron Pommel', (g) => g.t === 'collect' && g.item === 5519)];
	const tips = step.note || '';
	assert.match(tips, /Rotting Slime/);
	assert.doesNotMatch(tips, /Shadethicket furbolg camps/);
});


// #3070 (Nesarg, 0.4.0.1): the walk-in point at Three Corners before Guard Howe is for players coming up the road from
// Darkshire; a player who flew in to Lakeshire was sent back west to the zone's entrance. It holds only outside Redridge.
test('Redridge\'s walk-in goto is only for players not yet in Redridge (#3070)', { skip }, () => {
	const list = goals('forever/alliance/04-redridge-mountains.guide');
	const howe = list[at(list, 'accept 128', is('accept', 128))];
	const walk = list.filter(({ goal, s }) => goal.t === 'goto' && s === howe.s - 1);
	assert.equal(walk.length, 1, 'the walk-in step before Guard Howe');
	assert.ok((walk[0].step.when || []).some((p) => p.k === 'zone' && p.neg && p.name === 'Redridge Mountains'), '`when !zone "Redridge Mountains"`');
});


// #3044 (shatteredeagle, 0.4.1.1): Fully explore Frostmane Hold ticks only at the troll cave's far end (players'
// recordings: 68 people, all at the step's point inside); a player on the hill above stood at the arrow with nothing
// ticking. The tip says the spot is inside, at the far end.
for (const guide of ['forever/alliance/dwarf/01-dun-morogh.guide', 'forever/alliance/gnome/01-dun-morogh.guide']) {
	test(`${guide}: Frostmane Hold's tip says the exploration ticks at the cave's far end (#3044)`, { skip }, () => {
		const list = goals(guide);
		const { step } = list[at(list, 'complete 287', is('complete', 287))];
		assert.match(step.note || '', /ticks only in there, not on the hill above it/);
	});
}


// #3220 (Collin M., 0.4.1.1): General Marcus Jonathan rides along Stormwind's Valley of Heroes, so a player at the
// arrow often found him gone. Both steps that hand him Messenger to Stormwind say so.
test('forever/alliance/03-loch-modan.guide: both Marcus Jonathan steps say he rides along the Valley of Heroes (#3220)', { skip }, () => {
	const steps = compiled('forever/alliance/03-loch-modan.guide').steps.filter((s) => s.goals.some((g) => g.t === 'turnin' && g.quest === 120));
	assert.equal(steps.length, 2, 'two Stormwind steps hand in 120');
	for (const s of steps) assert.match(s.note || '', /Valley of Heroes/, s.title);
});


// #3012 (Metalcalfe, 0.4.1): the Nibbled-On Book drops from Northshire's Kobold Workers and Laborers too, but the guide took
// and handed it in only on the Vermin stop. Each Echo Ridge Mine step takes it (optional) and an Abbey stop after it hands
// it in to Brother Paxton (optional).
test('forever/alliance/human/01-elwynn-forest.guide: a Nibbled-On Book from the Echo Ridge kobolds is taken and handed in (#3012)', { skip }, () => {
	const list = goals('forever/alliance/human/01-elwynn-forest.guide');
	for (const mob of [257, 80]) {
		const kill = list.find(({ goal }) => goal.t === 'kill' && goal.npc === mob);
		assert.ok(kill, `the kill of ${mob}`);
		assert.ok(list.some(({ goal, s }) => s === kill.s && goal.t === 'accept' && goal.quest === 91741 && goal.optional), `the book is taken on ${kill.step.title}`);
		assert.ok(list.some(({ goal, s }) => s > kill.s && goal.t === 'turnin' && goal.quest === 91741 && goal.optional), `and handed in after ${kill.step.title}`);
	}
});


// #3024 (TAKODACHI, 0.4.1): Banner of the Fallen calls Headsplitter out only once the Banner of Ironforge is raised beside
// Ylva (players' recordings: the banner's cast by 36 of 48 people between the accept and the kill), but the step went
// from the accept straight to the kill. The banner's use, on the objective, comes before the kill in the same step.
test('forever/alliance/03-loch-modan.guide: the Banner of Ironforge is raised before Headsplitter (#3024)', { skip }, () => {
	const list = goals('forever/alliance/03-loch-modan.guide');
	const banner = at(list, 'use 253247', (g) => g.t === 'use' && g.item === 253247);
	const kill = at(list, 'kill 269185', (g) => g.t === 'kill' && g.npc === 269185);
	assert.ok(banner < kill && list[banner].s === list[kill].s, 'the banner before the kill, same step');
	assert.equal(list[banner].goal.quest, 86585, 'bound to the quest, so it ticks with the kill');
});


// #3587 (Muvias, Discord, Night Elf start): Shanda's The Goddess Provides (97979) counts one cast each of Elune's
// Light and Shadowmeld, the night elf racial spells (players' recordings: 51 people), and the step only listed the
// cast lines and a short note in a step of about fifteen lines. The step's tip says they are racial spells in the
// spellbook.
test('forever/alliance/nightelf/01-teldrassil.guide: The Goddess Provides\' step says to cast the two racial spells (#3587)', { skip }, () => {
	const list = goals('forever/alliance/nightelf/01-teldrassil.guide');
	const { step } = list[at(list, 'accept 97979', is('accept', 97979))];
	const text = [step.note, step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /racial/, 'the tip says they are racial spells');
	assert.match(text, /spellbook/, 'and where to find them');
	assert.match(text, /\{spell:1259799\}|Elune's Light/, 'it names Elune\'s Light');
	assert.match(text, /Shadowmeld/, 'it names Shadowmeld');
});


// #3588 (Muvias, Discord, Alliance Westfall): only Harvest Watchers (114) count for The Killing Fields (9), and they
// drop every item of the step (players' recordings: kill ticks for 111 people, all at a Watcher; isosprings,
// gyrostabilizers and Okra from lone Watcher kills for 96, 100 and 66 people). The Watchers' step works the three
// quests together, and its tip says to stay on the Watchers rather than the Golems, which don't count.
test('forever/alliance/02-westfall.guide: one step at the Harvest Watchers for all three quests, its tip says only they count (#3588)', { skip }, () => {
	const list = goals('forever/alliance/02-westfall.guide');
	const kill = list[at(list, 'kill 114 for 9', (g) => g.t === 'kill' && g.quest === 9)];
	assert.equal(kill.goal.npc, 114, 'the kills are Harvest Watchers');
	for (const [what, pred] of [
		['Golem Isosprings', (g) => g.t === 'collect' && g.quest === 92909 && g.oi === 1],
		['Harvester Gyrostabilizers', (g) => g.t === 'collect' && g.quest === 92909 && g.oi === 2],
		['Okra', (g) => g.t === 'collect' && g.quest === 38 && g.item === 732],
	]) assert.equal(list[at(list, what, pred)].s, kill.s, `${what} are in the Watchers' step`);
	const text = [kill.step.note, kill.step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /only[^.]*count for The Killing Fields|only[^.]*count for \{quest:9\}/, 'the tip says only Watchers count');
	assert.match(text, /Golems[^.]*don't count/, 'and that the Golems don\'t');
});


// #3846 (TheMoon, 0.4.2.2): the Dun Morogh starts handed in Shimmer Stout at the South Gate, went up to Pilot
// Hammerfoot at the North Gate and came back down to the South Gate's tunnel. The North Gate comes first now, on the
// road east, and the South Gate and the tunnel after it.
for (const guide of ['forever/alliance/gnome/01-dun-morogh.guide', 'forever/alliance/dwarf/01-dun-morogh.guide']) {
	test(`#3846: ${guide}: the North Gate Outpost comes before the South Gate and its tunnel`, { skip }, () => {
		const list = goals(guide);
		const pilot = at(list, 'turnin 417', is('turnin', 417));
		assert.ok(pilot < at(list, 'turnin 413', is('turnin', 413)), 'Pilot Hammerfoot before Mountaineer Barleybrew');
		assert.ok(pilot < at(list, 'accept 224', is('accept', 224)), 'and before the tunnel post in Loch Modan');
	});
}


// #4935 (Mev, Discord): a level 24 Priest died to Ilkrud Magthrull (The Tower of Althalaxx, 973) more than once and
// finished him only with a second player, while every other part of 06-ashenvale was easy, and the step gave no
// warning. He is level 24 and not elite; two Felslayers (22-23) stand about ten yards from him and he summons
// voidwalkers below half health. The step's tip now warns, names the guards and says a friend helps.
test('Ashenvale (#4935): the Ilkrud Magthrull step warns of his guards and his summons', { skip }, () => {
	const list = goals(ASHENVALE);
	const tome = list[at(list, "collect 5533 (Ilkrud Magthrull's Tome)", (g) => g.t === 'collect' && g.item === 5533)];
	const text = [tome.step.note, tome.step.tip].flat().filter(Boolean).join(' ');
	assert.match(text, /Careful:[^"]*Felslayers[^"]*Ilkrud \(24\)/, 'the Careful tip names the guards and his level');
	assert.match(text, /bring a friend/, 'it says a friend helps');
	const fixes = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'guide-fixes.json'), 'utf8')).fixes;
	assert.ok(fixes.some((f) => f.issue === 4935 && f.at?.quest === 973 && /Careful:/.test(f.tip || '')), 'and its record');
});


// #4712 (rhldr): Sylessa Duskwhisper, who gives and takes Bloom of the Heavens (98208), is upstairs in the building
// beside James Halloran by Menethil's docks; the notes put her outside beside him.
test('#4712: forever/alliance/06-wetlands.guide: Sylessa Duskwhisper is upstairs in the building beside James Halloran', { skip }, () => {
	const g = compiled('forever/alliance/06-wetlands.guide');
	const notes = g.steps.flatMap((s) => s.goals.filter((x) => x.quest === 98208 && (x.t === 'accept' || x.t === 'turnin')).map((x) => x.note || ''));
	assert.equal(notes.length, 2, 'her accept and hand-in');
	for (const n of notes) assert.match(n, /upstairs in the building beside/, n);
});


// Northshire Abbey (Human): Brother Paxton's optional hand-in of the Nibbled-On Book (91741, #3012) stands 37 yd from
// Marshal McBride, and sat between McBride's hand-in of Skirmish at Echo Ridge (21) and the two quests it leads to
// (Report to Goldshire, The Adventurer): a walk to Paxton and back before the follow-ups. The seed (what the route
// writer starts from) takes them first and hands the book in after; no data needed.
test('forever/alliance/human/01-elwynn-forest.guide: the Abbey seed takes McBride\'s follow-ups before the walk to Brother Paxton (#3012)', () => {
	const seed = fs.readFileSync(path.join(__dirname, '..', 'forge', 'seed', 'guides', 'forever', 'alliance', 'human', '01-elwynn-forest.guide'), 'utf8');
	const lines = seed.split('\n').map((l) => l.trim().replace(/\s+--.*$/, ''));
	const abbey = lines.findIndex((l, i) => l === 'turnin 21' && lines[i - 1] === 'turnin 6');
	assert.ok(abbey > 0, 'the Abbey step hands in 6 and 21');
	const step = [];
	for (let i = abbey; i < lines.length && lines[i] !== ''; i++) step.push(lines[i]);
	const at = (l) => step.indexOf(l);
	assert.ok(at('accept 54') > at('turnin 21') && at('accept 96627') > at('turnin 21'), 'both follow-ups are taken');
	assert.ok(at('turnin 91741 optional') > at('accept 54') && at('turnin 91741 optional') > at('accept 96627'), 'Paxton\'s hand-in comes after McBride\'s follow-ups');
});
