//! The Codex's recorded item sources: `data/codex/recorded.json`, a snapshot of what players'
//! Polestar Recorder sessions saw, exported from a recordings folder with
//! `forge data codex --recordings <dir>` and committed, so a build reads only the snapshot and gives
//! the same Codex on every machine.
//!
//! Who counts is the trusted-recordings rule, as `forge record learn` reads the archive: a session
//! counts when its player is established ([`crate::recordings::establish_heads`]: a server
//! contributor once the server has seen 3 days of it and uploads on 3 days, the maintainer's own
//! and vouched-for files always; config.json's `minBuild`, `minVoters` and thresholds apply);
//! contributors config.json's `exclude` lists, or the recordings audit's verdicts mark `exclude` or
//! `suspect`, never count; and a player is a person, the server's cohort merged with every
//! contributor the verdicts say is the same person, with one vote per fact. The folder is read one
//! session at a time, twice: who counts, then what they saw. Every value is a fact without who
//! recorded it:
//!
//! - `drops`/`objects`: per NPC or object, each item its loot windows held, with the number of
//!   people who saw it (`voters`), a `chance` ([`crate::recordings::DropSamples::chance`]: percent,
//!   the median of each person's own share of their loot windows of that source, only on trusted
//!   evidence: `minVoters` people, or a vouched one, each with at least [`MIN_WINDOWS`] of those
//!   windows; a quest drop counts only while its objective was open, a creature's on the kills the
//!   person could loot then, solo, not the windows, and pools every person's drops and tries, since
//!   a person stops when the objective is done (#2747, [`crate::recordings::QuestLoot`]): trusted
//!   from `minVoters` people with [`MIN_WINDOWS`] tries each between them), and `trusted` when
//!   `minVoters` people saw it, a vouched one did, or a trusted chance backs it. Any other drop
//!   counts windows: a recorded kill may be a death the player only saw. NPC loot from a gathering
//!   skill (skinning, herbs, ore) is
//!   left out. An object whose loot windows `minVoters` people opened inside one instance, and
//!   nobody out in the world, carries that instance's map (`instance`, #2883).
//! - `vendors`: per NPC, each item its merchant window listed, with `voters` and `trusted`.
//! - `rewards`: per quest, the reward items and choices its quest frames showed
//!   ([`crate::recordings::observe_reward`] and [`crate::recordings::Ballot::decide`]: a turn-in
//!   ranks over an accept per person, vouched evidence ranks first, and the first recorded breaks a
//!   tie), with `voters` and `trusted` (`minVoters` people agree on it, or a vouched one recorded
//!   it).
//! - `dungeons`: per instance map, the people whose first run there killed a boss (entries less
//!   than 4 hours apart are one run) and the 25th and 90th percentile of their level when that run
//!   entered (with the XP bar's share). The journal reads the 25th for a dungeon's floor, the level
//!   the guides' dungeon steps start at, and both for the check on the Group Finder's range.
//!
//! The merge (`codex::merge`) adds a recorded fact under the provenance `recordings`, by one rule: it
//! changes what the Codex says only when it is `trusted`; otherwise it only confirms another input
//! (a drop, object or vendor source the same NPC or object already has there). A trusted reward
//! list stands in for the web lists' rewards for that quest; an untrusted one adds nothing.

use std::collections::{BTreeMap, BTreeSet};
use std::path::Path;

use forge_guide::js::{parse_json, stringify, Obj, V};
use indexmap::{IndexMap, IndexSet};
use rustc_hash::FxHashMap;

use crate::learn::{read_verdicts, session_files, Verdicts};
use crate::recordings::{establish_heads, observe_reward, read_config, reward_ballot, trusted, vouched, Head, QuestLoot};

/// The snapshot's file in data/codex.
pub const FILE: &str = "recorded.json";
/// Loot windows a person needs of a source before their share counts toward a trusted drop chance.
pub const MIN_WINDOWS: usize = crate::recordings::MIN_WINDOWS as usize;

fn pos_int(v: &V) -> Option<i64> {
	let n = v.as_num()?;
	(n.is_finite() && n > 0.0 && n.fract() == 0.0).then_some(n as i64)
}

/// Seconds between two entries of one instance that still make one run (a death's walk back, a
/// disconnect), as the audit's recordings index splits them.
const RUN_GAP: f64 = 4.0 * 3600.0;

/// The value at share `p` of sorted `xs`, linear between neighbours (numpy's default).
fn quantile(xs: &[f64], p: f64) -> f64 {
	let k = (xs.len() - 1) as f64 * p;
	let (lo, hi) = (k.floor() as usize, k.ceil() as usize);
	xs[lo] + (xs[hi] - xs[lo]) * (k - lo as f64)
}

#[derive(Default)]
struct Loot {
	/// person -> loot windows of this source.
	windows: IndexMap<usize, f64>,
	/// item -> person -> windows holding it.
	items: BTreeMap<i64, IndexMap<usize, f64>>,
	/// instance map -> people whose loot windows of this source opened inside it.
	inside: BTreeMap<i64, BTreeSet<usize>>,
	/// People with a loot window of this source out in the world (one with a position).
	outside: BTreeSet<usize>,
}

/// What the snapshot gathers from the sessions that count, per person (an index into `people`).
#[derive(Default)]
struct Gather {
	/// The people whose sessions count, by name ([`crate::recordings::trusted`] reads names).
	people: IndexSet<String>,
	quest_loot: QuestLoot,
	loot: [BTreeMap<i64, Loot>; 2],
	vendors: BTreeMap<i64, BTreeMap<i64, BTreeSet<usize>>>,
	rewards: BTreeMap<i64, IndexMap<String, (u8, V)>>,
	/// instance map -> person -> (start, level) of their first run that killed a boss.
	dungeons: BTreeMap<i64, IndexMap<usize, (f64, f64)>>,
	/// The NPCs' paths to score (patrols.json, map-frames.json) and, per NPC and source, what each
	/// person's sightings showed (patrols.rs bits).
	patrols: Option<Patrols>,
	counted: usize,
}

struct Patrols {
	index: crate::patrols::Index,
	frames: V,
	marks: BTreeMap<i64, BTreeMap<usize, IndexMap<usize, u8>>>,
}

/// What reading the sessions found besides their facts: the snapshot's `meta`.
struct Read {
	/// Sessions of a counted build (`minBuild`).
	sessions: usize,
	/// Of them, sessions of contributors config.json or the verdicts leave out.
	excluded: usize,
	/// The newest session's arrival on the server.
	through: f64,
	/// The verdicts' `generated` stamp.
	verdicts: Option<String>,
	min_voters: usize,
}

impl Gather {
	/// One counted session of `person`.
	fn add(&mut self, person: &str, rec: &V) {
		self.counted += 1;
		let p = match self.people.get_index_of(person) {
			Some(i) => i,
			None => self.people.insert_full(person.to_string()).0,
		};
		// The level with the XP bar's share, as the session goes (the recordings index's reading), and
		// the instance run the player is in: its map, its first entry's time and level.
		let started = rec.get("started").as_num().filter(|t| t.is_finite()).unwrap_or(0.0);
		let (mut lvl, mut xp, mut xp_max) = (0.0f64, 0.0f64, 0.0f64);
		let mut run: Option<(i64, f64, f64)> = None;
		// Schema 2 records each kill: a creature's quest drop counts on them (QuestLoot).
		self.quest_loot.begin(rec.get("schema").as_num() == Some(2.0));
		for ev in rec.get("events").items() {
			self.quest_loot.event(p, &ev);
			let e = ev.get("e");
			let e = e.as_str();
			if matches!(e, Some("session" | "step" | "turnin" | "accept" | "level")) {
				if let Some(l) = ev.get("lvl").as_num().filter(|l| *l > 0.0) {
					if e == Some("level") {
						xp = 0.0;
					}
					lvl = l;
				}
			}
			if matches!(e, Some("xp" | "step")) {
				if let Some(m) = ev.get("xpMax").as_num().filter(|m| *m > 0.0) {
					xp = ev.get("xp").as_num().unwrap_or(0.0);
					xp_max = m;
				}
			}
			let at = started + ev.get("t").as_num().unwrap_or(0.0);
			match e {
				Some("enter") => {
					if let Some(inst) = pos_int(&ev.get("inst")).filter(|_| lvl > 0.0) {
						if !run.is_some_and(|(i, t0, _)| i == inst && at - t0 < RUN_GAP) {
							run = Some((inst, at, lvl + if xp_max > 0.0 { (xp / xp_max).clamp(0.0, 0.999) } else { 0.0 }));
						}
					}
				}
				Some("encounter") if ev.get("ok").truthy() => {
					if let (Some(inst), Some((i, t0, level))) = (pos_int(&ev.get("inst")), run) {
						if inst == i {
							let e = self.dungeons.entry(inst).or_default().entry(p).or_insert((t0, level));
							if t0 < e.0 {
								*e = (t0, level);
							}
						}
					}
				}
				_ => {}
			}
			match e {
				Some("drop") => {
					let (k, id) = match (pos_int(&ev.get("npc")), pos_int(&ev.get("object"))) {
						(Some(n), _) if !ev.get("gather").truthy() => (0, n),
						(Some(_), _) => continue,
						(None, Some(o)) => (1, o),
						_ => continue,
					};
					let l = self.loot[k].entry(id).or_default();
					match pos_int(&ev.get("inst")) {
						Some(inst) => {
							l.inside.entry(inst).or_default().insert(p);
						}
						None if ev.get("x").as_num().is_some() => {
							l.outside.insert(p);
						}
						None => {}
					}
					*l.windows.entry(p).or_insert(0.0) += 1.0;
					let seen: IndexSet<i64> = ev.get("items").items().iter().filter_map(|i| pos_int(&i.get("item"))).collect();
					self.quest_loot.window(k, id, p, &ev, &seen);
					for item in seen {
						*l.items.entry(item).or_default().entry(p).or_insert(0.0) += 1.0;
					}
				}
				Some("unit" | "kill") => {
					let (Some(pt), Some(npc)) = (self.patrols.as_mut(), pos_int(&ev.get("npc"))) else { continue };
					let (Some(map), Some(x), Some(y)) = (ev.get("map").as_num(), ev.get("x").as_num(), ev.get("y").as_num()) else { continue };
					if !pt.index.npcs.contains_key(&npc) {
						continue;
					}
					let Some((c, wx, wy)) = crate::patrols::map_to_world(&pt.frames, map, x, y) else { continue };
					for (src, bits) in pt.index.mark(npc, c, wx, wy) {
						*pt.marks.entry(npc).or_default().entry(src).or_default().entry(p).or_insert(0) |= bits;
					}
				}
				Some("vendor") => {
					let Some(npc) = pos_int(&ev.get("npc")) else { continue };
					for i in ev.get("items").items() {
						if let Some(item) = pos_int(&i.get("item")) {
							self.vendors.entry(npc).or_default().entry(item).or_default().insert(p);
						}
					}
				}
				Some("accept") => {
					if let Some(q) = pos_int(&ev.get("q")) {
						observe_reward(self.rewards.entry(q).or_default(), &ev, 1, person);
					}
				}
				Some("turnin") => {
					if let Some(q) = pos_int(&ev.get("q")) {
						observe_reward(self.rewards.entry(q).or_default(), &ev, 2, person);
					}
				}
				_ => {}
			}
		}
	}

	/// The snapshot.
	fn finish(mut self, read: &Read) -> V {
		let min_voters = read.min_voters;
		let samples = std::mem::take(&mut self.quest_loot).finish();
		let name = |p: &usize| self.people[*p].clone();
		let out = Obj::new();
		let meta = Obj::new();
		meta.set("sessions", read.sessions);
		meta.set("counted", self.counted);
		meta.set("voters", self.people.len());
		meta.set("excluded", read.excluded);
		meta.set("verdicts", read.verdicts.as_deref().map_or(V::Null, V::str));
		meta.set("minVoters", min_voters);
		meta.set("minWindows", MIN_WINDOWS);
		meta.set("through", if read.through > 0.0 { V::Num(read.through) } else { V::Null });
		out.set("meta", V::Obj(meta));
		for (k, kind) in [(0, "drops"), (1, "objects")] {
			let o = Obj::new();
			for (id, l) in &self.loot[k] {
				let its = Obj::new();
				for (item, by) in &l.items {
					let chance = samples.chance(k, *id, *item, &l.windows, by, min_voters, name).filter(|dc| dc.trusted).map(|dc| dc.chance);
					let e = Obj::new();
					e.set("voters", by.len());
					e.set("chance", chance.map_or(V::Null, V::Num));
					e.set("trusted", chance.is_some() || backed(&self.people, by.keys(), min_voters));
					its.set(&item.to_string(), V::Obj(e));
				}
				let src = Obj::new();
				src.set("windows", l.windows.values().sum::<f64>() as usize);
				src.set("items", V::Obj(its));
				// An object players loot only inside one instance, on trusted evidence (#2883: the Vial of
				// Earth Song Water's container in Maraudon, an object no other source has): that instance's map.
				if k == 1 && l.outside.is_empty() && l.inside.len() == 1 {
					let (inst, by) = l.inside.iter().next().unwrap();
					if backed(&self.people, by.iter(), min_voters) {
						src.set("instance", *inst);
					}
				}
				o.set(&id.to_string(), V::Obj(src));
			}
			out.set(kind, V::Obj(o));
		}
		let v = Obj::new();
		for (npc, items) in &self.vendors {
			let its = Obj::new();
			for (item, by) in items {
				let e = Obj::new();
				e.set("voters", by.len());
				e.set("trusted", backed(&self.people, by.iter(), min_voters));
				its.set(&item.to_string(), V::Obj(e));
			}
			v.set(&npc.to_string(), V::Obj(its));
		}
		out.set("vendors", V::Obj(v));
		let rw = Obj::new();
		for (q, by) in &self.rewards {
			let ballot = reward_ballot(by);
			let Some((r, tr)) = ballot.decide(false, min_voters) else { continue };
			if r.get("items").items().is_empty() && r.get("choices").items().is_empty() {
				continue;
			}
			let (_, ws) = ballot.best().unwrap();
			let e = Obj::new();
			e.set("items", r.get("items"));
			e.set("choices", r.get("choices"));
			e.set("voters", ws.len());
			e.set("trusted", tr);
			rw.set(&q.to_string(), V::Obj(e));
		}
		out.set("rewards", V::Obj(rw));
		let dg = Obj::new();
		for (inst, by) in &self.dungeons {
			let mut levels: Vec<f64> = by.values().map(|&(_, l)| l).collect();
			levels.sort_by(|a, b| a.total_cmp(b));
			let round = |x: f64| (x * 100.0).round() / 100.0;
			let e = Obj::new();
			e.set("people", levels.len());
			e.set("p25", round(quantile(&levels, 0.25)));
			e.set("p90", round(quantile(&levels, 0.90)));
			dg.set(&inst.to_string(), V::Obj(e));
		}
		out.set("dungeons", V::Obj(dg));
		// Per NPC with a path and each of its sources: [people who met it, near the line, along it, far from it].
		if let Some(pt) = &self.patrols {
			let po = Obj::new();
			for (npc, by_src) in &pt.marks {
				let e = Obj::new();
				for (src, people) in by_src {
					let n = |b: u8| people.values().filter(|v| **v & b != 0).count() as f64;
					e.set(&pt.index.npcs[npc].sources[*src].0, crate::jsv::nums(&[n(crate::patrols::SEEN), n(crate::patrols::NEAR), n(crate::patrols::ALONG), n(crate::patrols::FAR)]));
				}
				po.set(&npc.to_string(), V::Obj(e));
			}
			out.set("patrols", V::Obj(po));
		}
		V::Obj(out)
	}
}

/// Whether these people's evidence is trusted ([`trusted`]: `min` of them, or a vouched one).
fn backed<'a>(people: &IndexSet<String>, by: impl Iterator<Item = &'a usize>, min: usize) -> bool {
	trusted(&by.map(|p| people[*p].clone()).collect::<IndexSet<String>>(), min)
}

fn find(parent: &mut [usize], mut i: usize) -> usize {
	while parent[i] != i {
		parent[i] = parent[parent[i]];
		i = parent[i];
	}
	i
}

/// The person each session (its header, after [`establish_heads`]) is, and whether that person
/// counts: the session's voter (the server's cohort, else the contributor), merged with every
/// contributor the verdicts say is the same person; a person counts when any of its sessions
/// does. A person is named after a vouched voter of it when it has one (`local`, `sent-*`:
/// [`crate::recordings::trusted`] reads names), else after its first voter.
fn people(heads: &[Head], counts: &[bool], v: &Verdicts) -> Vec<(String, bool)> {
	let mut ix: FxHashMap<String, usize> = FxHashMap::default();
	let mut names: Vec<String> = Vec::new();
	let mut parent: Vec<usize> = Vec::new();
	let mut node = |s: String, names: &mut Vec<String>, parent: &mut Vec<usize>| -> usize {
		*ix.entry(s).or_insert_with_key(|k| {
			names.push(k.clone());
			parent.push(parent.len());
			parent.len() - 1
		})
	};
	let mut base: Vec<usize> = Vec::with_capacity(heads.len());
	for h in heads {
		let a = node(h.voter(), &mut names, &mut parent);
		if let Some(p) = v.person.get(&h.contributor) {
			let b = node(format!("person\0{p}"), &mut names, &mut parent);
			let (ra, rb) = (find(&mut parent, a), find(&mut parent, b));
			if ra != rb {
				// The smaller index roots the group: always a session's voter, made before its person.
				parent[ra.max(rb)] = ra.min(rb);
			}
		}
		base.push(a);
	}
	let roots: Vec<usize> = base.iter().map(|a| find(&mut parent, *a)).collect();
	let mut named: FxHashMap<usize, usize> = FxHashMap::default();
	let mut counted: FxHashMap<usize, bool> = FxHashMap::default();
	for ((a, r), c) in base.iter().zip(&roots).zip(counts) {
		if vouched(&names[*a]) {
			named.entry(*r).or_insert(*a);
		}
		*counted.entry(*r).or_default() |= *c;
	}
	roots.iter().map(|r| (names[*named.get(r).unwrap_or(r)].clone(), counted[r])).collect()
}

/// `forge data codex --recordings <dir> [--verdicts <verdict.json>]`: the snapshot of the recordings
/// in `dir` (`verdicts`: the recordings audit's), as the file's text, and a line saying what it read.
/// `patrols`: patrols.json and map-frames.json of the data build, to score the NPCs' paths.
pub fn export(dir: &Path, verdicts: Option<&Path>, patrols: Option<(&V, &V)>) -> Result<(String, String), String> {
	let cfg = read_config(dir)?;
	let v = match verdicts {
		Some(f) => read_verdicts(f)?,
		None => Verdicts::default(),
	};
	let files = session_files(dir)?;
	let read = |f: &str| -> Result<Option<V>, String> {
		let p = dir.join(f);
		let text = std::fs::read_to_string(&p).map_err(|e| format!("{}: {e}", p.display()))?;
		Ok(parse_json(&text).ok().filter(|rec| matches!(rec.get("schema").as_num(), Some(1.0) | Some(2.0)) && rec.get("events").is_arr()))
	};
	// Who counts and who is one person, from each session's header (its events dropped once read).
	let mut r = Read { sessions: 0, excluded: 0, through: 0.0, verdicts: v.generated.clone(), min_voters: cfg.min_voters };
	let (mut heads, mut kept, mut unreadable) = (Vec::new(), Vec::new(), 0usize);
	for (i, f) in files.iter().enumerate() {
		let Some(rec) = read(f)? else {
			unreadable += 1;
			continue;
		};
		if let (Some(min), Some(build)) = (cfg.min_build, rec.get("build").as_num()) {
			if build < min {
				continue;
			}
		}
		r.sessions += 1;
		if let Some(t) = rec.get("received").as_num().filter(|t| t.is_finite()) {
			r.through = r.through.max(t);
		}
		let head = Head::of(&rec);
		if cfg.exclude.contains(&head.contributor) || v.out.contains(&head.contributor) {
			r.excluded += 1;
			continue;
		}
		heads.push(head);
		kept.push(i);
	}
	let counts = establish_heads(&mut heads, cfg.establish);
	let who = people(&heads, &counts, &v);
	// What the sessions that count saw, one session at a time.
	let mut g = Gather { patrols: patrols.map(|(p, f)| Patrols { index: crate::patrols::Index::new(p), frames: f.clone(), marks: BTreeMap::new() }), ..Gather::default() };
	for (i, (person, counted)) in kept.iter().zip(&who) {
		if !*counted {
			continue;
		}
		let Some(rec) = read(&files[*i])? else { continue };
		g.add(person, &rec);
	}
	let summary = format!(
		"{} sessions read ({} of contributors left out by config.json or the verdicts, {} unreadable files); {} counted, from {} people; verdicts {}",
		r.sessions,
		r.excluded,
		unreadable,
		g.counted,
		g.people.len(),
		r.verdicts.as_deref().unwrap_or("none")
	);
	Ok((format!("{}\n", stringify(&g.finish(&r), Some("\t"))), summary))
}

/// The committed snapshot (an empty one when the file is missing).
pub fn load(file: &Path) -> Result<V, String> {
	if !file.exists() {
		return Ok(V::obj());
	}
	let text = std::fs::read_to_string(file).map_err(|e| format!("{}: {e}", file.display()))?;
	parse_json(&text).map_err(|e| format!("{}: {e}", file.display()))
}

/// The snapshot's line in meta.json `sources` (and LICENSE-DATA.txt), when it holds any fact.
pub fn source_meta(rec: &V) -> Option<V> {
	let n = rec.get("drops").len() + rec.get("objects").len() + rec.get("vendors").len() + rec.get("rewards").len();
	if n == 0 {
		return None;
	}
	let m = rec.get("meta");
	let o = Obj::new();
	let dungeons = rec.get("dungeons").len();
	o.set(
		"name",
		if dungeons > 0 {
			"Polestar Recorder sessions (data/codex/recorded.json): loot, merchant and quest reward windows, and dungeon entry levels"
		} else {
			"Polestar Recorder sessions (data/codex/recorded.json): loot, merchant and quest reward windows"
		},
	);
	let mut version = format!(
		"{} sessions of {} counted players; {} NPCs, {} objects, {} vendors, {} quests",
		m.get("counted").to_js_string(),
		m.get("voters").to_js_string(),
		rec.get("drops").len(),
		rec.get("objects").len(),
		rec.get("vendors").len(),
		rec.get("rewards").len()
	);
	if dungeons > 0 {
		version.push_str(&format!(", {dungeons} dungeons"));
	}
	o.set("version", V::str(&version));
	o.set("licence", "Polestar's own recordings: CC BY 4.0; facts only, no player data");
	Some(V::Obj(o))
}

#[cfg(test)]
mod tests {
	use super::*;
	use crate::recordings::{apply_recordings, Db, DropChances, Recording, Recordings};
	use crate::spawns::DEFAULTS;

	/// The snapshot of sessions already marked by `establish`, one person per [`Recording::voter`] (what
	/// `export` gathers once it knows who counts).
	fn snapshot(recs: &Recordings) -> V {
		let mut g = Gather::default();
		let mut through = 0f64;
		for r in recs.iter() {
			if let Some(t) = r.rec.get("received").as_num().filter(|t| t.is_finite()) {
				through = through.max(t);
			}
			if r.counts {
				g.add(&r.voter(), &r.rec);
			}
		}
		g.finish(&Read { sessions: recs.len(), excluded: 0, through, verdicts: None, min_voters: recs.min_voters })
	}

	fn session(who: &str, counts: bool, events: &str) -> Recording {
		let rec = parse_json(&format!(r#"{{"schema":2,"contributor":"{who}","locale":"enUS","events":[{events}]}}"#)).unwrap();
		Recording { file: format!("{who}.json"), rec, counts }
	}

	/// `kills` kills of `npc`, each looted, `drops` of the loot windows holding `item`.
	fn kills_and_drops(npc: i64, kills: usize, drops: usize, item: i64) -> String {
		(0..kills)
			.flat_map(|i| {
				let items = if i < drops { format!(r#"{{"item":{item},"count":1}},{{"item":2589,"count":1}}"#) } else { String::new() };
				[format!(r#"{{"e":"kill","npc":{npc},"cls":"normal"}}"#), format!(r#"{{"e":"drop","npc":{npc},"items":[{items}]}}"#)]
			})
			.collect::<Vec<_>>()
			.join(",")
	}

	fn windows(npc: i64, n: usize, with: usize, item: i64) -> String {
		(0..n)
			.map(
				|i| {
					if i < with {
						format!(r#"{{"e":"drop","npc":{npc},"items":[{{"item":{item},"count":1}},{{"item":2589,"count":1}}]}}"#)
					} else {
						format!(r#"{{"e":"drop","npc":{npc},"items":[]}}"#)
					}
				},
			)
			.collect::<Vec<_>>()
			.join(",")
	}

	#[test]
	fn the_snapshot_keeps_counted_players_facts_and_gives_a_chance_only_on_trusted_evidence() {
		let accept = |q: i64, items: &str, choices: &str| format!(r#"{{"e":"accept","q":{q},"items":[{items}],"choices":[{choices}]}}"#);
		let turnin = |q: i64, items: &str, choices: &str| format!(r#"{{"e":"turnin","q":{q},"items":[{items}],"choices":[{choices}]}}"#);
		let list = vec![
			session(
				"p1",
				true,
				&[
					kills_and_drops(100, 10, 2, 5),
					kills_and_drops(101, 3, 3, 7),
					r#"{"e":"drop","npc":200,"gather":"skin","items":[{"item":2318,"count":1}]}"#.into(),
					accept(7, "", "1,2"),
					accept(8, "3", ""),
					accept(9, "5", ""),
				]
				.join(","),
			),
			session("p2", true, &[kills_and_drops(100, 10, 3, 5), accept(7, "", "9"), turnin(7, "", "1,2"), accept(8, "4", "")].join(",")),
			session("p3", true, &[windows(100, 20, 8, 5), accept(7, "", "1,2"), r#"{"e":"drop","object":3000,"items":[{"item":2770,"count":2}]}"#.into()].join(",")),
			session("p4", false, &[r#"{"e":"vendor","npc":945,"items":[{"item":2131,"price":54,"stack":1,"qty":-1}]}"#.to_string(), accept(10, "6", "")].join(",")),
			session("p1", true, r#"{"e":"vendor","npc":945,"items":[{"item":2130,"price":54,"stack":1,"qty":-1}]}"#),
		];
		let snap = snapshot(&Recordings { list, min_voters: 3 });
		let s = |v: &V| stringify(v, None);
		// Three players with ten windows or more each: 20%, 30%, 40%.
		assert_eq!(s(&snap.get("drops").get("100").get("items").get("5")), r#"{"voters":3,"chance":30,"trusted":true}"#);
		assert_eq!(s(&snap.get("drops").get("100").get("windows")), "40");
		// One player with three windows: the row, no chance.
		assert_eq!(s(&snap.get("drops").get("101").get("items").get("7")), r#"{"voters":1,"chance":null,"trusted":false}"#);
		assert!(snap.get("drops").get("200").is_undef(), "skinning is no drop");
		assert_eq!(s(&snap.get("objects").get("3000").get("items")), r#"{"2770":{"voters":1,"chance":null,"trusted":false}}"#);
		// A player who does not count is left out.
		assert_eq!(s(&snap.get("vendors")), r#"{"945":{"2130":{"voters":1,"trusted":false}}}"#);
		assert!(snap.get("rewards").get("10").is_undef());
		assert_eq!(s(&snap.get("rewards").get("7")), r#"{"items":[],"choices":[1,2],"voters":3,"trusted":true}"#);
		assert_eq!(s(&snap.get("rewards").get("8")), r#"{"items":[3],"choices":[],"voters":1,"trusted":false}"#, "a tie keeps the first recorded list");
		assert_eq!(s(&snap.get("rewards").get("9")), r#"{"items":[5],"choices":[],"voters":1,"trusted":false}"#);
		assert_eq!(s(&snap.get("meta")), r#"{"sessions":5,"counted":4,"voters":3,"excluded":0,"verdicts":null,"minVoters":3,"minWindows":10,"through":null}"#);
	}

	// Steelsnap walks a loop south-west of his spawn in Thousand Needles: three players meet him out on
	// it, two at his spawn (one of them also out on it), so four were near the line and three along it.
	// CMaNGOS's other path lies far from where anyone met him.
	#[test]
	fn the_snapshot_scores_each_source_of_a_patrol_on_where_counted_players_met_the_mob() {
		let patrols = parse_json(r#"{"4548":{"at":[[1,-4547.2,-1216.3]],"tdb":[[1,1,-4547.2,-1216.3,-4897.5,-1112.4,-4691.7,-1257]],"cmangos":[[1,1,-3000,-3000,-3100,-3000,-3100,-3100]]}}"#).unwrap();
		let frames = parse_json(r#"{"era":{},"forever":{"1441":{"c":1,"left":-433.333,"right":-4833.333,"top":-3966.667,"bottom":-6900}}}"#).unwrap();
		let out_on_it = r#"{"e":"unit","npc":4548,"react":"hostile","map":1441,"x":17.08,"y":28.22}"#;
		let at_spawn = r#"{"e":"kill","npc":4548,"map":1441,"x":17.79,"y":19.79}"#;
		let mut g = Gather { patrols: Some(Patrols { index: crate::patrols::Index::new(&patrols), frames, marks: BTreeMap::new() }), ..Gather::default() };
		for (who, ev) in [("p1", out_on_it), ("p2", out_on_it), ("p3", out_on_it), ("p3", at_spawn), ("p4", at_spawn)] {
			g.add(who, &session(who, true, ev).rec);
		}
		let snap = g.finish(&Read { sessions: 5, excluded: 0, through: 0.0, verdicts: None, min_voters: 3 });
		assert_eq!(stringify(&snap.get("patrols"), None), r#"{"4548":{"tdb":[4,4,3,0],"cmangos":[4,0,0,3]}}"#);
		assert_eq!(crate::patrols::pick(&snap.get("patrols").get("4548"), 3), Some("tdb"));
	}

	#[test]
	fn the_snapshot_and_the_data_build_give_the_same_drop_chances_and_quest_rewards_for_the_same_sessions() {
		let accept = |q: i64, items: &str, choices: &str| format!(r#"{{"e":"accept","q":{q},"items":[{items}],"choices":[{choices}]}}"#);
		let turnin = |q: i64, items: &str, choices: &str| format!(r#"{{"e":"turnin","q":{q},"items":[{items}],"choices":[{choices}]}}"#);
		let obj_drops = |obj: i64, n: usize, with: usize, item: i64| {
			(0..n)
				.map(|i| if i < with { format!(r#"{{"e":"drop","object":{obj},"items":[{{"item":{item},"count":1}}]}}"#) } else { format!(r#"{{"e":"drop","object":{obj},"items":[]}}"#) })
				.collect::<Vec<_>>()
				.join(",")
		};
		let list = vec![
			session(
				"aaaaaaaaaaaaaaaa",
				true,
				&[
					// 20 looted kills (and a denied kill: no loot window, no sample), 2 drops -> 10%.
					kills_and_drops(1501, 20, 2, 2933),
					r#"{"e":"kill","npc":1501,"cls":"normal","denied":true}"#.into(),
					// 10 looted kills of 1502 with no drops -> 0% share.
					kills_and_drops(1502, 10, 0, 2933),
					obj_drops(3000, 10, 1, 2770),
					// Quest 7: turn-in (weight 2) beats accept (weight 1), and a later accept does not overwrite it.
					accept(7, "", "99"),
					turnin(7, "10", "1,2"),
					accept(7, "", "88"),
					// Quest 8: two unvouched lists tie; first recorded wins (untrusted).
					accept(8, "3", "30"),
					// Quest 9: two unvouched players vs one vouched player; vouched wins (trusted).
					accept(9, "5", ""),
				]
				.join(","),
			),
			session(
				"bbbbbbbbbbbbbbbb",
				true,
				&[
					// 20 kills, 5 drops -> 25%.
					kills_and_drops(1501, 20, 5, 2933),
					kills_and_drops(1502, 10, 2, 2933),
					obj_drops(3000, 10, 3, 2770),
					// A schema-2 turn-in without frame items/choices/rewardMoney keeps the accept's rewards.
					accept(7, "10", "1,2"),
					r#"{"e":"turnin","q":7,"xpReward":450,"money":100}"#.into(),
					accept(8, "4", "40"),
					accept(9, "5", ""),
				]
				.join(","),
			),
			session(
				"cccccccccccccccc",
				true,
				&[
					// 400 kills, 400 drops -> 100% outlier; median of [10%, 25%, 100%] is 25%.
					kills_and_drops(1501, 400, 400, 2933),
					kills_and_drops(1502, 10, 4, 2933),
					obj_drops(3000, 20, 10, 2770),
					turnin(7, "10", "1,2"),
				]
				.join(","),
			),
			session("sent-alice", true, &accept(9, "6", "60")),
		];
		let recs = Recordings { list, min_voters: 3 };
		let snap = snapshot(&recs);

		let obj = |j: &str| match parse_json(j).unwrap() {
			V::Obj(o) => o,
			_ => unreachable!(),
		};
		let quests = obj(r#"{
			"7":{"id":7,"title":"Q7","level":5,"start":{"npc":[],"object":[],"item":[]},"end":{"npc":[],"object":[]},"objectives":[],"rewards":{"items":[1],"choices":[],"money":null},"source":["pfquest"]},
			"8":{"id":8,"title":"Q8","level":5,"start":{"npc":[],"object":[],"item":[]},"end":{"npc":[],"object":[]},"objectives":[],"source":["pfquest"]},
			"9":{"id":9,"title":"Q9","level":5,"start":{"npc":[],"object":[],"item":[]},"end":{"npc":[],"object":[]},"objectives":[],"rewards":{"items":[1],"choices":[],"money":null},"source":["pfquest"]}
		}"#);
		let npcs = obj(r#"{"1501":{"id":1501,"name":"A","spawns":{}},"1502":{"id":1502,"name":"B","spawns":{}}}"#);
		let objects = obj(r#"{"3000":{"id":3000,"name":"Chest","spawns":{}}}"#);
		let items = obj(r#"{
			"2933":{"id":2933,"name":"Seal","drops":{"npc":{"1501":1,"1502":1},"object":{}},"vendors":[]},
			"2589":{"id":2589,"name":"Linen","drops":{"npc":{"1501":1,"1502":1},"object":{}},"vendors":[]},
			"2770":{"id":2770,"name":"Copper","drops":{"npc":{},"object":{"3000":1}},"vendors":[]}
		}"#);
		let (zones, factions, instances) = (obj("{}"), obj("{}"), obj("{}"));
		let db = Db { quests: &quests, npcs: &npcs, objects: &objects, items: &items, zones: &zones, factions: &factions, instances: &instances, gather_spells: &[], quest_items: &[] };
		apply_recordings(&db, &recs.list, &V::obj(), recs.min_voters, DEFAULTS, &|_| false, false, DropChances::All);

		let s = |v: &V| stringify(v, None);
		for (npc, expected) in [("1501", 25.0), ("1502", 20.0)] {
			let data_chance = items.get("2933").get("drops").get("npc").get(npc).as_num();
			let codex_chance = snap.get("drops").get(npc).get("items").get("2933").get("chance").as_num();
			assert_eq!(data_chance, Some(expected), "npc {npc}");
			assert_eq!(codex_chance, data_chance, "npc {npc}");
		}
		let data_obj = items.get("2770").get("drops").get("object").get("3000").as_num();
		let codex_obj = snap.get("objects").get("3000").get("items").get("2770").get("chance").as_num();
		assert_eq!(data_obj, Some(30.0));
		assert_eq!(codex_obj, data_obj);

		for (q, expected_items, expected_choices, expected_trusted) in [("7", "[10]", "[1,2]", true), ("8", "[3]", "[30]", false), ("9", "[6]", "[60]", true)] {
			let dr = quests.get(q).get("rewards");
			let cr = snap.get("rewards").get(q);
			assert_eq!(s(&dr.get("items")), expected_items, "quest {q} items");
			assert_eq!(s(&dr.get("choices")), expected_choices, "quest {q} choices");
			assert_eq!(s(&cr.get("items")), s(&dr.get("items")), "quest {q} items match");
			assert_eq!(s(&cr.get("choices")), s(&dr.get("choices")), "quest {q} choices match");
			assert_eq!(cr.get("trusted").truthy(), expected_trusted, "quest {q} trusted");
			let tag = if expected_trusted { "recorder:rewards" } else { "recorder-gap:rewards" };
			assert!(quests.get(q).get("source").items().iter().any(|x| x.as_str() == Some(tag)), "quest {q} source tag {tag}");
		}
	}

	// The Recorder's `kill` also names deaths the player only saw (a creature they targeted, or one the client
	// flags for their quest, killed by someone else; a group member's kill), so a share of kills undercounts a
	// drop several fold (Kobold Miner: 1,341 kills recorded beside 530 loot windows). A chance is a share of
	// the player's own loot windows; an item that falls only for a quest that wants it (Large Candle, for Kobold
	// Candles) counts only the windows opened while its objective was open, and a window whose objective tick
	// went to another item (fast loot took the candle before the window was read) still held it.
	#[test]
	fn a_drop_chance_is_a_share_of_own_loot_windows_and_a_quest_drop_counts_only_while_its_objective_is_open() {
		let drop = |npc: i64, items: &str, wanted: &str| format!(r#"{{"e":"drop","npc":{npc},"items":[{items}],"wanted":[{wanted}]}}"#);
		let kill = |npc: i64| format!(r#"{{"e":"kill","npc":{npc},"cls":"normal"}}"#);
		let candles = r#"{"q":60,"oi":1}"#;
		let player = || {
			let mut v = Vec::new();
			// Coyotes: 20 own loot windows, 9 with Coyote Meat; 40 more deaths seen.
			for i in 0..20 {
				v.push(kill(834));
				v.push(drop(834, if i < 9 { r#"{"item":2673,"count":1}"# } else { "" }, ""));
			}
			v.extend((0..40).map(|_| kill(834)));
			// Kobold Miners on Kobold Candles: 10 windows, 5 holding a candle (its tick), 1 where fast loot took it
			// (the tick went to the Gold Dust), 4 with only copper's; Gold Dust's own ticks name its objective.
			for i in 0..10 {
				v.push(kill(40));
				let items = match i {
					0..=4 => r#"{"item":772,"count":1,"q":60,"oi":1}"#.to_string(),
					5 => r#"{"item":773,"count":1,"q":60,"oi":1}"#.to_string(),
					6..=8 => r#"{"item":773,"count":1,"q":47,"oi":1}"#.to_string(),
					_ => String::new(),
				};
				v.push(drop(40, &items, &format!(r#"{candles},{{"q":47,"oi":1}}"#)));
			}
			// The quest done: 20 more windows and 30 more deaths, no candle.
			for _ in 0..20 {
				v.push(kill(40));
				v.push(drop(40, "", ""));
			}
			v.extend((0..30).map(|_| kill(40)));
			v.join(",")
		};
		let list = vec![session("aaaaaaaaaaaaaaaa", true, &player()), session("bbbbbbbbbbbbbbbb", true, &player()), session("cccccccccccccccc", true, &player())];
		let recs = Recordings { list, min_voters: 3 };
		let snap = snapshot(&recs);

		let obj = |j: &str| match parse_json(j).unwrap() {
			V::Obj(o) => o,
			_ => unreachable!(),
		};
		let npcs = obj(r#"{"40":{"id":40,"name":"Kobold Miner","spawns":{}},"834":{"id":834,"name":"Coyote","spawns":{}}}"#);
		let items = obj(r#"{
			"772":{"id":772,"name":"Large Candle","drops":{"npc":{"40":66},"object":{}},"vendors":[]},
			"773":{"id":773,"name":"Gold Dust","drops":{"npc":{"40":50},"object":{}},"vendors":[]},
			"2673":{"id":2673,"name":"Coyote Meat","drops":{"npc":{"834":54},"object":{}},"vendors":[]}
		}"#);
		let (quests, objects, zones, factions, instances) = (obj("{}"), obj("{}"), obj("{}"), obj("{}"), obj("{}"));
		let db = Db { quests: &quests, npcs: &npcs, objects: &objects, items: &items, zones: &zones, factions: &factions, instances: &instances, gather_spells: &[], quest_items: &[] };
		apply_recordings(&db, &recs.list, &V::obj(), recs.min_voters, DEFAULTS, &|_| false, false, DropChances::All);

		// Coyote Meat: 9 of 20 own windows. Large Candle: 6 of the 10 windows Kobold Candles was open for. Gold
		// Dust: 4 of the 10 windows its objective was open for (the fast-looted candle's window held it too).
		for (npc, item, expected) in [("834", "2673", 45.0), ("40", "772", 60.0), ("40", "773", 40.0)] {
			let data_chance = items.get(item).get("drops").get("npc").get(npc).as_num();
			let codex_chance = snap.get("drops").get(npc).get("items").get(item).get("chance").as_num();
			assert_eq!(codex_chance, Some(expected), "Codex: item {item} from npc {npc}");
			assert_eq!(data_chance, codex_chance, "data build: item {item} from npc {npc}");
		}
	}

	// #2747: a creature's quest drop counts on the kills the player could loot while it was wanted, not on the loot
	// windows: a corpse with nothing on it can't be opened, and many are left, so the windows read the chance 1.2 to
	// 3 times high (Hillsbrad Human Skull: 37.9% by windows, 13.0% by kills). Each of three players takes Souvenirs
	// of Death, kills 20 humans and opens a window on 8 of them, 5 with a skull: 25%, not 62.5%. Kills and windows in
	// a group, and kills once the quest is handed in, are no tries. Linen, which drops off the quest too, still counts
	// windows, so the data build leaves its chance to the sources.
	#[test]
	fn a_creatures_quest_drop_counts_on_the_kills_while_it_was_wanted_not_on_the_loot_windows_2747() {
		let kill = r#"{"e":"kill","npc":232,"cls":"normal"}"#;
		let window = |skull: bool| {
			let skull = if skull { r#"{"item":3692,"count":1,"q":546,"oi":1},"# } else { "" };
			format!(r#"{{"e":"drop","npc":232,"items":[{skull}{{"item":2589,"count":1}}],"wanted":[{{"q":546,"oi":1}}]}}"#)
		};
		let player = || {
			let mut v = vec![r#"{"e":"accept","q":546}"#.to_string(), r#"{"e":"objectives","q":546,"objectives":[{"type":"item","max":12}]}"#.to_string()];
			for i in 0..20 {
				v.push(kill.to_string());
				if i < 8 {
					v.push(window(i < 5));
				}
			}
			v.push(r#"{"e":"group","size":2}"#.to_string());
			for _ in 0..10 {
				v.push(r#"{"e":"kill","npc":232,"cls":"normal","group":2}"#.to_string());
				v.push(window(true));
			}
			v.push(r#"{"e":"group","size":0}"#.to_string());
			v.push(r#"{"e":"turnin","q":546}"#.to_string());
			v.extend((0..10).map(|_| kill.to_string()));
			v.join(",")
		};
		let list = vec![session("aaaaaaaaaaaaaaaa", true, &player()), session("bbbbbbbbbbbbbbbb", true, &player()), session("cccccccccccccccc", true, &player())];
		let recs = Recordings { list, min_voters: 3 };
		let snap = snapshot(&recs);
		assert_eq!(snap.get("drops").get("232").get("items").get("3692").get("chance").as_num(), Some(25.0), "Codex");

		let obj = |j: &str| match parse_json(j).unwrap() {
			V::Obj(o) => o,
			_ => unreachable!(),
		};
		let npcs = obj(r#"{"232":{"id":232,"name":"Farmer Ray","spawns":{}}}"#);
		let items = obj(r#"{
			"3692":{"id":3692,"name":"Hillsbrad Human Skull","drops":{"npc":{"232":40},"object":{}},"vendors":[]},
			"2589":{"id":2589,"name":"Linen Cloth","drops":{"npc":{"232":20},"object":{}},"vendors":[]}
		}"#);
		let (quests, objects, zones, factions, instances) = (obj("{}"), obj("{}"), obj("{}"), obj("{}"), obj("{}"));
		let db = Db { quests: &quests, npcs: &npcs, objects: &objects, items: &items, zones: &zones, factions: &factions, instances: &instances, gather_spells: &[], quest_items: &[] };
		apply_recordings(&db, &recs.list, &V::obj(), recs.min_voters, DEFAULTS, &|_| false, false, DropChances::QuestDrops);
		assert_eq!(items.get("3692").get("drops").get("npc").get("232").as_num(), Some(25.0), "data build: the skull");
		assert_eq!(stringify(&items.get("3692").get("seen").get("npc").get("232"), None), r#"{"n":15,"of":60}"#);
		assert_eq!(items.get("2589").get("drops").get("npc").get("232").as_num(), Some(20.0), "data build: Linen keeps the sources' chance");
	}

	// #2747, as the recordings have it (Grizzled Scalp, 4 for Grizzled Thistle Bears, quest 1003): 9 players each
	// collect 4 scalps, 36 in 66 kills (54.55%). The players who needed 10 kills or more are the unlucky ones (they
	// stop at the 4th scalp), so a chance only they back, the median of their own shares, reads 4 in 12 or lower. The
	// Recorder writes a kill 3 s after the death with the death's time, so a fast-looted kill comes after its window
	// and the scalp's tick, the last one after the objective is done; an older Recorder read no window for some
	// kills (the tick alone says the scalp dropped); and it marks half the kills `denied` though they gave the player
	// XP and a loot window of their own (its loot check at 1 s is no tap test). A kill once the objective is done is
	// no try.
	#[test]
	fn a_quest_drops_chance_pools_every_players_kills_and_scalps_in_time_order_2747() {
		let player = |kills: usize, scalps: &[usize], no_window: usize| {
			let mut v = vec![r#"{"t":1,"e":"accept","q":1003}"#.to_string(), r#"{"t":1,"e":"objectives","q":1003,"objectives":[{"type":"item","max":4}]}"#.to_string()];
			let mut cur = 0;
			for i in 0..kills + 2 {
				let t = 10 * i + 10;
				let denied = if i % 2 == 1 { r#","denied":true"# } else { "" };
				let kill = format!(r#"{{"t":{t},"e":"kill","npc":2165,"cls":"normal","xp":101{denied}}}"#);
				let wanted = if cur < 4 { r#"{"q":1003,"oi":1}"# } else { "" };
				if scalps.contains(&i) {
					cur += 1;
					if i != no_window {
						v.push(format!(r#"{{"t":{},"e":"drop","npc":2165,"items":[{{"item":5414,"count":1,"q":1003,"oi":1}}],"wanted":[{wanted}]}}"#, t + 1));
					}
					v.push(format!(r#"{{"t":{},"e":"progress","q":1003,"oi":1,"cur":{cur},"max":4,"type":"item"}}"#, t + 2));
					if cur == 4 {
						v.push(format!(r#"{{"t":{},"e":"complete","q":1003}}"#, t + 2));
					}
				} else if i % 3 == 0 {
					v.push(format!(r#"{{"t":{},"e":"drop","npc":2165,"items":[{{"item":3173,"count":1}}],"wanted":[{wanted}]}}"#, t + 1));
				}
				v.push(kill);
			}
			v.push(format!(r#"{{"t":{},"e":"turnin","q":1003}}"#, 10 * kills + 40));
			v.join(",")
		};
		let mut list = Vec::new();
		for who in ["a", "b", "c"] {
			list.push(session(&who.repeat(16), true, &player(12, &[2, 5, 8, 11], 5)));
		}
		for who in ["d", "e", "f", "1", "2", "3"] {
			list.push(session(&who.repeat(16), true, &player(5, &[0, 1, 3, 4], 3)));
		}
		let recs = Recordings { list, min_voters: 3 };
		let snap = snapshot(&recs);
		assert_eq!(snap.get("drops").get("2165").get("items").get("5414").get("chance").as_num(), Some(54.55), "Codex");

		let obj = |j: &str| match parse_json(j).unwrap() {
			V::Obj(o) => o,
			_ => unreachable!(),
		};
		let npcs = obj(r#"{"2165":{"id":2165,"name":"Grizzled Thistle Bear","spawns":{}}}"#);
		let items = obj(r#"{
			"5414":{"id":5414,"name":"Grizzled Scalp","drops":{"npc":{"2165":40},"object":{}},"vendors":[]},
			"3173":{"id":3173,"name":"Bear Meat","drops":{"npc":{"2165":35},"object":{}},"vendors":[]}
		}"#);
		let (quests, objects, zones, factions, instances) = (obj("{}"), obj("{}"), obj("{}"), obj("{}"), obj("{}"));
		let db = Db { quests: &quests, npcs: &npcs, objects: &objects, items: &items, zones: &zones, factions: &factions, instances: &instances, gather_spells: &[], quest_items: &[] };
		apply_recordings(&db, &recs.list, &V::obj(), recs.min_voters, DEFAULTS, &|_| false, false, DropChances::QuestDrops);
		assert_eq!(items.get("5414").get("drops").get("npc").get("2165").as_num(), Some(54.55), "data build: the scalp");
		assert_eq!(stringify(&items.get("5414").get("seen").get("npc").get("2165"), None), r#"{"n":36,"of":66}"#);
		assert_eq!(items.get("3173").get("drops").get("npc").get("2165").as_num(), Some(35.0), "data build: Bear Meat keeps the sources' chance");
	}

	// The Enchanted Gyrozephyr (The Broken Construct, Zephras Isle): the sources put it at 100% in both kinds of Construct
	// Parts, 616466 by Windsong Lake and 618329 that no player has looted. Players found it in 3 of each 10 they opened
	// of the first: 30%. The other kind's 100% is the sources' figure the recordings just proved three times too high,
	// so it reads 30% too, and the guide's likely-dropper pick (half the best chance) keeps both, not 618329 alone.
	// A source players measured keeps its own chance; another item's sources are not touched.
	#[test]
	fn the_sources_chances_of_an_item_follow_the_scale_players_measured_for_its_other_sources() {
		let window = |gyro: bool| {
			let items = if gyro { r#"{"item":260883,"count":1,"q":93737,"oi":3}"# } else { r#"{"item":260927,"count":1}"# };
			format!(r#"{{"e":"drop","object":616466,"items":[{items}],"wanted":[{{"q":93737,"oi":3}}]}}"#)
		};
		let player = || {
			let mut v = vec![r#"{"e":"accept","q":93737}"#.to_string()];
			v.extend((0..10).map(|i| window(i < 3)));
			v.join(",")
		};
		let list = vec![session("aaaaaaaaaaaaaaaa", true, &player()), session("bbbbbbbbbbbbbbbb", true, &player()), session("cccccccccccccccc", true, &player())];
		let recs = Recordings { list, min_voters: 3 };
		let obj = |j: &str| match parse_json(j).unwrap() {
			V::Obj(o) => o,
			_ => unreachable!(),
		};
		let objects = obj(r#"{"616466":{"id":616466,"name":"Construct Parts","spawns":{}},"618329":{"id":618329,"name":"Construct Parts","spawns":{}}}"#);
		let items = obj(r#"{
			"260883":{"id":260883,"name":"Enchanted Gyrozephyr","drops":{"npc":{"9":50},"object":{"616466":100,"618329":100,"618330":null}},"vendors":[]},
			"260927":{"id":260927,"name":"Rusted Construct Parts","drops":{"npc":{},"object":{"616466":null,"618329":100}},"vendors":[]}
		}"#);
		let (quests, npcs, zones, factions, instances) = (obj("{}"), obj("{}"), obj("{}"), obj("{}"), obj("{}"));
		let db = Db { quests: &quests, npcs: &npcs, objects: &objects, items: &items, zones: &zones, factions: &factions, instances: &instances, gather_spells: &[], quest_items: &[] };
		apply_recordings(&db, &recs.list, &V::obj(), recs.min_voters, DEFAULTS, &|_| false, false, DropChances::QuestDrops);
		let s = |v: &V| stringify(v, None);
		assert_eq!(s(&items.get("260883").get("drops")), r#"{"npc":{"9":15},"object":{"616466":30,"618329":30,"618330":null}}"#);
		assert_eq!(s(&items.get("260927").get("drops").get("object")), r#"{"616466":null,"618329":100}"#, "not a quest drop: the sources' stand");

		// The 0.4.3 data build: 616466 has no chance until the knowledge base, after the recordings, fills it and adds
		// 618329 from the Forever TDB, both at 100%. The recorded chances are written after it (QuestDropsLater), so
		// the scale sees both figures.
		let items = obj(r#"{"260883":{"id":260883,"name":"Enchanted Gyrozephyr","drops":{"npc":{},"object":{"616466":null}},"vendors":[]}}"#);
		let db = Db { quests: &quests, npcs: &npcs, objects: &objects, items: &items, zones: &zones, factions: &factions, instances: &instances, gather_spells: &[], quest_items: &[] };
		let st = apply_recordings(&db, &recs.list, &V::obj(), recs.min_voters, DEFAULTS, &|_| false, false, DropChances::QuestDropsLater);
		assert_eq!(s(&items.get("260883").get("drops").get("object")), r#"{"616466":null}"#, "nothing written yet");
		items.get("260883").get("drops").get("object").set("616466", 100.0);
		items.get("260883").get("drops").get("object").set("618329", 100.0);
		assert_eq!(st.recorded_drops.apply(&items, &|_, _, _| false), 1);
		assert_eq!(s(&items.get("260883").get("drops").get("object")), r#"{"616466":30,"618329":30}"#);
		// A dropper a correction removes: no recorded chance brings it back.
		let items = obj(r#"{"260883":{"id":260883,"name":"Enchanted Gyrozephyr","drops":{"npc":{},"object":{}},"vendors":[]}}"#);
		assert_eq!(st.recorded_drops.apply(&items, &|item, kind, id| (item, kind, id) == (260883, "object", 616466)), 0);
		assert_eq!(s(&items.get("260883").get("drops").get("object")), "{}");
	}

	// The archive as `forge data codex --recordings` reads it: the recordings audit's verdicts set a suspect contributor
	// aside and make two contributors one person, so four players' merchant windows are two people's, too few to
	// change the Codex.
	#[test]
	fn the_export_leaves_out_the_contributors_the_verdicts_set_aside_and_counts_one_vote_per_person() {
		let tmp = std::env::temp_dir().join(format!("forge-codex-recorded-export-{}", std::process::id()));
		let dir = tmp.join("archive");
		let _ = std::fs::remove_dir_all(&tmp);
		std::fs::create_dir_all(&dir).unwrap();
		// Everyone is established at once (the thresholds at 0), so only the verdicts decide.
		std::fs::write(dir.join("config.json"), r#"{"minContributorDays":0,"minContributorChunks":0,"minContributorUploadDays":0,"minContributorPos":0,"minContributorKills":0}"#).unwrap();
		let window = r#"{"e":"vendor","npc":945,"items":[{"item":2130,"price":54,"stack":1,"qty":-1}]}"#;
		for (file, who) in [("1.json", "aaaa"), ("2.json", "bbbb"), ("3.json", "cccc"), ("4.json", "dddd")] {
			let head = r#""received":1794000000,"contributorSince":1794000000,"contributorChunks":1,"uploadDays":1"#;
			std::fs::write(dir.join(file), format!(r#"{{"schema":2,"contributor":"{who}",{head},"events":[{window}]}}"#)).unwrap();
		}
		let verdicts = tmp.join("verdict.json");
		std::fs::write(
			&verdicts,
			r#"{"generated":"2026-11-11-2300","contributors":{"aaaa":{"status":"ok","person":"p1"},"bbbb":{"status":"watch","person":"p1"},"cccc":{"status":"suspect","person":"p2"},"dddd":{"status":"ok","person":"p3"}},"rerolled":{}}"#,
		)
		.unwrap();
		let snap = |v: Option<&Path>| parse_json(&export(&dir, v, None).unwrap().0).unwrap();
		let s = |v: &V| stringify(v, None);
		assert_eq!(s(&snap(None).get("vendors")), r#"{"945":{"2130":{"voters":4,"trusted":true}}}"#, "without the verdicts: four players");
		let with = snap(Some(&verdicts));
		assert_eq!(s(&with.get("vendors")), r#"{"945":{"2130":{"voters":2,"trusted":false}}}"#);
		assert_eq!(s(&with.get("meta")), r#"{"sessions":4,"counted":3,"voters":2,"excluded":1,"verdicts":"2026-11-11-2300","minVoters":3,"minWindows":10,"through":1794000000}"#);
		std::fs::remove_dir_all(&tmp).unwrap();
	}

	#[test]
	fn an_object_looted_only_inside_one_instance_by_enough_people_carries_that_instance() {
		// #2883: the Vial of Earth Song Water (258296) comes from an object inside Maraudon (map 349) that
		// no other source has. Three people loot it there: the snapshot says so. Object 3001 is looted in
		// Maraudon too, but also once out in the world: no instance. Object 3002, inside, by two people: not
		// enough to say.
		let vial = |o: i64| format!(r#"{{"e":"drop","object":{o},"inst":349,"items":[{{"item":258296,"count":1}}]}}"#);
		let outdoors = r#"{"e":"drop","object":3001,"map":1443,"x":29.1,"y":62.3,"items":[]}"#;
		let list = vec![
			session("p1", true, &[vial(612179), vial(3001), vial(3002)].join(",")),
			session("p2", true, &[vial(612179), vial(3001), vial(3002)].join(",")),
			session("p3", true, &[vial(612179), vial(3001), outdoors.to_string()].join(",")),
		];
		let snap = snapshot(&Recordings { list, min_voters: 3 });
		assert_eq!(snap.get("objects").get("612179").get("instance").as_num(), Some(349.0));
		assert!(snap.get("objects").get("3001").get("instance").is_undef(), "looted out in the world too");
		assert!(snap.get("objects").get("3002").get("instance").is_undef(), "two people are not enough");
	}
}
