//! The Dungeons section's data: the builder (tools/lib/codex/journal.js, ported as forge_data::codex::journal) on
//! the synthetic fixture tests/fixtures/codex/dungeons.json, and the runtime (addon/Polestar/Dungeons/Dungeons.lua)
//! reading its pack file inside a Codex pack, the way the client loads it.

use forge_addontest::codex::{fixture, write_codex_pack, CodexOpts, CodexPack};
use forge_addontest::dsl::plain;
use forge_addontest::{emitted, fake_locale, is_match, text, truthy, Addon, RunAddon};
use forge_data::codex::client::{instance_maps_of, Corpse, InstanceMap};
use forge_data::codex::instances::zone_point;
use forge_data::codex::journal::{build_journal, emit_journal, Codex as JournalCodex, JournalInputs};
use forge_guide::js::{parse_json, V};
use serde_json::{json, Value};

static NULL: Value = Value::Null;

fn codex() -> Value {
	fixture("dungeons.json")["codex"].clone()
}

fn inputs() -> Value {
	fixture("dungeons.json")["inputs"].clone()
}

fn v(x: &Value) -> V {
	parse_json(&x.to_string()).unwrap()
}

fn obj(x: &Value) -> V {
	if x.is_null() {
		V::obj()
	} else {
		v(x)
	}
}

fn pick<'a>(vals: &[&'a Value]) -> &'a Value {
	vals.iter().copied().find(|x| !x.is_null()).unwrap_or(&NULL)
}

fn instance_map(m: &Value) -> InstanceMap {
	let list = |k: &str| m[k].as_array().map(|a| a.iter().filter_map(Value::as_f64).collect()).unwrap_or_default();
	InstanceMap {
		id: m["id"].as_f64().unwrap(),
		name: m["name"].as_str().unwrap_or("").to_string(),
		raid: m["raid"].as_bool().unwrap_or(false),
		players: m["players"].as_f64(),
		area: m["area"].as_f64(),
		areas: list("areas"),
		inner: list("inner"),
		zones: list("zones"),
		corpse: m["corpse"].as_object().map(|_| Corpse { c: m["corpse"]["c"].as_f64().unwrap(), x: m["corpse"]["x"].as_f64().unwrap(), y: m["corpse"]["y"].as_f64().unwrap() }),
		finder: m["finder"].as_object().map(|f| forge_data::codex::client::Finder {
			min: f["min"].as_f64().unwrap_or(0.0),
			max: f["max"].as_f64().unwrap_or(0.0),
			players: f["players"].as_f64().unwrap_or(5.0),
			players_max: f.get("playersMax").and_then(Value::as_f64).or(f["players"].as_f64()).unwrap_or(5.0),
		}),
	}
}

/// `buildJournal(inputs, codex)` on the JS shapes of the fixture.
fn journal(inputs: &Value, codex: &Value) -> V {
	let maps: Vec<InstanceMap> = pick(&[&inputs["client"]["instanceMaps"], &inputs["maps"], &inputs["instanceMaps"]]).as_array().map(|a| a.iter().map(instance_map).collect()).unwrap_or_default();
	let fv = &inputs["forever"];
	let frames = obj(pick(&[&fv["mapFrames"]["forever"], &inputs["frames"]]));
	let (fq, fo, fz) = (obj(&fv["quests"]), obj(&fv["objects"]), obj(&fv["zones"]));
	let fd = obj(&fv["dungeons"]);
	let jq: Vec<V> = pick(&[&inputs["journalQuests"], &inputs["journal_quests"]]).as_array().map(|a| a.iter().map(v).collect()).unwrap_or_default();
	let att = obj(pick(&[&inputs["attunementTable"], &inputs["attunements"]]));
	let c = JournalCodex {
		instances: obj(&codex["instances"]),
		quests: obj(&codex["quests"]),
		npcs: obj(&codex["npcs"]),
		items: obj(&codex["items"]),
		objects: obj(&codex["objects"]),
		factions: obj(&codex["factions"]),
		zones: obj(&codex["zones"]),
	};
	build_journal(
		&JournalInputs {
			maps: &maps,
			frames: &frames,
			fv_quests: &fq,
			fv_objects: &fo,
			fv_zones: &fz,
			fv_dungeons: &fd,
			journal_quests: &jq,
			attunement_table: &att,
			store_xp: &Default::default(),
			recorded_dungeons: &forge_guide::js::V::obj(),
			levels_table: &forge_guide::js::V::obj(),
		},
		&c,
	)
	.0
}

fn journal_json(inputs: &Value, codex: &Value) -> Value {
	plain(&journal(inputs, codex))
}

#[test]
fn maraudon_lists_rot_and_regret_with_its_existing_quest_facts() {
	// #2430: the water comes from Maraudon, but the outdoor giver/ender and an item without
	// an instance source do not place the quest there automatically. Facts from QuestieDB
	// 4dbb82440a27856f8dccf57094a5d792cdc7cc9b, src/corrections/Forever/traces/
	// foreverQuestTraces.lua and foreverQuestRelationTraces.lua (93404, 93594).
	// The relation is upstream's observed prerequisite, not a new hard-coded unlock rule.
	let mut c = codex();
	c["instances"]["maraudon"] = json!({ "name": "Maraudon", "map": 349 });
	c["quests"]["93404"] = json!({
		"title": "Rot and Regret", "level": 49, "pre": [93594],
		"start": { "npc": [254674] }, "end": { "npc": [254674] },
		"objectives": [{ "type": "kill", "id": 254674 }, { "type": "item", "id": 258296 }]
	});
	c["quests"]["93594"] = json!({
		"title": "Word of the Woods", "level": 43,
		"start": { "npc": [254578] }, "end": { "npc": [254674] }
	});
	c["npcs"]["254674"] = json!({ "name": "Woodwyrd" });
	c["items"]["258296"] = json!({ "name": "Vial of Earth Song Water" });
	let mut i = inputs();
	let before = journal_json(&i, &c);
	assert_eq!(ids(&before["dungeons"]["maraudon"]["quests"]), json!([]));
	let table: Value = serde_json::from_str(&std::fs::read_to_string(forge_addontest::run::root().join("data/codex/journal-quests.json")).unwrap()).unwrap();
	i["journalQuests"] = table["quests"].clone();
	let after = journal_json(&i, &c);
	let page = &after["dungeons"]["maraudon"];
	assert_eq!(ids(&page["quests"]), json!([93404]));
	let q = page_quest(page, 93404);
	assert_eq!(q["start"]["id"], 254674);
	assert_eq!(q["finish"]["id"], 254674);
	assert_eq!(
		q["objectives"],
		json!([
			{ "k": "kill", "id": 254674, "name": "Woodwyrd" },
			{ "k": "item", "id": 258296, "name": "Vial of Earth Song Water" }
		])
	);
	assert_eq!(q["chain"], json!([93594]));
	assert_eq!(page["chain"]["93594"]["title"], "Word of the Woods");
	for key in before["dungeons"].as_object().unwrap().keys().filter(|k| *k != "maraudon") {
		assert_eq!(after["dungeons"][key], before["dungeons"][key], "unrelated page {key}");
	}
}

#[test]
fn gnomeregan_lists_the_ring_follow_ups_for_both_sides() {
	// #4279: Gnome Improvement (Alliance) and Nogg's Ring Redo (Horde) follow Return of the Ring,
	// whose ring comes from Gnomeregan's Sparklematic; their givers, enders and objectives are in
	// Ironforge and Orgrimmar, so no rule places them and the hand-in guide left them out.
	// Facts from Forever's quest data (2947-2950).
	let mut c = codex();
	c["instances"]["gnomeregan"] = json!({ "name": "Gnomeregan", "map": 90 });
	c["quests"]["2948"] = json!({
		"title": "Gnome Improvement", "level": 35, "pre": [2947],
		"start": { "npc": [6826] }, "end": { "npc": [6826] },
		"objectives": [{ "type": "item", "id": 2842 }, { "type": "item", "id": 1206 }]
	});
	c["quests"]["2947"] = json!({
		"title": "Return of the Ring", "level": 34, "pre": [2945],
		"start": { "object": [142487] }, "end": { "npc": [6826] }
	});
	c["quests"]["2950"] = json!({
		"title": "Nogg's Ring Redo", "level": 35, "pre": [2949],
		"start": { "npc": [3412] }, "end": { "npc": [3412] },
		"objectives": [{ "type": "item", "id": 2842 }, { "type": "item", "id": 1206 }]
	});
	c["quests"]["2949"] = json!({
		"title": "Return of the Ring", "level": 34, "pre": [2945],
		"start": { "object": [142487] }, "end": { "npc": [3412] }
	});
	c["npcs"]["6826"] = json!({ "name": "Talvash del Kissel" });
	c["npcs"]["3412"] = json!({ "name": "Nogg" });
	c["items"]["2842"] = json!({ "name": "Silver Bar" });
	c["items"]["1206"] = json!({ "name": "Moss Agate" });
	let mut i = inputs();
	let before = journal_json(&i, &c);
	assert_eq!(ids(&before["dungeons"]["gnomeregan"]["quests"]), json!([]));
	let table: Value = serde_json::from_str(&std::fs::read_to_string(forge_addontest::run::root().join("data/codex/journal-quests.json")).unwrap()).unwrap();
	i["journalQuests"] = table["quests"].clone();
	let after = journal_json(&i, &c);
	let page = &after["dungeons"]["gnomeregan"];
	assert_eq!(ids(&page["quests"]), json!([2948, 2950]));
	for (id, giver, pre) in [(2948, 6826, 2947), (2950, 3412, 2949)] {
		let q = page_quest(page, id);
		assert_eq!(q["start"]["id"], giver, "giver of {id}");
		assert_eq!(q["finish"]["id"], giver, "ender of {id}");
		assert_eq!(q["chain"], json!([pre]), "lead-in of {id}");
	}
	for key in before["dungeons"].as_object().unwrap().keys().filter(|k| *k != "gnomeregan") {
		assert_eq!(after["dungeons"][key], before["dungeons"][key], "unrelated page {key}");
	}
}

fn num(x: f64) -> Value {
	if x.fract() == 0.0 && x.abs() < 1e15 {
		json!(x as i64)
	} else {
		json!(x)
	}
}

fn nums(list: &[f64]) -> Value {
	Value::Array(list.iter().map(|&x| num(x)).collect())
}

fn map_json(m: &InstanceMap) -> Value {
	json!({
		"id": num(m.id), "name": m.name, "raid": m.raid, "players": m.players.map(num), "area": m.area.map(num),
		"areas": nums(&m.areas), "inner": nums(&m.inner), "zones": nums(&m.zones),
		"corpse": m.corpse.as_ref().map(|c| json!({ "c": num(c.c), "x": num(c.x), "y": num(c.y) })),
	})
}

fn rows<R: FromIterator<(String, String)>>(list: &[&[(&str, &str)]]) -> Vec<R> {
	list.iter().map(|r| r.iter().map(|(k, x)| (k.to_string(), x.to_string())).collect()).collect()
}

fn ids(list: &Value) -> Value {
	Value::Array(list.as_array().unwrap().iter().map(|q| q["id"].clone()).collect())
}

fn page_quest(page: &Value, id: i64) -> Value {
	page["quests"].as_array().unwrap().iter().find(|q| q["id"] == id).cloned().unwrap_or_else(|| panic!("quest {id} not on the page"))
}

// ---------------------------------------------------------------------------
// Builder
// ---------------------------------------------------------------------------

#[test]
fn instancemapsof_instances_only_their_areas_inner_on_the_map_itself_the_zone_holding_the_entrance_the_corpse_point() {
	let maps: [&[(&str, &str)]; 3] = [
		&[("ID", "0"), ("MapName_lang", "Eastern Kingdoms"), ("InstanceType", "0"), ("CorpseMapID", "-1")],
		&[("ID", "70"), ("MapName_lang", "Uldaman"), ("InstanceType", "1"), ("AreaTableID", "1337"), ("CorpseMapID", "0"), ("Corpse_0", "-6060.5"), ("Corpse_1", "-2955"), ("MaxPlayers", "10")],
		&[("ID", "409"), ("MapName_lang", "Molten Core"), ("InstanceType", "2"), ("AreaTableID", "2717"), ("CorpseMapID", "0"), ("Corpse_0", "0"), ("Corpse_1", "0"), ("MaxPlayers", "40")],
	];
	let areas: [&[(&str, &str)]; 4] = [
		&[("ID", "1337"), ("AreaName_lang", "Uldaman"), ("ContinentID", "70"), ("ParentAreaID", "0")],
		&[("ID", "1338"), ("AreaName_lang", "Hall of the Keepers"), ("ContinentID", "70"), ("ParentAreaID", "1337")],
		&[("ID", "1517"), ("AreaName_lang", "Uldaman"), ("ContinentID", "0"), ("ParentAreaID", "3")],
		&[("ID", "2717"), ("AreaName_lang", "Molten Core"), ("ContinentID", "409"), ("ParentAreaID", "0")],
	];
	let out: Vec<Value> = instance_maps_of(rows(&maps).as_slice(), rows(&areas).as_slice()).iter().map(map_json).collect();
	assert_eq!(
		Value::Array(out),
		json!([
			{ "id": 70, "name": "Uldaman", "raid": false, "players": 10, "area": 1337, "areas": [1337, 1338, 1517], "inner": [1337, 1338], "zones": [3], "corpse": { "c": 0, "x": -6060.5, "y": -2955 } },
			{ "id": 409, "name": "Molten Core", "raid": true, "players": 40, "area": 2717, "areas": [2717], "inner": [2717], "zones": [], "corpse": null },
		])
	);
	// JS passed undefined for both; the Rust port takes slices, so no rows.
	assert!(instance_maps_of(&[], &[]).is_empty());
}

// Fitz, 2026-11-14 (the Dungeons hub's 50-60 band: "Missing game art for these zones"): Forever's Blackmaw Hold
// has no corpse point and nobody has recorded its door, so its page had no zone and its card no painting. The
// client's AreaTable names an open-world area after it (1216 "Blackmaw Hold" under Azshara, 16; build
// 1.60.1.70888), so the page takes Azshara as its zone. Alcaz Prison's name is on no outdoor area (Alcaz Island
// shares only a word, no evidence: the Drowned Reef is in Arathi, The Drowned City's door in Stranglethorn), so it
// stays without one.
#[test]
fn a_dungeon_without_an_entrance_takes_the_zone_the_clients_areas_name_it_in_blackmaw_hold_azshara() {
	let maps: [&[(&str, &str)]; 3] = [
		&[("ID", "1"), ("MapName_lang", "Kalimdor"), ("InstanceType", "0"), ("CorpseMapID", "-1")],
		&[("ID", "2974"), ("MapName_lang", "Blackmaw Hold"), ("InstanceType", "1"), ("AreaTableID", "16554"), ("CorpseMapID", "-1"), ("Corpse_0", "0"), ("Corpse_1", "0")],
		&[("ID", "2994"), ("MapName_lang", "Alcaz Prison"), ("InstanceType", "1"), ("AreaTableID", "0"), ("CorpseMapID", "-1"), ("Corpse_0", "0"), ("Corpse_1", "0")],
	];
	let areas: [&[(&str, &str)]; 7] = [
		&[("ID", "15"), ("AreaName_lang", "Dustwallow Marsh"), ("ContinentID", "1"), ("ParentAreaID", "0")],
		&[("ID", "16"), ("AreaName_lang", "Azshara"), ("ContinentID", "1"), ("ParentAreaID", "0")],
		&[("ID", "1216"), ("AreaName_lang", "Blackmaw Hold"), ("ContinentID", "1"), ("ParentAreaID", "16")],
		&[("ID", "2079"), ("AreaName_lang", "Alcaz Island"), ("ContinentID", "1"), ("ParentAreaID", "15")],
		&[("ID", "16554"), ("AreaName_lang", "Blackmaw Hold"), ("ContinentID", "2974"), ("ParentAreaID", "0")],
		&[("ID", "16620"), ("AreaName_lang", "Alcaz Prison"), ("ContinentID", "2994"), ("ParentAreaID", "0")],
		&[("ID", "17311"), ("AreaName_lang", "Blackmaw Grove"), ("ContinentID", "2974"), ("ParentAreaID", "16554")],
	];
	let found = instance_maps_of(rows(&maps).as_slice(), rows(&areas).as_slice());
	let out: Vec<Value> = found.iter().map(map_json).collect();
	assert_eq!(
		Value::Array(out.clone()),
		json!([
			{ "id": 2974, "name": "Blackmaw Hold", "raid": false, "players": null, "area": 16554, "areas": [1216, 16554, 17311], "inner": [16554, 17311], "zones": [16], "corpse": null },
			{ "id": 2994, "name": "Alcaz Prison", "raid": false, "players": null, "area": null, "areas": [16620], "inner": [16620], "zones": [], "corpse": null },
		])
	);
	let inst =
		|key: &str, name: &str, map: i64| json!({ "key": key, "name": name, "kind": "dungeon", "forever": true, "areaId": null, "map": map, "entrance": null, "levels": [50, 55, 59], "bosses": [] });
	let codex = json!({ "instances": { "blackmaw-hold": inst("blackmaw-hold", "Blackmaw Hold", 2974), "alcaz-prison": inst("alcaz-prison", "Alcaz Prison", 2994) } });
	let inputs = json!({
		"client": { "instanceMaps": out },
		"forever": { "zones": { "1445": { "id": 1445, "name": "Dustwallow Marsh", "areaId": 15, "type": 3 }, "1447": { "id": 1447, "name": "Azshara", "areaId": 16, "type": 3 } } },
	});
	let pages = journal_json(&inputs, &codex);
	let page = |k: &str| pages["dungeons"][k].clone();
	assert_eq!((page("blackmaw-hold")["zone"].clone(), page("blackmaw-hold")["zoneName"].clone()), (json!(1447), json!("Azshara")));
	assert_eq!(page("blackmaw-hold")["entrance"], Value::Null, "the zone, not a made-up door");
	assert_eq!((page("alcaz-prison")["zone"].clone(), page("alcaz-prison")["zoneName"].clone()), (Value::Null, Value::Null));
}

#[test]
fn zonepoint_the_preferred_zone_holding_the_point_else_the_frame_it_sits_nearest_the_middle_of_continents_skipped() {
	let frames = v(&json!({
		"1": { "c": 0, "left": 1000, "right": 0, "top": 1000, "bottom": 0 },
		"2": { "c": 0, "left": 600, "right": -400, "top": 1000, "bottom": 0 },
		"3": { "c": 0, "left": 30000, "right": -30000, "top": 30000, "bottom": -30000 },
		"4": { "c": 1, "left": 1000, "right": 0, "top": 1000, "bottom": 0 },
	}));
	// The Rust port returns (map, x, y); the JS object's `f` is always null.
	assert_eq!(zone_point(&frames, 0.0, 500.0, 100.0, &[]), Some((2.0, 50.0, 50.0)));
	assert_eq!(zone_point(&frames, 0.0, 500.0, 100.0, &[1.0]), Some((1.0, 90.0, 50.0)));
	assert_eq!(zone_point(&frames, 0.0, 5000.0, 5000.0, &[]), None);
}

fn quest_def(id: i64, faction: Value, pre: Value, pre_any: Value, objectives: Value) -> Value {
	json!({
		"id": id, "title": format!("Quest {id}"), "level": 60, "minLevel": 1, "faction": faction, "races": null, "classes": null,
		"start": { "npc": [14841], "object": [], "item": [] }, "end": { "npc": [14841], "object": [] },
		"objectives": objectives, "pre": pre, "preAny": pre_any, "rewards": [], "choices": [],
	})
}

#[test]
fn chainof_and_objectivesof() {
	// chainOf and objectivesOf are private in the Rust port (forge_data::codex::journal): their facts are checked
	// through build_journal, on quests filed under the Deadmines' area (1581) whose page carries their chain and
	// objectives.
	let (mut c, mut i) = (codex(), inputs());
	c["npcs"]["14841"] = json!({ "id": 14841, "name": "Rinling", "level": 55, "faction": null, "instance": null, "roles": [], "spawns": [{ "map": 1412, "x": 38, "y": 44.3, "f": "e" }] });
	c["npcs"]["1"] = json!({ "id": 1, "name": "Kresh", "level": 20, "faction": null, "instance": null, "roles": [], "spawns": [] });
	c["items"]["2"] = json!({ "id": 2, "name": "Deviate Hide", "quality": 1, "kind": "item", "sources": [] });
	c["objects"]["3"] = json!({ "id": 3, "name": "Ancient Chest", "spawns": [] });
	let mut add = |id: i64, faction: Value, pre: Value, pre_any: Value, objectives: Value, filed: Option<Value>| {
		c["quests"][id.to_string()] = quest_def(id, faction, pre, pre_any, objectives);
		if let Some(fq) = filed {
			i["forever"]["quests"][id.to_string()] = fq;
		}
	};
	let filed = || Some(json!({ "area": 1581, "source": ["questie-forever"] }));
	// Every prerequisite, depth first, oldest first; cycles stop.
	add(90031, Value::Null, json!([90032]), json!([]), json!([]), filed());
	add(90032, Value::Null, json!([90033]), json!([]), json!([]), None);
	add(90033, Value::Null, json!([90031]), json!([]), json!([]), None);
	// All of `pre`/`preAny` and each `preAny` alternative, not only the first (The Call to Command needs Duskwing
	// and The Corpulent One), and the breadcrumbs; the other side's are left out.
	add(6144, json!("H"), json!([6135, 6136]), json!([]), json!([]), Some(json!({ "area": 1581, "breadcrumbs": [5961], "source": ["questie-forever"] })));
	add(90044, Value::Null, json!([6135, 6136]), json!([]), json!([]), filed());
	add(6135, Value::Null, json!([6022]), json!([]), json!([]), None);
	add(6136, Value::Null, json!([]), json!([6042, 6133]), json!([]), None);
	add(6022, Value::Null, json!([]), json!([]), json!([]), None);
	add(6042, Value::Null, json!([]), json!([]), json!([]), None);
	add(6133, json!("A"), json!([]), json!([]), json!([]), None);
	add(5961, Value::Null, json!([]), json!([]), json!([]), None);
	add(
		90051,
		Value::Null,
		json!([]),
		json!([]),
		json!([{ "type": "item", "id": 2, "count": 20 }, { "type": "kill", "id": 1, "count": 1 }, { "type": "object", "id": 3 }, { "type": "event", "text": "Escort Muyoh" }]),
		filed(),
	);
	add(90052, Value::Null, json!([]), json!([]), json!([]), filed());
	let j = journal_json(&i, &c);
	let dm = &j["dungeons"]["deadmines"];
	assert_eq!(page_quest(dm, 90031)["chain"], json!([90033, 90032]));
	assert_eq!(page_quest(dm, 6144)["chain"], json!([6022, 6135, 6042, 6136, 5961]));
	assert_eq!(page_quest(dm, 90044)["chain"], json!([6022, 6135, 6042, 6133, 6136]));
	assert_eq!(
		page_quest(dm, 90051)["objectives"],
		json!([{ "k": "item", "id": 2, "n": 20, "name": "Deviate Hide" }, { "k": "kill", "id": 1, "name": "Kresh" }, { "k": "object", "id": 3, "name": "Ancient Chest" }, { "k": "event", "name": "Escort Muyoh" }]),
		"the facts, so each client composes the line in its language"
	);
	assert!(page_quest(dm, 90052)["objectives"].is_null());
}

#[test]
fn buildjournal_pages_with_quests_from_dungeonjournal_area_and_objectives_chains_rewards_bosses_with_tied_quests_entrances() {
	let j = journal_json(&inputs(), &codex());
	assert_eq!(j["meta"], json!({ "schema": 3, "counts": { "dungeons": 3, "quests": 5, "entrances": 2, "attunements": 3 } }));
	let wc = &j["dungeons"]["wailing-caverns"];
	assert_eq!(wc["zoneName"], "The Barrens");
	assert_eq!(wc["players"], 10);
	assert_eq!(json!([wc["minLevel"], wc["maxLevel"]]), json!([17, 24]));
	assert_eq!(ids(&wc["quests"]), json!([1486, 959, 914, 6981]), "level order; the hidden quest stays out");
	let qs = wc["quests"].as_array().unwrap();
	let (hides, docks, fang, shard) = (&qs[0], &qs[1], &qs[2], &qs[3]);
	assert_eq!(hides["objectives"], json!([{ "k": "item", "id": 6443, "n": 20, "name": "Deviate Hide" }]));
	assert_eq!(hides["shareable"], true);
	assert_eq!(
		hides["rewards"],
		json!({
			"items": [{ "id": 6480, "name": "Slick Deviate Leggings", "quality": 2, "choice": true }, { "id": 918, "name": "Deviate Hide Pack", "quality": 1, "choice": true }],
			"xp": 1600, "money": 1800, "rep": [],
		})
	);
	assert_eq!(hides["start"], json!({ "kind": "npc", "id": 5767, "name": "Nalpak", "map": 1413, "x": 46, "y": 35.7, "f": "e", "inside": false }));
	assert_eq!(docks["title"], "Trouble at the Docks", "a quest filed under the area, not in DungeonJournal");
	let docks_obj: Vec<Value> = docks["objectives"].as_array().unwrap().iter().map(|o| json!([o["k"], o["name"]])).collect();
	assert_eq!(Value::Array(docks_obj), json!([["kill", "Kresh"]]));
	assert_eq!(docks["start"]["name"], "Tonga Runetotem");
	assert_eq!(fang["faction"], "H");
	assert_eq!(fang["chain"], json!([1490]));
	assert_eq!(fang["rewards"]["rep"], json!([{ "faction": 81, "name": "Thunder Bluff", "value": 250 }]));
	assert_eq!(shard["inside"], true);
	assert_eq!(shard["startItem"], json!({ "id": 10441, "name": "Glowing Shard" }));
	assert_eq!(shard["shareable"], false);
	let chain_keys: Vec<&str> = wc["chain"].as_object().unwrap().keys().map(String::as_str).collect();
	assert_eq!(chain_keys, vec!["1490"]);
	assert_eq!(wc["chain"]["1490"]["start"]["name"], "Tonga Runetotem");
	let bosses: Vec<Value> = wc["bosses"]
		.as_array()
		.unwrap()
		.iter()
		.map(|b| {
			let tied: Vec<String> = b["quests"]
				.as_array()
				.unwrap()
				.iter()
				.map(|t| format!("{}:{}{}", t["id"], text(&t["how"]), if truthy(&t["item"]) { format!(":{}", text(&t["itemName"])) } else { String::new() }))
				.collect();
			json!([b["order"], b["name"], b["level"], tied])
		})
		.collect();
	assert_eq!(
		Value::Array(bosses),
		json!([
			[1, "Lady Anacondra", 20, ["914:item:Gem of Anacondra"]],
			[2, "Kresh", 20, ["959:kill"]],
			[3, "Lord Cobrahn", 20, ["914:item:Gem of Cobrahn"]],
			[4, "Mutanus the Devourer", 22, ["6981:starts:Glowing Shard"]],
		])
	);
	let dm = &j["dungeons"]["deadmines"];
	assert_eq!(dm["entrance"], json!({ "map": 1436, "x": 42.5, "y": 71.7, "f": null }), "the client's corpse point, on its zone");
	let dm_quests: Vec<Value> = dm["quests"].as_array().unwrap().iter().map(|q| json!([q["id"], q["chain"]])).collect();
	assert_eq!(Value::Array(dm_quests), json!([[166, [155]]]));
	assert_eq!(dm["chain"]["155"]["title"], "The Defias Brotherhood");
	let dm_bosses: Vec<Value> = dm["bosses"].as_array().unwrap().iter().map(|b| b["name"].clone()).collect();
	assert_eq!(Value::Array(dm_bosses), json!(["Edwin VanCleef"]), "trash is not a boss");
	let bh = &j["dungeons"]["blackmaw-hold"];
	assert_eq!(bh["forever"], true);
	assert_eq!(json!([bh["quests"], bh["bosses"], bh["entrance"]]), json!([[], [], null]));
}

// Fitz (2026-11-07): Ruins of Lordaeron never showed under "For your level" past 15. Forever's own instances have
// bosses with no level, so the range came out as one level (15-15). With no boss level above the minimum, the top
// of the range is its quests' highest level; a range the bosses give stays.
#[test]
fn buildjournal_an_instance_whose_bosses_give_no_level_above_its_minimum_takes_its_quests_highest_level() {
	let mut c = codex();
	c["instances"]["wailing-caverns"]["levels"] = json!([10, 17, 17]);
	let one = journal_json(&inputs(), &c);
	assert_eq!(json!([one["dungeons"]["wailing-caverns"]["minLevel"], one["dungeons"]["wailing-caverns"]["maxLevel"]]), json!([17, 22]), "its quests reach 22");
	let j = journal_json(&inputs(), &codex());
	assert_eq!(json!([j["dungeons"]["wailing-caverns"]["minLevel"], j["dungeons"]["wailing-caverns"]["maxLevel"]]), json!([17, 24]), "the bosses' range stays");
	assert_eq!(json!([j["dungeons"]["blackmaw-hold"]["minLevel"], j["dungeons"]["blackmaw-hold"]["maxLevel"]]), json!([55, 60]), "no quests: as it was");
}

fn copper_quest(id: i64, title: &str) -> Value {
	json!({
		"id": id, "title": title, "level": 60, "minLevel": 1, "faction": null, "races": null, "classes": null,
		"start": { "npc": [14841], "object": [], "item": [] }, "end": { "npc": [14841], "object": [] },
		"objectives": [{ "type": "item", "id": 4363, "count": null, "text": "Copper Modulator" }], "pre": [], "preAny": [], "rewards": [], "choices": [],
	})
}

#[test]
fn buildjournal_kp_s_report_a_game_event_s_quest_the_darkmoon_faire_s_copper_modulator_is_on_no_page_through_an_item_that_drops_inside() {
	let (mut c, mut i) = (codex(), inputs());
	// Copper Modulator: here only Sneed's Shredder in the Deadmines drops it.
	c["npcs"]["642"] = json!({ "id": 642, "name": "Sneed's Shredder", "level": 20, "faction": null, "instance": "deadmines", "roles": [], "spawns": [] });
	c["npcs"]["14841"] = json!({ "id": 14841, "name": "Rinling", "level": 55, "faction": null, "instance": null, "roles": [], "spawns": [{ "map": 1412, "x": 38, "y": 44.3, "f": "e" }] });
	c["items"]["4363"] = json!({ "id": 4363, "name": "Copper Modulator", "quality": 1, "kind": "item", "sources": [{ "type": "drop", "npc": 642, "instance": "deadmines", "chance": 0.54 }] });
	c["quests"]["7894"] = copper_quest(7894, "Copper Modulator");
	i["forever"]["quests"]["7894"] = json!({ "event": 5, "repeatable": true, "source": ["pfquest", "questie-forever"] });
	c["quests"]["90001"] = copper_quest(90001, "Spare Parts");
	c["quests"]["90002"] = copper_quest(90002, "Filed Under the Mines");
	i["forever"]["quests"]["90002"] = json!({ "area": 1581, "event": 86, "source": ["questie-forever"] });
	let j = journal_json(&i, &c);
	let pages = j["dungeons"].as_object().unwrap();
	let on = |id: i64| -> Vec<&str> { pages.iter().filter(|(_, p)| p["quests"].as_array().unwrap().iter().any(|q| q["id"] == id)).map(|(k, _)| k.as_str()).collect() };
	assert_eq!(on(7894), Vec::<&str>::new(), "the Faire ticket turn-in is on no page");
	assert_eq!(on(90001), vec!["deadmines"], "without an event the same item ties the quest to the Deadmines");
	assert_eq!(on(90002), vec!["deadmines"], "an event quest filed under the instance stays");
}

#[test]
fn buildjournal_a_stray_drop_only_the_forever_item_lists_record_it_under_5_a_quest_drop_does() {
	let (mut c, i) = (codex(), inputs());
	c["npcs"]["16014"] = json!({ "id": 16014, "name": "Mux Manascrambler", "level": 60, "faction": null, "instance": null, "roles": [], "spawns": [{ "map": 1446, "x": 52, "y": 28, "f": "e" }] });
	c["npcs"]["642"] = json!({ "id": 642, "name": "Sneed's Shredder", "level": 20, "faction": null, "instance": "deadmines", "roles": [], "spawns": [] });
	let item = |id: i64, name: &str, from: Value, chance: f64| json!({ "id": id, "name": name, "quality": 1, "kind": "item", "sources": [{ "type": "drop", "npc": 642, "instance": "deadmines", "chance": chance, "from": from }] });
	c["items"]["16203"] = item(16203, "Greater Eternal Essence", json!(["web"]), 1.2);
	c["items"]["90010"] = item(90010, "Shredder Gear", json!(["questie", "pfquest", "web"]), 1.2);
	c["items"]["90011"] = item(90011, "Shredder Plate", json!(["web"]), 40.0);
	let quest = |id: i64, title: &str, item_id: i64| {
		json!({
			"id": id, "title": title, "level": 60, "minLevel": 55, "faction": null, "races": null, "classes": null,
			"start": { "npc": [16014], "object": [], "item": [] }, "end": { "npc": [16014], "object": [] },
			"objectives": [{ "type": "item", "id": item_id, "count": 4 }], "pre": [], "preAny": [], "rewards": [], "choices": [],
		})
	};
	c["quests"]["8921"] = quest(8921, "The Ectoplasmic Distiller", 16203);
	c["quests"]["90012"] = quest(90012, "Gears", 90010);
	c["quests"]["90013"] = quest(90013, "Plates", 90011);
	let j = journal_json(&i, &c);
	let dm: Vec<Value> = j["dungeons"]["deadmines"]["quests"].as_array().unwrap().iter().map(|q| q["id"].clone()).collect();
	assert!(!dm.contains(&json!(8921)), "the essence a boss drops 1.2% of the time on Forever's list ties nothing");
	assert!(dm.contains(&json!(90012)), "a drop QuestieDB or pfQuest records does");
	assert!(dm.contains(&json!(90013)), "and a common one only Forever's lists record");
}

// The #1380 sweep: a quest an object inside the instance starts (Gnomeregan's Sparklematic 5200, Uldaman's
// Discs of Norgannon) came out with `inside` false, so its card never said "Picked up inside the dungeon".
// Forever's objects list the instance maps they stand in: an unplaced one of this instance's map starts it
// inside; one with a place outside stays as it was.
#[test]
fn buildjournal_a_quest_an_unplaced_object_of_the_instance_starts_is_picked_up_inside() {
	let (mut c, mut i) = (codex(), inputs());
	c["objects"]["90020"] = json!({ "id": 90020, "name": "Sparklematic", "spawns": [] });
	c["objects"]["90021"] = json!({ "id": 90021, "name": "Wanted Poster", "spawns": [{ "map": 1413, "x": 46, "y": 36, "f": "e" }] });
	let quest = |id: i64, title: &str, object: i64| {
		json!({
			"id": id, "title": title, "level": 20, "minLevel": 15, "faction": null, "races": null, "classes": null,
			"start": { "npc": [], "object": [object], "item": [] }, "end": { "npc": [], "object": [object] },
			"objectives": [], "pre": [], "preAny": [], "rewards": [], "choices": [],
		})
	};
	c["quests"]["90022"] = quest(90022, "Sparkle", 90020);
	c["quests"]["90023"] = quest(90023, "Wanted", 90021);
	i["forever"]["quests"]["90022"] = json!({ "area": 718 });
	i["forever"]["quests"]["90023"] = json!({ "area": 718 });
	i["forever"]["objects"] = json!({ "90020": { "instances": [43] }, "90021": { "instances": [43] } });
	let j = journal_json(&i, &c);
	let wc = &j["dungeons"]["wailing-caverns"];
	let sparkle = page_quest(wc, 90022);
	assert_eq!(json!([sparkle["inside"], sparkle["start"]["inside"]]), json!([true, true]), "{sparkle}");
	let wanted = page_quest(wc, 90023);
	assert_eq!(json!([wanted["inside"], wanted["start"]["inside"]]), json!([false, false]), "placed outside: {wanted}");
}

// The dungeon sweep's 'handin-missed' / 'quest-dropped' findings: turn-ins at NPCs and objects that stand only inside
// an instance (Commander Gor'shak in Blackrock Depths, the Altar of Hakkar in the Sunken Temple) and a giver
// inside (the Hall of Thanes' Ghostly Attendant) carried no `inside`, so the hand-in guide filed them as turned
// in nowhere known. An unplaced NPC the Codex puts in this instance, or an unplaced object listing its map,
// marks the start or the finish inside; an NPC of another instance does not.
#[test]
fn buildjournal_a_giver_or_turn_in_npc_or_object_that_stands_inside_the_instance_is_marked_inside() {
	let (mut c, mut i) = (codex(), inputs());
	c["npcs"]["90030"] = json!({ "id": 90030, "name": "Ghostly Attendant", "level": 20, "faction": null, "instance": "wailing-caverns", "roles": [], "spawns": [] });
	c["npcs"]["90031"] = json!({ "id": 90031, "name": "Gor'shak", "level": 20, "faction": null, "instance": "wailing-caverns", "roles": [], "spawns": [] });
	c["npcs"]["90032"] = json!({ "id": 90032, "name": "Elsewhere", "level": 20, "faction": null, "instance": "deadmines", "roles": [], "spawns": [] });
	c["npcs"]["90033"] = json!({ "id": 90033, "name": "Outside Giver", "level": 20, "faction": null, "instance": null, "roles": [], "spawns": [{ "map": 1413, "x": 46, "y": 36, "f": "e" }] });
	c["objects"]["90034"] = json!({ "id": 90034, "name": "Altar", "spawns": [] });
	let quest = |id: i64, title: &str, start: Value, end: Value| {
		json!({
			"id": id, "title": title, "level": 20, "minLevel": 15, "faction": null, "races": null, "classes": null,
			"start": start, "end": end, "objectives": [], "pre": [], "preAny": [], "rewards": [], "choices": [],
		})
	};
	let npc = |n: i64| json!({ "npc": [n], "object": [], "item": [] });
	c["quests"]["90035"] = quest(90035, "An Ancient Grudge", npc(90030), json!({ "npc": [90030], "object": [] }));
	c["quests"]["90036"] = quest(90036, "Gor'shak", npc(90033), json!({ "npc": [90031], "object": [] }));
	c["quests"]["90037"] = quest(90037, "Into the Depths", npc(90033), json!({ "npc": [], "object": [90034] }));
	c["quests"]["90038"] = quest(90038, "Elsewhere", npc(90033), json!({ "npc": [90032], "object": [] }));
	for id in [90035, 90036, 90037, 90038] {
		i["forever"]["quests"][id.to_string()] = json!({ "area": 718 });
	}
	i["forever"]["objects"] = json!({ "90034": { "instances": [43] } });
	let j = journal_json(&i, &c);
	let wc = &j["dungeons"]["wailing-caverns"];
	let at = |id: i64| {
		let q = page_quest(wc, id);
		json!([q["inside"], q["start"]["inside"], q["finish"]["inside"]])
	};
	assert_eq!(at(90035), json!([true, true, true]), "given and turned in inside");
	assert_eq!(at(90036), json!([false, false, true]), "turned in inside");
	assert_eq!(at(90037), json!([false, false, true]), "an object of the instance's map");
	assert_eq!(at(90038), json!([false, false, false]), "an NPC of another instance");
}

#[test]
fn buildjournal_tolerates_missing_inputs_emitjournal_writes_one_file_of_summaries_and_page_sources() {
	assert_eq!(journal_json(&json!({}), &json!({}))["dungeons"], json!({}));
	let file = emit_journal(&journal(&inputs(), &codex()));
	// The Rust emit_journal returns the one file's text; its name, Dungeons1.lua, is given to the pack writer, which
	// lists it among the pack's files.
	let p = write_codex_pack(&codex(), &CodexOpts { extra_files: vec![("Dungeons1.lua".into(), file.clone())], ..Default::default() });
	assert!(p.files.iter().any(|f| f.ends_with("Dungeons1.lua")));
	assert!(is_match(&file, r"(?m)^local D = Polestar and Polestar\.Dungeons$"));
	assert!(is_match(&file, r#"\["wailing-caverns"\]="return \{"#));
	let empty = emit_journal(&journal(&json!({}), &json!({})));
	let p = write_codex_pack(&codex(), &CodexOpts { extra_files: vec![("Dungeons1.lua".into(), empty)], ..Default::default() });
	assert!(p.files.iter().any(|f| f.ends_with("Dungeons1.lua")));
}

// ---------------------------------------------------------------------------
// Runtime
// ---------------------------------------------------------------------------

fn pack() -> CodexPack {
	let text = emit_journal(&journal(&inputs(), &codex()));
	write_codex_pack(&codex(), &CodexOpts { extra_files: vec![("Dungeons1.lua".into(), text)], ..Default::default() })
}

const FILES: [&str; 3] = ["Core/Core.xml", "Lookup/Lookup.xml", "Dungeons/Dungeons.xml"];

fn run_with(script: &str, with_pack: bool) -> Value {
	let pack = if with_pack { Some(pack()) } else { None };
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: pack.as_ref().map(|p| p.stub_lua.clone()).unwrap_or_default(),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: format!("stub.login()\nlocal D = Polestar.Dungeons\n{script}"),
		..Default::default()
	})
	.remove(0)
}

fn run(script: &str) -> Value {
	run_with(script, true)
}

#[test]
fn runtime_loads_on_demand_list_in_level_order_from_summaries_get_entrance() {
	let out = run(r#"
local before = D.Meta() ~= nil
local ok = D.Load()
local list = {}
for _, d in ipairs(D.List()) do list[#list + 1] = { d.key, d.minLevel, d.quests.A, d.quests.H, d.bosses, d.forever, d.zoneName or false } end
local wc = D.Get("wailing-caverns")
emit({ before = before, ok = ok, list = list, wc = { wc.name, wc.players, wc.entrance.map, wc.entrance.x }, entrance = { D.Entrance("deadmines") },
	none = D.Get("nowhere") == nil, find = D.Find("wailing") })"#);
	assert_eq!(out["before"], false);
	assert_eq!(out["ok"], true);
	assert_eq!(out["list"], json!([["deadmines", 17, 1, 0, 1, false, "Westfall"], ["wailing-caverns", 17, 3, 4, 4, false, "The Barrens"], ["blackmaw-hold", 55, 0, 0, 0, true, false],]));
	assert_eq!(out["wc"], json!(["Wailing Caverns", 10, 1413, 46]));
	assert_eq!(out["entrance"], json!([1436, 42.5, 71.7]));
	assert_eq!(out["none"], true);
	assert_eq!(out["find"], "wailing-caverns");
}

#[test]
fn runtime_quests_by_faction_with_every_field_a_card_needs_quest_resolves_chain_quests_bosses_with_tied_quests() {
	let out = run(r#"
local function ids(list) local t = {} for i, q in ipairs(list) do t[i] = q.id end return t end
local fang = D.Quest("wailing-caverns", 914)
local items = {}
for i, it in ipairs(fang.rewards.items) do items[i] = { it.id, it.name, it.quality, it.choice } end
local pre = D.Quest("wailing-caverns", fang.chain[1])
local bosses = {}
for _, b in ipairs(D.Bosses("wailing-caverns")) do
	local t = {}
	for _, q in ipairs(b.quests) do t[#t + 1] = q.id .. ":" .. q.how end
	bosses[#bosses + 1] = { b.order, b.name, b.level, t }
end
local shard = D.Quest("wailing-caverns", 6981)
emit({ all = ids(D.Quests("wailing-caverns")), a = ids(D.Quests("wailing-caverns", "A")), h = ids(D.Quests("wailing-caverns", "H")),
	fang = { fang.title, fang.level, fang.minLevel, fang.faction, fang.shareable, D.ObjectiveText(fang), fang.start.name, fang.start.map, fang.finish.name,
		fang.rewards.xp, fang.rewards.money, fang.rewards.rep[1].name, fang.rewards.rep[1].value }, items = items,
	pre = { pre.title, pre.start.name, pre.start.x }, shard = { shard.inside, shard.startItem.name, shard.start.kind }, bosses = bosses,
	missing = D.Quest("wailing-caverns", 1) == nil, noPage = #D.Quests("nowhere") })"#);
	assert_eq!(out["all"], json!([1486, 959, 914, 6981]));
	assert_eq!(out["a"], json!([1486, 959, 6981]));
	assert_eq!(out["h"], json!([1486, 959, 914, 6981]));
	assert_eq!(
		out["fang"],
		json!(["Leaders of the Fang", 22, 18, "H", true, "Collect Gem of Cobrahn\nCollect Gem of Anacondra", "Nara Wildmane", 1456, "Nara Wildmane", 2350, 3500, "Thunder Bluff", 250])
	);
	assert_eq!(out["items"], json!([[6505, "Crescent Staff", 3, true], [6504, "Wingblade", 3, true]]));
	assert_eq!(out["pre"], json!(["Nara Wildmane", "Tonga Runetotem", 52.2]));
	assert_eq!(out["shard"], json!([true, "Glowing Shard", "item"]));
	assert_eq!(
		out["bosses"],
		json!([[1, "Lady Anacondra", 20, ["914:item"]], [2, "Kresh", 20, ["959:kill"]], [3, "Lord Cobrahn", 20, ["914:item"]], [4, "Mutanus the Devourer", 22, ["6981:starts"]]])
	);
	assert_eq!(out["missing"], true);
	assert_eq!(out["noPage"], 0);
}

#[test]
fn runtime_another_language_reads_the_objective_line_in_its_own_words_and_names() {
	let pack = pack();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{}\n{}", pack.stub_lua, fake_locale("itIT", &[("Collect %s", "Raccogli %s")])),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: r#"stub.login()
local D = Polestar.Dungeons
Polestar.Names.AddChunk("itIT", "item", 5423, 5423, "\n5423\tGemma di Cobrahn\n")
local fang = D.Quest("wailing-caverns", 914)
local ids = {}
for i, o in ipairs(fang.objectives) do ids[i] = o.id end
Polestar.Names.AddChunk("itIT", "objective", 777, 777, "\n777\tScorta$B$Bil mercante%2C $N.\n")
emit({ D.ObjectiveText(fang), ids, D.ObjectiveText({ id = 777, objectives = { { k = "event", name = "Escort the merchant" } } }) })"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	let line = if truthy(&out[0]) { text(&out[0]) } else { text(&out[1]) };
	assert!(is_match(line, r"^Raccogli "), "the template is the client language's");
	assert!(is_match(text(&out[2]), r"^Scorta il mercante, [^$]*\.$"), "an event reads the quest's own summary, its tokens filled: {}", out[2]);
}

#[test]
fn runtime_open_fires_show_dungeon_guideto_and_guidetopoint_set_the_arrow_an_entrance_is_a_trip_the_setting_stops_it_without_the_pack_it_says_why() {
	let out = run(r#"
local nav, trips = {}, {}
Polestar.Nav = {
	SetTarget = function(map, x, y, label) nav[#nav + 1] = { map, x, y, label } return true end,
	StartTrip = function(t, name, label, ends) trips[#trips + 1] = { name, label, ends } end,
}
local fired = {}
Polestar.On("SHOW_DUNGEON", function(key) fired[#fired + 1] = key or "home" end)
D.Open("deadmines")
D.Open()
local g1 = D.GuideTo("wailing-caverns")
local g2 = D.GuideToPoint(D.Quest("wailing-caverns", 1486).start)
local g3 = D.GuideTo("blackmaw-hold")
Polestar.Set("dungeons.enabled", false)
local opened = D.Open("deadmines")
local ok, reason = D.Load()
emit({ fired = fired, nav = nav, trips = trips, g = { g1, g2, g3 }, opened = opened, reason = reason, list = #D.List() })"#);
	assert_eq!(out["fired"], json!(["deadmines", "home"]));
	assert_eq!(out["nav"], json!([[1413, 46, 36.4, "Wailing Caverns"], [1413, 46, 35.7, "Nalpak"]]));
	assert_eq!(out["trips"], json!([["Wailing Caverns", "Dungeon", "instance"]]), "the entrance is a trip that ends through the portal (#1686); the giver a plain point");
	assert_eq!(out["g"], json!([true, true, false]));
	assert_eq!(out["opened"], false);
	assert_eq!(out["reason"], "off");
	assert_eq!(out["list"], 0);
	let none = run_with("local ok, reason = D.Load(); emit({ ok = ok, reason = reason, list = #D.List() })", false);
	assert_eq!(none["ok"], false);
	assert!(none["reason"].is_string());
	assert_eq!(none["list"], 0);
}

// WorldFloor (the world gate's Wetlands door walks): the Excavation Site's door lies in the hillside 100 yd over Thelgen
// Rock, and the arrow's walk to it without a height ended in the cave. An entrance's z (the curated table's door
// floor, forge-data instances.rs) rides into the journal's page and goes to the arrow with the point (Nav.SetTarget's
// z); an entrance without one sets none.
#[test]
fn an_entrance_s_door_floor_rides_into_the_journal_and_the_arrow_to_it() {
	let mut c = codex();
	c["instances"]["wailing-caverns"]["entrance"]["z"] = json!(-90.5);
	let j = journal_json(&inputs(), &c);
	assert_eq!(j["dungeons"]["wailing-caverns"]["entrance"]["z"], json!(-90.5));
	assert!(j["dungeons"]["deadmines"]["entrance"].get("z").is_none(), "none without one");
	let out = run(r#"
local nav = {}
Polestar.Nav = {
	SetTarget = function(map, x, y, label, f, stop, z) nav[#nav + 1] = { label, z or false } return true end,
	StartTrip = function() end,
}
D.GuideToPoint({ map = 1437, x = 50.7, y = 61.1, z = 140 }, "Excavation Site: Wetlands", "dungeon")
D.GuideToPoint({ map = 1413, x = 46, y = 36.4 }, "Wailing Caverns", "dungeon")
emit(nav)"#);
	assert_eq!(out, json!([["Excavation Site: Wetlands", 140], ["Wailing Caverns", false]]));
}

// #3348: Blackrock Mountain has a door on each side, open to both factions, and the arrow sent everyone to the Searing
// Gorge one: a player in Burning Steppes walked through the mountain, out of that door and back in. An entrance's other
// doors (the curated table's `doors`, forge-data instances.rs) ride into the journal, and Dungeons.Entrance, Get and
// GuideTo take the door nearest the player on their continent; off the continent, the main door.
#[test]
fn the_arrow_takes_the_entrance_door_nearer_the_player_3348() {
	let mut c = codex();
	c["instances"]["deadmines"]["entrance"] = json!({ "map": 1436, "x": 42.5, "y": 71.7, "f": null, "doors": [{ "map": 1436, "x": 60, "y": 20 }] });
	let j = journal_json(&inputs(), &c);
	assert_eq!(j["dungeons"]["deadmines"]["entrance"]["doors"], json!([{ "map": 1436, "x": 60, "y": 20 }]));
	assert!(j["dungeons"]["wailing-caverns"]["entrance"].get("doors").is_none(), "none without one");
	let text = emit_journal(&journal(&inputs(), &c));
	let pack = write_codex_pack(&c, &CodexOpts { extra_files: vec![("Dungeons1.lua".into(), text)], ..Default::default() });
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: pack.stub_lua.clone(),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: r#"stub.login()
local D, w = Polestar.Dungeons, stub.world
w.addMap(1436, { name = "Westfall", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1413, { name = "The Barrens", c = 1, left = 1500, right = -1500, top = 500, bottom = -1500 })
D.Load()
local nav = {}
Polestar.Nav = {
	SetTarget = function(map, x, y, label) nav[#nav + 1] = { map, x, y } return true end,
	StartTrip = function() end,
}
local function at(map, x, y) w.moveTo(map, x, y) return { D.Entrance("deadmines") } end
local near = at(1436, 58, 22)
local get = D.Get("deadmines").entrance
D.GuideTo("deadmines")
local main = at(1436, 44, 70)
local away = at(1413, 60, 20)
emit({ near = near, get = { get.map, get.x, get.y }, main = main, away = away, nav = nav })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["near"], json!([1436, 60, 20]), "beside the other door: that door");
	assert_eq!(out["get"], json!([1436, 60, 20]), "the page's entrance too");
	assert_eq!(out["nav"], json!([[1436, 60, 20]]), "and the arrow");
	assert_eq!(out["main"], json!([1436, 42.5, 71.7]), "beside the main door: the main door");
	assert_eq!(out["away"], json!([1436, 42.5, 71.7]), "on another continent: the main door");
}

// #5460: Dire Maul's wings each have their own portal in the courtyard (East 64.8,30.0, West 60.3,30.1, North
// 62.7,24.9), and Lookup sent every Dire Maul target to one point by the North portal: Lethtendris's Web pointed there,
// though Lethtendris is behind the East portal. The doors carry their wing, the Codex's NPCs and objects theirs
// (entrances.json `wings`, from CMaNGOS classic-db's spawns), and every target goes to its wing's door, from wherever
// the player stands; a target in no known wing (A Dusty Tome lies in all three) goes to the nearest door.
#[test]
fn a_dire_maul_target_goes_to_its_wing_s_door_an_unknown_one_to_the_nearest_5460() {
	let mut c = codex();
	c["frames"]["1444"] = json!({ "c": 1, "left": 5441.667, "right": -1508.333, "top": -2366.667, "bottom": -7000 });
	c["zones"]["1444"] = json!({ "id": 1444, "name": "Feralas" });
	c["instances"]["dire-maul"] = json!({
		"key": "dire-maul", "name": "Dire Maul", "kind": "dungeon", "forever": false, "areaId": 2557, "map": 429, "levels": [54, 55, 60],
		"entrance": { "map": 1444, "x": 62.3, "y": 25.5, "f": null, "doors": [
			{ "map": 1444, "x": 64.8, "y": 30, "wing": "east" },
			{ "map": 1444, "x": 60.3, "y": 30.1, "wing": "west" },
			{ "map": 1444, "x": 62.7, "y": 24.9, "wing": "north" },
		] },
		"bosses": [{ "name": "Lethtendris", "npc": 14327, "items": [18426] }, { "name": "King Gordok", "npc": 11501, "items": [] }],
	});
	let boss = |id: u32, name: &str, wing: &str| json!({ "id": id, "name": name, "level": 60, "levelMax": null, "faction": null, "rare": false, "elite": true, "boss": true, "instance": "dire-maul", "wing": wing, "roles": [], "spawns": [] });
	c["npcs"]["14327"] = boss(14327, "Lethtendris", "east");
	c["npcs"]["11501"] = boss(11501, "King Gordok", "north");
	c["npcs"]["7877"] = json!({ "id": 7877, "name": "Latronicus Moonspear", "level": 62, "levelMax": null, "faction": "A", "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": [{ "map": 1444, "x": 30.4, "y": 46.2, "f": "e" }] });
	c["objects"]["179548"] = json!({ "id": 179548, "name": "A Dusty Tome", "treasure": false, "instance": "dire-maul", "spawns": [] });
	c["items"]["18426"] = json!({ "id": 18426, "name": "Lethtendris's Web", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [{ "type": "drop", "npc": 14327, "chance": 100, "instance": "dire-maul", "from": ["curated"] }] });
	c["quests"]["7488"] = json!({
		"id": 7488, "title": "Lethtendris's Web", "level": 57, "minLevel": 54, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [7877], "object": [], "item": [] }, "end": { "npc": [7877], "object": [] },
		"objectives": [{ "type": "item", "id": 18426, "count": 1 }], "pre": [], "zone": 1444, "rewards": [], "choices": [], "preAny": [],
	});
	let text = emit_journal(&journal(&inputs(), &c));
	let pack = write_codex_pack(&c, &CodexOpts { extra_files: vec![("Dungeons1.lua".into(), text)], ..Default::default() });
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: pack.stub_lua.clone(),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: r#"stub.login()
local D, L, w = Polestar.Dungeons, Polestar.Lookup, stub.world
w.addMap(1444, { name = "Feralas", c = 1, left = 5441.667, right = -1508.333, top = -2366.667, bottom = -7000 })
w.level, w.faction = 57, "Alliance"
D.Load()
local function pt(p) return p and { p.map, p.x, p.y } or false end
local function goal(def, t)
	for _, s in ipairs(def and def.steps or {}) do
		for _, g in ipairs(s.goals) do if g.t == t then return g end end
	end
end
local out = {}
for _, at in ipairs({ { "west", 60.4, 30.3 }, { "north", 62.6, 25 } }) do
	w.moveTo(1444, at[2], at[3])
	out[at[1]] = {
		web = pt(goal(L.BuildGuide("quest", 7488), "collect")),
		drop = pt(goal(L.BuildGuide("item", 18426), "goto")),
		lethtendris = pt(D.InsideEntrance("npc", 14327)),
		gordok = pt(D.InsideEntrance("npc", 11501)),
		tome = pt(D.InsideEntrance("object", 179548)),
		east = { D.Entrance("dire-maul", "east") },
	}
end
emit(out)"#
			.into(),
		..Default::default()
	})
	.remove(0);
	let (east, west, north) = (json!([1444, 64.8, 30]), json!([1444, 60.3, 30.1]), json!([1444, 62.7, 24.9]));
	for at in ["west", "north"] {
		let o = &out[at];
		assert_eq!(o["web"], east, "from the {at} portal, Lethtendris's Web: the East door: {out}");
		assert_eq!(o["drop"], east, "the web's drop row: the East door: {out}");
		assert_eq!(o["lethtendris"], east, "{out}");
		assert_eq!(o["east"], east, "{out}");
		assert_eq!(o["gordok"], north, "a North boss: the North door, from the {at} portal: {out}");
	}
	assert_eq!(out["west"]["tome"], west, "in no known wing: the nearest door: {out}");
	assert_eq!(out["north"]["tome"], north, "{out}");
}

#[test]
fn runtime_only_the_open_page_is_decoded_timing_in_the_harness() {
	let out = run(r#"
D.Load()
local t0 = os.clock()
local list = D.List()
local t1 = os.clock()
local q = D.Quests("wailing-caverns", "H")
local b = D.Bosses("wailing-caverns")
local t2 = os.clock()
local same = D.Quests("wailing-caverns") == D.Quests("wailing-caverns")
emit({ list = #list, quests = #q, bosses = #b, listMs = (t1 - t0) * 1000, pageMs = (t2 - t1) * 1000 })"#);
	assert_eq!(out["list"], 3);
	assert_eq!(out["quests"], 4);
	let (list_ms, page_ms) = (out["listMs"].as_f64().unwrap(), out["pageMs"].as_f64().unwrap());
	forge_addontest::assert_timing!(list_ms < 50.0 && page_ms < 50.0, "list {list_ms} ms, page {page_ms} ms");
}

#[test]
fn runtime_a_page_without_objective_facts_an_older_codex_pack_keeps_its_english_line() {
	let out = run(r#"
local old = D.ObjectiveText({ id = 1, objective = "Kill 5 Kobolds" })
local none = D.ObjectiveText({ id = 2 }) == nil
emit({ old, none })"#);
	assert_eq!(out, json!(["Kill 5 Kobolds", true]));
}

// Fitz (2026-11-07): Alliance can do Ruins of Lordaeron, but its entrance is outside the Undercity, through Horde
// land; Horde reach The Hall of Thanes only through Ironforge. Both show for both factions, and the other faction is
// told: Dungeons.EnemyEntrance gives the line for a side whose land it is not, nil for the owners. The arrow gets it
// too (Nav.SetTarget's warning).
#[test]
fn runtime_an_entrance_in_the_other_faction_s_land_warns_that_faction_only_and_the_arrow_carries_it() {
	let out = run(r#"
local nav = {}
Polestar.Nav = {
	SetTarget = function(map, x, y, label, f, stop, z, warning) nav[#nav + 1] = { label, stop, warning or false } return true end,
	StartTrip = function() end,
}
local e = {
	rolA = D.EnemyEntrance("ruins-of-lordaeron", "A") or false, rolH = D.EnemyEntrance("ruins-of-lordaeron", "H") or false,
	hotH = D.EnemyEntrance("the-hall-of-thanes", "H") or false, hotA = D.EnemyEntrance("the-hall-of-thanes", "A") or false,
	wc = D.EnemyEntrance("wailing-caverns", "A") or false,
}
D.GuideToPoint({ map = 1420, x = 63.2, y = 67.5 }, "Ruins of Lordaeron", "dungeon", e.rolA)
D.GuideTo("wailing-caverns")
emit({ e = e, nav = nav })"#);
	assert_eq!(out["e"]["rolA"], "Entrance in Horde territory (outside the Undercity)");
	assert_eq!(out["e"]["rolH"], false, "the Horde's own");
	assert_eq!(out["e"]["hotH"], "Entrance in Alliance territory (in Ironforge)");
	assert_eq!(out["e"]["hotA"], false);
	assert_eq!(out["e"]["wc"], false, "an entrance in no faction's land");
	assert_eq!(out["nav"], json!([["Ruins of Lordaeron", "dungeon", "Entrance in Horde territory (outside the Undercity)"], ["Wailing Caverns", "dungeon", false]]));
}

// A player asked why Uldaman (35-47) showed "for your level" at 35, where most of it suits ~42: Dungeons.BestAt
// gives the level a dungeon suits best, inside its range: one under the median of its encounter bosses, else of
// all its bosses, else the median of its quests, else the range's midpoint; a source outside the range is passed
// over (the City of Dalaran, 28-60, has one level 63 boss).
#[test]
fn runtime_best_at_one_under_the_bosses_median_else_the_quests_else_the_midpoint_always_inside_the_range() {
	let out = run(r#"
D.Load()
local function bosses(list)
	local t = {}
	for i, b in ipairs(list) do
		t[i] = string.format("{order=%d,name=%q,level=%d%s}", i, "Boss " .. i, b[1], b[2] and string.format(",role=%q", b[2]) or "")
	end
	return "bosses={" .. table.concat(t, ",") .. "}"
end
local function quests(levels)
	local t = {}
	for i, l in ipairs(levels) do t[i] = string.format("{id=%d,title=\"Q\",level=%d}", 900 + i, l) end
	return "quests={" .. table.concat(t, ",") .. "}"
end
D.Register("dungeon", {
	uldaman = { name = "Uldaman", kind = "dungeon", minLevel = 35, maxLevel = 47 },
	dalaran = { name = "City of Dalaran", kind = "dungeon", minLevel = 28, maxLevel = 60 },
	quested = { name = "Quests only", kind = "dungeon", minLevel = 30, maxLevel = 40 },
	rares = { name = "Rares only", kind = "dungeon", minLevel = 30, maxLevel = 40 },
	bare = { name = "Nothing known", kind = "dungeon", minLevel = 22, maxLevel = 29 },
	raid = { name = "A raid", kind = "raid", minLevel = 60, maxLevel = 60 },
	nolevel = { name = "No level", kind = "dungeon" },
}, {
	uldaman = "return {" .. bosses({ { 40 }, { 42 }, { 44 }, { 44 }, { 45 }, { 46 }, { 47 }, { 38, "rare" }, { 36, "optional" } }) .. "," .. quests({ 35, 36, 40 }) .. "}",
	dalaran = "return {" .. bosses({ { 63 } }) .. "," .. quests({ 30, 33, 35 }) .. "}",
	quested = "return {" .. quests({ 33, 35, 38 }) .. "}",
	rares = "return {" .. bosses({ { 36, "rare" }, { 38, "event" } }) .. "}",
	bare = "return {}",
	raid = "return {" .. bosses({ { 63 } }) .. "}",
	nolevel = "return {}",
})
emit({ uldaman = D.BestAt("uldaman"), dalaran = D.BestAt("dalaran"), quested = D.BestAt("quested"), rares = D.BestAt("rares"),
	bare = D.BestAt("bare"), raid = D.BestAt("raid"), nolevel = D.BestAt("nolevel") or false, nowhere = D.BestAt("nowhere") or false,
	wc = D.BestAt("wailing-caverns"), deadmines = D.BestAt("deadmines"), blackmaw = D.BestAt("blackmaw-hold") })"#);
	assert_eq!(out["uldaman"], 43, "encounters 40-47 (median 44), one under; the rare and optional bosses left out");
	assert_eq!(out["dalaran"], 33, "its level 63 boss is outside 28-60: its quests' median");
	assert_eq!(out["quested"], 35, "no bosses: its quests' median");
	assert_eq!(out["rares"], 36, "no encounters: all its bosses (median 37), one under");
	assert_eq!(out["bare"], 25, "nothing known: the midpoint of 22-29");
	assert_eq!(out["raid"], 60, "a one-level range is that level");
	assert_eq!(out["nolevel"], false);
	assert_eq!(out["nowhere"], false);
	assert_eq!(out["wc"], 19, "the fixture's Wailing Caverns: bosses 20, 20, 20, 22");
	assert_eq!(out["deadmines"], 20, "Edwin VanCleef 21; the trash has no level");
	assert_eq!(out["blackmaw"], 57, "Blackmaw Hold, 55-60, nothing known");
}
