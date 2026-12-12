//! Every guide stands on its own (#1353): a character opens a leveling guide without the guides before it (a
//! fresh start at its level, a skipped guide, or 0.3.5's new route order for a 0.3.4 character). Accepts that
//! wait on an earlier guide's quest are planned for: a feeder chain in the guide's own zones that costs at
//! most 5 minutes goes in beside the guide's nearest step; every other such accept is left out with its
//! quest's goals, and a step left with no quest goal goes. Nothing shows in the guide window; the report names
//! both.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1440, { name = "Ashenvale", c = 1, left = 1000, right = -1000, top = 1000, bottom = -3000 })
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1440, 70, 66)
w.race, w.faction, w.class, w.className, w.level = "Tauren", "Horde", "PALADIN", "Paladin", 26
w.titles[6383] = "The Ashenvale Hunt"; w.titles[216] = "Between a Rock and a Thistlefur"; w.titles[98] = "Off the Route"
w.complete({ 421, 494 })
w.onQuest(6382, {})
"#;

// The route: Ashenvale & Silverpine Forest -> Hillsbrad Foothills -> The Barrens & Stonetalon Mountains ->
// Ashenvale & Thousand Needles. Ashenvale & Thousand Needles goes Zoram'gar Outpost, Splintertree Post (its
// own errand), Senani Thunderheart, Karang Amakkar, Night Run. The furbolgs of Between a Rock and a Thistlefur
// stand at FUR (map, x, y). A side guide off the route takes Off the Route (98), which only it gives.
const GUIDES: &str = r#"
local A = 1440
local function acc(q, title, pre, x, y) return { t = "accept", quest = q, title = title, pre = pre, map = A, x = x or 50, y = y or 50, qlvl = 24 } end
local function hand(q, title, x, y) return { t = "turnin", quest = q, title = title, map = A, x = x or 50, y = y or 50 } end
Polestar.RegisterGuide({ id = "test/side", pack = "test", title = "Side Trip", faction = "Horde", minLevel = 20, maxLevel = 30, steps = {
	{ title = "Elsewhere", goals = { acc(98, "Off the Route") } },
} })
Polestar.RegisterGuide({ id = "test/05", pack = "test", title = "Ashenvale & Silverpine Forest", faction = "Horde", minLevel = 21, maxLevel = 22, next = "test/06", steps = {
	{ title = "The Sepulcher", goals = { acc(421, "Prove Your Worth"), hand(421, "Prove Your Worth") } },
	{ title = "Night Run", note = "Senani Thunderheart stands at Night Run.", goals = {
		hand(6382, "The Ashenvale Hunt", 73, 61), acc(6383, "The Ashenvale Hunt", { 6382 }, 73, 61), hand(6383, "The Ashenvale Hunt", 73, 61),
		acc(997, "Another Errand", nil, 73, 61),
	} },
	{ title = "Zoram'gar Outpost", goals = { acc(216, "Between a Rock and a Thistlefur", nil, 70, 66) } },
	{ title = "Thistlefur Village", goals = { { t = "kill", target = "Thistlefur Avenger", count = 8, quest = 216, oi = 1, map = FUR[1], x = FUR[2], y = FUR[3] } } },
	{ title = "Zoram'gar Outpost", goals = { hand(216, "Between a Rock and a Thistlefur", 70, 66) } },
} })
Polestar.RegisterGuide({ id = "test/06", pack = "test", title = "Hillsbrad Foothills", faction = "Horde", minLevel = 22, maxLevel = 24, next = "test/04", steps = {
	{ title = "Tarren Mill", goals = { acc(494, "Time To Strike"), hand(494, "Time To Strike") } },
} })
Polestar.RegisterGuide({ id = "test/04", pack = "test", title = "The Barrens & Stonetalon Mountains", faction = "Horde", minLevel = 24, maxLevel = 26, next = "test/07", steps = {
	{ title = "Sun Rock", goals = { acc(1087, "Cenarius' Legacy"), hand(1087, "Cenarius' Legacy") } },
} })
Polestar.RegisterGuide({ id = "test/07", pack = "test", title = "Ashenvale & Thousand Needles", faction = "Horde", minLevel = 26, maxLevel = 30, steps = {
	{ title = "Zoram'gar Outpost", goals = { acc(6442, "Naga at the Zoram Strand", nil, 70, 66), acc(99, "After the Detour", { 98 }, 70, 66) } },
	{ title = "Splintertree Post", goals = { acc(25, "Stonetalon Standstill", nil, 73, 61) } },
	{ title = "Senani Thunderheart", goals = {
		{ t = "goto", map = A, x = 73, y = 61 },
		acc(23, "Ursangous's Paw", { 6383 }, 73, 61), acc(24, "Shadumbra's Head", { 6383 }, 73, 61),
	} },
	{ title = "Karang Amakkar", goals = { { t = "goto", map = A, x = 70, y = 66 }, acc(6621, "King of the Foulweald", { 216 }, 70, 66) } },
	{ title = "Night Run", goals = { hand(23, "Ursangous's Paw", 73, 61), hand(24, "Shadumbra's Head", 73, 61), hand(25, "Stonetalon Standstill", 73, 61) } },
} })
"#;

const HELPERS: &str = r#"
E = Polestar.Engine
function flush() stub.advance(0.25) end
function brief(i)
	local out = {}
	for g, v in ipairs(E.GetStepView(i).goals) do out[g] = v.status .. ":" .. tostring(v.unavailableText) end
	return out
end
-- Each step: its title, where it comes from, its goals.
function shape()
	local out = {}
	for i, step in ipairs(E.GetGuide().steps) do
		local q = {}
		for _, goal in ipairs(step.goals) do q[#q + 1] = goal.t .. (goal.quest and (":" .. goal.quest) or "") end
		out[i] = E.GetStepView(i).title .. (step.feeder and (" <" .. step.feeder .. " " .. step.feederStep .. ">") or "") .. " " .. table.concat(q, " ")
	end
	return out
end
-- The accepts left "Requires ... first".
function requires()
	local out = {}
	for i = 1, E.GetStepCount() do
		for _, v in ipairs(E.GetStepView(i).goals) do
			if v.unavailable == "pre" then out[#out + 1] = v.unavailableText end
		end
	end
	return out
end
stub.login()
Polestar.Set("behavior.autoAccept", false)
stub.fire("QUEST_LOG_UPDATE"); flush()
"#;

fn run(before: &str, fur: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: format!("{TEST_PACK}\n{TEST_SOURCE}\nFUR = {{ {fur} }}\n{GUIDES}\n{HELPERS}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

const OPEN: &str = r#"
E.SetGuide("test/07"); flush()
local g = E.GetGuide()
local r = { shape = shape(), requires = requires(), at = E.GetStepIndex(), feeders = g.feeders or 0, hidden = {} }
for q in pairs(g.hidden or {}) do r.hidden[#r.hidden + 1] = q end
table.sort(r.hidden)
"#;

const NEAR: &str = "1440, 71, 64";
const FAR: &str = "1440, 20, 20";
const ELSEWHERE: &str = "1429, 50, 50";

#[test]
fn t_1353_local_feeders_go_in_beside_the_guide_s_nearest_step_in_its_own_zone() {
	let out = run("", NEAR, &format!("{OPEN}\nemit(r)"));
	// The hunt goes in after the guide's own Splintertree Post stop, before Senani's accepts that need it; the
	// furbolg chain at the Zoram'gar start, its kills a short walk away. The off-route quest's accept goes.
	assert_eq!(
		out["shape"],
		json!([
			"Zoram'gar Outpost <test/05 3> accept:216",
			"Thistlefur Village <test/05 4> kill:216",
			"Zoram'gar Outpost <test/05 5> turnin:216",
			"Zoram'gar Outpost accept:6442 accept:99",
			"Splintertree Post accept:25",
			"Night Run <test/05 2> turnin:6382 accept:6383 turnin:6383",
			"Senani Thunderheart goto accept:23 accept:24",
			"Karang Amakkar goto accept:6621",
			"Night Run turnin:23 turnin:24 turnin:25",
		])
	);
	// After the Detour waits on a quest only a guide off the route gives: a gap of the route, left as it is.
	assert_eq!(out["requires"], json!(["Requires “Off the Route” first"]));
	assert_eq!(out["hidden"].as_array().map_or(0, |a| a.len()), 0);
	assert_eq!(out["at"], 1);
}

#[test]
fn an_unpriced_remote_feeder_does_not_land_at_the_start_of_a_guide() {
	let out = run(
		"",
		NEAR,
		r#"
local function goal(t, q, map, pre)
	return { t = t, quest = q, title = "An errand", map = map, x = 50, y = 50, pre = pre }
end
local function register(id, steps, after)
	Polestar.RegisterGuide({ id = id, pack = "test", title = id, faction = "Horde", minLevel = 26, maxLevel = 30, steps = steps, next = after })
end
-- The client cannot resolve the later zone's world frame. Its appearance
-- near the end of the guide is not a trip there at the beginning.
register("test/source", { { goals = { goal("accept", 901, 1452), goal("turnin", 901, 1452) } } }, "test/trip")
register("test/trip", {
	{ goals = { goal("accept", 902, 1440) } },
	{ goals = { { t = "goto", map = 1452, x = 49, y = 50 } } },
	{ goals = { goal("accept", 903, 1452, {901}) } },
})
E.SetGuide("test/trip"); flush()
local g = E.GetGuide()
emit({ first = g.steps[1].goals[1].quest, hidden = (g.hidden or {})[903] ~= nil })
"#,
	);
	assert_eq!(out, json!({"first": 902, "hidden": true}));
}

#[test]
fn feeder_work_must_fit_the_visits_in_route_order() {
	for (work_map, imported) in [(1440, false), (1429, true)] {
		let out = run(
			"",
			NEAR,
			&format!(
				r#"
local function at(t, q, map, pre)
	return {{ t = t, quest = q, title = "An errand", map = map, x = 50, y = 50, pre = pre }}
end
Polestar.RegisterGuide({{ id = "test/earlier", pack = "test", title = "Earlier", faction = "Horde", minLevel = 26, maxLevel = 30, next = "test/later", steps = {{
	{{ goals = {{ at("accept", 910, 1429) }} }},
	{{ goals = {{ {{ t = "kill", target = "Wolf", quest = 910, oi = 1, map = {work_map}, x = 50, y = 50 }} }} }},
	{{ goals = {{ at("turnin", 910, 1429) }} }},
}} }})
Polestar.RegisterGuide({{ id = "test/later", pack = "test", title = "Later", faction = "Horde", minLevel = 26, maxLevel = 30, steps = {{
	{{ goals = {{ at("accept", 911, 1440) }} }},
	{{ goals = {{ at("accept", 912, 1429) }} }},
	{{ goals = {{ at("accept", 913, 1429, {{910}}) }} }},
}} }})
E.SetGuide("test/later"); flush()
local g = E.GetGuide()
emit({{ first = g.steps[1].goals[1].quest, hidden = (g.hidden or {{}})[913] ~= nil, feeder = g.steps[3] and g.steps[3].feeder or false }})
"#
			),
		);
		assert_eq!(out["first"], 911);
		assert_eq!(out["hidden"], !imported, "work map {work_map}: {out}");
		assert_eq!(out["feeder"], if imported { json!("test/earlier") } else { json!(false) });
	}
}

#[test]
fn far_or_other_zone_feeders_stay_out_and_their_quests_and_empty_steps_go() {
	// The furbolgs far across the zone: over five minutes, so King of the Foulweald goes, and Karang's step
	// with it (only its walk was left).
	let far = run("", FAR, &format!("{OPEN}\nemit(r)"));
	assert_eq!(
		far["shape"],
		json!([
			"Zoram'gar Outpost accept:6442 accept:99",
			"Splintertree Post accept:25",
			"Night Run <test/05 2> turnin:6382 accept:6383 turnin:6383",
			"Senani Thunderheart goto accept:23 accept:24",
			"Night Run turnin:23 turnin:24 turnin:25",
		])
	);
	assert_eq!(far["hidden"], json!([6621]));
	assert_eq!(far["requires"], json!(["Requires “Off the Route” first"]));
	// In another zone: the same.
	let other = run("", ELSEWHERE, &format!("{OPEN}\nemit(r)"));
	assert_eq!(other["hidden"], json!([6621]));
}

// The guide window's "Left out" line for a quest left out names the quest it needs in the game's language, as the
// quest's own line does (#3015's group quest question had the same slip): on a German client King of the
// Foulweald reads "Requires “Zwischen Fels und Distelfell” first", not the guide's English title.
#[test]
fn a_left_out_quest_names_the_quest_it_needs_in_the_game_s_language() {
	let out = run(
		"function GetLocale() return \"deDE\" end\nw.titles[216] = \"Zwischen Fels und Distelfell\"\n",
		FAR,
		&format!(
			r#"{OPEN}
local why = {{}}
for i = 1, E.GetStepCount() do
	for _, o in ipairs(E.LeftOutHere(i, true)) do
		if o.quest == 6621 then why[#why + 1] = o.text end
	end
end
emit({{ hidden = r.hidden, why = why }})"#
		),
	);
	assert_eq!(out, json!({ "hidden": [6621], "why": ["Requires “Zwischen Fels und Distelfell” first"] }));
}

#[test]
fn a_player_who_did_the_route_gets_the_guide_as_written() {
	let out = run("w.complete({ 6382, 6383, 216, 98 }); w.abandon(6382)\n", NEAR, &format!("{OPEN}\nemit(r)"));
	assert_eq!(json!([out["feeders"], out["shape"].as_array().unwrap().len()]), json!([0, 5]));
	assert_eq!(out["hidden"].as_array().map_or(0, |a| a.len()), 0);
	assert_eq!(out["requires"].as_array().map_or(0, |a| a.len()), 0);
}

#[test]
fn done_feeder_steps_move_on_a_skipped_one_keeps_its_quests_skipped_at_the_next_open() {
	let out = run(
		"",
		NEAR,
		&format!(
			r#"{OPEN}
		-- The furbolg chain: taken, then its kills skipped.
		stub.world.accept(216, {{ 8 }}, "Between a Rock and a Thistlefur"); stub.fire("QUEST_LOG_UPDATE"); flush()
		r.after = E.GetStepIndex()
		E.Skip(); flush()
		r.feedSkips = PolestarCharDB.feedSkips and PolestarCharDB.feedSkips[216] or false
		-- Opened again: the chain the player skipped stays out; King of the Foulweald stays.
		E.SetGuide("test/04"); flush(); E.SetGuide("test/07"); flush()
		r.again = shape()
		r.karang = brief(5)
		emit(r)"#
		),
	);
	assert_eq!(out["after"], 2, "taken: on to the kills");
	assert_eq!(out["feedSkips"], true);
	assert_eq!(
		out["again"],
		json!([
			"Zoram'gar Outpost accept:6442 accept:99",
			"Splintertree Post accept:25",
			"Night Run <test/05 2> turnin:6382 accept:6383 turnin:6383",
			"Senani Thunderheart goto accept:23 accept:24",
			"Karang Amakkar goto accept:6621",
			"Night Run turnin:23 turnin:24 turnin:25",
		])
	);
	// King of the Foulweald is not left out. Between a Rock and a Thistlefur is in the log but its kills were skipped:
	// Karang takes it in only once they are done, so the accept says so (a held prerequisite counts as coming only
	// when finished, #1372, #1998).
	assert_eq!(out["karang"][1], "skipped:Hand in \u{201c}Between a Rock and a Thistlefur\u{201d} first");
}

#[test]
fn the_report_names_the_planned_steps_and_the_quests_left_out() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::name("Polestar")],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
FUR = {{ {FAR} }}
{GUIDES}
{HELPERS}
E.SetGuide("test/07"); flush()
E.Goto(3); flush()
emit({{ text = table.concat(Polestar.UI.Report.Details().lines, "\n") }})"#
		),
		..Default::default()
	})
	.remove(0);
	let text = out["text"].as_str().unwrap_or("");
	assert!(text.contains("[planned: 1 feeder steps, ~0 min]"), "{text}");
	assert!(text.contains("King of the Foulweald [hidden: needs Between a Rock and a Thistlefur from Ashenvale & Silverpine Forest]"), "{text}");
	// After the Detour waits on a quest no guide of the route gives: a gap of the route, not left out.
	assert!(!text.contains("After the Detour [hidden"), "{text}");
	assert!(text.contains("[feeder from test/05 step 2]"), "{text}");
}

#[test]
fn saved_tabs_get_their_plan_once_the_quest_log_is_in_with_their_skips_carried_along() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".to_string(), r#"PolestarCharDB = { schema = 1, tabs = { "test/07" }, activeTab = 1, skipped = { ["test/07"] = { [2] = true } } }"#.to_string())],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
FUR = {{ {NEAR} }}
{GUIDES}
E = Polestar.Engine
stub.login(); stub.advance(0.25)
local before = E.GetStepCount()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.25)
emit({{ before = before, after = E.GetStepCount(), first = E.GetStepView(1).title, skipped = PolestarCharDB.skipped["test/07"] }})"#
		),
		..Default::default()
	})
	.remove(0);
	assert_eq!(json!([out["before"], out["after"], out["first"]]), json!([5, 9, "Zoram'gar Outpost"]));
	// The guide's own Splintertree Post, skipped before as step 2, is still the one skipped (now step 5).
	assert_eq!(out["skipped"], json!({ "5": true }));
}

const MALIFAX_DONE: &str = "264, 421, 425, 428, 429, 430, 435, 437, 438, 439, 440, 443, 449, 460, 461, 477, 478, 479, 481, 482, 516, 743,
	744, 745, 746, 747, 748, 749, 750, 751, 752, 753, 754, 755, 756, 757, 758, 759, 760, 761, 763, 764, 765, 766,
	767, 771, 772, 773, 775, 780, 781, 819, 833, 843, 844, 845, 846, 848, 849, 850, 851, 852, 855, 858, 860, 861,
	863, 865, 867, 868, 869, 870, 871, 872, 875, 876, 877, 878, 879, 880, 881, 882, 883, 884, 885, 886, 887, 888,
	890, 891, 892, 893, 894, 895, 896, 898, 899, 900, 901, 902, 903, 905, 906, 907, 913, 1492, 1656, 3221, 3261,
	3281, 3301, 3376, 3921, 3922, 3923, 4921, 5041, 5052, 91920, 91921, 95494, 95495, 95507, 95508, 95621, 95774,
	95805, 95981, 96130, 96605, 96659, 96661, 97242, 97246, 97249, 97253, 97275, 97326, 97485, 98093, 98424,
	98430, 98435, 99079, 99080, 99081, 99082, 99101, 99108, 99411";
const WETLANDS_DONE: &str = "9, 12, 13, 14, 20, 22, 36, 38, 56, 57, 64, 65, 66, 89, 92, 95, 101, 102, 125, 127, 128, 129, 130, 131, 133, 148, 149, 150, 151, 153, 154, 156, 157, 158, 159, 164, 165, 170, 179, 182, 183, 184, 218, 219, 226, 230, 233, 234, 244, 245, 246, 262, 265, 266, 268, 282, 287, 291, 308, 310, 311, 312, 313, 315, 317, 318, 319, 320, 384, 400, 403, 412, 413, 417, 419, 420, 432, 433, 453, 729, 731, 944, 947, 948, 949, 950, 951, 953, 954, 955, 956, 957, 958, 963, 965, 966, 982, 983, 984, 985, 986, 993, 994, 1001, 1002, 1003, 1138, 1141, 2098, 2118, 2138, 2139, 2160, 3361, 3364, 3365, 3524, 4681, 4722, 4723, 4725, 4727, 4728, 4730, 4731, 4732, 4733, 4740, 4761, 4762, 4763, 4811, 4812, 4813, 5541, 87760, 92742, 92744, 92745, 92747, 92748, 92909, 92910, 95065, 95212, 95213, 95214, 95217, 96139, 96390, 96391, 96392, 96408, 96608, 96628, 96629, 97263, 97277, 97914, 98013, 98025, 98042, 98319, 98321, 98322, 98323, 98326, 98386, 98407, 99158, 99159, 99160, 99161, 99162";
const WETLANDS_LOG: &str = "945, 968, 98461, 967, 990, 97926, 173, 174, 337, 134, 323";

// Joe: a Tauren Warrior at 24 who played only Mulgore (forever/horde/tauren/01-mulgore's hand-ins) and loads
// The Barrens & Stonetalon Mountains (24-26).
const JOE_DONE: &str = "743, 744, 745, 746, 747, 748, 749, 750, 751, 752, 753, 754, 755, 756, 757, 758, 759, 760, 761, 763, 764, 765, 766, 767, 771, 772, 773, 775, 780, 781, 833, 860, 861, 886, 1656, 3376, 95805, 96130, 96605, 96659, 96661, 97485, 98424, 98430, 98435, 99079, 99080, 99081, 99082, 99101, 99108, 99411";

fn shipped(faction: &str, race: &str, class: &str, level: u32, done: &str, log: &str, guide: &str) -> Value {
	shipped_with(faction, race, class, level, done, log, guide, "")
}

// `extra`: Lua run after login, before the quest log is in (stubs for the Codex, ...).
#[allow(clippy::too_many_arguments)]
fn shipped_with(faction: &str, race: &str, class: &str, level: u32, done: &str, log: &str, guide: &str, extra: &str) -> Value {
	let dir = forge_addontest::run::addons_dir();
	let part = format!("Polestar_Guides_{faction}");
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!(
			r#"local w = stub.world
w.race, w.faction, w.class, w.className, w.level = "{race}", "{faction}", "{class}", "{class}", {level}
w.complete({{ {done} }})
for _, q in ipairs({{ {log} }}) do w.onQuest(q, {{ 1 }}) end"#
		),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"]), Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")), Addon::dir(&part, dir.join(&part))],
		script: format!(
			r#"
E = Polestar.Engine
-- The client's maps as the pack has them (the stub world knows none).
for id, b in pairs(Polestar.MapFrames.era) do stub.world.addMap(id, b) end
stub.login(); stub.advance(0.25)
{extra}
Polestar.Set("behavior.autoAccept", false)
-- Opened before the quest log is in: the guide as written; then the log, and the plan.
E.SetGuide("{guide}"); stub.advance(0.25)
local function look()
	local g = E.GetGuide()
	local accepts, requires, empty, seen = 0, {{}}, 0, {{}}
	for i = 1, E.GetStepCount() do
		local v = E.GetStepView(i)
		if #g.steps[i].goals == 0 then empty = empty + 1 end
		for gi, goal in ipairs(g.steps[i].goals) do
			if goal.t == "accept" and E.Applies(i, gi) and not seen[goal.quest] then
				seen[goal.quest] = true
				accepts = accepts + 1
				local u = v.goals[gi]
				if u and u.unavailable == "pre" then requires[#requires + 1] = goal.quest end
			end
		end
	end
	table.sort(requires)
	return {{ steps = E.GetStepCount(), accepts = accepts, requires = requires, empty = empty }}
end
local before = look()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.25)
local after, g = look(), E.GetGuide()
local own = {{}}
for i, step in ipairs(g.steps) do
	if not step.feeder then for _, goal in ipairs(step.goals) do if goal.map then own[goal.map] = true end end end
end
local feeders, applicable, outside, hidden = {{}}, {{}}, 0, {{}}
for i, step in ipairs(g.steps) do
	if step.feeder then
		local q = {{}}
		for gi, goal in ipairs(step.goals) do
			q[#q + 1] = goal.t .. ":" .. tostring(goal.quest)
			if E.Applies(i, gi) then applicable[#applicable + 1] = q[#q] end
			if goal.map and not own[goal.map] then outside = outside + 1 end
		end
		feeders[#feeders + 1] = i .. " " .. step.title .. " [" .. step.feeder .. " " .. step.feederStep .. "] " .. table.concat(q, " ")
	end
end
for q in pairs(g.hidden or {{}}) do hidden[#hidden + 1] = q end
table.sort(hidden)
local collects = {{}}
for _, step in ipairs(g.steps) do
	for _, goal in ipairs(step.goals) do if goal.t == "collect" and not goal.quest and goal.item then collects[#collects + 1] = goal.item end end
end
emit({{ guide = g.title, before = before, after = after, feeders = feeders, applicable = applicable, outside = outside, hidden = hidden, collects = collects, cost = g.feedCost or 0 }})"#
		),
		..Default::default()
	})
	.remove(0)
}

// A Lua list (an empty one comes out as {}).
fn ids(v: &Value) -> Vec<u64> {
	v.as_array().map(|a| a.iter().map(|x| x.as_u64().unwrap()).collect()).unwrap_or_default()
}

fn lines(v: &Value) -> Vec<String> {
	v.as_array().map(|a| a.iter().map(|x| x.as_str().unwrap().to_string()).collect()).unwrap_or_default()
}

#[test]
fn t_3033_unfinished_tusks_come_before_the_imported_gromgol_hand_in() {
	let plan = |progress: i32| {
		let mut setup = String::from("Polestar.Set('behavior.skipGrey', true); stub.world.moveTo(1434, 35.6, 10.5); stub.world.complete({194});");
		if progress >= 0 {
			setup.push_str(&format!("stub.world.onQuest(195, {{10}}); stub.world.progress(195, 1, {progress});"));
		}
		let out = shipped_with("Alliance", "Human", "WARRIOR", 39, "", "", "forever/alliance/40-50/01-stranglethorn-vale", &setup);
		lines(&out["feeders"])
	};
	for progress in [-1, 0, 4, 10] {
		let visits = plan(progress);
		let at = |goal: &str| visits.iter().position(|line| line.split_whitespace().any(|word| word == goal));
		let payment = at("turnin:195").unwrap_or_else(|| panic!("visit Hemet at progress={progress}: {visits:?}"));
		assert!(payment <= at("accept:196").unwrap());
		if progress < 10 {
			assert!(at("kill:195").unwrap() < payment, "raptors before hand-in at {progress}/10: {visits:?}");
		}
		assert_eq!(at("accept:195").is_some(), progress < 0);
	}
}

#[test]
fn t_1353_joe_fresh_at_24_in_the_barrens_and_stonetalon_mountains_gets_a_clean_guide() {
	let out = shipped("Horde", "Tauren", "WARRIOR", 24, JOE_DONE, "264", "forever/horde/04-the-barrens");
	println!("{}", serde_json::to_string_pretty(&out).unwrap());
	assert_eq!(out["guide"], "The Barrens & Stonetalon Mountains");
	let before = ids(&out["before"]["requires"]);
	assert!(!before.is_empty(), "a fresh start had accepts passed: {before:?}");
	// After: every such accept either opened by a local feeder or left out; no feeder outside the guide's
	// zones; no empty step.
	let after = ids(&out["after"]["requires"]);
	let hidden = ids(&out["hidden"]);
	assert!(after.len() < before.len(), "{out}");
	for q in &hidden {
		assert!(!after.contains(q), "{q} is left out, never shown as Requires");
	}
	assert_eq!(out["outside"], 0);
	assert_eq!(out["after"]["empty"], 0);
	assert!(out["cost"].as_f64().unwrap() <= 300.0 * lines(&out["feeders"]).len().max(1) as f64);
}

// A routed flight (Menethil to Chillwind Camp, f3a8ce54cf): the feeder's work lies on the arrival side, in the zone of
// the camp the next step stands at, far from the flight master the travel step points at. Either end of that routed
// leg serves the feeder, so it goes in at the camp instead of the accept being left out. The geometry: the flight
// master (FM) stands on the border of the travel zone (1437), the camp (CAMP) just over it in the arrival zone
// (1422), the feeder's kills (KILLS) 1,500 yd on, beside a place the guide went earlier (EARLIER): a cheap feeder
// (Own.feedCost), its kills ~1,640 yd from the flight master (more than FEED_LOCAL there and back).
#[test]
fn a_routed_flight_keeps_the_feeder_at_its_arrival_end() {
	let out = run(
		r#"
stub.world.addMap(1437, { name = "Wetlands", c = 0, left = 0, right = -2000, top = 0, bottom = -2000 })
stub.world.addMap(1422, { name = "Western Plaguelands", c = 0, left = 0, right = -2000, top = 2000, bottom = 0 })
"#,
		NEAR,
		r#"
local EARLIER, ELSEWHERE, FM, CAMP, KILLS = { 1422, 50, 25 }, { 1437, 50, 50 }, { 1437, 50, 2 }, { 1422, 50, 95 }, { 1422, 50, 20 }
local function at(goal, p) goal.map, goal.x, goal.y = p[1], p[2], p[3]; return goal end
local function register(id, steps, after)
	Polestar.RegisterGuide({ id = id, pack = "test", title = id, faction = "Horde", minLevel = 24, maxLevel = 30, steps = steps, next = after })
end
register("test/source", {
	{ title = "Camp", goals = { at({ t = "accept", quest = 901, title = "Clear the Way" }, CAMP) } },
	{ title = "Fields", goals = { at({ t = "kill", target = "Skeletal Flayer", count = 10, quest = 901, oi = 1 }, KILLS) } },
	{ title = "Camp", goals = { at({ t = "turnin", quest = 901, title = "Clear the Way" }, CAMP) } },
}, "test/trip")
register("test/trip", {
	{ title = "Earlier", goals = { at({ t = "accept", quest = 902, title = "An errand" }, EARLIER) } },
	{ title = "Elsewhere", goals = { at({ t = "turnin", quest = 902, title = "An errand" }, ELSEWHERE) } },
	{ title = "Fly to the camp", goals = { at({ t = "goto" }, FM), { t = "fly", location = "Camp" } } },
	{ title = "Camp", goals = { at({ t = "accept", quest = 903, title = "The watchtowers", pre = { 901 } }, CAMP) } },
})
E.SetGuide("test/trip"); flush()
local g = E.GetGuide()
emit({ guide = g.id, shape = shape(), hidden = (g.hidden or {})[903] ~= nil })
"#,
	);
	assert_eq!(out["guide"], "test/trip", "{out}");
	assert_eq!(out["hidden"], false, "the camp's accept stays: {out}");
	assert_eq!(
		out["shape"],
		json!([
			"Earlier accept:902",
			"Elsewhere turnin:902",
			"Fly to the camp goto fly",
			"Camp <test/source 1> accept:901",
			"Fields <test/source 2> kill:901",
			"Camp <test/source 3> turnin:901",
			"Camp accept:903",
		]),
		"the feeder goes in at the arrival camp: {out}"
	);
}

// The shipped route since 0.4.2: the Plaguelands guide writes Chillwind Camp's first quest (Clear the Way, 5092) for a
// character without the Burning Steppes guide's stop there, so the cauldron pickup (5097) stays for a fresh start.
#[test]
fn a_fresh_start_on_the_plaguelands_guide_keeps_the_chillwind_chain() {
	let out = shipped("Alliance", "Human", "WARRIOR", 55, "", "", "forever/alliance/50-60/04-western-plaguelands");
	assert!(!ids(&out["hidden"]).contains(&5097), "the cauldron pickup at Chillwind Camp stays in the guide: {out}");
	assert!(!ids(&out["hidden"]).contains(&5092), "Clear the Way is the guide's own step: {out}");
}

#[test]
fn t_1353_malifax_and_a_player_who_did_the_route_on_the_shipped_ashenvale() {
	let out = shipped("Horde", "Tauren", "PALADIN", 26, MALIFAX_DONE, "6382", "forever/horde/07-ashenvale");
	println!("{}", serde_json::to_string_pretty(&out).unwrap());
	let before = ids(&out["before"]["requires"]);
	// The hunt trophies (2, 23, 24) wait in the guide itself for The Ashenvale Hunt (`when turnedin 6383`, #1531,
	// 58d54acf1): never a Requires line, before the plan or after. King of the Foulweald (6621) opens with Between a
	// Rock and a Thistlefur (216), which the guide takes itself from Karang since the 0.4.0 Horde route: no Requires
	// line either.
	for q in [2, 23, 24, 6621] {
		assert!(!before.contains(&q), "{q} waits in the guide, no Requires line: {before:?}");
	}
	let after = ids(&out["after"]["requires"]);
	for q in [2, 23, 24, 6621] {
		assert!(!after.contains(&q), "{q} is no longer shown as Requires: {after:?}");
	}
	assert_eq!(out["outside"], 0);
	assert_eq!(out["after"]["empty"], 0);
	// #1531: a quest left out goes with the item it starts from (Ursangous's Paw 16303 for 23, Shadumbra's Head
	// 16304 for 24, Sharptalon's Claw 16305 for 2): no kill for an item only a hidden quest wants.
	let hidden = ids(&out["hidden"]);
	let collects = ids(&out["collects"]);
	for (q, item) in [(23, 16303), (24, 16304), (2, 16305)] {
		if hidden.contains(&q) {
			assert!(!collects.contains(&item), "{item} is collected for {q}, which is left out: {out}");
		}
	}

	// A player who did the route: the guide as written.
	let normal = shipped("Horde", "Tauren", "PALADIN", 26, &format!("{MALIFAX_DONE}, 6382, 6383, 216"), "", "forever/horde/07-ashenvale");
	assert!(lines(&normal["feeders"]).is_empty() && ids(&normal["hidden"]).is_empty(), "{normal}");
	assert_eq!(normal["after"], normal["before"]);
}

// The fresh-start sweep (0.3.6): an Orc 39 loading Stranglethorn Vale (Horde 40-50) with no
// earlier guides got Bloody Bone Necklace (596) put in as a local feeder for Split Bone Necklace (598), which
// also needs The Vile Reef (629): the plan followed only the first missing prerequisite, so 598 still read
// "Requires The Vile Reef" on its accept, its skulls and its hand-in, and the feeder opened nothing. Same for Big
// Game Hunter (208: 188, 193 and 197). An accept opens only once every missing prerequisite is put in; else it
// is left out, and a chain no accept can use stays out.
#[test]
fn an_accept_missing_several_prerequisites_is_planned_for_all_of_them_or_left_out() {
	let out = shipped("Horde", "Orc", "WARRIOR", 39, "", "", "forever/horde/40-50/01-stranglethorn-vale");
	let after = ids(&out["after"]["requires"]);
	for q in [598, 208] {
		assert!(!after.contains(&q), "{q} never shows as Requires: {out}");
	}
	let hidden = ids(&out["hidden"]);
	let feeders = lines(&out["feeders"]).join("\n");
	if hidden.contains(&598) {
		assert!(!feeders.contains("accept:596"), "no feeder for 598 when 598 is left out: {out}");
	}
}

#[test]
fn t_1353_the_alliance_wetlands_for_a_0_3_4_character_through_duskwood() {
	let out = shipped("Alliance", "Dwarf", "WARRIOR", 27, WETLANDS_DONE, WETLANDS_LOG, "forever/alliance/06-wetlands");
	println!("{}", serde_json::to_string_pretty(&out).unwrap());
	assert!(ids(&out["after"]["requires"]).len() < ids(&out["before"]["requires"]).len());
	assert_eq!(out["outside"], 0);
	assert_eq!(out["after"]["empty"], 0);
}

// A quest held for the player's answer (it left the log after the route had passed its accept, #1365) is
// stored with the step the route was on. The plan rebuilding the guide's steps moves that number along with
// the saved ticks: steps put in before it shift it, and the held accept stays held, its giver the arrow's.
const LOST_SAVED: &str = r#"PolestarCharDB = { schema = 1, tabs = { "test/07" }, activeTab = 1, lostQuests = { ["test/07"] = { [25] = 3 } } }"#;

fn run_lost(saved: Option<&str>, before: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}w.onQuest(6442, {{ 0 }})\n{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: saved.map(|s| ("Polestar".to_string(), s.to_string())).into_iter().collect(),
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
FUR = {{ {NEAR} }}
{GUIDES}
E = Polestar.Engine
function flush() stub.advance(0.25) end
function lost()
	local q = E.LostQuestion()
	local wp = E.GetWaypoint()
	local held = PolestarCharDB.lostQuests and PolestarCharDB.lostQuests["test/07"]
	return {{ q = q or false, upTo = held and held[25] or false, arrow = wp and {{ x = wp.x, y = wp.y }} or false,
		step = held and held[25] and E.GetStepView(held[25]).title or false }}
end
stub.login(); flush()
{script}"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn a_lost_quest_held_before_the_plan_keeps_its_step_and_the_arrow_on_its_giver() {
	// Saved last session against the guide as written (Senani Thunderheart, step 3); the plan puts the
	// furbolg chain first and the hunt after Splintertree Post, so Senani is step 7 now.
	let out = run_lost(
		Some(LOST_SAVED),
		"",
		r#"stub.fire("QUEST_LOG_UPDATE"); flush()
emit(lost())"#,
	);
	assert_eq!(out["q"], 25);
	assert_eq!(out["upTo"], 7);
	assert_eq!(out["step"], "Senani Thunderheart");
	assert_eq!(out["arrow"], json!({ "x": 73, "y": 61 }), "the arrow leads to Stonetalon Standstill's giver");
}

#[test]
fn a_lost_quest_held_while_a_guide_is_open_follows_the_steps_when_it_is_planned_again() {
	// Every feeder done but the hunt's, which the plan puts in; Stonetalon Standstill taken, then abandoned
	// with the route at Senani: held there. Opened again with the hunt done, the hunt's steps go: the held
	// step moves back with Senani.
	let out = run_lost(
		None,
		"w.complete({ 216 })\nw.onQuest(25, { 0 })\n",
		r#"Polestar.Set("behavior.autoAccept", false)
stub.fire("QUEST_LOG_UPDATE"); flush()
E.SetGuide("test/07"); flush()
local senani
for i = 1, E.GetStepCount() do if E.GetStepView(i).title == "Senani Thunderheart" then senani = i end end
stub.world.turnIn(6382); stub.world.complete({ 6383 }); stub.fire("QUEST_LOG_UPDATE"); flush()
local live = E.GetLiveStep()
stub.world.abandon(25); flush()
local first = lost()
E.SetGuide("test/04"); flush(); E.SetGuide("test/07"); flush()
emit({ senani = senani, live = live, first = first, again = lost(), steps = E.GetStepCount() })"#,
	);
	assert_eq!(out["live"], out["senani"], "the route is at Senani when Stonetalon Standstill leaves the log");
	assert_eq!(out["first"]["upTo"], out["senani"]);
	assert_eq!(out["steps"], 5, "the hunt's steps went");
	assert_eq!(out["again"]["upTo"], 3);
	assert_eq!(out["again"]["step"], "Senani Thunderheart");
	assert_eq!(out["again"]["q"], 25);
	assert_eq!(out["again"]["arrow"], json!({ "x": 73, "y": 61 }));
}

// #1442: a prerequisite whose every step in the guide is for other races (Washed Ashore in Darkshore, `only`
// the races that did not play the Night Elf's own Darkshore guide) is not "coming" for a character who can
// take it: the follow-up (Beached Sea Turtle) waits on it. Another race's own version of a chain (the quest
// data closes it to the character) still leaves the follow-up to its giver.
const DARKSHORE: &str = r#"
local D = 1439
local OTHERS = { races = { "Human", "Dwarf", "Gnome" } }
Polestar.RegisterGuide({ id = "test/ds", pack = "test", title = "Darkshore", faction = "Alliance", minLevel = 15, maxLevel = 19, steps = {
	{ title = "Auberdine", goals = { { t = "accept", quest = 4681, title = "Washed Ashore", only = OTHERS, map = D, x = 37, y = 44 } } },
	{ title = "The skeletal turtle", goals = { { t = "turnin", quest = 4681, title = "Washed Ashore", only = OTHERS, map = D, x = 36, y = 70 } } },
	{ title = "Cliffspring Falls", goals = {
		{ t = "accept", quest = 4727, title = "Beached Sea Turtle", pre = { 4681 }, preTitles = { [4681] = "Washed Ashore" }, map = D, x = 53, y = 18 },
		{ t = "accept", quest = 999, title = "Fine Crab Chunks", map = D, x = 53, y = 18 },
	} },
} })
"#;

// An earlier guide that gives Washed Ashore to the Night Elf, far from Darkshore's steps.
const NE_DARKSHORE: &str = r#"
Polestar.RegisterGuide({ id = "test/nds", pack = "test", title = "Darkshore (Night Elf)", faction = "Alliance", minLevel = 12, maxLevel = 14, next = "test/ds", steps = {
	{ title = "Far away", goals = { { t = "accept", quest = 4681, title = "Washed Ashore", map = 1429, x = 50, y = 50 } } },
	{ title = "Far away", goals = { { t = "turnin", quest = 4681, title = "Washed Ashore", map = 1429, x = 50, y = 50 } } },
} })
"#;

fn darkshore(race: &str, races: &str, guides: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!(
			r#"local w = stub.world
w.addMap(1439, {{ name = "Darkshore", c = 1, left = 1000, right = -1000, top = 1000, bottom = -3000 }})
w.addMap(1429, {{ name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 }})
w.moveTo(1439, 53, 18)
w.race, w.raceName, w.faction, w.class, w.className, w.level = "{race}", "{race}", "Alliance", "HUNTER", "Hunter", 17"#
		),
		addons: vec![Addon::name("Polestar")],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
{DARKSHORE}
{guides}
E = Polestar.Engine
-- The Codex's records: Washed Ashore's races ({races}: nil = everyone).
Polestar.Codex.Quest = function(id) return {{ id = id, title = "Quest " .. id, faction = "A", races = {races} }} end
stub.login(); stub.advance(0.25)
Polestar.Set("behavior.autoAccept", false)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.25)
E.SetGuide("test/ds"); stub.advance(0.25)
local out, g = {{}}, E.GetGuide()
for i = 1, E.GetStepCount() do
	local v = E.GetStepView(i)
	for k, goal in ipairs(g.steps[i].goals) do
		if goal.quest == 4727 or goal.quest == 999 then out[#out + 1] = goal.quest .. ":" .. v.goals[k].status .. ":" .. tostring(v.goals[k].unavailableText) end
	end
end
local hidden = {{}}
for q in pairs(g.hidden or {{}}) do hidden[#hidden + 1] = q end
emit({{ goals = out, hidden = hidden }})"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn t_1442_a_prerequisite_the_guide_has_only_for_other_races_is_missing_for_a_character_who_can_take_it() {
	let ne = darkshore("NightElf", "nil", "");
	assert_eq!(ne["goals"], json!(["4727:skipped:Requires “Washed Ashore” first", "999:active:nil"]), "{ne}");
	// A Human has Washed Ashore in the guide: Beached Sea Turtle waits on the route, not passed.
	let human = darkshore("Human", "nil", "");
	assert_eq!(human["goals"][0], "4727:pending:nil", "{human}");
	// Washed Ashore closed to Night Elves by the quest data (another race's version): left to the giver.
	let other = darkshore("NightElf", "69", "");
	assert_eq!(other["goals"][0], "4727:active:nil", "{other}");
	// The Night Elf's own earlier guide gives it, far away: the catch-up leaves Beached Sea Turtle out.
	let planned = darkshore("NightElf", "nil", NE_DARKSHORE);
	assert_eq!(planned["goals"], json!(["999:active:nil"]), "{planned}");
	assert_eq!(planned["hidden"], json!([4727]));
}

// A prerequisite in the log counts as coming only when the route takes the player to hand it in: a step for the
// character at an NPC or object the Codex says takes it in. A Night Elf holding Washed Ashore (4681), whose
// Darkshore steps of it are for the other races, is told to hand it in to Gwennyth Bly'Leggonde first, not shown
// Beached Sea Turtle (4727) as ready. `gwennyth`: Lua goals for a step at Gwennyth (npc 10219) put before
// Cliffspring Falls, or ""; `pre`: Beached Sea Turtle's `pre` list (any one of them opens it).
fn held_darkshore(gwennyth: &str, codex_end: &str, guides: &str, pre: &str) -> Value {
	held_darkshore_with(gwennyth, codex_end, guides, pre, "{}")
}

// held_darkshore with Washed Ashore's objectives in the log (`held`: a stub objectives list, "{}" for none).
fn held_darkshore_with(gwennyth: &str, codex_end: &str, guides: &str, pre: &str, held: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: r#"local w = stub.world
w.addMap(1439, { name = "Darkshore", c = 1, left = 1000, right = -1000, top = 1000, bottom = -3000 })
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1439, 53, 18)
w.race, w.raceName, w.faction, w.class, w.className, w.level = "NightElf", "NightElf", "Alliance", "HUNTER", "Hunter", 17
w.complete({ 3524 })
w.onQuest(4681, {held}, "Washed Ashore")"#
			.replace("{held}", held),
		addons: vec![Addon::name("Polestar")],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
local D = 1439
local OTHERS = {{ races = {{ "Human", "Dwarf", "Gnome" }} }}
local steps = {{
	{{ title = "Auberdine", goals = {{ {{ t = "accept", quest = 4681, title = "Washed Ashore", only = OTHERS, npc = 10219, map = D, x = 37, y = 44 }} }} }},
	{{ title = "The skeletal turtle", goals = {{ {{ t = "collect", item = 12289, itemName = "Sea Turtle Remains", quest = 4681, oi = 1, only = OTHERS, map = D, x = 36, y = 70 }} }} }},
	{{ title = "Auberdine", goals = {{ {{ t = "turnin", quest = 4681, title = "Washed Ashore", only = OTHERS, npc = 10219, map = D, x = 37, y = 44 }} }} }},
}}
local extra = {{ {gwennyth} }}
if #extra > 0 then steps[#steps + 1] = {{ title = "Gwennyth Bly'Leggonde", goals = extra }} end
steps[#steps + 1] = {{ title = "Cliffspring Falls", goals = {{
	{{ t = "accept", quest = 4727, title = "Beached Sea Turtle", pre = {pre}, preTitles = {{ [4681] = "Washed Ashore" }}, object = 176196, map = D, x = 53, y = 18 }},
	{{ t = "accept", quest = 999, title = "Fine Crab Chunks", map = D, x = 53, y = 18 }},
}} }}
Polestar.RegisterGuide({{ id = "test/ds", pack = "test", title = "Darkshore", faction = "Alliance", minLevel = 15, maxLevel = 19, steps = steps }})
{guides}
E = Polestar.Engine
-- The Codex: every quest open to the character; Washed Ashore taken in by {codex_end}.
Polestar.Codex.Quest = function(id) return {{ id = id, title = "Quest " .. id, faction = "A", ["end"] = id == 4681 and {codex_end} or nil }} end
Polestar.Codex.Npc = function(id) return id == 10219 and {{ id = id, name = "Gwennyth Bly'Leggonde" }} or nil end
stub.login(); stub.advance(0.25)
Polestar.Set("behavior.autoAccept", false)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.25)
E.SetGuide("test/ds"); stub.advance(0.25)
local out, g = {{}}, E.GetGuide()
for i = 1, E.GetStepCount() do
	local v = E.GetStepView(i)
	for k, goal in ipairs(g.steps[i].goals) do
		if goal.quest == 4727 then out[#out + 1] = goal.quest .. ":" .. v.goals[k].status .. ":" .. tostring(v.goals[k].unavailableText) end
	end
end
local hidden = {{}}
for q in pairs(g.hidden or {{}}) do hidden[#hidden + 1] = q end
emit({{ goals = out, hidden = hidden, steps = E.GetStepCount() }})"#
		),
		..Default::default()
	})
	.remove(0)
}

const AT_GWENNYTH: &str = "{ npc = { 10219 } }";
const WASHED_ASHORE: &str = "{ 4681 }";

// An earlier guide that gives Washed Ashore and another quest Beached Sea Turtle could follow on from, both far
// away.
const NE_DARKSHORE_EITHER: &str = r#"
Polestar.RegisterGuide({ id = "test/nds", pack = "test", title = "Darkshore (Night Elf)", faction = "Alliance", minLevel = 12, maxLevel = 14, next = "test/ds", steps = {
	{ title = "Far away", goals = { { t = "accept", quest = 996, title = "Another Way In", map = 1429, x = 50, y = 50 },
		{ t = "accept", quest = 4681, title = "Washed Ashore", map = 1429, x = 50, y = 50 } } },
	{ title = "Far away", goals = { { t = "turnin", quest = 996, title = "Another Way In", map = 1429, x = 50, y = 50 },
		{ t = "turnin", quest = 4681, title = "Washed Ashore", map = 1429, x = 50, y = 50 } } },
} })
"#;

#[test]
fn a_held_prerequisite_the_route_never_hands_in_says_hand_it_in_first_with_its_ender() {
	let out = held_darkshore("", AT_GWENNYTH, "", WASHED_ASHORE);
	assert_eq!(out["goals"], json!(["4727:skipped:Hand in “Washed Ashore” to Gwennyth Bly'Leggonde first"]), "{out}");
}

#[test]
fn a_held_prerequisite_whose_ender_a_step_stands_at_keeps_its_follow_up_open() {
	// A step for every race at Gwennyth (another of her quests): the player hands Washed Ashore in there.
	let out = held_darkshore(r#"{ t = "accept", quest = 998, title = "A Letter", npc = 10219, map = D, x = 37, y = 44 }"#, AT_GWENNYTH, "", WASHED_ASHORE);
	assert_eq!(out["goals"], json!(["4727:pending:nil"]), "{out}");
	// The Codex cannot say who takes it in: the giver's window has the last word, as before (#1372).
	let unknown = held_darkshore("", "nil", "", WASHED_ASHORE);
	assert_eq!(unknown["goals"], json!(["4727:active:nil"]), "{unknown}");
}

#[test]
fn t_1998_a_held_prerequisite_not_finished_yet_says_hand_it_in_first_though_a_step_stands_at_its_ender() {
	// Young Crocolisk Skins (484) taken on an earlier guide and left unfinished: James Halloran stands on the
	// route, but takes it in only once its objective is done, so Apprentice's Duties is not his to offer yet.
	let at = r#"{ t = "accept", quest = 998, title = "A Letter", npc = 10219, map = D, x = 37, y = 44 }"#;
	let out = held_darkshore_with(at, AT_GWENNYTH, "", WASHED_ASHORE, "{ { required = 1, fulfilled = 0 } }");
	assert_eq!(out["goals"], json!(["4727:skipped:Hand in “Washed Ashore” to Gwennyth Bly'Leggonde first"]), "{out}");
	// Its objective done: handed in on the way, the follow-up stays open.
	let done = held_darkshore_with(at, AT_GWENNYTH, "", WASHED_ASHORE, "{ { required = 1, fulfilled = 1 } }");
	assert_eq!(done["goals"], json!(["4727:pending:nil"]), "{done}");
}

fn nothing_hidden(out: &Value) -> bool {
	out["hidden"].as_array().is_none_or(|a| a.is_empty()) && out["hidden"].as_object().is_none_or(|o| o.is_empty())
}

#[test]
fn a_held_prerequisite_handed_in_far_away_keeps_its_follow_up_in_the_guide() {
	// The Night Elf's own earlier guide hands Washed Ashore in, far away: no feeder goes in, and Beached Sea
	// Turtle is not left out with "Requires" either: it says where to hand the held quest in.
	let out = held_darkshore("", AT_GWENNYTH, NE_DARKSHORE, WASHED_ASHORE);
	assert!(nothing_hidden(&out), "{out}");
	assert_eq!(out["goals"], json!(["4727:skipped:Hand in “Washed Ashore” to Gwennyth Bly'Leggonde first"]), "{out}");
	// Either of two quests opens it, the held one listed second: the plan follows the held one, as the line does,
	// not the first one's far-away chain, which would leave Beached Sea Turtle out.
	let either = held_darkshore("", AT_GWENNYTH, NE_DARKSHORE_EITHER, "{ 996, 4681 }");
	assert!(nothing_hidden(&either), "{either}");
	assert_eq!(either["goals"], json!(["4727:skipped:Hand in “Washed Ashore” to Gwennyth Bly'Leggonde first"]), "{either}");
}

// #1442 on the shipped Darkshore (03-darkshore, 15-19) for a Night Elf Hunter at 17. The guide's Washed Ashore,
// How Big a Threat? and Plagued Lands steps are for the other races (a Night Elf does them in its own
// Darkshore guide); the Codex is stubbed to say every quest is the character's (they are open to every
// Alliance race). NE_TELDRASSIL: Teldrassil's hand-ins; NE_DARKSHORE: also the Night Elf's own Darkshore.
const NE_TELDRASSIL: &str = "456, 457, 458, 459, 475, 476, 483, 486, 487, 488, 489, 490, 916, 917, 918, 919, 920, 921, 922, 923, 928, 929, 930, 931, 932, 933, 935, 937, 938, 940, 997, 2159, 2399, 2438, 2459, 2518, 2519, 2520, 2541, 2561, 3519, 3521, 3522, 3524, 4161, 4495, 6341, 6342, 6343, 6344, 7383, 87288, 96606, 96630, 96634, 97236, 97977, 97979, 98046, 98065, 98067, 98391, 98392, 98398, 99046, 99047, 99050, 99053, 99073";
const NE_TELDRASSIL_LOG: &str = "952, 98025, 954, 958, 1141";
const NE_DARKSHORE_DONE: &str = "40, 456, 457, 458, 459, 475, 476, 483, 486, 487, 488, 489, 490, 916, 917, 918, 919, 920, 921, 922, 923, 928, 929, 930, 931, 932, 933, 935, 937, 938, 940, 953, 954, 955, 956, 957, 958, 984, 985, 997, 1141, 2118, 2159, 2399, 2438, 2459, 2518, 2519, 2520, 2541, 2561, 3519, 3521, 3522, 3524, 4161, 4495, 4681, 4722, 4723, 4728, 4811, 4812, 4813, 6341, 6342, 6343, 6344, 7383, 87288, 96606, 96630, 96634, 97220, 97222, 97236, 97977, 97979, 98025, 98046, 98065, 98067, 98391, 98392, 98398, 99046, 99047, 99050, 99053, 99073";
const NE_DARKSHORE_LOG: &str = "952, 983, 399, 35";
const ALL_MINE: &str = "Polestar.Codex = { Quest = function(id) return { id = id } end }\nPolestar.Lookup = { QuestBlock = function() return nil end }";

#[test]
fn t_1442_darkshore_s_follow_ups_for_a_night_elf_who_skipped_its_own_darkshore_are_never_shown_as_ready() {
	// Washed Ashore, How Big a Threat? and Plagued Lands neither done nor in the log.
	let out = shipped_with("Alliance", "NightElf", "HUNTER", 17, NE_TELDRASSIL, NE_TELDRASSIL_LOG, "forever/alliance/03-darkshore", ALL_MINE);
	// Before the plan: Cleansing of the Infected, Thundris Windweaver and what follows wait on Plagued Lands and
	// How Big a Threat? ("Requires … first", no longer "Accept"), whose steps in this guide are for the other
	// races. (Washed Ashore is in the guide for every race since #1442's guide fix, so Beached Sea Turtle
	// waits on nothing.) After: the Night Elf's own Darkshore steps for them go in, all in Darkshore, and
	// nothing waits.
	let before = ids(&out["before"]["requires"]);
	for q in [2138, 4761] {
		assert!(before.contains(&q), "{q} waits on its prerequisite: {before:?}");
	}
	assert!(ids(&out["after"]["requires"]).is_empty(), "{out}");
	let feeders = lines(&out["feeders"]);
	assert!(!feeders.is_empty() && feeders.iter().all(|f| f.contains("[forever/alliance/nightelf/")), "{feeders:?}");
	assert!(feeders.iter().any(|f| f.contains("2118")) && feeders.iter().any(|f| f.contains("984")), "{feeders:?}");

	// A Night Elf who played its own Darkshore: the guide as written, nothing waiting.
	let route = shipped_with("Alliance", "NightElf", "HUNTER", 17, NE_DARKSHORE_DONE, NE_DARKSHORE_LOG, "forever/alliance/03-darkshore", ALL_MINE);
	assert!(lines(&route["feeders"]).is_empty() && ids(&route["hidden"]).is_empty(), "{route}");
}

// #2350 (0.4.0 upgrade sweep, Horde Stranglethorn 40-50 standing at its Grom'gol feeder step): a pack update
// passed every feeder step behind the player's new place as one it added, and counted none as the player's
// place, so the feeder step the player stood at, which the save's guide had planned in too, passed with its
// quests. A feeder step the save had is the guide's own: it stays and holds the player there.
const SAVE: &str = r#"
E.SetGuide("test/07"); flush(); stub.advance(11)
emit({ live = E.GetLiveStep(), title = E.GetStepView(E.GetLiveStep()).title })
stub.fire("PLAYER_LOGOUT")
local function ser(v)
	if type(v) == "string" then return string.format("%q", v) end
	if type(v) ~= "table" then return tostring(v) end
	local parts = {}
	for k, x in pairs(v) do
		if type(x) ~= "function" then parts[#parts + 1] = "[" .. ser(k) .. "]=" .. ser(x) end
	end
	return "{" .. table.concat(parts, ",") .. "}"
end
emit({ save = "PolestarCharDB = " .. ser(PolestarCharDB) })
"#;

#[test]
fn a_feeder_step_the_save_s_guide_had_stays_where_the_player_is_after_a_pack_update() {
	// 6442 and 25 done, 6382 carried: the player is at the Night Run feeder step (Senani's accepts need 6383).
	let before = "w.complete({ 6442, 25 })\n";
	let first = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: format!("{TEST_PACK}\n{TEST_SOURCE}\nFUR = {{ {FAR} }}\n{GUIDES}\n{HELPERS}\n{SAVE}"),
		..Default::default()
	});
	assert_eq!(first[0], json!({ "live": 3, "title": "Night Run" }), "{}", first[0]);
	let save = first[1]["save"].as_str().expect("the save").to_string();
	// The next pack: the same guides, a step added at the end of test/07 (an update of that guide).
	let pack = TEST_PACK.replace(r#"version = "1""#, r#"version = "2""#);
	let guides = GUIDES.replace(
		r#"{ title = "Night Run", goals = { hand(23"#,
		r#"{ title = "New ahead", goals = { acc(26, "Something New", nil, 60, 60) } },
	{ title = "Night Run", goals = { hand(23"#,
	);
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".to_string(), save)],
		script: format!("{pack}\n{TEST_SOURCE}\nFUR = {{ {FAR} }}\n{guides}\n{HELPERS}\nstub.advance(11)\nemit({{ live = E.GetLiveStep(), status = E.GetStepView(3).status, shape = shape() }})"),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["live"], 3, "still at Night Run: {out}");
	assert_eq!(out["status"], "current", "{out}");
}

// #2494 (Fyurie, Night Elf Warrior 50, 0.3.7.2, Azshara, Western Plaguelands & Burning Steppes): opened fresh, the
// guide began with a feeder step from Searing Gorge that only said "Accept The Horn of the Beast" from Margol's Horn,
// with no arrow: the accept of a quest an item starts came in without the item's own collect, so it cost nothing and
// went in as "local" though the horn is in another zone. The item's collect goes with its accept: a horn in the
// guide's zones goes in, with the walk and the work it costs; one elsewhere leaves the follow-up out.
const HORN_GUIDES: &str = r#"
local A = 1440
local function acc(q, title, pre, x, y) return { t = "accept", quest = q, title = title, pre = pre, map = A, x = x, y = y, qlvl = 24 } end
Polestar.RegisterGuide({ id = "test/sg", pack = "test", title = "Searing Gorge", faction = "Horde", minLevel = 20, maxLevel = 24, next = "test/bs", steps = {
	{ title = "Thorium Point", goals = { acc(500, "Something Else", nil, 50, 50) } },
	{ title = "Margol's Horn", goals = {
		{ t = "collect", item = 10000, itemName = "Margol's Horn", count = 1, map = HORN[1], x = HORN[2], y = HORN[3] },
		{ t = "accept", quest = 3181, title = "The Horn of the Beast", item = 10000, qlvl = 24 },
	} },
} })
Polestar.RegisterGuide({ id = "test/bs", pack = "test", title = "Burning Steppes", faction = "Horde", minLevel = 24, maxLevel = 30, steps = {
	{ title = "Morgan's Vigil", goals = { acc(501, "Another Errand", nil, 50, 50) } },
	{ title = "Pebblebitty", goals = {
		{ t = "turnin", quest = 3181, title = "The Horn of the Beast", map = A, x = 52, y = 52 },
		acc(3182, "Proving Grounds", { 3181 }, 52, 52),
	} },
} })
"#;

fn run_horn(horn: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
HORN = {{ {horn} }}
{HORN_GUIDES}
{HELPERS}
E.SetGuide("test/bs"); flush()
local g = E.GetGuide()
local r = {{ shape = shape(), hidden = {{}} }}
for q in pairs(g.hidden or {{}}) do r.hidden[#r.hidden + 1] = q end
table.sort(r.hidden)
emit(r)"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn t_2494_a_feeder_accept_from_an_item_comes_with_the_item_s_collect() {
	let near = run_horn("1440, 51, 51");
	// The horn's step, with its collect, goes in first (beside the guide's opening stop, as near as any).
	assert_eq!(near["shape"], json!(["Margol's Horn <test/sg 2> collect accept:3181", "Morgan's Vigil accept:501", "Pebblebitty turnin:3181 accept:3182"]), "{near}");
	assert_eq!(near["hidden"].as_array().map_or(0, |a| a.len()), 0, "{near}");
	// The horn in another zone: no feeder, and the follow-up waits for the earlier guide.
	let far = run_horn("1429, 50, 50");
	assert_eq!(far["hidden"], json!([3182]), "{far}");
	assert!(!far["shape"].to_string().contains("<test/sg"), "{far}");
}

#[test]
fn t_3021_duskwood_only_offers_viktori_while_carrying_the_bronze_tube() {
	let offered = |done, log, tubes| {
		let out = shipped_with("Alliance", "Gnome", "PRIEST", 29, done, log, "forever/alliance/07-thousand-needles", &format!("stub.world.items[4371] = {tubes}"));
		lines(&out["applicable"]).into_iter().filter(|s| s == "accept:174" || s == "turnin:174").collect::<Vec<_>>()
	};
	assert_eq!(offered("", "", 1), ["accept:174", "turnin:174"]);
	assert_eq!(offered("", "174", 1), ["turnin:174"]);
	assert!(offered("", "", 0).is_empty(), "do not offer the purchase without its price");
	assert!(offered("", "174", 0).is_empty(), "holding the quest does not pay for it");
	assert!(offered("174", "175", 0).is_empty(), "the player already paid");
}

// #3880 (Fitz on preview5): a level-25 Orc who skipped The Barrens (02) opened The Barrens & Stonetalon Mountains
// (04); its report read "Isha Awak [hidden: needs Mahren Skyseer from The Barrens & Stonetalon Mountains]" and
// "Betrayal from Within [hidden: needs Betrayal from Within from ...]": both named a quest this same guide accepts.
// The hides are right (Mahren Skyseer 874 needs 02's Cry of the Thunderhawk 913; Betrayal from Within 879 needs
// 02's Blood Shards of Agamaggan 5052), but a left-out accept names the first quest down its chain that this guide
// does not take and the guide that gives it, never one of this guide's own, whether the plan reached it fresh or
// through accepts an update passed (CharState().gone, read as this guide's own feeder steps).
fn hidden_3880(gone: bool) -> Value {
	let dir = forge_addontest::run::addons_dir();
	let mark = if gone {
		r#"
local function h(s) local x = 5381 for i = 1, #s do x = (x * 33 + s:byte(i)) % 4294967296 end return x end
local G, passed = Polestar.Guides.Get("forever/horde/04-the-barrens"), {}
for _, step in ipairs(G.steps) do
	local ids, hit = {}, {}
	for i, goal in ipairs(step.goals) do
		ids[i] = goal.t .. ":" .. tostring(goal.quest or goal.npc or goal.item or goal.spell or goal.object or goal.faction or goal.achievement or goal.level or goal.location or goal.map or "")
		if goal.t == "accept" and (goal.quest == 874 or goal.quest == 879) then hit[ids[i]] = true end
	end
	if next(hit) then passed[h(table.concat(ids, ","))] = hit end
end
Polestar.CharState().gone = { ["forever/horde/04-the-barrens"] = passed }"#
	} else {
		""
	};
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: r#"local w = stub.world
w.race, w.faction, w.class, w.className, w.level = "Orc", "Horde", "WARRIOR", "WARRIOR", 25"#
			.into(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"]), Addon::dir("Polestar_Guides", dir.join("Polestar_Guides")), Addon::dir("Polestar_Guides_Horde", dir.join("Polestar_Guides_Horde"))],
		script: format!(
			r#"
E = Polestar.Engine
for id, b in pairs(Polestar.MapFrames.era) do stub.world.addMap(id, b) end
stub.login(); stub.advance(0.25)
{mark}
E.SetGuide("forever/horde/04-the-barrens"); stub.advance(0.25)
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.25)
local g, own, out = E.GetGuide(), {{}}, {{ own = {{}} }}
for _, step in ipairs(Polestar.Guides.Get("forever/horde/04-the-barrens").steps) do
	for _, goal in ipairs(step.goals) do if goal.t == "accept" and goal.quest then own[goal.quest] = true end end
end
for q, h in pairs(g.hidden or {{}}) do
	if own[h.need] then out.own[#out.own + 1] = q .. " needs " .. h.need end
	if q == 873 or q == 906 then out[tostring(q)] = {{ need = h.need, title = h.needTitle or false, from = h.from or false }} end
end
emit(out)"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn a_left_out_accept_names_the_earlier_guide_s_quest_it_lacks_never_one_of_its_own_guide_3880() {
	let fresh = hidden_3880(false);
	let passed = hidden_3880(true);
	for (gone, out) in [(false, &fresh), (true, &passed)] {
		assert_eq!(out["own"], json!({}), "gone={gone}: no hidden line names a quest this guide accepts: {out}");
		for q in ["873", "906"] {
			assert_eq!(out[q]["from"], "The Barrens", "gone={gone} {q}: the quest it lacks comes from The Barrens: {out}");
			assert!(out[q]["title"].is_string(), "gone={gone} {q}: {out}");
		}
	}
	assert_eq!(fresh["873"], json!({ "need": 913, "title": "Cry of the Thunderhawk", "from": "The Barrens" }), "{fresh}");
	assert_eq!(fresh["906"], json!({ "need": 5052, "title": "Blood Shards of Agamaggan", "from": "The Barrens" }), "{fresh}");
	assert_eq!((&fresh["873"], &fresh["906"]), (&passed["873"], &passed["906"]), "the same line whether an update passed 874 and 879 or not");
}

// #3925 (Fitz, 24 Nov): an optional class chain (items only, not on the worth-it list: Core/ClassQuestList.lua) is
// never required. Senani's two accepts, here a class chain listed optional, bring no feeder: the hunt stays out and
// the two accepts are left out with their hand-ins. A player who holds one of them has the chain under way: it stays.
#[test]
fn an_optional_class_chain_brings_no_feeder_and_is_left_out_unless_under_way_3925() {
	const OPTIONAL: &str = r#"
Polestar.ClassQuestList = { OptionalGuide = function() return false end, OptionalQuest = function(q) return q == 23 or q == 24 end }
Polestar.ClassRewards = { rewards = {}, quests = { [23] = { 1024, 23, 0 }, [24] = { 1024, 23, 0 } } }
"#;
	let fresh = run("", NEAR, &format!("{OPTIONAL}{OPEN}\nemit(r)"));
	assert_eq!(
		fresh["shape"],
		json!([
			"Zoram'gar Outpost <test/05 3> accept:216",
			"Thistlefur Village <test/05 4> kill:216",
			"Zoram'gar Outpost <test/05 5> turnin:216",
			"Zoram'gar Outpost accept:6442 accept:99",
			"Splintertree Post accept:25",
			"Karang Amakkar goto accept:6621",
			"Night Run turnin:25",
		]),
		"{fresh}"
	);
	assert_eq!(fresh["hidden"], json!([23, 24]), "{fresh}");
	let held = run("w.onQuest(23, {})", NEAR, &format!("{OPTIONAL}{OPEN}\nemit(r)"));
	assert!(held["shape"].as_array().unwrap().iter().any(|s| s.as_str().unwrap().contains("turnin:23")), "the chain under way keeps its hand-in: {held}");
	assert!(!held["hidden"].as_array().unwrap().iter().any(|q| q == 23), "{held}");
}

// #4703 (Lenny): Scarlet Diversions came into the Azshara guide as a feeder from the Felwood guide with its tent and
// its hand-in, but not the Flame in a Bottle from the Box of Incendiaries: that collect names no quest, so the plan
// never took it, and the player stood at the tents with nothing to torch them. An untied collect of an item a quest's
// goal of the same guide uses goes with that quest, from the step whose `when` holds: the giver's, beside the
// accept, for a character without it; the crate's own step for one who holds it; none for one who already carries
// the item (its step would be hidden, but its cost would count against the chain).
#[test]
fn t_4703_a_feeder_quest_brings_the_untied_collect_of_the_item_it_uses() {
	for (setup, want) in [
		("w.onQuest(920, {})\n", json!(["Box <test/earlier 2> collect", "Tents <test/earlier 3> use:920 complete:920", "Bulwark <test/earlier 4> turnin:920", "Later accept:930"])),
		("", json!(["Derrington <test/earlier 1> accept:920 collect", "Tents <test/earlier 3> use:920 complete:920", "Bulwark <test/earlier 4> turnin:920", "Later accept:930"])),
		("w.onQuest(920, {})\nw.items[777] = 1\n", json!(["Tents <test/earlier 3> use:920 complete:920", "Bulwark <test/earlier 4> turnin:920", "Later accept:930"])),
	] {
		let out = run(
			setup,
			NEAR,
			r#"
local A = 1440
local function at(t, q, pre)
	return { t = t, quest = q, title = "Diversions", map = A, x = 71, y = 64, pre = pre, qlvl = 26 }
end
local flame = { t = "collect", item = 777, itemName = "Flame", map = A, x = 71, y = 64 }
assert(Polestar.RegisterGuide({ id = "test/earlier", pack = "test", title = "Earlier", faction = "Horde", minLevel = 26, maxLevel = 30, next = "test/later", steps = {
	{ title = "Derrington", when = { { k = "onquest", neg = true, q = { 920 } } }, goals = { at("accept", 920), flame } },
	{ title = "Box", when = { { k = "onquest", q = { 920 } }, { k = "has", neg = true, n = 1, item = 777 } }, goals = { flame } },
	{ title = "Tents", goals = { { t = "use", item = 777, itemName = "Flame", quest = 920, oi = 1, map = A, x = 72, y = 65 }, at("complete", 920) } },
	{ title = "Bulwark", goals = { { t = "turnin", quest = 920, title = "Diversions", npc = 55501, map = A, x = 71, y = 64 } } },
} }))
Polestar.RegisterGuide({ id = "test/later", pack = "test", title = "Later", faction = "Horde", minLevel = 26, maxLevel = 30, steps = {
	{ title = "Later", goals = { at("accept", 930, { 920 }) } },
} })
-- The Codex: the quest is handed in to Derrington, whom the later guide never visits.
Polestar.Codex = Polestar.Codex or {}
Polestar.Codex.Quest = function(id) return { id = id, title = "Quest " .. id, faction = "H", ["end"] = id == 920 and { npc = { 55501 } } or nil } end
E.SetGuide("test/later"); flush()
local out = {}
for i, step in ipairs(E.GetGuide().steps) do
	local q = {}
	for _, goal in ipairs(step.goals) do q[#q + 1] = goal.t .. (goal.quest and (":" .. goal.quest) or "") end
	out[i] = step.title .. (step.feeder and (" <" .. step.feeder .. " " .. step.feederStep .. ">") or "") .. " " .. table.concat(q, " ")
end
emit(out)
"#,
		);
		assert_eq!(out, want, "setup: {setup}");
	}
}
