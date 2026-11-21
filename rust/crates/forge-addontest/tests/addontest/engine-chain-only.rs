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
	run_with(GUIDES, chain_only, script, REPORT)
}

fn run_with(guides: &str, chain_only: bool, script: &str, report: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".into(), format!("PolestarDB = {{ schema = 1, settings = {{ behavior = {{ chainOnly = {chain_only}, autoAccept = false, autoSelectGuide = false }} }} }}"))],
		script: [TEST_PACK, TEST_SOURCE, guides, HELPERS, script, report].join("\n"),
		..Default::default()
	})
	.remove(0)
}

// Quests on the way, worth their XP: Early's chain to Later's Onward runs at (50, 50) in Elwynn (30 yards a
// percent across). Nearby (1,500 XP) is 30 yards off it, Far (1,500) 900 yards, Cheap (400) 30 yards. A quest at
// 27 pays about 1,800 (the median of the quests at 26-28 here, from the Codex), so 900 is worth it: Nearby stays,
// Far is off the way, Cheap pays too little. Nearby's follow-up (309, 1,500 XP, 30 yards off Nearby) stays too:
// its prerequisite is kept. Without the Codex none is kept.
const NEAR_GUIDES: &str = r#"
local function at(x, y) return { map = 1429, x = x, y = y } end
local function goal(t, extra) for k, v in pairs(extra) do t[k] = v end return t end
Polestar.RegisterGuide({ id = "test/early", pack = "test", title = "Early", faction = "Alliance", minLevel = 22, maxLevel = 26, next = "test/later", steps = {
	{ goals = { goal({ t = "accept", quest = 301, title = "Lead-in", qlvl = 22 }, at(50, 50)) } },
	{ goals = { goal({ t = "turnin", quest = 301, title = "Lead-in" }, at(50, 50)), goal({ t = "accept", quest = 302, title = "Middle", qlvl = 23, pre = { 301 } }, at(50, 50)) } },
	{ goals = { goal({ t = "accept", quest = 306, title = "Nearby", qlvl = 26 }, at(51, 50)) } },
	{ goals = { goal({ t = "accept", quest = 307, title = "Far", qlvl = 26 }, at(80, 50)) } },
	{ goals = { goal({ t = "accept", quest = 308, title = "Cheap", qlvl = 26 }, at(50, 51)) } },
	{ goals = { goal({ t = "turnin", quest = 306, title = "Nearby" }, at(51, 50)), goal({ t = "accept", quest = 309, title = "Follow-up", qlvl = 26, pre = { 306 } }, at(52, 50)) } },
	{ goals = { goal({ t = "turnin", quest = 302, title = "Middle" }, at(50, 50)), goal({ t = "turnin", quest = 307, title = "Far" }, at(80, 50)),
		goal({ t = "turnin", quest = 308, title = "Cheap" }, at(50, 51)), goal({ t = "turnin", quest = 309, title = "Follow-up" }, at(52, 50)) } },
} })
Polestar.RegisterGuide({ id = "test/later", pack = "test", title = "Later", faction = "Alliance", minLevel = 25, maxLevel = 30, steps = {
	{ goals = { goal({ t = "accept", quest = 401, title = "Onward", qlvl = 27, pre = { 302 } }, at(20, 20)) } },
	{ goals = { goal({ t = "accept", quest = 402, title = "Two", qlvl = 27 }, at(20, 20)), goal({ t = "accept", quest = 403, title = "Three", qlvl = 28 }, at(20, 20)),
		goal({ t = "accept", quest = 404, title = "Four", qlvl = 26 }, at(20, 20)) } },
} })
"#;

const CODEX: &str = r#"
local XP = { [301] = 900, [302] = 1000, [306] = 1500, [307] = 1500, [308] = 400, [309] = 1500, [401] = 2000, [402] = 2000, [403] = 2200, [404] = 1800 }
Polestar.Codex = { IsLoaded = function() return true end, Quest = function(id) return XP[id] and { id = id, xp = XP[id] } or nil end }
"#;

const NEAR_REPORT: &str = r#"
emit({ guide = E.GetGuide().id, a302 = ACCEPT(302), a306 = ACCEPT(306), a307 = ACCEPT(307), a308 = ACCEPT(308), a309 = ACCEPT(309),
	t307 = TURNIN(307), out = OUT() })
"#;

#[test]
fn quests_on_the_chain_s_way_paying_half_a_quest_at_your_level_stay_the_rest_say_why_not() {
	let out = run_with(NEAR_GUIDES, true, &(CODEX.to_owned() + BEHIND), NEAR_REPORT);
	assert_eq!(out["guide"], "test/early", "{out}");
	assert!(s(&out, "a302").contains("Kept for a later guide"), "{out}");
	assert!(s(&out, "a306").contains("Kept: on the way, 1500 XP"), "{out}");
	assert!(s(&out, "a309").contains("Kept: on the way, 1500 XP"), "its prerequisite is kept: {out}");
	assert_eq!(s(&out, "a307"), "na", "{out}");
	assert_eq!(s(&out, "t307"), "na", "{out}");
	assert_eq!(s(&out, "a308"), "na", "{out}");
	let here: Vec<&str> = out["out"].as_array().map(|a| a.iter().filter_map(Value::as_str).collect()).unwrap_or_default();
	assert!(here.iter().any(|h| h.starts_with("307 chainOnly: Off the way: ")), "{out}");
	assert!(here.contains(&"308 chainOnly: Pays 400 XP, under half a quest at your level (Chain quests only) [chainOnly]"), "{out}");
	assert!(!here.iter().any(|h| h.starts_with("306 ") || h.starts_with("309 ")), "{out}");
}

// The shipped Alliance guides: a level 27 Human out-levelled Redridge in dungeons, with Duskwood (27-29) open,
// opens Redridge beside it. Every quest of Duskwood's fresh-start header (the Redridge quests its XP follows on
// from) that Redridge gives out stays, though Duskwood's own plan (Own.withFeeders) leaves out the Duskwood quests
// they lead to; and Redridge is not kept whole.
#[test]
fn shipped_redridge_beside_duskwood_keeps_the_quests_duskwood_follows_on_from() {
	let dir = forge_addontest::run::addons_dir();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: r#"local w = stub.world
w.race, w.raceName, w.faction, w.class, w.className, w.level = "Human", "Human", "Alliance", "WARRIOR", "Warrior", 27"#
			.to_string(),
		addons: vec![
			Addon::files("Polestar", &["Core/Core.xml"]),
			Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")),
			Addon::dir("Polestar_Guides_Alliance", dir.join("Polestar_Guides_Alliance")),
		],
		saved: vec![("Polestar".into(), "PolestarDB = { schema = 1, settings = { behavior = { chainOnly = true, autoAccept = false, autoSelectGuide = false } } }".into())],
		script: r#"
E = Polestar.Engine
for id, b in pairs(Polestar.MapFrames.era) do stub.world.addMap(id, b) end
stub.login(); stub.advance(0.25)
E.SetGuide("forever/alliance/05-duskwood"); stub.advance(0.25)
local needs = Polestar.Guides.Get("forever/alliance/05-duskwood").fresh.needs
E.OpenTab("forever/alliance/04-redridge-mountains", true); stub.advance(0.25)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(2)
local g = E.GetGuide()
local status, kept, out = {}, {}, 0
for i, step in ipairs(g.steps) do
	for gi, goal in ipairs(step.goals) do
		if goal.t == "accept" and goal.quest and E.Applies(i, gi) and status[goal.quest] == nil then
			local v = E.GetStepView(i).goals[gi]
			status[goal.quest] = v.status
		end
	end
end
local seen = {}
for i = 1, #g.steps do
	for _, o in ipairs(E.LeftOutHere(i)) do
		if o.kind == "chainOnly" and not seen[o.quest] then seen[o.quest] = true; out = out + 1 end
	end
end
for _, q in ipairs(needs) do
	if status[q] ~= nil then kept[#kept + 1] = q .. ":" .. status[q] end
end
emit({ guide = g.id, kept = kept, out = out })
"#
		.to_string(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["guide"], "forever/alliance/04-redridge-mountains", "{out}");
	let kept: Vec<&str> = out["kept"].as_array().map(|a| a.iter().filter_map(Value::as_str).collect()).unwrap_or_default();
	assert!(!kept.is_empty(), "Redridge gives out some of Duskwood's lead-ins: {out}");
	assert!(kept.iter().all(|k| !k.ends_with(":na")), "{out}");
	assert!(out["out"].as_u64().unwrap_or(0) > 0, "the rest of Redridge is left out: {out}");
}

// A later guide opened before its lead-ins: its plan leaves Onward out (Lead-in and Middle are in Early, far off).
// Doing them, in any guide, plans the open tab again: Onward is back without reopening it, and the tab stays open.
#[test]
fn a_lead_in_handed_in_brings_the_quest_it_leads_to_back_into_the_open_later_guide() {
	let report = r#"
local function has(q)
	for _, step in ipairs(E.GetGuide().steps) do
		for _, gl in ipairs(step.goals) do if gl.t == "accept" and gl.quest == q then return true end end
	end
	return false
end
E.SetGuide("test/later"); flush()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(1)
local before = has(401)
local w = stub.world
w.accept(301, {}); stub.advance(0.5); w.turnIn(301); stub.advance(0.5)
local mid = has(401)
w.accept(302, {}); stub.advance(0.5); w.turnIn(302); stub.advance(1)
emit({ guide = E.GetGuide().id, before = before, mid = mid, after = has(401), tabs = #E.GetTabs() })
"#;
	let out = run_with(NEAR_GUIDES, false, "", report);
	assert_eq!(out["before"], false, "planned out before its lead-ins: {out}");
	assert_eq!(out["after"], true, "back once they are done: {out}");
	assert_eq!(out["guide"], "test/later", "{out}");
	assert_eq!(out["tabs"], 1, "{out}");
}

#[test]
fn without_the_codex_only_the_chain_stays() {
	let out = run_with(NEAR_GUIDES, true, BEHIND, NEAR_REPORT);
	assert!(s(&out, "a302").contains("Kept for a later guide"), "{out}");
	for k in ["a306", "a307", "a308", "a309"] {
		assert_eq!(s(&out, k), "na", "{k}: {out}");
	}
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
