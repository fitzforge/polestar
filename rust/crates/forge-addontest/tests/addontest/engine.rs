//! Engine scenarios (addon/Polestar/Core/Engine.lua + Guides.lua + Commands.lua) against the stub world in
//! tests/lua/stub_world.lua, loading the real Core manifest.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1453, { name = "Stormwind City", c = 0, left = 3000, right = 1500, top = 1500, bottom = 500 })
w.addMap(1411, { name = "Durotar", c = 1, left = 0, right = -3000, top = 0, bottom = -3000 })
w.moveTo(1429, 48, 42)
w.titles[783] = "A Threat Within"; w.titles[7] = "Kobold Camp Cleanup"
"#;

// A Northshire-shaped route: accept -> turn in -> accept -> goto + kill -> class training (one step per class)
// -> turn in + level.
const NORTHSHIRE: &str = r#"
Polestar.RegisterGuide({
	id = "test/01-northshire", pack = "test", title = "Northshire Valley",
	faction = "Alliance", races = { "Human" }, minLevel = 1, maxLevel = 6,
	zone = 1429, next = "test/02-elwynn",
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "Marshal McBride", goals = {
			{ t = "turnin", quest = 783, title = "A Threat Within", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
			{ t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
		} },
		{ title = "Kobold camp", note = "Pull one at a time.", goals = {
			{ t = "goto", map = 1429, x = 47.6, y = 35.1, text = "Kobold camp", r = 10 },
			{ t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 47.6, y = 35.1 },
		} },
		{ title = "Warrior training", only = { classes = { "WARRIOR" } }, goals = {
			{ t = "train", npc = 911, npcName = "Llane Beshere" },
		} },
		{ title = "Mage training", only = { classes = { "MAGE" } }, goals = {
			{ t = "train", npc = 198, npcName = "Khelden Bremen" },
		} },
		{ title = "Back to the abbey", goals = {
			{ t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 },
			{ t = "note", text = "Dwarves: talk to Grelin.", only = { races = { "Dwarf" } } },
			{ t = "level", level = 5, only = { races = { "Gnome" } } },
			{ t = "level", level = 4 },
		} },
	},
})
"#;

const ELWYNN: &str = r#"
Polestar.RegisterGuide({
	id = "test/02-elwynn", pack = "test", title = "Elwynn Forest",
	faction = "Alliance", minLevel = 5, maxLevel = 12, zone = 1429,
	steps = {
		{ goals = { { t = "accept", quest = 60, title = "Kobold Candles", npc = 253, npcName = "William Pestle" } } },
		{ goals = { { t = "level", level = 12 } } },
	},
})
"#;

// Records the Engine's messages as "NAME arg" strings, in order.
const RECORDER: &str = r#"
LOG = {}
for _, m in ipairs({ "GUIDE_CHANGED", "STEP_CHANGED", "STEP_UPDATED", "WAYPOINT_CHANGED", "GUIDE_COMPLETED" }) do
	Polestar.On(m, function(a)
		local v = a
		if m == "WAYPOINT_CHANGED" then v = a and (a.stepIndex .. ":" .. a.goalIndex) or "nil" end
		LOG[#LOG + 1] = m .. " " .. tostring(v)
	end)
end
function flush() stub.advance(0.25) end
function takeLog() local l = LOG; LOG = {}; return l end
function activeTickers()
	local n = 0
	for _, t in ipairs(stub.timers) do if t.handle and not t.cancelled then n = n + 1 end end
	return n
end
E = Polestar.Engine
"#;

struct Run<'a> {
	guides: &'a str,
	before: &'a str,
	saved: Option<&'a str>,
	script: &'a str,
	login: bool,
	/// Load addon/Polestar by its TOC instead of the Core manifest alone.
	full: bool,
}

impl Default for Run<'_> {
	fn default() -> Self {
		Run { guides: NORTHSHIRE, before: "", saved: None, script: "", login: true, full: false }
	}
}

fn run(o: Run) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{}", o.before),
		addons: vec![if o.full { Addon::name("Polestar") } else { Addon::files("Polestar", &["Core/Core.xml"]) }],
		saved: o.saved.map(|s| ("Polestar".to_string(), s.to_string())).into_iter().collect(),
		login: false,
		script: [TEST_PACK, TEST_SOURCE, o.guides, RECORDER, if o.login { "stub.login()" } else { "" }, o.script].join("\n"),
	})
}

fn run1(o: Run) -> Value {
	run(o).remove(0)
}

#[test]
fn accept_objectives_and_turn_in_advance_the_steps_and_fire_messages_in_order() {
	let out = run(Run {
		script: r#"
			local w = stub.world
			w.accept(783, {}); flush()
			w.turnIn(783); flush()
			w.accept(7, { 10 }); flush()
			w.progress(7, 1, 3); flush()
			local v = E.GetStepView(3)
			local wp = E.GetWaypoint()
			w.progress(7, 1, 10); flush()
			w.trainer(911); w.learnSpell(100); flush()
			w.close()
			w.turnIn(7); flush()
			w.setLevel(4); flush()
			emit(takeLog())
			emit(v)
			emit(wp)
		"#,
		..Default::default()
	});
	let (log, view3, wp) = (&out[0], &out[1], &out[2]);
	assert_eq!(
		*log,
		json!([
			"GUIDE_CHANGED test/01-northshire",
			"STEP_CHANGED 1",
			"WAYPOINT_CHANGED 1:1",
			"STEP_CHANGED 2",
			"WAYPOINT_CHANGED 2:1",
			"STEP_UPDATED 2",
			"WAYPOINT_CHANGED 2:2",
			"STEP_CHANGED 3",
			"WAYPOINT_CHANGED 3:2",
			"STEP_UPDATED 3",
			"STEP_CHANGED 4",
			"WAYPOINT_CHANGED nil",
			"STEP_CHANGED 6",
			"WAYPOINT_CHANGED 6:1",
			"STEP_UPDATED 6",
			"WAYPOINT_CHANGED nil",
			"STEP_CHANGED nil",
			"GUIDE_COMPLETED test/01-northshire",
		])
	);
	assert_eq!(view3["status"], "current");
	assert_eq!(view3["note"], "Pull one at a time.");
	let goals: Vec<Value> = view3["goals"].as_array().unwrap().iter().map(|g| json!([g["status"], g["text"], g["verb"], g["subject"], g["subjectKind"], g["detail"], g["manual"]])).collect();
	assert_eq!(
		json!(goals),
		json!([
			["active", "Go to Kobold camp", "Go to", "Kobold camp", "place", "Elwynn Forest", false],
			["active", "Kill Kobold Vermin", "Kill", "Kobold Vermin", "npc", "for “Kobold Camp Cleanup”", false],
		])
	);
	assert_eq!(view3["goals"][1]["progress"], json!({ "cur": 3, "max": 10, "kind": "count" }));
	assert_eq!(view3["goals"][1]["quest"], 7);
	// Which objective of the quest it is (the party line reads it).
	assert_eq!(view3["goals"][1]["oi"], 1);
	assert_eq!(view3["goals"][1]["npc"], 6);
	// The camp's Go to names the step (its header): the arrow leads to the kobolds.
	assert_eq!(*wp, json!({ "map": 1429, "x": 47.6, "y": 35.1, "label": "Kill Kobold Vermin", "stepIndex": 3, "goalIndex": 2, "kind": "kill", "quest": 7, "r": 8 }));
}

#[test]
fn an_alt_with_quests_already_done_starts_at_the_first_step_that_is_not_done() {
	let out = run1(Run {
		before: "w.complete({ 783 }); w.onQuest(7, { { required = 10, fulfilled = 4 } })",
		script: r#"
			local s = {}
			for i = 1, E.GetStepCount() do s[i] = E.GetStepView(i).status end
			local done, total = E.GetProgress()
			emit({ index = E.GetStepIndex(), statuses = s, progress = E.GetStepView(3).goals[2].progress, done = done, total = total,
				log = takeLog() })
		"#,
		..Default::default()
	});
	assert_eq!(
		out,
		json!({
			"index": 3,
			"statuses": ["done", "done", "current", "upcoming", "na", "upcoming"],
			"progress": { "cur": 4, "max": 10, "kind": "count" },
			"done": 2,
			"total": 5,
			"log": ["GUIDE_CHANGED test/01-northshire", "STEP_CHANGED 3", "WAYPOINT_CHANGED 3:2"],
		})
	);
}

// A route whose second quest is offered from level 5: its accept and its turn-in wait on the level.
const LEVEL_GATED: &str = r#"
Polestar.RegisterGuide({
	id = "test/level-gated", pack = "test", title = "Level gated",
	faction = "Alliance", minLevel = 1, maxLevel = 6, zone = 1429,
	steps = {
		{ title = "Deputy Willem", goals = {
			{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 },
		} },
		{ title = "William Pestle", goals = {
			{ t = "accept", quest = 60, title = "Kobold Candles", minLevel = 5, npc = 253, npcName = "William Pestle", map = 1429, x = 43.0, y = 65.0 },
		} },
		{ title = "Back to William", goals = {
			{ t = "turnin", quest = 60, title = "Kobold Candles", npc = 253, npcName = "William Pestle", map = 1429, x = 43.0, y = 65.0 },
		} },
	},
})
"#;

#[test]
fn progress_does_not_count_a_later_step_done_while_its_quest_waits_on_the_level() {
	// #2257: a fresh character's bar counted every later step whose quests were above its level as done.
	let out = run1(Run {
		guides: LEVEL_GATED,
		before: "w.level = 1",
		script: r#"
			E.SetGuide("test/level-gated"); flush()
			local d1, t1 = E.GetProgress()
			local at1 = E.GetStepIndex()
			stub.world.setLevel(5); flush()
			local d5, t5 = E.GetProgress()
			emit({ at1 = at1, level1 = { d1, t1 }, at5 = E.GetStepIndex(), level5 = { d5, t5 } })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "at1": 1, "level1": [0, 3], "at5": 1, "level5": [0, 3] }));
}

#[test]
fn only_on_steps_and_goals_filters_by_class_and_race() {
	let out = run1(Run {
		before: r#"w.class = "MAGE"; w.className = "Mage"; w.level = 4
			w.complete({ 783 }); w.onQuest(7, { { required = 10, fulfilled = 10 } })"#,
		script: r#"
			local at = E.GetStepIndex()
			local v4, v6 = E.GetStepView(4), E.GetStepView(6)
			stub.world.trainer(198); stub.world.learnSpell(100); flush()
			local g = {}
			for i, goal in ipairs(v6.goals) do g[i] = goal.status end
			emit({ at = at, s4 = v4.status, s4goal = v4.goals[1].status, s6 = v6.status, goals6 = g,
				after = E.GetStepIndex(), total = select(2, E.GetProgress()) })
		"#,
		..Default::default()
	});
	assert_eq!(
		out,
		json!({
			"at": 5,
			"s4": "na",
			"s4goal": "na",
			"s6": "upcoming",
			"goals6": ["pending", "na", "na", "done"],
			"after": 6,
			"total": 5,
		})
	);
}

// The XP bar's guide mark (QoL/XPMark) reads the level the guide expects next.
#[test]
fn leveltarget_the_first_level_goal_for_this_character_from_the_step_shown_above_their_level_not_skipped() {
	let [human, gnome] = [false, true].map(|is_gnome| {
		run1(Run {
			before: if is_gnome { r#"w.race = "Gnome"; w.raceName = "Gnome"; w.raceID = 7"# } else { "" },
			script: r#"
			E.SetGuide("test/01-northshire"); flush()
			local out = {}
			out.start = { E.LevelTarget() }
			out.at4 = { E.LevelTarget(4) }
			out.at3 = { E.LevelTarget(3) }
			E.Goto(6); flush()
			E.Skip(); flush()
			E.Goto(3); flush()
			out.skipped = { E.LevelTarget() }
			out.shown = E.GetStepIndex()
			emit(out)
		"#,
			..Default::default()
		})
	});
	assert_eq!(human, json!({ "start": [4, 6], "at4": {}, "at3": [4, 6], "skipped": {}, "shown": 3 }), "the Gnomes' level 5 is not a Human's");
	assert_eq!(gnome, json!({ "start": [5, 6], "at4": [5, 6], "at3": [5, 6], "skipped": {}, "shown": 3 }));
}

#[test]
fn goto_completes_on_arrival_via_the_ticker_which_runs_only_while_a_goto_is_active() {
	let out = run1(Run {
		before: "w.complete({ 783 }); w.onQuest(7, { 10 })",
		script: r#"
			local w = stub.world
			takeLog()
			local before = activeTickers()
			stub.advance(2)
			local stillActive = E.GetStepView(3).goals[1].status
			w.moveTo(1429, 47.7, 35.3) -- about 5 yards from the camp, r = 10
			stub.advance(0.6)
			emit({ before = before, stillActive = stillActive, after = E.GetStepView(3).goals[1].status,
				wp = E.GetWaypoint().goalIndex, tickers = activeTickers(), log = takeLog() })
		"#,
		..Default::default()
	});
	// The arrow is on the kobolds from the start (the camp's Go to is the step's header), so arriving moves
	// nothing.
	assert_eq!(
		out,
		json!({
			"before": 1,
			"stillActive": "active",
			"after": "done",
			"wp": 2,
			"tickers": 0,
			"log": ["STEP_UPDATED 3"],
		})
	);
}

#[test]
fn item_casts_only_finish_the_use_before_a_single_object_collection() {
	for (source, count, expected) in [("object", 1, "done"), ("object", 2, "active"), ("npc", 1, "active")] {
		let guides = format!(
			r#"
Polestar.RegisterGuide({{ id = "test/item-cast", pack = "test", title = "Item cast", zone = 1429, steps = {{
	{{ goals = {{
		{{ t = "use", item = 900001, itemName = "Test item", quest = 7, oi = 1 }},
		{{ t = "collect", item = 900002, itemName = "Test reward", quest = 7, oi = 1, count = {count}, fromKind = "{source}", from = "Test source" }},
	}} }},
}} }})
"#
		);
		let out = run1(Run {
			guides: &guides,
			before: r#"C_Item.GetItemSpell = function(id) if id == 900001 then return "Test item spell", 900003 end end"#,
			script: r#"
local w = stub.world
w.onQuest(7, { 1 })
E.SetGuide("test/item-cast"); flush()
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "party1", "cast", 900003); flush()
local other = E.GetStepView(1).goals[1].status
w.cast(900003); flush()
emit({ other, E.GetStepView(1).goals[1].status, E.GetStepView(1).goals[2].status })
"#,
			..Default::default()
		});
		assert_eq!(out, json!(["active", expected, "active"]), "{source}, count {count}");
	}
}

// #4568 (Yeeshak, 0.4.3.1, Winterspring & Felwood): Corrupted Sabers' step is `use 12565 quest 4506.1` (Winna's Kitten
// Carrier, at the Jadefire moonwell) then `complete 4506` placed beside Winna Hazzard at Bloodvenom Post. The quest's
// one objective ticks only when the Corrupted Saber is clicked beside Winna, so the use stayed open after the carrier
// was used and the arrow stayed at the moonwell until the player ticked it by hand. The player's cast of the item now
// ticks the use; another unit's cast does not, and without a placed `complete` after it the use still waits for its
// objective.
#[test]
fn a_use_whose_objective_ticks_at_the_placed_complete_after_it_is_done_by_its_cast_4568() {
	for (placed, expected) in [(true, "done"), (false, "active")] {
		let at = if placed { ", map = 1429, x = 60, y = 60" } else { "" };
		let guides = format!(
			r#"
Polestar.RegisterGuide({{ id = "test/kitten", pack = "test", title = "Kitten", zone = 1429, steps = {{
	{{ goals = {{
		{{ t = "use", item = 12565, itemName = "Winna's Kitten Carrier", quest = 4506, oi = 1, map = 1429, x = 30, y = 30 }},
		{{ t = "complete", quest = 4506, title = "Corrupted Sabers"{at} }},
	}} }},
}} }})
"#
		);
		let out = run1(Run {
			guides: &guides,
			before: r#"C_Item.GetItemSpell = function(id) if id == 12565 then return "Release Winna's Kitten", 16031 end end"#,
			script: r#"
local w = stub.world
w.onQuest(4506, { { type = "event", required = 1 } })
E.SetGuide("test/kitten"); flush()
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "party1", "cast", 16031); flush()
local other = E.GetStepView(1).goals[1].status
w.cast(16031); flush()
emit({ other, E.GetStepView(1).goals[1].status, E.GetStepView(1).goals[2].status })
"#,
			..Default::default()
		});
		assert_eq!(out, json!(["active", expected, "active"]), "complete placed: {placed}");
	}
}

// #2666 (Malifax, 0.4.0, Thousand Needles & Desolace): Kodo Roundup's step is `use 13892` (the Kodo Kombobulator, at the
// Kodo Graveyard) then `talk 4700 quest 5561.1` (the tamed kodo, at Smeed's camp), five times. The use has no quest,
// so it read done only once the talk was, at 5/5: the arrow stayed at the graveyard for every walk back. Now the use
// reads done from its cast until the talk counts one more (the arrow goes to the camp), then is open again (back to
// the graveyard); with no count for five minutes (the kodo lost), open again too.
#[test]
fn kodo_roundup_the_arrow_goes_to_the_camp_after_each_kombobulator_use_and_back_after_each_count_2666() {
	let out = run1(Run {
		guides: r#"
Polestar.RegisterGuide({ id = "test/kodo", pack = "test", title = "Kodo", zone = 1429, steps = {
	{ title = "Kodo Graveyard", goals = {
		{ t = "use", item = 13892, itemName = "Kodo Kombobulator", map = 1429, x = 30, y = 30 },
		{ t = "talk", npc = 4700, npcName = "Aged Kodo", quest = 5561, oi = 1, map = 1429, x = 60, y = 60 },
	} },
} })
"#,
		before: r#"C_Item.GetItemSpell = function(id) if id == 13892 then return "Kodo Kombobulator", 18153 end end"#,
		script: r#"
local w = stub.world
w.addItem(13892, 1)
w.onQuest(5561, { 5 })
E.SetGuide("test/kodo"); flush()
local out = {}
local function look(label)
	local wp = E.GetWaypoint()
	out[#out + 1] = label .. ": " .. E.GetStepView(1).goals[1].status .. " @" .. tostring(wp and wp.x)
end
look("start")
w.cast(18153); flush(); look("tamed")
w.progress(5561, 1, 1); flush(); look("1/5")
w.cast(18153); flush(); look("tamed again")
stub.advance(301); w.progress(5561, 1, 1); flush(); look("lost")
w.cast(18153); flush(); w.progress(5561, 1, 5); flush(); look("5/5")
emit(out)
"#,
		..Default::default()
	});
	assert_eq!(out, json!(["start: active @30", "tamed: done @60", "1/5: active @30", "tamed again: done @60", "lost: active @30", "5/5: done @nil"]));
}

#[test]
fn the_filled_cleansing_bowl_advances_to_xabraxxis_before_the_talisman_is_collected() {
	// Read at run time, not embedded: CI reuses the built test binary while only data changes (docs/CI.md).
	let path = forge_addontest::run::root().join("data/guide-fixes.json");
	let fixes: Value = serde_json::from_str(&std::fs::read_to_string(path).unwrap()).unwrap();
	let note = fixes["fixes"].as_array().unwrap().iter().find(|r| r["id"] == "2107-xabraxxis-demon-bag").unwrap()["goalNote"].as_str().unwrap();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml", "QoL/QoL.xml"]), Addon::name("Polestar_Guides"), Addon::name("Polestar_Guides_Alliance")],
		before: r#"
local w = stub.world
C_Item.GetItemSpell = function(id) if id == 12347 then return "Purify and Place Food", 16072 end end
w.level = 18
w.onQuest(4763, { 1 })
for _, item in ipairs({12341, 12342, 12343, 12347}) do w.addItem(item, 1) end
"#
		.into(),
		login: true,
		script: [
			TEST_PACK,
			&format!("local followupNote = {}", serde_json::to_string(note).unwrap()),
			r#"
local E, w = Polestar.Engine, stub.world
local guide = assert(Polestar.Guides.Get("forever/alliance/03-darkshore"))
local camp, useIndex
for _, step in ipairs(guide.steps) do
	for i, goal in ipairs(step.goals) do
		if goal.t == "use" and goal.item == 12347 then camp, useIndex = step, i end
	end
end
camp.goals[useIndex + 1].note = followupNote
local frame = Polestar.MapFrames.era[1439]
w.addMap(1439, { name = "Darkshore", c = frame.c, left = frame.left, right = frame.right, top = frame.top, bottom = frame.bottom })
w.moveTo(1439, 52.5, 33.4)
Polestar.RegisterGuide({ id = "test/xabraxxis", pack = "test", title = "Blackwood camp", zone = 1439, steps = { assert(camp) } })
E.SetGuide("test/xabraxxis")
local function campGoals()
	stub.advance(1.1)
	local goals = E.GetStepView(1).goals
	emit({ goals[useIndex].status, goals[useIndex + 1].status, goals[useIndex + 1].text })
end
w.cast(818)
campGoals()
local function summon()
	local button = PolestarQuestItemButton
	emit(button:IsShown() and button:GetAttribute("item") or false)
	w.cast(16072)
	for _, item in ipairs({12341, 12342, 12343, 12347}) do w.removeItem(item) end
	campGoals()
	emit(button:IsShown())
end
summon()
for _, compact in ipairs({false, true}) do
Polestar.Set("ui.compact", compact)
Polestar.UI.GuideFrame.Render()
local shown = {}
for _, row in ipairs(Polestar.UI.GuideFrame.rows) do
	if row:IsShown() and row.psGoal then
		shown[#shown + 1] = { row.psGoal.index, row.Text:GetText(), row.Sub:IsShown() and row.Sub:GetText() or "" }
	end
end
emit(shown)
end
w.abandon(4763)
stub.advance(1.1)
w.accept(4763, { 1 })
for _, item in ipairs({12341, 12342, 12343, 12347}) do w.addItem(item, 1) end
campGoals()
summon()
w.progress(4763, 1, 1)
campGoals()
"#,
		]
		.join("\n"),
		..Default::default()
	});
	assert_eq!(out[0][0], "active", "an unrelated cast leaves the use open");
	assert_eq!(out[1], "item:12347");
	assert_eq!(out[2][0], "done");
	assert_eq!(out[2][1], "active");
	assert_eq!(out[3], false, "the button hides when the first bowl is consumed");
	assert!(out[4].as_array().unwrap().iter().any(|row| row[2].as_str().unwrap().contains("kill Xabraxxis")), "{:?}", out[4]);
	assert!(out[5].as_array().unwrap().iter().any(|row| row[2].as_str().unwrap().contains("kill Xabraxxis")), "compact {:?}", out[5]);
	assert_eq!(out[6][0], "active", "retaking the quest opens the use again");
	assert_eq!(out[7], "item:12347", "a replacement bowl can be used from the button");
	assert_eq!(out[8][0], "done", "the second cast advances the guide again");
	assert_eq!(out[8][1], "active", "the talisman is still missing after the second cast");
	assert_eq!(out[9], false, "the button hides when the second bowl is consumed");
	assert_eq!(out[10][1], "done", "collecting the talisman completes the objective");
}

// #1120 (Fitz, Undead Warlock, The Binding): "use 6284" (Runes of Summoning) has no quest, so it waited for a tick
// while the voidwalker was killed and The Binding handed in, and the step never moved on. A quest-less use, click
// or kill is done once a later quest goal of its step is; before that it holds, and an optional later goal never
// passes it.
#[test]
fn a_quest_less_use_is_done_once_a_later_quest_goal_of_its_step_is_1120_runes_of_summoning() {
	const BINDING: &str = r#"
Polestar.RegisterGuide({ id = "test/binding", pack = "test", title = "Binding", zone = 1429, steps = {
	{ title = "Carendin", goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 48.9, y = 41.6 } } },
	{ title = "Circle", goals = {
		{ t = "use", item = 6284, itemName = "Runes of Summoning", map = 1429, x = 47.6, y = 35.1 },
		{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, map = 1429, x = 48.2, y = 42.0, optional = true },
		{ t = "kill", target = "Summoned Voidwalker", npc = 5676, count = 1, quest = 7, oi = 1, map = 1429, x = 47.6, y = 35.1 },
		{ t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 48.9, y = 41.6 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let out = run1(Run {
		guides: BINDING,
		script: r#"
			local w = stub.world
			E.SetGuide("test/binding"); flush()
			w.accept(7, { 1 }); flush()
			w.accept(783, {}); flush()
			local before = { index = E.GetStepIndex(), use = E.GetStepView(2).goals[1].status }
			w.progress(7, 1, 1); flush()
			local killed = E.GetStepView(2).goals[1].status
			w.turnIn(7); flush()
			emit({ before = before, killed = killed, after = E.GetStepIndex() })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "before": { "index": 2, "use": "active" }, "killed": "done", "after": 3 }));
}

// #2099 (Corey, a Tauren Druid in The Barrens): Trial of the Lake's step collects a Shrine Bauble and uses it at the
// shrine, neither tied to the quest. For a Druid who had done the trial the collect stayed open (no bauble in the
// bags), so the step, and the trip to Moonglade before it, never passed. An untied collect of an item that a later
// goal of its step uses is done once that use is; before that it counts the bags as ever.
#[test]
fn an_untied_collect_of_an_item_its_step_then_uses_is_done_once_the_use_is_2099_shrine_bauble() {
	const TRIAL: &str = r#"
Polestar.RegisterGuide({ id = "test/trial", pack = "test", title = "Trial", zone = 1429, steps = {
	{ title = "Dendrite", goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 48.9, y = 41.6 } } },
	{ title = "Trial of the Lake", goals = {
		{ t = "collect", item = 15877, itemName = "Shrine Bauble", count = 1, map = 1429, x = 47.6, y = 35.1 },
		{ t = "use", item = 15877, itemName = "Shrine Bauble", map = 1429, x = 47.0, y = 36.0 },
		{ t = "complete", quest = 7, title = "Kobold Camp Cleanup" },
		{ t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 48.9, y = 41.6 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let done = run1(Run {
		guides: TRIAL,
		before: "w.complete({ 7 })",
		script: r#"E.SetGuide("test/trial"); flush(); emit({ index = E.GetStepIndex(), collect = E.GetStepView(2).goals[1].status })"#,
		..Default::default()
	});
	assert_eq!(done, json!({ "index": 3, "collect": "done" }), "the trial handed in before: nothing holds the step");
	let doing = run1(Run {
		guides: TRIAL,
		before: "w.onQuest(7, { 1 })",
		script: r#"
			E.SetGuide("test/trial"); flush()
			local before = { index = E.GetStepIndex(), collect = E.GetStepView(2).goals[1].status }
			stub.world.addItem(15877, 1); flush()
			emit({ before = before, looted = E.GetStepView(2).goals[1].status })
		"#,
		..Default::default()
	});
	assert_eq!(doing, json!({ "before": { "index": 2, "collect": "active" }, "looted": "done" }), "on the trial: the bags count");
}

// #4356 (Wyn, 0.4.3.1, Mulgore): Thunderhorn Water Well gathers Tender Strider Meat (untied collect) and the next step
// in Bloodhoof Village feeds it to Kyle (`use 287505 quest 99411.1`). A character who had already fed Kyle and handed
// the quest in was still asked to farm the meat. `Own.usedLaterDone` scans later applying steps too.
#[test]
fn an_untied_collect_whose_item_is_used_on_a_later_step_is_done_once_that_use_is_4356() {
	const KYLE: &str = r#"
Polestar.RegisterGuide({ id = "test/kyle", pack = "test", title = "Mulgore", zone = 1412, steps = {
	{ title = "Thunderhorn Water Well", goals = {
		{ t = "collect", item = 287505, itemName = "Tender Strider Meat", count = 1, map = 1412, x = 45.3, y = 48.4 },
	} },
	{ title = "Bloodhoof Village", goals = {
		{ t = "use", item = 287505, itemName = "Tender Strider Meat", quest = 99411, oi = 1, map = 1412, x = 47.8, y = 63.1 },
		{ t = "turnin", quest = 99411, title = "Kyle's Gone Missing!", npc = 23618, map = 1412, x = 48.3, y = 53.1 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let turned_in = run1(Run {
		guides: KYLE,
		before: "w.complete({ 99411 })",
		script: r#"E.SetGuide("test/kyle"); flush(); emit({ index = E.GetStepIndex(), collect = E.GetStepView(1).goals[1].status })"#,
		..Default::default()
	});
	assert_eq!(turned_in, json!({ "index": 3, "collect": "done" }), "quest handed in before: collect does not hold step 1");
	let fed = run1(Run {
		guides: KYLE,
		before: "w.onQuest(99411, { 1 }); w.progress(99411, 1, 1)",
		script: r#"E.SetGuide("test/kyle"); flush(); emit({ index = E.GetStepIndex(), collect = E.GetStepView(1).goals[1].status })"#,
		..Default::default()
	});
	assert_eq!(fed, json!({ "index": 2, "collect": "done" }), "Kyle already fed: skips step 1 to turnin");
	let doing = run1(Run {
		guides: KYLE,
		before: "w.onQuest(99411, { 1 })",
		script: r#"
			E.SetGuide("test/kyle"); flush()
			local before = { index = E.GetStepIndex(), collect = E.GetStepView(1).goals[1].status }
			stub.world.addItem(287505, 1); flush()
			emit({ before = before, after = { index = E.GetStepIndex(), collect = E.GetStepView(1).goals[1].status } })
		"#,
		..Default::default()
	});
	assert_eq!(doing, json!({ "before": { "index": 1, "collect": "active" }, "after": { "index": 2, "collect": "done" } }), "on the quest: bags count");
}

// #2633 (Redrett, 0.4.0, Riverglades): Fetch 'n' Fletch's step collects a Wood Bundle (no quest) and uses it to
// fletch one of 20 spears (`use … quest 95951.1`). The first bundle latched the collect done for the rest of the
// step, so after each use the arrow stayed on the fletching spot instead of going back to the woodpiles. An untied
// collect of one item that a later use of its step spends towards an objective of more than one is not latched:
// each use reopens it, and the objective done closes it.
#[test]
fn an_item_fetched_again_for_each_use_reopens_after_every_use_until_the_objective_is_done_2633() {
	const FLETCH: &str = r#"
Polestar.RegisterGuide({ id = "test/fletch", pack = "test", title = "Riverglades", zone = 1429, steps = {
	{ title = "Turner's Logging Camp", goals = {
		{ t = "collect", item = 271629, itemName = "Wood Bundle", count = 1, map = 1429, x = 41.5, y = 61.2 },
		{ t = "use", item = 271629, itemName = "Wood Bundle", quest = 95951, oi = 1, map = 1429, x = 39.2, y = 62.8 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let out = run1(Run {
		guides: FLETCH,
		before: "w.onQuest(95951, { 20 })",
		script: r#"
			local w = stub.world
			local function at() return { collect = E.GetStepView(1).goals[1].status, use = E.GetStepView(1).goals[2].status, arrow = E.GetWaypoint() and E.GetWaypoint().goalIndex or false } end
			E.SetGuide("test/fletch"); flush()
			local r = { start = at() }
			w.addItem(271629, 1); flush()
			r.looted = at()
			w.removeItem(271629); w.progress(95951, 1, 1); flush()
			r.used = at()
			w.addItem(271629, 1); flush()
			w.removeItem(271629); w.progress(95951, 1, 20); flush()
			r.done = { index = E.GetStepIndex(), collect = E.GetStepView(1).goals[1].status }
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["start"], json!({ "collect": "active", "use": "active", "arrow": 1 }), "{out}");
	assert_eq!(out["looted"]["collect"], "done", "a bundle in the bags: {out}");
	assert_eq!(out["looted"]["arrow"], 2, "on to the fletching: {out}");
	assert_eq!(out["used"], json!({ "collect": "active", "use": "active", "arrow": 1 }), "1 of 20 fletched: back to the woodpiles: {out}");
	assert_eq!(out["done"], json!({ "index": 2, "collect": "done" }), "20 of 20: the step is done: {out}");
}

// #2099 on the shipped guide (addon/Polestar_Guides_Horde), Corey's state: a level 19 Tauren Druid at the Crossroads
// who had done the aquatic form chain (27, 28, 30, 31) and Lessons Anew (6126, 6127) before The Barrens' Druid
// block, every flight path in the guide known. Quests the guide hands in up to Trial of the Lake are done; those
// taken by then and handed in later are in the log with nothing done yet (he carried 16), so his progress stands
// before the Druid block. The guide stood on "Moonglade" (cast Teleport: Moonglade) with Trial of the Lake's Shrine
// Bauble still open. With the collect done, the trip there and back passes and the route goes on.
#[test]
fn a_druid_who_did_the_aquatic_chain_is_not_sent_to_moonglade_on_the_shipped_barrens_2099() {
	let dir = forge_addontest::run::addons_dir();
	let before = r#"local w = stub.world
w.race, w.raceName, w.faction, w.class, w.className, w.level = "Tauren", "Tauren", "Horde", "DRUID", "Druid", 19
w.money = 500000"#;
	let script = r#"
E = Polestar.Engine
for id, b in pairs(Polestar.MapFrames.era) do stub.world.addMap(id, b) end
stub.login(); stub.advance(0.25)
Polestar.Set("behavior.autoAccept", false)
E.SetGuide("forever/horde/02-the-barrens"); stub.advance(0.25)
local g = E.GetGuide()
local moon
for i, step in ipairs(g.steps) do
	local goal = step.goals[1]
	if not moon and #step.goals == 1 and goal.t == "goto" and goal.map == 1450 then moon = i end
end
local flags, acceptAt, turninAt = Polestar.CharState().flags, {}, {}
flags.taxi = {}
for i, step in ipairs(g.steps) do
	for _, x in ipairs(step.goals) do
		if x.quest and x.t == "accept" then acceptAt[x.quest] = acceptAt[x.quest] or i end
		if x.quest and x.t == "turnin" then turninAt[x.quest] = i end
		if x.node then flags.taxi[x.node] = true end
	end
end
local done = { 31 }
for q, i in pairs(turninAt) do if i <= moon + 1 then done[#done + 1] = q end end
for q, i in pairs(acceptAt) do
	if i <= moon + 1 and not turninAt[q] then done[#done + 1] = q end
	if i <= moon + 1 and (turninAt[q] or 0) > moon + 1 then stub.world.onQuest(q, { { required = 1, fulfilled = 0 } }) end
end
stub.world.complete(done)
stub.world.moveTo(1413, 52.02, 30.69); stub.world.setZone("The Barrens", "The Crossroads")
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.25)
if E.GetStepIndex() < moon then E.SkipUpTo(moon); stub.advance(0.25) end
local wp = E.GetWaypoint()
emit({ moon = moon, trial = g.steps[moon + 1].goals[5].item, at = E.GetStepIndex(), title = g.steps[E.GetStepIndex()].title, map = wp and wp.map or false })
"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: before.to_string(),
		addons: vec![Addon::name("Polestar"), Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")), Addon::dir("Polestar_Guides_Horde", dir.join("Polestar_Guides_Horde"))],
		script: script.to_string(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["trial"], 15877, "the step after Moonglade is Trial of the Lake: {out}");
	let (moon, at) = (out["moon"].as_u64().expect("the Moonglade step"), out["at"].as_u64().unwrap_or(0));
	assert!(at > moon + 1, "past Moonglade and Trial of the Lake: {out}");
	assert_ne!(out["map"], 1450, "the arrow is not on Moonglade: {out}");
}

#[test]
fn goto_is_done_once_a_later_goal_in_its_step_is_done_without_arriving() {
	let out = run1(Run {
		before: "w.complete({ 783 }); w.onQuest(7, { { required = 10, fulfilled = 9 } })",
		script: r#"
			stub.world.progress(7, 1, 10); flush()
			emit({ index = E.GetStepIndex(), goto = E.GetStepView(3).goals[1].status, s3 = E.GetStepView(3).status })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "index": 4, "goto": "done", "s3": "done" }));
}

#[test]
fn a_goto_that_leads_into_the_next_step_is_done_once_that_step_s_quest_work_is_so_work_done_ahead_never_sends_the_player_back_to_the_cave_mouth_240() {
	// Durotar's Burning Blade Coven: the mouth in a step of its own, then the Medallion inside. Gruko had the
	// Medallion already and was sent back to the mouth. A mouth ending a step of other work counts the same
	// way; a goto ahead of a step with no quest work (training, a level) still holds, and so does one with
	// optional work after it in its own step (the Wailing Caverns mound), which is where that work is.
	const COVEN: &str = r#"
Polestar.RegisterGuide({ id = "test/coven", pack = "test", title = "Coven", zone = 1429, steps = {
	{ title = "Zureetha", goals = { { t = "accept", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 48.9, y = 41.6 } } },
	{ title = "Burning Blade Coven", goals = { { t = "goto", map = 1429, x = 20, y = 20, text = "Burning Blade Coven" } } },
	{ title = "Yarrog", goals = { { t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 22, y = 18 } } },
	{ title = "Familiars", goals = {
		{ t = "accept", quest = 783, title = "A Threat Within", npc = 823, map = 1429, x = 48.2, y = 42.0 },
		{ t = "goto", map = 1429, x = 20, y = 20, text = "Burning Blade Coven" },
	} },
	{ title = "Pick", goals = { { t = "turnin", quest = 783, title = "A Threat Within", npc = 197, map = 1429, x = 22, y = 18 } } },
	{ title = "Trainer", goals = { { t = "goto", map = 1429, x = 80, y = 80, text = "Trainer" } } },
	{ title = "Level", goals = { { t = "level", level = 1 } } },
	{ title = "Mound", goals = {
		{ t = "goto", map = 1429, x = 60, y = 60, text = "Mound" },
		{ t = "kill", target = "Defias Bandit", npc = 116, map = 1429, x = 60, y = 60, optional = true },
	} },
	{ title = "Regthar", goals = { { t = "turnin", quest = 783, title = "A Threat Within", npc = 197, map = 1429, x = 62, y = 60 } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let out = run1(Run {
		guides: COVEN,
		script: r#"
			local w = stub.world
			E.SetGuide("test/coven"); flush()
			w.accept(7, { 10 }); flush()
			local mouth = E.GetStepIndex()
			w.progress(7, 1, 10); flush()
			local medallion = { index = E.GetStepIndex(), goto = E.GetStepView(2).goals[1].status }
			w.accept(783, {}); flush()
			local familiars = E.GetStepIndex()
			w.turnIn(783); flush()
			emit({ mouth = mouth, medallion = medallion, familiars = familiars, trainer = E.GetStepIndex(),
				mound = E.GetStepView(8).goals[1].status })
		"#,
		..Default::default()
	});
	assert_eq!(
		out,
		json!({
			"mouth": 2, // the Medallion not yet in the bags: the mouth holds
			"medallion": { "index": 4, "goto": "done" },
			"familiars": 4,
			"trainer": 6,
			"mound": "pending",
		})
	);
}

#[test]
fn a_goto_ahead_of_a_step_done_only_through_class_quests_a_skipped_step_or_unavailable_quests_still_holds_240() {
	// What counts as the player having been through the next step is what placement counts (anchorStep): its
	// own quest work. A Warrior who took The Islander anywhere is not in Orgrimmar (Arathi's zeppelin, Sorek's
	// accept `only Warrior`); a step the player skipped or one whose only quest the giver will never offer
	// proves nothing either. The last pair is the control.
	const STEPS: &str = r#"
Polestar.RegisterGuide({ id = "test/evidence", pack = "test", title = "Evidence", zone = 1429, steps = {
	{ title = "Hold", goals = { { t = "level", level = 60 } } },
	{ title = "Zeppelin", goals = { { t = "goto", map = 1429, x = 20, y = 20, text = "Zeppelin" } } },
	{ title = "Sorek", goals = { { t = "turnin", quest = 783, title = "A Threat Within", npc = 197, map = 1429, x = 22, y = 20, only = { classes = { "WARRIOR" } } } } },
	{ title = "Path", goals = { { t = "goto", map = 1429, x = 30, y = 20, text = "Path" } } },
	{ title = "Warrior trainer", only = { classes = { "WARRIOR" } }, goals = { { t = "turnin", quest = 783, title = "A Threat Within", npc = 197, map = 1429, x = 32, y = 20 } } },
	{ title = "Cave", goals = { { t = "goto", map = 1429, x = 40, y = 20, text = "Cave" } } },
	{ title = "Skipped", goals = { { t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 42, y = 20 } } },
	{ title = "Dock", goals = { { t = "goto", map = 1429, x = 50, y = 20, text = "Dock" } } },
	{ title = "Closed", goals = { { t = "accept", quest = 60, title = "Kobold Candles", npc = 253, map = 1429, x = 52, y = 20, closedBy = { 783 } } } },
	{ title = "Mouth", goals = { { t = "goto", map = 1429, x = 60, y = 20, text = "Mouth" } } },
	{ title = "Inside", goals = { { t = "turnin", quest = 7, title = "Kobold Camp Cleanup", npc = 197, map = 1429, x = 62, y = 20 } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let out = run1(Run {
		guides: STEPS,
		script: r#"
			local w = stub.world
			E.SetGuide("test/evidence"); flush()
			E.Goto(7); E.Skip(); flush()
			w.accept(783, {}); w.turnIn(783); w.accept(7, {}); w.turnIn(7); flush()
			emit({ skipped = PolestarCharDB.skipped["test/evidence"][7] == true,
				gotos = { E.GetStepView(2).goals[1].status, E.GetStepView(4).goals[1].status, E.GetStepView(6).goals[1].status,
				E.GetStepView(8).goals[1].status, E.GetStepView(10).goals[1].status } })
		"#,
		..Default::default()
	});
	assert_eq!(out["skipped"], true, "the turn-in after the cave was skipped");
	let done: Vec<bool> = out["gotos"].as_array().unwrap().iter().map(|st| st == "done").collect();
	assert_eq!(done, vec![false, false, false, false, true], "only the goto ahead of quest work everyone does is done");
}

// A step with several field goals (Garren's Haunt from Brill): Elwynn here is 30 yd per map percent across.
const FIELD: &str = r#"
Polestar.RegisterGuide({ id = "test/field", pack = "test", title = "Field", zone = 1429, steps = {
	{ title = "Garren's Haunt", goals = {
		{ t = "kill", target = "Maggot Eye", npc = 300, count = 1, quest = 7, oi = 1, map = 1429, x = 80, y = 50,
			spots = { { x = 80, y = 50, r = 10, n = 1 } } },
		{ t = "kill", target = "Rot Hide Graverobber", npc = 1941, count = 8, quest = 8, oi = 1, map = 1429, x = 45, y = 50 },
		{ t = "collect", item = 2848, itemName = "Doom Weed", quest = 9, oi = 1, count = 10, map = 1429, x = 55, y = 50,
			spots = { { x = 55, y = 50, r = 10, n = 4 }, { x = 30, y = 50, r = 10, n = 1, alt = true } } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn several_open_field_goals_the_arrow_and_the_mark_lead_to_the_nearest_the_list_keeps_its_written_order() {
	let out = run1(Run {
		guides: FIELD,
		before: "w.onQuest(7, { 1 }); w.onQuest(8, { 8 }); w.onQuest(9, { 10 }); w.moveTo(1429, 40, 50)",
		script: r#"
			E.SetGuide("test/field"); flush()
			local v = E.GetStepView(1)
			emit({ arrow = E.GetWaypoint().goalIndex, mark = v.current, first = v.goals[1].subject })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "arrow": 2, "mark": 2, "first": "Maggot Eye" }), "the Graverobbers 150 yd off, not Maggot Eye 1200 yd off");
}

#[test]
fn the_field_route_keeps_the_left_arm_before_heading_right_and_moves_on_when_it_is_done() {
	let out = run1(Run {
		guides: FIELD,
		before: "w.onQuest(7, { 1 }); w.onQuest(8, { 8 }); w.onQuest(9, { 10 }); w.moveTo(1429, 40, 50)",
		script: r#"
			local w = stub.world
			fighting = false
			function UnitAffectingCombat(unit) return unit == "player" and fighting end
			E.SetGuide("test/field"); flush()
			local function at(x) w.moveTo(1429, x, 50); stub.advance(1); return E.GetWaypoint().goalIndex end
			local r = { start = E.GetWaypoint().goalIndex }
			-- 49: the Graverobbers' point 120 yd off, the Doom Weed's area edge 170
			r.between = at(49)
			-- 51.5: the weeds are nearer, but taking them first would force a
			-- return to the Graverobbers before heading east to Maggot Eye.
			r.past = at(51.5)
			-- Ordinary movement keeps the shorter complete trip stable.
			r.back = at(50.5)
			-- in a fight beside the Graverobbers the arrow stays, and for 5 s after it (Spots.SETTLE)
			fighting = true
			r.fight = at(45.5)
			fighting = false
			r.settling = at(45.5)
			stub.advance(5)
			r.after = E.GetWaypoint().goalIndex
			-- the Graverobbers done: on to the nearest left, the Doom Weed
			w.progress(8, 1, 8); flush()
			r.done = E.GetWaypoint().goalIndex
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "start": 2, "between": 2, "past": 2, "back": 2, "fight": 2, "settling": 2, "after": 2, "done": 3 }));
}

#[test]
fn a_kill_goal_with_spawn_areas_points_at_the_area_nearest_the_player_switching_only_once_another_is_clearly_nearer() {
	// Elwynn here is 30 yd per map percent across: the two areas are 600 yd apart, radius 30.
	const SPOTS: &str = r#"
Polestar.RegisterGuide({ id = "test/spots", pack = "test", title = "Spots", zone = 1429, steps = {
	{ goals = { { t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 40, y = 50,
		spots = { { x = 40, y = 50, r = 30, n = 5 }, { x = 60, y = 50, r = 30, n = 4 } } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let out = run1(Run {
		guides: SPOTS,
		before: "w.onQuest(7, { 10 }); w.moveTo(1429, 38, 50)",
		script: r#"
			local w = stub.world
			E.SetGuide("test/spots"); flush()
			local seen = {}
			local function snap()
				local wp = E.GetWaypoint()
				seen[#seen + 1] = { wp.x, wp.area, wp.r, E.GetStepView(1).goals[1].x }
			end
			snap()
			takeLog()
			-- midpoint, just past it (30 yd nearer the east edge), well past it, back just past the midpoint, home
			for _, x in ipairs({ 50, 50.5, 52, 49.5, 38 }) do
				w.moveTo(1429, x, 50)
				stub.advance(1)
				snap()
			end
			emit({ seen = seen, log = takeLog() })
		"#,
		..Default::default()
	});
	assert_eq!(
		out["seen"],
		json!([
			[40, 30, 8, 40], // inside the west area
			[40, 30, 8, 40], // midpoint: both edges 270 yd away
			[40, 30, 8, 40], // east edge 30 yd nearer: not enough to switch
			[60, 30, 8, 60], // east edge 120 yd nearer: switched
			[60, 30, 8, 60], // back past the midpoint by 15 yd: no flap
			[40, 30, 8, 40],
		])
	);
	let wps: Vec<Value> = out["log"].as_array().unwrap().iter().filter(|l| l.as_str().unwrap().starts_with("WAYPOINT_CHANGED")).cloned().collect();
	assert_eq!(json!(wps), json!(["WAYPOINT_CHANGED 1:1", "WAYPOINT_CHANGED 1:1"]));
}

// An area objective: three spots along y = 50 (Elwynn here: 30 yd per map percent across), radius 30 each.
const SEARCH: &str = r#"
Polestar.RegisterGuide({ id = "test/search", pack = "test", title = "Search", zone = 1429, steps = {
	{ goals = { { t = "collect", item = 5062, itemName = "Raptor Head", count = 12, quest = 7, oi = 1, map = 1429, x = 20, y = 50, spread = true,
		spots = { { x = 20, y = 50, r = 30, n = 3 }, { x = 40, y = 50, r = 30, n = 2 }, { x = 80, y = 50, r = 30, n = 1 } } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

#[test]
fn an_area_objective_walks_a_circuit_a_visited_spot_is_skipped_for_a_while_the_next_is_the_nearest_not_visited() {
	let out = run1(Run {
		guides: SEARCH,
		before: "w.onQuest(7, { 12 }); w.moveTo(1429, 20, 50)",
		script: r#"
			local w = stub.world
			E.SetGuide("test/search"); flush()
			local seen = {}
			local function at(x)
				w.moveTo(1429, x, 50)
				stub.advance(1)
				local wp = E.GetWaypoint()
				seen[#seen + 1] = { x, wp.x, wp.spot }
			end
			local wp = E.GetWaypoint()
			local first = { wp.x, wp.search, #wp.spots, wp.spot, wp.area }
			at(20.8) -- still inside the first spot (24 yd from its centre)
			at(30)   -- left it: the nearest not visited
			at(40)   -- searching the second
			at(60)   -- left it: the third (the first was visited)
			at(80)   -- searching the third
			at(50)   -- all visited: the one visited longest ago
			stub.advance(400)
			at(55)   -- visits forgotten: the nearest again
			local v = E.GetStepView(1).goals[1]
			emit({ first = first, seen = seen, view = { v.spots, v.spread, v.x } })
		"#,
		..Default::default()
	});
	assert_eq!(out["first"], json!([20, true, 3, 1, 30]));
	assert_eq!(out["seen"], json!([[20.8, 20, 1], [30, 40, 2], [40, 40, 2], [60, 80, 3], [80, 80, 3], [50, 20, 1], [55, 40, 2]]));
	assert_eq!(out["view"], json!([3, true, 40]));
}

#[test]
fn cyclespot_moves_an_area_objective_on_by_hand_to_the_next_spot_or_a_chosen_one_which_holds_until_reached() {
	let out = run1(Run {
		guides: SEARCH,
		before: "w.onQuest(7, { 12 }); w.moveTo(1429, 20, 50)",
		script: r#"
			E.SetGuide("test/search"); flush()
			local r = {}
			r.next = E.CycleSpot(1, 1)
			r.afterNext = E.GetWaypoint().x
			stub.advance(2)
			r.held = E.GetWaypoint().x       -- standing in the first spot: the pick holds
			r.chosen = E.CycleSpot(1, 1, 3)
			stub.advance(2)
			r.afterChosen = E.GetWaypoint().x
			r.none = E.CycleSpot(1, 2) or false
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "next": 2, "afterNext": 40, "held": 40, "chosen": 3, "afterChosen": 80, "none": false }));
}

// #1616: the target button names the mobs of the spot the arrow takes; SpotIndexOf reads it without moving it.
#[test]
fn spotindexof_gives_the_spot_the_arrow_takes_else_the_nearest_and_changes_nothing_1616() {
	let out = run1(Run {
		guides: SEARCH,
		before: "w.onQuest(7, { 12 }); w.moveTo(1429, 20, 50)",
		script: r#"
			E.SetGuide("test/search"); flush()
			local goal = E.GetGuide().steps[1].goals[1]
			local r = { picked = E.SpotIndexOf(goal) }
			E.CycleSpot(1, 1, 3)
			r.chosen = E.SpotIndexOf(goal)
			r.arrow = E.GetWaypoint().spot
			-- A goal nothing picked a spot for: the nearest to the player, still unpicked after.
			local other = { t = "collect", map = 1429, x = 80, y = 50, spots = { { x = 80, y = 50, r = 10 }, { x = 25, y = 50, r = 10 } } }
			r.nearest = E.SpotIndexOf(other)
			r.still = E.SpotIndexOf(other)
			r.none = E.SpotIndexOf({ t = "kill" }) or false
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "picked": 1, "chosen": 3, "arrow": 3, "nearest": 2, "still": 2, "none": false }));
}

#[test]
fn another_place_the_target_spawns_alt_is_never_picked_on_its_own_moving_on_by_hand_reaches_it_and_every_other_place() {
	// Camps at 40 and 60 along y = 50, and another place at 30 (alt), radius 30 each. The player stands inside
	// the alt.
	const ALT: &str = r#"
Polestar.RegisterGuide({ id = "test/alt", pack = "test", title = "Alt", zone = 1429, steps = {
	{ goals = { { t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 40, y = 50,
		spots = { { x = 40, y = 50, r = 30, n = 5 }, { x = 60, y = 50, r = 30, n = 4 }, { x = 30, y = 50, r = 30, n = 1, alt = true } } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;
	let out = run1(Run {
		guides: ALT,
		before: "w.onQuest(7, { 10 }); w.moveTo(1429, 29, 50)",
		script: r#"
			local w = stub.world
			E.SetGuide("test/alt"); flush()
			local r = {}
			r.start = E.GetWaypoint().x
			stub.advance(1)
			r.still = E.GetWaypoint().x
			r.walk = {}
			for i = 1, 3 do
				local index = E.CycleSpot(1, 1)
				r.walk[i] = { index, E.GetWaypoint().x }
			end
			E.CycleSpot(1, 1, 3)
			stub.advance(2)
			r.held = E.GetWaypoint().x
			w.moveTo(1429, 40, 50)
			stub.advance(1)
			r.back = E.GetWaypoint().x
			r.count = E.GetStepView(1).goals[1].spots
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["start"], 40, "the nearest camp, though the player stands in the alt");
	assert_eq!(out["still"], 40);
	assert_eq!(out["walk"], json!([[3, 30], [2, 60], [1, 40]]), "by hand: the alt (nearest), the far camp, then the one visited longest ago");
	assert_eq!(out["held"], 30, "a place picked by hand holds while the player is there");
	assert_eq!(out["back"], 40, "walking on, the arrow returns to the camps");
	assert_eq!(out["count"], 3);
}

#[test]
fn a_circuit_of_waypoints_in_one_step_costs_one_pass_over_the_step_and_a_later_arrival_covers_the_earlier_ones() {
	// Gathering guides loop a dozen or more waypoints in one step until a skill rank: checking each goto
	// against the goals after it once (not through their own later goals again) keeps that linear.
	let n = 22;
	let gotos = (0..n).map(|i| format!("{{ t = \"goto\", map = 1429, x = {}, y = 70, r = 5 }}", 10 + i * 3)).collect::<Vec<_>>().join(",\n");
	let guide = r#"
		Polestar.RegisterGuide({ id = "test/circuit", pack = "test", title = "Circuit", minLevel = 1, maxLevel = 60, steps = {
			{ goals = { {GOTOS}, { t = "level", level = 3 } } },
			{ goals = { { t = "level", level = 60 } } },
		} })
	"#
	.replace("{GOTOS}", &gotos);
	let script = r#"
			local t0 = os.clock()
			E.SetGuide("test/circuit")
			stub.advance(1)
			local open = 0
			for _, g in ipairs(E.GetStepView(1).goals) do if g.status == "active" then open = open + 1 end end
			stub.world.moveTo(1429, {WP10}, 70) -- waypoint 10
			stub.advance(1)
			local view = E.GetStepView(1)
			local s = {}
			for i = 1, {N} do s[i] = view.goals[i].status end
			stub.world.setLevel(3)
			stub.advance(1)
			emit({ open = open, early = s[9], at = s[10], late = s[11], step = E.GetStepIndex(), seconds = os.clock() - t0 })
		"#
	.replace("{WP10}", &(10 + 9 * 3).to_string())
	.replace("{N}", &n.to_string());
	let out = run1(Run { guides: &guide, before: "w.moveTo(1429, 90, 90)", script: &script, ..Default::default() });
	assert_eq!(out["open"], n + 1, "every waypoint and the level are open at the start");
	assert_eq!(json!({ "early": out["early"], "at": out["at"], "late": out["late"], "step": out["step"] }), json!({ "early": "done", "at": "done", "late": "active", "step": 2 }));
	let seconds = out["seconds"].as_f64().unwrap();
	forge_addontest::assert_timing!(seconds < 0.5, "took {seconds:.2} s of CPU");
}

#[test]
fn era_frame_goto_coordinates_convert_through_the_registered_era_bounds() {
	let guide = r#"
		Polestar.RegisterMapFrames({ era = { [1429] = { c = 0, left = 1600, right = -1400, top = 600, bottom = -1400 } } }, "guides")
		Polestar.RegisterGuide({ id = "test/era", pack = "test", title = "Era", minLevel = 1, maxLevel = 60, steps = {
			{ goals = { { t = "goto", map = 1429, x = 50, y = 50, f = "e" } } },
			{ goals = { { t = "level", level = 60 } } },
		} })
	"#;
	let out = run1(Run {
		guides: guide,
		before: "w.moveTo(1429, 50, 50)",
		script: r#"
			stub.advance(1)
			local atSamePercent = E.GetStepIndex()
			stub.world.moveTo(1429, 46.67, 45) -- the same world spot in the live frame
			stub.advance(1)
			emit({ atSamePercent = atSamePercent, after = E.GetStepIndex() })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "atSamePercent": 1, "after": 2 }));
}

#[test]
fn check_offs_are_stored_per_guide_survive_recomputes_and_a_reload_and_toggle_off_any_goal_ticks_not_only_manual_ones() {
	let guide = r#"
		Polestar.RegisterGuide({ id = "test/manual", pack = "test", title = "Manual", minLevel = 1, maxLevel = 10, steps = {
			{ goals = { { t = "talk", npc = 197, npcName = "Marshal McBride" } } },
			{ goals = { { t = "kill", target = "Young Wolf", count = 5 }, { t = "level", level = 2 } } },
			{ goals = { { t = "talk", npc = 295, npcName = "Innkeeper Farley" } } },
		} })
	"#;
	let first = run1(Run {
		guides: guide,
		script: r#"
			local w = stub.world
			local levelTick = E.ToggleGoal(2, 2)
			local ok = E.ToggleGoal(1, 1)
			local afterTalk = E.GetStepIndex()
			local view = E.GetStepView(2)
			E.ToggleGoal(2, 1)
			w.setLevel(2); flush()
			w.accept(5, { 1 }); w.addItem(1, 1); flush() -- unrelated recomputes
			emit({ levelTick = levelTick, ok = ok, afterTalk = afterTalk, manualFlags = { view.goals[1].manual, view.goals[2].manual },
				index = E.GetStepIndex(), saved = PolestarCharDB.manual["test/manual"] })
		"#,
		..Default::default()
	});
	assert_eq!(
		first,
		json!({
			"levelTick": true, // a level goal ticks like any other
			"ok": true,
			"afterTalk": 2,
			"manualFlags": [true, false],
			"index": 3,
			"saved": { "1:1": "tick", "2:1": "tick", "2:2": "tick" },
		})
	);

	let second = run1(Run {
		guides: guide,
		before: "w.level = 2",
		saved: Some(r#"PolestarCharDB = { schema = 1, guide = "test/manual", manual = { ["test/manual"] = { ["1:1"] = true, ["2:1"] = true } } }"#),
		script: r#"
			local resumed = E.GetStepIndex()
			E.ToggleGoal(1, 1)
			emit({ resumed = resumed, untoggled = E.GetStepIndex(), saved = PolestarCharDB.manual["test/manual"] })
		"#,
		..Default::default()
	});
	assert_eq!(second, json!({ "resumed": 3, "untoggled": 1, "saved": { "2:1": true } }));
}

#[test]
fn nil_savedvariables_at_login_still_resume_the_right_step_from_live_quest_state() {
	let both = format!("{NORTHSHIRE}{ELWYNN}");
	let cold = run1(Run {
		guides: &both,
		before: "w.level = 2; w.complete({ 783 }); w.onQuest(7, { 10 })",
		saved: Some("PolestarDB = nil; PolestarCharDB = nil"),
		script: "emit({ guide = E.GetGuide().id, index = E.GetStepIndex(), stored = PolestarCharDB.guide })",
		..Default::default()
	});
	assert_eq!(cold, json!({ "guide": "test/01-northshire", "index": 3, "stored": "test/01-northshire" }));

	let warm = run1(Run {
		guides: &both,
		before: "w.level = 2",
		saved: Some(r#"PolestarCharDB = { schema = 1, guide = "test/02-elwynn" }"#),
		script: "emit({ guide = E.GetGuide().id, index = E.GetStepIndex() })",
		..Default::default()
	});
	assert_eq!(warm, json!({ "guide": "test/02-elwynn", "index": 1 }));

	let off = run1(Run {
		guides: NORTHSHIRE,
		saved: Some("PolestarDB = { schema = 1, settings = { behavior = { autoSelectGuide = false } } }"),
		script: "emit({ guide = E.GetGuide() == nil, index = E.GetStepIndex() == nil })",
		..Default::default()
	});
	assert_eq!(off, json!({ "guide": true, "index": true }));
}

#[test]
fn suggest_matches_faction_race_and_class_then_level_preferring_specific_and_narrow_guides() {
	let guides = r#"
		local function g(id, t) t.id = "test/" .. id; t.pack = "test"; t.title = id; t.steps = { { goals = { { t = "level", level = 60 } } } }; Polestar.RegisterGuide(t) end
		g("human-1", { faction = "Alliance", races = { "Human" }, minLevel = 1, maxLevel = 6 })
		g("dwarf-1", { faction = "Alliance", races = { "Dwarf", "Gnome" }, minLevel = 1, maxLevel = 6 })
		g("alliance-5", { faction = "Alliance", minLevel = 5, maxLevel = 12 })
		g("alliance-10", { faction = "Alliance", minLevel = 10, maxLevel = 20 })
		g("warrior-10", { faction = "Alliance", classes = { "WARRIOR" }, minLevel = 10, maxLevel = 30 })
		g("horde-1", { faction = "Horde", minLevel = 1, maxLevel = 10 })
		g("profession", { minLevel = 1, maxLevel = 60, category = "Professions" })
	"#;
	let out = run1(Run {
		guides,
		login: false,
		script: r#"
			local w = stub.world
			local function s(race, class, faction, level)
				w.race, w.class, w.faction, w.level = race, class, faction, level
				return Polestar.Guides.Suggest()
			end
			emit({
				s("Human", "MAGE", "Alliance", 1), s("Dwarf", "MAGE", "Alliance", 3), s("Human", "MAGE", "Alliance", 6),
				s("Human", "MAGE", "Alliance", 7), s("Human", "MAGE", "Alliance", 11), s("Human", "WARRIOR", "Alliance", 11),
				s("Orc", "WARRIOR", "Horde", 4), s("Human", "MAGE", "Alliance", 25), s("Orc", "WARRIOR", "Horde", 40),
			})
		"#,
		..Default::default()
	});
	assert_eq!(out, json!(["test/human-1", "test/dwarf-1", "test/human-1", "test/alliance-5", "test/alliance-5", "test/warrior-10", "test/horde-1", "test/alliance-10", "test/horde-1"]));
}

// The Home tab lists Suggestions(): every guide that fits the character's level, best first, never a guide for
// another faction, race or class or a non-leveling one; when nothing fits, the nearest upcoming guide alone.
#[test]
fn suggestions_lists_every_leveling_guide_for_the_level_best_first_else_the_nearest_upcoming_one() {
	let guides = r#"
		local function g(id, t) t.id = "test/" .. id; t.pack = "test"; t.title = id; t.steps = { { goals = { { t = "level", level = 60 } } } }; Polestar.RegisterGuide(t) end
		g("human-1", { faction = "Alliance", races = { "Human" }, minLevel = 1, maxLevel = 6 })
		g("alliance-5", { faction = "Alliance", minLevel = 5, maxLevel = 12 })
		g("alliance-wide", { faction = "Alliance", minLevel = 1, maxLevel = 20 })
		g("dwarf-1", { faction = "Alliance", races = { "Dwarf" }, minLevel = 1, maxLevel = 6 })
		g("horde-1", { faction = "Horde", minLevel = 1, maxLevel = 10 })
		g("profession", { minLevel = 1, maxLevel = 60, category = "Professions" })
		g("alliance-30", { faction = "Alliance", minLevel = 30, maxLevel = 40 })
	"#;
	let out = run1(Run {
		guides,
		login: false,
		script: r#"
			local w = stub.world
			local function s(level)
				w.race, w.class, w.faction, w.level = "Human", "MAGE", "Alliance", level
				return Polestar.Guides.Suggestions()
			end
			emit({ s(5), s(25) })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!([["test/human-1", "test/alliance-5", "test/alliance-wide"], ["test/alliance-30"]]));
}

// A quest that starts from an item the player must first get (here a rare elite's drop) reads as the quest, not
// as "Collect" + "Accept": the view says which of the two rows stands for both, and how the item is got.
#[test]
fn a_quest_started_by_a_dropped_item_is_one_line_the_collect_stands_for_it_then_the_accept_a_go_to_naming_the_step_is_its_header() {
	let guides = r#"
		Polestar.RegisterGuide({ id = "test/fog", pack = "test", title = "Field", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
			{ title = "Field of Giants", goals = {
				{ t = "goto", text = "Field of Giants", map = 1429, x = 44.7, y = 70.7 },
				{ t = "collect", item = 10621, itemName = "Runed Scroll", count = 1, map = 1429, x = 46, y = 70, note = "Aean Swiftriver",
					from = "Aean Swiftriver", fromKind = "npc", fromRank = 2, fromFaction = "A" },
				{ t = "accept", quest = 3513, title = "The Runed Scroll", item = 10621, itemName = "Runed Scroll", note = "Keep it" },
				{ t = "level", level = 20 },
			} },
		} })
	"#;
	let out = run1(Run {
		guides,
		before: r#"stub.world.faction = "Horde"; stub.world.race = "Undead"; stub.world.class = "WARLOCK"; stub.world.level = 18"#,
		script: r#"
			E.SetGuide("test/fog"); flush()
			local function shape()
				local v = E.GetStepView(1)
				local c, a = v.goals[2], v.goals[3]
				local s = c.starter or a.starter
				return { header = v.goals[1].header or false, cFolded = c.folded or false, aFolded = a.folded or false,
					starterOf = c.starterOf or false, cT = c.t, held = s and s.held or false, item = s and s.item,
					source = s and s.source and { s.source.name, s.source.rank, s.source.enemy } or false }
			end
			local r = { fresh = shape() }
			stub.world.addItem(10621, 1); flush()
			r.held = shape()
			stub.world.accept(3513, {}); flush()
			r.taken = shape()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(
		out["fresh"],
		json!({ "header": true, "cFolded": false, "aFolded": true, "starterOf": 3, "cT": "collect", "held": false, "item": "Runed Scroll", "source": ["Aean Swiftriver", 2, true] }),
		"the collect row stands for the quest; an Alliance NPC is one to kill"
	);
	assert_eq!(
		out["held"],
		json!({ "header": true, "cFolded": true, "aFolded": false, "starterOf": false, "cT": "collect", "held": true, "item": "Runed Scroll", "source": ["Aean Swiftriver", 2, true] }),
		"with the item in the bags the accept stands alone"
	);
	assert_eq!(out["taken"]["held"], false, "taken: nothing left to right-click");
	assert_eq!(out["taken"]["cFolded"], true);
}

// #5194 (Shen'dralas, Partially Digested Collar): a step that waits for the item (`when has`) holds only the
// accept, with no giver and no place: the row said "Accept" and nothing told the player to open the item. With no
// collect of its item before it, the accept carries the starter line itself: in the bags, right-click it.
#[test]
fn an_item_started_accept_with_no_collect_before_it_says_the_item_is_in_the_bags_5194() {
	let guides = r#"
		Polestar.RegisterGuide({ id = "test/collar", pack = "test", title = "Collar", faction = "Alliance", minLevel = 40, maxLevel = 50, steps = {
			{ title = "Liranne", goals = {
				{ t = "accept", quest = 93568, title = "Partially Digested Collar", item = 259461, itemName = "Partially Digested Collar" },
				{ t = "turnin", quest = 93568, title = "Partially Digested Collar", npc = 255385, npcName = "Liranne", map = 1429, x = 47.3, y = 65.7 },
			} },
			{ goals = { { t = "level", level = 50 } } },
		} })
	"#;
	let out = run1(Run {
		guides,
		before: r#"stub.world.level = 46; stub.world.addItem(259461, 1)"#,
		script: r#"
			E.SetGuide("test/collar"); flush()
			local a = E.GetStepView(1).goals[1]
			local r = { held = a.starter and { a.starter.item, a.starter.held or false } or false }
			stub.world.accept(93568, {}); flush()
			a = E.GetStepView(1).goals[1]
			r.taken = a.starter and true or false
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["held"], json!(["Partially Digested Collar", true]), "the accept says the collar is in the bags: {out}");
	assert_eq!(out["taken"], false, "taken: nothing left to right-click");
}

// An item-started accept without a preceding collect (e.g. a chance drop or an item handed over by a
// previous quest, #4967) still tells the player "in your bags, right-click it" while the item is held,
// and leaves the row untouched while it isn't.
#[test]
fn an_item_started_accept_without_a_collect_says_in_your_bags_right_click_it_while_held_4967() {
	let guides = r#"
		Polestar.RegisterGuide({ id = "test/deed", pack = "test", title = "Deed", faction = "Alliance", minLevel = 10, maxLevel = 20, steps = {
			{ title = "Optional drop", goals = {
				{ t = "accept", quest = 184, title = "Furlbrow's Deed", item = 1972, itemName = "Westfall Deed", optional = true },
				{ t = "level", level = 20 },
			} },
		} })
	"#;
	let out = run1(Run {
		guides,
		full: true,
		script: r#"
			E.SetGuide("test/deed"); flush()
			local function shape()
				local a = E.GetStepView(1).goals[1]
				return {
					starter = a.starter and { item = a.starter.item, held = a.starter.held or false } or false,
					line = Polestar.UI.StarterLine(a) or false,
				}
			end
			local r = { missing = shape() }
			stub.world.addItem(1972, 1); flush()
			r.held = shape()
			stub.world.accept(184, {}); flush()
			r.taken = shape()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["missing"], json!({ "starter": false, "line": false }), "nothing changes while the item is not in the bags");
	assert_eq!(
		out["held"],
		json!({ "starter": { "item": "Westfall Deed", "held": true }, "line": "Westfall Deed: in your bags, right-click it" }),
		"while held, the accept carries starter and UI.StarterLine says to right-click it"
	);
	assert_eq!(out["taken"], json!({ "starter": false, "line": false }), "once taken, nothing left to right-click");
}

// Accepting an item-started quest uses up the item. A player who took the quest before the guide reached its
// step (Ursangous met early, #309) never had the item in the bags during that step, so nothing latched the
// collect.
#[test]
fn the_collect_of_a_quest_s_starting_item_is_done_once_the_quest_is_taken_though_the_item_is_gone() {
	let guides = r#"
		Polestar.RegisterGuide({ id = "test/paw", pack = "test", title = "Paw", faction = "Horde", minLevel = 20, maxLevel = 30, steps = {
			{ title = "Ursangous", goals = {
				{ t = "collect", item = 16303, itemName = "Ursangous's Paw", count = 1, map = 1429, x = 40, y = 65 },
				{ t = "accept", quest = 23, title = "Ursangous's Paw", item = 16303, itemName = "Ursangous's Paw" },
			} },
			{ title = "Splintertree Post", goals = {
				{ t = "turnin", quest = 23, title = "Ursangous's Paw", npc = 12696, npcName = "Senani Thunderheart", map = 1429, x = 73, y = 61 },
			} },
		} })
	"#;
	let out = run1(Run {
		guides,
		before: r#"stub.world.faction = "Horde"; stub.world.race = "Orc"; stub.world.class = "HUNTER"; stub.world.level = 27"#,
		script: r#"
			E.SetGuide("test/paw"); flush()
			local r = { fresh = { E.GetStepIndex(), E.GetStepView(1).goals[1].status } }
			stub.world.accept(23, {}); flush()
			r.taken = { E.GetStepIndex(), E.GetStepView(1).goals[1].status }
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["fresh"], json!([1, "active"]), "neither the item nor the quest: get the item");
	assert_eq!(out["taken"], json!([2, "done"]), "the quest in the log: on to its turn-in");
}

#[test]
fn a_taken_quest_does_not_count_for_other_collects_of_its_item() {
	const PAW: &str = r#"item = 16303, itemName = "Paw""#;
	let cases = [
		("two of the item", format!(r#"{{ t = "collect", {PAW}, count = 2 }}, {{ t = "accept", quest = 23, title = "Q", {PAW} }}"#)),
		("a collect after the accept", format!(r#"{{ t = "accept", quest = 23, title = "Q", {PAW} }}, {{ t = "collect", {PAW}, count = 1 }}"#)),
		(
			"another class's accept",
			format!(
				r#"{{ t = "accept", quest = 23, title = "Q", {PAW}, only = {{ classes = {{ "MAGE" }} }} }}, {{ t = "collect", {PAW}, count = 1 }}, {{ t = "accept", quest = 2, title = "Q2", {PAW} }}"#
			),
		),
	];
	for (name, goals) in cases {
		let guides = r#"Polestar.RegisterGuide({ id = "test/paws", pack = "test", title = "Paws", faction = "Horde", minLevel = 20, maxLevel = 30, steps = {
				{ title = "Paws", goals = { {GOALS} } },
				{ title = "Later", goals = { { t = "level", level = 60 } } },
			} })"#
			.replace("{GOALS}", &goals);
		let out = run1(Run {
			guides: &guides,
			before: r#"stub.world.faction = "Horde"; stub.world.race = "Orc"; stub.world.class = "HUNTER"; stub.world.level = 27"#,
			script: r#"
				E.SetGuide("test/paws"); flush()
				stub.world.accept(23, {}); flush()
				local v = E.GetStepView(1)
				for _, gv in ipairs(v.goals) do if gv.t == "collect" then emit({ E.GetStepIndex(), gv.status }) end end
			"#,
			..Default::default()
		});
		assert_eq!(out, json!([1, "active"]), "{name}");
	}
}

// The game's objective names only the item ("Fel Moss: 0/8"); the goal line says where it comes from.
#[test]
fn a_collect_with_a_known_source_names_it_kill_an_enemy_for_the_item_collect_from_a_friend_or_an_object() {
	let guides = r#"
		Polestar.RegisterGuide({ id = "test/src", pack = "test", title = "Src", faction = "Alliance", minLevel = 1, maxLevel = 10, steps = {
			{ title = "Woods", goals = {
				{ t = "collect", quest = 459, title = "The Woodland Protector", item = 3297, itemName = "Fel Moss", count = 8, oi = 1, map = 1438, x = 56, y = 45,
					from = "Grell", fromAlso = "Grellkin", fromKind = "npc", fromFaction = "H" },
				{ t = "collect", item = 159, itemName = "Refreshing Spring Water", count = 2, map = 1429, x = 40, y = 40,
					from = "Innkeeper Farley", fromKind = "npc", fromFaction = "A" },
				{ t = "collect", quest = 36, title = "Westfall Stew", item = 1, itemName = "Oats", count = 1, oi = 1, map = 1436, x = 50, y = 30,
					from = "Sack of Oats", fromKind = "object" },
				{ t = "collect", quest = 36, title = "Westfall Stew", item = 2, itemName = "Peacebloom", count = 1, oi = 2, map = 1436, x = 50, y = 30,
					from = "Peacebloom", fromKind = "object" },
				{ t = "collect", quest = 36, title = "Westfall Stew", item = 3, itemName = "Runed Scroll", count = 1, oi = 3, map = 1436, x = 50, y = 30,
					from = "Aean Swiftriver", fromKind = "npc", fromRank = 2, fromFaction = "A", text = "Get the scroll" },
			} },
		} })
	"#;
	let out = run1(Run {
		guides,
		before: r#"stub.world.faction = "Alliance"; stub.world.race = "NightElf"; stub.world.class = "DRUID"; stub.world.level = 5"#,
		script: r#"
			E.SetGuide("test/src"); flush()
			local v = E.GetStepView(1)
			local r = {}
			for i = 1, 5 do local g = v.goals[i]; r[i] = { g.text, g.source and g.source.inText or false } end
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(
		out,
		json!([
			["Kill Grell or Grellkin for Fel Moss", true],
			["Collect Refreshing Spring Water from Innkeeper Farley", true],
			["Collect Oats from Sack of Oats", true],
			["Collect Peacebloom", false],
			["Get the scroll", false],
		])
	);
}

#[test]
fn registerguide_rejects_malformed_guides_with_a_debug_message_instead_of_erroring() {
	let out = run1(Run {
		guides: "",
		login: false,
		script: r#"
			Polestar.debug = true
			local results = {}
			local function try(def) local ok, err = Polestar.RegisterGuide(def); results[#results + 1] = ok and "ok" or err end
			try("nope")
			try({ title = "No id", steps = { { goals = { { t = "level", level = 2 } } } } })
			try({ id = "test/a", pack = "test", title = "No steps", steps = {} })
			try({ id = "test/b", pack = "test", title = "Empty step", steps = { { goals = {} } } })
			try({ id = "test/c", pack = "test", title = "Bad verb", steps = { { goals = { { t = "dance" } } } } })
			try({ id = "test/d", pack = "test", title = "Missing quest", steps = { { goals = { { t = "accept", title = "X" } } } } })
			try({ id = "test/e", pack = "test", title = "Bad coords", steps = { { goals = { { t = "goto", map = 1, x = 120, y = 5 } } } } })
			try({ id = "test/f", pack = "test", title = "Good", minLevel = 1, maxLevel = 2, steps = { { goals = { { t = "note", text = "hi", extra = 1 } } } } })
			local ids = {}
			for i, h in ipairs(Polestar.Guides.List()) do ids[i] = h.id .. ":" .. h.stepCount .. ":" .. tostring(h.steps) end
			emit({ results = results, ids = ids, debugLines = #stub.messages })
		"#,
		..Default::default()
	});
	assert_eq!(
		out["results"],
		json!([
			"guide is not a table",
			"missing id",
			"no steps",
			"step 1 has no goals",
			"step 1 goal 1: unknown verb dance",
			"step 1 goal 1: accept needs quest",
			"step 1 goal 1: coordinates outside 0-100",
			"ok",
		])
	);
	assert_eq!(out["ids"], json!(["test/f:1:nil"]));
	assert_eq!(out["debugLines"], 7);
}

#[test]
fn completing_a_leveling_guide_chains_to_next_with_guideend_continue_and_stays_with_ask() {
	let guides = r#"
		Polestar.RegisterGuide({ id = "test/a", pack = "test", title = "A", minLevel = 1, maxLevel = 2, next = "test/b", steps = { { goals = { { t = "level", level = 2 } } } } })
		Polestar.RegisterGuide({ id = "test/b", pack = "test", title = "B", minLevel = 2, maxLevel = 3, steps = { { goals = { { t = "level", level = 3 } } } } })
	"#;
	const CONTINUE: &str = r#"PolestarDB = { schema = 1, settings = { behavior = { guideEnd = "continue" } } }"#;
	let on = run1(Run {
		guides,
		saved: Some(CONTINUE),
		script: r#"takeLog(); stub.world.setLevel(2); flush()
			emit({ log = takeLog(), guide = E.GetGuide().id, stored = PolestarCharDB.guide, index = E.GetStepIndex() })"#,
		..Default::default()
	});
	assert_eq!(
		on,
		json!({
			"log": ["STEP_CHANGED nil", "GUIDE_COMPLETED test/a", "GUIDE_CHANGED test/b", "STEP_CHANGED 1"],
			"guide": "test/b",
			"stored": "test/b",
			"index": 1,
		})
	);

	// "Ask me" (the default): the finished guide stays for the guide-end window (engine-guide-end.rs).
	let ask = run1(Run {
		guides,
		script: r#"takeLog(); stub.world.setLevel(2); flush()
			emit({ log = takeLog(), guide = E.GetGuide().id })"#,
		..Default::default()
	});
	assert_eq!(ask, json!({ "log": ["STEP_CHANGED nil", "GUIDE_COMPLETED test/a"], "guide": "test/a" }));

	let at_login = |saved: &str| run1(Run { guides, before: "w.level = 2", saved: Some(saved), script: "emit({ log = takeLog(), guide = E.GetGuide().id })", ..Default::default() });
	assert_eq!(
		at_login(&format!("{CONTINUE}\nPolestarCharDB = {{ schema = 1, guide = \"test/a\" }}")),
		json!({
			"log": ["GUIDE_CHANGED test/a", "GUIDE_COMPLETED test/a", "GUIDE_CHANGED test/b", "STEP_CHANGED 1"],
			"guide": "test/b",
		})
	);
	assert_eq!(at_login(r#"PolestarCharDB = { schema = 1, guide = "test/a" }"#), json!({ "log": ["GUIDE_CHANGED test/a", "GUIDE_COMPLETED test/a"], "guide": "test/a" }));

	// Picking a finished guide by hand reports it complete but stays on it.
	let picked = run1(Run {
		guides,
		before: "w.level = 2",
		saved: Some("PolestarDB = { schema = 1, settings = { behavior = { autoSelectGuide = false } } }"),
		script: r#"takeLog(); E.SetGuide("test/a")
			emit({ log = takeLog(), guide = E.GetGuide().id })"#,
		..Default::default()
	});
	assert_eq!(picked, json!({ "log": ["GUIDE_CHANGED test/a", "GUIDE_COMPLETED test/a"], "guide": "test/a" }));
}

#[test]
fn prev_next_skip_and_goto_move_the_current_step_only_skip_saves_a_skip_goto_ahead_looks_without_skipping() {
	let out = run1(Run {
		before: "w.complete({ 783 }); w.onQuest(7, { 10 })",
		script: r#"
			local trail = {}
			local function mark(label) trail[#trail + 1] = label .. "=" .. tostring(E.GetStepIndex()) end
			mark("start")
			E.Prev(); mark("prev")
			local pinnedStatus = E.GetStepView(2).status
			E.Next(); mark("next")
			E.Skip(); mark("skip")
			local skippedStatus = E.GetStepView(3).status
			local stored = PolestarCharDB.skipped["test/01-northshire"][3]
			E.Goto(3); mark("goto3")
			E.Goto(6); mark("goto6")
			local jumped = { E.GetStepView(3).status, E.GetStepView(4).status, E.GetStepView(5).status, E.GetLiveStep() }
			E.Prev(); mark("prev")
			E.Next(); mark("next")
			SlashCmdList.POLESTAR("reset")
			mark("reset")
			emit({ trail = trail, pinnedStatus = pinnedStatus, skippedStatus = skippedStatus, stored = stored, jumped = jumped,
				skipped = PolestarCharDB.skipped["test/01-northshire"] == nil })
		"#,
		..Default::default()
	});
	assert_eq!(
		out,
		json!({
			"trail": ["start=3", "prev=2", "next=3", "skip=4", "goto3=3", "goto6=6", "prev=4", "next=6", "reset=3"],
			"pinnedStatus": "current",
			"skippedStatus": "skipped",
			"stored": true,
			"jumped": ["upcoming", "upcoming", "na", 3],
			"skipped": true,
		})
	);
}

#[test]
fn prev_walks_back_over_every_applicable_step_done_or_skipped_and_next_walks_the_same_steps_forward_without_touching_skips() {
	let guides = r#"
		local function accept(q, extra)
			local goal = { t = "accept", quest = q, title = "Quest " .. q }
			local step = { goals = { goal } }
			for k, v in pairs(extra or {}) do step[k] = v end
			return step
		end
		Polestar.RegisterGuide({ id = "test/walk", pack = "test", title = "Walk", minLevel = 1, maxLevel = 60, steps = {
			accept(901),                                 -- done (turned in)
			accept(902),                                 -- open, skipped earlier
			accept(903, { only = { classes = { "MAGE" } } }), -- not for a Warrior
			accept(904),                                 -- done (in the log)
			accept(905),                                 -- open: the computed step
			accept(906),
		} })
	"#;
	let out = run1(Run {
		guides,
		before: "w.complete({ 901 }); w.onQuest(904, {})",
		saved: Some(r#"PolestarCharDB = { schema = 1, guide = "test/walk", skipped = { ["test/walk"] = { [2] = true } } }"#),
		script: r#"
			local back, forward = {}, {}
			local start = E.GetStepIndex()
			for k = 1, 4 do E.Prev(); flush(); back[k] = E.GetStepIndex() .. ":" .. E.GetStepView(E.GetStepIndex()).goals[1].status end
			for k = 1, 3 do E.Next(); flush(); forward[k] = E.GetStepIndex() end
			local skips = {}
			for s in pairs(PolestarCharDB.skipped["test/walk"]) do skips[#skips + 1] = s end
			table.sort(skips)
			E.Next(); flush()
			local after = {}
			for s in pairs(PolestarCharDB.skipped["test/walk"]) do after[#after + 1] = s end
			emit({ start = start, back = back, forward = forward, skips = skips, skipNext = E.GetStepIndex(), live = E.GetLiveStep(), after = after })
		"#,
		..Default::default()
	});
	assert_eq!(
		out,
		json!({
			"start": 5,
			// Step 3 is Mage-only; the skipped step 2 is shown, not un-skipped.
			"back": ["4:done", "2:active", "1:done", "1:done"],
			"forward": [2, 4, 5],
			"skips": [2],
			"skipNext": 6, // Next on the live step looks ahead...
			"live": 5,
			"after": [2], // ...and skips nothing
		})
	);
}

// An imported guide's getfp without a taxi node names the town by its first words ("Chillwind"); the flight map
// names it "Chillwind Camp, Western Plaguelands". Learnt there, the step is done (an imported step stayed); a
// part of a word ("Chill") is not that town.
#[test]
fn a_getfp_naming_the_first_words_of_its_town_is_done_when_that_flight_path_is_learnt() {
	let guide = r#"
		Polestar.RegisterGuide({ id = "test/shortfp", pack = "test", title = "Short", minLevel = 1, maxLevel = 60, steps = {
			{ goals = { { t = "getfp", location = "Chill" } } },
			{ goals = { { t = "getfp", location = "Chillwind" } } },
			{ goals = { { t = "level", level = 99 } } },
		} })
	"#;
	let out = run1(Run {
		guides: guide,
		script: r#"
			local w = stub.world
			local trail = { E.GetStepIndex() }
			E.Skip(); flush(); trail[#trail + 1] = E.GetStepIndex()
			w.taxi(12596, "Chillwind Camp, Western Plaguelands", { "Southshore, Hillsbrad" }); w.close(); flush()
			trail[#trail + 1] = E.GetStepIndex()
			emit({ trail = trail, chill = E.GetStepView(1).goals[1].status })
		"#,
		..Default::default()
	});
	assert_eq!(out["trail"], json!([1, 2, 3]));
	assert_ne!(out["chill"], json!("done"));
}

#[test]
fn talk_sethome_getfp_fly_vendor_buy_collect_and_hearth_complete_from_interactions() {
	let guide = r#"
		Polestar.RegisterGuide({ id = "test/actions", pack = "test", title = "Actions", minLevel = 1, maxLevel = 10, steps = {
			{ goals = { { t = "talk", npc = 197, npcName = "Marshal McBride" } } },
			{ goals = { { t = "sethome", location = "Goldshire", npc = 295, npcName = "Innkeeper Farley" } } },
			{ goals = { { t = "getfp", location = "Stormwind", npc = 352, npcName = "Dungar Longdrink" } } },
			{ goals = { { t = "fly", location = "Stormwind City" } } },
			{ goals = { { t = "vendor", npc = 54, npcName = "Corina Steele" } } },
			{ goals = { { t = "buy", item = 159, itemName = "Refreshing Spring Water", count = 5 } } },
			{ goals = { { t = "collect", item = 750, itemName = "Tough Wolf Meat", count = 3 } } },
			{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
			{ goals = { { t = "level", level = 99 } } },
		} })
	"#;
	let out = run1(Run {
		guides: guide,
		script: r#"
			local w = stub.world
			local trail = {}
			local function mark(label) trail[#trail + 1] = label .. "=" .. tostring(E.GetStepIndex()) end
			w.merchant(54); w.close(); flush(); mark("early-vendor")
			w.gossip(198); w.close(); flush(); mark("wrong-npc")
			-- Opening the NPC's chat is not talking to them: picking an option is (#741).
			w.gossip(197, { options = { { name = "Tell me about Northshire." } } }); flush(); mark("talk-open")
			C_GossipInfo.SelectOption(1); flush(); w.close(); mark("talk")
			w.bind("Goldshire"); flush(); mark("bind")
			w.taxi(352, "Stormwind, Elwynn", { "Sentinel Hill, Westfall" }); w.close(); flush(); mark("fp")
			w.setZone("Stormwind City", "Trade District"); flush(); mark("fly")
			w.merchant(54); w.close(); flush(); mark("vendor")
			w.addItem(159, 5); flush(); mark("buy")
			w.addItem(750, 2); flush(); mark("collect-2")
			local progress = E.GetStepView(7).goals[1].progress
			w.addItem(750, 1); flush(); mark("collect-3")
			w.setZone("Elwynn Forest", "Goldshire"); flush(); mark("hearth")
			-- Conditions that stop holding later do not reopen passed steps.
			w.bind("Stormwind City"); w.items[159] = 0; w.items[750] = 0; w.addItem(1, 1)
			w.setZone("Westfall", "Sentinel Hill"); flush(); mark("moved-on")
			local texts = {}
			for i = 1, 8 do texts[i] = E.GetStepView(i).goals[1].text end
			emit({ trail = trail, fp = PolestarCharDB.flags.fp, progress = progress, texts = texts })
		"#,
		..Default::default()
	});
	assert_eq!(out["trail"], json!(["early-vendor=1", "wrong-npc=1", "talk-open=1", "talk=2", "bind=3", "fp=4", "fly=5", "vendor=6", "buy=7", "collect-2=7", "collect-3=8", "hearth=9", "moved-on=9"]));
	assert_eq!(out["fp"], json!({ "Stormwind, Elwynn": true }));
	assert_eq!(out["progress"], json!({ "cur": 2, "max": 3, "kind": "count" }));
	// The buy and the collect stay done with their items gone (latched): no progress bar shows their count
	// then, so the text says it. A buy the route passed before the player bought it read "Buy Soothing
	// Spices" with no count, and the player bought one of three (#1631).
	assert_eq!(
		out["texts"],
		json!([
			"Talk to Marshal McBride",
			"Set your home to Goldshire",
			"Get the flight path at Stormwind",
			"Fly to Stormwind City",
			"Sell and repair at Corina Steele",
			"Buy 5 Refreshing Spring Water",
			"Collect 3 Tough Wolf Meat",
			"Hearth to Goldshire",
		])
	);
}

// #1298: the bind confirmation closes the innkeeper's window before HEARTHSTONE_BOUND, so the "npc" unit is gone
// then (every bind the Recorder saw). The innkeeper is the last NPC window closed within 2 minutes; a bind
// location that does not read as the goal's place ("Lakeshire Inn") still completes the goal bound at its inn.
#[test]
fn t_1298_a_bind_after_the_innkeeper_s_window_closed_completes_the_sethome_at_that_innkeeper_only() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/bind", pack = "test", title = "Bind", minLevel = 1, maxLevel = 30, steps = {
				{ goals = { { t = "sethome", location = "Lakeshire", npc = 6727, npcName = "Innkeeper Brianna" } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/bind"); flush()
			local r = {}
			w.gossip(54); w.close(); w.bind("Lakeshire Inn"); flush()
			r.otherNpc = E.GetStepIndex()
			w.gossip(6727); w.close(); stub.advance(130); w.bind("Lakeshire Inn"); flush()
			r.longAgo = E.GetStepIndex()
			w.gossip(6727); w.close(); w.bind("Lakeshire Inn"); flush()
			r.innkeeper = E.GetStepIndex()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "otherNpc": 1, "longAgo": 1, "innkeeper": 2 }));
}

// #859: Desperate Times (92640) asks to speak with Valennia, then the Windshapers (Ayessa), then the High
// Order (Elaadrin), and the client lists each line only once the one before it is done. A quest `talk` goal
// reads its quest-log line; talking checks it off only on a line the client does not list yet, with every
// line before it finished.
const DESPERATE_TIMES: &str = r#"
	Polestar.RegisterGuide({ id = "test/talkq", pack = "test", title = "Talk objectives", minLevel = 1, maxLevel = 90, steps = {
		{ goals = {
			{ t = "talk", npc = 252383, npcName = "Valennia", quest = 92640, title = "Desperate Times", oi = 1 },
			{ t = "talk", npc = 251968, npcName = "Ayessa", quest = 92640, title = "Desperate Times", oi = 2 },
			{ t = "talk", npc = 252475, npcName = "Elaadrin", quest = 92640, title = "Desperate Times", oi = 3 },
		} },
		{ goals = { { t = "level", level = 99 } } },
	} })
"#;

#[test]
fn t_859_a_quest_talk_goal_ticks_from_its_quest_log_line_and_a_talk_counts_only_on_a_line_the_client_does_not_list_yet() {
	let out = run1(Run {
		guides: DESPERATE_TIMES,
		before: r#"w.titles[92640] = "Desperate Times"; w.onQuest(92640, { { text = "Speak with Valennia", required = 1 } })"#,
		script: r#"
			local w = stub.world
			-- The game's ready flag, not the stub's (every listed line finished): a line not revealed yet is open.
			C_QuestLog.ReadyForTurnIn = function() return false end
			C_QuestLog.IsComplete = C_QuestLog.ReadyForTurnIn
			local trail = {}
			local function mark(label)
				local s = ""
				for _, g in ipairs(E.GetStepView(1).goals) do s = s .. (g.status == "done" and "x" or "-") end
				trail[#trail + 1] = label .. "=" .. s
			end
			local function talk(npc)
				w.gossip(npc, { options = { { name = "I am ready." } } }); flush()
				C_GossipInfo.SelectOption(1); w.close(); flush()
			end
			local TEXT = { "Speak with Valennia", "Recruit the Windshapers", "Recruit the High Order" }
			local function lines(...)
				local objs = {}
				for i, n in ipairs({ ... }) do
					objs[i] = { text = TEXT[i], type = "monster", numRequired = 1, numFulfilled = n, finished = n >= 1 }
				end
				w.log[92640].objectives = objs
				stub.fire("QUEST_LOG_UPDATE"); flush()
			end
			local view = E.GetStepView(1).goals[1]
			mark("start")
			talk(252475); mark("elaadrin-first")     -- line 3 not listed, line 1 open: the game does not count it
			talk(252383); mark("valennia")           -- line 1 listed: its state decides
			lines(1, 0); mark("line1")
			talk(252475); mark("elaadrin-early")     -- line 2 still open
			talk(251968); mark("ayessa")             -- line 2 listed: its state decides
			lines(1, 1); mark("line2")
			talk(252475); mark("elaadrin")           -- line 3 not listed yet, lines 1 and 2 finished
			emit({ trail = trail, at = E.GetStepIndex(), text = view.text, detail = view.detail })
		"#,
		..Default::default()
	});
	assert_eq!(out["trail"], json!(["start=---", "elaadrin-first=---", "valennia=---", "line1=x--", "elaadrin-early=x--", "ayessa=x--", "line2=xx-", "elaadrin=xxx"]));
	assert_eq!(out["at"], 2);
	assert_eq!(out["text"], "Talk to Valennia");
	assert_eq!(out["detail"], "for “Desperate Times”");

	// The quest ready for turn-in: every talk goal is done, the lines the client never listed too.
	let ready = run1(Run {
		guides: DESPERATE_TIMES,
		before: r#"w.titles[92640] = "Desperate Times"; w.onQuest(92640, { { required = 1, fulfilled = 1 }, { required = 1, fulfilled = 1 } })"#,
		script: r#"
			local s = {}
			for i, g in ipairs(E.GetStepView(1).goals) do s[i] = g.status end
			emit({ s = s, at = E.GetStepIndex() })
		"#,
		..Default::default()
	});
	assert_eq!(ready, json!({ "s": ["done", "done", "done"], "at": 2 }));
}

#[test]
fn a_step_that_hearths_and_then_flies_completes_when_the_flight_lands_the_hearth_counts_as_done_once_a_later_goal_is() {
	let guide = r#"
		Polestar.RegisterGuide({ id = "test/travel", pack = "test", title = "Travel", minLevel = 1, maxLevel = 10, steps = {
			{ goals = { { t = "hearth", location = "Goldshire" }, { t = "fly", location = "Stormwind City" } } },
			{ goals = { { t = "level", level = 99 } } },
		} })
	"#;
	let out = run1(Run {
		guides: guide,
		script: r#"
			local w = stub.world
			w.setZone("Elwynn Forest", "Goldshire"); flush()
			local atInn = { E.GetStepIndex(), E.GetStepView(1).goals[1].status, E.GetStepView(1).goals[2].status }
			w.setZone("Stormwind City", "Trade District"); flush()
			emit({ atInn = atInn, landed = E.GetStepIndex() })
		"#,
		..Default::default()
	});
	// At the inn the flight is still to do; once it lands the inn is behind the player, yet the step is done
	// and the guide moves on.
	assert_eq!(out, json!({ "atInn": [1, "done", "active"], "landed": 2 }));
}

// #362: Body and Heart's Darkshore leg, `fly Auberdine` -> work outside the town; Goldshire stands in for
// Auberdine.
const LANDED: &str = r#"
	Polestar.RegisterGuide({ id = "test/landed", pack = "test", title = "Landed", minLevel = 1, maxLevel = 10, steps = {
		{ goals = {
			{ t = "fly", location = "Goldshire", npc = 352, npcName = "Dungar Longdrink", map = 1453, x = 66, y = 62 },
			{ t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 47.6, y = 35.1 },
		} },
		{ goals = { { t = "level", level = 99 } } },
	} })
"#;

#[test]
fn a_flight_that_landed_stays_done_when_the_player_walks_out_of_the_town_and_across_a_reload_while_the_step_goes_on_362() {
	let first = run1(Run {
		guides: LANDED,
		before: r#"w.onQuest(7, { { required = 10, fulfilled = 0 } }); w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/landed"); flush()
			local function state() return { E.GetStepIndex(), E.GetStepView(1).goals[1].status, E.GetWaypoint().goalIndex } end
			local r = { before = state() }
			w.setZone("Elwynn Forest", "Goldshire"); flush()
			r.landed = state()
			w.setZone("Elwynn Forest", ""); flush()
			r.left = state()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(first, json!({ "before": [1, "active", 1], "landed": [1, "done", 2], "left": [1, "done", 2] }));

	let reloaded = run1(Run {
		guides: LANDED,
		before: r#"w.onQuest(7, { { required = 10, fulfilled = 3 } }); w.setZone("Elwynn Forest", "")"#,
		saved: Some(r#"PolestarCharDB = { schema = 1, tabs = { "test/landed" }, activeTab = 1, manual = { ["test/landed"] = { ["1:1"] = true } } }"#),
		script: "emit({ E.GetStepIndex(), E.GetStepView(1).goals[1].status, E.GetWaypoint().goalIndex })",
		..Default::default()
	});
	assert_eq!(reloaded, json!([1, "done", 2]));
}

#[test]
fn a_flight_looked_at_ahead_while_standing_at_its_end_is_not_latched_362() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/ahead", pack = "test", title = "Ahead", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 47.6, y = 35.1 } } },
				{ goals = { { t = "fly", location = "Goldshire" }, { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.onQuest(7, { { required = 10, fulfilled = 0 } }); w.setZone("Elwynn Forest", "Goldshire")"#,
		script: r#"
			E.SetGuide("test/ahead"); flush()
			E.Goto(2); flush()
			local looked = { E.GetStepIndex(), E.GetStepView(2).goals[1].status }
			stub.world.setZone("Elwynn Forest", ""); flush()
			emit({ looked = looked, latches = PolestarCharDB.manual["test/ahead"] or {} })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "looked": [2, "done"], "latches": {} }));
}

#[test]
fn a_hearth_that_landed_stays_done_when_the_player_walks_out_of_the_inn_s_town_while_the_step_goes_on_362() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearthed", pack = "test", title = "Hearthed", minLevel = 1, maxLevel = 10, steps = {
				{ goals = {
					{ t = "hearth", location = "Goldshire" },
					{ t = "kill", target = "Kobold Vermin", npc = 6, count = 10, quest = 7, oi = 1, map = 1429, x = 47.6, y = 35.1 },
				} },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.onQuest(7, { { required = 10, fulfilled = 0 } }); w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/hearthed"); flush()
			local function state() return { E.GetStepIndex(), E.GetStepView(1).goals[1].status, E.GetWaypoint().goalIndex } end
			local r = { before = state() }
			w.setZone("Elwynn Forest", "Goldshire"); flush()
			r.landed = state()
			w.setZone("Elwynn Forest", ""); flush()
			r.left = state()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "before": [1, "active", 2], "landed": [1, "done", 2], "left": [1, "done", 2] }));
}

#[test]
fn hotline_s_report_576_a_hearth_step_while_the_hearthstone_waits_says_how_long_and_walks_the_arrow_to_the_inn_once_it_is_ready_both_go() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-cd", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				-- A note beside the hearth keeps the step (a hearth-only step is hidden: Own.hearthOnly).
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "hearth", location = "Nowhere Inn" }, { t = "note", text = "Somewhere." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local w = stub.world
			-- The Hearthstone (QoL/Hearth.lua) and the inns (Nav/Travel.lua), as the test sets them.
			local hs = { have = true, remaining = 23 * 60 - 20 }
			Polestar.QoL = Polestar.QoL or {}
			Polestar.QoL.GetHearth = function() return hs end
			Polestar.Nav = Polestar.Nav or {}
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 } end
			end
			local function changed() Polestar.Fire("QOL_HEARTH_CHANGED"); flush() end
			local function state()
				local g, wp = E.GetStepView(E.GetStepIndex()).goals[1], E.GetWaypoint()
				return { line = g.hearthText or false, arrow = wp and { wp.map, wp.x, wp.y, wp.label } or false }
			end
			E.SetGuide("test/hearth-cd"); flush()
			local r = { waiting = state() }
			hs.remaining = 30; changed()
			r.soon = state()
			hs.remaining = 0; changed()
			r.ready = state()
			hs.have = false; changed()
			r.none = state()
			-- walking into the inn's town checks the step off, as hearthing does
			hs.have, hs.remaining = true, 600; changed()
			w.setZone("Elwynn Forest", "Goldshire"); flush()
			r.walked = E.GetStepIndex()
			-- an inn the data does not know: the time left, no arrow
			r.unknown = state()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["waiting"], json!({ "line": "Hearthstone ready in 23 min: walk to the inn, or wait for it", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"] }));
	assert_eq!(out["soon"], json!({ "line": "Hearthstone ready in under a minute: walk to the inn, or wait for it", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"] }));
	assert_eq!(out["ready"], json!({ "line": false, "arrow": false }), "ready: the hearth step as before");
	assert_eq!(out["none"], json!({ "line": "No Hearthstone in your bags: walk to the inn", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"] }));
	assert_eq!(out["walked"], 2, "arriving in Goldshire on foot checks the hearth off");
	assert_eq!(out["unknown"], json!({ "line": "Hearthstone ready in 10 min", "arrow": false }));
}

// A character with the riding skill (line 762) reads ride where the walker reads walk: the line under the hearth goal
// and the arrow's label above it agree.
#[test]
fn a_hearth_step_while_the_hearthstone_waits_or_is_not_in_the_bags_says_ride_to_the_inn_for_a_character_who_can_ride() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-ride", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			Polestar.Compat.GetSkillRank = function(line) if line == 762 then return 75, 75 end end
			local hs = { have = true, remaining = 23 * 60 - 20 }
			Polestar.QoL = Polestar.QoL or {}
			Polestar.QoL.GetHearth = function() return hs end
			Polestar.Nav = Polestar.Nav or {}
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 } end
			end
			local function changed() Polestar.Fire("QOL_HEARTH_CHANGED"); flush() end
			local function state()
				local g, wp = E.GetStepView(E.GetStepIndex()).goals[1], E.GetWaypoint()
				return { line = g.hearthText or false, arrow = wp and { wp.map, wp.x, wp.y, wp.label } or false }
			end
			E.SetGuide("test/hearth-ride"); flush()
			local r = { waiting = state() }
			hs.have = false; changed()
			r.none = state()
			-- a ghost walks (Nav/Travel.lua), the line and the arrow alike
			Polestar.Nav.travel = { IsGhost = function() return true end }; changed()
			r.ghost = state()
			emit(r)
		"#,
		..Default::default()
	});
	let ride = json!([1429, 43.8, 65.8, "Ride to Goldshire"]);
	assert_eq!(out["waiting"], json!({ "line": "Hearthstone ready in 23 min: ride to the inn, or wait for it", "arrow": ride }));
	assert_eq!(out["none"], json!({ "line": "No Hearthstone in your bags: ride to the inn", "arrow": ride }));
	assert_eq!(out["ghost"], json!({ "line": "No Hearthstone in your bags: walk to the inn", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"] }), "a ghost walks");
}

// A Shaman's Astral Recall does a hearth step as the Hearthstone does (players asked on Discord, 2026-11-13): while the
// Hearthstone waits, or is not in the bags, and Astral Recall is ready, the step says "Cast Astral Recall" and the arrow
// does not walk to the inn; with Astral Recall cooling down too, the Hearthstone's wait as before.
#[test]
fn a_hearth_step_while_the_hearthstone_waits_and_astral_recall_is_ready_names_the_spell_and_walks_nowhere() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-recall", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local hs = { have = true, remaining = 23 * 60 - 20 }
			Polestar.QoL = Polestar.QoL or {}
			Polestar.QoL.GetHearth = function() return hs end
			Polestar.Nav = Polestar.Nav or {}
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 } end
			end
			local recall = { spell = 556, name = "Astral Recall", cast = 10, ready = 0, bind = true }
			Polestar.Transit = Polestar.Transit or {}
			Polestar.Transit.Teleports = function() return { recall } end
			local function changed() Polestar.Fire("QOL_HEARTH_CHANGED"); flush() end
			local function state()
				local g, wp = E.GetStepView(E.GetStepIndex()).goals[1], E.GetWaypoint()
				return { line = g.hearthText or false, arrow = wp and { wp.map, wp.x, wp.y, wp.label } or false }
			end
			E.SetGuide("test/hearth-recall"); flush()
			local r = { recall = state() }
			recall.ready = 300; changed()
			r.bothWait = state()
			recall.ready = 0; hs.have = false; changed()
			r.noStone = state()
			hs.have, hs.remaining = true, 0; changed()
			r.stoneReady = state()
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["recall"], json!({ "line": "Cast Astral Recall", "arrow": false }));
	assert_eq!(out["bothWait"], json!({ "line": "Hearthstone ready in 23 min: walk to the inn, or wait for it", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"] }));
	assert_eq!(out["noStone"], json!({ "line": "Cast Astral Recall", "arrow": false }));
	assert_eq!(out["stoneReady"], json!({ "line": false, "arrow": false }), "the Hearthstone ready: the hearth step as before");
}

// Astral Recall is a Shaman's spell and never shows for another class: a hearth step reads it (Own.bindRecall) only from
// Nav/Transit.lua's Teleports, which lists a spell only when the client's spell book has it (Core/Compat.lua's
// IsSpellKnown), whatever the class. With the whole addon (the real Transit and the travel data's Astral Recall): a
// Warrior whose spell book the stub says nothing about, and a Shaman who has not learned it yet, with the Hearthstone
// waiting or not in the bags, get the Hearthstone's own line and the walk to the inn, never "Cast Astral Recall"; the
// Shaman who has learned it gets the spell, so the spell book is what keeps it from the others.
#[test]
fn a_hearth_step_never_offers_astral_recall_to_another_class_or_a_shaman_who_has_not_learned_it_only_once_the_spell_book_has_it() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-class", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"stub.clientBuild = "70532"; w.setZone("Stormwind City", "Trade District")"#,
		full: true,
		script: r#"
			local w = stub.world
			local hs = { have = true, remaining = 23 * 60 - 20 }
			Polestar.QoL.GetHearth = function() return hs end
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 } end
			end
			local function changed() Polestar.Fire("QOL_HEARTH_CHANGED"); flush() end
			local function state()
				local g, wp = E.GetStepView(E.GetStepIndex()).goals[1], E.GetWaypoint()
				local listed = {}
				for _, t in ipairs(Polestar.Transit.Teleports()) do listed[#listed + 1] = t.name end
				return { line = g.hearthText or false, arrow = wp and { wp.map, wp.x, wp.y, wp.label } or false, listed = table.concat(listed, ",") }
			end
			E.SetGuide("test/hearth-class"); flush()
			local r = { warrior = state() }
			hs.have = false; changed()
			r.warriorNoStone = state()
			w.class, w.className, w.classID = "SHAMAN", "Shaman", 7
			hs.have = true; changed()
			r.shaman = state()
			hs.have = false; changed()
			r.shamanNoStone = state()
			w.learnSpell(556)
			hs.have = true; changed()
			r.learned = state()
			emit(r)
		"#,
		..Default::default()
	});
	let wait = json!({ "line": "Hearthstone ready in 23 min, sooner than the 28 min trip: wait for it", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"], "listed": "" });
	let no_stone = json!({ "line": "No Hearthstone in your bags: walk to the inn", "arrow": [1429, 43.8, 65.8, "Walk to Goldshire"], "listed": "" });
	assert_eq!(out["warrior"], wait, "a Warrior, the stub saying nothing about the spell: the Hearthstone's wait");
	assert_eq!(out["warriorNoStone"], no_stone, "a Warrior without a Hearthstone: the walk to the inn");
	assert_eq!(out["shaman"], wait, "a Shaman who has not learned it: the Hearthstone's wait");
	assert_eq!(out["shamanNoStone"], no_stone, "a Shaman who has not learned it, without a Hearthstone: the walk to the inn");
	assert_eq!(out["learned"], json!({ "line": "Cast Astral Recall", "arrow": false, "listed": "Astral Recall" }), "learned: the spell");
}

#[test]
fn a_hearth_step_weighs_the_hearthstone_against_the_trip_set_off_while_it_waits_longer_wait_when_it_is_sooner_travel_when_the_inn_is_close() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-trip", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local hs = { have = true, remaining = 20 * 60 }
			Polestar.QoL = Polestar.QoL or {}
			Polestar.QoL.GetHearth = function() return hs end
			-- The way to the inn without the Hearthstone, as Nav plans it (seconds); noHearth asked for.
			local trip, asked = 9 * 60, {}
			Polestar.Nav = Polestar.Nav or {}
			Polestar.Nav.HEARTH_SECONDS, Polestar.Nav.HEARTH_MARGIN, Polestar.Nav.HEARTH_MIN_TRIP = 15, 120, 180
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 } end
			end
			Polestar.Nav.EstimateTravel = function(from, to, budgeted, noHearth)
				asked[#asked + 1] = (from == nil and to.map == 1429 and noHearth == true) and "noHearth" or "other"
				return trip
			end
			local function changed() Polestar.Fire("QOL_HEARTH_CHANGED"); flush() end
			local function state()
				local g, wp = E.GetStepView(1).goals[1], E.GetWaypoint()
				return { line = g.hearthText or false, arrow = wp and wp.label or false }
			end
			E.SetGuide("test/hearth-trip"); flush()
			local r = { longer = state() }
			trip = 30 * 60; changed()
			r.sooner = state()
			hs.remaining = 0; trip = 90; changed()
			r.close = state()
			trip = 170; changed()
			r.mid = state()
			trip = 4 * 60; changed()
			r.over = state()
			trip = 20 * 60; changed()
			r.far = state()
			r.asked = asked[1]
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["longer"], json!({ "line": "Hearthstone ready in 20 min; the trip takes 9 min: set off now", "arrow": "Walk to Goldshire" }));
	assert_eq!(out["sooner"], json!({ "line": "Hearthstone ready in 20 min, sooner than the 30 min trip: wait for it", "arrow": "Walk to Goldshire" }));
	assert_eq!(out["close"], json!({ "line": "The inn is only 2 min away: travel there and keep the Hearthstone", "arrow": "Walk to Goldshire" }));
	assert_eq!(out["mid"], json!({ "line": "The inn is only 3 min away: travel there and keep the Hearthstone", "arrow": "Walk to Goldshire" }), "under 3 minutes the cooldown is worth more");
	assert_eq!(out["over"], json!({ "line": false, "arrow": false }), "a 4-minute trip with the Hearthstone ready: hearth (#1096)");
	assert_eq!(out["far"], json!({ "line": false, "arrow": false }), "a long trip with the Hearthstone ready: hearth");
	assert_eq!(out["asked"], "noHearth");
}

// Fitz (0.3.3): hearthing is no step of its own. A step whose only goals are `hearth` is hidden like an along
// step: no number, not counted, never paged to and never the live step (the arrow's route to the next step
// hearths when it pays, Nav/Travel.lua). `sethome` stays a step; so does a hearth with another goal.
#[test]
fn a_hearth_only_step_is_never_paged_to_counted_or_live() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-hidden", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "talk", npc = 197, npcName = "Marshal McBride" } } },
				{ title = "Hearth to Goldshire", goals = { { t = "hearth", location = "Goldshire" } } },
				{ goals = { { t = "sethome", location = "Goldshire", npc = 295, npcName = "Innkeeper Farley" } } },
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "fly", location = "Stormwind City" } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/hearth-hidden"); flush()
			local function no(s) local n, hidden = E.StepNumber(s); return { n, hidden } end
			local r = { numbers = { no(1), no(2), no(3), no(4), no(5) }, total = E.StepTotal() }
			E.Next(); flush()
			r.next = E.GetStepIndex()
			E.Prev(); flush()
			r.prev = E.GetStepIndex()
			E.Goto(2); flush()
			r.goto2 = E.GetStepIndex()
			w.gossip(197, { options = { { name = "Tell me about Northshire." } } }); flush()
			C_GossipInfo.SelectOption(1); flush(); w.close()
			r.live = E.GetLiveStep()
			local _, total = E.GetProgress()
			r.progressTotal = total
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["numbers"], json!([[1, false], [2, true], [2, false], [3, false], [4, false]]));
	assert_eq!(out["total"], 4);
	assert_eq!(out["next"], 3, "Next from step 1 passes over the hearth");
	assert_eq!(out["prev"], 1);
	assert_eq!(out["goto2"], 1, "Goto refuses it");
	assert_eq!(out["live"], 3, "talking to McBride moves the live step past the hearth to the sethome");
	assert_eq!(out["progressTotal"], 4);
}

#[test]
fn a_flight_that_lands_while_the_player_looks_ahead_at_another_step_still_counts_for_its_own_step_362() {
	let out = run1(Run {
		guides: LANDED,
		before: r#"w.onQuest(7, { { required = 10, fulfilled = 0 } }); w.setZone("Stormwind City", "Trade District")"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/landed"); flush()
			E.Goto(2); flush()
			w.setZone("Elwynn Forest", "Goldshire"); flush()
			w.setZone("Elwynn Forest", ""); flush()
			local ahead = { E.GetStepIndex(), E.GetStepView(1).goals[1].status }
			E.Goto(1); flush()
			emit({ ahead = ahead, back = { E.GetStepIndex(), E.GetStepView(1).goals[1].status, E.GetWaypoint().goalIndex } })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "ahead": [2, "done"], "back": [1, "done", 2] }));
}

#[test]
fn bursts_of_quest_events_are_coalesced_to_at_most_10_evaluations_per_second() {
	let out = run1(Run {
		script: r#"
			local n = 0
			local real = Polestar.Compat.GetPlayerInfo
			Polestar.Compat.GetPlayerInfo = function() n = n + 1; return real() end
			for i = 1, 100 do
				stub.fire("QUEST_LOG_UPDATE")
				stub.advance(0.01)
			end
			emit(n)
		"#,
		..Default::default()
	});
	let n = out.as_f64().unwrap();
	assert!((5.0..=11.0).contains(&n), "evaluations: {out}");
}

#[test]
fn slash_commands_drive_the_engine_and_report_status() {
	let both = format!("{NORTHSHIRE}{ELWYNN}");
	let out = run1(Run {
		guides: &both,
		before: "w.complete({ 783 }); w.onQuest(7, { { required = 10, fulfilled = 4 } })",
		script: r#"
			stub.messages = {}
			SlashCmdList.POLESTAR("status")
			local status = stub.messages
			stub.messages = {}
			SlashCmdList.POLESTAR("skip")
			local afterSkip = E.GetStepIndex()
			SlashCmdList.POLESTAR("prev")
			local afterPrev = E.GetStepIndex()
			SlashCmdList.POLESTAR("guide nope")
			SlashCmdList.POLESTAR("guide test/02-elwynn")
			local exact = E.GetGuide().id
			SlashCmdList.POLESTAR("guide test/01-northshire")
			SlashCmdList.POLESTAR("guide Test/02-Elwynn")
			emit({ status = status, afterSkip = afterSkip, afterPrev = afterPrev, exact = exact, guide = E.GetGuide().id, msgs = stub.messages,
				binding = BINDING_NAME_POLESTAR_NEXT })
		"#,
		..Default::default()
	});
	// The Warrior's Mage training step is not his (#942): "of 5", as the player counts the steps.
	assert_eq!(out["status"], json!(["|cff4fd1c5Polestar|r: Northshire Valley: step 3 of 5 (2/5 done)", "  [ ] Go to Kobold camp", "  [ ] Kill Kobold Vermin (4/10)"]));
	assert_eq!(out["afterSkip"], 4);
	assert_eq!(out["afterPrev"], 3);
	assert_eq!(out["exact"], "test/02-elwynn");
	// A mixed-case id finds the lower-case guide.
	assert_eq!(out["guide"], "test/02-elwynn");
	assert_eq!(
		out["msgs"],
		json!([
			"|cff4fd1c5Polestar|r: Unknown guide 'nope'.",
			"|cff4fd1c5Polestar|r: Guide: Elwynn Forest",
			"|cff4fd1c5Polestar|r: Guide: Northshire Valley",
			"|cff4fd1c5Polestar|r: Guide: Elwynn Forest",
		])
	);
	assert_eq!(out["binding"], "Next step");
}

// A `complete` goal counts its quest's objectives from the log (summed, so the window redraws on every loot or
// kill) and reads as each of them in the game's words with its own count (`objectiveLines`, #942; a player's
// report: The Hunt Begins showed no x of y).
const HUNT: &str = r#"
Polestar.RegisterGuide({
	id = "test/hunt", pack = "test", title = "Camp Narache", faction = "Alliance", minLevel = 1, maxLevel = 4, zone = 1429,
	steps = {
		{ title = "The Hunt Begins", goals = {
			{ t = "complete", quest = 747, title = "The Hunt Begins" },
			{ t = "complete", quest = 752, title = "A Humble Task" },
		} },
		{ title = "Grull Hawkwind", goals = {
			{ t = "turnin", quest = 747, title = "The Hunt Begins", npc = 2980, npcName = "Grull Hawkwind" },
		} },
	},
})
"#;

#[test]
fn a_quest_to_complete_shows_its_objectives_count_and_reads_as_its_objective_lines() {
	let guides = format!("{NORTHSHIRE}{HUNT}");
	let out = run(Run {
		guides: &guides,
		before: r#"w.onQuest(747, { { text = "Plainstrider Meat", required = 7 }, { text = "Plainstrider Feathers: 0/7", required = 7, type = "item" } })
			w.onQuest(752, { { text = "Water Pitcher", required = 1, type = "item" } })"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/hunt"); flush(); takeLog()
			local function lines(gv)
				local out = {}
				for _, o in ipairs(gv.objectiveLines or {}) do out[#out + 1] = o.text .. " " .. o.cur .. "/" .. o.max end
				return out
			end
			local function goals()
				local v = E.GetStepView(1)
				return { v.goals[1].progress, lines(v.goals[1]), v.goals[2].progress or false, lines(v.goals[2]) }
			end
			local start = goals()
			w.progress(747, 1, 3); flush()
			local meat = goals()
			w.progress(747, 1, 9); flush()
			local fed = goals()
			emit(takeLog()); emit(start); emit(meat); emit(fed)
		"#,
		..Default::default()
	});
	let (log, start, meat, fed) = (&out[0], &out[1], &out[2], &out[3]);
	assert_eq!(*start, json!([{ "cur": 0, "max": 14, "kind": "count" }, ["Plainstrider Meat 0/7", "Plainstrider Feathers 0/7"], { "cur": 0, "max": 1, "kind": "count" }, ["Water Pitcher 0/1"]]));
	assert_eq!(*meat, json!([{ "cur": 3, "max": 14, "kind": "count" }, ["Plainstrider Meat 3/7", "Plainstrider Feathers 0/7"], { "cur": 0, "max": 1, "kind": "count" }, ["Water Pitcher 0/1"]]));
	// Looting past the need counts the need; a finished objective stays a line, full.
	assert_eq!(*fed, json!([{ "cur": 7, "max": 14, "kind": "count" }, ["Plainstrider Meat 7/7", "Plainstrider Feathers 0/7"], { "cur": 0, "max": 1, "kind": "count" }, ["Water Pitcher 0/1"]]));
	assert_eq!(*log, json!(["STEP_UPDATED 1", "STEP_UPDATED 1"]), "each count change redraws the step");
}

#[test]
fn slash_status_breaks_down_a_multi_objective_quest_and_keeps_a_single_objective_compact() {
	let out = run1(Run {
		guides: HUNT,
		before: r#"w.onQuest(747, { { text = "Plainstrider Meat", fulfilled = 3, required = 7 }, { text = "Plainstrider Feathers", required = 7 } })
			w.onQuest(752, { { text = "Water Pitcher", required = 1 } })"#,
		script: r#"
			E.SetGuide("test/hunt"); flush()
			stub.messages = {}
			SlashCmdList.POLESTAR("status")
			table.remove(stub.messages, 1)
			emit(stub.messages)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!(["  [ ] Complete “The Hunt Begins” (3/14)", "      Plainstrider Meat (3/7)", "      Plainstrider Feathers (0/7)", "  [ ] Complete “A Humble Task” (0/1)"]));
}

// The frFR client's kill line (#942's objective lines): "Jeune loup : 3/7 |4personnage tué:personnages tués;"
// reads as "Jeune loup 3/7", never with the raw grammar escape.
#[test]
fn a_quest_to_complete_reads_an_frfr_kill_line_without_its_grammar_escape() {
	let guides = format!("{NORTHSHIRE}{HUNT}");
	let out = run(Run {
		guides: &guides,
		before: r#"w.onQuest(747, { { text = "Jeune loup\194\160: 0/7 |4personnage tué:personnages tués;", required = 7 } })"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/hunt"); flush()
			w.progress(747, 1, 3); flush()
			local out = {}
			for _, o in ipairs(E.GetStepView(1).goals[1].objectiveLines or {}) do out[#out + 1] = o.text .. " " .. o.cur .. "/" .. o.max end
			emit(out)
		"#,
		..Default::default()
	});
	assert_eq!(out[0], json!(["Jeune loup 3/7"]));
}

// Darkshore's Plagued Lands (#942): looked at before the quest is taken, its `complete` goal reads as the
// compiled objectives (`objs`, the quest data's); taken, as the game's own line, "Use Tharnariun's Hope:" first
// while the trap the quest hands over (`startItem`) is in the bags.
const PLAGUED: &str = r#"
Polestar.RegisterGuide({
	id = "test/plagued", pack = "test", title = "Auberdine", faction = "Alliance", minLevel = 1, maxLevel = 20, zone = 1429,
	steps = {
		{ title = "Tharnariun", goals = {
			{ t = "accept", quest = 2118, title = "Plagued Lands", npc = 3701, npcName = "Tharnariun Treetender" },
		} },
		{ title = "Plagued bears", goals = {
			{ t = "complete", quest = 2118, title = "Plagued Lands", note = "the Rabid Thistle Bears nearest Tharnariun",
				objs = { { text = "Rabid Thistle Bear", count = 1 } }, startItem = 7586, startItemName = "Tharnariun's Hope" },
		} },
		{ title = "Tharnariun", goals = {
			{ t = "turnin", quest = 2118, title = "Plagued Lands", npc = 3701, npcName = "Tharnariun Treetender" },
		} },
	},
})
"#;

#[test]
fn a_complete_goal_reads_the_data_s_objectives_ahead_then_the_game_s_line_with_its_start_item_to_use() {
	let guides = format!("{NORTHSHIRE}{PLAGUED}");
	let out = run(Run {
		guides: &guides,
		script: r#"
			local w = stub.world
			E.SetGuide("test/plagued"); flush()
			local function goal()
				local gv = E.GetStepView(2).goals[1]
				local out = {}
				for _, o in ipairs(gv.objectiveLines or {}) do out[#out + 1] = o.text .. " " .. o.cur .. "/" .. o.max end
				return { lines = out, use = gv.useItem or false }
			end
			local ahead = goal()
			w.onQuest(2118, { { text = "Rabid Thistle Bear Captured: 0/1", required = 1 } }); flush()
			local taken = goal()
			w.addItem(7586, 1); flush()
			emit({ ahead = ahead, taken = taken, trap = goal() })
		"#,
		..Default::default()
	});
	assert_eq!(out[0]["ahead"], json!({ "lines": ["Rabid Thistle Bear 0/1"], "use": false }), "not in the log: the quest data's objective");
	assert_eq!(out[0]["taken"], json!({ "lines": ["Rabid Thistle Bear Captured 0/1"], "use": false }), "in the log: the game's line, its count cut off the text");
	assert_eq!(out[0]["trap"], json!({ "lines": ["Rabid Thistle Bear Captured 0/1"], "use": "Tharnariun's Hope" }), "the trap in the bags: use it first");
}

// An objective goal reads the quest-log line named after its target, not the position it was compiled with
// (#223, #279, #335): the game lists Slimy Menace's objectives Murloc first, where the quest data (and so `oi`)
// has Murloc Streamrunner first, and An Enticing Offer's Vial of Animal Blood first, where the data has Duskweed
// Petal. By position, each line read the other's count ("Kill Murloc 1/4") and ticked the other line.
const MURLOCS: &str = r#"
Polestar.RegisterGuide({
	id = "test/murlocs", pack = "test", title = "Crystal Lake", faction = "Alliance", minLevel = 1, maxLevel = 10, zone = 1429,
	steps = {
		{ title = "The murloc camp", goals = {
			{ t = "kill", quest = 99128, title = "Slimy Menace", target = "Murloc", npc = 285, oi = 2, map = 1429, x = 49.8, y = 66.4 },
			{ t = "kill", quest = 99128, title = "Slimy Menace", target = "Murloc Streamrunner", npc = 735, oi = 1, map = 1429, x = 50.5, y = 66.3 },
		} },
		{ title = "Bait ingredients", goals = {
			{ t = "collect", quest = 99130, title = "An Enticing Offer", item = 286214, itemName = "Duskweed Petal", oi = 1, map = 1429, x = 41.4, y = 84.4 },
			{ t = "collect", quest = 99130, title = "An Enticing Offer", item = 286215, itemName = "Vial of Animal Blood", oi = 2, map = 1429, x = 41.0, y = 85.0 },
		} },
		{ title = "Turn in", goals = {
			{ t = "turnin", quest = 99128, title = "Slimy Menace", npc = 1, npcName = "Somebody" },
		} },
	},
})
"#;

/// The first two columns of each row (`rows.map((g) => g.slice(0, 2))`).
fn first_two(rows: &Value) -> Value {
	json!(rows.as_array().unwrap().iter().map(|g| json!([g[0], g[1]])).collect::<Vec<_>>())
}

#[test]
fn an_objective_goal_reads_the_quest_log_line_named_after_its_target_not_the_position_it_was_compiled_with_223_279_335() {
	let guides = format!("{NORTHSHIRE}{MURLOCS}");
	let out = run(Run {
		guides: &guides,
		before: r#"w.onQuest(99128, { { text = "Murloc slain: 0/7", required = 7, type = "monster" }, { text = "Murloc Streamrunner slain: 0/4", required = 4, type = "monster" } })
			w.onQuest(99130, { { text = "Vial of Animal Blood: 0/6", required = 6, type = "item" }, { text = "Duskweed Petal: 0/18", required = 18, type = "item" } })"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/murlocs"); flush()
			local function view(s)
				local v = E.GetStepView(s)
				local out = {}
				for i, g in ipairs(v.goals) do out[i] = { g.progress and g.progress.cur, g.progress and g.progress.max, g.status } end
				return out
			end
			w.progress(99128, 1, 3); w.progress(99128, 2, 1); flush()
			emit(view(1))
			w.progress(99128, 2, 4); flush()
			emit(view(1))
			w.progress(99130, 1, 2); w.progress(99130, 2, 5); flush()
			emit(view(2))
		"#,
		..Default::default()
	});
	let (murlocs, streamrunners_done, bait) = (&out[0], &out[1], &out[2]);
	// 3 Murlocs and 1 Streamrunner killed: each line its own count.
	assert_eq!(first_two(murlocs), json!([[3, 7], [1, 4]]));
	// The 4 Streamrunners done: the Streamrunner line ticks, the Murloc line stays open.
	let statuses: Vec<Value> = streamrunners_done.as_array().unwrap().iter().map(|g| g[2].clone()).collect();
	assert_eq!(json!(statuses), json!(["active", "done"]), "{streamrunners_done}");
	assert_eq!(first_two(bait), json!([[5, 18], [2, 6]]));
}

// A pack's `collect` of an item its quest uses without asking for it, bound to one of the quest's lines (#538):
// the Sunscale Feather goes on the Scytheclaw nests (quest 905's lines are the three visits), the Fresh Zhevra
// Carcass lures Ishamuhale (quest 882's one line is his Fang). No line counts either item, so the bags do; the
// Fang still reads its line.
const USED_ITEMS: &str = r#"
Polestar.RegisterGuide({
	id = "test/used", pack = "test", title = "The Barrens", faction = "Horde", minLevel = 10, maxLevel = 20, zone = 1413,
	steps = {
		{ title = "A feather", goals = {
			{ t = "accept", quest = 905, title = "The Angry Scytheclaws", npc = 3338, npcName = "Sergra Darkthorn", map = 1413, x = 52.23, y = 31.01 },
			{ t = "collect", quest = 905, title = "The Angry Scytheclaws", item = 5165, itemName = "Sunscale Feather", oi = 1, map = 1413, x = 59.48, y = 45.18 },
		} },
		{ title = "Ishamuhale", goals = {
			{ t = "accept", quest = 882, title = "Ishamuhale", npc = 3387, npcName = "Jorn Skyseer", map = 1413, x = 44.86, y = 59.14 },
			{ t = "collect", quest = 882, title = "Ishamuhale", item = 10338, itemName = "Fresh Zhevra Carcass", oi = 1, map = 1413, x = 46.83, y = 63.16 },
			{ t = "collect", quest = 882, title = "Ishamuhale", item = 5101, itemName = "Ishamuhale's Fang", oi = 1, map = 1413, x = 60.0, y = 32.0 },
		} },
		{ title = "The nests", goals = {
			{ t = "interact", quest = 905, title = "The Angry Scytheclaws", object = 6907, objName = "Blue Raptor Nest", oi = 1, map = 1413, x = 52.6, y = 46.11 },
		} },
	},
})
"#;
const USED_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[905] = { "The Angry Scytheclaws", 17, 10, nil, nil, 2, 3338, 3338, nil, 881, nil, { 3, 6907, nil, 3, 6908, nil, 3, 6906 }, 1413, nil, nil, nil, nil, 2, 5165 },
	[882] = { "Ishamuhale", 19, 10, nil, nil, 2, 3387, 3387, nil, nil, nil, { 2, 5101 }, 1413, nil, nil, nil, nil, 2, 10338 },
})
"#;
const NESTS: &str =
	r#"{ { text = "Blue Raptor Nest visited: 0/1", type = "object" }, { text = "Yellow Raptor Nest visited: 0/1", type = "object" }, { text = "Red Raptor Nest visited: 0/1", type = "object" } }"#;

#[test]
fn a_quest_collect_of_an_item_the_quest_uses_without_asking_for_it_counts_the_bags_once_the_quest_is_taken_and_stays_done_once_the_item_is_used_538() {
	let guides = format!("{NORTHSHIRE}{USED_ITEMS}");
	let script = r#"
			local w = stub.world
			{USED_DB}
			E.SetGuide("test/used"); flush()
			local steps = E.GetGuide().steps
			local feather, carcass, fang = steps[1].goals[2], steps[2].goals[2], steps[2].goals[3]
			local function state(s, g, goal)
				return { E.GetStepIndex(), E.GetStepView(s).goals[g].status, E.ObjectiveLine(goal) or false }
			end
			w.addItem(5165, 1); flush()
			emit(state(1, 2, feather))
			w.accept(905, {NESTS}); flush()
			emit(state(1, 2, feather))
			w.addItem(5165, -1); flush()
			emit(state(1, 2, feather))
			w.accept(882, { { text = "Ishamuhale's Fang: 0/1", type = "item" } }); w.addItem(10338, 1); flush()
			emit(state(2, 2, carcass))
			emit(state(2, 3, fang))
			w.progress(882, 1, 1); flush()
			emit(state(2, 3, fang))
		"#
	.replace("{USED_DB}", &format!("{}{USED_DB}", forge_addontest::questdb::ADD_RECORDS_LUA))
	.replace("{NESTS}", NESTS);
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	assert_eq!(
		json!(out),
		json!([
			// The quest not taken: the feather waits on it, though it is in the bags.
			[1, "active", false],
			// Taken: the feather in the bags does it, and party counts have no line to read.
			[2, "done", false],
			// The feather used on a nest: the step stays done.
			[2, "done", false],
			// The carcass counts the bags, though its line is an item line (the Fang's).
			[2, "done", false],
			// The Fang, an objective, reads its line.
			[2, "active", 1],
			[3, "done", 1],
		])
	);
}

#[test]
fn without_the_quest_database_a_quest_collect_reads_its_quest_log_line_as_before() {
	let guides = format!("{NORTHSHIRE}{USED_ITEMS}");
	let script = r#"
			local w = stub.world
			E.SetGuide("test/used"); flush()
			w.addItem(5165, 1); w.accept(905, {NESTS}); flush()
			emit({ E.GetStepIndex(), E.GetStepView(1).goals[2].status })
		"#
	.replace("{NESTS}", NESTS);
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	assert_eq!(json!(out), json!([[1, "active"]]));
}

// #3565 (Qabhal-Oğuz, 0.4.2.1, Eastern Plaguelands): Corin's Crossing collects seven Living Rot (a plain bag count)
// for To Kill With Purpose (6022), whose objective is the Coagulated Rot they are ground into. A player who had
// ground them before the step came up was sent to kill for Living Rot with the quest ready. An untied collect of an
// item a later `complete` or `turnin` of its step uses without asking for it is done once that goal is.
const ROT: &str = r#"
Polestar.RegisterGuide({
	id = "test/rot", pack = "test", title = "Eastern Plaguelands", faction = "Horde", minLevel = 53, maxLevel = 60, zone = 1423,
	steps = {
		{ title = "Corin's Crossing", goals = {
			{ t = "collect", item = 15447, itemName = "Living Rot", count = 7, map = 1423, x = 52.1, y = 61.7 },
			{ t = "complete", quest = 6022, title = "To Kill With Purpose" },
		} },
		{ goals = { { t = "level", level = 60 } } },
	},
})
"#;
const ROT_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[6022] = { "To Kill With Purpose", 58, 54, nil, nil, 2, 11878, 11878, nil, nil, nil, { 2, 15448 }, 1423, nil, nil, nil, nil, 2, 15447 },
})
"#;

#[test]
fn an_untied_collect_of_an_item_its_quest_uses_is_done_once_that_quest_is_ready_3565_living_rot() {
	let guides = format!("{NORTHSHIRE}{ROT}");
	let script = r#"
			local w = stub.world
			{ROT_DB}
			E.SetGuide("test/rot"); flush()
			w.accept(6022, { { text = "Coagulated Rot: 0/1", type = "item" } }); flush()
			local function state() return { E.GetStepIndex(), E.GetStepView(1).goals[1].status } end
			emit(state())
			w.progress(6022, 1, 1); flush()
			emit(state())
		"#
	.replace("{ROT_DB}", &format!("{}{ROT_DB}", forge_addontest::questdb::ADD_RECORDS_LUA));
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	assert_eq!(
		json!(out),
		json!([
			// No rot in the bags, the quest not ready: the collect counts the bags.
			[1, "active"],
			// The rot ground into the Coagulated Rot, the quest ready: nothing holds the step.
			[2, "done"],
		])
	);
}

// #3556 (Qabhal-Oğuz, 0.4.1.1, Eastern Plaguelands): the Horde guide's Pamela's Doll step collects the doll's head
// and two sides (plain bag counts) before the doll itself, Pamela's Doll's objective. With the doll joined, or the
// quest already handed in, the pieces are gone from the bags and the step still sent him to collect them. An untied
// collect of an item a later goal's quest uses without asking for it is done once that quest is ready or handed
// in, whatever kind the later goal is; with no dropper to name, its line says which quest it is for.
const PAMELA: &str = r#"
Polestar.RegisterGuide({
	id = "test/pamela", pack = "test", title = "Eastern Plaguelands", faction = "Horde", minLevel = 53, maxLevel = 60, zone = 1423,
	steps = {
		{ title = "Pamela's Doll", goals = {
			{ t = "collect", item = 12886, itemName = "Pamela's Doll's Head", map = 1423, x = 38.6, y = 90.6 },
			{ t = "collect", item = 12887, itemName = "Pamela's Doll's Left Side", map = 1423, x = 37.4, y = 90.2 },
			{ t = "collect", item = 12888, itemName = "Pamela's Doll's Right Side", map = 1423, x = 39.4, y = 92.0 },
			{ t = "collect", item = 12885, itemName = "Pamela's Doll", count = 1, quest = 5149, oi = 1, title = "Pamela's Doll", map = 1423, x = 38.5, y = 91.4 },
		} },
		{ goals = { { t = "level", level = 60 } } },
	},
})
"#;
const PAMELA_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[5149] = { "Pamela's Doll", 55, 52, nil, nil, 2, 10926, 10926, nil, nil, nil, { 2, 12885 }, 1423, nil, nil, nil, nil, nil, { 12886, 12887, 12888 } },
})
"#;

#[test]
fn untied_pieces_of_a_quests_item_are_done_once_the_quest_is_ready_or_handed_in_and_say_what_they_are_for_3556_pamela() {
	let guides = format!("{NORTHSHIRE}{PAMELA}");
	let script = r#"
			local w = stub.world
			{PAMELA_DB}
			E.SetGuide("test/pamela"); flush()
			w.accept(5149, { { text = "Pamela's Doll: 0/1", type = "item" } }); flush()
			local function state()
				local g = E.GetStepView(1).goals
				return { E.GetStepIndex(), g[1].status, g[3].status, g[1].detail or false }
			end
			emit(state())
			w.progress(5149, 1, 1); flush()
			emit(state())
			w.complete({ 5149 }); flush()
			emit(state())
		"#
	.replace("{PAMELA_DB}", &format!("{}{PAMELA_DB}", forge_addontest::questdb::ADD_RECORDS_LUA));
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	assert_eq!(
		json!(out),
		json!([
			// No pieces in the bags, the doll not joined: the pieces count the bags, and say what they are for.
			[1, "active", "active", "for “Pamela's Doll”"],
			// The doll joined from the pieces, the quest ready: nothing holds the step.
			[2, "done", "done", "for “Pamela's Doll”"],
			// Handed in (the report: a character who had done it before the step came up).
			[2, "done", "done", "for “Pamela's Doll”"],
		])
	);
}

// #4280 (Krite, Library Books): each book is a plain bag count whose quest the librarian offers later, while the book
// is in the bags. A book already handed in still read as to collect and needed a right-click. An untied collect of
// one item that a later `turnin` of the guide asks for is done once that quest is handed in; a `direct` or
// `repeatable` hand-in does not count, and the bank does not count (the hand-in takes the item from the bags).
const BOOKS: &str = r#"
Polestar.RegisterGuide({
	id = "test/books", pack = "test", title = "Library Books", category = "Miscellaneous", faction = "Alliance", minLevel = 15, maxLevel = 60, zone = 1429,
	steps = {
		{ title = "Elwynn Forest", goals = {
			{ t = "collect", item = 203755, itemName = "Archmage Theocritus' Research Journal", map = 1429, x = 65.4, y = 70.1 },
		} },
		{ title = "The library: first books", goals = {
			{ t = "accept", quest = 79092, title = "Archmage Theocritus' Research Journal", npc = 211033, npcName = "Garion Wendell", map = 1453, x = 48.96, y = 86.35 },
			{ t = "turnin", quest = 79092, title = "Archmage Theocritus' Research Journal", npc = 211033, npcName = "Garion Wendell", map = 1453, x = 48.91, y = 86.31 },
		} },
		{ title = "Westfall", goals = {
			{ t = "collect", item = 208860, itemName = "Rumi of Gnomeregan: The Collected Works", map = 1436, x = 52.7, y = 53.8 },
		} },
		{ title = "The library: more books", goals = {
			{ t = "accept", quest = 79093, title = "Rumi of Gnomeregan: The Collected Works", npc = 211033, npcName = "Garion Wendell", map = 1453, x = 48.96, y = 86.35 },
			{ t = "turnin", quest = 79093, title = "Rumi of Gnomeregan: The Collected Works", npc = 211033, npcName = "Garion Wendell", map = 1453, x = 48.91, y = 86.31 },
		} },
		{ goals = { { t = "level", level = 60 } } },
	},
})
"#;
const BOOKS_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[79092] = { "Archmage Theocritus' Research Journal", 20, 1, nil, nil, 1, 211033, 211033, nil, nil, nil, { 2, 203755 }, 1453 },
	[79093] = { "Rumi of Gnomeregan: The Collected Works", 20, 1, nil, nil, 1, 211033, 211033, nil, nil, nil, { 2, 208860 }, 1453 },
})
"#;

#[test]
fn a_book_handed_in_is_collected_and_a_banked_one_is_not_4280_library_books() {
	let guides = format!("{NORTHSHIRE}{BOOKS}");
	let db = format!("{}{BOOKS_DB}", forge_addontest::questdb::ADD_RECORDS_LUA);
	let state = |setup: &str, with_db: bool| {
		let script = r#"
			local w = stub.world
			{DB}
			{SETUP}
			E.SetGuide("test/books"); flush()
			emit({ E.GetStepIndex(), E.GetStepView(1).goals[1].status, E.GetStepView(3).goals[1].status })
		"#
		.replace("{DB}", if with_db { &db } else { "" })
		.replace("{SETUP}", setup);
		run1(Run { guides: &guides, full: true, script: &script, ..Default::default() })
	};
	// The route at the first book; the second book's line ahead.
	// No book anywhere, its quest not handed in: still to collect.
	assert_eq!(state("", true), json!([1, "active", "pending"]));
	// In the bags.
	assert_eq!(state("w.addItem(208860, 1)", true), json!([1, "active", "done"]));
	// In the bank: still to fetch for the librarian.
	assert_eq!(state("w.addItem(208860, 1); w.deposit(208860)", true), json!([1, "active", "pending"]));
	// Handed in: gone from the bags.
	assert_eq!(state("w.complete({ 79093 })", true), json!([1, "active", "done"]));
	// Without the quest database nothing ties the book to its quest: the bags alone count.
	assert_eq!(state("w.complete({ 79093 })", false), json!([1, "active", "pending"]));
}

// #4280, the bank: a banked book still has to come out before the librarian offers its quest, so it is not
// collected, but its row says so and leads to the nearest banker, as a material waiting in the bank does.
#[test]
fn a_banked_book_s_row_leads_to_the_bank_4280_library_books() {
	let guides = format!("{NORTHSHIRE}{BOOKS}");
	let script = r#"
			local w = stub.world
			{DB}
			Polestar.Materials.Nearest = function(kind)
				if kind == "bank" then return { id = 2455, name = "Olivia Burnside", map = 1453, x = 57.4, y = 72.6 } end
			end
			w.addItem(208860, 1); w.deposit(208860); w.removeItem(208860)
			E.SetGuide("test/books"); flush()
			local g = E.GetStepView(3).goals[1]
			emit({ g.status, g.text, g.detail or false, g.npcName or false, g.map and { g.map, g.x, g.y } or false })
			w.addItem(208860, 1); flush()
			g = E.GetStepView(3).goals[1]
			emit({ g.status, g.text })
		"#
	.replace("{DB}", &format!("{}{BOOKS_DB}", forge_addontest::questdb::ADD_RECORDS_LUA));
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	assert_eq!(out[0], json!(["pending", "Take Rumi of Gnomeregan: The Collected Works", "from your bank", "Olivia Burnside", [1453, 57.4, 72.6]]));
	assert_eq!(out[1][0], "done", "taken out: in the bags");
}

#[test]
fn the_route_passes_a_book_handed_in_before_4280_library_books() {
	let guides = format!("{NORTHSHIRE}{BOOKS}");
	let script = r#"
			local w = stub.world
			{DB}
			w.complete({ 79093 })
			E.SetGuide("test/books"); flush()
			emit(E.GetStepIndex())
			w.addItem(203755, 1); flush()
			emit(E.GetStepIndex())
			w.accept(79092, { 1 }); flush()
			w.removeItem(203755); w.turnIn(79092); flush()
			emit(E.GetStepIndex())
		"#
	.replace("{DB}", &format!("{}{BOOKS_DB}", forge_addontest::questdb::ADD_RECORDS_LUA));
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	// The second book handed in on an earlier visit: after the first book's hand-in the route passes the second
	// book's step and its library step.
	assert_eq!(json!(out), json!([1, 2, 5]));
}

// #5055 (launion12-svg, a community guide's library books): a book's untied collect sat behind quest work the player
// had done further on (Thelsamar's errand here), so the route passed it like a stop on the way and latched it; at the
// librarian later there was no quest to take. A collect of an item a later hand-in still asks for holds until the
// item is in the bags or that quest is handed in, and a latch the route stored on it does not count; a hand-in that is
// not the character's (another class's here) does not hold it.
const BOOKS_ROUTE: &str = r#"
Polestar.RegisterGuide({
	id = "test/books-route", pack = "test", title = "Books on the way", category = "Leveling", faction = "Alliance", minLevel = 1, maxLevel = 60, zone = 1432,
	steps = {
		{ title = "Loch Modan", goals = {
			{ t = "collect", item = 208860, itemName = "Rumi of Gnomeregan: The Collected Works", map = 1432, x = 35.58, y = 48.92 },
		} },
		{ title = "Thelsamar", goals = {
			{ t = "accept", quest = 9501, title = "Thelsamar's Errand", npc = 1340, npcName = "Mountaineer Kadrell", map = 1432, x = 37.2, y = 46.9 },
			{ t = "turnin", quest = 9501, title = "Thelsamar's Errand", npc = 1340, npcName = "Mountaineer Kadrell", map = 1432, x = 37.2, y = 46.9 },
		} },
		{ title = "The library", only = { classes = { "{CLASS}" } }, goals = {
			{ t = "accept", quest = 79093, title = "Rumi of Gnomeregan: The Collected Works", npc = 211033, npcName = "Garion Wendell", map = 1453, x = 48.96, y = 86.35 },
			{ t = "turnin", quest = 79093, title = "Rumi of Gnomeregan: The Collected Works", npc = 211033, npcName = "Garion Wendell", map = 1453, x = 48.91, y = 86.31 },
		} },
		{ goals = { { t = "level", level = 60 } } },
	},
})
"#;

#[test]
fn a_book_a_later_hand_in_still_asks_for_holds_the_route_behind_later_quest_work_5055() {
	let state = |class: &str, setup: &str| {
		let guides = format!("{NORTHSHIRE}{}", BOOKS_ROUTE.replace("{CLASS}", class));
		let script = r#"
			local w = stub.world
			{DB}
			w.complete({ 9501 })
			{SETUP}
			E.SetGuide("test/books-route"); flush()
			local first = E.GetStepIndex()
			w.addItem(208860, 1); flush()
			emit({ first, E.GetStepIndex() })
		"#
		.replace("{DB}", &format!("{}{BOOKS_DB}", forge_addontest::questdb::ADD_RECORDS_LUA))
		.replace("{SETUP}", setup);
		run1(Run { guides: &guides, full: true, script: &script, ..Default::default() })
	};
	// The errand past the book done, no book: the route waits at the book; with it in the bags, on to the library.
	assert_eq!(state("WARRIOR", ""), json!([1, 3]));
	// A save the route had already latched the book in (the report's `manual["103:4"] = true`): still owed.
	assert_eq!(state("WARRIOR", r#"Polestar.CharState().manual["test/books-route"] = { ["1:1"] = true }"#), json!([1, 3]));
	// The library step is another class's: nothing on this character's route asks for the book, it passes.
	assert_eq!(state("MAGE", ""), json!([4, 4]));
}

// A repeatable handed in straight from its giver's window (`turnin … direct`: Mortal Champions, one Qiraji Lord's
// Insignia each time) is handed in again further on: its first round does not collect the next insignia.
const INSIGNIAS: &str = r#"
Polestar.RegisterGuide({
	id = "test/insignias", pack = "test", title = "Brood of Nozdormu", category = "Reputation", minLevel = 60, maxLevel = 60, zone = 1451,
	steps = {
		{ title = "First insignia", goals = {
			{ t = "collect", item = 21229, itemName = "Qiraji Lord's Insignia", map = 1451, x = 29.0, y = 92.8 },
			{ t = "turnin", quest = 8595, title = "Mortal Champions", npc = 15503, npcName = "Kandrostrasz", direct = true, map = 1451, x = 29.0, y = 92.8 },
		} },
		{ title = "Second insignia", goals = {
			{ t = "collect", item = 21229, itemName = "Qiraji Lord's Insignia", map = 1451, x = 29.0, y = 92.8 },
			{ t = "turnin", quest = 8595, title = "Mortal Champions", npc = 15503, npcName = "Kandrostrasz", direct = true, map = 1451, x = 29.0, y = 92.8 },
		} },
		{ goals = { { t = "level", level = 61 } } },
	},
})
"#;
const INSIGNIAS_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[8595] = { "Mortal Champions", 60, 60, nil, nil, nil, 15503, 15503, nil, nil, nil, { 2, 21229 }, 1451 },
})
"#;

#[test]
fn a_collect_before_a_direct_repeatable_hand_in_is_not_done_by_an_earlier_round_4280() {
	let guides = format!("{NORTHSHIRE}{INSIGNIAS}");
	let script = r#"
			local w = stub.world
			{DB}
			w.setLevel(60); w.repeatable[8595] = true
			E.SetGuide("test/insignias"); flush()
			w.addItem(21229, 1); flush()
			w.removeItem(21229); w.turnIn(8595); flush()
			emit({ E.GetStepIndex(), E.GetStepView(2).goals[1].status })
		"#
	.replace("{DB}", &format!("{}{INSIGNIAS_DB}", forge_addontest::questdb::ADD_RECORDS_LUA));
	let out = run1(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	// The first round handed in: the second insignia is still to collect.
	assert_eq!(out, json!([2, "active"]));
}

// The same for a repeatable taken from the log (`repeatable`, #3334): its hand-in is remembered for the session, so the
// next round's insignia is not collected by the round before.
const INSIGNIAS_LOG: &str = r#"
Polestar.RegisterGuide({
	id = "test/insignias-log", pack = "test", title = "Brood of Nozdormu", category = "Reputation", minLevel = 60, maxLevel = 60, zone = 1451,
	steps = {
		{ title = "First insignia", goals = {
			{ t = "accept", quest = 8595, title = "Mortal Champions", npc = 15503, npcName = "Kandrostrasz", map = 1451, x = 29.0, y = 92.8 },
			{ t = "collect", item = 21229, itemName = "Qiraji Lord's Insignia", map = 1451, x = 29.0, y = 92.8 },
			{ t = "turnin", quest = 8595, title = "Mortal Champions", npc = 15503, npcName = "Kandrostrasz", repeatable = true, map = 1451, x = 29.0, y = 92.8 },
		} },
		{ title = "Second insignia", goals = {
			{ t = "accept", quest = 8595, title = "Mortal Champions", npc = 15503, npcName = "Kandrostrasz", map = 1451, x = 29.0, y = 92.8 },
			{ t = "collect", item = 21229, itemName = "Qiraji Lord's Insignia", map = 1451, x = 29.0, y = 92.8 },
			{ t = "turnin", quest = 8595, title = "Mortal Champions", npc = 15503, npcName = "Kandrostrasz", repeatable = true, map = 1451, x = 29.0, y = 92.8 },
		} },
		{ goals = { { t = "level", level = 61 } } },
	},
})
"#;

#[test]
fn a_collect_before_a_repeatable_hand_in_is_not_done_by_an_earlier_round_4280() {
	let guides = format!("{NORTHSHIRE}{INSIGNIAS_LOG}");
	let script = r#"
			local w = stub.world
			{DB}
			w.setLevel(60); w.repeatable[8595] = true
			w.onQuest(8595, { 1 })
			E.SetGuide("test/insignias-log"); flush()
			local function state()
				local v = E.GetStepView(2).goals
				return { E.GetStepIndex(), v[1].status, v[2].status, v[3].status }
			end
			emit(state())
			w.turnIn(8595); flush()
			emit(state())
		"#
	.replace("{DB}", &format!("{}{INSIGNIAS_DB}", forge_addontest::questdb::ADD_RECORDS_LUA));
	let out = run(Run { guides: &guides, full: true, script: &script, ..Default::default() });
	assert_eq!(
		json!(out),
		json!([
			// The first round in the log: the second round ahead.
			[1, "done", "pending", "pending"],
			// The first round handed in: the route at the second round, its insignia still to collect.
			[2, "done", "active", "active"],
		])
	);
}

#[test]
fn an_objective_goal_keeps_its_compiled_position_when_no_line_names_its_target() {
	let guides = format!("{NORTHSHIRE}{MURLOCS}");
	let counts = run1(Run {
		guides: &guides,
		// Labels not filled in yet (counts alone), then lines in a language the guide's names are not in.
		before: r#"w.onQuest(99128, { { text = " slain: 0/7", required = 7, type = "monster" }, { text = " slain: 0/4", required = 4, type = "monster" } })"#,
		script: r#"
			local w = stub.world
			E.SetGuide("test/murlocs"); flush()
			w.progress(99128, 1, 3); flush()
			local v = E.GetStepView(1)
			emit({ { v.goals[1].progress.cur, v.goals[1].progress.max }, { v.goals[2].progress.cur, v.goals[2].progress.max } })
		"#,
		..Default::default()
	});
	// Murloc (oi 2) reads line 2, Murloc Streamrunner (oi 1) line 1, as compiled.
	assert_eq!(counts, json!([[0, 4], [3, 7]]));
}

#[test]
fn a_hearth_step_whose_hearthstone_is_bound_at_another_inn_says_so_and_walks_the_arrow_to_its_inn_bound_there_it_is_as_before_667() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-bound", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "hearth", location = "Nowhere Inn" }, { t = "note", text = "Somewhere." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District"); w.bind("Kharanos")"#,
		script: r#"
			local w = stub.world
			-- The Hearthstone (QoL/Hearth.lua) and the inns (Nav/Travel.lua), as the test sets them.
			local hs = { have = true, remaining = 0 }
			local goldshire = { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 }
			local kharanos = { map = 1426, x = 47.4, y = 52.4, f = "w", npc = 1247 }
			local bound = kharanos
			Polestar.QoL = Polestar.QoL or {}
			Polestar.QoL.GetHearth = function() return hs end
			Polestar.Nav = Polestar.Nav or {}
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return goldshire end
			end
			Polestar.Nav.BoundInn = function() return bound end
			local function changed() Polestar.Fire("QOL_HEARTH_CHANGED"); flush() end
			local function state()
				local g, wp = E.GetStepView(E.GetStepIndex()).goals[1], E.GetWaypoint()
				return { line = g.hearthText or false, arrow = wp and { wp.map, wp.x, wp.y, wp.label } or false }
			end
			E.SetGuide("test/hearth-bound"); flush()
			local r = { elsewhere = state() }
			-- on cooldown too: where it is bound comes first
			hs.remaining = 600; changed()
			r.cooling = state()
			-- bound at the step's inn: the cooldown as before, then nothing
			bound = goldshire; w.bind("Goldshire"); stub.fire("HEARTHSTONE_BOUND"); flush()
			r.rebound = state()
			hs.remaining = 0; changed()
			r.ready = state()
			-- the bound inn unknown to the data: never reads as elsewhere
			bound = nil; w.bind("Kharanos"); changed()
			r.unknownBound = state()
			-- bound elsewhere, walking into the inn's town checks the step off
			bound = kharanos; changed()
			w.setZone("Elwynn Forest", "Goldshire"); flush()
			r.walked = E.GetStepIndex()
			-- a step inn the data does not know: nothing
			r.unknownInn = state()
			emit(r)
		"#,
		..Default::default()
	});
	let walk = json!([1429, 43.8, 65.8, "Walk to Goldshire"]);
	assert_eq!(out["elsewhere"], json!({ "line": "Your Hearthstone is bound to Kharanos, not Goldshire: walk to the inn", "arrow": walk }));
	assert_eq!(out["cooling"], json!({ "line": "Your Hearthstone is bound to Kharanos, not Goldshire: walk to the inn", "arrow": walk }));
	assert_eq!(out["rebound"], json!({ "line": "Hearthstone ready in 10 min: walk to the inn, or wait for it", "arrow": walk }));
	assert_eq!(out["ready"], json!({ "line": false, "arrow": false }), "bound at its inn and ready: the hearth step as before");
	assert_eq!(out["unknownBound"], json!({ "line": false, "arrow": false }));
	assert_eq!(out["walked"], 2, "arriving in Goldshire on foot checks the hearth off");
	assert_eq!(out["unknownInn"], json!({ "line": false, "arrow": false }));
}

// A character with the riding skill (line 762), the Hearthstone bound at another inn: ride, the line and the arrow alike.
#[test]
fn a_hearth_step_whose_hearthstone_is_bound_at_another_inn_says_ride_to_the_inn_for_a_character_who_can_ride() {
	let out = run1(Run {
		guides: r#"
			Polestar.RegisterGuide({ id = "test/hearth-bound-ride", pack = "test", title = "Hearth", minLevel = 1, maxLevel = 10, steps = {
				{ goals = { { t = "hearth", location = "Goldshire" }, { t = "note", text = "The inn by the road." } } },
				{ goals = { { t = "level", level = 99 } } },
			} })
		"#,
		before: r#"w.setZone("Stormwind City", "Trade District"); w.bind("Kharanos")"#,
		script: r#"
			Polestar.Compat.GetSkillRank = function(line) if line == 762 then return 75, 75 end end
			local hs = { have = true, remaining = 0 }
			Polestar.QoL = Polestar.QoL or {}
			Polestar.QoL.GetHearth = function() return hs end
			Polestar.Nav = Polestar.Nav or {}
			Polestar.Nav.FindInn = function(npc, name)
				if name == "Goldshire" then return { map = 1429, x = 43.8, y = 65.8, f = "e", npc = 295 } end
			end
			Polestar.Nav.BoundInn = function() return { map = 1426, x = 47.4, y = 52.4, f = "w", npc = 1247 } end
			E.SetGuide("test/hearth-bound-ride"); flush()
			local g, wp = E.GetStepView(E.GetStepIndex()).goals[1], E.GetWaypoint()
			emit({ line = g.hearthText or false, arrow = wp and { wp.map, wp.x, wp.y, wp.label } or false })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "line": "Your Hearthstone is bound to Kharanos, not Goldshire: ride to the inn", "arrow": [1429, 43.8, 65.8, "Ride to Goldshire"] }));
}

// #1753 (doctor-house, 0.3.6, Night Elf Hunter 27, Duskwood's Hushed Bank: "kill these as you meet them"): "63x
// Engine.lua:2311: attempt to compare nil with number". The player fought at the goal's spot, then took the other
// spot by hand (here an alternative, spot 2) and went there. No candidate was fresh (the fought-over spot counts as
// visited, the alternative is no automatic pick), so the pick fell back to the spot visited longest ago, which has
// no distance key, and that missing key was compared on every poll. The spot the player went to is kept, and no
// error is raised.
#[test]
fn a_spot_picked_by_hand_with_no_other_spot_fresh_is_kept_without_a_lua_error_1753() {
	let out = run1(Run {
		guides: r#"
Polestar.RegisterGuide({ id = "test/hushed", pack = "test", title = "Hushed Bank", zone = 1429, steps = {
	{ title = "The Hushed Bank: kill these as you meet them", goals = {
		{ t = "kill", target = "Pygmy Venom Web Spider", npc = 539, count = 15, quest = 245, oi = 1, map = 1429, x = 55, y = 50,
			spots = { { x = 55, y = 50, r = 10, n = 4 }, { x = 30, y = 50, r = 10, n = 2, alt = true } } },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#,
		before: "w.onQuest(245, { 15 }); w.moveTo(1429, 55, 50)",
		script: r#"
			local w = stub.world
			local fighting = false
			function UnitAffectingCombat(unit) return unit == "player" and fighting end
			E.SetGuide("test/hushed"); flush()
			local goal = E.GetGuide().steps[1].goals[1]
			local r = { start = E.SpotIndexOf(goal) }
			-- A fight at spot 1: its ground counts as worked.
			fighting = true; stub.advance(2); fighting = false; stub.advance(6)
			-- Spot 2 by hand (the guide window's spot arrows), then walk there.
			r.cycled = E.CycleSpot(1, 1, 2)
			for x = 53, 30, -1 do w.moveTo(1429, x, 50); stub.advance(1) end
			r.spot = E.SpotIndexOf(goal)
			-- Polls on: a dwell there with no kill may move on (Spots, "Dwell"), never with an error.
			for _ = 1, 10 do stub.advance(1) end
			local errs = {}
			for _, e in ipairs(Polestar.Errors()) do errs[#errs + 1] = e.count .. "x " .. e.msg end
			r.errors = errs
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["start"], 1, "{out}");
	assert_eq!(out["cycled"], 2, "{out}");
	assert!(out["errors"].as_array().map_or(out["errors"] == json!({}), |a| a.is_empty()), "no Lua error: {out}");
	assert_eq!(out["spot"], 2, "the spot the player went to is kept on arrival: {out}");
}

// A step view asks each goal's done state once while it is built (Own.doneMemo): the views are the ones the Engine
// built before, goal for goal, at every point of the route, and the live check runs once per goal and view.
#[test]
fn a_step_view_asks_each_goal_once_and_reads_as_before_at_every_point_of_the_route() {
	let out = run1(Run {
		script: r#"
			local Own
			for _, fn in pairs(E) do
				if type(fn) == "function" then
					for i = 1, 255 do
						local n, v = debug.getupvalue(fn, i)
						if not n then break end
						if n == "Own" and type(v) == "table" then Own = v end
					end
				end
			end
			local function ser(v, depth)
				local t = type(v)
				if t ~= "table" then return t == "string" and string.format("%q", v) or tostring(v) end
				if depth > 6 then return "{...}" end
				local keys = {}
				for k in pairs(v) do keys[#keys + 1] = k end
				table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
				local parts = {}
				for _, k in ipairs(keys) do
					if type(v[k]) ~= "function" then parts[#parts + 1] = tostring(k) .. "=" .. ser(v[k], depth + 1) end
				end
				return "{" .. table.concat(parts, ",") .. "}"
			end
			local live, calls, most = Own.goalDoneLive, {}, 0
			Own.goalDoneLive = function(s, g, goal)
				local k = s .. ":" .. g
				calls[k] = (calls[k] or 0) + 1
				if calls[k] > most then most = calls[k] end
				return live(s, g, goal)
			end
			local r = { points = 0, differ = {}, mostWith = 0, mostWithout = 0 }
			local function check()
				r.points = r.points + 1
				for i = 1, E.GetStepCount() do
					calls, most = {}, 0
					local without = ser(Own.stepView(i), 0)
					r.mostWithout = math.max(r.mostWithout, most)
					calls, most = {}, 0
					local with = ser(E.GetStepView(i), 0)
					r.mostWith = math.max(r.mostWith, most)
					if with ~= without and #r.differ < 5 then r.differ[#r.differ + 1] = r.points .. ":" .. i end
				end
			end
			check()
			w.accept(783, {}, "A Threat Within"); flush(); check()
			w.finish(783); flush(); check()
			w.turnIn(783); flush(); check()
			w.accept(7, { { required = 10 } }, "Kobold Camp Cleanup"); flush(); check()
			w.progress(7, 1, 4); flush(); check()
			w.moveTo(1429, 47.6, 35.1); stub.advance(0.6); check()
			w.progress(7, 1, 10); flush(); check()
			w.finish(7); flush(); check()
			r.memoAfter = Own.doneMemo == nil
			-- An empty Lua table emits as {}: the differing views as a count and a list.
			r.differN, r.differ = #r.differ, table.concat(r.differ, " ")
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["differN"], 0, "every view as before: {out}");
	assert_eq!(out["points"], 9);
	assert_eq!(out["mostWith"], 1, "each goal asked once per view: {out}");
	assert!(out["mostWithout"].as_i64().unwrap() > 1, "without the memo a goal is asked more than once: {out}");
	assert_eq!(out["memoAfter"], true, "the memo goes with the view");
}

// Readers that only read a step's view share one per moment (Engine.GetStepView(i, true)): within one moment the
// same table, read as a fresh view reads; a message, a game event, a timer, a change asked of the Engine (a tick:
// the view shows it at once) or the next frame each give a new one. A plain read is always built afresh.
#[test]
fn readers_of_one_moment_share_a_step_view_and_any_change_gives_a_fresh_one() {
	let out = run1(Run {
		script: r#"
			local w = stub.world
			local function ser(v, depth)
				local t = type(v)
				if t ~= "table" then return t == "string" and string.format("%q", v) or tostring(v) end
				if depth > 6 then return "{...}" end
				local keys = {}
				for k in pairs(v) do keys[#keys + 1] = k end
				table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
				local parts = {}
				for _, k in ipairs(keys) do
					if type(v[k]) ~= "function" then parts[#parts + 1] = tostring(k) .. "=" .. ser(v[k], depth + 1) end
				end
				return "{" .. table.concat(parts, ",") .. "}"
			end
			local r = { differ = 0, points = 0 }
			local function check()
				r.points = r.points + 1
				for i = 1, E.GetStepCount() do
					if ser(E.GetStepView(i, true), 0) ~= ser(E.GetStepView(i), 0) then r.differ = r.differ + 1 end
				end
			end
			w.accept(783, {}, "A Threat Within"); flush()
			local a = E.GetStepView(2, true)
			r.same = E.GetStepView(2, true) == a
			r.plain = E.GetStepView(2) ~= a and E.GetStepView(2) ~= E.GetStepView(2)
			Polestar.Fire("SOME_MESSAGE")
			r.message = E.GetStepView(2, true) ~= a
			a = E.GetStepView(2, true)
			stub.fire("PLAYER_TARGET_CHANGED")
			r.event = E.GetStepView(2, true) ~= a
			a = E.GetStepView(2, true)
			E.RequestUpdate()
			r.request = E.GetStepView(2, true) ~= a
			a = E.GetStepView(2, true)
			stub.advance(0.02)
			r.frame = E.GetStepView(2, true) ~= a
			-- Two listeners of one message: one view between them.
			local got = {}
			Polestar.On("STEP_UPDATED", function(i) got[#got + 1] = E.GetStepView(i, true) end)
			Polestar.On("STEP_UPDATED", function(i) got[#got + 1] = E.GetStepView(i, true) end)
			check()
			w.turnIn(783); flush(); check()
			w.accept(7, { { required = 10 } }, "Kobold Camp Cleanup"); flush(); check()
			got = {}
			w.progress(7, 1, 4); flush(); check()
			r.listeners = #got >= 2 and got[1] == got[2]
			local before = E.GetStepView(3, true)
			E.ToggleGoal(3, 1)
			local after = E.GetStepView(3, true)
			r.tick = { before.goals[1].status, after ~= before and after.goals[1].status }
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out["same"], true, "one moment, one view: {out}");
	assert_eq!(out["plain"], true, "a plain read is built afresh: {out}");
	assert_eq!(out["message"], true, "a message starts a new moment");
	assert_eq!(out["event"], true, "a game event starts a new moment");
	assert_eq!(out["request"], true, "a change asked of the Engine starts a new moment");
	assert_eq!(out["frame"], true, "the next frame starts a new moment");
	assert_eq!(out["listeners"], true, "two listeners of one message share the view: {out}");
	assert_eq!(out["differ"], 0, "a shared view reads as a fresh one at every point: {out}");
	assert_eq!(out["points"], 4);
	assert_eq!(out["tick"], json!(["active", "done"]), "a tick shows at once in the next shared read: {out}");
}

// The Quality of Life refreshes of one frame (QoL.Coalesce: the bag glow, the buttons...) share the step view the
// first builds (#2555: a kill built one per refresh), and it reads as a fresh view; a message one of them sends starts
// a new moment, so the next builds its own. Each refresh still runs once per frame, in the order asked.
#[test]
fn the_quality_of_life_refreshes_of_one_frame_share_a_step_view() {
	let out = run1(Run {
		full: true,
		script: r#"
			local w, QoL = stub.world, Polestar.QoL
			w.accept(783, {}, "A Threat Within"); flush()
			local got, order, fresh = {}, {}, true
			local function statuses(v)
				local s = {}
				for _, g in ipairs(v.goals) do s[#s + 1] = tostring(g.status) .. ":" .. tostring(g.text) end
				return table.concat(s, "|")
			end
			local function reader(name, after)
				return QoL.Coalesce(function()
					order[#order + 1] = name
					got[name] = QoL.CurrentStep()
					if statuses(got[name]) ~= statuses(E.GetStepView(E.GetStepIndex())) then fresh = false end
					if after then after() end
				end)
			end
			local a, b, c = reader("a"), reader("b", function() Polestar.Fire("TEST_SAID") end), reader("c")
			a(); b(); a(); stub.advance(0.02)
			local r = { shared = got.a ~= nil and got.a == got.b }
			got = {}
			b(); c(); stub.advance(0.02)
			r.message = got.b ~= nil and got.c ~= nil and got.b ~= got.c
			r.order, r.fresh = table.concat(order), fresh
			emit(r)
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "shared": true, "message": true, "order": "abbc", "fresh": true }), "{out}");
}

// Fitz's 0.4.5 RC3 probe: a kill and its loot asked for most of the refreshes in one frame or two (the step key and
// item buttons, the bag glow, quest loot, bag space, gear: 2-8 ms each in the client), and they ran in that one frame.
// They share one pass a frame, which runs them in the order asked for at most QoL.PASS_MS (debugprofilestop) and
// leaves the rest to the next frame's pass; one always runs, and one asked again while it waits still runs once.
#[test]
fn the_quality_of_life_refreshes_spread_over_frames_within_their_budget() {
	let out = run1(Run {
		full: true,
		script: r#"
			local QoL = Polestar.QoL
			flush()
			local fake = 0
			debugprofilestop = function() return fake end
			local frames, frame = {}, 1
			local function reader(name, ms)
				return QoL.Coalesce(function()
					fake = fake + ms
					frames[#frames + 1] = frame .. name
				end)
			end
			local a, b, c, d = reader("a", 1.5), reader("b", 1.5), reader("c", 0.2), reader("d", 3)
			a(); b(); c(); d(); b()
			for f = 1, 4 do frame = f; stub.advance(0.02) end
			emit({ ran = table.concat(frames, " "), budget = QoL.PASS_MS })
		"#,
		..Default::default()
	});
	assert_eq!(out["budget"], 2, "{out}");
	assert_eq!(out["ran"], "1a 1b 2c 2d", "two of 1.5 ms fill a 2 ms pass, the rest go next frame, once each: {out}");
}

// The guide window reads the step views of a moment shared (Engine.GetStepView(i, true)), as the other readers do: a
// step change built the shown step's view for the window, again for "Then:" and the "Up next" rows, beside the ones
// the arrow and the buttons build (#2537). Its views read as fresh ones.
#[test]
fn the_guide_window_reads_the_moments_shared_step_views() {
	let out = run1(Run {
		full: true,
		script: r#"
			local w, GF = stub.world, Polestar.UI.GuideFrame
			PolestarGuideFrame:Show(); flush()
			local reads, unshared = 0, 0
			local view = E.GetStepView
			E.GetStepView = function(i, shared)
				local src = debug.getinfo(2, "S").source or ""
				if src:find("UI/GuideFrame", 1, true) then
					reads = reads + 1
					if not shared then unshared = unshared + 1 end
				end
				return view(i, shared)
			end
			w.accept(783, {}); flush()
			w.turnIn(783); flush()
			GF.Render()
			local shown = GF.View and GF.View()
			local fresh = view(E.GetStepIndex())
			emit({ read = reads > 0, unshared = unshared, same = shown ~= nil and fresh ~= nil and shown.title == fresh.title
				and #shown.goals == #fresh.goals })
		"#,
		..Default::default()
	});
	assert_eq!(out, json!({ "read": true, "unshared": 0, "same": true }), "{out}");
}

// The guide window's progress count without the frame's spike (Engine.ProgressSoon): after a change the count runs
// over the next frames, 40 steps a frame, and lands with GetProgress's numbers; then it is kept for the evaluation. A
// change half way starts it again on the new state.
#[test]
fn the_progress_count_runs_over_frames_and_lands_with_the_same_numbers() {
	let out = run1(Run {
		guides: LONG,
		script: r#"
			local w = stub.world
			local Own
			for _, fn in pairs(E) do
				if type(fn) == "function" then
					for i = 1, 255 do
						local n, v = debug.getupvalue(fn, i)
						if not n then break end
						if n == "Own" and type(v) == "table" then Own = v end
					end
				end
			end
			E.SetGuide("test/long"); flush()
			local slices, slice = 0, Own.progressSlice
			Own.progressSlice = function(...) slices = slices + 1; return slice(...) end
			local got = {}
			local function cb(d, t) got[#got + 1] = { d, t } end
			stub.advance(1)
			local d0, t0 = E.GetProgress()
			w.accept(9100, {}, "Q100"); flush()
			local first = E.ProgressSoon(cb)
			for _ = 1, 20 do if #got > 0 then break end; stub.advance(0.02) end
			local d1, t1 = E.GetProgress()
			local kept = { E.ProgressSoon(cb) }
			local landed = got[1] or false
			-- A change half way: the count starts again and lands with the new numbers.
			w.accept(9110, {}, "Q110"); flush()
			got, slices = {}, 0
			E.ProgressSoon(cb)
			stub.advance(0.02)
			-- Not the last step (Q120): done ahead, that is the guide's end.
			w.accept(9119, {}, "Q119")
			for _ = 1, 40 do if #got > 0 then break end; stub.advance(0.02) end
			local d2, t2 = E.GetProgress()
			emit({ before = { d0, t0 }, first = first == nil, landed = landed, sync = { d1, t1 }, kept = kept,
				again = got[1] or false, sync2 = { d2, t2 }, slices = slices, calls = #got })
		"#,
		..Default::default()
	});
	assert_eq!(out["first"], true, "no count kept for the new evaluation: {out}");
	assert_eq!(out["sync"], json!([out["before"][0].as_i64().unwrap() + 1, 120]), "the accept ahead counts done: {out}");
	assert_eq!(out["landed"], out["sync"], "the count lands with GetProgress's numbers: {out}");
	assert_eq!(out["kept"], out["sync"], "then it is kept for the evaluation");
	assert_eq!(out["again"], out["sync2"], "a change half way: the newest numbers: {out}");
	assert_eq!(out["sync2"][0].as_i64().unwrap(), out["before"][0].as_i64().unwrap() + 3);
	assert!(out["slices"].as_i64().unwrap() >= 3, "120 steps take three frames at least: {out}");
	assert_eq!(out["calls"], 1, "each asker called once: {out}");
}

// 120 steps of one accept each, for the progress count.
const LONG: &str = r#"
local steps = {}
for k = 1, 120 do
	steps[k] = { title = "Q" .. k, goals = { { t = "accept", quest = 9000 + k, title = "Q" .. k, npc = 823, npcName = "Deputy Willem", map = 1429, x = 48.2, y = 42.0 } } }
end
Polestar.RegisterGuide({ id = "test/long", pack = "test", title = "Long", faction = "Alliance", minLevel = 1, maxLevel = 60, zone = 1429, steps = steps })
"#;

// #2461 (Erisez, Skyborne Druid 51, 0.3.7.2, Horde Azshara): Betrayed (3504) taken early in Orgrimmar and handed in
// to Ag'tor, who gave the next Betrayed (3505); when the guide reached its "accept Betrayed" step, the accept stayed
// open (3504 was in neither the log nor, for the client, done) and he had to skip it. A quest whose later chain is in
// the log or done is behind the player: the loaded quest database's follow-ups (its `pre`/`preAll` read the other
// way, transitively) that this character can take and that need it (in `preAll`, or a one-of `pre` naming no other
// quest this character can take) prove it. The accept and its hand-in are then done.
const BETRAYED: &str = r#"
Polestar.RegisterGuide({ id = "test/betrayed", pack = "test", title = "Azshara", faction = "Horde", minLevel = 44, maxLevel = 54, zone = 1411, steps = {
	{ title = "Belgrom Rockmaul", goals = { { t = "accept", quest = 3504, title = "Betrayed", npc = 4485, npcName = "Belgrom Rockmaul", map = 1411, x = 40, y = 40 } } },
	{ title = "Ag'tor Bloodfist", goals = { { t = "turnin", quest = 3504, title = "Betrayed", npc = 8576, npcName = "Ag'tor Bloodfist", map = 1411, x = 60, y = 60 } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

fn betrayed(records: &str, world: &str) -> Value {
	let script = format!(
		r#"
		{}
		{records}
		{world}
		stub.fire("QUEST_LOG_UPDATE"); E.SetGuide("test/betrayed"); flush()
		local v1, v2 = E.GetStepView(1), E.GetStepView(2)
		emit({{ index = E.GetStepIndex(), accept = v1.goals[1].status, turnin = v2.goals[1].status }})"#,
		forge_addontest::questdb::ADD_RECORDS_LUA
	);
	run1(Run {
		guides: BETRAYED,
		before: r#"w.race, w.raceName, w.faction, w.class, w.className, w.level = "Orc", "Orc", "Horde", "WARRIOR", "Warrior", 51"#,
		full: true,
		script: &script,
		..Default::default()
	})
}

// Layout: title, level, minLevel, races, classes, faction, start, finish, startItem, pre (one of), excl, objectives,
// zone, events, skill, holiday, preAll.
const BETRAYED_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[3504] = { "Betrayed", 53, 44, 178, nil, 2 },
	[3505] = { "Betrayed", 53, 44, 178, nil, 2, nil, nil, nil, { 3504 } },
	[3506] = { "Betrayed", 53, 44, 178, nil, 2, nil, nil, nil, { 3505 } },
	[3507] = { "Betrayed", 53, 44, 178, nil, 2, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, { 3506 } },
	[9001] = { "Either lead-in, Horde", 50, 44, 178, nil, 2 },
	[9002] = { "Open after 3504 or 9001", 53, 44, 178, nil, 2, nil, nil, nil, { 3504, 9001 } },
	[9003] = { "Alliance lead-in", 50, 44, 77, nil, 1 },
	[9004] = { "Open after 3504 or the Alliance lead-in", 53, 44, 178, nil, 2, nil, nil, nil, { 3504, 9003 } },
})
"#;

#[test]
fn an_accept_and_hand_in_are_done_once_a_later_quest_of_the_chain_is_in_the_log_or_done_2461_betrayed() {
	let held = json!({ "index": 1, "accept": "active", "turnin": "pending" });
	let past = json!({ "index": 3, "accept": "done", "turnin": "done" });
	let at = |db: &str, world: &str| betrayed(db, world);
	assert_eq!(at(BETRAYED_DB, ""), held, "nothing of the chain taken: the accept holds");
	assert_eq!(at(BETRAYED_DB, "w.onQuest(3505, { { required = 10, fulfilled = 1 } })"), past, "Ag'tor's Betrayed in the log (Erisez's state)");
	assert_eq!(at(BETRAYED_DB, "w.onQuest(3507, {})"), past, "a later part in the log: 3507 needs 3506 (preAll), which needs 3505, which needs 3504");
	assert_eq!(at(BETRAYED_DB, "w.complete({ 3505 })"), past, "a later part done");
	assert_eq!(at(BETRAYED_DB, "w.onQuest(9002, {})"), held, "a quest open after 3504 or another lead-in this character can take proves neither");
	assert_eq!(at(BETRAYED_DB, "w.onQuest(9004, {})"), past, "the other lead-in is the Alliance's: for a Horde character it proves 3504");
	assert_eq!(at("", "w.onQuest(3505, {})"), held, "no quest database loaded: nothing known, the accept holds as before");
}

// #2465 (Juamillas, Scourge Paladin, 0.4.1.1): the game never flags Seeking the Kor Gem (95042) completed, even with
// An Underrated Talent (95111) and the rest of the chain done, and no prerequisite links them, so the paladin guide
// waited on its accept. The quest database's `doneBy` (field 21) names the quests that prove it done: one of them in
// the log or done, or one of their follow-ups, and its accept and hand-in are done.
const KOR_GEM_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[3504] = { "Seeking the Kor Gem", 53, 44, 178, nil, 2, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 3505 },
	[3505] = { "An Underrated Talent", 53, 44, 178, nil, 2 },
	[3506] = { "Ott's Masterwork", 53, 44, 178, nil, 2, nil, nil, nil, { 3505 } },
})
"#;

#[test]
fn a_quest_the_game_never_flags_is_done_once_a_quest_its_done_by_names_is_taken_2465_kor_gem() {
	let held = json!({ "index": 1, "accept": "active", "turnin": "pending" });
	let past = json!({ "index": 3, "accept": "done", "turnin": "done" });
	assert_eq!(betrayed(KOR_GEM_DB, ""), held, "nothing after it taken: the accept holds");
	assert_eq!(betrayed(KOR_GEM_DB, "w.complete({ 3505 })"), past, "An Underrated Talent done (Juamillas's state)");
	assert_eq!(betrayed(KOR_GEM_DB, "w.onQuest(3505, {})"), past, "in the log");
	assert_eq!(betrayed(KOR_GEM_DB, "w.onQuest(3506, {})"), past, "a follow-up of it in the log");
}

// #2461 on the shipped guides (addon/Polestar_Guides_Horde): Erisez had Ag'tor's Betrayed (3505) in the log while
// 06-azshara's Orgrimmar step held her on Belgrom's letter (3504). Since #2390 Betrayed starts at Ag'tor Bloodfist in
// Valormok on Forever, so no Horde guide takes 3504 any more and the route takes 3505 from Ag'tor (50-60/02-felwood's
// Valormok stop since the 0.4.2 route round, 50-60/04-azshara before); the engine's rule for an accept that a later
// part of its chain makes moot stays pinned by the test above.
#[test]
fn erisezs_betrayed_no_shipped_horde_guide_holds_on_belgroms_letter_2461() {
	let dir = forge_addontest::run::addons_dir();
	let before = r#"local w = stub.world
w.race, w.raceName, w.faction, w.class, w.className, w.level = "Skyborne", "Skyborne", "Horde", "DRUID", "Druid", 50"#;
	let script = r#"
stub.login(); stub.advance(0.25)
local G = Polestar.Guides
local r = { guides = 0, belgrom = {}, agtor = false }
for _, h in ipairs(G.List()) do
	local def = G.Get(h.id)
	if def and h.id:find("^forever/") then
		r.guides = r.guides + 1
		for _, step in ipairs(def.steps or {}) do
			for _, x in ipairs(step.goals or {}) do
				if x.t == "accept" and x.quest == 3504 then r.belgrom[#r.belgrom + 1] = h.id end
				if x.t == "accept" and x.quest == 3505 and h.id == "forever/horde/50-60/02-felwood" then r.agtor = true end
			end
		end
	end
end
r.belgrom = table.concat(r.belgrom, ", ")
emit(r)
"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: before.to_string(),
		addons: vec![Addon::name("Polestar"), Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")), Addon::dir("Polestar_Guides_Horde", dir.join("Polestar_Guides_Horde"))],
		script: script.to_string(),
		..Default::default()
	})
	.remove(0);
	assert!(out["guides"].as_u64().unwrap_or(0) > 20, "the Horde guides are in: {out}");
	assert_eq!(out["belgrom"], "", "no Horde guide takes Belgrom's letter (3504): {out}");
	assert_eq!(out["agtor"], true, "50-60/02-felwood takes Betrayed (3505) from Ag'tor Bloodfist: {out}");
}

// #2681 and #2683 (roethlar and Fibrasek, Scourge Paladins 24 and 27, 0.4.0.1, Horde 02-the-barrens at Camp
// Taurajo): "Turn in Ishamuhale" showed done with Ishamuhale (882) still in the log at 0/1, and the step went on to
// Enraged Thunder Lizards (907), which Jorn Skyseer doesn't offer before Ishamuhale is handed in. The quest
// database lists Melor Sends Word (1130, from Jorn, from level 20) as needing 882, so a character carrying 1130 made
// 882 look handed in (#2461's rule); players' recordings show Jorn offering 1130 without 882. A quest still in the
// log is never handed in, whatever its later chain says: the game takes it out of the log at the hand-in.
const ISHAMUHALE: &str = r#"
Polestar.RegisterGuide({ id = "test/barrens", pack = "test", title = "The Barrens", faction = "Horde", minLevel = 14, maxLevel = 30, zone = 1411, steps = {
	{ title = "Camp Taurajo", goals = {
		{ t = "turnin", quest = 882, title = "Ishamuhale", npc = 3387, npcName = "Jorn Skyseer", map = 1411, x = 44.9, y = 59.1 },
		{ t = "accept", quest = 907, title = "Enraged Thunder Lizards", npc = 3387, npcName = "Jorn Skyseer", map = 1411, x = 44.9, y = 59.1 },
	} },
	{ goals = { { t = "level", level = 60 } } },
} })
"#;

// Layout as BETRAYED_DB's: 1130's one-of `pre` is 882, as in 0.4.0.1's quest database.
const ISHAMUHALE_DB: &str = r#"
Polestar.QuestDB.SetMeta({ schema = 2 })
AddRecords("quests", {
	[882] = { "Ishamuhale", 19, 10, 178, nil, 2, nil, nil, nil, { 3261 } },
	[907] = { "Enraged Thunder Lizards", 18, 10, 178, nil, 2, nil, nil, nil, { 882 } },
	[1130] = { "Melor Sends Word", 30, 20, 178, nil, 2, nil, nil, nil, { 882 } },
})
"#;

#[test]
fn a_quest_still_in_the_log_is_not_handed_in_whatever_its_later_chain_says_2681_ishamuhale() {
	let at = |world: &str| {
		let script = format!(
			r#"
			{}
			{ISHAMUHALE_DB}
			{world}
			stub.fire("QUEST_LOG_UPDATE"); E.SetGuide("test/barrens"); flush()
			local v = E.GetStepView(1)
			emit({{ index = E.GetStepIndex(), turnin = v.goals[1].status, accept = v.goals[2].status }})"#,
			forge_addontest::questdb::ADD_RECORDS_LUA
		);
		run1(Run {
			guides: ISHAMUHALE,
			before: r#"w.race, w.raceName, w.faction, w.class, w.className, w.level = "Scourge", "Undead", "Horde", "PALADIN", "Paladin", 24"#,
			full: true,
			script: &script,
			..Default::default()
		})
	};
	let carrying = at("w.onQuest(882, { { required = 1, fulfilled = 0 } }); w.onQuest(1130, {})");
	assert_eq!(carrying["index"], 1, "the guide stays at Camp Taurajo: {carrying}");
	assert_ne!(carrying["turnin"], "done", "Ishamuhale at 0/1 in the log is not handed in, 1130 in the log or not: {carrying}");
	let alone = at("w.onQuest(882, { { required = 1, fulfilled = 0 } })");
	assert_eq!(carrying, alone, "1130 in the log changes nothing while 882 is in it");
	assert_eq!(at("w.onQuest(1130, {}); w.onQuest(907, { { required = 3, fulfilled = 0 } })")["turnin"], "done", "with 882 out of the log and 907 taken, #2461's rule still counts it handed in");
}

#[test]
fn t_2939_bloodmage_supplies_count_each_unpaid_quest_against_the_same_stack() {
	for (faction, race, guide) in [("Alliance", "Human", "forever/alliance/50-60/01-burning-steppes"), ("Horde", "Tauren", "forever/horde/40-50/05-the-hinterlands")] {
		let dir = forge_addontest::run::addons_dir();
		let part = format!("Polestar_Guides_{faction}");
		let out = emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: format!(r#"local w = stub.world; w.race, w.faction, w.level = "{race}", "{faction}", 51"#),
			addons: vec![Addon::files("Polestar", &["Core/Core.xml"]), Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")), Addon::dir(&part, dir.join(&part))],
			script: format!(
				r#"local w, E = stub.world, Polestar.Engine
				local id = "{guide}"
				local organs = {{ [8391]=true, [8392]=true, [8393]=true, [8394]=true, [8396]=true }}
				stub.login()
				-- Three of each item satisfies several individual lines, not all the payments.
				for item in pairs(organs) do w.addItem(item, 3) end
				local log = {{}}
				for _, step in ipairs(Polestar.Guides.Get(id).steps) do
					for _, g in ipairs(step.goals) do
						if g.t == "collect" and organs[g.item] and g.quest then
							local lines = log[g.quest] or {{}}
							log[g.quest] = lines
							lines[g.oi] = {{ type = "item", required = g.count, fulfilled = math.min(3, g.count) }}
						end
					end
				end
				for q, lines in pairs(log) do w.onQuest(q, lines) end
				stub.fire("QUEST_LOG_UPDATE"); E.SetGuide(id); stub.advance(0.5)
				local function view()
					local rows = {{}}
					for s, step in ipairs(E.GetGuide().steps) do
						for gi, g in ipairs(step.goals) do
							if g.t == "collect" and organs[g.item] and w.log[g.quest] then
								local v = E.GetStepView(s).goals[gi]
								if v.status ~= "skipped" and v.status ~= "na" and not v.folded then
									rows[#rows + 1] = g.item .. ":" .. tostring(v.progress and v.progress.cur) .. "/" .. tostring(v.progress and v.progress.max)
								end
							end
						end
					end
					table.sort(rows); emit(rows)
				end
				view()
				w.turnIn(2583); w.addItem(8392, -3); w.addItem(8393, -2); w.addItem(8394, -1); stub.advance(0.5)
				view()
				E.SkipQuest(2585); stub.advance(0.5); view()"#
			),
			..Default::default()
		});
		assert_eq!(out[0], json!(["8391:3/5", "8392:3/6", "8393:3/6", "8394:3/11", "8396:3/14"]), "{faction}");
		assert_eq!(out[1], json!(["8391:3/5", "8392:0/3", "8393:1/4", "8394:2/10", "8396:3/14"]), "{faction} after paying");
		assert_eq!(out[2], json!(["8391:3/5", "8392:0/2", "8393:1/1", "8394:2/10", "8396:3/12"]), "{faction} after skipping");
	}
}

#[test]
fn shared_collect_does_not_charge_the_required_row_for_optional_or_skipped_work() {
	let out = run(Run {
		guides: r#"
			local function supply(q, n, optional)
				return { t = "collect", quest = q, item = 950, itemName = "Candle", oi = 1, count = n, optional = optional }
			end
			assert(Polestar.RegisterGuide({ id = "test/candles", pack = "test", title = "Candles", steps = {
				{ goals = { supply(11, 2), supply(12, 4), supply(13, 8, true) } },
			} }))
		"#,
		before: "w.onQuest(11, {2}); w.onQuest(12, {4}); w.onQuest(13, {8}); w.addItem(950, 3)",
		script: r#"
			stub.fire("QUEST_LOG_UPDATE"); assert(E.SetGuide("test/candles")); flush()
			local function counts()
				local g = E.GetStepView(1).goals
				emit({g[1].progress.cur, g[1].progress.max, not not g[2].folded, not not g[3].folded, g[3].status == "skipped"})
			end
			counts(); assert(E.SkipGoal(1, 3)); counts(); assert(E.SkipGoal(1, 3)); counts()
		"#,
		..Default::default()
	});
	let open = json!([3, 6, true, false, false]);
	assert_eq!(out, vec![open.clone(), json!([3, 6, true, false, true]), open]);
}

// #5183: the fishing guides buy and equip the Fishing Pole (6256), and both counted that item only, so a Strong
// Fishing Pole in the bags or in hand held them at "Buy Fishing Pole". Any fishing pole does for both.
#[test]
fn any_fishing_pole_does_for_the_pole_s_buy_and_equip_5183() {
	let guides = format!(
		"{NORTHSHIRE}{}",
		r#"
Polestar.RegisterGuide({ id = "test/pole", pack = "test", title = "Fishing", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Buy a Fishing Pole", goals = { { t = "buy", item = 6256, itemName = "Fishing Pole", count = 1, map = 1429, x = 48, y = 40 } } },
	{ title = "Equip it", goals = { { t = "equip", item = 6256, itemName = "Fishing Pole" } } },
	{ goals = { { t = "level", level = 60 } } },
} })
"#
	);
	let script = r#"
			local w = stub.world
			E.SetGuide("test/pole"); flush()
			local at = { E.GetStepIndex() }
			w.addItem(6365, 1); flush()
			at[#at + 1] = E.GetStepIndex()
			w.removeItem(6365); w.equip(6365, true); flush()
			at[#at + 1] = E.GetStepIndex()
			emit(at)
		"#;
	assert_eq!(run1(Run { guides: &guides, full: true, script, ..Default::default() }), json!([1, 2, 3]), "a Strong Fishing Pole in the bags, then in hand");
}

// #5999: an evaluation armed (ns.After) whose timer never ran left the Engine's flag set, so every later request
// waited for it and the guide ignored quest accepts until a reload. Here the first request's timer is lost; the
// accept comes `after` seconds later.
fn lost_flush(after: f64) -> Value {
	run1(Run {
		script: &format!(
			r#"
			flush()
			local real, held = Polestar.After, nil
			Polestar.After = function(s, fn) held = fn Polestar.After = real end
			E.RequestUpdate()
			stub.advance({after})
			local t0 = stub.now
			stub.world.accept(783, {{}})
			local at
			for _ = 1, 60 do
				stub.advance(0.05)
				if E.GetStepIndex() == 2 then at = stub.now - t0 break end
			end
			local step = E.GetStepIndex()
			if held then held() end
			stub.advance(0.25)
			emit({{ step = step, seconds = at, lost = held ~= nil, late = E.GetStepIndex() }})"#
		),
		..Default::default()
	})
}

#[test]
fn a_quest_accepted_long_after_an_evaluation_whose_timer_never_fired_still_moves_the_guide_on_5999() {
	let got = lost_flush(5.0);
	assert_eq!(got["lost"], true, "the first request's timer was held back: {got}");
	assert_eq!(got["step"], 2, "the accept moves the guide on: {got}");
	assert!(got["seconds"].as_f64().unwrap() <= 0.5, "at once: {got}");
	assert_eq!(got["late"], 2, "the lost timer turning up after all changes nothing: {got}");
}

#[test]
fn an_evaluation_whose_timer_never_fires_is_armed_again_by_the_watch_within_a_second_or_two_5999() {
	// The accept comes while the lost evaluation is not yet late: no event asks again, the watch does.
	let got = lost_flush(0.0);
	assert_eq!(got["step"], 2, "the accept moves the guide on: {got}");
	assert!(got["seconds"].as_f64().unwrap() <= 2.0, "within a second or two: {got}");
	assert_eq!(got["late"], 2, "{got}");
}
