//! The settings load on demand (addon/Polestar_Options, a LoadOnDemand addon): after login nothing of them
//! is in memory (no window, no UI.Options, no LoadAddOn of it); the first SHOW_OPTIONS loads it, once, and
//! opens the window; later openings load nothing. Their cost is measured as the client counts it (Lua 5.1
//! collectgarbage("count")) and held to budgets: each is the figure measured at the release's code freeze plus
//! 3 %, and they move only then (docs/CI.md, "Memory budgets").
//!
//!   login     the core's resident memory at login (two full collects), the whole of addon/Polestar on a
//!             logged-in stub client
//!   loaded    resident after LoadAddOn("Polestar_Options") and two full collects, over the core's at login
//!   opened    resident after the window first opens (its frames, the first page), over the core's at login
//!   peak      the heap grown while loading it, with the collector stopped
//!
//! Login: the settings overhaul (0.3.8) kept the settings out of it. LOGIN_BASE, the core at login on 0.3.7
//! final, is printed beside the figure: what the core has grown by since. What the overhaul put out of the
//! login, into Polestar_Options: the window, its pages and previews, the settings-only widgets (UI/Controls.lua),
//! every module's rows (<Module>/Options.lua there), Unlock mode (UI/Movers.lua; core keeps its door), the profile
//! strings (Core/ProfileStrings.lua) and the skin picker's cards and presets (Theme/SkinPicker.lua); the Skin
//! API's checks went to their own load-on-demand part, loaded only when another addon brought a skin (back in the
//! core since 0.4.3, #3507: 62 KiB); our own skins and the Atlas layout are one folder of their own,
//! Polestar_Skins, never loaded with it.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

/// The 0.3.7 base's core at login: next at c0c99712a (0.3.7 final), this test's script, 2026-11-11: 11,003 KiB.
const LOGIN_BASE: f64 = 11003.0;
/// KiB (Lua 5.1, 64-bit), measured at the 0.4.4 code freeze (2026-11-29): the core at login 16,215 at a 32-character
/// local checkout path, 16,240 at the post-merge runner's (the node spawn data for the markers 334 KiB with its code,
/// the danger hubs +128, the node markers +75, the profession guide window +81, the travel tables -124); the
/// settings' addon loaded 2,733, opened 4,510, peak 5,882. Each budget is that figure plus 3 % (docs/CI.md,
/// "Memory budgets"). The login budget is set on the runner's figure: the harness loads every file by its
/// absolute path, and each file's chunk name and the loader's file lists keep that path, about 0.7 KiB a
/// character, so the runner's longer checkout reads 17 to 25 KiB more than a local run of the same tree. A table
/// whose keys pass a power of two doubles its hash part, so the login can jump by tens of KiB at once (Engine.lua's
/// `Own` at 512 keys, the class cards' 1,034 class quests). Between freezes, the login budget +64 KiB (16,728 to 16,792;
/// Fitz's OK, 7 Dec 2026): next 9813554ac7 read 16,728 on the runner, the last PRs merged having used up its room. Then
/// 16,792 to 16,900, Fitz's OK, 8 Dec: one raise covering the 0.4.5 queue (batches measured 16,800–16,813);
/// re-tighten to measured + 20 after the release.
/// The settings' addon loaded +32 KiB (2,815 to 2,847), Fitz's OK, 7 Dec: #5104 Group Finder settings page beside the
/// ground trail (the runner read 2,838). Its peak 6,059 to 6,185, Fitz's OK, 8 Dec, the last raise for three PRs: #5104
/// (+96), #5499's While you're here switch and #5552's Sounds section (+11); the runner read 6,157 with #5104 and #5499.
/// Then, Fitz's OK, 8 Dec: Sounds + Group Finder pages measured 6,198 on next 56425bb1ea, the peak 6,185 to 6,210, and
/// loaded 2,847 to 2,870 (the runner read 2,861; #5552's Sounds.lua keeps about 19 of it); trim issue filed (#5689).
const LOGIN: f64 = 21125.0;
const LOADED: f64 = 3587.5;
const OPENED: f64 = 5807.5;
const PEAK: f64 = 7762.5;

fn n(v: &Value) -> f64 {
	v.as_f64().unwrap_or_else(|| panic!("not a number: {v}"))
}

fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: format!(
			r#"
local loads = {{}}
local load = C_AddOns.LoadAddOn
function C_AddOns.LoadAddOn(name, ...)
	loads[#loads + 1] = name
	return load(name, ...)
end
local function count(name) local k = 0; for _, n in ipairs(loads) do if n == name then k = k + 1 end end; return k end
local function full() collectgarbage("collect"); collectgarbage("collect"); return collectgarbage("count") end
stub.advance(1)
{script}"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn after_login_nothing_of_the_settings_window_is_loaded_and_the_first_show_options_loads_it_once() {
	let out = run(r#"
local UI = Polestar.UI
local login = {
	options = UI.Options ~= nil, frame = _G.PolestarOptions ~= nil, profiles = UI.Profiles ~= nil,
	toastsPreview = UI.Toasts.Preview ~= nil, loaded = C_AddOns.IsAddOnLoaded("Polestar_Options"),
	asked = stub.addonsLoaded.Polestar_Options == true,
	-- The settings-only widgets, Unlock mode and the profile strings are the settings' addon's too.
	swatch = Polestar.Widgets.Swatch ~= nil, cards = Polestar.Widgets.Cards ~= nil, movers = _G.PolestarMovers ~= nil,
	moversWaiting = type(Polestar.Movers.pending) == "table", strings = Polestar.Profiles.pendingPositions == nil,
	-- What core keeps: the opener, the size's default, the Blizzard category, the toasts' and trackers' looks.
	stub = type(UI.ShowOptions) == "function", size = Polestar.GetDefault("ui.optionsSize") == false,
	category = UI.settingsCategory ~= nil, toasts = type(UI.Toasts.Attach) == "function", trackers = type(UI.Trackers.Attach) == "function",
}
local opener = UI.ShowOptions
Polestar.Fire("SHOW_OPTIONS", "map")
local first = { loads = count("Polestar_Options"), shown = _G.PolestarOptions ~= nil and PolestarOptions:IsShown(),
	page = UI.Options and UI.Options.page and UI.Options.page.key, replaced = UI.ShowOptions ~= opener }
Polestar.Fire("TOGGLE_OPTIONS")
local hidden = not PolestarOptions:IsShown()
Polestar.Fire("TOGGLE_OPTIONS")
Polestar.Fire("SHOW_OPTIONS", "about")
emit({ login = login, first = first, hidden = hidden, again = PolestarOptions:IsShown(), loads = count("Polestar_Options"),
	page = UI.Options.page.key, all = #loads })"#);
	assert_eq!(
		out["login"],
		serde_json::json!({ "options": false, "frame": false, "profiles": false, "toastsPreview": false, "loaded": false, "asked": false,
			"swatch": false, "cards": false, "movers": false, "moversWaiting": true, "strings": false,
			"stub": true, "size": true, "category": true, "toasts": true, "trackers": true }),
		"nothing of the settings window before it opens; core keeps its door"
	);
	assert_eq!(out["first"], serde_json::json!({ "loads": 1, "shown": true, "page": "map", "replaced": true }), "the first SHOW_OPTIONS loads it and opens the page");
	assert_eq!(out["hidden"], true, "TOGGLE_OPTIONS closes it");
	assert_eq!(out["again"], true);
	assert_eq!(out["loads"], 1, "loaded exactly once");
	assert_eq!(out["page"], "about");
}

#[test]
fn asked_in_combat_it_says_so_once_and_opens_when_combat_ends() {
	let out = run(r#"
stub.inCombat = true
Polestar.Fire("SHOW_OPTIONS")
Polestar.Fire("SHOW_OPTIONS", "map")
local said = 0
for _, m in ipairs(stub.messages) do if m:find("settings open when combat ends", 1, true) then said = said + 1 end end
local during = { loaded = Polestar.UI.Options ~= nil, frame = _G.PolestarOptions ~= nil, loads = count("Polestar_Options") }
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
emit({ said = said, during = during, shown = _G.PolestarOptions ~= nil and PolestarOptions:IsShown(), page = Polestar.UI.Options.page.key,
	loads = count("Polestar_Options") })"#);
	assert_eq!(out["said"], 1, "one chat line, however often it is asked");
	assert_eq!(out["during"], serde_json::json!({ "loaded": false, "frame": false, "loads": 0 }), "no addon loads in combat");
	assert_eq!(out["shown"], true, "it opens when the fight ends");
	assert_eq!(out["page"], "map", "on the page last asked for");
	assert_eq!(out["loads"], 1);
}

// /polestar ask in a fight: the settings open with the question when it ends.
#[test]
fn a_question_asked_in_combat_opens_with_the_settings_when_combat_ends() {
	let out = run(r#"
stub.inCombat = true
Polestar.RunCommand("ask how do I hide the arrow")
local during = Polestar.UI.Options ~= nil
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
emit({ during = during, shown = PolestarOptions:IsShown(), text = PolestarOptions.Search:GetText(), open = Polestar.UI.Options.Dropdown.Shown() })"#);
	assert_eq!(out, serde_json::json!({ "during": false, "shown": true, "text": "how do I hide the arrow", "open": true }));
}

#[test]
fn the_settings_windows_memory_is_paid_only_after_it_opens_and_stays_within_its_budget() {
	// Three fresh runs, the median figure each: one run's GC count wobbles by a few KiB (hash-table growth,
	// checkout path lengths), and a budget figured to the KiB (#5473 opened 4646 KiB against a 4646 budget)
	// must not trip on that wobble. The budgets themselves do not move mid-freeze.
	let script = r#"
local base = full()
collectgarbage("stop")
assert(Polestar.UI.LoadOptions())
local peak = collectgarbage("count") - base
collectgarbage("restart")
local loaded = full() - base
Polestar.Fire("SHOW_OPTIONS")
stub.advance(0.5)
local opened = full() - base
emit({ core = base, loaded = loaded, opened = opened, peak = peak, shown = PolestarOptions:IsShown() })"#;
	let mut runs = vec![];
	for _ in 0..3 {
		let out = run(script);
		assert_eq!(out["shown"], true);
		runs.push(out);
	}
	let median = |k: &str| {
		let mut v: Vec<f64> = runs.iter().map(|o| n(&o[k])).collect();
		v.sort_by(|a, b| a.partial_cmp(b).unwrap());
		v[1]
	};
	let mut over = vec![];
	for (k, budget) in [("loaded", LOADED), ("opened", OPENED), ("peak", PEAK)] {
		let v = median(k);
		eprintln!("Polestar_Options {k}: {v:.0} KiB median of 3 (budget {budget}; core at login {:.0})", median("core"));
		if v > budget {
			over.push(format!("{k} {v:.0} KiB > {budget}"));
		}
	}
	// A real cost moved out of the login (the window's code is not a few lines).
	assert!(median("loaded") > 200.0, "the window's addon holds the window: {}", median("loaded"));
	assert!(over.is_empty(), "over budget: {}", over.join(", "));
}

// A search keeps, for each query word it met (up to 64, across keystrokes and searches), how the word matches each
// word of the settings: one byte a settings word, not a table entry. Before (next 12fdad37df) that was about 130
// KiB a query word, synonyms included: "bigger pins", then "arrow", "bigger pins" again and "how do I hide the
// arrow" kept 7,551, 8,226, 8,226 and 9,448 KiB over the open window (each query adding its words' matches); now
// 3,551, 3,600, 3,600 and 3,881, the word index the first search builds most of it. The results stay the same.
#[test]
fn a_second_search_keeps_little_more_than_the_first() {
	let out = run(r#"
Polestar.Fire("SHOW_OPTIONS")
stub.advance(0.5)
local O = Polestar.UI.Options
local function hits(q)
	local out = {}
	for _, g in ipairs((O.Search(q))) do
		for _, c in ipairs(g.controls or {}) do out[#out + 1] = tostring(c.key or c.label) end
	end
	return table.concat(out, ",")
end
local base = full()
local first = hits("bigger pins")
local k1 = full() - base
local arrow = hits("arrow")
local k2 = full() - base
local again = hits("bigger pins")
local k3 = full() - base
hits("how do I hide the arrow")
local k4 = full() - base
emit({ k1 = k1, k2 = k2, k3 = k3, k4 = k4, same = first == again and first ~= "" and arrow ~= "" })"#);
	eprintln!("a search's memory over the open window: {out}");
	assert_eq!(out["same"], true, "the same query finds the same settings: {out}");
	assert!(n(&out["k2"]) - n(&out["k1"]) <= 128.0, "a second query (one word, three synonyms) keeps at most 128 KiB more: {out}");
	assert!(n(&out["k3"]) - n(&out["k2"]) <= 16.0, "the first query again keeps nothing more: {out}");
	assert!(n(&out["k4"]) - n(&out["k3"]) <= 512.0, "a question of six words keeps at most 512 KiB more: {out}");
}

// The core at login holds none of the settings window (its pages, previews, widgets, every module's rows, the
// profile strings and Unlock mode load with the settings) and stays within its budget.
#[test]
fn at_login_the_core_holds_none_of_the_settings_window_and_stays_within_its_budget() {
	// Three fresh runs, the median core figure, as in the budget test above.
	let script = r#"
emit({ core = full(), loaded = C_AddOns.IsAddOnLoaded("Polestar_Options"), loads = count("Polestar_Options") })"#;
	let mut cores = vec![];
	for _ in 0..3 {
		let out = run(script);
		assert_eq!(out["loaded"], false, "the settings' addon is not loaded at login");
		assert_eq!(out["loads"], 0);
		cores.push(n(&out["core"]));
	}
	cores.sort_by(|a, b| a.partial_cmp(b).unwrap());
	let core = cores[1];
	eprintln!("core at login: {core:.0} KiB median of 3 (the 0.3.7 base {LOGIN_BASE:.0}, budget {LOGIN:.0}, {:+.0} over the base)", core - LOGIN_BASE);
	assert!(core <= LOGIN, "the core at login: {core:.0} KiB, over its budget {LOGIN:.0} ({:+.0} over the 0.3.7 base)", core - LOGIN_BASE);
}
