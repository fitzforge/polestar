//! Navigation (addon/Polestar/Nav): target model, arrow geometry and states, minimap projection, world map
//! pins, TomTom/Blizzard bridges, live settings. Runs the real Core/Init.lua + Nav/Nav.xml against
//! tests/lua/stub_nav.lua.

use forge_addontest::{emitted, text, Addon, RunAddon};
use serde_json::{json, Value};
use std::f64::consts::PI;

// Shared Lua locals for every script.
const PRELUDE: &str = r#"
local N = Polestar.Nav
local A = N.arrow
local Pins = Polestar.Pins
local function targetPin() return Pins.GetMinimapFrames("nav.target")[1] end
local nav = stub.nav
local function target(wx, wy, label)
	local m, x, y = nav.mapPoint(wx, wy)
	N.SetTarget(m, x, y, label or "T")
end
local function wp(wx, wy, label, extra)
	local m, x, y = nav.mapPoint(wx, wy)
	local t = { map = m, x = x, y = y, label = label, stepIndex = 1, goalIndex = 1, kind = "goto", r = 8 }
	for k, v in pairs(extra or {}) do t[k] = v end
	return t
end
local function pinPoint()
	local f = targetPin()
	if not f then return { shown = false } end
	local _, _, _, x, y = f:GetPoint(1)
	return { x = x, y = y, edge = f.edge:IsShown(), edgeRot = f.edge:GetRotation(), shown = f:IsShown() }
end
"#;

const COMPASS: &str = "Polestar.Set(\"nav.navRouting\", false)\n";

fn run(script: &str) -> Value {
	run_scene(&["Core/Init.lua", "Nav/Nav.xml"], "", script)
}

fn run_compass(script: &str) -> Value {
	run_scene(&["Core/Init.lua", "Nav/Nav.xml"], COMPASS, script)
}

fn themed_compass(script: &str) -> Value {
	run_scene(&["Core/Init.lua", "Theme/Theme.xml", "Nav/Nav.xml"], COMPASS, script)
}

fn run_scene(files: &[&str], mode: &str, script: &str) -> Value {
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], addons: vec![Addon::files("Polestar", files)], login: true, script: format!("{PRELUDE}{mode}{script}"), ..Default::default() }).remove(0)
}

fn num(v: &Value) -> f64 {
	v.as_f64().unwrap_or_else(|| panic!("not a number: {v}"))
}

// Smallest signed difference between two angles.
fn angle_diff(a: f64, b: f64) -> f64 {
	let d = (((a - b) % (2.0 * PI)) + 3.0 * PI) % (2.0 * PI) - PI;
	d.abs()
}

fn near(actual: f64, expected: f64, eps: f64, msg: &str) {
	assert!((actual - expected).abs() <= eps, "{msg} expected {expected}, got {actual}");
}

// Sheet frame for a heading, as the 3D arrow must show it (frame i = i * 3.6 degrees CCW).
const FRAMES: i64 = 100;
fn frame_of(a: f64) -> i64 {
	let pos = (((a % (2.0 * PI)) + 2.0 * PI) % (2.0 * PI)) / ((2.0 * PI) / FRAMES as f64);
	((pos.round() as i64 % FRAMES) + FRAMES) % FRAMES
}

fn round3(x: f64) -> Value {
	let r = (x * 1000.0).round() / 1000.0;
	if r.fract() == 0.0 {
		json!(r as i64)
	} else {
		json!(r)
	}
}

fn r3(c: &Value) -> Value {
	Value::Array(c.as_array().unwrap().iter().take(3).map(|v| round3(num(v))).collect())
}

fn mmss(t: &str) -> f64 {
	let parts: Vec<f64> = t.split(':').map(|p| p.parse::<f64>().unwrap_or(f64::NAN)).collect();
	parts[0] * 60.0 + parts[1]
}

#[test]
fn arrow_points_at_the_target_relative_to_facing_in_all_four_quadrants_in_both_styles() {
	let out = run_compass(
		r#"
		local cases = {
			{ "N", 100, 0, 0 }, { "W", 0, 100, 0 }, { "S", -100, 0, 0 }, { "E", 0, -100, 0 },
			{ "NE", 100, -100, 0 }, { "NW", 100, 100, 0 }, { "SW", -100, 100, 0 }, { "SE", -100, -100, 0 },
			{ "N facing W", 100, 0, math.pi / 2 }, { "E facing W", 0, -100, math.pi / 2 },
			{ "N facing E", 100, 0, 3 * math.pi / 2 }, { "SW facing S", -100, 100, math.pi },
		}
		local out = {}
		for _, style in ipairs({ "3d", "flat" }) do
			Polestar.Set("nav.arrowStyle", style)
			for _, c in ipairs(cases) do
				nav.facing = c[4]
				target(c[2], c[3])
				stub.advance(1.5)
				local _, _, rel = N.Sample()
				out[#out + 1] = { style = style, name = c[1], angle = A.GetAngle(), frame = A.GetFrame() or false,
					rotation = A.body:GetRotation(), facet = A.facet:GetRotation(), rel = rel,
					sheet = A.sheet:IsShown(), body = A.body:IsShown() }
			end
		end
		emit(out)"#,
	);
	let expected: [(&str, f64); 12] = [
		("N", 0.0),
		("W", PI / 2.0),
		("S", PI),
		("E", -PI / 2.0),
		("NE", -PI / 4.0),
		("NW", PI / 4.0),
		("SW", (3.0 * PI) / 4.0),
		("SE", (-3.0 * PI) / 4.0),
		("N facing W", -PI / 2.0),
		("E facing W", PI),
		("N facing E", PI / 2.0),
		("SW facing S", -PI / 4.0),
	];
	let out = out.as_array().unwrap();
	assert_eq!(out.len(), 2 * expected.len());
	for c in out {
		let name = text(&c["name"]);
		let want = expected.iter().find(|e| e.0 == name).unwrap().1;
		let rel = num(&c["rel"]);
		let angle = num(&c["angle"]);
		assert!(angle_diff(rel, want) < 1e-9, "{name}: bearing {rel}");
		assert!(angle_diff(angle, want) < 1e-3, "{name}: arrow heading {angle}");
		if c["style"] == "3d" {
			let pos = ((((angle % (2.0 * PI)) + 2.0 * PI) % (2.0 * PI)) / (2.0 * PI)) * FRAMES as f64;
			let tie = ((pos % 1.0) - 0.5).abs() < 1e-3; // 45 degrees sits exactly between two frames
			let neighbours = [pos.floor() as i64 % FRAMES, pos.ceil() as i64 % FRAMES];
			let frame = &c["frame"];
			let ok = *frame == frame_of(angle) || (tie && neighbours.iter().any(|&n| *frame == n));
			assert!(ok, "{name}: sheet frame {frame} for heading {angle}");
			assert_eq!(json!([c["sheet"], c["body"]]), json!([true, false]));
		} else {
			let rotation = num(&c["rotation"]);
			assert!(angle_diff(rotation, want) < 1e-3, "{name}: flat rotation {rotation}");
			assert_eq!(c["facet"], c["rotation"], "{name}: facet layer turns with the body");
			assert_eq!(c["frame"], false);
			assert_eq!(json!([c["sheet"], c["body"]]), json!([false, true]));
		}
	}
}

// Fitz, 0.4.2.1 candidate: the arrow's manners as in 0.4.1.1. After a pause in guidance (an arrival, a ride's
// instruction, the wait for a walking route) the arrow turns from the heading it showed, eased as every other turn,
// never snapping to the new bearing in one frame.
#[test]
fn after_a_pause_in_guidance_the_arrow_eases_from_the_heading_it_showed_never_snapping() {
	let out = run_compass(
		r#"
		target(100, 0)
		stub.advance(1)
		local before = A.GetAngle()
		nav.place(100, 0)                   -- at the target: Arrived, no bearing
		stub.advance(0.5)
		local paused = A.GetMode()
		nav.place(100, 100)                 -- walked off west of it: the target is now to the right
		stub.advance(0.1)
		emit({ before = before, paused = paused, mode = A.GetMode(), early = A.GetAngle() })"#,
	);
	near(num(&out["before"]), 0.0, 1e-6, "before");
	assert_eq!(out["paused"], "arrived");
	assert_eq!(out["mode"], "travel");
	let early = num(&out["early"]);
	assert!(early < 0.0 && early >= -3.5 * 0.1 - 1e-6, "the turn eases from the shown heading (MAX_TURN 3.5 rad/s), not a snap to -pi/2: {early}");
}

// Main, 2026-11-21, Fitz: "go back to our original danger pathing": stepping onto enemy ground the arrow still walks
// (0.4.2 said "unsafe" there); turning back out, the first visible stride leads away from town.
#[test]
fn leaving_enemy_ground_does_not_point_the_player_back_into_town() {
	let out = run_compass(
		r#"
		nav.useGameGround()
		nav.faction = "Horde"
		Polestar.Set("nav.travel", false)
		-- An Alliance boundary near Stormwind. The same waypoint stays on the safe side
		-- while the player passes it, steps onto enemy ground and turns back out.
		local wx, edge = -8143-1/3, 600
		nav.maps[1429] = { c = 0, top = -8100, bottom = -8200, left = 700, right = 500 }
		nav.place(wx, edge + 34)
		local tx, ty = nav.Compat.WorldToMap(0, wx, edge + 11, 1429)
		N.SetTarget(1429, tx, ty, "Outside town")
		stub.advance(.5)
		local function walk(i)
			nav.place(wx, edge + 34 - i * .32)
			stub.advance(.05)
		end
		for i = 1, 120 do walk(i) end
		local refused = A.GetMode()
		for i = 119, 0, -1 do
			walk(i)
			if A.GetMode() == "travel" then
				local y = nav.player.wy
				local a = nav.facing + A.GetAngle()
				local why = N.danger.Blocked(0, wx, y, wx+.32*math.cos(a), y+.32*math.sin(a), nav.faction)
				emit({ refused, why or "clear", math.sin(a) > 0 })
				return
			end
		end
		emit({refused, "did not resume"})"#,
	);
	assert_eq!(out, json!(["travel", "clear", true]), "the first visible walking stride must lead away from town");
}

// Beside enemy ground the arrow eases its turns as anywhere else (0.4.1.1's manners; 0.4.2 snapped it there).
#[test]
fn turning_onto_a_tangent_beside_enemy_ground_eases_as_on_friendly_ground() {
	let out = run_compass(
		r#"
		nav.useGameGround()
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.arrowStyle", "flat")
		nav.maps[1429] = { c = 0, top = -8100, bottom = -8200, left = 700, right = 500 }
		local x, y = -8133-1/3+.551, 590 -- just outside the shoulder margin along Stormwind's edge
		local tx, ty = nav.Compat.WorldToMap(0, x, y-12, 1429)
		local function approach(side)
			nav.faction = side
			nav.place(x+20.48, y)
			N.SetTarget(1429, tx, ty, "Along the boundary")
			stub.advance(1)
			for i = 64, 0, -1 do
				nav.place(x+i*.32, y)
				stub.advance(.05)
				assert(A.GetMode() == "travel" and A.body:IsShown())
			end
			local a = nav.facing + A.body:GetRotation()
			N.ClearTarget()
			return math.cos(a)*.32 -- displacement across the boundary, not along it
		end
		local h = approach("Horde")
		emit({h, approach("Alliance")})"#,
	);
	assert!(num(&out[1]) < -0.001, "on friendly ground the turn eases: {}", out[1]);
	near(num(&out[0]), num(&out[1]), 1e-6, "beside enemy ground the same turn eases the same way");
}

#[test]
fn turning_is_damped_a_new_bearing_eases_in_the_short_way_round_at_most_max_turn_a_second_turning_the_camera_moves_the_arrow_at_once() {
	let out = run_compass(
		r#"
		target(100, 0)
		stub.advance(1)
		local before = A.GetAngle()
		local frames = { A.GetFrame() }
		nav.place(100, 100)                 -- the player steps west of it: the target is now to the right
		local early, later
		for i = 1, 44 do
			stub.advance(0.05)
			if i == 2 then early = A.GetAngle() elseif i == 4 then later = A.GetAngle() end
			if A.GetFrame() ~= frames[#frames] then frames[#frames + 1] = A.GetFrame() end
		end
		local settled = A.GetAngle()
		nav.facing = -math.pi / 2           -- turn to face east: the target is straight ahead
		stub.advance(0.05)
		emit({ before = before, early = early, later = later, settled = settled, faced = A.GetAngle(), frames = frames })"#,
	);
	near(num(&out["before"]), 0.0, 1e-6, "before");
	let early = num(&out["early"]);
	let later = num(&out["later"]);
	assert!(early < 0.0 && early > -PI / 2.0, "early {early} is partway, clockwise");
	assert!(early >= -3.5 * 0.1 - 1e-6, "no faster than MAX_TURN (3.5 rad/s): {early} after 0.1 s");
	assert!(later < early && later > -PI / 2.0, "later {later} keeps closing in");
	near(num(&out["settled"]), -PI / 2.0, 1e-3, "settled");
	near(num(&out["faced"]), 0.0, 1e-3, "turning the camera: straight ahead within one frame");
	// The 3D frames wrap 0 -> 99 -> ... -> 75: clockwise, never through the back half.
	let frames: Vec<i64> = out["frames"].as_array().unwrap().iter().map(|v| v.as_i64().unwrap()).collect();
	assert_eq!(frames[0], 0);
	assert_eq!(frames[frames.len() - 1], 75);
	assert!(frames.len() > 4, "passes through intermediate frames: {frames:?}");
	for fr in &frames[1..] {
		assert!(*fr >= 75 && *fr <= 99, "frame {fr} stays on the short side");
	}
	for i in 2..frames.len() {
		assert!(frames[i] < frames[i - 1], "frames decrease: {frames:?}");
	}
}

// The 3D arrow is a sheet of 100 frames 3.6 degrees apart. It is drawn between two of them: the nearest whole and,
// over it, the one on the heading's other side at the share of the way the heading lies toward it (half at most), so
// where both are solid the arrow is their blend and never shows through; the highlight sheets (added light) blend
// exactly, 1 - share and share. Nav.ArrowBlend gives the pair and the share, frame 99 next to frame 0. A still arrow
// re-points nothing.
#[test]
fn the_3d_arrow_cross_fades_the_two_frames_either_side_of_its_heading_by_where_the_heading_lies_between_them() {
	let out = run_compass(
		r#"
		local step = 2 * math.pi / 100
		local function r3(x) return math.floor(x * 1000 + 0.5) / 1000 end
		local function blend(k) local f, g, w = N.ArrowBlend(k * step); return { f, g, r3(w) } end
		local r = { on = blend(10), quarter = blend(10.25), back = blend(9.75), nearHalf = blend(10.499), right = blend(-0.25),
			top = blend(99.75), last = blend(99.3), turn = blend(110.25) }
		-- The live arrow, settled a quarter of the way from frame 10 to frame 11.
		local a = 10.25 * step
		target(100 * math.cos(a), 100 * math.sin(a))
		stub.advance(1.5)
		local function coords(t) return t.texCoord end -- the stub keeps SetTexCoord's left, right, top, bottom
		local function rgba(t) local cr, cg, cb, ca = t:GetVertexColor(); return { cr, cg, cb, ca } end
		local _, _, share = N.ArrowBlend(A.GetAngle())
		local l, rr, tt, b = N.ArrowFrameCoords(11)
		r.live = { frame = A.GetFrame(), at = A.GetAngle() / step, share = share, other = coords(A.sheet2), want = { l, rr, tt, b },
			body = rgba(A.sheet), over = rgba(A.sheet2), spec = rgba(A.sheetSpec), spec2 = rgba(A.sheetSpec2),
			shown = { A.sheet:IsShown(), A.sheet2:IsShown(), A.sheetSpec:IsShown(), A.sheetSpec2:IsShown() } }
		-- Still: nothing is re-pointed.
		local calls = 0
		for _, t in ipairs({ A.sheet, A.sheet2, A.sheetSpec, A.sheetSpec2 }) do
			t.SetTexCoord = function(self, ...) calls = calls + 1; return stub.Methods.SetTexCoord(self, ...) end
		end
		stub.advance(1)
		r.stillCalls = calls
		Polestar.Set("nav.arrowStyle", "flat")
		r.flat = { A.sheet:IsShown(), A.sheet2:IsShown(), A.sheetSpec:IsShown(), A.sheetSpec2:IsShown() }
		emit(r)"#,
	);
	assert_eq!(out["on"], json!([10, 11, 0]), "on a frame: that frame alone");
	assert_eq!(out["quarter"], json!([10, 11, 0.25]));
	assert_eq!(out["back"], json!([10, 9, 0.25]));
	assert_eq!(out["nearHalf"], json!([10, 11, 0.499]));
	assert_eq!(out["right"], json!([0, 99, 0.25]), "frame 99 lies next to frame 0");
	assert_eq!(out["top"], json!([0, 99, 0.25]));
	assert_eq!(out["last"], json!([99, 0, 0.3]));
	assert_eq!(out["turn"], json!([10, 11, 0.25]), "a heading a whole turn on is the same");
	let live = &out["live"];
	assert_eq!(live["frame"], 10);
	near(num(&live["at"]), 10.25, 0.01, "settled a quarter of the way to frame 11");
	assert_eq!(live["other"], live["want"], "the second sheet shows frame 11");
	let share = num(&live["share"]);
	near(share, 0.25, 0.01, "its share");
	near(num(&live["over"][3]), share, 1.0 / 512.0, "frame 11 over frame 10 at its share");
	assert_eq!(live["body"][3], json!(1), "frame 10 whole");
	for i in 0..3 {
		assert_eq!(live["body"][i], live["over"][i], "both tinted alike");
	}
	near(num(&live["spec"][3]), 1.0 - share, 1.0 / 512.0, "the nearest frame's highlight");
	near(num(&live["spec2"][3]), share, 1.0 / 512.0, "the other frame's highlight: the two add up to one");
	assert_eq!(live["shown"], json!([true, true, true, true]));
	assert_eq!(out["stillCalls"], 0, "a still arrow re-points nothing");
	assert_eq!(out["flat"], json!([false, false, false, false]), "the flat dart hides both sheets");
}

// Turning, the 3D arrow is drawn at the heading it has reached, between frames, never snapped to the nearest frame
// (up to 1.8 degrees off): every frame of a turn the two frames on screen (the nearest whole, the other at its share)
// stand at the arrow's heading to a hundredth of a degree.
#[test]
fn turning_the_3d_arrow_draws_each_heading_between_its_frames_not_the_nearest_frame() {
	let out = run_compass(
		r#"
		local step = 2 * math.pi / 100
		target(100, 0)
		stub.advance(1)
		local function frameOf(t)
			local l, top = t.texCoord[1], t.texCoord[3] -- the stub keeps SetTexCoord's left, right, top, bottom
			return math.floor(top * 1024 / 102 + 0.5) * 10 + math.floor(l * 1024 / 102 + 0.5)
		end
		nav.place(0, 30) -- the target 16.7 degrees to the right
		local worst, between, moved = 0, 0, 0
		local was = A.GetAngle()
		for _ = 1, 30 do
			stub.advance(0.05)
			local f, g = A.GetFrame(), frameOf(A.sheet2)
			local w = select(4, A.sheet2:GetVertexColor())
			local dir = (g - f) % 100 == 1 and 1 or -1
			local drawn = (f + dir * w) % 100
			local want = (A.GetAngle() % (2 * math.pi)) / step
			local off = math.abs((drawn - want + 50) % 100 - 50) * 3.6
			if off > worst then worst = off end
			if A.GetAngle() ~= was and w > 0.02 and w < 0.48 then between = between + 1 end
			if A.GetAngle() ~= was then moved = moved + 1 end
			was = A.GetAngle()
		end
		emit({ worst = worst, between = between, moved = moved, final = A.GetAngle() })"#,
	);
	assert!(num(&out["worst"]) < 0.01, "the drawn heading is the arrow's to {:.4} degrees", num(&out["worst"]));
	assert!(num(&out["between"]) >= 2.0, "turning, {} of {} frames are drawn between two sheet frames", out["between"], out["moved"]);
	near(num(&out["final"]), -(30.0f64).atan2(100.0), 1e-3, "settled on the target");
}

// The turn (Arrow.TurnStep at nav.arrowTurn's rate, Arrow.Turns): a critically damped spring solved exactly over each
// frame. From rest toward a new bearing it gathers speed and slows into it, never past it and never back; it moves the
// same at 30, 60 and 144 frames a second (at every common instant: to rounding while it swings under MAX_TURN, until
// it comes to rest within 0.0001 rad; within a degree while the cap holds it, which a low frame rate reaches a few
// milliseconds sooner). Against 0.3.x's first-order ease at half its rate (cur += angle left x (1 - e^(-12 dt)), at
// most MAX_TURN): it starts slowly where that started at its fastest, takes a new bearing sooner, and trails a turning
// aim by the same lag.
#[test]
fn the_turn_eases_in_and_out_never_passes_the_new_bearing_keeps_up_with_a_turning_aim_and_moves_the_same_at_any_frame_rate() {
	let out = run(r#"
		local S = A.Turns.smooth
		-- 0.3.x's ease, to measure the turn against.
		local function old(cur, vel, goal, dt)
			local diff = goal - cur
			local step = diff * (1 - math.exp(-12 * dt))
			local cap = 3.5 * dt
			if step > cap then step = cap elseif step < -cap then step = -cap end
			return cur + step, 0
		end
		local function new(cur, vel, goal, dt) return A.TurnStep(cur, vel, goal, dt, S) end
		local function swing(fps, goal, step)
			local dt, cur, vel = 1 / fps, 0, 0
			local at, over, back, first, peak, settled = {}, 0, 0, nil, 0, nil
			for i = 1, math.floor(fps * 1.5 + 0.5) do
				local was = cur
				cur, vel = step(cur, vel, goal, dt)
				local speed = (cur - was) / dt
				first = first or speed
				if speed > peak then peak = speed end
				if cur > goal + 1e-12 then over = over + 1 end
				if cur < was - 1e-12 then back = back + 1 end
				if not settled and goal - cur < 0.1 * goal then settled = i * dt end
				if i % (fps / 6) == 0 then at[#at + 1] = cur end -- every sixth of a second: 5, 10, 24 frames
			end
			return { at = at, over = over, back = back, first = first, peak = peak, final = cur, settled = settled }
		end
		-- An aim turning at 1 rad/s, followed for 2 s at 60 fps: how far behind it the arrow runs.
		local function lag(step)
			local cur, vel, goal = 0, 0, 0
			for _ = 1, 120 do
				goal = goal + 1 / 60
				cur, vel = step(cur, vel, goal, 1 / 60)
			end
			return goal - cur
		end
		local r = {}
		for _, deg in ipairs({ 20, 90 }) do
			local goal = math.rad(deg)
			r["d" .. deg] = { swing(30, goal, new), swing(60, goal, new), swing(144, goal, new) }
		end
		r.old = swing(60, math.rad(20), old)
		r.lag, r.oldLag = lag(new), lag(old)
		r.allocated = (function()
			collectgarbage("collect"); collectgarbage("stop")
			local before = collectgarbage("count")
			local cur, vel = 0, 0
			for i = 1, 5000 do
				cur, vel = A.TurnStep(cur, vel, (i % 40 < 20) and 1 or -1, 1 / 60, S)
				N.ArrowBlend(cur)
			end
			local grew = collectgarbage("count") - before
			collectgarbage("restart")
			return grew
		end)()
		emit(r)"#);
	for deg in [20.0f64, 90.0] {
		let runs = out[format!("d{deg}")].as_array().unwrap();
		let goal = deg.to_radians();
		for r in runs {
			assert_eq!(r["over"], 0, "{deg} degrees: never past the new bearing");
			assert_eq!(r["back"], 0, "{deg} degrees: never swings back");
			near(num(&r["final"]), goal, 1e-4, &format!("{deg} degrees: settled"));
		}
		let (a30, a60, a144) = (runs[0]["at"].as_array().unwrap(), runs[1]["at"].as_array().unwrap(), runs[2]["at"].as_array().unwrap());
		assert_eq!(a30.len(), a144.len());
		for (k, ((x, y), z)) in a30.iter().zip(a60).zip(a144).enumerate() {
			// Below the cap the motion is exact until the turn comes to rest within 0.0001 rad (after 0.45 s).
			let tol = if deg >= 30.0 {
				1f64.to_radians()
			} else if k < 2 {
				1e-9
			} else {
				2e-4
			};
			assert!((num(x) - num(z)).abs() <= tol && (num(y) - num(z)).abs() <= tol, "{deg} degrees: 30, 60 and 144 fps agree ({x}, {y}, {z})");
		}
	}
	let (g, o) = (&out["d20"][1], &out["old"]);
	assert!(num(&g["first"]) < num(&g["peak"]) / 2.0, "it starts slowly: {} rad/s in its first frame, {} at its fastest", g["first"], g["peak"]);
	assert!(num(&o["first"]) >= num(&o["peak"]) - 1e-9, "0.3.x's ease was at its fastest in its first frame");
	assert!(num(&g["settled"]) < num(&o["settled"]), "90% of the way in {} s, sooner than 0.3.x's {} s", g["settled"], o["settled"]);
	let (lag, old_lag) = (num(&out["lag"]), num(&out["oldLag"]));
	assert!((lag / old_lag - 1.0).abs() < 0.05, "it trails a turning aim as closely: {lag:.4} rad against {old_lag:.4}");
	assert!(num(&out["allocated"]) < 1.0, "the turn and the cross-fade allocate nothing ({} KiB)", out["allocated"]);
}

// The turn on the live arrow, at 60 frames a second: a new bearing 20 degrees to the right is taken without a jolt
// (it gathers speed over its first frames, then slows into the bearing), never past it, settled within half a second;
// turning the camera still moves the arrow at once.
#[test]
fn turning_gathers_speed_into_a_new_bearing_and_slows_into_it_never_past_it_the_camera_still_turns_it_at_once() {
	let out = run_compass(
		r#"
		local function frame(dt)
			stub.now = stub.now + dt
			for _, fr in ipairs(stub.frames) do
				if fr.scripts.OnUpdate and stub.Methods.IsVisible(fr) then stub.RunScript(fr, "OnUpdate", dt) end
			end
			stub.frameTimers()
		end
		target(100, 0)
		stub.advance(1)
		local goal = -math.atan2(100 * math.tan(math.rad(20)), 100)
		nav.place(0, 100 * math.tan(math.rad(20))) -- the target now 20 degrees to the right
		local speeds, past, was = {}, 0, A.GetAngle()
		for i = 1, 30 do
			frame(1 / 60)
			local a = A.GetAngle()
			speeds[i] = (was - a) * 60
			if a < goal - 1e-9 then past = past + 1 end
			was = a
		end
		local settled = A.GetAngle()
		nav.facing = goal
		frame(1 / 60)
		emit({ speeds = speeds, past = past, settled = settled, goal = goal, faced = A.GetAngle() })"#,
	);
	let speeds: Vec<f64> = out["speeds"].as_array().unwrap().iter().map(num).collect();
	let peak = speeds.iter().cloned().fold(0.0, f64::max);
	let first = speeds.iter().position(|&s| s > 1e-9).unwrap();
	assert!(speeds[first] < peak / 2.0, "it starts slowly ({:.3} rad/s, then up to {peak:.3}): {speeds:?}", speeds[first]);
	assert_eq!(out["past"], 0, "never past the new bearing: {speeds:?}");
	near(num(&out["settled"]), num(&out["goal"]), 1e-3, "settled within half a second");
	near(num(&out["faced"]), 0.0, 1e-3, "turning the camera: straight ahead within one frame");
}

#[test]
fn switching_nav_arrowstyle_live_keeps_heading_colour_and_the_arrived_state() {
	let out = run_compass(
		r#"
		local r = {}
		local function snap()
			return { style = A.GetStyle(), sheet = A.sheet:IsShown(), spec = A.sheetSpec:IsShown(), body = A.body:IsShown(),
				facet = A.facet:IsShown(), frame = A.GetFrame() or false, rotation = A.body:GetRotation(),
				tint = { A.sheet:GetVertexColor() }, bodyTint = { A.body:GetVertexColor() }, mode = A.GetMode() }
		end
		target(0, 100)                      -- west: heading +90 degrees
		stub.advance(1)
		r.solid = snap()
		Polestar.Set("nav.arrowStyle", "flat")
		r.flat = snap()
		Polestar.Set("nav.arrowStyle", "3d")
		r.back = snap()
		nav.place(0, 96)                    -- arrive
		stub.advance(0.2)
		r.arrived3d = snap()
		Polestar.Set("nav.arrowStyle", "flat")
		r.arrivedFlat = snap()
		r.default = Polestar.GetDefault("nav.arrowStyle")
		emit(r)"#,
	);
	assert_eq!(out["default"], "skin", "the skin's arrow by default: the 3D one in the house style");
	let solid = &out["solid"];
	assert_eq!(json!([solid["style"], solid["sheet"], solid["spec"], solid["body"], solid["frame"]]), json!(["3d", true, true, false, 25]));
	let flat = &out["flat"];
	assert_eq!(json!([flat["style"], flat["sheet"], flat["spec"], flat["body"], flat["facet"], flat["frame"]]), json!(["flat", false, false, true, true, false]));
	assert!(angle_diff(num(&flat["rotation"]), PI / 2.0) < 1e-3, "flat dart takes over the heading");
	assert_eq!(flat["bodyTint"], solid["tint"], "colour carries over");
	let back = &out["back"];
	assert_eq!(json!([back["sheet"], back["body"], back["frame"]]), json!([true, false, 25]));
	for s in [&out["arrived3d"], &out["arrivedFlat"]] {
		assert_eq!(s["mode"], "arrived");
		assert_eq!(json!([s["sheet"], s["spec"], s["body"], s["facet"]]), json!([false, false, false, false]));
	}
}

#[test]
fn distance_is_in_yards_and_the_colour_shifts_from_accent_to_success_as_you_close_in() {
	let out = run_compass(
		r#"
		target(300, 400)                   -- 500 yd
		stub.advance(0.2)
		local far = { A.body:GetVertexColor() }
		local farText = A.distText:GetText()
		nav.place(282, 376)                -- (18, 24) short: 30 yd
		stub.advance(0.2)
		emit({ farText = farText, far = far, near = { A.body:GetVertexColor() }, nearText = A.distText:GetText(), dist = N.GetDistance() })"#,
	);
	assert_eq!(out["farText"], "500 yd");
	assert_eq!(out["nearText"], "30 yd");
	near(num(&out["dist"]), 30.0, 1e-9, "");
	// Fallback palette (no Theme loaded): accent 0.902,0.729,0.4 (Dusk gold); success 0.42,0.85,0.6.
	near(num(&out["far"][0]), 0.902, 1e-6, "");
	near(num(&out["far"][2]), 0.4, 1e-6, "");
	let near0 = num(&out["near"][0]);
	let near2 = num(&out["near"][2]);
	assert!(near0 < num(&out["far"][0]), "red channel moved toward success ({near0})");
	assert!(near2 > num(&out["far"][2]), "blue channel moved toward success ({near2})");
}

#[test]
fn in_metres_the_arrow_redraws_its_distance_at_once_without_waiting_for_it_to_change() {
	let out = run_compass(
		r#"
		target(300, 400)                   -- 500 yd
		stub.advance(0.2)
		local yards = A.distText:GetText()
		Polestar.Set("nav.distanceUnit", "metres")
		emit({ yards = yards, metres = A.distText:GetText() })"#,
	);
	assert_eq!(out, json!({ "yards": "500 yd", "metres": "457 m" }));
}

#[test]
fn era_frame_targets_convert_through_the_registered_era_bounds() {
	let out = run_compass(
		r#"
		-- Era frame of map 9000 is offset from the live one: era (50, 50) is world (30, -40).
		Polestar.RegisterMapFrames({ era = { [9000] = { c = 0, top = 1030, bottom = -970, left = 960, right = -1040 } } })
		N.SetTarget(9000, 50, 50, "Era point", "e")
		local era = N.GetDistance()
		local _, _, rel = N.Sample()
		N.SetTarget(9000, 50, 50, "Live point")
		emit({ era = era, rel = rel, live = N.GetDistance(), liveCoords = { N.LiveCoords({ map = 9000, x = 50, y = 50, f = "e" }) } })"#,
	);
	near(num(&out["era"]), 50.0, 1e-9, "era distance");
	near(num(&out["rel"]), (-40f64).atan2(30.0), 1e-9, "era bearing");
	near(num(&out["live"]), 0.0, 1e-9, "live distance");
	assert_eq!(out["liveCoords"], json!([9000, 52, 48.5]));
}

#[test]
fn reaching_the_target_switches_to_the_arrived_state_with_hysteresis_one_chime_and_one_nav_arrived() {
	let out = run_compass(
		r#"
		local seen, arrivals = {}, 0
		Polestar.On("NAV_ARRIVED", function(t) if t == N.GetTarget() then arrivals = arrivals + 1 end end)
		target(20, 0)
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), A.distText:GetText(), #stub.sounds }
		nav.place(15, 0)                   -- 5 yd: inside the 8 yd radius
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), A.distText:GetText(), #stub.sounds, A.ring:IsShown(), A.body:IsShown() }
		nav.place(10, 0)                   -- 10 yd: still arrived (hysteresis)
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), #stub.sounds }
		nav.place(0, 0)                    -- 20 yd: travelling again
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), A.distText:GetText(), A.ring:IsShown() }
		Polestar.Set("nav.arrivalSound", false)
		nav.place(18, 0)
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), #stub.sounds }
		seen[#seen + 1] = arrivals
		emit(seen)"#,
	);
	assert_eq!(out, json!([["travel", "20 yd", 0], ["arrived", "Arrived", 1, true, false], ["arrived", 1], ["travel", "20 yd", false], ["arrived", 1], 2]));
}

// A player report (Discord): following a party member, the arrival chime played over and over while you kept up
// with them, since each look at where they were set a new target and a new target re-arms the arrival. A target
// that moves (Nav.MoveTarget) stays the same target: one arrival, one chime, while you stay by it.
#[test]
fn a_moving_target_keeps_its_arrival_one_chime_while_you_keep_up_a_new_target_chimes_again() {
	let out = run(r#"
		local m, x, y = nav.mapPoint(20, 0)
		local t = N.SetTarget(m, x, y, "Party: Ana")
		nav.place(15, 0)
		stub.advance(0.2)
		local first = #stub.sounds
		for i = 1, 3 do                    -- she walks on, you keep up
			nav.place(15 + 3 * i, 0)
			m, x, y = nav.mapPoint(20 + 3 * i, 0)
			N.MoveTarget(t, m, x, y)
			stub.advance(0.2)
		end
		local moved = { #stub.sounds, N.GetTarget() == t, A.GetMode(), N.GetTarget().label }
		m, x, y = nav.mapPoint(31, 0)
		N.SetTarget(m, x, y, "Party: Ana")
		stub.advance(0.2)
		emit({ first = first, moved = moved, renewed = #stub.sounds, refused = N.MoveTarget(t, m, x, y) })"#);
	assert_eq!(out, json!({ "first": 1, "moved": [1, true, "arrived", "Party: Ana"], "renewed": 2, "refused": false }));
}

#[test]
fn a_target_a_floor_above_or_below_is_not_arrived_at_and_the_arrow_shows_up_or_down_until_you_are_on_its_floor() {
	let out = run(r#"
		local m, x, y = nav.mapPoint(20, 0)
		N.SetTarget(m, x, y, "Upstairs", nil, nil, 30)
		local z = 10
		nav.Compat.GetPlayerUnitPosition = function()
			local p = nav.player
			return p.wx, p.wy, z, p.c
		end
		nav.place(15, 0)                   -- 5 yd across, 20 yd below; no mapped stairs
		stub.advance(0.2)
		local seen = { { A.GetMode(), N.FloorHint(), A.floorIcon:IsShown(), A.dial:IsShown(), A.distText:GetText(),
			N.CanDrawGroundApproach(), #N.GetRouteGeometry().legs } }
		z = 50                             -- above it
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), N.FloorHint() }
		z = 29                             -- 5 yd horizontally, but still outside the 3D visit
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), A.floorIcon:IsShown(), A.ring:IsShown(), #stub.sounds }
		nav.place(16, 0)                   -- within the sphere on its floor
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), N.FloorHint() == nil, A.floorIcon:IsShown(), A.ring:IsShown(), #stub.sounds }
		z = nil                            -- no height to use: reached on the map within its radius, no second chime
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), A.ring:IsShown(), #stub.sounds }
		z = 29                             -- not a departure: no second chime
		stub.advance(0.2)
		seen[#seen + 1] = { A.GetMode(), A.ring:IsShown(), #stub.sounds }
		emit(seen)"#);
	assert_eq!(
		out,
		json!([["unmapped", "up", true, false, "5 yd", false, 0], ["unmapped", "down"], ["unmapped", false, false, 0], ["arrived", true, false, true, 1], ["arrived", true, 1], ["arrived", true, 1]])
	);
}

#[test]
fn an_exhausted_walk_on_a_slope_needs_a_proven_last_stride_then_an_actual_visit() {
	let out = run(r#"
		local function height(x) return 16 + 0.7 * x end
		nav.Compat.GetPlayerUnitPosition = function()
			local p = nav.player
			return p.wx, p.wy, height(p.wx), p.c
		end
		local answer
		N.Path = {
			Find = function(c, from, to, callback)
				answer = function() callback({ from, to }, 20, {}) end
				return { map = c }
			end,
			-- This test slope has one measured strip. There is no proof beside it.
			FootprintDrySight = function(c, x, y, z, gx, gy, gz)
				return c == 0 and x >= 15 and x < gx and y == 0 and gy == 0
					and gx == 20 and z == height(x) and gz == height(gx)
			end,
		}
		local m, x, y = nav.mapPoint(20, 0)
		N.SetTarget(m, x, y, "Top of the slope", nil, nil, height(20))
		N.Sample()
		answer()
		local out = {}
		local function stand(x, y)
			nav.place(x, y)
			stub.advance(0.2)
			local state, _, _, dx, dy, measured = N.Sample()
			out[#out + 1] = {state, dx or false, dy or false, measured or false, A.ring:IsShown(), #stub.sounds}
		end
		stand(15.5, 0.5)  -- within the follower's horizontal reach, beside the proven strip
		stand(15.5, 0)    -- still outside the visit sphere, now one proven stride remains
		stand(16.5, 0)    -- actual XYZ within five yards
		emit(out)"#);
	assert_eq!(out, json!([["unmapped", false, false, false, false, 0], ["travel", 4.5, 0, true, false, 0], ["arrived", 3.5, 0, false, true, 1]]));
}

#[test]
fn a_near_walk_probe_measures_only_a_complete_path_to_the_requested_floor() {
	let out = run(r#"
		nav.Compat.GetPlayerUnitPosition = function() return 0, 0, 12, 0 end
		local request, calls
		N.Path = { Find = function(_, from, to, answer)
			calls = calls + 1
			request = { from = from, to = to, answer = answer }
			return request
		end }
		local out = {}
		local function probe()
			calls = 0
			N.walk.Probe(0, 0, 0, 20, 0, 14, function(yards)
				out[#out + 1] = { yards, calls }
			end)
		end
		local start, goal = { x = 0, y = 0, z = 12 }, { x = 20, y = 0, z = 14 }
		probe()
		request.answer(nil, "no safe walking route", {})
		-- (no policy said no: asked once more without the goal's height, #2270; that one fails too)
		request.answer(nil, "no safe walking route", {})
		probe()
		request.answer({start, goal}, 20, { reached = goal })
		probe()
		request.answer({start, { x = 20, y = 0, z = 5 }}, 20, {})
		probe()
		request.answer({start, { x = 10, y = 0, z = 14 }}, 10, {})
		probe()
		request.answer(nil, "unreachable", {})
		probe()
		request.answer({ { x = 0, y = 0, z = 20 }, goal }, 20, {})
		probe()
		out[#out + 1] = { request.from.z, request.to.z }
		request.answer({ start, { x = 0, y = 15, z = 12 }, goal }, 100, {})
		emit(out)"#);
	assert_eq!(out, json!([[false, 2], [false, 1], [false, 1], [false, 1], [false, 1], [false, 1], [12, 14], [40, 1]]));
}

#[test]
fn a_corpse_walk_probe_returns_the_checked_path_not_a_distance_or_a_substitute_floor() {
	let out = run(r#"
		local ghost, request, results = true, nil, {}
		UnitIsGhost = function() return ghost end
		N.Path = { Find = function(_, from, to, done, opts)
			request = { from = from, to = to, done = done, opts = opts }
			return request
		end }
		local start, bend, corpse = {x=0,y=0,z=9}, {x=0,y=15,z=9}, {x=20,y=0}
		local line = { start, bend, corpse }
		local function probe(z, goalZ)
			N.walk.Probe(0, 0, 0, 20, 0, goalZ, function(yards, _, _, path)
				results[#results+1] = { yards, path == line }
			end, true, z)
		end
		probe(9)
		local sent = { request.from.z, request.to.z == nil, request.opts.waterWalking }
		request.done(line, 40, {walkChecked=true})             -- unknown corpse floor stays unknown
		probe(9); request.done(line, 40, {})                   -- legacy distance only
		probe(nil); request.done(line, 40, {walkChecked=true}) -- no known starting floor
		probe(30); request.done(line, 40, {walkChecked=true})  -- same XY, other starting floor
		probe(9, 30); request.done(line, 40, {walkChecked=true})
		probe(9); request.done(line, 40, {walkChecked=true, reached=bend})
		probe(9); nav.level = nav.level + 1; request.done(line, 40, {walkChecked=true})
		probe(9); nav.faction = "Horde"; request.done(line, 40, {walkChecked=true})
		probe(9); ghost = false; request.done(line, 40, {walkChecked=true})
		probe(9); request.done(nil, "no safe walking route", {blockedReason="opposing-settlement"})
		emit({ sent, results })"#);
	assert_eq!(out, json!([[9, true, true], [[40, true], [40, false], [40, false], [false, false], [false, false], [false, false], [false, false], [false, false], [false, false], [false, false]]]));
}

#[test]
fn a_checked_corpse_detour_waits_for_its_live_bearing_and_keeps_the_ordinary_held_radius() {
	let out = run(r#"
		UnitIsGhost = function() return true end
		IsIndoors = function() return true end
		nav.Compat.GetPlayerUnitPosition = function() return nav.player.wx, nav.player.wy, 9, 0 end
		local request
		N.Path = { Find = function(_, from, to, done)
			request = { from = from, to = to, done = done }
			return request
		end }
		nav.useTravelWorld()
		nav.place(0, 0)
		local m, x, y = nav.mapPoint(200, 0)
		N.Hold(m, x, y, "Corpse")
		-- The planner has priced the detour; its separate live search is pending.
		local leg = N.travel.CurrentLeg()
		leg.corpseGround = true
		local state, _, angle = N.Sample()
		local pending = { state, angle == nil, #N.GetRouteGeometry().legs }
		request.done({ request.from, {x=0,y=80,z=9}, {x=200,y=80,z=9}, request.to }, 360, {walkChecked=true})
		local moved, _, _, dx, dy, measured = N.Sample()
		local clear = { moved, measured, dx == 0 and dy > 0, N.CanDrawGroundApproach(0,0,0,200,0), #N.GetRouteGeometry().legs[1].pts }
		nav.place(193, 0)
		emit({ pending, clear, N.Sample() == "arrived", N.IsHeld(), N.GetTarget().z == nil })"#);
	assert_eq!(out, json!([["routing", true, 0], ["travel", true, true, false, 4], true, true, true]));
}

#[test]
fn walking_measures_keep_stacked_origins_and_targets_separate() {
	let out = run(r#"
		local W = N.walk
		local places = { { wx = 600, wy = 0, z = 30, start = true },
			{ wx = 50, wy = 0, z = 10 }, { wx = 50, wy = 0, z = 30 } }
		-- Two flat decks with no stairs between them.
		N.Path = { FindMany = function(map, goal, points, done, opts)
			local costs, job = {}, { yards = {} }
			for i, p in ipairs(points) do
				local clear = p.z == goal.z and not N.danger.Blocked(map, p.x, p.y, goal.x, goal.y, opts.profile, opts.walkLevel)
				costs[i] = clear and math.abs(p.x - goal.x) or false
				job.yards[i] = costs[i]
				if clear then job.walkChecked = true end
			end
			done(costs, nil, job)
			return job
		end }
		W.Measure(0, 0, 0, false, places, 10)
		local low = W.Measured(0, 0, 0, false, 10)
		local newFloor = W.Measured(0, 0, 0, false, 30) == nil
		W.Measure(0, 0, 0, false, places, 30)
		local high = W.Measured(0, 0, 0, false, 30)
		emit({ newFloor, low(0, 50, 0, false, 10), low(0, 50, 0, false, 30),
			high(0, 50, 0, false, 10), high(0, 50, 0, false, 30),
			high(0, 600, 0, true, 30), high(0, 600, 0, true, 10) == nil,
			high(0, 600, 0, true) == nil, W.Measured(0, 0, 0, false) == nil })"#);
	assert_eq!(out, json!([true, 50, false, false, 50, 600, true, true, true]));
}

#[test]
fn a_walk_measure_deferred_in_combat_starts_with_the_current_policy_and_goal_floor() {
	let out = run(r#"
		local W = N.walk
		local m, x, y = nav.mapPoint(600, 0)
		N.SetTarget(m, x, y, "Upper deck", nil, nil, 30)
		local c, gx, gy, gz = N.GetTargetWorld()
		local calls, profile, level, floor = 0
		N.Path = { FindMany = function(_, from, _, _, opts)
			calls, profile, level, floor = calls + 1, opts.profile, opts.walkLevel, from.z
			return {}
		end }
		stub.inCombat = true
		W.Measure(c, gx, gy, false, { { wx = 0, wy = 0, start = true }, { wx = 50, wy = 0 } }, gz)
		local queued = calls == 0
		nav.faction, nav.level = "Horde", 27
		stub.inCombat = false
		W:Refresh()
		emit({ queued, calls, profile, level, floor })"#);
	assert_eq!(out, json!([true, 1, "Horde", 27, 30]));
}

// Next clicked again and again (or hand-ins one after another): each new target cut the running measure short and
// started its own batch, a few slices each, thrown away at the next click. A target that cuts a measure short now
// waits until the targets have held still Walk.measureQuiet seconds; the plan keeps its estimates meanwhile, and only
// the last target is measured. A target that cuts nothing short is measured at once, as before.
#[test]
fn targets_changing_fast_measure_only_the_last_one_and_a_single_target_at_once() {
	let out = run(r#"
		local W = N.walk
		local places = { { wx = 0, wy = 0, start = true }, { wx = 50, wy = 0 } }
		local asks, cancels, done = {}, 0, nil
		N.Path = { FindMany = function(_, from, _, cb) asks[#asks + 1], done = from.x, cb return {} end, Cancel = function() cancels = cancels + 1 end }
		local function click(wx)
			target(wx, 0)
			local c, gx, gy = N.GetTargetWorld()
			W.Measure(c, gx, gy, false, places)
			return gx
		end
		click(600)
		local single = #asks
		local last
		for i = 1, 4 do
			stub.advance(0.1)
			last = click(600 + i * 100)
		end
		local during = #asks
		stub.advance(0.6)
		local after = #asks
		-- The last one's measure lands; the next click cuts nothing short and is measured at once.
		stub.advance(2)
		done({ 50, 40 }, nil, { yards = { 50, 40 } })
		click(2000)
		emit({ single, during, after, asks[after] == last, cancels, #asks - after })"#);
	assert_eq!(out, json!([1, 1, 2, true, 1, 1]), "one batch for the first target, none while the targets change, one for the last");
}

#[test]
fn an_empty_walking_batch_is_not_a_refusal_and_does_not_ask_or_replan_again() {
	let out = run(r#"
		target(600, 0)
		local c, gx, gy = N.GetTargetWorld()
		local asks, refreshes, done = 0, 0, nil
		local places = {{wx=0,wy=0,start=true},{wx=50,wy=0}}
		N.Path = {FindMany = function(_, _, _, cb) asks, done = asks + 1, cb; return {} end}
		N.travel.Remeasured = function() refreshes = refreshes + 1 end
		N.walk.Measure(c, gx, gy, false, places)
		done(nil, "unsupported", {})
		local cost = N.walk.Measured(c, gx, gy, false)
		N.walk.Measure(c, gx, gy, false, places)
		emit({ asks, refreshes, cost(c, 0, 0, true) == nil, cost(c, 50, 0, false) == nil })"#);
	assert_eq!(out, json!([1, 0, true, true]));
}

// Main, 2026-11-21, Fitz: "go back to our original danger pathing": a guard post on the walk refuses nothing; the walk,
// the flight and the landing stay as they are (0.4.2: "unsafe", no line to the flight master).
#[test]
fn a_guard_post_on_the_ground_approach_refuses_nothing_and_leaves_the_flight_and_landing_intact() {
	let out = run_compass(
		r#"
		local hubs = N.danger.hubBins[0].Alliance
		nav.place(0, 0)
		hubs[0] = nav.groundDisk(0, 55, 6)
		target(0, 766)
		local direct = { N.Sample(), #N.GetRouteGeometry().legs }
		hubs[0] = nil
		nav.useTravelWorld()
		Polestar.CharState().flags.taxi = { [1] = true, [2] = true }
		nav.place(0, 600)
		target(0, -780)
		local function pathCounts()
			local legs = N.GetRouteGeometry().legs
			local counts = {}
			for i, leg in ipairs(legs) do counts[i] = { leg.kind, #leg.pts } end
			return counts
		end
		local before = pathCounts()
		-- The itinerary is in place. Refuse just the live approach to the flight master.
		hubs[5] = nav.groundDisk(0, 670, 6)
		local refused = N.Sample()
		local after = pathCounts()
		local _, ci = N.GetRoute()
		-- Reading the map must not advance the flight, even at its boarding spot.
		nav.place(0, 790)
		pathCounts()
		local _, still = N.GetRoute()
		nav.place(0, 600)
		hubs[5] = nil
		local clear = N.Sample()
		emit({ direct, before, refused, after, still == ci, clear, pathCounts() })"#,
	);
	let full = json!([["walk", 2], ["flight", 2], ["walk", 2]]);
	assert_eq!(out, json!([["travel", 1], full, "travel", full, true, "travel", full]));
}

// The player's arrow colours, with Theme loaded: the arrow wears its own colour far away and the near colour
// on arrival (both styles, the ring), the target's pin follows the arrow live, and a colour too dark to read
// as the arrow's text is lifted for the text alone.
// The catch-up (CATCH_UP from the guide window): an hourglass in the dial's place that turns over, the dial
// and its text hidden; the arrow comes back.
#[test]
fn during_the_catch_up_the_arrow_shows_an_hourglass_turning_over_then_comes_back() {
	let out = themed_compass(
		r#"
		local function tex(t) return (t:GetTexture() or ""):match("([^\\]+)$") end
		target(300, 400)
		stub.advance(0.2)
		Polestar.Fire("CATCH_UP", true)
		local busy = { glass = A.glass:IsShown(), dial = A.dial:GetAlpha(), text = A.distText:GetAlpha(), tex = tex(A.glassBody), sand = tex(A.glassSand), busy = A.IsBusy() }
		stub.advance(0.3)
		local upright = A.glassBody:GetRotation()
		stub.advance(0.35)
		local turning = A.glassBody:GetRotation()
		Polestar.Fire("CATCH_UP", false)
		emit({ busy = busy, upright = upright, turning = turning, after = { glass = A.glass:IsShown(), dial = A.dial:GetAlpha(), text = A.distText:GetAlpha(), busy = A.IsBusy() } })"#,
	);
	assert_eq!(out["busy"], json!({ "glass": true, "dial": 0, "text": 0, "tex": "hourglass", "sand": "hourglass-sand", "busy": true }));
	assert_eq!(out["upright"], 0, "upright first");
	let turning = num(&out["turning"]);
	assert!(turning > 0.0 && turning < PI, "then turning over ({turning})");
	assert_eq!(out["after"], json!({ "glass": false, "dial": 1, "text": 1, "busy": false }));
}

#[test]
fn the_skins_darts_the_skin_s_arrow_by_default_accent_far_and_arrival_green_within_40_m_hearth_s_ember_the_game_looks_their_own_then_the_ring_and_the_check() {
	let out = themed_compass(
		r#"
		local function rgb(t) local r, g, b = t:GetVertexColor() return { r, g, b } end
		local function tex(t) return (t:GetTexture() or ""):match("([^\\]+)$") end
		local out = {}
		target(300, 400)
		stub.advance(0.2)
		out.house = A.GetStyle()
		Polestar.Set("ui.skin", "halo")
		stub.advance(0.2)
		out.halo = { style = A.GetStyle(), dart = A.dart:IsShown(), sheet = A.sheet:IsShown(), tint = rgb(A.dart), edge = rgb(A.dartEdge) }
		nav.place(300, 360)                -- 40 yd away: inside 40 m
		stub.advance(0.2)
		out.haloNear = { tint = rgb(A.dart), edge = rgb(A.dartEdge) }
		Polestar.Set("ui.skin", "hearth")
		nav.place(300, 0)
		stub.advance(0.2)
		out.bliz = { style = A.GetStyle(), tex = tex(A.dart), tint = rgb(A.dart), edge = rgb(A.dartEdge) }
		-- The game's looks draw Hearth's design with their own dart (WoW Forever's: its quest arrow, redrawn at 128 px), in its own colours.
		Polestar.Theme._testShowHidden = true
		Polestar.Set("ui.skin", "forever")
		stub.advance(0.2)
		out.lookFar = { style = A.GetStyle(), tex = tex(A.dart), tint = rgb(A.dart), edge = A.dartEdge:IsShown() }
		Polestar.Set("ui.skin", "hearth")
		stub.advance(0.2)
		nav.place(300, 360)
		stub.advance(0.2)
		out.blizNear = { tex = tex(A.dart), tint = rgb(A.dart) }
		nav.place(300, 398)                -- arrive
		stub.advance(0.2)
		out.arrived = { mode = A.GetMode(), ring = A.skinRing:IsShown(), houseRing = A.ring:IsShown(), check = A.skinCheck:IsShown(), dart = A.dart:IsShown() }
		stub.advance(0.7)
		out.checked = A.skinCheck:IsShown()
		Polestar.Set("nav.arrowStyle", "flat")
		out.flat = A.GetStyle()
		Polestar.Set("nav.arrowStyle", "skin")
		out.looks = {}
		for _, k in ipairs({ "forever", "blizzard", "classic" }) do
			Polestar.Set("ui.skin", k)
			out.looks[#out.looks + 1] = A.GetStyle()
		end
		emit(out)"#,
	);
	assert_eq!(out["house"], "3d");
	let mut halo = out["halo"].clone();
	halo["tint"] = r3(&out["halo"]["tint"]);
	halo["edge"] = r3(&out["halo"]["edge"]);
	assert_eq!(halo, json!({ "style": "halo", "dart": true, "sheet": false, "tint": [1, 0.82, 0], "edge": [0.09, 0.075, 0.055] }), "Halo: the gold dart #FFD100, edged #17130E");
	assert_eq!(r3(&out["haloNear"]["tint"]), json!([0.373, 0.816, 0.408]), "within 40 m: the arrival green #5FD068");
	assert_eq!(r3(&out["haloNear"]["edge"]), json!([0.043, 0.102, 0.047]));
	let mut bliz = out["bliz"].clone();
	bliz["tint"] = r3(&out["bliz"]["tint"]);
	bliz["edge"] = r3(&out["bliz"]["edge"]);
	assert_eq!(bliz, json!({ "style": "hearth", "tex": "dart", "tint": [1, 0.58, 0.251], "edge": [0.165, 0.102, 0] }), "Hearth: its own dart in the ember accent #FF9440, edged #2A1A00");
	assert_eq!(
		json!({ "style": out["lookFar"]["style"], "tex": out["lookFar"]["tex"], "tint": r3(&out["lookFar"]["tint"]), "edge": out["lookFar"]["edge"] }),
		json!({ "style": "hearth", "tex": "dart-forever", "tint": [1, 1, 1], "edge": false }),
		"the game's looks: their own dart, in its own colours, no edge"
	);
	assert_eq!(
		json!({ "tex": out["blizNear"]["tex"], "tint": r3(&out["blizNear"]["tint"]) }),
		json!({ "tex": "dart", "tint": [0.561, 0.839, 0.431] }),
		"up close: Hearth's arrival leaf green #8FD66E"
	);
	assert_eq!(out["arrived"], json!({ "mode": "arrived", "ring": true, "houseRing": false, "check": false, "dart": false }));
	assert_eq!(out["checked"], true, "the check follows the ring");
	assert_eq!(out["flat"], "flat", "a style picked by hand stays");
	assert_eq!(out["looks"], json!(["hearth", "hearth", "hearth"]), "the game's looks draw Hearth's design");
}

// Skin API 2: a skin's own dart and its edge (media.dart, media.dartEdge) stand in for Polestar's in the skin
// arrow styles, tinted like the house dart (never the baked gold, even on a game look's base); the next skin's dart
// is its own again (WoW Forever's quest arrow, redrawn, with no edge).
#[test]
fn a_skin_s_own_dart_and_edge_stand_in_for_polestar_s_tinted_never_the_baked_gold() {
	let out = themed_compass(
		r#"
		local function rgb(t) local r, g, b = t:GetVertexColor() return { r, g, b } end
		local function tex(t) return (t:GetTexture() or ""):match("([^\\]+)$") end
		local ok, why = Polestar.Theme.RegisterSkin("darts", { name = "Darts", addon = "Test", base = "forever",
			media = { dart = "Interface\\AddOns\\Test\\my-dart", dartEdge = "Interface\\AddOns\\Test\\my-edge" } })
		target(300, 400)
		stub.advance(0.2)
		Polestar.Set("ui.skin", "darts")
		nav.place(300, 0)
		stub.advance(0.2)
		local far = { ok = ok, style = A.GetStyle(), tex = tex(A.dart), edge = tex(A.dartEdge), white = table.concat(rgb(A.dart), ",") == "1,1,1" }
		Polestar.Set("ui.skin", "forever")
		stub.advance(0.2)
		emit({ far = far, back = { tex = tex(A.dart), edge = A.dartEdge:IsShown() } })"#,
	);
	assert_eq!(out["far"], json!({ "ok": true, "style": "hearth", "tex": "my-dart", "edge": "my-edge", "white": false }));
	assert_eq!(out["back"], json!({ "tex": "dart-forever", "edge": false }));
}

// The game's looks draw their own waypoint arrow and map pins, through the parts a skin addon gives (Skin API 2's
// media, read by Theme.SkinMedia; Theme/Looks/Parts.lua): Classic the world map's arrow (the vanilla silver arrow,
// the client's sharpest) and the minimap's dark disc, WoW Forever its quest arrow (redrawn at 128 px: the client's is a
// small icon, soft drawn up, #3064) and the campaign quest's shield, Blizzard Polestar's own dart in the damage meter's
// light grey (its accent), edged in its black, and the quest
// marker. The client's darts show in their own colours with no edge while far; every dart is tinted up close and in
// the player's own arrow colour. Every look's dart points straight up, as Polestar's does, so each turns by the
// heading alone, with no offset of its own (up, a quarter right, right). The client's art sits in a margin of its
// own, so each of its parts is drawn larger than its square to show at Polestar's size. Polestar's own look, Hearth
// and a skin addon keep theirs: a skin on a game look's base draws its own parts, or Polestar's where it brings none.
#[test]
fn each_game_look_draws_its_own_arrow_and_map_pins_from_the_client_s_art_and_polestar_hearth_and_skin_addons_keep_theirs() {
	let out = themed_compass(
		r#"
		local function rgb(t) local r, g, b = t:GetVertexColor() return string.format("%.2f,%.2f,%.2f", r, g, b) end
		local function file(t) return (t:GetTexture() or ""):match("([^\\]+)$") end
		local function art(t) return t:GetAtlas() or file(t) end
		local function look()
			local pin = targetPin()
			local w, h = A.dart:GetSize()
			local mw = pin.medal:GetSize()
			return { style = A.GetStyle(), dart = file(A.dart), dartAtlas = A.dart:GetAtlas() or false, tint = rgb(A.dart),
				edge = A.dartEdge:IsShown(), edgeTint = rgb(A.dartEdge), medal = file(pin.medal), medalAtlas = pin.medal:GetAtlas() or false,
				size = string.format("%.1fx%.1f", w, h), medalScale = string.format("%.2f", mw / pin.medalPx) }
		end
		local out = {}
		target(300, 400)
		stub.advance(0.2)
		out.polestar = look()
		Polestar.Theme._testShowHidden = true
		for _, k in ipairs({ "hearth", "blizzard", "classic", "forever" }) do -- the files first: see the turn below
			Polestar.Set("ui.skin", k)
			stub.advance(0.2)
			out[k] = look()
		end
		nav.place(300, 360) -- inside 40 m
		stub.advance(0.2)
		out.near = look()
		nav.place(300, 0)
		Polestar.Set("nav.arrowColor", { 0.2, 0.6, 1 })
		stub.advance(0.2)
		out.own = look()
		Polestar.Set("nav.arrowColor", nil)
		-- The turn: a sandbox dial (the arrow's own paint, on the arrow's own frame) at three headings, each look's
		-- dart against Polestar's (the files first: the stub's SetTexture leaves an atlas set before it standing).
		local d, lk = A.BuildDial(PolestarNavArrow), A.ReadLook({})
		out.turn = {}
		for _, k in ipairs({ "polestar", "blizzard", "forever", "classic" }) do
			Polestar.Set("ui.skin", k)
			stub.advance(0.2)
			local off = {}
			for _, a in ipairs({ 0, -math.pi / 4, -math.pi / 2 }) do
				A.PaintDial(d, lk, "hearth", "travel", a, 500)
				off[#off + 1] = string.format("%.4f", d.dart:GetRotation() - a)
			end
			out.turn[k] = art(d.dart) .. " " .. table.concat(off, " ")
		end
		local T = Polestar.Theme
		local ok1 = T.RegisterSkin("darts", { name = "Darts", addon = "Test", base = "classic", media = { dart = "Interface\\AddOns\\Test\\my-dart" } })
		local ok2 = T.RegisterSkin("plain", { name = "Plain", addon = "Test", base = "blizzard" })
		out.ok = { ok1, ok2 }
		for _, k in ipairs({ "darts", "plain", "polestar" }) do
			Polestar.Set("ui.skin", k)
			stub.advance(0.2)
			out[k .. "After"] = look()
		end
		emit(out)"#,
	);
	let pick = |k: &str, keys: &[&str]| -> Value { keys.iter().map(|f| ((*f).to_string(), out[k][*f].clone())).collect::<serde_json::Map<_, _>>().into() };
	const WHITE: &str = "1.00,1.00,1.00";
	assert_eq!(pick("polestar", &["style", "medal", "medalScale"]), json!({ "style": "3d", "medal": "medallion-polestar", "medalScale": "1.00" }), "Polestar's own look");
	assert_eq!(
		pick("hearth", &["style", "dart", "tint", "edge", "edgeTint", "medal", "size", "medalScale"]),
		json!({ "style": "hearth", "dart": "dart", "tint": "1.00,0.58,0.25", "edge": true, "edgeTint": "0.17,0.10,0.00", "medal": "medallion-hearth", "size": "54.0x54.0", "medalScale": "1.00" }),
		"Hearth keeps its ember dart, its brown edge and its own medallion"
	);
	assert_eq!(
		pick("classic", &["style", "dartAtlas", "tint", "edge", "medal", "size", "medalScale"]),
		json!({ "style": "hearth", "dartAtlas": "UI-WorldMapArrow", "tint": WHITE, "edge": false, "medal": "UI-Minimap-Background", "size": "59.4x59.4", "medalScale": "1.00" }),
		"Classic: the world map's arrow at 64 px (1.1 times the square) and the minimap's dark disc"
	);
	assert_eq!(
		pick("forever", &["dart", "tint", "edge", "medalAtlas", "size", "medalScale"]),
		json!({ "dart": "dart-forever", "tint": WHITE, "edge": false, "medalAtlas": "UI-QuestPoiCampaign-QuestNumber", "size": "54.0x54.0", "medalScale": "1.35" }),
		"WoW Forever: its quest arrow redrawn at Polestar's size (#3064: the client's, drawn 1.3 times up, was soft) and the campaign quest's shield, drawn larger"
	);
	assert_eq!(
		pick("blizzard", &["style", "dart", "tint", "edge", "edgeTint", "medalAtlas", "size", "medalScale"]),
		json!({ "style": "hearth", "dart": "dart", "tint": "0.85,0.85,0.85", "edge": true, "edgeTint": "0.08,0.08,0.08", "medalAtlas": "UI-QuestPoi-QuestNumber", "size": "54.0x54.0", "medalScale": "1.55" }),
		"Blizzard: Polestar's dart in the meter's light grey, edged in its black, at its own size, and the quest marker, drawn larger"
	);
	assert_eq!(
		out["turn"],
		json!({
			"polestar": "dart-gold 0.0000 0.0000 0.0000",
			"blizzard": "dart 0.0000 0.0000 0.0000",
			"forever": "dart-forever 0.0000 0.0000 0.0000",
			"classic": "UI-WorldMapArrow 0.0000 0.0000 0.0000"
		}),
		"each look's dart turns by the heading alone, as Polestar's: no offset of its own"
	);
	assert_eq!(out["near"]["dart"], "dart-forever");
	assert_ne!(out["near"]["tint"], WHITE, "up close the look's dart takes the arrival colour");
	assert_eq!(out["own"]["tint"], "0.20,0.60,1.00", "and the player's own arrow colour");
	assert_eq!(out["ok"], json!([true, true]));
	assert_eq!(
		pick("dartsAfter", &["dart", "edge", "medal", "size"]),
		json!({ "dart": "my-dart", "edge": true, "medal": "medallion-hearth", "size": "54.0x54.0" }),
		"a skin addon on Classic's base: its own dart in the square, tinted, edged"
	);
	assert_ne!(out["dartsAfter"]["tint"], WHITE);
	assert_eq!(
		pick("plainAfter", &["dart", "tint", "edge", "edgeTint", "medal", "size", "medalScale"]),
		json!({ "dart": "dart-gold", "tint": WHITE, "edge": true, "edgeTint": "0.17,0.10,0.00", "medal": "medallion-hearth", "size": "54.0x54.0", "medalScale": "1.00" }),
		"one bringing none on Blizzard's base: Polestar's gold dart, its edge and medallion at their own size, as before"
	);
	assert_eq!(pick("polestarAfter", &["style", "medal", "medalScale"]), json!({ "style": "3d", "medal": "medallion-polestar", "medalScale": "1.00" }));
}

// Skin API 2's arrow and pin tokens and masks: a skin's glow token lights the flat arrow's glow and the arrival
// halo (the player's own ring colour still wins there); its pinRing and pinFill colour the Polestar pin's rim and
// fill where neither the pin nor the player gives one (nav.medalColor still wins), and its pinFill / pinRim masks
// stand in for the pin's disc and rim art; Polestar's own look takes them all back.
#[test]
fn a_skin_s_glow_and_pin_tokens_and_masks_reach_the_arrow_and_the_pins_under_the_player_s_own_colours() {
	let out = themed_compass(
		r##"
		local T = Polestar.Theme
		local function hex(r, g, b) return string.format("%02x%02x%02x", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5)) end
		local function rgb(t) return hex(t:GetVertexColor()) end
		local function tex(t) return (t:GetTexture() or ""):match("([^\\]+)$") end
		local ok, why = T.RegisterSkin("lamp", { name = "Lamp", addon = "Test", base = "polestar",
			tokens = { glow = "#ff8000", pinRing = "#00ff00", pinFill = "#0000ff" },
			media = { pinFill = "Interface\\AddOns\\Test\\square-fill", pinRim = "Interface\\AddOns\\Test\\square-rim" } })
		Polestar.Set("nav.arrowStyle", "flat")
		target(300, 400)
		stub.advance(0.2)
		Polestar.Set("ui.skin", "lamp")
		stub.advance(0.2)
		local f = CreateFrame("Frame")
		Pins.BuildLook(f)
		local function look() Pins.ApplyLook(f, { text = "2" }, 16) end
		look()
		local lamp = { ok = ok, why = why or false, glow = rgb(A.glow), fill = rgb(f.fill), rim = rgb(f.ring), fillTex = tex(f.fill),
			backTex = tex(f.back), rimTex = tex(f.ring) }
		Polestar.Set("nav.medalColor", { 1, 1, 1 })
		look()
		lamp.ownRim = rgb(f.ring)
		Polestar.Set("nav.medalColor", false)
		nav.place(299, 399)
		stub.advance(0.2)
		lamp.halo = rgb(A.halo)
		nav.place(300, 0)
		stub.advance(0.2)
		Polestar.Set("ui.skin", "polestar")
		stub.advance(0.2)
		look()
		emit({ lamp = lamp, back = { fill = rgb(f.fill), rim = rgb(f.ring), fillTex = tex(f.fill), rimTex = tex(f.ring),
			glowSkin = T.SkinToken("glow") ~= nil }, accent = hex(T.Accent()) })"##,
	);
	let lamp = &out["lamp"];
	assert_eq!(lamp["ok"], true, "{}", lamp["why"]);
	assert_eq!(lamp["glow"], "ff8000", "the flat arrow's glow in the skin's glow");
	assert_eq!(lamp["halo"], "ff8000", "the arrival halo too");
	assert_eq!((lamp["fill"].as_str(), lamp["rim"].as_str()), (Some("0000ff"), Some("00ff00")), "the pin's fill and rim in the skin's");
	assert_eq!((lamp["fillTex"].as_str(), lamp["backTex"].as_str(), lamp["rimTex"].as_str()), (Some("square-fill"), Some("square-fill"), Some("square-rim")));
	assert_eq!(lamp["ownRim"], "ffffff", "the player's medallion colour wins");
	let back = &out["back"];
	assert_eq!(back["fill"], out["accent"], "Polestar's pin in the accent again");
	assert_eq!((back["rim"].as_str(), back["fillTex"].as_str(), back["rimTex"].as_str()), (Some("ffffff"), Some("pin-fill"), Some("pin")));
	assert_eq!(back["glowSkin"], false);
}

#[test]
fn chosen_arrow_colours_far_and_near_both_styles_and_the_arrival_ring_the_target_pin_follows_dark_picks_stay_legible() {
	let out = themed_compass(
		r#"
		local T = Polestar.Theme
		local function rgb(t) local r, g, b = t:GetVertexColor() return { r, g, b } end
		Polestar.Set("nav.arrowColor", { 0.2, 0.45, 1 })
		Polestar.Set("nav.arrowNearColor", { 1, 0.4, 0.8 })
		target(300, 400)
		stub.advance(0.2)
		local out = { far3d = rgb(A.sheet), pinFar = rgb(targetPin().edge) }
		Polestar.Set("nav.arrowStyle", "flat")
		out.farFlat = rgb(A.body)
		nav.place(299, 399)
		stub.advance(0.2)
		out.mode, out.ring = A.GetMode(), rgb(A.ring)
		local r, g, b = A.distText:GetTextColor()
		out.arrivedText, out.nearText = { r, g, b }, { T.Color("arrowNearText") }
		out.arrivedContrast = T.Contrast(out.arrivedText, T.LightestGround())
		Polestar.Set("nav.arrowColor", { 0.9, 0.3, 0.1 })
		stub.advance(0.1)
		out.pinLive = rgb(targetPin().edge)
		-- A navy pick: the arrow keeps it, the text that wears it is lifted.
		Polestar.Set("nav.arrowNearColor", { 0.05, 0.05, 0.2 })
		local dark = { T.Color("arrowNear") }
		local text = { T.Color("arrowNearText") }
		out.darkKept = { dark[1], dark[2], dark[3] }
		out.darkContrast = T.Contrast(text, T.LightestGround())
		Polestar.Set("nav.arrowNearColor", { 0.95, 0.95, 0.85 })
		local light = { T.Color("arrowNearText") }
		out.lightText = { light[1], light[2], light[3] }
		Polestar.Set("nav.arrowColor", nil)
		Polestar.Set("nav.arrowNearColor", nil)
		out.resetFar, out.resetNear, out.accent, out.success = { T.Color("arrow") }, { T.Color("arrowNear") }, { T.Accent() }, { T.Color("success") }
		emit(out)"#,
	);
	assert_eq!(r3(&out["far3d"]), json!([0.2, 0.45, 1]), "the 3D arrow wears its own colour far away");
	assert_eq!(r3(&out["farFlat"]), json!([0.2, 0.45, 1]), "so does the flat arrow");
	assert_eq!(r3(&out["pinFar"]), json!([0.2, 0.45, 1]), "the target pin follows the arrow");
	assert_eq!(out["mode"], "arrived");
	assert_eq!(r3(&out["ring"]), json!([1, 0.4, 0.8]), "the arrival ring wears the near colour");
	assert_eq!(r3(&out["arrivedText"]), r3(&out["nearText"]), "\"Arrived\" wears the near colour's legible form");
	let arrived_contrast = num(&out["arrivedContrast"]);
	assert!(arrived_contrast >= 4.5 - 1e-6, "\"Arrived\" reads at {arrived_contrast:.2}:1");
	assert_eq!(r3(&out["pinLive"]), json!([0.9, 0.3, 0.1]), "the pin repaints live");
	assert_eq!(r3(&out["darkKept"]), json!([0.05, 0.05, 0.2]), "the arrow keeps a dark pick");
	let dark_contrast = num(&out["darkContrast"]);
	assert!(dark_contrast >= 4.5, "its text is lifted to {dark_contrast:.2}:1");
	assert_eq!(r3(&out["lightText"]), json!([0.95, 0.95, 0.85]), "a light pick is left alone");
	assert_eq!(r3(&out["resetFar"]), r3(&out["accent"]), "reset: the accent again");
	assert_eq!(r3(&out["resetNear"]), r3(&out["success"]), "reset: success again");
}

#[test]
fn an_area_target_is_arrived_anywhere_inside_it_shows_the_distance_to_its_edge_outside_and_draws_its_area_under_the_target_pin() {
	let out = run_compass(
		r#"
		WorldMapFrame.Child:SetSize(1000, 1000)
		local seen = {}
		local function snap()
			seen[#seen + 1] = { A.GetMode(), A.distText:GetText(), A.labelText:GetText(), math.floor(N.GetDistance() + 0.5) }
		end
		nav.setWaypoint(wp(200, 0, "Kill Bristlebacks", { kind = "kill", area = 60 }))
		stub.advance(0.2); snap()                     -- 200 yd from the centre: 140 to the edge
		nav.place(150, 0); stub.advance(0.2); snap()  -- 50 from the centre: inside
		nav.place(260, 0); stub.advance(0.2); snap()  -- 60 on the far side: on the edge
		nav.place(125, 0); stub.advance(0.2); snap()  -- 75: 15 past the edge, still arrived on open ground (#3828)
		nav.place(65, 0); stub.advance(0.2); snap()   -- 135: 75 past the edge, past Nav.NEAR_LINE: on the way again
		nav.showWorldMap(9000)
		local areas = nav.pins("areas")
		local r = { seen = seen, areas = #areas }
		r.size = math.floor(areas[1].width + 0.5)
		r.at = { nav.worldPoint(areas[1]) }
		for _, pin in ipairs(nav.pins()) do
			if pin.data.layer.name == "nav.target" then r.pin = { nav.worldPoint(pin) } end
		end
		nav.setWaypoint(wp(100, 0, "A point"))
		r.pointAreas = #nav.pins("areas")
		emit(r)"#,
	);
	assert_eq!(
		out["seen"],
		json!([
			["travel", "140 yd", "Kill Bristlebacks", 140],
			["arrived", "Arrived", "Kill Bristlebacks", 0],
			["arrived", "Arrived", "Kill Bristlebacks", 0],
			["arrived", "Arrived", "Kill Bristlebacks", 15],
			["travel", "75 yd", "Kill Bristlebacks", 75]
		])
	);
	assert_eq!(out["areas"], 1);
	assert_eq!(out["size"], 60, "diameter: 2 x 60 yd = 6 % of a 1000 px canvas");
	assert_eq!(out["at"], out["pin"], "the disc sits under the target pin");
	assert_eq!(out["pointAreas"], 0, "a point target draws no disc");
}

// An area objective's waypoint with three spots at world (200, 0), (0, 300) and (-200, 0), the first one
// current; the stub Engine's CycleSpot records calls and moves the waypoint as the real one does.
const SEARCH: &str = r#"
local spotsAt = { { 200, 0 }, { 0, 300 }, { -200, 0 } }
local spots = {}
for i, p in ipairs(spotsAt) do
	local _, x, y = nav.mapPoint(p[1], p[2])
	spots[i] = { x = x, y = y, r = 60, n = 2 }
end
local cycled = {}
local function searchWp(i)
	return wp(spotsAt[i][1], spotsAt[i][2], "Collect Raptor Head", { kind = "collect", area = 60, search = true, spots = spots, spot = i })
end
function nav.Engine.CycleSpot(step, goal, index)
	cycled[#cycled + 1] = { step, goal, index or 0 }
	local i = index or (nav.engine.waypoint.spot % #spots + 1)
	nav.setWaypoint(searchWp(i))
	return i
end
"#;

#[test]
fn an_area_objective_never_says_arrived_inside_a_spot_the_arrow_says_to_search_here_and_how_to_move_on() {
	let out = run_compass(
		&[
			SEARCH,
			r#"
		local seen = {}
		local function snap()
			seen[#seen + 1] = { A.GetMode(), A.distText:GetText(), A.labelText:GetText(), A.etaText:IsShown() and A.etaText:GetText() or false, A.ring:IsShown() }
		end
		nav.setWaypoint(searchWp(1))
		stub.advance(0.2); snap()                      -- 200 yd out: travelling
		nav.place(170, 0); stub.advance(0.2); snap()   -- inside the spot
		emit(seen)"#,
		]
		.concat(),
	);
	assert_eq!(out, json!([["travel", "140 yd", "Collect Raptor Head", false, false], ["search", "Search here", "Collect Raptor Head", "Click the arrow for the next spot", true]]));
}

// #3828 (flep): "if it's a big area to farm mobs for a quest, it keeps re-appearing when I move a bit away from the
// actual point". Arrived in a kill goal's spawn area, the arrow stays down while the player stays within
// Nav.NEAR_LINE (60) yards of the area on open ground, the area where no route line is drawn either (#3690), also
// when the goal moves on to another of its spawn areas there, with no second chime. It comes back on leaving that
// ground or on a new goal; indoors, as before, a few yards past the area's edge.
#[test]
fn arrived_in_a_kill_area_the_arrow_stays_down_while_the_player_stays_near_it_on_open_ground() {
	let out = run_compass(
		r#"
		local function kill(wx, wy, extra)
			local t = { kind = "kill", area = 40, quest = 7 }
			for k, v in pairs(extra or {}) do t[k] = v end
			return wp(wx, wy, "Kill Boar", t)
		end
		local seen = {}
		local function snap(what) seen[#seen + 1] = { what, A.GetMode(), #stub.sounds } end
		nav.setWaypoint(kill(200, 0))
		stub.advance(0.2); snap("on the way")
		nav.place(170, 0); stub.advance(0.2); snap("in the area")
		nav.place(110, 0); stub.advance(0.2); snap("50 yd out")
		nav.setWaypoint(kill(150, 60, { spot = 2 }))
		stub.advance(0.2); snap("its next area, 32 yd off")
		nav.place(110, -80); stub.advance(0.2); snap("100 yd off")
		nav.place(150, 60); stub.advance(0.2); snap("in that area")
		nav.place(110, 0); stub.advance(0.2); snap("32 yd out")
		nav.setWaypoint(kill(150, 60, { goalIndex = 2, quest = 8 }))
		stub.advance(0.2); snap("a new goal")
		IsIndoors = function() return true end
		nav.place(150, 60); stub.advance(0.2); snap("indoors, in it")
		nav.place(150, 0); stub.advance(0.2); snap("indoors, 20 yd out")
		emit(seen)"#,
	);
	assert_eq!(
		out,
		json!([
			["on the way", "travel", 0],
			["in the area", "arrived", 1],
			["50 yd out", "arrived", 1],
			["its next area, 32 yd off", "arrived", 1],
			["100 yd off", "travel", 1],
			["in that area", "arrived", 2],
			["32 yd out", "arrived", 2],
			["a new goal", "travel", 2],
			["indoors, in it", "arrived", 3],
			["indoors, 20 yd out", "travel", 3]
		])
	);
}

#[test]
fn clicking_an_area_objective_s_arrow_moves_to_the_next_spot_a_drag_only_moves_the_arrow() {
	let out = run(&[
		SEARCH,
		r#"
		nav.setWaypoint(searchWp(1))
		stub.advance(0.2)
		local f = A.frame
		local function click()
			stub.RunScript(f, "OnMouseDown", "LeftButton")
			stub.RunScript(f, "OnMouseUp", "LeftButton")
		end
		local r = {}
		click()
		r.afterClick = { #cycled, N.GetTarget().spot }
		stub.RunScript(f, "OnMouseDown", "LeftButton")
		stub.RunScript(f, "OnDragStart")
		stub.RunScript(f, "OnDragStop")
		stub.RunScript(f, "OnMouseUp", "LeftButton")
		r.afterDrag = { #cycled, N.GetTarget().spot }
		target(50, 50)                                  -- a plain point: clicks do nothing
		click()
		r.plain = #cycled
		emit(r)"#,
	]
	.concat());
	assert_eq!(out, json!({ "afterClick": [1, 2], "afterDrag": [1, 2], "plain": 1 }));
}

#[test]
fn the_world_map_marks_every_other_spot_of_an_area_objective_clicking_one_searches_there_next() {
	let out = run(&[
		SEARCH,
		r#"
		nav.setWaypoint(searchWp(1))
		nav.showWorldMap(9000)
		local r = { marks = {} }
		local marks = {}
		for _, pin in ipairs(nav.pins()) do
			if pin.data.layer.name == "nav.spots" then
				marks[#marks + 1] = pin
				r.marks[#r.marks + 1] = { pin.data.x / 100, pin.data.y / 100, nav.tooltipOf(pin)[2] }
			end
		end
		nav.click(marks[2], "LeftButton")
		r.cycled = cycled[1]
		r.spot = N.GetTarget().spot
		local after = 0
		for _, pin in ipairs(nav.pins()) do if pin.data.layer.name == "nav.spots" then after = after + 1 end end
		r.after = after
		Polestar.Set("nav.worldPins", false)
		r.off = #nav.pins()
		emit(r)"#,
	]
	.concat());
	assert_eq!(out["marks"], json!([[0.35, 0.5, "Spot 2 of 3"], [0.5, 0.6, "Spot 3 of 3"]]));
	assert_eq!(out["cycled"], json!([1, 1, 3]));
	assert_eq!(out["spot"], 3);
	assert_eq!(out["after"], 2, "marks rebuilt around the new spot");
	assert_eq!(out["off"], 0);
}

// The target's other spots are a dense layer (Pins' `dense`): a continent's map shows the target and not every spot,
// the zone's map shows them all.
#[test]
fn a_continent_map_shows_the_target_and_not_every_other_spot_of_an_area_objective() {
	let out = run(&[
		SEARCH,
		r#"
		nav.maps[9010] = { c = 0, top = 3000, bottom = -3000, left = 3000, right = -3000, name = "Mainland" }
		nav.setWaypoint(searchWp(1))
		C_Map.GetMapInfo = function(map) return { mapID = map, mapType = map == 9010 and 2 or 3 } end
		local function layers()
			local names = {}
			for _, pin in ipairs(nav.pins()) do names[#names + 1] = pin.data.layer.name end
			table.sort(names)
			return table.concat(names, " ")
		end
		nav.showWorldMap(9010)
		local r = { continent = layers() }
		nav.showWorldMap(9000)
		r.zone = layers()
		emit(r)"#,
	]
	.concat());
	assert_eq!(out, json!({ "continent": "nav.target", "zone": "nav.spots nav.spots nav.target" }));
}

#[test]
fn the_other_places_a_target_spawns_are_marked_fainter_and_smaller_and_say_so() {
	let out = run(&[
		SEARCH,
		r#"
		spots[3].alt = true
		nav.setWaypoint(searchWp(1))
		nav.showWorldMap(9000)
		local marks = {}
		for _, pin in ipairs(nav.pins()) do
			if pin.data.layer.name == "nav.spots" then
				local tip = nav.tooltipOf(pin)
				marks[#marks + 1] = { tip[2], tip[3], math.floor(pin.width * 10 + 0.5) / 10 }
			end
		end
		emit(marks)"#,
	]
	.concat());
	assert_eq!(out.as_array().unwrap().len(), 2);
	let camp = &out[0];
	let alt = &out[1];
	assert_eq!(json!([camp[0], camp[1]]), json!(["Spot 2 of 3", "Click to search here next"]));
	assert_eq!(json!([alt[0], alt[1]]), json!(["Spot 3 of 3", "It also spawns here"]));
	assert!(num(&alt[2]) < num(&camp[2]), "the alt mark is smaller ({} vs {})", alt[2], camp[2]);
}

// Exact points (#1944): the waypoint of a goal whose spots are its target's known points (radius 0, the
// compiler's for an object's spawns) carries `exact`. The maps mark every other point, one mark each, on the
// world map and on the minimap too, a point checked lately faintest and saying so, and shade no region for
// it; the step's other goal of points is marked point by point too, fainter, on the world map only.
#[test]
fn a_target_of_exact_points_marks_every_point_once_on_both_maps_checked_ones_fainter_1944() {
	let out = run(r#"
		local function points(at)
			local list = {}
			for i, p in ipairs(at) do
				local _, x, y = nav.mapPoint(p[1], p[2])
				list[i] = { x = x, y = y, r = 0 }
			end
			return list
		end
		local traps = points({ { 60, 0 }, { 0, 90 }, { -60, 0 }, { 0, -90 } })
		local kegs = points({ { 150, 150 }, { -150, -150 } })
		local guide = { steps = { { goals = { { t = "collect", map = 9000, spots = traps }, { t = "collect", map = 9000, spots = kegs } } } } }
		function nav.Engine.GetGuide() return guide end
		function nav.Engine.SpotsExact(goal) return true end
		function nav.Engine.SpotChecked(s) return s == traps[3] end
		nav.engine.views[1] = { index = 1, goals = {
			{ index = 1, status = "active", text = "Collect Trapped Game", map = 9000, x = traps[1].x, y = traps[1].y },
			{ index = 2, status = "active", text = "Collect Chen's Empty Keg", map = 9000, x = kegs[1].x, y = kegs[1].y },
		} }
		nav.setWaypoint({ map = 9000, x = traps[1].x, y = traps[1].y, label = "Collect Trapped Game", stepIndex = 1, goalIndex = 1, kind = "collect",
			r = 8, area = 0, search = true, spots = traps, spot = 1, exact = true })
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local r = { traps = {}, kegs = 0 }
		for _, f in ipairs(nav.pins()) do
			local p, layer = f.data.pin, f.data.layer.name
			if layer == "nav.spots" then
				local at
				for k, s in ipairs(traps) do if s.x == p.x and s.y == p.y then at = k end end
				local tip = nav.tooltipOf(f)
				r.traps[#r.traps + 1] = { at, math.floor(p.color[4] * 100 + 0.5), tip[2], tip[3] }
			elseif layer == "nav.goalAreas" then
				r.kegs = r.kegs + 1
			end
		end
		table.sort(r.traps, function(a, b) return a[1] < b[1] end)
		r.minimap = #Pins.GetMinimapFrames("nav.spots")
		r.regions = { Pins.GetLayer("nav.areas") == nil, #nav.pins("hulls") }
		Polestar.Set("nav.worldPins", false)
		stub.advance(0.3)
		r.minimapOnly = { #Pins.GetMinimapFrames("nav.spots"), #nav.pins() }
		emit(r)"#);
	assert_eq!(
		out["traps"],
		json!([[2, 80, "Spot 2 of 4", "Click to search here next"], [3, 35, "Spot 3 of 4", "Checked recently"], [4, 80, "Spot 4 of 4", "Click to search here next"]]),
		"a mark for each point but the one the arrow leads to (the target's own pin), the checked one faintest"
	);
	assert_eq!(out["minimap"], 3, "the same marks on the minimap");
	assert_eq!(out["regions"], json!([true, 0]), "no shaded region for points");
	assert_eq!(out["kegs"], 2, "the step's other goal of points: a mark per point");
	assert_eq!(out["minimapOnly"], json!([3, 0]), "world map pins off: the minimap keeps its marks");
}

#[test]
fn the_regions_the_step_s_open_goals_spawn_in_are_on_the_map_the_target_s_goal_s_on_the_minimap_too() {
	let out = run(&[
		SEARCH,
		r#"
		spots[2].x, spots[2].y = select(2, nav.mapPoint(0, 250))        -- 250 yd west: its region reaches into the minimap
		spots[3].alt = true
		local function spot(wx, wy, r, alt)
			local _, x, y = nav.mapPoint(wx, wy)
			return { x = x, y = y, r = r, n = 3, alt = alt }
		end
		local guide = { steps = { { goals = {
			{ t = "collect", map = 9000, spots = spots },
			{ t = "kill", map = 9000, spots = { spot(100, 100, 40), spot(150, -150, 30), spot(-300, 0, 15, true) } },
			{ t = "kill", map = 9000, spots = { spot(-100, -100, 40) } },
			{ t = "goto", map = 9000, x = 40, y = 40 },
		} } } }
		function nav.Engine.GetGuide() return guide end
		nav.engine.views[1] = { index = 1, goals = {
			{ index = 1, status = "active", text = "Collect Raptor Head", map = 9000, x = spots[1].x, y = spots[1].y },
			{ index = 2, status = "active", text = "Kill Raptors", map = 9000, x = 45, y = 45 },
			{ index = 3, status = "done", text = "Kill Boars", map = 9000, x = 55, y = 55 },
			{ index = 4, status = "pending", text = "Go there", map = 9000, x = 40, y = 40 },
		} }
		local function alphas(layer)
			local r = {}
			for _, p in ipairs(Pins.GetLayer(layer) or {}) do r[#r + 1] = { #p.hull / 2, math.floor(p.color[4] * 100 + 0.5), p.areaOnly } end
			return r
		end
		local function minimap()
			return { #Pins.GetMinimapAreas("nav.target"), #Pins.GetMinimapHulls("nav.areas"), #Pins.GetMinimapHulls("nav.goalAreas") }
		end
		nav.setWaypoint(searchWp(1))
		nav.showWorldMap(9000)
		stub.advance(0.3)
		local r = {}
		r.world = { #nav.pins("hulls"), #nav.pins("areas") }
		r.own, r.others = alphas("nav.areas"), alphas("nav.goalAreas")
		local ar, ag, ab = N.RGB("arrow")
		local pr = N.RGB("place")
		r.ownColor = Pins.GetLayer("nav.areas")[1].color[1] == ar and Pins.GetLayer("nav.areas")[1].color[3] == ab
		r.otherColor = Pins.GetLayer("nav.goalAreas")[1].color[1] == pr
		r.minimap = minimap()
		N.NextSpot(2)                                                    -- the target moves on: the regions stay
		stub.advance(0.3)
		r.cycled = { N.GetTarget().spot, #Pins.GetLayer("nav.areas"), Pins.GetLayer("nav.target")[1].area == nil }
		N.SetTarget(9000, 30, 30, "Somewhere")                          -- a point picked by hand: every goal's regions in the goals' colour
		stub.advance(0.3)
		r.manual = { Pins.GetLayer("nav.areas") ~= nil, #Pins.GetLayer("nav.goalAreas") }
		N.ReleaseTarget()
		Polestar.Set("nav.minimapPins", false)
		stub.advance(0.3)
		r.minimapOff = minimap()
		Polestar.Set("nav.worldPins", false)
		r.worldOff = #nav.pins("hulls")
		emit(r)"#,
	]
	.concat());
	assert_eq!(out["world"], json!([6, 0]), "every open goal's regions, none for a done goal; no disc under the target: its region covers it");
	assert_eq!(
		out["own"],
		json!([[8, 100, true], [8, 100, true], [8, 60, true]]),
		"the target's goal: a region per place (too far apart to join; small ones are 8-gons), the other places it spawns fainter"
	);
	assert_eq!(out["others"], json!([[8, 60, true], [8, 60, true], [8, 35, true]]), "the other goal's regions, a step fainter");
	assert_eq!(out["ownColor"], true, "the target's goal wears the arrow's colour");
	assert_eq!(out["otherColor"], true, "the other goals wear their pins' colour");
	assert_eq!(out["minimap"], json!([0, 3, 0]), "the minimap: the target's goal's regions in reach, not the other goals'");
	assert_eq!(out["cycled"], json!([2, 3, true]));
	assert_eq!(out["manual"], json!([false, 6]));
	assert_eq!(out["minimapOff"], json!([0, 0, 0]));
	assert_eq!(out["worldOff"], 0);
}

// Teldrassil's "The Balance of Nature" as the pack compiles it (Era frame of map 1438: 5092 x 3394 yd).
const TELDRASSIL: &str = r#"
local frame = { c = 1, left = 3814.583, right = -1277.083, top = 11831.25, bottom = 8437.5 }
nav.era[1438], nav.maps[1438] = frame, frame
local goals = {
	{ t = "kill", quest = 456, target = "Young Nightsaber", npc = 2031, count = 7, oi = 1, map = 1438, x = 57.87, y = 44.69, f = "e", spots = { { x = 57.2, y = 44.6, r = 35, n = 2 }, { x = 58.5, y = 46.1, r = 23, n = 3 }, { x = 61.3, y = 44.9, r = 63, n = 7 }, { x = 61.5, y = 40.1, r = 30, n = 2 }, { x = 62.4, y = 42.1, r = 50, n = 5 }, { x = 64.3, y = 41.3, r = 29, n = 2 }, { x = 57.9, y = 39, r = 15, n = 1, alt = true } } },
	{ t = "kill", quest = 456, target = "Young Thistle Boar", npc = 1984, count = 4, oi = 2, map = 1438, x = 57.44, y = 45.02, f = "e", spots = { { x = 57.1, y = 45, r = 34, n = 3 }, { x = 59, y = 44.7, r = 47, n = 4 }, { x = 55.7, y = 42.4, r = 48, n = 6 }, { x = 60.9, y = 46, r = 18, n = 2 }, { x = 61.7, y = 42.6, r = 51, n = 4 }, { x = 57.8, y = 42.4, r = 15, n = 1, alt = true }, { x = 57.6, y = 39.5, r = 15, n = 1, alt = true }, { x = 63.2, y = 42.2, r = 15, n = 1, alt = true } } },
	{ t = "collect", quest = 459, item = 3297, itemName = "Fel Moss", count = 8, oi = 1, map = 1438, x = 56.16, y = 45.81, f = "e", spots = { { x = 55.9, y = 45.9, r = 40, n = 6 }, { x = 54.6, y = 44.1, r = 40, n = 6 }, { x = 55.8, y = 41.6, r = 40, n = 1 }, { x = 56.2, y = 38.5, r = 40, n = 1 }, { x = 54.4, y = 39.1, r = 40, n = 7 }, { x = 56.3, y = 34.6, r = 40, n = 1 }, { x = 59.6, y = 35, r = 40, n = 1 }, { x = 62.3, y = 35.7, r = 40, n = 1 }, { x = 64.2, y = 42.2, r = 40, n = 1 } }, spread = true },
	{ t = "interact", quest = 97977, object = 668482, objName = "Gnarlpine Totem", oi = 1, map = 1438, x = 56, y = 46.1, f = "e", spots = { { x = 56, y = 46.1, r = 15, n = 1 }, { x = 55.2, y = 44.2, r = 36, n = 2 }, { x = 56.2, y = 39.4, r = 15, n = 1 }, { x = 54.6, y = 39.7, r = 26, n = 2 } } },
}
local guide = { steps = { { goals = goals } } }
function nav.Engine.GetGuide() return guide end
local views = {}
for i, g in ipairs(goals) do views[i] = { index = i, status = "active", text = g.target or g.itemName or g.objName, map = 1438, x = g.x, y = g.y, f = "e" } end
nav.engine.views[1] = { index = 1, goals = views }
-- Is (x, y) inside the convex polygon { x1, y1, ... }?
local function inside(poly, x, y)
	local sign = 0
	for i = 1, #poly, 2 do
		local j = i + 2 > #poly and 1 or i + 2
		local c = (poly[j] - poly[i]) * (y - poly[i + 1]) - (poly[j + 1] - poly[i + 1]) * (x - poly[i])
		local s = c > 0 and 1 or c < 0 and -1 or 0
		if s ~= 0 then
			if sign ~= 0 and s ~= sign then return false end
			sign = s
		end
	end
	return true
end
"#;

#[test]
fn a_teldrassil_step_s_spawn_regions_cover_every_spawn_of_its_goals_and_read_at_world_map_scale() {
	let out = run(&[
		TELDRASSIL,
		r#"
		local r = { goals = {} }
		for g, goal in ipairs(goals) do
			local regions = N.layers.Regions(goal)
			-- Every spot's disc (its spawns lie in it) inside one region, checked
			-- at 32 points on its rim.
			local covered = 0
			for _, s in ipairs(goal.spots) do
				local c, wx, wy = nav.Compat.MapToWorld(1438, s.x, s.y, "e")
				for _, rg in ipairs(regions) do
					local all = true
					for k = 0, 31 do
						local a = k * math.pi / 16
						if not inside(rg.hull, wx + s.r * math.cos(a), wy + s.r * math.sin(a)) then all = false; break end
					end
					if all then covered = covered + 1; break end
				end
			end
			local spans = {}
			for i, rg in ipairs(regions) do
				local x0, x1, y0, y1 = math.huge, -math.huge, math.huge, -math.huge
				for k = 1, #rg.hull, 2 do
					x0, x1 = math.min(x0, rg.hull[k]), math.max(x1, rg.hull[k])
					y0, y1 = math.min(y0, rg.hull[k + 1]), math.max(y1, rg.hull[k + 1])
				end
				spans[i] = { math.floor(y1 - y0 + 0.5), math.floor(x1 - x0 + 0.5), rg.n, rg.alt }
			end
			r.goals[g] = { spots = #goal.spots, covered = covered, regions = spans }
		end
		-- The arrow on Fel Moss; the world map open on Teldrassil at its art's size.
		local moss = goals[3]
		nav.setWaypoint({ map = 1438, x = moss.spots[1].x, y = moss.spots[1].y, f = "e", label = "Fel Moss", stepIndex = 1, goalIndex = 3,
			kind = "collect", r = 8, area = 40, search = true, spots = moss.spots, spot = 1 })
		WorldMapFrame.Child:SetSize(1002, 668)
		nav.showWorldMap(1438)
		stub.advance(0.3)
		r.world = {}
		for _, pin in ipairs(nav.pins("hulls")) do
			local _, _, _, fill = pin.texs[1]:GetVertexColor()
			local _, _, _, rim = pin.texs[pin.used]:GetVertexColor()
			r.world[#r.world + 1] = { pin.data.layer.name, math.floor(pin.width + 0.5), math.floor(pin.height + 0.5),
				math.floor(fill * 100 + 0.5), math.floor(rim * 100 + 0.5) }
		end
		r.target = { #nav.pins("areas"), Pins.GetLayer("nav.target")[1].area == nil }
		r.stats = Pins.AreaStats()
		emit(r)"#,
	]
	.concat());
	let goals = out["goals"].as_array().unwrap();
	for (g, goal) in goals.iter().enumerate() {
		assert_eq!(goal["covered"], goal["spots"], "goal {}: every spot's spawns lie in a region", g + 1);
	}
	let lens: Vec<usize> = goals.iter().map(|g| g["regions"].as_array().unwrap().len()).collect();
	assert_eq!(lens, vec![2, 1, 2, 1], "the camps around Aldrassil are one region each; a lone far spawn is its own");
	let moss = &goals[2]["regions"][0];
	let lone = &goals[2]["regions"][1];
	assert!(num(&moss[0]) >= 450.0 && num(&moss[1]) >= 450.0, "Fel Moss: the Grells' woods west and north of the tree, about 500 x 480 yd ({moss})");
	assert_eq!(json!([moss[2], moss[3]]), json!([24, false]));
	assert_eq!(json!([lone[2], lone[3]]), json!([1, false]));
	// The 0.2.4 discs: a 40 yd spot on this 1002-unit canvas was 2 x 40 / 5092 x 1002 = 16 units wide, under a
	// 22 px target pin. The region the arrow's goal spawns in is six times that.
	let world = out["world"].as_array().unwrap();
	let mut own: Vec<&Value> = world.iter().filter(|p| p[0] == "nav.areas").collect();
	own.sort_by(|a, b| num(&b[1]).partial_cmp(&num(&a[1])).unwrap());
	assert_eq!(own.len(), 2);
	assert!(num(&own[0][1]) >= 96.0 && num(&own[0][2]) >= 90.0, "the Fel Moss region spans about 100 x 95 canvas units ({})", own[0]);
	assert_eq!(Value::from(own[0].as_array().unwrap()[3..].to_vec()), json!([20, 70]), "the arrow's goal: fill 0.2, rim 0.7");
	let mut others: Vec<Value> = world.iter().filter(|p| p[0] == "nav.goalAreas").map(|p| Value::from(p.as_array().unwrap()[3..].to_vec())).collect();
	others.sort_by_key(|v| v.to_string());
	let mut want = vec![json!([12, 42]), json!([12, 42]), json!([12, 42]), json!([7, 24])];
	want.sort_by_key(|v| v.to_string());
	assert_eq!(others, want, "the step's other goals' regions, fainter (fill 0.12, rim 0.42), a place only the Nightsabers' alternatives cover fainter still");
	assert_eq!(out["target"], json!([0, true]), "no disc under the target: its region covers it");
	assert_eq!(out["stats"]["world"]["hulls"], 6);
}

#[test]
fn a_goal_with_more_spots_than_grouping_can_afford_draws_no_regions_instead_of_freezing_while_a_built_in_sized_one_still_groups() {
	let out = run(&[
		TELDRASSIL,
		r#"
		-- A crafted import: 1024 spots on one point, every pair within reach.
		local piled = { t = "kill", npc = 2031, map = 1438, x = 57, y = 44, f = "e", spots = {} }
		for i = 1, 1024 do piled.spots[i] = { x = 57, y = 44, r = 1 } end
		-- As many spots as the busiest built-in goal (438), spread over the map.
		local spread = { t = "kill", npc = 1984, map = 1438, x = 50, y = 50, f = "e", spots = {} }
		for i = 0, 437 do spread.spots[i + 1] = { x = 10 + (i % 21) * 4, y = 10 + math.floor(i / 21) * 4, r = 20 } end
		local regions = N.layers.Regions(spread)
		emit({ piled = N.layers.Regions(piled) == nil, again = N.layers.Regions(piled) == nil, spread = regions and #regions or 0 })"#,
	]
	.concat());
	assert_eq!(out["piled"], true, "1024 spots on one point: no regions");
	assert_eq!(out["again"], true, "and the goal is not grouped again");
	assert!(out["spread"].as_u64().unwrap() > 0, "438 spread spots still group into regions");
}

#[test]
fn hidden_on_a_taxi_in_an_instance_and_without_a_target_zone_name_on_another_continent() {
	let out = run_compass(
		r#"
		local seen = {}
		local function snap(tag) seen[#seen + 1] = { tag, A.frame:IsShown(), A.GetMode() or "hidden", A.distText:GetText() } end
		target(100, 0)
		stub.advance(0.1); snap("start")
		nav.taxi = true
		stub.advance(0.1); snap("taxi")
		nav.taxi = false
		stub.advance(1.1); snap("landed")
		nav.instance = true
		Polestar.Nav.Refresh(); snap("instance")
		nav.instance = false
		stub.advance(1.1); snap("left instance")
		nav.place(0, 0, 1)                 -- other continent
		stub.advance(0.1); snap("far")
		seen[#seen + 1] = { "far dial", A.dial:IsShown(), A.etaText:IsShown() }
		nav.place(0, 0, 0)
		stub.advance(0.1); snap("back")
		N.ClearTarget()
		snap("cleared")
		emit(seen)"#,
	);
	assert_eq!(
		out,
		json!([
			["start", true, "travel", "100 yd"],
			["taxi", false, "hidden", "100 yd"],
			["landed", true, "travel", "100 yd"],
			["instance", false, "hidden", "100 yd"],
			["left instance", true, "travel", "100 yd"],
			["far", true, "far", "Testshire"],
			["far dial", false, true],
			["back", true, "travel", "100 yd"],
			["cleared", false, "hidden", "100 yd"]
		])
	);
}

// The Deeprun Tram is a map of its own with no world map: the client gives no player position there (nor in
// some loading moments). The arrow says so over the target's label instead of vanishing, and points again
// once a position returns.
#[test]
fn without_a_player_position_the_arrow_says_so_keeps_the_label_and_points_again_when_one_returns() {
	let out = run_compass(
		r#"
		local seen = {}
		local function snap(tag)
			seen[#seen + 1] = { tag, A.frame:IsShown(), A.GetMode() or "hidden", A.distText:GetText(), A.labelText:GetText(),
				A.dial:IsShown(), A.etaText:IsShown() }
		end
		target(100, 0, "Nightbane Shadow Weavers")
		stub.advance(0.1); snap("start")
		nav.player = nil
		stub.advance(0.1); snap("no position")
		seen[#seen + 1] = { "state", (N.Sample()), N.GetDistance() or false }
		nav.place(0, 0, 0)
		stub.advance(0.1); snap("back")
		N.ClearTarget()
		nav.player = nil
		stub.advance(1.1)
		seen[#seen + 1] = { "no target", A.frame:IsShown(), A.GetMode() or "hidden" }
		emit(seen)"#,
	);
	assert_eq!(
		out,
		json!([
			["start", true, "travel", "100 yd", "Nightbane Shadow Weavers", true, false],
			["no position", true, "nopos", "No position here", "Nightbane Shadow Weavers", false, false],
			["state", "nopos", false],
			["back", true, "travel", "100 yd", "Nightbane Shadow Weavers", true, false],
			["no target", false, "hidden"]
		])
	);
}

// #1581: the label under the arrow is as wide as the distance line's longer texts ("Hearth to The Crossroads:
// saves 3 min"), so "Accept “The Power to Destroy...”" no longer breaks onto a second line; a longer one still
// wraps to two. The stub draws each character half the font size wide (12: 6 px).
#[test]
fn the_arrow_label_keeps_a_long_quest_name_on_one_line_and_wraps_a_longer_one_to_two_1581() {
	let out = run(r#"
		local seen = {}
		-- The label alone: no walk searched, so none missing to be explained under it (#3409).
		Polestar.Set("nav.navRouting", false)
		local function snap(label)
			target(100, 0, label)
			stub.advance(0.1)
			seen[#seen + 1] = { A.labelText:GetText(), A.labelText:GetNumLines(), A.labelText:IsTruncated() }
		end
		snap("Accept “The Power to Destroy...” · Varimathras ok") -- 49 characters: 294 px (two lines at the old 200)
		snap("Turn in “The Power to Destroy...” to Varimathras in the Royal Quarter") -- 69: 414 px
		emit(seen)"#);
	assert_eq!(out, json!([["Accept “The Power to Destroy...” · Varimathras ok", 1, false], ["Turn in “The Power to Destroy...” to Varimathras in the Royal Quarter", 2, false]]));
}

#[test]
fn releasetarget_drops_only_the_override_and_guides_to_the_engine_waypoint_again() {
	let out = run(r#"
		local seen = {}
		local function snap() local t = N.GetTarget(); seen[#seen + 1] = t and t.label or "nil" end
		nav.setWaypoint(wp(100, 0, "Engine A"))
		N.ReleaseTarget(); snap()                     -- no override: nothing changes
		local m, x, y = nav.mapPoint(0, 100)
		N.SetTarget(m, x, y, "Corpse"); snap()
		N.ReleaseTarget(); snap()
		emit({ seen = seen, override = N.IsOverride() })"#);
	assert_eq!(out["seen"], json!(["Engine A", "Corpse", "Engine A"]));
	assert_eq!(out["override"], false);
}

#[test]
fn settarget_overrides_the_engine_waypoint_until_the_step_changes() {
	let out = run(r#"
		local announced = {}
		Polestar.On("WAYPOINT_CHANGED", function(w) announced[#announced + 1] = w and w.label or "nil" end)
		local seen = {}
		local function snap() local t = N.GetTarget(); seen[#seen + 1] = t and t.label or "nil" end
		nav.setWaypoint(wp(100, 0, "Engine A")); snap()
		local m, x, y = nav.mapPoint(0, 100)
		N.SetTarget(m, x, y, "Mine"); snap()
		nav.setWaypoint(wp(50, 0, "Engine A2")); snap()     -- same step, engine moved on
		nav.changeStep(2, wp(0, -50, "Engine B", { stepIndex = 2 })); snap()
		N.ClearTarget(); snap()                             -- dismiss the engine waypoint
		nav.setWaypoint(wp(0, -50, "Engine B", { stepIndex = 2 })); snap()   -- same point: stays dismissed
		nav.setWaypoint(wp(0, -80, "Engine C", { stepIndex = 2, goalIndex = 2 })); snap()
		emit({ seen = seen, announced = announced, override = N.IsOverride() })"#);
	assert_eq!(out["seen"], json!(["Engine A", "Mine", "Mine", "Engine B", "nil", "nil", "Engine C"]));
	// Engine announcements, plus Nav's own when it sets/clears an override.
	assert_eq!(out["announced"], json!(["Engine A", "Mine", "Engine A2", "Engine B", "nil", "Engine B", "Engine C"]));
	assert_eq!(out["override"], false);
}

#[test]
fn polestar_way_decimal_points_or_commas_in_both_a_comma_separator_labels_range_0_100_empty_clears_a_decimal_comma_in_one_is_refused_it_could_be_x_y_and_a_numeric_label() {
	let out = run(r#"
		nav.place(0, 0)
		local function way(line)
			N.SetTarget(9000, 1, 1, "Before")
			local before = #stub.messages
			SlashCmdList.POLESTAR("way " .. line)
			local t = N.GetTarget()
			return { t and t.x or false, t and t.y or false, t and t.label or false, #stub.messages > before }
		end
		local r = {}
		for _, line in ipairs({ "45 30", "45,30", "45, 30", "45.5 30.2", "45.5 30", "45 30.2", "45,5 30,2",
			"45 30 Camp", "45,30 Camp", "45, 30 Camp", "45,5 30,2 Camp", "45,30 2nd camp", "45 30 50", "0 100",
			"45,5 30", "45 30,2", "45,30 50", "45,30 2 camp", "45,5 30 Camp", "45.5 30,2",
			"100.5 30", "45 101", "45,5 300,2", "abc", "45", "45 .", "45.5.5 30", "" }) do
			r[line] = way(line)
		end
		emit(r)"#);
	fn usage(o: &Value) -> bool {
		o[2] == "Before" && o[3] == true
	}
	fn at(o: &Value, x: f64, y: f64, label: &str) {
		near(num(&o[0]), x, 1e-9, "x");
		near(num(&o[1]), y, 1e-9, "y");
		assert_eq!(o[2], label);
		assert_eq!(o[3], false, "no usage message");
	}
	at(&out["45 30"], 45.0, 30.0, "Waypoint");
	at(&out["45,30"], 45.0, 30.0, "Waypoint");
	at(&out["45, 30"], 45.0, 30.0, "Waypoint");
	at(&out["45.5 30.2"], 45.5, 30.2, "Waypoint");
	at(&out["45.5 30"], 45.5, 30.0, "Waypoint");
	at(&out["45 30.2"], 45.0, 30.2, "Waypoint");
	at(&out["45,5 30,2"], 45.5, 30.2, "Waypoint");
	at(&out["45 30 Camp"], 45.0, 30.0, "Camp");
	at(&out["45,30 Camp"], 45.0, 30.0, "Camp");
	at(&out["45, 30 Camp"], 45.0, 30.0, "Camp");
	at(&out["45,5 30,2 Camp"], 45.5, 30.2, "Camp");
	at(&out["45,30 2nd camp"], 45.0, 30.0, "2nd camp");
	at(&out["45 30 50"], 45.0, 30.0, "50");
	at(&out["0 100"], 0.0, 100.0, "Waypoint");
	// A decimal comma in one coordinate only is x,y and a numeric label or a decimal x and y: refused rather
	// than guessed.
	for line in ["45,5 30", "45 30,2", "45,30 50", "45,30 2 camp", "45,5 30 Camp", "45.5 30,2", "100.5 30", "45 101", "45,5 300,2", "abc", "45", "45 .", "45.5.5 30"] {
		assert!(usage(&out[line]), "{line}: usage, target kept ({})", out[line]);
	}
	assert_eq!(out[""], json!([false, false, false, false]), "empty clears without a message");
}

#[test]
fn minimap_projection_honours_view_radius_rotation_and_clamps_to_the_rim() {
	let out = run(r#"
		local r = {}
		nav.viewRadius = 200               -- 140 px minimap: 0.35 px per yard
		SetCVar("rotateMinimap", "0")
		target(100, 0); stub.advance(0.1); r.north = pinPoint()
		target(0, 100); stub.advance(0.1); r.west = pinPoint()
		nav.facing = math.pi / 2           -- facing west; must not matter on a fixed minimap
		target(-60, -80); stub.advance(0.1); r.southeast = pinPoint()
		SetCVar("rotateMinimap", "1")
		target(0, 100); stub.advance(0.1); r.rotWest = pinPoint()
		target(100, 0); stub.advance(0.1); r.rotNorth = pinPoint()
		SetCVar("rotateMinimap", "0")
		nav.facing = 0
		target(0, -900); stub.advance(0.1); r.farEast = pinPoint()
		GetMinimapShape = function() return "SQUARE" end
		target(900, -900); stub.advance(0.1); r.squareCorner = pinPoint()
		GetMinimapShape = nil
		nav.viewRadius = nil               -- no C_Minimap radius: zoom tables
		stub.minimapZoom = 5
		target(50, 0); stub.advance(0.1); r.zoom5 = pinPoint()
		nav.indoors = true
		stub.minimapZoom = 0
		stub.advance(0.25); r.indoor0 = pinPoint()
		emit(r)"#);
	let s = 0.35;
	let e = 1e-6;
	near(num(&out["north"]["x"]), 0.0, e, "");
	near(num(&out["north"]["y"]), 100.0 * s, e, "");
	near(num(&out["west"]["x"]), -100.0 * s, e, "");
	near(num(&out["west"]["y"]), 0.0, e, "");
	near(num(&out["southeast"]["x"]), 80.0 * s, e, "");
	near(num(&out["southeast"]["y"]), -60.0 * s, e, "");
	assert_eq!(out["north"]["edge"], false);
	// Rotating minimap facing west: west is up, north is to the right.
	near(num(&out["rotWest"]["x"]), 0.0, e, "");
	near(num(&out["rotWest"]["y"]), 100.0 * s, e, "");
	near(num(&out["rotNorth"]["x"]), 100.0 * s, e, "");
	near(num(&out["rotNorth"]["y"]), 0.0, e, "");
	// Out of range: pinned to the rim, pointer turned outward (east = -90 degrees).
	// The target is a map mark: its medallion (1.4 times the mark, 14 px in a layer at 1.4, at 0.7 at zoom 0)
	// stops at the rim.
	let limit = 70.0 - 14.0 * 1.4 * 0.7 * 1.4 * 0.5;
	near(num(&out["farEast"]["x"]), limit, e, "");
	near(num(&out["farEast"]["y"]), 0.0, e, "");
	assert_eq!(out["farEast"]["edge"], true);
	near(num(&out["farEast"]["edgeRot"]), -PI / 2.0, e, "");
	near(num(&out["squareCorner"]["x"]), limit, e, "");
	near(num(&out["squareCorner"]["y"]), limit, e, "");
	// Zoom level 5 outdoors spans 133.3 yd; indoors zoom 0 spans 300 yd.
	near(num(&out["zoom5"]["y"]), 50.0 * (70.0 / (400.0 / 6.0)), 1e-6, "");
	near(num(&out["indoor0"]["y"]), 50.0 * (70.0 / 150.0), 1e-6, "");
	assert_eq!(out["zoom5"]["edge"], false);
}

#[test]
fn tomtom_mirrors_the_target_one_waypoint_replaced_on_change_removed_when_cleared_or_disabled() {
	let out = run_compass(
		r#"
		nav.withTomTom()
		Polestar.RegisterMapFrames({ era = { [9000] = { c = 0, top = 1030, bottom = -970, left = 960, right = -1040 } } })
		target(100, 0, "First")
		target(0, 100, "Second")
		N.SetTarget(9000, 50, 50, "Era", "e")
		N.ClearTarget()
		target(-100, 0, "Third")
		Polestar.Set("nav.useTomTomArrow", true)
		local arrowWithTomTom = A.frame:IsShown()
		Polestar.Set("nav.tomtom", false)
		emit({ calls = TomTom.calls, arrowWithTomTom = arrowWithTomTom, arrowAfter = A.frame:IsShown() })"#,
	);
	let calls: Vec<String> = out["calls"]
		.as_array()
		.unwrap()
		.iter()
		.map(|c| if c["op"] == "add" { format!("add#{} {} {},{} crazy={}", c["id"], text(&c["title"]), c["x"], c["y"], c["crazy"]) } else { format!("remove#{}", c["id"]) })
		.collect();
	assert_eq!(
		calls,
		vec![
			"add#1 First 0.5,0.45 crazy=false",
			"remove#1",
			"add#2 Second 0.45,0.5 crazy=false",
			"remove#2",
			"add#3 Era 0.52,0.485 crazy=false",
			"remove#3",
			"add#4 Third 0.5,0.55 crazy=false",
			"remove#4",
			"add#5 Third 0.5,0.55 crazy=true",
			"remove#5",
		]
	);
	// Polestar draws its own pins, so TomTom's are off.
	assert_eq!(out["calls"][0]["minimap"], false);
	assert_eq!(out["calls"][0]["world"], false);
	assert_eq!(out["arrowWithTomTom"], false, "TomTom arrow replaces ours");
	assert_eq!(out["arrowAfter"], true, "ours returns when the bridge is off");
}

// Another addon's TomTom-compatible global with TomTom itself not installed: some waypoint addons answer TomTom's
// calls with their own arrow and make a waypoint their arrow's when it has none, whatever `crazy` says. No mirror
// and no TomTom arrow there, so no second arrow on Polestar's target; only TomTom itself gets them (Shortest Path
// Forever's stand-in and Polestar's own never did, #306).
#[test]
fn a_tomtom_compatible_global_without_tomtom_installed_gets_no_mirror_and_never_takes_the_arrow() {
	let out = run(r#"
		local adds = 0
		TomTom = { AddWaypoint = function() adds = adds + 1; return {} end, RemoveWaypoint = function() end }
		target(100, 0, "First")
		Polestar.Set("nav.useTomTomArrow", true)
		emit({ adds = adds, arrow = A.frame:IsShown(), usingTomTom = N.UsingTomTomArrow() })"#);
	assert_eq!(out, json!({ "adds": 0, "arrow": true, "usingTomTom": false }));
}

// #1325: TomTom's arrow hides itself for a waypoint on another continent (it measures no distance there), so
// with "Use TomTom's arrow" a goal across the sea showed no arrow at all. Polestar's own arrow guides until the
// player reaches the goal's continent and can hand over a checked bearing.
#[test]
fn with_tomtom_s_arrow_polestar_s_guides_to_another_continent_and_gives_way_on_arriving_1325() {
	let out = run_compass(
		r#"
		nav.withTomTom()
		Polestar.Set("nav.useTomTomArrow", true)
		local out = {}
		N.SetTarget(9001, 50, 50, "Farland goal") -- the player stands on continent 0
		out.away, out.guides = A.frame:IsShown(), N.TomTomArrowGuides()
		out.calls = #TomTom.calls
		nav.place(0, 0, 1) -- landed on the goal's continent
		stub.fire("ZONE_CHANGED_NEW_AREA")
		out.arrived, out.guidesThere = A.frame:IsShown(), N.TomTomArrowGuides()
		nav.place(0, 0, 0)
		stub.fire("ZONE_CHANGED_NEW_AREA")
		out.back = A.frame:IsShown()
		target(100, 0, "Near goal")
		out.near = A.frame:IsShown()
		Polestar.Set("nav.useTomTomArrow", false)
		out.off = N.TomTomArrowGuides()
		emit(out)"#,
	);
	assert_eq!(out["away"], true, "Polestar's arrow guides to another continent");
	assert_eq!(out["guides"], false);
	assert_eq!(out["calls"], 0, "no active handoff without a walking bearing");
	assert_eq!(out["arrived"], false, "on the goal's continent TomTom's arrow takes over");
	assert_eq!(out["guidesThere"], true);
	assert_eq!(out["back"], true, "leaving the continent brings Polestar's arrow back");
	assert_eq!(out["near"], false, "a goal on the player's continent is TomTom's");
	assert_eq!(out["off"], false);
}

// Waypoint UI's public API (WaypointUIAPI.Navigation) and the game's quest tracking, recording
// what Polestar asks of them. `log` = quests in the quest log.
const WAYPOINT_UI: &str = r#"
	local calls, current, log, tracked = {}, nil, {}, 0
	WaypointUIAPI = { Navigation = {
		NewUserNavigation = function(o)
			current = o
			calls[#calls + 1] = { "pin", o.name, o.mapID, o.x, o.y, o.flags, o.suppressAudio }
			return o
		end,
		ClearUserNavigation = function() current = nil; calls[#calls + 1] = { "clear pin" } end,
		IsUserNavigationFlagged = function(flag) return current ~= nil and current.flags == flag end,
	} }
	C_QuestLog = C_QuestLog or {}
	C_QuestLog.IsOnQuest = function(q) return log[q] == true end
	C_QuestLog.GetNextWaypoint = function(q)
		local t = N.GetTarget()
		if t and t.quest == q then return t.map, t.x / 100, t.y / 100 end
	end
	C_SuperTrack.SetSuperTrackedQuestID = function(q) tracked = q; calls[#calls + 1] = { "quest", q } end
	C_SuperTrack.GetSuperTrackedQuestID = function() return tracked end
"#;

#[test]
fn with_waypoint_ui_a_target_is_a_pin_named_after_it_and_only_ours_is_cleared() {
	let out = run_compass(&format!(
		r#"{WAYPOINT_UI}
		Polestar.Set("nav.blizzardWaypoint", true)
		target(100, 0, "Talk to Executor Arren")
		target(0, 100, "Walk to Brill")
		N.ClearTarget()
		-- The player picks their own waypoint in Waypoint UI: Polestar leaves it alone.
		target(-100, 0, "Third")
		current = {{ name = "Mine", flags = "TomTom_Waypoint" }}
		N.ClearTarget()
		target(-100, 0, "Fourth")
		Polestar.Set("nav.blizzardWaypoint", false)
		emit({{ calls = calls, native = #nav.userWaypoints }})"#
	));
	assert_eq!(
		out["calls"],
		json!([
			// A new target replaces our pin; clearing the target clears it.
			["pin", "Talk to Executor Arren", 9000, 50, 45, "Polestar", true],
			["pin", "Walk to Brill", 9000, 45, 50, "Polestar", true],
			["clear pin"],
			["pin", "Third", 9000, 50, 55, "Polestar", true],
			["pin", "Fourth", 9000, 50, 55, "Polestar", true],
			["clear pin"]
		])
	);
	// Waypoint UI sets and clears the game's own pin itself.
	assert_eq!(out["native"], 0);
}

#[test]
fn with_waypoint_ui_a_quest_goal_in_the_log_tracks_the_quest_and_only_a_quest_we_tracked_is_untracked() {
	let out = run_compass(&format!(
		r#"{WAYPOINT_UI}
		Polestar.Set("nav.blizzardWaypoint", true)
		log[376] = true
		-- Accepting: the quest is not in the log yet, so a named pin.
		nav.setWaypoint(wp(100, 0, "Accept The Damned", {{ kind = "accept", quest = 376 }}))
		-- Its objective, then its turn-in: the quest itself is tracked.
		nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", {{ kind = "kill", quest = 376 }}))
		nav.setWaypoint(wp(-100, 0, "Turn in The Damned", {{ kind = "turnin", quest = 376 }}))
		-- A quest goal whose quest is not in the log: a pin.
		nav.setWaypoint(wp(0, -100, "Kill for a quest not in the log", {{ kind = "kill", quest = 999 }}))
		-- Tracked by us, then by the player: we untrack only our own.
		nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", {{ kind = "kill", quest = 376 }}))
		tracked = 404
		nav.setWaypoint(wp(100, 0, "Go to Deathknell"))
		emit({{ calls = calls, tracked = tracked }})"#
	));
	assert_eq!(
		out["calls"],
		json!([
			["pin", "Accept The Damned", 9000, 50, 45, "Polestar", true],
			["clear pin"],
			// The objective, then the turn-in of the same quest: tracked once.
			["quest", 376],
			["quest", 0],
			["pin", "Kill for a quest not in the log", 9000, 55, 50, "Polestar", true],
			["clear pin"],
			["quest", 376],
			["pin", "Go to Deathknell", 9000, 50, 45, "Polestar", true]
		])
	);
	assert_eq!(out["tracked"], 404, "the player's own tracked quest stays tracked");
}

#[test]
fn with_waypoint_ui_an_objective_over_an_area_is_a_named_pin_at_polestar_s_spot_not_the_quest() {
	let out = run_compass(&format!(
		r#"{WAYPOINT_UI}
		Polestar.Set("nav.blizzardWaypoint", true)
		log[756] = true
		-- Collecting among spawns: the game points nowhere inside the area, Polestar's target is a spot.
		nav.setWaypoint(wp(100, 0, "Collect for Thunderhorn Totem", {{ kind = "collect", quest = 756, area = 60 }}))
		-- The turn-in is one NPC: the quest is tracked.
		nav.setWaypoint(wp(0, 100, "Turn in Thunderhorn Totem", {{ kind = "turnin", quest = 756, area = 0 }}))
		-- The game now points elsewhere. Keep the checked turn-in pin, not its other bearing.
		C_QuestLog.GetNextWaypoint = function() return 9000, 0.1, 0.9 end
		N.Refresh()
		emit({{ calls = calls }})"#
	));
	assert_eq!(
		out["calls"],
		json!([
			["pin", "Collect for Thunderhorn Totem", 9000, 50, 45, "Polestar", true],
			["clear pin"],
			["quest", 756],
			["quest", 0],
			["pin", "Turn in Thunderhorn Totem", 9000, 45, 50, "Polestar", true]
		])
	);
}

// The ground trail reads the tilt of the view from the marker of a pin Polestar placed, and a tracked quest's
// marker is not one: with the trail on, a goal that would track its quest is a named pin instead.
#[test]
fn with_waypoint_ui_and_the_ground_trail_on_a_quest_goal_is_a_named_pin_not_the_tracked_quest() {
	let out = run(&format!(
		r#"{WAYPOINT_UI}
		Polestar.Set("nav.blizzardWaypoint", true)
		log[756] = true
		Polestar.Set("nav.worldTrail", true)
		nav.setWaypoint(wp(0, 100, "Turn in Thunderhorn Totem", {{ kind = "turnin", quest = 756, area = 0 }}))
		local owned = N.bridges.OwnsPin()
		-- The trail switched off again: the same goal tracks its quest, as before.
		Polestar.Set("nav.worldTrail", false)
		emit({{ calls = calls, owned = owned }})"#
	));
	assert_eq!(out["calls"], json!([["pin", "Turn in Thunderhorn Totem", 9000, 45, 50, "Polestar", true], ["clear pin"], ["quest", 756]]));
	assert_eq!(out["owned"], true);
}

#[test]
fn a_target_set_before_waypoint_ui_s_api_is_ready_is_named_once_it_is() {
	let out = run_compass(&format!(
		r#"{WAYPOINT_UI}
		-- Waypoint UI is loaded but has not filled its API yet.
		local api = WaypointUIAPI.Navigation
		WaypointUIAPI.Navigation = nil
		Polestar.Set("nav.blizzardWaypoint", true)
		target(100, 0, "Talk to Executor Arren")
		local before = #calls
		WaypointUIAPI.Navigation = api
		stub.advance(2.1)
		emit({{ before = before, calls = calls, native = #nav.userWaypoints }})"#
	));
	assert_eq!(out["before"], 0);
	assert_eq!(out["calls"], json!([["pin", "Talk to Executor Arren", 9000, 50, 45, "Polestar", true]]));
	assert_eq!(out["native"], 2, "the plain pin first (set and tracked), then Waypoint UI's");
}

#[test]
fn a_plain_pin_set_before_waypoint_ui_s_api_is_ready_is_cleared_when_the_quest_is_tracked_instead() {
	let out = run_compass(&format!(
		r#"{WAYPOINT_UI}
		local api = WaypointUIAPI.Navigation
		WaypointUIAPI.Navigation = nil
		Polestar.Set("nav.blizzardWaypoint", true)
		log[376] = true
		nav.setWaypoint(wp(-100, 0, "Turn in The Damned", {{ kind = "turnin", quest = 376 }}))
		WaypointUIAPI.Navigation = api
		stub.advance(2.1)
		emit({{ calls = calls, native = nav.userWaypoints }})"#
	));
	assert_eq!(out["calls"], json!([["quest", 376]]));
	assert_eq!(out["native"], json!([["set", 9000, 0.5, 0.55], ["track", true], ["clear"]]), "our plain pin goes once the quest is tracked");
}

#[test]
fn with_waypoint_ui_a_re_announced_target_is_not_sent_again_a_moved_spot_is() {
	let out = run_compass(&format!(
		r#"{WAYPOINT_UI}
		Polestar.Set("nav.blizzardWaypoint", true)
		log[756] = true
		local collect = {{ kind = "collect", quest = 756, area = 60, search = 40 }}
		-- The engine announces the same spot again (progress, a refresh): one pin.
		nav.setWaypoint(wp(100, 0, "Collect for Thunderhorn Totem", collect))
		nav.setWaypoint(wp(100, 0, "Collect for Thunderhorn Totem", collect))
		N.Reapply()
		-- The search moves to the next spot: the pin follows.
		nav.setWaypoint(wp(0, 100, "Collect for Thunderhorn Totem", collect))
		-- Waypoint UI lost our pin (the player cleared it): the next announcement sets it again.
		current = nil
		nav.setWaypoint(wp(0, 100, "Collect for Thunderhorn Totem", collect))
		-- A tracked quest re-announced is not tracked again.
		nav.setWaypoint(wp(-100, 0, "Turn in Thunderhorn Totem", {{ kind = "turnin", quest = 756 }}))
		nav.setWaypoint(wp(-100, 0, "Turn in Thunderhorn Totem", {{ kind = "turnin", quest = 756 }}))
		emit({{ calls = calls }})"#
	));
	assert_eq!(
		out["calls"],
		json!([
			["pin", "Collect for Thunderhorn Totem", 9000, 50, 45, "Polestar", true],
			["pin", "Collect for Thunderhorn Totem", 9000, 45, 50, "Polestar", true],
			["pin", "Collect for Thunderhorn Totem", 9000, 45, 50, "Polestar", true],
			["clear pin"],
			["quest", 756]
		])
	);
}

#[test]
fn without_waypoint_ui_the_game_waypoint_is_set_as_before() {
	let out = run_compass(
		r#"
		Polestar.Set("nav.blizzardWaypoint", true)
		nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", { kind = "kill", quest = 376 }))
		emit({ native = nav.userWaypoints })"#,
	);
	assert_eq!(out["native"], json!([["set", 9000, 0.45, 0.5], ["track", true]]));
}

// Main, 2026-11-21, Fitz: "go back to our original danger pathing": an external waypoint arrow guides across Stonard
// for either faction (0.4.2 kept the walk through the enemy town on Polestar's own arrow, saying "unsafe").
#[test]
fn external_waypoints_guide_across_an_enemy_town_too() {
	let out = run(&format!(
		r#"{WAYPOINT_UI}
		nav.useGameGround()
		local town = N.GetTaxiNode(56)
		nav.maps[town.map] = {{ c = 0, top = -9620.833, bottom = -11150, left = -2222.917, right = -4516.667 }}
		local start, finish = town.wy - 400, town.wy + 400
		local x, y = nav.Compat.WorldToMap(0, town.wx, finish, town.map)
		Polestar.Set("nav.travel", false)
		Polestar.Set("nav.navRouting", false) -- direct compass mode, independent of the walking engine
		nav.withTomTom()
		Polestar.Set("nav.useTomTomArrow", true)
		Polestar.Set("nav.blizzardWaypoint", true)
		nav.place(town.wx, start)
		N.SetTarget(town.map, x, y, "Across Stonard")
		local function snapshot()
			local t = TomTom.calls[#TomTom.calls]
			return {{ N.TomTomArrowGuides(), t and t.crazy or false, current ~= nil, A.frame:IsShown() }}
		end
		local out = {{ enemy = snapshot() }}
		nav.faction, nav.level = "Horde", 1
		N.Refresh()
		out.friendly = snapshot()
		nav.faction, nav.taxi = "Alliance", true
		N.Refresh()
		out.air = snapshot()
		-- Land near the goal, then move across town without a route or target event.
		nav.taxi = false
		nav.place(town.wx, finish - 20)
		N.Refresh()
		out.near = snapshot()
		current = {{ flags = "Player" }}
		nav.place(town.wx, start)
		N.Refresh()
		out.mine = current and current.flags
		out.blocked = not N.TomTomArrowGuides() and A.frame:IsShown()
		WaypointUIAPI = nil
		N.Reapply()
		out.native = nav.userWaypoints[#nav.userWaypoints]
		Polestar.Set("nav.useTomTomArrow", false)
		local last = TomTom.calls[#TomTom.calls]
		out.mirror = {{ last.title, last.crazy }}
		emit(out)"#
	));
	assert_eq!(out["enemy"], json!([true, true, true, false]));
	assert_eq!(out["friendly"], json!([true, true, true, false]));
	assert_eq!(out["air"][0], true);
	assert_eq!(out["air"][2], true);
	assert_eq!(out["near"], json!([true, true, true, false]));
	assert_eq!(out["mine"], "Player");
	assert_eq!(out["blocked"], false);
	assert_eq!(out["native"], json!(["track", true]), "the game's waypoint tracks the walk as well");
	assert_eq!(out["mirror"], json!(["Across Stonard", false]));
}

#[test]
fn live_flight_boarding_never_hands_a_walking_beacon_the_destination() {
	let out = run(&format!(
		r#"{WAYPOINT_UI}
		nav.useGameGround()
		local a, b = N.GetTaxiNode(45), N.GetTaxiNode(71)
		nav.maps[a.map] = {{ c = 0, top = -10566.666, bottom = -12800, left = -1241.667, right = -4591.667 }}
		nav.maps[b.map] = {{ c = 0, top = -7031.25, bottom = -8983.333, left = -266.667, right = -3195.833 }}
		nav.place(a.wx, a.wy)
		nav.Compat.GetPlayerUnitPosition = function() return a.wx, a.wy, a.z, a.c end
		nav.taxiMap = {{ mapID = 1415, nodes = {{ {{ a.id, 0 }}, {{ b.id, 1 }} }} }}
		stub.fire("TAXIMAP_OPENED", 1)
		nav.withTomTom()
		Polestar.Set("nav.useTomTomArrow", true)
		Polestar.Set("nav.blizzardWaypoint", true)
		local x, y = nav.Compat.WorldToMap(b.c, b.wx, b.wy, b.map)
		N.SetTarget(b.map, x, y, b.name)
		local l = N.travel.CurrentLeg()
		assert(l and l.kind == "fly" and l.taxiOffer and not N.travel.Stop())
		assert(N.Sample() == "instruction")
		local board = {{ #TomTom.calls, N.TomTomArrowGuides(), current ~= nil, A.frame:IsShown() }}
		nav.taxiMap, nav.Compat.GetPlayerUnitPosition = nil, nil
		local town = N.GetTaxiNode(56)
		nav.place(town.wx, town.wy)
		stub.fire("TAXIMAP_CLOSED")
		N.Refresh()
		emit({{ board, {{ #TomTom.calls, N.TomTomArrowGuides(), current ~= nil }} }})"#
	));
	assert_eq!(out, json!([[0, false, false, true], [0, false, false]]));
}

// The ground trail reads the tilt of the view from the marker of a map pin Polestar set itself, and from no
// other (Polestar_GroundTrail/Render.lua): the bridge says whether the game's pin is that one.
#[test]
fn the_bridge_says_whether_the_game_s_pin_is_one_polestar_set() {
	let out = run(r#"
		local B, seen = N.bridges, {}
		seen[1] = B.OwnsPin() -- the game's waypoint is off: Polestar has set none
		Polestar.Set("nav.blizzardWaypoint", true)
		nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", { kind = "kill", quest = 376 }))
		seen[2] = B.OwnsPin() -- its own pin, set and tracked
		Polestar.Set("nav.blizzardWaypoint", false)
		seen[3] = B.OwnsPin() -- cleared with the setting
		emit(seen)"#);
	assert_eq!(out, json!([false, true, false]));
}

// The ground trail has its own switch for the game's waypoint (nav.worldTrailWaypoint, on by default): while the
// trail is on, the bridge sets Polestar's pin whether or not the player's own Blizzard waypoint setting is on,
// and that setting is never changed for them.
#[test]
fn with_the_ground_trail_on_its_own_switch_sets_the_game_waypoint_and_the_player_s_setting_is_left_alone() {
	let out = run(r#"
		local B, seen = N.bridges, {}
		Polestar.Set("nav.worldTrailWaypoint", true)
		nav.setWaypoint(wp(0, 100, "Kill Young Scavengers", { kind = "kill", quest = 376 }))
		seen[1] = #nav.userWaypoints -- the trail off: no pin, whatever its switch says
		Polestar.Set("nav.worldTrail", true)
		seen[2] = B.OwnsPin()
		Polestar.Set("nav.worldTrailWaypoint", false)
		seen[3] = B.OwnsPin()
		Polestar.Set("nav.worldTrailWaypoint", true)
		Polestar.Set("nav.worldTrail", false)
		seen[4] = B.OwnsPin()
		emit({ seen = seen, native = nav.userWaypoints, game = Polestar.Get("nav.blizzardWaypoint") and true or false })"#);
	assert_eq!(out["seen"], json!([0, true, false, false]));
	assert_eq!(out["native"], json!([["set", 9000, 0.45, 0.5], ["track", true], ["clear"], ["set", 9000, 0.45, 0.5], ["track", true], ["clear"]]));
	assert_eq!(out["game"], false);
}

#[test]
fn with_waypoint_ui_the_pin_is_polestar_s_only_while_it_carries_polestar_s_flag() {
	let out = run(&format!(
		r#"{WAYPOINT_UI}
		local B, seen = N.bridges, {{}}
		Polestar.Set("nav.blizzardWaypoint", true)
		target(100, 0, "Talk to Executor Arren")
		seen[1] = B.OwnsPin() -- a pin named after the target, set through Waypoint UI
		current = {{ name = "Mine", flags = "TomTom_Waypoint" }}
		seen[2] = B.OwnsPin() -- the player's own put over it
		emit(seen)"#
	));
	assert_eq!(out, json!([true, false]));
}

#[test]
fn the_arrow_takes_the_mouse_on_its_dial_only_and_the_hover_wash_sits_behind_the_dial() {
	let out = run(r#"
		local l, r, t, b = A.frame:GetHitRectInsets()
		local _, rel = A.mover:GetPoint(1)
		stub.RunScript(A.frame, "OnEnter")
		emit({ insets = { l, r, t, b }, washOnDial = rel == A.dial, washShown = A.mover:IsShown(), mouse = A.frame:IsMouseEnabled() })"#);
	// The frame is 200 wide and 64 + 66 tall; the dial is the 64 x 64 at its top centre.
	assert_eq!(out["insets"], json!([68, 68, 0, 66]), "the text under the dial does not catch the mouse");
	assert_eq!(out["washOnDial"], true, "the wash covers the dial, not the whole frame");
	assert_eq!(out["washShown"], true, "hovering still shows it");
	assert_eq!(out["mouse"], true, "the arrow is still movable");
}

#[test]
fn without_the_dial_the_text_under_it_takes_the_mouse_and_the_hover_wash() {
	let out = run_compass(
		r#"
		local seen = {}
		local function snap(tag)
			local l, r, t, b = A.frame:GetHitRectInsets()
			local _, rel = A.mover:GetPoint(1)
			seen[#seen + 1] = { tag, A.GetMode() or "hidden", A.dial:IsShown(), { l, r, t, b }, rel == A.dial }
		end
		target(100, 0, "Nightbane Shadow Weavers")
		stub.advance(0.1); snap("travel")
		nav.place(0, 0, 1)                 -- other continent
		stub.advance(0.1); snap("far")
		nav.player = nil
		stub.advance(0.1); snap("no position")
		nav.place(0, 0, 0)
		stub.advance(0.1); snap("back")
		emit(seen)"#,
	);
	// The frame is 200 wide and 64 + 66 tall: the dial at its top, the text under it.
	assert_eq!(
		out,
		json!([
			["travel", "travel", true, [68, 68, 0, 66], true],
			["far", "far", false, [0, 0, 64, 0], false],
			["no position", "nopos", false, [0, 0, 64, 0], false],
			["back", "travel", true, [68, 68, 0, 66], true]
		])
	);
}

#[test]
fn settings_apply_live_scale_alpha_visibility_pins_position_and_blizzard_waypoint_the_arrow_is_always_movable() {
	let out = run_compass(
		r#"
		local r = {}
		target(100, 0)
		stub.advance(0.1)
		Polestar.Set("nav.arrowScale", 1.5)
		Polestar.Set("nav.arrowAlpha", 0.6)
		-- A lock saved by an older build is ignored: the arrow takes the mouse and drags.
		PolestarDB.settings.nav.arrowLocked = true
		Polestar.Set("nav.arrowScale", 1.5)
		r.scale, r.alpha, r.mouse = A.frame:GetScale(), A.frame:GetAlpha(), A.frame:IsMouseEnabled()
		stub.cursor = { 900, 500 }
		stub.RunScript(A.frame, "OnMouseDown", "LeftButton")
		stub.cursor = { 910, 490 }
		stub.RunScript(A.frame, "OnMouseUp", "LeftButton")
		r.drags = A.frame:IsMovable() and Polestar.DragMoved(A.frame)
		Polestar.Set("nav.arrow", false)
		r.hidden = not A.frame:IsShown()
		Polestar.Set("nav.arrow", true)
		r.back = A.frame:IsShown()
		Polestar.Set("nav.minimapPins", false)
		r.pinOff = targetPin() == nil
		Polestar.Set("nav.minimapPins", true)
		r.pinOn = targetPin() ~= nil and targetPin():IsShown()

		-- Dragging saves the position; it is re-applied from settings.
		A.frame:ClearAllPoints()
		A.frame:SetPoint("CENTER", UIParent, "CENTER", 120, -40)
		local left, top = A.frame:GetLeft(), A.frame:GetTop()
		stub.cursor = { 900, 500 }
		stub.RunScript(A.frame, "OnMouseDown", "LeftButton")
		stub.cursor = { 920, 470 }
		stub.RunScript(A.frame, "OnMouseUp", "LeftButton")
		r.want = { point = "TOPLEFT", relPoint = "BOTTOMLEFT", x = left + 20 / 1.5, y = top - 30 / 1.5 }
		r.saved = PolestarDB.settings.nav.arrowPos
		A.frame:ClearAllPoints()
		Polestar.Set("nav.arrowScale", 1)
		local p, _, rp, x, y = A.frame:GetPoint(1)
		r.reapplied = { p, rp, x, y }
		N.ResetArrowPosition()
		p, _, rp, x, y = A.frame:GetPoint(1)
		r.reset = { p, rp, x, y }

		Polestar.Set("nav.blizzardWaypoint", true)
		target(0, 100, "Blizz")
		Polestar.Set("nav.blizzardWaypoint", false)
		r.userWaypoints = nav.userWaypoints
		emit(r)"#,
	);
	assert_eq!(out["scale"], 1.5);
	assert_eq!(out["alpha"], 0.6);
	assert_eq!(out["mouse"], true, "the arrow always takes the mouse");
	assert_eq!(out["drags"], true, "a drag moves it, whatever an old lock says");
	assert_eq!(out["hidden"], true);
	assert_eq!(out["back"], true);
	assert_eq!(out["pinOff"], true);
	assert_eq!(out["pinOn"], true);
	assert_eq!(out["saved"], out["want"], "where the pointer left it, by its corner (the arrow at 1.5)");
	assert_eq!(out["reapplied"], json!(["TOPLEFT", "BOTTOMLEFT", out["want"]["x"], out["want"]["y"]]));
	assert_eq!(out["reset"], json!(["TOP", "TOP", 0, -140]));
	assert_eq!(out["userWaypoints"], json!([["set", 9000, 0.5, 0.45], ["track", true], ["set", 9000, 0.45, 0.5], ["track", true], ["clear"]]));
}

#[test]
fn with_the_lock_on_only_a_shift_drag_moves_the_arrow_and_the_movable_wash_shows_only_with_shift_held() {
	let out = run(r#"
		local r = {}
		target(100, 0)
		stub.advance(0.1)
		local f = A.frame
		local function hover()
			stub.RunScript(f, "OnEnter")
			local seen = { A.mover:IsShown(), GameTooltip.lines[2] }
			stub.RunScript(f, "OnLeave")
			return seen
		end
		-- A press, the pointer's travel, the release (ns.DragWindow): did the arrow move?
		local function drag()
			stub.cursor = { 900, 500 }
			stub.RunScript(f, "OnMouseDown", "LeftButton")
			stub.cursor = { 910, 490 }
			stub.RunScript(f, "OnMouseUp", "LeftButton")
			return Polestar.DragMoved(f)
		end
		r.unlocked = { drag(), hover() }
		Polestar.Set("ui.lockHud", true)
		r.locked = { drag(), hover() }
		r.mouse = f:IsMouseEnabled()
		stub.keys.shift = true
		r.shift = { drag(), hover() }
		-- Shift let go mid-drag: the drag carries on and its end saves the spot.
		local left, top = f:GetLeft(), f:GetTop()
		stub.cursor = { 900, 500 }
		stub.RunScript(f, "OnMouseDown", "LeftButton")
		stub.keys.shift = false
		stub.cursor = { 980, 520 }
		stub.RunScript(f, "OnMouseUp", "LeftButton")
		r.saved = PolestarDB.settings.nav.arrowPos
		r.want = { point = "TOPLEFT", relPoint = "BOTTOMLEFT", x = left + 80, y = top + 20 }
		emit(r)"#);
	assert_eq!(out["unlocked"], json!([true, [true, "Drag to move."]]), "off by default: a plain drag moves it");
	assert_eq!(out["locked"], json!([false, [false, "Shift-drag to move."]]), "locked: a plain drag does nothing, no wash");
	assert_eq!(out["mouse"], true, "locked, the arrow still takes the mouse for clicks");
	assert_eq!(out["shift"], json!([true, [true, "Shift-drag to move."]]), "locked: Shift-drag moves it");
	assert_eq!(out["saved"], out["want"], "where the pointer let go, by its corner");
}

#[test]
fn with_the_lock_on_a_drag_that_does_not_move_the_arrow_does_not_save_its_spot() {
	let out = run(r#"
		target(100, 0)
		stub.advance(0.1)
		local f = A.frame
		Polestar.Set("ui.lockHud", true)
		local function drag()
			stub.cursor = { 900, 500 }
			stub.RunScript(f, "OnMouseDown", "LeftButton")
			stub.cursor = { 910, 490 }
			stub.RunScript(f, "OnMouseUp", "LeftButton")
		end
		drag()
		local refused = Polestar.Get("nav.arrowPos") == nil
		stub.keys.shift = true
		drag()
		emit({ refused = refused, shift = Polestar.Get("nav.arrowPos") ~= nil })"#);
	assert_eq!(out["refused"], true, "a plain drag on the locked arrow leaves nav.arrowPos alone");
	assert_eq!(out["shift"], true, "a Shift-drag still saves the spot");
}

#[test]
fn eta_appears_while_closing_in_at_running_speed() {
	let out = run_compass(
		r#"
		target(300, 0)
		stub.advance(0.2)
		local before = A.etaText:IsShown()
		for _ = 1, 40 do                   -- 7 yd/s for 2 s
			nav.place(nav.player.wx + 0.35, 0)
			stub.advance(0.05)
		end
		local shown, text = A.etaText:IsShown(), A.etaText:GetText()
		local _, size = A.etaText:GetFont()
		local color = { A.etaText:GetTextColor() }
		Polestar.Set("nav.arrowEta", false)
		emit({ before = before, shown = shown, text = text, off = not A.etaText:IsShown(), size = size, color = color,
			mover = { N.Wash("mover") } })"#,
	);
	assert_eq!(out["before"], false);
	assert_eq!(out["shown"], true);
	assert_eq!(out["off"], true, "nav.arrowEta off hides it immediately");
	assert_eq!(out["size"], 12, "the ETA line is 12px");
	// Fallback palette (no Theme loaded): text 0.969,0.973,0.992 (Dusk), here at 80%.
	assert_eq!(out["color"], json!([0.969, 0.973, 0.992, 0.8]), "the ETA reads in text at 80%");
	assert_eq!(out["mover"], json!([1, 1, 1, 0.06]), "the movable hint is the ink \"mover\" wash");
	// 286 yd left at ~7 yd/s: about 41 s.
	let eta = text(&out["text"]);
	let secs = mmss(eta);
	assert!((36.0..=46.0).contains(&secs), "ETA {eta}");
}

#[test]
fn world_map_pins_target_and_open_goals_on_the_viewed_map_with_tooltip_and_click_to_target() {
	let out = run(r#"
		local m, x, y = nav.mapPoint(100, 0)
		nav.engine.views[1] = { index = 1, goals = {
			{ index = 1, status = "active", text = "Target goal", map = m, x = x, y = y },
			{ index = 2, status = "pending", text = "Other goal", map = 9000, x = 60, y = 60 },
			{ index = 3, status = "done", text = "Done goal", map = 9000, x = 70, y = 70 },
			{ index = 4, status = "active", text = "Elsewhere", map = 9001, x = 50, y = 50 },
		} }
		nav.setWaypoint(wp(100, 0, "Target goal"))
		nav.showWorldMap(9000)
		local pins = nav.pins()
		local r = { count = #pins, pins = {} }
		for _, pin in ipairs(pins) do
			r.pins[#r.pins + 1] = { layer = pin.data.layer.name, label = nav.tooltipOf(pin)[1], x = pin.data.x / 100, y = pin.data.y / 100,
				size = math.floor(pin.width * 10 + 0.5) / 10, shown = pin:IsShown() }
		end
		r.tooltip = nav.tooltipOf(pins[1])
		nav.click(pins[2], "LeftButton")
		r.retarget = N.GetTarget().label
		r.after = #nav.pins()
		Polestar.Set("nav.worldPins", false)
		r.off = #nav.pins()
		nav.showWorldMap(9001)
		Polestar.Set("nav.worldPins", true)
		r.otherMap = #nav.pins()
		emit(r)"#);
	assert_eq!(out["count"], 2);
	assert_eq!(out["pins"][0], json!({ "layer": "nav.target", "label": "Target goal", "x": 0.5, "y": 0.45, "size": 22.4, "shown": true }));
	assert_eq!(out["pins"][1], json!({ "layer": "nav.goals", "label": "Other goal", "x": 0.6, "y": 0.6, "size": 16, "shown": true }));
	assert_eq!(out["tooltip"], json!(["Target goal", "100 yd"]));
	assert_eq!(out["retarget"], "Other goal");
	assert_eq!(out["after"], 2, "pins rebuilt around the new target");
	assert_eq!(out["off"], 0);
	assert_eq!(out["otherMap"], 1, "only the goal on the viewed map");
}

// #1653: a click on the pin of one of the step's goals leads the arrow there through the Engine (Engine.AimGoal), as
// a click on its line in the guide window does, so a click on the arrow still moves on through the goal's spots; a
// point picked by hand there held the arrow on one place. A goal whose quest waits for its accept leaves the arrow on
// the accept and says so (#1385). An Along the way goal's pin still sets a point.
#[test]
fn a_click_on_a_step_goal_s_map_pin_aims_the_engine_so_the_arrow_still_moves_on_through_its_spots() {
	let out = run(r#"
		local m, x, y = nav.mapPoint(100, 0)
		nav.engine.views[1] = { index = 1, goals = {
			{ index = 1, status = "active", text = "Target goal", map = m, x = x, y = y },
			{ index = 2, status = "active", text = "Accept Silver of the Waves", map = 9000, x = 60, y = 60 },
		} }
		function nav.Engine.GetAlong() return { { goals = { { index = 1, status = "active", text = "Along goal", map = 9000, x = 30, y = 30 } } } } end
		local aimed, cycled, answer = {}, nil, true
		function nav.Engine.AimGoal(s, g)
			aimed[#aimed + 1] = { s, g }
			if answer ~= true then return false, "accept", "Silver of the Waves" end
			local _, sx, sy = nav.mapPoint(-100, 0)
			nav.setWaypoint({ map = 9000, x = 60, y = 60, label = "Accept Silver of the Waves", stepIndex = 1, goalIndex = 2, kind = "accept", r = 8,
				area = 15, spots = { { x = 60, y = 60, r = 15 }, { x = sx, y = sy, r = 15 } }, spot = 1 })
			return true
		end
		function nav.Engine.CycleSpot(s, g, i) cycled = { s, g, i or 0 }; return 2 end
		local said = {}
		function UIErrorsFrame.AddMessage(_, message) said[#said + 1] = message end
		local function pinFor(label)
			for _, pin in ipairs(nav.pins()) do
				if pin.data.layer.name == "nav.goals" and nav.tooltipOf(pin)[1] == label then return pin end
			end
		end
		nav.setWaypoint(wp(100, 0, "Target goal"))
		nav.showWorldMap(9000)
		local r = {}
		nav.click(pinFor("Accept Silver of the Waves"), "LeftButton")
		r.aimed = { aimed[1], N.IsOverride(), N.GetTarget().goalIndex }
		r.next = { N.NextSpot(), cycled }
		nav.setWaypoint(wp(100, 0, "Target goal"))
		nav.click(pinFor("Along goal"), "LeftButton")
		r.along = { #aimed, N.IsOverride(), N.GetTarget().label }
		N.ReleaseTarget()
		answer = false
		nav.click(pinFor("Accept Silver of the Waves"), "LeftButton")
		r.accept = { aimed[#aimed], N.IsOverride(), said[1] or false }
		emit(r)"#);
	assert_eq!(out["aimed"], json!([[1, 2], false, 2]), "the Engine's waypoint, not a point by hand");
	assert_eq!(out["next"], json!([true, [1, 2, 0]]), "a click on the arrow moves on to the goal's next spot");
	assert_eq!(out["along"], json!([1, true, "Along goal"]), "an Along the way goal: a point, the Engine not asked");
	assert_eq!(out["accept"], json!([[1, 2], false, "Take “Silver of the Waves” first"]));
}

#[test]
fn a_step_change_waits_for_the_engine_waypoint_no_stale_re_apply_no_second_chime_no_tomtom_churn() {
	let out = run(r#"
		nav.withTomTom()
		local announced = {}
		Polestar.On("WAYPOINT_CHANGED", function(w) announced[#announced + 1] = w and w.label or "nil" end)
		-- The real Engine order: STEP_CHANGED while the old waypoint is still stored,
		-- then the new waypoint and WAYPOINT_CHANGED.
		local function engineStep(i, w)
			nav.engine.step = i
			Polestar.Fire("STEP_CHANGED", i)
			nav.engine.waypoint = w
			Polestar.Fire("WAYPOINT_CHANGED", w)
		end
		nav.setWaypoint(wp(20, 0, "Goto A"))
		nav.place(15, 0)                                 -- arrive at A
		stub.advance(0.2)
		local chimes = #stub.sounds
		local calls = #TomTom.calls
		engineStep(2, wp(300, 0, "Next B", { stepIndex = 2 }))
		stub.advance(0.2)
		local r = { chimesAfter = #stub.sounds - chimes, tomtom = {}, target = N.GetTarget().label }
		for i = calls + 1, #TomTom.calls do
			local c = TomTom.calls[i]
			r.tomtom[#r.tomtom + 1] = c.op .. (c.title and (" " .. c.title) or "")
		end
		-- With an override held, the step change drops it once the new waypoint is known.
		local m, x, y = nav.mapPoint(0, 300)
		N.SetTarget(m, x, y, "Mine")
		engineStep(3, wp(-300, 0, "Next C", { stepIndex = 3 }))
		stub.advance(0.1)
		r.afterOverride = N.GetTarget().label
		-- Same waypoint, no WAYPOINT_CHANGED: the override still goes, after the dispatch.
		N.SetTarget(m, x, y, "Mine again")
		nav.engine.step = 4
		Polestar.Fire("STEP_CHANGED", 4)
		r.duringDispatch = N.GetTarget().label
		stub.advance(0.1)
		r.settled = N.GetTarget().label
		r.announced = announced
		emit(r)"#);
	assert_eq!(out["chimesAfter"], 0, "arriving once chimes once");
	assert_eq!(out["tomtom"], json!(["remove", "add Next B"]), "one swap straight to the new point");
	assert_eq!(out["target"], "Next B");
	assert_eq!(out["afterOverride"], "Next C");
	assert_eq!(out["duringDispatch"], "Mine again");
	assert_eq!(out["settled"], "Next C");
	assert_eq!(out["announced"], json!(["Goto A", "Next B", "Mine", "Next C", "Mine again", "Next C"]));
}

#[test]
fn the_eta_closing_speed_ignores_out_of_band_refreshes() {
	let out = run_compass(
		r#"
		target(600, 0)
		stub.advance(0.2)
		local etas = {}
		for i = 1, 100 do                                -- 7 yd/s for 5 s, refreshing every 0.5 s
			nav.place(nav.player.wx + 0.35, 0)
			stub.advance(0.05)
			if i % 10 == 5 then A:Refresh() end
			if i > 60 and i % 10 == 0 then etas[#etas + 1] = A.etaText:GetText() end
		end
		emit({ etas = etas, dist = N.GetDistance() })"#,
	);
	let secs: Vec<f64> = out["etas"].as_array().unwrap().iter().map(|t| mmss(text(t))).collect();
	let expected = num(&out["dist"]) / 7.0;
	// Over a minute the time is shown in 5 s steps (#4209): within one step.
	for s in &secs {
		assert!((s - expected).abs() <= 5.0, "ETA {s} s vs {expected:.0} s ({})", out["etas"]);
	}
}

#[test]
fn polestar_way_without_a_position_here_says_so_not_how_to_type_it() {
	let out = run(r#"
		local function way(msg)
			stub.messages = {}
			SlashCmdList.POLESTAR(msg)
			local t = N.GetTarget()
			return { msgs = #stub.messages > 0 and stub.messages or "none", target = t and t.label or "nil" }
		end
		local r = {}
		nav.place(0, 0, 1)                 -- other continent: the game gives no map position
		r.noPosition = way("way 40 60 Mine")
		nav.place(0, 0, 0)
		r.malformed = way("way 40")
		r.valid = way("way 40 60 Mine")
		emit(r)"#);
	assert_eq!(
		out["noPosition"],
		json!({
			"msgs": ["|cff4fd1c5Polestar|r: No position here: the game gives none in instances and on some maps."],
			"target": "nil"
		})
	);
	assert_eq!(out["malformed"], json!({ "msgs": ["|cff4fd1c5Polestar|r: Usage: /polestar way <x> <y> [label]"], "target": "nil" }));
	assert_eq!(out["valid"], json!({ "msgs": "none", "target": "Mine" }));
}

#[test]
fn the_steps_ahead_get_numbered_pins_fading_with_distance_steps_together_share_one_and_the_layer_is_off_by_default() {
	let out = run(r#"
		local views = {
			[3] = { status = "current", goals = { { map = 1429, x = 40, y = 40, status = "active" } } },
			[4] = { title = "Goldshire", status = "upcoming", goals = { { status = "active" }, { map = 1429, x = 42, y = 65, status = "pending" } } },
			[5] = { status = "na", goals = { { map = 1429, x = 10, y = 10, status = "pending" } } },
			[6] = { title = "The inn", status = "upcoming", goals = { { map = 1429, x = 42.2, y = 65.1, status = "pending" } } },
			[7] = { title = "Mine", status = "upcoming", goals = { { map = 1429, x = 38, y = 80, status = "pending" } } },
		}
		Polestar.Engine = { GetLiveStep = function() return 3 end, GetStepCount = function() return 7 end, GetStepView = function(i) return views[i] end }
		Polestar.Set("ui.upcoming", 3)
		local pins = N.upcoming.Build()
		local out = { off = Polestar.Get("nav.upcomingPins") }
		for i, p in ipairs(pins) do out[i] = { text = p.text, tip = p.tooltip, alpha = p.color[4] } end
		emit(out)"#);
	assert_eq!(out["off"], false);
	assert_eq!(out["1"], json!({ "text": "4+", "tip": "Step 4: Goldshire\nStep 6: The inn", "alpha": 1 }));
	assert_eq!(out["2"]["text"], "7");
	assert!((out["2"]["alpha"].as_f64().unwrap() - 0.35).abs() < 1e-9, "the third step ahead is the faintest");
}

// #3580: a step ahead meant for a group (an escort) or that asks for care carries the guide window's two-heads mark on
// its numbered pin too (UI.StepMark, the same rule), top-right, in the warning colour for a group and muted for care;
// its reason in the tooltip. A pin two steps share takes the group's. A step with neither has none.
#[test]
fn a_step_ahead_for_a_group_carries_the_two_heads_mark_on_its_numbered_pin_3580() {
	// The guide window's rule itself (UI/UI.lua's StepMark) and the theme's colours and media; UI.lua reads Compat at
	// load, so Init.lua's namespace gets the stub's (as nav-handoff.rs does).
	let before = r#"
do
	local load = loadfile
	function loadfile(file)
		local chunk, err = load(file)
		if not chunk or not file:match("[/\\]Polestar[/\\]Core[/\\]Init%.lua$") then return chunk, err end
		return function(name, ns)
			chunk(name, ns)
			ns.Compat = stub.nav.Compat
			ns.Compat.Readable = ns.Compat.Readable or function(v) return v end
			ns.Compat.AddOnPresent = ns.Compat.AddOnPresent or function() return false end
		end
	end
end"#;
	let files = ["Core/Init.lua", "Theme/Theme.xml", "Nav/Nav.xml", "UI/UI.lua"];
	let script = format!(
		"{PRELUDE}{}",
		r#"
		local views = {
			[1] = { status = "current", goals = { { map = 1429, x = 40, y = 40, status = "active" } } },
			[2] = { title = "Escort", status = "upcoming", goals = { { map = 1429, x = 42, y = 65, status = "pending", escort = true } } },
			[3] = { title = "Elites", status = "upcoming", goals = { { map = 1429, x = 60, y = 20, status = "pending", party = { kind = "elite", near = true } } } },
			[4] = { title = "Plain", status = "upcoming", goals = { { map = 1429, x = 20, y = 80, status = "pending" } } },
			[5] = { title = "Shared", status = "upcoming", goals = { { map = 1429, x = 60.1, y = 20.1, status = "pending", escort = true } } },
		}
		Polestar.Engine = { GetLiveStep = function() return 1 end, GetStepCount = function() return 5 end, GetStepView = function(i) return views[i] end }
		Polestar.Set("ui.upcoming", 4)
		local pins = N.upcoming.Build()
		local T = Polestar.Theme
		local warn, muted = { T.Color("warning") }, { T.Color("textMuted") }
		local out = {}
		for i, p in ipairs(pins) do
			local c = p.corner
			out[i] = { text = p.text, state = c and c.state or false, tex = c and c.tex == T.Media("icon-group") or false,
				warn = c and c.color[1] == warn[1] and c.color[2] == warn[2] and c.color[3] == warn[3] or false, tip = p.tooltip }
		end
		emit(out)"#
	);
	let out = emitted(&RunAddon { stubs: vec!["stub_nav.lua"], before: before.into(), addons: vec![Addon::files("Polestar", &files)], login: true, script, ..Default::default() }).remove(0);
	assert_eq!(out[0]["state"], "group", "{out}");
	assert_eq!(out[0]["tex"], true);
	assert_eq!(out[0]["warn"], true);
	assert_eq!(out[0]["tip"], "Step 2: Escort (Group, or careful: an escort that can go wrong)", "the reason in the tooltip");
	assert_eq!((out[1]["text"].as_str(), out[1]["state"].as_str()), (Some("3+"), Some("group")), "careful and group on one pin: the group's");
	assert_eq!(out[2]["state"], false);
}

// #3197 (Vesper): with the guide's pins on too, a later step's numbered pin sat under the pin of the same place (the
// numbered layer drew lowest of all). It draws over the guide's own pins (the step's goals 10, spawn spots 15-20, While
// you're here 40, Nav/Layers.lua), and since #4127 over the travel route's stops (50) and the arrow's target (100) too.
#[test]
fn the_numbered_pins_draw_over_the_guide_pins_of_the_same_place_3197() {
	let out = run(r#"
		local views = {
			[1] = { status = "current", goals = { { map = 1429, x = 40, y = 40, status = "active" } } },
			[2] = { title = "Goldshire", status = "upcoming", goals = { { map = 1429, x = 42, y = 65, status = "pending" } } },
		}
		Polestar.Engine = { GetLiveStep = function() return 1 end, GetStepCount = function() return 2 end, GetStepView = function(i) return views[i] end }
		local pins = N.upcoming.Build()
		emit({ priority = pins[1].priority })"#);
	let p = out["priority"].as_f64().unwrap();
	assert!(p > 100.0, "over the goal, spot, While you're here, route stop and target pins: {p}");
}

// #4127 (Vesper): the arrow's target on the place of a step ahead (the next step at the same place) covered that
// step's number: the numbered layer drew under the target. Drawn on both surfaces, the number lands over the target.
#[test]
fn a_step_aheads_number_draws_over_the_arrows_target_at_the_same_place_4127() {
	let out = run(r#"
		local m, x, y = nav.mapPoint(40, 0)
		local views = {
			[1] = { status = "current", goals = { { map = 1429, x = 10, y = 10, status = "active" } } },
			[2] = { title = "Kobolds", status = "upcoming", goals = { { map = m, x = x, y = y, status = "pending" } } },
		}
		Polestar.Engine = { GetLiveStep = function() return 1 end, GetStepCount = function() return 2 end, GetStepView = function(i) return views[i] end }
		Polestar.Set("nav.upcomingPins", true)
		N.SetTarget(m, x, y, "Kobolds")
		stub.advance(0.1)
		nav.showWorldMap(m)
		local order = {}
		for i, f in ipairs(Pins.GetWorldFrames()) do order[f.data.layer.name] = i end
		local level = {}
		for _, name in ipairs({ "nav.target", "nav.upcoming" }) do
			local f = Pins.GetMinimapFrames(name)[1]
			level[name] = f and f:GetFrameLevel() or false
		end
		emit({ order = order, level = level })"#);
	let (o, l) = (&out["order"], &out["level"]);
	assert!(o["nav.target"].is_number() && o["nav.upcoming"].is_number(), "both on the world map: {out}");
	assert!(num(&o["nav.upcoming"]) > num(&o["nav.target"]), "world map: the number draws after the target: {out}");
	assert!(l["nav.target"].is_number() && l["nav.upcoming"].is_number(), "both on the minimap: {out}");
	assert!(num(&l["nav.upcoming"]) > num(&l["nav.target"]), "minimap: the number's frame level is over the target's: {out}");
}

// #2993 (imp): the arrow's target at the place of a travel route's stop (the flight master by the target) showed two pin
// glyphs on one medallion. Every world-map pin was at one frame level, so which glyph and medallion won where two pins
// met was the game's to say. A frame level a priority now, as the minimap's: the pin of a higher priority is a level
// over every lower one, pins of one priority share a level.
#[test]
fn world_map_pins_stack_a_frame_level_a_priority_so_the_target_covers_the_route_stop_2993() {
	let out = run(r#"
		local m, x, y = nav.mapPoint(40, 0)
		local at = function(priority) return { map = m, x = x, y = y, icon = "map:stop", priority = priority } end
		Pins.SetLayer("test.stop", { at(50) }, { world = true })
		Pins.SetLayer("test.other", { at(50) }, { world = true })
		N.SetTarget(m, x, y, "Kobolds")
		stub.advance(0.1)
		nav.showWorldMap(m)
		local level = {}
		for _, f in ipairs(Pins.GetWorldFrames()) do level[f.data.layer.name] = f:GetFrameLevel() end
		emit(level)"#);
	assert!(out["test.stop"].is_number() && out["nav.target"].is_number(), "both on the world map: {out}");
	assert!(num(&out["nav.target"]) > num(&out["test.stop"]), "the target's frame is over the route stop's: {out}");
	assert_eq!(out["test.stop"], out["test.other"], "pins of one priority share a level: {out}");
}

// #3631 (imp): While you're here handed in step 90's quest while the guide was at step 86, and step 90's numbered
// pin stayed on the map: the layer was redrawn only when the guide's own step changed. A quest-log event redraws it
// (debounced); with the pins off nothing is asked.
#[test]
fn a_later_step_done_out_of_turn_loses_its_numbered_pin_on_the_quest_log_event_3631() {
	let out = run(r#"
		local views = {
			[1] = { status = "current", goals = { { map = 1429, x = 40, y = 40, status = "active" } } },
			[2] = { title = "Goldshire", status = "upcoming", goals = { { map = 1429, x = 42, y = 65, status = "pending" } } },
			[3] = { title = "Mine", status = "upcoming", goals = { { map = 1429, x = 38, y = 80, status = "pending" } } },
		}
		local builds = 0
		Polestar.Engine = { GetLiveStep = function() return 1 end, GetStepCount = function() return 3 end,
			GetStepView = function(i) builds = builds + 1; return views[i] end }
		local shown
		Polestar.Pins = { SetLayer = function(_, pins) shown = {} for i, p in ipairs(pins) do shown[i] = p.text end end,
			ClearLayer = function() shown = {} end }
		Polestar.Set("nav.upcomingPins", true)
		stub.advance(0.1)
		local before = shown
		views[2].status = "done"
		stub.fire("QUEST_TURNED_IN", 90, 0, 0)
		stub.fire("QUEST_LOG_UPDATE")
		stub.advance(0.6)
		local after = shown
		Polestar.Set("nav.upcomingPins", false)
		stub.advance(0.1)
		builds = 0
		stub.fire("QUEST_LOG_UPDATE")
		stub.advance(0.6)
		emit({ before = before, after = after, offBuilds = builds })"#);
	assert_eq!(out["before"], json!(["2", "3"]));
	assert_eq!(out["after"], json!(["3"]), "the done step's pin goes without a step change");
	assert_eq!(out["offBuilds"], 0, "pins off: the quest log's events build nothing");
}

#[test]
fn hide_only_the_number_of_an_upcoming_pin_exactly_on_the_target_4282() {
	let out = run(r#"
		local views = {
			[1] = { status = "current", goals = {} },
			[2] = { title = "Here", status = "upcoming", goals = { { map = 1429, x = 42, y = 65, status = "pending" } } },
			[3] = { title = "There", status = "upcoming", goals = { { map = 1429, x = 60, y = 20, status = "pending" } } },
		}
		Polestar.Engine = { GetLiveStep = function() return 1 end, GetStepCount = function() return 3 end, GetStepView = function(i) return views[i] end }
		N.SetTarget(1429, 42, 65, "Target")
		local function snap()
			local p = N.upcoming.Build()
			return { p[1].text or false, p[2].text or false, p[1].tooltip, p[1].priority }
		end
		local before = snap()
		Polestar.Set("nav.hideTargetOverlapNumber", true)
		local hidden = snap()
		Polestar.Set("nav.upcomingPins", true)
		N.SetTarget(1429, 42, 65, "Target")
		stub.runTimers()
		local layer = Pins.GetLayer("nav.upcoming")
		local first = layer[1].text or false
		N.SetTarget(1429, 42.01, 65, "Nearby")
		stub.runTimers()
		layer = Pins.GetLayer("nav.upcoming")
		local nearby = snap()
		emit({ before = before, hidden = hidden, nearby = nearby, refresh = { first, layer[1].text or false } })"#);
	assert_eq!(out["before"], json!(["2", "3", "Step 2: Here", 110]));
	assert_eq!(out["hidden"], json!([false, "3", "Step 2: Here", 110]));
	assert_eq!(out["nearby"], json!(["2", "3", "Step 2: Here", 110]));
	assert_eq!(out["refresh"], json!([false, "2"]));
}
