//! Travel planner (addon/Polestar/Nav/Travel.lua): Dijkstra over walking, known flights, transports, the
//! Hearthstone and learned paths, and how the arrow follows the route. Runs the real Core/Init.lua + Nav/Nav.xml
//! against tests/lua/stub_nav.lua with a small fixture travel world (stub.nav.useTravelWorld).

use forge_addontest::{emitted, fake_locale, is_match, text, Addon, RunAddon};
use serde_json::{json, Value};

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
"#;

/// nav() loads no Core/Locale.lua, and Nav/Travel.lua reads its captions at load: the language folder is
/// asked for right after Core/Init.lua, where Locale.lua (before Nav in Core.xml) would have asked.
const ASK_FOR_THE_FOLDER: &str = r#"
do
	local load = loadfile
	function loadfile(file)
		local chunk, err = load(file)
		if not chunk or not file:match("[/\\]Polestar[/\\]Core[/\\]Init%.lua$") then return chunk, err end
		return function(...)
			chunk(...)
			C_AddOns.LoadAddOn("Polestar_" .. GetLocale())
		end
	end
end"#;

fn nav() -> Addon {
	Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])
}

// The character has opened a flight map on both of the travel world's continents (flags.taxiSeen): a flight master
// Polestar doesn't know there is one it lacks, as these tests were written for. The #1795 tests say otherwise.
fn run_with(script: &str, flight_yards: Option<i32>, before: String) -> Value {
	let yards = flight_yards.map_or_else(|| "nil".to_string(), |y| y.to_string());
	emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		before,
		addons: vec![nav()],
		login: true,
		script: format!("{PRELUDE}\nnav.faction = \"Alliance\"\nPolestar.CharState().flags.taxiSeen = {{ [0] = true, [1] = true }}\nnav.useTravelWorld({yards})\n{script}"),
		..Default::default()
	})
	.remove(0)
}

fn run(script: &str) -> Value {
	run_with(script, None, String::new())
}

// The addon's own travel data (Nav/TravelData.lua), no fixture world.
fn run_real(script: &str) -> Value {
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], addons: vec![nav()], login: true, script: format!("stub.nav.useGameGround()\n{script}"), ..Default::default() }).remove(0)
}

// Main, 2026-11-21, Fitz: "go back to our original danger pathing": every walk is planned, into Hillsbrad Fields and
// Stormwind too, as before 0.4.2 (0.4.2 refused both).
#[test]
fn every_walk_is_planned_alterac_hillsbrad_fields_and_into_stormwind_too() {
	let out = run_real(
		r#"
		local N = Polestar.Nav
		N.RegisterTravelData({}, true)
		local function walk(map, x, y, X, Y, side)
			local legs = N.PlanRoute({ c = 0, map = map, wx = x, wy = y, faction = side, level = 23, walkOnly = true,
				target = { c = 0, map = map, wx = X, wy = Y, label = "Destination" } })
			return legs and #legs == 1 and legs[1].kind == "walk" or false
		end
		emit({ alterac = walk(1416, 204.7, 262.5, 244.1, 221.9, 1),
			hordeFields = walk(1424, 0, -860, -373.3, 7.1, 2),
			hordeIntoCity = walk(1453, -8613.9, 1241.5, -8422.4, 551.8, 2),
			allianceFields = walk(1424, -318, 7, -373.3, 7.1, 1) })"#,
	);
	assert_eq!(out, json!({ "alterac": true, "hordeFields": true, "hordeIntoCity": true, "allianceFields": true }));
}

// Main, 2026-11-21, Fitz: "go back to our original danger pathing": the flight from Nethergarde crosses Stonard, and
// on foot the walks go through it too, as before 0.4.2 (0.4.2 refused every walk through the town).
#[test]
fn the_nethergarde_flight_and_its_walks_cross_stonard() {
	let out = run_real(
		r#"
		local N = Polestar.Nav
		local a, b, town = N.GetTaxiNode(45), N.GetTaxiNode(71), N.GetTaxiNode(56)
		local function trip(from, to, faction, level, foot)
			local legs = N.PlanRoute({ c = from.c, wx = from.wx, wy = from.wy, map = from.map, target = to,
				faction = faction, level = level, known = { [45] = true, [71] = true }, walkOnly = foot })
			local kinds = {}
			for _, leg in ipairs(legs or {}) do
				if leg.kind == "fly" then
					assert(leg.from.id == 45 and leg.to.id == 71 and leg.seconds == 210, "6251-yard flight")
				end
				kinds[#kinds + 1] = leg.kind
			end
			return table.concat(kinds, ",")
		end
		local out = { fly = trip(a, b, 1, 20), enemy = trip(a, b, 2, 60),
			boarding = trip(town, b, 1, 20), landing = trip(a, town, 1, 20), unknown = trip(a, b, 1, nil) }
		N.RegisterTravelData({}, true) -- leave only the straight walk; no alternate road or flight
		out.foot = trip(a, b, 1, 20, true)
		emit(out)"#,
	);
	assert_eq!(out["fly"], "fly,walk", "the flight crosses Stonard: {out}");
	assert_eq!(out["unknown"], "fly,walk", "with no level read too: {out}");
	assert_eq!(out["foot"], "walk", "on foot, the straight walk through the town: {out}");
	for k in ["enemy", "boarding", "landing"] {
		let kinds = out[k].as_str().unwrap_or("");
		assert!(!kinds.is_empty() && kinds.split(',').all(|l| l == "walk" || l == "fly"), "{k}: a route: {out}");
	}
}

// Main, 2026-11-21, Fitz: "go back to our original danger pathing": from Stonard, an Alliance player on a flight from
// Nethergarde is pointed at the flight master on foot, through the town, as before 0.4.2 (0.4.2: "unsafe").
#[test]
fn a_flight_instruction_points_at_its_flight_master_from_an_enemy_town_too() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		local a, b, town = N.GetTaxiNode(45), N.GetTaxiNode(71), N.GetTaxiNode(56)
		nav.faction = "Alliance"
		Polestar.CharState().flags.taxi = { [45] = true, [71] = true }
		Polestar.CharState().flags.taxiSeen = { [0] = true }
		nav.era[b.map] = { c = 0, top = -7031.25, bottom = -8983.333, left = -266.667, right = -3195.833 }
		local function stand(node)
			nav.place(node.wx, node.wy, node.c)
			function nav.Compat.GetPlayerMapPosition() return node.map, node.x, node.y end
		end
		stand(a)
		N.SetTarget(b.map, b.x, b.y, b.name, b.f)
		assert(N.GetRoute()[1].kind == "fly" and N.Sample() == "instruction")
		stand(town)
		local foot = N.Sample()
		nav.taxi = true
		emit({ foot, (N.Sample()) })"#,
	);
	assert_eq!(out, json!(["instruction", "taxi"]));
}

#[test]
fn coincident_docks_keep_their_own_source_floors_when_requesting_measured_walks() {
	let out = run(r#"
		local function dock(name, c, x, z)
			return { name, c, x, 0, c == 0 and 9000 or 9001, 50, 50, "e", nil, z }
		end
		N.RegisterTravelData({ taxi = {}, flights = {}, inns = {}, transports = {
			{ id = "lower", kind = "boat", faction = 1, ab = 20, ba = 20, waitA = 0, waitB = 0,
				a = dock("Lower", 0, 100, 5), b = dock("Across", 1, 0, 0) },
			{ id = "upper", kind = "boat", faction = 1, ab = 20, ba = 20, waitA = 0, waitB = 0,
				a = dock("Upper", 0, 100, 35), b = dock("Across", 1, 300, 0) } } }, true)
		local places, lookups = {}, {}
		local legs = N.PlanRoute({ c = 0, wx = 100, wy = 0, z = 12, faction = 1, level = 15,
			target = { c = 0, wx = 500, wy = 0, z = 14, label = "Testshire" }, places = places,
			walkCost = function(c, x, y, start, z)
				if x == 100 and y == 0 then lookups[#lookups + 1] = z or -1 end
			end })
		local origins = {}
		for _, p in ipairs(places) do
			if p.wx == 100 and p.wy == 0 then origins[#origins + 1] = p.z or -1 end
		end
		table.sort(origins); table.sort(lookups)
		emit({ origins, lookups, legs[1].from.z, legs[#legs].to.z })"#);
	assert_eq!(out, json!([[5, 12, 35], [5, 12, 35], 12, 14]));
}

#[test]
fn a_cached_flight_estimate_is_not_reused_after_releasing_as_a_ghost() {
	let out = run(r#"
		known(1, 2)
		nav.place(0, 600)
		local m, x, y = nav.mapPoint(0, -780)
		local to = { map = m, x = x, y = y }
		local alive = N.EstimateTravel(nil, to)
		function UnitIsGhost(unit) return unit == "player" end
		local ghost = N.EstimateTravel(nil, to)
		emit({ alive, ghost })"#);
	let flying = out[0].as_f64().unwrap();
	let walking = out[1].as_f64().unwrap();
	assert!(flying < walking / 2.0 && (walking - 1380.0 * 1.25 / 7.0).abs() < 2.0, "{out}");
}

#[test]
fn a_level_gap_alone_does_not_forbid_moonglade_ground_on_build_70532() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		before: "stub.clientBuild = \"70532\"".into(),
		addons: vec![nav()],
		script: r#"
			stub.nav.useGameGround()
			local N = Polestar.Nav
			for x = 7800, 7990, 5 do
				for y = -2675, -2410, 5 do
					assert(not N.danger.Blocked(1, x, y, x, y, "Alliance"), "outside the opposing settlement")
				end
			end
			local legs = N.PlanRoute({ c = 1, wx = 7800, wy = -2675, map = 1450, faction = 1, level = 12, walkOnly = true,
				target = { c = 1, wx = 7990, wy = -2410, map = 1450 } })
			emit(legs and #legs == 1 and legs[1].kind == "walk")"#
			.into(),
		..Default::default()
	});
	assert_eq!(out, vec![json!(true)]);
}

// Routing/Path.lua departs from TravelData's own places without terrain evidence (the walking maps lack Booty Bay's
// flight master platform, the Gnomeregan depot Scooty's Transpolyporter lands in, the tram's Stormwind platform):
// each of those is one, and a point a yard away is not.
#[test]
fn traveldatas_own_places_are_known_departures_a_yard_off_is_not() {
	let out = run_real(
		r#"
		local N, T = Polestar.Nav, Polestar.Nav.travel
		local data = N.GetTravelData()
		local function find(list, id) for _, t in ipairs(list) do if t.id == id then return t end end end
		local fm = N.GetTaxiNode(19) -- Booty Bay
		local portal = find(data.portals, "portal-gnomeregan").b
		local tram = find(data.transports, "tram-stormwind-ironforge").a
		local deck = find(data.transports, "boat-menethil-theramore").a.board
		local r = {}
		for name, p in pairs({ fm = fm, portal = portal, tram = tram, deck = deck }) do
			r[name] = { T.CuratedEnd(p.c, p.wx, p.wy), T.CuratedEnd(p.c, p.wx + 1, p.wy), T.CuratedEnd(1 - p.c, p.wx, p.wy) }
		end
		emit(r)"#,
	);
	let want = json!([true, false, false]);
	assert_eq!(out, json!({ "fm": want, "portal": want, "tram": want, "deck": want }));
}

// The enemy-town data was paired on builds 70532 and 70959; on any other client build (an older one, the next
// Forever patch) walks are planned as on 70532 (early 0.4.2 refused every walk there as unknown ground).
// Main, 2026-11-21, Fitz: "go back to our original danger pathing": a walk into an enemy capital is planned too.
#[test]
fn a_client_build_the_ground_data_was_not_paired_on_still_plans_walks() {
	for build in ["70338", "70959", "71000"] {
		let out = emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			before: format!("stub.clientBuild = \"{build}\""),
			addons: vec![nav()],
			login: true,
			script: r#"
				stub.nav.useGameGround()
				local N = Polestar.Nav
				N.RegisterTravelData({}, true)
				local function walk(map, x, y, X, Y, side)
					local legs = N.PlanRoute({ c = 0, map = map, wx = x, wy = y, faction = side, level = 23, walkOnly = true,
						target = { c = 0, map = map, wx = X, wy = Y, label = "Destination" } })
					return legs and #legs == 1 and legs[1].kind == "walk" or false
				end
				emit({ alterac = walk(1416, 204.7, 262.5, 244.1, 221.9, 1),
					hordeIntoCity = walk(1453, -8613.9, 1241.5, -8422.4, 551.8, 2) })"#
				.into(),
			..Default::default()
		});
		assert_eq!(out, vec![json!({ "alterac": true, "hordeIntoCity": true })], "client build {build}");
	}
}

#[test]
fn every_leg_caption_is_in_the_client_language_flight_boat_and_tram() {
	let out = run_with(
		r#"
		nav.place(0, 600)
		known(1, 2)
		target(0, -780, "Kobolds")
		local flying = route()
		nav.place(0, 0, 1)
		target(-800, 100, "Docks quest")
		local boat = route()
		N.RegisterTravelData({ build = "test", taxi = {}, flights = {}, inns = {},
			transports = { { id = "tram-test", kind = "tram", faction = 1, ab = 100, ba = 100, waitA = 30, waitB = 30,
				a = { "Northgate", 0, 900, 0, 9000, 50, 5 }, b = { "Southgate", 0, -900, 0, 9000, 50, 95 } } } }, true)
		nav.place(890, 0)
		target(-950, 0, "Nightbane Shadow Weavers")
		emit({ flying = flying, boat = boat, tram = route() })"#,
		None,
		fake_locale(
			"itIT",
			&[
				("Walk to the flight master", "Geh zum Flugmeister"),
				("Fly to %s", "Flieg nach %s"),
				("Walk to the boat", "Geh zum Schiff"),
				("Take the boat to %s", "Nimm das Schiff nach %s"),
				("Take the tram to %s", "Nimm die Tiefenbahn nach %s"),
			],
		) + ASK_FOR_THE_FOLDER,
	);
	assert_eq!(
		out,
		json!({
			"flying": ["walk|Geh zum Flugmeister", "fly|Flieg nach East Hold", "walk|Kobolds"],
			"boat": ["walk|Geh zum Schiff", "boat|Nimm das Schiff nach Testshire Docks", "walk|Docks quest"],
			"tram": ["tram|Nimm die Tiefenbahn nach Southgate", "walk|Nightbane Shadow Weavers"],
		})
	);
}

#[test]
fn takes_a_known_flight_over_a_long_walk_and_walks_when_no_flight_is_known() {
	let out = run(r#"
		nav.place(0, 600)                        -- 190 yd from West Hold
		known(1, 2)
		target(0, -780, "Kobolds")
		local flying = route()
		local legs = N.GetRoute()
		local total = legs[1].seconds + legs[1].rest
		known()
		target(0, -780, "Kobolds")
		emit({ flying = flying, total = total, walking = route() })"#);
	assert_eq!(out["flying"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]));
	assert!(out["total"].as_f64().unwrap() < 1380.0 / 7.0, "flying ({} s) beats walking 1380 yd", out["total"]);
	assert_eq!(out["walking"], json!(["walk|Kobolds"]));
}

// #1603: a walk the walking engine measured chooses by the router's cost, which prices a road at 0.8 of its yards;
// flights cost their real seconds. From West Hold to 20 yd past East Hold the flight takes 1700 / 30 + 2 s plus a
// 20 yd walk (~62 s), and its first hop costs 4 s more to plan (the take-off at the flight master, never its time).
// A 500 yd road walk (71 s, cost 57) walked before; a plan that only walks on a road's discount is planned again with
// measured walks at their yards and now flies. A 450 yd walk (64 s, 2 s slower than the flight) flew for 2 s; it now
// walks. A 400 yd walk up a slope (57 s, cost 74) still flies: the router's penalties count. Choices between walks
// (which landing, at the road's discount) stay the router's: nav-spf.rs's cost_and_yards_the_measure_s_cost_picks_the_landing.
#[test]
fn issue_1603_a_measured_road_walk_never_beats_a_faster_flight_and_a_near_tie_walks() {
	let out = run(r#"
		local function plan(yards, rate)
			local legs = N.PlanRoute({ c = 0, wx = 0, wy = 790, faction = 1, level = nav.level, known = { [1] = true, [2] = true }, speed = 7,
				target = { c = 0, wx = 0, wy = -820, label = "Kobolds" },
				walkCost = function(_, _, _, start) if start then return yards * rate, yards end end })
			local out = {}
			for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind .. "|" .. l.seconds end
			return out
		end
		emit({ road = plan(500, 0.8), tie = plan(450, 1), slope = plan(400, 1.3) })"#);
	assert_eq!(out["road"], json!(["fly|59", "walk|4"]));
	assert_eq!(out["tie"], json!(["walk|64"]));
	assert_eq!(out["slope"], json!(["fly|59", "walk|4"]));
}

// #3482 (Buzzbox 827 in Auberdine, 20 yd off on the pier no walk reaches): with no walk from the player to the target
// (the engine found none: noDirect), the player's straight walk was left out and a detour ending in a walk nobody
// measured won: by the flight master and a flight, its last walk priced straight from the landing. An unmeasured walk
// into the target now costs at least the player's own straight walk (x1.25), which is offered at that price: a goal
// 20 yd off is walked to; a far one is flown to only where the landing's walk into it was measured.
#[test]
fn with_no_walk_from_the_player_an_unmeasured_last_walk_never_beats_walking_straight_at_the_target_3482() {
	let out = run(r#"
		local function plan(from, to, landing)
			local legs = N.PlanRoute({ c = 0, wx = 0, wy = from, faction = 1, level = nav.level, known = { [1] = true, [2] = true }, speed = 7,
				target = { c = 0, wx = 0, wy = to, label = "Buzzbox" }, noDirect = true,
				walkCost = function(_, x, y, start)
					if start then return false end
					if landing and x == 0 and y == -800 then return landing, landing end
				end })
			local out = {}
			for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind end
			return table.concat(out, " ")
		end
		emit({ near = plan(600, 580), farMeasured = plan(700, -780, 20), farUnmeasured = plan(700, -780) })"#);
	assert_eq!(out["near"], "walk", "20 yd off: walked to, no detour");
	assert_eq!(out["farMeasured"], "walk fly walk", "a flight whose landing's walk in was measured still wins");
	assert_eq!(out["farUnmeasured"], "walk", "an unmeasured last walk never wins over walking at it");
}

// #2812: the search kept one arrival per place, and an arrival on foot may not walk on where the walk into it went
// (#1694). From a cliff top whose walk down the walking maps measure the long way round (5,000 yd), East Hold's flight
// master 150 yd off was reached on foot first, so a flight landing there later, which may walk on, was dropped as
// dearer: "teleport, fly, walk" was never found and the plan walked from the teleport's landing instead. Each place
// now keeps its arrivals by what they may do next.
#[test]
fn a_flight_master_first_reached_on_foot_still_takes_a_flight_s_landing_that_walks_on_2812() {
	let out = run(r#"
		local legs = N.PlanRoute({ c = 0, wx = 0, wy = -650, faction = 1, level = nav.level, known = { [1] = true, [2] = true }, speed = 7,
			target = { c = 0, wx = 0, wy = -1000, label = "Camp" },
			teleports = { { spell = 3561, name = "Teleport: West Hold", to = { c = 0, wx = 0, wy = 780 }, cast = 10, ready = 0 } },
			walkCost = function(_, _, _, start) if start then return 5000, 5000 end end })
		local out = {}
		for _, l in ipairs(legs or {}) do out[#out + 1] = l.kind end
		emit({ route = table.concat(out, " ") })"#);
	assert_eq!(out["route"], "teleport walk fly walk");
}

#[test]
fn never_flies_through_a_node_the_character_does_not_know_or_cannot_use() {
	let out = run(r#"
		nav.place(0, 790)
		known(1)                                  -- East Hold unknown
		target(0, -780)
		local unknownEnd = route()
		known(1, 3)                               -- Horde Roost "known" by an Alliance character
		target(500, -790)
		emit({ unknownEnd = unknownEnd, hordeNode = route() })"#);
	assert_eq!(out["unknownEnd"], json!(["walk|Target"]));
	assert_eq!(out["hordeNode"], json!(["walk|Target"]));
}

#[test]
fn crosses_continents_by_boat() {
	let out = run(r#"
		nav.place(0, 0, 1)                        -- Farland, continent 1
		target(-800, 100, "Docks quest")
		local legs = N.GetRoute()
		emit({ route = route(), to = { legs[2].to.name, legs[2].to.c }, boatSecs = legs[2].seconds })"#);
	assert_eq!(out["route"], json!(["walk|Walk to the boat", "boat|Take the boat to Testshire Docks", "walk|Docks quest"]));
	assert_eq!(out["to"], json!(["Testshire Docks", 0]));
	assert_eq!(out["boatSecs"], 90, "wait + ride");
}

// #1125 (Fitz, the Undercity's zeppelin tower): the board point has a height (the tower top, z 98.3) and the player's
// floor is unknown, so the walk to it ended only within 5 yards; at the spot Fitz calls exact, 6.6 yards from it, the
// ride never came up. At a dock the walk ends within its reach; the floor rule stays for other ends.
#[test]
fn at_a_zeppelin_tower_with_the_floor_unknown_the_ride_comes_up_within_the_walk_s_reach_1125() {
	let out = run(r#"
		N.RegisterTravelData({ build = "test", taxi = {}, flights = {}, inns = {},
			transports = {
				{ id = "zeppelin-test", kind = "zeppelin", faction = 3, ab = 60, ba = 60, waitA = 30, waitB = 30,
					a = { "Testshire Tower", 0, -900, 400, 9000, 30, 95, "l", nil, 98.3 }, b = { "Farland Tower", 1, 400, 200, 9001, 30, 10, "l", nil, 54.4 } },
			},
		}, true)
		local function at(dx)
			nav.place(-900 + dx, 400)
			N.SetTarget(9001, 50, 50, "Farland quest")
			N.Sample()
			return route()[1]
		end
		emit({ near = at(8), far = at(30) })"#);
	assert_eq!(out["near"], "zeppelin|Take the zeppelin to Farland Tower", "8 yd from the board point, floor unknown: the ride");
	assert!(out["far"].as_str().unwrap_or("").starts_with("walk|"), "30 yd off: still the walk there: {}", out["far"]);
}

// The Hearthstone's hour-long cooldown is spent once a trip is long enough for it to clearly pay (Fitz, #1096):
// a route hearths only when the way without it takes at least 3 minutes (Nav.HEARTH_MIN_TRIP) and hearthing
// saves at least 2 (Nav.HEARTH_MARGIN), after its cast and loading screen. The boat waits `wait` seconds.
#[test]
fn hearths_only_when_the_stone_is_ready_and_it_saves_a_long_haul() {
	let out = run(r#"
		local r = {}
		local function trip(noHearth)
			local m, x, y = nav.mapPoint(-520, -690)
			return math.floor(N.EstimateTravel(nil, { map = m, x = x, y = y }, nil, noHearth) + 0.5)
		end
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		nav.useTravelWorld(nil, 400)              -- a 12-minute trip without the Hearthstone
		nav.place(0, 0, 1)
		target(-520, -690, "Innkeeper quest")
		r.long = route()
		r.longTrip = trip(true)
		stub.advance(10)                          -- the client clock never reads 0
		nav.hearthCooldown = { GetTime(), 3600 }
		target(-520, -690, "Innkeeper quest")
		r.cooldown = route()
		nav.hearthCooldown = nil
		nav.useTravelWorld()                      -- the boat waits 30 s: about a 5-minute trip
		target(-520, -690, "Innkeeper quest")
		r.short = route()
		r.shortTrip = trip(true)
		nav.place(150, -690, 0)                   -- 670 yd from the target, the inn next to it: a 2-minute walk
		target(-520, -690, "Innkeeper quest")
		r.near = route()
		nav.items[6948] = nil
		nav.useTravelWorld(nil, 400)
		nav.place(0, 0, 1)
		target(-520, -690, "Innkeeper quest")
		r.noStone = route()[2]
		emit(r)"#);
	assert!(out["longTrip"].as_i64().unwrap() >= 600, "the long trip takes {} s", out["longTrip"]);
	assert_eq!(out["long"], json!(["hearth|Hearth to Testshire Inn: saves 10 min", "walk|Innkeeper quest"]));
	assert_eq!(out["cooldown"], json!(["walk|Walk to the boat", "boat|Take the boat to Testshire Docks", "walk|Innkeeper quest"]));
	let short = out["shortTrip"].as_i64().unwrap();
	assert!(short < 480 && short > 240, "the short trip takes {short} s");
	assert_eq!(out["short"], json!(["hearth|Hearth to Testshire Inn: saves 4 min", "walk|Innkeeper quest"]), "a 5-minute trip the hearth shortens by 4 takes it (#1096)");
	assert_eq!(out["near"], json!(["walk|Innkeeper quest"]));
	assert_eq!(out["noStone"], "boat|Take the boat to Testshire Docks");
}

// The hearth must save at least 2 minutes (Nav.HEARTH_MARGIN): a 4-minute trip with the target 560 yd (100 s)
// from the inn, 15 s for the cast, saves 119 s (walk, and the estimate weighs it the same way) or 121 s (hearth).
#[test]
fn a_hearth_that_saves_under_two_minutes_keeps_the_stone_and_one_that_saves_two_takes_it() {
	let out = run(r#"
		local function trip(noHearth)
			local m, x, y = nav.mapPoint(60, -700)
			return math.floor(N.EstimateTravel(nil, { map = m, x = x, y = y }, nil, noHearth) + 0.5)
		end
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		known()
		local r = {}
		nav.place(60, -700 + 234 * 5.6)           -- 1310.4 yd: 234 s on foot, 119 s more than the hearth's 115
		target(60, -700, "Past the inn")
		r.under, r.underTrip, r.underWith = route(), trip(true), trip(false)
		stub.advance(6)                           -- past the estimate cache (5 s, 25 yd cells)
		nav.place(60, -700 + 236 * 5.6)           -- 1321.6 yd: 236 s on foot, 121 s more
		target(60, -700, "Past the inn")
		r.over, r.overTrip = route(), trip(true)
		emit(r)"#);
	assert_eq!(out["underTrip"], 234);
	assert_eq!(out["under"], json!(["walk|Past the inn"]), "saves 119 s: keep the Hearthstone");
	assert_eq!(out["underWith"], out["underTrip"], "the estimate weighs the Hearthstone the same way");
	assert_eq!(out["overTrip"], 236);
	assert_eq!(out["over"], json!(["hearth|Hearth to Testshire Inn: saves 2 min", "walk|Past the inn"]), "saves 121 s: hearth");
}

// The trip must take at least 3 minutes (Nav.HEARTH_MIN_TRIP): the target 10 yd from the inn, a 179 s walk keeps the
// Hearthstone though the hearth would save over 2 minutes; a 181 s walk takes it.
#[test]
fn a_trip_under_three_minutes_keeps_the_stone_and_one_over_three_hearths() {
	let out = run(r#"
		local function trip(noHearth)
			local m, x, y = nav.mapPoint(-500, -690)
			return math.floor(N.EstimateTravel(nil, { map = m, x = x, y = y }, nil, noHearth) + 0.5)
		end
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		known()
		local r = {}
		nav.place(-500 + 179 * 5.6, -690)         -- 1002.4 yd: 179 s on foot
		target(-500, -690, "By the inn")
		r.under, r.underTrip = route(), trip(true)
		stub.advance(6)                           -- past the estimate cache (5 s, 25 yd cells)
		nav.place(-500 + 181 * 5.6, -690)         -- 1013.6 yd: 181 s on foot
		target(-500, -690, "By the inn")
		r.over, r.overTrip = route(), trip(true)
		emit(r)"#);
	assert_eq!(out["underTrip"], 179);
	assert_eq!(out["under"], json!(["walk|By the inn"]), "a 179 s trip keeps the Hearthstone");
	assert_eq!(out["overTrip"], 181);
	assert_eq!(out["over"], json!(["hearth|Hearth to Testshire Inn: saves 2 min", "walk|By the inn"]), "a 181 s trip hearths");
}

// #1915: a Hearthstone still cooling down counts with its wait, as a class teleport does (the wait plus the hearth
// against the walk and the boat). Ready in 5 s on a 12-minute haul, the plan hearths from the start, and when the
// stone comes off cooldown it stays (before, the plan took the boat and switched to the hearth halfway).
#[test]
fn a_hearthstone_ready_in_seconds_is_planned_from_the_start_and_stays_when_it_comes_off_cooldown_1915() {
	let out = run(r#"
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		nav.useTravelWorld(nil, 400)              -- a long haul: the Hearthstone pays
		stub.advance(10)
		nav.hearthCooldown = { GetTime(), 5 }
		nav.place(0, 0, 1)
		target(-520, -690, "Q")
		local before = route()[1]
		stub.advance(6.5)
		emit({ before = before, after = route()[1] })"#);
	assert_eq!(out["before"], "hearth|Hearth to Testshire Inn: saves 10 min", "its 5 s wait weighed from the start");
	assert_eq!(out["after"], out["before"], "off cooldown: the same way, no switch");
}

// #1915: on the 12-minute haul a Hearthstone ready in 5 minutes is waited for (5 min + the hearth, about 5 minutes
// sooner than the boat); one ready in 11 minutes is not (the wait, the hearth and its 2-minute margin take longer than
// the boat). The estimate weighs it the same way, and the hearth leg's time holds the wait.
#[test]
fn a_hearthstone_cooling_down_is_weighed_with_its_wait_like_a_class_teleport_1915() {
	let out = run(r#"
		local function trip(noHearth)
			local m, x, y = nav.mapPoint(-520, -690)
			return math.floor(N.EstimateTravel(nil, { map = m, x = x, y = y }, nil, noHearth) + 0.5)
		end
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		nav.useTravelWorld(nil, 400)
		nav.place(0, 0, 1)
		stub.advance(10)
		local r = {}
		nav.hearthCooldown = { GetTime(), 300 }
		target(-520, -690, "Q")
		r.soon, r.soonTrip, r.boatTrip = route(), trip(false), trip(true)
		local legs = N.GetRoute()
		r.soonLeg = legs and legs[1] and math.floor(legs[1].seconds + 0.5)
		stub.advance(6)                           -- past the estimate cache
		nav.hearthCooldown = { GetTime(), 660 }
		target(-520, -690, "Q")
		r.late, r.lateTrip = route(), trip(false)
		emit(r)"#);
	assert_eq!(out["soon"], json!(["hearth|Hearth to Testshire Inn: saves 5 min", "walk|Q"]), "ready in 5 min: wait for it");
	assert_eq!(out["soonLeg"], 315, "the hearth leg: its 300 s wait and the 15 s cast and loading screen");
	assert!(out["soonTrip"].as_i64().unwrap() < out["boatTrip"].as_i64().unwrap() - 120, "the estimate hearths too: {} s against {} s", out["soonTrip"], out["boatTrip"]);
	assert_eq!(out["late"], json!(["walk|Walk to the boat", "boat|Take the boat to Testshire Docks", "walk|Q"]), "ready in 11 min: the boat");
	assert_eq!(out["lateTrip"], out["boatTrip"], "the estimate takes the boat too");
}

// #1915: once the route hearths, it is not switched back and forth each time it is planned. 236 s from the target on
// foot, the hearth saves 121 s, over its 2-minute margin: hearth. Walked 6 s nearer it saves 115 s: a plan made now for
// a new target walks, but the route under way keeps the hearth while it saves any time; walked to 170 s, under the
// 3-minute trip, it walks.
#[test]
fn a_route_that_hearths_keeps_the_hearth_while_it_saves_any_time_and_never_flips_on_a_new_plan_1915() {
	let out = run(r#"
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		known()
		local r = {}
		nav.place(60, -700 + 236 * 5.6)           -- 236 s on foot, 121 s more than the hearth's 115
		target(60, -700, "Past the inn")
		r.start = route()
		nav.place(60, -700 + 230 * 5.6)           -- 230 s on foot: the hearth saves 115 s
		N.travel.Replan()
		r.held = route()
		target(60, -700, "Past the inn")           -- the same place as a new target: nothing to hold
		r.fresh = route()
		nav.place(60, -700 + 236 * 5.6)
		target(60, -700, "Past the inn")
		nav.place(60, -700 + 170 * 5.6)           -- 170 s on foot: under the 3-minute trip
		N.travel.Replan()
		r.short = route()
		emit(r)"#);
	assert_eq!(out["start"], json!(["hearth|Hearth to Testshire Inn: saves 2 min", "walk|Past the inn"]));
	assert_eq!(out["held"], json!(["hearth|Hearth to Testshire Inn: saves 1 min", "walk|Past the inn"]), "saves 115 s: the route under way keeps it");
	assert_eq!(out["fresh"], json!(["walk|Past the inn"]), "a new plan weighs the 2-minute margin");
	assert_eq!(out["short"], json!(["walk|Past the inn"]), "a 170 s trip keeps the Hearthstone");
}

// A hearth leg has no direction: the arrow's dial shows the Hearthstone glyph instead of an empty space above
// "Hearth to ...".
#[test]
fn a_hearth_instruction_shows_the_hearthstone_glyph_on_the_arrow_dial() {
	let out = run(r#"
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		nav.useTravelWorld(nil, 400)
		nav.place(0, 0, 1)
		target(-520, -690, "Innkeeper quest")
		stub.advance(0.2)
		emit({ A.GetMode(), A.distText:GetText(), A.dial:IsShown(), A.legIcon:IsShown(), (A.legIcon:GetTexture() or ""):match("[^\\]+$") })"#);
	assert_eq!(out, json!(["instruction", "Hearth to Testshire Inn: saves 10 min", true, true, "travel-hearth"]));
}

#[test]
fn learned_walking_paths_change_the_route() {
	let out = run_with(
		r#"
		nav.place(0, 790)
		known(1, 2)
		target(0, -790)
		local before = route()
		N.AddTravelPaths({ nodes = { 0, 0, 780, 0, 9000,  0, 0, 0, 0, 9000,  0, 0, -780, 0, 9000 } })
		N.AddTravelPaths({ edges = { 1, 2, 780, 2, 3, 780 } })
		target(0, -790)
		local legs = N.GetRoute()
		emit({ before = before, after = route(), secs = legs[1].seconds })"#,
		Some(7500),
		String::new(),
	);
	assert_eq!(out["before"], json!(["fly|Fly to East Hold", "walk|Target"]));
	assert_eq!(out["after"], json!(["walk|Target"]));
	assert!(out["secs"].as_f64().unwrap() < 1580.0 * 1.25 / 7.0, "the learned path ({} s) beats a straight-line estimate", out["secs"]);
}

#[test]
fn the_arrow_follows_the_legs_walk_act_at_the_flight_master_re_plan_on_landing() {
	let out = run(r#"
		Polestar.Set("nav.navRouting", false) -- direct compass between the test world's flight stops
		local r, changes = {}, 0
		Polestar.On("ROUTE_CHANGED", function() changes = changes + 1 end)
		known(1, 2)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		stub.advance(0.2)
		r.walk = { A.GetMode(), A.distText:GetText(), A.labelText:GetText(), A.etaText:GetText(), A.GetAngle() }
		nav.place(0, 785)                         -- at the flight master
		stub.advance(0.2)
		r.at = { A.GetMode(), A.distText:GetText(), A.labelText:GetText(), A.dial:IsShown(), (A.legIcon:GetTexture() or ""):match("[^\\]+$") }
		nav.taxi = true
		stub.advance(0.2)
		r.flying = A.frame:IsShown()
		nav.place(0, -795)
		nav.taxi = false
		stub.advance(1.2)                         -- landed: the ticker re-plans
		r.landed = { A.GetMode(), A.distText:GetText(), A.labelText:GetText() }
		r.route = route()
		r.changes = changes
		emit(r)"#);
	assert_eq!(out["walk"][0], "travel");
	assert_eq!(out["walk"][1], "190 yd");
	assert_eq!(out["walk"][2], "Walk to the flight master");
	assert!(is_match(text(&out["walk"][3]), r"^\d+:\d\d total$"));
	assert!((out["walk"][4].as_f64().unwrap().abs() - std::f64::consts::PI / 2.0).abs() < 1e-3, "points west at the flight master");
	assert_eq!(out["at"], json!(["instruction", "Fly to East Hold", "Kobolds", true, "travel-fly"]), "the dial shows the flight glyph");
	assert_eq!(out["flying"], false);
	assert_eq!(out["landed"], json!(["travel", "15 yd", "Kobolds"]));
	assert_eq!(out["route"], json!(["walk|Kobolds"]));
	assert!(out["changes"].as_f64().unwrap() >= 2.0, "ROUTE_CHANGED on plan and re-plan");
}

#[test]
fn named_flight_paths_follow_additions_and_replacements_of_travel_data() {
	let out = run(r#"
		local flags = Polestar.CharState().flags
		flags.fp = { ["WEST HOLD, TESTSHIRE"] = true }
		local function matches()
			flags.taxi = {}
			local found = N.GetKnownTaxiNodes()
			return { found[1] == true, found[4] == true, found[5] == true }
		end
		local function node(id)
			return { id, 0, 0, 790, 9000, 10.5, 50, 1, "West Hold, Testshire" }
		end
		local first = matches()
		N.RegisterTravelData({ taxi = { node(4) } })
		local appended = matches()
		N.RegisterTravelData({ taxi = { node(5) } }, true)
		emit({ first, appended, matches() })"#);
	assert_eq!(out, json!([[true, false, false], [true, true, false], [false, false, true]]));
}

#[test]
fn opening_the_flight_map_records_known_nodes_and_re_plans() {
	let out = run(r#"
		nav.place(0, 790)
		target(0, -780)
		local before = route()
		nav.taxiMap = { mapID = 1415, nodes = { 1, 2 } }
		stub.fire("TAXIMAP_OPENED", 1)
		local saved = Polestar.CharState().flags.taxi
		emit({ before = before, after = route(), saved = { saved[1] == true, saved[2] == true, saved[3] == true } })"#);
	assert_eq!(out["before"], json!(["walk|Target"]));
	assert_eq!(out["after"], json!(["fly|Fly to East Hold", "walk|Target"]));
	assert_eq!(out["saved"], json!([true, true, false]));
}

// #1795: Polestar knows a flight path only from a flight map (on Forever the world map's flight points mark none
// undiscovered), so on a continent where no flight map has opened yet for this character, a flight master it doesn't
// know may be one it has: Nav.UnknownTaxiOn (While-here's "Learn the flight path" lines) lists none there. A flight
// map on that continent lists every flight path the character has there: one it doesn't list is one it lacks, one it
// lists is known.
#[test]
fn flight_masters_not_known_count_as_missing_only_once_a_flight_map_opened_on_their_continent_1795() {
	let out = run(r#"
		Polestar.CharState().flags.taxiSeen = {}                    -- no flight map opened anywhere yet
		local function unknown()
			local ids = {}
			for _, node in ipairs(N.UnknownTaxiOn(0, {})) do ids[#ids + 1] = node.id end
			return table.concat(ids, ",")
		end
		local before = { unknown = unknown(), seen = N.GetTaxiSeen()[0] == true }
		nav.taxiMap = { mapID = 1415, nodes = { 1 } }               -- West Hold's flight map, without East Hold
		stub.fire("TAXIMAP_OPENED", 1)
		local scanned = { unknown = unknown(), seen = Polestar.CharState().flags.taxiSeen[0] == true }
		nav.taxiMap = { mapID = 1415, nodes = { 1, 2 } }
		stub.fire("TAXIMAP_OPENED", 1)
		emit({ before = before, scanned = scanned, listed = unknown() })"#);
	assert_eq!(out["before"], json!({ "unknown": "", "seen": false }), "no flight map yet: East Hold may be known");
	assert_eq!(out["scanned"], json!({ "unknown": "2", "seen": true }), "West Hold's map didn't list East Hold: missing");
	assert_eq!(out["listed"], json!(""), "listed: known (the Horde's roost is never one to learn)");
}

// Only a flight map marks a continent seen (#3632, #3062, "it keeps forgetting the person has a flight path"): a flight
// path known some other way (here West Hold, from a landing or a lost save restored in part) leaves the continent
// unseen, so East Hold is one the character may have, never one to walk to and learn. Until 0.4.3 the seen continents
// were made from the known nodes, and that one node made every other flight master there missing.
#[test]
fn a_continent_is_seen_only_once_a_flight_map_opened_there_not_from_a_node_known_otherwise_3632() {
	let run_saved = |saved: &str| -> Value {
		emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			addons: vec![nav()],
			saved: vec![("Polestar".into(), saved.into())],
			login: true,
			script: format!(
				"{PRELUDE}\nnav.faction = \"Alliance\"\nnav.useTravelWorld(nil)\n{}",
				r#"
				local ids = {}
				for _, node in ipairs(N.UnknownTaxiOn(0, {})) do ids[#ids + 1] = node.id end
				emit({ seen = N.GetTaxiSeen()[0] == true, unknown = table.concat(ids, ","), maybe = N.TaxiMaybe(2) })"#
			),
			..Default::default()
		})
		.remove(0)
	};
	assert_eq!(
		run_saved("PolestarCharDB = { schema = 1, flags = { taxi = { [1] = true } } }"),
		json!({ "seen": false, "unknown": "", "maybe": true }),
		"West Hold known without a flight map: East Hold may be known"
	);
	assert_eq!(
		run_saved("PolestarCharDB = { schema = 1, flags = { taxi = { [1] = true }, taxiSeen = { [0] = true } } }"),
		json!({ "seen": true, "unknown": "2", "maybe": false }),
		"a flight map opened there before: East Hold missing, as before"
	);
}

// A flight lands at a flight master the character has: known (Travel.Landed), whatever the saved data said.
#[test]
fn a_landing_marks_its_flight_master_known_3632() {
	let out = run(r#"
		known(1)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		nav.place(0, 790)
		nav.taxi = true
		stub.advance(1.5)
		nav.place(0, -795)
		nav.taxi = false
		stub.advance(1.5)
		emit({ east = Polestar.CharState().flags.taxi[2] == true })"#);
	assert_eq!(out["east"], true);
}

// The known flight paths live twice: in the character's saved data and account-wide by character
// (PolestarFlightsDB[<its GUID>], its own file). A lost or reset PolestarCharDB keeps them from the second copy, and a
// copy under the "Name-Realm" key of 0.4.3 and before is moved to the GUID's (#4647).
#[test]
fn the_known_flight_paths_survive_a_lost_character_save_from_the_account_wide_copy_3632() {
	let run_saved = |saved: &str| -> Value {
		emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			before: GUID.into(),
			addons: vec![nav()],
			saved: vec![("Polestar".into(), saved.into())],
			login: true,
			script: format!(
				"{PRELUDE}\nnav.faction = \"Alliance\"\nnav.useTravelWorld(nil)\n{}",
				r#"
				local flags = Polestar.CharState().flags
				local m = PolestarFlightsDB and PolestarFlightsDB[stub.guid]
				emit({ east = flags.taxi[2] == true, seen = flags.taxiSeen[0] == true, mirrored = m ~= nil and m.known == flags.taxi,
					byName = PolestarFlightsDB["Testchar-Test Realm"] ~= nil })"#
			),
		})
		.remove(0)
	};
	assert_eq!(
		run_saved(
			r#"PolestarCharDB = { schema = 1 }
PolestarFlightsDB = { ["Player-1-00000001"] = { known = { [2] = true }, seen = { [0] = true } } }"#
		),
		json!({ "east": true, "seen": true, "mirrored": true, "byName": false }),
		"the character's save lost: the account-wide copy fills it"
	);
	assert_eq!(
		run_saved(
			r#"PolestarCharDB = { schema = 1 }
PolestarFlightsDB = { ["Testchar-Test Realm"] = { known = { [2] = true }, seen = { [0] = true } } }"#
		),
		json!({ "east": true, "seen": true, "mirrored": true, "byName": false }),
		"a copy from before, by name: taken, and moved to the character's GUID"
	);
	assert_eq!(
		run_saved("PolestarCharDB = { schema = 1, flags = { taxi = { [2] = true } } }"),
		json!({ "east": true, "seen": false, "mirrored": true, "byName": false }),
		"no copy yet: made from the character's"
	);
}

// The character's GUID, the saved flight paths' owner (Travel.Mirror); stub_nav has none.
const GUID: &str = r#"stub.guid = "Player-1-00000001"
function UnitGUID(unit) if unit == "player" then return stub.guid end end"#;

// #4647 (Amar, Night Elf Warrior 14, 0.4.3.1): "Fly to Booty Bay" from Stormwind for a character who had neither
// flight path. The client gives a character made with a deleted one's name the old one's per-character saved file,
// and the account-wide copy of the known flight paths was kept by "Name-Realm", so both carried the old character's
// flight paths into the new one. Here the old character logs in (a flight path saved, a flight master's name in the
// Engine's list too), is deleted, and a new one with the same name and a new GUID logs in on the same files.
#[test]
fn a_new_character_with_a_deleted_ones_name_starts_with_none_of_its_flight_paths_4647() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		before: GUID.into(),
		addons: vec![nav()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, flags = { taxi = { [1] = true }, taxiSeen = { [0] = true }, fp = { ["East Hold, Testshire"] = true } } }"#.into())],
		login: true,
		script: format!(
			"{PRELUDE}\nnav.faction = \"Alliance\"\nnav.useTravelWorld(nil)\n{}",
			r#"
			local function state()
				local known = N.GetKnownTaxiNodes()
				return { west = known[1] == true, east = known[2] == true, seen = Polestar.CharState().flags.taxiSeen[0] == true }
			end
			local old = state()
			-- Deleted; a new character with the same name logs in on the same saved files.
			stub.guid = "Player-1-00000002"
			N.travel.Mirror()
			local new = state()
			-- What it learns from then on is its own, in both copies.
			Polestar.CharState().flags.taxi[2] = true
			N.travel.Mirror()
			local m = PolestarFlightsDB[stub.guid]
			emit({ old = old, new = new, learnt = m ~= nil and m.known[2] == true })"#
		),
	})
	.remove(0);
	assert_eq!(
		out,
		json!({ "old": { "west": true, "east": true, "seen": true }, "new": { "west": false, "east": false, "seen": false }, "learnt": true }),
		"the new character knows none of the old one's flight paths"
	);
}

// #4651 (RealMonk, Orc Hunter 52, 0.4.3.1): at Freewind Post, bound for Un'Goro Crater, the route rode through Tanaris
// though he knew Gadgetzan; his travel line ("Ride the elevator down 0:20 · Ride to Tanaris 4:44 · Ride to Tanaris
// 0:50 ...", "faster with the flight path at Cenarion Hold") is the plan after a flight to Gadgetzan and back with that
// target. Each flight left its departure behind (#1890), and landing back at Freewind Post brought only Freewind Post
// back (#4227), so Gadgetzan stayed out. Here: West Hold to East Hold and back, then the walk away from the flight
// master; the target is East Hold's Kobolds, which the route flew to from there before.
#[test]
fn back_where_the_trip_flew_from_the_route_flies_again_to_where_it_had_been_4651() {
	let out = run(r#"
		known(1, 2)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		local r = { start = route() }
		local function fly(from, to)
			nav.place(0, from)
			nav.taxi = true
			stub.advance(1.5)
			nav.place(0, to)
			nav.taxi = false
			stub.advance(1.5)
		end
		fly(790, -795)
		r.there = route()
		fly(-795, 790)
		nav.place(0, 600)
		N.travel.Replan()
		r.back = route()
		emit(r)"#);
	let flown = json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]);
	assert_eq!(out["start"], flown, "{out}");
	assert_eq!(out["there"], json!(["walk|Kobolds"]), "landed at East Hold: the Kobolds on foot, no flight back (#1890)");
	assert_eq!(out["back"], flown, "back at West Hold: the flight to East Hold again");
}

// #5001 (Feels, Skyborne Druid 54, 0.4.4.2): at Freewind Post, bound for Nazeer Bloodpike at Brackenwall Village, the
// route rode through the Barrens into Dustwallow Marsh though he knew Brackenwall's flight path ("Ride to The Barrens
// 0:04 · Ride to The Barrens 0:18 · Ride to Dustwallow Marsh 1:36 ..."). A flight away from Brackenwall with that target
// set leaves Brackenwall's flight master behind (#1890), and a flight master left behind was never flown to again for
// that target, the one the target stands by included. Here: the Kobolds by East Hold, the player's own flight from East
// Hold to West Hold, then the walk away from West Hold's flight master.
#[test]
fn the_flight_master_by_the_target_is_flown_to_again_after_a_flight_away_from_it_5001() {
	let out = run(r#"
		known(1, 2)
		nav.place(0, -700)
		target(0, -780, "Kobolds")
		local r = { start = route() }
		nav.place(0, -795)
		nav.taxi = true
		stub.advance(1.5)
		nav.place(0, 790)
		nav.taxi = false
		stub.advance(1.5)
		nav.place(0, 600)
		N.travel.Replan()
		r.away = route()
		emit(r)"#);
	assert_eq!(out["start"], json!(["walk|Kobolds"]), "{out}");
	assert_eq!(out["away"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]), "flown back to the Kobolds' own flight master, not walked: {out}");
}

// A flight map forgets a known flight path only where it proves it missing: a node one flight from one it lists, on its
// continent, that it doesn't list (#3290: known nodes were only ever added). The other faction's stays.
#[test]
fn a_flight_map_forgets_a_known_node_one_flight_from_a_listed_one_that_it_does_not_list_3290() {
	let out = run(r#"
		known(1, 2, 3)
		nav.taxiMap = { mapID = 1415, nodes = { 1 } }
		stub.fire("TAXIMAP_OPENED", 1)
		local t = Polestar.CharState().flags.taxi
		emit({ west = t[1] == true, east = t[2] == true, third = t[3] == true })"#);
	assert_eq!(out["west"], true);
	assert_eq!(out["east"], false, "one flight from West Hold, not listed: missing");
	assert_eq!(out["third"], true, "the Horde roost: not this character's, not the map's to say");
}

// A long walk a flight would beat with a flight path Polestar doesn't know of (a flight map opened there, East Hold not
// on it): the walk stands, and Nav.FlightHint names East Hold ("Faster if you have the flight path at East Hold").
#[test]
fn a_long_walk_a_flight_would_beat_names_the_flight_path_it_would_need() {
	let out = run(r#"
		known(1)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		local walk, hint = route(), N.FlightHint()
		known(1, 2)
		target(0, -780, "Kobolds")
		emit({ walk = walk, flown = route(), hint = hint and hint.name or false, after = N.FlightHint() and N.FlightHint().name or false })"#);
	assert_eq!(out["walk"], json!(["walk|Kobolds"]), "{out}");
	assert_eq!(out["flown"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]), "{out}");
	assert_eq!(out["hint"], "East Hold, Testshire", "{out}");
	assert_eq!(out["after"], false, "known: flown, no hint");
}

// #1795, the plan: on a continent where no flight map has opened yet for this character, a flight master Polestar
// doesn't know may be one the character learnt before Polestar ran. The plan flies there like a known one (each
// landing there costing 15 s more, never forbidden) and the leg says so (`maybe`); Auberdine to Astranaar is this,
// here West Hold to East Hold. Once a flight map has opened on that continent without East Hold, the character lacks
// it: walked, as before.
#[test]
fn an_unseen_continent_plans_a_flight_to_a_flight_master_the_player_may_have_1795() {
	let out = run(r#"
		local flags = Polestar.CharState().flags
		local function maybe()
			for _, l in ipairs(N.GetRoute() or {}) do if l.kind == "fly" then return l.maybe == true end end
			return false
		end
		known(1)
		flags.taxiSeen = {}
		nav.place(0, 600)                                          -- 190 yd from West Hold
		target(0, -780, "Kobolds")
		local r = { unseen = route(), maybe = maybe() }
		flags.taxiSeen = { [0] = true }
		target(0, -780, "Kobolds")
		r.seen = route()
		emit(r)"#);
	assert_eq!(out["unseen"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]));
	assert_eq!(out["maybe"], true, "the flight lands where the player may not have the flight path");
	assert_eq!(out["seen"], json!(["walk|Kobolds"]), "a flight map opened there without East Hold: walked");
}

// Fitz's example: on a continent no flight map has opened on, a flight master 50 yd away the character may never have
// visited and a goal 200 yd past another one: the plan walks the 50 yd, learns the flight path there (if it is new) and
// flies to the assumed one, never the 1,700 yd walk; the leg says to learn it. With the near one known: just the flight.
#[test]
fn an_unseen_continent_walks_to_the_near_flight_master_learns_it_and_flies_to_the_assumed_one() {
	let out = run(r#"
		local flags = Polestar.CharState().flags
		known()
		flags.taxiSeen = {}
		nav.place(0, 740)
		target(0, -1000, "Kobolds")
		local r = { fresh = route() }
		known(1)
		target(0, -1000, "Kobolds")
		r.startKnown = route()
		emit(r)"#);
	assert_eq!(out["fresh"], json!(["walk|Walk to the flight master", "fly|Learn the flight path at West Hold, then fly to East Hold", "walk|Kobolds"]), "{out}");
	assert_eq!(out["startKnown"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]), "{out}");
}

// The first flight map on that continent settles it, even when it adds no flight path: West Hold's map, without East
// Hold, turns the planned flight into the walk at once (recordTaxiMap reports the continent newly seen).
#[test]
fn the_first_flight_map_on_a_continent_settles_a_maybe_flight_1795() {
	let out = run(r#"
		known(1)
		Polestar.CharState().flags.taxiSeen = {}
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		local before = route()
		nav.taxiMap = { mapID = 1415, nodes = { 1 } }
		stub.fire("TAXIMAP_OPENED", 1)
		emit({ before = before, after = route() })"#);
	assert_eq!(out["before"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]));
	assert_eq!(out["after"], json!(["walk|Kobolds"]));
}

// Not a flight master in a zone far above the character: one whose zone's level range starts more than 5 levels above
// (this character is level 10) is not one it may have. Zone levels come from the Maps module (Maps/ZoneLevels.lua).
#[test]
fn a_flight_master_in_a_zone_far_above_the_character_is_not_one_it_may_have_1795() {
	let out = run(r#"
		known(1)
		Polestar.CharState().flags.taxiSeen = {}
		local zone = 30
		Polestar.Maps = { GetZoneLevels = function(map) if map == 9000 then return zone, zone + 10 end end }
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		local far = route()
		zone = 15
		target(0, -780, "Kobolds")
		emit({ far = far, near = route() })"#);
	assert_eq!(out["far"], json!(["walk|Kobolds"]), "a zone from level 30: never been there at 10");
	assert_eq!(out["near"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]), "from 15: maybe");
}

// A flight master on a continent no flight map has opened on is one the character may have (#1795) only where it has
// been: the flight master's spot explored on the world map (C_MapExplorationInfo). Never there, it can't have the
// flight path: the plan never flies there (it may still walk there, learn it and fly on), and a guide's flight to it
// is led as travel (Nav.TaxiMaybe false). Explored since (the next zone change asks again): flown as before.
#[test]
fn an_unseen_continent_flies_only_to_a_flight_master_where_the_character_has_been() {
	let out = run(r#"
		known(1)
		Polestar.CharState().flags.taxiSeen = {}
		nav.explored = { [9000] = function(x) return x < 50 end } -- the west of Testshire only: never at East Hold
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		local r = { never = route(), neverMaybe = N.TaxiMaybe(2) }
		nav.explored = { [9000] = true }
		stub.fire("ZONE_CHANGED")
		target(0, -780, "Kobolds")
		r.been, r.beenMaybe = route(), N.TaxiMaybe(2)
		emit(r)"#);
	assert_eq!(out["never"], json!(["walk|Kobolds"]), "never at East Hold: no flight there: {out}");
	assert_eq!(out["neverMaybe"], false, "{out}");
	assert_eq!(out["been"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]), "been there: maybe, flown: {out}");
	assert_eq!(out["beenMaybe"], true, "{out}");
}

// The report (Cozy Sleeping Bag, 0.4.4): an Alliance character with no flight paths, who had never opened a flight
// map in the Eastern Kingdoms, was sent from Stormwind by the tram to Ironforge to fly to Menethil Harbor. Never in
// the Wetlands, it can't have that flight path: no flight to Menethil. Explored there (a returning player whose flight
// paths were learnt before Polestar ran, #1795): flown, as before. Once a flight map has opened (Stormwind's, without
// Menethil Harbor), the real list: no flight there either. The shipped travel data.
#[test]
fn a_character_never_in_the_wetlands_is_not_flown_to_menethil_harbor() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.faction, nav.level = "Alliance", 20
		local flags = Polestar.CharState().flags
		flags.taxi, flags.taxiSeen = {}, {}
		nav.maps[1437] = { c = 0, left = -389.583, right = -4525, top = -2147.917, bottom = -4904.167, name = "Wetlands" }
		nav.maps[1429] = { c = 0, left = 1535.417, right = -1935.417, top = -7939.583, bottom = -10254.166, name = "Elwynn Forest" }
		nav.maps[1426] = { c = 0, left = 1802.083, right = -3122.917, top = -3877.083, bottom = -7160.417, name = "Dun Morogh" }
		nav.maps[1453] = { c = 0, left = 1722.92, right = -14.584, top = -7995.83, bottom = -9154.17, name = "Stormwind City" }
		local sw = nav.maps[1453]
		local px, py = -8830, 620 -- Stormwind's Trade District
		nav.place(px, py, 0)
		function nav.Compat.GetPlayerMapPosition()
			return 1453, (py - sw.left) / (sw.right - sw.left) * 100, (px - sw.top) / (sw.bottom - sw.top) * 100
		end
		local wl, tx, ty = nav.maps[1437], -3700, -900 -- in the Wetlands, east of Menethil Harbor
		local function plan()
			N.SetTarget(1437, (ty - wl.left) / (wl.right - wl.left) * 100, (tx - wl.top) / (wl.bottom - wl.top) * 100, "Menethil Harbor")
			local out = {}
			for _, l in ipairs(N.GetRoute() or {}) do
				if l.kind == "fly" then out[#out + 1] = "fly:" .. tostring(l.to and l.to.id) else out[#out + 1] = l.kind end
			end
			return table.concat(out, ",") .. ","
		end
		nav.explored = { [1429] = true, [1426] = true } -- Elwynn (Stormwind) and Dun Morogh (Ironforge), not the Wetlands
		local r = { never = plan() }
		nav.explored[1437] = true
		stub.fire("ZONE_CHANGED")
		r.been = plan()
		nav.taxiMap = { mapID = 1415, nodes = { 2 } }
		stub.fire("TAXIMAP_OPENED", 1)
		r.listed = plan()
		emit(r)"#,
	);
	let never = out["never"].as_str().unwrap_or("");
	assert!(!never.is_empty() && !never.contains("fly:7,"), "never in the Wetlands: no flight to Menethil Harbor (7): {out}");
	assert!(out["been"].as_str().unwrap_or("").contains("fly:7,"), "explored there: flown to Menethil Harbor: {out}");
	let listed = out["listed"].as_str().unwrap_or("");
	assert!(!listed.is_empty() && !listed.contains("fly:7,"), "Stormwind's flight map without it: not flown: {out}");
}

// A flight path learnt with the game's "New flight path discovered" (at its flight master, within 60 yd) is known:
// planned like one seen on a flight map.
#[test]
fn a_flight_path_learnt_by_the_new_flight_path_message_is_known() {
	let out = run(r#"
		ERR_NEWTAXIPATH = "New flight path discovered!"
		known(1)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		local before = route()
		nav.place(0, -770)                                         -- 30 yd from East Hold's flight master
		stub.fire("UI_INFO_MESSAGE", 0, ERR_NEWTAXIPATH)
		local learnt = Polestar.CharState().flags.taxi[2] == true
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		emit({ before = before, learnt = learnt, after = route() })"#);
	assert_eq!(out["before"], json!(["walk|Kobolds"]));
	assert_eq!(out["learnt"], true);
	assert_eq!(out["after"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Kobolds"]));
}

// A flight master the player stands next to (here 50 yd off) and hasn't learnt: talking to it learns it (10 s), so the
// plan starts the flight there, to a flight path it knows (#1174's rule, kept), and the flight leg says so.
#[test]
fn a_flight_starts_at_an_unlearnt_flight_master_the_player_stands_next_to() {
	let out = run(r#"
		known(2)
		nav.place(0, 740)                                          -- 50 yd from West Hold's flight master, not learnt
		target(0, -780, "Kobolds")
		emit(route())"#);
	assert_eq!(out, json!(["walk|Walk to the flight master", "fly|Learn the flight path at West Hold, then fly to East Hold", "walk|Kobolds"]));
}

// #1795, from a player's recording: a Horde Skyborne Druid at level 14 walked north from Camp Taurajo to the
// Crossroads, passing Camp Taurajo's flight master about 100 yd off without learning it (the flight map it opened at
// the Crossroads didn't list it), while it knew the Crossroads' flight path: about six minutes on foot. Learning Camp
// Taurajo's there (10 s) and flying takes about two: the plan walks to that flight master, and the flight leg says
// "Learn the flight path at Camp Taurajo, then fly to Crossroads". The real travel data; the recording's spots on the
// Barrens' map (1413), through the shipped frame: 43.50,58.43 and 51.67,30.96.
#[test]
fn walking_past_a_flight_master_not_learnt_to_near_a_known_one_learns_it_and_flies_1795() {
	let legs = run_real(
		r#"
		local legs = Polestar.Nav.PlanRoute({
			c = 1, map = 1413,
			wx = 1612.5 + (-5143.75 - 1612.5) * 0.5843,
			wy = 2622.917 + (-7510.417 - 2622.917) * 0.4350,
			target = {
				c = 1, map = 1413, label = "The Crossroads",
				wx = 1612.5 + (-5143.75 - 1612.5) * 0.3096,
				wy = 2622.917 + (-7510.417 - 2622.917) * 0.5167,
			},
			faction = 2, level = 23, known = { [22] = true, [23] = true, [25] = true },
		})
		emit(legs)"#,
	);
	let pairs: Vec<Value> = legs.as_array().unwrap().iter().map(|l| json!([l["kind"], l["label"]])).collect();
	assert_eq!(Value::Array(pairs), json!([["walk", "Walk to the flight master"], ["fly", "Learn the flight path at Camp Taurajo, then fly to Crossroads"], ["walk", "The Crossroads"]]));
	assert_eq!(legs[0]["to"]["id"], 77, "Camp Taurajo's flight master");
	let total = legs[0]["seconds"].as_f64().unwrap() + legs[0]["rest"].as_f64().unwrap();
	assert!(total < 180.0, "about two minutes, against six on foot ({total} s)");
}

// The shipped travel data. #2832 (Halambic): Farholde Keep's inn stood about 30 yd from Barracks Master Harlan
// (63.0,82.5 against his 64.58,84.13, where players bind), so the "Set your home" arrow led into the keep. #2830
// (Wolven): the Zephras Isle airship's Mulgore end stood at the ship's stop with no height, off the cliff, and the
// arrow went to the valley floor under the dock; it now stands on the dock (190), as the Dalaran end on its own (110).
#[test]
fn the_shipped_farholde_inn_stands_at_its_innkeeper_and_the_airship_ends_on_their_docks_2830_2832() {
	let out = run_real(
		r#"
		local T = Polestar.Nav.GetTravelData()
		local inn = Polestar.Nav.FindInn(257595)
		local ends = {}
		for _, t in ipairs(T.transports) do
			if t.id == "airship-zephras-mulgore" or t.id == "airship-zephras-dalaran" then ends[t.id] = { x = t.b.x, y = t.b.y, z = t.b.z } end
		end
		emit({ inn = { map = inn.map, x = inn.x, y = inn.y }, ends = ends })"#,
	);
	assert_eq!(out["inn"], json!({ "map": 2548, "x": 64.58, "y": 84.13 }), "at Barracks Master Harlan");
	assert_eq!(out["ends"]["airship-zephras-mulgore"], json!({ "x": 34.25, "y": 25.68, "z": 190 }), "on the Mulgore dock");
	assert_eq!(out["ends"]["airship-zephras-dalaran"], json!({ "x": 12.9, "y": 52.01, "z": 110 }), "on the Kirin Tor camp's dock");
}

#[test]
fn binding_at_an_innkeeper_teaches_nav_what_the_bind_location_means() {
	let out = run(r#"
		nav.items[6948] = 1
		nav.bind = "Lion's Den Tavern"              -- a name the data does not list
		nav.useTravelWorld(nil, 400)
		nav.place(0, 0, 1)
		target(-520, -690, "Q")
		local before = route()[1]
		nav.place(-505, -700, 0)                     -- standing at the innkeeper
		stub.fire("HEARTHSTONE_BOUND")
		nav.place(0, 0, 1)
		target(-520, -690, "Q")
		emit({ before = before, after = route()[1], learned = Polestar.CharState().flags.inn })"#);
	assert_eq!(out["before"], "walk|Walk to the boat");
	assert_eq!(out["after"], "hearth|Hearth to Lion's Den Tavern: saves 10 min");
	assert_eq!(out["learned"], json!({ "lion's den tavern": 900 }));
}

#[test]
fn changing_the_target_replans_and_turning_travel_off_preserves_the_players_walking_mode() {
	let out = run(r#"
		local r = {}
		known(1, 2)
		nav.place(0, 600)
		target(0, -780)
		r.first = #route()
		target(0, 500)
		r.second = route()
		target(0, -780)
		Polestar.Set("nav.travel", false)
		stub.advance(0.2)
		r.off = { N.GetRoute() == nil, A.GetMode(), A.labelText:GetText() }
		r.unmapped = { (N.Sample()) }
		Polestar.Set("nav.navRouting", false)
		stub.advance(0.2)
		local mode, _, _, north, west = N.Sample()
		r.compass = { N.GetRoute() == nil, mode, north, west }
		Polestar.Set("nav.travel", true)
		r.on = #route()
		emit(r)"#);
	assert_eq!(out["first"], 3);
	assert_eq!(out["second"], json!(["walk|Target"]));
	// #3409, Fitz's ruling: wherever no walk is found the arrow points straight, as before 0.4.2.
	assert_eq!(out["off"], json!([true, "travel", "Target"]));
	assert_eq!(out["unmapped"], json!(["travel"]), "turning off travel alone points straight, saying why");
	assert_eq!(out["compass"], json!([true, "travel", 0, -1380]), "the direct bearing is available when the player turns walking maps off too");
	assert_eq!(out["on"], 3);
}

#[test]
fn world_map_shows_the_final_target_pin_plus_the_route_waypoints() {
	let out = run(r#"
		known(1, 2)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		nav.showWorldMap(9000)
		local pins = nav.pins()
		local r = {}
		for _, pin in ipairs(pins) do
			local tip = nav.tooltipOf(pin)
			r[#r + 1] = { pin.data.layer.name, tip[1], tip[2] or false, math.floor(pin.width * 10 + 0.5) / 10 }
		end
		emit(r)"#);
	assert_eq!(out, json!([["nav.target", "Kobolds", "1380 yd", 22.4], ["nav.route", "Fly to East Hold", "Travel route, step 1/3", 13.5], ["nav.route", "Kobolds", "Travel route, step 2/3", 13.5],]));
}

// The route and the target are what a continent's map keeps (the dense layers leave it).
#[test]
fn a_continent_map_keeps_the_final_target_pin_and_the_route_waypoints() {
	let out = run(r#"
		known(1, 2)
		nav.place(0, 600)
		target(0, -780, "Kobolds")
		nav.maps[9010] = { c = 0, top = 3000, bottom = -3000, left = 3000, right = -3000, name = "Mainland" }
		C_Map.GetMapInfo = function(map) return { mapID = map, mapType = map == 9010 and 2 or 3 } end
		nav.showWorldMap(9010)
		local r = {}
		for _, pin in ipairs(nav.pins()) do
			local tip = nav.tooltipOf(pin)
			r[#r + 1] = pin.data.layer.name .. "|" .. tostring(tip[1]) .. "|" .. tostring(tip[2] or false)
		end
		table.sort(r)
		emit(r)"#);
	assert_eq!(out, json!(["nav.route|Fly to East Hold|Travel route, step 1/3", "nav.route|Kobolds|Travel route, step 2/3", "nav.target|Kobolds|1380 yd"]));
}

#[test]
fn estimatetravel_prices_trips_with_the_planner_caches_briefly_and_leaves_the_route_alone() {
	let out = run(r#"
		local r, changes = {}, 0
		Polestar.On("ROUTE_CHANGED", function() changes = changes + 1 end)
		nav.place(0, 600)
		local m, x, y = nav.mapPoint(0, -780)
		local far = { map = m, x = x, y = y }
		r.walking = N.EstimateTravel(nil, far)
		known(1, 2)
		r.cached = N.EstimateTravel(nil, far)          -- same start cell within 5 s: cached
		stub.advance(6)
		r.flying = N.EstimateTravel(nil, far)
		local fm, fx, fy = nav.mapPoint(0, 780)
		r.fromPoint = N.EstimateTravel({ map = fm, x = fx, y = fy }, far)
		r.crossSea = N.EstimateTravel(nil, { map = 9001, x = 50, y = 50 })
		r.unknownMap = N.EstimateTravel(nil, { map = 4242, x = 50, y = 50 })
		r.route = N.GetRoute() == nil
		r.changes = changes
		emit(r)"#);
	let walking = out["walking"].as_f64().unwrap();
	let flying = out["flying"].as_f64().unwrap();
	assert!((walking - (1380.0 * 1.25) / 7.0).abs() < 2.0, "walk estimate {walking}");
	assert_eq!(out["cached"], out["walking"]);
	assert!(flying < walking / 2.0, "known flight is cheaper ({flying} s)");
	assert!(out["fromPoint"].as_f64().unwrap() < flying, "from the flight master itself is quicker still");
	assert!(out["crossSea"].as_f64().unwrap() > 0.0, "the boat reaches the other continent");
	assert!(out["unknownMap"].is_null());
	assert_eq!(out["route"], true, "no route was planned");
	assert_eq!(out["changes"], 0, "no ROUTE_CHANGED");
}

#[test]
fn estimatetravel_stays_cheap_for_a_burst_of_candidates_on_the_real_network() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![nav()],
		login: true,
		script: r#"
			local N, nav = Polestar.Nav, stub.nav
			nav.useGameGround()
			nav.faction, nav.level = "Alliance", 25
			Polestar.RegisterMapFrames({ era = { [1436] = { c = 0, left = 3016.667, right = -483.333, top = -9400, bottom = -11733.333 },
				[1433] = { c = 0, left = -1570.833, right = -3741.667, top = -8575, bottom = -10022.916 } } })
			nav.place(-10500, 1046, 0)
			Polestar.CharState().flags.taxi = { [2] = true, [4] = true, [5] = true }
			local t0 = os.clock()
			local first
			for i = 1, 10 do
				local s = N.EstimateTravel(nil, { map = 1433, x = 20 + i, y = 44, f = "e" })
				first = first or s
			end
			emit({ ms = (os.clock() - t0) * 1000, first = first })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	let first = out["first"].as_f64().unwrap();
	let ms = out["ms"].as_f64().unwrap();
	assert!(first > 0.0 && first < 600.0, "Sentinel Hill -> Redridge by air: {first} s");
	forge_addontest::assert_timing!(ms < 200.0, "10 estimates took {ms:.1} ms");
}

#[test]
fn only_discovered_flight_masters_are_recorded_from_the_flight_map() {
	let out = run(r#"
		nav.place(0, 790)
		target(0, -780)
		-- Current (0) here, East Hold listed as Unreachable (2): a pass-through node, not discovered.
		nav.taxiMap = { mapID = 1415, nodes = { { 1, 0 }, { 2, 2 } } }
		stub.fire("TAXIMAP_OPENED", 1)
		local saved = Polestar.CharState().flags.taxi
		local r = { saved = { saved[1] == true, saved[2] == true }, route = route() }
		nav.taxiMap = { mapID = 1415, nodes = { { 1, 0 }, { 2, 1 } } }
		stub.fire("TAXIMAP_OPENED", 1)
		r.after = route()
		emit(r)"#);
	assert_eq!(out["saved"], json!([true, false]));
	assert_eq!(out["route"], json!(["walk|Target"]), "no flight to an undiscovered node");
	assert_eq!(out["after"], json!(["fly|Fly to East Hold", "walk|Target"]));
}

// The stone 100 s from ready at Farland Pier, the boat leaving in 30 s: the boat is the way (#1915: the wait, the
// hearth and its margin cost more). On the deck the stone comes off cooldown: no plan is made from there.
#[test]
fn the_hearthstone_coming_off_cooldown_mid_ride_does_not_re_plan_from_the_boat() {
	let out = run(r#"
		nav.items[6948] = 1
		nav.bind = "Testshire Inn"
		stub.advance(10)
		nav.hearthCooldown = { GetTime(), 100 }
		nav.useTravelWorld(nil, 30)
		nav.place(395, 0, 1)                             -- at Farland Pier
		target(-520, -690, "Q")
		stub.advance(0.2)
		local before = route()
		nav.place(200, 0, 1)                             -- sailing away from the pier
		stub.advance(105)                                -- the stone comes off cooldown on the way (at 110 s)
		emit({ before = before, during = route(), leg = (select(2, N.GetRoute())) })"#);
	assert_eq!(out["before"], json!(["boat|Take the boat to Testshire Docks", "walk|Q"]));
	assert_eq!(out["during"], out["before"], "still on the boat leg");
	assert_eq!(out["leg"], 1);
}

// Playtest: at Auberdine the walk to the boat ended at the ship's stop, in the water off the pier, and swam. An
// end with a board point (TravelData's 10th field, after the area: the deck, from the navigation grid) is the
// dock: the walk ends there, with its height, and boarding, leaving and arrival measure from it. The board
// points here lie 70 yd off their stops (real ones are 12-14 yd), past BOARD (60 yd), so measuring from the stop
// shows.
#[test]
fn a_boat_end_with_a_board_point_the_walk_ends_on_the_deck_and_arriving_there_boards() {
	let out = run(r#"
		N.RegisterTravelData({ build = "test", taxi = {}, flights = {}, inns = {},
			transports = { { id = "boat-test", kind = "boat", faction = 3, ab = 60, ba = 60, waitA = 30, waitB = 30,
				a = { "Testshire Docks", 0, -900, 0, 9000, 50, 95, "e", nil, { wx = -900, wy = 70, z = 5.9 } },
				b = { "Farland Pier", 1, 400, 0, 9001, 50, 10, "e", nil, { wx = 400, wy = 70, z = 4.5 } } } } }, true)
		local function at(p) return p and { p.c, p.wx, p.wy, p.z or "none" } end
		local r = {}
		nav.place(0, 0, 1)                               -- Farland, continent 1
		target(-800, 100, "Docks quest")
		stub.advance(0.2)
		local legs = N.GetRoute()
		r.route = route()
		r.walkTo, r.rideFrom, r.rideTo = at(legs[1].to), at(legs[2].from), at(legs[2].to)
		r.stop = at(N.GetTravelData().transports[1].b)
		nav.place(400, 70, 1)                            -- on the deck at the board point (70 yd from the stop)
		stub.advance(0.2)
		r.atDeck = { (select(2, N.GetRoute())), route()[1] }
		nav.place(250, 70, 1)                            -- sailing away: 150 yd from the deck
		stub.advance(0.2)
		stub.advance(1.2)
		r.sailing = { (select(2, N.GetRoute())), route()[1] }
		nav.place(-900, 70)                              -- landed on the Testshire deck
		stub.fire("ZONE_CHANGED_NEW_AREA")
		stub.advance(1.2)
		r.landed = route()
		emit(r)"#);
	assert_eq!(out["route"], json!(["walk|Walk to the boat", "boat|Take the boat to Testshire Docks", "walk|Docks quest"]));
	assert_eq!(out["walkTo"], json!([1, 400, 70, 4.5]), "the walk ends at the board point, with its height");
	assert_eq!(out["rideFrom"], json!([1, 400, 70, 4.5]), "the ride is boarded there");
	assert_eq!(out["rideTo"], json!([0, -900, 70, 5.9]), "and arrives at the far deck");
	assert_eq!(out["stop"], json!([1, 400, 0, "none"]), "the transport end stays the ship's stop");
	assert_eq!(out["atDeck"], json!([2, "boat|Take the boat to Testshire Docks"]), "at the deck: the ride");
	assert_eq!(out["sailing"], json!([2, "boat|Take the boat to Testshire Docks"]), "boarded at the deck: sailing away is the ride, no new plan");
	assert_eq!(out["landed"], json!(["walk|Docks quest"]));
}

// #3538: a boat, zeppelin or airship is ridden like a flight. Boarded at the deck, the leg reads "Take the boat to
// X" with the departure; once the ship is under way (off the deck, carried or past LEAVE) it reads "Riding the boat to
// X", the arrow aims at the far dock (not back at the one left), and the time left is the ride's own (60 s here) from
// there, its wait over. Walking about the deck before it leaves changes nothing.
#[test]
fn under_way_the_ride_says_where_it_goes_aims_at_the_far_dock_and_counts_the_ride_down_3538() {
	let out = run(r#"
		N.RegisterTravelData({ build = "test", taxi = {}, flights = {}, inns = {},
			transports = { { id = "boat-test", kind = "boat", faction = 3, ab = 60, ba = 60, waitA = 30, waitB = 30,
				a = { "Testshire Docks", 0, -900, 0, 9000, 50, 95, "e", nil, { wx = -900, wy = 70, z = 5.9 } },
				b = { "Farland Pier", 1, 400, 0, 9001, 50, 10, "e", nil, { wx = 400, wy = 70, z = 4.5 } } } } }, true)
		local T = N.travel
		local r = {}
		nav.place(0, 0, 1)
		target(-800, 100, "Docks quest")
		stub.advance(0.2)
		local function now()
			local mode, c, x, y = T.Aim(Polestar.Compat.GetPlayerWorldPosition())
			local legs, ci = N.GetRoute()
			return { ci, T.CurrentLabel(), mode, c, x, y, math.floor(T.Remaining() + 0.5) - legs[#legs].seconds }
		end
		nav.place(400, 70, 1)                            -- on the deck
		stub.advance(0.2)
		r.deck = now()
		nav.place(390, 100, 1)                           -- walking about the deck, 30 yd off: not under way
		stub.advance(0.2)
		r.about = now()
		nav.place(250, 70, 1)                            -- under way: 150 yd out
		stub.advance(1.2)
		r.underway = now()
		nav.place(-500, 70)                              -- the other continent, nearing Testshire
		stub.fire("ZONE_CHANGED_NEW_AREA")
		stub.advance(1.2)
		r.nearing = now()
		emit(r)"#);
	let label = |v: &Value| v[1].as_str().unwrap().split('\n').next().unwrap().to_string();
	assert_eq!(out["deck"][0], 2);
	assert_eq!(label(&out["deck"]), "Take the boat to Testshire Docks", "at the deck: take the boat");
	assert_eq!(json!([out["deck"][3], out["deck"][4], out["deck"][5]]), json!([1, 400, 70]), "the arrow at the deck boarded");
	assert_eq!(label(&out["about"]), "Take the boat to Testshire Docks", "about the deck: still waiting");
	assert_eq!(out["underway"][1], "Riding the boat to Testshire Docks");
	assert_eq!(json!([out["underway"][2], out["underway"][3], out["underway"][4], out["underway"][5]]), json!(["instruction", 0, -900, 70]), "the arrow at the far dock");
	let left = out["underway"][6].as_i64().unwrap();
	assert!((58..=60).contains(&left), "the ride's own 60 s from here, its wait over: {left}");
	assert_eq!(out["nearing"][1], "Riding the boat to Testshire Docks", "still the ride across the loading screen");
}

// Igotthis rode the Deeprun Tram toward Duskwood and the arrow vanished: the tram is a map of its own (Map 369,
// no UiMap), so the client gives no player position on the ride. The arrow keeps the ride's caption and glyph,
// and points again on arrival.
#[test]
fn on_the_tram_with_no_player_position_the_arrow_keeps_the_ride_caption_and_resumes_on_arrival() {
	let out = run(r#"
		Polestar.Set("nav.navRouting", false) -- no walking pack on the tram fixture's two streets
		N.RegisterTravelData({ build = "test", taxi = {}, flights = {}, inns = {},
			transports = { { id = "tram-test", kind = "tram", faction = 1, ab = 100, ba = 100, waitA = 30, waitB = 30,
				a = { "Northgate", 0, 900, 0, 9000, 50, 5 }, b = { "Southgate", 0, -900, 0, 9000, 50, 95 } } } }, true)
		local function snap()
			return { A.frame:IsShown(), A.GetMode() or "hidden", A.distText:GetText(), A.labelText:GetText(), A.dial:IsShown(),
				A.legIcon:IsShown(), (A.legIcon:GetTexture() or ""):match("[^\\]+$"), table.concat(route(), ", ") }
		end
		local r = {}
		nav.place(890, 0)                          -- at the Northgate door
		target(-950, 0, "Nightbane Shadow Weavers")
		stub.advance(0.2); r.door = snap()
		nav.player = nil                           -- through the portal: no position on the ride
		stub.fire("ZONE_CHANGED_NEW_AREA")
		stub.advance(1.2); r.riding = snap()
		stub.advance(60); r.later = snap()
		nav.place(-895, 0)                         -- out at Southgate
		stub.fire("ZONE_CHANGED_NEW_AREA")
		stub.advance(1.2); r.arrived = snap()
		emit(r)"#);
	let ride = json!([true, "instruction", "Take the tram to Southgate", "Nightbane Shadow Weavers", true, true, "travel-tram", "tram|Take the tram to Southgate, walk|Nightbane Shadow Weavers"]);
	assert_eq!(out["door"], ride);
	assert_eq!(out["riding"], ride, "the ride keeps its caption with no position");
	assert_eq!(out["later"], ride);
	assert_eq!(out["arrived"], json!([true, "travel", "55 yd", "Nightbane Shadow Weavers", true, false, "travel-tram", "walk|Nightbane Shadow Weavers"]));
}

#[test]
fn walk_legs_are_priced_unmounted_so_a_fast_mount_never_swaps_a_flight_for_a_straight_swim() {
	let out = run_with(
		r#"
		known(1, 2)
		nav.place(0, 600)
		nav.runSpeed = 7
		target(0, -780)
		local foot = route()
		nav.runSpeed = 14                                -- mounted
		target(0, -780)
		emit({ foot = foot, mounted = route() })"#,
		Some(4000),
		String::new(),
	);
	assert_eq!(out["foot"], json!(["walk|Walk to the flight master", "fly|Fly to East Hold", "walk|Target"]));
	assert_eq!(out["mounted"], out["foot"]);
}

#[test]
fn estimatetravel_takes_a_live_frame_start_and_an_era_frame_destination_on_a_re_framed_map() {
	let out = run(r#"
		-- Map 9000's Era frame is shifted from the live one (like Mulgore 1412).
		Polestar.RegisterMapFrames({ era = { [9000] = { c = 0, top = 1030, bottom = -970, left = 960, right = -1040 } } })
		nav.place(0, 0)
		local fm, fx, fy = nav.mapPoint(0, 0)            -- the player's live map position, no f
		local here = { map = fm, x = fx, y = fy }
		-- Era (50, 50) is world (30, -40): 50 yd away; the same numbers in the live frame are 0 yd away.
		local era = N.EstimateTravel(here, { map = 9000, x = 50, y = 50, f = "e" })
		local live = N.EstimateTravel(here, { map = 9000, x = 50, y = 50 })
		local ok, bad = pcall(N.EstimateTravel, here, { map = 4242, x = 1, y = 1, f = "e" })
		emit({ era = era, live = live, ok = ok, bad = bad == nil })"#);
	let era = out["era"].as_f64().unwrap();
	let live = out["live"].as_f64().unwrap();
	assert!((era - (50.0 * 1.25) / 7.0).abs() < 1.5, "era estimate {era}");
	assert!(live <= 1.0, "live estimate {live}");
	assert_eq!(json!([out["ok"], out["bad"]]), json!([true, true]));
}

#[test]
fn a_class_flight_node_flies_that_class_alone_with_no_path_learnt() {
	// Nighthaven (TaxiNodes 62/63): Bunthen Plainswind and Silva Fil'naveth fly Druids out of Moonglade.
	// A Warrior is never routed through it; a Druid flies from it without learning it.
	let out = run(r#"
		N.RegisterTravelData({ build = "test",
			taxi = {
				{ 2, 0, 0, -800, 9000, 90, 50, 1, "East Hold, Testshire" },
				{ 4, 0, 0, 590, 9000, 12, 50, 3, "Nighthaven, Testshire", "DRUID" },
			},
			flights = { 4, 2, 1400 }, inns = {} }, true)
		nav.place(0, 600)
		known(2)
		nav.class = "WARRIOR"
		target(0, -780, "Kobolds")
		local warrior = route()
		nav.class = "DRUID"
		target(0, -780, "Kobolds")
		emit({ warrior = warrior, druid = route() })"#);
	assert_eq!(out["warrior"], json!(["walk|Kobolds"]));
	assert!(out["druid"].as_array().unwrap().iter().any(|l| l.as_str().is_some_and(|s| s.starts_with("fly|"))), "{}", out["druid"]);
}

// The live route's walks are timed at the character's own ground speed (Travel.GroundSpeed): mounted, a way with
// more riding is no dearer than it is. cjtylr (#3913, Human Hunter 53, Farholde Keep known): from Stormwind's Trade
// District to Fizzledowser in Gadgetzan the arrow flew to Booty Bay for the boat to Ratchet and the flight on, though
// on a mount the flight to Farholde Keep, the ride to Powderfuse Port and the boat to Steamwheedle Port is two minutes
// sooner; every walk was timed as if run.
#[test]
fn a_mounted_character_is_routed_by_its_mount_speed_stormwind_to_gadgetzan() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.faction, nav.level = "Alliance", 53
		local flags = Polestar.CharState().flags
		flags.taxi, flags.taxiSeen = {}, { [0] = true, [1] = true }
		for _, node in ipairs(N.GetTravelData().taxi) do
			if not node.class and (node.faction == 1 or node.faction == 3) then flags.taxi[node.id] = true end
		end
		-- Fizzledowser (npc 7724) at Tanaris 50.18, 27.49; the player in the Trade District, Stormwind 71.06, 72.50.
		nav.era[1446] = { c = 1, top = -5875, bottom = -10475, left = -218.75, right = -7118.75 }
		nav.place(-8835.6, 488.2, 0)
		function nav.Compat.GetPlayerMapPosition() return 1453, 71.06, 72.5 end
		local function way(rank)
			function nav.Compat.GetSkillRank(line) if line == 762 and rank > 0 then return rank, rank end end
			N.SetTarget(1446, 50.18, 27.49, "Fizzledowser", "e")
			N.travel.Replan()
			local out = {}
			for _, leg in ipairs(N.GetRoute() or {}) do
				out[#out + 1] = leg.kind .. (leg.kind == "fly" and ">" .. leg.to.id or leg.kind == "boat" and ">" .. leg.transport.id or "")
			end
			return table.concat(out, ",")
		end
		emit({ foot = way(0), apprentice = way(75), journeyman = way(150) })"#,
	);
	assert_eq!(out["foot"], "walk,fly>19,walk,boat>boat-bootybay-ratchet,walk,fly>39,walk", "on foot, as before: {out}");
	for k in ["apprentice", "journeyman"] {
		assert_eq!(out[k], "walk,fly>3276,walk,boat>boat-tanaris-powderfuse,walk", "{k}: by Farholde Keep: {out}");
	}
}

// #5358, #5152, #4996: at Sanath Lim-yo's camp, 345 yd under Archmage Xylem on his plateau, the route took Sanath's
// teleport, then dropped it for the straight walk up the cliffs once the walk from the teleport's landing was measured
// along its path (456 yd: the straight line from Sanath, 421 yd x1.25 though no walk climbs it, priced lower). The
// arrow's search finds no walk from the camp to Xylem; now that answer is heard (Walk.lua) and stands within 50 yd of
// where it was asked, so the straight line weighs three times its cost against a way whose walk in was measured: the
// teleport. 60 yd off the straight walk is offered again until the arrow searches from there and finds none again.
#[test]
fn near_a_target_no_walk_reaches_the_arrows_search_stands_sanath_lim_yos_teleport_to_xylem_5358() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.faction, nav.level = "Horde", 54
		Polestar.CharState().flags.taxiSeen = { [0] = true, [1] = true }
		nav.maps[1447] = { c = 1, top = 5341.667, bottom = 1960.417, left = -3277.083, right = -8347.916 }
		nav.place(3650.4, -4705, 1)
		function nav.Compat.GetPlayerMapPosition() return 1447, 28.16, 50.02 end
		N.SetTarget(1447, 29.27, 40.26, "Archmage Xylem")
		local function kinds()
			local out = {}
			for _, leg in ipairs(N.GetRoute() or {}) do out[#out + 1] = leg.kind end
			return table.concat(out, ",")
		end
		N.travel.Replan()
		local first = kinds()
		-- The walk from the teleport's landing, measured along its path (Travel.WalkPriced after pricePaths).
		N.travel.NoteWalk(1, 3778, -4612, 456)
		N.travel.Replan()
		local priced = kinds()
		local tc, tx, ty = N.GetTargetWorld()
		N.travel.WalkUnreachable(tc, tx, ty)
		local none = kinds()
		nav.place(3650.4, -4645, 1)
		N.travel.Replan()
		local away = kinds()
		N.travel.WalkUnreachable(tc, tx, ty)
		emit({ first = first, priced = priced, none = none, away = away, again = kinds() })"#,
	);
	assert!(out["first"].as_str().unwrap_or("").contains("portal"), "the teleport at first: {out}");
	assert_eq!(out["priced"], "walk", "the landing's walk measured: the straight line wins, as in game: {out}");
	assert!(out["none"].as_str().unwrap_or("").contains("portal"), "no walk found: Sanath's teleport: {out}");
	assert_eq!(out["away"], "walk", "60 yd off, the straight walk until the arrow asks from there: {out}");
	assert!(out["again"].as_str().unwrap_or("").contains("portal"), "none from there either: the teleport: {out}");
}

// xaring (#3920, Tauren Druid 58, every flight path known): from Moonglade to Mourning's Rest in Mount Hyjal the
// arrow walked, 24 minutes, though Faustron's flight to the Tainted Foothills takes 11. Mount Hyjal had no crossing
// data, so a walk into it went straight from anywhere (2,999 yd x1.25: 9 minutes). Its one way in on foot is now a
// crossing from Winterspring (#4694), and the first plan flies.
#[test]
fn from_moonglade_to_mount_hyjal_the_first_plan_flies_to_the_tainted_foothills_3920() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.faction, nav.level, nav.class = "Horde", 58, "DRUID"
		local flags = Polestar.CharState().flags
		flags.taxi, flags.taxiSeen = {}, { [0] = true, [1] = true }
		for _, node in ipairs(N.GetTravelData().taxi) do
			if not node.class and (node.faction == 2 or node.faction == 3) then flags.taxi[node.id] = true end
		end
		-- Mount Hyjal 26.8, 57.8 (Mourning's Rest); the player in Moonglade at 52, 40.
		nav.maps[2482] = { c = 1, top = 6304.166, bottom = 3989.583, left = -922.916, right = -4395.834 }
		nav.place(7875.8, -2581.6, 1)
		function nav.Compat.GetPlayerMapPosition() return 1450, 52, 40 end
		N.SetTarget(2482, 26.8, 57.8, "Forgotten Soldier")
		N.travel.Replan()
		local out = {}
		for _, leg in ipairs(N.GetRoute() or {}) do out[#out + 1] = leg.kind .. (leg.kind == "fly" and ">" .. leg.from.id .. ">" .. leg.to.id or "") end
		local legs = N.GetRoute()
		emit({ first = table.concat(out, ","), total = legs and legs[1].seconds + legs[1].rest or false })"#,
	);
	let first = out["first"].as_str().unwrap_or("");
	assert!(first.starts_with("walk,fly>69>") && first.ends_with(",walk"), "Faustron's flight into Mount Hyjal: {out}");
	assert!(out["total"].as_f64().unwrap() < 900.0, "well under the walk's 24 minutes: {out}");
}

// #3920 (and Meta's #4546 at the Summit of Eternity): a walk priced by its straight line that the arrow's own path
// finds far longer (the Summit's spiral down to Kaylaena's workshop: 573 yd straight, 5,204 along the path) plans the
// way again with that length, and later plans keep it (less the ground covered since: the player walking off toward
// the goal itself is no nearer along the path than that); a teleport forgets it. The Summit's flight master is not
// learnt yet here, so the first plan walks.
#[test]
fn a_walk_the_arrows_path_finds_far_longer_plans_again_the_summit_of_eternity_to_kaylaenas_workshop() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.faction, nav.level = "Horde", 59
		local flags = Polestar.CharState().flags
		flags.taxi, flags.taxiSeen = {}, { [0] = true, [1] = true }
		for _, node in ipairs(N.GetTravelData().taxi) do
			if not node.class and node.id ~= 559 and (node.faction == 2 or node.faction == 3) then flags.taxi[node.id] = true end
		end
		-- Mount Hyjal 60.01, 61.36 (Rubble Rummage, Kaylaena's workshop); the player on the Summit at 70.32, 42.05.
		nav.maps[2482] = { c = 1, top = 6304.166, bottom = 3989.583, left = -922.916, right = -4395.834 }
		local sx, sy = 5331, -3365
		nav.place(sx, sy, 1)
		function nav.Compat.GetPlayerMapPosition() return 2482, 70.32, 42.05 end
		N.SetTarget(2482, 60.01, 61.36, "Kaylaena")
		N.travel.Replan()
		local function kinds()
			local out = {}
			for _, leg in ipairs(N.GetRoute() or {}) do out[#out + 1] = leg.kind .. (leg.kind == "fly" and ">" .. leg.from.id or "") end
			return table.concat(out, ",")
		end
		local first = kinds()
		-- The arrow's own path into the goal lands: 5,204 yd from where the player stands, no chokepoint on it.
		local tc, tx, ty = N.GetTargetWorld()
		N.travel.SplitWalk(tc, tx, ty, {}, 5204)
		local measured = N.GetRoute()[1].seconds
		N.travel:Refresh()
		local legs = N.GetRoute()
		local after, total = kinds(), legs[1].seconds + legs[1].rest
		-- Walking off straight toward the goal for 10 s (5 yd a second), each second's tick, then planned again.
		for i = 1, 10 do
			local f = i * 5 / 573
			nav.place(sx + (tx - sx) * f, sy + (ty - sy) * f, 1)
			stub.advance(1)
			N.travel:Refresh()
		end
		N.travel.Replan()
		local onWay = kinds()
		-- A teleport to the Tainted Foothills' flight master: no ground of the player's, the walk from there unknown.
		local tf = N.GetTaxiNode(3242)
		nav.place(tf.wx, tf.wy, 1)
		stub.advance(1)
		N.travel:Refresh()
		N.travel.Replan()
		emit({ first = first, measured = measured, after = after, total = total, onWay = onWay, teleported = kinds() })"#,
	);
	assert_eq!(out["first"], "walk", "priced straight, the walk: {out}");
	assert_eq!(out["measured"], 743, "5,204 yd at run speed: {out}");
	assert_eq!(out["after"], "walk,fly>559,walk", "walked to the Summit's flight master, learnt and flown: {out}");
	assert!(out["total"].as_f64().unwrap() < 400.0, "well under the walk's 12 minutes: {out}");
	assert_ne!(out["onWay"], "walk", "50 yd on, the walk straight to the goal is still priced by its path: {out}");
	assert_eq!(out["teleported"], "walk", "from the Tainted Foothills, the walk: {out}");
}

// #4694 (Auberdine to the Fox Hole, both Mount Hyjal flight points known: a 53-minute walk), #5201, #5260: Mount
// Hyjal had no crossing data, so a walk into it went straight from anywhere on Kalimdor, across the sea from
// Darkshore. Its way in on foot is from Winterspring (players' recordings): known flights to it win, and with none
// known the walk goes through Winterspring.
#[test]
fn into_mount_hyjal_known_flights_win_and_a_walk_goes_in_from_winterspring_4694() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.maps[2482] = { c = 1, top = 6304.166, bottom = 3989.583, left = -922.916, right = -4395.834 }
		local fox = { c = 1, map = 2482, wx = 5464.7, wy = -2438.8, label = "Fox Hole" }
		local maerion = { c = 1, map = 2482, wx = 5704.7, wy = -3117.8, label = "Maerion" }
		local function trip(map, wx, wy, target, faction, known, speed)
			local legs = N.PlanRoute({ c = 1, map = map, wx = wx, wy = wy, target = target, faction = faction, known = known, speed = speed })
			local out = {}
			for _, leg in ipairs(legs or {}) do
				out[#out + 1] = leg.kind .. (leg.kind == "fly" and ">" .. leg.to.id or "") .. (leg.to and leg.to.map and "@" .. leg.to.map or "")
			end
			return table.concat(out, ",")
		end
		local walkIn
		for _, leg in ipairs(N.PlanRoute({ c = 1, map = 1439, wx = 6346.1, wy = 557.5, target = fox, faction = 1, known = { [26] = true } }) or {}) do
			if leg.kind == "walk" and leg.to and math.abs(leg.to.wx - 4604.1) < 1 and math.abs(leg.to.wy + 3879.1) < 1 then walkIn = true end
		end
		emit({
			auberdine = trip(1439, 6346.1, 557.5, fox, 1, { [26] = true, [49] = true, [52] = true, [559] = true, [3242] = true }),
			valormok = trip(1447, 3645.6, -4460.1, maerion, 2, { [44] = true, [53] = true, [69] = true, [559] = true, [3242] = true }, 11.2),
			walkIn = walkIn or false })"#,
	);
	for k in ["auberdine", "valormok"] {
		let route = out[k].as_str().unwrap_or("");
		assert!(route.contains("fly>559@2482") || route.contains("fly>3242@2482"), "{k}: flown into Mount Hyjal: {out}");
	}
	assert_eq!(out["walkIn"], true, "with no Hyjal flight known, the walk goes in through Winterspring: {out}");
}

// #4034, #5189, #4888: Shen'dralas had no crossing data, so the planner walked into it straight from anywhere: from
// Gelkis Village by Feralas, from Freewind Post over the Thousand Needles' cliffs. Players walk in from Desolace, and
// out to Mulgore by a drop at its west edge that nobody climbs back up (recordings).
#[test]
fn into_shendralas_the_walks_go_in_from_desolace_and_out_to_mulgore_by_the_drop_4888() {
	let out = run_real(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.maps[2652] = { c = 1, top = -1900, bottom = -3266.666, left = 2025, right = -25 }
		local ends = { { -1979.9, 1348.9 }, { -2206, 1594.1 } }
		local drop = { -2212.8, 350 }
		local function at(p, e) return p and math.abs(p.wx - e[1]) < 1 and math.abs(p.wy - e[2]) < 1 end
		local function trip(map, wx, wy, target, faction, known)
			local legs = N.PlanRoute({ c = 1, map = map, wx = wx, wy = wy, faction = faction, known = known, target = target })
			local maps, inWay, dropped = {}, false, false
			for _, leg in ipairs(legs or {}) do
				if leg.to and leg.to.map then maps[#maps + 1] = leg.to.map end
				for _, e in ipairs(ends) do
					if at(leg.to, e) then inWay = true end
				end
				if at(leg.to, drop) then dropped = true end
			end
			return { maps = table.concat(maps, ","), inWay = inWay, dropped = dropped, n = #(legs or {}) }
		end
		local function shen(x, y) return { c = 1, map = 2652, wx = x, wy = y, label = "Shen'dralas" } end
		local mulgore = { c = 1, map = 1412, wx = -1450, wy = 180, label = "Mulgore" }
		emit({ gelkis = trip(1443, -2139.9, 2330.7, shen(-2535.5, 1307.5), 1, { [37] = true }),
			freewind = trip(1441, -5407.7, -2414.3, shen(-2365.8, 1134.5), 2, { [30] = true, [22] = true, [38] = true }),
			out = trip(2652, -2365.8, 1134.5, mulgore, 2, {}),
			back = trip(1412, -1450, 180, shen(-2365.8, 1134.5), 2, {}) })"#,
	);
	for k in ["gelkis", "freewind", "back"] {
		assert_eq!(out[k]["inWay"], true, "{k}: in through a recorded way in: {out}");
		assert_eq!(out[k]["dropped"], false, "{k}: never up the drop: {out}");
		let maps = out[k]["maps"].as_str().unwrap_or("");
		assert!(!maps.split(',').any(|m| m == "1444"), "{k}: never through Feralas: {out}");
	}
	assert_eq!(out["out"]["dropped"], true, "out to Mulgore by the drop: {out}");
}

// Felwood (Alliance 50-52, Astranaar/Auberdine/Moonglade known, Talonbranch Glade not yet known):
// (1) Walking within Felwood from the south to Talonbranch Glade must not be priced through Mount Hyjal by the
// straight chord's zone danger (Danger.Along), which sent the route south to Astranaar, on a flight to Moonglade, and
// back through Timbermaw Hold.
// (2) When the player stands on an off-mesh spot (walkCost false -> Travel.NO_WALK x3), a flight route slower than the
// direct walk must not beat walking directly (including flying away from an unlearned flight master beside the target).
#[test]
fn felwood_to_talonbranch_glade_without_its_flight_path_walks_instead_of_flying_via_astranaar_and_moonglade() {
	let out = run_real(
		r#"
		local N = Polestar.Nav
		local known = { [26] = true, [27] = true, [28] = true, [49] = true } -- Auberdine, Rut'theran, Astranaar, Moonglade (not Talonbranch 65)
		local target = { c = 1, map = 1448, wx = 6194.5, wy = -1920.5, label = "Golhine the Hooded" }
		local function desc(legs)
			local out, tot = {}, 0
			for _, leg in ipairs(legs or {}) do
				tot = tot + (leg.seconds or 0)
				out[#out + 1] = leg.kind .. (leg.kind == "fly" and ">" .. leg.from.id .. ">" .. leg.to.id or "")
			end
			return table.concat(out, ","), tot
		end
		-- Concave zone danger: straight chords between south Felwood and north Felwood clip Mount Hyjal (~2.3x),
		-- while Ashenvale and Moonglade legs are safe (1x).
		local wd = function(_, x1, y1, x2, y2)
			local mx, my = (x1 + x2) / 2, (y1 + y2) / 2
			if mx >= 4000 and mx <= 6200 and my >= -2500 and my <= -1200 then return 2.3 end
			return 1
		end
		local southDanger, southDangerS = desc(N.PlanRoute({
			c = 1, map = 1448, wx = 3606.7, wy = -1520.8, target = target,
			faction = 1, level = 52, known = known, speed = 7, walkDanger = wd,
		}))
		-- Off-mesh start cell (walkCost returns false for player, measured walk from Timbermaw crossing):
		-- even with no zone danger on the direct walk, NO_WALK x3 must not pick a slower flight loop.
		local xr = N.GetTaxiNode(25) -- Crossroads, The Barrens (unknown to player; Ratchet 80 known)
		local xrRoute, xrS = desc(N.PlanRoute({
			c = 1, map = 1413, wx = xr.wx + 1200, wy = xr.wy,
			target = { c = 1, map = 1413, wx = xr.wx + 20, wy = xr.wy + 20, label = "Crossroads quest" },
			faction = 2, level = 12, known = { [80] = true }, speed = 7,
			walkCost = function(_, x, y, start)
				if start then return false, nil, true end
				local d = math.sqrt((x - (xr.wx + 20)) ^ 2 + (y - (xr.wy + 20)) ^ 2)
				if d <= 2500 then return d * 1.25, d * 1.25, true end
			end,
		}))
		-- Off-mesh south Felwood cell with real Timbermaw crossing measure.
		local wc = function(_, x, y, start)
			if start then return false, nil, true end
			if math.abs(x - 7091.2) < 5 then return 1436.8, 1092.2, true end
		end
		local southNoWalk, southNoWalkS = desc(N.PlanRoute({
			c = 1, map = 1448, wx = 3683.3, wy = -1520.8, target = target,
			faction = 1, level = 52, known = known, speed = 7, walkDanger = wd, walkCost = wc,
		}))
		-- A flight that IS faster than the direct walk still wins when walkCost(start) == false (#3482).
		local ast = N.GetTaxiNode(28)
		local aub = N.GetTaxiNode(26)
		local fastFly, fastFlyS = desc(N.PlanRoute({
			c = 1, map = 1439, wx = aub.wx, wy = aub.wy,
			target = { c = 1, map = 1440, wx = ast.wx + 20, wy = ast.wy + 20, label = "Astranaar quest" },
			faction = 1, level = 22, known = { [26] = true, [28] = true }, speed = 7,
			walkCost = function(_, x, y, start)
				if start then return false, nil, true end
				if math.abs(x - ast.wx) < 5 and math.abs(y - ast.wy) < 5 then return 30, 30, true end
			end,
		}))
		emit({
			southDanger = southDanger, southDangerS = southDangerS,
			southNoWalk = southNoWalk, southNoWalkS = southNoWalkS,
			xrRoute = xrRoute, xrS = xrS,
			fastFly = fastFly, fastFlyS = fastFlyS,
		})"#,
	);
	assert_eq!(out["southDanger"], "walk", "same-zone Felwood walk must not be priced over Mount Hyjal: {out}");
	assert_eq!(out["southNoWalk"], "walk", "off-mesh south Felwood cell must not take Astranaar->Moonglade loop: {out}");
	assert_eq!(out["xrRoute"], "walk", "must not walk to unlearned Crossroads FP, fly to Ratchet, and walk back: {out}");
	assert!(out["fastFly"].as_str().unwrap_or("").contains("fly>26>28"), "a flight faster than walking still flies: {out}");
}
