#!/usr/bin/env node
'use strict';
// The danger-at-the-spot release gate (#1575): every leveling guide's kill/collect/use goals (our guides' and
// Polestar's experimental guides') against the hostile mobs around them and the route's level there, and its grinds'
// camps against the level each grind starts at (#2207; tools/lib/danger.js has the rules), compared with the reviewed
// baseline in data/danger-baseline.json. A flag the baseline lacks fails the gate, so a route rebuild or a guide edit
// that sends players among mobs well above them, elites, a high camp or a grind on mobs 2+ levels over them is caught
// before it ships.
//
//   node tools/danger-gate.js --levels <Alliance.json>,<Horde.json>[,<Alliance-exp.json>,<Horde-exp.json>] [options]
//     --levels FILES       the calibrated level model's output per faction (the release audit's level run on the
//                          release candidate): the route's level at each step comes from it; the experimental
//                          guides' from a run that takes each experimental route choice (its branches name their
//                          `faction`), given after them. Without it they are read at their header's first level
//     --baseline FILE      the reviewed flags (default data/danger-baseline.json)
//     --data DIR           reference data (default data/forever); --guides DIR (default guides)
//     --recordings FILE    a recordings index (the maintainer's local rec index: deaths, objective ticks, abandons):
//                          re-checks signed-off baseline rows (over, target) against live recordings and prints
//                          what players' recordings show at each failing or borderline flag
//     --archive DIR        the recordings archive (the session files): the Recorder's census settles which npcs are a
//                          threat to each side (tools/lib/danger.js, "Who is a threat"), and the npcs it settles
//                          otherwise than the data around the goals are listed. Without it every npc of no side in
//                          the data counts as hostile; the release candidate's gate runs with it
//     --census FILE        pre-aggregated NPC census summary JSON (or a recordings file with a `census` field),
//                          used instead of scanning raw session files with --archive
//     --recheck-kinds CSV  comma-separated flag kinds re-checked in the baseline (default over,target)
//     --strict-baseline    also reject active rechecked baseline rows whose evidence is PENDING or zero-data
//     --out FILE           write every current flag (JSON)
//     --json               print the result as JSON
// Exit 0: no new flag past GATE_MARGIN and no unverified baseline row (borderline ones and baseline rows that no
// longer flag are listed); 1: failing flags. A new flag is reviewed like the baseline's: fixed in the guide (a tip,
// a level hold, a better point) or added to the baseline with its reason and evidence.

const fs = require('node:fs');
const path = require('node:path');
const { parseArgs } = require('./lib/cli');
const { ROOT, DATA } = require('./lib/paths');
const { levelsOf, sweep, compare, censusFromSummary, GATE_MARGIN, CENSUS_MIN, RECHECK_KINDS } = require('./lib/danger');
const { Geo } = require('./lib/planner/geo.js');

const DEATH_R = 60;

function sideOf(guide) {
	if (!guide) return null;
	if (guide.startsWith('forever/alliance/') || guide.endsWith('@Alliance')) return 'A';
	if (guide.startsWith('forever/horde/') || guide.endsWith('@Horde')) return 'H';
	return null;
}

function indexRecordings(rec, geo) {
	if (!rec) return null;
	const toWorld = (map, x, y, f) => {
		const p = geo.toWorld(map, x, y, f === 'e' ? 'e' : 'l');
		return p ? { c: p.c, x: p.wx ?? p[0], y: p.wy ?? p[1] } : null;
	};
	const grid = new Map();
	for (const d of rec.deaths || []) {
		if (d.map == null || d.x == null) continue;
		const p = toWorld(d.map, d.x, d.y, 'l');
		if (!p) continue;
		const k = `${p.c}:${Math.floor(p.x / DEATH_R)}:${Math.floor(p.y / DEATH_R)}`;
		if (!grid.has(k)) grid.set(k, []);
		grid.get(k).push({ d, p });
	}
	return { rec, toWorld, grid };
}

function evidence(recOrIdx, flag, geo) {
	if (!recOrIdx) return null;
	const idx = recOrIdx.grid ? recOrIdx : indexRecordings(recOrIdx, geo);
	const { rec, toWorld, grid } = idx;
	const side = sideOf(flag.guide);
	const at = flag.at ? toWorld(flag.at.map, flag.at.x, flag.at.y, flag.at.f) : null;
	const deaths = [];
	if (at) {
		const cx = Math.floor(at.x / DEATH_R);
		const cy = Math.floor(at.y / DEATH_R);
		for (let i = -1; i <= 1; i++) {
			for (let j = -1; j <= 1; j++) {
				for (const entry of grid.get(`${at.c}:${cx + i}:${cy + j}`) || []) {
					if (side && entry.d.side && entry.d.side !== side) continue;
					if (Math.hypot(entry.p.x - at.x, entry.p.y - at.y) <= DEATH_R) deaths.push(entry.d);
				}
			}
		}
	}
	const ticksMap = rec.ticks || {};
	const abandonsMap = rec.abandons || {};
	const tickKey = flag.quest && flag.oi ? `${flag.quest}.${flag.oi}` : flag.quest ? `${flag.quest}` : null;
	const ticks = tickKey ? ((side && ticksMap[`${side}:${tickKey}`]) || ticksMap[tickKey] || []) : [];
	const lv = ticks.map((t) => t[1]).filter((v) => v != null).sort((a, b) => a - b);
	const p25 = lv.length ? lv[Math.floor((lv.length - 1) * 0.25)] : null;
	const flaggedNames = new Set((flag.mobs || []).map((s) => s.replace(/\s+\d+-\d+.*$/, '')));
	const deathsByMob = new Set(deaths.filter((d) => d.killerName && flaggedNames.has(d.killerName)).map((d) => d.person)).size;
	const abEntry = flag.quest ? ((side && abandonsMap[`${side}:${flag.quest}`]) ?? abandonsMap[flag.quest]) : null;
	const abandons = Array.isArray(abEntry) ? new Set(abEntry.map((a) => a[0])).size : (typeof abEntry === 'number' ? abEntry : 0);
	return {
		deathPeople: new Set(deaths.map((d) => d.person)).size,
		deathsByMob,
		donePeople: new Set(ticks.map((t) => t[0])).size,
		doneMedian: lv.length ? lv[Math.floor(lv.length / 2)] : null,
		doneP25: p25,
		abandons,
	};
}

function main(argv) {
	const { opts, error } = parseArgs(argv, {
		flags: ['--json', '--strict-baseline'],
		options: ['--levels', '--baseline', '--data', '--guides', '--recordings', '--archive', '--census', '--recheck-kinds', '--out'],
	});
	if (opts.help || error || !opts.levels) {
		console.error((error ? error + '\n' : '') + 'usage: node tools/danger-gate.js --levels <Alliance.json>,<Horde.json> [--baseline FILE] [--data DIR] [--guides DIR] [--recordings FILE] [--archive DIR] [--census FILE] [--recheck-kinds CSV] [--strict-baseline] [--out FILE] [--json]');
		return opts.help ? 0 : 2;
	}
	const dataDir = path.resolve(opts.data || DATA);
	const guidesDir = path.resolve(opts.guides || path.join(ROOT, 'guides'));
	const baseline = JSON.parse(fs.readFileSync(path.resolve(opts.baseline || path.join(ROOT, 'data', 'danger-baseline.json')), 'utf8')).flags;
	const rec = opts.recordings ? JSON.parse(fs.readFileSync(path.resolve(opts.recordings), 'utf8')) : null;
	let prebuiltCensus = null;
	if (!opts.archive && opts.census) {
		const raw = JSON.parse(fs.readFileSync(path.resolve(opts.census), 'utf8'));
		prebuiltCensus = censusFromSummary(raw.census || raw);
	}
	const { flags, census } = sweep({
		dataDir,
		guidesDir,
		levels: levelsOf(opts.levels.split(',').map((f) => path.resolve(f))),
		archive: opts.archive ? path.resolve(opts.archive) : null,
		census: prebuiltCensus,
	});
	if (opts.out) fs.writeFileSync(path.resolve(opts.out), JSON.stringify(flags, null, 1) + '\n');
	const geo = new Geo(JSON.parse(fs.readFileSync(path.join(dataDir, 'map-frames.json'), 'utf8')), JSON.parse(fs.readFileSync(path.join(dataDir, 'zones.json'), 'utf8')));
	const recheckKinds = opts.recheckKinds
		? new Set(opts.recheckKinds.split(',').map((s) => s.trim()).filter(Boolean))
		: RECHECK_KINDS;
	const recIdx = indexRecordings(rec, geo);
	const recByKey = recIdx ? new Map(flags.filter((f) => recheckKinds.has(f.kind)).map((f) => [f.key, evidence(recIdx, f, geo)])) : null;
	const result = compare(flags, baseline, recByKey, { recheckKinds, strictBaseline: !!opts.strictBaseline });
	for (const f of [...result.fail, ...result.borderline]) if (!f.recordings) f.recordings = evidence(recIdx, f, geo);
	if (opts.json) {
		console.log(JSON.stringify({ flags: flags.length, baseline: baseline.length, census, ...result }, null, 1));
	} else {
		const line = (f) => `  ${f.guide} step ${f.step} "${f.title}": ${f.goal} ${f.kind} (+${f.margin}) at level ${f.level}${f.levelEnd != null ? ' to ' + f.levelEnd : ''}: ${f.mobs.join(', ')}` +
			(f.mobsChanged ? ` [mobs changed from baseline: ${(f.baselineMobs || []).join(', ')}]` : '') +
			(f.recordings ? ` | recordings: done by ${f.recordings.donePeople} (p25 ${f.recordings.doneP25}, median ${f.recordings.doneMedian}), deaths ${f.recordings.deathPeople} (by-mob ${f.recordings.deathsByMob}), abandons ${f.recordings.abandons}` : '');
		console.log(`danger gate: ${flags.length} flags, ${baseline.length} in the baseline`);
		if (census) {
			const npc = (s) => `${s.name} ${s.level} (${s.side}, ${s.people})`;
			const group = (why) => census.cleared.filter((s) => s.why === why).map(npc).join(', ');
			console.log(`census of ${census.sessions} sessions: npcs around the goals it settles otherwise than the data (side, people)`);
			console.log(`  no threat, met as friendly and never as hostile: ${group('met friendly') || 'none'}`);
			console.log(`  not there, never met though ${CENSUS_MIN}+ people's census ran by their spawns: ${group('never met') || 'none'}`);
			console.log(`  a threat, met as hostile or killing one though the data has them friendly: ${census.added.map(npc).join(', ') || 'none'}`);
		}
		const freshFail = result.fail.filter((f) => !f.unverifiedBaseline);
		if (freshFail.length) console.log(`NEW (${freshFail.length}): fix the guide or review into data/danger-baseline.json\n${freshFail.map(line).join('\n')}`);
		if (result.unverified.length) console.log(`UNVERIFIED BASELINE (${result.unverified.length}): failed recording or evidence check\n${result.unverified.map(line).join('\n')}`);
		if (result.borderline.length) console.log(`borderline, under +${GATE_MARGIN} (${result.borderline.length}): not failing\n${result.borderline.map(line).join('\n')}`);
		if (result.stale.length) console.log(`baseline rows no longer flagged (${result.stale.length}): drop them at the next review\n${result.stale.map((r) => `  ${r.key}`).join('\n')}`);
		console.log(result.fail.length ? 'danger gate: FAIL' : 'danger gate: pass');
	}
	return result.fail.length ? 1 : 0;
}

if (require.main === module) process.exitCode = main(process.argv.slice(2));

module.exports = { main, evidence, indexRecordings, sideOf };
