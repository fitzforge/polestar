//! Engine "Smart logic": accepts found unavailable at their giver (with reasons, dependent goals skipped, marks
//! cleared on level-up / turn-in), and farm-spot ranking for `collect … nearest`. Real Core manifest, stub world.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1413, { name = "The Barrens", c = 1, left = 1000, right = -1000, top = 1000, bottom = -3000 })
w.moveTo(1413, 50, 30)
w.race, w.faction, w.class, w.className, w.level = "Orc", "Horde", "WARRIOR", "Warrior", 12
w.titles[871] = "Disrupt the Attacks"; w.titles[872] = "Supplies for the Crossroads"; w.titles[870] = "The Forgotten Pools"
"#;

// Quest 872 needs 871 done (pre), 880 needs level 14, 870 is simply not offered (another chain), all from Thork
// (3429) at the Crossroads.
const GUIDE: &str = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Crossroads", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
	{ title = "Thork", goals = {
		{ t = "accept", quest = 872, title = "Supplies for the Crossroads", npc = 3429, npcName = "Thork", pre = { 871 }, map = 1413, x = 51, y = 30 },
		{ t = "accept", quest = 880, title = "Altered Beings", npc = 3429, npcName = "Thork", minLevel = 14 },
		{ t = "accept", quest = 870, title = "The Forgotten Pools", npc = 3429, npcName = "Thork" },
		{ t = "accept", quest = 869, title = "Raptor Thieves", npc = 3464, npcName = "Gazrog" },
	} },
	{ title = "Raptors", goals = {
		{ t = "kill", target = "Sunscale Lashtail", count = 7, quest = 872, oi = 1, map = 1413, x = 45, y = 20 },
		{ t = "collect", item = 5062, itemName = "Raptor Head", count = 12, quest = 869, oi = 1 },
	} },
	{ title = "Back", goals = {
		{ t = "turnin", quest = 872, title = "Supplies for the Crossroads", npc = 3429, npcName = "Thork" },
		{ t = "turnin", quest = 869, title = "Raptor Thieves", npc = 3464, npcName = "Gazrog" },
	} },
	{ goals = { { t = "level", level = 30 } } },
} })
"#;

const HELPERS: &str = r#"			E = Polestar.Engine
			function flush() stub.advance(0.25) end
			function brief(i)
				local out = {}
				for g, v in ipairs(E.GetStepView(i).goals) do out[g] = v.status .. ":" .. tostring(v.unavailable) .. ":" .. tostring(v.unavailableText) end
				return out
			end
			stub.login()
			E.SetGuide("test/xr")
			Polestar.Set("behavior.autoAccept", false) -- the tests take quests themselves
			"#;

fn run(before: &str, guides: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: format!("{TEST_PACK}\n{TEST_SOURCE}\n{guides}\n{HELPERS}{script}"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn accepts_their_giver_does_not_offer_for_a_reason_the_data_gives_are_skipped_with_it_one_the_data_does_not_explain_stays_open() {
	let out = run(
		"",
		GUIDE,
		r#"
			local w = stub.world
			local r = {}
			w.gossip(3429, { available = {} }); w.close(); flush()
			r.at = E.GetStepIndex()
			w.gossip(3464, { available = { { questID = 869 } } }); w.close(); w.accept(869, { 12 }); flush()
			r.step1 = brief(1)
			r.notice = E.GetStepView(1).goals[3].noticeText
			r.atAfter = E.GetStepIndex()
			r.step2 = brief(2)
			r.step3 = brief(3)
			r.wp = E.GetWaypoint() and E.GetWaypoint().goalIndex or false
			emit(r)
		"#,
	);
	// 870 is simply not offered: never a skip (Fitz, #741); the line asks for a report and the guide stays.
	assert_eq!(out["step1"], json!(["skipped:pre:Requires “Disrupt the Attacks” first", "na:nil:nil", "active:nil:nil", "done:nil:nil",]));
	assert_eq!(out["notice"], "Not offered by Thork? Report it with /polestar");
	assert_eq!(out["at"], 1); // Gazrog's accept still open
	assert_eq!(out["atAfter"], 1, "the guide stays at Thork");
	assert_eq!(out["wp"], 3, "the arrow on Thork's accept");
	assert_eq!(out["step2"], json!(["skipped:pre:Requires “Disrupt the Attacks” first", "pending:nil:nil"]));
	assert_eq!(out["step3"], json!(["skipped:pre:Requires “Disrupt the Attacks” first", "pending:nil:nil"]));
}

#[test]
fn another_npc_s_window_never_marks_an_accept_and_the_giver_offering_a_quest_clears_even_a_missing_prerequisite() {
	let out = run(
		"",
		GUIDE,
		r#"
			local w = stub.world
			w.gossip(9999, { available = {} }); w.close(); flush()
			local other = brief(1)
			w.gossip(3429, { available = { { questID = 872 }, { questID = 880 }, { questID = 870 } } }); w.close(); flush()
			emit({ other = other, offered = brief(1), at = E.GetStepIndex() })
		"#,
	);
	// 872's prerequisite (871) is missing and the guide never turns it in, and 880 needs level 14 (#1320): both
	// known before any visit. Thork's window offering them has the last word.
	assert_eq!(out["other"], json!(["skipped:pre:Requires “Disrupt the Attacks” first", "na:nil:nil", "active:nil:nil", "active:nil:nil"]));
	assert_eq!(out["offered"], json!(["active:nil:nil", "active:nil:nil", "active:nil:nil", "active:nil:nil"]));
	assert_eq!(out["at"], 1);
}

#[test]
fn a_detail_window_opened_from_the_giver_s_list_says_nothing_about_the_others_a_direct_one_does() {
	let out = run(
		"",
		GUIDE,
		r#"
			local w = stub.world
			-- The list offers everything; picking 870 opens its detail window.
			w.gossip(3429, { available = { { questID = 872 }, { questID = 880 }, { questID = 870 } } })
			w.questDetail(3429, 870); w.close(); flush()
			local fromList = brief(1)
			stub.advance(60)
			-- Later, Thork opens a detail window directly: only 870 is offered.
			w.questDetail(3429, 870); w.close(); flush()
			-- An item-started quest says nothing about Thork.
			w.questDetail(3429, 999, { startItem = 1234 }); w.close(); flush()
			emit({ fromList = fromList, direct = brief(1) })
		"#,
	);
	assert_eq!(out["fromList"], json!(["active:nil:nil", "active:nil:nil", "active:nil:nil", "active:nil:nil"]));
	assert_eq!(out["direct"], json!(["skipped:pre:Requires “Disrupt the Attacks” first", "na:nil:nil", "active:nil:nil", "active:nil:nil",]));
}

#[test]
fn the_follow_up_a_turn_in_pops_up_says_nothing_about_the_giver_s_other_quests_however_long_the_reward_was_read_regression_jorn_skyseer_passed_at_sergra_darkthorn() {
	let out = run(
		"w.onQuest(903, { 1 })",
		GUIDE,
		r#"
			local w = stub.world
			-- Thork offers the guide's quests and takes in 903, which is not in the guide.
			w.gossip(3429, { available = { { questID = 872 }, { questID = 880 }, { questID = 870 } }, active = { { questID = 903, isComplete = true } } })
			w.questComplete(3429, 903); flush()
			stub.advance(45) -- reading the reward panel
			w.turnIn(903); flush()
			-- The client then shows 903's follow-up straight away; the player takes it.
			w.questDetail(3429, 904); flush()
			w.accept(904, { 1 }); w.close(); flush()
			emit({ step = brief(1), at = E.GetStepIndex() })
		"#,
	);
	assert_eq!(out["step"], json!(["active:nil:nil", "active:nil:nil", "active:nil:nil", "active:nil:nil"]));
	assert_eq!(out["at"], 1);
}

#[test]
fn t_161_in_a_step_the_guide_has_moved_past_a_level_up_or_a_turn_in_brings_back_what_the_data_says_has_opened_level_prerequisite() {
	let out = run(
		"",
		GUIDE,
		r#"
			local w = stub.world
			w.gossip(3429, { available = { { questID = 870 } } }); w.accept(870, {}); w.close()
			w.gossip(3464, { available = { { questID = 869 } } }); w.close(); w.accept(869, { 12 }); flush()
			local r = { before = E.GetStepIndex() }
			w.setLevel(13); flush()
			r.level13 = { E.GetStepIndex(), brief(1) }
			w.setLevel(14); flush()
			r.level14 = { E.GetStepIndex(), brief(1) }
			w.gossip(3429, { available = { { questID = 880 } } }); w.accept(880, {}); w.close(); flush()
			r.taken = E.GetStepIndex()
			w.complete({ 871 }); w.turnIn(500); flush()
			r.turnIn = { E.GetStepIndex(), brief(1) }
			emit(r)
		"#,
	);
	assert_eq!(out["before"], 2);
	assert_eq!(out["level13"], json!([2, ["skipped:pre:Requires “Disrupt the Attacks” first", "na:nil:nil", "done:nil:nil", "done:nil:nil",]]), "still at the raptors: 880 still needs level 14");
	assert_eq!(out["level14"], json!([1, ["skipped:pre:Requires “Disrupt the Attacks” first", "active:nil:nil", "done:nil:nil", "done:nil:nil",]]), "level 14: back to Thork for 880");
	assert_eq!(out["taken"], 2);
	assert_eq!(out["turnIn"], json!([1, ["active:nil:nil", "done:nil:nil", "done:nil:nil", "done:nil:nil",]]), "871 done: back to Thork for 872");
}

#[test]
fn t_161_a_level_up_or_a_turn_in_clears_the_marks_of_the_step_at_hand_so_its_giver_is_asked_again() {
	let out = run(
		"",
		GUIDE,
		r#"
			local w = stub.world
			w.gossip(3429, { available = {} }); w.close(); flush()
			local r = { before = { E.GetStepIndex(), brief(1) } }
			w.setLevel(14); flush()
			r.levelUp = { E.GetStepIndex(), brief(1) }
			w.gossip(3429, { available = {} }); w.close(); flush()
			w.complete({ 871 }); w.turnIn(500); flush()
			r.turnIn = { E.GetStepIndex(), brief(1) }
			emit(r)
		"#,
	);
	// Gazrog's 869 is still to take: Thork's step is the one at hand. 870, not listed, is never a skip.
	assert_eq!(out["before"], json!([1, ["skipped:pre:Requires “Disrupt the Attacks” first", "na:nil:nil", "active:nil:nil", "active:nil:nil",]]));
	// 872 keeps its missing prerequisite (known from the data) until 871 is done.
	assert_eq!(out["levelUp"], json!([1, ["skipped:pre:Requires “Disrupt the Attacks” first", "active:nil:nil", "active:nil:nil", "active:nil:nil"]]));
	assert_eq!(out["turnIn"], json!([1, ["active:nil:nil", "active:nil:nil", "active:nil:nil", "active:nil:nil"]]));
}

#[test]
fn t_161_741_a_quest_the_giver_refused_although_the_data_allows_it_holds_the_guide_at_that_giver_until_offered() {
	// Dalar (1938) at the Sepulcher: 98299's data says level 9, the server wants more.
	let guides = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Silverpine", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
		{ title = "The Sepulcher", goals = {
			{ t = "accept", quest = 98299, title = "Stop the Spread", npc = 1938, npcName = "Dalar Dawnweaver", minLevel = 9 },
		} },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let out = run(
		"",
		guides,
		r#"
			local w = stub.world
			w.gossip(1938, { available = {} }); w.close(); flush()
			local r = { refused = { E.GetStepIndex(), brief(1)[1], E.GetStepView(1).goals[1].noticeText } }
			w.setLevel(13); flush()
			r.levelUp = E.GetStepIndex()
			w.gossip(1938, { available = { { questID = 98299 } } }); flush()
			r.offered = E.GetStepView(1).goals[1].noticeText or false
			w.accept(98299, {}); w.close(); flush()
			r.taken = E.GetStepIndex()
			emit(r)
		"#,
	);
	assert_eq!(out["refused"], json!([1, "active:nil:nil", "Not offered by Dalar Dawnweaver? Report it with /polestar"]), "the guide stays at Dalar");
	assert_eq!(out["levelUp"], 1);
	assert_eq!(out["offered"], false, "his window listing it ends the notice");
	assert_eq!(out["taken"], 2);
}

#[test]
fn t_127_a_quest_the_giver_s_window_lists_as_active_is_taken_not_refused_before_the_log_has_it_accepting_clears_the_notice() {
	let out = run(
		"",
		GUIDE,
		r#"
			local w = stub.world
			local r = {}
			local function notice() return E.GetStepView(1).goals[3].noticeText or false end
			-- After Accept, the gossip comes back with 870 active a moment before the quest log has it.
			w.gossip(3429, { available = {}, active = { { questID = 870 } } }); flush()
			r.refresh = { brief(1)[3], notice() }
			w.close(); w.accept(870, {}); flush()
			w.abandon(870); flush()
			r.abandoned = { brief(1)[3], notice() }
			-- A notice set earlier goes when the quest is accepted.
			w.gossip(3429, { available = {} }); w.close(); flush()
			r.marked = { brief(1)[3], notice() }
			w.accept(870, {}); flush()
			w.abandon(870); flush()
			r.reaccepted = { brief(1)[3], notice() }
			emit(r)
		"#,
	);
	assert_eq!(out["refresh"], json!(["active:nil:nil", false]));
	assert_eq!(out["abandoned"], json!(["active:nil:nil", false]));
	assert_eq!(out["marked"], json!(["active:nil:nil", "Not offered by Thork? Report it with /polestar"]));
	assert_eq!(out["reaccepted"], json!(["active:nil:nil", false]));
}

#[test]
fn t_1762_a_giver_whose_window_lists_no_quest_but_has_a_chat_option_says_to_try_it_its_detail_window_clears_the_line() {
	// #1762 (0.3.6): Sovik's window lists no quest. Chief Engineer Scooty (2842) sits behind his chat option
	// (gossip option 95758; 11 people in the recordings took it that way, none from the list). The line said
	// "Not offered by Sovik? Report it with /polestar".
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Gnomeregan", faction = "Horde", minLevel = 10, maxLevel = 40, steps = {
		{ title = "Sovik", goals = { { t = "accept", quest = 2842, title = "Chief Engineer Scooty", npc = 3413, npcName = "Sovik" } } },
		{ goals = { { t = "level", level = 40 } } },
	} })"#;
	let out = run(
		"",
		guide,
		r#"
			local w = stub.world
			local r = {}
			local function notice() return E.GetStepView(1).goals[1].noticeText or false end
			local goods = { name = "I want to browse your goods.", gossipOptionID = 93031361, icon = 132060 }
			local chat = { name = "Chat", gossipOptionID = 95758, icon = 132053 }
			w.gossip(3413, { options = { goods, chat } }); flush()
			r.list = { brief(1)[1], notice() }
			-- The chat option opens the quest.
			C_GossipInfo.SelectOption(95758); w.questDetail(3413, 2842); flush()
			r.detail = { brief(1)[1], notice() }
			w.close(); flush()
			-- A window with only his goods leaves nothing to try.
			w.gossip(3413, { options = { goods } }); w.close(); flush()
			r.goods = { brief(1)[1], notice() }
			-- A chat option known only by its override icon counts the same.
			w.gossip(3413, { options = { goods, { name = "Chat", gossipOptionID = 95758, icon = 132060, overrideIconID = 132053 } } }); w.close(); flush()
			r.override = { brief(1)[1], notice() }
			emit(r)
		"#,
	);
	let chat = "Not in Sovik's quest list: try a chat option, or report it with /polestar if none offers it";
	assert_eq!(out["list"], json!(["active:nil:nil", chat]), "never a skip; the chat option comes first");
	assert_eq!(out["detail"], json!(["active:nil:nil", false]), "the quest's window from his chat option ends the line");
	assert_eq!(out["goods"], json!(["active:nil:nil", "Not offered by Sovik? Report it with /polestar"]));
	assert_eq!(out["override"], json!(["active:nil:nil", chat]));
}

// #2475: the Zul'Farrak pick-up guide sends a level 45 Tauren Druid to Anastasia Hartwell (4568) for Tabetha's Task
// (2861), a lead-in to Tabetha's (6546) Tiara of the Deep (2846); her window listed nothing. Players' recordings:
// Tabetha offered Tiara of the Deep to 14 people who never had Tabetha's Task. ${tiara} is Tabetha's step's accept.
const ANASTASIA: &str = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Zul'Farrak: pick up the quests", faction = "Horde", minLevel = 40, maxLevel = 50, steps = {
		{ title = "Anastasia Hartwell", goals = { { t = "accept", quest = 2861, title = "Tabetha's Task", npc = 4568, npcName = "Anastasia Hartwell", closedBy = { 2846 }, map = 1413, x = 51, y = 30 } } },
		{ title = "Tabetha", goals = {
			{ t = "turnin", quest = 2861, title = "Tabetha's Task", npc = 6546, npcName = "Tabetha", map = 1413, x = 45, y = 20 },
			${tiara}
		} },
		{ goals = { { t = "level", level = 50 } } },
	} })"#;

#[test]
fn t_2475_a_lead_in_its_giver_does_not_offer_is_passed_with_its_hand_in_for_the_quest_it_leads_to_which_keeps_741() {
	let tiara = r#"{ t = "accept", quest = 2846, title = "Tiara of the Deep", npc = 6546, npcName = "Tabetha", map = 1413, x = 45, y = 20 }"#;
	let refused = r#"
			local w = stub.world
			w.setLevel(45)
			w.gossip(4568, { available = {} }); w.close(); flush()
			local r = { refused = { E.GetStepIndex(), brief(1), brief(2), E.GetStepView(1).goals[1].noticeText or false } }
			w.setLevel(46); flush()
			r.levelUp = E.GetStepIndex()
			w.gossip(6546, { available = {} }); w.close(); flush()
			r.tabetha = { E.GetStepIndex(), brief(2)[2], E.GetStepView(2).goals[2].noticeText or false }
			w.gossip(6546, { available = { { questID = 2846 } } }); w.accept(2846, {}); w.close(); flush()
			r.taken = { E.GetStepIndex(), brief(1) }
			emit(r)"#;
	let out = run("", &ANASTASIA.replace("${tiara}", tiara), refused);
	let leadin = "skipped:leadin:Not offered by Anastasia Hartwell: you can take “Tiara of the Deep” without it";
	assert_eq!(out["refused"], json!([2, [leadin], [leadin, "active:nil:nil"], false]), "the guide goes on to Tabetha");
	assert_eq!(out["levelUp"], 2, "a level-up does not bring the lead-in back");
	// The quest it leads to keeps #741: Tabetha's refusal holds the guide at her.
	assert_eq!(out["tabetha"], json!([2, "active:nil:nil", "Not offered by Tabetha? Report it with /polestar"]));
	assert_eq!(out["taken"], json!([3, ["skipped:closed:No longer offered: you took “Tiara of the Deep”"]]));
	// Anastasia listing it after all clears the mark: the guide goes back for it.
	let listed = run(
		"",
		&ANASTASIA.replace("${tiara}", tiara),
		r#"
			local w = stub.world
			w.setLevel(45)
			w.gossip(4568, { available = {} }); w.close(); flush()
			w.gossip(4568, { available = { { questID = 2861 } } }); w.close(); flush()
			emit({ at = E.GetStepIndex(), step1 = brief(1) })"#,
	);
	assert_eq!(listed, json!({ "at": 1, "step1": ["active:nil:nil"] }));
	// Not a lead-in of this guide: the quest it leads to is not taken here, or its accept needs it. #741 holds.
	let report = json!([1, ["active:nil:nil"], "Not offered by Anastasia Hartwell? Report it with /polestar"]);
	let stays = r#"
			local w = stub.world
			w.setLevel(45)
			w.gossip(4568, { available = {} }); w.close(); flush()
			emit({ E.GetStepIndex(), brief(1), E.GetStepView(1).goals[1].noticeText or false })"#;
	let elsewhere = r#"{ t = "accept", quest = 2847, title = "Another Quest", npc = 6546, npcName = "Tabetha" }"#;
	assert_eq!(run("", &ANASTASIA.replace("${tiara}", elsewhere), stays), report);
	let needs = r#"{ t = "accept", quest = 2846, title = "Tiara of the Deep", npc = 6546, npcName = "Tabetha", pre = { 2861 } }"#;
	assert_eq!(run("", &ANASTASIA.replace("${tiara}", needs), stays), report);
}

#[test]
fn prerequisites_every_preall_must_be_done_one_pre_suffices_the_text_names_the_missing_one() {
	// 890 needs 871 and 873 (preAll); 891 needs 871 or 873 (pre). Only 871 is done.
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Crossroads", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
		{ title = "Thork", goals = {
			{ t = "accept", quest = 890, title = "Both First", npc = 3429, npcName = "Thork", preAll = { 871, 873 }, preTitles = { [873] = "The Other Errand" } },
			{ t = "accept", quest = 891, title = "Either First", npc = 3429, npcName = "Thork", pre = { 871, 873 } },
		} },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let out = run(
		"stub.world.complete({ 871 })",
		guide,
		r#"
			local w = stub.world
			w.gossip(3429, { available = {} }); w.close(); flush()
			emit(brief(1))
		"#,
	);
	// 891's one prerequisite is done: its refusal the data does not explain, so it stays open.
	assert_eq!(out, json!(["skipped:pre:Requires “The Other Errand” first", "active:nil:nil"]));
}

// Issue #70 (The Barrens 19-24, step 9): Sergra Darkthorn's Jorn Skyseer (3261) needs The Angry Scytheclaws
// (905), the end of her chain in the earlier Barrens guide. Jorn's Ishamuhale (882) follows Jorn Skyseer.
const CROSSROADS: &str = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "The Barrens", faction = "Horde", minLevel = 19, maxLevel = 24, steps = {
	{ title = "The Crossroads", goals = {
		{ t = "accept", quest = 899, title = "Consumed by Hatred", npc = 3432, npcName = "Mankrik", map = 1413, x = 51.95, y = 31.58 },
		{ t = "accept", quest = 3261, title = "Jorn Skyseer", npc = 3338, npcName = "Sergra Darkthorn", pre = { 905 }, preTitles = { [905] = "The Angry Scytheclaws" }, map = 1413, x = 52.23, y = 31.01 },
		{ t = "accept", quest = 3281, title = "Stolen Silver", npc = 3464, npcName = "Gazrog", map = 1413, x = 51.93, y = 30.32 },
	} },
	{ title = "Camp Taurajo", goals = {
		{ t = "turnin", quest = 3261, title = "Jorn Skyseer", npc = 3387, npcName = "Jorn Skyseer", map = 1413, x = 44.86, y = 59.14 },
		{ t = "accept", quest = 882, title = "Ishamuhale", npc = 3387, npcName = "Jorn Skyseer", pre = { 3261 }, map = 1413, x = 44.86, y = 59.14 },
	} },
	{ goals = { { t = "level", level = 30 } } },
} })"#;

const AT_SERGRA: &str = r#"
	local w = stub.world
	local function look()
		local wp = E.GetWaypoint()
		return { E.GetStepIndex(), E.GetStepView(E.GetStepIndex()).focus or false, wp and wp.goalIndex or false }
	end
	-- Placed at the Crossroads (the quest log is read): from here on, live play.
	stub.fire("QUEST_LOG_UPDATE"); flush()
	w.accept(899, {}); flush()
	local r = { mankrikDone = look(), step1 = brief(1), step2 = brief(2) }
	w.accept(3281, {}); flush()
	r.gazrogDone = look()
"#;

#[test]
fn t_70_an_accept_whose_prerequisite_is_missing_does_not_hold_the_focus_or_the_arrow_with_or_without_a_visit_done_it_does() {
	let missing = run(
		"",
		CROSSROADS,
		&(AT_SERGRA.to_string()
			+ r#"
			-- A turn-in that opens nothing here does not bring it back.
			w.turnIn(500); flush()
			r.unrelated = look()
			-- The Angry Scytheclaws handed in: Sergra's quest is live again.
			w.onQuest(905, {}); w.turnIn(905); flush()
			r.preDone = { look(), brief(1)[2] }
			emit(r)"#),
	);
	// Mankrik, Sergra, Gazrog: the focus and the arrow go from Mankrik to Gazrog.
	assert_eq!(missing["mankrikDone"], json!([1, 3, 3]));
	assert_eq!(missing["step1"], json!(["done:nil:nil", "skipped:pre:Requires “The Angry Scytheclaws” first", "active:nil:nil"]));
	// Jorn Skyseer's turn-in goes with it, and so does the quest after it.
	assert_eq!(missing["step2"], json!(["skipped:pre:Requires “The Angry Scytheclaws” first", "skipped:pre:Requires “Jorn Skyseer” first"]));
	assert_eq!(missing["gazrogDone"], json!([3, 1, false]));
	assert_eq!(missing["unrelated"], json!([3, 1, false]));
	assert_eq!(missing["preDone"], json!([[1, 2, 2], "active:nil:nil"]));

	let done = run("stub.world.complete({ 905 })", CROSSROADS, &format!("{AT_SERGRA} emit(r)"));
	assert_eq!(done["mankrikDone"], json!([1, 2, 2]));
	assert_eq!(done["step1"], json!(["done:nil:nil", "active:nil:nil", "active:nil:nil"]));
	assert_eq!(done["step2"], json!(["pending:nil:nil", "pending:nil:nil"]));
	assert_eq!(done["gazrogDone"], json!([1, 2, 2]));
}

#[test]
fn a_missing_prerequisite_the_guide_still_turns_in_before_the_accept_or_after_it_leaves_the_accept_to_its_giver_skipping_that_turn_in_does_not() {
	// Thork's 872 needs 871 (pre). Taken before 871 is handed in (against lint's order: a data error or a
	// guide's), then 5041 after it, by the rule.
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Crossroads", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
		{ title = "Thork", goals = {
			{ t = "accept", quest = 871, title = "Disrupt the Attacks", npc = 3429, npcName = "Thork", map = 1413, x = 51, y = 30 },
			{ t = "accept", quest = 872, title = "Supplies for the Crossroads", npc = 3429, npcName = "Thork", pre = { 871 }, map = 1413, x = 51, y = 30 },
		} },
		{ title = "Back", goals = {
			{ t = "turnin", quest = 871, title = "Disrupt the Attacks", npc = 3429, npcName = "Thork", map = 1413, x = 51, y = 30 },
			{ t = "accept", quest = 5041, title = "Supplies for the Crossroads", npc = 3429, npcName = "Thork", pre = { 871 }, map = 1413, x = 51, y = 30 },
		} },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let out = run(
		"",
		guide,
		r#"
			local w = stub.world
			-- Placed at Thork (the quest log is read), then 871 is taken.
			stub.fire("QUEST_LOG_UPDATE"); flush()
			w.accept(871, {}); flush()
			local r = { step1 = brief(1), step2 = brief(2), wp = E.GetWaypoint().goalIndex }
			-- The player skips the step that hands 871 in.
			E.Next(); E.Skip(); flush()
			r.skipped = { E.GetLiveStep(), brief(1) }
			emit(r)"#,
	);
	assert_eq!(out["step1"], json!(["done:nil:nil", "active:nil:nil"]));
	assert_eq!(out["step2"], json!(["pending:nil:nil", "pending:nil:nil"]));
	assert_eq!(out["wp"], 2);
	// Nothing left to do at Thork: the guide goes past the skipped step. 871 is still in the log, so the accept
	// says to hand it in.
	assert_eq!(out["skipped"], json!([3, ["done:nil:nil", "skipped:pre:Hand in “Disrupt the Attacks” first"]]));
}

#[test]
fn a_prerequisite_the_guide_has_only_for_other_characters_is_another_version_of_the_chain_the_accept_stays_open_for_the_giver_to_decide() {
	// The paladin charger: Emphasis on Sacrifice (7637) names the Human Lord Grayson Shadowbreaker (7638) only;
	// the Dwarf's (7670) is missing from the data. Here the character is an Orc, and 7670 stands for their own
	// version.
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Charger", minLevel = 10, maxLevel = 60, steps = {
		{ title = "Grayson", goals = {
			{ t = "accept", quest = 7638, title = "Lord Grayson Shadowbreaker", npc = 1, npcName = "Duthorian Rall", only = { races = { "Human" } }, map = 1413, x = 51, y = 30 },
			{ t = "turnin", quest = 7638, title = "Lord Grayson Shadowbreaker", npc = 2, npcName = "Lord Grayson", only = { races = { "Human" } }, map = 1413, x = 51, y = 30 },
			{ t = "turnin", quest = 7670, title = "Lord Grayson Shadowbreaker", npc = 2, npcName = "Lord Grayson", only = { races = { "Orc" } }, map = 1413, x = 51, y = 30 },
			{ t = "accept", quest = 7637, title = "Emphasis on Sacrifice", npc = 2, npcName = "Lord Grayson", pre = { 7638 }, map = 1413, x = 51, y = 30 },
		} },
		{ goals = { { t = "level", level = 60 } } },
	} })"#;
	let out = run("stub.world.onQuest(7670, {})", guide, r#"stub.fire("QUEST_LOG_UPDATE"); flush(); emit(brief(1))"#);
	assert_eq!(out, json!(["na:nil:nil", "na:nil:nil", "active:nil:nil", "active:nil:nil"]));
}

#[test]
fn an_accept_closed_for_good_its_breadcrumb_target_or_an_exclusive_quest_taken_or_done_is_skipped_before_any_visit_with_the_quest_s_later_goals() {
	// 1483 leads to 1093 (a breadcrumb); 1507 is exclusive with 1472 (the Undercity version of the chain).
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Ratchet", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
		{ title = "Givers", goals = {
			{ t = "accept", quest = 1483, title = "Ziz Fizziks", npc = 3442, npcName = "Sputtervalve", closedBy = { 1093 }, preTitles = { [1093] = "Super Reaper 6000" }, map = 1413, x = 62, y = 37 },
			{ t = "accept", quest = 1507, title = "Devourer of Souls", npc = 5875, npcName = "Gan'rul Bloodeye", closedBy = { 1472 }, preTitles = { [1472] = "Devourer of Souls" } },
		} },
		{ title = "Ziz", goals = { { t = "turnin", quest = 1483, title = "Ziz Fizziks", npc = 4201, npcName = "Ziz Fizziks" } } },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let script = "emit({ at = E.GetStepIndex(), step1 = brief(1), step2 = brief(2), wp = E.GetWaypoint() and E.GetWaypoint().stepIndex or false })";
	let closed = run("stub.world.complete({ 1093 }); stub.world.onQuest(1472, {})", guide, script);
	assert_eq!(
		closed,
		json!({
			"at": 3,
			"step1": ["skipped:closed:No longer offered: you took “Super Reaper 6000”", "skipped:closed:No longer offered: you took “Devourer of Souls”"],
			"step2": ["skipped:closed:No longer offered: you took “Super Reaper 6000”"],
			"wp": false,
		})
	);
	let open = run("", guide, script);
	assert_eq!(open["step1"], json!(["active:nil:nil", "active:nil:nil"]));
	assert_eq!(open["at"], 1);
}

// #1661: Valik (535) is a child of Infiltration (533): Henchman Valik offers it only while 533 is in the log. Step 2
// is the Hillsbrad guide's Valik step (`when onquest 533`). ${valik} is step 2's `when`.
const VALIK: &str = r#"
Polestar.RegisterGuide({ id = "test/valik", pack = "test", title = "Hillsbrad", faction = "Horde", minLevel = 10, maxLevel = 40, steps = {
	{ title = "Krusk", goals = { { t = "accept", quest = 533, title = "Infiltration", npc = 2229, npcName = "Krusk", pre = { 498 }, preTitles = { [498] = "The Rescue" }, map = 1413, x = 50, y = 30 } } },
	{ title = "Henchman Valik", when = ${valik}, goals = {
		{ t = "accept", quest = 535, title = "Valik", npc = 2333, npcName = "Henchman Valik", parent = 533, preTitles = { [533] = "Infiltration" }, map = 1413, x = 57, y = 69 },
		{ t = "turnin", quest = 535, title = "Valik", npc = 2333, npcName = "Henchman Valik" },
	} },
	{ title = "Krusk", goals = { { t = "turnin", quest = 533, title = "Infiltration", npc = 2229, npcName = "Krusk" } } },
	{ goals = { { t = "level", level = 40 } } },
} })"#;

// The guide loaded from the saved variables (`saved`: CharState fields), the quest log read.
fn valik(when: &str, before: &str, saved: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		saved: vec![("Polestar".into(), format!(r#"PolestarCharDB = {{ schema = 1, guide = "test/valik"{saved} }}"#))],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			&VALIK.replace("${valik}", when),
			r#"E = Polestar.Engine
			function brief(i)
				local out = {}
				for g, v in ipairs(E.GetStepView(i).goals) do out[g] = v.status .. ":" .. tostring(v.unavailable) .. ":" .. tostring(v.unavailableText) end
				return out
			end
			stub.login(); stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#,
			script,
		]
		.join("\n"),
		..Default::default()
	})
	.remove(0)
}

const ONQUEST: &str = r#"{ { k = "onquest", q = { 533 } } }"#;
const SCRIPT: &str = "emit({ at = E.GetLiveStep(), valik = brief(2) })";

#[test]
fn t_1661_a_child_quest_whose_parent_is_handed_in_is_closed_for_good_even_in_a_step_whose_when_was_stored_as_held() {
	// The reporter's route passed the Valik step while carrying Infiltration (stored as held), then handed
	// Infiltration in with the camp's missive: back on the guide, it sent them to "Accept Valik" for good.
	let held = r#", when = { ["test/valik"] = { [2] = true } }"#;
	let closed = valik(ONQUEST, "stub.world.complete({ 533 })", held, SCRIPT);
	let text = "skipped:closed:Only before “Infiltration” is handed in";
	assert_eq!(closed, json!({ "at": 4, "valik": [text, text] }));
	// Carrying Infiltration, Valik is the live step as before.
	let open = valik(ONQUEST, "stub.world.onQuest(533, { 0 })", "", SCRIPT);
	assert_eq!(open["at"], 2);
	assert_eq!(open["valik"][0], "active:nil:nil");
}

#[test]
fn t_1661_a_child_quest_whose_parent_is_not_in_the_log_and_that_the_route_no_longer_brings_is_passed() {
	// No `when` on the step (Chapter I to IV in Stranglethorn are written so); Infiltration left out, its
	// prerequisite The Rescue missing (#1636's player).
	let out = valik("nil", "", "", SCRIPT);
	let text = "skipped:pre:Only with “Infiltration” in your quest log";
	assert_eq!(out, json!({ "at": 4, "valik": [text, text] }));
	// The Rescue done: Infiltration is the route's own business, and Valik keeps his place behind it.
	let rescued = valik("nil", "stub.world.complete({ 498 })", "", SCRIPT);
	assert_eq!(json!([rescued["at"], &rescued["valik"][0]]), json!([1, "pending:nil:nil"]));
}

#[test]
fn an_accept_whose_prerequisite_a_passed_when_step_no_longer_hands_in_is_passed_in_the_same_evaluation() {
	// The Barrens' Brine (5899): Call of Water's red waterskin (1536) is handed in only `when complete 1536`, then
	// the blue one (1534, which needs 1536) is taken. A character without 1536 walks to the Crossroads: the route
	// moves past the hand-in, whose `when` is stored as skipped, and that leaves the accept without its
	// prerequisite. The route goes past it at once, never holding the player at an accept nothing can open (the
	// persona playtest's fresh players were held there until some event came).
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Brine", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
		{ title = "Crossroads", goals = { { t = "goto", map = 1413, x = 51.5, y = 30.3 } } },
		{ title = "Brine", when = { { k = "complete", q = 1536 } }, goals = {
			{ t = "turnin", quest = 1536, title = "Call of Water", npc = 5899, npcName = "Brine", map = 1413, x = 43.41, y = 77.46 },
		} },
		{ title = "Brine", goals = {
			{ t = "accept", quest = 1534, title = "Call of Water", npc = 5899, npcName = "Brine", pre = { 1536 }, preTitles = { [1536] = "Call of Water" }, map = 1413, x = 43.41, y = 77.46 },
		} },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let out = run(
		"",
		guide,
		r#"
			stub.fire("QUEST_LOG_UPDATE"); flush()
			local r = { start = E.GetStepIndex() }
			stub.world.moveTo(1413, 51.5, 30.3); flush(); flush(); flush()
			r.at, r.brine = E.GetStepIndex(), brief(3)[1]:match("^[^:]+:[^:]+")
			emit(r)"#,
	);
	assert_eq!(out, json!({ "start": 1, "at": 4, "brine": "skipped:pre" }));
}

#[test]
fn when_a_mark_moves_the_guide_on_the_guide_window_says_which_quest_was_skipped_and_why_a_normal_completion_says_nothing() {
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Crossroads", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
		{ title = "Thork", goals = { { t = "accept", quest = 870, title = "The Forgotten Pools", npc = 3429, npcName = "Thork", closedBy = { 871 }, preTitles = { [871] = "Disrupt the Attacks" }, map = 1413, x = 51.5, y = 30.3 } } },
		{ title = "Gazrog", goals = { { t = "accept", quest = 869, title = "Raptor Thieves", npc = 3464, npcName = "Gazrog", map = 1413, x = 51.9, y = 30.8 } } },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			guide,
			r#"			local E, w = Polestar.Engine, stub.world
			local B = Polestar.UI.GuideFrame.parts.banner
			local function banner() return B:IsShown() and B.Text:GetText() or false end
			stub.login()
			E.SetGuide("test/xr")
			stub.fire("QUEST_LOG_UPDATE") -- the client fills the quest log after login
			Polestar.Set("behavior.autoAccept", false)
			stub.advance(0.5)
			local r = { before = banner() }
			w.accept(871, {}); stub.advance(0.5) -- taken elsewhere: Thork never offers 870 again
			r.skipped = { E.GetStepIndex(), banner() }
			w.accept(869, {}); stub.advance(0.5)
			r.completed = { E.GetStepIndex(), banner() }
			emit(r)"#,
		]
		.join("\n"),
		..Default::default()
	});
	assert_eq!(
		out[0],
		json!({
			"before": false,
			"skipped": [2, "Skipped “The Forgotten Pools”  \u{b7}  No longer offered: you took “Disrupt the Attacks”"],
			"completed": [3, false],
		})
	);
}

// #1950: the guide takes The Adventurer (96630) from the Lost Journal, then hands it in to Lyreena for The Great
// Outdoors (96606), whose data names The Adventurer as its prerequisite. Lyreena gives The Great Outdoors to a player
// who never took The Adventurer (players' recordings), and the Lost Journal offers nothing after that: the guide held
// the reporter on "Accept The Adventurer" for good.
#[test]
fn t_1950_a_prerequisite_never_taken_is_closed_once_the_quest_that_needs_it_is_taken() {
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/tel", pack = "test", title = "Teldrassil", faction = "Horde", minLevel = 5, maxLevel = 30, steps = {
		{ title = "Tenaron Stormgrip", goals = { { t = "accept", quest = 96630, title = "The Adventurer", object = 654846, objectName = "Lost Journal", map = 1413, x = 51, y = 30 } } },
		{ title = "Lyreena", goals = {
			{ t = "turnin", quest = 96630, title = "The Adventurer", npc = 265811, npcName = "Lyreena Duskblade", map = 1413, x = 52, y = 31 },
			{ t = "accept", quest = 96606, title = "The Great Outdoors", npc = 265811, npcName = "Lyreena Duskblade", pre = { 96630 }, preTitles = { [96630] = "The Adventurer" }, map = 1413, x = 52, y = 31 },
		} },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let run = |before: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: format!("{WORLD}stub.world.titles[96606] = \"The Great Outdoors\"\n{before}"),
			addons: vec![Addon::name("Polestar")],
			script: [
				TEST_PACK,
				TEST_SOURCE,
				guide,
				r#"			local E = Polestar.Engine
			stub.login()
			E.SetGuide("test/tel")
			stub.fire("QUEST_LOG_UPDATE")
			Polestar.Set("behavior.autoAccept", false)
			stub.advance(0.5)
			local function brief(i)
				local out = {}
				for g, v in ipairs(E.GetStepView(i).goals) do out[g] = v.status .. ":" .. tostring(v.unavailable) .. ":" .. tostring(v.unavailableText) end
				return out
			end
			emit({ at = E.GetStepIndex(), tenaron = brief(1), lyreena = brief(2) })"#,
			]
			.join("\n"),
			..Default::default()
		})
		.remove(0)
	};
	let took = run("stub.world.onQuest(96606, { 0 })");
	let closed = "skipped:closed:No longer offered: you took “The Great Outdoors”";
	assert_eq!(took["at"], 3);
	assert_eq!(took["tenaron"], json!([closed]));
	assert_eq!(took["lyreena"][0], closed);
	// Neither taken: The Adventurer is the live step, as before.
	let fresh = run("");
	assert_eq!(fresh["at"], 1);
	assert_eq!(fresh["tenaron"][0], "active:nil:nil");
}

// Farm spots for `collect 2589 x20 nearest` (Linen Cloth).
const FARM: &str = r#"
	Polestar.RegisterGuide({ id = "test/farm", pack = "test", title = "Linen", category = "Professions", minLevel = 1, maxLevel = 60, steps = {
		{ goals = { { t = "collect", item = 2589, itemName = "Linen Cloth", count = 20, candidates = { SPOTS } } } },
		{ goals = { { t = "level", level = 60 } } },
	} })
"#;

const FARM_SCRIPT: &str = r#"			E = Polestar.Engine
			stub.login()
			E.SetGuide("test/farm")
			local v = E.GetStepView(1).goals[1]
			emit({ name = v.npcName or false, lvl = v.lvl or false, alts = v.alternatives, detail = v.detail or false })"#;

fn farm_pick(spots: &str, before: &str) -> Value {
	let farm = FARM.replace("SPOTS", spots);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: [TEST_PACK, TEST_SOURCE, &farm, FARM_SCRIPT].join("\n"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn farm_spots_a_near_spot_at_the_right_level_beats_a_far_one_and_a_red_one() {
	let near = r#"{ npcName = "Near Quilboar", map = 1413, x = 52, y = 32, faction = "AH", lvl = { 11, 13 }, rate = 0.3, spawns = 10 }"#;
	let far = r#"{ npcName = "Far Quilboar", map = 1413, x = 50, y = 95, faction = "AH", lvl = { 11, 13 }, rate = 0.3, spawns = 10 }"#;
	let red = r#"{ npcName = "Red Raptors", map = 1413, x = 50, y = 31, faction = "AH", lvl = { 15, 17 }, rate = 0.9, spawns = 20 }"#;
	let out = farm_pick(&[far, red, near].join(", "), "");
	assert_eq!(out, json!({ "name": "Near Quilboar", "lvl": [11, 13], "alts": 1, "detail": "from Near Quilboar" }));
}

#[test]
fn farm_spots_drop_rate_spawn_density_and_grey_mobs_weigh_against_distance() {
	// Same place: the better drop rate wins.
	let rich = r#"{ npcName = "Rich", map = 1413, x = 55, y = 30, faction = "AH", lvl = { 12, 12 }, rate = 0.6, spawns = 8 }"#;
	let poor = r#"{ npcName = "Poor", map = 1413, x = 51, y = 30, faction = "AH", lvl = { 12, 12 }, rate = 0.1, spawns = 8 }"#;
	assert_eq!(farm_pick(&format!("{poor}, {rich}"), "")["name"], "Rich");
	// Sparse spawns are slower to farm.
	let sparse = r#"{ npcName = "Sparse", map = 1413, x = 51, y = 30, faction = "AH", lvl = { 12, 12 }, rate = 0.3, spawns = 1 }"#;
	let dense = r#"{ npcName = "Dense", map = 1413, x = 56, y = 30, faction = "AH", lvl = { 12, 12 }, rate = 0.3, spawns = 12 }"#;
	assert_eq!(farm_pick(&format!("{sparse}, {dense}"), "")["name"], "Dense");
	// Grey mobs die fast: at level 30 the grey spot beats an even-level one with the same rate.
	let grey = r#"{ npcName = "Grey", map = 1413, x = 56, y = 30, faction = "AH", lvl = { 10, 12 }, rate = 0.3, spawns = 8 }"#;
	let even = r#"{ npcName = "Even", map = 1413, x = 51, y = 30, faction = "AH", lvl = { 29, 31 }, rate = 0.3, spawns = 8 }"#;
	assert_eq!(farm_pick(&format!("{even}, {grey}"), "stub.world.level = 30")["name"], "Grey");
	// Only too-high spots: still a target, the smallest level gap first, then farm cost.
	let higher = r#"{ npcName = "Higher", map = 1413, x = 51, y = 30, faction = "AH", lvl = { 25, 27 }, rate = 0.9, spawns = 20 }"#;
	let high = r#"{ npcName = "High", map = 1413, x = 52, y = 90, faction = "AH", lvl = { 18, 20 }, rate = 0.2, spawns = 4 }"#;
	let alliance = r#"{ npcName = "Alliance only", map = 1413, x = 51, y = 31, faction = "A", lvl = { 12, 12 }, rate = 0.9, spawns = 8 }"#;
	let only_red = farm_pick(&format!("{higher}, {alliance}, {high}"), "");
	assert_eq!(only_red, json!({ "name": "High", "lvl": [18, 20], "alts": 1, "detail": "from High" }));
}

// #1320 (Fall of Dun Modr): at level 24 the arrow led to an accept that needs level 25 until the player clicked
// the giver. An accept above the character's level is known in advance ("Requires level 25"): the route reaching it
// passes it, its objectives and turn-in wait with it, and the level-up brings the guide back to it. With nothing else
// left a leveling guide finishes (its end is its last step); a guide that is no leveling guide waits at the accept.
const DUN_MODR: &str = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Wetlands", faction = "Horde", minLevel = 20, maxLevel = 30, steps = {
	{ title = "Gazrog", goals = { { t = "accept", quest = 869, title = "Raptor Thieves", npc = 3464, npcName = "Gazrog", map = 1413, x = 52, y = 31 } } },
	{ title = "Dun Modr", goals = {
		{ t = "accept", quest = 90600, title = "Fall of Dun Modr", npc = 3429, npcName = "Thork", minLevel = 25, map = 1413, x = 51, y = 30 },
	} },
	{ title = "Raptors", goals = { { t = "collect", item = 5062, itemName = "Raptor Head", count = 12, quest = 869, oi = 1, map = 1413, x = 45, y = 20 } } },
	{ title = "Dun Modr's work", goals = { { t = "kill", target = "Dark Iron Raider", count = 8, quest = 90600, oi = 1, map = 1413, x = 40, y = 20 } } },
	{ title = "Back", goals = { { t = "turnin", quest = 90600, title = "Fall of Dun Modr", npc = 3429, npcName = "Thork", map = 1413, x = 51, y = 30 } } },
} })"#;

#[test]
fn an_accept_above_the_character_s_level_is_passed_with_requires_level_its_work_waits_and_the_level_up_brings_it_back_1320() {
	let script = r#"
			local w = stub.world
			local done = 0
			Polestar.On("GUIDE_COMPLETED", function() done = done + 1 end)
			local function wp() local p = E.GetWaypoint(); return p and (p.stepIndex .. ":" .. p.goalIndex) or false end
			local function at() return { E.GetStepIndex(), wp(), brief(2), brief(4), brief(5) } end
			-- The quest log read: placed (placement passes gated accepts before the start on its own), then played on.
			stub.fire("QUEST_LOG_UPDATE"); flush()
			w.accept(869, { 12 }); flush()
			local r = { low = at() }
			w.setLevel(25); flush()
			r.ding = at()
			w.accept(90600, { 8 }); flush()
			r.taken = at()
			r.completed = done
			emit(r)
		"#;
	let out = run("w.level = 24", DUN_MODR, script);
	let held = json!(["skipped:level:Requires level 25"]);
	// Fitz, 0.3.6: the accept itself is no task while it waits (no level text on pick-ups).
	assert_eq!(out["low"], json!([3, "3:1", ["na:nil:nil"], held, held]), "level 24: Thork's accept passed, not shown, on to the raptors; its kill and turn-in wait with it");
	assert_eq!(out["ding"], json!([2, "2:1", ["active:nil:nil"], ["pending:nil:nil"], ["pending:nil:nil"]]), "level 25: back to Thork, the arrow on the accept");
	assert_eq!(out["taken"][0], json!(3), "taken: on to the raptors");
	assert_eq!(json!([out["taken"][3], out["taken"][4]]), json!([["pending:nil:nil"], ["pending:nil:nil"]]), "its kill and turn-in still to do");
	assert_eq!(out["completed"], json!(0));

	// Everything else done at level 24: the leveling guide finishes, and the level-up brings Thork back.
	let finished = run(
		"w.level = 24; w.complete({ 869 })",
		DUN_MODR,
		r#"flush()
			local r = { E.GetStepIndex() or false, brief(2) }
			stub.world.setLevel(25); flush()
			r[3] = E.GetStepIndex() or false
			emit(r)"#,
	);
	assert_eq!(finished, json!([false, ["na:nil:nil"], 2]));
	// The same guide as no leveling guide (a dungeon's or an attunement's): it waits at Thork, not finished.
	let wait = run(
		"w.level = 24; w.complete({ 869 })",
		&DUN_MODR.replace(r#"title = "Wetlands","#, r#"title = "Wetlands", category = "Lookup","#),
		r#"local done = 0
			Polestar.On("GUIDE_COMPLETED", function() done = done + 1 end)
			flush()
			emit({ E.GetStepIndex(), brief(2), done })"#,
	);
	// Waiting there, the accept's level is the one thing the step says.
	assert_eq!(wait, json!([2, ["skipped:level:Requires level 25"], 0]));

	// The level reached: the accept leads as before.
	let level25 = run("w.level = 25", DUN_MODR, r#"stub.world.accept(869, { 12 }); flush(); local p = E.GetWaypoint(); emit({ E.GetStepIndex(), p and p.goalIndex or false, brief(2) })"#);
	assert_eq!(level25, json!([2, 1, ["active:nil:nil"]]));
}

// A leveling guide's dungeon run (`when dungeon`) is no step to move on to past an accept waiting for a level: the
// guide waits at the accept. Without the dungeon chosen the route passes it as above.
const RUN: &str = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Orgrimmar", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
	{ title = "Gazrog", goals = { { t = "accept", quest = 869, title = "Raptor Thieves", npc = 3464, npcName = "Gazrog", map = 1413, x = 52, y = 31 } } },
	{ title = "Thork", goals = {
		{ t = "accept", quest = 90601, title = "Searching for the Lost Satchel", npc = 3429, npcName = "Thork", minLevel = 25, map = 1413, x = 51, y = 30 },
	} },
	{ title = "Ragefire Chasm", when = { { k = "dungeon", map = 389, name = "Ragefire Chasm" } }, goals = {
		{ t = "goto", map = 1413, x = 20, y = 20, text = "Ragefire Chasm" },
	} },
	{ title = "Raptors", goals = { { t = "collect", item = 5062, itemName = "Raptor Head", count = 12, quest = 869, oi = 1, map = 1413, x = 45, y = 20 } } },
} })"#;

#[test]
fn a_dungeon_run_is_not_moved_on_to_past_an_accept_waiting_for_a_level_the_guide_waits_at_the_accept_1320() {
	let script = |chosen: &str| {
		format!(
			r#"
			{chosen}
			stub.fire("QUEST_LOG_UPDATE"); flush()
			stub.world.accept(869, {{ 12 }}); flush()
			emit({{ E.GetStepIndex(), brief(2) }})
		"#
		)
	};
	// Dungeons in the route are held back while Core/Init.lua's switch is off: turned on for the run chosen.
	let run_chosen = run("w.level = 24", RUN, &script("Polestar.dungeonRoute = true; E.ChooseDungeon(389, true)"));
	assert_eq!(run_chosen, json!([2, ["skipped:level:Requires level 25"]]), "the run chosen: the guide waits at Thork, saying why");
	let solo = run("w.level = 24", RUN, &script(""));
	assert_eq!(solo, json!([4, ["na:nil:nil"]]), "no run: on to the raptors");
}

// #1247: Engine.AcceptGate, what an accept's tooltip says the game asks first: the quest's minimum level (and
// whether the character is below it) and the prerequisites not handed in yet, every missing `preAll` by name and
// a `pre` list none of which is done as "A or B". Nothing once the quest is taken; nil for a goal that is no
// accept or an accept with nothing known.
const GATE_GUIDE: &str = r#"
Polestar.RegisterGuide({ id = "test/gate", pack = "test", title = "Gate", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
	{ title = "Thork", goals = {
		{ t = "accept", quest = 872, title = "Supplies for the Crossroads", npc = 3429, npcName = "Thork", pre = { 871 } },
		{ t = "accept", quest = 880, title = "Altered Beings", npc = 3429, npcName = "Thork", minLevel = 14 },
		{ t = "accept", quest = 881, title = "Echeyakee", npc = 3429, npcName = "Thork", minLevel = 10, preAll = { 871, 875 }, pre = { 876, 877 } },
		{ t = "accept", quest = 870, title = "The Forgotten Pools", npc = 3429, npcName = "Thork" },
		{ t = "accept", quest = 869, title = "Raptor Thieves", npc = 3464, npcName = "Gazrog", minLevel = 1 },
	} },
	{ title = "Raptors", goals = {
		{ t = "kill", target = "Sunscale Lashtail", count = 7, quest = 872, oi = 1, map = 1413, x = 45, y = 20 },
	} },
} })
"#;

const GATE_HELPERS: &str = r#"
	E = Polestar.Engine
	function flush() stub.advance(0.25) end
	function gate(s, g)
		local x = E.AcceptGate(s, g)
		if not x then return "nil" end
		return tostring(x.level) .. ":" .. tostring(x.short) .. ":" .. table.concat(x.needs, " | ")
	end
	stub.login()
	Polestar.Set("behavior.autoAccept", false)
	E.SetGuide("test/gate")
	flush()
"#;

#[test]
fn an_accept_s_gate_is_its_minimum_level_and_the_prerequisites_not_handed_in_yet() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}w.titles[875] = \"Bloodshot\"; w.titles[876] = \"Wharfmaster Dizzywig\"; w.titles[877] = \"Ziz Fizziks\""),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: format!(
			"{TEST_PACK}\n{TEST_SOURCE}\n{GATE_GUIDE}\n{GATE_HELPERS}{}",
			r#"
			local w = stub.world
			local r = {}
			r.before = { gate(1, 1), gate(1, 2), gate(1, 3), gate(1, 4), gate(1, 5), gate(2, 1), gate(9, 1) }
			w.setLevel(14); flush()
			w.complete({ 871, 877 }); w.accept(880); flush()
			r.after = { gate(1, 1), gate(1, 2), gate(1, 3) }
			emit(r)
		"#
		),
		..Default::default()
	})
	.remove(0);
	assert_eq!(
		out["before"],
		json!(["nil:false:Disrupt the Attacks", "14:true:", "10:false:Disrupt the Attacks | Bloodshot | Wharfmaster Dizzywig or Ziz Fizziks", "nil", "nil", "nil", "nil",]),
		"level 12: 880 needs 14, 881 its prerequisites; no data, a level of 1, a kill and no step: nil"
	);
	assert_eq!(out["after"], json!(["nil", "14:false:", "10:false:Bloodshot"]), "871 and one of 876/877 handed in, level 14 reached, 880 taken: only Bloodshot is left");
}

// Xaden's case on #1247: Crimson Crate Delivery's guide goal knows neither its level nor that Crocs of the Sky comes
// first; the quest database does, once it is loaded (the gate never loads it).
#[test]
fn an_accept_the_guide_knows_nothing_about_takes_its_level_and_prerequisites_from_the_loaded_quest_database() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/gate", pack = "test", title = "Wetlands", faction = "Horde", minLevel = 26, maxLevel = 30, steps = {
	{ title = "Halloran", goals = {
		{ t = "accept", quest = 98240, title = "Crimson Crate Delivery", npc = 1, npcName = "James Halloran" },
	} },
} })
"#;
	let script = r#"
			local w = stub.world
			local r = { unloaded = gate(1, 1) }
			-- Layout: title, level, minLevel, races, classes, faction, start, finish, startItem, pre.
			AddRecords("quests", {
				[98240] = { "Crimson Crate Delivery", 30, 29, nil, nil, nil, nil, nil, nil, { 98072 } },
				[98072] = { "Crocs of the Sky", 30, 26 },
			})
			Polestar.QuestDB.SetMeta({})
			r.loaded = gate(1, 1)
			w.complete({ 98072 })
			r.done = gate(1, 1)
			emit(r)
		"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}w.level = 28"),
		addons: vec![Addon::name("Polestar")],
		script: format!("{}\n{TEST_PACK}\n{TEST_SOURCE}\n{guide}\n{GATE_HELPERS}{script}", forge_addontest::questdb::ADD_RECORDS_LUA),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["unloaded"], "nil", "not loaded: nothing known, and nothing loaded for it");
	assert_eq!(out["loaded"], "29:true:Crocs of the Sky");
	assert_eq!(out["done"], "29:true:", "Crocs of the Sky handed in: the level is left");
}

// #1531 (Horde Ashenvale): "collect Ursangous's Paw" sat beside "accept The Hunt Continues item 16303", a quest that
// needs The Hunt Begins (6383) first: the accept read "Requires The Hunt Begins first", but the arrow still sent the
// player to kill Ursangous for a paw only that quest wants. The item a quest starts from waits with the quest: it
// is unavailable for the same reason, and applies only while the accept does.
#[test]
fn a_quest_s_starting_item_waits_with_a_quest_that_cannot_be_taken_1531() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Ashenvale", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
	{ title = "Ursangous", goals = {
		{ t = "collect", item = 16303, itemName = "Ursangous's Paw", map = 1413, x = 40, y = 40 },
		{ t = "accept", quest = 23, title = "Ursangous's Paw", item = 16303, pre = { 6383 }, preAll = { 6383 } },
	} },
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let out = run(
		"",
		guide,
		r#"
		stub.fire("QUEST_LOG_UPDATE"); flush()
		emit({ live = E.GetLiveStep(), ursangous = brief(1) })
	"#,
	);
	assert_eq!(out["live"], 2, "the paw is no work while its quest can't be taken: {out}");
	assert!(out["ursangous"][0].as_str().unwrap().starts_with("skipped:pre"), "{out}");
}

// #1724 (Fyurie, 0.3.6, Night Elf Warrior 38): "Engine.lua:6765: table index is nil". When the route moved past a
// step whose quest-starting item (a `collect` with no quest, beside its `accept … item`) waited with a quest that
// can't be taken, the passed-over notice keyed the collect's nil quest and stopped the evaluation. The item speaks
// for the quest it starts: the notice names that quest once.
#[test]
fn moving_past_a_quest_s_starting_item_names_the_quest_it_starts_no_nil_index_1724() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Arathi", faction = "Alliance", minLevel = 30, maxLevel = 40, steps = {
	{ title = "Syndicate", goals = {
		{ t = "collect", item = 3668, itemName = "Assassin's Contract", map = 1413, x = 40, y = 40 },
		{ t = "accept", quest = 522, title = "Assassin's Plot", item = 3668, closedBy = { 95 }, preTitles = { [95] = "Sven's Revenge" } },
	} },
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let out = run(
		"",
		guide,
		r#"
		local w = stub.world
		local events = {}
		Polestar.On("STEP_SKIPPED", function(from, to, skips)
			local quests = {}
			for i, k in ipairs(skips) do quests[i] = tostring(k.quest) .. ":" .. tostring(k.title) .. ":" .. tostring(k.reason) end
			events[#events + 1] = { from = from, to = to, quests = quests }
		end)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		local start = E.GetLiveStep()
		-- Taking the quest that closes it for good: the contract no longer leads anywhere and the route moves on.
		local ok, err = pcall(function() w.accept(95, { 1 }); flush(); flush() end)
		emit({ start = start, ok = ok, err = tostring(err), live = E.GetLiveStep(), events = events })
	"#,
	);
	assert_eq!(out["start"], 1, "{out}");
	assert_eq!(out["ok"], true, "no Lua error: {out}");
	assert_eq!(out["live"], 2, "{out}");
	assert_eq!(out["events"], json!([{ "from": 1, "to": 2, "quests": ["522:Assassin's Plot:closed"] }]), "{out}");
}

// #2670 (Night Elf Druid 15, 0.4.0.1): Darkshore's Moonglade step lists "accept Trial of the Lake" (29, level 16),
// then "collect Shrine Bauble" and "use Shrine Bauble" with no quest of their own. The accept waited for level 16,
// but the arrow sent the druid into the lake for a bauble only that quest can loot. A plain collect or use of an
// item that an accept before it in its step works with (the quest database's handed-over items) waits with that
// quest, as a quest's starting item does (#1531), and comes back with the level-up.
#[test]
fn an_item_a_quest_works_with_waits_with_a_quest_the_character_cannot_take_yet_2670() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Darkshore", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
	{ title = "Trial of the Lake", goals = {
		{ t = "accept", quest = 29, title = "Trial of the Lake", npc = 11802, npcName = "Dendrite Starblaze", minLevel = 16, map = 1413, x = 56, y = 30 },
		{ t = "collect", item = 15877, itemName = "Shrine Bauble", count = 1, map = 1413, x = 54, y = 55 },
		{ t = "use", item = 15877, itemName = "Shrine Bauble", map = 1413, x = 36, y = 41 },
		{ t = "turnin", quest = 29, title = "Trial of the Lake", npc = 11799, npcName = "Tajarri", map = 1413, x = 36, y = 40 },
	} },
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let script = r#"
			local w = stub.world
			-- Layout: title, level, minLevel, races, classes, faction, start, finish, ... field 19: the items it hands over or works with.
			AddRecords("quests", {
				[29] = { "Trial of the Lake", 16, 16, nil, nil, nil, { 11802 }, { 11799 }, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 15877 },
			})
			Polestar.QuestDB.SetMeta({})
			stub.fire("QUEST_LOG_UPDATE"); flush()
			local r = { live = E.GetLiveStep(), lake = brief(1) }
			w.setLevel(16); flush()
			r.liveAt16, r.lakeAt16 = E.GetLiveStep(), brief(1)
			emit(r)
		"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::name("Polestar")],
		script: format!("{}\n{TEST_PACK}\n{TEST_SOURCE}\n{guide}\n{HELPERS}{script}", forge_addontest::questdb::ADD_RECORDS_LUA),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["live"], 2, "nothing in the lake for a level 12 character: {out}");
	let lake = out["lake"].as_array().unwrap();
	assert_eq!(lake[0], "na:nil:nil", "{out}");
	assert_eq!(lake[1], "na:nil:nil", "the bauble waits with Trial of the Lake: {out}");
	assert_eq!(lake[2], "na:nil:nil", "{out}");
	assert_eq!(out["liveAt16"], 1, "level 16: back to Dendrite: {out}");
	assert_eq!(out["lakeAt16"], json!(["active:nil:nil", "active:nil:nil", "active:nil:nil", "active:nil:nil"]), "{out}");
}

// #5352 (Gnome Priest 52, 0.4.4.2): Felwood's Jadefire Glen step opens the Package of Empty Ooze Containers (11912)
// on a row of its own, before A Little Slime Goes a Long Way's (4512) jar rows; the quest is taken in Searing Gorge,
// so the step has no accept for it. A player who never took it was told to use a package they never had. The
// untied use waits with the first later goal of its step whose quest hands the item over.
#[test]
fn an_item_a_quest_hands_over_waits_with_its_later_goal_when_the_quest_was_taken_elsewhere_5352() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Felwood", faction = "Alliance", minLevel = 50, maxLevel = 54, steps = {
	{ title = "Jadefire Glen", goals = {
		{ t = "use", item = 11912, itemName = "Package of Empty Ooze Containers", map = 1413, x = 40, y = 72 },
		{ t = "use", item = 11914, itemName = "Empty Cursed Ooze Jar", quest = 4512, oi = 1, map = 1413, x = 40, y = 72 },
		{ t = "collect", item = 11947, itemName = "Filled Cursed Ooze Jar", count = 6, quest = 4512, oi = 1 },
	} },
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let script = r#"
			AddRecords("quests", {
				[4512] = { "A Little Slime Goes a Long Way", 52, 48, nil, nil, nil, { 9616 }, { 9616 }, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, { 11912, 11914, 11948 } },
			})
			Polestar.QuestDB.SetMeta({})
			stub.fire("QUEST_LOG_UPDATE"); flush()
			local r = { live = E.GetLiveStep(), glen = brief(1) }
			stub.world.onQuest(4512, { 6, 6 }); stub.fire("QUEST_LOG_UPDATE"); flush()
			r.liveOn, r.glenOn = E.GetLiveStep(), brief(1)
			emit(r)
		"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::name("Polestar")],
		script: format!("{}\n{TEST_PACK}\n{TEST_SOURCE}\n{guide}\n{HELPERS}{script}", forge_addontest::questdb::ADD_RECORDS_LUA),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["live"], 2, "nothing in the glen without the quest: {out}");
	assert_eq!(out["glen"][0], "na:nil:nil", "the package waits with A Little Slime Goes a Long Way: {out}");
	assert_eq!(out["liveOn"], 1, "on the quest: the glen: {out}");
	assert_eq!(out["glenOn"][0], "active:nil:nil", "{out}");
}

// #5328 (Gnome Warlock 53, 0.4.4.2): the Alliance Winterspring guide's Gaeriyan step reads "use Videre Elixir", then
// Meet at the Grave's (3912) hand-in. The elixir comes with Meet at the Grave, taken in an earlier step; with that
// accept out of reach the hand-in was passed, but the use stayed and sent the player to Gadgetzan's graveyard with no
// elixir. The use goes with the hand-in.
#[test]
fn an_item_a_quest_hands_over_is_passed_with_its_hand_in_when_the_accept_is_out_of_reach_5328() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Winterspring", faction = "Alliance", minLevel = 10, maxLevel = 20, steps = {
	{ title = "Greta", goals = {
		{ t = "accept", quest = 3912, title = "Meet at the Grave", npc = 9298, npcName = "Donova Snowden", minLevel = 16, map = 1413, x = 56, y = 30 },
	} },
	{ title = "Gaeriyan", goals = {
		{ t = "use", item = 11243, itemName = "Videre Elixir", map = 1413, x = 54, y = 28 },
		{ t = "turnin", quest = 3912, title = "Meet at the Grave", npc = 9299, npcName = "Gaeriyan", map = 1413, x = 54, y = 23 },
	} },
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let script = r#"
			AddRecords("quests", {
				[3912] = { "Meet at the Grave", 16, 16, nil, nil, nil, { 9298 }, { 9299 }, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, { 11136, 11243 } },
			})
			Polestar.QuestDB.SetMeta({})
			stub.fire("QUEST_LOG_UPDATE"); flush()
			emit({ live = E.GetLiveStep(), grave = brief(2) })
		"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::name("Polestar")],
		script: format!("{}\n{TEST_PACK}\n{TEST_SOURCE}\n{guide}\n{HELPERS}{script}", forge_addontest::questdb::ADD_RECORDS_LUA),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["live"], 3, "no trip to the graveyard without Meet at the Grave: {out}");
	assert_ne!(out["grave"][0], json!("active:nil:nil"), "no elixir to drink without Meet at the Grave: {out}");
}

// #5430 (Tauren Shaman 9, 0.4.4.2): Mulgore's Thunderhorn Water Well step collects the Tender Strider Meat with no
// quest of its own; the next step gives it to Kyle for Kyle's Gone Missing! (99411), which uses the meat without
// asking for it. With the meat already given and the quest ready to hand in, the well still asked for meat. An
// untied collect is done once a quest of a later step that uses its item is ready to hand in or handed in.
#[test]
fn an_untied_collect_is_done_once_a_later_step_s_quest_that_uses_the_item_is_ready_5430() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Mulgore", faction = "Horde", minLevel = 5, maxLevel = 12, steps = {
	{ title = "Thunderhorn Water Well", goals = {
		{ t = "collect", item = 287505, itemName = "Tender Strider Meat", count = 1, map = 1413, x = 53, y = 55 },
	} },
	{ title = "Bloodhoof Village", goals = {
		{ t = "use", item = 287505, itemName = "Tender Strider Meat", quest = 99411, oi = 1, map = 1413, x = 47, y = 63 },
		{ t = "turnin", quest = 99411, title = "Kyle's Gone Missing!", npc = 277182, npcName = "Ahab Wheathoof", map = 1413, x = 47, y = 62 },
	} },
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let script = r#"
			AddRecords("quests", {
				[99411] = { "Kyle's Gone Missing!", 7, 5, nil, nil, nil, { 277182 }, { 277182 }, nil, nil, nil, { 1, 277154, 1 }, nil, nil, nil, nil, nil, nil, 287505 },
			})
			Polestar.QuestDB.SetMeta({})
			stub.world.onQuest(99411, { { required = 1, fulfilled = 1 } }); stub.fire("QUEST_LOG_UPDATE"); flush()
			emit({ live = E.GetLiveStep(), well = brief(1) })
		"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.to_string(),
		addons: vec![Addon::name("Polestar")],
		script: format!("{}\n{TEST_PACK}\n{TEST_SOURCE}\n{guide}\n{HELPERS}{script}", forge_addontest::questdb::ADD_RECORDS_LUA),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["well"][0], "done:nil:nil", "Kyle has his meat: {out}");
	assert_eq!(out["live"], 2, "on to Ahab: {out}");
}

// Players' recordings: the game holds a breadcrumb's target back while the breadcrumb is in the log (The Forgotten
// Pools 870 was refused to 12 people while The Barrens Oases 886 was in their log, and offered to 30 who never had
// it). An accept whose breadcrumb (`crumbs`) is in the log, when the guide no longer hands that breadcrumb in (its
// turn-in step skipped), says to hand it in first, as a missing prerequisite in the log does; while the guide still
// hands it in, the accept keeps its place; handed in, it is open.
#[test]
fn an_accept_whose_breadcrumb_is_in_the_log_says_to_hand_the_breadcrumb_in_first() {
	let guide = r#"
	Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Crossroads", faction = "Horde", minLevel = 10, maxLevel = 20, steps = {
		{ title = "Tonga", goals = {
			{ t = "accept", quest = 886, title = "The Barrens Oases", npc = 3448, npcName = "Tonga Runetotem", map = 1413, x = 51, y = 30 },
			{ t = "accept", quest = 870, title = "The Forgotten Pools", npc = 3448, npcName = "Tonga Runetotem", crumbs = { 886 }, preTitles = { [886] = "The Barrens Oases" }, map = 1413, x = 51, y = 30 },
		} },
		{ title = "Back", goals = {
			{ t = "turnin", quest = 886, title = "The Barrens Oases", npc = 3448, npcName = "Tonga Runetotem", map = 1413, x = 51, y = 30 },
		} },
		{ goals = { { t = "level", level = 30 } } },
	} })"#;
	let out = run(
		"",
		guide,
		r#"
			local w = stub.world
			stub.fire("QUEST_LOG_UPDATE"); flush()
			w.accept(886, {}); flush()
			local r = { kept = brief(1) }
			-- The player skips the step that hands 886 in.
			E.Next(); E.Skip(); flush()
			r.skipped = brief(1)
			w.turnIn(886); flush()
			r.handedIn = brief(1)
			emit(r)"#,
	);
	assert_eq!(out["kept"], json!(["done:nil:nil", "active:nil:nil"]), "the guide still hands it in: the accept keeps its place");
	assert_eq!(out["skipped"], json!(["done:nil:nil", "skipped:pre:Hand in “The Barrens Oases” first"]), "held back while the breadcrumb is in the log");
	let after = out["handedIn"][1].as_str().unwrap_or_default();
	assert!(after.ends_with(":nil:nil"), "no mark once it is handed in: {after}");
}

// The Valik rule: Henchman Valik offers Valik (535) only while Krusk's Infiltration (533), its parent, is in the log
// (the compiled accept's `parent`). Infiltration in the log: the accept is open. Handed in: never offered again. Not
// in the log and the guide no longer brings it (the step that takes it was skipped): "Only with … in your quest
// log", with the accept's later goals, and the accept's tooltip names it. A giver's refusal while the guide still
// brings it marks it the same way, a mark that goes once Infiltration is taken.
const KRUSK_VALIK: &str = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Hillsbrad", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
	{ title = "Krusk", goals = { { t = "accept", quest = 533, title = "Infiltration", npc = 2229, npcName = "Krusk", map = 1413, x = 51, y = 30 } } },
	{ title = "Valik", goals = {
		{ t = "accept", quest = 535, title = "Valik", npc = 2333, npcName = "Henchman Valik", parent = 533, preTitles = { [533] = "Infiltration" }, map = 1413, x = 45, y = 20 },
		{ t = "turnin", quest = 535, title = "Valik", npc = 2333, npcName = "Henchman Valik" },
	} },
	{ title = "Back", goals = { { t = "turnin", quest = 533, title = "Infiltration", npc = 2229, npcName = "Krusk" } } },
	{ goals = { { t = "level", level = 30 } } },
} })
"#;

#[test]
fn a_child_quest_is_open_only_while_its_parent_is_in_the_log_closed_once_the_parent_is_handed_in() {
	let titles = "stub.world.titles[533] = \"Infiltration\"; stub.world.titles[535] = \"Valik\"\n";
	let script = "emit({ at = E.GetStepIndex(), valik = brief(2), gate = (function() local g = E.AcceptGate(2, 1); return g and table.concat(g.needs, \" | \") or false end)() })";
	let fresh = run(titles, KRUSK_VALIK, script);
	assert_eq!(fresh["valik"], json!(["pending:nil:nil", "pending:nil:nil"]), "the guide takes Infiltration first: Valik keeps its place");
	assert_eq!(fresh["gate"], "Infiltration in your quest log");
	let carried = run(&format!("{titles}stub.world.onQuest(533, {{}})"), KRUSK_VALIK, script);
	assert_eq!(json!([carried["at"], carried["valik"], carried["gate"]]), json!([2, ["active:nil:nil", "active:nil:nil"], false]));
	let handed = run(&format!("{titles}stub.world.complete({{ 533 }})"), KRUSK_VALIK, script);
	assert_eq!(handed["valik"], json!(["skipped:closed:Only before “Infiltration” is handed in", "skipped:closed:Only before “Infiltration” is handed in"]));
	assert_eq!(handed["gate"], false, "Infiltration handed in: the tooltip asks for nothing it can no longer have");
	let skipped = run(titles, KRUSK_VALIK, "E.Skip(); flush(); emit({ at = E.GetStepIndex(), valik = brief(2) })");
	assert_eq!(skipped["valik"], json!(["skipped:pre:Only with “Infiltration” in your quest log", "skipped:pre:Only with “Infiltration” in your quest log"]));
	assert!(skipped["at"].as_i64().is_some_and(|s| s > 2), "Krusk's step skipped: the guide passes Valik too: {}", skipped["at"]);
}

#[test]
fn a_giver_refusing_a_child_quest_while_its_parent_is_not_in_the_log_marks_it_until_the_parent_is_taken() {
	// The parent's accept comes after Valik here (the route's own business): Valik keeps its place until his window
	// leaves Valik out.
	let guide = KRUSK_VALIK
		.replace("{ title = \"Krusk\", goals = { { t = \"accept\", quest = 533, title = \"Infiltration\", npc = 2229, npcName = \"Krusk\", map = 1413, x = 51, y = 30 } } },\n", "")
		.replace("{ title = \"Back\", goals = {", "{ title = \"Back\", goals = { { t = \"accept\", quest = 533, title = \"Infiltration\", npc = 2229, npcName = \"Krusk\" },");
	let out = run(
		"stub.world.titles[533] = \"Infiltration\"\n",
		&guide,
		r#"
			local w = stub.world
			local r = { before = brief(1) }
			w.gossip(2333, { available = {} }); w.close(); flush()
			r.refused = brief(1)
			w.accept(533, {}); flush()
			r.taken = brief(1)
			emit(r)
		"#,
	);
	assert_eq!(out["before"], json!(["active:nil:nil", "active:nil:nil"]));
	assert_eq!(out["refused"], json!(["skipped:pre:Only with “Infiltration” in your quest log", "skipped:pre:Only with “Infiltration” in your quest log"]));
	assert_eq!(out["taken"], json!(["active:nil:nil", "active:nil:nil"]));
}

// #2318: direct hand-ins have no accept elsewhere to lend them a minimum level. Use the existing cloth
// donation's identity and minimum (7791, level 12), with a controlled map and a manually selected small guide.
const DIRECT_LEVEL_WORLD: &str = r#"
w.race, w.faction, w.class, w.className, w.level = "Human", "Alliance", "PALADIN", "Paladin", 11
w.addMap(1453, { name = "Stormwind City", c = 0, left = 1000, right = -1000, top = 1000, bottom = -3000 })
w.moveTo(1453, 50, 80)
"#;

const DIRECT_LEVEL_GUIDE: &str = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Donation", category = "Lookup", faction = "Alliance", minLevel = 1, maxLevel = 60, steps = {
	{ goals = {
		{ t = "turnin", quest = 7791, title = "A Donation of Wool", direct = true, minLevel = 12, qlvl = 60, npc = 14722, npcName = "Clavicus Knavingham", map = 1453, x = 53.93, y = 81.69 },
	} },
} })
"#;

const DIRECT_LEVEL_SNAPSHOT: &str = r#"
local w = stub.world
local function state()
	local p = E.GetWaypoint()
	return { at = E.GetStepIndex() or false, waypoint = p and (p.stepIndex .. ":" .. p.goalIndex) or false,
		goals = brief(1), wanted = E.WantsQuest("direct", 7791) }
end
stub.fire("QUEST_LOG_UPDATE"); flush()
"#;

#[test]
fn direct_hand_in_waits_for_its_minimum_in_non_leveling_guides_and_reopens_on_level_up_2318() {
	for category in ["Lookup", "Class"] {
		let guide = DIRECT_LEVEL_GUIDE.replace("Lookup", category);
		let out = run(
			DIRECT_LEVEL_WORLD,
			&guide,
			&format!(
				"{DIRECT_LEVEL_SNAPSHOT}{}",
				r#"
				local completed = 0
				Polestar.On("GUIDE_COMPLETED", function() completed = completed + 1 end)
				flush()
				local r = { low = state() }
				w.setLevel(12); flush()
				r.ding, r.completed = state(), completed
				emit(r)
			"#
			),
		);
		assert_eq!(out["low"], json!({ "at": 1, "waypoint": false, "goals": ["skipped:level:Requires level 12"], "wanted": false }), "{category}: wait without an arrow or automation");
		assert_eq!(out["ding"], json!({ "at": 1, "waypoint": "1:1", "goals": ["active:nil:nil"], "wanted": true }), "{category}: the minimum opens the hand-in");
		assert_eq!(out["completed"], 0, "{category}: the waiting guide must not finish");
	}
}

#[test]
fn direct_hand_in_is_passed_in_a_leveling_guide_and_level_up_restores_it_even_after_the_guide_finishes_2318() {
	for later_work in [false, true] {
		let mut guide = DIRECT_LEVEL_GUIDE.replace("Lookup", "Leveling");
		if later_work {
			guide = guide.replace("} })", "\t{ goals = { { t = \"task\", text = \"Other work\" } } },\n} })");
		}
		let out = run(DIRECT_LEVEL_WORLD, &guide, &format!("{DIRECT_LEVEL_SNAPSHOT}local r = {{ low = state() }}; w.setLevel(12); flush(); r.ding = state(); emit(r)"));
		assert_eq!(out["low"], json!({ "at": if later_work { json!(2) } else { json!(false) }, "waypoint": false, "goals": ["na:nil:nil"], "wanted": false }), "later work: {later_work}");
		assert_eq!(out["ding"], json!({ "at": 1, "waypoint": "1:1", "goals": ["active:nil:nil"], "wanted": true }), "later work: {later_work}");
	}
}

fn direct_level_shared_step() -> String {
	DIRECT_LEVEL_GUIDE.replace("direct = true,", "direct = true, optional = true,").replace("\n\t} },", "\n\t\t{ t = \"task\", text = \"Other work\" },\n\t} },")
}

#[test]
fn an_optional_direct_hand_in_in_a_live_shared_step_is_not_wanted_below_its_minimum_2318() {
	let out = run(DIRECT_LEVEL_WORLD, &direct_level_shared_step(), &format!("{DIRECT_LEVEL_SNAPSHOT}local r = {{ low = state() }}; w.setLevel(12); flush(); r.ding = state(); emit(r)"));
	assert_eq!(
		out["low"],
		json!({ "at": 1, "waypoint": false, "goals": ["na:nil:nil", "active:nil:nil"], "wanted": false }),
		"unrelated work keeps the step live, but must not enable the optional hand-in"
	);
	assert_eq!(out["ding"]["at"], 1);
	assert_eq!(out["ding"]["goals"], json!(["active:nil:nil", "active:nil:nil"]));
	assert_eq!(out["ding"]["wanted"], true);
}

#[test]
fn a_real_offer_still_overrides_a_direct_hand_in_minimum_and_the_reward_is_only_taken_once_2318() {
	let out = run(
		&format!("{DIRECT_LEVEL_WORLD}w.repeatable[7791] = true"),
		&direct_level_shared_step(),
		&format!(
			"{DIRECT_LEVEL_SNAPSHOT}{}",
			r#"
			local r = { low = state() }
			-- The client offering it is authoritative even if the recorded minimum is stale.
			w.gossip(14722, { available = { { questID = 7791 } } }); flush()
			r.offered = state()
			w.questProgress(14722, 7791, { completable = true }); flush(); w.close()
			r.rewarded = state()
			stub.advance(5)
			w.gossip(14722, { available = { { questID = 7791 } } }); flush(); w.close()
			w.questProgress(14722, 7791, { completable = true }); flush(); w.close()
			w.setLevel(12); flush()
			r.ding = state()
			r.calls = {}
			for _, c in ipairs(w.calls) do r.calls[#r.calls + 1] = c[1] end
			emit(r)
		"#
		),
	);
	assert_eq!(out["low"]["wanted"], false);
	assert_eq!(out["offered"]["wanted"], true);
	assert_eq!(out["offered"]["goals"][0], "active:nil:nil");
	assert_eq!(out["rewarded"]["goals"][0], "done:nil:nil");
	assert_eq!(out["rewarded"]["wanted"], false);
	assert_eq!(out["ding"]["goals"][0], "done:nil:nil");
	assert_eq!(out["ding"]["wanted"], false);
	assert_eq!(out["calls"], json!(["C_GossipInfo.SelectAvailableQuest", "CompleteQuest", "GetQuestReward"]));
}

#[test]
fn direct_minimum_does_not_reject_a_logged_quest_reopen_done_work_or_gate_an_ordinary_turn_in_2318() {
	let guide = direct_level_shared_step();
	for (name, before, guide, action, status, wanted) in [
		("on log", "w.onQuest(7791, { 1 })", guide.clone(), "", "active:nil:nil", true),
		("completed", "w.complete({ 7791 })", guide.clone(), "", "done:nil:nil", false),
		("checked", "w.level = 12", guide.clone(), "E.ToggleGoal(1, 1); w.setLevel(11); flush()", "done:nil:nil", false),
		("unknown minimum", "", guide.replace("minLevel = 12, ", ""), "", "active:nil:nil", true),
		("ordinary logged turn-in", "w.onQuest(7791, { 1 })", guide.replace("direct = true, ", ""), "", "active:nil:nil", false),
	] {
		let out = run(
			&format!("{DIRECT_LEVEL_WORLD}{before}"),
			&guide,
			&format!("{DIRECT_LEVEL_SNAPSHOT}{action}\nlocal r = {{ low = state(), turnin = E.WantsQuest(\"turnin\", 7791) }}; w.setLevel(12); flush(); r.ding = state(); emit(r)"),
		);
		assert_eq!(out["low"]["goals"][0], status, "{name}");
		assert_eq!(out["ding"]["goals"][0], status, "{name}: level-up preserves state");
		assert_eq!(out["low"]["wanted"], wanted, "{name}");
		assert_eq!(out["ding"]["wanted"], wanted, "{name}: level-up preserves automation");
		if name == "ordinary logged turn-in" {
			assert_eq!(out["turnin"], true, "ordinary accepted quests still hand in");
		}
	}
}

fn direct_window_guide(minimum: u32) -> String {
	direct_level_shared_step().replace("minLevel = 12,", &format!("minLevel = {minimum},")).replace(
		r#"{ t = "task", text = "Other work" }"#,
		r#"{ t = "turnin", quest = 7793, title = "A Donation of Silk", direct = true, optional = true, minLevel = 26, npc = 14722, npcName = "Clavicus Knavingham" },
		{ t = "task", text = "Other work" }"#,
	)
}

// A player at the real Wool minimum (12) can be shown its progress/reward window directly, without a list or
// detail event first. A stale minimum of 13 in the guide must not overrule that server window. Silk is a separate
// quest at the same giver (minimum 26); the Wool window says nothing about its availability.
#[test]
fn direct_progress_and_reward_windows_override_a_stale_minimum_without_an_earlier_list_2318() {
	for minimum in [12, 13] {
		for (window, calls) in [("w.questProgress(14722, 7791, { completable = true })", json!(["CompleteQuest", "GetQuestReward"])), ("w.questComplete(14722, 7791)", json!(["GetQuestReward"]))] {
			let out = run(
				&format!("{DIRECT_LEVEL_WORLD}w.level = 12; w.repeatable[7791] = true"),
				&direct_window_guide(minimum),
				&format!(
					r#"{DIRECT_LEVEL_SNAPSHOT}
						local r = {{ before = E.WantsQuest("direct", 7791) }}
						{window}; flush(); w.close()
						r.status = E.GetStepView(1).goals[1].status
						r.wanted = E.WantsQuest("direct", 7791)
						r.other = {{ E.GetStepView(1).goals[2].status, E.WantsQuest("direct", 7793) }}
						stub.advance(5)
						{window}; flush(); w.close()
						r.calls = {{}}
						for _, c in ipairs(w.calls) do r.calls[#r.calls + 1] = c[1] end
						emit(r)
					"#
				),
			);
			assert_eq!(out["before"], minimum == 12, "minimum {minimum}: no prior offer");
			assert_eq!(out["status"], "done", "minimum {minimum}, {window}");
			assert_eq!(out["wanted"], false, "a completed direct goal must not repeat");
			assert_eq!(out["other"], json!(["na", false]), "only the displayed quest is offered");
			assert_eq!(out["calls"], calls, "minimum {minimum}, {window}: reward only once");
		}
	}
}

#[test]
fn a_direct_progress_window_does_not_complete_missing_items_or_unlock_quests_without_an_id_2318() {
	for (window, offered) in [("w.questProgress(14722, 7791, { completable = false })", true), ("w.questProgress(14722, 0, { completable = true })", false), ("w.questComplete(14722, 0)", false)] {
		let out = run(
			&format!("{DIRECT_LEVEL_WORLD}w.level = 12"),
			&direct_window_guide(13),
			&format!(
				r#"{DIRECT_LEVEL_SNAPSHOT}
					{window}; flush()
					emit({{ wanted = E.WantsQuest("direct", 7791), status = E.GetStepView(1).goals[1].status,
						other = {{ E.GetStepView(1).goals[2].status, E.WantsQuest("direct", 7793) }}, calls = #w.calls }})
				"#
			),
		);
		assert_eq!(out["wanted"], offered, "{window}");
		assert_eq!(out["status"], if offered { "active" } else { "na" }, "{window}");
		assert_eq!(out["other"], json!(["na", false]), "{window}: another quest stays unavailable");
		assert_eq!(out["calls"], 0, "an incomplete or unidentified window cannot be handed in");
	}
}

// #3458 (imp, 0.4.1.1): with Skip grey quests on, Riverglades left Keeping the Light On (95613) out with its
// turn-in, but its "buy 17028 x5" (Holy Candles from Marla Bell) stayed: the step asked for the candles and the bags
// kept them. A `buy` of no quest whose item a quest the guide accepts asks for (the quest database's objectives)
// goes with that quest; a buy no quest here asks for stays.
#[test]
fn a_purchase_for_a_quest_left_out_goes_with_it_3458() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Riverglades", faction = "Horde", minLevel = 40, maxLevel = 50, steps = {
	{ title = "The cathedral", goals = {
		{ t = "accept", quest = 95613, title = "Keeping the Light On", qlvl = 38, npc = 262031, npcName = "Sister Rowland", map = 1413, x = 51, y = 30 },
		{ t = "buy", item = 17028, itemName = "Holy Candle", count = 5, npc = 272437, npcName = "Marla Bell", map = 1413, x = 52, y = 30 },
		{ t = "buy", item = 159, itemName = "Refreshing Spring Water", count = 5, npc = 272437, npcName = "Marla Bell", map = 1413, x = 52, y = 30 },
		{ t = "turnin", quest = 95613, title = "Keeping the Light On", npc = 262031, npcName = "Sister Rowland", map = 1413, x = 51, y = 30 },
	} },
	{ title = "Current", goals = { { t = "accept", quest = 99, title = "Current", qlvl = 50, npc = 3353, npcName = "Giver", map = 1413, x = 52, y = 31 } } },
} })
"#;
	let script = r#"
			local w = stub.world
			-- field 12: the objectives (kind, id, count; kind 2 an item).
			AddRecords("quests", { [95613] = { "Keeping the Light On", 38, 36, nil, nil, nil, { 262031 }, { 262031 }, nil, nil, nil, { 2, 17028, 5 } } })
			Polestar.QuestDB.SetMeta({})
			stub.fire("QUEST_LOG_UPDATE"); flush()
			local function kept() return { candles = E.KeptItems()[17028] ~= nil, water = E.KeptItems()[159] ~= nil } end
			local r = { on = brief(1), keptOn = kept() }
			Polestar.Set("behavior.skipGrey", false); stub.fire("QUEST_LOG_UPDATE"); flush()
			r.off, r.keptOff = brief(1), kept()
			emit(r)
		"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{WORLD}\nw.level = 50"),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), "PolestarDB = { schema = 1, settings = { behavior = { skipGrey = true } } }".into())],
		script: format!("{}\n{TEST_PACK}\n{TEST_SOURCE}\n{guide}\n{HELPERS}{script}", forge_addontest::questdb::ADD_RECORDS_LUA),
		..Default::default()
	})
	.remove(0);
	let status = |k: &str| -> Vec<String> { out[k].as_array().unwrap().iter().map(|v| v.as_str().unwrap().split(':').next().unwrap().to_string()).collect() };
	assert_eq!(status("on"), ["na", "na", "active", "na"], "the candles go with the grey quest, the water stays: {out}");
	assert_eq!(out["keptOn"], json!({ "candles": false, "water": true }), "{out}");
	assert_eq!(status("off")[1], "active", "Skip grey quests off: the candles are back: {out}");
	assert_eq!(out["keptOff"], json!({ "candles": true, "water": true }), "{out}");
}

// #4505 (AbaddonAbatu, 0.4.3.1): Lookup's item guide for the Curio-Adorned Necklace ends on "collect" the reward
// beside the accept and turn-in of Curios of Curiosity (94998), whose chain the player had skipped at its start. The
// accept and turn-in were passed ("pre"), but the plain collect still counted as work: the guide stopped on its last
// step with nothing to do and no arrow. A quest's reward (`rewardOf`, builders.quest) waits with that quest's accept,
// as a quest's starting item does (#1531).
#[test]
fn a_quest_s_reward_waits_with_a_quest_that_cannot_be_taken_4505() {
	let guide = r#"
Polestar.RegisterGuide({ id = "test/xr", pack = "test", title = "Curio-Adorned Necklace", faction = "Horde", minLevel = 10, maxLevel = 30, steps = {
	{ title = "Trainer", goals = { { t = "train", npc = 3353, npcName = "Trainer", map = 1413, x = 52, y = 31 } } },
	{ title = "Curios of Curiosity", goals = {
		{ t = "accept", quest = 94998, title = "Curios of Curiosity", npc = 3429, npcName = "Thork", pre = { 94997 }, preAll = { 94997 }, map = 1413, x = 51, y = 30 },
		{ t = "turnin", quest = 94998, title = "Curios of Curiosity", npc = 3429, npcName = "Thork", map = 1413, x = 51, y = 30 },
		{ t = "collect", item = 279850, itemName = "Curio-Adorned Necklace", count = 1, rewardOf = 94998 },
	} },
} })
"#;
	let out = run(
		"",
		guide,
		r#"
		stub.fire("QUEST_LOG_UPDATE"); flush()
		emit({ curios = brief(2) })
	"#,
	);
	let goals = out["curios"].as_array().unwrap();
	assert!(goals[0].as_str().unwrap().contains(":pre:"), "the accept waits for its prerequisite: {out}");
	assert!(goals[2].as_str().unwrap().contains(":pre:"), "the reward waits with it, for the same reason: {out}");
}
