'use strict';
// Dungeon, raid and group quests in Free mode (Polestar_FreeMode/Free.lua, Order.lua's last tier): in the list with
// the others, tagged ("Dungeon: Blackrock Spire"), never first while the player is alone, nor in a party where no
// member running Polestar has the quest too (joining or leaving a group moves nothing else); first in a party that
// shares it, with free.group "normal", or pinned.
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

// A run: a level 60 character with the four quests in the log from the start (`at`: where the player stands), Free
// mode on, nearest first. Quest 7003 stands in for Mother's Milk: Blackrock Spire's own quest (the Dungeons mark,
// stubbed: this run loads no Dungeons), its objective placed outside. The party (Polestar.Party, stubbed) and
// IsInGroup are the test's: `party` the members running Polestar, each with the quests they hold.
function run(script, { at = '50, 50', saved } = {}) {
	return runAddon({
		stubs: ['stub_world.lua'],
		before: `${pack.stubLua}
local w = stub.world
${maps}
w.level, w.race, w.raceName, w.faction = 60, "Human", "Human", "Alliance"
w.class, w.className = "WARRIOR", "Warrior"
w.moveTo(9001, ${at})
local Q = {
	[7001] = { { text = "Ridge Gnoll slain: 0/5", required = 5 } },
	[7002] = { { text = "Boar Tusk: 0/4", required = 4, type = "item" } },
	[7003] = { { text = "Marsh Lurker slain: 0/6", required = 6 } },
	[7006] = { { text = "Field Rat slain: 0/5", required = 5 } },
}
local TITLE = { [7001] = "Gnoll Trouble", [7002] = "Boar Hunt", [7003] = "Mother's Milk", [7006] = "Rat Problem" }
for _, q in ipairs({ 7001, 7002, 7003, 7006 }) do w.accept(q, Q[q], TITLE[q]) end`,
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Lookup/Lookup.xml'] }],
		saved: saved ? { Polestar: saved } : undefined,
		login: true,
		script: `local E, F, w = Polestar.Engine, Polestar.Free, stub.world
grouped, party = false, {}
IsInGroup = function() return grouped end
Polestar.Party = { Members = function() return party end }
Polestar.Dungeons = {
	QuestMark = function(q) if q == 7003 then return { key = "blackrock-spire" } end end,
	Get = function(key) if key == "blackrock-spire" then return { key = key, name = "Blackrock Spire", kind = "dungeon" } end end,
}
Polestar.Set("free.pick", "near")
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


// The marsh (quest 7003's objective) is the nearest from here.
const AT = '18, 18';

test('solo, Mother\'s Milk comes after the quests one player does, tagged with its dungeon', () => {
	const [solo] = run(`emit({ titles = titles(), live = live(), note = E.GetGuide().steps[#E.GetGuide().steps].note })`, { at: AT });
	assert.equal(solo.titles.at(-1), "Mother's Milk", solo.titles.join(' | '));
	assert.notEqual(solo.live, "Mother's Milk");
	assert.match(solo.note, /^Dungeon: Blackrock Spire/);
});

test('a group moves it up only when a member has it too; other members, or the group ending, change nothing', () => {
	const [solo, stranger, shared, ended, again] = run(`
local function state() return { titles = titles(), live = live() } end
emit(state())
-- In a group with a member who doesn't run Polestar (or doesn't have it): nothing moves.
grouped = true
stub.fire("GROUP_ROSTER_UPDATE")
stub.advance(1)
party = { { name = "Ana", quests = { [7001] = { { 0, 5 } } } } }
Polestar.Fire("PARTY_PROGRESS")
stub.advance(1)
emit(state())
-- Ana takes Mother's Milk too: it is ordered as any other quest, the nearest here.
party[1].quests[7003] = { { 0, 1 } }
Polestar.Fire("PARTY_PROGRESS")
stub.advance(1)
emit(state())
-- The group ends: back after the others, the rest as before.
grouped, party = false, {}
stub.fire("GROUP_ROSTER_UPDATE")
stub.advance(1)
emit(state())
F.Plan(true)
stub.advance(1)
emit(state())`, { at: AT });
	assert.equal(solo.titles.at(-1), "Mother's Milk");
	assert.deepEqual(stranger.titles, solo.titles, 'a group alone reorders nothing');
	assert.equal(stranger.live, solo.live);
	assert.equal(shared.titles[0], "Mother's Milk", shared.titles.join(' | '));
	assert.equal(shared.live, "Mother's Milk");
	assert.deepEqual(ended.titles, solo.titles, 'the group ended: as before');
	assert.deepEqual(again.titles, solo.titles, 'and it stays so');
});

test('Order normally, or a pin, puts it where it stands; a hand-in is anyone\'s', () => {
	const [normal, pinned, ready] = run(`
Polestar.Set("free.group", "normal")
stub.advance(1)
emit({ first = titles()[1] })
Polestar.Set("free.group", "party")
stub.advance(1)
F.Pin(7003, true)
stub.advance(1)
emit({ first = titles()[1], live = live() })
F.Pin(7003, false)
w.progress(7003, 1, 6)
stub.advance(1)
emit({ titles = titles() })`, { at: AT });
	assert.equal(normal.first, "Mother's Milk");
	assert.equal(pinned.first, "Mother's Milk");
	assert.equal(pinned.live, "Mother's Milk");
	assert.notEqual(ready.titles.at(-1), "Mother's Milk", 'ready: its hand-in is ordered as any other');
});

test('the why line says what lifted a group\'s quest, or that it waits for a group (#5117)', () => {
	const [solo, shared] = run(`
local function reasons()
	local rows, out = F.Route(), {}
	for i, r in ipairs(rows) do out[r.quest] = F.Reasons(rows, i) or false end
	return out
end
emit({ why = F.Why(), milk = reasons()[7003] })
grouped, party = true, { { name = "Ana", quests = { [7003] = { { 0, 1 } } } } }
Polestar.Fire("PARTY_PROGRESS")
stub.advance(1)
emit({ why = F.Why(), milk = reasons()[7003] })`, { at: AT });
	assert.match(solo.milk, /waits for a group/, 'alone, the page row says it waits');
	assert.doesNotMatch(solo.why, /Mother's Milk/);
	assert.match(shared.why, /^Why Mother's Milk first: in your party too/, shared.why);
});
