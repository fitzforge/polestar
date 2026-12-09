//! Polestar's corrections (forever-db/corrections/<section>.json) applied to the merged tables,
//! with or without Forever's quest data. A correction for a record the build does not have becomes
//! that record when it carries enough fields to stand alone; otherwise it is reported as unused.
//!
//! What "enough" means:
//! - a quest: `set` gives `title`, `start` and `end`;
//! - an NPC or an object: `set` gives `name`, and `addSpawns` (or `set.spawns`) gives where it is;
//! - an item: never (an item correction adds sources to an existing record, `addDrops`, or removes
//!   wrong ones, `removeDrops` / `removeVendors`).

use forge_guide::js::{num_str, str_to_num, stringify, Obj, Str, V};

use crate::jsv::arr;

/// The source every corrected or created record gains.
pub const SOURCE: &str = "polestar-correction";
/// The kinds of independent evidence a public correction's `source` names.
pub const SOURCE_KINDS: [&str; 9] = ["recording", "in-game-check", "client", "eg", "cmangos", "tdb", "questie", "pfquest", "factoruide"];

/// The sections of the corrections: one file each in forever-db/corrections (`quests.json` holds
/// the `quests` object, ...), one key each in the old single-file form.
pub const SECTIONS: [&str; 5] = ["quests", "npcs", "objects", "items", "mechanics"];

/// The corrections folder of a checkout.
pub const DIR: &str = "forever-db/corrections";

/// The old single-file place, still read for one release when a checkout has no `DIR`.
pub const OLD_FILE: &str = "tools/lib/data/corrections.json";

/// A checkout's corrections: `DIR`, else the old single file when there is one, else `DIR` (absent).
pub fn locate(root: &std::path::Path) -> std::path::PathBuf {
	let dir = root.join(DIR);
	let old = root.join(OLD_FILE);
	if !dir.is_dir() && old.is_file() {
		return old;
	}
	dir
}

/// The corrections as one JSON text `{ "quests": …, … }`: a folder's section files (a missing file
/// is an empty section) joined with each file's text kept as written (so a key written twice is
/// still seen), or a single file's text.
pub fn read_text(path: &std::path::Path) -> Result<String, String> {
	if !path.is_dir() {
		return std::fs::read_to_string(path).map_err(|e| format!("{}: {e}", path.display()));
	}
	let mut s = String::from("{");
	for (i, sec) in SECTIONS.iter().enumerate() {
		let f = path.join(format!("{sec}.json"));
		let text = match std::fs::read_to_string(&f) {
			Ok(t) => t,
			Err(e) if e.kind() == std::io::ErrorKind::NotFound => "{}".into(),
			Err(e) => return Err(format!("{}: {e}", f.display())),
		};
		s.push_str(&format!("{}\n\"{sec}\": {}", if i > 0 { "," } else { "" }, text.trim()));
	}
	s.push_str("\n}\n");
	Ok(s)
}

/// The corrections at `path` (a folder of section files or a single file), parsed.
pub fn load(path: &std::path::Path) -> Result<V, String> {
	forge_guide::js::parse_json(&read_text(path)?).map_err(|e| format!("{}: {e}", path.display()))
}

/// What applying the corrections did.
#[derive(Clone, Debug, Default)]
pub struct Applied {
	/// Records corrected or created.
	pub records: usize,
	/// Records the corrections created (absent from every other source).
	pub created: usize,
	/// Corrections that matched nothing and could not stand alone, as `"<section> <id>: <why>"`.
	pub unused: Vec<String>,
	/// Every correction and what it did, in the file's order (the build's fixes ledger).
	pub entries: Vec<Entry>,
}

/// What one correction did: `applied` (it changed the record), `created` (it is the record),
/// `redundant` (the merged sources already say the same: it can go) or `unused` (it matched nothing
/// and cannot stand alone).
#[derive(Clone, Debug)]
pub struct Entry {
	pub section: &'static str,
	pub id: String,
	pub state: &'static str,
	pub detail: String,
}

/// Whether every field of `set` already has that value in `e`.
fn same_fields(e: &V, set: &V) -> bool {
	set.entries().iter().all(|(k, v)| stringify(&e.get(k), None) == stringify(v, None))
}

/// A copy of a correction's value for a record: values are shared objects and arrays, so a later
/// stage that edits the record in place (recordings.rs adding a giver to `start.npc`) would
/// otherwise edit the correction itself.
fn owned(v: &V) -> V {
	match v {
		V::Obj(_) | V::Arr(_) => forge_guide::js::parse_json(&stringify(v, None)).expect("a correction's value is JSON"),
		_ => v.clone(),
	}
}

fn tag(e: &V) {
	if !e.get("source").is_arr() {
		e.set("source", V::arr());
	}
	let s = e.get("source");
	if !s.items().iter().any(|x| x.as_str() == Some(SOURCE)) {
		s.push(SOURCE);
	}
}

fn has_text(v: &V) -> bool {
	v.as_str().is_some_and(|s| !s.trim().is_empty())
}

/// The fields a quest correction lacks to be a record of its own (empty: it can stand alone).
pub fn quest_lacks(c: &V) -> Vec<&'static str> {
	let set = c.get("set");
	let mut out = Vec::new();
	if !has_text(&set.get("title")) {
		out.push("title");
	}
	for k in ["start", "end"] {
		if !set.get(k).is_obj() {
			out.push(k);
		}
	}
	out
}

/// The fields an NPC or object correction lacks to be a record of its own.
pub fn spawner_lacks(c: &V) -> Vec<&'static str> {
	let mut out = Vec::new();
	if !has_text(&c.get("set").get("name")) {
		out.push("name");
	}
	if !c.get("addSpawns").is_obj() && !c.get("set").get("spawns").is_obj() {
		out.push("addSpawns");
	}
	out
}

/// A new quest record with the fields every quest has (normalize.rs's order), before `set`.
fn new_quest(id: f64) -> V {
	let q = Obj::new();
	q.set("id", id);
	q.set("title", V::Null);
	q.set("level", V::Null);
	q.set("minLevel", V::Null);
	q.set("races", V::Null);
	q.set("classes", V::Null);
	let st = Obj::new();
	st.set("npc", V::arr());
	st.set("object", V::arr());
	st.set("item", V::arr());
	q.set("start", st);
	let en = Obj::new();
	en.set("npc", V::arr());
	en.set("object", V::arr());
	q.set("end", en);
	q.set("pre", V::arr());
	q.set("excl", V::arr());
	q.set("next", V::Null);
	q.set("objectives", V::arr());
	q.set("objectiveText", V::Null);
	q.set("zone", V::Null);
	q.set("xp", V::Null);
	q.set("skill", V::Null);
	q.set("event", V::Null);
	q.set("source", V::arr());
	V::Obj(q)
}

/// A new NPC or object record (normalize.rs's fields), before `set` and `addSpawns`.
fn new_spawner(id: f64, npc: bool) -> V {
	let e = Obj::new();
	e.set("id", id);
	e.set("name", V::Null);
	if npc {
		e.set("level", V::Null);
		e.set("faction", V::Null);
	}
	e.set("spawns", Obj::new());
	e.set("source", V::arr());
	V::Obj(e)
}

fn why(lacks: &[&str]) -> String {
	format!("no such record, and the correction lacks {} to stand alone", lacks.join(", "))
}

/// corrections.json applied to the merged tables (quests, npcs, objects, items).
pub fn apply(c: &V, quests: &Obj, npcs: &Obj, objects: &Obj, items: &Obj, sim: bool) -> Applied {
	let mut a = Applied::default();
	let entry = |a: &mut Applied, section: &'static str, id: &str, state: &'static str, detail: String| a.entries.push(Entry { section, id: id.to_string(), state, detail });
	let mut removed: Vec<V> = Vec::new();
	for (id, cq) in c.get("quests").entries() {
		// `remove`: the quest is not in the game (no giver offers it); it leaves the data, and every other
		// quest's link to it goes below.
		if cq.get("remove").truthy() {
			if quests.delete(&id) {
				entry(&mut a, "quests", &id, "applied", "removed: not in the game".into());
				a.records += 1;
			} else {
				entry(&mut a, "quests", &id, "redundant", "no such quest in the merged data".into());
			}
			removed.push(V::Num(str_to_num(&id)));
			continue;
		}
		let mut q = quests.get(&id);
		if q.is_undef() {
			let lacks = quest_lacks(&cq);
			if !lacks.is_empty() {
				a.unused.push(format!("quests {id}: {}", why(&lacks)));
				entry(&mut a, "quests", &id, "unused", why(&lacks));
				continue;
			}
			q = new_quest(str_to_num(&id));
			quests.set(&id, q.clone());
			a.created += 1;
			entry(&mut a, "quests", &id, "created", String::new());
		} else if same_fields(&q, &cq.get("set")) {
			entry(&mut a, "quests", &id, "redundant", "the merged sources already give every field it sets".into());
		} else {
			entry(&mut a, "quests", &id, "applied", String::new());
		}
		for (k, v) in cq.get("set").entries() {
			q.set(&k, owned(&v));
		}
		tag(&q);
		a.records += 1;
	}
	if !removed.is_empty() {
		let gone = |v: &V| removed.iter().any(|r| r.strict_eq(v));
		for (_, q) in quests.entries() {
			for f in ["pre", "preAny", "preAll", "excl", "breadcrumbs", "breadcrumbFor", "children"] {
				let v = q.get(f);
				if v.is_arr() && v.items().iter().any(&gone) {
					q.set(f, arr(v.items().into_iter().filter(|x| !gone(x)).collect()));
				}
			}
			for f in ["next", "parent"] {
				if gone(&q.get(f)) {
					q.set(f, V::Null);
				}
			}
		}
	}
	for (id, ci) in c.get("items").entries() {
		let it = items.get(&id);
		if it.is_undef() {
			a.unused.push(format!("items {id}: no such item (an item correction only changes the sources of an item the data has)"));
			entry(&mut a, "items", &id, "unused", "no such item (an item correction only changes the sources of an item the data has)".into());
			continue;
		}
		let drops_left = ["npc", "object"].iter().any(|kind| ci.get("removeDrops").get(kind).items().iter().any(|x| !it.get("drops").get(kind).get(&x.to_js_string()).is_undef()));
		let drops_new = ["npc", "object"].iter().any(|kind| ci.get("addDrops").get(kind).items().iter().any(|x| it.get("drops").get(kind).get(&x.to_js_string()).is_undef()));
		let requires_new = ci.get("dropRequires").entries().iter().any(|(kind, requires)| !same_fields(&it.get("dropRequires").get(kind), requires));
		let vendors_left = ci.get("removeVendors").items().iter().any(|r| it.get("vendors").items().iter().any(|v| r.strict_eq(v)));
		if drops_left || drops_new || requires_new || vendors_left {
			entry(&mut a, "items", &id, "applied", String::new());
		} else {
			let detail = if ci.has("dropRequires") { "the sources and loot requirements already match" } else { "no source it removes is in the merged data, and every one it adds is" };
			entry(&mut a, "items", &id, "redundant", detail.into());
		}
		for kind in ["npc", "object"] {
			for x in ci.get("removeDrops").get(kind).items() {
				it.get("drops").get(kind).as_obj().map(|o| o.delete(&x.to_js_string()));
			}
			// A dropper the sources missed (players' recordings): added with no rate, as the
			// unrated droppers of the merged data are; one already listed keeps its rate.
			let add = ci.get("addDrops").get(kind).items();
			if add.is_empty() {
				continue;
			}
			if it.get("drops").as_obj().is_none() {
				it.set("drops", Obj::new());
			}
			let drops = it.get("drops");
			if drops.get(kind).as_obj().is_none() {
				drops.set(kind, Obj::new());
			}
			let table = drops.get(kind);
			for x in add {
				let key = x.to_js_string();
				if table.get(&key).is_undef() {
					table.set(&key, V::Null);
				}
			}
		}
		for (kind, requires) in ci.get("dropRequires").entries() {
			if it.get("dropRequires").as_obj().is_none() {
				it.set("dropRequires", Obj::new());
			}
			let table = it.get("dropRequires");
			if table.get(&kind).as_obj().is_none() {
				table.set(&kind, Obj::new());
			}
			for (source, quests) in requires.entries() {
				table.get(&kind).set(&source, owned(&quests));
			}
		}
		// sim-v2: no rated dropper left, no scale either.
		if sim && it.has("dropScale") && !it.get("drops").get("npc").values().iter().any(|v| !v.is_nullish()) {
			it.set("dropScale", V::Null);
		}
		let rv = ci.get("removeVendors");
		if rv.truthy() {
			let keep: Vec<V> = it.get("vendors").items().into_iter().filter(|v| !rv.items().iter().any(|r| r.strict_eq(v))).collect();
			it.set("vendors", arr(keep));
		}
		tag(&it);
		a.records += 1;
	}
	for (kind, table) in [("npcs", npcs), ("objects", objects)] {
		for (id, ce) in c.get(kind).entries() {
			let mut e = table.get(&id);
			if e.is_undef() {
				let lacks = spawner_lacks(&ce);
				if !lacks.is_empty() {
					a.unused.push(format!("{kind} {id}: {}", why(&lacks)));
					entry(&mut a, kind, &id, "unused", why(&lacks));
					continue;
				}
				e = new_spawner(str_to_num(&id), kind == "npcs");
				table.set(&id, e.clone());
				a.created += 1;
				entry(&mut a, kind, &id, "created", String::new());
			} else if same_fields(&e, &ce.get("set")) && same_fields(&e.get("spawns"), &ce.get("addSpawns")) {
				entry(&mut a, kind, &id, "redundant", "the merged sources already give every field and spawn it sets".into());
			} else {
				entry(&mut a, kind, &id, "applied", String::new());
			}
			let set = ce.get("set");
			if set.truthy() {
				for (k, v) in set.entries() {
					e.set(&k, owned(&v));
				}
			}
			let add = ce.get("addSpawns");
			if add.truthy() {
				let merged = e.get("spawns").as_obj().map(|o| o.spread()).unwrap_or_default();
				for (k, v) in add.entries() {
					merged.set_str(k, owned(&v));
				}
				let mut keys: Vec<(f64, Str)> = merged.keys().into_iter().map(|k| (str_to_num(&k), k)).collect();
				keys.sort_by(|a, b| a.0.partial_cmp(&b.0).unwrap_or(std::cmp::Ordering::Equal));
				let s = Obj::new();
				for (num, k) in keys {
					s.set(&num_str(num), merged.get(&k));
				}
				e.set("spawns", s);
			}
			tag(&e);
			a.records += 1;
		}
	}
	a
}

/// Puts every corrected value back after a later overlay (players' recordings, recordings.rs) has
/// run, and names what the overlay had changed, as `"<section> <id>: <field>"`: our corrections are
/// the last word, so a recording that disagrees with one is listed for review and never applied.
/// A quest field put back loses the overlay's `recorder:<field>` / `recorder-gap:<field>` tag (its
/// value is the correction's again). [`apply`] is idempotent, so it simply runs again.
pub fn reassert(c: &V, quests: &Obj, npcs: &Obj, objects: &Obj, items: &Obj, sim: bool) -> Vec<String> {
	let differs = |a: &V, b: &V| stringify(a, None) != stringify(b, None);
	let mut out = Vec::new();
	for (id, cq) in c.get("quests").entries() {
		let q = quests.get(&id);
		if cq.get("remove").truthy() {
			if !q.is_undef() {
				out.push(format!("quests {id}: back after its removal"));
			}
			continue;
		}
		if q.is_undef() {
			continue;
		}
		let mut back: Vec<String> = Vec::new();
		for (k, v) in cq.get("set").entries() {
			if differs(&q.get(&k), &v) {
				out.push(format!("quests {id}: {k}"));
				back.push(k.to_string());
			}
		}
		let src = q.get("source");
		if !back.is_empty() && src.is_arr() {
			let overlay_tag = |t: &str| back.iter().any(|k| t == format!("recorder:{k}") || t == format!("recorder-gap:{k}") || (k == "xp" && t.starts_with("recorder:xp-")));
			q.set("source", arr(src.items().into_iter().filter(|t| !t.as_str().is_some_and(overlay_tag)).collect()));
		}
	}
	for (kind, table) in [("npcs", npcs), ("objects", objects)] {
		for (id, ce) in c.get(kind).entries() {
			let e = table.get(&id);
			if e.is_undef() {
				continue;
			}
			for (k, v) in ce.get("set").entries() {
				if differs(&e.get(&k), &v) {
					out.push(format!("{kind} {id}: {k}"));
				}
			}
			for (map, v) in ce.get("addSpawns").entries() {
				if differs(&e.get("spawns").get(&map), &v) {
					out.push(format!("{kind} {id}: spawns on map {map}"));
				}
			}
		}
	}
	for (id, ci) in c.get("items").entries() {
		let it = items.get(&id);
		if it.is_undef() {
			continue;
		}
		for kind in ["npc", "object"] {
			for x in ci.get("removeDrops").get(kind).items() {
				if !it.get("drops").get(kind).get(&x.to_js_string()).is_undef() {
					out.push(format!("items {id}: drop from {kind} {}", x.to_js_string()));
				}
			}
			for x in ci.get("addDrops").get(kind).items() {
				if it.get("drops").get(kind).get(&x.to_js_string()).is_undef() {
					out.push(format!("items {id}: new drop from {kind} {}", x.to_js_string()));
				}
			}
		}
		for r in ci.get("removeVendors").items() {
			if it.get("vendors").items().iter().any(|v| r.strict_eq(v)) {
				out.push(format!("items {id}: vendor {}", r.to_js_string()));
			}
		}
		for (kind, requires) in ci.get("dropRequires").entries() {
			for (source, quests) in requires.entries() {
				if differs(&it.get("dropRequires").get(&kind).get(&source), &quests) {
					out.push(format!("items {id}: drop requirements from {kind} {source}"));
				}
			}
		}
	}
	apply(c, quests, npcs, objects, items, sim);
	out
}

// ---------------------------------------------------------------- checking an edit

/// One finding of [`check`].
#[derive(Clone, Debug)]
pub struct Finding {
	/// "error" or "warning".
	pub severity: &'static str,
	/// The file's label (forever-db/corrections, mechanics-public.json, route-fixes.json).
	pub file: String,
	/// Where in it, as a JSON path (`quests.1919.set.races`).
	pub at: String,
	pub message: String,
}

/// What [`check`] reads: each file's text (None: not checked) and the built tables (None: ids are
/// not checked against the data).
pub struct CheckInputs<'a> {
	pub corrections: Option<(&'a str, &'a str)>,
	pub mechanics: Option<(&'a str, &'a str)>,
	/// data/route-fixes.json: `deliberate` and `overrides`.
	pub route_fixes: Option<(&'a str, &'a str)>,
	/// data/places.json and data/guide-fixes.json (applied by forge-writer's fix pass).
	pub places: Option<(&'a str, &'a str)>,
	pub guide_fixes: Option<(&'a str, &'a str)>,
	pub data: Option<&'a Tables>,
}

/// The built tables an edit's ids are checked against (data/forever).
pub struct Tables {
	pub quests: V,
	pub npcs: V,
	pub objects: V,
	pub items: V,
	/// uiMapIDs with a map frame (map-frames.json).
	pub maps: V,
	/// uiMapIDs with Era bounds.
	pub era_maps: V,
}

impl Tables {
	/// The tables of a built data/forever (None when it has no quests.json).
	pub fn load(data_dir: &std::path::Path) -> Result<Option<Tables>, String> {
		if !data_dir.join("quests.json").is_file() {
			return Ok(None);
		}
		let table = |name: &str| -> Result<V, String> {
			let f = data_dir.join(format!("{name}.json"));
			let t = std::fs::read_to_string(&f).map_err(|e| format!("{}: {e}", f.display()))?;
			forge_guide::js::parse_json(&t).map_err(|e| format!("{}: {e}", f.display()))
		};
		let frames = table("map-frames")?;
		let (maps, era_maps) = (Obj::new(), Obj::new());
		for side in ["era", "forever"] {
			for k in frames.get(side).keys() {
				maps.set(&k, true);
				if side == "era" {
					era_maps.set(&k, true);
				}
			}
		}
		Ok(Some(Tables { quests: table("quests")?, npcs: table("npcs")?, objects: table("objects")?, items: table("items")?, maps: V::Obj(maps), era_maps: V::Obj(era_maps) }))
	}
}

/// The mechanics kinds the knowledge base and the simulator know.
pub const KINDS: [&str; 14] = [
	"escort",
	"timed",
	"summon-by-item",
	"use-item-at-place",
	"use-item-on-mob",
	"object-click",
	"vendor-buy",
	"crafted",
	"event-start",
	"group/elite",
	"item-from-other-quest",
	"multi-step-in-one-objective",
	"delayed-offer",
	"other",
];

const QUEST_FIELDS: [&str; 33] = [
	"title",
	"level",
	"minLevel",
	"races",
	"classes",
	"start",
	"end",
	"pre",
	"preAny",
	"preAll",
	"excl",
	"next",
	"objectives",
	"objectiveText",
	"zone",
	"xp",
	"skill",
	// The profession rank it needs (the Codex's `l<line>,<rank>`: Lookup's pick-up guides check it, #2752).
	"skillLevel",
	"event",
	"escort",
	// Handed in on the spot from the giver's window, never in the log (the server's QuestType 0).
	"direct",
	"breadcrumbFor",
	"breadcrumbs",
	// Seconds the quest allows once taken (the TDB's TimeAllowed; a Forever quest's from its text).
	"limit",
	// The item the quest hands over when it is taken (a kit, a staff, a bundle of candles to use).
	"sourceItem",
	// Quests whose being in the log or handed in proves this one done, for a quest the game never flags completed
	// (#2465: Seeking the Kor Gem once Kor's Fang is taken). The QuestDB's `doneBy`, read by the engine's questDone.
	"doneBy",
	// The set of quests the game offers one of at a time, the same name on each (#3601: Pix's weekly In Demand
	// quests). The Codex's `v<name>`: a pick-up guide takes such a quest as optional.
	"rotation",
	// The items the quest hands out at the turn-in, { items, choices, money } as the built quests have them: the
	// Codex makes each item's quest source from them (#4169: Forever's copies of the dungeon set quests, whose
	// Classic copies left the data with the only source of their tier 0.5 pieces).
	"rewards",
	// No recording or player report has shown the quest on Forever yet: kept in the data (Lookup shows it, marked "Not
	// seen on Forever yet"), and the data build drops the flag once a recording shows the quest (build.rs).
	"unseen",
	// Its giver offers it only once a letter has reached the character's mailbox in a capital city, which comes when
	// the character visits one after meeting its level and earlier quests (#5228: Fahrad's Fool Me Twice). The
	// Codex's `b`: an accept built from the Codex says so on its goal.
	"byLetter",
	// What kind of quest it is, one of the Codex's kinds (codex/questlog.rs KINDS), where the client's tables say wrong.
	"kind",
	// The AreaTable id the quest log files it under (QuestieDB's zoneOrSort): the Codex's logArea and logZone.
	"area",
	// The item that calls the quest's ender up wherever it is used (#5239: Talvash's Phial of Scrying, whose scrying
	// bowl takes Find the Gems). The Codex's `E<item>`: the hand-in guide hands it in where the player stands.
	"endItem",
];

struct Ck<'a> {
	out: Vec<Finding>,
	file: String,
	data: Option<&'a Tables>,
	/// Records the corrections create (they count as existing for references).
	created: rustc_hash::FxHashSet<(&'static str, String)>,
}

impl Ck<'_> {
	fn err(&mut self, at: impl Into<String>, m: impl Into<String>) {
		self.out.push(Finding { severity: "error", file: self.file.clone(), at: at.into(), message: m.into() });
	}
	fn warn(&mut self, at: impl Into<String>, m: impl Into<String>) {
		self.out.push(Finding { severity: "warning", file: self.file.clone(), at: at.into(), message: m.into() });
	}
	fn table(&self, kind: &str) -> Option<&V> {
		let d = self.data?;
		Some(match kind {
			"quests" => &d.quests,
			"npcs" => &d.npcs,
			"objects" => &d.objects,
			"items" => &d.items,
			_ => return None,
		})
	}
	/// Whether `kind` `id` exists (None: no data to tell).
	fn exists(&self, kind: &'static str, id: &str) -> Option<bool> {
		let t = self.table(kind)?;
		Some(t.get(id).truthy() || self.created.contains(&(kind, id.to_string())))
	}
	/// A reference to `kind` `id` must exist in the data (or be created by a correction).
	fn refers(&mut self, at: &str, kind: &'static str, v: &V) {
		if !is_id(v) {
			self.err(at, format!("{} must be a positive integer id", show(v)));
			return;
		}
		let id = num_str(v.num());
		if self.exists(kind, &id) == Some(false) {
			self.err(at, format!("no {} {id} in the data", singular(kind)));
		}
	}
	fn ids(&mut self, at: &str, kind: &'static str, v: &V) {
		if !v.is_arr() {
			self.err(at, "must be a list of ids");
			return;
		}
		for (i, x) in v.items().iter().enumerate() {
			self.refers(&format!("{at}[{i}]"), kind, x);
		}
	}
	fn note(&mut self, at: &str, e: &V) {
		if !has_text(&e.get("note")) {
			self.err(format!("{at}.note"), "every entry needs a note: what was wrong and how it was checked (an in-game check, a recording, a player report with its issue number, the game's data)");
		}
	}
	/// `source`: the independent evidence for the values an entry sets, `{ kind, ref }` or a list of them
	/// (kind one of SOURCE_KINDS, ref which table, field or issue). A fix without one belongs in the private
	/// overlay (data/local/corrections-private.json), not here.
	fn source(&mut self, at: &str, e: &V) {
		let s = e.get("source");
		let list = if s.is_arr() {
			s.items()
		} else if s.is_undef() {
			Vec::new()
		} else {
			vec![s.clone()]
		};
		if list.is_empty() {
			self.err(
				format!("{at}.source"),
				format!(
					"every entry needs a source: {{ kind, ref }} or a list of them, kind one of {} (a fix with no such source goes in data/local/corrections-private.json)",
					SOURCE_KINDS.join(", ")
				),
			);
			return;
		}
		for (i, x) in list.iter().enumerate() {
			let a = if s.is_arr() { format!("{at}.source[{i}]") } else { format!("{at}.source") };
			self.keys(&a, x, &["kind", "ref"]);
			if !x.get("kind").as_str().is_some_and(|k| SOURCE_KINDS.contains(&k)) {
				self.err(format!("{a}.kind"), format!("{} is none of {}", show(&x.get("kind")), SOURCE_KINDS.join(", ")));
			}
			if !has_text(&x.get("ref")) {
				self.err(format!("{a}.ref"), "ref says which table, field or issue");
			}
		}
	}
	fn keys(&mut self, at: &str, e: &V, allowed: &[&str]) {
		if !e.is_obj() {
			self.err(at, "must be an object");
			return;
		}
		for k in e.keys() {
			if !allowed.contains(&&*k) {
				self.err(format!("{at}.{k}"), format!("unknown key (allowed: {})", allowed.join(", ")));
			}
		}
	}
	fn section_ids(&mut self, at: &str, sec: &V) -> Vec<(String, V)> {
		if sec.is_undef() {
			return Vec::new();
		}
		if !sec.is_obj() {
			self.err(at, "must be an object keyed by id");
			return Vec::new();
		}
		let mut out = Vec::new();
		for (k, v) in sec.entries() {
			if !k.parse::<u64>().is_ok_and(|n| n > 0) {
				self.err(format!("{at}.{k}"), "keys are positive integer ids");
				continue;
			}
			out.push((k.to_string(), v));
		}
		out
	}
	fn spawns(&mut self, at: &str, add: &V) {
		if !add.is_obj() {
			self.err(at, "must be { \"<uiMapID>\": { f, pts } }");
			return;
		}
		for (map, v) in add.entries() {
			let a = format!("{at}.{map}");
			if !map.parse::<u64>().is_ok_and(|n| n > 0) {
				self.err(&a, "keys are uiMapIDs");
				continue;
			}
			if let Some(d) = self.data {
				if d.maps.is_obj() && !d.maps.get(&map).truthy() {
					self.warn(&a, format!("map {map} has no map frame in the data: its points cannot be placed"));
				}
			}
			self.keys(&a, &v, &["f", "pts", "more"]);
			if !matches!(v.get("f").as_str(), Some("e" | "l")) {
				self.err(format!("{a}.f"), "f is \"e\" (Classic frame) or \"l\" (Forever's)");
			}
			if !v.get("pts").is_arr() || v.get("pts").is_empty() {
				self.err(format!("{a}.pts"), "pts is a non-empty list of [x, y] map percentages");
				continue;
			}
			for (i, p) in v.get("pts").items().iter().enumerate() {
				if !point_ok(p) {
					self.err(format!("{a}.pts[{i}]"), format!("{} is not [x, y] with 0..100 map percentages", show(p)));
				}
			}
		}
	}
}

fn is_id(v: &V) -> bool {
	v.as_num().is_some_and(|n| n > 0.0 && n.fract() == 0.0)
}

fn point_ok(p: &V) -> bool {
	p.is_arr() && p.len() == 2 && p.items().iter().all(|x| x.as_num().is_some_and(|n| (0.0..=100.0).contains(&n)))
}

fn show(v: &V) -> String {
	let t = forge_guide::js::stringify(v, None);
	if t.len() > 60 {
		format!("{}…", &t[..t.char_indices().nth(57).map_or(t.len(), |(i, _)| i)])
	} else {
		t
	}
}

fn singular(kind: &str) -> &str {
	match kind {
		"quests" => "quest",
		"npcs" => "NPC",
		"objects" => "object",
		_ => "item",
	}
}

/// Keys written twice in one object (JSON keeps the last silently): (path, key).
fn duplicate_keys(text: &str) -> Vec<(String, String)> {
	let b = text.as_bytes();
	let mut out = Vec::new();
	// Per open container: is it an object, its keys, the key being read, the path.
	let mut stack: Vec<(bool, Vec<String>, Option<String>)> = Vec::new();
	let mut i = 0;
	let mut expect_key = false;
	while i < b.len() {
		match b[i] {
			b'{' => {
				stack.push((true, Vec::new(), None));
				expect_key = true;
			}
			b'[' => {
				stack.push((false, Vec::new(), None));
				expect_key = false;
			}
			b'}' | b']' => {
				stack.pop();
				expect_key = false;
			}
			b',' => expect_key = stack.last().is_some_and(|s| s.0),
			b'"' => {
				let start = i + 1;
				i += 1;
				while i < b.len() && b[i] != b'"' {
					if b[i] == b'\\' {
						i += 1;
					}
					i += 1;
				}
				if expect_key {
					let key = String::from_utf8_lossy(&b[start..i.min(b.len())]).into_owned();
					let path: Vec<String> = stack[..stack.len().saturating_sub(1)].iter().filter_map(|s| s.2.clone()).collect();
					if let Some(top) = stack.last_mut() {
						if top.1.contains(&key) {
							out.push((path.join("."), key.clone()));
						} else {
							top.1.push(key.clone());
						}
						top.2 = Some(key);
					}
					expect_key = false;
				}
			}
			_ => {}
		}
		i += 1;
	}
	out
}

fn parse_doc(ck: &mut Ck, text: &str) -> Option<V> {
	for (path, key) in duplicate_keys(text) {
		ck.err(if path.is_empty() { key.clone() } else { format!("{path}.{key}") }, "written twice in one object: only the last one counts");
	}
	match forge_guide::js::parse_json(text) {
		Ok(v) => Some(v),
		Err(e) => {
			ck.err("", format!("not valid JSON: {e}"));
			None
		}
	}
}

fn check_corrections(ck: &mut Ck, c: &V) {
	ck.keys("", c, &["_about", "quests", "npcs", "objects", "items", "mechanics"]);
	// Records the corrections create count as existing for the references below.
	for (id, e) in ck.section_ids("quests", &c.get("quests")) {
		if ck.exists("quests", &id) == Some(false) && quest_lacks(&e).is_empty() {
			ck.created.insert(("quests", id));
		}
	}
	for kind in ["npcs", "objects"] {
		for (id, e) in c.get(kind).entries() {
			if ck.exists(kind, &id) == Some(false) && spawner_lacks(&e).is_empty() {
				ck.created.insert((kind, id.to_string()));
			}
		}
	}
	for (id, e) in ck.section_ids("quests", &c.get("quests")) {
		let at = format!("quests.{id}");
		ck.keys(&at, &e, &["set", "remove", "source", "note"]);
		ck.note(&at, &e);
		ck.source(&at, &e);
		// A `remove: true` record's quest is absent from any build that applied it: the build takes it
		// out. Whether the sources still hold it (a stale record) is the build's call: its fixes ledger
		// marks such a record `redundant` ("no such quest in the merged data").
		let removes = matches!(e.get("remove"), V::Bool(true));
		if !removes && ck.exists("quests", &id) == Some(false) && !ck.created.contains(&("quests", id.clone())) {
			ck.err(&at, why(&quest_lacks(&e)).replace("no such record", &format!("no quest {id} in the data")));
		}
		// `remove: true` takes the quest out of the data; it stands alone, without `set`.
		if !e.get("remove").is_undef() {
			if !matches!(e.get("remove"), V::Bool(true)) {
				ck.err(format!("{at}.remove"), "remove is true (the quest is not in the game) or absent");
			}
			if !e.get("set").is_undef() {
				ck.err(&at, "a removed quest has no fields to set");
			}
			continue;
		}
		let set = e.get("set");
		if !set.is_obj() {
			ck.err(format!("{at}.set"), "set is an object of the fields to replace");
			continue;
		}
		for (k, v) in set.entries() {
			let a = format!("{at}.set.{k}");
			match &*k {
				"races" | "classes" | "xp" | "level" | "minLevel" | "zone" | "skill" | "skillLevel" | "event" | "limit" | "area" => {
					if !(v.is_nullish() || v.as_num().is_some_and(|n| n >= 0.0 && n.fract() == 0.0)) {
						ck.err(&a, format!("{} must be a whole number or null", show(&v)));
					}
				}
				"kind" => {
					if !v.as_str().is_some_and(|s| crate::codex::questlog::KINDS.contains(&s)) {
						ck.err(&a, format!("kind is one of {}", crate::codex::questlog::KINDS.join(", ")));
					}
				}
				"title" | "objectiveText" => {
					if !(v.is_str() || (k.as_ref() == "objectiveText" && v.is_nullish())) {
						ck.err(&a, "must be text");
					}
				}
				"escort" | "direct" | "unseen" | "byLetter" => {
					if !matches!(v, V::Bool(_)) {
						ck.err(&a, format!("{k} is true or false"));
					}
				}
				"start" | "end" => {
					let allowed: &[&str] = if &*k == "start" { &["npc", "object", "item"] } else { &["npc", "object"] };
					ck.keys(&a, &v, allowed);
					for (kk, table) in [("npc", "npcs"), ("object", "objects"), ("item", "items")] {
						if allowed.contains(&kk) && v.has(kk) {
							ck.ids(&format!("{a}.{kk}"), table, &v.get(kk));
						}
					}
				}
				"pre" | "preAny" | "preAll" | "excl" | "breadcrumbs" | "doneBy" => ck.ids(&a, "quests", &v),
				"rotation" => {
					if !(v.as_str().is_some_and(|s| !s.trim().is_empty()) || v.is_nullish()) {
						ck.err(&a, "rotation is the set's name (text) or null");
					}
				}
				"next" | "breadcrumbFor" => {
					if !v.is_nullish() {
						ck.refers(&a, "quests", &v);
					}
				}
				"sourceItem" | "endItem" => {
					if !v.is_nullish() {
						ck.refers(&a, "items", &v);
					}
				}
				"objectives" => {
					if !v.is_arr() {
						ck.err(&a, "objectives is a list");
						continue;
					}
					for (i, o) in v.items().iter().enumerate() {
						let oa = format!("{a}[{i}]");
						let table = match o.get("type").as_str() {
							Some("kill" | "talk") => "npcs",
							Some("object") => "objects",
							Some("item") => "items",
							Some("event") => "",
							_ => {
								ck.err(&oa, "type is kill, talk, object, item or event");
								continue;
							}
						};
						if !table.is_empty() {
							let t: &'static str = match table {
								"npcs" => "npcs",
								"objects" => "objects",
								_ => "items",
							};
							ck.refers(&format!("{oa}.id"), t, &o.get("id"));
						}
					}
				}
				"rewards" => {
					if !v.is_obj() {
						ck.err(&a, "rewards is { items, choices, money, rep }");
						continue;
					}
					ck.keys(&a, &v, &["items", "choices", "money", "rep"]);
					for kk in ["items", "choices"] {
						if v.has(kk) {
							ck.ids(&format!("{a}.{kk}"), "items", &v.get(kk));
						}
					}
					let m = v.get("money");
					if !(m.is_nullish() || m.as_num().is_some_and(|n| n >= 0.0 && n.fract() == 0.0)) {
						ck.err(format!("{a}.money"), format!("{} must be a whole number or null", show(&m)));
					}
					// Reputation rewards, for `forge data publish`'s quest_reward rows.
					let rep = v.get("rep");
					if v.has("rep") && !rep.is_arr() {
						ck.err(format!("{a}.rep"), "rep is a list of { faction, count }");
					}
					for (i, r) in rep.items().iter().enumerate() {
						let whole = |x: V| x.as_num().filter(|n| n.fract() == 0.0);
						if !(whole(r.get("faction")).is_some_and(|n| n > 0.0) && whole(r.get("count")).is_some_and(|n| n != 0.0)) {
							ck.err(format!("{a}.rep[{i}]"), "a reputation reward is { faction, count }: whole numbers, faction above 0, count not 0");
						}
					}
				}
				_ => ck.err(&a, format!("not a quest field (fields: {})", QUEST_FIELDS.join(", "))),
			}
		}
		// A quest that is both its own prerequisite or excludes itself.
		for k in ["pre", "preAny", "preAll", "excl"] {
			if set.get(k).items().iter().any(|x| num_str(x.num()) == id) {
				ck.err(format!("{at}.set.{k}"), format!("quest {id} cannot list itself"));
			}
		}
		// A prerequisite this correction sets that is also one of the quest's breadcrumbs (its `breadcrumbs`, or the
		// other quest's `breadcrumbFor`, as the correction or else the data has them): every prerequisite reader
		// drops breadcrumbs (forge-guide prereqs), so it never blocks (#1490: The Great Outdoors after The Adventurer).
		let found: Vec<(String, String)> = {
			let data_q = |q: &str| ck.table("quests").map(|t| t.get(q)).unwrap_or(V::Undef);
			let field = |q: &str, f: &str| {
				let cs = c.get("quests").get(q).get("set");
				if cs.has(f) {
					cs.get(f)
				} else {
					data_q(q).get(f)
				}
			};
			let crumbs: Vec<String> = field(&id, "breadcrumbs").items().iter().map(|x| num_str(x.num())).collect();
			let mut out = Vec::new();
			for k in ["pre", "preAny", "preAll"] {
				for p in set.get(k).items().iter().map(|x| num_str(x.num())) {
					let how = if crumbs.contains(&p) {
						Some(format!("quest {id}'s `breadcrumbs` list it"))
					} else if num_str(field(&p, "breadcrumbFor").num()) == id {
						Some(format!("its `breadcrumbFor` is {id}"))
					} else {
						None
					};
					if let Some(how) = how {
						out.push((format!("{at}.set.{k}"), format!("quest {p} is a prerequisite and a breadcrumb ({how}): breadcrumbs never block, so this prerequisite is dropped. A real prerequisite: set `breadcrumbs` without it here and `breadcrumbFor` null on quest {p}; only a breadcrumb: leave it out of {k}")));
					}
				}
			}
			out
		};
		for (a, m) in found {
			ck.warn(a, m);
		}
	}
	for kind in ["npcs", "objects"] {
		for (id, e) in ck.section_ids(kind, &c.get(kind)) {
			let at = format!("{kind}.{id}");
			ck.keys(&at, &e, &["set", "addSpawns", "source", "note"]);
			ck.note(&at, &e);
			ck.source(&at, &e);
			let k: &'static str = if kind == "npcs" { "npcs" } else { "objects" };
			if ck.exists(k, &id) == Some(false) && !ck.created.contains(&(k, id.clone())) {
				ck.err(&at, why(&spawner_lacks(&e)).replace("no such record", &format!("no {} {id} in the data", singular(kind))));
			}
			let set = e.get("set");
			if set.truthy() {
				for (f, v) in set.entries() {
					let a = format!("{at}.set.{f}");
					match (&*f, kind) {
						("rank", "npcs") if !v.as_num().is_some_and(|n| (0.0..=4.0).contains(&n) && n.fract() == 0.0) => {
							ck.err(&a, "rank is 0 (normal), 1 (elite), 2 (rare elite), 3 (boss) or 4 (rare)")
						}
						("lock", "objects") => {
							ck.keys(&a, &v, &["item"]);
							ck.refers(&format!("{a}.item"), "items", &v.get("item"));
						}
						("name", _) if !v.is_str() => ck.err(&a, "must be text"),
						("subName", _) if !(v.is_str() || v.is_nullish()) => ck.err(&a, "must be text or null"),
						// The quest after which the NPC sells (#3138: Zorbin Fandazzle once Zapped Giants is done).
						("vendorAfter", "npcs") => {
							if !v.is_nullish() {
								ck.refers(&a, "quests", &v);
							}
						}
						// Seen only by a dead character (#558: Franclorn Forgewright at Forgewright's Tomb).
						("ghostOnly", "npcs") if !matches!(v, V::Bool(_)) => ck.err(&a, "ghostOnly is true or false"),
						("spawns", _) => ck.spawns(&a, &v),
						_ => {}
					}
				}
			}
			if e.has("addSpawns") {
				ck.spawns(&format!("{at}.addSpawns"), &e.get("addSpawns"));
			}
		}
	}
	for (id, e) in ck.section_ids("items", &c.get("items")) {
		let at = format!("items.{id}");
		ck.keys(&at, &e, &["removeDrops", "addDrops", "dropRequires", "removeVendors", "source", "note"]);
		ck.note(&at, &e);
		ck.source(&at, &e);
		if ck.exists("items", &id) == Some(false) {
			ck.err(&at, format!("no item {id} in the data (an item correction only changes the sources of an item the data has)"));
		}
		for field in ["removeDrops", "addDrops"] {
			let rd = e.get(field);
			if rd.is_undef() {
				continue;
			}
			ck.keys(&format!("{at}.{field}"), &rd, &["npc", "object"]);
			for (k, t) in [("npc", "npcs"), ("object", "objects")] {
				if rd.has(k) {
					ck.ids(&format!("{at}.{field}.{k}"), t, &rd.get(k));
				}
			}
		}
		if e.has("removeVendors") {
			ck.ids(&format!("{at}.removeVendors"), "npcs", &e.get("removeVendors"));
		}
		if e.has("dropRequires") {
			let requires = e.get("dropRequires");
			ck.keys(&format!("{at}.dropRequires"), &requires, &["npc", "object"]);
			for (kind, table) in [("npc", "npcs"), ("object", "objects")] {
				let a = format!("{at}.dropRequires.{kind}");
				for (source, quests) in ck.section_ids(&a, &requires.get(kind)) {
					let a = format!("{a}.{source}");
					let source_id = V::Num(source.parse().unwrap());
					ck.refers(&a, table, &source_id);
					let added = e.get("addDrops").get(kind).items().iter().any(|v| v.strict_eq(&source_id));
					let removed = e.get("removeDrops").get(kind).items().iter().any(|v| v.strict_eq(&source_id));
					let absent = ck.data.is_some_and(|d| d.items.get(&id).get("drops").get(kind).get(&source).is_undef());
					if removed || (absent && !added) {
						ck.err(&a, format!("{kind} {source} must be a drop source of item {id} (or be added by addDrops)"));
					}
					ck.ids(&a, "quests", &quests);
					let ids = quests.items();
					for (n, q) in ids.iter().enumerate() {
						if ids[..n].iter().any(|v| v.strict_eq(q)) {
							ck.err(format!("{a}[{n}]"), "quest is listed twice");
						}
					}
				}
			}
		}
	}
}

fn kind_ok(ck: &mut Ck, at: &str, k: &V) {
	match k.as_str() {
		None => ck.err(at, "kind is required"),
		Some(k) if !KINDS.contains(&k) => ck.warn(at, format!("{k} is not a kind the build knows ({}); it is kept but nothing reads it", KINDS.join(", "))),
		_ => {}
	}
}

fn check_mechanics(ck: &mut Ck, m: &V, corrections: Option<&V>) {
	ck.keys("", m, &["_about", "schema", "quests", "corrections"]);
	if m.has("corrections") {
		ck.err("corrections", format!("mechanics corrections live in {DIR}/mechanics.json"));
	}
	if m.get("schema").num() != 1.0 {
		ck.err("schema", "schema is 1");
	}
	for (id, e) in ck.section_ids("quests", &m.get("quests")) {
		let at = format!("quests.{id}");
		ck.keys(&at, &e, &["kinds", "params", "steps", "note"]);
		ck.note(&at, &e);
		if ck.exists("quests", &id) == Some(false) {
			ck.err(&at, format!("no quest {id} in the data"));
		}
		let mut own: Vec<String> = Vec::new();
		for (i, k) in e.get("kinds").items().iter().enumerate() {
			let a = format!("{at}.kinds[{i}]");
			ck.keys(&a, k, &["kind", "confidence"]);
			kind_ok(ck, &format!("{a}.kind"), &k.get("kind"));
			if !matches!(k.get("confidence").as_str(), None | Some("high" | "medium" | "low")) {
				ck.err(format!("{a}.confidence"), "confidence is high, medium or low");
			}
			let kn = k.get("kind").to_js_string();
			if own.contains(&kn) {
				ck.err(&a, format!("{kn} is listed twice"));
			}
			own.push(kn);
		}
		for (i, p) in e.get("params").items().iter().enumerate() {
			let a = format!("{at}.params[{i}]");
			kind_ok(ck, &format!("{a}.kind"), &p.get("kind"));
			let kn = p.get("kind").to_js_string();
			if !own.contains(&kn) {
				ck.warn(&a, format!("{kn} is not in this entry's kinds: the params apply only when another layer keeps that kind"));
			}
			for f in ["npc", "after"] {
				if p.has(f) {
					ck.refers(&format!("{a}.{f}"), if f == "npc" { "npcs" } else { "quests" }, &p.get(f));
				}
			}
			if p.has("item") && !p.get("item").is_nullish() {
				ck.refers(&format!("{a}.item"), "items", &p.get("item"));
			}
			// The same kind and item in the corrections' mechanics: the correction wins.
			let item = p.get("item");
			if corrections.is_some_and(|c| c.get("mechanics").get(&id).get("params").items().iter().any(|x| x.get("kind").to_js_string() == kn && x.get("item").to_js_string() == item.to_js_string()))
			{
				ck.warn(&a, format!("{DIR}/mechanics.json {id} also sets {kn}: the correction wins"));
			}
		}
		let mut ns: Vec<String> = Vec::new();
		for (i, st) in e.get("steps").items().iter().enumerate() {
			let a = format!("{at}.steps[{i}]");
			ck.keys(&a, st, &["n", "action", "target", "raises", "item", "count", "place", "fact", "confidence"]);
			if !is_id(&st.get("n")) {
				ck.err(format!("{a}.n"), "n is the step's number (1, 2, ...)");
			} else {
				let n = num_str(st.get("n").num());
				if ns.contains(&n) {
					ck.err(format!("{a}.n"), format!("step {n} is listed twice"));
				}
				ns.push(n);
			}
			if !has_text(&st.get("action")) {
				ck.err(format!("{a}.action"), "action is required (accept, kill, use, summon, escort, interact, buy, make, collect, turnin, ...)");
			}
			if !has_text(&st.get("fact")) {
				ck.err(format!("{a}.fact"), "fact is required: the step in our own words");
			}
			let t = st.get("target");
			if t.truthy() {
				let table = match t.get("type").as_str() {
					Some("npc") => Some("npcs"),
					Some("object") => Some("objects"),
					Some("item") => Some("items"),
					_ => None,
				};
				match table {
					Some(tb) if !t.get("id").is_nullish() => ck.refers(&format!("{a}.target.id"), tb, &t.get("id")),
					Some(_) => {}
					None => ck.err(format!("{a}.target.type"), "target type is npc, object or item"),
				}
			}
			// What rises where the step's target dies (#4745: a Darrowshire Spirit from each ghoul and flayer).
			let r = st.get("raises");
			if r.truthy() {
				if r.get("type").as_str() != Some("npc") || !is_id(&r.get("id")) {
					ck.err(format!("{a}.raises"), "raises is { type: \"npc\", id }: the creature that rises where the target dies");
				} else {
					ck.refers(&format!("{a}.raises.id"), "npcs", &r.get("id"));
				}
				if t.get("type").as_str() != Some("npc") {
					ck.err(format!("{a}.raises"), "raises needs a target of type npc: the creature whose death raises it");
				}
			}
			let it = st.get("item");
			if it.truthy() && !it.get("id").is_nullish() {
				ck.refers(&format!("{a}.item.id"), "items", &it.get("id"));
			}
			let pl = st.get("place");
			if pl.truthy() {
				if !is_id(&pl.get("map")) || !point_ok(&arr(vec![pl.get("x"), pl.get("y")])) {
					ck.err(format!("{a}.place"), "place is { map, x, y, f } (uiMapID, map percentages)");
				}
				if !matches!(pl.get("f").as_str(), None | Some("e" | "l")) {
					ck.err(format!("{a}.place.f"), "f is \"e\" (Classic frame) or \"l\" (Forever's)");
				}
			}
			if !matches!(st.get("confidence").as_str(), None | Some("high" | "medium" | "low")) {
				ck.err(format!("{a}.confidence"), "confidence is high, medium or low");
			}
		}
	}
}

/// The corrections' `mechanics` section: { "<quest id>": { params, steps, source, note } }.
fn check_mechanics_corrections(ck: &mut Ck, c: &V) {
	for (id, e) in ck.section_ids("mechanics", &c.get("mechanics")) {
		let at = format!("mechanics.{id}");
		ck.keys(&at, &e, &["params", "steps", "source", "note"]);
		ck.note(&at, &e);
		ck.source(&at, &e);
		if ck.exists("quests", &id) == Some(false) {
			ck.err(&at, format!("no quest {id} in the data: the mechanics correction applies to nothing"));
		}
		for (i, p) in e.get("params").items().iter().enumerate() {
			kind_ok(ck, &format!("{at}.params[{i}].kind"), &p.get("kind"));
		}
		for (n, st) in e.get("steps").entries() {
			if !n.parse::<u64>().is_ok_and(|x| x > 0) {
				ck.err(format!("{at}.steps.{n}"), "steps are keyed by their number n");
			}
			ck.keys(&format!("{at}.steps.{n}"), &st, &["set"]);
		}
	}
}

/// v1's deliberate orders: the keys the routes stage reads, and the quests each rule names.
fn check_deliberate(ck: &mut Ck, d: &V) {
	ck.keys("", d, &["about", "pairs", "notes", "never", "keep", "southward", "together", "after", "stay", "optional", "group"]);
	for sec in ["pairs", "together", "after"] {
		for (i, p) in d.get(sec).items().iter().enumerate() {
			for side in ["a", "b"] {
				let s = p.get(side);
				let a = format!("{sec}[{i}].{side}");
				if s.is_arr() && s.len() >= 2 && matches!(s.items()[0].as_str(), Some("accept" | "task" | "turnin")) {
					ck.refers(&format!("{a}[1]"), "quests", &s.items()[1]);
				} else {
					ck.err(a, format!("{} is not [accept|task|turnin, quest, ...]", show(&s)));
				}
			}
			// (An optional side: the record holds for that faction's routes only.)
			let f = p.get("faction");
			if !(f.is_undef() || matches!(f.as_str(), Some("Alliance" | "Horde"))) {
				ck.err(format!("{sec}[{i}].faction"), format!("{} is not Alliance or Horde", show(&f)));
			}
		}
	}
	for sec in ["never", "keep", "optional"] {
		for (i, e) in d.get(sec).items().iter().enumerate() {
			ck.refers(&format!("{sec}[{i}].q"), "quests", &e.get("q"));
		}
	}
	// Group records (forge-sim group.rs): {q, size 1-5, why}.
	for (i, e) in d.get("group").items().iter().enumerate() {
		let a = format!("group[{i}]");
		ck.keys(&a, e, &["q", "size", "why"]);
		ck.refers(&format!("{a}.q"), "quests", &e.get("q"));
		let size = e.get("size").num();
		if !(size.fract() == 0.0 && (1.0..=5.0).contains(&size)) {
			ck.err(format!("{a}.size"), "size is the group the quest wants, a whole number from 1 (soloable elite) to 5 (never taken)");
		}
		if !has_text(&e.get("why")) {
			ck.err(format!("{a}.why"), "why is required: the facts behind the size, with their source");
		}
	}
}

fn check_overrides(ck: &mut Ck, o: &V) {
	ck.keys("", o, &["about", "_about", "include", "skip", "revert", "pairs", "leftout"]);
	let step = |ck: &mut Ck, a: &str, s: &V, task: bool| {
		let ok = s.is_arr() && (s.len() == 2 || (task && s.len() == 3)) && matches!(s.items()[0].as_str(), Some("accept" | "task" | "turnin"));
		if !ok {
			ck.err(a, format!("{} is not [accept|task|turnin, quest{}]", show(s), if task { ", task index?" } else { "" }));
			return None;
		}
		ck.refers(&format!("{a}[1]"), "quests", &s.items()[1]);
		Some(num_str(s.items()[1].num()))
	};
	let mut included: Vec<(String, String, bool)> = Vec::new();
	let mut skipped: Vec<(String, String, bool)> = Vec::new();
	for (sec, allowed) in [("include", &["q", "after", "reason", "issue"][..]), ("skip", &["q", "reason", "issue", "faction"][..])] {
		let list = o.get(sec);
		if !list.is_undef() && !list.is_arr() {
			ck.err(sec, "must be a list");
			continue;
		}
		for (i, e) in list.items().iter().enumerate() {
			let a = format!("{sec}[{i}]");
			ck.keys(&a, e, allowed);
			ck.refers(&format!("{a}.q"), "quests", &e.get("q"));
			if !has_text(&e.get("reason")) {
				ck.err(format!("{a}.reason"), "reason is required: why the route must (not) take it");
			}
			if e.has("after") {
				step(ck, &format!("{a}.after"), &e.get("after"), false);
			}
			// (A skip may hold for one side's routes only.)
			let f = e.get("faction");
			if !(f.is_undef() || matches!(f.as_str(), Some("Alliance" | "Horde"))) {
				ck.err(format!("{a}.faction"), format!("{} is not Alliance or Horde", show(&f)));
			}
			let q = num_str(e.get("q").num());
			let mine = if sec == "include" { &mut included } else { &mut skipped };
			if mine.iter().any(|(x, _, _)| *x == q) {
				ck.warn(&a, format!("quest {q} is already in {sec}"));
			}
			mine.push((q, a, !f.is_undef()));
		}
	}
	// A skip held for one side's routes leaves an include for the other side standing (Zamek's Distraction
	// 1191: included for the Horde, skipped for the Alliance with its parent 1190).
	for (q, a, _) in &included {
		if let Some((_, b, _)) = skipped.iter().find(|(x, _, one_side)| x == q && !one_side) {
			ck.err(a, format!("quest {q} is both included and skipped ({b})"));
		}
	}
	for (i, e) in o.get("revert").items().iter().enumerate() {
		let a = format!("revert[{i}]");
		ck.keys(&a, e, &["s", "q", "edit", "reason", "issue"]);
		if !has_text(&e.get("reason")) {
			ck.err(format!("{a}.reason"), "reason is required");
		}
		let q = if e.has("s") {
			step(ck, &format!("{a}.s"), &e.get("s"), true)
		} else if e.has("q") {
			if !matches!(e.get("edit").as_str(), Some("drop" | "insert")) {
				ck.err(format!("{a}.edit"), "with q, edit is \"drop\" or \"insert\"");
			}
			ck.refers(&format!("{a}.q"), "quests", &e.get("q"));
			Some(num_str(e.get("q").num()))
		} else {
			ck.err(&a, "a revert names a step (s) or a quest (q, edit)");
			None
		};
		if let Some(q) = q {
			if e.get("edit").as_str() != Some("insert") {
				if let Some((_, b, _)) = skipped.iter().find(|(x, _, _)| *x == q) {
					ck.err(&a, format!("quest {q} is skipped ({b}): reverting its step keeps nothing"));
				}
			}
		}
	}
	for (i, p) in o.get("pairs").items().iter().enumerate() {
		let a = format!("pairs[{i}]");
		ck.keys(&a, p, &["a", "b", "why", "source", "applied", "faction"]);
		step(ck, &format!("{a}.a"), &p.get("a"), false);
		step(ck, &format!("{a}.b"), &p.get("b"), false);
		// (A pair may hold for one side's routes only: the planner, the writer and the judge read it.)
		let f = p.get("faction");
		if !(f.is_undef() || matches!(f.as_str(), Some("Alliance" | "Horde"))) {
			ck.err(format!("{a}.faction"), format!("{} is not Alliance or Horde", show(&f)));
		}
	}
	// Second-visit accepts left out on purpose (forge guide lint, forge-guide revisit.rs): {q, guide, reason, issue}.
	let leftout = o.get("leftout");
	if !leftout.is_undef() && !leftout.is_arr() {
		ck.err("leftout", "must be a list");
	}
	let mut named: Vec<(String, String)> = Vec::new();
	for (i, e) in leftout.items().iter().enumerate() {
		let a = format!("leftout[{i}]");
		ck.keys(&a, e, &["q", "guide", "reason", "issue"]);
		ck.refers(&format!("{a}.q"), "quests", &e.get("q"));
		if !has_text(&e.get("guide")) {
			ck.err(format!("{a}.guide"), "guide is required: the id of the guide whose accept stays out");
		}
		if !has_text(&e.get("reason")) {
			ck.err(format!("{a}.reason"), "reason is required: why the guide does not bring the prerequisite back");
		}
		let k = (e.get("guide").to_js_string(), num_str(e.get("q").num()));
		if named.contains(&k) {
			ck.warn(&a, format!("quest {} in \"{}\" is already in leftout", k.1, k.0));
		}
		named.push(k);
	}
}

/// Checks an edit of the data files contributors change: their shape, that the ids they name exist
/// in the built data (or are created by a correction), and conflicts within and between them.
pub fn check(inp: &CheckInputs) -> Vec<Finding> {
	let mut out = Vec::new();
	let mut corrections = None;
	if let Some((label, text)) = inp.corrections {
		let mut ck = Ck { out: Vec::new(), file: label.into(), data: inp.data, created: Default::default() };
		if let Some(c) = parse_doc(&mut ck, text) {
			check_corrections(&mut ck, &c);
			check_mechanics_corrections(&mut ck, &c);
			corrections = Some(c);
		}
		out.extend(ck.out);
	}
	if let Some((label, text)) = inp.mechanics {
		let mut ck = Ck { out: Vec::new(), file: label.into(), data: inp.data, created: Default::default() };
		if let Some(m) = parse_doc(&mut ck, text) {
			check_mechanics(&mut ck, &m, corrections.as_ref());
		}
		out.extend(ck.out);
	}
	if let Some((label, text)) = inp.route_fixes {
		let mut ck = Ck { out: Vec::new(), file: label.into(), data: inp.data, created: Default::default() };
		if let Some(d) = parse_doc(&mut ck, text) {
			ck.keys("", &d, &["about", "_about", "deliberate", "overrides"]);
			for (sec, f) in [("deliberate", check_deliberate as fn(&mut Ck, &V)), ("overrides", check_overrides)] {
				let from = ck.out.len();
				f(&mut ck, &d.get(sec));
				for x in &mut ck.out[from..] {
					x.at = if x.at.is_empty() { sec.to_string() } else { format!("{sec}.{}", x.at) };
				}
			}
		}
		out.extend(ck.out);
	}
	if let Some((label, text)) = inp.places {
		let mut ck = Ck { out: Vec::new(), file: label.into(), data: inp.data, created: Default::default() };
		if let Some(d) = parse_doc(&mut ck, text) {
			check_places(&mut ck, &d);
		}
		out.extend(ck.out);
	}
	if let Some((label, text)) = inp.guide_fixes {
		let mut ck = Ck { out: Vec::new(), file: label.into(), data: inp.data, created: Default::default() };
		if let Some(d) = parse_doc(&mut ck, text) {
			check_guide_fixes(&mut ck, &d);
		}
		out.extend(ck.out);
	}
	out
}

/// A fix record's envelope: a unique `id`, `note`, `source`, an optional `issue`/`pr` number and
/// `faction` (Alliance or Horde: the record holds for that side's routes only).
fn check_record(ck: &mut Ck, at: &str, r: &V, ids: &mut rustc_hash::FxHashSet<String>) {
	let f = r.get("faction");
	if !(f.is_undef() || matches!(f.as_str(), Some("Alliance" | "Horde"))) {
		ck.err(format!("{at}.faction"), format!("{} is not Alliance or Horde", show(&f)));
	}
	match r.get("id").as_str() {
		Some(id) if !id.trim().is_empty() => {
			if !ids.insert(id.to_string()) {
				ck.err(format!("{at}.id"), format!("id {id:?} is used twice"));
			}
		}
		_ => ck.err(format!("{at}.id"), "every record needs an id (`<issue>-<slug>`)"),
	}
	ck.note(at, r);
	ck.source(at, r);
	for k in ["issue", "pr"] {
		let v = r.get(k);
		if !v.is_undef() && !is_id(&v) {
			ck.err(format!("{at}.{k}"), format!("{} must be an issue or pull request number", show(&v)));
		}
	}
}

/// The quest's objective count (None: no data, or the quest is unknown).
fn objectives(ck: &Ck, q: &V) -> Option<usize> {
	let t = ck.table("quests")?;
	let rec = t.get(&num_str(q.num()));
	rec.truthy().then(|| rec.get("objectives").len())
}

/// A map and frame of a place: `map` a uiMapID with a frame, `frame` era or live.
fn check_map(ck: &mut Ck, at: &str, v: &V) {
	let map = v.get("map");
	if !is_id(&map) {
		ck.err(format!("{at}.map"), format!("{} must be a uiMapID", show(&map)));
	} else if ck.data.is_some_and(|d| !d.maps.get(&num_str(map.num())).truthy()) {
		ck.err(format!("{at}.map"), format!("map {} has no map frame (map-frames.json)", num_str(map.num())));
	}
	let f = v.get("frame");
	if !(f.is_undef() || matches!(f.as_str(), Some("era" | "live"))) {
		ck.err(format!("{at}.frame"), format!("{} is not era or live", show(&f)));
	} else if f.as_str() != Some("live") && is_id(&map) && ck.data.is_some_and(|d| d.maps.get(&num_str(map.num())).truthy() && !d.era_maps.get(&num_str(map.num())).truthy()) {
		ck.err(format!("{at}.frame"), format!("map {} has no Era bounds: its coordinates are live (`\"frame\": \"live\"`)", num_str(map.num())));
	}
}

fn check_xy(ck: &mut Ck, at: &str, x: &V, y: &V) {
	for (k, v) in [("x", x), ("y", y)] {
		if !v.as_num().is_some_and(|n| (0.0..=100.0).contains(&n)) {
			ck.err(format!("{at}.{k}"), format!("{} must be a map coordinate, 0 to 100", show(v)));
		}
	}
}

/// data/places.json: `{ about, places: [{ id, quest, objective: N | "giver" | "ender" | "complete", write?, label?, at: {
/// map, x, y, frame } | path: { map, frame, points: [[x, y], ...] }, note, source, issue, pr }] }`. `label`: the
/// objective's goal text. `"complete"`: the quest's `complete` line itself (#4095).
fn check_places(ck: &mut Ck, d: &V) {
	ck.keys("", d, &["about", "_about", "places"]);
	let list = d.get("places");
	if !list.is_arr() {
		ck.err("places", "must be a list");
		return;
	}
	let mut ids = rustc_hash::FxHashSet::default();
	let mut slots: Vec<(String, String)> = Vec::new();
	for (i, r) in list.items().iter().enumerate() {
		let at = format!("places[{i}]");
		ck.keys(&at, r, &["id", "quest", "objective", "write", "label", "at", "path", "faction", "note", "source", "issue", "pr"]);
		let write = r.get("write");
		if !(write.is_undef() || matches!(write, V::Bool(_))) {
			ck.err(format!("{at}.write"), "write is true or false");
		}
		if write.truthy() && !is_id(&r.get("objective")) {
			ck.err(format!("{at}.write"), "only an objective (a number) gets its own goal line");
		}
		let label = r.get("label");
		if !label.is_undef() && (label.as_str().is_none_or(|s| s.trim().is_empty() || s.contains('"')) || !is_id(&r.get("objective"))) {
			ck.err(format!("{at}.label"), "a label is an objective's (a number's) goal text, without quotes");
		}
		check_record(ck, &at, r, &mut ids);
		ck.refers(&format!("{at}.quest"), "quests", &r.get("quest"));
		let o = r.get("objective");
		match o.as_str() {
			Some("giver" | "ender" | "complete") => {}
			Some(s) => ck.err(format!("{at}.objective"), format!("{s:?}: an objective number, \"giver\", \"ender\" or \"complete\"")),
			None if is_id(&o) => {
				if let Some(n) = objectives(ck, &r.get("quest")) {
					if o.num() as usize > n.max(1) {
						ck.err(format!("{at}.objective"), format!("quest {} has {n} objective(s)", num_str(r.get("quest").num())));
					}
				}
			}
			None => ck.err(format!("{at}.objective"), format!("{}: an objective number, \"giver\", \"ender\" or \"complete\"", show(&o))),
		}
		let (pt, path) = (r.get("at"), r.get("path"));
		match (pt.is_undef(), path.is_undef()) {
			(false, true) => {
				ck.keys(&format!("{at}.at"), &pt, &["map", "x", "y", "frame"]);
				check_map(ck, &format!("{at}.at"), &pt);
				check_xy(ck, &format!("{at}.at"), &pt.get("x"), &pt.get("y"));
			}
			(true, false) => {
				ck.keys(&format!("{at}.path"), &path, &["map", "frame", "points"]);
				check_map(ck, &format!("{at}.path"), &path);
				let pts = path.get("points");
				if !pts.is_arr() || pts.len() < 2 {
					ck.err(format!("{at}.path.points"), "a path is a list of two or more [x, y] points");
				}
				for (j, p) in pts.items().iter().enumerate() {
					if !(p.is_arr() && p.len() == 2) {
						ck.err(format!("{at}.path.points[{j}]"), format!("{} is not [x, y]", show(p)));
						continue;
					}
					check_xy(ck, &format!("{at}.path.points[{j}]"), &p.items()[0], &p.items()[1]);
				}
			}
			(true, true) if write.truthy() || !label.is_undef() => {}
			_ => ck.err(&at, "a place has either `at` (a point) or `path` (or neither, with `write: true` or a `label`)"),
		}
		let slot = format!("quest {} objective {}{}", num_str(r.get("quest").num()), stringify(&o, None), r.get("faction").as_str().map_or(String::new(), |f| format!(" ({f})")));
		let id = r.get("id").as_str().unwrap_or("?").to_string();
		if let Some((_, other)) = slots.iter().find(|(s, _)| *s == slot) {
			ck.err(&at, format!("{slot} is placed by {other} too: one place per objective"));
		}
		slots.push((slot, id));
	}
}

/// A top-level guide-fix condition uses this subset of the guide's step predicates.
fn check_guide_when(ck: &mut Ck, at: &str, when: &V) {
	let text = when.as_str().filter(|w| !w.contains(['\r', '\n'])).unwrap_or("");
	let parsed = forge_guide::when::parse_when(text);
	if let Ok(p) = parsed {
		let kind = p.get("k");
		match kind.as_str() {
			Some("level") if text.starts_with("level>=") && !text.contains('+') && p.get("n").num() >= 2.0 => return,
			Some("onquest") if text.strip_prefix("onquest ").is_some_and(|list| list.split(',').all(|q| q.trim().parse::<u32>().is_ok())) => {
				for q in p.get("q").items() {
					ck.refers(at, "quests", &q);
				}
				return;
			}
			Some("group" | "complete" | "turnedin") => {
				ck.refers(at, "quests", &p.get("q"));
				return;
			}
			Some("has") => {
				ck.refers(at, "items", &p.get("item"));
				return;
			}
			Some("knows") => return,
			// A standing with a faction (#5435: Kernda takes the Timbermaw totems from Neutral), as the
			// guides' own `when rep "Timbermaw Hold" Neutral`.
			Some("rep") if !text.starts_with('!') => return,
			_ => {}
		}
	}
	ck.err(
		at,
		format!("{}: `level>=N` (levels 2 to 60, including fractional progress), `onquest Q[,Q...]`, `[!]complete Q`, `[!]turnedin Q`, `[!]knows S`, `[!]group Q`, `[!]has I [xN]` or `rep <Faction> <Standing>`", show(when)),
	);
}

/// data/guide-fixes.json: `{ about, fixes: [{ id, at: { quest, goal: accept | turnin | complete |
/// objective, objective? }, tip | goalNote | optional: true | level (after?, only?) | along: false | early | when, note, source, issue, pr }] }`. `along: false` (an
/// objective goal only): the writer never lists the objective "on the way" before its step. `after: true`
/// (a level gate only): the gate goes right after the anchor goal, not before it. `only` (a level gate only): a
/// class or race list the gate holds (`level N only Priest`), the others pass. `early: { after: { quest, goal:
/// accept | turnin }, title, when?, tip? }` (an accept only): an `along until` step right after the step of `after`
/// lists the quest's accept and objectives on the way to its own step (`when`: a predicate, e.g. `level>=5`).
/// `when: "level>=N"`: the goal's step shows only from that level (optional work above the level the route
/// plays it at, #977); `when: "onquest Q[,Q...]"`: only while one of the quests is in the log; `when: "[!]knows S"`:
/// only while the character knows (or, with `!`, does not know) spell S (#1867: a camp item already learned);
/// `when: "[!]complete Q"` / `"[!]turnedin Q"`: only while quest Q is (or is not) ready to hand in / handed in (#1952);
/// `when: "rep <Faction> <Standing>"`: only from that standing (#5435: Kernda takes the Timbermaw totems from Neutral). `at: { guide,
/// goal: fly, fly }` (a `when` only, #1676): the flight step `fly "<fly>"` of that guide (`guide` its id), e.g.
/// a trip only those quests need. `background: { title, tip?, mobs: [npc], mention?, finish: { title, tip?, map, x, y } }`
/// (an objective only, #1135): a zone-wide, slow collection: the writer lists the objective on the way
/// (an `along until … background` step right after the quest's accept) until the step that hands the
/// quest in, puts a finish step at `finish` right before it (passed at once when the count is reached),
/// and gives each step in between whose points lie near a spawn of `mobs` the tip `mention`.
/// `races: "all" | "<race>,<race>"` (alone on its record): the race part of the anchored goal lines'
/// own `only` lists (`all` drops it; classes stay); `at: { quest, goal: quest }` anchors it on every
/// goal line of the quest, and then no other `races` record names the quest. Three kinds move what a
/// step holds, each alone on its record: `follows: { quest, goal, objective? }` (the anchored goal line
/// right after that goal's line), `split: { title, tip? }` (the anchored goal and the lines after it in
/// its step become a step of their own) and `step: { after: { quest, goal, objective? }, guide?,
/// copy?: true, way?: true, tip? }` (the anchored goal's whole step, or a copy, right after `after`'s
/// step in the guide `guide` names). `way: { at: { map, x, y, frame? }, label?, title? }` (alone): the
/// end of the walk right before the anchored goal's step. `rows: { before?: [line], after?: [line] }`
/// (alone, check_rows): goal lines right before and after the anchored goal line, an action a tip used to
/// describe. `at.guide` narrows any record to the guide with that id.
fn check_guide_fixes(ck: &mut Ck, d: &V) {
	ck.keys("", d, &["about", "_about", "fixes"]);
	let list = d.get("fixes");
	if !list.is_arr() {
		ck.err("fixes", "must be a list");
		return;
	}
	let mut ids = rustc_hash::FxHashSet::default();
	let mut slots: Vec<(String, String)> = Vec::new();
	// (Per quest with `races` records: whether one is quest-wide, how many there are, the first's path.)
	let mut races_of: std::collections::BTreeMap<String, (bool, usize, String)> = std::collections::BTreeMap::new();
	const KINDS: [&str; 16] = ["tip", "goalNote", "optional", "level", "along", "early", "when", "background", "races", "follows", "split", "step", "way", "levels", "rows", "groupChoice"];
	for (i, r) in list.items().iter().enumerate() {
		let at = format!("fixes[{i}]");
		ck.keys(
			&at,
			r,
			&[
				"id",
				"at",
				"tip",
				"goalNote",
				"optional",
				"level",
				"after",
				"only",
				"along",
				"early",
				"when",
				"background",
				"races",
				"follows",
				"split",
				"step",
				"way",
				"levels",
				"rows",
				"groupChoice",
				"faction",
				"note",
				"source",
				"issue",
				"pr",
			],
		);
		for field in ["follows", "split", "step", "way", "levels", "rows", "groupChoice"] {
			if !r.get(field).is_undef() && KINDS.iter().any(|k| *k != field && !r.get(k).is_undef()) {
				ck.err(format!("{at}.{field}"), format!("a `{field}` fix uses a record of its own"));
			}
		}
		for field in ["optional", "goalNote"] {
			let v = r.get(field);
			if !v.is_undef() {
				if ["tip", "level", "along", "early", "when", "background", "races", "follows", "split", "step", "way", if field == "optional" { "goalNote" } else { "optional" }]
					.iter()
					.any(|k| !r.get(k).is_undef())
				{
					ck.err(format!("{at}.{field}"), "a goal modifier or note uses a separate record");
				}
				if field == "optional" && !matches!(v, V::Bool(true)) {
					ck.err(format!("{at}.optional"), "`optional` is true (the anchored goal never holds the route)");
				}
				if field == "goalNote" && (!has_text(&v) || v.as_str().is_some_and(|t| t.contains(['\n', '\r']))) {
					ck.err(format!("{at}.goalNote"), "a goal note is one line of text");
				}
			}
		}
		let after = r.get("after");
		if !after.is_undef() && (!matches!(after, V::Bool(true)) || r.get("level").is_undef()) {
			ck.err(format!("{at}.after"), "`after` is true, on a level gate");
		}
		let only = r.get("only");
		if !only.is_undef()
			&& (r.get("level").is_undef()
				|| !only.as_str().is_some_and(|o| !o.is_empty() && o.split(',').all(|x| !x.trim().is_empty() && x.trim().chars().all(|c| c.is_ascii_alphabetic() || c == '!'))))
		{
			ck.err(format!("{at}.only"), "`only` is a class or race list (`Priest`, `Warrior,Hunter`), on a level gate");
		}
		check_record(ck, &at, r, &mut ids);
		let a = r.get("at");
		ck.keys(&format!("{at}.at"), &a, &["quest", "goal", "objective", "guide", "fly", "item", "sethome"]);
		let goal = a.get("goal");
		let quest_anchor = !matches!(goal.as_str(), Some("fly" | "sethome" | "levels"));
		if !a.get("sethome").is_undef() && goal.as_str() != Some("sethome") {
			ck.err(format!("{at}.at.sethome"), "sethome is only valid on a hearthstone bind anchor");
		}
		if !a.get("item").is_undef() && a.get("goal").as_str() != Some("collect") {
			ck.err(format!("{at}.at.item"), "item is only valid on a collect anchor");
		}
		if quest_anchor {
			ck.refers(&format!("{at}.at.quest"), "quests", &a.get("quest"));
		}
		match goal.as_str() {
			Some("accept" | "turnin" | "complete") => {}
			Some("quest") => {
				if r.get("races").is_undef() {
					ck.err(format!("{at}.at.goal"), "a quest anchor carries `races` only");
				}
			}
			Some("collect") => {
				ck.refers(&format!("{at}.at.item"), "items", &a.get("item"));
				if r.get("goalNote").as_str().is_none() && r.get("rows").is_undef() {
					ck.err(format!("{at}.goalNote"), "a collect anchor carries a goalNote or rows");
				}
			}
			Some("fly") => {
				for k in ["guide", "fly"] {
					if !has_text(&a.get(k)) {
						ck.err(format!("{at}.at.{k}"), "a flight anchor names its guide id and the `fly` place");
					}
				}
				let others = ["tip", "level", "along", "early", "background", "races", "follows", "split", "step", "way"].iter().any(|k| !r.get(k).is_undef());
				if !a.get("quest").is_undef() || r.get("when").is_undef() || others {
					ck.err(format!("{at}.at"), "a flight anchor carries a `when` only, and no quest");
				}
			}
			Some("sethome") => {
				if !has_text(&a.get("sethome")) {
					ck.err(format!("{at}.at.sethome"), "a hearthstone bind anchor names the inn");
				}
				if ["quest", "objective", "fly"].iter().any(|k| !a.get(k).is_undef()) || r.get("goalNote").is_undef() {
					ck.err(format!("{at}.at"), "a hearthstone bind anchor carries a goalNote and names only its inn and optional guide");
				}
			}
			Some("levels") => {
				if !has_text(&a.get("guide")) || !a.get("quest").is_undef() || r.get("levels").is_undef() {
					ck.err(format!("{at}.at"), "a levels anchor names its guide id and no quest, and carries `levels` only");
				}
			}
			Some("objective") => {
				let o = a.get("objective");
				if !is_id(&o) {
					ck.err(format!("{at}.at.objective"), "an objective goal names its objective number");
				} else if let Some(n) = objectives(ck, &a.get("quest")) {
					if o.num() as usize > n.max(1) {
						ck.err(format!("{at}.at.objective"), format!("quest {} has {n} objective(s)", num_str(a.get("quest").num())));
					}
				}
			}
			_ => ck.err(format!("{at}.at.goal"), format!("{}: accept, turnin, complete, objective, quest, collect, fly, sethome or levels", show(&a.get("goal")))),
		}
		let (tip, level, along, early, when) = (r.get("tip"), r.get("level"), r.get("along"), r.get("early"), r.get("when"));
		let (background, races) = (r.get("background"), r.get("races"));
		if !when.is_undef() {
			check_guide_when(ck, &format!("{at}.when"), &when);
		}
		if !races.is_undef() && [&tip, &level].iter().any(|v| !v.is_undef()) {
			ck.err(&at, "a `races` fix uses a record of its own");
		}
		let kind = match (tip.is_undef(), level.is_undef()) {
			(true, true) if !r.get("optional").is_undef() => "optional",
			(true, true) if !r.get("goalNote").is_undef() => "goalNote",
			(true, true) if !r.get("follows").is_undef() => {
				check_goal_ref(ck, &format!("{at}.follows"), &r.get("follows"));
				"follows"
			}
			(true, true) if !r.get("split").is_undef() => {
				let s = r.get("split");
				ck.keys(&format!("{at}.split"), &s, &["title", "tip"]);
				for k in ["title", "tip"] {
					let v = s.get(k);
					if (k == "title" || !v.is_undef()) && (!has_text(&v) || v.as_str().is_some_and(|t| t.contains('\n'))) {
						ck.err(format!("{at}.split.{k}"), "one line of text");
					}
				}
				"split"
			}
			(true, true) if !r.get("way").is_undef() => {
				let w = r.get("way");
				ck.keys(&format!("{at}.way"), &w, &["at", "label", "title", "when", "keep"]);
				let p = w.get("at");
				let keep = w.get("keep");
				if p.is_undef() && w.get("when").is_undef() && keep.is_undef() {
					ck.err(format!("{at}.way"), "a way fix moves the walk's end (`at`), holds it (`when`) or keeps it a step (`keep`)");
				}
				// `keep`: the step of places only before the goal's step stays a step of its own (#4467): its kind
				// (forge-guide's KEEP_KINDS) and the reason, one line, as its `keep <kind> <reason>` line says it.
				if !keep.is_undef() {
					ck.keys(&format!("{at}.way.keep"), &keep, &["kind", "reason"]);
					if !keep.get("kind").as_str().is_some_and(|k| ["door", "instance", "boarding", "phasing", "safety"].contains(&k)) {
						ck.err(format!("{at}.way.keep.kind"), format!("{}: door, instance, boarding, phasing or safety", show(&keep.get("kind"))));
					}
					let reason = keep.get("reason");
					if !has_text(&reason) || reason.as_str().is_some_and(|t| t.contains('\n')) {
						ck.err(format!("{at}.way.keep.reason"), "one line of text: why the step stays a step of its own");
					}
				}
				if !p.is_undef() {
					ck.keys(&format!("{at}.way.at"), &p, &["map", "x", "y", "frame"]);
				}
				if p.is_obj() {
					check_map(ck, &format!("{at}.way.at"), &p);
					for k in ["x", "y"] {
						if !p.get(k).as_num().is_some_and(|n| (0.0..=100.0).contains(&n)) {
							ck.err(format!("{at}.way.at.{k}"), format!("{} must be a map coordinate, 0 to 100", show(&p.get(k))));
						}
					}
				}
				for k in ["label", "title"] {
					let v = w.get(k);
					if !v.is_undef() && (!has_text(&v) || v.as_str().is_some_and(|t| t.contains('\n'))) {
						ck.err(format!("{at}.way.{k}"), "one line of text");
					}
				}
				let when = w.get("when");
				let conds = if when.is_arr() {
					when.items()
				} else if when.is_undef() {
					Vec::new()
				} else {
					vec![when.clone()]
				};
				if when.is_arr() && conds.is_empty() {
					ck.err(format!("{at}.way.when"), "a condition, or a list of them");
				}
				for c in &conds {
					if !has_text(c) || c.as_str().is_some_and(|t| t.contains('\n')) {
						ck.err(format!("{at}.way.when"), format!("{}: a condition as a step's `when` line says it (`onquest 94774`), or a list of them", show(c)));
					}
					// (The quests a condition names: `onquest Q[,Q...]`, `complete Q`, `turnedin Q`, negated or not.)
					if let Some(m) = c.as_str().and_then(|t| t.trim().trim_start_matches('!').split_once(' ')).filter(|(k, _)| matches!(*k, "onquest" | "complete" | "turnedin")) {
						for q in m.1.split(',') {
							match q.trim().parse::<u32>() {
								Ok(q) => ck.refers(&format!("{at}.way.when"), "quests", &V::from(q as f64)),
								Err(_) => ck.err(format!("{at}.way.when"), format!("{}: `{} Q[,Q...]` names quest ids", show(c), m.0)),
							}
						}
					}
				}
				"way"
			}
			(true, true) if !r.get("groupChoice").is_undef() => {
				let choice = r.get("groupChoice");
				let field = format!("{at}.groupChoice");
				ck.keys(&field, &choice, &["quest", "solo", "pitch"]);
				if a.get("goal").as_str() != Some("accept") || !has_text(&a.get("guide")) {
					ck.err(format!("{at}.at"), "a group choice names the old root's accept and its guide");
				}
				let root = choice.get("quest");
				ck.refers(&format!("{field}.quest"), "quests", &root);
				if root.num() == a.get("quest").num() {
					ck.err(format!("{field}.quest"), "the new group root must differ from the old one");
				}
				let solo = choice.get("solo");
				if !solo.is_arr() || !solo.items().iter().any(|q| q.num() == a.get("quest").num()) {
					ck.err(format!("{field}.solo"), "the solo quests must include the old root");
				}
				for (index, q) in solo.items().iter().enumerate() {
					ck.refers(&format!("{field}.solo[{index}]"), "quests", q);
					if q.num() == root.num() {
						ck.err(format!("{field}.solo[{index}]"), "the new root stays with the group");
					}
				}
				let pitch = choice.get("pitch");
				if !pitch.is_undef() && (!has_text(&pitch) || pitch.as_str().is_some_and(|t| t.contains(['\n', '\r']))) {
					ck.err(format!("{field}.pitch"), "the guide pitch is one line of text");
				}
				"groupChoice"
			}
			(true, true) if !r.get("levels").is_undef() => {
				let l = r.get("levels");
				ck.keys(&format!("{at}.levels"), &l, &["top"]);
				if !l.get("top").as_num().is_some_and(|n| n.fract() == 0.0 && (2.0..=60.0).contains(&n)) {
					ck.err(format!("{at}.levels.top"), format!("{} must be a level, 2 to 60", show(&l.get("top"))));
				}
				if a.get("goal").as_str() != Some("levels") {
					ck.err(format!("{at}.at.goal"), "a `levels` fix is on a guide's `levels` anchor");
				}
				"levels"
			}
			(true, true) if !r.get("rows").is_undef() => {
				check_rows(ck, &at, &r.get("rows"));
				if !matches!(a.get("goal").as_str(), Some("accept" | "turnin" | "complete" | "objective" | "collect")) {
					ck.err(format!("{at}.at.goal"), "a `rows` fix is on an accept, turnin, complete, objective or collect goal");
				}
				"rows"
			}
			(true, true) if !r.get("step").is_undef() => {
				let s = r.get("step");
				ck.keys(&format!("{at}.step"), &s, &["after", "guide", "copy", "way", "tip"]);
				check_goal_ref(ck, &format!("{at}.step.after"), &s.get("after"));
				for k in ["copy", "way"] {
					if !s.get(k).is_undef() && !matches!(s.get(k), V::Bool(true)) {
						ck.err(format!("{at}.step.{k}"), format!("`{k}` is true, or left out"));
					}
				}
				for k in ["guide", "tip"] {
					let v = s.get(k);
					if !v.is_undef() && (!has_text(&v) || v.as_str().is_some_and(|t| t.contains('\n'))) {
						ck.err(format!("{at}.step.{k}"), "one line of text");
					}
				}
				"step"
			}
			(true, true) if !races.is_undef() => {
				if [&background, &when, &early, &along].iter().any(|v| !v.is_undef()) {
					ck.err(&at, "a `races` fix uses a record of its own");
				}
				let ok = races.as_str().is_some_and(|s| {
					let s = s.trim();
					s.eq_ignore_ascii_case("all") || (!s.is_empty() && s.split(',').all(|x| RACE_NAMES.contains(&x.trim())))
				});
				if !ok {
					ck.err(format!("{at}.races"), format!("{}: `all` or a list of races ({})", show(&races), RACE_NAMES.join(", ")));
				}
				let q = num_str(a.get("quest").num());
				let e = races_of.entry(q).or_insert((false, 0, at.clone()));
				e.0 |= a.get("goal").as_str() == Some("quest");
				e.1 += 1;
				"races"
			}
			(true, true) if !background.is_undef() && when.is_undef() && early.is_undef() && along.is_undef() => {
				check_background(ck, &at, &background);
				if a.get("goal").as_str() != Some("objective") {
					ck.err(format!("{at}.at.goal"), "a `background` fix is on an objective goal");
				}
				"background"
			}
			(true, true) if !when.is_undef() && early.is_undef() && along.is_undef() => "when",
			(true, true) if !early.is_undef() && along.is_undef() => {
				ck.keys(&format!("{at}.early"), &early, &["after", "title", "when", "tip"]);
				let from = early.get("after");
				ck.keys(&format!("{at}.early.after"), &from, &["quest", "goal"]);
				ck.refers(&format!("{at}.early.after.quest"), "quests", &from.get("quest"));
				if !matches!(from.get("goal").as_str(), Some("accept" | "turnin")) {
					ck.err(format!("{at}.early.after.goal"), "accept or turnin");
				}
				for k in ["title", "when", "tip"] {
					let v = early.get(k);
					if (k == "title" || !v.is_undef()) && (!has_text(&v) || v.as_str().is_some_and(|t| t.contains('\n'))) {
						ck.err(format!("{at}.early.{k}"), "one line of text");
					}
				}
				if a.get("goal").as_str() != Some("accept") {
					ck.err(format!("{at}.at.goal"), "an `early` fix is on an accept");
				}
				"early"
			}
			(true, true) if !along.is_undef() => {
				if !matches!(along, V::Bool(false)) {
					ck.err(format!("{at}.along"), "`along` is false (the objective is never listed on the way)");
				}
				if a.get("goal").as_str() != Some("objective") {
					ck.err(format!("{at}.at.goal"), "an `along` fix is on an objective goal");
				}
				"along"
			}
			(false, true) => {
				if !has_text(&tip) || tip.as_str().is_some_and(|t| t.contains('\n')) {
					ck.err(format!("{at}.tip"), "a tip is one line of text");
				}
				"tip"
			}
			(true, false) => {
				if !level.as_num().is_some_and(|n| n.fract() == 0.0 && (2.0..=60.0).contains(&n)) {
					ck.err(format!("{at}.level"), format!("{} must be a level, 2 to 60", show(&level)));
				}
				"level"
			}
			_ => {
				ck.err(&at, "a guide fix sets a `tip`, `goalNote`, `optional: true`, a `level` gate, a `when`, `along: false`, `early`, `background`, `races`, `follows`, `split`, `step`, `way`, `levels` or `rows`");
				"?"
			}
		};
		// (A step copied into two guides is two places.)
		let to = r.get("step").get("guide").as_str().map_or(String::new(), |g| format!(" to {g}"));
		let slot = format!("{} {}{to}{}", stringify(&a, None), kind, r.get("faction").as_str().map_or(String::new(), |f| format!(" ({f})")));
		let id = r.get("id").as_str().unwrap_or("?").to_string();
		if let Some((_, other)) = slots.iter().find(|(s, _)| *s == slot) {
			ck.err(&at, format!("{} of this goal's step is set by {other} too", kind));
		}
		slots.push((slot, id));
	}
	for (q, (wide, n, at)) in races_of {
		if wide && n > 1 {
			ck.err(&at, format!("quest {q} has a quest-wide `races` fix and {} more: one race list per quest", n - 1));
		}
	}
}

/// The race names an `only` list writes (a guide fix's `races`).
const RACE_NAMES: [&str; 9] = ["Human", "Dwarf", "Gnome", "NightElf", "Skyborne", "Orc", "Troll", "Tauren", "Undead"];

/// A goal a guide fix names besides its anchor (`follows`, `step.after`): `{ quest, goal: accept |
/// turnin | complete | objective, objective? }`.
fn check_goal_ref(ck: &mut Ck, at: &str, v: &V) {
	ck.keys(at, v, &["quest", "goal", "objective"]);
	ck.refers(&format!("{at}.quest"), "quests", &v.get("quest"));
	match v.get("goal").as_str() {
		Some("accept" | "turnin" | "complete") => {}
		Some("objective") if is_id(&v.get("objective")) => {}
		_ => ck.err(format!("{at}.goal"), format!("{}: accept, turnin, complete, or objective with its number", show(&v.get("goal")))),
	}
}

/// The goal verbs a guide fix's `rows` may add: the actions a tip used to describe (an item to use, an
/// object to click, an NPC to talk to, something to wear, a spell or emote), the kill, loot or walk
/// that brings them about, and the accept and hand-in of a quest that gets an item back (Another Power
/// Source? before Tanaris Field Sampling, #4577), each with the table its id names.
const ROW_VERBS: [(&str, Option<&str>); 13] = [
	("use", Some("items")),
	("interact", Some("objects")),
	("talk", Some("npcs")),
	("equip", Some("items")),
	("collect", Some("items")),
	("kill", Some("npcs")),
	("accept", Some("quests")),
	("turnin", Some("quests")),
	("cast", None),
	("buff", None),
	("task", None),
	("note", None),
	("goto", None),
];

/// A guide fix's `rows`: `{ before?: [line], after?: [line] }`, goal lines (no indent) the writer puts right
/// before and right after the anchored goal line in its step, each once.
fn check_rows(ck: &mut Ck, at: &str, rows: &V) {
	ck.keys(&format!("{at}.rows"), rows, &["before", "after"]);
	let (before, after) = (rows.get("before"), rows.get("after"));
	if before.is_undef() && after.is_undef() {
		ck.err(format!("{at}.rows"), "rows add lines `before` or `after` the anchored goal");
	}
	for (k, list) in [("before", before), ("after", after)] {
		if list.is_undef() {
			continue;
		}
		if !list.is_arr() || list.items().is_empty() {
			ck.err(format!("{at}.rows.{k}"), "a list of goal lines");
			continue;
		}
		for (j, l) in list.items().iter().enumerate() {
			let path = format!("{at}.rows.{k}[{j}]");
			let Some(text) = l.as_str().filter(|t| !t.trim().is_empty() && !t.contains(['\n', '\r']) && !t.starts_with(char::is_whitespace)) else {
				ck.err(&path, "a goal line: one line of text with no indent");
				continue;
			};
			let mut words = text.split_whitespace();
			let verb = words.next().unwrap_or("");
			match ROW_VERBS.iter().find(|(v, _)| *v == verb) {
				None => ck.err(&path, format!("{}: a row starts with one of {}", show(l), ROW_VERBS.iter().map(|(v, _)| *v).collect::<Vec<_>>().join(", "))),
				Some((_, Some(table))) => {
					if let Some(id) = words.next().and_then(|w| w.parse::<u32>().ok()) {
						ck.refers(&path, table, &V::from(id as f64));
					}
				}
				Some((_, None)) => {}
			}
		}
	}
}

/// A guide fix's `background` (check_guide_fixes).
fn check_background(ck: &mut Ck, at: &str, b: &V) {
	let line = |ck: &mut Ck, k: &str, v: &V, required: bool| {
		if (required || !v.is_undef()) && (!has_text(v) || v.as_str().is_some_and(|t| t.contains('\n'))) {
			ck.err(format!("{at}.background.{k}"), "one line of text");
		}
	};
	ck.keys(&format!("{at}.background"), b, &["title", "tip", "mobs", "mention", "finish"]);
	line(ck, "title", &b.get("title"), true);
	line(ck, "tip", &b.get("tip"), false);
	line(ck, "mention", &b.get("mention"), false);
	let mobs = b.get("mobs");
	if !mobs.is_arr() || mobs.items().is_empty() {
		ck.err(format!("{at}.background.mobs"), "a list of the NPCs that drop the item");
	}
	for (j, n) in mobs.items().iter().enumerate() {
		ck.refers(&format!("{at}.background.mobs[{j}]"), "npcs", n);
	}
	let f = b.get("finish");
	ck.keys(&format!("{at}.background.finish"), &f, &["title", "tip", "map", "x", "y"]);
	let fl = format!("{at}.background.finish");
	if !f.is_obj() {
		ck.err(&fl, "the finish step: { title, tip?, map, x, y }");
		return;
	}
	if !has_text(&f.get("title")) || f.get("title").as_str().is_some_and(|t| t.contains('\n')) {
		ck.err(format!("{fl}.title"), "one line of text");
	}
	if !f.get("tip").is_undef() && (!has_text(&f.get("tip")) || f.get("tip").as_str().is_some_and(|t| t.contains('\n'))) {
		ck.err(format!("{fl}.tip"), "one line of text");
	}
	if !is_id(&f.get("map")) {
		ck.err(format!("{fl}.map"), "a map id");
	}
	for k in ["x", "y"] {
		if !f.get(k).as_num().is_some_and(|n| (0.0..=100.0).contains(&n)) {
			ck.err(format!("{fl}.{k}"), "a map percent, 0 to 100");
		}
	}
}

/// The corrections with a private overlay merged over them (data/local/corrections-private.json:
/// corrections whose only support is a local-only source): per section (quests, npcs, objects,
/// items, mechanics) and id, an entry only the overlay has is added; one both have is merged key by
/// key, the overlay's object values merged into ours and its other values replacing ours. The
/// overlay's mechanics may also be nested as `mechanics.quests.<id>`.
pub fn overlay(public: &V, private: &V) -> V {
	fn merge(a: &V, b: &V) -> V {
		if !(a.is_obj() && b.is_obj()) {
			return b.clone();
		}
		let out = Obj::new();
		for (k, v) in a.entries() {
			out.set(&k, v);
		}
		for (k, v) in b.entries() {
			let cur = out.get(&k);
			out.set(&k, if cur.is_undef() { v } else { merge(&cur, &v) });
		}
		V::Obj(out)
	}
	let out = forge_guide::js::parse_json(&forge_guide::js::stringify(public, None)).unwrap_or(V::Null);
	for (section, ids) in private.entries() {
		if section.starts_with('_') || !ids.is_obj() {
			continue;
		}
		let mut entries: Vec<(Str, V)> = ids.entries();
		if &*section == "mechanics" {
			let nested = ids.get("quests");
			entries.retain(|(k, _)| &**k != "quests");
			if nested.is_obj() {
				entries.extend(nested.entries());
			}
		}
		if !out.get(&section).is_obj() {
			out.set(&section, V::obj());
		}
		let dst = out.get(&section);
		for (id, entry) in entries {
			let cur = dst.get(&id);
			dst.set(&id, if cur.is_undef() { entry } else { merge(&cur, &entry) });
		}
	}
	out
}

/// Where one corrected field's value comes from (the knowledge base's `correction_origin` table).
/// The KB labels every corrected field `correction`, whether the public corrections or the
/// maintainer's private overlay set it; the public tier (the data pack's KB, `forge data publish`)
/// keeps only the public ones.
#[derive(Clone, Debug, PartialEq)]
pub struct Origin {
	/// The KB kind: quest, npc, object, item, or mechanic (a quest's mechanics fixes, `field` `*`).
	pub kind: &'static str,
	pub id: i64,
	/// The KB's field name (min_level, prereqs, npc_level, subname, spawns, ...).
	pub field: String,
	/// The private overlay sets it (its value, or part of it, comes from there).
	pub private: bool,
	/// The public entry's `source` kinds (empty for a private one).
	pub kinds: Vec<String>,
}

/// The KB's field for a correction key of `section`.
fn kb_field(section: &str, key: &str) -> String {
	match (section, key) {
		(_, "addSpawns") => "spawns",
		("quests", "minLevel") => "min_level",
		("quests", "pre" | "preAny" | "preAll") => "prereqs",
		("npcs", "level") => "npc_level",
		("npcs", "subName") => "subname",
		_ => key,
	}
	.to_string()
}

/// A section's entries, a mechanics section's nested `quests` flattened in.
fn section_entries(c: &V, section: &str) -> Vec<(String, V)> {
	let ids = c.get(section);
	let mut out: Vec<(String, V)> = ids.entries().into_iter().filter(|(k, _)| !k.starts_with('_') && !(section == "mechanics" && &**k == "quests")).map(|(k, v)| (k.to_string(), v)).collect();
	if section == "mechanics" {
		out.extend(ids.get("quests").entries().into_iter().map(|(k, v)| (k.to_string(), v)));
	}
	out
}

/// The fields an entry corrects, as KB field names.
fn entry_fields(section: &str, e: &V) -> Vec<String> {
	if section == "mechanics" {
		return vec!["*".into()];
	}
	let mut f: Vec<String> = e.get("set").keys().iter().map(|k| kb_field(section, k)).collect();
	if e.get("addSpawns").truthy() {
		f.push("spawns".into());
	}
	f.dedup();
	f
}

/// The origin of every corrected field: `public` is the repository's corrections, `private` the
/// maintainer's overlay (`V::Null` when there is none). A field both set is private: the overlay
/// goes over the public value.
pub fn origins(public: &V, private: &V) -> Vec<Origin> {
	let mut out: indexmap::IndexMap<(&'static str, i64, String), Origin> = indexmap::IndexMap::new();
	for (section, kind) in [("quests", "quest"), ("npcs", "npc"), ("objects", "object"), ("items", "item"), ("mechanics", "mechanic")] {
		for (c, private) in [(public, false), (private, true)] {
			for (id, e) in section_entries(c, section) {
				let Ok(n) = id.parse::<i64>() else { continue };
				let src = e.get("source");
				let kinds: Vec<String> = if private {
					Vec::new()
				} else {
					let list = if src.is_arr() { src.items() } else { vec![src] };
					list.iter().filter_map(|s| s.get("kind").as_str().map(str::to_string)).collect()
				};
				for field in entry_fields(section, &e) {
					out.insert((kind, n, field.clone()), Origin { kind, id: n, field, private, kinds: kinds.clone() });
				}
			}
		}
	}
	out.into_values().collect()
}

#[cfg(test)]
mod tests {
	use super::*;
	use forge_guide::js::parse_json;

	fn tables() -> Tables {
		Tables {
			quests: parse_json(r#"{ "10": { "id": 10, "objectives": [{ "type": "kill", "id": 20 }, { "type": "object", "id": 30 }] }, "11": { "id": 11 } }"#).unwrap(),
			npcs: parse_json(r#"{ "20": { "id": 20 } }"#).unwrap(),
			objects: parse_json(r#"{ "30": { "id": 30 } }"#).unwrap(),
			items: parse_json(r#"{ "40": { "id": 40 } }"#).unwrap(),
			maps: parse_json(r#"{ "1429": true, "2521": true }"#).unwrap(),
			era_maps: parse_json(r#"{ "1429": true }"#).unwrap(),
		}
	}

	fn findings(c: Option<&str>, m: Option<&str>, o: Option<&str>) -> Vec<String> {
		let t = tables();
		check(&CheckInputs { corrections: c.map(|x| ("c", x)), mechanics: m.map(|x| ("m", x)), route_fixes: o.map(|x| ("o", x)), places: None, guide_fixes: None, data: Some(&t) })
			.into_iter()
			.map(|f| format!("{} {} {}: {}", f.severity, f.file, f.at, f.message))
			.collect()
	}

	#[test]
	fn each_correction_says_what_it_did() {
		let c = parse_json(
			r#"{ "quests": { "10": { "set": { "xp": 440 } }, "11": { "set": { "xp": 100 } }, "12": { "set": { "xp": 1 } },
				"99": { "set": { "title": "New", "start": { "npc": [1], "object": [], "item": [] }, "end": { "npc": [1], "object": [] } } } },
			"items": { "40": { "removeDrops": { "npc": [5] } }, "41": { "removeVendors": [7] } } }"#,
		)
		.unwrap();
		let quests = parse_json(r#"{ "10": { "id": 10, "xp": 220 }, "11": { "id": 11, "xp": 100 } }"#).unwrap();
		let items = parse_json(r#"{ "40": { "id": 40, "drops": { "npc": { "5": 50 } } }, "41": { "id": 41, "vendors": [8] } }"#).unwrap();
		let (Some(q), Some(i)) = (quests.as_obj(), items.as_obj()) else { panic!() };
		let a = apply(&c, q, &Obj::new(), &Obj::new(), i, false);
		let st: Vec<(String, &str)> = a.entries.iter().map(|e| (format!("{} {}", e.section, e.id), e.state)).collect();
		assert_eq!(
			st,
			vec![
				("quests 10".into(), "applied"),
				("quests 11".into(), "redundant"),
				("quests 12".into(), "unused"),
				("quests 99".into(), "created"),
				("items 40".into(), "applied"),
				("items 41".into(), "redundant"),
			]
		);
	}

	#[test]
	fn add_drops_lists_droppers_the_sources_missed_with_no_rate_and_keeps_a_known_rate() {
		// #1602: Carved Centaur Totem (254432) drops from Kolkar and Magram centaurs in players'
		// recordings; the merged data listed only the Maraudine.
		let c = parse_json(
			r#"{ "items": { "50": { "addDrops": { "npc": [8, 9, 10], "object": [30] } }, "51": { "addDrops": { "npc": [9] } },
				"52": { "addDrops": { "npc": [9] } } } }"#,
		)
		.unwrap();
		let items = parse_json(
			r#"{ "50": { "id": 50, "drops": { "npc": { "7": null, "8": 25 }, "object": {} } }, "51": { "id": 51 },
			"52": { "id": 52, "drops": { "npc": { "9": null } } } }"#,
		)
		.unwrap();
		let Some(i) = items.as_obj() else { panic!() };
		let a = apply(&c, &Obj::new(), &Obj::new(), &Obj::new(), i, false);
		let st: Vec<(String, &str)> = a.entries.iter().map(|e| (format!("{} {}", e.section, e.id), e.state)).collect();
		assert_eq!(st, vec![("items 50".into(), "applied"), ("items 51".into(), "applied"), ("items 52".into(), "redundant")]);
		let null = |v: V| matches!(v, V::Null);
		let npc = i.get("50").get("drops").get("npc");
		assert_eq!(npc.get("8").as_num(), Some(25.0), "a listed dropper keeps its rate");
		assert!(null(npc.get("7")) && null(npc.get("9")) && null(npc.get("10")), "the new ones have no rate");
		assert!(null(i.get("50").get("drops").get("object").get("30")));
		assert!(null(i.get("51").get("drops").get("npc").get("9")), "an item with no drops gets the table");
		let ok = findings(Some(r#"{ "items": { "40": { "addDrops": { "npc": [20] }, "source": { "kind": "recording", "ref": "r" }, "note": "n" } } }"#), None, None);
		assert!(ok.iter().all(|f| !f.contains("items.40")), "{ok:#?}");
		let bad = findings(Some(r#"{ "items": { "40": { "addDrops": { "creature": [20] }, "source": { "kind": "recording", "ref": "r" }, "note": "n" } } }"#), None, None);
		assert!(bad.iter().any(|f| f.contains("items.40.addDrops")), "{bad:#?}");
	}

	#[test]
	fn drop_requirements_apply_reassert_and_validate_per_source() {
		let c = parse_json(r#"{ "items": { "40": { "dropRequires": { "npc": { "20": [10, 11] } }, "source": { "kind": "in-game-check", "ref": "issue #1923" }, "note": "held or done" } } }"#).unwrap();
		let mut t = tables();
		t.items = parse_json(r#"{ "40": { "id": 40, "drops": { "npc": { "20": 33 }, "object": { "30": 50 } }, "dropRequires": { "object": { "30": [11] } } } }"#).unwrap();
		let i = t.items.as_obj().unwrap();
		let apply_to = || apply(&c, t.quests.as_obj().unwrap(), t.npcs.as_obj().unwrap(), t.objects.as_obj().unwrap(), i, false);
		assert_eq!(apply_to().entries[0].state, "applied");
		assert_eq!(i.get("40").get("dropRequires").get("npc").get("20").items().iter().map(V::num).collect::<Vec<_>>(), vec![10.0, 11.0]);
		assert_eq!(i.get("40").get("dropRequires").get("object").get("30").at(0).num(), 11.0, "other sources keep their requirements");
		assert_eq!(apply_to().entries[0].state, "redundant");
		i.get("40").get("dropRequires").get("npc").as_obj().unwrap().delete("20");
		assert_eq!(reassert(&c, t.quests.as_obj().unwrap(), t.npcs.as_obj().unwrap(), t.objects.as_obj().unwrap(), i, false), vec!["items 40: drop requirements from npc 20"]);
		assert_eq!(i.get("40").get("dropRequires").get("npc").get("20").items().len(), 2);
		let check_one = |raw: &str| check(&CheckInputs { corrections: Some(("c", raw)), mechanics: None, route_fixes: None, places: None, guide_fixes: None, data: Some(&t) });
		let good = forge_guide::js::stringify(&c, None);
		assert!(check_one(&good).is_empty(), "valid source requirement");
		for bad in [r#"{"npc":{"20":[10,10]}}"#, r#"{"npc":{"20":[0]}}"#, r#"{"npc":{"20":[99]}}"#, r#"{"npc":{"20":10}}"#, r#"{"npc":{"30":[10]}}"#, r#"{"vendor":{"20":[10]}}"#] {
			let raw = format!(r#"{{"items":{{"40":{{"dropRequires":{bad},"source":{{"kind":"in-game-check","ref":"issue #1923"}},"note":"held or done"}}}}}}"#);
			assert!(check_one(&raw).iter().any(|f| f.severity == "error" && f.at.contains("dropRequires")), "{bad}");
		}
	}

	#[test]
	fn a_removed_quest_leaves_the_data_and_the_links_to_it_go() {
		// #948: Horns of Nez'ra (2358) is not in the game on Forever; Alther's Mill (2282) named it as
		// its follow-up.
		let c = parse_json(r#"{ "quests": { "2358": { "remove": true }, "77": { "remove": true } } }"#).unwrap();
		let quests = parse_json(
			r#"{ "2282": { "id": 2282, "next": 2358, "pre": [2281] }, "2358": { "id": 2358, "pre": [2282] },
				"3000": { "id": 3000, "preAny": [2358, 5], "breadcrumbs": [2358], "parent": 2358 } }"#,
		)
		.unwrap();
		let Some(q) = quests.as_obj() else { panic!() };
		let a = apply(&c, q, &Obj::new(), &Obj::new(), &Obj::new(), false);
		assert!(!q.has("2358"), "2358 is out of the data");
		assert!(q.get("2282").get("next").is_nullish(), "2282 no longer leads to it");
		assert_eq!(q.get("2282").get("pre").items().len(), 1, "other links stay");
		let o = q.get("3000");
		assert_eq!(o.get("preAny").items().iter().filter_map(V::as_num).collect::<Vec<_>>(), vec![5.0]);
		assert!(o.get("breadcrumbs").items().is_empty() && o.get("parent").is_nullish());
		let st: Vec<(&str, &str)> = a.entries.iter().map(|e| (e.id.as_str(), e.state)).collect();
		assert_eq!(st, vec![("77", "redundant"), ("2358", "applied")]);
	}

	#[test]
	fn remove_is_true_and_stands_alone() {
		let src = r#""source": { "kind": "in-game-check", "ref": "issue 1" }, "note": "gone""#;
		assert_eq!(findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "remove": true, {src} }} }} }}"#)), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "remove": 1, {src} }}, "11": {{ "remove": true, "set": {{ "xp": 1 }}, {src} }} }} }}"#)), None, None);
		assert_eq!(bad.len(), 2, "{bad:?}");
	}

	#[test]
	fn a_time_limit_is_whole_seconds() {
		let src = r#""source": { "kind": "questie", "ref": "objective text" }, "note": "ten minutes""#;
		assert_eq!(findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "limit": 600 }}, {src} }} }} }}"#)), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "limit": "10 min" }}, {src} }}, "11": {{ "set": {{ "limit": 1.5 }}, {src} }} }} }}"#)), None, None);
		assert_eq!(bad.len(), 2, "{bad:?}");
	}

	// #4169: Forever's dungeon set copies take their Classic copies' rewards, the only quest source of the pieces.
	#[test]
	fn rewards_name_known_items() {
		let src = r#""source": { "kind": "tdb", "ref": "the Classic copy's rewards" }, "note": "set pieces""#;
		let ok = format!(r#"{{ "quests": {{ "10": {{ "set": {{ "rewards": {{ "items": [40], "choices": [], "money": null }} }}, {src} }} }} }}"#);
		assert_eq!(findings(Some(&ok), None, None), Vec::<String>::new());
		let bad = findings(
			Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "rewards": {{ "items": [999], "money": 1.5 }} }}, {src} }}, "11": {{ "set": {{ "rewards": [40] }}, {src} }} }} }}"#)),
			None,
			None,
		);
		assert_eq!(bad.len(), 3, "{bad:?}");
	}

	// #2465 (doneBy), #3601 (rotation), #3138 (vendorAfter), #558 (ghostOnly): the condition fields the engine reads.
	#[test]
	fn done_by_rotation_vendor_after_and_ghost_only_are_checked() {
		let src = r#""source": { "kind": "in-game-check", "ref": "issue 1" }, "note": "checked""#;
		let ok = format!(
			r#"{{ "quests": {{ "10": {{ "set": {{ "doneBy": [11], "rotation": "weekly" }}, {src} }} }},
			"npcs": {{ "20": {{ "set": {{ "vendorAfter": 10, "ghostOnly": true }}, {src} }} }} }}"#
		);
		assert_eq!(findings(Some(&ok), None, None), Vec::<String>::new());
		let bad = findings(
			Some(&format!(
				r#"{{ "quests": {{ "10": {{ "set": {{ "doneBy": [999], "rotation": "" }}, {src} }} }},
				"npcs": {{ "20": {{ "set": {{ "vendorAfter": 999, "ghostOnly": "yes" }}, {src} }} }} }}"#
			)),
			None,
			None,
		);
		assert_eq!(bad.len(), 4, "an unknown quest twice, an empty set name, ghostOnly not a flag: {bad:?}");
	}

	// A quest no recording has shown on Forever yet (the Nightmare Incursion missions): a flag, true or false.
	#[test]
	fn unseen_is_a_flag() {
		let src = r#""source": { "kind": "recording", "ref": "no run" }, "note": "never recorded""#;
		assert_eq!(findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "unseen": true }}, {src} }} }} }}"#)), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "unseen": "yes" }}, {src} }} }} }}"#)), None, None);
		assert_eq!(bad.len(), 1, "{bad:?}");
	}

	// #5228: a quest its giver offers only once a letter has come (Fool Me Twice): a flag, true or false.
	#[test]
	fn by_letter_is_a_flag_5228() {
		let src = r#""source": { "kind": "in-game-check", "ref": "issue 5228" }, "note": "offered after the letter""#;
		assert_eq!(findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "byLetter": true }}, {src} }} }} }}"#)), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "byLetter": "yes" }}, {src} }} }} }}"#)), None, None);
		assert_eq!(bad.len(), 1, "{bad:?}");
	}

	// A quest's kind and log area for the Codex: one of its kinds, a whole AreaTable id.
	#[test]
	fn kind_is_one_of_the_codex_kinds_and_area_a_whole_number() {
		let src = r##""source": { "kind": "in-game-check", "ref": "#1" }, "note": "the quest log says so""##;
		let ok = format!(r#"{{ "quests": {{ "10": {{ "set": {{ "kind": "group-elite", "area": 1638 }}, {src} }} }} }}"#);
		assert_eq!(findings(Some(&ok), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "kind": "elite", "area": "Thunder Bluff" }}, {src} }} }} }}"#)), None, None);
		assert_eq!(bad.len(), 2, "{bad:?}");
	}

	#[test]
	fn a_profession_rank_is_a_whole_number_2752() {
		let src = r#""source": { "kind": "tdb", "ref": "quest_template_addon" }, "note": "the lower rank""#;
		assert_eq!(findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "skillLevel": 200 }}, {src} }} }} }}"#)), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "skillLevel": "200" }}, {src} }}, "11": {{ "set": {{ "skillLevel": 2.5 }}, {src} }} }} }}"#)), None, None);
		assert_eq!(bad.len(), 2, "{bad:?}");
	}

	#[test]
	fn a_quest_hands_over_its_item_and_an_item_gains_a_forever_dropper() {
		// Riverglades (2026-11-11): From Seed to Sprout hands over Halligan's Tree Sprouting Kit, and
		// Sootfur's Pelt drops from Sootfur, a creature the merged item data doesn't list.
		let c = parse_json(
			r#"{ "quests": { "10": { "set": { "sourceItem": 40 } } },
			"items": { "40": { "addDrops": { "npc": [20], "object": [30] } }, "41": { "addDrops": { "npc": [20] } } } }"#,
		)
		.unwrap();
		let quests = parse_json(r#"{ "10": { "id": 10 } }"#).unwrap();
		let items = parse_json(r#"{ "40": { "id": 40, "drops": { "npc": { "5": 50 } } }, "41": { "id": 41, "drops": { "npc": { "20": 25 } } } }"#).unwrap();
		let (Some(q), Some(i)) = (quests.as_obj(), items.as_obj()) else { panic!() };
		let a = apply(&c, q, &Obj::new(), &Obj::new(), i, false);
		assert_eq!(q.get("10").get("sourceItem").num(), 40.0, "the quest hands over item 40");
		let it = i.get("40");
		assert!(it.get("drops").get("npc").has("20") && it.get("drops").get("npc").get("20").is_nullish(), "npc 20 drops it, rate unknown");
		assert!(it.get("drops").get("object").has("30"), "object 30 holds it");
		assert_eq!(it.get("drops").get("npc").get("5").num(), 50.0, "the merged dropper stays");
		assert_eq!(i.get("41").get("drops").get("npc").get("20").num(), 25.0, "a known dropper keeps its rate");
		let st: Vec<(String, &str)> = a.entries.iter().map(|e| (format!("{} {}", e.section, e.id), e.state)).collect();
		assert_eq!(st, vec![("quests 10".into(), "applied"), ("items 40".into(), "applied"), ("items 41".into(), "redundant")]);
	}

	// Find the Gems (2201, #5239): Talvash's Phial of Scrying calls the scrying bowl up wherever it is used. `endItem`
	// is a quest field the check accepts, naming an item the data has; the correction sets it.
	#[test]
	fn end_item_is_a_quest_field_naming_an_item_5239() {
		let src = r#""source": [{ "kind": "recording", "ref": "8 people" }], "note": "the phial calls the bowl up""#;
		let ok = format!(r#"{{ "quests": {{ "10": {{ "set": {{ "endItem": 40 }}, {src} }} }}, "items": {{ "40": {{ "addDrops": {{ "npc": [20] }}, {src} }} }} }}"#);
		assert_eq!(findings(Some(&ok), None, None), Vec::<String>::new());
		let bad = findings(Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "endItem": 41 }}, {src} }} }} }}"#)), None, None);
		assert!(bad.iter().any(|f| f.contains("quests.10.set.endItem")), "{bad:?}");
		let c = parse_json(r#"{ "quests": { "10": { "set": { "endItem": 40 } } } }"#).unwrap();
		let quests = parse_json(r#"{ "10": { "id": 10 } }"#).unwrap();
		let Some(q) = quests.as_obj() else { panic!() };
		apply(&c, q, &Obj::new(), &Obj::new(), &Obj::new(), false);
		assert_eq!(q.get("10").get("endItem").num(), 40.0);
	}

	#[test]
	fn source_item_and_add_drops_name_ids_the_data_has() {
		let src = r#""source": [{ "kind": "eg", "ref": "objective records" }, { "kind": "recording", "ref": "3 people" }], "note": "handed over""#;
		let ok = format!(r#"{{ "quests": {{ "10": {{ "set": {{ "sourceItem": 40 }}, {src} }} }}, "items": {{ "40": {{ "addDrops": {{ "npc": [20], "object": [30] }}, {src} }} }} }}"#);
		assert_eq!(findings(Some(&ok), None, None), Vec::<String>::new());
		let bad = findings(
			Some(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "sourceItem": 41 }}, {src} }} }}, "items": {{ "40": {{ "addDrops": {{ "npc": [21], "creature": [20] }}, {src} }} }} }}"#)),
			None,
			None,
		);
		assert_eq!(bad.len(), 3, "{bad:?}");
		assert!(bad.iter().any(|f| f.contains("quests.10.set.sourceItem")), "{bad:?}");
		assert!(bad.iter().any(|f| f.contains("items.40.addDrops.npc")), "{bad:?}");
		assert!(bad.iter().any(|f| f.contains("items.40.addDrops.creature")), "{bad:?}");
	}

	// #4745: a step's `raises` names the creature that rises where its target dies; both are NPCs the data has.
	#[test]
	fn a_step_s_raises_is_an_npc_the_data_has_raised_by_an_npc_target_4745() {
		let m = |steps: &str| format!(r#"{{ "schema": 1, "quests": {{ "10": {{ "steps": [{steps}], "note": "x" }} }} }}"#);
		let ok = m(r#"{ "n": 1, "action": "kill", "target": { "type": "npc", "id": 20 }, "raises": { "type": "npc", "id": 20 }, "fact": "It rises." }"#);
		assert_eq!(findings(None, Some(&ok), None), Vec::<String>::new());
		let bad = findings(
			None,
			Some(&m(r#"{ "n": 1, "action": "kill", "target": { "type": "npc", "id": 20 }, "raises": { "type": "npc", "id": 21 }, "fact": "a" },
				{ "n": 2, "action": "kill", "target": { "type": "npc", "id": 20 }, "raises": { "type": "object", "id": 30 }, "fact": "b" },
				{ "n": 3, "action": "interact", "target": { "type": "object", "id": 30 }, "raises": { "type": "npc", "id": 20 }, "fact": "c" }"#)),
			None,
		);
		assert_eq!(bad.len(), 3, "{bad:?}");
		assert!(bad.iter().any(|f| f.contains("steps[0].raises.id")), "{bad:?}");
		assert!(bad.iter().any(|f| f.contains("steps[1].raises") && f.contains("type: \"npc\"")), "{bad:?}");
		assert!(bad.iter().any(|f| f.contains("steps[2].raises") && f.contains("target of type npc")), "{bad:?}");
	}

	#[test]
	fn a_removed_quest_the_build_dropped_passes_a_missing_quest_still_errors() {
		// 2358 (#948) is gone from every build that applied its own `remove`: that is the record working.
		let src = r#""source": { "kind": "in-game-check", "ref": "issue 948" }, "note": "gone""#;
		assert_eq!(findings(Some(&format!(r#"{{ "quests": {{ "2358": {{ "remove": true, {src} }} }} }}"#)), None, None), Vec::<String>::new());
		// A correction that sets fields on a quest the data lacks is still an error.
		let f = findings(Some(&format!(r#"{{ "quests": {{ "2358": {{ "set": {{ "xp": 1 }}, {src} }} }} }}"#)), None, None);
		assert!(f.iter().any(|x| x.contains("no quest 2358 in the data, and the correction lacks title, start, end")), "{f:#?}");
		// So is a link to the removed quest from another correction.
		let f = findings(Some(&format!(r#"{{ "quests": {{ "2358": {{ "remove": true, {src} }}, "10": {{ "set": {{ "pre": [2358] }}, {src} }} }} }}"#)), None, None);
		assert!(f.iter().any(|x| x.contains("no quest 2358 in the data")), "{f:#?}");
	}

	#[test]
	fn a_good_edit_passes() {
		let c = r#"{ "quests": {
			"10": { "set": { "pre": [11], "start": { "npc": [20], "object": [], "item": [40] } }, "source": { "kind": "in-game-check", "ref": "issue 1" }, "note": "checked in game" },
			"99": { "set": { "title": "New", "start": { "npc": [98], "object": [], "item": [] }, "end": { "npc": [20], "object": [] } },
				"source": [{ "kind": "recording", "ref": "session 1" }, { "kind": "client", "ref": "QuestCache" }], "note": "created" } },
			"npcs": { "98": { "set": { "name": "Giver" }, "addSpawns": { "1429": { "f": "e", "pts": [[10, 20]] } }, "source": { "kind": "recording", "ref": "session 1" }, "note": "created" } } }"#;
		let m = r#"{ "schema": 1, "quests": { "10": { "kinds": [{ "kind": "object-click", "confidence": "high" }],
			"params": [{ "kind": "object-click", "item": 40 }],
			"steps": [{ "n": 1, "action": "interact", "target": { "type": "object", "id": 30 }, "fact": "Open it.", "confidence": "high" }], "note": "recording" } } }"#;
		let o = r#"{ "about": "", "deliberate": { "pairs": [{ "a": ["turnin", 11], "b": ["task", 10], "why": "a report" }], "keep": [{ "q": 10 }] },
			"overrides": { "include": [{ "q": 10, "after": ["turnin", 11], "reason": "players do" }], "skip": [], "revert": [] } }"#;
		assert_eq!(findings(Some(c), Some(m), Some(o)), Vec::<String>::new());
	}

	// #1490: a correction set The Great Outdoors' `pre` to The Adventurer, which the data names as its breadcrumb (the
	// quest's `breadcrumbs` and The Adventurer's `breadcrumbFor`): prerequisite readers drop breadcrumbs, so the Codex
	// had no prerequisite. The check warns until both breadcrumb links are cleared, by the correction or in the data.
	#[test]
	fn a_prerequisite_that_is_also_a_breadcrumb_warns_until_both_links_are_cleared() {
		let mut t = tables();
		t.quests = parse_json(r#"{ "10": { "id": 10, "breadcrumbs": [11] }, "11": { "id": 11, "breadcrumbFor": 10 }, "12": { "id": 12 } }"#).unwrap();
		let run = |c: &str| -> Vec<String> {
			check(&CheckInputs { corrections: Some(("c", c)), mechanics: None, route_fixes: None, places: None, guide_fixes: None, data: Some(&t) })
				.into_iter()
				.map(|f| format!("{} {}: {}", f.severity, f.at, f.message))
				.collect()
		};
		let src = r#""source": { "kind": "recording", "ref": "refused before, offered after" }, "note": "a prerequisite""#;
		let pre = |extra: &str, other: &str| format!(r#"{{ "quests": {{ "10": {{ "set": {{ "pre": [11], "preAny": [11]{extra} }}, {src} }}{other} }} }}"#);
		let f = run(&pre("", ""));
		assert_eq!(f.len(), 2, "{f:#?}");
		assert!(f[0].starts_with("warning quests.10.set.pre: quest 11 is a prerequisite and a breadcrumb (quest 10's `breadcrumbs` list it)"), "{f:#?}");
		let f = run(&pre(r#", "breadcrumbs": []"#, ""));
		assert!(f.len() == 2 && f[1].contains("(its `breadcrumbFor` is 10)"), "{f:#?}");
		let cleared = format!(r#", "11": {{ "set": {{ "breadcrumbFor": null }}, {src} }}"#);
		assert_eq!(run(&pre(r#", "breadcrumbs": []"#, &cleared)), Vec::<String>::new());
		assert_eq!(run(&format!(r#"{{ "quests": {{ "10": {{ "set": {{ "pre": [12] }}, {src} }} }} }}"#)), Vec::<String>::new());
	}

	fn record_findings(p: Option<&str>, g: Option<&str>) -> Vec<String> {
		let t = tables();
		check(&CheckInputs { corrections: None, mechanics: None, route_fixes: None, places: p.map(|x| ("p", x)), guide_fixes: g.map(|x| ("g", x)), data: Some(&t) })
			.into_iter()
			.map(|f| format!("{} {} {}: {}", f.severity, f.file, f.at, f.message))
			.collect()
	}

	#[test]
	fn collect_notes_require_a_known_item_and_a_note() {
		let good = r#"{ "fixes": [{ "id": "2107-test", "at": { "quest": 10, "goal": "collect", "item": 40 }, "goalNote": "Kill the summoned creature, then open its bag.", "source": { "kind": "in-game-check", "ref": "issue 2107" }, "note": "checked", "issue": 2107 }] }"#;
		assert_eq!(record_findings(None, Some(good)), Vec::<String>::new());
		assert!(!record_findings(None, Some(&good.replace("\"item\": 40", "\"item\": 999999"))).is_empty());
		assert!(!record_findings(None, Some(&good.replace("\"goalNote\":", "\"tip\":"))).is_empty());
	}

	#[test]
	fn hearthstone_bind_notes_require_an_inn_name_and_a_note() {
		let good = r#"{ "fixes": [{ "id": "booty-bay-innkeeper-floor", "at": { "goal": "sethome", "sethome": "Booty Bay" }, "goalNote": "Innkeeper Skindle is downstairs", "source": { "kind": "client", "ref": "spawn.jsonl" }, "note": "checked" }] }"#;
		assert!(record_findings(None, Some(good)).is_empty());
		assert!(!record_findings(None, Some(&good.replace(r#""sethome": "Booty Bay""#, r#""sethome": """#))).is_empty());
		assert!(!record_findings(None, Some(&good.replace(r#""goalNote":"#, r#""tip":"#))).is_empty());
	}

	#[test]
	fn optional_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "in-game-check", "ref": "issue 1550" }, "note": "checked""#;
		let good = format!(r#"{{ "fixes": [ {{ "id": "optional", "at": {{ "quest": 10, "goal": "objective", "objective": 1 }}, "optional": true, {src} }} ] }}"#);
		assert_eq!(record_findings(None, Some(&good)), Vec::<String>::new());
		for value in ["false", "1", "\"true\"", "null"] {
			let bad = good.replace("\"optional\": true", &format!("\"optional\": {value}"));
			assert!(record_findings(None, Some(&bad)).iter().any(|f| f.contains("optional")), "{value}");
		}
		let mixed = good.replace("\"optional\": true", "\"optional\": true, \"tip\": \"A tip.\"");
		assert!(record_findings(None, Some(&mixed)).iter().any(|f| f.contains("optional")));
		let note = good.replace("\"optional\": true", "\"goalNote\": \"Mine the deposits.\"");
		assert_eq!(record_findings(None, Some(&note)), Vec::<String>::new());
		for value in ["false", "null", "\"\"", "\"two\\nlines\"", "\"two\\rlines\""] {
			let bad = note.replace("\"Mine the deposits.\"", value);
			assert!(record_findings(None, Some(&bad)).iter().any(|f| f.contains("goalNote")), "{value}");
		}
	}

	#[test]
	fn top_level_when_is_always_checked() {
		let src = r#""source": { "kind": "in-game-check", "ref": "issue #3596" }, "note": "checked""#;
		let record = |condition: &str, extra: &str| format!(r#"{{ "fixes": [ {{ "id": "condition", "at": {{ "quest": 10, "goal": "accept" }}, "when": {condition}{extra}, {src} }} ] }}"#);
		for extra in ["", r#", "tip": "A tip.""#] {
			for good in [
				r#""level>=14.5""#,
				r#""group 10""#,
				r#""!group 10""#,
				r#""has 40""#,
				r#""has 40 x2""#,
				r#""onquest 10,11""#,
				r#""!complete 11""#,
				r#""!knows 123""#,
				r#""rep \"Timbermaw Hold\" Neutral""#,
				r#""rep 576 Friendly""#,
			] {
				let f = record_findings(None, Some(&record(good, extra)));
				assert!(f.is_empty(), "{good} {extra}: {f:?}");
			}
			for bad in [
				r#""groupp 10""#,
				r#""group x""#,
				r#""group 12""#,
				r#""has 999999""#,
				r#""has 40 x0""#,
				r#""level>=14.""#,
				r#""level>=1""#,
				r#""!!complete 10""#,
				r#""onquest 10,""#,
				r#""onquest 12""#,
				r#""rep \"Timbermaw Hold\"""#,
				r#""rep \"Timbermaw Hold\" Friendlyish""#,
				r#""!rep \"Timbermaw Hold\" Neutral""#,
				"null",
				"42",
			] {
				let f = record_findings(None, Some(&record(bad, extra)));
				assert!(f.iter().any(|x| x.contains("fixes[0].when")), "{bad} {extra}: {f:?}");
			}
		}
		let f = record_findings(None, Some(&record(r#""groupp 10""#, r#", "optional": true"#)));
		assert!(f.iter().any(|x| x.contains("fixes[0].when")));
		assert!(f.iter().any(|x| x.contains("fixes[0].optional")));
	}

	#[test]
	fn places_and_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "in-game-check", "ref": "issue 1" }, "note": "checked""#;
		let p = format!(
			r#"{{ "places": [
				{{ "id": "1-a", "quest": 10, "objective": 1, "at": {{ "map": 1429, "x": 40.1, "y": 70.2, "frame": "era" }}, "issue": 1, {src} }},
				{{ "id": "1-b", "quest": 11, "objective": "ender", "path": {{ "map": 1429, "points": [[1, 2], [3, 4]] }}, {src} }},
				{{ "id": "1-c", "quest": 10, "objective": 2, "write": true, "faction": "Alliance", {src} }},
				{{ "id": "1-d", "quest": 10, "objective": 2, "faction": "Horde", "at": {{ "map": 2521, "x": 1, "y": 1, "frame": "live" }}, {src} }} ] }}"#
		);
		let g = format!(
			r#"{{ "fixes": [ {{ "id": "1-t", "at": {{ "quest": 10, "goal": "accept" }}, "tip": "A tip.", {src} }}, {{ "id": "1-l", "at": {{ "quest": 11, "goal": "objective", "objective": 1 }}, "level": 14, {src} }}, {{ "id": "1-w", "at": {{ "quest": 11, "goal": "turnin" }}, "when": "level>=23", {src} }}, {{ "id": "1-k", "at": {{ "quest": 11, "goal": "accept" }}, "when": "!knows 1229517", {src} }}, {{ "id": "1-c", "at": {{ "quest": 11, "goal": "objective", "objective": 1 }}, "when": "complete 11", {src} }}, {{ "id": "1-d", "at": {{ "quest": 10, "goal": "turnin" }}, "when": "!turnedin 11", {src} }}, {{ "id": "1-b", "at": {{ "quest": 10, "goal": "objective", "objective": 1 }}, "background": {{ "title": "Beaks as you go", "mobs": [20], "mention": "They count here.", "finish": {{ "title": "Finish the beaks", "map": 1413, "x": 50.5, "y": 25 }} }}, {src} }}, {{ "id": "1-f", "at": {{ "guide": "forever/horde/04-the-barrens", "goal": "fly", "fly": "Ratchet" }}, "when": "onquest 10,11", {src} }} ] }}"#
		);
		assert_eq!(record_findings(Some(&p), Some(&g)), Vec::<String>::new());
		let bad_p = r#"{ "places": [
			{ "id": "x", "quest": 77, "objective": "middle", "at": { "map": 9999, "x": 140, "y": 1, "frame": "classic" } },
			{ "id": "x", "quest": 10, "objective": 1, "write": true, "source": { "kind": "in-game-check", "ref": "r" }, "note": "n" },
			{ "id": "y", "quest": 10, "objective": 1, "at": { "map": 1429, "x": 1, "y": 1 }, "path": { "map": 1429, "points": [] }, "source": { "kind": "in-game-check", "ref": "r" }, "note": "n" },
			{ "id": "w", "quest": 10, "objective": 2, "faction": "Both", "at": { "map": 2521, "x": 1, "y": 1, "frame": "era" }, "source": { "kind": "in-game-check", "ref": "r" }, "note": "n" } ] }"#;
		let bad_g = r#"{ "fixes": [ { "id": "z", "at": { "quest": 10, "goal": "pickup" }, "tip": "two\nlines", "level": 70 }, { "id": "y", "at": { "quest": 10, "goal": "accept" }, "tip": "A tip.", "after": true }, { "id": "v", "at": { "quest": 10, "goal": "turnin" }, "when": "onquest 12" }, { "id": "u", "at": { "quest": 10, "goal": "accept" }, "background": { "title": "", "mobs": [21], "finish": { "title": "F", "map": 1413, "x": 150, "y": 1 } } }, { "id": "t", "at": { "goal": "fly", "fly": "Ratchet" }, "tip": "A tip." }, { "id": "s", "at": { "quest": 10, "goal": "turnin" }, "when": "onquest" }, { "id": "r", "at": { "quest": 11, "goal": "turnin" }, "when": "!knows camp" }, { "id": "q", "at": { "quest": 11, "goal": "turnin" }, "when": "complete 12" }, { "id": "p", "at": { "quest": 11, "goal": "turnin" }, "when": "turnedin x" } ] }"#;
		let f = record_findings(Some(bad_p), Some(bad_g));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		for s in [
			"error p places[0].quest: no quest 77 in the data",
			"places[0].objective: \"middle\"",
			"places[0].at.map: map 9999 has no map frame",
			"places[0].at.x: 140 must be a map coordinate",
			"places[0].at.frame",
			"places[0].source: every entry needs a source",
			"places[1].id: id \"x\" is used twice",
			"places[2]: a place has either",
			"places[2]: quest 10 objective 1 is placed by x too",
			"places[3].faction: \"Both\" is not Alliance or Horde",
			"places[3].at.frame: map 2521 has no Era bounds",
			"fixes[0].at.goal",
			"fixes[0]: a guide fix sets a `tip`, `goalNote`, `optional: true`, a `level` gate, a `when`, `along: false`, `early`, `background`, `races`, `follows`, `split`, `step`, `way`, `levels` or `rows`",
			"fixes[1].after: `after` is true, on a level gate",
			"fixes[2].when: no quest 12 in the data",
			"fixes[4].at.guide: a flight anchor names its guide id",
			"fixes[4].at: a flight anchor carries a `when` only",
			"fixes[5].when: \"onquest\": `level>=N`",
			"fixes[6].when: \"!knows camp\": `level>=N`",
			"fixes[7].when: no quest 12 in the data",
			"fixes[8].when: \"turnedin x\": `level>=N`",
			"fixes[3].background.title: one line of text",
			"fixes[3].background.mobs[0]",
			"fixes[3].background.finish.x: a map percent",
			"fixes[3].at.goal: a `background` fix is on an objective goal",
		] {
			assert!(has(s), "{s}: {f:#?}");
		}
	}

	#[test]
	fn races_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "recording", "ref": "r" }, "note": "checked""#;
		let good = format!(
			r#"{{ "fixes": [ {{ "id": "r-1", "faction": "Alliance", "at": {{ "quest": 10, "goal": "quest" }}, "races": "all", {src} }}, {{ "id": "r-2", "at": {{ "quest": 11, "goal": "accept" }}, "races": "Human,NightElf,Skyborne", {src} }}, {{ "id": "r-3", "at": {{ "quest": 11, "goal": "turnin" }}, "races": "Dwarf,Gnome,NightElf,Skyborne", {src} }} ] }}"#
		);
		assert_eq!(record_findings(None, Some(&good)), Vec::<String>::new());
		let bad = format!(
			r#"{{ "fixes": [ {{ "id": "r-1", "at": {{ "quest": 10, "goal": "quest" }}, "races": "Elf", {src} }}, {{ "id": "r-2", "at": {{ "quest": 10, "goal": "turnin" }}, "races": "all", {src} }}, {{ "id": "r-3", "at": {{ "quest": 11, "goal": "quest" }}, "tip": "A tip.", {src} }}, {{ "id": "r-4", "at": {{ "quest": 11, "goal": "accept" }}, "races": "all", "tip": "A tip.", {src} }} ] }}"#
		);
		let f = record_findings(None, Some(&bad));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		for s in [
			"fixes[0].races: \"Elf\": `all` or a list of races",
			"fixes[0]: quest 10 has a quest-wide `races` fix and 1 more: one race list per quest",
			"fixes[2].at.goal: a quest anchor carries `races` only",
			"fixes[3]: a `races` fix uses a record of its own",
		] {
			assert!(has(s), "{s}: {f:#?}");
		}
	}

	#[test]
	fn move_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "recording", "ref": "r" }, "note": "checked""#;
		let good = format!(
			r#"{{ "fixes": [ {{ "id": "m-1", "at": {{ "quest": 10, "goal": "turnin" }}, "follows": {{ "quest": 11, "goal": "turnin" }}, {src} }}, {{ "id": "m-2", "at": {{ "quest": 11, "goal": "accept" }}, "split": {{ "title": "Baros Alexston", "tip": "A tip." }}, {src} }}, {{ "id": "m-3", "at": {{ "quest": 10, "goal": "accept", "guide": "forever/r" }}, "step": {{ "copy": true, "way": true, "guide": "forever/l", "after": {{ "quest": 11, "goal": "objective", "objective": 1 }}, "tip": "A tip." }}, {src} }}, {{ "id": "m-4", "at": {{ "quest": 10, "goal": "accept", "guide": "forever/r" }}, "step": {{ "copy": true, "guide": "forever/w", "after": {{ "quest": 11, "goal": "accept" }} }}, {src} }} ] }}"#
		);
		assert_eq!(record_findings(None, Some(&good)), Vec::<String>::new());
		let bad = format!(
			r#"{{ "fixes": [ {{ "id": "m-1", "at": {{ "quest": 10, "goal": "turnin" }}, "follows": {{ "quest": 12, "goal": "pickup" }}, "tip": "A tip.", {src} }}, {{ "id": "m-2", "at": {{ "quest": 11, "goal": "accept" }}, "split": {{ "tip": "two\nlines" }}, {src} }}, {{ "id": "m-3", "at": {{ "quest": 10, "goal": "accept" }}, "step": {{ "copy": false, "after": {{ "quest": 11 }} }}, {src} }} ] }}"#
		);
		let f = record_findings(None, Some(&bad));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		for s in [
			"fixes[0].follows: a `follows` fix uses a record of its own",
			"fixes[1].split.title: one line of text",
			"fixes[1].split.tip: one line of text",
			"fixes[2].step.copy: `copy` is true, or left out",
			"fixes[2].step.after.goal: ",
		] {
			assert!(has(s), "{s}: {f:#?}");
		}
	}

	#[test]
	fn way_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "in-game-check", "ref": "r" }, "note": "checked""#;
		let good = format!(
			r#"{{ "fixes": [ {{ "id": "w-1", "faction": "Horde", "at": {{ "quest": 10, "goal": "turnin" }}, "way": {{ "at": {{ "map": 1429, "x": 49.2, "y": 78.6, "frame": "era" }}, "label": "Sorrow Hill", "title": "To Sorrow Hill" }}, {src} }} ] }}"#
		);
		assert_eq!(record_findings(None, Some(&good)), Vec::<String>::new());
		let bad = format!(
			r#"{{ "fixes": [ {{ "id": "w-1", "at": {{ "quest": 10, "goal": "turnin" }}, "way": {{ "at": {{ "map": 1429, "x": 140, "y": 1 }}, "label": "two\nlines" }}, {src} }}, {{ "id": "w-2", "at": {{ "quest": 11, "goal": "turnin" }}, "way": {{ "at": {{ "map": 1429, "x": 1, "y": 1 }} }}, "tip": "A tip.", {src} }} ] }}"#
		);
		let f = record_findings(None, Some(&bad));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		for s in ["fixes[0].way.at.x: 140 must be a map coordinate", "fixes[0].way.label: one line of text", "fixes[1].way: a `way` fix uses a record of its own"] {
			assert!(has(s), "{s}: {f:#?}");
		}
	}

	#[test]
	fn levels_and_way_when_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "recording", "ref": "r" }, "note": "checked""#;
		let good = format!(
			r#"{{ "fixes": [ {{ "id": "l-1", "at": {{ "goal": "levels", "guide": "forever/a" }}, "levels": {{ "top": 33 }}, {src} }}, {{ "id": "w-1", "faction": "Alliance", "at": {{ "quest": 10, "goal": "turnin" }}, "way": {{ "when": "onquest 10" }}, {src} }}, {{ "id": "w-2", "at": {{ "quest": 11, "goal": "turnin" }}, "way": {{ "when": ["!complete 11", "!zone \"Ironforge\""] }}, {src} }}, {{ "id": "w-5", "at": {{ "quest": 11, "goal": "accept" }}, "way": {{ "keep": {{ "kind": "door", "reason": "the walking maps have no way inside" }} }}, {src} }} ] }}"#
		);
		assert_eq!(record_findings(None, Some(&good)), Vec::<String>::new());
		let bad = format!(
			r#"{{ "fixes": [ {{ "id": "l-1", "at": {{ "goal": "levels", "guide": "forever/a", "quest": 10 }}, "levels": {{ "top": 70 }}, {src} }}, {{ "id": "l-2", "at": {{ "goal": "levels" }}, "levels": {{ "top": 30 }}, "tip": "A tip.", {src} }}, {{ "id": "l-3", "at": {{ "quest": 10, "goal": "turnin" }}, "levels": {{ "top": 30 }}, {src} }}, {{ "id": "w-3", "at": {{ "quest": 12, "goal": "turnin" }}, "way": {{}}, {src} }}, {{ "id": "w-4", "at": {{ "quest": 12, "goal": "accept" }}, "way": {{ "when": "onquest x" }}, {src} }}, {{ "id": "w-6", "at": {{ "quest": 12, "goal": "accept" }}, "way": {{ "keep": {{ "kind": "shortcut", "reason": "" }} }}, {src} }} ] }}"#
		);
		let f = record_findings(None, Some(&bad));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		for s in [
			"fixes[0].at: a levels anchor names its guide id and no quest",
			"fixes[0].levels.top: 70 must be a level, 2 to 60",
			"fixes[1].at: a levels anchor names its guide id",
			"fixes[1].levels: a `levels` fix uses a record of its own",
			"fixes[2].at.goal: a `levels` fix is on a guide's `levels` anchor",
			"fixes[3].way: a way fix moves the walk's end (`at`), holds it (`when`) or keeps it a step (`keep`)",
			"fixes[5].way.keep.kind: \"shortcut\": door, instance, boarding, phasing or safety",
			"fixes[5].way.keep.reason: one line of text",
			"fixes[4].way.when: \"onquest x\": `onquest Q[,Q...]` names quest ids",
		] {
			assert!(has(s), "{s}: {f:#?}");
		}
	}

	// Rows: the goal lines a tip used to describe (Tanaris Field Sampling's untested samples looted and used).
	#[test]
	fn rows_guide_fixes_are_checked() {
		let src = r#""source": { "kind": "recording", "ref": "r" }, "note": "checked""#;
		let good = format!(
			r#"{{ "fixes": [ {{ "id": "r-1", "at": {{ "quest": 10, "goal": "objective", "objective": 1 }}, "rows": {{ "before": ["collect 40 @50.2,31.6 map 1446", "use 40 quest 10.1 @50.2,31.6 map 1446"] }}, {src} }}, {{ "id": "r-2", "at": {{ "quest": 11, "goal": "turnin" }}, "rows": {{ "after": ["equip 40", "task \"Wave at the guard\""] }}, {src} }}, {{ "id": "r-3", "at": {{ "quest": 11, "goal": "accept" }}, "rows": {{ "before": ["accept 10 optional", "turnin 10 optional"] }}, {src} }} ] }}"#
		);
		assert_eq!(record_findings(None, Some(&good)), Vec::<String>::new());
		let bad = format!(
			r#"{{ "fixes": [ {{ "id": "r-1", "at": {{ "quest": 10, "goal": "objective", "objective": 1 }}, "rows": {{}}, {src} }}, {{ "id": "r-2", "at": {{ "quest": 10, "goal": "accept" }}, "rows": {{ "before": ["fly Gadgetzan", "  use 40", "use 40\nuse 40", "use 999999", "accept 999999 optional"] }}, {src} }}, {{ "id": "r-3", "at": {{ "quest": 11, "goal": "accept" }}, "rows": {{ "after": ["use 40"] }}, "tip": "A tip.", {src} }}, {{ "id": "r-4", "at": {{ "quest": 11, "goal": "turnin" }}, "rows": {{ "after": [] }}, {src} }} ] }}"#
		);
		let f = record_findings(None, Some(&bad));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		for s in [
			"fixes[0].rows: rows add lines `before` or `after` the anchored goal",
			"fixes[1].rows.before[0]",
			"a row starts with one of use, interact, talk",
			"fixes[1].rows.before[1]: a goal line: one line of text with no indent",
			"fixes[1].rows.before[2]: a goal line: one line of text with no indent",
			"fixes[1].rows.before[3]: no item 999999 in the data",
			"fixes[1].rows.before[4]: no quest 999999 in the data",
			"fixes[2].rows: a `rows` fix uses a record of its own",
			"fixes[3].rows.after: a list of goal lines",
		] {
			assert!(has(s), "{s}: {f:#?}");
		}
	}

	#[test]
	fn mistakes_are_named() {
		let c = r#"{ "quests": {
			"10": { "set": { "pre": [12], "racez": 1 } },
			"10": { "set": {}, "note": "twice" },
			"77": { "set": { "races": 1 }, "note": "absent" } },
			"items": { "41": { "removeDrops": { "npc": [20] }, "note": "absent" } } }"#;
		let f = findings(Some(c), None, None);
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		assert!(has("error c quests.10: written twice"), "{f:#?}");
		assert!(has("no quest 77 in the data, and the correction lacks title, start, end"), "{f:#?}");
		assert!(has("no item 41 in the data"), "{f:#?}");
		assert!(has("error c quests.77.source: every entry needs a source"), "{f:#?}");
		let f = findings(Some(r#"{ "quests": { "10": { "set": { "races": 1 }, "source": { "kind": "website", "ref": "" }, "note": "x" } } }"#), None, None);
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		assert!(has("quests.10.source.kind: \"website\" is none of recording"), "{f:#?}");
		assert!(has("quests.10.source.ref: ref says which table"), "{f:#?}");
		let o = r#"{ "deliberate": { "pairs": [{ "a": ["turnin", 6], "b": ["went", 10] }] },
			"overrides": { "include": [{ "q": 10, "reason": "x" }], "skip": [{ "q": 10, "reason": "y" }, { "q": 5, "reason": "z" }], "revert": [{ "s": ["accept", 10], "reason": "r" }] } }"#;
		let f = findings(None, None, Some(o));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		assert!(has("quest 10 is both included and skipped"), "{f:#?}");
		assert!(has("overrides.skip[1].q: no quest 5 in the data"), "{f:#?}");
		assert!(has("deliberate.pairs[0].a[1]: no quest 6 in the data"), "{f:#?}");
		assert!(has("error o deliberate.pairs[0].b"), "{f:#?}");
		assert!(has("reverting its step keeps nothing"), "{f:#?}");
		let o = r#"{ "overrides": { "include": [{ "q": 10, "reason": "x" }], "skip": [{ "q": 10, "reason": "y", "faction": "Alliance" }] } }"#;
		let f = findings(None, None, Some(o));
		assert!(!f.iter().any(|x| x.contains("both included and skipped")), "a one-side skip leaves the include for the other side: {f:#?}");
		let m = r#"{ "schema": 1, "quests": { "10": { "kinds": [{ "kind": "teleport" }], "steps": [{ "n": 1, "action": "use" }], "note": "x" } }, "corrections": {} }"#;
		let f = findings(Some(r#"{ "mechanics": { "10": { "params": [{ "kind": "delayed-offer" }], "note": "x" } } }"#), Some(m), None);
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		assert!(has("error m corrections: mechanics corrections live in forever-db/corrections/mechanics.json"), "{f:#?}");
		assert!(has("error c mechanics.10.source: every entry needs a source"), "{f:#?}");
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		assert!(has("warning m quests.10.kinds[0].kind: teleport is not a kind"), "{f:#?}");
		assert!(has("error m quests.10.steps[0].fact"), "{f:#?}");
	}

	#[test]
	fn a_leftout_record_names_the_quest_the_guide_and_why() {
		let o = r##"{ "overrides": { "leftout": [{ "q": 10, "guide": "forever/horde/x", "reason": "slow", "issue": "#2635" }, { "q": 5, "reason": "" },
			{ "q": 10, "guide": "forever/horde/x", "reason": "again" }, { "q": 10, "guide": "forever/horde/y", "reason": "r", "why": "x" }] } }"##;
		let f = findings(None, None, Some(o));
		let has = |s: &str| f.iter().any(|x| x.contains(s));
		assert!(!has("leftout[0]"), "a full record is fine: {f:#?}");
		assert!(has("overrides.leftout[1].q: no quest 5 in the data"), "{f:#?}");
		assert!(has("overrides.leftout[1].guide: guide is required"), "{f:#?}");
		assert!(has("overrides.leftout[1].reason: reason is required"), "{f:#?}");
		assert!(has("warning o overrides.leftout[2]: quest 10 in \"forever/horde/x\" is already in leftout"), "{f:#?}");
		assert!(has("overrides.leftout[3]"), "an unknown key: {f:#?}");
	}

	#[test]
	fn a_skip_or_an_override_pair_may_hold_for_one_side() {
		// (c18: Silver Heart is skipped on the Horde's routes only; Donova's New Springs waits for the
		// Horde's last Felwood leg.)
		let o = r#"{ "overrides": { "skip": [{ "q": 10, "reason": "y", "faction": "Horde" }, { "q": 10, "reason": "z", "faction": "Orcs" }],
			"pairs": [{ "a": ["turnin", 10], "b": ["accept", 10], "faction": "Alliance" }, { "a": ["turnin", 10], "b": ["accept", 10], "faction": "both" }] } }"#;
		let f = findings(None, None, Some(o));
		assert!(!f.iter().any(|x| x.contains("skip[0]") || x.contains("pairs[0]")), "{f:#?}");
		assert!(f.iter().any(|x| x.contains("overrides.skip[1].faction") && x.contains("is not Alliance or Horde")), "{f:#?}");
		assert!(f.iter().any(|x| x.contains("overrides.pairs[1].faction") && x.contains("is not Alliance or Horde")), "{f:#?}");
	}

	#[test]
	fn a_folder_of_section_files_reads_as_one_document() {
		let d = std::env::temp_dir().join(format!("forge-corr-dir-{}", std::process::id()));
		std::fs::create_dir_all(&d).unwrap();
		std::fs::write(d.join("quests.json"), "{ \"10\": { \"set\": { \"level\": 3 } },\n \"10\": { \"set\": { \"level\": 4 } } }\n").unwrap();
		std::fs::write(d.join("mechanics.json"), "{ \"10\": { \"params\": [] } }\n").unwrap();
		let text = read_text(&d).unwrap();
		let v = load(&d).unwrap();
		assert_eq!(v.get("quests").get("10").get("set").get("level").num(), 4.0);
		assert!(v.get("npcs").is_obj() && v.get("items").is_obj());
		assert!(v.get("mechanics").get("10").is_obj());
		// a key written twice in a section file is still seen, at its section's path
		assert!(duplicate_keys(&text).contains(&("quests".to_string(), "10".to_string())));
		let _ = std::fs::remove_dir_all(&d);
		// a checkout without the folder: the old single file, for one release
		let root = std::env::temp_dir().join(format!("forge-corr-root-{}", std::process::id()));
		std::fs::create_dir_all(root.join("tools/lib/data")).unwrap();
		std::fs::write(root.join(OLD_FILE), "{ \"quests\": {} }\n").unwrap();
		assert_eq!(locate(&root), root.join(OLD_FILE));
		std::fs::create_dir_all(root.join(DIR)).unwrap();
		assert_eq!(locate(&root), root.join(DIR));
		let _ = std::fs::remove_dir_all(&root);
	}

	#[test]
	fn the_overlay_takes_mechanics_flat_or_under_quests() {
		let public = parse_json(r#"{ "quests": {}, "mechanics": { "114": { "params": [{ "kind": "delayed-offer", "sec": 10 }], "note": "public" } } }"#).unwrap();
		let private =
			parse_json(r#"{ "_about": "x", "mechanics": { "quests": { "603": { "params": [{ "kind": "delayed-offer", "sec": 5 }], "note": "nested" } }, "1064": { "note": "flat" } } }"#).unwrap();
		let m = overlay(&public, &private).get("mechanics");
		assert_eq!(m.get("114").get("note").as_str(), Some("public"));
		assert_eq!(m.get("603").get("params").items()[0].get("sec").num(), 5.0);
		assert_eq!(m.get("1064").get("note").as_str(), Some("flat"));
		assert!(m.get("quests").is_undef(), "the nesting key is not an id");
	}

	#[test]
	fn origins_tell_the_private_overlay_from_the_public_corrections() {
		let public = parse_json(
			r##"{ "quests": { "10": { "set": { "minLevel": 5, "end": { "npc": [] } }, "source": [{ "kind": "recording", "ref": "#1" }, { "kind": "page", "ref": "x" }] } },
			"npcs": { "20": { "set": { "level": 30 }, "addSpawns": { "1": {} }, "source": { "kind": "tdb", "ref": "y" } } },
			"mechanics": { "114": { "params": [], "source": { "kind": "in-game-check", "ref": "#613" } } } }"##,
		)
		.unwrap();
		let private =
			parse_json(r#"{ "quests": { "10": { "set": { "end": { "object": [5] } } }, "11": { "set": { "pre": [9] } } }, "mechanics": { "quests": { "603": { "params": [] } } } }"#).unwrap();
		let got: Vec<(&str, i64, String, bool, Vec<String>)> = origins(&public, &private).into_iter().map(|o| (o.kind, o.id, o.field, o.private, o.kinds)).collect();
		let k = |v: &[&str]| v.iter().map(|s| s.to_string()).collect::<Vec<_>>();
		assert_eq!(
			got,
			vec![
				("quest", 10, "min_level".into(), false, k(&["recording", "page"])),
				("quest", 10, "end".into(), true, vec![]),
				("quest", 11, "prereqs".into(), true, vec![]),
				("npc", 20, "npc_level".into(), false, k(&["tdb"])),
				("npc", 20, "spawns".into(), false, k(&["tdb"])),
				("mechanic", 114, "*".into(), false, k(&["in-game-check"])),
				("mechanic", 603, "*".into(), true, vec![]),
			]
		);
		assert!(origins(&public, &V::Null).iter().all(|o| !o.private));
	}
}
