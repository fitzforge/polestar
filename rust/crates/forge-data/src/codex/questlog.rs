//! What kind of quest each is, and where the quest log files it (docs/ARCHITECTURE.md, "Codex"):
//! the Codex quest record's `kind` and `logArea` / `logZone`.
//!
//! The quest log files a quest under its ZoneOrSort: a positive one is an AreaTable id (the zone or
//! subzone the header names), a negative one a QuestSort (Warlock, Alchemy, Lunar Festival); its
//! QuestInfo (Elite, Dungeon, Raid, PvP, World Event) tags it. The client learns both from the server,
//! so they come from, in order:
//! - players' Forever clients' quest caches (EG Link's `zoneAreaId`, `categoryId`, `questInfoId`,
//!   `flags`; [`load_quest_cache`]);
//! - Forever's web quest lists (data/forever quests.json `web`: `type` is the QuestInfo, a negative
//!   `zone` the QuestSort; a positive `zone` is the list's zone page, which folds subzones into their
//!   zone, so it comes after QuestieDB's `area`);
//! - QuestieDB's `area` (its zoneOrSort when positive), a correction's `area` first.
//!
//! Then our data: the holiday, the instance or battleground the log area lies in (the client's
//! AreaTable and Map), a profession skill, a single class, repeatable. A correction's `kind` wins.

use std::path::Path;

use forge_guide::js::V;
use rustc_hash::FxHashMap;
use serde_json::Value as J;

use super::client::Tables;

/// Every kind, in the order the Codex counts them. `solo` is the rest: what any character can take and do alone.
pub const KINDS: [&str; 9] = ["solo", "class", "profession", "dungeon", "raid", "group-elite", "pvp", "event", "repeatable"];

/// The client's QuestInfo ids (QuestInfo.db2: 1 Elite, 41 PvP, 62 Raid, 81 Dungeon, 82 World Event, 83 Legendary).
fn info_kind(info: i64) -> Option<&'static str> {
	match info {
		1 => Some("group-elite"),
		41 => Some("pvp"),
		62 | 83 => Some("raid"),
		81 => Some("dungeon"),
		82 => Some("event"),
		_ => None,
	}
}

/// The client's QuestSort ids (QuestSort.db2, Forever 1.60): the classes, the professions (Forever's Camping, 666,
/// included), the world events (Seasonal, Darkmoon Faire, Ahn'Qiraj War, Lunar Festival, Invasion, Midsummer,
/// Forever's Nightmare Incursions and Blackrock Eruption) and Legendary. Special, Treasure Map, Reputation, Epic and
/// the race sorts (The High Order, Night Elf) say nothing of the kind.
fn sort_kind(sort: i64) -> Option<&'static str> {
	match sort {
		61 | 81 | 82 | 141 | 161 | 162 | 261 | 262 | 263 => Some("class"),
		24 | 101 | 121 | 181 | 182 | 201 | 264 | 304 | 324 | 666 => Some("profession"),
		22 | 364 | 365 | 366 | 368 | 369 | 641 | 644 => Some("event"),
		344 => Some("raid"),
		_ => None,
	}
}

/// The client's quest flags that make it offered again: daily (0x1000) and weekly (0x8000).
const FLAGS_AGAIN: i64 = 0x1000 | 0x8000;

/// One quest as players' clients cached it (EG Link).
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Cached {
	/// ZoneOrSort when positive: the AreaTable id.
	pub area: Option<i64>,
	/// ZoneOrSort when negative, as the QuestSort id.
	pub sort: Option<i64>,
	pub info: Option<i64>,
	pub flags: i64,
}

/// The client's areas and maps: AreaTable id -> (ParentAreaID, ContinentID); the instance type (Map InstanceType:
/// 1 party, 2 raid, 3 battleground, 4 arena) of every area on an instance map (Alterac Valley) and of the area a
/// Map row names its own (`AreaTableID`: Blackrock Spire's 1583, which lies on the Eastern Kingdoms' map).
#[derive(Clone, Debug, Default)]
pub struct Areas {
	pub area: FxHashMap<i64, (i64, i64)>,
	pub instance: FxHashMap<i64, i64>,
}

fn cell(r: &FxHashMap<String, String>, k: &str) -> i64 {
	r.get(k).and_then(|s| s.trim().parse::<f64>().ok()).filter(|n| n.is_finite()).map_or(0, |n| n as i64)
}

/// The client's AreaTable and Map rows as [`Areas`].
pub fn areas_of(tables: &Tables) -> Areas {
	let mut out = Areas::default();
	let mut map_type: FxHashMap<i64, i64> = FxHashMap::default();
	for r in tables.get("Map").into_iter().flatten() {
		let ty = cell(r, "InstanceType");
		if (1..=4).contains(&ty) {
			map_type.insert(cell(r, "ID"), ty);
		}
	}
	for r in tables.get("AreaTable").into_iter().flatten() {
		let id = cell(r, "ID");
		if id > 0 {
			let continent = cell(r, "ContinentID");
			out.area.insert(id, (cell(r, "ParentAreaID"), continent));
			if let Some(ty) = map_type.get(&continent) {
				out.instance.insert(id, *ty);
			}
		}
	}
	for r in tables.get("Map").into_iter().flatten() {
		let (ty, area) = (cell(r, "InstanceType"), cell(r, "AreaTableID"));
		if (1..=4).contains(&ty) && area > 0 {
			out.instance.insert(area, ty);
		}
	}
	out
}

/// Players' clients' quest caches: EG Link's quest records (`forge data sources --only eglink`), the newest build's
/// record of each quest. None when they are not cached.
pub fn load_quest_cache(sources: &Path) -> Result<Option<FxHashMap<i64, Cached>>, String> {
	use crate::players::{EG_COMMIT, EG_PRODUCTS};
	// The beta's quest caches, as before the live product was read beside it.
	let product = EG_PRODUCTS[0];
	let dir = sources.join("eg-link").join(&EG_COMMIT[..12]);
	let read = |f: &Path| -> Result<Option<J>, String> {
		match std::fs::read(f) {
			Ok(b) => serde_json::from_slice(&b).map(Some).map_err(|e| format!("{}: {e}", f.display())),
			Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(None),
			Err(e) => Err(format!("{}: {e}", f.display())),
		}
	};
	let Some(index) = read(&dir.join("index.json"))? else { return Ok(None) };
	let Some(prod) = index.get("products").and_then(|p| p.get(product)).and_then(J::as_object) else { return Ok(None) };
	let number = |b: &str| b.rsplit('.').next().and_then(|n| n.parse::<i64>().ok()).unwrap_or(0);
	let mut builds: Vec<&String> = prod.iter().filter(|(_, v)| v.get("quests.enUS").is_some_and(|d| !d.is_null())).map(|(k, _)| k).collect();
	builds.sort_by_key(|b| std::cmp::Reverse(number(b)));
	let int = |v: Option<&J>| v.and_then(J::as_f64).filter(|n| n.is_finite()).map(|n| n as i64);
	let mut out: FxHashMap<i64, Cached> = FxHashMap::default();
	for b in builds {
		let Some(doc) = read(&dir.join(product).join(b).join("quests.enUS.json"))? else { return Ok(None) };
		for (id, r) in doc.get("quests").and_then(J::as_object).into_iter().flatten() {
			let Ok(id) = id.parse::<i64>() else { continue };
			out.entry(id).or_insert_with(|| Cached {
				area: int(r.get("zoneAreaId")).filter(|a| *a > 0),
				sort: int(r.get("categoryId")).filter(|s| *s > 0),
				info: int(r.get("questInfoId")).filter(|i| *i > 0),
				flags: int(r.get("flags")).unwrap_or(0),
			});
		}
	}
	Ok(Some(out))
}

fn int(v: &V) -> Option<i64> {
	v.as_num().filter(|n| n.is_finite() && *n != 0.0).map(|n| n as i64)
}

/// The AreaTable id the quest log files quest `q` under, or None when it files it under a QuestSort (or nothing
/// says). `corrected`: the fields a correction sets on it.
pub fn log_area(q: &V, cached: Option<&Cached>, corrected: &V) -> Option<i64> {
	if let Some(a) = int(&corrected.get("area")).filter(|a| *a > 0) {
		return Some(a);
	}
	if let Some(c) = cached.filter(|c| c.area.is_some() || c.sort.is_some()) {
		return c.area;
	}
	let web = int(&q.get("web").get("zone"));
	if web.is_some_and(|z| z < 0) {
		return None;
	}
	int(&q.get("area")).filter(|a| *a > 0).or(web)
}

/// The uiMap of the zone the area lies in: the area's own map, else its parent's (Northshire Valley in Elwynn
/// Forest), from `maps` (data/forever zones.json: areaId -> uiMap). None for an area in an instance.
pub fn log_zone(area: i64, areas: &Areas, maps: &FxHashMap<i64, i64>) -> Option<i64> {
	let mut a = area;
	for _ in 0..8 {
		if let Some(m) = maps.get(&a) {
			return Some(*m);
		}
		match areas.area.get(&a) {
			Some((parent, _)) if *parent > 0 => a = *parent,
			_ => return None,
		}
	}
	None
}

/// The quest's kind (one of [`KINDS`]): a correction's `kind`, else the first that says: its QuestInfo, its
/// QuestSort, a holiday, the instance or battleground its log area lies in, a profession skill, one class,
/// offered again; else solo. `area`: [`log_area`]'s.
pub fn kind_of(q: &V, cached: Option<&Cached>, area: Option<i64>, areas: &Areas, corrected: &V) -> &'static str {
	if let Some(k) = corrected.get("kind").as_str().and_then(|k| KINDS.iter().find(|x| **x == k)) {
		return k;
	}
	let info = cached.and_then(|c| c.info).or_else(|| int(&q.get("web").get("type")));
	if let Some(k) = info.and_then(info_kind) {
		return k;
	}
	let sort = match cached.filter(|c| c.area.is_some() || c.sort.is_some()) {
		Some(c) => c.sort,
		None => int(&q.get("web").get("zone")).filter(|z| *z < 0).map(|z| -z),
	};
	if let Some(k) = sort.and_then(sort_kind) {
		return k;
	}
	if int(&q.get("event")).is_some() {
		return "event";
	}
	match area.and_then(|a| areas.instance.get(&a)) {
		Some(1) => return "dungeon",
		Some(2) => return "raid",
		Some(3 | 4) => return "pvp",
		_ => {}
	}
	if int(&q.get("skill")).is_some_and(|s| s > 0) {
		return "profession";
	}
	if int(&q.get("classes")).is_some_and(|c| c > 0 && c & (c - 1) == 0) {
		return "class";
	}
	if q.get("repeatable").truthy() || cached.is_some_and(|c| c.flags & FLAGS_AGAIN != 0) {
		return "repeatable";
	}
	"solo"
}

#[cfg(test)]
mod tests {
	use super::*;
	use forge_guide::js::parse_json;

	/// The client's areas the examples need (Forever 1.60 AreaTable and Map): Northshire Valley in Elwynn Forest,
	/// Mulgore and Red Cloud Mesa, Thunder Bluff, Blackrock Spire (Map 229's own area, on the Eastern Kingdoms' map)
	/// and Alterac Valley (on its battleground map, 30).
	fn areas() -> Areas {
		let mut t: Tables = Tables::default();
		let row = |kv: &[(&str, &str)]| kv.iter().map(|(k, v)| (k.to_string(), v.to_string())).collect::<FxHashMap<String, String>>();
		t.insert(
			"AreaTable",
			[("9", "12", "0"), ("12", "0", "0"), ("215", "0", "1"), ("220", "215", "1"), ("1638", "0", "1"), ("1583", "0", "0"), ("2597", "0", "30")]
				.iter()
				.map(|(id, parent, cont)| row(&[("ID", id), ("ParentAreaID", parent), ("ContinentID", cont)]))
				.collect(),
		);
		t.insert(
			"Map",
			[("0", "0", "0"), ("1", "0", "0"), ("30", "3", "0"), ("229", "1", "1583"), ("249", "2", "2159")]
				.iter()
				.map(|(id, ty, area)| row(&[("ID", id), ("InstanceType", ty), ("AreaTableID", area)]))
				.collect(),
		);
		areas_of(&t)
	}

	/// data/forever zones.json's areaId -> uiMap for those zones.
	fn maps() -> FxHashMap<i64, i64> {
		[(12, 1429), (215, 1412), (1638, 1456), (2597, 1459)].into_iter().collect()
	}

	/// A quest's kind, log area and log zone, with `cached` its EG Link record and `corrected` a correction's `set`.
	fn of(q: &str, cached: Option<Cached>, corrected: &str) -> (&'static str, Option<i64>, Option<i64>) {
		let (q, c, a) = (parse_json(q).unwrap(), parse_json(corrected).unwrap(), areas());
		let area = log_area(&q, cached.as_ref(), &c);
		(kind_of(&q, cached.as_ref(), area, &a, &c), area, area.and_then(|x| log_zone(x, &a, &maps())))
	}

	#[test]
	fn mothers_milk_is_a_dungeon_quest_filed_under_blackrock_spire_not_its_givers_burning_steppes() {
		// 4866: given in the Burning Steppes (zone 1428); the web list's QuestInfo 81 (Dungeon), filed under 1583.
		let k = of(r#"{"id":4866,"zone":1428,"area":1583,"web":{"zone":1583,"type":81}}"#, None, "{}");
		assert_eq!(k, ("dungeon", Some(1583), None), "an instance's area has no zone map");
		// Without the web list's type, the log area is Map 229's own: still a dungeon.
		assert_eq!(of(r#"{"id":4866,"zone":1428,"area":1583}"#, None, "{}").0, "dungeon");
	}

	#[test]
	fn thunder_bluff_quests_are_filed_under_thunder_bluff_while_their_givers_stand_on_mulgores_map() {
		// Preparation for Ceremony 744: QuestieDB's area 1638 (Thunder Bluff), the giver on Mulgore's map (1412).
		assert_eq!(of(r#"{"id":744,"zone":1412,"area":1638}"#, None, "{}"), ("solo", Some(1638), Some(1456)));
		// Rites of the Earthmother 776, given by Cairne in Thunder Bluff: players' clients file it under Mulgore (215).
		let cached = Cached { area: Some(215), ..Default::default() };
		assert_eq!(of(r#"{"id":776,"zone":1412,"area":215,"web":{"zone":215,"type":0}}"#, Some(cached), "{}"), ("solo", Some(215), Some(1412)));
		// Red Cloud Mesa's quests (755: area 220) are Mulgore's zone, under the subzone's header.
		assert_eq!(of(r#"{"id":755,"zone":1412,"area":220,"web":{"zone":215,"type":0}}"#, None, "{}"), ("solo", Some(220), Some(1412)));
	}

	#[test]
	fn the_players_clients_log_area_beats_the_web_lists_zone_page_and_questiedb() {
		// Kobold Camp Cleanup 7: the client files it under Northshire Valley (9); the web list's page is Elwynn's (12).
		let cached = Cached { area: Some(9), ..Default::default() };
		assert_eq!(of(r#"{"id":7,"zone":1429,"web":{"zone":12,"type":0}}"#, Some(cached), "{}"), ("solo", Some(9), Some(1429)));
		assert_eq!(of(r#"{"id":7,"zone":1429,"web":{"zone":12,"type":0}}"#, None, "{}").1, Some(12), "the page, when nothing else says");
		// A client that files it under a sort: no log area, whatever QuestieDB's zoneOrSort says.
		let sorted = Cached { sort: Some(141), ..Default::default() };
		assert_eq!(of(r#"{"id":1,"zone":1453,"area":1519}"#, Some(sorted), "{}"), ("class", None, None));
		// A correction's area is the last word.
		assert_eq!(of(r#"{"id":7,"zone":1429,"area":9}"#, Some(Cached { area: Some(9), ..Default::default() }), r#"{"area":12}"#).1, Some(12));
	}

	#[test]
	fn a_raid_attunement_a_pvp_quest_and_a_seasonal_quest() {
		// Drakefire Amulet 6502 (Onyxia's attunement): QuestInfo 62, Raid.
		assert_eq!(of(r#"{"id":6502,"zone":1452,"area":1583,"web":{"zone":1583,"type":62}}"#, None, "{}").0, "raid");
		// Concerted Efforts 8385: QuestInfo 41, PvP, filed under Ironforge.
		assert_eq!(of(r#"{"id":8385,"zone":1416,"area":1537,"repeatable":true,"web":{"zone":1537,"type":41}}"#, None, "{}").0, "pvp");
		// Proving Grounds 7162: no web row; its area is Alterac Valley, on a battleground map.
		assert_eq!(of(r#"{"id":7162,"zone":1416,"area":2597}"#, None, "{}"), ("pvp", Some(2597), Some(1459)));
		// The Lunar Festival 8870: the client's sort 366, Lunar Festival; without it, the holiday.
		assert_eq!(of(r#"{"id":8870,"zone":1438,"event":7}"#, Some(Cached { sort: Some(366), ..Default::default() }), "{}"), ("event", None, None));
		assert_eq!(of(r#"{"id":8870,"zone":1438,"event":7}"#, None, "{}").0, "event");
	}

	#[test]
	fn class_profession_group_and_repeatable_quests_and_a_corrections_kind() {
		// The web list's class page (-141, Paladin) and a single class bit without one.
		assert_eq!(of(r#"{"id":1,"zone":1453,"web":{"zone":-141,"type":0}}"#, None, "{}"), ("class", None, None));
		assert_eq!(of(r#"{"id":1,"zone":1453,"classes":64}"#, None, "{}").0, "class");
		assert_eq!(of(r#"{"id":1,"zone":1412,"area":215,"classes":1503}"#, None, "{}").0, "solo", "several classes: a zone quest");
		// A profession skill (Badlands Reagent Run II 2501, Alchemy 210) and the client's Alchemy sort.
		assert_eq!(of(r#"{"id":2501,"zone":1418,"area":3,"skill":171}"#, None, "{}").0, "profession");
		assert_eq!(of(r#"{"id":1,"zone":1418}"#, Some(Cached { sort: Some(181), ..Default::default() }), "{}").0, "profession");
		// QuestInfo 1, Elite.
		assert_eq!(of(r#"{"id":1,"zone":1418,"area":3,"web":{"zone":3,"type":1}}"#, None, "{}").0, "group-elite");
		// Offered again: quests.json's repeatable, or the client's daily flag.
		assert_eq!(of(r#"{"id":1,"zone":1418,"area":3,"repeatable":true}"#, None, "{}").0, "repeatable");
		assert_eq!(of(r#"{"id":1,"zone":1418}"#, Some(Cached { area: Some(3), flags: 0x1000, ..Default::default() }), "{}").0, "repeatable");
		assert_eq!(of(r#"{"id":1,"zone":1418,"area":3}"#, None, "{}").0, "solo");
		// A correction's kind wins; one that is no kind is ignored.
		assert_eq!(of(r#"{"id":1,"zone":1418,"area":3}"#, None, r#"{"kind":"group-elite"}"#).0, "group-elite");
		assert_eq!(of(r#"{"id":1,"zone":1418,"area":3}"#, None, r#"{"kind":"elite"}"#).0, "solo");
	}
}
