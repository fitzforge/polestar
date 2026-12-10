//! The `way` goal and when predicate (docs/GUIDE_FORMAT.md, "Ways"): one way of a guide's choice the player picks,
//! its key, label, icon and line, the checks that keep the ways one choice, the emitted tables and pack format 13.
//! The JS twin is tests/dsl-way.test.js; the addon side tests/engine-way.test.js.

use crate::common;
use common::*;
use forge_guide::format::{format_for, needs, FORMAT, ROUTE_LOOP_FORMAT, SPEC_FORMAT, WAY_FORMAT};
use forge_guide::js::{parse_json, V};
use forge_guide::when::parse_when;
use serde_json::{json, Value};

const CHOICE: [&str; 3] = ["step How do you get your ingredients?", "  way meat \"Cook what you kill\" item 769 either -- From the beasts on your route", "  way fish \"Fish or buy them\" either"];

fn goals(r: &Compiled, s: usize) -> Vec<Value> {
	r.steps()[s]["goals"].as_array().unwrap().clone()
}

fn guides(j: Value) -> Vec<V> {
	vec![parse_json(&j.to_string()).unwrap()]
}

fn with_choice(rest: &[&str]) -> String {
	let lines: Vec<&str> = CHOICE.iter().copied().chain(rest.iter().copied()).collect();
	guide_text(&lines)
}

fn errors(lines: &[&str]) -> String {
	compile(&guide_text(lines)).errors.join("\n")
}

#[test]
fn way_is_one_way_of_the_guides_choice_with_its_key_label_icon_and_line() {
	let r = compile(&with_choice(&["step Meat", "  when way meat", "  task \"Cook\""]));
	assert!(r.errors.is_empty(), "{}", r.text);
	let g = goals(&r, 0);
	assert_eq!(json!([g[0]["t"], g[0]["way"], g[0]["text"], g[0]["item"], g[0]["either"], g[0]["note"]]), json!(["way", "meat", "Cook what you kill", 769, true, "From the beasts on your route"]));
	assert_eq!(json!([g[1]["way"], g[1]["text"]]), json!(["fish", "Fish or buy them"]));
	assert!(g[1].get("item").is_none());
	let out = emit(&r.guides);
	assert!(out.contains("{ t = \"way\", way = \"fish\", text = \"Fish or buy them\", either = true },\n"), "{out}");
	assert!(errors(&["step Pick", "  way"]).contains("`way` needs a key and a label"));
	assert!(errors(&["step Pick", "  way Meat \"Meat\""]).contains("malformed way \"Meat\""));
	assert!(errors(&["step Pick", "  way meat"]).contains("`way meat` needs a label"));
	assert!(errors(&["step Pick", "  way meat \"Meat\" npc 197"]).contains("`npc` does not apply to `way`"));
	assert!(errors(&["step Pick", "  way meat \"Meat\" either", "  way meat \"Again\" either"]).contains("duplicate way \"meat\""));
	assert!(errors(&["step Pick", "  way meat \"Meat\" either", "  way fish \"Fish\""]).contains("`way fish` is one of the step's ways: mark it `either`"));
	assert!(errors(&["step Pick", "  way meat \"Meat\" either", "step Again", "  way fish \"Fish\" either"]).contains("one choice of ways: put every `way` goal in one step"));
}

#[test]
fn when_way_holds_for_the_way_picked_and_names_a_way_of_the_guide() {
	let parsed = parse_when("!way fish").unwrap_or_else(|e| panic!("{}", e.error));
	assert_eq!(plain(&parsed), json!({ "k": "way", "neg": true, "way": "fish" }));
	for bad in ["way", "way Fish", "way \"fish\"", "way 2"] {
		assert!(parse_when(bad).is_err(), "{bad}");
	}
	let r = compile(&with_choice(&["step One", "  when way meat", "  accept 783", "step Two", "  when !way meat", "  turnin 783"]));
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!(r.steps()[1]["when"], json!([{ "k": "way", "way": "meat" }]));
	let out = emit(&r.guides);
	assert!(out.contains("\t\t\t\t\twhen = { { k = \"way\", way = \"meat\" } },\n"), "{out}");
	assert!(compile(&with_choice(&["step One", "  when way bread", "  accept 783"])).errors.iter().any(|e| e.contains("unknown way \"bread\"")));
	assert!(errors(&["step One", "  when way meat", "  accept 783"]).contains("unknown way \"meat\""));
}

#[test]
fn a_guide_with_a_way_goal_or_predicate_is_written_in_format_13_read_by_polestar_0_4_5_and_later() {
	assert_eq!((WAY_FORMAT, needs(WAY_FORMAT)), (13, Some("0.4.5")));
	let way = json!({ "k": "way", "way": "meat" });
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "accept", "quest": 1 }] }] }))), FORMAT);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "spec", "spell": 9788 }] }] }))), SPEC_FORMAT, "a guide without ways keeps its format");
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "way", "way": "meat" }] }] }))), 13);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "when": [way], "goals": [{ "t": "accept", "quest": 1 }] }] }))), 13);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "skipto": [{ "to": "end", "when": way }], "goals": [{ "t": "accept", "quest": 1 }] }] }))), 13);
}

#[test]
fn a_labeled_loop_and_a_way_can_share_a_format_14_guide() {
	let r = compile(&with_choice(&["step Ridge", "  label ridge", "  goto 33.6,28", "step Camp", "  when way meat", "  goto 30.4,29.7", "  loop ridge keep"]));
	assert!(r.errors.is_empty(), "{}", r.text);
	assert_eq!((format_for(&r.guides), ROUTE_LOOP_FORMAT, needs(ROUTE_LOOP_FORMAT)), (14, 14, None));
	assert_eq!(r.steps()[2]["loop"], json!({ "to": "ridge", "mode": "keep" }));
	assert_eq!(r.steps()[2]["when"], json!([{ "k": "way", "way": "meat" }]));
}
