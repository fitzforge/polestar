//! `forge record walked`: where players walk, per column of the walking grid (2.08 yd, forge-nav grid.rs), from
//! the recordings archive. PRIVATE output: counts per column derived from players' positions; it stays on the
//! build machine (never in the repository, the data pack or a release). Its consumers (`nav walked`, nav eval
//! `--walked`, the generated joins) publish aggregates only (docs/forge/nav.md, "Walked ground").
//!
//! Trust is `forge record learn`'s (docs/forge/learn.md, "Who counts"): a session counts when its player is
//! established ([`establish_heads`]); contributors config.json `exclude`s or the verdicts mark `exclude` or
//! `suspect` play no part; a voter is the server's cohort merged with every contributor the verdicts say is the
//! same person ([`voters`]), and each column counts voters, never sessions or characters.
//!
//! What a voter walked: consecutive `pos` breadcrumbs of one session on one continent, neither swimming, flying (a
//! flight, a flying mount) nor dead, at most [`GROUND_MAX`] yd and [`SPEED_MAX`] yd/s apart (a ride on a boat or a
//! lift is faster; a loading screen further), drawn as a straight line at 1 yd steps onto the columns. Three
//! layers per column, each the number of voters (at most 255):
//!   ground   the columns of every such line;
//!   tight    of the lines at most [`TIGHT_MAX`] yd long (the Recorder's trail mode, a slow walk): a cut corner of a
//!            25 yd breadcrumb pair can't mark a column there, so the grid's agreement reads this one;
//!   door     the column at the middle of a tight line whose ends differ in the client's indoors flag (the minimap
//!            going indoors);
//!   subzone  the column at the middle of a tight line during which the subzone changed (a `zone` event: an inn,
//!            a keep or a hall with its own area);
//! and the steps: per column and direction (grid.rs DIRS), the voters whose line of at most [`STEP_MAX`] yd went
//! from that column to its neighbour, in that direction (one-way where players only go down), and of them those whose
//! line was tight (a step a cut corner can't make: what a join through a wall or a threshold needs).
//!
//! Files (`<out>/`): `index.json` (what was read and counted: sessions, voters, builds; no contributor, cohort or
//! character) and `<c>/<col>_<row>.walk.gz` per tile walked: "PSWK", u32 version, u32 c, u16 col, u16 row, u8[65536]
//! ground, u8[65536] tight, u8[65536] door, u8[65536] subzone (column k = j * 256 + i), u32 n, then n steps (u16 k,
//! u8 direction, u8 voters, u8 tight voters), by k then direction.

use std::io::Write as _;
use std::path::{Path, PathBuf};

use forge_guide::js::parse_json;
use forge_nav::grid::{cell_of, COLUMNS, DIRS, TILE_CELLS};
use rustc_hash::FxHashMap;

use crate::learn::{read_verdicts, session_files, voters, Verdicts, Voters};
use crate::recordings::{establish_heads, read_config, Head};

/// The longest breadcrumb pair drawn as walked ground, in yards.
pub const GROUND_MAX: f64 = 45.0;
/// The longest drawn as tight ground (and a door's flip).
pub const TIGHT_MAX: f64 = 12.0;
/// The longest whose column steps count.
pub const STEP_MAX: f64 = 30.0;
/// Faster than this (yd/s) is a ride, not a walk.
pub const SPEED_MAX: f64 = 20.0;
/// The Recorder's `pos` flags (docs/RECORDING.md).
const SWIMMING: u8 = 2;
const INDOORS: u8 = 4;
const FLYING: u8 = 8;
const DEAD: u8 = 32;
/// A breadcrumb's own mark (no Recorder flag uses it): the subzone changed since the breadcrumb before.
const SUBZONE_FLIP: u8 = 128;
const MAGIC: &[u8; 4] = b"PSWK";
pub const VERSION: u32 = 3;

pub struct Options {
	pub archive: PathBuf,
	/// The recordings audit's verdict.json (None: only config.json's `exclude`, no one merged).
	pub verdicts: Option<PathBuf>,
	pub out: PathBuf,
	/// Only sessions recorded on these client builds (inclusive; None: any).
	pub builds: (Option<i64>, Option<i64>),
	/// Threads reading the archive.
	pub jobs: usize,
}

/// A breadcrumb: seconds into its session, world yards (UnitPosition's frame: wx north, wy west), continent, flags.
#[derive(Clone, Copy)]
struct Crumb {
	t: f32,
	wx: f32,
	wy: f32,
	c: u8,
	flags: u8,
}

/// A session as read: its header for the trust rules, its build and its breadcrumbs.
struct Sess {
	head: Head,
	build: i64,
	crumbs: Vec<Crumb>,
}

enum Read {
	Session(Sess),
	Unreadable,
	Excluded,
	OtherBuild,
}

fn read_session(text: &str, cfg_min_build: Option<f64>, builds: (Option<i64>, Option<i64>), exclude: &dyn Fn(&str) -> bool) -> Read {
	let Ok(rec) = parse_json(text) else { return Read::Unreadable };
	if !matches!(rec.get("schema").as_num(), Some(1.0) | Some(2.0)) || !rec.get("events").is_arr() {
		return Read::Unreadable;
	}
	let build = rec.get("build").as_num().filter(|n| n.is_finite()).map_or(0, |n| n as i64);
	if cfg_min_build.is_some_and(|m| (build as f64) < m) || builds.0.is_some_and(|b| build < b) || builds.1.is_some_and(|b| build > b) {
		return Read::OtherBuild;
	}
	let head = Head::of(&rec);
	if exclude(&head.contributor) {
		return Read::Excluded;
	}
	// The session's own map frames (the live client's): uiMap -> (continent, left, right, top, bottom).
	let mut frames: FxHashMap<i64, (u8, f64, f64, f64, f64)> = FxHashMap::default();
	for (m, f) in rec.get("maps").entries() {
		let n = |k: &str| f.get(k).as_num().filter(|x| x.is_finite());
		if let (Ok(m), Some(c), Some(l), Some(r), Some(t), Some(b)) = (m.parse::<i64>(), n("c"), n("left"), n("right"), n("top"), n("bottom")) {
			if (0.0..=255.0).contains(&c) && l != r && t != b {
				frames.insert(m, (c as u8, l, r, t, b));
			}
		}
	}
	let mut crumbs = Vec::new();
	let (mut subzone, mut flipped) = (None::<String>, false);
	for ev in rec.get("events").items() {
		if ev.get("e").as_str() == Some("zone") {
			let now = ev.get("subzone").as_str().map(str::to_string);
			if now.is_some() && subzone.is_some() && now != subzone {
				flipped = true;
			}
			if now.is_some() {
				subzone = now;
			}
			continue;
		}
		if ev.get("e").as_str() != Some("pos") {
			continue;
		}
		let num = |k: &str| ev.get(k).as_num().filter(|x| x.is_finite());
		let (Some(t), Some(m), Some(x), Some(y)) = (num("t"), num("map"), num("x"), num("y")) else { continue };
		let Some(&(c, l, r, top, b)) = frames.get(&(m as i64)) else { continue };
		let flags = num("flags").map_or(0, |f| f as u8 & !SUBZONE_FLIP) | if flipped { SUBZONE_FLIP } else { 0 };
		flipped = false;
		crumbs.push(Crumb { t: t as f32, wx: (top + (b - top) * (y / 100.0)) as f32, wy: (l + (r - l) * (x / 100.0)) as f32, c, flags });
	}
	Read::Session(Sess { head, build, crumbs })
}

/// A tile's key: continent, column, row.
fn tile_key(c: u8, col: i64, row: i64) -> u32 {
	((c as u32) << 16) | ((col as u32 & 0xff) << 8) | (row as u32 & 0xff)
}

/// What one voter walked in one tile (bits: once per voter).
struct Mine {
	ground: Vec<u64>,
	tight: Vec<u64>,
	door: Vec<u64>,
	subzone: Vec<u64>,
	/// per column, a bit per direction stepped; on a tight line
	steps: Vec<u8>,
	tight_steps: Vec<u8>,
}

impl Mine {
	fn new() -> Mine {
		Mine { ground: vec![0; COLUMNS / 64], tight: vec![0; COLUMNS / 64], door: vec![0; COLUMNS / 64], subzone: vec![0; COLUMNS / 64], steps: vec![0; COLUMNS], tight_steps: vec![0; COLUMNS] }
	}
}

/// Everyone's counts in one tile.
pub struct Tile {
	pub ground: Vec<u8>,
	pub tight: Vec<u8>,
	pub door: Vec<u8>,
	pub subzone: Vec<u8>,
	/// per column * 8 + direction; on tight lines
	pub steps: Vec<u8>,
	pub tight_steps: Vec<u8>,
}

impl Tile {
	fn new() -> Tile {
		Tile { ground: vec![0; COLUMNS], tight: vec![0; COLUMNS], door: vec![0; COLUMNS], subzone: vec![0; COLUMNS], steps: vec![0; COLUMNS * 8], tight_steps: vec![0; COLUMNS * 8] }
	}
}

fn set(bits: &mut [u64], k: usize) {
	bits[k >> 6] |= 1 << (k & 63);
}

/// The column of a world point: tile key and column k.
fn column(c: u8, wx: f64, wy: f64) -> (u32, usize, i64, i64) {
	let (col, row, i, j) = cell_of(wx, wy);
	(tile_key(c, col, row), (j as usize) * TILE_CELLS + i as usize, col * TILE_CELLS as i64 + i, row * TILE_CELLS as i64 + j)
}

/// Draws one voter's sessions onto its tiles.
fn walk(sessions: &[&Sess], mine: &mut FxHashMap<u32, Mine>) {
	for s in sessions {
		for w in s.crumbs.windows(2) {
			let (a, b) = (w[0], w[1]);
			if a.c != b.c || (a.flags | b.flags) & (SWIMMING | FLYING | DEAD) != 0 {
				continue;
			}
			let (dx, dy) = ((b.wx - a.wx) as f64, (b.wy - a.wy) as f64);
			let d = dx.hypot(dy);
			let dt = (b.t - a.t) as f64;
			if d > GROUND_MAX || dt <= 0.0 || d / dt > SPEED_MAX {
				continue;
			}
			let tight = d <= TIGHT_MAX;
			if tight && (a.flags ^ b.flags) & INDOORS != 0 {
				let (key, k, _, _) = column(a.c, a.wx as f64 + dx / 2.0, a.wy as f64 + dy / 2.0);
				set(&mut mine.entry(key).or_insert_with(Mine::new).door, k);
			}
			if tight && b.flags & SUBZONE_FLIP != 0 {
				let (key, k, _, _) = column(a.c, a.wx as f64 + dx / 2.0, a.wy as f64 + dy / 2.0);
				set(&mut mine.entry(key).or_insert_with(Mine::new).subzone, k);
			}
			let n = d.ceil().max(1.0) as usize;
			let mut prev: Option<(u32, usize, i64, i64)> = None;
			for step in 0..=n {
				let f = step as f64 / n as f64;
				let cur = column(a.c, a.wx as f64 + dx * f, a.wy as f64 + dy * f);
				if prev.is_some_and(|p| p.2 == cur.2 && p.3 == cur.3) {
					continue;
				}
				let m = mine.entry(cur.0).or_insert_with(Mine::new);
				set(&mut m.ground, cur.1);
				if tight {
					set(&mut m.tight, cur.1);
				}
				if let Some(p) = prev.filter(|_| d <= STEP_MAX) {
					let (di, dj) = ((cur.2 - p.2) as i32, (cur.3 - p.3) as i32);
					if let Some(dir) = DIRS.iter().position(|&(x, y)| x == di && y == dj) {
						let m = mine.entry(p.0).or_insert_with(Mine::new);
						m.steps[p.1] |= 1 << dir;
						if tight {
							m.tight_steps[p.1] |= 1 << dir;
						}
					}
				}
				prev = Some(cur);
			}
		}
	}
}

/// Adds one voter's tiles to everyone's.
fn add(all: &mut FxHashMap<u32, Tile>, mine: FxHashMap<u32, Mine>) {
	for (key, m) in mine {
		let t = all.entry(key).or_insert_with(Tile::new);
		for k in 0..COLUMNS {
			let bit = |b: &[u64]| b[k >> 6] >> (k & 63) & 1 == 1;
			if bit(&m.ground) {
				t.ground[k] = t.ground[k].saturating_add(1);
			}
			if bit(&m.tight) {
				t.tight[k] = t.tight[k].saturating_add(1);
			}
			if bit(&m.door) {
				t.door[k] = t.door[k].saturating_add(1);
			}
			if bit(&m.subzone) {
				t.subzone[k] = t.subzone[k].saturating_add(1);
			}
			for (bits, out) in [(m.steps[k], &mut t.steps), (m.tight_steps[k], &mut t.tight_steps)] {
				for dir in (0..8).filter(|d| bits >> d & 1 == 1) {
					out[k * 8 + dir] = out[k * 8 + dir].saturating_add(1);
				}
			}
		}
	}
}

/// A tile's file.
pub fn encode_tile(key: u32, t: &Tile) -> Vec<u8> {
	let mut raw = Vec::with_capacity(16 + 4 * COLUMNS + 4);
	raw.extend_from_slice(MAGIC);
	raw.extend_from_slice(&VERSION.to_le_bytes());
	raw.extend_from_slice(&(key >> 16).to_le_bytes());
	raw.extend_from_slice(&(((key >> 8) & 0xff) as u16).to_le_bytes());
	raw.extend_from_slice(&((key & 0xff) as u16).to_le_bytes());
	raw.extend_from_slice(&t.ground);
	raw.extend_from_slice(&t.tight);
	raw.extend_from_slice(&t.door);
	raw.extend_from_slice(&t.subzone);
	let steps: Vec<(usize, u8, u8)> = t.steps.iter().enumerate().filter(|(_, v)| **v > 0).map(|(x, v)| (x, *v, t.tight_steps[x])).collect();
	raw.extend_from_slice(&(steps.len() as u32).to_le_bytes());
	for (x, v, tv) in steps {
		raw.extend_from_slice(&((x / 8) as u16).to_le_bytes());
		raw.push((x % 8) as u8);
		raw.push(v);
		raw.push(tv);
	}
	let mut z = flate2::write::GzEncoder::new(Vec::new(), flate2::Compression::default());
	z.write_all(&raw).expect("gzip to memory");
	z.finish().expect("gzip to memory")
}

/// What a run read and counted (index.json): no contributor, cohort or character.
pub struct Summary {
	pub files: usize,
	pub sessions: usize,
	pub counted_sessions: usize,
	pub voters: usize,
	pub counted_voters: usize,
	pub merged: usize,
	pub unreadable: usize,
	pub excluded: usize,
	pub other_build: usize,
	pub tiles: usize,
	/// client build -> counted sessions
	pub builds: std::collections::BTreeMap<i64, usize>,
	pub newest_received: f64,
	pub verdicts: Option<String>,
}

fn index_json(s: &Summary, o: &Options, tiles: &[u32]) -> String {
	let mut by_c: std::collections::BTreeMap<u32, Vec<String>> = std::collections::BTreeMap::new();
	for key in tiles {
		by_c.entry(key >> 16).or_default().push(format!("{}_{}", (key >> 8) & 0xff, key & 0xff));
	}
	let j = serde_json::json!({
		"format": VERSION,
		"rules": { "groundMax": GROUND_MAX, "tightMax": TIGHT_MAX, "stepMax": STEP_MAX, "speedMax": SPEED_MAX, "builds": [o.builds.0, o.builds.1] },
		"files": s.files,
		"sessions": s.sessions,
		"countedSessions": s.counted_sessions,
		"voters": s.voters,
		"countedVoters": s.counted_voters,
		"merged": s.merged,
		"unreadable": s.unreadable,
		"excluded": s.excluded,
		"otherBuild": s.other_build,
		"builds": s.builds.iter().map(|(b, n)| (b.to_string(), serde_json::json!(n))).collect::<serde_json::Map<_, _>>(),
		"newestReceived": s.newest_received,
		"verdicts": s.verdicts,
		"continents": by_c.iter().map(|(c, t)| (c.to_string(), serde_json::json!(t))).collect::<serde_json::Map<_, _>>(),
	});
	serde_json::to_string_pretty(&j).expect("index.json") + "\n"
}

/// Reads the archive (`jobs` threads), counts and writes `<out>/`. -> what was read and counted.
pub fn run(o: &Options, log: &dyn Fn(&str)) -> Result<Summary, String> {
	let cfg = read_config(&o.archive)?;
	let verdicts = match &o.verdicts {
		Some(f) => read_verdicts(f)?,
		None => Verdicts::default(),
	};
	let files = session_files(&o.archive)?;
	let excluded = |c: &str| cfg.exclude.contains(c) || verdicts.out.contains(c);
	let jobs = o.jobs.max(1);
	let per = files.len().div_ceil(jobs).max(1);
	let read: Vec<Vec<Read>> = std::thread::scope(|sc| {
		let handles: Vec<_> = files
			.chunks(per)
			.map(|part| {
				let excluded = &excluded;
				let dir = &o.archive;
				let (min_build, builds) = (cfg.min_build, o.builds);
				sc.spawn(move || {
					part.iter()
						.map(|f| match std::fs::read_to_string(dir.join(f)) {
							Ok(text) => read_session(&text, min_build, builds, excluded),
							Err(_) => Read::Unreadable,
						})
						.collect::<Vec<Read>>()
				})
			})
			.collect();
		handles.into_iter().map(|h| h.join().expect("archive reader")).collect()
	});
	let mut s = Summary {
		files: files.len(),
		sessions: 0,
		counted_sessions: 0,
		voters: 0,
		counted_voters: 0,
		merged: 0,
		unreadable: 0,
		excluded: 0,
		other_build: 0,
		tiles: 0,
		builds: Default::default(),
		newest_received: 0.0,
		verdicts: verdicts.generated.clone(),
	};
	let mut sess: Vec<Sess> = Vec::new();
	for r in read.into_iter().flatten() {
		match r {
			Read::Session(x) => sess.push(x),
			Read::Unreadable => s.unreadable += 1,
			Read::Excluded => s.excluded += 1,
			Read::OtherBuild => s.other_build += 1,
		}
	}
	s.sessions = sess.len();
	log(&format!("{} session files: {} read, {} excluded, {} of other builds, {} unreadable", s.files, s.sessions, s.excluded, s.other_build, s.unreadable));
	let mut heads: Vec<Head> = sess.iter().map(|x| x.head.clone()).collect();
	let counts = establish_heads(&mut heads, cfg.establish);
	let Voters { sess_voter, voters: nv, merged } = voters(&heads, &verdicts.person);
	s.voters = nv;
	s.merged = merged;
	let mut by_voter: Vec<Vec<&Sess>> = (0..nv).map(|_| Vec::new()).collect();
	for (i, x) in sess.iter().enumerate() {
		s.newest_received = s.newest_received.max(x.head.received.unwrap_or(0.0));
		if counts[i] {
			s.counted_sessions += 1;
			*s.builds.entry(x.build).or_default() += 1;
			by_voter[sess_voter[i]].push(x);
		}
	}
	s.counted_voters = by_voter.iter().filter(|v| !v.is_empty()).count();
	log(&format!("{} counted sessions of {} counted voters ({} voters, {} merged into another)", s.counted_sessions, s.counted_voters, s.voters, s.merged));
	let mut all: FxHashMap<u32, Tile> = FxHashMap::default();
	for list in by_voter.iter().filter(|v| !v.is_empty()) {
		let mut mine = FxHashMap::default();
		walk(list, &mut mine);
		add(&mut all, mine);
	}
	let mut keys: Vec<u32> = all.keys().copied().collect();
	keys.sort_unstable();
	s.tiles = keys.len();
	write_out(&o.out, &all, &keys)?;
	std::fs::write(o.out.join("index.json"), index_json(&s, o, &keys)).map_err(|e| format!("{}: {e}", o.out.display()))?;
	Ok(s)
}

fn write_out(out: &Path, all: &FxHashMap<u32, Tile>, keys: &[u32]) -> Result<(), String> {
	for key in keys {
		let dir = out.join((key >> 16).to_string());
		std::fs::create_dir_all(&dir).map_err(|e| format!("{}: {e}", dir.display()))?;
		let f = dir.join(format!("{}_{}.walk.gz", (key >> 8) & 0xff, key & 0xff));
		std::fs::write(&f, encode_tile(*key, &all[key])).map_err(|e| format!("{}: {e}", f.display()))?;
	}
	Ok(())
}

#[cfg(test)]
mod tests {
	use super::*;

	/// A frame of 1000 x 1000 yd on continent 0 whose map percent is yards / 10 from its top-left corner (wx 0, wy 0).
	const MAPS: &str = r#"{"1":{"c":0,"left":0,"right":-1000,"top":0,"bottom":-1000}}"#;

	fn session(dir: &Path, name: &str, contributor: &str, crumbs: &[(f64, f64, f64, u8)]) {
		let events: Vec<String> = crumbs.iter().map(|(t, x, y, f)| format!(r#"{{"t":{t},"e":"pos","map":1,"x":{x},"y":{y},"flags":{f}}}"#)).collect();
		let text = format!(r#"{{"schema":2,"session":"{name}","contributor":"{contributor}","build":71139,"maps":{MAPS},"events":[{}]}}"#, events.join(","));
		std::fs::write(dir.join(format!("{name}.json")), text).unwrap();
	}

	fn archive(tag: &str) -> PathBuf {
		let dir = std::env::temp_dir().join(format!("forge-walked-{tag}-{}", std::process::id()));
		let _ = std::fs::remove_dir_all(&dir);
		std::fs::create_dir_all(&dir).unwrap();
		dir
	}

	fn tile(out: &Path) -> Vec<u8> {
		let mut f = std::fs::read_dir(out.join("0")).unwrap().flatten().map(|e| e.path()).collect::<Vec<_>>();
		f.sort();
		let mut raw = Vec::new();
		std::io::Read::read_to_end(&mut flate2::read::GzDecoder::new(&std::fs::read(&f[0]).unwrap()[..]), &mut raw).unwrap();
		raw
	}

	fn opts(dir: &Path) -> Options {
		Options { archive: dir.to_path_buf(), verdicts: None, out: dir.join("out"), builds: (None, None), jobs: 2 }
	}

	// The ground under a walk east along wx = -105 (map y 10.5) from wy -101 to -119: its columns.
	fn walked_column(raw: &[u8], wx: f64, wy: f64) -> (u8, u8, u8) {
		let (_, _, i, j) = cell_of(wx, wy);
		let k = j as usize * TILE_CELLS + i as usize;
		(raw[16 + k], raw[16 + COLUMNS + k], raw[16 + 2 * COLUMNS + k])
	}

	#[test]
	fn a_column_counts_each_established_person_once_and_never_an_unestablished_or_excluded_one() {
		let dir = archive("people");
		let walk = [(0.0, 10.1, 10.5, 0u8), (1.0, 10.5, 10.5, 0), (2.0, 10.9, 10.5, 0), (3.0, 11.9, 10.5, 0)];
		session(&dir, "a1", "sent-a", &walk);
		session(&dir, "a2", "sent-a", &walk); // the same person again
		session(&dir, "b", "sent-b", &walk);
		session(&dir, "c", "local", &walk);
		session(&dir, "d", "anon-0123456789abcdef", &walk); // nobody vouched: never counts
		session(&dir, "e", "sent-e", &walk);
		std::fs::write(dir.join("config.json"), r#"{"exclude":["sent-e"]}"#).unwrap();
		let s = run(&opts(&dir), &|_| {}).unwrap();
		assert_eq!((s.sessions, s.excluded, s.counted_sessions, s.counted_voters), (5, 1, 4, 3));
		let raw = tile(&dir.join("out"));
		// wy -105 (x 10.5): every 4 yd step is a tight line; ground and tight 3 voters, no door
		assert_eq!(walked_column(&raw, -105.0, -105.0), (3, 3, 0));
		// wy -115 lies on the 10 yd step from x 10.9 to 11.9: ground and tight
		assert_eq!(walked_column(&raw, -105.0, -115.0), (3, 3, 0));
		// beside the line nobody walked
		assert_eq!(walked_column(&raw, -110.0, -105.0), (0, 0, 0));
		std::fs::remove_dir_all(&dir).unwrap();
	}

	#[test]
	fn long_rides_and_swims_are_not_walked_and_a_flip_of_the_indoors_flag_marks_a_door() {
		let dir = archive("rides");
		// 0 -> 1: 30 yd in 1 s (a ride); 1 -> 2 -> 3: swimming; 3 -> 4: 20 yd on foot (ground, not tight); 4 -> 5:
		// 4 yd into a building (a door at its middle)
		let walk = [(0.0, 10.0, 20.0, 0u8), (1.0, 13.0, 20.0, 0), (5.0, 14.0, 20.0, 2), (6.0, 14.0, 20.0, 0), (10.0, 16.0, 20.0, 0), (12.0, 16.4, 20.0, 4)];
		for who in ["sent-a", "sent-b", "sent-c"] {
			session(&dir, who, who, &walk);
		}
		run(&opts(&dir), &|_| {}).unwrap();
		let raw = tile(&dir.join("out"));
		assert_eq!(walked_column(&raw, -200.0, -115.0), (0, 0, 0), "the ride");
		assert_eq!(walked_column(&raw, -200.0, -135.0), (0, 0, 0), "the swim");
		assert_eq!(walked_column(&raw, -200.0, -150.0), (3, 0, 0), "a 20 yd walk is ground, not tight");
		assert_eq!(walked_column(&raw, -200.0, -162.0).2, 3, "the door");
		std::fs::remove_dir_all(&dir).unwrap();
	}

	#[test]
	fn a_subzone_change_between_two_breadcrumbs_marks_its_line_s_middle() {
		let dir = archive("subzone");
		// along wy at map y 40 (wx -400): the subzone goes from the village to the inn between x 10 and 10.4
		for who in ["sent-a", "sent-b", "sent-c"] {
			let text = format!(
				r#"{{"schema":2,"session":"{who}","contributor":"{who}","build":71139,"maps":{MAPS},"events":[{{"t":0,"e":"zone","map":1,"x":9.6,"y":40,"zone":"Elwynn","subzone":"Goldshire"}},{{"t":0,"e":"pos","map":1,"x":9.6,"y":40,"flags":0}},{{"t":1,"e":"pos","map":1,"x":10.0,"y":40,"flags":0}},{{"t":1.5,"e":"zone","map":1,"x":10.2,"y":40,"zone":"Elwynn","subzone":"Lion's Pride Inn"}},{{"t":2,"e":"pos","map":1,"x":10.4,"y":40,"flags":0}}]}}"#
			);
			std::fs::write(dir.join(format!("{who}.json")), text).unwrap();
		}
		run(&opts(&dir), &|_| {}).unwrap();
		let raw = tile(&dir.join("out"));
		let sub = |wx: f64, wy: f64| {
			let (_, _, i, j) = cell_of(wx, wy);
			raw[16 + 3 * COLUMNS + j as usize * TILE_CELLS + i as usize]
		};
		assert_eq!(sub(-400.0, -102.0), 3, "the line from x 10 to 10.4 (wy -100 to -104): its middle");
		assert_eq!(sub(-400.0, -98.0), 0, "the line before the change");
		std::fs::remove_dir_all(&dir).unwrap();
	}

	#[test]
	fn steps_count_the_direction_walked_so_a_way_only_walked_down_is_one_way() {
		let dir = archive("steps");
		// east only (wy decreasing: i increasing, DIRS[0] = (1, 0)): a 10 yd line (tight), then a 20 yd one (not)
		let walk = [(0.0, 10.0, 30.0, 0u8), (2.0, 11.0, 30.0, 0), (6.0, 13.0, 30.0, 0)];
		for who in ["sent-a", "sent-b", "sent-c"] {
			session(&dir, who, who, &walk);
		}
		run(&opts(&dir), &|_| {}).unwrap();
		let raw = tile(&dir.join("out"));
		let at = 16 + 4 * COLUMNS;
		let n = u32::from_le_bytes(raw[at..at + 4].try_into().unwrap()) as usize;
		let steps: Vec<(u16, u8, u8, u8)> = (0..n).map(|x| raw[at + 4 + 5 * x..at + 9 + 5 * x].to_vec()).map(|e| (u16::from_le_bytes([e[0], e[1]]), e[2], e[3], e[4])).collect();
		assert!(!steps.is_empty());
		assert!(steps.iter().all(|&(_, dir, voters, _)| dir == 0 && voters == 3), "{steps:?}");
		// the tight line's steps (wy -100 to -110) count as tight, the long line's (wy -110 to -130) don't
		let (_, _, i, j) = cell_of(-300.0, -105.0);
		let k = (j as usize * TILE_CELLS + i as usize) as u16;
		assert_eq!(steps.iter().find(|s| s.0 == k).map(|s| s.3), Some(3));
		let (_, _, i, j) = cell_of(-300.0, -120.0);
		let k = (j as usize * TILE_CELLS + i as usize) as u16;
		assert_eq!(steps.iter().find(|s| s.0 == k).map(|s| s.3), Some(0));
		std::fs::remove_dir_all(&dir).unwrap();
	}
}
