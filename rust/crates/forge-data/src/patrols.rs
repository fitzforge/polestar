//! Patrol lines: the walk a named mob makes (or the route an escort takes), from the sources'
//! waypoints, kept for the Codex only where players' recordings show the mob on it.
//!
//! The data build gathers every path the sources give for an NPC with at most [`MAX_SPAWNS`]
//! spawn points into `data/forever/patrols.json`: `{ npc: { at: [[c, x, y]...], tdb|questie|cmangos|escort:
//! [[c, closed, x, y, x, y...]...] } }` in world yards (continent, world x, world y; `closed` 1 for
//! a walk that loops back to its start, 0 for one that ends: an escort, a walk back and forth). The
//! sources: the Forever TDB's `waypoint_path_node` (the creature's spawn path, else its template's),
//! QuestieDB's npc `waypoints`, CMaNGOS classic-db's `creature_movement` (by spawn, else the
//! template's path 0) and its `script_waypoint` escort routes (`escort`). Most TDB and QuestieDB
//! paths come from the same 1.12 server databases as CMaNGOS's, so they are no second source for one
//! another: players' recordings are.
//!
//! `forge data codex --recordings` scores each NPC's paths on the sessions that count
//! (codex/recorded.rs, `patrols`): per source the people who met the mob (a `unit` sighting or a
//! `kill`, at the player's position), the people within [`NEAR_YD`] of the line, those of them
//! [`ALONG_YD`] or more from every spawn (met out on the walk, not where it starts), and the people
//! farther than [`FAR_YD`] from both the line and the spawns. The Codex merge ([`pick`],
//! [`codex_paths`]) keeps the source the recordings back best, only when `minVoters` people were near
//! the line and as many along it, and no more than [`FAR_SHARE`] of those who met it (with at least
//! `minVoters`) were far from it; the kept paths are thinned to [`THIN_YD`] and those under
//! [`MIN_EXTENT_YD`] across (the spawn marker covers them) left out.

use forge_guide::js::{Obj, V};
use rustc_hash::FxHashMap;

use crate::codex::spawns::{frame_of, Spawn};
use crate::jsv::{hypot, math_round};

/// NPCs with more spawn points than this walk where their many spawns already show.
pub const MAX_SPAWNS: usize = 3;
/// A sighting within this of the line is on it (yards): the position is the player's, not the mob's.
pub const NEAR_YD: f64 = 50.0;
/// A sighting this far from every spawn (yards) met the mob out on its walk.
pub const ALONG_YD: f64 = 80.0;
/// A sighting farther than this from both the line and the spawns (yards) says the mob walks elsewhere.
pub const FAR_YD: f64 = 150.0;
/// More than this share of the people who met the mob far from the line rules the line out.
pub const FAR_SHARE: f64 = 0.1;
/// The kept line's points stay within this of the source's (yards).
pub const THIN_YD: f64 = 5.0;
/// A line less than this across (yards) is left out: the spawn marker covers it.
pub const MIN_EXTENT_YD: f64 = 100.0;
/// The sources in the order a tie goes (the Forever TDB first).
pub const SOURCES: [&str; 4] = ["tdb", "questie", "cmangos", "escort"];

/// One path in world yards.
#[derive(Clone, Debug, PartialEq)]
pub struct Walk {
	pub c: f64,
	pub closed: bool,
	pub pts: Vec<(f64, f64)>,
}

fn tenth(v: f64) -> f64 {
	let r = math_round(v * 10.0) / 10.0;
	if r == 0.0 {
		0.0
	} else {
		r
	}
}

impl Walk {
	/// `[c, closed, x, y, x, y...]`, a tenth of a yard.
	pub fn to_v(&self) -> V {
		let mut out = vec![self.c, if self.closed { 1.0 } else { 0.0 }];
		for &(x, y) in &self.pts {
			out.push(tenth(x));
			out.push(tenth(y));
		}
		crate::jsv::nums(&out)
	}

	pub fn of(v: &V) -> Option<Walk> {
		let n = v.len();
		if n < 6 || n % 2 != 0 {
			return None;
		}
		let pts = (2..n).step_by(2).map(|i| (v.num_at(i), v.num_at(i + 1))).collect();
		Some(Walk { c: v.num_at(0), closed: v.num_at(1) == 1.0, pts })
	}

	/// The segments, the closing one included for a loop.
	fn segments(&self) -> impl Iterator<Item = ((f64, f64), (f64, f64))> + '_ {
		let close = (self.closed && self.pts.len() > 2).then(|| (self.pts[self.pts.len() - 1], self.pts[0]));
		self.pts.windows(2).map(|w| (w[0], w[1])).chain(close)
	}

	/// Yards from (x, y) to the line.
	pub fn distance(&self, x: f64, y: f64) -> f64 {
		self.segments().map(|(a, b)| seg_distance((x, y), a, b)).fold(f64::INFINITY, f64::min)
	}

	/// The larger side of its bounding box, yards.
	pub fn extent(&self) -> f64 {
		let (mut x0, mut x1, mut y0, mut y1) = (f64::INFINITY, f64::NEG_INFINITY, f64::INFINITY, f64::NEG_INFINITY);
		for &(x, y) in &self.pts {
			(x0, x1, y0, y1) = (x0.min(x), x1.max(x), y0.min(y), y1.max(y));
		}
		(x1 - x0).max(y1 - y0)
	}

	/// The line within `eps` yards of this one with the fewest points (Douglas-Peucker); a loop keeps
	/// its start and is still closed.
	pub fn thin(&self, eps: f64) -> Walk {
		let mut pts = self.pts.clone();
		if self.closed {
			pts.push(self.pts[0]);
		}
		let mut keep = vec![false; pts.len()];
		let (first, last) = (0, pts.len() - 1);
		keep[first] = true;
		keep[last] = true;
		let mut stack = vec![(first, last)];
		while let Some((a, b)) = stack.pop() {
			let (mut far, mut at) = (0.0, 0);
			for i in a + 1..b {
				let d = seg_distance(pts[i], pts[a], pts[b]);
				if d > far {
					(far, at) = (d, i);
				}
			}
			if far > eps {
				keep[at] = true;
				stack.push((a, at));
				stack.push((at, b));
			}
		}
		let mut out: Vec<(f64, f64)> = pts.iter().zip(&keep).filter(|(_, k)| **k).map(|(p, _)| *p).collect();
		if self.closed {
			out.pop();
		}
		Walk { c: self.c, closed: self.closed, pts: out }
	}
}

fn seg_distance(p: (f64, f64), a: (f64, f64), b: (f64, f64)) -> f64 {
	let (dx, dy) = (b.0 - a.0, b.1 - a.1);
	let l = dx * dx + dy * dy;
	let t = if l == 0.0 { 0.0 } else { (((p.0 - a.0) * dx + (p.1 - a.1) * dy) / l).clamp(0.0, 1.0) };
	hypot(p.0 - a.0 - t * dx, p.1 - a.1 - t * dy)
}

/// Paths a source gives twice for one NPC (a template path every spawn walks) once.
pub fn push_unique(list: &mut Vec<Walk>, w: Walk) {
	if w.pts.len() >= 2 && !list.contains(&w) {
		list.push(w);
	}
}

/// QuestieDB's npc `waypoints` (`{ [area] = { { {x, y}... }... } }`, zone percent) in world yards:
/// `to_map` names the UiMap and frame of an area, `to_world` places a map point.
pub fn questie_walks(waypoints: &V, to_map: &dyn Fn(f64) -> Option<(i64, &'static str)>, to_world: &dyn Fn(i64, &str, f64, f64) -> Option<(f64, f64, f64)>) -> Vec<Walk> {
	use crate::jsv::{lua_get_i, lua_list, lua_pairs};
	let mut out = Vec::new();
	for (area, paths) in lua_pairs(waypoints) {
		let Some((map, f)) = to_map(area.num()) else { continue };
		for path in lua_list(&paths) {
			let mut pts = Vec::new();
			let mut c = None;
			for p in lua_list(&path) {
				let (x, y) = (lua_get_i(&p, 1).num(), lua_get_i(&p, 2).num());
				if !(x >= 0.0 && y >= 0.0) {
					continue;
				}
				let Some((pc, wx, wy)) = to_world(map, f, x, y) else { continue };
				c = Some(pc);
				pts.push((wx, wy));
			}
			if let Some(c) = c {
				// A creature on a waypoint path walks it round and round: from its last point back to the first.
				push_unique(&mut out, Walk { c, closed: pts.len() > 2, pts });
			}
		}
	}
	out
}

/// patrols.json: for every NPC of `npcs` (npcs.json's records) with 1 to [`MAX_SPAWNS`] spawn places
/// (`places`: its spawns in world yards; points within 50 yd are one place) and a path in any source,
/// its places (`at`) and each source's walks, in NPC id order.
pub fn gather(npcs: &Obj, places: &dyn Fn(&V) -> Vec<(f64, f64, f64)>, sources: &[(&str, &dyn Fn(i64) -> Vec<Walk>)]) -> V {
	let mut ids: Vec<(i64, String)> = npcs.keys().iter().filter_map(|k| k.parse::<i64>().ok().map(|n| (n, k.to_string()))).collect();
	ids.sort();
	let out = Obj::new();
	for (id, key) in ids {
		let mut at: Vec<(f64, f64, f64)> = Vec::new();
		for p in places(&npcs.get(&key).get("spawns")) {
			if !at.iter().any(|a| a.0 == p.0 && hypot(a.1 - p.1, a.2 - p.2) <= 50.0) {
				at.push(p);
			}
		}
		if at.is_empty() || at.len() > MAX_SPAWNS {
			continue;
		}
		let e = Obj::new();
		for (name, walks) in sources {
			let ws = walks(id);
			if !ws.is_empty() {
				e.set(name, V::from(ws.iter().map(Walk::to_v).collect::<Vec<V>>()));
			}
		}
		if e.keys().is_empty() {
			continue;
		}
		e.set("at", V::from(at.iter().map(|&(c, x, y)| crate::jsv::nums(&[c, tenth(x), tenth(y)])).collect::<Vec<V>>()));
		out.set(&key, V::Obj(e));
	}
	V::Obj(out)
}

/// A map point the recordings give (the client's UiMap) in world yards: its Forever frame, else its
/// Era frame (map-frames.json's sets).
pub fn map_to_world(frames: &V, map: f64, x: f64, y: f64) -> Option<(f64, f64, f64)> {
	let fr = frame_of(frames, map, false).or_else(|| frame_of(frames, map, true))?;
	Some((fr.c, fr.top + (y / 100.0) * (fr.bottom - fr.top), fr.left + (x / 100.0) * (fr.right - fr.left)))
}

/// One NPC's paths and spawns, for scoring sightings.
pub struct NpcPaths {
	pub at: Vec<(f64, f64, f64)>,
	pub sources: Vec<(String, Vec<Walk>)>,
}

/// patrols.json, ready for scoring.
pub struct Index {
	pub npcs: FxHashMap<i64, NpcPaths>,
}

/// What one person's sightings of an NPC showed for one source's line (bits).
pub const SEEN: u8 = 1;
pub const NEAR: u8 = 2;
pub const ALONG: u8 = 4;
pub const FAR: u8 = 8;

impl Index {
	pub fn new(patrols: &V) -> Index {
		let mut npcs = FxHashMap::default();
		for (id, e) in patrols.entries() {
			let Ok(id) = id.parse::<i64>() else { continue };
			let at = e.get("at").items().iter().map(|p| (p.num_at(0), p.num_at(1), p.num_at(2))).collect();
			let sources: Vec<(String, Vec<Walk>)> =
				SOURCES.iter().filter_map(|s| Some((s.to_string(), e.get(s).items().iter().filter_map(Walk::of).collect::<Vec<_>>())).filter(|(_, w)| !w.is_empty())).collect();
			if !sources.is_empty() {
				npcs.insert(id, NpcPaths { at, sources });
			}
		}
		Index { npcs }
	}

	/// One sighting of `npc` at world (c, x, y): per source of its paths, the bits it sets.
	pub fn mark(&self, npc: i64, c: f64, x: f64, y: f64) -> Vec<(usize, u8)> {
		let Some(n) = self.npcs.get(&npc) else { return Vec::new() };
		let spawn = n.at.iter().filter(|s| s.0 == c).map(|s| hypot(s.1 - x, s.2 - y)).fold(f64::INFINITY, f64::min);
		let mut out = Vec::new();
		for (i, (_, walks)) in n.sources.iter().enumerate() {
			let mine: Vec<&Walk> = walks.iter().filter(|w| w.c == c).collect();
			if mine.is_empty() {
				continue;
			}
			let d = mine.iter().map(|w| w.distance(x, y)).fold(f64::INFINITY, f64::min);
			// A path's own start counts as a spawn: a source's spawn may lie off the merged spawns.
			let spawn = mine.iter().map(|w| hypot(w.pts[0].0 - x, w.pts[0].1 - y)).fold(spawn, f64::min);
			let mut bits = SEEN;
			if d <= NEAR_YD {
				bits |= NEAR;
				if spawn >= ALONG_YD {
					bits |= ALONG;
				}
			} else if d > FAR_YD && spawn > FAR_YD {
				bits |= FAR;
			}
			out.push((i, bits));
		}
		out
	}
}

/// The recorded scores of one NPC (`{ source: [seen, near, along, far] }`, people) -> the source to
/// draw, if any: `min` people near the line and as many along it, and not ruled out by people far
/// from it; the best backed of those, ties in [`SOURCES`] order.
pub fn pick(scores: &V, min: usize) -> Option<&'static str> {
	let min = min.max(1) as f64;
	let mut best: Option<(&'static str, f64)> = None;
	for s in SOURCES {
		let v = scores.get(s);
		if !v.is_arr() {
			continue;
		}
		let (seen, near, along, far) = (v.num_at(0), v.num_at(1), v.num_at(2), v.num_at(3));
		if near < min || along < min || (far >= min && far > FAR_SHARE * seen) {
			continue;
		}
		let score = near + along - 2.0 * far;
		if best.is_none_or(|(_, b)| score > b) {
			best = Some((s, score));
		}
	}
	best.map(|(s, _)| s)
}

/// The Codex's paths of an NPC from `source`'s walks: thinned, at least [`MIN_EXTENT_YD`] across, on
/// the smallest of its Codex spawn maps whose frame holds the whole line (Steelsnap's Thousand Needles,
/// not the Barrens frame that overlaps it), as `[{ kind: "w"|"e", closed, map, f, pts: [x, y...] }]` in
/// map percent to a tenth.
pub fn codex_paths(walks: &[Walk], source: &str, spawns: &[Spawn], frames: &V) -> V {
	let out: Vec<V> = walks
		.iter()
		.filter(|w| w.extent() >= MIN_EXTENT_YD)
		.filter_map(|w| {
			let t = w.thin(THIN_YD);
			let (s, pct, _) = spawns
				.iter()
				.filter_map(|s| {
					let fr = frame_of(frames, s.map, s.era).filter(|fr| fr.c == w.c)?;
					let pct: Vec<(f64, f64)> = t.pts.iter().map(|&(x, y)| ((y - fr.left) / (fr.right - fr.left) * 100.0, (x - fr.top) / (fr.bottom - fr.top) * 100.0)).collect();
					let inside = pct.iter().all(|&(x, y)| (0.0..=100.0).contains(&x) && (0.0..=100.0).contains(&y));
					inside.then(|| (s, pct, ((fr.right - fr.left) * (fr.bottom - fr.top)).abs()))
				})
				.min_by(|a, b| a.2.total_cmp(&b.2))?;
			let o = Obj::new();
			o.set("kind", if source == "escort" { "e" } else { "w" });
			o.set("closed", t.closed);
			o.set("map", s.map);
			o.set("f", if s.era { V::str("e") } else { V::Null });
			o.set("pts", crate::jsv::nums(&pct.iter().flat_map(|&(x, y)| [tenth(x), tenth(y)]).collect::<Vec<_>>()));
			Some(V::Obj(o))
		})
		.collect();
	V::from(out)
}

#[cfg(test)]
mod tests {
	use super::*;

	fn square(closed: bool) -> Walk {
		Walk { c: 1.0, closed, pts: vec![(0.0, 0.0), (0.0, 200.0), (200.0, 200.0), (200.0, 0.0)] }
	}

	#[test]
	fn a_loop_is_near_along_its_closing_side_and_a_line_that_ends_is_not() {
		assert_eq!(square(true).distance(100.0, -10.0), 10.0);
		assert_eq!(square(false).distance(100.0, -10.0), hypot(100.0, 10.0), "the nearest end");
		assert_eq!(square(true).extent(), 200.0);
	}

	#[test]
	fn thinning_keeps_the_corners_and_drops_points_on_a_straight_side() {
		let w = Walk { c: 1.0, closed: true, pts: vec![(0.0, 0.0), (0.0, 100.0), (0.0, 200.0), (2.0, 300.0), (200.0, 300.0), (200.0, 0.0)] };
		assert_eq!(w.thin(5.0).pts, vec![(0.0, 0.0), (2.0, 300.0), (200.0, 300.0), (200.0, 0.0)]);
		assert!(w.thin(5.0).closed);
		let rt = Walk::of(&w.to_v()).unwrap();
		assert_eq!(rt, w, "[c, closed, x, y...] reads back");
	}

	#[test]
	fn sightings_mark_near_along_and_far_per_source() {
		let p = forge_guide::js::parse_json(r#"{"7":{"at":[[1,0,0]],"tdb":[[1,1,0,0,0,200,200,200,200,0]],"questie":[[1,1,1000,1000,1000,1200,1200,1200]]}}"#).unwrap();
		let ix = Index::new(&p);
		assert_eq!(ix.mark(7, 1.0, 10.0, 10.0), vec![(0, SEEN | NEAR), (1, SEEN)], "at the spawn: near TDB's loop; QuestieDB's is far, but the spawn is not");
		assert_eq!(ix.mark(7, 1.0, 200.0, 120.0), vec![(0, SEEN | NEAR | ALONG), (1, SEEN | FAR)]);
		assert_eq!(ix.mark(7, 0.0, 200.0, 120.0), vec![], "another continent");
		assert_eq!(ix.mark(8, 1.0, 0.0, 0.0), vec![]);
	}

	#[test]
	fn the_source_people_back_best_is_drawn_and_a_line_people_meet_far_from_is_not() {
		let s = forge_guide::js::parse_json(r#"{"tdb":[100,90,60,20],"questie":[100,95,80,0],"cmangos":[100,2,2,0]}"#).unwrap();
		assert_eq!(pick(&s, 3), Some("questie"), "TDB's: 20 of 100 met far from it");
		let s = forge_guide::js::parse_json(r#"{"tdb":[100,95,80,5],"questie":[100,95,80,5]}"#).unwrap();
		assert_eq!(pick(&s, 3), Some("tdb"), "a tie goes to the Forever TDB");
		let s = forge_guide::js::parse_json(r#"{"tdb":[40,40,2,0]}"#).unwrap();
		assert_eq!(pick(&s, 3), None, "met only at its spawn: the walk is not shown on the recordings");
	}

	#[test]
	fn codex_paths_lie_on_the_smallest_spawn_map_holding_the_whole_line() {
		let frames = forge_guide::js::parse_json(
			r#"{"era":{"1441":{"c":1,"left":-433.333,"right":-4833.333,"top":-3966.667,"bottom":-6900},"1413":{"c":1,"left":2622.917,"right":-7510.417,"top":1612.5,"bottom":-5143.75}},"forever":{}}"#,
		)
		.unwrap();
		// Steelsnap's spawn lies on the Barrens frame too, listed first.
		let spawns = [Spawn { map: 1413.0, x: 37.9, y: 91.2, era: true }, Spawn { map: 1441.0, x: 17.8, y: 19.8, era: true }];
		let w = Walk { c: 1.0, closed: true, pts: vec![(-4547.17, -1216.3), (-4897.5, -1112.4), (-4691.7, -1257.0)] };
		let v = codex_paths(&[w.clone()], "tdb", &spawns, &frames);
		assert_eq!(forge_guide::js::stringify(&v, None), r#"[{"kind":"w","closed":true,"map":1441,"f":"e","pts":[17.8,19.8,15.4,31.7,18.7,24.7]}]"#);
		let small = Walk { c: 1.0, closed: true, pts: vec![(-4547.0, -1216.0), (-4560.0, -1216.0), (-4560.0, -1230.0)] };
		assert_eq!(codex_paths(&[small], "tdb", &spawns, &frames).len(), 0, "under 100 yd across");
		assert_eq!(codex_paths(&[w], "tdb", &[Spawn { map: 1441.0, x: 1.0, y: 1.0, era: false }], &frames).len(), 0, "no frame holds it");
	}
}
