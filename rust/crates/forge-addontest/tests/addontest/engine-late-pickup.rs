//! A quest taken after the route passed its work (#4928, mzry): the Hinterlands guide does The Altar of Zul (2989)
//! on a first step `when onquest 2989`, for players who took it at Aerie Peak in the guide before. A player who
//! takes it later, at the Aerie Peak step that hands it in, had that step passed and stored as skipped by the route
//! (its `when` failed then, and this guide takes no accept of it). The hand-in showed at 0/1 with the arrow on the
//! giver. Now the passed step's work is a "Still to do" row once its `when` holds with the quest in the log
//! (Own.noteLatePassed), and the arrow leads from the hand-in to it (Own.behindAim), as for work an update left
//! behind. The live step never jumps back. Real Core manifest, stub world.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1425, { name = "The Hinterlands", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.race, w.faction, w.class, w.className, w.level = "Dwarf", "Alliance", "WARRIOR", "Warrior", 47
w.moveTo(1425, 10, 44)
w.titles[40] = "The Altar"
w.titles[41] = "Sludge"
"#;

// Step 2 is the altar, gated on its quest; step 4 hands it in at the giver, who is also where the player can take it
// late. Nothing in the guide accepts quest 40.
const GUIDE: &str = r#"
local H = 1425
Polestar.RegisterGuide({ id = "test/late", pack = "test", title = "Hinterlands", faction = "Alliance", minLevel = 46, maxLevel = 48, steps = {
	{ title = "Aerie Peak", goals = {
		{ t = "accept", quest = 41, title = "Sludge", npc = 5636, npcName = "Talonaxe", map = H, x = 10, y = 44 },
	} },
	{ title = "The Altar", when = { { k = "onquest", q = { 40 } } }, goals = {
		{ t = "complete", quest = 40, title = "The Altar", map = H, x = 49, y = 68.7, f = "e", objs = { { text = "Search the Altar", count = 1 } } },
	} },
	{ title = "Skulk Rock", goals = {
		{ t = "kill", target = "Sludge", count = 3, quest = 41, oi = 1, map = H, x = 30, y = 30 },
	} },
	{ title = "Aerie Peak", goals = {
		{ t = "turnin", quest = 41, title = "Sludge", npc = 5636, npcName = "Talonaxe", map = H, x = 10, y = 44 },
		{ t = "turnin", quest = 40, title = "The Altar", npc = 5636, npcName = "Talonaxe", map = H, x = 10, y = 44 },
	} },
} })
"#;

const HELPERS: &str = r#"
E = Polestar.Engine
w = stub.world
function flush() stub.advance(0.25) end
function now()
	local behind = {}
	for _, b in ipairs(E.GetBehind()) do behind[#behind + 1] = b.quest .. "@" .. b.step end
	local wp = E.GetWaypoint()
	return { live = E.GetLiveStep(), behind = table.concat(behind, " "), x = wp and wp.x or false, y = wp and wp.y or false }
end
"#;

fn run(saved: &str, login: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}\n{login}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".into(), saved.into())],
		script: [TEST_PACK, TEST_SOURCE, GUIDE, HELPERS, "stub.login()", r#"Polestar.Set("behavior.autoAccept", false)"#, r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#, script].join("\n"),
		..Default::default()
	})
	.remove(0)
}

const FRESH: &str = r#"PolestarCharDB = { schema = 1, guide = "test/late" }"#;

#[test]
fn a_quest_taken_at_its_hand_in_after_the_route_passed_its_work_leads_the_arrow_to_that_work_4928() {
	let out = run(
		FRESH,
		"",
		r#"
local r = {}
w.accept(41, { 3 }); flush()
r.passed = E.GetLiveStep()
w.finish(41); flush()
w.turnIn(41); flush()
r.before = now()
-- Taken at the hand-in step, at 0/1.
w.accept(40, { 1 }); flush(); stub.advance(1)
r.after = now()
w.finish(40); flush()
r.ready = now()
emit(r)"#,
	);
	assert_eq!(out["passed"], 3, "without quest 40 the altar step is passed: {out}");
	assert_eq!(out["before"]["behind"], "", "{out}");
	assert_eq!(out["after"]["live"], 4, "the live step never jumps back: {out}");
	assert_eq!(out["after"]["behind"], "40@2", "the altar is still to do: {out}");
	assert_eq!((out["after"]["x"].clone(), out["after"]["y"].clone()), (json!(49), json!(68.7)), "the arrow leads to the altar, not the giver: {out}");
	assert_eq!(out["ready"]["behind"], "40@4", "done: the row moves on to the hand-in, {out}");
	assert_eq!((out["ready"]["x"].clone(), out["ready"]["y"].clone()), (json!(10), json!(44)), "ready: back to the giver, {out}");
}

// The reporter's own character: the step was stored as passed (skipped, with the route's mark) before this fix and
// the quest is already in the log at login.
#[test]
fn a_character_saved_with_the_step_passed_and_the_quest_already_taken_gets_the_row_and_the_arrow_at_login_4928() {
	let saved = r#"PolestarCharDB = { schema = 1, guide = "test/late", skipped = { ["test/late"] = { [2] = true } }, whenPassed = { ["test/late"] = { [2] = true } } }"#;
	let out = run(saved, "w.complete({ 41 }); w.onQuest(40, { 1 })", "stub.advance(1); emit(now())");
	assert_eq!(out["live"], 4, "{out}");
	assert_eq!(out["behind"], "40@2", "{out}");
	assert_eq!((out["x"].clone(), out["y"].clone()), (json!(49), json!(68.7)), "{out}");
}

// A step the player skipped themselves stays theirs: no row, the arrow on the hand-in.
#[test]
fn a_step_the_player_skipped_is_not_brought_back_as_still_to_do() {
	let saved = r#"PolestarCharDB = { schema = 1, guide = "test/late", skipped = { ["test/late"] = { [2] = true } } }"#;
	let out = run(saved, "w.complete({ 41 }); w.onQuest(40, { 1 })", "stub.advance(1); emit(now())");
	assert_eq!(out["live"], 4, "{out}");
	assert_eq!(out["behind"], "", "{out}");
}

// The shipped Hinterlands guide as mzry played it (0.4.4.1): Witherbark Cages (2988, The Altar of Zul's
// prerequisite) still in the log, so the route passes the altar step with nothing to offer for it; at Aerie Peak,
// with Skulk Rock Clean-up to hand in, the player hands in Witherbark Cages and takes The Altar of Zul. Once Skulk
// Rock is handed in, the arrow leads to the altar, not to Gryphon Master Talonaxe, and the live step stays.
#[test]
fn the_hinterlands_altar_of_zul_taken_at_aerie_peak_leads_the_arrow_to_the_altar_4928() {
	const HL: &str = "forever/alliance/40-50/05-the-hinterlands";
	let dir = forge_addontest::run::addons_dir();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: r#"local w = stub.world
w.race, w.faction, w.class, w.className, w.level = "Gnome", "Alliance", "PRIEST", "Priest", 47
w.complete({ 86616, 86620 })
w.onQuest(2988, { { required = 1, fulfilled = 1 }, { required = 1, fulfilled = 1 }, { required = 1, fulfilled = 1 } })
w.onQuest(2877, { { required = 1, fulfilled = 1 }, { required = 1, fulfilled = 1 } })"#
			.to_string(),
		addons: vec![
			Addon::files("Polestar", &["Core/Core.xml"]),
			Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")),
			Addon::dir("Polestar_Guides_Alliance", dir.join("Polestar_Guides_Alliance")),
		],
		script: format!(
			r#"
E = Polestar.Engine
w = stub.world
for id, b in pairs(Polestar.MapFrames.era) do w.addMap(id, b) end
w.moveTo(1425, 9.6, 44.5)
stub.login(); stub.advance(0.25)
Polestar.Set("behavior.autoAccept", false)
E.SetGuide("{HL}"); stub.advance(0.25)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(2)
local g = E.GetGuide()
local altar, peak
for i, step in ipairs(g.steps) do
	for _, goal in ipairs(step.goals) do
		if goal.quest == 2989 and goal.t == "complete" and not altar then altar = i end
		if goal.quest == 2989 and goal.t == "turnin" and not peak then peak = i end
	end
end
local function behind()
	local t = {{}}
	for _, b in ipairs(E.GetBehind()) do t[#t + 1] = b.quest .. "@" .. b.step end
	return table.concat(t, " ")
end
local r = {{ altar = altar, peak = peak, live = E.GetLiveStep() }}
w.turnIn(2988); stub.advance(1)
w.accept(2989, {{ 1 }}, "The Altar of Zul"); stub.advance(1)
r.taken, r.behind = E.GetLiveStep(), behind()
w.turnIn(2877); stub.advance(1)
local wp = E.GetWaypoint()
r.after, r.x, r.y = E.GetLiveStep(), wp and wp.x or false, wp and wp.y or false
emit(r)"#
		),
		..Default::default()
	})
	.remove(0);
	let (altar, peak) = (out["altar"].as_i64().unwrap(), out["peak"].as_i64().unwrap());
	assert!(altar < peak, "{out}");
	assert_eq!(out["live"], peak, "the altar step passed, at Aerie Peak: {out}");
	assert_eq!(out["taken"], peak, "taken there: no jump back: {out}");
	assert_eq!(out["behind"], format!("2989@{altar}"), "the altar is still to do: {out}");
	assert_eq!(out["after"], peak, "{out}");
	assert_eq!((out["x"].clone(), out["y"].clone()), (json!(49), json!(68.7)), "the arrow leads to the altar: {out}");
}
