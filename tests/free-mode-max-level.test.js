'use strict';
// Free mode at the level cap (Polestar_FreeMode/Free.lua, Order.REWARDS; the door's Free.Maxed): XP is worth nothing
// there, so the third order is Best rewards first (gold, reputation, gear upgrades a minute), Balanced weighs the
// rewards with the time, and a quest whose rewards the data does not know counts the median of those that know them.
// Below the cap nothing changes.
// The Codex is the synthetic tests/fixtures/codex/free-mode.json (rust/crates/forge-addontest/tests/addontest/free-mode.rs
// describes it): a level 20 Human Warrior at Marshal Hale's camp.

const { test, after } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');

const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures', 'codex', 'free-mode.json'), 'utf8'));
const pack = writeCodexPack(codex);
after(() => pack.cleanup());

const maps = Object.entries(codex.frames)
	.map(([id, f]) => `w.addMap(${id}, { name = ${JSON.stringify(codex.zones[id].name)}, c = ${f.c}, left = ${f.left}, right = ${f.right}, top = ${f.top}, bottom = ${f.bottom} })`)
	.join('\n');

// A run: a level 60 character (`level`) with the four quests in the log from the start (`at`: where the player
// stands), Free mode on. MONEY and REP, the script's, are the rewards the Codex knows of each quest.
function run(script, { at = '50, 50', level = 60, saved } = {}) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = ${level}, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, ${at})
local Q = {
	[7001] = { { text = "Ridge Gnoll slain: 0/5", required = 5 } },
	[7002] = { { text = "Boar Tusk: 0/4", required = 4, type = "item" } },
	[7003] = { { text = "Marsh Lurker slain: 0/6", required = 6 } },
	[7006] = { { text = "Field Rat slain: 0/5", required = 5 } },
}
local TITLE = { [7001] = "Gnoll Trouble", [7002] = "Boar Hunt", [7003] = "Lurkers in the Marsh", [7006] = "Rat Problem" }
for _, q in ipairs({ 7001, 7002, 7003, 7006 }) do w.accept(q, Q[q], TITLE[q]) end`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		saved: saved ? { Polestar: saved } : undefined,
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
-- The rewards the data knows (the Codex's money in copper and reputation; absent: unknown), the test's.
MONEY, REP = {}, {}
local quest = Polestar.Codex.Quest
Polestar.Codex.Quest = function(id)
	local r = quest(id)
	if r then r.money, r.rep = MONEY[id], REP[id] end
	return r
end
stub.fire("QUEST_LOG_UPDATE")
stub.advance(1)
if not F.IsOn() then assert(F.Start()) end
stub.advance(1)
local function titles()
	local out = {}
	for i = 1, E.GetStepCount() do out[i] = E.GetStepView(i).title end
	return out
end
local function live()
	local i = E.GetStepIndex()
	return i and E.GetStepView(i).title or nil
end
-- The saved variables as Lua source, for the next run's /reload.
local function dump(v)
	if type(v) == "table" then
		local parts = {}
		for k, x in pairs(v) do
			parts[#parts + 1] = "[" .. (type(k) == "string" and string.format("%q", k) or tostring(k)) .. "] = " .. dump(x)
		end
		return "{ " .. table.concat(parts, ", ") .. " }"
	end
	return type(v) == "string" and string.format("%q", v) or tostring(v)
end
${script}`,
	}).emitted;
}


test('at level 60 the third order is Best rewards first, and the rewards, not the XP, pick the first quest', () => {
	const [labels, none, paid] = run(`
Polestar.Set("free.pick", "xp")
stub.advance(1)
-- The menu's one order row names the order in use.
emit({ xp = F.PickLabel("xp"), rule = F.PickRule("xp"), menu = F.MenuItems()[2].text })
-- No rewards known: the time decides (Rat Problem's rats, 80 yd; Boar Hunt pays the most XP, 400 yd off).
emit({ first = titles()[1], note = E.GetGuide().steps[1].note or false })
-- Boar Hunt pays 3 gold.
MONEY[7002], MONEY[7001], MONEY[7006], MONEY[7003] = 30000, 500, 500, 500
F.Plan(true)
stub.advance(1)
emit({ first = titles()[1], why = F.Why() })`);
	assert.equal(labels.xp, 'Best rewards first');
	assert.match(labels.rule, /rewards/);
	assert.equal(labels.menu, 'Order: best rewards first');
	assert.equal(none.first, 'Rat Problem', 'nothing known: the nearest');
	assert.equal(none.note, false, 'no "XP a minute" at the level cap');
	assert.equal(paid.first, 'Boar Hunt');
	assert.match(paid.why, /best rewards for the trip/);
});

test('at level 60 Balanced with no rewards known takes the nearest trip; reputation counts until Exalted; unknown rewards count the median', () => {
	const [time, rep, exalted, unknown] = run(`
Polestar.Set("free.pick", "balanced")
stub.advance(1)
emit({ first = titles()[1] })
-- Best rewards first: the marsh's quest gives 1,000 reputation with a faction the character is Honored with,
-- worth the walk.
Polestar.Set("free.pick", "xp")
REP[7003] = { { faction = 529, value = 1000 } }
for _, q in ipairs({ 7001, 7002, 7006 }) do REP[q] = {} end
GetFactionInfoByID = function(id) return "Argent Dawn", "", id == 529 and STANDING or 4 end
STANDING = 6
F.Plan(true)
stub.advance(1)
emit({ first = titles()[1] })
STANDING = 8
F.Plan(true)
stub.advance(1)
emit({ first = titles()[1] })
-- Money the data does not know counts the median of the quests that know theirs (here 3 gold), never nothing.
STANDING = 8
MONEY[7001], MONEY[7002], MONEY[7006] = 0, 30000, 30000
MONEY[7003] = nil
F.Plan(true)
stub.advance(1)
local gain = {}
for _, r in ipairs(F.Route()) do gain[r.quest] = r.gain end
emit({ unknown = gain[7003], none = gain[7001] })`);
	assert.equal(time.first, 'Rat Problem', 'no rewards known: the nearest trip');
	assert.equal(rep.first, 'Lurkers in the Marsh', '1,000 reputation is worth the walk');
	assert.notEqual(exalted.first, 'Lurkers in the Marsh', 'Exalted: the reputation is worth nothing');
	assert.equal(unknown.none, 5000, 'known to give nothing: the base');
	assert.equal(unknown.unknown, 35000, 'unknown: the base and the median, 3 gold');
});

test('below the level cap the orders and their names are as before', () => {
	const [out] = run(`
Polestar.Set("free.pick", "xp")
stub.advance(1)
emit({ xp = F.PickLabel("xp"), first = titles()[1], note = E.GetGuide().steps[1].note or false })`, { level: 20 });
	assert.equal(out.xp, 'Most XP a minute first');
	assert.match(out.note, /XP a minute/);
});

test('at level 60 each quest shows the reward that weighs most in place of its XP, "—" when none is known', () => {
	const [out] = run(`
MONEY[7002] = 30000
REP[7003] = { { faction = 529, value = 250 } }
GetFactionInfoByID = function(id) return "Argent Dawn", "", 5 end
F.Plan(true)
stub.advance(1)
local by = {}
for _, r in ipairs(F.Route()) do
	local text, tip = F.Reward(r)
	by[r.quest] = { text = text, tip = tip or false }
end
emit({ money = by[7002], rep = by[7003], unknown = by[7001], gold = Polestar.MoneyText(30000) })`);
	assert.deepEqual(out.money, { text: out.gold, tip: false });
	assert.deepEqual(out.rep, { text: '+250 rep', tip: '+250 reputation with Argent Dawn' });
	assert.deepEqual(out.unknown, { text: '\u2014', tip: 'Reward not known yet' });
});
