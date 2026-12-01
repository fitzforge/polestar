//! A subzone change (ZONE_CHANGED*) ranks every open tab's candidate goals again from where the player is now
//! (Core/Engine.lua Own.onContextEvent, pickFor): a travel plan to each of the first Own.PLANNED. Fitz's 0.4.4-rc2.4
//! probe: on a flight from Ratchet to Orgrimmar with three profession tabs open, each subzone flown over cost an
//! evaluation of 238-257 ms and 13-15 MB. On a taxi nobody can act on a pick: the zones flown over rank nothing,
//! landing (PLAYER_CONTROL_GAINED) ranks every tab again. Nothing else waits for the zone changes in the air: they
//! still evaluate, so the flight's own goals (an area discovered on the way, the flight's landing) are done as before.
//! Whether the player is on a taxi is the client's own answer (UnitOnTaxi) at each zone change: nothing is kept that
//! a disconnect, a taxi left without the control event or a /reload could leave behind.
//!
//! The Tailoring guide's first step ranks its vendors (Orgrimmar's, the Crossroads'); route plans are counted while
//! its tab is the one loaded.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK};
use serde_json::{json, Value};

fn pack(name: &str) -> String {
	let dir = addons_dir().join(name);
	if !dir.exists() {
		return String::new();
	}
	let files = dir_files(&dir).unwrap_or_else(|e| panic!("{e}"));
	let list: Vec<String> = files.iter().map(|f| lua_string(&f.to_string_lossy())).collect();
	format!("stub.packs[{}] = {{ {} }}\n", lua_string(name), list.join(", "))
}

const WORLD: &str = r#"
local w = stub.world
w.faction, w.race, w.raceName = "Horde", "Orc", "Orc"
w.level = 27
w.addMap(1454, { name = "Orgrimmar", c = 1, left = -3680.601, right = -5083.206, top = 2273.877, bottom = 1338.461 })
w.addMap(1413, { name = "The Barrens", c = 1, left = 2622.917, right = -7510.417, top = 1612.5, bottom = -5143.75 })
w.zone, w.subzone = "Orgrimmar", "Valley of Strength"
w.moveTo(1454, 47, 60)
"#;

const PRELUDE: &str = r#"
E, N, w = Polestar.Engine, Polestar.Nav, stub.world
TAILORING = "forever/professions/tailoring"
stub.advance(1)
if PolestarWelcome and PolestarWelcome:IsShown() then PolestarWelcome:Hide() end
plans = 0
local plan = N.PlanRoute
N.PlanRoute = function(...)
	local g = E.GetGuide()
	if g and g.id == TAILORING then plans = plans + 1 end
	return plan(...)
end
-- Tailoring's goal ranked by the Engine (its first one with two candidates or more), and its pick.
function candidateGoal()
	local g = E.GetGuide()
	for s = 1, #g.steps do
		for k, goal in ipairs(g.steps[s].goals) do
			if goal.candidates and #goal.candidates >= 2 and E.Applies(s) then return s, k end
		end
	end
end
function pick(step, gi)
	local v = E.GetStepView(step)
	local goal = v and v.goals[gi]
	return goal and (tostring(goal.npc or goal.object) .. "@" .. tostring(goal.map) .. ":" .. tostring(goal.x) .. ":" .. tostring(goal.y)) or "none"
end
-- A subzone of the Barrens reached at (x, y): the route plans it led to.
function zone(x, y, sub)
	w.moveTo(1413, x, y)
	stub.advance(0.1)
	plans = 0
	w.setZone("The Barrens", sub)
	stub.advance(1)
	return plans
end
function board()
	w.onTaxi = true
	stub.fire("PLAYER_CONTROL_LOST")
	stub.advance(1)
end
function land(x, y, sub)
	w.onTaxi = false
	w.moveTo(1413, x, y)
	w.zone, w.subzone = "The Barrens", sub
	stub.advance(0.1)
	plans = 0
	stub.fire("PLAYER_CONTROL_GAINED")
	stub.advance(1)
	return plans
end
"#;

fn run(before: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_packs.lua"],
		before: format!("{}{WORLD}{before}", pack("Polestar_Guides_Horde")),
		addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Guides")],
		login: true,
		script: format!("{TEST_PACK}\n{PRELUDE}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn zones_flown_over_rank_nothing_landing_in_another_zone_ranks_from_the_landing_spot() {
	let out = run(
		"",
		r#"
		E.SetGuide(TAILORING)
		stub.advance(1)
		local step, gi = candidateGoal()
		E.Goto(step)
		stub.advance(1)
		local out = { takeoff = pick(step, gi) }
		board()
		out.flying = { zone(51.5, 30, "Far Watch Post"), zone(51.5, 24, "The Dry Hills") }
		out.landed = land(51.5, 30.4, "The Crossroads")
		out.pickLanded = pick(step, gi)
		-- A fresh ranking from a spot 60 yd on: a subzone change on foot ranks again (within 50 yd of where the last one
		-- ranked, a doorway's, it does not: #5019).
		stub.advance(10)
		out.onFoot = zone(52.1, 30.4, "The Crossroads")
		out.pickFresh = pick(step, gi)
		emit(out)
		"#,
	);
	assert_eq!(out["flying"], json!([0, 0]), "subzones flown over: no route planned: {out}");
	assert!(out["landed"].as_i64().unwrap_or(0) >= 2, "landing ranks the candidates again: {out}");
	assert!(out["onFoot"].as_i64().unwrap_or(0) >= 1, "a subzone change on foot ranks them again: {out}");
	assert_ne!(out["takeoff"], out["pickLanded"], "the pick moved with the flight (Orgrimmar's vendor, then the Crossroads'): {out}");
	assert_eq!(out["pickLanded"], out["pickFresh"], "the pick on landing is a fresh ranking's: {out}");
}

#[test]
fn a_background_tab_ranks_nothing_in_the_air_by_distance_on_landing_and_in_full_once_shown() {
	let out = run(
		"",
		r#"
		Polestar.RegisterGuide({ id = "test/walk", pack = "test", title = "Walk", minLevel = 1, maxLevel = 60, steps = {
			{ title = "Far", goals = { { t = "goto", map = 1413, x = 45, y = 60, text = "Camp" } } },
		} })
		E.SetGuide("test/walk")
		stub.advance(1)
		E.OpenTab(TAILORING)
		stub.advance(1)
		local step = candidateGoal()
		E.Goto(step)
		stub.advance(1)
		E.SelectTab(1)
		stub.advance(1)
		board()
		local out = { flying = { zone(51.5, 30, "Far Watch Post"), zone(51.5, 24, "The Dry Hills") } }
		out.landed = land(51.5, 30.4, "The Crossroads")
		-- Shown, its places are ranked in full, with route plans from the landing spot.
		plans = 0
		E.SelectTab(2)
		stub.advance(1)
		out.shown = plans
		emit(out)
		"#,
	);
	assert_eq!(out["flying"], json!([0, 0]), "the background tab ranks nothing in the air: {out}");
	assert_eq!(out["landed"], 0, "landing ranks the background tab by distance, with no route planned: {out}");
	assert!(out["shown"].as_i64().unwrap_or(0) >= 2, "shown, the tab's places are ranked in full: {out}");
}

#[test]
fn a_flight_s_own_goals_are_done_in_the_air_and_on_landing() {
	let out = run(
		"",
		r#"
		Polestar.RegisterGuide({ id = "test/flight", pack = "test", title = "Flight", minLevel = 1, maxLevel = 60, steps = {
			{ title = "The Dry Hills", goals = { { t = "explore", map = 1413, x = 51.5, y = 24, text = "The Dry Hills" } } },
			{ title = "Fly to the Crossroads", goals = { { t = "fly", location = "The Crossroads", node = 25 } } },
			{ title = "Camp", goals = { { t = "goto", map = 1413, x = 45, y = 60, text = "Camp" } } },
		} })
		w.addArea(1413, 50, 22, 53, 26, 4242)
		E.SetGuide("test/flight")
		stub.advance(1)
		local out = { before = E.GetStepIndex() }
		board()
		zone(51.5, 24, "The Dry Hills")
		w.explore(4242)
		stub.advance(1)
		out.explored = E.GetStepIndex()
		land(51.5, 30.4, "The Crossroads")
		out.landed = E.GetStepIndex()
		emit(out)
		"#,
	);
	assert_eq!(out, json!({ "before": 1, "explored": 2, "landed": 3 }), "discovered in the air, landed at the Crossroads: {out}");
}

#[test]
fn a_taxi_left_without_the_control_event_leaves_nothing_behind() {
	// A disconnect in the air (the client logs back in at the landing) or a flight cut short: no PLAYER_CONTROL_GAINED.
	let out = run(
		"",
		r#"
		E.SetGuide(TAILORING)
		stub.advance(1)
		local step = candidateGoal()
		E.Goto(step)
		stub.advance(1)
		board()
		local out = { flying = zone(51.5, 30, "Far Watch Post") }
		w.onTaxi = false
		stub.advance(1)
		out.onFoot = zone(51.5, 24, "The Dry Hills")
		emit(out)
		"#,
	);
	assert_eq!(out["flying"], 0, "{out}");
	assert!(out["onFoot"].as_i64().unwrap_or(0) >= 1, "the first subzone on foot ranks again: {out}");
}

#[test]
fn a_reload_in_the_air_ranks_once_then_nothing_until_landing() {
	// /reload on a taxi: the saved tab comes back at login with no picks; its first evaluation ranks from the air.
	let out = run(
		r#"
		w.onTaxi = true
		w.moveTo(1413, 51.5, 36)
		w.zone, w.subzone = "The Barrens", ""
		PolestarCharDB = { tabs = { "forever/professions/tailoring" }, activeTab = 1, guide = "forever/professions/tailoring" }
		"#,
		r#"
		local out = { guide = E.GetGuide() and E.GetGuide().id, onTaxi = UnitOnTaxi("player") }
		local step, gi = candidateGoal()
		plans = 0
		out.pick = pick(step, gi)
		out.first = plans
		out.flying = { zone(51.5, 30, "Far Watch Post"), zone(51.5, 24, "The Dry Hills") }
		out.landed = land(51.5, 30.4, "The Crossroads")
		emit(out)
		"#,
	);
	assert_eq!(out["guide"], "forever/professions/tailoring", "the saved tab came back: {out}");
	assert_eq!(out["onTaxi"], true, "{out}");
	assert_ne!(out["pick"], "none", "ranked from the air after the reload: {out}");
	assert_eq!(out["flying"], json!([0, 0]), "{out}");
	assert!(out["landed"].as_i64().unwrap_or(0) >= 2, "{out}");
}

// #4841: Polestar hidden with its arrow ranks nothing again: the subzones walked through and a level-up while hidden
// price no candidate (Polestar.TravelCost, the Engine's travel estimate per candidate), in the loaded tab and in a
// background one. Showing it ranks once, from where the player is then: the same pick a fresh ranking makes there.
const HIDDEN: &str = r#"
costs = 0
local cost = Polestar.TravelCost
Polestar.TravelCost = function(...)
	costs = costs + 1
	return cost(...)
end
-- The class trainers, ranked once before hiding (the level-up's spell card names one, Engine.TrainingAdvice): a goal
-- never ranked still ranks the first time it is asked, hidden or not; only ranking it again waits.
function hide()
	E.TrainingAdvice()
	stub.advance(1)
	Polestar.SetHidden(true)
end
function walkHidden()
	costs = 0
	zone(51.5, 36, "Far Watch Post")
	zone(51.5, 33, "The Dry Hills")
	w.level = 28
	stub.fire("PLAYER_LEVEL_UP", 28)
	stub.advance(1)
	zone(51.5, 30.4, "The Crossroads")
	stub.advance(30)
	return costs
end
"#;

#[test]
fn hidden_polestar_ranks_nothing_again_while_walking_and_showing_it_ranks_once_as_a_fresh_ranking_would() {
	let out = run(
		"",
		&format!(
			"{HIDDEN}{}",
			r#"
		E.SetGuide(TAILORING)
		stub.advance(1)
		local step, gi = candidateGoal()
		E.Goto(step)
		stub.advance(1)
		local out = { before = pick(step, gi) }
		hide()
		out.hidden = walkHidden()
		out.pickHidden = pick(step, gi)
		costs = 0
		Polestar.SetHidden(false)
		stub.advance(1)
		out.shown = costs
		out.pickShown = pick(step, gi)
		-- A fresh ranking from the same spot: a subzone change on foot.
		stub.advance(10)
		out.onFoot = zone(51.6, 30.4, "The Crossroads")
		out.pickFresh = pick(step, gi)
		emit(out)
		"#
		),
	);
	assert_eq!(out["hidden"], 0, "hidden: no candidate priced again: {out}");
	assert_eq!(out["pickHidden"], out["before"], "hidden: the pick stays as it was: {out}");
	assert!(out["shown"].as_i64().unwrap_or(0) >= 2, "shown again: the candidates are ranked: {out}");
	assert_ne!(out["pickShown"], out["before"], "shown again: ranked from where the player is now: {out}");
	assert_eq!(out["pickShown"], out["pickFresh"], "the pick on showing is a fresh ranking's: {out}");
}

// With "Keep the arrow when hidden" the arrow's own goal is ranked again as the player walks on.
#[test]
fn hidden_keeping_the_arrow_ranks_the_arrow_s_goal_again() {
	let out = run(
		"",
		&format!(
			"{HIDDEN}{}",
			r#"
		E.SetGuide(TAILORING)
		stub.advance(1)
		local step, gi = candidateGoal()
		E.Goto(step)
		stub.advance(1)
		local out = { before = pick(step, gi) }
		Polestar.SetHideKeepsArrow(true)
		hide()
		out.kept = walkHidden()
		out.pickKept = pick(step, gi)
		emit(out)
		"#
		),
	);
	assert!(out["kept"].as_i64().unwrap_or(0) >= 2, "the kept arrow's goal is ranked again: {out}");
	assert_ne!(out["pickKept"], out["before"], "from where the player is now: {out}");
}

// A walk guide in the loaded tab (its live goal has no candidates) and Tailoring's candidate step in the background;
// `keep`: "Keep the arrow when hidden" on.
fn background(keep: bool) -> Value {
	run(
		"",
		&format!(
			"{HIDDEN}\nKEEP = {keep}\n{}",
			r#"
		Polestar.SetHideKeepsArrow(KEEP)
		Polestar.RegisterGuide({ id = "test/walk", pack = "test", title = "Walk", minLevel = 1, maxLevel = 60, steps = {
			{ title = "The Dry Hills", goals = { { t = "explore", map = 1413, x = 51.5, y = 33, text = "The Dry Hills" } } },
			{ title = "Camp", goals = { { t = "goto", map = 1413, x = 45, y = 60, text = "Camp" } } },
		} })
		w.addArea(1413, 50, 31, 53, 35, 4243)
		E.SetGuide("test/walk")
		stub.advance(1)
		E.OpenTab(TAILORING)
		stub.advance(1)
		local step = candidateGoal()
		E.Goto(step)
		stub.advance(1)
		E.SelectTab(1)
		stub.advance(1)
		local out = { before = E.GetStepIndex() }
		hide()
		costs = 0
		zone(51.5, 33, "The Dry Hills")
		w.explore(4243)
		stub.advance(1)
		out.explored = E.GetStepIndex()
		out.hidden = costs + walkHidden()
		costs = 0
		Polestar.SetHidden(false)
		stub.advance(1)
		out.shown = costs
		emit(out)
		"#
		),
	)
}

#[test]
fn hidden_polestar_ranks_nothing_again_in_a_background_tab_and_its_quest_log_steps_still_complete() {
	let out = background(false);
	assert_eq!(out["before"], 1, "{out}");
	assert_eq!(out["explored"], 2, "hidden, the guide still follows the player: {out}");
	assert_eq!(out["hidden"], 0, "hidden: the background tab ranks nothing again: {out}");
	assert!(out["shown"].as_i64().unwrap_or(0) >= 2, "shown again: the background tab is ranked: {out}");
}

// With the arrow kept, only the arrow's goal ranks again: a background tab still waits for Polestar to show.
#[test]
fn hidden_keeping_the_arrow_a_background_tab_still_ranks_nothing_again() {
	let out = background(true);
	assert_eq!(out["explored"], 2, "{out}");
	assert_eq!(out["hidden"], 0, "the background tab ranks nothing again: {out}");
	assert!(out["shown"].as_i64().unwrap_or(0) >= 2, "shown again: the background tab is ranked: {out}");
}
