'use strict';
// Shared compilation, engine and route helpers for tests/guides-reported-*.test.js.

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { needs } = require('./data');
const { compileSources, OFFICIAL_DIR } = require('../../tools/lib/dsl/project');
const { loadData } = require('../../tools/lib/dsl/data');
const { ROOT, DATA } = require('../../tools/lib/paths');
const { runAddon } = require('./lua');
const { writeTestPack } = require('./dsl');
const { guideHeaders } = require('./guide-levels');

const skip = needs('quests.json', 'npcs.json', 'objects.json', 'map-frames.json');
// The starts two races share publish one guide per race (docs/forge/routes.md, "Publishing every
// start"): a report on the shared folder's guide holds on each race's copy.
const DUROTARS = ['forever/horde/orc/01-durotar.guide', 'forever/horde/troll/01-durotar.guide'];
const DUN_MOROGHS = ['forever/alliance/dwarf/01-dun-morogh.guide', 'forever/alliance/gnome/01-dun-morogh.guide'];
const [ORC_DUROTAR, TROLL_DUROTAR] = DUROTARS;
const [DWARF_DUN_MOROGH] = DUN_MOROGHS;
const TELDRASSIL = 'forever/alliance/nightelf/01-teldrassil.guide';
const ELWYNN = 'forever/alliance/human/01-elwynn-forest.guide';
const MULGORE = 'forever/horde/tauren/01-mulgore.guide';
const TIRISFAL = 'forever/horde/undead/01-tirisfal-glades.guide';
const STONETALON = 'forever/horde/05-stonetalon-mountains.guide';
const ASHENVALE = 'forever/alliance/06-ashenvale.guide';
const ASHENVALE_HORDE = 'forever/horde/07-ashenvale.guide';
let data;
const memo = new Map();
// The guide compiled with the reference data (its parse tree is `_ast`).
function compiled(guide) {
	if (!memo.has(guide)) {
		const d = refData();
		const file = path.join(OFFICIAL_DIR, guide);
		const { guides } = compileSources([{ file, text: fs.readFileSync(file, 'utf8') }], d);
		assert.equal(guides.length, 1, `${guide} compiles`);
		memo.set(guide, guides[0]);
	}
	return memo.get(guide);
}
// The guide's goals in order, as { step, goal, s } (`s`: the step's number, as the Engine counts them).
function goals(guide) {
	return compiled(guide).steps.flatMap((step, s) => step.goals.map((goal) => ({ step, goal, s: s + 1 })));
}
// Every guide of ours, as paths relative to guides/ with forward slashes.
function allGuides() {
	const walk = (dir) => fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => (e.isDirectory() ? walk(path.join(dir, e.name)) : e.name.endsWith('.guide') ? [path.join(dir, e.name)] : []));
	return walk(path.join(OFFICIAL_DIR, 'forever')).map((file) => path.relative(OFFICIAL_DIR, file).split(path.sep).join('/'));
}
// Index of the first goal matching, asserted present.
function at(list, what, pred) {
	const i = list.findIndex(({ goal }) => pred(goal));
	assert.ok(i >= 0, `${what} is in the guide`);
	return i;
}
const is = (t, quest) => (g) => g.t === t && g.quest === quest;
// The level a step's `when level>=N` shows it from (0 without one); a point inside a level is compiled as `frac`.
const levelFrom = (step) => Math.max(0, ...(step.when || []).filter((p) => p.k === 'level' && !p.neg && (p.op ?? '>=') === '>=').map((p) => p.n + (p.frac || 0)));
// Whether the step is only for a character who has the quest in the log (`when onquest` / `when complete`).
const holdsQuest = (step, q) => (step.when || []).some((p) => (p.k === 'onquest' || p.k === 'complete') && !p.neg && [].concat(p.q).includes(q));
// The list with the goals of `along` steps blanked, indices kept: such a step only lists what to pick
// up on the way until its label; the step that does the work is the labelled one.
const working = (list) => list.map((e) => (e.step.along ? { ...e, goal: {} } : e));
const located = ({ goal }) => goal.map != null && goal.x != null;
// Goals every character of the guide does (no `only` on the goal or its step).
const everyone = ({ step, goal }) => !step.only && !goal.only;
// A step only a character who runs a dungeon in the route has (`when dungeon "<Name>"`, not negated): no stop
// of the solo route, which a character on Skip, the default, plays.
const dungeonOnly = (step) => (step.when || []).some((p) => p.k === 'dungeon' && !p.neg);
// Goals a character of this class does (an `only` naming classes on the goal or its step must list it).
const forClass = (cls) => ({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.classes || o.classes.includes(cls));
// Yards between two compiled points on one map (Era frame).
function yards(a, b) {
	const f = refData().eraFrame(a.map);
	assert.ok(f && a.map === b.map, `points on one map with an Era frame (${a.map}, ${b.map})`);
	return Math.hypot(((f.right - f.left) * (a.x - b.x)) / 100, ((f.bottom - f.top) * (a.y - b.y)) / 100);
}
// --- Durotar (AndarKerran): A Pain in the Neck (96873) is for enchanters.

// A guide played by the Engine for one character (`who`: race, raceName,
// faction, cls, className, level), with `before` (Lua, `w` the stub world)
// run before login and `after` once the guide is open: what `script` (Lua,
// `E` the Engine) emits. `data`: the reference data to compile with (a copy
// with a correction applied, as `data build` applies it), else data/forever.
// `text` plays that text in the guide's place.
function engineRun(guide, who, { before = '', after = '', script, data: own, text }) {
	const ref = own || refData();
	const file = path.join(OFFICIAL_DIR, guide);
	const { guides } = compileSources([{ file, text: text ?? fs.readFileSync(file, 'utf8') }], ref);
	const { dir, scripts } = writeTestPack(guides, ref);
	try {
		const loads = scripts.map((f) => `assert(loadfile(${JSON.stringify(f)}))("Polestar_Guides", ns)`).join('\n');
		const { emitted } = runAddon({
			stubs: ['stub_world.lua'],
			before: `local w = stub.world
				w.race, w.raceName, w.faction, w.class, w.className = "${who.race}", "${who.raceName}", "${who.faction}", "${who.cls}", "${who.className}"
				w.level = ${who.level}
				${before}`,
			addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
			saved: { Polestar: 'PolestarDB = { schema = 1, settings = { behavior = { autoSelectGuide = false } } }' },
			script: `do local ns = {}
				${loads}
				end
				stub.login(); stub.advance(0.5)
				local E = Polestar.Engine
				E.SetGuide("${guide.replace(/\.guide$/, '')}")
				${after}
				stub.advance(0.5)
				${script}`,
		});
		return emitted[0];
	} finally {
		fs.rmSync(dir, { recursive: true, force: true });
	}
}
// The status of each goal of `quest` ("accept na", ...), with `skills` (Lua)
// set before login and `after` run once the guide is open.
function questGoalStatus(guide, quest, who, { skills = '', after = '' } = {}) {
	return Object.values(engineRun(guide, who, {
		before: skills,
		after,
		script: `local out = {}
			for i = 1, #E.GetGuide().steps do
				for _, g in ipairs(E.GetStepView(i).goals) do
					if g.quest == ${quest} then out[#out + 1] = g.t .. " " .. g.status end
				end
			end
			emit(out)`,
	})); // an empty Lua table comes back as {}
}
// What the guide window shows for step `s`: its goals ({ t, quest, status,
// text, optional }) and its groups (the goal numbers of each, in order), with
// `before` (Lua) setting up the world before login.
function stepView(guide, who, s, before = '') {
	const v = engineRun(guide, who, {
		before,
		script: `local v = E.GetStepView(${s})
			local out = { groups = {}, goals = {} }
			for k, grp in ipairs(v.groups) do out.groups[k] = grp.goals end
			for k, g in ipairs(v.goals) do
				out.goals[k] = { t = g.t, quest = g.quest or 0, oi = g.oi or 0, status = g.status, text = g.text or "", optional = g.optional }
			end
			emit(out)`,
	});
	return { goals: v.goals, groups: v.groups };
}
// --- The Barrens (Hotline, a Scourge Mage): Walton offered neither Unwelcome
// Guests nor Trouble in the Valley, and Vrang no Hermit Tanner. They are one
// chain: Vrang's Bruised Pride and Lion Hides and Vrang's Game, then The
// Hermit Tanner up to Walton, then Trouble in the Valley, then Unwelcome Guests.

// The Barrens' 15-21 stay (forever/horde/02-the-barrens since the Horde 12-30 re-chain, 2026-11-07: the
// former 12-16 guide and the first half of the former 19-23 guide in one); 04-the-barrens is its 24-26 return.
const BARRENS = 'forever/horde/02-the-barrens.guide';
// --- Forever chains the quest data has no prerequisite for, so the guide took
// a follow-up at the same visit as the quest before it and the giver did not
// offer it: Baine's chain in Mulgore (Kori, #112) and Mull's report (#51),
// Bandarion Keep (whiteswag, #128) and Linnea's second Rear Guard Patrol (#51)
// in Tirisfal, Alther's Mill in Redridge (#126's report), The State of the
// Mines in Westfall (SouthernStyleSims, #143), Scout Support in Hillsbrad
// (Taako, #148) and Stopping the Cycle in the Wetlands (#51). The #128 sweep
// against the Forever quest chains found Quinn's potions in Silverpine (Wild
// Eyes and Return to Quinn (Again) after Return to Quinn) and, at 30-40, Bloom
// of the Heavens, Sentiments of the Lost, Shared Fury and Friend of the Kirin
// Tor, each taken without the part before it. Each accept comes after every
// quest it follows is handed in; the optional ones may be left out, never
// taken early.

const WESTFALL = 'forever/alliance/02-westfall.guide';
const REDRIDGE = 'forever/alliance/04-redridge-mountains.guide';
const HILLSBRAD_HORDE = 'forever/horde/06-hillsbrad-foothills.guide';
const SILVERPINE = 'forever/horde/03-silverpine-forest.guide';
const HILLSBRAD_ALLIANCE = 'forever/alliance/30-40/01-hillsbrad-foothills.guide';
const ASHENVALE_30 = 'forever/alliance/30-40/03-ashenvale.guide';
const ARATHI = 'forever/alliance/30-40/05-arathi-highlands.guide';
const DARKSHORE = 'forever/alliance/03-darkshore.guide';
// Darkshore's southern and last loops, after the Eastern Kingdoms loop (Alliance 12-20 re-order, 2026-11-07).
const DARKSHORE_RETURN = 'forever/alliance/03-darkshore-return.guide';
const LOCH_MODAN = 'forever/alliance/03-loch-modan.guide';
// Both Darkshore visits in chain order: a quest of the first visit before one of the return.
const darkshoreBoth = () => [...goals(DARKSHORE), ...goals(DARKSHORE_RETURN)];
const THOUSAND_NEEDLES = 'forever/alliance/07-thousand-needles.guide';
const WETLANDS = 'forever/alliance/06-wetlands.guide';
const collects = (item) => (g) => g.t === 'collect' && g.item === item;
// --- Alliance 12-21 level ranges (Discord, 2026-11-08: a Human "usually gets cut off in Westfall around 15 and a
// half"): #1274 set Westfall 13-17, Darkshore 17-19 and Loch Modan 19-21 from the Dwarf, Gnome, Night Elf and
// Skyborne levels, but Humans come from Elwynn and enter about 2 lower. The level model (0.3.5, mean
// over each start's classes) has Humans entering Westfall at 11.35, Darkshore at 15.27 and Loch Modan at 17.77,
// and the other starts leaving them at up to 17.54, 19.38 and 21.61. The per-start levels come from the level sim
// with locally calibrated parameters, so a test can't recompute them; these tests check the guides' own labels instead.
// Each guide's levels per faction (tests/helpers/guide-levels.js); tests/guides-levels.test.js checks the hand-offs
// and that every level has a guide on each side.
const headers = () => guideHeaders(OFFICIAL_DIR);
const BADLANDS = 'forever/alliance/30-40/06-badlands.guide';
// The same pattern elsewhere: a quest taken where the route already stands,
// instead of on a walk back to its giver later.
const STRANGLETHORN_HORDE = 'forever/horde/30-40/03-stranglethorn-vale.guide';
// --- Quests the guide accepted and turned in with nothing between waiting for
// their objectives, so the guide moved on to the turn-in with the quest
// unfinished: Camping 101: Cooking in Mulgore and Dun Morogh (speak with the
// cook) and, for the Alliance, It's a Secret to Everybody in Un'Goro (the
// Horde guide collects the compass, map and key).

const UN_GORO_ALLIANCE = 'forever/alliance/40-50/07-un-goro-crater.guide';
// --- Zephras Isle (Sato, 0.2.3).

const ZEPHRAS_HORDE = 'forever/horde/skyborne/01-zephras-isle.guide';
const ZEPHRAS_ALLIANCE = 'forever/alliance/skyborne/01-zephras-isle.guide';
// Zephras Isle has no Era frame: points compare in map percent.
const close = (a, b, pct) => a.map === b.map && Math.hypot(a.x - b.x, a.y - b.y) <= pct;
// Horde 40-50 route audit (0.4.0): fixes pinned by the band's audit (players' recordings, the travel sweep and the
// calibrated level model).
const H40 = (n) => `forever/horde/40-50/${n}.guide`;
// --- A goal on a neighbour's map (#246): Kadrak stands at the Mor'shan
// Rampart, in the Barrens (Forever's quest data; AreaTable puts the Rampart, 1703,
// under the Barrens), where the Barrens and Ashenvale maps overlap. The step's
// `zone Ashenvale` put him on Ashenvale's map, so the travel planner took him
// for a target in Ashenvale and sent players on the Gold Road through the
// zone crossing to its Ashenvale end, 110 yd past him, and back.
const STONETALON_HORDE = 'forever/horde/05-stonetalon-mountains.guide';
// --- Travel follow-ups of the flight path sweep (#964).
const forRaceOf = (race) => ({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.races || o.races.includes(race));
// The guide and every guide its `next` leads to, in order. A guide for both factions (forever/40-50/shendralas) goes
// on to the start's faction's next guide, as the addon does.
function chainFrom(guide) {
	const side = (guide.match(/^forever\/(alliance|horde)\//) || [])[1];
	const out = [];
	for (let g = guide; g && !out.includes(g); ) {
		out.push(g);
		const c = compiled(g);
		const opts = [c.next, ...(c.nextChoices || [])].flat().filter(Boolean).map(String);
		const next = opts.find((id) => !side || !/^forever\/(alliance|horde)\//.test(id) || id.startsWith(`forever/${side}/`));
		g = next ? `${next.replace(/\.guide$/, '')}.guide` : null;
		if (g && !fs.existsSync(path.join(OFFICIAL_DIR, g))) break;
	}
	return out;
}
// --- end of Alliance 12-20 zone order

// --- Guide end (release blocker, 2026-11-08): 04-redridge-mountains' last step carried `vendor nearest` with its
// hand-ins, so a player who handed everything in without visiting a vendor never reached the guide's end
// (forge-addontest guides_end: the last step done ahead of the live one must end the guide). A vendor goal is
// a check-off the Engine ticks only when a merchant window opens during its step, so a required one holds
// any step whose real goals are done. The sell and repair stops are optional: no leveling guide's last step
// waits on one, and in the Alliance 12-20 guides no step does.
const forAllOnly = (o) => !(o && ((o.classes || []).length || (o.races || []).length));
const STARTS = {
	Horde: [[ORC_DUROTAR, 'Orc'], [TROLL_DUROTAR, 'Troll'], [MULGORE, 'Tauren'], [TIRISFAL, 'Scourge'], [ZEPHRAS_HORDE, 'Skyborne']],
	Alliance: [[DWARF_DUN_MOROGH, 'Dwarf'], [DUN_MOROGHS[1], 'Gnome'], [ELWYNN, 'Human'], [TELDRASSIL, 'NightElf'], [ZEPHRAS_ALLIANCE, 'Skyborne']],
};
const routeMemo = new Map();
// Every character's route on a side, as { who, cls, list }: `list` the goals in order as { step, goal, s, guide }.
function routes(side) {
	if (!routeMemo.has(side)) {
		routeMemo.set(side, STARTS[side].flatMap(([start, race]) => {
			const all = chainFrom(start).flatMap((guide) => goals(guide).map((e) => ({ ...e, guide })));
			const mine = all.filter(forRaceOf(race));
			return refData().raceClasses(race, side).map((cls) => ({ who: `${race} ${cls}`, cls, list: mine.filter(forClass(cls)) }));
		}));
	}
	return routeMemo.get(side);
}
const where = ({ guide, s }) => `${guide.replace(/^forever\//, '').replace(/\.guide$/, '')} step ${s}`;
// The guide file's tip lines for the step holding the first goal that matches `re`.
function stepTips(guide, re) {
	const lines = fs.readFileSync(path.join(OFFICIAL_DIR, guide), 'utf8').split('\n');
	const k = lines.findIndex((l) => re.test(l));
	assert.ok(k >= 0, `${re} is in ${guide}`);
	let s = k;
	while (s > 0 && !/^step /.test(lines[s])) s--;
	let e = k;
	while (e < lines.length && !/^step /.test(lines[e + 1] || 'step ')) e++;
	return lines.slice(s, e + 1).filter((l) => /^\s+tip /.test(l)).map((l) => l.replace(/^\s+tip /, ''));
}
// --- Alliance 1-30 audit (#1415). Route review (2026-11-08/09) and players' recordings.

const PLACES = () => JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'places.json'), 'utf8')).places;
const required = ({ goal }) => !goal.optional;
const whenQuestOf = (step, kinds, quest) => (step.when || []).some((p) => kinds.includes(p.k) && !p.neg && [p.q].flat().includes(quest));
// The lowest level a step applies at by its `when level>=`/`level>` predicates (a point inside a level counts), 1 without
// one: forge-guide validate.rs `lowest_level`, rounded to a hundredth as the guide writes it.
const lowestLevel = (step) => Math.round(100 * (step.when || []).filter((p) => p.k === 'level' && (p.op === '>=' || p.op === '>')).reduce((lo, p) => Math.max(lo, p.frac ? p.n + p.frac : p.op === '>' ? p.n + 1 : p.n), 1)) / 100;
// --- Reported problems the reported-problems gate (#2042) found with no check of their own. Each case reads every
// guide that holds the quest or NPC, keyed by their ids, never by a guide file or a step number, so a renamed guide or
// a rebuilt route is checked the same way; a route that leaves the quest out has nothing to check.

// Every step of every guide with a goal matching `pred`, as { guide, step, goal }.
function stepsHolding(pred) {
	return allGuides().flatMap((guide) => compiled(guide).steps.flatMap((step) => step.goals.filter(pred).map((goal) => ({ guide, step, goal }))));
}
// A step's tips and the goal's own note, as one text.
const notesOf = (step, goal) => [].concat(step.note || [], goal.note || []).join(' ');
// The reference data, loaded if no guide has been compiled yet.
const refData = () => (data = data || loadData(DATA));
const forRace = (race) => ({ step, goal }) => [step.only, goal.only].every((o) => !o || !o.races || o.races.includes(race));

module.exports = {
	skip,
	DUROTARS,
	DUN_MOROGHS,
	ORC_DUROTAR,
	TROLL_DUROTAR,
	DWARF_DUN_MOROGH,
	TELDRASSIL,
	ELWYNN,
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
	levelFrom,
	holdsQuest,
	working,
	located,
	everyone,
	dungeonOnly,
	forClass,
	yards,
	engineRun,
	questGoalStatus,
	stepView,
	BARRENS,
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
	darkshoreBoth,
	THOUSAND_NEEDLES,
	WETLANDS,
	collects,
	headers,
	BADLANDS,
	STRANGLETHORN_HORDE,
	UN_GORO_ALLIANCE,
	ZEPHRAS_HORDE,
	ZEPHRAS_ALLIANCE,
	close,
	H40,
	STONETALON_HORDE,
	forRaceOf,
	chainFrom,
	forAllOnly,
	STARTS,
	routes,
	where,
	stepTips,
	PLACES,
	required,
	whenQuestOf,
	lowestLevel,
	stepsHolding,
	notesOf,
	refData,
	forRace,
};
