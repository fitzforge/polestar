//! `when party [N]` on a step (docs/GUIDE_FORMAT.md, "Conditions checked during play"): the step applies while
//! the character is in a party (up to five players, never a raid) of N or more players. The parser's predicate,
//! its size and errors, the warning for a step that asks for a party and for no party, the emitted table and
//! pack format 14. As tests/dsl-when-party.test.js, the JS compiler's side.

use crate::common;
use common::*;
use forge_guide::format::{format_for, needs, FORMAT, PARTY_FORMAT};
use forge_guide::js::{parse_json, V};
use forge_guide::when::{parse_when, KINDS, PARTY_MAX, PARTY_MIN};
use serde_json::{json, Value};

fn when(rest: &str) -> Value {
	plain(&parse_when(rest).unwrap_or_else(|e| panic!("{rest}: {}", e.error)))
}

// The parser's error for a predicate it refuses (it gives no hint).
fn error(rest: &str) -> String {
	let e = parse_when(rest).err().unwrap_or_else(|| panic!("{rest} parses"));
	assert_eq!(e.hint, None, "{rest}");
	e.error
}

fn guides(j: Value) -> Vec<V> {
	vec![parse_json(&j.to_string()).unwrap()]
}

fn whens(r: &Compiled) -> Vec<Value> {
	r.steps().iter().map(|s| s["when"].clone()).collect()
}

#[test]
fn when_party_parses_bare_with_a_size_or_negated() {
	assert_eq!(when("party"), json!({ "k": "party" }));
	assert_eq!(when("PARTY"), json!({ "k": "party" }));
	assert_eq!(when("!party"), json!({ "k": "party", "neg": true }));
	assert_eq!(when("party 3"), json!({ "k": "party", "n": 3 }));
	assert_eq!(when("!party 5"), json!({ "k": "party", "neg": true, "n": 5 }));
	assert_eq!((KINDS.len(), KINDS[KINDS.len() - 1]), (25, "party"));
	assert_eq!((PARTY_MIN, PARTY_MAX), (2.0, 5.0));
	let text = guide_text(&["step One", "  when party", "  accept 783", "step Two", "  when !party 3", "  note Alone, or with one friend."]);
	let (ast, errors) = parse(&text);
	assert!(errors.is_empty(), "{errors:?}");
	assert_eq!(plain(&ast.get("steps").at(0).get("when")), json!([{ "k": "party", "line": line_of(&text, "when party") }]));
	assert_eq!(plain(&ast.get("steps").at(1).get("when")), json!([{ "k": "party", "neg": true, "n": 3, "line": line_of(&text, "when !party 3") }]));
}

#[test]
fn a_size_outside_2_to_5_or_anything_but_a_size_after_it_is_an_error_at_its_line() {
	let size = "`party` takes nothing or the least size of the party: party [N]";
	for (predicate, message) in [
		("party 1", "malformed party size \"1\" (2 to 5 players)"),
		("party 6", "malformed party size \"6\" (2 to 5 players)"),
		("party 039", "malformed party size \"039\" (2 to 5 players)"),
		("party three", size),
		("party 3 4", size),
		("party 2.5", size),
		("party 3x", size),
	] {
		assert_eq!(error(predicate), message, "{predicate}");
		let line = format!("when {predicate}");
		let text = guide_text(&["step One", &format!("  {line}"), "  accept 783"]);
		assert_eq!(parse(&text).1, vec![format!("{}: {message}", line_of(&text, &line))], "{line}");
	}
	assert_eq!(error("!party 1"), "malformed party size \"1\" (2 to 5 players)");
	assert_eq!(error("!party now"), size);
}

#[test]
fn the_predicate_keeps_its_size_through_the_compiler_on_a_step_a_skipto_or_a_next_option_and_the_pack_is_written_in_format_14() {
	let r = compile(&guide_text(&["step One", "  when party 3", "  note Together.", "step Two", "  when !party", "  note Alone, or with a friend."]));
	assert!(r.errors.is_empty() && r.warnings.is_empty(), "{}", r.text);
	assert_eq!(whens(&r), [json!([{ "k": "party", "n": 3 }]), json!([{ "k": "party", "neg": true }])]);
	assert_match(&emit(&r.guides), r#"\n\t\t\t\t\twhen = \{ \{ k = "party", n = 3 \} \},\n"#);
	assert_eq!(format_for(&r.guides), PARTY_FORMAT);
	assert_eq!((PARTY_FORMAT, needs(PARTY_FORMAT)), (14, Some("0.5.0")));
	let jump = compile(&guide_text(&["step One", "  skipto grouped when !party", "  accept 783", "step Walk", "  turnin 783", "step Grouped", "  label grouped", "  note Together."]));
	assert!(jump.errors.is_empty(), "{}", jump.text);
	assert_eq!(jump.steps()[0]["skipto"], json!([{ "to": "grouped", "when": { "k": "party", "neg": true } }]));
	assert_eq!(format_for(&jump.guides), PARTY_FORMAT);
	let friend = lines(&["guide t/friend", "title Friend", "faction Alliance", "levels 10-20", "zone Elwynn Forest", "pitch With a friend.", "", "step Start", "  note Go on.", ""]);
	let main = lines(&["guide t/main", "title Main", "faction Alliance", "levels 1-10", "zone Elwynn Forest", "next t/friend when party 2", "", "step Start", "  note Go on.", ""]);
	let n = compile_map(&[("main.guide", &main), ("friend.guide", &friend)]);
	assert!(n.errors.is_empty(), "{}", n.text);
	assert_eq!(plain(&n.guide("t/main").get("nextWhen")), json!({ "t/friend": [{ "k": "party", "n": 2 }] }));
	assert_eq!(format_for(&n.guides), PARTY_FORMAT);
}

#[test]
fn a_step_that_asks_for_a_party_and_for_no_party_warns_that_no_character_sees_it() {
	let warning = "the step asks for `party` and `!party` of the same party: no character sees it";
	// The same both ways: never both.
	for (first, second) in [("when party", "when !party"), ("when party 3", "when !party 3")] {
		let text = guide_text(&["step One", &format!("  {first}"), &format!("  {second}"), "  note Go on."]);
		let r = compile(&text);
		let want = format!("test.guide:{}: {warning}", line_of(&text, first));
		assert!(r.warnings.contains(&want), "{}", r.text);
	}
	// Other sizes can both hold (a party of three).
	assert!(compile(&guide_text(&["step One", "  when party 3", "  when !party 4", "  note Go on."])).warnings.is_empty());
}

// A step of a bare `party` predicate, a sized one, or a `!party` on a `skipto` or a `next` option: each alone
// makes the pack format 14.
#[test]
fn a_party_predicate_alone_makes_the_pack_format_14() {
	let step = |extra: Value| {
		let mut s = json!({ "goals": [{ "t": "accept", "quest": 1 }] });
		for (k, x) in extra.as_object().unwrap() {
			s[k] = x.clone();
		}
		guides(json!({ "steps": [s] }))
	};
	assert_eq!(format_for(&step(json!({}))), FORMAT);
	assert_eq!(format_for(&step(json!({ "when": [{ "k": "party" }] }))), PARTY_FORMAT);
	assert_eq!(format_for(&step(json!({ "when": [{ "k": "party", "neg": true, "n": 3 }] }))), PARTY_FORMAT);
	assert_eq!(format_for(&step(json!({ "skipto": [{ "to": "end", "when": { "k": "party" } }] }))), PARTY_FORMAT);
	assert_eq!(format_for(&guides(json!({ "steps": [{ "goals": [{ "t": "accept", "quest": 1 }] }], "nextWhen": { "a/b": [{ "k": "party" }] } }))), PARTY_FORMAT);
}
