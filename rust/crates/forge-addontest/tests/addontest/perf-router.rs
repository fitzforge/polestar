//! The walking router's next-frame scheduling (Polestar_Nav/Routing/PathJobs.lua, Path.after) runs on a frame of
//! Polestar_Nav's own, made as it loads, not on C_Timer: the game's addon profiler blames a timer on the addon whose
//! code path made it, and each pump arms the next, so a C_Timer chain passed the blame of whatever first asked for
//! a search (a Polestar handler, a skin's OnUpdate) on to every slice after it. Fitz's 0.4.4 probes: 3.7 s of the
//! router's slices in 5 minutes, Polestar_Nav's own figure 0, Polestar_Skins 154 frames over 5 ms. A frame's
//! OnUpdate is blamed on the addon that made the frame.
//!
//! The callbacks run once each, on the next frame, in the order asked, and make no C_Timer timer; one asked from a
//! callback waits for the frame after; a failing one goes to the error handler and the others still run.

use forge_addontest::{emitted, Addon, RunAddon};

#[test]
fn path_after_runs_its_callbacks_next_frame_on_its_own_frame_never_a_timer() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_encoding.lua"],
		addons: vec![Addon::name("Polestar_Nav")],
		script: r#"
local Path = Polestar_NavEngine
local order, errs, timers = {}, {}, 0
geterrorhandler = function() return function(e) errs[#errs + 1] = tostring(e) end end
for _, k in ipairs({ "After", "NewTimer", "NewTicker" }) do
	local f = C_Timer[k]
	C_Timer[k] = function(...) timers = timers + 1; return f(...) end
end
Path.after(function()
	order[#order + 1] = "a"
	Path.after(function() order[#order + 1] = "c" end)
end)
Path.after(function() error("boom") end)
Path.after(function() order[#order + 1] = "b" end)
local same = #order
stub.advance(0.016)
local first = table.concat(order, ",")
stub.advance(0.016)
local second = table.concat(order, ",")
stub.advance(0.016)
emit({ same = same, first = first, second = second, third = table.concat(order, ","), errs = #errs, timers = timers })
"#
		.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["same"], 0, "nothing runs in the frame it is asked in: {out}");
	assert_eq!(out["first"], "a,b", "the next frame runs them in order, past the failing one: {out}");
	assert_eq!(out["second"], "a,b,c", "one asked from a callback runs the frame after: {out}");
	assert_eq!(out["third"], "a,b,c", "each runs once: {out}");
	assert_eq!(out["errs"], 1, "the failure went to the error handler: {out}");
	assert_eq!(out["timers"], 0, "no C_Timer timer: {out}");
}
