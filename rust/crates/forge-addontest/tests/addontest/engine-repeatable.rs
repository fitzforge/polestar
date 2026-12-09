//! A repeatable quest taken from the log (addon/Polestar/Core/Engine.lua, #3334): the client never flags it
//! completed, so its hand-in is stored per turn-in goal (compiled `repeatable`) and the step stays done after a
//! reload, with the accept and work of the same round before it; a later round of the same quest keeps its own
//! hand-in. Zorbin Fandazzle's Again With the Zapped Giants (7725) in Horde 40-50/06 Azshara, the Ultra-Shrinker
//! that makes Muisek's elite giants soloable. Real Core manifest, stub world; the compile check reads the shipped
//! guide with data/forever (skipped with a note without it).

use forge_addontest::dsl::compile_with;
use forge_addontest::run::root;
use forge_addontest::{emitted, lua_value, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1444, { name = "Feralas", c = 1, left = 5000, right = -1000, top = 4000, bottom = -2000 })
w.moveTo(1444, 44, 46)
w.level = 52
w.titles[7725] = "Again With the Zapped Giants"
w.repeatable[7725] = true
"#;

const GUIDE: &str = r#"
Polestar.RegisterGuide({ id = "test/zorbin", pack = "test", title = "Zorbin", minLevel = 45, maxLevel = 60, steps = {
	{ title = "Zorbin Fandazzle", goals = {
		{ t = "accept", quest = 7725, title = "Again With the Zapped Giants", npc = 14637, npcName = "Zorbin Fandazzle", map = 1444, x = 44.8, y = 43.4 },
	} },
	{ title = "Giants", goals = {
		{ t = "collect", item = 18956, itemName = "Miniaturization Residue", count = 10, quest = 7725, oi = 1, map = 1444, x = 44.3, y = 46.6 },
	} },
	{ title = "Zorbin Fandazzle", goals = {
		{ t = "turnin", quest = 7725, title = "Again With the Zapped Giants", npc = 14637, npcName = "Zorbin Fandazzle", map = 1444, x = 44.8, y = 43.4, repeatable = true },
	} },
	{ title = "Camp Mojache", goals = { { t = "goto", map = 1444, x = 75, y = 44, text = "Camp Mojache" } } },
	{ title = "Zorbin again", goals = {
		{ t = "accept", quest = 7725, title = "Again With the Zapped Giants", npc = 14637, npcName = "Zorbin Fandazzle", map = 1444, x = 44.8, y = 43.4 },
		{ t = "turnin", quest = 7725, title = "Again With the Zapped Giants", npc = 14637, npcName = "Zorbin Fandazzle", map = 1444, x = 44.8, y = 43.4, repeatable = true },
	} },
} })
"#;

const HELPERS: &str = r#"
E = Polestar.Engine
function flush() stub.advance(0.25) end
function state()
	local out = { live = E.GetLiveStep() }
	for s = 1, 5 do out[s] = E.GetStepView(s).status end
	return out
end
"#;

fn run(before: &str, saved: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".to_string(), saved.to_string())],
		script: [TEST_PACK, TEST_SOURCE, GUIDE, HELPERS, "stub.login()", r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, script].join("\n"),
		..Default::default()
	})
	.remove(0)
}

const FRESH: &str = r#"PolestarCharDB = { schema = 1, guide = "test/zorbin" }"#;

/// Hands 7725 in after `setup`, logs out, and returns (the session's state, the state after a reload).
fn hand_in_and_reload(setup: &str) -> (Value, Value) {
	let first = run(
		"",
		FRESH,
		&format!(
			r#"
			local w = stub.world
			w.accept(7725, {{ 10 }}); flush()
			{setup}
			local before = E.GetLiveStep()
			w.turnIn(7725); flush()
			local r = state()
			r.before = before
			stub.fire("PLAYER_LOGOUT")
			emit({{ r = r, db = PolestarCharDB }})
		"#
		),
	);
	let reload = run("", &format!("PolestarCharDB = {}", lua_value(&first["db"])), "emit(state())");
	(first["r"].clone(), reload)
}

#[test]
fn zorbins_hand_in_at_its_step_stays_done_after_a_reload_and_the_route_does_not_go_back_to_his_accept() {
	let (session, reload) = hand_in_and_reload("w.finish(7725); flush()");
	assert_eq!(session["before"], 3, "handed in at the turn-in step: {session}");
	assert_eq!(session["live"], 4, "{session}");
	assert_eq!(reload["live"], 4, "the reload keeps the route past Zorbin: {reload}");
	for s in ["1", "2", "3"] {
		assert_eq!(reload[s], "done", "step {s}: {reload}");
	}
	assert_ne!(reload["5"], "done", "the second round keeps its own accept and hand-in: {reload}");
}

#[test]
fn zorbins_quest_handed_in_ahead_of_its_step_stores_that_rounds_hand_in() {
	// The residue not counted yet in the log (live step 2) when the player hands it in.
	let (session, reload) = hand_in_and_reload("");
	assert_eq!(session["before"], 2, "{session}");
	assert_eq!(session["live"], 4, "{session}");
	assert_eq!(reload["live"], 4, "{reload}");
	assert_ne!(reload["5"], "done", "{reload}");
}

#[test]
fn the_second_round_s_hand_in_closes_only_the_second_round() {
	let out = run(
		"",
		FRESH,
		r#"
			local w = stub.world
			w.accept(7725, { 10 }); w.finish(7725); flush()
			w.turnIn(7725); flush()
			local first = state()
			E.SkipUpTo(5); flush()
			w.accept(7725, { 10 }); w.finish(7725); flush()
			local taken = E.GetStepView(5).status
			w.turnIn(7725); flush()
			emit({ first = first, taken = taken, keys = PolestarCharDB.manual["test/zorbin"] })
		"#,
	);
	assert_eq!(out["first"]["5"], "upcoming", "{out}");
	assert_ne!(out["taken"], "done", "{out}");
	assert_eq!(out["keys"], json!({ "3:1": true, "5:2": true }), "one stored hand-in per round: {out}");
}

// Bailor's Ore Shipment (1655, repeatable) hands over Jordan's Refined Ore Shipment (6993), one of the four parts The
// Test of Righteousness (1654) asks for (verigans-fist, #5197). With no stored hand-in (for example handed in while the
// class guide was not open), the guide waited at Bailor's accept with the ore counted for Jordan.
const JORDAN: &str = r#"{ title = "Jordan Stilwell", goals = {
	{ t = "accept", quest = 1654, title = "The Test of Righteousness", npc = 6181, npcName = "Jordan Stilwell", map = 1444, x = 44.8, y = 43.4 },
} },"#;
const BAILOR_ACCEPT: &str = r#"{ title = "Bailor Stonehand", goals = {
	{ t = "accept", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4 },
} },"#;
const BAILOR_ORE: &str = r#"{ title = "Bailor's Ore", goals = {
	{ t = "collect", quest = 1655, title = "Bailor's Ore Shipment", item = 6992, itemName = "Jordan's Ore Shipment", count = 1, oi = 1, map = 1444, x = 44.3, y = 46.6 },
} },"#;
const BAILOR_TURNIN: &str = r#"{ t = "turnin", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4, rewards = { items = { { item = 6993, itemName = "Jordan's Refined Ore Shipment" } } }, repeatable = true },"#;
const ORE_FOR_JORDAN: &str =
	r#"{ t = "collect", quest = 1654, title = "The Test of Righteousness", item = 6993, itemName = "Jordan's Refined Ore Shipment", count = 1, oi = 2, map = 1444, x = 44.8, y = 43.4 },"#;
const THUNDRIS: &str = r#"{ title = "Thundris Windweaver", goals = {
	{ t = "accept", quest = 1442, title = "Seeking the Kor Gem", npc = 3649, npcName = "Thundris Windweaver", map = 1444, x = 75, y = 44 },
} },"#;

// The Test of Righteousness in the log: the four parts, the Refined Ore (line 2) counted or not.
const ORE_COUNTED: &str = r#"w.onQuest(1654, { { type = "item" }, { type = "item", fulfilled = 1 }, { type = "item" }, { type = "item" } })"#;
const NO_ORE: &str = r#"w.onQuest(1654, { { type = "item" }, { type = "item" }, { type = "item" }, { type = "item" } })"#;

/// The guide Jordan, Bailor's accept, his ore, `back` (the hand-in step's goals), Thundris; then `script` emits.
fn bailor_with(back: &str, setup: &str, script: &str) -> Value {
	let guide = format!(
		"Polestar.RegisterGuide({{ id = \"test/bailor\", pack = \"test\", title = \"Bailor\", minLevel = 20, maxLevel = 30, steps = {{\n{JORDAN}\n{BAILOR_ACCEPT}\n{BAILOR_ORE}\n{{ title = \"Back to Bailor\", goals = {{\n{back}\n}} }},\n{THUNDRIS}\n}} }})"
	);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}w.repeatable[1655] = true\n{setup}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".to_string(), r#"PolestarCharDB = { schema = 1, guide = "test/bailor" }"#.to_string())],
		script: [TEST_PACK, TEST_SOURCE, &guide, HELPERS, "stub.login()", r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, script].join("\n"),
		..Default::default()
	})
	.remove(0)
}

fn bailor(setup: &str) -> Value {
	bailor_with(&format!("{BAILOR_TURNIN}\n{ORE_FOR_JORDAN}"), setup, "emit(state())")
}

#[test]
fn bailors_hand_in_not_stored_counts_once_the_refined_ore_is_in_the_test_of_righteousness_5197() {
	let held = bailor(ORE_COUNTED);
	assert_eq!(held["live"], 5, "the ore counted for Jordan: Bailor's accept, ore and hand-in are behind the player: {held}");
	for s in ["2", "3", "4"] {
		assert_eq!(held[s], "done", "step {s}: {held}");
	}
	let handed = bailor("w.complete({ 1654 })");
	assert_eq!(handed["live"], 5, "Jordan's quest handed in: {handed}");
	let before = bailor(NO_ORE);
	assert_eq!(before["live"], 2, "no ore yet: the route goes to Bailor: {before}");
}

#[test]
fn bailors_hand_in_is_not_proved_by_a_collect_for_his_own_quest_another_item_or_one_before_it_5197() {
	let own = bailor_with(
		&format!(r#"{BAILOR_TURNIN}{{ t = "collect", quest = 1655, title = "Bailor's Ore Shipment", item = 6993, itemName = "Jordan's Refined Ore Shipment", count = 1, oi = 1 }},"#),
		ORE_COUNTED,
		"emit(state())",
	);
	assert_eq!(own["live"], 2, "a collect of the reward for Bailor's own quest proves nothing: {own}");
	let other = bailor_with(
		&format!(r#"{BAILOR_TURNIN}{{ t = "collect", quest = 1654, title = "The Test of Righteousness", item = 6994, itemName = "Whitestone Oak Lumber", count = 1, oi = 2 }},"#),
		ORE_COUNTED,
		"emit(state())",
	);
	assert_eq!(other["live"], 2, "a line counted for another item is not Bailor's reward: {other}");
	let ahead = bailor_with(&format!("{ORE_FOR_JORDAN}\n{BAILOR_TURNIN}"), ORE_COUNTED, "emit(state())");
	assert_eq!(ahead["live"], 2, "only a collect after the hand-in counts: {ahead}");
}

#[test]
fn a_tick_on_the_ore_for_jordan_does_not_stand_for_bailors_accept_5197() {
	let out = bailor_with(&format!("{BAILOR_TURNIN}\n{ORE_FOR_JORDAN}"), NO_ORE, "E.ToggleGoal(4, 2); flush(); emit(state())");
	assert_eq!(out["live"], 2, "{out}");
	assert_ne!(out["2"], "done", "the accept waits for the game, not the tick: {out}");
}

#[test]
fn bailors_quest_taken_again_is_a_round_still_to_do_5197() {
	let out = bailor(&format!("{ORE_COUNTED}; w.onQuest(1655, {{ {{ type = \"item\" }} }})"));
	assert_eq!(out["2"], "done", "accepted: {out}");
	assert_eq!(out["live"], 3, "the ore is still to fetch and hand in: {out}");
	assert_ne!(out["4"], "done", "{out}");
}

#[test]
fn a_later_round_of_bailors_quest_needs_its_own_hand_in_5197() {
	// Round 1 as in the guide; round 2 (step 5) has no collect of the reward after its hand-in.
	let round2 = r#"{ t = "accept", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4 },
		{ t = "turnin", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4, repeatable = true },"#;
	let out = bailor_with(
		&format!("{BAILOR_TURNIN}\n{ORE_FOR_JORDAN}\n}} }},\n{{ title = \"Bailor again\", goals = {{\n{round2}"),
		ORE_COUNTED,
		"emit({ live = E.GetLiveStep(), s4 = E.GetStepView(4).status, s5 = E.GetStepView(5).status, accept2 = E.GetStepView(5).goals[1].status })",
	);
	assert_eq!(out["s4"], "done", "round 1: {out}");
	assert_eq!(out["live"], 5, "round 2 waits for its own accept and hand-in: {out}");
	assert_ne!(out["s5"], "done", "{out}");
	assert_ne!(out["accept2"], "done", "round 1's ore does not take round 2: {out}");
}

// A hand-in this session makes Bailor's quest read done (questDone) for every round: round 2's collect of the reward
// for Bailor's own quest must not stand for round 2's hand-in.
#[test]
fn a_round_handed_in_this_session_does_not_hand_in_the_next_through_a_collect_for_its_own_quest_5197() {
	let round2 = r#"{ t = "accept", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4 },
		{ t = "turnin", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4, rewards = { items = { { item = 6993, itemName = "Jordan's Refined Ore Shipment" } } }, repeatable = true },
		{ t = "collect", quest = 1655, title = "Bailor's Ore Shipment", item = 6993, itemName = "Jordan's Refined Ore Shipment", count = 1, oi = 1, map = 1444, x = 44.8, y = 43.4 },"#;
	let out = bailor_with(
		&format!("{BAILOR_TURNIN}\n}} }},\n{{ title = \"Bailor again\", goals = {{\n{round2}"),
		NO_ORE,
		r#"local w = stub.world
		w.accept(1655, { { type = "item" } }); flush()
		w.finish(1655); flush()
		w.turnIn(1655); flush()
		local gs = {}
		for i, g in ipairs(E.GetStepView(5).goals) do gs[i] = tostring(g.status) end
		emit({ live = E.GetLiveStep(), s4 = E.GetStepView(4).status, round2 = gs })"#,
	);
	assert_eq!(out["s4"], "done", "round 1 handed in: {out}");
	assert_eq!(out["live"], 5, "the route stays on round 2: {out}");
	assert_ne!(out["round2"][1], "done", "round 2's hand-in is still to do: {out}");
}

// A step whose two repeatable hand-ins each give the item the other quest collects (no shipped guide has one): with
// neither quest in the log, reading it ends (Own.rewardCollected asks the game, not goalDone).
#[test]
fn two_repeatable_hand_ins_whose_rewards_count_for_each_other_do_not_loop_5197() {
	let cycle = r#"{ t = "turnin", quest = 1655, title = "Bailor's Ore Shipment", npc = 6241, npcName = "Bailor Stonehand", map = 1444, x = 44.8, y = 43.4, rewards = { items = { { item = 6993, itemName = "Jordan's Refined Ore Shipment" } } }, repeatable = true },
		{ t = "collect", quest = 1654, title = "The Test of Righteousness", item = 6993, itemName = "Jordan's Refined Ore Shipment", count = 1, oi = 2, map = 1444, x = 44.8, y = 43.4 },
		{ t = "turnin", quest = 1654, title = "The Test of Righteousness", npc = 6181, npcName = "Jordan Stilwell", map = 1444, x = 44.8, y = 43.4, rewards = { items = { { item = 6953, itemName = "Verigan's Fist" } } }, repeatable = true },
		{ t = "collect", quest = 1655, title = "Bailor's Ore Shipment", item = 6953, itemName = "Verigan's Fist", count = 1, oi = 1, map = 1444, x = 44.8, y = 43.4 },"#;
	let out = bailor_with(
		cycle,
		"w.repeatable[1654] = true",
		"local v = E.GetStepView(4); local gs = {}; for i, g in ipairs(v.goals) do gs[i] = tostring(g.status) end; local r = state(); r.goals = gs; local errs = {}; for _, e in ipairs(Polestar.Errors()) do errs[#errs + 1] = e.msg end; r.errors = errs; emit(r)",
	);
	assert_eq!(out["errors"], json!({}), "no error (a stack overflow) while reading the step: {out}");
	assert_eq!(out["live"], 1, "{out}");
	assert_eq!(out["goals"], json!(["pending", "pending", "pending", "pending"]), "neither quest taken, nothing reads done: {out}");
}

#[test]
fn the_shipped_azshara_guide_compiles_zorbins_hand_ins_as_repeatable() {
	let data_dir = root().join("data/forever");
	if !data_dir.exists() {
		eprintln!("skipped: no reference data at data/forever");
		return;
	}
	let data = forge_guide::data::load_data(&data_dir).expect("data/forever");
	let names = ["forever/horde/40-50/05-the-hinterlands.guide", "forever/horde/40-50/06-azshara.guide"];
	let files: Vec<(String, String)> = names.iter().map(|g| (format!("guides/{g}"), std::fs::read_to_string(root().join("guides").join(g)).unwrap())).collect();
	let refs: Vec<(&str, &str)> = files.iter().map(|(f, t)| (f.as_str(), t.as_str())).collect();
	let compiled = compile_with(&refs, &data, None);
	let guide = compiled.guides.iter().find(|g| g.get("id").as_str() == Some("forever/horde/40-50/06-azshara")).expect("06-azshara compiled");
	let mut seen = Vec::new();
	for step in guide.get("steps").items() {
		for goal in step.get("goals").items() {
			if goal.get("t").as_str() == Some("turnin") && matches!(goal.get("quest").num() as u32, 7725 | 7726 | 7738) {
				seen.push((goal.get("quest").num() as u32, goal.get("repeatable").truthy(), goal.get("direct").truthy()));
			}
		}
	}
	seen.sort_unstable();
	assert_eq!(seen, vec![(7725, true, false), (7726, true, false), (7738, true, false)]);
}
