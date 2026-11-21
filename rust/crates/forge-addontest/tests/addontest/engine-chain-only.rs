//! "Chain quests only" (behavior.chainOnly, off by default): a character who out-levelled a zone (dungeons) goes
//! back to an earlier leveling guide while a later one is open in another tab. The earlier guide keeps only what
//! the later guides need: the lead-ins to their quests, down the chain through this guide's own quests, and the
//! quests they hand in. Everything else is left out, a quest in the log that no later guide needs too, unless it
//! is ready to hand in, and "left out here" says why. Real Core manifest, stub world.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::Value;

// A level-27 Human.
const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 50, 50)
w.race, w.raceName, w.faction, w.class, w.className = "Human", "Human", "Alliance", "WARRIOR", "Warrior"
w.level = 27
"#;

// test/early (22-26) leads to test/later (25-30). Later's Onward (401) needs Middle (302), which needs Lead-in
// (301), both in Early; Later hands in Carried (304), taken in Early. Side (303) and Side in the log (305) lead
// nowhere.
const GUIDES: &str = r#"
Polestar.RegisterGuide({ id = "test/early", pack = "test", title = "Early", faction = "Alliance", minLevel = 22, maxLevel = 26, next = "test/later", steps = {
	{ goals = { { t = "accept", quest = 301, title = "Lead-in", qlvl = 22 } } },
	{ goals = { { t = "turnin", quest = 301, title = "Lead-in" }, { t = "accept", quest = 302, title = "Middle", qlvl = 23, pre = { 301 } } } },
	{ goals = { { t = "accept", quest = 303, title = "Side", qlvl = 24 } } },
	{ goals = { { t = "accept", quest = 304, title = "Carried", qlvl = 24 } } },
	{ goals = { { t = "accept", quest = 305, title = "Side in the log", qlvl = 24 } } },
	{ goals = { { t = "turnin", quest = 302, title = "Middle" }, { t = "turnin", quest = 303, title = "Side" }, { t = "turnin", quest = 305, title = "Side in the log" } } },
} })
Polestar.RegisterGuide({ id = "test/later", pack = "test", title = "Later", faction = "Alliance", minLevel = 25, maxLevel = 30, steps = {
	{ goals = { { t = "accept", quest = 401, title = "Onward", qlvl = 27, pre = { 302 } } } },
	{ goals = { { t = "turnin", quest = 304, title = "Carried" } } },
	{ goals = { { t = "turnin", quest = 401, title = "Onward" } } },
} })
"#;

// ACCEPT(q) / TURNIN(q): that goal's status in the loaded guide ("na": left out) and its kept text; OUT(): every
// quest "left out here" lists, as "quest kind: text [fix]".
const HELPERS: &str = r#"
E = Polestar.Engine
function flush() stub.advance(0.25) end
local function find(t, q)
	local g = E.GetGuide()
	for i, step in ipairs(g.steps) do
		for gi, goal in ipairs(step.goals) do
			if goal.t == t and goal.quest == q then
				local v = E.GetStepView(i).goals[gi]
				return v.status .. (v.keptGreyText and (" | " .. v.keptGreyText) or "")
			end
		end
	end
	return "none"
end
function ACCEPT(q) return find("accept", q) end
function TURNIN(q) return find("turnin", q) end
function OUT()
	local list = {}
	for i = 1, #E.GetGuide().steps do
		for _, o in ipairs(E.LeftOutHere(i)) do
			list[#list + 1] = o.quest .. " " .. o.kind .. ": " .. o.text .. (o.fix and (" [" .. o.fix.kind .. "]") or "")
		end
	end
	return list
end
stub.world.onQuest(305, { 10 })
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
"#;

const REPORT: &str = r#"
emit({ guide = E.GetGuide().id, a301 = ACCEPT(301), a302 = ACCEPT(302), a303 = ACCEPT(303), a304 = ACCEPT(304),
	a305 = ACCEPT(305), t303 = TURNIN(303), t305 = TURNIN(305), out = OUT() })
"#;

fn run(chain_only: bool, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".into(), format!("PolestarDB = {{ schema = 1, settings = {{ behavior = {{ chainOnly = {chain_only}, autoAccept = false, autoSelectGuide = false }} }} }}"))],
		script: [TEST_PACK, TEST_SOURCE, GUIDES, HELPERS, script, REPORT].join("\n"),
		..Default::default()
	})
	.remove(0)
}

// Later open, then Early opened beside it (the fresh-start note's link): only the chain to Onward and the quest
// Later hands in stay.
const BEHIND: &str = r#"
E.SetGuide("test/later"); flush()
E.OpenTab("test/early", true); flush()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(1)
"#;

fn s(out: &Value, k: &str) -> String {
	out[k].as_str().unwrap_or("").to_string()
}

#[test]
fn going_back_with_a_later_guide_open_keeps_only_the_quests_the_later_guides_need() {
	let out = run(true, BEHIND);
	assert_eq!(out["guide"], "test/early", "{out}");
	for k in ["a301", "a302", "a304"] {
		assert_ne!(s(&out, k), "na", "{k} stays: {out}");
	}
	assert!(s(&out, "a301").contains("Kept for a later guide: opens"), "{out}");
	assert!(s(&out, "a302").contains("Onward"), "Middle opens Onward: {out}");
	assert!(s(&out, "a304").contains("Kept: a later guide hands it in"), "{out}");
	assert_eq!(s(&out, "a303"), "na", "Side leads nowhere: {out}");
	assert_eq!(s(&out, "t303"), "na", "its hand-in goes with it: {out}");
	// In the log, not ready to hand in, needed by nothing later.
	assert_eq!(s(&out, "a305"), "na", "{out}");
	assert_eq!(s(&out, "t305"), "na", "{out}");
	let here: Vec<&str> = out["out"].as_array().map(|a| a.iter().filter_map(Value::as_str).collect()).unwrap_or_default();
	assert!(here.contains(&"303 chainOnly: No later guide needs it (Chain quests only) [chainOnly]"), "{out}");
	assert!(!here.iter().any(|h| h.starts_with("301 ") || h.starts_with("302 ") || h.starts_with("304 ")), "{out}");
}

#[test]
fn a_quest_in_the_log_ready_to_hand_in_stays() {
	let out = run(true, &(BEHIND.to_owned() + "stub.world.finish(305); stub.advance(1)\n"));
	assert_ne!(s(&out, "t305"), "na", "Side in the log, done, keeps its hand-in: {out}");
	assert_eq!(s(&out, "a303"), "na", "{out}");
}

#[test]
fn with_no_later_guide_open_or_the_setting_off_the_guide_is_whole() {
	let alone = run(true, "E.SetGuide(\"test/early\"); flush()\n");
	let off = run(false, BEHIND);
	for out in [&alone, &off] {
		assert_eq!(out["guide"], "test/early", "{out}");
		for k in ["a301", "a302", "a303", "a304", "t303", "t305"] {
			assert_ne!(s(out, k), "na", "{k}: {out}");
		}
		let here: Vec<&str> = out["out"].as_array().map(|a| a.iter().filter_map(Value::as_str).collect()).unwrap_or_default();
		assert!(!here.iter().any(|h| h.contains("chainOnly")), "{out}");
	}
}
