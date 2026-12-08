'use strict';
// A guide's texts in the client's language (docs/TRANSLATING.md, "Guide
// texts"; addon/Polestar/Core/GuideTexts.lua): the compiler writes the game's
// names inside the prose as {kind:id} tokens and drops a goal note that only
// names its goal (#133); an English client reads the guide as written; a
// French one reads the game's French names in it, and the pack's French
// texts, from its texts addon, where they are translated. (`forge i18n guides`, which
// writes and checks the texts files a translator fills: rust/crates/forge/tests/i18n_cli.rs.)

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon, ROOT } = require('./helpers/lua');
const { namesPack } = require('./helpers/names');
const { tmpdir } = require('./helpers/tmp');
const { DATA_DIR } = require('./helpers/dsl');
const { buildPack } = require('../tools/lib/pack/build');
const { commandPack } = require('../tools/lib/pack/locate');
const { writePackDir } = require('../tools/lib/dsl/project');

const TIP = 'Marshal McBride stands at the abbey door; Brother Danil sells food inside. Kobold Vermin crowd the camp to the north.';
const GUIDE = `guide texts/main
title Elwynn Forest
faction Alliance
levels 1-10
zone Elwynn Forest
folder Warrior

step Marshal McBride
  tip ${TIP}
  accept 7 -- Marshal McBride
  kill 6 quest 7 -- a few Kobold Vermin at a time
  turnin 7 -- Marshal McBride; he also trains you
`;

// A pack folder with that guide, and its locales/ when `locales` ({ locale:
// { file: text } }) is given.
function packDir(locales = {}) {
	const dir = tmpdir('polestar-texts-');
	fs.writeFileSync(path.join(dir, 'pack.json'), JSON.stringify({ id: 'texts', title: 'Texts Pack', author: 'Ann', version: '1.0.0', license: 'CC0-1.0', folder: 'PolestarPack_Texts' }));
	fs.mkdirSync(path.join(dir, 'guides'));
	fs.writeFileSync(path.join(dir, 'guides', 'main.guide'), GUIDE);
	for (const [locale, files] of Object.entries(locales)) {
		for (const [f, text] of Object.entries(files)) {
			const file = path.join(dir, 'locales', locale, f);
			fs.mkdirSync(path.dirname(file), { recursive: true });
			fs.writeFileSync(file, text);
		}
	}
	return dir;
}

function build(dir) {
	const r = buildPack({ ...commandPack({ pack: dir }), contextDir: null }, { dataDir: DATA_DIR });
	assert.deepEqual(r.diag.errors.map((d) => d.message), []);
	return r;
}

// The built pack (and texts addons) in a fresh AddOns folder.
function install(r) {
	const addons = tmpdir('polestar-texts-addons-');
	const out = path.join(addons, r.manifest.folder);
	writePackDir(out, r.files);
	return { addons, out };
}

const FR_NAMES = namesPack('frFR', { npc: { 197: 'Maréchal McBride', 152: 'Frère Danil', 6: 'Vermine kobold' }, quest: { 7: 'Nettoyer le camp des kobolds' } });

// The guide window's view of step 1 on a client in `locale`.
function view(addons, folder, { locale = 'enUS', names = null, texts = [], script = '' } = {}) {
	const packs = texts.map((name) => `stub.packs[${JSON.stringify(name)}] = { ${JSON.stringify(path.join(addons, name, 'Texts.lua'))} }`).join('\n');
	return runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		before: `function GetLocale() return ${JSON.stringify(locale)} end
LOCALIZED_CLASS_NAMES_MALE = { WARRIOR = ${JSON.stringify(locale === 'frFR' ? 'Guerrier' : 'Warrior')} }
${names ? names.stubLua : ''}
${packs}
stub.world.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
stub.world.moveTo(1429, 48, 42)`,
		addons: ['Polestar', { name: folder, dir: path.join(addons, folder) }],
		script: `stub.login()
local E = Polestar.Engine
E.SetGuide("texts/main")
local v = E.GetStepView(1)
local notes = {}
for i, g in ipairs(v.goals) do notes[i] = g.note or false end
local h = Polestar.Guides.List()[1]
emit({ title = v.title, note = v.note, notes = notes, guide = h.title, folder = h.folder, pack = Polestar.Guides.Pack("texts").title })
${script}`,
	}).emitted;
}

test('the compiler writes the names it knows as tokens and drops a note that only names its goal', () => {
	const r = build(packDir());
	const g = r.guides[0]._localised;
	assert.equal(g.steps[0].title, '{npc:197}');
	assert.equal(g.steps[0].note, '{npc:197} stands at the abbey door; {npc:152} sells food inside. {npc:6} crowd the camp to the north.');
	assert.equal(g.title, '{zone:1429}');
	assert.deepEqual(g.steps[0].goals.map((x) => x.note || null), [null, 'a few {npc:6} at a time', '{npc:197}; he also trains you']);
	assert.equal(g.names['npc:197'], 'Marshal McBride');
	assert.equal(r.guides[0].steps[0].note, TIP, 'the compiled guide the other tools read keeps its English');
	assert.match(r.files['Guides.lua'], /names = \{ \["npc:152"\] = "Brother Danil", \["npc:197"\] = "Marshal McBride"/);
});

test('an English client reads the guide as its author wrote it, less the note that only named the giver', () => {
	const r = build(packDir());
	const { addons } = install(r);
	const [v] = view(addons, r.manifest.folder);
	assert.equal(v.title, 'Marshal McBride');
	assert.equal(v.note, TIP);
	assert.deepEqual(v.notes, [false, 'a few Kobold Vermin at a time', 'Marshal McBride; he also trains you']);
	assert.equal(v.guide, 'Elwynn Forest');
	assert.equal(v.folder, 'Warrior');
});

test("a French client reads the game's French names in the English texts until the pack translates them", () => {
	const r = build(packDir());
	const { addons } = install(r);
	assert.equal(fs.existsSync(path.join(addons, 'PolestarPack_Texts_frFR')), false, 'no translation, no texts addon');
	const [v] = view(addons, r.manifest.folder, { locale: 'frFR', names: FR_NAMES });
	assert.equal(v.title, 'Maréchal McBride');
	assert.equal(v.note, 'Maréchal McBride stands at the abbey door; Frère Danil sells food inside. Vermine kobold crowd the camp to the north.');
	assert.deepEqual(v.notes, [false, 'a few Vermine kobold at a time', 'Maréchal McBride; he also trains you']);
	assert.equal(v.folder, 'Guerrier', "a class folder is the client's class name");
});

function skillNotes(client, language, skills = '') {
	const interfaceFile = path.resolve(__dirname, '../addon/Polestar_zhCN/Interface.lua');
	return runAddon({
		stubs: ['stub_world.lua', 'stub_packs.lua'],
		addons: ['Polestar'],
		before: `function GetLocale() return ${JSON.stringify(client)} end
stub.packs.Polestar_zhCN = { ${JSON.stringify(interfaceFile)} }
${skills}`,
		saved: language ? { Polestar: `PolestarLanguage = ${JSON.stringify(language)}` } : {},
		login: true,
		script: `local en = "Any Rogue trainer teaches it; it starts {skill:633}."
local zh = "任意潜行者训练师都能教你，学会后即可练习{skill:633}。"
Polestar.RegisterGuideTexts("zhCN", "skills", { guides = { ["skills/main"] = { [en] = zh } } })
local guide = {
	id = "skills/main", pack = "skills",
	names = { ["skill:633"] = "Lockpicking", ["skill:129"] = "First Aid", ["skill:999999"] = "Unknown Skill" },
	steps = {
		{ note = en },
		{ note = "{skill:129}" },
		{ note = "{skill:999999}" },
	},
}
Polestar.GuideTexts.Prepare(guide, true)
emit({ guide.steps[1].note, guide.steps[2].note, guide.steps[3].note })`,
	}).emitted[0];
}

test('skill tokens prefer the matching client name and fall back to the interface or English', () => {
	const notes = skillNotes('zhCN', null, 'stub.world.skills[129] = { name = "急救技能", rank = 1, maxRank = 75 }');
	assert.deepEqual(notes, ['任意潜行者训练师都能教你，学会后即可练习开锁。', '急救技能', 'Unknown Skill']);
});

test('skill tokens respect the chosen guide language when it differs from the client', () => {
	const nativeSkill = 'stub.world.skills[633] = { name = "Client skill name", rank = 1, maxRank = 75 }';
	assert.deepEqual(skillNotes('frFR', 'zhCN', nativeSkill), [
		'任意潜行者训练师都能教你，学会后即可练习开锁。', '急救', 'Unknown Skill',
	]);
	assert.deepEqual(skillNotes('zhCN', 'enUS', nativeSkill), [
		'Any Rogue trainer teaches it; it starts Lockpicking.', 'First Aid', 'Unknown Skill',
	]);
});

const FR_TEXTS = {
	'guides/main.lua': `return {
	["{npc:197} stands at the abbey door; {npc:152} sells food inside. {npc:6} crowd the camp to the north."] = "{npc:197} se tient à la porte de l'abbaye ; {npc:152} vend à manger à l'intérieur. Au nord : {npc:6}.",
	["a few {npc:6} at a time"] = "quelques {npc:6} à la fois",
	["{npc:197}; he also trains you"] = "{npc:197} ; il vous entraîne aussi",
}
`,
	'_pack.lua': `return {
	["Texts Pack"] = "Pack de textes",
}
`,
};

test("the pack's French texts addon loads on a French client only, and its translations show with the French names", () => {
	const r = build(packDir({ frFR: FR_TEXTS }));
	const { addons } = install(r);
	const toc = fs.readFileSync(path.join(addons, 'PolestarPack_Texts_frFR', 'PolestarPack_Texts_frFR.toc'), 'utf8');
	assert.match(toc, /^## LoadOnDemand: 1$/m);
	assert.match(toc, /^## X-Polestar-Texts: texts$/m);
	const [fr] = view(addons, r.manifest.folder, { locale: 'frFR', names: FR_NAMES, texts: ['PolestarPack_Texts_frFR'], script: 'emit(stub.packLoads)' });
	assert.equal(fr.note, "Maréchal McBride se tient à la porte de l'abbaye ; Frère Danil vend à manger à l'intérieur. Au nord : Vermine kobold.");
	assert.deepEqual(fr.notes, [false, 'quelques Vermine kobold à la fois', 'Maréchal McBride ; il vous entraîne aussi']);
	assert.equal(fr.pack, 'Pack de textes');
	const [de, loads] = view(addons, r.manifest.folder, { locale: 'deDE', texts: ['PolestarPack_Texts_frFR'], script: 'emit(stub.packLoads)' });
	assert.equal(de.note, TIP, 'a German client reads the English');
	assert.deepEqual(loads, {}, 'and never loads the French texts');
});

test('a token the author wrote must name something the data has', () => {
	const dir = packDir();
	fs.writeFileSync(path.join(dir, 'guides', 'main.guide'), GUIDE.replace('tip Marshal', 'tip Ask {npc:999999} or Marshal'));
	const r = buildPack({ ...commandPack({ pack: dir }), contextDir: null }, { dataDir: DATA_DIR });
	assert.deepEqual(r.diag.errors.map((d) => d.message), ['{npc:999999}: the data has no npc 999999']);
});

test('a name written without the game\'s "The" keeps the author\'s words in English', () => {
	const dir = packDir();
	fs.writeFileSync(path.join(dir, 'guides', 'main.guide'), GUIDE.replace(`tip ${TIP}`, 'tip Ride to Stormwind; ask Marshal McBride.'));
	const r = build(dir);
	const g = r.guides[0]._localised;
	const { fillTokens } = require('../tools/lib/dsl/tokens');
	assert.equal(g.steps[0].note, 'Ride to {zone:1453}; ask {npc:197}.');
	assert.equal(fillTokens(g.steps[0].note, g.names), 'Ride to Stormwind; ask Marshal McBride.');
});

test("an NPC of the step named by its first name is its token, and an English client still reads the author's words", () => {
	const dir = packDir();
	fs.writeFileSync(path.join(dir, 'guides', 'main.guide'), GUIDE.replace(`tip ${TIP}`, 'tip Marshal McBride stands at the abbey door. Ask Marshal again later.'));
	const r = build(dir);
	const g = r.guides[0]._localised;
	assert.equal(g.steps[0].note, '{npc:197} stands at the abbey door. Ask {npc:197} again later.');
	const { addons } = install(r);
	assert.equal(view(addons, r.manifest.folder)[0].note, 'Marshal McBride stands at the abbey door. Ask Marshal again later.');
	assert.equal(view(addons, r.manifest.folder, { locale: 'frFR', names: FR_NAMES })[0].note, "Maréchal McBride stands at the abbey door. Ask Maréchal McBride again later.");
});

test('a translation may write as words an object no source names in its language', () => {
	const { textProblems } = require('../tools/lib/i18n/guides');
	assert.deepEqual(textProblems('Meet him in the {object:2101}.', 'Retrouvez-le dans le Quartier des mages.', [], ['object:2101']), []);
	assert.match(textProblems('Meet him in the {object:2101}.', 'Retrouvez-le dans le Quartier des mages.')[0], /leaves out \{object:2101\}/);
});

test('a name inside a longer proper name the data lacks stays words', () => {
	const dir = packDir();
	fs.writeFileSync(path.join(dir, 'guides', 'main.guide'), GUIDE.replace(`tip ${TIP}`, 'tip Young Kobold Vermin Runts sit by Marshal McBride; Kobold Vermin Chiefs too, and Kobold Vermin.'));
	const r = build(dir);
	assert.equal(r.guides[0]._localised.steps[0].note, 'Young Kobold Vermin Runts sit by {npc:197}; Kobold Vermin Chiefs too, and {npc:6}.');
});

// Forever gives Skyborne shamans their own Call of Air (96136) beside everyone
// else's (1531), each closing the other, so the goal taking 96136 lists 1531 in
// its preTitles and closedBy. The step's text means its own quest. A same-named
// prerequisite (the Honored Eye of Zuldazar 8050 after the Friendly one, 8049)
// keeps the token it had. The same cases run in forge
// (tests/guide/tokens_pre_titles.rs).
test("a step's own quest is its text's token over a same-named exclusive of it, not over a same-named prerequisite", () => {
	const { tokeniseGuides } = require('../tools/lib/dsl/tokens');
	const { fixtureData } = require('./helpers/dsl');
	const step = (note, goal) => ({ title: 'Step', note, goals: [{ t: 'accept', ...goal }] });
	const guide = {
		id: 't/main',
		title: 'Test',
		steps: [
			step('At 30 Skyborne shamans get their own Call of Air.', { quest: 96136, title: 'Call of Air', preTitles: { 1531: 'Call of Air' }, closedBy: [1531] }),
			step('Then The Eye of Zuldazar, Honored.', { quest: 8050, title: 'The Eye of Zuldazar', preTitles: { 8049: 'The Eye of Zuldazar' } }),
		],
	};
	const r = tokeniseGuides([guide], fixtureData());
	assert.equal(r.guides[0].steps[0].note, 'At 30 Skyborne shamans get their own {quest:96136}.');
	assert.equal(r.guides[0].steps[1].note, 'Then {quest:8049}, Honored.');
});

// "Dark Iron dwarves: kill these as you meet them" took the token of an object
// named "Dark Iron" that no goal of its step names, so a translated client read
// "Черное Железо dwarves: ...". Such an object's name stays words before a
// lower-case word; alone ("Trade District", a sign's name) it is the token.
// "and" or "or" after the step's own object ends its name, as the route drafter
// joins a step's names ("Supply Crate and Defias Bandit"): no warning.
// The same guide goes through forge (guide_cli.rs).
test("a step's title takes the token of an object its goals do not name only where the name stands alone, not before a lower-case word", () => {
	const dir = packDir();
	const guide = [
		'guide texts/main',
		'title Elwynn Forest',
		'faction Alliance',
		'levels 1-10',
		'zone Elwynn Forest',
		'',
		'step Marshal McBride',
		'  accept 7',
		'',
		'step Copper Vein hills: kill as you go',
		'  kill 6 quest 7 -- the Copper Vein spots draw Kobold Vermin',
		'',
		'step Battered Chest',
		'  interact 2843',
		'',
		'step Kobold Crate',
		'  goto 48,32',
		'',
		'step Battered Chest lids open easily',
		'  interact 2843',
		'',
		'step Battered Chest and Kobold Crate',
		'  interact 2843',
		'',
		'step Battered Chest or Kobold Crate',
		'  interact 2843',
		'',
		'step Marshal McBride',
		'  turnin 7',
		'',
	].join('\n');
	fs.writeFileSync(path.join(dir, 'guides', 'main.guide'), guide);
	const r = build(dir);
	const steps = r.guides[0]._localised.steps;
	assert.equal(steps[1].title, 'Copper Vein hills: kill as you go', 'an object no goal of the step names stays words in its title');
	assert.equal(steps[1].goals[0].note, 'the {object:1731} spots draw {npc:6}', "the step's note still names it by its token");
	assert.equal(steps[2].title, '{object:2843}', 'the title of a step whose goal is the object is its token');
	assert.equal(steps[3].title, '{object:1617}', "an object's name alone is its token, as a city district's sign names the district");
	// The step's own object before a lower-case word keeps its token, and the lint warns the author.
	assert.equal(steps[4].title, '{object:2843} lids open easily');
	// "and" or "or" after it: the object itself, its token and no warning.
	assert.equal(steps[5].title, '{object:2843} and {object:1617}');
	assert.equal(steps[6].title, '{object:2843} or {object:1617}');
	assert.deepEqual(
		r.diag.warnings.filter((d) => /the title's/.test(d.message)).map((d) => [d.message, d.hint]),
		[
			[
				'the title\'s "Battered Chest" is the token of object 2843, which the step\'s goals name, though "lids" follows it in lower case: a translated client shows the object\'s name there',
				'reword the title if "Battered Chest lids" means a kind of thing rather than that object',
			],
		],
	);
});

test('a translation may name a plural the English keeps as words by its singular token', () => {
	const { textProblems } = require('../tools/lib/i18n/guides');
	assert.deepEqual(textProblems('Kill the Kobold Vermins.', 'Bandidos ({npc:6}) ×8', ['npc:6']), []);
	assert.match(textProblems('Kill the Kobold Vermins.', 'Bandidos ({npc:6})')[0], /has \{npc:6\}/);
});

test('replacing a guide on a translated client releases the old guide and keeps the new prose refreshable', () => {
	const { emitted } = runAddon({
		before: 'GetLocale = function() return "frFR" end',
		addons: [{ name: 'Polestar', files: ['Core/Core.xml'] }],
		script: `
assert(Polestar.RegisterPack({ addon="Story", id="story", format=8, title="Story", author="A", version="1", license="MIT" }))
local old = setmetatable({}, { __mode="v" })
local function register(note)
	local g = { id="story/path", pack="story", title="Journey", steps={{ note=note, goals={{ t="note", text=note }} }} }
	assert(Polestar.RegisterGuide(g))
	return g
end
old[1] = register("First")
local g = register("Second")
collectgarbage("collect"); collectgarbage("collect")
assert(Polestar.RegisterGuideTexts("frFR", "story", { guides={ ["story/path"]={ Journey="Voyage", Second="Suite" } } }))
Polestar.GuideTexts.Refresh(g)
emit({ old[1] == nil, g.title, g.steps[1].note, g.steps[1].goals[1].text })`,
	});
	assert.deepEqual(emitted, [[true, 'Voyage', 'Suite', 'Suite']]);
});

// #5454: a full garbage collection goes over every Lua object the client holds, so the pause it makes grows
// with their number more than with their bytes. A translated client keeps our pack's translations of every
// guide; kept as { english = translation } tables they were two strings a text and a table a guide (French:
// 18,429 objects for 283 guides; with the whole addon logged in, the French client's full collection 1.4-1.8 ms
// slower in one process). Each guide's translations are now one string, unpacked while its texts are written:
// two objects a guide (its id and that string) and the pack's own texts.
test('a translated client holds our guide translations as two Lua objects a guide (#5454)', () => {
	for (const locale of ['frFR', 'zhCN']) {
		const file = path.join(ROOT, 'addon', `Polestar_${locale}`, 'Texts.lua');
		const text = fs.readFileSync(file, 'utf8');
		const guides = (text.match(/^t\.guides\[/gm) || []).length;
		const packTexts = (text.match(/^t\.pack = \{\n([\s\S]*?)^\}/m)[1].match(/^\t\[/gm) || []).length;
		const [held] = runAddon({
			before: `function GetLocale() return ${JSON.stringify(locale)} end`,
			stubs: ['stub_world.lua'],
			addons: ['Polestar'],
			script: `
-- Tables, strings and functions reachable from the globals and the registry.
local function objects()
	collectgarbage("collect"); collectgarbage("collect")
	local seen, n, stack = {}, 0, { _G, debug.getregistry() }
	while #stack > 0 do
		local o = table.remove(stack)
		local t = type(o)
		if (t == "table" or t == "string" or t == "function") and not seen[o] then
			seen[o] = true
			n = n + 1
			if t == "table" then
				for k, v in next, o do stack[#stack + 1] = k; stack[#stack + 1] = v end
				stack[#stack + 1] = getmetatable(o)
			elseif t == "function" then
				for i = 1, 255 do
					local name, v = debug.getupvalue(o, i)
					if not name then break end
					stack[#stack + 1] = v
				end
			end
		end
	end
	return n
end
local before = objects()
assert(loadfile(${JSON.stringify(file)}))("Polestar_${locale}", {})
emit(objects() - before)`,
		}).emitted;
		assert.ok(guides > 200 && packTexts > 10, `${locale}: Texts.lua translates our guides (${guides}) and the pack's texts (${packTexts})`);
		const budget = 2 * guides + 2 * packTexts + 8;
		assert.ok(held <= budget, `${locale}: the translations of ${guides} guides hold ${held} Lua objects, over ${budget}`);
	}
});
