'use strict';
// The skin audit's runs (tools/preview/audit.js) go to a pool of long-lived Lua
// processes (tools/lib/luapool.js) instead of one fresh Lua per look, surface
// and scale, which parsed the whole addon each time. The pool must change
// nothing the audit sees: every run prints exactly what a lone Lua prints for
// it, and a run that cannot be built is reported with the same words. The
// whole audit (looks x surfaces x scales, with Atlas and each tab style, near
// 8,000 runs) starts no more Lua processes than its jobs.

// Counts the Lua processes started, from before the audit (and the pool) load.
const child = require('node:child_process');
const { findLua } = require('../tools/lib/lua');
const LUA = findLua();
let started = 0;
const spawn = child.spawn;
child.spawn = function (cmd, ...rest) {
	if (cmd === LUA) started++;
	return spawn.call(this, cmd, ...rest);
};

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { audit, programOptions, line, LOOKS, SURFACES, SCALES, LAYOUTS } = require('../tools/preview/audit');
const { LuaPool } = require('../tools/lib/luapool');
const { runAddon, parseEmitted } = require('./helpers/lua');
const P = require('../tools/commands/preview');
const fit = require('../tools/preview/fit');

const look = (id) => LOOKS.find((l) => l.id === id);
const surface = (key) => SURFACES.find((s) => s.key === key);

// A run's dumps with each object's creation stamp (seq, what breaks a tie in
// drawing order) as its rank among the dumped objects: the order is what the
// audit reads. A run on a reused process creates the same objects, but may
// number them from another count (some objects it never shows made at another
// moment), which shifts the stamps without changing their order.
const ranked = (stdout) => parseEmitted(stdout).filter((e) => e && e.objects).map((d) => {
	const order = d.objects.map((o) => o.seq).sort((a, b) => a - b);
	return { ...d, objects: d.objects.map((o) => ({ ...o, seq: order.indexOf(o.seq) })) };
});

test("each run on the pool dumps what a lone Lua dumps: Polestar's look, a game look, a skin, the layout, a tab style", { timeout: 5 * 60 * 1000 }, async () => {
	const prelude = P.metricsLua(fit.fontsFor(1.15));
	// A game look, a skin addon and Polestar's own across the guide window, a
	// card that needs a module, a window of its own files, another client stub
	// and the settings; then the layout and a tab style. One worker runs them
	// all in turn: nothing of a run is left for the next.
	const runs = [
		...SCALES.map((scale) => [look('forever'), surface('guide'), scale, null, null]),
		[look('polestar'), surface('card-levelup'), 1, null, null],
		[look('vellum'), surface('hud-timer'), 0.64, null, null],
		[look('classic'), surface('toast-alert'), 1.5, null, null],
		[look('umbra'), surface('settings-theme'), 1, null, null],
		[look('blizzard'), surface('route-choice'), 1, LAYOUTS.atlas, null],
		[look('hearth'), surface('compact'), 1, null, 'strip'],
		[look('forever'), surface('guide'), 1, null, null],
	];
	const pool = new LuaPool({ size: 1 });
	try {
		for (const [l, s, scale, layout, tabStyle] of runs) {
			const opts = programOptions(l, s, prelude, scale, layout, tabStyle);
			const want = ranked(runAddon(opts).stdout);
			assert.equal(want.length, 2, `${l.id} · ${s.key}: dumped at login and after a repaint`);
			assert.deepEqual(ranked((await pool.runAddon(opts)).stdout), want, `${l.id} · ${s.key} at ${scale}${layout ? ` with ${layout.id}` : ''}${tabStyle ? ` (${tabStyle} tabs)` : ''}`);
		}
	} finally {
		pool.close();
		P.cleanupPacks();
	}
});

test('a run that cannot be built is reported with its error, as before', { timeout: 5 * 60 * 1000 }, async () => {
	const broken = (key, more) => ({ key, title: key, family: 'guide', roots: ['PolestarGuideFrame'], script: '', ...more });
	const { findings } = await audit({
		looks: [look('forever')],
		surfaces: [broken('script-error', { script: 'error("Audit probe build")' }), broken('needs', { needs: 'Polestar.UI.NoSuchThing' }), broken('index', { script: 'local t = nil; t.x = 1' })],
		scales: [1],
	});
	assert.deepEqual(findings.map(line), [
		'forever · script-error · shown · PolestarGuideFrame: could not be built: Audit probe build (at 1)',
		'forever · needs · shown · PolestarGuideFrame: could not be built: missing Polestar.UI.NoSuchThing (at 1)',
		"forever · index · shown · PolestarGuideFrame: could not be built: attempt to index local 't' (a nil value) (at 1)",
	]);
});

test('an audit starts no more Lua processes than its jobs, however many runs it has', { timeout: 5 * 60 * 1000 }, async () => {
	const before = started;
	const { findings, runs } = await audit({ looks: [look('forever'), look('lumen')], surfaces: [surface('guide'), surface('toast-rare')], jobs: 2 });
	assert.equal(runs.length, 2 * 2 * SCALES.length);
	assert.deepEqual(findings.map(line), []);
	assert.ok(started - before <= 2, `${started - before} Lua processes for ${runs.length} runs`);
});
