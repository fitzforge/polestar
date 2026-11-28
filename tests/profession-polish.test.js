'use strict';
// A profession guide's rows wear the game's own art and hover as what they stand for (UI/GuideFrame.lua GF.GoalIcon,
// goalTooltip; UI/GuideFrameKindCraft.lua; Core/KindCraft.lua): a learn-the-profession row its profession's icon, a
// cast its spell's, a use or equip its item's, a station (anvil, forge) the game's station art, a skill-only step its
// skill row with the profession's icon; the cast row the spell's tooltip and no row a raw id; a smelt reads "Smelt
// Copper Bar"; the skill line wears the profession's icon; "Next step:" names the next step; the shopping list's met
// rows step back and its count turns success; a step whose goals are all left out keeps its title; a profession
// guide's tab, list row and Lookup subtitle carry no level range and the profession's own icon.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const MINING = `{ id = "test/mining", pack = "test", title = "Mining 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	zone = 947, zoneName = "Azeroth",
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 65 } },
	steps = {
		{ title = "Learn Mining", section = 1, goals = { { t = "train", skill = "Mining", skillLine = 186, rank = 1, rankMax = 75, npc = 3357, npcName = "Makaru", map = 1429, x = 50, y = 50 } } },
		{ title = "Turn on Find Minerals · Professions tab (K by default)", section = 1, goals = { { t = "cast", spell = 2580, spellName = "Find Minerals" } } },
		{ title = "Use the recipe", section = 1, goals = { { t = "use", item = 6057, itemName = "Recipe: Nature Protection Potion" }, { t = "equip", item = 6256, itemName = "Fishing Pole" } } },
		{ title = "Go to a forge", section = 1, goals = { { t = "goto", text = "Forge", map = 1429, x = 40, y = 40 } } },
		{ title = "Go to an anvil", section = 1, goals = { { t = "goto", text = "Anvil", map = 1429, x = 41, y = 41 } } },
		{ title = "Go to Uldaman", section = 1, goals = { { t = "goto", text = "Uldaman", map = 1429, x = 42, y = 42 } } },
		{ title = "Mine Chunk of Amber and Copper until 65", section = 1, note = "Only if the smelting left you short of 65.", goals = { { t = "skill", skill = "Mining", skillLine = 186, level = 65 } } },
		{ title = "Smelt 10 Copper Bars · Professions tab (K by default)", section = 1, goals = { { t = "craft", spell = 2657, spellName = "Smelt Copper", item = 2840, itemName = "Copper Bar", skillLine = 186, count = 10,
			reagents = { { item = 2770, itemName = "Copper Ore", count = 1 } } } } },
		{ title = "Hand in A Blue Light Bargain", section = 1, goals = { { t = "turnin", quest = 7651, title = "A Blue Light Bargain", direct = true, minLevel = 50, npc = 14, npcName = "Someone", map = 1429, x = 30, y = 30 } } },
		{ title = "Buy a Mining Pick", section = 1, goals = { { t = "buy", item = 2901, itemName = "Mining Pick", count = 1, npc = 1250, npcName = "Rachel", map = 1429, x = 45, y = 45 } } },
		{ title = "Craft 5 Bolts of Woolen Cloth", section = 1, goals = { { t = "craft", spell = 2964, spellName = "Bolt of Woolen Cloth", item = 2997, itemName = "Bolt of Woolen Cloth", skillLine = 197, count = 5,
			reagents = { { item = 2592, itemName = "Wool Cloth", count = 3 } } } } },
	} }`;

const LEVELING = `{ id = "test/level", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 10, zone = 1429, zoneName = "Elwynn Forest",
	steps = { { title = "Cast it", goals = { { t = "cast", spell = 2580, spellName = "Find Minerals" } } } } }`;

const run = (body) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(24)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${MINING})
Polestar.RegisterGuide(${LEVELING})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.GetSkillRank = function(line) if line == 186 or line == "Mining" then return 20, 75 end return nil end
C.GetSkillLineName = function(line) return line == 186 and "Mining" or nil end
C.SpellIcon = function(id) return "spell" .. tostring(id) end
C.ItemIcon = function(id) return "item" .. tostring(id) end
GameTooltip.SetSpellByID = function(self, id) self.lines = { "spell tooltip " .. id } end
local E, GF, UI, Theme = Polestar.Engine, Polestar.UI.GuideFrame, Polestar.UI, Polestar.Theme
E.SetGuide("test/mining")
stub.advance(1)
local function at(n) E.Goto(n); stub.advance(0.5); GF.Render(); GF.Layout(); stub.advance(0.5) end
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
-- The card's goal rows and the regions' rows shown: { t, text, icon }.
local function rows()
	local out = {}
	for _, f in ipairs(GF.CardItems()) do
		if f:IsShown() and f.Text and f.psGoal then out[#out + 1] = { t = f.psGoal.t, text = plain(f.Text:GetText()), icon = tostring(f.Icon:GetTexture()) } end
	end
	local s = GF.RegionFrame("stretch")
	if s and s:IsShown() and s.Row:IsShown() then out[#out + 1] = { t = s.Row.psGoal.t, text = plain(s.Row.Text:GetText()), icon = tostring(s.Row.Icon:GetTexture()), region = "stretch" } end
	return out
end
local function hover(f)
	GameTooltip:Hide(); GameTooltip.lines = {}
	f:GetScript("OnEnter")(f)
	return table.concat(GameTooltip.lines or {}, " / ")
end
local function rowOf(t)
	for _, f in ipairs(GF.CardItems()) do if f:IsShown() and f.psGoal and f.psGoal.t == t then return f end end
end
local function same(fs, token)
	local r, g, b = fs:GetTextColor()
	local tr, tg, tb = Theme.Color(token)
	return math.abs(r - tr) < 0.01 and math.abs(g - tg) < 0.01 and math.abs(b - tb) < 0.01
end
${body}` }).emitted;

test('every row kind of a profession guide wears the game\'s own art; a named place keeps the pin', () => {
	const [out] = run(`
local icons = {}
-- Mining not learned yet: its learn step is open.
local rank = C.GetSkillRank
C.GetSkillRank = function() return nil end
at(1)
for _, r in ipairs(rows()) do icons[#icons + 1] = "1 " .. r.t .. " " .. r.icon end
C.GetSkillRank = rank
for _, n in ipairs({ 2, 3, 4, 5, 6, 8 }) do
	at(n)
	for _, r in ipairs(rows()) do icons[#icons + 1] = n .. " " .. r.t .. " " .. r.icon end
end
local meter = GF.RegionFrame("meter").Glyph:GetTexture()
E.SetGuide("test/level"); stub.advance(1); at(1)
local level = rows()[1] and rows()[1].icon
emit({ icons = icons, meter = tostring(meter), level = level })`);
	const has = (s) => assert.ok(out.icons.includes(s), `${s} in ${out.icons.join(' | ')}`);
	has('1 train spell2575'); // Learn Mining: Mining's own icon
	has('2 cast spell2580'); // Find Minerals' icon
	has('3 use item6057'); // the recipe scroll
	has('3 equip item6256'); // the Fishing Pole
	has('4 goto spell2656'); // a forge: Smelting's flame
	has('5 goto spell2018'); // an anvil: Blacksmithing's hammer and anvil
	assert.ok(out.icons.some((s) => /^6 goto .*icon-goto$/.test(s)), 'Uldaman keeps the pin');
	has('8 craft item2840'); // the bar it smelts
	assert.equal(out.meter, 'spell2575', 'the skill line wears Mining\'s icon, not the bar chart');
	assert.match(out.level, /icon-use$/, 'a leveling guide\'s cast keeps its glyph');
});

test('a gathering skill step is one action row: the step\'s own words with the count, what it yields as its icon (never the profession\'s), no bar, no separate title', () => {
	const [out] = run(`
at(7)
local r = GF.RegionFrame("stretch").Row
emit({ rows = rows(), person = GF.parts.person:IsShown(), bar = r.psBar ~= nil and r.psBar:IsShown() })`);
	const row = out.rows.find((r) => r.region === 'stretch');
	assert.ok(row, `a row in the stretch region: ${JSON.stringify(out.rows)}`);
	assert.equal(row.text, 'Mine Chunk of Amber and Copper until 65  20/65');
	assert.equal(row.icon, 'item2770', 'Copper Ore, what the band yields; the pickaxe is the skill line\'s');
	assert.equal(out.bar, false, 'one bar for one skill: the skill line\'s');
	assert.equal(out.person, false, 'no title over it, as an area step');
	assert.equal(out.rows.length, 1, 'the row once');
});

test('a smelt reads "Smelt Copper Bar", another craft names the item it makes (the goal\'s own words, the row\'s when the step\'s title does not stand in)', () => {
	const [out] = run(`
at(8); local smelt = rowOf("craft").psGoal.text
at(11); local bolt = rowOf("craft").psGoal.text
emit({ smelt = smelt, bolt = bolt })`);
	assert.match(out.smelt, /^Smelt Copper Bar/);
	assert.doesNotMatch(out.smelt, /Smelt Copper(?! Bar)/);
	assert.match(out.bolt, /^Craft Bolt of Woolen Cloth/);
});

test('tooltips: a cast hovers as its spell, a craft as its item; no row shows a raw id', () => {
	const [out] = run(`
at(2); local cast = hover(rowOf("cast"))
at(8); local craft = hover(rowOf("craft"))
emit({ cast = cast, craft = craft })`);
	assert.match(out.cast, /^spell tooltip 2580/);
	assert.doesNotMatch(out.cast, /#2580/);
	assert.doesNotMatch(out.craft, /#2657/, out.craft);
});

test('one action, one row: a step out in the open with one row says it once, in the step\'s words, the header\'s where-line under it', () => {
	const [out] = run(`
local function card(n)
	at(n)
	local rs = rows()
	local r = rowOf(rs[1] and rs[1].t)
	return { person = GF.parts.person:IsShown(), n = #rs, text = rs[1] and rs[1].text, icon = rs[1] and rs[1].icon,
		sub = r and r.Sub:IsShown() and plain(r.Sub:GetText()) or false }
end
emit({ cast = card(2), forge = card(4), two = card(3) })`);
	assert.deepEqual(out.cast, { person: false, n: 1, text: 'Turn on Find Minerals', icon: 'spell2580', sub: 'Professions tab (K by default)' });
	assert.equal(out.forge.person, false);
	assert.equal(out.forge.text, 'Go to a forge');
	assert.equal(out.forge.icon, 'spell2656', 'the station\'s art stays');
	assert.match(out.forge.sub, /Elwynn Forest/, 'the header\'s where-line');
	assert.equal(out.two.person, true, 'two rows: the header names the step over them');
});

test('a lone way is the item\'s own row: "Get 1 Mining Pick" with "Buy it from Rachel" under it and the way\'s button, never a second row saying it again', () => {
	const [out] = run(`
at(10)
local f, rs = GF.RegionFrame("get"), {}
for _, r in ipairs(f.List) do
	if r:IsShown() then rs[#rs + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false,
		button = r.psButton and r.psButton:IsShown() and r.psButton.Label:GetText() or false, icon = tostring(r.Icon:GetTexture()) } end
end
emit(rs)`);
	assert.equal(out.length, 1, JSON.stringify(out));
	assert.match(out[0].text, /^Get 1 Mining Pick/);
	assert.match(out[0].sub, /^Buy it from Rachel/);
	assert.equal(out[0].button, 'Guide me');
	assert.equal(out[0].icon, 'item2901');
});

test('the step list: a gathering step is one line, its action with the count and what it yields; no "Raise Mining" line under a title saying it', () => {
	const [out] = run(`
at(1)
local SL = Polestar.UI.StepList
SL.Toggle(true)
stub.advance(0.5)
local card
for i = 1, SL.n or 0 do if SL.rows[i].psIndex == 7 then card = SL.rows[i] end end
local lines = {}
for j = 1, card.psN do lines[j] = { text = plain(card.G[j].Text:GetText()), icon = tostring(card.G[j].Icon:GetTexture()) } end
emit({ tab = plain(card.Tab:GetText()), lines = lines })`);
	assert.equal(out.tab, '7');
	assert.deepEqual(out.lines, [{ text: 'Mine Chunk of Amber and Copper until 65  20/65', icon: 'item2770' }]);
});

test('"Next step:" names the next step itself in a profession guide', () => {
	const [out] = run(`
at(1)
emit(plain(GF.parts.after.Text:GetText()))`);
	assert.equal(out, 'Next step: Turn on Find Minerals');
});

test('a step whose goals are all left out for the character keeps its title', () => {
	const [out] = run(`
at(9)
emit({ person = GF.parts.person:IsShown(), name = plain(GF.parts.person.Name:GetText()) })`);
	assert.equal(out.person, true);
	assert.match(out.name, /Hand in A Blue Light Bargain/);
});

test('the shopping list: a met row steps back, the count turns success once all are met, a row hovers as its item', () => {
	const [out] = run(`
w.items[2901] = 1
GF.KindHas = function() return true end
at(10)
local f = GF.RegionFrame("shopping")
stub.RunScript(f.Head, "OnClick"); stub.advance(0.2); GF.Layout()
local row = f.Rows[1]
emit({ shown = f:IsShown(), right = f.Head.Right:GetText(), success = same(f.Head.Right, "success"), name = row.Name:GetText(),
	muted = same(row.Name, "textMuted"), tip = hover(row) })`);
	assert.equal(out.shown, true);
	assert.equal(out.right, '1 / 1');
	assert.equal(out.success, true);
	assert.equal(out.name, 'Mining Pick', 'no item colour over the muted name');
	assert.equal(out.muted, true);
	assert.match(out.tip, /1 \/ 1/);
});

test('the tab wears the house glyph (a paired guide one square glyph with a corner badge), the guide list the game\'s icons (a pair\'s two); no level range; Lookup says Professions', () => {
	const [out] = run(`
local b = {}
GF.TabFacts(b, { guideId = "test/mining" })
local l = {}
GF.TabFacts(l, { guideId = "test/level" })
local pair = { category = "Professions", skillLines = { 186, 164 } }
local pg = UI.ProfessionGlyph(pair)
local pa, pa2 = UI.GuideArt(pair)
local sub
for _, r in ipairs(Polestar.Search.Query("Mining", {}) or {}) do if r.kind == "guide" and r.id == "test/mining" then sub = r.subtitle end end
emit({ range = b.psRange or false, icon = b.psIcon, levelRange = l.psRange or false, levelIcon = l.psIcon,
	listArt = UI.GuideArt(Polestar.Guides.Get("test/mining")) or false, pair = { pg, pa, pa2 }, sub = sub or false })`);
	assert.equal(out.range, false);
	assert.equal(out.icon, 'prof-mining', 'chrome: the house glyph, never a client file id');
	assert.equal(out.levelRange, '(1–10)');
	assert.equal(out.levelIcon, 'icon-level', 'a leveling tab keeps its category glyph');
	assert.equal(out.listArt, 'spell2575', 'the guide list keeps the game\'s icon');
	assert.deepEqual(out.pair, ['prof-mining-blacksmithing', 'spell2575', 'spell2018']);
	assert.equal(out.sub, 'Professions · 1-60');
});

test('every profession glyph a tab can ask for is drawn and shipped (tools/media/ui.js -> Media/UI), every shipped pair among them', () => {
	const fs = require('node:fs');
	const path = require('node:path');
	const ROOT = path.join(__dirname, '..');
	const ui = require('../tools/media/ui.js');
	const lua = fs.readFileSync(path.join(ROOT, 'addon/Polestar/UI/UI.lua'), 'utf8');
	const block = /UI\.PROFESSION_GLYPH = \{([^}]*)\}/.exec(lua)[1];
	const map = Object.fromEntries([...block.matchAll(/\[(\d+)\] = "([a-z-]+)"/g)].map(([, l, n]) => [l, n]));
	assert.equal(Object.keys(map).length, 13, 'every profession and Lockpicking');
	const names = ['prof-camping', ...Object.values(map).map((n) => `prof-${n}`)];
	for (const [l, n] of Object.entries(map)) assert.ok(ui.GLYPHS[`prof-${n}`], `skill line ${l}: prof-${n} drawn`);
	const guides = fs.readFileSync(path.join(ROOT, 'addon/Polestar_Guides/Guides.lua'), 'utf8');
	for (const m of guides.matchAll(/skillLines = \{ (\d+), (\d+) \}/g)) {
		const pair = `prof-${map[m[1]]}-${map[m[2]]}`;
		assert.ok(ui.PROF_PAIRS.some(([a, b]) => `prof-${a}-${b}` === pair), `${pair} drawn`);
		names.push(pair);
	}
	for (const n of names) assert.ok(fs.existsSync(path.join(ROOT, 'addon/Polestar/Media/UI', `${n}.tga`)), `${n}.tga shipped`);
	// Every tab glyph is square, a paired guide's too (its second profession a corner badge, never a wider texture).
	for (const n of names) {
		const tga = fs.readFileSync(path.join(ROOT, 'addon/Polestar/Media/UI', `${n}.tga`));
		assert.deepEqual([tga.readUInt16LE(12), tga.readUInt16LE(14)], [32, 32], `${n}.tga is 32 x 32`);
	}
});
