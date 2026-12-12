'use strict';
// Danger at the spot (#1575): for every located kill/collect/use/interact/complete goal of the leveling guides
// (forever/alliance, forever/horde, and Polestar's experimental guides in experimental/guides), the hostile mobs
// around it against the level the route expects there; and for every grind (a `level` goal the route reaches by
// grinding, #2207), its camp against the level the grind starts at. Steps only a group follows (`when group`, #2816)
// are left out: a solo player never sees them.
//
//   levelsOf(files) -> Map(guide id -> { start, q: Map(quest -> level after its turn-in) })
//     files: the calibrated level model's output for each faction (the release audit's level run: an array of race x class
//     branches, each { rows: [{ id, start, tq: [[quest, level], ...] }] }); levels are the mean over the branches. The
//     experimental guides' levels come from a run of the model that takes each experimental route choice (its branches
//     name their `faction`; a guide for both sides then has each side's levels as `<id>@<faction>`).
//   sweep({ dataDir, guidesDir, levels, guides?, archive?, census? }) -> { flags: [{ key, guide, step, title, goal,
//     quest, oi, kind, level, levelEnd (grind), margin, mobs: [...] }], census: null | { sessions, cleared: [...], added: [...] } }
//   compare(flags, baseline, recordingsByKey?, opts?) -> { fail: [flag], borderline: [flag], stale: [row], unverified: [flag] }
//   mobTopOf(flag) -> highest mob level named in flag.mobs, or null
//   overVerified(flag, rec) -> whether live recordings clear a signed-off baseline row
//   baselineEvidenceOk(row, recheckKinds?) -> whether a baseline row's static evidence is allowed (no PENDING / zero-data)
//   flagGoal({ goal, level, near, npcs, group, side }) -> [{ kind, margin, mobs }]   the rules, for one goal (side: A or H)
//   flagGrind({ goal, start, end, near, npcs }) -> [{ kind, margin, mobs }]   the grind rule, for one `level` goal
//   threatTo(npc, side, census?) -> whether the npc attacks the side's players (below, "Who is a threat")
//   readCensus(dir, { world, targets }) -> census   players' recordings: who met each npc and as what, who died to it,
//     and how many people's census ran within R yd of each target's spawns (targets: Map(npc -> [{ c, x, y }]))
//   censusFromSummary(summary) -> census   build the same census shape from a pre-aggregated NPC counts summary
//
// The level at a goal is the route's (the level model's level after the last turn-in before the step, raised by the
// guide's own `level` goals), not the guide's title range. The rules (each flag's margin is how far past its
// threshold it is):
//   target  required non-elite solo quest targets whose minimum mob level is 2+ above the player's integer level
//           (`min >= floor(level) + 2`, rares and elites apart; optional and group goals apart)
//   over    other mobs more than 3 levels over within R yd (two spawns or more)
//   elite   an elite within R yd at most 2 levels under the player or higher, on a goal not marked group
//   rare    a rare within RARE_R yd more than 2 levels over
//   pack    6 or more spawns within R yd 2 or more levels over
//   mixed   #1695's pattern: an item several mobs drop, some at the player's level and some more than 3 over, on a
//           goal that tours spots: the arrow can send the player to the high ones
//   grind   #2207's pattern: a `level` goal over the route's level at the step's start (the route grinds there) whose
//           camp's common mobs stand 2 or more levels over the player's level then (a level-46 character on 48s,
//           whatever share of 46 it has). The camp is the goal's `grind` mob, else the spawn-weighted middle level of
//           the mobs with two spawns or more within R yd of its points (elites and rares apart: the rules above flag
//           those). The margin is the grind's length weighted by how far over the camp is: each share of a level
//           ground with the camp 2 over counts once, 3 over twice, and so on (a top-up of a few hundredths of a level,
//           where the level model falls just short of the goal, stays borderline)
// A flag is identified by guide, goal and kind (`key`), never by the step's number, so steps moving around keep their
// baseline rows. compare() fails on a key the baseline lacks when its margin is GATE_MARGIN or more; one closer to its
// threshold is reported as borderline (a level model's tenth of a level must not flip the gate).
//
// Who is a threat: npcs.json's `faction` is the side an npc serves. It is null for a hostile mob, but also for an
// NPC friendly to both sides that sells nothing (the quest data's "friendly to both" is dropped then, and it is wrong
// for some hostile mobs, Stitches among them), for Forever's new NPCs whose side no source gives, and for templates
// the quest data places where the game shows none (Season of Discovery leftovers, event spawns). Without players'
// recordings every npc of no side counts as hostile. With the recordings archive (`archive`: the Recorder's unit
// census, every npc a player saw with its reaction to that player, and what killed them), a template is
//   - a threat to a side when one of its players met it as hostile or died to it, whatever the data says;
//   - none when the side's players met it as friendly (some may see it neutral: reputation) and never as hostile;
//   - none when nobody ever met it or died to it though CENSUS_MIN people's census ran within R yd of its spawns:
//     players don't meet it there (rares apart: they are seldom up);
//   - else as the data says: one met only as neutral still counts (players fight neutral mobs, and quest targets
//     such as the Dalaran traitors are neutral until attacked).

const fs = require('node:fs');
const path = require('node:path');
const { compileSources } = require('./dsl/project');
const { loadData } = require('./dsl/data');
const { Geo } = require('./planner/geo.js');

const R = 40;
const RARE_R = 80;
const CELL = 50;
const GATE_MARGIN = 0.5;
// People whose census ran around a template's spawns before "nobody met it" says players don't meet it there: about
// two passers in three log a hostile mob that stands there (the census around the gate's flags, 2026-11), so fifteen
// all missing one is chance (1 in 10^7) or a mob seldom there.
const CENSUS_MIN = 15;
const OVER_MIN_PEOPLE = 10;
const OVER_MAX_DEATH_RATE = 0.05;
const RECHECK_KINDS = new Set(['over', 'target']);
const NO_DATA_EVIDENCE = /\b(no objective ticks|done by 0)\b|^PENDING\b/i;
const CENSUS_CLEARED = /\b(met friendly|never met)\b/i;
const KINDS = ['target', 'over', 'elite', 'rare', 'pack', 'mixed', 'grind'];
const WORK = new Set(['kill', 'collect', 'use', 'interact', 'complete']);

const top = (n) => n.levelMax || n.level;
const isRare = (n) => n.rank === 2 || n.rank === 4;
const isElite = (n) => n.rank === 1 || n.rank === 3;
// Templates whose level spans more than 5 (critters such as Cat 7-30 or Hawk 20-30, summoned pets) or sits at the
// game's boss sentinel (63+, 9999) say nothing about the mobs a player meets: never counted.
const counts = (n) => !!n && !!n.level && top(n) - n.level <= 5 && n.level < 63;
// A goal's own mob is a fight unless it serves the side (a kill objective on a friendly leader is a talk).
const hostileTo = (n, side) => !(n.faction && n.faction.includes(side));

// Whether n attacks the side's players (A or H): the census first, else the data (header, "Who is a threat").
function threatTo(n, side, census = null) {
	const met = census && census.met.get(n.id);
	const died = census && census.died.get(n.id);
	if ((met && met[side].hostile.size) || (died && died[side].size)) return true;
	if (met && met[side].friendly.size) return false;
	if (census && !met && !died && !isRare(n) && (census.near.get(n.id) || 0) >= CENSUS_MIN) return false;
	return hostileTo(n, side);
}

// The Recorder's census in a recordings archive (its session files; config.json's `exclude` contributors left out):
// every `unit` and `rare` sighting (the npc, its reaction to the player, where the player stood), every kill out in
// the world (a meeting too, of no known reaction) and every death with its killer. Only sightings on the ground
// count toward the people whose census ran by a spawn (one seen from a flight saw from high above). A person is a
// voter as the data build counts them (rust/crates/forge-data/src/recordings.rs): the session's cohort, else its
// contributor. world(map, x, y) -> { c, x, y } in yards, or null.
const REACT = new Set(['hostile', 'friendly']);
const meet = (met, npc) => {
	if (!met.has(npc)) met.set(npc, { A: { hostile: new Set(), friendly: new Set() }, H: { hostile: new Set(), friendly: new Set() } });
	return met.get(npc);
};
function readCensus(dir, { world, targets }) {
	const config = path.join(dir, 'config.json');
	const exclude = new Set((fs.existsSync(config) && JSON.parse(fs.readFileSync(config, 'utf8')).exclude) || []);
	const key = (c, cx, cy) => (c * 8192 + cx + 4096) * 8192 + cy + 4096;
	const points = new Map();
	for (const [id, pts] of targets) {
		for (const w of pts) {
			const k = key(w.c, Math.floor(w.x / R), Math.floor(w.y / R));
			if (!points.has(k)) points.set(k, []);
			points.get(k).push({ id, w });
		}
	}
	const met = new Map();
	const died = new Map();
	const near = new Map();
	let sessions = 0;
	for (const file of fs.readdirSync(dir).filter((f) => f.endsWith('.json') && f !== 'config.json' && !f.startsWith('.')).sort()) {
		let s;
		try {
			s = JSON.parse(fs.readFileSync(path.join(dir, file), 'utf8'));
		} catch {
			continue;
		}
		const side = s && s.char && { Alliance: 'A', Horde: 'H' }[s.char.faction];
		const contributor = (s && s.contributor) || 'local';
		if (!side || !Array.isArray(s.events) || exclude.has(contributor)) continue;
		const who = /^[0-9a-f]{16}$/.test(s.cohort || '') ? `cohort:${s.cohort}` : contributor;
		sessions++;
		let aloft = false;
		for (const e of s.events) {
			if (!e) continue;
			if (e.e === 'taxi' || e.e === 'land') aloft = e.e === 'taxi';
			if (e.e === 'death') {
				if (!e.killer) continue;
				if (!died.has(e.killer)) died.set(e.killer, { A: new Set(), H: new Set() });
				died.get(e.killer)[side].add(who);
				continue;
			}
			if (e.e === 'kill' && e.npc && e.map != null && e.inst == null) meet(met, e.npc);
			if ((e.e !== 'unit' && e.e !== 'rare') || !e.npc) continue;
			const m = meet(met, e.npc);
			if (REACT.has(e.react)) m[side][e.react].add(who);
			const w = !aloft && e.map != null && e.x != null ? world(e.map, e.x, e.y) : null;
			if (!w) continue;
			const cx = Math.floor(w.x / R);
			const cy = Math.floor(w.y / R);
			for (let i = -1; i <= 1; i++) {
				for (let j = -1; j <= 1; j++) {
					for (const p of points.get(key(w.c, cx + i, cy + j)) || []) {
						if (Math.hypot(p.w.x - w.x, p.w.y - w.y) > R) continue;
						if (!near.has(p.id)) near.set(p.id, new Set());
						near.get(p.id).add(who);
					}
				}
			}
		}
	}
	return { sessions, met, died, near: new Map([...near].map(([id, people]) => [id, people.size])) };
}

// Build a census object compatible with threatTo()/sweep() from a pre-aggregated summary:
// { sessions, npc: { "<id>": [A_hostile, A_friendly, H_hostile, H_friendly, A_died, H_died] }, near?: { "<id>": n } }.
function censusFromSummary(summary) {
	if (!summary) return null;
	const makeSet = (n, tag) => {
		const s = new Set();
		for (let i = 0; i < (n || 0); i++) s.add(`${tag}:${i}`);
		return s;
	};
	const met = new Map();
	const died = new Map();
	for (const [k, counts] of Object.entries(summary.npc || {})) {
		const id = Number(k);
		const [ah, af, hh, hf, ad, hd] = counts;
		if (ah || af || hh || hf) {
			met.set(id, {
				A: { hostile: makeSet(ah, 'ah'), friendly: makeSet(af, 'af') },
				H: { hostile: makeSet(hh, 'hh'), friendly: makeSet(hf, 'hf') },
			});
		}
		if (ad || hd) {
			died.set(id, { A: makeSet(ad, 'ad'), H: makeSet(hd, 'hd') });
		}
	}
	const near = new Map();
	for (const [k, n] of Object.entries(summary.near || {})) near.set(Number(k), Number(n));
	return { sessions: summary.sessions || 0, met, died, near };
}

// A branch that names its `faction` (the experimental route choices' model) also counts under `<id>@<faction>`, so a
// guide for both sides gets each side's own level there.
function levelsOf(files) {
	const per = new Map();
	const add = (id, r) => {
		if (!per.has(id)) per.set(id, { start: [], q: new Map() });
		const g = per.get(id);
		g.start.push(r.start);
		for (const [q, l] of r.tq || []) {
			if (!g.q.has(q)) g.q.set(q, []);
			g.q.get(q).push(l);
		}
	};
	for (const file of files) {
		for (const branch of JSON.parse(fs.readFileSync(file, 'utf8'))) {
			for (const r of branch.rows || []) {
				add(r.id, r);
				if (branch.faction) add(`${r.id}@${branch.faction}`, r);
			}
		}
	}
	const mean = (a) => a.reduce((s, v) => s + v, 0) / a.length;
	const out = new Map();
	for (const [id, g] of per) out.set(id, { start: mean(g.start), q: new Map([...g.q].map(([q, a]) => [q, mean(a)])) });
	return out;
}

// Whether a solo player follows the step: `when group <quest>` and `when dungeon` steps are only for players who
// chose that group quest or dungeon run (their `!group`/`!dungeon` ways are the solo ones), so the sweep leaves
// them out (#2816).
function solo(step) {
	return !(step.when || []).some((p) => (p.k === 'group' || p.k === 'dungeon') && !p.neg);
}

// near: [{ id, count (spawns within R), dmin (yd) }] for the hostile npcs within RARE_R of the goal's points.
function flagGoal({ goal, level, near, npcs, group, side = null }) {
	const flags = [];
	const named = (list) => list.map((m) => `${npcs[m.id].name} ${npcs[m.id].level}-${top(npcs[m.id])}${m.count > 1 ? ' x' + m.count : ''}`);
	const ids = goal.npc ? [goal.npc] : (goal.fromNpcs || []).map((x) => x.npc);
	const targets = new Set(ids);
	// The goal's own mobs, when they're the side's enemies: a kill objective on a friendly leader is a talk.
	const own = ids.map((id) => npcs[id]).filter((n) => counts(n) && !isRare(n) && (!side || hostileTo(n, side)));
	// Required non-elite quest targets: flag when every target mob's minimum level is 2+ above the player's integer
	// level (`min >= floor(level) + 2`). Elites and rares are flagged separately; optional and group goals stay out.
	const ownTargets = own.filter((n) => !isElite(n));
	if (ownTargets.length && !goal.optional && !group) {
		const easiest = Math.min(...ownTargets.map((n) => n.level));
		const cap = Math.floor(level) + 1;
		if (easiest > cap) flags.push({ kind: 'target', margin: easiest - cap, mobs: ownTargets.map((n) => `${n.name} ${n.level}-${top(n)}`) });
	}
	const inR = near.filter((m) => m.dmin <= R && top(npcs[m.id]) >= level - 6);
	const over = inR.filter((m) => !targets.has(m.id) && !isRare(npcs[m.id]) && top(npcs[m.id]) > level + 3 && m.count >= 2);
	if (over.length) flags.push({ kind: 'over', margin: Math.max(...over.map((m) => top(npcs[m.id]))) - (level + 3), mobs: named(over) });
	const elites = inR.filter((m) => isElite(npcs[m.id]) && top(npcs[m.id]) >= level - 2);
	if (elites.length && !group) flags.push({ kind: 'elite', margin: Math.max(...elites.map((m) => top(npcs[m.id]))) - (level - 2), mobs: named(elites) });
	const rares = near.filter((m) => isRare(npcs[m.id]) && top(npcs[m.id]) > level + 2);
	if (rares.length) flags.push({ kind: 'rare', margin: Math.max(...rares.map((m) => top(npcs[m.id]))) - (level + 2), mobs: named(rares) });
	const packed = inR.filter((m) => !isRare(npcs[m.id]) && top(npcs[m.id]) >= level + 2);
	const pack = packed.reduce((s, m) => s + m.count, 0);
	// The margin: the smaller of how far the strongest is past the line and how far the count is past six (half a level a
	// spawn), so a pack that only just counts six stays borderline.
	if (pack >= 6) flags.push({ kind: 'pack', margin: Math.min(Math.max(...packed.map((m) => top(npcs[m.id]))) - (level + 2), (pack - 6) / 2), mobs: [`${pack} spawns ${Math.floor(level) + 2}+`] });
	if (goal.t === 'collect' && own.length > 1 && (goal.spots || []).length > 1) {
		const hi = own.filter((n) => top(n) > level + 3 && Object.values(n.spawns || {}).reduce((s, v) => s + (v.pts || []).length, 0) >= 2);
		const lo = own.filter((n) => top(n) <= level + 2);
		if (hi.length && lo.length) flags.push({ kind: 'mixed', margin: Math.max(...hi.map(top)) - (level + 3), mobs: hi.map((n) => `${n.name} ${n.level}-${top(n)}`) });
	}
	return flags;
}

// A grind's camp against the player (the `grind` rule above). goal: the `level` goal (its `grind` mob, if named);
// start: the route's level when the step starts; end: the goal's level; near: as flagGoal's, around the goal's points.
function flagGrind({ goal, start, end, near, npcs }) {
	if (!(end > start)) return [];
	const common = near.filter((m) => m.dmin <= R && m.count >= 2 && !isRare(npcs[m.id]) && !isElite(npcs[m.id]));
	const target = goal.grind != null ? npcs[goal.grind] : null;
	let camp;
	if (target && counts(target) && !isRare(target)) camp = top(target);
	else if (common.length) {
		const byLevel = common.map((m) => [top(npcs[m.id]), m.count]).sort((a, b) => a[0] - b[0]);
		let left = byLevel.reduce((s, [, c]) => s + c, 0) / 2;
		camp = byLevel.find(([, c]) => (left -= c) <= 0)[0];
	} else return [];
	const p0 = Math.floor(start);
	if (camp - p0 < 2) return [];
	const named = (id, count) => `${npcs[id].name} ${npcs[id].level}-${top(npcs[id])}${count > 1 ? ' x' + count : ''}`;
	const mobs = common.filter((m) => top(npcs[m.id]) - p0 >= 2 && m.id !== goal.grind).map((m) => named(m.id, m.count));
	if (target && camp === top(target)) mobs.unshift(`${named(goal.grind, (near.find((m) => m.id === goal.grind) || {}).count || 0)} (the grind mob)`);
	let margin = 0;
	for (let p = p0; p < end && camp - p >= 2; p++) margin += (camp - p - 1) * (Math.min(end, p + 1) - Math.max(start, p));
	return [{ kind: 'grind', margin, mobs }];
}

function sweep({ dataDir, guidesDir, levels, guides = null, archive = null, census: prebuiltCensus = null }) {
	const data = loadData(dataDir);
	const npcs = JSON.parse(fs.readFileSync(path.join(dataDir, 'npcs.json'), 'utf8'));
	const geo = new Geo(JSON.parse(fs.readFileSync(path.join(dataDir, 'map-frames.json'), 'utf8')), JSON.parse(fs.readFileSync(path.join(dataDir, 'zones.json'), 'utf8')));
	const world = (map, x, y, f) => {
		const w = geo.toWorld(map, x, y, f === 'e' ? 'e' : 'l');
		return w ? { c: w.c, x: w.wx ?? w[0], y: w.wy ?? w[1] } : null;
	};
	// Every counted npc's representative spawns on a CELL-yard grid; whether one is a threat to a goal's side is settled per goal.
	const grid = new Map();
	const spawnsOf = new Map();
	const addSpawn = (id, w) => {
		const k = `${w.c}:${Math.floor(w.x / CELL)}:${Math.floor(w.y / CELL)}`;
		if (!grid.has(k)) grid.set(k, []);
		grid.get(k).push({ id, w });
		if (!spawnsOf.has(id)) spawnsOf.set(id, []);
		spawnsOf.get(id).push(w);
	};
	for (const [id, n] of Object.entries(npcs)) {
		if (!n.spawns || !counts(n)) continue;
		for (const [map, s] of Object.entries(n.spawns)) {
			for (const [x, y] of s.pts || []) {
				const w = world(+map, x, y, s.f);
				if (w) addSpawn(+id, w);
			}
			// Census-only (`never met`): include overflow spawn points so passers-by around non-sampled spawns count
			// without putting roaming/patrol points into the static threat grid.
			for (const [x, y] of s.more || []) {
				const w = world(+map, x, y, s.f);
				if (w) {
					if (!spawnsOf.has(+id)) spawnsOf.set(+id, []);
					spawnsOf.get(+id).push(w);
				}
			}
		}
	}
	const around = (w) => {
		const out = [];
		const cx = Math.floor(w.x / CELL), cy = Math.floor(w.y / CELL), k = Math.ceil(RARE_R / CELL);
		for (let i = -k; i <= k; i++) for (let j = -k; j <= k; j++) {
			for (const s of grid.get(`${w.c}:${cx + i}:${cy + j}`) || []) {
				const d = Math.hypot(s.w.x - w.x, s.w.y - w.y);
				if (d <= RARE_R) out.push({ id: s.id, d });
			}
		}
		return out;
	};
	// The counted npcs within RARE_R of one point: [{ id, count (spawns within R), dmin (yd) }].
	// Evaluated per selectable spot so disjoint farming points never sum into a phantom pack or double-count spawns.
	const nearAtPoint = (goal, p) => {
		const seen = new Map();
		const w = world(goal.map, p.x, p.y, goal.f);
		if (!w) return [];
		for (const s of around(w)) {
			const m = seen.get(s.id) || { id: s.id, count: 0, dmin: Infinity };
			if (s.d <= R) m.count++;
			m.dmin = Math.min(m.dmin, s.d);
			seen.set(s.id, m);
		}
		return [...seen.values()];
	};
	const selectableSpots = (goal) => {
		const raw = [{ x: goal.x, y: goal.y }, ...(goal.spots || []).filter((s) => !s.alt)];
		const seen = new Set();
		const out = [];
		for (const p of raw) {
			if (p.x == null || p.y == null) continue;
			const k = `${p.x},${p.y}`;
			if (seen.has(k)) continue;
			seen.add(k);
			out.push({ map: goal.map, x: p.x, y: p.y, f: goal.f || 'l' });
		}
		return out;
	};
	const files = [];
	(function walk(d) {
		for (const e of fs.readdirSync(d, { withFileTypes: true })) {
			const p = path.join(d, e.name);
			if (e.isDirectory()) walk(p);
			else if (p.endsWith('.guide')) files.push(p);
		}
	})(path.join(guidesDir, 'forever'));
	// Polestar's experimental guides (experimental/guides beside guidesDir) too: each for its own faction, a guide for
	// both once per side (its key then names the side: `experimental/guides/shendralas.guide@Horde`). Their levels
	// come from the experimental route choices' model rows (a `mode` run of the level model, given in --levels).
	// A leveling guide of the route for both factions (forever/40-50/shendralas: no `faction`, no `category`) is
	// swept once per side the same way (`forever/40-50/shendralas.guide@Alliance`).
	const expDir = path.join(guidesDir, '..', 'experimental', 'guides');
	const shared = (file) => !/^(faction|category)\s/m.test(fs.readFileSync(file, 'utf8').split('\n# ')[0]);
	const units = files.sort().map((file) => {
		const rel = path.relative(guidesDir, file).split(path.sep).join('/');
		return { file, rel, sides: rel.startsWith('forever/alliance/') ? ['Alliance'] : rel.startsWith('forever/horde/') ? ['Horde'] : shared(file) ? null : [] };
	});
	if (fs.existsSync(expDir)) {
		for (const name of fs.readdirSync(expDir).filter((f) => f.endsWith('.guide')).sort()) units.push({ file: path.join(expDir, name), rel: `experimental/guides/${name}`, sides: null });
	}
	// The work goals and the grinds, each with the counted npcs within RARE_R of its points.
	const work = [];
	const fits = (only, faction) => !only || !only.factions || only.factions.includes(faction);
	const universal = (only) => !only || (!only.classes && !only.races);
	for (const unit of units) {
		if (unit.sides && !unit.sides.length) continue;
		if (guides && !guides.includes(unit.rel)) continue;
		const g = compileSources([{ file: unit.file, text: fs.readFileSync(unit.file, 'utf8') }], data).guides[0];
		if (!g) continue;
		const sides = unit.sides || (g.faction ? [g.faction] : ['Alliance', 'Horde']);
		for (const faction of sides) {
			const rel = !unit.sides && !g.faction ? `${unit.rel}@${faction}` : unit.rel;
			const lm = levels.get(`${g.id}@${faction}`) || levels.get(g.id);
			let level = lm ? lm.start : g.minLevel || 1;
			g.steps.forEach((step, si) => {
				if (!fits(step.only, faction) || !solo(step)) return;
				const stepUniversal = universal(step.only);
				let stepLevel = level;
				for (const p of step.when || []) {
					if (p.k === 'level' && !p.neg && (p.op === '>=' || p.op === '>') && typeof p.n === 'number') {
						stepLevel = Math.max(stepLevel, p.n);
					}
				}
				for (const goal of step.goals) {
					if (goal.t === 'level') {
						// Over the route's level here, the route grinds: its camp is the goal's point and spots.
						const end = goal.level + (goal.frac || 0);
						if (end > stepLevel && goal.map != null && goal.x != null) {
							const pts = selectableSpots(goal);
							work.push({ rel, side: faction[0], si, step, goal, level: stepLevel, end, pts, spotNears: pts.map((pt) => ({ pt, near: nearAtPoint(goal, pt) })) });
						}
						if (stepUniversal && universal(goal.only)) {
							level = Math.max(level, goal.level);
							stepLevel = Math.max(stepLevel, goal.level);
						}
					}
					if (goal.t === 'turnin' && stepUniversal && universal(goal.only) && lm && lm.q.has(goal.quest)) {
						level = Math.max(level, lm.q.get(goal.quest));
						stepLevel = Math.max(stepLevel, level);
					}
				}
				for (const goal of step.goals) {
					if (!WORK.has(goal.t) || goal.map == null || goal.x == null || !fits(goal.only, faction)) continue;
					if (goal.t === 'collect' && !goal.quest && goal.optional) continue;
					const pts = selectableSpots(goal);
					work.push({ rel, side: faction[0], si, step, goal, level: stepLevel, pts, spotNears: pts.map((pt) => ({ pt, near: nearAtPoint(goal, pt) })) });
				}
			});
		}
	}
	const census = prebuiltCensus || (archive
		? readCensus(archive, { world: (map, x, y) => world(map, x, y, 'l'), targets: new Map([...new Set(work.flatMap((w) => w.spotNears.flatMap((sn) => sn.near.map((m) => m.id))))].map((id) => [id, spawnsOf.get(id)])) })
		: null);
	// Templates around the goals the census settles otherwise than the data: cleared (no threat) or added (a threat).
	const settled = new Map();
	const flags = [];
	const filterThreats = (near, side) => near.filter((m) => {
		const n = npcs[m.id];
		const t = threatTo(n, side, census);
		if (census && t !== hostileTo(n, side) && !settled.has(`${m.id}:${side}`)) {
			const met = census.met.get(m.id);
			const died = census.died.get(m.id);
			const why = t ? (met && met[side].hostile.size ? 'met hostile' : 'killed one') : met ? 'met friendly' : 'never met';
			const people = t ? new Set([...(met ? met[side].hostile : []), ...(died ? died[side] : [])]).size : met ? met[side].friendly.size : census.near.get(m.id);
			settled.set(`${m.id}:${side}`, { id: m.id, name: n.name, level: top(n), side, threat: t, why, people });
		}
		return t;
	});
	for (const { rel, side, si, step, goal, level, end, pts, spotNears } of work) {
		const grind = goal.t === 'level';
		const what = grind ? `${goal.level}${goal.frac ? String(goal.frac).slice(1) : ''}${goal.grind ? ' grind ' + goal.grind : ''}`
			: goal.quest ? `${goal.quest}${goal.oi ? '.' + goal.oi : ''}` : goal.npc ? `npc ${goal.npc}` : `item ${goal.item}`;
		const base = { guide: rel, step: si + 1, title: step.title, goal: `${goal.t} ${what}`, quest: goal.quest || null, oi: goal.oi || null, item: goal.item || null, level: +level.toFixed(1), ...(grind ? { levelEnd: +end.toFixed(2) } : {}), at: { map: goal.map, x: goal.x, y: goal.y, f: goal.f || 'l' }, spots: pts };
		for (const { pt, near } of spotNears) {
			const threats = filterThreats(near, side);
			const found = grind ? flagGrind({ goal, start: level, end, near: threats, npcs }) : flagGoal({ goal, level, near: threats, npcs, group: !!goal.group, side });
			for (const f of found) {
				const flaggedSpots = (f.kind === 'target' || f.kind === 'mixed') ? pts : [pt];
				flags.push({ ...base, key: `${rel}|${goal.t} ${what}|${f.kind}`, kind: f.kind, margin: +f.margin.toFixed(2), mobs: f.mobs, flaggedSpots });
			}
		}
	}
	const list = [...settled.values()].sort((a, b) => b.level - a.level || a.side.localeCompare(b.side) || a.id - b.id);
	return {
		flags: mergeFlags(flags),
		census: census && { sessions: census.sessions, cleared: list.filter((s) => !s.threat), added: list.filter((s) => s.threat) },
	};
}

function dedupeSpots(spots) {
	const out = [];
	const seen = new Set();
	for (const s of spots || []) {
		if (!s || s.map == null || s.x == null || s.y == null) continue;
		const f = s.f || 'l';
		const k = `${s.map}:${s.x},${s.y}:${f}`;
		if (seen.has(k)) continue;
		seen.add(k);
		out.push({ map: s.map, x: s.x, y: s.y, f });
	}
	return out;
}

function mergeMobs(kind, prevMobs, nextMobs, nextMargin, prevMargin) {
	if (kind === 'pack') return nextMargin > prevMargin ? [...nextMobs] : [...prevMobs];
	const byBase = new Map();
	const add = (label) => {
		const m = /^(.*?)(?:\s+x(\d+))?$/.exec(String(label));
		const base = m ? m[1] : String(label);
		const cnt = m && m[2] ? Number(m[2]) : 1;
		const cur = byBase.get(base) || 0;
		if (cnt > cur) byBase.set(base, cnt);
	};
	for (const s of prevMobs || []) add(s);
	for (const s of nextMobs || []) add(s);
	return [...byBase.entries()].map(([base, cnt]) => (cnt > 1 ? `${base} x${cnt}` : base));
}

// Merge flags sharing a key across multiple selectable spots or repeated steps without dropping any spot, flagged
// spot or threat mob name (even when margins tie or a harmless primary spot appears first).
function mergeFlags(flags) {
	const byKey = new Map();
	for (const f of flags) {
		const fSpots = dedupeSpots(f.spots && f.spots.length ? f.spots : f.at ? [f.at] : []);
		const fFlagged = dedupeSpots(f.flaggedSpots && f.flaggedSpots.length ? f.flaggedSpots : f.at ? [f.at] : []);
		const prev = byKey.get(f.key);
		if (!prev) {
			byKey.set(f.key, { ...f, mobs: [...(f.mobs || [])], spots: fSpots, flaggedSpots: fFlagged });
			continue;
		}
		const spots = dedupeSpots([...prev.spots, ...fSpots]);
		const flaggedSpots = dedupeSpots([...prev.flaggedSpots, ...fFlagged]);
		const mobs = mergeMobs(f.kind, prev.mobs, f.mobs, f.margin, prev.margin);
		if (f.margin > prev.margin) {
			byKey.set(f.key, { ...f, mobs, spots, flaggedSpots });
		} else {
			prev.mobs = mobs;
			prev.spots = spots;
			prev.flaggedSpots = flaggedSpots;
		}
	}
	return [...byKey.values()];
}

function mobTopOf(flag) {
	let hi = null;
	for (const s of flag.mobs || []) {
		const m = /\b(\d+)-(\d+)\b/.exec(s) || /\bspawns\s+(\d+)\+/.exec(s);
		if (m) hi = Math.max(hi ?? 0, Number(m[2] || m[1]));
	}
	return hi;
}

// Live-recording verification for a signed-off baseline row: requires at least OVER_MIN_PEOPLE unique players at the
// goal AND either bottom-quartile players within 1 level of the mob (`mobTop - doneP25 < 2`) OR low harm
// (`deathsByMob < 2` and 60-yd death rate `<= OVER_MAX_DEATH_RATE`).
function overVerified(flag, rec) {
	if (!rec || rec.donePeople < OVER_MIN_PEOPLE) return false;
	const mobHi = mobTopOf(flag);
	const atLevel = mobHi != null && rec.doneP25 != null && mobHi - rec.doneP25 < 2;
	const deathRate = rec.deathPeople / Math.max(rec.donePeople, 1);
	const noHarm = (rec.deathsByMob || 0) < 2 && deathRate <= OVER_MAX_DEATH_RATE;
	return atLevel || noHarm;
}

// Static baseline evidence guard: a row of a rechecked kind (`over`, `target`) cannot rest on placeholder
// (`PENDING`) or zero-data (`no objective ticks`, `done by 0`) evidence unless explicitly census-cleared
// (`met friendly` or `never met` in its evidence).
function baselineEvidenceOk(row, recheckKinds = RECHECK_KINDS) {
	if (!row || !recheckKinds.has(row.kind)) return true;
	const noData = NO_DATA_EVIDENCE.test(row.evidence || '');
	const cleared = CENSUS_CLEARED.test(row.evidence || '');
	return !noData || cleared;
}

// Normalized enemy-name set from a flag's or baseline row's `mobs` list (levels and spawn counts stripped).
function mobNamesOf(mobs) {
	const names = new Set();
	for (const s of mobs || []) {
		const n = String(s).replace(/\s+\d+-\d+.*$/, '').replace(/\s+x\d+$/, '').trim();
		if (n) names.add(n);
	}
	return names;
}

// True when a non-pack flag's current nearby enemy set introduces any enemy name absent from its approved baseline
// row (or when the baseline row lacks prior enemy names altogether): changed, additional, or unrecorded threats
// under the same key need renewed review rather than inheriting an old sign-off.
function mobsChanged(flag, row) {
	if (!flag || !row || flag.kind === 'pack') return false;
	const cur = mobNamesOf(flag.mobs);
	if (!cur.size) return false;
	const prev = mobNamesOf(row.mobs);
	if (!prev.size) return true;
	for (const n of cur) if (!prev.has(n)) return true;
	return false;
}

function compare(flags, baseline, recordingsByKey = null, opts = {}) {
	const recheckKinds = opts.recheckKinds || RECHECK_KINDS;
	const strictBaseline = !!opts.strictBaseline;
	const checkMobs = opts.checkMobs !== false;
	const byKey = new Map(baseline.map((r) => [r.key, r]));
	const now = new Set(flags.map((f) => f.key));
	const fresh = flags.filter((f) => !byKey.has(f.key));
	const unverified = [];
	for (const f of flags) {
		const row = byKey.get(f.key);
		if (!row || f.margin < GATE_MARGIN) continue;
		const mobDrift = checkMobs && mobsChanged(f, row);
		const recheck = recheckKinds.has(f.kind);
		const badStatic = recheck && strictBaseline && !baselineEvidenceOk(row, recheckKinds);
		const rec = recheck && recordingsByKey ? recordingsByKey.get(f.key) || null : null;
		const badLive = recheck && !!recordingsByKey && !overVerified(f, rec);
		if (mobDrift || badStatic || badLive) {
			unverified.push({
				...f,
				unverifiedBaseline: true,
				...(mobDrift ? { mobsChanged: true, baselineMobs: row.mobs } : {}),
				...(badStatic ? { badBaselineEvidence: true } : {}),
				...(recordingsByKey && recheck ? { recordings: rec } : {}),
			});
		}
	}
	return {
		fail: [...fresh.filter((f) => f.margin >= GATE_MARGIN), ...unverified],
		borderline: fresh.filter((f) => f.margin < GATE_MARGIN),
		stale: baseline.filter((r) => !now.has(r.key)),
		unverified,
	};
}

module.exports = {
	levelsOf,
	sweep,
	solo,
	compare,
	mergeFlags,
	dedupeSpots,
	flagGoal,
	flagGrind,
	threatTo,
	readCensus,
	censusFromSummary,
	mobTopOf,
	mobNamesOf,
	mobsChanged,
	overVerified,
	baselineEvidenceOk,
	KINDS,
	RECHECK_KINDS,
	GATE_MARGIN,
	CENSUS_MIN,
	OVER_MIN_PEOPLE,
	OVER_MAX_DEATH_RATE,
	R,
	RARE_R,
};
