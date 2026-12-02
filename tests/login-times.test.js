'use strict';
// What a login cost Polestar (addon/Polestar/Core/Perf.lua's login times, taken by
// Core/Init.lua every session): Polestar's files, the setup and login stages
// with their slowest callbacks by file and line, the addons it loaded, and
// the first 10 s in the world; /polestar perf login shows it to copy and
// /polestar report carries it when the login was slow. The harness's debugprofilestop follows the
// stub's game time, so here it reads os.clock, as the client's reads real
// time; the stub's frames are 50 ms of game time each.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('login times: files, setup, login, a load and the first 10 s in the world; the command shows them, the report when slow', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		before: 'debugprofilestop = function() return os.clock() * 1000 end',
		addons: ['Polestar'],
		script: `
local LT = Polestar.LoginTimes
-- a slow login callback: it leads the login stage's slowest, by its file and line
Polestar.OnLogin(function() local t = os.clock() while os.clock() - t < 0.03 do end end)
stub.login()
assert(Polestar.Data.Pack("Polestar_FreeMode"))
local watching = LT.Lines()
stub.advance(11)
local copied
Polestar.On("SHOW_COPY", function(_, text) copied = text end)
Polestar.RunCommand("perf login")
local function report() return table.concat(Polestar.UI.Report.Details().lines, "\\n") end
local quick = report()
-- over a lower bar, this login is a slow one
LT.SLOW_MS = 20
emit({ watching = watching[#watching], lines = LT.Lines(), copied = copied, quick = quick, slow = report() })`,
	}).emitted;
	const text = out.lines.join('\n');
	assert.match(out.lines[0], /^Login: Polestar's files \d+ ms [+-]\d+\.\d MB · setup \d+ ms · login \d+ ms · in the world \d+ ms after the first file$/);
	assert.match(out.lines[1], /^ {2}slowest login: \S+:\d+ [2-9]\d ms/, 'the 30 ms callback leads the login stage');
	assert.match(text, /\n {2}loaded (.* )?Polestar_FreeMode \d+ ms [+-]\d+\.\d MB/);
	assert.match(text, /\n {2}first 10 s in the world: \d+ frames, slowest 50 ms at \d+\.\d s, 0 over 50 ms, 0 over 100 ms · Lua \d+\.\d MB -> \d+\.\d MB$/);
	assert.match(out.watching, /\(still watching\)$/);
	assert.ok(out.copied.endsWith(`login times\n${text}`), 'the command shows the lines to copy');
	assert.doesNotMatch(out.quick, /Login: /, 'a quick login stays out of /polestar report');
	assert.match(out.slow, /\nLogin: Polestar's files [^\n]*\n {2}slowest login: /, '/polestar report carries a slow one');
});

// The copy window (UI/Copy.lua) with lines that wrap: its box is as tall as
// the wrapped text and scrolls in a well of at most 300 px, so the window
// never runs past its edge; one line keeps its one-line box.
test('the copy window: wrapped lines make the box taller, a long text scrolls in its well, one line stays one row', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local long = string.rep("A line long enough to wrap twice or more in the copy window's box, as the login times' are. ", 3)
local function show(text)
	Polestar.UI.ShowCopy("Test", text)
	local F = PolestarCopy
	return { box = F.Box:GetHeight(), win = F:GetHeight(), text = F.Box:GetText() }
end
emit({ two = show("one\\ntwo"), wrapped = show("one\\n" .. long), many = show(string.rep(long .. "\\n", 12) .. "end"), link = show("https://example.org") })`,
	}).emitted;
	assert.ok(out.wrapped.box > out.two.box, `a wrapped line makes the box taller (${out.wrapped.box} > ${out.two.box})`);
	assert.ok(out.many.box > 300, `the long text's box holds all of it (${out.many.box})`);
	assert.ok(out.many.win < 300 + 160, `the window stays within its scrolled well (${out.many.win})`);
	assert.equal(out.link.box, 30, 'one line: the one-row box');
	assert.equal(out.link.text, 'https://example.org');
});
