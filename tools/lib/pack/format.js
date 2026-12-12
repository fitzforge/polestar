'use strict';
// The guide pack contract shared by the compiler, lint and the pack commands.

const { header } = require('../generated');

// The pack format the compiler writes, and the first Polestar version that
// reads each format (written into the TOC as X-Polestar-Needs). Format 2
// adds `group` (docs/PACK_FORMAT.md, "Format 2"); format 4 adds a step's
// `when`, `label` and `along`, a level goal's `frac` and a `next` option's
// `when` (`nextWhen`); format 5 adds the `money`, `task`, `enter`, `cast`, `abandon`, `destroy` and `die` goals, the
// `money`, `dungeon`, `upgrade`, `done`, `skill`, `cooldown`, `group` and `knows` when predicates and a step's `skipto`;
// format 10 adds the `taxi` when predicate, the `auction` goal and a collect's `gather`; a pack is written in the
// first format its guides need (formatFor): a pack without any stays readable by Polestar 0.2.5.
const FORMAT = 3;
const WHEN_FORMAT = 4;
const MONEY_TASK_FORMAT = 5;
// Format 6 (read, no longer written): a guide's baked legs inline (`legs`). Format 7: baked
// legs in the race parts' Legs.lua (Polestar.RegisterLegs; legs.json, forge guide bake).
const LEGS_FORMAT = 7;
// Format 10, read by Polestar 0.4.0: the `taxi` when predicate (a flight path the character knows), and the
// `auction` goal and a collect's `gather` (a profession guide's materials, gathered or bought: Core/Materials.lua).
// An older Polestar refuses the pack as too new instead of refusing each guide with "bad when" or "unknown verb".
const TAXI_FORMAT = 10;
const MATERIALS_FORMAT = 10;
// Format 11, read by Polestar 0.4.1: a goal's `either` (one of a set in its step). An older Polestar would wait for
// every goal of the set, so a pack that uses it is written in a format of its own.
const EITHER_FORMAT = 11;
const NEEDS = { 1: '0.1.0', 2: '0.2.4', 3: '0.2.5', 4: '0.2.6', 5: '0.3.0', 6: '0.3.0', 7: '0.3.0', 10: '0.4.0', 11: '0.4.1', 12: '0.4.4', 13: '0.4.5', 14: '0.5.0' };
// Format 11 also: the `buff` goal, a `rep` goal's `points` and the `rep` and `buff` when predicates. An
// older Polestar refuses the pack as too new instead of refusing each guide with "unknown verb"
// or "bad when", or counting a `rep` goal done at the start of its standing.
const BUFF_REP_FORMAT = 11;
// Format 11 also: the `deposit` and `equip` goals and the `equipped` and `indoors` when predicates. An
// older Polestar refuses the pack as too new instead of refusing each guide with "unknown verb"
// or "bad when".
const DEPOSIT_EQUIP_FORMAT = 11;
// Format 11 also: an objective goal's `upto` (part of the objective's count). An older Polestar would
// hold the step until the whole objective is done.
const UPTO_FORMAT = 11;
// Format 12, read by Polestar 0.4.4: a `goto` goal with `candidates` (`goto … nearest`: a profession guide's
// "Go to an anvil"). An older Polestar would wait at a goto with no place of its own.
const GOTO_NEAREST_FORMAT = 12;
// Format 12 also: the `spec` goal and when predicate (a profession specialisation the player picks). An older
// Polestar refuses the pack as too new instead of refusing each guide with "unknown verb" or "bad when".
const SPEC_FORMAT = 12;
// Format 13, read by Polestar 0.4.5: the `way` goal and when predicate (a guide's choice of ways the player picks).
// An older Polestar refuses the pack as too new instead of refusing each guide with "unknown verb" or "bad when".
const WAY_FORMAT = 13;
// Format 14, read by Polestar 0.5.0: the `party` when predicate (the character is in a party, of a size or more). An
// older Polestar refuses the pack as too new instead of refusing each guide with "bad when".
const PARTY_FORMAT = 14;

// A step with `label` or `along` (an older Polestar would stop at an along step).
const usesAlong = (s) => s.label !== undefined || s.along !== undefined;

// A `level` goal with `frac` (a point inside the level) needs format 4:
// an older Polestar would count it done at the start of the level.
const usesLevelFrac = (g) => (g.steps || []).some((s) => (s.goals || []).some((goal) => goal.t === 'level' && goal.frac));

// The `money`, `task`, `enter`, `cast`, `abandon`, `destroy` and `die` goals, the `money`, `dungeon`, `upgrade`, `done`,
// `skill`, `cooldown`, `group` and `knows` when predicates (on a step or a `next` option) and a
// step's `skipto` need format 5: a 0.2.6 client would accept a format-4 pack
// but refuse these with "unknown verb" or "bad when" rather than "needs
// Polestar 0.3.0", and would never take a `skipto` jump.
const MONEY_TASK_VERBS = new Set(['money', 'task', 'enter', 'cast', 'abandon', 'destroy', 'die']);
const FORMAT5_WHEN = new Set(['money', 'dungeon', 'upgrade', 'done', 'skill', 'cooldown', 'group', 'knows']);
const needs5 = (list) => (list || []).some((p) => FORMAT5_WHEN.has(p.k));
const usesMoneyTask = (g) => (g.steps || []).some((s) =>
	(s.goals || []).some((goal) => MONEY_TASK_VERBS.has(goal.t)) || needs5(s.when) || (Array.isArray(s.skipto) && s.skipto.length)) ||
	Object.values(g.nextWhen || {}).some(needs5);
// A `taxi` predicate, on a step, a `skipto` or a `next` option, needs format 10 (TAXI_FORMAT).
const isTaxi = (p) => !!p && p.k === 'taxi';
const usesTaxi = (g) => (g.steps || []).some((s) => (s.when || []).some(isTaxi) || (s.skipto || []).some((k) => isTaxi(k.when))) ||
	Object.values(g.nextWhen || {}).some((list) => (list || []).some(isTaxi));
// The `auction` goal and a collect's `gather` need format 10 too (MATERIALS_FORMAT).
const usesMaterials = (g) => (g.steps || []).some((s) => (s.goals || []).some((goal) => goal.t === 'auction' || goal.gather));

// A goal marked `either` needs format 11 (EITHER_FORMAT).
const usesEither = (g) => (g.steps || []).some((s) => (s.goals || []).some((goal) => goal.either));
// A goal with `upto` needs format 11 (UPTO_FORMAT).
const usesUpto = (g) => (g.steps || []).some((s) => (s.goals || []).some((goal) => goal.upto !== undefined));
// A `goto` goal with candidates needs format 12 (GOTO_NEAREST_FORMAT).
const usesGotoNearest = (g) => (g.steps || []).some((s) => (s.goals || []).some((goal) => goal.t === 'goto' && Array.isArray(goal.candidates)));
// A `buff` goal, a `rep` goal with points, or a `rep` or `buff` predicate (on a step, a `skipto`
// or a `next` option) needs format 11 (BUFF_REP_FORMAT).
const FORMAT11_WHEN = new Set(['rep', 'buff']);
const needs11 = (list) => (list || []).some((p) => FORMAT11_WHEN.has(p.k));
const usesBuffRep = (g) => (g.steps || []).some((s) =>
	(s.goals || []).some((goal) => goal.t === 'buff' || (goal.t === 'rep' && goal.points)) || needs11(s.when) ||
	(Array.isArray(s.skipto) && s.skipto.some((k) => needs11([k.when])))) ||
	Object.values(g.nextWhen || {}).some(needs11);

// A `deposit` or `equip` goal, or an `equipped` or `indoors` predicate (on a step, a `skipto` or a
// `next` option) needs format 11 (DEPOSIT_EQUIP_FORMAT).
const DEPOSIT_EQUIP_VERBS = new Set(['deposit', 'equip']);
const DEPOSIT_EQUIP_WHEN = new Set(['equipped', 'indoors']);
const needsWorn = (list) => (list || []).some((p) => DEPOSIT_EQUIP_WHEN.has(p.k));
const usesDepositEquip = (g) => (g.steps || []).some((s) =>
	(s.goals || []).some((goal) => DEPOSIT_EQUIP_VERBS.has(goal.t)) || needsWorn(s.when) ||
	(Array.isArray(s.skipto) && s.skipto.some((k) => needsWorn([k.when])))) ||
	Object.values(g.nextWhen || {}).some(needsWorn);
// A `spec` goal, or a `spec` predicate on a step, a `skipto` or a `next` option, needs format 12 (SPEC_FORMAT).
const isSpec = (p) => !!p && p.k === 'spec';
const usesSpec = (g) => (g.steps || []).some((s) =>
	(s.goals || []).some((goal) => goal.t === 'spec') || (s.when || []).some(isSpec) || (s.skipto || []).some((k) => isSpec(k.when))) ||
	Object.values(g.nextWhen || {}).some((list) => (list || []).some(isSpec));
// A `party` predicate, on a step, a `skipto` or a `next` option, needs format 14 (PARTY_FORMAT).
const isParty = (p) => !!p && p.k === 'party';
const usesParty = (g) => (g.steps || []).some((s) => (s.when || []).some(isParty) || (s.skipto || []).some((k) => isParty(k.when))) ||
	Object.values(g.nextWhen || {}).some((list) => (list || []).some(isParty));
// A `way` goal, or a `way` predicate on a step or a `skipto`, needs format 13 (WAY_FORMAT).
const isWay = (p) => !!p && p.k === 'way';
const usesWay = (g) => (g.steps || []).some((s) =>
	(s.goals || []).some((goal) => goal.t === 'way') || (s.when || []).some(isWay) || (s.skipto || []).some((k) => isWay(k.when)));

// The format a pack's compiled guides need: format 14 (PARTY_FORMAT) when a guide uses a `party` predicate,
// format 13 (WAY_FORMAT) when a guide uses a `way` goal or predicate,
// format 12 (SPEC_FORMAT) when a guide uses a `spec` goal or predicate,
// format 11 (EITHER_FORMAT, UPTO_FORMAT, BUFF_REP_FORMAT,
// DEPOSIT_EQUIP_FORMAT) when a goal is one of an `either` set or has `upto`, or a guide uses a `buff`, `deposit` or
// `equip` goal, a `rep` goal's points or a `rep`, `buff`, `equipped` or `indoors` predicate, format 10
// (TAXI_FORMAT, MATERIALS_FORMAT) when a guide has a `taxi` predicate, an `auction` goal or a `gather` collect,
// MONEY_TASK_FORMAT when a guide
// uses money/task/enter/cast/abandon/destroy/die goals, a money, dungeon, upgrade, done, skill, cooldown, group or knows when predicate or a
// `skipto`, WHEN_FORMAT when a step
// has `when`, `label` or `along`, a level goal has `frac`, or a `next`
// option has `when` (`nextWhen`), else FORMAT. A pack with baked legs is
// LEGS_FORMAT (project.js buildPackFiles).
function formatFor(guides) {
	if ((guides || []).some(usesParty)) return PARTY_FORMAT;
	if ((guides || []).some(usesWay)) return WAY_FORMAT;
	if ((guides || []).some(usesGotoNearest)) return GOTO_NEAREST_FORMAT;
	if ((guides || []).some(usesSpec)) return SPEC_FORMAT;
	if ((guides || []).some(usesEither)) return EITHER_FORMAT;
	if ((guides || []).some(usesUpto)) return UPTO_FORMAT;
	if ((guides || []).some(usesBuffRep)) return BUFF_REP_FORMAT;
	if ((guides || []).some(usesDepositEquip)) return DEPOSIT_EQUIP_FORMAT;
	if ((guides || []).some((g) => usesTaxi(g) || usesMaterials(g))) return TAXI_FORMAT;
	if ((guides || []).some(usesMoneyTask)) return MONEY_TASK_FORMAT;
	const uses = (guides || []).some((g) => (g.steps || []).some((s) => (Array.isArray(s.when) && s.when.length) || usesAlong(s)));
	if (uses || (guides || []).some(usesLevelFrac)) return WHEN_FORMAT;
	const nextWhen = (guides || []).some((g) => g.nextWhen && Object.keys(g.nextWhen).length);
	if (nextWhen) return WHEN_FORMAT;
	return FORMAT;
}

const PACK_ID_RE = /^[a-z0-9][a-z0-9-]{1,31}$/;
const FOLDER_RE = /^[A-Za-z0-9_-]{1,64}$/;
// Pack ids only Polestar's own packs may give: our guides' `guides`, the ids
// Polestar's own prefixes and packs use, and each of Polestar's own extra
// packs' (OWN_EXTRAS). As forge-guide's format.rs RESERVED_IDS and
// Core/Guides.lua's Guides.RESERVED have them.
const RESERVED_IDS = new Set(['guides', 'forever', 'lookup', 'draft', 'polestar', 'imported', 'polestar-experimental']);
// Polestar's own extra packs (forge-guide's project.rs OWN_EXTRAS): built from
// their folder in the checkout into a folder inside Polestar's own addon
// (dir, under addon/). Read as another pack's, each may give its reserved id.
const OWN_EXTRAS = [{ source: 'experimental', id: 'polestar-experimental', folder: 'Polestar_Experimental', dir: 'Polestar/Experimental' }];

// A folder we generated says so in its TOC (and the old layout in Pack.xml):
// only such a folder is ever replaced by compile, install or dev.
const GENERATED_MARKER = 'Generated by `forge guide compile`';
// The marker of folders built before compile moved to forge: released packs and installed folders carry it.
const LEGACY_GENERATED_MARKER = 'Generated by `node tools/polestar.js compile`';
// Whether a TOC's (or Pack.xml's) text carries the marker, new or legacy.
const isGenerated = (text) => text.includes(GENERATED_MARKER) || text.includes(LEGACY_GENERATED_MARKER);
// The TOC's comment line carrying the marker.
const TOC_MARKER = header('guide', 'forge guide compile', 'pack.json and the .guide files');
// What a community addon's TOC Title starts with, so the AddOns list reads it
// as one (Core/Guides.lua drops it again for the Community guides page).
// Community addons built before the rename carry the legacy prefix.
const TOC_TITLE_PREFIX = 'Polestar Community: ';
const LEGACY_TOC_TITLE_PREFIX = 'Polestar Pack: ';

// Our pack `guides` owns forever/ and draft/; every other pack owns `<id>/`.
function ownsGuideId(packId, guideId) {
	const id = String(guideId);
	if (packId === 'guides') return id.startsWith('forever/') || id.startsWith('draft/');
	return id.startsWith(`${packId}/`);
}

// "Joe's Routes" -> "PolestarPack_JoesRoutes"; a title with no letters or
// digits falls back to the id ("joe-routes" -> "PolestarPack_JoeRoutes").
function defaultFolder(title, id) {
	const camel = (s) =>
		String(s || '')
			.replace(/['\u2019]/g, '')
			.split(/[^A-Za-z0-9]+/)
			.filter(Boolean)
			.map((w) => w[0].toUpperCase() + w.slice(1))
			.join('');
	const name = camel(title) || camel(id);
	return `PolestarPack_${name}`.slice(0, 64);
}

// The line `new` writes into LICENSE for a licence it has no text for; lint
// warns while the pack's LICENSE still holds it.
const LICENSE_PLACEHOLDER = 'replace this line with the full text of that licence';

function placeholderLicense(license) {
	return `Licensed under ${license}: ${LICENSE_PLACEHOLDER}.\n`;
}

module.exports = { FORMAT, WHEN_FORMAT, MONEY_TASK_FORMAT, LEGS_FORMAT, TAXI_FORMAT, MATERIALS_FORMAT, EITHER_FORMAT, BUFF_REP_FORMAT, DEPOSIT_EQUIP_FORMAT, UPTO_FORMAT, GOTO_NEAREST_FORMAT, SPEC_FORMAT, WAY_FORMAT, PARTY_FORMAT, NEEDS, formatFor, PACK_ID_RE, FOLDER_RE, RESERVED_IDS, OWN_EXTRAS, GENERATED_MARKER, LEGACY_GENERATED_MARKER, isGenerated, TOC_MARKER, TOC_TITLE_PREFIX, LEGACY_TOC_TITLE_PREFIX, LICENSE_PLACEHOLDER, ownsGuideId, defaultFolder, placeholderLicense };
