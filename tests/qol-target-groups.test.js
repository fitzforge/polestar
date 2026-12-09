'use strict';
// The target list for a goal with more droppers than it has rows (#4842): a
// goal with no sources of its own (a pinned quest's objective, an off-route
// While you're here row) lists the droppers near the player first, and the
// goal's last row targets the kinds left over by their shared first word.
// Real Lua 5.1 modules through stdin, with the real quest database.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const { buildProgram, parseEmitted, ROOT } = require('./helpers/lua');
const { findLua } = require('../tools/lib/lua');

const FILES = { name: 'Polestar', files: [
	'Core/Init.lua', 'Core/Compat.lua', 'Core/LuaChunks.lua', 'Core/Names.lua',
	'Theme/Theme.xml', 'QoL/QoL.xml', 'Quests/QuestDB.lua',
] };

// droppers: [name, spawns] best chance first; spawns: "map;frame;count;x;y;r..."
// (frame 1: the live frame) or "" for none. The player stands at 50,50 on
// map 9000.
function run(droppers, script) {
	const npcs = droppers.map(([name, spawns], i) => `${500301 + i}\\t'${name}${spawns ? ';' + spawns : ''}`).join('\\n');
	const item = droppers.map((_, i) => `${500301 + i};${60 - i * 5}`).join(';');
	const program = 'assert(_VERSION == "Lua 5.1", "requires Lua 5.1")\n' + buildProgram({
		stubs: ['stub_qol.lua'], before: 'function GetLocale() return "enUS" end',
		addons: [FILES], script: String.raw`
			Polestar.Data = { Pack = function() return false, "missing" end }
			stub.login()
			local q, B, Q = stub.qol, Polestar.QoL.Buttons, Polestar.QuestDB
			Polestar.Set("qol.markTarget", false)
			Q.SetMeta({ schema = 2 })
			Q.AddChunk("npcs", 500301, ${500300 + droppers.length}, "\n${npcs}\n")
			Q.AddChunk("items", 500100, 500100, "\n500100\t'Bloodscalp Ear;${droppers.length};${item};0\n")
			Q.AddChunk("quests", 500200, 500200, "\n500200\t" .. table.concat({ "'Test Quest", "", "", "", "", "", "", "", "", "", "", "{2,500100,1" }, ";") .. "\n")
			q.player = { c = 0, wx = 0, wy = 0 }
			q.step({ { t = "collect", item = 500100, quest = 500200, oi = 1 } })
			stub.runTimers()
			local function rows()
				local out = {}
				for _, r in ipairs(B.rows) do
					if r:IsShown() then out[#out + 1] = { name = r.Name:GetText(), macro = r:GetAttribute("macrotext") } end
				end
				return out
			end
			${script}
		`,
	});
	const result = spawnSync(findLua(), ['-'], { input: program, encoding: 'utf8', cwd: ROOT, timeout: 30000, maxBuffer: 8 * 1024 * 1024 });
	assert.ifError(result.error);
	assert.equal(result.status, 0, `${result.stderr}\n${result.stdout}`);
	return parseEmitted(result.stdout);
}

const names = rows => rows.map(r => r.name);

test('a goal with no sources of its own lists the droppers near the player, not the best five by chance (#4842)', () => {
	const [list, moved] = run([
		['Ash Crawler', '9002;1;1;50;50;0'],
		['Bog Lurker', '9000;1;1;95;95;0'],
		['Cave Bat', '9002;1;1;40;40;0'],
		['Dune Snake', '9000;1;1;70;70;0'],
		['Elm Treant', '9000;1;1;50;60;0'],
		['Fen Toad', '9000;1;1;55;50;0'],
		['Gulch Rat', '9002;1;1;10;10;0;9000;1;1;50;53;0'],
		['Hill Boar', '9000;1;2;90;10;0;51;50;0'],
	], String.raw`
		emit(rows())
		-- Walked over to 90,90: the order follows.
		q.player = { c = 0, wx = -800, wy = -800 }
		local out = {}
		for i, n in ipairs((B.TargetNames(nil, nil, true, true, 5))) do out[i] = n end
		emit(out)
	`);
	assert.deepEqual(names(list), ['Hill Boar', 'Gulch Rat', 'Fen Toad', 'Elm Treant', 'Dune Snake']);
	assert.deepEqual(moved, ['Bog Lurker', 'Dune Snake', 'Elm Treant', 'Fen Toad', 'Gulch Rat']);
});

test('droppers with no spawn on the player\'s map keep their drop chance order', () => {
	const [list] = run([
		['Ash Crawler', '9002;1;1;50;50;0'],
		['Bog Lurker', ''],
		['Cave Bat', '9002;1;1;40;40;0'],
		['Dune Snake', '9000;1;1;70;70;0'],
		['Elm Treant', ''],
		['Fen Toad', ''],
	], 'emit(rows())');
	assert.deepEqual(names(list), ['Dune Snake', 'Ash Crawler', 'Bog Lurker', 'Cave Bat', 'Elm Treant']);
});

// Eight kinds that drop the ear, best chance first, none with a spawn.
const BLOODSCALPS = ['Warrior', 'Headhunter', 'Berserker', 'Axe Thrower', 'Scavenger', 'Hunter', 'Mystic', 'Witch Doctor']
	.map(n => [`Bloodscalp ${n}`, '']);
const CLEAR = '/cleartarget [nocombat][dead]';

test('the last row of a goal whose leftovers share its first word targets them all by that word, and shows the close one (#4842)', () => {
	const [list, inFight, after, gone, pressed, others] = run(BLOODSCALPS, String.raw`
		emit(rows())
		-- In a fight a Bloodscalp Mystic comes close: the row shows it, and
		-- its macro (secure) stays as it was.
		q.combat(true)
		q.units.nameplate2 = { name = "Bloodscalp Mystic" }
		stub.fire("NAME_PLATE_UNIT_ADDED", "nameplate2")
		stub.runTimers()
		emit(rows()[5])
		-- Out of the fight its exact line goes to the Mystic: the click
		-- targets the one the row shows.
		q.combat(false)
		stub.runTimers()
		emit(rows()[5])
		-- Its plate goes: back to the word and its own name.
		q.units.nameplate2 = nil
		stub.fire("NAME_PLATE_UNIT_REMOVED", "nameplate2")
		stub.runTimers()
		emit(rows()[5])
		-- A press on a living Bloodscalp Hunter moves on to the next Hunter.
		-- Its four names fill the macro, so the word's line goes first (the
		-- names come before the group word when they overflow).
		q.target = { name = "Bloodscalp Hunter" }
		q.mouseClick(B.rows[5], "LeftButton")
		emit(q.ran[#q.ran][2])
		-- The other callers (target button, step key) see the leftovers on
		-- every row of the goal, as before.
		local more = select(5, B.TargetNames(nil, nil, true, true, 5))
		emit({ #more[1], #more[5] })
	`);
	assert.equal(list.length, 5);
	for (const [i, row] of list.slice(0, 4).entries()) {
		assert.equal(row.macro, `${CLEAR}\n/targetexact ${BLOODSCALPS[i][0]}\n/cleartarget [dead]`, 'the goal\'s other rows try only their own names');
	}
	const own = `${CLEAR}\n/targetexact Bloodscalp Scavenger\n/cleartarget [dead]\n/target [noexists] Bloodscalp\n/cleartarget [dead]`;
	assert.deepEqual(list[4], { name: 'Bloodscalp ×4', macro: own });
	assert.deepEqual(inFight, { name: 'Bloodscalp Mystic', macro: own }, 'in a fight the close one shows; the macro is not rebuilt');
	assert.deepEqual(after, {
		name: 'Bloodscalp Mystic',
		macro: `${CLEAR}\n/targetexact Bloodscalp Mystic\n/cleartarget [dead]\n/target [noexists] Bloodscalp\n/cleartarget [dead]`,
	});
	assert.deepEqual(gone, { name: 'Bloodscalp ×4', macro: own });
	assert.match(pressed, /^\/targetexact Bloodscalp Hunter\n/);
	assert.ok(pressed.includes('/targetexact [noexists] Bloodscalp Scavenger\n'), pressed);
	assert.ok(!pressed.includes('/target [noexists] Bloodscalp'), 'the word went first: ' + pressed);
	assert.deepEqual(others, [3, 3]);
});

test('leftovers that share no first word go one to each row of their goal, so a fight reaches every kind (#4126, #5305)', () => {
	const kinds = ['Ash Crawler', 'Bog Lurker', 'Cave Bat', 'Dune Snake', 'Elm Treant', 'Fen Toad', 'Gulch Rat', 'Hill Boar', 'Iron Golem', 'Jade Wyrm', 'Kelp Crab', 'Loam Mole']
		.map(n => [n, '']);
	const [list] = run(kinds, 'emit(rows())');
	assert.deepEqual(names(list), kinds.slice(0, 5).map(k => k[0]));
	const left = kinds.slice(5).map(k => k[0]);
	for (const [i, row] of list.entries()) {
		assert.match(row.macro, new RegExp(`^${CLEAR.replace(/[[\]]/g, '\\$&')}\\n/targetexact ${kinds[i][0]}\\n`));
		assert.doesNotMatch(row.macro, /\/target \[noexists\]/);
	}
	// The macros are secure and fixed in a fight: each kind is on one of them.
	for (const name of left) {
		const holders = list.filter(row => row.macro.includes(`/targetexact [noexists] ${name}\n`));
		assert.equal(holders.length, 1, `${name} rides on exactly one row`);
	}
	assert.match(list[0].macro, /\[noexists\] Fen Toad\n[^]*\[noexists\] Kelp Crab\n/);
	assert.match(list[1].macro, /\[noexists\] Gulch Rat\n[^]*\[noexists\] Loam Mole\n/);
	assert.match(list[4].macro, /\[noexists\] Jade Wyrm\n/);
});

test('leftovers of mixed first words are spread too, never grouped (#4126)', () => {
	const [list] = run([
		['Bloodscalp Warrior', ''], ['Bloodscalp Headhunter', ''], ['Bloodscalp Berserker', ''], ['Bloodscalp Axe Thrower', ''],
		['Bloodscalp Scavenger', ''], ['Bloodscalp Hunter', ''], ['Skullsplitter Mystic', ''], ['Bloodscalp Witch Doctor', ''],
	], 'emit(rows())');
	assert.equal(list[4].name, 'Bloodscalp Scavenger');
	for (const row of list) assert.doesNotMatch(row.macro, /\/target \[noexists\]/);
	assert.match(list[0].macro, /\/targetexact \[noexists\] Bloodscalp Hunter\n/);
	assert.match(list[1].macro, /\/targetexact \[noexists\] Skullsplitter Mystic\n/);
	assert.match(list[2].macro, /\/targetexact \[noexists\] Bloodscalp Witch Doctor\n/);
	assert.doesNotMatch(list[3].macro, /\[noexists\]/);
});
