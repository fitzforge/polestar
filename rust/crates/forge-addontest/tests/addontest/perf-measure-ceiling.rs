//! The travel planner's measure of a far target (Nav/Walk.lua Walk.Measure: one Path.FindMany of up to 16 places, each
//! its own search, Routing/Path.lua Safe.many) searches each place after the player's own walk (the bound) only as far
//! as a walk under that bound could go (Path.manyCeiling): a place whose walk costs more is left at a floor above the
//! bound, never searched to its end. Fitz's 0.4.4 probe at Red Cloud Mesa (the arrow to the Thunder Bluff trainer):
//! the batch took 2.4 s of 3 ms slices, three of its places' walks (2,595 to 5,762) dearer than the player's (2,548).
//! Both batches below are the ones the planner asked in the harness: Red Cloud Mesa to the Thunder Bluff blacksmith
//! trainer, and Razor Hill to the Crossroads.
//!
//!   - every place priced with the ceiling is priced exactly as without it (cost and yards);
//!   - a place the ceiling left has a floor above the player's walk and no higher than its walk's real cost;
//!   - the batch searches less.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

const SCRIPT: &str = r#"
stub.advance(1)
C_AddOns.LoadAddOn("Polestar_Nav")
local Path = Polestar_NavEngine
C_AddOns.LoadAddOn("Polestar_Nav_Kalimdor")
@BATCHES@
local out = {}
for name, b in pairs(BATCHES) do
	local function run(on)
		Path.manyCeiling = on
		Path.ClearCaches()
		local costs, _, exp, yards, floors = Path.FindManySync(b.map, b.from, b.targets, OPTS, b.reverse)
		return { costs = costs, exp = exp, yards = yards or {}, floors = floors or {} }
	end
	local off, on = run(false), run(true)
	local bound
	for i, t in ipairs(b.targets) do if t.bound then bound = off.costs[i] end end
	local r = { offExp = off.exp, onExp = on.exp, left = 0, priced = 0, wrong = {} }
	for i = 1, #b.targets do
		local a, c, f = off.costs[i], on.costs[i], on.floors[i]
		if f then
			r.left = r.left + 1
			if not (type(a) == "number" and type(bound) == "number" and f > bound and f <= a + 1e-6 and c == nil) then
				r.wrong[#r.wrong + 1] = string.format("%d: left at %s, bound %s, walk %s", i, tostring(f), tostring(bound), tostring(a))
			end
		elseif a ~= c or off.yards[i] ~= on.yards[i] then
			r.wrong[#r.wrong + 1] = string.format("%d: %s / %s without, %s / %s with", i, tostring(a), tostring(off.yards[i]), tostring(c), tostring(on.yards[i]))
		elseif type(c) == "number" then
			r.priced = r.priced + 1
		end
	end
	r.bound = bound
	out[name] = r
end
emit(out)
"#;

#[test]
fn a_far_targets_measure_leaves_the_places_dearer_than_the_players_walk_at_a_floor_and_prices_the_rest_as_before() {
	if !addons_dir().join("Polestar_Nav_Kalimdor").is_dir() {
		eprintln!("skipped: no continent parts (the walking maps are not Leffe's)");
		return;
	}
	// Polestar loaded (its walking policy prices the player's walks), Polestar_Nav as the load-on-demand pack it is.
	let files = dir_files(&addons_dir().join("Polestar_Nav")).unwrap_or_else(|e| panic!("{e}"));
	let list: Vec<String> = files.iter().map(|f| lua_string(&f.to_string_lossy())).collect();
	let out: Value = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_packs.lua", "stub_encoding.lua"],
		before: format!("stub.packs[\"Polestar_Nav\"] = {{ {} }}\n", list.join(", ")),
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: SCRIPT.replace("@BATCHES@", BATCHES),
		..Default::default()
	})
	.into_iter()
	.next()
	.unwrap_or(Value::Null);
	for (name, left) in [("rcm", 3), ("barrens", 6)] {
		let r = &out[name];
		let wrong = r["wrong"].as_array().map(|a| a.len()).unwrap_or(0);
		assert_eq!(wrong, 0, "{name}: every price as without the ceiling, every floor between the bound and the walk: {r}");
		assert!(r["bound"].as_f64().is_some(), "{name}: the player's walk is priced: {r}");
		assert!(r["priced"].as_i64().unwrap_or(0) >= 6, "{name}: the places under the bound are priced: {r}");
		assert_eq!(r["left"].as_i64(), Some(left), "{name}: the places dearer than the player's walk are left at a floor: {r}");
		let (off, on) = (r["offExp"].as_f64().unwrap_or(0.0), r["onExp"].as_f64().unwrap_or(f64::MAX));
		assert!(on < off * 0.97, "{name}: the batch searches less ({on} expansions against {off}): {r}");
	}
}

const BATCHES: &str = r#"
local OPTS = { profile = "Horde", style = "balanced", walkLevel = 5, waterWalking = false, danger = { [1416] = 20, [1417] = 20, [1418] = 20, [1419] = 20, [1421] = 3, [1422] = 20, [1423] = 20, [1424] = 20, [1425] = 20, [1427] = 20, [1428] = 20, [1430] = 20, [1431] = 20, [1432] = 3, [1433] = 20, [1434] = 20, [1435] = 20, [1436] = 3, [1437] = 20, [1439] = 3, [1440] = 20, [1441] = 20, [1442] = 20, [1443] = 20, [1444] = 20, [1445] = 20, [1446] = 20, [1447] = 20, [1448] = 20, [1449] = 20, [1450] = 20, [1451] = 20, [1452] = 20, [2482] = 20, [2548] = 20 } }
local BATCHES = {
	rcm = { map = 1, from = { x = -1241.8236, y = 107.517, z = 129.5, reach = 10 }, reverse = true, targets = {
		{ x = -1288.9, y = 144.2, z = 130 },
		{ x = -1288.9, y = 144.2, z = 130 },
		{ x = -1197.2, y = 29.7, z = 176.9 },
		{ x = -1404.2, y = 116.7, z = 18 },
		{ x = -1228.8, y = 270.9, z = 22 },
		{ x = -1069.5, y = -17.4, z = 142 },
		{ x = -1069.5, y = -17.4, z = 142 },
		{ x = -926.7, y = 45.8, z = 16 },
		{ x = -964.8, y = -116.5, z = 26 },
		{ x = -786.7, y = 371.4, z = 190 },
		{ x = -239.9, y = -796.6 },
		{ x = -2893.042, y = -238.2705, z = 54, bound = true },
		{ x = -392.8, y = -1371.6 },
		{ x = -2348.1, y = -1475.9 },
		{ x = -2348, y = -1619.9 },
		{ x = -2380.7, y = -1882.7, z = 95.8 },
	} },
	barrens = { map = 1, from = { x = -414.375, y = -2595.75 }, reverse = true, targets = {
		{ x = -441.8, y = -2596.1, z = 96.1, first = true },
		{ x = 274.8, y = -3538.2 },
		{ x = -392.8, y = -1371.6 },
		{ x = -894.6, y = -3773, z = 11.5 },
		{ x = 847, y = -2285.7 },
		{ x = -996.9, y = -3832.3, z = 5.6 },
		{ x = 292.6, y = -3929.4 },
		{ x = 1357.7, y = -2257.7 },
		{ x = -239.9, y = -796.6 },
		{ x = -2380.7, y = -1882.7, z = 95.8 },
		{ x = -2348, y = -1619.9 },
		{ x = -2205.9, y = -3885.1 },
		{ x = 292.583, y = -4712, z = 14, bound = true },
		{ x = -2348.1, y = -1475.9 },
		{ x = -2398.7, y = -3786.4 },
		{ x = 1612.5, y = -3850.3 },
	} },
}
"#;
