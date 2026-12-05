'use strict';
// Install's pick pages, Helpers tiles and a later character's showing
// (addon/Polestar/UI/Welcome.lua), against the real addon (with QoL) and
// the fakes of tests/lua.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const run = (script, saved) => runAddon({
	stubs: ['stub_world.lua'],
	addons: ['Polestar'],
	saved: saved && { Polestar: saved },
	login: true,
	script,
}).emitted[0];

test('a Targeting number key writes its answer and turns the page a beat later; Use the usual for the rest writes nothing', () => {
	const out = run(`local Wel = Polestar.UI.Welcome
Wel.Show("targeting")
stub.advance(0.5)
local F = Wel.frame
local r = { rest = F.Rest:IsShown(), next = F.Next:IsShown(), stop = F.Step:GetText() }
F:GetScript("OnKeyDown")(F, "3")
r.button, r.at = Polestar.Get("qol.targetButton"), Wel.Page()
stub.advance(0.5)
r.after = Wel.Page()
-- From the first page, Use the usual for the rest goes to the last one and stores nothing.
Wel.Show("welcome")
stub.advance(0.5)
local before = Polestar.GetStored("behavior.autoAccept")
F.Rest:Click()
stub.advance(0.5)
r.rested, r.stored = Wel.Page(), Polestar.GetStored("behavior.autoAccept") == before
r.finish = F.Start:IsShown() or F.Finish:IsShown()
emit(r)`);
	assert.equal(out.rest, true, 'a pick page offers the usual');
	assert.equal(out.next, false, 'and no Continue');
	assert.equal(out.stop, 'Targeting');
	assert.equal(out.button, false, 'Just a key turns the button off');
	assert.equal(out.at, 'targeting', 'the page waits a beat');
	assert.equal(out.after, 'helpers');
	assert.equal(out.rested, 'finish');
	assert.equal(out.stored, true);
	assert.equal(out.finish, true);
});

test('a Helpers tile switches every setting it stands for, and the count follows on Continue and the last page', () => {
	const out = run(`local Wel = Polestar.UI.Welcome
Wel.Show("helpers")
stub.advance(0.5)
local F = Wel.frame
local tile
for _, t in ipairs(F.Tiles) do if t.psHelper.keys[1] == "qol.skipGossip" then tile = t end end
local r = { label = F.Next.Label:GetText(), on = tile.psOn }
tile:Click()
r.skip, r.step, r.off = Polestar.Get("qol.skipGossip"), Polestar.Get("qol.stepGossip"), tile.psOn
r.label2 = F.Next.Label:GetText()
Wel.Show("finish")
stub.advance(0.5)
for _, row in ipairs(F.pages.finish.Body.Rows) do
	if row:IsShown() then r[row.Label:GetText()] = row.Value:GetText() end
end
emit(r)`);
	assert.equal(out.on, true);
	assert.equal(out.skip, false);
	assert.equal(out.step, false, 'both chat settings go off together');
	assert.equal(out.off, false);
	const n = Number(out.label.match(/\d+/)[0]);
	assert.equal(out.label, `Continue with ${n} on`);
	assert.equal(out.label2, `Continue with ${n - 1} on`);
	assert.match(out.Helpers, new RegExp(`^${n - 1} of \\d+ on$`));
	assert.equal(out.Targeting, 'A list of names');
	assert.equal(out['How you play'], 'Your own mix', 'one chore off matches no play style');
});

test('a later character opens on the last page alone with welcome back; Change opens that page with every page', () => {
	const out = run(`stub.advance(10)
local Wel = Polestar.UI.Welcome
local F = Wel.frame
local key, at, n = Wel.Page()
local body = F.pages.finish.Body
local r = { shown = F:IsShown(), key = key, step = at .. " of " .. n, head = body.Head:GetText(), back = F.Back:IsShown() }
for _, row in ipairs(body.Rows) do
	if row.Label:GetText() == "Helpers" then row.Change:Click() end
end
stub.advance(0.5)
key, at, n = Wel.Page()
r.changed, r.count = key, n
emit(r)`, 'PolestarDB = { schema = 1, settings = {}, welcomeSeen = 1 }\nPolestarCharDB = { schema = 1, welcomeSeen = 0 }');
	assert.equal(out.shown, true);
	assert.equal(out.key, 'finish');
	assert.equal(out.step, '1 of 1');
	assert.match(out.head, /^Welcome back\. .+ plays like your other characters\.$/);
	assert.equal(out.back, false, 'no Back on the only page');
	assert.equal(out.changed, 'helpers');
	assert.equal(out.count, 5, 'Change brings every page back');
});
