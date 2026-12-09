//! Party sync by step identity and "sync to my guide" (Quests/Party.lua) with a real guide compiled from DSL
//! and the whole addon, against the fake client and party (tests/lua/stub_party.lua). The guide has a
//! Warrior-only step between two shared ones: a Warrior and a Mage on the same shared step are in sync, one a
//! real step ahead is "1 step ahead", whatever their numbers; a member who sends only the 0.3.5 "1P|" line is
//! still placed. A member's "sync to my guide" is a prompt the player accepts (the guide moves to their step,
//! opening it in a tab when needed; earlier ticks and skips stay, and one undo takes the sync back) or
//! declines (nothing changes), from party members only, once per 30 s each way, with what the move passes.
//! With the gamepad interface the prompt is Polestar's own dialog (W.Modal), which waits to be taken.

use forge_addontest::dsl::{compile_with, fixture_data, write_our_test_pack};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const GUIDE: &str = r#"guide forever/alliance/human/01-northshire
title Northshire Valley
faction Alliance
race Human
levels 1-6
zone Elwynn Forest

step Deputy Willem
  accept 783

step Marshal McBride
  turnin 783
  accept 7

step Warriors see Llane
  only Warrior
  keep safety a stop of its own in this test (a step of places only is a via since #4467)
  goto 50.2,42.3 "Llane Beshere"

step Kobolds
  kill 6 x10 quest 7.1

step Back to the abbey
  turnin 7

step Goldshire
  keep safety a stop of its own in this test
  goto 42.1,65.9 "Goldshire"

step Westfall
  keep safety a stop of its own in this test (ticking Goldshire ahead is then no end of the guide)
  goto 50.0,80.0 "Westfall"
"#;

const OTHER: &str = r#"guide forever/alliance/human/01-elsewhere
title Elsewhere
faction Alliance
race Human
levels 1-6
zone Elwynn Forest

step Somewhere
  keep safety a stop of its own in this test
  goto 40.0,40.0 "Somewhere"
"#;

// Another guide whose step kills the same kobolds for the same quest.
const ALONG: &str = r#"guide forever/alliance/human/01-along
title Along
faction Alliance
race Human
levels 1-6
zone Elwynn Forest

step Marshal McBride
  accept 7

step Kobolds too
  kill 6 x10 quest 7.1
"#;

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 1415, left = 1535.4166, right = -1941.6666, top = 1300.0, bottom = -1060.4166 })
w.moveTo(1429, 48.5, 42.5)"#;

const MAGE: &str = r#"
stub.world.class, stub.world.className, stub.world.classID = "MAGE", "Mage", 8"#;

// Logged in on the guide, Ana (in the party, heard running Polestar) of class `ANA_CLASS`.
const SETUP: &str = r#"
stub.login()
stub.advance(0.5)
local w, p, P, E = stub.world, stub.party, Polestar.Party, Polestar.Engine
local G = "forever/alliance/human/01-northshire"
E.SetGuide(G)
stub.advance(0.5)
local function at(i) return P.StepKey(Polestar.Guides.Get(G), i) .. "|" .. G end
local function pos1(i, version)
	local m = P.MyPos()
	return "1P|" .. i .. "|0.3.5|" .. m.pack .. "|" .. (version or m.packVersion) .. "|" .. G
end
local function line() return P.StepLine() or false end
-- What went out of the sync request's own ("2G|", "2A|"): snapshots, hellos
-- and positions go out on timers of their own.
local function texts(all)
	local out = {}
	for _, s in ipairs(p.sent) do
		if all or s.text:match("^2[AG]|") then out[#out + 1] = s.text end
	end
	return out
end
local function skipped()
	local out = {}
	for s in pairs(Polestar.CharState().skipped[G] or {}) do out[#out + 1] = s end
	table.sort(out)
	return out
end
local function prompt()
	local last = stub.popups[#stub.popups]
	return last and last.which == "POLESTAR_PARTY_SYNC" and last or nil
end
local dialog = function() return StaticPopupDialogs.POLESTAR_PARTY_SYNC end
p.join("Ana")
p.set("Ana", { class = ANA_CLASS, classID = ANA_ID, race = "Human", raceID = 1 })
stub.advance(1)
p.receive("Ana-TestRealm", "1Y|0.3.6")
stub.advance(1)
"#;

// Quest 783 taken and handed in, quest 7 taken: a Warrior's live step is the Warrior-only one, a Mage's the
// kobolds.
const TO_KOBOLDS: &str = r#"
w.accept(783, {}, "A Threat Within")
stub.advance(0.5)
w.turnIn(783)
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(1)
"#;

fn run(before: &str, ana: (&str, u32), script: &str) -> Vec<Value> {
	run_stubs(before, ana, script, vec!["stub_world.lua", "stub_party.lua"])
}

fn run_stubs(before: &str, ana: (&str, u32), script: &str, stubs: Vec<&'static str>) -> Vec<Value> {
	let data = fixture_data();
	let r = compile_with(&[("northshire.guide", GUIDE), ("elsewhere.guide", OTHER), ("along.guide", ALONG)], &data, None);
	let errors: Vec<String> = r.diag.errors().into_iter().map(forge_guide::diag::format).collect();
	assert_eq!(errors, Vec::<String>::new());
	let pack = write_our_test_pack(&r.guides);
	let lines: Vec<String> = pack.scripts.iter().map(|f| format!("assert(loadfile({}))(\"Polestar_Guides\", ns)", serde_json::to_string(f).unwrap())).collect();
	let loads = format!("do local ns = {{}}\n{}\nend", lines.join("\n"));
	let setup = SETUP.replace("ANA_CLASS", &format!("{:?}", ana.0)).replace("ANA_ID", &ana.1.to_string());
	emitted(&RunAddon { stubs, before: format!("{WORLD}\n{before}"), addons: vec![Addon::name("Polestar")], script: format!("{loads}\n{setup}\n{script}"), ..Default::default() })
}

const MAGE_ANA: (&str, u32) = ("MAGE", 8);
const WARRIOR_ANA: (&str, u32) = ("WARRIOR", 1);

#[test]
fn sync_a_warrior_on_his_own_step_and_a_mage_on_the_next_shared_one_are_on_the_same_step() {
	let out = run(
		"",
		MAGE_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
emit(E.GetLiveStep())
p.receive("Ana-TestRealm", pos1(4)); p.receive("Ana-TestRealm", "2P|" .. at(4))
emit(line())
p.receive("Ana-TestRealm", pos1(5)); p.receive("Ana-TestRealm", "2P|" .. at(5))
emit(line())
-- Another pack version: its number means nothing here, the step's key still finds it.
p.receive("Ana-TestRealm", pos1(9, "999")); p.receive("Ana-TestRealm", "2P|" .. at(4))
emit(line())
p.receive("Ana-TestRealm", pos1(9, "999"))
emit(line())
-- A 0.3.5 member: "1P|" alone, by its number on the same pack version, still counting shared steps only.
p.receive("Ana-TestRealm", pos1(4))
emit(line())
p.receive("Ana-TestRealm", pos1(5))
emit(line())"#
		),
	);
	assert_eq!(out[0], 3, "the Warrior's live step is his own (Llane)");
	assert_eq!(out[1], "With Ana", "the Mage on the kobolds: the Warrior-only step between them does not count");
	assert_eq!(out[2], "Ana: 1 step ahead", "a real step ahead");
	assert_eq!(out[3], "With Ana", "matched by its key across pack versions");
	assert_eq!(out[4], false, "another pack version and no key: not placed");
	assert_eq!(out[5], "With Ana", "0.3.5 member");
	assert_eq!(out[6], "Ana: 1 step ahead", "0.3.5 member a step ahead");
}

#[test]
fn sync_a_mage_sees_a_warrior_on_his_own_step_as_on_hers_and_one_shared_step_back_as_behind() {
	let out = run(
		MAGE,
		WARRIOR_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
emit(E.GetLiveStep())
p.receive("Ana-TestRealm", pos1(3)); p.receive("Ana-TestRealm", "2P|" .. at(3))
emit(line())
p.receive("Ana-TestRealm", pos1(2)); p.receive("Ana-TestRealm", "2P|" .. at(2))
emit(line())
p.receive("Ana-TestRealm", pos1(5)); p.receive("Ana-TestRealm", "2P|" .. at(5))
emit(line())
-- Her request for her Warrior-only step: the Mage is there already, no prompt.
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. at(3))
emit({ prompt = prompt() ~= nil, sent = texts() })"#
		),
	);
	assert_eq!(out[0], 4, "the Mage has no Llane step: on the kobolds");
	assert_eq!(out[1], "With Ana");
	assert_eq!(out[2], "Ana: 1 step behind", "one shared step back, not two");
	assert_eq!(out[3], "Ana: 1 step ahead");
	assert_eq!(out[4], json!({ "prompt": false, "sent": ["2A|="] }));
}

// #2897 (NoOneYouKnow): players on one quest read different step numbers (classes and races have steps of their
// own) and took it for the guides being out of sync. A member whose live step, on another guide, holds the quest
// work your live step still has open is "With Ana", like one on your step; one on another guide's other work
// is still on "other guide".
#[test]
fn sync_a_member_on_another_guide_with_the_same_quest_work_is_with_you_2897() {
	let out = run(
		MAGE,
		WARRIOR_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
local function on(guide, i)
	local m = P.MyPos()
	p.receive("Ana-TestRealm", "1P|" .. i .. "|0.3.5|" .. m.pack .. "|" .. m.packVersion .. "|" .. guide)
	p.receive("Ana-TestRealm", "2P|" .. P.StepKey(Polestar.Guides.Get(guide), i) .. "|" .. guide)
end
emit(E.GetLiveStep())
on("forever/alliance/human/01-along", 2)
emit(line())
on("forever/alliance/human/01-elsewhere", 1)
emit(line())"#
		),
	);
	assert_eq!(out[0], 4, "the Mage on the kobolds");
	assert_eq!(out[1], "With Ana", "the same kobolds for the same quest, on her guide");
	assert_eq!(out[2], "Ana: other guide");
}

#[test]
fn sync_your_place_goes_out_by_number_for_old_clients_and_by_step_key_after_it() {
	let out = run(
		"",
		MAGE_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
Polestar.Set("party.share", true)
p.sent = {}
p.receive("Ana-TestRealm", "1H|0.3.5")
stub.advance(8)
local pos = {}
for _, t in ipairs(texts(true)) do if t:match("^[12]P|") then pos[#pos + 1] = t end end
emit(pos)
emit(at(3))
-- What a 0.3.5 client makes of the new lines: nothing (each of its decoders drops them).
local function drops(t) return P.Decode(t) == nil and P.DecodePos(t) == nil and P.DecodeUnit(t) == nil and P.DecodeHello(t) == nil end
emit({ drops("2P|" .. at(3)), drops("2G|" .. at(3)), drops("2A|y"), drops("2K|0|w7"), drops("2X|s") })"#
		),
	);
	let pos = out[0].as_array().unwrap();
	assert!(pos.len() >= 2, "{pos:?}");
	assert!(pos[0].as_str().unwrap().starts_with("1P|3|"), "{pos:?}");
	assert_eq!(pos[1], format!("2P|{}", out[1].as_str().unwrap()), "right after the number, the step's key");
	assert_eq!(out[2], json!([true, true, true, true, true]));
}

#[test]
fn sync_accepted_moves_to_her_step_keeps_your_class_step_ticks_and_skips_and_one_undo_takes_it_back() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
-- Both quests taken, 783 not handed in yet: the live step is its hand-in.
w.accept(783, {}, "A Threat Within")
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(1)
-- Your own doing first: the abbey hand-in skipped, Goldshire's goto ticked.
E.Goto(5)
E.Skip()
E.ToggleGoal(6, 1)
stub.advance(0.5)
local before = { live = E.GetLiveStep(), skipped = skipped(), ticked = E.GoalDone(6, 1) }
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. at(4))
local pr = prompt()
emit({ before = before, prompt = pr and pr.args[1] or false, live = E.GetLiveStep(), sent = #texts() })
dialog().OnAccept(nil, pr.args[3])
stub.advance(0.5)
emit({ live = E.GetLiveStep(), skipped = skipped(), ticked = E.GoalDone(6, 1), sent = texts() })
E.Unskip(2)
stub.advance(0.5)
emit({ live = E.GetLiveStep(), skipped = skipped(), ticked = E.GoalDone(6, 1) })"#,
	);
	let before = &out[0]["before"];
	assert_eq!(before, &json!({ "live": 2, "skipped": [5], "ticked": true }));
	let prompt = out[0]["prompt"].as_str().unwrap();
	assert!(prompt.starts_with("Ana asks you to sync to their guide."), "{prompt}");
	assert!(prompt.contains("Their step: Kobolds"), "{prompt}");
	assert!(prompt.ends_with("Ana is past these, which you haven't done: \u{201c}A Threat Within\u{201d}"), "quest 7, in your log, is not left behind: {prompt}");
	assert!(!prompt.contains("switch"), "same guide: no tab switch: {prompt}");
	assert_eq!(out[0]["live"], 2, "nothing moves before the answer");
	assert_eq!(out[0]["sent"], 0, "never accepted for you");
	assert_eq!(out[1], json!({ "live": 3, "skipped": [2, 5], "ticked": true, "sent": ["2A|y"] }), "the hand-in skipped; Llane, a Warrior's own step the Mage never had, stays yours and is live");
	assert_eq!(out[2], json!({ "live": 2, "skipped": [5], "ticked": true }), "the undo takes back the sync's skips, not yours");
}

#[test]
fn sync_a_mage_accepting_a_warrior_s_request_lands_on_his_step() {
	let out = run(
		MAGE,
		WARRIOR_ANA,
		r#"
w.accept(783, {}, "A Threat Within")
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(1)
p.receive("Ana-TestRealm", "2G|" .. at(4))
dialog().OnAccept(nil, prompt().args[3])
stub.advance(0.5)
emit({ live = E.GetLiveStep(), skipped = skipped() })"#,
	);
	assert_eq!(out[0], json!({ "live": 4, "skipped": [2] }));
}

#[test]
fn sync_with_the_gamepad_interface_asks_in_polestar_s_own_dialog_which_waits_to_be_taken() {
	let out = run_stubs(
		"\nEnum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }\nC_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }",
		MAGE_ANA,
		r#"
local W, GP = Polestar.Widgets, Polestar.Gamepad
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. at(4))
local f = _G.PolestarModal
emit({ gamepad = Polestar.GamepadUI(), popup = prompt() ~= nil, shown = W.ModalShown(), text = f.Box.Text:GetText(), focused = GP.Focused(f.Box) ~= nil, sent = texts() })
-- The player takes it, then B: declined.
emit({ GP.TakeWaiting(), GP.Focused(f.Box) ~= nil })
stub.press("PAD2")
stub.advance(0.5)
emit({ shown = W.ModalShown(), live = E.GetLiveStep(), sent = texts() })
-- Another request, accepted.
stub.advance(31)
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. at(4))
f.Box.Action:Click()
stub.advance(0.5)
emit({ live = E.GetLiveStep(), sent = texts() })"#,
		vec!["stub_world.lua", "stub_party.lua", "stub_gamepad.lua"],
	);
	assert_eq!(out[0]["gamepad"], true);
	assert_eq!(out[0]["popup"], false, "the game's popups belong to the gamepad interface's focus");
	assert_eq!(out[0]["shown"], true);
	assert!(out[0]["text"].as_str().unwrap().starts_with("Ana asks you to sync to their guide."), "{}", out[0]);
	assert_eq!(out[0]["focused"], false, "it showed on its own: it waits for the player to take the gamepad");
	assert_eq!(out[0]["sent"], json!({}), "never answered for you"); // nothing sent (Lua encodes an empty list as {})
	assert_eq!(out[1], json!([true, true]));
	assert_eq!(out[2], json!({ "shown": false, "live": 1, "sent": ["2A|n"] }));
	assert_eq!(out[3], json!({ "live": 3, "sent": ["2A|y"] }), "accepted: up to her step, Llane (your Warrior step) kept");
}

#[test]
fn sync_declined_changes_nothing_and_requests_are_rate_limited_and_party_only() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. at(4))
p.receive("Ana-TestRealm", "2G|" .. at(5))
local shown = #stub.popups
dialog().OnCancel(nil, prompt().args[3], "clicked")
stub.advance(0.5)
emit({ shown = shown, live = E.GetLiveStep(), skipped = #skipped(), sent = texts() })
-- Not in the party: never heard.
p.receive("Zed-TestRealm", "2G|" .. at(4))
p.receive("Ana-TestRealm", "2G|" .. at(4), "WHISPER")
emit(#stub.popups)
stub.advance(30)
p.receive("Ana-TestRealm", "2G|" .. at(4))
emit(#stub.popups)
-- The old prompt's buttons no longer answer for the new request.
p.sent = {}
emit({ P.AcceptSync({}), #texts() })"#,
	);
	assert_eq!(out[0], json!({ "shown": 1, "live": 1, "skipped": 0, "sent": ["2A|n"] }), "the second request within 30 s is ignored");
	assert_eq!(out[1], 1, "a sender outside the party, or off the party channel, is ignored");
	assert_eq!(out[2], 2, "30 s later she may ask again");
	assert_eq!(out[3], json!([false, 0]));
}

#[test]
fn sync_on_another_guide_switches_tab_and_notes_what_you_did_already() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
w.complete({ 783 })
E.SetGuide("forever/alliance/human/01-elsewhere")
stub.advance(0.5)
p.receive("Ana-TestRealm", "2G|" .. at(1))
local pr = prompt()
emit(pr.args[1])
dialog().OnAccept(nil, pr.args[3])
stub.advance(0.5)
emit({ guide = E.GetGuide().id, live = E.GetLiveStep() })"#,
	);
	let prompt = out[0].as_str().unwrap();
	assert!(prompt.contains("You'll switch to Northshire Valley."), "{prompt}");
	assert!(prompt.contains("You've done these already, so your guide passes them: \u{201c}A Threat Within\u{201d}"), "{prompt}");
	assert_eq!(out[1], json!({ "guide": "forever/alliance/human/01-northshire", "live": 2 }), "on her step's guide, past the accept done already");
}

#[test]
fn sync_asking_goes_to_the_party_once_per_30_seconds_and_says_who_answered() {
	let out = run(
		"",
		MAGE_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
p.join("Ben")
stub.advance(1)
p.sent = {}
stub.messages = {}
local first = P.RequestSync()
local again = P.RequestSync()
emit({ first, again, texts(), at(3) })
p.receive("Ana-TestRealm", "2A|y")
p.receive("Ana-TestRealm", "2A|n")
p.receive("Ben-TestRealm", "2A|n")
emit(stub.messages)"#
		),
	);
	assert_eq!(out[0][0], true);
	assert_eq!(out[0][1], false, "a second ask within 30 s does not go out");
	assert_eq!(out[0][2], json!([format!("2G|{}", out[0][3].as_str().unwrap())]));
	let said: Vec<&str> = out[1].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert_eq!(said.len(), 3, "Ana's second answer and Ben's (he was not asked: not heard running Polestar then) say nothing: {said:?}");
	assert!(said[0].contains("Asked your party to sync to your step."), "{said:?}");
	assert!(said[1].contains("You asked a moment ago: wait 30 seconds."), "{said:?}");
	assert!(said[2].contains("Ana synced to your guide."), "{said:?}");
}

// #4787: a guide Polestar builds for one character (a dungeon's pick-up run, a Lookup guide, Free mode:
// "lookup/<kind>/<id>") is not in the others' copies, and theirs would hold other steps. Asking the party to
// sync to it sends nothing and says why, instead of every member answering that they can't.
#[test]
fn sync_asking_from_a_guide_built_for_your_character_sends_nothing_and_says_why_4787() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
local ok, err = Polestar.RegisterGuide({
	id = "lookup/pickup/test-stronghold", pack = "lookup", title = "Test Stronghold", category = "Lookup",
	author = "Polestar", version = 1, lookup = { kind = "pickup", id = "test-stronghold" },
	steps = { { title = "Somewhere", goals = { { t = "goto", text = "Somewhere", map = 1429, x = 40.0, y = 40.0 } } } },
})
emit({ ok, err or false })
E.SetGuide("lookup/pickup/test-stronghold")
stub.advance(0.5)
emit(P.MyPos().guide)
p.sent = {}
stub.messages = {}
emit({ P.RequestSync(), #texts(), stub.messages })
-- A guide of a pack still asks.
E.SetGuide(G)
stub.advance(31)
p.sent = {}
emit({ P.RequestSync(), #texts() })"#,
	);
	assert_eq!(out[0], json!([true, false]), "the built guide registers");
	assert_eq!(out[1], "lookup/pickup/test-stronghold");
	assert_eq!(out[2][0], false, "no request goes out");
	assert_eq!(out[2][1], 0, "nothing sent");
	let said: Vec<&str> = out[2][2].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert_eq!(said.len(), 1, "{said:?}");
	assert!(said[0].contains("built for your character"), "{said:?}");
	assert_eq!(out[3], json!([true, 1]), "a pack's guide still sends its request");
}

// A guide pack converted again or by another player (a converter's ids end in a hash of its own): the member's
// guide id is one you do not have, the same pack and path once the hash is gone, and its steps are yours. Matched by
// the step's key, it is your guide ("1 step ahead", their sync request offered), not "other guide"; with a step you
// do not have it is still another guide. Step keys are hashes of goals, so other guides share them: another pack's
// guide of the same name, another guide's id, a date ("-20261128") rather than a hash, and an installed guide of
// your guide's title in another pack sharing a step are never yours.
#[test]
fn sync_another_build_of_your_guide_with_another_id_is_your_guide() {
	let out = run(
		MAGE,
		WARRIOR_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
local TWIN = G .. "-1a2b3c4d"
local function on(guide, key)
	local m = P.MyPos()
	p.receive("Ana-TestRealm", "1P|5|0.4.3|other-pack|1|" .. guide)
	p.receive("Ana-TestRealm", "2P|" .. key .. "|" .. guide)
end
local g = Polestar.Guides.Get(G)
on(TWIN, P.StepKey(g, 5))
emit(line())
local row
for _, r in ipairs(P.Roster()) do if r.name == "Ana" then row = { r.otherGuide or false, r.step or false } end end
emit(row)
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. P.StepKey(g, 5) .. "|" .. TWIN)
emit(prompt() ~= nil)
on(TWIN, "nosuchstep")
emit(line())
local k5 = P.StepKey(g, 5)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "copy", format = 1, title = "Copy", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "copy/01-northshire", pack = "copy", title = g.title, minLevel = 1, maxLevel = 6, steps = { g.steps[5] } })
local copy = Polestar.Guides.Get("copy/01-northshire")
emit({ copy ~= nil and copy.title == g.title and P.StepAt(copy, k5) ~= nil })
emit({ P.SameGuide(g, TWIN, k5), P.SameGuide(g, G, nil), P.SameGuide(g, "forever/alliance/human/01-elsewhere-1a2b3c4d", k5),
	P.SameGuide(g, "other-pack/01-northshire-1a2b3c4d", k5), P.SameGuide(g, G .. "-20261128", k5), P.SameGuide(g, "copy/01-northshire", k5) })"#
		),
	);
	assert_eq!(out[0], "Ana: 1 step ahead", "her step found in your copy");
	assert_eq!(out[1], json!([false, "Back to the abbey"]), "the panel places her on your guide");
	assert_eq!(out[2], true, "her sync request is offered");
	assert_eq!(out[3], "Ana: other guide", "a step you do not have");
	assert_eq!(out[4], json!([true]), "the copy has your title and shares the step");
	assert_eq!(out[5], json!([true, true, false, false, false, false]));
}

#[test]
fn sync_step_keys_of_a_guide_planned_for_the_character_are_its_registered_steps() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
local Gs = Polestar.Guides
local base = Gs.Get(G)
-- The Engine's plan for a character (Own.rebuilt): step 2 without its accept
-- of quest 7, a feeder step after it, the Warrior step left out.
local function copy(step, drop)
	local c = {}
	for k, v in pairs(step) do c[k] = v end
	c.goals = {}
	for _, goal in ipairs(step.goals) do
		if goal.quest ~= drop then c.goals[#c.goals + 1] = goal end
	end
	return c
end
local g2 = {}
for k, v in pairs(base) do if k ~= "steps" and k ~= "stepsSrc" then g2[k] = v end end
local s = base.steps
local feeder = { title = "Feeder", goals = { { t = "accept", quest = 9999 } }, feeder = "x", feederStep = 1 }
g2.steps = { s[1], copy(s[2], 7), feeder, s[4], s[5], s[6] }
g2.fromBase, g2.base = { [1] = 1, [2] = 2, [4] = 4, [5] = 5, [6] = 6 }, base
Gs.Replace(G, g2)
local k = function(i) return P.StepKey(base, i) end
emit({
	trimmed = P.StepKey(g2, 2) == k(2),
	own = P.StepKey(g2, 4) == k(4),
	left_out = P.StepAt(g2, k(3)),
	feeder = P.StepKey(g2, 3):match("%.f1$") ~= nil,
	offer = P.SyncOffer({ key = k(2), guide = G }) ~= nil,
})
-- On the feeder step, the party is told the registered step after it.
E.GetGuide = function() return g2 end
E.GetLiveStep = function() return 3 end
local m = P.MyPos()
emit({ m.step, m.key == k(4), m.hint })"#,
	);
	assert_eq!(
		out[0],
		json!({ "trimmed": true, "own": true, "left_out": 4, "feeder": true, "offer": true }),
		"a step the plan trimmed keeps its registered key, so another character's request finds it; a step left out is found at the next kept one"
	);
	assert_eq!(out[1], json!([3, true, "2K|0|w7"]), "no other plan has the feeder step");
}

#[test]
fn sync_a_request_you_cannot_follow_says_why_before_its_no() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
local function sent()
	local out = {}
	for _, s in ipairs(p.sent) do
		if s.text:match("^2[AXG]|") then out[#out + 1] = s.text end
	end
	return out
end
Polestar.version = "0.4.4"
p.sent, stub.messages = {}, {}
p.receive("Ana-TestRealm", "2G|1a2b3c|forever/alliance/human/01-nowhere")
emit({ sent = sent(), said = stub.messages[#stub.messages] or false })
stub.advance(31)
p.sent, stub.messages = {}, {}
p.receive("Ana-TestRealm", "2G|1a2b3c|" .. G)
emit({ sent = sent(), said = stub.messages[#stub.messages] or false })"#,
	);
	assert_eq!(out[0]["sent"], json!(["2X|g", "2A|x"]));
	let said = out[0]["said"].as_str().unwrap();
	assert!(said.contains("Ana asked you to sync to their guide (forever/alliance/human/01-nowhere), but you don't have it, or its guide pack is off."), "{said}");
	assert!(said.contains("They run Polestar 0.3.6; you run 0.4.4."), "her hello's version: {said}");
	assert_eq!(out[1]["sent"], json!(["2X|s", "2A|x"]));
	let said = out[1]["said"].as_str().unwrap();
	assert!(said.contains("Ana asked you to sync to their guide, but your copy of it lacks their step."), "{said}");
}

#[test]
fn sync_asking_says_why_a_member_cannot_follow_and_an_older_one_s_no_stays_as_it_was() {
	let out = run(
		"",
		MAGE_ANA,
		&format!(
			"{TO_KOBOLDS}{}",
			r#"
Polestar.version = "0.3.6"
p.join("Ben")
stub.advance(1)
p.receive("Ben-TestRealm", "1Y|0.3.6")
stub.advance(1)
stub.messages = {}
P.RequestSync()
p.receive("Ana-TestRealm", "2X|s")
p.receive("Ana-TestRealm", "2A|x")
p.receive("Ben-TestRealm", "2A|x")
emit(stub.messages)"#
		),
	);
	let said: Vec<&str> = out[0].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert_eq!(said.len(), 3, "{said:?}");
	assert!(said[1].contains("Ana can't sync: their copy of your guide lacks your step."), "{said:?}");
	assert!(!said[1].contains("They run Polestar"), "the same version: no note: {said:?}");
	assert!(said[2].contains("Ben can't sync: your guide isn't for their character, or their copy lacks your step."), "no reason heard: {said:?}");
}

#[test]
fn sync_a_member_on_another_version_of_the_guide_is_found_by_the_quests_of_her_step() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
local g = Polestar.Guides.Get(G)
emit({ P.EncodeHint(g, 4), P.EncodeHint(g, 3), P.EncodeHint(g, 6) or false })
-- Ana's copy is another version: her Kobolds step's key is not in yours.
p.receive("Ana-TestRealm", "1P|7|0.4.3|" .. P.MyPos().pack .. "|0|" .. G)
p.receive("Ana-TestRealm", "2K|0|w7")
p.receive("Ana-TestRealm", "2P|deadbeef|" .. G)
emit(line())
emit(P.Debug())
p.sent = {}
p.receive("Ana-TestRealm", "2K|0|w7")
p.receive("Ana-TestRealm", "2G|deadbeef|" .. G)
local pr = prompt()
emit(pr and pr.args[1] or false)
dialog().OnCancel(nil, pr.args[3], "clicked")
-- An older client sends no hint: a key not in your copy can't be followed.
stub.advance(31)
p.sent = {}
p.receive("Ana-TestRealm", "2G|deadbeef|" .. G)
emit(texts())"#,
	);
	assert_eq!(out[0], json!(["2K|0|w7", "2K|1|w7", false]), "a step without quest work hints the next one with how far; none near the end: none");
	assert!(out[1].as_str().unwrap().contains("Ana: 2 steps ahead"), "placed on your Kobolds step, the Warrior step not counted: {}", out[1]);
	let debug: Vec<&str> = out[2].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert!(debug.iter().any(|l| l.contains("spoke Polestar true, version 0.4.3, guide forever/alliance/human/01-northshire key deadbeef, your step 4 by its quests")), "{debug:?}");
	let prompt = out[3].as_str().unwrap();
	assert!(prompt.contains("Their step: Kobolds"), "{prompt}");
	assert!(prompt.contains("Your copy of the guide differs from theirs: this is your step with the same quests."), "{prompt}");
	assert_eq!(out[4], json!(["2A|x"]));
}

#[test]
fn sync_with_nobody_heard_yet_says_hello_again_once_per_30_seconds() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
-- A new party where Ben missed our hello (a loading screen when it went out).
p.disband()
p.join("Ben")
stub.advance(8)
p.sent, stub.messages = {}, {}
local first, again = P.RequestSync(), P.RequestSync()
local sent = {}
for _, s in ipairs(p.sent) do sent[#sent + 1] = s.text end
emit({ first, again, sent, stub.messages })
p.receive("Ben-TestRealm", "1Y|0.4.4")
emit(P.RequestSync())"#,
	);
	assert_eq!(out[0][0], false);
	assert_eq!(out[0][1], false);
	let sent = out[0][2].as_array().unwrap();
	assert_eq!(sent.len(), 1, "one hello, not one per press: {sent:?}");
	assert!(sent[0].as_str().unwrap().starts_with("1H|"), "{sent:?}");
	let said: Vec<&str> = out[0][3].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert!(said.iter().any(|s| s.contains("Asked your party again: try once more in a few seconds.")), "{said:?}");
	assert_eq!(out[1], true, "Ben answered: the sync goes out");
}

#[test]
fn sync_leaving_the_party_with_a_request_open_closes_it_without_an_error() {
	for gamepad in [false, true] {
		let before = if gamepad { "\nEnum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }\nC_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }" } else { "" };
		let stubs = if gamepad { vec!["stub_world.lua", "stub_party.lua", "stub_gamepad.lua"] } else { vec!["stub_world.lua", "stub_party.lua"] };
		let out = run_stubs(
			before,
			MAGE_ANA,
			r#"
p.receive("Ana-TestRealm", "2G|" .. at(4))
local open = prompt() ~= nil or Polestar.Widgets.ModalShown()
local ok, err = pcall(p.disband)
stub.advance(1)
emit({ open = open, ok = ok, err = tostring(err), modal = Polestar.Widgets.ModalShown() })"#,
			stubs,
		);
		assert_eq!(out[0], json!({ "open": true, "ok": true, "err": "nil", "modal": false }), "gamepad {gamepad}");
	}
}

#[test]
fn sync_your_place_carries_its_quest_hint_only_when_a_member_may_have_another_copy() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
Polestar.Set("party.share", true)
-- No group hold: her place must not keep your step where it is.
Polestar.Set("party.waitForGroup", false)
-- Your release is Ana's (her answer said 0.3.6).
Polestar.version = "0.3.6"
-- Her answer's snapshot (3-6 s after it) out of the way: it sends your place again, as a member new to
-- the party needs.
stub.advance(6)
local function place()
	local out = {}
	for _, s in ipairs(p.sent) do if s.text:match("^2[KP]|") or s.text:match("^1P|") then out[#out + 1] = s.text:sub(1, 3) end end
	return out
end
-- Her place not heard yet: her pack version is unknown.
p.sent = {}
w.accept(783, {}, "A Threat Within")
stub.advance(3)
emit(place())
-- Her place says your pack version too.
local m = P.MyPos()
p.receive("Ana-TestRealm", "1P|1|0.3.6|" .. m.pack .. "|" .. m.packVersion .. "|" .. G)
stub.advance(1)
p.sent = {}
w.turnIn(783)
w.accept(7, { { text = "Kobold Vermin slain: 0/10", required = 10 } }, "Kobold Camp Cleanup")
stub.advance(3)
emit({ live = E.GetLiveStep(), place = place() })
p.sent = {}
P.RequestSync()
emit(texts(true)[1]:sub(1, 3))"#,
	);
	assert_eq!(out[0], json!(["1P|", "2K|", "2P|"]), "her pack not known yet: with the hint");
	assert_eq!(out[1]["live"], 3, "{}", out[1]);
	let same: Vec<&str> = out[1]["place"].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert!(same.contains(&"2P|") && !same.contains(&"2K|"), "everyone on your release and pack: the key alone: {same:?}");
	assert_eq!(out[2], "2K|", "a request always carries it");
}

#[test]
fn sync_with_the_gamepad_interface_another_dialog_over_the_request_declines_it() {
	let out = run_stubs(
		"\nEnum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }\nC_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }",
		MAGE_ANA,
		r#"
p.sent = {}
p.receive("Ana-TestRealm", "2G|" .. at(4))
stub.advance(31)
p.receive("Ana-TestRealm", "2G|" .. at(4))
emit(texts())
p.sent = {}
Polestar.Widgets.Modal({ title = "Other", text = "Another question" })
emit({ texts(), P.AcceptSync() })"#,
		vec!["stub_world.lua", "stub_party.lua", "stub_gamepad.lua"],
	);
	assert_eq!(out[0], json!({}), "her newer request takes the dialog: the older one is not answered no"); // (Lua encodes an empty list as {})
	assert_eq!(out[1], json!([["2A|n"], false]), "another dialog took its place: no, and nothing left to accept");
}

#[test]
fn sync_a_place_the_client_refused_goes_out_again_10_seconds_later_once_it_can() {
	let out = run(
		"",
		MAGE_ANA,
		r#"
Polestar.Set("party.share", true)
local function places()
	local out = {}
	for _, s in ipairs(p.sent) do if s.text:match("^1P|") then out[#out + 1] = s.text:match("^1P|(%d+)") end end
	return out
end
p.result = Enum.SendAddonMessageResult.AddonMessageThrottle
p.sent = {}
w.accept(783, {}, "A Threat Within")
stub.advance(3)
emit(places())
p.result = 0
p.sent = {}
stub.advance(11)
emit(places())
p.sent = {}
stub.advance(30)
emit(places())"#,
	);
	assert_eq!(out[0], json!(["2"]), "tried, refused");
	assert_eq!(out[1], json!(["2"]), "tried again: the party has your step");
	assert_eq!(out[2], json!({}), "once out, not again"); // (Lua encodes an empty list as {})
}
