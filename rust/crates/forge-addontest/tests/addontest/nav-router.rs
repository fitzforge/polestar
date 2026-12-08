//! Polestar's walking router (addon/Polestar_Nav/Routing) prices a step by the ground class of the node it
//! enters and the player's faction (Routing/Costs.lua): on synthetic one-tile maps written by forge-nav's
//! fixture writer (forge_addontest::navmap) with a hand-made `class` field (maps format 2), a road is taken
//! while it is at most 1/0.8 = 1.25 times the straight way, a hostile hub is gone round and one's own crossed,
//! and a map without the field (format 1, 0.2.4's) routes exactly as the router did before it priced classes
//! (the base commit's Routing files, from git). The fifth argument of Find, FindCost and FindMany is today's
//! waterWalking flag or an opts table { waterWalking, profile }. Every result carries yards beside its cost,
//! a format 2 graph edge is priced per profile (hand-made edge records), Find reports the hostile hubs of the
//! map's `hubs` metadata its drawn line enters, the drawn line straightens only over ground no costlier than
//! the path it replaces, and ReuseMany keeps a batch to the profile it was priced for. With the maps' `zone`
//! field, opts.danger multiplies a step into a dangerous zone; without it every result is today's;
//! Path.ZoneAt reads a point's zone. (Ported from tests/nav-router.test.js.)

use std::collections::{BTreeMap, BTreeSet};
use std::f64::consts::SQRT_2;

use forge_addontest::navmap::{b32, enc, encode_areas, write_map, zigzag, FixtureCell, FixtureMap, MapDir};
use forge_addontest::run::{addons_dir, root, toc_entries};
use forge_addontest::tmp::TempDir;
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const C: usize = 128;
const CS: f64 = 1600.0 / 3.0 / C as f64;
const MAP: u32 = 7;
const X0: usize = 20;
const S: usize = 24;
const X1: usize = X0 + S;
const Y0: usize = 64;

#[derive(Clone, Copy, Debug)]
struct P {
	x: f64,
	y: f64,
}

fn at(x: f64, y: f64) -> P {
	P { x: (x + 0.5) * CS, y: (y + 0.5) * CS }
}
fn from() -> P {
	at(X0 as f64, Y0 as f64)
}
fn to() -> P {
	at(X1 as f64, Y0 as f64)
}
fn lua(p: P) -> String {
	format!("{{ x = {}, y = {}, z = 0 }}", js(p.x), js(p.y))
}
fn js(v: f64) -> String {
	// Lua reads the shortest round-trip digits as the same double.
	let s = format!("{v:?}");
	s.strip_suffix(".0").map(str::to_string).unwrap_or(s)
}

const STRAIGHT: f64 = S as f64 * CS;
fn round_len(d: usize) -> f64 {
	(S as f64 + 2.0 * d as f64 - 4.0 + 2.0 * SQRT_2) * CS
}
fn round_at(d: usize, mult: f64) -> f64 {
	(mult * (S as f64 + 2.0 * d as f64 - 5.0 + 2.0 * SQRT_2) + 1.0) * CS
}

type Cells = BTreeMap<usize, FixtureCell>;

#[derive(Clone, Copy, Default)]
struct Cls {
	val: Option<u8>,
	cls: Option<u8>,
}
fn cls(c: u8) -> Cls {
	Cls { val: None, cls: Some(c) }
}
fn val(v: u8) -> Cls {
	Cls { val: Some(v), cls: None }
}

/// The straight strip (row Y0, X0..X1) and a U of depth d above it, sharing its end cells.
fn layout(d: usize, strip: Cls, round: Cls) -> Cells {
	let mut cells = Cells::new();
	let mut set = |x: usize, y: usize, c: Cls| {
		cells.insert(x * C + y, FixtureCell { val: c.val.unwrap_or(1), cls: c.cls.unwrap_or(0) });
	};
	for x in X0..=X1 {
		set(x, Y0, if x == X0 || x == X1 { Cls::default() } else { strip });
	}
	for y in Y0 - d..Y0 {
		set(X0, y, round);
		set(X1, y, round);
	}
	for x in X0 + 1..X1 {
		set(x, Y0 - d, round);
	}
	cells
}

#[derive(Default)]
struct Opts<'a> {
	nx: usize,
	graph: Option<Vec<Option<String>>>,
	hubs: Option<String>,
	zones: Option<&'a dyn Fn(usize, usize) -> u16>,
}

fn map_files(cells: &Cells, classes: bool, o: Opts) -> MapDir {
	let set: Vec<(usize, FixtureCell)> = cells.iter().map(|(&g, &c)| (g, c)).collect();
	write_map(&FixtureMap { map: MAP, cells: C, nx: o.nx.max(1), set: &set, classes, graph: o.graph.as_deref(), hubs: o.hubs.as_deref(), zones: o.zones, gen: "-- tests/addontest/nav-router.rs" })
}

struct Q {
	id: String,
	kind: &'static str,
	opts: String,
}
fn q(id: &str, kind: &'static str, opts: &str) -> Q {
	Q { id: id.into(), kind, opts: opts.into() }
}

fn call(x: &Q) -> String {
	let id = serde_json::to_string(&x.id).unwrap();
	let o = &x.opts;
	match x.kind {
		"find" => {
			format!("Path.Find({MAP}, A, B, function(points, cost, job) out[{id}] = {{ cost = str(cost), points = flat(points), yards = job and str(job.yards), hubs = job and job.hubs }} end, {o})")
		}
		"cost" => format!("Path.FindCost({MAP}, A, B, function(cost, reason, job) out[{id}] = {{ cost = str(cost or reason), yards = job and str(job.yards) }} end, {o})"),
		"many" => format!("Path.FindMany({MAP}, A, {{ B }}, function(costs, reason, job) out[{id}] = {{ cost = str(costs[1] or reason), yards = job and job.yards and str(job.yards[1]) }} end, {o})"),
		"lua" => o.clone(),
		k => panic!("{k}"),
	}
}

/// Polestar_Nav without its maps: the TOC's Routing files and API.lua.
fn ours() -> Addon {
	let files: Vec<String> = toc_entries(&addons_dir().join("Polestar_Nav")).unwrap().into_iter().filter(|f| !f.ends_with(".xml")).collect();
	Addon::Files("Polestar_Nav".into(), files)
}

/// Runs the queries on the map with the router `addon` -> { id: { cost, points?, yards?, hubs? } }.
fn route_with(addon: Addon, map: &MapDir, queries: &[Q], from: P, to: P, tail: &str) -> Value {
	let script = format!(
		r#"
local Path = Polestar_NavEngine
local frames = {{}}
Path.after = function(fn) frames[#frames + 1] = fn end
local function str(v) return type(v) == "number" and string.format("%.17g", v) or (v ~= nil and tostring(v) or nil) end
local function flat(points)
	if not points then return nil end
	local out = {{}}
	for i, p in ipairs(points) do out[i] = {{ str(p.x), str(p.y) }} end
	return out
end
local A, B = {}, {}
local out = {{}}
{}
while #frames > 0 do table.remove(frames, 1)() end
{tail}
emit(out)"#,
		lua(from),
		lua(to),
		queries.iter().map(call).collect::<Vec<_>>().join("\n")
	);
	emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], before: map.dofiles(), addons: vec![addon], script, ..Default::default() }).remove(0)
}

fn route(map: &MapDir, queries: &[Q]) -> Value {
	route_with(ours(), map, queries, from(), to(), "")
}

fn num(r: &Value) -> f64 {
	r["cost"].as_str().unwrap_or_else(|| panic!("no cost: {r}")).parse().unwrap()
}
fn close(r: &Value, want: f64, what: &str) {
	assert!((num(r) - want).abs() < 1e-9, "{what}: cost {}, want {want}", r["cost"]);
}
fn points(r: &Value) -> Vec<(f64, f64)> {
	r["points"].as_array().unwrap().iter().map(|p| (p[0].as_str().unwrap().parse().unwrap(), p[1].as_str().unwrap().parse().unwrap())).collect()
}
fn straight(r: &Value) -> bool {
	points(r).iter().all(|p| (p.1 - from().y).abs() < 1e-9)
}
fn round(r: &Value) -> bool {
	points(r).iter().any(|p| p.1 < from().y - 2.0 * CS)
}
fn drawn(r: &Value) -> f64 {
	points(r).windows(2).map(|w| (w[1].0 - w[0].0).hypot(w[1].1 - w[0].1)).sum()
}
fn yards(r: &Value) -> f64 {
	r["yards"].as_str().unwrap_or_else(|| panic!("no yards: {r}")).parse().unwrap()
}
fn yards_near(got: f64, want: f64, what: &str, tol: f64) {
	assert!((got - want).abs() <= tol, "{what}: yards {got}, want {want} (within {tol})");
}
fn empty(v: &Value) -> bool {
	v.as_object().is_some_and(|o| o.is_empty()) || v.as_array().is_some_and(|a| a.is_empty())
}

#[test]
fn costs_lua_the_ground_classes_the_multipliers_and_the_faction_profiles() {
	let got = emitted(&RunAddon {
		addons: vec![ours()],
		script: r#"
local K = Polestar_NavCosts
local function m(c, p) return K.Mult(c, p) end
local function six(t) return { t[0], t[1], t[2], t[3], t[4], t[5] } end
emit({
	class = K.CLASS, hubs = { K.HUB_ALLIANCE, K.HUB_HORDE }, hub = K.HUB, min = K.MIN, mult = six(K.MULT),
	profiles = { K.Profile("Alliance"), K.Profile("Horde"), K.Profile("Neutral") or "nil", K.Profile(nil) or "nil" },
	m = { m(0), m(1, "Horde"), m(3, "Alliance"), m(4), m(5, "Horde"), m(8 + 1, "Horde"), m(8 + 1, "Alliance"), m(8 + 1), m(16 + 3, "Alliance"), m(16 + 3, "Horde"), m(16 + 3), m(8 + 16, "Horde"), m(8 + 16, "Alliance") },
	style = { K.Style(nil), K.Style("fastest"), K.Style("roads"), K.Style("Sideways"), K.Style("balanced") },
	styles = {
		fastest = { mult = six(K.STYLES.fastest.MULT), min = K.STYLES.fastest.MIN, min2 = K.Min("fastest") },
		balanced = { mult = six(K.STYLES.balanced.MULT), min = K.STYLES.balanced.MIN, min2 = K.Min(nil) },
		roads = { mult = six(K.STYLES.roads.MULT), min = K.STYLES.roads.MIN, min2 = K.Min("roads") },
	},
	ms = { K.Mult(3, nil, "fastest"), K.Mult(1, nil, "roads"), K.Mult(8, "Horde", "roads"), K.Mult(1, "Horde", "Sideways") },
})"#
		.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(got["class"], json!({ "NORMAL": 0, "ROAD": 1, "GENTLE": 2, "STEEP": 3, "INDOOR": 4, "CITY": 5 }));
	assert_eq!(got["hubs"], json!([8, 16]));
	assert_eq!(got["hub"], 20);
	assert_eq!(got["mult"], json!([1, 0.8, 1.3, 2.5, 2, 1]));
	assert_eq!(got["min"], 0.8, "MIN is the smallest multiplier: the heuristic stays admissible");
	assert_eq!(got["profiles"], json!(["Alliance", "Horde", "nil", "nil"]));
	assert_eq!(got["m"], json!([1, 0.8, 2.5, 2, 1, 16, 0.8, 0.8, 50, 2.5, 2.5, 20, 20]));
	assert_eq!(got["style"], json!(["balanced", "fastest", "roads", "balanced", "balanced"]), "Costs.Style: anything not a style is balanced");
	assert_eq!(got["styles"]["fastest"], json!({ "mult": [1, 1, 1, 1.2, 2, 1], "min": 1, "min2": 1 }));
	assert_eq!(got["styles"]["balanced"], json!({ "mult": [1, 0.8, 1.3, 2.5, 2, 1], "min": 0.8, "min2": 0.8 }));
	assert_eq!(got["styles"]["roads"], json!({ "mult": [1, 0.5, 1.6, 4, 2, 1], "min": 0.5, "min2": 0.5 }));
	assert_eq!(got["ms"], json!([1.2, 0.5, 20, 0.8]));
	// The packer prices the graph as the router prices a step: forge-nav's table is Costs.lua's.
	for c in 0..32u8 {
		for (i, p) in forge_nav::pack::PROFILES.iter().enumerate() {
			let want = forge_nav::pack::mult(c, *p);
			let m = if c & 7 > 5 { 1.0 } else { got["mult"][(c & 7) as usize].as_f64().unwrap() };
			let hostile = (*p == Some("Horde") && c & 8 != 0) || (*p == Some("Alliance") && c & 16 != 0);
			assert_eq!(want, if hostile { m * 20.0 } else { m }, "class byte {c}, profile {i}");
		}
	}
	let toc: Vec<String> = toc_entries(&addons_dir().join("Polestar_Nav")).unwrap().iter().map(|f| f.replace('\\', "/")).collect();
	let (c, g) = (toc.iter().position(|f| f == "Routing/Costs.lua"), toc.iter().position(|f| f == "Routing/PathGrid.lua"));
	assert!(c.is_some() && c < g, "Costs.lua loads before the other Routing files");
}

#[test]
fn format_2_a_road_is_taken_while_it_is_at_most_1_25_times_the_straight_way_not_at_128_yd() {
	let road = cls(1);
	let r120 = route(
		&map_files(&layout(3, Cls::default(), road), true, Opts::default()),
		&[q("none", "find", "nil"), q("horde", "find", r#"{ profile = "Horde" }"#), q("cost", "cost", "nil"), q("many", "many", r#"{ profile = "Alliance" }"#)],
	);
	assert!(round_len(3) > 1.19 * STRAIGHT && round_len(3) < 1.21 * STRAIGHT, "the road is 120 yd");
	for id in ["none", "horde"] {
		assert!(round(&r120[id]), "{id}: by the road");
		close(&r120[id], round_at(3, 0.8), id);
	}
	close(&r120["cost"], round_at(3, 0.8), "FindCost");
	close(&r120["many"], round_at(3, 0.8), "FindMany");
	let r130 = route(&map_files(&layout(4, Cls::default(), road), true, Opts::default()), &[q("none", "find", "nil"), q("alliance", "find", r#"{ profile = "Alliance" }"#)]);
	assert!(round_len(4) > 1.28 * STRAIGHT && round_at(4, 0.8) > STRAIGHT);
	for id in ["none", "alliance"] {
		assert!(straight(&r130[id]), "{id}: the straight strip");
		close(&r130[id], STRAIGHT, id);
	}
}

fn strip_only(cells: Cells) -> Cells {
	cells.into_iter().filter(|(l, _)| l % C == Y0).collect()
}

#[test]
fn format_2_a_horde_player_goes_round_an_alliance_hub_the_alliance_player_and_no_profile_cross() {
	let queries =
		|| [q("none", "find", "nil"), q("alliance", "find", r#"{ profile = "Alliance" }"#), q("horde", "find", r#"{ profile = "Horde" }"#), q("hordeMany", "many", r#"{ profile = "Horde" }"#)];
	let alliance = route(&map_files(&layout(4, cls(8), Cls::default()), true, Opts::default()), &queries());
	assert!(round(&alliance["horde"]), "Horde: round the Alliance hub");
	close(&alliance["horde"], round_len(4), "Horde");
	close(&alliance["hordeMany"], round_len(4), "Horde, FindMany");
	for id in ["alliance", "none"] {
		assert!(straight(&alliance[id]), "{id}: through it");
		close(&alliance[id], STRAIGHT, id);
	}
	let horde = route(&map_files(&layout(4, cls(16), Cls::default()), true, Opts::default()), &queries());
	assert!(round(&horde["alliance"]));
	close(&horde["alliance"], round_len(4), "Alliance");
	for id in ["horde", "none"] {
		assert!(straight(&horde[id]));
		close(&horde[id], STRAIGHT, id);
	}
	// Crossing a hostile hub is still a route when it is the only way: x 20, never closed.
	let only = route(&map_files(&strip_only(layout(4, cls(8), Cls::default())), true, Opts::default()), &[q("horde", "find", r#"{ profile = "Horde" }"#)]);
	close(&only["horde"], (20.0 * (S as f64 - 1.0) + 1.0) * CS, "Horde through the only way");
}

// #3641 (Hillsbrad Fields, Horde, 0.4.2.2): a player's walk (walkLevel set, the strict policy on) that starts or ends
// inside a town hostile to the player (opts.homeHub, Nav/Walk.lua: Path.HubAt at either end) is priced as for no
// profile, as 0.4.1.1 priced it: a quest goal in the town is walked to as the town's own people walk, not round its
// buildings at twenty times the cost (2x the expansions and 164 yd for 126 there). The town is still named in
// job.hubs, and the walk is still checked under the player's own policy. 0.4.2 dropped homeHub for player walks.
#[test]
fn a_player_walk_into_a_hostile_hub_s_ground_is_priced_as_the_town_s_own_people_walk_and_still_names_it() {
	let mid = at(X0 as f64 + S as f64 / 2.0, Y0 as f64);
	let hubs = format!("{{\n\t\t{{ id = 11, side = \"Alliance\", name = \"Hillsbrad Fields\", disks = {{ {{ {}, {}, 12 }} }} }},\n\t}}", js(mid.x), js(mid.y));
	let policy = q("policy", "lua", r#"Polestar = { Nav = { danger = { Blocked = function(map, x, y, X, Y, profile) checked = profile return nil end } } }"#);
	let got = route_with(
		ours(),
		&map_files(&layout(4, cls(8), Cls::default()), true, Opts { hubs: Some(hubs), ..Default::default() }),
		&[
			policy,
			q("horde", "find", r#"{ profile = "Horde", walkLevel = 0 }"#),
			q("home", "find", r#"{ profile = "Horde", walkLevel = 0, homeHub = true }"#),
			q("homeMany", "many", r#"{ profile = "Horde", walkLevel = 0, homeHub = true }"#),
		],
		from(),
		to(),
		"out.checked = checked",
	);
	assert!(round(&got["horde"]), "a walk with no end in the town still goes round it: {got}");
	assert!(straight(&got["home"]), "into the town: through it, as its own people walk: {got}");
	close(&got["home"], STRAIGHT, "home");
	close(&got["homeMany"], STRAIGHT, "home, FindMany");
	assert_eq!(got["home"]["hubs"], json!([{ "id": 11, "name": "Hillsbrad Fields" }]), "the town is still named for the player");
	assert_eq!(got["checked"], "Horde", "the walk is checked under the player's own policy");
}

// #3641 (Fitz in Hillsbrad Fields): the player's own steps are evidence the maps' 4-yd cells can miss (an orchard's
// trees, a fence's gap). Path.SetTrail opens the steps of a walked trail the grid has no short way for, for the
// map's searches until it is cleared: a walk then goes his way. Here the strip has a hole a cell wide, so the grid's
// way is round the U; the trail walked along the strip, 2 yd a step, crosses it.
#[test]
fn a_walked_trail_opens_the_steps_the_grid_closes_for_the_searches_until_it_is_cleared() {
	let mut cells = layout(4, Cls::default(), Cls::default());
	cells.remove(&((X0 + S / 2) * C + Y0));
	let (a, b) = (from(), to());
	let n = ((b.x - a.x) / 2.0).ceil() as usize;
	let samples: Vec<String> = (0..=n).map(|i| format!("{}, {}, false", js(a.x + (b.x - a.x) * i as f64 / n as f64), js(a.y))).collect();
	let drain = "while #frames > 0 do table.remove(frames, 1)() end";
	let got = route(
		&map_files(&cells, true, Opts::default()),
		&[
			q("before", "find", r#"{ profile = "Horde" }"#),
			q("drain1", "lua", drain),
			q("set", "lua", &format!("out.gaps = {{ Path.SetTrail({MAP}, {{ {} }}) }}", samples.join(", "))),
			q("with", "find", r#"{ profile = "Horde" }"#),
			q("withMany", "many", r#"{ profile = "Horde" }"#),
			q("drain2", "lua", drain),
			q("again", "lua", &format!("out.again = {{ Path.SetTrail({MAP}, {{ {} }}) }}", samples.join(", "))),
			q("clear", "lua", &format!("Path.SetTrail({MAP}, nil)")),
			q("cleared", "find", r#"{ profile = "Horde" }"#),
		],
	);
	assert!(round(&got["before"]), "the grid's way: round the U: {got}");
	close(&got["before"], round_len(4), "before");
	assert!(got["gaps"][0].as_f64().unwrap() >= 1.0, "the hole the trail crossed is a gap: {got}");
	assert!(straight(&got["with"]), "with the trail: along it, through the hole: {got}");
	close(&got["with"], STRAIGHT, "with");
	close(&got["withMany"], STRAIGHT, "with, FindMany");
	assert_eq!(got["again"][0], got["gaps"][0], "the same trail makes the same joins");
	assert!(round(&got["cleared"]), "cleared: round again: {got}");
}

// #3451: a walk asked at a step change set the player's trail first, and Path.SetTrail decoded every cluster the
// last minute of his steps crossed in that frame (dropped at rest while he stood at the goal): 30-60 ms frames in
// the arrow stretches, most of the step changes' cost. It reads decoded clusters only: on ground no search has
// decoded it makes no joins and decodes nothing; once the search has decoded it, the same trail opens the hole.
#[test]
fn a_walked_trail_reads_decoded_clusters_only_and_decodes_nothing_itself_3451() {
	let mut cells = layout(4, Cls::default(), Cls::default());
	cells.remove(&((X0 + S / 2) * C + Y0));
	let (a, b) = (from(), to());
	let n = ((b.x - a.x) / 2.0).ceil() as usize;
	let samples: Vec<String> = (0..=n).map(|i| format!("{}, {}, false", js(a.x + (b.x - a.x) * i as f64 / n as f64), js(a.y))).collect();
	let set = format!("Path.SetTrail({MAP}, {{ {} }})", samples.join(", "));
	let got = route(
		&map_files(&cells, true, Opts::default()),
		&[
			q("cold", "lua", &format!("local d = Path.decodes or 0; out.cold = {{ {set} }}; out.coldDecodes = (Path.decodes or 0) - d")),
			q("before", "find", r#"{ profile = "Horde" }"#),
			q("drain", "lua", "while #frames > 0 do table.remove(frames, 1)() end"),
			q("warm", "lua", &format!("local d = Path.decodes or 0; out.warm = {{ {set} }}; out.warmDecodes = (Path.decodes or 0) - d")),
		],
	);
	assert_eq!(got["cold"][0].as_f64(), Some(0.0), "no cluster decoded: no joins: {got}");
	assert_eq!(got["coldDecodes"].as_f64(), Some(0.0), "and nothing decoded for the trail: {got}");
	assert!(round(&got["before"]), "the grid's way: round the U: {got}");
	assert!(got["warm"][0].as_f64().unwrap() >= 1.0, "decoded by the search: the hole the trail crossed is a gap: {got}");
	assert_eq!(got["warmDecodes"].as_f64(), Some(0.0), "{got}");
}

// #3451 (0.4.3's arrow audit, Zephras step 52): every walk the arrow asks hands the router the player's last minute
// of steps again, and Path.SetTrail snapped all of them (up to 300) to the grid in that frame: half of a step
// change's cost on a kill-as-you-meet tour, where the target changes every few seconds. Between two asks the trail
// only moves on by a few places, so a place snapped before keeps its node: N new places cost N snaps (and the new
// first place one more, the height before it gone), and the joins are the ones a fresh trail makes.
#[test]
fn a_walked_trail_set_again_snaps_only_its_new_places_and_joins_as_a_fresh_one_3451() {
	let tmp = TempDir::new("polestar-nav-snaps-");
	let count = tmp.path().join("count-snaps.lua");
	std::fs::write(&count, "local _, ns = ...\nstub.navNs = ns\nlocal snap = ns.PathGrid.snap\nstub.snaps = 0\nns.PathGrid.snap = function(...) stub.snaps = stub.snaps + 1 return snap(...) end\n")
		.unwrap();
	let mut files: Vec<String> = toc_entries(&addons_dir().join("Polestar_Nav")).unwrap().into_iter().filter(|f| !f.ends_with(".xml")).collect();
	let at_grid = files.iter().position(|f| f.ends_with("PathGrid.lua")).unwrap();
	files.insert(at_grid + 1, count.to_string_lossy().into_owned());
	let mut cells = layout(4, Cls::default(), Cls::default());
	cells.remove(&((X0 + S / 2) * C + Y0));
	let (a, b) = (from(), to());
	let n = ((b.x - a.x) / 2.0).ceil() as usize;
	let samples: Vec<String> = (0..=n).map(|i| format!("{}, {}, false", js(a.x + (b.x - a.x) * i as f64 / n as f64), js(a.y))).collect();
	let set = |id: &str, from: usize, to: usize| {
		q(id, "lua", &format!("local s = stub.snaps; out.{id} = {{ Path.SetTrail({MAP}, {{ {} }}) }}; out.{id}Snaps = stub.snaps - s", samples[from..to].join(", ")))
	};
	let got = route_with(
		Addon::Files("Polestar_Nav".into(), files),
		&map_files(&cells, true, Opts::default()),
		&[
			q("before", "find", r#"{ profile = "Horde" }"#),
			q("drain", "lua", "while #frames > 0 do table.remove(frames, 1)() end"),
			set("first", 0, n - 9),
			set("grown", 0, n - 6),
			set("moved", 2, n - 4),
			q("with", "find", r#"{ profile = "Horde" }"#),
			q("forget", "lua", &format!("stub.navNs.PathGrid.State({MAP}).trailMemo = nil")),
			set("fresh", 2, n - 4),
		],
		a,
		b,
		"",
	);
	assert!(got["first"][0].as_f64().unwrap() >= 1.0, "the hole the trail crossed is a gap: {got}");
	assert_eq!(got["firstSnaps"].as_u64(), Some((n - 9) as u64), "a first trail: every place snapped: {got}");
	assert_eq!(got["grownSnaps"].as_u64(), Some(3), "3 places added: 3 snapped: {got}");
	assert_eq!(got["movedSnaps"].as_u64(), Some(3), "2 dropped, 2 added: the 2 and the new first place snapped: {got}");
	assert_eq!(got["freshSnaps"].as_u64(), Some((n - 6) as u64), "{got}");
	assert_eq!(got["moved"], got["fresh"], "the same joins as a fresh trail's: {got}");
	assert!(straight(&got["with"]), "with the trail: along it, through the hole: {got}");
	close(&got["with"], STRAIGHT, "with");
}

// Two searches queued together, the second marked urgent (Routing/PathJobs.lua: the walk the arrow is on,
// Nav/Walk.lua), one slice a frame (a zero budget): which one answers first, and the frames each took.
fn urgent_order(urgent: bool) -> Value {
	let map = map_files(&layout(3, Cls::default(), Cls::default()), true, Opts::default());
	let script = format!(
		r#"
local Path = Polestar_NavEngine
local frames = {{}}
Path.after = function(fn) frames[#frames + 1] = fn end
Path.budget = 0
local A, B = {a}, {b}
local order = {{}}
Path.Find({MAP}, A, B, function(points) order[#order + 1] = points and "leg" or "leg failed" end, nil)
local job = Path.Find({MAP}, B, A, function(points) order[#order + 1] = points and "arrow" or "arrow failed" end, nil)
job.urgent = {urgent}
local n = 0
while #frames > 0 and n < 10000 do n = n + 1 table.remove(frames, 1)() end
emit({{ order = order }})"#,
		a = lua(from()),
		b = lua(to()),
	);
	emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], before: map.dofiles(), addons: vec![ours()], script, ..Default::default() }).remove(0)
}

#[test]
fn an_urgent_search_the_arrow_s_own_walk_is_sliced_before_one_queued_ahead_of_it() {
	// 0.3.7: the arrow's re-ask shared the budget with the later legs' searches, and landed seconds late, far
	// behind a player walking on.
	assert_eq!(urgent_order(true)["order"], json!(["arrow", "leg"]), "the urgent search answers first");
	assert_eq!(urgent_order(false)["order"], json!(["leg", "arrow"]), "without it, the order they were queued in");
}

// The arrow's walk and its sketch (Nav/Walk.lua: Path.FindCoarse, the shape drawn until the path is in), both urgent,
// asked in that order, one slice a frame: the sketch answers first, so the shape is drawn a frame after the ask and
// the path replaces it (0.4.2: the sketch waited behind the walk and was dropped when the walk came in).
#[test]
fn the_arrows_urgent_sketch_is_sliced_before_its_urgent_walk() {
	let map = map_files(&layout(3, Cls::default(), Cls::default()), true, Opts::default());
	let script = format!(
		r#"
local Path = Polestar_NavEngine
local frames = {{}}
Path.after = function(fn) frames[#frames + 1] = fn end
Path.budget = 0
local A, B = {a}, {b}
local order = {{}}
local walk = Path.Find({MAP}, A, B, function(points) order[#order + 1] = points and "walk" or "walk failed" end, nil)
walk.urgent = true
local sketch = Path.FindCoarse({MAP}, A, B, function(points, reason) order[#order + 1] = "sketch" end, nil)
sketch.urgent = true
local n, sketchFrame = 0, nil
while #frames > 0 and n < 10000 do
	n = n + 1
	table.remove(frames, 1)()
	if not sketchFrame and order[1] == "sketch" then sketchFrame = n end
end
emit({{ order = order, sketchFrame = sketchFrame }})"#,
		a = lua(from()),
		b = lua(to()),
	);
	let got = emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], before: map.dofiles(), addons: vec![ours()], script, ..Default::default() }).remove(0);
	assert_eq!(got["order"], json!(["sketch", "walk"]), "{got}");
	assert!(got["sketchFrame"].as_i64().unwrap() <= 2, "the sketch's answer within a frame of its slice: {got}");
}

// #4149: a pump the router armed (Path.after) and never ran left every search waiting until a reload, "Finding a
// walking route" for good: Routing/PathJobs.lua's flag said a pump was coming, so no search armed another. Each
// case: two searches, one job a frame (a zero budget), frames as the client runs them (OnUpdate scripts, then the
// timers the frame before armed, each in its own protected call); `setup` breaks one thing first.
fn stall(setup: &str) -> Value {
	let map = map_files(&layout(3, Cls::default(), Cls::default()), true, Opts::default());
	let script = format!(
		r#"
local Path = Polestar_NavEngine
local frames, arms, lose, fail, held = {{}}, 0, 0, 0, nil
Path.after = function(fn)
	arms = arms + 1
	if fail > 0 then fail = fail - 1 error("Path.after failed") end
	if lose > 0 then lose = lose - 1 held = fn return end
	frames[#frames + 1] = fn
end
local errors = {{}}
geterrorhandler = function() return function(e) errors[#errors + 1] = tostring(e) end end
local function frame()
	local due = frames
	frames = {{}}
	stub.advance(0.05)
	for _, fn in ipairs(due) do
		local ok, e = pcall(fn)
		if not ok then errors[#errors + 1] = tostring(e) end
	end
end
Path.budget = 0
local A, B = {a}, {b}
local t0 = stub.now
local first, second, at
local function ask()
	return Path.Find({MAP}, A, B, function(points, reason) first, at = points and "walk" or tostring(reason), stub.now - t0 end, nil)
end
local function also()
	return Path.Find({MAP}, B, A, function(points, reason) second = points and "walk" or tostring(reason) end, nil)
end
local late, most = nil, 0
{setup}
for _ = 1, 200 do
	frame()
	if late then most = math.max(most, #frames) end
	if held and not late and arms > 1 then late = true frames[#frames + 1] = held end
	if first and second then break end
end
Path.Busy()
emit({{ first = first, second = second, seconds = at, errors = errors, asked = asked, most = most, late = late, idle = not Path.Busy() }})"#,
		a = lua(from()),
		b = lua(to()),
	);
	emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], before: map.dofiles(), addons: vec![ours()], script, ..Default::default() }).remove(0)
}

#[test]
fn a_pump_whose_timer_never_fires_is_armed_again_and_the_walk_still_arrives_4149() {
	let got = stall("lose = 1\nask()\nalso()");
	assert_eq!((got["first"].as_str(), got["second"].as_str()), (Some("walk"), Some("walk")), "both walks arrive: {got}");
	let s = got["seconds"].as_f64().unwrap();
	assert!(s <= 2.0, "within a second or two of the ask: {s} s, {got}");
	assert_eq!(got["late"], true, "the lost timer turned up after all, after the pump was armed again: {got}");
	assert_eq!(got["most"], 1, "it ran nothing: one pump a frame, never two: {got}");
	assert_eq!(got["idle"], true, "the queue empties: {got}");
}

#[test]
fn path_after_failing_once_is_reported_and_the_walk_still_arrives_4149() {
	// Nav/Walk.lua asks under pcall: a failure thrown back to it was lost without a word.
	let got = stall("fail = 1\nasked = pcall(ask)\nalso()");
	assert_eq!(got["asked"], true, "the ask itself doesn't fail: {got}");
	assert_eq!((got["first"].as_str(), got["second"].as_str()), (Some("walk"), Some("walk")), "both walks arrive: {got}");
	assert!(got["seconds"].as_f64().unwrap() <= 2.0, "within a second or two: {got}");
	let errors = got["errors"].as_array().unwrap();
	assert!(errors.len() == 1 && errors[0].as_str().unwrap().contains("Path.after failed"), "reported once to the error frame: {got}");
	assert_eq!(got["idle"], true, "{got}");
}

#[test]
fn a_pump_failing_between_a_job_s_slice_and_its_answer_answers_it_and_runs_the_rest_4149() {
	// The failure comes in the pump's own bookkeeping after a slice (Path.clock, outside any search's coroutine).
	let got = stall(
		r#"local job, real = nil, Path.clock
Path.clock = function()
	if job and job.frames >= 1 and not coroutine.running() then job = nil error("slice bookkeeping failed") end
	return real()
end
job = ask()
also()"#,
	);
	assert_eq!(got["first"], "error", "the search it was slicing is answered, as one failing in its slice: {got}");
	assert_eq!(got["second"], "walk", "the one queued behind it still runs: {got}");
	let errors = got["errors"].as_array().unwrap();
	assert!(errors.len() == 1 && errors[0].as_str().unwrap().contains("slice bookkeeping failed"), "the error still reaches the error frame: {got}");
	assert_eq!(got["idle"], true, "{got}");
}

#[test]
fn the_fifth_argument_a_boolean_is_waterwalking_a_table_is_opts() {
	let map = map_files(&layout(4, val(2), Cls::default()), true, Opts::default());
	let got = route(
		&map,
		&[
			q("swim", "find", "nil"),
			q("swimHorde", "find", r#"{ profile = "Horde" }"#),
			q("walk", "find", "true"),
			q("walkOpts", "find", r#"{ waterWalking = true, profile = "Horde" }"#),
			q("walkCost", "cost", "true"),
			q("walkCostOpts", "cost", "{ waterWalking = true }"),
			q("walkMany", "many", "true"),
			q("walkManyOpts", "many", r#"{ waterWalking = true, profile = "Alliance" }"#),
		],
	);
	for id in ["swim", "swimHorde"] {
		assert!(round(&got[id]), "{id}: round the water");
		close(&got[id], round_len(4), id);
	}
	for id in ["walk", "walkOpts", "walkCost", "walkCostOpts", "walkMany", "walkManyOpts"] {
		close(&got[id], STRAIGHT, id);
	}
}

/// A router of an older commit (its Routing files and API.lua from git), or None outside a checkout.
fn router_at(rev: &str, rels: &[&str]) -> Option<(TempDir, Addon)> {
	let show =
		|rel: &str| std::process::Command::new("git").arg("-C").arg(root()).arg("show").arg(format!("{rev}:addon/Polestar_Nav/{rel}")).output().ok().filter(|o| o.status.success()).map(|o| o.stdout);
	show("API.lua")?;
	let tmp = TempDir::new("polestar-router-base-");
	let dir = tmp.path().join("Polestar_Nav");
	std::fs::create_dir_all(dir.join("Routing")).unwrap();
	for rel in rels {
		std::fs::write(dir.join(rel), show(rel).unwrap_or_else(|| panic!("git show {rev}:{rel}"))).unwrap();
	}
	std::fs::write(dir.join("Polestar_Nav.toc"), format!("{}\n", rels.join("\n"))).unwrap();
	Some((tmp, Addon::dir("Polestar_Nav", dir)))
}

fn strip_new(v: &mut Value) {
	for r in v.as_object_mut().unwrap().values_mut() {
		assert!(r.get("yards").is_some(), "yards present");
		r.as_object_mut().unwrap().remove("yards");
		r.as_object_mut().unwrap().remove("hubs");
	}
}

#[test]
fn format_1_no_class_field_the_same_points_and_costs_as_the_router_before_classes_for_any_profile() {
	let Some((_tmp, before)) = router_at("f537d1d", &["Routing/PathGrid.lua", "Routing/Path.lua", "Routing/PathJobs.lua", "API.lua"]) else {
		eprintln!("skipped: no git history with f537d1d");
		return;
	};
	let ours_q = || {
		[
			q("none", "find", "nil"),
			q("horde", "find", r#"{ profile = "Horde" }"#),
			q("alliance", "find", r#"{ profile = "Alliance" }"#),
			q("walk", "find", "true"),
			q("walkOpts", "find", r#"{ waterWalking = true, profile = "Horde" }"#),
			q("cost", "cost", r#"{ profile = "Alliance" }"#),
			q("many", "many", r#"{ profile = "Horde" }"#),
			q("manyWalk", "many", "true"),
		]
	};
	let theirs = || {
		[
			q("none", "find", "nil"),
			q("horde", "find", "nil"),
			q("alliance", "find", "nil"),
			q("walk", "find", "true"),
			q("walkOpts", "find", "true"),
			q("cost", "cost", "nil"),
			q("many", "many", "nil"),
			q("manyWalk", "many", "true"),
		]
	};
	for (what, cells) in [("road", layout(3, Cls::default(), cls(1))), ("hub", layout(4, cls(8), Cls::default())), ("water", layout(4, val(2), Cls::default()))] {
		let map = map_files(&cells, false, Opts::default());
		let mut got = route(&map, &ours_q());
		let want = route_with(before.clone(), &map, &theirs(), from(), to(), "");
		strip_new(&mut got);
		assert_eq!(got, want, "{what}: identical to the router before classes");
		close(&got["none"], if what == "water" { round_len(4) } else { STRAIGHT }, what);
	}
	let bends = [bend(12, 12, 0, 2), bend(10, 10, 1, 0)];
	let r = rim();
	for (what, cells, goal) in [("90 degree bend", &bends[0].0, bends[0].1), ("45 degree bend", &bends[1].0, bends[1].1), ("rim", &r.cells, hub_to())] {
		let map = map_files(cells, false, Opts::default());
		let mut got = route_with(ours(), &map, &ours_q(), from(), goal, "");
		let want = route_with(before.clone(), &map, &theirs(), from(), goal, "");
		strip_new(&mut got);
		assert_eq!(got, want, "{what}: identical to the router before classes");
		assert_eq!(got["none"]["points"].as_array().unwrap().len(), 2, "{what}: one straight segment");
	}
}

#[test]
fn format_1_finds_yards_are_the_drawn_lines_length_findcosts_and_findmanys_the_cost_and_no_hubs() {
	for (what, cells) in [("road", layout(3, Cls::default(), cls(1))), ("water", layout(4, val(2), Cls::default()))] {
		let got = route(
			&map_files(&cells, false, Opts::default()),
			&[
				q("none", "find", "nil"),
				q("horde", "find", r#"{ profile = "Horde" }"#),
				q("walk", "find", "true"),
				q("cost", "cost", r#"{ profile = "Alliance" }"#),
				q("many", "many", r#"{ profile = "Horde" }"#),
				q("manyWalk", "many", "true"),
			],
		);
		for id in ["none", "horde", "walk"] {
			yards_near(yards(&got[id]), drawn(&got[id]), &format!("{what} {id}"), 1e-9);
			assert!(empty(&got[id]["hubs"]), "{what} {id}: no hubs");
		}
		for id in ["cost", "many", "manyWalk"] {
			assert_eq!(got[id]["yards"], got[id]["cost"], "{what} {id}: yards = cost");
		}
	}
}

#[test]
fn format_2_yards_are_the_drawn_lines_length_under_every_profile_and_findmanys_match_finds() {
	let profiles = [("none", "nil"), ("alliance", r#"{ profile = "Alliance" }"#), ("horde", r#"{ profile = "Horde" }"#)];
	for (what, cells, want) in [("road", layout(3, Cls::default(), cls(1)), [round_len(3); 3]), ("hub", layout(4, cls(8), Cls::default()), [STRAIGHT, STRAIGHT, round_len(4)])] {
		let qs: Vec<Q> = profiles.iter().flat_map(|(id, o)| [q(id, "find", o), q(&format!("{id}Many"), "many", o), q(&format!("{id}Cost"), "cost", o)]).collect();
		let got = route(&map_files(&cells, true, Opts::default()), &qs);
		for (i, (id, _)) in profiles.iter().enumerate() {
			let y = yards(&got[*id]);
			yards_near(y, drawn(&got[*id]), &format!("{what} {id}: the drawn length"), 0.5);
			yards_near(y, want[i], &format!("{what} {id}: the way walked"), 0.5);
			yards_near(yards(&got[format!("{id}Many")]), y, &format!("{what} {id}: FindMany's yards"), 0.5);
			yards_near(yards(&got[format!("{id}Cost")]), y, &format!("{what} {id}: FindCost's yards"), 0.5);
		}
		if what == "road" {
			assert!((num(&got["none"]) - yards(&got["none"])).abs() > 10.0, "road: the cost is not the yards");
		}
	}
}

fn border() -> (P, P) {
	(at(C as f64 - 12.0, Y0 as f64), at(C as f64 + 12.0, Y0 as f64))
}

/// Two tiles along x, one strip across their border; one hand-made format 2 edge each way.
fn border_files(costs: [u32; 3], yards: u32, zone: Option<&dyn Fn(usize) -> u16>) -> MapDir {
	let mut cells = Cells::new();
	for x in C - 12..=C + 12 {
		cells.insert(x * C + Y0, FixtureCell { val: 1, cls: 0 });
	}
	let e = |v: usize, w: u32| enc(v as f64, w).unwrap();
	let cluster = |lx: usize, offset: usize| -> String {
		format!("{}{}{}{}{}{}{}{}{}", e(1, 2), e(lx * C + Y0, 3), e(0, 1), e(0, 2), e(1, 1), e(offset, 1), e(0, 2), costs.iter().map(|&c| e(c as usize, 3)).collect::<String>(), e(yards as usize, 2))
	};
	let zones = zone.map(|z| move |k: usize, _q: usize| z(k));
	map_files(&cells, true, Opts { nx: 2, graph: Some(vec![Some(cluster(C - 1, 7)), Some(cluster(0, 1))]), hubs: None, zones: zones.as_ref().map(|f| f as &dyn Fn(usize, usize) -> u16) })
}

#[test]
fn format_2_the_graph_prices_an_edge_per_profile_and_adds_its_yards() {
	let (a, h, n, y) = (4u32, 84u32, 5u32, 4u32);
	let local = 23.0 * CS;
	let profiles = [("none", "nil", n), ("alliance", r#"{ profile = "Alliance" }"#, a), ("horde", r#"{ profile = "Horde" }"#, h), ("walk", "true", n)];
	let qs: Vec<Q> = profiles.iter().flat_map(|(id, o, _)| [q(id, "find", o), q(&format!("{id}Many"), "many", o), q(&format!("{id}Cost"), "cost", o)]).collect();
	let (f, t) = border();
	let got = route_with(ours(), &border_files([a, h, n], y, None), &qs, f, t, "");
	for (id, _, edge) in profiles {
		for kind in ["", "Many", "Cost"] {
			close(&got[format!("{id}{kind}")], local + edge as f64, &format!("{id}{kind}"));
		}
		yards_near(yards(&got[format!("{id}Many")]), local + y as f64, id, 1e-9);
		yards_near(yards(&got[format!("{id}Cost")]), local + y as f64, id, 1e-9);
		yards_near(yards(&got[id]), 24.0 * CS, id, 1e-6);
	}
}

/// #4954: graph edges are baked in Balanced's numbers. Fastest reads an edge whose no-profile cost is at most 1.3 times
/// its walked yards (a road at Balanced's 0.8, a gentle slope at 1.3) at its yards, times its profile's factor over
/// that cost (a hostile hub stays 20 times dearer); a dearer edge (water, steep or indoor ground) keeps its cost.
/// Balanced and Roads read every edge as baked.
#[test]
fn format_2_fastest_prices_road_and_gentle_slope_edges_at_their_yards_and_keeps_steep_ones_cost_4954() {
	let local = 23.0 * CS;
	let (f, t) = border();
	let styles = [("fastest", r#""fastest""#), ("balanced", r#""balanced""#), ("roads", r#""roads""#)];
	let profiles = [("none", "nil"), ("alliance", r#""Alliance""#), ("horde", r#""Horde""#)];
	let qs = || -> Vec<Q> {
		styles
			.iter()
			.flat_map(|(s, so)| {
				profiles.iter().flat_map(move |(p, po)| {
					[q(&format!("{s}-{p}"), "find", &format!("{{ style = {so}, profile = {po} }}")), q(&format!("{s}-{p}-many"), "many", &format!("{{ style = {so}, profile = {po} }}"))]
				})
			})
			.collect()
	};
	// A road edge: 20 yd baked at 16 (Alliance, no profile), 320 for the Horde (an Alliance hub on it).
	let road = route_with(ours(), &border_files([16, 320, 16], 20, None), &qs(), f, t, "");
	// A gentle slope: 20 yd baked at 26.
	let gentle = route_with(ours(), &border_files([26, 520, 26], 20, None), &qs(), f, t, "");
	// An edge over steep ground: 20 yd baked at 50.
	let steep = route_with(ours(), &border_files([50, 1000, 50], 20, None), &qs(), f, t, "");
	for kind in ["", "-many"] {
		for (s, _) in styles {
			let fast = s == "fastest";
			close(&road[format!("{s}-none{kind}")], local + if fast { 20.0 } else { 16.0 }, &format!("road {s} none{kind}"));
			close(&road[format!("{s}-alliance{kind}")], local + if fast { 20.0 } else { 16.0 }, &format!("road {s} alliance{kind}"));
			close(&road[format!("{s}-horde{kind}")], local + if fast { 400.0 } else { 320.0 }, &format!("road {s} horde{kind}: the hub's factor stays"));
			close(&gentle[format!("{s}-none{kind}")], local + if fast { 20.0 } else { 26.0 }, &format!("gentle {s} none{kind}"));
			close(&gentle[format!("{s}-horde{kind}")], local + if fast { 400.0 } else { 520.0 }, &format!("gentle {s} horde{kind}"));
			close(&steep[format!("{s}-none{kind}")], local + 50.0, &format!("steep {s} none{kind}"));
			close(&steep[format!("{s}-horde{kind}")], local + 1000.0, &format!("steep {s} horde{kind}"));
		}
	}
}

#[test]
fn hubs_a_horde_route_into_an_alliance_hub_reports_it_each_once_in_path_order() {
	let strip = strip_only(layout(4, cls(8), Cls::default()));
	let mid = at(X0 as f64 + S as f64 / 2.0, Y0 as f64);
	let (fr, t) = (from(), to());
	let hubs = format!(
		"{{\n\t\t{{ id = 11, side = \"Alliance\", name = \"Astranaar\", disks = {{ {{ {}, {}, 12 }}, {{ {}, {}, 12 }} }} }},\n\t\t{{ id = 12, side = \"Alliance\", name = \"Maestra's Post\", disks = {{ {{ {}, {}, 8 }} }} }},\n\t\t{{ id = 13, side = \"Horde\", name = \"Splintertree Post\", disks = {{ {{ {}, {}, 6 }} }} }},\n\t\t{{ id = 14, side = \"Alliance\", name = \"Far away\", disks = {{ {{ {}, {}, 10 }} }} }},\n\t}}",
		js(t.x),
		js(t.y),
		js(t.x - 3.0),
		js(t.y),
		js(mid.x),
		js(mid.y + 6.0),
		js(fr.x),
		js(fr.y),
		js(fr.x),
		js(fr.y + 60.0)
	);
	let got = route(
		&map_files(&strip, true, Opts { hubs: Some(hubs.clone()), ..Default::default() }),
		&[q("horde", "find", r#"{ profile = "Horde" }"#), q("alliance", "find", r#"{ profile = "Alliance" }"#), q("none", "find", "nil")],
	);
	assert_eq!(got["horde"]["hubs"], json!([{ "id": 12, "name": "Maestra's Post" }, { "id": 11, "name": "Astranaar" }]), "Horde: the Alliance hubs entered, in path order, once each");
	assert_eq!(got["alliance"]["hubs"], json!([{ "id": 13, "name": "Splintertree Post" }]), "Alliance: only the Horde hub at the start");
	assert!(empty(&got["none"]["hubs"]), "no profile: no hub is hostile");
	let without: String = hubs.lines().filter(|l| !l.contains("id = 13")).collect::<Vec<_>>().join("\n");
	let own =
		route(&map_files(&strip, true, Opts { hubs: Some(without), ..Default::default() }), &[q("alliance", "find", r#"{ profile = "Alliance" }"#), q("horde", "find", r#"{ profile = "Horde" }"#)]);
	assert!(empty(&own["alliance"]["hubs"]), "Alliance: no hub on the same route");
	assert_eq!(own["horde"]["hubs"].as_array().unwrap().len(), 2);
}

/// The cells (gx * C + gy) a drawn line passes, sampled at 997 steps a segment.
fn crossed(r: &Value) -> BTreeSet<usize> {
	let pts: Vec<(f64, f64)> = points(r).iter().map(|p| (p.0 / CS, p.1 / CS)).collect();
	let mut out = BTreeSet::new();
	for w in pts.windows(2) {
		let ((ax, ay), (bx, by)) = (w[0], w[1]);
		for s in 0..=997 {
			let s = s as f64;
			out.insert((ax + ((bx - ax) * s) / 997.0).floor() as usize * C + (ay + ((by - ay) * s) / 997.0).floor() as usize);
		}
	}
	out
}

fn fill(cells: &mut Cells, x0: usize, x1: usize, y0: usize, y1: usize, c: u8) {
	for x in x0..=x1 {
		for y in y0..=y1 {
			cells.entry(x * C + y).or_insert(FixtureCell { val: 1, cls: c });
		}
	}
}

/// A road east along row Y0 for `east` cells, then `rise` cells on by (1, dy); `inside` the bend's ground.
fn bend(east: usize, rise: usize, dy: usize, inside: u8) -> (Cells, P) {
	let mut cells = Cells::new();
	for x in X0..=X0 + east {
		cells.insert(x * C + Y0, FixtureCell { val: 1, cls: 1 });
	}
	for i in 1..=rise {
		cells.insert((X0 + east + if dy > 0 { i } else { 0 }) * C + Y0 + i, FixtureCell { val: 1, cls: 1 });
	}
	let (ex, ey) = (X0 + east + if dy > 0 { rise } else { 0 }, Y0 + rise);
	for y in Y0 + 1..=ey {
		let x1 = if dy > 0 { X0 + east + (y - Y0 - 1) } else { X0 + east - 1 };
		fill(&mut cells, X0, x1, y, y, inside);
	}
	fill(&mut cells, X0 - 3, ex + 3, Y0 - 3, ey + 3, 0);
	(cells, at(ex as f64, ey as f64))
}

fn hub_to() -> P {
	at(X0 as f64 + 20.0, Y0 as f64 + 8.0)
}

struct Rim {
	cells: Cells,
	hubs: String,
	hub: BTreeSet<usize>,
}

fn rim() -> Rim {
	let (cx, cy, r) = (X0 as f64 + 13.0, Y0 as f64 + 3.5, 2.5);
	let mut cells = Cells::new();
	let mut hub = BTreeSet::new();
	for x in X0 - 3..=X0 + 23 {
		for y in Y0 - 3..=Y0 + 11 {
			let (nx, ny) = (cx.max(x as f64).min(x as f64 + 1.0), cy.max(y as f64).min(y as f64 + 1.0));
			let inside = (nx - cx).hypot(ny - cy) < r;
			if inside {
				hub.insert(x * C + y);
			}
			cells.insert(x * C + y, FixtureCell { val: 1, cls: if inside { 8 } else { 0 } });
		}
	}
	let hubs = format!("{{ {{ id = 21, side = \"Alliance\", name = \"Rim\", disks = {{ {{ {}, {}, {} }} }} }} }}", js(cx * CS), js(cy * CS), js(r * CS));
	Rim { cells, hubs, hub }
}

#[test]
fn straightening_keeps_a_drawn_line_on_the_road_round_a_bend() {
	for (what, east, rise, dy, inside, want) in
		[("90 degree bend, gentle inside", 12, 12, 0, 2, 0.8 * (22.0 + SQRT_2) * CS), ("45 degree bend, normal inside", 10, 10, 1, 0, 0.8 * (10.0 + 10.0 * SQRT_2) * CS)]
	{
		let (cells, goal) = bend(east, rise, dy, inside);
		let got = route_with(ours(), &map_files(&cells, true, Opts::default()), &[q("none", "find", "nil"), q("horde", "find", r#"{ profile = "Horde" }"#)], from(), goal, "");
		for id in ["none", "horde"] {
			close(&got[id], want, &format!("{what} {id}: the cost-best path is the road"));
			let off: Vec<usize> = crossed(&got[id]).into_iter().filter(|g| cells[g].cls != 1).collect();
			assert!(off.is_empty(), "{what} {id}: every cell the drawn line passes is road ({off:?})");
			assert!(points(&got[id]).len() >= 3, "{what} {id}: the bend is drawn");
		}
	}
}

#[test]
fn straightening_prices_a_segment_by_the_path_after_its_anchor() {
	let (mut cells, goal) = bend(12, 12, 0, 3);
	cells.insert(X0 * C + Y0, FixtureCell { val: 1, cls: 3 });
	let got = route_with(ours(), &map_files(&cells, true, Opts::default()), &[q("none", "find", "nil"), q("horde", "find", r#"{ profile = "Horde" }"#)], from(), goal, "");
	for id in ["none", "horde"] {
		let off: Vec<usize> = crossed(&got[id]).into_iter().filter(|g| *g != X0 * C + Y0 && cells[g].cls != 1).collect();
		assert!(off.is_empty(), "{id}: past the start, every cell the drawn line passes is road");
		assert!(points(&got[id]).len() >= 3);
	}
}

#[test]
fn straightening_never_cuts_into_a_hostile_hub_the_path_went_round() {
	let r = rim();
	let got = route_with(
		ours(),
		&map_files(&r.cells, true, Opts { hubs: Some(r.hubs.clone()), ..Default::default() }),
		&[q("horde", "find", r#"{ profile = "Horde" }"#), q("alliance", "find", r#"{ profile = "Alliance" }"#), q("none", "find", "nil")],
		from(),
		hub_to(),
		"",
	);
	let octile = (12.0 + 8.0 * SQRT_2) * CS;
	close(&got["horde"], octile, "Horde: round the rim at no extra length");
	assert!(crossed(&got["horde"]).iter().all(|g| !r.hub.contains(g)), "Horde: no drawn segment crosses a hub cell");
	assert!(empty(&got["horde"]["hubs"]));
	for id in ["alliance", "none"] {
		close(&got[id], octile, id);
		assert_eq!(points(&got[id]).len(), 2, "{id}: the corner is straightened");
		assert!(crossed(&got[id]).iter().any(|g| r.hub.contains(g)));
		assert!(empty(&got[id]["hubs"]));
	}
}

fn tail_route(cells: &Cells, zones: Option<&dyn Fn(usize, usize) -> u16>, tail: &str) -> Value {
	route_with(ours(), &map_files(cells, true, Opts { zones, ..Default::default() }), &[], from(), to(), tail)
}

#[test]
fn reusemany_reuses_a_batch_only_for_the_profile_it_was_priced_for() {
	let tail = format!(
		r#"
local job = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end, {{ profile = "Horde" }})
while #frames > 0 do table.remove(frames, 1)() end
local here = {{ map = {MAP}, x = A.x + 1, y = A.y, z = A.z }}
out.reuse = {{ horde = Path.ReuseMany(job, here, "Horde"), alliance = Path.ReuseMany(job, here, "Alliance"), none = Path.ReuseMany(job, here), neutral = Path.ReuseMany(job, here, "Neutral") }}
local nojob = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end)
while #frames > 0 do table.remove(frames, 1)() end
out.reuseNone = {{ none = Path.ReuseMany(nojob, here), neutral = Path.ReuseMany(nojob, here, "Neutral"), horde = Path.ReuseMany(nojob, here, "Horde") }}"#
	);
	let got = tail_route(&layout(4, Cls::default(), Cls::default()), None, &tail);
	assert_eq!(got["reuse"], json!({ "horde": true, "alliance": false, "none": false, "neutral": false }));
	assert_eq!(got["reuseNone"], json!({ "none": true, "neutral": true, "horde": false }));
}

#[test]
fn styles_roads_takes_a_road_1_45_times_the_straight_way_not_2_12_unknown_is_balanced() {
	let styles = [("fastest", r#""fastest""#), ("balanced", r#""balanced""#), ("roads", r#""roads""#), ("none", "nil"), ("odd", r#""Sideways""#)];
	let qs = || {
		let mut v: Vec<Q> = styles.iter().map(|(id, s)| q(id, "find", &format!(r#"{{ profile = "Horde", style = {s} }}"#))).collect();
		v.push(q("roadsMany", "many", r#"{ style = "roads" }"#));
		v
	};
	assert!(round_len(6) > 1.44 * STRAIGHT && round_len(6) < 1.46 * STRAIGHT);
	let near = route(&map_files(&layout(6, Cls::default(), cls(1)), true, Opts::default()), &qs());
	assert!(round(&near["roads"]), "Roads: the road");
	close(&near["roads"], round_at(6, 0.5), "Roads prices the road at 0.5");
	close(&near["roadsMany"], round_at(6, 0.5), "FindMany prices it the same");
	for id in ["fastest", "balanced", "none", "odd"] {
		assert!(straight(&near[id]), "{id}: straight across");
	}
	assert_eq!(near["none"], near["balanced"]);
	assert_eq!(near["odd"], near["balanced"]);
	let far = route(&map_files(&layout(14, Cls::default(), cls(1)), true, Opts::default()), &qs());
	assert!(straight(&far["roads"]), "Roads: not a road 2.12 times as long");
}

#[test]
fn styles_fastest_crosses_a_steep_strip_that_balanced_and_roads_go_round() {
	let got = route(&map_files(&layout(4, cls(3), Cls::default()), true, Opts::default()), &["fastest", "balanced", "roads"].map(|s| q(s, "find", &format!(r#"{{ style = "{s}" }}"#))));
	assert!(straight(&got["fastest"]));
	close(&got["fastest"], (23.0 * 1.2 + 1.0) * CS, "Fastest prices steep ground at 1.2");
	assert!(round(&got["balanced"]));
	close(&got["balanced"], round_len(4), "round the plain U");
	assert!(round(&got["roads"]));
}

#[test]
fn styles_a_horde_player_goes_round_an_alliance_hub_in_every_style() {
	let got =
		route(&map_files(&layout(4, cls(8), Cls::default()), true, Opts::default()), &["fastest", "balanced", "roads"].map(|s| q(s, "find", &format!(r#"{{ profile = "Horde", style = "{s}" }}"#))));
	for s in ["fastest", "balanced", "roads"] {
		assert!(round(&got[s]), "{s}: round the hostile hub");
	}
}

#[test]
fn styles_a_map_without_classes_routes_the_same_in_every_style() {
	let got = route(&map_files(&layout(3, Cls::default(), cls(1)), false, Opts::default()), &["fastest", "balanced", "roads"].map(|s| q(s, "find", &format!(r#"{{ style = "{s}" }}"#))));
	assert_eq!(got["fastest"], got["balanced"]);
	assert_eq!(got["roads"], got["balanced"]);
}

#[test]
fn reusemany_reuses_a_batch_only_for_the_style_it_was_priced_for() {
	let tail = format!(
		r#"
local job = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end, {{ profile = "Horde", style = "roads" }})
while #frames > 0 do table.remove(frames, 1)() end
local here = {{ map = {MAP}, x = A.x + 1, y = A.y, z = A.z }}
out.reuse = {{ roads = Path.ReuseMany(job, here, "Horde", "roads"), balanced = Path.ReuseMany(job, here, "Horde", "balanced"), none = Path.ReuseMany(job, here, "Horde") }}
local plain = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end, {{ profile = "Horde" }})
while #frames > 0 do table.remove(frames, 1)() end
out.reusePlain = {{ none = Path.ReuseMany(plain, here, "Horde"), balanced = Path.ReuseMany(plain, here, "Horde", "balanced"), fastest = Path.ReuseMany(plain, here, "Horde", "fastest") }}"#
	);
	let got = tail_route(&layout(4, Cls::default(), Cls::default()), None, &tail);
	assert_eq!(got["reuse"], json!({ "roads": true, "balanced": false, "none": false }));
	assert_eq!(got["reusePlain"], json!({ "none": true, "balanced": true, "fastest": false }));
}

const WPL: u16 = 1422;
const SILVERPINE: u16 = 1421;
fn zones_by_row(_k: usize, q: usize) -> u16 {
	if q % 16 >= 8 {
		WPL
	} else {
		SILVERPINE
	}
}
fn danger(t: &str) -> String {
	format!("{{ danger = {t} }}")
}

#[test]
fn danger_a_step_into_a_dangerous_zone_costs_its_multiplier() {
	assert!(round_len(4) < 3.0 * STRAIGHT);
	let map = map_files(&layout(4, Cls::default(), Cls::default()), true, Opts { zones: Some(&zones_by_row), ..Default::default() });
	let w3 = format!("{{ [{WPL}] = 3 }}");
	let s3 = format!("{{ [{SILVERPINE}] = 3 }}");
	let got = route(
		&map,
		&[
			q("none", "find", "nil"),
			q("wpl", "find", &danger(&w3)),
			q("silver", "find", &danger(&s3)),
			q("wplCost", "cost", &danger(&w3)),
			q("wplMany", "many", &danger(&w3)),
			q("silverCost", "cost", &danger(&s3)),
			q("wplHorde", "find", &format!(r#"{{ profile = "Horde", style = "roads", danger = {w3} }}"#)),
			q("noneAgain", "find", "nil"),
		],
	);
	assert!(straight(&got["none"]));
	close(&got["none"], STRAIGHT, "no danger");
	let round_wpl = (S as f64 + 2.0 * 4.0 - 5.0 + 2.0 * SQRT_2 + 3.0) * CS;
	for id in ["wpl", "wplHorde"] {
		assert!(round(&got[id]), "{id}: round the dangerous strip");
		close(&got[id], round_wpl, id);
	}
	close(&got["wplCost"], round_wpl, "FindCost");
	close(&got["wplMany"], round_wpl, "FindMany");
	assert!(straight(&got["silver"]));
	close(&got["silver"], STRAIGHT, "the strip is not dangerous");
	close(&got["silverCost"], STRAIGHT, "FindCost: the strip");
	assert_eq!(got["noneAgain"], got["none"], "no danger after danger: today's route again");
}

#[test]
fn danger_no_zone_is_closed_the_only_way_through_still_routes_at_ten_times_the_cost() {
	let w10 = danger(&format!("{{ [{WPL}] = 10 }}"));
	let got = route(
		&map_files(&strip_only(layout(4, Cls::default(), Cls::default())), true, Opts { zones: Some(&zones_by_row), ..Default::default() }),
		&[q("far", "find", &w10), q("farMany", "many", &w10), q("farCost", "cost", &w10)],
	);
	for id in ["far", "farMany", "farCost"] {
		close(&got[id], 10.0 * STRAIGHT, id);
	}
	assert!(straight(&got["far"]));
}

#[test]
fn danger_a_graph_edge_costs_its_baked_cost_times_the_larger_of_its_ends_multipliers() {
	let (a, h, n, y) = (4, 84, 5, 4);
	let zone = |k: usize| if k == 0 { SILVERPINE } else { WPL };
	let map = border_files([a, h, n], y, Some(&zone));
	let tables = [
		("wpl3", format!("{{ [{WPL}] = 3 }}"), 11 + 3 * 12, 3),
		("silver2", format!("{{ [{SILVERPINE}] = 2 }}"), 2 * 11 + 12, 2),
		("both", format!("{{ [{SILVERPINE}] = 2, [{WPL}] = 3 }}"), 2 * 11 + 3 * 12, 3),
	];
	let qs: Vec<Q> = tables.iter().flat_map(|(id, t, _, _)| [q(id, "find", &danger(t)), q(&format!("{id}Many"), "many", &danger(t)), q(&format!("{id}Cost"), "cost", &danger(t))]).collect();
	let (f, t) = border();
	let got = route_with(ours(), &map, &qs, f, t, "");
	for (id, _, cells, edge) in &tables {
		for kind in ["", "Many", "Cost"] {
			close(&got[format!("{id}{kind}")], *cells as f64 * CS + (*edge * n) as f64, &format!("{id}{kind}"));
		}
	}
}

#[test]
fn danger_straightening_never_cuts_into_a_dangerous_zone_the_path_went_round() {
	let mut cells = Cells::new();
	fill(&mut cells, X0 - 3, X0 + 23, Y0 - 3, Y0 + 11, 0);
	let zones = |_k: usize, q: usize| if q == 4 * 16 + 8 { WPL } else { SILVERPINE };
	let goal = at(X0 as f64 + 20.0, Y0 as f64 + 8.0);
	let got = route_with(
		ours(),
		&map_files(&cells, true, Opts { zones: Some(&zones), ..Default::default() }),
		&[q("none", "find", "nil"), q("wpl", "find", &danger(&format!("{{ [{WPL}] = 3 }}")))],
		from(),
		goal,
		"",
	);
	let octile = (12.0 + 8.0 * SQRT_2) * CS;
	let in_chunk = |g: &usize| (32..=39).contains(&(g / C)) && (64..=71).contains(&(g % C));
	close(&got["none"], octile, "no danger");
	assert_eq!(points(&got["none"]).len(), 2);
	assert!(crossed(&got["none"]).iter().any(in_chunk), "the straight line crosses the chunk");
	close(&got["wpl"], octile, "danger: round the chunk at no extra length");
	assert!(!crossed(&got["wpl"]).iter().any(in_chunk), "danger: no drawn segment crosses the dangerous chunk");
}

#[test]
fn danger_without_it_and_on_a_map_without_the_zone_field_results_are_todays_routers() {
	let Some((_tmp, today)) = router_at("c84f3b89", &["Routing/Costs.lua", "Routing/PathGrid.lua", "Routing/Path.lua", "Routing/PathJobs.lua", "API.lua"]) else {
		eprintln!("skipped: no git history with c84f3b89");
		return;
	};
	let base = [("none", "nil"), ("horde", r#"{ profile = "Horde" }"#), ("roads", r#"{ profile = "Alliance", style = "roads" }"#), ("walk", "true")];
	let kinds = ["find", "cost", "many"];
	let theirs: Vec<Q> = base.iter().flat_map(|(id, o)| kinds.iter().map(move |k| q(&format!("{id}-{k}"), k, o))).collect();
	let with_danger = |o: &str, d: &str| -> String {
		match o {
			"nil" => format!("{{ danger = {d} }}"),
			"true" => format!("{{ waterWalking = true, danger = {d} }}"),
			o => format!("{}, danger = {d} }}", o.strip_suffix(" }").unwrap()),
		}
	};
	let zone = |k: usize| if k == 0 { SILVERPINE } else { WPL };
	let wpl10 = format!("{{ [{WPL}] = 10 }}");
	let cases = [
		("zoned strip and U", map_files(&layout(4, Cls::default(), cls(1)), true, Opts { zones: Some(&zones_by_row), ..Default::default() }), (from(), to())),
		("zoned border graph", border_files([4, 84, 5], 4, Some(&zone)), border()),
		("no zone field", map_files(&layout(4, cls(8), Cls::default()), true, Opts::default()), (from(), to())),
	];
	for (what, map, (f, t)) in &cases {
		let want = route_with(today.clone(), map, &theirs, *f, *t, "");
		let mut tables: Vec<Option<&str>> = vec![None, Some("{}"), Some("{ [9999] = 3 }")];
		if *what == "no zone field" {
			tables.push(Some(&wpl10));
		}
		for d in tables {
			let ours_q: Vec<Q> = base.iter().flat_map(|(id, o)| kinds.iter().map(move |k| q(&format!("{id}-{k}"), k, &d.map_or(o.to_string(), |d| with_danger(o, d))))).collect();
			assert_eq!(route_with(ours(), map, &ours_q, *f, *t, ""), want, "{what}, danger {d:?}: today's results");
		}
	}
}

#[test]
fn reusemany_reuses_a_batch_only_for_the_danger_table_it_was_priced_for() {
	let tail = format!(
		r#"
local job = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end, {{ profile = "Horde", danger = {{ [{WPL}] = 3 }} }})
while #frames > 0 do table.remove(frames, 1)() end
local here = {{ map = {MAP}, x = A.x + 1, y = A.y, z = A.z }}
out.reuse = {{ same = Path.ReuseMany(job, here, "Horde", nil, {{ [{WPL}] = 3 }}), other = Path.ReuseMany(job, here, "Horde", nil, {{ [{WPL}] = 10 }}),
	more = Path.ReuseMany(job, here, "Horde", nil, {{ [{WPL}] = 3, [{SILVERPINE}] = 3 }}), none = Path.ReuseMany(job, here, "Horde") }}
local plain = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end, {{ profile = "Horde" }})
while #frames > 0 do table.remove(frames, 1)() end
out.reusePlain = {{ none = Path.ReuseMany(plain, here, "Horde"), empty = Path.ReuseMany(plain, here, "Horde", nil, {{}}), wpl = Path.ReuseMany(plain, here, "Horde", nil, {{ [{WPL}] = 3 }}) }}"#
	);
	let got = tail_route(&layout(4, Cls::default(), Cls::default()), Some(&zones_by_row), &tail);
	assert_eq!(got["reuse"], json!({ "same": true, "other": false, "more": false, "none": false }));
	assert_eq!(got["reusePlain"], json!({ "none": true, "empty": true, "wpl": false }));
}

#[test]
fn reusemany_on_a_map_without_the_zone_field_reuses_a_batch_across_danger_tables() {
	let tail = format!(
		r#"
local job = Path.FindMany({MAP}, {{ map = {MAP}, x = A.x, y = A.y, z = A.z }}, {{ B }}, function() end, {{ profile = "Horde", danger = {{ [{WPL}] = 3 }} }})
while #frames > 0 do table.remove(frames, 1)() end
local here = {{ map = {MAP}, x = A.x + 1, y = A.y, z = A.z }}
out.reuse = {{ other = Path.ReuseMany(job, here, "Horde", nil, {{ [{WPL}] = 10 }}), none = Path.ReuseMany(job, here, "Horde"), alliance = Path.ReuseMany(job, here, "Alliance", nil, {{ [{WPL}] = 3 }}) }}"#
	);
	let got = tail_route(&layout(4, Cls::default(), Cls::default()), None, &tail);
	assert_eq!(got["reuse"], json!({ "other": true, "none": true, "alliance": false }));
}

#[test]
fn path_zoneat_reads_the_uimapid_of_a_points_chunk() {
	let l = |x: f64, y: f64| lua(at(x, y));
	let tail = format!(
		r#"
local function z(m, p) return Path.ZoneAt(m, p.x, p.y) or "nil" end
out.zones = {{ strip = z({MAP}, {}), u = z({MAP}, {}), corner = z({MAP}, {}), last = z({MAP}, {}), outside = z({MAP}, {{ x = -10, y = 5 }}), nomap = z(99, {}) }}"#,
		l(X0 as f64, Y0 as f64),
		l(X0 as f64, Y0 as f64 - 4.0),
		l(127.0, 0.0),
		l(127.0, 127.0),
		l(X0 as f64, Y0 as f64)
	);
	let zones = |k: usize, q: usize| if q == 0 { 0 } else { zones_by_row(k, q) };
	let cells = layout(4, Cls::default(), Cls::default());
	let got = tail_route(&cells, Some(&zones), &tail);
	assert_eq!(got["zones"], json!({ "strip": WPL, "u": SILVERPINE, "corner": SILVERPINE, "last": WPL, "outside": "nil", "nomap": "nil" }));
	assert_eq!(tail_route(&cells, None, &tail)["zones"]["strip"], "nil", "a map without the zone field");
	let p = at(3.0, 3.0);
	let zero = tail_route(&cells, Some(&zones), &format!("out.zero = Path.ZoneAt({MAP}, {}, {}) or \"nil\"", js(p.x), js(p.y)));
	assert_eq!(zero["zero"], "nil");
}

#[test]
fn path_surfacesat_reads_a_cells_surfaces_never_decodes_one_prefetch_job_one_cluster_kept_until_releasesurfaces() {
	let mut cells = Cells::new();
	for k in 0..2 {
		cells.insert(k * C * C + 10 * C + 10, FixtureCell { val: 1, cls: 0 });
		cells.insert(k * C * C + 10 * C + 11, FixtureCell { val: 2, cls: 0 });
		cells.insert(k * C * C + 10 * C + 12, FixtureCell { val: 1, cls: 4 });
		cells.insert(k * C * C + 10 * C + 13, FixtureCell { val: 1, cls: 5 + 8 });
	}
	let map = map_files(&cells, true, Opts { nx: 2, ..Default::default() });
	let cs = js(CS);
	let tail = format!(
		r#"
local t = {{ 99, 99, [-1] = 99 }}
local function read(gx, gy)
	local n = Path.SurfacesAt({MAP}, (gx + 0.5) * {cs}, (gy + 0.5) * {cs}, t)
	return {{ n = n or "nil", z = n and n > 0 and t[1] or "-", marks = n and n > 0 and t[-1] or "-" }}
end
local function pump(budget)
	local was, clock, now, n = Path.budget, Path.clock, 0, 0
	Path.budget = budget or was
	Path.clock = function() now = now + 0.01 return now end
	while #frames > 0 do n = n + 1 table.remove(frames, 1)() end
	Path.budget, Path.clock = was, clock
	return n
end
local d0 = Path.decodes or 0
out.cold = read(10, 10)
out.sync = (Path.decodes or 0) - d0
local x, y = 10.5 * {cs}, 10.5 * {cs}
local job = Path.Prefetch({MAP}, x, y)
out.oneJob = job ~= nil and job.prefetch == true and Path.Prefetch({MAP}, x, y) == job and read(10, 10).n == "nil"
out.frames = pump(0)
out.decoded = Path.decodes - d0
out.ground = read(10, 10)
out.water = read(10, 11)
out.indoor = read(10, 12)
out.city = read(10, 13)
out.none = read(10, 20)
out.kept = t[2]
out.done = Path.Prefetch({MAP}, x, y) == nil
out.outside = {{ n = Path.SurfacesAt({MAP}, -50, 5, t), nomap = Path.SurfacesAt(99, 5, 5, t) }}
read({C} + 10, 10)
pump()
out.next = read({C} + 10, 10).n
out.left = read(10, 10).n
pump()
Path.Find({MAP}, A, B, function() end)
pump()
out.idle = {{ read(10, 10).n, read({C} + 10, 10).n }}
pump()
out.decodes = Path.decodes - d0
read(10, 10)
Path.ReleaseSurfaces()
out.released = read(10, 10).n"#
	);
	let got = route_with(ours(), &map, &[], from(), to(), &tail);
	assert_eq!(got["cold"], json!({ "n": "nil", "z": "-", "marks": "-" }), "not decoded: nil");
	assert_eq!(got["sync"], 0, "the read itself decodes nothing");
	assert_eq!(got["oneJob"], true);
	assert!(got["frames"].as_i64().unwrap() > 1, "the job decodes in slices under the frame budget");
	assert_eq!(got["decoded"], 1);
	assert_eq!(got["ground"]["n"], 1);
	assert_eq!(got["ground"]["marks"], 0);
	assert!(got["ground"]["z"].is_number());
	assert_eq!(got["water"]["marks"], 1);
	assert_eq!(got["indoor"]["marks"], 2);
	assert_eq!(got["city"]["marks"], 2, "an indoor city (class 5, here inside a hub) is indoor");
	assert_eq!(got["none"]["n"], 0);
	assert_eq!(got["outside"], json!({ "n": 0, "nomap": 0 }));
	assert_eq!(got["kept"], 99, "entries past n are left as they were");
	assert_eq!(got["done"], true);
	assert_eq!(got["next"], 1);
	assert_eq!(got["left"], "nil", "reading the next cluster dropped the one before");
	assert_eq!(got["idle"], json!([1, "nil"]), "Idle keeps the reader's cluster and drops the rest");
	assert_eq!(got["decodes"], 4, "cluster 0, 1, 0 again, 1 again");
	assert_eq!(got["released"], "nil");
}

/// Two clusters, cell (10, 10) walkable in each, for the reader's slot.
fn reader_route(tail: &str) -> Value {
	let cells: Cells = [(10 * C + 10, FixtureCell { val: 1, cls: 0 }), (C * C + 10 * C + 10, FixtureCell { val: 1, cls: 0 })].into_iter().collect();
	let cs = js(CS);
	let full = format!(
		r#"
local t = {{}}
local function read(gx) return Path.SurfacesAt({MAP}, (gx + 0.5) * {cs}, 10.5 * {cs}, t) or "nil" end
local function pump(budget, once)
	local was, clock, now = Path.budget, Path.clock, 0
	Path.budget = budget or was
	Path.clock = function() now = now + 0.01 return now end
	while #frames > 0 do
		table.remove(frames, 1)()
		if once then break end
	end
	Path.budget, Path.clock = was, clock
end
{tail}"#
	);
	route_with(ours(), &map_files(&cells, true, Opts { nx: 2, ..Default::default() }), &[], from(), to(), &full)
}

#[test]
fn path_releasesurfaces_cancels_a_prefetch_queued_or_mid_decode() {
	let got = reader_route(&format!(
		r#"
local d0 = Path.decodes or 0
read(10)
Path.ReleaseSurfaces()
pump()
out.queued = {{ decodes = (Path.decodes or 0) - d0, loaded = Path.IsLoaded({MAP}) }}
read(10)
pump(0, true)
out.started = (Path.decodes or 0) - d0
Path.ReleaseSurfaces()
pump()
out.running = Path.IsLoaded({MAP})"#
	));
	assert_eq!(got["queued"], json!({ "decodes": 0, "loaded": false }), "a queued Prefetch never runs");
	assert_eq!(got["started"], 1, "the second one had begun decoding");
	assert_eq!(got["running"], false, "and its decode never lands");
}

/// Adds maps format 3's area field to a written map's metadata: per cluster k the node row ids `nodes(k)`
/// (C * C), and the names by id.
fn with_areas(map: &MapDir, nx: usize, nodes: &dyn Fn(usize) -> Vec<u32>, names: &[(u32, &str)]) {
	let meta = &map.files[0];
	let text = std::fs::read_to_string(meta).unwrap();
	let rows: Vec<String> = (0..nx)
		.filter_map(|k| {
			let v = nodes(k);
			v.iter().any(|&a| a != 0).then(|| format!("\t\t[{}] = \"{}\",", k + 1, encode_areas(&v).unwrap()))
		})
		.collect();
	let names: Vec<String> = names.iter().map(|(id, n)| format!("\t\t[{id}] = \"{n}\",")).collect();
	let edited = text.replacen("\tcounts = {", &format!("\tarea = {{\n{}\n\t}},\n\tareaNames = {{\n{}\n\t}},\n\tcounts = {{", rows.join("\n"), names.join("\n")), 1);
	assert_ne!(edited, text, "the metadata has a counts table");
	std::fs::write(meta, edited).unwrap();
}

#[test]
fn path_surfacesat_s_areas_maps_format_3_each_surface_s_wmoareatable_row_path_areaname_its_subzone_a_map_without_the_field_gives_0() {
	let cells: Cells = [10 * C + 10, 10 * C + 11, 10 * C + 12].into_iter().map(|g| (g, FixtureCell { val: 1, cls: 0 })).collect();
	let nodes = |_k: usize| {
		let mut v = vec![0u32; C * C];
		v[10 * C + 10] = 141153; // Canals
		v[10 * C + 11] = 141120; // Trade Quarter
		v
	};
	let cs = js(CS);
	let tail = format!(
		r#"
local t, a = {{}}, {{ 7, 7, 7 }}
local function read(gx, gy)
	Path.SurfacesAt({MAP}, (gx + 0.5) * {cs}, (gy + 0.5) * {cs}, t, a)
	while #frames > 0 do table.remove(frames, 1)() end
	local n = Path.SurfacesAt({MAP}, (gx + 0.5) * {cs}, (gy + 0.5) * {cs}, t, a)
	return {{ n = n, area = a[1], name = Path.AreaName({MAP}, a[1]) or "nil" }}
end
out.format = Path.AreaFormat({MAP}) or "nil"
out.canals, out.trade, out.none = read(10, 10), read(10, 11), read(10, 12)
out.noname = Path.AreaName({MAP}, 0) or "nil""#
	);
	let map = map_files(&cells, true, Opts::default());
	with_areas(&map, 1, &nodes, &[(141153, "Canals"), (141120, "Trade Quarter")]);
	let got = route_with(ours(), &map, &[], from(), to(), &tail);
	assert_eq!(got["format"], 3);
	assert_eq!(got["canals"], json!({ "n": 1, "area": 141153, "name": "Canals" }));
	assert_eq!(got["trade"], json!({ "n": 1, "area": 141120, "name": "Trade Quarter" }));
	assert_eq!(got["none"], json!({ "n": 1, "area": 0, "name": "nil" }));
	assert_eq!(got["noname"], "nil");
	let old = route_with(ours(), &map_files(&cells, true, Opts::default()), &[], from(), to(), &tail);
	assert_eq!(old["format"], "nil", "format 2: no areas");
	assert_eq!(old["canals"], json!({ "n": 1, "area": 0, "name": "nil" }));
}

/// A cluster's area string read deep in: every node its own row id (no runs to skip), but one long run in the middle.
fn deep_area(node: usize) -> u32 {
	if (6000..6600).contains(&node) {
		141153
	} else {
		100 + (node % 37) as u32 * 3 + (node / 1000) as u32
	}
}

// #1682: Walk.lua reads the surfaces with their areas every quarter second while the player walks; in a city cluster
// the floor nodes lie tens of thousands of nodes into the area string, and each read scanned it from its start (up to
// 40 ms a read in the Undercity). From the last checkpoint before the node (at most a checkpoint's 256 nodes to scan),
// a read deep in stays within a small multiple of one at the very start, and gives the same row ids. Measured here
// (lua5.1, 200 reads 16,383 nodes in): 500 ms scanned from the start, 8 ms from a checkpoint, 0.2-0.3 ms at node 0.
#[test]
fn path_surfacesat_s_areas_deep_in_a_cluster_read_from_a_checkpoint_not_the_string_s_start_and_read_the_same_rows() {
	let spots: Vec<(usize, usize)> = (0..C).step_by(9).flat_map(|gx| [(gx, 3), (gx, 64), (gx, C - 1)]).chain([(0, 0), (C - 1, C - 1), (47, 0), (47, 1), (46, C - 1)]).collect();
	let cells: Cells = spots.iter().map(|&(gx, gy)| (gx * C + gy, FixtureCell { val: 1, cls: 0 })).collect();
	let nodes = |_k: usize| (0..C * C).map(deep_area).collect::<Vec<u32>>();
	let cs = js(CS);
	let list = spots.iter().map(|(gx, gy)| format!("{{ {gx}, {gy} }}")).collect::<Vec<_>>().join(", ");
	let tail = format!(
		r#"
local t, a = {{}}, {{}}
local function read(gx, gy) return Path.SurfacesAt({MAP}, (gx + 0.5) * {cs}, (gy + 0.5) * {cs}, t, a) end
read(0, 0)
while #frames > 0 do table.remove(frames, 1)() end
out.rows = {{}}
for i, s in ipairs({{ {list} }}) do
	local n = read(s[1], s[2])
	out.rows[i] = n == 1 and a[1] or ("n=" .. tostring(n))
end
local function cost(gx, gy)
	local best = math.huge
	for _ = 1, 5 do
		local t0 = os.clock()
		for _ = 1, 200 do read(gx, gy) end
		best = math.min(best, os.clock() - t0)
	end
	return best
end
out.near, out.deep = cost(0, 0), cost({last}, {last})"#,
		last = C - 1
	);
	let map = map_files(&cells, true, Opts::default());
	with_areas(&map, 1, &nodes, &[(141153, "Canals")]);
	let got = route_with(ours(), &map, &[], from(), to(), &tail);
	let want: Vec<Value> = spots.iter().map(|&(gx, gy)| json!(deep_area(gx * C + gy))).collect();
	assert_eq!(got["rows"], json!(want), "every spot's row id, as the string says");
	let (near, deep) = (got["near"].as_f64().unwrap(), got["deep"].as_f64().unwrap());
	forge_addontest::assert_timing!(deep < near * 200.0, "a read {} nodes in costs {:.3} ms against {:.3} ms at the start (200 reads)", C * C - 1, deep * 1000.0, near * 1000.0);
}

#[test]
fn path_surfacesat_at_a_cluster_edge_keeps_a_and_b_goes_once_the_router_has_rested() {
	let got = reader_route(&format!(
		"\nread(10)\npump()\nout.a = read(10)\nout.b = read({C} + 10)\nout.back = read(10)\npump()\nstub.advance(Path.restSeconds + 1)\nout.kept = read(10)\nout.bAfter = read({C} + 10)"
	));
	assert_eq!(got, json!({ "a": 1, "b": "nil", "back": 1, "kept": 1, "bAfter": "nil" }));
}

#[test]
fn path_surfacesat_off_the_data_drops_the_cluster_read_before() {
	let got = reader_route(&format!(
		r#"
local function held(f)
	read(10)
	pump()
	local was = read(10)
	local n = f()
	return {{ was, n, Path.IsLoaded({MAP}) }}
end
out.nomap = held(function() return Path.SurfacesAt(99, 5, 5, t) end)
out.outside = held(function() return Path.SurfacesAt({MAP}, -50, 5, t) end)"#
	));
	assert_eq!(got["nomap"], json!([1, 0, false]), "a map without data");
	assert_eq!(got["outside"], json!([1, 0, false]), "a point outside the map's data");
}

// Lifts: two strips of ground with no walkable cell between them (a mesa top and the plain below, as the grid has
// them: nothing joins them), and the pack's lift chokepoints (PolestarNavChokepoints[map]) naming a bottom landing
// at the near strip's end and its top at the far strip's start.
const LIFT_GAP: usize = 8;
fn lift_files(with_lift: bool, ride: Option<f64>) -> MapDir {
	let cells: Cells = (X0..=X1).filter(|&x| x <= X0 + LIFT_GAP || x >= X1 - LIFT_GAP).map(|x| (x * C + Y0, FixtureCell { val: 1, cls: 0 })).collect();
	let mut map = map_files(&cells, true, Opts::default());
	if with_lift {
		let bottom = at((X0 + LIFT_GAP) as f64, Y0 as f64);
		let top = at((X1 - LIFT_GAP) as f64, Y0 as f64);
		let choke = map.dir.path().join("Chokepoints.lua");
		std::fs::write(
			&choke,
			format!(
				"PolestarNavChokepoints = {{ [{MAP}] = {{\n\t{{ wx = {}, wy = {}, z = 0, r = 6, kind = \"lift\", liftEnd = \"bottom\"{ride}, pair = 2 }},\n\t{{ wx = {}, wy = {}, z = 0, r = 6, kind = \"lift\", liftEnd = \"top\"{ride}, pair = 1 }},\n\t{{ wx = {}, wy = {}, z = 0, r = 10, kind = \"gate\" }},\n}} }}\n",
				js(bottom.x),
				js(bottom.y),
				js(top.x),
				js(top.y),
				js(top.x),
				js(top.y + 3.0 * CS),
				ride = ride.map(|s| format!(", ride = {}", js(s))).unwrap_or_default()
			),
		)
		.unwrap();
		map.files.push(choke);
	}
	map
}

#[test]
fn lifts_a_lift_chokepoint_joins_ground_the_grid_leaves_apart_find_rides_it_findcost_and_findmany_price_the_ride_without_it_no_way() {
	let queries = || [q("find", "find", "nil"), q("cost", "cost", "nil"), q("many", "many", "nil"), q("back", "many", "nil")];
	let none = route(&lift_files(false, None), &queries()[..3]);
	for id in ["find", "cost"] {
		assert_eq!(none[id]["cost"], "unreachable", "{id}: no lift, no way");
	}
	assert!(none["many"].get("cost").is_none_or(Value::is_null), "FindMany: no cost");
	let r = route_with(
		ours(),
		&lift_files(true, None),
		&queries(),
		from(),
		to(),
		&format!("Path.FindMany({MAP}, B, {{ A }}, function(costs, reason, job) out.back = {{ cost = str(costs[1] or reason) }} end)\nwhile #frames > 0 do table.remove(frames, 1)() end"),
	);
	let want = 2.0 * LIFT_GAP as f64 * CS + 175.0; // the two walks at run speed, and the ride (25 s at 7 yd/s)
	for id in ["find", "cost", "many", "back"] {
		close(&r[id], want, id);
	}
	let xs: Vec<f64> = points(&r["find"]).iter().map(|p| p.0).collect();
	let landing = |x: usize| xs.iter().any(|v| (v - (x as f64 + 0.5) * CS).abs() < 1e-6);
	assert!(landing(X0 + LIFT_GAP) && landing(X1 - LIFT_GAP), "both landings on the drawn line: {:?}", xs.iter().map(|v| v / CS - 0.5).collect::<Vec<_>>());
	yards_near(yards(&r["find"]), S as f64 * CS, "the drawn line, the shaft included", 0.5);
	yards_near(yards(&r["many"]), S as f64 * CS, "FindMany's yards: the walks and the yards between the landings", 0.5);
}

// A lift landing with its `ride` (the pack's: the ride and the average wait for the car, from the client's lift
// animation) is priced at those seconds at run speed, not the 25 s of a landing without one: the Undercity's 7.6 s.
#[test]
fn lifts_a_ride_is_priced_at_its_landings_seconds() {
	let r = route(&lift_files(true, Some(7.6)), &[q("find", "find", "nil"), q("cost", "cost", "nil")]);
	let want = 2.0 * LIFT_GAP as f64 * CS + 7.6 * 7.0; // the two walks at run speed, and the ride (7.6 s at 7 yd/s)
	for id in ["find", "cost"] {
		close(&r[id], want, id);
	}
}

// Arcs (maps format 5, Leffe's jumps and drops): the two strips of the lift test with no lift, and one arc from the
// near strip's end to the far strip's start in the cluster's arc field (its columns: n | from gaps | to-nodes against
// the from node | yards * 4): a one-way move the grid's steps lack.
const ARC_YD: f64 = 12.0;
fn arc_files() -> MapDir {
	let mut map = lift_files(false, None);
	let (a, b) = ((X0 + LIFT_GAP) * C + Y0, (X1 - LIFT_GAP) * C + Y0);
	let mut field = String::new();
	for v in [1, a as u64, zigzag(b as i64 - a as i64), (ARC_YD * 4.0) as u64] {
		b32(v, &mut field);
	}
	let file = map.dir.path().join("Arcs.lua");
	std::fs::write(&file, format!("PolestarPathData[{MAP}].arc = {{ [1] = \"{field}\" }}\n")).unwrap();
	map.files.push(file);
	map
}

#[test]
fn arcs_a_jump_joins_ground_the_grid_leaves_apart_one_way_find_findcost_and_findmany_take_it_forwards_never_back() {
	let queries = || [q("find", "find", "nil"), q("cost", "cost", "nil"), q("many", "many", "nil")];
	let fwd = route(&arc_files(), &queries());
	let want = 2.0 * LIFT_GAP as f64 * CS + ARC_YD;
	for id in ["find", "cost", "many"] {
		close(&fwd[id], want, id);
	}
	let xs: Vec<f64> = points(&fwd["find"]).iter().map(|p| p.0).collect();
	let end = |x: usize| xs.iter().any(|v| (v - (x as f64 + 0.5) * CS).abs() < 1e-6);
	assert!(end(X0 + LIFT_GAP) && end(X1 - LIFT_GAP), "both ends of the jump on the drawn line");
	let back = route_with(ours(), &arc_files(), &queries()[..2], to(), from(), "");
	for id in ["find", "cost"] {
		assert_eq!(back[id]["cost"], "unreachable", "{id}: no way back up the jump");
	}
}

// Path.Sight, the arrow's line check beside its path (Nav/Follow.lua): on a block of ground 100 yd across, a line over
// open ground is clear either way and on a slant; a missing cell (a wall, a cliff edge), water, indoor ground and a
// town hostile to the player's faction block it; the ends must stand on surfaces within 10 yd of the heights given.
// Before any search has decoded the tile it is unknown (nil), and it decodes nothing.
#[test]
fn sight_the_arrows_line_check_open_ground_walls_water_indoor_ground_hostile_towns_heights_and_undecoded_tiles() {
	let mid = X0 + S / 2;
	let mut cells = Cells::new();
	for x in X0..=X1 {
		for y in Y0..Y0 + 12 {
			cells.insert(x * C + y, FixtureCell { val: 1, cls: 0 });
		}
	}
	for y in Y0 + 3..=Y0 + 5 {
		cells.remove(&(mid * C + y)); // a wall: no ground
	}
	cells.insert(mid * C + Y0 + 7, FixtureCell { val: 2, cls: 0 }); // water
	cells.insert(mid * C + Y0 + 9, FixtureCell { val: 1, cls: 4 }); // indoor ground
	cells.insert(mid * C + Y0 + 11, FixtureCell { val: 1, cls: 8 }); // inside an Alliance town
	let map = map_files(&cells, true, Opts::default());
	let script = format!(
		r#"
local Path = Polestar_NavEngine
local CS, X0, X1, Y0 = {cs}, {X0}, {X1}, {Y0}
local function w(x, y) return (x + 0.5) * CS, (y + 0.5) * CS end
local function sight(x1, y1, x2, y2, z1, z2, profile)
	local ax, ay = w(x1, y1)
	local bx, by = w(x2, y2)
	local r = Path.Sight({MAP}, ax, ay, z1, bx, by, z2, profile)
	if r == nil then return "unknown" end
	return r
end
local out = {{}}
out.before = sight(X0, Y0 + 1, X1, Y0 + 1, 0)
out.loadedBefore = Path.IsLoaded({MAP})
local ax, ay = w(X0, Y0 + 1)
local bx, by = w(X1, Y0 + 1)
Path.FindSync({MAP}, {{ x = ax, y = ay }}, {{ x = bx, y = by }})
local buf = {{}}
out.surfaces = Path.SurfacesAt({MAP}, ax, ay, buf)
local z = buf[1]
out.open = sight(X0, Y0 + 1, X1, Y0 + 1, z)
out.back = sight(X1, Y0 + 1, X0, Y0 + 1, z)
out.slant = sight(X0, Y0, X1, Y0 + 2, z)
out.wall = sight(X0, Y0 + 4, X1, Y0 + 4, z)
out.water = sight(X0, Y0 + 7, X1, Y0 + 7, z)
out.indoor = sight(X0, Y0 + 9, X1, Y0 + 9, z)
out.hubHorde = sight(X0, Y0 + 11, X1, Y0 + 11, z, nil, "Horde")
out.hubAlliance = sight(X0, Y0 + 11, X1, Y0 + 11, z, nil, "Alliance")
out.hubNone = sight(X0, Y0 + 11, X1, Y0 + 11, z)
out.endNear = sight(X0, Y0 + 1, X1, Y0 + 1, z, z + 5)
out.endFar = sight(X0, Y0 + 1, X1, Y0 + 1, z, z + 40)
out.startFar = sight(X0, Y0 + 1, X1, Y0 + 1, z + 40)
out.offData = Path.Sight({MAP}, -50, -50, z, bx, by) == nil
emit(out)"#,
		cs = js(CS),
	);
	let out = emitted(&RunAddon { stubs: vec!["stub_encoding.lua"], before: map.dofiles(), addons: vec![ours()], script, ..Default::default() }).remove(0);
	assert_eq!(out["before"], "unknown", "no tile decoded yet: unknown");
	assert_eq!(out["loadedBefore"], false, "and the check decoded nothing");
	assert!(out["surfaces"].as_f64().unwrap_or(0.0) >= 1.0, "the search decoded the tile");
	for k in ["open", "back", "slant", "hubAlliance", "hubNone", "endNear"] {
		assert_eq!(out[k], true, "{k}: clear");
	}
	for k in ["wall", "water", "indoor", "hubHorde", "endFar", "startFar"] {
		assert_eq!(out[k], false, "{k}: blocked");
	}
	assert_eq!(out["offData"], true, "a line leaving the map's data is unknown");
}
