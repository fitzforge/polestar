//! `profession build` (professions.json, its report and warnings) against the JavaScript's output on
//! client table slices for four professions, the world slice's npcs and objects, an items.json cut and
//! pfQuest's vendor stock: rust/tests/golden/professions (README there).

use crate::common;

use forge_data::professions::{build, require_trainer_costs, stale, Options};

// The release guard: data whose professions.json another forge or other sources made (an older forge's
// file can name the teachers of 4 recipes where this build names 425) is refused, naming the professions
// that differ; the data folder's own build of it passes.
#[test]
fn stale_names_the_professions_a_data_folder_s_professions_json_does_not_match() {
	let fixture = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../../tests/fixtures/professions");
	let root = common::scratch("profession-stale");
	common::copy_tree(&fixture, &root);
	let mut o = Options::new(&root);
	o.sources = root.clone();
	o.data = root.join("data");
	o.tdb = root.join("no-tdb.sqlite");
	let out = build(&o).unwrap();
	assert_eq!(stale(&o.data, &out), None, "the fixture's professions.json is this build");
	let file = o.data.join("professions.json");
	let mut p: serde_json::Value = serde_json::from_str(&std::fs::read_to_string(&file).unwrap()).unwrap();
	p["197"]["recipes"][0]["learnedAt"] = serde_json::json!(40);
	std::fs::write(&file, p.to_string()).unwrap();
	let why = stale(&o.data, &out).unwrap();
	assert!(why.contains("(differs in Tailoring)") && why.contains("`forge data professions`"), "{why}");
	std::fs::remove_file(&file).unwrap();
	assert!(stale(&o.data, &out).unwrap().starts_with("there is no "));
}

#[test]
fn exact_recipe_teachers_use_forever_lists_and_teaching_wrappers_4214() {
	let fixture = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../../tests/fixtures/professions");
	let root = common::scratch("profession-recipe-teachers");
	common::copy_tree(&fixture, &root);
	let file = root.join("forever-tdb/extract.json");
	let mut extract: serde_json::Value = serde_json::from_str(&std::fs::read_to_string(&file).unwrap()).unwrap();
	extract["professionTrainers"] = serde_json::json!({ "1346": [2389], "9999": [2389] });
	// 3363 has only an older list. 1346 has both: its older recipe 2392 must stay out.
	extract["professionTrainersAny"] = serde_json::json!({ "1346": [2389, 2392], "3363": [900001], "9999": [2389] });
	std::fs::write(file, extract.to_string()).unwrap();
	let effects = root.join("wago/1.60.1.1/SpellEffect.csv");
	let mut csv = std::fs::read_to_string(&effects).unwrap();
	csv.push_str("\n999999,0,0,36,1,0,2389,0,900001\n");
	std::fs::write(effects, csv).unwrap();
	let mut options = Options::new(&root);
	options.sources = root.clone();
	options.data = root.join("data");
	options.tdb = root.join("no-tdb.sqlite");
	let out = build(&options).unwrap();
	let professions: serde_json::Value = serde_json::from_str(&out.files[0].1).unwrap();
	let recipes = professions["197"]["recipes"].as_array().unwrap();
	let robe = recipes.iter().find(|r| r["spell"] == 2389).unwrap();
	assert_eq!(robe["trainers"], serde_json::json!({ "Alliance": [1346], "Horde": [3363] }));
	assert!(recipes.iter().find(|r| r["spell"] == 2392).unwrap()["trainers"].is_null(), "1346 has a sniffed list, so its older list cannot add another recipe");
}

#[test]
fn professions_match_golden() {
	let g = common::golden("professions");
	let input = g.join("input");
	// The build reads one data folder: the golden's items.json beside the world slice's npcs and objects.
	let data = common::scratch("professions");
	std::fs::copy(input.join("data/items.json"), data.join("items.json")).unwrap();
	let world = common::golden("world").join("root/data/forever");
	for f in ["npcs.json", "objects.json"] {
		std::fs::copy(world.join(f), data.join(f)).unwrap();
	}
	let mut o = Options::new(&input);
	o.data = data;
	o.sources = input.join("sources");
	o.tdb = input.join("no-tdb.sqlite");
	let out = build(&o).unwrap();
	// Built without the TDB on purpose (no-tdb.sqlite, no extract): no trainer price, so the release gate
	// the data builds run after `build` refuses it.
	assert_eq!(out.trainer_costs, 0);
	assert!(require_trainer_costs(&out).unwrap_err().contains("sniffed trainer lists were not read"));
	let want = g.join("expected");
	let mut check = common::Check::new();
	let mut names = Vec::new();
	for (name, text) in &out.files {
		check.file(name, text, &want.join(name));
		names.push(name.clone());
	}
	let report = format!("wrote professions.json from Forever build {} (gaps filled from Classic Era {}):\n{}\n", out.build, out.era_build, out.report.join("\n"));
	check.file("report.txt", &report, &want.join("report.txt"));
	let warnings: String = out.warnings.iter().map(|w| format!("warning: {w}\n")).collect();
	check.file("warnings.txt", &warnings, &want.join("warnings.txt"));
	// POLESTAR_BLESS=1 rewrites the golden from this build (review the diff before committing).
	if std::env::var_os("POLESTAR_BLESS").is_some() {
		for (name, text) in &out.files {
			std::fs::write(want.join(name), text).unwrap();
		}
		std::fs::write(want.join("report.txt"), &report).unwrap();
		std::fs::write(want.join("warnings.txt"), &warnings).unwrap();
	}
	names.extend(["report.txt".into(), "warnings.txt".into()]);
	check.all_of(&want, &names);
	check.finish("profession build");
}

/// The Node draft tests' fixture (tests/fixtures/professions): its professions.json is this build's
/// output, so the facts the former JS build tests checked on it hold here (Forever's thresholds over
/// Era's, #109; season and retired spells left out; Forever's own spells and columns; limited-stock
/// vendors apart; binds-when-picked-up recipe items, #315; Era fills the spells Forever lacks).
#[test]
fn draft_fixture_is_this_build() {
	let fx = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../../tests/fixtures/professions");
	let mut o = Options::new(&fx);
	o.data = fx.join("data");
	o.sources = fx.clone();
	o.tdb = fx.join("no-tdb.sqlite");
	let out = build(&o).unwrap();
	// The fixture's extract has a sniffed trainer list: the release gate passes.
	assert!(out.trainer_costs > 0);
	require_trainer_costs(&out).unwrap();
	let mut check = common::Check::new();
	for (name, text) in &out.files {
		check.file(name, text, &fx.join("data").join(name));
	}
	check.finish("profession build on tests/fixtures/professions");
	assert!(out.report.iter().any(|l| l.trim_start().starts_with("Tailoring") && l.ends_with("6 recipes (left out: 1 season, 1 retired)")), "{:?}", out.report);
	// The fixture's TDB extract (forever-tdb/extract.json) has a sniffed trainer list teaching Faction
	// Banner at 50 for 5 silver: that skill and price, not the yellow-rank estimate (55).
	let text = &out.files[0].1;
	assert!(text.contains(r#""spell":1257000,"name":"Faction Banner""#) && text.contains(r#""learnedAt":50,"cost":500"#), "Faction Banner's learnedAt and cost from the sniffed list");
	// No sniffed Forever list teaches Red Linen Shirt; a Classic list teaches it at 40 (Era yellow 65).
	// Forever moved its yellow to 50, so it is learned at 25 (no price: Classic's says nothing of
	// Forever's).
	assert!(
		text.contains(r#""spell":2392,"name":"Red Linen Shirt""#) && text.contains(r#""learnedAt":25,"learnedAtEstimated":true,"learnedAtFrom":"classic","yellow":50"#),
		"Red Linen Shirt's learnedAt from the Classic list, shifted"
	);
	// The extract's currencyVendors: Far Vendor sells Coarse Thread for a currency (an extended cost),
	// so it is neither a gold nor a limited-stock vendor of it; the sniffed gold rows keep the rest.
	assert!(
		text.contains(r#""name":"Coarse Thread","buy":10,"buyCount":1,"sell":2,"quality":1,"vendors":{"Alliance":[1347],"Horde":[3364]},"currencyVendors":{"Alliance":[5000],"Horde":[]}"#),
		"Coarse Thread's currency vendor kept apart"
	);
	// A sniffed list teaches Red Linen Robe at 40 for 2 silver: a trainer recipe, though Pattern: Red
	// Linen Robe exists (and leaves the materials).
	assert!(
		text.contains(r#""spell":2389,"name":"Red Linen Robe","item":2572,"itemCount":1,"reagents":[{"item":2996,"count":2},{"item":2604,"count":1}],"source":"trainer","learnedAt":40,"cost":200"#),
		"Red Linen Robe taught by the sniffed list"
	);
	// The extract's vendorLimits: Borya keeps two Red Dye at a time (npc_vendor maxcount), a limited
	// seller though pfQuest has no limit for it.
	assert!(
		text.contains(r#""name":"Red Dye","buy":50,"buyCount":1,"sell":12,"quality":1,"vendors":{"Alliance":[5000],"Horde":[]},"limitedVendors":{"Alliance":[],"Horde":[3364]}"#),
		"Red Dye's sniffed stock limit"
	);
	// The extract's professionTrainerSkill: Magar's "Train me." asks for Tailoring 50 (#1708: a trainer
	// who doesn't train below that skill). Not 1346's Alchemy gate, nor a creature no Tailoring list names.
	assert!(text.contains(r#""trainers":{"Alliance":[1346],"Horde":[3363]},"trainerSkill":{"3363":50},"mainTrainer""#), "Tailoring's trainer skill gates");
	assert!(!text.contains(r#""9999""#) && text.matches("trainerSkill").count() == 1, "only the listed trainers of the gate's own profession");
	// The extract's professionTrainersAny: Magar's lists teach Journeyman (3909), not Apprentice (3908),
	// so he leaves the Apprentice rank and stays on Journeyman (Narv Hidecrafter's case).
	assert!(text.contains(r#"{"name":"Apprentice","max":75,"minLevel":1,"minSkill":0,"trainers":{"Alliance":[1346],"Horde":[]},"spell":3908}"#), "Apprentice without Magar");
	assert!(text.contains(r#"{"name":"Journeyman","max":150,"minLevel":10,"minSkill":50,"trainers":{"Alliance":[1346],"Horde":[3363]},"spell":3909}"#), "Journeyman keeps Magar");
}
