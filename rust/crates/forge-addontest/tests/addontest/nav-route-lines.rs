//! Route lines (Maps/RouteStrokes.lua, ported from Shortest Path Forever's UI/Strokes.lua, and
//! Maps/RouteLines.lua, its painters): breadcrumbs spaced evenly along a walk's bends, the gap they leave at
//! each stop's mark, later legs receding, flights along their tracks, solid strokes for rides, bounded pools,
//! and the painters fed from Nav.GetRouteGeometry.

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, truthy, Addon, RunAddon};
use serde_json::{json, Value};

const DOT: f64 = 4.0;
const RIM: f64 = 1.0;
const SPACING: f64 = 9.0;
const SMALL_SPACING: f64 = 7.0;
const STOP_GAP: f64 = 2.0;
const LATER_ALPHA: f64 = 0.4;

// The geometry alone: Core/Init.lua for the namespace, then RouteStrokes.lua. `view(extra)` is a 1000 x 1000
// unit world map at 1 px per unit over a map whose fraction is world yards / 1000 (fx = wy / 1000,
// fy = wx / 1000).
const STROKES_PRELUDE: &str = r#"
local S = Polestar.RouteStrokes
local WALK, FLY, BOAT, TRAM = { 1, 1, 0 }, { 0, 1, 0 }, { 0, 0, 1 }, { 1, 0, 1 }
local COLORS = { walk = WALK, flight = FLY, boat = BOAT, zeppelin = BOAT, tram = TRAM }
local function view(extra)
	local v = { c = 0, left = 0, top = 0, kx = 1 / 1000, ky = 1 / 1000, width = 1000, height = 1000, scale = 1, colors = COLORS, markCount = 0, marks = {} }
	for k, x in pairs(extra or {}) do v[k] = x end
	return v
end
-- A path from map-unit points { x, y } (x right, y down): wx = y, wy = x.
local function path(kind, xy, later)
	local pts = {}
	for i, p in ipairs(xy) do pts[i] = { 0, p[2], p[1] } end
	return S.Path(kind, pts, later)
end
-- The strokes as plain records: centre (x right, y down), length, width, alpha, dot, soft, kind of colour, and
-- the ends (x right, y down).
local function list(buf)
	local out = {}
	for i = 1, buf.n do
		local c = buf.color[i]
		out[i] = {
			x = (buf.x1[i] + buf.x2[i]) / 2, y = -(buf.y1[i] + buf.y2[i]) / 2,
			len = math.sqrt((buf.x2[i] - buf.x1[i]) ^ 2 + (buf.y2[i] - buf.y1[i]) ^ 2),
			width = buf.width[i], under = buf.under[i], alpha = buf.alpha[i], dot = buf.dot[i], soft = buf.soft[i],
			color = c == WALK and "walk" or c == FLY and "flight" or c == BOAT and "boat" or c == TRAM and "tram" or "?",
			ax = buf.x1[i], ay = -buf.y1[i], bx = buf.x2[i], by = -buf.y2[i],
		}
	end
	return out
end
"#;

fn strokes(script: &str) -> Value {
	emitted(&RunAddon { addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Maps/RouteStrokes.lua"])], script: format!("{STROKES_PRELUDE}{script}"), ..Default::default() }).remove(0)
}

fn near(a: f64, b: f64) -> bool {
	(a - b).abs() < 1e-6
}

fn f(v: &Value) -> f64 {
	v.as_f64().unwrap_or_else(|| panic!("not a number: {v}"))
}

fn arr(v: &Value) -> &Vec<Value> {
	v.as_array().unwrap_or_else(|| panic!("not an array: {v}"))
}

#[test]
fn a_walk_is_breadcrumbs_spaced_evenly_along_it_the_spacing_carried_across_its_bends() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, { path("walk", { { 100, 500 }, { 400, 500 }, { 400, 800 } }) }, view())
		emit(list(buf))"#,
	);
	let out = arr(&out);
	assert!(!out.is_empty());
	assert!(out.iter().all(|s| truthy(&s["dot"]) && s["color"] == "walk" && f(&s["alpha"]) == 1.0), "all dots, walk colour, full strength");
	// Arc length along the L from (100, 500): every dot sits a whole number of spacings in.
	let along = |s: &Value| if f(&s["y"]) == 500.0 { f(&s["x"]) - 100.0 } else { 300.0 + (f(&s["y"]) - 500.0) };
	for (i, s) in out.iter().enumerate() {
		let a = along(s);
		assert!(near(a % SPACING, 0.0) || near(a % SPACING, SPACING), "dot {} at {} yd", i + 1, a);
		if i > 0 {
			assert!(near(a - along(&out[i - 1]), SPACING), "dot {} follows {SPACING} px on", i + 1);
		}
	}
	// 600 px of walk: dots at 0, 9, ..., 594.
	assert_eq!(out.len(), (599.999 / SPACING).floor() as usize + 1);
	assert!(out.iter().any(|s| f(&s["y"]) > 500.0 && f(&s["x"]) == 400.0), "dots run on round the bend");
	// Each dot's quad: the dot's diameter over the texture's disc share (64 / 42).
	assert!(near(f(&out[0]["len"]), DOT * 64.0 / 42.0) && near(f(&out[0]["width"]), DOT * 64.0 / 42.0));
	assert!(near(f(&out[0]["under"]), (DOT + 2.0 * RIM) * 64.0 / 42.0));
}

#[test]
fn continent_maps_use_smaller_closer_dots() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, { path("walk", { { 100, 500 }, { 400, 500 } }) }, view({ small = true }))
		emit(list(buf))"#,
	);
	let out = arr(&out);
	assert!(near(f(&out[1]["x"]) - f(&out[0]["x"]), SMALL_SPACING));
	assert_eq!(out.len(), (299.999 / SMALL_SPACING).floor() as usize + 1);
}

#[test]
fn dots_leave_a_gap_round_each_stop_mark_and_run_up_to_it() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, { path("walk", { { 100, 500 }, { 900, 500 } }) }, view({ marks = { 0.5, 0.5, 6 }, markCount = 1 }))
		emit(list(buf))"#,
	);
	let reach = 6.0 + STOP_GAP + DOT / 2.0 + RIM; // the mark's radius, the gap and a dot's rim
	let centres: Vec<f64> = arr(&out).iter().map(|s| f(&s["x"])).collect();
	assert!(centres.iter().all(|x| (x - 500.0).abs() >= reach), "no dot inside the gap");
	let before = centres.iter().copied().rfind(|x| *x < 500.0);
	let after = centres.iter().copied().find(|x| *x > 500.0);
	assert!(before.is_some_and(|b| 500.0 - b < reach + SPACING) && after.is_some_and(|a| a - 500.0 < reach + SPACING), "the dots come up to the gap on both sides");
}

#[test]
fn legs_after_the_current_one_recede_each_kind_keeps_its_colour_rides_are_solid_strokes() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, {
			path("walk", { { 100, 100 }, { 200, 100 } }),
			path("tram", { { 200, 100 }, { 300, 100 } }, true),
			path("boat", { { 300, 100 }, { 600, 100 } }, true),
		}, view())
		emit(list(buf))"#,
	);
	let out = arr(&out);
	let of = |c: &str| out.iter().filter(|s| s["color"] == c).collect::<Vec<_>>();
	let walk = of("walk");
	let tram = of("tram");
	let boat = of("boat");
	assert!(walk.len() > 5 && walk.iter().all(|s| truthy(&s["dot"]) && f(&s["alpha"]) == 1.0), "the current walk: dots at full strength");
	assert_eq!(tram.len(), 1, "the tram: one stroke");
	assert!(!truthy(&tram[0]["dot"]) && near(f(&tram[0]["alpha"]), LATER_ALPHA) && near(f(&tram[0]["width"]), 2.0), "solid, 2 px, receding");
	assert_eq!(boat.len(), 12, "a crossing between two docks: a bow of 12 strokes");
	assert!(boat.iter().all(|s| !truthy(&s["dot"]) && near(f(&s["alpha"]), LATER_ALPHA)));
	assert!(boat.iter().any(|s| (f(&s["y"]) - 100.0).abs() > 10.0), "the crossing bows off the straight line");
}

#[test]
fn a_flight_follows_its_track_between_the_flight_masters_corners_cut_ends_kept() {
	let out = strokes(
		r#"
		-- Nodes 1 and 2 at wx 500, wy 100 and 900; the track bends north (wx 300) halfway.
		local tracks = { [1] = { [2] = { 505, 105, 300, 500, 495, 895 } } }
		local p = S.Path("flight", { { 0, 500, 100 }, { 0, 500, 900 } }, false, tracks, { 1, 2 })
		local plain = S.Path("flight", { { 0, 500, 100 }, { 0, 500, 900 } }, false, tracks, nil)
		local pts = {}
		for i = 1, p.n do pts[i] = { p.x[i], p.y[i] } end
		local buf = S.New()
		S.Map(buf, { p }, view())
		emit({ pts = pts, plain = plain.n, strokes = list(buf) })"#,
	);
	let pts = arr(&out["pts"]);
	assert_eq!(pts[0], json!([500, 100]), "starts at the flight master");
	assert_eq!(pts[pts.len() - 1], json!([500, 900]), "ends at the flight master");
	assert!(pts.len() > 3, "the track adds its bend, rounded into more points");
	let min_x = pts.iter().map(|p| f(&p[0])).fold(f64::INFINITY, f64::min);
	assert!(min_x < 450.0, "the line swings north with the track");
	assert!(min_x > 300.0, "cut corners never overshoot the track");
	assert_eq!(out["plain"], 2, "no node ids: straight between the nodes");
	let st = arr(&out["strokes"]);
	assert!(st.len() > 2 && st.iter().all(|s| !truthy(&s["dot"]) && s["color"] == "flight"));
}

#[test]
fn lines_are_clipped_to_the_map_nothing_is_drawn_for_another_continent() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, { path("tram", { { -500, 500 }, { 1500, 500 } }) }, view())
		local clipped = list(buf)
		local other = S.Path("tram", { { 1, 500, 100 }, { 1, 500, 900 } })
		S.Map(buf, { other }, view())
		emit({ clipped = clipped, other = buf.n })"#,
	);
	let clipped = arr(&out["clipped"]);
	assert_eq!(clipped.len(), 1);
	assert!(near(f(&clipped[0]["x"]), 500.0) && near(f(&clipped[0]["len"]), 1000.0), "only the part on the map");
	assert_eq!(out["other"], 0);
}

#[test]
fn every_buffer_is_bounded_a_pool_never_grows_past_its_limit() {
	let out = strokes(
		r#"
		local small, full = S.New(50), S.New()
		local long = path("walk", { { 0, 0 }, { 1000, 0 }, { 1000, 1000 }, { 0, 1000 }, { 0, 0 }, { 1000, 1000 } })
		S.Map(small, { long }, view({ scale = 4 }))
		-- At 40 px per unit the same walk asks for far more than the limit.
		S.Map(full, { long }, view({ scale = 40 }))
		emit({ small = small.n, full = full.n, limit = S.LIMIT, cap = S.New(99999).limit })"#,
	);
	assert_eq!(out["small"], 50);
	assert_eq!(out["full"], out["limit"]);
	assert_eq!(out["cap"], out["limit"], "a buffer never asks for more than the limit");
}

#[test]
fn redrawing_reuses_the_buffer_no_table_is_allocated_per_draw() {
	let out = strokes(
		r#"
		local buf = S.New()
		local paths = { path("walk", { { 100, 500 }, { 400, 500 }, { 400, 800 } }), path("tram", { { 400, 800 }, { 900, 800 } }, true) }
		local v = view({ marks = { 0.4, 0.8, 6 }, markCount = 1 })
		for _ = 1, 50 do S.Map(buf, paths, v) end -- the interpreter's own first-run growth
		local function grown(n)
			collectgarbage("collect"); collectgarbage("stop")
			local before = collectgarbage("count")
			for _ = 1, n do S.Map(buf, paths, v) end
			local kb = collectgarbage("count") - before
			collectgarbage("restart")
			return kb
		end
		local base = grown(10)
		emit({ grown = grown(3000) - base, n = buf.n })"#,
	);
	assert!(f(&out["n"]) > 0.0);
	assert!(f(&out["grown"]) < 1.0, "2990 more redraws allocated {} KB", out["grown"]);
}

#[test]
fn minimap_projected_around_the_player_turned_with_the_facing_clipped_to_the_face_a_gap_at_the_guide_pin() {
	let out = strokes(
		r#"
		local buf = S.New()
		-- Player at the origin, 100 yd view radius, a 200 px minimap. The walk runs 200 yd east (wy -200).
		local walk = S.Path("walk", { { 0, 0, 0 }, { 0, 0, -200 } })
		local v = { c = 0, x = 0, y = 0, radius = 100, facing = 0, width = 200, height = 200, scale = 1, colors = COLORS }
		S.Minimap(buf, { walk }, v)
		local east = list(buf)
		v.facing = math.pi / 2 -- facing west: east is down on a rotating minimap
		S.Minimap(buf, { walk }, v)
		local turned = list(buf)
		v.facing = 0
		v.goalC, v.goalX, v.goalY, v.goalRadius = 0, 0, -50, 8
		local gx, gy = S.Minimap(buf, { walk }, v)
		emit({ east = east, turned = turned, gap = list(buf), gx = gx, gy = gy })"#,
	);
	let east = arr(&out["east"]);
	assert!(!east.is_empty());
	assert!(east.iter().all(|s| near(f(&s["y"]), 100.0) && f(&s["x"]) >= 100.0), "east of the centre, on its row");
	assert!(east.iter().map(|s| f(&s["x"])).fold(f64::NEG_INFINITY, f64::max) < 200.0, "clipped inside the face");
	assert!(arr(&out["turned"]).iter().all(|s| near(f(&s["x"]), 100.0) && f(&s["y"]) >= 100.0), "turned: down from the centre");
	assert!(near(f(&out["gx"]), 0.5) && near(f(&out["gy"]), 0.0));
	let reach = 8.0 + STOP_GAP + DOT / 2.0 + RIM;
	let gap = arr(&out["gap"]);
	assert!(!gap.is_empty());
	assert!(gap.iter().all(|s| (f(&s["x"]) - 150.0).abs() >= reach), "no dot under the guide pin");
}

#[test]
fn the_live_start_the_nearest_point_ahead_on_the_walk_progress_never_runs_back() {
	let out = strokes(
		r#"
		local p = S.Path("walk", { { 0, 0, 0 }, { 0, 0, -100 }, { 0, -100, -100 }, { 0, -100, 0 } })
		local a = S.Live(p, 0, 5, -50, nil, 60)
		local b = S.Live(p, 0, -50, -95, a, 60)
		local back = S.Live(p, 0, 5, -50, b, 60)
		local far = S.Live(p, 0, 500, 500, nil, 60)
		emit({ a = a, b = b, back = back, far = far or false })"#,
	);
	assert_eq!(out["a"], 2, "on the first segment");
	assert_eq!(out["b"], 3, "on the second");
	assert_eq!(out["back"], 3, "walking back does not undo progress");
	assert_eq!(out["far"], false, "off the walk: no live start");
}

// The painters with Nav: Core/Init.lua, Nav/Nav.xml and the route line files against tests/lua/stub_nav.lua
// (map 9000: 2000 yd across, origin at its centre).
fn lines() -> Addon {
	Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml", "Maps/FlightPaths.lua", "Maps/RouteStrokes.lua", "Maps/RouteSparkle.lua", "Maps/RouteLines.lua"])
}

const PAINTED_PRELUDE: &str = r#"
local N, R, Pins, nav = Polestar.Nav, Polestar.RouteLines, Polestar.Pins, stub.nav
Polestar.Set("nav.navRouting", false) -- The painters draw a direct walk on this map unless the scene supplies a polyline.
-- The dots style, drawn at once: the line style and the draw-in have tests of their own below.
Polestar.Set("nav.lineStyle", "dots")
Polestar.Set("ui.reduceMotion", true)
-- With navRouting off the walks are drawn straight, no walking path known (`straight`), which every style dashes
-- (#3418, the strokes' own test below): these scenes paint them as found walks.
do
	local geometry = N.GetRouteGeometry
	N.GetRouteGeometry = function(...)
		local g = geometry(...)
		for _, l in ipairs(type(g) == "table" and g.legs or {}) do l.straight = nil end
		return g
	end
end
local function target(wx, wy)
	local m, x, y = nav.mapPoint(wx, wy)
	N.SetTarget(m, x, y, "Target")
end
WorldMapFrame:GetCanvas():SetSize(1000, 1000)
local function shown(owner)
	local n = 0
	for _, line in ipairs(owner and owner.lines or {}) do if line:IsShown() then n = n + 1 end end
	return n
end
local function worldPin()
	local f = R.GetWorldFrame()
	if f and f:IsShown() then return f end
end
"#;

fn painted(script: &str) -> Value {
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], addons: vec![lines()], login: true, script: format!("{PAINTED_PRELUDE}{script}"), ..Default::default() }).remove(0)
}

#[test]
fn the_painters_draw_the_route_on_the_world_map_and_the_minimap_and_stand_in_for_the_trail() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local r = {}
		r.active = R.Active()
		r.trail = Pins.GetTrail() ~= nil
		r.world = R.GetStrokes("world").n
		r.worldLines = shown(worldPin())
		r.minimap = R.GetStrokes("minimap").n
		r.paths = #R.GetPaths()
		Polestar.Set("nav.routeLines", false)
		stub.advance(0.3)
		r.offWorld = worldPin() == nil
		r.offTrail = Pins.GetTrail() ~= nil
		Polestar.Set("nav.routeLines", true)
		stub.advance(0.3)
		r.backTrail = Pins.GetTrail() ~= nil
		r.backWorld = shown(worldPin())
		emit(r)"#,
	);
	assert_eq!(out["active"], true);
	assert_eq!(out["paths"], 1, "one walk to the target");
	assert!(f(&out["world"]) > 10.0 && out["worldLines"] == out["world"], "world map: {} strokes, {} lines shown", out["world"], out["worldLines"]);
	assert!(f(&out["minimap"]) > 3.0, "minimap: {} strokes", out["minimap"]);
	assert_eq!(out["trail"], false, "the trail stands down while the lines draw");
	assert_eq!(out["offWorld"], true, "nav.routeLines off: no world lines");
	assert_eq!(out["offTrail"], true, "and the trail is back");
	assert_eq!(out["backTrail"], false);
	assert!(f(&out["backWorld"]) > 10.0);
}

// #3828 (flep): the route line is a switch of its own. Only the arrow's samples asked for the walk to a new target,
// so with the arrow off the line stayed until the next step, then nothing was drawn. Now, arrow off: the walk to
// each step's goal is asked and drawn; with the lines off as well, nothing is asked.
#[test]
fn with_the_arrow_off_the_walk_to_each_new_step_is_asked_and_its_line_drawn() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.navRouting", true)
		Polestar.Set("nav.arrow", false)
		local asked = {}
		N.Path = { Find = function(_, from, to, done)
			local job = { from = from, to = to, done = done }
			asked[#asked + 1] = job
			return job
		end, Cancel = function() end }
		local function answer()
			local job = asked[#asked]
			if job then job.done({ job.from, job.to }, 600, { walkChecked = true }) end
		end
		local function step(i, wx, wy)
			local m, x, y = nav.mapPoint(wx, wy)
			nav.changeStep(i, { map = m, x = x, y = y, label = "Step " .. i, stepIndex = i, goalIndex = 1, kind = "goto", r = 8 })
		end
		local function to() local job = asked[#asked]; return job and { math.floor(job.to.x + 0.5), math.floor(job.to.y + 0.5) } or false end
		nav.place(0, 0)
		nav.showWorldMap(9000)
		step(1, 0, -600)
		stub.advance(0.6)
		local first = { asked = #asked, to = to() }
		answer()
		stub.advance(0.6)
		first.world = R.GetStrokes("world").n
		step(2, 600, 0)
		stub.advance(0.6)
		local second = { asked = #asked, to = to() }
		answer()
		stub.advance(0.6)
		second.world, second.paths, second.arrow = R.GetStrokes("world").n, #R.GetPaths(), N.arrow.frame:IsShown() and true or false
		Polestar.Set("nav.routeLines", false)
		step(3, -600, 0)
		stub.advance(0.6)
		emit({ first = first, second = second, linesOff = #asked })"#,
	);
	assert_eq!(json!([&out["first"]["asked"], &out["first"]["to"]]), json!([1, [0, -600]]), "the first step's walk is asked: {out}");
	assert!(f(&out["first"]["world"]) > 10.0, "and drawn: {out}");
	assert_eq!(json!([&out["second"]["asked"], &out["second"]["to"]]), json!([2, [600, 0]]), "the next step's walk is asked too: {out}");
	assert!(f(&out["second"]["world"]) > 10.0 && out["second"]["paths"] == 1, "and drawn: {out}");
	assert_eq!(out["second"]["arrow"], false, "the arrow stays off");
	assert_eq!(out["linesOff"], 2, "the lines off too: no walk asked");
}

#[test]
fn the_minimap_redraws_only_when_something_changed_and_its_line_pool_never_shrinks_or_passes_its_bound() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(0.5)
		local strokes = R.GetStrokes("minimap")
		local first = strokes.n
		-- Standing still: the buffer is not rewritten (a sentinel survives).
		strokes.x1[1] = 12345
		stub.advance(1)
		local still = strokes.x1[1] == 12345
		nav.place(0, -100)
		stub.advance(0.3)
		local moved = strokes.x1[1] ~= 12345
		emit({ first = first, still = still, moved = moved, limit = strokes.limit })"#,
	);
	assert!(f(&out["first"]) > 0.0);
	assert_eq!(out["still"], true, "no redraw while nothing changes");
	assert_eq!(out["moved"], true, "moving redraws");
	assert!(f(&out["limit"]) <= 600.0);
}

// The game redraws the minimap every frame; a line laid out less often lags the terrain under it and jumps to
// catch up (jitter at 60+ fps). It follows the pins' sampling of the view, so standing still it reads nothing at
// all (the pins read at their watcher's 10 Hz), and moving reads it once a frame (PR #1800 review).
#[test]
fn the_minimap_line_follows_every_rendered_frame_while_the_view_changes_and_reads_nothing_extra_standing_still() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(1)
		local C = Polestar.Compat
		local reads, orig = {}, C.GetPlayerWorldPosition
		C.GetPlayerWorldPosition = function(...)
			local file = debug.getinfo(2, "S").source:match("([%w]+)%.lua$") or "?"
			reads[file] = (reads[file] or 0) + 1
			return orig(...)
		end
		local strokes = R.GetStrokes("minimap")
		local function frame()
			strokes.x1[1] = 12345
			stub.advance(1 / 144)
			return strokes.x1[1] ~= 12345 and 1 or 0
		end
		local r = { moving = 0, still = 0 }
		stub.fire("PLAYER_STARTED_MOVING")              -- as the client does when the player sets off
		for i = 1, 24 do                                 -- 24 frames at 144 fps, a step each
			nav.place(0, -i * 0.05)
			r.moving = r.moving + frame()
		end
		r.movingLine, r.movingPins = reads.RouteLines or 0, reads.Pins or 0
		stub.advance(1)                                  -- the drivers settle
		for _ = 1, 24 do r.still = r.still + frame() end
		reads = {}
		for _ = 1, 144 do stub.advance(1 / 144) end      -- one still second at 144 fps
		r.stillLine, r.stillPins = reads.RouteLines or 0, reads.Pins or 0
		emit(r)"#,
	);
	assert_eq!(out["moving"], 24, "one layout per rendered frame while moving");
	assert_eq!(out["movingLine"], 0, "moving, the line draws from the pins' reads");
	// 24 frames are a sixth of a second: the 10 Hz watcher ticks once or twice among them.
	let pins = f(&out["movingPins"]);
	assert!((24.0..=26.0).contains(&pins), "which read the position once a frame ({pins} in 24)");
	assert_eq!(out["still"], 0, "nothing redrawn while the view holds still");
	assert_eq!(out["stillLine"], 0, "still, the line reads nothing ({} a second)", out["stillLine"]);
	assert!(f(&out["stillPins"]) <= 10.0, "and the pins at their watcher's 10 Hz ({} a second)", out["stillPins"]);
}

// The minimap line's own driver (an OnUpdate) runs only while the line moves on its own: the flowing dots, the
// sparkles, the draw-in. A still line on a still minimap ran it every frame all session (0.4.4 test build:
// 80,768 runs in 35 minutes); now it runs no frame at all, and moving, turning, a new route and every animation
// still draw.
#[test]
fn the_minimap_line_s_driver_runs_only_while_the_line_animates_a_still_route_costs_no_frame() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(0.5)
		local mm = R.GetMinimapFrame()
		local driver
		for _, fr in ipairs(stub.frames) do
			if fr.parent == mm and fr.scripts.OnUpdate then driver = fr end
		end
		local runs, script = 0, driver.scripts.OnUpdate
		driver.scripts.OnUpdate = function(...) runs = runs + 1; return script(...) end
		local S, draws = Polestar.RouteStrokes, 0
		local layout, flow = S.Minimap, S.Flow
		S.Minimap = function(...) draws = draws + 1; return layout(...) end
		S.Flow = function(...) draws = draws + 1; return flow(...) end
		local function count(fn, seconds)
			runs, draws = 0, 0
			fn()
			stub.advance(seconds)
			return { runs = runs, draws = draws }
		end
		local r = {}
		r.idle = count(function() end, 5)                                   -- 100 still frames
		r.moved = count(function() nav.place(0, -50) end, 0.3)
		r.turned = count(function() SetCVar("rotateMinimap", "1"); nav.facing = 1 end, 0.3)
		stub.advance(1)
		r.idleTurned = count(function() end, 2)
		SetCVar("rotateMinimap", "0")
		r.route = count(function() target(0, -700) end, 0.3)
		stub.advance(1)
		-- The dots flowing (reduce motion off), the sparkles, a line's draw-in.
		Polestar.Set("ui.reduceMotion", false)
		r.crawl = count(function() end, 1)
		r.sparkle = count(function() Polestar.Set("nav.lineStyle", "sparkle") end, 1)
		Polestar.Set("nav.lineStyle", "line")
		r.drawIn = count(function() target(0, -400) end, 0.4)
		stub.advance(1)
		r.afterDrawIn = count(function() end, 2)
		emit(r)"#,
	);
	let n = |k: &str, f2: &str| f(&out[k][f2]);
	assert_eq!((n("idle", "runs"), n("idle", "draws")), (0.0, 0.0), "100 still frames with a route: no driver run, no layout: {out}");
	assert!(n("moved", "draws") > 0.0, "moving draws: {out}");
	assert!(n("turned", "draws") > 0.0, "turning a rotating minimap draws: {out}");
	assert_eq!((n("idleTurned", "runs"), n("idleTurned", "draws")), (0.0, 0.0), "and still again, nothing: {out}");
	assert!(n("route", "draws") > 0.0, "a new route draws: {out}");
	assert!(n("crawl", "runs") >= 19.0 && n("crawl", "draws") >= 8.0, "the flowing dots draw at their 20 Hz: {out}");
	assert!(n("sparkle", "runs") >= 19.0, "the sparkles draw: {out}");
	assert!(n("drawIn", "runs") >= 7.0 && n("drawIn", "draws") >= 1.0, "the draw-in runs: {out}");
	assert_eq!(n("afterDrawIn", "runs"), 0.0, "and the driver sleeps once it is over: {out}");
}

// The flowing dots' tick only moves them: the minimap's layout keeps the walk's segments on its face, and a tick
// lays the dots along them at the new phase, the strokes around them copied as they were. No layout, no
// position read, and the strokes are the same a full layout at that moment draws.
#[test]
fn a_flow_tick_moves_the_dots_along_the_kept_layout_the_same_strokes_a_full_layout_draws_with_no_layout_or_read() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("ui.reduceMotion", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		local walk = {}
		for i = 0, 30 do walk[#walk + 1] = { 0, 40 * math.sin(i / 6), -i * 5 } end
		local geom = { legs = {
			{ kind = "walk", pts = walk, current = true },
			{ kind = "flight", pts = { { 0, walk[#walk][2], -150 }, { 0, 100, -100 } } },
			{ kind = "walk", pts = { { 0, 100, -100 }, { 0, 60, -40 }, { 0, 80, 0 } } },
		} }
		N.GetRouteGeometry = function() return geom end
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(1)                       -- past the new route's draw-in
		local S, layouts, reads = Polestar.RouteStrokes, 0, 0
		local layout = S.Minimap
		S.Minimap = function(...) layouts = layouts + 1; return layout(...) end
		local C = Polestar.Compat
		local position = C.GetPlayerWorldPosition
		C.GetPlayerWorldPosition = function(...)
			if (debug.getinfo(2, "S").source or ""):match("RouteLines%.lua$") then reads = reads + 1 end
			return position(...)
		end
		local buf = R.GetStrokes("minimap")
		-- A dot by its centre (one on a bend may be laid along either segment: the same round dot).
		local function snapshot()
			local t = {}
			for i = 1, buf.n do
				local dot = buf.dot[i]
				local x1, y1, x2, y2 = buf.x1[i], buf.y1[i], buf.x2[i], buf.y2[i]
				if dot then x1, y1, x2, y2 = (x1 + x2) / 2, (y1 + y2) / 2, 0, 0 end
				t[i] = { x1, y1, x2, y2, dot and 0 or buf.ux[i], dot and 0 or buf.uy[i], buf.width[i], buf.under[i], buf.alpha[i], dot, buf.color[i] == buf.color[1] }
			end
			return t
		end
		local function firstDot()
			for i = 1, buf.n do if buf.dot[i] then return buf.x1[i], buf.y1[i] end end
		end
		local x0, y0 = firstDot()
		-- 20 flow ticks, each step a whole tick (stub.advance's last step of a longer span can fall short of
		-- the 20 Hz interval and leave the dots a tick behind the clock).
		for _ = 1, 20 do stub.advance(0.05) end
		local r = { layouts = layouts, reads = reads, n = buf.n }
		local x1, y1 = firstDot()
		r.moved = x1 ~= x0 or y1 ~= y0
		local flowed = snapshot()
		Polestar.Fire("NAV_ROUTE_GEOMETRY")   -- a full layout at the same moment
		local full = snapshot()
		r.same, r.flowed, r.full = true, #flowed, #full
		for i = 1, math.max(#flowed, #full) do
			local a, b = flowed[i], full[i]
			if not (a and b) then r.same = false break end
			for k = 1, #a do
				local d = type(a[k]) == "number" and math.abs(a[k] - b[k]) > 0.01 or type(a[k]) ~= "number" and a[k] ~= b[k]
				if d then r.same = false; r.at = { i, k, a[k], b[k] } break end
			end
		end
		local dots, still = 0, 0
		for i = 1, buf.n do if buf.dot[i] then dots = dots + 1 else still = still + 1 end end
		r.dots, r.still = dots, still
		emit(r)"#,
	);
	assert!(f(&out["dots"]) > 5.0 && f(&out["still"]) > 0.0, "dots and the flight's strokes on the minimap: {out}");
	assert_eq!((out["layouts"].clone(), out["reads"].clone()), (json!(0), json!(0)), "a second of flow: no layout, no position read: {out}");
	assert_eq!(out["moved"], true, "the dots moved: {out}");
	assert_eq!(out["same"], true, "the strokes a full layout draws at that moment: {out}");
}

#[test]
fn moving_a_route_stroke_updates_both_ends_without_reapplying_its_unchanged_look() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(0.5)
		local mm = R.GetMinimapFrame()
		local line, shadow = mm.lines[1], mm.outlines[1]
		local ends, styles = 0, 0
		for _, region in ipairs({ line, shadow }) do
			for _, method in ipairs({ "SetVertexColor", "SetThickness", "SetAlpha", "Show", "Hide", "SetStartPoint", "SetEndPoint" }) do
				local fn = region[method]
				region[method] = function(...)
					if method == "SetStartPoint" or method == "SetEndPoint" then ends = ends + 1 else styles = styles + 1 end
					return fn(...)
				end
			end
		end
		stub.fire("PLAYER_STARTED_MOVING")
		for i = 1, 30 do nav.place(i / 10, -i / 10); stub.advance(1 / 60) end
		local r = { ends = ends, styles = styles, width = line:GetThickness() }
		Polestar.Set("nav.dotColor", "magenta")
		Polestar.Set("nav.minimapDotsSize", 1.2)
		Polestar.Set("nav.minimapRouteAlpha", 0.5)
		stub.advance(0.1)
		local red, green, blue = line:GetVertexColor()
		r.rgb, r.alpha, r.wider = { red, green, blue }, line:GetAlpha(), line:GetThickness() > r.width
		emit(r)"#,
	);
	assert!(f(&out["ends"]) >= 60.0, "the core follows every rendered frame, both ends");
	assert_eq!(out["styles"], 0, "movement alone does not write tint, alpha, thickness or visibility again");
	assert_eq!(out["rgb"], json!([1, 0.3, 0.85]));
	assert_eq!(out["alpha"], 0.5);
	assert_eq!(out["wider"], true);
}

// The lines are Polestar's own frame on the canvas (Nav/MapCanvas.lua): nothing is acquired from the map or
// released to it, so combat changes nothing.
#[test]
fn nav_qa_c4_in_combat_the_world_map_lines_redraw_on_the_frame_in_hand_and_turn_off_at_once() {
	let out = painted(
		r#"
		local C = Polestar.Compat
		function C.InCombat() return stub.inCombat and true or false end
		Polestar.Set("nav.travel", false)
		nav.place(0, 0)
		target(0, -600)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local pin = worldPin()
		stub.inCombat = true
		target(300, -600)
		stub.advance(0.3)
		local r = { samePin = worldPin() == pin, lines = shown(pin) }
		Polestar.Set("nav.routeLines", false)
		r.offInCombat = worldPin() == nil
		stub.inCombat = false
		emit(r)"#,
	);
	assert_eq!(out["samePin"], true, "the frame in hand is redrawn, not swapped");
	assert!(f(&out["lines"]) > 10.0);
	assert_eq!(out["offInCombat"], true, "turning the lines off in combat takes effect at once");
}

#[test]
fn nav_qa_c5_a_secret_position_or_facing_hides_the_minimap_line_with_no_error() {
	let out = painted(
		r#"
		local C = Polestar.Compat
		-- The client's secret values cannot be faked in plain Lua: this facing reads as secret.
		local SECRET = 1.2345
		function C.IsSecret(v) return v == SECRET end
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(0.3)
		local before = R.GetStrokes("minimap").n
		local real = C.GetPlayerFacing
		C.GetPlayerFacing = function() return SECRET end
		SetCVar("rotateMinimap", "1")
		stub.advance(0.3)
		local hidden = R.GetStrokes("minimap").n
		C.GetPlayerFacing = real
		SetCVar("rotateMinimap", "0")
		stub.advance(0.3)
		emit({ before = before, hidden = hidden, back = R.GetStrokes("minimap").n })"#,
	);
	assert!(f(&out["before"]) > 0.0);
	assert_eq!(out["hidden"], 0, "hidden while the facing is unreadable");
	assert!(f(&out["back"]) > 0.0, "back once it reads again");
}

#[test]
fn nav_qa_c12_a_pooled_line_swapping_between_dot_and_stroke_starts_from_the_whole_texture() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local pin = worldPin()
		local line = pin.lines[1]
		line:SetTexCoord(0, 0.5, 0, 0.5) -- as if left over from another use
		-- The route becomes a tram ride: line 1 swaps from a dot to a stroke.
		local geom = { legs = { { kind = "tram", pts = { { 0, 0, 0 }, { 0, 0, -600 } }, current = true } } }
		local real = N.GetRouteGeometry
		N.GetRouteGeometry = function() return geom end
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		N.GetRouteGeometry = real
		emit({ coords = line.texCoord, dot = pin.dots[1] })"#,
	);
	assert_eq!(out["dot"], "flat", "line 1 now a flat stroke");
	assert_eq!(out["coords"], json!([0, 1, 0, 1]));
}

#[test]
fn nav_qa_k7_a_zero_length_lift_leg_its_shaft_point_twice_draws_nothing_and_never_divides_by_zero() {
	let out = strokes(
		r#"
		local buf = S.New()
		local lift = S.Path("tram", { { 0, 500, 500 }, { 0, 500, 500 } })
		local walk = S.Path("walk", { { 0, 500, 100 }, { 0, 500, 100 }, { 0, 500, 300 } })
		S.Map(buf, { lift, walk }, view({ marks = { 0.5, 0.5, 6 }, markCount = 1 }))
		local ok = true
		for i = 1, buf.n do
			for _, k in ipairs({ "x1", "y1", "x2", "y2", "ux", "uy" }) do
				local v = buf[k][i]
				if v ~= v or v == math.huge or v == -math.huge then ok = false end
			end
		end
		local mm = S.New()
		S.Minimap(mm, { lift }, { c = 0, x = 500, y = 500, radius = 100, facing = 0, width = 100, height = 100, scale = 1, colors = COLORS })
		emit({ finite = ok, n = buf.n, lift = mm.n, live = S.Live(lift, 0, 500, 500, nil, 60) or false })"#,
	);
	assert_eq!(out["finite"], true, "no NaN or infinite stroke");
	assert!(f(&out["n"]) > 5.0, "the walk after it still draws");
	assert_eq!(out["lift"], 0);
}

#[test]
fn a_multi_point_boat_draws_straight_along_its_points_and_never_wraps_to_its_last_point_spf_strokes_lua_298_note() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, { path("boat", { { 100, 100 }, { 300, 100 }, { 300, 300 } }) }, view())
		emit(list(buf))"#,
	);
	let out = arr(&out);
	assert_eq!(out.len(), 2);
	assert!(near(f(&out[0]["y"]), 100.0) && near(f(&out[0]["x"]), 200.0));
	assert!(near(f(&out[1]["x"]), 300.0) && near(f(&out[1]["y"]), 200.0));
}

#[test]
fn nav_qa_k8_a_chokepoint_stop_wears_its_glyph_a_hand_made_stop_no_choke_keeps_the_plain_disc() {
	let out = painted(
		r#"
		local function pt(wx, wy) return { c = 0, wx = wx, wy = wy } end
		local legs = {
			{ kind = "walk", from = pt(0, 0), to = pt(0, -100), choke = { kind = "bridge", name = "Lakeshire bridge" }, label = "Cross the bridge" },
			{ kind = "walk", from = pt(0, -100), to = pt(0, -200), choke = { kind = "tunnel" }, label = "Through the tunnel" },
			{ kind = "walk", from = pt(0, -200), to = pt(0, -300), label = "Walk to the cave mouth" },
			{ kind = "walk", from = pt(0, -300), to = pt(0, -400), label = "To the goal" },
		}
		N.GetRoute = function() return legs, 1 end
		target(0, -400)
		N.layers.Update()
		local out = {}
		for i, p in ipairs(Pins.GetLayer("nav.route") or {}) do
			GameTooltip.lines = {}
			p.tooltip(GameTooltip)
			out[i] = { icon = p.icon or false, tip = GameTooltip.lines }
		end
		emit(out)"#,
	);
	let out = arr(&out);
	assert_eq!(out.len(), 3);
	assert_eq!(out[0]["icon"], "map:bridge");
	assert!(out[0]["tip"].as_array().is_some_and(|a| a.iter().any(|l| l == "Lakeshire bridge")), "the chokepoint is named in the tooltip");
	assert_eq!(out[1]["icon"], "map:cave", "a tunnel wears the cave glyph; no name, no extra line");
	assert_eq!(out[2]["icon"], "map:stop", "no choke: the stop glyph");
}

#[test]
fn review_p3_8_blizzard_worldmap_loading_after_login_draws_the_route_lines_on_the_map() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		before: "stub.savedMap = WorldMapFrame; WorldMapFrame = nil".into(),
		addons: vec![lines()],
		login: true,
		script: r#"
local N, R, nav = Polestar.Nav, Polestar.RouteLines, stub.nav
Polestar.Set("nav.travel", false)
Polestar.Set("nav.navRouting", false)
nav.place(0, 0)
local m, x, y = nav.mapPoint(0, -600)
N.SetTarget(m, x, y, "Target")
stub.advance(0.3)
local before = R.GetWorldFrame()
WorldMapFrame = stub.savedMap
WorldMapFrame:GetCanvas():SetSize(1000, 1000)
stub.fire("ADDON_LOADED", "Blizzard_WorldMap")
nav.showWorldMap(9000)
local f = R.GetWorldFrame()
emit({ before = before == nil, shown = f ~= nil and f:IsShown(), strokes = R.GetStrokes("world").n })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["before"], true);
	assert_eq!(out["shown"], true, "the lines show once the map addon loads");
	assert!(f(&out["strokes"]) > 10.0);
}

// Another addon's map canvas, handed over with MapCanvas.Add (#1938), draws the route lines as the world map does: its
// show and map changes reach the maps' view watcher, never the minimap's (#1800), which would take the canvas's
// arguments for the minimap's view.
#[test]
fn a_map_canvas_another_addon_adds_draws_the_route_lines_as_the_world_map_does() {
	let out = painted(
		r#"
		local errors = 0
		geterrorhandler = function() return function() errors = errors + 1 end end
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		local own = stub.newMapCanvas("TestAddonWorldMap")
		own.mapID = 9000
		own:GetCanvas():SetSize(1000, 1000)
		Polestar.MapCanvas.Add(own)
		own:Show()
		stub.runMapFrame(own, 0)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		-- The strokes of RouteLines' frame on a map's canvas (its pin: a projection and strokes of its own).
		local function strokesOn(map)
			local canvas = map:GetCanvas()
			for _, f in ipairs(stub.frames) do
				if rawget(f, "projection") and rawget(f, "strokes") and f:IsVisible() then
					local p = f.parent
					while p and p ~= canvas do p = p.parent end
					if p then return f.strokes.n end
				end
			end
			return 0
		end
		emit({ own = strokesOn(own), world = R.GetStrokes("world").n, minimap = R.GetStrokes("minimap").n, errors = errors })"#,
	);
	assert!(f(&out["world"]) > 10.0 && f(&out["minimap"]) > 3.0, "the world map and the minimap draw the walk: {out}");
	assert!(f(&out["own"]) > 10.0, "the added canvas draws it too: {out}");
	assert_eq!(out["errors"], 0, "no listener error: {out}");
}

// A walk to a flight master, the flight and the walk after it, planned, then the map opened: the first draw holds
// every leg, on the game's map and on OpenMap's stitched map. OpenMap's world map frame shows only the zone under
// its view's centre (here 9002, the east half of Testshire, as Durotar under Orgrimmar's flight master) while its
// view shows the zones around it: the lines were clipped to that zone, so only the last walk and the end of the
// flight drew until the view settled on a map holding the whole route.
fn first_draw(open: &str) -> Value {
	painted(&format!(
		r#"
		_G.OpenMapAPI = {{
			IsStitched = function() return stub.stitched end,
			-- The host map's fractions, past 0..1 where the view shows beyond it (OpenMap's CanvasFromWorldPos).
			CanvasFromWorldPos = function(c, wx, wy)
				local b = nav.maps[stub.worldMapID]
				if c ~= b.c then return nil end
				return (wy - b.left) / (b.right - b.left), (wx - b.top) / (b.bottom - b.top)
			end,
			ArtTopLevel = function() return 700 end,
		}}
		nav.maps[9002] = {{ c = 0, top = 1000, bottom = -1000, left = 0, right = -1000, name = "East Testshire" }}
		nav.useTravelWorld()
		local flags = Polestar.CharState().flags
		flags.taxi = {{ [1] = true, [2] = true }}
		-- What the flight master flies: a bow north of the straight line.
		Polestar.FlightTracks[1] = {{ [2] = {{ 0, 790, 0, 780, 200, 400, 300, 0, 200, -400, 0, -790, 0, -800 }} }}
		nav.place(0, 600)
		target(-200, -850)
		stub.advance(0.3)
		{open}
		local legs, ci = N.GetRoute()
		local kinds = {{}}
		for i = ci or 1, legs and #legs or 0 do kinds[#kinds + 1] = legs[i].kind end
		-- First draw: each leg's strokes, by kind and by side of the host map's west edge (canvas x 0 on 9002).
		local s, mid = R.GetStrokes("world"), stub.worldMapID == 9002 and 0 or 500
		local r = {{ kinds = kinds, n = s.n, painted = shown(worldPin()), westWalk = 0, eastWalk = 0, flightWest = 0, flightEast = 0 }}
		for i = 1, s.n do
			local x = (s.x1[i] + s.x2[i]) / 2
			if s.dot[i] then
				if x < mid then r.westWalk = r.westWalk + 1 else r.eastWalk = r.eastWalk + 1 end
			elseif x < mid then r.flightWest = r.flightWest + 1 else r.flightEast = r.flightEast + 1 end
		end
		emit(r)"#
	))
}

fn assert_every_leg(out: &Value, surface: &str) {
	assert_eq!(out["kinds"], json!(["walk", "fly", "walk"]), "{surface}: the route");
	assert!(f(&out["westWalk"]) > 0.0, "{surface}: the walk to the flight master: {out}");
	assert!(f(&out["flightWest"]) > 0.0 && f(&out["flightEast"]) > 0.0, "{surface}: the whole flight: {out}");
	assert!(f(&out["eastWalk"]) > 0.0, "{surface}: the walk from the flight master: {out}");
	assert_eq!(out["painted"], out["n"], "{surface}: every stroke painted on the first draw: {out}");
}

#[test]
fn the_map_opened_right_after_a_walk_flight_walk_is_planned_draws_every_leg_on_its_first_draw() {
	assert_every_leg(&first_draw("nav.showWorldMap(9000)"), "the game's map");
	assert_every_leg(&first_draw("stub.stitched = true\nnav.showWorldMap(9002)"), "OpenMap's stitched map");
}

#[test]
fn review_p3_9_the_world_map_walk_starts_at_the_player_with_the_minimap_line_off() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.minimapPins", false)
		nav.place(0, 0)
		target(0, -600)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local function firstX()
			local s, lo = R.GetStrokes("world"), math.huge
			for i = 1, s.n do lo = math.min(lo, s.x1[i], s.x2[i]) end
			return lo
		end
		local start = firstX()
		nav.place(0, -300) -- halfway, map x 650
		stub.advance(0.5)
		emit({ start = start, moved = firstX(), minimap = R.GetStrokes("minimap").n })"#,
	);
	assert_eq!(out["minimap"], 0, "no minimap line");
	assert!(f(&out["start"]) < 510.0, "starts at the planned start ({})", out["start"]);
	assert!(f(&out["moved"]) > 640.0, "then at the player ({})", out["moved"]);
}

// Beside the walk in open ground the arrow aims ahead at a point on it in sight (Nav/Walk.lua Walk.SightAim,
// Nav/Follow.lua): the walk's line runs from the player straight to that point, the way the arrow points, not
// across to the point ahead of the nearest one. The player 50 yd beside a walk with a corner at (0, -200): without
// a sight aim the line goes through the corner; aiming at the end (0, -400), it passes 33 yd (16 px) from it.
#[test]
fn beside_the_walk_with_the_arrow_aiming_ahead_in_sight_the_line_runs_from_the_player_to_that_point() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.minimapPins", false)
		nav.place(50, -100)
		target(0, -400)
		local geom = { legs = { { kind = "walk", pts = { { 0, 0, 0 }, { 0, 0, -200 }, { 0, 0, -400 } }, current = true } } }
		N.GetRouteGeometry = function() return geom end
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local _, px, py = nav.mapPoint(0, -200) -- percent of the map; the canvas is 1000 px, strokes run down from 0
		local cx, cy = px * 10, -py * 10
		-- The nearest a stroke comes to the corner, in canvas pixels.
		local function nearest()
			local s, best = R.GetStrokes("world"), math.huge
			for i = 1, s.n do
				local ax, ay, bx, by = s.x1[i], s.y1[i], s.x2[i], s.y2[i]
				local dx, dy = bx - ax, by - ay
				local l2 = dx * dx + dy * dy
				local t = l2 > 0 and math.max(0, math.min(1, ((cx - ax) * dx + (cy - ay) * dy) / l2)) or 0
				best = math.min(best, math.sqrt((ax + t * dx - cx) ^ 2 + (ay + t * dy - cy) ^ 2))
			end
			return best
		end
		local plain = nearest()
		N.walk.SightAim = function() return 0, 0, -400 end
		nav.place(50, -101)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(0.3)
		emit({ plain = plain, sighted = nearest(), n = R.GetStrokes("world").n })"#,
	);
	assert!(f(&out["n"]) > 5.0, "the walk is drawn ({} strokes)", out["n"]);
	assert!(f(&out["plain"]) < 6.0, "without a sight aim the line runs through the corner ({:.1} px)", f(&out["plain"]));
	assert!(f(&out["sighted"]) > 12.0, "toward the sight aim it passes the corner by ({:.1} px)", f(&out["sighted"]));
}

#[test]
fn review_p3_9_active_counts_only_legs_that_draw_no_one_point_jump_only_or_zero_length_route_stands_in_for_the_trail() {
	let out = painted(
		r#"
		nav.place(0, 0)
		target(0, -600)
		local geom
		N.GetRouteGeometry = function() return geom end
		local r = {}
		for _, case in ipairs({
			{ "hearth", { { kind = "hearth", pts = { { 0, 0, 0 }, { 0, 300, 300 } }, current = true } } },
			{ "teleport", { { kind = "teleport", pts = { { 0, 0, 0 }, { 1, 300, 300 } }, current = true } } },
			{ "onePoint", { { kind = "walk", pts = { { 0, 0, 0 } }, current = true } } },
			{ "shaft", { { kind = "lift", pts = { { 0, 5, 5 }, { 0, 5, 5 } }, current = true } } },
			{ "unknownKind", { { kind = "balloon", pts = { { 0, 0, 0 }, { 0, 300, 300 } }, current = true } } },
			{ "walk", { { kind = "hearth", pts = { { 0, 0, 0 }, { 0, 300, 300 } }, current = true },
				{ kind = "walk", pts = { { 0, 300, 300 }, { 0, 300, 0 } } } } },
		}) do
			geom = { legs = case[2] }
			Polestar.Fire("NAV_ROUTE_GEOMETRY")
			r[case[1]] = { active = R.Active(), trail = Pins.GetTrail() ~= nil }
		end
		emit(r)"#,
	);
	for k in ["hearth", "teleport", "onePoint", "shaft", "unknownKind"] {
		assert_eq!(out[k]["active"], false, "{k}: nothing to draw");
		assert_eq!(out[k]["trail"], true, "{k}: the trail stands in");
	}
	assert_eq!(out["walk"]["active"], true);
	assert_eq!(out["walk"]["trail"], false);
}

#[test]
fn review_p3_9_a_theme_change_re_applies_the_outline_colour_to_pooled_lines() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Theme/Theme.xml", "Nav/Nav.xml", "Maps/FlightPaths.lua", "Maps/RouteStrokes.lua", "Maps/RouteLines.lua"])],
		login: true,
		script: r#"
local N, nav, T = Polestar.Nav, stub.nav, Polestar.Theme
WorldMapFrame:GetCanvas():SetSize(1000, 1000)
Polestar.Set("nav.travel", false)
Polestar.Set("nav.navRouting", false)
nav.place(0, 0)
local m, x, y = nav.mapPoint(0, -600)
N.SetTarget(m, x, y, "Target")
nav.showWorldMap(9000)
stub.advance(0.3)
local pin = Polestar.RouteLines.GetWorldFrame()
local outline = pin.outlines[1]
outline:SetVertexColor(1, 0, 0) -- stale
T.Refresh()
local r, g, b = outline:GetVertexColor()
local sr, sg, sb = T.Color("scrim")
emit({ got = { r, g, b }, want = { sr, sg, sb } })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["got"], out["want"]);
}

#[test]
fn the_committed_flightpaths_lua_holds_the_real_network_s_tracks_not_a_test_fixture_s() {
	let file = addons_dir().join("Polestar").join("Maps").join("FlightPaths.lua");
	let file = serde_json::to_string(file.to_str().unwrap()).unwrap();
	let script = String::from("\n\t\tlocal f = assert(loadfile(")
		+ &file
		+ r#"))
		local ns = {}
		f("Polestar", ns)
		local pairs_, from = 0, 0
		for _, to in pairs(ns.FlightTracks) do
			from = from + 1
			for _ in pairs(to) do pairs_ = pairs_ + 1 end
		end
		local sw = ns.FlightTracks[2] and ns.FlightTracks[2][4]
		emit({ pairs = pairs_, from = from, stormwindToSentinel = sw and #sw or 0 })"#;
	let out = strokes(&script);
	assert!(f(&out["pairs"]) > 200.0, "{} tracks", out["pairs"]);
	assert!(f(&out["stormwindToSentinel"]) >= 6.0, "Stormwind to Sentinel Hill has its bends");
}

// Issue #1381: a herbalist's route dots sat on the minimap's own herb blips. "Route line on the minimap"
// (nav.minimapRoute) takes the line off the minimap, and the trail that stands in for it while route lines
// are off, and keeps the guide pin there and the line on the world map.
#[test]
fn route_line_on_the_minimap_off_takes_the_line_and_the_trail_off_the_minimap_and_keeps_the_guide_pin() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -190)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local function pins() return #Pins.GetMinimapFrames("nav.target") end
		local r = { default = Polestar.Get("nav.minimapRoute"), line = R.GetStrokes("minimap").n, pin = pins() }
		Polestar.Set("nav.minimapRoute", false)
		stub.advance(0.3)
		r.offLine, r.offFrame = R.GetStrokes("minimap").n, R.GetMinimapFrame():IsShown()
		r.offPin, r.offWorld, r.offTrail = pins(), shown(worldPin()), Pins.GetTrail() ~= nil
		-- Route lines off: the trail stands in on the world map, not on the minimap.
		Polestar.Set("nav.routeLines", false)
		stub.advance(0.3)
		local t = Pins.GetTrail()
		r.trailWorld, r.trailMinimap = t and t.world or false, t and t.minimap or false
		r.trailDots = #Pins.GetTrailFrames("minimap")
		Polestar.Set("nav.routeLines", true)
		Polestar.Set("nav.minimapRoute", true)
		stub.advance(0.3)
		r.backLine, r.backPin = R.GetStrokes("minimap").n, pins()
		emit(r)"#,
	);
	assert_eq!(out["default"], true, "on by default");
	assert!(f(&out["line"]) > 3.0, "the minimap line: {} strokes", out["line"]);
	assert_eq!(out["pin"], 1);
	assert_eq!(out["offLine"], 0, "off: no minimap line");
	assert_eq!(out["offFrame"], false);
	assert_eq!(out["offPin"], 1, "the guide pin stays");
	assert!(f(&out["offWorld"]) > 3.0, "the world map keeps its line");
	assert_eq!(out["offTrail"], false, "the lines still stand in for the trail");
	assert_eq!(out["trailWorld"], true);
	assert_eq!(out["trailMinimap"], false, "nor does the trail come back on the minimap");
	assert_eq!(out["trailDots"], 0);
	assert!(f(&out["backLine"]) > 3.0 && out["backPin"] == 1, "on again: the line is back");
}

// Issue #1381: Dot colour paints the walks one high-contrast colour on both maps (the other legs keep theirs:
// the_route_colour_tints_the_walk_alone_a_flight_keeps_its_own_colour); the minimap's opacity and
// size fade and scale its line alone (dots, spacing and the gap at the pin together), kept in range.
#[test]
fn the_dot_colour_tints_the_walk_on_both_maps_the_minimap_opacity_and_size_change_the_minimap_line_alone() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local function look()
			local mm, world = R.GetMinimapFrame().lines[1], worldPin().lines[1]
			local r, g, b = mm:GetVertexColor()
			local wr, wg, wb = world:GetVertexColor()
			return { mm = { r, g, b }, world = { wr, wg, wb }, alpha = mm:GetAlpha(), worldAlpha = world:GetAlpha(),
				width = mm:GetThickness(), worldWidth = world:GetThickness(), n = R.GetStrokes("minimap").n }
		end
		local r = { defaults = { Polestar.Get("nav.dotColor"), Polestar.Get("nav.minimapRouteAlpha"), Polestar.Get("nav.minimapDotsSize") } }
		r.route = look()
		Polestar.Set("nav.dotColor", "magenta")
		stub.advance(0.3)
		r.magenta = look()
		Polestar.Set("nav.minimapRouteAlpha", 0.5)
		Polestar.Set("nav.minimapDotsSize", 1.2)
		stub.advance(0.3)
		r.styled = look()
		Polestar.Set("nav.minimapRouteAlpha", 0)
		Polestar.Set("nav.minimapDotsSize", 9)
		stub.advance(0.3)
		r.clamped = look()
		Polestar.Set("nav.dotColor", "route")
		stub.advance(0.3)
		r.back = look()
		r.colors = R.DOT_COLORS
		emit(r)"#,
	);
	assert_eq!(out["defaults"], json!(["route", 1, 0.8]), "the dots at 80 % on the minimap by default (Fitz, 0.3.6)");
	let route = &out["route"];
	assert_eq!(route["mm"], route["world"], "the route colours on both maps");
	assert_ne!(route["mm"], json!([1, 0.3, 0.85]));
	let magenta = json!([1, 0.3, 0.85]);
	assert_eq!(out["colors"]["magenta"], magenta);
	assert_eq!(out["magenta"]["mm"], magenta, "the minimap's dots in the chosen colour");
	assert_eq!(out["magenta"]["world"], magenta, "and the world map's");
	assert_eq!(out["route"]["alpha"], 1);
	let styled = &out["styled"];
	assert!(near(f(&styled["alpha"]), 0.5), "minimap opacity 50%: {}", styled["alpha"]);
	assert!(near(f(&styled["width"]), f(&route["width"]) * 1.2 / 0.8), "minimap size 120%: {} from {}", styled["width"], route["width"]);
	assert!(f(&styled["n"]) < f(&route["n"]), "larger dots sit further apart: {} from {}", styled["n"], route["n"]);
	assert_eq!(styled["worldAlpha"], route["worldAlpha"], "the world map keeps its own opacity");
	assert_eq!(styled["worldWidth"], route["worldWidth"], "and its own size");
	assert!(near(f(&out["clamped"]["alpha"]), 0.2), "opacity no lower than 20%: {}", out["clamped"]["alpha"]);
	assert!(near(f(&out["clamped"]["width"]), f(&route["width"]) * 1.5 / 0.8), "size no larger than 150%");
	assert_eq!(out["back"]["mm"], route["mm"], "Route colours again");
}

// ---------------------------------------------------------------------------------------------------------------
// The line style (view.style "line", nav.lineStyle "line"): a walk as one continuous line over a soft shadow.
// ---------------------------------------------------------------------------------------------------------------

const LINE_W: f64 = 4.0;
const SHADOW: f64 = 3.0;
const CHEVRON_SPACING: f64 = 90.0;
const DASH: f64 = 7.0;
const DASH_GAP: f64 = 5.0;
const PLAYER_GAP: f64 = 9.0;
const DOT_ART: f64 = 64.0 / 42.0;

fn pieces(v: &Value) -> Vec<&Value> {
	arr(v).iter().filter(|s| truthy(&s["soft"])).collect()
}

#[test]
fn line_style_a_walk_is_one_piece_a_segment_end_to_end_over_a_soft_shadow_a_round_joint_only_at_a_sharp_bend() {
	let out = strokes(
		r#"
		-- East 300 px, a right angle south 300 px, then on 300 px turned 5 degrees.
		local d = math.rad(5)
		local pts = { { 100, 200 }, { 400, 200 }, { 400, 500 }, { 400 - 300 * math.sin(d), 500 + 300 * math.cos(d) } }
		local buf = S.New()
		S.Map(buf, { path("walk", pts) }, view({ style = "line", lineWidth = 4 }))
		local marked = S.New()
		S.Map(marked, { path("walk", pts) }, view({ style = "line", lineWidth = 4, chevrons = true, chevronColor = { 0, 0, 0 } }))
		local thick = S.New()
		S.Map(thick, { path("walk", pts) }, view({ style = "line", lineWidth = 99 }))
		local thickest
		for i = 1, thick.n do if thick.soft[i] then thickest = thick.width[i] break end end
		emit({ plain = list(buf), marked = list(marked), thick = thickest })"#,
	);
	let plain = arr(&out["plain"]);
	let lines = pieces(&out["plain"]);
	assert_eq!(lines.len(), 3, "one piece a segment");
	for s in &lines {
		assert!(near(f(&s["width"]), LINE_W) && near(f(&s["under"]), LINE_W + 2.0 * SHADOW), "4 px over a 10 px shadow");
		assert!(s["color"] == "walk" && f(&s["alpha"]) == 1.0 && !truthy(&s["dot"]));
	}
	for w in lines.windows(2) {
		// Each piece starts half the line's width back from where the last ends, along its own way: no notch at the bend.
		let (ex, ey) = (f(&w[0]["bx"]), f(&w[0]["by"]));
		let (ax, ay, bx, by) = (f(&w[1]["ax"]), f(&w[1]["ay"]), f(&w[1]["bx"]), f(&w[1]["by"]));
		assert!(near(((ax - ex).powi(2) + (ay - ey).powi(2)).sqrt(), LINE_W / 2.0), "overlaps by half the width");
		assert!((ex - ax) * (bx - ax) + (ey - ay) * (by - ay) > 0.0, "back along its own way");
	}
	let joints: Vec<_> = plain.iter().filter(|s| truthy(&s["dot"])).collect();
	assert_eq!(joints.len(), 1, "a joint at the right angle, none at the 5 degree turn");
	assert!(near(f(&joints[0]["x"]), 400.0) && near(f(&joints[0]["y"]), 200.0));
	assert!(near(f(&joints[0]["width"]), LINE_W * DOT_ART) && f(&joints[0]["under"]) == 0.0, "the line's width across, no outline of its own");
	assert_eq!(plain.len(), 4, "nothing else without chevrons");
	// Chevrons: 900 px of walk, one every 90 px from 45 px in: 10, two arms each, no outline, dark, 60 %.
	let arms: Vec<_> = arr(&out["marked"]).iter().filter(|s| s["color"] == "?").collect();
	assert_eq!(arms.len(), 20);
	assert!(arms.iter().all(|s| f(&s["under"]) == 0.0 && near(f(&s["alpha"]), 0.6) && near(f(&s["width"]), 1.5)));
	let first = arms.iter().map(|s| f(&s["ax"])).fold(f64::INFINITY, f64::min);
	assert!((first - (100.0 + CHEVRON_SPACING / 2.0)).abs() < 3.0, "the first chevron half a spacing in ({first})");
	assert_eq!(out["thick"], 12, "the thickness kept in range (2-12 px since 0.3.7's Route lines page)");
}

#[test]
fn line_style_clipped_to_the_map_flights_dashed_in_their_own_colour_rides_solid_the_walk_never_one_with_them() {
	let out = strokes(
		r#"
		local buf = S.New()
		S.Map(buf, { path("walk", { { -200, 500 }, { 1200, 500 } }) }, view({ style = "line" }))
		local across = list(buf)
		local both = S.New()
		local paths = { path("walk", { { 100, 100 }, { 400, 100 } }), path("flight", { { 400, 100 }, { 400, 700 } }), path("tram", { { 400, 700 }, { 900, 700 } }) }
		S.Map(both, paths, view({ style = "line" }))
		local dots = S.New()
		S.Map(dots, paths, view())
		emit({ across = across, both = list(both), dots = list(dots) })"#,
	);
	let across: Vec<&Value> = arr(&out["across"]).iter().filter(|s| truthy(&s["soft"])).collect();
	assert_eq!(across.len(), 1);
	assert!(near(f(&across[0]["ax"]), 0.0) && near(f(&across[0]["bx"]), 1000.0), "cut at the map's edges");
	let both = arr(&out["both"]);
	let flight: Vec<_> = both.iter().filter(|s| s["color"] == "flight").collect();
	let period = DASH + DASH_GAP;
	assert_eq!(flight.len(), (600.0 / period).ceil() as usize, "600 px of flight in {DASH} px dashes every {period} px");
	assert!(flight.iter().all(|s| f(&s["len"]) <= DASH + 1e-6 && !truthy(&s["soft"]) && f(&s["width"]) == 2.0));
	let walk: Vec<_> = both.iter().filter(|s| s["color"] == "walk" && truthy(&s["soft"])).collect();
	assert!(walk.len() == 1 && truthy(&walk[0]["soft"]) && near(f(&walk[0]["width"]), LINE_W), "the walk: one thick line");
	let tram: Vec<_> = both.iter().filter(|s| s["color"] == "tram").collect();
	assert!(tram.len() == 1 && near(f(&tram[0]["len"]), 500.0), "a ride stays one solid stroke");
	assert_eq!(arr(&out["dots"]).iter().filter(|s| s["color"] == "flight").count(), 1, "the dots style keeps its solid flight");
}

#[test]
fn line_style_the_walked_stretch_fades_out_behind_the_player_over_the_tail_the_way_ahead_full_strength() {
	let out = strokes(
		r#"
		local buf = S.New()
		local walk = path("walk", { { 100, 500 }, { 200, 500 }, { 300, 500 }, { 400, 500 }, { 500, 500 }, { 600, 500 }, { 700, 500 } })
		-- The player at x 450: the point ahead is the 5th (x 500).
		S.Map(buf, { walk }, view({ style = "line", from = true, fromIndex = 5, fromC = 0, fromX = 500, fromY = 450 }))
		emit(list(buf))"#,
	);
	let all = arr(&out);
	let behind: Vec<_> = all.iter().filter(|s| f(&s["x"]) < 450.0).collect();
	let ahead: Vec<_> = all.iter().filter(|s| f(&s["x"]) > 450.0).collect();
	assert!(ahead.iter().all(|s| f(&s["alpha"]) == 1.0) && !ahead.is_empty(), "ahead at full strength");
	assert!(near(ahead.iter().map(|s| f(&s["ax"]).min(f(&s["bx"]))).fold(f64::INFINITY, f64::min), 450.0), "ahead starts at the player");
	assert!((9..=12).contains(&behind.len()), "120 px behind in pieces of at most 12 px: {}", behind.len());
	assert!(behind.iter().all(|s| f(&s["len"]) <= 12.0 + 1e-6));
	let mut last = 1.0;
	for s in &behind {
		let a = f(&s["alpha"]);
		assert!(a < last && a <= 0.45 && a > 0.0, "fading out behind: {a} after {last}");
		last = a;
	}
	let reach = behind.iter().map(|s| f(&s["ax"]).min(f(&s["bx"]))).fold(f64::INFINITY, f64::min);
	assert!((330.0..=340.0).contains(&reach), "the tail ends about 120 px behind ({reach})");
}

// #3418: the arrow's straight fallback where no walk was found (#3409) must never read as a found walk. A walk with no
// walking path known is the line style's paler dashes in every style: the dots draw it as those dashes, not as dots,
// on the world map and the minimap; the sparkles give it no sparkles (Maps/RouteLines.lua draws it dashed over them).
#[test]
fn a_walk_with_no_walking_path_known_is_dashed_and_paler_in_every_style_3418() {
	let out = strokes(
		r#"
		local pts = { { 0, 500, 100 }, { 0, 500, 700 } }
		local guess = S.Path("walk", pts, false, nil, nil, true)
		local known = S.Path("walk", pts, false, nil, nil, false)
		local a, b, c, d = S.New(), S.New(), S.New(), S.New()
		S.Map(a, { guess }, view({ style = "line" }))
		S.Map(b, { known }, view({ style = "line" }))
		S.Map(c, { guess }, view())
		S.Map(d, { known }, view())
		local mv = { c = 0, x = 500, y = 400, radius = 400, facing = 0, width = 200, height = 200, scale = 1, colors = COLORS }
		local e, g = S.New(), S.New()
		S.Minimap(e, { guess }, mv)
		S.Minimap(g, { known }, mv)
		emit({ guess = list(a), known = list(b), dotsGuess = list(c), dots = list(d), mmGuess = list(e), mmDots = list(g), flag = guess.guess })"#,
	);
	assert_eq!(out["flag"], true);
	let guess = arr(&out["guess"]);
	assert!(guess.len() > 20, "dashed: {} dashes", guess.len());
	let dashed = |l: &Vec<Value>| l.iter().all(|s| near(f(&s["alpha"]), 0.55) && truthy(&s["soft"]) && !truthy(&s["dot"]) && f(&s["len"]) <= 2.0 * DASH + 1e-6);
	assert!(dashed(guess), "paler dashes as thick as the line");
	assert_eq!(arr(&out["known"]).iter().filter(|s| truthy(&s["soft"])).count(), 1, "a known path: one line");
	assert_eq!(out["dotsGuess"], out["guess"], "the dots style draws it as the same dashes");
	assert!(arr(&out["dots"]).iter().all(|s| truthy(&s["dot"])), "a known path in the dots style: dots");
	let mm = arr(&out["mmGuess"]);
	assert!(!mm.is_empty() && dashed(mm), "the minimap too: {mm:?}");
	assert!(arr(&out["mmDots"]).iter().all(|s| truthy(&s["dot"])), "a known path on the minimap: dots");
}

#[test]
fn the_sparkles_leave_out_a_walk_with_no_walking_path_known_3418() {
	let out = emitted(&RunAddon {
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Maps/RouteStrokes.lua", "Maps/RouteSparkle.lua"])],
		script: r#"
		local S, K = Polestar.RouteStrokes, Polestar.RouteSparkle
		local pts = { { 0, 500, 100 }, { 0, 500, 700 } }
		local runs = K.Paths({ S.Path("walk", pts, false, nil, nil, true), S.Path("walk", { { 0, 600, 100 }, { 0, 600, 700 } }, false) }, true)
		emit({ n = #runs, x = runs[1] and runs[1].xs[1] })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out, json!({ "n": 1, "x": 600 }), "only the found walk sparkles");
}

#[test]
fn minimap_nothing_is_drawn_over_the_player_s_arrow_its_dots_round_in_every_style() {
	let out = strokes(
		r#"
		local v = { c = 0, x = 0, y = 0, radius = 100, facing = 0, width = 200, height = 200, scale = 1, colors = COLORS }
		-- A walk from 200 yd west to 200 yd east, through the player.
		local walk = S.Path("walk", { { 0, 0, 200 }, { 0, 0, -200 } })
		local r = {}
		for _, style in ipairs({ "line", "dots" }) do
			local buf = S.New()
			v.style = style == "line" and "line" or nil
			S.Minimap(buf, { walk }, v)
			r[style] = list(buf)
		end
		emit(r)"#,
	);
	for style in ["line", "dots"] {
		let all = arr(&out[style]);
		assert!(!all.is_empty());
		for s in all {
			// The nearest any stroke comes to the centre (100, 100): its ends and its centre lie on the row.
			// A disc (a dot, a cap) by its drawn edge: its quad is DOT_ART times as wide as the disc.
			let nearest = if truthy(&s["dot"]) {
				(f(&s["x"]) - 100.0).abs() - f(&s["width"]) / DOT_ART / 2.0
			} else {
				[f(&s["ax"]), f(&s["bx"]), f(&s["x"])].iter().map(|x| (x - 100.0).abs()).fold(f64::INFINITY, f64::min)
			};
			assert!(nearest >= PLAYER_GAP - 1e-6, "{style}: a stroke {nearest} px from the player");
		}
		assert!(all.iter().any(|s| f(&s["x"]) < 100.0) && all.iter().any(|s| f(&s["x"]) > 100.0), "{style}: both sides drawn");
	}
	let dots = arr(&out["dots"]);
	assert!(dots.iter().all(|s| near(f(&s["len"]), f(&s["width"]))), "a minimap dot is round, as in 0.3.5");
}

#[test]
fn line_style_redrawing_allocates_nothing_and_stays_inside_the_bound() {
	let out = strokes(
		r#"
		local buf = S.New()
		local pts = {}
		for i = 0, 40 do pts[#pts + 1] = { 100 + i * 20, 500 + (i % 2) * 30 } end
		local paths = { path("walk", pts), path("flight", { { 900, 530 }, { 900, 100 } }, true) }
		local v = view({ style = "line", chevrons = true, chevronColor = { 0, 0, 0 }, from = true, fromIndex = 10, fromC = 0, fromX = 500, fromY = 290 })
		-- The minimap too, around the player on the walk, turned.
		local mmBuf = S.New(600)
		local mv = { c = 0, x = 500, y = 290, radius = 150, facing = 0.7, width = 140, height = 140, scale = 1, colors = COLORS, style = "line",
			from = true, fromIndex = 10, fromC = 0, fromX = 500, fromY = 290 }
		for _ = 1, 50 do S.Map(buf, paths, v); S.Minimap(mmBuf, paths, mv) end
		local function grown(n)
			collectgarbage("collect"); collectgarbage("stop")
			local before = collectgarbage("count")
			for _ = 1, n do S.Map(buf, paths, v); S.Minimap(mmBuf, paths, mv) end
			local kb = collectgarbage("count") - before
			collectgarbage("restart")
			return kb
		end
		local base = grown(10)
		local small = S.New(30)
		S.Map(small, paths, view({ style = "line", scale = 8 }))
		emit({ grown = grown(3000) - base, n = buf.n, mm = mmBuf.n, small = small.n })"#,
	);
	assert!(f(&out["n"]) > 20.0 && f(&out["mm"]) > 3.0, "drawn: {} world, {} minimap", out["n"], out["mm"]);
	assert!(f(&out["grown"]) < 1.0, "2990 more redraws allocated {} KB", out["grown"]);
	assert_eq!(out["small"], 30);
}

// The painters with a route whose walk has a known path (the stub's own walks are straight, no path known).
const LINE_GEOM: &str = r#"
local geom = { legs = {
	{ kind = "walk", pts = { { 0, 0, 0 }, { 0, 50, -100 }, { 0, 0, -200 }, { 0, 60, -300 } }, current = true },
	{ kind = "flight", pts = { { 0, 60, -300 }, { 0, 60, -700 } } },
} }
N.GetRouteGeometry = function() return geom end
"#;

fn painted_line(script: &str) -> Value {
	// The prelude's dots and reduced motion, put back to the defaults.
	painted(&format!("Polestar.Set(\"nav.lineStyle\", nil)\nPolestar.Set(\"ui.reduceMotion\", nil)\n{LINE_GEOM}\n{script}"))
}

#[test]
fn a_new_account_draws_the_line_switching_to_dots_sparkles_and_back_reuses_the_pools_reduced_motion_turns_sparkles_to_dots() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 400
		nav.place(0, 0)
		target(60, -700)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		nav.showWorldMap(9000)
		stub.advance(1)
		local pin = worldPin()
		local function look()
			local s = R.GetStrokes("world")
			local soft, arms = 0, 0
			for i = 1, s.n do
				if s.soft[i] then soft = soft + 1 end
				if s.under[i] == 0 and not s.dot[i] then arms = arms + 1 end
			end
			return { style = R.Style(), n = s.n, shown = shown(pin), pool = #pin.lines, soft = soft, arms = arms, mm = R.GetStrokes("minimap").n }
		end
		local r = { default = Polestar.Get("nav.lineStyle"), line = look() }
		Polestar.Set("nav.lineStyle", "dots"); stub.advance(1); r.dots = look()
		Polestar.Set("nav.lineStyle", "sparkle"); stub.advance(1); r.sparkle = look(); r.sparkles = R.GetSparkles("world")
		Polestar.Set("ui.reduceMotion", true); stub.advance(1); r.still = look()
		Polestar.Set("ui.reduceMotion", nil)
		Polestar.Set("nav.lineStyle", "line"); stub.advance(1); r.back = look()
		emit(r)"#,
	);
	assert_eq!(out["default"], "line", "a new account starts on the line");
	let line = &out["line"];
	assert_eq!(line["style"], "line");
	assert!(f(&line["soft"]) >= 3.0 && line["shown"] == line["n"], "the walk's pieces over their soft shadow, all shown: {line}");
	assert!(f(&line["mm"]) > 0.0);
	assert_eq!(line["arms"], 0, "no chevrons on the painted line (they read as notches)");
	let dots = &out["dots"];
	assert!(dots["style"] == "dots" && f(&dots["soft"]) == 0.0 && f(&dots["n"]) > 0.0, "the dots: no soft line");
	assert!(f(&dots["pool"]) >= f(&line["pool"]), "the pool only grows to the largest drawing");
	assert!(f(&out["sparkles"]) > 0.0 && out["sparkle"]["shown"] == 0, "sparkles: no lines shown");
	assert_eq!(out["still"]["style"], "dots", "reduced motion: the dots stand in for the sparkles");
	assert!(f(&out["still"]["n"]) == f(&dots["n"]));
	let back = &out["back"];
	assert!(back["n"] == line["n"] && back["shown"] == line["n"] && back["pool"] == dots["pool"], "back to the line on the same pool: {back}");
}

#[test]
fn switching_styles_and_thickness_changes_only_pixels_the_route_the_arrow_and_the_target_stay_as_they_were() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 400
		nav.place(0, 0)
		target(60, -700)
		nav.showWorldMap(9000)
		stub.advance(3) -- the arrow settles on its heading
		local A = N.arrow
		local function dump(v, seen)
			if type(v) ~= "table" then return tostring(v) end
			local keys = {}
			for k in pairs(v) do keys[#keys + 1] = k end
			table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
			local out = {}
			for _, k in ipairs(keys) do out[#out + 1] = tostring(k) .. "=" .. dump(v[k]) end
			return "{" .. table.concat(out, ",") .. "}"
		end
		local function state()
			local legs, ci = N.GetRoute()
			return dump({ target = { N.GetTarget() }, world = { N.GetTargetWorld() }, distance = N.GetDistance(), legs = legs, ci = ci,
				geometry = N.GetRouteGeometry(), frame = A.GetFrame(), mode = A.GetMode(), rotation = A.body:GetRotation() })
		end
		local before = state()
		local r = {}
		for _, step in ipairs({ { "nav.lineStyle", "dots" }, { "nav.lineStyle", "sparkle" }, { "ui.reduceMotion", true },
			{ "nav.lineStyle", "line" }, { "nav.lineWidth", 7 }, { "nav.dotColor", "cyan" }, { "nav.routeLines", false }, { "nav.routeLines", true } }) do
			Polestar.Set(step[1], step[2])
			stub.advance(0.5)
			r[#r + 1] = state() == before
		end
		emit({ same = r, drew = R.GetStrokes("world").n })"#,
	);
	assert_eq!(out["same"], json!([true, true, true, true, true, true, true, true]), "every switch left the route, target and arrow as they were");
	assert!(f(&out["drew"]) > 0.0);
}

#[test]
fn a_new_goal_s_route_draws_in_from_the_player_over_a_moment_not_for_the_same_goal_again_nor_with_reduced_motion() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 400
		nav.place(0, 0)
		nav.showWorldMap(9000)
		target(60, -700)
		stub.advance(0.05)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		local pin = worldPin()
		local r = {}
		stub.advance(0.25)
		r.early = { shown(pin), R.GetStrokes("world").n }
		stub.advance(1)
		r.done = { shown(pin), R.GetStrokes("world").n }
		-- The same goal drawn again (a setting, a re-plan): whole at once.
		Polestar.Set("nav.lineWidth", 6)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		r.again = { shown(pin), R.GetStrokes("world").n }
		-- A new goal under reduced motion: whole at once.
		Polestar.Set("ui.reduceMotion", true)
		geom.legs[1].pts[4] = { 0, 80, -320 }
		geom.legs[2].pts[1] = { 0, 80, -320 }
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(0.05)
		r.still = { shown(pin), R.GetStrokes("world").n }
		emit(r)"#,
	);
	let pair = |k: &str| (f(&out[k][0]), f(&out[k][1]));
	let (early, n) = pair("early");
	assert!(early > 0.0 && early < n, "part way in: {early} of {n}");
	let (done, n) = pair("done");
	assert_eq!(done, n, "whole after the draw-in");
	let (again, n) = pair("again");
	assert_eq!(again, n, "no draw-in for the same goal");
	let (still, n) = pair("still");
	assert_eq!(still, n, "none under reduced motion");
}

// The walk's own colour (Dot colour) and the flight's stay apart, so a walk and a flight never read as one line.
#[test]
fn the_route_colour_tints_the_walk_alone_a_flight_keeps_its_own_colour() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 400
		nav.place(0, 0)
		target(60, -700)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		nav.showWorldMap(9000)
		Polestar.Set("nav.dotColor", "magenta")
		stub.advance(1)
		local s = R.GetStrokes("world")
		local walk, flight = {}, {}
		for i = 1, s.n do
			local c = s.color[i]
			if s.soft[i] then walk[#walk + 1] = { c[1], c[2], c[3] } elseif not s.dot[i] and s.width[i] < 2.5 and s.under[i] > 0 then flight[#flight + 1] = { c[1], c[2], c[3] } end
		end
		emit({ walk = walk[1], flight = flight[1], magenta = R.DOT_COLORS.magenta })"#,
	);
	assert_eq!(out["walk"], out["magenta"]);
	assert!(!out["flight"].is_null());
	assert_ne!(out["flight"], out["magenta"], "the flight keeps the route's flight colour");
	assert_ne!(out["flight"], out["walk"]);
}

// Every account Polestar knew before the line keeps the dots it had (or the style it picked); a new one starts on
// the line, and the dots are written once only.
#[test]
fn an_account_from_before_the_line_keeps_its_dots_a_style_it_chose_stays_a_new_account_starts_on_the_line() {
	let run = |saved: Option<&str>| {
		emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			addons: vec![lines()],
			saved: saved.map(|s| ("Polestar".to_string(), s.to_string())).into_iter().collect(),
			login: true,
			script: r#"emit({ style = Polestar.Get("nav.lineStyle"), kept = Polestar.DB().lineStyleKept, drawn = Polestar.RouteLines.Style() })"#.into(),
			..Default::default()
		})
		.remove(0)
	};
	assert_eq!(run(None), json!({ "style": "line", "kept": true, "drawn": "line" }), "a new account");
	assert_eq!(run(Some("PolestarDB = { schema = 1, settings = {} }")), json!({ "style": "dots", "kept": true, "drawn": "dots" }), "an account from before");
	assert_eq!(run(Some(r#"PolestarDB = { schema = 1, settings = { nav = { lineStyle = "sparkle" } } }"#)), json!({ "style": "sparkle", "kept": true, "drawn": "sparkle" }), "a style it chose");
	assert_eq!(run(Some("PolestarDB = { schema = 1, settings = {}, lineStyleKept = true }")), json!({ "style": "line", "kept": true, "drawn": "line" }), "the line picked after the change stays");
}

// 0.3.5's strokes (v0.3.5 Maps/RouteStrokes.lua, run on the scenario below and recorded): the dots style draws
// the same on the world map today. (The minimap's dots are 0.3.4's trail: the trail tests below.) Each: x1, y1, x2,
// y2, width, under, dot.
const DOTS_035_WORLD: &str = "[[197.850007,-297.840021,202.149993,-302.159979,6.095238,9.142857,true],[204.199206,-304.218710,208.499192,-308.538668,6.095238,9.142857,true],[210.539953,-310.605694,214.778824,-314.985637,6.095238,9.142857,true],[216.798911,-317.072953,221.037782,-321.452896,6.095238,9.142857,true],[222.954247,-323.637640,227.064918,-328.138119,6.095238,9.142857,true],[229.010856,-330.294271,232.913850,-334.975998,6.095238,9.142857,true],[234.773871,-337.207133,238.676865,-341.888859,6.095238,9.142857,true],[240.267189,-344.330621,243.863715,-349.251690,6.095238,9.142857,true],[245.437869,-351.690222,248.603531,-356.898918,6.095238,9.142857,true],[250.181398,-359.344095,252.764322,-364.865004,6.095238,9.142857,true],[254.336241,-367.363270,256.167310,-373.176970,6.095238,9.142857,true],[257.039928,-375.947562,258.870997,-381.761263,6.095238,9.142857,true],[259.036435,-384.696422,259.960296,-390.721238,6.095238,9.142857,true],[259.804192,-393.634145,259.727872,-399.728905,6.095238,9.142857,true],[259.262843,-402.592872,258.194449,-408.593744,6.095238,9.142857,true],[257.470551,-411.398393,255.515603,-417.171616,6.095238,9.142857,true],[254.593644,-419.926915,251.912430,-425.400763,6.095238,9.142857,true],[250.837707,-428.122413,247.598158,-433.285479,6.095238,9.142857,true],[246.054310,-435.746002,242.814761,-440.909068,6.095238,9.142857,true],[241.003106,-443.185908,237.353208,-448.067523,6.095238,9.142857,true],[235.590394,-450.375279,231.650395,-455.025907,6.095238,9.142857,true],[229.772740,-457.242222,225.832741,-461.892849,6.095238,9.142857,true],[223.783092,-463.957036,219.648436,-468.435490,6.095238,9.142857,true],[217.663068,-470.555582,213.410931,-474.922647,6.095238,9.142857,true],[211.384522,-477.003827,207.132386,-481.370893,6.095238,9.142857,true],[205.065118,-483.411812,200.761292,-487.727946,6.095238,9.142857,true],[198.709799,-489.784404,194.415024,-494.109544,6.095238,9.142857,true],[192.368295,-496.170744,188.073520,-500.495884,6.095238,9.142857,true],[186.068576,-502.597907,181.844477,-506.992098,6.095238,9.142857,true],[179.802483,-509.059235,175.717583,-513.583118,6.095238,9.142857,true],[173.770873,-515.739032,169.685974,-520.262916,6.095238,9.142857,true],[167.857499,-522.520562,163.993733,-527.234715,6.095238,9.142857,true],[162.116821,-529.454072,158.576477,-534.415714,6.095238,9.142857,true],[156.889282,-536.780247,153.348938,-541.741889,6.095238,9.142857,true],[152.035852,-544.349149,148.947531,-549.604071,6.095238,9.142857,true],[147.719522,-552.233809,145.238773,-557.801377,6.095238,9.142857,true],[144.120009,-560.477926,142.416433,-566.330255,6.095238,9.142857,true],[141.465149,-569.090185,140.688008,-575.135678,6.095238,9.142857,true],[139.987656,-578.001822,140.216424,-584.092766,6.095238,9.142857,true],[139.841205,-587.053247,141.051655,-593.027084,6.095238,9.142857,true],[141.628510,-595.873992,142.838960,-601.847829,6.095238,9.142857,true],[144.095334,-604.503997,146.170441,-610.235128,6.095238,9.142857,true],[147.521954,-612.808733,150.297607,-618.235305,6.095238,9.142857,true],[151.701273,-620.774718,155.011349,-625.892855,6.095238,9.142857,true],[156.461547,-628.421530,160.162103,-633.264857,6.095238,9.142857,true],[161.925649,-635.573005,165.626205,-640.416331,6.095238,9.142857,true],[167.544050,-642.599343,171.518905,-647.220215,6.095238,9.142857,true],[173.390414,-649.442733,177.547322,-653.900541,6.095238,9.142857,true],[179.528348,-656.024965,183.685255,-660.482772,6.095238,9.142857,true],[185.728872,-662.547394,189.992796,-666.902950,6.095238,9.142857,true],[192.014886,-668.988469,196.321187,-673.302133,6.095238,9.142857,true],[198.373408,-675.357864,202.679709,-679.671528,6.095238,9.142857,true],[204.724675,-681.734472,209.012855,-686.066151,6.095238,9.142857,true],[211.091137,-688.096745,215.298925,-692.506557,6.095238,9.142857,true],[217.304199,-694.608109,221.511987,-699.017921,6.095238,9.142857,true],[200.000000,-700.000000,600.000000,-900.000000,2.000000,4.000000,false]]";

#[test]
fn the_dots_style_draws_as_0_3_5_did_on_the_world_map() {
	let out = strokes(
		r#"
		local COLORS2 = { walk = WALK, flight = FLY }
		local pts = {}
		for i = 0, 40 do pts[#pts + 1] = { 0, i * 10, math.sin(i / 6) * 30 } end
		local walk = S.Path("walk", pts)
		local px = 100
		local wy = math.sin(px / 60) * 30
		local mm = S.New(600)
		S.Minimap(mm, { walk }, { c = 0, x = px, y = wy, radius = 150, facing = 0.3, width = 140, height = 140, scale = 1, colors = COLORS2,
			from = true, fromIndex = 12, fromC = 0, fromX = px, fromY = wy })
		local w = S.New()
		local mpts = {}
		for i = 0, 40 do mpts[#mpts + 1] = { 0, 300 + i * 10, 200 + math.sin(i / 6) * 60 } end
		S.Map(w, { S.Path("walk", mpts), S.Path("flight", { { 0, 700, 200 }, { 0, 900, 600 } }, true) },
			{ c = 0, left = 0, top = 0, kx = 1 / 1000, ky = 1 / 1000, width = 1000, height = 1000, scale = 1, colors = COLORS2, marks = { 0.2, 0.7, 6 }, markCount = 1 })
		local function dump(b)
			local t = {}
			for i = 1, b.n do t[i] = { b.x1[i], b.y1[i], b.x2[i], b.y2[i], b.width[i], b.under[i], b.dot[i] } end
			return t
		end
		emit({ mm = dump(mm), world = dump(w) })"#,
	);
	let same = |a: &Value, b: &Value| (0..6).all(|k| (f(&a[k]) - f(&b[k])).abs() < 1e-5) && a[6] == b[6];
	let world_old: Value = serde_json::from_str(DOTS_035_WORLD).unwrap();
	let world = arr(&out["world"]);
	assert_eq!(world.len(), arr(&world_old).len(), "the world map: as many strokes as 0.3.5");
	assert!(world.iter().zip(arr(&world_old)).all(|(a, b)| same(a, b)), "the world map: 0.3.5's strokes");
}

// Fitz in game (0.3.6 build): with the arrow holding a point in sight far ahead while the player walks on the path
// (Nav/Follow.lua since 0.3.6 holds it until the player is within 10 yd), every style started at that far point:
// sparkles appeared only far off at the minimap's edge. On the path the route starts at the player.
#[test]
fn on_the_path_every_style_s_first_minimap_mark_sits_by_the_player_s_arrow_even_with_the_arrow_aiming_far_ahead() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("ui.reduceMotion", true) -- no draw-in
		nav.viewRadius = 400
		local m, x, y = nav.mapPoint(60, -700)
		N.SetTarget(m, x, y, "T")
		-- A long straight walk south-west of the player's start, the player on it.
		geom.legs = { { kind = "walk", pts = { { 0, 0, 0 }, { 0, 0, -200 }, { 0, -100, -300 }, { 0, -300, -320 } }, current = true } }
		nav.place(0, -100)
		-- The arrow holds the walk's far end in sight.
		local W = N.walk
		W.SightAim = function() return 0, -300, -320 end
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(0.5)
		local r = {}
		local cx, cy = Minimap:GetWidth() / 2, -Minimap:GetHeight() / 2
		for _, style in ipairs({ "line", "dots", "sparkle" }) do
			Polestar.Set("ui.reduceMotion", style ~= "sparkle" or nil)
			Polestar.Set("nav.lineStyle", style)
			stub.advance(0.5)
			local best = math.huge
			if style == "sparkle" then
				local mm = R.GetMinimapFrame()
				for _, s in ipairs(mm.stars) do
					if s:IsShown() then
						local _, _, _, sx, sy = s:GetPoint(1)
						best = math.min(best, math.sqrt((sx - cx) ^ 2 + (sy - cy) ^ 2))
					end
				end
			else
				local s = R.GetStrokes("minimap")
				for i = 1, s.n do
					for _, p in ipairs({ { s.x1[i], s.y1[i] }, { s.x2[i], s.y2[i] } }) do
						best = math.min(best, math.sqrt((p[1] - cx) ^ 2 + (p[2] - cy) ^ 2))
					end
				end
			end
			r[style] = best
		end
		emit(r)"#,
	);
	for style in ["line", "dots", "sparkle"] {
		assert!(f(&out[style]) < 25.0, "{style}: the first mark {} px from the arrow", out[style]);
	}
}

// The arrow replay (0.3.8): more than LIVE_REACH (60 yd) off the walk with nothing in sight, the line kept the start
// it last had in reach, so it began away from the player while the arrow pointed back to the walk (12.5% of the
// moving time on a stray-heavy sample). Now it starts at the player and runs to where the arrow points
// (Walk.LastAim): the player 80 yd east of a walk running south, the arrow aiming at the walk 10 yd past their place.
// Within 60 yd nothing changes (the tests above).
#[test]
fn far_off_the_walk_with_nothing_in_sight_the_minimap_line_starts_at_the_player_toward_the_arrows_aim() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("ui.reduceMotion", true) -- no draw-in
		nav.viewRadius = 150
		local m, x, y = nav.mapPoint(0, -400)
		N.SetTarget(m, x, y, "T")
		geom.legs = { { kind = "walk", pts = { { 0, 0, 0 }, { 0, 0, -200 }, { 0, 0, -400 } }, current = true } }
		local W = N.walk
		W.SightAim = function() return nil end
		W.LastAim = function() return 0, 0, -160 end
		nav.place(80, -150)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(0.5)
		local r = {}
		local cx, cy = Minimap:GetWidth() / 2, -Minimap:GetHeight() / 2
		for _, style in ipairs({ "line", "dots" }) do
			Polestar.Set("nav.lineStyle", style)
			stub.advance(0.5)
			local s, best = R.GetStrokes("minimap"), math.huge
			for i = 1, s.n do
				for _, p in ipairs({ { s.x1[i], s.y1[i] }, { s.x2[i], s.y2[i] } }) do
					best = math.min(best, math.sqrt((p[1] - cx) ^ 2 + (p[2] - cy) ^ 2))
				end
			end
			r[style] = best
		end
		r.walkPx = 80 / 150 * Minimap:GetWidth() / 2
		emit(r)"#,
	);
	assert!(f(&out["walkPx"]) > 30.0, "the walk lies {} px from the arrow", out["walkPx"]);
	for style in ["line", "dots"] {
		assert!(f(&out[style]) < 12.0, "{style}: the first mark {} px from the arrow, the walk {} px off", out[style], out["walkPx"]);
	}
}

// The minimap dots move with the player as 0.3.5's did: every step along the walk lays them out again from the
// player (the minimap's 10 Hz driver), and standing still they stay.
#[test]
fn the_minimap_dots_are_laid_out_again_from_the_player_at_every_step_along_the_walk() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(60, -300)
		stub.advance(0.5)
		local s = R.GetStrokes("minimap")
		local function at() return string.format("%.3f,%.3f", s.x1[1] or 0, s.y1[1] or 0) end
		local r = { n = s.n, a = at() }
		stub.advance(0.3)
		r.still = at()
		local moved = {}
		for i = 1, 3 do
			nav.place(i * 10, -i * 20)
			stub.advance(0.15)
			moved[i] = at()
		end
		r.moved = moved
		emit(r)"#,
	);
	assert!(f(&out["n"]) > 3.0);
	assert_eq!(out["still"], out["a"], "standing still: the same dots");
	let moved = arr(&out["moved"]);
	assert!(moved[0] != out["a"] && moved[1] != moved[0] && moved[2] != moved[1], "each step redraws them: {moved:?}");
}

// Fitz tuned each style on the 0.3.6 build: the minimap's size is each style's own (the line 50 %, the dots 80 %,
// the sparkles 150 %, all at full opacity), drawn as the installed build drew them at those values; the window's
// slider shows and sets the chosen style's size, right-click its default.
#[test]
fn each_style_keeps_its_own_minimap_size_the_line_half_the_dots_80_percent_the_sparkles_150_at_full_opacity() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 300
		nav.place(0, 0)
		target(60, -700)
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(1)
		local function look()
			local s = R.GetStrokes("minimap")
			for i = 1, s.n do
				if s.soft[i] or s.dot[i] then return { width = s.width[i], alpha = R.GetMinimapFrame().lines[i]:GetAlpha() } end
			end
			return false
		end
		local r = { defaults = { Polestar.Get("nav.minimapLineSize"), Polestar.Get("nav.minimapDotsSize"), Polestar.Get("nav.minimapSparkleSize"),
			Polestar.Get("nav.minimapRouteAlpha"), Polestar.Get("nav.lineWidth") } }
		r.line = look()
		Polestar.Set("nav.lineStyle", "dots")
		stub.advance(0.5)
		r.dots = look()
		Polestar.Set("nav.lineStyle", "sparkle")
		stub.advance(0.5)
		r.sparkle = R.MinimapSize()
		Polestar.Set("nav.minimapSparkleSize", 1)
		stub.advance(0.5)
		r.sparkleAt1 = R.MinimapSize()
		r.others = { Polestar.Get("nav.minimapLineSize"), Polestar.Get("nav.minimapDotsSize") }
		emit(r)"#,
	);
	assert_eq!(out["defaults"], json!([0.5, 0.8, 1.5, 1, 4]));
	// The installed build's look at those values: the 4 px line laid out at half the frame's scale, the 4 px dots at
	// 80 %, all at full opacity.
	assert!(near(f(&out["line"]["width"]), 4.0 * 0.5), "the line at 50 %: {}", out["line"]["width"]);
	assert_eq!(out["line"]["alpha"], 1);
	assert!(near(f(&out["dots"]["width"]), DOT * DOT_ART * 0.8), "the dots at 80 %: {}", out["dots"]["width"]);
	assert_eq!(out["dots"]["alpha"], 1);
	assert_eq!(out["sparkle"], 1.5, "the sparkles at 150 %");
	assert_eq!(out["sparkleAt1"], 1);
	assert_eq!(out["others"], json!([0.5, 0.8]), "each style's size its own");
}

// A size saved before the sizes were per style is kept, as every style's own; with none saved the defaults apply.
#[test]
fn a_minimap_size_saved_before_becomes_every_style_s_own_with_none_the_defaults() {
	let run = |saved: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_nav.lua"],
			addons: vec![lines()],
			saved: vec![("Polestar".to_string(), saved.to_string())],
			login: true,
			script: r#"emit({ Polestar.Get("nav.minimapLineSize"), Polestar.Get("nav.minimapDotsSize"), Polestar.Get("nav.minimapSparkleSize"),
				PolestarDB.settings.nav.minimapRouteSize == nil })"#
				.into(),
			..Default::default()
		})
		.remove(0)
	};
	assert_eq!(run("PolestarDB = { schema = 1, settings = { nav = { minimapRouteSize = 1.2 } } }"), json!([1.2, 1.2, 1.2, true]));
	assert_eq!(run("PolestarDB = { schema = 1, settings = { nav = { minimapRouteSize = 1.2, minimapDotsSize = 0.6 } } }"), json!([1.2, 0.6, 1.2, true]));
	assert_eq!(run("PolestarDB = { schema = 1, settings = { nav = {} } }"), json!([0.5, 0.8, 1.5, true]));
}

// Fitz in game (0.3.6): the minimap dots should flow toward the goal as they used to, at the size the installed
// 0.3.6 build draws them (4 px with a 1 px rim, 9 px apart, in screen pixels, so the same at every zoom), starting
// just past the gap at the player's arrow. Counted back from the walk's end, moved on by the phase.
#[test]
fn minimap_dots_keep_their_size_and_spacing_at_every_zoom_and_flow_toward_the_goal() {
	let out = strokes(
		r#"
		-- A straight walk 600 yd east from the player, at a UI scale of 1.5.
		local walk = S.Path("walk", { { 0, 0, 0 }, { 0, 0, -600 } })
		local function draw(radius, phase)
			local b = S.New(600)
			S.Minimap(b, { walk }, { c = 0, x = 0, y = 0, radius = radius, facing = 0, width = 140, height = 140, scale = 1.5, colors = COLORS,
				phase = phase, from = true, fromIndex = 2, fromC = 0, fromX = 0, fromY = 0 })
			return list(b)
		end
		-- The minimap's zoom levels 0-5 outdoors (yards across its radius).
		local r = { zooms = {} }
		for i, radius in ipairs({ 233, 200, 166, 133, 100, 66 }) do r.zooms[i] = draw(radius, 0) end
		r.later = draw(166, 0.25)
		emit(r)"#,
	);
	let px = 1.0 / 1.5; // units per screen pixel
	for (z, dots) in arr(&out["zooms"]).iter().enumerate() {
		let dots = arr(dots);
		assert!(dots.len() >= 3, "zoom {z}: {} dots", dots.len());
		for d in dots {
			assert!(truthy(&d["dot"]) && near(f(&d["width"]), DOT * DOT_ART * px) && near(f(&d["len"]), DOT * DOT_ART * px), "zoom {z}: 4 px: {d}");
			assert!(near(f(&d["under"]), (DOT + 2.0 * RIM) * DOT_ART * px) && f(&d["alpha"]) == 1.0, "zoom {z}: its rim, full strength: {d}");
		}
		for w in dots.windows(2) {
			assert!(near(f(&w[1]["x"]) - f(&w[0]["x"]), SPACING * px), "zoom {z}: 9 px apart: {} then {}", w[0]["x"], w[1]["x"]);
		}
		let first = (f(&dots[0]["x"]) - 70.0) / px;
		let reach = PLAYER_GAP + STOP_GAP + DOT / 2.0 + RIM;
		assert!(first >= reach - 1e-6 && first <= reach + SPACING + 1e-6, "zoom {z}: the first dot just past the arrow's gap ({first} px)");
	}
	// A quarter of a spacing later every dot sits a quarter of 9 px further toward the goal.
	let a = arr(&out["zooms"][2]);
	let b = arr(&out["later"]);
	let shift = ((f(&b[0]["x"]) - f(&a[0]["x"])) / px).rem_euclid(SPACING);
	assert!(near(shift, SPACING / 4.0), "the flow: {shift} px");
}

// The painter moves the crawl with time (at the sparkles' pace) while the dots style shows; under reduced motion
// the dots hold still.
#[test]
fn the_minimap_dots_crawl_over_time_and_hold_still_under_reduced_motion() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("ui.reduceMotion", nil)
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(1)
		local s = R.GetStrokes("minimap")
		local function at() return string.format("%.3f", s.x1[1] or -1) end
		local r = { a = at() }
		stub.advance(0.2)
		r.b = at()
		stub.advance(0.2)
		r.c = at()
		Polestar.Set("ui.reduceMotion", true)
		stub.advance(0.2)
		r.still1 = at()
		stub.advance(0.5)
		r.still2 = at()
		emit(r)"#,
	);
	assert!(out["a"] != out["b"] && out["b"] != out["c"], "they move with time: {out}");
	assert_eq!(out["still1"], out["still2"], "still under reduced motion");
}

// Fitz in game (0.3.6, the Gold Road): walking a road beside the baked path, the arrow aims at a point far ahead and
// the sparkles started there, past the minimap's edge: none showed by the arrow. Every style shows marks by the
// arrow at every step of a walk on and beside the path.
#[test]
fn walking_on_and_beside_the_path_every_style_always_shows_marks_by_the_arrow() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("ui.reduceMotion", true) -- no draw-in
		nav.viewRadius = 150
		local m, x, y = nav.mapPoint(0, -900)
		N.SetTarget(m, x, y, "T")
		-- A long walk west along wy, the target at its end.
		geom.legs = { { kind = "walk", pts = { { 0, 0, 0 }, { 0, 0, -300 }, { 0, 10, -600 }, { 0, 0, -900 } }, current = true } }
		local W = N.walk
		W.SightAim = function() return 0, 0, -900 end -- the arrow aims at the far end
		local cx, cy = Minimap:GetWidth() / 2, -Minimap:GetHeight() / 2
		local function marks(style)
			local n = 0
			if style == "sparkle" then
				for _, s in ipairs(R.GetMinimapFrame().stars or {}) do
					if s:IsShown() then
						local _, _, _, sx, sy = s:GetPoint(1)
						if math.sqrt((sx - cx) ^ 2 + (sy - cy) ^ 2) <= 40 then n = n + 1 end
					end
				end
			else
				local s = R.GetStrokes("minimap")
				for i = 1, s.n do
					local mx, my = (s.x1[i] + s.x2[i]) / 2, (s.y1[i] + s.y2[i]) / 2
					if math.sqrt((mx - cx) ^ 2 + (my - cy) ^ 2) <= 40 then n = n + 1 end
				end
			end
			return n
		end
		local r = {}
		for _, style in ipairs({ "line", "dots", "sparkle" }) do
			Polestar.Set("ui.reduceMotion", style ~= "sparkle" or nil)
			Polestar.Set("nav.lineStyle", style)
			local least = math.huge
			-- On the path, then 25 and 45 yd beside it (a road), every 30 yd along.
			for _, off in ipairs({ 0, 25, 45 }) do
				for step = 1, 8 do
					nav.place(off, -60 - step * 30)
					Polestar.Fire("NAV_ROUTE_GEOMETRY")
					stub.advance(0.2)
					least = math.min(least, marks(style))
				end
			end
			r[style] = least
		end
		emit(r)"#,
	);
	for style in ["line", "dots", "sparkle"] {
		assert!(f(&out[style]) >= 1.0, "{style}: a frame with no mark within 40 px of the arrow");
	}
}

// The red stretch through a hostile town a walk goes round (nav.dangerLine, the geometry leg's `danger`): round dots
// with a cross at its middle in every style, in its own colour, never a dash (a guessed walk's), named on the world
// map, and only on a walk that has one.
#[test]
fn a_danger_stretch_is_red_dots_with_a_cross_never_a_dash() {
	let out = strokes(
		r#"
		local RED = { 1, 0, 0 }
		local out = {}
		for _, style in ipairs({ "line", "dots" }) do
			local buf = S.New()
			S.Map(buf, { path("danger", { { 100, 500 }, { 900, 500 } }) }, view({ style = style ~= "dots" and style or nil, colors = { danger = RED } }))
			local r = { n = buf.n, dots = 0, red = 0, crossX = 0, crossStrokes = 0 }
			for i = 1, buf.n do
				if buf.dot[i] then r.dots = r.dots + 1 else
					r.crossStrokes = r.crossStrokes + 1
					r.crossX = r.crossX + (buf.x1[i] + buf.x2[i]) / 2
				end
				if buf.color[i] == RED then r.red = r.red + 1 end
			end
			if r.crossStrokes > 0 then r.crossX = r.crossX / r.crossStrokes end
			out[style] = r
		end
		emit(out)"#,
	);
	for style in ["line", "dots"] {
		let r = &out[style];
		assert!(f(&r["dots"]) > 10.0, "{style}: a run of round dots ({})", r["dots"]);
		assert_eq!(r["crossStrokes"], 2, "{style}: one cross, two strokes, besides the dots");
		assert_eq!(r["red"], r["n"], "{style}: every stroke in the danger colour");
		// The map's units are fractions of the width (1000 here): the cross sits at the middle of 100..900.
		assert!((f(&r["crossX"]) - 500.0).abs() < 1.0, "{style}: the cross at the middle of the stretch ({})", r["crossX"]);
	}
}

const DANGER_GEOMETRY: &str = r#"
local function geometry(danger)
	return { legs = { { kind = "walk", pts = { { 0, 0, 0 }, { 0, 0, -200 }, { 0, 0, -400 } }, current = true, danger = danger } } }
end
local function route(geom)
	N.GetRouteGeometry = function() return geom end
	Polestar.Fire("NAV_ROUTE_GEOMETRY")
	stub.advance(0.3)
end
local function kinds()
	local out = {}
	for _, p in ipairs(R.GetPaths()) do out[#out + 1] = p.kind end
	return table.concat(out, ",")
end
local function labels()
	local pin, out = R.GetWorldFrame(), {}
	for i = 1, pin and pin.labelsShown or 0 do
		if pin.labels[i]:IsShown() then out[#out + 1] = pin.labels[i]:GetText() end
	end
	return table.concat(out, "|")
end
local STRETCH = { { name = "Southshore", c = 0, x1 = 0, y1 = -150, x2 = 0, y2 = -250 } }
"#;

#[test]
fn danger_lines_are_off_by_default_the_walk_alone_is_drawn_whatever_its_geometry_carries() {
	let out = painted(&format!(
		"{DANGER_GEOMETRY}{}",
		r#"
		Polestar.Set("nav.travel", false)
		nav.place(0, 0)
		target(0, -400)
		nav.showWorldMap(9000)
		route(geometry(STRETCH))
		emit({ default = Polestar.Get("nav.dangerLine"), kinds = kinds(), labels = labels() })"#
	));
	assert_eq!(out["default"], false);
	assert_eq!(out["kinds"], "walk");
	assert_eq!(out["labels"], "");
}

#[test]
fn danger_lines_on_the_stretch_is_drawn_red_dashed_on_both_maps_and_named_on_the_world_map() {
	let out = painted(&format!(
		"{DANGER_GEOMETRY}{}",
		r#"
		Polestar.Set("nav.travel", false)
		nav.viewRadius = 400
		nav.place(0, 0)
		target(0, -400)
		nav.showWorldMap(9000)
		route(geometry(nil))
		local r = { plainWorld = R.GetStrokes("world").n, plainMinimap = R.GetStrokes("minimap").n }
		Polestar.Set("nav.dangerLine", true)
		route(geometry(STRETCH))
		r.kinds, r.labels = kinds(), labels()
		r.world, r.minimap = R.GetStrokes("world").n, R.GetStrokes("minimap").n
		Polestar.Set("nav.dangerLine", false)
		stub.advance(0.3)
		r.offKinds, r.offLabels = kinds(), labels()
		emit(r)"#
	));
	assert_eq!(out["kinds"], "walk,danger", "the stretch is drawn after the walk");
	assert_eq!(out["labels"], "Danger: Southshore");
	assert!(f(&out["world"]) > f(&out["plainWorld"]) + 3.0, "dashes on the world map: {} strokes over {}", out["world"], out["plainWorld"]);
	assert!(f(&out["minimap"]) > f(&out["plainMinimap"]), "and on the minimap: {} over {}", out["minimap"], out["plainMinimap"]);
	assert_eq!(out["offKinds"], "walk", "the option off again: the walk alone");
	assert_eq!(out["offLabels"], "");
}

#[test]
fn danger_lines_on_a_walk_with_no_detour_draws_no_stretch_and_no_label() {
	let out = painted(&format!(
		"{DANGER_GEOMETRY}{}",
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.dangerLine", true)
		nav.place(0, 0)
		target(0, -400)
		nav.showWorldMap(9000)
		route(geometry(nil))
		emit({ kinds = kinds(), labels = labels() })"#
	));
	assert_eq!(out["kinds"], "walk");
	assert_eq!(out["labels"], "");
}

// #6004: minimap addons resize, rescale and zoom the minimap out past Blizzard's standard range. The route line and
// pins must stay aligned with the terrain at every live zoom, size and scale, and start at the player even after
// straying past LIVE_REACH with no SightAim/LastAim.
#[test]
fn minimap_route_matches_resized_rescaled_and_extended_zoom_minimap_and_starts_at_player_6004() {
	let out = painted_line(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("ui.reduceMotion", true) -- no draw-in
		local m, x, y = nav.mapPoint(0, -600)
		N.SetTarget(m, x, y, "T")
		-- Walk running 200 yd east then 200 yd north from the origin.
		geom.legs = { { kind = "walk", pts = { { 0, 0, 0 }, { 0, 0, -200 }, { 0, 200, -200 } }, current = true } }
		local W = N.walk
		W.SightAim = function() return nil end
		W.LastAim = function() return nil end
		nav.place(0, 0)

		-- 1. Extended zoom without C_Minimap.GetViewRadius: negative zoom-out (outdoor and indoor) and fractional zoom.
		nav.viewRadius = nil
		nav.indoors = false
		stub.minimapZoom = -2
		Polestar.Fire("NAV_ROUTE_GEOMETRY")
		stub.advance(0.2)
		local r = {}
		r.outNeg2 = (Pins.MinimapView())
		stub.minimapZoom = 0.5
		stub.advance(0.2)
		r.outHalf = (Pins.MinimapView())
		nav.indoors = true
		stub.minimapZoom = -1
		stub.advance(0.2)
		r.inNeg1 = (Pins.MinimapView())

		-- 2. Live C_Minimap.GetViewRadius zoomed far out (600 yd) on a resized rectangular square-shaped minimap (280x200).
		nav.indoors = false
		nav.viewRadius = 600
		function GetMinimapShape() return "SQUARE" end
		Minimap:SetSize(280, 200)
		stub.advance(0.2)
		-- End of walk at (200 north, 200 east): isotropic half = min(280, 200)/2 = 100 -> +33.33 px east, +33.33 px north of centre (140, -100).
		local s = R.GetStrokes("minimap")
		local endX, endY = s.x2[s.n], s.y2[s.n]
		r.rectEnd = { endX - 140, endY - (-100) }
		-- Pin at the same spot through Pins.Project with the minimap's live half.
		local rad = Pins.MinimapView()
		local px, py = Pins.Project(200, -200, nil, rad, math.min(Minimap:GetWidth(), Minimap:GetHeight()) / 2, false, true, nil)
		r.rectPin = { px, py }

		-- 3. Rescaling Minimap while standing still must redraw RouteLines with the new effective scale.
		Minimap:SetSize(300, 300)
		Minimap:SetScale(1)
		stub.advance(0.2)
		local w1 = R.GetStrokes("minimap").width[1]
		Minimap:SetScale(2)
		stub.advance(0.2)
		local w2 = R.GetStrokes("minimap").width[1]
		r.scaleWidths = { w1, w2 }

		-- 4. Straying past LIVE_REACH (60 yd) after live was established must still start the route line at the player.
		Minimap:SetScale(1)
		nav.viewRadius = 300
		nav.place(0, -100) -- on the walk -> sets live
		stub.advance(0.2)
		nav.place(120, -100) -- 120 yd north of the walk (> LIVE_REACH), LastAim is nil
		stub.advance(0.2)
		local s2 = R.GetStrokes("minimap")
		local cx, cy = Minimap:GetWidth() / 2, -Minimap:GetHeight() / 2
		local best = math.huge
		for i = 1, s2.n do
			for _, p in ipairs({ { s2.x1[i], s2.y1[i] }, { s2.x2[i], s2.y2[i] } }) do
				best = math.min(best, math.sqrt((p[1] - cx) ^ 2 + (p[2] - cy) ^ 2))
			end
		end
		r.strayDist = best
		GetMinimapShape = nil
		emit(r)"#,
	);
	assert!(near(f(&out["outNeg2"]), 300.0), "zoom -2 outdoors extends radius past 233.33 to 300 yd: {}", out["outNeg2"]);
	assert!(near(f(&out["outHalf"]), (466.6666666667 + 400.0) / 4.0), "fractional zoom 0.5 interpolates: {}", out["outHalf"]);
	assert!(near(f(&out["inNeg1"]), 180.0), "zoom -1 indoors extends radius past 150 to 180 yd: {}", out["inNeg1"]);
	let (ex, ey) = (f(&out["rectEnd"][0]), f(&out["rectEnd"][1]));
	let (px, py) = (f(&out["rectPin"][0]), f(&out["rectPin"][1]));
	assert!((ex - px).abs() < 0.5 && (ey - py).abs() < 0.5, "rectangular minimap route end ({ex}, {ey}) must match isotropic pin ({px}, {py})");
	assert!((ex - ey).abs() < 0.5, "rectangular minimap must not stretch north vs east ({ex} vs {ey})");
	let (w1, w2) = (f(&out["scaleWidths"][0]), f(&out["scaleWidths"][1]));
	assert!((w2 - w1 / 2.0).abs() < 0.05, "rescaling Minimap 1 -> 2 while still must halve frame-unit stroke width ({w1} -> {w2})");
	assert!(f(&out["strayDist"]) < 15.0, "after straying past LIVE_REACH the line must still start at the player ({} px from centre)", out["strayDist"]);
}

// #5995: when a map addon scales the world map canvas (ScrollContainer.Child) directly without updating
// ScrollContainer.currentScale, WorldMapFrame:GetCanvasScale() stays at 1 while canvas:GetScale() rises.
// MapCanvas must read canvas:GetScale() and derive zoom percent cleanly so both world pins and route strokes
// keep their screen size instead of blowing up 3x.
#[test]
fn world_map_canvas_scale_override_rescales_pins_and_route_strokes_when_getcanvasscale_is_stale() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.lineStyle", "line")
		Polestar.Set("nav.drawIn", false)
		nav.place(0, 0)
		target(0, -600)
		Pins.SetLayer("marks", {
			{ map = 9000, x = 50, y = 50, icon = "map:kill", size = 16, tooltip = "Kill" },
		})
		stub.guardMap(WorldMapFrame)
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local canvas = WorldMapFrame:GetCanvas()
		local view = Polestar.MapCanvas.Get(WorldMapFrame)
		local function measure()
			local pin
			for _, fr in ipairs(Pins.GetWorldFrames("pins")) do
				if fr.data and fr.data.pin and fr.data.pin.tooltip == "Kill" then pin = fr end
			end
			local wp = R.GetWorldFrame()
			local st = R.GetStrokes("world")
			local eff = wp and wp:GetEffectiveScale() or 1
			return {
				mapScale = WorldMapFrame:GetCanvasScale(),
				canvasScale = canvas:GetScale(),
				viewScale = view.scale,
				viewZoom = view.zoom,
				pinScale = pin and pin:GetScale() or 0,
				pinMedalScreen = pin and (pin.medal.width * pin:GetEffectiveScale()) or 0,
				strokeWidth = st.n > 0 and st.width[1] or 0,
				strokeScreen = st.n > 0 and (st.width[1] * eff) or 0,
				strokeCount = st.n,
			}
		end
		local r = { base = measure() }
		-- Direct canvas scaling without updating ScrollContainer.currentScale (no min/max zoom helpers).
		canvas:SetScale(3.0)
		stub.runMapFrame(WorldMapFrame, 0)
		r.scaledFallback = measure()
		-- With ScrollContainer min/max zoom helpers, zoom percent interpolates cleanly between them.
		local sc = WorldMapFrame.ScrollContainer
		sc.GetScaleForMinZoom = function() return 1.0 end
		sc.GetScaleForMaxZoom = function() return 3.0 end
		canvas:SetScale(2.0)
		stub.runMapFrame(WorldMapFrame, 0)
		r.scaledHalf = measure()
		canvas:SetScale(3.0)
		stub.runMapFrame(WorldMapFrame, 0)
		r.scaledMax = measure()
		canvas:SetScale(6.0)
		stub.runMapFrame(WorldMapFrame, 0)
		r.scaledClamped = measure()
		r.writes = table.concat(stub.mapWrites, "; ")
		emit(r)"#,
	);
	assert_eq!(out["writes"], "", "zero writes to Blizzard map tables");
	let base_screen = f(&out["base"]["strokeScreen"]);
	assert!(base_screen > 0.0, "baseline world route stroke drawn: {}", out["base"]);
	assert!((f(&out["base"]["pinMedalScreen"]) - 22.0 * 0.7).abs() < 1e-4, "baseline 16px kill mark medal at 0.7: {}", out["base"]);

	// Fallback zoom interpolation when GetScaleForMinZoom/MaxZoom are absent.
	let fb = &out["scaledFallback"];
	assert_eq!(f(&fb["mapScale"]), 1.0, "WorldMapFrame:GetCanvasScale() stays stale at 1.0");
	assert_eq!(f(&fb["canvasScale"]), 3.0);
	assert!((f(&fb["viewScale"]) - 3.0).abs() < 1e-6, "MapCanvas detects canvas:GetScale() = 3.0: {fb}");
	assert!(f(&fb["viewZoom"]) > 0.0 && f(&fb["viewZoom"]) <= 1.0, "zoom percent interpolates instead of staying 0: {fb}");
	assert!(f(&fb["pinMedalScreen"]) >= 22.0 * 0.7 && f(&fb["pinMedalScreen"]) <= 22.0 * 0.9 + 1e-4, "pin rescales cleanly with no 3x blow-up: {fb}");
	assert!((f(&fb["strokeScreen"]) - base_screen).abs() < 1e-4, "route stroke keeps constant screen thickness ({} vs {base_screen}): {fb}", fb["strokeScreen"]);

	// Exact interpolation when ScrollContainer min/max zoom helpers exist.
	let half = &out["scaledHalf"];
	assert!((f(&half["viewScale"]) - 2.0).abs() < 1e-6 && (f(&half["viewZoom"]) - 0.5).abs() < 1e-6, "half zoom: {half}");
	assert!((f(&half["pinMedalScreen"]) - 22.0 * 0.8).abs() < 1e-4, "half zoom pin medal at 0.8: {half}");
	let max = &out["scaledMax"];
	assert!((f(&max["viewScale"]) - 3.0).abs() < 1e-6 && (f(&max["viewZoom"]) - 1.0).abs() < 1e-6, "max zoom: {max}");
	assert!((f(&max["pinMedalScreen"]) - 22.0 * 0.9).abs() < 1e-4, "max zoom pin medal at 0.9: {max}");
	assert!((f(&max["strokeScreen"]) - base_screen).abs() < 1e-4, "max zoom stroke thickness stays constant: {max}");
	let clamped = &out["scaledClamped"];
	assert!((f(&clamped["viewScale"]) - 6.0).abs() < 1e-6 && (f(&clamped["viewZoom"]) - 1.0).abs() < 1e-6, "zoom percent clamped to 1 past max zoom: {clamped}");
	assert!((f(&clamped["pinMedalScreen"]) - 22.0 * 0.9).abs() < 1e-4, "clamped pin medal stays at 0.9: {clamped}");
	assert!((f(&clamped["strokeScreen"]) - base_screen).abs() < 1e-4, "6x stroke thickness stays constant: {clamped}");
}

// #6092, #6125: minimap companion addons such as OpenMap - Minimap set Blizzard's Minimap to alpha 0 while keeping
// Minimap:IsVisible() true so addon route lines render on top of their painted minimap. RouteLines must keep drawing
// and animating at alpha 0, and pause only when Minimap is genuinely hidden (Minimap:Hide() / IsVisible() == false),
// resuming immediately on Minimap:Show().
#[test]
fn minimap_route_lines_keep_drawing_at_alpha_zero_and_pause_only_when_minimap_is_hidden() {
	let out = painted(
		r#"
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.drawIn", false)
		Polestar.Set("ui.reduceMotion", false) -- animated flowing dots keep the minimap driver ticking
		nav.viewRadius = 200
		nav.place(0, 0)
		target(0, -600)
		stub.advance(0.5)
		local mm = R.GetMinimapFrame()
		local driver
		for _, fr in ipairs(stub.frames) do
			if fr.parent == mm and fr.scripts.OnUpdate then driver = fr end
		end
		local runs, script = 0, driver.scripts.OnUpdate
		driver.scripts.OnUpdate = function(...) runs = runs + 1; return script(...) end
		local S, draws = Polestar.RouteStrokes, 0
		local layout, flow = S.Minimap, S.Flow
		S.Minimap = function(...) draws = draws + 1; return layout(...) end
		S.Flow = function(...) draws = draws + 1; return flow(...) end
		local r = {
			before = { mmShown = mm:IsShown(), mmVisible = mm:IsVisible(), strokes = R.GetStrokes("minimap").n, lines = shown(mm) },
		}
		-- OpenMap - Minimap pattern: Minimap stays shown/visible while its effective alpha is 0.
		Minimap:SetAlpha(0)
		stub.advance(0.2)
		r.alphaZero = {
			minimapVisible = Minimap:IsVisible(),
			minimapAlpha = Minimap:GetEffectiveAlpha(),
			mmShown = mm:IsShown(),
			mmVisible = mm:IsVisible(),
			strokes = R.GetStrokes("minimap").n,
			lines = shown(mm),
		}
		runs, draws = 0, 0
		for i = 1, 20 do
			nav.place(0, -i * 2)
			stub.advance(0.05)
		end
		r.walkingAtAlphaZero = {
			runs = runs,
			draws = draws,
			mmShown = mm:IsShown(),
			strokes = R.GetStrokes("minimap").n,
			lines = shown(mm),
		}
		R.Refresh()
		r.refreshedAtAlphaZero = { mmShown = mm:IsShown(), strokes = R.GetStrokes("minimap").n, lines = shown(mm) }
		-- Truly hidden minimap: Minimap:Hide() makes mm non-visible and stops ticking/redraws.
		Minimap:Hide()
		stub.advance(0.2)
		r.hiddenState = { minimapVisible = Minimap:IsVisible(), mmVisible = mm:IsVisible() }
		runs, draws = 0, 0
		for i = 21, 40 do
			nav.place(0, -i * 2)
			stub.advance(0.05)
		end
		r.whileHidden = { runs = runs, draws = draws, mmVisible = mm:IsVisible() }
		-- Showing Minimap again (even at alpha 0) immediately redraws at the new position and resumes animation.
		runs, draws = 0, 0
		Minimap:Show()
		r.resumed = {
			minimapVisible = Minimap:IsVisible(),
			mmVisible = mm:IsVisible(),
			strokes = R.GetStrokes("minimap").n,
			lines = shown(mm),
			draws = draws,
		}
		runs, draws = 0, 0
		stub.advance(0.5)
		r.afterResume = { runs = runs, draws = draws }
		emit(r)"#,
	);
	assert_eq!(out["before"]["mmShown"], true, "baseline minimap route shown: {}", out["before"]);
	assert_eq!(out["before"]["mmVisible"], true, "baseline minimap route visible: {}", out["before"]);
	assert!(f(&out["before"]["strokes"]) > 3.0 && out["before"]["lines"] == out["before"]["strokes"], "baseline strokes painted: {}", out["before"]);
	assert_eq!(out["alphaZero"]["minimapVisible"], true, "Minimap:IsVisible() stays true");
	assert_eq!(f(&out["alphaZero"]["minimapAlpha"]), 0.0, "Minimap:GetEffectiveAlpha() is 0");
	assert_eq!(out["alphaZero"]["mmShown"], true, "minimap route frame stays shown at alpha 0: {}", out["alphaZero"]);
	assert_eq!(out["alphaZero"]["mmVisible"], true, "minimap route frame stays visible at alpha 0: {}", out["alphaZero"]);
	assert!(f(&out["alphaZero"]["strokes"]) > 3.0 && out["alphaZero"]["lines"] == out["alphaZero"]["strokes"], "minimap strokes stay painted at alpha 0: {}", out["alphaZero"]);
	assert!(f(&out["walkingAtAlphaZero"]["runs"]) > 0.0, "driver keeps ticking at alpha 0: {}", out["walkingAtAlphaZero"]);
	assert!(f(&out["walkingAtAlphaZero"]["draws"]) > 0.0, "minimap route redraws while walking at alpha 0: {}", out["walkingAtAlphaZero"]);
	assert_eq!(out["walkingAtAlphaZero"]["mmShown"], true, "minimap route frame stays shown while walking at alpha 0");
	assert!(f(&out["walkingAtAlphaZero"]["strokes"]) > 3.0 && out["walkingAtAlphaZero"]["lines"] == out["walkingAtAlphaZero"]["strokes"], "strokes stay painted while walking at alpha 0");
	assert_eq!(out["refreshedAtAlphaZero"]["mmShown"], true, "Refresh keeps minimap route shown at alpha 0: {}", out["refreshedAtAlphaZero"]);
	assert!(
		f(&out["refreshedAtAlphaZero"]["strokes"]) > 3.0 && out["refreshedAtAlphaZero"]["lines"] == out["refreshedAtAlphaZero"]["strokes"],
		"Refresh keeps strokes painted at alpha 0: {}",
		out["refreshedAtAlphaZero"]
	);
	assert_eq!(out["hiddenState"]["minimapVisible"], false, "Minimap:Hide() clears IsVisible()");
	assert_eq!(out["hiddenState"]["mmVisible"], false, "mm becomes non-visible when Minimap is hidden");
	assert_eq!(f(&out["whileHidden"]["runs"]), 0.0, "driver stops ticking when Minimap is hidden: {}", out["whileHidden"]);
	assert_eq!(f(&out["whileHidden"]["draws"]), 0.0, "no minimap route redraws while Minimap is hidden: {}", out["whileHidden"]);
	assert_eq!(out["whileHidden"]["mmVisible"], false, "mm stays non-visible while Minimap is hidden");
	assert_eq!(out["resumed"]["minimapVisible"], true, "Minimap:Show() restores IsVisible()");
	assert_eq!(out["resumed"]["mmVisible"], true, "mm becomes visible again on Show: {}", out["resumed"]);
	assert!(f(&out["resumed"]["strokes"]) > 3.0 && out["resumed"]["lines"] == out["resumed"]["strokes"], "strokes stay painted on Show: {}", out["resumed"]);
	assert!(f(&out["resumed"]["draws"]) >= 1.0, "route redrew immediately on Show: {}", out["resumed"]);
	assert!(f(&out["afterResume"]["runs"]) > 0.0 && f(&out["afterResume"]["draws"]) > 0.0, "flowing animation resumes on Show: {}", out["afterResume"]);
}
