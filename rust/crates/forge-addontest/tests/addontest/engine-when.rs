//! Conditions checked during play (`when` on a step, addon/Polestar/Core/Engine.lua): a step applies only while
//! its predicates hold, checked on the live state until the route moves past the step; from then on the outcome
//! is stored (CharState().when), so a passed step never comes back when the condition changes, and a reload
//! keeps it. Real Core manifest, stub world (a level 1 Human Warrior in Elwynn Forest).

use forge_addontest::{emitted, lua_value, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
w.titles[783] = "A Threat Within"; w.titles[7] = "Kobold Camp Cleanup"
"#;

// Step 2 is the conditional one: a trainer visit between taking and handing in A Threat Within. `when` is Lua
// for step 2's predicates.
const GUIDE: &str = r#"
Polestar.RegisterGuide({
	id = "test/when", pack = "test", title = "When", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Trainer", when = ${when}, goals = {
			{ t = "train", npc = 911, npcName = "Llane Beshere" },
		} },
		{ title = "Marshal McBride", goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})
"#;

fn guide(when: &str) -> String {
	GUIDE.replace("${when}", when)
}

const HELPERS: &str = r#"
E = Polestar.Engine
function flush() stub.advance(0.25) end
-- The live step and step 2's status.
function state() local v = E.GetStepView(2); return { live = E.GetLiveStep(), status = v.status } end
"#;

const DEFAULT_SAVED: &str = r#"PolestarCharDB = { schema = 1, guide = "test/when" }"#;

fn core() -> Addon {
	Addon::files("Polestar", &["Core/Core.xml"])
}

// `login` runs right after PLAYER_LOGIN; the quest log is read (QUEST_LOG_UPDATE) after it.
fn run(when: &str, before: &str, saved: Option<&str>, login: &str, script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![core()],
		saved: vec![("Polestar".into(), saved.unwrap_or(DEFAULT_SAVED).into())],
		script: [TEST_PACK, TEST_SOURCE, &guide(when), HELPERS, "stub.login()", login, r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, script].join("\n"),
		..Default::default()
	})
}

// The player has taken A Threat Within: step 2 or 3 is the live step.
const TAKEN: &str = "w.onQuest(783, {})";

const WHEN_BEFORE: &str = r#"
			WHEN = { { k = "level", op = ">=", n = 1 } }"#;

#[test]
fn a_step_applies_while_its_when_holds_and_is_passed_stored_as_skipped_once_it_does_not() {
	let out = run(
		r#"{ { k = "level", op = "<", n = 3 } }"#,
		TAKEN,
		None,
		"",
		r#"
			emit(state())
			stub.world.setLevel(3); flush()
			emit(state())
		"#,
	);
	assert_eq!(out[0], json!({ "live": 2, "status": "current" }));
	assert_eq!(out[1], json!({ "live": 3, "status": "skipped" }));
}

#[test]
fn once_the_route_has_moved_past_a_step_its_outcome_is_stored_a_failed_when_never_brings_the_step_back_and_a_reload_keeps_it() {
	let out = run(
		r#"{ { k = "has", item = 159, n = 1, neg = true } }"#,
		&format!("{TAKEN}; w.addItem(159, 1)"),
		None,
		"",
		r#"
			emit(state())
			stub.world.addItem(159, -1); flush()
			emit(state())
			stub.fire("PLAYER_LOGOUT")
			emit({ skipped = PolestarCharDB.skipped, when = PolestarCharDB.when })
		"#,
	);
	assert_eq!(out[0], json!({ "live": 3, "status": "skipped" }));
	// Without the stored outcome the water used up would pull the guide back to step 2.
	assert_eq!(out[1], json!({ "live": 3, "status": "skipped" }));
	assert_eq!(out[2], json!({ "skipped": { "test/when": { "2": true } }, "when": {} }));

	let saved = format!("PolestarCharDB = {}", lua_value(&json!({ "schema": 1, "guide": "test/when", "skipped": { "test/when": { "2": true } } })));
	let reloaded = run(r#"{ { k = "has", item = 159, n = 1, neg = true } }"#, TAKEN, Some(&saved), "", "emit(state())");
	assert_eq!(reloaded[0], json!({ "live": 3, "status": "skipped" }));
}

#[test]
fn nothing_is_stored_before_the_quest_log_can_be_read_a_step_whose_when_reads_the_log_is_decided_once_it_can() {
	// Step 1's accept checked off by hand (which never stands for the quest log, #739); 783 shows in the log
	// only with QUEST_LOG_UPDATE.
	let saved = format!("PolestarCharDB = {}", lua_value(&json!({ "schema": 1, "guide": "test/when", "manual": { "test/when": { "1:1": true } } })));
	let out = run(
		r#"{ { k = "onquest", q = { 783 } } }"#,
		"",
		Some(&saved),
		"stub.advance(0.25); emit(state()); stub.world.onQuest(783, {})",
		r#"
			emit(state())
			stub.fire("PLAYER_LOGOUT")
			emit({ skipped = PolestarCharDB.skipped, when = PolestarCharDB.when })
		"#,
	);
	assert_eq!(out[0], json!({ "live": 1, "status": "na" }), "the tick alone keeps the guide at Willem");
	assert_eq!(out[1], json!({ "live": 2, "status": "current" }));
	assert_eq!(out[2], json!({ "skipped": {}, "when": {} }));
}

#[test]
fn a_step_stored_off_can_be_unskipped_and_then_applies_whatever_its_when() {
	let out = run(
		r#"{ { k = "level", op = "<", n = 3 } }"#,
		&format!("{TAKEN}; w.setLevel(3)"),
		None,
		"",
		r#"
			emit(state())
			E.Unskip(2); flush()
			emit(state())
			emit(PolestarCharDB.when)
		"#,
	);
	assert_eq!(out[0], json!({ "live": 3, "status": "skipped" }));
	assert_eq!(out[1], json!({ "live": 2, "status": "current" }));
	assert_eq!(out[2], json!({ "test/when": { "2": true } }));
}

#[test]
fn a_step_that_applied_stays_applied_once_passed_and_resetprogress_forgets_the_stored_outcomes() {
	let out = run(
		r#"{ { k = "level", op = "<", n = 3 } }"#,
		TAKEN,
		None,
		"",
		r#"
			stub.world.trainer(911); stub.world.learnSpell(100); flush(); stub.world.close(); flush()
			local a = state()
			stub.world.setLevel(5); flush()
			local b = state()
			E.ResetProgress(); flush()
			emit(a); emit(b); emit(state())
		"#,
	);
	assert_eq!(out[0], json!({ "live": 3, "status": "done" }));
	assert_eq!(out[1], json!({ "live": 3, "status": "done" }));
	// Reset, the route is placed again: at level 5 the step no longer applies.
	assert_eq!(out[2], json!({ "live": 3, "status": "skipped" }));
}

#[test]
fn quest_predicates_onquest_any_of_complete_turnedin_and_their_negations() {
	let out = run(
		"WHEN",
		&format!("{TAKEN}{WHEN_BEFORE}"),
		None,
		"",
		r#"
			local G = Polestar.Guides.Get("test/when")
			local w = stub.world
			local out = {}
			local function check(label, preds) PolestarCharDB.when["test/when"] = nil; G.steps[2].when = preds; flush(); out[#out + 1] = label .. "=" .. E.GetStepView(2).status end
			check("onquest 7,783", { { k = "onquest", q = { 7, 783 } } })
			check("onquest 7", { { k = "onquest", q = { 7 } } })
			check("!onquest 7", { { k = "onquest", q = { 7 }, neg = true } })
			check("complete 783", { { k = "complete", q = 783 } })
			check("!complete 783", { { k = "complete", q = 783, neg = true } })
			check("turnedin 776", { { k = "turnedin", q = 776 } })
			w.complete({ 776 })
			check("turnedin 776 done", { { k = "turnedin", q = 776 } })
			check("!turnedin 776 done", { { k = "turnedin", q = 776, neg = true } })
			emit(out)
		"#,
	);
	assert_eq!(
		out[0],
		json!(["onquest 7,783=current", "onquest 7=na", "!onquest 7=current", "complete 783=current", "!complete 783=na", "turnedin 776=na", "turnedin 776 done=current", "!turnedin 776 done=na"])
	);
}

// #2350 (Redridge's Magistrate Solomon hand-ins, `when group 169` + `when complete 169`): the route passed the
// hand-in step while the Wanted quest was in the log but not done yet, and stored the failed `complete` as skipped,
// so once the elite was dead the hand-in never came back. A `complete` that fails on a quest the player carries is
// their own work under way: it is checked again, never stored, so the step comes back the moment the quest is done.
// One whose quest is not in the log is stored as any failed `when` is.
#[test]
fn a_failed_complete_on_a_quest_the_player_carries_is_checked_again_and_its_step_comes_back_once_it_is_done() {
	let out = run(
		r#"{ { k = "complete", q = 783 } }"#,
		"w.onQuest(783, { { required = 1, fulfilled = 0 } })",
		None,
		"",
		r#"
			emit(state())
			stub.fire("PLAYER_LOGOUT")
			emit({ skipped = PolestarCharDB.skipped })
			stub.world.progress(783, 1, 1); flush()
			emit(state())
		"#,
	);
	assert_eq!(out[0], json!({ "live": 3, "status": "na" }), "passed while 783 is not done");
	assert_eq!(out[1], json!({ "skipped": {} }), "nothing stored");
	assert_eq!(out[2], json!({ "live": 2, "status": "current" }), "783 done: the step is back");

	// Not in the log (its accept skipped): stored as skipped, as any failed `when` is.
	let saved = format!("PolestarCharDB = {}", lua_value(&json!({ "schema": 1, "guide": "test/when", "skipped": { "test/when": { "1": true } } })));
	let off = run(
		r#"{ { k = "complete", q = 783 } }"#,
		"",
		Some(&saved),
		"",
		r#"
			emit(state())
			stub.fire("PLAYER_LOGOUT")
			emit({ skipped = PolestarCharDB.skipped })
		"#,
	);
	assert_eq!(off[0]["status"], "skipped", "{}", off[0]);
	assert_eq!(off[1], json!({ "skipped": { "test/when": [true, true] } }));
}

#[test]
fn available_not_taken_or_done_the_level_reached_prerequisites_done_and_nothing_that_closes_it_taken() {
	let out = run(
		"WHEN",
		&format!("{TAKEN}{WHEN_BEFORE}"),
		None,
		"",
		r#"
			local G = Polestar.Guides.Get("test/when")
			local w = stub.world
			local out = {}
			local function check(label, pred) pred.k = "available"; PolestarCharDB.when["test/when"] = nil; G.steps[2].when = { pred }; flush(); out[#out + 1] = label .. "=" .. E.GetStepView(2).status end
			check("free", { q = 60 })
			check("in log", { q = 783 })
			check("level 4", { q = 60, minLevel = 4 })
			check("pre 33", { q = 60, pre = { 33 } })
			check("preAll 33,34", { q = 60, preAll = { 33, 34 } })
			w.complete({ 33 })
			check("pre 33 done", { q = 60, pre = { 33 } })
			check("preAll 33,34 one done", { q = 60, preAll = { 33, 34 } })
			check("closedBy 783", { q = 60, closedBy = { 783 } })
			check("!available free", { q = 60, neg = true })
			emit(out)
		"#,
	);
	assert_eq!(out[0], json!(["free=current", "in log=na", "level 4=na", "pre 33=na", "preAll 33,34=na", "pre 33 done=current", "preAll 33,34 one done=na", "closedBy 783=na", "!available free=na"]));
}

#[test]
fn zone_subzone_and_bound_read_the_area_name_in_the_client_s_language_else_the_name_the_guide_wrote() {
	let before = TAKEN.to_string()
		+ WHEN_BEFORE
		+ r#"
			C_Map.GetAreaInfo = function(id) return ({ [12] = "Forêt d'Elwynn", [87] = "Comté-de-l'Or" })[id] end
			w.setZone("Forêt d'Elwynn", "Comté-de-l'Or"); w.bind("Comté-de-l'Or")"#;
	let out = run(
		"WHEN",
		&before,
		None,
		"",
		r#"
			local G = Polestar.Guides.Get("test/when")
			local out = {}
			local function check(label, pred) PolestarCharDB.when["test/when"] = nil; G.steps[2].when = { pred }; flush(); out[#out + 1] = label .. "=" .. E.GetStepView(2).status end
			check("zone area", { k = "zone", name = "Elwynn Forest", area = 12 })
			check("zone name", { k = "zone", name = "Forêt d'Elwynn" })
			check("zone other", { k = "zone", name = "Westfall" })
			check("!zone other", { k = "zone", name = "Westfall", neg = true })
			check("subzone area", { k = "subzone", name = "Goldshire", area = 87 })
			check("subzone is not the zone", { k = "subzone", name = "Elwynn Forest", area = 12 })
			check("bound area", { k = "bound", name = "Goldshire", area = 87 })
			check("!bound area", { k = "bound", name = "Goldshire", area = 87, neg = true })
			emit(out)
		"#,
	);
	assert_eq!(
		out[0],
		json!(["zone area=current", "zone name=current", "zone other=na", "!zone other=current", "subzone area=current", "subzone is not the zone=na", "bound area=current", "!bound area=na"])
	);
}

#[test]
fn taxi_holds_for_a_flight_path_the_character_knows_by_its_node_else_by_its_name() {
	let out = run(
		"WHEN",
		&format!("{TAKEN}{WHEN_BEFORE}"),
		None,
		"",
		r#"
			local G = Polestar.Guides.Get("test/when")
			local flags = Polestar.CharState().flags
			local out = {}
			local function check(label, pred) PolestarCharDB.when["test/when"] = nil; G.steps[2].when = { pred }; flush(); out[#out + 1] = label .. "=" .. E.GetStepView(2).status end
			check("node not known", { k = "taxi", name = "Ironforge", node = 6 })
			check("!node not known", { k = "taxi", name = "Ironforge", node = 6, neg = true })
			flags.taxi = { [6] = true }
			check("node known", { k = "taxi", name = "Ironforge", node = 6 })
			check("!node known", { k = "taxi", name = "Ironforge", node = 6, neg = true })
			check("name not known", { k = "taxi", name = "Thelsamar" })
			flags.fp = { ["Thelsamar, Loch Modan"] = true }
			check("name known", { k = "taxi", name = "Thelsamar" })
			emit(out)
		"#,
	);
	assert_eq!(out[0], json!(["node not known=na", "!node not known=current", "node known=current", "!node known=na", "name not known=na", "name known=current"]));
}

// The client's group calls over two globals: STUB_PARTY the players of the party, the character among them (0
// alone); STUB_RAID whether it is a raid.
const GROUP_API: &str = r#"
	STUB_PARTY, STUB_RAID = 0, false
	IsInGroup = function() return STUB_PARTY > 0 end
	IsInRaid = function() return STUB_RAID end
	GetNumGroupMembers = function() return STUB_PARTY end"#;

/// `when` on step 2, the character in a party of `party` players (0 alone) or in a raid from the login on;
/// `script` runs once the quest log is read. Step 2's status then: "current" (it applies), "skipped" (the
/// route passed it and the outcome is stored), "na" (its `when` fails, nothing stored yet).
fn party_status(when: &str, party: u8, raid: bool, script: &str) -> String {
	let login = format!("{GROUP_API}\nSTUB_PARTY, STUB_RAID = {party}, {raid}");
	let out = run(
		when,
		&format!("{TAKEN}{WHEN_BEFORE}"),
		None,
		&login,
		&format!(
			"{script}
			emit(E.GetStepView(2).status)"
		),
	);
	out[0].as_str().unwrap().to_owned()
}

#[test]
fn party_holds_in_a_party_of_the_size_or_more_never_alone_or_in_a_raid_is_read_again_when_the_roster_moves_and_stays_passed() {
	const ANY: &str = r#"{ { k = "party" } }"#;
	const THREE: &str = r#"{ { k = "party", n = 3 } }"#;
	const NOT_ANY: &str = r#"{ { k = "party", neg = true } }"#;
	const NOT_THREE: &str = r#"{ { k = "party", n = 3, neg = true } }"#;
	const JOIN2: &str = "STUB_PARTY = 2; stub.fire(\"GROUP_ROSTER_UPDATE\"); flush()";
	const JOIN3: &str = "STUB_PARTY = 3; stub.fire(\"GROUP_ROSTER_UPDATE\"); flush()";
	const TO_RAID: &str = "STUB_RAID = true; stub.fire(\"GROUP_ROSTER_UPDATE\"); flush()";
	const LEFT: &str = "STUB_PARTY = 0; stub.fire(\"GROUP_LEFT\"); flush()";
	// Each story is its own run: the party is as written from the login on, then `script`.
	let story = |label: &str, when: &str, party: u8, raid: bool, script: &str| format!("{label}={}", party_status(when, party, raid, script));
	assert_eq!(
		[
			// Any party; a raid is none.
			story("alone", ANY, 0, false, ""),
			story("a party of two", ANY, 2, false, ""),
			story("a party of five", ANY, 5, false, ""),
			story("a raid of five", ANY, 5, true, ""),
			// A size: that many players or more.
			story("three asked, a party of two", THREE, 2, false, ""),
			story("three asked, a party of three", THREE, 3, false, ""),
			story("three asked, a raid of five", THREE, 5, true, ""),
			// The way alone.
			story("not in a party, alone", NOT_ANY, 0, false, ""),
			story("not in a party, a party of two", NOT_ANY, 2, false, ""),
			story("not in a party, a raid", NOT_ANY, 5, true, ""),
			story("fewer than three, a party of two", NOT_THREE, 2, false, ""),
			story("fewer than three, a party of three", NOT_THREE, 3, false, ""),
			story("fewer than three, alone", NOT_THREE, 0, false, ""),
			// The roster moves once the route is on the step: looked at again, and a step whose `when` no longer
			// holds is passed.
			story("a party of two, then a raid", ANY, 2, false, TO_RAID),
			story("a party of two, then the party left", ANY, 2, false, LEFT),
			story("not in a party, then a party of two", NOT_ANY, 0, false, JOIN2),
			// Passed while alone, it stays passed when the party forms later (only unskipped brings it back).
			story("alone, then a party of three", ANY, 0, false, JOIN3),
		],
		[
			"alone=skipped",
			"a party of two=current",
			"a party of five=current",
			"a raid of five=skipped",
			"three asked, a party of two=skipped",
			"three asked, a party of three=current",
			"three asked, a raid of five=skipped",
			"not in a party, alone=current",
			"not in a party, a party of two=skipped",
			"not in a party, a raid=current",
			"fewer than three, a party of two=current",
			"fewer than three, a party of three=skipped",
			"fewer than three, alone=current",
			"a party of two, then a raid=skipped",
			"a party of two, then the party left=skipped",
			"not in a party, then a party of two=skipped",
			"alone, then a party of three=skipped"
		]
	);
}

#[test]
fn the_roster_events_are_listened_to_only_while_a_tab_s_guide_asks_about_a_party() {
	// The group's roster moves nothing for a guide that never reads it (the Party module's own rule: with both
	// party features off, nothing listens to the roster).
	let script = r#"
		local function registered()
			local out = {}
			for _, ev in ipairs({ "GROUP_ROSTER_UPDATE", "GROUP_LEFT" }) do
				for _, f in ipairs(stub.frames) do
					if f.events and f.events[ev] then out[#out + 1] = ev break end
				end
			end
			return out
		end
		-- The names joined: an empty Lua table comes back as an empty object, not a list.
		emit(table.concat(registered(), " "))
		E.CloseTab(1); flush()
		emit(table.concat(registered(), " "))
	"#;
	let party = run(r#"{ { k = "party" } }"#, TAKEN, None, "", script);
	let level = run(r#"{ { k = "level", op = ">=", n = 1 } }"#, TAKEN, None, "", script);
	assert_eq!(party[0], json!("GROUP_ROSTER_UPDATE GROUP_LEFT"), "a guide with `when party`: {}", party[0]);
	assert_eq!(party[1], json!(""), "its tab closed: {}", party[1]);
	assert_eq!(level[0], json!(""), "a guide that never reads the roster: {}", level[0]);
}

#[test]
fn a_turn_in_whose_only_accept_sits_in_a_step_passed_by_its_when_goes_with_it() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![core()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/side" }"#.into())],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			r#"Polestar.RegisterGuide({
	id = "test/side", pack = "test", title = "Side", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Side quest", when = { { k = "level", op = ">=", n = 5 } }, goals = {
			{ t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
			{ t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})"#,
			HELPERS,
			r#"stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
local v = E.GetStepView(2)
emit({ live = E.GetLiveStep(), turnin = v.goals[2].status })
"#,
		]
		.join("\n"),
		..Default::default()
	});
	assert_eq!(out[0], json!({ "live": 2, "turnin": "na" }));
}

#[test]
fn a_guide_with_a_malformed_when_is_refused() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![core()],
		script: r#"
local V = Polestar.Guides.Validate
local function step(when) return { id = "test/x", title = "X", steps = { { when = when, goals = { { t = "level", level = 2 } } } } } end
emit({
	ok = V(step({ { k = "level", op = "<", n = 3 }, { k = "onquest", q = { 7 } }, { k = "has", item = 159 }, { k = "zone", name = "Elwynn Forest" }, { k = "dungeon", name = "Ragefire Chasm", map = 389 }, { k = "dungeon", name = "Ragefire Chasmm" }, { k = "taxi", name = "Ironforge", node = 6 }, { k = "taxi", name = "Thelsamar" } })) or false,
	empty = V(step({})),
	op = V(step({ { k = "level", op = "=", n = 3 } })),
	kind = V(step({ { k = "weather", n = 3 } })),
	money = V(step({ { k = "money", n = 3 } })),
	quests = V(step({ { k = "onquest", q = 7 } })),
	place = V(step({ { k = "bound" } })),
	dungeon = V(step({ { k = "dungeon", map = 389 } })),
	dungeonMap = V(step({ { k = "dungeon", name = "Ragefire Chasm", map = "389" } })),
	taxi = V(step({ { k = "taxi", node = 6 } })),
	taxiNode = V(step({ { k = "taxi", name = "Ironforge", node = "6" } })),
})
"#
		.into(),
		..Default::default()
	});
	assert_eq!(
		out[0],
		json!({
			"ok": false,
			"empty": "step 1: bad when",
			"op": "step 1: bad when",
			"kind": "step 1: bad when",
			"money": "step 1: bad when",
			"quests": "step 1: bad when",
			"place": "step 1: bad when",
			"dungeon": "step 1: bad when",
			"dungeonMap": "step 1: bad when",
			"taxi": "step 1: bad when",
			"taxiNode": "step 1: bad when",
		})
	);
}

// #1934 (WoneX, 0.3.6): The Sacred Flame's hand-in step (`when complete 1195`) was passed while the quest was not in
// the log, so it was stored as skipped. Taken later from Zangen and the step brought back with Unskip, it applied
// "whatever its when", and the guide showed Turn in The Sacred Flame as the live step with the quest at 0/1. A hand-in
// can't be done before its quest is: an unskipped step whose `when` fails only on `complete` is not kept applying; it
// comes back once the quest is ready. Unskipped before the quest is taken, the same.
#[test]
fn an_unskipped_step_whose_when_fails_only_on_complete_waits_for_the_quest_to_be_ready_1934() {
	let saved = format!("PolestarCharDB = {}", lua_value(&json!({ "schema": 1, "guide": "test/when", "skipped": { "test/when": { "1": true } } })));
	// Whether step 2 is the live step, and its status.
	let script = |order: &str| {
		format!(
			r#"
			local function s2() local v = E.GetStepView(2); return {{ live2 = E.GetLiveStep() == 2, status = v.status }} end
			emit(s2())
			{order}
			emit(s2())
			stub.world.progress(783, 1, 1); flush()
			emit(s2())
		"#
		)
	};
	let take = r#"stub.world.onQuest(783, { { required = 1, fulfilled = 0 } }); stub.fire("QUEST_LOG_UPDATE"); flush()"#;
	for order in [format!("{take}; E.Unskip(2); flush()"), format!("E.Unskip(2); flush(); {take}")] {
		let out = run(r#"{ { k = "complete", q = 783 } }"#, "", Some(&saved), "", &script(&order));
		assert_eq!(out[0], json!({ "live2": false, "status": "skipped" }), "passed without the quest: stored as skipped");
		assert_eq!(out[1], json!({ "live2": false, "status": "na" }), "unskipped at 0/1: not the live step ({order})");
		assert_eq!(out[2], json!({ "live2": true, "status": "current" }), "the quest done: the hand-in step is back ({order})");
	}
}

// #2610 (Malifax, 0.4.0, Horde Thousand Needles): Moktar Krin's step is shown only while The Swarm Grows' second part
// is in the log (`when onquest 1146`); it hands that in and takes the third part (1147). Here step 3, `when onquest
// 783`, hands 783 in and takes 7; step 2 is elsewhere. The hand-in at the step itself, a few seconds of reading
// the follow-up's text, then the accept; and the hand-in done on the way while the route is still at step 2 (While
// you're here, or a stop at the NPC in passing). Both keep the step for the follow-up (its `when` stored as held).
const SWARM: &str = r#"Polestar.RegisterGuide({
	id = "test/swarm", pack = "test", title = "Swarm", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Elsewhere", goals = {
			{ t = "accept", quest = 33, title = "Wolves Across the Border", npc = 196, npcName = "Eagan Peltskinner", map = 1429, x = 48.9, y = 40.1 },
		} },
		{ title = "Moktar", when = { { k = "onquest", q = { 783 } } }, goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
			{ t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
		{ title = "Kobolds", goals = {
			{ t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})"#;

fn swarm(before: &str, script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}w.titles[33] = \"Wolves Across the Border\"\n{before}"),
		addons: vec![core()],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/swarm" }"#.into())],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			SWARM,
			HELPERS,
			"function state3() local v = E.GetStepView(3); return { live = E.GetLiveStep(), status = v.status } end",
			"stub.login()",
			r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#,
			script,
		]
		.join("\n"),
		..Default::default()
	})
}

#[test]
fn a_step_when_onquest_that_hands_the_quest_in_waits_for_its_follow_up_2610() {
	let out = swarm(
		"w.onQuest(783, {}); w.onQuest(33, {})",
		r#"
			emit(state3())
			stub.world.turnIn(783); flush()
			emit(state3())
			stub.advance(5)
			emit(state3())
			stub.world.accept(7, { 1 }); flush()
			emit(state3())
		"#,
	);
	assert_eq!(out[0], json!({ "live": 3, "status": "current" }));
	assert_eq!(out[1], json!({ "live": 3, "status": "current" }), "handed in, the follow-up still to take");
	assert_eq!(out[2], json!({ "live": 3, "status": "current" }), "a few seconds on, the follow-up still to take");
	assert_eq!(out[3], json!({ "live": 4, "status": "done" }), "the follow-up taken");
}

#[test]
fn a_step_when_onquest_whose_quest_is_handed_in_on_the_way_keeps_its_follow_up_2610() {
	let out = swarm(
		"w.onQuest(783, {})",
		r#"
			emit(state3())
			stub.world.turnIn(783); flush()
			emit(state3())
			stub.world.accept(33, {}); flush()
			emit(state3())
			stub.world.accept(7, { 1 }); flush()
			emit(state3())
		"#,
	);
	assert_eq!(out[0], json!({ "live": 2, "status": "upcoming" }));
	assert_eq!(out[1]["live"], json!(2), "handed in on the way: the route still at step 2: {:?}", out[1]);
	assert_eq!(out[2], json!({ "live": 3, "status": "current" }), "the route reaches Moktar: the follow-up still to take");
	assert_eq!(out[3], json!({ "live": 4, "status": "done" }), "the follow-up taken");
}

// #2847: Hillsbrad's Razormaw nests (`when onquest` Trying Times) were passed without the quest and stored as
// skipped; the window said "You skipped this step" and offered an unskip that brought back nothing, its one goal
// still for a quest not in the log. The step's `why` names the condition that fails instead.
#[test]
fn a_step_passed_because_its_quest_is_not_in_the_log_says_so_unskipped_it_still_holds_nothing_2847() {
	let g = r#"
Polestar.RegisterGuide({
	id = "test/when", pack = "test", title = "When", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Nests", when = { { k = "onquest", q = { 7 } } }, goals = {
			{ t = "collect", item = 159, itemName = "Egg", title = "Kobold Camp Cleanup", count = 1, quest = 7, oi = 1, map = 1429, x = 40, y = 40 },
		} },
		{ title = "Marshal McBride", goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
	},
})
"#;
	let script = r#"
		local function st() local v = E.GetStepView(2); return { live = E.GetLiveStep(), skipped = v.skipped, why = v.why or false } end
		local before = st()
		E.Unskip(2); flush()
		emit({ before = before, after = st() })
	"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{TAKEN}"),
		addons: vec![core()],
		saved: vec![("Polestar".into(), DEFAULT_SAVED.into())],
		script: [TEST_PACK, TEST_SOURCE, g, HELPERS, "stub.login()", r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, script].join("\n"),
		..Default::default()
	})
	.remove(0);
	let why = "Only with \u{201c}Kobold Camp Cleanup\u{201d} in your quest log";
	// #4158: the route's pass says why as the step list does.
	let passed = "Not for you: needs \u{201c}Kobold Camp Cleanup\u{201d} in your quest log";
	assert_eq!(out["before"], json!({ "live": 3, "skipped": true, "why": passed }), "passed and stored as skipped: the condition says why");
	assert_eq!(out["after"], json!({ "live": 3, "skipped": false, "why": why }), "unskipped, it still holds nothing");
}
