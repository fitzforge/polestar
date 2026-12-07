'use strict';
// The Class guides (guides/forever/class/ and the four class mount guides):
// one guide per goal, each saying what it gives and why. Pinned so the
// structure the class rework settled on (data/local/class-rework/AUDIT.md,
// local) holds: no goal split over guides one character sees, the mount
// chains routed whole, and the chains the maintainer asked about kept apart
// where the quest data keeps them apart.
//
// The structure tests parse the guides alone; the chain tests read
// data/forever (forge data build) and skip without it.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { parseGuide } = require('../tools/lib/dsl/parse');
const { Diagnostics } = require('../tools/lib/dsl/diag');
const { OFFICIAL_DIR } = require('../tools/lib/dsl/project');
const { DATA, needs } = require('./helpers/data');
const { command } = require('./helpers/commands');

const DREADSTEED = 'forever/collectibles/mounts/neutral/warlock-dreadsteed.guide';
const CHARGER = 'forever/collectibles/mounts/alliance/paladin-charger.guide';

function walk(dir) {
	return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => (e.isDirectory() ? walk(path.join(dir, e.name)) : e.name.endsWith('.guide') ? [path.join(dir, e.name)] : []));
}

// The class mounts are Class guides kept with the collectibles (the Paladin and Warlock mounts, the Forsaken
// Paladin's warhorse among them): every guide there whose header says `category Class`.
const MOUNTS = walk(path.join(OFFICIAL_DIR, 'forever', 'collectibles', 'mounts')).filter((f) => /^category Class$/m.test(fs.readFileSync(f, 'utf8')));

// Every Class guide, parsed: { rel, ast, quests: the quest ids it accepts, turns in or completes }.
const GUIDES = [...walk(path.join(OFFICIAL_DIR, 'forever', 'class')), ...MOUNTS].map((file) => {
	const diag = new Diagnostics();
	const ast = parseGuide(fs.readFileSync(file, 'utf8'), file, diag);
	const quests = new Set();
	for (const s of ast.steps) for (const g of s.goals) if (['accept', 'turnin', 'complete'].includes(g.verb) && g.quest) quests.add(g.quest);
	return { rel: path.relative(OFFICIAL_DIR, file).split(path.sep).join('/'), ast, quests, errors: diag.sorted().filter((d) => d.severity === 'error') };
});

const byRel = (rel) => GUIDES.find((g) => g.rel === rel);

test('every Class guide parses, is category Class for a class, and says what it gives and why in one short line', () => {
	assert.ok(GUIDES.length >= 60, `${GUIDES.length} Class guides`);
	for (const g of GUIDES) {
		const h = g.ast.header;
		assert.deepEqual(g.errors, [], g.rel);
		assert.equal(h.category, 'Class', g.rel);
		assert.ok(h.classes && h.classes.length, `${g.rel}: a class header`);
		assert.ok(h.reward && h.reward.length, `${g.rel}: a reward`);
		assert.ok(h.why && h.why.length <= 120, `${g.rel}: a why of at most 120 characters (${(h.why || '').length})`);
	}
});

test('titles name the goal: the Warlock chains the maintainer asked about read as what they give', () => {
	const titles = new Map(GUIDES.map((g) => [g.rel, g.ast.header.title]));
	assert.equal(titles.get(DREADSTEED), 'Warlock Dreadsteed');
	assert.equal(titles.get('forever/class/warlock/shard-of-the-green-flame.guide'), 'Shard of the Green Flame');
	assert.equal(titles.get('forever/class/warlock/tome-of-sacrifice.guide'), 'Tome of Sacrifice');
	assert.deepEqual(byRel(DREADSTEED).ast.header.reward.map((r) => r.spell), [23161]);
	assert.deepEqual(byRel(CHARGER).ast.header.reward.map((r) => r.spell), [23214]);
});

// The data's chains: quests linked by pre, preAny, preAll, next,
// breadcrumbFor or excl, as connected components. -> Map(quest -> root)
function chains(quests) {
	const parent = new Map();
	const find = (x) => {
		if (!parent.has(x)) parent.set(x, x);
		while (parent.get(x) !== x) {
			parent.set(x, parent.get(parent.get(x)));
			x = parent.get(x);
		}
		return x;
	};
	for (const [id, q] of Object.entries(quests)) {
		if (!q.classes) continue;
		const me = Number(id);
		find(me);
		const links = [...(q.pre || []), ...(q.preAny || []), ...(q.preAll || []), ...(q.excl || []), q.next, q.breadcrumbFor].filter((x) => x && quests[x] && quests[x].classes);
		for (const x of links) parent.set(find(x), find(me));
	}
	return find;
}

const skip = needs('quests.json');
let quests, root;
function load() {
	if (!quests) {
		quests = JSON.parse(fs.readFileSync(path.join(DATA, 'quests.json'), 'utf8'));
		root = chains(quests);
	}
}

// Could one character see both guides on their own faction's list? A character has one class: the Dungeon Set 2
// guides, one per class, share one chain (Components of Importance and its copies, each for a few classes, are
// exclusive with each other), and no character sees two of them.
function sameAudience(a, b) {
	const fa = a.ast.header.faction, fb = b.ast.header.faction;
	if (fa && fb && fa !== fb) return false;
	const ra = a.ast.header.races, rb = b.ast.header.races;
	if (ra && rb && !ra.some((r) => rb.includes(r))) return false;
	const up = (l) => l && l.map((c) => c.toUpperCase());
	const ca = up(a.ast.header.classes), cb = up(b.ast.header.classes);
	if (ca && cb && !ca.some((c) => cb.includes(c))) return false;
	return true;
}

// A guide that carries on another's chain as a job of its own (C's second job, The Eye of Bhossca, after The Horn of
// Xelthos: 78676 needs 78307 since QuestieDB 1.1.1) is no split when every step of it that works the chain waits on a
// quest the other guide hands in (`when turnedin`): it opens only once the first guide is done.
function sequel(later, earlier, chain) {
	const handedIn = new Set(earlier.ast.steps.flatMap((s) => s.goals.filter((g) => g.verb === 'turnin' && g.quest).map((g) => g.quest)));
	const works = later.ast.steps.filter((s) => s.goals.some((g) => g.quest && quests[g.quest] && quests[g.quest].classes && root(g.quest) === chain));
	return works.length > 0 && works.every((s) => (s.when || []).some((w) => w.k === 'turnedin' && !w.neg && handedIn.has(w.q)));
}

test('no goal is split: two Class guides one character sees never share a quest chain', { skip }, () => {
	load();
	const chainsOf = (g) => new Set([...g.quests].filter((q) => quests[q] && quests[q].classes).map(root));
	const sets = new Map(GUIDES.map((g) => [g.rel, chainsOf(g)]));
	for (let i = 0; i < GUIDES.length; i++) {
		for (let j = i + 1; j < GUIDES.length; j++) {
			const a = GUIDES[i], b = GUIDES[j];
			if (!sameAudience(a, b)) continue;
			const shared = [...sets.get(a.rel)].filter((c) => sets.get(b.rel).has(c) && !sequel(a, b, c) && !sequel(b, a, c));
			assert.deepEqual(shared, [], `${a.rel} and ${b.rel} share a chain`);
		}
	}
});

test('The Eye of Bhossca follows The Horn of Xelthos: every step waits on the horn job\'s payment (78307)', { skip }, () => {
	load();
	const eye = byRel('forever/class/rogue/the-eye-of-bhossca.guide');
	const horn = byRel('forever/class/rogue/the-horn-of-xelthos.guide');
	assert.ok(horn.quests.has(78307), 'the horn guide hands in 78307');
	assert.ok(sequel(eye, horn, root(78676)), 'the eye guide opens only once 78307 is handed in');
});

test('the mount chains are routed whole: the Dreadsteed\'s twelve quests and the Charger\'s chain', { skip }, () => {
	load();
	const chainOf = (q) => Object.keys(quests).map(Number).filter((id) => quests[id].classes && root(id) === root(q));
	const dread = chainOf(7631).sort((a, b) => a - b);
	assert.deepEqual(dread, [7562, 7563, 7564, 7623, 7624, 7625, 7626, 7627, 7628, 7629, 7630, 7631]);
	assert.deepEqual(dread.filter((q) => !byRel(DREADSTEED).quests.has(q)), []);
	// Again Into the Great Ossuary (7666) only repeats the last fight: a tip, not a step.
	const charger = chainOf(7647).filter((q) => q !== 7666);
	assert.deepEqual(charger.filter((q) => !byRel(CHARGER).quests.has(q)), []);
});

test('An Imp\'s Request, Niby\'s and Daio\'s chains are not on the Dreadsteed road: the data links none of them to it', { skip }, () => {
	load();
	const dread = root(7631);
	for (const q of [8419, 8420, 8421, 8422, 7601, 7602, 7603, 7581, 7582, 7583]) assert.notEqual(root(q), dread, `quest ${q}`);
	for (const q of [8419, 7601, 7581]) assert.ok(!byRel(DREADSTEED).quests.has(q), `quest ${q} stays out of the Dreadsteed guide`);
});

// The client's spell tables (data/sources/wago/<newest 1.60 build>, cached by
// data build): a `reward spell` id the client does not have shows no icon or
// tooltip, and a spell written as `reward text` shows the fallback glyph.
const { parseCsv } = require('../tools/lib/data/csv');
const { PRODUCTS, compareVersions } = require('../tools/lib/data/wago');
const WAGO = path.join(__dirname, '..', 'data', 'sources', 'wago');
const SPELL_TABLES = ['SpellName', 'SpellMisc', 'SkillLineAbility'];
const spellBuild = fs.existsSync(WAGO)
	? fs.readdirSync(WAGO).filter((b) => PRODUCTS.forever.family.test(b) && SPELL_TABLES.every((t) => fs.existsSync(path.join(WAGO, b, `${t}.csv`)))).sort(compareVersions).pop()
	: null;
const CLASS_BIT = { Warrior: 1, Paladin: 2, Hunter: 4, Rogue: 8, Priest: 16, Shaman: 64, Mage: 128, Warlock: 256, Druid: 1024 };

test('reward spells are the client\'s: each id is in the Forever spell tables under its name, with an icon; no class spell is left as words', { skip: spellBuild ? false : 'no cached Forever wago build with SpellName, SpellMisc and SkillLineAbility (forge data build)' }, () => {
	const table = (t) => parseCsv(fs.readFileSync(path.join(WAGO, spellBuild, `${t}.csv`), 'utf8'));
	const names = new Map(table('SpellName').map((r) => [Number(r.ID), r.Name_lang]));
	const icons = new Map(table('SpellMisc').map((r) => [Number(r.SpellID), Number(r.SpellIconFileDataID)]));
	const classSpells = new Map(); // name -> class mask
	for (const r of table('SkillLineAbility')) {
		const name = names.get(Number(r.Spell));
		if (name) classSpells.set(name, (classSpells.get(name) || 0) | Number(r.ClassMask));
	}
	let spells = 0;
	for (const g of GUIDES) {
		const mask = (g.ast.header.classes || []).reduce((m, c) => m | (CLASS_BIT[c] || 0), 0);
		for (const r of g.ast.header.reward || []) {
			if (r.spell !== undefined) {
				spells++;
				const name = names.get(r.spell);
				assert.ok(name, `${g.rel}: reward spell ${r.spell} is not in ${spellBuild} SpellName`);
				assert.ok(r.spellName.startsWith(name), `${g.rel}: reward spell ${r.spell} is "${name}" in the client, not "${r.spellName}"`);
				assert.ok(icons.get(r.spell) > 0, `${g.rel}: reward spell ${r.spell} has no icon in ${spellBuild} SpellMisc`);
			} else if (r.text !== undefined) {
				assert.ok(!(classSpells.get(r.text) & mask), `${g.rel}: "reward text ${r.text}" is a class spell: write it as \`reward spell <id> "${r.text}"\``);
			}
		}
	}
	assert.ok(spells >= 30, `${spells} reward spells checked`);
});

// The level-up heads-up (UI/ClassToast.lua) offers "Open in a new tab" when a
// Class guide for the character takes a quest of the chain it offers. Every
// chain it can offer (the starts of classrewards build, level 2 and up) has
// one for each race and class it is offered to, with a goal of the chain
// that race and class can see.
const { SOURCES } = require('../tools/lib/paths');
const [classrewards, skipClassrewards] = command('classrewards');
const RACE_NAME = { Scourge: 'Scourge', Undead: 'Scourge' };
const listOk = (list, v) => !list || !list.length || list.some((x) => (RACE_NAME[x] || x).toUpperCase() === (RACE_NAME[v] || v).toUpperCase());
test('every chain the level-up heads-up can offer opens a Class guide for each race and class it offers it to', { skip: skipClassrewards || needs('quests.json', 'npcs.json', 'objects.json', 'races.json') || (spellBuild ? false : 'no cached Forever client tables') }, () => {
	load();
	const read = (f) => JSON.parse(fs.readFileSync(path.join(DATA, f), 'utf8'));
	const tdbFile = path.join(SOURCES, 'forever-tdb', 'extract.json');
	const tdb = fs.existsSync(tdbFile) ? JSON.parse(fs.readFileSync(tdbFile, 'utf8')) : null;
	const races = read('races.json');
	const built = classrewards.buildClassRewards({ quests, tdb, table: classrewards.tableFinder(SOURCES), guides: classrewards.classGuides(OFFICIAL_DIR), npcs: read('npcs.json'), objects: read('objects.json'), races });
	const chainOf = new Map(built.quests.map((e) => [e.q, e.chain]));
	const maskOf = new Map(built.quests.map((e) => [e.q, e.mask]));
	const missing = [];
	for (const s of built.starts) {
		if (s.minLevel <= 1) continue;
		const chain = chainOf.get(s.q);
		for (const key of Object.keys(s.races)) {
			const [race, side] = key.split(':');
			const faction = side === 'A' ? 'Alliance' : 'Horde';
			const playable = (races[race] && races[race][faction] && races[race][faction].classes) || [];
			for (const cls of playable.filter((c) => maskOf.get(s.q) & CLASS_BIT[c[0] + c.slice(1).toLowerCase()])) {
				const ok = GUIDES.some(({ ast }) => {
					const h = ast.header;
					if (h.category !== 'Class' || !listOk(h.classes, cls) || (h.faction && h.faction !== faction) || !listOk(h.races, race)) return false;
					const sees = (only) => !only || (listOk(only.races, race) && listOk(only.classes, cls) && (!only.factions || only.factions.includes(faction)));
					return ast.steps.some((st) => sees(st.only) && st.goals.some((g) => g.quest && chainOf.get(g.quest) === chain && sees(g.only)));
				});
				if (!ok) missing.push(`${s.q} ${quests[s.q] && quests[s.q].title} (${race} ${faction} ${cls})`);
			}
		}
	}
	assert.deepEqual(missing, []);
});

// QuestieDB 1.0.14 brought Terror of the Desert Skies (78830) as a Hunter quest (its Season of Discovery import) with
// no prerequisite, so the heads-up offered it to Hunters at 26 with no guide for it. On Forever every class takes it,
// after the drawing quest of the same name (78823): players' recordings have a Rogue and a Shaman taking it once they
// handed the drawing to Hemet Nesingwary, and the server files it under the Badlands, not a class (corrections, 78830).
test('Terror of the Desert Skies is no class quest and waits for the Primitive Drawing, so the heads-up offers no chain without a guide', { skip: needs('quests.json') }, () => {
	load();
	const q = quests[78830];
	assert.ok(q, 'quest 78830 is in the data');
	assert.ok(!q.classes, `78830 has no class limit (classes ${q.classes})`);
	assert.deepEqual(q.pre, [78823], '78830 waits for the drawing quest, 78823');
});

// The Dungeon Set 2 guides name the set's eight pieces as their reward, a line per slot (helm to boots), each line
// the slot's cut for every spec the hand-ins offer (one for a Hunter, four for a Druid): the guide menu shows the
// items with their icons and the game's tooltips, not words about them.
const SET2 = GUIDES.filter((g) => /^forever\/class\/[a-z]+\/dungeon-set-2\.guide$/.test(g.rel));
const rewardLines = (g) => {
	const lines = new Map();
	for (const r of g.ast.header.reward || []) {
		if (!lines.has(r.line)) lines.set(r.line, []);
		lines.get(r.line).push(r);
	}
	return [...lines.values()];
};

test('every Dungeon Set 2 guide rewards the eight pieces: a line per slot, each with one item per cut', () => {
	assert.equal(SET2.length, 9, 'one Dungeon Set 2 guide per class');
	for (const g of SET2) {
		const lines = rewardLines(g);
		assert.equal(lines.length, 8, `${g.rel}: eight reward lines`);
		const cuts = lines[0].length;
		for (const line of lines) {
			assert.ok(line.every((r) => r.item), `${g.rel}: \`reward item\` lines only`);
			assert.equal(line.length, cuts, `${g.rel}: every line holds the same ${cuts} cut(s)`);
		}
	}
});

const ITEM_BUILD = fs.existsSync(WAGO) ? fs.readdirSync(WAGO).filter((b) => PRODUCTS.forever.family.test(b) && fs.existsSync(path.join(WAGO, b, 'Item.csv'))).sort(compareVersions).pop() : null;
test('the Dungeon Set 2 rewards are the class\'s set: Deliana\'s and Mokvar\'s pieces, every piece the hand-ins pay, one armour type, a slot per line', { skip: needs('quests.json', 'items.json') || (ITEM_BUILD ? false : 'no cached Forever client Item table (forge data build)') }, () => {
	load();
	const items = JSON.parse(fs.readFileSync(path.join(DATA, 'items.json'), 'utf8'));
	const table = new Map(parseCsv(fs.readFileSync(path.join(WAGO, ITEM_BUILD, 'Item.csv'), 'utf8')).map((r) => [Number(r.ID), r]));
	const slot = (id) => { const t = Number(table.get(id).InventoryType); return t === 20 ? 5 : t; }; // a robe is a chest
	const contents = new Map(); // bag -> the pieces in it
	for (const [id, it] of Object.entries(items)) for (const bag of it.containers || []) contents.set(bag, [...(contents.get(bag) || []), Number(id)]);
	for (const g of SET2) {
		const ids = rewardLines(g).flat().map((r) => r.item);
		const givers = [...g.quests].filter((q) => quests[q] && quests[q].title === 'An Earnest Proposition').flatMap((q) => quests[q].start.npc);
		assert.ok(givers.length >= 1, `${g.rel}: the trade-in givers`);
		for (const id of ids) {
			assert.ok(items[id], `${g.rel}: item ${id} is in items.json`);
			for (const npc of givers) assert.ok((items[id].vendors || []).includes(npc), `${g.rel}: ${items[id].name} (${id}) is one of npc ${npc}'s set pieces`);
			assert.ok(table.has(id), `${g.rel}: item ${id} is in the client's Item table`);
		}
		// Every wearable piece the chain's quests pay, outright, as a choice or in a reward bag, is in the reward.
		const paid = [...g.quests].filter((q) => quests[q] && quests[q].classes).flatMap((q) => {
			const r = quests[q].rewards || {};
			return [...(r.items || []), ...(r.choices || [])].flatMap((id) => contents.get(id) || [id]);
		}).filter((id) => table.has(id) && slot(id) > 0);
		assert.ok(paid.length >= 5, `${g.rel}: the hand-ins pay pieces (${paid.length})`);
		for (const id of paid) assert.ok(ids.includes(id), `${g.rel}: ${items[id] && items[id].name} (${id}), a hand-in's piece, is in the reward`);
		assert.equal(new Set(ids.map((id) => `${table.get(id).ClassID}/${table.get(id).SubclassID}`)).size, 1, `${g.rel}: one armour type`);
		const slots = rewardLines(g).map((line) => new Set(line.map((r) => slot(r.item))));
		assert.ok(slots.every((s) => s.size === 1), `${g.rel}: each line is one slot`);
		assert.deepEqual(slots.map((s) => [...s][0]), [1, 3, 5, 9, 10, 6, 7, 8], `${g.rel}: helm, shoulders, chest, bracers, gloves, belt, legs, boots`);
	}
});
