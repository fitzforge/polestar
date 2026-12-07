#!/usr/bin/env node
'use strict';
// Refreshes data/route-levels.json, the levels the route brings a player to each leveling guide, from a level model
// run on the release candidate (tools/lib/route-levels.js; tests/route-levels.test.js checks every leveling guide's
// `levels` header against it), its `recorded` levels, where players' recordings start and finish each guide, from
// the recordings archive (maintainer-only input), and the addon's copy, addon/Polestar/Core/RouteLevels.lua (the
// guide menu's line on where players start and finish a guide). Keeps the file's `_about` and its `keep` rows, and
// what no option refreshes.
//
//   node tools/route-levels.js [--levels <Alliance.json>,<Horde.json>] [--archive DIR --verdicts FILE [--since V]]
//                              [--out FILE] [--lua FILE]
//     --levels FILES   the calibrated level model's output per faction (the same runs the danger gate reads)
//     --archive DIR    the recordings archive (the session files), with --verdicts the recordings audit's
//                      verdict.json: the recorded levels, from Polestar `--since` on (default: the file's
//                      `recordedSince`)
//     --out FILE       the snapshot to rewrite (default data/route-levels.json)
//     --lua FILE       the addon's copy to write (default addon/Polestar/Core/RouteLevels.lua)
// With neither --levels nor --archive it writes the addon's copy alone (after a hand edit: a `keep` row). Prints
// every guide whose arrival, exit, recorded start or finish moved by half a level or more.

const fs = require('node:fs');
const path = require('node:path');
const { parseArgs } = require('./lib/cli');
const { ROOT } = require('./lib/paths');
const { FACTIONS, summarize, recordedLevels, toLua } = require('./lib/route-levels');

const USAGE = 'usage: node tools/route-levels.js [--levels <Alliance.json>,<Horde.json>] [--archive DIR --verdicts FILE [--since V]] [--out FILE] [--lua FILE]';

// Prints what moved between two { faction: { guide: [a, b, ...] } } tables.
function moves(what, old, now) {
	for (const f of FACTIONS) {
		for (const [id, [a, e]] of Object.entries(now[f] || {})) {
			const was = (old[f] || {})[id];
			if (!was) console.log(`${what} ${f} ${id}: new, ${a} -> ${e}`);
			else if (Math.abs(was[0] - a) >= 0.5 || Math.abs(was[1] - e) >= 0.5) console.log(`${what} ${f} ${id}: ${was[0]} -> ${was[1]} is now ${a} -> ${e}`);
		}
		for (const id of Object.keys(old[f] || {})) if (!(now[f] || {})[id]) console.log(`${what} ${f} ${id}: gone`);
	}
}

function main(argv) {
	const { opts, error } = parseArgs(argv, { options: ['--levels', '--archive', '--verdicts', '--since', '--out', '--lua'] });
	if (opts.help || error || (opts.archive && !opts.verdicts)) {
		console.error((error ? error + '\n' : opts.archive && !opts.verdicts ? '--archive needs --verdicts\n' : '') + USAGE);
		return opts.help ? 0 : 2;
	}
	const out = path.resolve(opts.out || path.join(ROOT, 'data', 'route-levels.json'));
	const lua = path.resolve(opts.lua || path.join(ROOT, 'addon', 'Polestar', 'Core', 'RouteLevels.lua'));
	const old = JSON.parse(fs.readFileSync(out, 'utf8'));
	if (!opts.levels && !opts.archive) {
		fs.writeFileSync(lua, toLua(old));
		console.log(`route levels: ${path.relative(ROOT, lua)} written from ${path.relative(ROOT, out)}`);
		return 0;
	}
	const next = { ...old };
	if (opts.levels) {
		next.routes = summarize(opts.levels.split(',').map((f) => path.resolve(f)));
		moves('model', old.routes, next.routes);
	}
	if (opts.archive) {
		next.recordedSince = opts.since || old.recordedSince;
		if (!next.recordedSince) {
			console.error(`--since: ${path.relative(ROOT, out)} has no recordedSince\n${USAGE}`);
			return 2;
		}
		next.recorded = recordedLevels(path.resolve(opts.archive), path.resolve(opts.verdicts), next.routes, next.recordedSince);
		moves('recorded', old.recorded || {}, next.recorded);
	}
	// Tab-indented like the other data files, each [arrival, exit] (kept [min, max], recorded [start, finish,
	// people]) on its guide's line.
	const text = JSON.stringify(next, null, '\t').replace(/\[\n\t+([\d.]+),\n\t+([\d.]+)(?:,\n\t+(\d+))?\n\t+\]/g, (_, a, b, n) => `[${a}, ${b}${n ? `, ${n}` : ''}]`) + '\n';
	fs.writeFileSync(out, text);
	fs.writeFileSync(lua, toLua(next));
	const count = (t) => FACTIONS.map((f) => `${Object.keys(t[f] || {}).length} ${f}`).join(', ');
	console.log(`route levels: ${count(next.routes)} guides, recorded ${count(next.recorded || {})}, written to ${path.relative(ROOT, out)} and ${path.relative(ROOT, lua)}`);
	return 0;
}

if (require.main === module) process.exitCode = main(process.argv.slice(2));

module.exports = { main };
