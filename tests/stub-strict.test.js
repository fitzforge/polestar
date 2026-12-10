'use strict';
// The test client's strict mode (tests/lua/wow_stub.lua, POLESTAR_STUB_STRICT): addon code that calls a game function
// or widget method with no evidence that Forever has it (tests/lua/wow_api_evidence.lua) is reported, with its file and
// line; "throw" fails the run even through pcall and xpcall. Off, the stub answers as before. tools/wow-api.js writes
// the evidence.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { runAddon } = require('./helpers/lua');

// A one-file addon in a temp folder; -> its folder.
function addon(code) {
	const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'strict-'));
	const own = path.join(dir, 'StrictProbe');
	fs.mkdirSync(own);
	fs.writeFileSync(path.join(own, 'StrictProbe.toc'), '## Interface: 16001\nProbe.lua\n');
	fs.writeFileSync(path.join(own, 'Probe.lua'), code);
	return own;
}

// The probe: a documented function and method, one the stub defines that Forever has no evidence for, a C_
// namespace's, and a method the stub answers with a no-op, two of them through pcall and xpcall.
const PROBE = `
local f = CreateFrame("Frame")
f:SetPoint("CENTER")
local t = GetTime()
pcall(function() StrictProbeGame() end)
C_StrictProbe.Call()
pcall(function() f:StrictProbeMethod() end)
xpcall(function() f:StrictProbeMethod() end, function(e) return e end)
StrictProbeDone = true
`;
const BEFORE = 'function StrictProbeGame() end\nC_StrictProbe = { Call = function() end }';

// The mode goes in this run's own environment (an empty value: off), whatever the process's has: the test never
// changes process.env, which other test files may share.
function run(mode) {
	const dir = addon(PROBE);
	try {
		return runAddon({
			env: { POLESTAR_STUB_STRICT: mode || '', POLESTAR_STUB_STRICT_LOG: '' },
			before: BEFORE,
			addons: [{ name: 'StrictProbe', dir }],
			script: 'emit({ done = StrictProbeDone == true, strict = stub.strict or false, n = #(stub.strictReports or {}), reports = stub.strictReports or false })',
		}).emitted[0];
	} finally {
		fs.rmSync(path.dirname(dir), { recursive: true, force: true });
	}
}

test('strict mode off: the stub answers as before and reports nothing', () => {
	const out = run(null);
	assert.deepEqual(out, { done: true, strict: false, n: 0, reports: false });
});

test('strict "warn": each unevidenced call is reported once with its line; documented ones are not', () => {
	const out = run('warn');
	assert.equal(out.done, true);
	const reports = out.reports.map((r) => r.replace(/ \S*Probe\.lua:/, ' Probe.lua:'));
	assert.deepEqual(reports, ['function StrictProbeGame Probe.lua:5', 'function C_StrictProbe.Call Probe.lua:6', 'method StrictProbeMethod Probe.lua:7']);
});

test('strict "throw": the first unevidenced call fails the run, through pcall', () => {
	assert.throws(() => run('throw'), /strict stub: function StrictProbeGame \S*Probe\.lua:5/);
});
