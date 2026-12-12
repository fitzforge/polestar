'use strict';
// A week in the guide menu. Drive the real sidebar, selection and handoffs
// against a character with a partly cleared raid and a dungeon quest.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const setup = `
uistub.install()
stub.login()
local ns = Polestar
local UI, P, EG = ns.UI, ns.UI.Picker, ns.UI.EndGame
assert(EG, "End Game must be available in the guide menu")
uistub.player.level = 60
local enabled = { dungeons = true, raids = true, reals = true }
local activities = {
	{ key = "pix", name = "Weekly dungeon", title = "In Demand - Ancient Elven Curiosities", pillar = "dungeons", status = "1 / 3", cur = 1, max = 3, inLog = true, objectives = { { text = "Felvine Seed", finished = true }, { text = "Ancient Memento", finished = false } } },
	{ key = "barrow", name = "The Barrow Deeps", pillar = "raids", status = "5 / 8", cur = 5, max = 8, locked = true },
	{ key = "onyxia", name = "Onyxia's Lair", pillar = "raids", status = "Ready" },
	{ key = "hyjal", name = "Hyjal Summit", pillar = "raids", status = "Cleared", done = true },
	{ key = "reals", name = "Undermine Reals", pillar = "reals", status = "100 / 165" },
	{ key = "pvp", name = "Field of Honor", pillar = "pvp", status = "Not started" },
}
local weekly, opened = {}, nil
ns.Weekly = weekly
function weekly.Row(key)
	for _, row in ipairs(activities) do if row.key == key then return row end end
end
function weekly.Enabled(k) return enabled[k] == true end
function weekly.SetEnabled(k, value) enabled[k] = value; ns.Fire("WEEKLY_CHANGED") end
function weekly.Hide(k, value) weekly.Row(k).hidden = value; ns.Fire("WEEKLY_CHANGED") end
function weekly.Skip(k, value) weekly.Row(k).skipped = value; ns.Fire("WEEKLY_CHANGED") end
function weekly.Rows(all)
	local rows = {}
	for _, row in ipairs(activities) do
		row.enabled = weekly.Enabled(row.pillar)
		if all or (row.enabled and not row.hidden) then rows[#rows + 1] = row end
	end
	return rows
end
function weekly.ResetText() return "Resets in 2d 14h" end
function weekly.Refresh() end
function weekly.Route(row) if row.key == "pix" then return {title = "Dire Maul", text = "Visit Dire Maul.", map = 1444} end end
function weekly.HasAmulet() return false end
function weekly.OpenAttunement(k) opened = "attune-" .. k end
function weekly.Open(k) opened = k; return "weekly" end
EG.Show()
stub.advance(0.1)
local function visible()
	local out = {}
	for _, row in ipairs(EG.rows) do if row:IsVisible() then out[#out + 1] = row.psKey end end
	return table.concat(out, ",")
end
`;

function run(script) {
	return runAddon({ stubs: ['stub_world.lua', 'stub_ui.lua'], addons: ['Polestar'], script: setup + script }).emitted[0];
}

test('This week separates the dungeon quest, raid lockouts and other goals, and opens the selected activity', () => {
	const result = run(`
local out = { section = P.Section(), keys = visible(), first = EG.Selected() }
EG.rows[2]:Click()
out.selection = EG.Selected()
weekly.Row("barrow").status = "6 / 8"
ns.Fire("WEEKLY_CHANGED")
out.updated = EG.rows[2].State:GetText()
EG.details.Skip:Click()
out.skip = weekly.Row("barrow").skipped
EG.details.Skip:Click()
out.undo = not weekly.Row("barrow").skipped
EG.details.Primary:Click()
out.opened, out.closed = opened, not PolestarPicker:IsShown()
emit(out)
`);
	assert.deepEqual(result, { section: 'EndGame', keys: 'pix,barrow,onyxia,hyjal,reals', first: 'pix', selection: 'barrow', updated: '6 / 8', skip: true, undo: true, opened: 'barrow', closed: true });
});

test('per-character switches and search cannot leave a hidden activity selected', () => {
	const result = run(`
EG.switches.dungeons:Click()
EG.switches.barrow:Click()
EG.switches.pvp:Click()
local out = { keys = visible(), selection = EG.Selected() }
P.SetQuery("Hyjal")
out.match, out.selected = visible(), EG.Selected()
P.SetQuery("missing")
out.none, out.disabled = visible(), not EG.details.Primary:IsEnabled()
P.SetQuery("")
EG.switches.raids:Click()
EG.switches.raids:Click()
out.restored = visible()
P.ShowSection("Guides")
out.gone = not EG.switches.pvp:IsVisible() and not EG.details:IsVisible()
emit(out)
`);
	assert.deepEqual(result, { keys: 'onyxia,hyjal,reals,pvp', selection: 'onyxia', match: 'hyjal', selected: 'hyjal', none: '', disabled: true, restored: 'onyxia,hyjal,reals,pvp', gone: true });
});

test('the amulet handoff, Fresh 60 and faction guides stay separate from weekly progress', () => {
	const result = run(`
EG.Show("onyxia")
EG.details.Attune:Click()
local out = { opened = opened }
EG.SelectPage("fresh")
out.fresh = EG.Selected()
uistub.guides["forever/reputation/argent-dawn"] = { title = "Argent Dawn Reputation", id = "forever/reputation/argent-dawn" }
P.Load = function(id, newTab) out.rep, out.tab = id, newTab end
EG.SelectPage("rep")
out.raidRep, out.raidRepCanOpen = EG.Selected(), EG.details.Primary:IsEnabled()
EG.rows[3]:Click()
EG.details.Primary:Click()
EG.SelectPage("week")
out.week = EG.Selected()
emit(out)
`);
	assert.deepEqual(result, {
		opened: 'attune-onyxia', fresh: 'drakefire', raidRep: '2765', raidRepCanOpen: false,
		rep: 'forever/reputation/argent-dawn', tab: true, week: 'onyxia',
	});
});

test('Fresh 60 tracks Brooch of the Wardens in bags and bank alongside dungeon keys', () => {
	const result = run(`
local w = stub.world
ns.Compat.GetItemCount = C_Item.GetItemCount
EG.SelectPage("fresh")
local out = { keys = visible(), missing = EG.rows[2].State:GetText() }
w.bank[277136] = 1
stub.fire("PLAYERBANKSLOTS_CHANGED")
out.banked = EG.rows[2].State:GetText()
w.bank[277136], w.items[277136] = 0, 1
stub.fire("BAG_UPDATE_DELAYED")
out.carried = EG.rows[2].State:GetText()
emit(out)
`);
	assert.deepEqual(result, {
		keys: 'drakefire,brooch,skeleton,city,shadowforge,crescent',
		missing: 'Not collected',
		banked: 'In your bank',
		carried: 'Collected',
	});
});

test('currency stays a balance, skips can be restored and a banked amulet hides the attunement action', () => {
	const result = run(`
local reals = weekly.Row("reals")
reals.cur, reals.max = 148, 165
EG.Show("reals")
local out = { canSkip = EG.details.Skip:IsShown(), warning = EG.rows[5].Sub:GetText() }
EG.details.Primary:Click()
out.vendor = opened
weekly.Row("onyxia").banked = true
EG.Show("onyxia")
out.canAttune = EG.details.Attune:IsShown()
local raid = weekly.Row("barrow")
raid.done, raid.manual = true, true
weekly.Mark = function(k, on) out.unmarked = k == "barrow" and not on end
EG.Show("barrow")
EG.details.Skip:Click()
emit(out)
`);
	assert.deepEqual(result, { canSkip: false, warning: 'Spend at Pix Xizzix', vendor: 'reals', canAttune: false, unmarked: true });
});

test('Fresh 60 selects the matching key on the player side even if another chain comes first', () => {
	const result = run(`
local out = {}
local D = ns.Dungeons
D.Load = function() return true end
D.Get = function() end
D.Art = function() end
D.Attunements = function(key, side)
	if key == "onyxias-lair" then out.side = side end
	return { { id = "unrelated", item = { id = 11000 } }, { id = "drakefire-a", item = { id = 16309 } } }
end
D.AttunementState = function() return {steps = {}, done = false, left = 1} end
D.Attune = function(key, id) out.key, out.id = key, id; return "guide" end
EG.SelectPage("fresh")
EG.details.Primary:Click()
out.closed = not PolestarPicker:IsShown()
emit(out)
`);
	assert.deepEqual(result, { side: 'A', key: 'onyxias-lair', id: 'drakefire-a', closed: true });
});
