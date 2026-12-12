//! Port of tools/lib/pack/format.js.
//!
//! The guide pack contract shared by the compiler, lint and the pack commands.

use crate::emit::header;
use crate::js::V;

// The pack format the compiler writes, and the first Polestar version that
// reads each format (written into the TOC as X-Polestar-Needs). Format 2
// adds `group` (docs/PACK_FORMAT.md, "Format 2"); format 4 adds a step's
// `when`, `label` and `along`, a level goal's `frac` and a `next` option's
// `when` (`nextWhen`); format 5 adds the `money`, `task`, `enter`, `cast`, `abandon`, `destroy` and `die` goals, the
// `money`, `dungeon`, `upgrade`, `done`, `skill`, `cooldown`, `group` and `knows` when predicates and a step's `skipto`;
// format 10 adds the `taxi` when predicate, the `auction` goal and a collect's `gather`; a pack is written in the
// first format its guides need (format_for): a pack without any stays readable by Polestar 0.2.5.
pub const FORMAT: u32 = 3;
pub const WHEN_FORMAT: u32 = 4;
pub const MONEY_TASK_FORMAT: u32 = 5;
/// Format 6 (read, no longer written): a guide's baked legs inline (`legs`). Format 7: baked legs
/// in the race parts' Legs.lua (Polestar.RegisterLegs; legs.json, forge guide bake).
pub const LEGS_FORMAT: u32 = 7;
/// Format 8: Polestar's own pack written for memory (project.rs build_pack_files): a goal's spawn
/// spots as one string (`spotsPacked`) and the guides of each faction in a part of their own.
pub const PACKED_FORMAT: u32 = 8;
/// Format 9: the `wait` goal (a countdown in the step). An older Polestar refuses the pack as too new
/// instead of refusing each guide with "unknown verb".
pub const WAIT_FORMAT: u32 = 9;
/// Format 10, read by Polestar 0.4.0: the `taxi` when predicate (a flight path the character knows), and the
/// `auction` goal and a collect's `gather` (a profession guide's materials, gathered or bought: Core/Materials.lua).
/// An older Polestar refuses the pack as too new instead of refusing each guide with "bad when" or "unknown verb".
pub const TAXI_FORMAT: u32 = 10;
pub const MATERIALS_FORMAT: u32 = 10;
/// Format 11, read by Polestar 0.4.1: a goal's `either` (one of a set in its step). An older Polestar would wait
/// for every goal of the set, so a pack that uses it is written in a format of its own.
pub const EITHER_FORMAT: u32 = 11;
/// Format 11 also: the `buff` goal, a `rep` goal's `points` and the `rep` and `buff` when predicates. An older
/// Polestar refuses the pack as too new instead of refusing each guide with "unknown verb" or "bad when", or
/// counting a `rep` goal done at the start of its standing.
pub const BUFF_REP_FORMAT: u32 = 11;
/// Format 11 also: the `deposit` and `equip` goals and the `equipped` and `indoors` when predicates. An older
/// Polestar refuses the pack as too new instead of refusing each guide with "unknown verb" or "bad when".
pub const DEPOSIT_EQUIP_FORMAT: u32 = 11;
/// Format 11 also: an objective goal's `upto` (part of the objective's count). An older Polestar would hold the
/// step until the whole objective is done.
pub const UPTO_FORMAT: u32 = 11;
/// Format 12, read by Polestar 0.4.4: a `goto` goal with `candidates` (`goto … nearest`: a profession guide's "Go to
/// an anvil"). An older Polestar would wait at a goto with no place of its own.
pub const GOTO_NEAREST_FORMAT: u32 = 12;
/// Format 12 also: the `spec` goal and when predicate (a profession specialisation the player picks). An older
/// Polestar refuses the pack as too new instead of refusing each guide with "unknown verb" or "bad when".
pub const SPEC_FORMAT: u32 = 12;
/// Format 13, read by Polestar 0.4.5: the `way` goal and when predicate (a guide's choice of ways the player
/// picks). An older Polestar refuses the pack as too new instead of refusing each guide with "unknown verb" or "bad
/// when".
pub const WAY_FORMAT: u32 = 13;
/// Format 14, read by Polestar 0.5.0: the `party` when predicate (the character is in a party, of a size or more). An
/// older Polestar refuses the pack as too new instead of refusing each guide with "bad when".
pub const PARTY_FORMAT: u32 = 14;

/// NEEDS[format]: the first Polestar version that reads it (`undefined` -> None).
pub fn needs(format: u32) -> Option<&'static str> {
	Some(match format {
		1 => "0.1.0",
		2 => "0.2.4",
		3 => "0.2.5",
		4 => "0.2.6",
		5..=9 => "0.3.0",
		10 => "0.4.0",
		11 => "0.4.1",
		12 => "0.4.4",
		13 => "0.4.5",
		14 => "0.5.0",
		_ => return None,
	})
}

/// A step with `label` or `along` (an older Polestar would stop at an along step).
fn uses_along(s: &V) -> bool {
	!s.get("label").is_undef() || !s.get("along").is_undef()
}

/// A `level` goal with `frac` (a point inside the level) needs format 4:
/// an older Polestar would count it done at the start of the level.
fn uses_level_frac(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("level") && goal.get("frac").truthy()))
}

// The `money`, `task`, `enter`, `cast`, `abandon`, `destroy` and `die` goals, the `money`, `dungeon`, `upgrade`, `done`,
// `skill`, `cooldown`, `group` and `knows` when predicates (on a step or a `next` option) and a
// step's `skipto` need format 5: a 0.2.6 client would accept a format-4 pack
// but refuse these with "unknown verb" or "bad when" rather than "needs
// Polestar 0.3.0", and would never take a `skipto` jump.
const MONEY_TASK_VERBS: [&str; 7] = ["money", "task", "enter", "cast", "abandon", "destroy", "die"];
const FORMAT5_WHEN: [&str; 8] = ["money", "dungeon", "upgrade", "done", "skill", "cooldown", "group", "knows"];

fn in_set(set: &[&str], v: &V) -> bool {
	v.as_str().is_some_and(|s| set.contains(&s))
}

fn needs5(list: &V) -> bool {
	list.items().iter().any(|p| in_set(&FORMAT5_WHEN, &p.get("k")))
}

fn uses_money_task(g: &V) -> bool {
	g.get("steps")
		.items()
		.iter()
		.any(|s| s.get("goals").items().iter().any(|goal| in_set(&MONEY_TASK_VERBS, &goal.get("t"))) || needs5(&s.get("when")) || s.get("skipto").as_arr().is_some_and(|a| !a.is_empty()))
		|| g.get("nextWhen").values().iter().any(needs5)
}

/// A `wait` goal needs format 9 (WAIT_FORMAT).
fn uses_wait(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("wait")))
}

/// A `taxi` predicate, on a step, a `skipto` or a `next` option, needs format 10 (TAXI_FORMAT).
fn uses_taxi(g: &V) -> bool {
	let taxi = |p: &V| p.get("k").as_str() == Some("taxi");
	g.get("steps").items().iter().any(|s| s.get("when").items().iter().any(taxi) || s.get("skipto").items().iter().any(|k| taxi(&k.get("when"))))
		|| g.get("nextWhen").values().iter().any(|list| list.items().iter().any(taxi))
}

/// An `auction` goal or a `gather` collect needs format 10 too (MATERIALS_FORMAT).
fn uses_materials(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("auction") || goal.get("gather").truthy()))
}

/// A goal marked `either` needs format 11 (EITHER_FORMAT).
fn uses_either(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| s.get("goals").items().iter().any(|goal| goal.get("either").truthy()))
}

// A `buff` goal, a `rep` goal with points, or a `rep` or `buff` predicate (on a step, a `skipto` or a `next`
// option) needs format 11 (BUFF_REP_FORMAT).
const FORMAT11_WHEN: [&str; 2] = ["rep", "buff"];

fn needs11(list: &V) -> bool {
	list.items().iter().any(|p| in_set(&FORMAT11_WHEN, &p.get("k")))
}

fn uses_buff_rep(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| {
		s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("buff") || (goal.get("t").as_str() == Some("rep") && goal.get("points").truthy()))
			|| needs11(&s.get("when"))
			|| s.get("skipto").items().iter().any(|k| in_set(&FORMAT11_WHEN, &k.get("when").get("k")))
	}) || g.get("nextWhen").values().iter().any(needs11)
}

// A `deposit` or `equip` goal, or an `equipped` or `indoors` predicate (on a step, a `skipto` or a `next`
// option) needs format 11 (DEPOSIT_EQUIP_FORMAT).
const DEPOSIT_EQUIP_VERBS: [&str; 2] = ["deposit", "equip"];
const DEPOSIT_EQUIP_WHEN: [&str; 2] = ["equipped", "indoors"];

fn needs_worn(list: &V) -> bool {
	list.items().iter().any(|p| in_set(&DEPOSIT_EQUIP_WHEN, &p.get("k")))
}

fn uses_deposit_equip(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| {
		s.get("goals").items().iter().any(|goal| in_set(&DEPOSIT_EQUIP_VERBS, &goal.get("t")))
			|| needs_worn(&s.get("when"))
			|| s.get("skipto").items().iter().any(|k| in_set(&DEPOSIT_EQUIP_WHEN, &k.get("when").get("k")))
	}) || g.get("nextWhen").values().iter().any(needs_worn)
}

/// A goal with `upto` needs format 11 (UPTO_FORMAT).
fn uses_upto(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| s.get("goals").items().iter().any(|goal| !goal.get("upto").is_undef()))
}

/// A `goto` goal with candidates needs format 12 (GOTO_NEAREST_FORMAT).
fn uses_goto_nearest(g: &V) -> bool {
	g.get("steps").items().iter().any(|s| s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("goto") && goal.get("candidates").is_arr()))
}

/// A `spec` goal, or a `spec` predicate on a step, a `skipto` or a `next` option, needs format 12 (SPEC_FORMAT).
fn uses_spec(g: &V) -> bool {
	let spec = |p: &V| p.get("k").as_str() == Some("spec");
	g.get("steps").items().iter().any(|s| {
		s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("spec")) || s.get("when").items().iter().any(spec) || s.get("skipto").items().iter().any(|k| spec(&k.get("when")))
	}) || g.get("nextWhen").values().iter().any(|list| list.items().iter().any(spec))
}

/// A `way` goal, or a `way` predicate on a step or a `skipto`, needs format 13 (WAY_FORMAT).
fn uses_way(g: &V) -> bool {
	let way = |p: &V| p.get("k").as_str() == Some("way");
	g.get("steps").items().iter().any(|s| {
		s.get("goals").items().iter().any(|goal| goal.get("t").as_str() == Some("way")) || s.get("when").items().iter().any(way) || s.get("skipto").items().iter().any(|k| way(&k.get("when")))
	})
}

/// A `party` predicate on a step, a `skipto` or a `next` option needs format 14 (PARTY_FORMAT).
fn uses_party(g: &V) -> bool {
	let party = |p: &V| p.get("k").as_str() == Some("party");
	g.get("steps").items().iter().any(|s| s.get("when").items().iter().any(party) || s.get("skipto").items().iter().any(|k| party(&k.get("when"))))
		|| g.get("nextWhen").values().iter().any(|list| list.items().iter().any(party))
}

fn has_keys(v: &V) -> bool {
	v.truthy() && !v.keys().is_empty()
}

/// The format a pack's compiled guides need: format 14 (PARTY_FORMAT) when a guide uses a `party` predicate,
/// format 13 (WAY_FORMAT) when a guide uses a `way` goal or predicate,
/// format 12 (GOTO_NEAREST_FORMAT, SPEC_FORMAT) when a guide uses a
/// `goto … nearest` goal or a `spec` goal or predicate,
/// format 11 (EITHER_FORMAT, UPTO_FORMAT, BUFF_REP_FORMAT,
/// DEPOSIT_EQUIP_FORMAT) when a goal is one of an `either` set or has `upto`, or a guide uses a `buff`, `deposit`
/// or `equip` goal, a `rep` goal's points or a `rep`, `buff`, `equipped` or `indoors` predicate, format 10
/// (TAXI_FORMAT, MATERIALS_FORMAT) when a guide has a `taxi` predicate, an `auction` goal or a `gather` collect,
/// WAIT_FORMAT when a guide has a `wait` goal,
/// MONEY_TASK_FORMAT when a guide
/// uses money/task/enter/cast/abandon/destroy goals, a money, dungeon, upgrade, done, skill, cooldown, group or knows when predicate or a
/// `skipto`, WHEN_FORMAT when a step
/// has `when`, `label` or `along`, a level goal has `frac`, or a `next`
/// option has `when` (`nextWhen`), else FORMAT. A pack with baked legs is
/// LEGS_FORMAT (project.rs build_pack_files).
pub fn format_for(guides: &[V]) -> u32 {
	if guides.iter().any(uses_party) {
		return PARTY_FORMAT;
	}
	if guides.iter().any(uses_way) {
		return WAY_FORMAT;
	}
	if guides.iter().any(|g| uses_goto_nearest(g) || uses_spec(g)) {
		return GOTO_NEAREST_FORMAT;
	}
	if guides.iter().any(uses_either) {
		return EITHER_FORMAT;
	}
	if guides.iter().any(uses_upto) {
		return UPTO_FORMAT;
	}
	if guides.iter().any(uses_buff_rep) {
		return BUFF_REP_FORMAT;
	}
	if guides.iter().any(uses_deposit_equip) {
		return DEPOSIT_EQUIP_FORMAT;
	}
	if guides.iter().any(|g| uses_taxi(g) || uses_materials(g)) {
		return TAXI_FORMAT;
	}
	if guides.iter().any(uses_wait) {
		return WAIT_FORMAT;
	}
	if guides.iter().any(uses_money_task) {
		return MONEY_TASK_FORMAT;
	}
	let uses = guides.iter().any(|g| g.get("steps").items().iter().any(|s| s.get("when").as_arr().is_some_and(|a| !a.is_empty()) || uses_along(s)));
	if uses || guides.iter().any(uses_level_frac) {
		return WHEN_FORMAT;
	}
	let next_when = guides.iter().any(|g| has_keys(&g.get("nextWhen")));
	if next_when {
		return WHEN_FORMAT;
	}
	FORMAT
}

/// PACK_ID_RE: /^[a-z0-9][a-z0-9-]{1,31}$/
pub fn is_pack_id(s: &str) -> bool {
	let b = s.as_bytes();
	(2..=32).contains(&b.len()) && (b[0].is_ascii_lowercase() || b[0].is_ascii_digit()) && b[1..].iter().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || *c == b'-')
}

/// FOLDER_RE: /^[A-Za-z0-9_-]{1,64}$/
pub fn is_folder(s: &str) -> bool {
	(1..=64).contains(&s.len()) && s.bytes().all(|c| c.is_ascii_alphanumeric() || c == b'_' || c == b'-')
}

/// RESERVED_IDS, in its insertion order: the pack ids only Polestar's own packs may give (our guides'
/// `guides`, the ids Polestar's own prefixes and packs use, and each of Polestar's own extra packs', project.rs
/// OWN_EXTRAS), as Core/Guides.lua's Guides.RESERVED has them.
pub const RESERVED_IDS: [&str; 7] = ["guides", "forever", "lookup", "draft", "polestar", "imported", "polestar-experimental"];

/// The command that builds a pack folder, named in every file it writes.
pub const COMPILE_COMMAND: &str = "forge guide compile";

/// A folder we generated says so in its TOC (and the old layout in Pack.xml):
/// only such a folder is ever replaced by compile, install or dev.
pub const GENERATED_MARKER: &str = "Generated by `forge guide compile`";
/// The marker of folders the JS compiler built: released packs and installed folders carry it.
pub const LEGACY_GENERATED_MARKER: &str = "Generated by `node tools/polestar.js compile`";

/// Whether a TOC's (or Pack.xml's) text carries the marker, new or legacy.
pub fn is_generated(text: &str) -> bool {
	text.contains(GENERATED_MARKER) || text.contains(LEGACY_GENERATED_MARKER)
}

/// TOC_MARKER: the TOC's comment line carrying the marker.
pub fn toc_marker() -> String {
	header("guide", COMPILE_COMMAND, "pack.json and the .guide files")
}

/// What a community addon's TOC Title starts with, so the AddOns list reads it
/// as one (Core/Guides.lua drops it again for the Community guides page).
/// Community addons built before the rename carry the legacy prefix.
pub const TOC_TITLE_PREFIX: &str = "Polestar Community: ";
pub const LEGACY_TOC_TITLE_PREFIX: &str = "Polestar Pack: ";

/// Our pack `guides` owns forever/ and draft/; every other pack owns `<id>/`.
pub fn owns_guide_id(pack_id: &str, guide_id: &str) -> bool {
	if pack_id == "guides" {
		return guide_id.starts_with("forever/") || guide_id.starts_with("draft/");
	}
	guide_id.starts_with(&format!("{pack_id}/"))
}

/// "Joe's Routes" -> "PolestarPack_JoesRoutes"; a title with no letters or
/// digits falls back to the id ("joe-routes" -> "PolestarPack_JoeRoutes").
/// `None` stands for a missing value (`String(s || '')`).
pub fn default_folder(title: Option<&str>, id: Option<&str>) -> String {
	let camel = |s: Option<&str>| -> String {
		let s = s.unwrap_or("").replace(['\'', '\u{2019}'], "");
		s.split(|c: char| !c.is_ascii_alphanumeric())
			.filter(|w| !w.is_empty())
			.map(|w| {
				let mut c = w.chars();
				let first = c.next().unwrap();
				format!("{}{}", first.to_ascii_uppercase(), c.as_str())
			})
			.collect()
	};
	let mut name = camel(title);
	if name.is_empty() {
		name = camel(id);
	}
	// ASCII only, so a byte slice is the JS UTF-16 slice.
	let mut out = format!("PolestarPack_{name}");
	out.truncate(64);
	out
}

/// The line `new` writes into LICENSE for a licence it has no text for; lint
/// warns while the pack's LICENSE still holds it.
pub const LICENSE_PLACEHOLDER: &str = "replace this line with the full text of that licence";

pub fn placeholder_license(license: &str) -> String {
	format!("Licensed under {license}: {LICENSE_PLACEHOLDER}.\n")
}
