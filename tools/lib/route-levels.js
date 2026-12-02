'use strict';
// The levels the route brings a player to each leveling guide, and the check that every leveling guide's `levels`
// header says them (tests/route-levels.test.js). data/route-levels.json holds, per faction and guide, the level model's
// arrival and exit (tools/route-levels.js refreshes it from a level model run; docs/RELEASING.md, step 3).
//
// Arrival: the earliest race's median level at the guide's first step; exit: the latest race's median level when it
// ends (each race's median over its classes). A header `levels <lo>-<hi>` matches when lo reads the arrival and hi
// the exit as a player would: floor or rounded (57.7 may read 57 or 58, 37.5 may read 37 or 38), hi never below lo.

const fs = require('node:fs');
const path = require('node:path');

const FACTIONS = ['Alliance', 'Horde'];
const EPS = 1e-9;

function median(values) {
	const v = [...values].sort((a, b) => a - b);
	const m = v.length >> 1;
	return v.length % 2 ? v[m] : (v[m - 1] + v[m]) / 2;
}

const round3 = (x) => Math.round(x * 1000) / 1000;

// files: one level model run per faction, in FACTIONS order (each a list of race/class runs whose `rows` name the
// guide `id` with its `start` and `end` level) -> { Alliance: { [guide]: [arrive, exit] }, Horde: { ... } }, guides
// sorted.
function summarize(files) {
	if (files.length !== FACTIONS.length) throw new Error(`one level model run per faction: ${FACTIONS.join(', ')}`);
	const out = {};
	files.forEach((file, i) => {
		const byGuide = new Map();
		for (const run of JSON.parse(fs.readFileSync(file, 'utf8'))) {
			for (const row of run.rows || []) {
				if (row.start == null || row.end == null) continue;
				if (!byGuide.has(row.id)) byGuide.set(row.id, new Map());
				const byRace = byGuide.get(row.id);
				if (!byRace.has(run.race)) byRace.set(run.race, { start: [], end: [] });
				byRace.get(run.race).start.push(row.start);
				byRace.get(run.race).end.push(row.end);
			}
		}
		const routes = {};
		for (const id of [...byGuide.keys()].sort()) {
			const races = [...byGuide.get(id).values()];
			routes[id] = [round3(Math.min(...races.map((r) => median(r.start)))), round3(Math.max(...races.map((r) => median(r.end))))];
		}
		out[FACTIONS[i]] = routes;
	});
	return out;
}

// The header range the route allows: lo in [floor(arrive), round(arrive)], hi in [max(lo, floor(exit)), round(exit)]
// (round(exit) raised to floor(arrive) for a guide the route ends within its first level).
function allowed([arrive, exit]) {
	const lo = Math.floor(arrive + 0.05 + EPS);
	return { lo: [lo, Math.max(lo, Math.round(arrive))], hiFloor: Math.floor(exit + EPS), hiTop: Math.max(lo, Math.round(exit)) };
}

function matches(range, { min, max }) {
	const a = allowed(range);
	return a.lo[0] <= min && min <= a.lo[1] && Math.max(min, a.hiFloor) <= max && max <= a.hiTop;
}

// headers: { [guide]: { category, levels: { [faction]: { min, max } } } } (tests/helpers/guide-levels.js);
// snapshot: data/route-levels.json -> the problems, one line each: a leveling guide whose header differs from the
// route (unless `keep` holds that exact header for it), one the snapshot lacks, a snapshot guide that's gone.
function check(headers, snapshot) {
	const bad = [];
	const kept = new Map(snapshot.keep.map((k) => [`${k.faction} ${k.guide}`, k.levels]));
	for (const f of FACTIONS) {
		const routes = snapshot.routes[f] || {};
		for (const [id, g] of Object.entries(headers).sort(([a], [b]) => a.localeCompare(b))) {
			const h = g.category === 'Leveling' && g.levels[f];
			if (!h) continue;
			const range = routes[id];
			if (!range) {
				bad.push(`${f} ${id}: no route levels in data/route-levels.json (refresh it: docs/RELEASING.md, step 3)`);
				continue;
			}
			const keep = kept.get(`${f} ${id}`);
			if (keep && keep[0] === h.min && keep[1] === h.max) continue;
			if (!matches(range, h)) {
				const a = allowed(range);
				bad.push(`${f} ${id}: header ${h.min}-${h.max}, route ${a.lo[0]}-${a.hiTop} (${range[0].toFixed(1)} -> ${range[1].toFixed(1)})`);
			}
		}
		for (const id of Object.keys(routes)) {
			if (!headers[id] || !headers[id].levels[f]) bad.push(`${f} ${id}: in data/route-levels.json but no ${f} leveling guide has that id`);
		}
	}
	return bad;
}

// Version strings ("0.4.4.2") compared part by part.
function versionAtLeast(v, min) {
	const a = String(v || '0').split('.').map(Number);
	const b = String(min).split('.').map(Number);
	for (let i = 0; i < Math.max(a.length, b.length); i++) {
		const d = (a[i] || 0) - (b[i] || 0);
		if (d) return d > 0;
	}
	return true;
}

const MIN_PEOPLE = 3;
const round2 = (x) => Math.round(x * 100) / 100;

// Where players' recordings start and finish each guide of `routes` ({ faction: { guide: ... } }), from the
// recordings archive `dir` (its session files <time>-<contributor>-<install>-<character>.json, raw/contributors.json's
// cohorts, config.json's `exclude`) and the recordings audit's verdicts (verdict.json: contributors' `status`,
// `established` and `person`). Only established people count; an `exclude` or `suspect` contributor never does. A
// person is every contributor sharing an install, a character, a cohort or the verdicts' person (as rec.py and the
// audit count them). Per character, from sessions of Polestar `since` on: its level, with the XP bar's share, at the
// guide's step 1 and when the guide completes; characters with both. Each person's median, then the median over
// people. -> { faction: { guide: [start, finish, people] } }, guides with MIN_PEOPLE or more. Nothing else of the
// recordings leaves this function.
function recordedLevels(dir, verdicts, routes, since) {
	const readJson = (f, empty) => (fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : empty);
	const exclude = new Set(readJson(path.join(dir, 'config.json'), {}).exclude || []);
	const contributors = readJson(path.join(dir, 'raw', 'contributors.json'), {});
	const verdict = readJson(verdicts, {}).contributors || {};
	const parent = new Map();
	const find = (a) => {
		while (parent.has(a) && parent.get(a) !== a) {
			parent.set(a, parent.get(parent.get(a)) ?? parent.get(a));
			a = parent.get(a);
		}
		return a;
	};
	const union = (a, b) => {
		const [ra, rb] = [find(a), find(b)];
		if (ra !== rb) parent.set(ra < rb ? rb : ra, ra < rb ? ra : rb);
	};
	const counts = (c) => !exclude.has(c) && verdict[c]?.established === true && !['exclude', 'suspect'].includes(verdict[c]?.status);
	const sessions = [];
	for (const file of fs.readdirSync(dir).filter((f) => f.endsWith('.json') && f !== 'config.json').sort()) {
		const parts = file.slice(0, -5).split('-');
		if (parts.length !== 4) continue;
		const [, c, install, char] = parts;
		union(c, `i:${install}`);
		union(c, `h:${char}`);
		if (!counts(c)) continue;
		let s;
		try {
			s = JSON.parse(fs.readFileSync(path.join(dir, file), 'utf8'));
		} catch {
			continue;
		}
		if (!s || !Array.isArray(s.events) || !versionAtLeast(s.versions?.polestar, since)) continue;
		const steps = s.events.filter((e) => e && e.e === 'step' && e.guide && e.lvl > 0);
		if (steps.length) sessions.push({ started: s.started || 0, c, char: s.charId || file, faction: s.char?.faction, steps });
	}
	for (const [c, m] of Object.entries(contributors)) if (m.cohort) union(c, `k:${m.cohort}`);
	for (const [c, v] of Object.entries(verdict)) if (v.person) union(c, v.person);
	sessions.sort((a, b) => a.started - b.started);
	// character -> { person, faction, start: Map(guide -> level), finish: Map(guide -> level) }
	const chars = new Map();
	for (const s of sessions) {
		if (!chars.has(s.char)) chars.set(s.char, { start: new Map(), finish: new Map() });
		const ch = Object.assign(chars.get(s.char), { person: find(s.c), faction: s.faction });
		for (const e of s.steps) {
			const level = e.lvl + (e.xpMax > 0 ? Math.min(Math.max((e.xp || 0) / e.xpMax, 0), 0.999) : 0);
			if (e.step === 1 && !ch.start.has(e.guide)) ch.start.set(e.guide, level);
			if (e.reason === 'complete' && !ch.finish.has(e.guide)) ch.finish.set(e.guide, level);
		}
	}
	// faction -> guide -> person -> [[starts], [finishes]]
	const by = new Map();
	for (const ch of chars.values()) {
		for (const [guide, start] of ch.start) {
			const finish = ch.finish.get(guide);
			if (finish == null || finish < start) continue;
			const key = `${ch.faction} ${guide}`;
			if (!by.has(key)) by.set(key, new Map());
			const people = by.get(key);
			if (!people.has(ch.person)) people.set(ch.person, [[], []]);
			people.get(ch.person)[0].push(start);
			people.get(ch.person)[1].push(finish);
		}
	}
	const out = {};
	for (const f of FACTIONS) {
		out[f] = {};
		for (const guide of Object.keys(routes[f] || {}).sort()) {
			const people = [...(by.get(`${f} ${guide}`) || new Map()).values()];
			if (people.length < MIN_PEOPLE) continue;
			out[f][guide] = [round2(median(people.map((p) => median(p[0])))), round2(median(people.map((p) => median(p[1])))), people.length];
		}
	}
	return out;
}

// The addon's copy of the snapshot (addon/Polestar/Core/RouteLevels.lua, ns.RouteLevels), which the guide menu's
// details say under a leveling guide's levels. Per faction one long string literal, a row per guide (one string
// costs the login next to nothing; a table, or a literal, per guide pushed a German client's subzone names over their
// budget, the strings the login interns growing past a resize): " <guide>=<arrival>,<exit>,<start>,<finish>", the
// model's arrival and exit and, where the snapshot's `recorded` has them (enough established players' recordings),
// their start and finish; how many people is not shipped (the details do not say it). A guide whose header `keep`
// holds against the route has its recorded levels only (",,<start>,<finish>"): there the model is not what players
// see.
function toLua(snapshot) {
	const kept = new Set(snapshot.keep.map((k) => `${k.faction} ${k.guide}`));
	const out = [
		'-- Generated by `node tools/route-levels.js` from data/route-levels.json. Do not edit: rebuild with that command.',
		'-- Where players start and finish each leveling guide of Polestar\'s own, per faction: the level model\'s arrival and',
		'-- exit (tools/lib/route-levels.js) and, with enough players\' recordings, their start and finish; a guide whose',
		'-- header is kept on purpose against the route has its recorded levels only. Read by UI.GuideRouteLine (UI/UI.lua)',
		'-- for the guide menu\'s details.',
		'',
		'local ADDON, ns = ...',
		'local find, match, tonumber = string.find, string.match, tonumber',
		'',
		'local Levels = {',
	];
	const recorded = snapshot.recorded || {};
	for (const f of FACTIONS) {
		const rows = [];
		for (const [id, [a, e]] of Object.entries(snapshot.routes[f] || {}).sort(([x], [y]) => (x < y ? -1 : x > y ? 1 : 0))) {
			const r = (recorded[f] || {})[id];
			const model = kept.has(`${f} ${id}`) ? ',' : `${a},${e}`;
			if (r || model !== ',') rows.push(`${id}=${model}${r ? `,${r[0]},${r[1]}` : ''}`);
		}
		out.push(`\t${f} = [[`, ...rows.map((row) => ` ${row}`), ']],');
	}
	out.push(
		'}',
		'',
		'-- Guide `id`\'s levels for `faction`: the model\'s arrival and exit (nil: its header is kept against the route), the',
		'-- recorded start and finish (nil: too few recordings), or nothing for a guide neither knows.',
		'function Levels.Get(faction, id)',
		'\tlocal list = type(id) == "string" and Levels[faction]',
		'\tlocal at = type(list) == "string" and find(list, " " .. id .. "=", 1, true)',
		'\tif not at then return nil end',
		'\tlocal a, e, s, f = match(list, "^([%d.]*),([%d.]*),?([%d.]*),?([%d.]*)", at + #id + 2)',
		'\treturn tonumber(a), tonumber(e), tonumber(s), tonumber(f)',
		'end',
		'',
		'ns.RouteLevels = Levels',
		'',
	);
	return out.join('\n');
}

module.exports = { FACTIONS, summarize, allowed, matches, check, recordedLevels, toLua };
