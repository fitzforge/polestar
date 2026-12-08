'use strict';

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('Codex battlemasters feed faction-safe Nearby services, aliases, and menu order', () => {
	const [result] = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		before: 'stub.maps.useWorld(); stub.maps.place(0, 0); stub.world.faction = "Alliance"',
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Lookup/Codex.lua'] }],
		script: `
local C, Near = Polestar.Codex, Polestar.Nav.nearby
C.Register("meta", { sources = {} })
C.Register("npc", "\\n" .. [[
7\t\tVendor
101\t\tHorde Battlemaster
102\t\tNear Ally Battlemaster
103\t\tFar Ally Battlemaster]], "\\n" .. [[
7\t20;20;A;;;vendor;;9000,l,700,500
101\t60;60;H;;;battlemaster;;9000,l,510,500
102\t60;60;A;;;battlemaster;;9000,l,550,500
103\t60;60;A;;;battlemaster;;9000,l,620,500]], 7, 103)
C.Register("role", "\\n" .. [[
vendor\t\t7
battlemaster\t\t101,102,103]])

local ally, allyReason = Near.Find("battlemaster")
local bg = Near.Find("bg")
local battleground = Near.Find("battleground")
local battlemasters = Near.Find("battlemasters")

local goOk = Near.Go("bg")
local goTarget = Polestar.Nav.GetTarget()

Near.Command("battleground")
local cmdTarget = Polestar.Nav.GetTarget()

Near.Command("")
local usage = stub.messages[#stub.messages]

local menuKeys, buttonLabel = {}, nil
for _, item in ipairs(Near.MenuItems()) do
	menuKeys[#menuKeys + 1] = item.separator and "-" or item.key
	if item.key == "battlemaster" then buttonLabel = item.label end
end

-- Place a Horde player right beside the Alliance battlemaster (55, 50):
-- the Horde battlemaster at (51, 50) must still be chosen, never the Alliance one.
stub.world.faction = "Horde"
stub.maps.place(0, -100)
Polestar.Fire("NAMES_LOADED")
local horde, hordeReason = Near.Find("battlemaster")

emit({
	ally = ally and ally.id,
	allyReason = allyReason,
	bg = bg and bg.id,
	battleground = battleground and battleground.id,
	battlemasters = battlemasters and battlemasters.id,
	goOk = goOk,
	goX = goTarget and goTarget.x,
	cmdX = cmdTarget and cmdTarget.x,
	usage = usage,
	menuKeys = menuKeys,
	buttonLabel = buttonLabel,
	horde = horde and horde.id,
	hordeReason = hordeReason,
})`,
	}).emitted;

	assert.equal(result.ally, 102, 'Alliance picks nearest friendly battlemaster, never closer Horde one');
	assert.equal(result.bg, 102, 'alias bg resolves to battlemaster');
	assert.equal(result.battleground, 102, 'alias battleground resolves to battlemaster');
	assert.equal(result.battlemasters, 102, 'alias battlemasters resolves to battlemaster');
	assert.equal(result.goOk, true);
	assert.equal(result.goX, 55);
	assert.equal(result.cmdX, 55);
	assert.match(result.usage, /\| stable \| transmog \| riding \| battlemaster$/);
	assert.equal(result.buttonLabel, 'Battlemaster');
	const stableIdx = result.menuKeys.indexOf('stable');
	const bmIdx = result.menuKeys.indexOf('battlemaster');
	const transmogIdx = result.menuKeys.indexOf('transmogrifier');
	assert.ok(stableIdx >= 0, 'stable is in MenuItems');
	assert.equal(bmIdx, stableIdx + 1, 'battlemaster is right after stable in MenuItems');
	assert.equal(transmogIdx, bmIdx + 1, 'battlemaster is right before transmogrifier in MenuItems');
	assert.equal(result.horde, 101, 'Horde picks Horde battlemaster, never closer Alliance one');
});

test('registered /polestar help text for near mentions battlemaster', () => {
	const [helpLine] = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml'] }],
		script: `
stub.messages = {}
Polestar.RunCommand("help")
local nearHelp
for _, msg in ipairs(stub.messages) do
	if msg:find("/polestar near ", 1, true) then
		nearHelp = msg
		break
	end
end
emit(nearHelp or "")`,
	}).emitted;

	assert.match(helpLine, /\/polestar near\s+.*stable master or battlemaster/);
});
