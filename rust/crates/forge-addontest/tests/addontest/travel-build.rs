//! `travel build` (tools/lib/travel, tools/commands/travel.js) on fixture Blizzard CSVs, data/forever-shaped JSON
//! and one recording: what it keeps, where it puts docks and inns, learned paths, determinism, and that the
//! generated TravelData.lua loads and plans under Lua 5.1.

use forge_addontest::{emitted, truthy, Addon, RunAddon};
use serde_json::{json, Value};

fn nav_run(script: &str) -> Value {
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])], script: script.into(), ..Default::default() }).remove(0)
}

#[test]
fn the_committed_traveldata_lua_is_loaded_by_the_addon_with_the_real_network() {
	let counts = nav_run("emit({ Polestar.Nav.travel.Counts() })");
	let (taxi, transports, inns) = (&counts[0], &counts[1], &counts[2]);
	assert!(taxi.as_f64().is_some_and(|n| n >= 50.0), "{taxi} flight masters");
	assert!(transports.as_f64().is_some_and(|n| n >= 8.0), "{transports} transports");
	assert!(inns.as_f64().is_some_and(|n| n >= 40.0), "{inns} inns");
	// Inns with their own area answer to both names (GetBindLocation may report either).
	let names = nav_run(
		r#"
			local out = {}
			for _, inn in ipairs(Polestar.Nav.GetTravelData().inns) do
				if inn.npc == 6734 then out = inn.names end
			end
			emit(out)"#,
	);
	assert_eq!(names, json!(["Stoutlager Inn", "Thelsamar"]));
}

// The committed inns, as the addon reads them.
fn committed_inns() -> Vec<Value> {
	let v = nav_run(
		r#"
			local out = {}
			for _, inn in ipairs(Polestar.Nav.GetTravelData().inns) do out[#out + 1] = { npc = inn.npc, area = inn.area or false, names = inn.names } end
			emit(out)"#,
	);
	v.as_array().cloned().unwrap_or_default()
}

#[test]
fn every_inn_of_the_committed_traveldata_lua_has_its_areatable_area() {
	let inns = committed_inns();
	assert!(inns.len() >= 40, "{} inns", inns.len());
	let missing: Vec<Value> = inns.iter().filter(|i| !i["area"].is_number()).map(|i| i["names"][0].clone()).collect();
	assert_eq!(json!(missing), json!([]));
	assert_eq!(inns.iter().find(|i| i["npc"] == 6790).unwrap()["area"], 42, "Darkshire (#83)");
}

#[test]
fn the_committed_traveldata_lua_gives_the_tram_and_zeppelin_ends_their_floor_the_tram_s_entrances_the_towers_tops() {
	let ends = nav_run(
		r#"
			local out = {}
			for _, t in ipairs(Polestar.Nav.GetTravelData().transports) do
				out[t.id] = { t.a.z or false, t.b.z or false }
			end
			emit(out)"#,
	);
	let near = |v: &Value, z: f64| v.as_f64().is_some_and(|f| (f - z).abs() < 3.0);
	let tram = &ends["tram-stormwind-ironforge"];
	assert!(near(&tram[0], 92.0) && near(&tram[1], 502.0), "the tram's entrances in Stormwind (AreaTrigger 96.6) and Ironforge: {},{}", tram[0], tram[1]);
	let og = &ends["zeppelin-orgrimmar-undercity"];
	assert!(near(&og[0], 54.0), "Orgrimmar's tower top (Frezza at 53.6): {}", og[0]);
}

#[test]
fn the_committed_traveldata_lua_has_the_forever_ships_on_their_dock_maps() {
	let ships = nav_run(
		r#"
			local out = {}
			for _, t in ipairs(Polestar.Nav.GetTravelData().transports) do
				out[t.id] = { t.faction, t.a.map, t.a.f, t.b.map, t.b.f, t.ab, t.ba, t.waitA, t.waitB }
			end
			emit(out)"#,
	);
	let expect = [
		("boat-stormwind-auberdine", json!([1, 1453, "l", 1439, "e"])), // Stormwind Harbor is on Forever's redrawn Stormwind map
		("boat-menethil-southshore", json!([1, 1437, "e", 1424, "e"])),
		("boat-southshore-auberdine", json!([1, 1424, "e", 1439, "e"])),
		("boat-menethil-auberdine", json!([1, 1437, "e", 1439, "e"])),
		("boat-tanaris-powderfuse", json!([3, 1446, "e", 2548, "l"])), // Riverglades: a Forever-only map
	];
	for (id, want) in expect {
		let t = &ships[id];
		assert!(truthy(t), "{id} present");
		let arr = t.as_array().unwrap();
		assert_eq!(json!(arr[..5.min(arr.len())]), want, "{}", id);
		let rest = &arr[5.min(arr.len())..];
		let shown = rest.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(",");
		for secs in rest {
			assert!(secs.as_f64().is_some_and(|s| s > 20.0 && s < 600.0), "{id}: {shown} s");
		}
	}
}

// #4344 (Meta): the Riverglades boat's arrow led to its wharfmasters, 68 and 83 yd from where the boat docks. Every
// ship's end in the committed TravelData.lua (its board point where it has one) is where the ship stops, its
// timetable stop (TaxiPathNode's docked point), within 30 yd (BOARD_YARDS): for a boat, the pier beside it; for a
// zeppelin or an airship, the master on the tower or platform beside the ship.
#[test]
fn every_ship_s_end_in_the_committed_traveldata_lua_is_where_the_ship_stops_4344() {
	let file = forge_addontest::run::root().join("addon/Polestar/Nav/TravelData.lua");
	let out = nav_run(&format!(
		r#"
		local got
		local T = Polestar.Transit
		local reg = T.Register
		T.Register = function(d) got = d; return reg(d) end
		assert(loadfile({}))("Polestar", Polestar)
		local far, seen, done = {{}}, 0, {{}}
		for _, t in ipairs(Polestar.Nav.GetTravelData().transports) do
			local s = got.services[t.id]
			local r = s and s.routes and s.routes[1]
			local route = r and got.routes[r.route]
			if t.kind ~= "tram" and route and not done[t.id] then
				done[t.id] = true
				for side, e in pairs({{ a = t.a, b = t.b }}) do
					local stop = route.stops[r[side][1]]
					local p = e.board or e
					local d = (p.c == stop[3]) and math.floor(((p.wx - stop[4]) ^ 2 + (p.wy - stop[5]) ^ 2) ^ 0.5 + 0.5) or -1
					seen = seen + 1
					if d < 0 or d > 30 then far[#far + 1] = t.id .. " " .. e.name .. " " .. d .. " yd" end
				end
			end
		end
		table.sort(far)
		emit({{ far = #far > 0 and far or false, seen = seen }})"#,
		forge_addontest::lua_string(&file.to_string_lossy())
	));
	assert!(out["seen"].as_i64().unwrap_or(0) >= 28, "every ship's two ends: {out}");
	assert_eq!(out["far"], false, "ends more than 30 yd from where their ship stops");
}

// #4344: in Powderfuse Port, bound for Gadgetzan, the arrow's walk to the boat ends on the pier where the boat docks,
// a few yards from where Meta stood when it came in (Riverglades 80.27,54.34), not at Wharfmaster Whizzbuzz on the
// quay (79.45,52.71, 66 yd from there).
#[test]
fn in_powderfuse_port_the_walk_to_the_boat_ends_where_it_docks_4344() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
		login: true,
		script: r#"
			local nav = stub.nav
			nav.useGameGround()
			nav.maps[2548] = { c = 0, top = -6466.666, bottom = -9700, left = -1891.666, right = -6741.666, name = "Riverglades" }
			nav.era[1446] = { c = 1, top = -5875, bottom = -10475, left = -218.75, right = -7118.75, name = "Tanaris" }
			nav.faction = "Horde"
			local C = nav.Compat
			local _, wx, wy = C.MapToWorld(2548, 77.5, 52, "l") -- in the port, 100 yd inland from Whizzbuzz
			nav.place(wx, wy, 0)
			Polestar.Nav.SetTarget(1446, 52.5, 28, "Gadgetzan", "e")
			local _, mx, my = C.MapToWorld(2548, 80.27, 54.34, "l")
			local out, legs = {}, Polestar.Nav.GetRoute() or {}
			for i, l in ipairs(legs) do
				local nxt = legs[i + 1]
				if l.kind == "walk" and nxt and nxt.transport then
					out = { nxt.transport.id, math.floor(((l.to.wx - mx) ^ 2 + (l.to.wy - my) ^ 2) ^ 0.5 + 0.5) }
				end
			end
			emit(out)"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out[0], "boat-tanaris-powderfuse", "{out}");
	assert!(out[1].as_i64().is_some_and(|d| d <= 10), "the walk ends within 10 yd of where the boat docks: {out}");
}

// The flight points Forever added (`forge data travel`: the Forever client's TaxiNodes rows the Era client lacks,
// with their TaxiPath flights) leave every Era node and flight as the Era client has them: 63 flight masters and
// 268 flights between them, the lengths below the committed file's before they came (0.3.7), among them the
// flights of the Era flight masters the new ones fly to.
#[test]
fn the_committed_traveldata_lua_keeps_every_era_flight_master_and_flight_as_it_was() {
	let out = nav_run(
		r#"
			local d = Polestar.Nav.GetTravelData()
			local forever = { [559] = true, [3203] = true, [3242] = true, [3276] = true }
			local out = { nodes = 0, flights = 0, legs = {} }
			for _, n in ipairs(d.taxi) do
				if not forever[n.id] then out.nodes = out.nodes + 1 end
			end
			for from, list in pairs(d.flights) do
				for i = 1, #list - 1, 2 do
					if not (forever[from] or forever[list[i]]) then out.flights = out.flights + 1 end
					out.legs[from .. ">" .. list[i]] = list[i + 1]
				end
			end
			local n = d.taxiById[5]
			out.lakeshire = { n.c, n.wx, n.wy, n.map, n.x, n.y, n.f, n.faction }
			emit(out)"#,
	);
	assert_eq!((&out["nodes"], &out["flights"]), (&json!(63), &json!(268)));
	let era = [
		("2>5", 3368),
		("5>2", 3374),
		("5>12", 1812),
		("5>71", 1825),
		("71>5", 1884),
		("6>8", 3037),
		("8>6", 3266),
		("8>16", 4902),
		("17>13", 3493),
		("11>21", 14630),
		("21>11", 14918),
		("21>70", 2593),
		("70>21", 2994),
		("56>20", 5646),
		("20>56", 6151),
		("56>21", 8555),
		("52>49", 3639),
		("53>23", 9115),
		("23>25", 3304),
		("25>23", 4252),
	];
	for (leg, yards) in era {
		assert_eq!(out["legs"][leg], yards, "flight {leg}");
	}
	assert_eq!(out["lakeshire"], json!([0, -9429.1, -2231.4, 1433, 30.43, 58.99, "e", 1]), "Lakeshire where the Era client has it");
}

// The Riverglades' Rog'mar (Horde) and Farholde Keep (Alliance), Mount Hyjal's Summit of Eternity and Tainted
// Foothills (both sides): on maps Forever added, which have no Era frame, so their x, y are on the live frame
// (the 11th field "l", no `f`) and the client's map turns them into the node's own world point. Their flights'
// lengths are what players fly: recordings to 2026-11-11 (builds 70862, 70888), at 30 yd/s within a second
// (Stonard -> Rog'mar 170 s over 5085 yd, Rog'mar -> Kargath 120 s over 3607 yd, Hammerfall -> Rog'mar 326 s over
// 9767 yd, Lakeshire -> Farholde Keep 132 s over 3962 yd, Morgan's Vigil -> Farholde Keep 131 s over 3936 yd).
#[test]
fn the_committed_traveldata_lua_has_the_flight_points_forever_added_on_their_live_maps_with_their_flights() {
	let out = nav_run(
		r#"
			local nav = stub.nav
			nav.maps[2548] = { c = 0, top = -6466.666, bottom = -9700, left = -1891.666, right = -6741.666, name = "Riverglades" }
			nav.maps[2482] = { c = 1, top = 6304.166, bottom = 3989.583, left = -922.916, right = -4395.834, name = "Mount Hyjal" }
			local d = Polestar.Nav.GetTravelData()
			local out = {}
			for _, id in ipairs({ 3203, 3276, 559, 3242 }) do
				local n = Polestar.Nav.GetTaxiNode(id)
				local to, from = {}, {}
				local list = d.flights[id] or {}
				for i = 1, #list - 1, 2 do to[#to + 1] = list[i] .. ":" .. list[i + 1] end
				for f, l in pairs(d.flights) do
					for i = 1, #l - 1, 2 do
						if l[i] == id then from[#from + 1] = f end
					end
				end
				table.sort(to)
				table.sort(from)
				local c, wx, wy = nav.Compat.MapToWorld(n.map, n.x, n.y, n.f)
				local off = c == n.c and math.floor(((wx - n.wx) ^ 2 + (wy - n.wy) ^ 2) ^ 0.5 + 0.5) or false
				out[tostring(id)] = { n.name, n.map, n.faction, n.f or "live", off, to, from }
			end
			emit(out)"#,
	);
	assert_eq!(
		out,
		json!({
			"3203": ["Rog'mar, Riverglades", 2548, 2, "live", 0, ["17:9845", "21:3607", "56:4624", "70:3993"], [17, 21, 56, 70]],
			"3276": ["Farholde Keep, Riverglades", 2548, 1, "live", 0, ["5:3917", "71:3676", "8:5193"], [5, 8, 71]],
			"559": ["Summit of Eternity, Mount Hyjal", 2482, 3, "live", 0, ["3242:1866"], [3242]],
			"3242": ["Tainted Foothills, Mount Hyjal", 2482, 3, "live", 0, ["52:3745", "53:3967", "559:1849"], [52, 53, 559]],
		})
	);
}

// The short walk from Stonard's flight master to its inn. Main, 2026-11-21, Fitz: "go back to our original danger
// pathing": an Alliance character walks it too, as before 0.4.2 (0.4.2 refused it).
#[test]
fn stonard_is_walkable_for_both_factions() {
	let out = nav_run(
		r#"
		stub.nav.useGameGround()
		local N = Polestar.Nav
		local a = N.GetTaxiNode(56)
		local inn
		for _, p in ipairs(N.GetTravelData().inns) do if p.npc == 6930 then inn = p end end
		local function walk(faction, level)
			local route = N.PlanRoute({ c = a.c, wx = a.wx, wy = a.wy, map = a.map, target = inn,
				faction = faction, level = level, walkOnly = true })
			if not route then return false end
			assert(#route == 1 and route[1].kind == "walk" and route[1].to.wx == inn.wx and route[1].to.wy == inn.wy)
			return route[1].yards
		end
		emit({ walk(2, 45), walk(2, 1), walk(2, nil), walk(1, 60), walk(1, nil) })"#,
	);
	assert_eq!(out, json!([46, 46, 46, 46, 46]));
}

#[test]
fn doras_boards_the_offered_flight_to_freewind_without_a_known_connection() {
	let out = nav_run(
		r#"
		local N, nav = Polestar.Nav, stub.nav
		nav.useGameGround()
		nav.faction, nav.level = "Horde", 34
		-- #3062: Orgrimmar 45.44,63.90 to the Silithid Invader at 65.21,85.89 in Thousand Needles.
		local p = { c = 1, wx = 1676.146, wy = -4317.945, map = 1454, z = 62, faction = 2, level = 34,
			liveTaxi = true, known = { [23] = true, [30] = true },
			target = { c = 1, wx = -6486.107, wy = -3302.573, map = 1441 } }
		nav.place(p.wx, p.wy, p.c)
		nav.Compat.GetPlayerUnitPosition = function() return p.wx, p.wy, p.z, p.c end
		local function open(nodes)
			nav.taxiMap = { mapID = 1414, nodes = nodes }
			stub.fire("TAXIMAP_OPENED", 1)
		end
		local function first()
			return assert(N.PlanRoute(p))[1]
		end

		assert(first().kind == "walk", "the stored network needs a ground approach with Crossroads unknown")
		open({ { 23, 0 }, { 30, 1 } })
		local leg = first()
		assert(leg.kind == "fly" and leg.from.id == 23 and leg.to.id == 30 and leg.taxiOffer,
			"board the selectable Freewind Post flight at Doras")
		assert(#leg.stops == 2, "the ticket has one selectable destination")

		-- Crossroads is selectable and both stops are known, but the open map doesn't offer Freewind.
		p.known[25] = true
		open({ { 23, 0 }, { 25, 1 }, { 30, 2 } })
		local unoffered = first()
		assert(not unoffered.taxiOffer or unoffered.to.id == 25, "never extend the live ticket to an unoffered stop")
		p.known[25] = nil
		nav.taxiMap = nil
		stub.fire("TAXIMAP_CLOSED")
		assert(first().kind == "walk", "closing the map removes the live boarding leg")
		emit(leg.seconds)"#,
	);
	assert_eq!(out, 299, "Orgrimmar to Crossroads to Freewind Post: (3304 + 5532) / 30 plus two 2-second stops");
}

// A Horde character at Stonard's flight master who knows Rog'mar is flown there (the planner over the committed
// network), in the 170 s players take.
#[test]
fn from_stonard_a_horde_character_who_knows_rog_mar_flies_there() {
	let out = nav_run(
		r#"
			local N, nav = Polestar.Nav, stub.nav
			nav.useGameGround()
			nav.faction, nav.level = "Horde", 45
			nav.place(-10457, -3279, 0)
			local floor = 21.5
			nav.Compat.GetPlayerUnitPosition = function() return nav.player.wx, nav.player.wy, floor, nav.player.c end
			local p = { c = 0, wx = -10457, wy = -3279, z = floor, faction = 2, level = 45, liveTaxi = true,
				known = { [56] = true, [3203] = true }, speed = 7, target = { c = 0, wx = -7930, wy = -4800, label = "Rog'mar" } }
			local function open(state)
				nav.taxiMap = { mapID = 1415, nodes = { { 56, 0 }, { 3203, state } } }
				stub.fire("TAXIMAP_OPENED", 1)
			end
			local function noOffer(why)
				local route = N.PlanRoute(p)
				for _, l in ipairs(route or {}) do assert(not l.taxiOffer, why) end
				return route
			end
			local ordinary = noOffer("knowing a node does not prove live boarding")
			assert(ordinary and ordinary[1].kind == "fly" and ordinary[1].from.id == 56, "ordinary route from the friendly flight master")
			open(2)
			noOffer("unselectable destination")
			open(1)
			nav.taxiMap.mapID = 1414
			noOffer("same player and floor, different taxi map")
			nav.taxiMap.mapID = 1415
			nav.faction = "Alliance"
			noOffer("flight offer cannot be borrowed by the other faction")
			open(1)
			nav.faction = "Horde"
			noOffer("a flight map recorded for the other faction is stale")
			open(1)
			nav.faction, nav.level, p.level = "Horde", nil, nil
			assert(N.PlanRoute(p)[1].taxiOffer, "a selectable flight requires no level reading")
			nav.level, p.level = 45, 45
			floor, p.z = nil, nil
			noOffer("unobserved floor")
			floor, p.z = -4, -4
			local lower = noOffer("stacked floor")
			assert(lower and lower[1].kind == "walk", "the approach from a different floor cannot be skipped")
			floor, p.z = 21.5, 21.5
			p.wx = p.wx - 10
			noOffer("plan begins outside interaction range")
			p.wx = nav.player.wx
			p.walkOnly = true
			for _, l in ipairs(N.PlanRoute(p) or {}) do assert(l.kind == "walk" and not l.taxiOffer, "ghost cannot board") end
			p.walkOnly = nil
			local legs = N.PlanRoute(p)
			assert(legs and legs[1].kind == "fly" and legs[1].from.id == 56 and legs[1].taxiOffer, "board here without a ground approach")
			local flights = N.GetTravelData().flights[56]
			local yards
			for i = 1, #flights - 1, 2 do if flights[i] == 3203 then yards = flights[i + 1] end end
			assert(yards == 5085, "recorded Stonard to Rog'mar flight length")
			assert(legs[#legs].kind == "walk" and legs[#legs].to.wx == -7930 and legs[#legs].to.wy == -4800)
			nav.taxiMap = nil
			stub.fire("TAXIMAP_CLOSED")
			assert(noOffer("closed flight map cannot authorize later boarding"), "closing the map does not close the friendly ground route")
			local out = {}
			for _, l in ipairs(legs or {}) do
				out[#out + 1] = { l.kind, l.kind == "fly" and l.stops and l.stops[#l.stops].id or false, math.floor(l.seconds + 0.5) }
			end
			emit(out)"#,
	);
	let fly: Vec<&Value> = out.as_array().unwrap().iter().filter(|l| l[0] == "fly").collect();
	assert_eq!(fly.len(), 1, "{out}");
	assert_eq!(fly[0][1], 3203, "{out}");
	assert!(fly[0][2].as_f64().is_some_and(|s| (165.0..=180.0).contains(&s)), "{out}");
}

// The Riverglades' inns (players' recordings to 2026-11-11: binds right after Innkeeper Zizplink's, Innkeeper
// Toka's and Barracks Master Harlan's windows, the Hearthstone landing there after): on the map's live frame,
// each with the area of the subzone its innkeeper stands in; and a character bound at one, in Orgrimmar with the
// Hearthstone ready, is sent there by it.
#[test]
fn the_committed_traveldata_lua_has_the_riverglades_inns_and_a_character_bound_at_one_hearths_there() {
	let rows = nav_run(
		r#"
			local out = {}
			for _, inn in ipairs(Polestar.Nav.GetTravelData().inns) do
				if inn.map == 2548 then out[#out + 1] = { inn.npc, inn.names[1], inn.area or false, inn.f or false } end
			end
			table.sort(out, function(a, b) return a[1] < b[1] end)
			emit(out)"#,
	);
	assert_eq!(rows, json!([[255894, "Powderfuse Port", 16727, "l"], [256675, "Rog'mar", 16743, "l"], [257595, "Farholde Keep", 16724, "l"]]));
	let hearth = |faction: &str, bind: &str, x: f64, y: f64| {
		emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
			login: true,
			script: format!(
				r#"
				local nav = stub.nav
				nav.maps[2548] = {{ c = 0, top = -6466.666, bottom = -9700, left = -1891.666, right = -6741.666, name = "Riverglades" }}
				nav.faction, nav.bind = "{faction}", "{bind}"
				nav.items[6948] = 1
				nav.place(1806, -4382, 1) -- Orgrimmar
				Polestar.Nav.SetTarget(2548, {x}, {y}, "{bind}")
				local legs, ci = Polestar.Nav.GetRoute()
				local l = legs and legs[ci or 1]
				emit({{ l and l.kind or false, l and l.to and l.to.npc or false }})"#
			),
			..Default::default()
		})
		.remove(0)
	};
	assert_eq!(hearth("Horde", "Rog'mar", 58.3, 45.5), json!(["hearth", 256675]));
	assert_eq!(hearth("Alliance", "Farholde Keep", 64.4, 83.4), json!(["hearth", 257595]));
	assert_eq!(hearth("Alliance", "Powderfuse Port", 78.5, 54.4), json!(["hearth", 255894]));
}

// Zephras Isle's airships (Forever TaxiPaths 11398 and 11457): with nothing else off the isle, an Alliance Skyborne at
// the Valanaar Skydocks bound for the Kirin Tor camp west of Dalaran rides the skycutter, and a Horde one bound for
// northern Mulgore the airship. Before, the planner knew no way off the isle (and no Hearthstone here).
#[test]
fn from_the_valanaar_skydocks_the_skyborne_ride_the_airships_to_dalaran_and_to_northern_mulgore() {
	let ride = |faction: &str, map: u32, x: f64, y: f64, f: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
			login: true,
			script: format!(
				r#"
				local nav = stub.nav
				nav.useGameGround()
				nav.maps[2521] = {{ c = 2991, top = 4956.25, bottom = 1247.917, left = 4231.25, right = -1331.25, name = "Zephras Isle" }}
				nav.maps[1412] = {{ c = 1, top = 266.666, bottom = -3835.416, left = 2479.167, right = -3675, name = "Mulgore" }}
				nav.era[1416] = {{ c = 0, top = 1500, bottom = -366.667, left = 783.333, right = -2016.667, name = "Alterac Mountains" }}
				nav.faction = "{faction}"
				local _, wx, wy = nav.Compat.MapToWorld(2521, 61.8, 82.4, "l") -- between the two skydocks
				nav.place(wx, wy, 2991)
				Polestar.Nav.SetTarget({map}, {x}, {y}, "There", {f})
				local legs = Polestar.Nav.GetRoute()
				local out = {{}}
				for _, l in ipairs(legs or {{}}) do
					out[#out + 1] = {{ l.kind, l.transport and l.transport.id or false }}
				end
				emit(out)"#
			),
			..Default::default()
		})
		.remove(0)
	};
	let rides = |out: &Value| out.as_array().unwrap().iter().filter(|l| l[0] != "walk").cloned().collect::<Vec<Value>>();
	let alliance = ride("Alliance", 1416, 13.6, 51.6, "\"e\"");
	assert_eq!(rides(&alliance), vec![json!(["airship", "airship-zephras-dalaran"])], "{alliance}");
	let horde = ride("Horde", 1412, 34.8, 26.8, "nil");
	assert_eq!(rides(&horde), vec![json!(["airship", "airship-zephras-mulgore"])], "{horde}");
}

// #1674 (Megabite): on the Rohashi Spires after Lorthuna, the next step's turn-in at Elaadrin Evengale in
// Valanaar said to hearth: the planner knew no way down but walking. The Portal to Valanaar beside her
// sets the player down beside Elaadrin in five seconds. Zephras Isle (uiMap 2521, continent 2991) on its
// live frame (data/forever/map-frames.json), the Hearthstone bound to Valanaar and ready. The client names
// the player's subzone there "Rohashi Spires" (AreaTable 16630): with no height, that is how the planner
// knows the player is up on the spires (#1766).
#[test]
fn from_lorthunas_terrace_to_elaadrin_in_valanaar_the_route_takes_the_portal_down_never_the_hearthstone() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
		login: true,
		script: r#"
			local nav = stub.nav
			nav.useGameGround()
			nav.maps[2521] = { c = 2991, top = 4956.25, bottom = 1247.917, left = 4231.25, right = -1331.25, name = "Zephras Isle" }
			nav.faction = "Alliance"
			nav.items[6948] = 1
			nav.bind = "Valanaar"
			nav.Compat.GetZoneText = function() return "Zephras Isle", "Rohashi Spires" end
			nav.Compat.GetAreaName = function(id) return id == 16630 and "Rohashi Spires" or nil end
			local _, wx, wy = stub.nav.Compat.MapToWorld(2521, 74.87, 53.02, "l")
			nav.place(wx, wy, 2991)
			Polestar.Nav.SetTarget(2521, 66.63, 79.94, "Elaadrin Evengale", "l")
			local legs, ci = Polestar.Nav.GetRoute()
			local r = { kinds = {}, transports = {} }
			for i = ci or 1, legs and #legs or 0 do
				r.kinds[#r.kinds + 1] = legs[i].kind
				if legs[i].transport then r.transports[#r.transports + 1] = tostring(legs[i].transport.id) end
			end
			local ids = {}
			for _, p in ipairs(Polestar.Nav.GetTravelData().portals) do ids[#ids + 1] = p.id end
			r.portals = ids
			emit(r)"#
			.into(),
		..Default::default()
	})
	.remove(0);
	let kinds: Vec<&str> = out["kinds"].as_array().unwrap().iter().filter_map(|v| v.as_str()).collect();
	assert!(!kinds.contains(&"hearth"), "no Hearthstone off the heights ({})", kinds.join(", "));
	assert_eq!(out["transports"], json!(["portal-valanaar"]), "the Portal to Valanaar ({})", kinds.join(", "));
	let portals = out["portals"].as_array().unwrap();
	assert!(portals.contains(&json!("portal-rohashi-spires")), "the shrine's portal up is known too ({portals:?})");
}

// Dalaran's Skyborne Portal (reported on CurseForge: a High Order Skyborne in Dalaran sent to Stormwind was told to run
// to Southshore and on). The Skyborne Portal to Stormwind (Forever's world DB gameobject 631299, Alterac Mountains
// 12.04,56.21) sets a player down in the Wizard's Sanctum's chamber (49.87,86.67 on the live map; 52 recorded uses by 35
// High Order Skyborne, none by any other race). Only a High Order Skyborne (Alliance, race Skyborne) is sent through it.
// The world DB's Skyborne Portal to Dalaran in the chamber (654168) is not a way back: no one is recorded using it, and a
// High Order Skyborne sent there found none (#4933). Alterac Mountains on its Era frame, Stormwind City on its live
// frame (data/forever/map-frames.json), nothing bound, no flights known.
fn skyborne_route(faction: &str, race: &str, from: (u32, f64, f64, &str), to: (u32, f64, f64, &str)) -> Vec<String> {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
		login: true,
		script: format!(
			r#"
			local nav = stub.nav
			nav.useGameGround()
			nav.era[1416] = {{ c = 0, top = 1500, bottom = -366.667, left = 783.333, right = -2016.667, name = "Alterac Mountains" }}
			nav.maps[1453] = {{ c = 0, top = -7995.83, bottom = -9154.17, left = 1722.92, right = -14.584, name = "Stormwind City" }}
			nav.faction, nav.race = "{faction}", "{race}"
			local _, wx, wy = nav.Compat.MapToWorld({fm}, {fx}, {fy}, "{ff}")
			nav.place(wx, wy, 0)
			Polestar.Nav.SetTarget({tm}, {tx}, {ty}, "There", "{tf}")
			local legs, ci = Polestar.Nav.GetRoute()
			local out = {{ "none" }}
			for i = ci or 1, legs and #legs or 0 do
				if legs[i].transport then out[#out + 1] = legs[i].transport.id end
			end
			emit(out)"#,
			fm = from.0,
			fx = from.1,
			fy = from.2,
			ff = from.3,
			tm = to.0,
			tx = to.1,
			ty = to.2,
			tf = to.3,
		),
		..Default::default()
	})
	.remove(0);
	out.as_array().unwrap().iter().filter_map(|v| v.as_str()).skip(1).map(str::to_string).collect()
}

#[test]
fn from_dalaran_a_high_order_skyborne_bound_for_stormwind_takes_the_skyborne_portal_nobody_else_is_sent_through_it() {
	let camp = (1416, 12.3, 55.6, "e");
	let inn = (1453, 60.39, 75.27, "l");
	assert_eq!(skyborne_route("Alliance", "Skyborne", camp, inn), ["portal-skyborne-stormwind", "portal-sanctum-tower"], "through the portal, then up out of the chamber");
	for (faction, race) in [("Alliance", "Human"), ("Horde", "Skyborne"), ("Horde", "Orc")] {
		let route = skyborne_route(faction, race, camp, inn);
		assert!(!route.iter().any(|id| id.starts_with("portal-skyborne")), "{faction} {race}: {route:?}");
	}
}

#[test]
fn from_stormwind_a_high_order_skyborne_bound_for_dalaran_is_not_sent_into_the_chamber_for_a_portal_back() {
	// #4933: "Take the portal to Dalaran" in the Wizard's Sanctum's chamber, where a High Order Skyborne found no portal.
	let inn = (1453, 60.39, 75.27, "l");
	let dalaran = (1416, 12.9, 52.01, "e");
	for (faction, race) in [("Alliance", "Skyborne"), ("Alliance", "Human"), ("Horde", "Skyborne"), ("Horde", "Orc")] {
		let route = skyborne_route(faction, race, inn, dalaran);
		assert!(!route.iter().any(|id| id.starts_with("portal-skyborne") || id == "portal-sanctum-chamber"), "{faction} {race}: {route:?}");
	}
}

// KEPT IN JS: a flight master in a city uses its named city, not the surrounding region (#347) | flight masters, flights, transports and inns come from the client tables and spawn data | each inn gets the AreaTable area of its bind location in its own zone, never a Forever copy of the town | learned walking paths follow recorded breadcrumbs, mark zone borders and break at flights | works with no recordings at all | the CLI writes byte-identical travel.json, TravelData.lua and FlightPaths.lua on every run | with --lua and no --flight-lua the CLI writes FlightPaths.lua beside it, never into the addon | generated TravelData.lua loads under Lua 5.1 and the addon planner routes with it | every committed inn's area is named, in English, like one of its bind locations | a Forever ship calling at three docks: one transport per dock pair, following the loop | a ship stop in the water 12 yd off a pier gets a board point on the deck; a stop on dry ground gets none | an end on dry ground gets the floor nearest its source's height: the entrance under a roof, not the roof | every boat end of the committed TravelData.lua is boarded on dry ground within 30 yd of its stop
