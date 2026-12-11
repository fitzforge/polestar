'use strict';
// Node spawn markers (Nav/Nodes.lua; Polestar 0.4.4, Fitz: "I've loaded the guide for copper ore. Copper Ore spawn
// locations have spawned on my map. I run around collecting and mine. Simple."). While a gathering guide's tab is
// open, active or not, its current step's node kinds show on zone maps and the minimap: only the kinds the step names
// (its areas' `nodes`), never every kind the skill could gather; never on a continent, nor on a view zoomed out past
// the yards-per-unit limit; the minimap visits only the grid squares around the player and redraws only when its view
// changes; the window's line under the areas says which spawns show, with the switch (nav.gatherNodes) that hides them
// for every gathering tab and is kept over a reload; a crafting guide's material shows its spawns while it is gathered,
// none while it is bought.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// The base-60 digits of Core/NodeData.lua (tools/lib/professions/gathering/spots.js): a point in 3599ths of the map.
const DIGITS = '0123456789ABCDEFGHIJKLMNOPQRSTUVWYabcdefghijklmnopqrstuvwy+/';
const enc = (v) => {
	const n = Math.max(0, Math.min(3599, Math.round((v / 100) * 3599)));
	return DIGITS[Math.floor(n / 60)] + DIGITS[n % 60];
};
// n points on a grid inside [x0, x1] x [y0, y1] (map percent), deterministic.
const grid = (n, x0, y0, x1, y1) => {
	const side = Math.ceil(Math.sqrt(n));
	let s = '';
	for (let i = 0; i < n; i++) {
		const x = x0 + ((i % side) + 0.5) * ((x1 - x0) / side);
		const y = y0 + (Math.floor(i / side) + 0.5) * ((y1 - y0) / side);
		s += enc(x) + enc(y);
	}
	return s;
};
// Mulgore (1412, live frame): 306 Copper Veins over the zone, a few Poor Copper Veins, Tin, Iron, Gold, Mithril,
// herbs and pools; a creature for Skinning.
const NODE_DATA = `Polestar.NodeData = {
	kinds = {
		{ "Copper Vein", 186, 1, 0, 2770, "2770,2835", 1731 },
		{ "Poor Copper Vein", 186, 1, 1, 2770, "2770,2835", 562111 },
		{ "Tin Vein", 186, 65, 0, 2771, "2771,2836", 1732 },
		{ "Iron Deposit", 186, 125, 0, 2772, "2772", 1735 },
		{ "Gold Vein", 186, 155, 0, 2776, "2776", 1734 },
		{ "Mithril Deposit", 186, 175, 0, 3858, "3858", 2040 },
		{ "Peacebloom", 182, 1, 0, 2447, "2447", 1618 },
		{ "Silverleaf", 182, 1, 0, 765, "765", 1617 },
		{ "Firefin Snapper School", 356, 1, 0, 6359, "", 180657 },
	},
	maps = {
		[1412] = "l;1:${grid(306, 25, 15, 75, 90)};2:${grid(6, 44, 78, 48, 84)};3:${grid(40, 30, 30, 60, 60)};4:${grid(12, 60, 20, 70, 30)};5:${grid(8, 62, 22, 68, 28)};6:${grid(10, 61, 21, 69, 29)};7:${grid(60, 35, 40, 55, 70)};8:${grid(50, 36, 41, 56, 71)};9:${grid(9, 42, 58, 46, 62)}",
	},
	beasts = {
		[2959] = { "Prairie Stalker", 7, "1412l:${grid(30, 40, 50, 60, 70)}" },
	},
}`;

const POLY = 'poly = "40,78;48,78;48,86;40,86"';
const area = (name, extra) => `{ map = 1412, x = 44, y = 82, faction = "AH", lvl = { min = 1, max = 1 }, lap = 300, count = 12, area = "${name}", ${extra}, ${POLY} }`;
const MINING = `{ id = "test/mining", pack = "test", title = "Mining 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 300 } },
	steps = {
		{ title = "Mine 140 Copper Ore", section = 1, goals = {
			{ t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 },
				candidates = { ${area('Red Cloud Mesa', 'yield = 9, items = "2770,2835", nodes = "Copper Vein,Poor Copper Vein"')} } } } },
		{ title = "Mine Copper and Tin until 125", section = 1, goals = {
			{ t = "skill", skill = "Mining", skillLine = 186, level = 125, candidates = { ${area('Red Cloud Mesa', 'gain = 6, items = "2770,2771", nodes = "Copper Vein,Tin Vein"')} } } } },
		{ title = "Mine Iron, Gold and Mithril until 230", section = 1, goals = {
			{ t = "skill", skill = "Mining", skillLine = 186, level = 230, candidates = { ${area('Red Cloud Mesa', 'gain = 6, items = "2772,2776,3858", nodes = "Gold Vein,Iron Deposit,Mithril Deposit"')} } } } },
	} }`;
const HERBS = `{ id = "test/herbs", pack = "test", title = "Herbalism 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Herbalism", skillLine = 182, from = 1, to = 300 } },
	steps = { { title = "Gather Peacebloom and Silverleaf until 50", section = 1, goals = {
		{ t = "skill", skill = "Herbalism", skillLine = 182, level = 50, candidates = { ${area('Red Cloud Mesa', 'gain = 6, items = "2447,765", nodes = "Peacebloom,Silverleaf"')} } } } } } }`;
const FISHING = `{ id = "test/fishing", pack = "test", title = "Fishing 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Fishing", skillLine = 356, from = 1, to = 300 } },
	steps = { { title = "Fish until 75", section = 1, goals = { { t = "skill", skill = "Fishing", skillLine = 356, level = 75, map = 1412, x = 44, y = 60 } } } } }`;
const SKINNING = `{ id = "test/skinning", pack = "test", title = "Skinning 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Skinning", skillLine = 393, from = 1, to = 300 } },
	steps = { { title = "Skin Prairie Stalkers until 50", section = 1, goals = {
		{ t = "skill", skill = "Skinning", skillLine = 393, level = 50, candidates = { ${area('The Golden Plains', 'gain = 6, beasts = "2959:30", levels = { min = 6, max = 8 }')} } } } } } }`;
const SMITHING = `{ id = "test/smithing", pack = "test", title = "Blacksmithing 1-300", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Blacksmithing", skillLine = 164, from = 1, to = 75 } },
	steps = { { title = "Get Rough Stone", section = 1, goals = {
		{ t = "collect", item = 2835, itemName = "Rough Stone", count = 40, gather = { rank = 1, skill = "Mining", skillLine = 186 },
			candidates = { ${area('Red Cloud Mesa', 'yield = 9, items = "2835", nodes = "Copper Vein"')} } },
		{ t = "auction", item = 2835, itemName = "Rough Stone", count = 40 } } } } }`;
const LEVELING = `{ id = "test/level", pack = "test", title = "Mulgore 1-10", minLevel = 1, maxLevel = 10,
	steps = { { title = "Go to Bloodhoof Village", goals = { { t = "goto", map = 1412, x = 47, y = 59 } } } } }`;

// `who`: the character before the login (a race, a level), in place of the default level 9 one.
const script = (body, who = 'w.setLevel(9)') => `
w = stub.world
w.addMap(1412, { name = "Mulgore", c = 1, left = 2047.917, right = -3089.583, top = -272.917, bottom = -3697.917, parent = 1414 })
w.addMap(1414, { name = "Kalimdor", c = 1, left = 12000, right = -12000, top = 12000, bottom = -12000, mapType = 2 })
w.moveTo(1412, 44, 82)
w.setZone("Mulgore", "Red Cloud Mesa")
${who}
${NODE_DATA}
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
for _, g in ipairs({ ${MINING}, ${HERBS}, ${FISHING}, ${SKINNING}, ${SMITHING}, ${LEVELING} }) do Polestar.RegisterGuide(g) end
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local C = Polestar.Compat
-- Mining far enough for every test step; the other skills low, so their one-step guides stay open.
local ranks = { [186] = 230, Mining = 230, [182] = 20, [356] = 20, [393] = 20 }
C.GetSkillRank = function(line) if ranks[line] then return ranks[line], 300 end return nil end
E, N, Nodes = Polestar.Engine, Polestar.Nav, Polestar.Nodes
Polestar.Set("nav.worldPins", true); Polestar.Set("nav.minimapPins", true)
-- The kinds shown now, by name (a beast's by its negative creature id).
function shown()
	local out = {}
	for i, k in ipairs(Nodes.Selected()) do out[i] = k < 0 and ("beast " .. -k) or Nodes.Kinds()[k].name end
	return out
end
-- Tabs: the guides open, \`active\` the one in front; the step each shows.
function open(list, active)
	for _, id in ipairs(list) do E.OpenTab(id, false) end
	E.SetGuide(active); stub.advance(0.6)
	N.layers.Update(); stub.advance(0.2)
end
-- The world map open on \`map\` at canvas scale \`scale\`, one frame run: the markers drawn there.
function mapOn(map, scale)
	stub.worldMapID = map
	local canvas = WorldMapFrame:GetCanvas()
	canvas:SetSize(1002, 668)
	WorldMapFrame.ScrollContainer.currentScale = scale or 1
	WorldMapFrame:Show()
	stub.runMapFrame(WorldMapFrame, 0.05); stub.runMapFrame(WorldMapFrame, 0.05)
	return Nodes.stats.worldShown
end
-- The saved variables as Lua (the reload's PolestarDB).
function dump(v)
	if type(v) == "string" then return string.format("%q", v) end
	if type(v) ~= "table" then return tostring(v) end
	local parts = {}
	for k, x in pairs(v) do
		if type(x) ~= "function" then parts[#parts + 1] = "[" .. (type(k) == "string" and string.format("%q", k) or tostring(k)) .. "] = " .. dump(x) end
	end
	return "{ " .. table.concat(parts, ", ") .. " }"
end
${body}`;

const run = (body, saved, who) => runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], saved: saved ? { Polestar: saved } : undefined, script: script(body, who) }).emitted[0];

test('an open Mining tab in the background shows its Copper step\'s veins on the zone map and the minimap, none on the continent', () => {
	const out = run(`open({ "test/mining", "test/level" }, "test/level")
local kinds = shown()
local zone = mapOn(1412, 1)
local continent = mapOn(1414, 1)
local mm = Nodes.stats.mmShown
emit({ kinds = kinds, zone = zone, continent = continent, mm = mm })`);
	assert.deepEqual(out.kinds, ['Copper Vein', 'Poor Copper Vein'], 'the step\'s named kind and its variant, no other ore');
	assert.equal(out.zone, 312, 'every Copper Vein spawn of Mulgore (306) and the Poor Copper Veins (6) on its zone map');
	assert.equal(out.continent, 0, 'none on Kalimdor');
	assert.ok(out.mm > 0, `rings on the minimap around the player: ${out.mm}`);
});

test('the kinds per step: Copper alone shows no Tin; Copper and Tin both; Iron, Gold and Mithril each with its own icon', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
local copper = shown()
E.Goto(2); stub.advance(0.6); Polestar.Fire("STEP_CHANGED"); stub.advance(0.2)
local both = shown()
E.Goto(3); stub.advance(0.6); Polestar.Fire("STEP_CHANGED"); stub.advance(0.2)
local three = shown()
local icons = {}
for _, k in ipairs(Nodes.Selected()) do icons[#icons + 1] = Nodes.Kinds()[k].icon end
local zone = mapOn(1412, 1)
emit({ copper = copper, both = both, three = three, icons = icons, zone = zone })`);
	assert.deepEqual(out.copper, ['Copper Vein', 'Poor Copper Vein']);
	assert.ok(!out.copper.includes('Tin Vein'), 'no Tin on a Copper step');
	assert.deepEqual(out.both, ['Copper Vein', 'Poor Copper Vein', 'Tin Vein']);
	assert.deepEqual(out.three, ['Iron Deposit', 'Gold Vein', 'Mithril Deposit']);
	assert.equal(new Set(out.icons).size, 3, 'three kinds, three icons');
	assert.equal(out.zone, 30, 'their 12 + 8 + 10 spawns on the zone map');
});

test('Herbalism shows its step\'s herbs, Fishing the pools, Skinning its creatures; two gathering tabs show both', () => {
	const out = run(`open({ "test/herbs" }, "test/herbs")
local herbs = shown()
open({ "test/fishing" }, "test/fishing")
local both = shown()
E.CloseTab(1); E.CloseTab(1); stub.advance(0.3)
open({ "test/skinning" }, "test/skinning")
local beasts = shown()
local zone = mapOn(1412, 1)
emit({ herbs = herbs, both = both, beasts = beasts, zone = zone })`);
	assert.deepEqual(out.herbs, ['Peacebloom', 'Silverleaf']);
	assert.deepEqual(out.both, ['Peacebloom', 'Silverleaf', 'Firefin Snapper School'], 'the Herbalism tab in the background and the Fishing tab in front');
	assert.deepEqual(out.beasts, ['beast 2959']);
	assert.equal(out.zone, 30, 'the Prairie Stalkers\' spawns');
});

test('zoom: a zone map at its scale shows the markers, the same map zoomed far out shows none', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
emit({ near = mapOn(1412, 1), far = mapOn(1412, 0.02) })`);
	assert.equal(out.near, 312);
	assert.equal(out.far, 0, 'more than 22 yards a unit on screen: no carpet of dots');
});

// Fitz, 0.4.4: "On the normal map, these icons are way too big (I have this zoomed in all the way)". The zone map's
// spawn icons stay smaller than the guide's own pins (15.4 px zoomed out), never grow as the map zooms in (where the
// spawns spread out), and follow "World map size" (nav.worldIconSize) as the guide's pins do, at once.
test('a spawn icon on the zone map: smaller than the guide\'s pins, never larger zoomed in, and it follows World map size', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
-- The first shown spawn icon's size on screen (its canvas's scale times its own), the map at zoom \`z\` (0..1), scale \`s\`.
function iconPx(z, s)
	if z then WorldMapFrame.ScrollContainer.zoomPercent = z; mapOn(1412, s) end
	stub.runMapFrame(WorldMapFrame, 0.05)
	local function find(f)
		local shadow, icon = false, nil
		for _, r in ipairs({ f:GetRegions() }) do
			if r:IsShown() then
				if tostring(r:GetTexture() or ""):find("node%-shadow") then shadow = true
				elseif r:GetDrawLayer() == "ARTWORK" then icon = icon or r end
			end
		end
		if shadow and icon then return icon end
		for _, c in ipairs({ f:GetChildren() }) do
			local hit = find(c)
			if hit then return hit end
		end
	end
	local icon = find(WorldMapFrame:GetCanvas())
	return icon and icon:GetWidth() * WorldMapFrame:GetCanvasScale() or false
end
local r = { out = iconPx(0, 1), zin = iconPx(1, 2.5) }
iconPx(0, 1)
Polestar.Set("nav.worldIconSize", 1.5)
r.big = iconPx()
emit(r)`);
	assert.ok(out.out, 'a spawn icon on the zone map');
	assert.ok(out.out < 15.4, `zoomed out ${out.out} px: smaller than the guide's pins`);
	assert.ok(out.zin <= out.out, `zoomed in ${out.zin} px, never larger than zoomed out (${out.out} px)`);
	assert.ok(Math.abs(out.big - out.out * 1.5) < 1e-6, `World map size 150%: ${out.big} px, 1.5 times ${out.out}, at once`);
});

test('the minimap visits only the grid squares around the player, shows at most its cap, and redraws only when its view changes', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
local s = Nodes.stats
Minimap:SetSize(140, 140)
local c, x, y = Polestar.Compat.GetPlayerWorldPosition()
s.mmVisited, s.mmDraws = 0, 0
Nodes.DrawMinimap(c, x, y, 233, nil, false)
local visited, shown1 = s.mmVisited, s.mmShown
-- Zoomed far out: more veins in view than the cap.
Nodes.DrawMinimap(c, x, y, 2500, nil, false)
local capped = s.mmShown
local draws = s.mmDraws
stub.advance(2)
emit({ visited = visited, shown = shown1, capped = capped, still = s.mmDraws - draws })`);
	assert.ok(out.visited > 0 && out.visited < 80, `a few grid squares' worth of 312 points: ${out.visited}`);
	assert.ok(out.shown > 0 && out.shown <= out.visited);
	assert.equal(out.capped, 80, 'the nearest 80 when more are in view');
	assert.equal(out.still, 0, 'standing still: no redraw');
});

test('the window\'s line under the areas names the spawns; its switch hides that guide\'s spawns only, kept over a reload; Settings is the master', () => {
	const first = run(`open({ "test/herbs", "test/mining" }, "test/mining")
local GF = Polestar.UI.GuideFrame
Polestar.Set("ui.shown", true); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
local line = Nodes.StepLine(E.GetStepIndex())
local f = GF.RegionFrame("get") or GF.RegionFrame("areas")
local row = f and f.psSpawns
local listed = row and row:IsShown() and row.Text:GetText() or false
local glyph = row.Icon:IsShown()
local both = shown()
row.psButton:Click(); stub.advance(0.3)
local off = Nodes.StepLine(E.GetStepIndex())
emit({ line = line.texts, listed = listed, glyph = glyph, both = both, offText = off.texts, after = shown(), master = Polestar.Get("nav.gatherNodes"),
	zone = mapOn(1412, 1), saved = "PolestarDB = " .. dump(PolestarDB) .. "\\nPolestarCharDB = " .. dump(PolestarCharDB) })`);
	assert.deepEqual(first.line, ['Copper spawns on your map and minimap', 'Ore spawns on your map and minimap', 'Ore spawns on your map'],
		'the English node noun dropped ("spawns" says it), then the category, then the short form');
	assert.equal(first.listed, 'Copper spawns on your map and minimap', 'under the areas, with its switch: the kind fits at the default width');
	assert.equal(first.glyph, false, 'no mark of its own: its words on the rows\' text column');
	assert.ok(first.both.includes('Copper Vein') && first.both.includes('Peacebloom'), `both tabs' kinds: ${first.both}`);
	assert.deepEqual(first.offText, ['Copper spawns hidden', 'Ore spawns hidden']);
	assert.ok(!first.after.includes('Copper Vein') && first.after.includes('Peacebloom'), `Mining off, Herbalism's herbs stay: ${first.after}`);
	assert.equal(first.master, true, 'the Settings master untouched');
	assert.ok(first.zone > 0, 'the herbs still on the zone map');
	const second = run(`open({ "test/herbs", "test/mining" }, "test/mining")
local r = { n = shown(), text = Nodes.StepLine(E.GetStepIndex()).texts[1] }
Polestar.Set("nav.gatherNodes", false); stub.advance(0.3)
r.masterOff = #Nodes.Selected()
r.line = Nodes.StepLine(E.GetStepIndex())
emit(r)`, first.saved);
	assert.ok(!second.n.includes('Copper Vein') && second.n.includes('Peacebloom'), `kept over a reload: ${second.n}`);
	assert.equal(second.text, 'Copper spawns hidden');
	assert.equal(second.masterOff, 0, 'Settings off: no spawns anywhere');
	assert.equal(second.line.master, false, 'the line knows the master is off (its switch greyed)');
});

test('several kinds read once in English: "Copper and Tin spawns"; past two the category, never "and N more"; Fishing "Fishing pool spawns"; Skinning "Beast spawns"', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
E.Goto(2); stub.advance(0.6)
local tin = Nodes.StepLine(2).texts
E.Goto(3); stub.advance(0.6)
local three = Nodes.StepLine(3).texts
open({ "test/fishing" }, "test/fishing")
local fish = Nodes.StepLine(1).texts
open({ "test/skinning" }, "test/skinning")
emit({ tin = tin, three = three, fish = fish, skin = Nodes.StepLine(1).texts })`);
	assert.deepEqual(out.tin, ['Copper and Tin spawns on your map and minimap', 'Ore spawns on your map and minimap', 'Ore spawns on your map']);
	assert.deepEqual(out.three, ['Ore spawns on your map and minimap', 'Ore spawns on your map']);
	assert.deepEqual(out.fish, ['Fishing pool spawns on your map and minimap', 'Fishing pool spawns on your map']);
	assert.deepEqual(out.skin, ['Prairie Stalker spawns on your map and minimap', 'Beast spawns on your map and minimap', 'Beast spawns on your map']);
});

test('the line keeps one line at the narrowest window: the first words that fit beside the switch, which stands in the count column', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
local GF = Polestar.UI.GuideFrame
Polestar.Set("ui.shown", true); stub.advance(0.5)
-- Mining 30: the Copper and Tin step (2) open.
Polestar.Compat.GetSkillRank = function(line) if line == 186 then return 30, 300 end return 20, 300 end
E.Goto(2); stub.advance(0.6); Polestar.Fire("AREA_CHANGED"); stub.advance(0.2)
local texts = Nodes.StepLine(2).texts
-- The window's row now: its words, which of its forms they are, the first form that fits its text column.
local function look()
	GF.Layout(); stub.advance(0.5)
	local f = GF.RegionFrame("areas")
	local row = f and f.psSpawns
	local b = row.psButton
	local _, _, _, bx = b:GetPoint(1)
	local text, at, first = row.Text:GetText(), nil, nil
	for i, s in ipairs(texts) do
		if s == text then at = i end
		row.Text:SetText(s)
		if not first and math.ceil(row.Text:GetUnboundedStringWidth()) <= row.Text:GetWidth() then first = i end
	end
	row.Text:SetText(text)
	return { at = at or false, first = first or #texts, wraps = row.Text:GetWordWrap(), edge = -bx * b:GetScale(), scale = b:GetScale(), h = row:GetHeight(), w = row.Text:GetWidth() }
end
local wide = look()
GF.frame:SetWidth(Polestar.UI.MIN_WIDTH)
emit({ wide = wide, narrow = look(), n = #texts })`);
	assert.equal(out.wide.at, out.wide.first, 'the first of its words that fits');
	assert.equal(out.narrow.at, out.narrow.first, 'the first that fits at the narrowest window too, the last giving way when none does');
	assert.ok(out.narrow.w < out.wide.w && out.narrow.at >= out.wide.at, 'narrower words for a narrower column');
	assert.equal(out.narrow.wraps, false, 'one line');
	assert.equal(out.wide.edge, 10, 'the switch\'s right edge where a row\'s count ends (the count column)');
	assert.ok(out.wide.h <= 26, `one small line beside the switch, no goal row's least height: ${out.wide.h}`);
	assert.equal(out.wide.scale, 0.8, 'a smaller switch than a settings row\'s');
});

// Every AREA_CHANGED once rebuilt the markers (Layers.Update -> Nodes.Update: the tabs' wants read
// again, both maps redrawn), 3-6 ms and 0.5 MB each. Stepping into or out of the area, or its turning mined out,
// changes no kind shown: those events ("state") skip the markers, and a layers update that changes no kind draws
// nothing again; a step change still swaps them.
test('walking into or out of the area leaves the markers as they are; a step change still swaps them', () => {
	const out = run(`open({ "test/mining" }, "test/mining")
-- The markers drawn again from what they show (a minimap redraw for the player's own move is the view's, not this).
local function draws() return Nodes.stats.redraws end
local d0 = draws()
local function step(map, x, y, sub) w.moveTo(map, x, y); w.setZone("Mulgore", sub); stub.advance(1.2) end
local r = { inside = E.AreaChoices(1, 1).list[1].here }
local fired = {}
Polestar.On("AREA_CHANGED", function(what) fired[#fired + 1] = what or "area" end)
step(1412, 44, 50, "")
r.outside = E.AreaChoices(1, 1).list[1].here
step(1412, 44, 82, "Red Cloud Mesa")
r.back = E.AreaChoices(1, 1).list[1].here
r.fired = table.concat(fired, ",")
r.draws = draws() - d0
E.Goto(2); stub.advance(0.6)
r.stepped = draws() - d0
r.shown = shown()
emit(r)`);
	assert.deepEqual([out.inside, out.outside, out.back], [true, false, true], 'out of the area and back in');
	assert.match(out.fired, /^state(,state)*$/, `the area events say only the player's standing changed: ${out.fired}`);
	assert.equal(out.draws, 0, 'no marker drawn again for walking out of the area and back in');
	assert.ok(out.stepped > 0, 'the step change draws them again');
	assert.ok(out.shown.includes('Tin Vein'), `the next step's kinds: ${out.shown}`);
});

test('a crafting guide\'s material: its spawns while it is gathered, none while it is bought', () => {
	const out = run(`open({ "test/smithing" }, "test/smithing")
local gathered = shown()
Polestar.Materials.SetWay("test/smithing", 2835, "buy"); stub.advance(0.5)
local bought = shown()
emit({ gathered = gathered, bought = bought, line = Nodes.StepLine(1) or false })`);
	assert.deepEqual(out.gathered, ['Copper Vein', 'Poor Copper Vein'], 'the kind and its variant');
	assert.deepEqual(Object.values(out.bought), [], 'Lua\'s empty table reads as {}');
	assert.equal(out.line, false, 'no spawns line for a material bought');
});

// A Tauren at Red Cloud Mesa (12/140 Copper Ore): the area once read "13 veins" over a carpet of spawn markers,
// and "mined out" after a while of standing still. An area counts the spawns its markers show inside its outline
// (Nav/Nodes.lua SpawnsIn over the merged spawn data); it is mined out once 70% of them were passed within the
// minimap's tracking reach and nothing was gathered there for 3 minutes.
const decoded = (v) => (Math.round((v / 100) * 3599) / 3599) * 100;
const gridPts = (n, x0, y0, x1, y1) => {
	const side = Math.ceil(Math.sqrt(n));
	const out = [];
	for (let i = 0; i < n; i++) out.push([decoded(x0 + ((i % side) + 0.5) * ((x1 - x0) / side)), decoded(y0 + (Math.floor(i / side) + 0.5) * ((y1 - y0) / side))]);
	return out;
};
test('an area counts the spawns its markers show inside its outline, not the builder\'s nodes up at once', () => {
	const inBox = (p) => p[0] > 40 && p[0] < 48 && p[1] > 78 && p[1] < 86;
	const want = gridPts(306, 25, 15, 75, 90).filter(inBox).length + gridPts(6, 44, 78, 48, 84).filter(inBox).length;
	const out = run(`open({ "test/mining" }, "test/mining")
E.GetGuide().steps[1].goals[1].candidates[1].count = 3
local v = E.AreaChoices(1, 1)
emit({ count = v and v.list[1] and v.list[1].count or false })`);
	assert.ok(want > 3, `the fixture's copper inside the outline: ${want}`);
	assert.equal(out.count, want, 'the Copper and Poor Copper spawns inside Red Cloud Mesa\'s outline (its line says count 3)');
});

test('mined out: 70% of the area\'s spawns passed within the minimap\'s reach and nothing gathered for 3 minutes; a pass counts for one respawn time', () => {
	// Red Cloud Mesa and a second, smaller area to offer next.
	const two = `{ id = "test/mining2", pack = "test", title = "Mining", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 300 } },
	steps = { { title = "Mine 140 Copper Ore", section = 1, goals = {
		{ t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 },
			candidates = { ${area('Red Cloud Mesa', 'yield = 9, items = "2770,2835", nodes = "Copper Vein,Poor Copper Vein", respawn = 300')},
				{ map = 1412, x = 30, y = 30, faction = "AH", lvl = { min = 1, max = 1 }, lap = 300, count = 2, area = "Thunder Bluff", yield = 1, items = "2770", nodes = "Copper Vein", poly = "29,29;31,29;31,31;29,31" } } } } } } }`;
	// Zoomed in (133 yd across), the minimap shows a corner of the 410 x 274 yd area at a time.
	const setup = `Polestar.RegisterGuide(${two})
stub.minimapZoom = 5
open({ "test/mining2" }, "test/mining2")
local r = {}
local function out() return E.AreaChoices(1, 1).out or false end
local function sweep(x1)
	for y = 78.5, 85.5, 1.5 do
		for x = 40.5, x1, 1 do w.moveTo(1412, x, y); stub.advance(0.6) end
	end
	w.moveTo(1412, 44, 82); stub.advance(0.6)
end
`;
	const out = run(`${setup}
stub.advance(600); r.still = out() -- standing at 44,82 for ten minutes
sweep(43.5) -- the western half
stub.advance(240); r.half = out()
w.addItem(2770, 1); stub.advance(0.6) -- a vein
sweep(47.5)
stub.advance(120); r.soon = out()
stub.advance(70); r.quiet = out()
emit(r)`);
	assert.equal(out.still, false, 'ten minutes standing still, most spawns out of the minimap\'s reach: not mined out');
	assert.equal(out.half, false, 'half the area looked over: not mined out');
	assert.equal(out.soon, false, 'all looked over, but two and a half minutes since the last gather: not yet');
	assert.ok(out.quiet && out.quiet.name === 'Red Cloud Mesa', `all looked over, nothing gathered for 3 minutes: ${JSON.stringify(out.quiet)}`);
	const late = run(`${setup}
sweep(47.5)
stub.advance(200); w.addItem(2770, 1); stub.advance(0.6) -- a vein after all, more than three minutes after the sweep
stub.advance(250); r.expired = out() -- quiet for 4 minutes, but the sweep is older than the respawn time now
emit(r)`);
	assert.equal(late.expired, false, 'the passes older than the area\'s respawn count no more: not mined out');
});

// Jangolode Mine and Jaguero Isle take longer to sweep than a node's respawn, so
// 70% was never passed inside one respawn time. A pass counts for the area's own sweep (`lap`) when that is longer.
test('mined out in a big area: a pass counts for the area\'s sweep time when that is longer than its respawn', () => {
	const guide = (lap) => `{ id = "test/big", pack = "test", title = "Mining", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 300 } },
	steps = { { title = "Mine 140 Copper Ore", section = 1, goals = {
		{ t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 },
			candidates = { ${area('Red Cloud Mesa', 'yield = 9, items = "2770,2835", nodes = "Copper Vein,Poor Copper Vein", respawn = 300, lap = LAP')},
				{ map = 1412, x = 30, y = 30, faction = "AH", lvl = { min = 1, max = 1 }, lap = 300, count = 2, area = "Thunder Bluff", yield = 1, items = "2770", nodes = "Copper Vein", poly = "29,29;31,29;31,31;29,31" } } } } } } }`.replace('LAP', lap);
	// The west half, a long time away (past the respawn, inside the sweep time), the east half, three quiet minutes:
	// no gather anywhere.
	const swept = (lap) => run(`Polestar.RegisterGuide(${guide(lap)})
stub.minimapZoom = 5
open({ "test/big" }, "test/big")
local function sweep(x0, x1)
	for y = 78.5, 85.5, 1.5 do
		for x = x0, x1, 1 do w.moveTo(1412, x, y); stub.advance(0.6) end
	end
end
sweep(40.5, 42.5)
w.moveTo(1412, 44, 60); stub.advance(400) -- away, out of the area: nothing passed meanwhile
sweep(45.5, 47.5)
w.moveTo(1412, 47, 82); stub.advance(190) -- three quiet minutes back in it
emit({ out = E.AreaChoices(1, 1).out or false })`).out;
	const big = swept(900);
	assert.ok(big && big.name === 'Red Cloud Mesa', `a 15-minute sweep: the west half still counts 10 minutes on, mined out: ${JSON.stringify(big)}`);
	assert.equal(swept(300), false, 'a 5-minute sweep: the west half no longer counts, not mined out');
});

// Fitz's try12.1 (a Tauren at Mulgore's south rim, Mining 13, "Get Copper Ore"): the "Brambleblade Ravine" area grew
// from the ravine's veins and a patch on Red Cloud Mesa's south rim, so its outline reached the rim. With it picked,
// the arrow led 11 yards to its outline's corner, in empty ground, and never arrived: the client named the spot Red
// Cloud Mesa, another of the step's areas. The arrow leads to the nearest cluster of the area's own veins, and standing
// by its veins is arriving there whatever the subzone.
test('Guide me leads to the nearest cluster of the area\'s own veins, never an empty edge; by its veins the arrow rests; unpicked, the area stood in leads', () => {
	const cluster = (x0, y0) => {
		let s = '';
		for (let i = 0; i < 16; i++) s += enc(x0 + (i % 4) * 0.4) + enc(y0 + Math.floor(i / 4) * 0.4);
		return s;
	};
	// The mesa's own veins (M), the rim patch (Y: in the mesa's subzone, inside both outlines), the ravine (X).
	const veins = `${cluster(44, 84)}${cluster(51, 92.5)}${cluster(59, 81)}`;
	const mesa = `{ map = 1412, x = 48, y = 86, faction = "AH", lvl = { min = 1, max = 1 }, lap = 552, count = 8, area = "Red Cloud Mesa", aid = 220, yield = 7.8, items = "2770,2835", nodes = "Copper Vein", poly = "40,78;56,78;56,95.5;40,95.5" }`;
	const ravine = `{ map = 1412, x = 54, y = 87.5, faction = "AH", lvl = { min = 1, max = 1 }, lap = 416, count = 6, area = "Brambleblade Ravine", aid = 358, yield = 6.1, items = "2770,2835", nodes = "Copper Vein", poly = "46,80;62,80;62,95.5;46,95.5" }`;
	const guide = `{ id = "test/rim", pack = "test", title = "Mining", minLevel = 1, maxLevel = 60, category = "Professions",
	sections = { { skill = "Mining", skillLine = 186, from = 1, to = 300 } },
	steps = { { title = "Mine 140 Copper Ore", section = 1, goals = {
		{ t = "collect", item = 2770, itemName = "Copper Ore", count = 140, gather = { rank = 1, skill = "Mining", skillLine = 186 }, candidates = { ${ravine}, ${mesa} } } } } } }`;
	const setup = `Polestar.NodeData.maps[1412] = "l;1:${veins}"
local names = { [220] = "Red Cloud Mesa", [358] = "Brambleblade Ravine" }
C_Map.GetAreaInfo = function(id) return names[id] end
Polestar.RegisterGuide(${guide})
w.moveTo(1412, 55, 95); w.setZone("Mulgore", "Red Cloud Mesa")
open({ "test/rim" }, "test/rim")
local C = Polestar.Compat
local function at()
	local t = N.GetTarget()
	local pc, px, py = C.GetPlayerWorldPosition()
	local tc, tx, ty = C.MapToWorld(t.map, t.x, t.y, t.f)
	local state = N.Sample()
	local v = E.AreaChoices(1, 1)
	return { state = state, yd = math.floor(((tx - px) ^ 2 + (ty - py) ^ 2) ^ 0.5 + 0.5), label = t.label or false, first = v.list[1].name,
		here = v.list[1].here, x = t.x, y = t.y }
end
`;
	const out = run(`${setup}
local r = { unpicked = at() }
E.PickArea(1, 1, 1); stub.advance(1)
r.picked = at()
w.moveTo(1412, 52, 93.5); stub.advance(1.5)
r.byVeins = at()
emit(r)`, undefined, `-- A new Tauren (Mining 13): Red Cloud Mesa is a starting valley (Core/Engine.lua Own.starterArea), theirs up to level 6.
w.race, w.raceName, w.faction = "Tauren", "Tauren", "Horde"
w.setLevel(5)`);
	assert.equal(out.unpicked.first, 'Red Cloud Mesa', 'unpicked, the area the player stands in stays first (Brambleblade is only a little faster on paper)');
	assert.equal(out.unpicked.here, true);
	assert.notEqual(out.picked.state, 'arrived', 'picked from the rim corner: not there yet');
	assert.ok(out.picked.yd > 40, `the arrow leads to the rim veins, not 10 yards to the outline's corner: ${JSON.stringify(out.picked)}`);
	assert.ok(out.picked.x > 50.5 && out.picked.x < 53 && out.picked.y > 92 && out.picked.y < 94.5, `to the nearest cluster of its veins (the rim patch): ${out.picked.x},${out.picked.y}`);
	assert.equal(out.byVeins.state, 'arrived', `by the area's veins the arrow rests, though the client names Red Cloud Mesa: ${JSON.stringify(out.byVeins)}`);
});

test('NodeData stays unmaterialized at login and decodes kinds, maps and beasts identically on first read', () => {
	const { emitted: [r] } = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local D = Polestar.NodeData
local before = {
	kinds = rawget(D, "kinds") ~= nil,
	maps = rawget(D, "maps") ~= nil,
	beasts = rawget(D, "beasts") ~= nil,
}
local k = D.kinds
local m = D.maps
local b = D.beasts
local mapCount, beastCount = 0, 0
for _ in pairs(m) do mapCount = mapCount + 1 end
for _ in pairs(b) do beastCount = beastCount + 1 end
emit({
	before = before,
	kinds = #k,
	firstKind = k[1][1],
	maps = mapCount,
	durotarFrame = m[1411] and m[1411]:sub(1, 2) or false,
	beasts = beastCount,
	wolf = b[69] and b[69][1] or false,
})`,
	});
	assert.deepEqual(r.before, { kinds: false, maps: false, beasts: false });
	assert.equal(r.kinds, 75);
	assert.equal(r.firstKind, 'Chunk of Amber');
	assert.equal(r.maps, 50);
	assert.equal(r.durotarFrame, 'e;');
	assert.equal(r.beasts, 346);
	assert.equal(r.wolf, 'Timber Wolf');
});

// badwater37's report: fishing pools at the same spot (Oily Blackmouth School + Floating Debris off Ratchet,
// Oily Blackmouth School + Firefin Snapper School + Floating Wreckage on the south Barrens coast) stacked
// alphabetically, so generic Floating Wreckage could cover Firefin Snapper and hover always showed only the
// first kind (Floating Debris off Ratchet, Firefin Snapper on shared coastal spots). Generic debris/wreckage
// now draws underneath named fish schools, and hover lists every kind sharing the spot, the visible school first.
test('shared fishing pool spawns draw fish schools over debris/wreckage and list every pool kind on hover (badwater37)', () => {
	const spotA = enc(40) + enc(50); // Ratchet-style: Oily Blackmouth + Floating Debris
	const spotB = enc(60) + enc(50); // South Barrens-style: Firefin Snapper + Floating Wreckage + Oily Blackmouth
	const spotC = enc(75) + enc(50); // Firefin Snapper + Floating Wreckage only
	const out = run(`Polestar.NodeData = {
	kinds = {
		{ "Firefin Snapper School", 356, 1, 0, 6359, "6359", 180657 },
		{ "Floating Debris", 356, 1, 0, 6256, "", 180655 },
		{ "Floating Wreckage", 356, 1, 0, 6256, "", 180662 },
		{ "Oily Blackmouth School", 356, 1, 0, 6358, "6358", 180582 },
	},
	maps = {
		[1412] = "l;1:${spotB}${spotC};2:${spotA};3:${spotB}${spotC};4:${spotA}${spotB}",
	},
	beasts = {},
}
Polestar.Compat.ItemIcon = function(id) return "item-" .. tostring(id) end
open({ "test/fishing" }, "test/fishing")
local shownN = mapOn(1412, 1)
-- Collect the icons drawn at each spot (later texture = drawn on top).
local canvas = WorldMapFrame:GetCanvas()
local function findHost(f)
	for _, r in ipairs({ f:GetRegions() }) do
		if r:IsShown() and tostring(r:GetTexture() or ""):find("node%-shadow") then return f end
	end
	for _, c in ipairs({ f:GetChildren() }) do
		local hit = findHost(c)
		if hit then return hit end
	end
end
local host = findHost(canvas)
local drawn = {}
for _, r in ipairs({ host:GetRegions() }) do
	if r:IsShown() and r:GetDrawLayer() == "ARTWORK" then
		local _, _, _, x, y = r:GetPoint(1)
		drawn[#drawn + 1] = { x = x, y = -y, tex = r:GetTexture() }
	end
end
local function topAt(pctX, pctY)
	local tx, ty, best = pctX / 100 * 1002, pctY / 100 * 668, nil
	for _, d in ipairs(drawn) do
		local dx, dy = d.x - tx, d.y - ty
		if dx * dx + dy * dy <= 4 then best = d.tex end
	end
	return best
end
-- Hover each spot and read GameTooltip.lines.
canvas.IsMouseOver = function() return true end
host.GetLeft = function() return 0 end
host.GetTop = function() return 668 end
host.GetEffectiveScale = function() return 1 end
local curX, curY = 0, 0
GetCursorPosition = function() return curX, curY end
local function tipAt(pctX, pctY)
	curX = pctX / 100 * 1002
	curY = 668 - pctY / 100 * 668
	stub.runMapFrame(WorldMapFrame, 0.2)
	local copy = {}
	for i, line in ipairs(GameTooltip.lines or {}) do copy[i] = line end
	return copy
end
emit({
	shown = shownN,
	topA = topAt(40, 50),
	topB = topAt(60, 50),
	topC = topAt(75, 50),
	tipA = tipAt(40, 50),
	tipB = tipAt(60, 50),
	tipC = tipAt(75, 50),
})`);
	assert.equal(out.shown, 7);
	assert.equal(out.topA, 'item-6358', 'Oily Blackmouth icon sits on top of Floating Debris');
	assert.equal(out.topB, 'item-6358', 'Oily Blackmouth icon sits on top of Firefin + Floating Wreckage');
	assert.equal(out.topC, 'item-6359', 'Firefin Snapper icon sits on top of generic Floating Wreckage');
	assert.deepEqual(out.tipA, ['Oily Blackmouth School', 'Floating Debris', 'Spawn point']);
	assert.deepEqual(out.tipB, ['Oily Blackmouth School', 'Firefin Snapper School', 'Floating Wreckage', 'Spawn point']);
	assert.deepEqual(out.tipC, ['Firefin Snapper School', 'Floating Wreckage', 'Spawn point']);
});
