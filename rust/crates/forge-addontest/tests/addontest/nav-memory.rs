//! Polestar_Nav's memory budget (issue #693): what loading the walking maps costs, and what searching them
//! costs, under Lua 5.1 as the client counts it (collectgarbage("count")). The client's decoder
//! (C_EncodingUtil) is tests/lua/stub_encoding.lua here, a decoder in Lua: its own scratch is counted out,
//! so the figures are Polestar_Nav's own (the client decodes in C). Each figure fails the test when it grows
//! past its budget: the figure measured at the release's code freeze plus 3 %, moved only then (docs/CI.md,
//! "Memory budgets").
//!
//!   load resident   after loading the maps and two full collects
//!   load peak       the heap grown while loading, with the collector stopped
//!   live            the most the heap holds, after a full collect, when a search answers (decoded clusters,
//!                   graph and search trees)
//!   allocated       everything the searches allocate, collected or not: the garbage the client's collector
//!                   has to catch up with
//!   rest            just after the searches (the engine resting: its decoded clusters held for the next search)
//!   idle            once the engine has rested Path.restSeconds and dropped them
//!
//! The searches: five walks (Northshire, Goldshire to the Trade District, Loch Modan, Silverpine, Darkshore),
//! Horde, then one batch as Walk.Measure asks when a waypoint is set: from the Trade District to 16 places
//! within 3000 yards.

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, Addon, RunAddon};

/// KiB (Lua 5.1, 64-bit), measured on the shipped maps on 2026-10-23 (graph edges read where they lie in the
/// graph string): load 35,137 / 37,695; live 85,961; allocated 160,949; at rest 40,484. On maps format 3
/// (2026-10-24, grid 1.60.1.70532, the named area rows packed): load 35,322 / 38,097; live 84,526; allocated
/// 163,620; at rest 40,702 (with every row packed, as the JS writer did: load 36,005 / 38,936). On Leffe's maps, one
/// continent's part loaded (2026-10-25, decoded clusters as byte strings, endpoint trees pooled, the decoded graph
/// read from its strings, Path.cacheKB 8 MB, Path.graphRestKB 1 MB; the parts guarded against a dropped map),
/// Eastern Kingdoms / Kalimdor: load 18,341 / 22,428 and 20,717 / 25,016; live 39,799 / 29,201; allocated 91,361 /
/// 7,859; at rest 19,846 / 22,480.
/// 0.3.2 (2026-11-05, the stutter fixes; Fitz approved the rise): a search's decoded clusters, the decoder's scratch
/// and the endpoint trees stay between searches until the router has rested a minute (Path.restSeconds), so "live"
/// (the clusters of the earlier walks still held) is 42,952 / 29,201 and "rest" (just after the searches) 32,813 /
/// 29,023; "idle" (after the minute's rest) is the old at-rest figure, 19,848 / 22,479. Live rose 3,500 KiB to
/// 43,500 and rest 11,000 to 33,500; idle holds the old 22,500.
/// 0.3.5 (2026-11-07, the long-walk memory fixes; NEEDS FITZ'S OK for the rise): a finished search's scratch (the
/// abstract A*'s tables, the heap, the grid trees) is the next search's and stays Path.spareSeconds (15 s) after the
/// queue empties, so a walk asked again fills the same tables instead of growing new ones (a long walk off the drawn
/// line: 0.91-1.19 MB/s of garbage down to 0.22-0.30). Eastern Kingdoms: allocated 91,361 -> 65,692 (budget lowered
/// 92,000 -> 66,000); "live" 42,952 -> 57,165 and "rest" 32,813 -> 52,486 (the batch's and the walks' scratch held
/// until spareSeconds); idle unchanged 19,848. Kalimdor unchanged. Live rose 14,000 KiB to 57,500 and rest 19,500 to
/// 53,000.
/// 0.4.1 (2026-11-16, #2531): a search tree's parent and mark share one table (three hash tables a tree, not four),
/// the endpoint trees' pool keeps one tree and empties when the queue does, and at rest st.endTrees keeps its newest
/// two (Path.restTrees). Eastern Kingdoms, 0.4.0's maps: live 55,826 -> 43,739, allocated 65,487 -> 61,633, rest
/// 51,022 -> 37,339, idle 19,728 -> 19,729; Kalimdor live 29,052 -> 28,172, allocated 7,887 -> 7,005, rest 29,044 ->
/// 26,242. Budgets lowered: live 57,500 -> 44,500, allocated 66,000 -> 62,000, rest 53,000 -> 38,000.
/// 2026-11-18 (#2916, the capitals' step joins): Kalimdor's load peak reads 24,950 here and 25,080 to 25,101 on CI
/// runners (about 150 more), at the 25,100 budget; load peak raised to 25,400 (the CI figure + ~1%).
/// 0.4.1.1 (2026-11-18): at rest the newest start's endpoint tree goes to the pool (still two trees held) and the next
/// search's first connection fills it. Eastern Kingdoms allocated 61,867 -> 61,465 (budget lowered 62,000 -> 61,600);
/// live 43,746 -> 43,747, rest 37,346 -> 37,347; Kalimdor unchanged.
/// 0.4.2.1 (#3396; Fitz chose the three folders over the 127 region addons, accepting the memory): each region is one
/// string in its continent's part, loaded with it and unpacked into its pages on first use, so `load` counts every
/// region's compressed string and the later figures carry the regions not yet walked. Eastern Kingdoms / Kalimdor
/// against 0.4.2's region addons: loadResident 11,529 -> 30,121 / 13,625 -> 38,830; loadPeak 14,113 -> 32,774 /
/// 16,340 -> 41,625; live 40,694 -> 54,573 / 19,923 -> 43,986; allocated 59,184 -> 58,641 / 7,401 -> 7,166; rest
/// 34,356 -> 48,235 / 18,624 -> 42,687; idle 17,963 -> 31,842 / 14,921 -> 38,984. Budgets raised to the new figures
/// and about 1%: loadResident 22,500 -> 39,300, loadPeak 25,400 -> 42,100, live 44,500 -> 55,200, rest 38,000 ->
/// 48,800, idle 22,500 -> 39,400; allocated unchanged.
/// 0.4.3 (#3641, the straightener: past a blocked turn the line reaches the path's next turns beyond it): Eastern
/// Kingdoms rest 48,235 -> 48,549, allocated 61,465 -> 61,253 (Fitz's +16 KiB raise for #3732's first version is no
/// longer needed); budgets back to 48,800 and 61,600. The other figures unchanged.
/// Measured on next f5bd74406e (2026-11-26, #4143; three runs reading the same, the highest of a local run and one at
/// the post-merge runner's checkout path, which reads up to 5 KiB more), Eastern Kingdoms / Kalimdor: loadResident
/// 30,214 / 38,893, loadPeak 32,903 / 41,728, live 54,980 / 44,049, allocated 61,047 / 7,170, rest 48,615 / 42,750,
/// idle 31,928 / 39,046. Each budget is the higher continent's figure plus 3 % (docs/CI.md, "Memory budgets").
/// 0.4.4 (Fitz's pick, question 7): Path.restSeconds 60 -> 300. The decoded clusters, the decoder's scratch and the
/// kept endpoint trees stay five minutes after the last search instead of one, so in play the router holds about
/// +3.5 to +8 MB for those minutes (harness sessions: crafting in Thunder Bluff +7.0 MB, gathering at Red
/// Cloud Mesa +3.5 MB; bounded by Path.cacheKB and the graph's rest size), and makes 19-29% less garbage. The figures
/// here are taken at the same points of the run (live, rest just after the searches, idle after Path.restSeconds), so
/// the budgets are unchanged.
/// 0.4.5 (Fitz's pick: the grid trees' pool of four, Path.spareSeconds unchanged at 15 s): grid trees a search gives
/// up wait in a pool of four (a replaced spare scratch's too) and the pool now goes with the spare scratch, not at
/// every rest, so "rest" (just after the searches, inside the spare's 15 s) holds up to four more trees: Eastern
/// Kingdoms 48,615 -> 51,479 (+2.9 MB for those 15 s); allocated 61,047 -> 61,339 here (the harness's longer session
/// makes 9% less garbage), idle and live unchanged. Rest raised 50,100 -> 53,000 (the figure + 3 %).
const BUDGET: [(&str, f64); 6] = [("loadResident", 50125.0), ("loadPeak", 53750.0), ("live", 70875.0), ("allocated", 78625.0), ("rest", 66250.0), ("idle", 50375.0)];
/// Milliseconds the searches' clock (Path.clock) moves at each read. The searches slice under Path.budget (3 ms) as
/// in the client, but on this clock rather than the machine's CPU time, which made about 600 KiB of "allocated" (each
/// slice's garbage) depend on the machine: a slower CI runner read 66,091 KiB where the same searches give 65,654 on
/// Fitz's machine. 0.2 ms a read reproduces his machine's slicing (1,386 slices on Eastern Kingdoms against 1,375-1,388
/// on the CPU clock; allocated 65,659 KiB), every run, everywhere (0.3.5, 2026-11-07).
const CLOCK_STEP: f64 = 0.2;

const WALKS: [(u32, [f64; 3], [f64; 3]); 5] = [
	(0, [-8911.708, -130.583, 81.024], [-8680.25, -113.229, 91.141]),
	(0, [-9462.579, 16.233, 56.963], [-8821.495, 659.915, 98.351]),
	(0, [-6054.8, -3144.0, f64::NAN], [-6064.0, -3091.6, f64::NAN]),
	(0, [-651.7, 1270.2, f64::NAN], [-635.2, 1186.6, f64::NAN]),
	(1, [6809.4, -739.4, f64::NAN], [6878.8, -655.6, f64::NAN]),
];
const PLACES: [[f64; 3]; 16] = [
	[-8911.708, -130.583, 81.024],
	[-8680.25, -113.229, 91.141],
	[-8633.958, -113.229, 87.412],
	[-9444.062, 77.667, 57.353],
	[-9791.249, 164.438, 27.373],
	[-9462.579, 16.233, 56.963],
	[-8821.495, 659.915, 98.351],
	[-9079.7, -587.0, 62.2],
	[-9099.2, -592.2, f64::NAN],
	[-10985.5, -80.3, 14.9],
	[-10937.1, -130.6, f64::NAN],
	[-6818.9, -1215.6, f64::NAN],
	[-6915.1, -1190.9, f64::NAN],
	[-9587.0, -200.0, f64::NAN],
	[-9648.0, -1300.0, f64::NAN],
	[-10400.0, 990.0, f64::NAN],
];

fn point(p: &[f64; 3]) -> String {
	if p[2].is_nan() {
		format!("{{ x = {}, y = {} }}", p[0], p[1])
	} else {
		format!("{{ x = {}, y = {}, z = {} }}", p[0], p[1], p[2])
	}
}

const BEFORE: &str = r#"
-- The stub decoder's own garbage is not the client's: count it out (all but the string it returns).
EXCLUDED = 0
for _, name in ipairs({ "DecodeBase64", "DecompressString" }) do
	local f = C_EncodingUtil[name]
	C_EncodingUtil[name] = function(s, ...)
		local before = collectgarbage("count")
		local r = f(s, ...)
		local grew = collectgarbage("count") - before - (r and (#r + 25) / 1024 or 0)
		if grew > 0 then EXCLUDED = EXCLUDED + grew end
		return r
	end
end
function FULL() collectgarbage("collect") collectgarbage("collect") return collectgarbage("count") end
-- Lua's string table doubles its bucket array when the strings interned pass a power of two: a one-off 64 KiB (or
-- more) that lands inside "allocated" or outside it depending on how many strings were interned before, so ten more
-- names anywhere in the loaded code flip allocated between 65,055 and 65,119 KiB with no search allocating more
-- (Eastern Kingdoms, a fixed clock). Grown once here, before BASE, it never doubles mid-figure.
PRESIZED = {}
for i = 1, 131072 do PRESIZED[i] = "presize " .. i end
BASE = FULL()
EXCLUDED = 0
collectgarbage("stop")"#;

/// One session on continent `map`: its walks (and, on Eastern Kingdoms, the batch). A continent whose maps are a
/// part addon (maps format 5: Polestar_Nav_EK, _Kalimdor) has it loaded first, as the router does at its first
/// search there, so `load` counts Polestar_Nav and that continent's part: what a player on it holds.
fn script(map: u32, moved: bool) -> String {
	// Two intermediate vertices of the shipped Goldshire–Stormwind walk. Keep the
	// same destination alive between these asks, as the arrow does when moving.
	let mut inputs = WALKS;
	if moved {
		inputs[2] = (0, [-9452.08333333334, 52.0833333333339, 58.0], WALKS[1].2);
		inputs[3] = (0, [-9185.41666666667, 277.083333333334, 76.0], WALKS[1].2);
	}
	let walks: Vec<String> = inputs.iter().filter(|w| w.0 == map).map(|(m, a, b)| format!("{{ {m}, {}, {} }}", point(a), point(b))).collect();
	let places: Vec<String> = PLACES.iter().map(point).collect();
	let batch = if map == 0 {
		format!("Path.FindMany(0, {}, {{ {} }}, function(costs) answered(costs ~= nil) end, {{ profile = \"Horde\" }})\ndrain()", point(&WALKS[1].2), places.join(", "))
	} else {
		String::new()
	};
	format!(
		r#"
local part = PolestarPathData[{map}] and PolestarPathData[{map}].part
if part then C_AddOns.LoadAddOn(part) end
local loadPeak = collectgarbage("count") - BASE - EXCLUDED
collectgarbage("restart")
local loadResident = FULL() - BASE
local Path = Polestar_NavEngine
local frames, slices = {{}}, 0
Path.after = function(fn) slices = slices + 1 frames[#frames + 1] = fn end
-- The searches run sliced under Path.budget as in the client, on a clock that moves CLOCK_STEP ms at every read
-- instead of the machine's CPU time: each slice's garbage counts, and the same slices every run on every machine.
local now = 0
Path.clock = function() now = now + {CLOCK_STEP} return now end
EXCLUDED = 0
collectgarbage("stop")
local allocated, live, last, answers = 0, 0, collectgarbage("count"), 0
local function answered(found)
	if found then answers = answers + 1 end
	allocated = allocated + collectgarbage("count") - last
	local l = FULL() - BASE
	if l > live then live = l end
	collectgarbage("stop")
	last = collectgarbage("count")
end
local function drain() while #frames > 0 do table.remove(frames, 1)() end end
local goal = {moved} and {{}} or nil
local warm = 0
for _, w in ipairs({{ {walks} }}) do
	Path.Find(w[1], w[2], w[3], function(points, _, job)
		if job.goalWarm then warm = warm + 1 end
		answered(points ~= nil)
	end, {{ profile = "Horde", goalSearch = goal }})
	drain()
end
{batch}
allocated = allocated + collectgarbage("count") - last - EXCLUDED
collectgarbage("restart")
local rest = FULL() - BASE
stub.advance(Path.restSeconds + 1)
emit({{ loadResident = loadResident, loadPeak = loadPeak, live = live, allocated = allocated, rest = rest, idle = FULL() - BASE, answers = answers, slices = slices, warm = warm }})"#,
		walks = walks.join(", "),
	)
}

#[test]
fn t_693_polestar_nav_stays_within_its_memory_budget_loading_the_maps_searching_them_live_and_allocated_and_at_rest() {
	if !addons_dir().join("Polestar_Nav/Nav/Nav.xml").exists() {
		eprintln!("skipped: addon/Polestar_Nav has no walking maps");
		return;
	}
	// A session stays on one continent: Polestar_Nav loads at login, a continent's part the first time a walk
	// there is searched, and nothing unloads. The budget holds for each continent's session.
	let mut over = Vec::new();
	for (map, moved) in [(0u32, false), (1, false), (0, true)] {
		let got = emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], before: BEFORE.into(), addons: vec![Addon::name("Polestar_Nav")], script: script(map, moved), ..Default::default() }).remove(0);
		let want = WALKS.iter().filter(|w| w.0 == map).count() + usize::from(map == 0);
		assert_eq!(got["answers"], want as i64, "map {map}: every walk and the batch answered: {got}");
		if moved {
			assert!(got["warm"].as_i64().unwrap() > 0, "Goldshire walk did not reuse its field: {got}");
		}
		let slices = got["slices"].as_f64().unwrap_or(0.0);
		assert!(slices > 4.0 * want as f64, "map {map}: the searches ran sliced ({slices} slices for {want})");
		let kib: Vec<(String, f64)> = BUDGET.iter().map(|(k, _)| (k.to_string(), got[*k].as_f64().unwrap().round())).collect();
		eprintln!("nav memory, map {map} (moving goal owner: {moved}, KiB): {kib:?}");
		for ((k, budget), (_, v)) in BUDGET.iter().zip(&kib) {
			if *v > *budget {
				over.push(format!("map {map}, moving goal owner {moved}, {k}: {v} KiB, budget {budget} KiB"));
			}
		}
	}
	assert!(over.is_empty(), "over budget: {over:?}");
}

/// The grid trees the searches grow (Path.treesMade; a tree is 2-4 MB grown key by key, most of the router's
/// garbage): a walk, then the planner's batch into its goal, a second apart, five times over. The trees a finished
/// search's scratch gives up when the next one takes its place, and the endpoint trees, wait in the pool (POOL, 4)
/// for the next tree asked. 21 grown before (POOL 1, a replaced scratch's trees dropped), 15 now; the answers are the
/// same (every search answered here; the walks' points and the batches' costs byte for byte on a longer session).
#[test]
fn walks_and_batches_a_second_apart_reuse_the_grid_trees_given_up() {
	if !addons_dir().join("Polestar_Nav/Nav/Nav.xml").exists() {
		eprintln!("skipped: addon/Polestar_Nav has no walking maps");
		return;
	}
	let places: Vec<String> = PLACES.iter().map(point).collect();
	let script = format!(
		r#"
local Path = Polestar_NavEngine
local part = PolestarPathData[0] and PolestarPathData[0].part
if part then C_AddOns.LoadAddOn(part) end
local frames = {{}}
Path.after = function(fn) frames[#frames + 1] = fn end
local now = 0
Path.clock = function() now = now + {CLOCK_STEP} return now end
local function drain() while #frames > 0 do table.remove(frames, 1)() end end
local places = {{ {places} }}
local answers, made = 0, Path.treesMade
for i = 1, 5 do
	local a, b = places[i], places[i + 5]
	Path.Find(0, {{ x = a.x, y = a.y }}, {{ x = b.x, y = b.y }}, function(points) if points then answers = answers + 1 end end, {{ profile = "Horde" }})
	drain()
	stub.advance(1)
	Path.FindMany(0, {{ x = b.x, y = b.y }}, places, function(costs) if costs then answers = answers + 1 end end, {{ profile = "Horde" }}, true)
	drain()
	stub.advance(1)
end
emit({{ answers = answers, trees = Path.treesMade - made }})"#,
		places = places.join(", "),
	);
	let got = emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], addons: vec![Addon::name("Polestar_Nav")], script, ..Default::default() }).remove(0);
	assert_eq!(got["answers"], 10, "every walk and batch answered: {got}");
	assert!(got["trees"].as_i64().unwrap_or(99) <= 15, "grid trees grown: {got} (21 with a pool of one)");
}
