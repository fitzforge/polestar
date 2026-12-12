//! build.js `mergeCodex(inputs)` for a release build (no AtlasLoot, RareScanner or
//! dungeons.json): data/forever + the client facts + the cached web facts + the recorded item
//! sources + the curated tables and guides -> the Codex.

use std::collections::BTreeSet;

use forge_guide::js::{str_to_num, Obj, V};
use forge_guide::races::CLASSES;
use rustc_hash::{FxHashMap, FxHashSet};

use super::client::ClientItem;
use super::instances::{build_instances, Ctx};
use super::spawns::{spawn_count, spawns_of, spawns_v};
use super::util::{by_num, int, junk, key, kstr, math_round, norm_name, nums, oentries, opt, or_m1, ord, round1, slug};
use super::{questlog, Inputs};

const RANK: [(&str, f64); 12] = [
	("recordings", 0.0),
	("client", 1.0),
	("curated", 2.0),
	("guides", 3.0),
	("questie", 4.0),
	("rarescanner", 4.0),
	("dungeons", 4.0),
	("journal", 4.0),
	("forever", 4.0),
	("pfquest", 5.0),
	("atlasloot", 5.0),
	("web", 6.0),
];
const RANK_UNKNOWN: f64 = 7.0;
const TYPE_ORDER: [&str; 10] = ["vendor", "quest", "gift", "craft", "rep", "pvp", "drop", "object", "container", "world"];
const WORLD_DROP_NPCS: usize = 12;
const LOOT_CAP: usize = 150;
const SERVICE_ROLES: [&str; 17] = [
	"vendor",
	"repair",
	"innkeeper",
	"banker",
	"auctioneer",
	"flightmaster",
	"battlemaster",
	"spirithealer",
	"stablemaster",
	"transmogrifier",
	"trainer",
	"weapon",
	"sells:food",
	"sells:arrows",
	"sells:bullets",
	"sells:ranged",
	"sells:general",
];
const STANDING_FLOOR: [f64; 8] = [-42000.0, -6000.0, -3000.0, 0.0, 3000.0, 9000.0, 21000.0, 42000.0];

fn rank(f: &str) -> Option<f64> {
	RANK.iter().find(|(n, _)| *n == f).map(|(_, r)| *r)
}

fn key_field(ty: &str) -> Option<&'static str> {
	match ty {
		"vendor" | "drop" | "gift" => Some("npc"),
		"object" => Some("object"),
		"quest" => Some("quest"),
		"craft" => Some("spell"),
		"rep" => Some("faction"),
		"container" => Some("item"),
		_ => None,
	}
}

fn source_fields(ty: &str) -> &'static [&'static str] {
	match ty {
		"vendor" => &["npc", "cost", "limited"],
		"drop" => &["npc", "chance", "instance"],
		"object" => &["object", "chance", "instance"],
		"quest" => &["quest", "choice"],
		"gift" => &["npc", "spell"],
		"craft" => &["spell", "skillLine", "profession", "skill"],
		"rep" => &["faction", "standing", "npc"],
		"pvp" => &["rank", "npc"],
		"container" => &["item", "chance"],
		"world" => &["minLevel", "maxLevel"],
		_ => &[],
	}
}

/// The most sources of a type an item keeps. Vendors have none: Lookup ranks an item's sellers by the
/// player's travel to each, so cutting them by id left whole cities out (Red Dye kept ten sellers, none in
/// Ironforge, and an Ironforge player was sent to Loch Modan, #2719).
fn cap(ty: &str) -> Option<usize> {
	match ty {
		"drop" => Some(10),
		"object" => Some(6),
		"container" => Some(6),
		_ => None,
	}
}

fn is_service(role: &str) -> bool {
	SERVICE_ROLES.contains(&role)
}

/// `sellsRole(classId, subclassId)`: what a vendor of an item of this class
/// sells, for Nearby services' vendor page (Nav/Nearby.lua): food and drink,
/// arrows, bullets, or bows, guns and crossbows.
pub fn sells_role(class_id: Option<f64>, subclass_id: Option<f64>) -> Option<&'static str> {
	match (class_id?, subclass_id?) {
		(c, s) if c == 0.0 && s == 5.0 => Some("sells:food"),
		(c, s) if c == 6.0 && s == 2.0 => Some("sells:arrows"),
		(c, s) if c == 6.0 && s == 3.0 => Some("sells:bullets"),
		(c, s) if c == 2.0 && (s == 2.0 || s == 3.0 || s == 18.0) => Some("sells:ranged"),
		_ => None,
	}
}

/// `isGeneralGoods(subName)`: the title of a general goods vendor, for Nearby
/// services' vendor page. By title, as no item tells one apart: cooks sell
/// their flint and wood, innkeepers their water, and general goods have no
/// item class. "General Trade Goods" sellers are trade suppliers, so no match.
pub fn is_general_goods(sub_name: &str) -> bool {
	let title = sub_name.to_lowercase();
	["general goods", "general supplies", "general & trade"].iter().any(|t| title.contains(t))
}

/// `fromLabels(list)`.
fn from_labels(list: &V) -> Vec<String> {
	let mut out: Vec<String> = Vec::new();
	let mut add = |s: &str| {
		if !out.iter().any(|x| x == s) {
			out.push(s.to_string());
		}
	};
	for s in list.items() {
		let s = s.to_js_string();
		if s.starts_with("questie") {
			add("questie");
		} else if s == "pfquest" {
			add("pfquest");
		} else if s.starts_with("record") {
			add("recordings");
		} else if rank(&s).is_some() {
			add(&s);
		}
	}
	if out.is_empty() {
		out.push("forever".into());
	}
	out
}

fn from_v(list: &[String]) -> V {
	V::from(list.iter().map(|s| V::str(s)).collect::<Vec<V>>())
}

fn from_of(s: &V) -> Vec<String> {
	s.get("from").items().iter().map(V::to_js_string).collect()
}

fn sort_from(from: Vec<String>) -> Vec<String> {
	let mut u: Vec<String> = Vec::new();
	for f in from {
		if !u.contains(&f) {
			u.push(f);
		}
	}
	u.sort_by(|a, b| {
		let d = rank(a).unwrap_or(RANK_UNKNOWN) - rank(b).unwrap_or(RANK_UNKNOWN);
		if d != 0.0 {
			ord(d)
		} else if a < b {
			std::cmp::Ordering::Less
		} else {
			std::cmp::Ordering::Greater
		}
	});
	u
}

fn standing_of(value: f64) -> f64 {
	let mut s = 1.0;
	for (i, f) in STANDING_FLOOR.iter().enumerate() {
		if value >= *f {
			s = (i + 1) as f64;
		}
	}
	s
}

// Carry the pickup threshold separately from the combined reward gate.
fn quest_accept_rep(q: &V) -> Option<Obj> {
	let min = q.get("minRep");
	let faction = whole_id(&min.get("faction"))?;
	let value = min.get("value").as_num()?;
	let standing = standing_of(value);
	let points = value - STANDING_FLOOR[standing as usize - 1];
	if standing == 1.0 && points <= 0.0 {
		return None;
	}
	let rep = Obj::new();
	rep.set("faction", faction);
	rep.set("standing", standing);
	if points > 0.0 {
		rep.set("points", points);
	}
	Some(rep)
}

/// `questRep(q)` -> (faction, standing).
pub fn quest_rep(q: &V) -> Option<(V, f64)> {
	let mut best: Option<(V, f64)> = None;
	if !q.truthy() {
		return None;
	}
	for r in [q.get("minRep"), q.get("reputation")] {
		if !r.truthy() || !r.get("faction").truthy() || !r.get("value").is_num() {
			continue;
		}
		let standing = standing_of(r.get("value").num());
		if standing <= 1.0 {
			continue;
		}
		if best.as_ref().is_none_or(|b| standing > b.1) {
			best = Some((r.get("faction"), standing));
		}
	}
	best
}

fn side_of(side: &V) -> V {
	match side {
		V::Str(s) if &**s == "Alliance" || &**s == "A" => V::str("A"),
		V::Str(s) if &**s == "Horde" || &**s == "H" => V::str("H"),
		V::Num(n) if *n == 1.0 => V::str("A"),
		V::Num(n) if *n == 2.0 => V::str("H"),
		_ => V::Null,
	}
}

fn faction_of_races(races: &V) -> V {
	let Some(r) = int(races).filter(|r| *r != 0.0) else { return V::Null };
	let r = crate::jsv::to_int32(r);
	// FACTION_RACES: Alliance 1|4|8|64 = 77, Horde 2|16|32|128 = 178.
	let a = r & 77 != 0;
	let h = r & 178 != 0;
	if a && !h {
		V::str("A")
	} else if h && !a {
		V::str("H")
	} else {
		V::Null
	}
}

/// `new RegExp(`\\b${word}\\b`).test(s)` for an ASCII word.
fn has_word(s: &str, word: &str) -> bool {
	let wc = |c: u8| c.is_ascii_alphanumeric() || c == b'_';
	let b = s.as_bytes();
	let mut from = 0;
	while let Some(p) = s[from..].find(word) {
		let at = from + p;
		let end = at + word.len();
		let before = at == 0 || !wc(b[at - 1]);
		let after = end == b.len() || !wc(b[end]);
		if before && after && !word.is_empty() {
			return true;
		}
		from = at + 1;
		while from < s.len() && !s.is_char_boundary(from) {
			from += 1;
		}
		if from >= s.len() {
			break;
		}
	}
	false
}

/// A candidate source: `{ type, ...fields, from }` (from: an array shared by an input's candidates).
#[derive(Clone)]
pub struct Cand {
	pub ty: &'static str,
	f: [(&'static str, V); 4],
	from: V,
}

impl Cand {
	fn get(&self, k: &str) -> V {
		self.f.iter().find(|(n, _)| !n.is_empty() && *n == k).map(|(_, v)| v.clone()).unwrap_or(V::Undef)
	}
	fn set(&mut self, k: &'static str, v: V) {
		match self.f.iter_mut().find(|(n, _)| *n == k) {
			Some(e) => e.1 = v,
			None => {
				let slot = self.f.iter_mut().find(|(n, _)| n.is_empty()).expect("codex: a candidate source has at most four fields");
				*slot = (k, v);
			}
		}
	}
	fn rank(&self) -> f64 {
		match &self.from {
			V::Arr(a) => a.0.borrow().iter().map(|f| f.as_str().and_then(rank).unwrap_or(RANK_UNKNOWN)).fold(f64::INFINITY, f64::min),
			_ => f64::INFINITY,
		}
	}
}

fn src(ty: &'static str, fields: &[(&'static str, V)], from: &V) -> Cand {
	let mut f: [(&'static str, V); 4] = Default::default();
	for (slot, field) in f.iter_mut().zip(fields) {
		*slot = field.clone();
	}
	Cand { ty, f, from: from.clone() }
}

fn nonnull(v: &V) -> bool {
	!matches!(v, V::Undef | V::Null | V::Bool(false))
}

/// `sortFrom(list.flatMap((c) => c.from))`.
fn sort_from_cands<'a>(srcs: impl Iterator<Item = &'a Cand>) -> Vec<String> {
	let mut u: Vec<forge_guide::js::Str> = Vec::new();
	for s in srcs {
		if let V::Arr(a) = &s.from {
			for f in a.0.borrow().iter() {
				let f = f.as_rc_str().unwrap_or_else(|| f.to_js_string().into());
				if !u.contains(&f) {
					u.push(f);
				}
			}
		}
	}
	sort_from(u.iter().map(|s| s.to_string()).collect())
}

/// `finalizeSources(cands, npcLevel, isBoss, onCut)`; onCut gets each cut source's type and npc.
fn finalize_sources(cands: &[&Cand], npc_level: &dyn Fn(&V) -> Option<(f64, f64)>, is_boss: &dyn Fn(&V) -> bool, on_cut: &mut dyn FnMut(&str, &V)) -> Vec<Obj> {
	// `${c.type}|${c[kf]}`: numbers by value (a string spelling one is the same key).
	#[derive(PartialEq, Eq, Hash)]
	enum K {
		Num(u64),
		Str(String),
	}
	let mut groups: Vec<Vec<&Cand>> = Vec::new();
	let mut gix: FxHashMap<(&'static str, K), usize> = FxHashMap::default();
	for c in cands {
		let kv = key_field(c.ty).map(|kf| c.get(kf)).unwrap_or(V::str(""));
		let k = match kv {
			V::Num(n) => K::Num(if n == 0.0 { 0 } else { n.to_bits() }),
			v => {
				let s = v.to_js_string();
				let n = str_to_num(&s);
				if !s.is_empty() && forge_guide::js::num_str(n) == s {
					K::Num(if n == 0.0 { 0 } else { n.to_bits() })
				} else {
					K::Str(s)
				}
			}
		};
		match gix.entry((c.ty, k)) {
			std::collections::hash_map::Entry::Occupied(e) => groups[*e.get()].push(c),
			std::collections::hash_map::Entry::Vacant(e) => {
				e.insert(groups.len());
				groups.push(vec![c]);
			}
		}
	}
	// Merged sources: (type, fields, the group's candidates by rank).
	struct M<'a> {
		ty: &'static str,
		f: Vec<(&'static str, V)>,
		list: Vec<&'a Cand>,
		world_from: Option<Vec<String>>,
	}
	impl M<'_> {
		fn get(&self, k: &str) -> V {
			self.f.iter().find(|(n, _)| *n == k).map(|(_, v)| v.clone()).unwrap_or(V::Undef)
		}
	}
	let mut out: Vec<M> = Vec::new();
	for list in groups {
		let mut ranked: Vec<(f64, &Cand)> = list.into_iter().map(|c| (c.rank(), c)).collect();
		ranked.sort_by(|a, b| ord(a.0 - b.0));
		let ty = ranked[0].1.ty;
		let mut f = Vec::new();
		for name in source_fields(ty) {
			for (_, c) in &ranked {
				let v = c.get(name);
				if nonnull(&v) {
					f.push((*name, v));
					break;
				}
			}
		}
		out.push(M { ty, f, list: ranked.into_iter().map(|(_, c)| c).collect(), world_from: None });
	}
	let drops: Vec<usize> = (0..out.len()).filter(|&i| out[i].ty == "drop").collect();
	if drops.len() > WORLD_DROP_NPCS && !out.iter().any(|s| s.ty == "world") {
		let levels: Vec<(f64, f64)> = drops.iter().filter_map(|&i| npc_level(&out[i].get("npc"))).collect();
		if !levels.is_empty() {
			let from = sort_from_cands(drops.iter().flat_map(|&i| out[i].list.iter().copied()));
			let f = vec![("minLevel", V::Num(levels.iter().map(|l| l.0).fold(f64::INFINITY, f64::min))), ("maxLevel", V::Num(levels.iter().map(|l| l.1).fold(f64::NEG_INFINITY, f64::max)))];
			out.push(M { ty: "world", f, list: Vec::new(), world_from: Some(from) });
		}
	}
	// (type index, chance ?? -1, instance ? 1 : 0, key) per source, then the JS comparator.
	let mut keyed: Vec<(f64, f64, f64, f64, M)> = out
		.into_iter()
		.map(|s| {
			let tix = TYPE_ORDER.iter().position(|t| *t == s.ty).map(|i| i as f64).unwrap_or(-1.0);
			let k = match key_field(s.ty) {
				Some(kf) => {
					let n = s.get(kf).num();
					if n.is_nan() {
						0.0
					} else {
						n
					}
				}
				None => 0.0,
			};
			let inst = if s.get("instance").truthy() { 1.0 } else { 0.0 };
			(tix, or_m1(&s.get("chance")), inst, k, s)
		})
		.collect();
	let or = |d: f64, next: &dyn Fn() -> f64| if d != 0.0 && !d.is_nan() { d } else { next() };
	keyed.sort_by(|a, b| ord(or(a.0 - b.0, &|| or(b.1 - a.1, &|| or(b.2 - a.2, &|| a.3 - b.3)))));
	let mut seen: FxHashMap<&'static str, usize> = FxHashMap::default();
	let mut kept = Vec::new();
	for (.., s) in keyed {
		let n = seen.entry(s.ty).or_insert(0);
		*n += 1;
		let keep = cap(s.ty).is_none_or(|c| *n <= c) || (s.ty == "drop" && s.get("instance").truthy() && is_boss(&s.get("npc")));
		if !keep {
			on_cut(s.ty, &s.get("npc"));
			continue;
		}
		let o = Obj::new();
		o.set("type", s.ty);
		for (k, v) in &s.f {
			o.set(k, v.clone());
		}
		let from = match s.world_from {
			Some(f) => f,
			None => sort_from_cands(s.list.iter().copied()),
		};
		o.set("from", from_v(&from));
		kept.push(o);
	}
	kept
}

fn objective_of(o: &V, escort: bool, tame: bool, use_item: Option<f64>, summon_item: Option<(f64, Vec<f64>)>, made_from: &[f64], reagent: Option<[f64; 3]>) -> V {
	let out = Obj::new();
	out.set("type", o.get("type"));
	let nn = |v: V| if v.is_nullish() { V::Null } else { v };
	out.set("id", nn(o.get("id")));
	out.set("count", nn(o.get("count")));
	out.set("text", nn(o.get("text")));
	if tame && o.get("type").as_str() == Some("kill") {
		out.set("tame", true);
	} else if matches!(o.get("type").as_str(), Some("kill" | "event")) {
		if let Some(item) = use_item {
			out.set("useItem", item);
		}
	}
	// What that use spends, gathered before it (event_use, #4270): { item, count, npc }.
	if let Some([item, count, npc]) = reagent.filter(|_| use_item.is_some() && o.get("type").as_str() == Some("event")) {
		let r = Obj::new();
		r.set("item", item);
		r.set("count", count);
		r.set("npc", npc);
		out.set("reagent", V::Obj(r));
	}
	// The item that calls its target up (summon_item_for, #2326): the Screecher Spirit rises from a dead Vale
	// Screecher only with Yeh'kinya's Bramble; `summonOn`, the creatures the item is used on (#2578).
	if o.get("type").as_str() == Some("kill") && !tame {
		if let Some((item, on)) = summon_item {
			out.set("summonItem", item);
			if !on.is_empty() {
				out.set("summonOn", nums(&on));
			}
		}
	}
	// The items an item objective is made from that the quest needs (made_from_items, #4148: the Filled Egg of
	// Hakkar, from the Essence of Hakkar that drops inside the Sunken Temple).
	if o.get("type").as_str() == Some("item") && !made_from.is_empty() {
		out.set("madeFrom", nums(made_from));
	}
	let fin = |v: V| matches!(v, V::Num(n) if n.is_finite());
	if o.get("type").as_str() == Some("event") && !escort && int(&o.get("map")).is_some_and(|m| m != 0.0) && fin(o.get("x")) && fin(o.get("y")) {
		out.set("map", int(&o.get("map")).unwrap());
		out.set("x", round1(o.get("x").num()));
		out.set("y", round1(o.get("y").num()));
		if o.get("f").truthy() {
			out.set("f", o.get("f"));
		}
	}
	V::Obj(out)
}

fn tames_with_rod(q: &V) -> bool {
	let t = q.get("objectiveText");
	let t = if t.truthy() { t.to_js_string() } else { String::new() };
	let lower = t.to_ascii_lowercase();
	// /\bTaming Rod to tame\b/i
	has_word(&lower, "taming rod to tame")
}

/// A positive whole number, as build.js `positiveInt`.
fn whole_id(v: &V) -> Option<f64> {
	int(v).filter(|n| *n > 0.0 && n.fract() == 0.0)
}

/// `mechanics.json` ({ quests }) or the quests map already. A missing file is null.
fn mechanics_entry(mechanics: &V, quest_id: f64) -> V {
	let quests = mechanics.get("quests");
	if quests.as_obj().is_some() {
		quests.get(&key(quest_id))
	} else {
		mechanics.get(&key(quest_id))
	}
}

/// How a quest is done beyond its objectives, in our own public words (#2714: Powering the Pylons' mana, gathered
/// with the Mana Sieve before the pylons take it): data/mechanics-public.json's steps' facts, in step order, one
/// text. A fact about taking the quest (an `accept` step: Rabine Saturna offers A Reliquary of Purity only after a visit
/// inside Dire Maul) is not in it: `public_how_accept` has it, for the accept itself (#4898). None without a public
/// entry or facts.
fn public_how(public: &V, quest_id: f64) -> Option<String> {
	public_facts(public, quest_id, false)
}

/// The public facts about taking a quest (the `accept` steps of its mechanics), in step order, one text: the line on
/// the quest's accept, where the step before its objectives shows it (#4898). None without one.
fn public_how_accept(public: &V, quest_id: f64) -> Option<String> {
	public_facts(public, quest_id, true)
}

fn public_facts(public: &V, quest_id: f64, accept: bool) -> Option<String> {
	let mut steps: Vec<(f64, String)> = mechanics_entry(public, quest_id)
		.get("steps")
		.items()
		.iter()
		.filter(|s| (s.get("action").as_str() == Some("accept")) == accept)
		.filter_map(|s| s.get("fact").as_str().map(|f| (s.get("n").num(), f.trim().to_string())))
		.filter(|(_, f)| !f.is_empty())
		.collect();
	steps.sort_by(|a, b| ord(a.0 - b.0));
	(!steps.is_empty()).then(|| steps.into_iter().map(|(_, f)| f).collect::<Vec<_>>().join(" "))
}

/// Whether a quest's objective must be done before something wears off, by our public mechanics (a `timed` kind in
/// data/mechanics-public.json: Mother's Milk, whose line ticks at Ragged John only while Mother Smolderweb's poison is
/// still on the player): the hand-in guide leads it first after the run.
fn public_timed(public: &V, quest_id: f64) -> bool {
	mechanics_entry(public, quest_id).get("kinds").items().iter().any(|k| k.get("kind").as_str() == Some("timed"))
}

/// The quest's items that leave the bags a while after the player gets them (data/forever items.json `duration`, the
/// client's DurationInInventory in seconds): an item objective, or the item the quest hands over. One line each, for
/// the quest's `how` after any public how-it's-done text (#4691: the Undamaged Venom Sac, 30 minutes from looting).
fn item_timers(q: &V, items: &V) -> Vec<String> {
	let mut ids: Vec<String> = q.get("objectives").items().iter().filter(|o| o.get("type").as_str() == Some("item")).map(|o| kstr(&o.get("id"))).collect();
	if !q.get("sourceItem").is_nullish() {
		ids.push(kstr(&q.get("sourceItem")));
	}
	let mut seen: FxHashSet<String> = FxHashSet::default();
	let mut out = Vec::new();
	for id in ids {
		if !seen.insert(id.clone()) {
			continue;
		}
		let it = items.get(&id);
		let secs = it.get("duration").num();
		let name = it.get("name");
		let Some(name) = name.as_str() else { continue };
		if !(secs >= 60.0) {
			continue;
		}
		out.push(format!("{name} leaves your bags {} after you get it.", timer_span(secs)));
	}
	out
}

/// How long an item lasts, in the unit a player reads it in: whole hours as hours (under 3 days), whole days as days;
/// otherwise minutes under 2 hours, "about" so many hours under 3 days, and "about" so many days beyond (Tanaris Field
/// Sampling's samples last 121 minutes: "about 2 hours"; Mechanical Romance's accelerant 1,426,400 seconds: "about 17
/// days", never "23773 minutes").
fn timer_span(secs: f64) -> String {
	let unit = |n: i64, one: &str| if n == 1 { format!("1 {one}") } else { format!("{n} {one}s") };
	let (hour, day) = (3600.0, 86400.0);
	if secs % day == 0.0 && secs >= 3.0 * day {
		unit((secs / day) as i64, "day")
	} else if secs % hour == 0.0 && secs < 3.0 * day {
		unit((secs / hour) as i64, "hour")
	} else if secs < 2.0 * hour {
		unit((secs / 60.0).round() as i64, "minute")
	} else if secs < 3.0 * day {
		format!("about {}", unit((secs / hour).round() as i64, "hour"))
	} else {
		format!("about {}", unit((secs / day).round() as i64, "day"))
	}
}

/// The instance whose first visit opens a quest's offer, by our public mechanics (a `delayed-offer` param with
/// `enter`, the instance's map id: Rabine Saturna offers A Reliquary of Purity only after a Dire Maul visit, #5278):
/// the dungeon pick-up guide goes in once before her.
fn public_enter_first(public: &V, quest_id: f64) -> Option<f64> {
	mechanics_entry(public, quest_id).get("params").items().iter().find(|p| p.get("kind").as_str() == Some("delayed-offer")).and_then(|p| whole_id(&p.get("enter")))
}

/// What a quest needs in the bags that it does not give, by our public mechanics: each `collect` step with no
/// target (no source to lead to: smelted, bought) and an item -> [item, count] (#5218: Fire Plume Forged's 2 Thorium
/// Bars, which the Skeleton Key Mold's forging uses). Lookup's quest steps get them first as goals. An item the
/// quest's own objectives already count is not one of them: its objective line is its goal, with its count (The Love
/// Potion's 4 Gromsblood read "Gromsblood" once the step's countless 1 stood beside it).
fn public_bring(public: &V, quest_id: f64, objectives: &V) -> Vec<[f64; 2]> {
	let counted: Vec<f64> = objectives.items().iter().filter(|o| o.get("type").as_str() == Some("item")).filter_map(|o| whole_id(&o.get("id"))).collect();
	let mut steps = mechanics_entry(public, quest_id).get("steps").items();
	steps.sort_by(|a, b| ord(a.get("n").num() - b.get("n").num()));
	steps
		.iter()
		.filter(|s| s.get("action").as_str() == Some("collect") && !s.get("target").truthy())
		.filter_map(|s| Some([whole_id(&s.get("item").get("id"))?, whole_id(&s.get("count")).unwrap_or(1.0)]))
		.filter(|[item, _]| !counted.contains(item))
		.collect()
}

/// What a quest's event objectives are done with, and what that spends (#4270: Powering the Pylons' Pile of Pylon
/// Parts, whose Repair and Recharge Pylon takes four Coalesced Mana Crystals gathered from the Unstable Mana Rifts):
/// data/mechanics-public.json's `collect` step that names the NPC, the item and the count, followed in step order by
/// the `use-item` step with no target whose item spends them -> (the item used, Some([the item gathered, the count,
/// the NPC])). Without that pair, a `use-item` step on an NPC, when every `use-item` step of the quest (on an NPC or
/// not) names that one item -> (that item, None): the event is that item's use on the NPC (#4377: Rot and Regret's
/// "Woodwyrd extinguished", the Vial of Earth Song Water on Woodwyrd), as a kill of the NPC is (use_item_on). A quest
/// whose steps use other items too (Seal of Ascension, 4743) says nothing about which one an event is. None otherwise:
/// the objectives' lines then say nothing more than before.
fn event_use(public: &V, quest_id: f64) -> Option<(f64, Option<[f64; 3]>)> {
	let mut steps = mechanics_entry(public, quest_id).get("steps").items();
	steps.sort_by(|a, b| ord(a.get("n").num() - b.get("n").num()));
	let spent = steps.windows(2).find_map(|w| {
		let (gather, used) = (&w[0], &w[1]);
		let from = gather.get("target");
		if gather.get("action").as_str() != Some("collect") || from.get("type").as_str() != Some("npc") || used.get("action").as_str() != Some("use-item") || used.get("target").truthy() {
			return None;
		}
		Some((whole_id(&used.get("item"))?, Some([whole_id(&gather.get("item"))?, whole_id(&gather.get("count"))?, whole_id(&from.get("id"))?])))
	});
	if spent.is_some() {
		return spent;
	}
	let uses: Vec<&V> = steps.iter().filter(|s| s.get("action").as_str() == Some("use-item")).collect();
	let item_of = |s: &V| whole_id(&s.get("item")).or_else(|| whole_id(&s.get("item").get("id")));
	let first = item_of(uses.iter().find(|s| s.get("target").get("type").as_str() == Some("npc"))?)?;
	uses.iter().all(|s| item_of(s) == Some(first)).then_some((first, None))
}

fn drives_use_on_mob(e: &V) -> bool {
	e.get("kinds").items().iter().any(|k| k.get("kind").as_str() == Some("use-item-on-mob") && matches!(k.get("confidence").as_str(), Some("high" | "medium")))
}

/// The item a kill is really a use of (forge-writer objectives.rs `use_item`): a high or medium
/// `use-item-on-mob`, then its params item for this NPC (no `npcs` list means every NPC), else a
/// `readSteps` use-item on that NPC. No item: the kill stays a kill. A tame is not this (#2468).
fn use_item_on(mechanics: &V, quest_id: f64, npc: Option<f64>) -> Option<f64> {
	let npc = npc.filter(|n| *n > 0.0 && n.fract() == 0.0)?;
	let e = mechanics_entry(mechanics, quest_id);
	if !e.truthy() || !drives_use_on_mob(&e) {
		return None;
	}
	for p in e.get("params").items() {
		if p.get("kind").as_str() != Some("use-item-on-mob") {
			continue;
		}
		let Some(item) = whole_id(&p.get("item")) else { continue };
		let npcs = p.get("npcs");
		let on = npcs.as_arr().is_none() || npcs.items().iter().any(|n| int(n) == Some(npc));
		if on {
			return Some(item);
		}
	}
	for s in e.get("readSteps").items() {
		let target = s.get("target");
		if s.get("action").as_str() == Some("use-item") && target.get("type").as_str() == Some("npc") && int(&target.get("id")) == Some(npc) {
			if let Some(item) = whole_id(&s.get("item").get("id")) {
				return Some(item);
			}
		}
	}
	None
}

/// The item that calls a kill objective's target up (#2326): a `summon-by-item` kind the mechanics drive,
/// with a params entry for this NPC and its item (Screecher Spirits: Yeh'kinya's Bramble calls the Screecher
/// Spirit up from a dead Vale Screecher), and the creatures the item is used on, its params' `on` (#2578: the
/// Vale Screechers). None for any other kill.
fn summon_item_for(mechanics: &V, quest_id: f64, npc: Option<f64>) -> Option<(f64, Vec<f64>)> {
	let npc = npc.filter(|n| *n > 0.0 && n.fract() == 0.0)?;
	let e = mechanics_entry(mechanics, quest_id);
	let drives = e.get("kinds").items().iter().any(|k| k.get("kind").as_str() == Some("summon-by-item") && k.get("drives").truthy());
	if !drives {
		return None;
	}
	let p = e.get("params").items().into_iter().find(|p| p.get("kind").as_str() == Some("summon-by-item") && int(&p.get("npc")) == Some(npc))?;
	let item = whole_id(&p.get("item"))?;
	Some((item, p.get("on").items().iter().filter_map(whole_id).collect()))
}

/// The items an item objective is made from (#4148): the reagents of a driving `crafted` params entry for that
/// item (the server's spell: Fill the Egg of Hakkar uses the Egg and the Essence of Hakkar) that are also among the
/// quest's `requiredItems` (the server's items the quest needs that drop: the Essence, not the Egg the giver hands
/// over). Empty for anything else: a Darkmoon deck's eight cards are no quest's required items.
fn made_from_items(mechanics: &V, q: &V, item: Option<f64>) -> Vec<f64> {
	let Some(item) = item.filter(|n| *n > 0.0 && n.fract() == 0.0) else { return Vec::new() };
	let needed: Vec<f64> = q.get("requiredItems").items().iter().filter_map(whole_id).collect();
	if needed.is_empty() {
		return Vec::new();
	}
	let e = mechanics_entry(mechanics, q.get("id").num());
	let mut out = Vec::new();
	for p in e.get("params").items() {
		if p.get("kind").as_str() != Some("crafted") || !p.get("drives").truthy() || whole_id(&p.get("item")) != Some(item) {
			continue;
		}
		for r in p.get("reagents").items() {
			if let Some(id) = whole_id(&r.at(0)) {
				if needed.contains(&id) && !out.contains(&id) {
					out.push(id);
				}
			}
		}
	}
	out
}

pub struct Merged {
	pub items: Obj,
	pub npcs: Obj,
	pub objects: Obj,
	pub quests: Obj,
	pub instances: Obj,
	pub zones: Obj,
	pub factions: Obj,
	pub spells: Obj,
	pub frames: Obj,
	/// Each profession's rank trainers, trainerSkill gates and per-recipe teachers.
	pub professions: Obj,
	/// evidence.noPvp, evidence.cut.{drop, rare, treasure} (parity's).
	pub no_pvp: Vec<f64>,
	pub cut_drop: Obj,
	pub cut_rare: Obj,
	pub cut_treasure: Obj,
	pub warnings: Vec<String>,
}

/// An ordered set of strings (JS Set).
#[derive(Default, Clone)]
struct OSet(Vec<String>);

impl OSet {
	fn add(&mut self, s: &str) {
		if !self.0.iter().any(|x| x == s) {
			self.0.push(s.to_string());
		}
	}
	fn has(&self, s: &str) -> bool {
		self.0.iter().any(|x| x == s)
	}
	fn delete(&mut self, s: &str) {
		self.0.retain(|x| x != s);
	}
}

/// An object a gathering skill opens: a herb, an ore vein or a fishing pool (data/forever's `herb`, `mine`,
/// `fishing` roles: the sources' node lists, and players' loot windows after a gathering cast). The Codex's
/// treasures are the objects with the `chest` role that are none of these: a node is never a treasure, whatever
/// gave it the chest role and whatever the player's professions (docs/forge/data.md, "Treasures").
fn gathering_node(o: &V) -> bool {
	o.get("roles").items().iter().any(|r| matches!(r.as_str(), Some("herb" | "mine" | "fishing")))
}

pub fn merge_codex(inputs: &Inputs) -> Merged {
	let fv = &inputs.forever;
	let al = inputs.atlasloot.as_ref();
	let rs = inputs.rarescanner.as_ref();
	let dungeon_list: Vec<V> = fv.dungeons.get("dungeons").items();
	let recorded = &inputs.recorded;
	let cl = inputs.client.as_ref();
	let zones_in = &fv.zones;
	let frames_in = &fv.map_frames;
	let mut warnings: Vec<String> = Vec::new();
	let empty = V::obj();

	// ----- zones, factions
	let zones = Obj::new();
	for (id, z) in oentries(zones_in) {
		let o = Obj::new();
		o.set("id", str_to_num(&id));
		o.set("name", z.get("name"));
		zones.set_str(id, V::Obj(o));
	}
	let factions = Obj::new();
	for (id, f) in oentries(&fv.factions) {
		let o = Obj::new();
		o.set("id", str_to_num(&id));
		o.set("name", f.get("name"));
		let side = f.get("side");
		o.set("side", if side.truthy() { side } else { V::Null });
		factions.set_str(id, V::Obj(o));
	}
	for f in al.map(|a| a.get("factions").items()).unwrap_or_default() {
		let fid = f.get("factionId");
		if fid.truthy() && !factions.has(&fid.to_js_string()) && f.get("name").truthy() {
			let o = Obj::new();
			o.set("id", fid.clone());
			o.set("name", f.get("name"));
			o.set("side", V::Null);
			factions.set(&fid.to_js_string(), V::Obj(o));
		}
	}

	// ----- npcs
	let npcs = Obj::new();
	let mut npc_roles: Vec<(String, OSet)> = Vec::new();
	let mut role_ix: FxHashMap<String, usize> = FxHashMap::default();
	let set_roles = |npc_roles: &mut Vec<(String, OSet)>, role_ix: &mut FxHashMap<String, usize>, id: &str, set: OSet| match role_ix.get(id) {
		Some(&i) => npc_roles[i].1 = set,
		None => {
			role_ix.insert(id.to_string(), npc_roles.len());
			npc_roles.push((id.to_string(), set));
		}
	};
	for (id, n) in oentries(&fv.npcs) {
		let name = n.get("name");
		if !name.truthy() || junk(&name.to_js_string()) {
			continue;
		}
		let rank = int(&n.get("rank"));
		let roles = n.get("roles");
		let has_rare = roles.items().iter().any(|r| r.as_str() == Some("rare"));
		let o = Obj::new();
		o.set("id", str_to_num(&id));
		o.set("name", name);
		let sub = n.get("subName");
		if sub.truthy() {
			o.set("subName", sub);
		}
		o.set("level", opt(int(&n.get("level"))));
		o.set("levelMax", opt(int(&n.get("levelMax"))));
		let fac = n.get("faction");
		o.set("faction", if matches!(fac.as_str(), Some("A" | "H" | "AH")) { fac } else { V::Null });
		o.set("rare", rank == Some(2.0) || rank == Some(4.0) || has_rare);
		o.set("elite", rank == Some(1.0) || rank == Some(2.0) || rank == Some(3.0));
		o.set("boss", rank == Some(3.0));
		o.set("instance", V::Null);
		o.set("roles", V::arr());
		o.set("spawns", spawns_v(&spawns_of(&n.get("spawns"), zones_in, frames_in, false)));
		// How many stand in the world (#5242: five Witherbark Trolls in a camp against thirty-five Headhunters in the
		// village): Lookup prices a drop from few spawns by their respawn.
		let count = spawn_count(&n.get("spawns"), zones_in);
		if count > 0 {
			o.set("spawnCount", count as f64);
		}
		// Seen only by a dead character (npcs.json `ghostOnly`, a correction's: Franclorn Forgewright, #558).
		if n.get("ghostOnly").truthy() {
			o.set("ghostOnly", true);
		}
		// Sells only once this quest is handed in (npcs.json `vendorAfter`: Zorbin Fandazzle after Zapped Giants, #3138).
		if let Some(q) = int(&n.get("vendorAfter")).filter(|q| *q > 0.0) {
			o.set("vendorAfter", q);
		}
		npcs.set(&id, V::Obj(o));
		let mut set = OSet::default();
		for r in roles.items() {
			set.add(&r.to_js_string());
		}
		set_roles(&mut npc_roles, &mut role_ix, &id, set);
	}
	// The cached web facts, release build only.
	let wh = if al.is_some() { None } else { inputs.web.as_ref() };
	let wh_npc = wh.map(|w| w.get("npc")).unwrap_or_else(|| empty.clone());
	let wh_object = wh.map(|w| w.get("object")).unwrap_or_else(|| empty.clone());
	let wh_item = wh.map(|w| w.get("item")).unwrap_or_else(|| empty.clone());
	let wh_spell = wh.map(|w| w.get("spell")).unwrap_or_else(|| empty.clone());
	if let Some(wh) = wh {
		for (id, w) in oentries(&wh_npc) {
			let cls = w.get("classification");
			let cls = cls.as_str().unwrap_or("");
			let rare_w = cls == "rare" || cls == "rareelite";
			let live = Obj::new();
			for (m, pts) in oentries(&w.get("spawns")) {
				let s = Obj::new();
				s.set("f", V::Null);
				s.set("pts", pts);
				live.set_str(m, V::Obj(s));
			}
			let spawns = spawns_of(&V::Obj(live), zones_in, frames_in, false);
			let mut rec = npcs.get(&id);
			if !rec.truthy() {
				let name = w.get("name");
				let ok = if rare_w { !spawns.is_empty() } else { !spawns.is_empty() || !w.get("drops").items().is_empty() };
				if !name.truthy() || junk(&name.to_js_string()) || !ok {
					continue;
				}
				let elite = matches!(cls, "rareelite" | "elite" | "boss");
				let o = Obj::new();
				o.set("id", str_to_num(&id));
				o.set("name", name);
				o.set("level", V::Null);
				o.set("levelMax", V::Null);
				o.set("faction", V::Null);
				o.set("rare", rare_w);
				o.set("elite", elite);
				o.set("boss", cls == "boss");
				o.set("instance", V::Null);
				o.set("roles", V::arr());
				o.set("spawns", spawns_v(&spawns));
				npcs.set(&id, V::Obj(o.clone()));
				rec = V::Obj(o);
				let mut set = OSet::default();
				if rare_w {
					set.add("rare");
				}
				set_roles(&mut npc_roles, &mut role_ix, &id, set);
			}
			let wl = w.get("level");
			if rec.get("level").is_nullish() && wl.truthy() {
				rec.set("level", wl.at(0));
				rec.set("levelMax", if !wl.at(1).strict_eq(&wl.at(0)) { wl.at(1) } else { V::Null });
			}
			if rare_w && !rec.get("rare").truthy() {
				rec.set("rare", true);
				if cls == "rareelite" {
					rec.set("elite", true);
				}
				let i = role_ix[&*id];
				npc_roles[i].1.add("rare");
			}
			if rec.get("spawns").items().is_empty() && !spawns.is_empty() {
				rec.set("spawns", spawns_v(&spawns));
			}
		}
		for (id, r) in oentries(&wh.get("listed").get("npc")) {
			let rec = npcs.get(&id);
			if !rec.truthy() || !rec.get("level").is_nullish() || !r.get("level").truthy() {
				continue;
			}
			let l = r.get("level");
			rec.set("level", l.at(0));
			rec.set("levelMax", if !l.at(1).strict_eq(&l.at(0)) { l.at(1) } else { V::Null });
		}
	}
	let add_role = |npc_roles: &mut Vec<(String, OSet)>, role_ix: &mut FxHashMap<String, usize>, id: &str, role: &str| {
		if !npcs.has(id) {
			return;
		}
		match role_ix.get(id) {
			Some(&i) => npc_roles[i].1.add(role),
			None => {
				role_ix.insert(id.to_string(), npc_roles.len());
				let mut s = OSet::default();
				s.add(role);
				npc_roles.push((id.to_string(), s));
			}
		}
	};
	let mut skill_line_of: Vec<(String, f64)> = Vec::new();
	let set_skill = |m: &mut Vec<(String, f64)>, name: &str, v: f64| match m.iter_mut().find(|(n, _)| n == name) {
		Some(e) => e.1 = v,
		None => m.push((name.to_string(), v)),
	};
	let professions = Obj::new();
	for (id, p) in oentries(&fv.professions) {
		set_skill(&mut skill_line_of, &p.get("name").to_js_string(), str_to_num(&id));
		// Keep recipe teachers even when a profession lacks a full set of rank trainer lists.
		let ranks = p.get("ranks").items();
		let sided = |r: &V| r.get("trainers").is_obj() && (r.get("trainers").has("Alliance") || r.get("trainers").has("Horde"));
		let recipe_trainers = Obj::new();
		for recipe in p.get("recipes").items() {
			if recipe.get("trainers").is_obj() {
				recipe_trainers.set(&kstr(&recipe.get("spell")), recipe.get("trainers"));
			}
		}
		let has_ranks = ranks.len() == 4 && ranks.iter().all(sided);
		if has_ranks || !recipe_trainers.is_empty() {
			let ids_of = |r: &V, side: &str| {
				let mut v: Vec<f64> = r.get("trainers").get(side).items().iter().filter_map(int).collect();
				v.sort_by(|a, b| by_num(*a, *b));
				v.dedup();
				V::Arr(forge_guide::js::Arr::from_vec(v.into_iter().map(V::Num).collect()))
			};
			let rank_vs: Vec<V> = ranks
				.iter()
				.filter(|_| has_ranks)
				.map(|r| {
					let o = Obj::new();
					let nn = |v: V| if v.is_nullish() { V::Num(0.0) } else { v };
					o.set("minSkill", nn(r.get("minSkill")));
					o.set("max", nn(r.get("max")));
					let t = Obj::new();
					t.set("Alliance", ids_of(r, "Alliance"));
					t.set("Horde", ids_of(r, "Horde"));
					o.set("trainers", V::Obj(t));
					V::Obj(o)
				})
				.collect();
			let rec = Obj::new();
			rec.set("id", str_to_num(&id));
			rec.set("name", p.get("name"));
			rec.set("ranks", V::Arr(forge_guide::js::Arr::from_vec(rank_vs)));
			let gates = p.get("trainerSkill");
			rec.set("trainerSkill", if gates.is_obj() { gates } else { V::obj() });
			if !recipe_trainers.is_empty() {
				rec.set("recipeTrainers", recipe_trainers);
			}
			professions.set(&id, V::Obj(rec));
		}
		let mut trainers: Vec<V> = Vec::new();
		let mut push = |t: V| {
			if !trainers.iter().any(|x| x.strict_eq(&t)) {
				trainers.push(t);
			}
		};
		for list in p.get("trainers").values() {
			for t in list.items() {
				push(t);
			}
		}
		for r in p.get("ranks").items() {
			for list in r.get("trainers").values() {
				for t in list.items() {
					push(t);
				}
			}
		}
		for t in trainers {
			let t = kstr(&t);
			add_role(&mut npc_roles, &mut role_ix, &t, "trainer");
			add_role(&mut npc_roles, &mut role_ix, &t, &format!("trainer:{id}"));
		}
	}
	if let Some(cl) = cl {
		for (id, name) in &cl.skill_lines {
			if let Some(name) = name.as_deref().filter(|n| !n.is_empty()) {
				if !skill_line_of.iter().any(|(n, _)| n == name) {
					skill_line_of.push((name.to_string(), *id as f64));
				}
			}
		}
	}
	for (id, t) in oentries(&fv.trainers) {
		for c in t.get("classes").items() {
			add_role(&mut npc_roles, &mut role_ix, &id, "trainer");
			add_role(&mut npc_roles, &mut role_ix, &id, &format!("class:{}", c.to_js_string()));
		}
	}

	// RareScanner rares (rows outside Forever's zones dropped). npc -> its loot, by npc.
	let mut rare_loot: Vec<(String, Vec<f64>)> = Vec::new();
	if let Some(rs) = rs {
		let mut rows: Vec<(f64, Vec<V>)> = Vec::new();
		for r in rs.get("rares").items() {
			let npc = r.get("npc");
			if !npc.truthy() || !zones_in.get(&r.get("map").to_js_string()).truthy() {
				continue;
			}
			match rows.iter_mut().find(|x| x.0 == npc.num()) {
				Some(x) => x.1.push(r),
				None => rows.push((npc.num(), vec![r])),
			}
		}
		rows.sort_by(|a, b| ord(a.0 - b.0));
		for (npc, list) in rows {
			let id = key(npc);
			let mut rec = npcs.get(&id);
			let name = if rec.truthy() { rec.get("name") } else { list.iter().map(|r| r.get("name")).find(V::truthy).unwrap_or(V::Undef) };
			if !name.truthy() {
				continue;
			}
			if !rec.truthy() {
				let o = Obj::new();
				o.set("id", npc);
				o.set("name", name);
				o.set("level", V::Null);
				o.set("levelMax", V::Null);
				o.set("faction", V::Null);
				o.set("rare", true);
				o.set("elite", false);
				o.set("boss", false);
				o.set("instance", V::Null);
				o.set("roles", V::arr());
				o.set("spawns", V::arr());
				npcs.set(&id, V::Obj(o));
				rec = npcs.get(&id);
				set_roles(&mut npc_roles, &mut role_ix, &id, OSet::default());
			}
			rec.set("rare", true);
			if rec.get("spawns").items().is_empty() {
				let by_map = Obj::new();
				for r in &list {
					let pts = r.get("points");
					let pts: Vec<V> = if pts.truthy() && !pts.items().is_empty() {
						pts.items()
					} else if !r.get("x").is_nullish() {
						vec![V::from(vec![r.get("x"), r.get("y")])]
					} else {
						Vec::new()
					};
					let m = r.get("map").to_js_string();
					if !by_map.has(&m) {
						let o = Obj::new();
						o.set("f", V::Null);
						o.set("pts", V::arr());
						by_map.set(&m, V::Obj(o));
					}
					for p in pts {
						by_map.get(&m).get("pts").push(p);
					}
				}
				rec.set("spawns", spawns_v(&spawns_of(&V::Obj(by_map), zones_in, frames_in, false)));
			}
			let i = match rare_loot.iter().position(|x| x.0 == id) {
				Some(i) => i,
				None => {
					rare_loot.push((id.clone(), Vec::new()));
					rare_loot.len() - 1
				}
			};
			for r in &list {
				for it in r.get("loot").items() {
					let n = it.num();
					if !rare_loot[i].1.contains(&n) {
						rare_loot[i].1.push(n);
					}
				}
			}
		}
	}

	// ----- instances. A release build: the client tables, npcs.json and items.json. A
	// --local-extras build: AtlasLoot dungeons and raids, entrances and Forever bosses from
	// dungeons.json.
	let instances = Obj::new();
	let boss_instance = Obj::new();
	let npc_instance = Obj::new();
	let mut dungeons_by_name: Vec<(String, V)> = Vec::new();
	for d in &dungeon_list {
		let n = norm_name(&d.get("name").to_js_string());
		match dungeons_by_name.iter_mut().find(|x| x.0 == n) {
			Some(x) => x.1 = d.clone(),
			None => dungeons_by_name.push((n, d.clone())),
		}
	}
	let mut used_dungeons: Vec<String> = Vec::new();
	let mut dungeon_key: Vec<(String, String)> = Vec::new(); // dungeons.json key -> instance key
	let mut atlas_key: Vec<(String, String)> = Vec::new(); // AtlasLoot instance key -> instance key
	let set_pair = |m: &mut Vec<(String, String)>, k: String, v: String| match m.iter_mut().find(|x| x.0 == k) {
		Some(x) => x.1 = v,
		None => m.push((k, v)),
	};
	let lookup = |m: &[(String, String)], k: &str| m.iter().find(|x| x.0 == k).map(|x| x.1.clone());
	// AtlasLoot names are sometimes key-derived: exact normalised name first, then a unique prefix
	// match either way.
	let match_dungeon = |inst: &V| -> Option<V> {
		let s = |k: &str| {
			let v = inst.get(k);
			if v.truthy() {
				v.to_js_string()
			} else {
				String::new()
			}
		};
		for n in [norm_name(&s("name")), norm_name(&s("key"))] {
			if !n.is_empty() {
				if let Some(d) = dungeons_by_name.iter().find(|x| x.0 == n) {
					return Some(d.1.clone());
				}
			}
		}
		let n = norm_name(&if inst.get("name").truthy() { s("name") } else { s("key") });
		if n.encode_utf16().count() < 6 {
			return None;
		}
		let hits: Vec<&(String, V)> = dungeons_by_name.iter().filter(|(dn, _)| dn.starts_with(&n) || n.starts_with(dn.as_str())).collect();
		(hits.len() == 1).then(|| hits[0].1.clone())
	};
	let entrance_of = |d: &V| -> V {
		let e = d.get("entrance");
		if !e.truthy() {
			return V::Null;
		}
		let o = Obj::new();
		o.set("map", e.get("map"));
		o.set("x", round1(e.get("x").num()));
		o.set("y", round1(e.get("y").num()));
		o.set("f", if e.get("f").as_str() == Some("e") { V::str("e") } else { V::Null });
		V::Obj(o)
	};
	let loot_items = |b: &V| -> V { V::from(b.get("loot").items().into_iter().map(|l| l.get("item")).filter(V::truthy).collect::<Vec<V>>()) };
	let set_boss = |boss_instance: &Obj, n: &V, k: &str| {
		let id = n.to_js_string();
		if !boss_instance.get(&id).truthy() {
			boss_instance.set(&id, k);
		}
	};
	for inst in al.map(|a| a.get("instances").items()).unwrap_or_default() {
		let kind = inst.get("kind").to_js_string();
		if kind != "dungeon" && kind != "raid" {
			continue;
		}
		let d = match_dungeon(&inst);
		// The DungeonJournal key when it covers the instance (what Dungeons and Journal use).
		let k = match &d {
			Some(d) => slug(&d.get("key").to_js_string()),
			None => slug(&if inst.get("name").truthy() { inst.get("name") } else { inst.get("key") }.to_js_string()),
		};
		if k.is_empty() || instances.has(&k) {
			continue;
		}
		let ak = if inst.get("key").truthy() { inst.get("key") } else { inst.get("name") }.to_js_string();
		set_pair(&mut atlas_key, ak, k.clone());
		if let Some(d) = &d {
			used_dungeons.push(d.get("key").to_js_string());
			set_pair(&mut dungeon_key, d.get("key").to_js_string(), k.clone());
		}
		let entrance = d.as_ref().map(entrance_of).unwrap_or(V::Null);
		let bosses: Vec<V> = Vec::new();
		let bosses_v = V::from(bosses);
		for b in inst.get("bosses").items() {
			let bn = b.get("npc");
			let npc = if bn.is_arr() { bn.at(0).clone_nullish() } else { bn.clone_nullish() };
			let mut its: Vec<V> = Vec::new();
			for i in b.get("items").items() {
				let it = i.get("item");
				if it.truthy() && !its.iter().any(|x| x.strict_eq(&it)) {
					its.push(it);
				}
			}
			let o = Obj::new();
			o.set("name", b.get("name"));
			o.set("npc", npc);
			o.set("items", V::from(its));
			bosses_v.push(V::Obj(o));
			let ns: Vec<V> = if bn.is_arr() {
				bn.items()
			} else if bn.truthy() {
				vec![bn.clone()]
			} else {
				Vec::new()
			};
			for n in ns {
				set_boss(&boss_instance, &n, &k);
			}
		}
		// DungeonJournal bosses AtlasLoot lacks (Forever's own encounters).
		if let Some(d) = &d {
			for b in d.get("bosses").items() {
				let bn = b.get("npc");
				if !bn.truthy() || bosses_v.items().iter().any(|x| x.get("npc").strict_eq(&bn)) {
					continue;
				}
				let o = Obj::new();
				o.set("name", b.get("name"));
				o.set("npc", bn.clone());
				o.set("items", loot_items(&b));
				bosses_v.push(V::Obj(o));
				set_boss(&boss_instance, &bn, &k);
			}
		}
		let o = Obj::new();
		o.set("key", k.as_str());
		o.set(
			"name",
			match &d {
				Some(d) if d.get("name").truthy() => d.get("name"),
				_ => inst.get("name"),
			},
		);
		o.set("kind", kind.as_str());
		o.set("forever", inst.get("forever").truthy());
		o.set("areaId", inst.get("areaId").clone_nullish());
		o.set("map", V::Null);
		o.set("entrance", entrance);
		let lv = inst.get("levels");
		o.set(
			"levels",
			if lv.truthy() {
				lv
			} else {
				match &d {
					Some(d) if d.get("levels").truthy() => {
						let l = d.get("levels");
						V::from(vec![l.get("min"), l.get("min"), l.get("max")])
					}
					_ => V::Null,
				}
			},
		);
		o.set("bosses", bosses_v);
		instances.set(&k, V::Obj(o));
	}
	for d in &dungeon_list {
		let dk = d.get("key").to_js_string();
		if used_dungeons.contains(&dk) {
			continue;
		}
		let k = slug(&if d.get("key").truthy() { d.get("key") } else { d.get("name") }.to_js_string());
		if instances.has(&k) {
			continue;
		}
		set_pair(&mut dungeon_key, dk, k.clone());
		let o = Obj::new();
		o.set("key", k.as_str());
		o.set("name", d.get("name"));
		o.set("kind", "dungeon");
		o.set("forever", true);
		o.set("areaId", V::Null);
		o.set("map", V::Null);
		o.set("entrance", entrance_of(d));
		let l = d.get("levels");
		o.set("levels", if l.truthy() { V::from(vec![l.get("min"), l.get("min"), l.get("max")]) } else { V::Null });
		let bosses: Vec<V> = d
			.get("bosses")
			.items()
			.into_iter()
			.map(|b| {
				let o = Obj::new();
				o.set("name", b.get("name"));
				o.set("npc", b.get("npc").clone_nullish());
				o.set("items", loot_items(&b));
				V::Obj(o)
			})
			.collect();
		o.set("bosses", V::from(bosses));
		instances.set(&k, V::Obj(o));
		for b in d.get("bosses").items() {
			if b.get("npc").truthy() {
				set_boss(&boss_instance, &b.get("npc"), &k);
			}
		}
	}
	if al.is_none() && !fv.dungeons.truthy() {
		if let Some(facts) = cl.and_then(|c| c.instances.as_ref()) {
			let cl = cl.unwrap();
			let built = build_instances(
				facts,
				&Ctx {
					npcs: &fv.npcs,
					items: &fv.items,
					objects: &fv.objects,
					zones: zones_in,
					frames: &frames_in.get("forever").clone_or_obj(),
					recorded: &fv.instances,
					entrance_table: &inputs.entrance_table,
					curated: &inputs.entrances,
					client: cl,
					web: wh,
				},
			);
			for (k, v) in built.instances {
				instances.set(&k, v);
			}
			for (id, k) in built.boss_instance {
				boss_instance.set(&key(id), k.as_str());
			}
			for (id, k) in built.npc_instance {
				npc_instance.set(&key(id), k.as_str());
			}
		}
	}
	for (npc, k) in boss_instance.entries() {
		if !npc_instance.has(&npc) {
			npc_instance.set_str(npc, k);
		}
	}
	for (npc, k) in npc_instance.entries() {
		if npcs.has(&npc) && !boss_instance.get(&npc).truthy() {
			npcs.get(&npc).set("instance", k);
		}
	}
	for (npc, k) in boss_instance.entries() {
		if !npcs.has(&npc) {
			let nid = str_to_num(&npc);
			let boss = instances.get(&k.to_js_string()).get("bosses").items().into_iter().find(|b| matches!(b.get("npc"), V::Num(n) if n == nid));
			let Some(boss) = boss else { continue };
			if !boss.get("name").truthy() {
				continue;
			}
			let o = Obj::new();
			o.set("id", nid);
			o.set("name", boss.get("name"));
			o.set("level", V::Null);
			o.set("levelMax", V::Null);
			o.set("faction", V::Null);
			o.set("rare", false);
			o.set("elite", true);
			o.set("boss", true);
			o.set("instance", k.clone());
			o.set("roles", V::arr());
			o.set("spawns", V::arr());
			npcs.set(&npc, V::Obj(o));
			set_roles(&mut npc_roles, &mut role_ix, &npc, OSet::default());
		}
		let n = npcs.get(&npc);
		n.set("boss", true);
		n.set("elite", true);
		n.set("instance", k);
	}
	for (npc, k) in npc_instance.entries() {
		let n = npcs.get(&npc);
		if n.truthy() && n.get("rare").truthy() && k.truthy() && !rare_loot.iter().any(|x| *x.0 == *npc) && n.get("spawns").items().is_empty() {
			n.set("rare", false);
			if let Some(&i) = role_ix.get(&*npc) {
				npc_roles[i].1.delete("rare");
			}
		}
	}
	// An NPC on a player faction's side is never a rare (the data-diff gate's `friendly-rare`): a rank,
	// a source's rare list or a sighting can name one (faction leaders in 0.4.1, #2929 #2942), and the
	// rare alert, pins and list read this flag. One whose rank is a rare's (2 rare elite, 4 rare) still
	// spawns as a rare does, at one of its spots at a time and often not up: `rareSpawn`, which Nearby
	// reads to leave out a wandering merchant (#3432, #4388: Mount Hyjal's Pexmit).
	for (id, n) in npcs.entries() {
		if !matches!(n.get("faction").as_str(), Some("A" | "H" | "AH")) {
			continue;
		}
		if n.get("rare").truthy() {
			n.set("rare", false);
			if let Some(&i) = role_ix.get(&*id) {
				npc_roles[i].1.delete("rare");
			}
		}
		if matches!(int(&fv.npcs.get(&id).get("rank")), Some(r) if r == 2.0 || r == 4.0) {
			n.set("rareSpawn", true);
		}
	}
	// Vendors by what they sell (sells_role): every NPC an item lists as its
	// vendor, from the client's item class; an NPC whose merchant window players
	// recorded is a vendor of what it listed. A recorded fact changes what the
	// Codex says only on trusted evidence (`minVoters` people, one vote each, or a
	// vouched recorder: recorded.rs); with less it only confirms another input's:
	// a merchant window's item counts when it is trusted, or when the quest data
	// or a curated guide names that NPC as its vendor.
	let rec_vendor_ok = |npc: &str, item: &str, e: &V| -> bool {
		e.get("trusted").truthy() || fv.items.get(item).get("vendors").items().iter().any(|n| kstr(n) == npc) || inputs.curated_vendors.get(item).items().iter().any(|n| kstr(n) == npc)
	};
	for (npc, list) in oentries(&recorded.get("vendors")) {
		if oentries(&list).iter().any(|(item, e)| rec_vendor_ok(&npc, item, e)) {
			add_role(&mut npc_roles, &mut role_ix, &npc, "vendor");
		}
	}
	if let Some(cl) = cl {
		let role_of = |id: f64| cl.items.get(&(id as i64)).and_then(|c| sells_role(c.class_id, c.subclass_id));
		for (id, it) in oentries(&fv.items) {
			let Some(role) = role_of(str_to_num(&id)) else { continue };
			for npc in it.get("vendors").items() {
				add_role(&mut npc_roles, &mut role_ix, &kstr(&npc), role);
			}
		}
		for (npc, list) in oentries(&recorded.get("vendors")) {
			for (item, e) in oentries(&list) {
				if !rec_vendor_ok(&npc, &item, &e) {
					continue;
				}
				if let Some(role) = role_of(str_to_num(&item)) {
					add_role(&mut npc_roles, &mut role_ix, &npc, role);
				}
			}
		}
	}
	// Object.entries(npcRoles): index-like ids ascending, then the rest in insertion order.
	let mut role_order: Vec<usize> = (0..npc_roles.len()).collect();
	role_order.sort_by(|&a, &b| {
		let (ka, kb) = (&npc_roles[a].0, &npc_roles[b].0);
		match (super::util::index_key(ka), super::util::index_key(kb)) {
			(true, true) => ka.parse::<u64>().unwrap().cmp(&kb.parse::<u64>().unwrap()),
			(true, false) => std::cmp::Ordering::Less,
			(false, true) => std::cmp::Ordering::Greater,
			_ => a.cmp(&b),
		}
	});
	for i in role_order {
		let (id, set) = &mut npc_roles[i];
		let npc = npcs.get(id);
		if !npc.truthy() {
			continue;
		}
		let source = fv.npcs.get(id);
		if set.has("trainer") {
			let sub = npc.get("subName");
			let title = if sub.truthy() { sub.to_js_string() } else { String::new() }.to_lowercase();
			for c in CLASSES.iter() {
				if has_word(&title, c.name) {
					set.add(&format!("class:{}", c.file));
				}
			}
			if has_word(&title, "weapon master") {
				set.add("weapon");
			}
		}
		if set.has("vendor") && npc.get("subName").truthy() && is_general_goods(&npc.get("subName").to_js_string()) {
			set.add("sells:general");
		}
		let mut roles = set.0.clone();
		roles.sort_by(|a, b| forge_guide::js::cmp_utf16(a, b));
		npc.set("roles", V::from(roles.iter().map(|r| V::str(r)).collect::<Vec<V>>()));
		if source.truthy() && roles.iter().any(|r| is_service(r)) {
			let mut spawns = spawns_of(&source.get("spawns"), zones_in, frames_in, true);
			let facts = wh_npc.get(id);
			if spawns.is_empty() && facts.truthy() {
				let live = Obj::new();
				for (m, pts) in oentries(&facts.get("spawns")) {
					let s = Obj::new();
					s.set("f", V::Null);
					s.set("pts", pts);
					live.set_str(m, V::Obj(s));
				}
				spawns = spawns_of(&V::Obj(live), zones_in, frames_in, true);
			}
			if !spawns.is_empty() {
				npc.set("spawns", spawns_v(&spawns));
			}
		}
	}
	for npc in npcs.values() {
		if npc.get("subName").truthy() && !npc.get("roles").items().iter().any(|r| is_service(&r.to_js_string())) {
			npc.as_obj().unwrap().delete("subName");
		}
	}

	// ----- items
	let mut cands: Vec<(f64, Vec<Cand>)> = Vec::new();
	let mut cand_ix: FxHashMap<u64, usize> = FxHashMap::default();
	let mut add = |item: f64, s: Cand| {
		if item == 0.0 || item.is_nan() {
			return;
		}
		match cand_ix.get(&item.to_bits()) {
			Some(&i) => cands[i].1.push(s),
			None => {
				cand_ix.insert(item.to_bits(), cands.len());
				cands.push((item, vec![s]));
			}
		}
	};
	let names = Obj::new();
	let cl_item = |id: &str| cl.and_then(|c| c.items.get(&(str_to_num(id) as i64)));
	for (id, it) in oentries(&fv.items) {
		names.set(&id, it.get("name"));
		let from = from_v(&from_labels(&it.get("source")));
		let idn = str_to_num(&id);
		for (npc, chance) in oentries(&it.get("drops").get("npc")) {
			if npcs.has(&npc) {
				let ch = chance.num();
				add(
					idn,
					src(
						"drop",
						&[("npc", V::Num(str_to_num(&npc))), ("chance", if ch != 0.0 && !ch.is_nan() { V::Num(ch) } else { V::Null }), ("instance", nn_or_null(npc_instance.get(&npc)))],
						&from,
					),
				);
			}
		}
		for (obj, chance) in oentries(&it.get("drops").get("object")) {
			let ch = chance.num();
			add(idn, src("object", &[("object", V::Num(str_to_num(&obj))), ("chance", if ch != 0.0 && !ch.is_nan() { V::Num(ch) } else { V::Null })], &from));
		}
		for npc in it.get("vendors").items() {
			let n = npcs.get(&kstr(&npc));
			if n.truthy() && !n.get("spawns").items().is_empty() {
				let cost = cl_item(&id).and_then(|c| c.buy_price);
				add(idn, src("vendor", &[("npc", V::Num(npc.num())), ("cost", opt(cost))], &from));
			}
		}
		for c in it.get("containers").items() {
			add(idn, src("container", &[("item", V::Num(c.num()))], &from));
		}
	}
	// Players' recordings (data/codex/recorded.json): loot windows and merchant windows. An untrusted
	// loot source (`rec_confirm_from`) only confirms another input's: the ones no other input has for
	// the same NPC or object go once every input is in (below).
	let rec_from = from_v(&["recordings".to_string()]);
	let rec_confirm_from = from_v(&["recordings".to_string()]);
	for (npc, r) in oentries(&recorded.get("drops")) {
		if !npcs.has(&npc) {
			continue;
		}
		for (item, e) in oentries(&r.get("items")) {
			let from = if e.get("trusted").truthy() { &rec_from } else { &rec_confirm_from };
			add(str_to_num(&item), src("drop", &[("npc", V::Num(str_to_num(&npc))), ("chance", e.get("chance").clone_nullish()), ("instance", nn_or_null(npc_instance.get(&npc)))], from));
		}
	}
	// An object players loot only inside one instance (the snapshot's `instance`, its map): the
	// source names that instance, as an NPC's drop does (#2883: Maraudon's vial, an object no other
	// source has, so Lookup's pick-up guides know the item comes from inside a dungeon).
	let map_id = |v: &V| v.as_num().filter(|n| *n > 0.0 && n.fract() == 0.0).map(|n| n as i64);
	let instance_of_map: FxHashMap<i64, V> = instances.entries().into_iter().filter_map(|(k, rec)| map_id(&rec.get("map")).map(|m| (m, V::str(&k)))).collect();
	for (obj, r) in oentries(&recorded.get("objects")) {
		let inst = map_id(&r.get("instance")).and_then(|m| instance_of_map.get(&m).cloned()).unwrap_or(V::Null);
		for (item, e) in oentries(&r.get("items")) {
			let from = if e.get("trusted").truthy() { &rec_from } else { &rec_confirm_from };
			add(str_to_num(&item), src("object", &[("object", V::Num(str_to_num(&obj))), ("chance", e.get("chance").clone_nullish()), ("instance", inst.clone())], from));
		}
	}
	for (npc, list) in oentries(&recorded.get("vendors")) {
		let n = npcs.get(&npc);
		if !n.truthy() || n.get("spawns").items().is_empty() {
			continue;
		}
		for (item, e) in oentries(&list) {
			if !rec_vendor_ok(&npc, &item, &e) {
				continue;
			}
			let cost = cl_item(&item).and_then(|c| c.buy_price);
			add(str_to_num(&item), src("vendor", &[("npc", V::Num(str_to_num(&npc))), ("cost", opt(cost))], &rec_from));
		}
	}
	// Our curated guides' `buy <item> npc <id>` steps.
	let guide_vendor_from = from_v(&["guides".to_string()]);
	for (item, list) in oentries(&inputs.curated_vendors) {
		for npc in list.items() {
			let n = npcs.get(&kstr(&npc));
			if n.truthy() && !n.get("spawns").items().is_empty() {
				let cost = cl_item(&item).and_then(|c| c.buy_price);
				add(str_to_num(&item), src("vendor", &[("npc", V::Num(npc.num())), ("cost", opt(cost))], &guide_vendor_from));
			}
		}
	}
	let web_from = from_v(&["web".to_string()]);
	if wh.is_some() {
		for (npc, w) in oentries(&wh_npc) {
			if !npcs.has(&npc) {
				continue;
			}
			for d in w.get("drops").items() {
				let ch = math_round((d.get("count").num() / d.get("outof").num()) * 10000.0) / 100.0;
				add(d.get("item").num(), src("drop", &[("npc", V::Num(str_to_num(&npc))), ("chance", V::Num(ch)), ("instance", nn_or_null(npc_instance.get(&npc)))], &web_from));
			}
		}
		for (obj, w) in oentries(&wh_object) {
			for d in w.get("drops").items() {
				let ch = math_round((d.get("count").num() / d.get("outof").num()) * 10000.0) / 100.0;
				add(d.get("item").num(), src("object", &[("object", V::Num(str_to_num(&obj))), ("chance", V::Num(ch))], &web_from));
			}
		}
	}
	let forever_from = from_v(&["forever".to_string()]);
	let recipe_spell = Obj::new();
	for (line, p) in oentries(&fv.professions) {
		for r in p.get("recipes").items() {
			if r.get("item").truthy() {
				let skill = r.get("learnedAt");
				add(
					r.get("item").num(),
					src(
						"craft",
						&[("spell", r.get("spell")), ("skillLine", V::Num(str_to_num(&line))), ("profession", p.get("name")), ("skill", if skill.is_nullish() { V::Null } else { skill })],
						&forever_from,
					),
				);
			}
			if r.get("recipeItem").truthy() {
				recipe_spell.set(&kstr(&r.get("recipeItem")), r.get("spell"));
			}
		}
	}
	if let Some(al) = al {
		let atlas_from = from_v(&["atlasloot".to_string()]);
		let rates = al.get("droprates");
		for inst in al.get("instances").items() {
			let kind = inst.get("kind").to_js_string();
			let k = if kind == "dungeon" || kind == "raid" {
				let ak = if inst.get("key").truthy() { inst.get("key") } else { inst.get("name") }.to_js_string();
				lookup(&atlas_key, &ak).map(|k| V::str(&k)).unwrap_or(V::Null)
			} else {
				V::Null
			};
			for b in inst.get("bosses").items() {
				let bn = b.get("npc");
				let npc = if bn.is_arr() { bn.at(0) } else { bn };
				for i in b.get("items").items() {
					if !i.get("item").truthy() {
						continue;
					}
					let ch = i.get("chance");
					if npc.truthy() {
						let chance = if !ch.is_nullish() {
							ch.clone()
						} else {
							let r = rates.get(&kstr(&npc));
							if r.truthy() {
								r.get(&kstr(&i.get("item"))).clone_nullish()
							} else {
								V::Null
							}
						};
						add(i.get("item").num(), src("drop", &[("npc", npc.clone()), ("chance", chance), ("instance", k.clone())], &atlas_from));
					}
					for obj in b.get("object").items() {
						add(i.get("item").num(), src("object", &[("object", obj), ("chance", ch.clone_nullish())], &atlas_from));
					}
				}
			}
		}
		for c in al.get("crafting").items() {
			if !c.get("item").truthy() || !c.get("spell").truthy() {
				continue;
			}
			let prof = c.get("profession").to_js_string();
			if let Some((_, line)) = skill_line_of.iter().find(|(n, _)| *n == prof) {
				add(
					c.get("item").num(),
					src("craft", &[("spell", c.get("spell")), ("skillLine", V::Num(*line)), ("profession", c.get("profession")), ("skill", c.get("skill").clone_nullish())], &atlas_from),
				);
			}
		}
		for f in al.get("factions").items() {
			if !f.get("factionId").truthy() {
				continue;
			}
			for r in f.get("rewards").items() {
				add(r.get("item").num(), src("rep", &[("faction", f.get("factionId")), ("standing", r.get("standing").clone_nullish())], &atlas_from));
			}
		}
		for p in al.get("pvp").items() {
			add(p.get("item").num(), src("pvp", &[("rank", p.get("rank").clone_nullish())], &atlas_from));
		}
	}
	let rs_from = from_v(&["rarescanner".to_string()]);
	for (npc, loot) in &rare_loot {
		for &it in loot {
			add(it, src("drop", &[("npc", V::Num(str_to_num(npc)))], &rs_from));
		}
	}
	// Quest rewards: quest -> (rewards, choices) (JS Sets of numbers).
	let mut quest_rewards: FxHashMap<String, (Vec<f64>, Vec<f64>)> = FxHashMap::default();
	let mut qr_order: Vec<String> = Vec::new();
	let mut reward = |qr: &mut FxHashMap<String, (Vec<f64>, Vec<f64>)>, quest: &str, item: f64, choice: bool| {
		let e = qr.entry(quest.to_string()).or_insert_with(|| {
			qr_order.push(quest.to_string());
			(Vec::new(), Vec::new())
		});
		let l = if choice { &mut e.1 } else { &mut e.0 };
		if !l.iter().any(|x| x.to_bits() == item.to_bits() || (x.is_nan() && item.is_nan())) {
			l.push(item);
		}
	};
	let quests_in = &fv.quests;
	for (qid, q) in oentries(quests_in) {
		let r = q.get("rewards");
		if !r.truthy() {
			continue;
		}
		let from = from_v(&from_labels(&q.get("source")));
		for it in r.get("items").items() {
			reward(&mut quest_rewards, &qid, it.num(), false);
			add(it.num(), src("quest", &[("quest", V::Num(str_to_num(&qid)))], &from));
		}
		for it in r.get("choices").items() {
			reward(&mut quest_rewards, &qid, it.num(), true);
			add(it.num(), src("quest", &[("quest", V::Num(str_to_num(&qid))), ("choice", V::Bool(true))], &from));
		}
	}
	let rep_table = &inputs.rep_table;
	let curated_from = from_v(&["curated".to_string()]);
	for rows in rep_table.values() {
		for g in rows.items() {
			if !g.get("quest").truthy() {
				continue;
			}
			let gq = kstr(&g.get("quest"));
			if !quests_in.get(&gq).truthy() {
				let name = g.get("name");
				warnings.push(format!("repgates.json: {} {}: quest {gq} is not in the Codex", kstr(&g.get("item")), if name.truthy() { name.to_js_string() } else { String::new() }));
				continue;
			}
			reward(&mut quest_rewards, &gq, g.get("item").num(), g.get("choice").truthy());
			add(g.get("item").num(), src("quest", &[("quest", g.get("quest")), ("choice", if g.get("choice").truthy() { V::Bool(true) } else { V::Null })], &curated_from));
		}
	}
	let mut dungeon_quests: Vec<(f64, V)> = Vec::new();
	let mut dungeon_items: Vec<(f64, V, V)> = Vec::new(); // item -> (name, quality): Forever dungeon loot the other tables may lack
	let dungeons_from = from_v(&["dungeons".to_string()]);
	let mut item_ref = |x: &V| -> f64 {
		if x.is_obj() {
			let it = x.get("item");
			if it.truthy() && x.get("name").truthy() && !dungeon_items.iter().any(|d| d.0 == it.num()) {
				dungeon_items.push((it.num(), x.get("name"), x.get("quality").clone_nullish()));
			}
			return it.num();
		}
		x.num()
	};
	for d in &dungeon_list {
		let k = lookup(&dungeon_key, &d.get("key").to_js_string()).map(|k| V::str(&k)).unwrap_or(V::Null);
		for b in d.get("bosses").items() {
			for l in b.get("loot").items() {
				let item = item_ref(&l);
				if item != 0.0 && !item.is_nan() && b.get("npc").truthy() {
					add(item, src("drop", &[("npc", b.get("npc")), ("instance", k.clone())], &dungeons_from));
				}
			}
		}
		for q in d.get("quests").items() {
			let qid = q.get("id");
			match dungeon_quests.iter_mut().find(|x| x.0 == qid.num()) {
				Some(x) => x.1 = q.clone(),
				None => dungeon_quests.push((qid.num(), q.clone())),
			}
			let qk = kstr(&qid);
			for x in q.get("rewards").get("items").items() {
				let it = item_ref(&x);
				reward(&mut quest_rewards, &qk, it, false);
				add(it, src("quest", &[("quest", qid.clone())], &dungeons_from));
			}
			for x in q.get("rewards").get("choices").items() {
				let it = item_ref(&x);
				reward(&mut quest_rewards, &qk, it, true);
				add(it, src("quest", &[("quest", qid.clone()), ("choice", V::Bool(true))], &dungeons_from));
			}
		}
	}
	for (id, name, _) in &dungeon_items {
		if !names.get(&key(*id)).truthy() {
			names.set(&key(*id), name.clone());
		}
	}
	// A quest's reward list recorded on trusted evidence stands in for the web lists' (Forever may
	// have changed it); an untrusted one adds nothing.
	let mut rec_trusted: FxHashSet<String> = FxHashSet::default();
	for (qid, r) in oentries(&recorded.get("rewards")) {
		if !r.get("trusted").truthy() || !quests_in.get(&qid).truthy() {
			continue;
		}
		rec_trusted.insert(qid.to_string());
		for (list, choice) in [(r.get("choices"), true), (r.get("items"), false)] {
			for it in list.items() {
				reward(&mut quest_rewards, &qid, it.num(), choice);
				add(it.num(), src("quest", &[("quest", V::Num(str_to_num(&qid))), ("choice", if choice { V::Bool(true) } else { V::Null })], &rec_from));
			}
		}
	}
	for (qid, q) in oentries(quests_in) {
		let w = q.get("web");
		if !w.truthy() || rec_trusted.contains(&*qid) {
			continue;
		}
		let had = quest_rewards.contains_key(&*qid);
		for (list, choice) in [(w.get("choices"), true), (w.get("items"), false)] {
			for pair in list.items() {
				let it = pair.at(0).num();
				if had {
					let h = &quest_rewards[&*qid];
					if h.0.contains(&it) || h.1.contains(&it) {
						continue;
					}
				}
				reward(&mut quest_rewards, &qid, it, choice);
				add(it, src("quest", &[("quest", V::Num(str_to_num(&qid))), ("choice", if choice { V::Bool(true) } else { V::Null })], &web_from));
			}
		}
	}
	// An untrusted recorded loot source stays only beside another input's of the same NPC or object.
	if let V::Arr(confirm) = &rec_confirm_from {
		let only_confirms = |c: &Cand| matches!(&c.from, V::Arr(a) if a.ptr_eq(confirm));
		for (_, list) in cands.iter_mut() {
			if !list.iter().any(only_confirms) {
				continue;
			}
			let keep: Vec<bool> = list
				.iter()
				.map(|c| {
					let kf = if c.ty == "drop" { "npc" } else { "object" };
					!only_confirms(c) || list.iter().any(|o| !only_confirms(o) && o.ty == c.ty && o.get(kf).num() == c.get(kf).num())
				})
				.collect();
			let mut k = keep.iter();
			list.retain(|_| *k.next().unwrap());
		}
	}

	let al_collections = al.map(|a| a.get("collections").items()).unwrap_or_default();
	if al.is_some() {
		for c in &al_collections {
			let it = c.get("item");
			if it.truthy() && !names.get(&kstr(&it)).truthy() {
				if let Some(ci) = cl.and_then(|cl| cl.items.get(&(it.num() as i64))) {
					names.set(&kstr(&it), ci.name.as_deref().map(V::str).unwrap_or(V::Null));
				}
			}
		}
	}

	// Collectible classification.
	let is_companion_pet = |it: &ClientItem| it.class_id == Some(15.0) && it.subclass_id == Some(2.0);
	let mut mount_items: FxHashSet<i64> = FxHashSet::default();
	let mut pet_items: FxHashSet<i64> = FxHashSet::default();
	let mut tabard_items: FxHashSet<i64> = FxHashSet::default();
	for c in &al_collections {
		let id = c.get("item").num() as i64;
		match c.get("group").as_str() {
			Some("Mounts") => {
				mount_items.insert(id);
			}
			Some("Companions") => {
				pet_items.insert(id);
			}
			Some("Tabards") => {
				tabard_items.insert(id);
			}
			_ => {}
		}
	}
	if let Some(rs) = rs {
		for list in rs.get("mounts").values() {
			for it in list.items() {
				mount_items.insert(it.num() as i64);
			}
		}
		for list in rs.get("pets").values() {
			for it in list.items() {
				pet_items.insert(it.num() as i64);
			}
		}
	}
	if let Some(cl) = cl {
		for (&id, it) in &cl.items {
			let learn = it.learn.map(|x| x as i64);
			let use_ = it.use_.map(|x| x as i64);
			let mut spells: Vec<i64> = Vec::new();
			for x in [learn, use_].into_iter().flatten() {
				spells.push(x);
				if let Some(&t) = cl.teaches.get(&x) {
					if t != 0 {
						spells.push(t);
					}
				}
			}
			let spell = spells.iter().copied().find(|x| cl.mount_spells.contains(x) || cl.pet_spells.contains(x)).or(learn).or(use_);
			let ids = key(id as f64);
			if (it.class_id == Some(15.0) && it.subclass_id == Some(5.0)) || learn.is_some_and(|l| cl.mount_aura.contains(&l)) || spell.is_some_and(|s| cl.mount_spells.contains(&s)) {
				mount_items.insert(id);
				if !names.get(&ids).truthy() && !it.era {
					names.set(&ids, it.name.as_deref().map(V::str).unwrap_or(V::Null));
				}
			} else {
				let pet_by_spell = spell.is_some_and(|s| cl.pet_spells.contains(&s));
				if pet_by_spell {
					pet_items.insert(id);
				}
				if (pet_by_spell || is_companion_pet(it)) && !names.get(&ids).truthy() && !it.era {
					names.set(&ids, it.name.as_deref().map(V::str).unwrap_or(V::Null));
				}
			}
		}
	}

	let listed: FxHashSet<u64> = al_collections.iter().map(|c| c.get("item").num().to_bits()).chain(inputs.curated.iter().map(|x| x.to_bits())).collect();
	let curated_gates = &inputs.curated_gates;
	let hidden_mount = |spell: &V| cl.is_some_and(|c| spell.truthy() && c.mount_hidden.contains(&(spell.num() as i64)));
	let status_of = |id: f64, kind: &str, sources: &[Obj], spell: &V| -> V {
		if sources.is_empty() {
			return V::str("nosource");
		}
		if kind != "mount" && kind != "pet" {
			return V::Null;
		}
		if listed.contains(&id.to_bits()) {
			return V::Null;
		}
		if al.is_none() && !(kind == "mount" && hidden_mount(spell)) {
			return V::Null;
		}
		let era_vendor = |s: &Obj| s.get("type").as_str() == Some("vendor") && from_of(&V::Obj(s.clone())).iter().any(|f| f == "pfquest");
		if sources.iter().all(era_vendor) {
			V::str("retired")
		} else {
			V::Null
		}
	};
	let npc_level = |id: &V| -> Option<(f64, f64)> {
		let n = npcs.get(&kstr(id));
		if !n.truthy() || !n.get("level").truthy() {
			return None;
		}
		let l = n.get("level").num();
		let m = n.get("levelMax");
		Some((l, if m.truthy() { m.num() } else { l }))
	};
	let items = Obj::new();
	let mut faction_by_name: FxHashMap<String, V> = FxHashMap::default();
	for f in factions.values() {
		faction_by_name.insert(norm_name(&f.get("name").to_js_string()), f.get("id"));
	}
	let mut no_pvp: Vec<f64> = Vec::new();
	let cut_drop = Obj::new();
	let cut_rare = Obj::new();
	let cut_treasure = Obj::new();
	let mut all_ids: BTreeSet<i64> = BTreeSet::new();
	for k in names.keys() {
		all_ids.insert(str_to_num(&k) as i64);
	}
	for (id, list) in &cands {
		if list.is_empty() {
			continue;
		}
		all_ids.insert(*id as i64);
	}
	let client_from = from_v(&["client".to_string()]);
	let guides_from = from_v(&["guides".to_string()]);
	let questie_from = from_v(&["questie".to_string()]);
	for id in all_ids {
		let idf = id as f64;
		let ids = key(idf);
		let c = cl.and_then(|cl| cl.items.get(&id));
		let nm = names.get(&ids);
		let name = if nm.truthy() { nm } else { c.and_then(|c| c.name.as_deref()).map(V::str).unwrap_or(V::Null) };
		if !name.truthy() {
			continue;
		}
		let name_s = name.to_js_string();
		// The item's candidates (shared) and the ones added here.
		let shared: &[Cand] = cand_ix.get(&idf.to_bits()).map(|&i| cands[i].1.as_slice()).unwrap_or(&[]);
		// A reputation candidate naming no npc (AtlasLoot's) takes the item's first vendor (only
		// candidates are vendors, so it is known here already).
		let filled: Option<Vec<Cand>> = shared.iter().any(|s| s.ty == "rep" && s.get("npc").is_nullish()).then(|| {
			let vendor = shared.iter().find(|s| s.ty == "vendor").map(|s| s.get("npc"));
			let mut v = shared.to_vec();
			if let Some(npc) = vendor {
				for s in v.iter_mut().filter(|s| s.ty == "rep" && s.get("npc").is_nullish()) {
					s.set("npc", npc.clone());
				}
			}
			v
		});
		let base: &[Cand] = filled.as_deref().unwrap_or(shared);
		let mut list: Vec<Cand> = Vec::new();
		let first_vendor = |list: &[Cand]| -> V { base.iter().chain(list.iter()).find(|s| s.ty == "vendor").map(|s| s.get("npc")).unwrap_or(V::Null) };
		if let Some(c) = c {
			if let Some(mf) = c.min_faction {
				let v = first_vendor(&list);
				list.push(src("rep", &[("faction", V::Num(mf)), ("standing", opt(c.min_standing)), ("npc", v)], &client_from));
			}
		}
		let tip = wh_item.get(&ids);
		if tip.truthy() {
			let v = first_vendor(&list);
			for r in tip.get("rep").items() {
				if let Some(faction) = faction_by_name.get(&norm_name(&r.get("faction").to_js_string())) {
					if faction.truthy() {
						list.push(src("rep", &[("faction", faction.clone()), ("standing", r.get("standing")), ("npc", v.clone())], &web_from));
					}
				}
			}
			if tip.get("pvpRank").truthy() {
				list.push(src("pvp", &[("rank", tip.get("pvpRank")), ("npc", v.clone())], &web_from));
			}
			if !tip.get("pvpRank").truthy() {
				no_pvp.push(idf);
			}
		}
		for g in curated_gates.get(&ids).items() {
			let faction = if g.get("faction").truthy() { g.get("faction") } else { faction_by_name.get(&norm_name(&g.get("factionName").to_js_string())).cloned().unwrap_or(V::Undef) };
			if faction.truthy() {
				list.push(src("rep", &[("faction", faction), ("standing", g.get("standing")), ("npc", g.get("npc"))], &guides_from));
			}
		}
		if let Some(cl) = cl {
			for &spell in cl.creates.get(&id).map(Vec::as_slice).unwrap_or(&[]) {
				for npc in wh_spell.get(&key(spell as f64)).get("usedBy").items() {
					if npcs.has(&kstr(&npc)) {
						list.push(src("gift", &[("npc", npc), ("spell", V::Num(spell as f64))], &web_from));
					}
				}
			}
		}
		for g in rep_table.get(&ids).items() {
			if g.get("name").truthy() && g.get("name").to_js_string() != name_s {
				warnings.push(format!("repgates.json: {ids} is \"{name_s}\" in the Codex, not \"{}\"", g.get("name").to_js_string()));
			}
			for npc in g.get("npcs").items() {
				if base.iter().chain(list.iter()).any(|s| matches!(s.ty, "vendor" | "gift") && s.get("npc").strict_eq(&npc)) {
					list.push(src("rep", &[("faction", g.get("faction")), ("standing", g.get("standing")), ("npc", npc)], &curated_from));
				} else {
					warnings.push(format!("repgates.json: {ids} {name_s}: npc {} neither sells nor gives it in the Codex", kstr(&npc)));
				}
			}
		}
		if let Some(c) = c {
			if let Some(pr) = c.pvp_rank {
				let v = first_vendor(&list);
				list.push(src("pvp", &[("rank", V::Num(pr)), ("npc", v)], &client_from));
			}
		}
		let fv_vendor = first_vendor(&list);
		for s in list.iter_mut() {
			if s.ty == "rep" && s.get("npc").is_nullish() && !fv_vendor.is_nullish() {
				s.set("npc", fv_vendor.clone());
			}
		}
		let quest_srcs: Vec<V> = base.iter().chain(list.iter()).filter(|x| x.ty == "quest").map(|s| s.get("quest")).collect();
		for q in quest_srcs {
			if let Some((faction, standing)) = quest_rep(&quests_in.get(&kstr(&q))) {
				list.push(src("rep", &[("faction", faction), ("standing", V::Num(standing)), ("npc", V::Null)], &questie_from));
			}
		}
		for g in rep_table.get(&ids).items() {
			if g.get("quest").truthy() && base.iter().chain(list.iter()).any(|s| s.ty == "quest" && s.get("quest").strict_eq(&g.get("quest"))) {
				list.push(src("rep", &[("faction", g.get("faction")), ("standing", g.get("standing")), ("npc", V::Null)], &curated_from));
			}
		}
		let all: Vec<&Cand> = base.iter().chain(list.iter()).collect();
		let sources = finalize_sources(&all, &npc_level, &|npc: &V| boss_instance.get(&kstr(npc)).truthy(), &mut |ty: &str, npc: &V| {
			if ty == "drop" {
				let l = cut_drop.get(&ids);
				let l = if l.is_arr() {
					l
				} else {
					let a = V::arr();
					cut_drop.set(&ids, a.clone());
					a
				};
				l.push(npc.clone());
			}
		});
		if sources.is_empty() && junk(&name_s) {
			continue;
		}
		// Loot conditions describe this exact source, regardless of which input
		// supplied its chance. Source finalization must not discard the condition.
		let requires = fv.items.get(&ids).get("dropRequires");
		for source in &sources {
			let quests = match source.get("type").as_str() {
				Some("drop") => requires.get("npc").get(&kstr(&source.get("npc"))),
				Some("object") => requires.get("object").get(&kstr(&source.get("object"))),
				_ => V::Undef,
			};
			if quests.is_arr() && !quests.is_empty() {
				source.set("requiresQuests", V::from(quests.items()));
			}
		}
		let sparse = c.filter(|c| !c.era);
		let item = cl.and_then(|cl| cl.item_only.get(&id)).or(sparse);
		let companion = item.or(c).is_some_and(is_companion_pet);
		let known_pet = pet_items.contains(&id);
		let kind = if mount_items.contains(&id) {
			"mount"
		} else if known_pet || companion {
			"pet"
		} else if c.is_some_and(|c| c.class_id == Some(9.0)) || recipe_spell.get(&ids).truthy() {
			"recipe"
		} else if tabard_items.contains(&id) || c.is_some_and(|c| c.inventory_type == Some(19.0)) {
			"tabard"
		} else {
			"item"
		};
		let spell = match kind {
			// Class-only companions keep the learn spell from the detail record, if it has one.
			"pet" if !known_pet => opt(c.and_then(|c| c.learn)),
			"mount" | "pet" => opt(c.and_then(|c| c.learn.or(c.use_))),
			"recipe" => {
				let r = recipe_spell.get(&ids);
				if r.truthy() {
					r
				} else {
					opt(c.and_then(|c| c.learn))
				}
			}
			_ => V::Null,
		};
		let mut rep_faction = opt(c.and_then(|c| c.min_faction));
		let mut rep_standing = if rep_faction.truthy() { opt(c.and_then(|c| c.min_standing)) } else { V::Null };
		if !rep_faction.truthy() {
			let vendors: Vec<V> = sources.iter().filter(|s| matches!(s.get("type").as_str(), Some("vendor" | "gift"))).map(|s| s.get("npc")).collect();
			let rep = sources.iter().find(|s| s.get("type").as_str() == Some("rep") && s.get("faction").truthy() && s.get("standing").truthy() && vendors.iter().any(|v| v.strict_eq(&s.get("npc"))));
			if let Some(rep) = rep {
				rep_faction = rep.get("faction");
				rep_standing = rep.get("standing");
			}
		}
		let status = status_of(idf, kind, &sources, &spell);
		let o = Obj::new();
		o.set("id", idf);
		o.set("name", name);
		o.set(
			"quality",
			match c.and_then(|c| c.quality) {
				Some(q) => V::Num(q),
				None => dungeon_items.iter().find(|d| d.0 == idf).map(|d| d.2.clone()).unwrap_or(V::Null),
			},
		);
		o.set("kind", kind);
		o.set("spell", spell);
		o.set("reqLevel", opt(c.and_then(|c| c.req_level)));
		o.set("repFaction", rep_faction);
		o.set("repStanding", rep_standing);
		o.set("reqSkill", opt(c.and_then(|c| c.req_skill)));
		o.set("reqSkillRank", opt(c.and_then(|c| c.req_skill_rank)));
		o.set("status", status);
		o.set("sources", V::from(sources.into_iter().map(V::Obj).collect::<Vec<V>>()));
		items.set(&ids, V::Obj(o));
	}
	for (id, rows) in rep_table.entries() {
		if !items.has(&id) {
			let name = rows.at(0).get("name");
			warnings.push(format!("repgates.json: item {id} {} is not in the Codex", if name.truthy() { name.to_js_string() } else { String::new() }));
		}
	}

	// ----- spells
	let spells = Obj::new();
	if let Some(cl) = cl {
		let mut ids: Vec<f64> = items.keys().iter().map(|k| str_to_num(k)).collect();
		ids.sort_by(|a, b| by_num(*a, *b));
		for id in ids {
			let it = items.get(&key(id));
			let kind = it.get("kind").to_js_string();
			let sp = it.get("spell");
			if (kind == "mount" || kind == "pet") && sp.truthy() && !spells.has(&kstr(&sp)) {
				let spn = sp.num() as i64;
				let o = Obj::new();
				o.set("kind", kind.as_str());
				o.set("item", id);
				o.set("name", cl.spell_names.get(&spn).filter(|s| !s.is_empty()).map(|s| V::str(s)).unwrap_or_else(|| it.get("name")));
				o.set("class", cl.spell_class.get(&spn).map(|c| V::str(c)).unwrap_or(V::Null));
				spells.set(&kstr(&sp), V::Obj(o));
			}
		}
		for &spell in &cl.mount_skill {
			let k = key(spell as f64);
			if spells.has(&k) || !cl.mount_aura.contains(&spell) {
				continue;
			}
			let o = Obj::new();
			o.set("kind", "mount");
			o.set("item", V::Null);
			o.set("name", cl.spell_names.get(&spell).filter(|s| !s.is_empty()).cloned().unwrap_or_else(|| format!("Spell {spell}")));
			o.set("class", cl.spell_class.get(&spell).map(|c| V::str(c)).unwrap_or(V::Null));
			spells.set(&k, V::Obj(o));
		}
		for &spell in &cl.companion_skill {
			let k = key(spell as f64);
			if spells.has(&k) {
				continue;
			}
			let o = Obj::new();
			o.set("kind", "pet");
			o.set("item", V::Null);
			o.set("name", cl.spell_names.get(&spell).filter(|s| !s.is_empty()).cloned().unwrap_or_else(|| format!("Spell {spell}")));
			o.set("class", V::Null);
			spells.set(&k, V::Obj(o));
		}
	}

	// ----- objects
	let mut want_objects: FxHashSet<u64> = FxHashSet::default();
	for it in items.values() {
		for s in it.get("sources").items() {
			if s.get("type").as_str() == Some("object") {
				want_objects.insert(s.get("object").num().to_bits());
			}
		}
	}
	for inst in instances.values() {
		for b in inst.get("bosses").items() {
			if b.get("object").truthy() {
				want_objects.insert(b.get("object").num().to_bits());
			}
		}
	}
	for q in quests_in.values() {
		for o in q.get("start").get("object").items() {
			want_objects.insert(o.num().to_bits());
		}
		for o in q.get("end").get("object").items() {
			want_objects.insert(o.num().to_bits());
		}
		for o in q.get("objectives").items() {
			if o.get("type").as_str() == Some("object") && o.get("id").truthy() {
				want_objects.insert(o.get("id").num().to_bits());
			}
		}
	}
	let objects = Obj::new();
	// An object only inside an instance (data/forever's `instances`: map ids) is that instance's: the pick-up
	// guides leave out a prerequisite that uses one (Upper Blackrock Spire's Rookery Eggs, Egg Freezing).
	let mut key_of_map: FxHashMap<u64, String> = FxHashMap::default();
	for (k, inst) in instances.entries() {
		let m = inst.get("map");
		if !m.is_nullish() {
			key_of_map.insert(m.num().to_bits(), k.to_string());
		}
	}
	for (id, o) in oentries(&fv.objects) {
		let roles = o.get("roles").items();
		let treasure = roles.iter().any(|r| r.as_str() == Some("chest")) && !gathering_node(&o);
		let mailbox = roles.iter().any(|r| r.as_str() == Some("mailbox"));
		if !treasure && !mailbox && !want_objects.contains(&str_to_num(&id).to_bits()) {
			continue;
		}
		let mut name = o.get("name");
		if !name.truthy() && want_objects.contains(&str_to_num(&id).to_bits()) {
			// An object an item, quest or boss points at that the data has no name for (QuestieDB 1.1.5's 7983211, a
			// source of Flintfire's Shipment) keeps its page and pins under a fallback name.
			warnings.push(format!("object {id} has no name; its page reads \"{}\"", crate::questdb::UNNAMED_OBJECT));
			name = V::str(crate::questdb::UNNAMED_OBJECT);
		}
		if !name.truthy() || junk(&name.to_js_string()) {
			continue;
		}
		let r = Obj::new();
		r.set("id", str_to_num(&id));
		r.set("name", name);
		r.set("treasure", treasure);
		r.set("spawns", spawns_v(&spawns_of(&o.get("spawns"), zones_in, frames_in, mailbox)));
		if let Some(k) = o.get("instances").items().iter().find_map(|m| key_of_map.get(&m.num().to_bits())) {
			r.set("instance", k.as_str());
		}
		if mailbox {
			r.set("mailbox", true);
			let f = o.get("faction");
			r.set("faction", if matches!(f.as_str(), Some("A" | "H" | "AH")) { f } else { V::Null });
		}
		objects.set(&id, V::Obj(r));
	}
	// RareScanner treasures (rows outside Forever's zones dropped): object -> its loot.
	let mut treasure_loot: Vec<(String, Vec<f64>)> = Vec::new();
	for t in rs.map(|r| r.get("treasures").items()).unwrap_or_default() {
		let obj = t.get("object");
		if !obj.truthy() || !zones_in.get(&t.get("map").to_js_string()).truthy() || gathering_node(&fv.objects.get(&kstr(&obj))) {
			continue;
		}
		let id = kstr(&obj);
		let mut o = objects.get(&id);
		if !o.truthy() {
			let fo = fv.objects.get(&id);
			let name = if fo.truthy() && fo.get("name").truthy() { fo.get("name") } else { t.get("name") };
			if !name.truthy() {
				continue;
			}
			let r = Obj::new();
			r.set("id", obj.clone());
			r.set("name", name);
			r.set("treasure", true);
			r.set("spawns", V::arr());
			objects.set(&id, V::Obj(r));
			o = objects.get(&id);
		}
		o.set("treasure", true);
		if o.get("spawns").items().is_empty() {
			let pts = t.get("points");
			let pts = if pts.truthy() && !pts.items().is_empty() { pts } else { V::from(vec![V::from(vec![t.get("x"), t.get("y")])]) };
			let by_map = Obj::new();
			let m = Obj::new();
			m.set("f", V::Null);
			m.set("pts", pts);
			by_map.set(&t.get("map").to_js_string(), V::Obj(m));
			o.set("spawns", spawns_v(&spawns_of(&V::Obj(by_map), zones_in, frames_in, false)));
		}
		let i = match treasure_loot.iter().position(|x| x.0 == id) {
			Some(i) => i,
			None => {
				treasure_loot.push((id.clone(), Vec::new()));
				treasure_loot.len() - 1
			}
		};
		for it in t.get("loot").items() {
			let n = it.num();
			if !treasure_loot[i].1.contains(&n) {
				treasure_loot[i].1.push(n);
			}
		}
	}
	// The wing of its instance an NPC or object is in, where the entrance table lists them per wing (entrances.json
	// `wings`: Dire Maul's east, west and north, each behind its own portal, #5460). Only a record the Codex already
	// places in that instance takes it; the addon then sends the player to that wing's door.
	for (key, e) in oentries(&inputs.entrance_table) {
		let wings = e.get("wings");
		for (kind, recs) in [("npc", &npcs), ("object", &objects)] {
			for (wing, ids) in oentries(&wings.get(kind)) {
				for id in ids.items() {
					let r = recs.get(&kstr(&id));
					if r.truthy() && r.get("instance").as_str() == Some(&*key) {
						r.set("wing", V::str(&wing));
					}
				}
			}
		}
	}

	// ----- quests
	let quests = Obj::new();
	let mut quest_ids: BTreeSet<i64> = BTreeSet::new();
	for k in quests_in.keys() {
		quest_ids.insert(str_to_num(&k) as i64);
	}
	for k in &qr_order {
		quest_ids.insert(str_to_num(k) as i64);
	}
	let quest_of = |qid: &V| -> V {
		let q = quests_in.get(&kstr(qid));
		if q.truthy() {
			q
		} else {
			V::Null
		}
	};
	let list_or_empty = |v: V| if v.truthy() { v } else { V::arr() };
	// The client's areas (none without its tables) and data/forever zones.json's areaId -> uiMap (the lowest uiMap of
	// an area two maps share), for each quest's log zone.
	let no_areas = questlog::Areas::default();
	let areas = cl.map_or(&no_areas, |c| &c.areas);
	let mut area_maps: FxHashMap<i64, i64> = FxHashMap::default();
	for (id, z) in oentries(zones_in) {
		if let (Some(a), Ok(m)) = (int(&z.get("areaId")).filter(|a| *a > 0.0), id.parse::<i64>()) {
			let e = area_maps.entry(a as i64).or_insert(m);
			*e = (*e).min(m);
		}
	}
	for id in quest_ids {
		let idf = id as f64;
		let ids = key(idf);
		let q = quests_in.get(&ids);
		let r = quest_rewards.get(&ids);
		let sorted = |l: &[f64]| {
			let mut v = l.to_vec();
			v.sort_by(|a, b| by_num(*a, *b));
			nums(&v)
		};
		let rewards = r.map(|r| sorted(&r.0)).unwrap_or_else(V::arr);
		let choices = r.map(|r| sorted(&r.1)).unwrap_or_else(V::arr);
		if q.truthy() {
			// Players' recordings (data/recorded/quests.json): prerequisites and objective spots,
			// provisional (single-player) facts too, never over a field a correction sets.
			let learned = inputs.learned.quests.get(&ids);
			let corrected = inputs.learned.corrections.get("quests").get(&ids).get("set");
			let q = if learned.truthy() {
				let c = q.json_clone();
				crate::learn::apply_prereqs(&c, &learned, &corrected, true);
				c
			} else {
				q
			};
			let o = Obj::new();
			o.set("id", idf);
			o.set("title", q.get("title"));
			o.set("level", opt(int(&q.get("level"))));
			o.set("minLevel", opt(int(&q.get("minLevel"))));
			o.set("faction", faction_of_races(&q.get("races")));
			o.set("races", opt(int(&q.get("races"))));
			o.set("classes", opt(int(&q.get("classes"))));
			let s = q.get("start");
			let e = q.get("end");
			let start = Obj::new();
			start.set("npc", list_or_empty(s.get("npc")));
			start.set("object", list_or_empty(s.get("object")));
			start.set("item", list_or_empty(s.get("item")));
			o.set("start", V::Obj(start));
			let end = Obj::new();
			end.set("npc", list_or_empty(e.get("npc")));
			end.set("object", list_or_empty(e.get("object")));
			o.set("end", V::Obj(end));
			let escort = forge_guide::escort::is_escort(&q);
			let tame = tames_with_rod(&q);
			let objectives: Vec<V> = q
				.get("objectives")
				.items()
				.iter()
				.filter(|o| matches!(o.get("type").as_str(), Some("kill" | "item" | "object" | "event" | "talk")))
				.map(|o| {
					let kill = !tame && o.get("type").as_str() == Some("kill");
					let event = o.get("type").as_str() == Some("event");
					let spend = if event { event_use(&inputs.mechanics_public, idf) } else { None };
					let use_item = if kill { use_item_on(&inputs.mechanics, idf, int(&o.get("id"))) } else { spend.map(|s| s.0) };
					let summon_item = if kill { summon_item_for(&inputs.mechanics, idf, int(&o.get("id"))) } else { None };
					let made_from = if o.get("type").as_str() == Some("item") { made_from_items(&inputs.mechanics, &q, int(&o.get("id"))) } else { Vec::new() };
					objective_of(o, escort, tame, use_item, summon_item, &made_from, spend.and_then(|s| s.1))
				})
				.collect();
			if learned.truthy() {
				// A recorded spot places an objective our data doesn't; a trusted one replaces our data's point.
				// A correction that sets the objectives decides their kinds and ids; only one that places a
				// line itself keeps that line from the recorded spot (Riverglades' kill credits, set by a
				// correction with no place, were left with none: Krol'dok Stronghold's prerequisites).
				let fixed = corrected.get("objectives");
				let kept: Vec<usize> =
					q.get("objectives").items().iter().enumerate().filter(|(_, o)| matches!(o.get("type").as_str(), Some("kill" | "item" | "object" | "event" | "talk"))).map(|(i, _)| i).collect();
				for (i, (map, x, y, provisional)) in crate::learn::objective_spots(&q, &learned, true) {
					let Some(o) = kept.iter().position(|k| *k == i).map(|p| &objectives[p]) else { continue };
					if !fixed.at(i).get("map").is_nullish() {
						continue;
					}
					if provisional && !o.get("map").is_nullish() {
						continue;
					}
					o.set("map", map as f64);
					o.set("x", round1(x));
					o.set("y", round1(y));
					if provisional {
						o.set("provisional", true);
					}
				}
			}
			o.set("objectives", V::from(objectives));
			let pre = forge_guide::prereqs::codex_prereqs(&q, &quest_of);
			o.set("pre", pre.get("all"));
			o.set("preAny", pre.get("any"));
			// The quests whose taking closes it for good (a breadcrumb's target, an exclusive quest), so Lookup's
			// accept passes it once one is taken (#1996: The Greenwarden after Tramping Paws).
			let closed: Vec<V> = forge_guide::prereqs::closed_by_of(&V::str(&ids), quests_in).into_iter().map(V::Num).collect();
			if !closed.is_empty() {
				o.set("closedBy", V::from(closed));
			}
			o.set("zone", opt(int(&q.get("zone"))));
			o.set("rewards", rewards);
			o.set("choices", choices);
			// A child quest's parent, which must be in the log for its giver to offer it (Valik 535, Infiltration 533).
			if !pre.get("parent").is_undef() {
				o.set("parent", pre.get("parent"));
			}
			// How it is done beyond its objectives, our public words (#2714), for Lookup's quest steps, then how long
			// a quest item lasts in the bags (#4691).
			let mut how: Vec<String> = public_how(&inputs.mechanics_public, idf).into_iter().collect();
			how.extend(item_timers(&q, &fv.items));
			if !how.is_empty() {
				o.set("how", how.join(" "));
			}
			// The facts about taking it, on its accept (#4898).
			if let Some(how) = public_how_accept(&inputs.mechanics_public, idf) {
				o.set("howAccept", how);
			}
			if public_timed(&inputs.mechanics_public, idf) {
				o.set("timed", true);
			}
			if let Some(instance) = public_enter_first(&inputs.mechanics_public, idf) {
				o.set("enterFirst", instance);
			}
			let bring = public_bring(&inputs.mechanics_public, idf, &q.get("objectives"));
			if !bring.is_empty() {
				let list: Vec<V> = bring
					.iter()
					.map(|[item, count]| {
						let r = Obj::new();
						r.set("item", *item);
						r.set("count", *count);
						V::Obj(r)
					})
					.collect();
				o.set("bring", V::from(list));
			}
			// One Forever hands in at one talk, never in the log (quests.json `direct`: Bloodpetal Sprouts, #2686), so
			// the hand-in guides never take it as an accept.
			if q.get("direct").truthy() {
				o.set("direct", true);
			}
			// One the game offers again once handed in (quests.json `repeatable`: A Broken Trap), so the dungeon pick-up
			// guide never counts it a chain that needs another run.
			if q.get("repeatable").truthy() {
				o.set("repeatable", true);
			}
			// One of a set the game offers one at a time (quests.json `rotation`: Pix's weekly In Demand quests, #3601).
			let rot = q.get("rotation");
			if rot.as_str().is_some_and(|s| !s.trim().is_empty()) {
				o.set("rotation", rot);
			}
			// Its giver offers it only once a letter has come, after a visit to a capital city (quests.json `byLetter`:
			// Fool Me Twice, #5228): an accept built from the Codex says so on its goal.
			if q.get("byLetter").truthy() {
				o.set("byLetter", true);
			}
			// What kind of quest it is and where the quest log files it (questlog.rs): `kind` always, `logArea` (the
			// AreaTable id the log's header names) and `logZone` (that zone's map) when the log files it under a zone.
			let cached = cl.and_then(|c| c.quest_cache.as_ref()).and_then(|m| m.get(&id));
			let log_area = questlog::log_area(&q, cached, &corrected);
			o.set("kind", questlog::kind_of(&q, cached, log_area, areas, &corrected));
			if let Some(a) = log_area {
				o.set("logArea", a as f64);
				if let Some(m) = questlog::log_zone(a, areas, &area_maps) {
					o.set("logZone", m as f64);
				}
			}
			// Players were offered it on Forever: established players, as many as a trusted fact needs (data/recorded/
			// seen.json, `forge record learn`).
			let seen = inputs.learned.seen(&ids);
			if seen == Some(true) {
				o.set("seen", true);
			}
			// No recording has shown it on Forever yet (quests.json `unseen`, dropped by the data build once one does,
			// and here once any counted player was offered it): Lookup marks it "Not seen on Forever yet".
			if q.get("unseen").truthy() && seen.is_none() {
				o.set("unseen", true);
			}
			// The item that calls its ender up wherever it is used (quests.json `endItem`: Talvash's Phial of Scrying
			// for Find the Gems, #5239), so the hand-in guide hands it in where the player stands.
			if let Some(item) = whole_id(&q.get("endItem")) {
				o.set("endItem", item);
			}
			// What it pays, as Forever's web quest lists give it (quests.json `web`): `money` in copper and `rep`
			// [[faction, amount], ...]. Each absent when unknown (no list has the quest), never none.
			let web = q.get("web");
			if let Some(m) = int(&web.get("money")) {
				o.set("money", m);
			}
			if web.get("rep").is_arr() {
				let rep: Vec<V> = web.get("rep").items().iter().filter_map(|p| Some(nums(&[int(&p.at(0))?, int(&p.at(1))?]))).collect();
				o.set("rep", V::from(rep));
			}
			if int(&q.get("xp")).is_some_and(|x| x > 0.0) {
				o.set("xp", int(&q.get("xp")).unwrap());
			}
			// The profession it needs (Badlands Reagent Run II 2501: Alchemy 210, #1913): the skill line and rank from
			// data/forever/quests.json, so a guide or Lookup can leave it out for a character without them.
			if let Some(skill) = int(&q.get("skill")).filter(|s| *s > 0.0) {
				o.set("skill", skill);
				o.set("skillLevel", opt(int(&q.get("skillLevel")).filter(|r| *r > 0.0)));
			}
			// The spell it needs (Weaponsmith 9787 for 5305-5307) and spells that bar taking it (competing weapon
			// masteries 17039-17041, #5921), from quests.json.
			if let Some(spell) = int(&q.get("reqSpell")).filter(|s| *s > 0.0) {
				o.set("reqSpell", spell);
			}
			let excl_spells: Vec<f64> = q.get("exclSpells").items().iter().filter_map(|s| int(s).filter(|n| *n > 0.0)).collect();
			if !excl_spells.is_empty() {
				o.set("exclSpells", nums(&excl_spells));
			}
			if let Some((faction, standing)) = quest_rep(&q) {
				o.set("repFaction", faction);
				o.set("repStanding", standing);
			}
			if let Some(rep) = quest_accept_rep(&q) {
				o.set("acceptRep", rep);
			}
			quests.set(&ids, V::Obj(o));
			continue;
		}
		let d = dungeon_quests.iter().find(|x| x.0 == idf).map(|x| x.1.clone()).unwrap_or(V::Undef);
		if !d.truthy() || !d.get("title").truthy() {
			continue;
		}
		let o = Obj::new();
		o.set("id", idf);
		o.set("title", d.get("title"));
		o.set("level", opt(int(&d.get("level"))));
		o.set("minLevel", opt(int(&d.get("minLevel"))));
		o.set("faction", side_of(&d.get("faction")));
		o.set("races", V::Null);
		o.set("classes", V::Null);
		let start = Obj::new();
		start.set("npc", V::arr());
		start.set("object", V::arr());
		start.set("item", V::arr());
		o.set("start", V::Obj(start));
		let end = Obj::new();
		end.set("npc", V::arr());
		end.set("object", V::arr());
		o.set("end", V::Obj(end));
		o.set("objectives", V::arr());
		o.set("pre", V::arr());
		o.set("preAny", V::arr());
		o.set("zone", V::Null);
		o.set("rewards", rewards);
		o.set("choices", choices);
		quests.set(&ids, V::Obj(o));
	}
	for rows in rep_table.values() {
		for g in rows.items() {
			if !g.get("quest").truthy() {
				continue;
			}
			let q = quests.get(&kstr(&g.get("quest")));
			if !q.truthy() {
				continue;
			}
			if q.get("repFaction").truthy() && (!q.get("repFaction").strict_eq(&g.get("faction")) || !q.get("repStanding").strict_eq(&g.get("standing"))) {
				warnings.push(format!(
					"repgates.json: quest {} asks {}/{} here, {}/{} in QuestieDB",
					kstr(&g.get("quest")),
					kstr(&g.get("faction")),
					kstr(&g.get("standing")),
					kstr(&q.get("repFaction")),
					kstr(&q.get("repStanding"))
				));
			}
			q.set("repFaction", g.get("faction"));
			q.set("repStanding", g.get("standing"));
		}
	}

	// ----- loot of rares and treasures
	let mut holder_of: FxHashMap<u64, Option<String>> = FxHashMap::default();
	for (item, list) in &cands {
		for s in list {
			let h = match s.ty {
				"drop" => format!("n{}", kstr(&s.get("npc"))),
				"object" => format!("o{}", kstr(&s.get("object"))),
				_ => continue,
			};
			let e = holder_of.entry(item.to_bits());
			match e {
				std::collections::hash_map::Entry::Vacant(v) => {
					v.insert(Some(h));
				}
				std::collections::hash_map::Entry::Occupied(mut o) => {
					if o.get().as_deref() != Some(h.as_str()) {
						o.insert(None);
					}
				}
			}
		}
	}
	// key -> [(item, chance)] in insertion order.
	type Chances = (Vec<(f64, Option<f64>)>, FxHashMap<u64, usize>);
	let mut npc_chances: FxHashMap<String, Chances> = FxHashMap::default();
	let mut object_chances: FxHashMap<String, Chances> = FxHashMap::default();
	for (item, list) in &cands {
		for s in list {
			let (table, k) = match s.ty {
				"drop" => (&mut npc_chances, kstr(&s.get("npc"))),
				"object" => (&mut object_chances, kstr(&s.get("object"))),
				_ => continue,
			};
			let m = table.entry(k).or_default();
			let ch = s.get("chance");
			let chance = if ch.is_nullish() { None } else { Some(ch.num()) };
			match m.1.get(&item.to_bits()) {
				None => {
					m.1.insert(item.to_bits(), m.0.len());
					m.0.push((*item, chance));
				}
				Some(&i) => {
					let best = &mut m.0[i];
					if let Some(c) = chance {
						if best.1.is_none_or(|b| c > b) {
							best.1 = Some(c);
						}
					}
				}
			}
		}
	}
	let loot_of = |rec: &V, holder: &str, chances: &Chances, listed: &[f64], cut: &Obj| {
		let mut ids: Vec<f64> = Vec::new();
		for id in listed.iter().chain(chances.0.iter().map(|(id, _)| id)) {
			if items.has(&key(*id)) && !ids.contains(id) {
				ids.push(*id);
			}
		}
		let own = |id: f64| -> f64 {
			if holder_of.get(&id.to_bits()).and_then(|h| h.as_deref()) == Some(holder) {
				0.0
			} else {
				1.0
			}
		};
		let ch = |id: f64| chances.1.get(&id.to_bits()).and_then(|&i| chances.0[i].1).unwrap_or(-1.0);
		let q = |id: f64| or_m1(&items.get(&key(id)).get("quality"));
		ids.sort_by(|&a, &b| {
			let d = own(a) - own(b);
			let d = if d != 0.0 { d } else { ch(b) - ch(a) };
			let d = if d != 0.0 { d } else { q(b) - q(a) };
			ord(if d != 0.0 { d } else { a - b })
		});
		rec.set("loot", nums(&ids[..ids.len().min(LOOT_CAP)]));
		if ids.len() > LOOT_CAP {
			cut.set(&kstr(&rec.get("id")), nums(&ids[LOOT_CAP..]));
		}
	};
	let none: Chances = Default::default();
	for (id, n) in npcs.entries() {
		if n.get("rare").truthy() {
			let listed = rare_loot.iter().find(|x| *x.0 == *id).map(|x| x.1.as_slice()).unwrap_or(&[]);
			loot_of(&n, &format!("n{id}"), npc_chances.get(&*id).unwrap_or(&none), listed, &cut_rare);
		} else {
			n.set("loot", V::arr());
		}
	}
	for (id, o) in objects.entries() {
		if o.get("treasure").truthy() {
			let listed = treasure_loot.iter().find(|x| *x.0 == *id).map(|x| x.1.as_slice()).unwrap_or(&[]);
			loot_of(&o, &format!("o{id}"), object_chances.get(&*id).unwrap_or(&none), listed, &cut_treasure);
		} else {
			o.set("loot", V::arr());
		}
	}

	// ----- NPCs nobody can meet
	let mut ref_npcs: FxHashSet<u64> = FxHashSet::default();
	for it in items.values() {
		for s in it.get("sources").items() {
			if s.get("npc").truthy() {
				ref_npcs.insert(s.get("npc").num().to_bits());
			}
		}
	}
	for q in quests.values() {
		for n in q.get("start").get("npc").items() {
			ref_npcs.insert(n.num().to_bits());
		}
		for n in q.get("end").get("npc").items() {
			ref_npcs.insert(n.num().to_bits());
		}
		for o in q.get("objectives").items() {
			if matches!(o.get("type").as_str(), Some("kill" | "talk")) && o.get("id").truthy() {
				ref_npcs.insert(o.get("id").num().to_bits());
			}
		}
	}
	for i in instances.values() {
		for b in i.get("bosses").items() {
			if b.get("npc").truthy() {
				ref_npcs.insert(b.get("npc").num().to_bits());
			}
		}
	}
	for (id, n) in npcs.entries() {
		if n.get("spawns").items().is_empty() && n.get("roles").items().is_empty() && !n.get("rare").truthy() && !n.get("boss").truthy() && !ref_npcs.contains(&str_to_num(&id).to_bits()) {
			npcs.delete(&id);
		}
	}

	// ----- Era frames referenced
	let frames = Obj::new();
	let era = frames_in.get("era");
	let want = |m: &V, f: &V| {
		if f.as_str() == Some("e") {
			let e = era.get(&kstr(m));
			if e.truthy() {
				frames.set(&kstr(m), e);
			}
		}
	};
	for n in npcs.values() {
		for s in n.get("spawns").items() {
			want(&s.get("map"), &s.get("f"));
		}
	}
	for o in objects.values() {
		for s in o.get("spawns").items() {
			want(&s.get("map"), &s.get("f"));
		}
	}
	for i in instances.values() {
		let e = i.get("entrance");
		if e.truthy() {
			want(&e.get("map"), &e.get("f"));
		}
	}
	Merged { items, npcs, objects, quests, instances, zones, factions, spells, frames, professions, no_pvp, cut_drop, cut_rare, cut_treasure, warnings }
}

fn nn_or_null(v: V) -> V {
	if v.truthy() {
		v
	} else {
		V::Null
	}
}

trait OrObj {
	fn clone_or_obj(&self) -> V;
	/// `x ?? null`.
	fn clone_nullish(&self) -> V;
}

impl OrObj for V {
	fn clone_or_obj(&self) -> V {
		if self.truthy() {
			self.clone()
		} else {
			V::obj()
		}
	}
	fn clone_nullish(&self) -> V {
		if self.is_nullish() {
			V::Null
		} else {
			self.clone()
		}
	}
}

#[cfg(test)]
mod tests {
	use super::*;
	use crate::codex::client::{client_facts, Tables};
	use crate::codex::Forever;
	use crate::tables::parse_csv;
	use forge_guide::js::parse_json;

	fn inputs(quests: &str, mechanics: &str) -> Inputs {
		Inputs {
			forever: Forever {
				items: V::obj(),
				npcs: V::obj(),
				objects: V::obj(),
				quests: parse_json(quests).unwrap(),
				zones: V::obj(),
				factions: V::obj(),
				professions: V::obj(),
				trainers: V::obj(),
				map_frames: V::obj(),
				meta: V::obj(),
				instances: V::Null,
				spawnz: V::Null,
				dungeons: V::Null,
			},
			atlasloot: None,
			rarescanner: None,
			local_extras: false,
			recorded: V::obj(),
			learned: Default::default(),
			client: None,
			web: None,
			curated: Vec::new(),
			curated_gates: V::Null,
			curated_vendors: V::Null,
			entrances: Vec::new(),
			entrance_table: V::Null,
			levels_table: V::obj(),
			rep_table: V::obj(),
			attunement_table: V::Null,
			journal_quests: Vec::new(),
			store_xp: Default::default(),
			mechanics: parse_json(mechanics).unwrap(),
			mechanics_public: V::Null,
			warnings: Vec::new(),
		}
	}

	#[test]
	fn companion_pet_without_a_spell_is_a_pet() {
		let mut tables = Tables::default();
		tables.insert("Item", parse_csv("ID,ClassID,SubclassID,InventoryType\n1,15,2,0\n2,15,2,0\n3,15,2,0\n").unwrap());
		tables.insert("ItemSparse", parse_csv("ID,Display_lang\n1,Companion Pet\n3,Companion With Use Spell\n").unwrap());
		tables.insert("ItemEffect", parse_csv("ID,ParentItemID,SpellID,TriggerType\n1,3,42,0\n2,2,43,6\n").unwrap());
		let mut i = inputs("{}", "{}");
		i.client = Some(client_facts(&tables, "fixture"));
		i.forever.items = parse_json(r#"{ "2": { "name": "Companion Without Sparse Data" } }"#).unwrap();

		let items = merge_codex(&i).items;
		for id in ["1", "2", "3"] {
			let item = items.get(id);
			assert_eq!(item.get("kind").as_str(), Some("pet"), "item {id}");
			assert!(matches!(item.get("spell"), V::Null), "item {id}");
		}
	}

	#[test]
	fn companion_pet_with_a_learn_spell_keeps_it() {
		let mut tables = Tables::default();
		tables.insert("Item", parse_csv("ID,ClassID,SubclassID,InventoryType\n1,15,2,0\n").unwrap());
		tables.insert("ItemSparse", parse_csv("ID,Display_lang\n1,Companion With Learn Spell\n").unwrap());
		tables.insert("ItemEffect", parse_csv("ID,ParentItemID,SpellID,TriggerType\n1,1,44,6\n2,1,45,0\n").unwrap());
		let mut i = inputs("{}", "{}");
		i.client = Some(client_facts(&tables, "fixture"));

		let item = merge_codex(&i).items.get("1");
		assert_eq!(item.get("kind").as_str(), Some("pet"));
		assert!(item.get("spell").strict_eq(&V::Num(44.0)), "spell: {:?}", item.get("spell"));
	}

	#[test]
	fn a_kill_done_with_an_item_keeps_use_item_and_a_tame_or_a_plain_kill_does_not() {
		let quests = r#"{
			"88001": { "id": 88001, "title": "Stab", "objectives": [{ "type": "kill", "id": 6498, "count": 1, "text": "Devilsaur" }] },
			"88002": { "id": 88002, "title": "Plain", "objectives": [{ "type": "kill", "id": 1, "count": 1 }] },
			"88003": { "id": 88003, "title": "Tame", "objectiveText": "Use the Taming Rod to tame a bear", "objectives": [{ "type": "kill", "id": 1, "count": 1 }] },
			"88004": { "id": 88004, "title": "Named only", "objectives": [{ "type": "kill", "id": 2, "count": 1 }] }
		}"#;
		let mechanics = r#"{ "quests": {
			"88001": { "kinds": [{ "kind": "use-item-on-mob", "confidence": "high" }], "params": [{ "kind": "use-item-on-mob", "item": 22432, "npcs": [6498] }] },
			"88002": { "kinds": [{ "kind": "use-item-on-mob", "confidence": "high" }], "params": [{ "kind": "use-item-on-mob", "item": 9, "npcs": [99] }] },
			"88003": { "kinds": [{ "kind": "use-item-on-mob", "confidence": "high" }], "params": [{ "kind": "use-item-on-mob", "item": 9, "npcs": [1] }] },
			"88004": { "kinds": [{ "kind": "use-item-on-mob", "confidence": "high" }], "params": [] }
		} }"#;
		let codex = merge_codex(&inputs(quests, mechanics));
		let obj = |id: &str| codex.quests.get(id).get("objectives").at(0);
		assert_eq!(obj("88001").get("useItem").num(), 22432.0);
		assert!(obj("88001").get("tame").is_nullish());
		assert!(obj("88002").get("useItem").is_nullish(), "the item is for a different npc");
		assert!(obj("88003").get("tame").truthy());
		assert!(obj("88003").get("useItem").is_nullish(), "a tame stays a tame");
		assert!(obj("88004").get("useItem").is_nullish(), "the kind names no item");
	}

	// #4833 (DANZR): Mana Mania's Lookup page said "Kill Nascent Pylon Protector", so a player patrolled the zone for
	// it, but the Protector only comes out of an Unstable Mana Rift once the Depleted Crystal Heart is thrown in. The
	// shipped public mechanics make the kill a summon by that item (high, and a public-only high kind drives in the
	// build: `apply_public_mechanics`), which Lookup words as the item's use first, then the kill, and give the quest
	// its how-it's-done line.
	#[test]
	fn mana_mania_s_protector_is_called_up_by_the_crystal_heart_from_the_shipped_public_mechanics_4833() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "99258": { "id": 99258, "title": "Mana Mania", "objectives": [{ "type": "kill", "id": 276401, "count": 1, "text": "Nascent Pylon Protector" }] } }"#;
		let shipped = parse_json(public).unwrap();
		let entry = shipped.get("quests").get("99258");
		let kinds = entry.get("kinds").items();
		assert_eq!(kinds.len(), 1);
		assert_eq!((kinds[0].get("kind").as_str(), kinds[0].get("confidence").as_str()), (Some("summon-by-item"), Some("high")));
		let mechanics = format!(
			r#"{{ "quests": {{ "99258": {{ "kinds": [{{ "kind": "summon-by-item", "confidence": "high", "drives": true }}], "params": {} }} }} }}"#,
			forge_guide::js::stringify(&entry.get("params"), None)
		);
		let mut i = inputs(quests, &mechanics);
		i.mechanics_public = shipped;
		let codex = merge_codex(&i);
		let q = codex.quests.get("99258");
		let o = q.get("objectives").at(0);
		assert_eq!(o.get("summonItem").num(), 286648.0, "the heart calls the Protector up");
		assert!(o.get("useItem").is_nullish(), "the kill is not a use of the item on the Protector");
		assert!(q.get("how").as_str().is_some_and(|h| h.contains("Unstable Mana Rift")), "the how-it's-done line names the rift");
	}

	// #4346 (Aireil), #4896: The Key to Scholomance's and Scholomance's pick-up guides said "Kill Andorhal Tower
	// One" for All Along the Watchtowers, though each tower is marked with the Beacon Torch; Are We There, Yeti?'s
	// three are scared with Umi's Mechanical Yeti. The shipped public mechanics make each of those kills a use of
	// the item, which Lookup's steps word as a use.
	#[test]
	fn the_andorhal_towers_and_umi_s_friends_are_a_use_of_the_item_from_the_shipped_public_mechanics_4346() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let towers = r#"[{ "type": "kill", "id": 10902, "count": 1 }, { "type": "kill", "id": 10903, "count": 1 },
			{ "type": "kill", "id": 10904, "count": 1 }, { "type": "kill", "id": 10905, "count": 1 }]"#;
		let quests = format!(
			r#"{{ "5097": {{ "id": 5097, "title": "All Along the Watchtowers", "objectives": {towers} }},
			"5098": {{ "id": 5098, "title": "All Along the Watchtowers", "objectives": {towers} }},
			"5163": {{ "id": 5163, "title": "Are We There, Yeti?", "objectives": [{{ "type": "kill", "id": 10978, "count": 1 }},
				{{ "type": "kill", "id": 7583, "count": 1 }}, {{ "type": "kill", "id": 10977, "count": 1 }}] }} }}"#
		);
		let mut i = inputs(&quests, public);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		for (q, item, n) in [("5097", 12815.0, 4), ("5098", 12815.0, 4), ("5163", 12928.0, 3)] {
			let o = codex.quests.get(q).get("objectives");
			for k in 0..n {
				assert_eq!(o.at(k).get("useItem").num(), item, "quest {q} objective {}", k + 1);
			}
		}
	}

	// #2929 #2942: an NPC on a player faction's side is never a rare in the Codex, whatever made it one (a
	// rare rank, the source's rare role); a hostile rare stays one.
	#[test]
	fn an_npc_on_a_player_faction_s_side_is_no_rare_2929_2942() {
		let mut inp = inputs("{}", "{}");
		inp.forever.npcs = parse_json(
			r#"{
			"4949": { "id": 4949, "name": "Thrall", "faction": "H", "rank": 3, "roles": ["rare"], "spawns": {} },
			"5797": { "id": 5797, "name": "Aean Swiftriver", "faction": "A", "rank": 4, "spawns": {} },
			"266901": { "id": 266901, "name": "Pexmit", "faction": "AH", "rank": 2, "roles": ["rare", "vendor"], "spawns": {} },
			"61": { "id": 61, "name": "Thuros Lightfingers", "rank": 4, "roles": ["rare"], "spawns": {} }
		}"#,
		)
		.unwrap();
		let codex = merge_codex(&inp);
		let rare = |id: &str| (codex.npcs.get(id).get("rare").truthy(), codex.npcs.get(id).get("roles").items().iter().any(|r| r.as_str() == Some("rare")));
		assert_eq!(rare("4949"), (false, false), "a faction leader");
		assert_eq!(rare("5797"), (false, false), "a rare-ranked NPC of the Alliance");
		assert_eq!(rare("266901"), (false, false), "an NPC both sides deal with");
		assert!(codex.npcs.get("266901").get("roles").items().iter().any(|r| r.as_str() == Some("vendor")), "its other roles stay");
		assert_eq!(rare("61"), (true, true), "a hostile rare stays a rare");
	}

	// #4388: an NPC on a player faction's side whose rank is a rare's (Pexmit, rank 4; a rare elite, rank 2) is a rare
	// spawn: no rare to hunt, but at one of its spots at a time and often not up, which Nearby reads (#3432). A faction
	// leader named rare by a source's list (rank 3) is none; a hostile rare is a rare, not this. (Each has a role: the
	// Codex keeps no spawnless NPC without one.)
	#[test]
	fn an_npc_on_a_player_faction_s_side_with_a_rare_s_rank_is_a_rare_spawn_4388() {
		let mut inp = inputs("{}", "{}");
		inp.forever.npcs = parse_json(
			r#"{
			"4949": { "id": 4949, "name": "Thrall", "faction": "H", "rank": 3, "roles": ["rare", "vendor"], "spawns": {} },
			"88010": { "id": 88010, "name": "Rare Elite Merchant", "faction": "A", "rank": 2, "roles": ["vendor"], "spawns": {} },
			"266901": { "id": 266901, "name": "Pexmit", "faction": "AH", "rank": 4, "roles": ["rare", "vendor"], "spawns": {} },
			"61": { "id": 61, "name": "Thuros Lightfingers", "rank": 4, "roles": ["rare"], "spawns": {} },
			"68": { "id": 68, "name": "Stormwind City Guard", "faction": "A", "rank": 1, "roles": ["vendor"], "spawns": {} }
		}"#,
		)
		.unwrap();
		let codex = merge_codex(&inp);
		for id in ["4949", "88010", "266901", "61", "68"] {
			assert!(codex.npcs.get(id).truthy(), "{id} in the Codex");
		}
		let spawn = |id: &str| codex.npcs.get(id).get("rareSpawn").truthy();
		assert!(spawn("266901") && spawn("88010"), "rank 4 and rank 2 on a player faction's side");
		assert!(!codex.npcs.get("266901").get("rare").truthy(), "still no rare (#2929)");
		assert!(!spawn("4949"), "a faction leader a rare list names");
		assert!(!spawn("61") && codex.npcs.get("61").get("rare").truthy(), "a hostile rare is a rare");
		assert!(!spawn("68"), "an elite guard");
	}

	// #2326: Screecher Spirits' target rises only from Yeh'kinya's Bramble (a summon-by-item the mechanics drive,
	// with its params' item and NPC): the kill objective keeps summonItem, and summonOn the creatures the params
	// say the item is used on (#2578: the Vale Screechers); a kind that does not drive, or params for another NPC,
	// leave it as it was.
	#[test]
	fn a_kill_of_a_target_an_item_calls_up_keeps_summon_item_and_what_it_is_used_on_2326_2578() {
		let quests = r#"{
			"3520": { "id": 3520, "title": "Screecher Spirits", "objectives": [{ "type": "kill", "id": 8612, "count": 3, "text": "Screecher Spirit" }] },
			"88005": { "id": 88005, "title": "Not driven", "objectives": [{ "type": "kill", "id": 8612, "count": 1 }] },
			"88006": { "id": 88006, "title": "Other NPC", "objectives": [{ "type": "kill", "id": 1, "count": 1 }] }
		}"#;
		let mechanics = r#"{ "quests": {
			"3520": { "kinds": [{ "kind": "summon-by-item", "confidence": "high", "drives": true }], "params": [{ "kind": "summon-by-item", "item": 10699, "npc": 8612, "on": [5307, 5308] }] },
			"88005": { "kinds": [{ "kind": "summon-by-item", "confidence": "medium", "drives": false }], "params": [{ "kind": "summon-by-item", "item": 10699, "npc": 8612 }] },
			"88006": { "kinds": [{ "kind": "summon-by-item", "confidence": "high", "drives": true }], "params": [{ "kind": "summon-by-item", "item": 10699, "npc": 8612 }] }
		} }"#;
		let codex = merge_codex(&inputs(quests, mechanics));
		let obj = |id: &str| codex.quests.get(id).get("objectives").at(0);
		assert_eq!(obj("3520").get("summonItem").num(), 10699.0);
		assert_eq!(obj("3520").get("summonOn").items().iter().map(V::num).collect::<Vec<_>>(), vec![5307.0, 5308.0], "#2578: the screechers it is used on");
		assert!(obj("88005").get("summonOn").is_nullish() && obj("88006").get("summonOn").is_nullish());
		assert!(obj("88005").get("summonItem").is_nullish(), "a kind that does not drive");
		assert!(obj("88006").get("summonItem").is_nullish(), "the item calls up another NPC");
	}

	// #4148: The God Hakkar's Filled Egg of Hakkar has no source; the server's spell fills the Egg with the Essence
	// of Hakkar, which the quest needs (its requiredItems) and which drops inside the Sunken Temple. The item
	// objective keeps madeFrom: the reagents the quest needs, not the Egg it hands over; a deck made of cards no quest
	// needs, or a params entry for another item, gets none.
	#[test]
	fn an_item_objective_made_from_an_item_the_quest_needs_keeps_made_from_4148_the_god_hakkar() {
		let quests = r#"{
			"3528": { "id": 3528, "title": "The God Hakkar", "requiredItems": [10663], "objectives": [{ "type": "item", "id": 10662, "count": 1, "text": "Filled Egg of Hakkar" }] },
			"88007": { "id": 88007, "title": "Deck", "objectives": [{ "type": "item", "id": 19228, "count": 1 }] },
			"88008": { "id": 88008, "title": "Other item", "requiredItems": [10663], "objectives": [{ "type": "item", "id": 5, "count": 1 }] }
		}"#;
		let mechanics = r#"{ "quests": {
			"3528": { "params": [{ "kind": "crafted", "item": 10662, "spell": 12735, "reagents": [[10465, 1], [10663, 1]], "drives": true }] },
			"88007": { "params": [{ "kind": "crafted", "item": 19228, "reagents": [[19227, 1], [19230, 1]], "drives": true }] },
			"88008": { "params": [{ "kind": "crafted", "item": 10662, "reagents": [[10663, 1]], "drives": true }] }
		} }"#;
		let codex = merge_codex(&inputs(quests, mechanics));
		let made = |id: &str| codex.quests.get(id).get("objectives").at(0).get("madeFrom");
		assert_eq!(made("3528").items().iter().map(V::num).collect::<Vec<_>>(), vec![10663.0], "the Essence, not the Egg");
		assert!(made("88007").is_nullish(), "cards no quest needs");
		assert!(made("88008").is_nullish(), "the params are for another item");
	}

	// #2719: Red Dye has 101 sellers in the data; the Codex kept the ten lowest ids (none in Ironforge) and Lookup
	// sent an Ironforge player to Loch Modan. Every seller is kept now.
	#[test]
	fn an_item_keeps_every_vendor_that_sells_it_2719() {
		let mut i = inputs("{}", "{}");
		let ids: Vec<u32> = (1..=14).collect();
		let npcs: Vec<String> =
			ids.iter().map(|n| format!(r#""{n}": {{ "id": {n}, "name": "Seller {n}", "roles": ["vendor"], "spawns": {{ "1455": {{ "f": "e", "pts": [[{n}, 50]] }} }} }}"#)).collect();
		i.forever.npcs = parse_json(&format!("{{ {} }}", npcs.join(", "))).unwrap();
		i.forever.zones = parse_json(r#"{ "1455": { "id": 1455, "name": "Ironforge" } }"#).unwrap();
		i.forever.items = parse_json(&format!(
			r#"{{ "2604": {{ "id": 2604, "name": "Red Dye", "vendors": [{}], "drops": {{ "npc": {{}}, "object": {{}} }} }} }}"#,
			ids.iter().map(u32::to_string).collect::<Vec<_>>().join(", ")
		))
		.unwrap();
		let codex = merge_codex(&i);
		let sold_by: Vec<f64> = codex.items.get("2604").get("sources").items().iter().filter(|s| s.get("type").as_str() == Some("vendor")).map(|s| s.get("npc").num()).collect();
		assert_eq!(sold_by.len(), 14, "every seller, not the first ten by id: {sold_by:?}");
	}

	// #2714: Powering the Pylons' pylons take mana gathered with the Mana Sieve first, which no objective says. The
	// quest's `how` is our public mechanics' facts in step order; the merged mechanics.json's (private layers'
	// text) never is.
	#[test]
	fn a_quest_keeps_how_it_is_done_from_the_public_mechanics_only_2714() {
		let quests = r#"{
			"96018": { "id": 96018, "title": "Powering the Pylons", "objectives": [{ "type": "event", "count": 1, "text": "Western pylon repaired" }] },
			"88010": { "id": 88010, "title": "Private only", "objectives": [{ "type": "event", "count": 1, "text": "Done" }] }
		}"#;
		let private = r#"{ "quests": { "88010": { "steps": [{ "n": 1, "fact": "From a page's comments." }] } } }"#;
		let mut i = inputs(quests, private);
		i.mechanics_public = parse_json(
			r#"{ "quests": { "96018": { "steps": [
			{ "n": 2, "fact": "Then use Repair and Recharge Pylon at each pylon." },
			{ "n": 1, "fact": "Gather mana with the Mana Sieve first." }
		] } } }"#,
		)
		.unwrap();
		let codex = merge_codex(&i);
		assert_eq!(codex.quests.get("96018").get("how").as_str(), Some("Gather mana with the Mana Sieve first. Then use Repair and Recharge Pylon at each pylon."));
		assert!(codex.quests.get("88010").get("how").is_nullish(), "private text never ships");
	}

	// #4898: Rabine Saturna offers A Reliquary of Purity only after a visit inside Dire Maul, a fact about the accept. It
	// is the quest's `howAccept`, not part of its `how`, which the step before its objectives would show in the wrong place.
	#[test]
	fn the_facts_about_taking_a_quest_are_its_how_accept_not_its_how_4898() {
		let quests = r#"{
			"5527": { "id": 5527, "title": "A Reliquary of Purity", "objectives": [{ "type": "event", "count": 1, "text": "Done" }] }
		}"#;
		let mut i = inputs(quests, r#"{ "quests": {} }"#);
		i.mechanics_public = parse_json(
			r#"{ "quests": { "5527": { "steps": [
			{ "n": 2, "action": "use-item", "fact": "Use the relic at the altar." },
			{ "n": 1, "action": "accept", "fact": "Offered only after a visit inside the dungeon." }
		] } } }"#,
		)
		.unwrap();
		let codex = merge_codex(&i);
		let q = codex.quests.get("5527");
		assert_eq!(q.get("howAccept").as_str(), Some("Offered only after a visit inside the dungeon."));
		assert_eq!(q.get("how").as_str(), Some("Use the relic at the altar."));
	}

	// Mother's Milk (4866): its line ticks at Ragged John only while Mother Smolderweb's poison is still on the player,
	// so after the run the hand-in guide goes there first. A `timed` kind in the public mechanics marks it; one only
	// the private layers have does not ship.
	#[test]
	fn a_quest_done_before_something_wears_off_is_timed_from_the_public_mechanics_only() {
		let quests = r#"{
			"4866": { "id": 4866, "title": "Mother's Milk", "objectives": [{ "type": "event", "count": 1, "text": "Milked" }] },
			"88010": { "id": 88010, "title": "Private only", "objectives": [{ "type": "event", "count": 1, "text": "Done" }] }
		}"#;
		let private = r#"{ "quests": { "88010": { "kinds": [{ "kind": "timed", "confidence": "high" }] } } }"#;
		let mut i = inputs(quests, private);
		i.mechanics_public = parse_json(r#"{ "quests": { "4866": { "kinds": [{ "kind": "timed", "confidence": "medium" }] } } }"#).unwrap();
		let codex = merge_codex(&i);
		assert!(codex.quests.get("4866").get("timed").truthy());
		assert!(codex.quests.get("88010").get("timed").is_nullish(), "the private layers' kinds never ship");
	}

	// #4691 (LaboredGuineaPig): the Undamaged Venom Sac (9322) leaves the bags 30 minutes after it is looted (the
	// client's ItemSparse DurationInInventory, 1800 seconds, our items' `duration`), and Lookup's Zul'Farrak pick-up step
	// for Undamaged Venom Sac (2934) said only to turn it in. Every quest whose item objective or handed-over item has a
	// duration says how long it lasts, after any public how-it's-done text; an item with none says nothing.
	#[test]
	fn a_quest_item_that_leaves_the_bags_says_how_long_it_lasts_4691() {
		let quests = r#"{ "2934": { "id": 2934, "title": "Undamaged Venom Sac", "objectives": [{ "type": "item", "id": 9322, "count": 1 }] },
			"5": { "id": 5, "title": "A Vial", "sourceItem": 50, "objectives": [{ "type": "item", "id": 51, "count": 2 }] },
			"6": { "id": 6, "title": "No Clock", "objectives": [{ "type": "item", "id": 60, "count": 1 }] } }"#;
		let mut i = inputs(quests, r#"{ "quests": {} }"#);
		i.forever.items = parse_json(
			r#"{ "9322": { "id": 9322, "name": "Undamaged Venom Sac", "duration": 1800 }, "50": { "id": 50, "name": "Glass Vial", "duration": 7200 },
			"51": { "id": 51, "name": "Ink", "duration": 60 }, "60": { "id": 60, "name": "Rock" } }"#,
		)
		.unwrap();
		let codex = merge_codex(&i);
		assert_eq!(codex.quests.get("2934").get("how").as_str(), Some("Undamaged Venom Sac leaves your bags 30 minutes after you get it."));
		assert_eq!(codex.quests.get("5").get("how").as_str(), Some("Ink leaves your bags 1 minute after you get it. Glass Vial leaves your bags 2 hours after you get it."));
		assert!(codex.quests.get("6").get("how").is_nullish(), "an item with no duration says nothing");
		// Long or uneven timers read in hours or days, never thousands of minutes (Tanaris Field Sampling's samples,
		// 7,260 seconds; Mechanical Romance's accelerant, 1,426,400 seconds; Children's Week's whistles, 48 hours).
		for (secs, want) in [(7260.0, "about 2 hours"), (1426400.0, "about 17 days"), (172800.0, "48 hours"), (259200.0, "3 days"), (5400.0, "90 minutes")] {
			assert_eq!(timer_span(secs), want, "{secs} seconds");
		}
	}

	// #5278: Rabine Saturna offers A Reliquary of Purity (5527) only after the player has been inside Dire Maul (429);
	// the shipped public mechanics say so with a `delayed-offer` param, and the Codex carries the instance.
	#[test]
	fn a_quest_offered_after_a_dungeon_visit_carries_the_instance_from_the_shipped_public_mechanics_5278() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "5527": { "id": 5527, "title": "A Reliquary of Purity", "objectives": [{ "type": "item", "id": 22201, "count": 1, "text": "Reliquary of Purity" }] } }"#;
		let mut i = inputs(quests, r#"{ "quests": {} }"#);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		assert_eq!(codex.quests.get("5527").get("enterFirst").num(), 429.0);
	}

	// #5218: Fire Plume Forged needs 2 Thorium Bars it does not give; the public mechanics' targetless `collect` step
	// names them, and the Codex carries them for Lookup's step.
	#[test]
	fn fire_plume_forged_brings_its_thorium_bars_from_the_shipped_public_mechanics_5218() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "5802": { "id": 5802, "title": "Fire Plume Forged", "objectives": [{ "type": "item", "id": 14645, "count": 1, "text": "Unfinished Skeleton Key" }] } }"#;
		let mut i = inputs(quests, r#"{ "quests": {} }"#);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		let bring = codex.quests.get("5802").get("bring").items();
		assert_eq!(bring.len(), 1);
		assert_eq!(bring[0].get("item").num(), 12359.0);
		assert_eq!(bring[0].get("count").num(), 2.0);
	}

	// The Love Potion's public mechanics have a targetless `collect` step for Gromsblood, which its objectives already
	// count (4): no `bring` for it, so the hand-in trip's "Still to do" keeps "4 Gromsblood".
	#[test]
	fn an_item_the_objectives_count_is_not_brought_as_well_the_love_potion() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "4201": { "id": 4201, "title": "The Love Potion", "objectives": [{ "type": "item", "id": 8846, "count": 4, "text": "Gromsblood" }, { "type": "item", "id": 11405, "count": 10, "text": "Giant Silver Vein" }, { "type": "item", "id": 11413, "count": 1, "text": "Nagmara's Filled Vial" }] } }"#;
		let mut i = inputs(quests, r#"{ "quests": {} }"#);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		assert!(codex.quests.get("4201").get("bring").is_undef(), "4201 brings an item its objectives count");
	}

	// #4351's sweep: Dreadsteed of Xoroth's summoning with the Black Lodestone uses up a Soul Shard that no objective
	// names; the shipped public mechanics' targetless `collect` step (n 50, after the server's own steps) gives the
	// quest that need, so Lookup's steps have the shard in the bags before the ritual.
	#[test]
	fn dreadsteed_of_xoroth_brings_a_soul_shard_from_the_shipped_public_mechanics_4351() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "7631": { "id": 7631, "title": "Dreadsteed of Xoroth", "objectives": [{ "type": "event", "count": 1, "text": "Xorothian Dreadsteed defeated" }] } }"#;
		let mut i = inputs(quests, r#"{ "quests": {} }"#);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		let bring = codex.quests.get("7631").get("bring").items();
		assert_eq!(bring.len(), 1, "{bring:?}");
		assert_eq!([bring[0].get("item").num(), bring[0].get("count").num()], [6265.0, 1.0], "one Soul Shard");
	}

	// Find the Gems (2201) is handed in at Talvash's Scrying Bowl, which Talvash's Phial of Scrying calls up wherever
	// it is used (#5239): the quest's `endItem` ships, so the hand-in guide hands it in where the player stands.
	#[test]
	fn a_quest_whose_ender_an_item_calls_up_keeps_that_item_5239() {
		let quests = r#"{
			"2201": { "id": 2201, "title": "Find the Gems", "objectives": [], "endItem": 7667 },
			"2202": { "id": 2202, "title": "Plain", "objectives": [] }
		}"#;
		let codex = merge_codex(&inputs(quests, "{}"));
		assert_eq!(codex.quests.get("2201").get("endItem").num(), 7667.0);
		assert!(codex.quests.get("2202").get("endItem").is_nullish());
	}

	// #2831 (Dorebellious): Doctor's Orderly is done by using the Makeshift Bandages on the Wounded Soldiers, which
	// the game stores as a kill credit, so Lookup's step said "Kill Wounded Soldier". The shipped public mechanics
	// (data/mechanics-public.json, merged into mechanics.json by the data build) make the kill a use of the
	// bandages and give the step its how.
	#[test]
	fn doctor_s_orderly_bandages_the_wounded_soldiers_from_the_shipped_public_mechanics_2831() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "96082": { "id": 96082, "title": "Doctor's Orderly", "objectives": [{ "type": "kill", "id": 263614, "count": 3, "text": "Wounded Soldier" }] } }"#;
		let mut i = inputs(quests, public);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		let q = codex.quests.get("96082");
		assert_eq!(q.get("objectives").at(0).get("useItem").num(), 272126.0, "the Makeshift Bandages, on the soldiers");
		assert!(q.get("how").as_str().is_some_and(|h| h.contains("Makeshift Bandages")), "{:?}", q.get("how"));
	}

	// #4270 (imp): Lookup's step for Powering the Pylons never said to gather the four Coalesced Mana Crystals each
	// pylon's repair takes. The shipped public mechanics' gather step (the Unstable Mana Rifts' crystals) and the use
	// after it (the Pile of Pylon Parts) give each pylon's event objective the item used and what it spends; the
	// Mana Sieve's item objective gets neither.
	#[test]
	fn powering_the_pylons_pylons_are_a_use_that_spends_the_gathered_crystals_from_the_shipped_public_mechanics_4270() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "96018": { "id": 96018, "title": "Powering the Pylons", "objectives": [
			{ "type": "item", "id": 255662, "count": 1, "text": "Mana Sieve" },
			{ "type": "event", "count": 1, "text": "Western pylon repaired" },
			{ "type": "event", "count": 1, "text": "Eastern pylon repaired" }
		] } }"#;
		let mut i = inputs(quests, public);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		let o = codex.quests.get("96018").get("objectives");
		for p in [1, 2] {
			assert_eq!(o.at(p).get("useItem").num(), 271882.0, "the Pile of Pylon Parts at pylon {p}");
			let r = o.at(p).get("reagent");
			assert_eq!([r.get("item").num(), r.get("count").num(), r.get("npc").num()], [255667.0, 4.0, 264149.0], "four Coalesced Mana Crystals from the rifts");
		}
		assert!(o.at(0).get("useItem").is_nullish() && o.at(0).get("reagent").is_nullish(), "the Sieve is only collected");
	}

	// #4377 (imp): Maraudon's hand-in guide showed Rot and Regret's "Woodwyrd extinguished" as a plain line, though
	// the Vial of Earth Song Water is used on Woodwyrd for it. The shipped public mechanics' use of the vial on
	// Woodwyrd makes the quest's event a use of the vial, with nothing gathered for it; the vial's item objective
	// gets none. Use-item steps on NPCs that name two items say nothing about which an event is: none; nor does one
	// on an NPC beside an untargeted use of another item (as Seal of Ascension's, 4743, are).
	#[test]
	fn rot_and_regret_woodwyrd_extinguished_is_a_use_of_the_vial_from_the_shipped_public_mechanics_4377() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "93404": { "id": 93404, "title": "Rot and Regret", "objectives": [
			{ "type": "item", "id": 258296, "count": 1, "text": "Vial of Earth Song Water" },
			{ "type": "event", "count": 1, "text": "Woodwyrd extinguished", "map": 2652, "x": 69, "y": 70.6 }
		] }, "88010": { "id": 88010, "title": "Two Draughts", "objectives": [{ "type": "event", "count": 1, "text": "Patient soothed" }] },
		"88020": { "id": 88020, "title": "Orb and Seal", "objectives": [{ "type": "event", "count": 1, "text": "Seal forged" }] } }"#;
		let mut i = inputs(quests, public);
		let mechanics = parse_json(public).unwrap();
		let two = parse_json(
			r#"{ "steps": [
			{ "n": 1, "action": "use-item", "target": { "type": "npc", "id": 88011 }, "item": 88012 },
			{ "n": 2, "action": "use-item", "target": { "type": "npc", "id": 88011 }, "item": { "id": 88013 } }
		] }"#,
		)
		.unwrap();
		mechanics.get("quests").as_obj().unwrap().set("88010", two);
		let other = parse_json(
			r#"{ "steps": [
			{ "n": 1, "action": "use-item", "item": 88021 },
			{ "n": 2, "action": "use-item", "target": { "type": "npc", "id": 88022 }, "item": 88023 }
		] }"#,
		)
		.unwrap();
		mechanics.get("quests").as_obj().unwrap().set("88020", other);
		i.mechanics_public = mechanics;
		let codex = merge_codex(&i);
		let o = codex.quests.get("93404").get("objectives");
		assert_eq!(o.at(1).get("useItem").num(), 258296.0, "the Vial of Earth Song Water on Woodwyrd");
		assert!(o.at(1).get("reagent").is_nullish(), "nothing is gathered for it");
		assert!(o.at(0).get("useItem").is_nullish(), "the vial is only collected");
		assert!(codex.quests.get("88010").get("objectives").at(0).get("useItem").is_nullish(), "two items: neither");
		assert!(codex.quests.get("88020").get("objectives").at(0).get("useItem").is_nullish(), "another item used: neither");
	}

	// #4046 (Soffish): Get the Scoop's "Plucky" Johnson is a chicken until a /beckon turns him human, and Lookup's
	// Scarlet Monastery pick-up list only said to talk to him. The shipped public mechanics give the quest its how,
	// which Lookup's step note leads with.
	#[test]
	fn get_the_scoop_says_to_beckon_plucky_from_the_shipped_public_mechanics_4046() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let quests = r#"{ "1950": { "id": 1950, "title": "Get the Scoop", "objectives": [{ "type": "talk", "id": 6626, "count": 1, "text": "\"Plucky\" Johnson" }] } }"#;
		let mut i = inputs(quests, public);
		i.mechanics_public = parse_json(public).unwrap();
		let codex = merge_codex(&i);
		assert!(codex.quests.get("1950").get("how").as_str().is_some_and(|h| h.contains("/beckon")), "{:?}", codex.quests.get("1950").get("how"));
	}

	// #4686: Magistrate Marduke (11286), who gives and takes the Ras Frostwhisper quests at Caer Darrow, is a ghost a
	// player sees only with the Spectral Essence trinket (13544) equipped, and Lookup's Stratholme pick-up list only
	// said to talk to him. The shipped public mechanics give each of his quests that line: on the accept for the three
	// he gives (howAccept, #4898), as the how for Soulbound Keepsake, which he only takes in.
	#[test]
	fn marduke_s_quests_say_to_equip_the_spectral_essence_from_the_shipped_public_mechanics_4686() {
		let public = include_str!("../../../../../data/mechanics-public.json");
		let shipped = parse_json(public).unwrap();
		for (id, title, field) in [
			(5461, "The Human, Ras Frostwhisper", "howAccept"),
			(5462, "The Dying, Ras Frostwhisper", "howAccept"),
			(5465, "Soulbound Keepsake", "how"),
			(5466, "The Lich, Ras Frostwhisper", "howAccept"),
		] {
			let step = shipped.get("quests").get(&id.to_string()).get("steps").at(0);
			assert_eq!(step.get("target").get("id").num(), 11286.0, "{title}: Magistrate Marduke");
			assert_eq!(step.get("item").num(), 13544.0, "{title}: the Spectral Essence");
			let quests = format!(r#"{{ "{id}": {{ "id": {id}, "title": "{title}", "objectives": [] }} }}"#);
			let mut i = inputs(&quests, public);
			i.mechanics_public = shipped.clone();
			let codex = merge_codex(&i);
			let line = codex.quests.get(&id.to_string()).get(field);
			assert!(line.as_str().is_some_and(|h| h.contains("Spectral Essence") && h.contains("Magistrate Marduke")), "{title}: {field} {line:?}");
		}
	}

	// #4046's check: a quest done with an emote (a step of the merged mechanics, data/forever/mechanics.json, with
	// action `emote`) has the emote in our public words too, or Lookup's steps for it never say it: the private
	// layers' text never ships. Needs the built data; skipped without it.
	#[test]
	fn every_quest_done_with_an_emote_says_it_in_the_public_mechanics_4046() {
		let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
		let Ok(text) = std::fs::read_to_string(root.join("data/forever/mechanics.json")) else {
			eprintln!("skipped: data/forever not built");
			return;
		};
		let merged = parse_json(&text).unwrap();
		let public = parse_json(include_str!("../../../../../data/mechanics-public.json")).unwrap();
		let emote = |e: &V| e.get("steps").items().iter().any(|s| s.get("action").as_str() == Some("emote"));
		let quests = merged.get("quests");
		let quests = if quests.as_obj().is_some() { quests } else { merged };
		let missing: Vec<String> = quests.entries().into_iter().filter(|(id, e)| emote(e) && !emote(&public.get("quests").get(id))).map(|(id, _)| id.to_string()).collect();
		assert!(missing.is_empty(), "quests done with an emote that data/mechanics-public.json does not explain: {missing:?}");
	}

	// A herb, an ore vein or a fishing pool is never a treasure, whatever else gave it the chest role: Copper Vein
	// (1731) and Forever's Briarthorn (657385) got it from players' loot windows the Recorder did not see as a
	// gather, and the Rares window and the world map listed them as treasures.
	#[test]
	fn a_gathering_node_is_never_a_treasure() {
		let mut inp = inputs("{}", "{}");
		inp.forever.objects = parse_json(
			r#"{
			"1731": { "id": 1731, "name": "Copper Vein", "roles": ["chest", "mine"], "spawns": {} },
			"657385": { "id": 657385, "name": "Briarthorn", "roles": ["chest", "herb"], "spawns": {} },
			"180582": { "id": 180582, "name": "Oily Blackmouth School", "roles": ["chest", "fishing"], "spawns": {} },
			"2843": { "id": 2843, "name": "Battered Chest", "roles": ["chest"], "spawns": {} }
		}"#,
		)
		.unwrap();
		let codex = merge_codex(&inp);
		let treasure = |id: &str| codex.objects.get(id).get("treasure").truthy();
		assert_eq!((treasure("1731"), treasure("657385"), treasure("180582")), (false, false, false));
		assert!(treasure("2843"), "a chest stays a treasure");
	}

	#[test]
	fn words_and_standings() {
		assert!(has_word("warrior trainer", "warrior"));
		assert!(!has_word("warriors", "warrior"));
		assert!(has_word("use the taming rod to tame a beast", "taming rod to tame"));
		assert_eq!(standing_of(3000.0), 5.0);
		assert_eq!(standing_of(-100.0), 3.0);
	}

	// QuestieDB 1.1.5 lists object 7983211, which has no name, as a source of Flintfire's Shipment: it stays a source
	// and gets a page with a fallback name, so Lookup can pin it.
	#[test]
	fn a_nameless_object_source_reads_a_fallback_name() {
		let mut i = inputs("{}", "{}");
		i.forever.items = parse_json(r#"{ "280413": { "id": 280413, "name": "Flintfire's Shipment", "drops": { "npc": {}, "object": { "672508": 100, "7983211": null } }, "vendors": [] } }"#).unwrap();
		i.forever.objects = parse_json(r#"{ "672508": { "id": 672508, "name": "Flintfire's Shipment", "spawns": {} }, "7983211": { "id": 7983211, "name": null, "spawns": {} } }"#).unwrap();
		let codex = merge_codex(&i);
		let objects: Vec<f64> = codex.items.get("280413").get("sources").items().iter().map(|s| s.get("object").num()).collect();
		assert_eq!(objects, vec![672508.0, 7983211.0]);
		assert_eq!(codex.objects.get("7983211").get("name").as_str(), Some("Unnamed object"));
		assert!(codex.warnings.iter().any(|w| w.contains("object 7983211") && w.contains("no name")), "{:?}", codex.warnings);
	}

	// #4492: a prerequisite no NPC gives (Somber News starts inside Alcaz Island's prison, from no known giver) stays in
	// the Codex's pre, so FollowUps(Somber News) holds Shaw Needs To Know and the hand-in guide offers it. One an
	// object or an item starts stays too, as before; one exclusive with the quest, a breadcrumb and the quest itself
	// still never block.
	#[test]
	fn a_prerequisite_with_no_known_starter_stays_in_the_codex_pre_4492() {
		let quests = r#"{
			"95263": { "id": 95263, "title": "Somber News", "start": { "npc": [], "object": [], "item": [] }, "end": { "npc": [100], "object": [] }, "objectives": [] },
			"95264": { "id": 95264, "title": "Shaw Needs To Know", "start": { "npc": [100], "object": [], "item": [] }, "end": { "npc": [332], "object": [] }, "pre": [95263], "preAny": [95263], "objectives": [] },
			"95265": { "id": 95265, "title": "From A Crate", "start": { "npc": [], "object": [7], "item": [] }, "end": { "npc": [100], "object": [] }, "objectives": [] },
			"95266": { "id": 95266, "title": "After The Crate", "start": { "npc": [100], "object": [], "item": [] }, "end": { "npc": [100], "object": [] }, "pre": [95265], "preAny": [95265], "objectives": [] },
			"95267": { "id": 95267, "title": "A Rival Of The Quest", "start": { "npc": [], "object": [], "item": [] }, "end": { "npc": [100], "object": [] }, "excl": [95268], "objectives": [] },
			"95268": { "id": 95268, "title": "Rival Taken", "start": { "npc": [100], "object": [], "item": [] }, "end": { "npc": [100], "object": [] }, "pre": [95267], "preAny": [95267], "objectives": [] },
			"95269": { "id": 95269, "title": "A Starterless Parent", "start": { "npc": [], "object": [], "item": [] }, "end": { "npc": [100], "object": [] }, "objectives": [] },
			"95270": { "id": 95270, "title": "Its Child", "start": { "npc": [100], "object": [], "item": [] }, "end": { "npc": [100], "object": [] }, "parent": 95269, "objectives": [] }
		}"#;
		let codex = merge_codex(&inputs(quests, "{}"));
		let ids = |id: &str, field: &str| -> Vec<f64> { codex.quests.get(id).get(field).items().iter().map(|n| n.num()).collect() };
		assert_eq!(ids("95264", "preAny"), vec![95263.0], "Shaw Needs To Know follows Somber News");
		assert_eq!(ids("95266", "preAny"), vec![95265.0], "a prerequisite an object starts stays");
		assert!(ids("95268", "preAny").is_empty(), "a prerequisite exclusive with the quest never blocks");
		assert_eq!(codex.quests.get("95270").get("parent").num(), 95269.0, "a parent nobody gives stays the quest that must be in the log");
	}
}
