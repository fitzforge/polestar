//! An arrow fixed on Goldshire while the player walks away for one minute (#4956).
//! Set POLESTAR_GOAL_PROFILE=1 for the thread CPU clock; POLESTAR_GOAL_BUDGET=0.5 caps its slice in ms.
//! Run with --nocapture to see every ask and the worst simulated frame.
use flate2::read::ZlibDecoder;
use forge_addontest::run::{lua_string, run_addon_with_setup, stubs_dir};
use forge_addontest::{Addon, RunAddon};
use serde_json::Value;
use std::io::Read;

fn replay(radius: u8, reuse: bool) -> Value {
	let options = RunAddon {
		stubs: vec!["stub_nav.lua", "stub_encoding.lua"],
		before: r#"
-- The client inflates walking maps in native code. Base64 uses the usual stub.
C_EncodingUtil.DecompressString = nativeInflate
local b = stub.nav.maps[9000]
b.left,b.right,b.top,b.bottom = 1535.417,-1935.417,-7939.583,-10254.166
stub.nav.level,stub.nav.faction = 60,"Alliance"
stub.nav.Compat.GetPlayerUnitPosition = function()
	local p = stub.nav.player
	return p.wx,p.wy,p.z,p.c
end
-- Give the sliced scheduler a repeatable work clock within each simulated frame.
local frame,work
if os.getenv("POLESTAR_GOAL_PROFILE")=="1" then
	debugprofilestop=function()
		local now=os.clock()*1000
		if frame~=stub.now then frame,work=stub.now,now end
		return frame*1000+now-work
	end
else
	debugprofilestop=function()
		if frame~=stub.now then frame,work=stub.now,0 end
		work=work+.02
		return frame*1000+work
	end
end"#
			.into(),
		addons: vec![Addon::name("Polestar_Nav"), Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])],
		login: true,
		script: format!("assert(loadfile({}))({radius},{reuse})", lua_string(&stubs_dir().join("nav_goal_minute.lua").to_string_lossy())),
		..Default::default()
	};
	run_addon_with_setup(&options, |lua| {
		let inflate = lua.create_function(|lua, bytes: mlua::String| {
			let mut raw = Vec::new();
			let input = bytes.as_bytes();
			match ZlibDecoder::new(input.as_ref()).read_to_end(&mut raw) {
				Ok(_) => lua.create_string(raw).map(Some),
				Err(_) => Ok(None),
			}
		})?;
		lua.globals().set("nativeInflate", inflate)
	})
	.unwrap()
	.emitted
	.remove(0)
}

#[test]
fn walking_away_from_one_elwynn_goal_for_a_minute_reuses_work() {
	let control = replay(0, false);
	let kept = replay(0, true);
	assert_eq!(kept["frames"], 3600);
	let start = kept["startDistance"].as_f64().unwrap();
	assert!((575.0..580.0).contains(&start));
	assert!(kept["endDistance"].as_f64().unwrap() > 935.0 && kept["yards"].as_f64().unwrap() > 415.0);
	assert_eq!(kept["endDistance"], control["endDistance"]);
	let ordinary = control["asks"].as_array().unwrap();
	let warm = kept["asks"].as_array().unwrap();
	assert!(ordinary.len() >= 2);
	assert!(warm.iter().any(|a| a["warm"] == true && a["hit"] == true));
	let work = |asks: &[Value]| -> u64 { asks.iter().map(|a| a["expansions"].as_u64().unwrap()).sum() };
	let profiling = std::env::var("POLESTAR_GOAL_PROFILE").as_deref() == Ok("1");
	if !profiling {
		assert_eq!(ordinary.len(), warm.len());
		assert!(work(warm) < work(ordinary), "search expansions, control {} / reuse {}", work(ordinary), work(warm));
	}
	for (mode, run, asks) in [("control", &control, ordinary), ("reuse", &kept, warm)] {
		eprintln!("walk-away minute, native inflater, {mode}: {} full re-asks, {} total expansions, worst simulated frame {:.2} ms CPU", asks.len(), work(asks), run["worstFrameMs"].as_f64().unwrap());
		for (i, a) in asks.iter().enumerate() {
			let cpu = a["cpuMs"].as_f64().unwrap();
			assert!(cpu > 0.0);
			eprintln!("  ask {}: {} expansions, {cpu:.2} ms CPU, {} slices", i + 1, a["expansions"], a["slices"]);
		}
	}
}

#[test]
fn a_short_sideways_walk_keeps_a_visible_forward_point_without_a_full_reask() {
	for radius in [4, 6, 10] {
		let r = replay(radius, true);
		assert!((r["offset"].as_f64().unwrap() - f64::from(radius)).abs() < 1e-6);
		assert_eq!(r["visible"], true);
		assert!(r["gap"].as_f64().unwrap() < 1e-6 && r["aimAlong"].as_f64().unwrap() > r["along"].as_f64().unwrap());
		assert_eq!(r["askCount"], 0);
	}
}
