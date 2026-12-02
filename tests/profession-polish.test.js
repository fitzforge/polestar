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
		{ title = "Smelt 10 Copper Bars · keep 5 for Bronze · Professions tab (K by default)", section = 1, goals = { { t = "craft", spell = 2657, spellName = "Smelt Copper", item = 2840, itemName = "Copper Bar", skillLine = 186, count = 10,
			reagents = { { item = 2770, itemName = "Copper Ore", count = 1 } } } } },
		{ title = "Hand in A Blue Light Bargain", section = 1, goals = { { t = "turnin", quest = 7651, title = "A Blue Light Bargain", direct = true, minLevel = 50, npc = 14, npcName = "Someone", map = 1429, x = 30, y = 30 } } },
		{ title = "Buy a Mining Pick", section = 1, goals = { { t = "buy", item = 2901, itemName = "Mining Pick", count = 1, npc = 1250, npcName = "Rachel", map = 1429, x = 45, y = 45 } } },
		{ title = "Craft 5 Bolts of Woolen Cloth", section = 1, goals = { { t = "craft", spell = 2964, spellName = "Bolt of Woolen Cloth", item = 2997, itemName = "Bolt of Woolen Cloth", skillLine = 197, count = 5,
			reagents = { { item = 2592, itemName = "Wool Cloth", count = 3 } } } } },
		{ title = "Smelt Bronze to 65", section = 1, goals = { { t = "craft", spell = 2659, spellName = "Smelt Bronze", item = 2841, itemName = "Bronze Bar", skillLine = 186,
			untilSkill = 65, yellow = 65, grey = 90, reagents = { { item = 2840, itemName = "Copper Bar", count = 1 } } } } },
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
	has('1 train Interface\\AddOns\\Polestar\\Media\\UI\\icon-train'); // Learn Mining: the trainer glyph (the profession's icon is the skill line's alone)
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

test('a gathering skill step is one action row: the step\'s words without "until 65", the count in the count column on its first line, what it yields as its icon (never the profession\'s), no bar, no separate title', () => {
	const [out] = run(`
at(7)
local r = GF.RegionFrame("stretch").Row
local c = r.psCountCol
emit({ rows = rows(), person = GF.parts.person:IsShown(), bar = r.psBar ~= nil and r.psBar:IsShown(),
	count = c:IsShown() and c:GetText() or false, countTop = select(2, c:GetPoint(1)) == r.Text })`);
	const row = out.rows.find((r) => r.region === 'stretch');
	assert.ok(row, `a row in the stretch region: ${JSON.stringify(out.rows)}`);
	assert.equal(row.text, 'Mine Chunk of Amber and Copper');
	assert.equal(out.count, '20/65', 'the count in its own column, never inline where a wrap could split it');
	assert.equal(out.countTop, true, 'on the text\'s first line');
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

test('one action, one row: a step out in the open with one row says it once, in the step\'s words, the header\'s facts under it and where its spell is in its tooltip', () => {
	const [out] = run(`
local function card(n)
	at(n)
	local rs = rows()
	local r = rowOf(rs[1] and rs[1].t)
	return { person = GF.parts.person:IsShown(), n = #rs, text = rs[1] and rs[1].text, icon = rs[1] and rs[1].icon,
		sub = r and r.Sub:IsShown() and plain(r.Sub:GetText()) or false, tip = r and hover(r) or false }
end
emit({ cast = card(2), forge = card(4), two = card(3), smelt = card(8) })`);
	assert.deepEqual([out.cast.person, out.cast.n, out.cast.text, out.cast.icon, out.cast.sub], [false, 1, 'Turn on Find Minerals', 'spell2580', false]);
	assert.match(out.cast.tip, /Professions tab \(K by default\)/, 'where the spell is: the tooltip\'s');
	assert.equal(out.smelt.sub, 'Keep 5 for Bronze', 'the step\'s facts keep to the sub-line, on one line');
	assert.match(out.smelt.tip, /Professions tab \(K by default\)/);
	assert.equal(out.forge.person, false);
	assert.equal(out.forge.text, 'Go to a forge');
	assert.equal(out.forge.icon, 'spell2656', 'the station\'s art stays');
	assert.match(out.forge.sub, /Elwynn Forest/, 'the header\'s where-line');
	assert.equal(out.two.person, true, 'two rows: the header names the step over them');
});

test('a train step\'s row says the level it needs beside the place, and nothing once trained; the tip does not say it again', () => {
	const [out] = run(`
Polestar.RegisterGuide({ id = "test/train", pack = "test", title = "Blacksmithing 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	zone = 947, zoneName = "Azeroth", sections = { { skill = "Blacksmithing", skillLine = 164, from = 75, to = 150 } },
	steps = {
		{ title = "Train Journeyman Blacksmithing", section = 1, note = "Needs level 30.", goals = { { t = "level", level = 30 },
			{ t = "train", skill = "Blacksmithing", skillLine = 164, rank = 2, rankMax = 150, npc = 3355, npcName = "Saru", map = 1429, x = 50, y = 50 } } },
		{ title = "Do it", section = 1, goals = { { t = "note", text = "x" } } },
	} })
E.SetGuide("test/train"); stub.advance(1)
local function state()
	at(1)
	local r = rowOf("train")
	return { person = GF.parts.person:IsShown(), text = r and plain(r.Text:GetText()), sub = r and r.Sub:IsShown() and plain(r.Sub:GetText()) or false,
		tip = GF.parts.card.Tip:IsShown() and plain(GF.parts.card.Tip.Text:GetText()) or false }
end
local before = state()
C.GetSkillLineName = function(line) return line == 164 and "Blacksmithing" or nil end
C.GetSkillRank = function(line) if line == 164 or line == "Blacksmithing" then return 60, 75 end return nil end
stub.world.setLevel(31)
stub.fire("SKILL_LINES_CHANGED"); stub.advance(0.5)
local ready = state()
C.GetSkillRank = function(line) if line == 164 or line == "Blacksmithing" then return 75, 150 end return nil end
stub.fire("SKILL_LINES_CHANGED"); stub.advance(0.5)
emit({ before = before, ready = ready, after = state() })`);
	assert.deepEqual(out.before, { person: false, text: 'Train Journeyman Blacksmithing', sub: 'Elwynn Forest · needs level 30', tip: false });
	assert.deepEqual(out.ready, { person: false, text: 'Train Journeyman Blacksmithing', sub: 'Elwynn Forest', tip: false }, 'old enough: the step\'s words, never its trainer\'s name');
	assert.equal(out.after.sub, 'Elwynn Forest', 'trained: the place alone');
	assert.equal(out.after.text, 'Train Journeyman Blacksmithing');
	assert.equal(out.after.tip, false);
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
	assert.match(out[0].text, /^Get Mining Pick/);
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
	assert.deepEqual(out.lines, [{ text: 'Mine Chunk of Amber and Copper until 65', icon: 'item2770' }], 'no count column in the list: the line keeps its target');
});

test('"Next step:" names the next step itself in a profession guide', () => {
	const [out] = run(`
at(1)
emit(plain(GF.parts.after.Text:GetText()))`);
	assert.equal(out, 'Next step: Turn on Find Minerals');
});

test('"Next step:" says the next step\'s action without its target: no "until 65", no "to 65"', () => {
	const [out] = run(`
at(6)
local gather = plain(GF.parts.after.Text:GetText())
at(11)
emit({ gather = gather, craft = plain(GF.parts.after.Text:GetText()) })`);
	assert.equal(out.gather, 'Next step: Mine Chunk of Amber and Copper');
	assert.equal(out.craft, 'Next step: Smelt Bronze');
});

test('"Next step:" never says the row again: a next gathering step in the same words is "the same, until N"', () => {
	const [out] = run(`
Polestar.RegisterGuide({ id = "test/sweep", pack = "test", title = "Mining 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	zone = 947, zoneName = "Azeroth", sections = { { skill = "Mining", skillLine = 186, from = 1, to = 125 } },
	steps = {
		{ title = "Mine Copper Veins until 50", section = 1, goals = { { t = "skill", skill = "Mining", skillLine = 186, level = 50 } } },
		{ title = "Mine Copper Veins until 65", section = 1, goals = { { t = "skill", skill = "Mining", skillLine = 186, level = 65 } } },
		{ title = "Mine Tin Veins until 125", section = 1, goals = { { t = "skill", skill = "Mining", skillLine = 186, level = 125 } } },
	} })
E.SetGuide("test/sweep")
stub.advance(1)
at(1)
local first = plain(GF.parts.after.Text:GetText())
at(2)
emit({ first = first, second = plain(GF.parts.after.Text:GetText()) })`);
	assert.equal(out.first, 'Next step: the same, until 65', 'the row says "Mine Copper Veins"; the next step would say it again');
	assert.equal(out.second, 'Next step: Mine Tin Veins', 'other words: the next step\'s own');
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
	assert.equal(out.right, 'All bought');
	assert.equal(out.success, true);
	assert.equal(out.name, 'Mining Pick', 'no item colour over the muted name');
	assert.equal(out.muted, true);
	assert.match(out.tip, /1\/1/);
});

test('the navigator counts a profession step in its skill band ("Mining 65-125 · 2 of 5", compact "65-125 · 2/5"), the guide\'s count on hover; a leveling guide keeps "1 / 1"', () => {
	const [out] = run(`
local g = Polestar.Guides.Get("test/mining")
g.sections[2] = { skill = "Mining", skillLine = 186, from = 65, to = 125 }
for i = 7, 11 do g.steps[i].section = 2 end
g.steps[1].section, g.steps[2].section = nil, nil
local nav = GF.parts.nav
local function count() return plain(nav.Steps.Count:GetText()) end
at(8); local band, guideCount = count(), nav.psCountPlain
at(2); local before = count()
Polestar.Set("ui.compact", true); at(8); local short = count()
Polestar.Set("ui.compact", false)
E.SetGuide("test/level"); stub.advance(1); GF.Render(); GF.Layout()
emit({ band = band, guideCount = guideCount, before = before, short = short, level = count() })`);
	assert.equal(out.band, 'Mining 65-125 · 2 of 5');
	assert.equal(out.guideCount, '8 / 12', 'the guide\'s own count, for the hover');
	assert.equal(out.before, 'Mining · 2 of 2', 'the steps before the first band under its profession');
	assert.equal(out.short, '65-125 · 2/5');
	assert.equal(out.level, '1 / 1');
});

test('the tab wears the house glyph (a paired guide its crafting profession\'s alone), the guide list the game\'s icons (a pair\'s two); no level range; Lookup says Professions', () => {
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
	assert.deepEqual(out.pair, ['prof-blacksmithing', 'spell2575', 'spell2018']);
	assert.equal(out.sub, 'Professions · 1-60');
});

test('every profession glyph a tab can ask for is drawn and shipped (tools/media/ui.js -> Media/UI), square; no paired texture', () => {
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
	for (const n of names) assert.ok(fs.existsSync(path.join(ROOT, 'addon/Polestar/Media/UI', `${n}.tga`)), `${n}.tga shipped`);
	for (const n of names) {
		const tga = fs.readFileSync(path.join(ROOT, 'addon/Polestar/Media/UI', `${n}.tga`));
		assert.deepEqual([tga.readUInt16LE(12), tga.readUInt16LE(14)], [32, 32], `${n}.tga is 32 x 32`);
	}
	// A paired guide wears its crafting profession's glyph: no two-profession texture is drawn or shipped.
	const pairs = fs.readdirSync(path.join(ROOT, 'addon/Polestar/Media/UI')).filter((f) => /^prof-[a-z]+-[a-z]+\.tga$/.test(f) && f !== 'prof-first-aid.tga');
	assert.deepEqual(pairs, []);
});

test('Browse lists profession guides under Gathering, Crafting, Secondary, then Paired guides, by title within each; one naming no profession stays in the Professions folder, first', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
local function reg(id, title, sec, pair)
	Polestar.RegisterGuide({ id = "test/" .. id, pack = "test", title = title, minLevel = id == "lockpicking" and 16 or 1, maxLevel = 60, category = "Professions",
		zone = 947, zoneName = "Azeroth", skillLines = pair, sections = sec and { { skill = title, skillLine = sec, from = 1, to = 300 } } or nil,
		steps = { { title = "Do it", goals = { { t = "note", text = "x" } } } } })
end
reg("tailoring", "Tailoring 1-300", 197); reg("herbalism", "Herbalism 1-300", 182); reg("alchemy", "Alchemy 1-300", 171)
reg("mining", "Mining 1-300", 186)
reg("cooking", "Cooking 1-300", 185); reg("lockpicking", "Lockpicking 1-300", 633); reg("first-aid", "First Aid 1-300", 129)
reg("mb", "Mining + Blacksmithing 1-300", 186, { 186, 164 }); reg("fc", "Fishing + Cooking 1-300", 356, { 356, 185 })
-- A guide pack's profession guide with no skill line, and Camping (none either, known by what it makes).
reg("packs", "Joe's Tailoring")
Polestar.RegisterGuide({ id = "test/camping", pack = "test", title = "Camping 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	zone = 947, zoneName = "Azeroth", collects = { 279981 }, steps = { { title = "Do it", goals = { { t = "note", text = "x" } } } } })
stub.login()
local out = {}
for _, e in ipairs((Polestar.UI.Picker.Entries("", "All"))) do
	out[#out + 1] = e.kind == "folder" and ("# " .. e.text) or e.guide.title
end
emit(out)` }).emitted[0];
	assert.deepEqual(out, [
		'# Professions', 'Joe\'s Tailoring',
		'# Gathering', 'Herbalism 1-300', 'Mining 1-300',
		'# Crafting', 'Alchemy 1-300', 'Tailoring 1-300',
		'# Secondary', 'Camping 1-300', 'Cooking 1-300', 'First Aid 1-300', 'Lockpicking 1-300',
		'# Paired guides', 'Fishing + Cooking 1-300', 'Mining + Blacksmithing 1-300',
	]);
});

// English plurals of what a step names (KC.Beasts, KC.GatherAction): "X of Y" takes the plural on its head noun.
test('an English plural of "Chunk of Amber" is "Chunks of Amber"; a plain name takes its ending', () => {
	const [out] = run(`
E.StepNodeWants = function() return { { beasts = { { npc = 1, count = 9 }, { npc = 2, count = 3 } } } } end
Polestar.Names = Polestar.Names or {}
Polestar.Names.Npc = function(id) return id == 1 and "Chunk of Amber" or "Durotar Tiger" end
emit(Polestar.KindCraft.Beasts({ index = 7 }))`);
	assert.deepEqual(out, ['Chunks of Amber', 'Durotar Tigers']);
});

// "Next step:" names the first step after this one that the character still has to do: one already met (a level
// reached, a rank trained) the route passes over when it gets there (Engine.StepPasses), in every kind of guide.
test('"Next step:" passes over a step the character already meets (a level reached), in a profession guide and a leveling one', () => {
	const [out] = run(`
Polestar.RegisterGuide({ id = "test/fish", pack = "test", title = "Fishing 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	zone = 947, zoneName = "Azeroth", sections = { { skill = "Fishing", skillLine = 356, from = 75, to = 150 } },
	steps = {
		{ title = "Turn on Find Minerals", section = 1, goals = { { t = "cast", spell = 2580, spellName = "Find Minerals" } } },
		{ title = "Reach level 20", section = 1, goals = { { t = "level", level = 20 } } },
		{ title = "Learn Smelt Tin", section = 1, goals = { { t = "learn", spell = 3304, spellName = "Smelt Tin", skillLine = 186 } } },
	} })
Polestar.RegisterGuide({ id = "test/lvl", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 30, zone = 1429, zoneName = "Elwynn Forest",
	steps = {
		{ title = "Cast it", goals = { { t = "cast", spell = 2580, spellName = "Find Minerals" } } },
		{ title = "Reach level 20", goals = { { t = "level", level = 20 } } },
		{ title = "Talk to Rachel", goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 1250, npcName = "Rachel", map = 1429, x = 45, y = 45 } } },
	} })
local function nextLine(id)
	E.SetGuide(id); stub.advance(1)
	at(1)
	return plain(GF.parts.after.Text:GetText())
end
emit({ prof = nextLine("test/fish"), level = nextLine("test/lvl") })`);
	assert.equal(out.prof, 'Next step: Learn Smelt Tin', 'level 24: "Reach level 20" is met');
	assert.doesNotMatch(out.level, /Reach level 20/, out.level);
	assert.match(out.level, /Rachel|Kobold Camp Cleanup/, out.level);
});

// A skill goal's row wears what it yields or its profession's tool, never the verb's bar chart (GF.SkillArt): a
// fishing step that names no fish wears the Fishing Pole (the Fishing spell's icon is the skill line's), Cooking
// Basic Campfire's fire, First Aid a Linen Bandage.
test('a skill row wears its profession\'s tool where the step names nothing it yields: the Fishing Pole, a campfire, a bandage', () => {
	const [out] = run(`
local function guide(id, skill, line)
	Polestar.RegisterGuide({ id = "test/" .. id, pack = "test", title = skill .. " 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
		zone = 947, zoneName = "Azeroth", sections = { { skill = skill, skillLine = line, from = 75, to = 150 } },
		steps = { { title = "Raise it until 150", section = 1, goals = { { t = "skill", skill = skill, skillLine = line, level = 150 } } },
			{ title = "Do it", section = 1, goals = { { t = "note", text = "x" } } } } })
end
guide("fish", "Fishing", 356); guide("cook", "Cooking", 185); guide("aid", "First Aid", 129)
C.GetSkillRank = function(line) if line == 356 or line == 185 or line == 129 then return 135, 150 end return nil end
local function icon(id)
	E.SetGuide("test/" .. id); stub.advance(1)
	at(1)
	local s = GF.RegionFrame("stretch")
	return s and s:IsShown() and s.Row:IsShown() and tostring(s.Row.Icon:GetTexture()) or false
end
emit({ fish = icon("fish"), cook = icon("cook"), aid = icon("aid") })`);
	assert.deepEqual(out, { fish: 'item6256', cook: 'spell818', aid: 'item1251' });
});
