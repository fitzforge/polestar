//! Polestar.Pins (addon/Polestar/Nav/Pins.lua): the shared map/minimap pin service. Real Core/Init.lua +
//! Nav/Nav.xml against tests/lua/stub_nav.lua (map 9000: 20 yd per map percent, origin at its centre; map 9001
//! on continent 1).

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const PRELUDE: &str = r#"
local Pins = Polestar.Pins
local nav = stub.nav
local function at(wx, wy, extra)
	local m, x, y = nav.mapPoint(wx, wy)
	local p = { map = m, x = x, y = y }
	for k, v in pairs(extra or {}) do p[k] = v end
	return p
end
local function frames(layer) return #Pins.GetMinimapFrames(layer) end
-- On the minimap: a frame on it or on its face (Pins.MinimapFace), which holds the pins, the trail and the areas.
local function onMinimap(f)
	local p = f.parent
	return p ~= nil and (p == Minimap or p == Pins.FACE.frame)
end
-- Count SetPoint calls on minimap pin frames.
local setPoints = 0
local origSetPoint = stub.Methods.SetPoint
stub.Methods.SetPoint = function(self, ...)
	if onMinimap(self) then setPoints = setPoints + 1 end
	return origSetPoint(self, ...)
end
local function minimapFrameCount()
	local n = 0
	for _, f in ipairs(stub.frames) do if onMinimap(f) then n = n + 1 end end
	return n
end
"#;

fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
		login: true,
		script: format!("{PRELUDE}{script}"),
		..Default::default()
	})
	.remove(0)
}

fn num(v: &Value) -> f64 {
	v.as_f64().unwrap_or_else(|| panic!("not a number: {v}"))
}

#[test]
fn zone_only_layers_hide_on_continent_and_world_maps_return_in_narrower_views_and_keep_minimap_icons() {
	let out = run(r#"
		local kinds={ [9000]=3, [9002]=2, [9003]=1, [9004]=5 }
		for _,map in ipairs({9002,9003,9004,9005}) do nav.maps[map]=nav.maps[9000] end
		C_Map.GetMapInfo=function(map) return kinds[map] and {mapType=kinds[map]} end
		Pins.SetLayer("services", {at(0,0)}, {minMapType=3})
		Pins.SetLayer("guide", {at(0,50)})
		local counts={}
		for _,map in ipairs({9000,9002,9003,9004,9005,9000}) do
			nav.showWorldMap(map)
			counts[#counts+1]=#nav.pins()
		end
		emit({world=counts,minimap=frames("services")})
	"#);
	assert_eq!(out, json!({ "world": [2, 1, 1, 2, 1, 2], "minimap": 1 }));
}

// A dense layer (rares, treasures, a target's spawn spots: many pins) is a zone-and-narrower layer on the world map
// and as present as any on the minimap; the target, the route and the layers that are not dense stay on a continent,
// the world and the cosmos, and a dense pin's area goes with its pin. A view whose type the client does not say
// (9005) shows the dense layer rather than lose it for no reason.
#[test]
fn dense_layers_show_on_zone_maps_and_the_minimap_never_on_a_continent_the_world_or_the_cosmos() {
	let out = run(r#"
		local kinds={ [9000]=3, [9002]=2, [9003]=1, [9004]=5, [9006]=0 }
		for _,map in ipairs({9002,9003,9004,9005,9006}) do nav.maps[map]=nav.maps[9000] end
		C_Map.GetMapInfo=function(map) return kinds[map] and {mapType=kinds[map]} end
		Pins.SetLayer("rares.rare", {at(0,0), at(40,0,{area=40})}, {dense=true})
		Pins.SetLayer("nav.target", {at(0,50)})
		Pins.SetLayer("nav.route", {at(0,100)}, {minimap=false})
		local seen={}
		for _,map in ipairs({9000,9002,9003,9006,9004,9005,9000}) do
			nav.showWorldMap(map)
			local names={}
			for _,f in ipairs(nav.pins()) do names[#names+1]=f.data.layer.name end
			table.sort(names)
			seen[#seen+1]={map,table.concat(names," "),#nav.pins("areas")}
		end
		emit({world=seen,minimap=frames("rares.rare")})
	"#);
	let zone = "nav.route nav.target rares.rare rares.rare";
	let wide = "nav.route nav.target";
	assert_eq!(out, json!({ "world": [[9000, zone, 1], [9002, wide, 0], [9003, wide, 0], [9006, wide, 0], [9004, zone, 1], [9005, zone, 1], [9000, zone, 1]], "minimap": 2 }));
}

// #2973: on a continent's map the quest layers' pins (summary layers) are one pin per zone, its badge their count and
// its tooltip each layer's; a cave's pins count for its zone, areas wait for the zone's map, a layer without a
// summary keeps its pins, and a click opens the zone's map. On the zone's map every pin is back.
#[test]
fn summary_layers_show_one_pin_per_zone_on_a_continent_map_and_every_pin_on_the_zone_map_2973() {
	let out = run(r#"
		nav.maps[9010]={ c=0, top=3000, bottom=-3000, left=3000, right=-3000, name="Mainland" }
		nav.maps[9003]={ c=0, top=1000, bottom=-1000, left=-1000, right=-3000, name="Eastvale" }
		nav.maps[9004]={ c=0, top=200, bottom=-200, left=200, right=-200, name="Cave" }
		local info={ [9010]={mapType=2,name="Mainland"}, [9000]={mapType=3,parentMapID=9010,name="Testshire"},
			[9003]={mapType=3,parentMapID=9010,name="Eastvale"}, [9004]={mapType=4,parentMapID=9000,name="Cave"} }
		C_Map.GetMapInfo=function(map) return info[map] end
		local opened
		WorldMapFrame.SetMapID=function(_, map) opened=map end
		Pins.SetLayer("quests.turnin", { at(100,100,{icon="map:quest-turnin"}), at(-100,100,{icon="map:quest-turnin"}),
			{map=9004,x=50,y=50,icon="map:quest-turnin"} }, {summary="Hand-ins", minimap=false})
		Pins.SetLayer("quests.objectives", { at(300,300,{icon="map:kill",area=40}), at(300,-300,{icon="map:kill"}),
			at(-300,0,{icon="map:loot"}), {map=9003,x=50,y=50,icon="map:kill"} }, {summary="Objectives", minimap=false})
		Pins.SetLayer("guide", {at(0,50)}, {minimap=false})
		nav.showWorldMap(9010)
		local r={ continent={}, areas=#nav.pins("areas") }
		local home
		for _,f in ipairs(nav.pins()) do
			local p=f.data.pin
			r.continent[#r.continent+1]=(f.data.layer.name).."|"..tostring(p.zone or "-").."|"..tostring(p.badge or "-")
			if p.zone==9000 then home=p end
		end
		table.sort(r.continent)
		local lines={}
		home.tooltip({SetText=function(_,s) lines[#lines+1]=s end, AddLine=function(_,s) lines[#lines+1]=s end})
		r.lines=lines
		r.stack=#(home.stack or {})
		home.onClick("LeftButton")
		r.opened=opened
		nav.showWorldMap(9000)
		r.zone=#nav.pins()
		r.zoneAreas=#nav.pins("areas")
		emit(r)
	"#);
	assert_eq!(out["continent"], json!(["guide|-|-", "summary|9000|6", "summary|9003|1"]));
	assert_eq!(out["areas"], 0, "areas wait for the zone's map");
	assert_eq!(out["lines"], json!(["Testshire", "Hand-ins: 3", "Objectives: 3", "Click to open the zone's map"]));
	assert_eq!(out["stack"], 2, "one glyph per layer");
	assert_eq!(out["opened"], 9000);
	assert_eq!(out["zone"], 7, "every pin on the zone's map");
	assert_eq!(out["zoneAreas"], 1);
}

#[test]
fn a_500_pin_layer_costs_nothing_per_frame_while_the_player_stands_still() {
	let out = run(r#"
		local pins = {}
		local seed = 7
		local function rnd() seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648 end
		for i = 1, 500 do pins[i] = at(rnd() * 1600 - 800, rnd() * 1600 - 800, { tooltip = "pin " .. i }) end
		Pins.SetLayer("quests", pins, { world = true, minimap = true })
		local r = {}
		r.drawn = frames("quests")
		stub.advance(1)                                  -- settle
		setPoints = 0
		local updates = 0
		for _, f in ipairs(stub.frames) do
			if onMinimap(f) and f.scripts.OnUpdate then updates = updates + 1 end
		end
		stub.advance(3)                                  -- stand still for 3 s
		r.stillSetPoints = setPoints
		r.driverShown = Pins.driver:IsShown()
		r.pinOnUpdates = updates
		nav.place(40, 30)                                -- move
		stub.advance(0.3)
		r.movingSetPoints = setPoints
		r.drawnAfterMove = frames("quests")
		r.created = minimapFrameCount()
		for _ = 1, 3 do                                  -- walk back and forth: frames are reused
			nav.place(0, 0); stub.advance(0.3)
			nav.place(40, 30); stub.advance(0.3)
		end
		r.createdAfter = minimapFrameCount()
		stub.advance(1)
		r.driverIdle = not Pins.driver:IsShown()
		local inside = 0
		for _, p in ipairs(pins) do
			local _, wx, wy = nav.Compat.MapToWorld(p.map, p.x, p.y)
			if (wx - 40) ^ 2 + (wy - 30) ^ 2 <= (466 + 2 / 3) ^ 2 / 4 then inside = inside + 1 end
		end
		r.inside = inside
		emit(r)"#);
	assert_eq!(out["stillSetPoints"], 0, "no repositioning while stationary");
	assert_eq!(out["driverShown"], false, "the update driver is asleep");
	assert_eq!(out["pinOnUpdates"], 0, "pin frames have no OnUpdate scripts");
	assert!(num(&out["movingSetPoints"]) > 0.0, "moving repositions pins");
	let drawn = num(&out["drawn"]);
	assert!(drawn > 0.0 && drawn < 500.0, "distance-filtered ({drawn} of 500 drawn)");
	assert_eq!(out["drawnAfterMove"], out["inside"], "exactly the pins within the minimap view radius");
	assert_eq!(out["createdAfter"], out["created"], "pooled: no new frames on repeat visits");
	assert_eq!(out["driverIdle"], true);
}

#[test]
fn layer_changes_in_one_frame_share_one_minimap_redraw_which_visits_only_the_pins_near_the_player() {
	let out = run(r#"
		local seed = 11
		local function rnd() seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648 end
		local here, there = {}, {}
		for i = 1, 2000 do here[i] = at(rnd() * 2000 - 1000, rnd() * 2000 - 1000) end
		for i = 1, 2000 do there[i] = { map = 9001, x = rnd() * 100, y = rnd() * 100 } end
		nav.place(0, 0)                                  -- a grid corner: four squares around the player
		stub.advance(1)
		local r = {}
		local draws = Pins.stats.draws
		Pins.SetLayer("a", here, { world = true, minimap = true })
		Pins.SetLayer("b", there, { world = true, minimap = true })
		Pins.SetLayer("a", here, { world = true, minimap = true })
		r.sameFrame = Pins.stats.draws - draws
		stub.advance(0.05)
		r.nextFrame = Pins.stats.draws - draws
		local visited = Pins.stats.visited
		nav.place(1, 1)
		stub.advance(0.3)
		r.visited = Pins.stats.visited - visited
		r.draws = Pins.stats.draws - draws - r.nextFrame
		r.drawn = frames("a")
		r.far = frames("b")
		local inside = 0
		for _, p in ipairs(here) do
			local _, wx, wy = nav.Compat.MapToWorld(p.map, p.x, p.y)
			if (wx - 1) ^ 2 + (wy - 1) ^ 2 <= (466 + 2 / 3) ^ 2 / 4 then inside = inside + 1 end
		end
		r.inside = inside
		emit(r)"#);
	assert_eq!(out["sameFrame"], 0, "nothing is drawn while the frame is still changing layers");
	assert_eq!(out["nextFrame"], 1, "one redraw for three layer changes");
	assert_eq!(out["far"], 0, "pins on another continent are not drawn");
	assert_eq!(out["drawn"], out["inside"], "exactly the pins within the minimap view radius");
	let (draws, visited) = (num(&out["draws"]), num(&out["visited"]));
	assert!(draws >= 1.0 && visited / draws < 1000.0, "a redraw examined {} of 4000 pins", visited / draws);
}

#[test]
fn layer_visibility_hides_and_restores_a_layer_on_both_surfaces_even_before_it_exists() {
	let out = run(r#"
		local r = {}
		Pins.SetLayerVisible("maps.inns", false)
		Pins.SetLayer("maps.inns", { at(50, 0, { tooltip = "Inn" }), at(-50, 0) })
		Pins.SetLayer("quests", { at(0, 50) })
		nav.showWorldMap(9000)
		r.hidden = { frames("maps.inns"), frames("quests"), #nav.pins() }
		Pins.SetLayerVisible("maps.inns", true)
		r.shown = { frames("maps.inns"), frames("quests"), #nav.pins() }
		r.visible = Pins.IsLayerVisible("maps.inns")
		Pins.ClearLayer("maps.inns")
		r.cleared = { frames("maps.inns"), #nav.pins(), Pins.IsLayerVisible("maps.inns") }
		emit(r)"#);
	assert_eq!(out["hidden"], json!([0, 1, 1]));
	assert_eq!(out["shown"], json!([2, 1, 3]));
	assert_eq!(out["visible"], true);
	assert_eq!(out["cleared"], json!([0, 1, false]));
}

#[test]
fn edge_clamping_is_per_layer_an_edge_layer_pins_far_targets_to_the_rim_others_drop_them() {
	let out = run(r#"
		nav.viewRadius = 200                             -- 140 px minimap: 0.35 px per yard
		Pins.SetLayer("near", { at(0, -900) }, { edge = false })
		Pins.SetLayer("far", { at(0, -900) }, { edge = true })
		Pins.SetLayer("inside", { at(100, 0) }, { edge = true })
		local f = Pins.GetMinimapFrames("far")[1]
		local _, _, _, x, y = f:GetPoint(1)
		local g = Pins.GetMinimapFrames("inside")[1]
		local _, _, _, ix, iy = g:GetPoint(1)
		emit({ near = #Pins.GetMinimapFrames("near"), x = x, y = y, edge = f.edge:IsShown(), fill = f.fill:IsShown(),
			rot = f.edge:GetRotation(), ix = ix, iy = iy, insideEdge = g.edge:IsShown() })"#);
	assert_eq!(out["near"], 0);
	let limit = 70.0 - 14.0 * 0.7 * 0.35; // a 14 px pin at 0.7 at zoom 0
	let (x, y) = (num(&out["x"]), num(&out["y"]));
	assert!((x - limit).abs() < 1e-6 && y.abs() < 1e-6, "clamped to the rim: {x},{y}");
	assert_eq!(json!([out["edge"], out["fill"]]), json!([true, false]));
	assert!((num(&out["rot"]) + std::f64::consts::PI / 2.0).abs() < 1e-6, "pointer turned east");
	assert!(num(&out["ix"]).abs() < 1e-6 && (num(&out["iy"]) - 35.0).abs() < 1e-6, "in-range edge pins sit where they are");
	assert_eq!(out["insideEdge"], false);
}

#[test]
fn the_world_map_redraws_for_the_map_being_viewed_converting_world_era_frame_and_other_map_pins() {
	let out = run(r#"
		Polestar.RegisterMapFrames({ era = { [9000] = { c = 0, top = 1030, bottom = -970, left = 960, right = -1040 } } })
		local clicked
		Pins.SetLayer("maps.taxi", {
			{ map = 9000, x = 25, y = 75, tooltip = function(tip) tip:SetText("Flight master"); tip:AddLine("known", 1, 1, 1) end,
				onClick = function(button) clicked = button end },
			{ map = 9000, x = 50, y = 50, f = "e" },            -- Era frame: world (30, -40)
			{ c = 0, wx = 0, wy = 0 },                          -- world position
			{ map = 9001, x = 50, y = 50 },                     -- continent 1
		})
		local function snapshot()
			local out = {}
			for _, pin in ipairs(nav.pins()) do
				local x, y = nav.worldPoint(pin)
				assert(math.abs(x - pin.data.x) < 1e-9 and math.abs(y - pin.data.y) < 1e-9, "drawn where its data says")
				out[#out + 1] = { pin.data.x / 100, pin.data.y / 100 }
			end
			table.sort(out, function(a, b) return a[1] < b[1] end)
			return out
		end
		local r = {}
		nav.showWorldMap(9000)
		r.home = snapshot()
		local pins = nav.pins()
		for _, pin in ipairs(pins) do
			if pin.data.x == 25 then
				r.tooltip = nav.tooltipOf(pin)
				nav.click(pin, "LeftButton")
				stub.RunScript(pin, "OnEnter")            -- pressed on the pin, released off it: no click
				stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
				stub.RunScript(pin, "OnLeave")
				stub.fire("GLOBAL_MOUSE_UP", "LeftButton")
				stub.RunScript(pin, "OnEnter")            -- the right button is the map's (zoom out)
				stub.fire("GLOBAL_MOUSE_DOWN", "RightButton")
				stub.fire("GLOBAL_MOUSE_UP", "RightButton")
				stub.RunScript(pin, "OnLeave")
				r.mouse = pin:IsMouseEnabled()
				r.passThrough = pin.passThrough
				r.level = pin:GetFrameLevel()
			end
		end
		r.clicked = clicked
		nav.showWorldMap(9001)
		r.other = snapshot()
		WorldMapFrame:Hide()
		Pins.SetLayer("maps.taxi", { { map = 9001, x = 10, y = 10 } })
		nav.showWorldMap(9001)
		r.reopened = snapshot()
		emit(r)"#);
	assert_eq!(out["home"], json!([[0.25, 0.75], [0.5, 0.5], [0.52, 0.485]]));
	assert_eq!(out["tooltip"], json!(["Flight master", "known"]));
	assert_eq!(out["clicked"], "LeftButton");
	assert_eq!(out["mouse"], true);
	assert_eq!(out["passThrough"], json!(["RightButton"]), "the right button goes through to the map (zoom out)");
	assert_eq!(out["level"], 2060, "at the map's PIN_FRAME_LEVEL_SUPER_TRACKED_QUEST");
	assert_eq!(out["other"], json!([[0.5, 0.5]]));
	assert_eq!(out["reopened"], json!([[0.1, 0.1]]));
}

#[test]
fn a_pin_s_area_draws_a_disc_of_its_radius_in_yards_under_the_world_map_pins() {
	let out = run(r#"
		WorldMapFrame.Child:SetSize(1000, 1000)
		Pins.SetLayer("quests.objectives", {
			{ map = 9000, x = 40, y = 40, area = 60, color = { 1, 0.5, 0.5, 1 } },  -- 60 yd = 3 % of map 9000
			{ map = 9000, x = 60, y = 60 },
		})
		nav.showWorldMap(9000)
		local r = { pins = #nav.pins() }
		local areas = nav.pins("areas")
		r.areas = #areas
		local a = areas[1]
		r.size = { a.width, a.height }
		r.at = { nav.worldPoint(a) }
		r.level = a:GetFrameLevel()
		r.mouse = a:IsMouseEnabled() and true or false
		local _, _, _, alpha = a.tex:GetVertexColor()
		r.alpha = alpha
		Pins.SetLayer("quests.objectives", { { map = 9000, x = 40, y = 40 } })
		r.cleared = #nav.pins("areas")
		emit(r)"#);
	assert_eq!(out["pins"], 2);
	assert_eq!(out["areas"], 1);
	let size: Vec<f64> = out["size"].as_array().unwrap().iter().map(|v| num(v).round()).collect();
	assert_eq!(size, vec![60.0, 60.0], "diameter: 2 x 3 % of a 1000 px canvas");
	assert_eq!(out["at"], json!([40, 40]));
	assert_eq!(out["level"], 2010, "at the map's PIN_FRAME_LEVEL_QUEST_BLOB");
	assert_eq!(out["mouse"], false);
	let alpha = num(&out["alpha"]);
	assert!(alpha > 0.0 && alpha < 0.5, "a faint disc");
	assert_eq!(out["cleared"], 0);
}

// The objective areas of held quests (Quests/Tracker.lua) are no frames the mouse reads: a left click released within
// a few pixels of its press, on the map and on no pin or button, goes to the pin of the disc or hull under it.
#[test]
fn a_left_click_on_an_area_or_a_hull_whose_pin_has_a_click_is_that_pin_s_click_a_drag_and_the_right_button_are_not() {
	let out = run(r#"
		WorldMapFrame.Child:SetSize(1000, 1000)
		local clicks = {}
		local function named(name) return function(button, owner) clicks[#clicks + 1] = name .. ":" .. tostring(button) .. ":" .. tostring(owner) end end
		local function yards(wx, wy) local _, x, y = nav.mapPoint(wx, wy); return x, y end
		local dx, dy = yards(400, -400)
		Pins.SetLayer("quests.objectives", {
			{ map = 9000, x = 30, y = 30, area = 60, areaOnly = true, onClick = named("disc") },
			{ map = 9000, x = dx, y = dy, area = 1, areaOnly = true, hull = { 360, -360, 440, -360, 440, -440, 360, -440 }, onClick = named("hull") },
			{ map = 9000, x = 80, y = 80, area = 60, areaOnly = true },
		})
		nav.showWorldMap(9000)
		WorldMapFrame.ScrollContainer.IsMouseOver = function() return true end
		local c = WorldMapFrame.Child
		local l, t, s = c:GetLeft() or 0, c:GetTop() or 0, c:GetEffectiveScale() or 1
		local function at(px, py, up)
			stub.cursor = { (l + px / 100 * 1000) * s, (t - py / 100 * 1000) * s }
			stub.fire("GLOBAL_MOUSE_DOWN", "LeftButton")
			if up then stub.cursor = { stub.cursor[1] + up, stub.cursor[2] } end
			stub.fire("GLOBAL_MOUSE_UP", "LeftButton")
		end
		at(30, 30)                      -- the disc's centre
		at(31, 30)                      -- inside the disc
		at(36, 30)                      -- outside it
		at(dx, dy)                      -- the hull's centre
		at(dx + 6, dy)                  -- beyond its edge
		at(80, 80)                      -- an area with no click
		at(30, 30, 10)                  -- a drag
		local drag = #clicks
		stub.fire("GLOBAL_MOUSE_DOWN", "RightButton"); stub.fire("GLOBAL_MOUSE_UP", "RightButton")
		emit({ clicks = clicks, drag = drag, after = #clicks })"#);
	let clicks: Vec<String> = out["clicks"].as_array().unwrap_or(&vec![]).iter().map(|c| c.as_str().unwrap().to_string()).collect();
	assert_eq!(clicks, vec!["disc:LeftButton:nil", "disc:LeftButton:nil", "hull:LeftButton:nil"], "{out}");
	assert_eq!(out["drag"], 3, "a drag is the map's panning");
	assert_eq!(out["after"], 3, "so is the right button");
}

#[test]
fn a_layer_with_minimapareas_draws_its_areas_on_the_minimap_too_cut_at_the_rim_areaonly_pins_draw_no_pin() {
	let out = run(r#"
		nav.viewRadius = 200                                             -- 70 px for 200 yd: 0.35 px a yard
		local function areas(layer)
			local r = {}
			for _, t in ipairs(Pins.GetMinimapAreas(layer)) do
				local _, _, _, x, y = t:GetPoint(1)
				r[#r + 1] = { math.floor(x + 0.5), math.floor(y + 0.5), math.floor(t.width + 0.5), t.mask ~= nil }
			end
			table.sort(r, function(a, b) return a[1] > b[1] end)
			return r
		end
		Pins.SetLayer("spawns", {
			at(100, 0, { area = 60, areaOnly = true, color = { 1, 0.5, 0.5, 1 } }),   -- in view
			at(0, 240, { area = 60, areaOnly = true }),                               -- centre past the rim, disc reaching in
			at(0, 300, { area = 60, areaOnly = true }),                               -- out of reach
		}, { minimapAreas = true })
		Pins.SetLayer("quests.objectives", { at(-50, 0, { area = 60 }) })        -- no minimapAreas: the pin only
		stub.advance(0.3)
		local r = { areas = areas("spawns"), pins = frames("spawns"), quests = { frames("quests.objectives"), #Pins.GetMinimapAreas("quests.objectives") } }
		local t = Pins.GetMinimapAreas("spawns")[1]
		local _, _, _, alpha = t:GetVertexColor()
		r.alpha = alpha
		local mask = t.mask
		r.mask = { mask.texture, math.floor(mask.width + 0.5) }
		nav.place(100, 0); stub.advance(0.3)
		r.moved = areas("spawns")
		GetMinimapShape = function() return "SQUARE" end
		nav.place(0, 0); stub.advance(0.3)
		r.square = #areas("spawns")
		r.squareMask = { mask.texture, math.floor(mask.width + 0.5) }
		GetMinimapShape = nil
		nav.showWorldMap(9000)
		r.world = { #nav.pins("areas"), #nav.pins() }
		Pins.ClearLayer("spawns")
		stub.advance(0.3)
		r.cleared = #Pins.GetMinimapAreas("spawns")
		emit(r)"#);
	assert_eq!(out["areas"], json!([[0, 35, 42, true], [-84, 0, 42, true]]), "discs 2 x 60 yd wide where the player sees them, one reaching in past the rim");
	assert_eq!(out["pins"], 0, "areaOnly: no pin frame");
	assert_eq!(out["quests"], json!([1, 0]), "a layer without minimapAreas keeps its areas on the world map");
	let alpha = num(&out["alpha"]);
	assert!(alpha > 0.0 && alpha < 0.5, "a faint disc");
	assert_eq!(out["mask"], json!([r"Interface\AddOns\Polestar\Media\Nav\pin-fill", 213]), "masked to the round minimap: pin-fill's disc over its width");
	assert_eq!(out["moved"][0], json!([0, 0, 42, true]), "the disc follows the player");
	assert_eq!(out["square"], 3, "a square minimap's corners reach further");
	assert_eq!(out["squareMask"], json!([r"Interface\Buttons\WHITE8X8", 140]));
	assert_eq!(out["world"], json!([4, 1]), "every area on the world map; only the plain pin as a pin");
	assert_eq!(out["cleared"], 0);
}

// The corners of each piece a hull is cut from (upper left, upper right, lower right, lower left; local units
// around the rectangle's centre, y up), from the rectangle's size and the pieces' vertex offsets; their areas
// and whether every corner lies inside the outline.
const PIECES: &str = r#"
local function area(pts)
	local a = 0
	for i = 1, #pts, 2 do
		local j = i + 2 > #pts and 1 or i + 2
		a = a + pts[i] * pts[j + 1] - pts[j] * pts[i + 1]
	end
	return math.abs(a) / 2
end
local function inside(outline, x, y)
	local sign = 0
	for i = 1, #outline, 2 do
		local j = i + 2 > #outline and 1 or i + 2
		local c = (outline[j] - outline[i]) * (y - outline[i + 1]) - (outline[j + 1] - outline[i + 1]) * (x - outline[i])
		if math.abs(c) > 1e-6 then
			local s = c > 0 and 1 or -1
			if sign ~= 0 and s ~= sign then return false end
			sign = s
		end
	end
	return true
end
local function pieces(texs, used, w, h, outline)
	local hw, hh = w / 2, h / 2
	local r = { fill = 0, rim = 0, inside = true, alphas = {}, masked = true, shown = true }
	for k = 1, used do
		local t, o = texs[k], texs[k].vertexOffset
		local q = { -hw + o[1], hh + o[2], hw + o[5], hh + o[6], hw + o[7], -hh + o[8], -hw + o[3], -hh + o[4] }
		local _, _, _, a = t:GetVertexColor()
		local key = math.floor(a * 100 + 0.5)
		r.alphas[key] = (r.alphas[key] or 0) + 1
		if a < 0.5 then r.fill = r.fill + area(q) else r.rim = r.rim + area(q) end
		for i = 1, 8, 2 do
			if not inside(outline, q[i], q[i + 1]) then
				local near = false
				for j = 1, #outline, 2 do near = near or (math.abs(outline[j] - q[i]) < 1e-6 and math.abs(outline[j + 1] - q[i + 1]) < 1e-6) end
				if not near then r.inside = false end
			end
		end
		if t.mask == nil then r.masked = false end
		if not t:IsShown() then r.shown = false end
	end
	r.outline = area(outline)
	return r
end
"#;

#[test]
fn a_hull_is_a_region_cut_from_pieces_that_tile_it_exactly_with_a_rim_kept_thin_on_screen_on_the_minimap_walking_only_moves_it() {
	let out = run(&(PIECES.to_string()
		+ r#"
		WorldMapFrame.Child:SetSize(1000, 1000)                          -- map 9000: 0.5 canvas units a yard

		nav.viewRadius = 200                                             -- 0.35 px a yard
		local offsets = 0
		local orig = stub.Methods.SetVertexOffset
		stub.Methods.SetVertexOffset = function(...) offsets = offsets + 1; return orig(...) end
		-- A diamond 200 yd north to south and 300 yd east to west around the origin.
		Pins.SetLayer("spawns", {
			{ c = 0, wx = 0, wy = 0, hull = { 100, 0, 0, 150, -100, 0, 0, -150 }, areaOnly = true, color = { 1, 0.5, 0.5, 0.8 } },
		}, { minimapAreas = true })
		nav.showWorldMap(9000)
		local r = {}
		local hulls = nav.pins("hulls")
		local pin = hulls[1]
		local x, y = nav.worldPoint(pin)
		r.world = { #hulls, #nav.pins(), pin:GetFrameLevel(), pin:IsMouseEnabled() and true or false,
			x / 100, y / 100, pin.width, pin.height, pin.used }
		r.worldPieces = pieces(pin.texs, pin.used, pin.width, pin.height, pin.outline)
		WorldMapFrame.ScrollContainer.currentScale = 2                   -- zoomed in: the rim halves in canvas units
		stub.runMapFrame(WorldMapFrame, 0)
		r.zoomed = pieces(pin.texs, pin.used, pin.width, pin.height, pin.outline)
		stub.advance(0.3)
		local mm = Pins.GetMinimapHulls("spawns")
		local rec = mm[1]
		r.minimap = { #mm, rec.used, rec.texs[1].width, rec.texs[1].height, rec.x, rec.y }
		r.minimapPieces = pieces(rec.texs, rec.used, rec.texs[1].width, rec.texs[1].height, rec.outline)
		offsets = 0
		nav.place(50, 0); stub.advance(0.3)                              -- walk 50 yd north
		r.walked = { offsets, rec.x, rec.y, #Pins.GetMinimapHulls("spawns") }
		nav.viewRadius = 100; stub.advance(0.3)                          -- zoom in: laid out again
		r.zoomedMinimap = { offsets > 0, rec.texs[1].width, rec.texs[1].height }
		r.stats = Pins.AreaStats()
		Pins.ClearLayer("spawns")
		stub.advance(0.3)
		r.cleared = { #nav.pins("hulls"), #Pins.GetMinimapHulls("spawns"), rec.texs[1]:IsShown() }
		emit(r)"#));
	let w = &out["world"];
	assert_eq!(json!([w[0], w[1], w[2], w[3]]), json!([1, 0, 2010, false]), "one region under every pin (PIN_FRAME_LEVEL_QUEST_BLOB), no pin, no mouse");
	assert_eq!(json!([w[4], w[5]]), json!([0.5, 0.5]), "centred on its centre");
	assert_eq!([num(&w[6]).round(), num(&w[7]).round()], [150.0, 100.0], "300 x 200 yd at 0.5 canvas units a yard");
	assert_eq!(w[8], 5, "a 4-gon: one fill quad and a rim quad per side");
	let near = |a: f64, b: f64, eps: f64, msg: &str| assert!((a - b).abs() <= eps, "{msg}: {a} vs {b}");
	let wp = &out["worldPieces"];
	near(num(&wp["outline"]), 7500.0, 1e-6, "the outline is the diamond");
	near(num(&wp["fill"]) + num(&wp["rim"]), num(&wp["outline"]), 1e-6, "fill and rim tile the outline: no gap, no overlap");
	assert_eq!(wp["inside"], true, "every piece lies inside the outline");
	assert_eq!(wp["alphas"], json!({ "16": 1, "56": 4 }), "fill 0.2, rim 0.7, times the colour alpha 0.8");
	let perimeter = 4.0 * 75f64.hypot(50.0);
	near(num(&wp["rim"]) / perimeter, 1.5, 0.05, "the rim is 1.5 units wide");
	let zoomed = &out["zoomed"];
	near(num(&zoomed["rim"]) / perimeter, 0.75, 0.03, "zoomed in twice: 0.75 canvas units, still 1.5 on screen");
	near(num(&zoomed["fill"]) + num(&zoomed["rim"]), num(&zoomed["outline"]), 1e-6, "still tiled exactly");
	let round2 = |v: &Value| -> Vec<f64> { v.as_array().unwrap().iter().map(|x| (num(x) * 100.0).round() / 100.0).collect() };
	assert_eq!(round2(&out["minimap"]), vec![1.0, 5.0, 105.0, 70.0, 0.0, 0.0], "300 x 200 yd at 0.35 px a yard, around the player");
	let mp = &out["minimapPieces"];
	near(num(&mp["fill"]) + num(&mp["rim"]), num(&mp["outline"]), 1e-6, "the minimap pieces tile the outline too");
	assert_eq!(mp["inside"], true);
	assert_eq!(mp["masked"], true, "every piece is cut at the rim");
	assert_eq!(mp["shown"], true);
	assert_eq!(round2(&out["walked"]), vec![0.0, 0.0, -17.5, 1.0], "walking moves the anchor only: no vertex offset set");
	let zm = &out["zoomedMinimap"];
	assert_eq!((zm[0].clone(), num(&zm[1]).round(), num(&zm[2]).round()), (json!(true), 210.0, 140.0));
	assert_eq!(out["stats"], json!({ "world": { "hulls": 1, "pieces": 5, "discs": 0 }, "minimap": { "hulls": 1, "pieces": 5, "discs": 0 } }));
	assert_eq!(out["cleared"], json!([0, 0, false]));
}

// Issue #55: the world map pool released its pins in pairs() order over a frame-keyed table, so which frame
// drew which pin after a redraw (and how many pieces each hull frame had made) hung on table addresses, and
// changed from run to run.
#[test]
fn world_map_redraws_hand_every_pin_frame_back_the_pin_it_showed_and_no_hull_frame_grows_pieces_it_does_not_need() {
	let out = run(r#"
		WorldMapFrame.Child:SetSize(1000, 1000)
		local pins = {}
		for k = 3, 14 do                                                -- hulls of 3 to 14 corners, each with a pin and a disc
			local cx, cy, hull = (k - 8) * 120, (k % 4) * 150 - 200, {}
			for i = 1, k do
				local a = 2 * math.pi * (i - 1) / k
				hull[2 * i - 1], hull[2 * i] = cx + 60 * math.cos(a), cy + 60 * math.sin(a)
			end
			pins[#pins + 1] = { c = 0, wx = cx, wy = cy, hull = hull, area = 40, priority = k % 3 }
		end
		Pins.SetLayer("spawns", pins)
		local kinds = { "pins", "hulls", "areas" }
		local function owners()
			local r, n = {}, 0
			for _, kind in ipairs(kinds) do
				for _, pin in ipairs(Pins.GetWorldFrames(kind)) do
					r[pin], n = pin.data.pin, n + 1
				end
			end
			return r, n
		end
		nav.showWorldMap(9000)
		local first, shown = owners()
		local r = { shown = shown, moved = 0, spare = 0 }
		for _ = 1, 4 do
			WorldMapFrame:Hide()
			nav.showWorldMap(9000)                                      -- the same pins drawn again
			local now = owners()
			for frame, pin in pairs(first) do
				if now[frame] ~= pin then r.moved = r.moved + 1 end
			end
		end
		for frame in pairs(first) do
			if frame.texs and #frame.texs > frame.used then r.spare = r.spare + 1 end
		end
		emit(r)"#);
	assert_eq!(out["shown"], 36, "12 pins, 12 hulls, 12 discs");
	assert_eq!(out["moved"], 0, "every frame draws the pin it drew before");
	assert_eq!(out["spare"], 0, "every hull frame holds exactly the pieces of its own hull");
}

// Issue #1622: with Options > Map > Quest markers > World map objectives on (worst with its spots drawn as areas),
// scrolling OpenMap's map dropped to 10 fps. The world map laid out and held the hulls of the whole viewed map (on
// OpenMap's map often a whole continent) however little of it the view showed, and laid every one out again at
// each step of a zoom. Now only the hulls around the view are drawn, and they follow a zoom or a pan.
#[test]
fn world_map_hulls_are_drawn_only_around_what_the_view_shows_and_follow_a_zoom_or_a_pan() {
	let out = run(r#"
		WorldMapFrame.Child:SetSize(1000, 1000)
		local sc = WorldMapFrame.ScrollContainer
		local function view(x0, y0, x1, y1)                             -- the scroll frame over canvas percent x0..x1, y0..y1
			sc.x, sc.width = x0 * 10, (x1 - x0) * 10
			sc.height = (y1 - y0) * 10
			sc.y = 1000 - y1 * 10
		end
		local offsets = 0
		local orig = stub.Methods.SetVertexOffset
		stub.Methods.SetVertexOffset = function(...) offsets = offsets + 1; return orig(...) end
		local pins = {}
		for k = 0, 399 do                                               -- 20 x 20 hexagons 30 yd across, one every 5% of the map
			local cx, cy, hull = (math.floor(k / 20) - 9.5) * 100, ((k % 20) - 9.5) * 100, {}
			for i = 1, 6 do
				local a = 2 * math.pi * i / 6
				hull[2 * i - 1], hull[2 * i] = cx + 30 * math.cos(a), cy + 30 * math.sin(a)
			end
			pins[#pins + 1] = { c = 0, wx = cx, wy = cy, hull = hull, areaOnly = true }
		end
		Pins.SetLayer("objectives", pins)
		-- hulls reaching into the view (map percent: x from wy, y from wx; 30 yd = 1.5%) that are not drawn
		local function missing(x0, y0, x1, y1)
			local drawn, n = {}, 0
			for _, f in ipairs(nav.pins("hulls")) do drawn[f.data.pin] = true end
			for _, p in ipairs(pins) do
				local x, y = (1000 - p.wy) / 20, (1000 - p.wx) / 20
				if x + 1.5 >= x0 and x - 1.5 <= x1 and y + 1.5 >= y0 and y - 1.5 <= y1 and not drawn[p] then n = n + 1 end
			end
			return n
		end
		view(0, 0, 100, 100)
		nav.showWorldMap(9000)
		local r = { whole = #nav.pins("hulls") }
		for f = 1, 40 do                                                -- zoom in on the middle: the whole map -> a tenth of it
			local half = 50 - 45 * f / 40
			view(50 - half, 50 - half, 50 + half, 50 + half)
			sc.currentScale = 50 / half
			stub.runMapFrame(WorldMapFrame, 0)
		end
		r.zoomed = { #nav.pins("hulls"), missing(45, 45, 55, 55) }
		local miss = 0
		for f = 1, 40 do                                                -- pan east at that zoom
			local x0 = 45 + 45 * f / 40
			view(x0, 45, x0 + 10, 55)
			stub.runMapFrame(WorldMapFrame, 0)
			miss = miss + missing(x0, 45, x0 + 10, 55)
		end
		r.panned = { #nav.pins("hulls"), miss }
		offsets = 0
		stub.runMapFrame(WorldMapFrame, 0)
		r.still = offsets
		view(0, 0, 100, 100)                                            -- zoomed out again
		sc.currentScale = 1
		stub.runMapFrame(WorldMapFrame, 0)
		r.out = { #nav.pins("hulls"), missing(0, 0, 100, 100) }
		emit(r)"#);
	assert_eq!(out["whole"], 400, "the whole map in view: every hull");
	let held = |v: &Value| num(&v[0]);
	assert!(held(&out["zoomed"]) <= 36.0, "zoomed in to a tenth: only the hulls around the view ({})", out["zoomed"][0]);
	assert_eq!(out["zoomed"][1], 0, "none the view shows is missing");
	assert!(held(&out["panned"]) <= 36.0, "after the pan: still only those around the view ({})", out["panned"][0]);
	assert_eq!(out["panned"][1], 0, "the hulls follow the pan: none missing on any frame");
	assert_eq!(out["still"], 0, "a still view lays nothing out");
	assert_eq!(out["out"], json!([400, 0]), "zoomed out: every hull again");
}

fn parts(v: &Value) -> Value {
	Value::Array(v.as_array().unwrap().iter().map(|f| json!([f["w"], f["back"], f["mark"]])).collect())
}

#[test]
fn icon_pins_may_sit_on_a_dark_disc_carry_a_ring_and_take_their_own_minimap_size() {
	let out = run(r#"
		nav.viewRadius = 200
		stub.minimapZoom = 5                                    -- closest zoom: sizes as given
		Pins.SetLayer("quests.objectives", {
			at(20, 20, { icon = "Interface\\Icons\\kill", size = 16, minimapSize = 12, backdrop = true, ring = { 1, 0.8, 0.3, 1 } }),
			at(-20, -20, { icon = "Interface\\Icons\\kill", size = 16 }),
		})
		stub.advance(0.3)
		local r = {}
		for _, f in ipairs(Pins.GetMinimapFrames("quests.objectives")) do
			r[#r + 1] = { w = f.width, back = f.back:IsShown(), mark = f.mark:IsShown(), backW = f.back.width }
		end
		table.sort(r, function(a, b) return a.w < b.w end)
		nav.showWorldMap(9000)
		local world = {}
		for _, pin in ipairs(nav.pins()) do world[#world + 1] = { w = pin.width, back = pin.back:IsShown(), mark = pin.mark:IsShown() } end
		table.sort(world, function(a, b) return (a.back and 1 or 0) < (b.back and 1 or 0) end)
		emit({ minimap = r, world = world })"#);
	assert_eq!(parts(&out["minimap"]), json!([[12, true, true], [16, false, false]]), "minimapSize on the minimap; parts only where asked");
	assert!((num(&out["minimap"][0]["backW"]) - 14.4).abs() < 1e-9, "the disc is a little wider than the glyph");
	assert_eq!(parts(&out["world"]), json!([[16, false, false], [16, true, true]]), "size on the world map");
}

#[test]
fn map_marks_sit_in_the_icon_pack_s_medallion_with_their_ring_dashed_ring_badge_and_states() {
	let out = run(r#"
		nav.viewRadius = 200
		stub.minimapZoom = 5                                    -- closest zoom: sizes as given
		local function look(f)
			local m = f.medal:IsShown() and f.medal.texture:match("medallion%-(%a+)$") or false
			return { w = f.width, medal = m, medalW = f.medal.width, glyph = f.icon.texture:match("icon%-[%a-]+$"),
				glyphW = f.icon.width, ring = f.mark:IsShown() and f.mark.width or false,
				ring2 = f.ring2:IsShown() and f.ring2.width or false, glow = f.glow:IsShown() and f.glow.width or false,
				badge = f.badge.text:IsShown() and f.badge.text:GetText() or false, a = f.icon.vertexColor[4],
				back = f.back:IsShown() }
		end
		local function draw(pins, opts)
			Pins.SetLayer("marks", pins, opts)
			stub.advance(0.3)
			local r = {}
			for _, f in ipairs(Pins.GetMinimapFrames("marks")) do r[#r + 1] = look(f) end
			table.sort(r, function(a, b) return a.w < b.w end)
			return r
		end
		local r = {}
		r.plain = draw({ at(20, 20, { icon = "map:kill", size = 16, backdrop = true }) })[1]
		r.kit = draw({ at(20, 20, { icon = "map:rare", size = 15, ring = { 1, 0.5, 0.3, 1 }, ring2 = { 1, 0.5, 0.3, 1 }, glow = true, badge = "?" }) })[1]
		r.focus = draw({ at(20, 20, { icon = "map:quest-turnin", size = 12, state = "focus" }) })[1]
		r.dim = draw({ at(20, 20, { icon = "map:quest-available", size = 16, state = "dim" }) })[1]
		r.spot = draw({ at(20, 20, { icon = "map:pin-small", size = 9, medal = false }) })[1]
		Polestar.Set("nav.mapIcons", "halo")
		r.halo = draw({ at(20, 20, { icon = "map:kill", size = 16 }) })[1]
		Polestar.Set("nav.mapIcons", "bare")
		r.bare = draw({ at(20, 20, { icon = "map:kill", size = 16 }) })[1]
		Polestar.Set("nav.mapIcons", "skin")
		r.edge = draw({ at(0, -900, { icon = "map:kill", size = 16, ring = { 1, 1, 1, 1 }, badge = 3 }) }, { edge = true })[1]
		local f = Pins.GetMinimapFrames("marks")[1]
		r.edge.pointer = f.edge:IsShown()
		emit(r)"#);
	assert_eq!(
		out["plain"],
		json!({ "w": 16, "medal": "polestar", "medalW": 22, "glyph": "icon-kill", "glyphW": 18, "ring": false, "ring2": false, "glow": false, "badge": false, "a": 1, "back": false }),
		"the glyph (27/24 of the mark, for its contour) in a medallion 1.4 times the mark, rounded to even; no scrim disc"
	);
	let kit = &out["kit"];
	assert_eq!(json!([kit["medalW"], kit["ring"], kit["ring2"], kit["badge"]]), json!([22, 27, 33, "?"]), "ring 5 px and dashed ring 11 px wider than the medallion, the badge");
	assert!((num(&kit["glow"]) - 50.6).abs() < 1e-9, "glow 2.3 times the medallion");
	let focus_ring = 2.0 * (15.6_f64 * 1.4 / 2.0).round() + 5.0;
	assert!((num(&out["focus"]["w"]) - 15.6).abs() < 1e-9, "focus: 1.3 times the size");
	assert_eq!(num(&out["focus"]["ring"]), focus_ring, "focus: in an accent ring");
	assert!((num(&out["dim"]["a"]) - 0.6).abs() < 1e-9, "dim: the whole mark at 60%");
	assert_eq!(out["spot"]["medal"], false, "medal = false: the glyph alone");
	assert_eq!(out["halo"]["medal"], "halo", "nav.mapIcons picks the medallion");
	assert_eq!(out["bare"]["medal"], false, "glyphs only: no medallion");
	let edge = &out["edge"];
	assert_eq!(
		json!([edge["medal"], edge["glyph"], edge["pointer"], edge["ring"], edge["badge"]]),
		json!(["polestar", "icon-kill", true, false, false]),
		"clamped to the rim: medallion, glyph and pointer; no ring or badge"
	);
}

// Fitz (0.3.0): the marks were far larger than the game's and kept their size at every zoom. A pin is drawn
// at 0.7 of its size zoomed out (a 16 px mark's 22 px medallion at 15.4 on screen, as the game's 16 px POI
// icons) and grows with the zoom, to 0.9 on the world map and its size on the minimap; no medallion passes
// 28 on the world map's screen or 24 px on the minimap, and the mouse takes a pin over at least its
// medallion and 20 (world map) or 14 px (minimap).
#[test]
fn map_and_minimap_pins_are_smaller_zoomed_out_and_grow_with_the_zoom_within_bounds() {
	let out = run(r#"
		nav.viewRadius = 200
		Pins.SetLayer("marks", {
			at(20, 20, { icon = "map:kill", size = 16, minimapSize = 14, tooltip = "Kill" }),
			at(-20, 20, { icon = "map:quest-turnin", size = 23.4, minimapSize = 20, tooltip = "Turn in" }),
			at(20, -20, { icon = "map:pin-small", size = 9, medal = false, tooltip = "Spot" }),
		})
		local scroll = WorldMapFrame.ScrollContainer
		local function world()
			local r = {}
			for _, f in ipairs(nav.pins()) do
				local on = f.scale * (scroll.currentScale or 1)          -- the pin's scale on the map's screen
				local inset = f.hitInsets and f.hitInsets[1] or 0
				r[f.data.pin.tooltip] = { medal = f.medal.width * on, hit = (f.width - 2 * inset) * on }
			end
			return r
		end
		local function minimap()
			local r = {}
			for _, f in ipairs(Pins.GetMinimapFrames("marks")) do
				local inset = f.hitInsets and f.hitInsets[1] or 0
				r[f.pin.tooltip] = { w = f.width, medal = f.medal.width, hit = f.width - 2 * inset }
			end
			return r
		end
		local r = {}
		nav.showWorldMap(9000)
		r.out = world()
		scroll.currentScale, scroll.zoomPercent = 4, 0.5; stub.runMapFrame(WorldMapFrame, 0)
		r.half = world()
		scroll.currentScale, scroll.zoomPercent = 8, 1; stub.runMapFrame(WorldMapFrame, 0)
		r.zin = world()
		stub.advance(0.3)
		r.mmOut = minimap()
		stub.minimapZoom = 5
		stub.advance(0.3)
		r.mmIn = minimap()
		emit(r)"#);
	let near = |v: &Value, want: f64, what: &str| assert!((num(v) - want).abs() < 1e-6, "{what}: {v}, want {want}");
	// World map: a 16 px mark's 22 px medallion; a 23.4 px one's 32; a bare 9 px spot.
	near(&out["out"]["Kill"]["medal"], 22.0 * 0.7, "zoomed out: 0.7 of the medallion");
	near(&out["half"]["Kill"]["medal"], 22.0 * 0.8, "half way in: 0.8");
	near(&out["zin"]["Kill"]["medal"], 22.0 * 0.9, "zoomed in: 0.9, whatever the canvas scale");
	near(&out["out"]["Turn in"]["medal"], 32.0 * 0.7, "a larger mark zoomed out");
	near(&out["zin"]["Turn in"]["medal"], 28.0, "zoomed in, held to 28");
	near(&out["out"]["Spot"]["medal"], 9.0 * 0.7, "a bare spot shrinks too");
	for zoom in ["out", "half", "zin"] {
		for pin in ["Kill", "Turn in", "Spot"] {
			let (hit, medal) = (num(&out[zoom][pin]["hit"]), num(&out[zoom][pin]["medal"]));
			assert!(hit >= 20.0 - 1e-6 && hit >= medal - 1e-6, "{zoom} {pin}: the mouse takes {hit}, medallion {medal}");
		}
	}
	// Minimap: zoom 0 (the widest, the default) at 0.7, zoom 5 (the closest) at the size given.
	assert_eq!(json!([out["mmOut"]["Kill"]["medal"], out["mmIn"]["Kill"]["medal"]]), json!([14, 20]), "a 14 px mark's medallion: 14 zoomed out, 20 in");
	near(&out["mmOut"]["Kill"]["w"], 14.0 * 0.7, "the mark at 0.7 zoomed out");
	assert_eq!(json!([out["mmOut"]["Turn in"]["medal"], out["mmIn"]["Turn in"]["medal"]]), json!([20, 24]), "a 20 px mark: 20, then held to 24");
	for zoom in ["mmOut", "mmIn"] {
		for pin in ["Kill", "Turn in"] {
			let (hit, medal) = (num(&out[zoom][pin]["hit"]), num(&out[zoom][pin]["medal"]));
			assert!(hit >= 14.0 - 1e-6 && hit >= medal - 1e-6, "{zoom} {pin}: the mouse takes {hit}, medallion {medal}");
		}
	}
}

// Fitz (0.3.2, Auberdine): the marks around the minimap's centre hid his own arrow. The game draws that arrow
// as part of the Minimap itself, under every frame an addon parents to it, so a mark can't go under it;
// instead a mark fades the more of the arrow (a disc of 9 px radius at the centre) its footprint covers, down
// to 30% when one of them lies inside the other, and is drawn in full again once it is clear.
#[test]
fn minimap_marks_over_the_player_s_arrow_fade_as_they_cover_it_and_come_back_once_clear() {
	let out = run(r#"
		nav.viewRadius = 200                                    -- 140 px minimap: 0.35 px a yard
		nav.place(0, 0)
		Pins.SetLayer("marks", {
			at(0, 0, { icon = "map:quest-turnin", minimapSize = 14, tooltip = "On" }),
			at(20, 0, { icon = "map:kill", minimapSize = 14, tooltip = "Near" }),    -- 7 px north
			at(0, 100, { icon = "map:kill", minimapSize = 14, tooltip = "Clear" }),  -- 35 px west
		})
		local function alphas()
			stub.advance(0.3)
			local r = {}
			for _, f in ipairs(Pins.GetMinimapFrames("marks")) do r[f.pin.tooltip] = { a = f:GetAlpha() or 1, foot = f.footPx } end
			return r
		end
		local r = { here = alphas() }
		nav.place(0, 100)                                       -- walk onto the third
		r.walked = alphas()
		emit(r)"#);
	let a = |at: &str, pin: &str| num(&out[at][pin]["a"]);
	let foot = num(&out["here"]["Near"]["foot"]);
	assert_eq!(foot, 14.0, "a 14 px mark's medallion zoomed out");
	// Near: its centre 7 px from the arrow's; covered depth (9 + 7 - 7) over the smaller disc's width (14).
	let near = 1.0 - 0.7 * ((9.0 + foot / 2.0 - 7.0) / foot);
	assert!((a("here", "On") - 0.3).abs() < 1e-9, "on the arrow: 30%, got {}", a("here", "On"));
	assert!((a("here", "Near") - near).abs() < 1e-9, "half over it: {near}, got {}", a("here", "Near"));
	assert_eq!(a("here", "Clear"), 1.0, "clear of the arrow: in full");
	assert_eq!([a("walked", "On"), a("walked", "Near")], [1.0, 1.0], "walked away: in full again");
	assert!((a("walked", "Clear") - 0.3).abs() < 1e-9, "walked onto it: 30%");
}

// Players: the minimap marks are too big for some. Options > Appearance > Arrow > Map icons, "Minimap icon size",
// scales every minimap mark and its cap; the world map keeps its sizes.
#[test]
fn the_minimap_icon_size_setting_scales_minimap_marks_only() {
	let out = run(r#"
		nav.viewRadius = 200
		Pins.SetLayer("marks", {
			at(20, 20, { icon = "map:kill", size = 16, minimapSize = 14, tooltip = "Kill" }),
			at(-20, 20, { icon = "map:quest-turnin", size = 16, minimapSize = 20, tooltip = "Turn in" }),
		})
		local function medals()
			stub.advance(0.3)
			local r = {}
			for _, f in ipairs(Pins.GetMinimapFrames("marks")) do r[f.pin.tooltip] = f.medal.width end
			return r
		end
		local r = { default = medals(), setting = Polestar.Get("nav.minimapIconSize") }
		Polestar.Set("nav.minimapIconSize", 0.6)
		r.small = medals()
		stub.minimapZoom = 5
		Polestar.Set("nav.minimapIconSize", 1.5)
		r.bigClose = medals()
		nav.showWorldMap(9000)
		r.world = {}
		for _, f in ipairs(nav.pins()) do r.world[f.data.pin.tooltip] = f.medal.width end
		emit(r)"#);
	assert_eq!(out["setting"], json!(1), "100% by default");
	assert_eq!(out["default"], json!({ "Kill": 14, "Turn in": 20 }), "zoomed out, as before");
	assert_eq!(out["small"], json!({ "Kill": 8, "Turn in": 12 }), "60%: marks of 5.88 and 8.4 px");
	assert_eq!(out["bigClose"], json!({ "Kill": 30, "Turn in": 36 }), "150% at the closest zoom: 21 px, and 30 held to the 24 px cap scaled to 36");
	assert_eq!(out["world"], json!({ "Kill": 22, "Turn in": 22 }), "the world map keeps its own size");
}

#[test]
fn minimap_pins_follow_a_rotating_minimap_priority_stacks_tooltips_and_clicks_work() {
	let out = run(r#"
		nav.viewRadius = 200
		SetCVar("rotateMinimap", "1")
		nav.facing = math.pi / 2                          -- facing west
		local clicked
		Pins.SetLayer("quests", {
			at(0, 100, { priority = 1, tooltip = "West", onClick = function(b) clicked = b end }),
			at(100, 0, { priority = 9 }),
		})
		local list = Pins.GetMinimapFrames("quests")
		local r = { pins = {} }
		for _, f in ipairs(list) do
			local _, _, _, x, y = f:GetPoint(1)
			r.pins[#r.pins + 1] = { x = math.floor(x + 0.5), y = math.floor(y + 0.5), level = f:GetFrameLevel(), mouse = f:IsMouseEnabled() }
		end
		table.sort(r.pins, function(a, b) return a.y > b.y end)
		local west = list[1].pin.tooltip and list[1] or list[2]
		r.tip = nav.tooltipOf(west)
		stub.RunScript(west, "OnMouseUp", "RightButton")
		r.clicked = clicked
		nav.facing = 0                                   -- turn north: pins follow
		stub.advance(0.25)
		local _, _, _, wx, wy = west:GetPoint(1)
		r.afterTurn = { math.floor(wx + 0.5), math.floor(wy + 0.5) }
		emit(r)"#);
	// Facing west on a rotating minimap: west is up, north is right.
	let (w, n) = (&out["pins"][0], &out["pins"][1]);
	assert_eq!(json!([w["x"], w["y"]]), json!([0, 35]));
	assert_eq!(json!([n["x"], n["y"]]), json!([35, 0]));
	assert!(num(&n["level"]) > num(&w["level"]), "higher priority draws above");
	assert_eq!(json!([w["mouse"], n["mouse"]]), json!([true, false]), "only interactive pins take the mouse");
	assert_eq!(out["tip"], json!(["West"]));
	assert_eq!(out["clicked"], "RightButton");
	assert_eq!(out["afterTurn"], json!([-35, 0]));
}

// The gamepad interface's map cursor is no mouse (Blizzard_GamepadSoftCursor): the map hovers its own pins near
// it and clicks them on A; Polestar's pins must answer it too, or a gamepad player gets no tooltip and no
// click-to-target on them.
#[test]
fn with_the_gamepad_the_map_cursor_near_a_pin_shows_its_tooltip_and_a_clicks_it_once_a_press() {
	let out = run(r#"
		local clicks = {}
		Pins.SetLayer("quests", {
			at(0, 0, { tooltip = "Here", onClick = function(button) clicks[#clicks + 1] = button end }),
			at(0, -100, {}),                                 -- 5 % east: nothing to show or click
		})
		nav.showWorldMap(9000)
		-- The canvas's top left on screen at (100, 900): map (50, 50) at (600, 400), map (55, 50) at (650, 400).
		local canvas = WorldMapFrame.Child
		canvas.x, canvas.y = 100, -100
		local function at(x, y) SoftCursor.x, SoftCursor.y = x, y; stub.runMapFrame(WorldMapFrame, 0.06) end
		local function press(down) stub.keysDown.PAD1 = down; stub.runMapFrame(WorldMapFrame, 0.01) end
		local function tip() return GameTooltip:IsShown() and GameTooltip.owner and GameTooltip.owner.data.pin.tooltip or false end
		local r = {}
		at(605, 403)
		r.hidden = { tip(), #clicks }                    -- the cursor shows only while the map has the gamepad's focus
		SoftCursor:Show()
		at(605, 403)
		r.near = tip()
		press(true); press(true); press(false); press(true); press(false)
		r.clicks = clicks
		at(650, 400)
		r.plain = tip()                                  -- over the pin with nothing to show
		press(true); press(false)
		r.plainClicks = #clicks
		at(611, 400)
		r.far = tip()                                    -- 11 units away: still in reach
		at(613, 400)
		r.out = tip()
		at(600, 400)
		SoftCursor:Hide()
		stub.runMapFrame(WorldMapFrame, 0.06)
		r.cursorGone = tip()
		emit(r)"#);
	assert_eq!(out["hidden"], json!([false, 0]));
	assert_eq!(out["near"], "Here", "the tooltip of the pin under the cursor");
	assert_eq!(out["clicks"], json!(["LeftButton", "LeftButton"]), "one click a press, none while held");
	assert_eq!(out["plain"], false);
	assert_eq!(out["plainClicks"], 2);
	assert_eq!(out["far"], "Here");
	assert_eq!(out["out"], false, "past 12 units: the tooltip goes");
	assert_eq!(out["cursorGone"], false, "and with the cursor");
}

#[test]
fn a_popup_owns_gamepad_a_until_it_closes_and_the_button_is_released() {
	let out = run(r#"
		local open,clicks=false,0
		Polestar.Widgets={MenuShown=function() return open end}
		Pins.SetLayer("services",{at(0,0,{tooltip="Services",onClick=function() clicks=clicks+1; open=true end})})
		nav.showWorldMap(9000)
		WorldMapFrame.Child.x,WorldMapFrame.Child.y=100,-100
		SoftCursor.x,SoftCursor.y=600,400; SoftCursor:Show()
		local function press(down) stub.keysDown.PAD1=down; stub.runMapFrame(WorldMapFrame,0.06) end
		press(false); press(true)
		press(false); press(true); press(false) -- category menu handles these presses
		open=false
		press(true) -- popup selection closes while A is still down
		local afterPopup=clicks
		press(false); press(true)
		emit({afterPopup=afterPopup,newPress=clicks})
	"#);
	assert_eq!(out, json!({ "afterPopup": 1, "newPress": 2 }));
}

#[test]
fn world_map_pins_never_call_the_combat_restricted_setpassthroughbuttons_in_combat() {
	let out = run(r#"
		local r = {}
		stub.inCombat = true
		Pins.SetLayer("quests", { at(0, 0), at(100, 0) })
		nav.showWorldMap(9000)                           -- opening the map in combat
		Pins.SetLayer("quests", { at(0, 0), at(100, 0), at(-100, 0) })
		r.blockedInCombat = #stub.blocked
		local pending = 0
		for _, pin in ipairs(nav.pins()) do if not pin.passThrough then pending = pending + 1 end end
		r.pendingInCombat = pending
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		local set = 0
		for _, pin in ipairs(nav.pins()) do
			if pin.passThrough and pin.passThrough[1] == "RightButton" then set = set + 1 end
		end
		r.setAfter = set
		Pins.SetLayer("quests", { at(0, 0) })            -- drawn again out of combat: still set, no repeat calls needed
		r.reacquired = nav.pins()[1].passThrough and nav.pins()[1].passThrough[1]
		emit(r)"#);
	assert_eq!(out["blockedInCombat"], 0, "no restricted call while in combat");
	assert_eq!(out["pendingInCombat"], 3);
	assert_eq!(out["setAfter"], 3, "right-click passthrough applied once combat ends");
	assert_eq!(out["reacquired"], "RightButton");
}

// As the gamepad interface focuses the world map, its navigation (Blizzard_GamepadSmartNavigation/Utility.lua,
// SmartNavigation_CanFocusFrame) scans every frame under it and takes a Button or EditBox, or a frame with an
// OnMouseDown or OnMouseUp script, for a button, reading that script back with GetScript: in game Polestar's
// function in its secure code tainted the map's FocusGamepad, and the next close blocked the interface's
// actions.
#[test]
fn no_frame_polestar_puts_on_the_world_map_looks_like_a_button_to_the_gamepad_s_navigation_and_its_pins_still_click() {
	let out = run(r#"
		local clicks = {}
		Pins.SetLayer("quests", {
			at(0, 0, { tooltip = "Here", onClick = function(button) clicks[#clicks + 1] = button end, area = 50 }),
			{ c = 0, wx = 300, wy = 300, hull = { 400, 300, 300, 450, 200, 300, 300, 150 }, areaOnly = true },
		})
		nav.setWaypoint({ map = 9000, x = 70, y = 70, label = "There" })
		nav.showWorldMap(9000)
		stub.advance(0.2)
		local function addon(fn) return fn ~= nil and stub.addonSources[debug.getinfo(fn, "S").source] ~= nil end
		local looks, scanned = {}, 0
		local function scan(f)
			for _, c in ipairs(f.children) do
				scanned = scanned + 1
				local kind = c.kind
				if ((kind == "Button" or kind == "EditBox" or kind == "CheckButton") and next(c.scripts))
					or addon(c.scripts.OnMouseUp) or addon(c.scripts.OnMouseDown) then
					looks[#looks + 1] = kind
				end
				scan(c)
			end
		end
		scan(WorldMapFrame)
		local pin
		for _, f in ipairs(nav.pins()) do if f.data.pin.tooltip == "Here" then pin = f end end
		nav.click(pin, "LeftButton")
		nav.click(pin, "MiddleButton")
		emit({ looks = table.concat(looks, ", "), scanned = scanned, clicks = clicks })"#);
	assert_eq!(out["looks"], "", "no Button, no OnMouseDown or OnMouseUp script of the addon");
	assert!(num(&out["scanned"]) >= 6.0, "the pins, area, region, trail and the view's frame were scanned ({})", out["scanned"]);
	assert_eq!(out["clicks"], json!(["LeftButton", "MiddleButton"]));
}

#[test]
fn minimap_pins_move_on_every_rendered_frame_while_the_view_changes_at_a_high_frame_rate() {
	// The game redraws the minimap every frame; a pin laid out less often lags
	// the terrain under it and jumps to catch up (jitter at 60+ fps).
	let out = run(r#"
		Pins.SetLayer("quests", { at(100, 0) }, { world = false, minimap = true })
		stub.advance(1)                                  -- settle
		nav.place(1, 0); stub.advance(0.1)               -- walking wakes the driver
		local r = { awake = Pins.driver:IsShown() }
		local draws = Pins.stats.draws
		for i = 1, 24 do                                 -- 24 frames at 144 fps, a step each
			nav.place(1 + i * 0.05, 0)
			stub.RunScript(Pins.driver, "OnUpdate", 1 / 144)
		end
		r.draws = Pins.stats.draws - draws
		draws = Pins.stats.draws
		for _ = 1, 24 do stub.RunScript(Pins.driver, "OnUpdate", 1 / 144) end -- standing still
		r.stillDraws = Pins.stats.draws - draws
		emit(r)"#);
	assert_eq!(out["awake"], true);
	assert_eq!(out["draws"], 24, "one layout per rendered frame while moving");
	assert_eq!(out["stillDraws"], 0, "nothing redrawn while the view holds still");
}

#[test]
fn a_minimap_view_watcher_hears_every_moving_frame_with_no_pin_on_the_minimap_and_the_driver_still_sleeps() {
	let out = run(r#"
		local calls, last = 0, nil
		Pins.WatchMinimapView("probe", function(pc, px, py, radius, facing, square)
			calls = calls + 1
			last = { pc = pc, px = px, py = py, radius = radius, square = square }
		end)
		stub.advance(1)                                  -- settle
		local r = {}
		r.asleep = not Pins.driver:IsShown()
		calls = 0
		stub.fire("PLAYER_STARTED_MOVING")
		for i = 1, 24 do nav.place(i * 0.05, 0); stub.advance(1 / 144) end
		r.moving, r.px = calls, last.px
		stub.advance(1)
		calls = 0
		stub.advance(1)
		r.still, r.sleeps = calls, not Pins.driver:IsShown()
		Pins.WatchMinimapView("probe", nil)
		nav.place(5, 5); stub.advance(0.3)
		r.after = calls
		emit(r)"#);
	assert_eq!(out["asleep"], true, "standing still with only a watcher: the driver sleeps");
	assert_eq!(out["moving"], 24, "one call per moving frame");
	assert_eq!(num(&out["px"]), 1.2, "with the position sampled that frame");
	assert_eq!(out["still"], 0);
	assert_eq!(out["sleeps"], true);
	assert_eq!(out["after"], 0, "unwatched: no more calls");
}

// Count position reads made by Pins, not reads from other navigation handlers in the same frame.
const READS: &str = r#"
local reads = 0
local getPosition = nav.Compat.GetPlayerWorldPosition
nav.Compat.GetPlayerWorldPosition = function(...)
	local caller = debug.getinfo(2, "S")
	if caller and caller.source:find("Nav[/\\]Pins%.lua$") then reads = reads + 1 end
	return getPosition(...)
end
local function round(v) return math.floor(v * 1000 + 0.5) / 1000 + 0 end
"#;

#[test]
fn while_the_driver_moves_minimap_pins_every_frame_the_10_hz_watcher_reads_no_position_of_its_own() {
	let out = run(&(READS.to_string()
		+ r#"
		Pins.SetLayer("quests", { at(100, 0) }, { world = false, minimap = true })
		stub.advance(1)                                  -- settle
		local r = {}
		stub.fire("PLAYER_STARTED_MOVING")
		reads = 0
		local draws = Pins.stats.draws
		for i = 1, 60 do nav.place(i * 0.1, 0); stub.advance(1 / 60) end -- 1 s of walking at 60 fps
		r.reads, r.draws = reads, Pins.stats.draws - draws
		stub.advance(1)                                  -- stand still: the driver sleeps
		r.asleep = not Pins.driver:IsShown()
		reads = 0
		stub.advance(1)
		r.stillReads = reads
		nav.place(20, 0)                                 -- moved with no movement event (a knockback)
		stub.advance(0.1)
		r.caught = Pins.driver:IsShown()
		emit(r)"#));
	assert_eq!(out["draws"], 60, "a layout every rendered frame while walking");
	assert_eq!(out["reads"], 60, "one position read per frame: the driver's, none from the watcher");
	assert_eq!(out["asleep"], true);
	let still = num(&out["stillReads"]);
	assert!((9.0..=11.0).contains(&still), "standing still the watcher polls at 10 Hz ({still})");
	assert_eq!(out["caught"], true, "the watcher still wakes the driver for a move no event announced");
}

#[test]
fn a_hidden_minimap_reads_no_position_while_the_player_walks_and_shown_again_its_pins_are_where_the_player_is_at_once() {
	let out = run(&(READS.to_string()
		+ r#"
		stub.cascadeVisibility = true                    -- as in the client: children hear their parent show
		nav.viewRadius = 200                             -- 140 px minimap: 0.35 px a yard
		local pins = { at(100, 0) }
		Pins.SetLayer("quests", pins, { world = false, minimap = true })
		local watched, lastPx = 0, nil
		Pins.WatchMinimapView("probe", function(_, px) watched = watched + 1; lastPx = px end)
		stub.advance(1)                                  -- settle
		local function place(p)
			for _, f in ipairs(Pins.GetMinimapFrames("quests")) do
				if f.pin == p then
					local _, _, _, x, y = f:GetPoint(1)
					return { x, y, f:GetNumPoints() }
				end
			end
		end
		local r = {}
		Minimap:Hide()
		stub.fire("PLAYER_STARTED_MOVING")
		reads, watched = 0, 0
		local draws = Pins.stats.draws
		for i = 1, 120 do nav.place(i, 0); stub.advance(1 / 60) end -- 2 s, 120 yd north, minimap hidden
		r.hidden = { reads, Pins.stats.draws - draws, watched }
		-- A layer change while hidden draws as before (a ping announced now plays now, unseen).
		reads, draws = 0, Pins.stats.draws
		pins[2] = at(150, 0)
		Pins.SetLayer("quests", pins, { world = false, minimap = true })
		stub.advance(1 / 60)
		r.layer = { reads, Pins.stats.draws - draws, frames("quests") }
		for i = 1, 60 do nav.place(120 + i, 0); stub.advance(1 / 60) end -- on to 180 yd, still hidden
		reads, draws, watched = 0, Pins.stats.draws, 0
		Minimap:Show()                                   -- no frame passes
		r.shown = { reads, Pins.stats.draws - draws, watched, lastPx }
		local p = place(pins[1])
		r.at = { round(p[1]), round(p[2]), p[3] }
		local radius, facing, square = Pins.MinimapView()
		local x, y = Pins.Project(100 - 180, 0, facing, radius, Minimap:GetWidth() / 2, facing ~= nil, square, nil)
		r.expected = { round(x), round(y), 1 }
		emit(r)"#));
	assert_eq!(out["hidden"], json!([0, 0, 0]), "hidden: no position read, no draw, no view watcher call");
	assert_eq!(out["layer"], json!([1, 1, 2]), "a layer change while hidden still reads once and draws");
	assert_eq!(out["shown"], json!([1, 1, 1, 180]), "shown again: one read, one draw and the watchers, in the same frame");
	assert_eq!(out["at"], out["expected"], "the pin sits where the player now is, on its one anchor");
}

#[test]
fn moving_minimap_pins_dots_areas_and_hulls_moves_each_one_s_single_anchor_with_no_clearallpoints_or_show_per_frame() {
	let out = run(r#"
		nav.viewRadius = 200                             -- 140 px minimap: 0.35 px a yard
		local function under(o)
			local p = o.parent
			while p do
				if p == Minimap then return true end
				p = p.parent
			end
			return false
		end
		local clears, shows = 0, 0
		local clear, show = stub.Methods.ClearAllPoints, stub.Methods.Show
		stub.Methods.ClearAllPoints = function(self, ...) if under(self) then clears = clears + 1 end return clear(self, ...) end
		stub.Methods.Show = function(self, ...) if under(self) then shows = shows + 1 end return show(self, ...) end
		local quest = at(100, 0)
		Pins.SetLayer("quests", { quest, at(-60, 40, { icon = "map:quest" }) }, { world = false, minimap = true })
		Pins.SetLayer("far", { at(0, 900, { icon = "map:quest" }) }, { world = false, minimap = true, edge = true })
		Pins.SetLayer("spawns", {
			at(80, 0, { area = 60, areaOnly = true }),
			{ c = 0, wx = -40, wy = -40, hull = { -10, -40, -40, -10, -70, -40, -40, -70 }, areaOnly = true },
		}, { world = false, minimapAreas = true })
		-- From the player ahead, all in view: walking only shortens it (no dot comes into view).
		Pins.SetTrail({ { live = true, { c = 0, wx = 50, wy = 0 }, { c = 0, wx = 100, wy = 0 }, { c = 0, wx = 100, wy = 60 } } }, { world = false })
		stub.advance(1)                                  -- settle
		stub.fire("PLAYER_STARTED_MOVING")
		clears, shows, setPoints = 0, 0, 0
		local draws = Pins.stats.draws
		for i = 1, 30 do
			nav.place(i * 0.5, 0)
			stub.RunScript(Pins.driver, "OnUpdate", 1 / 60)
		end
		local r = { draws = Pins.stats.draws - draws, clears = clears, shows = shows, moved = setPoints > 0 }
		local regions, oneAnchor, hidden = 0, 0, 0
		local function check(t)
			regions = regions + 1
			if t:GetNumPoints() == 1 then oneAnchor = oneAnchor + 1 end
			if not t:IsShown() then hidden = hidden + 1 end
		end
		local clamped = 0
		for _, name in ipairs({ "quests", "far" }) do
			for _, f in ipairs(Pins.GetMinimapFrames(name)) do
				check(f)
				if f.clamped then
					clamped = clamped + 1
					check(f.edge)
				end
			end
		end
		for _, t in ipairs(Pins.GetTrailFrames("minimap")) do check(t) end
		for _, t in ipairs(Pins.GetMinimapAreas("spawns")) do check(t) end
		for _, rec in ipairs(Pins.GetMinimapHulls("spawns")) do check(rec.texs[1]) end
		r.regions, r.oneAnchor, r.hidden, r.clamped = regions, oneAnchor, hidden, clamped
		r.dots = #Pins.GetTrailFrames("minimap")
		for _, f in ipairs(Pins.GetMinimapFrames("quests")) do
			if f.pin == quest then
				local _, _, _, x, y = f:GetPoint(1)
				r.quest = { math.floor(x * 100 + 0.5) / 100 + 0, math.floor(y * 100 + 0.5) / 100 }
			end
		end
		emit(r)"#);
	assert_eq!(out["draws"], 30, "a layout every frame");
	assert_eq!(out["moved"], true, "the regions move");
	assert_eq!(out["clears"], 0, "no ClearAllPoints on the minimap while moving");
	assert_eq!(out["shows"], 0, "no Show for a pin, dot, area or hull already shown");
	assert_eq!(out["clamped"], 1, "the far mark sits on the rim with its pointer");
	assert!(num(&out["dots"]) > 0.0, "trail dots show");
	assert_eq!(out["oneAnchor"], out["regions"], "each region keeps exactly one anchor");
	assert_eq!(out["hidden"], 0, "every drawn region is shown");
	assert_eq!(out["quest"], json!([0, 29.75]), "85 yd north at 0.35 px a yard");
}

// #6092, #6125: minimap companion addons such as OpenMap - Minimap set Blizzard's Minimap to alpha 0 while keeping
// Minimap:IsVisible() true so addon pins, trail dots, and cursor clicks keep rendering on top of their painted minimap.
// Polestar must keep drawing and serving MinimapCursor at alpha 0, and pause only when Minimap is genuinely hidden
// (Minimap:Hide() / IsVisible() == false), resuming immediately on Minimap:Show().
#[test]
fn an_alpha_zero_minimap_keeps_drawing_pins_trail_and_cursor_while_hidden_minimap_pauses_and_resumes() {
	let out = run(&(READS.to_string()
		+ r#"
		nav.viewRadius = 200                             -- 140 px minimap: 0.35 px a yard
		local pins = { at(100, 0) }
		Pins.SetLayer("quests", pins, { world = false, minimap = true })
		Pins.SetTrail({ { live = true, { c = 0, wx = 50, wy = 0 }, { c = 0, wx = 150, wy = 0 } } }, { world = false })
		local watched, lastPx = 0, nil
		Pins.WatchMinimapView("probe", function(_, px) watched = watched + 1; lastPx = px end)
		stub.advance(1)                                  -- settle
		local cx, cy = Minimap:GetCenter()
		local scale = Minimap:GetEffectiveScale()
		stub.cursor = { (cx + 14) * scale, (cy + 7) * scale } -- 14 px east, 7 px north -> 20 yd north, -40 yd west
		local function cursor()
			local dn, dw = Pins.MinimapCursor()
			return dn and { round(dn), round(dw) } or false
		end
		local r = {
			before = { pins = frames("quests"), dots = #Pins.GetTrailFrames("minimap"), cursor = cursor() },
		}
		-- OpenMap - Minimap pattern: Minimap stays shown/visible at alpha 0.
		Minimap:SetAlpha(0)
		stub.advance(0.2)
		r.alphaZero = {
			visible = Minimap:IsVisible(),
			alpha = Minimap:GetEffectiveAlpha(),
			pins = frames("quests"),
			dots = #Pins.GetTrailFrames("minimap"),
			cursor = cursor(),
		}
		stub.fire("PLAYER_STARTED_MOVING")
		reads, watched = 0, 0
		local draws = Pins.stats.draws
		for i = 1, 60 do nav.place(i, 0); stub.advance(1 / 60) end -- 1 s, 60 yd north while alpha is 0
		r.walkingAtAlphaZero = {
			reads = reads,
			draws = Pins.stats.draws - draws,
			watched = watched,
			lastPx = lastPx,
			pins = frames("quests"),
			dots = #Pins.GetTrailFrames("minimap"),
		}
		-- Truly hidden minimap: Minimap:Hide() pauses reads, draws, trail driver and cursor.
		Minimap:Hide()
		stub.advance(0.2)
		r.hiddenState = {
			visible = Minimap:IsVisible(),
			cursor = cursor(),
			trailDriver = Pins.trailDriver and Pins.trailDriver:IsShown() or false,
		}
		stub.fire("PLAYER_STARTED_MOVING")
		reads, watched, draws = 0, 0, Pins.stats.draws
		for i = 61, 120 do nav.place(i, 0); stub.advance(1 / 60) end -- 60 yd more while hidden
		r.whileHidden = { reads, Pins.stats.draws - draws, watched }
		-- Showing Minimap again (even still at alpha 0) resumes immediately at x = 120.
		reads, draws, watched = 0, Pins.stats.draws, 0
		Minimap:Show()
		r.resumed = {
			visible = Minimap:IsVisible(),
			pins = frames("quests"),
			dots = #Pins.GetTrailFrames("minimap"),
			draws = Pins.stats.draws - draws,
			watched = watched,
			lastPx = lastPx,
			cursor = cursor(),
		}
		emit(r)"#));
	assert_eq!(out["before"]["pins"], 1, "baseline minimap pin drawn");
	assert!(num(&out["before"]["dots"]) > 0.0, "baseline minimap trail drawn");
	assert_eq!(out["before"]["cursor"], json!([20, -40]), "baseline MinimapCursor works");
	assert_eq!(out["alphaZero"]["visible"], true, "Minimap:IsVisible() stays true");
	assert_eq!(num(&out["alphaZero"]["alpha"]), 0.0, "Minimap:GetEffectiveAlpha() is 0");
	assert_eq!(out["alphaZero"]["pins"], 1, "minimap pins stay drawn at alpha 0: {}", out["alphaZero"]);
	assert!(num(&out["alphaZero"]["dots"]) > 0.0, "minimap trail stays drawn at alpha 0: {}", out["alphaZero"]);
	assert_eq!(out["alphaZero"]["cursor"], json!([20, -40]), "MinimapCursor still works at alpha 0: {}", out["alphaZero"]);
	assert!(num(&out["walkingAtAlphaZero"]["reads"]) > 0.0, "position reads continue at alpha 0: {}", out["walkingAtAlphaZero"]);
	assert!(num(&out["walkingAtAlphaZero"]["draws"]) > 0.0, "minimap redraws while walking at alpha 0: {}", out["walkingAtAlphaZero"]);
	assert!(num(&out["walkingAtAlphaZero"]["watched"]) > 0.0 && num(&out["walkingAtAlphaZero"]["lastPx"]) == 60.0, "watchers update while walking at alpha 0: {}", out["walkingAtAlphaZero"]);
	assert_eq!(out["walkingAtAlphaZero"]["pins"], 1, "pins stay shown while walking at alpha 0");
	assert!(num(&out["walkingAtAlphaZero"]["dots"]) > 0.0, "trail dots stay shown while walking at alpha 0");
	assert_eq!(out["hiddenState"]["visible"], false, "Minimap:Hide() clears IsVisible()");
	assert_eq!(out["hiddenState"]["cursor"], false, "MinimapCursor returns nil when Minimap is hidden");
	assert_eq!(out["hiddenState"]["trailDriver"], false, "trail animation pauses when Minimap is hidden");
	assert_eq!(out["whileHidden"], json!([0, 0, 0]), "no position read, draw, or watcher call while Minimap is hidden");
	assert_eq!(out["resumed"]["visible"], true, "Minimap:Show() restores IsVisible()");
	assert_eq!(out["resumed"]["pins"], 1, "minimap pins stay drawn on Show: {}", out["resumed"]);
	assert!(num(&out["resumed"]["dots"]) > 0.0, "minimap trail stays drawn on Show: {}", out["resumed"]);
	assert!(num(&out["resumed"]["draws"]) >= 1.0, "minimap redrew immediately on Show: {}", out["resumed"]);
	assert!(num(&out["resumed"]["watched"]) >= 1.0 && num(&out["resumed"]["lastPx"]) == 120.0, "watchers hear updated player position on Show: {}", out["resumed"]);
	assert_eq!(out["resumed"]["cursor"], json!([20, -40]), "MinimapCursor works again on Show");
}
