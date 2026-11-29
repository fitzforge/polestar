//! The `spec` goal and when predicate (docs/GUIDE_FORMAT.md, "Specialisations"): a profession specialisation
//! the player picks, its name and list of spells from forge_guide::when::SPECS, its giver, the errors for a spell
//! that is no specialisation, the emitted tables and pack format 12. The addon side is an addon test.

use crate::common;
use common::*;
use forge_guide::format::{format_for, needs, FORMAT, SPEC_FORMAT};
use forge_guide::js::{parse_json, V};
use forge_guide::when::parse_when;
use serde_json::{json, Value};

fn goals(r: &Compiled) -> Vec<Value> {
	r.steps()[0]["goals"].as_array().unwrap().clone()
}

fn guides(j: Value) -> Vec<V> {
	vec![parse_json(&j.to_string()).unwrap()]
}

#[test]
fn spec_is_a_specialisation_to_pick_named_with_its_choice_and_its_giver() {
	let r = compile(&guide_text(&["step Choose your specialisation", "  spec 9788 npc 197 either -- plate armour", "  spec 9787 either", "  task \"Not now\" either"]));
	assert!(r.errors.is_empty(), "{}", r.text);
	let g = goals(&r);
	assert_eq!(json!([g[0]["t"], g[0]["spell"], g[0]["spellName"], g[0]["specs"], g[0]["npc"], g[0]["either"]]), json!(["spec", 9788, "Armorsmith", [9787, 9788], 197, true]));
	assert_eq!(json!([g[1]["spellName"], g[1]["specs"]]), json!(["Weaponsmith", [9787, 9788]]));
	assert!(g[1].get("npc").is_none());
	let out = emit(&r.guides);
	assert!(out.contains("{ t = \"spec\", spell = 9787, spellName = \"Weaponsmith\", specs = { 9787, 9788 }, either = true },\n"), "{out}");
	let named = compile(&guide_text(&["step Pick", "  spec 20222 \"Goblin\""]));
	assert!(named.errors.is_empty(), "{}", named.text);
	assert_eq!(goals(&named)[0]["spellName"], json!("Goblin"));
	assert_eq!(goals(&compile(&guide_text(&["step Pick", "  spec 17040"])))[0]["specs"], json!([17039, 17040, 17041]));
	assert!(compile(&guide_text(&["step Pick", "  spec 100"])).errors.iter().any(|e| e.contains("spell 100 is no profession specialisation")));
	assert!(compile(&guide_text(&["step Pick", "  spec"])).errors.iter().any(|e| e.contains("`spec` needs a spell id")));
	assert!(compile(&guide_text(&["step Pick", "  spec 9788 group"])).errors.iter().any(|e| e.contains("`group [N]` does not apply to `spec`")));
}

#[test]
fn when_spec_holds_for_a_specialisation_known_or_picked() {
	let parsed = parse_when("!spec 10660").unwrap_or_else(|e| panic!("{}", e.error));
	assert_eq!(plain(&parsed), json!({ "k": "spec", "neg": true, "spell": 10660 }));
	for bad in ["spec", "spec Tribal", "spec 0"] {
		assert!(parse_when(bad).is_err(), "{bad}");
	}
	let r = compile(&guide_text(&["step One", "  when spec 20219", "  accept 783", "step Two", "  when !spec 20219", "  turnin 783"]));
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!(r.steps()[0]["when"], json!([{ "k": "spec", "spell": 20219, "specs": [20219, 20222] }]));
	let out = emit(&r.guides);
	assert!(out.contains("\t\t\t\t\twhen = { { k = \"spec\", spell = 20219, specs = { 20219, 20222 } } },\n"), "{out}");
	assert!(compile(&guide_text(&["step One", "  when spec 100", "  accept 783"])).errors.iter().any(|e| e.contains("spell 100 is no profession specialisation")));
}

#[test]
fn a_guide_with_a_spec_goal_or_predicate_is_written_in_format_12_read_by_polestar_0_4_4_and_later() {
	assert_eq!((SPEC_FORMAT, needs(SPEC_FORMAT)), (12, Some("0.4.4")));
	let spec = json!({ "k": "spec", "spell": 9788, "specs": [9787, 9788] });
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "accept", "quest": 1 }] }] }))), FORMAT);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "spec", "spell": 9788 }] }] }))), 12);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "when": [spec], "goals": [{ "t": "accept", "quest": 1 }] }] }))), 12);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "skipto": [{ "to": "end", "when": spec }], "goals": [{ "t": "accept", "quest": 1 }] }] }))), 12);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "accept", "quest": 1 }] }], "nextWhen": { "a/b": [spec] } }))), 12);
}
