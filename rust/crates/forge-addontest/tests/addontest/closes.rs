//! Missable quests (addon/Polestar/Core/Closes.lua): what taking a quest closes for good, the chat line on the
//! quest window, and Automation leaving such an accept to the player (behavior.warnClosing).

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

fn core() -> Addon {
	Addon::files("Polestar", &["Core/Core.xml"])
}

// 164 is a breadcrumb to 95; 97 also closes it. The Night Elf accept and the second "Sven's Revenge" are
// closed by 95 too, but a Human never loses them: one is not his, the other is the same quest. 95 is in the
// live step with them: automation takes only the live step's quests.
const GUIDE_BODY: &str = r#"Polestar.RegisterGuide({
	id = "test/closes", pack = "test", title = "Closes", minLevel = 1, maxLevel = 30,
	steps = {
		{ goals = {
			{ t = "accept", quest = 164, title = "Deliveries to Sven", closedBy = { 95, 97 }, preTitles = { [95] = "Sven's Revenge", [97] = "Other Way" } },
			{ t = "accept", quest = 5673, title = "Elune's Grace", closedBy = { 95 }, preTitles = { [95] = "Sven's Revenge" }, only = { races = { "NightElf" } } },
			{ t = "accept", quest = 96, title = "Sven's Revenge", closedBy = { 95 }, preTitles = { [95] = "Sven's Revenge" } },
			{ t = "accept", quest = 95, title = "Sven's Revenge" },
		} },
		{ goals = { { t = "level", level = 30 } } },
	},
})
"#;

fn guide() -> String {
	format!("\n{TEST_PACK}\n{TEST_SOURCE}\n{GUIDE_BODY}")
}

const MAP: &str = r#"w = stub.world; w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 }); w.moveTo(1429, 48, 42)"#;

const TAIL: &str = r#"
local accepted = {}
for _, x in ipairs(w.calls) do if x[1] == "AcceptQuest" then accepted[#accepted + 1] = x[2] end end
local said = {}
for _, m in ipairs(stub.messages) do if m:find("for good", 1, true) then said[#said + 1] = m:gsub("^.-|r: ", "") end end
emit({ accepted = accepted, said = said })"#;

fn run(before: &str, addons: Vec<Addon>, script: &str) -> Value {
	emitted(&RunAddon { stubs: vec!["stub_world.lua"], before: format!("{MAP}\n{before}"), addons, script: format!("{}\nstub.login()\n{script}{TAIL}", guide()), ..Default::default() }).remove(0)
}

const OFFER: &str = r#"w.questDetail(311, 95, { title = "Sven's Revenge" })"#;

const WARN: &str = r#"Polestar.Set("behavior.warnClosing", true)
Polestar.Closes.BuildNow()"#;

fn warn_offer() -> String {
	format!("{WARN}\n{OFFER}")
}

#[test]
fn off_by_default_the_guide_quest_is_accepted_and_nothing_is_said() {
	let out = run("", vec![core()], OFFER);
	assert_eq!(out, json!({ "accepted": [95], "said": {} }));
}

#[test]
fn on_offering_a_quest_that_closes_another_for_good_names_it_and_leaves_the_accept_to_the_player() {
	let out = run("", vec![core()], &warn_offer());
	assert_eq!(out, json!({ "accepted": {}, "said": ["Taking “Sven's Revenge” closes “Deliveries to Sven” for good. Decline to keep it, or click Accept to skip it."] }));
}

#[test]
fn nothing_to_lose_once_the_closed_quest_is_done_or_already_closed_by_another_quest() {
	let done = run("w.complete({ 164 })", vec![core()], &warn_offer());
	let closed = run("w.complete({ 97 })", vec![core()], &warn_offer());
	assert_eq!(json!([done, closed]), json!([{ "accepted": [95], "said": {} }, { "accepted": [95], "said": {} }]));
}

#[test]
fn the_warning_stands_without_quest_automation_and_a_quest_the_game_accepts_itself_gets_none() {
	let script = r#"
			Polestar.Set("behavior.warnClosing", true)
			Polestar.Closes.BuildNow()
			Polestar.Set("behavior.autoAccept", false)
			OFFER
			w.close()
			w.questDetail(311, 95, { title = "Sven's Revenge", auto = true })"#
		.replace("OFFER", OFFER);
	let out = run("", vec![core()], &script);
	assert_eq!(out, json!({ "accepted": {}, "said": ["Taking “Sven's Revenge” closes “Deliveries to Sven” for good. Decline to keep it, or click Accept to skip it."] }));
}

#[test]
fn a_night_elf_loses_the_night_elf_quest_too() {
	let out = run(r#"w.race, w.raceName = "NightElf", "Night Elf""#, vec![core()], &warn_offer());
	assert_eq!(out["said"], json!(["Taking “Sven's Revenge” closes “Deliveries to Sven”, “Elune's Grace” for good. Decline to keep them, or click Accept to skip them."]));
}

const SILITHUS: &str = r#"Polestar.RegisterGuide({
	id = "test/silithus-a", pack = "test", title = "Silithus (Alliance)", faction = "Alliance", minLevel = 55, maxLevel = 60,
	steps = { { goals = { { t = "accept", quest = 8275, title = "Taking Back Silithus", closedBy = { 8280 }, preTitles = { [8280] = "Securing the Supply Lines" } } } } },
})
Polestar.RegisterGuide({
	id = "test/silithus-h", pack = "test", title = "Silithus (Horde)", faction = "Horde", minLevel = 55, maxLevel = 60,
	steps = { { goals = { { t = "accept", quest = 8276, title = "Taking Back Silithus", closedBy = { 8280 }, preTitles = { [8280] = "Securing the Supply Lines" } } } } },
})
stub.login()
Polestar.Set("behavior.warnClosing", true)
Polestar.Closes.BuildNow()
w.questDetail(15270, 8280, { title = "Securing the Supply Lines" })
local said = {}
for _, m in ipairs(stub.messages) do if m:find("for good", 1, true) then said[#said + 1] = m:gsub("^.-|r: ", "") end end
local closes = {}
for _, e in ipairs(Polestar.Closes.For(8280) or {}) do closes[#closes + 1] = e.id end
emit({ said = said, closes = closes })"#;

// Securing the Supply Lines (8280) closes Taking Back Silithus for good: the Alliance's 8275 and the Horde's
// 8276, each taken in its own side's guide. A Horde character is told only of the Horde one.
#[test]
fn a_guide_for_the_other_faction_never_counts_a_horde_character_offered_8280_is_told_only_of_8276() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: r#"w = stub.world; w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 }); w.moveTo(1429, 48, 42); w.faction, w.race, w.raceName = "Horde", "Orc", "Orc""#.into(),
		addons: vec![core()],
		script: format!("\n{TEST_PACK}\n{TEST_SOURCE}\n{SILITHUS}"),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(out["closes"], json!([8276]));
	assert_eq!(out["said"], json!(["Taking “Securing the Supply Lines” closes “Taking Back Silithus” for good. Decline to keep it, or click Accept to skip it."]));
}

#[test]
fn the_quest_database_adds_the_quests_no_guide_takes_read_the_way_its_links_point() {
	// 282 lists 287 in its excl and 287 lists nothing back (as in the shipped data); 283 is Horde only; 288 is
	// handed in to 1965, the NPC offering 287: nothing to miss there.
	// Layout: title, level, minLevel, races, classes, faction, start, finish, startItem, pre, excl.
	let script = r#"
			local Q = Polestar.QuestDB
			AddRecords("quests", {
				[282] = { "Senir's Observations", 5, 1, nil, nil, 1, nil, nil, nil, nil, { 287 } },
				[283] = { "Horde Errand", 5, 1, nil, nil, 2, nil, nil, nil, nil, { 287 } },
				[288] = { "Word for the Mountaineer", 5, 1, nil, nil, 1, nil, { 1965 }, nil, nil, { 287 } },
				[287] = { "Frostmane Hold", 8, 5, nil, nil, 1 },
			})
			Q.SetMeta({})
			Polestar.Set("behavior.warnClosing", true)
			Polestar.Closes.BuildNow()
			w.questDetail(1965, 287, { title = "Frostmane Hold" })
			w.close()
			OFFER"#
		.replace("OFFER", OFFER);
	let script = format!("{}{script}", forge_addontest::questdb::ADD_RECORDS_LUA);
	let out = run("", vec![Addon::name("Polestar")], &script);
	assert_eq!(
		out["said"],
		json!([
			"Taking “Frostmane Hold” closes “Senir's Observations” for good. Decline to keep it, or click Accept to skip it.",
			"Taking “Sven's Revenge” closes “Deliveries to Sven” for good. Decline to keep it, or click Accept to skip it."
		])
	);
}

#[test]
fn a_quest_the_game_accepted_itself_is_still_acknowledged_by_automation() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: MAP.into(),
		addons: vec![core()],
		script: guide()
			+ "\nstub.login()"
			+ r#"
			Polestar.Set("behavior.warnClosing", true)
			w.questDetail(311, 95, { title = "Sven's Revenge", auto = true })
			local c = {}
			for _, x in ipairs(w.calls) do c[#c + 1] = x[1] end
			emit(c)"#,
		..Default::default()
	});
	assert_eq!(out[0], json!(["AcknowledgeAutoAcceptQuest"]));
}

// Daily Delivery (469) is a breadcrumb to James Halloran (2094); taking Young Crocolisk Skins (484) closes it for
// good. The compiler puts on 469's accept where it is handed in (endNpcs) and its XP. 9001 closes for good when
// 9002 is taken, and gives no XP.
const DELIVERY: &str = r#"Polestar.RegisterGuide({
	id = "test/delivery", pack = "test", title = "Delivery", minLevel = 1, maxLevel = 30,
	steps = {
		{ goals = {
			{ t = "accept", quest = 469, title = "Daily Delivery", npc = 2093, npcName = "Einar Stonegrip", qlvl = 21, closedBy = { 484 },
				endNpcs = { 2094 }, xp = 830, preTitles = { [484] = "Young Crocolisk Skins" }, map = 1429, x = 52, y = 42 },
			{ t = "accept", quest = 484, title = "Young Crocolisk Skins", npc = 2094 },
			{ t = "accept", quest = 9001, title = "Errand", closedBy = { 9002 }, xp = 0, preTitles = { [9002] = "Other Errand" } },
			{ t = "accept", quest = 9002, title = "Other Errand" },
		} },
		{ goals = { { t = "level", level = 30 } } },
	},
})
"#;

fn delivery(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{MAP}\nw.level = 20"),
		addons: vec![core()],
		script: format!("\n{TEST_PACK}\n{TEST_SOURCE}\n{DELIVERY}\nstub.login()\n{WARN}\n{script}{TAIL}"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn the_line_names_the_closed_quest_s_giver_how_far_away_it_is_and_its_xp_and_says_what_to_do() {
	// Offered somewhere other than at James Halloran: the giver stands 4% of a 3,000-yard map east of the player.
	let out = delivery(r#"w.questDetail(1000, 484, { title = "Young Crocolisk Skins" })"#);
	assert_eq!(
		out,
		json!({ "accepted": {}, "said": ["Taking “Young Crocolisk Skins” closes “Daily Delivery” (from Einar Stonegrip, 120 yd away, 830 XP) for good. Decline to keep it, or click Accept to skip it."] })
	);
}

#[test]
fn nothing_is_said_or_held_for_a_breadcrumb_to_the_npc_offering_the_quest_or_a_closed_quest_worth_no_xp() {
	let at_halloran = delivery(r#"w.questDetail(2094, 484, { title = "Young Crocolisk Skins" })"#);
	let no_xp = delivery(r#"w.questDetail(1000, 9002, { title = "Other Errand" })"#);
	assert_eq!(json!([at_halloran, no_xp]), json!([{ "accepted": [484], "said": {} }, { "accepted": [9002], "said": {} }]));
}
