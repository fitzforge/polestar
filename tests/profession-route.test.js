'use strict';
// Profession guides built from a curated route (tools/lib/professions/routes/<profession>.json, route.js;
// docs/forge/professions.md, "Route files"): the facts are checked against the data, and every step of the
// committed guide is one action a first-timer can follow on its own. Each step answers four things without
// its tip: what (one action), where (a place the arrow can lead to, or any station with the nearest pinned),
// how many (a count where it applies) and done when (a goal that finishes it). Tips are one short line of why
// or a heads-up, never an instruction. The route rules: every band's recipe is learnable where it is crafted
// (a learn step before it, or known with the rank), each craft's materials come from a get step (or parts
// crafted) before it, tools before their first use, a station before its first need.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const skip = !fs.existsSync(path.join(DATA, 'professions.json')) && 'needs data/forever';
const { loadRoute, checkRoute, TIP_MAX, IMPERATIVE } = require('../tools/lib/professions/route');
const { INSTRUCTION } = require('../tools/lib/professions/tips');

// The guides a route builds: the crafting guide and the paired guide on top of it, and the gathering guides
// (routes/<profession>.json with `"kind": "gathering"`, gathering/steps.js).
const ROUTED = ['blacksmithing', 'mining-blacksmithing', 'alchemy', 'herbalism-alchemy', 'tailoring', 'leatherworking', 'skinning-leatherworking', 'skinning-cooking', 'tailoring-enchanting', 'enchanting', 'engineering', 'mining-engineering', 'first-aid', 'cooking', 'mining', 'herbalism', 'skinning', 'fishing', 'lockpicking'];
const slugOf = (name) => String(name).toLowerCase().replace(/[^a-z0-9]+/g, '-');
// The profession a routed guide levels by its route: the crafting one of a pair (its file name ends with it).
const profOf = (d, name) => Object.values(d.professions).find((p) => p && p.recipes && name.endsWith(slugOf(p.name)) && (p.kind !== 'secondary' || name === slugOf(p.name)));
const read = (name) => fs.readFileSync(path.join(ROOT, 'guides', 'forever', 'professions', `${name}.guide`), 'utf8');
const exists = (name) => fs.existsSync(path.join(ROOT, 'guides', 'forever', 'professions', `${name}.guide`));

// The guide's steps: { title, when: [...], tip, goals: [{ verb, rest }], line } (`label` names the step: no goal).
function stepsOf(text) {
	const out = [];
	let cur = null;
	text.split('\n').forEach((l, i) => {
		if (l.startsWith('step ')) {
			cur = { title: l.slice(5), when: [], tip: null, goals: [], areas: 0, line: i + 1 };
			out.push(cur);
		} else if (/^\S/.test(l)) cur = null;
		else if (cur && /^ {2}\S/.test(l)) {
			const [, verb, rest = ''] = /^ {2}(\S+)\s*(.*)$/.exec(l);
			if (verb === 'when') cur.when.push(rest);
			else if (verb === 'tip') cur.tip = rest;
			else if (verb === 'area' || verb === 'loop') cur.areas++;
			else if (verb !== 'zone' && verb !== 'only' && verb !== 'label') cur.goals.push({ verb, rest });
		}
	});
	return out;
}

let data = null;
const loadData = () => {
	if (!data) data = require('../tools/lib/professions/guide').draftData(DATA);
	return data;
};
// Every profession's recipe items (patterns, recipes, manuals); none without the data.
let items = null;
const recipeItems = () => {
	if (!items) items = new Set(skip ? [] : Object.values(loadData().professions).flatMap((p) => ((p && p.recipes) || []).map((r) => r.recipeItem).filter(Boolean)));
	return items;
};

// The feeder errands of the quest ranks (Triage, Clamlette Surprise; Nat Pagle for Fishing) are dropped in
// forever-db's corrections, from players' recordings: with them applied, the rank's steps go straight to the
// doctor or Dirge, with no capital trainer's errand first.
test('a quest rank whose feeder the corrections drop goes straight to the quest giver', { skip }, () => {
	const { loadCorrections } = require('../tools/lib/data/corrections');
	const { routeGuide } = require('../tools/lib/professions/route');
	const fixes = loadCorrections({ privateFile: false }).quests;
	for (const q of [6622, 6624, 6610, 6607]) assert.deepEqual((fixes[q] || {}).set && fixes[q].set.pre, [], `quest ${q}: its feeder is dropped`);
	const d = loadData();
	const quests = { ...d.quests };
	for (const [id, f] of Object.entries(fixes)) if (quests[id] && f.set && f.set.pre) quests[id] = { ...quests[id], pre: f.set.pre };
	const fixed = { ...d, quests };
	for (const [name, feeders] of [['First Aid', [6623, 6625]], ['Cooking', [6611, 6612]]]) {
		const text = routeGuide(name, fixed).text;
		for (const f of feeders) assert.doesNotMatch(text, new RegExp(`^ {2}(accept|turnin) ${f}\\b`, 'm'), `${name}: no step for feeder ${f}`);
	}
	assert.match(routeGuide('First Aid', fixed).text, /^ {2}accept 6624\b/m, 'First Aid still takes Triage');
});

// A tip fits one line of the window (TIP_MAX), says why rather than what to do, and never counts crafts (the craft
// row counts them live from the skill now, so a fixed "About 30 crafts." disagrees with it on screen).
test('tips are one short line, never an instruction, never a count of crafts', () => {
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) {
			if (!s.tip) continue;
			assert.ok(s.tip.length <= TIP_MAX, `${name}:${s.line} ${s.title}: a tip of ${s.tip.length} characters (at most ${TIP_MAX}): ${s.tip}`);
			assert.doesNotMatch(s.tip, IMPERATIVE, `${name}:${s.line} ${s.title}: the tip tells the player to do something; make it a step: ${s.tip}`);
			assert.doesNotMatch(s.tip, INSTRUCTION, `${name}:${s.line} ${s.title}: a sentence of the tip opens with an action; make it a step: ${s.tip}`);
			assert.doesNotMatch(s.tip, /\bAbout \d+ crafts\b/, `${name}:${s.line} ${s.title}: the row counts the crafts: ${s.tip}`);
		}
	}
});

// Herbs are gathered, as the window's own "Gather it" row says: every herb step and its tip say so, never "Pick".
test('herb steps say Gather, never Pick', () => {
	for (const name of ['herbalism', 'herbalism-alchemy'].filter(exists)) {
		const steps = stepsOf(read(name));
		assert.ok(steps.some((s) => /^Gather /.test(s.title)), `${name}: its herb steps start with Gather`);
		for (const s of steps) {
			assert.doesNotMatch(s.title, /^Pick /, `${name}:${s.line} ${s.title}`);
			if (s.tip) assert.doesNotMatch(s.tip, /^Pick /, `${name}:${s.line} ${s.tip}`);
		}
	}
});

// The gathering guides' and Camping's tips fit one line of the window (tips.js TIP_MAX: the window folds a longer one
// mid-word) and never count crafts (the craft row counts them live). Fishing's join once its rounds' rework lands.
test('gathering and Camping tips fit one line of the window', () => {
	const { TIP_MAX: LINE } = require('../tools/lib/professions/tips');
	for (const name of ['mining', 'herbalism', 'skinning', 'lockpicking', 'camping'].filter(exists)) {
		for (const s of stepsOf(read(name))) {
			if (!s.tip) continue;
			assert.ok(s.tip.length <= LINE, `${name}:${s.line} ${s.title}: a tip of ${s.tip.length} characters (at most ${LINE}): ${s.tip}`);
			assert.doesNotMatch(s.tip, /\bAbout \d+ crafts\b/, `${name}:${s.line} ${s.title}: ${s.tip}`);
			assert.doesNotMatch(s.tip, INSTRUCTION, `${name}:${s.line} ${s.title}: ${s.tip}`);
		}
	}
});

// A choice row's label is the action, with no parenthesis or colon; its one fact goes on the line under it (` -- `).
test('choice labels carry no parenthesis or colon', () => {
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) {
			for (const g of s.goals) {
				const label = /^(?:\S+ )*?"([^"]*)"[^"]*\beither\b/.exec(g.rest);
				if (label) assert.doesNotMatch(label[1], /[():]/, `${name}:${s.line} ${s.title}: "${label[1]}"`);
			}
		}
	}
});

// A step that holds on a condition and its opposite (a fork way kept for players who know Mithril Spurs, repeating
// its plans for those who don't) is never shown: dead weight, and a sign the way's gates are wrong.
test('no step holds on a condition and its opposite', () => {
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) assert.ok(!s.when.some((w) => s.when.includes(`!${w}`)), `${name}:${s.line} ${s.title}: ${s.when.join(', ')}`);
	}
});

// Every train step trains its rank (`train <Profession> <Rank>`, with `npc <id>` where one trainer is meant), Annora
// inside Uldaman too: a bare `train <npc>` row says only whom to see, never "Artisan Enchanting".
test('every train step names the profession and rank it trains', () => {
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) {
			for (const g of s.goals.filter((x) => x.verb === 'train')) assert.doesNotMatch(g.rest, /^\d+\b/, `${name}:${s.line} ${s.title}: train ${g.rest}`);
		}
	}
	const annora = stepsOf(read('enchanting')).flatMap((s) => s.goals).find((g) => g.verb === 'train' && g.rest.startsWith('Enchanting Artisan npc 11073'));
	assert.ok(annora, 'Annora trains Artisan Enchanting');
	assert.match(annora.rest, / -- .*group/, 'her heads-up rides on the goal line, shown whole');
});

// #4969 (Drasi): a rank from a book is a Buy step, then a Read step whose `train` is done once the rank is known. A
// `buy` is done only while the book is in the bags, so a character who knew the rank already was held at Buy for good.
// The Read step carries a label and each Buy step `when !done` of it (describe.js, bookRead): needs no reference data.
test('a rank book\'s Read step is labelled and its Buy step holds only while that step is not done (#4969)', () => {
	const { bookRead } = require('../tools/lib/professions/describe');
	assert.deepEqual(bookRead('Fishing', 'Expert'), { label: 'label read-expert-fishing', when: '!done read-expert-fishing' });
	// A label is letters, digits, `-` and `_` (docs/GUIDE_FORMAT.md): First Aid's space is a dash.
	assert.deepEqual(bookRead('First Aid', 'Expert'), { label: 'label read-expert-first-aid', when: '!done read-expert-first-aid' });
});

// The committed guides, once rebuilt from the generators: every Buy step of a book that a later Read step trains from
// holds on that step's label. Needs the data for which guides the rebuild wrote.
test('every Buy step of a rank\'s book holds only while its Read step is not done (#4969)', { skip }, () => {
	let books = 0;
	for (const name of ROUTED.filter(exists)) {
		const steps = stepsOf(read(name));
		const labels = new Map();
		read(name).split('\n').forEach((l, i) => {
			const m = /^ {2}label (\S+)$/.exec(l);
			if (m) labels.set(steps.filter((s) => s.line < i + 1).pop(), m[1]);
		});
		for (const s of steps) {
			const m = /^Read (.+)$/.exec(s.title);
			if (!m || !s.goals.some((g) => g.verb === 'train')) continue;
			const buys = steps.filter((b) => b.line < s.line && b.title.startsWith(`Buy ${m[1]}`));
			if (!buys.length) continue;
			books++;
			const label = labels.get(s);
			assert.ok(label, `${name}:${s.line} ${s.title}: no label`);
			for (const b of buys) assert.ok(b.when.includes(`!done ${label}`), `${name}:${b.line} ${b.title}: no \`when !done ${label}\``);
		}
	}
	assert.ok(books >= 3, `${books} rank books checked (Fishing, Cooking, First Aid)`);
});

// A rank with a level gate (Forever's data: Journeyman 10, Expert 20, Artisan 35 for the crafts) is trained in a step
// that carries the gate as a goal: the window says "Reach level 35" and the step holds, so a level-34 player is never
// sent to a trainer who refuses (Blacksmithing's Artisan step had only a tip). Ranks from a book keep the route's level.
test('every train step of a rank with a level gate carries it as a goal', { skip }, () => {
	const profs = Object.values(loadData().professions).filter(Boolean);
	let gated = 0;
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) {
			for (const g of s.goals.filter((x) => x.verb === 'train')) {
				const m = /^(.+?) (Journeyman|Expert|Artisan)\b/.exec(g.rest);
				const rank = m && ((profs.find((p) => p.name === m[1]) || {}).ranks || []).find((r) => r.name === m[2]);
				if (!rank || rank.book || !(rank.minLevel > 1)) continue;
				gated++;
				const lv = s.goals.find((x) => x.verb === 'level');
				assert.ok(lv && Number(lv.rest) >= rank.minLevel, `${name}:${s.line} ${s.title}: its rank needs level ${rank.minLevel}`);
			}
		}
	}
	assert.ok(gated >= 20, `${gated} gated train steps checked`);
});

// A rank with a level gate in Forever's data (Fishing: Journeyman 10, Expert 20, Artisan 35; the other gathering skills
// have none) is trained in a step that carries the gate as a goal: the window says "Reach level 10" and the step
// holds, so no one is sent to a trainer who refuses. Pick Lock's step carries its class level too.
test('every gathering train step of a rank with a level gate carries it as a goal', { skip }, () => {
	const profs = Object.values(loadData().professions).filter(Boolean);
	let gated = 0;
	for (const name of ['mining', 'herbalism', 'skinning', 'fishing', 'lockpicking'].filter(exists)) {
		for (const s of stepsOf(read(name))) {
			for (const g of s.goals.filter((x) => x.verb === 'train')) {
				const m = /^(.+?) (Journeyman|Expert|Artisan)\b/.exec(g.rest);
				const rank = m && ((profs.find((p) => p.name === m[1]) || {}).ranks || []).find((r) => r.name === m[2]);
				const need = rank ? rank.minLevel : g.rest === 'class' && name === 'lockpicking' ? 16 : 0;
				if (!(need > 1)) continue;
				gated++;
				const lv = s.goals.find((x) => x.verb === 'level');
				assert.ok(lv && Number(lv.rest) >= need, `${name}:${s.line} ${s.title}: needs level ${need}`);
			}
		}
	}
	assert.ok(gated >= 3, `${gated} gated train steps checked`);
});

test('every step says what, where, how many and when it is done, on its own', () => {
	// Goals that lead somewhere (the arrow): a smart target, a place, a loop or farm, a trainer list.
	// A specialisation's row leads to its giver (`spec … npc`).
	const placed = (g) => /^(train|buy|auction|turnin|accept|complete|vendor|spec)$/.test(g.verb) || (g.verb === 'learn') || (g.verb === 'goto') || (g.verb === 'collect' && /\b(gather|nearest)\b|@/.test(g.rest)) || (g.verb === 'skill');
	// Goals that may sit anywhere: a craft (its station step comes before when it needs one), a level, a task,
	// a skill, and what is done on the spot (equip the pole, put a lure on it, turn tracking on, pick a way of the
	// guide's choice).
	// A recipe item used from the bags ("Use Recipe: X") needs no place: the buy step before it led to the seller.
	const anywhere = (g) => /^(craft|level|task|skill|equip|use|cast|way)$/.test(g.verb);
	// A craft until a skill says its count in the title ("Craft 30 Rough Sharpening Stones until 25", "Cook 55 Brilliant
	// Smallfish until 50").
	const counted = (g, s) => (g.verb === 'craft' && /\buntil \d+/.test(g.rest) ? /^(Craft|Cook) \d+ /.test(s.title) : !/^(buy|auction|collect|craft)$/.test(g.verb) || /\bx\d+\b/.test(g.rest));
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) {
			const at = `${name}:${s.line} ${s.title}`;
			const goals = s.goals.filter((g) => g.verb !== 'note');
			assert.ok(goals.length, `${at}: no goal (what is done?)`);
			assert.ok(goals.some((g) => !/\boptional\b/.test(g.rest)), `${at}: only optional goals (nothing finishes the step)`);
			// A collect with the step's `area` lines is placed: the areas are where the arrow leads (Nat Pagle's fish,
			// caught at the waters of their fishing location).
			assert.ok(goals.every((g) => placed(g) || anywhere(g) || (g.verb === 'collect' && s.areas > 0)), `${at}: a goal with no place: ${goals.map((g) => g.verb).join(', ')}`);
			assert.ok(goals.every((g) => counted(g, s)), `${at}: a material or craft without a count`);
			// One action: the goals of a step are one verb (a get's ways are its choice rows: collect, a vendor and
			// the Auction House). An `either` task or kit beside the action is its other way out ("No green items left
			// to break", a Basic Campfire Kit beside the cooking fires), not a second action. A skill step's gotos are
			// where the skill is earned (Lockpicking's boxes), not a second action, nor is a rank's level gate beside
			// its train goal, nor a fishing step's lure row (`use <lure> optional lure`, shown only at its waters), nor
			// a counted craft's skill (a kept craft of a material also got waits for its band's skill too, #5401).
			const main = goals.filter((g) => !(/^(task|use)$/.test(g.verb) && /\beither\b/.test(g.rest)) && !(g.verb === 'use' && /\blure\b/.test(g.rest)) && !(g.verb === 'skill' && goals.some((x) => x.verb === 'craft' && /\bx\d+\b/.test(x.rest))));
			const verbs = new Set((main.length ? main : goals).map((g) => (g.verb === 'auction' || g.verb === 'collect' || g.verb === 'task' ? 'get' : g.verb === 'buy' && goals.some((x) => x.verb === 'collect' || x.verb === 'auction') ? 'get' : g.verb === 'goto' && goals.some((x) => x.verb === 'skill') ? 'skill' : g.verb === 'level' && goals.some((x) => x.verb === 'train') ? 'train' : g.verb)));
			assert.ok(verbs.size === 1, `${at}: more than one action (${[...verbs].join(', ')})`);
		}
	}
});

test('the route rules: recipe learnable, materials got, tools and stations before their first need', { skip }, () => {
	const d = loadData();
	for (const name of ROUTED.filter(exists)) {
		const steps = stepsOf(read(name));
		const prof = profOf(d, name);
		if (!prof || name === 'fishing') continue; // Fishing crafts nothing
		const recipes = new Map(prof.recipes.map((r) => [r.spell, r]));
		const known = new Set(prof.recipes.filter((r) => Number(r.learnedAt) <= 1 && !r.cost && r.source === 'trainer').map((r) => r.spell));
		const got = new Set();
		const tools = new Set();
		let station = null;
		// A specialisation's recipes its quests teach (`make … learn quest`): known from the hand-in of a quest whose
		// reward is a spell (Trenton Lighthammer's three teach the Ornate Mithril Helm, Boots and Breastplate).
		const route = loadRoute(prof.name);
		const byQuest = new Set(((route && route.specs) || []).flatMap((b) => b.options.flatMap((o) => o.steps.filter((e) => e.learn === 'quest').map((e) => e.make))));
		for (const s of steps) {
			const at = `${name}:${s.line} ${s.title}`;
			for (const g of s.goals) {
				const id = Number(g.rest.split(' ')[0]);
				if (g.verb === 'learn') known.add(id);
				// A recipe item used from the bags ("Use Recipe: Brilliant Smallfish") teaches its recipe.
				if (g.verb === 'use') for (const r of prof.recipes) if (r.recipeItem === id) known.add(r.spell);
				if (g.verb === 'turnin' && d.quests[id] && d.quests[id].rewardSpell) for (const sp of byQuest) known.add(sp);
				if (g.verb === 'collect' || g.verb === 'auction' || g.verb === 'buy') {
					got.add(id);
					tools.add(id);
				}
				if (g.verb === 'goto' && / nearest\b/.test(g.rest)) station = /"([^"]+)"/.exec(g.rest)[1];
				if (g.verb === 'craft') {
					const r = recipes.get(id);
					if (!r) {
						// The other profession of a pair: what it makes is got (Mining's smelts make the bars).
						const other = Object.values(d.professions).flatMap((p) => (p && p.recipes) || []).find((x) => x.spell === id);
						if (other && other.item) got.add(other.item);
						continue;
					}
					assert.ok(known.has(id), `${at}: crafts ${r.name} before any step learns it`);
					for (const rg of r.reagents) {
						const part = prof.recipes.some((x) => x.item === rg.item);
						assert.ok(got.has(rg.item) || part, `${at}: ${r.name} needs item ${rg.item}, which no step before it gets`);
					}
					for (const t of r.tools || []) assert.ok(tools.has(t), `${at}: ${r.name} needs tool ${t}, bought or crafted by no step before it`);
					if (r.focus) assert.equal(station, r.focus, `${at}: ${r.name} needs ${r.focus}; the step before it goes to ${station || 'none'}`);
					tools.add(r.item); // a tool the profession crafts itself (Arclight Spanner, runed rods)
				}
			}
			if (s.goals.some((g) => g.verb !== 'craft' && g.verb !== 'goto')) station = s.goals.some((g) => g.verb === 'goto') ? station : null;
		}
	}
});

// A part kept from an earlier section (Cured Light Hides from 30-40 for the Embossed Leather Pants at 70) is made
// again before the craft that uses it, for a player whose bags no longer hold enough of it: sold, used, its steps
// skipped, or the guide loaded past that section. Those steps hold only while the bags are short (#4930).
test('a part kept from an earlier section is made again first when the bags are short of it (#4930)', { skip }, () => {
	const { routeGuide } = require('../tools/lib/professions/route');
	const d = loadData();
	let seen = 0;
	for (const P of ['Leatherworking', 'Blacksmithing', 'Engineering', 'Tailoring', 'Alchemy']) {
		const prof = Object.values(d.professions).find((p) => p && p.name === P);
		const route = loadRoute(P);
		const recipes = new Map(prof.recipes.map((r) => [r.spell, r]));
		const makerOf = (item) => prof.recipes.find((r) => r.item === item);
		const text = routeGuide(P, d).text;
		const heads = text.split('\n').flatMap((l, i) => (/^section /.test(l) ? [i + 1] : []));
		const secOf = (line) => heads.filter((h) => h < line).length;
		const steps = stepsOf(text);
		const madeIn = new Map(); // part -> section of its unconditional craft
		for (const s of steps) {
			const sec = secOf(s.line);
			const since = steps.filter((x) => x.line < s.line && secOf(x.line) === sec);
			for (const g of s.goals) {
				if (g.verb !== 'craft') continue;
				const r = recipes.get(Number(g.rest.split(' ')[0]));
				if (!r) continue;
				if (!s.when.some((w) => /^!has /.test(w))) {
					for (const rg of r.reagents) {
						const m = makerOf(rg.item);
						if (!m || route.materials[rg.item] || !madeIn.has(rg.item) || madeIn.get(rg.item) === sec) continue;
						const again = since.find((x) => x.goals.some((y) => y.verb === 'craft' && Number(y.rest.split(' ')[0]) === m.spell) && x.when.some((w) => w.startsWith(`!has ${rg.item} x`)));
						assert.ok(again, `${P}:${s.line} ${s.title}: uses ${rg.item} made in an earlier section, with no step before it making them again when the bags are short`);
						seen++;
					}
					if (r.item) madeIn.set(r.item, sec);
				}
			}
		}
	}
	assert.ok(seen > 0, 'the routes keep parts across sections');
});

test('a trainer visit learns every recipe of the rank the skill already allows: no second trip', { skip }, () => {
	const d = loadData();
	for (const name of ROUTED.filter(exists)) {
		const prof = profOf(d, name);
		if (!prof || name === 'fishing' || name === 'lockpicking') continue; // Fishing and Lockpicking learn no trainer recipes
		const recipes = new Map(prof.recipes.map((r) => [r.spell, r]));
		let skill = 1;
		const visits = []; // trainer visits outside fork ways: { npcs, skill }
		for (const s of stepsOf(read(name))) {
			for (const g of s.goals) {
				const until = /\buntil (\d+)/.exec(g.rest);
				if (g.verb === 'craft' && until && recipes.has(Number(g.rest.split(' ')[0]))) skill = Math.max(skill, Number(until[1]));
				const m = /^(\d+) npc ([\d,]+)/.exec(g.rest);
				// A repeat of an earlier learn (for a player who loads the guide past it) is no trip: done at once.
				if (g.verb !== 'learn' || !m || s.when.length || /^Taught at /.test(s.tip || '')) continue;
				const r = recipes.get(Number(m[1]));
				if (!r) continue;
				const early = visits.find((v) => v.npcs === m[2] && v.skill >= Number(r.learnedAt) && v.skill < skill);
				assert.ok(!early, `${name}:${s.line} ${s.title}: learnable (from ${r.learnedAt}) on the visit at skill ${early && early.skill}; a second trip`);
				visits.push({ npcs: m[2], skill });
			}
		}
	}
});

test('fork ways tell plans apart, and the boots-only Radiant way reaches 300', { skip }, () => {
	const steps = stepsOf(read('blacksmithing'));
	const boots = steps.filter((s) => s.when.includes('knows 16656') && s.when.includes('!has 12713') && s.when.includes('!knows 16725'));
	assert.ok(boots.some((s) => s.goals.some((g) => g.verb === 'craft' && /until 300/.test(g.rest))), 'a player with only Plans: Radiant Boots has a way to 300');
	assert.equal(steps.filter((s) => /^Buy Plans: Radiant Boots/.test(s.title)).length, 1, 'plans two ways share are bought once');
});

test('the route format: vendor recipes, crafted tools, camp stations, ranks from a book or quest, a dungeon trainer', { skip }, () => {
	const d = loadData();
	const prof = d.professions[164];
	const base = loadRoute('Blacksmithing');
	const copy = () => JSON.parse(JSON.stringify(base));
	// A recipe from an item: its vendors, a quest or fork plans, else the build stops.
	const noVendor = copy();
	noVendor.sections[3].route[1].quests = [];
	assert.throws(() => checkRoute(noVendor, prof, d), /Imperial Plate Bracers: taught by item 12690; list its vendors in `recipes`/);
	// A tool must be listed: bought on the first visit or crafted.
	const noTool = copy();
	noTool.tools = [];
	assert.throws(() => checkRoute(noTool, prof, d), /needs tool 5956, which `tools` does not list/);
	const badTool = copy();
	badTool.tools.push({ item: 6219, at: 'craft' });
	assert.throws(() => checkRoute(badTool, prof, d), /tool 6219: no Blacksmithing recipe makes it/);
	// A camp-only station is never a route's.
	const tailor = d.professions[197];
	const loom = { profession: 'Tailoring', tools: [], materials: { 14048: ['auction'], 14343: ['auction'], 7080: ['auction'], 14341: ['vendor'] }, sections: [{ rank: 'Artisan', from: 285, to: 300, level: 35, teachers: { Alliance: [], Horde: [] }, route: [{ from: 285, to: 290, recipe: 1297123, count: 1, mats: { 14048: 4, 14343: 1, 7080: 3, 14341: 6 } }] }], recipes: {} };
	assert.throws(() => checkRoute(loom, tailor, d), /needs a Loom, which only a camp has/);
	// A rank from a book or a quest, and a rank only a dungeon trainer teaches.
	const fa = d.professions[129];
	const book = { profession: 'First Aid', tools: [], materials: {}, sections: [{ rank: 'Expert', from: 150, to: 225, level: 1, by: { book: 16084, vendors: { Alliance: [2805], Horde: [13476] } }, teachers: { Alliance: [], Horde: [] }, route: [] }] };
	checkRoute(book, fa, d);
	book.sections[0].by.book = 16083;
	assert.throws(() => checkRoute(book, fa, d), /the data has no book 16083 for this rank/);
	const ench = d.professions[333];
	const inside = { profession: 'Enchanting', tools: [], materials: {}, sections: [{ rank: 'Expert', from: 150, to: 225, level: 20, dungeon: true, teachers: { Alliance: [], Horde: [] }, route: [] }] };
	assert.throws(() => checkRoute(inside, ench, d), /`dungeon`, but no trainer of the rank stands inside a dungeon/);
});

test('a route whose counts the data does not bear out fails the build, naming the band', { skip }, () => {
	const d = loadData();
	const route = JSON.parse(JSON.stringify(loadRoute('Blacksmithing')));
	route.sections[0].route[0].mats['2835'] = 31;
	const prof = d.professions[164];
	assert.throws(() => checkRoute(route, prof, d), /1-25 Rough Sharpening Stone: 30 crafts take 30 of item 2835, the route says 31/);
	const wrong = JSON.parse(JSON.stringify(loadRoute('Blacksmithing')));
	wrong.sections[1].teachers.Alliance.push(3355);
	assert.throws(() => checkRoute(wrong, prof, d), /Saru Steelfury does not serve the Alliance/);
});

// #5199: the engine passes a section once the skill is past its end, so vendor goods bought only up front
// (Leaded Vials and Maple Seeds under Enchanting 150-151 for the Minor Mana Oils of 151-165) were never asked of a
// player already past that section. The list's goods are still bought up front, and each later group's section buys
// its own again only while the bags hold fewer (`when !has`). Synthetic data: no data/forever.
test('vendor goods are bought up front, and again in a later section only for a player without them (#5199)', () => {
	const { routeGuide } = require('../tools/lib/professions/route');
	const npc = (name, faction) => ({ name, faction, spawns: { 1453: [[50, 50]] } });
	const data = {
		npcs: { 10: npc('Trainer A', 'A'), 11: npc('Trainer H', 'H'), 20: npc('Vendor', 'AH') },
		items: { 3001: { name: 'Vial', vendors: [20] }, 3002: { name: 'Dust A' }, 3003: { name: 'Dust B' } },
		quests: {},
		professions: {
			333: {
				name: 'Enchanting',
				trainers: { Alliance: [10], Horde: [11] },
				ranks: [{ name: 'Apprentice', trainers: { Alliance: [10], Horde: [11] } }],
				materials: {},
				recipes: [
					{ spell: 1001, name: 'Enchant One', item: 0, reagents: [{ item: 3003, count: 1 }], learnedAt: 1, source: 'trainer', cost: 10 },
					{ spell: 1002, name: 'Oil Two', item: 2002, reagents: [{ item: 3001, count: 1 }, { item: 3002, count: 1 }], learnedAt: 20, source: 'trainer', cost: 10 },
					{ spell: 1003, name: 'Oil Three', item: 2003, reagents: [{ item: 3001, count: 1 }, { item: 3003, count: 1 }], learnedAt: 50, source: 'trainer', cost: 10 },
				],
			},
		},
	};
	const route = {
		profession: 'Enchanting',
		tools: [],
		materials: { 3001: ['vendor'], 3002: ['auction'], 3003: ['auction'] },
		sections: [{ rank: 'Apprentice', from: 1, to: 70, level: 1, teachers: { Alliance: [10], Horde: [11] }, route: [
			{ from: 1, to: 20, recipe: 1001, count: 20, mats: { 3003: 20 } },
			{ from: 20, to: 50, recipe: 1002, count: 30, mats: { 3001: 30, 3002: 30 } },
			{ from: 50, to: 70, recipe: 1003, count: 10, mats: { 3001: 10, 3003: 10 } },
		] }],
	};
	const text = routeGuide('Enchanting', data, { route }).text;
	const sectionOf = (re) => {
		let sec = null;
		for (const l of text.split('\n')) {
			if (l.startsWith('section ')) sec = l.slice(8);
			else if (re.test(l)) return sec;
		}
		return undefined;
	};
	// The rank's 40 vials up front; each oil's section again for its own, only without them.
	const buys = [];
	let sec = null;
	let when = null;
	for (const l of text.split('\n')) {
		if (l.startsWith('section ')) sec = l.slice(8);
		if (l.startsWith('step ')) when = null;
		const w = /^ {2}when (.*)$/.exec(l);
		if (w) when = w[1];
		const m = /^ {2}buy 3001 x(\d+) nearest$/.exec(l);
		if (m) buys.push([sec, Number(m[1]), when]);
	}
	assert.deepEqual(buys, [
		['Enchanting 1-20', 40, null],
		['Enchanting 20-50', 30, '!has 3001 x30'],
		['Enchanting 50-70', 10, '!has 3001 x10'],
	], "the vials up front, then each oil's section only for a player without them");
	assert.equal(sectionOf(/^ {2}craft 1002 until 50$/), 'Enchanting 20-50');
	assert.equal(sectionOf(/^ {2}craft 1003 until 70$/), 'Enchanting 50-70');
});

test('a gathering route that trains a rank before its skill, or goes past the cap, fails the build', { skip }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const { SPECS } = require('../tools/lib/professions/gathering/specs');
	const { renderRoute } = require('../tools/lib/professions/gathering/steps');
	const ctx = context(DATA);
	const prof = SPECS.find((p) => p.file === 'fishing');
	const early = JSON.parse(JSON.stringify(loadRoute('fishing')));
	early.sections[0].steps.unshift({ train: 'Journeyman' });
	assert.throws(() => renderRoute(ctx, prof, early), /Journeyman needs skill 50; the route is at 1/);
	const past = JSON.parse(JSON.stringify(loadRoute('fishing')));
	past.sections[1].steps = past.sections[1].steps.filter((e) => !e.train);
	assert.throws(() => renderRoute(ctx, prof, past), /150 is past the Apprentice cap \(75\)/);
	const long = JSON.parse(JSON.stringify(loadRoute('fishing')));
	long.sections[0].steps[1].tip = 'Buy it from the vendor.';
	assert.throws(() => renderRoute(ctx, prof, long), /a tip that tells the player to do something/);
});

// #4504: Forever makes some of the curated kinds humanoids or demons with no skinning loot (the owlbeasts of the
// Hinterlands and Winterspring, the Redridge Thrashers): a Skinning loop never leads to a creature a player
// cannot skin (skinnable.json: type Beast, or skinning loot in the world database).
test('no skinning loop targets a creature that cannot be skinned (#4504)', { skip }, () => {
	const { context } = require('../tools/lib/professions/gathering/common');
	const S = require('../tools/lib/professions/gathering/skinning');
	const ctx = context(DATA);
	const can = S.skinnable();
	for (const owl of [2927, 2928, 2929]) assert.ok(!can.has(owl), `owlbeast ${owl} is no beast and has no skinning loot on Forever`);
	const route = loadRoute('skinning');
	// The zone lists are creature ids (#4557), every one skinnable; a route's own beasts (`mobs`, by name) pick from them.
	const bad = [];
	for (const [map, ids] of Object.entries(S.BEASTS)) for (const id of ids) if (!can.has(id)) bad.push(`${map} ${id}`);
	const lists = Object.keys(S.BEASTS).map((map) => [Number(map), null]);
	for (const sec of route.sections) for (const e of sec.steps) for (const [zone, names] of Object.entries(e.mobs || {})) {
		const map = Object.keys(ctx.data.zones).find((z) => (ctx.data.zone(Number(z)) || {}).name === zone);
		lists.push([Number(map), names]);
	}
	for (const [map, names] of lists) for (const p of S.SKINNING_POINTS(ctx, map, 1, 300, names)) if (!can.has(p.id)) bad.push(`${map} ${p.name} (${p.id})`);
	assert.deepEqual([...new Set(bad)], []);
	const owlsOut = S.SKINNING_POINTS(ctx, 1425, 1, 300, ['Vicious Owlbeast', 'Primitive Owlbeast', 'Savage Owlbeast']);
	assert.deepEqual(owlsOut, [], 'the Hinterlands owlbeasts give no skinning point');
});

test('count rows use the plural: Empty Vials, Motes of Magic, Bronze Bars; mass nouns, herbs and ore stay', () => {
	const D = require('../tools/lib/professions/describe');
	const cases = [
		[54, 'Empty Vial', false, '54 Empty Vials'],
		[19, 'Mote of Magic', false, '19 Motes of Magic'],
		[91, 'Bronze Bar', false, '91 Bronze Bars'],
		[10, 'Light Hide', false, '10 Light Hides'],
		[88, 'Heart of Fire', false, '88 Hearts of Fire'],
		[20, 'Star Ruby', false, '20 Star Rubies'],
		[1, 'Copper Rod', false, '1 Copper Rod'],
		[60, 'Linen Cloth', false, '60 Linen Cloth'],
		[105, 'Ruined Leather Scraps', false, '105 Ruined Leather Scraps'],
		[28, 'Coarse Thread', false, '28 Coarse Thread'],
		[50, 'Strange Dust', false, '50 Strange Dust'],
		[198, 'Rough Stone', false, '198 Rough Stone'],
		[47, 'Stonescale Eel', false, '47 Stonescale Eel'],
		[9, 'Silverleaf', true, '9 Silverleaf'],
		[25, "Khadgar's Whisker", true, "25 Khadgar's Whisker"],
	];
	for (const [n, name, mass, want] of cases) assert.equal(D.items(n, name, mass), want);
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) assert.doesNotMatch(s.title, /^(Buy|Get) (?!1 )\d+ (Empty Vial|Leaded Vial|Crystal Vial|Mote of Magic|\S+ Bar)$/, `${name}:${s.line} ${s.title}: the count's plural`);
	}
});

test('what to keep is in the craft\'s row ("· keep them for the belts"), never a tip; kept crafts finish on their count', () => {
	for (const name of ROUTED.filter(exists)) {
		for (const s of stepsOf(read(name))) {
			assert.doesNotMatch(s.tip || '', /\bkeep\b/i, `${name}:${s.line} ${s.title}: a keep instruction belongs in the row`);
			if (/ · keep /.test(s.title)) assert.ok(s.goals.some((g) => g.verb === 'craft' && /^\d+ x\d+$/.test(g.rest)), `${name}:${s.line} ${s.title}: a kept craft is done on its count`);
		}
	}
	assert.ok(stepsOf(read('tailoring')).some((s) => s.title === 'Craft 30 Bolts of Linen Cloth · keep them for the belts'));
});

test('#5740: kept Mageweave bolts wait for the skill needed to learn Crimson Silk Vest', () => {
	const { routeGuide } = require('../tools/lib/professions/route');
	const expert = loadRoute('Tailoring').sections.find((s) => s.rank === 'Expert');
	const band = expert.route.find((b) => b.recipe === 3865);
	const trainers = { Alliance: [1346], Horde: [4576] };
	const recipe = { spell: 3865, name: 'Bolt of Mageweave', item: 4339, reagents: [{ item: 4338, count: 5 }], source: 'trainer', learnedAt: 140 };
	const profession = { name: 'Tailoring', trainers, ranks: [{ name: 'Expert', trainers }], recipes: [recipe], materials: {} };
	const data = { professions: { 197: profession }, npcs: { 1346: { name: 'Georgio Bolero' }, 4576: { name: 'Josef Gregorian' } }, items: { 4338: { name: 'Mageweave Cloth' } } };
	const route = { profession: 'Tailoring', materials: { 4338: ['auction'] }, sections: [{ ...expert, to: 150, route: [band] }] };
	const steps = stepsOf(routeGuide('Tailoring', data, { route }).text);
	const bolts = steps.find((s) => s.goals.some((g) => g.verb === 'craft' && g.rest === '3865 x23'));
	assert.ok(bolts);
	assert.ok(bolts.goals.some((g) => g.verb === 'skill' && g.rest === 'Tailoring 150'));
});

// #5401 (Megabite): "Craft 35 Light Leather · keep it for the gloves" was done by its count alone, so 35 Light
// Leather bought ahead from the shopping list (or skinned) passed it at skill 1. A kept craft whose product the
// route also gets carries its band's skill as a goal too, and waits for the skill-ups.
test('#5401: a kept craft of a material the route also gets waits for its band\'s skill too', () => {
	for (const name of ['leatherworking', 'skinning-leatherworking'].filter(exists)) {
		const steps = stepsOf(read(name));
		const light = steps.find((s) => /^Craft 35 Light Leather · keep /.test(s.title));
		assert.ok(light, `${name}: the kept Light Leather craft`);
		assert.ok(light.goals.some((g) => g.verb === 'craft' && g.rest === '2881 x35'), `${name}: still counted`);
		assert.ok(light.goals.some((g) => g.verb === 'skill' && g.rest === 'Leatherworking 30'), `${name}:${light.line}: waits for Leatherworking 30`);
		const heavy = steps.find((s) => /^Craft 8 Heavy Leather · keep /.test(s.title));
		assert.ok(heavy.goals.some((g) => g.verb === 'skill' && g.rest === 'Leatherworking 130'), `${name}:${heavy.line}: waits for Leatherworking 130`);
	}
});

// #5401 (willsarg): the other way round, "Get 25 Light Leather" counted 25 in the bags, so the 35 kept from the
// craft met it before any was got. A get whose material earlier crafts left in the bags counts the bags' total.
test('#5401: a get of a material the bags already hold from kept crafts counts those too', () => {
	for (const name of ['leatherworking', 'skinning-leatherworking'].filter(exists)) {
		const get = stepsOf(read(name)).find((s) => /^(Get|Skin beasts for) 25 Light Leather$/.test(s.title));
		assert.ok(get, `${name}: the get of 25 Light Leather`);
		const counts = get.goals.filter((g) => /^(collect|auction) 2318 /.test(`${g.verb} ${g.rest}`)).map((g) => /\bx(\d+)\b/.exec(g.rest)[1]);
		assert.ok(counts.length && counts.every((n) => n === '60'), `${name}:${get.line}: the 35 kept and the 25 got (${counts})`);
	}
});

test('pair gathering rows name what is gathered: the herbs, ore or beasts of the loops', () => {
	const rows = (name) => stepsOf(read(name)).map((s) => s.title);
	const herb = rows('herbalism-alchemy').filter((t) => /^Gather .* until Herbalism \d+$/.test(t));
	assert.ok(herb.length && herb.every((t) => !/^Gather until/.test(t)), 'Herbalism rows name the herbs');
	const skin = rows('skinning-leatherworking');
	assert.ok(skin.filter((t) => / until Skinning \d+$/.test(t)).every((t) => /^Skin beasts of level \d+-\d+ until Skinning \d+$/.test(t)), 'Skinning rows give the beasts\' levels');
	assert.ok(skin.some((t) => /^Skin beasts for \d+ Ruined Leather Scraps$/.test(t)), 'Skin beasts for N Ruined Leather Scraps');
});

// Fitz's in-game test (Mining, 'Get 140 Copper Ore' offered the Auction House and put the ore on the Shopping list):
// a gathering guide never offers to buy what its own profession gathers, nor does a paired guide for what its
// gathering profession gathers: those are gathered (`collect … gather` with areas, Fishing's loops), with no `auction` goal, so the
// get step offers no choice for them and the Shopping list holds only what is really bought. A crafting-only
// guide still offers the Auction House beside the gathering.
test('gathering and paired guides never offer to buy what their gathering profession gathers; crafting guides still do', () => {
	const GATHERS = { mining: 'Mining', herbalism: 'Herbalism', skinning: 'Skinning', fishing: 'Fishing', 'mining-blacksmithing': 'Mining', 'mining-engineering': 'Mining', 'herbalism-alchemy': 'Herbalism', 'skinning-leatherworking': 'Skinning', 'skinning-cooking': 'Skinning', 'fishing-cooking': 'Fishing' };
	for (const [name, prof] of Object.entries(GATHERS).filter(([n]) => exists(n))) {
		const text = read(name);
		// Gathered: what a step gathers in its areas or loops (a rare find with none, Silver Ore, stays a buy).
		const gathered = new Set();
		for (const block of text.split('\nstep ').filter((b) => /\n {2}(?:loop|area) /.test(b))) for (const m of block.matchAll(new RegExp(`^ {2}collect (\\d+) x\\d+.* gather ${prof}\\b`, 'gm'))) gathered.add(m[1]);
		const bought = [...text.matchAll(/^ {2}auction (\d+) /gm)].map((m) => m[1]).filter((id) => gathered.has(id));
		assert.deepEqual([...new Set(bought)], [], `${name}: ${prof} gathers these, yet the guide offers to buy them (the Shopping list would list them)`);
	}
	// The single gathering guides' own steps carry no buy row at all for what they gather.
	for (const name of ['mining', 'herbalism', 'skinning', 'fishing'].filter(exists)) {
		for (const s of stepsOf(read(name))) {
			if (!s.goals.some((g) => g.verb === 'collect' && /\bgather\b/.test(g.rest))) continue;
			assert.ok(!s.goals.some((g) => g.verb === 'auction' || g.verb === 'buy'), `${name}:${s.line} ${s.title}: a gather step with a buy row`);
		}
	}
	const smith = read('blacksmithing');
	assert.match(smith, /^ {2}collect 2835 x\d+ gather Mining 1\n(?: {2}area [^\n]+\n)+ {2}auction 2835 x\d+$/m, 'Blacksmithing still offers Rough Stone at the Auction House');
});

// Fitz's in-game test (Mining, 'Cast Find Minerals'): a row that has the player cast a spell says where the spell
// is: profession spells in the Professions tab (K), Pick Lock in the Spellbook (P). Every profession guide, the
// paired ones included.
test('every spell cast says where the spell is (Professions tab, or Spellbook for a class spell); craft rows do not', () => {
	const { spellWhere, PROFESSIONS_TAB, SPELLBOOK } = require('../tools/lib/professions/describe');
	const dir = path.join(ROOT, 'guides', 'forever', 'professions');
	let seen = 0;
	for (const file of fs.readdirSync(dir).filter((f) => f.endsWith('.guide'))) {
		const lines = fs.readFileSync(path.join(dir, file), 'utf8').split('\n');
		lines.forEach((l, i) => {
			if (!l.startsWith('step ')) return;
			const goals = [];
			for (let j = i + 1; j < lines.length && /^ {2}\S/.test(lines[j]); j++) goals.push(lines[j]);
			const title = l.slice(5);
			const where = spellWhere(title.split(' · ')[0], goals);
			if (!where) return;
			seen++;
			assert.ok(title.includes(where), `${file}:${i + 1} ${title}: the row does not say where the spell is (${where})`);
		});
	}
	assert.ok(seen > 20, `spell steps found (${seen})`);
	// Craft rows carry no where: the guide window gives them an "Open <profession>" button.
	for (const file of fs.readdirSync(dir).filter((f) => f.endsWith('.guide'))) {
		for (const s of stepsOf(fs.readFileSync(path.join(dir, file), 'utf8'))) {
			if (s.goals.some((g) => g.verb === 'craft') && !/^Smelt /.test(s.title)) assert.ok(!s.title.includes(PROFESSIONS_TAB), `${file}:${s.line} ${s.title}: a craft row with the Professions tab suffix`);
		}
	}
	assert.match(read('mining'), new RegExp(`^step Turn on Find Minerals · ${PROFESSIONS_TAB.replace(/[()]/g, '\\$&')}$`, 'm'));
	if (exists('lockpicking')) assert.ok(read('lockpicking').includes(`· Pick Lock: ${SPELLBOOK}`));
});

// Specialisations (route files' `specs`; docs/forge/professions.md, "Specialisations"): Fitz asked for a proper "Pick one
// way" step and each specialisation's quests as single-action steps, for both factions.
const SPEC_GUIDES = [
	['blacksmithing', 'Blacksmithing'], ['mining-blacksmithing', 'Blacksmithing'],
	['engineering', 'Engineering'], ['mining-engineering', 'Engineering'],
	['leatherworking', 'Leatherworking'], ['skinning-leatherworking', 'Leatherworking'],
];
// Steps with their `only` side and every line kept: { title, when, only, lines }.
const specSteps = (text) => {
	const out = [];
	let cur = null;
	for (const l of text.split('\n')) {
		if (l.startsWith('step ')) out.push((cur = { title: l.slice(5), when: [], only: null, lines: [] }));
		else if (/^\S/.test(l)) cur = null;
		else if (cur && /^ {2}when /.test(l)) cur.when.push(l.slice(7));
		else if (cur && /^ {2}only /.test(l)) cur.only = l.slice(7);
		else if (cur && /^ {2}\S/.test(l)) cur.lines.push(l.slice(2));
	}
	return out;
};
const SIDES = ['Alliance', 'Horde'];

test('specialisations: one choice step where the route first reaches it, a row per option and side, Not now, the note once', { skip }, () => {
	for (const [name, prof] of SPEC_GUIDES) {
		const route = loadRoute(prof);
		const steps = specSteps(read(name));
		for (const b of route.specs) {
			const at = steps.map((s, i) => [s, i]).filter(([s]) => s.title === b.title);
			assert.equal(at.length, 1, `${name}: one "${b.title}" step`);
			const [choice, i] = at[0];
			for (const o of b.options) {
				assert.ok(choice.when.includes(`!knows ${o.spell}`), `${name}: a character who knows ${o.spell} never sees the choice`);
				for (const side of SIDES) assert.ok(choice.lines.includes(`spec ${o.spell} npc ${o.npc[side]} only ${side} either -- ${o.gives}`), `${name}: ${o.spell}'s ${side} row`);
			}
			assert.ok(choice.lines.includes(`task "${b.skip}" either`), `${name}: the way of not choosing yet`);
			assert.equal(choice.lines.filter((l) => /^note /.test(l)).length, 1, `${name}: the note once`);
			if (b.requires) assert.ok(choice.when.includes(`spec ${b.requires}`), `${name}: "${b.title}" only for ${b.requires}`);
			// Where the route first reaches the choice's skill: the last craft before it gets there, none before that.
			const ups = steps.slice(0, i).flatMap((s) => s.lines.map((l) => /^craft \d+ until (\d+)/.exec(l)).filter(Boolean).map((m) => Number(m[1])));
			assert.ok(ups.length && ups[ups.length - 1] >= b.at && ups.filter((n) => n >= b.at).length === 1,
				`${name}: "${b.title}" comes where the route first reaches ${b.at} (crafts before it reach ${ups.slice(-3).join(', ')})`);
		}
	}
});

test('specialisations: each option\'s quests are complete on both sides, behind its pick and gone once it is learned', { skip }, () => {
	const d = loadData();
	for (const [name, prof] of SPEC_GUIDES) {
		const route = loadRoute(prof);
		const steps = specSteps(read(name));
		for (const b of route.specs) {
			for (const o of b.options) {
				const mine = steps.filter((s) => s.when.includes(`spec ${o.spell}`) && s.when.includes(`!knows ${o.spell}`));
				for (const side of SIDES) {
					const own = mine.filter((s) => !s.only || s.only === side);
					const quests = o.steps.filter((e) => (!e.only || e.only === side) && (e.accept || e.turnin));
					// Every accept of the option comes before its hand-in, in the order of the route file.
					let at = -1;
					for (const e of quests) {
						const goal = e.accept ? `accept ${e.accept}` : `turnin ${e.turnin}`;
						const j = own.findIndex((s, k) => k > at && s.lines.some((l) => l === goal || l.startsWith(`${goal} `)));
						assert.ok(j > at, `${name} ${side}: ${o.spell}'s "${goal}" in order`);
						at = j;
					}
					// The last hand-in is the quest that teaches the specialisation.
					const last = quests.filter((e) => e.turnin).pop();
					const q = d.quests[last.turnin];
					assert.ok(q && /(Armorsmith|Weaponsmith|Engineering|Leatherworking|Show Your Work|Snakestone|Sweet Serenity|Corruption)/.test(q.title), `${name} ${side}: ${o.spell} ends on ${q && q.title}`);
					assert.ok(own.some((s) => /^Accept /.test(s.title)) && own.some((s) => /^Hand in /.test(s.title)), `${name} ${side}: ${o.spell} has its quest steps`);
				}
			}
		}
	}
});

// #5299 (Tom, 0.4.4.1): a player who loaded Alchemy at 225 had 195-225 passed, its Buy Recipe: Nature Protection
// Potion step with it; the 225-235 section used the recipe with nothing to buy it. A section whose Use of a vendor
// recipe comes after a Buy in an earlier section (a repeat, or the first Use after a book seller's visit) buys it
// again first, held while the recipe is unknown. Synthetic data: no data/forever.
const recipeRoute = () => {
	const { routeGuide } = require('../tools/lib/professions/route');
	const npc = (name, faction) => ({ name, faction, spawns: { 1453: [[50, 50]] } });
	const data = {
		npcs: { 10: npc('Trainer A', 'A'), 11: npc('Trainer H', 'H'), 20: npc('Seller', 'AH') },
		items: { 4001: { name: 'Recipe: Potion Two', vendors: [20] }, 4002: { name: 'Recipe: Potion Three' }, 4003: { name: 'Recipe: Potion Four', vendors: [20] }, 4004: { name: 'Recipe: Potion Five', vendors: [20] }, 5001: { name: 'Expert Book', vendors: [20] }, 3002: { name: 'Herb A' }, 3003: { name: 'Herb B' }, 3004: { name: 'Herb C' }, 3005: { name: 'Herb D' }, 3006: { name: 'Herb E' } },
		quests: { 900: { title: 'The Third Potion', minLevel: 1, objectives: [], start: { npc: [10] }, end: { npc: [10] } } },
		professions: {
			171: {
				name: 'Alchemy',
				trainers: { Alliance: [10], Horde: [11] },
				ranks: [{ name: 'Apprentice', trainers: { Alliance: [10], Horde: [11] } }, { name: 'Expert', book: { item: 5001, vendors: { Alliance: [20], Horde: [20] } } }],
				materials: {},
				recipes: [
					{ spell: 1001, name: 'Potion One', item: 2001, reagents: [{ item: 3003, count: 1 }], learnedAt: 1, source: 'trainer', cost: 10 },
					{ spell: 1002, name: 'Potion Two', item: 2002, reagents: [{ item: 3002, count: 1 }], learnedAt: 20, recipeItem: 4001, source: 'item' },
					{ spell: 1003, name: 'Potion Three', item: 2003, reagents: [{ item: 3004, count: 1 }], learnedAt: 20, recipeItem: 4002, source: 'item' },
					{ spell: 1004, name: 'Potion Four', item: 2004, reagents: [{ item: 3005, count: 1 }], learnedAt: 100, recipeItem: 4003, source: 'item' },
					{ spell: 1005, name: 'Potion Five', item: 2005, reagents: [{ item: 3006, count: 1 }], learnedAt: 100, recipeItem: 4004, source: 'item' },
				],
			},
		},
	};
	const band = (from, to, recipe, mat, quests) => ({ from, to, recipe, count: to - from, mats: { [mat]: to - from }, ...(quests ? { quests } : {}) });
	const route = {
		profession: 'Alchemy',
		tools: [],
		materials: { 3002: ['auction'], 3003: ['auction'], 3004: ['auction'], 3005: ['auction'], 3006: ['auction'] },
		recipes: { 4001: { Alliance: [20], Horde: [20], note: 'It binds when picked up.' }, 4003: { Alliance: [20], Horde: [20] }, 4004: { Alliance: [20], Horde: [20] } },
		sections: [
			{ rank: 'Apprentice', from: 1, to: 100, level: 1, teachers: { Alliance: [10], Horde: [11] }, route: [
				band(1, 20, 1001, 3003),
				band(20, 30, 1002, 3002),
				band(30, 40, 1003, 3004, [900]),
				band(40, 50, 1001, 3003),
				// Two bands of one section craft Potion Two again: one Buy, one Use.
				band(50, 55, 1002, 3002),
				band(55, 60, 1002, 3002),
				band(60, 70, 1003, 3004),
				band(70, 100, 1001, 3003),
			] },
			// A rank from a book: its seller sells Potion Four's and Potion Five's recipes too, bought on that visit.
			// Potion Five's first Use is in the visit's own section, Potion Four's in the section after.
			{ rank: 'Expert', from: 100, to: 130, level: 1, by: { book: 5001, vendors: { Alliance: [20], Horde: [20] } }, teachers: { Alliance: [10], Horde: [11] }, route: [
				band(100, 110, 1005, 3006),
				band(110, 130, 1004, 3005),
			] },
		],
	};
	const text = routeGuide('Alchemy', data, { route }).text;
	// Each section's steps: { title, lines } in order.
	const sections = new Map();
	let sec = null;
	let cur = null;
	for (const l of text.split('\n')) {
		if (l.startsWith('section ')) sections.set((sec = l.slice(8)), []);
		else if (sec && l.startsWith('step ')) sections.get(sec).push((cur = { title: l.slice(5), lines: [] }));
		else if (cur && l.startsWith('  ')) cur.lines.push(l.trim());
	}
	return sections;
};

test('a section that uses a vendor recipe bought in an earlier section buys it again first, held while unknown (#5299)', () => {
	const sections = recipeRoute();
	const has = (s, re) => s.lines.some((l) => re.test(l));
	const check = (name, item, spell, craft) => {
		const steps = sections.get(name) || [];
		const dump = steps.map((s) => s.lines.join(' / ')).join(' | ');
		const buys = steps.map((s, i) => [s, i]).filter(([s]) => has(s, new RegExp(`^buy ${item} x1 `)));
		const use = steps.findIndex((s) => has(s, new RegExp(`^use ${item}$`)));
		const made = steps.findIndex((s) => s.lines.includes(craft));
		assert.equal(buys.length, 1, `${name}: one Buy of ${item}: ${dump}`);
		assert.ok(buys[0][0].lines.includes(`when !knows ${spell}`), `${name}: the Buy holds while ${spell} is unknown: ${dump}`);
		assert.ok(buys[0][1] < use && use < made, `${name}: Buy, then Use, then the craft: ${dump}`);
		assert.equal(steps.filter((s) => has(s, new RegExp(`^use ${item}$`))).length, 1, `${name}: one Use of ${item}`);
	};
	check('Alchemy 20-30', 4001, 1002, 'craft 1002 until 30');
	// A repeat, two bands of the section crafting it.
	check('Alchemy 50-60', 4001, 1002, 'craft 1002 until 55');
	// A first Use after the book seller's visit in the section before.
	assert.ok((sections.get('Alchemy 100-110') || []).some((s) => has(s, /^buy 4003 x1 /)), 'the book seller visit buys Potion Four\'s recipe');
	check('Alchemy 110-130', 4003, 1004, 'craft 1004 until 130');
	// A first Use in the book seller visit's own section: the visit's Buy is the only one.
	check('Alchemy 100-110', 4004, 1005, 'craft 1005 until 110');
});

test('a repeat of a quest\'s recipe or a trainer\'s recipe buys nothing (#5299)', () => {
	const sections = recipeRoute();
	const all = [...sections.values()].flat();
	// Potion Three's recipe comes from a quest, not a vendor: its repeat is a Use alone.
	const third = sections.get('Alchemy 60-70') || [];
	assert.ok(third.some((s) => s.lines.includes('use 4002')), 'Potion Three is used again in 60-70');
	assert.ok(!all.some((s) => s.lines.some((l) => /^buy 4002 /.test(l))), 'no Buy of the quest recipe');
	// Potion One is a trainer's: its repeat is the section's Learn, with no Buy step.
	const fourth = sections.get('Alchemy 40-50') || [];
	assert.deepEqual(fourth.filter((s) => !/^Get /.test(s.title)).map((s) => [s.title, s.lines]), [
		['Learn Potion One', ['when !knows 1001', 'tip Taught at 1, earlier in the guide.', 'learn 1001 npc 10,11']],
		['Craft 10 Potion Ones until 50', ['craft 1001 until 50']],
	]);
});
