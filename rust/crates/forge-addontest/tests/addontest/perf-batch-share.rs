//! The travel planner's measure into a far goal (Nav/Walk.lua Walk.Measure: one Path.FindMany of up to 16 places,
//! each its own search, Routing/Path.lua Safe.many) gives each place a share of the batch's expansions
//! (Path.manyShare): a place whose search runs past it is stopped, and once every place has had its turn it is priced
//! as no walk when some other place is priced, so a place no walk joins to the goal can't spend the batch that the
//! places after it need, nor stay a straight-line estimate the planner could pick (#4208).
//!
//! The batch is like #4208's, on the shipped Kalimdor walking maps: a goal at Mourning's Rest in Mount Hyjal (26.8,
//! 57.8 on its map; in world yards through the frame the two Mount Hyjal flight masters' entries in Nav/TravelData.lua
//! give), measured from a Horde player standing in Moonglade (52, 40) and from flight masters and crossing ends near
//! it in Nav/TravelData.lua: Tainted Foothills, the Summit of Eternity, Bloodvenom Post, Moonglade (Horde) and
//! Everlook; both ends of the Ashenvale-Felwood road crossing, the Felwood ends of the crossings to Moonglade and to
//! Winterspring, and their Moonglade end. No walk joins either Ashenvale-Felwood end to the goal (each search alone
//! runs dry after about 460,000 expansions). Before, those two spent the batch's Path.manyCap and five of the nine
//! other places were left unpriced (their straight-line estimates), Moonglade's flight master among them.
//!
//!   - every place but the two crossing ends is priced, within the same cap,
//!   - each at the price the batch without the crossing ends gives it (a stopped search never prices a place);
//!   - the crossing ends are priced as no walk (false), and the batch is not a refusal.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SCRIPT: &str = r#"
stub.advance(1)
C_AddOns.LoadAddOn("Polestar_Nav")
local Path = Polestar_NavEngine
C_AddOns.LoadAddOn("Polestar_Nav_Kalimdor")
local OPTS = { profile = "Horde", style = "balanced", walkLevel = 60, waterWalking = false }
-- Mourning's Rest: x = 6304.1 - 57.8 * 23.145, y = -922.7 - 26.8 * 34.73 (Mount Hyjal's frame through Summit of
-- Eternity, 68.64, 44.11 at 5283.2, -3306.7, and Tainted Foothills, 55.1, 82.55 at 4393.5, -2836.4).
local goal = { x = 4966.3, y = -1853.5 }
local T = {
	{ x = 4393.5, y = -2836.4 }, -- Tainted Foothills flight master
	{ x = 3579.4, y = -1515.7 }, -- Ashenvale-Felwood crossing, the Felwood end
	{ x = 5283.2, y = -3306.7 }, -- Summit of Eternity flight master
	{ x = 5068.4, y = -337.2 }, -- Bloodvenom Post flight master
	{ x = 3454.4, y = -1520.7 }, -- Ashenvale-Felwood crossing, the Ashenvale end
	{ x = 7091.2, y = -2118.8, z = 581 }, -- Felwood's end of the crossing to Moonglade
	{ x = 6953.2, y = -2264.3, z = 590 }, -- Felwood's end of the crossing to Winterspring
	{ x = 7380.1, y = -2206.9 }, -- the Moonglade end of both
	{ x = 7470.4, y = -2123.4 }, -- Moonglade flight master (Horde)
	{ x = 6813.1, y = -4611.1 }, -- Everlook flight master
	{ x = 7875.8, y = -2581.6 }, -- the player, Moonglade 52, 40 (its frame in Nav/TravelData.lua)
}
local DEAD = { [2] = true, [5] = true }
local function many(targets)
	Path.ClearCaches()
	local costs, reason, exp = Path.FindManySync(1, goal, targets, OPTS, true)
	local c = {}
	for i = 1, #targets do c[i] = costs[i] == nil and "nil" or costs[i] end
	return { costs = c, reason = tostring(reason), exp = exp }
end
-- The same places without the two crossing ends, in the same order: the prices the full searches find.
local others, at = {}, {}
for i, t in ipairs(T) do
	if not DEAD[i] then others[#others + 1], at[#others + 1] = t, i end
end
emit({ cap = Path.manyCap, batch = many(T), others = many(others), at = at })
"#;

#[test]
fn a_batch_whose_crossing_ends_no_walk_joins_still_prices_every_other_place_within_its_cap() {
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
		script: SCRIPT.to_string(),
		..Default::default()
	})
	.into_iter()
	.next()
	.unwrap_or(Value::Null);
	let (batch, others) = (&out["batch"], &out["others"]);
	let costs = &batch["costs"];
	assert_eq!(batch["reason"], json!("nil"), "not a refusal: {out}");
	let full = others["costs"].as_array().cloned().unwrap_or_default();
	assert_eq!(full.len(), 9, "nine places besides the crossing ends: {out}");
	assert!(full.iter().all(Value::is_number), "each of their walks is found: {out}");
	for (k, at) in out["at"].as_array().cloned().unwrap_or_default().iter().enumerate() {
		let i = at.as_u64().unwrap_or(0) as usize - 1;
		assert_eq!(costs[i], full[k], "place {} priced as the full search prices it: {out}", i + 1);
	}
	assert_eq!(costs[1], json!(false), "the Felwood end: no walk, not an estimate: {out}");
	assert_eq!(costs[4], json!(false), "the Ashenvale end: no walk, not an estimate: {out}");
	// The cap is read between places: the last search may run on past it, as before.
	let (cap, exp) = (out["cap"].as_f64().unwrap_or(0.0), batch["exp"].as_f64().unwrap_or(f64::MAX));
	assert!(exp <= cap * 1.1, "within the batch's cap ({exp} expansions, cap {cap}): {out}");
}
