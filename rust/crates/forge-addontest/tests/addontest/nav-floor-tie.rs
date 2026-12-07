//! The world reach sweep (0.4.5): no walk reached Killium Bouldertoe, the stable master in Aerie Peak (The Hinterlands
//! 14.4, 45.2). The shipped Eastern Kingdoms maps stack two floors at 122 yd in his cell: a 4-node floor joined to
//! nothing and the town's floor. A point with a height stood on the first surface nearest its height, the 4-node
//! floor, so every walk to him or from him failed. Now a point with a height also starts from the other surfaces of
//! its cell at that same height, and the walk takes the one that leads somewhere.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SCRIPT: &str = r#"
stub.advance(1)
C_AddOns.LoadAddOn("Polestar_Nav")
local Path = Polestar_NavEngine
C_AddOns.LoadAddOn("Polestar_Nav_EK")
local OPTS = { profile = "Alliance", style = "balanced", walkLevel = 45, waterWalking = false }
local killium = { x = 305.9, y = -2129.7, z = 121.9 }
local town = { x = 199, y = -2086.5, z = 116 } -- Aerie Peak's street, where players walk to him from
local function walk(from, to)
	local points = Path.FindSync(0, from, to, OPTS)
	if not points then return { found = false } end
	local last = points[#points]
	return { found = true, ends = math.abs(last.x - to.x) < 3 and math.abs(last.y - to.y) < 3 and math.abs((last.z or 0) - to.z) < 3 }
end
emit({ to = walk(town, killium), from = walk(killium, town) })
"#;

#[test]
fn a_point_with_a_height_on_one_of_two_floors_at_that_height_walks_from_the_one_that_leads_somewhere() {
	if !addons_dir().join("Polestar_Nav_EK").is_dir() {
		eprintln!("skipped: no continent parts (the walking maps are not Leffe's)");
		return;
	}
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
	assert_eq!(out["to"], json!({ "found": true, "ends": true }), "from the street to Killium Bouldertoe: {out}");
	assert_eq!(out["from"], json!({ "found": true, "ends": true }), "and back: {out}");
}
