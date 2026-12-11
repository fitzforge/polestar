//! Zone crossings in the travel planner (addon/Polestar/Nav/Travel.lua, Nav.RegisterCrossings): routes between
//! zones go through crossing waypoints, captions follow the direction, open-ground pairs walk straight, approach
//! chains are entered at their mouth, and the re-plan triggers. Runs the real Core/Init.lua + Nav/Nav.xml
//! against tests/lua/stub_nav.lua's travel world.
//!
//! Map 9000 "Testshire" (wx, wy 1000..-1000) is split into two zones here: West Vale (9002, wy 1000..0) and
//! East Vale (9003, wy 0..-1000), joined by a gate at (600, +-20).

use forge_addontest::{emitted, lua_value, Addon, RunAddon};
use serde_json::{json, Value};

fn nav() -> Addon {
	Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])
}

const PRELUDE: &str = r#"
local N = Polestar.Nav
local A = N.arrow
local nav = stub.nav
local function target(wx, wy, label)
	local m, x, y = nav.mapPoint(wx, wy)
	N.SetTarget(m, x, y, label or "Target")
end
local function route()
	local legs, ci = N.GetRoute()
	local out = {}
	for i = ci or 1, legs and #legs or 0 do
		local l = legs[i]
		out[#out + 1] = l.kind .. "|" .. l.label
	end
	return out
end
local function known(...)
	local flags = Polestar.CharState().flags
	flags.taxi = {}
	for _, id in ipairs({ ... }) do flags.taxi[id] = true end
end
local ZONES = {
	[9002] = { name = "West Vale", c = 0, top = 1000, bottom = -1000, left = 1000, right = 0 },
	[9003] = { name = "East Vale", c = 0, top = 1000, bottom = -1000, left = 0, right = -1000 },
}
local GATE = { id = "gate", a = { map = 9002, c = 0, wx = 600, wy = 20, r = 15 }, b = { map = 9003, c = 0, wx = 600, wy = -20, r = 15 },
	ab = "Through the gate to East Vale" }
local function crossings(extra)
	local d = { complete = true, zones = ZONES, crossings = { GATE } }
	for k, v in pairs(extra or {}) do d[k] = v end
	N.RegisterCrossings(d)
end
"#;

// The character has opened a flight map on both continents (flags.taxiSeen): a flight master Polestar doesn't know is
// one it lacks, as these walks were written for (#1795's flights to ones it may have are in travel.rs).
fn run_script(script: &str) -> Value {
	let script = format!("Polestar.CharState().flags.taxiSeen = {{ [0] = true, [1] = true }}\n{script}");
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], addons: vec![nav()], login: true, script, ..Default::default() }).remove(0)
}

fn run_raw(script: &str) -> Value {
	run_script(&format!("stub.nav.useGameGround()\n{script}"))
}

fn run(script: &str) -> Value {
	run_script(&format!("{PRELUDE}\nnav.faction = \"Alliance\"\nnav.useTravelWorld()\n{script}"))
}

#[test]
fn a_route_into_another_zone_goes_through_the_crossing_not_a_straight_line_no_crossing_data_walks_as_before() {
	let out = run(r#"
		local r = {}
		nav.place(-500, 500)                             -- West Vale
		target(-500, -500, "Kobolds")                    -- East Vale
		r.before = route()
		crossings()
		target(-500, -500, "Kobolds")
		r.after = route()
		local legs = N.GetRoute()
		r.first = { legs[1].to.wx, legs[1].to.wy, legs[1].to.map, legs[1].radius, legs[1].waypoint }
		r.second = { legs[2].to.wx, legs[2].to.wy, legs[2].to.map }
		r.total = legs[1].seconds + legs[1].rest
		emit(r)"#);
	assert_eq!(out["before"], json!(["walk|Kobolds"]), "without crossing data: one straight walk");
	assert_eq!(out["after"], json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Kobolds"]));
	assert_eq!(out["first"], json!([600, 20, 9002, 15, true]), "the gate on the West Vale side, with its radius");
	assert_eq!(out["second"], json!([600, -20, 9003]));
	let yards = 1100f64.hypot(480.0) * 2.0 + 40.0;
	let total = out["total"].as_f64().unwrap();
	assert!((total - (yards * 1.25) / 7.0).abs() < 3.0, "real seconds follow the walked line ({} s)", out["total"]);
}

// A zone or building crossed on the way plans again (a soft replan). When the fresh plan goes the live route's way,
// the live route stays and takes its prices: no ROUTE_CHANGED, so the route's layers, walk and strokes are not drawn
// again at every subzone line (about 2.5 ms each, #2537). A plan that goes another way is taken as before.
#[test]
fn a_zone_change_on_the_way_keeps_the_live_route_without_a_route_change_another_way_is_taken() {
	let out = run(r#"
		crossings()
		local changes = 0
		Polestar.On("ROUTE_CHANGED", function() changes = changes + 1 end)
		nav.place(-500, 500)
		target(-500, -500, "Kobolds")
		stub.advance(0.2)
		local r = { start = route() }
		local live = N.GetRoute()
		changes = 0
		nav.place(-450, 470)                             -- a few steps on, the same way
		stub.fire("ZONE_CHANGED"); stub.fire("ZONE_CHANGED_INDOORS")
		r.same = { changes, N.GetRoute() == live, route() }
		nav.place(-500, -400)                            -- through, in East Vale: another way
		stub.fire("ZONE_CHANGED_NEW_AREA")
		r.other = { changes > 0, N.GetRoute() ~= live, route() }
		emit(r)"#);
	let start = json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Kobolds"]);
	assert_eq!(out["start"], start);
	assert_eq!(out["same"], json!([0, true, start]), "the same way: the live route stays, no ROUTE_CHANGED: {out}");
	assert_eq!(out["other"], json!([true, true, ["walk|Kobolds"]]), "another way: taken, with ROUTE_CHANGED: {out}");
}

#[test]
fn captions_follow_the_direction_a_crossing_without_one_says_where_it_goes() {
	let out = run(r#"
		crossings()
		nav.place(-500, -500)                            -- East Vale, heading west
		target(-500, 500)
		emit(route())"#);
	assert_eq!(out, json!(["walk|Walk to West Vale", "walk|Walk to West Vale", "walk|Target"]));
}

// A character with the riding skill (line 762) reads "Ride to <zone>" where the walker reads "Walk to <zone>".
#[test]
fn a_character_who_can_ride_reads_ride_to_on_a_crossing_without_a_caption() {
	let out = run(r#"
		Polestar.Compat.GetSkillRank = function(line) if line == 762 then return 75, 75 end end
		crossings()
		nav.place(-500, -500)                            -- East Vale, heading west
		target(-500, 500)
		emit(route())"#);
	assert_eq!(out, json!(["walk|Ride to West Vale", "walk|Ride to West Vale", "walk|Target"]));
}

// A ghost walks (a walk-only plan): "Walk to <zone>" with the riding skill too.
#[test]
fn a_ghost_who_can_ride_still_reads_walk_to_on_a_crossing_without_a_caption() {
	let out = run(r#"
		Polestar.Compat.GetSkillRank = function(line) if line == 762 then return 75, 75 end end
		UnitIsGhost = function() return true end
		crossings()
		nav.place(-500, -500)                            -- East Vale, heading west
		target(-500, 500)
		emit(route())"#);
	assert_eq!(out, json!(["walk|Walk to West Vale", "walk|Walk to West Vale", "walk|Target"]));
}

#[test]
fn an_open_ground_pair_walks_straight_across_the_border_a_one_way_pair_only_one_way() {
	let out = run(r#"
		local r = {}
		crossings({ open = { 9002, 9003, 0 } })
		nav.place(-500, 500)
		target(-500, -500)
		r.open = route()
		N.RegisterTravelData({}, true)
		nav.useTravelWorld()
		crossings({ open = { 9002, 9003, 1 } })          -- West -> East only
		nav.place(-500, 500)
		target(-500, -500)
		r.oneWayWith = route()
		nav.place(-500, -500)
		target(-500, 500)
		r.oneWayAgainst = route()
		emit(r)"#);
	assert_eq!(out["open"], json!(["walk|Target"]));
	assert_eq!(out["oneWayWith"], json!(["walk|Target"]));
	assert_eq!(out["oneWayAgainst"], json!(["walk|Walk to West Vale", "walk|Walk to West Vale", "walk|Target"]));
}

#[test]
fn an_approach_chain_is_entered_only_at_its_mouth_and_left_the_way_it_came() {
	let out = run(r#"
		local r = {}
		crossings({ chains = { { id = "den", name = "The Den", open = "mouth", nodes = {
			{ map = 9003, c = 0, wx = 0, wy = -300, r = 15, caption = "Enter the cave" },
			{ map = 9003, c = 0, wx = -100, wy = -300, r = 15, caption = "Follow the path" },
			{ map = 9003, c = 0, wx = -100, wy = -400, r = 15, caption = "Enter the Den" },
		} } } })
		nav.place(-100, -500)                            -- 90 yd from the target, but outside the cave
		target(-110, -410, "Den boss")                   -- inside, next to the last node
		r.into = route()
		local legs = N.GetRoute()
		r.firstTo = { legs[1].to.wx, legs[1].to.wy }
		nav.place(-105, -405)                            -- inside the cave
		target(300, -300, "Outside")
		r.out = route()
		nav.place(400, -700)                             -- an outside target is never reached through the cave
		target(300, -300, "Outside")
		r.outside = route()
		emit(r)"#);
	assert_eq!(out["into"], json!(["walk|Enter the cave", "walk|Follow the path", "walk|Den boss"]));
	assert_eq!(out["firstTo"], json!([0, -300]), "the first waypoint is the mouth");
	assert_eq!(out["out"], json!(["walk|Follow the path out", "walk|Follow the path out", "walk|Outside"]));
	assert_eq!(out["outside"], json!(["walk|Outside"]));
}

#[test]
fn a_crossings_ends_20_yd_or_more_apart_in_height_are_a_lift_its_walk_is_searched_and_a_walk_to_an_end_carries_its_height() {
	let leg = r#"
		nav.place(-500, 500)
		target(-500, -500, "Kobolds")
		local legs = N.GetRoute()
		emit({ { legs[1].to.z or false, legs[1].handmade or false }, { legs[2].to.z or false, legs[2].handmade or false, legs[2].crossing }, legs[3].handmade or false })"#;
	let lift = run(&format!(
		r#"
		N.RegisterCrossings({{ complete = true, zones = ZONES, crossings = {{
			{{ id = "lift", a = {{ map = 9002, c = 0, wx = 600, wy = 20, z = 10, r = 15 }}, b = {{ map = 9003, c = 0, wx = 600, wy = -20, z = 90, r = 15 }} }} }} }})
		{leg}"#
	));
	assert_eq!(lift, json!([[10, false], [90, false, "lift"], false]), "the walk to the near end, then the ride's walk searched, then the walk on from the far end");
	let gate = run(&format!("crossings()\n{leg}"));
	assert_eq!(gate, json!([[false, false], [false, true, "gate"], false]), "a gate without heights: laid out straight, as before; the walk on from it searched");
	let flat = run(&format!(
		r#"
		N.RegisterCrossings({{ complete = true, zones = ZONES, crossings = {{
			{{ id = "hall", a = {{ map = 9002, c = 0, wx = 600, wy = 20, z = 63, r = 15 }}, b = {{ map = 9003, c = 0, wx = 600, wy = -20, z = 60, r = 15 }} }} }} }})
		{leg}"#
	));
	assert_eq!(flat, json!([[63, false], [60, true, "hall"], false]), "heights on one floor: laid out straight, the walk to it ending on that floor");
}

#[test]
fn a_crossing_end_with_a_height_12_yd_away_is_already_walked_only_on_its_floor() {
	let legs = run(r#"
		N.RegisterCrossings({ complete = true, zones = ZONES, crossings = {
			{ id = "hall", a = { map = 9002, c = 0, wx = 600, wy = 20, z = 63, r = 30 }, b = { map = 9003, c = 0, wx = 600, wy = -20, z = 60, r = 30 } } } })
		local r = {}
		for _, f in ipairs({ { -43, 32 }, { false, 32 }, { 62, 32 }, { false, 23 } }) do
			Polestar.Nav.walk.Floor = function() return f[1] or nil end
			nav.place(600, f[2])
			target(-500, -500, "Kobolds")
			local l = N.GetRoute()
			r[#r + 1] = { #l, l[1].crossing or false }
		end
		emit(r)"#);
	assert_eq!(
		legs,
		json!([[3, false], [3, false], [2, "hall"], [2, "hall"]]),
		"below it or the floor unknown: the walk to the end, then the crossing; on its floor or right at it: the crossing's own walk"
	);
}

// Reaching a crossing's near end passes it: planned again a few steps on, or where its far end is reached, the route
// walks on to the far end and from there, never back to the near end, whatever zone the walking maps put the player
// in (0.4.0's border sweep: the zone line between a crossing's ends can wind, and from just past the near end's reach
// the plan sent players back to it, and from beside the far end back through the crossing, round and round: 68 times
// in 4 minutes between the Swamp of Sorrows and the Blasted Lands). Gate Yard, a patch of ground open to West Vale,
// lies between the gate's ends: at (600, 25) the player is out of the near end's reach, and at (600, -8) within the
// far end's, both in Gate Yard. The walk on to the far end makes no step of a pass along it, as the crossing's own walk
// makes none (a pass 40 yd from both ends, 5 yd on). Farther from the far end than the ends are apart, the near end
// comes first again.
#[test]
fn walking_a_crossing_passes_its_near_end_the_plan_from_its_far_end_walks_on_never_back_through_it() {
	let out = run(r#"
		local zones = { [9002] = ZONES[9002], [9003] = ZONES[9003], [9004] = { name = "Gate Yard", c = 0, top = 620, bottom = 580, left = 30, right = -10 } }
		N.RegisterCrossings({ complete = true, zones = zones, open = { 9004, 9002, 0 }, crossings = {
			{ id = "gate", a = { map = 9002, c = 0, wx = 600, wy = 60, r = 15 }, b = { map = 9003, c = 0, wx = 600, wy = -20, r = 15 } } } })
		local function first()
			local legs, ci = N.GetRoute()
			local l = legs[ci]
			return { l.to.wx, l.to.wy, #legs - ci }
		end
		local r = {}
		nav.place(-500, 500)
		target(-500, -500, "Kobolds")
		stub.advance(0.2)
		r.start = first()
		nav.place(600, 58)                               -- at the gate's near end
		stub.advance(1.2)
		r.near = first()
		nav.place(600, 25)                               -- a few steps on, out of its reach, in Gate Yard
		stub.fire("ZONE_CHANGED")
		r.between = first()
		do                                               -- a pass on the walk on: no step of its own
			local before = #N.GetRoute()
			N.travel.SplitWalk(0, 600, -20, { { kind = "pass", wx = 600, wy = 20, r = 10, along = 5, seg = 1, stop = 1.5, to = "Gate Pass" } }, 45)
			r.split = #N.GetRoute() - before
		end
		nav.place(600, -8)                               -- through it, within the far end's reach, in Gate Yard
		stub.advance(1.2)
		r.far = first()
		stub.fire("ZONE_CHANGED")
		r.zone = first()
		nav.place(600, 300)                              -- back out in West Vale, far from the gate
		stub.fire("ZONE_CHANGED")
		r.away = first()
		emit(r)"#);
	assert_eq!(out["start"], json!([600, 60, 2]), "to the gate's near end first: {out}");
	assert_eq!(out["near"], json!([600, -20, 1]), "at it, through the gate: {out}");
	assert_eq!(out["between"], json!([600, -20, 1]), "a few steps on, on to the far end, not back to the near one: {out}");
	assert_eq!(out["split"], 0, "a pass on the walk on to the far end is no step of its own, as on the crossing's own walk: {out}");
	assert_eq!(out["far"], json!([-500, -500, 0]), "through it, on to Kobolds, not back to the near end: {out}");
	assert_eq!(out["zone"], json!([-500, -500, 0]), "planned again there, still on: {out}");
	assert_eq!(out["away"], json!([600, 60, 2]), "far from the gate, the near end first again: {out}");
}

// A crossing walked through (its far end reached) holds the far side's zone near its far end. The zone line can wind
// past a crossing's far end too: the walking maps put a patch of Durotar beside Orgrimmar's end of its gate to the
// Barrens, and from there Orgrimmar is reached only through a crossing, so the plan from just past the far end's reach
// sent the player back to it, the plan from beside it on into the city, and the arrow turned at every step (0.4.0's
// border sweep: 80 times in 4 minutes). Gate Lane, a patch of ground open to West Vale, lies just past the gate's East
// Vale end: planned again there, the route goes on from where the player stands. Farther from the far end than the
// ends are apart, the near end comes first again.
#[test]
fn a_crossing_walked_through_holds_its_far_sides_zone_so_a_plan_from_a_patch_of_the_near_sides_past_it_goes_on() {
	let out = run(r#"
		local zones = { [9002] = ZONES[9002], [9003] = ZONES[9003], [9005] = { name = "Gate Lane", c = 0, top = 620, bottom = 580, left = -30, right = -60 } }
		N.RegisterCrossings({ complete = true, zones = zones, open = { 9005, 9002, 0 }, crossings = {
			{ id = "gate", a = { map = 9002, c = 0, wx = 600, wy = 60, r = 15 }, b = { map = 9003, c = 0, wx = 600, wy = -20, r = 15 } } } })
		local function first()
			local legs, ci = N.GetRoute()
			local l = legs[ci]
			return { l.to.wx, l.to.wy, #legs - ci }
		end
		local r = {}
		nav.place(-500, 500)
		target(-500, -500, "Kobolds")
		stub.advance(0.2)
		r.start = first()
		nav.place(600, 58)                               -- at the gate's near end
		stub.advance(1.2)
		r.near = first()
		nav.place(600, -8)                               -- through it, within the far end's reach
		stub.advance(1.2)
		r.far = first()
		nav.place(600, -45)                              -- a few steps on, out of its reach, in Gate Lane
		stub.fire("ZONE_CHANGED")
		r.lane = first()
		nav.place(600, 300)                              -- back out in West Vale, far from the gate
		stub.fire("ZONE_CHANGED")
		r.away = first()
		emit(r)"#);
	assert_eq!(out["start"], json!([600, 60, 2]), "to the gate's near end first: {out}");
	assert_eq!(out["near"], json!([600, -20, 1]), "at it, through the gate: {out}");
	assert_eq!(out["far"], json!([-500, -500, 0]), "through it, on to Kobolds: {out}");
	assert_eq!(out["lane"], json!([-500, -500, 0]), "past the far end in Gate Lane, on to Kobolds, not back to the far end: {out}");
	assert_eq!(out["away"], json!([600, 60, 2]), "far from the gate, the near end first again: {out}");
}

// The Undercity's fixed way in and out (Fitz, 2026-10-23): an approach chain both of whose ends are mouths, from the
// zone outside through the hall to its lift's top and bottom landings in the city. The hop between the two landings
// (floors 20 yd or more apart within 15 yd on the map) is a lift ride, both ways, timed by the lift's timetable.
#[test]
fn a_chain_hop_between_two_floors_is_a_lift_ride_and_a_start_in_the_chains_hall_is_held_by_it_only_on_its_floor() {
	let out = run(r#"
		N.RegisterCrossings({ complete = true, zones = ZONES, chains = { { id = "city", name = "City", open = "both", nodes = {
			{ map = 9002, c = 0, wx = 600, wy = 100, z = 60, r = 15 },
			{ map = 9003, c = 0, wx = 600, wy = -60, z = 63, r = 10 },
			{ map = 9003, c = 0, wx = 600, wy = -100, z = 55, r = 6 },
			{ map = 9003, c = 0, wx = 600, wy = -108, z = -41, r = 6 },
		} } } })
		Polestar.Transit = { LiftNear = function() return "lift-x" end, NextDeparture = function() return 12, 4 end }
		local function legs()
			local l, ci = N.GetRoute()
			local o = {}
			for i = ci, #l do o[#o + 1] = l[i].kind .. "|" .. l[i].label .. (l[i].kind == "lift" and ("|" .. l[i].side .. "|" .. l[i].lift .. "|" .. l[i].seconds) or "") end
			return o
		end
		local r = {}
		Polestar.Nav.walk.Floor = function() return -41 end
		nav.place(600, -400)
		target(600, 500, "Outside")
		r.out = legs()
		nav.place(600, 500)
		target(600, -400, "Inside")
		r.into = legs()
		Polestar.Nav.walk.Floor = function() return 62 end
		nav.place(600, -62)
		target(600, 500, "Outside")
		r.hall = legs()[1]
		Polestar.Nav.walk.Floor = function() return -41 end
		target(600, 499, "Outside")
		r.under = legs()[1]
		-- The floor unknown, the floors the player may be on known (Walk.Floors: the subzone's levels).
		Polestar.Nav.walk.Floor = function() return nil end
		Polestar.Nav.walk.Floors = function() return { 62, 100 } end
		target(600, 498, "Outside")
		r.upper = legs()[1]
		Polestar.Nav.walk.Floors = function() return { 16, -52 } end
		target(600, 497, "Outside")
		r.lower = legs()[1]
		emit(r)"#);
	assert_eq!(out["out"], json!(["walk|Walk to the lift", "lift|Ride the elevator up|bottom|lift-x|16", "walk|Follow the path out", "walk|Follow the path out", "walk|Outside"]));
	assert_eq!(out["into"], json!(["walk|Follow the path", "walk|Follow the path", "walk|Walk to the lift", "lift|Ride the elevator down|top|lift-x|16", "walk|Inside"]));
	assert_eq!(out["hall"], "walk|Follow the path", "in the hall, on its floor: on the chain, walked out along it");
	assert_eq!(out["under"], "walk|Walk to the lift", "under the hall, on the city's floor: to the lift first");
	assert_eq!(out["upper"], "walk|Follow the path", "floor unknown, but on the hall's level or above it: on the chain");
	assert_eq!(out["lower"], "walk|Walk to the lift", "floor unknown, a level below the hall possible: to the lift");
}

// A chain node with nothing walkable above or below it (`alone`: the Undercity's courtyard inside the Ruins' mouth)
// holds a start of unknown height even when no floor is known at all: with real paths off there is no walking engine,
// so no floor, and a player in the courtyard was routed down to the city's lift and back up (#2224). A node without
// it still holds only on its floor.
#[test]
fn a_start_of_unknown_height_by_a_chain_node_alone_on_its_floor_is_held_on_the_chain_2224() {
	let out = run(r#"
		N.RegisterCrossings({ complete = true, zones = ZONES, chains = { { id = "city", name = "City", open = "both", nodes = {
			{ map = 9002, c = 0, wx = 600, wy = 100, z = 60, r = 15 },
			{ map = 9003, c = 0, wx = 600, wy = -60, z = 63, r = 10 },
			{ map = 9003, c = 0, wx = 600, wy = -100, z = 55, r = 6 },
			{ map = 9003, c = 0, wx = 600, wy = -108, z = -41, r = 6 },
		} } } })
		Polestar.Transit = { LiftNear = function() return "lift-x" end, NextDeparture = function() return 12, 4 end }
		Polestar.Nav.walk.Floor = function() return nil end
		Polestar.Nav.walk.Floors = function() return nil end
		nav.place(600, -62)
		target(600, 500, "Outside")
		local l, ci = N.GetRoute()
		emit({ plain = l[ci].kind .. "|" .. l[ci].label })"#);
	assert_eq!(out["plain"], "walk|Walk to the lift", "no floor known, a node with a floor of its own: not held, as before");
	let out = run(r#"
		N.RegisterCrossings({ complete = true, zones = ZONES, chains = { { id = "city", name = "City", open = "both", nodes = {
			{ map = 9002, c = 0, wx = 600, wy = 100, z = 60, r = 15 },
			{ map = 9003, c = 0, wx = 600, wy = -60, z = 63, r = 10, alone = true },
			{ map = 9003, c = 0, wx = 600, wy = -100, z = 55, r = 6 },
			{ map = 9003, c = 0, wx = 600, wy = -108, z = -41, r = 6 },
		} } } })
		Polestar.Transit = { LiftNear = function() return "lift-x" end, NextDeparture = function() return 12, 4 end }
		Polestar.Nav.walk.Floor = function() return nil end
		Polestar.Nav.walk.Floors = function() return nil end
		local function first()
			local l, ci = N.GetRoute()
			return l[ci].kind .. "|" .. l[ci].label
		end
		nav.place(600, -62)
		target(600, 500, "Outside")
		local r = { alone = first() }
		Polestar.Nav.walk.Floor = function() return -41 end
		target(600, 499, "Outside")
		r.below = first()
		emit(r)"#);
	assert_eq!(out["alone"], "walk|Follow the path", "by the alone node, no floor known: on the chain, walked out along it");
	assert_eq!(out["below"], "walk|Walk to the lift", "a floor known below it: to the lift, as before");
}

#[test]
fn a_crossing_set_that_is_not_complete_recorded_crossings_leaves_walking_as_before() {
	let out = run(r#"
		N.RegisterCrossings({ complete = false, zones = ZONES, crossings = { GATE } })
		nav.place(-500, 500)
		target(-500, -500)
		emit({ route(), #(Polestar.Nav.travel.CrossingCounts()) })"#);
	assert_eq!(out, json!([["walk|Target"], 0]));
}

#[test]
fn the_arrow_shows_the_leg_caption_aims_at_the_waypoint_advances_inside_its_radius_and_re_plans_there() {
	let out = run(r#"
		Polestar.Set("nav.navRouting", false) -- test the compass to each authored crossing waypoint
		local r, changes, advanced = {}, 0, 0
		Polestar.On("ROUTE_CHANGED", function() changes = changes + 1 end)
		Polestar.On("ROUTE_ADVANCED", function() advanced = advanced + 1 end)
		crossings()
		nav.place(-500, 500)
		target(-500, -500, "Kobolds")
		stub.advance(0.2)
		r.walk = { A.GetMode(), A.distText:GetText(), A.labelText:GetText() }
		local before = changes
		nav.place(590, 30)                               -- 14 yd from the gate: inside its 15 yd radius
		stub.advance(0.2)
		r.advanced = advanced
		r.at = { A.distText:GetText(), A.labelText:GetText() }
		stub.advance(1.2)                                -- the ticker plans again from here
		r.replanned = changes - before
		r.route = route()
		nav.place(600, -40)                              -- through the gate, now in East Vale
		stub.fire("ZONE_CHANGED_NEW_AREA")
		r.zone = route()
		stub.advance(0.2)
		r.after = { A.labelText:GetText() }
		emit(r)"#);
	assert_eq!(out["walk"], json!(["travel", "1200 yd", "Through the gate to East Vale"]));
	assert_eq!(out["advanced"], 1);
	assert_eq!(out["at"], json!(["51 yd", "Through the gate to East Vale"]), "now aiming at the far side of the gate");
	assert_eq!(out["replanned"], 1, "arriving at a waypoint plans again");
	assert_eq!(out["route"], json!(["walk|Through the gate to East Vale", "walk|Kobolds"]));
	assert_eq!(out["zone"], json!(["walk|Kobolds"]), "a zone change plans again");
	assert_eq!(out["after"], json!(["Kobolds"]), "the last leg shows the target");
}

// The re-plan's own count (Travel.Replan): planned again on the same way, the live route stays and fires no
// ROUTE_CHANGED (a_zone_change_on_the_way_keeps_the_live_route_...), so the route changes stay at 0 here.
#[test]
fn moving_more_than_50_yd_re_plans_once_the_plan_is_30_s_old_at_most_once_a_second_and_only_with_crossing_data() {
	let out = run(r#"
		local r, plans, changes = {}, 0, 0
		local replan = N.travel.Replan
		N.travel.Replan = function(...) plans = plans + 1; return replan(...) end
		Polestar.On("ROUTE_CHANGED", function() changes = changes + 1 end)
		local function walk(seconds)
			for _ = 1, seconds do
				local p = nav.player
				nav.place(p.wx + 5, p.wy - 1)
				stub.advance(1)
			end
		end
		nav.place(-500, 500)
		target(-500, -500)
		local c0 = plans
		walk(40)                                         -- 200 yd in 40 s, no crossing data
		r.plain = plans - c0
		crossings()
		nav.place(-500, 500)
		target(-500, -500)
		c0 = plans
		local r0 = changes
		walk(25)
		r.early = plans - c0                             -- moved 125 yd, but the plan is younger than 30 s
		walk(6)
		r.late = plans - c0
		walk(5)
		r.after = plans - c0                             -- the new plan is young again
		r.changes = changes - r0                         -- the same way all along
		emit(r)"#);
	assert_eq!(out["plain"], 0, "no crossing data: no movement re-plans");
	assert_eq!(out["early"], 0);
	assert_eq!(out["late"], 1);
	assert_eq!(out["after"], 1);
	assert_eq!(out["changes"], 0, "planned again on the same way: the live route stays");
}

// Standing at a flight master not learnt yet, the plan already flies out of it (learnt there, #1174), the flight leg
// saying so; the game's "New flight path discovered" saves it, and only that message does.
#[test]
fn learning_a_flight_path_saves_it_and_the_flight_out_stays() {
	let out = run(r#"
		ERR_NEWTAXIPATH = "New flight path discovered!"
		known(2)
		nav.place(0, 785)                                -- at West Hold, not yet known
		target(0, -780)
		local before = route()
		stub.fire("UI_INFO_MESSAGE", 0, "Something else")
		local other = { route = route(), saved = Polestar.CharState().flags.taxi[1] == true }
		stub.fire("UI_INFO_MESSAGE", 0, ERR_NEWTAXIPATH)
		emit({ before = before, other = other, after = route(), saved = Polestar.CharState().flags.taxi[1] == true })"#);
	assert_eq!(out["before"], json!(["fly|Learn the flight path at West Hold, then fly to East Hold", "walk|Target"]));
	assert_eq!(out["other"], json!({ "route": ["fly|Learn the flight path at West Hold, then fly to East Hold", "walk|Target"], "saved": false }));
	assert_eq!(out["after"], json!(["fly|Fly to East Hold", "walk|Target"]));
	assert_eq!(out["saved"], true);
}

#[test]
fn a_flight_lands_in_the_right_zone_the_walk_after_it_crosses_at_the_gate() {
	let out = run(r#"
		crossings()
		known(1, 2)
		nav.place(0, 600)                                -- West Vale, near West Hold
		target(500, 300, "Mine")                         -- West Vale, far from the gate
		local west = route()
		target(-500, -500, "Camp")                       -- East Vale: fly to East Hold, walk from there
		emit({ west = west, east = route() })"#);
	assert_eq!(out["west"], json!(["walk|Mine"]));
	assert_eq!(out["east"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Camp"]));
}

// The local crossings (addon/Polestar_Travel, built by `travel build` from the optional local crossings file)
// with the committed TravelData.lua: real routes go through the real gates, and planning stays cheap.
#[test]
fn the_local_crossings_route_real_trips_through_their_gates_within_the_planner_budget() {
	let root = forge_addontest::run::root();
	let local = root.join("addon").join("Polestar_Travel").join("Crossings.lua");
	let data = root.join("data").join("forever").join("map-frames.json");
	if !(local.exists() && data.exists()) {
		eprintln!("skipped: no local crossings built");
		return;
	}
	let frames: Value = serde_json::from_str(&std::fs::read_to_string(&data).unwrap()).unwrap();
	let era = &frames["era"];
	let world = |map: i64, x: f64, y: f64| {
		let b = &era[map.to_string()];
		let f = |k: &str| b[k].as_f64().unwrap();
		json!({
			"c": b["c"],
			"wx": f("top") + ((f("bottom") - f("top")) * y) / 100.0,
			"wy": f("left") + ((f("right") - f("left")) * x) / 100.0,
			"map": map,
		})
	};
	let trips = json!([
		["Horde", world(1411, 52.0, 43.0), world(1454, 50.0, 60.0), 10],
		["Horde", world(1413, 52.0, 30.0), world(1441, 40.0, 40.0), 30],
		["Alliance", world(1429, 42.0, 65.0), world(1453, 60.0, 60.0), 10],
		["Alliance", world(1426, 47.0, 52.0), world(1432, 35.0, 47.0), 18],
	]);
	let script = r#"
			assert(loadfile(__LOCAL__))("Polestar_Travel", {})
			local N = Polestar.Nav
			local list, crossings, open, chains = N.travel.CrossingCounts()
			local out = { covered = list, crossings = crossings, open = open, chains = chains, routes = {} }
			local trips = __TRIPS__
			local t0 = os.clock()
			for i, t in ipairs(trips) do
				local legs = N.PlanRoute({ c = t[2].c, wx = t[2].wx, wy = t[2].wy, map = t[2].map, faction = t[1] == "Horde" and 2 or 1,
					level = t[4], known = {}, target = { c = t[3].c, wx = t[3].wx, wy = t[3].wy, map = t[3].map, label = "Target" } })
				local r = {}
				for _, l in ipairs(legs or {}) do r[#r + 1] = l.label end
				out.routes[i] = r
			end
			out.ms = (os.clock() - t0) * 1000 / #trips
			emit(out)"#
		.replace("__LOCAL__", &lua_value(&json!(local.to_str().unwrap())))
		.replace("__TRIPS__", &lua_value(&trips));
	let out = run_raw(&script);
	assert_eq!(out["covered"], json!([0, 1]));
	let n = |k: &str| out[k].as_f64().unwrap_or(0.0);
	assert!(n("crossings") >= 40.0 && n("open") >= 8.0 && n("chains") >= 7.0, "{}", out);
	assert_eq!(out["routes"][0], json!(["Enter Orgrimmar", "Enter Orgrimmar", "Target"]));
	assert!(forge_addontest::is_match(forge_addontest::text(&out["routes"][1][0]), r"Thousand Needles"), "the first leg enters Thousand Needles: {}", out["routes"][1]);
	assert_eq!(out["routes"][2], json!(["Enter Stormwind City", "Enter Stormwind City", "Target"]));
	assert!(out["routes"][3].as_array().unwrap().iter().any(|l| forge_addontest::is_match(forge_addontest::text(l), r"Loch Modan")), "Dun Morogh -> Loch Modan crosses a tunnel: {}", out["routes"][3]);
	let ms = out["ms"].as_f64().unwrap();
	forge_addontest::assert_timing!(ms < 20.0, "a plan with crossings took {ms:.1} ms");
}

#[test]
fn a_start_already_past_a_crossing_s_near_end_walks_on_to_its_far_end_never_back() {
	let out = run(r#"
		local r = {}
		local ROAD = { id = "road", a = { map = 9002, c = 0, wx = 600, wy = 300, r = 15 }, b = { map = 9003, c = 0, wx = 600, wy = -300, r = 15 } }
		crossings({ crossings = { ROAD } })
		nav.place(-500, 500)                             -- West Vale, before the road
		target(-500, -500, "Kobolds")
		r.before = route()
		nav.place(600, 100)                              -- on the road: 200 yd past its West Vale end, still in West Vale
		target(-500, -500, "Kobolds")
		r.on = route()
		local legs = N.GetRoute()
		r.firstTo = { legs[1].to.wx, legs[1].to.wy, legs[1].radius, legs[1].waypoint }
		nav.place(300, 100)                              -- 300 yd off the road: not on it
		target(-500, -500, "Kobolds")
		local off = N.GetRoute()
		r.offTo = { off[1].to.wx, off[1].to.wy }
		emit(r)"#);
	assert_eq!(out["before"], json!(["walk|Walk to East Vale", "walk|Walk to East Vale", "walk|Kobolds"]));
	assert_eq!(out["on"], json!(["walk|Walk to East Vale", "walk|Kobolds"]), "straight on to the far end");
	assert_eq!(out["firstTo"], json!([600, -300, 15, true]));
	assert_eq!(out["offTo"], json!([600, 300]), "off the road the near end comes first, as before");
}

#[test]
fn skipping_a_crossing_s_near_end_walks_on_later_plans_near_the_crossing_walk_on_too_farther_off_the_near_end_comes_first_again() {
	let out = run(r#"
		local r, changes = {}, 0
		local ROAD = { id = "road", a = { map = 9002, c = 0, wx = 600, wy = 300, r = 15 }, b = { map = 9003, c = 0, wx = 600, wy = -300, r = 15 } }
		crossings({ crossings = { ROAD } })
		Polestar.On("ROUTE_CHANGED", function() changes = changes + 1 end)
		nav.place(-500, 500)
		target(-500, -500, "Kobolds")
		stub.advance(0.2)
		local c0 = changes
		N.travel.SkipLeg()
		stub.advance(1.2)
		r.replanned = changes - c0
		r.skip = route()
		local function first()
			local legs = N.GetRoute()
			return { legs[1].to.wx, legs[1].to.wy }
		end
		nav.place(450, 200)                              -- off the road, but nearer its far end than its ends are apart
		stub.fire("ZONE_CHANGED")
		r.near = first()
		nav.place(300, 500)                              -- elsewhere in West Vale, farther from the far end than that
		stub.fire("ZONE_CHANGED")
		r.far = first()
		nav.place(450, 200)
		target(-400, -500, "Elsewhere")                  -- another target: the near end counts again
		r.other = first()
		emit(r)"#);
	assert_eq!(out["replanned"], 0, "skipping the near end moves on without planning back to it");
	assert_eq!(out["skip"], json!(["walk|Walk to East Vale", "walk|Kobolds"]));
	assert_eq!(out["near"], json!([600, -300]), "near the crossing the skipped end stays skipped");
	assert_eq!(out["far"], json!([600, 300]), "far from it the skip never walks straight over the zone border");
	assert_eq!(out["other"], json!([600, 300]));
}

// #347: the player is in Thunder Bluff beside its flight master, with the flight to Camp Taurajo known. A taxi
// node assigned to Mulgore sends them through a city exit before walking back to the same flight master.
#[test]
fn thunder_bluff_to_camp_taurajo_walks_to_the_nearby_flight_master_without_leaving_the_city_347() {
	let legs = run_raw(
		r#"
			-- The report's map positions, converted through the shipped frames.
			local legs = Polestar.Nav.PlanRoute({
				c = 1, map = 1456,
				wx = -850 + (-1545.833 + 850) * 0.5434,
				wy = 516.667 + (-527.083 - 516.667) * 0.4384,
				target = {
					c = 1, map = 1413, label = "Accept Betrayal from Within",
					wx = 1612.5 + (-5143.75 - 1612.5) * 0.5926,
					wy = 2622.917 + (-7510.417 - 2622.917) * 0.4455,
				},
				faction = 2, level = 25, known = { [22] = true, [77] = true },
			})
			emit(legs)"#,
	);
	let pairs: Vec<Value> = legs.as_array().unwrap().iter().map(|l| json!([l["kind"], l["label"]])).collect();
	assert_eq!(Value::Array(pairs), json!([["walk", "Walk to the flight master"], ["fly", "Fly to Camp Taurajo"], ["walk", "Accept Betrayal from Within"]]));
	assert_eq!(legs[0]["to"]["id"], 22);
	assert_eq!(legs[0]["to"]["map"], 1456, "the flight master belongs to Thunder Bluff");
	assert!(legs[0]["seconds"].as_f64().unwrap() < 10.0, "the nearby flight master does not require a lift detour");
}

// #237: on the Gold Road north out of the Barrens the real crossing's two ends (Nav/TravelData.lua,
// carbonite-ashenvale--the-barrens) are about 510 yd apart. Past the Barrens end, a plan made again before the
// client says Ashenvale (a subzone change, or 50 yd walked once the plan is 30 s old) must keep heading north,
// not send the player back to the Barrens end.
#[test]
fn the_barrens_to_ashenvale_road_plans_made_between_the_crossing_s_ends_keep_heading_north_237() {
	let out = run_raw(
		r#"
			local N, nav = Polestar.Nav, stub.nav
			nav.faction, nav.level = "Horde", 25
			nav.maps[1413] = { name = "The Barrens", c = 1, top = 1612.5, bottom = -5143.75, left = 2622.917, right = -7510.417 }
			nav.maps[1440] = { name = "Ashenvale", c = 1, top = 4672.917, bottom = 829.167, left = 1700, right = -4066.667 }
			-- The client calls everything here the Barrens until the player is through.
			function nav.Compat.GetPlayerMapPosition()
				local p, b = nav.player, nav.maps[1413]
				return 1413, (p.wy - b.left) / (b.right - b.left) * 100, (p.wx - b.top) / (b.bottom - b.top) * 100
			end
			local function first()
				local legs, ci = N.GetRoute()
				local l = legs and legs[ci or 1]
				return l and { l.to.wx, l.to.wy } or nil
			end
			local r, back = {}, {}
			nav.place(500, -2290, 1)                         -- the Gold Road, south of the crossing
			N.SetTarget(1440, 68.60, 89.10, "Kadrak")       -- the report's waypoint
			local legs = N.GetRoute()
			local near, far = legs[1].to, legs[2].to
			r.ends = { legs[1].waypoint, legs[2].waypoint, math.floor(math.sqrt((far.wx - near.wx) ^ 2 + (far.wy - near.wy) ^ 2)) }
			-- Walk north up the road at running speed from the Barrens end, still in the Barrens.
			nav.place(near.wx - 5, near.wy, 1)
			stub.advance(0.2)
			stub.advance(1.2)
			for wx = near.wx, near.wx + 280, 7 do
				nav.place(wx, -2290, 1)
				stub.advance(1)
				local f = first()
				if f and f[1] == near.wx and f[2] == near.wy then back[#back + 1] = math.floor(wx) end
			end
			r.back = table.concat(back, ",")
			-- The report's spot: a subzone change there plans again.
			nav.place(1042, -2292, 1)
			stub.fire("ZONE_CHANGED")
			r.zone = first()
			r.far = { far.wx, far.wy }
			emit(r)"#,
	);
	assert_eq!(json!([out["ends"][0], out["ends"][1]]), json!([true, true]), "the route goes through the crossing");
	assert!(out["ends"][2].as_f64().unwrap() > 400.0, "the crossing's ends are far apart ({} yd)", out["ends"][2]);
	assert_eq!(out["back"], "", "walking north, no plan sends the player back to the Barrens end (the wx where one did)");
	assert_eq!(out["zone"], out["far"], "a subzone change between the ends keeps heading for the Ashenvale end");
}

// #1359: in the cave before Blackfathom Deeps the client puts the player on Kalimdor's map (1414), on no zone's.
// Zone frames are rectangles: that spot lies in Ashenvale's and in Felwood's, Felwood's the smaller, so the planner
// placed the player in Felwood, 46 yd from a Sapphire of Aku'Mai in Ashenvale, and sent them to Felwood's crossing or
// to hearth to Camp Taurajo. The client's zone under that spot of the continent map, else the walking maps' zone at
// it, places the player in Ashenvale: walks only. The real travel data (Nav/TravelData.lua) and the report's spot. That
// spot is at the top of the sunken ruins' pit, the Sapphire in the tunnels below: the walk goes by the approach chain
// down to them (`blackfathom-sunken-ruins`, "Follow the path"), then to the Sapphire.
#[test]
fn a_player_the_client_puts_on_the_continent_map_walks_in_the_zone_it_stands_in_not_the_smallest_frame_1359() {
	let out = run_raw(
		r#"
			local N, nav = Polestar.Nav, stub.nav
			nav.faction, nav.level = "Horde", 28
			nav.maps[1414] = { name = "Kalimdor", c = 1, top = 12799.9, bottom = -11733.3, left = 17066.6, right = -19733.2 }
			nav.maps[1440] = { name = "Ashenvale", c = 1, top = 4672.917, bottom = 829.167, left = 1700, right = -4066.667 }
			function nav.Compat.GetPlayerMapPosition()
				local p, b = nav.player, nav.maps[1414]
				return 1414, (p.wy - b.left) / (b.right - b.left) * 100, (p.wx - b.top) / (b.bottom - b.top) * 100
			end
			nav.items[6948], nav.bind = 1, "Camp Taurajo"
			local flags = Polestar.CharState().flags
			flags.taxi = { [22] = true, [23] = true, [25] = true, [58] = true, [77] = true }
			local function route()
				local legs, ci = N.GetRoute()
				local out = {}
				for i = ci or 1, legs and #legs or 0 do out[#out + 1] = legs[i].kind .. "|" .. legs[i].label end
				return out
			end
			local r = {}
			local _, wx, wy = nav.Compat.MapToWorld(1414, 43.99, 35.39)
			nav.place(wx, wy, 1)                              -- the report's /polestar where: map 1414 @43.99,35.39
			N.SetTarget(1440, 13.30, 12.80, "Sapphire")       -- the step's goal, 46 yd on
			r.frames = route()
			-- The walking maps' zone there (Polestar_Nav's zone field: Ashenvale's chunk).
			local zoneAt = N.danger.ZoneAt
			N.danger.ZoneAt = function(c) return c == 1 and 1440 or nil end
			stub.fire("ZONE_CHANGED")
			r.grid = route()
			N.danger.ZoneAt = zoneAt
			stub.fire("ZONE_CHANGED")
			r.again = route()
			-- The client's zone under that spot of Kalimdor's map.
			function C_Map.GetMapInfo(id) return { mapID = id, mapType = id == 1414 and 2 or 3 } end
			function C_Map.GetMapInfoAtPosition(id) if id == 1414 then return { mapID = 1440, mapType = 3 } end end
			stub.fire("ZONE_CHANGED")
			r.client = route()
			emit(r)"#,
	);
	let first = out["frames"][0].as_str().unwrap_or_default();
	assert!(first.starts_with("hearth|Hearth to Camp Taurajo"), "placed by the frames alone, as the report: Felwood ({first})");
	// Walks only, the last to the Sapphire: no hearth, no crossing into Felwood.
	let walks = |v: &Value| {
		let legs: Vec<&str> = v.as_array().map(|a| a.iter().filter_map(Value::as_str).collect()).unwrap_or_default();
		legs.last() == Some(&"walk|Sapphire") && legs.iter().all(|l| *l == "walk|Sapphire" || *l == "walk|Follow the path")
	};
	assert!(walks(&out["grid"]), "the walking maps' zone: Ashenvale, walks only: {}", out["grid"]);
	assert_eq!(out["again"], out["frames"], "the same plan without it");
	assert!(walks(&out["client"]), "the client's zone under the spot: Ashenvale, walks only: {}", out["client"]);
}

// #1359's sweep: other cave and dungeon spots a continent-map reading put in a neighbouring zone frame, each 40 yd
// from a guide goal (north of it), with the Hearthstone ready at the faction's capital and every flight known. By the
// frames alone the plans hearth, take the portal or fly; placed by the walking maps' zone or by the client's zone
// under the spot, each is one walk.
#[test]
fn cave_and_dungeon_spots_on_the_continent_map_walk_to_a_goal_40_yd_away_1359_sweep() {
	let out = run_raw(
		r#"
			local N, nav = Polestar.Nav, stub.nav
			nav.maps[1414] = { name = "Kalimdor", c = 1, top = 12799.9, bottom = -11733.3, left = 17066.6, right = -19733.2 }
			local CASES = {
				-- the Den Mother's cave, Darkshore (frames: Felwood)
				{ "Alliance", "Darnassus", 1439, 55.04, 33.34, { top = 8333.333, bottom = 3966.667, left = 2941.667, right = -3608.333 }, 20 },
				-- Dire Maul's entrance, Feralas (frames: Mulgore)
				{ "Horde", "Orgrimmar", 1444, 60.3, 30.2, { top = -2366.667, bottom = -7000, left = 5441.667, right = -1508.333 }, 60 },
				-- the Venture Co. mine by the centaurs, Mulgore (frames: Dustwallow Marsh)
				{ "Horde", "Orgrimmar", 1412, 61.19, 62.89, { top = -272.917, bottom = -3697.917, left = 2047.917, right = -3089.583 }, 12 },
				-- Zul'Farrak's entrance, Tanaris (frames: Un'Goro Crater)
				{ "Horde", "Orgrimmar", 1446, 38.7, 20, { top = -5875, bottom = -10475, left = -218.75, right = -7118.75 }, 48 },
			}
			function nav.Compat.GetPlayerMapPosition()
				local p, b = nav.player, nav.maps[1414]
				return 1414, (p.wy - b.left) / (b.right - b.left) * 100, (p.wx - b.top) / (b.bottom - b.top) * 100
			end
			local function route()
				local legs, ci = N.GetRoute()
				local out = {}
				for i = ci or 1, legs and #legs or 0 do out[#out + 1] = legs[i].kind .. "|" .. legs[i].label end
				return table.concat(out, " > ")
			end
			local zoneAt, here = N.danger.ZoneAt, nil
			function C_Map.GetMapInfo(id) return { mapID = id, mapType = id == 1414 and 2 or 3 } end
			function C_Map.GetMapInfoAtPosition(id) if id == 1414 and here then return { mapID = here, mapType = 3 } end end
			local r = {}
			for i, k in ipairs(CASES) do
				local faction, bind, map, x, y, f = k[1], k[2], k[3], k[4], k[5], k[6]
				nav.faction, nav.items[6948], nav.bind, nav.level = faction, 1, bind, k[7]
				local bit = faction == "Alliance" and 1 or 2
				local taxi = {}
				for _, n in ipairs(N.GetTravelData().taxi) do
					if not n.class and (n.faction == 3 or n.faction == bit) then taxi[n.id] = true end
				end
				Polestar.CharState().flags.taxi = taxi
				nav.maps[map] = { c = 1, top = f.top, bottom = f.bottom, left = f.left, right = f.right }
				local _, wx, wy = nav.Compat.MapToWorld(map, x, y)
				nav.place(wx + 40, wy, 1)
				here = nil
				N.SetTarget(map, x, y, "Goal " .. i)
				local got = { frames = route() }
				N.danger.ZoneAt = function(c) return c == 1 and map or nil end
				stub.fire("ZONE_CHANGED")
				got.grid = route()
				N.danger.ZoneAt, here = zoneAt, map
				stub.fire("ZONE_CHANGED")
				got.client = route()
				r[i] = got
			end
			emit(r)"#,
	);
	for (i, got) in out.as_array().unwrap().iter().enumerate() {
		let walk = format!("walk|Goal {}", i + 1);
		assert_ne!(got["frames"], walk.as_str(), "case {}: by the frames alone, not one walk", i + 1);
		assert_eq!(got["grid"], walk.as_str(), "case {}: the walking maps' zone", i + 1);
		assert_eq!(got["client"], walk.as_str(), "case {}: the client's zone under the spot", i + 1);
	}
}

// #1694: from the middle of the Badlands (50,50) to Kargath's flight master (Gorrik, 4.0,44.8), the walking engine
// measured the walk 2,188 yd along the road; the planner priced a walk to the Searing Gorge gate's Badlands end
// (1.09,62.92) straight (x1.25) and that end's walk on to Gorrik straight too, 300 yd: cheaper, so the arrow went
// to the gate first and on from there. A walk that stops at a crossing's end without crossing is the same walk
// past it: one walk. A target in Searing Gorge still goes through the gate.
#[test]
fn a_walk_never_stops_at_a_crossing_s_end_it_does_not_cross_kargath_from_the_badlands_1694() {
	let out = run_raw(
		r#"
			local N = Polestar.Nav
			local function plan(map, wx, wy, label)
				local legs = N.PlanRoute({ c = 0, map = 1418, wx = -6718.75, wy = -3322.9, faction = 2, level = 50, speed = 7,
					target = { c = 0, map = map, wx = wx, wy = wy, label = label },
					walkCost = function(_, _, _, start) if start then return 2188, 2188 end end })
				local out = {}
				for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind .. "|" .. l.label .. (l.crossing and ("|" .. l.crossing) or "") end
				return out
			end
			emit({
				kargath = plan(1418, -6632.5, -2178.67, "Gorrik"),
				gorge = plan(1427, -6843.75, -1884.8, "Searing Gorge"),
			})"#,
	);
	assert_eq!(out["kargath"], json!(["walk|Gorrik"]), "one walk, never by the gate");
	let gorge: Vec<&str> = out["gorge"].as_array().unwrap().iter().map(|l| l.as_str().unwrap()).collect();
	assert!(gorge.iter().any(|l| l.ends_with("|carbonite-searing-gorge--badlands")), "into Searing Gorge through the gate: {gorge:?}");
}

// #1694: the data lists Gorrik on the Badlands' map (4.0,44.8) and again on Searing Gorge's (83.2,35.8), the same
// spot; Nearby services took the Searing Gorge copy, and the planner walked a target on Searing Gorge's map
// through the gate into Searing Gorge and back. A target's zone is where the walking maps put its point: Kargath is
// in the Badlands, one walk. A city's map keeps its target, whatever they say under it: they put the Undercity's
// halls in Tirisfal, and a walk from Brill to Aelthalyste (Undercity 49.3,17.1) still goes in by the Undercity's way.
#[test]
fn a_target_on_the_next_zone_s_map_is_in_the_zone_the_walking_maps_put_it_in_a_city_s_stays_in_the_city_1694() {
	let out = run_raw(
		r#"
			local N = Polestar.Nav
			local zone
			N.danger.ZoneAt = function(c) return c == 0 and zone or nil end
			local function plan(from, map, wx, wy, label, cost)
				local legs = N.PlanRoute({ c = 0, map = from[1], wx = from[2], wy = from[3], faction = 2, level = 50, speed = 7,
					target = { c = 0, map = map, wx = wx, wy = wy, label = label },
					walkCost = cost and function(_, _, _, start) if start then return cost, cost end end or nil })
				local out = {}
				for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind .. "|" .. l.label .. (l.crossing and ("|" .. l.crossing) or "") end
				return out
			end
			local badlands, brill = { 1418, -6718.75, -3322.9 }, { 1420, 2252.9, 236.2 }
			local r = {}
			zone = 1418
			r.copy = plan(badlands, 1427, -6632.5, -2179.3, "Gorrik", 2188)
			zone = nil
			r.unknown = plan(badlands, 1427, -6632.5, -2179.3, "Gorrik", 2188)
			zone = 1420
			r.city = plan(brill, 1458, 1768.5, 400.2, "Aelthalyste")
			zone = nil
			r.cityPlain = plan(brill, 1458, 1768.5, 400.2, "Aelthalyste")
			emit(r)"#,
	);
	assert_eq!(out["copy"], json!(["walk|Gorrik"]), "the walking maps put it in the Badlands: one walk");
	let unknown: Vec<&str> = out["unknown"].as_array().unwrap().iter().map(|l| l.as_str().unwrap()).collect();
	assert!(unknown.iter().any(|l| l.ends_with("|carbonite-searing-gorge--badlands")), "without the walking maps, the map's zone: {unknown:?}");
	assert_eq!(out["city"], out["cityPlain"], "the Undercity's map keeps its target");
	assert_ne!(out["city"], json!(["walk|Aelthalyste"]), "into the Undercity by its way, not a walk to the ground above");
}

// #1918, #2208: the walking maps put Grenka Bloodscreech's mesa in Thousand Needles (26.5,55.5) in Un'Goro Crater
// (their zone field, from the client's area under each chunk), while the game's map there is Thousand Needles (every
// recorded kill of her). Un'Goro's map frame ends far south of her: the target stays in Thousand Needles, one walk
// from Freewind Post, and no leg names Un'Goro Crater. The Badlands case above (inside both frames) still moves.
#[test]
fn a_target_outside_the_zone_the_walking_maps_name_stays_on_its_map_grenka_1918() {
	let out = run_raw(
		r#"
			local N = Polestar.Nav
			local grenka = { -5594.7, -1599.3 }
			local zone
			N.danger.ZoneAt = function(c, x, y)
				if c ~= 1 then return nil end
				if math.abs(x - grenka[1]) < 60 and math.abs(y - grenka[2]) < 60 then return zone end
				return 1441
			end
			local function plan()
				local legs = N.PlanRoute({ c = 1, map = 1441, wx = -5433.3, wy = -2457.3, faction = 2, level = 40, speed = 7,
					target = { c = 1, map = 1441, wx = grenka[1], wy = grenka[2], label = "Grenka Bloodscreech" } })
				local out = {}
				for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind .. "|" .. l.label .. (l.crossing and ("|" .. l.crossing) or "") end
				return out
			end
			local r = {}
			zone = 1449
			r.ungoro = plan()
			zone = 1441
			r.plain = plan()
			emit(r)"#,
	);
	assert_eq!(out["plain"], json!(["walk|Grenka Bloodscreech"]), "in Thousand Needles: one walk");
	assert_eq!(out["ungoro"], out["plain"], "Un'Goro's frame ends south of her: the same walk, no Un'Goro leg");
}

// #3018 (Merkanex): the Damaged Chest in the Splithoof Crag cave (Thousand Needles 43.44,32.61) lies in the Barrens on
// the walking maps. From Freewind Post, whose walk into the cave the engine measured (1,000 cost, 663 yd: down the
// lift and through the cave), the plan went by the crossings into the Barrens and walked from the Great Lift's top
// straight into the cave, unmeasured: the zone lists hold no walk from Thousand Needles to a Barrens target. A walk the
// engine measured into the target competes whatever zones it crosses.
#[test]
fn a_measured_walk_into_the_target_competes_across_a_closed_zone_border_splithoof_3018() {
	let out = run_raw(
		r#"
			local N = Polestar.Nav
			local chest = { -4923.0, -2345.0 }
			N.danger.ZoneAt = function(c, x, y)
				if c ~= 1 then return nil end
				if math.abs(x - chest[1]) < 60 and math.abs(y - chest[2]) < 60 then return 1413 end
				return 1441
			end
			local function plan(measured)
				local legs = N.PlanRoute({ c = 1, map = 1441, wx = -5407.8, wy = -2414.2, z = 90, faction = 2, level = 31, speed = 7,
					target = { c = 1, map = 1441, wx = chest[1], wy = chest[2], z = -49.1, label = "Damaged Chest" },
					walkCost = measured and function(_, _, _, start) if start then return 1000, 663 end end or nil })
				local out = {}
				for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind .. "|" .. l.label end
				return out
			end
			emit({ measured = plan(true), estimate = plan(false) })"#,
	);
	assert_eq!(out["measured"], json!(["walk|Damaged Chest"]), "the measured walk from Freewind Post");
	assert_ne!(out["estimate"], out["measured"], "without a measure the crossings' way stays: the zone lists hold no straight walk");
}

// #1543's near walk (Nav.PlanRoute's p.nearWalk): a target within that many straight yards over a closed zone border
// is walked to straight; with p.nearProbe instead the planner only says it would be (nearProbe.yards) and plans the
// crossing's way. Beyond the reach, without either (an estimate; the live route with no walking engine to ask, as in
// this world), and into an area (ground no walk joins to its zone, #1761), the way goes through the crossing, as
// before #1543. Kobolds 200 yd east of the player, over the border; the gate 1100 yd north.
#[test]
fn the_near_walk_over_a_closed_zone_border_goes_only_within_its_reach_and_never_without_a_walking_engine_1543() {
	let out = run(r#"
		local function plan(nearWalk, probe)
			local legs = N.PlanRoute({ c = 0, wx = -500, wy = 100, map = 9002, faction = 1, level = nav.level, known = {}, nearWalk = nearWalk,
				nearProbe = probe, target = { c = 0, wx = -500, wy = -100, label = "Kobolds", map = 9003 } })
			if not legs then return "no route" end
			local out = {}
			for i, l in ipairs(legs) do out[i] = l.label end
			return out
		end
		crossings()
		local probe, far = { reach = 400 }, { reach = 150 }
		local r = { near = plan(400), short = plan(150), none = plan(nil), probed = plan(nil, probe), probedFar = plan(nil, far) }
		r.yards, r.farYards = probe.yards, far.yards or false
		nav.place(-500, 100)
		target(-500, -100, "Kobolds")
		r.live = route()
		N.RegisterTravelData({}, true)
		nav.useTravelWorld()
		crossings({ areas = { { id = "kobold-den", name = "Kobold Den", map = 9003, c = 0, top = -400, bottom = -600, left = -50, right = -150 } } })
		local den = { reach = 400 }
		r.area = plan(400)
		plan(nil, den)
		r.areaYards = den.yards or false
		emit(r)"#);
	assert_eq!(out["near"], json!(["Kobolds"]), "200 yd over the border, within its reach: the near walk");
	let gate = json!(["Through the gate to East Vale", "Through the gate to East Vale", "Kobolds"]);
	assert_eq!(out["short"], gate, "beyond its reach: through the gate");
	assert_eq!(out["none"], gate, "without p.nearWalk: through the gate");
	assert_eq!(out["probed"], gate, "p.nearProbe plans nothing through it: through the gate");
	assert_eq!(out["yards"], 200, "and says the near walk would be offered: 200 straight yards");
	assert_eq!((out["probedFar"].clone(), out["farYards"].clone()), (gate, json!(false)), "beyond the probe's reach: nothing to say");
	assert_eq!(out["live"], json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Kobolds"]), "the live route with no walking engine to ask: through the gate");
	assert_eq!(out["area"], "no route", "into an area no walk joins: never the near walk (and no other way in here)");
	assert_eq!(out["areaYards"], false, "nor probed");
}

// #3532: the cities whose floors only their lifts join are sided by height, as the walking maps side them (forge-nav
// f4/lifts.rs: below 7.45 in the Undercity, above 102 on Thunder Bluff's bluff, within 400 yd of a shaft), not by the
// client's map: it names the Undercity (1458) for the Ruins of Lordaeron's courtyard above it, and Thunder Bluff
// (1456) at the lifts' feet on Mulgore's ground, and the route sent a player at the foot of the north lift "to
// Mulgore" first. Without a height the map decides, as before; away from the shafts nothing changes. The player is
// sided only by the client's own height (sideZ), never by a followed floor: up from a lift, a floor seeded at the
// ground's height sent the plan back down and up the lift again and again.
#[test]
fn the_undercity_and_thunder_bluff_are_sided_by_height_near_their_lifts_not_by_the_clients_map_3532() {
	let out = run_raw(
		r#"
		local N = Polestar.Nav
		N.RegisterCrossings({ complete = true, crossings = {}, zones = {
			[1458] = { name = "Undercity", c = 0, top = 1877.945, bottom = 1237.841, left = 873.193, right = -86.182 },
			[1420] = { name = "Tirisfal Glades", c = 0, top = 3837.5, bottom = 825, left = 3033.333, right = -1485.417 },
			[1456] = { name = "Thunder Bluff", c = 1, top = -850, bottom = -1545.833, left = 516.667, right = -527.083 },
			[1412] = { name = "Mulgore", c = 1, top = 266.666, bottom = -3835.416, left = 2479.167, right = -3675 },
		} })
		local Z = N.travel.ZoneOf
		emit({
			courtyard = Z(1458, 0, 1807.5, 230.1, nil, 62),       -- the Ruins' courtyard over the city
			tradeQuarter = Z(1458, 0, 1559.2, 229.4, nil, -43),   -- down in the city
			ucNoHeight = Z(1458, 0, 1807.5, 230.1),               -- no height: the map
			liftFoot = Z(1456, 1, -1036.5, -53.1, nil, 69),       -- the north lift's foot, on Mulgore's ground
			bluff = Z(1456, 1, -1040.6, -49, nil, 140.7),         -- its top, on the bluff
			tbNoHeight = Z(1456, 1, -1036.5, -53.1),
			farMulgore = Z(1412, 1, -2300, -400, nil, 50),        -- far from the shafts: unchanged
			bluffFollowed = Z(1456, 1, -1040.6, -49, nil, 69, nil, false), -- the bluff, a followed floor of 69: the map
			footClient = Z(1456, 1, -1036.5, -53.1, nil, 140, nil, 69),   -- the client's 69 at the foot: Mulgore
		})"#,
	);
	assert_eq!(out["courtyard"], 1420, "the courtyard over the Undercity is outside it");
	assert_eq!(out["tradeQuarter"], 1458);
	assert_eq!(out["ucNoHeight"], 1458, "no height: the client's map, as before");
	assert_eq!(out["liftFoot"], 1412, "the lift's foot is on Mulgore's ground");
	assert_eq!(out["bluff"], 1456);
	assert_eq!(out["tbNoHeight"], 1456);
	assert_eq!(out["farMulgore"], 1412);
	assert_eq!(out["bluffFollowed"], 1456, "a followed floor never sides the player: the client's map");
	assert_eq!(out["footClient"], 1412, "the client's height sides the player");
}

// #6004 (Giribaldi_TTV): when the walking engine measures a direct swim/walk from the player to the target across a
// closed zone border (e.g. from Lordamere Lake or the Dawning Isles straight across to Tirisfal Glades), it must beat
// an all-foot detour through the zone crossings even when swimming inflates the direct router cost above the unmeasured
// straight-line estimate to the crossing. Estimates (no walkCost), portal-only areas, lift crossings and cheaper
// flights keep the existing routes.
#[test]
fn a_measured_swim_across_a_closed_border_beats_a_long_crossing_detour_6004() {
	let out = run(r#"
		crossings()
		local function labels(legs)
			if not legs then return "no route" end
			local out = {}
			for i, l in ipairs(legs) do out[i] = l.kind .. "|" .. l.label end
			return out
		end
		-- Start in West Field (9002) at (-500, 300), target across the border in East Vale (9003) at (-500, -300):
		-- 600 yd straight across water, while the road gate lies 1,100 yd north at (600, 0).
		-- Direct swim: 600 yd walked, 1,800 cost (swim = 3x). From the gate's far end: 1,200 yd.
		local function walkCost(_, wx, wy, start)
			if start then return 1800, 600 end
			return 1200, 1200
		end
		local r = {}
		r.swim = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = walkCost, target = { c = 0, wx = -500, wy = -300, label = "Across Lake", map = 9003 } }))
		r.estimate = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			target = { c = 0, wx = -500, wy = -300, label = "Across Lake", map = 9003 } }))
		-- A direct walk that goes through the gate (longer than raw crossing yards, even if shorter than WALK_DETOUR x1.25)
		-- keeps the crossing.
		r.longDirect = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = function(_, _, _, start) if start then return 2400, 2400 end return 1200, 1200 end,
			target = { c = 0, wx = -500, wy = -300, label = "Across Lake", map = 9003 } }))
		-- An on-the-way gate (start and target aligned with the crossing, e.g. Stormwind Trade District -> Gate -> Elwynn)
		-- keeps the crossing even if the measured path grazes the gate's radius a few yards shorter than the center.
		r.onTheWay = labels(N.PlanRoute({ c = 0, wx = 600, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = function(_, _, _, start) if start then return 595, 595 end return 280, 280 end,
			target = { c = 0, wx = 600, wy = -300, label = "Past Gate", map = 9003 } }))
		-- Into a portal-only area: never bypassed (the start's walkCost does not bypass the crossing into an area).
		N.RegisterTravelData({}, true)
		nav.useTravelWorld()
		crossings({ areas = { { id = "island-vault", name = "Vault", map = 9003, c = 0, top = -400, bottom = -600, left = -250, right = -350 } } })
		r.area = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = function(_, _, _, start) if start then return 1800, 600 end return nil end,
			target = { c = 0, wx = -500, wy = -300, label = "Vault", map = 9003 } }))
		-- A lift crossing (|za - zb| >= 20) is never bypassed even when directCost < dist[goal].
		N.RegisterTravelData({}, true)
		nav.useTravelWorld()
		N.RegisterCrossings({ complete = true, zones = ZONES, crossings = {
			{ id = "lift", a = { map = 9002, c = 0, wx = 600, wy = 20, z = 10, r = 15 },
				b = { map = 9003, c = 0, wx = 600, wy = -20, z = 90, r = 15 },
				ab = "Take the lift to East Vale" } } })
		r.lift = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = function(_, _, _, start) if start then return 600, 600 end return 1200, 1200 end,
			target = { c = 0, wx = -500, wy = -300, label = "Bluff", map = 9003 } }))
		-- Walk cost hooks (Travel.WalkCostHook) disable the cross-border direct bypass; an empty walkHooks table does not.
		N.RegisterTravelData({}, true)
		nav.useTravelWorld()
		crossings()
		r.withHook = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = walkCost, walkHooks = { function(_, cost) return cost end },
			target = { c = 0, wx = -500, wy = -300, label = "Across Lake", map = 9003 } }))
		r.emptyHooks = labels(N.PlanRoute({ c = 0, wx = -500, wy = 300, map = 9002, faction = 1, level = nav.level, known = {},
			walkCost = walkCost, walkHooks = {},
			target = { c = 0, wx = -500, wy = -300, label = "Across Lake", map = 9003 } }))
		emit(r)"#);
	assert_eq!(out["swim"], json!(["walk|Across Lake"]), "short direct swim beats the long crossing detour: {out}");
	assert_eq!(out["estimate"], json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Across Lake"]), "without a measure the crossing stays");
	assert_eq!(
		out["longDirect"],
		json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Across Lake"]),
		"when the direct walk is no shorter than the raw crossing yards, the crossing stays"
	);
	assert_eq!(out["onTheWay"], json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Past Gate"]), "an on-the-way crossing is never bypassed");
	assert_eq!(out["area"], "no route", "portal-only area is never bypassed");
	assert_eq!(
		out["lift"],
		json!(["walk|Take the lift to East Vale", "walk|Take the lift to East Vale", "walk|Bluff"]),
		"a lift crossing is never bypassed even when directCost < dist[goal]: {out}"
	);
	assert_eq!(
		out["withHook"],
		json!(["walk|Through the gate to East Vale", "walk|Through the gate to East Vale", "walk|Across Lake"]),
		"walkHooks disables the cross-border direct bypass: {out}"
	);
	assert_eq!(out["emptyHooks"], json!(["walk|Across Lake"]), "an empty walkHooks table still allows the cross-border direct bypass: {out}");
}

// #5852 (Femme, Tauren Shaman 13, 0.4.5): Perith Stormhoof (quest 98430 "The Longwalkers") stands inside Palemane
// Rock cave on Mulgore's map (1412 @ 33.08,65.84 live), whose underlying walking-map chunk is Shen'dralas (2652).
// Mulgore has no direct crossing into Shen'dralas (only a one-way drop 2652 -> 1412), so overriding 1412 with 2652
// sent level 13 players in Mulgore "Walk to Desolace -> Walk to Shen'dralas". A target on its own map stays on that
// map when there is no direct crossing from its map into the walking maps' zone.
#[test]
fn a_zone_edge_cave_whose_chunk_has_no_direct_crossing_stays_on_its_own_map_5852() {
	let out = run_raw(
		r#"
			local N = Polestar.Nav
			local perith = { -2775.4, 591.3 } -- Mulgore 33.08,65.84 live
			N.danger.ZoneAt = function(c, x, y)
				if c ~= 1 then return nil end
				if math.abs(x - perith[1]) < 80 and math.abs(y - perith[2]) < 80 then return 2652 end
				return 1412
			end
			local function plan(wx, wy)
				local legs = N.PlanRoute({ c = 1, map = 1412, wx = wx, wy = wy, faction = 2, level = 13, speed = 7, known = {},
					target = { c = 1, map = 1412, wx = perith[1], wy = perith[2], label = "Accept The Longwalkers" } })
				local out = {}
				for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind .. "|" .. l.label end
				return out
			end
			emit({
				zone = N.travel.ZoneOf(1412, 1, perith[1], perith[2], true),
				palemane = plan(-2740.0, 434.0),
				bloodhoof = plan(-2533.0, -267.0),
			})"#,
	);
	assert_eq!(out["zone"], 1412, "target stays in Mulgore when Mulgore has no direct crossing into Shen'dralas: {out}");
	assert_eq!(out["palemane"], json!(["walk|Accept The Longwalkers"]), "from Palemane Rock: direct walk, never Desolace");
	assert_eq!(out["bloodhoof"], json!(["walk|Accept The Longwalkers"]), "from Bloodhoof Village: direct walk, never Desolace");
}

// KEPT IN JS:
