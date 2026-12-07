//! Fitz on 0.4.5 rc1, Windbreak Canyon in Thousand Needles: /polestar report said "Walked where the map says blocked"
//! at 54.28, 43.72 and 48.37, 47.46, where players walk the canyon's slopes and the walking maps join them. The
//! player's places carry no height (Forever's client gives none), so Path.SetTrail stood each on the surface nearest
//! the last one's height, and Grid.snap's least distance plus twice the height gap, up a slope steeper than about 1 in
//! 2, kept them on the last one's height cells away from his: they slid along the canyon floor until a place jumped
//! to a node no short way joins, a gap no one walked. Now a place without its own height that snap puts more than a
//! cell from its own stands on its own cell's surface nearest the last one's height: up those slopes, on the shipped
//! Kalimdor maps, the trail finds no gap.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SCRIPT: &str = r#"
stub.advance(1)
C_AddOns.LoadAddOn("Polestar_Nav")
local Path = Polestar_NavEngine
C_AddOns.LoadAddOn("Polestar_Nav_Kalimdor")
local OPTS = { profile = "Horde", style = "balanced", walkLevel = 30, waterWalking = false }
-- A heightless trail 2 yd a step, 40 yd across (x, y) at angle deg, as Nav/Walk.lua hands it: the ground walked by
-- players all along it.
local function trail(x, y, deg)
	local a, s = math.rad(deg), {}
	for t = -20, 20, 2 do
		s[#s + 1], s[#s + 2], s[#s + 3] = x + math.cos(a) * t, y + math.sin(a) * t, false
	end
	-- The search between its ends decodes the ground (SetTrail reads decoded clusters only).
	local points = Path.FindSync(1, { x = s[1], y = s[2] }, { x = s[#s - 2], y = s[#s - 1] }, OPTS)
	local gaps = Path.SetTrail(1, s)
	Path.SetTrail(1, nil)
	return { routed = points ~= nil, gaps = gaps }
end
emit({
	east = trail(-5249.1, -2821.7, 45), -- 54.28, 43.72: up the canyon's side, 26 yd in 40
	dorn = trail(-5358.8, -2561.6, 67.5), -- 48.37, 47.46, by Dorn Plainstalker
})
"#;

#[test]
fn a_heightless_trail_up_windbreak_canyon_s_slopes_finds_no_gap_where_the_maps_join_them() {
	if !addons_dir().join("Polestar_Nav_Kalimdor").is_dir() {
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
	assert_eq!(out["east"], json!({ "routed": true, "gaps": 0 }), "up the canyon's side: {out}");
	assert_eq!(out["dorn"], json!({ "routed": true, "gaps": 0 }), "by Dorn Plainstalker: {out}");
}
