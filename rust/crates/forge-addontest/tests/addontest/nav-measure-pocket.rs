//! #5132: the travel planner's measure into a target without a height (Nav/Walk.lua Walk.Measure: one Path.FindMany
//! from the target to its places, reversed, Routing/Path.lua Safe.many) whose every floor at its point is a pocket of
//! the walking maps: Overlord Kilgar's fortress in the Riverglades (his first spawn, 25.9, 43.0), on the shipped
//! Eastern Kingdoms maps. Every place's walk ran dry and each was refused, so the planner refused every flight landing
//! and crossing and drew one straight line across the continent. Now:
//!
//!   - a batch of several places none of whose walks reaches the target leaves them unpriced (the planner's
//!     estimates), and is no refusal;
//!   - a lone place (the player's own walk) whose walk fails stays refused;
//!   - from a target a walk does reach, the same places are priced as before.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SCRIPT: &str = r#"
stub.advance(1)
C_AddOns.LoadAddOn("Polestar_Nav")
local Path = Polestar_NavEngine
C_AddOns.LoadAddOn("Polestar_Nav_EK")
local OPTS = { profile = "Alliance", style = "balanced", walkLevel = 46, waterWalking = false }
local kilgar = { x = -7857.0, y = -3147.8 } -- Riverglades 25.9, 43.0, no height
local outside = { x = -7899.4, y = -3190.2 } -- the fortress's ground 60 yd south-west, where players walk
local T = {
	{ x = -9104.1, y = -4830.5 }, -- Farholde Keep flight master (Nav/TravelData.lua)
	{ x = -7923.7, y = -4783 }, -- Rog'mar flight master
	{ x = -8226, y = -5790.6, z = 5 }, -- Powderfuse Port's dock
}
local function many(goal, targets)
	Path.ClearCaches()
	local costs, reason = Path.FindManySync(0, goal, targets, OPTS, true)
	local c = {}
	for i = 1, #targets do c[i] = costs[i] == nil and "nil" or type(costs[i]) == "number" and "priced" or tostring(costs[i]) end
	return { costs = c, reason = tostring(reason) }
end
emit({ pocket = many(kilgar, T), alone = many(kilgar, { T[1] }), outside = many(outside, T) })
"#;

#[test]
fn a_measure_into_a_target_without_a_height_no_walk_reaches_leaves_its_places_their_estimates_5132() {
	if !addons_dir().join("Polestar_Nav_EK").is_dir() {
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
	assert_eq!(out["pocket"], json!({ "costs": ["nil", "nil", "nil"], "reason": "nil" }), "no place reaches him: estimates, no refusal: {out}");
	assert_eq!(out["alone"]["costs"], json!(["false"]), "a lone place stays refused: {out}");
	assert_eq!(out["outside"], json!({ "costs": ["priced", "priced", "priced"], "reason": "nil" }), "outside the fortress every place is priced: {out}");
}
