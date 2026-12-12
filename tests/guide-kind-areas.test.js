'use strict';
// Gathering areas in the profession window, on the maps and on the arrow (Polestar 0.4.4; docs/GUIDE_FORMAT.md
// "Gathering areas"; Core/KindCraft.lua KC.Areas, UI/GuideFrameKindCraft.lua, Nav/Layers.lua, Nav/Arrow.lua). A way
// that gathers in areas ('Mine it', 'Gather it', 'Kill and skin it') lists up to three, best first and marked, each
// with about how many nodes are up, the level it is safe from, how far it is and Guide me (the player's pick, kept by
// the Engine); with none safe yet, from which level one is; with the pick mined out, which to try next. No area is
// shaded on any map and no node dot of the area is drawn (tests/nav-nodes.test.js: every spawn of the step's kinds
// instead); inside it the arrow says what to do there. The Engine's area calls (Engine.AreaChoices, PickArea,
// AreaRoam) stand in here as the core hands them over; tests/engine-area-*.test.js test the Engine's side.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const POLY = 'poly = "40,78;46,76;48,84;42,86"';
// The step's candidates, indexed as the stub view's `i`: an open ground's sentences ("Try near X, Zone, next") take
// their name parts from them (KC.AreaParts); the rows show the Engine's names.
const NAMES = ['area = "Bael\'dun Digsite", near = true', 'area = "The Golden Plains"', 'area = "Red Cloud Mesa"', 'area = "Thunder Bluff"', 'area = "Ravaged Caravan"'];
const cands = (extra) => NAMES.map((n) => `{ map = 1412, x = 44, y = 80, ${n}, lvl = { min = 1, max = 1 }, lap = 300, ${extra}, count = 12, ${POLY} }`).join(', ');
const MINING = `{ id = "test/mining", pack = "test", title = "Mining 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 75 } },
	steps = {
		{ title = "Mine Copper and Tin until 50 · Mining: Professions tab (K by default)", section = 1, goals = {
			{ t = "skill", skill = "Mining", skillLine = 186, level = 50, candidates = { ${cands('gain = 6, items = "2770,2835", nodes = "Copper Vein,Tin Vein"')} } } } },
		{ title = "Get Copper Ore", section = 1, goals = {
			{ t = "collect", item = 2770, itemName = "Copper Ore", count = 40, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${cands('yield = 9')} } },
			{ t = "auction", item = 2770, itemName = "Copper Ore", count = 40 } } },
	} }`;

// A crafting guide, where buying its material is a real way: Blacksmithing's Rough Stone, mined or bought.
const SMITHING = `{ id = "test/smithing", pack = "test", title = "Blacksmithing 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Blacksmithing", skillLine = 164, from = 1, to = 75 } },
	steps = {
		{ title = "Get Rough Stone", section = 1, goals = {
			{ t = "collect", item = 2835, itemName = "Rough Stone", count = 40, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${cands('yield = 9')} } },
			{ t = "auction", item = 2835, itemName = "Rough Stone", count = 40 } } },
	} }`;

// The Engine's area calls as the core hands them over (CONTRACT §2): AREAS[verb] is AreaChoices' view; PickArea
// moves `current` and notes the call.
const ENGINE = `
local E = Polestar.Engine
E.IsAreaGoal = function(g) local c = g and g.candidates and g.candidates[1]; return c ~= nil and c.poly ~= nil end
picks, aims = {}, {}
local function view(verb)
	return { verb = verb, list = {
		{ i = 3, name = "Red Cloud Mesa", zone = "Mulgore", map = 1412, count = 12, safeFrom = 1, minutes = 0, here = true, best = true, current = true },
		{ i = 1, name = "Near Bael'dun Digsite, Mulgore", zone = "Mulgore", map = 1412, count = 9, safeFrom = 8, minutes = 4.2 },
		{ i = 2, name = "The Golden Plains", zone = "Mulgore", map = 1412, count = 7, safeFrom = 6, minutes = 6 },
		{ i = 5, name = "Ravaged Caravan", zone = "Mulgore", map = 1412, count = 6, safeFrom = 7, minutes = 8 },
		{ i = 4, name = "Thunder Bluff", zone = "Mulgore", map = 1412, count = 5, safeFrom = 9, minutes = 9 },
	} }
end
AREAS = view("mine")
E.AreaChoices = function(s, gi) return AREAS end
E.PickArea = function(s, gi, i)
	picks[#picks + 1] = { s, gi, i }
	for _, a in ipairs(AREAS.list) do a.current = a.i == i or nil end
	Polestar.Fire("AREA_CHANGED")
end
local aim = E.AimGoal
E.AimGoal = function(s, gi, ...) aims[#aims + 1] = { s, gi }; return aim(s, gi, ...) end
`;

const script = (setup, body) => `
w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 2047.917, right = -3089.583, top = -272.917, bottom = -3697.917 })
w.moveTo(1412, 45.5, 83.8)
w.setLevel(9)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${MINING})
Polestar.RegisterGuide(${SMITHING})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.GetSkillRank = function(line) if line == 186 or line == "Mining" then return 23, 75 end return nil end
C.GetSkillLineName = function(line) return line == 186 and "Mining" or nil end
local names = { [2770] = "Copper Ore", [2835] = "Rough Stone", [2318] = "Light Leather", [2447] = "Peacebloom", [765] = "Silverleaf" }
local itemName = C.GetItemName
C.GetItemName = function(id) return names[id] or itemName(id) end
${ENGINE}
${setup}
E.SetGuide("test/mining")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
-- A step looked at; the Engine's areas changed (the core fires AREA_CHANGED): the window paints them again.
local function at(n) E.Goto(n); stub.advance(0.5); Polestar.Fire("AREA_CHANGED"); stub.advance(0.2); GF.Layout(); stub.advance(0.5) end
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
local function rows(id)
	local f, out = GF.RegionFrame(id), {}
	for _, r in ipairs(f and f.List or {}) do
		-- "Pick one way", the ways' first line: on the row it heads the ways of (D11). The spawns line under the areas
		-- is nav-nodes.test.js's.
		if r:IsShown() and r.psMeasure then
			out[#out].pick = plain(r.Text:GetText())
		elseif r:IsShown() and r ~= f.psSpawns then
			out[#out + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false,
				on = (r.psDot and r.psDot:IsShown()) or (tostring(r.Icon:GetTexture() or ""):find("icon%-goto$") ~= nil),
				icon = tostring(r.Icon:GetTexture() or ""):match("([^\\\\/]+)$") or false,
				button = r.psButton and r.psButton:IsShown() and (rawget(r.psButton, "Label") and r.psButton.Label:GetText() or "switch") or false,
				x = r.psIndent or 0, area = r.psArea or false, best = r.psBest ~= nil and r.psBest:IsShown() or false }
		end
	end
	return out
end
${body}`;

const run = (setup, body, addons = ['Polestar']) => runAddon({ stubs: ['stub_world.lua'], addons, script: script(setup, body) }).emitted[0];

test('a skill step in areas: one action row in the step\'s words with the count, then three areas best first and marked, the arrow\'s with the dot; no way row', () => {
	const out = run('', `at(1)
emit({ rows = rows("areas"), shown = GF.RegionFrame("areas"):IsShown() })`);
	assert.equal(out.shown, true);
	const r = out.rows;
	assert.equal(r.length, 4, 'the action row and three areas (five eligible)');
	assert.deepEqual([r[0].text, r[0].x, r[0].button], ['Mine Copper Veins', 0, false], 'what the areas offer at the character\'s rank (their `nodes`: no Tin at 23), without "until 50" (the count column says it), not "Raise Mining"');
	assert.ok(!r.some((a) => /^(Mine|Gather|Kill and skin) it$/.test(a.text)), 'no way row: gathering is the only way');
	assert.deepEqual(r.slice(1).map((a) => [a.text, a.best, a.sub, a.on, a.button, a.x, a.area]), [
		['Red Cloud Mesa', true, 'Copper Veins  ·  12 veins  ·  you\'re here', true, 'Guide me', 16, 3],
		['Near Bael\'dun Digsite, Mulgore', false, 'Copper Veins  ·  safe from 8  ·  4 min', false, 'Guide me', 16, 1],
		['The Golden Plains', false, 'Copper Veins  ·  safe from 6  ·  6 min', false, 'Guide me', 16, 2],
	], '"Best" its own mark after the name, the sub-line one line: what the area has (no Tin at 23), no "~", no "away"; the count gives way first');
});

test('the arrow\'s area ranked past three stays listed in third place', () => {
	const out = run('', `AREAS.list[1].current = nil; AREAS.list[5].current = true
at(1)
emit(rows("areas"))`);
	assert.deepEqual(out.slice(1).map((a) => [a.text, a.on]), [['Red Cloud Mesa', false], ['Near Bael\'dun Digsite, Mulgore', false], ['Thunder Bluff', true]]);
});

test('Guide me on an area picks it through the Engine and leads the arrow there', () => {
	const out = run('', `at(1)
local f = GF.RegionFrame("areas")
f.List[3].psButton:Click()
stub.advance(0.5); GF.Layout(); stub.advance(0.5)
local after = rows("areas")
f.List[4]:Click()
emit({ picks = picks, aims = aims, after = { after[2].on, after[3].on } })`);
	assert.deepEqual(out.picks, [[1, 1, 1], [1, 1, 2]], 'the button, then a click on the row');
	assert.deepEqual(out.aims[0], [1, 1]);
	assert.deepEqual(out.after, [false, true], 'the picked area wears the dot');
});

test('none safe yet: the action row says which zone opens first and at which level, for every kind; no areas, no Guide me', () => {
	const out = run('w.setLevel(2); AREAS = { verb = "mine", list = {}, safeFrom = 6, safeZone = "Durotar" }', `GF.frame:SetWidth(900)
at(1)
emit(rows("areas"))`);
	assert.equal(out.length, 1);
	assert.deepEqual([out[0].text, out[0].sub, out[0].button], ['Mine Copper Veins', 'No safe veins yet  ·  Durotar from level 6', false]);
	const sub = (verb, zone) => run(`w.setLevel(2); AREAS = { verb = "${verb}", list = {}, safeFrom = 8${zone ? `, safeZone = "${zone}"` : ''} }`, `GF.frame:SetWidth(900)
at(1)
emit(rows("areas"))`)[0].sub;
	assert.equal(sub('fish', 'Zephras Isle'), 'No safe water yet  ·  Zephras Isle from level 8');
	assert.equal(sub('herb', 'Mulgore'), 'No safe herbs yet  ·  Mulgore from level 8');
	assert.equal(sub('skin', 'Durotar'), 'No safe beasts yet  ·  Durotar from level 8');
	assert.equal(sub('mine'), 'No safe veins yet  ·  from level 8', 'no zone: the level alone');
	const skillSub = (verb, skill) => run(`w.setLevel(50); AREAS = { verb = "${verb}", list = {}, skillFrom = ${skill} }`, `GF.frame:SetWidth(900)
at(1)
emit(rows("areas"))`)[0].sub;
	assert.equal(skillSub('fish', 75), 'A water opens at Fishing 75');
	assert.equal(skillSub('skin', 240), 'Beasts open at Skinning 240');
});

test('none safe yet at the narrowest window: the line keeps to one line and its lead, giving up the zone (left to the tooltip), then the level', () => {
	const out = run('w.setLevel(2); AREAS = { verb = "fish", list = {}, safeFrom = 38, safeZone = "Stranglethorn Vale" }', `GF.frame:SetWidth(Polestar.UI.MIN_WIDTH)
at(1)
local r = GF.RegionFrame("areas").List[1]
emit({ sub = plain(r.Sub:GetText()), one = r.Sub:GetStringHeight() <= r.Sub:GetLineHeight() * 1.5, tip = r.psSubTip })`);
	assert.ok(out.one, `one line: ${out.sub}`);
	assert.ok(['No safe water yet  ·  from level 38', 'No safe water yet'].includes(out.sub), out.sub);
	assert.equal(out.tip, 'No safe water yet\u00a0\u00a0·  Stranglethorn Vale from level 38', 'the whole line in the row\'s tooltip (no-break spaces before the dot)');
});

test('mined out: "Try <Area> next" first, saying the pick is mined out; its Guide me picks the next; open ground reads "Try near X, Zone, next"', () => {
	const near = run('AREAS.out = { name = "Red Cloud Mesa", from = 3, next = "Near Bael\'dun Digsite, Mulgore", i = 1 }', `at(1)
emit(rows("areas"))`);
	assert.deepEqual([near[1].text, near[1].sub], ['Try near Bael\'dun Digsite, Mulgore, next', 'Red Cloud Mesa is mined out for now']);
	const out = run('AREAS.out = { name = "Red Cloud Mesa", from = 3, next = "The Golden Plains", i = 2 }', `at(1)
local r = rows("areas")
GF.RegionFrame("areas").List[2].psButton:Click()
emit({ r = r, picks = picks })`);
	assert.deepEqual([out.r[1].text, out.r[1].sub, out.r[1].on, out.r[1].button], ['Try The Golden Plains next', 'Red Cloud Mesa is mined out for now', false, 'Guide me']);
	assert.equal(out.r.length, 5);
	assert.deepEqual(out.picks, [[1, 1, 2]]);
});

test('herbs and beasts: N herbs; the beasts by name (two at most) and their levels; the out line per profession; no way row', () => {
	const out = run('w.addMap(1411, { name = "Durotar", c = 1, left = -1962.5, right = -7250, top = 1808.333, bottom = -1716.667 })', `local cs = E.GetGuide().steps[1].goals[1].candidates
cs[1].area, cs[1].map, cs[1].near = "Valley of Trials", 1411, nil
cs[2].area, cs[2].map, cs[2].near = "Razor Hill", 1411, true
AREAS = { verb = "herb", list = { { i = 1, name = "Valley of Trials", count = 14, safeFrom = 1, minutes = 2, best = true, current = true } },
	out = { name = "Near Razor Hill, Durotar", from = 2, next = "Valley of Trials", i = 1 } }
at(1)
local herbs = rows("areas")
AREAS = { verb = "skin", list = { { i = 1, name = "The Golden Plains", count = 22, levels = { min = 1, max = 6 }, safeFrom = 3, minutes = 1, best = true, current = true },
	{ i = 2, name = "Red Cloud Mesa", count = 18, levels = { min = 2, max = 2 }, safeFrom = 1, minutes = 0.4 },
	{ i = 3, name = "Bloodhoof Village", count = 30, levels = { min = 3, max = 5 }, safeFrom = 5, minutes = 3, beasts = { 2956, 2959, 3035 } },
	{ i = 4, name = "Thunder Bluff", count = 12, levels = { min = 4, max = 5 }, safeFrom = 5, minutes = 5, beasts = { 2956, 2959 } } },
	out = { name = "Bloodhoof Village", from = 3, next = "The Golden Plains", i = 1 } }
local beasts = { [2956] = "Adult Plainstrider", [2959] = "Prairie Stalker", [3035] = "Flatland Cougar" }
Polestar.Names.Npc = function(id) return beasts[id] end
Polestar.KindCraft.AREA_ROWS = 4
cs[1].area, cs[1].map, cs[1].near = "The Golden Plains", 1412, nil
cs[2].area, cs[2].map, cs[2].near = "Red Cloud Mesa", 1412, nil
cs[3].area, cs[3].map, cs[3].near = "Bloodhoof Village", 1412, true
-- A wide window: every line whole (at the default width a long one gives way to a shorter form, a test of its own).
GF.frame:SetWidth(900)
Polestar.Fire("AREA_CHANGED"); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit({ herbs = herbs, skins = rows("areas") })`);
	assert.equal(out.herbs[0].text, 'Mine Copper Veins', 'the action row: what the areas offer');
	assert.deepEqual([out.herbs[1].text, out.herbs[1].sub], ['Try Valley of Trials next', 'Near Razor Hill, Durotar, is picked clean for now']);
	assert.deepEqual([out.herbs[2].text, out.herbs[2].sub], ['Valley of Trials', '14 herbs  ·  2 min'], 'one area: no Best mark');
	assert.ok(!out.herbs.concat(out.skins).some((a) => /^(Gather it|Kill and skin it)$/.test(a.text)), 'no way row');
	assert.equal(out.skins[1].sub, 'Near Bloodhoof Village, Mulgore, is hunted out for now');
	assert.deepEqual(out.skins.slice(2).map((a) => [a.text, a.best, a.sub]), [
		['The Golden Plains', true, '22 beasts, level 1-6  ·  safe from 3  ·  1 min'],
		['Red Cloud Mesa', false, '18 beasts, level 2  ·  under a minute'],
		['Bloodhoof Village', false, 'Adult Plainstrider and 2 more, level 3-5  ·  safe from 5  ·  3 min'],
		['Thunder Bluff', false, 'Adult Plainstrider and Prairie Stalker, level 4-5  ·  safe from 5  ·  5 min'],
	], 'an area that names its beasts says them, two at most; one that does not counts them');
});

test('a Skinning row names the beasts of the areas it lists, never a far area\'s the step also offers', () => {
	const out = run('', `local goal = E.GetGuide().steps[1].goals[1]
goal.skill, goal.skillLine = "Skinning", 393
local cs = goal.candidates
cs[3].beasts, cs[1].beasts = "2956:30,2959:20", "2959:12"
local beasts = { [2956] = "Adult Plainstrider", [2959] = "Prairie Stalker", [1513] = "Mangy Duskbat" }
Polestar.Names.Npc = function(id) return beasts[id] end
-- Every area offered (the markers' wants) counts a far zone's bats most.
E.StepNodeWants = function() return { { line = 393, beasts = { { npc = 1513, count = 500 }, { npc = 2956, count = 30 } } } } end
AREAS.verb = "skin"
at(1)
emit({ row = rows("areas")[1].text })`);
	assert.equal(out.row, 'Skin Prairie Stalkers and Adult Plainstriders', 'the listed areas\' beasts, the most first (32 and 30), no bats');
});

test('a gathering guide\'s get step: the item\'s row and its areas right under it, no way row, no Auction House way even with one in the data', () => {
	const out = run('', `at(2)
local r = rows("get")
Polestar.Materials.SetWay("test/mining", 2770, "buy"); stub.advance(0.5); Polestar.Fire("AREA_CHANGED"); stub.advance(0.2); GF.Layout(); stub.advance(0.5)
emit({ r = r, picked = rows("get") })`);
	const g = out.r;
	assert.match(g[0].text, /^Get Copper Ore/);
	assert.deepEqual([g[0].sub, g[0].button], [false, false], 'one way: no "Pick one way:", no "Mine it", its areas carry the buttons');
	assert.deepEqual(g.slice(1).map((a) => [a.text, a.x, a.button]), [['Red Cloud Mesa', 16, 'Guide me'], ['Near Bael\'dun Digsite, Mulgore', 16, 'Guide me'], ['The Golden Plains', 16, 'Guide me']]);
	assert.ok(!g.some((a) => /Auction House/.test(a.text)), 'no Auction House way');
	assert.deepEqual(out.picked.map((a) => a.text), g.map((a) => a.text), 'a saved Auction House pick changes nothing');
});

test('a crafting guide\'s get step (Rough Stone for Blacksmithing): mine or buy; mining taken lists the areas, the way without a button; buying taken, Mine it names the best area and keeps Guide me', () => {
	const out = run('E.SetGuide("test/smithing"); stub.advance(0.5)', `E.SetGuide("test/smithing"); stub.advance(0.5)
at(1)
local mine = rows("get")
Polestar.Materials.SetWay("test/smithing", 2835, "buy"); stub.advance(0.5); Polestar.Fire("AREA_CHANGED"); stub.advance(0.2); GF.Layout(); stub.advance(0.5)
emit({ mine = mine, buy = rows("get") })`);
	const m = out.mine;
	assert.match(m[0].text, /^Get Rough Stone/);
	assert.deepEqual([m[0].sub, m[0].pick], [false, 'Pick one way'], 'the ways\' first line, not a second line under the item');
	assert.deepEqual([m[1].text, m[1].on, m[1].button, m[1].icon], ['Mine it', true, false, 'ring'], 'an option: the radio mark, no button over its areas');
	assert.deepEqual(m.slice(2, 5).map((a) => a.text), ['Red Cloud Mesa', 'Near Bael\'dun Digsite, Mulgore', 'The Golden Plains']);
	assert.equal(m[5].text, 'Buy it at the Auction House');
	assert.equal(out.buy.length, 3, 'the item, the two ways');
	assert.deepEqual([out.buy[1].text, out.buy[1].on, out.buy[1].sub, out.buy[1].button], ['Mine it', false, 'Red Cloud Mesa  ·  you\'re here', 'Guide me']);
});

test('the profession\'s icon is the skill line\'s alone: the action row wears what the step yields (its area\'s first item), the areas the location pin', () => {
	const out = run(`C.SpellIcon = function(id) return "spell" .. id end
C.ItemIcon = function(id) return "item" .. id end`, `AREAS.out = { name = "Red Cloud Mesa", from = 3, next = "The Golden Plains", i = 2 }
at(1)
local mine = rows("areas")
AREAS.verb = "herb"; Polestar.Fire("AREA_CHANGED"); stub.advance(0.2); GF.Layout(); stub.advance(0.3)
emit({ mine = mine, herb = rows("areas"), meter = tostring(GF.RegionFrame("meter").Glyph:GetTexture()) })`);
	const icons = (r) => r.map((a) => a.icon);
	assert.deepEqual(icons(out.mine), ['item2770', 'icon-goto-open', 'icon-goto', 'icon-goto-open', 'icon-goto-open'],
		'the action row (Copper Ore), Try next, the arrow\'s area (filled), the others');
	assert.equal(icons(out.herb)[0], 'item2770');
	assert.equal(out.meter, 'spell2575', 'the skill line: Mining\'s icon');
	assert.ok(!out.mine.concat(out.herb).some((a) => a.icon === 'spell2575' || a.icon === 'spell2366'), 'no row wears the profession\'s icon');
});

test('every way and area row has its tooltip: the way, the item, its line whole and what a click does; an area its nodes, safe level and how far', () => {
	const out = run('E.SetGuide("test/smithing"); stub.advance(0.5)', `E.SetGuide("test/smithing"); stub.advance(0.5)
local function tip(r)
	GameTooltip:Hide(); GameTooltip.lines = {}
	r:GetScript("OnEnter")(r)
	local t = GameTooltip:IsShown() and table.concat(GameTooltip.lines or {}, " / ") or false
	r:GetScript("OnLeave")(r)
	return t and plain(t) or false
end
local function rowsOf(id)
	local out = {}
	for _, r in ipairs(GF.RegionFrame(id).List) do if r:IsShown() and not r.psMeasure then out[#out + 1] = r end end
	return out
end
at(1)
local get = rowsOf("get")
local smith = { mine = tip(get[2]), area = tip(get[3]), ah = tip(get[6]) }
E.SetGuide("test/mining"); stub.advance(0.5)
at(1)
local areas = rowsOf("areas")
emit({ smith = smith, near = tip(areas[3]) })`);
	assert.match(out.smith.mine, /^Mine it/);
	assert.match(out.smith.mine, /Rough Stone/);
	assert.match(out.smith.area, /^Red Cloud Mesa \/ /);
	assert.match(out.smith.area, /About 12 veins  ·  you're here/);
	assert.match(out.smith.ah, /^Buy it at the Auction House/);
	assert.match(out.smith.ah, /40 more/);
	assert.match(out.near, /^Near Bael'dun Digsite, Mulgore/);
	assert.match(out.near, /safe from 8  ·  4 min away/);
	assert.match(out.near, /Click to point the arrow here/);
});

test('compact: the goal\'s row and one line for the arrow\'s area: its pin, name and how far, no button', () => {
	const out = run('Polestar.Set("ui.compact", true)', `at(1)
emit(rows("areas"))`);
	assert.equal(out.length, 2);
	assert.deepEqual([out[1].text, out[1].on, out[1].button, out[1].x, out[1].best], ['Red Cloud Mesa  ·  you\'re here', true, false, 16, false]);
});

test('Atlas keeps the area rows in the window', () => {
	const out = run('Polestar.Set("ui.layout", "atlas")', `at(1)
emit({ card = GF.RegionFrame("areas"):GetParent() == GF.parts.card, n = #rows("areas") })`,
	['Polestar', { name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }]);
	assert.deepEqual(out, { card: true, n: 4 });
});

test('no area text is cut at the narrowest window but the one-line names: sub-lines whole, clear of the button; an area\'s name and the spawns line give way ("…")', () => {
	const out = run('', `Polestar.UI.GuideFrame.frame:SetWidth(Polestar.UI.MIN_WIDTH)
AREAS.list[2].name = "Near the Venture Co. Mine and Bael'dun Digsite, Mulgore"
at(1)
local f, bad, n = GF.RegionFrame("areas"), {}, 0
local width, TEXT_X = Polestar.UI.GuideFrame.frame:GetWidth(), GF.metrics and GF.metrics.TEXT_X or 38
for _, r in ipairs(f.List) do
	if r:IsShown() then
		for _, fs in ipairs({ r.Text, r.Sub }) do
			if fs:IsShown() and fs:GetText() and fs:GetText() ~= "" then
				n = n + 1
				-- One line by design: an area's name (its "Best" after it) and the spawns line beside its switch.
				local oneLine = fs == r.Text and (r.psArea ~= nil or r == f.psSpawns)
				if fs:IsTruncated() and not oneLine then bad[#bad + 1] = "cut: " .. plain(fs:GetText()) end
				if oneLine and fs:GetWordWrap() then bad[#bad + 1] = "wraps: " .. plain(fs:GetText()) end
				-- Its width plus the indent, the icon's column and the button's room fits the window.
				if r.psButton and r.psButton:IsShown() and (r.psButtonRight or 0) < r.psButton:GetWidth() then bad[#bad + 1] = "no room for the button: " .. plain(fs:GetText()) end
				if (r.psIndent or 0) + TEXT_X + fs:GetWidth() + (r.psButtonRight or r.psRightMin or 0) > width then bad[#bad + 1] = "past the edge: " .. plain(fs:GetText()) end
			end
		end
	end
end
emit({ bad = bad, n = n })`);
	assert.deepEqual(Object.values(out.bad), [], 'Lua\'s empty table reads as {}');
	assert.equal(out.n, 8, 'the action row\'s text (where its spell is: its tooltip), three areas with their lines, the spawns line');
});

// The map (Nav/Layers.lua): no area is shaded anywhere, on any surface (Fitz, 0.4.4: "No shaded areas anywhere").
test('the map: no area is shaded and no area node dots are drawn, on zone maps, continents or the minimap', () => {
	const out = run('', `local hulls, names = 0, {}
local set = Polestar.Pins.SetLayer
Polestar.Pins.SetLayer = function(name, pins, opts)
	names[#names + 1] = name
	for _, p in ipairs(pins or {}) do if p.hull then hulls = hulls + 1 end end
	return set(name, pins, opts)
end
Polestar.Set("nav.worldPins", true); Polestar.Set("nav.minimapPins", true)
at(1)
E.AimGoal(1, 1); stub.advance(0.5)
Polestar.Nav.layers.Update()
Polestar.Fire("AREA_CHANGED"); stub.advance(0.2)
local area = false
for _, n in ipairs(names) do if n == "nav.areaShape" or n == "nav.areaNodes" then area = n end end
emit({ hulls = hulls, area = area, shape = E.AreaShape ~= nil })`);
	assert.equal(out.hulls, 0, 'no hull pin for the area');
	assert.equal(out.area, false, 'no area shape or area dots layer');
	assert.equal(out.shape, false, 'the Engine has no area shape to draw');
});

test('an area of one node or beast says it in the singular: "1 vein", "1 herb", "1 pool", "1 beast"', () => {
	const out = run('', `local subs = {}
for _, verb in ipairs({ "mine", "herb", "fish", "skin" }) do
	AREAS.verb = verb
	AREAS.list[1].count = 1
	at(1)
	local r = rows("areas")[2]
	subs[verb] = r and r.sub or false
end
emit(subs)`);
	assert.deepEqual([out.mine, out.herb, out.fish, out.skin].map((s) => String(s).split('  ·  ').find((p) => /^1 /.test(p))), ['1 vein', '1 herb', '1 pool', '1 beast'], 'the count after the kinds the area names (an ore area\'s veins)');
});

test('a Skinning area\'s line keeps one line at the default width (its beasts\' names, else its levels alone, else without "safe from"), two at most at the narrowest', () => {
	const out = run('', `local beasts = { [3099] = "Durotar Tiger", [3125] = "Scorpid Worker", [3100] = "Elder Mottled Boar" }
Polestar.Names.Npc = function(id) return beasts[id] end
AREAS.verb = "skin"
for _, a in ipairs(AREAS.list) do
	a.beasts, a.levels, a.here, a.minutes, a.safeFrom = { 3099, 3125, 3100 }, { min = 6, max = 9 }, nil, 12, 8
end
AREAS.list[1].count = 138
local function look()
	at(1)
	local out = {}
	for _, r in ipairs(GF.RegionFrame("areas").List) do
		if r:IsShown() and r.psArea and r.Sub:IsShown() then
			local all = {}
			for i, s in ipairs(r.psSubs or {}) do all[i] = plain(s) end
			out[#out + 1] = { sub = plain(r.Sub:GetText()), lines = math.floor(r.Sub:GetStringHeight() / r.Sub:GetLineHeight() + 0.5), all = all }
		end
	end
	return out
end
local wide = look()
GF.frame:SetWidth(Polestar.UI.MIN_WIDTH)
emit({ wide = wide, narrow = look() })`);
	assert.deepEqual(out.wide[0].all, ['Durotar Tiger and 2 more, level 6-9  ·  safe from 8  ·  12 min', 'level 6-9  ·  safe from 8  ·  12 min', 'level 6-9  ·  12 min'],
		'the names, then the levels alone, then without "safe from"');
	for (const r of out.wide) assert.equal(r.lines, 1, `one line at the default width: ${r.sub}`);
	for (const r of out.narrow) assert.ok(r.lines <= 2, `two lines at most at the narrowest: ${r.sub}`);
	for (const side of [out.wide, out.narrow]) for (const r of side) assert.ok(r.all.includes(r.sub), `one of its own forms: ${r.sub}`);
});

// The arrow (Nav/Arrow.lua): resting inside the area, the roam line in the needle's place.
test('the roam line per profession: Mining, Herbalism, Skinning; a skill step\'s in its row\'s words', () => {
	const out = run('', `local A = Polestar.Nav.arrow
local beasts = { [3099] = "Durotar Tiger", [3125] = "Scorpid Worker", [3100] = "Elder Mottled Boar" }
Polestar.Names.Npc = function(id) return beasts[id] end
local function two(r) local a, b = A.RoamLines(r); return { a or false, b or false } end
emit({
	mine = two({ name = "Red Cloud Mesa", verb = "mine", items = { 2770, 2835 } }),
	mine1 = two({ name = "Red Cloud Mesa", verb = "mine", items = { 2770 } }),
	mine0 = two({ name = "Red Cloud Mesa", verb = "mine" }),
	herb = two({ name = "Valley of Trials", verb = "herb", items = { 2447, 765 } }),
	skin = two({ name = "The Golden Plains", verb = "skin", levels = { min = 1, max = 6 } }),
	skin1 = two({ name = "The Golden Plains", verb = "skin", levels = { min = 4, max = 4 } }),
	skin2 = two({ name = "Razormane Grounds", verb = "skin", beasts = { 3099, 3125 } }),
	skin3 = two({ name = "Razormane Grounds", verb = "skin", beasts = { 3099, 3125, 3100 } }),
	near = two({ name = "Near Razor Hill, Durotar", near = true, place = "Razor Hill", zone = "Durotar", verb = "mine", items = { 2770, 2835 } }),
	nearHerb = two({ name = "Near Razor Hill, Durotar", near = true, place = "Razor Hill", zone = "Durotar", verb = "herb" }),
	nearSkin = two({ name = "Near Bloodhoof Village, Mulgore", near = true, place = "Bloodhoof Village", zone = "Mulgore", verb = "skin", levels = { min = 1, max = 3 } }),
	-- A skill step's: what its action row names (KC.GatherObject), over the area's items or beasts.
	rowMine = two({ name = "Palemane Rock", verb = "mine", items = { 2770, 2835 }, what = "Copper Veins" }),
	rowNear = two({ name = "Near Razor Hill, Durotar", near = true, place = "Razor Hill", zone = "Durotar", verb = "mine", items = { 2770 }, what = "Copper Veins" }),
	rowSkin = two({ name = "Razormane Grounds", verb = "skin", beasts = { 3099, 3125, 3100 }, what = "Durotar Tigers and Mottled Boars" }),
})`);
	assert.deepEqual(out.rowMine, ['Roam Palemane Rock for Copper Veins', 'Veins show on your minimap']);
	assert.deepEqual(out.rowNear, ['Roam near Razor Hill, Durotar, for Copper Veins', 'Veins show on your minimap']);
	assert.deepEqual(out.rowSkin, ['Roam Razormane Grounds for Durotar Tigers and Mottled Boars', 'Loot, then skin them']);
	assert.deepEqual(out.near, ['Roam near Razor Hill, Durotar, for Copper Ore and Rough Stone', 'Veins show on your minimap']);
	assert.deepEqual(out.nearHerb, ['Roam near Razor Hill, Durotar, for herbs', 'Herbs show on your minimap']);
	assert.deepEqual(out.nearSkin, ['Roam near Bloodhoof Village, Mulgore, for beasts (level 1-3)', 'Loot, then skin them']);
	assert.deepEqual(out.mine, ['Roam Red Cloud Mesa for Copper Ore and Rough Stone', 'Veins show on your minimap']);
	assert.deepEqual(out.mine1, ['Roam Red Cloud Mesa for Copper Ore', 'Veins show on your minimap']);
	assert.deepEqual(out.mine0, ['Roam Red Cloud Mesa for ore', 'Veins show on your minimap']);
	assert.deepEqual(out.herb, ['Roam Valley of Trials for Peacebloom and Silverleaf', 'Herbs show on your minimap']);
	assert.deepEqual(out.skin, ['Roam The Golden Plains for beasts (level 1-6)', 'Loot, then skin them']);
	assert.deepEqual(out.skin1, ['Roam The Golden Plains for beasts (level 4)', 'Loot, then skin them']);
	assert.deepEqual(out.skin2, ['Roam Razormane Grounds for Durotar Tiger and Scorpid Worker', 'Loot, then skin them']);
	assert.deepEqual(out.skin3, ['Roam Razormane Grounds for Durotar Tiger and 2 more', 'Loot, then skin them'], 'two names at most');
});

test('the arrow inside the area: the roam line where "Arrived" would be, wrapped at the label\'s width, the label on the way giving way; written again on AREA_CHANGED', () => {
	const out = run('', `local N = Polestar.Nav
local A = N.arrow
E.AreaRoam = function() return { name = "Red Cloud Mesa", verb = "mine", items = { 2770 } } end
N.SetTarget(1412, 45.5, 83.8, "Red Cloud Mesa")
-- Nav sets target.roam while the player is inside the area's outline (the core's); here the player is.
local roam = true
local sample = N.Sample
N.Sample = function(...)
	local s, d, a, x, y, m = sample(...)
	N.GetTarget().roam = roam or nil
	return "arrived", 0, a, x, y, m
end
A:Refresh(); stub.advance(0.3)
local p = A.skinParts
local first = { mode = A.GetMode(), dist = p.distance:GetText(), eta = p.eta:IsShown() and p.eta:GetText() or false, w = p.distance:GetWidth() > 0, label = p.label:IsShown() }
E.AreaRoam = function() return { name = "The Golden Plains", verb = "mine", items = { 2770 } } end
Polestar.Fire("AREA_CHANGED"); stub.advance(0.3)
local second = p.distance:GetText()
roam = false
A:Refresh(); stub.advance(0.3)
emit({ first = first, second = second, plain = p.distance:GetText(), mode = A.GetMode(), label = p.label:IsShown() })`);
	assert.deepEqual(out.first, { mode: 'roam', dist: 'Roam Red Cloud Mesa for Copper Ore', eta: 'Veins show on your minimap', w: true, label: false },
		'the label ("Red Cloud Mesa") would say the place again');
	assert.equal(out.label, true, 'outside the roam state the label is back');
	assert.equal(out.second, 'Roam The Golden Plains for Copper Ore');
	assert.deepEqual([out.mode, out.plain], ['arrived', 'Arrived'], 'outside the roam state: Arrived again');
});

// Through the real Engine (no stand-ins): Guide me on an area row is the player's pick, the arrow leads there, and
// the pick is kept per character and guide step across a guide switch and a reload (the saved variables of the
// first session restored into a second).
const box = (x1, y1, x2, y2) => `${x1},${y1};${x2},${y1};${x2},${y2};${x1},${y2}`;
const realArea = (name, lvl, [x1, y1, x2, y2], extra = '') =>
	`{ map = 1412, x = ${(x1 + x2) / 2}, y = ${(y1 + y2) / 2}, faction = "H", lvl = { min = ${lvl}, max = ${lvl} }, lap = 300, yield = 10, count = 12, area = "${name}", poly = "${box(x1, y1, x2, y2)}"${extra} }`;
const REAL = [realArea('Red Cloud Mesa', 1, [40, 78, 50, 90], ', starter = true, items = "2770"'), realArea('Skywatcher Plateau', 1, [20, 30, 28, 40]),
	realArea('Bael\'dun Digsite', 3, [28, 44, 36, 52], ', near = true, items = "2770"')];
const realRun = (saved, body) => runAddon({
	stubs: ['stub_world.lua'],
	before: `
local w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 0, right = -5000, top = 0, bottom = -5000 })
w.race, w.raceName, w.faction = "Tauren", "Tauren", "Horde"
w.level = 8
w.moveTo(1412, 45, 84)`,
	addons: ['Polestar'],
	saved: saved ? { Polestar: saved } : undefined,
	script: `Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.Set("nav.travel", false)
Polestar.Nav.danger.ZoneAt = function() return 1412 end
Polestar.Maps.GetZoneLevels = function(id) if id == 1412 then return 1, 10, 1 end end
Polestar.RegisterGuide({ id = "test/areas", pack = "test", title = "Mining", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Mine 140 Copper Ore", goals = { { t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${REAL.join(', ')} } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
Polestar.RegisterGuide({ id = "test/other", pack = "test", title = "Other", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Bolts", goals = { { t = "craft", spell = 2964, spellName = "Bolt of Woolen Cloth", item = 2997, itemName = "Bolt of Woolen Cloth", skillLine = 197, count = 1 } } } } })
E = Polestar.Engine
N = Polestar.Nav
local itemName = Polestar.Compat.GetItemName
Polestar.Compat.GetItemName = function(id) if id == 2770 then return "Copper Ore" end return itemName(id) end
stub.login()
Polestar.Set("ui.shown", true)
E.SetGuide("test/areas")
stub.advance(0.6)
GF = Polestar.UI.GuideFrame
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) or s end
function areaRows()
	Polestar.Fire("AREA_CHANGED"); stub.advance(0.2); GF.Layout(); stub.advance(0.3)
	local out = {}
	for _, r in ipairs(GF.RegionFrame("get").List) do
		if r:IsShown() and r.psArea then out[#out + 1] = { name = plain(r.Text:GetText()):gsub("  Best$", ""), on = tostring(r.Icon:GetTexture() or ""):find("icon%-goto$") ~= nil, row = r } end
	end
	return out
end
function dump(v, ind)
	if type(v) == "string" then return string.format("%q", v) end
	if type(v) ~= "table" then return tostring(v) end
	local parts = {}
	for k, x in pairs(v) do
		if type(x) ~= "function" then parts[#parts + 1] = "[" .. (type(k) == "string" and string.format("%q", k) or tostring(k)) .. "] = " .. dump(x) end
	end
	return "{ " .. table.concat(parts, ", ") .. " }"
end
${body}`,
}).emitted[0];

test('the real Engine: Guide me picks the area and leads the arrow there; the pick holds across a guide switch and a reload', () => {
	const first = realRun(null, `
-- Inside the arrow's area (open ground near Bael'dun Digsite): the roam line names it mid-sentence.
stub.world.moveTo(1412, 32, 48); stub.advance(1.5); N.arrow:Refresh(); stub.advance(0.3)
local roamText = N.arrow.skinParts.distance:GetText()
stub.world.moveTo(1412, 45, 84); stub.advance(1.5)
local rows = areaRows()
local before = {}
for i, r in ipairs(rows) do before[i] = r.name .. (r.on and "*" or "") end
local sky
for _, r in ipairs(rows) do if r.name == "Skywatcher Plateau" then sky = r.row end end
sky.psButton:Click(); stub.advance(0.6)
local v = E.AreaChoices(1, 1)
local cur
for _, a in ipairs(v.list) do if a.current then cur = a.name end end
local t = N.GetTarget()
local after = {}
for i, r in ipairs(areaRows()) do after[i] = r.name .. (r.on and "*" or "") end
E.SetGuide("test/other"); stub.advance(0.6); E.SetGuide("test/areas"); stub.advance(0.6)
local back = {}
for i, r in ipairs(areaRows()) do back[i] = r.name .. (r.on and "*" or "") end
emit({ roam = roamText or false, before = table.concat(before, "|"), current = cur or false, target = t and t.stepIndex == 1 and t.goalIndex == 1 or false,
	after = table.concat(after, "|"), back = table.concat(back, "|"), saved = "PolestarCharDB = " .. dump(PolestarCharDB) })`);
	assert.equal(first.before, 'Near Bael\'dun Digsite, Mulgore*|Skywatcher Plateau', 'the best first with the filled pin; Red Cloud Mesa\'s starter area outgrown at level 8');
	assert.equal(first.current, 'Skywatcher Plateau', 'Guide me is the Engine\'s pick');
	assert.equal(first.roam, 'Roam near Bael\'dun Digsite, Mulgore, for Copper Ore', 'the roam line through the real Engine and Nav');
	assert.equal(first.target, true, 'the arrow leads to the step\'s area goal');
	assert.match(first.after, /Skywatcher Plateau\*/);
	assert.match(first.back, /Skywatcher Plateau\*/, 'kept across a guide switch');
	const second = realRun(first.saved, `
E.SetGuide("test/areas"); stub.advance(0.6)
local back = {}
for i, r in ipairs(areaRows()) do back[i] = r.name .. (r.on and "*" or "") end
emit({ back = table.concat(back, "|") })`);
	assert.match(second.back, /Skywatcher Plateau\*/, 'kept across a reload');
});

test('the action row over its areas has no "Choose another" button: the area rows are the choice', () => {
	const out = run('', `at(1)
local r = GF.RegionFrame("areas").List[1]
emit({ alt = r.Alt:IsShown(), text = plain(r.Text:GetText()) })`);
	// The row names the kinds of the step's areas the character's rank gathers (Tin Veins only from Mining 65).
	assert.match(out.text, /^Mine Copper Veins/);
	assert.equal(out.alt, false, 'one control per choice: no ↻ beside the rows that pick the area');
});

test('the skill line heads the card, over the steps before; the step\'s first row is its title (GF.TitleRow)', () => {
	const out = run('Polestar.Set("guideWindow.lastSteps", 1)', `at(2)
local meter, get = GF.RegionFrame("meter"), GF.RegionFrame("get")
local last = Polestar.Theme.GuideParts().last
local function y(f) return select(5, f:GetPoint(1)) end
local second = get.List[2]
emit({ meterY = y(meter), getY = y(get), lastShown = last:IsShown(), lastY = y(last),
	title = GF.TitleRow() == get.List[1], info = get.List[1].psRowInfo.title or false,
	secondTitle = second and second.psRowInfo and second.psRowInfo.title or false })`);
	assert.equal(out.lastShown, true, 'step 1 is listed before');
	assert.ok(out.meterY > out.lastY, `the skill line over the steps before: ${out.meterY} > ${out.lastY}`);
	assert.ok(out.lastY > out.getY, `the steps before over the step: ${out.lastY} > ${out.getY}`);
	assert.equal(out.title, true, 'the item\'s row is the title row');
	assert.equal(out.info, true);
	assert.equal(out.secondTitle, false, 'only the first row');
});

// #5796 (Thom, Herbalism 108): the step "Gather Silverleaf, Earthroot, Mageroyal, Briarthorn, Stranglekelp and
// Bruiseweed until 115" marked Gurubashi Arena Best, an area of Stranglekelp alone, underwater along the coast, and
// its row said only "11 herbs": it read as the place for the step's first herbs. Each area's row and tooltip name
// the kinds that area has (its `nodes`), in the data's order, the rest counted past three; underwater when that is
// all it has. Herbs, ores and fishing waters alike (a water's pools, else its fish).
const HERB_AREAS = `local cs = E.GetGuide().steps[1].goals[1].candidates
cs[1].nodes, cs[2].nodes = "Stranglekelp", "Briarthorn,Bruiseweed,Mageroyal"
cs[3].nodes = "Briarthorn,Bruiseweed,Earthroot,Mageroyal,Silverleaf,Stranglekelp"
local rank = C.GetSkillRank
C.GetSkillRank = function(line) if line == 182 or line == "Herbalism" then return 108, 150 end return rank(line) end
AREAS = { verb = "herb", list = {
	{ i = 1, name = "Near Gurubashi Arena, Stranglethorn Vale", count = 11, safeFrom = 30, minutes = 4, best = true, current = true },
	{ i = 2, name = "Windshear Crag", count = 6, safeFrom = 19, minutes = 9 },
	{ i = 3, name = "Jangolode Mine", count = 14, safeFrom = 14, minutes = 12 } } }
Polestar.Fire("AREA_CHANGED")`;
const TIP = `local function tip(r)
	GameTooltip:Hide(); GameTooltip.lines = {}
	r:GetScript("OnEnter")(r)
	local t = GameTooltip:IsShown() and table.concat(GameTooltip.lines or {}, " / ") or false
	r:GetScript("OnLeave")(r)
	return t and plain(t) or false
end`;

test('each area names the herbs it has, the rest counted past three, and an area of Stranglekelp alone says it is underwater (#5796)', () => {
	const out = run('', `${HERB_AREAS}
${TIP}
GF.frame:SetWidth(900)
at(1)
local f = GF.RegionFrame("areas")
local wide = rows("areas")
local tips = { tip(f.List[2]), tip(f.List[3]), tip(f.List[4]) }
GF.frame:SetWidth(Polestar.UI.MIN_WIDTH)
Polestar.Fire("AREA_CHANGED"); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
local narrow = {}
for i = 2, 4 do
	local r = f.List[i]
	narrow[#narrow + 1] = { sub = plain(r.Sub:GetText()), two = r.Sub:GetStringHeight() <= r.Sub:GetLineHeight() * 2.5 }
end
emit({ wide = wide, tips = tips, narrow = narrow })`);
	assert.deepEqual(out.wide.slice(1).map((a) => [a.text, a.best, a.sub]), [
		['Near Gurubashi Arena, Stranglethorn Vale', true, 'Stranglekelp, underwater  ·  11 herbs  ·  safe from 30  ·  4 min'],
		['Windshear Crag', false, 'Mageroyal, Briarthorn and Bruiseweed  ·  6 herbs  ·  safe from 19  ·  9 min'],
		['Jangolode Mine', false, 'Silverleaf, Earthroot and 4 more  ·  14 herbs  ·  safe from 14  ·  12 min'],
	]);
	assert.match(out.tips[0], /^Near Gurubashi Arena, Stranglethorn Vale \/ /);
	assert.match(out.tips[0], / \/ Herbs \| Stranglekelp, underwater \/ /, 'the tooltip names them on a line of their own');
	assert.match(out.tips[2], / \/ Herbs \| Silverleaf, Earthroot, Mageroyal, Briarthorn, Stranglekelp and Bruiseweed \/ /, 'every kind in the tooltip');
	for (const r of out.narrow) assert.ok(r.two, `two lines at most at the narrowest window: ${r.sub}`);
	assert.match(out.narrow[0].sub, /^Stranglekelp, underwater  ·  /, 'the kinds stay when the line gives way');
	assert.match(out.narrow[2].sub, /^Silverleaf/);
});

test('a kind the character cannot gather yet is not named, and an area with none yet names them all (#5796)', () => {
	const out = run('', `${HERB_AREAS}
C.GetSkillRank = function(line) if line == 182 or line == "Herbalism" then return 60, 75 end return nil end
GF.frame:SetWidth(900)
at(1)
emit(rows("areas"))`);
	assert.deepEqual(out.slice(1).map((a) => a.sub.split('  ·  ')[0]), [
		'Stranglekelp, underwater',
		'Mageroyal',
		'Silverleaf, Earthroot and Mageroyal',
	], 'Herbalism 60: Briarthorn (70), Stranglekelp (85) and Bruiseweed (100) left out where the area has another');
});

test('ore areas name their veins and a fishing water its pools, else its fish (#5796)', () => {
	const out = run('C.GetSkillRank = function(line) if line == 186 or line == "Mining" then return 70, 75 end return nil end; local mine = Polestar.Guides.Get("test/mining").steps[1].goals[1]; mine.level, mine.candidates[2].nodes = 125, "Copper Vein"', `local cs = E.GetGuide().steps[1].goals[1].candidates
${TIP}
GF.frame:SetWidth(900)
at(1)
local f = GF.RegionFrame("areas")
local ore, oreTip = rows("areas"), tip(f.List[2])
cs[1].nodes, cs[1].items = "Oily Blackmouth School", "6358"
cs[2].nodes, cs[2].items = nil, "6291,6289"
cs[3].nodes, cs[3].items = nil, "6303"
local names = { [6291] = "Raw Brilliant Smallfish", [6289] = "Raw Longjaw Mud Snapper", [6358] = "Oily Blackmouth" }
local itemName = C.GetItemName
C.GetItemName = function(id) return names[id] or (id ~= 6303 and itemName(id)) or nil end
AREAS = { verb = "fish", list = {
	{ i = 1, name = "The Merchant Coast", count = 3, safeFrom = 14, minutes = 4, best = true, current = true },
	{ i = 2, name = "Crystal Lake", count = 9, safeFrom = 1, minutes = 6 },
	{ i = 3, name = "Lake Everstill", count = 5, safeFrom = 15, minutes = 9 } } }
Polestar.Fire("AREA_CHANGED"); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit({ ore = ore, oreTip = oreTip, fish = rows("areas"), fishTip = tip(f.List[2]) })`);
	assert.deepEqual(out.ore.slice(1).map((a) => a.sub.split('  ·  ')[0]), ['Copper and Tin Veins', 'Copper and Tin Veins', 'Copper Veins']);
	assert.match(out.oreTip, / \/ Veins \| Copper and Tin Veins \/ /);
	assert.deepEqual(out.fish.slice(1).map((a) => a.sub.split('  ·  ')[0]), [
		'Oily Blackmouth School', 'Raw Brilliant Smallfish and Raw Longjaw Mud Snapper', '5 pools',
	], 'a fish whose name the client does not have yet is left out (the count then leads)');
	assert.match(out.fishTip, / \/ Pools \| Oily Blackmouth School \/ /);
});

// The shipped gathering guides, every area of every step (the whole class: Herbalism, Mining, the paired guides,
// the crafting guides' Get steps, Fishing's waters): each names its kinds, and "underwater" is said of exactly the
// areas whose nodes are Stranglekelp alone. Thom's step: Gurubashi Arena is Stranglekelp, underwater.
test('every area of the shipped gathering guides with nodes or fish names its kinds; underwater exactly where Stranglekelp is all it has (#5796)', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar', 'Polestar_Guides'],
		login: true,
		script: `
local G, KC = Polestar.Guides, Polestar.KindCraft
local C = Polestar.Compat
C.GetSkillRank = function() return nil end
local fish = { [6291] = "Raw Brilliant Smallfish" }
C.GetItemName = function(id) return fish[id] or ("Fish " .. id) end
local LINE = { [182] = 182, [186] = 186, [356] = 356 }
local areas, named, under, wrong, missing, thom = 0, 0, 0, {}, {}, nil
for _, h in ipairs(G.List()) do
	if h.id:find("^forever/professions/") then
		local steps, fresh = G.Peek(h.id)
		for si, st in ipairs(steps or {}) do
			local lines = {}
			for _, g in ipairs(st.goals or {}) do
				local line = g.skillLine or (type(g.gather) == "table" and g.gather.skillLine)
				local c1 = g.candidates and g.candidates[1]
				if LINE[line] and c1 and c1.poly then lines[g.candidates] = lines[g.candidates] and "pair" or line end
			end
			for cands, line in pairs(lines) do
				local pair = line == "pair"
				for _, c in ipairs(cands) do
					areas = areas + 1
					local k = KC.AreaKinds(pair and 182 or line, c, pair)
					if k then
						named = named + 1
					elseif c.nodes or c.items then
						-- (A water with neither: a skill step's, nothing to name; its count says it.)
						missing[#missing + 1] = h.id .. " " .. si .. " " .. tostring(c.area)
					end
					local alone = c.nodes == "Stranglekelp"
					if k and k.underwater then under = under + 1 end
					if k and (k.underwater or false) ~= alone then wrong[#wrong + 1] = h.id .. " " .. si .. " " .. tostring(c.area) end
					if h.id == "forever/professions/herbalism" and c.area == "Gurubashi Arena" and st.title:find("Bruiseweed until 115", 1, true) then
						thom = k and k.words
					end
				end
			end
		end
		G.Unpeek(h.id, fresh)
	end
end
emit({ areas = areas, named = named, under = under, wrong = wrong, missing = missing, thom = thom })`,
	}).emitted;
	const list = (v) => (Array.isArray(v) ? v : Object.values(v ?? {}));
	assert.ok(out.areas > 1000, `areas in the shipped gathering guides: ${out.areas}`);
	assert.deepEqual(list(out.missing).slice(0, 10), [], `areas naming no kind (${list(out.missing).length} of ${out.areas})`);
	assert.deepEqual(list(out.wrong).slice(0, 10), [], 'underwater said of an area that has more than Stranglekelp, or not said of one that has it alone');
	assert.ok(out.under > 10, `underwater areas: ${out.under}`);
	assert.equal(out.thom, 'Stranglekelp, underwater', 'Thom\'s Gurubashi Arena');
});
