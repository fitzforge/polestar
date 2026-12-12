'use strict';
// The profession and reputation kinds' regions (Core/KindCraft.lua, UI/GuideFrameKindCraft.lua; docs/ARCHITECTURE.md,
// "Guide kind regions"): a profession guide reads as steps drawn as the leveling view's goal rows. The slim skill
// line; a get step's "Get 265 Wool Cloth" with a row per way (farm it, the Auction House, a vendor), picked like an
// option; a craft step's "Craft Woolen Cape until 115" with the client's skill-up arrow, the crafts to go and Open
// Tailoring; a train step's own rows; the folded shopping list. A reputation guide shows its standing, the turn-in
// and More reputation.
const { test } = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const PROFESSION = `{ id = "test/craft", pack = "test", title = "Tailoring 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Tailoring", skillLine = 197, from = 75, to = 150 } },
	steps = {
		{ title = "Get Wool Cloth", section = 1, note = "Wool Cloth drops from humanoids of level 15-30. The arrow takes you to the best farm for your level.", goals = {
			{ t = "collect", item = 2592, itemName = "Wool Cloth", count = 288, gather = { min = 15, max = 30 } },
			{ t = "auction", item = 2592, itemName = "Wool Cloth", count = 288 } } },
		{ title = "Coarse Thread", section = 1, goals = { { t = "buy", item = 2320, itemName = "Coarse Thread", count = 72, npc = 1250, npcName = "Rachel" } } },
		{ title = "Bolts", section = 1, goals = { { t = "craft", spell = 2964, spellName = "Bolt of Woolen Cloth", item = 2997, itemName = "Bolt of Woolen Cloth", skillLine = 197, count = 30,
			reagents = { { item = 2592, itemName = "Wool Cloth", count = 3 } } } } },
		{ title = "Woolen Cape to 115", section = 1, goals = { { t = "craft", spell = 2402, spellName = "Woolen Cape", item = 2580, itemName = "Woolen Cape", skillLine = 197,
			untilSkill = 115, yellow = 100, grey = 125,
			reagents = { { item = 2997, itemName = "Bolt of Woolen Cloth", count = 3 }, { item = 2320, itemName = "Coarse Thread", count = 2 } } } } },
		{ title = "Expert Tailoring", section = 1, goals = { { t = "level", level = 20 }, { t = "train", skill = "Tailoring", skillLine = 197, rank = 3, rankMax = 225 } } },
		{ title = "Get Strange Dust", section = 1, goals = {
			{ t = "collect", item = 10940, itemName = "Strange Dust", count = 25, gather = { skill = "Enchanting", skillLine = 333, rank = 1, min = 1, max = 20 } },
			{ t = "auction", item = 10940, itemName = "Strange Dust", count = 25 } } },
	} }`;

const script = (setup, body, guide = PROFESSION, id = 'test/craft') => `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(24)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${guide})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.GetSkillRank = function(line) if line == 197 or line == "Tailoring" then return 87, 150 end return nil end
C.GetSkillLineName = function(line) return line == 197 and "Tailoring" or nil end
w.items[2592] = 58; w.bank[2592] = 10; w.items[2997] = 10; w.items[2320] = 12
local E = Polestar.Engine
-- The farm spot's numbers (Own.farmView over the guide's spawns): 200 minutes for what the step still needs, at
-- Blackrock Grunts in Elwynn Forest.
E.KindAccess.farm = function(goal) if goal.item == 2592 then return { minutes = 200, kills = 1652 } end end
E.KindAccess.chosen = function(goal) if goal.item == 2592 and goal.t == "collect" then return { npc = 436, npcName = "Blackrock Grunt", map = 1429 } end end
${setup}
E.SetGuide(${JSON.stringify(id)})
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local function at(n) E.Goto(n); stub.advance(0.5) end
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
${body}`;

const run = (setup, body, guide, id) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: script(setup, body, guide, id) }).emitted[0];

// The get region's rows as the window shows them: the item's, then its ways.
const GET_ROWS = `
local function getRows()
	local f, out = GF.RegionFrame("get"), {}
	for _, r in ipairs(f and f.List or {}) do
		-- "Pick one way", the ways' first line: on the row it heads the ways of (D11).
		if r:IsShown() and r.psMeasure then
			out[#out].pick = plain(r.Text:GetText())
		elseif r:IsShown() then
			out[#out + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false, way = r.psWay and r.psWay.way or false,
				on = r.psDot and r.psDot:IsShown() or false, button = r.psButton and r.psButton:IsShown() and r.psButton.Label:GetText() or false }
		end
	end
	return out
end`;

test('the models: the slim skill, no trainer line, a get step\'s ways, the section\'s shopping list', () => {
	const out = run('', `
local view = E.GetStepView(E.GetStepIndex())
local meter, get, shop = E.KindModel("meter", view, "profession"), E.KindModel("get", view, "profession"), E.KindModel("shopping", view, "profession")
local it = get.items[1]
local ways = {}
for _, w in ipairs(it.ways) do ways[#ways + 1] = { way = w.way, current = w.current, verb = w.verb or false, npc = w.npc or false, minutes = w.minutes or false, rate = w.rate or false, toGet = w.toGet or false } end
local rows = {}
for _, r in ipairs(shop.rows) do rows[#rows + 1] = { item = r.item, need = r.need, have = r.have, way = r.way } end
emit({ meter = { value = meter.value, max = meter.max, learned = meter.learned, ticks = meter.ticks or false, line = meter.line or false },
	trainer = E.KindModel("trainer", view, "profession") or false, stretch = E.KindModel("stretch", view, "profession") or false,
	item = { need = it.need, have = it.have, done = it.done }, ways = ways, covers = get.covers, rows = rows, buy = shop.buy })`);
	assert.deepEqual(out.meter, { value: 87, max: 150, learned: true, ticks: false, line: false });
	assert.equal(out.trainer, false, 'training is a step of its own');
	assert.equal(out.stretch, false, 'the craft row belongs to the craft step');
	// 265 of the step's 288 once the crafts made to 87 are counted; 58 in the bags.
	assert.deepEqual(out.item, { need: 265, have: 58, done: false });
	// A farm longer than 45 minutes is bought: the Auction House is the way taken, with nothing asked first.
	assert.deepEqual(out.ways, [
		{ way: 'gather', current: false, verb: 'farm', npc: 'Blackrock Grunt', minutes: 200, rate: 62, toGet: false },
		{ way: 'buy', current: true, verb: false, npc: false, minutes: false, rate: false, toGet: 197 },
	]);
	assert.deepEqual(out.covers, [1, 2]);
	assert.deepEqual(out.rows.map((r) => [r.item, r.need, r.way]), [[2592, 265, 'buy'], [2320, 48, 'vendor'], [10940, 25, 'buy']]);
	assert.deepEqual(out.buy.map((b) => [b.item, b.count]), [[2592, 197], [10940, 25]]);
});

test('a get step in the window: the item\'s row with its count once, a row per way picked like an option', () => {
	const out = run('', `${GET_ROWS}
GF.Layout(); stub.advance(1)
local function shown(id) local f = GF.RegionFrame(id); return f and f:IsShown() or false end
emit({ regions = { meter = shown("meter"), stretch = shown("stretch"), get = shown("get"), shopping = shown("shopping") },
	person = GF.parts.person:IsShown(), rows = getRows(), meter = { name = GF.RegionFrame("meter").Name:GetText(), value = GF.RegionFrame("meter").Value:GetText(),
	max = GF.RegionFrame("meter").Max:GetText(), h = GF.RegionFrame("meter"):GetHeight() } })`);
	assert.deepEqual(out.regions, { meter: true, stretch: false, get: true, shopping: true });
	assert.equal(out.person, false, 'the get rows stand for every goal of the step');
	assert.deepEqual(out.meter, { name: 'Tailoring', value: '87', max: '/150', h: 26 }, 'one slim line, N/M');
	assert.equal(out.rows.length, 3);
	assert.match(out.rows[0].text, /^Get Wool Cloth$/, 'the number once: in its column, not the text');
	assert.deepEqual([out.rows[0].sub, out.rows[0].pick], [false, 'Pick one way']);
	assert.deepEqual(out.rows[1], { text: 'Farm it', sub: 'Blackrock Grunt  ·  Elwynn Forest  ·  about 62 an hour', way: 'gather', on: false, button: 'Guide me' });
	assert.deepEqual(out.rows[2], { text: 'Buy it at the Auction House', sub: '197 more', way: 'buy', on: true, button: 'Guide me' },
		'away from an Auction House the button leads the arrow there');
});

// Super compact: the skill is a plain line right over the goal, out of the card, as the journey's: its glyph and
// name, the value and the cap at the right edge, and under them a bar the whole width. The card holds the get step
// alone: the star on its right edge on its middle, the item's count a glyph gap (8) before the star's glyph, at the
// skill's numbers' size. The card is one ground (a pill on the pill bar); the skill's line on none.
test('super compact: the skill is a plain line with its bar right over the get step, which is the pill alone', () => {
	const out = run('Polestar.Set("ui.minimal", true)', `
local function size(fs) local _, s = fs:GetFont(); return s end
local function pillOn(f) local pp = rawget(f, "psPill"); return pp and pp.ground.top:IsShown() and (pp.ground.psRound and "round" or "square") or false end
local function bar()
	GF.Layout(); stub.advance(1); GF.Layout()
	local card, body, star = GF.parts.card, GF.parts.body, GF.mini.Menu
	local meter, get = GF.RegionFrame("meter"), GF.RegionFrame("get")
	local p, rel, rp, x = star:GetPoint(1)
	local _, _, _, gInset = get:GetPoint(2)
	local row = get.List[1]
	local _, _, _, cntX = row.psCountCol:GetPoint(2)
	local _, mrel, _, _, my = meter:GetPoint(1)
	local _, _, _, _, cy = card:GetPoint(1)
	local mp, _, mrp, mx = meter.Max:GetPoint(1)
	local bp, _, _, bx, by = meter.Bar:GetPoint(1)
	local m = GF.RegionModel("meter")
	-- From the card's right edge (negative: left of it).
	local glyph = x - star:GetWidth() / 2 - star.Icon:GetWidth() / 2
	return { star = p .. " " .. (rel == card and "card" or "other") .. " " .. rp .. " " .. x,
		countGap = glyph - (gInset + cntX),
		line = { mrel == body, my - meter:GetHeight() == cy, plain(meter.Name:GetText()), meter.Value:GetText(), meter.Max:GetText(), mp .. " " .. mrp .. " " .. mx },
		bar = { bp, bx, by, meter.Bar:IsShown(), meter.Bar:GetWidth() == card:GetWidth() - 2 * bx, math.abs(meter.Bar.Fill:GetWidth() - meter.Bar:GetWidth() * m.frac) < 0.01 },
		sizes = { size(meter.Value), size(meter.Max), size(row.psCountCol) },
		card = pillOn(card), meter = pillOn(meter), get = pillOn(get) }
end
local res = {}
res.slim = bar()
Polestar.Set("ui.minimalPill", true)
res.pill = bar()
Polestar.Set("ui.minimal", false)
GF.Layout(); stub.advance(1)
local _, mrel = GF.RegionFrame("meter"):GetPoint(1)
res.full = mrel == GF.parts.card
emit(res)`);
	for (const [name, bar] of [['slim', out.slim], ['pill', out.pill]]) {
		assert.equal(bar.star, 'RIGHT card RIGHT -11', `${name}: the star on the card's right edge, on its middle`);
		assert.equal(bar.countGap, 8, `${name}: the item's count a glyph gap before the star`);
		assert.deepEqual(bar.line, [true, true, 'Tailoring', '87', '/150', 'RIGHT TOPRIGHT -14'], `${name}: the skill's line out of the card, right over it, its numbers at the right edge`);
		assert.deepEqual(bar.bar, ['TOPLEFT', 14, -24, true, true, true], `${name}: under it the bar the whole width, filled to the skill's progress`);
		assert.equal(new Set(bar.sizes).size, 1, `${name}: the skill's numbers at the count's size (${bar.sizes})`);
	}
	assert.deepEqual([out.slim.card, out.slim.meter, out.slim.get], ['square', false, false], 'the slim bar: one square ground, the card\'s; the skill\'s line on none');
	assert.deepEqual([out.pill.card, out.pill.meter, out.pill.get], ['round', false, false], 'the pill bar: one pill, the card\'s; the skill\'s line on none');
	assert.equal(out.full, true, 'the full window: the skill line in the card again');
});

test('the Auction House way names the addon its price came from; a search of the player\'s own reads "at your last search"', () => {
	const out = run(`TSM_API = { GetCustomPriceValue = function(_, s) if s == "i:2592" then return 10 end end }`, `${GET_ROWS}
GF.Layout(); stub.advance(1)
local tsm = getRows()[3].sub
Polestar.Materials.NoteSearch(2592, { { price = 12, quantity = 500 } })
E.RequestUpdate(); stub.advance(1); GF.Layout(); stub.advance(1)
emit({ tsm = tsm, search = getRows()[3].sub, money = Polestar.MoneyText(197 * 10), own = Polestar.MoneyText(197 * 12) })`);
	assert.equal(out.tsm, `197 more, about ${out.money} from TSM`);
	assert.equal(out.search, `197 more, about ${out.own} at your last search`);
});

test('a way row\'s click picks it: the item takes that way, the arrow follows its goal, and the pick is kept', () => {
	const out = run('', `${GET_ROWS}
GF.Layout(); stub.advance(1)
local farm = GF.RegionFrame("get").List[3] -- after the item's row and "Pick one way"
farm:Click()
stub.advance(0.5); GF.Layout(); stub.advance(0.5)
local pick = Polestar.Materials.Pick("test/craft", 2592)
local view = E.GetStepView(E.GetStepIndex())
local saved = PolestarCharDB.materials.guides["test/craft"]
local picked = { pick = pick or false, rows = getRows(), applies = view.goals[1].status ~= "na", auction = view.goals[2].status, pad = farm.psPadLabel,
	saved = saved and saved.ways and { [2592] = saved.ways[2592] } or false, mode = saved and saved.mode or false }
-- Another guide, then this one again: the pick still holds.
Polestar.RegisterGuide({ id = "test/other", pack = "test", title = "Other", minLevel = 1, maxLevel = 60, category = "Professions",
	steps = { { title = "Bolts", goals = { { t = "craft", spell = 2964, spellName = "Bolt of Woolen Cloth", item = 2997, itemName = "Bolt of Woolen Cloth", skillLine = 197, count = 1 } } } } })
E.SetGuide("test/other"); stub.advance(1)
E.SetGuide("test/craft"); stub.advance(1); GF.Layout(); stub.advance(0.5)
local back = getRows()
-- The Auction House row picked: the pick changes and is kept the same way.
GF.RegionFrame("get").List[4]:Click()
stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit({ picked = picked, back = { back[2].on, back[3].on }, again = Polestar.Materials.Pick("test/craft", 2592) or false,
	auction = E.GetStepView(E.GetStepIndex()).goals[2].status })`);
	assert.equal(out.picked.pick, 'gather');
	assert.equal(out.picked.applies, true, 'the farm goal applies now');
	assert.equal(out.picked.auction, 'na');
	assert.deepEqual([out.picked.rows[1].on, out.picked.rows[2].on], [true, false]);
	assert.equal(out.picked.pad, 'Guide me');
	assert.deepEqual(out.picked.saved, { 2592: 'gather' }, 'kept per character and guide');
	assert.equal(out.picked.mode, false, 'a pick is the material\'s alone: no way for the whole guide');
	assert.deepEqual(out.back, [true, false], 'the pick holds across a guide switch');
	assert.equal(out.again, 'buy');
	assert.notEqual(out.auction, 'na');
});

// Fitz (0.4.4): each get step asks how to get its material, so the profession guide no longer asks it again in a
// heads-up card, a Materials window or the guide window's menu.
test('a profession guide with a material to gather or buy shows no materials card, no Materials window, and no materials rows in its menu', () => {
	const out = run('', `
local CT, shown = Polestar.UI.ClassToast, {}
local showCard = CT.ShowCard
CT.ShowCard = function(m, ...) shown[#shown + 1] = { kind = m.kind or false, title = m.title or false } return showCard(m, ...) end
-- Past the old card's delay after the guide opened, and again after a guide switch.
stub.advance(10)
E.SetGuide(nil); stub.advance(1); E.SetGuide("test/craft"); stub.advance(10)
local W, got = Polestar.Widgets, nil
local showMenu = W.ShowMenu
W.ShowMenu = function(_, items) got = items end
GF.OpenMenu(CreateFrame("Button", nil, UIParent))
W.ShowMenu = showMenu
local menu = {}
for _, it in ipairs(got or {}) do if it.text then menu[#menu + 1] = it.text end end
emit({ shown = shown, current = CT.current and CT.current.kind or false, window = PolestarMaterials ~= nil, ui = Polestar.UI.Materials ~= nil,
	menu = menu, setting = Polestar.Get("professions.materials") or false })`);
	const cards = Object.values(out.shown);
	assert.ok(!cards.some((c) => c.kind === 'materials' || c.title === 'How do you want to get them?'), JSON.stringify(cards));
	assert.notEqual(out.current, 'materials');
	assert.equal(out.window, false, 'no PolestarMaterials frame');
	assert.equal(out.ui, false);
	const menu = Object.values(out.menu);
	assert.ok(menu.includes('Nearest Tailoring trainer'), menu.join(' | '));
	assert.ok(!menu.some((t) => /materials|Mix/i.test(t)), menu.join(' | '));
	assert.equal(out.setting, false, 'no Options default for the materials');
});

test('saved before 0.4.4: the per-material picks stay, the guide-wide way, the card\'s Later and the Options default go', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'],
		saved: { Polestar: `PolestarDB = { schema = 1, settings = { professions = { materials = "buy", altMaterials = true } } }
PolestarCharDB = { schema = 1, materials = { guides = { ["test/craft"] = { mode = "buy", asked = true, ways = { [2592] = "gather" } }, ["test/later"] = { mode = "mix", asked = true } } } }` },
		script: script('', `${GET_ROWS}
GF.Layout(); stub.advance(1)
local g = PolestarCharDB.materials.guides
emit({ craft = g["test/craft"], later = g["test/later"] or false, pick = Polestar.Materials.Pick("test/craft", 2592) or false, rows = getRows(),
	setting = PolestarDB.settings.professions.materials or false, alts = Polestar.Get("professions.altMaterials") })`),
	}).emitted[0];
	assert.deepEqual(out.craft, { ways: { 2592: 'gather' } });
	assert.equal(out.later, false, 'a guide with no pick left is dropped');
	assert.equal(out.pick, 'gather');
	assert.deepEqual([out.rows[1].on, out.rows[2].on], [true, false], 'the farm stays picked');
	assert.equal(out.setting, false);
	assert.equal(out.alts, true, 'the other characters\' counts setting stays');
});

test('the Auction House way\'s button away from an Auction House leads the arrow to the nearest auctioneer; at one it reads Buy list and searches', () => {
	const out = run('', `${GET_ROWS}
GF.Layout(); stub.advance(1)
local Mt, aimed, searched = Polestar.Materials, {}, {}
E.AimGoal = function(s, gi) aimed[#aimed + 1] = { s, gi } end
Mt.Search = function(item, count) searched[#searched + 1] = { item, count } return true end
local away = getRows()[3].button
local ways = GF.RegionFrame("get").List
local fit = { text = not ways[4].Text:IsTruncated(), sub = not ways[4].Sub:IsTruncated(), width = ways[4].psButton:GetWidth() == ways[3].psButton:GetWidth() }
GF.RegionFrame("get").List[4].psButton:Click()
local awayAimed, awaySearched = #aimed, #searched
local aimedAt = aimed[1] and aimed[1][2] or false
Mt.CanSearch = function() return true end
GF.Render(); GF.Layout(); stub.advance(0.5)
local at = getRows()[3].button
GF.RegionFrame("get").List[4].psButton:Click()
emit({ away = away, fit = fit, awayAimed = awayAimed, awaySearched = awaySearched, aimedAt = aimedAt, at = at, atAimed = #aimed - awayAimed, searched = searched })`);
	assert.equal(out.away, 'Guide me');
	assert.deepEqual(out.fit, { text: true, sub: true, width: true }, 'the button takes no more room than the farm way\'s: the way\'s words keep whole');
	assert.equal(out.awayAimed, 1, 'away from an Auction House the click leads the arrow');
	assert.equal(out.aimedAt, 2, 'to the step\'s auction goal: the nearest auctioneer of the character\'s side');
	assert.equal(out.awaySearched, 0);
	assert.equal(out.at, 'Buy list');
	assert.equal(out.atAimed, 0, 'at the Auction House the click searches instead');
	assert.deepEqual(out.searched, [[2592, 197]]);
});

test('a click on the folded shopping list opens it at once, with no other render', () => {
	const out = run('', `
GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("shopping")
f.Head:Click()
local n, shown = f.psN, f.Rows[1] and f.Rows[1]:IsShown() or false
local buy = f.Buy:IsShown()
f.Head:Click()
emit({ n = n, shown = shown, buy = buy, closed = f.psN })`);
	assert.equal(out.n, 3, 'the section\'s three materials');
	assert.equal(out.shown, true);
	assert.equal(out.buy, true, 'and Buy the whole list');
	assert.equal(out.closed, 0, 'a second click folds it');
});

test('a short farm says the minutes for the rest; a disenchant way says the green items\' levels', () => {
	const short = run('E.KindAccess.farm = function(goal) if goal.item == 2592 then return { minutes = 30, kills = 200 } end end', `${GET_ROWS}
GF.Layout(); stub.advance(1)
emit({ rows = getRows() })`);
	assert.equal(short.rows[1].sub, 'Blackrock Grunt  ·  Elwynn Forest  ·  about 30 min for the rest');
	assert.equal(short.rows[1].on, true, 'a short farm is farmed');
	// An enchanter (the disenchant way needs Enchanting).
	const ENCHANTER = 'local rank0 = C.GetSkillRank; C.GetSkillRank = function(line) if line == 333 or line == "Enchanting" then return 50, 75 end return rank0(line) end';
	const dust = run(ENCHANTER, `${GET_ROWS}
at(6); GF.Layout(); stub.advance(1)
emit({ rows = getRows() })`);
	assert.match(dust.rows[0].text, /^Get Strange Dust/);
	assert.deepEqual([dust.rows[1].text, dust.rows[1].sub, dust.rows[1].button], ['Disenchant green armour', 'Requires Level 1-20', false]);
	assert.equal(dust.rows[2].text, 'Buy it at the Auction House');
});

// A gather way needs its profession (from a first-timer's read of Mining + Blacksmithing's "Get 24 Heavy Leather",
// which offered "Kill and skin it" to a character without Skinning): without Enchanting the dust's only way is the
// Auction House, it is the way taken, and an old pick to gather it no longer holds. With Enchanting both ways show.
test('a gather way is offered only to a character with its profession', () => {
	const model = `
at(6); GF.Layout(); stub.advance(1)
local get = E.KindModel("get", E.GetStepView(6), "profession")
local ways = {}
for _, w in ipairs(get.items[1].ways) do ways[#ways + 1] = { way = w.way, current = w.current and true or false } end
local texts = {}
for _, r in ipairs(getRows()) do texts[#texts + 1] = r.text end
emit({ ways = ways, texts = texts })`;
	const none = run('Polestar.Materials.SetWay("test/craft", 10940, "gather")', `${GET_ROWS}${model}`);
	assert.deepEqual(none.ways, [{ way: 'buy', current: true }], 'only the Auction House, taken despite the old gather pick');
	assert.ok(!none.texts.some((t) => /Disenchant/.test(t || '')), `no disenchant row: ${none.texts.join(' / ')}`);
	const enchanter = run('local rank0 = C.GetSkillRank; C.GetSkillRank = function(line) if line == 333 or line == "Enchanting" then return 50, 75 end return rank0(line) end', `${GET_ROWS}${model}`);
	assert.deepEqual(enchanter.ways.map((w) => w.way), ['gather', 'buy'], 'an enchanter is offered both');
});

test('Self-Found: no Auction House way; a vendor step is the item\'s own row, "Buy it from Rachel" under it, with Guide me', () => {
	const sf = run('C_PlayerInfo = C_PlayerInfo or {}; C_PlayerInfo.IsSelfFoundActive = function() return true end', `${GET_ROWS}
GF.Layout(); stub.advance(1)
emit({ rows = getRows() })`);
	assert.equal(sf.rows.length, 1, 'one way: the item\'s row is its row');
	assert.equal(sf.rows[0].way, 'gather');
	assert.doesNotMatch(String(sf.rows[0].sub), /Pick one way/, 'nothing to pick');
	const vendor = run('', `${GET_ROWS}
at(2); GF.Layout(); stub.advance(1)
emit({ rows = getRows(), person = GF.parts.person:IsShown() })`);
	assert.equal(vendor.rows.length, 1);
	assert.match(vendor.rows[0].text, /^Get Coarse Thread$/, 'the thread the crafts made to 87 used is left out');
	assert.match(vendor.rows[0].sub, /^Buy it from Rachel/);
	assert.equal(vendor.rows[0].way, 'vendor');
	assert.equal(vendor.rows[0].button, 'Guide me');
	assert.equal(vendor.person, false);
});

test('a lone Auction House way folded into the item\'s row says the way, never what is left again (the count column says it)', () => {
	const out = run('', `${GET_ROWS}
at(6); GF.Layout(); stub.advance(1)
emit({ rows = getRows() })`);
	assert.equal(out.rows.length, 1, 'no Enchanting: the Auction House is the one way');
	assert.deepEqual([out.rows[0].text, out.rows[0].sub, out.rows[0].way], ['Get Strange Dust', 'Buy it at the Auction House', 'buy']);
});

// (The stub measures a colour code as text: "Buy it from Rachel" needs a 480 px window here, and at 340 its sub-line
// would wrap beside "Guide me" while the row's text keeps to two lines.)
test('a row\'s Guide me gives way to its glyph where its label would wrap the sub-line under the row onto a second line', () => {
	const out = run('', `
local function vendorRow()
	for _, r in ipairs(GF.RegionFrame("get").List) do if r:IsShown() and r.psWay and r.psWay.way == "vendor" then return r end end
end
local function state()
	local r = vendorRow()
	return { label = r.psButton.Label:IsShown(), subLines = r.Sub:GetNumLines(), textLines = r.Text:GetNumLines() }
end
Polestar.Set("ui.width", 480); stub.advance(0.5)
at(2); GF.Layout(); stub.advance(1)
local wide = state()
Polestar.Set("ui.width", 340); stub.advance(0.5); GF.Layout(); stub.advance(1)
local narrow = state()
Polestar.Set("ui.width", 480); stub.advance(0.5); GF.Layout(); stub.advance(1)
emit({ wide = wide, narrow = narrow, back = state() })`);
	assert.deepEqual(out.wide, { label: true, subLines: 1, textLines: 1 }, '"Guide me" with room for "Buy it from Rachel" on one line');
	assert.equal(out.narrow.label, false, 'the glyph alone where the label would wrap the sub-line');
	assert.deepEqual([out.narrow.subLines, out.narrow.textLines <= 2], [1, true], 'the sub-line on one line; the row\'s text within its two: the sub-line made the call');
	assert.deepEqual(out.back, out.wide, 'the label comes back with the room');
});

test('a craft step: one row, the recipe\'s icon, "Craft Woolen Cape" with the skill toward 115 in the count column, the crafts to go and Open Tailoring', () => {
	const out = run('', `
at(4); GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("stretch")
local r = f.Row
emit({ shown = f:IsShown(), text = plain(r.Text:GetText()), sub = plain(r.Sub:GetText()), open = r.psOpen:IsShown() and r.psOpen.Label:GetText() or false,
	count = r.psCountCol and r.psCountCol:IsShown() and r.psCountCol:GetText() or false,
	person = GF.parts.person:IsShown(), get = GF.RegionFrame("get") and GF.RegionFrame("get"):IsShown() or false })`);
	assert.equal(out.shown, true);
	assert.match(out.text, /^Craft Woolen Cape(  \S+)?$/, 'no "until 115": the count says it');
	assert.equal(out.count, '87/115');
	assert.equal(out.sub, 'about 36 to go');
	assert.equal(out.open, 'Open Tailoring');
	assert.equal(out.person, false, 'the craft row stands for the step');
	assert.equal(out.get, false);
});

test('crafts made are the recipe\'s casts counted, after what the skill still takes ("about 36 to go · 2 made")', () => {
	const out = run('', `
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "Cast-1", 2402)
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "Cast-2", 2402)
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "Cast-3", 2964)
stub.advance(0.5)
at(4); GF.Layout(); stub.advance(1)
local m = E.KindModel("stretch", E.GetStepView(4), "profession")
emit({ made = m.made, left = m.left, sub = plain(GF.RegionFrame("stretch").Row.Sub:GetText()) })`);
	assert.equal(out.made, 2, 'Woolen Cape cast twice; the bolt is another recipe');
	assert.equal(out.left, 36);
	assert.match(out.sub, /^about 36 to go +· +2 made$/);
});

const ATLAS_ART = `C_Texture = { GetAtlasInfo = function(name)
	if name == "Professions-Icon-Skill-High" or name == "Professions-Icon-Skill-Medium" or name == "Professions-Icon-Skill-Low" then
		return { width = 13, height = 15, file = 4417031 } end end }`;
const CRAFT_TEXT = `
at(4); GF.Layout(); stub.advance(1)
emit({ text = GF.RegionFrame("stretch").Row.Text:GetText() })`;

test('the recipe\'s colour is the client\'s own skill-up arrow after its name; our chevron where the client has none; none for grey', () => {
	const art = run(ATLAS_ART, CRAFT_TEXT);
	assert.match(art.text, /\|A:Professions-Icon-Skill-High:15:13\|a/, 'orange at 87, below yellow (100)');
	const own = run('', CRAFT_TEXT);
	assert.match(own.text, /\|T[^|]*chevron-up[^|]*\|t/);
	const yellow = run(`${ATLAS_ART}; C.GetSkillRank = function(line) if line == 197 or line == "Tailoring" then return 105, 150 end return nil end`, CRAFT_TEXT);
	assert.match(yellow.text, /Professions-Icon-Skill-Medium/);
	const grey = run(`${ATLAS_ART}
GetSpellInfo = function(id) if id == 2402 then return "Woolen Cape" end end
C_Spell = nil
GetNumTradeSkills = function() return 1 end
GetTradeSkillInfo = function(i) return "Woolen Cape", "trivial" end`, CRAFT_TEXT);
	assert.doesNotMatch(grey.text, /\|A:|\|T/, 'the trade skill window says grey: no arrow');
});

// What the arrow means: a line of the row's tooltip under the row's words, in the arrow's colour; none without an arrow.
const COLOUR_TIP = `
at(4); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
r:GetScript("OnEnter")(r)
local note = false
for _, l in ipairs(GameTooltip.lines or {}) do if l:find("craft") and l:find("point") then note = l end end
emit({ note = note, shown = GameTooltip:IsShown() and GameTooltip:GetOwner() == r })`;

test('the arrow says what its colour means on hover: every craft, most crafts or few crafts give a point', () => {
	const orange = run(ATLAS_ART, COLOUR_TIP);
	assert.deepEqual(orange, { note: 'Orange: every craft gives a point', shown: true });
	const yellow = run(`${ATLAS_ART}; C.GetSkillRank = function(line) if line == 197 or line == "Tailoring" then return 105, 150 end return nil end`, COLOUR_TIP);
	assert.equal(yellow.note, 'Yellow: most crafts give a point');
	const green = run(`${ATLAS_ART}; C.GetSkillRank = function(line) if line == 197 or line == "Tailoring" then return 114, 150 end return nil end`, COLOUR_TIP);
	assert.equal(green.note, 'Green: few crafts give a point');
	const grey = run(`${ATLAS_ART}
GetSpellInfo = function(id) if id == 2402 then return "Woolen Cape" end end
C_Spell = nil
GetNumTradeSkills = function() return 1 end
GetTradeSkillInfo = function(i) return "Woolen Cape", "trivial" end`, COLOUR_TIP);
	assert.equal(grey.note, false, 'no arrow, no line');
});

test('Open Tailoring: the click is a secure spell button outside the guide window, over the row\'s button', () => {
	const out = run('', `
at(4); GF.Layout(); stub.advance(1)
local slot = GF.RegionFrame("stretch").Row.psOpen
slot:GetScript("OnUpdate")(slot, 1)
local b = _G.PolestarOpenProfession
local under = false
local p = b and b:GetParent()
while p do if p == GF.frame then under = true end p = p:GetParent() end
emit({ shown = slot:IsShown(), text = slot.Label:GetText(), secure = b ~= nil, under = under, spell = b and b:GetAttribute("spell") or false })`);
	assert.deepEqual(out, { shown: true, text: 'Open Tailoring', secure: true, under: false, spell: 'Tailoring' });
});

test('Open Tailoring\'s secure button goes when Polestar hides, and after a fight that kept it from moving', () => {
	const out = run('', `
at(4); GF.Layout(); stub.advance(1)
local slot = GF.RegionFrame("stretch").Row.psOpen
slot:GetScript("OnUpdate")(slot, 1)
local b = _G.PolestarOpenProfession
local before = b:IsShown()
Polestar.SetHidden(true); stub.advance(0.5)
local hidden = b:IsShown()
Polestar.SetHidden(false); stub.advance(0.5); GF.Layout(); slot:GetScript("OnUpdate")(slot, 1)
local back = b:IsShown()
-- In a fight the button cannot move: the window closes, the button stays until the fight ends.
InCombatLockdown = function() return true end
Polestar.Set("ui.shown", false); stub.advance(0.5)
local inFight = b:IsShown()
InCombatLockdown = function() return false end
stub.fire("PLAYER_REGEN_ENABLED"); stub.advance(0.5)
emit({ before = before, hidden = hidden, back = back, inFight = inFight, after = b:IsShown() })`);
	assert.deepEqual(out, { before: true, hidden: false, back: true, inFight: true, after: false });
});

test('a skill not learned yet: "Not learned yet" on the skill line; the craft row says to learn it first, no Open button', () => {
	const out = run('C.GetSkillRank = function() return nil end', `
GF.Layout(); stub.advance(1)
local meter = GF.RegionFrame("meter")
local line = { name = meter.Name:GetText(), value = meter.Value:GetText(), max = meter.Max:GetText(), bar = meter.Bar:IsShown() }
at(4); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
emit({ line = line, sub = plain(r.Sub:GetText()), open = r.psOpen:IsShown(), text = plain(r.Text:GetText()) })`);
	assert.deepEqual(out.line, { name: 'Tailoring', value: '', max: 'Not learned yet', bar: false });
	assert.equal(out.sub, 'Learn Tailoring first');
	assert.equal(out.open, false);
	assert.doesNotMatch(out.text, /\|A:|\|T/, 'no colour before it is learned');
});

test('a train step is the step\'s own rows (the trainer, the arrow on them); its tip is in full under its "i", no fold', () => {
	const out = run('', `
at(5); GF.Layout(); stub.advance(1)
local person, tip = GF.parts.person, GF.parts.tip
local trainLine = GF.RegionFrame("trainer") ~= nil
at(1); GF.Layout(); stub.advance(1)
tip = GF.parts.tip
local first = { text = tip.Text:GetText(), wraps = tip.psOpen, h = tip:GetHeight() }
tip:Click()
stub.advance(0.2)
tip:GetScript("OnEnter")(tip)
emit({ person = person:IsShown() or false, trainLine = trainLine, tipShown = tip:IsShown(), toggle = tip.Toggle:IsShown(),
	icon = tip.Toggle.psIconName, first = first, after = { wraps = tip.psOpen, h = tip:GetHeight() }, x = select(4, tip:GetPoint(1)),
	tooltip = GameTooltip:IsShown() and GameTooltip:GetOwner() == tip or false })`);
	assert.equal(out.trainLine, false, 'no trainer line: training is a step');
	assert.equal(out.tipShown, true);
	assert.equal(out.toggle, true, 'its "i" shows');
	assert.equal(out.icon, 'info');
	assert.equal(out.first.wraps, true, 'in full');
	assert.match(String(out.first.text), /^Wool Cloth drops from humanoids of level 15-30\. The arrow/);
	assert.deepEqual(out.after, { wraps: true, h: out.first.h }, 'a click does not fold it');
	assert.equal(out.tooltip, false, 'no tooltip: the words are on the card');
	assert.equal(out.x, 16, 'set in by the areas\' indent: part of the step\'s task');
});

test('a train step is its one row in the step\'s place, in the step\'s words (the level it needs met)', () => {
	const out = run('', `
at(5); GF.Layout(); stub.advance(1)
local texts = {}
for _, f in ipairs(GF.CardItems()) do if f:IsShown() and f.Text and f.psGoal then texts[#texts + 1] = plain(f.Text:GetText()) end end
emit({ person = GF.parts.person:IsShown(), texts = texts })`);
	assert.equal(out.person, false, 'no header over it');
	assert.deepEqual(out.texts, ['Expert Tailoring']);
});

test('the shopping list: one folded row; opened, the section\'s materials and Buy the whole list', () => {
	const out = run('', `
GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("shopping")
local folded = { right = f.Head.Right:GetText(), rows = f.psN, buy = f.Buy:IsShown() }
f.Head:Click()
stub.advance(0.5); GF.Render(); GF.Layout(); stub.advance(0.5)
local rows = {}
for i = 1, f.psN do rows[i] = { name = plain(f.Rows[i].Name:GetText()), count = f.Rows[i].Count:GetText() } end
local tile = f.Rows[1].Tile
tile:GetScript("OnEnter")(tile)
local itemOn = GameTooltip:IsShown() and GameTooltip:GetOwner() == tile
tile:GetScript("OnLeave")(tile)
emit({ folded = folded, head = f.Head.Text:GetText(), rows = rows, buy = f.Buy:IsShown() and f.Buy.Label:GetText() or false,
	itemOn = itemOn, itemAfter = GameTooltip:IsShown() and GameTooltip:GetOwner() == tile })`);
	assert.deepEqual(out.folded, { right: '3 to buy', rows: 0, buy: false }, 'what is left to get, in words');
	assert.equal(out.head, 'Shopping list');
	assert.deepEqual(out.rows.map((r) => r.count), ['68/265', '12/48', '0/25'], 'N/M as every count');
	assert.equal(out.buy, 'Buy the whole list');
	assert.deepEqual([out.itemOn, out.itemAfter], [true, false], 'the game\'s item tooltip goes as the cursor leaves');
});

test('Buy the whole list at an Auction House that can search starts the search for the first material (Materials.CanSearch)', () => {
	const out = run('', `
GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("shopping")
f.Head:Click()
stub.advance(0.5); GF.Render(); GF.Layout(); stub.advance(0.5)
local Mt, searched = Polestar.Materials, {}
Mt.CanSearch = function() return true end
Mt.Search = function(item, count) searched[#searched + 1] = { item, count } end
f.Buy:Click()
emit({ searched = searched })`);
	assert.equal(out.searched.length, 1, 'one search, at the open Auction House');
	assert.equal(out.searched[0][0], 2592, 'for the list\'s first material, Wool Cloth');
	assert.ok(out.searched[0][1] > 0, 'and what is still to get');
});

// One profession guide per shape: its skills, a tool bought from a vendor and a gathered material (both would
// stand on a shopping list).
const SKILL_GUIDE = (id, title, sections, extra = '') => `{ id = "${id}", pack = "test", title = "${title}", minLevel = 1, maxLevel = 60, category = "Professions"${extra},
	sections = { ${sections} },
	steps = {
		{ title = "Buy a Mining Pick", section = 1, goals = { { t = "buy", item = 2901, itemName = "Mining Pick", count = 1, npc = 1250, npcName = "Rachel" } } },
		{ title = "Get Copper Ore", section = 1, goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 40, gather = { skill = "Mining", skillLine = 186, rank = 1 } } } },
	} }`;
const MINING = SKILL_GUIDE('test/mining', 'Mining 1-65', '{ skill = "Mining", skillLine = 186, from = 1, to = 65 }');
const SMITHING = SKILL_GUIDE('test/smithing', 'Blacksmithing 1-75', '{ skill = "Blacksmithing", skillLine = 164, from = 1, to = 75 }');
const MINING_SMITHING = SKILL_GUIDE('test/minesmith', 'Mining and Blacksmithing', '{ skill = "Mining", skillLine = 186, from = 1, to = 65 }', ', skillLines = { 186, 164 }');
const SHOPPING_SHOWN = `GF.Layout(); stub.advance(1); GF.Layout()
emit({ shopping = GF.RegionShown("shopping"), get = GF.RegionShown("get") or GF.RegionShown("meter") })`;

test('a guide that levels one gathering profession (Mining) has no shopping list; a crafting guide and a pair keep it', () => {
	const shown = (setup, guide, id, addons = ['Polestar']) =>
		runAddon({ stubs: ['stub_world.lua'], addons, script: script(setup, SHOPPING_SHOWN, guide, id) }).emitted[0];
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	assert.deepEqual(shown('', MINING, 'test/mining'), { shopping: false, get: true }, 'Mining, standard');
	assert.deepEqual(shown('Polestar.Set("ui.compact", true)', MINING, 'test/mining'), { shopping: false, get: true }, 'Mining, compact');
	assert.deepEqual(shown('Polestar.Set("ui.layout", "atlas")', MINING, 'test/mining', atlas), { shopping: false, get: true }, 'Mining, Atlas');
	assert.equal(shown('', SMITHING, 'test/smithing').shopping, true, 'Blacksmithing keeps it');
	assert.equal(shown('Polestar.Set("ui.layout", "atlas")', SMITHING, 'test/smithing', atlas).shopping, true, 'Blacksmithing in Atlas');
	assert.equal(shown('', MINING_SMITHING, 'test/minesmith').shopping, true, 'Mining + Blacksmithing keeps it');
});

// The longest step titles of the profession guides: a spell step says where its spell is after a " · ".
const SPELL_STEPS = `{ id = "test/spells", pack = "test", title = "Enchanting 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Enchanting", skillLine = 333, from = 1, to = 75 } },
	steps = {
		{ title = "Disenchant your green items until 20 · Disenchant: Professions tab (K by default)", section = 1, goals = {
			{ t = "skill", skill = "Enchanting", skillLine = 333, level = 20, either = true },
			{ t = "task", text = "No green items left to break", either = true } } },
		{ title = "Turn on Find Minerals · Professions tab (K by default)", section = 1, goals = {
			{ t = "cast", spell = 2580, spellName = "Find Minerals" } } },
	} }`;
const SPELL_HEADER = `
local out = {}
for _, n in ipairs({ 1, 2 }) do
	at(n); GF.Render(); GF.Layout(); stub.advance(1); GF.Layout()
	local p = GF.parts.person
	out[n] = { shown = p:IsShown(), name = plain(p.Name:GetText()), where = p.Where:IsShown() and plain(p.Where:GetText()) or false,
		nameCut = p.Name:IsTruncated() or p.Name:GetWidth() + 0.5 < p.Name:GetUnboundedStringWidth(),
		whereCut = p.Where:IsShown() and (p.Where:IsTruncated() or p.Where:GetWidth() + 0.5 < p.Where:GetUnboundedStringWidth()) or false }
	-- One action, one row (the step's only goal): the row says the title; where its spell is, its tooltip.
	local r = GF.rows[1]
	out[n].row = r:IsShown() and { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false, cut = r.Text:IsTruncated() or r.Sub:IsTruncated(), tip = r.psWhereTip or false } or false
	out[n].headerTip = p.psWhereTip or false
end
emit(out)`;

test('a profession step\'s title keeps whole: where its spell is goes into the tooltip, never on a line under it, in every mode and in Atlas', () => {
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	for (const [name, setup, addons] of [
		['standard', '', undefined],
		['compact', 'Polestar.Set("ui.compact", true)', undefined],
		['Atlas', 'Polestar.Set("ui.layout", "atlas")', atlas],
		['Atlas compact', 'Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.compact", true)', atlas],
	]) {
		const out = runAddon({ stubs: ['stub_world.lua'], addons: addons || ['Polestar'], script: script(setup, SPELL_HEADER, SPELL_STEPS, 'test/spells') }).emitted[0];
		assert.deepEqual([out[0].shown, out[0].name, out[0].where, out[0].nameCut, out[0].headerTip], [true, 'Disenchant your green items until 20', false, false, 'Disenchant: Professions tab (K by default)'], name);
		assert.equal(out[1].shown, false, `${name}: one action, one row: no header over it`);
		assert.deepEqual(out[1].row, { text: 'Turn on Find Minerals', sub: false, cut: false, tip: 'Professions tab (K by default)' }, name);
	}
});

test('compact: the skill line and the item\'s row, no ways and no shopping list', () => {
	const out = run('Polestar.Set("ui.compact", true)', `${GET_ROWS}
GF.Layout(); stub.advance(1)
emit({ meter = GF.RegionFrame("meter"):IsShown(), rows = getRows(), shopping = GF.RegionFrame("shopping") and GF.RegionFrame("shopping"):IsShown() or false })`);
	assert.equal(out.meter, true);
	assert.equal(out.rows.length, 1);
	assert.equal(out.shopping, false);
});

test('Atlas keeps a profession step\'s rows in the window', () => {
	const out = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }],
		script: script('Polestar.Set("ui.layout", "atlas")', `
GF.Layout(); stub.advance(1); GF.Layout()
emit({ get = GF.RegionFrame("get"):GetParent() == GF.parts.card, meter = GF.RegionFrame("meter"):GetParent() == GF.parts.card,
	shopping = GF.RegionFrame("shopping"):GetParent() == GF.parts.card })`),
	}).emitted[0];
	assert.deepEqual(out, { get: true, meter: true, shopping: true });
});

// A paired guide (`skills Skinning, Leatherworking`, compiled as `skillLines = { 393, 165 }`): the window shows both
// skills on two slim lines; a step reads as for one skill, a craft row of its own skill.
const PAIR = `{ id = "test/pair", pack = "test", title = "Skinning + Leatherworking 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	kind = "profession", skillLines = { 393, 165 },
	sections = { { skill = "Leatherworking", skillLine = 165, from = 20, to = 75 } },
	steps = {
		{ title = "Skin Light Leather (Skinning 50-72)", section = 1, goals = {
			{ t = "collect", item = 2318, itemName = "Light Leather", count = 34, gather = { skill = "Skinning", skillLine = 393, rank = 50 } },
			{ t = "auction", item = 2318, itemName = "Light Leather", count = 34 } } },
		{ title = "Light Armor Kit to 51", section = 1, goals = {
			{ t = "craft", spell = 2152, spellName = "Light Armor Kit", item = 2304, itemName = "Light Armor Kit", skillLine = 165, untilSkill = 51,
				yellow = 30, grey = 60, reagents = { { item = 2318, itemName = "Light Leather", count = 1 } } } } },
		{ title = "Skinning 72-75", section = 1, goals = { { t = "skill", skill = "Skinning", skillLine = 393, level = 75 } } },
		{ title = "Journeyman Skinning", section = 1, goals = { { t = "train", skill = "Skinning", skillLine = 393, rank = 2, rankMax = 150 } } },
		{ title = "Journeyman Leatherworking", section = 1, goals = { { t = "level", level = 10 }, { t = "train", skill = "Leatherworking", skillLine = 165, rank = 2, rankMax = 150 } } },
	} }`;

const pairScript = (setup, body) => `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(24)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${PAIR})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.GetSkillRank = function(line) if line == 393 or line == "Skinning" then return 55, 75 end if line == 165 or line == "Leatherworking" then return 32, 75 end return nil end
C.GetSkillLineName = function(line) return line == 393 and "Skinning" or line == 165 and "Leatherworking" or nil end
w.items[2318] = 20
local E = Polestar.Engine
${setup}
E.SetGuide("test/pair")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local function at(n) E.Goto(n); stub.advance(0.5) end
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " "):gsub("  +", " ")) or s end
${body}`;
const runPair = (setup, body, addons = ['Polestar']) => runAddon({ stubs: ['stub_world.lua'], addons, script: pairScript(setup, body) }).emitted[0];
const RANKS = (a, b) => `C.GetSkillRank = function(line) if line == 393 or line == "Skinning" then return ${a} end if line == 165 or line == "Leatherworking" then return ${b} end return nil end`;

test('a paired guide: GuideKinds.SkillLine and Engine.SkillBar give both skills, gathering first; a single guide one', () => {
	const out = run('', `
local K = Polestar.GuideKinds
local single = { K.SkillLine(Polestar.Guides.Get("test/craft")) }
local a, b = E.SkillBar()
emit({ single = single, singleBar2 = select(2, E.SkillBar()) or false, singleLine = a.line })`);
	assert.deepEqual(out.single, [197]);
	assert.equal(out.singleBar2, false);
	assert.equal(out.singleLine, 197);
	const pair = runPair('', `
local K = Polestar.GuideKinds
local lines = { K.SkillLine(Polestar.Guides.Get("test/pair")) }
local a, b = E.SkillBar()
emit({ lines = lines, bars = { a.line, b.line }, ranks = { a.rank, b.rank }, next = { a.next or false, b.next or false }, kind = E.GuideKind() })`);
	assert.deepEqual(pair.lines, [393, 165]);
	assert.deepEqual(pair.bars, [393, 165]);
	assert.deepEqual(pair.ranks, [55, 32]);
	assert.deepEqual(pair.next, [75, 51]);
	assert.equal(pair.kind, 'profession');
});

test('a paired guide: two skill lines; the get step\'s gathering way is Skinning\'s; the craft row is Leatherworking\'s', () => {
	const out = runPair('', `
local view = E.GetStepView(1)
local meter, get = E.KindModel("meter", view, "profession"), E.KindModel("get", view, "profession")
local craft = E.KindModel("stretch", E.GetStepView(2), "profession")
local function brief(m) return { name = m.name, value = m.value, max = m.max, learned = m.learned } end
emit({ pair = { brief(meter.pair[1]), brief(meter.pair[2]) }, verb = get.items[1].ways[1].verb, ways = #get.items[1].ways,
	spell = craft.spell, moveOn = craft.moveOn, left = craft.left })`);
	assert.deepEqual(out.pair, [{ name: 'Skinning', value: 55, max: 75, learned: true }, { name: 'Leatherworking', value: 32, max: 75, learned: true }]);
	assert.equal(out.verb, 'skin');
	assert.equal(out.ways, 2);
	assert.equal(out.spell, 'Leatherworking', 'Open Leatherworking, not Open Skinning');
	assert.equal(out.moveOn, 51);
	assert.ok(out.left > 0, 'what is left counts from Leatherworking 32, not Skinning 55');
});

const PAIR_WINDOW = `
GF.Render(); GF.Layout(); stub.advance(1)
local m = GF.RegionFrame("meter")
local rows = {}
for i, r in ipairs(m.PairRows) do
	rows[i] = { shown = r:IsShown(), name = r.Name:GetText(), value = r.Value:GetText(), max = r.Max:GetText(), bar = r.Bar:IsShown(), w = r.Name:GetWidth() }
end
emit({ meterShown = m:IsShown(), meterH = m:GetHeight(), rows = rows, single = m.Name:IsShown(),
	xp = GF.xp.psHas and plain(GF.xp.Text:GetText()) or false })`;

test('a paired guide, in the window: two slim lines stacked, the bars in one column; the XP row leaves them out', () => {
	const out = runPair('', PAIR_WINDOW);
	assert.equal(out.meterShown, true);
	assert.equal(out.single, false, 'the single meter\'s widgets stay quiet');
	assert.deepEqual(out.rows.map((r) => [r.shown, r.name, r.value, r.max, r.bar]), [
		[true, 'Skinning', '55', '/75', true],
		[true, 'Leatherworking', '32', '/75', true],
	]);
	assert.equal(out.rows[0].w, out.rows[1].w, 'one name column: the bars line up');
	assert.equal(out.xp, false, 'no XP or pace line: a profession guide\'s');
	assert.equal(out.meterH, 26 * 2);
	assert.ok(!out.xp || !String(out.xp).includes('Skinning'), 'the lines say the skills, not the XP row');
});

test('a paired guide\'s two skill lines each wear their profession\'s own icon', () => {
	const out = runPair('Polestar.Compat.SpellIcon = function(id) return "spell" .. tostring(id) end', `
GF.Render(); GF.Layout(); stub.advance(1)
local icons = {}
for i, r in ipairs(GF.RegionFrame("meter").PairRows) do icons[i] = tostring(r.Glyph:GetTexture()) end
emit(icons)`);
	assert.deepEqual(out, ['spell8613', 'spell2108'], 'Skinning\'s, then Leatherworking\'s');
});

test('a paired guide, compact: the same two slim lines stacked, as a single guide keeps its one line', () => {
	const out = runPair('Polestar.Set("ui.compact", true)', PAIR_WINDOW);
	assert.deepEqual(out.rows.map((r) => [r.shown, r.name, r.value, r.max, r.bar]), [
		[true, 'Skinning', '55', '/75', true],
		[true, 'Leatherworking', '32', '/75', true],
	]);
	assert.equal(out.meterH, 26 * 2);
	assert.equal(out.xp, false);
});

test('a paired guide, a skill not learned yet: "Not learned yet" at its right, no bar; the craft row says to learn it first', () => {
	const one = runPair(RANKS('55, 75', 'nil'), PAIR_WINDOW);
	assert.deepEqual(one.rows.map((r) => [r.name, r.max, r.bar]), [['Skinning', '/75', true], ['Leatherworking', 'Not learned yet', false]]);
	const none = runPair(RANKS('nil', 'nil'), `
at(2); GF.Render(); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
local maxes = {}
for i, p in ipairs(GF.RegionFrame("meter").PairRows) do maxes[i] = p.Max:GetText() end
emit({ sub = plain(r.Sub:GetText()), open = r.psOpen:IsShown(), maxes = maxes })`);
	assert.equal(none.sub, 'Learn Leatherworking first');
	assert.equal(none.open, false);
	assert.deepEqual(none.maxes, ['Not learned yet', 'Not learned yet']);
});

// A narrow window: every name stays whole (a wide look's font cut "Leatherworking" by a pixel beside its bar).
const PAIR_FIT = `
GF.Render(); GF.Layout(); stub.advance(1)
local m = GF.RegionFrame("meter")
local rows = {}
for i, r in ipairs(m.PairRows) do
	rows[i] = { shown = r:IsShown(), cut = r.Name:IsTruncated(), w = r.Name:GetWidth(), need = r.Name:GetUnboundedStringWidth(), bar = r.Bar:IsShown(),
		maxCut = r.Max:IsTruncated() }
end
emit({ rows = rows, h = m:GetHeight() })`;

test('a paired guide in a narrow window: each skill\'s name keeps whole, the bars giving way before a name is cut', () => {
	for (const width of [240, 260, 280, 320]) {
		const out = runPair(`Polestar.Set("ui.width", ${width})`, PAIR_FIT);
		for (const r of out.rows) {
			assert.equal(r.cut, false, `width ${width}: ${JSON.stringify(out.rows)}`);
			assert.ok(r.w >= r.need, `width ${width}: the name's box holds its text: ${JSON.stringify(out.rows)}`);
		}
	}
});

test('a paired guide, compact, neither skill learned: two lines, each whole, in a narrow window and a wide one', () => {
	for (const width of [260, 700]) {
		const out = runPair(`${RANKS('nil', 'nil')}\nPolestar.Set("ui.compact", true)\nPolestar.Set("ui.width", ${width})`, PAIR_FIT);
		assert.deepEqual(out.rows.map((r) => [r.shown, r.cut, r.maxCut, r.bar]), [[true, false, false, false], [true, false, false, false]], `width ${width}`);
		assert.equal(out.h, 26 * 2);
	}
});

// The window a paired guide shows in each mode and layout: its two lines, a get step's ways, a craft row, no XP row.
const PAIR_STEPS = `
local function shown(id) local f = GF.RegionFrame(id); return f and f:IsShown() and GF.RegionShown(id) or false end
local out = {}
for _, n in ipairs({ 1, 2 }) do
	at(n); GF.Render(); GF.Layout(); stub.advance(1); GF.Layout()
	local m = GF.RegionFrame("meter")
	out[n] = { meter = shown("meter"), rows = m.PairRows[1]:IsShown() and m.PairRows[2]:IsShown(), get = shown("get"), stretch = shown("stretch"),
		xp = GF.xp.psHas and plain(GF.xp.Text:GetText()) or false }
end
emit(out)`;

test('a paired guide in every mode and in Atlas: the two lines in the window, the get step\'s ways and the craft row, no XP or pace line', () => {
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	for (const [name, setup, addons] of [
		['standard', '', undefined],
		['compact', 'Polestar.Set("ui.compact", true)', undefined],
		['Atlas', 'Polestar.Set("ui.layout", "atlas")', atlas],
		['Atlas compact', 'Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.compact", true)', atlas],
	]) {
		const out = runPair(setup, PAIR_STEPS, addons);
		assert.deepEqual(out[0], { meter: true, rows: true, get: true, stretch: false, xp: false }, `${name}, the get step`);
		assert.deepEqual(out[1], { meter: true, rows: true, get: false, stretch: true, xp: false }, `${name}, the craft step`);
	}
});

test('a single-skill guide keeps one line: no pair, the skill in no XP row', () => {
	const out = run('', `
GF.Render(); GF.Layout(); stub.advance(1)
local m = E.KindModel("meter", E.GetStepView(1), "profession")
local f = GF.RegionFrame("meter")
emit({ pair = m.pair or false, shown = f:IsShown(), single = f.Name:IsShown(), rows = f.PairRows[1]:IsShown(), xp = GF.xp.psHas and GF.xp.Text:GetText() or false })`);
	assert.deepEqual([out.pair, out.shown, out.single, out.rows], [false, true, true, false]);
	assert.ok(!out.xp || !String(out.xp).includes('Tailoring'));
});

// A lone way is the item's own row with its count and its Guide me: the count stands left of the button in every
// look and width, never under it (GF.MeasureRow: the region's psButtonRight before the count column, Polestar's
// or Atlas's own).
const COUNT_CLEAR = `
at(2); GF.Layout(); stub.advance(1); GF.Layout()
local function rightOf(f)
	for i = 1, f:GetNumPoints() do local p, _, _, x = f:GetPoint(i); if p == "RIGHT" then return -x end end
end
local out = {}
for _, r in ipairs(GF.RegionFrame("get").List) do
	local b = r.psButton
	local c = (r.psSkinCount and r.psSkinCount:IsShown() and r.psSkinCount) or (r.psCountCol and r.psCountCol:IsShown() and r.psCountCol)
	if r:IsShown() and b and b:IsShown() and c then
		out[#out + 1] = { count = c:GetText(), countRight = rightOf(c), buttonLeft = rightOf(b) + b:GetWidth(), atlas = c == r.psSkinCount }
	end
end
emit(out)`;

const LEVELING_ONE = `{ id = "test/level1", pack = "test", title = "Elwynn Forest", minLevel = 1, maxLevel = 10, zone = 1429, zoneName = "Elwynn Forest",
	steps = { { title = "Murlocs", goals = { { t = "note", text = "x" } } }, { title = "Next", goals = { { t = "note", text = "y" } } } } }`;
// An optional goal's Skip (and Share) stands left of Atlas's count column, never on it (GF.MeasureRow reserves a
// skin's count, r.psSkinCount, before it places them).
test('under Atlas an optional goal\'s Skip stands left of its count column', () => {
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	const out = runAddon({ stubs: ['stub_world.lua'], addons: atlas, script: script('Polestar.Set("ui.layout", "atlas")', `
local T = Polestar.Theme
local hookValue = T.SkinHookValue
T.SkinHookValue = function(name, ...) if name == "guideTakes" then return false end return hookValue(name, ...) end
local view = E.GetStepView
E.GetStepView = function(index, ...)
	local v = view(index, ...)
	if not v or v.index ~= E.GetStepIndex() then return v end
	local copy = {}
	for k, x in pairs(v) do copy[k] = x end
	copy.goals = { { index = 1, optional = true, status = "active", t = "loot", text = "Collect Murloc Fin |cffffffff3/10|r", progress = { cur = 3, max = 10 } } }
	return copy
end
at(1); GF.Layout(); GF.Render(); stub.advance(1); GF.Layout(); stub.advance(1)
local out = false
for _, row in ipairs(T.GuideParts().rows or {}) do
	if row:IsShown() and (row.Text:GetText() or ""):find("Murloc Fin", 1, true) then
		local c = row.psSkinCount
		local _, _, _, sx = row.Skip:GetPoint(1)
		local cx
		for i = 1, c and c:GetNumPoints() or 0 do local p, _, _, x = c:GetPoint(i); if p == "RIGHT" then cx = x end end
		out = { skip = row.Skip:IsShown(), count = c ~= nil and c:IsShown() and c:GetText() or false, skipRight = -sx,
			countLeft = cx and (-cx + c:GetUnboundedStringWidth()) or false }
	end
end
emit(out)`, LEVELING_ONE, 'test/level1') }).emitted[0];
	assert.ok(out && out.skip && out.count === '3/10', JSON.stringify(out));
	assert.ok(out.skipRight >= out.countLeft, `Skip ends at ${out.skipRight} from the edge, left of the count at ${out.countLeft}`);
});

test('a lone way\'s row keeps its count clear of its Guide me: Polestar and Atlas, 340 and 260 px', () => {
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	for (const [name, setup, addons] of [
		['Polestar 340', '', ['Polestar']],
		['Polestar 260', 'Polestar.Set("ui.width", 260)', ['Polestar']],
		['Atlas 340', 'Polestar.Set("ui.layout", "atlas")', atlas],
		['Atlas 260', 'Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.width", 260)', atlas],
	]) {
		const out = runAddon({ stubs: ['stub_world.lua'], addons, script: script(setup, COUNT_CLEAR) }).emitted[0];
		assert.equal(out.length, 1, `${name}: the vendor's row, its count and its button: ${JSON.stringify(out)}`);
		assert.equal(out[0].atlas, name.startsWith('Atlas'), `${name}: the look's own count`);
		assert.ok(out[0].countRight >= out[0].buttonLeft, `${name}: the count (${out[0].count}) ends ${out[0].countRight} from the edge, the button starts ${out[0].buttonLeft}`);
	}
});

const REP = `{ id = "test/rep", pack = "test", title = "Darnassus Reputation", minLevel = 12, maxLevel = 60, category = "Reputation",
	steps = {
		{ title = "Cloth for Darnassus", goals = {
			{ t = "collect", item = 2592, itemName = "Wool Cloth", count = 60 },
			{ t = "accept", quest = 7792, title = "A Donation of Wool", npc = 14725, npcName = "Raedon Duskstriker" },
			{ t = "turnin", quest = 7792, title = "A Donation of Wool", npc = 14725, npcName = "Raedon Duskstriker" },
			{ t = "rep", faction = 69, factionName = "Darnassus", standing = 6 } } },
		{ title = "Shadowglen", goals = { { t = "accept", quest = 456, title = "The Balance of Nature", npc = 2079, npcName = "Conservator Ilthalaine" },
			{ t = "turnin", quest = 456, title = "The Balance of Nature", npc = 2079, npcName = "Conservator Ilthalaine" } } },
	} }`;

test('reputation: the standing meter, the turn-in card with what the bags hand in, More reputation', () => {
	const out = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(24)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${REP})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
w.setRep(69, "Darnassus", 5, 5150, 3000, 9000)
w.items[2592] = 130
local E = Polestar.Engine
E.SetGuide("test/rep")
stub.advance(1)
local view = E.GetStepView(E.GetStepIndex())
local m = E.KindModel("meter", view, "reputation")
local t = E.KindModel("turnin", view, "reputation")
local more = E.KindModel("more", view, "reputation")
emit({ kind = E.GuideKind(), meter = { name = m.name, value = m.value, max = m.max, toNext = m.line.toNext, turnins = m.line.turnins or false },
	turnin = { title = t.title, ready = t.ready, rep = t.rep or false, items = #t.items }, supplies = E.KindModel("supplies", view, "reputation") or false,
	more = more and more[1].title or false })` }).emitted[0];
	assert.equal(out.kind, 'reputation');
	assert.deepEqual(out.meter, { name: 'Darnassus', value: 2150, max: 6000, toNext: 3850, turnins: false }, 'no reputation value known: no "about N turn-ins"');
	assert.deepEqual(out.turnin, { title: 'A Donation of Wool', ready: 2, rep: false, items: 1 });
	assert.equal(out.supplies, false, 'the turn-in card says the items');
	assert.equal(out.more, 'The Balance of Nature');
});

const REP_SIDE = REP.replace(
	'{ t = "rep", faction = 69, factionName = "Darnassus", standing = 6 } } },',
	`{ t = "rep", faction = 69, factionName = "Darnassus", standing = 6 },
			{ t = "accept", quest = 7800, title = "Friend of the Crown", npc = 14725, npcName = "Raedon Duskstriker" },
			{ t = "turnin", quest = 7800, title = "Friend of the Crown", npc = 14725, npcName = "Raedon Duskstriker",
				rewards = { rep = { { faction = 69, value = 500 } } } } } },`,
);
const repRun = (setup, body, guide = REP_SIDE) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(24)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${guide})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
w.setRep(69, "Darnassus", 5, 5150, 3000, 9000)
w.items[2592] = 130
${setup}
local E = Polestar.Engine
E.SetGuide("test/rep")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local view = E.GetStepView(E.GetStepIndex())
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
${body}` }).emitted[0];

test('reputation: More reputation takes in the step\'s own quests that pay the faction; the step has no header or rows left', () => {
	const out = repRun('', `
local more = E.KindModel("more", view, "reputation")
GF.Layout(); stub.advance(1)
local meter, turnin, mf = GF.RegionFrame("meter"), GF.RegionFrame("turnin"), GF.RegionFrame("more")
emit({ first = more[1].title, rep = more[1].rep, current = more[1].current or false, covers = more.covers, next = more[2] and more[2].title or false,
	person = GF.parts.person:IsShown(), rowsShown = mf.psN, right = plain(mf.Rows[1].Right:GetText()),
	value = meter.Value:GetText(), max = meter.Max:GetText(), line = plain(meter.Line:GetText()), check = turnin.Check:IsShown() })`);
	assert.equal(out.first, 'Friend of the Crown');
	assert.equal(out.rep, 500);
	assert.equal(out.current, true);
	assert.equal(out.covers.length, 2, 'its accept and its turn-in leave the card');
	assert.equal(out.next, 'The Balance of Nature');
	assert.equal(out.person, false, 'every goal of the step stands in a region: no header over them');
	assert.match(out.right, /^\+500 once/);
	assert.equal(out.value, '2,150');
	assert.equal(out.max, '/ 6,000');
	assert.equal(out.line, '3,850 to Honored', 'thousands as the client writes them');
	assert.equal(out.check, true, 'a turn-in ready reads with its check');
});

test('reputation: a goal no region stands for reads as the step\'s own row, under the turn-in and over More reputation', () => {
	const talk = REP_SIDE.replace('{ t = "rep", faction = 69,', '{ t = "talk", npc = 14725, npcName = "Raedon Duskstriker" },\n\t\t\t{ t = "rep", faction = 69,');
	const out = repRun('', `
GF.Render(); GF.Layout(); stub.advance(1)
local turnin, more, goals = GF.RegionFrame("turnin"), GF.RegionFrame("more"), GF.parts.goals
local _, turninRel = turnin:GetPoint(1)
local _, moreRel = more:GetPoint(1)
local texts = {}
for _, f in ipairs(GF.CardItems()) do if f:IsShown() and f.Text and f.psGoal then texts[#texts + 1] = plain(f.Text:GetText()) end end
emit({ person = GF.parts.person:IsShown(), turninOnCard = turninRel == GF.parts.card, moreUnderStep = moreRel == goals or moreRel == GF.parts.tip,
	texts = texts })`, talk);
	assert.equal(out.person, true, 'a goal is left: the step\'s header shows');
	assert.equal(out.turninOnCard, true);
	assert.equal(out.moreUnderStep, true, 'More reputation comes after the step\'s rows');
	assert.deepEqual(out.texts, ['Talk to Raedon Duskstriker']);
});

test('reputation, compact: the standing word, how many are ready or short, and no leftover goal rows', () => {
	const out = repRun('Polestar.Set("ui.compact", true)', `
GF.Layout(); stub.advance(1)
local meter, turnin = GF.RegionFrame("meter"), GF.RegionFrame("turnin")
emit({ name = meter.Name:GetText(), right = turnin.LineRight:GetText(), person = GF.parts.person:IsShown(),
	more = GF.RegionFrame("more") and GF.RegionFrame("more"):IsShown() or false })`);
	assert.equal(out.name, 'Friendly', 'the standing, not the faction\'s name');
	assert.equal(out.right, '2 ready');
	assert.equal(out.person, false);
	assert.equal(out.more, false, 'the list itself waits for the standard window');
	const short = repRun('Polestar.Set("ui.compact", true); w.items[2592] = 20', `
GF.Layout(); stub.advance(1)
emit({ right = GF.RegionFrame("turnin").LineRight:GetText() })`);
	assert.equal(short.right, '40 more');
});

// A narrow window: the faction's name keeps whole beside its rank and numbers (a wide look's font cut "Stormwind" by
// a pixel); where the line is short, the cap goes, then the rank, never the name.
test('reputation in a narrow window: the faction\'s name keeps whole, the cap and then the rank giving way', () => {
	for (const width of [220, 240, 260, 280, 320, 400]) {
		const out = repRun(`Polestar.Set("ui.width", ${width})\nw.setRep(69, "Stormwind", 5, 5150, 3000, 9000)`, `
GF.Render(); GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("meter")
emit({ name = f.Name:GetText(), cut = f.Name:IsTruncated(), w = f.Name:GetWidth(), need = f.Name:GetUnboundedStringWidth(),
	max = f.Max:IsShown(), rank = f.Rank:IsShown(), value = f.Value:IsShown() })`);
		assert.equal(out.cut, false, `width ${width}: ${JSON.stringify(out)}`);
		assert.ok(out.w >= out.need, `width ${width}: the name's box holds its text: ${JSON.stringify(out)}`);
		assert.equal(out.value, true, `width ${width}: the value stays`);
		if (width >= 400) assert.deepEqual([out.max, out.rank], [true, true], 'a wide window keeps the cap and the rank');
	}
});

// Icons and tooltips of what the guide's recipes are: the item's where a recipe makes one, else the recipe's own
// spell (an enchant, a smelt, a transmute makes no item); the verb's glyph only where the client gives nothing.
const ENCHANTING = `{ id = "test/enchant", pack = "test", title = "Enchanting 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Enchanting", skillLine = 333, from = 1, to = 75 } },
	steps = {
		{ title = "Enchanting recipes at 25", section = 1, goals = { { t = "learn", spell = 7420, spellName = "Enchant Chest - Inferior Stamina", skillLine = 333, npc = 3606, npcName = "Alanna Raveneye" } } },
		{ title = "Vendor goods", section = 1, goals = { { t = "buy", item = 247786, itemName = "Mote of Magic", count = 32, npc = 1250, npcName = "Jessara Cordell" } } },
		{ title = "Runed Copper Rod", section = 1, goals = { { t = "craft", spell = 7421, spellName = "Runed Copper Rod", item = 6218, itemName = "Runed Copper Rod", count = 1, skillLine = 333,
			reagents = { { item = 6217, itemName = "Copper Rod", count = 1 }, { item = 247786, itemName = "Mote of Magic", count = 1 } } } } },
		{ title = "Enchant Bracer - Inferior Stamina to 25", section = 1, goals = { { t = "craft", spell = 7418, spellName = "Enchant Bracer - Inferior Stamina", skillLine = 333,
			untilSkill = 25, yellow = 20, grey = 25, reagents = { { item = 247786, itemName = "Mote of Magic", count = 1 } } } } },
	} }`;
// The client as the tests need it: icons of the spells and items, and a game tooltip that remembers what it was set
// to (an enchant: link it knows, the spell it was asked for).
const ICONS = `
C_Spell = C_Spell or {}
local SPELL_ICON = { [7418] = 135913, [7420] = 135914, [2402] = 999, Tailoring = 136249 }
C_Spell.GetSpellTexture = function(id) return SPELL_ICON[id] end
w.itemInfo[2580] = { name = "Woolen Cape", icon = 133001 }
w.itemInfo[6218] = { name = "Runed Copper Rod", icon = 133002 }
w.itemInfo[247786] = { name = "Mote of Magic", icon = 133003 }
local KNOWN = { [7418] = true, [7420] = true }
function GameTooltip.SetOwner(self, owner, anchor) self.owner, self.anchor, self.lines, self.link, self.spellID = owner, anchor, {}, nil, nil end
function GameTooltip.SetHyperlink(self, link)
	local id = tonumber(link:match("^enchant:(%d+)$") or "")
	if id and not KNOWN[id] then return end
	self.link = link
end
function GameTooltip.SetSpellByID(self, id) self.spellID = id end
function GameTooltip.NumLines(self) return self.link and 1 or 0 end`;
const ENCHANTER = `
C.GetSkillRank = function(line) if line == 333 or line == "Enchanting" then return 12, 75 end return nil end
C.GetSkillLineName = function(line) return line == 333 and "Enchanting" or nil end`;
const ROW_OF = `
local function rowOf(t) for _, r in ipairs(GF.rows) do if r:IsShown() and r.psGoal and r.psGoal.t == t then return r end end end
local function hover(r) r:GetScript("OnEnter")(r)
	return { link = GameTooltip.link or false, spell = GameTooltip.spellID or false, owner = GameTooltip:GetOwner() == r, shown = GameTooltip:IsShown() } end`;
const enchant = (body, setup = '') => run(`${ICONS}\n${ENCHANTER}\n${setup}`, `${ROW_OF}\n${body}`, ENCHANTING, 'test/enchant');

test('an enchant craft row wears its spell\'s icon and hovers as the recipe (the enchant: link): no item to show', () => {
	const out = enchant(`
at(4); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
emit({ text = plain(r.Text:GetText()), icon = r.Icon:GetTexture(), coord = r.Icon.texCoord, tip = hover(r) })`);
	assert.match(out.text, /^Craft Enchant Bracer - Inferior Stamina(  \S+)?$/);
	assert.equal(out.icon, 135913, 'the spell\'s texture, not the anvil');
	assert.deepEqual(out.coord, [0.08, 0.92, 0.08, 0.92]);
	assert.deepEqual(out.tip, { link: 'enchant:7418', spell: false, owner: true, shown: true });
});

test('an enchant craft row and its tooltip use the client spell name, with the authored name as a fallback', () => {
	const { emitted: [out] } = runAddon({
		before: 'GetLocale = function() return "zhCN" end',
		stubs: ['stub_world.lua'],
		addons: ['Polestar', { name: 'Polestar_zhCN', files: ['Interface.lua'] }],
		script: script(`${ICONS}
${ENCHANTER}
local name = "附魔护腕 - 劣质耐力"
C_Spell.GetSpellName = function(id) if id == 7418 then return name end end
`, `${ROW_OF}
at(4); GF.Layout(); stub.advance(1)
local row = GF.RegionFrame("stretch").Row
local tip = hover(row)
local lines = {}
for _, line in ipairs(GameTooltip.lines) do lines[#lines + 1] = plain(line) end
local text = plain(row.Text:GetText())
name = nil
local fallback = E.KindModel("stretch", E.GetStepView(4), "profession").name
emit({ text = text, lines = lines, link = tip.link, fallback = fallback })
`, ENCHANTING, 'test/enchant'),
	});
	assert.match(out.text, /^制作附魔护腕 - 劣质耐力/);
	assert.ok(out.lines.some((line) => line.startsWith('制作附魔护腕 - 劣质耐力')), 'the tooltip repeats the localized row');
	assert.equal(out.link, 'enchant:7418');
	assert.equal(out.fallback, 'Enchant Bracer - Inferior Stamina');
});

test('a recipe the client has no enchant: link for hovers as its spell\'s own tooltip', () => {
	const out = enchant(`
at(4); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
emit({ tip = hover(r) })`, 'KNOWN[7418] = nil');
	assert.deepEqual(out.tip, { link: false, spell: 7418, owner: true, shown: true });
});

test('an item craft row wears its item\'s icon and the item tooltip, never the spell\'s', () => {
	const out = run(ICONS, `${ROW_OF}
at(4); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
emit({ icon = r.Icon:GetTexture(), tip = hover(r) })`);
	assert.equal(out.icon, 133001, 'the cape\'s icon, the spell\'s 999 is not used');
	assert.deepEqual(out.tip, { link: 'item:2580', spell: false, owner: true, shown: true });
});

test('a craft x1 of an item (the tool first) is an ordinary row: the item\'s icon and tooltip', () => {
	const out = enchant(`
at(3); GF.Layout(); stub.advance(1)
local r = rowOf("craft")
emit({ icon = r.Icon:GetTexture(), tip = hover(r) })`);
	assert.equal(out.icon, 133002);
	assert.deepEqual(out.tip, { link: 'item:6218', spell: false, owner: true, shown: true });
});

test('a learn step of a recipe that makes no item (an enchant) wears the spell\'s icon and hovers as its recipe', () => {
	const out = enchant(`
at(1); GF.Layout(); stub.advance(1)
local r = rowOf("learn")
emit({ text = plain(r.Text:GetText()), icon = r.Icon:GetTexture(), tip = hover(r) })`);
	assert.match(out.text, /Enchant Chest - Inferior Stamina/);
	assert.equal(out.icon, 135914);
	assert.deepEqual(out.tip, { link: 'enchant:7420', spell: false, owner: true, shown: true });
});

// A learn step of a recipe that makes an item shows what its craft row shows, and what the client's own window draws:
// the item's icon and tooltip, never the recipe spell's own (the generic crest of a bolt, a smelt) or a teaching spell's.
// The goals are the shipped guides' own (`makes` is what the compiler writes from the recipe): the first learn of each
// profession, Bolt of Silk Cloth first.
const SHIPPED = fs.readFileSync(path.join(__dirname, '..', 'addon', 'Polestar_Guides', 'Guides.lua'), 'utf8');
function learnSamples() {
	const seen = new Map();
	for (const m of SHIPPED.matchAll(/t = \\?"learn\\?", spell = (\d+), spellName = \\?"([^"\\]*)\\?",(?: npc = \d+, npcName = \\?"[^"\\]*\\?",)?(?: item = \d+, itemName = \\?"[^"\\]*\\?",)? makes = (\d+), skillLine = (\d+)/g)) {
		if (!seen.has(m[4]) || m[1] === '3839') seen.set(m[4], { spell: Number(m[1]), name: m[2], makes: Number(m[3]), line: Number(m[4]) });
	}
	return [...seen.values()];
}

test('a learn step shows the item its recipe makes, as the craft row does: Bolt of Silk Cloth and a recipe of every profession', () => {
	const samples = learnSamples();
	assert.ok(samples.length >= 8, `a sample per profession: ${samples.map((x) => x.line)}`);
	assert.ok(samples.some((x) => x.spell === 3839 && x.makes === 4305), 'Bolt of Silk Cloth is among them');
	const steps = samples.map((x) => `{ title = "Learn ${x.name}", section = 1, goals = { { t = "learn", spell = ${x.spell}, spellName = "${x.name}", makes = ${x.makes}, skillLine = ${x.line}, npc = 3606, npcName = "Trainer" } } }`);
	const guide = `{ id = "test/learns", pack = "test", title = "Tailoring 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Tailoring", skillLine = 197, from = 75, to = 150 } }, steps = { ${steps.join(',\n')} } }`;
	const out = run(`${ICONS}
C_Spell.GetSpellTexture = function() return 136235 end
${samples.map((x) => `w.itemInfo[${x.makes}] = { name = "Made ${x.makes}", icon = ${200000 + x.makes} }`).join('\n')}`, `${ROW_OF}
local rows = {}
for n = 1, ${samples.length} do
	at(n); GF.Layout(); stub.advance(1)
	local r = rowOf("learn")
	rows[n] = { text = plain(r.Text:GetText()), icon = r.Icon:GetTexture(), tip = hover(r) }
end
emit(rows)`, guide, 'test/learns');
	samples.forEach((x, i) => {
		assert.match(out[i].text, new RegExp(`Learn ${x.name}`));
		assert.equal(out[i].icon, 200000 + x.makes, `${x.name}: the item's icon, not the spell's crest`);
		assert.deepEqual(out[i].tip, { link: `item:${x.makes}`, spell: false, owner: true, shown: true }, x.name);
	});
});

test('a material\'s row (Get N Mote of Magic) wears the item\'s icon and the item tooltip', () => {
	const out = enchant(`
at(2); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("get").List[1]
emit({ text = plain(r.Text:GetText()), icon = r.Icon:GetTexture(), tip = hover(r) })`);
	assert.match(out.text, /^Get Mote of Magic/);
	assert.equal(out.icon, 133003);
	assert.deepEqual(out.tip, { link: 'item:247786', spell: false, owner: true, shown: true });
});

test('where the client gives no icon at all, the verb\'s glyph stays (the last resort)', () => {
	const out = enchant(`
SPELL_ICON[7418] = nil
at(4); GF.Layout(); stub.advance(1)
local r = GF.RegionFrame("stretch").Row
emit({ live = r.Icon:GetTexture(), glyph = Polestar.Theme.VerbIcon("craft"), coord = r.Icon.texCoord })`);
	assert.equal(out.live, out.glyph);
	assert.deepEqual(out.coord, [0, 1, 0, 1]);
});

test('a leveling guide keeps its glyphs: learn and collect goals get no recipe art outside a profession guide', () => {
	const out = run(ICONS, `
local goal = { t = "learn", spell = 7420, spellName = "Frostbolt", skillLine = 8 }
E.GuideKind = function() return "leveling" end
emit({ learn = GF.GoalIcon(goal) or false, spell = GF.RecipeSpell(goal) or false, collect = GF.GoalIcon({ t = "collect", item = 2592 }) or false })`);
	assert.deepEqual(out, { learn: false, spell: false, collect: false });
});

test('Open <Profession> without its words (compact) wears the profession\'s own icon and says what it opens on hover; the anvil only where the client has none', () => {
	const body = `${ROW_OF}
at(4); GF.Layout(); stub.advance(1)
local slot = GF.RegionFrame("stretch").Row.psOpen
slot:GetScript("OnUpdate")(slot, 1)
local b = _G.PolestarOpenProfession
b:GetScript("OnEnter")(b)
emit({ words = slot.Label:IsShown(), icon = slot.Icon:GetTexture(), tip = GameTooltip:IsShown() and GameTooltip:GetOwner() == b and GameTooltip.lines[1] or false,
	glyph = Polestar.Theme.VerbIcon("craft") })`;
	const out = run(`${ICONS}\nPolestar.Set("ui.compact", true)`, body);
	assert.equal(out.words, false);
	assert.equal(out.icon, 136249);
	assert.equal(out.tip, 'Open Tailoring');
	const none = run(`${ICONS}\nSPELL_ICON.Tailoring = nil; Polestar.Set("ui.compact", true)`, body);
	assert.equal(none.icon, none.glyph, 'the anvil is the last resort');
});

test('Atlas: the rail\'s node goes on the step\'s title row where the header steps aside, the row in the title\'s size; the skill line heads the window out of the card\'s inset, over the title\'s size, room over it; in compact mode too', () => {
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	for (const [name, setup] of [['Atlas', 'Polestar.Set("ui.layout", "atlas")'], ['Atlas compact', 'Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.compact", true)']]) {
		const out = runAddon({ stubs: ['stub_world.lua'], addons: atlas, script: script(setup, `
GF.Layout(); stub.advance(1); GF.Layout()
local head = GF.TitleRow()
local window = Polestar.Theme.GuideParts().window
local node = false
-- The rail lives in the window's body (its scroll child, #3007).
for _, child in ipairs({ (Polestar.Theme.GuideParts().body or window):GetChildren() }) do
	for _, t in ipairs({ child:GetRegions() }) do
		local _, rel = t:GetPoint(1)
		if head and rel == head.Text and t:IsShown() then node = true end
	end
end
local other = GF.RegionFrame("get").List[2]
local _, size = head.Text:GetFont()
local otherSize = other and other:IsShown() and select(2, other.Text:GetFont()) or 0
local meter = GF.RegionFrame("meter")
local _, nameSize = meter.Name:GetFont()
emit({ head = head == GF.RegionFrame("get").List[1], person = GF.parts.person:IsShown(), node = node, bigger = size > otherSize,
	meterOut = select(4, meter:GetPoint(1)) < 0, meterTitle = nameSize > size, meterTop = select(5, meter:GetPoint(1)) })`) }).emitted[0];
		assert.deepEqual(out, { head: true, person: false, node: true, bigger: true, meterOut: true, meterTitle: true, meterTop: -8 }, name);
	}
});

test('Atlas: a craft step\'s one row is its title too (the header folded into it): the rail\'s node on it, the title\'s size, the skill line out on the rail; in compact mode too', () => {
	const atlas = ['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
	for (const [name, setup] of [['Atlas', 'Polestar.Set("ui.layout", "atlas")'], ['Atlas compact', 'Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.compact", true)']]) {
		const out = runAddon({ stubs: ['stub_world.lua'], addons: atlas, script: script(setup, `
GF.Layout(); stub.advance(1); GF.Layout()
local _, getSize = GF.TitleRow().Text:GetFont()
at(3); GF.Layout(); stub.advance(1); GF.Layout()
local row, head = GF.rows[1], GF.TitleRow()
local window = Polestar.Theme.GuideParts().window
local node = false
for _, child in ipairs({ (Polestar.Theme.GuideParts().body or window):GetChildren() }) do
	for _, t in ipairs({ child:GetRegions() }) do
		local _, rel = t:GetPoint(1)
		if rel == row.Text and t:IsShown() then node = true end
	end
end
local _, size = row.Text:GetFont()
local meter = GF.RegionFrame("meter")
emit({ text = plain(row.Text:GetText()), person = GF.parts.person:IsShown(), head = head == row, node = node, titleSize = size == getSize,
	meterOut = select(4, meter:GetPoint(1)) < 0, meterTop = select(5, meter:GetPoint(1)) })`) }).emitted[0];
		const { text, ...rest } = out;
		assert.match(text, /^Bolts/, `${name}: the step's one row says the step`);
		assert.deepEqual(rest, { person: false, head: true, node: true, titleSize: true, meterOut: true, meterTop: -8 }, name);
	}
});

test('a gathering-area material held in the bank or mail (#6049): the get step shows the banker or mailbox instead of the areas', () => {
	const FISHING = `{ id = "test/fishbank", pack = "test", title = "Fishing + Cooking 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
		steps = {
			{ title = "Fish 28 Raw Longjaw Mud Snapper", goals = {
				{ t = "collect", item = 6289, itemName = "Raw Longjaw Mud Snapper", count = 28, gather = { rank = 130, skill = "Fishing", skillLine = 356 }, candidates = {
					{ map = 1429, x = 44, y = 64, f = "e", lvl = { min = 1, max = 1 }, lap = 300, yield = 10, count = 7, area = "Lordamere Lake", poly = "40,60;48,60;48,68;40,68", stands = "42,62" },
					{ map = 1429, x = 54, y = 64, f = "e", lvl = { min = 1, max = 1 }, lap = 300, yield = 9, count = 10, area = "Fenris Isle", poly = "50,60;58,60;58,68;50,68", stands = "52,62" },
				} },
				{ t = "auction", item = 6289, itemName = "Raw Longjaw Mud Snapper", count = 28 },
			} },
		} }`;
	const out = run(`
C.GetSkillRank = function(line) if line == 356 then return 130, 150 end end
C.GetSkillLineName = function(line) return line == 356 and "Fishing" or nil end
local itemName = C.GetItemName
C.GetItemName = function(id) if id == 6289 then return "Raw Longjaw Mud Snapper" end return itemName(id) end
Polestar.Materials.Nearest = function(kind)
	if kind == "bank" then return { id = 8123, name = "Rickle Goldgrubber", map = 1429, x = 48, y = 42 } end
	if kind == "mailbox" then return { id = 144118, name = "Mailbox", map = 1429, x = 49, y = 42 } end
end
w.bank[6289] = 28
`, `${GET_ROWS}
local function shownAreas()
	local f, n = GF.RegionFrame("get"), 0
	for _, r in ipairs(f and f.Areas or {}) do if r:IsShown() then n = n + 1 end end
	return n, f and f.psSpawns and f.psSpawns:IsShown() or false
end
GF.Layout(); stub.advance(1)
local view = E.GetStepView(E.GetStepIndex())
local bankModel = E.KindModel("get", view, "profession")
local bankRows = getRows()
local bankAreas, bankSpawns = shownAreas()
w.bank[6289] = 0
stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED")
function GetInboxNumItems() return 1 end
function GetInboxHeaderInfo() return nil, nil, nil, 0, 0, 0, 0, 1 end
function GetInboxItem(i, a) if i == 1 and a == 1 then return "Raw Longjaw Mud Snapper", 6289, nil, 28 end end
stub.fire("MAIL_INBOX_UPDATE"); stub.advance(1); GF.Layout(); stub.advance(0.5)
view = E.GetStepView(E.GetStepIndex())
local mailModel = E.KindModel("get", view, "profession")
local mailRows = getRows()
local mailAreas, mailSpawns = shownAreas()
function GetInboxNumItems() return 0 end
stub.fire("MAIL_INBOX_UPDATE"); stub.advance(1); GF.Layout(); stub.advance(0.5)
view = E.GetStepView(E.GetStepIndex())
local emptyModel = E.KindModel("get", view, "profession")
local emptyAreas = shownAreas()
emit({
	bank = { ways = bankModel.items[1].ways, rows = bankRows, areas = bankAreas, spawns = bankSpawns },
	mail = { ways = mailModel.items[1].ways, rows = mailRows, areas = mailAreas, spawns = mailSpawns },
	empty = { ways = #emptyModel.items[1].ways, areas = emptyAreas },
})`, FISHING, 'test/fishbank');
	assert.deepEqual(out.bank.ways, [{ way: 'bank', npc: 'Rickle Goldgrubber', map: 1429, goalIndex: 1, current: true }]);
	assert.equal(out.bank.areas, 0, 'no fishing areas listed when held in bank');
	assert.equal(out.bank.spawns, false, 'no node spawns row when held in bank');
	assert.deepEqual(out.bank.rows, [{
		text: 'Get Raw Longjaw Mud Snapper',
		sub: 'Take it from your bank  ·  Rickle Goldgrubber  ·  Elwynn Forest',
		way: 'bank',
		on: false,
		button: 'Guide me',
	}]);
	assert.deepEqual(out.mail.ways, [{ way: 'mail', map: 1429, goalIndex: 1, current: true }]);
	assert.equal(out.mail.areas, 0, 'no fishing areas listed when held in mail');
	assert.equal(out.mail.spawns, false, 'no node spawns row when held in mail');
	assert.deepEqual(out.mail.rows, [{
		text: 'Get Raw Longjaw Mud Snapper',
		sub: 'Take it from your mail  ·  Elwynn Forest',
		way: 'mail',
		on: false,
		button: 'Guide me',
	}]);
	assert.equal(out.empty.ways, 2, 'gather and buy choices return once bank and mail are empty');
	assert.equal(out.empty.areas, 2, 'fishing areas return once bank and mail are empty');
});

test('a way row\'s separator dot stays with the word before it, so a wrapped line never starts with a dot', () => {
	const out = run('', `${GET_ROWS}
GF.Layout(); stub.advance(1)
local f, text = GF.RegionFrame("get"), nil
for _, r in ipairs(f.List) do if r:IsShown() and r.psWay and r.psWay.way == "gather" then text = r.Sub:GetText() end end
emit({ text = text })`);
	assert.ok(out.text.includes('·'), 'the farm line has its separators');
	assert.ok(!/ ·/.test(out.text.replaceAll(' ', '#')), 'no ordinary space sits before a dot');
});
