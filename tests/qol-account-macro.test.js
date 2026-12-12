'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const FILES = { name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'QoL/QoL.xml'] };
const MACROS = String.raw`
  local m = { account = {}, character = {}, creates = 0, edits = 0, capacity = 120 }
  stub.macros = m
  function GetNumMacros() return #m.account, #m.character end
  function GetMacroInfo(index)
    local entry = index <= 120 and m.account[index] or m.character[index - 120]
    if entry then return entry.name, entry.icon, entry.body end
  end
  function CreateMacro(name, icon, body, isCharacter)
    if stub.inCombat then error('CreateMacro in combat') end
    if isCharacter then error('expected account macro') end
    if m.rejectIcon and icon == 4635196 then return nil end
    if #m.account >= m.capacity then return nil end
    m.creates = m.creates + 1
    m.account[#m.account + 1] = { name = name, icon = icon, body = body }
    stub.fire('UPDATE_MACROS')
    return #m.account
  end
  function EditMacro(index, name, icon, body)
    if stub.inCombat then error('EditMacro in combat') end
    local entry = assert(m.account[index], 'expected account macro index')
    m.edits = m.edits + 1
    entry.name, entry.icon, entry.body = name or entry.name, icon or entry.icon, body or entry.body
    stub.fire('UPDATE_MACROS')
    return index
  end
  function DeleteMacro(index)
    if stub.inCombat then error('DeleteMacro in combat') end
    table.remove(m.account, index)
    stub.fire('UPDATE_MACROS')
  end
  MacroFrame = CreateFrame('Frame', 'MacroFrame', UIParent)
  MacroFrame:Hide()
`;

function run(script) {
  return runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], before: MACROS, login: true, script }).emitted;
}

test('creates one account macro with current-step NPC and mob fallbacks before secondary goals', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.Engine.GetAlong = function() return { { goals = { { t = 'talk', npcName = 'Along Friend', step = 20, index = 1, status = 'active' } } } } end
    q.Engine.AlongGoal = function(s, g) if s == 20 then return { t = 'talk', npcName = 'Along Friend' } end end
    q.Engine.GetWhileHereList = function() return { { t = 'talk', npcName = 'Here Friend', step = 21, index = 1, status = 'active' } } end
    q.step({ { t = 'kill', target = 'Step Enemy' }, { t = 'talk', npcName = 'Step Friend' } }, 10)
    emit({ m.account[1] and m.account[1].name, m.account[1] and m.account[1].body, m.creates })
  `);
  assert.equal(row[0], 'PolestarTarget');
  const body = row[1];
  assert.ok(body.indexOf('Step Enemy') < body.indexOf('Step Friend'), body);
  assert.ok(body.indexOf('Step Friend') < body.indexOf('Along Friend'), body);
  assert.ok(body.indexOf('Along Friend') < body.indexOf('Here Friend'), body);
  assert.doesNotMatch(body, /\/tm|\/ping/);
  assert.ok(Buffer.byteLength(body) <= 255);
  assert.equal(row[2], 1);
});

test('current-step extra creatures fill all five candidate slots before secondary goals', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.Engine.GetAlong = function() return { { goals = { { t = 'talk', npcName = 'Along Friend', step = 20, index = 1, status = 'active' } } } } end
    q.Engine.AlongGoal = function() return { t = 'talk', npcName = 'Along Friend' } end
    q.step({ { t = 'kill', target = 'Wolf', fromNpcs = {
      { npcName = 'Boar' }, { npcName = 'Bear' }, { npcName = 'Spider' }, { npcName = 'Vulture' } } } })
    emit({ m.account[1].body, Polestar.QoL.Buttons.AccountTargetNames() })
  `);
  const [body, candidates] = row;
  assert.deepEqual(candidates, ['Wolf', 'Boar', 'Bear', 'Spider', 'Vulture']);
  assert.match(body, /\/targetexact Wolf/);
  assert.match(body, /\/targetexact \[noexists\] Boar/);
  assert.doesNotMatch(body, /Along Friend/);
  assert.ok((body.match(/\/targetexact/g) || []).length <= 5);
});

test('macro takes one current-step name per goal before extra creatures and then adds secondary goals', () => {
  const [body] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.Engine.GetAlong = function() return { { goals = { { t = 'kill', target = 'Along Enemy', step = 20, index = 1, status = 'active' } } } } end
    q.Engine.AlongGoal = function() return { t = 'kill', target = 'Along Enemy' } end
    q.step({ { t = 'kill', target = 'Wolf', fromNpcs = { { npcName = 'Boar' } } },
      { t = 'talk', npcName = 'Step Friend' } })
    emit(m.account[1].body)
  `);
  assert.ok(body.indexOf('Wolf') < body.indexOf('Step Friend'), body);
  assert.ok(body.indexOf('Step Friend') < body.indexOf('Boar'), body);
  assert.ok(body.indexOf('Boar') < body.indexOf('Along Enemy'), body);
});

test('macro considers hostile and friendly Along the way and While you\'re here targets', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.Engine.GetAlong = function() return { { goals = {
      { t = 'kill', target = 'Along Enemy', step = 20, index = 1, status = 'active' },
      { t = 'talk', npcName = 'Along Friend', step = 20, index = 2, status = 'active' }
    } } } end
    q.Engine.GetWhileHereList = function() return {
      { t = 'kill', target = 'Here Enemy', step = 21, index = 1, status = 'active' },
      { t = 'talk', npcName = 'Here Friend', step = 21, index = 2, status = 'active' }
    } end
    q.Engine.AlongGoal = function(s, g)
      if s == 20 then return q.Engine.GetAlong()[1].goals[g] end
      return q.Engine.GetWhileHereList()[g]
    end
    q.step({ { t = 'talk', npcName = 'Step Friend' } })
    emit({ m.account[1].body, Polestar.QoL.Buttons.AccountTargetNames() })
  `);
  const [body, candidates] = row;
  assert.deepEqual(candidates, ['Step Friend', 'Along Enemy', 'Along Friend', 'Here Enemy', 'Here Friend']);
  const pos = (pat) => {
    const i = body.search(pat);
    assert.ok(i >= 0, `expected ${pat} in:\n${body}`);
    return i;
  };
  assert.ok(pos(/\/targetexact Step Friend/) < pos(/\/tar \[noexists\] Along E/), body);
  assert.ok(pos(/\/tar \[noexists\] Along E/) < pos(/\/tar \[noexists\] Along F/), body);
  assert.ok(pos(/\/tar \[noexists\] Along F/) < pos(/\/tar \[noexists\] Here E/), body);
  assert.ok(pos(/\/tar \[noexists\] Here E/) < pos(/\/tar \[noexists\] Here F/), body);
  assert.ok(Buffer.byteLength(body) <= 255);
});

test('uses account slot only, updates independently of button visibility, and retains last targets', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    m.character[1] = { name = 'PolestarTarget', icon = 1, body = '/say untouched' }
    Polestar.Set('qol.targetButton', false)
    q.step({ { t = 'kill', target = 'Wolf' } })
    local first = m.account[1] and m.account[1].body
    q.step({})
    emit({ first, m.account[1] and m.account[1].body, m.character[1].body, m.creates })
  `);
  assert.match(row[0], /\/targetexact Wolf/);
  assert.equal(row[1], row[0]);
  assert.equal(row[2], '/say untouched');
  assert.equal(row[3], 1);
});

test('defers edits through combat and the open macro editor, then restores managed text', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.step({ { t = 'kill', target = 'Wolf' } })
    local first = m.account[1].body
    q.combat(true)
    q.step({ { t = 'kill', target = 'Boar' } })
    local duringCombat = m.account[1].body
    q.combat(false); stub.runTimers()
    local afterCombat = m.account[1].body
    MacroFrame:Show()
    q.step({ { t = 'kill', target = 'Bear' } })
    local duringEditor = m.account[1].body
    MacroFrame:Hide(); stub.runTimers()
    emit({ first, duringCombat, afterCombat, duringEditor, m.account[1].body })
  `);
  assert.equal(row[1], row[0]);
  assert.match(row[2], /Boar/);
  assert.equal(row[3], row[2]);
  assert.match(row[4], /Bear/);
});

test('with no free account slot it says so once and takes none; a slot freed later gets the macro', () => {
  const [row] = runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], before: MACROS, script: String.raw`
    local q, m = stub.qol, stub.macros
    for i = 1, 120 do m.account[i] = { name = 'Other' .. i, icon = 1, body = '/say kept' } end
    Polestar.Set('qol.targetMacro', true)
    stub.login()
    q.step({ { t = 'kill', target = 'Wolf' } })
    q.step({ { t = 'kill', target = 'Bear' } })
    local function said(word) local n = 0 for _, s in ipairs(stub.messages) do if s:find(word, 1, true) then n = n + 1 end end return n end
    local full = { #m.account, m.creates, said('No free account macro slot') }
    m.account[120] = nil
    stub.fire('UPDATE_MACROS'); stub.runTimers()
    emit({ full, #m.account, m.account[120].name, m.account[120].body, m.account[1].body, said('Made the PolestarTarget macro') })
  ` }).emitted;
  assert.deepEqual(row[0], [120, 0, 1], 'nothing taken, and told once');
  assert.equal(row[1], 120);
  assert.equal(row[2], 'PolestarTarget');
  assert.match(row[3], /Bear/);
  assert.equal(row[4], '/say kept');
  assert.equal(row[5], 1, 'making it is said in chat');
});

test('off by default: no macro is ever made; turned off, the macro is taken away', () => {
  const [row] = runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], before: MACROS, script: String.raw`
    local q, m = stub.qol, stub.macros
    stub.login()
    q.step({ { t = 'kill', target = 'Wolf' } })
    stub.fire('UPDATE_MACROS'); stub.runTimers()
    local off = { #m.account, m.creates }
    Polestar.Set('qol.targetMacro', true)
    stub.runTimers()
    local on = #m.account
    Polestar.Set('qol.targetMacro', false)
    stub.runTimers()
    emit({ off, on, #m.account })
  ` }).emitted;
  assert.deepEqual(row[0], [0, 0]);
  assert.equal(row[1], 1);
  assert.equal(row[2], 0);
});

test('uses the standard icon when the client rejects the compass icon', () => {
  const [row] = runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], before: MACROS, script: String.raw`
    local m = stub.macros
    m.rejectIcon = true
    Polestar.Set('qol.targetMacro', true)
    stub.login()
    emit({ m.account[1].name, m.account[1].icon, m.creates })
  ` }).emitted;
  assert.deepEqual(row, ['PolestarTarget', 134400, 1]);
});

test('creates the macro with the explorer compass icon by default', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    emit({ stub.macros.account[1].name, stub.macros.account[1].icon })
  `);
  assert.deepEqual(row, ['PolestarTarget', 4635196]);
});

test('reuses and restores an edited account macro without redundant writes', () => {
  const [row] = runAddon({ stubs: ['stub_qol.lua'], addons: [FILES], before: MACROS, script: String.raw`
    local q, m = stub.qol, stub.macros
    m.account[1] = { name = 'PolestarTarget', icon = 1, body = '/say old' }
    Polestar.Set('qol.targetMacro', true)
    stub.login()
    q.step({ { t = 'kill', target = 'Wolf' } })
    local first, edits = m.account[1].body, m.edits
    stub.fire('UPDATE_MACROS'); stub.runTimers()
    local redundant = m.edits
    m.account[1].body = '/say changed'
    stub.fire('UPDATE_MACROS'); stub.runTimers()
    emit({ first, edits, redundant, m.edits, m.account[1].body, m.creates })
  ` }).emitted;
  assert.match(row[0], /Wolf/);
  assert.equal(row[1], 1);
  assert.equal(row[2], 1);
  assert.equal(row[3], 2);
  assert.equal(row[4], row[0]);
  assert.equal(row[5], 0);
});

test('arrow goal leads the current step; action macro stays target-only while the bound button remains secure', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.engine.waypoint = { stepIndex = 10, goalIndex = 2 }
    Polestar.Set('qol.markTarget', true)
    q.step({ { t = 'kill', target = 'Wolf' }, { t = 'talk', npcName = 'Guide' } }, 10)
    emit({ m.account[1].body, PolestarTargetButton:GetAttribute('macrotext'),
      PolestarTargetButton:GetAttribute('type'), Polestar.QoL.Buttons.target == PolestarTargetButton })
  `);
  assert.ok(row[0].indexOf('Guide') < row[0].indexOf('Wolf'), row[0]);
  assert.doesNotMatch(row[0], /\/tm|\/ping/);
  assert.match(row[1], /\/tm/);
  assert.equal(row[2], 'macro');
  assert.equal(row[3], true);
});

test('skips unsafe and oversized names while retaining usable fallback lines', () => {
  const [row] = run(String.raw`
    Polestar.Set('qol.targetMacro', true)
    local q, m = stub.qol, stub.macros
    q.step({ { t = 'kill', target = string.rep('L', 240) },
      { t = 'kill', target = 'Unsafe\n/run bad()' }, { t = 'kill', target = 'Wolf' } })
    emit(m.account[1].body)
  `);
  assert.match(row, /\/targetexact Wolf/);
  assert.doesNotMatch(row, /\/run|L{100}/);
  assert.ok(Buffer.byteLength(row) <= 255);
});
