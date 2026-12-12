//! Polestar Diagnostics (addon/Polestar_Diagnostics) through a fake play session against tests/lua/stub_diagnostics.lua
//! (the client's addon profiler, frames of a given length), and the report `forge diag report` makes of what it
//! saved (forge-diag): every frame of 50 ms or more put down to Polestar, another addon by name, or the game with
//! what the player was doing.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

const DIAG: &str = "Polestar_Diagnostics";

/// The addons the client lists, loaded, with their memory.
const ADDONS: &str = r#"
stub.addons = {
	{ name = "Polestar", loaded = true }, { name = "Polestar_Nav", loaded = true }, { name = "Polestar_Options", demand = true },
	{ name = "Questie", loaded = true }, { name = "Polestar_Diagnostics", loaded = true },
}
for _, n in ipairs({ "Polestar", "Polestar_Nav", "Questie", "Polestar_Diagnostics" }) do stub.addonsLoaded[n] = true end
stub.addonMemory = { Polestar = 18000, Polestar_Nav = 9000, Questie = 40000, Polestar_Diagnostics = 60 }
"#;

/// Polestar Diagnostics logged in on the stub (`before` run ahead of it), `script` played, then logout: the saved
/// variables file's text.
fn session(before: &str, script: &str, saved: Option<&str>) -> String {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_diagnostics.lua"],
		before: format!("{ADDONS}\n{before}"),
		addons: vec![Addon::name(DIAG)],
		saved: saved.map(|s| (DIAG.to_string(), s.to_string())).into_iter().collect(),
		login: true,
		script: format!("{script}\nstub.fire(\"PLAYER_LOGOUT\")\nemit(\"PolestarDiagnosticsDB = \" .. stub.serialize(PolestarDiagnosticsDB))"),
	});
	out[0].as_str().unwrap().to_string()
}

/// A play session: quiet frames between five hitches, each of another cause.
const PLAY: &str = r#"
stub.play(30)
-- Polestar: a quest log burst, its walking router's search, and a garbage collection that gave back megabytes.
local junk = {}
for i = 1, 60000 do junk[i] = { i } end
stub.play(0.1)
junk = nil
collectgarbage("collect")
for _ = 1, 3 do stub.fire("QUEST_LOG_UPDATE") end
stub.fire("BAG_UPDATE")
stub.frameWith(140, { Polestar = 20, Polestar_Nav = 95, Questie = 3, Polestar_Diagnostics = 0.05 })
stub.play(20)
-- Questie, in a fight.
stub.fire("PLAYER_REGEN_DISABLED")
stub.play(2, 16, { Questie = 1 })
stub.fire("PLAYER_TARGET_CHANGED")
stub.frameWith(80, { Questie = 60, Polestar = 2 })
stub.fire("PLAYER_REGEN_ENABLED")
stub.play(20)
-- The game: into Stormwind.
stub.diag.map = 1453
stub.fire("ZONE_CHANGED_NEW_AREA")
stub.frameWith(300, { Polestar = 4, Questie = 2 })
stub.play(20)
-- The game: on a flight.
stub.diag.taxi = true
stub.fire("PLAYER_CONTROL_LOST")
stub.play(30)
stub.frameWith(65, { Polestar = 1 })
stub.diag.taxi = false
stub.fire("PLAYER_CONTROL_GAINED")
-- The game: a loading screen (a portal), Polestar busy too but far less.
stub.fire("LOADING_SCREEN_ENABLED")
stub.fire("LOADING_SCREEN_DISABLED")
stub.frameWith(2500, { Polestar = 150, Questie = 40 })
-- The settings window loaded on demand.
stub.addonsLoaded.Polestar_Options = true
stub.fire("ADDON_LOADED", "Polestar_Options")
stub.play(60)
"#;

fn db(text: &str) -> Vec<Value> {
	forge_diag::sessions(text).unwrap()
}

#[test]
fn a_session_records_frames_each_hitch_with_its_shares_and_events_and_the_addons_memory() {
	let text = session("", PLAY, None);
	let all = db(&text);
	assert_eq!(all.len(), 1);
	let s = &all[0];
	let frames = s["frames"].as_f64().unwrap();
	let hist: f64 = s["hist"].as_array().unwrap().iter().map(|v| v.as_f64().unwrap()).sum();
	assert_eq!(hist, frames, "every frame in the histogram: {}", s["hist"]);
	assert!((frames - 11_386.0).abs() < 100.0, "about 3 min of 16 ms frames: {frames}");
	assert!((s["seconds"].as_f64().unwrap() - 185.2).abs() < 1.0, "{}", s["seconds"]);
	assert!(s["stop"].is_number(), "logout ends the session");
	let h = s["hitches"].as_array().unwrap();
	let ms: Vec<f64> = h.iter().map(|x| x["ms"].as_f64().unwrap()).collect();
	assert_eq!(ms, [140.0, 80.0, 300.0, 65.0, 2500.0], "the five hitches, no quiet frame among them");
	// The Polestar frame: its shares, the events before it, the heap given back.
	let p = &h[0];
	assert_eq!(p["app"], 140.0);
	assert_eq!(p["ps"], 115.0, "Polestar's addons summed: Polestar and Polestar_Nav, not Diagnostics");
	assert_eq!(p["own"], 0.05);
	assert_eq!(p["all"], 118.05);
	assert_eq!(p["top"]["Polestar_Nav"], 95.0);
	assert_eq!(p["ev"], serde_json::json!({ "QUEST_LOG_UPDATE": 3, "BAG_UPDATE": 1 }));
	assert!(p["gc"].as_f64().unwrap() > 1024.0, "the collection that gave back megabytes: {}", p["gc"]);
	// The context of the others.
	assert_eq!((h[1]["combat"].clone(), h[1]["ev"].clone()), (Value::Bool(true), serde_json::json!({ "PLAYER_TARGET_CHANGED": 1 })));
	assert_eq!((h[2]["zone"].clone(), h[2]["map"].clone()), (Value::Bool(true), Value::from(1453)));
	assert_eq!(h[3]["fly"], true);
	assert_eq!(h[4]["load"], true);
	// Minutes, marks, addons.
	let minutes = s["minutes"].as_array().unwrap();
	assert_eq!(minutes.len(), 4, "three full minutes and the one logout cut");
	let hitches_by_minute: Vec<f64> = minutes.iter().map(|m| m["h"].as_f64().unwrap()).collect();
	assert_eq!(hitches_by_minute.iter().sum::<f64>(), 5.0, "{hitches_by_minute:?}");
	let marks: Vec<String> = s["marks"].as_array().unwrap().iter().map(|m| format!("{} {}", m[1].as_str().unwrap(), m[2].as_str().unwrap_or_default()).trim().to_string()).collect();
	let wanted = ["login", "combat", "combat end", "zone 1453 Stormwind City", "flight", "landed", "loading", "loaded", "load Polestar_Options"];
	let mut at = 0;
	for m in &marks {
		if at < wanted.len() && m == wanted[at] {
			at += 1;
		}
	}
	assert_eq!(at, wanted.len(), "marks in order: {marks:?}");
	assert!(marks.iter().filter(|m| m.starts_with("memory")).count() >= 2, "memory a minute in and at logout: {marks:?}");
	let addons = &s["addons"];
	assert_eq!(addons["Questie"]["kb"], 40000.0);
	assert_eq!(addons["Polestar_Nav"]["over"]["50"], 1.0, "{}", addons["Polestar_Nav"]);
	assert_eq!(addons["Polestar"]["over"]["100"], 1.0, "{}", addons["Polestar"]);
	assert!(addons["Polestar_Options"].is_object(), "an addon loaded on demand is listed");
}

#[test]
fn a_secure_addon_does_not_interrupt_memory_samples_or_logout() {
	let text = session(
		r#"local memory = GetAddOnMemoryUsage
		function GetAddOnMemoryUsage(name)
			if name == "Blizzard_GroupFinder_VanillaStyle" then error("Cannot get memory usage for secure AddOns") end
			return memory(name)
		end"#,
		r#"stub.addonLoaded("Blizzard_GroupFinder_VanillaStyle")
		stub.play(61)
		stub.addonMemory.Polestar = 19000
		stub.frameWith(80, { Polestar = 70 })"#,
		None,
	);
	let s = &db(&text)[0];
	let protected = &s["addons"]["Blizzard_GroupFinder_VanillaStyle"];
	assert!(protected["kb"].is_null());
	assert_eq!(protected["over"]["50"], 0.0);
	let ps = &s["addons"]["Polestar"];
	assert_eq!(ps["kb0"], 18000.0);
	assert_eq!(ps["kb"], 19000.0);
	assert_eq!(ps["over"]["50"], 1.0);
}

#[test]
fn the_report_names_the_cause_of_every_frame_over_50_ms() {
	let text = session("", PLAY, None);
	let s = &db(&text)[0];
	let maps = std::collections::BTreeMap::from([(1453, "Stormwind City".to_string())]);
	let causes: Vec<String> = s["hitches"].as_array().unwrap().iter().map(|h| forge_diag::cause(h, &maps).text()).collect();
	assert!(causes[0].starts_with("Polestar: Polestar_Nav 95 ms, garbage collection gave back "), "{causes:?}");
	assert_eq!(causes[1..], ["Questie", "the game: zone change (Stormwind City)", "the game: on a flight", "the game: loading screen"]);
	let report = forge_diag::report(&text, &forge_diag::Options::default()).unwrap();
	println!("{report}");
	for line in ["Frames of 50 ms or more: 5 (3 of 100 ms or more)", "  the game: 3 (loading screen 1, on a flight 1, zone change 1)", "  Polestar: 1", "  Questie: 1", "The worst 5:"] {
		assert!(report.contains(line), "{line:?} in:\n{report}");
	}
	// The worst first, with its shares and the events that ran in it.
	let rows: Vec<&str> = report.lines().skip_while(|l| !l.starts_with("The worst")).skip(2).take(5).collect();
	assert!(rows[0].contains("2500") && rows[0].contains("the game: loading screen"), "{rows:?}");
	assert!(rows[2].contains("140") && rows[2].contains("QUEST_LOG_UPDATE x3, BAG_UPDATE"), "{rows:?}");
	assert!(report.contains("Their time: the game "), "{report}");
	let every = forge_diag::report(&text, &forge_diag::Options { all: true, ..Default::default() }).unwrap();
	assert!(every.contains("Every one, in order:"), "{every}");
}

#[test]
fn with_the_profiler_off_a_loading_screen_is_still_the_game_and_the_rest_is_unknown() {
	let text = session(
		"stub.diag.profiler = false",
		r#"stub.play(5)
		stub.frameWith(90, { Polestar = 80 })
		stub.fire("LOADING_SCREEN_ENABLED")
		stub.fire("LOADING_SCREEN_DISABLED")
		stub.frameWith(900, {})"#,
		None,
	);
	let s = &db(&text)[0];
	let report = forge_diag::report(&text, &forge_diag::Options::default()).unwrap();
	assert!(report.contains("The client's addon profiler was off"), "{report}");
	let causes: Vec<String> = s["hitches"].as_array().unwrap().iter().map(|h| forge_diag::cause(h, &Default::default()).text()).collect();
	assert_eq!(causes, ["unknown: the addon profiler was off", "the game: loading screen"]);
}

#[test]
fn the_last_five_sessions_are_kept_and_past_1000_hitches_the_worst_stay() {
	let old = "PolestarDiagnosticsDB = { sessions = { { v = 1, start = 1 }, { v = 1, start = 2 }, { v = 1, start = 3 }, { v = 1, start = 4 }, { v = 1, start = 5 } } }";
	let text = session(
		"",
		r#"for _ = 1, 1000 do stub.frameWith(60, {}) end
		stub.frameWith(200, {})
		stub.frameWith(55, {})"#,
		Some(old),
	);
	let all = db(&text);
	let starts: Vec<f64> = all.iter().map(|s| s["start"].as_f64().unwrap()).collect();
	assert_eq!(starts[..4], [2.0, 3.0, 4.0, 5.0], "the oldest went");
	assert_eq!(all.len(), 5);
	let s = &all[4];
	let ms: Vec<f64> = s["hitches"].as_array().unwrap().iter().map(|h| h["ms"].as_f64().unwrap()).collect();
	assert_eq!(ms.len(), 1000);
	assert!(ms.contains(&200.0) && !ms.contains(&55.0), "the 200 ms one took a 60's place; the 55 ms one did not");
	assert_eq!(s["dropped"], 2.0);
	let report = forge_diag::report(&text, &forge_diag::Options::default()).unwrap();
	assert!(report.contains("and 2 lighter ones the addon did not keep"), "{report}");
	assert!(report.contains("Frames: 1,") && report.contains("1,002 of 50 ms or more"), "{report}");
}
