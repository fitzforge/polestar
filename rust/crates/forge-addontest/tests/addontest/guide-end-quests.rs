//! The quests a finished leveling guide leaves in the log, shown at its end on the guide window's Guide complete
//! page (UI/GuideFrame.lua, GF.EndQuestLines; UI/GuideFramePlayNext.lua): the ones a later guide hands in
//! (Engine.CarriedQuests) as rows under the next-zone card, three at most and "+N more", and the ones no guide of
//! the route uses (RoutePlan.OffRoute) as a line; each opens the Quest room's list of both (UI/QuestRoom.lua,
//! "end": "Carried on", then "Not part of your route"). The guide-end window (UI/GuideEnd.lua) lists none: the
//! page does. Full addon, stub world, a fixture route; and the shipped Stranglethorn Vale (35-36) at its end
//! (#5156).

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

// In the log: 50 (worked in test/a, carried to test/c), 44 (handed in by test/b), 70 (test/a's `when onquest`),
// 60 (taken on a Deadmines step of test/a), 33 (a Mage's goal in test/a; this is a Warrior), and two the route
// never names: 19 (unfinished) and 304 (finished). 51 and 52 were turned in already (51 is carried too).
const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.race, w.raceName, w.faction, w.class, w.className = "Human", "Human", "Alliance", "WARRIOR", "Warrior"
w.level = 11
w.zone, w.subzone = "Elwynn Forest", ""
w.moveTo(1429, 42.5, 36.0)
w.onQuest(50, {}, "Kept Errand")
w.onQuest(44, { 1 }, "Next Guide's")
w.onQuest(19, { 1 }, "Tharil'zun")
w.onQuest(70, { 1 }, "Needed Errand")
w.onQuest(60, { 1 }, "Deadmines Errand")
w.onQuest(304, {}, "A Grim Task")
w.onQuest(33, { 1 }, "Wolves Across the Border")
w.complete({ 51, 52 })
"#;

// test/a (1-10) -> test/b (8-11) -> test/c (11-15).
const GUIDES: &str = r#"
local E1 = 1429
Polestar.RegisterGuide({ id = "test/a", pack = "test", title = "A", faction = "Alliance", minLevel = 1, maxLevel = 10, next = "test/b", steps = {
	{ title = "Errands", goals = {
		{ t = "accept", quest = 50, title = "Kept Errand", npc = 240, npcName = "Someone", map = E1, x = 42, y = 35, carriedTo = "test/c" },
		{ t = "accept", quest = 51, title = "Done Errand", npc = 240, npcName = "Someone", map = E1, x = 42, y = 35, carriedTo = "test/c" } } },
	{ title = "Deadmines", when = { { k = "dungeon", name = "The Deadmines", map = 36 } }, goals = {
		{ t = "accept", quest = 60, title = "Deadmines Errand", npc = 241, npcName = "Other", map = E1, x = 50, y = 50 } } },
	{ title = "Needs", when = { { k = "onquest", q = { 70 } } }, goals = {
		{ t = "turnin", quest = 52, title = "Earlier", npc = 240, npcName = "Someone", map = E1, x = 42, y = 35 } } },
	{ title = "Mage", only = { classes = { "MAGE" } }, goals = {
		{ t = "accept", quest = 33, title = "Wolves Across the Border", npc = 240, npcName = "Someone", map = E1, x = 42, y = 35 } } },
} })
Polestar.RegisterGuide({ id = "test/b", pack = "test", title = "B", faction = "Alliance", minLevel = 8, maxLevel = 11, next = "test/c", steps = {
	{ title = "Next", goals = { { t = "turnin", quest = 44, title = "Next Guide's", npc = 997, npcName = "Other", map = E1, x = 80, y = 80 } } },
} })
Polestar.RegisterGuide({ id = "test/c", pack = "test", title = "C", faction = "Alliance", minLevel = 11, maxLevel = 15, steps = {
	{ title = "Kept", goals = { { t = "turnin", quest = 50, title = "Kept Errand", npc = 998, npcName = "Third", map = E1, x = 10, y = 10 } } },
} })
-- A side trip (#3999): no leveling guide, done already (51 was turned in).
Polestar.RegisterGuide({ id = "test/d", pack = "test", title = "D", category = "Class", faction = "Alliance", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Done", goals = { { t = "turnin", quest = 51, title = "Done Errand", npc = 240, npcName = "Someone", map = E1, x = 42, y = 35 } } },
} })
"#;

const STUBS: &str = r#"
E, UI, w, P = Polestar.Engine, Polestar.UI, stub.world, Polestar.RoutePlan
function flush() stub.advance(0.6) end
function plain(t) return t and (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) or nil end
function ids(list)
	local out = {}
	for i, c in ipairs(list or {}) do out[i] = c.quest end
	table.sort(out)
	return out
end
-- The Quest room's rows as shown: { title, why, Abandon shown }, sorted by title.
function room()
	local F, out = PolestarQuestRoom, {}
	for _, r in ipairs(F.rows) do
		if r:IsShown() then out[#out + 1] = { plain(r.Title:GetText()), plain(r.Why:GetText()), r.Abandon:IsShown() } end
	end
	table.sort(out, function(a, b) return a[1] < b[1] end)
	-- The section heads, top to bottom.
	local heads = {}
	for _, h in ipairs(F.heads or {}) do
		if h:IsShown() then heads[#heads + 1] = { select(5, h:GetPoint(1)), plain(h.Title:GetText()) } end
	end
	table.sort(heads, function(a, b) return a[1] > b[1] end)
	for i, h in ipairs(heads) do heads[i] = h[2] end
	return { title = plain(F.Title:GetText()), heads = heads, rows = out, switch = F.Switch:IsShown(), guideMe = F.GuideMe:IsShown() }
end
-- The page's carried rows shown, sorted: { title, where }.
function carriedRows()
	local c, out = UI.GuideFrame.PlayNext.carried(), {}
	for _, r in ipairs(c.rows) do
		if r:IsShown() then out[#out + 1] = { plain(r.Title:GetText()), plain(r.Where:GetText()) } end
	end
	table.sort(out, function(a, b) return a[1] < b[1] end)
	return out
end
"#;

fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			GUIDES,
			STUBS,
			"stub.login()",
			r#"Polestar.Set("behavior.autoAccept", false); Polestar.Set("ui.shown", true)"#,
			r#"stub.fire("QUEST_LOG_UPDATE"); flush()"#,
			r#"E.SetGuide("test/a"); flush(); flush()"#,
			script,
		]
		.join("\n"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn the_route_lists_carried_quests_and_the_ones_no_guide_of_the_route_uses_the_dungeon_answer_counts() {
	let out = run(r#"
		local r = {}
		r.carried = ids(E.CarriedQuests("test/a"))
		r.off = {}
		for _, c in ipairs(P.OffRoute("test/a")) do r.off[#r.off + 1] = { c.quest, c.title, c.ready } end
		table.sort(r.off, function(a, b) return a[1] < b[1] end)
		-- Dungeons in the route held back (Core/Init.lua's switch off, as it ships): Run them saved changes nothing,
		-- the Deadmines quest stays off the route.
		Polestar.Set("behavior.dungeons", "run")
		r.held = ids(P.OffRoute("test/a"))
		Polestar.Set("behavior.dungeons", "skip")
		-- With the switch on, "Dungeons in my route": Run them makes the Deadmines quest the route's.
		Polestar.dungeonRoute = true
		Polestar.Set("behavior.dungeons", "run")
		r.run = ids(P.OffRoute("test/a"))
		Polestar.Set("behavior.dungeons", "skip")
		-- One dungeon answered Skip while every dungeon runs: its quest is not the route's again.
		Polestar.Set("behavior.dungeons", "run")
		E.ChooseDungeon(36, false)
		r.answered = ids(P.OffRoute("test/a"))
		emit(r)
	"#);
	assert_eq!(out["carried"], json!([44, 50]), "44 is the next guide's to hand in, 50 C's; 51 was turned in: not carried; {out}");
	assert_eq!(
		out["off"],
		json!([[19, "Tharil'zun", false], [33, "Wolves Across the Border", false], [60, "Deadmines Errand", false], [304, "A Grim Task", true]]),
		"44 (test/b), 50 (carried) and 70 (`when onquest`) are the route's; 33 is a Mage's; Deadmines skipped: {out}"
	);
	assert_eq!(out["held"], json!([19, 33, 60, 304]), "held back: the saved answer is no run; {out}");
	assert_eq!(out["run"], json!([19, 33, 304]), "{out}");
	assert_eq!(out["answered"], json!([19, 33, 60, 304]), "{out}");
}

#[test]
fn the_complete_page_shows_the_carried_quests_as_rows_and_the_off_route_line_and_each_opens_the_list() {
	let out = run(r#"
		local GF = UI.GuideFrame
		GF.Layout(); flush()
		local empty, c = GF.parts.empty, GF.PlayNext.carried()
		local r = { shown = empty:IsShown(), title = plain(empty.Title:GetText()), text = plain(empty.Text:GetText()),
			head = c:IsShown() and plain(c.Head:GetText()) or false, rows = carriedRows(), more = c.More:IsShown(),
			stray = empty.Stray:IsShown() and plain(empty.Stray.Label:GetText()) or false }
		-- Laid out under the next-zone card: the rows, then the line.
		local _, _, _, _, ky = GF.PlayNext.card():GetPoint(1)
		local _, _, _, _, cy = c:GetPoint(1)
		local _, _, _, _, sy = empty.Stray:GetPoint(1)
		r.order = ky > cy and cy > sy
		-- The gamepad reaches the rows and the line on the page, and in the list the Abandon buttons only (the
		-- carried rows have none).
		local G = Polestar.Gamepad
		local function has(list, x) for _, y in ipairs(list) do if y == x then return true end end return false end
		local pad = G.Collect(PolestarGuideFrame)
		r.pad = { row = has(pad, c.rows[1]), stray = has(pad, empty.Stray) }
		empty.Stray:Click(); flush()
		r.offroute = room()
		local abandons = 0
		for _, x in ipairs(G.Collect(PolestarQuestRoom)) do if x:GetParent() and x:GetParent().Abandon == x then abandons = abandons + 1 end end
		r.pad.abandons = abandons
		PolestarQuestRoom:Hide()
		c.rows[1]:Click(); flush()
		r.later = room()
		-- Abandoned: the list and the page follow the log.
		PolestarQuestRoom:Hide()
		w.abandon(19); w.abandon(304); w.abandon(33); w.abandon(60); flush()
		GF.Layout(); flush()
		r.after = { rows = #carriedRows(), stray = empty.Stray:IsShown() }
		-- None carried: no heading, no rows on screen (the log's refresh comes a frame later, #4066: the page has
		-- gone back to the steps by then, the section with it).
		w.abandon(44); w.abandon(50); flush()
		GF.Layout(); flush()
		r.none = c:IsVisible()
		emit(r)
	"#);
	assert_eq!(out["shown"], true, "{out}");
	assert_eq!(out["title"], "Guide complete", "{out}");
	assert_eq!(out["text"], "A (1–10) is done.", "{out}");
	assert_eq!(out["head"], "CARRIED ON", "{out}");
	assert_eq!(out["rows"], json!([["Kept Errand", "C (11–15)"], ["Next Guide's", "B (8–11)"]]), "each with where it is finished; {out}");
	assert_eq!(out["more"], false, "two: no more; {out}");
	assert_eq!(out["stray"], "4 quests aren't part of your route", "{out}");
	assert_eq!(out["order"], true, "{out}");
	// #5156: both open one list: the carried quests first (kept: no Abandon), then those off the route.
	assert_eq!(
		out["offroute"],
		json!({ "title": "Quests in your log", "heads": ["Carried on", "Not part of your route"], "switch": false, "guideMe": false, "rows": [
			["A Grim Task", "Finished: no guide of your route hands it in", true],
			["Deadmines Errand", "Not in any guide of your route", true],
			["Kept Errand", "Finished in C (11–15)", false],
			["Next Guide's", "Finished in B (8–11)", false],
			["Tharil'zun", "Not in any guide of your route", true],
			["Wolves Across the Border", "Not in any guide of your route", true],
		] }),
		"{out}"
	);
	assert_eq!(out["later"], out["offroute"], "a carried row opens the same list; {out}");
	assert_eq!(out["pad"], json!({ "row": true, "stray": true, "abandons": 4 }), "{out}");
	assert_eq!(out["after"], json!({ "rows": 2, "stray": false }), "{out}");
	assert_eq!(out["none"], false, "{out}");
}

// Three rows at most: more carried quests are "+N more", opening the list. No "Left out: ..." lines on the page:
// the quests the guide passed over are the step list's.
#[test]
fn more_than_three_carried_quests_show_three_rows_and_more_opens_the_list() {
	let out = run(r#"
		local GF, list = UI.GuideFrame, {}
		for i = 1, 8 do list[i] = { quest = 900 + i, title = "Carried " .. i, guideId = "test/b" } end
		E.CarriedQuests = function() return list end
		GF.Render(); GF.Layout(); flush()
		local c = GF.PlayNext.carried()
		local r = { rows = #carriedRows(), more = c.More:IsShown() and plain(c.More.Label:GetText()) or false,
			leftOut = rawget(GF.parts.empty, "LeftOut") ~= nil }
		c.More:Click(); flush()
		r.room = PolestarQuestRoom:IsShown() and plain(PolestarQuestRoom.Title:GetText()) or false
		emit(r)
	"#);
	assert_eq!(out, json!({ "rows": 3, "more": "+5 more", "leftOut": false, "room": "Quests in your log" }));
}

// #4112: the page's "N quests aren't part of your route" is off with the quest log notices
// (guideWindow.questLogNotices), read as the setting changes; the quests a later guide hands in keep their rows.
#[test]
fn the_page_s_off_route_line_turns_off_with_the_quest_log_notices_and_the_carried_rows_stay() {
	let out = run(r#"
		local GF = UI.GuideFrame
		GF.Layout(); flush()
		local empty = GF.parts.empty
		local function card()
			return { carried = #carriedRows(),
				stray = empty.Stray:IsShown() and plain(empty.Stray.Label:GetText()) or false }
		end
		local r = { on = card() }
		Polestar.Set("guideWindow.questLogNotices", false); flush()
		r.off = card()
		Polestar.Set("guideWindow.questLogNotices", true); flush()
		r.back = card()
		emit(r)
	"#);
	let carried = 2;
	assert_eq!(out["on"], json!({ "carried": carried, "stray": "4 quests aren't part of your route" }), "{out}");
	assert_eq!(out["off"], json!({ "carried": carried, "stray": false }), "{out}");
	assert_eq!(out["back"], out["on"], "{out}");
}

// The guide-end window is the moment and the decision: its heading, where the character stands against the next
// guide, Close and Start. The quests are the page's: no lists, no painting.
#[test]
fn the_guide_end_window_has_no_quest_lists() {
	let out = run(r#"
		UI.GuideEnd.Show({ guideId = "test/a", next = "test/b" })
		flush()
		local F = PolestarGuideEnd
		local function shown(k) local x = rawget(F, k) return x ~= nil and x:IsShown() end
		emit({ shown = F:IsShown(), lists = { shown("Carried"), shown("CarriedHead"), shown("Off"), shown("OffHead"), shown("OffLink"), shown("Art") },
			go = F.Go:IsShown() and F.Go.Label:GetText() or false })
	"#);
	assert_eq!(out, json!({ "shown": true, "lists": [false, false, false, false, false, false], "go": "Start B" }));
}

// #5156: the shipped Stranglethorn Vale (35-36) for a level 36 Human Warrior, every quest it hands in turned in and
// those it takes for later still in the log (Raptor Mastery, Troll Witchery, ...). The page shows the first three
// carried on with where each is finished and "+N more", and a row opens the list with each quest and the later guide that hands it in; the accepts kept for the
// 40-50 Stranglethorn guide count, not only quest work (the compiled `carriedTo`).
#[test]
fn stranglethorn_vale_35_36_at_its_end_says_which_open_quests_carry_on_and_where_5156() {
	const STV: &str = "forever/alliance/30-40/04b-stranglethorn-vale";
	let file = std::fs::read_to_string(forge_addontest::run::root().join("guides/forever/alliance/30-40/04b-stranglethorn-vale.guide")).unwrap();
	let (mut accepted, mut turned) = (Vec::new(), Vec::new());
	for line in file.lines() {
		let mut words = line.split_whitespace();
		let (verb, quest) = (words.next(), words.next().and_then(|w| w.parse::<u32>().ok()));
		match (verb, quest) {
			(Some("accept"), Some(q)) => accepted.push(q),
			(Some("turnin"), Some(q)) => turned.push(q),
			_ => {}
		}
	}
	let kept: Vec<u32> = accepted.iter().copied().filter(|q| !turned.contains(q)).collect();
	assert!(kept.contains(&196) && kept.contains(&205), "the guide still takes Raptor Mastery and Troll Witchery for later: {kept:?}");
	let before = format!(
		"local w = stub.world\nw.race, w.raceName, w.faction, w.class, w.className, w.level = \"Human\", \"Human\", \"Alliance\", \"WARRIOR\", \"Warrior\", 36\nw.complete({{ {} }})\nfor _, q in ipairs({{ {} }}) do w.onQuest(q, {{ 0 }}) end",
		turned.iter().map(u32::to_string).collect::<Vec<_>>().join(", "),
		kept.iter().map(u32::to_string).collect::<Vec<_>>().join(", ")
	);
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before,
		addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Guides"), Addon::name("Polestar_Guides_Alliance")],
		script: format!(
			r#"{STUBS}
for id, b in pairs(Polestar.MapFrames.era) do w.addMap(id, b) end
w.moveTo(1434, 27, 77)
stub.login(); stub.advance(0.25)
Polestar.Set("behavior.autoAccept", false); Polestar.Set("ui.shown", true)
E.SetGuide("{STV}"); stub.advance(0.25)
-- The log names the quests as the guide does.
for _, s in ipairs(E.GetGuide().steps) do
	for _, goal in ipairs(s.goals) do
		if goal.quest and goal.title and w.log[goal.quest] then w.log[goal.quest].title = goal.title end
	end
end
stub.fire("QUEST_LOG_UPDATE"); stub.advance(11)
-- The steps left with no quest (a flight, a hearth, a vendor) passed as the player would.
for _ = 1, 80 do
	if not E.GetLiveStep() then break end
	E.Skip(); stub.advance(1)
end
local GF = UI.GuideFrame
GF.Layout(); flush()
local empty = GF.parts.empty
local r = {{ live = E.GetLiveStep() or false, title = plain(empty.Title:GetText()), rows = carriedRows(),
	more = UI.GuideFrame.PlayNext.carried().More:IsShown() and plain(UI.GuideFrame.PlayNext.carried().More.Label:GetText()) or false }}
local list = {{}}
for _, c in ipairs(E.CarriedQuests("{STV}")) do list[c.quest] = c.guideId end
r.raptor, r.witch = list[196] or false, list[205] or false
UI.GuideFrame.PlayNext.carried().rows[1]:Click(); flush()
r.room = room()
emit(r)"#
		),
		..Default::default()
	})
	.remove(0);
	const STV40: &str = "forever/alliance/40-50/01-stranglethorn-vale";
	assert_eq!(out["live"], false, "{out}");
	assert_eq!(out["title"], "Guide complete", "{out}");
	assert_eq!(out["raptor"], STV40, "{out}");
	assert_eq!(out["witch"], STV40, "{out}");
	let shown = out["rows"].as_array().unwrap();
	assert_eq!(shown.len(), 3, "{out}");
	assert!(shown.iter().all(|r| r[1] == "Stranglethorn Vale (39–41)"), "the later guide by its zone and levels; {out}");
	let room = &out["room"];
	assert_eq!(room["title"], "Quests in your log", "{out}");
	assert_eq!(room["heads"][0], "Carried on", "{out}");
	let rows = room["rows"].as_array().unwrap();
	let row = |title: &str| rows.iter().find(|r| r[0] == title).cloned().unwrap_or(Value::Null);
	// The later guide by its zone and levels: its title of three zones would be cut short in the row.
	let later = "Finished in Stranglethorn Vale (39–41)";
	assert_eq!(row("Raptor Mastery"), json!(["Raptor Mastery", later, false]), "kept: no Abandon; {out}");
	assert_eq!(row("Troll Witchery"), json!(["Troll Witchery", later, false]), "{out}");
	let more: usize = out["more"].as_str().and_then(|m| m.trim_start_matches('+').split_whitespace().next()).and_then(|w| w.parse().ok()).unwrap_or(0);
	assert_eq!(rows.iter().filter(|r| r[2] == false).count(), 3 + more, "three rows and \"+N more\" count the rows of Carried on; {out}");
}

// #3999: the end of a side trip (a dungeon's, a hand-in, a class guide) is no time to clean up the log: no line on
// its end card. And with a side trip active, the log is judged against the leveling route, the leveling tab's or
// the character's leveling guide now, not the side trip's quests alone.
#[test]
fn a_side_trip_s_end_says_nothing_of_the_log_and_is_judged_against_the_leveling_route_3999() {
	let out = run(r#"
		local GF = UI.GuideFrame
		local r = {}
		-- test/a's tab, then the class guide in a tab of its own, active.
		E.OpenTab("test/d", true); flush(); flush()
		GF.Layout(); flush()
		local empty = GF.parts.empty
		r.card = { shown = empty:IsShown(), title = plain(empty.Title:GetText()), carried = GF.PlayNext.carried():IsShown(), stray = empty.Stray:IsShown() }
		r.withTab = ids(P.OffRoute())
		-- The class guide alone: the leveling guide for the character now stands in for the route.
		for i, t in ipairs(E.GetTabs()) do
			if t.guideId == "test/a" then E.CloseTab(i, true) break end
		end
		flush(); flush()
		r.tabs = #E.GetTabs()
		local alone = {}
		for _, q in ipairs(P.OffRoute("test/d") or {}) do alone[q.quest] = true end
		r.alone = { kept = alone[50] or false, next = alone[44] or false, stray = alone[19] or false }
		emit(r)
	"#);
	assert_eq!(out["card"], json!({ "shown": true, "title": "Guide complete", "carried": false, "stray": false }), "{out}");
	assert_eq!(out["withTab"], json!([19, 33, 60, 304]), "test/a's route, as from its own tab; {out}");
	assert_eq!(out["tabs"], 1, "{out}");
	assert_eq!(out["alone"], json!({ "kept": false, "next": false, "stray": true }), "the leveling route's quests stay, the stray one is listed; {out}");
}
