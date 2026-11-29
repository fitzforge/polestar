//! Farming loops (`loop <zone> lvl <n> lap <s> gain|yield <n> … at <x,y> …`) gave way to gathering areas and
//! fishing waters in 0.4.4 (`area <zone> "<name>" …`, docs/GUIDE_FORMAT.md "Gathering areas"): such a line is an
//! error that names its replacement; a bare `loop` (the step's gotos as spawn areas) still compiles.

use forge_addontest::dsl::{compile_with, fixture_data};

fn src(body: &[&str]) -> String {
	let mut all: Vec<String> = ["guide test/loops", "title L", "category Professions", "levels 1-60", "zone Elwynn Forest", "", "step Copper (1-65)"].iter().map(|s| s.to_string()).collect();
	all.extend(body.iter().map(|s| s.to_string()));
	format!("{}\n", all.join("\n"))
}

#[test]
fn a_farming_loop_line_is_an_error_that_names_gathering_areas_and_a_bare_loop_still_compiles() {
	let errors = |body: &[&str]| compile_with(&[("test.guide", &src(body))], &fixture_data(), Some("test")).errors.join("\n");
	let e = errors(&["  loop Elwynn Forest lvl 6 lap 300 gain 2.5 r 60 at 40,40 45,45", "  skill Mining 65"]);
	assert!(e.contains("`loop <zone> …` farming loops are gone"), "{e}");
	assert!(e.contains("area <zone>"), "{e}");
	assert_eq!(errors(&["  loop", "  goto 40,40", "  goto 45,45", "  kill 299 x5"]), "");
}
