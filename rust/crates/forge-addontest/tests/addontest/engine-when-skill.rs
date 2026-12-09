//! `when skill` during play (addon/Polestar/Core/Engine.lua): the step applies while the character's rank in the
//! profession (Compat.GetSkillRank, by skill line, else by name) is N or more; one not learned is rank 0, so
//! `!skill X 1` is "has no X". A skill-up re-evaluates the guide (SKILL_LINES_CHANGED, CHAT_MSG_SKILL); a step
//! the route has passed keeps its stored outcome. Real Core manifest, stub world (a level 1 Human Warrior in
//! Elwynn Forest), as tests/engine-when-dungeon.rs.

use forge_addontest::{emitted, is_match, text, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.titles[783] = "A Threat Within"
w.onQuest(783, {})
"#;

// Step 2 is the conditional one, between taking and handing in A Threat Within: @WHEN@ is Lua for its
// predicates.
const GUIDE: &str = r#"
Polestar.RegisterGuide({
	id = "test/skill", pack = "test", title = "Skill", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Trainer", when = @WHEN@, goals = {
			{ t = "train", npc = 911, npcName = "Llane Beshere" },
		} },
		{ title = "Marshal McBride", goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})
"#;

const HELPERS: &str = r#"
E = Polestar.Engine
function flush() stub.advance(0.25) end
function state() local v = E.GetStepView(2); return { live = E.GetLiveStep(), status = v.status } end
"#;

const COOKING_50: &str = r#"{ { k = "skill", name = "Cooking", skillLine = 185, n = 50 } }"#;
const NO_HERBALISM: &str = r#"{ { k = "skill", name = "Herbalism", skillLine = 182, n = 1, neg = true } }"#;

fn core() -> Addon {
	Addon::files("Polestar", &["Core/Core.xml"])
}

fn run(when: &str, login: &str, script: &str) -> Vec<Value> {
	let guide = GUIDE.replace("@WHEN@", when);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![core()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/skill" }"#.into())],
		script: [TEST_PACK, TEST_SOURCE, &guide, HELPERS, "stub.login()", login, r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, script].join("\n"),
		..Default::default()
	})
}

// A rank not reached yet can still be (#2749): the passed step waits (Own.whenPending), not applying ("na"),
// instead of being stored as skipped; a negated one (`!skill`) is stored as before.
#[test]
fn when_skill_applies_at_the_rank_or_above_not_below_or_unlearned_skill_x_1_applies_while_x_is_not_learned() {
	assert_eq!(run(COOKING_50, "", "emit(state())")[0], json!({ "live": 3, "status": "na" }));
	assert_eq!(run(COOKING_50, r#"stub.world.learnSkill(185, "Cooking", 49, 75)"#, "emit(state())")[0], json!({ "live": 3, "status": "na" }));
	assert_eq!(run(COOKING_50, r#"stub.world.learnSkill(185, "Cooking", 50, 75)"#, "emit(state())")[0], json!({ "live": 2, "status": "current" }));
	assert_eq!(run(NO_HERBALISM, "", "emit(state())")[0], json!({ "live": 2, "status": "current" }));
	assert_eq!(run(NO_HERBALISM, r#"stub.world.learnSkill(182, "Herbalism", 1, 75)"#, "emit(state())")[0], json!({ "live": 3, "status": "skipped" }));
}

#[test]
fn without_a_skill_line_the_profession_is_read_by_its_name() {
	let view = &run(r#"{ { k = "skill", name = "Cooking", n = 50 } }"#, r#"stub.world.learnSkill(185, "Cooking", 60, 75)"#, "emit(state())")[0];
	assert_eq!(*view, json!({ "live": 2, "status": "current" }));
}

#[test]
fn a_skill_up_re_evaluates_the_guide_before_the_route_has_passed_the_step() {
	// Before the quest log is read nothing is stored, so step 2 is decided live.
	let out = run(COOKING_50, r#"stub.world.learnSkill(185, "Cooking", 49, 75); stub.advance(0.25); emit(state()); stub.world.skillUp(185, 50); stub.advance(0.25); emit(state())"#, "");
	assert_eq!(out[0], json!({ "live": 3, "status": "na" }));
	assert_eq!(out[1], json!({ "live": 2, "status": "current" }));
}

#[test]
fn a_step_the_route_has_passed_waits_and_once_the_rank_rises_behind_the_live_step_is_stored_without_a_jump_back() {
	let out = run(COOKING_50, r#"stub.world.learnSkill(185, "Cooking", 1, 75)"#, "emit(state()); stub.world.skillUp(185, 50); flush(); emit(state())");
	assert_eq!(out[0], json!({ "live": 3, "status": "na" }));
	assert_eq!(out[1], json!({ "live": 3, "status": "skipped" }));
}

// #2749 (Liquidor): a start camp's Camping 101 is gated `when skill <Profession> 1`. A profession learned after the
// route passed the camp never brought the step back: the failed `when skill` was stored as final. It waits now
// (Own.mayComeTrue, Own.whenPending) and, once the profession is learned behind the live step, is stored as passed
// without pulling the arrow back; its accept is a While you're here line at its giver, gone once taken.
const CAMP: &str = r#"
Polestar.RegisterGuide({
	id = "test/camp", pack = "test", title = "Camp", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Camping 101", when = { { k = "skill", name = "Mining", skillLine = 186, n = 1 } }, goals = {
			{ t = "accept", quest = 97923, title = "Camping 101: Mining", npc = 950, npcName = "Sam Sarsaparilla", map = 1429, x = 48.4, y = 42.1 },
		} },
		{ title = "Marshal McBride", goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})
"#;

#[test]
fn a_profession_learned_after_the_route_passed_its_camping_101_offers_the_pick_up_while_you_re_here_2749() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}stub.world.titles[97923] = \"Camping 101: Mining\"\n"),
		addons: vec![core()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/camp" }"#.into())],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			CAMP,
			HELPERS,
			"stub.login()",
			r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#,
			r#"
			local function now()
				local rows = {}
				for _, v in ipairs(E.GetWhileHereList()) do rows[#rows + 1] = v.hereText end
				return { live = E.GetLiveStep(), status = E.GetStepView(2).status, rows = table.concat(rows, " | ") }
			end
			stub.advance(2)
			emit(now())
			stub.world.learnSkill(186, "Mining", 1, 75)
			stub.advance(2)
			emit(now())
			stub.world.accept(97923, {}, "Camping 101: Mining")
			stub.advance(2)
			emit(now())
			"#,
		]
		.join("\n"),
		..Default::default()
	});
	assert_eq!(out[0], json!({ "live": 3, "status": "na", "rows": "" }), "no Mining: the camp's step is passed, waiting");
	assert_eq!(out[1]["live"], 3, "learning Mining never pulls the arrow back: {}", out[1]);
	assert_eq!(out[1]["rows"], "\u{201c}Camping 101: Mining\u{201d} at Sam Sarsaparilla", "{}", out[1]);
	assert_eq!(out[2]["rows"], "", "taken: the line goes, {}", out[2]);
}

// #4613 (Bagslap), #4296 (TheLombaxLegend): an Adventurer offers Camping 101 no more once its camp item is known
// (Fish Bowl from a Fishing trainer), and the step says so (`when !knows`), but a pick-up opened behind the player
// kept its While you're here line whatever the step's `when` said since: the quest she won't give. The line holds
// only while the step's `when` holds now.
#[test]
fn an_opened_camping_101_goes_from_while_you_re_here_once_its_camp_item_is_known_4613() {
	let camp = CAMP.replace(
		r#"when = { { k = "skill", name = "Mining", skillLine = 186, n = 1 } }"#,
		r#"when = { { k = "skill", name = "Mining", skillLine = 186, n = 1 }, { k = "knows", neg = true, spell = 1230161 } }"#,
	);
	assert_ne!(camp, CAMP, "the step's when takes the camp item");
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}stub.world.titles[97923] = \"Camping 101: Mining\"\n"),
		addons: vec![core()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/camp" }"#.into())],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			&camp,
			HELPERS,
			"stub.login()",
			r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#,
			r#"
			local function rows()
				local t = {}
				for _, v in ipairs(E.GetWhileHereList()) do t[#t + 1] = v.hereText end
				return table.concat(t, " | ")
			end
			stub.advance(2)
			stub.world.learnSkill(186, "Mining", 1, 75)
			stub.advance(2)
			emit(rows())
			stub.world.learnRecipe(1230161)
			stub.advance(2)
			emit(rows())
			"#,
		]
		.join("\n"),
		..Default::default()
	});
	assert_eq!(out[0], "\u{201c}Camping 101: Mining\u{201d} at Sam Sarsaparilla", "Mining learned, no camp item: offered");
	assert_eq!(out[1], "", "the camp item known: the Adventurer won't give it, so no line");
}

#[test]
fn guides_validate_takes_a_skill_predicate_with_a_name_and_rank_and_refuses_one_without() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![core()],
		script: r#"
			local V = Polestar.Guides.Validate
			local function g(pred) return { id = "t/v", pack = "test", title = "V", minLevel = 1, maxLevel = 10, steps = { { when = { pred }, goals = { { t = "note", text = "x" } } } } } end
			emit({
				ok = V(g({ k = "skill", name = "Cooking", skillLine = 185, n = 50 })) or "ok",
				byName = V(g({ k = "skill", name = "Cooking", n = 50 })) or "ok",
				noRank = V(g({ k = "skill", name = "Cooking" })) or "ok",
				noName = V(g({ k = "skill", skillLine = 185, n = 50 })) or "ok",
			})
		"#
		.into(),
		..Default::default()
	});
	let rows = &out[0];
	assert_eq!(rows["ok"], "ok");
	assert_eq!(rows["byName"], "ok");
	assert!(is_match(text(&rows["noRank"]), "bad when"));
	assert!(is_match(text(&rows["noName"]), "bad when"));
}

// #4969 (Drasi): a rank from a book (Expert Fishing, Cooking, First Aid) is a Buy step, then a Read step whose `train`
// is done once the rank is known. The Buy step's `buy` is done only while the book is in the bags, so a character who
// had read it before the guide got there was held at Buy for good. The profession guides now write `label` on the
// Read step and `when !done <label>` on the Buy step (tools/lib/professions/describe.js, bookRead): the Buy step
// applies only while the rank is still to learn.
const BOOK: &str = r#"
Polestar.RegisterGuide({
	id = "test/book", pack = "test", title = "Book", minLevel = 1, maxLevel = 60,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Buy Expert Fishing - The Bass and You", when = @WHEN@, goals = {
			{ t = "buy", item = 16083, itemName = "Expert Fishing - The Bass and You", count = 1 },
		} },
		{ title = "Read Expert Fishing - The Bass and You", label = "read-expert-fishing", goals = {
			{ t = "train", skill = "Fishing", skillLine = 356, rank = 3, rankMax = 225 },
		} },
		{ title = "Marshal McBride", goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})
"#;

const NOT_READ: &str = r#"{ { k = "done", neg = true, label = "read-expert-fishing" } }"#;

fn book(when: &str, login: &str) -> Value {
	let guide = BOOK.replace("@WHEN@", when);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![core()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/book" }"#.into())],
		script: [TEST_PACK, TEST_SOURCE, &guide, HELPERS, "stub.login()", login, r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, "emit(state())"].join("\n"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn a_rank_book_s_buy_step_passes_once_the_rank_is_known_and_holds_while_it_is_not_4969() {
	let expert = r#"stub.world.learnSkill(356, "Fishing", 150, 225)"#;
	let journeyman = r#"stub.world.learnSkill(356, "Fishing", 150, 150)"#;
	assert_eq!(book("nil", expert), json!({ "live": 2, "status": "current" }), "the report: no `when`, held at Buy with Expert known");
	assert_eq!(book(NOT_READ, expert), json!({ "live": 4, "status": "skipped" }), "Expert known: Buy and Read pass");
	assert_eq!(book(NOT_READ, journeyman), json!({ "live": 2, "status": "current" }), "Expert still to learn: buy the book");
}
