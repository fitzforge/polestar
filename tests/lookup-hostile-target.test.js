'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');
const { writeCodexPack } = require('./helpers/codex');
const { luaValue } = require('../tools/lib/playtest');

function run(entity, faction = 'Alliance') {
 const codex = JSON.parse(fs.readFileSync(path.join(__dirname, 'fixtures/codex/lookup.json'), 'utf8'));
 codex.npcs[5099] = { id: 5099, name: 'Test Creature', level: 18, faction: null, rare: false, elite: false, boss: false, instance: null, roles: [], spawns: [{ map: 9001, x: 52, y: 50, f: 'e' }], ...entity };
 const pack = writeCodexPack(codex);
 const maps = Object.entries(codex.frames).map(([id, frame]) => `w.addMap(${id}, ${luaValue({ name: codex.zones[id].name, ...frame })})`).join('\n');
 try {
  return runAddon({ stubs: ['stub_world.lua'], before: `${pack.stubLua}\nlocal w = stub.world\n${maps}\nw.level = 20\nw.race, w.raceName, w.faction = "Human", "Human", "${faction}"\nw.class, w.className = "WARRIOR", "Warrior"\nw.moveTo(9001, 10, 10)`, addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Lookup/Lookup.xml'] }], login: true, script: `assert(Polestar.Codex.Load())
local id, reason = Polestar.Lookup.Guide("npc", 5099, 1)
assert(id, tostring(reason))
local E = Polestar.Engine
local goal = E.GetGuide().steps[1].goals[2]
stub.world.moveTo(9001, 52, 50)
stub.advance(2)
local view = E.GetStepView(E.GetStepIndex())
emit({ kind = goal and goal.t or false, npc = goal and goal.npc or false, optional = goal and goal.optional or false, active = view ~= nil })` }).emitted[0];
 } finally { pack.cleanup(); }
}

test('a Lookup monster provides a target goal and stays available at the spawn (#4610)', () => {
 const r = run({});
 assert.equal(r.kind, 'kill');
 assert.equal(r.npc, 5099);
 assert.equal(r.active, true);
});

test('friendly service NPCs and same-side NPCs do not get kill goals', () => {
 for (const entity of [{ roles: ['vendor'] }, { faction: 'A' }, { faction: 'AH' }]) assert.equal(run(entity).kind, false);
});

test('opposite-side NPCs get a kill goal', () => {
 assert.equal(run({ faction: 'H' }).kind, 'kill');
});

test('the Lookup kill goal feeds the target button', () => {
 const { spawnSync } = require('node:child_process');
 const { buildProgram, parseEmitted, ROOT } = require('./helpers/lua');
 const { findLua } = require('../tools/lib/lua');
 const goal = run({});
 const program = 'assert(_VERSION == "Lua 5.1")\n' + buildProgram({
  stubs: ['stub_qol.lua'], before: 'function GetLocale() return "enUS" end',
  addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Core/LuaChunks.lua', 'Core/Names.lua', 'Theme/Theme.xml', 'QoL/QoL.lua', 'QoL/Data.lua', 'QoL/Buttons.lua', 'QoL/Riding.lua', 'Quests/QuestDB.lua'] }],
  script: `Polestar.Data = { Pack = function() return false, "missing" end }
stub.login()
Polestar.Set("qol.targetSimple", true)
stub.qol.step({ { t = ${luaValue(goal.kind)}, target = "Test Creature", npc = ${goal.npc} } })
emit({ macro = PolestarTargetButton:GetAttribute("macrotext") or "" })`,
 });
 const result = spawnSync(findLua(), ['-'], { input: program, encoding: 'utf8', cwd: ROOT, timeout: 30000 });
 assert.ifError(result.error);
 assert.equal(result.status, 0, result.stderr);
 assert.match(parseEmitted(result.stdout)[0].macro, /\/targetexact Test Creature/);
});
