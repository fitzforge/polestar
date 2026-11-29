//! A guide-tab switch stays one quick frame (0.4.4 probes: every switch between a leveling guide and a profession
//! guide made a 100-130 ms frame). Against the whole addon on the stubbed world with the Horde guide pack (its part
//! loaded as the client loads it), an Undead in Ashenvale with the Ashenvale leveling guide and Tailoring open in
//! two tabs, the Atlas look:
//!
//!   - a switch between the two tabs, and the frame after it, under SWITCH_MS and SWITCH_KIB (the median of the
//!     switches of a round, the fastest of ROUNDS rounds). The route plans and chain quests (Core/RoutePlan.lua) are
//!     kept across a switch between the same open guides: rebuilding them walked every guide of both tabs' chains on
//!     each switch (17-24 ms of a switch here);
//!   - with the guide menu open, its cards are drawn once for a switch, not once for GUIDE_CHANGED and again for
//!     TABS_CHANGED in the same frame (each draw redraws every card), and they show the tab switched to;
//!   - the guide window is drawn once for a switch, for its STEP_CHANGED, not for GUIDE_CHANGED as well (the first
//!     draw was thrown away at once: about 120 KiB of a switch on the 0.4.4 try tree), and it shows the tab's step.
//!
//! Addon time is CPU time (os.clock) of the switch's own call and every handler, OnUpdate script and timer of the
//! frame after it; allocations are what the Lua state allocated with the collector stopped. The milliseconds are
//! scaled as settings-perf.rs scales its budgets (the reference handler's timing against REF_BASELINE). Measured
//! on next 07a8b86baf (2026-11-29, a busy machine: reference 16-18 ms, so scaled by 2.3-2.6): a switch 46 ms and
//! 953 KiB before (18 ms at the baseline), 21 ms and 688 KiB after (9 ms at the baseline).

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{assert_timing, emitted, Addon, RunAddon};
use serde_json::Value;

const ROUNDS: u32 = 3;
const SWITCH_MS: f64 = 12.0;
const SWITCH_KIB: f64 = 800.0;
const REF_BASELINE: f64 = 6.95;
const CPU_CLOCK: bool = !cfg!(windows);

fn pack(name: &str) -> String {
	let dir = addons_dir().join(name);
	if !dir.exists() {
		return String::new();
	}
	let files = dir_files(&dir).unwrap_or_else(|e| panic!("{e}"));
	let list: Vec<String> = files.iter().map(|f| lua_string(&f.to_string_lossy())).collect();
	format!("stub.packs[{}] = {{ {} }}\n", lua_string(name), list.join(", "))
}

const WORLD: &str = r#"
local w = stub.world
w.faction, w.race, w.raceName, w.raceID = "Horde", "Scourge", "Undead", 5
w.class, w.className, w.classID = "WARLOCK", "Warlock", 9
w.level = 24
w.zone, w.subzone = "Ashenvale", "Splintertree Post"
w.addMap(1440, { name = "Ashenvale", c = 1, left = 1700, right = -4066.667, top = 4672.917, bottom = 829.167 })
w.moveTo(1440, 73.0, 61.0)
w.learnSkill(197, "Tailoring", 60, 150)
"#;

const SETUP: &str = r#"
local E, T = Polestar.Engine, Polestar.Theme
stub.advance(1)
if PolestarWelcome and PolestarWelcome:IsShown() then PolestarWelcome:Hide() end
Polestar.Set("ui.skin", "atlas")
assert(T.SetLayout("atlas"))
E.SetGuide("forever/horde/07-ashenvale")
stub.advance(2)
assert(E.OpenTab("forever/professions/tailoring") == 2, "the profession guide opens in a second tab")
stub.advance(2)
E.SelectTab(1)
stub.advance(3)
"#;

fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_packs.lua", "profile.lua"],
		before: format!("{}{WORLD}", pack("Polestar_Guides_Horde")),
		addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Guides"), Addon::name("Polestar_Skins")],
		login: true,
		script: format!("{SETUP}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

fn num(v: &Value) -> f64 {
	v.as_f64().unwrap_or(f64::NAN)
}

#[test]
fn a_tab_switch_between_a_leveling_and_a_profession_guide_is_one_quick_frame() {
	let out = run(&format!(
		r#"
local P, E, gc = stub.profile, Polestar.Engine, collectgarbage
local out = {{ rounds = {{}} }}
local c0, c1 = os.clock(), os.clock()
while c1 == c0 do c1 = os.clock() end
out.resolution = math.min((c1 - c0) * 1000, 1)
local refFrame = CreateFrame("Frame")
refFrame:RegisterEvent("POLESTAR_TEST_REFERENCE")
local refText = {{ "Kobold Vermin slain: 3/10", "Gold Dust: 1/5", "Tough Wolf Meat: 4/8", "Plainstrider Beak: 0/7",
	"Bring the meat to Grull Hawkwind", "Speak with Thrall in Orgrimmar", "Zhevra Hooves: 2/4", "Explore the Crossroads" }}
refFrame:SetScript("OnEvent", function(_, _, i)
	local rows = {{}}
	for k = 1, #refText do
		local text = refText[k]
		local name, have, need = text:match("^(.-): (%d+)/(%d+)$")
		rows[k] = {{ name = name or text, done = have ~= nil and tonumber(have) >= tonumber(need), key = (text:lower():gsub("%W", "")) }}
	end
	table.sort(rows, function(a, b) return a.key < b.key end)
	local dx, dy = i % 100 - 50, i % 37 - 18
	return string.format("%s (%s) %.1f yd", rows[1].name, rows[1].done and "done" or "open", math.sqrt(dx * dx + dy * dy))
end)
out.reference = math.huge
P.start()
local function median(list) table.sort(list); return list[math.ceil(#list / 2)] end
for r = 1, {ROUNDS} do
	gc("collect")
	local t = P.total()
	for i = 1, 5000 do stub.fire("POLESTAR_TEST_REFERENCE", i) end
	out.reference = math.min(out.reference, (P.total() - t) / 10)
	local ms, kib = {{}}, {{}}
	for k = 1, 6 do
		local to = k % 2 == 1 and 2 or 1
		gc("collect"); gc("stop")
		local k0, t0 = gc("count"), P.total()
		local m = P.measure(function() E.SelectTab(to) end)
		stub.advance(0.016)
		ms[k], kib[k] = m + P.total() - t0, gc("count") - k0
		gc("restart")
		assert(E.GetGuide().id == (to == 2 and "forever/professions/tailoring" or "forever/horde/07-ashenvale"))
		stub.advance(1)
	end
	out.rounds[r] = {{ ms = median(ms), kib = median(kib) }}
end
emit(out)
"#
	));
	let scale = (num(&out["reference"]) / REF_BASELINE).max(1.0);
	let slack = num(&out["resolution"]);
	let rounds = out["rounds"].as_array().unwrap();
	let ms = rounds.iter().map(|r| num(&r["ms"])).fold(f64::INFINITY, f64::min);
	let kib = rounds.iter().map(|r| num(&r["kib"])).fold(f64::INFINITY, f64::min);
	let report = format!("measured {out}; reference scale {scale:.3}");
	if CPU_CLOCK {
		assert_timing!(ms < SWITCH_MS * scale + slack, "a tab switch over {SWITCH_MS} ms: {report}");
	}
	assert!(kib < SWITCH_KIB, "a tab switch allocated over {SWITCH_KIB} KiB: {report}");
	println!("{report}");
}

#[test]
fn with_the_guide_menu_open_a_tab_switch_draws_its_cards_once() {
	let out = run(
		r#"
local E, Pk = Polestar.Engine, Polestar.UI.Picker
Polestar.Fire("SHOW_PICKER")
stub.advance(0.5)
assert(PolestarPicker and PolestarPicker:IsShown(), "the guide menu is open")
local draws = 0
local redraw = Pk.Redraw
Pk.Redraw = function(...) draws = draws + 1; return redraw(...) end
local out = {}
E.SelectTab(2)
out.sameFrame = draws
stub.advance(0.05)
out.nextFrame = draws
local _, active = E.GetTabs()
out.active = active
emit(out)
"#,
	);
	assert_eq!(out["sameFrame"], 1, "one draw in the switch's own frame, for GUIDE_CHANGED and TABS_CHANGED together: {out}");
	assert_eq!(out["nextFrame"], 1, "none left for the next frame: {out}");
	assert_eq!(out["active"], 2, "{out}");
}

#[test]
fn a_tab_switch_draws_the_guide_window_once_on_the_tab_switched_to() {
	let out = run(
		r#"
local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
local draws = 0
local hook = GF.Hook
GF.Hook = function(surface, ...)
	if surface == "guideRender" then draws = draws + 1 end
	return hook(surface, ...)
end
local out = {}
E.SelectTab(2)
out.toProfession, out.professionStep = draws, GF.ShownStep() == E.GetStepIndex()
draws = 0
stub.advance(1)
E.SelectTab(1)
out.toLeveling, out.levelingStep = draws, GF.ShownStep() == E.GetStepIndex()
emit(out)
"#,
	);
	assert_eq!(out["toProfession"], 1, "one draw of the guide window for a switch: {out}");
	assert_eq!(out["toLeveling"], 1, "{out}");
	assert_eq!(out["professionStep"], true, "it shows the step of the tab switched to: {out}");
	assert_eq!(out["levelingStep"], true, "{out}");
}
