//! Whole-guide imports and labeled loops in the live engine, including the
//! guide window's Continue route and Reset guide progress actions.

use forge_addontest::{emitted, lua_value, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use forge_guide::{importstring::encode_import, js::parse_json};
use serde_json::{json, Value};

const CORE: &[&str] = &["Core/Core.xml"];
const WITH_MENU: &[&str] = &["Core/Core.xml", "Theme/Theme.xml", "Nav/Nav.xml", "UI/UI.xml"];
const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1440, { name = "Ashenvale", c = 1, left = 2000, right = -2000, top = 1500, bottom = -1500 })
w.moveTo(1429, 48, 42)
"#;

fn import_literal(route: &Value) -> String {
	let payload = parse_json(&route.to_string()).unwrap();
	serde_json::to_string(&encode_import(&payload)).unwrap()
}

fn run_with(files: &[&str], saved: Option<String>, script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_encoding.lua"],
		addons: vec![Addon::files("Polestar", files)],
		before: WORLD.into(),
		saved: saved.map(|s| ("Polestar".to_string(), s)).into_iter().collect(),
		login: true,
		script: format!("{ROUTE_HELPERS}\n{script}"),
	})
}

fn run(script: &str) {
	run_with(CORE, None, script);
}

fn run_route(route: &Value, script: &str) {
	run(&format!("open({})\n{script}", import_literal(route)));
}

const SAVE_PROGRESS: &str = r#"
emit({ tabs = s.tabs, activeTab = s.activeTab, guide = s.guide, manual = s.manual, skipped = s.skipped,
	shapes = s.shapes, stepKeys = s.stepKeys, loopingGuides = s.loopingGuides, routeLoopRuns = s.routeLoopRuns })
"#;

fn reload(route: &Value, character: &Value, script: &str) -> Vec<Value> {
	let id = route["guide"]["id"].as_str().unwrap();
	let account = json!({ "schema": 1, "imports": { (id): route } });
	let saved = format!("PolestarDB = {}\nPolestarCharDB = {}", lua_value(&account), lua_value(character));
	run_with(CORE, Some(saved), script)
}

fn ashenvale_mining() -> Value {
	serde_json::from_str(include_str!("../../../../../tests/fixtures/ashenvale-mining.json")).unwrap()
}

fn legacy_route() -> Value {
	let mut route = ashenvale_mining();
	let guide = route["guide"].as_object_mut().unwrap();
	guide["steps"].as_array_mut().unwrap().remove(1);
	guide.remove("loop");
	guide.insert("version".into(), json!(6));
	route
}

const ROUTE_HELPERS: &str = r#"
local I, G, E, w = Polestar.Import, Polestar.Guides, Polestar.Engine, stub.world
local id = "ashenvale-mining-test/ashenvale-mining"
local s = Polestar.CharState()
local function save(text)
	local info, why = I.Preview(text)
	assert(info, why)
	assert(I.Save(info.entry))
	return info
end
local function open(text)
	assert(E.OpenTab(save(text).id))
end
local function visit(step)
	local goal = G.Get(id).steps[step].goals[1]
	w.moveTo(goal.map, goal.x, goal.y)
	stub.advance(1.2)
end
local function assert_fresh_lap()
	assert(E.GetStepIndex() == 1)
	local wp = assert(E.GetWaypoint())
	assert(wp.map == 1440 and wp.x == 33.6 and wp.y == 28)
	assert(not s.manual[id] and not s.skipped[id] and not s.guideDone[id])
	local state, done, total = E.GetGuideState(id)
	assert(state == "started" and done == 0 and total == 14)
end
"#;

fn labeled_route(mode: &str) -> Value {
	let mut route = ashenvale_mining();
	route["format"] = json!(13);
	let guide = route["guide"].as_object_mut().unwrap();
	guide.remove("loop");
	let steps = guide["steps"].as_array_mut().unwrap();
	steps.truncate(6);
	steps[1]["label"] = json!("ridge");
	steps[2]["loop"] = json!({ "to": "ridge", "mode": mode });
	steps[3]["label"] = json!("road");
	steps[4]["loop"] = json!({ "to": "road", "mode": "keep" });
	route
}

#[test]
fn ashenvale_mining_loops_on_arrival_checks_and_skips() {
	run(&r#"
		local completed = 0
		Polestar.On("GUIDE_COMPLETED", function(other) if other == id then completed = completed + 1 end end)
		local info = save(@ROUTE@)
		assert(info.state == "new" and info.version == 8 and info.steps == 14)
		assert(info.license == "All rights reserved")
		assert(E.OpenTab(id))
		assert_fresh_lap()
		for i = 1, 14 do
			assert(E.GetStepIndex() == i)
			visit(i)
		end
		assert_fresh_lap()
		assert(E.Skip() == 1)
		assert(E.ToggleGoal(2, 1))
		for i = 3, 14 do
			assert(E.GetStepIndex() == i)
			visit(i)
		end
		assert_fresh_lap()
		for i = 1, 14 do assert(E.Skip() == i) end
		assert_fresh_lap()
		assert(completed == 0 and #E.GetTabs() == 1)
		"#
	.replace("@ROUTE@", &import_literal(&ashenvale_mining())));
}

#[test]
fn ashenvale_mining_enabling_loop_resets_old_progress_and_preserves_other_tabs() {
	let mut other = legacy_route();
	other["guide"]["id"] = json!("ashenvale-mining-test/ashenvale-mining-other-tab");
	run(&r#"
		save(@OLD@)
		assert(E.OpenTab(id))
		assert(E.ToggleGoal(1, 1))
		E.Goto(4)
		assert(E.GetStepIndex() == 4)
		local other = save(@OTHER@).id
		local otherTab = assert(E.OpenTab(other))
		assert(E.ToggleGoal(1, 1))
		local info = save(@ROUTE@)
		assert(info.state == "update" and info.have == 6)
		assert(E.GetGuide().id == other and s.manual[other]["1:1"] == "tick")
		E.SelectTab(1)
		assert_fresh_lap()
		visit(1)
		assert(#E.GetTabs() == 2)
		E.SelectTab(otherTab)
		for i = 2, 14 do visit(i) end
		assert(E.GetGuide().id == other and s.manual[other]["1:1"] == "tick")
		E.SelectTab(1)
		assert_fresh_lap()
		"#
	.replace("@OLD@", &import_literal(&legacy_route()))
	.replace("@OTHER@", &import_literal(&other))
	.replace("@ROUTE@", &import_literal(&ashenvale_mining())));
}

#[test]
fn ashenvale_mining_without_loop_finishes_normally() {
	run_route(
		&legacy_route(),
		r#"
		local completed = 0
		Polestar.On("GUIDE_COMPLETED", function(other) if other == id then completed = completed + 1 end end)

		for i = 1, 13 do visit(i) end
		assert(E.GetStepIndex() == nil and E.GetWaypoint() == nil)
		assert(completed == 1 and E.GetGuideState(id) == "done")
		"#,
	);
}

#[test]
fn ashenvale_mining_starts_fresh_once_per_character_and_restores_lap_progress() {
	let route = ashenvale_mining();
	let id = route["guide"]["id"].as_str().unwrap();
	let old_char = json!({
		"tabs": [id],
		"activeTab": 1,
		"manual": { (id): { "1:1": "tick" } },
		"guideDone": { (id): true },
		"pins": { (id): { "step": 4 } },
	});
	let halfway = reload(
		&route,
		&old_char,
		&format!(
			r#"
		assert_fresh_lap()
		visit(1)
		assert(E.Skip() == 2)
		visit(3)
		assert(E.GetStepIndex() == 4)
		{SAVE_PROGRESS}
	"#
		),
	)
	.remove(0);
	reload(
		&route,
		&halfway,
		r#"
		assert(E.GetStepIndex() == 4 and s.manual[id]["1:1"] and s.skipped[id][2])
		E.CloseTab(1)
		assert(E.OpenTab(id))
		assert(E.GetStepIndex() == 4)
		E.ResetProgress()
		assert_fresh_lap()
	"#,
	);
}

#[test]
fn ashenvale_mining_overlap_counts_the_first_stop_once_while_stationary() {
	let mut route = ashenvale_mining();
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps.truncate(2);
	steps[1]["goals"][0] = steps[0]["goals"][0].clone();
	run_route(
		&route,
		r#"

		visit(1)
		stub.advance(2)
		assert(E.GetStepIndex() == 2 and s.manual[id]["1:1"] == true)
		stub.advance(4)
		assert(E.GetStepIndex() == 2 and not s.manual[id]["2:1"])
		w.moveTo(1440, 33.7, 28)
		stub.advance(2)
		assert(E.GetStepIndex() == 2 and not s.manual[id]["2:1"])
		assert(E.ToggleGoal(2, 1))
		assert(E.GetStepIndex() == 1 and not s.manual[id])
		"#,
	);
}

#[test]
fn labeled_ashenvale_loops_reset_or_keep_progress_and_continue_immediately() {
	for mode in ["reset", "keep"] {
		run(&r#"
			save(@ROUTE@)
			assert(E.OpenTab(id))
			assert(not E.CanContinueRoute())
			visit(1)
			assert(E.CanContinueRoute())
			visit(2)
			assert(E.Skip() == 3)
			assert(E.GetStepIndex() == 2 and E.GetWaypoint().x == 30.4)
			assert(s.manual[id]["1:1"])
			if @MODE@ == "keep" then
				assert(s.manual[id]["2:1"] and s.skipped[id][3])
			else
				assert(not s.manual[id]["2:1"] and not s.skipped[id])
			end
			visit(2)
			assert(E.GetStepIndex() == 3 and E.GetWaypoint(), "expected a waypoint for step 3 after revisiting the start")
			visit(3)
			assert(E.GetStepIndex() == 2)
			assert(E.ContinueRoute() and E.GetStepIndex() == 4)
			visit(4)
			visit(5)
			assert(E.GetStepIndex() == 4 and E.CanContinueRoute())
			assert(E.ContinueRoute() and E.GetStepIndex() == 6)
			visit(6)
			assert(E.GetGuideState(id) == "done")
			E.ResetProgress()
			if E.GetStepIndex() == 1 then visit(1) end
			assert(E.GetStepIndex() == 2 and E.CanContinueRoute(), "reset makes the first loop available again")
			"#
		.replace("@ROUTE@", &import_literal(&labeled_route(mode)))
		.replace("@MODE@", &serde_json::to_string(mode).unwrap()));
	}
}

#[test]
fn labeled_ashenvale_resumes_a_replay_and_honors_its_exit_after_reload() {
	let route = labeled_route("keep");
	let halfway = run_with(
		CORE,
		None,
		&format!(
			r#"
		open({})
		for i = 1, 3 do visit(i) end
		visit(2)
		assert(E.IsReplayingStep(3))
		{SAVE_PROGRESS}
	"#,
			import_literal(&route)
		),
	)
	.remove(0);
	let exited = reload(
		&route,
		&halfway,
		&format!(
			r#"
		assert(E.GetStepIndex() == 3 and E.IsReplayingStep(3))
		assert(E.ContinueRoute() and E.GetStepIndex() == 4)
		{SAVE_PROGRESS}
	"#
		),
	)
	.remove(0);
	reload(
		&route,
		&exited,
		r#"
		assert(E.GetStepIndex() == 4 and not E.IsReplayingStep(4))
		assert(s.manual[id]["2:1"] and s.manual[id]["3:1"])
	"#,
	);
}

#[test]
fn labeled_ashenvale_revisits_completed_quest_and_skill_destinations_and_honors_conditions() {
	let mut route = labeled_route("reset");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[1]["goals"][0] = json!({ "t": "turnin", "quest": 783, "title": "A Threat Within", "map": 1440, "x": 30.4, "y": 29.7 });
	steps[2]["goals"][0] = json!({ "t": "skill", "skill": "Mining", "skillLine": 186, "level": 2, "map": 1440, "x": 29.9, "y": 32.8 });
	steps[2]["when"] = json!([{ "k": "level", "op": ">=", "n": 2 }]);
	run(&r#"
		w.complete({783})
		w.learnSkill(186, "Mining", 10)
		save(@ROUTE@)
		assert(E.OpenTab(id))
		visit(1)
		assert(E.IsReplayingStep(2) and E.GetWaypoint().x == 30.4 and E.GoalDone(2, 1))
		w.setLevel(2)
		visit(2)
		assert(E.IsReplayingStep(3) and E.GetWaypoint().x == 29.9 and E.GoalDone(3, 1))
		assert(E.ContinueRoute() and E.GetStepIndex() == 4)
		"#
	.replace("@ROUTE@", &import_literal(&route)));
}

#[test]
fn labeled_ashenvale_forward_jump_can_leave_a_replay() {
	let mut route = labeled_route("keep");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[1]["skipto"] = json!([{ "to": "road", "when": { "k": "level", "op": ">=", "n": 2 } }]);
	run(&r#"
		save(@ROUTE@)
		stub.fire("QUEST_LOG_UPDATE")
		assert(E.OpenTab(id))
		for i = 1, 3 do visit(i) end
		assert(E.IsReplayingStep(2))
		w.setLevel(2)
		stub.advance(1.2)
		assert(E.GetStepIndex() == 4 and not E.IsReplayingStep(4), "expected regular step 4, got " .. tostring(E.GetStepIndex()))
		"#
	.replace("@ROUTE@", &import_literal(&route)));
}

#[test]
fn labeled_ashenvale_continues_past_an_empty_replay() {
	let mut route = labeled_route("keep");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[1]["goals"] = json!([{ "t": "level", "level": 1 }]);
	steps[2]["goals"] = steps[1]["goals"].clone();
	run_route(
		&route,
		r#"
		visit(1)
		assert(E.GetStepIndex() == 4 and not E.IsReplayingStep(4))
	"#,
	);
}

#[test]
fn labeled_ashenvale_cannot_cycle_while_stationary_at_overlapping_waypoints() {
	let mut route = labeled_route("keep");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[2]["goals"] = steps[1]["goals"].clone();
	run_route(
		&route,
		r#"
		visit(1)
		visit(2)
		stub.advance(4)
		assert(E.GetStepIndex() == 3 and E.IsReplayingStep(3))
		stub.advance(4)
		assert(E.GetStepIndex() == 3)
		assert(E.Skip() == 3 and E.GetStepIndex() == 2)
	"#,
	);
}

#[test]
fn labeled_ashenvale_maps_replay_position_when_an_import_update_inserts_a_step() {
	let route = labeled_route("keep");
	let mut update = route.clone();
	update["guide"]["version"] = json!(9);
	let steps = update["guide"]["steps"].as_array_mut().unwrap();
	steps.insert(0, json!({ "title": "Approach", "goals": [{ "t": "level", "level": 1 }] }));
	run(&r#"
		save(@ROUTE@)
		assert(E.OpenTab(id))
		for i = 1, 3 do visit(i) end
		visit(2)
		assert(E.GetStepIndex() == 3 and E.IsReplayingStep(3))
		assert(save(@UPDATE@).state == "update")
		assert(E.GetStepIndex() == 4 and E.IsReplayingStep(4))
		assert(E.ContinueRoute() and E.GetStepIndex() == 5)
		"#
	.replace("@ROUTE@", &import_literal(&route))
	.replace("@UPDATE@", &import_literal(&update)));
}

// The ranges mirror the live test guide: 1–3 reset, 4–6 keep, then ordinary stops.
fn menu_route() -> Value {
	let mut route = ashenvale_mining();
	route["format"] = json!(13);
	route["guide"].as_object_mut().unwrap().remove("loop");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[0]["label"] = json!("reset-start");
	steps[2]["loop"] = json!({ "to": "reset-start", "mode": "reset" });
	steps[3]["label"] = json!("keep-start");
	steps[5]["loop"] = json!({ "to": "keep-start", "mode": "keep" });
	route
}

const MENU_HELPERS: &str = r#"
local function menu_row(text)
	Polestar.UI.GuideFrame.menuButton:Click()
	for _, row in ipairs(PolestarMenu.rows) do
		if row:IsShown() and row.Text:GetText() == text then return row end
	end
	error(text .. " was absent from the guide menu")
end

local function continue_route()
	menu_row("Continue route"):Click()
end

local function enter_second_loop()
	for i = 1, 3 do visit(i) end
	assert(E.GetLiveStep() == 1)
	continue_route()
	assert(E.GetLiveStep() == 4)
end

local function assert_at_step_seven()
	assert(E.GetLiveStep() == 7 and E.GetStepIndex() == 7,
		"Continue route should lead to step 7, got " .. tostring(E.GetStepIndex()))
	local wp = assert(E.GetWaypoint())
	assert(wp.stepIndex == 7 and wp.x == 22.9 and wp.y == 27.7)
end
"#;

fn run_menu(script: &str) {
	let route = import_literal(&menu_route());
	run_with(
		WITH_MENU,
		None,
		&format!(
			"{MENU_HELPERS}
open({route})
{script}"
		),
	);
}

#[test]
fn the_continue_route_menu_leaves_the_second_loop_on_its_first_pass() {
	for in_combat in [false, true] {
		run_menu(&format!(
			r#"
			enter_second_loop()
			visit(4)
			assert(E.GetLiveStep() == 5 and not E.IsReplayingStep(5))
			stub.inCombat = {in_combat}
			if stub.inCombat then stub.fire("PLAYER_REGEN_DISABLED") end
			continue_route()
			assert_at_step_seven()
		"#
		));
	}
}

#[test]
fn resetting_progress_forgets_the_first_visit_after_the_loop() {
	for (position, from_step) in [("visit(4)", 5), ("w.moveTo(1440, 35, 35); stub.advance(1.2)", 4)] {
		run_menu(&format!(
			r#"
			enter_second_loop()
			continue_route()
			visit(7)
			assert(E.GetLiveStep() == 8)

			local reset = menu_row("Reset guide progress")
			reset:Click()
			reset:Click()
			enter_second_loop()
			{position}
			assert(E.GetLiveStep() == {from_step})
			assert(not E.GoalDone(7, 1), "reset must forget the earlier arrival at step 7")

			continue_route()
			assert_at_step_seven()
		"#
		));
	}
}

const UNDO_BANNER: &str = r#"
local function undo_banner()
	local b = Polestar.UI.GuideFrame.parts.banner
	assert(b:IsShown() and b.Jump:IsShown() and b.Jump.Label:GetText() == "Undo",
		"expected the Undo banner, got " .. tostring(b.Text:GetText()))
	b.Jump:Click()
end
"#;

fn run_undo(route: &Value, script: &str) {
	run_with(WITH_MENU, None, &format!("{UNDO_BANNER}\nopen({})\n{script}", import_literal(route)));
}

#[test]
fn replay_skip_banner_undo_rolls_back_later_ticks_skips_and_continue() {
	for mode in ["reset", "keep"] {
		run_undo(
			&labeled_route(mode),
			r#"
			for i = 1, 3 do visit(i) end
			assert(E.IsReplayingStep(2))
			local events = {}
			Polestar.On("PLAYER_SKIPPED_STEP", function(g, i)
				assert(g == id)
				events[#events + 1] = i
			end)
			assert(E.Skip() == 2 and s.skipped[id][2])
			assert(E.ContinueRoute() and E.GetLiveStep() == 4)
			assert(E.ToggleGoal(4, 1))
			assert(E.Skip() == 5)
			assert(#events == 2 and events[1] == 2 and events[2] == 5)
			undo_banner()
			assert(E.GetStepIndex() == 2 and E.IsReplayingStep(2))
			assert(s.manual[id]["1:1"] and not s.manual[id]["4:1"])
			assert(not s.skipped[id])
			"#,
		);
	}
}

#[test]
fn reset_and_whole_guide_rollover_keep_the_skip_offer() {
	run_undo(
		&labeled_route("reset"),
		r#"
		for i = 1, 3 do visit(i) end
		visit(2)
		assert(E.IsReplayingStep(3))
		assert(E.Skip() == 3 and E.GetLiveStep() == 2 and not s.skipped[id])
		undo_banner()
		assert(E.IsReplayingStep(3) and s.manual[id]["2:1"])
		"#,
	);
	let mut route = ashenvale_mining();
	route["guide"]["steps"].as_array_mut().unwrap().truncate(2);
	run_undo(
		&route,
		r#"
		visit(1)
		assert(E.Skip() == 2 and E.GetLiveStep() == 1 and not s.skipped[id])
		undo_banner()
		assert(E.GetLiveStep() == 2 and s.manual[id]["1:1"])
		"#,
	);
}

#[test]
fn ordinary_banner_restores_the_browsed_step_and_party_batch() {
	run_undo(
		&legacy_route(),
		r#"
		E.Goto(3)
		assert(E.GetLiveStep() == 1 and E.Skip() == 3 and s.skipped[id][3])
		assert(E.ToggleGoal(4, 1))
		undo_banner()
		assert(E.GetStepIndex() == 3 and E.GetLiveStep() == 1)
		assert(not s.skipped[id] and not s.manual[id])
		assert(E.SkipUpTo(4) == 3)
		assert(E.GetLiveStep() == 4)
		undo_banner()
		assert(E.GetStepIndex() == 1 and E.GetLiveStep() == 1 and not s.skipped[id])
		"#,
	);
}

#[test]
fn replay_party_batch_saves_the_stops_and_undo_restores_the_cursor() {
	for mode in ["reset", "keep"] {
		for replay in [false, true] {
			let mut route = labeled_route(mode);
			let steps = route["guide"]["steps"].as_array_mut().unwrap();
			steps.truncate(4);
			steps.remove(0);
			steps[2].as_object_mut().unwrap().remove("label");
			let start = if replay { "visit(1); visit(2)" } else { "" };
			run_undo(
				&route,
				&format!(
					r#"
				{start}
				assert(E.GetLiveStep() == 1 and E.IsReplayingStep(1) == {replay})
				assert(E.SkipUpTo(3) == 2 and E.GetLiveStep() == 3)
				assert(s.skipped[id][1] and s.skipped[id][2])
				undo_banner()
				assert(E.GetLiveStep() == 1 and E.IsReplayingStep(1) == {replay} and not s.skipped[id])
			"#
				),
			);
		}
	}
}

#[test]
fn party_sync_stays_in_the_loop_when_the_target_is_inside_or_work_is_protected() {
	run_undo(
		&labeled_route("reset"),
		r#"
		for i = 1, 3 do visit(i) end
		assert(E.SkipUpTo(3) == 1 and E.IsReplayingStep(3))
		undo_banner()
		local keep = E.GetGuide().steps[2]
		assert(E.SkipUpTo(4, function(step) return step == keep end) == 1)
		assert(E.IsReplayingStep(2) and s.skipped[id][3] and not s.skipped[id][2])
		undo_banner()
		assert(E.IsReplayingStep(2) and not s.skipped[id])
	"#,
	);
}

#[test]
fn party_sync_can_cross_multiple_ranges_without_resetting_earlier_progress() {
	run_undo(
		&labeled_route("reset"),
		r#"
		assert(E.ToggleGoal(1, 1))
		assert(E.SkipUpTo(6) == 4 and E.GetLiveStep() == 6)
		assert(s.manual[id]["1:1"] == "tick")
		for i = 2, 5 do assert(s.skipped[id][i]) end
		undo_banner()
		assert(E.GetLiveStep() == 2 and not s.skipped[id] and s.manual[id]["1:1"] == "tick")
	"#,
	);
}

#[test]
fn reopening_then_skipping_a_batch_member_gives_it_independent_progress() {
	for reopen in ["assert(E.Unskip(2))", "E.Goto(2)"] {
		run_undo(
			&legacy_route(),
			&format!(
				r#"
			assert(E.SkipUpTo(3) == 2)
			assert(E.Unskip(1) and not E.GetStepView(2).skipped)
			assert(E.SkipUpTo(3) == 2)
			{reopen}
			assert(not E.GetStepView(2).skipped)
			E.Goto(2)
			assert(E.Skip() == 2)
			assert(E.Unskip(1) and s.skipped[id][2])
		"#
			),
		);
	}
}

#[test]
fn directly_unskipping_the_first_party_skip_reopens_its_batch_in_the_current_lap() {
	let mut route = labeled_route("keep");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[2].as_object_mut().unwrap().remove("loop");
	steps[3].as_object_mut().unwrap().remove("label");
	steps[3]["loop"] = json!({ "to": "ridge", "mode": "keep" });
	steps[4].as_object_mut().unwrap().remove("loop");
	run_undo(
		&route,
		r#"
		for i = 1, 4 do visit(i) end
		assert(E.IsReplayingStep(2))
		assert(E.SkipUpTo(4) == 2 and E.IsReplayingStep(4))
		assert(E.Unskip(2) and E.IsReplayingStep(2))
		assert(not E.IsStepSkipped(3))
		visit(2)
		assert(E.IsReplayingStep(3), "the batch skip must also be removed from the lap")
	"#,
	);
}

#[test]
fn keep_replay_undo_reopens_a_stop_with_an_earlier_saved_skip() {
	run_undo(
		&labeled_route("keep"),
		r#"
		visit(1)
		visit(2)
		assert(E.Skip() == 3 and E.IsReplayingStep(2))
		stub.advance(21)
		visit(2)
		assert(E.IsReplayingStep(3) and s.skipped[id][3])
		local UI = Polestar.UI
		assert(UI.GuideFrame.parts.nav.Skip:IsEnabled(), "the replay stop can still be skipped")
		UI.StepList.Toggle(true)
		stub.advance(0.3)
		local row = UI.StepList.rowOf[3]
		assert(row.G[1].Unskip:IsShown() and row.G[1].Text:GetText() == "You skipped this step.",
			"the retained skip is visible in the step list")
		UI.StepList.Toggle(false)
		assert(E.Skip() == 3 and E.IsReplayingStep(2))
		undo_banner()
		assert(E.IsReplayingStep(3) and not s.skipped[id])
		"#,
	);
}

#[test]
fn direct_unskip_keeps_later_progress_and_the_banner_window_expires() {
	run_undo(
		&labeled_route("keep"),
		r#"
		for i = 1, 3 do visit(i) end
		assert(E.Skip() == 2 and s.skipped[id][2])
		assert(E.ToggleGoal(4, 1))
		assert(E.Unskip(2) and E.IsReplayingStep(2))
		assert(s.manual[id]["4:1"] == "tick" and not E.GetSkipUndo())
		assert(E.Skip() == 2 and E.GetSkipUndo())
		stub.advance(21)
		assert(not E.GetSkipUndo() and not E.UndoSkip() and s.skipped[id][2])
		"#,
	);
}

#[test]
fn replay_goto_accepts_an_alternate_candidate_and_an_indoor_entrance() {
	let mut route = labeled_route("keep");
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps[1]["goals"][0]["r"] = json!(5);
	steps[1]["goals"][0]["candidates"] = json!([
		{ "map": 1440, "x": 30.4, "y": 29.7, "faction": "A", "z": 90 },
		{ "map": 1440, "x": 42.0, "y": 40.0, "faction": "A", "z": 110 },
		{ "map": 1440, "x": 44.0, "y": 40.0, "faction": "H" }
	]);
	steps[2]["goals"][0]["area"] = json!(365);
	run_undo(
		&route,
		r#"
		local cave = "Burning Blade Coven"
		w.addAreaName(365, cave)
		-- Enter the replay far from the candidates so its displayed point
		-- differs from the alternate point we actually visit.
		visit(1)
		w.moveTo(1440, 30.4, 29.7, 90)
		stub.advance(1.2)
		visit(3)
		assert(E.IsReplayingStep(2) and E.GetWaypoint().x == 30.4)
		w.moveTo(1440, 44, 40)
		stub.advance(1.2)
		assert(E.IsReplayingStep(2), "a candidate for the other faction counted")
		w.moveTo(1440, 42, 40, 90)
		stub.advance(1.2)
		assert(E.IsReplayingStep(2), "the alternate must use its own floor")
		w.moveTo(1440, 42, 40, 110)
		stub.advance(1.2)
		assert(E.IsReplayingStep(3), "the eligible alternate candidate did not count")
		w.subzone = cave
		w.indoors = false
		stub.advance(1.2)
		assert(E.IsReplayingStep(3), "the outdoor subzone counted")
		w.indoors = true
		w.moveTo(1440, 40, 43)
		stub.advance(1.2)
		assert(E.IsReplayingStep(2), "the indoor entrance did not count")
		"#,
	);
}

#[test]
fn banner_undo_follows_the_automatic_handoff_and_keeps_successor_progress() {
	run_with(
		WITH_MENU,
		None,
		&format!(
			r#"
			{TEST_PACK}
			{TEST_SOURCE}
			{UNDO_BANNER}
			local source, nextGuide = "test/undo-source", "test/undo-next"
			Polestar.RegisterGuide({{ id = source, pack = "test", title = "Source", minLevel = 1, maxLevel = 12,
				next = nextGuide, steps = {{
					{{ goals = {{ {{ t = "goto", map = 1429, x = 30, y = 30 }} }} }},
					{{ goals = {{ {{ t = "goto", map = 1429, x = 40, y = 40 }} }} }},
				}},
			}})
			Polestar.RegisterGuide({{ id = nextGuide, pack = "test", title = "Successor", minLevel = 12, maxLevel = 16,
				steps = {{
					{{ goals = {{ {{ t = "goto", map = 1429, x = 50, y = 50 }} }} }},
					{{ goals = {{ {{ t = "goto", map = 1429, x = 60, y = 60 }} }} }},
				}},
			}})
			Polestar.Set("behavior.guideEnd", "continue")
			assert(E.OpenTab(source))
			stub.advance(0.6)
			assert(E.ToggleGoal(1, 1))
			assert(E.Skip() == 2 and E.GetGuide().id == nextGuide)
			assert(E.ToggleGoal(1, 1))
			undo_banner()
			assert(E.GetGuide().id == source and E.GetLiveStep() == 2 and #E.GetTabs() == 2)
			assert(not s.skipped[source] and not s.guideDone[source])
			assert(s.manual[source]["1:1"] and s.manual[nextGuide]["1:1"])
			"#,
		),
	);
}

#[test]
fn banner_undo_restores_arrival_and_wait_after_a_deferred_guide_handoff() {
	run_with(
		WITH_MENU,
		None,
		&format!(
			r#"
			{TEST_PACK}
			{TEST_SOURCE}
			{UNDO_BANNER}
			local source, nextGuide = "test/undo-deferred", "test/undo-next"
			Polestar.RegisterGuide({{ id = source, pack = "test", title = "Source", minLevel = 1, maxLevel = 12,
				next = nextGuide, stepCount = 2, stepsSrc = [[return {{
					{{ goals = {{ {{ t = "task", text = "Get ready" }} }} }},
					{{ goals = {{
						{{ t = "goto", map = 1429, x = 30, y = 30 }},
						{{ t = "wait", seconds = 30, text = "The boat docks" }},
					}} }},
				}}]],
			}})
			Polestar.RegisterGuide({{ id = nextGuide, pack = "test", title = "Successor", minLevel = 12, maxLevel = 16,
				steps = {{
					{{ goals = {{ {{ t = "task", text = "Get aboard" }} }} }},
					{{ goals = {{ {{ t = "level", level = 16 }} }} }},
				}},
			}})
			local function seconds_left()
				return E.GetStepView(2).goals[2].progress.cur
			end
			Polestar.Set("behavior.guideEnd", "continue")
			assert(E.OpenTab(source))
			stub.advance(0.6)
			assert(E.ToggleGoal(1, 1) and E.GetLiveStep() == 2)
			w.moveTo(1429, 30, 30)
			stub.advance(4.2)
			assert(E.GoalDone(2, 1), "expected to arrive before skipping")
			local before = seconds_left()
			assert(before > 0 and before < 30, "expected the wait to have started")

			assert(E.Skip() == 2 and E.GetGuide().id == nextGuide)
			assert(rawget(G.Get(source), "steps") == nil, "the source steps should be unloaded")
			assert(E.ToggleGoal(1, 1))
			w.moveTo(1429, 48, 42)
			stub.advance(2)

			undo_banner()
			assert(E.GetGuide().id == source and E.GetLiveStep() == 2 and #E.GetTabs() == 2)
			assert(E.GoalDone(2, 1), "Undo lost the arrival recorded before handoff")
			assert(seconds_left() == before - 2, "Undo should keep counting from the original wait start")
			assert(s.manual[nextGuide]["1:1"], "Undo lost the successor's tick")
			"#,
		),
	);
}

#[test]
fn banner_undo_respects_a_quest_accepted_after_the_skip() {
	let mut route = legacy_route();
	let goals = &mut route["guide"]["steps"][0]["goals"];
	goals[0] = json!({ "t": "accept", "quest": 783, "title": "A Threat Within", "map": 1440, "x": 33.6, "y": 28 });
	run_undo(
		&route,
		r#"
		assert(E.Skip() == 1)
		w.accept(783, {})
		stub.advance(0.6)
		undo_banner()
		assert(E.GetStepIndex() == 1 and E.GetLiveStep() == 2 and E.GoalDone(1, 1))
		assert(not s.skipped[id])
		"#,
	);
}

#[test]
fn replay_goto_on_the_wrong_floor_does_not_arrive() {
	let mut route = labeled_route("keep");
	route["guide"]["steps"][1]["goals"][0]["z"] = json!(110);
	route["guide"]["steps"][1]["goals"][0]["r"] = json!(5);
	run_undo(
		&route,
		r#"
		-- Use changing measured heights so the client reports usable Z.
		visit(1)
		w.moveTo(1440, 30.4, 29.7, 110)
		stub.advance(1.2)
		visit(3)
		assert(E.IsReplayingStep(2))
		w.moveTo(1440, 30.4, 29.7, 100)
		stub.advance(1.2)
		assert(E.IsReplayingStep(2), "the wrong floor counted")
		w.moveTo(1440, 30.4, 29.7, 110)
		stub.advance(1.2)
		assert(E.IsReplayingStep(3), "the right floor did not count")
		"#,
	);
}

#[test]
fn height_bearing_area_goto_requires_its_floor_on_first_pass_and_replay() {
	let mut route = labeled_route("keep");
	let goal = &mut route["guide"]["steps"][1]["goals"][0];
	goal["area"] = json!(365);
	goal["z"] = json!(110);
	goal["r"] = json!(5);
	run_undo(
		&route,
		r#"
		w.addAreaName(365, "Burning Blade Coven")
		visit(1)
		for pass = 1, 3 do
			assert(E.GetLiveStep() == 2)
			w.subzone, w.indoors = "", false
			w.moveTo(1440, 44, 40, 100)
			stub.advance(1.2)
			w.subzone, w.indoors = "Burning Blade Coven", true
			w.moveTo(1440, 44, 40, 110)
			stub.advance(1.2)
			assert(E.GetLiveStep() == 2, "entering far from a height-bearing point counted")
			w.moveTo(1440, 30.4, 29.7, pass == 1 and 100 or 120)
			stub.advance(1.2)
			assert(E.GetLiveStep() == 2, "the wrong floor counted")
			w.moveTo(1440, 30.4, 29.7, pass ~= 3 and 110 or nil)
			stub.advance(1.2)
			assert(E.GetLiveStep() == 3, "the right floor or heightless fallback did not count")
			visit(3)
		end
	"#,
	);
}

#[test]
fn stacked_waypoints_replay_with_vertical_movement_alone() {
	let mut route = labeled_route("keep");
	for (index, z) in [(1, 110), (2, 100)] {
		let goal = &mut route["guide"]["steps"][index]["goals"][0];
		goal["x"] = json!(30.4);
		goal["y"] = json!(29.7);
		goal["z"] = json!(z);
		goal["r"] = json!(5);
	}
	run_undo(
		&route,
		r#"
		local function floor(z)
			w.moveTo(1440, 30.4, 29.7, z)
			stub.advance(1.2)
		end
		visit(1)
		floor(110)
		floor(100)
		assert(E.IsReplayingStep(2))
		floor(110)
		assert(E.IsReplayingStep(3))
		floor(110.5)
		assert(E.IsReplayingStep(3))
		floor(100)
		assert(E.IsReplayingStep(2), "the next floor should count at unchanged XY")
	"#,
	);
}

fn run_wait_route(mode: &str, script: &str) {
	let mut route = if mode == "whole guide" { ashenvale_mining() } else { labeled_route(mode) };
	let steps = route["guide"]["steps"].as_array_mut().unwrap();
	steps.truncate(3);
	steps.remove(if mode == "whole guide" { 1 } else { 0 });
	let goals = steps[1]["goals"].as_array_mut().unwrap();
	goals.truncate(1);
	let wait = json!({ "t": "wait", "seconds": 20, "text": "Wait for the stop" });
	if mode == "whole guide" {
		// Legacy looping imports require plain waypoints. Add a wait after opening
		// a valid import to exercise the engine's whole-guide reset path.
		let wait = lua_value(&wait);
		run_undo(&route, &format!("table.insert(E.GetGuide().steps[2].goals, {wait})\n{script}"));
	} else {
		goals.push(wait);
		run_undo(&route, script);
	}
}

#[test]
fn reset_laps_restart_waits_after_the_approach_and_keep_laps_retain_them() {
	for mode in ["reset", "keep", "whole guide"] {
		let keeps_wait = mode == "keep";
		run_wait_route(
			mode,
			&format!(
				r#"
			local function at(step)
				assert(E.GetLiveStep() == step, "{mode} lap: expected " .. step .. ", got " .. tostring(E.GetLiveStep()))
			end
			visit(1)
			visit(2)
			at(2)
			assert(not E.GoalDone(2, 2))
			stub.advance(21)
			at(1)
			visit(1)
			stub.advance(21)
			at(2)
			visit(2)
			if {keeps_wait} then
				at(1)
				assert(E.GoalDone(2, 2))
			else
				at(2)
				assert(not E.GoalDone(2, 2))
				stub.advance(16)
				assert(E.GetLiveStep() == 2 and not E.GoalDone(2, 2))
				stub.advance(5)
				at(1)
			end
		"#
			),
		);
	}
}

#[test]
fn skipping_a_partial_wait_restarts_it_but_banner_undo_restores_its_clock() {
	for mode in ["reset", "whole guide"] {
		run_wait_route(
			mode,
			r#"
			visit(1)
			visit(2)
			stub.advance(8)
			assert(E.GetLiveStep() == 2 and not E.GoalDone(2, 2))
			assert(E.Skip() == 2 and E.GetLiveStep() == 1)
			stub.advance(2)
			undo_banner()
			assert(E.GetLiveStep() == 2 and not E.GoalDone(2, 2))
			stub.advance(11)
			assert(E.GetLiveStep() == 1, "Undo should restore the countdown from the first lap")
			visit(1)
			visit(2)
			stub.advance(8)
			assert(E.Skip() == 2 and E.GetLiveStep() == 1)
			visit(1)
			visit(2)
			stub.advance(14)
			assert(E.GetLiveStep() == 2, "the new lap must wait the full 20 seconds")
			stub.advance(7)
			assert(E.GetLiveStep() == 1)
		"#,
		);
	}
}

#[test]
fn reset_progress_and_import_changes_invalidate_the_offer() {
	let route = labeled_route("reset");
	let mut update = route.clone();
	update["guide"]["version"] = json!(9);
	update["guide"]["steps"].as_array_mut().unwrap().push(json!({ "title": "Wait", "goals": [{ "t": "level", "level": 60 }] }));
	run_undo(
		&route,
		&format!(
			r#"
			assert(E.Skip() == 1 and E.GetSkipUndo())
			E.ResetProgress()
			assert(not E.GetSkipUndo())
			assert(E.Skip() == 1 and E.GetSkipUndo())
			assert(save({}).state == "update")
			assert(not E.GetSkipUndo() and not E.UndoSkip())
			"#,
			import_literal(&update),
		),
	);
}
