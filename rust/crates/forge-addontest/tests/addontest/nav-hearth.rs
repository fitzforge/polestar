//! The Hearthstone in the planner with the shipped walking maps (addon/Polestar_Nav and its continent parts, loaded on
//! demand as the client loads them): the planner prices the walk on from the inn by the walking engine's measure.

use crate::mage_teleports::{maps, HELPERS};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

/// The real addon with the shipped walking maps: an Alliance Human Warrior of 39 standing at the Booty Bay inn; `script`
/// runs after login, with `walked(from, to)` = the route's legs ("kind|label") from `from` = { map, x, y } to
/// `to` = { map, x, y[, z] }, planned again once the engine's measures of the walks into the target are in.
fn run_walking(script: &str) -> Option<Value> {
	if !forge_addontest::run::addons_dir().join("Polestar_Nav/Nav/Nav.xml").exists() {
		eprintln!("skipped: addon/Polestar_Nav has no walking maps");
		return None;
	}
	let maps = maps()?;
	let mut before = format!(
		"local w = stub.world\n{maps}w.race, w.raceName, w.raceID, w.faction = \"Human\", \"Human\", 1, \"Alliance\"\nw.class, w.className = \"WARRIOR\", \"Warrior\"\nw.level = 39\nw.moveTo(1434, 27.04, 77.31)\n"
	);
	for pack in ["Polestar_Nav", "Polestar_Nav_EK", "Polestar_Nav_Kalimdor"] {
		let files = forge_addontest::run::toc_files(pack).expect(pack);
		let list = files.iter().map(|p| forge_addontest::lua_string(&p.to_string_lossy())).collect::<Vec<_>>().join(", ");
		before.push_str(&format!("stub.packs.{pack} = {{ {list} }}\n"));
	}
	// The packed maps' client build; UnitPosition from the live map frame, as nav-e2e.rs has it.
	before.push_str(
		r#"stub.clientBuild = "70532"
function UnitPosition(unit)
	if unit ~= "player" or not w.map or w.inInstance then return nil end
	local c, pos = C_Map.GetWorldPosFromMapPos(w.map, CreateVector2D(w.x / 100, w.y / 100))
	if not c then return nil end
	return pos.x, pos.y, w.z, c
end
"#,
	);
	let script = format!(
		r#"stub.login()
stub.fire("QUEST_LOG_UPDATE")
{HELPERS}
function frames(n) for _ = 1, n do stub.advance(0.05) end end
function walked(from, to)
	flights("all")
	w.moveTo(from[1], from[2], from[3])
	N.SetTarget(to[1], to[2], to[3], "Target", nil, nil, to[4])
	N.travel.Replan()
	frames(200)
	N.travel.Replan()
	frames(20)
	local legs, ci = N.GetRoute()
	local out = {{}}
	for i = ci or 1, legs and #legs or 0 do out[#out + 1] = legs[i].kind .. "|" .. legs[i].label end
	return out
end
{script}"#
	);
	let addons = vec![Addon::name("Polestar"), Addon::files("Polestar_Guides", &["MapFrames.lua"])];
	Some(emitted(&RunAddon { stubs: vec!["stub_world.lua", "stub_encoding.lua", "stub_packs.lua"], before, addons, script, ..Default::default() }).remove(0))
}

// Cip1337's report (#4180): on the Savage Coast in northern Stranglethorn, bound in Booty Bay with the Hearthstone ready,
// the hand-in at Krazek (upstairs in the Salty Sailor Tavern, z 26.4) rode "Through the pass to Booty Bay" for 8:54.
// The walk from the inn's spot was refused as a start the walking maps' terrain does not bear out (Routing/Path.lua
// Safe.departure), so the Hearthstone's landing had no walk to Krazek. The inns now depart as TravelData's other places
// do (Travel.CuratedEnd): a few seconds' walk up, and the route hearths.
#[test]
fn bound_in_booty_bay_the_route_to_krazek_upstairs_hearths_4180() {
	let Some(out) = run_walking(
		r#"
		w.bind("Booty Bay") -- at the innkeeper: the inn this bind location means
		w.items[6948] = 1
		local krazek = { 1434, 26.90, 77.20, 26.4 }
		-- Eastern Kingdoms' walking maps loaded, as for a player who is there.
		N.SetTarget(krazek[1], krazek[2], krazek[3], "Here", nil, nil, krazek[4])
		frames(40)
		emit({ legs = walked({ 1434, 22.00, 23.56 }, krazek) })"#,
	) else {
		return;
	};
	let legs = out["legs"].as_array().expect("legs");
	assert!(legs.first().and_then(Value::as_str).is_some_and(|l| l.starts_with("hearth|Hearth to Booty Bay")), "hearths: {out}");
	assert!(!legs.iter().any(|l| l.as_str().unwrap().contains("Through the pass")), "no ride through the pass: {out}");
}
