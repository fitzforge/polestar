//! Maps module (addon/Polestar/Maps): travel pin layers built from the travel data, the flight timer (learning
//! real durations, falling back to estimates), the instance tracker (hourly window, runs, lockouts) and its
//! options. Runs Core, Theme, Nav and Maps against stub_world.lua + stub_maps.lua with the small travel world in
//! stub.maps.travel.

use forge_addontest::{emitted, is_match, text, Addon, RunAddon};
use serde_json::{json, Value};

// The rows are the settings' addon's (Polestar_Options/Maps/Options.lua).
const FILES: [&str; 5] = ["Core/Core.xml", "Theme/Theme.xml", "Nav/Nav.xml", "Maps/Maps.xml", "../Polestar_Options/Maps/Options.lua"];

const PRELUDE: &str = r#"
local M = Polestar.Maps
local m = stub.maps
local w = stub.world
Polestar.Nav.RegisterTravelData(m.travel, true)
-- Known flight paths, on a continent where a flight map has opened before (#1795: else none is called undiscovered).
local function known(...)
	local flags = Polestar.CharState().flags
	flags.taxi = {}
	flags.taxiSeen = { [0] = true }
	for _, id in ipairs({ ... }) do flags.taxi[id] = true end
end
-- A tooltip that records what a pin's tooltip function wrote.
local function tip(fn)
	local lines = {}
	local t = {}
	function t:SetText(s) lines[#lines + 1] = s end
	function t:AddLine(s) lines[#lines + 1] = s end
	function t:AddDoubleLine(l, r) lines[#lines + 1] = l .. " | " .. r end
	fn(t)
	return lines
end
"#;

// travelPins: turn the travel icon layers on (they are off by default).
const TRAVEL_PINS: &str = "PolestarDB = { schema = 1, settings = { maps = { taxiPins = true, dockPins = true, innPins = true } } }";

fn run_with(script: &str, faction: &str, travel_pins: bool) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_maps.lua"],
		before: format!("stub.maps.useWorld(); stub.maps.place(0, 800); stub.world.faction = \"{faction}\""),
		addons: vec![Addon::files("Polestar", &FILES)],
		saved: if travel_pins { vec![("Polestar".into(), TRAVEL_PINS.into())] } else { vec![] },
		login: true,
		script: format!("{PRELUDE}{script}"),
	})
	.remove(0)
}

fn run(script: &str) -> Value {
	run_with(script, "Alliance", false)
}

// ---------------------------------------------------------------------------
// Travel pins
// ---------------------------------------------------------------------------

#[test]
fn pin_layers_come_from_the_travel_data_own_faction_and_neutral_flight_masters_known_vs_undiscovered() {
	let out = run_with(
		r#"
		known(1)
		w.bind("West Hold")
		M.RefreshTravelPins()
		local P = Polestar.Pins
		local taxi = {}
		for _, p in ipairs(P.GetLayer("maps.taxi")) do
			taxi[#taxi + 1] = { id = p.nodeID, known = p.known, icon = p.icon, badge = p.badge or false, c = p.c, wx = p.wx, wy = p.wy }
		end
		local docks = {}
		for _, p in ipairs(P.GetLayer("maps.docks")) do docks[#docks + 1] = p.transport .. ">" .. p.dest end
		local inns = {}
		for _, p in ipairs(P.GetLayer("maps.inns")) do inns[#inns + 1] = { bound = p.bound, ring = p.ring ~= nil, glow = p.glow or false, icon = p.icon, size = p.size } end
		local g = { Polestar.Theme.Color("success") }
		local a = { Polestar.Theme.Color("warning") }
		local layer = P.GetLayer("maps.taxi")
		emit({ taxi = taxi, docks = docks, inns = inns,
			knownColor = layer[1].color[1] == g[1] and layer[1].color[2] == g[2],
			unknownColor = layer[2].color[1] == a[1] and layer[2].color[2] == a[2],
			minimap = #P.GetMinimapFrames("maps.taxi") })"#,
		"Alliance",
		true,
	);
	assert_eq!(
		out["taxi"],
		json!([
			{ "id": 1, "known": true, "icon": "map:flightmaster", "badge": false, "c": 0, "wx": 0, "wy": 800 },
			{ "id": 2, "known": false, "icon": "map:flightmaster", "badge": "?", "c": 0, "wx": 0, "wy": -800 },
			{ "id": 3, "known": false, "icon": "map:flightmaster", "badge": "?", "c": 0, "wx": 600, "wy": 0 },
		]),
		"the Horde-only Red Fort is left out"
	);
	assert_eq!(out["docks"], json!(["boat-west>Far Isle", "boat-west>West Dock"]), "the Horde zeppelin is left out");
	assert_eq!(
		out["inns"],
		json!([{ "bound": true, "ring": true, "glow": false, "icon": "map:inn", "size": 16 }, { "bound": false, "ring": false, "glow": false, "icon": "map:inn", "size": 12 }]),
		"the bound inn: larger and circled, no glow"
	);
	assert_eq!(out["knownColor"], true);
	assert_eq!(out["unknownColor"], true);
	assert_eq!(out["minimap"], 0, "minimap travel icons are off by default");
}

#[test]
fn tooltips_name_destinations_with_learned_or_estimated_flight_times_and_where_boats_go() {
	let out = run_with(
		r#"
		known(1, 3)
		M.LearnFlight(1, 3, nil, nil, 41.4)
		M.RefreshTravelPins()
		local P = Polestar.Pins
		local west = P.GetLayer("maps.taxi")[1]
		local dock = P.GetLayer("maps.docks")[1]
		local inn = P.GetLayer("maps.inns")[2]
		emit({ west = tip(west.tooltip), dock = tip(dock.tooltip), inn = tip(inn.tooltip) })"#,
		"Alliance",
		true,
	);
	assert_eq!(
		out["west"],
		json!([
			"West Hold, Testshire",
			"Flight master, known",
			" ",
			"Flights from here",
			"East Hold (not discovered) | ≈1:42", // 3000 yd at 30 yd/s + 2 s
			"Mid Camp | 0:41",                    // learned
		])
	);
	assert_eq!(out["dock"], json!(["Boat to Far Isle", "From West Dock", "Ride | 1:40", "Departs about every | 5:20"]));
	assert_eq!(out["inn"], json!(["Mid Camp", "Inn"]));
}

#[test]
fn the_horde_sees_its_own_and_neutral_nodes_settings_drop_and_restore_layers() {
	let out = run_with(
		r#"
		known()
		M.RefreshTravelPins()
		local P = Polestar.Pins
		local ids = {}
		for _, p in ipairs(P.GetLayer("maps.taxi")) do ids[#ids + 1] = p.nodeID end
		local docks = {}
		for _, p in ipairs(P.GetLayer("maps.docks")) do docks[#docks + 1] = p.transport end
		Polestar.Set("maps.taxiPins", false)
		stub.runTimers()
		local off = P.GetLayer("maps.taxi") == nil
		Polestar.Set("maps.taxiPins", true)
		Polestar.Set("maps.travelMinimap", true)
		stub.runTimers()
		emit({ ids = ids, docks = docks, off = off, back = #P.GetLayer("maps.taxi") })"#,
		"Horde",
		true,
	);
	assert_eq!(out["ids"], json!([3, 4]));
	assert_eq!(out["docks"], json!(["zeppelin-red", "zeppelin-red"]));
	assert_eq!(out["off"], true);
	assert_eq!(out["back"], 2);
}

#[test]
fn discovering_a_flight_master_on_the_taxi_map_recolours_its_pin() {
	let out = run_with(
		r#"
		known(1)
		M.RefreshTravelPins()
		local before = Polestar.Pins.GetLayer("maps.taxi")[3].known
		m.openTaxi(3, { 1 })
		stub.runTimers()
		emit({ before = before, after = Polestar.Pins.GetLayer("maps.taxi")[3].known })"#,
		"Alliance",
		true,
	);
	assert_eq!(out, json!({ "before": false, "after": true }));
}

// #1795: on a continent where no flight map has opened yet for this character, a flight master it doesn't know may
// be one it learnt before Polestar ran: its pin keeps the amber "?", but no tooltip calls it undiscovered. Once a
// flight map has opened there, it is undiscovered again.
#[test]
fn no_flight_master_is_called_undiscovered_on_a_continent_without_a_flight_map_opened() {
	let out = run_with(
		r#"
		known(1)
		Polestar.CharState().flags.taxiSeen = {}
		M.LearnFlight(1, 3, nil, nil, 41.4)
		M.RefreshTravelPins()
		local layer = Polestar.Pins.GetLayer("maps.taxi")
		local east = tip(layer[2].tooltip)
		local r = { west = tip(layer[1].tooltip), east = { east[1], east[2] }, badge = layer[2].badge or false }
		Polestar.CharState().flags.taxiSeen = { [0] = true }
		M.RefreshTravelPins()
		r.seen = tip(Polestar.Pins.GetLayer("maps.taxi")[2].tooltip)[2]
		emit(r)"#,
		"Alliance",
		true,
	);
	assert_eq!(out["west"], json!(["West Hold, Testshire", "Flight master, known", " ", "Flights from here", "East Hold | ≈1:42", "Mid Camp | 0:41"]));
	assert_eq!(out["east"], json!(["East Hold, Testshire", "Flight master"]));
	assert_eq!(out["badge"], "?");
	assert_eq!(out["seen"], "Flight master, not discovered");
}

// Arriving in Moonglade, on the addon's own travel data (Nav/TravelData.lua): Nighthaven's flight masters (Silva
// Fil'naveth for the Alliance, Bunthen Plainswind for the Horde) fly Druids from their gossip and teach no flight
// path, so no pin calls them a flight path to learn. A Druid's is green, with no "?", and its tooltip says known; any
// other class gets none. Moonglade's flight path is Sindrayl's (Alliance) or Faustron's (Horde): amber with a "?"
// until learnt. The character has opened a flight map on Kalimdor (#1795) and knows Rut'theran Village or Thunder
// Bluff.
fn moonglade_pins(race: &str, class: &str, class_name: &str, faction: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_maps.lua"],
		before: format!("stub.maps.useWorld(); local w = stub.world; w.faction, w.race, w.raceName = \"{faction}\", \"{race}\", \"{race}\"; w.class, w.className = \"{class}\", \"{class_name}\""),
		addons: vec![Addon::files("Polestar", &FILES)],
		saved: vec![("Polestar".into(), TRAVEL_PINS.into())],
		login: true,
		script: r#"
		local flags = Polestar.CharState().flags
		flags.taxi, flags.taxiSeen = { [27] = true, [22] = true }, { [1] = true }
		Polestar.Maps.RefreshTravelPins()
		local out = {}
		for _, p in ipairs(Polestar.Pins.GetLayer("maps.taxi") or {}) do
			if p.map == 1450 then
				local lines = {}
				local t = {}
				function t:SetText(s) lines[#lines + 1] = s end
				function t:AddLine(s) lines[#lines + 1] = s end
				function t:AddDoubleLine(l) lines[#lines + 1] = l end
				p.tooltip(t)
				out[#out + 1] = { id = p.nodeID, known = p.known, badge = p.badge or false, status = lines[2] }
			end
		end
		emit(out)"#
			.into(),
	})
	.remove(0)
}

#[test]
fn nighthaven_s_druid_flight_masters_are_never_a_flight_path_to_learn_on_the_map() {
	let pin = |id: u32, known: bool| {
		json!({ "id": id, "known": known, "badge": if known { json!(false) } else { json!("?") },
			"status": if known { "Flight master, known" } else { "Flight master, not discovered" } })
	};
	assert_eq!(moonglade_pins("NightElf", "DRUID", "Druid", "Alliance"), json!([pin(49, false), pin(62, true)]), "a Night Elf Druid");
	assert_eq!(moonglade_pins("Human", "WARRIOR", "Warrior", "Alliance"), json!([pin(49, false)]), "an Alliance Warrior");
	assert_eq!(moonglade_pins("Tauren", "DRUID", "Druid", "Horde"), json!([pin(63, true), pin(69, false)]), "a Tauren Druid");
	assert_eq!(moonglade_pins("Tauren", "WARRIOR", "Warrior", "Horde"), json!([pin(69, false)]), "a Horde Warrior");
}

// ---------------------------------------------------------------------------
// Flight timer
// ---------------------------------------------------------------------------

const FLY: &str = r#"
local function fly(from, slotTo, reach, wx, wy, seconds)
	m.openTaxi(from, reach)
	TakeTaxiNode(slotTo)
	m.board()
	stub.advance(0.5)
	local dest, left, source = M.GetFlight()
	local f = stub.frame("PolestarFlightTimer")
	local shown = { dest = dest, left = left and math.floor(left + 0.5), source = source,
		text = f and f.Time:GetText(), title = f and f.Dest:GetText(), visible = f and f:IsShown() }
	stub.advance(seconds - 0.5)
	m.place(wx, wy)
	m.land()
	stub.advance(0.5)
	shown.after = M.GetFlight() or false
	shown.frameAfter = f and f:IsShown()
	return shown
end
"#;

#[test]
fn the_flight_timer_estimates_an_unflown_route_then_learns_and_prefers_the_real_duration() {
	let out = run(&[
		FLY,
		r#"
		known(1, 2, 3)
		local first = fly(1, 2, { 3, 2 }, 600, 0, 40)      -- West Hold -> Mid Camp, 40 s
		local learned = Polestar.CharState().flightTimes["1>3"]
		local second = fly(1, 2, { 3, 2 }, 600, 0, 40)
		emit({ first = first, learned = learned, second = second })"#,
	]
	.concat());
	// 1000 yd / 30 yd/s + 2 s = 35 s estimated.
	assert_eq!(out["first"]["dest"], "Mid Camp");
	assert_eq!(out["first"]["source"], "estimate");
	assert_eq!(out["first"]["left"], 35);
	assert_eq!(out["first"]["text"], "≈0:35");
	assert_eq!(out["first"]["title"], "Mid Camp");
	assert_eq!(out["first"]["visible"], true);
	assert_eq!(out["first"]["after"], false);
	assert_eq!(out["first"]["frameAfter"], false);
	let learned = out["learned"].as_f64().unwrap();
	assert!((40.0..=41.0).contains(&learned), "learned {}", out["learned"]);
	assert_eq!(out["second"]["source"], "learned");
	assert_eq!(out["second"]["left"], out["learned"]);
	assert_eq!(out["second"]["text"], format!("0:{}", out["learned"]).as_str());
}

#[test]
fn estimates_route_only_over_known_flight_masters() {
	let out = run(r#"
		local all = M.EstimateFlight(1, 2, 1, { [1] = true, [2] = true, [3] = true })
		local direct = M.EstimateFlight(1, 2, 1, { [1] = true, [2] = true })
		local horde = M.EstimateFlight(1, 4, 1, { [1] = true, [3] = true, [4] = true })
		emit({ all = all, direct = direct, horde = horde or false })"#);
	assert_eq!(out["all"], 71, "via Mid Camp: 2 x (1000/30 + 2)");
	assert_eq!(out["direct"], 102, "Mid Camp unknown: the long direct leg");
	assert_eq!(out["horde"], false, "an Alliance character cannot fly to a Horde node");
}

#[test]
fn a_flight_that_does_not_end_at_its_destination_is_not_learned_the_timer_counts_past_zero_as_landing() {
	let out = run(&[
		FLY,
		r#"
		known(1, 2, 3)
		local f = fly(1, 2, { 3, 2 }, 0, -800, 50)        -- landed at East Hold instead
		local times = Polestar.CharState().flightTimes or {}
		m.openTaxi(1, { 3 })
		TakeTaxiNode(2)
		m.board()
		stub.advance(36)
		local late = stub.frame("PolestarFlightTimer").Time:GetText()
		local during = Polestar.CharState().flightNow
		emit({ learned = times["1>3"] or false, late = late, during = during and during.to or false })"#,
	]
	.concat());
	assert_eq!(out["learned"], false);
	assert_eq!(out["late"], "landing");
	assert_eq!(out["during"], 3, "the flight in progress is saved for a reload");
}

// #4757, #4727: Nighthaven's flight masters fly Druids from their gossip, so no flight map opens and no TakeTaxiNode
// names the destination. On the addon's own travel data (Nav/TravelData.lua: 63 -> 22, 16313 yd; 62 -> 27), boarding
// beside the node of the player's class and side times its one flight, long enough for the arcade's card, and the
// landing learns it. Another class, or a Druid boarding away from the node, gets no destination.
fn nighthaven_flight(race: &str, class: &str, faction: &str, at: (f64, f64), land: (f64, f64)) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_maps.lua"],
		before: format!("local w = stub.world; w.faction, w.race, w.raceName = \"{faction}\", \"{race}\", \"{race}\"; w.class = \"{class}\""),
		addons: vec![Addon::files("Polestar", &FILES)],
		saved: vec![],
		login: true,
		script: format!(
			r#"
		local M, m, w = Polestar.Maps, stub.maps, stub.world
		-- One map over all of Kalimdor (c 1), to stand at world points.
		w.addMap(9100, {{ name = "Kalimdor", c = 1, top = 10000, bottom = -10000, left = 5000, right = -5000 }})
		local function stand(wx, wy) w.moveTo(9100, (wy - 5000) / -10000 * 100, (wx - 10000) / -20000 * 100) end
		Polestar.CharState().flags.taxi, Polestar.CharState().flags.taxiSeen = {{ [22] = true, [27] = true }}, {{ [1] = true }}
		stand({}, {})
		m.board()
		stub.advance(0.5)
		local dest, left, source = M.GetFlight()
		local now = Polestar.CharState().flightNow or {{}}
		stub.advance(30)
		stand({}, {})
		m.land()
		stub.advance(0.5)
		emit({{ dest = dest or false, left = left and math.floor(left + 0.5) or false, source = source or false,
			arcade = left ~= nil and left >= Polestar.Arcade.MIN_LEFT, saved = {{ now.from or false, now.to or false }}, learned = Polestar.CharState().flightTimes or {{}} }})"#,
			at.0, at.1, land.0, land.1
		),
	})
	.remove(0)
}

#[test]
fn a_druid_s_nighthaven_flight_from_the_flight_master_s_gossip_is_timed() {
	let bunthen = (7787.7, -2404.1);
	let thunder_bluff = (-1197.2, 29.7);
	let tauren = nighthaven_flight("Tauren", "DRUID", "Horde", bunthen, thunder_bluff);
	assert_eq!(tauren["dest"], "Thunder Bluff", "{tauren}");
	assert_eq!(tauren["source"], "estimate");
	assert_eq!(tauren["left"], 546, "16313 yd / 30 yd/s + 2 s");
	assert_eq!(tauren["arcade"], true, "long enough for the arcade's card");
	assert_eq!(tauren["saved"], json!([63, 22]), "saved for a reload mid-flight");
	assert!(tauren["learned"]["63>22"].is_number(), "the landing learns it: {tauren}");

	let silva = (7793.6, -2403.5);
	let night_elf = nighthaven_flight("NightElf", "DRUID", "Alliance", silva, (8643.6, 841.0));
	assert_eq!(night_elf["dest"], "Rut'theran Village", "{night_elf}");
	assert_eq!(night_elf["source"], "estimate");

	let warrior = nighthaven_flight("Tauren", "WARRIOR", "Horde", bunthen, thunder_bluff);
	assert_eq!(warrior["dest"], false, "not a Druid: {warrior}");
	let far = nighthaven_flight("Tauren", "DRUID", "Horde", (7470.4, -2123.4), thunder_bluff);
	assert_eq!(far["dest"], false, "a Druid boarding at Moonglade's own flight master: {far}");
}

#[test]
fn the_flight_timer_stays_out_of_the_way_when_disabled() {
	let out = run(&[
		FLY,
		r#"
		Polestar.Set("maps.flightTimer", false)
		known(1, 3)
		local f = fly(1, 1, { 3 }, 600, 0, 40)
		emit({ visible = f.visible or false, learned = (Polestar.CharState().flightTimes or {})["1>3"] or false })"#,
	]
	.concat());
	assert_eq!(out, json!({ "visible": false, "learned": false }));
}

// ---------------------------------------------------------------------------
// Instance tracker
// ---------------------------------------------------------------------------

#[test]
fn the_hourly_window_counts_entries_in_the_last_hour_and_says_when_a_slot_frees() {
	let out = run(r#"
		local now = 100000
		local e = {}
		for _, ago in ipairs({ 3500, 3000, 1800, 600, 60 }) do e[#e + 1] = { t = now - ago } end
		local a = { M.InstanceWindow(e, now, 5, 30) }
		local b = { M.InstanceWindow(e, now + 100, 5, 30) }      -- the oldest has dropped out
		local c = { M.InstanceWindow(e, now, 3, 0) }             -- a lower cap: two must drop first
		local d = { M.InstanceWindow({}, now, 5, 30) }
		-- the daily cap: 4 entries over the last day, cap 4
		local day = { { t = now - 80000 }, { t = now - 50000 }, { t = now - 7200 }, { t = now - 100 } }
		local f = { M.InstanceWindow(day, now, 5, 4) }
		emit({ a = a, b = b, c = c, d = d, f = f })"#);
	assert_eq!(out["a"], json!([5, 5, 100, 100]));
	assert_eq!(out["b"], json!([4, 5, 0, 500]));
	assert_eq!(out["c"], json!([5, 5, 1800, 100]));
	assert_eq!(out["d"], json!([0, 0, 0]));
	assert_eq!(out["f"], json!([1, 4, 6400, 3500]));
}

#[test]
fn entering_counts_once_per_instance_re_entering_continues_the_run_a_reset_starts_a_new_one() {
	let out = run(r#"
		local function st() local s = M.GetInstanceStatus(); return { s.inHour, s.wait } end
		local steps = {}
		m.enter("The Deadmines", 36)
		steps[#steps + 1] = st()
		m.jump(300)
		m.leave()                                  -- corpse run
		m.jump(120)
		m.enter("The Deadmines", 36)
		steps[#steps + 1] = st()
		m.leave()
		stub.fire("CHAT_MSG_SYSTEM", "The Deadmines has been reset.")
		m.enter("The Deadmines", 36)
		steps[#steps + 1] = st()
		m.leave()
		m.enter("Wailing Caverns", 43)
		m.leave()
		m.enter("Shadowfang Keep", 33)
		m.leave()
		m.enter("Blackfathom Deeps", 48)
		m.leave()
		steps[#steps + 1] = st()
		m.jump(3600)
		steps[#steps + 1] = st()
		local runs = Polestar.CharState().instanceRuns
		emit({ steps = steps, runs = #runs, firstTime = runs[1].time, firstReset = runs[1].reset or false,
			entries = #PolestarDB.instances.entries, char = PolestarDB.instances.entries[1].char })"#);
	assert_eq!(out["steps"][0], json!([1, 0]));
	assert_eq!(out["steps"][1], json!([1, 0]), "going back into the same instance does not count");
	assert_eq!(out["steps"][2], json!([2, 0]), "after a reset it is a new instance");
	assert_eq!(out["steps"][3], json!([5, 3600 - 420]), "capped: the first entry frees a slot 420 s later");
	assert_eq!(out["steps"][4], json!([0, 0]));
	assert_eq!(out["runs"], 5);
	assert_eq!(out["firstTime"], 300, "time inside, not the corpse run");
	assert_eq!(out["firstReset"], true);
	assert_eq!(out["entries"], 5);
	assert_eq!(out["char"], "Testchar-Test Realm");
}

#[test]
fn a_run_records_its_time_and_experience_across_a_level_up() {
	let out = run(r#"
		w.level, w.xp, w.xpMax = 20, 300, 400
		stub.fire("PLAYER_XP_UPDATE", "player")
		m.enter("Razorfen Kraul", 47)
		m.addXP(50)
		m.addXP(120)                -- 370 + 120: levels to 21 with 90 into the next
		m.jump(900)
		local live = M.RunSeconds(M.GetInstanceStatus().run)
		m.leave()
		m.addXP(40)                 -- outside: not part of the run
		local run = Polestar.CharState().instanceRuns[1]
		emit({ xp = run.xp, time = run.time, live = live, level = run.level })"#);
	assert_eq!(out, json!({ "xp": 170, "time": 900, "live": 900, "level": 20 }));
}

#[test]
fn a_different_instance_copy_seen_in_a_creature_guid_splits_a_resumed_run_and_counts_it() {
	let out = run(r#"
		m.enter("The Stockade", 34)
		w.units.target = "Creature-0-4372-34-100-1706-0000AAAA"
		stub.fire("PLAYER_TARGET_CHANGED")
		w.units.target = "Creature-0-4372-34-100-1707-0000AAAB"
		stub.fire("PLAYER_TARGET_CHANGED")      -- two creatures agree on the copy
		m.jump(600)
		m.leave()
		m.jump(60)
		m.enter("The Stockade", 34)              -- looks like the same run...
		w.units.target = "Creature-0-4372-34-200-1706-0000BBBB"
		stub.fire("PLAYER_TARGET_CHANGED")
		w.units.target = "Creature-0-4372-34-200-1707-0000BBBC"
		stub.fire("PLAYER_TARGET_CHANGED")      -- ...but it is another copy
		local s = M.GetInstanceStatus()
		local runs = Polestar.CharState().instanceRuns
		emit({ inHour = s.inHour, runs = #runs, firstTime = runs[1].time, zones = { runs[1].zone, runs[2].zone } })"#);
	assert_eq!(out, json!({ "inHour": 2, "runs": 2, "firstTime": 600, "zones": ["100", "200"] }));
}

#[test]
fn saved_raid_lockouts_count_down_and_the_slash_command_reports_everything() {
	let out = run(r#"
		m.saved = { { name = "Molten Core", id = 1, reset = 200000, total = 10, done = 4, difficultyName = "40 Player" },
			{ name = "Onyxia's Lair", id = 2, reset = 5000, locked = false } }
		RequestRaidInfo()
		stub.runTimers()
		m.jump(1000)
		local locks = M.GetSavedLockouts()
		m.enter("Ragefire Chasm", 389)
		stub.messages = {}
		SlashCmdList.POLESTAR("instances")
		stub.runTimers()
		emit({ locks = locks, messages = stub.messages })"#);
	assert_eq!(out["locks"].as_array().unwrap().len(), 1, "only locked instances");
	assert_eq!(out["locks"][0]["name"], "Molten Core");
	assert_eq!(out["locks"][0]["resetIn"], 199000);
	let all = out["messages"].as_array().unwrap().iter().map(text).collect::<Vec<_>>().join("\n");
	assert!(is_match(&all, r"Instances this hour: 1/5"));
	assert!(is_match(&all, r"Last 24 hours: 1/30"));
	assert!(is_match(&all, r"Ragefire Chasm \(Testchar-Test Realm\)"));
	assert!(is_match(&all, r"Molten Core \(40 Player\): resets in 2d 7h, 4/10"));
	assert!(is_match(&all, r"Forever may differ"));
}

#[test]
fn the_compact_tracker_is_off_until_a_player_turns_it_on_then_shows_while_it_matters_and_follows_its_settings() {
	let out = run(r#"
		local f = stub.frame("PolestarInstanceTracker")
		m.enter("Ragefire Chasm", 389)
		local default = f:IsShown()
		Polestar.Set("maps.instanceDisplay", true)
		local inside = { shown = f:IsShown(), count = f.Count:GetText(), run = f.Run:GetText() }
		m.leave()
		local after = f:IsShown()
		Polestar.Set("maps.instanceDisplay", false)
		local off = f:IsShown()
		Polestar.Set("maps.instanceDisplay", true)
		Polestar.Set("maps.perHour", 1)
		local capped = f.Wait:GetText()
		m.jump(3601)
		stub.advance(1.1)
		emit({ default = default, inside = inside, after = after, off = off, capped = capped, expired = f:IsShown() })"#);
	assert_eq!(out["default"], false, "off by default, even inside a new instance");
	assert_eq!(out["inside"], json!({ "shown": true, "count": "1/5 this hour", "run": "Ragefire Chasm" }));
	assert_eq!(out["after"], true, "still shown while an entry is inside the hour");
	assert_eq!(out["off"], false);
	assert_eq!(out["capped"], "next in 1:00:00", "the only entry is a second old");
	assert_eq!(out["expired"], false, "hidden once the hour has passed");
}

#[test]
fn with_the_lock_on_only_a_shift_drag_moves_the_flight_timer_and_the_instance_tracker() {
	let out = run(&[
		FLY,
		r#"
		known(1, 3)
		fly(1, 1, { 3 }, 600, 0, 40)
		-- A press, the pointer's travel, the release (ns.DragWindow): did the frame move?
		local function drag(f)
			stub.cursor = { 900, 500 }
			stub.RunScript(f, "OnMouseDown", "LeftButton")
			stub.cursor = { 910, 490 }
			stub.advance(0.02)
			stub.RunScript(f, "OnMouseUp", "LeftButton")
			return Polestar.DragMoved(f)
		end
		local r = {}
		for _, name in ipairs({ "PolestarFlightTimer", "PolestarInstanceTracker" }) do
			local f = stub.frame(name)
			Polestar.Set("ui.lockHud", false)
			stub.keys.shift = false
			local unlocked = drag(f)
			Polestar.Set("ui.lockHud", true)
			local locked = drag(f)
			stub.keys.shift = true
			r[name] = { unlocked, locked, drag(f), f:IsMouseEnabled() }
		end
		emit(r)"#,
	]
	.concat());
	assert_eq!(
		out,
		json!({
			"PolestarFlightTimer": [true, false, true, true],
			"PolestarInstanceTracker": [true, false, true, true],
		}),
		"unlocked: a plain drag; locked: only with Shift held"
	);
}

#[test]
fn with_the_lock_on_a_drag_that_does_not_move_the_flight_timer_or_the_instance_tracker_does_not_save_its_spot() {
	let out = run(&[
		FLY,
		r#"
		known(1, 3)
		fly(1, 1, { 3 }, 600, 0, 40)
		Polestar.Set("ui.lockHud", true)
		local r = {}
		for name, key in pairs({ PolestarFlightTimer = "maps.timerPos", PolestarInstanceTracker = "maps.trackerPos" }) do
			local f = stub.frame(name)
			local function drag()
				stub.cursor = { 900, 500 }
				stub.RunScript(f, "OnMouseDown", "LeftButton")
				stub.cursor = { 910, 490 }
				stub.RunScript(f, "OnMouseUp", "LeftButton")
			end
			stub.keys.shift = false
			drag()
			local refused = Polestar.Get(key)
			stub.keys.shift = true
			drag()
			r[name] = { refused, type(Polestar.Get(key)) }
		end
		emit(r)"#,
	]
	.concat());
	assert_eq!(
		out,
		json!({
			"PolestarFlightTimer": [false, "table"],
			"PolestarInstanceTracker": [false, "table"],
		}),
		"a plain drag leaves the saved spot alone; a Shift-drag still saves it"
	);
}

// ---------------------------------------------------------------------------
// World map zone info
// ---------------------------------------------------------------------------

#[test]
fn the_world_map_shows_zone_ranges_on_the_continent_the_hovered_zone_and_player_cursor_coordinates() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_maps.lua"],
		before: "stub.maps.useWorld(); stub.maps.withMapCanvas(); stub.maps.place(0, 800); stub.world.level = 8".into(),
		addons: vec![Addon::files("Polestar", &FILES)],
		login: true,
		script: r#"
			local M, m = Polestar.Maps, stub.maps
			M.RegisterZoneLevels({ [9000] = { 10, 20, 50, 50 } })
			-- The zone labels: Polestar's frames under the canvas (in the map's view frame).
			local function onCanvas(f)
				local p = f.parent
				while p do
					if p == stub.maps.canvas then return true end
					p = p.parent
				end
				return false
			end
			local function labels()
				local out = {}
				for _, f in ipairs(stub.frames) do
					if onCanvas(f) and rawget(f, "Range") and f:IsShown() then
						local p = f.points[1]
						out[#out + 1] = { name = f.Name:GetText(), range = f.Range:GetText(), x = p.x, y = p.y, scale = f:GetScale() }
					end
				end
				return out
			end
			local bar = stub.frame("PolestarMapInfo")
			m.showMap(9100)
			m.cursor = { 0.4, 0.3 }
			stub.advance(0.2)
			local continent = { labels = labels(), zone = bar.Zone:GetText(), coords = bar.Coords:GetText() }
			m.canvasScale = 2
			stub.runMapFrame(WorldMapFrame, 0)
			local zoomed = labels()
			m.cursor = nil
			m.showMap(9000)
			stub.advance(0.2)
			local zone = { labels = #labels(), zone = bar.Zone:GetText(), coords = bar.Coords:GetText() }
			Polestar.Set("maps.coords", false)
			Polestar.Set("maps.zoneLevels", false)
			emit({ continent = continent, zoomed = zoomed, zone = zone, hidden = not bar:IsShown() })"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(out["continent"]["labels"], json!([{ "name": "Testshire", "range": "10–20", "x": 400, "y": -300, "scale": 1 }]));
	assert_eq!(out["continent"]["zone"], "Testshire  10–20");
	assert_eq!(out["continent"]["coords"], "Player 42.0, 30.0     Cursor 40.0, 30.0");
	assert_eq!(out["zoomed"], json!([{ "name": "Testshire", "range": "10–20", "x": 800, "y": -600, "scale": 0.5 }]), "labels keep their size when zooming");
	assert_eq!(out["zone"]["labels"], 0, "labels are for continent maps");
	assert_eq!(out["zone"]["zone"], "Testshire  10–20");
	assert_eq!(out["zone"]["coords"], "Player 10.0, 50.0");
	assert_eq!(out["hidden"], true);
}

// The info bar along the foot of the map's view, with buttons in its corners: the game's quest log toggle in the
// bottom-right corner (BOTTOMRIGHT of the view, -2, 1, 32 x 32), and another addon's button in the bottom-left one
// (14, 14), both raised over the bar. The coordinates move left of the right one, the zone's range right of the left
// one; a button coming or going while the map is open moves them on the next tick; without one, nothing moves.
#[test]
fn the_world_map_info_bar_keeps_its_text_clear_of_buttons_in_the_corners_of_the_map() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_maps.lua"],
		before: "stub.maps.useWorld(); stub.maps.withMapCanvas(); stub.maps.place(0, 800); stub.world.level = 8".into(),
		addons: vec![Addon::files("Polestar", &FILES)],
		login: true,
		script: r#"
			local M, m = Polestar.Maps, stub.maps
			M.RegisterZoneLevels({ [9000] = { 10, 20, 50, 50 } })
			local sc = WorldMapFrame.ScrollContainer
			sc.x, sc.y = 100, 100
			sc:SetSize(700, 470)
			local function button(x, y)
				local b = CreateFrame("Frame", nil, WorldMapFrame)
				b:SetSize(32, 32)
				b.x, b.y = x, y
				b:SetFrameLevel(sc:GetFrameLevel() + 9000)
				return b
			end
			local toggle = button(800 - 2 - 32, 100 + 1)       -- BOTTOMRIGHT, -2, 1
			local left = button(100 + 14, 100 + 14)            -- BOTTOMLEFT, 14, 14
			toggle:Hide(); left:Hide()
			local bar = stub.frame("PolestarMapInfo")
			-- A font string's rect, from its one anchor on the bar (the bar: the view's foot, 22 high).
			local function rect(fs)
				local p, _, _, x = fs:GetPoint(1)
				local w, h = fs:GetStringWidth(), fs:GetStringHeight()
				local l = p == "RIGHT" and 100 + sc:GetWidth() + x - w or 100 + x
				local mid = 100 + bar:GetHeight() / 2
				return { x = x, l = l, r = l + w, b = mid - h / 2, t = mid + h / 2 }
			end
			local function hits(t, f)
				return f:IsShown() and t.l < f.x + f:GetWidth() and t.r > f.x and t.b < f.y + f:GetHeight() and t.t > f.y
			end
			local function look()
				local c, z = rect(bar.Coords), rect(bar.Zone)
				return { coordsX = c.x, zoneX = z.x, coordsHit = hits(c, toggle), zoneHit = hits(z, left) }
			end
			m.cursor = { 0.4, 0.3 }
			m.showMap(9000)
			stub.advance(0.2)
			local r = { plain = look() }
			WorldMapFrame:Hide()
			toggle:Show(); left:Show()
			m.showMap(9000)
			stub.advance(0.2)
			r.buttons = look()
			toggle:Hide()                                       -- gone while the map is open
			stub.advance(0.2)
			r.toggleGone = look()
			toggle:Show()                                       -- and back
			stub.advance(0.2)
			r.toggleBack = look()
			r.coords = bar.Coords:GetText()
			-- Zooming moves the canvas, not the view's buttons: no new look at the map's frames. A new view size
			-- (full screen, the quest log beside it) comes with a new canvas scale, and is fitted again.
			local scans, getChildren = 0, WorldMapFrame.GetChildren
			WorldMapFrame.GetChildren = function(...) scans = scans + 1; return getChildren(...) end
			for _, s in ipairs({ 2, 3, 1.5 }) do m.canvasScale = s; stub.runMapFrame(WorldMapFrame, 0) end
			stub.advance(0.2)
			r.zoomScans = scans
			sc:SetSize(900, 470)
			toggle.x = 1000 - 2 - 32
			m.canvasScale = 1.2
			stub.runMapFrame(WorldMapFrame, 0)
			stub.advance(0.2)
			r.resizeScans = scans
			r.resized = look()
			emit(r)"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(out["plain"], json!({ "coordsX": -10, "zoneX": 10, "coordsHit": false, "zoneHit": false }), "no button: the text where it always was");
	assert_eq!(out["buttons"], json!({ "coordsX": -40, "zoneX": 52, "coordsHit": false, "zoneHit": false }), "6 px left of the toggle, 6 px right of the other button");
	assert_eq!(out["toggleGone"], json!({ "coordsX": -10, "zoneX": 52, "coordsHit": false, "zoneHit": false }));
	assert_eq!(out["toggleBack"], out["buttons"]);
	assert_eq!(out["zoomScans"], 0, "zooming in and out looks at no frame of the map's");
	assert_eq!(out["resizeScans"], 1, "a new view size is fitted once");
	assert_eq!(out["resized"], out["buttons"], "the toggle followed the view's corner, the coordinates with it");
	assert_eq!(out["coords"], "Player 10.0, 50.0     Cursor 40.0, 30.0");
}

/// #1490: a zone row's fifth value is its danger floor; GetZoneLevels returns it third (the min without one), and
/// the range (the labels' "24–39") stays the P10..P90.
#[test]
fn get_zone_levels_returns_a_zone_s_danger_floor_third_and_its_lowest_level_without_one() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_maps.lua"],
		addons: vec![Addon::files("Polestar", &FILES)],
		login: true,
		script: r#"
			local M = Polestar.Maps
			M.RegisterZoneLevels({ [9000] = { 10, 20, 50, 50 }, [9001] = { 24, 39, 44.9, 63.3, 30 } })
			local floors = {}
			for id, lo, hi in M.EachZoneLevels() do if id == 9001 then floors.each = { lo, hi } end end
			emit({ plain = { M.GetZoneLevels(9000) }, pocket = { M.GetZoneLevels(9001) }, each = floors.each })"#
			.into(),
		..Default::default()
	});
	assert_eq!(out[0]["plain"], json!([10, 20, 10]));
	assert_eq!(out[0]["pocket"], json!([24, 39, 30]));
	assert_eq!(out[0]["each"], json!([24, 39]), "the range is the P10..P90");
}

// ---------------------------------------------------------------------------
// Options
// ---------------------------------------------------------------------------

fn sorted_strings(v: &Value) -> Vec<String> {
	let mut keys: Vec<String> = v.as_array().unwrap().iter().map(|s| text(s).to_string()).collect();
	keys.sort();
	keys
}

#[test]
fn every_maps_setting_is_registered_with_a_label_and_help_map_features_on_the_map_page_flights_and_instances_under_quality_of_life_the_flight_games_under_integrations() {
	let out = run(r#"
		local pages, missing = {}, {}
		for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
			-- A section's on/off in its header (spec.toggle) is a control too.
			local list = { unpack(spec.controls or {}) }
			if spec.toggle then table.insert(list, 1, spec.toggle) end
			for _, c in ipairs(list) do
				if c.key and (c.key:find("^maps%.") or c.key:find("^arcade%.")) then
					-- A reference (W.Ref) shows its home row's label and help.
					if not c.ref and not (c.label and c.help) then missing[#missing + 1] = c.key end
					pages[spec.page] = pages[spec.page] or {}
					table.insert(pages[spec.page], c.key)
				end
			end
		end
		emit({ pages = pages, missing = table.concat(missing, ",") })"#);
	assert_eq!(out["missing"], "");
	let mut pages: Vec<&str> = out["pages"].as_object().unwrap().keys().map(String::as_str).collect();
	pages.sort();
	assert_eq!(pages, vec!["Integrations", "Map", "Quality of Life"]);
	// The game on flights is with the other addons Polestar works with (Maps/Arcade.lua).
	assert_eq!(sorted_strings(&out["pages"]["Integrations"]), vec!["arcade.game"]);
	let mut want: Vec<String> = [
		"maps.coords",
		"maps.dockPins",
		"maps.dungeonPins",
		"maps.innPins",
		"maps.minimapCoords",
		"maps.reveal",
		"maps.taxiPins",
		"maps.travelMinimap",
		"maps.zoneLevels",
		"maps.servicePins",
		"maps.serviceMinimap",
	]
	.iter()
	.map(|s| s.to_string())
	.chain(
		["repair", "mailbox", "class", "weapon", "auctioneer", "banker", "battlemaster", "spirithealer", "stablemaster", "transmogrifier", "trainer", "vendor"]
			.iter()
			.map(|key| format!("maps.serviceFilters.{key}")),
	)
	.collect();
	want.sort();
	assert_eq!(sorted_strings(&out["pages"]["Map"]), want);
	// The flight timer and instances live there; the coordinates on the Map page alone. The minimap button's home is
	// Look > Guide window > Show and hide (the settings window's own rows, not loaded here).
	assert_eq!(sorted_strings(&out["pages"]["Quality of Life"]), vec!["maps.flightTimer", "maps.instanceDisplay", "maps.instances", "maps.perDay", "maps.perHour"]);
}
