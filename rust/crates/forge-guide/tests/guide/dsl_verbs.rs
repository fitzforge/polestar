//! Profession, reputation, exploration and achievement verbs (skill, learn, craft, rep, explore, achieve):
//! parse, resolve from professions.json / factions.json, validation, the emitted Lua, and the fallbacks when
//! those data files are absent. (Loading the goals in the addon is an addon test.)

use crate::common;
use common::*;
use forge_guide::data::{load_data, Data};
use serde_json::{json, Value};

/// Fixture data without these files (as while they are being built).
fn data_without(names: &[&str]) -> Data {
	let dir = scratch("verbs-without");
	for e in std::fs::read_dir(data_dir()).unwrap().flatten() {
		if !names.contains(&e.file_name().to_string_lossy().as_ref()) {
			std::fs::copy(e.path(), dir.join(e.file_name())).unwrap();
		}
	}
	load_data(&dir).unwrap()
}

fn goals(lines: &[&str]) -> (Compiled, Vec<Value>) {
	let r = compile(&guide_text(lines));
	let g = if r.guides.is_empty() { Vec::new() } else { r.steps().iter().flat_map(|s| s["goals"].as_array().cloned().unwrap_or_default()).collect() };
	(r, g)
}

fn only(list: &[String], pat: &str) -> Vec<String> {
	list.iter().filter(|m| re(pat).is_match(m)).cloned().collect()
}

#[test]
fn skill_profession_names_resolve_to_skill_lines() {
	let (r, g) = goals(&["step S", "  skill First Aid 75", "  skill \"first aid\" 150", "  skill mining 50", "  skill \"Jewelcrafting\" 1"]);
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!(
		g[..3],
		[
			json!({ "t": "skill", "skill": "First Aid", "skillLine": 129, "level": 75 }),
			json!({ "t": "skill", "skill": "First Aid", "skillLine": 129, "level": 150 }),
			// Classic professions resolve from built-in skill lines even when professions.json lacks them.
			json!({ "t": "skill", "skill": "Mining", "skillLine": 186, "level": 50 }),
		]
	);
	assert_eq!(g[3], json!({ "t": "skill", "skill": "Jewelcrafting", "level": 1 }));
	assert_match(&r.warnings.join("\n"), r#"test\.guide:11: profession "Jewelcrafting" is not in data; using the explicit name"#);
}

#[test]
fn skill_unknown_unquoted_professions_and_malformed_ranks_are_errors_at_their_line() {
	let src = guide_text(&["step S", "  skill Basketry 10", "  skill Mining", "  skill Mining 7x", "  skill 75"]);
	let at = |l: &str| line_of(&src, l);
	let usage = "`skill` needs a profession and a rank: skill <Profession> <N>";
	assert_eq!(
		compile(&src).errors,
		vec![
			format!("test.guide:{}: unknown profession \"Basketry\"; quote the name to use it anyway: `skill \"Basketry\" 10`", at("  skill Basketry 10")),
			format!("test.guide:{}: {usage}", at("  skill Mining")),
			format!("test.guide:{}: {usage}", at("  skill Mining 7x")),
			format!("test.guide:{}: {usage}", at("  skill 75")),
		]
	);
}

#[test]
fn learn_names_skill_line_and_recipe_item_from_data_trainer_taught_recipes_get_every_trainer_as_candidates() {
	let (r, g) = goals(&["step S", "  learn 3276", "  learn 7934", "  learn 3275 \"Bandage\" npc 5150"]);
	assert!(r.errors.is_empty(), "{}", r.text);
	// Trainer-taught, no npc: the guide faction's trainers, chosen at runtime (current zone first). Ironforge
	// has no Era bounds in the fixture: the point is emitted live-frame.
	assert_eq!(
		g[0],
		json!({ "t": "learn", "spell": 3276, "spellName": "Heavy Linen Bandage", "makes": 2581, "skillLine": 129, "candidates": [
			{ "npc": 2329, "npcName": "Michelle Belle", "map": 1429, "x": 43.39, "y": 65.55, "f": "e", "faction": "A" },
			{ "npc": 5150, "npcName": "Nissa Firestone", "map": 1455, "x": 54.8, "y": 58.6, "faction": "A" },
		] })
	);
	// The item the recipe makes (`makes`) is what the profession window draws for it. A recipe learned from an item
	// names that item instead of a trainer.
	assert_eq!(g[1], json!({ "t": "learn", "spell": 7934, "spellName": "Anti-Venom", "item": 6454, "itemName": "Manual: Strong Anti-Venom", "makes": 6452, "skillLine": 129 }));
	// An explicit trainer stays fixed.
	assert_eq!(g[2], json!({ "t": "learn", "spell": 3275, "spellName": "Bandage", "npc": 5150, "npcName": "Nissa Firestone", "makes": 1251, "skillLine": 129, "map": 1455, "x": 54.8, "y": 58.6 }));
}

#[test]
fn learn_in_a_both_faction_guide_is_not_pinned_to_the_trainer_near_an_earlier_step() {
	// The earlier Durotar step used to pin the Durotar (Horde) trainer for every race.
	let r = compile(&guide_text(&[
		"guide t/b",
		"title Both",
		"levels 1-60",
		"zone Durotar",
		"",
		"step One",
		"  goto 54,41",
		"step Two",
		"  zone Elwynn Forest",
		"  goto 43,65",
		"step Three",
		"  learn 3276",
	]));
	assert!(r.errors.is_empty(), "{}", r.text);
	let goal = r.steps()[2]["goals"][0].clone();
	assert!(goal.get("npc").is_none() && goal.get("map").is_none());
	assert_eq!(goal["candidates"].as_array().unwrap().iter().map(|c| json!([c["npc"], c["faction"]])).collect::<Vec<_>>(), [json!([2329, "A"]), json!([3373, "H"]), json!([5150, "A"])]);
	// Horde-only guides keep only Horde trainers.
	let horde = compile(&guide_text(&["guide t/h", "title H", "faction Horde", "levels 1-5", "zone Durotar", "", "step S", "  learn 3276"]));
	assert_eq!(horde.steps()[0]["goals"][0]["candidates"].as_array().unwrap().iter().map(|c| c["npc"].clone()).collect::<Vec<_>>(), [json!(3373)]);
}

#[test]
fn learn_nearest_recipe_item_learns_go_to_the_nearest_vendor_of_the_recipe_no_source_is_an_error() {
	let (r, g) = goals(&["step S", "  learn 7934 nearest", "  learn 3276 nearest", "  learn 99997 \"Skyborne Weaving\" nearest", "  learn 3276 nearest npc 2329"]);
	let npcs = |x: &Value| x["candidates"].as_array().unwrap().iter().map(|c| c["npc"].clone()).collect::<Vec<_>>();
	assert_eq!(npcs(&g[0]), [json!(2805)]);
	assert_eq!(g[0]["item"], 6454);
	assert_eq!(npcs(&g[1]), [json!(2329), json!(5150)]);
	assert_eq!(
		r.errors,
		[
			"test.guide:10: `learn 99997 nearest`: no trainer or recipe vendor for this spell in data",
			"test.guide:11: `nearest` picks the NPC at runtime; drop `npc`, or drop `nearest` to keep that NPC"
		]
	);
}

#[test]
fn craft_created_item_reagents_x_n_as_crafts_and_until_n() {
	let (r, g) = goals(&["step S", "  learn 3276", "  learn 7934", "  craft 3276 x5", "  craft 7934 x4", "  craft 3276 until 80", "  craft 3276 until 120"]);
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!(
		g[2],
		json!({ "t": "craft", "spell": 3276, "spellName": "Heavy Linen Bandage", "item": 2581, "itemName": "Heavy Linen Bandage", "count": 5, "skillLine": 129, "reagents": [{ "item": 2589, "itemName": "Linen Cloth", "count": 2 }] })
	);
	// Anti-Venom makes 3 per craft: 4 crafts -> 12 items.
	assert_eq!(g[3]["count"], 12);
	assert_eq!(json!([g[4]["untilSkill"], g[4].get("count"), g[4]["skillLine"]]), json!([80, null, 129]));
	assert_eq!(only(&r.warnings, "grey"), ["test.guide:13: Heavy Linen Bandage turns grey at 100; crafting it gives no skill up to 120"]);
}

#[test]
fn craft_x_n_and_until_together_and_until_on_non_craft_verbs_are_errors() {
	let src = guide_text(&["step S", "  level 2", "  craft 3275 x2 until 30", "  learn 3275 until 30", "  kill 6 criteria 1"]);
	assert_eq!(
		compile(&src).errors,
		vec![
			format!("test.guide:{}: use either `xN` or `until <N>`, not both", line_of(&src, "  craft 3275 x2 until 30")),
			format!("test.guide:{}: `until <N>` does not apply to `learn`", line_of(&src, "  learn 3275 until 30")),
			format!("test.guide:{}: `criteria <n>` does not apply to `kill`", line_of(&src, "  kill 6 criteria 1")),
		]
	);
}

#[test]
fn learn_craft_unknown_spells_need_a_quoted_name_with_one_they_warn() {
	let src = guide_text(&["step S", "  learn 99999", "  craft 99998", "  learn 99997 \"Skyborne Weaving\"", "  craft 99997 \"Skyborne Weaving\" x2 until 10"]);
	let r = compile(&src);
	assert_eq!(
		r.errors,
		vec![
			format!("test.guide:{}: spell 99999 is not in data; give its name: `learn 99999 \"Name\"`", line_of(&src, "  learn 99999")),
			format!("test.guide:{}: spell 99998 is not in data; give its name: `craft 99998 \"Name\"`", line_of(&src, "  craft 99998")),
			format!("test.guide:{}: use either `xN` or `until <N>`, not both", line_of(&src, "  craft 99997 \"Skyborne Weaving\" x2 until 10")),
		]
	);
	assert_match(&r.warnings.join("\n"), &format!(r"test\.guide:{}: spell 99997 is not in data; using the explicit name", line_of(&src, "  learn 99997 \"Skyborne Weaving\"")));
}

/// Rows of the 1.60.1.70862 client tables: Frostbolt, Fireball (133, and 143 a later rank), Comprehend Scroll
/// (Forever's, on Comprehension, a secondary skill line), Heavy Linen Bandage (a First Aid recipe) and Chains of
/// Ice, which no skill line teaches.
const SKILL_LINE_ABILITY: &str = "AbilityVerb_lang,AbilityAllVerb_lang,ID,SkillLine,Spell,MinSkillLineRank,ClassMask,SupercedesSpell,AcquireMethod,TrivialSkillLineRankHigh,TrivialSkillLineRankLow,Flags,NumSkillUps,UniqueBit,TradeSkillCategoryID,SkillupSkillLineID,Field_5_5_4_67090_014_0,Field_5_5_4_67090_014_1,RaceMasks_0,RaceMasks_1
,,69,6,116,1,128,0,0,0,0,0,1,0,0,0,0,0,0,0
,,455,8,133,1,128,0,2,0,0,0,1,0,0,0,0,0,0,0
,,460,8,143,1,128,0,0,0,0,0,1,0,0,0,0,0,0,0
,,58472,3012,1296017,1,128,0,0,0,0,0,0,0,0,0,0,0,-1,-1
,,1839,129,3276,1,0,0,0,100,50,0,1,0,2530,2942,0,0,0,0
";
const SPELL_NAME: &str = "ID,Name_lang\n113,\"Chains of Ice\"\n116,Frostbolt\n133,Fireball\n143,Fireball\n3276,\"Heavy Linen Bandage\"\n1296017,\"Comprehend Scroll\"\n";

/// The fixture data, but for the files `drop` names, in <root>/forever, its meta naming client build 1.60.1.1,
/// whose tables are cached in <root>/sources/wago/1.60.1.1.
fn pinned_data(name: &str, drop: &[&str]) -> Data {
	let root = scratch(name);
	let dir = root.join("forever");
	std::fs::create_dir_all(&dir).unwrap();
	for e in std::fs::read_dir(data_dir()).unwrap().flatten() {
		if !drop.iter().any(|d| e.file_name() == *d) {
			std::fs::copy(e.path(), dir.join(e.file_name())).unwrap();
		}
	}
	let mut meta: Value = serde_json::from_slice(&std::fs::read(dir.join("meta.json")).unwrap()).unwrap();
	meta["sources"].as_array_mut().unwrap().push(json!({ "name": "World of Warcraft: Forever client tables (SpellName, SkillLineAbility) via wago.tools", "revision": "wow_classic_beta 1.60.1.1" }));
	std::fs::write(dir.join("meta.json"), meta.to_string()).unwrap();
	write_tree(&root.join("sources/wago/1.60.1.1"), &[("SkillLineAbility.csv", SKILL_LINE_ABILITY), ("SpellName.csv", SPELL_NAME)]);
	// The pinned build is found by joining with '/' (node's path.join), so the data dir is given with '/' on every host.
	load_data(&std::path::PathBuf::from(dir.to_string_lossy().replace('\\', "/"))).unwrap()
}

#[test]
fn learn_of_a_spell_a_skill_line_teaches_in_the_client_build_takes_its_client_name_without_a_warning_craft_and_other_spells_as_before() {
	let src = guide_text(&["step Trainer", "  learn 116 \"Frostbolt\"", "  learn 143", "  learn 1296017", "  craft 116 \"Frostbolt\"", "  learn 113 \"Chains of Ice\"", "  learn 113"]);
	let at = |line: &str, message: String| format!("test.guide:{}: {message}", line_of(&src, line));
	let unknown = |line: &str, spell: u32| at(line, format!("spell {spell} is not in data; using the explicit name (new Forever content?)"));
	let nameless = |line: &str, spell: u32| at(line, format!("spell {spell} is not in data; give its name: `learn {spell} \"Name\"`"));
	let r = compile_with(&src, &pinned_data("verbs-pinned", &[]));
	assert_eq!(r.errors, vec![nameless("  learn 113", 113)]);
	assert_eq!(r.warnings, vec![unknown("  craft 116 \"Frostbolt\"", 116), unknown("  learn 113 \"Chains of Ice\"", 113)]);
	assert_eq!(
		r.steps()[0]["goals"].as_array().unwrap()[..5],
		[
			json!({ "t": "learn", "spell": 116, "spellName": "Frostbolt" }),
			json!({ "t": "learn", "spell": 143, "spellName": "Fireball" }),
			json!({ "t": "learn", "spell": 1296017, "spellName": "Comprehend Scroll" }),
			json!({ "t": "craft", "spell": 116, "spellName": "Frostbolt" }),
			json!({ "t": "learn", "spell": 113, "spellName": "Chains of Ice" }),
		]
	);
	// Without the client build a learn of a class spell still needs its name and warns.
	let r = compile(&src);
	assert_eq!(r.errors, vec![nameless("  learn 143", 143), nameless("  learn 1296017", 1296017), nameless("  learn 113", 113)]);
	assert_eq!(r.warnings, vec![unknown("  learn 116 \"Frostbolt\"", 116), unknown("  craft 116 \"Frostbolt\"", 116), unknown("  learn 113 \"Chains of Ice\"", 113)]);
}

#[test]
fn without_professions_json_a_recipe_learn_still_errors_while_a_class_spell_or_comprehend_scroll_stays_quiet() {
	let src = guide_text(&["step Trainer", "  learn 3276", "  learn 116 \"Frostbolt\"", "  learn 1296017"]);
	let r = compile_with(&src, &pinned_data("verbs-pinned-no-professions", &["professions.json"]));
	assert_eq!(r.errors, vec![format!("test.guide:{}: spell 3276 is not in data (professions.json missing); give its name: `learn 3276 \"Name\"`", line_of(&src, "  learn 3276"))]);
	assert_eq!(r.warnings, Vec::<String>::new());
	assert_eq!(
		r.steps()[0]["goals"].as_array().unwrap()[1..],
		[json!({ "t": "learn", "spell": 116, "spellName": "Frostbolt" }), json!({ "t": "learn", "spell": 1296017, "spellName": "Comprehend Scroll" })]
	);
}

#[test]
fn craft_before_its_learn_in_the_chain_warns_an_earlier_learn_or_a_free_starter_recipe_does_not() {
	let src = guide_text(&["step S", "  craft 3276 x1", "  learn 3276", "  craft 3276 x1", "  craft 3275 x1"]);
	assert_eq!(
		only(&compile(&src).warnings, "before any"),
		vec![format!("test.guide:{}: `craft` 3276 (Heavy Linen Bandage) before any `learn 3276` earlier in this guide or a guide chaining into it", line_of(&src, "  craft 3276 x1"))]
	);
	let one = "guide t/one\ntitle t/one\nlevels 1-10\nzone Elwynn Forest\nnext t/two\n\nstep S\n  learn 7934\n";
	let two = "guide t/two\ntitle t/two\nlevels 1-10\nzone Elwynn Forest\n\nstep S\n  craft 7934 x1\n";
	assert!(only(&compile_map(&[("1.guide", one), ("2.guide", two)]).warnings, "before any").is_empty());
}

#[test]
fn rep_faction_by_name_or_id_standing_by_name_or_number() {
	let (r, g) = goals(&["step S", "  rep Stormwind Honored", "  rep \"darnassus\" friendly", "  rep 76 8", "  rep 1234 \"Skyborne Accord\" Revered", "  rep Twin Name Neutral"]);
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!(
		g[..4],
		[
			json!({ "t": "rep", "faction": 72, "factionName": "Stormwind", "standing": 6 }),
			json!({ "t": "rep", "faction": 69, "factionName": "Darnassus", "standing": 5 }),
			json!({ "t": "rep", "faction": 76, "factionName": "Orgrimmar", "standing": 8 }),
			json!({ "t": "rep", "faction": 1234, "factionName": "Skyborne Accord", "standing": 7 }),
		]
	);
	assert_eq!([&g[4]["faction"], &g[4]["standing"]], [&json!(9001), &json!(4)]);
	let w = r.warnings.join("\n");
	assert_match(&w, r"test\.guide:11: faction 1234 is not in data; using the explicit name");
	assert_match(&w, r#"test\.guide:12: faction "Twin Name" matches ids 9001, 9002; using 9001"#);
}

#[test]
fn rep_unknown_factions_out_of_range_and_unknown_standings_are_errors_at_their_line() {
	let src = guide_text(&["step S", "  rep Gadgetzan Friendly", "  rep Stormwind 9", "  rep Stormwind 0", "  rep 72 Adored", "  rep 4321 Friendly", "  rep Stormwind"]);
	let at = |l: &str| line_of(&src, l);
	assert_eq!(
		compile(&src).errors,
		vec![
			format!("test.guide:{}: unknown faction \"Gadgetzan\"; give its id with the name: `rep <factionId> \"Gadgetzan\" <Standing>`", at("  rep Gadgetzan Friendly")),
			format!("test.guide:{}: standing 9 is out of range (1-8, or Hated..Exalted)", at("  rep Stormwind 9")),
			format!("test.guide:{}: standing 0 is out of range (1-8, or Hated..Exalted)", at("  rep Stormwind 0")),
			format!("test.guide:{}: unknown standing \"Adored\" (Hated, Hostile, Unfriendly, Neutral, Friendly, Honored, Revered, Exalted, or 1-8)", at("  rep 72 Adored")),
			format!("test.guide:{}: faction 4321 is not in data; give its name: `rep 4321 \"Name\" <Standing>`", at("  rep 4321 Friendly")),
			format!("test.guide:{}: `rep` needs a faction and a standing: rep <Faction> <Standing> or rep <factionId> <Standing>", at("  rep Stormwind")),
		]
	);
}

#[test]
fn explore_coordinates_in_the_current_zone_or_a_map_with_the_area_name() {
	let (r, g) = goals(&["step S", "  explore 42.1,65.9 \"Goldshire\"", "  explore 50,50 map 1453 r 30", "  explore 101,5"]);
	assert_eq!(r.errors, ["test.guide:10: coordinates 101,5 are outside 0-100"]);
	assert_eq!(g[0], json!({ "t": "explore", "text": "Goldshire", "map": 1429, "x": 42.1, "y": 65.9, "f": "e" }));
	assert_eq!(g[1], json!({ "t": "explore", "map": 1453, "x": 50, "y": 50, "f": "e", "r": 30 }));
	let bad = guide_text(&["step S", "  level 2", "  explore \"Goldshire\"", "  explore 1,2 @3,4"]);
	assert_eq!(
		compile(&bad).errors,
		vec![
			format!("test.guide:{}: `explore` needs coordinates x,y", line_of(&bad, "  explore \"Goldshire\"")),
			format!("test.guide:{}: `@x,y` does not apply to `explore`", line_of(&bad, "  explore 1,2 @3,4"))
		]
	);
}

#[test]
fn achieve_id_required_name_and_optional_criterion() {
	let (r, g) = goals(&["step S", "  achieve 6 \"Level 10\"", "  achieve 7 \"Legacy: Northshire\" criteria 3 optional"]);
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!(
		g,
		[
			json!({ "t": "achieve", "achievement": 6, "achievementName": "Level 10" }),
			json!({ "t": "achieve", "achievement": 7, "achievementName": "Legacy: Northshire", "criteria": 3, "optional": true })
		]
	);
	let src = guide_text(&["step S", "  achieve 6", "  achieve x6 \"A\"", "  achieve 6 \"A\" criteria 0"]);
	assert_eq!(
		compile(&src).errors,
		vec![
			format!("test.guide:{}: achievement 6 has no reference data; give its name: `achieve 6 \"Name\"`", line_of(&src, "  achieve 6")),
			format!("test.guide:{}: malformed achievement id \"x6\"", line_of(&src, "  achieve x6 \"A\"")),
			format!("test.guide:{}: malformed criterion index \"0\"", line_of(&src, "  achieve 6 \"A\" criteria 0")),
		]
	);
}

#[test]
fn without_professions_json_and_factions_json_built_in_professions_still_resolve_quoted_names_warn_nothing_crashes() {
	let data = data_without(&["professions.json", "factions.json"]);
	assert_eq!(data.missing, ["professions.json", "factions.json", "trainers.json", "travel.json", "spawnz.json", "moves.json"]);
	let src = guide_text(&[
		"step S",
		"  skill Tailoring 75",
		"  learn 3275 \"Linen Bandage\"",
		"  craft 3275 \"Linen Bandage\" x5",
		"  craft 3275 \"Linen Bandage\" until 40",
		"  rep 72 \"Stormwind\" Friendly",
		"  learn 3276",
		"  rep Stormwind Friendly",
	]);
	let r = compile_with(&src, &data);
	assert_eq!(
		r.errors,
		vec![
			format!("test.guide:{}: spell 3276 is not in data (professions.json missing); give its name: `learn 3276 \"Name\"`", line_of(&src, "  learn 3276")),
			format!(
				"test.guide:{}: unknown faction \"Stormwind\" (factions.json missing); give its id with the name: `rep <factionId> \"Stormwind\" <Standing>`",
				line_of(&src, "  rep Stormwind Friendly")
			),
		]
	);
	let g = r.steps()[0]["goals"].as_array().unwrap().clone();
	assert_eq!(
		g[..5],
		[
			json!({ "t": "skill", "skill": "Tailoring", "skillLine": 197, "level": 75 }),
			json!({ "t": "learn", "spell": 3275, "spellName": "Linen Bandage" }),
			json!({ "t": "craft", "spell": 3275, "spellName": "Linen Bandage", "count": 5 }),
			json!({ "t": "craft", "spell": 3275, "spellName": "Linen Bandage", "untilSkill": 40 }),
			json!({ "t": "rep", "faction": 72, "factionName": "Stormwind", "standing": 5 }),
		]
	);
	let w = r.warnings.join("\n");
	assert_match(&w, r"spell 3275 is not in data \(professions\.json missing\); using the explicit name");
	assert_match(&w, r"`until` needs the recipe's profession, but spell 3275 is not in professions\.json");
	assert_match(&w, r"faction 72 is not in data \(factions\.json missing\); using the explicit name");
	// A corrupt optional file counts as missing instead of failing the build.
	let dir = scratch("verbs-corrupt");
	for e in std::fs::read_dir(data_dir()).unwrap().flatten() {
		std::fs::copy(e.path(), dir.join(e.file_name())).unwrap();
	}
	std::fs::write(dir.join("professions.json"), "{ \"129\": { \"na").unwrap();
	assert!(load_data(&dir).unwrap().missing.contains(&"professions.json".to_string()));
}

#[test]
fn documented_categories_are_accepted_case_insensitively_others_warn_and_pass_through() {
	// A Class guide says what its goal gives and why (a warning without them).
	let base = |cat: &str| {
		let category = format!("category {cat}");
		let mut l = vec!["guide t/c", "title C", "levels 1-5", "zone Elwynn Forest", category.as_str()];
		if cat == "class" {
			l.extend(["reward text Defensive Stance", "why A stance."]);
		}
		l.extend(["", "step S", "  level 2"]);
		guide_text(&l)
	};
	for c in ["Leveling", "Class", "Professions", "Reputation", "Legacy", "Exploration", "Collectibles", "Miscellaneous", "Dungeons"] {
		let r = compile(&base(&c.to_lowercase()));
		assert_eq!(r.guides[0].get("category").to_js_string(), c);
		assert!(r.warnings.is_empty(), "{c}: {:?}", r.warnings);
	}
	let odd = compile(&base("Fishing Tales"));
	assert_eq!(odd.guides[0].get("category").to_js_string(), "Fishing Tales");
	assert_eq!(odd.warnings, ["test.guide:5: unknown category \"Fishing Tales\" (known: Leveling, Class, Professions, Reputation, Legacy, Exploration, Collectibles, Miscellaneous, Dungeons)"]);
}

#[test]
fn kind_is_one_of_the_known_kinds_and_is_written_only_when_set() {
	let base = |extra: &[&str]| {
		let mut l = vec!["guide t/k", "title K", "levels 1-5", "zone Elwynn Forest", "category Professions"];
		l.extend_from_slice(extra);
		l.extend(["", "step S", "  level 2"]);
		guide_text(&l)
	};
	// Without `kind` the addon takes it from the category: nothing written.
	let plain = compile(&base(&[]));
	assert!(plain.errors.is_empty(), "{}", plain.text);
	assert!(plain.guides[0].get("kind").is_undef());
	for k in ["leveling", "profession", "reputation", "dungeon", "class", "collectible", "exploration", "misc"] {
		let line = format!("kind {k}");
		let r = compile(&base(&[line.as_str()]));
		assert!(r.errors.is_empty(), "{k}: {:?}", r.errors);
		assert_eq!(r.guides[0].get("kind").to_js_string(), k);
	}
	let odd = compile(&base(&["kind fishing"]));
	assert_eq!(odd.errors, ["test.guide:6: unknown kind \"fishing\" (known: leveling, profession, reputation, dungeon, class, collectible, exploration, misc)"]);
}

#[test]
fn skills_lists_the_skill_lines_a_profession_guide_levels() {
	let base = |extra: &[&str]| {
		let mut l = vec!["guide t/k", "title K", "levels 1-5", "zone Elwynn Forest", "category Professions"];
		l.extend_from_slice(extra);
		l.extend(["", "step S", "  level 2"]);
		guide_text(&l)
	};
	let r = compile(&base(&["skills Mining, \"First Aid\""]));
	assert!(r.errors.is_empty(), "{:?}", r.errors);
	let lines: Vec<f64> = r.guides[0].get("skillLines").items().iter().map(|v| v.num()).collect();
	assert_eq!(lines, vec![186.0, 129.0]);
	assert!(compile(&base(&[])).guides[0].get("skillLines").is_undef());
	assert_eq!(compile(&base(&["skills Mining, Juggling"])).errors, ["test.guide:6: unknown profession \"Juggling\" in `skills`"]);
	assert_eq!(compile(&base(&["skills Mining, mining"])).errors, ["test.guide:6: `skills` names the same profession twice"]);
}

#[test]
fn new_verbs_emit_reagents_as_nested_tables() {
	let r = compile(&guide_text(&[
		"guide t/prof",
		"title First Aid 1-150",
		"category Professions",
		"levels 1-60",
		"zone Elwynn Forest",
		"",
		"step Train",
		"  learn 3276",
		"  craft 3276 x10 -- \"Linen\" \\ notes",
		"  craft 7934 until 115",
		"  skill First Aid 150",
	]));
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_match(&emit(&r.guides), r#"reagents = \{ \{ item = 2589, itemName = "Linen Cloth", count = 2 \} \}"#);
}

#[test]
fn prerequisites_are_any_of_one_turned_in_prerequisite_suffices_none_of_them_warns() {
	// 9500 lists 9201 and 783 as prerequisites.
	let pat = "turned in first|none of them";
	assert!(only(&compile(&guide_text(&["step S", "  accept 783", "  turnin 783", "  accept 9500"])).warnings, pat).is_empty());
	assert!(only(&compile(&guide_text(&["step S", "  accept 9201", "  turnin 9201", "  accept 9500"])).warnings, pat).is_empty());
	let src = guide_text(&["step S", "  accept 9500"]);
	assert_eq!(
		only(&compile(&src).warnings, pat),
		vec![format!("test.guide:{}: quest 9500 needs one of 9201 (The First Step), 783 (A Threat Within) turned in first, but the chain turns in none of them", line_of(&src, "  accept 9500"))]
	);
	// Accepting is not turning in.
	assert_eq!(only(&compile(&guide_text(&["step S", "  accept 783", "  accept 9500"])).warnings, "none of them").len(), 1);
	// Through a `next` chain.
	let one = "guide t/one\ntitle One\nlevels 1-5\nzone Elwynn Forest\nnext t/two\n\nstep S\n  accept 9201\n  turnin 9201\n";
	let two = "guide t/two\ntitle Two\nlevels 1-5\nzone Elwynn Forest\n\nstep S\n  accept 9500\n";
	assert!(only(&compile_map(&[("1.guide", one), ("2.guide", two)]).warnings, pat).is_empty());
}

#[test]
fn reward_choice_lines_are_numbered_only_when_a_guide_has_more_than_one() {
	// A guide whose reward has several choice lines (a piece per slot, a cut per spec) numbers each line's
	// entries (`group`) for the guide menu's rows; with one choice line the entries stay as they were.
	let class = |rewards: &[&str]| {
		let mut l = vec!["guide t/r", "title R", "levels 1-5", "zone Elwynn Forest", "category Class"];
		l.extend_from_slice(rewards);
		l.extend(["why Gear.", "", "step S", "  level 2"]);
		guide_text(&l)
	};
	let rows = compile(&class(&[
		r#"reward item 990001 "Crown" 990002 "Faceguard""#,
		r#"reward item 990003 "Belt""#,
		r#"reward item 990004 "Bracers" 990005 "Wristguards""#,
	]));
	assert!(rows.errors.is_empty(), "{}", rows.text);
	assert_eq!(
		plain(&rows.guides[0])["reward"],
		json!([
			{ "item": 990001, "itemName": "Crown", "choice": true, "group": 1 },
			{ "item": 990002, "itemName": "Faceguard", "choice": true, "group": 1 },
			{ "item": 990003, "itemName": "Belt" },
			{ "item": 990004, "itemName": "Bracers", "choice": true, "group": 2 },
			{ "item": 990005, "itemName": "Wristguards", "choice": true, "group": 2 },
		])
	);
	assert!(emit(&rows.guides).contains(r#"{ item = 990004, itemName = "Bracers", choice = true, group = 2 }"#));
	let one = compile(&class(&[r#"reward item 990001 "Crown" 990002 "Faceguard" 990004 "Bracers""#, r#"reward item 990003 "Belt""#]));
	assert!(one.errors.is_empty(), "{}", one.text);
	assert_eq!(
		plain(&one.guides[0])["reward"],
		json!([
			{ "item": 990001, "itemName": "Crown", "choice": true },
			{ "item": 990002, "itemName": "Faceguard", "choice": true },
			{ "item": 990004, "itemName": "Bracers", "choice": true },
			{ "item": 990003, "itemName": "Belt" },
		])
	);
}
