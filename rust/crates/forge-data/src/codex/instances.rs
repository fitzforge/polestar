//! tools/lib/codex/instances.js: the Codex's dungeons and raids from release-safe facts (the
//! Forever client's tables, npcs.json / items.json / objects.json, Recorder entrances, the curated
//! entrance table, guides' gotos, the cached web facts), and journal.js `zonePoint`.

use std::collections::BTreeSet;
use std::path::Path;
use std::sync::LazyLock;

use forge_guide::js::{str_to_num, Obj, V};
use regex::Regex;
use rustc_hash::{FxHashMap, FxHashSet};

use super::client::{ClientFacts, ClientItem, InstanceFacts};
use super::util::{by_num, key, kstr, math_round, norm, norm_s, num0, oentries, ord, round1, slug};

const MIN_LOOT: f64 = 1.0;
const OWN_LOOT: f64 = 5.0;
const BOSS_LOOT_CAP: usize = 30;
const ORIGINAL_MAPS: f64 = 1000.0;
/// The level cap: a range's top never runs past it (the bosses' here, the quests' in journal.rs).
pub(crate) const MAX_LEVEL: f64 = 60.0;
const ZONE_MAX: f64 = 20000.0;

static JUNK_NPC: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"(?i)^(?:\[|zz|Test |Monster - )|\(DND\)|(?-u:\b)DND(?-u:\b)|Trigger|Bunny|Invisible").unwrap());
static SKIP_MAP: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"(?i)^(?:<unused>|Test Dungeon|CashTest)|(?-u:\b)Test(?-u:\b)").unwrap());

/// journal.js `zonePoint(frames, c, wx, wy, prefer)` -> { map, x, y, f: null }.
pub fn zone_point(frames: &V, c: f64, wx: f64, wy: f64, prefer: &[f64]) -> Option<(f64, f64, f64)> {
	let mut best: Option<(f64, f64, f64, f64)> = None;
	for (id, f) in oentries(frames) {
		if f.get("c").num() != c {
			continue;
		}
		let (left, right, top, bottom) = (f.get("left").num(), f.get("right").num(), f.get("top").num(), f.get("bottom").num());
		let w = left - right;
		let h = top - bottom;
		if !(w > 0.0 && h > 0.0) || w > ZONE_MAX || h > ZONE_MAX {
			continue;
		}
		let x = ((left - wy) / w) * 100.0;
		let y = ((top - wx) / h) * 100.0;
		if x < 0.0 || x > 100.0 || y < 0.0 || y > 100.0 {
			continue;
		}
		let idn = str_to_num(&id);
		let off = (if prefer.contains(&idn) { 0.0 } else { 1e6 }) + (x - 50.0).powi(2) + (y - 50.0).powi(2);
		if best.is_none_or(|b| off < b.3) {
			best = Some((idn, round1(x), round1(y), off));
		}
	}
	best.map(|b| (b.0, b.1, b.2))
}

/// A `goto x,y "<label>"` line of a guide (curatedEntrances).
#[derive(Clone, Debug)]
pub struct GuideGoto {
	pub label: String,
	pub map: Option<f64>,
	pub zone: Option<String>,
	pub x: f64,
	pub y: f64,
}

/// instances.js `curatedEntrances(dir)`.
pub fn curated_entrances(dir: &Path) -> Vec<GuideGoto> {
	let mut out = Vec::new();
	if !dir.exists() {
		return out;
	}
	let mut files = forge_guide::project::find_guide_files(dir, false);
	files.sort_by(|a, b| forge_guide::js::cmp_utf16(a, b));
	for rel in files {
		let Ok(text) = std::fs::read_to_string(dir.join(&rel)) else { continue };
		let mut diag = forge_guide::diag::Diagnostics::new();
		let ast = forge_guide::parse::parse_guide(&text, &rel, &mut diag);
		for step in ast.get("steps").items() {
			for g in step.get("goals").items() {
				let text = g.get("text");
				if g.get("verb").as_str() != Some("goto") || !text.truthy() || g.get("x").is_nullish() {
					continue;
				}
				let zone = g.get("zone");
				let zone = if zone.truthy() { zone } else { V::Null };
				let cm = g.get("coordMap");
				let map = if !cm.is_nullish() {
					cm
				} else if zone.truthy() && !zone.get("map").is_nullish() {
					zone.get("map")
				} else {
					V::Null
				};
				out.push(GuideGoto {
					label: text.to_js_string(),
					map: (!map.is_nullish()).then(|| map.num()),
					zone: (zone.truthy() && zone.get("name").truthy()).then(|| zone.get("name").to_js_string()),
					x: g.get("x").num(),
					y: g.get("y").num(),
				});
			}
		}
	}
	out
}

/// An entrance: { map, x, y, f, approx? }.
pub fn entrance_v(map: f64, x: f64, y: f64, era: bool, approx: bool) -> V {
	let o = Obj::new();
	o.set("map", map);
	o.set("x", x);
	o.set("y", y);
	o.set("f", if era { V::str("e") } else { V::Null });
	if approx {
		o.set("approx", true);
	}
	V::Obj(o)
}

/// How far the chosen way in may lie from a table entry's point and still take its `z`.
const DOOR_YARDS: f64 = 30.0;
/// Inside a capital, how far a recorded way in may lie from a table entry's door and still be that door's (instances.js
/// TABLE_YARDS).
const TABLE_YARDS: f64 = 60.0;

/// instances.js `chooseEntrance`: a table entry's `A` (the Alliance's own way in) rides along as entrance.A, its
/// `doors` (other ways in open to both sides: Blackrock Mountain's two, #3348) as entrance.doors ([ { map, x, y, wing? } ],
/// a door's `wing` the part of the instance it leads into: Dire Maul's east, west and north portals, #5460);
/// its `z` (the door's floor where floors stack: the Excavation Site's door over Thelgen Rock) as entrance.z when the
/// chosen point lies within DOOR_YARDS of the entry's on the same map (a recording's point near it too).
fn choose_entrance(name: &str, recorded: &V, table: &V, guides: &[GuideGoto], corpse: Option<&super::client::Corpse>, zones: &V, frames: &V, prefer: &[f64]) -> V {
	let e = choose_entrance_point(name, recorded, table, guides, corpse, zones, frames, prefer);
	let a = table.get("A");
	if let (Some(o), true) = (e.as_obj(), table.truthy() && a.get("map").truthy()) {
		let ao = Obj::new();
		ao.set("map", a.get("map").num());
		ao.set("x", round1(a.get("x").num()));
		ao.set("y", round1(a.get("y").num()));
		o.set("A", V::Obj(ao));
	}
	let doors = table.get("doors");
	if let (Some(o), true) = (e.as_obj(), table.truthy() && doors.is_arr() && !doors.is_empty()) {
		let list = V::arr();
		for d in doors.items() {
			let dobj = Obj::new();
			dobj.set("map", d.get("map").num());
			dobj.set("x", round1(d.get("x").num()));
			dobj.set("y", round1(d.get("y").num()));
			if d.get("wing").truthy() {
				dobj.set("wing", d.get("wing"));
			}
			list.push(V::Obj(dobj));
		}
		o.set("doors", list);
	}
	let z = table.get("z");
	if let (Some(o), true) = (e.as_obj(), table.truthy() && z.is_num() && z.num().is_finite() && e.get("map").num() == table.get("map").num()) {
		let f = frames.get(&e.get("map").num().to_string());
		let (w, h) = (f.get("left").num() - f.get("right").num(), f.get("top").num() - f.get("bottom").num());
		let d = ((e.get("x").num() - table.get("x").num()) / 100.0 * w).hypot((e.get("y").num() - table.get("y").num()) / 100.0 * h);
		if d <= DOOR_YARDS {
			o.set("z", z.num());
		}
	}
	e
}

/// The capitals' world maps (Stormwind, Ironforge, Darnassus, Orgrimmar, Thunder Bluff, the Undercity).
const CAPITAL_MAPS: [f64; 6] = [1453.0, 1455.0, 1457.0, 1454.0, 1456.0, 1458.0];

/// Keep a zone recording's original pin, but require its world position to lie within the entrance zone if known.
fn recorded_point(frames: &V, map: f64, x: f64, y: f64, expected: &[f64]) -> Option<(f64, f64, f64)> {
	let f = frames.get(&map.to_string());
	let (left, right, top, bottom) = (f.get("left").num(), f.get("right").num(), f.get("top").num(), f.get("bottom").num());
	let (w, h) = (left - right, top - bottom);
	let continent = w > ZONE_MAX || h > ZONE_MAX;
	let point = || (map, round1(x), round1(y));
	if !continent && (expected.is_empty() || expected.contains(&map)) && (0.0..=100.0).contains(&x) && (0.0..=100.0).contains(&y) {
		return Some(point());
	}
	if !(w > 0.0 && h > 0.0) {
		return None;
	}
	match zone_point(frames, f.get("c").num(), top - y / 100.0 * h, left - x / 100.0 * w, expected) {
		Some(p) if expected.is_empty() || expected.contains(&p.0) => Some(if continent { p } else { point() }),
		None if expected.is_empty() => Some(point()),
		_ => None,
	}
}

/// instances.js `chooseEntrancePoint`. A recorded way in that one person alone was seen to take from a capital is no
/// way in: the Dungeon Finder or a summon moves a player into the dungeon from wherever they stand (Blackmaw Hold,
/// on Mount Hyjal, came out "in Darnassus" from one such entry). The capitals' own dungeons have many people each.
/// A recording must fall inside the documented entrance zone (or a known client zone without a table entry).
/// For caves with no zone map, place the continent recording on that zone's map.
/// Inside the capitals the most-seen recorded point can lie far from the door: Orgrimmar's south gate for Ragefire
/// Chasm (86 entries against 57 + 14 in the Cleft of Shadow), Ironforge 15.1,86.0 for the Hall of Thanes (166 against
/// 80 below the city), where players stood when the game moved them in (#3562, #2447). There a recorded point within
/// TABLE_YARDS of the table entry's door wins, the most-seen of them; elsewhere the most-seen point anywhere does.
/// A table entry read from the recordings themselves (source kind "recording": where players' walks end before the
/// loading screen) wins over every recorded `enter` point: that point is the last one the Recorder noted outside, which
/// can lie far from the way in (Blackmaw Hold's, 37.6,38.7, is 530 yd from the end of the cave players walk into, #4032;
/// Krol'dok Stronghold's 220 yd south of its cave).
fn choose_entrance_point(name: &str, recorded: &V, table: &V, guides: &[GuideGoto], corpse: Option<&super::client::Corpse>, zones: &V, frames: &V, prefer: &[f64]) -> V {
	if table.truthy() && table.get("map").truthy() && table.get("source").get("kind").as_str() == Some("recording") {
		return entrance_v(table.get("map").num(), round1(table.get("x").num()), round1(table.get("y").num()), false, false);
	}
	let items: Vec<V> = recorded.items().into_iter().filter(|r| num0(&r.get("n")) >= 2.0 || !CAPITAL_MAPS.contains(&r.get("map").num())).collect();
	let most_seen = |a: &&V, b: &&V| ord(num0(&b.get("n")) - num0(&a.get("n")));
	let door_map = table.get("map").num();
	let tf = frames.get(&door_map.to_string());
	let near_door = |r: &&V| {
		CAPITAL_MAPS.contains(&door_map) && tf.truthy() && r.get("map").num() == door_map && {
			let (w, h) = (tf.get("left").num() - tf.get("right").num(), tf.get("top").num() - tf.get("bottom").num());
			((r.get("x").num() - table.get("x").num()) / 100.0 * w).hypot((r.get("y").num() - table.get("y").num()) / 100.0 * h) <= TABLE_YARDS
		}
	};
	let rec = items.iter().filter(near_door).min_by(most_seen).or_else(|| items.iter().min_by(most_seen));
	if let Some(r) = rec {
		if r.get("map").truthy() {
			let era = r.get("f").as_str() == Some("e");
			let (map, x, y) = (r.get("map").num(), r.get("x").num(), r.get("y").num());
			let entrance_map = table.get("map").num();
			let expected = if entrance_map > 0.0 { std::slice::from_ref(&entrance_map) } else { prefer };
			if let Some((zm, zx, zy)) = recorded_point(frames, map, x, y, expected) {
				return entrance_v(zm, zx, zy, era, false);
			}
		}
	}
	if table.truthy() && table.get("map").truthy() {
		return entrance_v(table.get("map").num(), round1(table.get("x").num()), round1(table.get("y").num()), false, false);
	}
	let n = norm_s(name);
	let zone_id = |zname: &str| -> Option<f64> {
		let nz = norm_s(zname);
		zones.values().into_iter().find(|z| norm(&z.get("name")) == nz).map(|z| z.get("id").num())
	};
	let g = guides
		.iter()
		.find(|c| n.len() >= 5 && norm_s(&c.label).contains(&n) && (c.map.is_some_and(|m| m != 0.0) || c.zone.as_deref().is_some_and(|z| !z.is_empty() && zone_id(z).is_some_and(|x| x != 0.0))));
	if let Some(g) = g {
		let map = match g.map.filter(|m| *m != 0.0) {
			Some(m) => V::Num(m),
			None => g.zone.as_deref().and_then(zone_id).map(V::Num).unwrap_or(V::Null),
		};
		let o = Obj::new();
		o.set("map", map);
		o.set("x", round1(g.x));
		o.set("y", round1(g.y));
		o.set("f", V::Null);
		return V::Obj(o);
	}
	let Some(corpse) = corpse else { return V::Null };
	match zone_point(frames, corpse.c, corpse.x, corpse.y, prefer) {
		Some((map, x, y)) => entrance_v(map, x, y, false, true),
		None => V::Null,
	}
}

fn edit_within(a: &[u16], b: &[u16], max: usize) -> bool {
	if a.len().abs_diff(b.len()) > max {
		return false;
	}
	let mut prev: Vec<usize> = (0..=b.len()).collect();
	for i in 1..=a.len() {
		let mut cur = vec![i; b.len() + 1];
		let mut low = i;
		for j in 1..=b.len() {
			cur[j] = (prev[j] + 1).min(cur[j - 1] + 1).min(prev[j - 1] + usize::from(a[i - 1] != b[j - 1]));
			low = low.min(cur[j]);
		}
		if low > max {
			return false;
		}
		prev = cur;
	}
	prev[b.len()] <= max
}

pub struct Ctx<'a> {
	pub npcs: &'a V,
	pub items: &'a V,
	pub objects: &'a V,
	pub zones: &'a V,
	pub frames: &'a V,
	pub recorded: &'a V,
	pub entrance_table: &'a V,
	pub curated: &'a [GuideGoto],
	pub client: &'a ClientFacts,
	pub web: Option<&'a V>,
}

pub struct Built {
	/// key -> Instance (insertion order).
	pub instances: Vec<(String, V)>,
	pub boss_instance: Vec<(f64, String)>,
	pub npc_instance: Vec<(f64, String)>,
}

/// (item, chance|null, common)
type LootRow = (f64, Option<f64>, bool);

fn journal_item(client: Option<&ClientItem>, item: &V) -> bool {
	if item.get("questItem").truthy() {
		return false;
	}
	match client.and_then(|c| c.class_id) {
		Some(1.0 | 9.0) => true, // Bags and recipes.
		Some(2.0 | 4.0) => client.is_some_and(|c| c.inventory_type != Some(0.0) && c.quality.is_none_or(|q| q >= 1.0)),
		Some(15.0) => client.is_some_and(|c| c.subclass_id == Some(5.0) || (c.subclass_id == Some(2.0) && c.learn.is_some())), // Mounts and pets.
		None => {
			let name = item.get("name");
			matches!(name.as_str().and_then(|s| s.split_once(": ")).map(|(kind, _)| kind), Some("Recipe" | "Pattern" | "Plans" | "Schematic" | "Formula" | "Design" | "Technique"))
		}
		_ => false,
	}
}

fn chance_of(d: &V) -> f64 {
	math_round((d.get("count").num() / d.get("outof").num()) * 10000.0) / 100.0
}

fn spawnless(n: &V) -> bool {
	!n.get("spawns").values().iter().any(|s| s.truthy() && !s.get("pts").items().is_empty())
}

/// instances.js `buildInstances(facts, ctx)`.
pub fn build_instances(facts: &InstanceFacts, ctx: &Ctx) -> Built {
	let npcs_in = ctx.npcs;
	let items_in = ctx.items;
	let lfg = &facts.lfg_names;
	let empty = V::obj();
	let wh_npc = ctx.web.map(|w| w.get("npc")).filter(V::is_obj).unwrap_or_else(|| empty.clone());
	let wh_object = ctx.web.map(|w| w.get("object")).filter(V::is_obj).unwrap_or_else(|| empty.clone());

	let mut by_name: FxHashMap<String, Vec<f64>> = FxHashMap::default();
	let mut by_name_order: Vec<String> = Vec::new();
	let npc_entries = oentries(npcs_in);
	for (id, n) in &npc_entries {
		let k = norm(&n.get("name"));
		if !k.is_empty() {
			let e = by_name.entry(k.clone()).or_default();
			if e.is_empty() {
				by_name_order.push(k);
			}
			e.push(str_to_num(id));
		}
	}
	let npc_of = |id: f64| npcs_in.get(&key(id));
	// Object.keys(byName): index-like keys first, ascending.
	let (mut idx, rest): (Vec<String>, Vec<String>) = by_name_order.into_iter().partition(|k| super::util::index_key(k));
	idx.sort_by_key(|k| k.parse::<u64>().unwrap_or(0));
	idx.extend(rest);
	let by_name_order = idx;
	let spawnless_names: Vec<String> = by_name_order.iter().filter(|k| by_name[*k].iter().any(|&id| spawnless(&npc_of(id)))).cloned().collect();
	let mut wh_common: FxHashSet<(String, String)> = FxHashSet::default();
	let wh_npc_entries = oentries(&wh_npc);
	let wh_object_entries = oentries(&wh_object);
	for (kind, entries) in [("n", &wh_npc_entries), ("o", &wh_object_entries)] {
		for (source, w) in entries {
			for d in w.get("drops").items() {
				if d.get("common").truthy() {
					wh_common.insert((format!("{kind}{source}"), kstr(&d.get("item"))));
				}
			}
		}
	}
	let quality = |id: f64| ctx.client.items.get(&(id as i64)).and_then(|c| c.quality).unwrap_or(0.0);
	let mut journal_loot_of: FxHashMap<String, Vec<LootRow>> = FxHashMap::default();
	let mut add_journal = |source: String, item: f64, it: &V, chance: Option<f64>| {
		let id = item as i64;
		let client_item = ctx.client.items.get(&id).filter(|c| c.class_id.is_some()).or_else(|| ctx.client.item_only.get(&id));
		if item > 0.0 && item.is_finite() && item.fract() == 0.0 && journal_item(client_item, it) {
			journal_loot_of.entry(source).or_default().push((item, chance, false));
		}
	};
	let mut loot_of: FxHashMap<String, Vec<LootRow>> = FxHashMap::default();
	let item_entries = oentries(items_in);
	for (id, it) in &item_entries {
		for (npc, chance) in oentries(&it.get("drops").get("npc")) {
			let c = if matches!(chance, V::Null) { None } else { Some(chance.num()) };
			let source = format!("n{npc}");
			let common = wh_common.contains(&(source.clone(), id.to_string()));
			if !common && c.is_none_or(|c| c > 0.0) {
				add_journal(source, str_to_num(id), it, c);
			}
			if let Some(c) = c {
				if !(c >= MIN_LOOT) {
					continue;
				}
			}
			loot_of.entry(npc.to_string()).or_default().push((str_to_num(id), c, common));
		}
	}
	for (npc, w) in &wh_npc_entries {
		for d in w.get("drops").items() {
			let c = chance_of(&d);
			let common = d.get("common").truthy();
			let item = d.get("item").num();
			if !common && d.get("count").num() > 0.0 && c.is_finite() {
				add_journal(format!("n{npc}"), item, &items_in.get(&key(item)), Some(c));
			}
			if !common || c >= MIN_LOOT {
				loot_of.entry(npc.to_string()).or_default().push((item, Some(c), common));
			}
		}
	}
	let mut droppers: FxHashMap<String, BTreeSet<i64>> = FxHashMap::default();
	for (id, it) in &item_entries {
		for npc in it.get("drops").get("npc").keys() {
			droppers.entry(id.to_string()).or_default().insert(str_to_num(&npc) as i64);
		}
	}
	for (npc, w) in &wh_npc_entries {
		for d in w.get("drops").items() {
			if !d.get("common").truthy() {
				droppers.entry(kstr(&d.get("item"))).or_default().insert(str_to_num(npc) as i64);
			}
		}
	}
	let boss_items = |rows: &[LootRow]| -> Vec<f64> {
		let mut loot: Vec<(f64, Option<f64>, bool)> = Vec::new();
		let mut ix: FxHashMap<u64, usize> = FxHashMap::default();
		for &(item, c, common) in rows {
			match ix.get(&item.to_bits()) {
				None => {
					ix.insert(item.to_bits(), loot.len());
					loot.push((item, c, common));
				}
				Some(&i) => {
					let l = &mut loot[i];
					if let Some(c) = c {
						// `!(l.c >= c)`: null compares as 0.
						if !(l.1.unwrap_or(0.0) >= c) {
							l.1 = Some(c);
						}
					}
					if !common {
						l.2 = false;
					}
				}
			}
		}
		loot.sort_by(|a, b| {
			let d = (a.2 as i32 - b.2 as i32) as f64;
			let d = if d != 0.0 { d } else { b.1.unwrap_or(-1.0) - a.1.unwrap_or(-1.0) };
			ord(if d != 0.0 { d } else { a.0 - b.0 })
		});
		loot.into_iter().take(BOSS_LOOT_CAP).map(|l| l.0).collect()
	};
	let objects_in = ctx.objects;
	let obj_key = |id: &str| -> String {
		let o = objects_in.get(id).get("name");
		let w = wh_object.get(id).get("name");
		let name = if o.truthy() {
			o
		} else if w.truthy() {
			w
		} else {
			V::str(id)
		};
		format!("o{}", norm(&name))
	};
	let mut obj_loot_of: FxHashMap<String, Vec<LootRow>> = FxHashMap::default();
	let mut yielders: FxHashMap<String, FxHashSet<String>> = FxHashMap::default();
	for (id, it) in &item_entries {
		for npc in it.get("drops").get("npc").keys() {
			yielders.entry(id.to_string()).or_default().insert(format!("n{npc}"));
		}
		for (obj, chance) in oentries(&it.get("drops").get("object")) {
			yielders.entry(id.to_string()).or_default().insert(obj_key(&obj));
			let c = if matches!(chance, V::Null) { None } else { Some(chance.num()) };
			let source = format!("o{obj}");
			if c.is_none_or(|c| c > 0.0) && !wh_common.contains(&(source.clone(), id.to_string())) {
				add_journal(source, str_to_num(id), it, c);
			}
			if c.is_none_or(|c| c >= MIN_LOOT) {
				obj_loot_of.entry(obj.to_string()).or_default().push((str_to_num(id), c, false));
			}
		}
	}
	for (npc, w) in &wh_npc_entries {
		for d in w.get("drops").items() {
			if !d.get("common").truthy() {
				yielders.entry(kstr(&d.get("item"))).or_default().insert(format!("n{npc}"));
			}
		}
	}
	for (obj, w) in &wh_object_entries {
		for d in w.get("drops").items() {
			let c = chance_of(&d);
			let item = d.get("item").num();
			let common = d.get("common").truthy();
			if !common {
				yielders.entry(kstr(&d.get("item"))).or_default().insert(obj_key(obj));
				if d.get("count").num() > 0.0 && c.is_finite() {
					add_journal(format!("o{obj}"), item, &items_in.get(&key(item)), Some(c));
				}
			}
			if c >= MIN_LOOT {
				obj_loot_of.entry(obj.to_string()).or_default().push((item, Some(c), common));
			}
		}
	}
	let mut map_of_area: FxHashMap<i64, f64> = FxHashMap::default();
	for m in &facts.maps {
		for &a in &m.inner {
			map_of_area.entry(a as i64).or_insert(m.id);
		}
	}
	// whMaps(w): the instance maps of the web facts' `location` areas, in first-seen order.
	let wh_maps = |w: &V| -> Vec<f64> {
		let mut out: Vec<f64> = Vec::new();
		for a in w.get("location").items() {
			if let Some(&m) = map_of_area.get(&(a.num() as i64)) {
				if m != 0.0 && !out.contains(&m) {
					out.push(m);
				}
			}
		}
		out
	};
	let id_union = |a: &V, b: &V| -> Vec<f64> {
		let mut s: BTreeSet<i64> = BTreeSet::new();
		let mut odd: Vec<f64> = Vec::new();
		for k in a.keys().into_iter().chain(b.keys()) {
			let n = str_to_num(&k);
			if n.fract() == 0.0 && n.is_finite() {
				s.insert(n as i64);
			} else if !odd.iter().any(|x| x.to_bits() == n.to_bits()) {
				odd.push(n);
			}
		}
		let mut out: Vec<f64> = s.into_iter().map(|x| x as f64).collect();
		out.extend(odd);
		out.sort_by(|a, b| by_num(*a, *b));
		out
	};
	let npc_ids = id_union(npcs_in, &wh_npc);
	let object_ids = id_union(objects_in, &wh_object);
	let npc_name = |id: f64| -> Option<String> {
		let a = npc_of(id).get("name");
		if a.truthy() {
			return Some(a.to_js_string());
		}
		let b = wh_npc.get(&key(id)).get("name");
		b.truthy().then(|| b.to_js_string())
	};
	let obj_name = |id: f64| -> Option<String> {
		let a = objects_in.get(&key(id)).get("name");
		if a.truthy() {
			return Some(a.to_js_string());
		}
		let b = wh_object.get(&key(id)).get("name");
		b.truthy().then(|| b.to_js_string())
	};
	let npc_level = |id: f64| -> f64 {
		let n = npc_of(id);
		let lv = if n.truthy() {
			let m = n.get("levelMax");
			if m.truthy() {
				m
			} else {
				n.get("level")
			}
		} else {
			V::Undef
		};
		let a = num0(&lv);
		if a != 0.0 {
			return a;
		}
		let w = wh_npc.get(&key(id));
		let l = if w.truthy() && w.get("level").truthy() { w.get("level").at(1) } else { V::Undef };
		num0(&l)
	};
	// Where each NPC and object is placed (placedIn's maps), and the ones that can be a boss.
	let places = |rec: &V, w: &V| -> Vec<f64> {
		let mut maps: Vec<f64> = rec.get("instances").items().iter().map(V::num).collect();
		maps.extend(wh_maps(w));
		maps
	};
	let npc_places: FxHashMap<u64, Vec<f64>> = npc_ids.iter().map(|&id| (id.to_bits(), places(&npc_of(id), &wh_npc.get(&key(id))))).collect();
	let placed_npc = |id: f64, map: f64| npc_places.get(&id.to_bits()).is_some_and(|m| m.contains(&map));
	let npc_cands: Vec<f64> =
		npc_ids.iter().copied().filter(|id| npc_places.get(&id.to_bits()).is_some_and(|m| !m.is_empty())).filter(|&id| npc_name(id).is_some_and(|n| !JUNK_NPC.is_match(&n))).collect();
	let obj_cands: Vec<(f64, Vec<f64>)> = object_ids
		.iter()
		.filter_map(|&id| {
			let name = obj_name(id)?;
			let o = objects_in.get(&key(id));
			if JUNK_NPC.is_match(&name) || o.get("roles").items().iter().any(|r| r.as_str() != Some("chest")) {
				return None;
			}
			let maps = places(&o, &wh_object.get(&key(id)));
			(!maps.is_empty()).then_some((id, maps))
		})
		.collect();
	let mut instances: Vec<(String, V)> = Vec::new();
	let mut boss_instance: Vec<(f64, String)> = Vec::new();
	let mut boss_has: FxHashSet<u64> = FxHashSet::default();
	let empty_obj = V::obj();
	for m in &facts.maps {
		if m.name.is_empty() || SKIP_MAP.is_match(&m.name) {
			continue;
		}
		let enc = facts.encounters.get(&(m.id as i64)).cloned().unwrap_or_default();
		if !lfg.contains(&norm_s(&m.name)) && !(m.id < ORIGINAL_MAPS && !enc.is_empty()) {
			continue;
		}
		let mut k = slug(&m.name);
		if instances.iter().any(|(x, _)| *x == k) {
			k = format!("{k}-{}", key(m.id));
		}
		let rec = ctx.recorded.get(&key(m.id));
		let rec = if rec.truthy() { rec } else { empty_obj.clone() };
		let rec_enc = rec.get("encounters");
		let level = facts.rec_min.get(&(m.id as i64)).copied().filter(|l| *l != 0.0);
		let forever = facts.era.as_ref().map(|e| !e.contains(&(m.id as i64))).unwrap_or(false);
		let pick = |name: &str| -> Option<f64> {
			let n = norm_s(name);
			let ids: Vec<f64> = by_name.get(&n).cloned().unwrap_or_default();
			let mut inside: Vec<f64> = ids.iter().copied().filter(|&id| placed_npc(id, m.id)).collect();
			if !inside.is_empty() {
				inside.sort_by(|a, b| by_num(*a, *b));
				return Some(inside[0]);
			}
			let elite = |id: f64| num0(&npc_of(id).get("rank")) >= 1.0;
			let d = |id: f64| -> f64 {
				let lv = num0(&npc_of(id).get("level"));
				match level {
					Some(l) if lv != 0.0 => (lv - l).abs(),
					_ => 0.0,
				}
			};
			let era = |id: f64| npc_of(id).get("source").items().iter().any(|s| s.as_str() == Some("pfquest"));
			let score = |id: f64| -> f64 { (if forever && era(id) { 4.0 } else { 0.0 }) + (if spawnless(&npc_of(id)) { 0.0 } else { 2.0 }) + (if elite(id) { 0.0 } else { 1.0 }) };
			if !ids.is_empty() {
				let mut s = ids.clone();
				s.sort_by(|a, b| {
					let x = score(*a) - score(*b);
					let x = if x != 0.0 { x } else { d(*a) - d(*b) };
					ord(if x != 0.0 { x } else { a - b })
				});
				return Some(s[0]);
			}
			if n.len() < 6 {
				return None;
			}
			let nu: Vec<u16> = n.encode_utf16().collect();
			let mut hits: Vec<f64> = Vec::new();
			for kname in &spawnless_names {
				if kname.starts_with(&n) || edit_within(&kname.encode_utf16().collect::<Vec<u16>>(), &nu, 2) {
					for &id in &by_name[kname] {
						if spawnless(&npc_of(id)) && !hits.contains(&id) {
							hits.push(id);
						}
					}
				}
			}
			if hits.len() == 1 {
				return Some(hits[0]);
			}
			let placed: Vec<f64> = hits.into_iter().filter(|&id| placed_npc(id, m.id)).collect();
			(placed.len() == 1).then(|| placed[0])
		};
		struct Boss {
			name: String,
			npcs: Vec<f64>,
			object: Option<f64>,
			items: Vec<f64>,
			role: Option<&'static str>,
			encounter: Option<f64>,
		}
		let mut bosses: Vec<Boss> = Vec::new();
		let objects_inside: Vec<f64> = obj_cands.iter().filter(|(_, maps)| maps.contains(&m.id)).map(|(id, _)| *id).collect();
		for e in &enc {
			let rec_npcs: Vec<f64> = rec_enc.get(&key(e.id)).get("npcs").items().iter().map(V::num).filter(|&id| npc_of(id).truthy()).collect();
			let mut npcs = rec_npcs;
			if npcs.is_empty() {
				if let Some(one) = pick(&e.name) {
					npcs = vec![one];
				} else {
					static SPLIT: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"\s+and\s+|\s*&\s*").unwrap());
					let parts: Vec<&str> = SPLIT.split(&e.name).filter(|p| !p.trim().is_empty()).collect();
					if parts.len() > 1 {
						npcs = parts.iter().filter_map(|p| pick(p)).filter(|x| *x != 0.0).collect();
					}
				}
			}
			let mut uniq: Vec<f64> = Vec::new();
			for id in npcs {
				if !uniq.contains(&id) {
					uniq.push(id);
				}
			}
			let npcs = uniq;
			let en = norm_s(&e.name);
			let object = if !npcs.is_empty() || en.len() < 5 {
				None
			} else {
				objects_inside.iter().copied().find(|&id| norm_s(&obj_name(id).unwrap_or_default()).ends_with(&en) && obj_loot_of.get(&key(id)).is_some_and(|l| !l.is_empty()))
			};
			let mut rows: Vec<LootRow> = npcs.iter().flat_map(|id| loot_of.get(&key(*id)).cloned().unwrap_or_default()).collect();
			if let Some(o) = object {
				rows.extend(obj_loot_of.get(&key(o)).cloned().unwrap_or_default());
			}
			let items = boss_items(&rows);
			for &id in &npcs {
				if boss_has.insert(id.to_bits()) {
					boss_instance.push((id, k.clone()));
				}
			}
			bosses.push(Boss { name: e.name.clone(), npcs, object, items, role: None, encounter: Some(e.id) });
		}
		let taken: FxHashSet<u64> = bosses.iter().flat_map(|b| b.npcs.iter().map(|x| x.to_bits())).collect();
		let mut extra: Vec<(f64, &'static str)> = Vec::new();
		for &nid in &npc_cands {
			if taken.contains(&nid.to_bits()) || !placed_npc(nid, m.id) {
				continue;
			}
			let n = npc_of(nid);
			let w = wh_npc.get(&key(nid));
			let rank = num0(&n.get("rank"));
			let wc = w.get("classification");
			let wc = wc.as_str().unwrap_or("");
			let rare = rank == 2.0 || rank == 4.0 || (w.truthy() && (wc == "rare" || wc == "rareelite"));
			let ranked = rare || rank == 3.0 || (w.truthy() && (wc == "boss" || w.get("boss").truthy()));
			let own = loot_of
				.get(&key(nid))
				.is_some_and(|rows| rows.iter().any(|&(item, c, _)| c.is_some_and(|c| c >= OWN_LOOT) && quality(item) >= 2.0 && droppers.get(&key(item)).is_some_and(|s| s.len() == 1)));
			if !ranked && !own {
				continue;
			}
			let placed = n.truthy() && (!n.get("instances").items().is_empty() || !spawnless(&n));
			extra.push((
				nid,
				if rare {
					"rare"
				} else if placed {
					"optional"
				} else {
					"event"
				},
			));
		}
		extra.sort_by(|a, b| {
			let d = npc_level(a.0) - npc_level(b.0);
			ord(if d != 0.0 { d } else { a.0 - b.0 })
		});
		for (id, role) in extra {
			bosses.push(Boss {
				name: npc_name(id).unwrap_or_default(),
				npcs: vec![id],
				object: None,
				items: boss_items(&loot_of.get(&key(id)).cloned().unwrap_or_default()),
				role: Some(role),
				encounter: None,
			});
			if boss_has.insert(id.to_bits()) {
				boss_instance.push((id, k.clone()));
			}
		}
		let mut chests: FxHashSet<String> = bosses.iter().filter_map(|b| b.object.map(|o| obj_key(&key(o)))).collect();
		for &id in &objects_inside {
			let ok = obj_key(&key(id));
			if chests.contains(&ok) {
				continue;
			}
			let rows = obj_loot_of.get(&key(id)).cloned().unwrap_or_default();
			let own = rows.iter().any(|&(item, c, _)| c.is_none_or(|c| c >= OWN_LOOT) && quality(item) >= 2.0 && yielders.get(&key(item)).is_some_and(|s| s.len() == 1));
			let distinct: FxHashSet<u64> = rows.iter().map(|r| r.0.to_bits()).collect();
			if !own || distinct.len() < 2 {
				continue;
			}
			chests.insert(ok);
			bosses.push(Boss { name: obj_name(id).unwrap_or_default(), npcs: Vec::new(), object: Some(id), items: boss_items(&rows), role: Some("optional"), encounter: None });
		}
		let boss_levels: Vec<f64> = bosses.iter().flat_map(|b| b.npcs.iter().map(|&id| npc_level(id))).filter(|l| *l > 0.0).collect();
		let entry = facts.entry.get(&(m.id as i64)).copied().filter(|e| *e != 0.0);
		let min = match (level, entry) {
			(Some(l), Some(e)) => Some(l.max(e)),
			(l, _) => l,
		};
		let mut max = if boss_levels.is_empty() { None } else { Some(MAX_LEVEL.min(boss_levels.iter().copied().fold(f64::NEG_INFINITY, f64::max))) };
		if let (Some(x), Some(n)) = (max, min) {
			if x < n {
				max = Some(n);
			}
		}
		let levels = if min.is_some() || entry.is_some() || max.is_some() { V::from(vec![super::util::opt(entry), super::util::opt(min.or(max)), super::util::opt(max.or(min))]) } else { V::Null };
		let prefer: Vec<f64> = ctx.zones.values().into_iter().filter(|z| z.get("areaId").truthy() && m.zones.contains(&z.get("areaId").num())).map(|z| z.get("id").num()).collect();
		let entrance = choose_entrance(&m.name, &rec.get("entrances"), &ctx.entrance_table.get(&k), ctx.curated, m.corpse.as_ref(), ctx.zones, ctx.frames, &prefer);
		let inst = Obj::new();
		inst.set("key", k.as_str());
		inst.set("name", m.name.as_str());
		inst.set("kind", if m.raid { "raid" } else { "dungeon" });
		inst.set("forever", forever);
		inst.set("areaId", super::util::opt(m.area));
		inst.set("map", m.id);
		inst.set("entrance", entrance);
		inst.set("levels", levels);
		let boss_sources: FxHashSet<_> = bosses.iter().flat_map(|b| b.npcs.iter().map(|&id| format!("n{}", key(id))).chain(b.object.map(|id| obj_key(&key(id))))).collect();
		let bv: Vec<V> = bosses
			.iter()
			.map(|b| {
				let o = Obj::new();
				o.set("name", b.name.as_str());
				o.set("npc", b.npcs.first().map(|&x| V::Num(x)).unwrap_or(V::Null));
				o.set("items", super::util::nums(&b.items));
				let npc_keys: Vec<_> = b.npcs.iter().map(|&id| format!("n{}", key(id))).collect();
				let chest = b.object.map(|o| obj_key(&key(o)));
				let chest_ids = objects_inside.iter().filter(|&&id| chest.as_ref().is_some_and(|c| *c == obj_key(&key(id))));
				let rows: Vec<_> = npc_keys
					.iter()
					.cloned()
					.chain(chest_ids.map(|&id| format!("o{}", key(id))))
					.filter_map(|k| journal_loot_of.get(&k))
					.flatten()
					.copied()
					// shortcut: a shared drop looks unique if no release source lists another dropper or marks it common.
					.filter(|&(item, _, _)| yielders.get(&key(item)).is_some_and(|s| s.is_subset(&boss_sources)))
					.collect();
				let loot = boss_items(&rows);
				if !loot.is_empty() {
					o.set("loot", super::util::nums(&loot));
				}
				if let Some(ob) = b.object.filter(|x| *x != 0.0) {
					o.set("object", ob);
				}
				if let Some(r) = b.role {
					o.set("role", r);
				}
				if let Some(e) = b.encounter.filter(|x| *x != 0.0) {
					o.set("encounter", e);
				}
				V::Obj(o)
			})
			.collect();
		inst.set("bosses", V::from(bv));
		instances.push((k, V::Obj(inst)));
	}
	let mut key_of_map: FxHashMap<u64, String> = FxHashMap::default();
	for (k, inst) in &instances {
		key_of_map.insert(inst.get("map").num().to_bits(), k.clone());
	}
	let mut npc_instance = boss_instance.clone();
	let mut has: FxHashSet<u64> = boss_has.clone();
	for &id in &npc_ids {
		if has.contains(&id.to_bits()) {
			continue;
		}
		let mut maps: Vec<f64> = npc_of(id).get("instances").items().iter().map(V::num).collect();
		maps.extend(wh_maps(&wh_npc.get(&key(id))));
		if let Some(k) = maps.iter().find_map(|x| key_of_map.get(&x.to_bits())) {
			has.insert(id.to_bits());
			npc_instance.push((id, k.clone()));
		}
	}
	Built { instances, boss_instance, npc_instance }
}

/// instances.js `loadEntranceTable()`: entrances.json -> { key: entry }.
pub fn load_entrance_table(text: &str) -> Result<V, String> {
	let raw = forge_guide::js::parse_json(text)?;
	let out = Obj::new();
	for e in raw.get("entrances").items() {
		out.set(&kstr(&e.get("key")), e.clone());
	}
	Ok(V::Obj(out))
}

#[cfg(test)]
mod tests {
	use super::*;
	use forge_guide::js::parse_json;

	// #3348: Blackrock Mountain has a door on each side, open to both factions; the table's other door rides along as
	// entrance.doors whichever point wins (the arrow takes the nearer one in the game).
	#[test]
	fn a_table_entry_s_other_doors_ride_along_as_entrance_doors_3348() {
		let brd = parse_json(r#"{ "key": "blackrock-depths", "map": 1427, "x": 34.8, "y": 85.3, "doors": [{ "map": 1428, "x": 29.41, "y": 38.3, "note": "Burning Steppes" }] }"#).unwrap();
		let none = V::Null;
		let e = choose_entrance("Blackrock Depths", &none, &brd, &[], None, &none, &none, &[]);
		assert_eq!(e.get("doors").len(), 1);
		let d = e.get("doors").at(0);
		assert_eq!((d.get("map").num(), d.get("x").num(), d.get("y").num()), (1428.0, 29.4, 38.3));
		assert!(!d.get("note").truthy(), "only the point rides along");
		let recorded = parse_json(r#"[{ "map": 1427, "x": 34.9, "y": 85.0, "n": 19 }]"#).unwrap();
		let rec = choose_entrance("Blackrock Depths", &recorded, &brd, &[], None, &none, &none, &[]);
		assert_eq!(rec.get("x").num(), 34.9, "the recording wins");
		assert_eq!(rec.get("doors").at(0).get("map").num(), 1428.0, "and keeps the other door");
		let one = parse_json(r#"{ "key": "deadmines", "map": 1436, "x": 42.5, "y": 71.7 }"#).unwrap();
		assert!(!choose_entrance("Deadmines", &none, &one, &[], None, &none, &none, &[]).get("doors").truthy(), "one way in: no doors");
	}

	#[test]
	fn a_table_entry_s_alliance_way_in_rides_along_as_entrance_a_whichever_point_wins_706() {
		let dalaran = parse_json(r#"{ "key": "city-of-dalaran", "map": 1416, "x": 8.5, "y": 59.2, "A": { "map": 1416, "x": 14.68, "y": 62.99 } }"#).unwrap();
		let none = V::Null;
		let e = choose_entrance("City of Dalaran", &none, &dalaran, &[], None, &none, &none, &[]);
		assert_eq!(e.get("A").get("map").num(), 1416.0);
		assert_eq!((e.get("A").get("x").num(), e.get("A").get("y").num()), (14.7, 63.0));
		assert_eq!((e.get("x").num(), e.get("y").num()), (8.5, 59.2));
		let recorded = parse_json(r#"[{ "map": 1416, "x": 8.6, "y": 59.3, "n": 1 }]"#).unwrap();
		let rec = choose_entrance("City of Dalaran", &recorded, &dalaran, &[], None, &none, &none, &[]);
		assert_eq!(rec.get("x").num(), 8.6, "the recording wins");
		assert_eq!(rec.get("A").get("x").num(), 14.7, "and keeps the Alliance way in");
		let one = parse_json(r#"{ "key": "deadmines", "map": 1436, "x": 42.5, "y": 71.7 }"#).unwrap();
		assert!(!choose_entrance("Deadmines", &none, &one, &[], None, &none, &none, &[]).get("A").truthy(), "one way in: no A");
	}

	// WorldFloor (the world gate's Wetlands door walks): the Excavation Site's door lies in the hillside 100 yd over
	// Thelgen Rock, and a walk to it without a height ends in the cave. The table's z rides along when the chosen point
	// lies within 30 yd of the entry's (a recording's too), never farther or on another map.
	#[test]
	fn a_table_entry_s_door_floor_rides_along_as_entrance_z_within_30_yd_of_its_point() {
		let frames = parse_json(r#"{ "1437": { "c": 0, "left": -389.583, "right": -4525, "top": -2147.917, "bottom": -4904.167 } }"#).unwrap();
		let door = parse_json(r#"{ "key": "excavation-site-wetlands", "map": 1437, "x": 50.7, "y": 61.1, "z": 140 }"#).unwrap();
		let none = V::Null;
		let e = choose_entrance("Excavation Site: Wetlands", &none, &door, &[], None, &none, &frames, &[]);
		assert_eq!((e.get("x").num(), e.get("y").num(), e.get("z").num()), (50.7, 61.1, 140.0));
		let near = parse_json(r#"[{ "map": 1437, "x": 50.72, "y": 61.12, "n": 119 }]"#).unwrap();
		assert_eq!(choose_entrance("Excavation Site: Wetlands", &near, &door, &[], None, &none, &frames, &[]).get("z").num(), 140.0, "a recording beside it");
		let far = parse_json(r#"[{ "map": 1437, "x": 47.8, "y": 56.2, "n": 3 }]"#).unwrap();
		assert!(!choose_entrance("Excavation Site: Wetlands", &far, &door, &[], None, &none, &frames, &[]).get("z").is_num(), "185 yd off: no height");
		let flat = parse_json(r#"{ "key": "deadmines", "map": 1436, "x": 42.5, "y": 71.7 }"#).unwrap();
		assert!(!choose_entrance("Deadmines", &none, &flat, &[], None, &none, &frames, &[]).get("z").is_num(), "no z in the table: none");
	}

	#[test]
	fn one_person_seen_entering_from_a_capital_is_no_way_in_a_capital_s_own_dungeon_keeps_its_door() {
		let none = V::Null;
		// Blackmaw Hold (Mount Hyjal): its only recorded entry was from Darnassus (a Dungeon Finder or summon move).
		let blackmaw = parse_json(r#"[{ "map": 1457, "x": 38.77, "y": 50.06, "n": 1 }]"#).unwrap();
		assert!(!choose_entrance("Blackmaw Hold", &blackmaw, &none, &[], None, &none, &none, &[]).truthy(), "no way in from one capital entry");
		// Ragefire Chasm: many people walked in from Orgrimmar.
		let rfc = parse_json(r#"[{ "map": 1454, "x": 52.3, "y": 49.6, "n": 40 }, { "map": 1411, "x": 50.0, "y": 50.0, "n": 1 }]"#).unwrap();
		assert_eq!(choose_entrance("Ragefire Chasm", &rfc, &none, &[], None, &none, &none, &[]).get("map").num(), 1454.0);
		// A single entry outside the capitals still places a dungeon no other source does.
		let field = parse_json(r#"[{ "map": 1440, "x": 14.1, "y": 13.9, "n": 1 }]"#).unwrap();
		assert_eq!(choose_entrance("Blackfathom Deeps", &field, &none, &[], None, &none, &none, &[]).get("map").num(), 1440.0);
	}

	// #3562, #2447: inside a capital the most-seen recorded point can be far from the door; the most-seen point within
	// 60 yd of the table's door wins there, and the most-seen point anywhere elsewhere.
	#[test]
	fn inside_a_capital_the_recorded_point_at_the_table_s_door_beats_a_bigger_one_elsewhere_in_the_city() {
		let none = V::Null;
		let frames = parse_json(
			r#"{ "1454": { "c": 1, "left": -3680.601, "right": -5083.206, "top": 2273.877, "bottom": 1338.461 },
			     "1455": { "c": 0, "left": -713.591, "right": -1504.216, "top": -4569.241, "bottom": -5096.846 },
			     "1437": { "c": 0, "left": -389.583, "right": -4525, "top": -2147.917, "bottom": -4904.167 } }"#,
		)
		.unwrap();
		let xy = |e: &V| (e.get("map").num(), e.get("x").num(), e.get("y").num());
		let rfc = parse_json(r#"{ "key": "ragefire-chasm", "map": 1454, "x": 52.6, "y": 49 }"#).unwrap();
		let rec = parse_json(r#"[{ "map": 1454, "x": 49.35, "y": 95.11, "n": 86 }, { "map": 1454, "x": 52.01, "y": 49.46, "n": 57 }, { "map": 1454, "x": 52.13, "y": 49.42, "n": 14 }]"#).unwrap();
		assert_eq!(xy(&choose_entrance("Ragefire Chasm", &rec, &rfc, &[], None, &none, &frames, &[])), (1454.0, 52.0, 49.5));
		assert_eq!(xy(&choose_entrance("Ragefire Chasm", &rec, &none, &[], None, &none, &frames, &[])), (1454.0, 49.4, 95.1), "no table entry: the most-seen point");
		let thanes = parse_json(r#"{ "key": "the-hall-of-thanes", "map": 1455, "x": 28.3, "y": 47.6, "z": 399 }"#).unwrap();
		let rec = parse_json(r#"[{ "map": 1455, "x": 15.1, "y": 86.01, "n": 166 }, { "map": 1455, "x": 28.37, "y": 47.7, "n": 80 }, { "map": 1455, "x": 32.69, "y": 44.94, "n": 9 }]"#).unwrap();
		let e = choose_entrance("The Hall of Thanes", &rec, &thanes, &[], None, &none, &frames, &[]);
		assert_eq!((xy(&e), e.get("z").num()), ((1455.0, 28.4, 47.7), 399.0), "the door below the city, with the table's floor");
		let field = parse_json(r#"{ "key": "excavation-site-wetlands", "map": 1437, "x": 50.7, "y": 61.1 }"#).unwrap();
		let rec = parse_json(r#"[{ "map": 1437, "x": 40, "y": 40, "n": 9 }, { "map": 1437, "x": 50.72, "y": 61.12, "n": 3 }]"#).unwrap();
		assert_eq!(xy(&choose_entrance("x", &rec, &field, &[], None, &none, &frames, &[])), (1437.0, 40.0, 40.0), "outside the capitals: the most-seen point");
	}

	#[test]
	fn a_way_in_recorded_on_the_continent_map_is_placed_on_its_zone_map() {
		let none = V::Null;
		let frames = parse_json(
			r#"{ "1415": { "c": 0, "left": 16000, "right": -19199.9, "top": 7466.6, "bottom": -16000 },
			     "1429": { "c": 0, "left": 1535.417, "right": -1935.417, "top": -7939.583, "bottom": -10254.167 },
			     "1436": { "c": 0, "left": 3016.667, "right": -483.333, "top": -9400, "bottom": -11733.333 } }"#,
		)
		.unwrap();
		// The Deadmines: the cave in Moonbrook has no zone map, so the game gave the Eastern Kingdoms' map.
		let rec = parse_json(r#"[{ "map": 1415, "x": 41.05, "y": 79.11, "n": 168 }, { "map": 1436, "x": 44.27, "y": 64.37, "n": 1 }]"#).unwrap();
		let e = choose_entrance("Deadmines", &rec, &none, &[], None, &none, &frames, &[1436.0]);
		assert_eq!(e.get("map").num(), 1436.0, "Westfall, not the continent");
		assert!((e.get("x").num() - 41.9).abs() < 0.2 && (e.get("y").num() - 72.8).abs() < 0.2, "{},{}", e.get("x").num(), e.get("y").num());
		// A zone map's own point stays as it was.
		let zone = parse_json(r#"[{ "map": 1436, "x": 42.47, "y": 71.71, "n": 3 }]"#).unwrap();
		assert_eq!(choose_entrance("Deadmines", &zone, &none, &[], None, &none, &frames, &[1436.0]).get("x").num(), 42.5);
	}

	#[test]
	fn a_continent_recording_must_land_at_the_dungeons_known_zone() {
		let frames = parse_json(
			r#"{ "1415": { "c": 0, "left": 16000, "right": -19199.9, "top": 7466.6, "bottom": -16000 },
			     "1424": { "c": 0, "left": 1066.667, "right": -2133.333, "top": 400, "bottom": -1733.333 },
			     "1435": { "c": 0, "left": -2222.917, "right": -4516.667, "top": -9620.833, "bottom": -11150 } }"#,
		)
		.unwrap();
		let table = parse_json(r#"{ "map": 1435, "x": 69.9, "y": 53.5 }"#).unwrap();
		let choose = |rec: &str| {
			let e = choose_entrance("Sunken Temple", &parse_json(rec).unwrap(), &table, &[], None, &V::Null, &frames, &[]);
			(e.get("map").num(), e.get("x").num(), e.get("y").num())
		};
		// The busiest entry projects to Hillsbrad. Even a runner-up in the swamp is not evidence of the door.
		assert_eq!(choose(r#"[{"map":1415,"x":45.17,"y":33.14,"n":5},{"map":1435,"x":61.51,"y":49.32,"n":3}]"#), (1435.0, 69.9, 53.5));
		// A recording in the swamp still beats the table.
		assert_eq!(choose(r#"[{"map":1435,"x":61.51,"y":49.32,"n":3}]"#), (1435.0, 61.5, 49.3));
		assert_eq!(choose(r#"[{"map":1415,"x":55.778,"y":76.02984,"n":3}]"#), (1435.0, 61.5, 49.3));
		let ocean = r#"[{"map":1415,"x":1,"y":1,"n":8}]"#;
		assert_eq!(choose(ocean), (1435.0, 69.9, 53.5), "no zone contains this point");
		assert!(!choose_entrance("Sunken Temple", &parse_json(ocean).unwrap(), &V::Null, &[], None, &V::Null, &frames, &[1435.0]).truthy());
	}

	#[test]
	fn zone_recordings_must_fall_inside_the_entrance_frame_even_when_map_ids_differ() {
		let frames = parse_json(
			r#"{ "1426": { "c": 0, "left": 1802.083, "right": -3122.917, "top": -3877.083, "bottom": -7160.417 },
			     "1427": { "c": 0, "left": -322.917, "right": -2554.167, "top": -6100, "bottom": -7587.5 } }"#,
		)
		.unwrap();
		let table = parse_json(r#"{ "map": 1427, "x": 34.8, "y": 85.3 }"#).unwrap();
		let choose = |y: f64| {
			let rec = parse_json(&format!(r#"[{{"map":1426,"x":46.78,"y":{y},"n":1}}]"#)).unwrap();
			let e = choose_entrance("Blackrock Depths", &rec, &table, &[], None, &V::Null, &frames, &[]);
			(e.get("map").num(), e.get("x").num(), e.get("y").num())
		};
		assert_eq!(choose(50.13), (1427.0, 34.8, 85.3), "the reported point is north of Searing Gorge");
		assert_eq!(choose(85.0), (1426.0, 46.8, 85.0), "the two maps overlap here; keep the recording");
		frames.get("1426").as_obj().unwrap().set("c", 1.0);
		assert_eq!(choose(85.0), (1427.0, 34.8, 85.3), "overlapping coordinates on a different continent do not count");
	}

	#[test]
	fn the_curated_table_sends_the_alliance_into_the_city_of_dalaran_through_cantrips_and_crows() {
		let text = std::fs::read_to_string(concat!(env!("CARGO_MANIFEST_DIR"), "/../../../data/codex/entrances.json")).unwrap();
		let d = load_entrance_table(&text).unwrap().get("city-of-dalaran");
		let a = d.get("A");
		assert_eq!((a.get("map").num(), a.get("x").num(), a.get("y").num()), (1416.0, 14.7, 63.0));
		assert!(a.get("source").as_str().is_some_and(|s| s.starts_with("https://")));
		assert!(a.get("note").truthy());
	}

	/// #3025 (Logan): the way into Gnomeregan is at the bottom of its lift, 120 yd under the tunnel from Dun Morogh.
	/// Players' entries (on the Eastern Kingdoms map: no zone map down there) place it on Dun Morogh's map, and the
	/// curated entry beside them gives it the lift's bottom floor, so the walk ends at the door and rides the lift.
	#[test]
	fn gnomeregans_way_in_carries_the_floor_at_the_bottom_of_the_lift_3025() {
		let text = std::fs::read_to_string(concat!(env!("CARGO_MANIFEST_DIR"), "/../../../data/codex/entrances.json")).unwrap();
		let table = load_entrance_table(&text).unwrap().get("gnomeregan");
		let frames = parse_json(
			r#"{ "1415": { "c": 0, "left": 16000, "right": -19199.9, "top": 7466.6, "bottom": -16000 },
			     "1426": { "c": 0, "left": 1802.083, "right": -3122.917, "top": -3877.083, "bottom": -7160.417 } }"#,
		)
		.unwrap();
		let rec = parse_json(r#"[{ "map": 1415, "x": 43.41, "y": 53.75, "n": 156 }, { "map": 1426, "x": 42, "y": 47.09, "n": 2 }]"#).unwrap();
		let e = choose_entrance("Gnomeregan", &rec, &table, &[], None, &V::Null, &frames, &[]);
		assert_eq!((e.get("map").num(), e.get("x").num(), e.get("y").num(), e.get("z").num()), (1426.0, 22.0, 38.7, 248.0));
	}

	/// #4032 (devanpy): Blackmaw Hold's portal is at the far end of a cave whose mouth is at Azshara 39,33.7. The
	/// Recorder's entry points (37.57,38.68, twice) are the last point it noted outside, 530 yd from the portal; the
	/// curated entry, read from where players' walks end before they go in, wins with the cave floor's height, so the
	/// arrow's walk goes in by the mouth. Krol'dok Stronghold's entry (the small cave on the hill) likewise beats the
	/// 63 entries noted 220 yd south of it.
	#[test]
	fn a_table_entry_read_from_players_recordings_beats_the_recorders_entry_points_4032() {
		let text = std::fs::read_to_string(concat!(env!("CARGO_MANIFEST_DIR"), "/../../../data/codex/entrances.json")).unwrap();
		let table = load_entrance_table(&text).unwrap();
		let frames = parse_json(
			r#"{ "1447": { "c": 1, "left": -3277.083, "right": -8347.916, "top": 5341.667, "bottom": 1960.417 },
			     "2548": { "c": 0, "left": -1891.666, "right": -6741.666, "top": -6466.666, "bottom": -9700 } }"#,
		)
		.unwrap();
		let rec = parse_json(r#"[{ "map": 1447, "x": 37.57, "y": 38.68, "n": 2 }, { "map": 1447, "x": 44.48, "y": 31.86, "n": 1 }]"#).unwrap();
		let e = choose_entrance("Blackmaw Hold", &rec, &table.get("blackmaw-hold"), &[], None, &V::Null, &frames, &[1447.0]);
		assert_eq!((e.get("map").num(), e.get("x").num(), e.get("y").num(), e.get("z").num()), (1447.0, 35.0, 23.5, 166.0));
		let rec = parse_json(r#"[{ "map": 2548, "x": 36.88, "y": 44.1, "n": 63 }, { "map": 2548, "x": 37.49, "y": 37.99, "n": 29 }]"#).unwrap();
		let e = choose_entrance("Krol'dok Stronghold", &rec, &table.get("kroldok-stronghold"), &[], None, &V::Null, &frames, &[2548.0]);
		assert_eq!((e.get("map").num(), e.get("x").num(), e.get("y").num()), (2548.0, 37.5, 38.2));
	}
}
