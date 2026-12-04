'use strict';
// The target list for a goal with more droppers than it has rows (#4842): a
// goal with no sources of its own (a pinned quest's objective, an off-route
// While you're here row) lists the droppers near the player first.
// Real Lua 5.1 modules through stdin, with the real quest database.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const { buildProgram, parseEmitted, ROOT } = require('./helpers/lua');
const { findLua } = require('../tools/lib/lua');

const FILES = { name: 'Polestar', files: [
	'Core/Init.lua', 'Core/Compat.lua', 'Core/LuaChunks.lua', 'Core/Names.lua',
	'Theme/Theme.xml', 'QoL/QoL.lua', 'QoL/Data.lua', 'QoL/Buttons.lua',
	'QoL/Riding.lua', 'Quests/QuestDB.lua',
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
