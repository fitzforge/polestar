//! The names packs' memory budget (issue #693): what the committed Names.lua of a language folder Polestar_<locale> costs once loaded,
//! under Lua 5.1 as the client counts it (collectgarbage("count")), on a client of that language with
//! Polestar.Names reading it (addon/Polestar/Core/Names.lua: the names stay LuaChunks text, cut out when
//! asked). deDE and ruRU (the largest pack); the folder's Subzones.lua (the walking maps' subzone names,
//! #2244) alike. Each figure fails the test when it grows past its budget: the figure measured at the
//! release's code freeze plus 3 %, moved only then (docs/CI.md, "Memory budgets").
//!
//!   resident      after loading the file and two full collects
//!   peak          the heap grown while loading it, with the collector stopped

use forge_addontest::run::{lua_string, root, toc_files};
use forge_addontest::{emitted, Addon, RunAddon};

/// KiB (Lua 5.1, 64-bit), measured here on the committed packs on 2026-10-24 (deDE 34,534 names, ruRU 38,223):
/// deDE resident 1,022, peak 1,041; ruRU resident 1,789, peak 1,818. The packs of Names.Add tables cost deDE
/// 3,199 resident and 9,385 at the peak, ruRU 4,364 and 10,867 (namesequal.lua, lua5.1).
/// 0.4.0 (2026-11-15): more zones and the web quest database's names back (deDE 36,562 names, ruRU 40,269).
/// Measured on next f5bd74406e (2026-11-26, #4143; three runs reading the same): deDE resident 1,098, peak 1,128;
/// ruRU resident 1,913, peak 1,943. Each budget is that figure plus 3 % (docs/CI.md, "Memory budgets").
const BUDGET: [(&str, f64, f64); 2] = [("deDE", 1413.75, 1452.5), ("ruRU", 2463.75, 2502.5)];

/// KiB, as BUDGET, measured here on the committed Subzones.lua on 2026-11-14 (built at 1.60.1.70888; deDE 2,665
/// areas, ruRU 3,073): deDE resident 65, peak 69; ruRU resident 109, peak 113. The budgets are those and about 5 %;
/// 2026-11-26 (#4143) read deDE 64 / 68, ruRU 107 / 112, within 3 to 10 % of them, so they stay (docs/CI.md,
/// "Memory budgets").
const SUBZONE_BUDGET: [(&str, f64, f64); 2] = [("deDE", 85.0, 91.25), ("ruRU", 143.75, 148.75)];
/// KiB a German client holds at login for its folder's Subzones.lua: what the heap gives back, after login,
/// once Polestar.Names lets go of the subzone chunks (the memory they alone hold), so code elsewhere that moves a
/// shared table or the string table over a growth step cannot move it. (The whole heap with the file less the
/// heap without it read +66 on 2026-11-14 and +64 on 2026-11-26, then +74 with an unrelated new UI file.)
/// Measured here on next 2026-12-02: 63.7 (the same with 6,000 unrelated strings and keys added); the budget is
/// that and 3 % (docs/CI.md, "Memory budgets").
const SUBZONE_LOGIN: f64 = 82.5;

/// Loads the committed `file` of locale's language folder on a client of that language, as its TOC does, and
/// emits { resident, peak, probe } (`probe`: a Lua expression read after the load).
fn cost(locale: &str, file: &str, probe: &str) -> serde_json::Value {
	let path = root().join(format!("addon/Polestar_{locale}/{file}"));
	let script = format!(
		r#"
local N = Polestar.Names
local function full() collectgarbage("collect"); collectgarbage("collect"); return collectgarbage("count") end
local base = full()
collectgarbage("stop")
assert(loadfile({path}))("Polestar_{locale}", {{}})
local peak = collectgarbage("count") - base
collectgarbage("restart")
local resident = full() - base
emit({{ resident = resident, peak = peak, probe = {probe} or false }})"#,
		path = lua_string(&path.to_string_lossy())
	);
	emitted(&RunAddon {
		// The client's language without its interface file: the pack is what is measured.
		before: format!("function GetLocale() return {} end", lua_string(locale)),
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar")],
		script,
		..Default::default()
	})
	.remove(0)
}

fn over_budget(locale: &str, m: &serde_json::Value, resident_budget: f64, peak_budget: f64, over: &mut Vec<String>) {
	for (k, budget) in [("resident", resident_budget), ("peak", peak_budget)] {
		let v = m[k].as_f64().unwrap();
		eprintln!("{locale} {k}: {v:.0} KiB (budget {budget})");
		if v > budget {
			over.push(format!("{locale} {k} {v:.0} KiB > {budget}"));
		}
	}
}

#[test]
fn the_names_packs_stay_within_their_memory_budget_693() {
	let mut over = vec![];
	for (locale, resident_budget, peak_budget) in BUDGET {
		let m = cost(locale, "Names.lua", r#"N.Cached("npc", 6)"#);
		assert!(m["probe"].is_string(), "{locale}: the Kobold Vermin's name reads back");
		over_budget(locale, &m, resident_budget, peak_budget, &mut over);
	}
	assert!(over.is_empty(), "over budget: {}", over.join(", "));
}

#[test]
fn the_subzone_names_stay_within_their_memory_budget_2244() {
	let mut over = vec![];
	for (locale, resident_budget, peak_budget) in SUBZONE_BUDGET {
		let m = cost(locale, "Subzones.lua", r#"N.Get("subzone", 141154)"#);
		assert!(m["probe"].is_string(), "{locale}: the Apothecarium's name reads back");
		over_budget(locale, &m, resident_budget, peak_budget, &mut over);
	}
	assert!(over.is_empty(), "over budget: {}", over.join(", "));
}

/// A German client's whole addon at login, its language folder loaded as Core/Locale.lua loads it (the folder's
/// `files`, in TOC order), `extra` Lua run before the addon: { subzones (KiB the subzone chunks alone hold: the heap after full collects, less the
/// heap once Polestar.Names drops them), loads (the folder's), apothecarium (Names.Get of a row) }.
fn german_login(files: &[std::path::PathBuf], extra: &str) -> serde_json::Value {
	let list = files.iter().map(|f| lua_string(&f.to_string_lossy())).collect::<Vec<_>>().join(", ");
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_packs.lua"],
		before: format!("function GetLocale() return \"deDE\" end\nstub.packs.Polestar_deDE = {{ {list} }}\n{extra}"),
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: r#"
stub.advance(1)
local apothecarium = Polestar.Names.Get("subzone", 141154) or false
-- Four collects: the first ones also halve the lexer's buffer, which loading the chunks grew.
local function full() for _ = 1, 4 do collectgarbage("collect") end return collectgarbage("count") end
-- Names.lua's chunk store (its upvalue `chunks`), its subzone chunks and their weak cache let go.
local store
for i = 1, 50 do
	local name, v = debug.getupvalue(Polestar.Names.AddChunk, i)
	if not name then break end
	if name == "chunks" then store = v end
end
assert(store and store.chunks, "Names.AddChunk keeps its chunks in an upvalue `chunks`")
local held = full()
store.chunks.subzone, store.cache.subzone = nil, nil
emit({ subzones = held - full(), loads = stub.packLoads.Polestar_deDE or 0, apothecarium = apothecarium })"#
			.into(),
		..Default::default()
	})
	.remove(0)
}

// #2244: the subzone names load with the client's own language folder only (an English client loads none, the
// folder no other language's), at login with it: a load-on-demand part of their own would take an addon per
// language. Their cost at login on a German client, held to SUBZONE_LOGIN.
#[test]
fn a_german_client_s_subzone_names_cost_at_most_their_budget_at_login_2244() {
	let all = toc_files("Polestar_deDE").unwrap();
	assert!(all.iter().any(|f| f.ends_with("Subzones.lua")), "the folder's TOC lists Subzones.lua");
	let without: Vec<std::path::PathBuf> = all.iter().filter(|f| !f.ends_with("Subzones.lua")).cloned().collect();
	let (with, none) = (german_login(&all, ""), german_login(&without, ""));
	assert_eq!((&with["loads"], &none["loads"]), (&serde_json::json!(1), &serde_json::json!(1)), "the folder loads once at login");
	assert_eq!(with["apothecarium"], "Das Apothekarium");
	assert_eq!(none["apothecarium"], false);
	let (w, n) = (with["subzones"].as_f64().unwrap(), none["subzones"].as_f64().unwrap());
	eprintln!("deDE at login: the subzone chunks hold {w:.1} KiB (budget {SUBZONE_LOGIN}); without Subzones.lua {n:.1}");
	assert!(n.abs() < 1.0, "without Subzones.lua no subzone chunk is held: {n:.1} KiB");
	assert!(w > 20.0, "the subzone chunks are measured: {w:.1} KiB");
	assert!(w <= SUBZONE_LOGIN, "a German client's subzone names at login: {w:.1} KiB, over {SUBZONE_LOGIN}");
	// Unrelated memory (thousands of new strings and a table's keys, as other code adds) leaves the figure as it is.
	let ballast = "local t = {} for i = 1, 6000 do t[\"ballast\" .. i] = { i } end _G.__ballast = t";
	let shifted = german_login(&all, ballast)["subzones"].as_f64().unwrap();
	assert!((shifted - w).abs() < 0.5, "the measure moved with unrelated memory: {w:.1} KiB, {shifted:.1} with it");
}
