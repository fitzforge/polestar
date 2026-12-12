'use strict';
// Free mode's wish list pick-ups (free.wishlist; Lookup/Wish.lua, Polestar_FreeMode/Free.lua's pickupRow): a quest
// that rewards an item on the player's Forever Leveling BiS wish list is a "Pick up" stop at its giver while the
// character can take it; once in the log it is a held quest whose step names the item. The wish lists come from
// Forever Leveling BiS's public API (version 6: GetWishLists, GetWishList, OnWishListChanged, GetSources), faked here
// as the addon gives it (FLB_TEST below).
// The Codex is tests/fixtures/codex/free-mode.json with four test items added here, each the reward of one of its
// quests: Merrow's Errand (7101, takeable at level 20), Too Soon (7107, from level 28), After the Errand (7108,
// after a quest not done) and Gnoll Trouble (7001, done).

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const packs = [];
after(() => { for (const p of packs) p.cleanup(); });

const ITEMS = { 8101: 7101, 8102: 7107, 8103: 7108, 8104: 7001 };

const luaItems = (ids) => `{ ${ids.map((id) => `{ id = ${id} }`).join(', ')} }`;

// Forever Leveling BiS's API as version 6 gives it. `lists`: each list's item ids, the first one open; `sources`:
// { itemID: [questID, ...] } GetSources answers with; `wishList`: false leaves out GetWishLists (GetWishList alone);
// `api`: false, no API at all (Forever Leveling BiS missing or older). FLB_TEST.star(id) / unstar(id) change the
// first list and fire OnWishListChanged, as the addon does when a star is clicked or the item is got.
function flb({ lists = [Object.keys(ITEMS)], sources = {}, wishLists = true, api = true } = {}) {
	if (!api) return '';
	return `FLB_TEST = { listeners = {}, lists = { ${lists.map((ids, i) => `{ name = "List ${i + 1}", open = ${i === 0}, account = false, items = ${luaItems(ids)} }`).join(', ')} } }
function FLB_TEST.changed() for _, f in ipairs(FLB_TEST.listeners) do f() end end
function FLB_TEST.unstar(id)
	for _, l in ipairs(FLB_TEST.lists) do for i = #l.items, 1, -1 do if l.items[i].id == id then table.remove(l.items, i) end end end
	FLB_TEST.changed()
end
function FLB_TEST.star(id) table.insert(FLB_TEST.lists[1].items, { id = id }) FLB_TEST.changed() end
local sources = { ${Object.entries(sources).map(([id, qs]) => `[${id}] = { ${qs.map((q) => `{ type = "quest", id = ${q} }`).join(', ')} }`).join(', ')} }
ForeverLevelingBiS_API = { version = 6,
	GetWishLists = ${wishLists ? 'function() return FLB_TEST.lists end' : 'nil'},
	GetWishList = function() return FLB_TEST.lists[1].items end,
	OnWishListChanged = function(f) table.insert(FLB_TEST.listeners, f) end,
	GetSources = function(id) return sources[id] end }`;
}

// `items`: more test items ({ itemID: questID }); `patch(codex)`: changes to the fixture before it is packed.
function run(script, { wishes = flb(), items = {}, patch } = {}) {
	const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
	if (patch) patch(codex);
	for (const [id, quest] of Object.entries({ ...ITEMS, ...items })) {
		codex.items[id] = { id: Number(id), name: `Wish Item ${id}`, quality: 2, kind: 'item', spell: null, reqLevel: null,
			sources: quest ? [{ type: 'quest', quest }] : [] };
	}
	const pack = writeCodexPack(codex);
	packs.push(pack);
	const maps = Object.entries(codex.frames)
		.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
		.join('\n');
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 20, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, 10, 90)
w.complete({ 7001, 7002, 7003, 7004, 7005, 7106, 7110 })
${wishes}`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
-- The route as one line per row: quest, "pickup" or "held", the step's title, its first goal's kind, its note.
local function route()
	local out = {}
	for _, r in ipairs(F.Route() or {}) do
		local g = r.step and r.step.goals and r.step.goals[1]
		out[#out + 1] = table.concat({ tostring(r.quest), r.pickup and "pickup" or "held", r.step and r.step.title or "",
			g and g.t or "", r.step and r.step.note or "" }, "|")
	end
	return table.concat(out, "\\n")
end
${script}`,
	}).emitted;
}

const START = `Polestar.Set("free.wishlist", true) assert(F.Start()) stub.advance(2)`;
const pickupLine = '7101|pickup|Pick up: Merrow\'s Errand|accept|For your wish list: Wish Item 8101';
// An item in the Codex with no source at all.
const sourceless = (c) => {
	c.items['8107'] = { id: 8107, name: 'Wish Item 8107', quality: 2, kind: 'item', spell: null, reqLevel: null, sources: [] };
};

test('off by default: no pick-ups', () => {
	const [o] = run(`assert(F.Start()) stub.advance(2) emit({ route = route() })`);
	assert.equal(o.route, '');
});

test('a wished quest reward the character can take is a pick-up at its giver; too high, blocked or done are not', () => {
	const [o] = run(`${START} emit({ route = route() })`);
	assert.equal(o.route, pickupLine);
});

test('an item the character has already is no pick-up', () => {
	const [o] = run(`w.addItem(8101, 1) ${START} emit({ route = route() })`);
	assert.equal(o.route, '');
});

test('once accepted, the quest is a held one whose step names the wished item', () => {
	const [o] = run(`Polestar.Set("free.wishlist", true)
w.accept(7101, { { text = "Errand: 0/1", required = 1 } }, "Merrow's Errand")
stub.advance(1)
assert(F.Start()) stub.advance(2) emit({ route = route() })`);
	const [line] = o.route.split('\n');
	assert.match(line, /^7101\|held\|/);
	assert.doesNotMatch(line, /\|accept\|/);
	assert.match(line, /For your wish list: Wish Item 8101$/);
});

test('every list the character sees is read (GetWishLists), not only the open one', () => {
	const [o] = run(`${START} emit({ route = route() })`, { wishes: flb({ lists: [[8102], [8101]] }) });
	assert.equal(o.route, pickupLine);
});

test('with GetWishList alone (no GetWishLists), the open list is read', () => {
	const [o] = run(`${START} emit({ route = route() })`, { wishes: flb({ lists: [[8101]], wishLists: false }) });
	assert.equal(o.route, pickupLine);
});

test('without the wish list API (Forever Leveling BiS missing or older), nothing is wished, its saved variables unread', () => {
	// Before 1.16.1 the lists were only in its saved variables: Polestar reads none of them.
	const saved = `ForeverLevelingBiSChar = { key = "Tester-Realm" }
ForeverLevelingBiSDB = { chars = { ["Tester-Realm"] = { wish = { { id = 8101 } } } } }`;
	const [o] = run(`${START} emit({ route = route(), available = Polestar.FreeWish.Available() })`,
		{ wishes: `${saved}\n${flb({ api: false })}` });
	assert.deepEqual(o, { route: '', available: false });
});

test('a wish list change (OnWishListChanged) reaches Free mode at once, with no quest event after it', () => {
	const [o] = run(`${START}
local before = route()
FLB_TEST.unstar(8101) stub.advance(1)
local removed = route()
FLB_TEST.star(8101) stub.advance(1)
emit({ before = before, removed = removed, added = route() })`);
	assert.equal(o.before, pickupLine);
	assert.equal(o.removed, '', 'unstarred (or got: the addon takes it off its list): its pick-up goes');
	assert.equal(o.added, pickupLine, 'starred again: its pick-up comes back');
});

test('a reward quest with an earlier quest still to do leads to that one first, its note naming the reward quest', () => {
	// Oake's Fields (7102) and After the Errand (7108) both come after Merrow's Errand (7101): one pick-up, at 7101,
	// for both items, named by the lower reward quest every plan.
	const patch = (c) => { c.quests['7102'].pre = [7101]; c.quests['7108'].pre = [7101]; };
	const [o] = run(`${START}
local first = route()
F.Plan(true) stub.advance(2)
emit({ first = first, again = route() })`, { patch, items: { 8105: 7102, 8106: 7108 }, wishes: flb({ lists: [[8106, 8105]] }) });
	const line = '7101|pickup|Pick up: Merrow\'s Errand|accept|For your wish list: Wish Item 8105, Wish Item 8106, from Oake\'s Fields';
	assert.equal(o.first, line);
	assert.equal(o.again, line, 'the same note on the next plan');
});

test('a pick-up left out is listed with the quests left out, and comes back on its own', () => {
	const [o] = run(`${START}
F.LeaveOut(7101, true) stub.advance(1)
local listed
for _, q in ipairs(F.Quests()) do
	if q.quest == 7101 then listed = (q.out and "out" or "in") .. "|" .. (q.pickup and "pickup" or "held") .. "|" .. q.title end
end
F.LeaveOut(7101, false) stub.advance(1)
emit({ listed = listed or "", back = route() })`);
	assert.equal(o.listed, 'out|pickup|Merrow\'s Errand');
	assert.equal(o.back, pickupLine);
});

test('a pick-up left out stays out across plans while it is not in the log', () => {
	const [o] = run(`${START}
F.LeaveOut(7101, true)
-- A quest-log change: the plan after it forgets what left the log.
w.accept(7121, { { text = "Incursion: 0/1", required = 1 } }, "Incursion Mission 1")
stub.advance(2)
emit({ out = table.concat(F.LeftOut(), ","), pickups = (route():find("pickup", 1, true)) and true or false })`);
	assert.equal(o.out, '7101');
	assert.equal(o.pickups, false);
});

test('an item the Codex gives no quest for takes its quest from the API\'s GetSources; the Codex\'s stands over it', () => {
	// Item 8107: in the Codex with no source; GetSources says Merrow's Errand. Item 8101: the Codex's Merrow's Errand,
	// whatever GetSources says (Pell's Watch).
	const sources = { 8107: [7101], 8101: [7103] };
	const script = `${START} emit({ route = route() })`;
	const [fromApi] = run(script, { patch: sourceless, wishes: flb({ lists: [[8107]], sources }) });
	const [fromCodex] = run(script, { patch: sourceless, wishes: flb({ lists: [[8101]], sources }) });
	assert.equal(fromApi.route, '7101|pickup|Pick up: Merrow\'s Errand|accept|For your wish list: Wish Item 8107');
	assert.equal(fromCodex.route, pickupLine, 'the Codex\'s quest, not the API\'s');
});

test('an item neither the Codex nor GetSources gives a quest for is no pick-up', () => {
	const [o] = run(`${START} emit({ route = route() })`, { patch: sourceless, wishes: flb({ lists: [[8107]] }) });
	assert.equal(o.route, '');
});

test('a quest whose giver asks a reputation the character lacks waits, and comes once it is reached', () => {
	// Merrow's Errand asks Friendly (5) with Stormwind (72).
	const patch = (c) => { c.quests['7101'].repFaction = 72; c.quests['7101'].repStanding = 5; };
	const [o] = run(`${START}
local short = route()
w.setRep(72, "Stormwind", 5, 0)
F.Plan(true) stub.advance(2)
emit({ short = short, reached = route() })`, { patch });
	assert.equal(o.short, '', 'neutral: no pick-up');
	assert.equal(o.reached, pickupLine, 'friendly: its pick-up');
});

test('a reward quest closed for good by another quest taken or done is no pick-up', () => {
	// The test pack has no closedBy field (only the data build writes it): the Codex's record of Merrow's Errand is
	// given one here, Pell's Watch (7103), as the data build's would read.
	const [o] = run(`local C = Polestar.Codex
local quest = C.Quest
C.Quest = function(id) local r = quest(id) if r and id == 7101 then r.closedBy = { 7103 } end return r end
${START}
local open = route()
w.complete({ 7103 })
F.Plan(true) stub.advance(2)
emit({ open = open, closed = route() })`);
	assert.equal(o.open, pickupLine, 'Pell\'s Watch not done: Merrow\'s Errand is still offered');
	assert.equal(o.closed, '', 'Pell\'s Watch done: Merrow\'s Errand is closed for good');
});

// The reward picks (free.wishlistReward): the whole addon, with 8101 wished through the API.
function rewardRun(script) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${flb({ lists: [[8101]] })}
stub.world.level, stub.world.faction, stub.world.race = 20, "Alliance", "Human"`,
		addons: ['Polestar'],
		login: true,
		script,
	}).emitted;
}

test('the reward panel\'s best choice and auto-pick take a wished choice first, before an upgrade', () => {
	const [o] = rewardRun(`local R = Polestar.QoL.Rewards
local choices = { { index = 1, itemID = 9001, value = 500 }, { index = 2, itemID = 8101, value = 10 },
	{ index = 3, itemID = 9002, value = 50, upgrade = true, delta = 5 } }
Polestar.Set("free.wishlist", true)
local on, onWhy = R.Rank(choices)
Polestar.Set("free.wishlistReward", false)
local off, offWhy = R.Rank(choices)
Polestar.Set("free.wishlistReward", true) Polestar.Set("free.wishlist", false)
local parentOff, parentWhy = R.Rank(choices)
emit({ on = on[1], onWhy = onWhy, off = off[1], offWhy = offWhy, parentOff = parentOff[1], parentWhy = parentWhy })`);
	assert.deepEqual(o, { on: 2, onWhy: 'wish', off: 3, offWhy: 'upgrade', parentOff: 3, parentWhy: 'upgrade' });
});

test('the guide\'s reward pick is a wished choice, said so, and follows the wish list as it changes', () => {
	// Gear's own ranking stubbed: choice 1 (9001) an upgrade and the gear pick, choice 2 (8101) on the wish list.
	const [o] = rewardRun(`local G = Polestar.Gear
Polestar.ItemDB = Polestar.ItemDB or {}
Polestar.ItemDB.Quest = function(id) if id == 500 then return { choices = { 9001, 8101 } } end end
G.GetWeights = function() return {} end
G.RankChoices = function() return { { index = 1, id = 9001, upgrade = true }, { index = 2, id = 8101, upgrade = false } }, 1, nil, false, false end
Polestar.Set("free.wishlist", true)
local p = G.QuestPick(500)
local wished = { pick = p.pick, wish = p.wish or false, upgrade = p.upgrade }
-- Unstarred (OnWishListChanged): the gear pick again.
FLB_TEST.unstar(8101)
local q = G.QuestPick(500)
emit({ wished = wished, after = { pick = q.pick, wish = q.wish or false } })`);
	assert.deepEqual(o.wished, { pick: 2, wish: true, upgrade: false });
	assert.deepEqual(o.after, { pick: 1, wish: false });
});

test('in Gear advice, the reward pick stands under the wish list switch, Use Forever Leveling BiS beside it', () => {
	// The real settings page (Polestar_Options/Gear/Options.lua), Forever Leveling BiS installed and the switch on:
	// children open in the left column under their parent's line, so the switch starts its line in that column.
	const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
		'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];
	const [o] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ALL }],
		script: `stub.addonsLoaded.ForeverLevelingBiS = true
			Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			Polestar.Set("free.wishlist", true)
			Polestar.UI.ShowOptions("questing")
			local O = Polestar.UI.Options
			O.Select("questing", Polestar.L["Rewards & gear"])
			local r = O.Controls("questing", Polestar.L["Rewards & gear"])
			local function at(w)
				if not w then return { shown = false } end
				local _, _, _, x = w:GetPoint(1)
				return { x = x, top = w.psTop, shown = w:IsShown() }
			end
			emit({ wish = at(r["free.wishlist"]), pick = at(r["free.wishlistReward"]), flb = at(r["gear.useFlbis"]) })`,
	}).emitted;
	assert.equal(o.wish.shown, true, JSON.stringify(o));
	assert.equal(o.pick.shown, true, 'the switch on: its child shows');
	assert.equal(o.flb.top, o.wish.top, 'Use Forever Leveling BiS on the switch\'s line');
	assert.ok(o.flb.x > o.wish.x, 'beside it, in the right column');
	assert.ok(o.pick.top > o.wish.top, 'the reward pick under the switch\'s line');
	assert.equal(o.pick.x, o.wish.x + 24, 'in the switch\'s column, indented as a child');
});
