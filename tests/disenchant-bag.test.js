'use strict';
// The Enchanting guides' "Disenchant green items until 20" step (QoL/DisenchantBag.lua): the bags' green items an
// Enchanter can break now (never a worn one, a quest's, or one the gear advice calls an upgrade), the step's ways in
// the profession window (Disenchant greens you have with the count and the first few, the Auction House, Skip; the
// first way taken while the bags hold any), and the quest item button and step key's secure macro, /cast Disenchant
// then /use <bag> <slot>, picked again after each bag change, out of combat only.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

// The step as the professions route writes it (skill goal with its words, the Auction House's task, the way out).
const STEP_GOALS = `{
	{ t = "skill", skill = "Enchanting", skillLine = 333, level = 20, either = true, text = "Disenchant greens you have", note = "from quests and mobs" },
	{ t = "task", text = "Buy cheap greens", either = true, note = "Auction House \\194\\183 item level 5-15" },
	{ t = "task", text = "Skip to the bracer enchants", either = true, note = "They get you to 20" } }`;

// Items: three greens that count (a weapon of item level 8, gloves of 12, a cloak of 18), and every kind that does
// not (a blue among them: the step breaks greens only).
const ITEMS = `
local items = {
	[101] = { name = "Bright Gloves", quality = 2, classID = 4, level = 12 },
	[102] = { name = "Ironwood Club", quality = 2, classID = 2, level = 8 },
	[103] = { name = "Azure Cloak", quality = 2, classID = 4, level = 18 },
	[112] = { name = "Sapphire Blade", quality = 3, classID = 2, level = 16 },
	[104] = { name = "Questbound Ring", quality = 2, classID = 4, level = 10 },
	[105] = { name = "Oath Bracers", quality = 2, classID = 4, level = 10, bind = 4 },
	[106] = { name = "Worn Tunic", quality = 1, classID = 4, level = 10 },
	[107] = { name = "Green Silk", quality = 2, classID = 7, level = 10 },
	[108] = { name = "Fine Boots", quality = 2, classID = 4, level = 11 },
	[109] = { name = "Bound Belt", quality = 2, classID = 4, level = 11 },
	[110] = { name = "High Helm", quality = 2, classID = 4, level = 24 },
	[111] = { name = "Worn Green Shield", quality = 2, classID = 4, level = 14 },
}
-- The gear advice: 108 is an upgrade, 109 (soulbound) a little better than what is worn, under the upgrade bar.
local gear = { ["item:108"] = { usable = true, delta = 4 }, ["item:109"] = { usable = true, delta = 0.5 } }
Polestar.Gear = {
	IsEnabled = function() return true end,
	CompareToEquipped = function(link) local id = tostring(link):match("item:(%d+)"); return gear["item:" .. tostring(id)] or { usable = true, delta = -1 } end,
	IsUpgrade = function(link) return tostring(link):match("item:(%d+)") == "108" end,
	FillsEmptySlot = function() return false end,
}`;

const FILES = { name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Theme/Theme.xml', 'QoL/QoL.xml'] };

// The QoL harness: secure frames refuse SetAttribute/Show/Hide in combat (an error), the step from q.step.
function qol(body) {
	return runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], login: true, script: `
local q, B, DB, C = stub.qol, Polestar.QoL.Buttons, Polestar.QoL.DisenchantBag, Polestar.Compat
C.GetSkillRank = function(line) if line == 333 or line == "Enchanting" then return 4, 75 end end
C.IsSpellKnown = function(id) return id == 13262 end
q.spellNames[13262] = "Disenchant"
${ITEMS}
for id, it in pairs(items) do q.items[id] = it end
q.items[104].questItem = true
q.addItem(0, 1, 101); q.addItem(0, 2, 102); q.addItem(0, 3, 103); q.addItem(0, 4, 104); q.addItem(0, 5, 105)
q.addItem(0, 6, 106); q.addItem(0, 7, 107); q.addItem(0, 8, 108); q.addItem(0, 9, 109); q.addItem(0, 10, 110); q.addItem(0, 11, 112)
q.bags[0].slots[9].bound = true
local function attrs(b) return { type = b:GetAttribute("type") or false, macro = b:GetAttribute("macrotext") or false, item = b:GetAttribute("item") or false, shown = b:IsShown() } end
local function bagsChanged() stub.fire("BAG_UPDATE_DELAYED"); stub.runTimers() end
${body}` }).emitted;
}

test('detection: the bags\' greens that Disenchant takes, by item level (never a blue); never a quest\'s, an upgrade or one above the skill', () => {
	const out = qol(`
local list = {}
for _, e in ipairs(DB.Scan()) do list[#list + 1] = { e.bag, e.slot, e.item, e.name, e.quality, e.level } end
local why = {}
for slot = 4, 11 do local e, reason = DB.Eligible(0, slot, 4); why[#why + 1] = reason or "ok" end
emit({ list = list, why = why, skill = { DB.SkillFor(12), DB.SkillFor(21), DB.SkillFor(25), DB.SkillFor(26), DB.SkillFor(60), DB.SkillFor(99) } })`);
	assert.deepEqual(out[0].list, [
		[0, 2, 102, 'Ironwood Club', 2, 8],
		[0, 1, 101, 'Bright Gloves', 2, 12],
		[0, 3, 103, 'Azure Cloak', 2, 18],
	]);
	// A quest's item, bound to a quest, white, a trade good, an upgrade, soulbound and better, above the skill, blue.
	assert.deepEqual(out[0].why, ['quest', 'quest', 'quality', 'kind', 'upgrade', 'better', 'skill', 'quality']);
	assert.deepEqual(out[0].skill, [1, 25, 25, 50, 200, 300]);
});

test('item data arriving during a scan drops its cache without interrupting the scan', () => {
	const out = qol(`
q.items[101].uncached = true
function C_Item.RequestLoadItemDataByID(id)
	q.items[id].uncached = nil
	stub.fire("GET_ITEM_INFO_RECEIVED", id, true)
end
local changes = 0
Polestar.On("DISENCHANT_BAG_CHANGED", function() changes = changes + 1 end)
local function ids(entries)
	local out = {}
	for _, entry in ipairs(entries) do out[#out + 1] = entry.item end
	return out
end
local first = DB.Scan()
local second = DB.Scan()
emit({ first = ids(first), second = ids(second), cached = DB.Scan() == second, changes = changes })`);
	assert.deepEqual(out[0], { first: [102, 103], second: [102, 101, 103], cached: true, changes: 1 });
});

test('a green shirt or tabard is never offered: Disenchant does not take them (#5935)', () => {
	const out = qol(`
q.items[120] = { name = "Green Silk Shirt", quality = 2, classID = 4, level = 20, equipLoc = "INVTYPE_BODY" }
q.items[121] = { name = "Green Tabard", quality = 2, classID = 4, level = 20, equipLoc = "INVTYPE_TABARD" }
q.items[122] = { name = "Green Vest", quality = 2, classID = 4, level = 20, equipLoc = "INVTYPE_CHEST" }
q.addItem(0, 12, 120); q.addItem(0, 13, 121); q.addItem(0, 14, 122)
local why = {}
for slot = 12, 14 do local e, reason = DB.Eligible(0, slot, 4); why[#why + 1] = reason or "ok" end
emit(why)`);
	assert.deepEqual(out[0], ['kind', 'kind', 'ok']);
});

test('a worn green is never offered: only the bags are read', () => {
	const out = qol(`
-- Gloves worn (not in the bags): the client's worn slots are never read.
q.bags[0].slots[1] = nil
q.worn[10] = 101
DB.Invalidate()
local ids = {}
for _, e in ipairs(DB.Scan()) do ids[#ids + 1] = e.item end
emit(ids)`);
	assert.deepEqual(out[0], [102, 103]);
});

test('the quest item button and the step key: a secure macro naming the first green\'s slot, picked again after it is gone', () => {
	const out = qol(`
q.step(${STEP_GOALS})
emit({ item = attrs(B.item), step = attrs(B.step), offer = DB.Offer(q.engine.view).item })
-- Disenchanted: the slot empties, the bags change, the next one takes its place.
q.bags[0].slots[2] = nil
bagsChanged()
emit({ item = attrs(B.item), step = attrs(B.step) })
emit({ icon = B.item.Icon:GetTexture(), count = B.item.Count:GetText() })`);
	assert.deepEqual(out[0], {
		item: { type: 'macro', macro: '/cast Disenchant\n/use 0 2', item: false, shown: true },
		step: { type: 'macro', macro: '/cast Disenchant\n/use 0 2', item: false, shown: false },
		offer: 102,
	});
	assert.deepEqual(out[1].item, { type: 'macro', macro: '/cast Disenchant\n/use 0 1', item: false, shown: true });
	assert.equal(out[1].step.macro, '/cast Disenchant\n/use 0 1');
	assert.deepEqual(out[2], { icon: 134400, count: '' });
});

test('its PreClick, out of combat, takes the next green when the slot no longer holds the one picked; in combat nothing secure changes', () => {
	const out = qol(`
q.step(${STEP_GOALS})
-- Moved away with no bag event yet: the press checks the slot first.
q.bags[0].slots[2] = nil
q.click(B.item, true)
emit({ item = attrs(B.item) })
q.click(B.step, true)
emit({ step = attrs(B.step) })
-- In combat: the gloves go too, the bags change; the macro stays until the fight ends (the guards raise on any
-- secure call), the press changes nothing.
q.combat(true)
q.bags[0].slots[1] = nil
bagsChanged()
q.click(B.item, true)
q.click(B.step, true)
emit({ fight = { item = attrs(B.item), step = attrs(B.step) } })
q.combat(false)
stub.runTimers()
emit({ after = { item = attrs(B.item), step = attrs(B.step) } })`);
	assert.equal(out[0].item.macro, '/cast Disenchant\n/use 0 1');
	assert.equal(out[1].step.macro, '/cast Disenchant\n/use 0 1');
	assert.equal(out[2].fight.item.macro, '/cast Disenchant\n/use 0 1', 'unchanged in combat');
	assert.equal(out[2].fight.step.macro, '/cast Disenchant\n/use 0 1', 'unchanged in combat');
	assert.equal(out[3].after.item.macro, '/cast Disenchant\n/use 0 3');
	assert.equal(out[3].after.step.macro, '/cast Disenchant\n/use 0 3');
});

test('no disenchant without the way, the spell, an open skill goal, or a green in the bags', () => {
	const out = qol(`
q.step(${STEP_GOALS})
DB.SetWay("test", "auction"); stub.runTimers()
emit({ auction = attrs(B.item), step = attrs(B.step) })
DB.SetWay("test", nil); stub.runTimers()
emit({ back = attrs(B.item) })
C.IsSpellKnown = function() return false end
DB.Invalidate(); stub.runTimers()
emit({ unknown = attrs(B.item) })
C.IsSpellKnown = function(id) return id == 13262 end
local goals = ${STEP_GOALS}
goals[1].status = "done"
q.step(goals, 1)
emit({ done = attrs(B.item) })
q.step(${STEP_GOALS}, 1)
for slot = 1, 3 do q.bags[0].slots[slot] = nil end
bagsChanged()
emit({ none = attrs(B.item), way = DB.Way("test", #DB.Scan()) or false })`);
	assert.deepEqual(out[0].auction, { type: false, macro: false, item: false, shown: false });
	assert.equal(out[0].step.type, false);
	assert.equal(out[1].back.macro, '/cast Disenchant\n/use 0 2', 'no pick: disenchanting, with greens in the bags');
	assert.equal(out[2].unknown.shown, false);
	assert.equal(out[3].done.shown, false);
	assert.deepEqual([out[4].none.shown, out[4].way], [false, 'skip'], 'no green: the way out is the way taken, nothing to cast');
});

// The window (the whole addon): the step's region with its ways and the greens.
const PROFESSION = `{ id = "test/enchanting", pack = "test", title = "Enchanting 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Enchanting", skillLine = 333, from = 1, to = 75 } },
	steps = {
		{ title = "Disenchant green items until 20 · Disenchant: Professions tab (K by default)", section = 1, note = "Nearly every item gives a point below 20.", goals = ${STEP_GOALS} },
		{ title = "Craft 18 Enchant Bracer - Inferior Stamina until 20", section = 1, goals = { { t = "craft", spell = 7418, spellName = "Enchant Bracer - Minor Health", skillLine = 333,
			untilSkill = 20, yellow = 20, grey = 25, reagents = { { item = 247786, itemName = "Mote of Magic", count = 1 } } } } },
	} }`;

function windowRun(setup, body) {
	return runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar'], script: `
w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.setLevel(12)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide(${PROFESSION})
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
local C = Polestar.Compat
C.GetSkillRank = function(line) if line == 333 or line == "Enchanting" then return 4, 75 end return nil end
C.GetSkillLineName = function(line) return line == 333 and "Enchanting" or nil end
C.IsSpellKnown = function(id) return id == 13262 end
${ITEMS}
for id, it in pairs(items) do w.itemInfo[id] = it end
-- The bags: slot -> item id.
bags = { [0] = {} }
C_Container = C_Container or {}
function C_Container.GetContainerNumSlots(bag) return bag == 0 and 16 or 0 end
function C_Container.GetContainerItemInfo(bag, slot)
	local id = bags[bag] and bags[bag][slot]
	local it = id and items[id]
	if not it then return nil end
	return { itemID = id, stackCount = 1, quality = it.quality, hyperlink = "|Hitem:" .. id .. "|h[" .. it.name .. "]|h", iconFileID = 134400 + id, itemName = it.name }
end
function C_Container.GetContainerItemQuestInfo() return { isQuestItem = false } end
local function fill(...) bags[0] = {}; for i, id in ipairs({ ... }) do bags[0][i] = id end; stub.fire("BAG_UPDATE_DELAYED"); stub.advance(0.5) end
${setup}
local E = Polestar.Engine
E.SetGuide("test/enchanting")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
local function plain(s) return s and (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\\194\\160", " ")) or s end
local function rows()
	local f, out = GF.RegionFrame("disenchant"), {}
	for _, r in ipairs(f and f:IsShown() and f.List or {}) do
		if r:IsShown() and not r.psMeasure then
			out[#out + 1] = { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false,
				on = r.psDot and r.psDot:IsShown() or false, button = r.psButton and r.psButton:IsShown() and r.psButton.Label:GetText() or false }
		end
	end
	return out
end
${body}` }).emitted;
}

test('the window: three greens in the bags pick Disenchant greens you have, with the count and the list', () => {
	const out = windowRun('fill(102, 101, 103, 106)', `
GF.Layout(); stub.advance(1)
local view = E.GetStepView(E.GetStepIndex())
local m = E.KindModel("disenchant", view, "profession")
local f = GF.RegionFrame("disenchant")
local head = f.Goal
emit({ count = m.count, more = m.more, current = m.current, covers = m.covers, rows = rows(), person = GF.parts.person:IsShown(), bar = head.psBar and head.psBar:IsShown() or false,
	countCol = head.psCountText or false, pick = f.Picks and f.Picks[1] and f.Picks[1]:IsShown() and f.Picks[1].Text:GetText() or false, whereTip = head.psWhereTip or false })`);
	assert.deepEqual([out[0].count, out[0].more, out[0].current], [3, 0, 'disenchant']);
	assert.deepEqual(out[0].covers, [1, 2, 3]);
	assert.equal(out[0].person, false, 'the region stands for every goal of the step');
	// The step's action, not the skill again (the skill line above says it): the title's words, the count, no bar.
	assert.equal(out[0].rows[0].text, 'Disenchant green items');
	assert.equal(out[0].countCol, '4/20', 'the count in its column');
	assert.equal(out[0].rows[0].sub, false, 'where the spell is goes in the tooltip');
	assert.equal(out[0].whereTip, 'Disenchant: Professions tab (K by default)');
	assert.equal(out[0].pick, 'Pick one way');
	assert.equal(out[0].bar, false);
	assert.deepEqual(out[0].rows.slice(1), [
		{ text: 'Disenchant greens you have', sub: '3 in your bags', on: true, button: false },
		{ text: 'Ironwood Club', sub: 'Next · click its icon on your screen', on: false, button: false },
		{ text: 'Bright Gloves', sub: false, on: false, button: false },
		{ text: 'Azure Cloak', sub: false, on: false, button: false },
		{ text: 'Buy cheap greens', sub: 'Auction House · item level 5-15', on: false, button: 'Guide me' },
		{ text: 'Skip to the bracer enchants', sub: 'They get you to 20', on: false, button: false },
	]);
});

test('the window: five greens list three and "and 2 more"; none takes the way out (still a click to skip) and says where greens come from', () => {
	const many = windowRun('items[112] = { name = "Gnarled Staff", quality = 2, classID = 2, level = 9 }; w.itemInfo[112] = items[112]; items[113] = { name = "Lucky Charm", quality = 2, classID = 4, level = 7 }; w.itemInfo[113] = items[113]; fill(102, 101, 103, 112, 113)', `
GF.Layout(); stub.advance(1)
emit(rows())`);
	assert.deepEqual(many[0].slice(2, 6).map((r) => r.text), ['Lucky Charm', 'Ironwood Club', 'Gnarled Staff', 'and 2 more']);
	const none = windowRun('fill(106, 107)', `
GF.Layout(); stub.advance(1)
local view = E.GetStepView(E.GetStepIndex())
emit({ current = E.KindModel("disenchant", view, "profession").current or false, rows = rows(), step = E.GetStepIndex() })`);
	assert.equal(none[0].current, 'skip');
	assert.equal(none[0].step, 1, 'taking the way out by default does not end the step');
	assert.deepEqual(none[0].rows.slice(1).map((r) => [r.text, r.sub, r.on]), [
		['Disenchant greens you have', 'None in your bags  ·  from quests and mobs', false],
		['Buy cheap greens', 'Auction House · item level 5-15', false],
		['Skip to the bracer enchants', 'They get you to 20', true],
	]);
});

test('the window: Skip ticks its task and the step is done; the Auction House is kept as the way', () => {
	const out = windowRun('fill(102, 101)', `
GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("disenchant")
-- The Auction House's row: picked, kept, the greens' list folds.
f.Ways[2]:GetScript("OnClick")(f.Ways[2]); stub.advance(0.5); GF.Layout(); stub.advance(0.5)
emit({ way = Polestar.QoL.DisenchantBag.Way("test/enchanting", 2), rows = #rows() })
f.Ways[3]:GetScript("OnClick")(f.Ways[3]); stub.advance(1)
emit({ step = E.GetStepIndex() })`);
	assert.deepEqual(out[0], { way: 'auction', rows: 4 });
	assert.equal(out[1].step, 2, 'the skip ticks its task: the step is done');
});

test('no greens: the default Skip waits; a click on it moves on to the bracer enchants, and a green found later does not reopen it', () => {
	const out = windowRun('fill(106, 107)', `
GF.Layout(); stub.advance(1)
local f = GF.RegionFrame("disenchant")
local DB = Polestar.QoL.DisenchantBag
emit({ way = DB.Way("test/enchanting", #DB.Scan()), step = E.GetStepIndex() })
-- The default leaves the step where it is, whatever time passes.
stub.advance(5)
emit({ step = E.GetStepIndex() })
-- The player clicks the way out (the default one): the step is done.
f.Ways[3]:GetScript("OnClick")(f.Ways[3]); stub.advance(1)
local view = E.GetStepView(E.GetStepIndex())
emit({ step = E.GetStepIndex(), title = view and view.title, done = E.GoalDone(1, 3) })
-- Greens come in afterwards: the skipped step stays done.
fill(102, 101, 103); stub.advance(1)
emit({ step = E.GetStepIndex(), done = E.GoalDone(1, 3), way = DB.Way("test/enchanting", #DB.Scan()) })`);
	assert.deepEqual(out[0], { way: 'skip', step: 1 });
	assert.equal(out[1].step, 1, 'a default way is no click: the step waits');
	assert.deepEqual([out[2].step, out[2].done], [2, true]);
	assert.match(out[2].title, /^Craft 18 Enchant Bracer/);
	assert.deepEqual(out[3], { step: 2, done: true, way: 'skip' }, 'a green found later does not reopen it');
});

test('away from a disenchanting step the bag and gear events wake nothing: no scan, no DISENCHANT_BAG_CHANGED', () => {
	const out = qol(`
local fired = 0
Polestar.On("DISENCHANT_BAG_CHANGED", function() fired = fired + 1 end)
q.step({ { t = "kill", target = "Kobold Vermin" } })
for _ = 1, 5 do stub.fire("BAG_UPDATE_DELAYED"); stub.fire("SPELLS_CHANGED"); Polestar.Fire("GEAR_UPDATED", "bags") end
stub.runTimers()
emit({ fired = fired, offer = DB.Offer(q.engine.view) or false })
-- On the step the list is read, and a bag change after that is announced once.
q.step(${STEP_GOALS})
fired = 0
bagsChanged()
emit({ fired = fired })`);
	assert.deepEqual(out[0], { fired: 0, offer: false });
	assert.equal(out[1].fired, 1);
});
