//! Port of tools/lib/dsl/resolve.js.
//! Resolver: turns a parsed guide into the compiled structure of docs/ARCHITECTURE.md ("Guide data"),
//! filling titles, names, entities, coordinates, objective indexes and counts from reference data
//! (docs/GUIDE_FORMAT.md, "What the compiler fills in").
//!
//! `resolve_guide(ast, data, diag, pack, author)` -> guide (`author`: the pack's, for a guide without one).
//! Compiled goals and steps carry hidden `_line` (source line) for the validator; everything enumerable is
//! part of the compiled schema.

use crate::data::{objective_label, Data};
use crate::diag::Diagnostics;
use crate::js::{cmp_utf16, hypot, is_integer, math_round, num_str, stringify, Obj, V};
use crate::obj;
use crate::tokens::taught_spell_name;
use rustc_hash::{FxHashMap, FxHashSet};
use std::cell::RefCell;
use std::cmp::Ordering;
use std::rc::Rc;

const SPAWN_CHECK_YARDS: f64 = 50.0;
/// The fix hint for an id that is not in the reference data.
const FIND_ID_HINT: &str = "find the id with `polestar find <name>`, or give its name in quotes";

/// A collect's sources are named only for an item that few creatures or objects drop.
const MAX_NAMED_SOURCES: usize = 8;
/// An item only one or two located sources of one kind drop is named after them when each drops it at this
/// percentage or more (#1556); under it, or at an unknown chance (0), the drop list is no guide to where to farm it.
/// Not needed when the item's only sources are those one or two creatures (no object, no vendor): they are named
/// whatever their chance (Kron's Amulet, 10% from two crocolisks).
const FEW_SOURCES_BAR: f64 = 20.0;
/// A rare that tops an item's droppers gives way to the normal ones (rare_leads) when one of them drops it at this
/// percentage or more (#3578).
const COMMON_SOURCE_BAR: f64 = 5.0;
/// `fromNpcs` on a collect: at most this many names.
const MAX_SOURCE_NPCS: usize = 5;
/// Droppers this many levels or more above the quest do not set the likely-dropper bar (levelSplit).
const ABOVE_QUEST_LEVELS: f64 = 3.0;

const RANK_CAPS: [f64; 4] = [75.0, 150.0, 225.0, 300.0];
const RANK_MIN_SKILL: [f64; 4] = [0.0, 50.0, 125.0, 225.0];
const RANK_NAMES: [&str; 4] = ["Apprentice", "Journeyman", "Expert", "Artisan"];

const SPOT_CAP: usize = 6;
const SPOT_CLUSTER_YARDS: f64 = 70.0;
const SPOT_MAX_CLUSTER_YARDS: f64 = 250.0;
const SPOT_MIN_RADIUS: f64 = 15.0;
const SPREAD_YARDS: f64 = 250.0;
const SPREAD_CAP: usize = 12;
const SPREAD_MIN_RADIUS: f64 = 40.0;
const SPREAD_MAX_MIN_RADIUS: f64 = 150.0;
const STRAY_YARDS: f64 = 300.0;
const STRAY_MAX: usize = 2;
const STRAY_SHARE: f64 = 0.75;
/// A goal point this far outside every trusted recorded spot of its objective is elsewhere (recorded_areas):
/// `forge record learn`'s link distance, the ground one place of a player's ticks spans.
const RECORDED_MISS_YARDS: f64 = 60.0;
/// A recorded spot of a collect this near its quest's giver (from the spot's edge) is where players took the quest
/// with the item already in their bags (recorded_areas): Camp Taurajo's Razormane drops lie 87 yd from Tatternack
/// Steelforge's spawn.
const GIVER_YARDS: f64 = 120.0;

const GATHER_ROLES: [&str; 3] = ["mine", "herb", "fishing"];
const LOOP_RADIUS: f64 = 30.0;
/// A one-off item use beside a search is not a target of the search. A use
/// tied to an objective follows the circuit while that objective is open.
fn loop_target(g: &V) -> bool {
	match g.get("t").as_str() {
		Some("kill" | "collect" | "interact" | "skill") => true,
		Some("use") => !g.get("quest").is_undef() && !g.get("oi").is_undef(),
		_ => false,
	}
}
/// A step with none of those: the loop is where to look for someone who walks, the NPC of its accept,
/// turnin and talk goals.
const LOOP_NPC_VERBS: [&str; 3] = ["accept", "turnin", "talk"];
const ON_STEP_ONLY: [&str; 8] = ["goto", "talk", "hearth", "die", "getfp", "fly", "vendor", "task"];
const CATEGORIES: [&str; 9] = ["Leveling", "Class", "Professions", "Reputation", "Legacy", "Exploration", "Collectibles", "Miscellaneous", "Dungeons"];
/// Guide kinds (`kind`), each a set of guide window parts and menu entries (addon Core/GuideKinds.lua).
const KINDS: [&str; 8] = ["leveling", "profession", "reputation", "dungeon", "class", "collectible", "exploration", "misc"];

pub fn round2(n: f64) -> f64 {
	let r = math_round(n * 100.0) / 100.0;
	if r == 0.0 {
		0.0
	} else {
		r
	}
}

// ---- small JS helpers ----

/// `a || b` for comparator numbers (0 and NaN are falsy).
fn jor(a: f64, b: f64) -> f64 {
	if a != 0.0 && !a.is_nan() {
		a
	} else {
		b
	}
}

/// A JS comparator result as an ordering (NaN counts as equal).
fn ord(r: f64) -> Ordering {
	if r < 0.0 {
		Ordering::Less
	} else if r > 0.0 {
		Ordering::Greater
	} else {
		Ordering::Equal
	}
}

fn includes(list: &[V], x: &V) -> bool {
	list.iter().any(|v| v.strict_eq(x))
}

fn ptr_key(v: &V) -> usize {
	match v {
		V::Obj(o) => Rc::as_ptr(&o.0) as *const u8 as usize,
		V::Arr(a) => Rc::as_ptr(&a.0) as *const u8 as usize,
		_ => 0,
	}
}

fn js_max(xs: impl IntoIterator<Item = f64>) -> f64 {
	let mut m = f64::NEG_INFINITY;
	for x in xs {
		if x.is_nan() {
			return f64::NAN;
		}
		if x > m {
			m = x;
		}
	}
	m
}

fn join(list: &[V], sep: &str) -> String {
	list.iter().map(|v| if v.is_nullish() { String::new() } else { v.to_js_string() }).collect::<Vec<_>>().join(sep)
}

fn set_if(obj: &V, key: &str, value: V) {
	if !value.is_nullish() && value.as_str() != Some("") {
		obj.set(key, value);
	}
}

fn opt_str(s: Option<String>) -> V {
	s.map(V::from).unwrap_or(V::Null)
}

/// `x || undefined`.
fn or_undef(v: V) -> V {
	if v.truthy() {
		v
	} else {
		V::Undef
	}
}

fn hint_of(v: &V) -> Option<&str> {
	v.as_str()
}

fn name_of(data: &Data, kind: &str, id: &V) -> Option<String> {
	let e = match kind {
		"npc" => data.npc(id),
		"object" => data.object(id),
		"item" => data.item(id),
		_ => V::Null,
	};
	if e.truthy() && e.get("name").truthy() {
		Some(e.get("name").to_js_string())
	} else {
		None
	}
}

/// Distance between two points on one map: yards when the map's size is known, else map percent.
fn distance(data: &Data, map: &V, ax: f64, ay: f64, bx: f64, by: f64) -> f64 {
	let size = data.map_size(map);
	let dx = (ax - bx) * if size.truthy() { size.get("w").num() / 100.0 } else { 1.0 };
	let dy = (ay - by) * if size.truthy() { size.get("h").num() / 100.0 } else { 1.0 };
	(dx * dx + dy * dy).sqrt()
}

fn px(p: &V) -> f64 {
	p.num_at(0)
}
fn py(p: &V) -> f64 {
	p.num_at(1)
}
fn num(v: &V, k: &str) -> f64 {
	v.get(k).num()
}

/// `o.chance || 0`.
fn chance_of(c: &V) -> f64 {
	let ch = c.get("chance");
	if ch.truthy() {
		ch.num()
	} else {
		0.0
	}
}

/// Whether a data table has any entry (the JS memoises per table; an object's size is known here).
fn non_empty(o: &V) -> bool {
	match o {
		V::Obj(o) => !o.is_empty(),
		V::Arr(a) => !a.is_empty(),
		_ => false,
	}
}

// ---- spawn picking ----

fn point(cand: &V, map: &V, x: f64, y: f64, f: &V) -> Obj {
	let fv: V = if f.as_str() == Some("e") { "e".into() } else { V::Undef };
	obj! { "cand" => cand.clone(), "map" => map.clone(), "x" => round2(x), "y" => round2(y), "f" => fv }
}

fn centroid(cand: &V, s: &V) -> Obj {
	let pts = s.get("pts").items();
	let mut sx = 0.0;
	let mut sy = 0.0;
	for p in &pts {
		sx += px(p);
		sy += py(p);
	}
	let n = pts.len() as f64;
	point(cand, &s.get("map"), sx / n, sy / n, &s.get("f"))
}

/// Pick an entity and a point for it. candidates: [{ kind, id }] in priority order.
/// -> { cand, map, x, y, f, sources, elites } | { cand } (no usable spawns) | Null (no candidates).
/// `sides`: the factions the goal applies to (None: no elite split); `qlvl`: a collect's quest level (NaN: none).
pub fn pick_spawn(data: &Data, candidates: &[V], zone_map: &V, prev: &V, used_maps: &[V], sides: Option<&V>, rares: bool, qlvl: f64) -> V {
	if candidates.is_empty() {
		return V::Null;
	}
	let all: Vec<(V, Vec<V>)> = candidates.iter().map(|c| (c.clone(), data.spawns(&c.get("kind").to_js_string(), &c.get("id")))).collect();
	let mut maps: Vec<V> = Vec::new();
	if !zone_map.is_nullish() {
		maps.push(zone_map.clone());
	}
	for m in used_maps {
		if !includes(&maps, m) {
			maps.push(m.clone());
		}
	}
	for m in &maps {
		let (on, elites) = on_map(data, &all, m, sides, rares, qlvl);
		if on.is_empty() {
			continue;
		}
		let sources: Vec<V> = on.iter().map(|o| o.0.clone()).collect();
		let elites: Vec<V> = elites.iter().map(|o| o.0.clone()).collect();
		let out = if prev.truthy() && prev.get("map").strict_eq(m) {
			let mut best: Option<(f64, V, f64, f64, V)> = None;
			let (bx, by) = (num(prev, "x"), num(prev, "y"));
			for (cand, s) in &on {
				for p in s.get("pts").items() {
					let d = distance(data, m, px(&p), py(&p), bx, by);
					if best.as_ref().is_none_or(|b| d < b.0) {
						best = Some((d, cand.clone(), px(&p), py(&p), s.get("f")));
					}
				}
			}
			let b = best.unwrap();
			point(&b.1, m, b.2, b.3, &b.4)
		} else {
			centroid(&on[0].0, &on[0].1)
		};
		out.set("sources", sources);
		out.set("elites", elites);
		return out.into();
	}
	for (cand, spawns) in &all {
		if spawns.is_empty() {
			continue;
		}
		let mut s = spawns[0].clone();
		for b in &spawns[1..] {
			if b.get("pts").len() > s.get("pts").len() {
				s = b.clone();
			}
		}
		let out = centroid(cand, &s);
		out.set("sources", vec![cand.clone()]);
		return out.into();
	}
	obj! { "cand" => candidates[0].clone() }.into()
}

/// The candidates ([(cand, spawns)]) that spawn on `map`, with their spawns there. -> (on, elites).
fn on_map(data: &Data, all: &[(V, Vec<V>)], map: &V, sides: Option<&V>, rares: bool, qlvl: f64) -> (Vec<(V, V)>, Vec<(V, V)>) {
	let mut on: Vec<(V, V)> = Vec::new();
	let mut elites: Vec<(V, V)> = Vec::new();
	for (cand, spawns) in all {
		if let Some(s) = spawns.iter().find(|sp| sp.get("map").strict_eq(map)) {
			on.push((cand.clone(), s.clone()));
		}
	}
	let split = sides.and_then(|sides| elite_split(data, &on.iter().map(|o| o.0.clone()).collect::<Vec<_>>(), sides, rares));
	if let Some((normal, el)) = split {
		elites = on.iter().filter(|o| includes(&el, &o.0)).cloned().collect();
		on.retain(|o| includes(&normal, &o.0));
	}
	if let Some((near, _)) = level_split(data, &on.iter().map(|o| o.0.clone()).collect::<Vec<_>>(), qlvl) {
		on.retain(|o| includes(&near, &o.0));
	}
	if on.iter().any(|o| o.0.get("chance").is_num()) {
		let best = js_max(on.iter().map(|o| chance_of(&o.0)));
		let likely: Vec<(V, V)> = on.iter().filter(|o| chance_of(&o.0) >= best / 2.0 && (chance_of(&o.0) >= 1.0 || best < 1.0)).cloned().collect();
		if !likely.is_empty() {
			on = likely;
		}
	}
	(on, elites)
}

/// The NPC sources a goal's point and spawn areas belong to, `first` leading. -> [{ npc, npcName }] | Undef
fn source_npcs(data: &Data, first: &V, sources: &[V]) -> V {
	let mut out: Vec<V> = Vec::new();
	let mut seen: Vec<V> = Vec::new();
	let order: Vec<V> = if includes(sources, first) { std::iter::once(first.clone()).chain(sources.iter().cloned()).collect() } else { sources.to_vec() };
	for s in &order {
		if out.len() >= MAX_SOURCE_NPCS {
			break;
		}
		if !s.truthy() || s.get("kind").as_str() != Some("npc") || includes(&seen, &s.get("id")) {
			continue;
		}
		seen.push(s.get("id"));
		let rec = data.npc(&s.get("id"));
		if rec.truthy() && rec.get("name").truthy() {
			out.push(obj! { "npc" => s.get("id"), "npcName" => rec.get("name").to_js_string() }.into());
		}
	}
	if out.is_empty() {
		V::Undef
	} else {
		out.into()
	}
}

/// A collect's target names follow each spot's connected spawn areas (#1869): overlapping bear populations
/// share targets, while separate centaur camps stay apart (#1616). The spot's own sources (radius + 1 yd)
/// lead, then other kinds linked through eligible NPC spawns within STRAY_YARDS. Only emitted when a source
/// was missing from `fromNpcs`; its original order and caps stay. If the expanded mapping exceeds the text
/// cap, retain the local mapping. `linked` (None: every source): the sources an area may add. A hand-placed
/// point passes the droppers at the point: the author chose that camp over the others, so a chain of spawns
/// must not bring the others back (Hillsbrad's 32-34 yetis beside the Foothill Caverns, #1695).
fn spot_npcs(data: &Data, goal: &V, sources: &[V], map: &V, f: &V, linked: Option<&[V]>) {
	let spots = goal.get("spots").items();
	if spots.len() < 2 || !data.map_size(map).truthy() {
		return;
	}
	let mobs: Vec<(V, String, Vec<V>)> = sources
		.iter()
		.filter(|s| s.get("kind").as_str() == Some("npc"))
		.filter_map(|s| {
			let name = name_of(data, "npc", &s.get("id"))?;
			let pts = spawn_points_of(data, std::slice::from_ref(s), map, f);
			(!pts.is_empty()).then(|| (s.get("id"), name, pts))
		})
		.collect();
	let initial = goal.get("fromNpcs").items();
	if mobs.iter().all(|m| initial.iter().any(|n| n.get("npc").strict_eq(&m.0))) {
		return;
	}
	// Per spot, the mobs spawning in it: (index in mobs, spawns there), the most first.
	let at: Vec<Vec<(usize, usize)>> = spots
		.iter()
		.map(|spot| {
			let (sx, sy, r) = (num(spot, "x"), num(spot, "y"), num(spot, "r"));
			let mut here: Vec<(usize, usize)> = mobs
				.iter()
				.enumerate()
				.filter_map(|(i, (_, _, pts))| {
					let n = pts.iter().filter(|p| distance(data, map, px(p), py(p), sx, sy) <= r + 1.0).count();
					(n > 0).then_some((i, n))
				})
				.collect();
			here.sort_by(|a, b| b.1.cmp(&a.1).then(a.0.cmp(&b.0)));
			here
		})
		.collect();
	let local = pack_spot_npcs(&initial, &mobs, &at);
	let links: Vec<bool> = mobs.iter().map(|m| linked.is_none_or(|l| l.iter().any(|s| s.get("kind").as_str() == Some("npc") && s.get("id").strict_eq(&m.0)))).collect();
	let pts: Vec<V> = mobs.iter().flat_map(|m| m.2.iter().cloned()).collect();
	let owners: Vec<usize> = mobs.iter().enumerate().flat_map(|(i, m)| m.2.iter().map(move |_| i)).collect();
	let areas = spawn_areas(&pts, &data.frame(map));
	let expanded: Vec<Vec<(usize, usize)>> = spots
		.iter()
		.enumerate()
		.map(|(si, spot)| {
			let (sx, sy, r) = (num(spot, "x"), num(spot, "y"), num(spot, "r"));
			let mut counts = vec![0usize; mobs.len()];
			for area in &areas {
				if !area.iter().any(|&p| distance(data, map, px(&pts[p]), py(&pts[p]), sx, sy) <= r + 1.0) {
					continue;
				}
				for &p in area {
					counts[owners[p]] += 1;
				}
			}
			let mut extra: Vec<(usize, usize)> = counts.into_iter().enumerate().filter(|&(i, n)| n > 0 && links[i] && !at[si].iter().any(|&(j, _)| i == j)).collect();
			extra.sort_by(|a, b| b.1.cmp(&a.1).then(a.0.cmp(&b.0)));
			at[si].iter().copied().chain(extra).collect()
		})
		.collect();
	// Reserve every original local name before connected additions: the 32-name cap must not evict
	// a creature that spawns at one of the marker circles.
	let joined = pack_spot_npcs(&local.list, &mobs, &expanded);
	if !local.missing_sources && !joined.missing_sources {
		return;
	}
	let result = if joined.packed.len() <= crate::importstring::LIMITS.text {
		joined
	} else if local.missing_sources {
		local
	} else {
		return;
	};
	if result.packed.len() > crate::importstring::LIMITS.text {
		return;
	}
	goal.set("fromNpcs", result.list);
	goal.set("fromNpcsAt", result.packed);
}

struct SpotNpcMapping {
	list: Vec<V>,
	packed: String,
	// Missing from the initial list, even when the source cap prevents appending them.
	missing_sources: bool,
}

fn pack_spot_npcs(initial: &[V], mobs: &[(V, String, Vec<V>)], at: &[Vec<(usize, usize)>]) -> SpotNpcMapping {
	let mut list = initial.to_vec();
	let mut ids: Vec<V> = list.iter().map(|n| n.get("npc")).collect();
	let mut total = vec![0usize; mobs.len()];
	for &(i, n) in at.iter().flatten() {
		total[i] += n;
	}
	let mut left: Vec<usize> = (0..mobs.len()).filter(|&i| total[i] > 0 && !includes(&ids, &mobs[i].0)).collect();
	let missing_sources = !left.is_empty();
	left.sort_by(|&a, &b| total[b].cmp(&total[a]).then(a.cmp(&b)));
	for i in left {
		if list.len() >= crate::importstring::LIMITS.from_npcs {
			break;
		}
		list.push(obj! { "npc" => mobs[i].0.clone(), "npcName" => mobs[i].1.clone() }.into());
		ids.push(mobs[i].0.clone());
	}
	let packed = at
		.iter()
		.map(|here| here.iter().filter_map(|&(i, _)| ids.iter().position(|id| id.strict_eq(&mobs[i].0)).map(|k| (k + 1).to_string())).collect::<Vec<_>>().join(","))
		.collect::<Vec<_>>()
		.join(";");
	SpotNpcMapping { list, packed, missing_sources }
}

/// A `loop` collect's target names: the droppers at each of the author's points (#1616), not the map's best
/// ones the arrow would otherwise pick from (Kolkar Village's search named Gelkis and Magram centaurs from
/// across Desolace once recorded chances reordered them). The likely droppers on the map (on_map's) that
/// spawn within a point's radius lead, the most spawns first; a point none of them spawns at names every
/// dropper spawning there, so a camp whose mobs a better chance elsewhere passed over still has its targets;
/// a point no dropper spawns at names the loop's others. Points that all name the same mobs, five at most,
/// share the plain list; otherwise each has its own (`fromNpcsAt`). With no dropper at any point, the goal
/// keeps the map's. `drops`: { likely, all } (resolve's).
fn loop_npcs(data: &Data, goal: &V, drops: &V, map: &V, f: &V) {
	let spots = goal.get("spots").items();
	if spots.is_empty() || !data.map_size(map).truthy() {
		return;
	}
	let mobs_of = |list: Vec<V>| -> Vec<(V, String, Vec<V>)> {
		list.iter()
			.filter(|s| s.get("kind").as_str() == Some("npc"))
			.filter_map(|s| {
				let name = name_of(data, "npc", &s.get("id"))?;
				let pts = spawn_points_of(data, std::slice::from_ref(s), map, f);
				(!pts.is_empty()).then(|| (s.get("id"), name, pts))
			})
			.collect()
	};
	let likely = mobs_of(drops.get("likely").items());
	let every = mobs_of(drops.get("all").items());
	let at = |mobs: &[(V, String, Vec<V>)], spot: &V| -> Vec<(V, String)> {
		let (sx, sy, r) = (num(spot, "x"), num(spot, "y"), num(spot, "r"));
		let mut here: Vec<(usize, &(V, String, Vec<V>))> =
			mobs.iter().map(|m| (m.2.iter().filter(|p| distance(data, map, px(p), py(p), sx, sy) <= r + 1.0).count(), m)).filter(|(n, _)| *n > 0).collect();
		here.sort_by_key(|h| std::cmp::Reverse(h.0));
		here.into_iter().map(|(_, m)| (m.0.clone(), m.1.clone())).collect()
	};
	let per: Vec<Vec<(V, String)>> = spots
		.iter()
		.map(|spot| {
			let own = at(&likely, spot);
			if own.is_empty() {
				at(&every, spot)
			} else {
				own
			}
		})
		.collect();
	let mut list: Vec<(V, String)> = Vec::new();
	for m in per.iter().flatten() {
		if !list.iter().any(|n| n.0.strict_eq(&m.0)) {
			list.push(m.clone());
		}
	}
	if list.is_empty() {
		return;
	}
	let ids: Vec<Vec<V>> = per.iter().map(|here| if here.is_empty() { list.iter().map(|n| n.0.clone()).collect() } else { here.iter().map(|n| n.0.clone()).collect() }).collect();
	let names = |l: &[(V, String)]| -> Vec<V> { l.iter().map(|(id, name)| obj! { "npc" => id.clone(), "npcName" => name.clone() }.into()).collect() };
	goal.as_obj().unwrap().delete("fromNpcsAt");
	if list.len() <= MAX_SOURCE_NPCS && ids.iter().all(|l| l.len() == list.len()) {
		goal.set("fromNpcs", names(&list));
		return;
	}
	let kept = &list[..list.len().min(crate::importstring::LIMITS.from_npcs)];
	let packed = ids.iter().map(|l| l.iter().filter_map(|id| kept.iter().position(|n| n.0.strict_eq(id)).map(|k| (k + 1).to_string())).collect::<Vec<_>>().join(",")).collect::<Vec<_>>().join(";");
	if packed.len() > crate::importstring::LIMITS.text {
		goal.set("fromNpcs", names(&list[..list.len().min(MAX_SOURCE_NPCS)]));
		return;
	}
	goal.set("fromNpcs", names(kept));
	goal.set("fromNpcsAt", packed);
}

/// The quests that hand item `item` over when taken (their `sourceItem`), by quest id.
fn quests_handing_over(data: &Data, item: &V) -> Vec<V> {
	const KEY: &str = "resolve.sourceItemQuests";
	let memo = data.memo.borrow().get(KEY).cloned();
	let by = memo.unwrap_or_else(|| {
		let by = V::obj();
		for id in data.quests.keys() {
			let s = data.quests.get(&id).get("sourceItem");
			if s.is_num() {
				let k = s.to_js_string();
				if !by.get(&k).is_arr() {
					by.set(&k, V::arr());
				}
				by.get(&k).push(crate::js::str_to_num(&id));
			}
		}
		data.memo.borrow_mut().insert(KEY, by.clone());
		by
	});
	by.get(&item.to_js_string()).items()
}

/// The creatures the quest mechanics say a `use` goal's item works on: `use-item-on-mob` params naming `npcs`
/// (data/forever/mechanics.json, `Data::mechanics`; #2238). Zorbin's Ultra-Shrinker shrinks Feralas's giants for
/// Zapped Giants, whose objective counts only the residue the shrunken ones drop, so nothing else names the
/// giants. And `summon-by-item` params naming the creatures the item is used `on` (#5333: Yeh'kinya's Bramble on a
/// slain Rogue Vale Screecher calls up the Screecher Spirit, and the target list named the spirit alone). The
/// goal's quest's own params for the item; without a quest, every quest's, in quest id order.
fn item_targets(data: &Data, goal: &V) -> Vec<V> {
	let item = goal.get("item");
	if item.is_undef() || !data.mechanics.is_obj() {
		return Vec::new();
	}
	let on_mobs = |m: &V| -> Vec<(String, Vec<V>)> {
		m.get("params")
			.items()
			.into_iter()
			.filter(|p| p.get("item").is_num())
			.filter_map(|p| match p.get("kind").as_str() {
				Some("use-item-on-mob") => Some((p.get("item").to_js_string(), p.get("npcs").items())),
				Some("summon-by-item") => Some((p.get("item").to_js_string(), p.get("on").items())),
				_ => None,
			})
			.collect()
	};
	let key = item.to_js_string();
	let quest = goal.get("quest");
	if !quest.is_undef() {
		return on_mobs(&data.mechanics.get(&quest.to_js_string())).into_iter().filter(|(k, _)| *k == key).flat_map(|(_, n)| n).collect();
	}
	const KEY: &str = "resolve.useItemTargets";
	let memo = data.memo.borrow().get(KEY).cloned();
	let by = memo.unwrap_or_else(|| {
		let by = V::obj();
		// JS key order: quest ids ascending.
		for id in data.mechanics.keys() {
			for (k, npcs) in on_mobs(&data.mechanics.get(&id)) {
				if !by.get(&k).is_arr() {
					by.set(&k, V::arr());
				}
				for n in npcs {
					by.get(&k).push(n);
				}
			}
		}
		data.memo.borrow_mut().insert(KEY, by.clone());
		by
	});
	by.get(&key).items()
}

/// The creatures a `kill` or `use` goal's quest objective credits when the data lists several (#1614): Kodo
/// Roundup counts a tamed Aged, Dying or Ancient Kodo, and the Kodo Kombobulator the quest hands over works on
/// all three. A `kill` bound to such an objective, or a `use` bound to one or of the item such a quest hands
/// over (its `sourceItem`), gets them as `fromNpcs`, the goal's own creature first, so the target button names
/// each; a `use` also gets the creatures the quest mechanics say its item works on (item_targets, #2238).
/// -> [{ npc, npcName }] | Undef
fn credit_npcs(data: &Data, goal: &V) -> V {
	// A quest's kill objectives with a credit list: objective `oi` alone when given.
	let credited = |quest: &V, oi: &V| -> Vec<V> {
		let objs = data.quest(quest).get("objectives").items();
		let picked: Vec<V> = if oi.is_undef() {
			objs
		} else {
			let i = oi.num();
			if i >= 1.0 && is_integer(i) {
				objs.get(i as usize - 1).cloned().into_iter().collect()
			} else {
				Vec::new()
			}
		};
		picked.iter().filter(|o| o.get("type").as_str() == Some("kill") && o.get("credit").len() > 1).flat_map(|o| o.get("credit").items()).collect()
	};
	let (quest, oi) = (goal.get("quest"), goal.get("oi"));
	let mut ids: Vec<V> = match goal.get("t").as_str() {
		Some("kill") if !quest.is_undef() && !oi.is_undef() => credited(&quest, &oi),
		Some("use") if !quest.is_undef() => credited(&quest, &oi),
		Some("use") if !goal.get("item").is_undef() => quests_handing_over(data, &goal.get("item")).iter().flat_map(|q| credited(q, &V::Undef)).collect(),
		_ => Vec::new(),
	};
	if goal.get("t").as_str() == Some("use") {
		ids.extend(item_targets(data, goal));
	}
	if ids.is_empty() {
		return V::Undef;
	}
	let own = goal.get("npc");
	let order: Vec<V> = std::iter::once(own).filter(|o| includes(&ids, o)).chain(ids.iter().cloned()).collect();
	let mut seen: Vec<V> = Vec::new();
	let mut out: Vec<V> = Vec::new();
	for id in order {
		if out.len() >= MAX_SOURCE_NPCS {
			break;
		}
		if includes(&seen, &id) {
			continue;
		}
		seen.push(id.clone());
		if let Some(name) = name_of(data, "npc", &id) {
			out.push(obj! { "npc" => id, "npcName" => name }.into());
		}
	}
	if out.is_empty() {
		V::Undef
	} else {
		out.into()
	}
}

/// The sources a hand-placed point stands among: those with a spawn within `near` yards, nearest first.
fn point_sources(data: &Data, sources: &[V], map: &V, f: &V, x: f64, y: f64, near: f64) -> Vec<V> {
	let mut out: Vec<(V, f64)> = Vec::new();
	for src in sources {
		let mut d = f64::INFINITY;
		for p in spawn_points_of(data, std::slice::from_ref(src), map, f) {
			d = d.min(distance(data, map, px(&p), py(&p), x, y));
		}
		if d <= near {
			out.push((src.clone(), d));
		}
	}
	out.sort_by(|a, b| ord(a.1 - b.1));
	out.into_iter().map(|o| o.0).collect()
}

/// Sources that elites and normal sources both drop. -> (normal, elites) | None
fn elite_split(data: &Data, cands: &[V], sides: &V, rares: bool) -> Option<(Vec<V>, Vec<V>)> {
	let chances = cands.iter().any(|c| c.get("chance").is_num());
	let best = js_max(std::iter::once(0.0).chain(cands.iter().map(chance_of)));
	let real: Vec<V> = cands.iter().filter(|c| !chances || chance_of(c) >= 1.0 || best < 1.0).cloned().collect();
	let elites: Vec<V> = real.iter().filter(|c| elite_source(data, c, sides, rares)).cloned().collect();
	let normal: Vec<V> = real.iter().filter(|c| normal_source(data, c, sides, rares)).cloned().collect();
	if !elites.is_empty() && !normal.is_empty() {
		Some((normal, elites))
	} else {
		None
	}
}

/// Droppers near a quest's level crowded out by ones far above it, or named beside ones far above it (resolve.js
/// levelSplit, #2744). -> (near, above) | None
fn level_split(data: &Data, cands: &[V], qlvl: f64) -> Option<(Vec<V>, Vec<V>)> {
	if !(qlvl > 0.0) || !cands.iter().any(|c| c.get("chance").is_num()) {
		return None;
	}
	let likely = |list: &[V]| -> Vec<V> {
		let best = js_max(std::iter::once(0.0).chain(list.iter().map(chance_of)));
		list.iter().filter(|c| chance_of(c) >= best / 2.0 && (chance_of(c) >= 1.0 || best < 1.0)).cloned().collect()
	};
	let above: Vec<V> = cands
		.iter()
		.filter(|c| {
			let n = if c.get("kind").as_str() == Some("npc") { data.npc(&c.get("id")) } else { V::Null };
			n.truthy() && n.get("level").num() >= qlvl + ABOVE_QUEST_LEVELS
		})
		.cloned()
		.collect();
	let rest: Vec<V> = cands.iter().filter(|c| !includes(&above, c)).cloned().collect();
	if above.is_empty() || rest.is_empty() {
		return None;
	}
	if js_max(rest.iter().map(chance_of)) < 1.0 && js_max(cands.iter().map(chance_of)) >= 1.0 {
		return None;
	}
	let all = likely(cands);
	let near = likely(&rest);
	if near.iter().any(|c| !includes(&all, c)) || above.iter().any(|c| includes(&all, c)) {
		Some((near, above))
	} else {
		None
	}
}

/// Whether a rare drops the item at the highest chance while normal sources drop it at COMMON_SOURCE_BAR% or more:
/// the common mobs are where it is farmed, the rare is often away (Alshirr Banebreath and the Jadefire satyrs, #3578).
fn rare_leads(data: &Data, cands: &[V], sides: &V) -> bool {
	let mut top: V = if cands.is_empty() { obj! { "chance" => 0 }.into() } else { cands[0].clone() };
	for b in cands {
		if b.get("chance").num() > top.get("chance").num() {
			top = b.clone();
		}
	}
	let n = if top.get("kind").as_str() == Some("npc") { data.npc(&top.get("id")) } else { V::Null };
	if !n.truthy() || !crate::group::is_rare(&n.get("rank"), &n.get("faction"), sides) {
		return false;
	}
	cands.iter().any(|c| c.get("chance").num() >= COMMON_SOURCE_BAR && normal_source(data, c, sides, true))
}

fn elite_source(data: &Data, cand: &V, sides: &V, rares: bool) -> bool {
	let n = if cand.get("kind").as_str() == Some("npc") { data.npc(&cand.get("id")) } else { V::Null };
	n.truthy() && (crate::group::is_elite(&n.get("rank"), &n.get("faction"), sides) || (rares && crate::group::is_rare(&n.get("rank"), &n.get("faction"), sides)))
}

fn normal_source(data: &Data, cand: &V, sides: &V, rares: bool) -> bool {
	if cand.get("kind").as_str() != Some("npc") {
		return true;
	}
	let n = data.npc(&cand.get("id"));
	n.truthy()
		&& crate::group::hostile_to(&n.get("faction"), sides)
		&& !crate::group::is_elite(&n.get("rank"), &n.get("faction"), sides)
		&& !(rares && crate::group::is_rare(&n.get("rank"), &n.get("faction"), sides))
}

// ---- spawn areas ----

/// Median distance in yards from a spawn to its nearest neighbour.
fn median_spacing(pts: &[V], frame: &V) -> f64 {
	let (sx, sy) = crate::cluster::scale_of(frame);
	let ax = sx.abs();
	let mut order: Vec<usize> = (0..pts.len()).collect();
	order.sort_by(|&a, &b| ord(px(&pts[a]) - px(&pts[b])));
	let mut nn = vec![0.0; pts.len()];
	for r in 0..order.len() {
		let p = &pts[order[r]];
		let mut best = f64::INFINITY;
		for step in [-1i64, 1] {
			let mut s = r as i64 + step;
			while s >= 0 && (s as usize) < order.len() {
				let q = &pts[order[s as usize]];
				if (px(p) - px(q)).abs() * ax > best {
					break;
				}
				let d = hypot((px(p) - px(q)) * sx, (py(p) - py(q)) * sy);
				if d < best {
					best = d;
				}
				s += step;
			}
		}
		nn[r] = best;
	}
	nn.sort_by(|a, b| ord(a - b));
	nn[nn.len() / 2]
}

/// Yards from the spawns' centre within which 90% of them lie.
fn extent90(pts: &[V], frame: &V) -> f64 {
	let (sx, sy) = crate::cluster::scale_of(frame);
	let n = pts.len() as f64;
	let mut cx = 0.0;
	let mut cy = 0.0;
	for p in pts {
		cx += px(p) / n;
		cy += py(p) / n;
	}
	let mut ds: Vec<f64> = pts.iter().map(|p| hypot((px(p) - cx) * sx, (py(p) - cy) * sy)).collect();
	ds.sort_by(|a, b| ord(a - b));
	ds[(ds.len() - 1).min((ds.len() as f64 * 0.9).floor() as usize)]
}

fn tie(a: &V, b: &V) -> f64 {
	jor(jor(num(b, "n") - num(a, "n"), num(a, "x") - num(b, "x")), num(a, "y") - num(b, "y"))
}

/// Up to `cap` clusters spread evenly: from the one nearest (x, y), then the one farthest from every pick.
fn evenly(data: &Data, map: &V, clusters: &[V], cap: usize, x: f64, y: f64) -> Vec<V> {
	if clusters.len() <= cap {
		return clusters.to_vec();
	}
	let dist = |a: &V, bx: f64, by: f64| distance(data, map, num(a, "x"), num(a, "y"), bx, by);
	let mut rest: Vec<V> = clusters.to_vec();
	rest.sort_by(|a, b| ord(jor(dist(a, x, y) - dist(b, x, y), tie(a, b))));
	let first = rest.remove(0);
	let mut gap: Vec<f64> = rest.iter().map(|c| dist(c, num(&first, "x"), num(&first, "y"))).collect();
	let mut picked = vec![first];
	while picked.len() < cap && !rest.is_empty() {
		let mut bi = 0;
		for i in 1..rest.len() {
			let d = gap[i] - gap[bi];
			if d > 0.0 || (d == 0.0 && tie(&rest[i], &rest[bi]) < 0.0) {
				bi = i;
			}
		}
		let next = rest.remove(bi);
		gap.remove(bi);
		for (i, c) in rest.iter().enumerate() {
			gap[i] = gap[i].min(dist(c, num(&next, "x"), num(&next, "y")));
		}
		picked.push(next);
	}
	picked
}

/// The spots as a walk from (x, y): each next one the nearest left.
fn walk(data: &Data, map: &V, spots: &[V], x: f64, y: f64) -> Vec<V> {
	let mut left: Vec<V> = spots.to_vec();
	let mut out = Vec::new();
	let (mut atx, mut aty) = (x, y);
	while !left.is_empty() {
		let mut bi = 0;
		for i in 1..left.len() {
			let d = distance(data, map, num(&left[i], "x"), num(&left[i], "y"), atx, aty) - distance(data, map, num(&left[bi], "x"), num(&left[bi], "y"), atx, aty);
			let (li, lb) = (&left[i], &left[bi]);
			if d < 0.0 || (d == 0.0 && (num(li, "n") > num(lb, "n") || (num(li, "n") == num(lb, "n") && jor(num(li, "x") - num(lb, "x"), num(li, "y") - num(lb, "y")) < 0.0))) {
				bi = i;
			}
		}
		let at = left.remove(bi);
		atx = num(&at, "x");
		aty = num(&at, "y");
		out.push(at);
	}
	out
}

/// Connected spawn areas, as point indices: each link is at most STRAY_YARDS, measured in the map's frame.
/// No source identity joins separate areas, and small populations have areas too.
fn spawn_areas(pts: &[V], frame: &V) -> Vec<Vec<usize>> {
	let (sx, sy) = crate::cluster::scale_of(frame);
	let mut root: Vec<usize> = (0..pts.len()).collect();
	fn find(root: &mut Vec<usize>, i: usize) -> usize {
		if root[i] == i {
			return i;
		}
		let r = find(root, root[i]);
		root[i] = r;
		r
	}
	let ax = sx.abs();
	let mut order: Vec<usize> = (0..pts.len()).collect();
	order.sort_by(|&a, &b| ord(px(&pts[a]) - px(&pts[b])));
	for r in 0..order.len() {
		let i = order[r];
		for &j in &order[r + 1..] {
			if (px(&pts[j]) - px(&pts[i])) * ax > STRAY_YARDS {
				break;
			}
			if hypot((px(&pts[i]) - px(&pts[j])) * sx, (py(&pts[i]) - py(&pts[j])) * sy) <= STRAY_YARDS {
				let a = find(&mut root, i);
				let b = find(&mut root, j);
				root[a] = b;
			}
		}
	}
	let mut groups: Vec<(usize, Vec<usize>)> = Vec::new();
	let mut at: FxHashMap<usize, usize> = FxHashMap::default();
	for i in 0..pts.len() {
		let g = find(&mut root, i);
		let k = *at.entry(g).or_insert_with(|| {
			groups.push((g, Vec::new()));
			groups.len() - 1
		});
		groups[k].1.push(i);
	}
	groups.into_iter().map(|(_, points)| points).collect()
}

/// The stray spawns of `pts` (see spawn_spots, "Strays"), as a set of point identities.
fn stray_points(pts: &[V], frame: &V) -> FxHashSet<usize> {
	let mut strays = FxHashSet::default();
	if pts.len() <= SPOT_CAP {
		return strays;
	}
	let groups = spawn_areas(pts, frame);
	let biggest = js_max(groups.iter().map(|g| g.len() as f64));
	if biggest < STRAY_SHARE * pts.len() as f64 {
		return strays;
	}
	for g in &groups {
		if g.len() <= STRAY_MAX {
			for &i in g {
				strays.insert(ptr_key(&pts[i]));
			}
		}
	}
	strays
}

/// Every known spawn point of `sources` on `map` in frame `f` (Undef or "e").
fn spawn_points_of(data: &Data, sources: &[V], map: &V, f: &V) -> Vec<V> {
	let mut pts = Vec::new();
	for src in sources {
		for s in data.spawns(&src.get("kind").to_js_string(), &src.get("id")) {
			let sf: V = if s.get("f").as_str() == Some("e") { "e".into() } else { V::Undef };
			if s.get("map").strict_eq(map) && sf.strict_eq(f) {
				pts.extend(s.get("pts").items());
				pts.extend(s.get("more").items());
			}
		}
	}
	pts
}

/// A gathering node (mine, herb or fishing object).
fn gather_node(data: &Data, src: &V) -> bool {
	let o = if src.get("kind").as_str() == Some("object") { data.object(&src.get("id")) } else { V::Null };
	o.truthy() && o.get("roles").is_arr() && o.get("roles").items().iter().any(|r| r.as_str().is_some_and(|r| GATHER_ROLES.contains(&r)))
}

struct SpawnSpots {
	spots: Vec<V>,
	spread: bool,
	at: Option<(f64, f64)>,
}

fn spawn_spots(data: &Data, sources: &[V], map: &V, f: &V, mut x: f64, mut y: f64, elites: &[V]) -> Option<SpawnSpots> {
	let pts = spawn_points_of(data, sources, map, f);
	if pts.len() < 2 {
		return None;
	}
	let frame = data.frame(map);
	let spread = extent90(&pts, &frame) > SPREAD_YARDS;
	let clusters: Vec<V> = if pts.len() <= SPOT_CAP {
		crate::cluster::cluster_points(&pts, &frame, SPOT_CLUSTER_YARDS, f64::INFINITY, SPOT_MIN_RADIUS)
	} else {
		let spacing = median_spacing(&pts, &frame);
		let radius = SPOT_MAX_CLUSTER_YARDS.min(SPOT_CLUSTER_YARDS.max(2.0 * spacing));
		let min_radius = if spread { math_round(SPREAD_MAX_MIN_RADIUS.min(SPREAD_MIN_RADIUS.max(spacing))) } else { SPOT_MIN_RADIUS };
		crate::cluster::cluster_points(&pts, &frame, radius, f64::INFINITY, min_radius)
	};
	let (sx, sy) = crate::cluster::scale_of(&frame);
	let yards = |ax: f64, ay: f64, c: &V| hypot((ax - num(c, "x")) * sx, (ay - num(c, "y")) * sy);
	let keep = |list: &[V], out: &dyn Fn(&V) -> bool| -> Vec<V> {
		let rest: Vec<V> = list.iter().filter(|c| !out(c)).cloned().collect();
		if rest.is_empty() {
			list.to_vec()
		} else {
			rest
		}
	};
	let elite_pts: Vec<(f64, f64)> = spawn_points_of(data, elites, map, f).iter().map(|p| (px(p), py(p))).collect();
	let in_camp = |c: &V| elite_pts.iter().filter(|p| yards(p.0, p.1, c) <= num(c, "r").max(SPOT_CLUSTER_YARDS)).count() as f64 > num(c, "n");
	let mut open: Vec<V> = if !elite_pts.is_empty() { keep(&clusters, &in_camp) } else { clusters.clone() };
	let strays = stray_points(&pts, &frame);
	if !strays.is_empty() {
		let settled: Vec<(f64, f64)> = pts.iter().filter(|p| !strays.contains(&ptr_key(p))).map(|p| (px(p), py(p))).collect();
		open = keep(&open, &|c: &V| !settled.iter().any(|p| yards(p.0, p.1, c) <= num(c, "r")));
	}
	let mut at = None;
	if open.len() < clusters.len() {
		let (hx, hy) = (x, y);
		let nearest = |list: &[V]| -> V {
			let mut a = list[0].clone();
			for b in &list[1..] {
				if yards(hx, hy, b) < yards(hx, hy, &a) {
					a = b.clone();
				}
			}
			a
		};
		if !includes(&open, &nearest(&clusters)) {
			let to = nearest(&open);
			x = num(&to, "x");
			y = num(&to, "y");
			at = Some((x, y));
		}
	}
	let nearest_first = |spots: Vec<V>| -> Vec<V> {
		let mut ds: Vec<(V, f64)> = spots
			.into_iter()
			.map(|s| {
				let d = distance(data, map, num(&s, "x"), num(&s, "y"), x, y);
				(s, d)
			})
			.collect();
		ds.sort_by(|a, b| ord(jor(jor(jor(a.1 - b.1, num(&b.0, "n") - num(&a.0, "n")), num(&a.0, "x") - num(&b.0, "x")), num(&a.0, "y") - num(&b.0, "y"))));
		ds.into_iter().map(|d| d.0).collect()
	};
	let with_rest = |picked: Vec<V>| -> Vec<V> {
		let others: Vec<V> = clusters.iter().filter(|c| !includes(&picked, c)).cloned().collect();
		let mut out = picked;
		for c in nearest_first(others) {
			let o = c.as_obj().unwrap().spread();
			o.set("alt", true);
			out.push(o.into());
		}
		out
	};
	let spots = if pts.len() <= SPOT_CAP {
		with_rest(if spread { walk(data, map, &open, x, y) } else { nearest_first(open.clone()) })
	} else if spread {
		with_rest(walk(data, map, &evenly(data, map, &open, SPREAD_CAP, x, y), x, y))
	} else {
		let camps: Vec<V> = if open.iter().any(|s| num(s, "n") > 1.0) { open.iter().filter(|s| num(s, "n") > 1.0).cloned().collect() } else { open.clone() };
		let mut nf = nearest_first(camps);
		nf.truncate(SPOT_CAP);
		with_rest(nf)
	};
	Some(SpawnSpots { spots, spread, at })
}

/// Exact points (#1944): a target that stands at a few known points, rather than anywhere about a camp, gets
/// each point as a spot of its own with `r` 0 (docs/GUIDE_FORMAT.md, "Spawn areas", Points): the maps mark
/// every point and the arrow leads to the nearest the player has not been to lately. Objects never move: up
/// to OBJECT_POINTS of them (more are found all over an area: spawn areas as before). Creatures only at fixed
/// places: up to NPC_POINTS, no two within SPOT_CLUSTER_YARDS of each other (the mobs of a camp wander it)
/// and none that walks about (moves.json, as for walkers).
const OBJECT_POINTS: usize = 40;
const NPC_POINTS: usize = 8;
/// Spawns closer than this are one point: the reference data lists some spawns twice.
const POINT_SAME_YARDS: f64 = 5.0;

/// The exact points of `sources` (all objects, or all creatures) on `map` in frame `f`, or None (spawn
/// areas apply; see OBJECT_POINTS). A stray (spawn_spots, "Strays") and a point in the camp of `elites`
/// (elite droppers passed over for these) are alternatives while another point is open, and a goal point
/// (x, y) whose nearest point is one moves to the nearest open point (the second value). Open points come
/// first, then the alternatives, each by x then y, whatever the goal's point: goals on the same target write
/// the same list, which the game builds once (Core/Guides.lua, Own.spotsShared).
fn exact_points(data: &Data, sources: &[V], map: &V, f: &V, x: f64, y: f64, elites: &[V]) -> Option<(Vec<V>, Option<(f64, f64)>)> {
	let kind = sources.first()?.get("kind");
	if !matches!(kind.as_str(), Some("object") | Some("npc")) || !sources.iter().all(|s| s.get("kind").strict_eq(&kind)) || !data.map_size(map).truthy() {
		return None;
	}
	let object = kind.as_str() == Some("object");
	let cap = if object { OBJECT_POINTS } else { NPC_POINTS };
	let apart = |p: &V, q: &V| distance(data, map, px(p), py(p), px(q), py(q));
	let mut pts: Vec<V> = Vec::new();
	for p in spawn_points_of(data, sources, map, f) {
		if !pts.iter().any(|q| apart(q, &p) < POINT_SAME_YARDS) {
			if pts.len() == cap {
				return None;
			}
			pts.push(p);
		}
	}
	if pts.len() < 2 {
		return None;
	}
	if !object {
		if pts.iter().enumerate().any(|(i, p)| pts[i + 1..].iter().any(|q| apart(p, q) <= SPOT_CLUSTER_YARDS)) {
			return None;
		}
		let world: Vec<V> = pts.iter().map(|p| crate::heights::world_point(data, &obj! { "map" => map.clone(), "x" => px(p), "y" => py(p), "f" => f.clone() }.into())).collect();
		let at: Vec<(f64, f64)> = world.iter().map(|w| (w.get("wx").num(), w.get("wy").num())).collect();
		if world[0].truthy() && sources.iter().any(|s| crate::walks::walks_near(data, &s.get("id"), &world[0].get("c"), &at)) {
			return None;
		}
	}
	// The points the arrow may take: outside elite camps, then not strays, each while any point is left.
	let elite_pts = spawn_points_of(data, elites, map, f);
	let in_camp = |p: &V| elite_pts.iter().filter(|&e| apart(e, p) <= SPOT_CLUSTER_YARDS).count() > 1;
	let strays = stray_points(&pts, &data.frame(map));
	let keep = |open: Vec<bool>, out: &dyn Fn(&V) -> bool| -> Vec<bool> {
		let rest: Vec<bool> = open.iter().zip(&pts).map(|(&o, p)| o && !out(p)).collect();
		if rest.contains(&true) {
			rest
		} else {
			open
		}
	};
	let mut open = vec![true; pts.len()];
	if !elite_pts.is_empty() {
		open = keep(open, &in_camp);
	}
	if !strays.is_empty() {
		open = keep(open, &|p: &V| strays.contains(&ptr_key(p)));
	}
	let from_goal = |i: usize| distance(data, map, px(&pts[i]), py(&pts[i]), x, y);
	let nearest = |only_open: bool| (0..pts.len()).filter(|&i| !only_open || open[i]).min_by(|&a, &b| ord(from_goal(a) - from_goal(b)));
	let at = match nearest(false) {
		Some(i) if !open[i] => nearest(true).map(|j| (round2(px(&pts[j])), round2(py(&pts[j])))),
		_ => None,
	};
	let mut order: Vec<usize> = (0..pts.len()).collect();
	order.sort_by(|&a, &b| (!open[a]).cmp(&!open[b]).then(ord(px(&pts[a]) - px(&pts[b]))).then(ord(py(&pts[a]) - py(&pts[b]))));
	let spots = order
		.into_iter()
		.map(|i| {
			let o = obj! { "x" => round2(px(&pts[i])), "y" => round2(py(&pts[i])), "r" => 0.0 };
			if !open[i] {
				o.set("alt", true);
			}
			o.into()
		})
		.collect();
	Some((spots, at))
}

/// A hand-placed goal whose target spawns at several places: the author's point first, every other place
/// an alternative; with `alt_sources`, only the other places of those sources. -> spots | Undef
fn hand_spots(data: &Data, sources: &[V], map: &V, f: &V, x: f64, y: f64, near: f64, alt_sources: Option<&[V]>) -> V {
	if !data.map_size(map).truthy() {
		return V::Undef;
	}
	let pts = spawn_points_of(data, sources, map, f);
	if !pts.iter().any(|p| distance(data, map, px(p), py(p), x, y) <= near) {
		return V::Undef;
	}
	let Some(sp) = spawn_spots(data, sources, map, f, x, y, &[]) else {
		return V::Undef;
	};
	let mut own_r = SPOT_MIN_RADIUS;
	let mut own_n = 0.0;
	let mut alts: Vec<(V, f64)> = Vec::new();
	for s in &sp.spots {
		let d = distance(data, map, num(s, "x"), num(s, "y"), x, y);
		if d <= num(s, "r") + SPOT_MIN_RADIUS {
			own_r = own_r.max((d + num(s, "r")).ceil());
			own_n += num(s, "n");
		} else if alt_sources.is_none() {
			alts.push((obj! { "x" => s.get("x"), "y" => s.get("y"), "r" => s.get("r"), "n" => s.get("n"), "alt" => true }.into(), d));
		}
	}
	if let Some(asp) = alt_sources.filter(|a| !a.is_empty()).and_then(|a| spawn_spots(data, a, map, f, x, y, &[])) {
		for s in &asp.spots {
			let d = distance(data, map, num(s, "x"), num(s, "y"), x, y);
			if d > num(s, "r") + SPOT_MIN_RADIUS {
				alts.push((obj! { "x" => s.get("x"), "y" => s.get("y"), "r" => s.get("r"), "n" => s.get("n"), "alt" => true }.into(), d));
			}
		}
	}
	alts.sort_by(|a, b| ord(jor(jor(a.1 - b.1, num(&a.0, "x") - num(&b.0, "x")), num(&a.0, "y") - num(&b.0, "y"))));
	let own: V = obj! { "x" => x, "y" => y, "r" => own_r, "n" => own_n }.into();
	let mut out = vec![own];
	out.extend(alts.into_iter().map(|a| a.0));
	out.into()
}

/// `spots` nearest (x, y) first (ties: by x, then y).
fn nearest_first(data: &Data, map: &V, spots: Vec<V>, x: f64, y: f64) -> Vec<V> {
	let mut ds: Vec<(V, f64)> = spots
		.into_iter()
		.map(|s| {
			let d = distance(data, map, num(&s, "x"), num(&s, "y"), x, y);
			(s, d)
		})
		.collect();
	ds.sort_by(|a, b| ord(jor(jor(a.1 - b.1, num(&a.0, "x") - num(&b.0, "x")), num(&a.0, "y") - num(&b.0, "y"))));
	ds.into_iter().map(|d| d.0).collect()
}

/// Players' recorded spots (#1963, recorded.rs): a kill, collect or interact goal bound to a quest objective
/// takes its places from the trusted spots `forge record learn` found that objective done at, where the spawns
/// give them the wrong size (Trouble in the Valley: 112 yd around Corporal Adamore's spawns, while players
/// loot Benedict's Orders within 47 yd of one point) or put the goal where nobody does it.
///
/// The goal takes the region of recorded spots at its places: those within RECORDED_MISS_YARDS of its point
/// or overlapping one of its open spawn areas, and every spot within SPREAD_YARDS of the region's, edge to
/// edge (the ground one search covers). A recorded spot holding spawn areas (their centres inside it, with
/// spawns in them) none of them bigger than it keeps those as open places: the camps within it are finer. Any
/// other is an area of its own radius (at least SPOT_MIN_RADIUS), best-backed first up to the caps spawn areas
/// have (SPREAD_CAP, searched spot by spot, when the places lie more than SPREAD_YARDS apart; else SPOT_CAP),
/// the rest alternatives, and a spawn area it overlaps is gone (the recorded spot is where that place is).
/// The goal's other spawn areas stay as they were, and so does its point, unless its first open spawn area
/// (the one the arrow starts with) went and the point lies more than RECORDED_MISS_YARDS outside the spots.
/// Recorded spots outside the region that no place of the goal overlaps are alternatives: the objective is
/// done there too, except a `collect`'s spot at the quest's giver (within GIVER_YARDS of its spawn) that no
/// source of the item spawns near (within RECORDED_MISS_YARDS of the spot's edge): there the item was in the
/// bags already, looted before the quest was taken and ticked where it was taken (the Razormane drops at Camp
/// Taurajo, 1,500 yd north of the Razormane at Blackthorn Ridge, #3788), and the arrow and While-here sent
/// players to the giver. A spot far from both stays: our spawn data does not know every place a mob stands.
///
/// With none at its places, the goal stays as it is while the data places its target there and knows a place
/// players do it at too (a spawn of one of `known` in a recorded spot: the sources the compiler placed the
/// goal among, or any candidate of the target for an author's point): players did it elsewhere on their way.
/// Else the data has the target where nobody does it, or nothing at the point: the goal takes the region of
/// the recorded spot nearest its point, the other spawn areas become alternatives, and a point more than
/// RECORDED_MISS_YARDS outside the region moves to its nearest place.
///
/// A goal of points (one place and no spawn areas, or spawn points of radius 0) has no area to reshape: it
/// keeps its point while the best-backed recorded spot holds it at a spawn of its target, within
/// SPOT_MIN_RADIUS of its edge (a spawn is finer than any area); else the region is its places (a creature
/// players meet at several places along its way: the spots are where they found it), its points outside the
/// region become alternatives, and a spawn point the goal moves away from stays one.
///
/// The `author`'s point (the guide's coordinates) at a spawn of a target that stands at several places, inside a
/// spot backed by at least half the players of the best-backed one, is that place: players do it there, though
/// more do it elsewhere (Westfall's oats at the Jansen Stead, #621). Its points stay, and the spots of the
/// target's other places are alternatives, never grown with it into one zone-wide search.
/// -> the move (yards from the old point, the recorded spot nearest it), if the point moved.
fn recorded_areas(data: &Data, goal: &V, sources: &[V], known: &[V], map: &V, f: &V, author: bool) -> Option<(f64, crate::recorded::Spot)> {
	use crate::recorded::Spot;
	let rec = crate::recorded::objective_spots(data, &goal.get("quest"), goal.get("oi").num(), map, f);
	if rec.is_empty() || !data.map_size(map).truthy() {
		return None;
	}
	let (x, y) = (goal.get("x").num(), goal.get("y").num());
	let radius = |s: &Spot| math_round(s.r).max(SPOT_MIN_RADIUS);
	let from = |s: &Spot, ax: f64, ay: f64| distance(data, map, s.x, s.y, ax, ay);
	let had = goal.get("spots").items();
	let pts = spawn_points_of(data, sources, map, f);
	let at_spawn = |ax: f64, ay: f64| pts.iter().any(|p| distance(data, map, px(p), py(p), ax, ay) <= SPOT_MIN_RADIUS);
	let pointed = had.iter().all(|s| num(s, "r") == 0.0);
	let points: Vec<(f64, f64)> = if had.is_empty() { vec![(x, y)] } else { had.iter().map(|s| (num(s, "x"), num(s, "y"))).collect() };
	// A spot that holds a point: the best-backed one; for the author's point at a target standing at several
	// places, any spot backed by at least half its players (a creature at one spawn met elsewhere walks: its
	// places stay searched).
	let holds = |s: &Spot| std::ptr::eq(s, &rec[0]) || (author && pts.len() > 1 && s.counted * 2.0 >= rec[0].counted);
	if pointed && points.iter().any(|&(ax, ay)| at_spawn(ax, ay) && rec.iter().any(|s| holds(s) && from(s, ax, ay) <= radius(s) + SPOT_MIN_RADIUS)) {
		return None;
	}
	let spawns_in = |s: &Spot| pts.iter().filter(|p| distance(data, map, px(p), py(p), s.x, s.y) <= radius(s)).count();
	let overlaps = |r: &Spot, s: &V| from(r, num(s, "x"), num(s, "y")) <= radius(r) + num(s, "r");
	let at_places = |r: &Spot| from(r, x, y) <= radius(r) + RECORDED_MISS_YARDS || had.iter().any(|s| !s.get("alt").truthy() && overlaps(r, s));
	let local: Vec<usize> = (0..rec.len()).filter(|&i| at_places(&rec[i])).collect();
	let elsewhere = local.is_empty();
	let home = had.iter().position(|s| !s.get("alt").truthy());
	let known_pts = spawn_points_of(data, known, map, f);
	if elsewhere && (home.is_some() || at_spawn(x, y)) && rec.iter().any(|r| known_pts.iter().any(|p| distance(data, map, px(p), py(p), r.x, r.y) <= radius(r))) {
		return None;
	}
	// The region: the spots at the goal's places (else the one nearest its point), grown spot by spot. The author's
	// point at a place of a target that stands at several places, at a spot that holds it (holds), is that place:
	// the spots of its other places are alternatives, never grown into one zone-wide search (#621). "At a place" is
	// within SPAWN_CHECK_YARDS of a spawn (the lint's own threshold for explicit coordinates) and "at a spot" within
	// RECORDED_MISS_YARDS of its edge, as for the spots at the goal's places: a route's or a record's point sits in
	// the middle of a camp, rarely on one spawn (#385's bears west of Tarren Mill, #340's Blackrock camp).
	let edge = |s: &Spot| from(s, x, y) - radius(s);
	let mut region: Vec<usize> = if elsewhere { (0..rec.len()).min_by(|&a, &b| ord(edge(&rec[a]) - edge(&rec[b]))).into_iter().collect() } else { local };
	let at_place = pts.iter().any(|p| distance(data, map, px(p), py(p), x, y) <= SPAWN_CHECK_YARDS);
	let placed = author && !elsewhere && pts.len() > 1 && at_place && region.iter().any(|&i| holds(&rec[i]) && from(&rec[i], x, y) <= radius(&rec[i]) + RECORDED_MISS_YARDS);
	let mut k = 0;
	while k < region.len() && !placed {
		let a = &rec[region[k]];
		for b in 0..rec.len() {
			if !region.contains(&b) && from(a, rec[b].x, rec[b].y) - radius(a) - radius(&rec[b]) <= SPREAD_YARDS {
				region.push(b);
			}
		}
		k += 1;
	}
	region.sort_unstable();
	let taken: Vec<&Spot> = region.iter().map(|&i| &rec[i]).collect();
	// Each recorded spot taken: covered by the spawn areas it holds when none is bigger than it, else an area. Only
	// areas holding spawns count (an author's point with none near is no camp).
	let mut kept: Vec<usize> = Vec::new();
	let mut own: Vec<&Spot> = Vec::new();
	for &r in &taken {
		let inside: Vec<usize> = (0..had.len()).filter(|&i| num(&had[i], "n") > 0.0 && from(r, num(&had[i], "x"), num(&had[i], "y")) <= radius(r)).collect();
		if !inside.is_empty() && inside.iter().all(|&i| num(&had[i], "r") <= radius(r)) {
			for i in inside {
				if !kept.contains(&i) {
					kept.push(i);
				}
			}
		} else {
			own.push(r);
		}
	}
	// The goal's other spawn areas: gone under an area of a recorded spot, else as they were (alternatives when the
	// recordings say the data has the target where nobody does it, or when they replace a goal's points).
	let gone = |i: usize| !kept.contains(&i) && own.iter().any(|r| overlaps(r, &had[i]));
	let rest_had: Vec<V> = (0..had.len())
		.filter(|&i| !kept.contains(&i) && !gone(i))
		.map(|i| {
			let o = had[i].as_obj().unwrap().spread();
			if elsewhere || pointed {
				o.set("alt", true);
			}
			V::from(o)
		})
		.collect();
	let (still, other): (Vec<V>, Vec<V>) = rest_had.into_iter().partition(|s| !s.get("alt").truthy());
	let centres: Vec<V> = own
		.iter()
		.map(|s| (s.x, s.y))
		.chain(kept.iter().map(|&i| (num(&had[i], "x"), num(&had[i], "y"))))
		.chain(still.iter().map(|s| (num(s, "x"), num(s, "y"))))
		.map(|(cx, cy)| V::from(vec![V::from(cx), V::from(cy)]))
		.collect();
	// (The author's place is held as the place even when players' spot about it is wider than SPREAD_YARDS: #385's
	// bears are killed over 350 yd of hills, and the step leads to its camp, not over them all.)
	let spread = !placed && centres.len() > 1 && extent90(&centres, &data.frame(map)) > SPREAD_YARDS;
	let (areas, rest) = own.split_at(own.len().min(if spread { SPREAD_CAP } else { SPOT_CAP }));
	let area = |s: &Spot, alt: bool| -> V {
		let o = obj! { "x" => s.x, "y" => s.y, "r" => radius(s) };
		let n = spawns_in(s);
		if n > 0 {
			o.set("n", n as f64);
		}
		if alt {
			o.set("alt", true);
		}
		o.into()
	};
	let mut open: Vec<V> = areas.iter().map(|s| area(s, false)).collect();
	open.extend(kept.iter().map(|&i| {
		let o = had[i].as_obj().unwrap().spread();
		o.delete("alt");
		V::from(o)
	}));
	open.extend(still);
	let mut alts: Vec<V> = rest.iter().map(|s| area(s, true)).collect();
	alts.extend(other);
	// The quest's givers on this map, in world yards: their spawns may be in the other frame (Tatternack's are live,
	// the Razormane goal's era).
	let quest = data.quest(&goal.get("quest"));
	let mut givers: Vec<(f64, f64)> = Vec::new();
	for kind in ["npc", "object"] {
		for id in quest.get("start").get(kind).items() {
			for s in data.spawns(kind, &id) {
				if !s.get("map").strict_eq(map) {
					continue;
				}
				let sf: V = if s.get("f").as_str() == Some("e") { "e".into() } else { V::Undef };
				for p in s.get("pts").items() {
					let w = crate::heights::world_point(data, &obj! { "map" => map.clone(), "x" => px(&p), "y" => py(&p), "f" => sf.clone() }.into());
					if w.truthy() {
						givers.push((w.get("wx").num(), w.get("wy").num()));
					}
				}
			}
		}
	}
	let at_giver = |r: &Spot| {
		let w = crate::heights::world_point(data, &obj! { "map" => map.clone(), "x" => r.x, "y" => r.y, "f" => f.clone() }.into());
		w.truthy() && givers.iter().any(|&(gx, gy)| hypot(w.get("wx").num() - gx, w.get("wy").num() - gy) <= radius(r) + GIVER_YARDS)
	};
	let sourced =
		|r: &Spot| goal.get("t").as_str() != Some("collect") || pts.is_empty() || pts.iter().any(|p| distance(data, map, px(p), py(p), r.x, r.y) <= radius(r) + RECORDED_MISS_YARDS) || !at_giver(r);
	for (i, r) in rec.iter().enumerate() {
		if !region.contains(&i) && !had.iter().any(|s| overlaps(r, s)) && sourced(r) {
			alts.push(area(r, true));
		}
	}
	let place_gone = elsewhere || home.is_none_or(gone);
	let moved = if !place_gone || taken.iter().any(|s| from(s, x, y) <= radius(s) + RECORDED_MISS_YARDS) {
		None
	} else {
		taken.iter().min_by(|a, b| ord(from(a, x, y) - from(b, x, y))).map(|s| (from(s, x, y), (*s).clone()))
	};
	// A point goal's spawn left behind is one more place the target spawns: an alternative, as spawn areas are.
	if moved.is_some() && had.is_empty() && at_spawn(x, y) {
		alts.push(obj! { "x" => x, "y" => y, "r" => SPOT_MIN_RADIUS, "n" => 1.0, "alt" => true }.into());
	}
	let (gx, gy) = match moved {
		Some((_, ref s)) => nearest_first(data, map, open.clone(), s.x, s.y).first().map_or((s.x, s.y), |p| (num(p, "x"), num(p, "y"))),
		None => (x, y),
	};
	let mut spots = if spread { walk(data, map, &open, gx, gy) } else { nearest_first(data, map, open, gx, gy) };
	spots.extend(nearest_first(data, map, alts, gx, gy));
	goal.set("spots", spots);
	if spread {
		goal.set("spread", true);
	} else {
		goal.as_obj().unwrap().delete("spread");
	}
	if moved.is_some() {
		goal.set("x", gx);
		goal.set("y", gy);
	}
	moved
}

/// The warning on an author's point recorded_areas moved: it lies outside every area players do the objective in.
fn warn_moved(r: &mut R<'_>, ln: &V, goal: &V, moved: Option<(f64, crate::recorded::Spot)>) {
	if let Some((yards, s)) = moved {
		let msg = format!(
			"players' recordings place quest {}.{} {} yd from this point: {} players within {} yd of {},{}",
			goal.get("quest"),
			goal.get("oi"),
			math_round(yards),
			s.counted,
			math_round(s.r),
			num_str(s.x),
			num_str(s.y)
		);
		r.warn(ln, msg, Some("the compiled goal leads there; move the point into that area"));
	}
}

/// The level of a kill or collect goal's spawn areas: the highest level of the mobs of `sources` that spawn in
/// each (within its radius), so the arrow can take the places at the player's level first (Engine, "Spawn
/// areas"). When every area has one, the goal's `lvl` is the one most share and only an area of another level
/// carries its own `lvl`; else each area with one carries it. An area holding only objects, or mobs of no
/// known level, has none.
fn spot_levels(data: &Data, goal: &V, sources: &[V], map: &V, f: &V) {
	let mobs: Vec<(f64, Vec<V>)> = sources
		.iter()
		.filter(|s| s.get("kind").as_str() == Some("npc"))
		.filter_map(|s| {
			let n = data.npc(&s.get("id"));
			if !n.truthy() {
				return None;
			}
			let top = if n.get("levelMax").num() > 0.0 { n.get("levelMax").num() } else { n.get("level").num() };
			(top > 0.0).then(|| (top, spawn_points_of(data, std::slice::from_ref(s), map, f)))
		})
		.collect();
	if mobs.is_empty() {
		return;
	}
	let spots = goal.get("spots").items();
	let levels: Vec<f64> = spots
		.iter()
		.map(|spot| {
			let (sx, sy, r) = (num(spot, "x"), num(spot, "y"), num(spot, "r"));
			mobs.iter().filter(|(_, pts)| pts.iter().any(|p| distance(data, map, px(p), py(p), sx, sy) <= r + 1.0)).map(|(top, _)| *top).fold(0.0, f64::max)
		})
		.collect();
	// With a level for every area, the goal's `lvl` is the one most of them share (the lowest of a tie) and an
	// area of another level carries its own: a field in a spot table costs memory in the game (#693).
	let base = if !levels.is_empty() && levels.iter().all(|&l| l > 0.0) {
		let count = |l: f64| levels.iter().filter(|&&o| o == l).count();
		levels.iter().copied().fold(None, |best: Option<f64>, l| match best {
			Some(b) if count(b) > count(l) || (count(b) == count(l) && b <= l) => Some(b),
			_ => Some(l),
		})
	} else {
		None
	};
	if let Some(b) = base {
		goal.set("lvl", b);
	}
	for (spot, &lvl) in spots.iter().zip(&levels) {
		if lvl > 0.0 && Some(lvl) != base {
			spot.set("lvl", lvl);
		}
	}
}

// ---- resolver state ----

struct R<'a> {
	data: &'a Data,
	file: String,
	diag: &'a mut Diagnostics,
	zone_cache: FxHashMap<usize, V>,
}

impl R<'_> {
	fn err(&mut self, ln: &V, msg: impl Into<String>, hint: Option<&str>) {
		self.diag.error(&self.file, ln.num(), msg, hint.map(String::from));
	}
	fn warn(&mut self, ln: &V, msg: impl Into<String>, hint: Option<&str>) {
		self.diag.warn(&self.file, ln.num(), msg, hint.map(String::from));
	}

	fn resolve_zone(&mut self, spec: &V) -> V {
		if !spec.truthy() {
			return V::Null;
		}
		let key = ptr_key(spec);
		if let Some(v) = self.zone_cache.get(&key) {
			return v.clone();
		}
		let data = self.data;
		let mut out = V::Null;
		if !spec.get("map").is_undef() {
			let z = data.zone(&spec.get("map"));
			if !z.truthy() && non_empty(&data.zones) {
				self.warn(&spec.get("line"), format!("map {} is not in zones.json", spec.get("map")), None);
			}
			let name: V = if z.truthy() && z.get("name").truthy() { z.get("name").to_js_string().into() } else { V::Undef };
			out = obj! { "id" => spec.get("map"), "name" => name }.into();
		} else {
			let found = data.zone_named(&spec.get("name").to_js_string());
			if !found.truthy() {
				self.err(&spec.get("line"), format!("unknown zone \"{}\" (not in zones.json; use `zone map <uiMapID>`)", spec.get("name")), None);
			} else {
				let zone = found.get("zone");
				if found.get("ambiguous").truthy() {
					let ids: Vec<V> = found.get("ambiguous").items().iter().map(|z| z.get("id")).collect();
					self.warn(&spec.get("line"), format!("zone \"{}\" matches maps {}; using {} (write `zone map <uiMapID>` to choose)", spec.get("name"), join(&ids, ", "), zone.get("id")), None);
				}
				out = obj! { "id" => zone.get("id"), "name" => zone.get("name").to_js_string() }.into();
			}
		}
		self.zone_cache.insert(key, out.clone());
		out
	}
}

/// Per skill line: { target, rank } (a V object, mutated in place like the JS map's values).
type ProfProgress = RefCell<Vec<(f64, V)>>;

struct Ctx<'a> {
	sides: V,
	used_maps: &'a [V],
	frame: (String, bool),
	layers: Vec<V>,
	prof: Option<&'a ProfProgress>,
	zone_id: V,
	loop_: bool,
	/// The step has gathering areas (`area <zone> "<name>" …`): they place its collect (apply_area_candidates).
	areas: bool,
}

fn only_of(c: &V) -> V {
	if !c.truthy() {
		return V::Undef;
	}
	let o: V = V::obj();
	set_if(&o, "classes", c.get("classes"));
	set_if(&o, "races", c.get("races"));
	set_if(&o, "factions", c.get("factions"));
	if o.is_empty() {
		V::Undef
	} else {
		o
	}
}

/// A `loop` step: its `goto` points are the places to search for its objectives,
/// or with none of those for the NPC of its accept, turnin and talk goals.
fn apply_loop(step: &V, s: &V, r: &mut R) {
	let data = r.data;
	let ln = s.get("loop");
	let goals = step.get("goals").items();
	let gotos: Vec<V> = goals.iter().filter(|g| g.get("t").as_str() == Some("goto")).cloned().collect();
	if gotos.iter().any(|g| g.get("x").is_undef()) {
		return;
	}
	if gotos.len() < 2 {
		return r.err(&ln, "`loop` needs at least two `goto` points in its step", Some("list the places to search as `goto x,y` lines, in the order to walk them"));
	}
	let first = gotos[0].clone();
	if gotos.iter().any(|g| !g.get("map").strict_eq(&first.get("map"))) {
		return r.err(&ln, "`loop` points must all be on one map", Some("split the search into a step per map"));
	}
	if gotos.iter().any(|g| !g.get("f").strict_eq(&first.get("f"))) {
		return r.err(&ln, "`loop` points must all be in one map frame: all Era, or all `live`", None);
	}
	if let Some(own) = gotos.iter().find(|g| g.get("only").truthy() || g.get("optional").truthy()) {
		return r.err(&own.hidden("_line"), "a `loop` point cannot be `optional` or have `only`: every goal of the loop searches it", None);
	}
	let sgoals = s.get("goals");
	let search = goals.iter().any(loop_target);
	let mut targets = goals
		.iter()
		.enumerate()
		.filter_map(|(i, g)| {
			let eligible = if search { loop_target(g) } else { g.get("t").as_str().is_some_and(|t| LOOP_NPC_VERBS.contains(&t)) };
			let source = sgoals.at(i);
			(eligible && !source.get("explicitCoords").truthy() && !source.get("anywhere").truthy() && !g.get("candidates").truthy()).then_some(g)
		})
		.peekable();
	if targets.peek().is_none() {
		return r.err(
			&ln,
			"`loop` needs an unpinned kill, collect, interact, skill or `use … quest Q.O` goal, or with none of those an accept, turnin or talk",
			Some("a goal placed with `@x,y` keeps its point; drop `loop` to walk the gotos as a path"),
		);
	}
	for goal in targets {
		goal.set("map", first.get("map"));
		goal.set("x", first.get("x"));
		goal.set("y", first.get("y"));
		if first.get("f").truthy() {
			goal.set("f", first.get("f"));
		} else {
			goal.as_obj().unwrap().delete("f");
		}
		let spots: Vec<V> = gotos
			.iter()
			.map(|g| {
				let rr = if !g.get("r").is_undef() { g.get("r") } else { LOOP_RADIUS.into() };
				obj! { "x" => g.get("x"), "y" => g.get("y"), "r" => rr }.into()
			})
			.collect();
		goal.set("spots", spots);
		goal.set("spread", true);
		// The loop's points are the author's, not the mobs' places: no level orders them (written order).
		goal.as_obj().unwrap().delete("lvl");
		goal.as_obj().unwrap().delete("z");
		set_if(goal, "z", crate::heights::goal_height(data, goal).unwrap_or_default());
		for p in goal.get("spots").items() {
			set_if(&p, "z", crate::heights::spot_height(data, goal, &p).unwrap_or_default());
		}
		if goal.get("t").as_str() == Some("collect") && goal.hidden("_drops").truthy() {
			loop_npcs(data, goal, &goal.hidden("_drops"), &first.get("map"), &first.get("f"));
		}
	}
	let kept: Vec<V> = goals.into_iter().filter(|g| g.get("t").as_str() != Some("goto")).collect();
	step.set("goals", kept);
}

/// `area <zone> "<name>" … at …` lines (parse.rs parse_area_candidate; resolve.js applyAreaCandidates): gathering
/// areas the step's `skill` goal (with `gain`) or unpinned `collect` goal (with `yield`) picks from at runtime, the
/// Engine's farm ranking (pickFor): one `candidates` entry per area, { map, x, y, f, faction, races, classes,
/// lvl = { min, max }, lap, gain | yield, respawn?, starter?, area (its name), aid (its AreaTable id: the client
/// names it in the player's language), near?, count, levels? = { min, max }, items?, skill? (the rank it asks), nodes?
/// = "<kind>,<kind>" (the node kinds the step gathers there), beasts? = "<npc>:<count>,…" (the creatures it skins
/// there), poly = "x,y;…" (its outline) }, x, y the middle of its
/// outline. The goal's own place is the first area's until the
/// Engine picks; an area goal has no spawn areas. Two unpinned `skill` goals of two professions (a paired gathering
/// step: Mining and Herbalism in one sweep) share the areas: each gets the same `candidates`, the Engine keeps one
/// pick for both (Own.areaMates).
fn apply_area_candidates(step: &V, s: &V, faction: &V, r: &mut R) {
	let areas = s.get("areas").items();
	let first_line = areas[0].get("line");
	if s.get("loop").truthy() {
		return r.err(&first_line, "gathering areas (`area <zone> \"<name>\" …`) and a bare `loop` are two kinds of place: use one kind in a step", None);
	}
	let sgoals = s.get("goals");
	let goals = step.get("goals").items();
	let mut targets: Vec<(V, &str)> = Vec::new();
	for (i, g) in goals.iter().enumerate() {
		let source = sgoals.at(i);
		let free = !source.get("explicitCoords").truthy() && !source.get("anywhere").truthy() && !g.get("candidates").truthy();
		match g.get("t").as_str() {
			Some("skill") if free => targets.push((g.clone(), "gain")),
			Some("collect") if free => targets.push((g.clone(), "yield")),
			_ => {}
		}
	}
	// Two or more: only `skill` goals, each of its own profession (a paired gathering step), share the areas.
	let shared = targets.len() >= 2 && targets.iter().all(|(_, per)| *per == "gain") && {
		let lines: Vec<String> = targets.iter().map(|(g, _)| if g.get("skillLine").truthy() { g.get("skillLine").to_js_string() } else { g.get("skill").to_js_string() }).collect();
		lines.iter().enumerate().all(|(i, l)| !lines[..i].contains(l))
	};
	if targets.len() != 1 && !shared {
		return r.err(
			&first_line,
			"gathering areas (`area <zone> \"<name>\" …`) need exactly one unpinned `skill` or `collect` goal in their step, or `skill` goals of different professions",
			Some("the areas pick the place of that one goal (or of every profession's skill goal in a paired gathering step)"),
		);
	}
	if goals.iter().any(|g| g.get("t").as_str() == Some("goto")) {
		return r.err(&first_line, "gathering areas (`area <zone> \"<name>\" …`) carry their own outline: drop the step's `goto` lines", None);
	}
	let goal = targets[0].0.clone();
	let per = targets[0].1;
	let pack = |pts: &V| pts.items().iter().map(|p| format!("{},{}", crate::emit::lua_number(p.at(0).num(), 2), crate::emit::lua_number(p.at(1).num(), 2))).collect::<Vec<String>>().join(";");
	let mut seen: Vec<String> = Vec::new();
	let mut candidates: Vec<V> = Vec::new();
	for a in &areas {
		let ln = a.get("line");
		if !a.get(per).truthy() {
			let other = if per == "gain" { "yield" } else { "gain" };
			r.err(&ln, format!("an area for a `{}` goal takes `{per}`, not `{other}`", goal.get("t").to_js_string()), None);
			continue;
		}
		let zone = r.resolve_zone(&a.get("zone"));
		if !zone.truthy() {
			continue;
		}
		let o = a.get("only");
		let list = |k: &str| o.get(k).items().iter().map(|v| v.to_js_string()).collect::<Vec<String>>().join(",");
		let key = format!("{}|{}|{}|{}|{}|{}", zone.get("id").to_js_string(), a.get("name").to_js_string(), a.get("near").truthy(), a.get("lvl").to_js_string(), list("factions"), list("races"));
		if seen.contains(&key) {
			r.err(&ln, format!("the area \"{}\" at level {} is listed twice in this step for the same characters", a.get("name").to_js_string(), a.get("lvl").to_js_string()), None);
			continue;
		}
		seen.push(key);
		let poly = a.get("poly").items();
		let mid = |k: usize| {
			let v: Vec<f64> = poly.iter().map(|p| p.at(k).num()).collect();
			let lo = v.iter().cloned().fold(f64::INFINITY, f64::min);
			let hi = v.iter().cloned().fold(f64::NEG_INFINITY, f64::max);
			((lo + hi) / 2.0 * 100.0).round() / 100.0
		};
		let c: V = obj! { "map" => zone.get("id"), "x" => mid(0), "y" => mid(1) }.into();
		if !a.get("live").truthy() {
			c.set("f", "e");
		}
		let mut sides = o.get("factions").items();
		if sides.is_empty() && faction.truthy() {
			sides = vec![faction.clone()];
		}
		let tag = match sides.first().and_then(|s| s.as_str()) {
			Some("Alliance") if sides.len() == 1 => "A",
			Some("Horde") if sides.len() == 1 => "H",
			_ => "AH",
		};
		c.set("faction", tag);
		set_if(&c, "races", o.get("races"));
		set_if(&c, "classes", o.get("classes"));
		c.set("lvl", obj! { "min" => a.get("lvl"), "max" => a.get("lvl") });
		c.set("lap", a.get("lap"));
		c.set(per, a.get(per));
		set_if(&c, "respawn", a.get("respawn"));
		if a.get("starter").truthy() {
			c.set("starter", true);
		}
		c.set("area", a.get("name"));
		let sub = crate::areas::area_named(&r.data.areas, &a.get("name"), &zone.get("areaId"));
		if sub.truthy() {
			c.set("aid", sub.get("id"));
		}
		if a.get("near").truthy() {
			c.set("near", true);
		}
		c.set("count", a.get("count"));
		let lv = a.get("levels");
		if lv.truthy() {
			c.set("levels", obj! { "min" => lv.at(0), "max" => lv.at(1) });
		}
		let items = a.get("items").items();
		if !items.is_empty() {
			c.set("items", items.iter().map(|v| v.to_js_string()).collect::<Vec<String>>().join(","));
		}
		if a.get("skill").truthy() {
			c.set("skill", a.get("skill"));
		}
		if a.get("beasts").truthy() {
			c.set("beasts", a.get("beasts"));
		}
		let nodes = a.get("nodes").items();
		if !nodes.is_empty() {
			c.set("nodes", nodes.iter().map(|v| v.to_js_string()).collect::<Vec<String>>().join(","));
		}
		c.set("poly", pack(&a.get("poly")));
		// A water's fishing stands (land at its shore): the arrow's targets, "x,y;x,y".
		if !a.get("stands").is_undef() {
			c.set("stands", pack(&a.get("stands")));
		}
		candidates.push(c);
	}
	let Some(c0) = candidates.first().cloned() else { return };
	let list = V::from(candidates);
	for (goal, _) in &targets {
		goal.set("map", c0.get("map"));
		goal.set("x", c0.get("x"));
		goal.set("y", c0.get("y"));
		if c0.get("f").truthy() {
			goal.set("f", c0.get("f"));
		} else {
			goal.as_obj().unwrap().delete("f");
		}
		for k in ["spots", "spread", "lvl", "z"] {
			goal.as_obj().unwrap().delete(k);
		}
		goal.set("candidates", list.clone());
	}
}

/// `skill <Profession> <N> nearest` (#2529): the step's `goto` points are the places to do it, each for the
/// characters its own `only` and the step's name (faction, races, classes). They become the goal's
/// `candidates`, so the arrow leads to the one nearest the player when the step comes up, as for
/// `train … nearest`; the gotos leave the step.
fn apply_nearest(step: &V, s: &V, faction: &V, r: &mut R) {
	let sgoals = s.get("goals").items();
	let Some(at) = sgoals.iter().position(|g| g.get("verb").as_str() == Some("skill") && g.get("nearest").truthy()) else { return };
	let ln = sgoals[at].get("line");
	if s.get("loop").truthy() {
		return r.err(&ln, "`skill … nearest` picks one of the step's points, `loop` walks them all: drop one of the two", None);
	}
	if sgoals[at].get("explicitCoords").truthy() {
		return r.err(&ln, "`skill … nearest` takes its places from the step's `goto` points: drop `@x,y`", None);
	}
	let goals = step.get("goals").items();
	let gotos: Vec<V> = goals.iter().filter(|g| g.get("t").as_str() == Some("goto")).cloned().collect();
	if gotos.iter().any(|g| g.get("x").is_undef()) {
		return;
	}
	if gotos.len() < 2 {
		return r.err(&ln, "`skill … nearest` needs at least two `goto` points in its step", Some("list the places as `goto x,y` lines; for one place, drop `nearest`"));
	}
	if let Some(own) = gotos.iter().find(|g| g.get("optional").truthy()) {
		return r.err(&own.hidden("_line"), "a `skill … nearest` point cannot be `optional`: it is one of the places the arrow may pick", None);
	}
	goals[at].set("candidates", place_candidates(&gotos, step, faction));
	let kept: Vec<V> = goals.into_iter().filter(|g| g.get("t").as_str() != Some("goto")).collect();
	step.set("goals", kept);
}

/// The places of `gotos` as smart-target candidates, each for the characters its own `only` and the step's name
/// (faction, races, classes; else the guide's faction).
fn place_candidates(gotos: &[V], step: &V, faction: &V) -> Vec<V> {
	let outer = step.get("only");
	let pick = |o: &V, k: &str| -> V {
		let v = o.get(k);
		if v.is_undef() {
			outer.get(k)
		} else {
			v
		}
	};
	gotos
		.iter()
		.map(|g| {
			let o = g.get("only");
			let c: V = obj! { "map" => g.get("map"), "x" => g.get("x"), "y" => g.get("y") }.into();
			set_if(&c, "f", g.get("f"));
			let mut sides = pick(&o, "factions").items();
			if sides.is_empty() && faction.truthy() {
				sides = vec![faction.clone()];
			}
			let tag = match sides.first().and_then(|s| s.as_str()) {
				Some("Alliance") if sides.len() == 1 => "A",
				Some("Horde") if sides.len() == 1 => "H",
				_ => "AH",
			};
			c.set("faction", tag);
			set_if(&c, "races", pick(&o, "races"));
			set_if(&c, "classes", pick(&o, "classes"));
			c
		})
		.collect()
}

/// `goto x,y ["Text"] nearest` (docs/GUIDE_FORMAT.md, "Smart targets"): the step's `nearest` gotos are one goal, a
/// place of a kind with many spots (a profession guide's "Go to an anvil"). They become the first one's
/// `candidates`, so the arrow leads to the one nearest the player when the step comes up, and arriving at any of
/// them finishes it; the goal keeps no place of its own.
fn apply_goto_nearest(step: &V, s: &V, faction: &V, r: &mut R) {
	let sgoals = s.get("goals").items();
	let idx: Vec<usize> = (0..sgoals.len()).filter(|&i| sgoals[i].get("verb").as_str() == Some("goto") && sgoals[i].get("nearest").truthy()).collect();
	let Some(&first) = idx.first() else { return };
	let ln = sgoals[first].get("line");
	if s.get("loop").truthy() {
		return r.err(&ln, "`goto … nearest` picks one of the step's points, `loop` walks them all: drop one of the two", None);
	}
	if sgoals.iter().any(|g| g.get("verb").as_str() == Some("skill") && g.get("nearest").truthy()) {
		return r.err(&ln, "`goto … nearest` and `skill … nearest` both take the step's points: use one", None);
	}
	let goals = step.get("goals").items();
	let gotos: Vec<V> = idx.iter().map(|&i| goals[i].clone()).collect();
	if gotos.iter().any(|g| g.get("x").is_undef()) {
		return;
	}
	if gotos.len() < 2 {
		return r.err(&ln, "`goto … nearest` needs at least two `nearest` points in its step", Some("for one place, drop `nearest`"));
	}
	if let Some(&own) = idx.iter().find(|&&i| sgoals[i].get("optional").truthy()) {
		return r.err(&sgoals[own].get("line"), "a `goto … nearest` point cannot be `optional`: it is one of the places the arrow may pick", None);
	}
	let goal = &gotos[0];
	goal.set("candidates", place_candidates(&gotos, step, faction));
	for k in ["map", "x", "y", "f", "z", "area", "only"] {
		goal.as_obj().unwrap().delete(k);
	}
	let kept: Vec<V> = goals.into_iter().enumerate().filter(|(i, _)| !idx[1..].contains(i)).map(|(_, g)| g).collect();
	step.set("goals", kept);
}

/// A step only a player who chose the group way follows: `when group <quest>`, `when dungeon "<Name>"`.
fn opt_in_step(step: &V) -> bool {
	step.get("when").items().iter().any(|p| !p.get("neg").truthy() && matches!(p.get("k").as_str(), Some("group") | Some("dungeon")))
}

/// The guide menu's "Group" chip (#1358): some goal on the route every player follows needs a group.
/// Not an `optional` goal; not one in an opt-in step (opt_in_step) or of a quest accepted only in one
/// (its later goals go with the accept, as validate's group_quests_of); not the turn-in of a dungeon or
/// raid quest (the run was the group content, handing it in is not); not an object's work among elites
/// (`near`: a warning on the step, #1778).
fn route_needs_group(steps: &[V]) -> bool {
	let mut only: FxHashMap<String, bool> = FxHashMap::default();
	for step in steps {
		for goal in step.get("goals").items() {
			if goal.get("t").as_str() == Some("accept") && !goal.get("quest").is_undef() {
				let k = stringify(&goal.get("quest"), None);
				let prev = only.get(&k).copied();
				only.insert(k, prev != Some(false) && opt_in_step(step));
			}
		}
	}
	steps.iter().filter(|s| !opt_in_step(s)).any(|step| {
		step.get("goals").items().iter().any(|goal| {
			let group = goal.get("group");
			let quest = goal.get("quest");
			group.truthy()
				&& !goal.get("optional").truthy()
				&& !(!quest.is_undef() && only.get(&stringify(&quest, None)) == Some(&true))
				&& !(goal.get("t").as_str() == Some("turnin") && matches!(group.get("kind").as_str(), Some("dungeon") | Some("raid")))
				&& !group.get("near").truthy()
		})
	})
}

/// The levels a guide's header spans: its plain `levels` and every `levels <min>-<max> <Faction>` together.
fn guide_levels(h: &V) -> Option<(f64, f64)> {
	let mut ranges = vec![h.get("levels")];
	let by = h.get("factionLevels");
	ranges.extend(by.keys().iter().map(|f| by.get(f)));
	ranges.iter().filter(|r| r.truthy()).fold(None, |acc, r| {
		let (lo, hi) = (r.get("min").num(), r.get("max").num());
		Some(acc.map_or((lo, hi), |(a, b): (f64, f64)| (a.min(lo), b.max(hi))))
	})
}

/// `resolveGuide(ast, data, diag, { pack, author })`.
pub fn resolve_guide(ast: &V, data: &Data, diag: &mut Diagnostics, pack: Option<&str>, author: Option<&str>) -> V {
	let file = ast.get("file").as_str().unwrap_or("").to_string();
	let mut r = R { data, file, diag, zone_cache: FxHashMap::default() };
	let r = &mut r;
	let h = ast.get("header");

	let guide: V = obj! { "id" => ast.get("id") }.into();
	guide.set("pack", pack.filter(|p| !p.is_empty()).unwrap_or("guides"));
	guide.set("title", h.get("title"));
	set_if(&guide, "faction", h.get("faction"));
	set_if(&guide, "races", h.get("races"));
	set_if(&guide, "classes", h.get("classes"));
	// `levels <min>-<max> <Faction>` (parse.rs): each faction's range in `factionLevels`, the plain one standing in for a
	// faction without its own; minLevel/maxLevel span them all (what a Polestar that reads no `factionLevels` shows).
	let levels = guide_levels(&h);
	if let Some((lo, hi)) = levels {
		guide.set("minLevel", lo);
		guide.set("maxLevel", hi);
	}
	if h.get("factionLevels").truthy() {
		let by = V::obj();
		for f in ["Alliance", "Horde"] {
			let r = if h.get("factionLevels").get(f).truthy() { h.get("factionLevels").get(f) } else { h.get("levels") };
			if r.truthy() {
				by.set(f, V::Obj(obj! { "min" => r.get("min"), "max" => r.get("max") }));
			}
		}
		guide.set("factionLevels", by);
	}
	guide.set("category", canonical_category(&h.get("category"), ast, r));
	// `kind`: what the guide window shows for it (docs/GUIDE_FORMAT.md, "Guide kind"); written out only when set,
	// the addon takes it from the category otherwise.
	let kind = h.get("kind");
	if !kind.is_undef() {
		let k = kind.to_js_string();
		if KINDS.contains(&k.as_str()) {
			guide.set("kind", k.as_str());
		} else {
			r.err(&ast.get("lines").get("kind"), format!("unknown kind \"{}\" (known: {})", k, KINDS.join(", ")), None);
		}
	}
	// `skills`: the skill lines the guide levels (docs/GUIDE_FORMAT.md, "Guide kind"), as `skillLines`; a paired
	// profession guide names both, so the window can show two skill bars.
	let skills = h.get("skills");
	if skills.truthy() && data.has_professions {
		let mut lines = Vec::new();
		for name in skills.items() {
			let p = data.profession_named(&name.to_js_string());
			if p.truthy() {
				lines.push(p.get("id"));
			} else {
				r.err(&ast.get("lines").get("skills"), format!("unknown profession \"{}\" in `skills`", name.to_js_string()), None);
			}
		}
		if lines.len() == skills.items().len() {
			guide.set("skillLines", lines);
		}
	}
	set_if(&guide, "folder", h.get("folder"));
	set_if(&guide, "keywords", h.get("keywords"));
	if h.get("collects").truthy() {
		guide.set("collects", h.get("collects").items());
		let have_items = non_empty(&data.items);
		for id in h.get("collects").items() {
			if have_items && !data.item(&id).truthy() {
				r.warn(&ast.get("lines").get("collects"), format!("`collects` item {id} is not in data (new Forever content?)"), None);
			}
		}
	}
	if h.get("reward").truthy() {
		// A guide with more than one choice line (one piece of each slot, a cut per spec) numbers its choice
		// entries by line (`group`), so the guide menu shows each line as a row of its own; with one choice
		// line they stay one list, as before.
		let mut choice_lines: Vec<f64> = Vec::new();
		for e in h.get("reward").items() {
			let line = e.get("line").num();
			if e.get("choice").truthy() && !choice_lines.contains(&line) {
				choice_lines.push(line);
			}
		}
		let mut list = Vec::new();
		for e in h.get("reward").items() {
			if !e.get("text").is_undef() {
				list.push(obj! { "text" => e.get("text") }.into());
				continue;
			}
			if !e.get("spell").is_undef() {
				if !e.get("spellName").truthy() {
					r.err(&e.get("line"), format!("reward spell {} needs its name: `reward spell {} \"Spell name\"`", e.get("spell"), e.get("spell")), None);
				}
				list.push(obj! { "spell" => e.get("spell"), "spellName" => e.get("spellName") }.into());
				continue;
			}
			let known = data.item(&e.get("item"));
			let out: V = obj! { "item" => e.get("item") }.into();
			let name: V = if e.get("itemName").truthy() {
				e.get("itemName")
			} else if known.truthy() && known.get("name").truthy() {
				known.get("name").to_js_string().into()
			} else {
				V::Null
			};
			if !name.truthy() {
				r.err(&e.get("line"), format!("reward item {} is not in data; give its name: `{} \"Item name\"`", e.get("item"), e.get("item")), Some(FIND_ID_HINT));
			} else {
				out.set("itemName", name);
			}
			set_if(&out, "quality", e.get("quality"));
			if e.get("choice").truthy() {
				out.set("choice", true);
				if choice_lines.len() > 1 {
					let line = e.get("line").num();
					out.set("group", (choice_lines.iter().position(|&l| l == line).unwrap_or(0) + 1) as f64);
				}
			}
			list.push(out);
		}
		guide.set("reward", list);
	}
	set_if(&guide, "why", h.get("why"));
	if guide.get("category").as_str() == Some("Class") {
		if !h.get("reward").truthy() {
			r.warn(&ast.get("line"), "a Class guide needs `reward`: what its chain gives (`reward item <id>`, `reward spell <id> \"Name\"` or `reward text <words>`), shown in the guide menu", None);
		}
		if !h.get("why").truthy() {
			r.warn(&ast.get("line"), "a Class guide needs `why`: one short line on why the chain is worth doing, shown in the guide menu", None);
		}
	}
	let hz = r.resolve_zone(&h.get("zone"));
	if hz.truthy() {
		guide.set("zone", hz.get("id"));
		set_if(&guide, "zoneName", hz.get("name"));
	}
	let next = h.get("next");
	if next.truthy() && !next.is_empty() {
		guide.set("next", next.at(0));
		if next.len() > 1 || h.get("nextWhen").truthy() {
			guide.set("nextChoices", next.items());
		}
	}
	let steps = ast.get("steps").items();
	if h.get("nextWhen").truthy() {
		let last_step = steps.last().cloned().unwrap_or_default();
		let last_goal = if last_step.truthy() { last_step.get("goals").items().last().cloned().unwrap_or_default() } else { V::Undef };
		let spec = if last_step.truthy() && last_step.get("zone").truthy() {
			last_step.get("zone")
		} else if last_goal.truthy() {
			last_goal.get("zone")
		} else {
			last_goal.clone()
		};
		let ez = r.resolve_zone(&spec);
		let end_zone = if ez.truthy() { ez } else { hz.clone() };
		// The factions the guide is for, narrowed by its races (a `taxi` predicate's flight master), when asked.
		let guide_sides = || {
			let factions: V = if h.get("faction").truthy() { vec![h.get("faction")].into() } else { V::Null };
			let layer: V = obj! {
				"factions" => factions.clone(),
				"races" => if h.get("races").truthy() { h.get("races") } else { V::Null },
				"classes" => if h.get("classes").truthy() { h.get("classes") } else { V::Null },
			}
			.into();
			smart_sides(&sides_for(&[factions]), &crate::conditions::applicable(&[layer]))
		};
		let nw: V = V::obj();
		guide.set("nextWhen", nw.clone());
		for id in h.get("next").items() {
			let key = id.to_js_string();
			let p = h.get("nextWhen").get(&key);
			if !p.truthy() {
				continue;
			}
			match p.get("k").as_str() {
				Some("done") => {
					r.err(&p.get("line"), "`done` checks a step of the guide being played: it cannot decide a `next` option", Some("use a predicate on the character, such as `turnedin <quest>`"))
				}
				Some("group") => r.err(&p.get("line"), "`group` asks the player at a step of the guide: it cannot decide a `next` option", Some("put `when group <quest>` on the steps of that quest")),
				Some("way") => {
					r.err(&p.get("line"), "`way` is the pick made in the guide being played: it cannot decide a `next` option", Some("offer the guides of each way with a predicate on the character"))
				}
				_ => {
					let zid = if end_zone.truthy() { end_zone.get("id") } else { V::Null };
					let w = resolve_when(&vec![p.clone()].into(), &zid, None, &guide_sides, r);
					nw.set(&key, w);
				}
			}
		}
	}
	set_if(&guide, "pitch", h.get("pitch"));
	set_if(&guide, "pros", h.get("pros"));
	set_if(&guide, "cons", h.get("cons"));
	let author_v: V = if h.get("author").truthy() {
		h.get("author")
	} else if let Some(a) = author.filter(|a| !a.is_empty()) {
		a.into()
	} else {
		"Polestar".into()
	};
	guide.set("author", author_v);
	guide.set("version", if !h.get("version").is_undef() { h.get("version") } else { 1.into() });
	// `section <Profession> <from>-<to>`: { skill, skillLine, from, to } per heading (a step's `section`
	// is its index, 1-based); the engine starts a profession guide at the section the player's skill is in.
	if ast.get("sections").truthy() {
		let mut out_secs = Vec::new();
		let mut prev: Option<V> = None;
		// A guide whose `skills` names two professions (a paired guide) alternates their sections: each
		// profession's own sections rise in order.
		let paired: Vec<String> = if h.get("skills").items().len() > 1 { h.get("skills").items().iter().map(|s| s.to_js_string().to_lowercase()).collect() } else { Vec::new() };
		let mut prev_of: Vec<(String, V)> = Vec::new();
		// Another way of a fork starts again where an earlier section started (`when` keeps its steps apart).
		let mut starts: std::collections::HashSet<String> = std::collections::HashSet::new();
		for sec in ast.get("sections").items() {
			let out = V::obj();
			let ln = sec.get("line");
			let p = data.profession_named(&sec.get("skill").to_js_string());
			if p.truthy() {
				out.set("skill", p.get("name").to_js_string());
				out.set("skillLine", p.get("id"));
			} else if sec.get("skillQuoted").truthy() {
				out.set("skill", sec.get("skill"));
				r.warn(
					&ln,
					format!(
						"profession \"{}\" is not in data{}; using the explicit name (new Forever content?)",
						sec.get("skill"),
						if data.has_professions { "" } else { " (professions.json missing)" }
					),
					None,
				);
			} else {
				r.err(&ln, format!("unknown profession \"{}\"; quote the name to use it anyway: `section \"{}\" {}-{}`", sec.get("skill"), sec.get("skill"), sec.get("from"), sec.get("to")), None);
			}
			let start = format!("{}|{}", sec.get("skill").to_js_string(), sec.get("from").num());
			let again = starts.contains(&start);
			let own = sec.get("skill").to_js_string().to_lowercase();
			if paired.contains(&own) {
				if let Some((_, before)) = prev_of.iter().find(|(k, _)| *k == own) {
					if sec.get("from").num() < before.get("from").num() && !again {
						r.warn(
							&ln,
							format!(
								"section {} {}-{} comes after {} {}-{}: each profession's sections rise in order",
								sec.get("skill"),
								sec.get("from"),
								sec.get("to"),
								before.get("skill"),
								before.get("from"),
								before.get("to")
							),
							None,
						);
					}
				}
				prev_of.retain(|(k, _)| *k != own);
				prev_of.push((own, sec.clone()));
			} else if let Some(pv) = &prev {
				if !pv.get("skill").strict_eq(&sec.get("skill")) || (sec.get("from").num() < pv.get("from").num() && !again) {
					r.warn(
						&ln,
						format!(
							"section {} {}-{} comes after {} {}-{}: a guide's sections are one profession's skill ranges in rising order",
							sec.get("skill"),
							sec.get("from"),
							sec.get("to"),
							pv.get("skill"),
							pv.get("from"),
							pv.get("to")
						),
						None,
					);
				}
			}
			starts.insert(start);
			prev = Some(sec.clone());
			out.set("from", sec.get("from"));
			out.set("to", sec.get("to"));
			out_secs.push(out);
		}
		guide.set("sections", V::from(out_secs));
	}
	let gsteps: V = V::arr();
	guide.set("steps", gsteps.clone());
	guide.set_hidden("_ast", ast.clone());

	// Every zone the guide sets anywhere (header and `zone` directives).
	let mut zones_set: Vec<V> = Vec::new();
	if hz.truthy() {
		zones_set.push(hz.get("id"));
	}
	for s in &steps {
		for g in s.get("goals").items() {
			let z = r.resolve_zone(&g.get("zone"));
			if z.truthy() && !includes(&zones_set, &z.get("id")) {
				zones_set.push(z.get("id"));
			}
		}
	}

	// Where the next goal's spawn is picked from: the last goal with coordinates (`prev`) and the maps used, most
	// recent first. Two cursors: the dungeon runner's takes in every step, the solo route's leaves out a dungeon's
	// steps (`when dungeon "<Name>"`), which a character who skips the dungeon never walks. A step for the runners
	// is placed from the runner's cursor and every other step from the solo route's, so the solo route compiles as
	// it would without the dungeon steps (Skip keeps the solo route's steps).
	struct Cursor {
		prev: V,
		used_maps: Vec<V>,
	}
	impl Cursor {
		fn use_map(&mut self, m: &V) {
			if let Some(i) = self.used_maps.iter().position(|x| x.strict_eq(m)) {
				self.used_maps.remove(i);
			}
			self.used_maps.insert(0, m.clone());
		}
	}
	const RUNNER: usize = 0;
	const SOLO: usize = 1;
	let mut cursors = [Cursor { prev: V::Null, used_maps: Vec::new() }, Cursor { prev: V::Null, used_maps: Vec::new() }];
	let classes_of = |race: &str, side: &str| data.race_classes(race, side);
	let head_factions: V = if h.get("faction").truthy() { vec![h.get("faction")].into() } else { V::Null };
	let head_layer: V = obj! {
		"factions" => head_factions.clone(),
		"races" => if h.get("races").truthy() { h.get("races") } else { V::Null },
		"classes" => if h.get("classes").truthy() { h.get("classes") } else { V::Null },
	}
	.into();
	struct Setter {
		spec: V,
		only: V,
		who: Vec<String>,
	}
	let setters: Vec<Setter> = steps
		.iter()
		.filter(|s| s.get("zone").truthy())
		.map(|s| Setter { spec: s.get("zone"), only: s.get("only"), who: crate::conditions::character_keys(&[head_layer.clone(), s.get("only")], Some(&classes_of)) })
		.collect();
	let zone_of_others = |r: &mut R, s: &V, g: &V| -> Option<(V, V, usize)> {
		let own = setters.iter().position(|z| z.spec.strict_eq(&g.get("zone")));
		let here = r.resolve_zone(&g.get("zone"));
		let own = own?;
		if !here.truthy() {
			return None;
		}
		for k in crate::conditions::character_keys(&[head_layer.clone(), s.get("only"), g.get("only")], Some(&classes_of)) {
			if setters[own].who.contains(&k) {
				continue;
			}
			let mut spec = if h.get("zone").truthy() { h.get("zone") } else { V::Null };
			for z in &setters {
				if z.spec.get("line").num() > g.get("line").num() {
					break;
				}
				if z.who.contains(&k) {
					spec = z.spec.clone();
				}
			}
			let there = r.resolve_zone(&spec);
			if there.truthy() && !there.get("id").strict_eq(&here.get("id")) {
				return Some((here, there, own));
			}
		}
		None
	};
	let frame_default = (if h.get("coords").truthy() { h.get("coords").to_js_string() } else { "era".to_string() }, !h.get("coords").is_undef());
	let prof_progress: ProfProgress = RefCell::new(Vec::new());
	for s in &steps {
		let step: V = V::obj();
		set_if(&step, "title", s.get("title"));
		set_if(&step, "note", s.get("tip"));
		let image = s.get("image");
		if image.truthy() {
			let file = image.get("path").to_js_string().replace('/', "\\");
			let img: V = if image.get("w").truthy() { obj! { "file" => file, "w" => image.get("w"), "h" => image.get("h") }.into() } else { obj! { "file" => file }.into() };
			step.set("image", img);
			step.set_hidden("_imageSpec", image.clone());
		}
		set_if(&step, "only", only_of(&s.get("only")));
		let sgoals = s.get("goals").items();
		let zspec = if s.get("zone").truthy() {
			s.get("zone")
		} else if let Some(g0) = sgoals.first().filter(|g| g.truthy()) {
			g0.get("zone")
		} else {
			V::Undef
		};
		let step_zone = r.resolve_zone(&zspec);
		let szid = if step_zone.truthy() { step_zone.get("id") } else { V::Null };
		// The factions the step is for, narrowed by its races as a goal's (a `taxi` predicate's flight master), when asked.
		let step_sides = || {
			let only = s.get("only");
			let factions = if only.truthy() { only.get("factions") } else { only.clone() };
			smart_sides(&sides_for(&[head_factions.clone(), factions]), &crate::conditions::applicable(&[head_layer.clone(), only]))
		};
		set_if(&step, "when", resolve_when(&s.get("when"), &szid, levels, &step_sides, r));
		set_if(&step, "label", s.get("label"));
		set_if(&step, "along", s.get("along"));
		set_if(&step, "section", s.get("section"));
		let loop_spec = s.get("routeLoop");
		if loop_spec.truthy() {
			step.set("loop", obj! { "to" => loop_spec.get("to"), "mode" => loop_spec.get("mode") });
		}
		if s.get("skipto").truthy() {
			let mut list = Vec::new();
			for k in s.get("skipto").items() {
				let w = resolve_when(&vec![k.get("when")].into(), &szid, None, &step_sides, r);
				list.push(obj! { "to" => k.get("to"), "when" => w.at(0) }.into());
			}
			step.set("skipto", list);
		}
		let step_goals: V = V::arr();
		step.set("goals", step_goals.clone());
		step.set_hidden("_line", s.get("line"));
		step.set_hidden("_only", s.get("only"));
		let for_runners = step.get("when").items().iter().any(|p| p.get("k").as_str() == Some("dungeon") && !p.get("neg").truthy());
		let at = if for_runners { RUNNER } else { SOLO };
		let moves = if for_runners { RUNNER..RUNNER + 1 } else { RUNNER..SOLO + 1 };
		for g in &sgoals {
			let zone = r.resolve_zone(&g.get("zone"));
			let zone_id = if zone.truthy() { zone.get("id") } else { V::Null };
			let sonly = s.get("only");
			let gonly = g.get("only");
			let sides = sides_for(&[head_factions.clone(), if sonly.truthy() { sonly.get("factions") } else { sonly.clone() }, if gonly.truthy() { gonly.get("factions") } else { gonly.clone() }]);
			let um = cursors[at].used_maps.clone();
			let ctx = Ctx {
				sides,
				used_maps: &um,
				frame: if g.get("frame").truthy() { (g.get("frame").to_js_string(), true) } else { frame_default.clone() },
				layers: vec![head_layer.clone(), sonly.clone(), gonly.clone()],
				prof: Some(&prof_progress),
				zone_id: zone_id.clone(),
				loop_: s.get("loop").truthy(),
				areas: s.get("areas").truthy(),
			};
			let goal = resolve_goal(g, &zone_id, &cursors[at].prev, r, &ctx);
			goal.set_hidden("_line", g.get("line"));
			goal.set_hidden("_only", if gonly.truthy() { gonly.clone() } else { V::Null });
			step_goals.push(goal.clone());
			if guide.get("category").as_str() == Some("Leveling") && !goal.get("profLine").is_undef() && !goal.get("optional").truthy() {
				let line = goal.get("profLine").num();
				let prog = prof_progress.borrow().iter().find(|(k, _)| *k == line).map(|(_, v)| v.clone());
				let rank = goal.get("profRank").num();
				let ok = prog.as_ref().is_some_and(|p| p.get("target").num() >= rank || (p.get("rank").num() >= 1.0 && rank <= 1.0));
				// A step gated `when skill <profession> <n>` shows only to characters at that rank, and one
				// gated `when onquest <the goal's quest>` only to those who took it (the profession is no
				// longer in doubt): the goal is meant for them alone, as an `optional` one is, but stays
				// required for them, so Automation takes and hands it in.
				let quest = goal.get("quest");
				let gated = step.get("when").items().iter().any(|p| {
					!p.get("neg").truthy()
						&& match p.get("k").as_str() {
							Some("skill") => p.get("skillLine").num() == line && p.get("n").num() >= rank,
							Some("onquest") => quest.truthy() && p.get("q").items().iter().any(|q| q.num() == quest.num()),
							_ => false,
						}
				});
				if !ok && !gated {
					let pname = if goal.get("profName").truthy() { goal.get("profName").to_js_string() } else { format!("skill {}", goal.get("profLine")) };
					let prof = format!("{} {}", pname, goal.get("profRank"));
					let title = if goal.get("title").truthy() { goal.get("title").to_js_string() } else { "untitled".into() };
					let tp = if goal.get("profName").truthy() { goal.get("profName").to_js_string() } else { "<Profession>".into() };
					r.warn(
						&g.get("line"),
						format!("quest {} ({}) needs {}, and the guide does not train it before here: characters without it never see this goal", goal.get("quest"), title, prof),
						Some(&format!("make the goal `optional`, or `train {tp}` earlier in the guide")),
					);
				}
			}
			let gmap = goal.get("map");
			// A `skill … nearest` step's gotos are its places, each on its own map: no zone to match.
			let nearest_place =
				g.get("verb").as_str() == Some("goto") && (g.get("nearest").truthy() || s.get("goals").items().iter().any(|x| x.get("verb").as_str() == Some("skill") && x.get("nearest").truthy()));
			// A step on the world map (`zone Azeroth`: a profession guide's trainer visit, which pins each faction
			// to its teacher in another zone) spans every zone.
			let world_step = !matches!(zone_id, V::Null) && data.zone(&zone_id).get("type").as_num().is_some_and(|t| t <= 1.0);
			if !gmap.is_undef() && !matches!(zone_id, V::Null) && !gmap.strict_eq(&zone_id) && !includes(&zones_set, &gmap) && !nearest_place && !world_step {
				let name = |id: &V| {
					let z = data.zone(id);
					if z.truthy() && z.get("name").truthy() {
						format!("{} ({})", id, z.get("name"))
					} else {
						id.to_js_string()
					}
				};
				r.warn(
					&g.get("line"),
					format!(
						"coordinates on map {}, but this step's zone is {} and the guide never sets zone {}; check the target, or add `zone map {}` if the route really goes there",
						name(&gmap),
						name(&zone_id),
						gmap,
						gmap
					),
					None,
				);
			}
			let other = if g.get("explicitCoords").truthy() && g.get("coordMap").is_undef() { zone_of_others(r, s, g) } else { None };
			if let Some((here, there, own)) = other {
				let o = if setters[own].only.truthy() { setters[own].only.clone() } else { V::obj() };
				let faction: V = if o.get("factions").truthy() { join(&o.get("factions").items(), "/").into() } else { V::Null };
				let who = crate::conditions::who_label(&obj! { "faction" => faction, "races" => o.get("races"), "classes" => o.get("classes") }.into());
				r.warn(
					&g.get("line"),
					format!(
						"coordinates on {}, the zone line {} sets in a step for {} only; the others who see this goal are in {}",
						here.get("name"),
						g.get("zone").get("line"),
						who,
						there.get("name")
					),
					Some(&format!("add `zone {}` to this step (or to the first step after the {} ones), or `map {}` to the goal", there.get("name"), who, there.get("id"))),
				);
			}
			if !matches!(zone_id, V::Null) {
				for c in &mut cursors[moves.clone()] {
					c.use_map(&zone_id);
				}
			}
			if !goal.get("x").is_undef() {
				let here: V = obj! { "map" => goal.get("map"), "x" => goal.get("x"), "y" => goal.get("y") }.into();
				for c in &mut cursors[moves.clone()] {
					c.prev = here.clone();
					c.use_map(&goal.get("map"));
				}
			}
		}
		// `either` marks a set: with one goal alone there is nothing to choose between.
		let set: Vec<V> = s.get("goals").items().iter().filter(|g| g.get("either").truthy()).cloned().collect();
		for g in &set {
			if g.get("optional").truthy() {
				r.err(
					&g.get("line"),
					"a goal cannot be both `either` and `optional`: an optional goal never holds its step",
					Some("drop `optional`: once another `either` goal of the step is done, this one no longer holds it"),
				);
			}
		}
		if set.len() == 1 {
			r.err(&set[0].get("line"), "`either` needs a second `either` goal in its step: the step is done when any one of them is", Some("mark every alternative `either`, or drop it"));
		}
		if s.get("loop").truthy() {
			apply_loop(&step, s, r);
			if let Some(last) = step.get("goals").items().iter().rev().find(|goal| !goal.get("x").is_undef()) {
				let here: V = obj! { "map" => last.get("map"), "x" => last.get("x"), "y" => last.get("y") }.into();
				for c in &mut cursors[moves.clone()] {
					c.prev = here.clone();
				}
			}
		}
		if s.get("areas").truthy() {
			apply_area_candidates(&step, s, &guide.get("faction"), r);
		}
		apply_nearest(&step, s, &guide.get("faction"), r);
		apply_goto_nearest(&step, s, &guide.get("faction"), r);
		gsteps.push(step);
	}
	if route_needs_group(&gsteps.items()) {
		guide.set("group", true);
	}
	crate::heights::goto_heights(r.data, &gsteps.items());
	let loop_steps = check_labels(&steps, r);
	check_ways(&steps, r);
	check_along_goals(&gsteps.items(), r);
	check_background(&steps, &gsteps.items(), r);
	check_materials(&gsteps.items(), r);
	mark_vias(&guide, &steps, &loop_steps, r);
	guide
}

/// A leveling guide's step of places only (every goal but its notes a `goto`, `fly` or `enter`) is no step of its
/// own: the route gets there however is quickest (#4467). It is marked `via`, a hidden hint the Engine reads on
/// the way to the next step's work (docs/GUIDE_FORMAT.md, "Steps of places only"); its index stays, so saves, legs
/// and labels keep pointing where they did. `keep <kind> <reason>` keeps one as a step (its kind emitted as `keep`).
/// An `along` step is passed already. Other categories keep every step as written. A trailing run of them, with no
/// step of work after it in the guide, is where the guide goes, not a way to a step: it stays as written (a pack made
/// only of places, `polestar new`'s template, still ends and hands over).
fn places_only(step: &V) -> bool {
	let mut any = false;
	for goal in step.get("goals").items() {
		match goal.get("t").as_str() {
			Some("note") => continue,
			Some("goto" | "fly" | "enter") => any = true,
			_ => return false,
		}
	}
	any
}
fn mark_vias(guide: &V, ast_steps: &[V], loop_steps: &[bool], r: &mut R) {
	let leveling = guide.get("category").as_str() == Some("Leveling");
	let steps = guide.get("steps").items();
	let travel: Vec<bool> = steps.iter().map(|step| leveling && step.get("along").is_undef() && places_only(step)).collect();
	// The last step a via could lead to: one with work, a kept one (not an along step).
	let last_real = steps.iter().enumerate().filter(|(i, step)| step.get("along").is_undef() && !(travel[*i] && !ast_steps[*i].get("keep").truthy() && !loop_steps[*i])).map(|(i, _)| i).next_back();
	for (i, step) in steps.iter().enumerate() {
		let keep = ast_steps[i].get("keep");
		if keep.truthy() && !travel[i] {
			let msg = if leveling {
				"`keep` is for a step of places only (gotos, a flight, `enter`): this step has work of its own and stays a step anyway"
			} else {
				"`keep` is for a leveling guide's step of places only: this guide keeps every step as written"
			};
			r.warn(&keep.get("line"), msg, None);
		} else if keep.truthy() {
			step.set("keep", keep.get("kind"));
		} else if travel[i] && !loop_steps[i] && last_real.is_some_and(|l| i < l) {
			step.set("via", true);
		}
	}
}

/// Step labels are guide-wide: each names one step; `along until`/`skipto` name a later step, `done` any.
fn check_labels(steps: &[V], r: &mut R) -> Vec<bool> {
	let mut labels: FxHashMap<String, (usize, V)> = FxHashMap::default();
	for (i, s) in steps.iter().enumerate() {
		if !s.get("label").truthy() {
			continue;
		}
		let l = s.get("label").to_js_string();
		if let Some((_, line)) = labels.get(&l) {
			let msg = format!("duplicate label \"{}\" (first at line {})", l, line);
			r.err(&s.get("labelLine"), msg, None);
		} else {
			labels.insert(l, (i, s.get("labelLine")));
		}
	}
	for (i, s) in steps.iter().enumerate() {
		let Some(along) = s.get("along").as_str().map(str::to_string) else { continue };
		match labels.get(&along) {
			None => r.err(&s.get("alongLine"), format!("unknown label \"{along}\""), Some("name it on a later step with `label <name>`")),
			Some((t, line)) if *t <= i => {
				let msg = format!("`along until {along}` must name a later step (the label is on line {line})");
				r.err(&s.get("alongLine"), msg, None);
			}
			_ => {}
		}
	}
	let mut loop_steps = vec![false; steps.len()];
	let mut last_loop = None;
	for (i, s) in steps.iter().enumerate() {
		let loop_spec = s.get("routeLoop");
		if loop_spec.truthy() {
			let to = loop_spec.get("to").to_js_string();
			match labels.get(&to) {
				Some((start, _)) if *start < i => {
					if last_loop.is_some_and(|end| *start <= end) {
						r.err(&loop_spec.get("line"), "labeled loops cannot overlap", None);
					} else {
						loop_steps[*start..=i].fill(true);
						last_loop = Some(i);
					}
				}
				_ => r.err(&loop_spec.get("line"), "`loop` must name an earlier step in this guide", None),
			}
		}
		let skipto = s.get("skipto").items();
		for k in &skipto {
			let to = k.get("to").to_js_string();
			match labels.get(&to) {
				None => r.err(&k.get("line"), format!("unknown label \"{to}\""), Some("name it on a later step with `label <name>`")),
				Some((t, line)) if *t <= i => {
					let msg = format!("`skipto {to}` must name a later step (the label is on line {line})");
					r.err(&k.get("line"), msg, None);
				}
				_ => {}
			}
		}
		let preds: Vec<V> = s.get("when").items().into_iter().chain(skipto.iter().map(|k| k.get("when"))).collect();
		for p in preds {
			if p.get("k").as_str() == Some("done") && !labels.contains_key(&p.get("label").to_js_string()) {
				r.err(&p.get("line"), format!("unknown label \"{}\"", p.get("label")), Some("name a step with `label <name>`"));
			}
		}
	}
	loop_steps
}

/// A guide's `way` goals are its one choice (docs/GUIDE_FORMAT.md, "Ways"): all in one step, each key once, each
/// `either` when there are several (one pick is the choice), and every `when way <key>` names one of them.
fn check_ways(steps: &[V], r: &mut R) {
	let mut ways: Vec<(String, V)> = Vec::new(); // key, line
	let mut at: Option<usize> = None; // the step of the first way
	for (i, s) in steps.iter().enumerate() {
		for g in s.get("goals").items() {
			if g.get("verb").as_str() != Some("way") {
				continue;
			}
			match at {
				None => at = Some(i),
				Some(a) if a != i => {
					let first = format!("the first is on line {}", ways[0].1);
					r.err(&g.get("line"), "a guide offers one choice of ways: put every `way` goal in one step", Some(first.as_str()));
				}
				_ => {}
			}
			let key = g.get("way").to_js_string();
			if let Some((_, line)) = ways.iter().find(|(k, _)| *k == key) {
				let msg = format!("duplicate way \"{key}\" (first at line {line})");
				r.err(&g.get("line"), msg, None);
			} else {
				ways.push((key, g.get("line")));
			}
		}
	}
	if let Some(a) = at {
		if ways.len() > 1 {
			for g in steps[a].get("goals").items() {
				if g.get("verb").as_str() == Some("way") && !g.get("either").truthy() {
					r.err(&g.get("line"), format!("`way {}` is one of the step's ways: mark it `either`", g.get("way")), None);
				}
			}
		}
	}
	for s in steps {
		let preds: Vec<V> = s.get("when").items().into_iter().chain(s.get("skipto").items().iter().map(|k| k.get("when"))).collect();
		for p in preds {
			if p.get("k").as_str() == Some("way") && !ways.iter().any(|(k, _)| *k == p.get("way").to_js_string()) {
				r.err(&p.get("line"), format!("unknown way \"{}\"", p.get("way")), Some("offer it in the guide with `way <key> \"<Label>\"`"));
			}
		}
	}
}

fn on_step_only(goal: &V) -> bool {
	let t = goal.get("t").to_js_string();
	// A quest talk is an objective the game counts wherever the player is.
	if t == "talk" && !goal.get("quest").is_undef() {
		return false;
	}
	if ON_STEP_ONLY.contains(&t.as_str()) {
		return true;
	}
	if t == "train" {
		return goal.get("skillLine").is_undef();
	}
	(t == "kill" || t == "interact" || t == "use") && goal.get("quest").is_undef()
}

fn check_along_goals(steps: &[V], r: &mut R) {
	for step in steps {
		if !step.get("along").truthy() {
			continue;
		}
		for goal in step.get("goals").items() {
			if !on_step_only(&goal) {
				continue;
			}
			let t = goal.get("t").to_js_string();
			let what = if goal.get("quest").is_undef() && ["kill", "interact", "use"].contains(&t.as_str()) { format!("`{t}` without `quest`") } else { format!("`{t}`") };
			let until = match step.get("along").as_str() {
				Some(a) => format!(" until the step labelled {a}"),
				None => String::new(),
			};
			r.warn(
				&goal.hidden("_line"),
				format!("{what} in an `along` step never checks off: Polestar checks it only on the step the route is on, so it stays listed{until}"),
				Some("put it in a step of its own, or track something the game counts (a quest objective, a bag count)"),
			);
		}
	}
}

/// `background` (#1135) marks an `along until` step of zone-wide, slow goals: each quest objective in it
/// needs a finish step before the step that hands its quest in (a later step, not an along one, working
/// the same objective), so a player still short when the route gets there is sent to finish it.
fn check_background(steps: &[V], gsteps: &[V], r: &mut R) {
	for (i, s) in steps.iter().enumerate() {
		if !s.get("background").truthy() {
			continue;
		}
		if s.get("along").as_str().is_none() {
			r.err(&s.get("backgroundLine"), "`background` goes on an `along until <label>` step", Some("add `along until <label>`, the label on the step that hands the quest in"));
			continue;
		}
		let Some(step) = gsteps.get(i) else { continue };
		for goal in step.get("goals").items() {
			let t = goal.get("t").to_js_string();
			if !["kill", "collect", "interact", "use"].contains(&t.as_str()) || goal.get("quest").is_undef() || goal.get("oi").is_undef() {
				continue;
			}
			let (q, oi) = (goal.get("quest").num(), goal.get("oi").num());
			let same_quest = |g: &V| !g.get("quest").is_undef() && g.get("quest").num() == q;
			let Some(hand_in) = (i + 1..gsteps.len()).find(|&k| gsteps[k].get("goals").items().iter().any(|g| g.get("t").as_str() == Some("turnin") && same_quest(g))) else { continue };
			let finished = (i + 1..hand_in).any(|k| {
				!gsteps[k].get("along").truthy() && gsteps[k].get("goals").items().iter().any(|g| g.get("t").to_js_string() == t && same_quest(g) && !g.get("oi").is_undef() && g.get("oi").num() == oi)
			});
			if !finished {
				r.err(
					&goal.hidden("_line"),
					format!("background goal for quest {}.{} has no finish step before its hand-in (line {})", q, oi, gsteps[hand_in].hidden("_line").to_js_string()),
					Some("add a step that works it, at the densest spot, right before the step that hands the quest in"),
				);
			}
		}
	}
}

/// A profession material is gathered or bought, one way at a time (Core/Materials.lua): a `collect … gather` needs
/// an `auction` goal for its item in the same section (the same guide without sections), or a player who buys it
/// would find nothing that buys this range's share. An item the guide never buys anywhere is gathered only, on
/// purpose (a gathering guide's own ore or herbs, or what a paired guide's gathering profession gathers). Mirrors
/// tools/lib/dsl/resolve.js checkMaterials.
fn check_materials(steps: &[V], r: &mut R) {
	let key = |step: &V, goal: &V| {
		let section = if step.get("section").is_undef() { "0".to_string() } else { step.get("section").to_js_string() };
		format!("{section}:{}", goal.get("item").to_js_string())
	};
	let mut bought: Vec<String> = Vec::new();
	let mut bought_anywhere: Vec<String> = Vec::new();
	for step in steps {
		for goal in step.get("goals").items() {
			if goal.get("t").as_str() == Some("auction") {
				bought.push(key(step, &goal));
				bought_anywhere.push(goal.get("item").to_js_string());
			}
		}
	}
	for step in steps {
		for goal in step.get("goals").items() {
			if goal.get("t").as_str() != Some("collect") || !goal.get("gather").truthy() || !bought_anywhere.contains(&goal.get("item").to_js_string()) || bought.contains(&key(step, &goal)) {
				continue;
			}
			r.warn(
				&goal.hidden("_line"),
				format!(
					"`gather` with no `auction` goal for item {} in its {}: a player who buys materials has nothing that buys it here",
					goal.get("item"),
					if step.get("section").is_undef() { "guide" } else { "section" }
				),
				Some("add `auction <item> xN` to the Auction House step of this section, or drop `gather` (the item is then always gathered)"),
			);
		}
	}
}

/// `collect … gather`: the item's gather way, which Core/Materials.lua weighs against the section's `auction` goal
/// for it: true, or what the way takes ({ skill, skillLine, rank }: a profession at that rank; { min, max }: the
/// levels of the mobs it drops from).
fn gather_way(g: &V, ln: &V, r: &mut R) -> V {
	let data = r.data;
	if !g.get("quest").is_undef() {
		r.err(ln, "`collect … gather` is a profession material, a bag count: drop `quest` (quest objectives use the quest’s own targets)", None);
	}
	if g.get("count").is_undef() {
		r.err(ln, "`collect … gather` needs a count: `collect <item> xN … gather`", None);
	}
	let way = V::obj();
	if !g.get("gatherSkill").is_undef() {
		let name = g.get("gatherSkill").to_js_string();
		let p = data.profession_named(&name);
		if p.truthy() {
			way.set("skill", p.get("name").to_js_string());
			way.set("skillLine", p.get("id"));
		} else if g.get("gatherSkillQuoted").truthy() {
			way.set("skill", name.as_str());
			r.warn(ln, format!("profession \"{name}\" is not in data{}; using the explicit name (new Forever content?)", if data.has_professions { "" } else { " (professions.json missing)" }), None);
		} else {
			r.err(ln, format!("unknown profession \"{name}\"; quote the name to use it anyway: `gather \"{name}\" {}`", g.get("gatherRank")), None);
		}
		way.set("rank", g.get("gatherRank"));
	}
	if !g.get("gatherMin").is_undef() {
		way.set("min", g.get("gatherMin"));
		way.set("max", g.get("gatherMax"));
	}
	if way.keys().is_empty() {
		V::Bool(true)
	} else {
		way
	}
}

/// What an accept of quest `id` (record `q`, or Null) waits on, for the engine: its blocking prerequisites, the
/// quests that close it for good, its `parent` (a child quest, which its giver offers only while the parent is
/// in the log and never once it is handed in: Valik with Infiltration, #1661), and its breadcrumbs (`crumbs`: the
/// game holds the quest back while one is in the log, until it is handed in). A quest something closes for good
/// also carries the NPCs it is handed in to (`endNpcs`) and its XP (`xp`), from the data: the missable-quest line
/// (Core/Closes.lua) says nothing of a breadcrumb to the NPC offering the closing quest, or of one worth no XP.
fn accept_gate(q: &V, id: &V, data: &Data) -> V {
	let out: V = V::obj();
	let bp = crate::prereqs::blocking_prereqs(q, &|p: &V| data.quest(p));
	let all = bp.get("all").items();
	let any = bp.get("any").items();
	if !any.is_empty() {
		out.set("pre", any.clone());
	}
	if !all.is_empty() {
		out.set("preAll", all.clone());
	}
	let closed_by: Vec<V> = crate::prereqs::closed_by_of(id, &data.quests).into_iter().map(V::from).collect();
	if !closed_by.is_empty() {
		out.set("closedBy", closed_by.clone());
		if q.truthy() {
			let ends = q.get("end").get("npc").items();
			if !ends.is_empty() {
				out.set("endNpcs", ends);
			}
			if q.get("xp").is_num() && q.get("xp").num() >= 0.0 {
				out.set("xp", q.get("xp").num());
			}
		}
	}
	// The parent as blocking_prereqs gives it: not the quest itself, one exclusive with it, or one nobody can start.
	let parent: Vec<V> = if bp.get("parent").is_num() { vec![bp.get("parent")] } else { Vec::new() };
	if let Some(p) = parent.first() {
		out.set("parent", p.clone());
	}
	let crumbs: Vec<V> = crate::prereqs::crumbs_of(id, &data.quests).into_iter().map(V::from).collect();
	if !crumbs.is_empty() {
		out.set("crumbs", crumbs.clone());
	}
	let titles: V = V::obj();
	for p in all.iter().chain(any.iter()).chain(closed_by.iter()).chain(parent.iter()).chain(crumbs.iter()) {
		let pq = data.quest(p);
		if pq.truthy() && pq.get("title").truthy() {
			titles.set(&p.to_js_string(), pq.get("title").to_js_string());
		}
	}
	if !titles.is_empty() {
		out.set("preTitles", titles);
	}
	out
}

/// A step's `when` predicates as the engine reads them. `levels`: the guide's (min, max). `sides`: the factions
/// the step (or guide) is for, asked only for a `taxi` predicate's flight master (places.rs goal_node).
/// -> array | Undef
fn resolve_when(list: &V, zone_id: &V, levels: Option<(f64, f64)>, sides: &dyn Fn() -> V, r: &mut R) -> V {
	let data = r.data;
	if !list.truthy() || list.is_empty() {
		return V::Undef;
	}
	let list = list.items();
	let have_quests = non_empty(&data.quests);
	let have_items = non_empty(&data.items);
	let have_zones = non_empty(&data.zones);
	let mut out = Vec::new();
	for p in &list {
		let k = p.get("k").to_js_string();
		let w: V = obj! { "k" => p.get("k") }.into();
		if p.get("neg").truthy() {
			w.set("neg", true);
		}
		let ln = p.get("line");
		match k.as_str() {
			"level" => {
				w.set("op", p.get("op"));
				w.set("n", p.get("n"));
				if p.get("frac").truthy() {
					w.set("frac", p.get("frac"));
				}
			}
			"money" => {
				w.set("op", p.get("op"));
				w.set("n", p.get("n"));
			}
			"onquest" | "complete" | "turnedin" | "available" | "group" => {
				let pq = p.get("q");
				w.set("q", if pq.is_arr() { pq.items().into() } else { pq.clone() });
				let ids = if pq.is_arr() { pq.items() } else { vec![pq.clone()] };
				for id in ids {
					if have_quests && !data.quest(&id).truthy() {
						r.warn(&ln, format!("quest {id} is not in data (new Forever content?)"), None);
					}
				}
				if k == "available" {
					let q = data.quest(&pq);
					if q.truthy() && q.get("minLevel").num() > 0.0 {
						w.set("minLevel", q.get("minLevel").num());
					}
					let gate = accept_gate(&q, &pq, data);
					set_if(&w, "pre", gate.get("pre"));
					set_if(&w, "preAll", gate.get("preAll"));
					set_if(&w, "closedBy", gate.get("closedBy"));
					set_if(&w, "parent", gate.get("parent"));
				}
			}
			"has" => {
				w.set("item", p.get("item"));
				w.set("n", p.get("n"));
				if have_items && !data.item(&p.get("item")).truthy() {
					r.warn(&ln, format!("item {} is not in data (new Forever content?)", p.get("item")), None);
				}
			}
			"indoors" => {}
			"upgrade" | "equipped" => {
				w.set("item", p.get("item"));
				if have_items && !data.item(&p.get("item")).truthy() {
					r.warn(&ln, format!("item {} is not in data (new Forever content?)", p.get("item")), None);
				}
			}
			"zone" => {
				w.set("name", p.get("name"));
				let found = data.zone_named(&p.get("name").to_js_string());
				if found.truthy() && found.get("zone").get("areaId").truthy() {
					w.set("area", found.get("zone").get("areaId").num());
				} else if !found.truthy() && have_zones {
					r.warn(
						&ln,
						format!("zone \"{}\" is not in zones.json: the game never reports that zone name, so the predicate never holds there", p.get("name")),
						Some("write the zone as the game names it: the zone text it shows when you walk in"),
					);
				}
			}
			"subzone" => {
				w.set("name", p.get("name"));
				let z = if !zone_id.is_nullish() { data.zone(zone_id) } else { V::Null };
				let zarea = if z.truthy() { z.get("areaId") } else { z.clone() };
				let area = crate::areas::area_named(&data.areas, &p.get("name"), &zarea);
				if area.truthy() {
					w.set("area", area.get("id"));
				} else if data.areas.truthy() {
					let inz = if z.truthy() && z.get("name").truthy() { format!(" in {}", z.get("name")) } else { String::new() };
					r.warn(&ln, format!("subzone \"{}\" names no single area{}: the predicate compares the subzone text as written, in English only", p.get("name"), inz), None);
				}
			}
			"done" => {
				w.set("label", p.get("label"));
			}
			"skill" => {
				let prof = data.profession_named(&p.get("name").to_js_string());
				// (A weapon skill reads its line too: the weapon master steps' "not learned yet".)
				let weapon = if prof.truthy() { None } else { crate::data::weapon_skill_named(&p.get("name").to_js_string()) };
				w.set(
					"name",
					if prof.truthy() {
						prof.get("name").to_js_string().into()
					} else if let Some((_, nm)) = weapon {
						nm.into()
					} else {
						p.get("name")
					},
				);
				if prof.truthy() {
					w.set("skillLine", prof.get("id"));
				} else if let Some((line, _)) = weapon {
					w.set("skillLine", line);
				} else {
					r.warn(&ln, format!("profession \"{}\" is not in data: the predicate reads the skill by that name, in English only", p.get("name")), None);
				}
				w.set("n", p.get("n"));
			}
			"cooldown" => {
				if p.get("item").truthy() {
					w.set("item", p.get("item"));
					if have_items && !data.item(&p.get("item")).truthy() {
						r.warn(&ln, format!("item {} is not in data (new Forever content?)", p.get("item")), None);
					}
				} else {
					w.set("spell", p.get("spell"));
				}
			}
			"knows" | "buff" => {
				w.set("spell", p.get("spell"));
			}
			"way" => {
				w.set("way", p.get("way"));
			}
			"spec" => {
				w.set("spell", p.get("spell"));
				match spec_spells(&p.get("spell")) {
					Some(list) => w.set("specs", list),
					None => r.err(&ln, format!("spell {} is no profession specialisation; `spec` takes {}", p.get("spell"), spec_choices()), None),
				}
			}
			"rep" => {
				// The engine reads a standing by faction id: a name must be one the data knows.
				let where_ = if data.has_factions { "" } else { " (factions.json missing)" };
				if !p.get("faction").is_undef() {
					let f = data.faction(&p.get("faction"));
					w.set("faction", p.get("faction"));
					if f.truthy() && f.get("name").truthy() {
						w.set("name", f.get("name").to_js_string());
					} else {
						r.warn(&ln, format!("faction {} is not in data{} (new Forever content?)", p.get("faction"), where_), None);
					}
				} else {
					let found = data.faction_named(&p.get("name").to_js_string());
					if found.truthy() {
						let f = found.get("faction");
						w.set("name", f.get("name").to_js_string());
						w.set("faction", f.get("id"));
						if found.get("ambiguous").truthy() {
							let ids: Vec<V> = found.get("ambiguous").items().iter().map(|x| x.get("id")).collect();
							r.warn(&ln, format!("faction \"{}\" matches ids {}; using {} (write `rep <factionId> <Standing>` to choose)", p.get("name"), join(&ids, ", "), f.get("id")), None);
						}
					} else {
						w.set("name", p.get("name"));
						r.err(&ln, format!("unknown faction \"{}\"{}; give its id: `rep <factionId> <Standing>`", p.get("name"), where_), None);
					}
				}
				w.set("standing", p.get("standing"));
				if p.get("points").truthy() {
					w.set("points", p.get("points"));
				}
			}
			"dungeon" => {
				w.set("name", p.get("name"));
				let run = crate::group::dungeon_named(data, &p.get("name"));
				if run.truthy() {
					w.set("map", run.get("map"));
				} else if data.instances.truthy() {
					r.warn(
						&ln,
						format!(
							"dungeon \"{}\" is not a dungeon in the client's instance tables: no character can choose it, so `when dungeon` never holds and `when !dungeon` always does",
							p.get("name")
						),
						Some("write the dungeon as the game names it, as the guide window's \"Dungeon:\" line shows it (\"Ragefire Chasm\")"),
					);
				}
			}
			"taxi" => {
				// A flight point named as for `getfp`: its taxi node for the step's factions, else the name alone.
				w.set("name", p.get("name"));
				let bad = crate::places::check_location(data, "getfp", &p.get("name"));
				if bad.truthy() {
					r.warn(&ln, format!("taxi \"{}\": no flight point has that name, so Polestar never counts its flight path as known", p.get("name")), hint_of(&bad.get("hint")));
				}
				let probe: V = obj! { "t" => "getfp", "location" => p.get("name") }.into();
				set_if(&w, "node", crate::places::goal_node(data, &probe, &sides()));
			}
			_ => {
				// bound
				w.set("name", p.get("name"));
				let bad = crate::places::check_location(data, "sethome", &p.get("name"));
				if bad.truthy() {
					let m = bad.get("message").to_js_string();
					let m = match m.strip_prefix("sethome") {
						Some(rest) => format!("bound{rest}"),
						None => m,
					};
					r.warn(&ln, m, hint_of(&bad.get("hint")));
				}
				let area = crate::areas::area_named(&data.areas, &p.get("name"), &V::Undef);
				if area.truthy() {
					w.set("area", area.get("id"));
				}
			}
		}
		out.push(w);
	}
	let lv: Vec<&V> = list.iter().filter(|p| p.get("k").as_str() == Some("level")).collect();
	if let (false, Some((l0, l1))) = (lv.is_empty(), levels) {
		let (mut lo, mut hi) = (l0, l1);
		for p in &lv {
			let (a, b) = crate::when::level_range(p);
			lo = lo.max(a);
			hi = hi.min(b);
		}
		if lo > hi {
			r.warn(&lv[lv.len() - 1].get("line"), format!("the step's `when level` never holds for this guide's levels ({}-{}): no character sees the step", num_str(l0), num_str(l1)), None);
		}
	}
	let keys: Vec<String> = list
		.iter()
		.map(|p| {
			let o = p.as_obj().map(|o| o.spread()).unwrap_or_default();
			o.set("neg", V::Undef);
			o.set("line", V::Undef);
			stringify(&o.into(), None)
		})
		.collect();
	for (i, p) in list.iter().enumerate() {
		let k = p.get("k").to_js_string();
		if k != "level" && list.iter().enumerate().any(|(j, o)| j != i && o.get("neg").truthy() != p.get("neg").truthy() && keys[j] == keys[i]) {
			let what = match k.as_str() {
				"has" | "upgrade" => "item",
				"onquest" | "complete" | "turnedin" | "available" | "group" => "quest",
				"dungeon" => "dungeon",
				"done" => "step",
				"skill" => "profession and rank",
				"cooldown" => {
					if p.get("item").truthy() {
						"item"
					} else {
						"spell"
					}
				}
				"knows" => "spell",
				"spec" => "specialisation",
				"way" => "way",
				"taxi" => "flight path",
				_ => "place",
			};
			r.warn(&p.get("line"), format!("the step asks for `{k}` and `!{k}` of the same {what}: no character sees it"), None);
			break;
		}
	}
	out.into()
}

/// The spells of the specialisation choice `spell` is one of (crate::when::SPECS), ascending: what a `spec` goal
/// or predicate carries as `specs`, the engine's key for the player's pick. None for a spell that is none.
fn spec_spells(spell: &V) -> Option<V> {
	let list = crate::when::spec_list(spell.num())?;
	let mut ids: Vec<u32> = list.iter().map(|(s, _)| *s).collect();
	ids.sort_unstable();
	Some(ids.into_iter().map(|s| V::from(f64::from(s))).collect::<Vec<V>>().into())
}

/// "9788 (Armorsmith), 9787 (Weaponsmith), ...": every specialisation spell, for the error on any other.
fn spec_choices() -> String {
	crate::when::SPECS.iter().flat_map(|l| l.iter()).map(|(s, n)| format!("{s} ({n})")).collect::<Vec<_>>().join(", ")
}

fn objective_for(q: &V, kind: Option<&str>, id: &V) -> Option<usize> {
	if !q.truthy() || !q.get("objectives").is_arr() {
		return None;
	}
	q.get("objectives").items().iter().position(|o| o.truthy() && o.get("id").strict_eq(id) && kind.is_none_or(|k| o.get("type").as_str() == Some(k))).map(|i| i + 1)
}

/// Documented categories are matched case-insensitively; others pass through with a warning.
fn canonical_category(raw: &V, ast: &V, r: &mut R) -> V {
	if raw.is_undef() {
		return "Leveling".into();
	}
	let lower = raw.to_js_string().to_lowercase();
	if let Some(known) = CATEGORIES.iter().find(|c| c.to_lowercase() == lower) {
		return (*known).into();
	}
	r.warn(&ast.get("lines").get("category"), format!("unknown category \"{}\" (known: {})", raw, CATEGORIES.join(", ")), None);
	raw.clone()
}

/// Factions a smart goal serves: the goal's factions, narrowed by the races it can apply to.
fn smart_sides(sides: &V, chars: &V) -> V {
	let from_races: Vec<V> = chars.get("races").items().iter().flat_map(|r| crate::conditions::race_sides(&r.to_js_string())).map(V::from).collect();
	let narrowed: Vec<V> = sides.items().into_iter().filter(|s| includes(&from_races, s)).collect();
	if narrowed.is_empty() {
		sides.items().into()
	} else {
		narrowed.into()
	}
}

fn progress_of(ctx: &Ctx, skill_line: &V) -> V {
	let Some(prof) = ctx.prof else {
		return obj! { "target" => V::Undef, "rank" => 0 }.into();
	};
	let key = skill_line.num();
	let same = |k: f64| k == key || (k.is_nan() && key.is_nan());
	if let Some((_, v)) = prof.borrow().iter().find(|(k, _)| same(*k)) {
		return v.clone();
	}
	let v: V = obj! { "target" => V::Undef, "rank" => 0 }.into();
	prof.borrow_mut().push((key, v.clone()));
	v
}

/// Factions a goal can apply to, from the guide faction and step/goal conditions.
fn sides_for(lists: &[V]) -> V {
	let mut sides: Vec<V> = vec!["Alliance".into(), "Horde".into()];
	for l in lists {
		if l.truthy() {
			let li = l.items();
			sides.retain(|s| includes(&li, s));
		}
	}
	sides.into()
}

/// What smart targets need from the goal being resolved.
struct Smart<'a> {
	ctx: &'a Ctx<'a>,
	prev: &'a V,
	v: &'a str,
	ln: &'a V,
}

/// Smart targets: a candidate set the engine chooses from at runtime.
fn smart(sm: &Smart, r: &mut R, target: &V, entries: &[V], what: &str) {
	let data = r.data;
	let chars = crate::conditions::applicable(&sm.ctx.layers);
	let sides = smart_sides(&sm.ctx.sides, &chars);
	let ref_: V = if sm.prev.truthy() {
		sm.prev.clone()
	} else if !sm.ctx.zone_id.is_nullish() {
		obj! { "map" => sm.ctx.zone_id.clone(), "x" => 50, "y" => 50 }.into()
	} else {
		V::Null
	};
	let built = crate::candidates::build_candidates(data, entries, &obj! { "sides" => sides.clone(), "ref" => ref_ }.into());
	let cands = built.get("candidates");
	let side_list = sides.items();
	if cands.is_empty() {
		r.err(sm.ln, format!("`{}` found no {} in data for {} characters; name one with an npc id instead", sm.v, what, join(&side_list, " or ")), None);
		return;
	}
	target.set("candidates", cands.clone());
	for s in &side_list {
		if !built.get("coverage").get(&s.to_js_string()).truthy() {
			r.warn(sm.ln, format!("no {what} for {s} in data, but this goal applies to {s} characters"), None);
		}
	}
	if target.get("class").truthy() {
		for s in &side_list {
			let ss = s.to_js_string();
			for c in chars.get("classes").items() {
				let cs = c.to_js_string();
				let possible = chars.get("races").items().iter().any(|rc| includes(&data.race_classes(&rc.to_js_string(), &ss).items(), &c));
				if !possible {
					continue;
				}
				let tag = if ss == "Alliance" { "A" } else { "H" };
				let has = cands.items().iter().any(|cand| {
					let f = cand.get("faction");
					(f.as_str() == Some(tag) || f.as_str() == Some("AH")) && includes(&cand.get("classes").items(), &c)
				});
				if !has {
					let mut ch = cs.chars();
					let first: String = ch.next().map(|x| x.to_string()).unwrap_or_else(|| "undefined".into());
					let rest: String = ch.as_str().to_lowercase();
					r.warn(sm.ln, format!("no {first}{rest} trainer for {s} in data (trainers.json)"), None);
				}
			}
		}
	}
}

/// `entries.push({ npc: Number(id), side })` for each side's ids, sides sorted.
fn add_sides(entries: &mut Vec<V>, by_side: &V, tag_of: impl Fn(&str) -> V) {
	let mut sides = if by_side.truthy() { by_side.keys() } else { Vec::new() };
	sides.sort_by(|a, b| cmp_utf16(a, b));
	for side in sides {
		let ids = by_side.get(&side);
		for id in if ids.is_arr() { ids.items() } else { Vec::new() } {
			entries.push(obj! { "npc" => id.num(), "side" => tag_of(&side) }.into());
		}
	}
}

/// Leaves out the trainers who don't train at `skill` yet: professions.json's `trainerSkill`
/// (creature -> the skill its "Train me." option asks for; Doctor Herbert Halsey trains Alchemy from
/// 125, so Journeyman, taken at 50, is Doctor Marsh's: #1708).
fn trains_at(prof: &V, entries: &mut Vec<V>, skill: f64) {
	let gates = prof.get("trainerSkill");
	if !gates.truthy() {
		return;
	}
	entries.retain(|e| {
		let gate = gates.get(&num_str(e.get("npc").num()));
		gate.is_undef() || gate.num() <= skill
	});
}

/// `train <Profession> [Rank]`.
fn train_profession(g: &V, goal: &V, r: &mut R, sm: &Smart) {
	let data = r.data;
	let ln = g.get("line");
	let p = data.profession_named(&g.get("profession").to_js_string());
	if !p.truthy() {
		r.err(&ln, format!("unknown profession \"{}\" (write `train <Profession> [Apprentice|Journeyman|Expert|Artisan]`, `train class` or `train <npcId>`)", g.get("profession")), None);
		return;
	}
	let fp = data.profession(&p.get("id"));
	let full = if fp.truthy() { fp } else { p.clone() };
	let ranks: Vec<V> = if full.get("ranks").is_arr() { full.get("ranks").items() } else { Vec::new() };
	let rank_at = |r: f64| -> V {
		if r >= 1.0 && is_integer(r) {
			ranks.get(r as usize - 1).cloned().unwrap_or_default()
		} else {
			V::Undef
		}
	};
	let const_at = |a: &[f64; 4], r: f64| -> Option<f64> {
		if r >= 1.0 && is_integer(r) {
			a.get(r as usize - 1).copied()
		} else {
			None
		}
	};
	let name_at = |r: f64| -> String {
		if r >= 1.0 && is_integer(r) {
			RANK_NAMES.get(r as usize - 1).map(|s| s.to_string()).unwrap_or_else(|| "undefined".into())
		} else {
			"undefined".into()
		}
	};
	let min_skill = |r: f64| -> f64 {
		let rk = rank_at(r);
		if rk.truthy() && rk.get("minSkill").num().is_finite() {
			rk.get("minSkill").num()
		} else {
			const_at(&RANK_MIN_SKILL, r).unwrap_or(f64::NAN)
		}
	};
	let prog = progress_of(sm.ctx, &p.get("id"));
	let mut rank = g.get("rank").num();
	if g.get("rank").is_undef() {
		rank = 1.0;
		let target = prog.get("target");
		if !target.is_undef() {
			for rr in (1..=4).rev() {
				if min_skill(rr as f64) <= target.num() {
					rank = rr as f64;
					break;
				}
			}
		}
		if rank <= prog.get("rank").num() {
			rank = prog.get("rank").num() + 1.0;
		}
		if rank > 4.0 {
			r.err(&ln, format!("`train {}`: Artisan is already trained earlier in this guide", p.get("name")), None);
			return;
		}
		let have = if target.is_undef() { 0.0 } else { target.num() };
		if min_skill(rank) > have {
			let ms = num_str(min_skill(rank));
			r.warn(
				&ln,
				format!(
					"`train {}` means {} here (needs skill {}), but no earlier `skill {}` target reaches {}; name the rank or add the skill goal",
					p.get("name"),
					name_at(rank),
					ms,
					p.get("name"),
					ms
				),
				None,
			);
		}
	}
	goal.set("skill", p.get("name").to_js_string());
	goal.set("skillLine", p.get("id"));
	goal.set("rank", if g.get("rank").is_undef() { V::Num(rank) } else { g.get("rank") });
	let rk = rank_at(rank);
	let rank_max: V = if rk.truthy() && rk.get("max").num() > 0.0 { rk.get("max").num().into() } else { const_at(&RANK_CAPS, rank).into() };
	goal.set("rankMax", rank_max);
	prog.set("rank", prog.get("rank").num().max(rank));
	if !g.get("npc").is_undef() {
		return;
	}
	let rk = if rk.truthy() { rk } else { V::obj() };
	let mut entries = Vec::new();
	let tag = |side: &str| -> V {
		match side {
			"Alliance" | "A" => "A".into(),
			"Horde" | "H" => "H".into(),
			_ => V::Undef,
		}
	};
	let pname = p.get("name").to_js_string();
	let rname = name_at(rank);
	let mut what = format!("{pname} {rname} trainer");
	if rk.get("trainers").truthy() {
		add_sides(&mut entries, &rk.get("trainers"), tag);
		trains_at(&full, &mut entries, min_skill(rank));
	} else if rk.get("book").truthy() && rk.get("book").get("vendors").truthy() {
		add_sides(&mut entries, &rk.get("book").get("vendors"), tag);
		what = format!("vendor of the {pname} {rname} book");
	} else if rk.get("quest").truthy() && rk.get("quest").get("npcs").truthy() {
		add_sides(&mut entries, &rk.get("quest").get("npcs"), tag);
		what = format!("{pname} {rname} quest giver");
	} else {
		add_sides(&mut entries, &full.get("trainers"), tag);
		trains_at(&full, &mut entries, min_skill(rank));
	}
	let what = format!("{}{}", what, if data.has_professions { "" } else { " (professions.json missing)" });
	smart(sm, r, goal, &entries, &what);
}

fn cand(kind: &str, id: V) -> V {
	obj! { "kind" => kind, "id" => id }.into()
}

/// `label.replace(/^(\S+) = /, 'quest $1 is ')`.
fn quest_is(label: &str) -> String {
	let end = label.find(char::is_whitespace).unwrap_or(label.len());
	if end > 0 && label[end..].starts_with(" = ") {
		format!("quest {} is {}", &label[..end], &label[end + 3..])
	} else {
		label.to_string()
	}
}

fn resolve_goal(g: &V, zone_map: &V, prev: &V, r: &mut R, ctx: &Ctx) -> V {
	let data = r.data;
	let ln = g.get("line");
	let v = g.get("verb").to_js_string();
	let v = v.as_str();
	let goal: V = obj! { "t" => v }.into();
	let mut candidates: Vec<V> = Vec::new();
	let mut check_kinds: Option<Vec<V>> = None;
	let mut quest_fields = false;
	let mut pass_rares = false;
	let mut drop_level = f64::NAN;
	let sm = Smart { ctx, prev, v, ln: &ln };

	let known_of = |kind: &str, id: &V| match kind {
		"npc" => data.npc(id),
		"object" => data.object(id),
		_ => data.item(id),
	};
	let require_name = |r: &mut R, kind: &str, id: &V, explicit: &V, label: &str| -> V {
		let name: V = if explicit.truthy() { explicit.clone() } else { opt_str(name_of(data, kind, id)) };
		let known = known_of(kind, id);
		if !name.truthy() {
			r.err(&ln, format!("{kind} {id} is not in data; give its name: `{v} {id} \"{label}\"`"), Some(FIND_ID_HINT));
		} else if !known.truthy() {
			r.warn(&ln, format!("{kind} {id} is not in data; using the explicit name (new Forever content?)"), None);
		}
		name
	};
	let optional_name = |r: &mut R, kind: &str, id: &V| -> V {
		let name = opt_str(name_of(data, kind, id));
		if !known_of(kind, id).truthy() {
			r.warn(&ln, format!("{kind} {id} is not in data; its name and position cannot be filled"), None);
		}
		name
	};
	let place_warning = |r: &mut R, verb: &str, location: &V| {
		let bad = crate::places::check_location(data, verb, location);
		if bad.truthy() {
			r.warn(&ln, bad.get("message").to_js_string(), hint_of(&bad.get("hint")));
		}
	};
	let npcs = |role: &str| -> Vec<V> { data.npcs_with_role(role).into_iter().map(|id| obj! { "npc" => id }.into()).collect() };
	let vendors_of = |it: &V| -> Vec<V> {
		if it.truthy() && it.get("vendors").truthy() {
			it.get("vendors").items()
		} else {
			Vec::new()
		}
	};

	'sw: {
		match v {
			"accept" | "turnin" | "complete" | "abandon" => {
				let q = data.quest(&g.get("quest"));
				goal.set("quest", g.get("quest"));
				let title: V = if g.get("title").truthy() {
					g.get("title")
				} else if q.truthy() && q.get("title").truthy() {
					q.get("title").to_js_string().into()
				} else {
					V::Null
				};
				if !title.truthy() {
					r.err(&ln, format!("quest {} is not in data; give its title: `{} {} \"Title\"`", g.get("quest"), v, g.get("quest")), Some(FIND_ID_HINT));
				} else if !q.truthy() {
					r.warn(&ln, format!("quest {} is not in data; using the explicit title (new Forever content?)", g.get("quest")), None);
				}
				goal.set("title", or_undef(title));
				if v == "complete" && q.truthy() {
					// What the guide window reads before the quest is in the log, and its "Use <item>:" (#942):
					// the data's objectives (text, count) and the item the quest hands over when taken.
					let objs: V = V::arr();
					// A placeholder's text ("[DNT] Kill Credit") never reaches the window: the name it carries, or no line.
					for o in q.get("objectives").items() {
						if let Some(text) = o.get("text").as_str().and_then(crate::placeholder::shown) {
							let e: V = V::obj();
							e.set("text", V::from(text));
							e.set("count", if o.get("count").num() > 0.0 { o.get("count").num() } else { 1.0 });
							objs.push(e);
						}
					}
					if !objs.items().is_empty() {
						goal.set("objs", objs);
					}
					if q.get("sourceItem").truthy() {
						goal.set("startItem", q.get("sourceItem"));
						set_if(&goal, "startItemName", opt_str(name_of(data, "item", &q.get("sourceItem"))));
					}
				}
				if v == "complete" || v == "abandon" {
					break 'sw;
				}
				let ends = if !q.truthy() {
					q.clone()
				} else if v == "accept" {
					q.get("start")
				} else {
					q.get("end")
				};
				if !g.get("npc").is_undef() {
					candidates = vec![cand("npc", g.get("npc"))];
					optional_name(r, "npc", &g.get("npc"));
				} else if !g.get("object").is_undef() {
					candidates = vec![cand("object", g.get("object"))];
					optional_name(r, "object", &g.get("object"));
				} else if !g.get("item").is_undef() {
					goal.set("item", g.get("item"));
					set_if(&goal, "itemName", optional_name(r, "item", &g.get("item")));
				} else if ends.truthy() {
					for id in ends.get("npc").items() {
						candidates.push(cand("npc", id));
					}
					for id in ends.get("object").items() {
						candidates.push(cand("object", id));
					}
					if candidates.is_empty() && v == "accept" && ends.get("item").truthy() && !ends.get("item").is_empty() {
						goal.set("item", ends.get("item").at(0));
						set_if(&goal, "itemName", opt_str(name_of(data, "item", &goal.get("item"))));
					}
				}
				if v == "accept" {
					let ml = if !g.get("minLevel").is_undef() {
						g.get("minLevel")
					} else if q.truthy() && q.get("minLevel").num() > 0.0 {
						q.get("minLevel")
					} else {
						V::Undef
					};
					set_if(&goal, "minLevel", ml);
					if q.truthy() && q.get("level").num() > 0.0 {
						goal.set("qlvl", q.get("level").num());
					}
					if q.truthy() && q.get("limit").num() > 0.0 {
						goal.set("limit", q.get("limit").num());
					}
					for (k, val) in accept_gate(&q, &goal.get("quest"), data).entries() {
						goal.set(&k, val);
					}
				}
				if v == "turnin" {
					let rewards: V = V::obj();
					let entries = |r: &mut R, list: &V| -> V {
						let mut out_list = Vec::new();
						for it in list.items() {
							let known = data.item(&it.get("item"));
							let out: V = obj! { "item" => it.get("item") }.into();
							let name: V = if it.get("itemName").truthy() {
								it.get("itemName")
							} else if known.truthy() && known.get("name").truthy() {
								known.get("name").to_js_string().into()
							} else {
								V::Null
							};
							if !name.truthy() {
								r.err(&ln, format!("reward item {} is not in data; give its name: `{} \"Item name\"`", it.get("item"), it.get("item")), Some(FIND_ID_HINT));
							} else {
								out.set("itemName", name);
							}
							let kq = known.get("quality");
							let quality = if !it.get("quality").is_undef() {
								it.get("quality")
							} else if known.truthy() && kq.as_num().is_some_and(is_integer) {
								kq
							} else {
								V::Undef
							};
							set_if(&out, "quality", quality);
							out_list.push(out);
						}
						out_list.into()
					};
					if g.get("rewardItems").truthy() {
						rewards.set("items", entries(r, &g.get("rewardItems")));
					}
					if g.get("rewardChoices").truthy() {
						rewards.set("choices", entries(r, &g.get("rewardChoices")));
					}
					if !g.get("rewardXp").is_undef() {
						rewards.set("xp", g.get("rewardXp"));
					}
					if !g.get("rewardMoney").is_undef() {
						rewards.set("money", g.get("rewardMoney"));
					}
					if !rewards.is_empty() {
						goal.set("rewards", rewards);
					}
				}
				check_kinds = Some(candidates.clone());
			}
			"kill" => {
				if !g.get("npc").is_undef() {
					goal.set("target", or_undef(require_name(r, "npc", &g.get("npc"), &g.get("target"), "Target name")));
					goal.set("npc", g.get("npc"));
					// The NPC's side when it is friendly to Alliance, Horde or both (the data's `faction`): the
					// target button searches a friendly kill target by its plain name (Buttons.KillVerb, #4433).
					let side = data.npc(&g.get("npc")).get("faction");
					if side.as_str().is_some_and(|f| ["A", "H", "AH"].contains(&f)) {
						goal.set("npcFaction", side);
					}
					candidates = vec![cand("npc", g.get("npc"))];
				} else {
					goal.set("target", g.get("target"));
				}
				quest_fields = true;
				check_kinds = Some(candidates.clone());
			}
			"collect" => {
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
				if g.get("gather").truthy() {
					goal.set("gather", gather_way(g, &ln, r));
				}
				let it = data.item(&g.get("item"));
				let mut sources: Vec<V> = Vec::new();
				if it.truthy() && it.get("drops").truthy() {
					for kind in ["npc", "object"] {
						for (id, chance) in it.get("drops").get(kind).entries() {
							let ch = chance.num();
							let ch = if ch != 0.0 && !ch.is_nan() { ch } else { 0.0 };
							sources.push(obj! { "kind" => kind, "id" => crate::js::str_to_num(&id), "chance" => ch }.into());
						}
					}
				}
				sources.sort_by(|a, b| {
					let d = num(b, "chance") - num(a, "chance");
					let tie = if a.get("kind").strict_eq(&b.get("kind")) {
						num(a, "id") - num(b, "id")
					} else if a.get("kind").as_str() == Some("npc") {
						-1.0
					} else {
						1.0
					};
					ord(jor(d, tie))
				});
				// `anywhere`: a bag count with no place (cloth a profession guide counts as you loot it while
				// levelling): no source is picked, so the arrow never leads to one dropper of hundreds; the
				// step's tip says where it comes from.
				if g.get("anywhere").truthy() {
					if !g.get("quest").is_undef() {
						r.err(&ln, "`collect … anywhere` is a bag count; drop `quest` (quest objectives use the quest’s own targets)", None);
					}
					if g.get("count").is_undef() {
						r.err(&ln, "`collect … anywhere` needs a count: `collect <item> xN anywhere`", None);
					}
					if g.get("nearest").truthy() || g.get("explicitCoords").truthy() || !g.get("npc").is_undef() {
						r.err(&ln, "`collect … anywhere` has no place: drop `nearest`, `npc` or the coordinates", None);
					}
					break 'sw;
				}
				if g.get("nearest").truthy() {
					if !g.get("quest").is_undef() {
						r.err(&ln, "`collect … nearest` farms by bag count; drop `quest` (quest objectives use the quest’s own targets)", None);
					}
					if g.get("count").is_undef() {
						r.err(&ln, "`collect … nearest` needs a count: `collect <item> xN nearest`", None);
					}
					let chars = crate::conditions::applicable(&ctx.layers);
					let sides = smart_sides(&ctx.sides, &chars).items();
					let fits = |sp: &V, s: &V| {
						let f = sp.get("faction");
						f.as_str() == Some("AH") || f.as_str() == Some(if s.as_str() == Some("Alliance") { "A" } else { "H" })
					};
					let mut spots: Vec<V> = crate::farmspots::farm_spots(data, &g.get("item")).items().into_iter().filter(|sp| sides.iter().any(|s| fits(sp, s))).collect();
					// `gather levels a-b` (a material from mobs of those levels, cloth): only spots whose mobs
					// are of those levels, so the arrow never takes the nearest one past them (#5525: Mageweave
					// at 35-50 led to the Blasted Lands' Shadowsworn, 52-53, who drop Runecloth). None in the
					// band keeps them all.
					if !g.get("gatherMin").is_undef() && !g.get("gatherMax").is_undef() {
						let (lo, hi) = (g.get("gatherMin").num(), g.get("gatherMax").num());
						let band: Vec<V> = spots.iter().filter(|sp| sp.get("lvl").get("min").num() <= hi && sp.get("lvl").get("max").num() >= lo).cloned().collect();
						if !band.is_empty() {
							spots = band;
						}
					}
					if spots.is_empty() {
						r.err(
							&ln,
							format!(
								"`collect {} nearest` found no farm spot (normal mobs dropping it at 2% or more, outside towns) for {} characters; give @x,y or a gathering step instead",
								g.get("item"),
								join(&sides, " or ")
							),
							None,
						);
					} else {
						goal.set("candidates", spots.clone());
						for s in &sides {
							if !spots.iter().any(|sp| fits(sp, s)) {
								r.warn(&ln, format!("no farm spot for item {} that is safe for {}, but this goal applies to {} characters", g.get("item"), s, s), None);
							}
						}
					}
					break 'sw;
				}
				if !g.get("npc").is_undef() {
					goal.set("npc", g.get("npc"));
					set_if(&goal, "npcName", optional_name(r, "npc", &g.get("npc")));
					candidates = vec![cand("npc", g.get("npc"))];
					check_kinds = Some(candidates.clone());
					quest_fields = true;
					break 'sw;
				}
				candidates = sources.iter().filter(|s| !data.spawns(&s.get("kind").to_js_string(), &s.get("id")).is_empty()).cloned().collect();
				if candidates.is_empty() && !g.get("quest").is_undef() && it.truthy() && it.get("questItem").truthy() {
					let handover: Vec<V> = vendors_of(&it).iter().map(|id| cand("npc", id.num().into())).filter(|h| !data.spawns("npc", &h.get("id")).is_empty()).collect();
					let first = handover.first().cloned().unwrap_or_default();
					set_if(&goal, "fromNpcs", source_npcs(data, &first, &handover));
				}
				let widespread = candidates.iter().filter(|s| num(s, "chance") >= 2.0).count() > MAX_NAMED_SOURCES;
				pass_rares = !widespread && rare_leads(data, &candidates, &ctx.sides);
				let q = if !g.get("quest").is_undef() { data.quest(&g.get("quest")) } else { V::Null };
				if q.truthy() && q.get("level").num() > 0.0 {
					drop_level = q.get("level").num();
				}
				// The sources the goal names (`from`, `fromAlso`) among `cands` (located) and `srcs` (all the item's):
				// (top, the second named beside it).
				let pick_names = |cands: &[V], srcs: &[V]| -> Option<(V, Option<V>, usize)> {
					let widespread = cands.iter().filter(|s| num(s, "chance") >= 2.0).count() > MAX_NAMED_SOURCES;
					let split = elite_split(data, cands, &ctx.sides, pass_rares);
					let normal = match &split {
						Some((n, _)) => n.clone(),
						None => cands.to_vec(),
					};
					let named = match level_split(data, &normal, drop_level) {
						Some((near, _)) => near,
						None => normal,
					};
					// One or two located sources of one kind, each at FEW_SOURCES_BAR% or more, are where the item comes
					// from whatever their chance: both are named (the Wooden Key, 44% and 45% from two Ancients, #1556).
					// One or two creatures that are the item's only sources (every dropper located, no object, no
					// vendor) are named at any chance: Kron's Amulet (10% from two crocolisks), Rackmore's Silver Key.
					// Only when they spawn on a map in common, and their chances are all known or all unknown: an unknown
					// one beside a known one is a stray record, often in another zone (a Loch Modan Seer beside Durotar's
					// Burning Blade Cultists for the Reagent Pouch).
					let maps_of = |s: &V| -> Vec<V> { data.spawns("npc", &s.get("id")).iter().map(|sp| sp.get("map")).collect() };
					let known = srcs.iter().filter(|s| num(s, "chance") > 0.0).count();
					let only = !srcs.is_empty()
						&& srcs.len() <= 2
						&& cands.len() == srcs.len()
						&& srcs.iter().all(|s| s.get("kind").as_str() == Some("npc"))
						&& vendors_of(&it).is_empty()
						&& (known == 0 || known == srcs.len())
						&& maps_of(&srcs[0]).iter().any(|m| srcs.iter().all(|s| maps_of(s).iter().any(|n| n.strict_eq(m))));
					let few = cands.len() <= 2 && named.len() == cands.len() && named.iter().all(|c| c.get("kind").strict_eq(&named[0].get("kind")) && (only || num(c, "chance") >= FEW_SOURCES_BAR));
					if widespread || named.is_empty() || !(cands.len() == 1 || num(&named[0], "chance") >= 50.0 || few) {
						return None;
					}
					let next = named.get(1).filter(|n| n.get("kind").strict_eq(&named[0].get("kind")) && (num(n, "chance") >= 50.0 || few)).cloned();
					// The others that drop it as well as those two (#5516: Wastewander Water Pouch, seven Wastewanders at
					// about 50%, the objective named two of them and read as if only those carried it): counted, "or 5 more".
					let more = if next.is_some() { named.iter().skip(2).filter(|n| n.get("kind").strict_eq(&named[0].get("kind")) && num(n, "chance") >= 50.0).count() } else { 0 };
					Some((named[0].clone(), next, more))
				};
				// The goal is placed on the step's map when a source spawns there (pick_spawn), so a better dropper
				// elsewhere is not one it sends the player to: then the names come from the sources there (#2275: Call
				// of Fire's Fire Tar in Loch Modan read "Kill Razormane Water Seeker or Razormane Thornweaver", the
				// Barrens' droppers at 75%, over Loch Modan's Tunnel Rat Geomancers).
				let zmap = if !g.get("coordMap").is_undef() { g.get("coordMap") } else { zone_map.clone() };
				let on_zmap = |s: &V| !zmap.is_nullish() && data.spawns(&s.get("kind").to_js_string(), &s.get("id")).iter().any(|sp| sp.get("map").strict_eq(&zmap));
				let mut names = pick_names(&candidates, &sources);
				if names.as_ref().is_some_and(|(top, _, _)| !on_zmap(top)) && candidates.iter().any(&on_zmap) {
					let here: Vec<V> = candidates.iter().filter(|s| on_zmap(s)).cloned().collect();
					let here_srcs: Vec<V> = sources.iter().filter(|s| on_zmap(s)).cloned().collect();
					names = pick_names(&here, &here_srcs);
				}
				if let Some((top, next, more)) = names {
					let rec = if top.get("kind").as_str() == Some("npc") { data.npc(&top.get("id")) } else { data.object(&top.get("id")) };
					if rec.truthy() && rec.get("name").truthy() {
						goal.set("from", rec.get("name").to_js_string());
						goal.set("fromId", top.get("id"));
						goal.set("fromKind", top.get("kind"));
						if top.get("kind").as_str() == Some("npc") {
							if rec.get("rank").num() > 0.0 {
								goal.set("fromRank", rec.get("rank").num());
							}
							if rec.get("faction").as_str().is_some_and(|f| ["A", "H", "AH"].contains(&f)) {
								goal.set("fromFaction", rec.get("faction"));
							}
						}
						if let Some(next) = next {
							let nrec = if next.get("kind").as_str() == Some("npc") { data.npc(&next.get("id")) } else { data.object(&next.get("id")) };
							if nrec.truthy() && nrec.get("name").truthy() && nrec.get("name").to_js_string() != goal.get("from").to_js_string() {
								goal.set("fromAlso", nrec.get("name").to_js_string());
								goal.set("fromAlsoId", next.get("id"));
								if more > 0 {
									goal.set("fromMore", more as f64);
								}
							}
						}
					}
				}
				check_kinds = Some(sources.iter().filter(|s| num(s, "chance") >= 2.0 || gather_node(data, s)).cloned().collect());
				quest_fields = true;
			}
			"interact" => {
				goal.set("object", g.get("object"));
				goal.set("objName", or_undef(require_name(r, "object", &g.get("object"), &g.get("objName"), "Object name")));
				candidates = vec![cand("object", g.get("object"))];
				check_kinds = Some(candidates.clone());
				quest_fields = true;
			}
			"use" => {
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
				quest_fields = true;
			}
			"destroy" => {
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
			}
			"deposit" => {
				// Into the bank: until the bags hold none, or with `xN` until the bank holds N.
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
				if !g.get("count").is_undef() {
					goal.set("count", g.get("count"));
				}
			}
			"equip" => {
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
				if g.get("off").truthy() {
					goal.set("off", true);
				}
			}
			"talk" => {
				goal.set("npc", g.get("npc"));
				goal.set("npcName", or_undef(require_name(r, "npc", &g.get("npc"), &g.get("npcName"), "NPC name")));
				candidates = vec![cand("npc", g.get("npc"))];
				check_kinds = Some(candidates.clone());
				quest_fields = true;
			}
			"sethome" | "getfp" | "train" | "vendor" => {
				let loc = g.get("location");
				if !loc.is_undef() {
					goal.set("location", loc.clone());
				}
				if !loc.is_undef() && (v == "sethome" || v == "getfp") {
					place_warning(r, v, &loc);
				}
				if v == "train" && !g.get("profession").is_undef() {
					train_profession(g, &goal, r, &sm);
				}
				if v == "train" && g.get("classTrain").truthy() {
					goal.set("class", true);
					let set = crate::conditions::applicable(&ctx.layers);
					let set_classes = set.get("classes").items();
					let entries: Vec<V> = data
						.class_trainers()
						.items()
						.iter()
						.map(|t| {
							let classes: Vec<V> = t.get("classes").items().into_iter().filter(|c| includes(&set_classes, c)).collect();
							obj! { "npc" => t.get("id"), "classes" => classes }.into()
						})
						.filter(|e: &V| !e.get("classes").is_empty())
						.collect();
					smart(&sm, r, &goal, &entries, "class trainer");
					// The step's zone: the Engine ranks its trainers first wherever the player stands (#1357).
					if !ctx.zone_id.is_nullish() && goal.get("candidates").truthy() {
						goal.set("zone", ctx.zone_id.clone());
					}
				}
				if g.get("nearest").truthy() && v == "sethome" {
					smart(&sm, r, &goal, &npcs("innkeeper"), "innkeeper");
				}
				if (v == "sethome" || v == "getfp") && g.get("npc").is_undef() && !g.get("nearest").truthy() {
					let sides = smart_sides(&ctx.sides, &crate::conditions::applicable(&ctx.layers));
					let host = if v == "sethome" { crate::places::goal_innkeeper(data, &loc, &sides) } else { crate::places::goal_flight_master(data, &loc, &sides) };
					if host.truthy() {
						goal.set("npc", host.get("npc"));
						let nm: V = match name_of(data, "npc", &host.get("npc")) {
							Some(n) => n.into(),
							None => or_undef(host.get("npcName")),
						};
						set_if(&goal, "npcName", nm);
						candidates = vec![cand("npc", host.get("npc"))];
						check_kinds = Some(candidates.clone());
					}
				}
				if g.get("nearest").truthy() && v == "vendor" {
					smart(&sm, r, &goal, &npcs("repair"), "repair vendor");
				}
				if !g.get("npc").is_undef() {
					goal.set("npc", g.get("npc"));
					if g.get("npcName").truthy() {
						goal.set("npcName", g.get("npcName"));
						if !data.npc(&g.get("npc")).truthy() {
							r.warn(&ln, format!("npc {} is not in data; using the explicit name (new Forever content?)", g.get("npc")), None);
						}
					} else if (v == "train" || v == "vendor") && !g.get("npcExplicit").truthy() {
						set_if(&goal, "npcName", require_name(r, "npc", &g.get("npc"), &V::Null, "NPC name"));
					} else {
						set_if(&goal, "npcName", optional_name(r, "npc", &g.get("npc")));
					}
					candidates = vec![cand("npc", g.get("npc"))];
					check_kinds = Some(candidates.clone());
				}
			}
			"hearth" | "fly" => {
				goal.set("location", g.get("location"));
				place_warning(r, v, &g.get("location"));
			}
			"die" => {
				goal.set("location", g.get("location"));
				if !g.get("explicitCoords").truthy() {
					r.err(&ln, "`die` needs @x,y at the graveyard's Spirit Healer", None);
				}
				candidates = data.npcs_with_role("spirithealer").into_iter().map(|id| cand("npc", id.into())).collect();
				check_kinds = Some(candidates.clone());
			}
			"enter" => {
				goal.set("location", g.get("location"));
				let loc = g.get("location").to_js_string();
				if data.areas.truthy() && !data.zone_named(&loc).truthy() && !data.areas.get("byName").has(&loc.trim().to_lowercase()) {
					r.warn(
						&ln,
						format!("enter \"{loc}\": no zone or area has that name; the game never reports it, so the goal never checks off by itself"),
						Some("write the place as the game names it: the zone or subzone text the minimap shows there"),
					);
				}
			}
			"buy" => {
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
				if !g.get("count").is_undef() {
					goal.set("count", g.get("count"));
				}
				if !g.get("npc").is_undef() {
					optional_name(r, "npc", &g.get("npc"));
					candidates = vec![cand("npc", g.get("npc"))];
				} else if g.get("nearest").truthy() {
					let it = data.item(&g.get("item"));
					let entries: Vec<V> = vendors_of(&it).iter().map(|id| obj! { "npc" => id.num() }.into()).collect();
					smart(&sm, r, &goal, &entries, &format!("vendor of item {}", g.get("item")));
				} else {
					let it = data.item(&g.get("item"));
					let mut ids = vendors_of(&it);
					ids.sort_by(|a, b| ord(a.num() - b.num()));
					candidates = ids.into_iter().map(|id| cand("npc", id)).collect();
				}
				check_kinds = Some(candidates.clone());
			}
			"auction" => {
				// Bought at the Auction House: the arrow leads to the nearest auctioneer of the player's faction (the
				// neutral houses are another market and carry no faction).
				goal.set("item", g.get("item"));
				goal.set("itemName", or_undef(require_name(r, "item", &g.get("item"), &g.get("itemName"), "Item name")));
				if g.get("count").is_undef() {
					r.err(&ln, "`auction` needs a count: `auction <item> xN`", None);
				} else {
					goal.set("count", g.get("count"));
				}
				let key = g.get("item").to_js_string();
				if data.professions.values().any(|p| p.get("materials").get(&key).get("bop").truthy()) {
					r.err(&ln, format!("item {} binds when picked up: the Auction House never has it", g.get("item")), Some("gather it with a `collect` step instead"));
				}
				smart(&sm, r, &goal, &npcs("auctioneer"), "auctioneer");
			}
			"level" => {
				goal.set("level", g.get("level"));
				if g.get("frac").truthy() {
					goal.set("frac", g.get("frac"));
				}
				// `grind <npc>`: the mob's spawn areas place the goal (below), so the arrow leads to the nearest of
				// them; without spawns, the step's goto.
				if !g.get("grind").is_undef() {
					goal.set("grind", g.get("grind"));
					set_if(&goal, "npcName", optional_name(r, "npc", &g.get("grind")));
					candidates = vec![cand("npc", g.get("grind"))];
				}
			}
			"money" => {
				goal.set("money", g.get("money"));
			}
			"wait" => {
				goal.set("seconds", g.get("seconds"));
			}
			"note" | "task" | "goto" => {}
			"skill" => {
				let p = data.profession_named(&g.get("skill").to_js_string());
				if p.truthy() {
					goal.set("skill", p.get("name").to_js_string());
					goal.set("skillLine", p.get("id"));
				} else if g.get("skillQuoted").truthy() {
					goal.set("skill", g.get("skill"));
					r.warn(
						&ln,
						format!(
							"profession \"{}\" is not in data{}; using the explicit name (new Forever content?)",
							g.get("skill"),
							if data.has_professions { "" } else { " (professions.json missing)" }
						),
						None,
					);
				} else {
					r.err(&ln, format!("unknown profession \"{}\"; quote the name to use it anyway: `skill \"{}\" {}`", g.get("skill"), g.get("skill"), g.get("level")), None);
				}
				goal.set("level", g.get("level"));
				if !goal.get("skillLine").is_undef() {
					progress_of(ctx, &goal.get("skillLine")).set("target", g.get("level"));
				}
			}
			"buff" => {
				// An aura: its name from the client's spell tables, else the author's.
				let name: V = if g.get("spellName").truthy() {
					g.get("spellName")
				} else if let Some(taught) = taught_spell_name(data, &g.get("spell")) {
					taught.into()
				} else {
					V::Null
				};
				if !name.truthy() {
					r.err(&ln, format!("spell {} is not in data; give its name: `buff {} \"Name\"`", g.get("spell"), g.get("spell")), None);
				}
				goal.set("spell", g.get("spell"));
				goal.set("spellName", or_undef(name));
				if g.get("off").truthy() {
					goal.set("off", true);
				}
			}
			"cast" => {
				let found = data.recipe(&g.get("spell"));
				let name: V = if g.get("spellName").truthy() {
					g.get("spellName")
				} else if found.truthy() && found.get("recipe").get("name").truthy() {
					found.get("recipe").get("name").to_js_string().into()
				} else {
					V::Null
				};
				if !name.truthy() {
					r.err(&ln, format!("spell {} is not in data; give its name: `cast {} \"Name\"`", g.get("spell"), g.get("spell")), None);
				}
				goal.set("spell", g.get("spell"));
				goal.set("spellName", or_undef(name));
			}
			"spec" => {
				// A specialisation to pick: one of crate::when::SPECS, named as the client names it; `npc` who
				// starts it (the row's Guide me).
				goal.set("spell", g.get("spell"));
				let found = crate::when::spec_list(g.get("spell").num()).and_then(|l| l.iter().find(|(s, _)| f64::from(*s) == g.get("spell").num()));
				match (found, spec_spells(&g.get("spell"))) {
					(Some((_, name)), Some(list)) => {
						goal.set("spellName", if g.get("spellName").truthy() { g.get("spellName") } else { (*name).into() });
						goal.set("specs", list);
					}
					_ => r.err(&ln, format!("spell {} is no profession specialisation; `spec` takes {}", g.get("spell"), spec_choices()), None),
				}
				if !g.get("npc").is_undef() {
					goal.set("npc", g.get("npc"));
					set_if(&goal, "npcName", optional_name(r, "npc", &g.get("npc")));
					candidates = vec![cand("npc", g.get("npc"))];
					check_kinds = Some(candidates.clone());
				}
			}
			"way" => {
				// One way of the guide's choice: its key (the pick `when way` reads), its label (the row), its icon item.
				goal.set("way", g.get("way"));
				if g.get("text").is_undef() {
					r.err(&ln, format!("`way {}` needs a label: way {} \"<Label>\"", g.get("way"), g.get("way")), None);
				}
				if !g.get("item").is_undef() {
					goal.set("item", g.get("item"));
					set_if(&goal, "itemName", optional_name(r, "item", &g.get("item")));
				}
			}
			"learn" | "craft" => {
				let found = data.recipe(&g.get("spell"));
				let rc = if found.truthy() { found.get("recipe") } else { V::Null };
				// A learn is checked in the spellbook, so a spell no recipe has that a skill line of the client
				// teaches (a class spell) is known, by its client name. A craft needs the recipe: its item and reagents.
				let taught = if !found.truthy() && v == "learn" { taught_spell_name(data, &g.get("spell")) } else { None };
				let where_ = if data.has_professions { "" } else { " (professions.json missing)" };
				goal.set("spell", g.get("spell"));
				let name: V = if g.get("spellName").truthy() {
					g.get("spellName")
				} else if rc.truthy() && rc.get("name").truthy() {
					rc.get("name").to_js_string().into()
				} else if let Some(t) = &taught {
					t.as_str().into()
				} else {
					V::Null
				};
				if !name.truthy() {
					r.err(&ln, format!("spell {} is not in data{}; give its name: `{} {} \"Name\"`", g.get("spell"), where_, v, g.get("spell")), None);
				} else if !found.truthy() && taught.is_none() {
					r.warn(&ln, format!("spell {} is not in data{}; using the explicit name (new Forever content?)", g.get("spell"), where_), None);
				}
				goal.set("spellName", or_undef(name));
				if found.truthy() {
					goal.set("skillLine", found.get("profession").get("id"));
				}
				if v == "learn" {
					// The item the recipe makes: what the client's profession window draws for it; a recipe that
					// makes none (an enchant) leaves it out.
					if rc.truthy() && rc.get("item").num() > 0.0 {
						goal.set("makes", rc.get("item"));
					}
					let recipe_item: V = if !g.get("item").is_undef() {
						g.get("item")
					} else if rc.truthy() && rc.get("recipeItem").num() > 0.0 {
						rc.get("recipeItem").num().into()
					} else {
						V::Undef
					};
					if !recipe_item.is_undef() {
						goal.set("item", recipe_item.clone());
						let nm = if !g.get("item").is_undef() { optional_name(r, "item", &recipe_item) } else { opt_str(name_of(data, "item", &recipe_item)) };
						set_if(&goal, "itemName", nm);
					}
					if g.get("npcs").is_arr() {
						// `learn <spell> npc <id>,<id>…`: the trainers who teach it (a profession guide's tier: the trainer
						// a player started with teaches only the first recipes); the arrow takes the nearest of the
						// character's faction.
						let entries: Vec<V> = g.get("npcs").items().iter().map(|id| obj! { "npc" => id.num() }.into()).collect();
						smart(&sm, r, &goal, &entries, "named trainer");
					} else if !g.get("npc").is_undef() {
						goal.set("npc", g.get("npc"));
						set_if(&goal, "npcName", optional_name(r, "npc", &g.get("npc")));
						candidates = vec![cand("npc", g.get("npc"))];
						check_kinds = Some(candidates.clone());
					} else if rc.truthy() && (rc.get("source").as_str() == Some("trainer") || !rc.get("source").truthy()) && recipe_item.is_undef() && !g.get("explicitCoords").truthy() {
						let prof = found.get("profession");
						let ranks: Vec<V> = if prof.get("ranks").is_arr() { prof.get("ranks").items() } else { Vec::new() };
						let at = {
							let a = rc.get("learnedAt").num();
							if a != 0.0 && !a.is_nan() {
								a
							} else {
								0.0
							}
						};
						let rank = ranks.iter().find(|rk| rk.truthy() && rk.get("trainers").truthy() && rk.get("max").num() >= at).cloned().unwrap_or_default();
						let by_side = if rank.truthy() {
							rank.get("trainers")
						} else if prof.get("trainers").truthy() {
							prof.get("trainers")
						} else {
							V::obj()
						};
						let mut entries = Vec::new();
						add_sides(&mut entries, &by_side, |side| match side {
							"Alliance" => "A".into(),
							"Horde" => "H".into(),
							_ => V::Undef,
						});
						trains_at(&prof, &mut entries, at);
						let rn = if rank.truthy() && rank.get("name").truthy() { format!(" {}", rank.get("name")) } else { String::new() };
						smart(&sm, r, &goal, &entries, &format!("{}{} trainer", prof.get("name"), rn));
					} else if g.get("nearest").truthy() && !recipe_item.is_undef() {
						let it = data.item(&recipe_item);
						let entries: Vec<V> = vendors_of(&it).iter().map(|id| obj! { "npc" => id.num() }.into()).collect();
						smart(&sm, r, &goal, &entries, &format!("vendor of item {recipe_item}"));
					} else if g.get("nearest").truthy() {
						r.err(&ln, format!("`learn {} nearest`: no trainer or recipe vendor for this spell in data", g.get("spell")), None);
					}
				} else {
					let made = if rc.truthy() && rc.get("item").num() > 0.0 { Some(rc.get("item").num()) } else { None };
					if let Some(made) = made {
						goal.set("item", made);
						set_if(&goal, "itemName", opt_str(name_of(data, "item", &made.into())));
					}
					if !g.get("count").is_undef() {
						let per = if rc.truthy() && rc.get("itemCount").num() > 1.0 { rc.get("itemCount").num() } else { 1.0 };
						goal.set("count", g.get("count").num() * per);
					}
					if !g.get("untilSkill").is_undef() {
						goal.set("untilSkill", g.get("untilSkill"));
						if found.truthy() {
							progress_of(ctx, &found.get("profession").get("id")).set("target", g.get("untilSkill"));
						}
						if !found.truthy() {
							r.warn(&ln, format!("`until` needs the recipe's profession, but spell {} is not in professions.json; the engine cannot check the skill", g.get("spell")), None);
						} else if rc.get("grey").num() > 0.0 && g.get("untilSkill").num() > rc.get("grey").num() {
							r.warn(&ln, format!("{} turns grey at {}; crafting it gives no skill up to {}", goal.get("spellName"), rc.get("grey"), g.get("untilSkill")), None);
						}
						// Its skill-up colours: the engine counts the crafts still to make from the player's
						// skill (Classic chance (grey - skill) / (grey - yellow)), so a section's materials
						// shrink as the skill rises.
						if found.truthy() && rc.get("yellow").num() > 0.0 && rc.get("grey").num() > rc.get("yellow").num() {
							goal.set("yellow", rc.get("yellow").num());
							goal.set("grey", rc.get("grey").num());
						}
					}
					if rc.truthy() && rc.get("reagents").is_arr() && !rc.get("reagents").is_empty() {
						let reagents: Vec<V> = rc
							.get("reagents")
							.items()
							.into_iter()
							.filter(|x| x.truthy() && x.get("item").num() > 0.0)
							.map(|x| {
								let reagent: V = obj! { "item" => x.get("item").num() }.into();
								set_if(&reagent, "itemName", opt_str(name_of(data, "item", &reagent.get("item"))));
								reagent.set("count", if x.get("count").num() > 0.0 { x.get("count").num() } else { 1.0 });
								reagent
							})
							.collect();
						goal.set("reagents", reagents);
					}
				}
			}
			"rep" => {
				let where_ = if data.has_factions { "" } else { " (factions.json missing)" };
				if !g.get("factionId").is_undef() {
					let f = data.faction(&g.get("factionId"));
					goal.set("faction", g.get("factionId"));
					let name: V = if g.get("factionName").truthy() {
						g.get("factionName")
					} else if f.truthy() && f.get("name").truthy() {
						f.get("name").to_js_string().into()
					} else {
						V::Null
					};
					if !name.truthy() {
						r.err(&ln, format!("faction {} is not in data{}; give its name: `rep {} \"Name\" <Standing>`", g.get("factionId"), where_, g.get("factionId")), None);
					} else if !f.truthy() {
						r.warn(&ln, format!("faction {} is not in data{}; using the explicit name (new Forever content?)", g.get("factionId"), where_), None);
					}
					goal.set("factionName", or_undef(name));
				} else {
					let found = data.faction_named(&g.get("factionName").to_js_string());
					if found.truthy() {
						let f = found.get("faction");
						goal.set("faction", f.get("id"));
						goal.set("factionName", f.get("name").to_js_string());
						if found.get("ambiguous").truthy() {
							let ids: Vec<V> = found.get("ambiguous").items().iter().map(|x| x.get("id")).collect();
							r.warn(&ln, format!("faction \"{}\" matches ids {}; using {} (write `rep <factionId> <Standing>` to choose)", g.get("factionName"), join(&ids, ", "), f.get("id")), None);
						}
					} else {
						goal.set("factionName", g.get("factionName"));
						r.err(&ln, format!("unknown faction \"{}\"{}; give its id with the name: `rep <factionId> \"{}\" <Standing>`", g.get("factionName"), where_, g.get("factionName")), None);
					}
				}
				goal.set("standing", g.get("standing"));
			}
			"explore" => {}
			"achieve" => {
				goal.set("achievement", g.get("achievement"));
				if !g.get("achievementName").truthy() {
					r.err(&ln, format!("achievement {} has no reference data; give its name: `achieve {} \"Name\"`", g.get("achievement"), g.get("achievement")), None);
				}
				goal.set("achievementName", g.get("achievementName"));
				if !g.get("criteria").is_undef() {
					goal.set("criteria", g.get("criteria"));
				}
			}
			_ => {}
		}
	}

	if quest_fields && !g.get("quest").is_undef() {
		let gq = g.get("quest");
		let q = data.quest(&gq);
		goal.set("quest", gq.clone());
		if q.truthy() && q.get("title").truthy() {
			goal.set("title", q.get("title").to_js_string());
		}
		let mut oi = g.get("oi");
		if q.truthy() && q.get("objectives").is_arr() {
			let objectives = q.get("objectives").items();
			let olen = objectives.len();
			let listed = || data.quest_objectives(&gq).iter().map(|o| objective_label(&gq, o)).collect::<Vec<_>>().join(", ");
			// An index past a list the data has names no quest-log line: the goal never counts. An error;
			// with no list in the data (a quest whose objectives it does not know) only a warning.
			if !oi.is_undef() && oi.num() > olen as f64 {
				let msg = format!("quest {} has {} objective(s) in data, not {}{}", gq, olen, oi, if olen > 0 { format!(": {}", listed()) } else { String::new() });
				let hint = if olen > 0 { format!("write `quest {gq}.<n>` with one of these (`polestar find {gq}` lists them)") } else { format!("drop the `.{oi}`: write `quest {gq}`") };
				if olen > 0 {
					r.err(&ln, msg, Some(&hint));
				} else {
					r.warn(&ln, msg, Some(&hint));
				}
			}
			let kind = match v {
				"kill" => Some("kill"),
				"collect" => Some("item"),
				"interact" => Some("object"),
				"talk" => Some("talk"),
				_ => None,
			};
			let id = match v {
				"kill" | "talk" => g.get("npc"),
				"interact" => g.get("object"),
				_ => g.get("item"),
			};
			// Kill and talk on the same npc are one credit: a talk objective is data kind `talk`,
			// or the legacy `kill` credit; older kill lines may name a `talk` objective.
			let other = match v {
				"talk" => Some("kill"),
				"kill" => Some("talk"),
				_ => None,
			};
			let same_kind = |k: &V| k.as_str() == kind || (other.is_some() && k.as_str() == other);
			let find = |id: &V| objective_for(&q, kind, id).or_else(|| other.and_then(|o| objective_for(&q, Some(o), id)));
			let used = v == "collect" && !id.is_undef() && (includes(&q.get("requiredItems").items(), &id) || q.get("sourceItem").strict_eq(&id));
			let bag_hint =
				format!("the quest uses item {} without counting it: drop `quest {}{}` so the step counts it in the bags", id, gq, if !oi.is_undef() { format!(".{oi}") } else { String::new() });
			let named: V = if !oi.is_undef() && kind.is_some() && !id.is_undef() {
				let i = oi.num() - 1.0;
				if i >= 0.0 && is_integer(i) {
					data.quest_objectives(&gq).get(i as usize).cloned().unwrap_or_default()
				} else {
					V::Undef
				}
			} else {
				V::Null
			};
			let noun = match v {
				"kill" | "talk" => "npc",
				"interact" => "object",
				_ => "item",
			};
			// The line's own target is another objective of the quest: the index is swapped, whatever kind the
			// objective it names is (a kill written on an item's line), and progress and count follow the wrong
			// quest-log line. An error. Another target of the same kind that is no objective: a warning.
			let right = if named.truthy() { find(&id) } else { None };
			// Two lines of a quest may share one target (report to the same officer before and after the
			// patrol): `find` gives the first, but the line named is right whenever its own target is the goal's.
			let names_own = named.truthy() && same_kind(&named.get("kind")) && named.get("id").strict_eq(&id);
			let swapped = right.is_some_and(|ri| oi.num() != ri as f64) && !names_own;
			if swapped || (named.truthy() && same_kind(&named.get("kind")) && !named.get("id").is_nullish() && !named.get("id").strict_eq(&id)) {
				let own = right.and_then(|ri| data.quest_objectives(&gq).get(ri - 1).cloned());
				let own_part = match (&own, right) {
					(Some(o), Some(ri)) => {
						let nm = if o.get("name").truthy() { o.get("name").to_js_string() } else { format!("{noun} {id}") };
						format!("; {nm} is {gq}.{ri}")
					}
					_ => String::new(),
				};
				let msg = format!("{}, not this {}{}", quest_is(&objective_label(&gq, &named)), noun, own_part);
				let hint = match right {
					Some(ri) => format!("write `quest {gq}.{ri}`, or `quest {gq}` to take the index from the {noun}"),
					None if used => bag_hint.clone(),
					None => format!("its objectives: {}", listed()),
				};
				if swapped {
					r.err(&ln, msg, Some(&hint));
				} else {
					r.warn(&ln, msg, Some(&hint));
				}
			}
			if named.truthy() && !swapped && v == "collect" && named.get("kind").as_str() != Some("item") {
				let hint = if used { bag_hint.clone() } else { format!("its objectives: {}", listed()) };
				r.warn(&ln, format!("{}, not an item", quest_is(&objective_label(&gq, &named))), Some(&hint));
			}
			if oi.is_undef() {
				if !id.is_undef() {
					oi = find(&id).map(V::from).unwrap_or_default();
				}
				if oi.is_undef() && olen > 0 {
					let tail = if used { String::new() } else { format!("; write `quest {gq}.<objective>`") };
					let hint = if used { bag_hint.clone() } else { format!("its objectives: {}", listed()) };
					r.warn(&ln, format!("quest {gq} has no objective for this {noun}{tail}"), Some(&hint));
				}
			}
			if !oi.is_undef() && g.get("count").is_undef() && (v == "kill" || v == "collect") {
				let i = oi.num() - 1.0;
				let o = if i >= 0.0 && is_integer(i) { objectives.get(i as usize).cloned().unwrap_or_default() } else { V::Undef };
				if o.truthy() && o.get("count").num() > 0.0 {
					goal.set("count", o.get("count").num());
				}
			}
		} else if !q.truthy() {
			r.warn(&ln, format!("quest {gq} is not in data; objective index and count cannot be filled"), None);
		}
		if !oi.is_undef() {
			goal.set("oi", oi);
		}
	}
	if (v == "kill" || v == "collect") && !g.get("count").is_undef() {
		goal.set("count", g.get("count"));
	}
	if !goal.get("quest").is_undef() {
		let q = data.quest(&goal.get("quest"));
		let line = if q.truthy() { q.get("skill").num() } else { 0.0 };
		if is_integer(line) && line > 0.0 {
			let p = data.profession(&line.into());
			goal.set("profLine", line);
			set_if(&goal, "profName", if p.truthy() && p.get("name").truthy() { p.get("name").to_js_string().into() } else { V::Undef });
			goal.set("profRank", if q.get("skillLevel").num() > 0.0 { q.get("skillLevel").num() } else { 1.0 });
		}
	}

	if !g.get("text").is_undef() {
		goal.set("text", g.get("text"));
	}

	// Coordinates.
	let map = if !g.get("coordMap").is_undef() { g.get("coordMap") } else { zone_map.clone() };
	let explicit = g.get("explicitCoords").truthy();
	if explicit {
		let (gx, gy) = (g.get("x").num(), g.get("y").num());
		if !(0.0..=100.0).contains(&gx) || !(0.0..=100.0).contains(&gy) {
			r.err(&ln, format!("coordinates {},{} are outside 0-100", g.get("x"), g.get("y")), None);
		} else if map.is_nullish() {
			r.err(&ln, "coordinates need a zone (`zone` in the header or step, or `map <uiMapID>`)", None);
		} else {
			goal.set("map", map.clone());
			goal.set("x", round2(gx));
			goal.set("y", round2(gy));
			let (frame, fexplicit) = (&ctx.frame.0, ctx.frame.1);
			let has_era = data.era_frame(&map).truthy();
			let any_frames = non_empty(&data.map_frames.get("era"));
			if frame == "era" && (has_era || !any_frames) {
				goal.set("f", "e");
			} else if frame == "era" && fexplicit {
				r.warn(&ln, format!("`era` coordinates on map {map}, but map-frames.json has no Era bounds for it; compiling them as live-frame"), None);
			}
			if let Some(ck) = check_kinds.as_ref().filter(|c| !c.is_empty()) {
				let fr = if goal.get("f").as_str() == Some("e") { "e" } else { "l" };
				check_near(data, ck, &map, goal.get("x").num(), goal.get("y").num(), fr, &ln, r);
			}
		}
	}
	if g.get("frame").truthy() && !explicit {
		r.err(&ln, format!("`{}` only applies to explicit coordinates (@x,y)", g.get("frame")), None);
	}
	if explicit && v != "goto" && (g.get("nearest").truthy() || g.get("classTrain").truthy() || (!g.get("profession").is_undef() && g.get("npc").is_undef())) {
		r.err(&ln, "smart targets pick their NPC and position at runtime; drop the coordinates, or name an npc id", None);
	}
	let drop_sides = if v == "collect" { Some(&ctx.sides) } else { None };
	// Players' recorded spots of the goal's objective (recorded_areas); a `loop` step's goals take its gotos as their
	// spots (apply_loop).
	let recorded = matches!(v, "kill" | "collect" | "interact") && !goal.get("quest").is_undef() && !goal.get("oi").is_undef() && !ctx.loop_;
	let picked = pick_spawn(data, &candidates, &map, prev, ctx.used_maps, drop_sides, pass_rares, drop_level);
	if picked.truthy() {
		let c = picked.get("cand");
		if v == "accept" || v == "turnin" {
			if c.get("kind").as_str() == Some("npc") {
				goal.set("npc", c.get("id"));
				set_if(&goal, "npcName", opt_str(name_of(data, "npc", &c.get("id"))));
			} else {
				goal.set("object", c.get("id"));
				set_if(&goal, "objName", opt_str(name_of(data, "object", &c.get("id"))));
			}
		} else if v == "buy" {
			goal.set("npc", c.get("id"));
			set_if(&goal, "npcName", opt_str(name_of(data, "npc", &c.get("id"))));
		}
		if !explicit && !picked.get("x").is_undef() {
			goal.set("map", picked.get("map"));
			goal.set("x", picked.get("x"));
			goal.set("y", picked.get("y"));
			if picked.get("f").truthy() {
				let any_frames = non_empty(&data.map_frames.get("era"));
				if data.era_frame(&picked.get("map")).truthy() || !any_frames {
					goal.set("f", picked.get("f"));
				} else {
					r.warn(&ln, format!("Era-frame coordinates on map {}, but map-frames.json has no Era bounds for it; compiled as live-frame", picked.get("map")), None);
				}
			}
		}
		let area = v == "kill" || v == "collect" || v == "interact" || !goal.get("grind").is_undef();
		// A kill, collect or interact whose target stands at a few known points gets them (exact_points).
		let points = v == "kill" || v == "collect" || v == "interact";
		if !explicit && !picked.get("x").is_undef() {
			let srcs: Vec<V> = if area && picked.get("sources").truthy() { picked.get("sources").items() } else { vec![c.clone()] };
			let elites: Vec<V> = if area { picked.get("elites").items() } else { Vec::new() };
			let (pmap, pf, at_x, at_y) = (picked.get("map"), picked.get("f"), picked.get("x").num(), picked.get("y").num());
			// A `loop` step's goals take its gotos as their spots (apply_loop).
			let exact = if points && !ctx.loop_ { exact_points(data, &srcs, &pmap, &pf, at_x, at_y, &elites) } else { None };
			if let Some((pts, at)) = exact {
				goal.set("spots", pts);
				if let Some((ax, ay)) = at {
					goal.set("x", ax);
					goal.set("y", ay);
				}
			} else if let Some(sp) = spawn_spots(data, &srcs, &pmap, &pf, at_x, at_y, &elites) {
				// A grind keeps its mob's places the arrow picks, not the alternatives (other places it spawns, walked
				// by hand for a quest target): any of the mob will do, and a grind's spots cost memory (#1392).
				let grind = !goal.get("grind").is_undef();
				let kept: Vec<V> = sp.spots.iter().filter(|s| !(grind && s.get("alt").truthy())).cloned().collect();
				goal.set("spots", if kept.is_empty() { sp.spots } else { kept });
				if sp.spread && area {
					goal.set("spread", true);
				}
				if let Some((ax, ay)) = sp.at {
					goal.set("x", ax);
					goal.set("y", ay);
				}
			}
			if recorded {
				recorded_areas(data, &goal, &srcs, &srcs, &pmap, &pf, false);
			}
			if v == "kill" || v == "collect" || !goal.get("grind").is_undef() {
				spot_levels(data, &goal, &srcs, &pmap, &pf);
			}
			if v == "collect" && goal.get("npc").is_undef() {
				set_if(&goal, "fromNpcs", source_npcs(data, &c, &picked.get("sources").items()));
				// A `loop` step's goals take its gotos as their spots, and the droppers there as their targets
				// (apply_loop, loop_npcs).
				if ctx.loop_ {
					goal.set_hidden("_drops", obj! { "likely" => V::from(srcs.clone()), "all" => V::from(candidates.clone()) });
				} else {
					spot_npcs(data, &goal, &srcs, &pmap, &pf, None);
				}
			}
		} else if explicit && !goal.get("x").is_undef() {
			// No source with known odds (the data's droppers without a chance): the droppers that spawn at
			// the author's point, with every place they spawn; not the other droppers, whose places the
			// author chose against (the Savannah Lion Hide's Matriarchs by Ratchet, #273). With known odds
			// (the release data) the point's own spot stays as it was, and the alternatives are still only
			// the other places of the droppers at the point.
			let unknown_odds = area && !candidates.is_empty() && candidates.iter().all(|s| s.get("chance").is_num() && num(s, "chance") == 0.0);
			let known: Vec<V> =
				if area { candidates.iter().filter(|s| s.get("chance").is_undef() || num(s, "chance") > 0.0 || unknown_odds || gather_node(data, s)).cloned().collect() } else { vec![c.clone()] };
			let all: Vec<(V, Vec<V>)> = known.iter().map(|k| (k.clone(), data.spawns(&k.get("kind").to_js_string(), &k.get("id")))).collect();
			let gmap = goal.get("map");
			let mut sources: Vec<V> = on_map(data, &all, &gmap, drop_sides, pass_rares, drop_level).0.into_iter().map(|o| o.0).collect();
			let mut alt_sources: Option<Vec<V>> = None;
			if area {
				let at_pin: FxHashSet<usize> = point_sources(data, &sources, &gmap, &goal.get("f"), goal.get("x").num(), goal.get("y").num(), SPREAD_YARDS).iter().map(ptr_key).collect();
				if unknown_odds {
					sources.retain(|s| gather_node(data, s) || at_pin.contains(&ptr_key(s)));
				} else if !at_pin.is_empty() {
					let pinned: Vec<V> = sources.iter().filter(|s| gather_node(data, s) || at_pin.contains(&ptr_key(s))).cloned().collect();
					if pinned.len() < sources.len() {
						alt_sources = Some(pinned);
					}
				}
			}
			let near = if !area {
				SPAWN_CHECK_YARDS
			} else if !sources.is_empty() && sources.iter().all(|s| gather_node(data, s)) {
				f64::INFINITY
			} else {
				SPREAD_YARDS
			};
			let (ax, ay, gf) = (goal.get("x").num(), goal.get("y").num(), goal.get("f"));
			// Exact points (exact_points): those of the sources at the author's point, while one lies within `near`
			// of it (where the data agrees, as for hand_spots). They replace the author's spot only when one of them
			// is at the point, within SPAWN_CHECK_YARDS (as close as explicit coordinates must be to a spawn of their
			// target not to be warned about); the point stays the author's. A point away from every one is a place
			// the author chose over them (the Auction House for cloth that mobs in the city drop): it keeps its own
			// spot, and the points are its alternatives.
			let pinned: &[V] = alt_sources.as_deref().unwrap_or(&sources);
			let agrees = points && spawn_points_of(data, pinned, &gmap, &gf).iter().any(|p| distance(data, &gmap, px(p), py(p), ax, ay) <= near);
			let exact = if agrees { exact_points(data, pinned, &gmap, &gf, ax, ay, &[]) } else { None };
			let hand = || hand_spots(data, &sources, &gmap, &gf, ax, ay, near, alt_sources.as_deref());
			match exact {
				Some((pts, _)) if pts.iter().any(|p| distance(data, &gmap, num(p, "x"), num(p, "y"), ax, ay) <= SPAWN_CHECK_YARDS) => goal.set("spots", pts),
				Some((pts, _)) => {
					let own = hand().at(0);
					let own: V = if own.truthy() { own } else { obj! { "x" => ax, "y" => ay, "r" => SPOT_MIN_RADIUS, "n" => 0.0 }.into() };
					for p in &pts {
						p.set("alt", true);
					}
					goal.set("spots", std::iter::once(own).chain(pts).collect::<Vec<V>>());
				}
				None => set_if(&goal, "spots", hand()),
			}
			if recorded {
				warn_moved(r, &ln, &goal, recorded_areas(data, &goal, &sources, &candidates, &gmap, &gf, true));
			}
			let (gx, gy) = (goal.get("x").num(), goal.get("y").num());
			if v == "kill" || v == "collect" {
				spot_levels(data, &goal, &sources, &gmap, &gf);
			}
			if v == "collect" && goal.get("npc").is_undef() {
				let own = point_sources(data, &sources, &gmap, &gf, gx, gy, near);
				let first = own.first().cloned().unwrap_or_default();
				set_if(&goal, "fromNpcs", source_npcs(data, &first, &own));
				spot_npcs(data, &goal, &sources, &gmap, &gf, Some(&own));
			}
		}
	} else if recorded && explicit && !goal.get("x").is_undef() {
		// No source the data places (an item it knows no dropper of): the author's point, and the areas players'
		// recordings give.
		warn_moved(r, &ln, &goal, recorded_areas(data, &goal, &[], &[], &goal.get("map"), &goal.get("f"), true));
	}
	if !g.get("r").is_undef() {
		goal.set("r", g.get("r"));
	}
	if g.get("points").truthy() {
		goal.set("points", g.get("points"));
	}
	// `upto <N>`: part of a quest objective's count. Without the objective's line there is nothing to count; at
	// the whole of its count the goal is the objective itself.
	if !g.get("upto").is_undef() {
		if goal.get("quest").is_undef() || goal.get("oi").is_undef() {
			r.err(&ln, "`upto` counts part of a quest objective: the goal needs `quest <id>.<objective>`", None);
		} else {
			goal.set("upto", g.get("upto"));
			let count = data.quest_objectives(&goal.get("quest")).get((goal.get("oi").num() - 1.0) as usize).map(|o| o.get("count")).unwrap_or_default();
			if !count.is_nullish() && g.get("upto").num() >= count.num() {
				r.warn(
					&ln,
					format!("`upto {}` is the whole of quest {}.{} (x{}): the goal is done with the objective, as without it", g.get("upto"), goal.get("quest"), goal.get("oi"), count),
					Some("drop `upto`, or give the part of the count this step is for"),
				);
			}
		}
	}
	if g.get("optional").truthy() {
		goal.set("optional", true);
	}
	if g.get("either").truthy() {
		goal.set("either", true);
	}
	// `use <lure> optional lure`: a fishing lure for the step's waters (the engine shows the row only at one of them
	// while the pole wears no lure); it never holds its step.
	if g.get("lure").truthy() {
		if !g.get("optional").truthy() {
			r.err(&ln, "`lure` is a row the player may take or leave: the goal needs `optional`", Some("write `use <lure> optional lure`"));
		}
		goal.set("lure", true);
	}
	if !g.get("gossip").is_undef() {
		goal.set("gossip", g.get("gossip"));
	}
	if g.get("direct").truthy() {
		goal.set("direct", true);
		let q = if !goal.get("quest").is_undef() { data.quest(&goal.get("quest")) } else { V::Null };
		if q.truthy() && q.get("minLevel").num() > 0.0 {
			goal.set("minLevel", q.get("minLevel").num());
		}
		if q.truthy() && q.get("level").num() > 0.0 {
			goal.set("qlvl", q.get("level").num());
		}
		// What its giver waits on, as for an accept: the engine lets the goal go when the guide's accept of that
		// quest is skipped or never taken (Stranglethorn Fever 349 wants Fin Fizracket's 348 in the log).
		let gate = accept_gate(&q, &goal.get("quest"), data);
		set_if(&goal, "pre", gate.get("pre"));
		set_if(&goal, "preAll", gate.get("preAll"));
		set_if(&goal, "parent", gate.get("parent"));
	}
	// A turn-in of a repeatable quest the log hands in: the client never flags it completed, so the engine
	// remembers the hand-in itself, one per goal, and the round's accept and work with it (#3334, Zorbin's
	// Ultra-Shrinker quests in Horde 40-50/06). A `direct` one is remembered already.
	if v == "turnin" && !g.get("direct").truthy() && !goal.get("quest").is_undef() && data.quest(&goal.get("quest")).get("repeatable").truthy() {
		goal.set("repeatable", true);
	}
	if (v == "kill" || v == "use") && goal.get("fromNpcs").is_undef() {
		set_if(&goal, "fromNpcs", credit_npcs(data, &goal));
	}
	set_if(&goal, "group", crate::group::group_of(&goal, &g.get("group"), &ctx.sides, data));
	set_if(&goal, "escort", crate::escort::escort_of(&goal, data));
	let (secs, fail) = crate::escort::recorded_of(&goal, data);
	set_if(&goal, "escortSecs", secs);
	set_if(&goal, "escortFail", fail);
	set_if(&goal, "only", only_of(&g.get("only")));
	set_if(&goal, "note", g.get("note"));
	set_if(&goal, "spots", crate::walks::walk_spot(data, &goal).unwrap_or_default());
	set_if(&goal, "z", crate::heights::goal_height(data, &goal).unwrap_or_default());
	for s in goal.get("spots").items() {
		set_if(&s, "z", crate::heights::spot_height(data, &goal, &s).unwrap_or_default());
	}
	set_if(&goal, "area", crate::places::goal_area(data, &goal));
	let node_sides = smart_sides(&ctx.sides, &crate::conditions::applicable(&ctx.layers));
	set_if(&goal, "node", crate::places::goal_node(data, &goal, &node_sides));

	if (v == "kill" || v == "collect" || v == "interact" || v == "use")
		&& goal.get("x").is_undef()
		&& !goal.get("candidates").truthy()
		&& !g.get("nearest").truthy()
		&& !g.get("anywhere").truthy()
		&& !g.get("lure").truthy()
		&& !(ctx.loop_ && loop_target(&goal))
		&& !(ctx.areas && v == "collect")
	{
		r.warn(
			&ln,
			format!("`{v}` has no coordinates (no known spawns; add @x,y)"),
			Some("add @x,y where the player finds the target (the map coordinates the game shows), so the arrow can lead there"),
		);
	}
	if !goal.get("grind").is_undef() && goal.get("x").is_undef() {
		r.warn(&ln, format!("`grind {}` has no known spawns here: the arrow keeps the step's goto", goal.get("grind")), None);
	}
	if v == "kill" || v == "talk" {
		placeholder_target(&goal, &g.get("note"), r, &ln);
	}
	goal
}

/// A `kill` or `talk` goal on one of the game's placeholder targets (#2614: Alterac Valley's "PvP Graveyard
/// Credit Marker" and "Trigger Ichman", a "[DNT] Kill Credit"): read by its quest-log line (`logLine`, the
/// engine's line in the game's words), named for the window by the name the placeholder carries, else its
/// objective's own text, else the goal's note; its NPC dropped (after its place was taken from its spawns),
/// so nothing names or targets the placeholder. One with none of the three is an error.
fn placeholder_target(goal: &V, note: &V, r: &mut R, ln: &V) {
	let data = r.data;
	let npc = goal.get("npc");
	let Some(name) = (if npc.is_undef() { None } else { name_of(data, "npc", &npc) }) else { return };
	if !crate::placeholder::banned(&name) {
		return;
	}
	let objective = || {
		let i = goal.get("oi").num();
		if goal.get("quest").is_undef() || !(i >= 1.0 && is_integer(i)) {
			return None;
		}
		let o = data.quest(&goal.get("quest")).get("objectives").at(i as usize - 1);
		o.get("text").as_str().and_then(crate::placeholder::shown)
	};
	let shown = crate::placeholder::carried(&name).or_else(objective).or_else(|| note.as_str().and_then(crate::placeholder::shown));
	let Some(shown) = shown else {
		r.err(
			ln,
			format!("npc {npc} is the game's placeholder \"{name}\", and nothing names what the player does"),
			Some("bind it to its objective (`quest Q.O`) and give the objective its text in forever-db/corrections/quests.json, or add a `--` note"),
		);
		return;
	};
	goal.set(if goal.get("t").as_str() == Some("talk") { "npcName" } else { "target" }, shown);
	goal.set("logLine", true);
	if let Some(o) = goal.as_obj() {
		o.delete("npc");
		o.delete("npcFaction");
	}
}

/// Warn when explicit coordinates are far from every known spawn (same map frame only).
fn check_near(data: &Data, kinds: &[V], map: &V, x: f64, y: f64, frame: &str, ln: &V, r: &mut R) {
	let mut any = false;
	let mut on_map = false;
	let mut other_frame = false;
	for k in kinds {
		for s in data.spawns(&k.get("kind").to_js_string(), &k.get("id")) {
			any = true;
			if !s.get("map").strict_eq(map) {
				continue;
			}
			let sf = if s.get("f").as_str() == Some("l") { "l" } else { "e" };
			if sf != frame {
				other_frame = true;
				continue;
			}
			on_map = true;
			if !data.map_size(map).truthy() {
				return;
			}
			for p in s.get("pts").items().iter().chain(s.get("more").items().iter()) {
				if distance(data, map, px(p), py(p), x, y) <= SPAWN_CHECK_YARDS {
					return;
				}
			}
		}
	}
	if !any {
		return;
	}
	if !on_map && other_frame {
		return;
	}
	let (what, look) = if kinds.len() == 1 {
		let (kk, ki) = (kinds[0].get("kind"), kinds[0].get("id"));
		(format!("{kk} {ki}"), format!("`polestar find {ki} --kind {kk}`"))
	} else {
		("the target".to_string(), "`polestar find <id>`".to_string())
	};
	let hint = format!("{look} prints a known spawn: check the coordinates against it, or keep them when the target stands elsewhere in Forever");
	let (xs, ys) = (num_str(x), num_str(y));
	if !on_map {
		r.warn(ln, format!("explicit coordinates {xs},{ys}: {what} has no known spawn on map {map}"), Some(&hint));
	} else {
		r.warn(ln, format!("explicit coordinates {xs},{ys} are more than {} yards from every known spawn of {what}", num_str(SPAWN_CHECK_YARDS)), Some(&hint));
	}
}
