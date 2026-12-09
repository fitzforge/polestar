'use strict';

// The Characters page's views (addon/Polestar/Alts/View.lua): Cards and List with rested XP as % of a level against
// the character's own cap, its gauge, tooltip and time to full, the summary strip, the sort menu and List's headers,
// and the sidebar bringing a character into view.

const test = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// A level 18 Night Elf Mage in Darkshore, no rested XP of its own.
const WORLD = `
local w = stub.world
w.class, w.className, w.race, w.raceName = "MAGE", "Mage", "NightElf", "Night Elf"
w.level, w.xp, w.xpMax = 18, 1000, 4000
w.zone, w.subzone = "Darkshore", ""
w.money = 1240
GetXPExhaustion = function() return nil end
IsResting = function() return true end
`;

const UI = ['Core/Core.xml', 'Theme/Theme.xml', 'QoL/QoL.xml', 'UI/UI.xml', 'Alts/Alts.xml'];

function run(script, before = '') {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		before: WORLD + before,
		addons: [{ name: 'Polestar', files: UI }],
		login: true,
		script: `Polestar.Engine.GetTabs = function() return {}, 0 end\n${script}`,
	}).emitted;
}

// Five alts, all logged out an hour ago (newest first: Away, Inn, Soon, Full, Ranked); 4000 XP a level, 6000 the cap.
// Away: outside an inn, a quarter speed. Inn: half a level. Soon: 19 hours from full. Full: at the cap. Ranked:
// Well Rested 2/5, its cap 162%.
const ALTS = `
stub.advance(6)
local now = Polestar.Compat.Now()
local function add(name, ago, e)
	e.key, e.name, e.realm, e.class, e.race, e.seen = name .. "-Test Realm", name, "Test Realm", "ROGUE", "Human", now - ago
	e.level, e.xp, e.xpMax = e.level or 20, e.xp or 100, 4000
	PolestarDB.alts.chars[e.key] = e
end
add("Away", 3600, { rested = 1000, money = 50000 })
add("Inn", 3601, { rested = 2000, resting = true, level = 25 })
add("Soon", 3602, { rested = 5500, resting = true, money = 1234567 })
add("Full", 3603, { rested = 6000, resting = true })
add("Ranked", 3604, { rested = 1000, resting = true, restRanks = 2, level = 30 })
local V = Polestar.UI.AltsSection
local function plain(s) return (tostring(s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local function short(key) return (key:match("^[^-]+")) end
`;

test('Cards: rested as % of a level against the cap, the time to full, a gauge with its ticks, a Fully rested chip', () => {
	const [out] = run(`${ALTS}
Polestar.Fire("SHOW_ALTS")
local s, by = V.Shown(), {}
for i, key in ipairs(s.keys) do
	local r = V.rows[i]
	local ticks = {}
	for k, t in ipairs(r.Ticks) do ticks[k] = t:IsShown() end
	by[short(key)] = { rest = plain(s.rested[i]), gauge = r.Gauge:IsShown(), fill = r.Gauge.psFrac, ticks = ticks,
		chip = r.FullChip:IsShown() and plain(r.FullChip.Text:GetText()) or false, hit = r.RestHit:IsShown() }
end
emit({ view = s.view, by = by })`);
	assert.equal(out.view, 'cards');
	const by = out.by;
	assert.equal(by.Away.rest, 'Rested 25% / 150% · outside, slower · full in 33d 7h');
	assert.equal(by.Inn.rest, 'Rested 51% / 150% · full in 6d 15h');
	assert.equal(by.Soon.rest, 'Rested 138% / 150% · full in 19h');
	assert.equal(by.Full.rest, 'Fully rested · 150% / 150% · play it or lose the rest');
	assert.equal(by.Ranked.rest, 'Rested 26% / 162% · full in 8d 10h');
	assert.equal(by.Full.chip, 'Fully rested');
	assert.equal(by.Inn.chip, false);
	assert.equal(by.Full.fill, 1);
	assert.ok(Math.abs(by.Inn.fill - 2025 / 6000) < 1e-3, `rested out of the cap (${by.Inn.fill})`);
	assert.deepEqual(by.Inn.ticks, [true, false], 'one level marked; 1.5 is the end');
	assert.deepEqual(by.Ranked.ticks, [true, true], 'Well Rested pushes the end past 1.5');
	assert.deepEqual([by.Testchar.rest, by.Testchar.gauge, by.Testchar.chip, by.Testchar.hit], ['', false, false, false], 'no rested XP: no text, gauge, chip or tooltip');
	assert.equal(by.Away.hit, true);
});

// The playing card of a character at the rested cap: both chips on its name row.
function nameRow(name) {
	const [out] = run(`
Polestar.Fire("SHOW_ALTS")
local s = Polestar.UI.AltsSection.Shown()
local r = Polestar.UI.AltsSection.rows[1]
-- Where a region's right edge sits in its card, through its LEFT / TOPLEFT anchor.
local function right(f)
	local p = f.points[1]
	return (p.rel == r and p.x or right(p.rel) + p.x) + f:GetWidth()
end
emit({ key = s.keys[1], playing = r.Chip:IsShown(), full = r.FullChip:IsShown(), chipH = r.FullChip:GetHeight(),
	cut = r.Name:IsTruncated(), nameW = r.Name:GetWidth(), textW = r.Name:GetUnboundedStringWidth(),
	ends = right(r.FullChip), bar = r.XP.points[1].x })`, `
UnitName = function(unit) if unit == "player" then return ${JSON.stringify(name)} end end
GetXPExhaustion = function() return 6000 end
`);
	assert.ok(out.key.startsWith(`${name}-`), out.key);
	assert.deepEqual([out.playing, out.full], [true, true], 'both chips on the playing card');
	assert.equal(out.chipH, 15, 'a quarter under the usual 20');
	return out;
}

test('Cards: a long name is cut with "…" so Playing and Fully rested end left of the XP bar', () => {
	// 30 letters, longer than the in-game name that ran into the bar ("Morgan Stankley").
	const out = nameRow('Bartholomewsmithingtonshireson');
	assert.equal(out.cut, true, `name ${out.textW} wide in ${out.nameW}`);
	assert.ok(out.ends < out.bar, `Fully rested ends at ${out.ends}, the bar starts at ${out.bar}`);
});

test('Cards: a short name is not cut', () => {
	const out = nameRow('Bartholomew');
	assert.equal(out.cut, false);
	assert.equal(out.nameW, Math.floor(out.textW + 2), 'its own width, as before');
	assert.ok(out.ends < out.bar, `Fully rested ends at ${out.ends}, the bar starts at ${out.bar}`);
});

test('hovering the rested text: now, the most it holds, the gain, when full, at logout', () => {
	const [out] = run(`${ALTS}
Polestar.Fire("SHOW_ALTS")
local s, tips = V.Shown(), {}
for i, key in ipairs(s.keys) do
	local hit = V.rows[i].RestHit
	if hit:IsShown() then
		stub.RunScript(hit, "OnEnter")
		local lines = {}
		for j, l in ipairs(GameTooltip.lines) do lines[j] = plain(l) end
		tips[short(key)] = lines
		stub.RunScript(hit, "OnLeave")
	end
end
emit(tips)`);
	assert.deepEqual(out.Inn, [
		'Rested XP',
		'Now | 2,025 XP · 51% of a level',
		'Most it holds | 150% · no Well Rested ranks seen',
		'Gaining | 5.0% per 8 h, in an inn or city',
		'Full | in 6d 15h',
		'At logout | 2,000 XP',
	]);
	assert.equal(out.Away[3], 'Gaining | 1.25% per 8 h, outside an inn (a quarter speed)');
	assert.equal(out.Ranked[2], 'Most it holds | 162% · Well Rested 2/5');
	assert.equal(out.Full[4], 'Full | now: rest is going to waste');
});

test('the summary strip: characters, fully rested, full within 2 days, the gold on the account', () => {
	const [out] = run(`${ALTS}
Polestar.Fire("SHOW_ALTS")
local s = V.Shown()
emit({ strip = { s.strip[1], s.strip[2], s.strip[3], plain(s.strip[4]) } })`);
	assert.deepEqual(out.strip.slice(0, 3), ['6', '1', '1']);
	assert.match(out.strip[3], /^128/, 'gold alone: 1240c + 5g + 123g 45s 67c');
});

test('List: a line per character, rested / cap and full in, headers sort; the sidebar scrolls to the line', () => {
	const [out] = run(`${ALTS}
Polestar.Fire("SHOW_ALTS")
V.SetView("list")
local s = V.Shown()
local lines = {}
for i, key in ipairs(s.keys) do
	local r = V.lines[i]
	lines[short(key)] = { plain(r.Level:GetText()), plain(r.Rest:GetText()), plain(r.Full:GetText()), plain(r.Seen:GetText()) }
end
local cardsHidden = not V.rows[1]:IsShown()
local head = V.listHead()
local on = {}
for i, c in ipairs(head.cells) do if c.psSort and c.Chevron:IsShown() then on[#on + 1] = plain(c.Label:GetText()) end end
stub.RunScript(head.cells[2], "OnClick") -- Lvl
local order = {}
for i, key in ipairs(V.Shown().keys) do order[i] = short(key) end
local on2 = {}
for i, c in ipairs(head.cells) do if c.psSort and c.Chevron:IsShown() then on2[#on2 + 1] = plain(c.Label:GetText()) end end
local sort = Polestar.Get("alts.sort")
local top = V.Shown().tops[#V.Shown().tops]
V.OnNav(V.Shown().keys[#V.Shown().keys])
local scroll = V.lines[1]:GetParent():GetParent()
emit({ view = s.view, lines = lines, cardsHidden = cardsHidden, on = on, order = order, on2 = on2, sort = sort,
	scrolled = scroll:GetVerticalScroll(), top = top, selected = V.Shown().selected })`);
	assert.equal(out.view, 'list');
	assert.equal(out.cardsHidden, true);
	assert.deepEqual(out.lines.Away.slice(0, 3), ['20', '25% / 150% outside', '33d 7h']);
	assert.deepEqual(out.lines.Full.slice(1, 3), ['150% / 150%', 'full']);
	assert.deepEqual(out.lines.Soon.slice(1, 3), ['138% / 150%', '19h']);
	assert.equal(out.lines.Testchar[3], 'now');
	assert.deepEqual(out.on, ['Last played']);
	assert.equal(out.sort, 'level');
	assert.deepEqual(out.on2, ['Lvl']);
	assert.deepEqual(out.order, ['Testchar', 'Ranked', 'Inn', 'Away', 'Soon', 'Full']);
	assert.equal(out.selected, 'Full-Test Realm');
	assert.equal(out.scrolled, out.top - 8, 'the sidebar brings the line into view');
});

test('the sort menu sits on the tab row for Cards and List, not Leveling; its choices set alts.sort', () => {
	const [out] = run(`${ALTS}
local W = Polestar.Widgets
local opened
W.ShowMenu = function(anchor, items, opts) opened = { anchor = anchor, items = items, opts = opts } end
Polestar.Fire("SHOW_ALTS")
local b = V.sortButton()
local cards = { b:IsShown(), plain(b.Label:GetText()) }
stub.RunScript(b, "OnClick")
local items = {}
for i, it in ipairs(opened.items) do items[i] = { it.text, it.checked and true or false } end
opened.items[2].onClick()
local after = { Polestar.Get("alts.sort"), plain(b.Label:GetText()), short(V.Shown().keys[2]) }
V.SetView("list")
local list = b:IsShown()
V.SetView("leveling")
local leveling = b:IsShown()
V.SetView("cards")
emit({ cards = cards, items = items, current = opened.opts.current, after = after, list = list, leveling = leveling, back = b:IsShown() })`);
	assert.deepEqual(out.cards, [true, 'Sort: Last played']);
	assert.deepEqual(out.items, [['Last played', true], ['Most rested', false], ['Level', false]]);
	assert.equal(out.current, true);
	assert.deepEqual(out.after, ['rested', 'Sort: Most rested', 'Full']);
	assert.equal(out.list, true);
	assert.equal(out.leveling, false);
	assert.equal(out.back, true);
});

test('an old alts.sort "leveling" reads as Last played; alts.view keeps its default unstored', () => {
	const [out] = run(`${ALTS}
PolestarDB.settings.alts = PolestarDB.settings.alts or {}
PolestarDB.settings.alts.sort = "leveling"
Polestar.Fire("SHOW_ALTS")
local s = V.Shown()
V.SetView("list")
V.SetView("cards")
emit({ sort = s.sort, view = s.view, label = plain(V.sortButton().Label:GetText()), stored = PolestarDB.settings.alts.view == nil })`);
	assert.deepEqual(out, { sort: 'seen', view: 'cards', label: 'Sort: Last played', stored: true });
});
