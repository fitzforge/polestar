#!/usr/bin/env node
'use strict';
// The floor while walking (#4953): judges the steps nav-e2e.rs's floorwalk test writes (POLESTAR_FLOORWALK_OUT).
//
//   node tools/lib/nav/eval/floorwalk.js <report.json> [--legs [--walked <dir>]] [--json <out.json>] [--write-known]
//
// Per walk route of pathing.json: the steps whose tracked floor (Walk.Floor, the client giving no height) lies within
// RIGHT yd of the floor walked on (right), farther (wrong) or is unknown, the searches the arrow asked and whether it
// arrived. --legs also judges each step's arrow leg (the player to the arrow's aim, at the aim's height on the arrow's
// path) on our grid at 2.08 yd as walls.js judges a drawn segment (data/local/nav4): a leg through a wall or onto
// another floor with no stair, door, lift or fall is bad; with --walked (the walked ground, PRIVATE: walls.js
// openingOf) a wall within 3 yd of a door players use is that door, counted in doorLegs, not bad. --write-known writes the counts as
// tools/lib/nav/eval/floorwalk-known.json, the floors the test holds every route to (lower it only when a walk got
// better). The rule for right is the test's (floorwalk_counts).

const fs = require('node:fs');
const path = require('node:path');
const { ROOT } = require('../../paths');

const RIGHT = 4; // yd: Nav/Walk.lua's RISE
const KNOWN = path.join(__dirname, 'floorwalk-known.json');
const GRID = path.join(ROOT, 'data', 'local', 'nav4');

function counts(steps) {
	const out = { steps: steps.length, right: 0, wrong: 0, unknown: 0 };
	for (const s of steps) {
		if (typeof s.fz !== 'number' || typeof s.z !== 'number') out.unknown++;
		else if (Math.abs(s.fz - s.z) <= RIGHT) out.right++;
		else out.wrong++;
	}
	return out;
}

function legs(c, steps, walked = null) {
	const { onGrid, openingOf } = require('./walls');
	const opening = openingOf(walked, c);
	const out = { legs: 0, bad: 0, model: 0, door: 0, firstAt: null };
	for (const s of steps) {
		if (typeof s.ax !== 'number' || typeof s.az !== 'number' || typeof s.z !== 'number' || Math.hypot(s.ax - s.x, s.ay - s.y) < 1) continue;
		const a = [s.x, s.y, s.z];
		const b = [s.ax, s.ay, s.az];
		const t = onGrid(GRID, c, a, b, opening);
		out.legs++;
		if (t.opened) out.door++;
		if (t.walls) {
			out.bad++;
			if (!out.firstAt) out.firstAt = t.at;
		}
		if (t.modelWalls) out.model++;
	}
	return out;
}

function judge(report, { withLegs = false, walked = null } = {}) {
	const routes = {};
	const total = { routes: 0, steps: 0, right: 0, wrong: 0, unknown: 0, allRight: 0, arrived: 0, searches: 0, legs: withLegs ? 0 : null, badLegs: withLegs ? 0 : null, doorLegs: withLegs && walked ? 0 : null };
	for (const [id, r] of Object.entries(report)) {
		total.routes++;
		if (r.line === false) {
			routes[id] = { line: false };
			continue;
		}
		const c = counts(r.steps);
		const row = { line: true, ...c, arrived: r.final === 'arrived', searches: r.finds };
		if (withLegs) Object.assign(row, legs(r.c, r.steps, walked));
		routes[id] = row;
		for (const k of ['steps', 'right', 'wrong', 'unknown']) total[k] += c[k];
		if (!c.wrong && !c.unknown) total.allRight++;
		if (row.arrived) total.arrived++;
		total.searches += r.finds;
		if (withLegs) {
			total.legs += row.legs;
			total.badLegs += row.bad;
			if (walked) total.doorLegs += row.door;
		}
	}
	return { total, routes };
}

function main(argv) {
	const file = argv.find((a) => !a.startsWith('--') && !['--json', '--walked'].includes(argv[argv.indexOf(a) - 1]));
	if (!file) {
		console.error('usage: node tools/lib/nav/eval/floorwalk.js <report.json> [--legs [--walked <dir>]] [--json <out.json>] [--write-known]');
		return 2;
	}
	const w = argv.indexOf('--walked');
	const walked = w >= 0 ? require('../walked').openWalked(path.resolve(argv[w + 1])) : null;
	if (w >= 0 && !walked) throw new Error(`floorwalk: no walked ground at ${argv[w + 1]}`);
	const res = judge(JSON.parse(fs.readFileSync(file, 'utf8')), { withLegs: argv.includes('--legs'), walked });
	for (const [id, r] of Object.entries(res.routes)) {
		console.log(r.line ? `${id}: ${r.right}/${r.steps} right, ${r.wrong} wrong, ${r.unknown} unknown; ${r.searches} searches${r.arrived ? ', arrived' : ''}${r.legs === undefined ? '' : `; arrow legs ${r.bad}/${r.legs} through a wall${r.firstAt ? ` (first at ${r.firstAt.join(',')})` : ''}`}` : `${id}: no line`);
	}
	const t = res.total;
	console.log(`floor while walking: ${t.right}/${t.steps} steps on the right floor, ${t.wrong} wrong, ${t.unknown} unknown; ${t.allRight}/${t.routes} walks right throughout, ${t.arrived} arrived, ${t.searches} searches${t.legs === null ? '' : `; arrow legs through a wall ${t.badLegs}/${t.legs}`}${t.doorLegs === null ? '' : ` (${t.doorLegs} more through a recorded door)`}`);
	const j = argv.indexOf('--json');
	if (j >= 0) fs.writeFileSync(argv[j + 1], JSON.stringify(res, null, 1) + '\n');
	if (argv.includes('--write-known')) {
		const known = { note: ['The floor while walking each walk route of pathing.json may not get worse than this (nav-e2e.rs floorwalk; written by floorwalk.js --write-known): right, wrong as floorwalk.js counts them; arrived; line false where the engine finds no line.'], routes: {} };
		for (const [id, r] of Object.entries(res.routes)) known.routes[id] = r.line ? { right: r.right, wrong: r.wrong, arrived: r.arrived } : { line: false };
		fs.writeFileSync(KNOWN, JSON.stringify(known, null, '\t') + '\n');
		console.log(`wrote ${path.relative(ROOT, KNOWN)}`);
	}
	return 0;
}

if (require.main === module) process.exitCode = main(process.argv.slice(2));

module.exports = { judge, counts, RIGHT };
