//! "Kill these as you meet them" steps (#3598, #3641 E). A step of that title that mixes kill goals with objectives
//! at places (a collect or interact not spread over mobs) tours the place objectives, nearest first, the kills done on
//! the way and named under the arrow; a kill leads only once no place objective is left. Steps of kills alone measure
//! each spawn area to its middle, so one wide area round the player does not read 0 yd from everywhere in it. Real
//! Core manifest, stub world; Elwynn here is 30 yd per map percent across.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
"#;

const HELPERS: &str = r#"
function flush() stub.advance(0.25) end
E = Polestar.Engine
w = stub.world
function at(x) w.moveTo(1429, x, 50); stub.advance(1); local wp = E.GetWaypoint(); return { wp.goalIndex, wp.x } end
function label() local wp = E.GetWaypoint(); return wp and wp.label or "" end
"#;

fn run(guides: &str, before: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: [TEST_PACK, TEST_SOURCE, guides, HELPERS, "stub.login()", script].join("\n"),
		login: false,
		..Default::default()
	})
	.remove(0)
}

// Tilman's Coldridge Valley (#3598): the Frostmane whelps spawn all over the valley, the player in the middle of
// them; Felix's Chest and his Bucket of Bolts lie at two places.
const COLDRIDGE: &str = r#"
Polestar.RegisterGuide({ id = "test/coldridge", pack = "test", title = "Dun Morogh", zone = 1429, steps = {
	{ title = "Coldridge Valley: kill these as you meet them", goals = {
		{ t = "kill", target = "Frostmane Troll Whelp", npc = 706, count = 14, quest = 182, oi = 1, map = 1429, x = 50, y = 50, spread = true,
			spots = { { x = 50, y = 50, r = 300, n = 10 } } },
		{ t = "collect", item = 16314, itemName = "Felix's Bucket of Bolts", count = 1, quest = 3361, oi = 1, map = 1429, x = 60, y = 50 },
		{ t = "collect", item = 16313, itemName = "Felix's Chest", count = 1, quest = 3361, oi = 2, map = 1429, x = 45, y = 50 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn coldridge_the_arrow_tours_felix_s_parts_nearest_first_and_names_the_whelps_then_the_whelps_lead_3598() {
	let out = run(
		COLDRIDGE,
		"w.level = 4; w.onQuest(182, { 14 }); w.onQuest(3361, { 1, 1 }); w.moveTo(1429, 50, 50)",
		r#"
			E.SetGuide("test/coldridge"); flush()
			local r = { first = at(50), note = label() }
			w.progress(3361, 2, 1); flush()
			r.second = at(50)
			w.progress(3361, 1, 1); flush()
			r.last = at(50)
			r.lastNote = label()
			emit(r)
		"#,
	);
	assert_eq!(out["first"], json!([3, 45]), "Felix's Chest, the nearer place, not the whelps round the player: {out}");
	let note = out["note"].as_str().unwrap();
	assert!(note.contains("kill Frostmane Troll Whelp as you meet them"), "the whelps named under the arrow: {note}");
	assert_eq!(out["second"], json!([2, 60]), "then the Bucket of Bolts");
	assert_eq!(out["last"][0], 1, "with Felix's parts done, the whelps lead: {out}");
	assert!(!out["lastNote"].as_str().unwrap().contains("as you meet them"), "{out}");
}

// A step of kills alone with a wide area round the player (its edge 0 yd from everywhere in it) and a small camp
// 90 yd off: measured to each area's middle, the camp is nearer (90 yd, the wide area's middle 150 yd).
const TWO_AREAS: &str = r#"
Polestar.RegisterGuide({ id = "test/two", pack = "test", title = "Two", zone = 1429, steps = {
	{ title = "Elwynn Forest: kill these as you meet them", goals = {
		{ t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 45, y = 50, spread = true,
			spots = { { x = 45, y = 50, r = 200, n = 10 } } },
		{ t = "kill", target = "Kobold Worker", npc = 257, count = 10, quest = 7, oi = 2, map = 1429, x = 53, y = 50, spread = true,
			spots = { { x = 53, y = 50, r = 10, n = 3 } } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn a_step_of_kills_alone_measures_each_spawn_area_to_its_middle_so_the_nearest_camp_wins() {
	let out = run(TWO_AREAS, "w.level = 5; w.onQuest(7, { 10, 10 }); w.moveTo(1429, 50, 50)", r#"E.SetGuide("test/two"); flush(); emit({ at = at(50), note = label() })"#);
	assert_eq!(out["at"], json!([2, 53]), "the Workers' camp 90 yd off, not the Vermin area the player stands in: {out}");
	assert!(!out["note"].as_str().unwrap().contains("as you meet them"), "kills alone: no note");
}

// Hillsbrad Fields (#3641): four kill goals over the farms, the player outside them all: the nearest area leads, as
// before (edge or middle, the same order here).
const HILLSBRAD: &str = r#"
Polestar.RegisterGuide({ id = "test/hills", pack = "test", title = "Hills", zone = 1429, steps = {
	{ title = "Hillsbrad Fields: kill these as you meet them", goals = {
		{ t = "kill", target = "Hillsbrad Farmer", npc = 2266, count = 6, quest = 527, oi = 1, map = 1429, x = 70, y = 50, spread = true, spots = { { x = 70, y = 50, r = 20, n = 4 } } },
		{ t = "kill", target = "Hillsbrad Peasant", npc = 2360, count = 6, quest = 527, oi = 2, map = 1429, x = 60, y = 50, spread = true, spots = { { x = 60, y = 50, r = 20, n = 4 } } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn hillsbrad_fields_the_nearest_farm_leads_as_before() {
	let out = run(HILLSBRAD, "w.level = 24; w.onQuest(527, { 6, 6 }); w.moveTo(1429, 50, 50)", r#"E.SetGuide("test/hills"); flush(); emit({ at = at(50) })"#);
	assert_eq!(out["at"], json!([2, 60]));
}

// Hawdyha's Jadefire Run (#4268): Xavaric drops the Flute of Xavaric, and his kill is a goal of the step too. The arrow
// leads to the flute as "Kill Xavaric for Flute of Xavaric"; the kills named under it leave Xavaric out (that kill is
// the flute's own), the satyrs stay.
const JADEFIRE: &str = r#"
Polestar.RegisterGuide({ id = "test/jadefire", pack = "test", title = "Felwood", zone = 1429, steps = {
	{ title = "Jadefire Run: kill these as you meet them", goals = {
		{ t = "kill", target = "Xavaric", npc = 10648, count = 1, quest = 4906, oi = 4, map = 1429, x = 60, y = 50 },
		{ t = "kill", target = "Jadefire Trickster", npc = 7107, count = 8, quest = 4906, oi = 3, map = 1429, x = 50, y = 50, spread = true,
			spots = { { x = 50, y = 50, r = 300, n = 10 } } },
		{ t = "collect", item = 11668, itemName = "Flute of Xavaric", count = 1, map = 1429, x = 60, y = 50,
			from = "Xavaric", fromKind = "npc", fromId = 10648, fromNpcs = { { npc = 10648, npcName = "Xavaric" } } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn the_kills_under_the_arrow_leave_out_the_mob_its_item_comes_from_4268() {
	let out = run(JADEFIRE, "w.level = 54; w.onQuest(4906, { 8, 8, 8, 1 }); w.moveTo(1429, 50, 50)", r#"E.SetGuide("test/jadefire"); flush(); emit({ at = at(50), note = label() })"#);
	assert_eq!(out["at"], json!([3, 60]), "the flute leads: {out}");
	assert_eq!(out["note"], json!("Kill Xavaric for Flute of Xavaric · kill Jadefire Trickster as you meet them"), "{out}");
}

// #5933: Thunder Axe Fortress (Desolace) mixes a unique/named drop (Sceptre of Light, 0/1 from the Seer on the
// top floor, 300 yd east) with trash kills (Burning Blade Augur, 0/4), a multi-drop collect (Infused Burning Gem,
// 0/15), and a spread 0/1 drop (Flayed Demon Skin, spread = true) right around the player. The named objective
// leads first while the trash kills are listed under the arrow; once the Sceptre drops, the trash leads.
const THUNDER_AXE: &str = r#"
Polestar.RegisterGuide({ id = "test/thunder-axe", pack = "test", title = "Desolace", zone = 1429, steps = {
	{ title = "Thunder Axe Fortress", goals = {
		{ t = "kill", target = "Burning Blade Augur", npc = 4663, count = 4, quest = 97284, oi = 1, map = 1429, x = 50, y = 50,
			spots = { { x = 50, y = 50, r = 30, n = 4 }, { x = 52, y = 50, r = 30, n = 3 }, { x = 48, y = 50, r = 30, n = 3 }, { x = 51, y = 52, r = 30, n = 3 } } },
		{ t = "collect", item = 6435, itemName = "Infused Burning Gem", count = 15, quest = 1435, oi = 1, map = 1429, x = 50, y = 50,
			spots = { { x = 50, y = 50, r = 30, n = 6 }, { x = 52, y = 50, r = 30, n = 5 }, { x = 48, y = 50, r = 30, n = 5 }, { x = 51, y = 52, r = 30, n = 4 } } },
		{ t = "collect", item = 20310, itemName = "Flayed Demon Skin", count = 1, quest = 1480, oi = 1, map = 1429, x = 50, y = 50, spread = true,
			spots = { { x = 50, y = 50, r = 30, n = 6 } } },
		{ t = "collect", item = 15750, itemName = "Sceptre of Light", count = 1, quest = 5741, oi = 1, map = 1429, x = 60, y = 50,
			from = "Burning Blade Seer", fromKind = "npc", fromId = 13019, fromNpcs = { { npc = 13019, npcName = "Burning Blade Seer" } } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn thunder_axe_fortress_named_objective_leads_before_trash_and_lists_kills_under_arrow_5933() {
	let out = run(
		THUNDER_AXE,
		"w.level = 32; w.onQuest(97284, { 4 }); w.onQuest(1435, { 15 }); w.onQuest(1480, { 1 }); w.onQuest(5741, { 1 }); w.moveTo(1429, 50, 50)",
		r#"
			E.SetGuide("test/thunder-axe"); flush()
			local r = { first = at(50), note = label() }
			w.progress(5741, 1, 1); flush()
			r.after = at(50)
			r.afterNote = label()
			emit(r)
		"#,
	);
	assert_eq!(out["first"], json!([4, 60]), "Sceptre of Light leads before nearby trash: {out}");
	let note = out["note"].as_str().unwrap();
	assert!(note.contains("kill Burning Blade Augur as you meet them"), "trash kill named under the arrow: {note}");
	assert!(!note.contains("Infused Burning Gem") && !note.contains("Flayed Demon Skin"), "collect goals are not listed as kills: {note}");
	assert_ne!(out["after"][0], 4, "once Sceptre of Light is done, remaining trash leads: {out}");
	assert_eq!(out["after"][1], 50, "remaining trash is at x = 50: {out}");
	assert!(!out["afterNote"].as_str().unwrap().contains("as you meet them"), "no meetKills suffix after named is done: {out}");
}

// #5933: A named objective farther than 500 yd past the nearest trash belongs to another camp and does not pull the
// arrow away; once within 500 yd it leads, and if its spot is left after a dwell (Spots.isLeft) the trash takes over.
const RANGE_AND_DWELL: &str = r#"
Polestar.RegisterGuide({ id = "test/named-range", pack = "test", title = "Range", zone = 1429, steps = {
	{ title = "Camp", goals = {
		{ t = "kill", target = "Camp Guard", npc = 101, count = 8, quest = 901, oi = 1, map = 1429, x = 51, y = 50 },
		{ t = "kill", target = "Warlord Karg", npc = 102, count = 1, quest = 902, oi = 1, map = 1429, x = 70, y = 50 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn named_beyond_500_yards_or_left_after_dwell_gives_way_to_trash_5933() {
	let out = run(
		RANGE_AND_DWELL,
		"w.level = 20; w.onQuest(901, { 8 }); w.onQuest(902, { 1 }); w.moveTo(1429, 50, 50)",
		r#"
			E.SetGuide("test/named-range"); flush()
			local r = { far = at(50), farNote = label() }
			-- Move to x = 56: trash is 150 yd west, Warlord Karg is 420 yd east (diff 270 <= 500).
			r.near = at(56)
			r.nearNote = label()
			-- Stand at Warlord Karg's spot with nothing happening past Spots.DWELL: spot is left, trash leads.
			w.moveTo(1429, 70, 50)
			for _ = 1, 20 do stub.advance(0.5) end
			local wp = E.GetWaypoint()
			r.dwelt = { wp.goalIndex, wp.x }
			r.dweltNote = label()
			emit(r)
		"#,
	);
	assert_eq!(out["far"], json!([1, 51]), "600 yd vs 30 yd (> 500 yd extra): nearby trash leads: {out}");
	assert!(!out["farNote"].as_str().unwrap().contains("as you meet them"), "{out}");
	assert_eq!(out["near"], json!([2, 70]), "within 500 yd extra: named mob leads: {out}");
	assert!(out["nearNote"].as_str().unwrap().contains("kill Camp Guard as you meet them"), "{out}");
	assert_eq!(out["dwelt"], json!([1, 51]), "after dwell leaves named spot, trash leads: {out}");
	assert!(!out["dweltNote"].as_str().unwrap().contains("as you meet them"), "{out}");
}

// #5933: Pure-trash and pure-named camp steps stay unchanged (no meetKills note, nearest wins); an over-level named
// mob never overrides safe-level trash.
const PURE_AND_LEVEL: &str = r#"
Polestar.RegisterGuide({ id = "test/pure-trash", pack = "test", title = "Trash", zone = 1429, steps = {
	{ title = "Trash Camp", goals = {
		{ t = "kill", target = "Gnoll Brute", npc = 201, count = 8, quest = 911, oi = 1, map = 1429, x = 52, y = 50 },
		{ t = "kill", target = "Gnoll Mystic", npc = 202, count = 8, quest = 911, oi = 2, map = 1429, x = 58, y = 50 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
Polestar.RegisterGuide({ id = "test/pure-named", pack = "test", title = "Named", zone = 1429, steps = {
	{ title = "Bosses", goals = {
		{ t = "kill", target = "Captain A", npc = 203, count = 1, quest = 912, oi = 1, map = 1429, x = 52, y = 50 },
		{ t = "kill", target = "Captain B", npc = 204, count = 1, quest = 912, oi = 2, map = 1429, x = 58, y = 50 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
Polestar.RegisterGuide({ id = "test/high-named", pack = "test", title = "High", zone = 1429, steps = {
	{ title = "Mixed Levels", goals = {
		{ t = "kill", target = "Low Trash", npc = 205, count = 8, quest = 913, oi = 1, map = 1429, x = 52, y = 50, lvl = 10 },
		{ t = "kill", target = "Skull Boss", npc = 206, count = 1, quest = 914, oi = 1, map = 1429, x = 55, y = 50, lvl = 20 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn pure_trash_pure_named_and_overlevel_named_stay_unchanged_5933() {
	let out = run(
		PURE_AND_LEVEL,
		"w.level = 10; w.onQuest(911, { 8, 8 }); w.onQuest(912, { 1, 1 }); w.onQuest(913, { 8 }); w.onQuest(914, { 1 }); w.moveTo(1429, 50, 50)",
		r#"
			E.SetGuide("test/pure-trash"); flush()
			local r = { trash = at(50), trashNote = label() }
			E.SetGuide("test/pure-named"); flush()
			r.named = at(50); r.namedNote = label()
			E.SetGuide("test/high-named"); flush()
			r.high = at(50); r.highNote = label()
			emit(r)
		"#,
	);
	assert_eq!(out["trash"], json!([1, 52]), "pure-trash picks nearest: {out}");
	assert!(!out["trashNote"].as_str().unwrap().contains("as you meet them"), "{out}");
	assert_eq!(out["named"], json!([1, 52]), "pure-named picks nearest: {out}");
	assert!(!out["namedNote"].as_str().unwrap().contains("as you meet them"), "{out}");
	assert_eq!(out["high"], json!([1, 52]), "over-level named mob never overrides safe-level trash: {out}");
	assert!(!out["highNote"].as_str().unwrap().contains("as you meet them"), "{out}");
}
