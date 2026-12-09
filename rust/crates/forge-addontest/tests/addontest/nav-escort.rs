//! The arrow during an escort (#5009; addon/Polestar/Core/Engine.lua Own.escortAim, addon/Polestar/Nav/Escort.lua,
//! addon/Polestar/Nav/Arrow.lua mode "escort"). Seen in game on Free at Last (Ashenvale & Thousand Needles, Horde):
//! with Lakota Windsong walking, the arrow read "Cross the bridge to Darkcloud Pinnacle", a travel leg, and said
//! nothing of the escort. Now the arrow says "Escort Lakota Windsong" with the follow glyph and points at where the
//! walk ends (the quest's event objective in the quest database), the route's leg under it; while she is in sight
//! (her nameplate, the target, the mouseover or a soft target: the client gives no NPC's position) it stops
//! pointing and says to stay with her, with the yards left; done, it is the hand-in again; failed, it leads back to
//! her with the respawn note. Real addon (Core, Nav), stub world.
//!
//! The map is 4000 yd across: a map percent is 40 yd.

use forge_addontest::{emitted, questdb::ADD_RECORDS_LUA, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1441, { name = "Thousand Needles", c = 1, left = 2000, right = -2000, top = 2000, bottom = -2000 })
w.moveTo(1441, 38, 27)
w.level = 29
w.titles[4904] = "Free at Last"
FAILED = {}
function C_QuestLog.IsFailed(q) return FAILED[q] == true end
"#;

const GUIDE: &str = r#"
Polestar.RegisterGuide({ id = "test/lakota", pack = "test", title = "Lakota", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Escort Lakota Windsong", goals = {
		{ t = "accept", quest = 4904, title = "Free at Last", npc = 10646, npcName = "Lakota Windsong", map = 1441, x = 37.95, y = 26.45, escort = true },
		{ t = "complete", quest = 4904, title = "Free at Last", escort = true, objs = { { text = "Escort Lakota Windsong from the Darkcloud Pinnacle.", count = 1 } } },
	} },
	{ title = "Thalia Amberhide", goals = {
		{ t = "turnin", quest = 4904, title = "Free at Last", npc = 10645, npcName = "Thalia Amberhide", map = 1441, x = 45.96, y = 51.54 },
	} },
	{ title = "Later", goals = { { t = "level", level = 99 } } },
} })
"#;

// The quest database's Free at Last: one event objective, its place (live frame) where the walk ends.
const QUESTDB: &str = r#"
AddRecords("quests", { [4904] = { "Free at Last", 29, 25, nil, nil, nil, nil, nil, nil, nil, nil, { 4, 1 }, nil, { 1441, 1, 45.5, 50 } } })
Polestar.QuestDB.SetMeta({})
"#;

const HELPERS: &str = r#"
E, Nav, w = Polestar.Engine, Polestar.Nav, stub.world
A = Nav.arrow
LAKOTA = w.npcGUID(10646)
function UnitIsVisible(u) return w.units[u] ~= nil end
function UnitSex(u) return w.units[u] == LAKOTA and 3 or nil end
function flush() stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.3) end
function shown(fs) return fs:IsShown() and fs:GetText() or false end
function arrow()
	local wp = E.GetWaypoint()
	return {
		mode = A.GetMode() or false, dist = shown(A.distText), label = shown(A.labelText), eta = shown(A.etaText),
		glyph = A.legIcon:IsShown() and tostring(A.legIcon:GetTexture()) or false,
		wp = wp and { at = wp.stepIndex .. ":" .. wp.goalIndex, label = wp.label, escort = wp.escort or false, x = wp.x, y = wp.y, warning = wp.warning or false } or false,
	}
end
function take() w.accept(4904, { { type = "event", required = 1, fulfilled = 0, text = "Escort Lakota Windsong from the Darkcloud Pinnacle." } }); flush() end
stub.login(); flush()
Polestar.Set("nav.navRouting", false)
"#;

fn run(questdb: bool, script: &str) -> Value {
	run_guide(GUIDE, questdb, script)
}

fn run_guide(guide: &str, questdb: bool, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), r#"PolestarDB = { schema = 1, settings = { behavior = { autoAccept = false } } }; PolestarCharDB = { schema = 1, guide = "test/lakota" }"#.into())],
		script: [TEST_PACK, TEST_SOURCE, ADD_RECORDS_LUA, guide, if questdb { QUESTDB } else { "" }, HELPERS, script].join("\n"),
		..Default::default()
	})
	.remove(0)
}

fn says(v: &Value, key: &str, text: &str) -> bool {
	v[key].as_str().is_some_and(|s| s.contains(text))
}

#[test]
fn out_of_sight_the_arrow_says_escort_lakota_with_the_follow_glyph_and_points_where_the_walk_ends() {
	let out = run(true, r#"take(); emit(arrow())"#);
	assert_eq!(out["wp"], json!({ "at": "1:2", "label": "Escort Lakota Windsong", "escort": 10646, "x": 45.5, "y": 50, "warning": false }), "{out}");
	assert_eq!(out["mode"], "travel", "{out}");
	assert!(says(&out, "label", "icon-group") && says(&out, "label", " Escort Lakota Windsong"), "the follow glyph before the escort: {out}");
	assert!(out["dist"].as_str().is_some_and(|d| d.ends_with("yd")), "a distance to the end point: {out}");
}

#[test]
fn without_the_quest_database_it_points_at_the_escort_s_start_still_saying_whom() {
	let out = run(false, r#"take(); emit(arrow())"#);
	assert_eq!(out["wp"]["label"], "Escort Lakota Windsong", "{out}");
	assert_eq!(out["wp"]["escort"], 10646, "{out}");
	assert_eq!((out["wp"]["x"].as_f64(), out["wp"]["y"].as_f64()), (Some(37.95), Some(26.45)), "{out}");
}

#[test]
fn a_route_leg_stays_as_the_line_under_the_escort() {
	let out = run(
		true,
		r#"take()
		local T = Nav.travel
		T.Active = function() return true end
		T.CurrentLabel = function() return "Cross the bridge to Darkcloud Pinnacle" end
		T.version = T.version + 1
		stub.advance(0.3)
		emit(arrow())"#,
	);
	let label = out["label"].as_str().unwrap_or_default();
	let lines: Vec<&str> = label.split('\n').collect();
	assert_eq!(lines.len(), 2, "{out}");
	assert!(lines[0].ends_with(" Escort Lakota Windsong") && lines[0].contains("icon-group"), "{out}");
	assert_eq!(lines[1], "Cross the bridge to Darkcloud Pinnacle", "{out}");
}

#[test]
fn in_sight_by_target_alone_the_arrow_stops_pointing_and_says_stay_with_her_and_how_far_is_left() {
	// Nameplates off: no NAME_PLATE_UNIT_ADDED at all; the target is enough.
	let out = run(
		true,
		r#"take()
		local r = { arrow() }
		stub.advance(2) -- out of sight since it was taken: that holds its two seconds
		w.units.target = LAKOTA; stub.fire("PLAYER_TARGET_CHANGED"); stub.advance(0.3)
		r[2] = arrow()
		emit(r)"#,
	);
	assert_eq!(out[0]["mode"], "travel", "{}", out[0]);
	let near = &out[1];
	assert_eq!(near["mode"], "escort", "{near}");
	assert_eq!(near["dist"], "Escort Lakota Windsong", "{near}");
	assert_eq!(near["label"], false, "the label gives way to the lines: {near}");
	let eta = near["eta"].as_str().unwrap_or_default();
	assert!(eta.starts_with("Stay with her\n") && eta.ends_with(" yd to go"), "{near}");
	assert!(says(near, "glyph", "icon-group"), "the follow glyph in the dial: {near}");
}

#[test]
fn out_of_sight_after_three_seconds_unseen_and_each_state_holds_two_seconds() {
	let out = run(
		true,
		r#"take()
		local r = {}
		stub.advance(2.5) -- out of sight since it was taken, held past its two seconds
		-- A mouseover: a moment, noted as it comes.
		w.units.mouseover = LAKOTA; stub.fire("UPDATE_MOUSEOVER_UNIT"); stub.advance(0.1); w.units.mouseover = nil
		stub.advance(0.2); r.seen = arrow().mode
		stub.advance(2.2); r.within = arrow().mode     -- 2.5 s unseen: still in sight
		stub.advance(1.0); r.gone = arrow().mode       -- 3.5 s unseen: out of sight
		-- Seen again at once: out of sight holds its two seconds first.
		w.units.target = LAKOTA; stub.fire("PLAYER_TARGET_CHANGED"); stub.advance(0.5); r.held = arrow().mode
		stub.advance(2.0); r.back = arrow().mode
		-- A nameplate: in sight while it shows; gone, out of sight three seconds later.
		w.units.target = nil; stub.fire("PLAYER_TARGET_CHANGED")
		w.units.nameplate3 = LAKOTA; stub.fire("NAME_PLATE_UNIT_ADDED", "nameplate3"); stub.advance(5); r.plate = arrow().mode
		w.units.nameplate3 = nil; stub.fire("NAME_PLATE_UNIT_REMOVED", "nameplate3"); stub.advance(2.5); r.plateWithin = arrow().mode
		stub.advance(1.0); r.plateGone = arrow().mode
		emit(r)"#,
	);
	assert_eq!(out, json!({ "seen": "escort", "within": "escort", "gone": "travel", "held": "travel", "back": "escort", "plate": "escort", "plateWithin": "escort", "plateGone": "travel" }));
}

#[test]
fn completed_the_arrow_is_the_hand_in_again() {
	let out = run(
		true,
		r#"take()
		w.units.target = LAKOTA; stub.fire("PLAYER_TARGET_CHANGED"); stub.advance(0.3)
		w.finish(4904); flush()
		emit(arrow())"#,
	);
	assert_eq!(out["wp"]["at"], "2:1", "{out}");
	assert_eq!(out["wp"]["escort"], false, "{out}");
	assert_eq!(out["mode"], "travel", "{out}");
	assert!(!says(&out, "label", "icon-group") && !says(&out, "label", "Escort"), "{out}");
}

#[test]
fn failed_the_arrow_leads_back_to_her_with_the_respawn_note_until_taken_again() {
	let out = run(
		true,
		r#"take()
		local r = {}
		FAILED[4904] = true; flush()
		r[1] = arrow()
		w.abandon(4904); FAILED[4904] = nil; flush()
		r[2] = arrow()
		take()
		r[3] = arrow()
		emit(r)"#,
	);
	const NOTE: &str = "If Lakota Windsong isn't there, wait for the respawn";
	for v in &out.as_array().unwrap()[..2] {
		assert_eq!(v["wp"]["at"], "1:1", "the giver: {v}");
		assert_eq!(v["wp"]["warning"], NOTE, "{v}");
		assert_eq!(v["wp"]["escort"], false, "{v}");
		assert!(says(v, "label", NOTE), "the note under the label: {v}");
	}
	assert_eq!(out[2]["wp"]["escort"], 10646, "taken again, the escort leads: {}", out[2]);
	assert_eq!(out[2]["wp"]["warning"], false, "{}", out[2]);
}

// Shacklef0rd's report (#4507): Kolkar Crag's step is Pal'juh's escort and the three attack plans among the tents.
// With the escort taken, the arrow went to the nearest plan, away from Pal'juh, and she was left to fail. While the
// escort runs, the step's other work, however near, waits: the arrow says whom to escort and leads to the walk's end.
const GUIDE_WITH_PLANS: &str = r#"
Polestar.RegisterGuide({ id = "test/lakota", pack = "test", title = "Lakota", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Escort Lakota Windsong", goals = {
		{ t = "accept", quest = 4904, title = "Free at Last", npc = 10646, npcName = "Lakota Windsong", map = 1441, x = 37.95, y = 26.45, escort = true },
		{ t = "complete", quest = 4904, title = "Free at Last", escort = true, objs = { { text = "Escort Lakota Windsong from the Darkcloud Pinnacle.", count = 1 } } },
		{ t = "interact", quest = 786, title = "Thwarting Kolkar Aggression", object = 3192, objName = "Attack Plan: Orgrimmar", oi = 3, map = 1441, x = 38.2, y = 27.1 },
		{ t = "interact", quest = 786, title = "Thwarting Kolkar Aggression", object = 3190, objName = "Attack Plan: Sen'jin Village", oi = 2, map = 1441, x = 39.0, y = 28.0 },
	} },
	{ title = "Thalia Amberhide", goals = {
		{ t = "turnin", quest = 4904, title = "Free at Last", npc = 10645, npcName = "Thalia Amberhide", map = 1441, x = 45.96, y = 51.54 },
	} },
	{ title = "Later", goals = { { t = "level", level = 99 } } },
} })
"#;

#[test]
fn with_other_work_of_the_step_nearer_the_arrow_stays_on_the_escort_4507() {
	let out = run_guide(
		GUIDE_WITH_PLANS,
		true,
		r#"w.accept(786, { { type = "object", required = 1, fulfilled = 0, text = "Attack Plan: Valley of Trials" },
			{ type = "object", required = 1, fulfilled = 0, text = "Attack Plan: Sen'jin Village" },
			{ type = "object", required = 1, fulfilled = 0, text = "Attack Plan: Orgrimmar" } }); flush()
		take(); emit(arrow())"#,
	);
	assert_eq!(out["wp"]["label"], "Escort Lakota Windsong", "not a plan 10 yd away: {out}");
	assert_eq!(out["wp"]["escort"], 10646, "{out}");
	assert_eq!((out["wp"]["x"].as_f64(), out["wp"]["y"].as_f64()), (Some(45.5), Some(50.0)), "where the walk ends: {out}");
}

// #5446: Ringo's escort (A Little Help From My Friends, 4491) taken at Spraggle Frock while the route is still on an
// earlier step (the Northern Pylon). The escort runs whatever step the route is on: the arrow says "Escort Ringo" and
// leads to where it ends, the planner walks (Engine.EscortRunning), and once it is done the arrow leaves it.
#[test]
fn an_escort_taken_ahead_of_its_step_takes_the_arrow_while_it_runs_5446() {
	let out = run(
		false,
		r#"
		Polestar.RegisterGuide({ id = "test/ringo", pack = "test", title = "Ringo", minLevel = 1, maxLevel = 60, steps = {
			{ title = "Northern Pylon", goals = { { t = "goto", map = 1441, x = 20, y = 20, text = "Northern Pylon" } } },
			{ title = "Escort Ringo", goals = {
				{ t = "accept", quest = 4491, title = "A Little Help From My Friends", npc = 9999, npcName = "Ringo", map = 1441, x = 43.7, y = 8.3, escort = true },
				{ t = "complete", quest = 4491, title = "A Little Help From My Friends", escort = true, map = 1441, x = 60, y = 30 },
			} },
			{ title = "Later", goals = { { t = "level", level = 99 } } },
		} })
		E.SetGuide("test/ringo"); flush()
		local r = { before = { live = E.GetLiveStep(), running = E.EscortRunning(), wp = arrow().wp } }
		w.accept(4491, { { type = "event", required = 1, fulfilled = 0, text = "Escort Ringo" } }); flush()
		r.taken = { live = E.GetLiveStep(), running = E.EscortRunning(), wp = arrow().wp }
		w.finish(4491); flush()
		r.done = { running = E.EscortRunning(), wp = arrow().wp }
		emit(r)"#,
	);
	assert_eq!(out["before"]["live"], 1, "{out}");
	assert_eq!(out["before"]["running"], false, "{out}");
	assert_eq!(out["before"]["wp"]["at"], "1:1", "{out}");
	assert_eq!(out["taken"]["live"], 1, "the route still on the Northern Pylon: {out}");
	assert_eq!(out["taken"]["running"], true, "the planner walks: {out}");
	assert_eq!(out["taken"]["wp"]["at"], "2:2", "{out}");
	assert_eq!(out["taken"]["wp"]["label"], "Escort Ringo", "{out}");
	assert_eq!(out["taken"]["wp"]["escort"], 9999, "{out}");
	assert_eq!((out["taken"]["wp"]["x"].as_f64(), out["taken"]["wp"]["y"].as_f64()), (Some(60.0), Some(30.0)), "{out}");
	assert_eq!(out["done"]["running"], false, "{out}");
	assert!(!out["done"]["wp"]["escort"].as_bool().unwrap_or(false) && out["done"]["wp"]["escort"].as_i64().is_none(), "back to the route's own work: {out}");
}

// #5446's guide: Ringo's escort two steps on from the Northern Pylon, where the route is.
const RINGO: &str = r#"
Polestar.RegisterGuide({ id = "test/ringo", pack = "test", title = "Ringo", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Northern Pylon", goals = { { t = "goto", map = 1441, x = 20, y = 20, text = "Northern Pylon" } } },
	{ title = "Escort Ringo", goals = {
		{ t = "accept", quest = 4491, title = "A Little Help From My Friends", npc = 9999, npcName = "Ringo", map = 1441, x = 43.7, y = 8.3, escort = true },
		{ t = "complete", quest = 4491, title = "A Little Help From My Friends", escort = true, map = 1441, x = 60, y = 30 },
	} },
	{ title = "Later", goals = { { t = "level", level = 99 } } },
} })
RINGO_OBJ = { { type = "event", required = 1, fulfilled = 0, text = "Escort Ringo" } }
"#;

// An escort sitting in the log ahead of its step that isn't under way (in the log with no accept seen this session:
// one that starts later from gossip, or one left) holds nothing: the arrow stays on the route's step and the planner
// may ride. After a /reload mid-escort, it runs again once its NPC is in sight (Escort.HOLD seconds on).
#[test]
fn an_escort_in_the_log_ahead_of_its_step_runs_only_while_under_way_or_its_npc_is_in_sight_5446() {
	let out = run(
		false,
		&[
			RINGO,
			r#"E.SetGuide("test/ringo"); flush()
		w.onQuest(4491, RINGO_OBJ); flush()
		local r = { stale = { running = E.EscortRunning(), wp = arrow().wp } }
		w.units.target = w.npcGUID(9999); stub.fire("PLAYER_TARGET_CHANGED"); stub.advance(2.5); flush()
		r.seen = { running = E.EscortRunning(), wp = arrow().wp }
		emit(r)"#,
		]
		.join("\n"),
	);
	assert_eq!(out["stale"]["running"], false, "{out}");
	assert_eq!(out["stale"]["wp"]["at"], "1:1", "the route's own step: {out}");
	assert_eq!(out["seen"]["running"], true, "Ringo in sight: {out}");
	assert_eq!(out["seen"]["wp"]["escort"], 9999, "{out}");
}

// One taken now runs; it lets go once ESCORT_CAP has passed (15 minutes, the quest having no time limit of its own),
// and at once when the escort fails.
#[test]
fn an_escort_taken_ahead_of_its_step_lets_go_after_the_cap_or_on_failure_5446() {
	let out = run(
		false,
		&[
			RINGO,
			r#"E.SetGuide("test/ringo"); flush()
		w.accept(4491, RINGO_OBJ); flush()
		local r = { taken = E.EscortRunning() }
		stub.advance(901); flush()
		r.capped = { running = E.EscortRunning(), wp = arrow().wp }
		stub.fire("QUEST_ACCEPTED", 4491); flush()
		r.again = E.EscortRunning()
		FAILED[4491] = true; flush()
		r.failed = E.EscortRunning()
		emit(r)"#,
		]
		.join("\n"),
	);
	assert_eq!(out["taken"], true, "{out}");
	assert_eq!(out["capped"]["running"], false, "{out}");
	assert_eq!(out["capped"]["wp"]["at"], "1:1", "back to the route's step: {out}");
	assert_eq!(out["again"], true, "taken again: {out}");
	assert_eq!(out["failed"], false, "{out}");
}
