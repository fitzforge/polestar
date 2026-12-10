//! `forge data escorts`: the committed Core/EscortQuests.lua matches data/forever/quests.json
//! with forever-db/corrections/quests.json overlaid, and carries every escort correction.

use serde_json::Value;

/// Even without data/forever (CI, a fresh clone), every explicit escort correction in
/// forever-db/corrections/quests.json must agree with the committed Core/EscortQuests.lua.
#[test]
fn committed_escort_quests_lua_agrees_with_every_escort_correction() {
	let repo = super::fixture_build::repo();
	let lua = std::fs::read_to_string(repo.join("addon/Polestar/Core/EscortQuests.lua")).unwrap();
	let corr: Value = serde_json::from_slice(&std::fs::read(repo.join("forever-db/corrections/quests.json")).unwrap()).unwrap();
	let has = |id: &str| lua.contains(&format!(" {id} ")) || lua.contains(&format!("\"{id} "));
	for (id, c) in corr.as_object().unwrap() {
		if id.starts_with('_') {
			continue;
		}
		if let Some(want) = c["set"]["escort"].as_bool() {
			assert_eq!(has(id), want, "quest {id}: Core/EscortQuests.lua disagrees with forever-db/corrections/quests.json (run: forge data escorts)");
		}
	}
}

#[test]
#[ignore = "needs the data/forever the committed EscortQuests.lua was built from (FORGE_DATA or <checkout>/data/forever)"]
fn escort_quests_lua_is_up_to_date_with_data_forever() {
	let repo = super::fixture_build::repo();
	let data = std::env::var_os("FORGE_DATA").map(std::path::PathBuf::from).unwrap_or_else(|| repo.join("data/forever"));
	let corr = forge_data::corrections::locate(&repo);
	let (ids, lua) = forge_data::escorts::build(&data, Some(&corr)).unwrap();
	assert_eq!(std::fs::read_to_string(repo.join("addon/Polestar/Core/EscortQuests.lua")).unwrap(), lua, "run: forge data escorts");
	// Known escorts (text-derived, correction-flagged, and Forever additions).
	for id in [155, 309, 976, 1273, 2845, 87491, 94861, 94963, 94992, 97331, 99053, 99144] {
		assert!(ids.contains(&id), "{id} is an escort");
	}
	// Known non-escorts (plain quest, defend event, Lost! with copied objective).
	for id in [7, 1651, 4492] {
		assert!(!ids.contains(&id), "{id} is not an escort");
	}
}
