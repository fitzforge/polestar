//! Journeys (addon/Polestar/Nav/Journey.lua, Nearby.lua): plan to anywhere from the world map and minimap, the
//! public Nav API, the TomTom stand-in and following TomTom's arrow, /way, nearby services, and the death helper
//! handing a picked point back. Runs Core/Init.lua + Nav/Nav.xml against tests/lua/stub_nav.lua, plus a
//! continent map, a world map canvas with click handlers and mouse foci. Test names cite the rows of
//! docs/NAV_QA.md they guard.

use std::collections::HashSet;

use forge_addontest::{emitted, is_match, lua_string, run::addons_dir, text, Addon, RunAddon};
use serde_json::{json, Value};

// Map 9100 "Testland" (continent type) holds 9000 "Testshire" at x, y 25..75; 9002 "The Barrens" lies west of
// it. The world map canvas records its click handlers; stub.canvasClick / stub.pinClick run them as
// Blizzard_MapCanvas does.
const WORLD: &str = r#"
local nav = stub.nav
nav.maps[9100] = { c = 0, top = 2000, bottom = -2000, left = 2000, right = -2000, name = "Testland" }
nav.maps[9002] = { c = 0, top = 1000, bottom = -1000, left = 3000, right = 1000, name = "The Barrens" }
nav.Compat.SKILL_LINES = { mining = 186, alchemy = 171, riding = 762 }
local types = { [9100] = 2, [9000] = 3, [9001] = 3, [9002] = 3 }
function C_Map.GetMapInfo(id)
	local m = nav.maps[id]
	if m then return { mapID = id, name = m.name, mapType = types[id], parentMapID = id == 9100 and 0 or 9100 } end
end
function C_Map.GetMapInfoAtPosition(map, x, y)
	if map == 9100 and x >= 0.25 and x <= 0.75 and y >= 0.25 and y <= 0.75 then
		return { mapID = 9000, mapType = 3, name = "Testshire" }
	end
end
function C_Map.GetBestMapForUnit() return 9000 end
function C_Map.GetMapChildrenInfo(root)
	if root ~= 9100 then return {} end
	return { { mapID = 9000, name = "Testshire", mapType = 3 }, { mapID = 9002, name = "The Barrens", mapType = 3 },
		{ mapID = 9003, name = "Test Ridge", mapType = 3 } }
end
stub.canvas = { handlers = {}, pinHandlers = {}, cursor = { 0.5, 0.5 }, over = true }
local map = WorldMapFrame
function map.AddCanvasClickHandler(_, fn) table.insert(stub.canvas.handlers, fn) end
function map.AddGlobalPinMouseActionHandler(_, fn) table.insert(stub.canvas.pinHandlers, fn) end
function map.GetNormalizedCursorPosition() return stub.canvas.cursor[1], stub.canvas.cursor[2] end
function map.ScrollContainer.IsMouseOver() return stub.canvas.over end
MapCanvasMixin = { MouseAction = { Click = 1 } }
stub.foci = {}
function GetMouseFoci() return stub.foci end
function stub.canvasClick(button)
	local took = false
	for _, fn in ipairs(stub.canvas.handlers) do if fn(WorldMapFrame, button or "LeftButton") then took = true end end
	return took
end
function stub.pinClick(button)
	local took = false
	for _, fn in ipairs(stub.canvas.pinHandlers) do if fn(WorldMapFrame, 1, button or "LeftButton") then took = true end end
	return took
end
stub.menus = {}
Menu = { ModifyMenu = function(tag, fn) stub.menus[tag] = fn end }
"#;

const PRELUDE: &str = r#"
local N = Polestar.Nav
local API = N.API
local J = N.journey
local nav = stub.nav
local function label() local t = N.GetTarget(); return t and t.label or false end
local function said(text)
	for _, m in ipairs(stub.messages) do if m:find(text, 1, true) then return true end end
	return false
end
local function keys(shift, alt, ctrl) stub.keys.shift, stub.keys.alt, stub.keys.ctrl = shift or false, alt or false, ctrl or false end
"#;

fn run_with(script: &str, before: &str, saved: Option<&str>, login: bool) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Core/ProfessionTrainers.lua", "Nav/Nav.xml"])],
		before: format!("{WORLD}{before}"),
		saved: saved.map(|s| ("Polestar".to_string(), s.to_string())).into_iter().collect(),
		login,
		script: format!("{PRELUDE}{script}"),
	})
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, "", None, true)
}

fn near(a: &Value, b: f64) -> bool {
	a.as_f64().is_some_and(|a| (a - b).abs() <= 1e-6)
}

// ---------------------------------------------------------------------------
// Plan to anywhere
// ---------------------------------------------------------------------------

#[test]
fn plan_anywhere_shift_click_on_the_world_map_points_the_arrow_there_named_after_the_zone_the_same_spot_again_lets_it_go() {
	let out = run(r#"
		nav.setWaypoint({ map = 9000, x = 50, y = 50, label = "Guide step", stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 })
		nav.showWorldMap(9000)
		keys(true)
		stub.canvas.cursor = { 0.7, 0.3 }
		local took = stub.canvasClick()
		local t = N.GetTarget()
		emit({ took = took, label = t.label, x = t.x, y = t.y, map = t.map, override = N.IsOverride() })
		stub.canvas.cursor = { 0.705, 0.3 } -- 10 yd away: the same spot
		stub.canvasClick()
		emit({ label = label(), override = N.IsOverride() })
		keys(false)
		emit({ took = stub.canvasClick(), label = label() })
	"#);
	assert_eq!(out[0], json!({ "took": true, "label": "Testshire 70, 30", "x": 70, "y": 30, "map": 9000, "override": true }));
	assert_eq!(out[1], json!({ "label": "Guide step", "override": false }));
	assert_eq!(out[2], json!({ "took": false, "label": "Guide step" }), "a plain click stays the map's own");
}

// #3843: a point the player picks on the map is marked as theirs (`mine`), so the guide window can say the arrow is
// on it; a point set any other way (a goal's line clicked in the guide window, another addon's API.Navigate) is not.
#[test]
fn plan_anywhere_a_picked_point_is_the_players_own_a_goal_click_or_another_addons_point_is_not() {
	let out = run(r#"
		nav.showWorldMap(9000)
		keys(true)
		stub.canvas.cursor = { 0.7, 0.3 }
		stub.canvasClick()
		local picked = N.GetTarget().mine == true
		local way = J.PlanTo(9000, 40, 60, "Camp")
		local wayMine = way and way.mine == true
		local goal = N.SetTarget(9000, 30, 30, "Kill Stranglethorn Tiger")
		local goalMine = goal.mine == true
		API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
		emit({ picked = picked, way = wayMine, goal = goalMine, api = N.GetTarget().mine == true, override = N.IsOverride() })
	"#);
	assert_eq!(out[0], json!({ "picked": true, "way": true, "goal": false, "api": false, "override": true }));
}

#[test]
fn plan_anywhere_a_continent_click_lands_on_the_zone_under_it_c13_open_sea_prints_a_line_and_plans_nothing() {
	let out = run(r#"
		nav.showWorldMap(9100)
		keys(true)
		stub.canvas.cursor = { 0.6, 0.4 } -- world (400, -400): Testshire (70, 30)
		stub.canvasClick()
		local t = N.GetTarget()
		emit({ map = t.map, x = t.x, y = t.y, label = t.label })
		N.ClearTarget()
		stub.messages = {}
		stub.canvas.cursor = { 0.1, 0.1 }
		emit({ took = stub.canvasClick(), target = N.GetTarget() == nil, said = said("No route can be planned to that spot.") })
	"#);
	let zone = &out[0];
	assert_eq!(zone["map"], 9000);
	assert!(near(&zone["x"], 70.0) && near(&zone["y"], 30.0), "{zone}");
	assert_eq!(zone["label"], "Testshire 70, 30");
	assert_eq!(out[1], json!({ "took": true, "target": true, "said": true }));
}

#[test]
fn plan_anywhere_shift_click_with_a_chat_edit_box_open_links_into_chat_and_plans_nothing_row_8() {
	let out = run(r#"
		ChatEdit_GetActiveWindow = function() return {} end
		nav.showWorldMap(9000)
		keys(true)
		stub.canvas.cursor = { 0.7, 0.3 }
		local canvas = stub.canvasClick()
		N.SetTarget(9000, 60, 60, "Picked")
		local pin = stub.pinClick()
		emit({ canvas = canvas, pin = pin, label = label() })
	"#);
	assert_eq!(out[0], json!({ "canvas": false, "pin": false, "label": "Picked" }));
}

#[test]
fn plan_anywhere_shift_click_on_the_planned_spot_s_own_pin_lets_it_go_pins_take_canvas_clicks() {
	let out = run(r#"
		nav.showWorldMap(9000)
		keys(true)
		stub.canvas.cursor = { 0.7, 0.3 }
		stub.canvasClick()
		local targetPin
		for _, p in ipairs(nav.pins()) do if p.data.layer.name == "nav.target" then targetPin = p end end
		nav.click(targetPin, "LeftButton")
		emit({ pin = targetPin ~= nil, target = N.GetTarget() == nil })
		-- Shift with Ctrl still releases the pin, but never plans on the canvas.
		stub.canvasClick()
		keys(true, false, true)
		for _, p in ipairs(nav.pins()) do if p.data.layer.name == "nav.target" then nav.click(p) end end
		emit({ released = N.GetTarget() == nil, took = stub.canvasClick() })
	"#);
	assert_eq!(out[0], json!({ "pin": true, "target": true }));
	assert_eq!(out[1], json!({ "released": true, "took": false }));
}

#[test]
fn plan_anywhere_alt_click_plans_over_map_icons_by_their_name_and_leaves_polestar_s_clickable_pins_alone_row_9() {
	let out = run(r#"
		nav.showWorldMap(9000)
		keys(false, true)
		stub.canvas.cursor = { 0.25, 0.75 }
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		local t = N.GetTarget()
		emit({ x = t.x, y = t.y, label = t.label })
		stub.foci = { { pinTemplate = "FlightPointPinTemplate", poiInfo = { name = "West Hold" },
			GetMap = function() return WorldMapFrame end, GetPosition = function() return 0.1, 0.5 end } }
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		t = N.GetTarget()
		emit({ x = t.x, y = t.y, label = t.label })
		Polestar.Pins.SetLayer("test.click", { { map = 9000, x = 90, y = 90, onClick = function() end } })
		for _, p in ipairs(nav.pins()) do if p.data.layer.name == "test.click" then stub.foci = { p } end end
		stub.canvas.cursor = { 0.9, 0.9 }
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		emit(label())
		stub.foci = {}
		keys(true, true) -- Shift with Alt is neither
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		emit(label())
	"#);
	assert_eq!(out[0], json!({ "x": 25, "y": 75, "label": "Testshire 25, 75" }));
	assert_eq!(out[1], json!({ "x": 10, "y": 50, "label": "West Hold" }));
	assert_eq!(out[2], "West Hold");
	assert_eq!(out[3], "West Hold");
}

#[test]
fn plan_anywhere_shift_click_on_the_minimap_goes_to_the_spot_under_the_cursor_off_its_face_prints_a_line_c13() {
	let out = run(r#"
		nav.viewRadius = 200
		keys(true)
		stub.cursor = { 70 + 35, 70 } -- half the radius east of the centre: 100 yd east
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		local t = N.GetTarget()
		emit({ x = t.x, y = t.y, label = t.label })
		stub.cursor = { 70 + 36, 70 } -- 3 yd away: the same spot
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(N.GetTarget() == nil)
		stub.messages = {}
		stub.cursor = { 70 + 65, 70 + 65 } -- the corner of a round minimap
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit({ target = N.GetTarget() == nil, said = said("No route can be planned to that spot.") })
	"#);
	let spot = &out[0];
	assert!(near(&spot["x"], 55.0) && near(&spot["y"], 50.0), "{spot}");
	assert_eq!(spot["label"], "Testshire 55, 50");
	assert_eq!(out[1], true);
	assert_eq!(out[2], json!({ "target": true, "said": true }));
}

#[test]
fn follow_blizzard_leaves_ctrl_to_the_world_map_and_keeps_shift_and_alt_planning() {
	let out = run(r#"
		nav.showWorldMap(9000)
		stub.canvas.cursor = { 0.7, 0.3 }
		nav.viewRadius = 200
		stub.cursor = { 105, 70 }
		keys(false, false, true)
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
		Polestar.Set("nav.followBlizzard", true)
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		emit({ stub.canvasClick(), label() })
		ChatEdit_GetActiveWindow = function() return {} end
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
		ChatEdit_GetActiveWindow = function() return nil end
		Polestar.Set("nav.mapPlan", false)
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
		Polestar.Set("nav.mapPlan", true)
		keys(true)
		emit({ stub.canvasClick(), label() })
		stub.canvas.cursor = { 0.2, 0.8 }
		keys(false, true)
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		emit(label())
		for _, p in ipairs(nav.pins()) do if p.data.layer.name == "nav.target" then stub.foci = { p } end end
		assert(stub.foci[1])
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		emit(label())
		keys(true)
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
	"#);
	assert_eq!(out[0], false);
	assert_eq!(out[1], json!([false, false]));
	assert_eq!(out[2], false);
	assert_eq!(out[3], false);
	assert_eq!(out[4], json!([true, "Testshire 70, 30"]));
	assert_eq!(out[5], "Testshire 20, 80");
	assert_eq!(out[6], false, "Alt-click on the world target still releases it");
	assert_eq!(out[7], "Testshire 55, 50");
}

#[test]
fn plan_anywhere_ctrl_click_replaces_a_minimap_target_and_releases_it_by_spot_or_pin() {
	let out = run(r#"
		nav.setWaypoint({ map = 9000, x = 50, y = 50, label = "Guide step", stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 })
		Polestar.Set("nav.followBlizzard", true)
		nav.viewRadius = 200
		keys(false, false, true)
		stub.cursor = { 70 + 35, 70 }
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
		stub.cursor = { 70 - 35, 70 }
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		emit(label())
		-- The target takes mouse input itself, so the parent Minimap never sees this click.
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		local pin = assert(Polestar.Pins.GetMinimapFrames("nav.target")[1])
		nav.click(pin, "RightButton")
		keys(false, true, true)
		nav.click(pin)
		emit(label())
		keys(false, false, true)
		nav.click(pin)
		emit(label())
	"#);
	assert_eq!(out[0], "Testshire 55, 50");
	assert_eq!(out[1], "Testshire 45, 50");
	assert_eq!(out[2], "Guide step");
	assert_eq!(out[3], "Testshire 45, 50");
	assert_eq!(out[4], "Guide step");
}

const BLIZZARD_PIN: &str = r#"
local pin
function C_Map.GetUserWaypoint() return pin end
local function update(map, x, y)
	pin = map and { uiMapID = map, position = { x = x, y = y } }
	stub.fire("USER_WAYPOINT_UPDATED")
	stub.runTimers()
end
"#;
const FOLLOW_BLIZZARD: Option<&str> = Some("PolestarDB = { schema = 1, settings = { nav = { followBlizzard = true } } }");

fn run_with_pin(script: &str) -> Vec<Value> {
	run_with(script, BLIZZARD_PIN, FOLLOW_BLIZZARD, true)
}

#[test]
fn follow_blizzard_moves_the_target_once_per_change_and_returns_to_the_current_guide_point() {
	let out = run_with_pin(
		r#"
		nav.setWaypoint({ map = 9000, x = 50, y = 50, label = "Guide step" })
		local plans, replan = 0, N.travel.Replan
		N.travel.Replan = function(...) plans = plans + 1; return replan(...) end
		update(9000, 0.25, 0.75)
		local t = N.GetTarget()
		emit({ label = label(), mine = t.mine == true, picked = N.IsOverride(), plans = plans, duplicate = Polestar.Pins.GetLayer("nav.target") ~= nil })
		-- A fresh point at the same place is still the same pin.
		pin = { uiMapID = 9000, position = { GetXY = function() return 0.25, 0.75 end } }
		stub.fire("USER_WAYPOINT_UPDATED")
		stub.runTimers()
		emit({ N.GetTarget() == t, plans })
		-- Removing and replacing it in one frame must not briefly replan for the guide.
		pin = nil
		stub.fire("USER_WAYPOINT_UPDATED")
		update(9000, 0.26, 0.75) -- close enough that a second map click would have toggled it off
		emit({ label(), plans })
		update(9001, 0.26, 0.75)
		emit({ label(), plans })
		nav.setWaypoint({ map = 9000, x = 40, y = 60, label = "Next goal" })
		update()
		emit({ label = label(), picked = N.IsOverride(), pin = Polestar.Pins.GetLayer("nav.target") ~= nil, writes = #nav.userWaypoints })
	"#,
	);
	assert_eq!(out[0], json!({ "label": "Testshire 25, 75", "mine": true, "picked": true, "plans": 1, "duplicate": false }));
	assert_eq!(out[1], json!([true, 1]));
	assert_eq!(out[2], json!(["Testshire 26, 75", 2]));
	assert_eq!(out[3], json!(["Farland 26, 75", 3]));
	assert_eq!(out[4], json!({ "label": "Next goal", "picked": false, "pin": true, "writes": 0 }));
}

#[test]
fn follow_blizzard_late_events_leave_a_new_pick_or_another_addons_target_alone_even_at_the_same_spot() {
	let out = run_with_pin(
		r#"
		update(9000, 0.25, 0.75)
		local picked = J.PlanTo(9000, 25, 75, "Picked")
		update(9000, 0.25, 0.75)
		emit(N.GetTarget() == picked)
		update()
		emit(N.GetTarget() == picked)
		update(9000, 0.25, 0.75)
		emit(label())
		API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
		update(9000, 0.25, 0.75)
		update()
		emit({ label(), API.Cancel("Helper") })
		pin = { uiMapID = 9000, position = CreateVector2D(0.35, 0.65) }
		stub.fire("USER_WAYPOINT_UPDATED")
		API.Navigate("Helper", 9000, 0.5, 0.5, "New pick")
		stub.runTimers()
		update(9000, 0.35, 0.65)
		emit({ label(), API.Cancel("Helper") })
	"#,
	);
	assert_eq!(out[0], true);
	assert_eq!(out[1], true);
	assert_eq!(out[2], "Testshire 25, 75", "the pin can be set afresh after removal");
	assert_eq!(out[3], json!(["Camp", true]));
	assert_eq!(out[4], json!(["New pick", true]));
}

#[test]
fn follow_blizzard_a_pin_removed_during_a_corpse_run_does_not_return_after_it() {
	let out = run_with_pin(
		r#"
		nav.setWaypoint({ map = 9000, x = 50, y = 50, label = "Guide step" })
		update(9000, 0.25, 0.75)
		emit(label())
		N.Hold(9000, 70, 50, "Your corpse")
		update()
		emit(label())
		N.Unhold()
		emit(label())
	"#,
	);
	assert_eq!(out[0], "Testshire 25, 75");
	assert_eq!(out[1], "Your corpse");
	assert_eq!(out[2], "Guide step");
}

#[test]
fn follow_blizzard_reads_an_existing_pin_at_login_or_when_enabled_and_leaves_it_in_place_when_disabled() {
	for enabled in [false, true] {
		let out = run_with(
			r#"
			pin = { uiMapID = 9000, position = { GetXY = function() return 0.25, 0.75 end } }
			stub.login()
			emit(label())
			Polestar.Set("nav.followBlizzard", true)
			stub.runTimers()
			emit(label())
			Polestar.Set("nav.followBlizzard", false)
			stub.runTimers()
			emit(label())
			update(9000, 0.5, 0.6)
			emit({ label(), #nav.userWaypoints })
		"#,
			BLIZZARD_PIN,
			if enabled { FOLLOW_BLIZZARD } else { None },
			false,
		);
		assert_eq!(out[0], if enabled { json!("Testshire 25, 75") } else { json!(false) });
		assert_eq!(out[1], "Testshire 25, 75");
		assert_eq!(out[2], false);
		assert_eq!(out[3], json!([false, 0]));
	}
}

#[test]
fn follow_blizzard_missing_or_invalid_points_leave_manual_navigation_alone() {
	let out = run_with_pin(
		r#"
		local picked = J.PlanTo(9000, 25, 75, "Picked")
		update(9000, 0.5, nil)
		update(9000, -0.1, 0.5)
		update(12345, 0.5, 0.5)
		C_Map.GetUserWaypoint = function() error("restricted") end
		update(9000, 0.5, 0.5)
		C_Map.GetUserWaypoint = nil
		update(9000, 0.5, 0.5)
		emit({ N.GetTarget() == picked, #Polestar.Errors() })
	"#,
	);
	assert_eq!(out[0], json!([true, 0]));
}

#[test]
fn follow_blizzard_never_imports_a_bridge_write_or_overwrites_a_replacement() {
	for wui in [false, true] {
		let script = r#"
		local writes, clears, flag = 0, 0
		function C_Map.SetUserWaypoint(p)
			writes = writes + 1
			pin = p
			stub.fire("USER_WAYPOINT_UPDATED") -- synchronous, before the bridge can record ownership
		end
		function C_Map.ClearUserWaypoint()
			clears = clears + 1
			pin = nil
			stub.fire("USER_WAYPOINT_UPDATED")
		end
		if WUI then
			WaypointUIAPI = { Navigation = {
				NewUserNavigation = function(p)
					C_Map.SetUserWaypoint({ uiMapID = p.mapID, position = CreateVector2D(p.x / 100, p.y / 100) })
					flag = p.flags
				end,
				IsUserNavigationFlagged = function(f) return f == flag end,
				ClearUserNavigation = function() flag = nil; C_Map.ClearUserWaypoint() end,
			} }
		end
		nav.place(0, 0)
		Polestar.Set("nav.blizzardWaypoint", true)
		nav.setWaypoint({ map = 9000, x = 70, y = 50, label = "Guide step" })
		stub.runTimers()
		emit({ label(), N.bridges.OwnsPin(), writes })
		-- Replacement before Waypoint UI drops its flag, with a refresh before Journey reads it.
		pin = { uiMapID = 9000, position = CreateVector2D(0.25, 0.75) }
		stub.fire("USER_WAYPOINT_UPDATED")
		N.Reapply()
		N.Reapply()
		stub.runTimers()
		Polestar.Set("nav.worldTrail", true)
		N.Reapply()
		stub.runTimers()
		emit({ label(), N.bridges.OwnsPin(), writes, clears, pin.position.x })
		pin = nil
		stub.fire("USER_WAYPOINT_UPDATED")
		N.Reapply()
		stub.runTimers()
		emit({ label(), N.IsOverride(), writes, clears, N.bridges.OwnsPin() })
		Polestar.Set("nav.worldTrail", false)
		Polestar.Set("nav.blizzardWaypoint", false)
		stub.runTimers()
		emit({ label(), writes, clears, pin == nil })
	"#;
		let out = run_with_pin(&format!("local WUI = {wui}\n{script}"));
		assert_eq!(out[0], json!(["Guide step", true, 1]));
		assert_eq!(out[1], json!(["Testshire 25, 75", false, 1, 0, 0.25]));
		assert_eq!(out[2], json!(["Guide step", false, 2, 0, true]));
		assert_eq!(out[3], json!(["Guide step", 2, 1, true]));
	}
}

#[test]
fn follow_blizzard_leaves_a_pin_writing_follower_and_tomtom_in_control() {
	let out = run_with(
		r#"
		Polestar.Set("nav.followTomTom", true)
		API.Follow("Helper", function() end, { pin = true })
		update(9000, 0.1, 0.2)
		emit(label())
		API.Unfollow("Helper")
		update(9000, 0.25, 0.75)
		emit({ label(), #TomTom.adds })
		Polestar.Set("nav.useTomTomArrow", true)
		local uid = TomTom.arrow
		emit({ label(), uid.from, uid.world, uid.minimap, N.TomTomArrowGuides() })
		TomTom:AddWaypoint(9000, 0.5, 0.5, { title = "Camp" })
		update()
		emit(label())
	"#,
		&format!("{REAL_TOMTOM}{BLIZZARD_PIN}"),
		FOLLOW_BLIZZARD,
		true,
	);
	assert_eq!(out[0], false);
	assert_eq!(out[1], json!(["Testshire 25, 75", 0]));
	assert_eq!(out[2], json!(["Testshire 25, 75", "Polestar", false, false, true]));
	assert_eq!(out[3], "Camp");
}

#[test]
fn plan_anywhere_off_in_settings_map_clicks_are_the_map_s_own() {
	let out = run(r#"
		Polestar.Set("nav.mapPlan", false)
		nav.showWorldMap(9000)
		keys(true)
		local took = stub.canvasClick()
		stub.RunScript(Minimap, "OnMouseUp", "LeftButton")
		keys(false, true)
		stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
		emit({ took = took, target = N.GetTarget() == nil })
	"#);
	assert_eq!(out[0], json!({ "took": false, "target": true }));
}

// ---------------------------------------------------------------------------
// Public API
// ---------------------------------------------------------------------------

#[test]
fn api_navigate_checks_its_input_sets_the_target_and_names_the_owner_cancel_only_for_that_owner() {
	let out = run(r#"
		emit({ API.Navigate("", 9000, 0.5, 0.5), API.Navigate("A", 9000, 1.5, 0.5), API.Navigate("A", 12345, 0.5, 0.5),
			API.Navigate("A", 9000, 0.5, 0.5, 7), API.Navigate("A", 9000.5, 0.5, 0.5), N.GetTarget() == nil, API.Active() })
		local ok = API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
		local t = N.GetTarget()
		local active, owner = API.Active()
		emit({ ok = ok, x = t.x, y = t.y, label = t.label, active = active, owner = owner })
		emit({ other = API.Cancel("Someone"), mine = API.Cancel("Helper"), target = N.GetTarget() == nil, again = API.Cancel("Helper") })
	"#);
	assert_eq!(out[0], json!([false, false, false, false, false, true, false]));
	assert_eq!(out[1], json!({ "ok": true, "x": 25, "y": 75, "label": "Camp", "active": true, "owner": "Helper" }));
	assert_eq!(out[2], json!({ "other": false, "mine": true, "target": true, "again": false }));
}

#[test]
fn api_a_target_replaced_is_not_the_owner_s_while_the_death_helper_holds_the_arrow_it_waits_and_is_theirs_again() {
	let out = run(r#"
		API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
		N.Hold(9000, 70, 50, "Your corpse")
		local active, owner = API.Active()
		emit({ active = active, owner = owner or false, cancel = API.Cancel("Helper"), label = label() })
		N.Unhold()
		active, owner = API.Active()
		emit({ owner = owner or false, label = label(), cancel = API.Cancel("Helper") })
		API.Navigate("Helper", 9000, 0.25, 0.75, "Camp")
		N.SetTarget(9000, 70, 50, "Elsewhere")
		N.SetTarget(9000, 25, 75, "Camp")
		active, owner = API.Active()
		emit({ owner = owner or false, cancel = API.Cancel("Helper") })
	"#);
	assert_eq!(out[0], json!({ "active": true, "owner": false, "cancel": false, "label": "Your corpse" }));
	assert_eq!(out[1], json!({ "owner": "Helper", "label": "Camp", "cancel": true }));
	assert_eq!(out[2], json!({ "owner": false, "cancel": false }), "replaced, then the same spot picked again: a new target, not the owner's");
}

#[test]
fn api_target_gives_the_guide_s_goal_in_c_map_terms_and_the_leg_the_arrow_is_on_while_more_legs_follow() {
	let out = run(r#"
		emit({ none = API.Target() == nil, minor = API.minor })
		nav.setWaypoint({ map = 9000, x = 40, y = 60, label = "Kill Kobold Vermin", stepIndex = 1, goalIndex = 1,
			kind = "kill", quest = 7, area = 30, r = 8 })
		local t = API.Target()
		emit({ map = t.map, x = t.x, y = t.y, title = t.title, kind = t.kind, quest = t.quest, area = t.area,
			next = t.next or false, fresh = API.Target() ~= t })
		-- A route of two legs: the walk to a flight master at Testshire 30, 30, then the flight.
		local C = Polestar.Compat
		local c, wx, wy = C.MapToWorld(9000, 30, 30)
		local legs = { { kind = "walk", to = { c = c, wx = wx, wy = wy }, label = "Walk to the flight master" },
			{ kind = "fly", to = { c = c, wx = wx, wy = wy }, label = "Fly to Testshire" } }
		N.GetRoute = function() return legs, 1 end
		local s = API.Target().next
		emit({ map = s.map, x = s.x, y = s.y, kind = s.kind, title = s.title })
		N.GetRoute = function() return legs, 2 end
		emit({ last = API.Target().next == nil })
		-- A walk to a path node on the way is no stop: the flight master after it is; before the target, none.
		local c2, wx2, wy2 = C.MapToWorld(9000, 35, 45)
		local via = { kind = "walk", via = true, to = { c = c2, wx = wx2, wy = wy2 }, label = "Walk" }
		N.GetRoute = function() return { via, legs[1], legs[2] }, 1 end
		emit({ title = API.Target().next.title })
		N.GetRoute = function() return { via, { kind = "walk", to = { c = c, wx = wx, wy = wy }, label = "Kill" } }, 1 end
		emit({ none = API.Target().next == nil })
	"#);
	assert_eq!(out[0], json!({ "none": true, "minor": 1 }));
	assert_eq!(out[1]["map"], 9000);
	assert!(near(&out[1]["x"], 0.4) && near(&out[1]["y"], 0.6), "{}", out[1]);
	assert_eq!(json!([out[1]["title"], out[1]["kind"], out[1]["quest"], out[1]["area"], out[1]["next"], out[1]["fresh"]]), json!(["Kill Kobold Vermin", "kill", 7, 30, false, true]));
	assert_eq!(out[2]["map"], 9000);
	assert!(near(&out[2]["x"], 0.3) && near(&out[2]["y"], 0.3), "{}", out[2]);
	assert_eq!(json!([out[2]["kind"], out[2]["title"]]), json!(["walk", "Walk to the flight master"]));
	assert_eq!(out[3], json!({ "last": true }), "the last leg ends at the target itself");
	assert_eq!(out[4], json!({ "title": "Walk to the flight master" }), "a path node on the way is skipped");
	assert_eq!(out[5], json!({ "none": true }), "only path nodes before the target: no stop");
}

#[test]
fn api_follow_calls_once_the_frame_after_changes_until_unfollowed_and_checks_its_input() {
	let out = run(r#"
		local calls = 0
		emit({ API.Follow("", function() end), API.Follow("Pin", nil), API.Follow("Pin", function() end, 7) })
		emit({ ok = API.Follow("Pin", function() calls = calls + 1 end) })
		stub.runTimers()
		calls = 0
		nav.setWaypoint({ map = 9000, x = 40, y = 60, label = "One", stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 })
		nav.setWaypoint({ map = 9000, x = 45, y = 60, label = "Two", stepIndex = 1, goalIndex = 2, kind = "goto", r = 8 })
		local before = calls
		stub.runTimers()
		emit({ before = before, after = calls })
		emit({ off = API.Unfollow("Pin"), again = API.Unfollow("Pin") })
		calls = 0
		nav.setWaypoint({ map = 9000, x = 50, y = 60, label = "Three", stepIndex = 1, goalIndex = 3, kind = "goto", r = 8 })
		stub.runTimers()
		emit({ calls = calls })
	"#);
	assert_eq!(out[0], json!([false, false, false]));
	assert_eq!(out[1], json!({ "ok": true }));
	assert_eq!(out[2], json!({ "before": 0, "after": 1 }), "two changes in a frame: one call, the next frame");
	assert_eq!(out[3], json!({ "off": true, "again": false }));
	assert_eq!(out[4], json!({ "calls": 0 }));
}

#[test]
fn api_dismiss_from_a_follower_hides_the_goal_until_the_guide_moves_on() {
	let out = run(r#"
		local wp = { map = 9000, x = 40, y = 60, label = "Camp", stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 }
		nav.setWaypoint(wp)
		emit({ stranger = API.Dismiss("Pin") })
		API.Follow("Pin", function() end)
		emit({ mine = API.Dismiss("Pin"), target = N.GetTarget() == nil })
		nav.setWaypoint({ map = 9000, x = 45, y = 60, label = "Next", stepIndex = 1, goalIndex = 2, kind = "goto", r = 8 })
		emit({ label = label() })
	"#);
	assert_eq!(out[0], json!({ "stranger": false }), "only a follower dismisses");
	assert_eq!(out[1], json!({ "mine": true, "target": true }));
	assert_eq!(out[2], json!({ "label": "Next" }));
}

#[test]
fn api_a_follower_that_pins_takes_the_game_s_waypoint_and_one_that_shows_can_take_the_arrow() {
	let out = run(r#"
		local function sets()
			local n = 0
			for _, w in ipairs(nav.userWaypoints) do if w[1] == "set" then n = n + 1 end end
			return n
		end
		local function arrow() return N.arrow.frame:IsShown() and true or false end
		Polestar.Set("nav.blizzardWaypoint", true)
		nav.setWaypoint({ map = 9000, x = 40, y = 60, label = "Camp", stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 })
		emit({ sets = sets(), arrow = arrow() })
		nav.userWaypoints = {}
		API.Follow("Pin", function() end, { pin = true, shows = true })
		local cleared = nav.userWaypoints[1] and nav.userWaypoints[1][1] == "clear"
		nav.setWaypoint({ map = 9000, x = 45, y = 60, label = "Next", stepIndex = 1, goalIndex = 2, kind = "goto", r = 8 })
		emit({ sets = sets(), cleared = cleared or false, arrow = arrow() })
		Polestar.Set("nav.arrowToFollower", true)
		emit({ arrow = arrow() })
		API.Follow("Pin", function() end, { pin = true, shows = false })
		local back = arrow()
		API.Follow("Pin", function() end, { pin = true, shows = true })
		emit({ back = back, hidden = not arrow() })
		API.Unfollow("Pin")
		emit({ arrow = arrow(), sets = sets() })
	"#);
	assert_eq!(out[0], json!({ "sets": 1, "arrow": true }));
	assert_eq!(out[1], json!({ "sets": 0, "cleared": true, "arrow": true }), "our pin steps aside; the arrow stays unless asked");
	assert_eq!(out[2], json!({ "arrow": false }), "nav.arrowToFollower: the follower shows the way");
	assert_eq!(out[3], json!({ "back": true, "hidden": true }), "following again without `shows` (its bar off) brings the arrow back");
	assert_eq!(out[4], json!({ "arrow": true, "sets": 1 }), "unfollowed: both come back");
}

#[test]
fn api_while_a_follower_has_the_arrow_hidden_polestar_still_samples_so_the_floor_and_arrivals_are_followed() {
	let out = run(r#"
		local samples, real = 0, N.Sample
		N.Sample = function(...) samples = samples + 1; return real(...) end
		nav.setWaypoint({ map = 9000, x = 40, y = 60, label = "Camp", stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 })
		API.Follow("Pin", function() end, { pin = true, shows = true })
		Polestar.Set("nav.arrowToFollower", true)
		stub.advance(0.1)
		samples = 0
		stub.advance(1)
		local hidden = samples
		Polestar.Set("nav.arrowToFollower", false)
		stub.advance(0.1)
		local shownBy = samples
		API.Unfollow("Pin")
		Polestar.Set("nav.arrow", false) -- the arrow off and no follower: nothing samples
		stub.advance(0.1)
		samples = 0
		stub.advance(1)
		emit({ arrow = N.arrow.frame:IsShown() and true or false, hidden = hidden, shownBy = shownBy, after = samples })
	"#);
	let o = &out[0];
	let hidden = o["hidden"].as_i64().unwrap();
	assert!((3..=6).contains(&hidden), "about every 0.25 s while the arrow is hidden: {o}");
	assert!(o["shownBy"].as_i64().unwrap() > hidden, "the arrow samples again once shown: {o}");
	assert_eq!(o["after"], 0, "no follower: no extra samples");
}

#[test]
fn api_estimate_answers_in_seconds_from_the_player_or_a_given_point_and_refuses_bad_input() {
	let out = run(r#"
		local a = API.Estimate(nil, nil, nil, 9000, 0.5, 0.6)       -- 200 yd south of the player
		local b = API.Estimate(nil, nil, nil, 9000, 0.5, 0.6)
		local c = API.Estimate(9000, 0.5, 0.1, 9000, 0.5, 0.6)       -- 1000 yd
		local bad, why = API.Estimate(nil, nil, nil, 9000, 2, 0.5)
		local bad2, why2 = API.Estimate(9000, -1, 0.5, 9000, 0.5, 0.5)
		emit({ a = a, b = b, c = c, bad = bad or false, why = why, bad2 = bad2 or false, why2 = why2 })
	"#);
	let out = &out[0];
	assert!(out["a"].as_f64().is_some_and(|a| a > 0.0 && a.is_finite()), "a {}", out["a"]);
	assert_eq!(out["a"], out["b"], "the same question answers the same");
	assert!(out["c"].as_f64().unwrap() > out["a"].as_f64().unwrap(), "a longer walk takes longer");
	assert_eq!(json!([out["bad"], out["why"], out["bad2"], out["why2"]]), json!([false, "invalid", false, "invalid"]));
}

#[test]
fn api_a_route_sent_while_a_ghost_is_taken_without_error_c11() {
	let out = run(r#"
		function UnitIsGhost() return true end
		function UnitIsDeadOrGhost() return true end
		emit({ ok = API.Navigate("Helper", 9000, 0.3, 0.3, "Camp"), label = label() })
	"#);
	assert_eq!(out[0], json!({ "ok": true, "label": "Camp" }));
}

// ---------------------------------------------------------------------------
// TomTom stand-in
// ---------------------------------------------------------------------------

// The stand-in is off by default ("Let other addons set waypoints"): these tests turn it on as a player would.
const ANSWER: Option<&str> = Some("PolestarDB = { schema = 1, settings = { nav = { answerTomTom = true } } }");

#[test]
fn tomtom_stand_in_off_by_default_so_no_tomtom_global_an_addon_reading_tomtom_db_would_error_and_no_way() {
	let out = run(r#"
		emit({ tomtom = TomTom == nil, answering = J.AnsweringTomTom(), way = SLASH_POLESTARWAY1 == nil,
			default = Polestar.Get("nav.answerTomTom") })
	"#);
	assert_eq!(out[0], json!({ "tomtom": true, "answering": false, "way": true, "default": false }));
}

#[test]
fn tomtom_stand_in_other_addons_waypoints_point_the_arrow_one_at_a_time_corpse_and_polestar_s_own_are_ignored_row_7() {
	let out = run_with(
		r#"
		emit(TomTom == N.tomtomShim)
		local uid = TomTom:AddWaypoint(9000, 0.25, 0.75, { title = "Quest giver", from = "Helper" })
		local t = N.GetTarget()
		local _, owner = API.Active()
		emit({ x = t.x, y = t.y, label = t.label, owner = owner, valid = TomTom:IsValidWaypoint(uid),
			exists = TomTom:WaypointExists(9000, 0.25, 0.75, "Quest giver"), from = uid.from })
		emit({ removed = TomTom:RemoveWaypoint(uid), target = N.GetTarget() == nil, valid = TomTom:IsValidWaypoint(uid) })
		emit({ corpse = TomTom:AddWaypoint(9000, 0.5, 0.5, { title = "My Corpse", corpse = true }) == nil,
			mirror = TomTom:AddWaypoint(9000, 0.5, 0.5, { from = "Polestar" }) == nil, target = N.GetTarget() == nil,
			bad = TomTom:AddWaypoint(9000, 0.5, 0.5, "nope") == nil })
		TomTom:AddZWaypoint(0, 9000, 30, 40, "Old style")
		t = N.GetTarget()
		emit({ x = t.x, y = t.y, label = t.label })
		TomTom:ClearAllWaypoints()
		emit(N.GetTarget() == nil)
		Polestar.Set("nav.answerTomTom", false)
		emit(TomTom == nil)
	"#,
		"",
		ANSWER,
		true,
	);
	assert_eq!(out[0], true);
	assert_eq!(out[1], json!({ "x": 25, "y": 75, "label": "Quest giver", "owner": "TomTom", "valid": true, "exists": true, "from": "Helper" }));
	assert_eq!(out[2], json!({ "removed": true, "target": true, "valid": false }));
	assert_eq!(out[3], json!({ "corpse": true, "mirror": true, "target": true, "bad": true }));
	assert_eq!(out[4], json!({ "x": 30, "y": 40, "label": "Old style" }));
	assert_eq!(out[5], true);
	assert_eq!(out[6], true);
}

#[test]
fn tomtom_stand_in_polestar_s_own_targets_are_never_mirrored_into_it_no_loop() {
	let out = run_with(
		r#"
		N.SetTarget(9000, 60, 60, "Picked")
		local n = 0
		for _, byKey in pairs(TomTom.waypoints) do for _ in pairs(byKey) do n = n + 1 end end
		local _, owner = API.Active()
		emit({ label = label(), waypoints = n, owner = owner or false })
	"#,
		"",
		ANSWER,
		true,
	);
	assert_eq!(out[0], json!({ "label": "Picked", "waypoints": 0, "owner": false }));
}

#[test]
fn tomtom_stand_in_a_tomtom_switched_off_in_the_addons_list_does_not_count_an_enabled_one_does_row_7() {
	let disabled = run_with("emit(TomTom == N.tomtomShim)", r#"stub.addons = { { name = "TomTom", reason = "DISABLED", enabled = false } }"#, ANSWER, true);
	let enabled = run_with("emit(TomTom == nil)", r#"stub.addons = { { name = "TomTom" } }"#, ANSWER, true);
	assert_eq!(disabled[0], true);
	assert_eq!(enabled[0], true);
}

#[test]
fn tomtom_stand_in_other_tomtom_methods_are_harmless_no_ops_fields_such_as_tomtom_db_are_not_provided_security_l7() {
	let out = run_with(
		r#"
		local ok, err = pcall(function()
			return TomTom:SetCustomClickCallback("x"), TomTom:AddCustomCallback(), TomTom.GetCurrentWaypoint(TomTom)
		end)
		emit({ ok = ok, err = err or false, db = TomTom.db == nil, profile = TomTom.profile == nil,
			add = type(TomTom.AddWaypoint), target = N.GetTarget() == nil })
	"#,
		"",
		ANSWER,
		true,
	);
	assert_eq!(out[0], json!({ "ok": true, "err": false, "db": true, "profile": true, "add": "function", "target": true }));
}

#[test]
fn tomtom_stand_in_the_global_is_taken_at_login_and_an_addon_s_own_tomtom_compatible_global_keeps_it_security_l7() {
	let out = run_with(
		r#"
		emit(TomTom == nil)
		TomTom = { AddWaypoint = function() return "theirs" end, RemoveWaypoint = function() end }
		stub.loggedIn = true
		stub.fire("PLAYER_LOGIN")
		emit({ theirs = TomTom.AddWaypoint() == "theirs", answering = J.AnsweringTomTom() })
	"#,
		"",
		ANSWER,
		false,
	);
	assert_eq!(out[0], true, "nothing set before every addon has loaded");
	assert_eq!(out[1], json!({ "theirs": true, "answering": false }));
}

// A TomTom 4.3.12-shaped fake, the addon itself loaded (its SetCrazyArrow, ClearWaypoint and RemoveWaypoint
// called through the table, AddWaypoint pointing the arrow when crazy).
const REAL_TOMTOM: &str = r#"
stub.addonsLoaded.TomTom = true
TomTom = { valid = {}, adds = {} }
function TomTom:SetCrazyArrow(uid) self.arrow = uid end
function TomTom:ClearWaypoint(uid) self.valid[uid] = nil end
function TomTom:RemoveWaypoint(uid) self:ClearWaypoint(uid) end
function TomTom:IsValidWaypoint(uid) return self.valid[uid] == true end
function TomTom:AddWaypoint(m, x, y, opts)
	opts = opts or {}
	local uid = { m, x, y, title = opts.title, from = opts.from or "?" }
	for k, v in pairs(opts) do if uid[k] == nil then uid[k] = v end end
	self.valid[uid] = true
	table.insert(self.adds, uid)
	if opts.crazy ~= false then self:SetCrazyArrow(uid) end
	return uid
end
"#;
const FOLLOW: Option<&str> = Some("PolestarDB = { schema = 1, settings = { nav = { followTomTom = true } } }");

#[test]
fn follow_tomtom_restores_the_arrow_s_waypoint_one_frame_after_player_entering_world_never_mirrored_back_row_7() {
	let out = run_with(
		r#"
		local uid = TomTom:AddWaypoint(9000, 0.25, 0.75, { title = "Saved", from = "TomTom/way" }) -- TomTom's login restore
		emit(N.GetTarget() == nil)
		stub.loggedIn = true
		stub.fire("PLAYER_LOGIN")
		stub.fire("PLAYER_ENTERING_WORLD", true, false)
		emit(N.GetTarget() == nil)
		stub.runTimers()
		emit({ label = label(), adds = #TomTom.adds, shim = TomTom == N.tomtomShim })
	"#,
		REAL_TOMTOM,
		FOLLOW,
		false,
	);
	assert_eq!(out[0], true);
	assert_eq!(out[1], true, "not before a frame has passed");
	assert_eq!(out[2], json!({ "label": "Saved", "adds": 1, "shim": false }));
}

#[test]
fn follow_tomtom_remove_all_ends_it_the_corpse_arrow_and_polestar_s_own_mirror_are_ignored_off_means_never_row_7() {
	let out = run_with(
		r#"
		stub.runTimers()
		local uid = TomTom:AddWaypoint(9000, 0.25, 0.75, { title = "Guide pin", from = "Helper" })
		emit(label())
		TomTom:AddWaypoint(9000, 0.5, 0.5, { title = "My Corpse", corpse = true })
		emit(label())
		N.SetTarget(9000, 60, 60, "Picked") -- Bridges mirrors it (from = "Polestar", crazy off unless the TomTom arrow is used)
		TomTom:SetCrazyArrow(TomTom.adds[#TomTom.adds])
		emit({ label = label(), from = TomTom.adds[#TomTom.adds].from })
		TomTom:SetCrazyArrow(uid)
		TomTom:ClearWaypoint(uid) -- "Remove all waypoints" clears through ClearWaypoint alone
		emit(N.GetTarget() == nil)
		Polestar.Set("nav.followTomTom", false)
		TomTom:AddWaypoint(9000, 0.1, 0.1, { title = "Ignored", from = "Helper" })
		emit(N.GetTarget() == nil)
	"#,
		REAL_TOMTOM,
		FOLLOW,
		true,
	);
	assert_eq!(out[0], "Guide pin");
	assert_eq!(out[1], "Guide pin");
	assert_eq!(out[2], json!({ "label": "Picked", "from": "Polestar" }));
	assert_eq!(out[3], true);
	assert_eq!(out[4], true);
}

// ---------------------------------------------------------------------------
// /way
// ---------------------------------------------------------------------------

#[test]
fn way_x_y_on_your_map_mapid_a_zone_named_inside_its_name_an_ambiguous_name_reset_row_7() {
	let out = run_with(
		r##"
		emit(SLASH_POLESTARWAY1)
		local way = SlashCmdList.POLESTARWAY
		way("45 61 Camp")
		local t = N.GetTarget()
		emit({ map = t.map, x = t.x, y = t.y, label = t.label })
		way("#9000 10,5 20")
		t = N.GetTarget()
		emit({ map = t.map, x = t.x, y = t.y, label = t.label })
		way("barrens 50, 50")
		t = N.GetTarget()
		emit({ map = t.map, x = t.x, y = t.y })
		stub.messages = {}
		way("test 10 10")
		emit(said("test could be Test Ridge, Testshire."))
		way("reset")
		emit(N.GetTarget() == nil)
	"##,
		"",
		ANSWER,
		true,
	);
	assert_eq!(out[0], "/way");
	assert_eq!(out[1], json!({ "map": 9000, "x": 45, "y": 61, "label": "Camp" }));
	assert_eq!(out[2], json!({ "map": 9000, "x": 10.5, "y": 20, "label": "Testshire 11, 20" }));
	assert_eq!(out[3], json!({ "map": 9002, "x": 50, "y": 50 }));
	assert_eq!(out[4], true);
	assert_eq!(out[5], true);
}

#[test]
fn way_left_alone_when_another_addon_has_it() {
	let out = run_with("emit(SLASH_POLESTARWAY1 == nil)", r#"SLASH_OTHERWAY1 = "/WAY""#, ANSWER, true);
	assert_eq!(out[0], true);
}

// ---------------------------------------------------------------------------
// Nearby services
// ---------------------------------------------------------------------------

const CODEX: &str = r#"
local npcs = {
	[1] = { id = 1, name = "Near Smith", faction = "A", spawns = { { map = 9000, x = 55, y = 50 } } },
	[2] = { id = 2, name = "Far Smith", faction = "AH", spawns = { { map = 9000, x = 90, y = 50 }, { map = 9000, x = 52, y = 50 } } },
	[3] = { id = 3, name = "Horde Smith", faction = "H", spawns = { { map = 9000, x = 50, y = 51 } } },
	[4] = { id = 4, name = "Deep Smith", instance = "Deadmines", spawns = { { map = 9000, x = 50, y = 50.5 } } },
	[5] = { id = 5, name = "Reagent Ruth", faction = "A", spawns = { { map = 9000, x = 40, y = 50 } } },
	[6] = { id = 6, name = "Miner Mo", spawns = { { map = 9000, x = 60, y = 60 } } },
}
local roles = { repair = { 1, 2, 3, 4 }, vendor = { 1, 5 }, ["trainer:186"] = { 6 } }
stub.codexLoaded = true
Polestar.Codex = {
	IsLoaded = function() return stub.codexLoaded end,
	Load = function() stub.codexLoaded = true; return true end,
	WithRole = function(r) return roles[r] or {} end,
	Npc = function(id) return npcs[id] end,
}
Polestar.QoL = { data = { reagentVendors = { [5] = true } } }
nav.faction = "Alliance"
local Near = N.nearby
"#;

#[test]
fn nearby_the_nearest_spawn_of_each_friendly_npc_outside_instances_ranked_by_travel_time() {
	let out = run(&[
		CODEX,
		r#"
		Near.Go("repair")
		emit(label())
		Near.Go("reagents")
		emit(label())
		Near.Command("trainer mining")
		emit(label())
		N.ClearTarget()
		Near.Command("Mining")
		emit(label())
		nav.Engine.NearestClassTrainer = function() return { npc = 9, npcName = "Trainer Tess", map = 9000, x = 45, y = 50 } end
		Near.Command("class")
		emit(label())
	"#,
	]
	.concat());
	assert_eq!(out[0], "Far Smith", "its second spawn is 40 yd away; the Horde and dungeon smiths never count");
	assert_eq!(out[1], "Reagent Ruth", "only vendors listed as reagent vendors");
	assert_eq!(out[2], "Miner Mo");
	assert_eq!(out[3], "Miner Mo", "a profession alone means its trainer");
	assert_eq!(out[4], "Trainer Tess");
}

// #3784: the trainer chosen for a profession must teach the character's next rank and accept the
// skill they have. Simon Tanner (11) teaches Apprentice and Journeyman, Telonis (12) Expert; Yelmak
// (15) trains Alchemy up to 50 before Doctor Halsey (14) does, from 125. A rank with no trainer on
// the player's side says so and leaves the arrow alone.
#[test]
fn nearby_a_profession_trainer_teaches_the_next_rank_and_accepts_the_skill_3784() {
	let out = run(&[
		CODEX,
		r#"
		nav.Compat.SKILL_LINES.leatherworking = 165
		npcs[11] = { id = 11, name = "Simon Tanner", faction = "A", spawns = { { map = 9000, x = 51, y = 50 } } }
		npcs[12] = { id = 12, name = "Telonis", faction = "A", spawns = { { map = 9000, x = 85, y = 50 } } }
		npcs[13] = { id = 13, name = "Horde Tanner", faction = "H", spawns = { { map = 9000, x = 50, y = 52 } } }
		npcs[14] = { id = 14, name = "Doctor Halsey", faction = "H", spawns = { { map = 9000, x = 50, y = 51 } } }
		npcs[15] = { id = 15, name = "Yelmak", faction = "H", spawns = { { map = 9000, x = 80, y = 50 } } }
		roles["trainer:165"] = { 11, 12, 13 }
		roles["trainer:171"] = { 14, 15 }
		local profs = {
			[165] = {
				ranks = {
					{ minSkill = 0, max = 75, A = { 11 }, H = { 13 } },
					{ minSkill = 50, max = 150, A = { 11 }, H = { 13 } },
					{ minSkill = 125, max = 225, A = { 12 }, H = {} },
					{ minSkill = 200, max = 300, A = {}, H = {} },
				},
				trainerSkill = {},
			},
			[171] = {
				ranks = {
					{ minSkill = 0, max = 75, A = {}, H = { 14, 15 } },
					{ minSkill = 50, max = 150, A = {}, H = { 14, 15 } },
					{ minSkill = 125, max = 225, A = {}, H = { 14, 15 } },
					{ minSkill = 200, max = 300, A = {}, H = { 14, 15 } },
				},
				trainerSkill = { [14] = 125, [15] = 50 },
			},
		}
		Polestar.Codex.Profession = function(l) return profs[l] end
		local skill, max
		nav.Compat.GetSkillRank = function() return skill, max end

		skill, max = 130, 150
		N.ClearTarget()
		emit({ ok = Near.Go("trainer", 165), label = label(), said = said("Nearest expert leatherworking trainer: Telonis") })

		skill, max = 100, 150
		N.ClearTarget()
		emit({ ok = Near.Go("trainer", 165), label = label(), said = said("Nearest leatherworking trainer: Simon Tanner") })

		skill, max = 300, 300
		N.ClearTarget()
		emit({ ok = Near.Go("trainer", 165), label = label() })

		skill, max = 210, 225
		N.ClearTarget()
		emit({ ok = Near.Go("trainer", 165), label = label(), said = said("No artisan leatherworking trainer for your side.") })

		nav.faction = "Horde"
		skill, max = 60, 150
		N.ClearTarget()
		emit({ ok = Near.Go("trainer", 171), label = label() })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "ok": true, "label": "Telonis", "said": true }), "Expert is Telonis' to teach");
	assert_eq!(out[1], json!({ "ok": true, "label": "Simon Tanner", "said": true }), "Journeyman: the nearest trainer, no rank named");
	assert_eq!(out[2], json!({ "ok": true, "label": "Simon Tanner" }), "Artisan reached: no rank list applies");
	assert_eq!(out[3], json!({ "ok": false, "label": false, "said": true }), "no Artisan trainer for the Alliance");
	assert_eq!(out[4], json!({ "ok": true, "label": "Yelmak" }), "Halsey turns a 60 skill away until 125");
}

// Nearby's "Flight master" in Nighthaven: Silva Fil'naveth (11800, Alliance) and Bunthen Plainswind (11798, Horde)
// carry the Codex's flightmaster role but fly Druids only, from their gossip (travel.json class DRUID, taxi nodes 62
// and 63, each with its npc). Any other class standing beside them is sent to its side's own flight master
// (Sindrayl, Faustron), a Druid to the nearer class one. First the addon's own travel data (Nav/TravelData.lua) names
// the two by npc, then a small world: the grove's two class flight masters a few yards off, Sindrayl and Faustron
// further away. `grove`: the two class flight masters' Codex records (their side, their spot).
fn nearby_flight_in(faction: &str, class: &str, grove: &str) -> Vec<Value> {
	run(&format!(
		r#"
		local cls = N.TaxiNpcClass or function() end
		emit({{ cls(11800) or false, cls(11798) or false, cls(10897) or false }})
		N.RegisterTravelData({{ build = "test", taxi = {{
			{{ 62, 0, 0, 0, 9000, 52, 50, 1, "Grove, Testshire", "DRUID", nil, 7 }},
			{{ 63, 0, 0, -8, 9000, 52.4, 50, 2, "Grove, Testshire", "DRUID", nil, 8 }},
			{{ 49, 0, 0, -600, 9000, 80, 50, 1, "Glade, Testshire" }},
			{{ 69, 0, 0, 600, 9000, 20, 50, 2, "Glade, Testshire" }},
		}} }}, true)
		local npcs = {{
			{grove}
			[9] = {{ id = 9, name = "Sindrayl", faction = "A", spawns = {{ {{ map = 9000, x = 80, y = 50 }} }} }},
			[10] = {{ id = 10, name = "Faustron", faction = "H", spawns = {{ {{ map = 9000, x = 20, y = 50 }} }} }},
		}}
		Polestar.Codex = {{
			IsLoaded = function() return true end,
			Load = function() return true end,
			WithRole = function(r) return r == "flightmaster" and {{ 7, 8, 9, 10 }} or r == "vendor" and {{ 9 }} or {{}} end,
			Npc = function(id) return npcs[id] end,
		}}
		nav.faction, nav.class = "{faction}", "{class}"
		N.nearby.Go("flight")
		emit(label())
	"#
	))
}

const GROVE: &str = r#"
			[7] = { id = 7, name = "Silva", faction = "A", spawns = { { map = 9000, x = 52, y = 50 } } },
			[8] = { id = 8, name = "Bunthen", faction = "H", spawns = { { map = 9000, x = 52.4, y = 50 } } },"#;

fn nearby_flight(faction: &str, class: &str) -> Vec<Value> {
	nearby_flight_in(faction, class, GROVE)
}

#[test]
fn nearby_flight_master_a_class_s_own_is_only_that_class_s_so_others_in_nighthaven_go_to_sindrayl_or_faustron() {
	let real = json!(["DRUID", "DRUID", false]);
	assert_eq!(nearby_flight("Alliance", "WARRIOR"), vec![real.clone(), json!("Sindrayl")], "an Alliance Warrior");
	assert_eq!(nearby_flight("Horde", "WARRIOR"), vec![real.clone(), json!("Faustron")], "a Horde Warrior");
	assert_eq!(nearby_flight("Alliance", "DRUID"), vec![real.clone(), json!("Silva")], "an Alliance Druid: hers, beside him");
	assert_eq!(nearby_flight("Horde", "DRUID"), vec![real, json!("Bunthen")], "a Horde Druid");
}

// #4609 (Synn, a Skyborne Druid): the Codex gives the two grove flight masters no side (TDB faction 994, friendly
// to all), and Bunthen stood a step nearer, so an Alliance Druid was sent to him; his taxi node (63) is the Horde's.
// Each class flight master is its node's side's alone.
#[test]
fn nearby_flight_master_a_class_s_own_is_its_taxi_node_s_side_alone_when_the_codex_gives_none_4609() {
	let grove = r#"
			[7] = { id = 7, name = "Silva", spawns = { { map = 9000, x = 52.4, y = 50 } } },
			[8] = { id = 8, name = "Bunthen", spawns = { { map = 9000, x = 52, y = 50 } } },"#;
	let real = json!(["DRUID", "DRUID", false]);
	assert_eq!(nearby_flight_in("Alliance", "DRUID", grove), vec![real.clone(), json!("Silva")], "an Alliance Druid: hers");
	assert_eq!(nearby_flight_in("Horde", "DRUID", grove), vec![real.clone(), json!("Bunthen")], "a Horde Druid: his");
	assert_eq!(nearby_flight_in("Alliance", "WARRIOR", grove), vec![real, json!("Sindrayl")], "an Alliance Warrior");
}

// A French client whose names pack lands after the first /polestar near: the Codex then names its NPCs in
// French (Codex drops its records on NAMES_LOADED), and so must the places Nearby kept.
#[test]
fn nearby_a_names_pack_landing_late_renames_the_places_a_learned_npc_name_too() {
	let out = run(&[
		CODEX,
		r#"
		function GetLocale() return "frFR" end
		Near.Go("repair")
		emit(label())
		npcs[2].name = "Forgeron lointain"
		Polestar.Fire("NAMES_LOADED")
		Near.Go("repair")
		emit(label())
		npcs[2].name = "Forgeron du lointain"
		Polestar.Fire("NAME_LEARNED", "npc", 2)
		Near.Go("repair")
		emit(label())
	"#,
	]
	.concat());
	assert_eq!(out[0], "Far Smith");
	assert_eq!(out[1], "Forgeron lointain");
	assert_eq!(out[2], "Forgeron du lointain");
}

#[test]
fn nearby_rank_estimates_only_the_nearest_few_and_the_quickest_by_route_wins_over_the_nearest_by_line() {
	let out = run(r#"
		local Near = N.nearby
		local places, asked = {}, {}
		for i = 1, 10 do places[i] = { id = i, c = 0, wx = i * 10, wy = 0 } end
		places[11] = { id = 11, c = 1, wx = 0, wy = 0 } -- another continent
		local best, s = Near.Rank(places, { c = 0, wx = 0, wy = 0 }, function(p)
			asked[#asked + 1] = p.id
			return p.id == 3 and 5 or 100
		end)
		local none = Near.Rank({}, { c = 0, wx = 0, wy = 0 }, function() return 1 end)
		local straight, s2 = Near.Rank({ { id = 1, c = 0, wx = 70, wy = 0 } }, { c = 0, wx = 0, wy = 0 }, function() return nil end)
		emit({ best = best.id, s = s, asked = asked, none = none == nil, straight = straight.id, s2 = s2 })
	"#);
	assert_eq!(out[0], json!({ "best": 3, "s": 5, "asked": [1, 2, 3, 4, 5, 6], "none": true, "straight": 1, "s2": 10 }));
}

// Fitz in Orgrimmar on 0.3.6: Nearby services' First Aid trainer walked him out of the gate into
// Durotar and back in. The Codex lists Arnok (3373) on Orgrimmar's map (34.2,84.6) and again on
// Durotar's (41.6,9.2), the inner map first; the Durotar copy lies 2 yd nearer to most of the city,
// and a target on Durotar's map is walked through the gate crossing. The first listed copy wins.
#[test]
fn nearby_rank_keeps_a_city_npc_on_the_city_map_not_its_zone_copy_a_yard_nearer() {
	let out = run(r#"
		local Near = N.nearby
		local city = { id = 3373, c = 1, wx = 1482.5, wy = -4160.3, map = 1454, x = 34.2, y = 84.6 }
		local zone = { id = 3373, c = 1, wx = 1484.0, wy = -4162.1, map = 1411, x = 41.6, y = 9.2 }
		local rawrk = { id = 5943, c = 1, wx = 331.3, wy = -4828.4, map = 1411, x = 54.2, y = 41.9 }
		local here = { c = 1, wx = 1600, wy = -4400 } -- the Drag: the copy is the nearer by line
		local best = Near.Rank({ city, zone, rawrk }, here, function(p) return p.id == 3373 and 60 or 400 end)
		-- Two spawns of one NPC on one map still go by distance; a spawn on another map 160 yd off is no copy.
		local a = { id = 7, c = 1, wx = 1500, wy = -4200, map = 1454 }
		local b = { id = 7, c = 1, wx = 1550, wy = -4300, map = 1454 }
		local far = { id = 8, c = 1, wx = 1500, wy = -4200, map = 1454 }
		local farZone = { id = 8, c = 1, wx = 1560, wy = -4350, map = 1411 }
		emit({
			map = best.map,
			sameMap = Near.Rank({ a, b }, here, function() return 1 end) == b,
			notCopy = Near.Rank({ far, farZone }, here, function() return 1 end) == farZone,
		})
	"#);
	assert_eq!(out[0], json!({ "map": 1454, "sameMap": true, "notCopy": true }));
}

#[test]
fn nearby_no_codex_combat_and_nothing_known_each_say_their_own_line_c14() {
	let out = run(&[
		r#"
		Polestar.Codex = nil
		stub.messages = {}
		emit({ ok = N.nearby.Go("bank"), said = said("Nearby services need the Polestar Codex addon, which is not installed") })
	"#,
		CODEX,
		r#"
		stub.codexLoaded = false
		stub.inCombat = true
		stub.messages = {}
		emit({ ok = Near.Go("bank"), said = said("Nearby services can be looked up after combat."), loaded = stub.codexLoaded })
		stub.inCombat = false
		stub.messages = {}
		emit({ ok = Near.Go("stable"), said = said("No stable master known for your faction.") })
		stub.messages = {}
		Near.Command("spaceport")
		emit(said("Usage: /polestar near"))
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "ok": false, "said": true }));
	assert_eq!(out[1], json!({ "ok": false, "said": true, "loaded": false }));
	assert_eq!(out[2], json!({ "ok": false, "said": true }));
	assert_eq!(out[3], true);
}

#[test]
fn nearby_each_codex_failure_says_its_own_line_missing_disabled_empty_any_other_load_reason_review_p2_7_c14() {
	let out = run(&[
		CODEX,
		r#"
		local function try(loadReason, roleList)
			stub.codexLoaded = loadReason == nil
			Polestar.Codex.Load = function() return false, loadReason end
			Polestar.Codex.WithRole = function() return roleList or {} end
			stub.messages = {}
			local _, why = Near.Find("bank")
			Near.Go("bank")
			return { why = why, line = stub.messages[#stub.messages] or false }
		end
		emit(try("missing"))
		emit(try("disabled"))
		emit(try("interface_version"))
		emit(try(nil, {})) -- loaded, but no NPC has any role: a broken Codex
	"#,
	]
	.concat());
	let (missing, disabled, other, empty) = (&out[0], &out[1], &out[2], &out[3]);
	assert_eq!(missing["why"], "missing");
	assert!(is_match(text(&missing["line"]), r"need the Polestar Codex addon, which is not installed"));
	assert_eq!(disabled["why"], "disabled");
	assert!(is_match(text(&disabled["line"]), r"turn it on in the AddOns list"));
	assert_eq!(other["why"], "interface_version");
	assert!(is_match(text(&other["line"]), r"could not load the Polestar Codex \(interface_version\)"));
	assert_eq!(empty["why"], "empty");
	assert!(is_match(text(&empty["line"]), r"could not read the Polestar Codex: reinstall Polestar"));
	let lines: HashSet<String> = out.iter().map(|o| o["line"].to_string()).collect();
	assert_eq!(lines.len(), 4, "four different lines");
	assert!(out.iter().all(|o| !is_match(text(&o["line"]), r"known for your faction")), "never \"none known\" for a Codex failure");
}

#[test]
fn nearby_the_tracking_menus_carry_a_nearby_services_submenu_with_every_kind_picking_one_sets_the_target() {
	let out = run(&[
		CODEX,
		r#"
		local function node(text, fn)
			local n = { text = text, fn = fn, kids = {} }
			function n:CreateButton(t, f) local k = node(t, f); table.insert(self.kids, k); return k end
			return n
		end
		local root = node("root")
		stub.menus.MENU_MINIMAP_TRACKING(nil, root)
		local sub = root.kids[1]
		local texts = {}
		for _, k in ipairs(sub.kids) do texts[#texts + 1] = k.text end
		local trainers = {}
		for _, k in ipairs(sub.kids[1].kids) do trainers[#trainers + 1] = k.text end
		sub.kids[5].fn() -- Repair
		local world = stub.menus.MENU_WORLD_MAP_TRACKING ~= nil
		Polestar.Set("nav.nearbyMenu", false)
		local empty = node("root")
		stub.menus.MENU_MINIMAP_TRACKING(nil, empty)
		emit({ title = sub.text, texts = texts, trainers = trainers, label = label(), world = world, off = #empty.kids })
	"#,
	]
	.concat());
	let out = &out[0];
	assert_eq!(out["title"], "Nearby services");
	assert_eq!(
		out["texts"],
		json!([
			"Profession trainer",
			"Class trainer",
			"Weapon master",
			"Riding trainer",
			"Repair",
			"Reagents",
			"Vendor",
			"Innkeeper",
			"Bank",
			"Mailbox",
			"Auction house",
			"Flight master",
			"Stable master",
			"Battlemaster",
			"Transmogrifier"
		])
	);
	assert_eq!(out["trainers"], json!(["Nearest", "Alchemy", "Mining"]));
	assert_eq!(out["label"], "Far Smith");
	assert_eq!(out["world"], true);
	assert_eq!(out["off"], 0);
}

#[test]
fn nearby_riding_routes_to_the_characters_racial_trainer_without_the_codex() {
	let qol_dir = addons_dir().join("Polestar/QoL");
	let qol = lua_string(&qol_dir.join("QoL.lua").to_string_lossy());
	let riding = lua_string(&qol_dir.join("Riding.lua").to_string_lossy());
	let out = run(&format!(
		"assert(loadfile({qol}))(\"Polestar\", Polestar)\nassert(loadfile({riding}))(\"Polestar\", Polestar)\n{}",
		r#"
		local Near, C = N.nearby, Polestar.Compat
		nav.maps[1429], nav.maps[1454], nav.maps[2521] = nav.maps[9000], nav.maps[9000], nav.maps[9002]
		local race, faction = "Human", "Alliance"
		C.GetPlayerInfo = function() return { race = race, faction = faction, class = "WARLOCK", level = 10 } end
		Polestar.Set("qol.ridingReminder", false)
		Near.Command("riding")
		local t = N.GetTarget()
		assert(t and t.label == "Randal Hunter" and t.map == 1429 and t.stop == "trainer")
		assert(N.Trip().label == "Riding trainer")
		race, faction = "Orc", "Horde"
		assert(Near.Find("riding").id == 4752)
		race = "Skyborne"
		assert(Near.Find("riding").id == 265756)
		faction = "Alliance"
		assert(Near.Find("riding").id == 265756)
		faction = "Neutral"
		local place, why = Near.Find("riding")
		assert(not place and why == "none")
		emit(true)
		"#
	));
	assert_eq!(out[0], true);
}

#[test]
fn nearby_a_trip_ends_at_the_service_or_on_back_to_the_guide_and_the_arrow_is_back_on_the_guide_another_target_ends_it_quietly() {
	let out = run(&[
		CODEX,
		r#"
		local trips = 0
		Polestar.On("NAV_TRIP", function() trips = trips + 1 end)
		Near.Go("repair")
		local going = N.Trip()
		local onTrip = { name = going and going.name, label = going and going.label, override = N.IsOverride(), npc = going and going.npc or false }
		Polestar.Fire("NAV_ARRIVED", N.GetTarget())
		local before = N.Trip() ~= nil
		stub.runTimers()
		local arrived = { trip = N.Trip() == nil, override = N.IsOverride(), said = said("At Far Smith: the arrow is back on the guide.") }
		Near.Go("vendor")
		local backed = { ended = N.EndTrip(), trip = N.Trip() == nil, override = N.IsOverride(), said = said("The arrow is back on the guide."), again = N.EndTrip() }
		Near.Go("vendor")
		N.SetTarget(9000, 10, 10, "Elsewhere")
		emit({ onTrip = onTrip, before = before, arrived = arrived, backed = backed, replaced = N.Trip() == nil, label = label(), trips = trips })
	"#,
	]
	.concat());
	let out = &out[0];
	assert_eq!(out["onTrip"], json!({ "name": "Far Smith", "label": "Repair", "override": true, "npc": { "name": "Far Smith", "id": 2 } }), "the smith, for the target button to name first (#4872)");
	assert_eq!(out["before"], true, "the arrival is drawn first");
	assert_eq!(out["arrived"], json!({ "trip": true, "override": false, "said": true }));
	assert_eq!(out["backed"], json!({ "ended": true, "trip": true, "override": false, "said": true, "again": false }));
	assert_eq!(out["replaced"], true);
	assert_eq!(out["label"], "Elsewhere");
	assert_eq!(out["trips"], 6, "start and end of each of the three trips");
}

// #1686: "Guide me to the entrance" (Blackfathom Deeps) on a step the run did not change kept the arrow, and the
// journey in the guide window, on the entrance after the run, until the step changed. A trip to a dungeon's
// entrance ends through its portal: going in, or coming out when it was started inside. Reaching the door is not
// the goal. Once over, the arrow is the guide's again and nothing brings the old point back.
#[test]
fn a_trip_to_a_dungeon_entrance_ends_through_the_portal_in_or_out_never_at_the_door_and_never_comes_back_1686() {
	let out = run(r#"
		nav.setWaypoint({ map = 9000, x = 50, y = 50, label = "Three Corners", stepIndex = 4, goalIndex = 1, kind = "goto", r = 8 })
		local t = N.SetTarget(9000, 70, 30, "Blackfathom Deeps", nil, "dungeon")
		local trip = N.StartTrip(t, "Blackfathom Deeps", "Dungeon", "instance")
		local r = { going = { label = label(), ends = trip.ends, label2 = trip.label, own = N.IsOverride() } }
		Polestar.Fire("NAV_ARRIVED", t)
		stub.runTimers()
		r.door = { label = label(), trip = N.Trip() ~= nil }
		nav.instance = true
		stub.fire("PLAYER_ENTERING_WORLD")
		r.inside = { label = label(), trip = N.Trip() == nil, own = N.IsOverride(), said = said("At Blackfathom Deeps: the arrow is back on the guide.") }
		nav.instance = false
		stub.fire("PLAYER_ENTERING_WORLD")
		stub.runTimers()
		r.out = { label = label(), own = N.IsOverride() }
		-- Started inside (the page opened in the dungeon): coming out ends it.
		nav.instance = true
		stub.fire("PLAYER_ENTERING_WORLD")
		N.StartTrip(N.SetTarget(9000, 70, 30, "Blackfathom Deeps", nil, "dungeon"), nil, "Dungeon", "instance")
		stub.fire("ZONE_CHANGED_NEW_AREA")
		r.stillInside = N.Trip() ~= nil
		nav.instance = false
		stub.fire("PLAYER_ENTERING_WORLD")
		r.left = { label = label(), trip = N.Trip() == nil }
		emit(r)"#);
	let out = &out[0];
	assert_eq!(out["going"], json!({ "label": "Blackfathom Deeps", "ends": "instance", "label2": "Dungeon", "own": true }));
	assert_eq!(out["door"], json!({ "label": "Blackfathom Deeps", "trip": true }), "the door is not the goal");
	assert_eq!(out["inside"], json!({ "label": "Three Corners", "trip": true, "own": false, "said": true }));
	assert_eq!(out["out"], json!({ "label": "Three Corners", "own": false }), "never back after the run");
	assert_eq!(out["stillInside"], true);
	assert_eq!(out["left"], json!({ "label": "Three Corners", "trip": true }));
}

// #1686: the only control the player found was "Mark this leg done", and the route, planned from where she stood,
// brought each leg back. While the arrow is on a point of your own, its menu (right-click on the arrow, a click
// on the journey's current step) has "Back to the guide"; the guide's own waypoint has no such row.
#[test]
fn back_to_the_guide_is_in_the_arrow_s_menu_for_any_point_of_your_own_and_lets_it_go_1686() {
	let out = run(r#"
		nav.setWaypoint({ map = 9000, x = 50, y = 50, label = "Three Corners", stepIndex = 4, goalIndex = 1, kind = "goto", r = 8 })
		local P = N.prompts
		local function findBack(list)
			for _, e in ipairs(list or {}) do if e.text == "Back to the guide" then return e end end
		end
		local guide = findBack(P.MenuItems()) == nil
		N.SetTarget(9000, 70, 30, "Testshire 70, 30")
		local back = findBack(P.MenuItems())
		local hasBack = back ~= nil
		if back then back.onClick(back) end
		emit({ guide = guide, hasBack = hasBack, label = label(), own = N.IsOverride(), said = said("The arrow is back on the guide."), again = N.BackToGuide() })"#);
	assert_eq!(out[0], json!({ "guide": true, "hasBack": true, "label": "Three Corners", "own": false, "said": true, "again": false }));
}

#[test]
fn nearby_weapon_masters_the_class_s_weapons_a_master_of_its_side_teaches_known_or_not_and_the_nearest_master_of_the_one_picked() {
	let out = run(&[
		CODEX,
		r#"
		local C = Polestar.Compat
		local info = { name = "Testchar", level = 12, faction = "Alliance", class = "ROGUE" }
		C.GetPlayerInfo = function() return info end
		Polestar.Gear = { PROFICIENCY = { ROGUE = { weapons = { [2] = true, [3] = true, [4] = true, [7] = true, [13] = true, [15] = true, [16] = true, [18] = true } } } }
		C.IsPlayerSpell = function(id) return id == 1180 end -- daggers
		C.GetSkillRank = function() return nil end
		local function names(list)
			local out = {}
			for _, w in ipairs(list) do out[#out + 1] = w.label .. (w.known and " known" or "") end
			return out
		end
		local rogue = names(Near.Weapons())
		-- Woo Ping (Stormwind) teaches swords; Bixi Wobblebonk (Ironforge) daggers.
		local codexNpc = Polestar.Codex.Npc
		Polestar.Codex.Npc = function(id)
			if id == 11867 then return { id = id, name = "Woo Ping", faction = "A", spawns = { { map = 9000, x = 60, y = 50 } } } end
			if id == 13084 then return { id = id, name = "Bixi Wobblebonk", faction = "A", spawns = { { map = 9000, x = 70, y = 50 } } } end
			return codexNpc(id)
		end
		Near.Go("weapon", 43)
		local swords = label()
		local said1 = said("Nearest weapon master (swords): Woo Ping")
		info.faction = "Horde"
		local horde = names(Near.Weapons())
		info.class, info.level = "WARRIOR", 12
		Polestar.Gear.PROFICIENCY.WARRIOR = { weapons = { [0] = true, [6] = true, [7] = true } }
		local polearms
		for _, w in ipairs(Near.Weapons()) do if w.label == "Polearms" then polearms = w.level end end
		local listed
		for _, e in ipairs(Near.MenuItems()) do if e.weapons then listed = #e.weapons end end
		Polestar.Gear = nil
		emit({ rogue = rogue, swords = swords, said = said1, horde = horde, polearms = polearms, listed = listed, none = #Near.Weapons() })
	"#,
	]
	.concat());
	let out = &out[0];
	assert_eq!(out["rogue"], json!(["Swords", "Maces", "Daggers known", "Fist weapons", "Bows", "Crossbows", "Guns", "Thrown"]), "a rogue, Alliance side");
	assert_eq!(out["swords"], "Woo Ping");
	assert_eq!(out["said"], true);
	assert_eq!(out["horde"], json!(["Swords", "Maces", "Daggers known", "Fist weapons", "Bows", "Crossbows", "Guns", "Thrown"]), "the Horde's masters teach them all too");
	assert_eq!(out["polearms"], 20, "polearms from level 20");
	assert_eq!(out["listed"], 3, "the guide window lists the weapon master with its weapons");
	assert_eq!(out["none"], 0, "no gear tables: no weapons");
}

// Vendors by what they sell (the Codex's "sells:" roles): the vendor's page
// lists what this character can use; a profession trainer the data also
// lists as a vendor is no vendor to send anyone to (Fanorran Stilloak in
// Shadowglen, a Junior Mining Trainer); the target names the NPC's title.
#[test]
fn nearby_the_vendor_page_food_and_drink_arrows_bullets_bows_and_guns_by_class_trainers_are_no_vendors_the_title_is_named() {
	let out = run(&[
		CODEX,
		r#"
		npcs[7] = { id = 7, name = "Keina", subName = "Bowyer", faction = "A", spawns = { { map = 9000, x = 62, y = 50 } } }
		npcs[8] = { id = 8, name = "Fanorran", subName = "Junior Mining Trainer", faction = "A", spawns = { { map = 9000, x = 50.5, y = 50 } } }
		npcs[9] = { id = 9, name = "Dellylah", subName = "Food & Drink Vendor", faction = "A", spawns = { { map = 9000, x = 65, y = 50 } } }
		npcs[10] = { id = 10, name = "Brewer", subName = "General Goods", faction = "A", spawns = { { map = 9000, x = 68, y = 50 } } }
		npcs[1].subName = "Blacksmith"
		roles.vendor = { 1, 5, 7, 8, 9, 10 }
		roles.trainer = { 6, 8 }
		roles["sells:arrows"] = { 7 }
		roles["sells:ranged"] = { 7 }
		roles["sells:food"] = { 8, 9 }
		roles["sells:general"] = { 10 }
		local C = Polestar.Compat
		local info = { name = "Testchar", level = 12, faction = "Alliance", class = "HUNTER" }
		C.GetPlayerInfo = function() return info end
		C.GetSkillRank = function() return nil end
		Polestar.Gear = { PROFICIENCY = { HUNTER = { weapons = { [2] = true, [3] = true, [18] = true } }, MAGE = { weapons = { [10] = true, [15] = true } } } }
		local function page()
			local out = {}
			for _, e in ipairs(Near.MenuItems()) do
				if e.key == "vendor" and e.page then for _, p in ipairs(e.page) do out[#out + 1] = p.key end end
			end
			return out
		end
		local hunter = page()
		Near.Go("vendor")
		local vendor = label()
		Near.Go("arrows")
		local arrows = { label(), said("Nearest arrows: Keina (Bowyer)") }
		Near.Command("food")
		local food = label()
		Near.Command("bow")
		local bow = label()
		Near.Go("general")
		local general = { label(), said("Nearest general goods: Brewer (General Goods)") }
		Near.Command("goods")
		local goods = label()
		info.class = "MAGE"
		emit({ hunter = hunter, mage = page(), vendor = vendor, arrows = arrows, food = food, bow = bow, general = general, goods = goods, bullets = Near.Go("bullets") })
	"#,
	]
	.concat());
	let out = &out[0];
	assert_eq!(out["hunter"], json!(["vendor", "food", "general", "arrows", "bullets", "ranged"]), "Nearest first, then what a hunter can use");
	assert_eq!(out["mage"], json!(["vendor", "food", "general"]), "a mage uses no bow, gun or crossbow");
	assert_eq!(out["vendor"], "Near Smith (Blacksmith)", "Fanorran is nearer, but a trainer");
	assert_eq!(out["arrows"], json!(["Keina (Bowyer)", true]));
	assert_eq!(out["food"], "Dellylah (Food & Drink Vendor)", "a trainer the data lists as selling food is left out too");
	assert_eq!(out["bow"], "Keina (Bowyer)");
	assert_eq!(out["general"], json!(["Brewer (General Goods)", true]));
	assert_eq!(out["goods"], "Brewer (General Goods)", "the command's other word for it");
	assert_eq!(out["bullets"], false, "nobody sells bullets here");
}

// Mailboxes are Codex objects (Codex.Object(id).mailbox, with their side):
// the nearest one of the player's side, or of both; one of the other side or
// of no known side never counts, nor an object that is no mailbox.
#[test]
fn nearby_the_nearest_mailbox_of_the_player_s_side_from_the_codex_s_objects() {
	let out = run(&[
		CODEX,
		r#"
		local objects = {
			[101] = { id = 101, name = "Mailbox", mailbox = true, faction = "A", spawns = { { map = 9000, x = 58, y = 50 } } },
			[102] = { id = 102, name = "Mailbox", mailbox = true, faction = "AH", spawns = { { map = 9000, x = 70, y = 50 }, { map = 9000, x = 54, y = 50 } } },
			[103] = { id = 103, name = "Mailbox", mailbox = true, faction = "H", spawns = { { map = 9000, x = 51, y = 50 } } },
			[104] = { id = 104, name = "Mailbox", mailbox = true, spawns = { { map = 9000, x = 50.5, y = 50 } } },
			[105] = { id = 105, name = "Battered Chest", treasure = true, spawns = { { map = 9000, x = 50.2, y = 50 } } },
		}
		Polestar.Codex.Each = function(kind, fn)
			if kind ~= "object" then return end
			for _, id in ipairs({ 101, 102, 103, 104, 105 }) do fn(id, objects[id].name) end
		end
		Polestar.Codex.Object = function(id) return objects[id] end
		Polestar.Compat.GetSkillRank = function() return nil end
		local listed = false
		for _, e in ipairs(Near.MenuItems()) do if e.key == "mailbox" then listed = e.label end end
		Near.Go("mailbox")
		local first = { label(), N.GetTarget().x, said("Nearest mailbox: Mailbox"), N.Trip().npc or false }
		N.ClearTarget()
		Near.Command("mail")
		local alias = label()
		emit({ listed = listed, first = first, alias = alias })
	"#,
	]
	.concat());
	let out = &out[0];
	assert_eq!(out["listed"], "Mailbox", "the guide window's list carries it");
	assert_eq!(out["first"], json!(["Mailbox", 54, true, false]), "the both-sides mailbox's nearer spawn; the Horde's and the sideless ones, nearer, never count; no NPC to target (#4872)");
	assert_eq!(out["alias"], "Mailbox", "/polestar near mail");
}

// #5445: Forever's mailboxes are both sides' ("AH"), and an Alliance paladin at Talrendis Point was sent to one in
// Orgrimmar. A both-sides mailbox in the other side's capital (its spawn's map) or on its ground (Nav.danger's
// towns and guard posts) is left out for that side; the side whose ground it is keeps it.
fn nearby_mailbox_on_enemy_ground(faction: &str) -> Value {
	let out = run(&[
		CODEX,
		format!("nav.faction = {}\n", lua_string(faction)).as_str(),
		r#"
		nav.maps[1454] = { c = 0, top = 1000, bottom = -1000, left = 1000, right = -1000, name = "Orgrimmar" }
		local objects = {
			[201] = { id = 201, name = "Mailbox", mailbox = true, faction = "AH", spawns = { { map = 1454, x = 50.5, y = 50 } } },
			[202] = { id = 202, name = "Mailbox", mailbox = true, faction = "AH", spawns = { { map = 9000, x = 51, y = 50 } } },
			[203] = { id = 203, name = "Mailbox", mailbox = true, faction = "AH", spawns = { { map = 9000, x = 60, y = 50 } } },
		}
		Polestar.Codex.Each = function(kind, fn)
			if kind ~= "object" then return end
			for _, id in ipairs({ 201, 202, 203 }) do fn(id, "Mailbox") end
		end
		Polestar.Codex.Object = function(id) return objects[id] end
		Polestar.Compat.GetSkillRank = function() return nil end
		-- 202 stands in a Horde town: on the Alliance's enemy ground.
		N.danger.NearEnemyGround = function(c, wx, wy, f) return f == "Alliance" and math.abs(wy + 20) < 1 end
		Near.Go("mailbox")
		local t = N.GetTarget()
		emit({ t.map, t.x })
	"#,
	]
	.concat());
	out[0].clone()
}

#[test]
fn nearby_a_both_sides_mailbox_in_the_other_side_s_capital_or_town_is_left_out_5445() {
	assert_eq!(nearby_mailbox_on_enemy_ground("Alliance"), json!([9000, 60]), "Orgrimmar's and the Horde town's mailboxes, nearer, never count");
	assert_eq!(nearby_mailbox_on_enemy_ground("Horde"), json!([1454, 50.5]), "the Horde's own capital keeps its mailbox");
}

// #1639: Nearby services' Reagents sent a Scourge Mage in the Undercity to Thomas Mordan (4562) at the top
// of the lifts, 18 yd over his spot in the Trade Quarter: the Codex gives his spawn a height (z -43), but the
// places Nearby built from Codex spawns dropped it, and a target without a height is walked on whichever floor
// is nearest. Every place from the Codex (by role, mailbox, weapon master) keeps its spawn's height.
#[test]
fn nearby_a_codex_spawn_s_height_reaches_the_arrow_so_a_city_npc_under_the_lifts_is_not_sought_on_the_floor_above_1639() {
	let out = run(&[
		CODEX,
		r#"
		npcs[5].spawns = { { map = 9000, x = 40, y = 50, z = -43 } }
		npcs[1].spawns[1].z = -61.4
		Polestar.Codex.Each = function(kind, fn) if kind == "object" then fn(101, "Mailbox") end end
		Polestar.Codex.Object = function(id)
			if id == 101 then return { id = 101, name = "Mailbox", mailbox = true, faction = "A", spawns = { { map = 9000, x = 58, y = 50, z = -45.5 } } } end
		end
		Polestar.Compat.GetSkillRank = function() return nil end
		local info = { name = "Testchar", level = 12, faction = "Alliance", class = "ROGUE" }
		Polestar.Compat.GetPlayerInfo = function() return info end
		Polestar.Gear = { PROFICIENCY = { ROGUE = { weapons = { [7] = true } } } }
		local codexNpc = Polestar.Codex.Npc
		Polestar.Codex.Npc = function(id)
			if id == 11867 then return { id = id, name = "Woo Ping", faction = "A", spawns = { { map = 9000, x = 60, y = 50, z = 12.5 } } } end
			return codexNpc(id)
		end
		local heights = {}
		Near.Go("reagents"); heights.reagents = N.GetTarget().z
		Near.Go("vendor"); heights.vendor = N.GetTarget().z
		Near.Go("mailbox"); heights.mailbox = N.GetTarget().z
		Near.Go("weapon", 43); heights.weapon = N.GetTarget().z
		Near.Go("repair"); heights.none = N.GetTarget().z == nil
		emit(heights)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "reagents": -43, "vendor": -61.4, "mailbox": -45.5, "weapon": 12.5, "none": true }), "Far Smith's spawn has no height: none is made up");
}

#[test]
fn nearby_the_guide_window_s_list_puts_the_everyday_services_first_then_a_trainer_for_each_profession_the_character_has() {
	let out = run(&[
		CODEX,
		r#"
		local function texts()
			local out = {}
			for _, e in ipairs(Near.MenuItems()) do out[#out + 1] = e.separator and "-" or e.label end
			return out
		end
		local MINING = 186
		Polestar.Compat.GetSkillRank = function(line) if line == MINING then return 75, 150 end end
		local items = Near.MenuItems()
		local miningKey
		for _, e in ipairs(items) do if e.line == MINING then miningKey = e.key end end
		emit({ texts = texts(), key = miningKey })
		Polestar.Compat.GetSkillRank = function() return nil end
		emit(texts())
	"#,
	]
	.concat());
	let (mining, none) = (&out[0], &out[1]);
	assert_eq!(
		mining["texts"],
		json!([
			"Vendor",
			"Repair",
			"Innkeeper",
			"Flight master",
			"Class trainer",
			"Mining trainer",
			"Riding trainer",
			"-",
			"Reagents",
			"Bank",
			"Mailbox",
			"Auction house",
			"Stable master",
			"Battlemaster",
			"Transmogrifier"
		])
	);
	assert_eq!(mining["key"], "trainer");
	assert_eq!(
		*none,
		json!([
			"Vendor",
			"Repair",
			"Innkeeper",
			"Flight master",
			"Class trainer",
			"Profession trainer",
			"Riding trainer",
			"-",
			"Reagents",
			"Bank",
			"Mailbox",
			"Auction house",
			"Stable master",
			"Battlemaster",
			"Transmogrifier"
		]),
		"no profession yet: the nearest trainer of any"
	);
}

// ---------------------------------------------------------------------------
// Corpse: the death helper holds the arrow (Nav.Hold) over every other target
// ---------------------------------------------------------------------------

#[test]
fn hold_nothing_takes_the_arrow_off_the_corpse_once_it_lets_go_what_is_underneath_shows_a_picked_point_only_on_its_step_1382() {
	let out = run(r#"
		local function wp(i, x, l) return { map = 9000, x = x, y = 80, label = l, stepIndex = i, goalIndex = 1, kind = "goto", r = 8 } end
		nav.changeStep(1, wp(1, 50, "Step one"))
		stub.runTimers()
		local announced = 0
		Polestar.On("WAYPOINT_CHANGED", function(t) if t == N.GetTarget() then announced = announced + 1 end end)
		-- Picked before dying, same step: back once alive.
		N.SetTarget(9000, 30, 30, "Picked")
		local held = N.Hold(9000, 70, 50, "Your corpse")
		emit({ label = label(), same = held == N.GetTarget(), held = N.IsHeld(), own = N.IsOverride() })
		announced = 0
		nav.setWaypoint(wp(1, 55, "Goal two"))                 -- the guide's next goal
		N.SetTarget(9000, 20, 20, "Map click")                 -- picked as a ghost
		N.ReleaseTarget(); N.SetTarget(9000, 25, 25, "Party: Ana")
		stub.runTimers()
		emit({ label = label(), announced = announced })
		N.Unhold()
		emit({ label = label(), held = N.IsHeld(), own = N.IsOverride() })
		-- A step change while held: the corpse stays; alive, the new step's target, the pick dropped.
		N.SetTarget(9000, 30, 30, "Picked")
		N.Hold(9000, 70, 50, "Your corpse")
		nav.changeStep(2, wp(2, 60, "Step two"))
		stub.runTimers()
		emit(label())
		N.Unhold()
		emit(label())
	"#);
	assert_eq!(out[0], json!({ "label": "Your corpse", "same": true, "held": true, "own": false }));
	assert_eq!(out[1], json!({ "label": "Your corpse", "announced": 0 }), "the guide's goal, a map click, a party member: none moves the arrow or announces");
	assert_eq!(out[2], json!({ "label": "Party: Ana", "held": false, "own": true }), "the last point picked while a ghost, same step");
	assert_eq!(out[3], "Your corpse", "a step change while a ghost");
	assert_eq!(out[4], "Step two", "alive again: the step's target; the point picked on step one went with that step");
}

// A corpse inside a dungeon whose entrance is not known (QoL/Death.lua): the arrow held on nothing, no target while
// the guide's goals go on underneath (Report says "Arrow: none"); Nav.Unhold brings the step's target back.
#[test]
fn hold_on_nothing_takes_the_arrow_away_until_unhold_then_the_step_s_target_shows() {
	let out = run(r#"
		local function wp(i, x, l) return { map = 9000, x = x, y = 80, label = l, stepIndex = i, goalIndex = 1, kind = "goto", r = 8 } end
		nav.changeStep(1, wp(1, 50, "Step one"))
		stub.runTimers()
		local before = label()
		N.HoldNothing()
		emit({ before = before, target = N.GetTarget() ~= nil, held = N.IsHeld() })
		nav.setWaypoint(wp(1, 55, "Goal two"))
		stub.runTimers()
		emit(N.GetTarget() ~= nil)
		N.Unhold()
		emit({ label = label(), held = N.IsHeld() })
	"#);
	assert_eq!(out[0], json!({ "before": "Step one", "target": false, "held": true }));
	assert_eq!(out[1], json!(false), "the guide's next goal waits under the hold");
	assert_eq!(out[2], json!({ "label": "Goal two", "held": false }));
}
