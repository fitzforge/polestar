//! Saved places, Home spot, and multi-stop trips (addon/Polestar/Nav/Places.lua, #5074).

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

fn run(script: &str) -> Vec<Value> {
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Nav/Nav.xml"])], login: true, script: script.into(), ..Default::default() })
}

#[test]
fn saved_places_store_per_character_and_account_wide_with_home_and_map_pins_issue_5074() {
	let out = run(r#"
		local P = Polestar.Nav.places
		local a = P.Save("Farming Spot", { map = 1429, x = 42.5, y = 61.25 })
		local b = P.Save("Bank Mailbox", { map = 1453, x = 62.1, y = 74.8, scope = "account", home = true })
		local list = P.List()
		local home = P.GetHome()
		local pins = P.BuildPins()
		local savedChar = #Polestar.CharState().places
		local savedAcct = #PolestarDB.places
		P.SetScope(a.id, "account")
		P.Rename(a.id, "Rich Thorium")
		local renamed = P.Get(a.id)
		emit({
			count = #list,
			first = { name = list[1].name, scope = list[1].scope, home = list[1].home },
			second = { name = list[2].name, scope = list[2].scope, home = list[2].home },
			homeName = home and home.name or nil,
			pinIcons = { pins[1].icon, pins[2].icon },
			savedChar = savedChar,
			savedAcct = savedAcct,
			movedAcct = #PolestarDB.places,
			renamed = renamed and renamed.name or nil,
		})
	"#);
	assert_eq!(out[0]["count"], 2);
	assert_eq!(out[0]["first"], json!({ "name": "Farming Spot", "scope": "char", "home": false }));
	assert_eq!(out[0]["second"], json!({ "name": "Bank Mailbox", "scope": "account", "home": true }));
	assert_eq!(out[0]["homeName"], "Bank Mailbox");
	assert_eq!(out[0]["pinIcons"], json!(["map:pin", "map:inn"]));
	assert_eq!(out[0]["savedChar"], 1, "per-character place saved in CharState");
	assert_eq!(out[0]["savedAcct"], 1, "account-wide place saved in PolestarDB");
	assert_eq!(out[0]["movedAcct"], 2, "SetScope moves place to PolestarDB");
	assert_eq!(out[0]["renamed"], "Rich Thorium");
}

#[test]
fn three_stop_trip_plays_through_in_order_and_returns_to_guide_issue_5074() {
	let out = run(r#"
		local N = Polestar.Nav
		local P = N.places
		local ok = P.StartTrip({
			{ name = "Bank", map = 1453, x = 57.0, y = 72.0 },
			{ name = "Trainer", map = 1453, x = 44.0, y = 78.0 },
			{ name = "Flight Master", map = 1453, x = 66.0, y = 62.0 },
		})
		local function snap()
			local t = N.Trip()
			local a = P.ActiveTrip()
			return { name = t and t.name or nil, label = t and t.label or nil, idx = a and a.index or nil }
		end
		local s1 = snap()
		Polestar.Fire("NAV_ARRIVED", N.GetTarget())
		stub.advance(0)
		local s2 = snap()
		Polestar.Fire("NAV_ARRIVED", N.GetTarget())
		stub.advance(0)
		local s3 = snap()
		Polestar.Fire("NAV_ARRIVED", N.GetTarget())
		stub.advance(0)
		local done = snap()
		emit({ ok = ok, s1 = s1, s2 = s2, s3 = s3, done = done })
	"#);
	assert_eq!(out[0]["ok"], true);
	assert_eq!(out[0]["s1"], json!({ "name": "Bank", "label": "Stop 1 of 3", "idx": 1 }));
	assert_eq!(out[0]["s2"], json!({ "name": "Trainer", "label": "Stop 2 of 3", "idx": 2 }));
	assert_eq!(out[0]["s3"], json!({ "name": "Flight Master", "label": "Stop 3 of 3", "idx": 3 }));
	assert_eq!(out[0]["done"], json!({}));
}
