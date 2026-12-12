//! Quality of Life (addon/Polestar/QoL): action buttons and their combat deferral, XP pace and splits, merchant,
//! quest rewards, flight masters, Hearthstone, death helper, questing toggles and the options page. Runs the real
//! Core/Init.lua + Compat + Theme + QoL against tests/lua/stub_qol.lua (fake Engine, Nav and Pins; secure frames
//! refuse changes in combat).

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, is_match, text, truthy, Addon, RunAddon};
use serde_json::{json, Value};
use std::collections::HashSet;

// The Quality of Life rows are the settings' addon's (Polestar_Options/QoL/Options.lua).
const FILES: [&str; 5] = ["Core/Init.lua", "Core/Compat.lua", "Theme/Theme.xml", "QoL/QoL.xml", "../Polestar_Options/QoL/Options.lua"];

const PRELUDE: &str = r#"
local q = stub.qol
local QoL = Polestar.QoL
local function set(k, v) Polestar.Set("qol." .. k, v); stub.runTimers() end
-- Marking is on by default (0.4.0, Fitz 2026-11-13); the button tests start from it off and turn it on
-- where they test it. Its default has its own test (mark_target_alone_...).
set("markTarget", false)
local function calls(name)
	local out = {}
	for _, c in ipairs(q.calls) do if c[1] == name then out[#out + 1] = c[2] or true end end
	return out
end
local function printed(pattern)
	for _, m in ipairs(stub.messages) do if m:find(pattern) then return true end end
	return false
end
"#;

fn run_with(script: &str, before: &str, saved: Option<&str>) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_qol.lua"],
		addons: vec![Addon::files("Polestar", &FILES)],
		before: before.into(),
		saved: saved.map(|s| ("Polestar".to_string(), s.to_string())).into_iter().collect(),
		login: true,
		script: format!("{PRELUDE}{script}"),
	})
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, "", None)
}

fn kill_macro(name: &str) -> String {
	format!("/cleartarget [nocombat][dead]\n/targetexact {name}\n/targetexact [noharm] {name}\n/cleartarget [dead][noharm]")
}

/// The first `n` items of an emitted array (`slice(0, n)`).
fn head(v: &Value, n: usize) -> Value {
	Value::Array(v.as_array().unwrap()[..n].to_vec())
}

fn near(a: &Value, b: f64, eps: f64) {
	let a = a.as_f64().unwrap();
	assert!((a - b).abs() <= eps, "expected {b}, got {a}");
}

// ---------------------------------------------------------------------------
// Options
// ---------------------------------------------------------------------------

#[test]
fn options_every_qol_setting_is_registered_on_questing_or_quality_of_life_with_label_and_help() {
	let out = run(r#"
		local out = {}
		for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
			-- The guiding-only conveniences (buying and binding for a step, the flight master's) sit on the Guide page.
			local guide = spec.page == "Guide"
			if spec.page == "Quality of Life" or spec.page == "Questing" or guide then
				-- A feature's switch in its section's header counts with the rows.
				local list = { spec.toggle }
				for _, c in ipairs(spec.controls) do list[#list + 1] = c end
				-- A reference (W.Ref) stands for its home row elsewhere, which has the label and help.
				for _, c in ipairs(list) do
					if not c.ref and not (guide and not (c.key or ""):find("^qol%.")) then
						out[#out + 1] = { key = c.key, kind = c.kind, label = c.label, help = c.help, page = spec.page, tab = spec.tab, section = spec.section }
					end
				end
			end
		end
		emit(out)
		local keys = {}
		-- qol.buttonScale and qol.buttonTextSide sit on the Buttons look page (ui-look-buttons.rs).
		for _, k in ipairs({ "itemButton", "targetButton", "hearthButton", "xpTracker", "sellJunk", "autoRepair",
			"rewardHighlight", "rewardAutoPick", "flightAutoOpen", "flightHighlight", "flightAutoTake", "deathHelper", "instantQuestText",
			"skipGossip", "fastLoot", "declineDuels", "repairGuild", "hideErrors", "autoReleasePvP", "declineGuildInvites",
			"declinePartyStrangers", "acceptPartyFriends", "acceptSummon", "acceptResurrect", "buyGoals",
			"rewardEquip", "autoBind", "autoReplaceEnchant", "disenchantTooltip", "hideQuestTracker", "restock", "itemMarks", "itemMarksClick", "bagSpace", "bagsLow", "spareBag", "wearOffer",
			"questLoot", "instanceTrack" }) do keys[k] = Polestar.GetDefault("qol." .. k) end
		emit(keys)
	"#);
	let (specs, defaults) = (&out[0], &out[1]);
	let registered: HashSet<String> = specs
		.as_array()
		.unwrap()
		.iter()
		.filter(|c| truthy(&c["key"]))
		.map(|c| {
			let k = text(&c["key"]);
			k.strip_prefix("qol.").unwrap_or(k).to_string()
		})
		.collect();
	for key in defaults.as_object().unwrap().keys() {
		assert!(registered.contains(key.as_str()), "qol.{key} registered");
	}
	for c in specs.as_array().unwrap() {
		let name = if truthy(&c["key"]) { text(&c["key"]) } else { text(&c["label"]) };
		assert!(truthy(&c["label"]) && truthy(&c["help"]), "{name} has label and help");
		assert!(c["page"] == "Questing" || c["page"] == "Quality of Life" || c["page"] == "Guide");
		assert!(truthy(&c["tab"]) && truthy(&c["section"]));
	}
	assert_eq!(defaults["rewardAutoPick"], false, "auto-pick is off by default");
	assert_eq!(defaults["flightAutoTake"], false, "taking the flight by itself is off by default");
	assert_eq!(defaults["buyGoals"], false, "buying for the guide is off by default");
	assert_eq!(defaults["rewardEquip"], false, "wearing rewards is off by default");
	assert_eq!(defaults["spareBag"], false, "equipping a spare bag is off by default");
	assert_eq!(defaults["autoBind"], false, "binding the Hearthstone is off by default");
	assert_eq!(defaults["autoReplaceEnchant"], false, "replacing an enchant without asking is off by default");
	assert_eq!(defaults["disenchantTooltip"], true, "the disenchanting tooltip line is on by default");
	assert_eq!(defaults["hideQuestTracker"], false, "the game's quest tracker shows by default");
	assert_eq!(defaults["sellJunk"], true);
}

// ---------------------------------------------------------------------------
// Quest item, Hearthstone and target buttons
// ---------------------------------------------------------------------------

#[test]
fn quest_item_button_the_current_use_goal_item_else_a_quest_log_item_else_a_usable_quest_item_one_of_the_step_s_open_quests_handed_over() {
	let out = run(r#"
		local b = PolestarQuestItemButton
		q.items[900] = { name = "Torch", classID = 12, spell = 11 }
		q.items[901] = { name = "Quest Wand", classID = 12, spell = 14 }
		q.items[902] = { name = "Bag Quest Thing", classID = 12, spell = 12 }
		q.items[903] = { name = "Bethor's Potion", classID = 12, spell = 13 }
		q.addItem(0, 1, 900, 2)
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 }, { t = "use", item = 900, quest = 7, oi = 1 } })
		emit({ b:GetAttribute("type"), b:GetAttribute("item"), b:IsShown(), b.Count:GetText() })

		-- the use goal is done: the step's other quest has a log item
		q.specialItems[5] = 901
		q.addItem(0, 2, 901, 1)
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 }, { t = "use", item = 900, quest = 7, status = "done" } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })

		-- no log item: another quest's usable item (a reward, Bethor's Potion)
		-- first in the bags is never offered, without the quest database or with it
		q.specialItems[5] = nil
		q.bags[0].slots[1] = nil
		q.bags[0].slots[2] = nil
		q.addItem(0, 1, 903, 10)
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })
		Polestar.QuestDB = { IsLoaded = function() return true end, HandsOver = function(quest, item) return quest == 5 and item == 902 end }
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })

		-- the item quest 5 handed over, behind it in the bags: offered
		q.addItem(0, 3, 902, 1)
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })

		-- a step without open quest goals: hidden
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })

		-- setting off: nothing shown even for a use goal
		q.addItem(0, 1, 900, 2)
		set("itemButton", false)
		q.step({ { t = "use", item = 900, quest = 7, oi = 1 } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })
	"#);
	assert_eq!(out[0], json!(["item", "item:900", true, "2"]));
	assert_eq!(out[1], json!(["item:901", true]));
	assert_eq!(out[2], json!(["nil", false]), "no quest database: no guess from the bags");
	assert_eq!(out[3], json!(["nil", false]), "another quest's item is never the step's");
	assert_eq!(out[4], json!(["item:902", true]));
	assert_eq!(out[5], json!(["nil", false]));
	assert_eq!(out[6], json!(["nil", false]));
}

#[test]
fn quest_item_button_hides_the_soulstone_once_a_small_favor_is_ready_to_turn_in() {
	let out = run(r#"
		local b = PolestarQuestItemButton
		local function sample()
			emit({ b:IsShown(), b:GetAttribute("item") or false })
		end
		local soulstone = 268646
		q.items[soulstone] = { name = "Amberhall's Soulstone", classID = 12, spell = 14 }
		q.addItem(0, 1, soulstone, 1)
		q.log[96009], q.log[94907] = true, true
		local ready = { [96009] = true }
		C_QuestLog.ReadyForTurnIn = function(quest) return ready[quest] end
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			HandsOver = function(quest, item) return quest == 94907 and item == soulstone end,
		}
		local turnins = { { t = "turnin", quest = 96009 }, { t = "turnin", quest = 94907 } }
		local function setReady(value)
			ready[94907] = value
			stub.fire("QUEST_LOG_UPDATE")
			stub.runTimers()
			sample()
		end

		q.specialItems[94907] = soulstone
		q.step(turnins)
		sample()
		setReady(true)

		q.specialItems[94907] = nil
		setReady(false)
		setReady(true)

		q.step({ { t = "use", quest = 94907, item = soulstone } })
		sample()
	"#);
	let shown = json!([true, "item:268646"]);
	let hidden = json!([false, false]);
	assert_eq!(out[0], shown, "the log item is available while the quest is unfinished");
	assert_eq!(out[1], hidden, "the log item is hidden when the quest becomes ready");
	assert_eq!(out[2], shown, "the bag fallback still serves an unfinished quest");
	assert_eq!(out[3], hidden, "the bag fallback also hides the ready quest's item");
	assert_eq!(out[4], shown, "an explicit use goal can still ask for the item");
}

// #4109 (Seeping Corruption, quest 3568): the quest hands over the Box of Empty Vials (10695) and the vials come out
// of it. They are consumables, not quest-class items, and the button offered the Trowel of the next step's While
// you're here row instead. Any usable item the step's quest handed over is offered, whatever its class; one that
// can't be used (the box, opened by a right-click) is passed over.
#[test]
fn quest_item_button_offers_a_usable_item_of_any_class_the_step_s_quest_handed_over_4109() {
	let out = run(r#"
		local b = PolestarQuestItemButton
		q.items[10695] = { name = "Box of Empty Vials", classID = 15 }
		q.items[10687] = { name = "Empty Vial Labeled #1", classID = 0, spell = 16 }
		q.items[4000] = { name = "Light Leather", classID = 7, spell = 17 }
		Polestar.QuestDB = { IsLoaded = function() return true end, HandsOver = function(quest, item) return quest == 3568 and (item == 10695 or item == 10687) end }
		q.addItem(0, 1, 4000, 1)
		q.addItem(0, 2, 10695, 1)
		q.addItem(0, 3, 10687, 1)
		q.step({ { t = "collect", item = 10691, quest = 3568, oi = 1 } })
		emit({ b:GetAttribute("item") or "nil", b:IsShown() })
	"#);
	assert_eq!(out[0], json!(["item:10687", true]), "the vial, past an item of no quest and the box");
}

// Tanaris Field Sampling (654) hands over the Field Testing Kit (8523) at the accept and asks for it back: the
// Untested Samples its hyenas, basilisks and scorpids drop (9437, 9439, 9442) are tested against it when used. The
// kit is never offered, even where the client gives it an item spell; a sample in the bags is, by the step's `use`
// goal, and on a step without one as an item the quest needs (sourceItem and requiredItems: QuestDB.HandsOver).
// With no sample the item button stays hidden and the step key targets the mobs that drop one. A quest log item
// with no item spell is never offered either.
#[test]
fn quest_item_button_offers_tanaris_untested_sample_never_the_field_testing_kit_it_is_tested_against() {
	let out = run(r#"
		local b, B = PolestarQuestItemButton, QoL.Buttons
		local function key()
			local k, v = B.StepAction()
			if k == "target" then return { k, v[1] } end
			return { k or false, v or false }
		end
		q.items[8523] = { name = "Field Testing Kit", classID = 12, spell = 1 }
		q.items[9439] = { name = "Untested Hyena Sample", classID = 12, spell = 11760 }
		q.items[9450] = { name = "Quest Wand", classID = 12 }
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			HandsOver = function(quest, item) return quest == 654 and (item == 8523 or item == 9437 or item == 9439 or item == 9442) end,
			Asks = function(quest, item) return quest == 654 and (item == 8523 or item == 9438 or item == 9440 or item == 9441) end,
		}
		local hyenas = { { npc = 5426, npcName = "Blisterpaw Hyena" }, { npc = 5425, npcName = "Starving Blisterpaw" } }
		local rows = {
			{ t = "collect", item = 9439, itemName = "Untested Hyena Sample", fromNpcs = hyenas },
			{ t = "use", item = 9439, quest = 654, oi = 2 },
			{ t = "collect", item = 9441, quest = 654, oi = 2 },
		}
		-- only the kit in the bags: no item, the key targets the hyenas
		q.addItem(0, 1, 8523, 1)
		q.step(rows)
		emit({ b:IsShown(), b:GetAttribute("item") or false, key(), B.TargetNames()[1] or false })
		-- a sample looted: the use goal's item, on the button and the key
		q.addItem(0, 2, 9439, 1)
		rows[1].status = "done"
		q.step(rows)
		emit({ b:IsShown(), b:GetAttribute("item") or false, key() })
		-- a step with only the sample counts (no use goal): the sample, never the kit before it in the bags
		q.step({ { t = "collect", item = 9441, quest = 654, oi = 2 } })
		emit({ b:IsShown(), b:GetAttribute("item") or false })
		-- the sample used: a quest log item with no item spell is not offered, nor is the kit
		q.bags[0].slots[2] = nil
		q.specialItems[654] = 9450
		q.addItem(0, 3, 9450, 1)
		q.step({ { t = "collect", item = 9441, quest = 654, oi = 2 } })
		emit({ b:IsShown(), b:GetAttribute("item") or false })
	"#);
	assert_eq!(out[0], json!([false, false, ["target", "Blisterpaw Hyena"], "Blisterpaw Hyena"]), "the kit alone: no button, the key targets");
	assert_eq!(out[1], json!([true, "item:9439", ["item", 9439]]), "the sample: on the button and the key");
	assert_eq!(out[2], json!([true, "item:9439"]), "no use goal: the sample the quest needs, not the kit");
	assert_eq!(out[3], json!([false, false]), "no item spell, or the kit: nothing");
}

#[test]
fn secure_buttons_a_mouse_click_acts_once_on_its_release_a_binding_once_at_either_key_down_setting() {
	// The client gives an addon's secure button no mouse arguments (SecureTemplates.xml): SecureActionButton_OnClick
	// acts on the press when useOnKeyDown (nil: ActionButtonUseKeyDown) says so, else on the release. A button that
	// hears only one of them does nothing at the other setting (0.3.6: the rare card's Target button).
	let out = run(r#"
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		local nearby = { "Fitz Polestar", "Thuros Lightfingers" }
		Polestar.Rares = { Nearby = function() return nearby end, IsFounder = function(n) return n == "Fitz Polestar" end }
		q.step({ { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Murloc" } })
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		local out = {}
		for _, cvar in ipairs({ "1", "0" }) do
			stub.cvars.ActionButtonUseKeyDown = cvar
			local row = {}
			for _, name in ipairs({ "PolestarQuestItemButton", "PolestarTargetButton", "PolestarRareButton" }) do
				local b = _G[name]
				q.ran = {}
				q.mouseClick(b)
				local mouse = q.ran
				-- the cursor leaves; its binding (no hover) after
				stub.RunScript(b, "OnLeave")
				q.ran = {}
				q.keyClick(b)
				row[name] = { mouse = mouse, key = q.ran, released = b:GetAttribute("useOnKeyDown") == nil }
			end
			q.ran = {}
			q.keyClick(PolestarStepButton)
			row.step = q.ran
			out[#out + 1] = row
		end
		emit(out)
	"#);
	let wave = "/cleartarget [nocombat]\n/targetexact Fitz Polestar\n/targetexact [noexists] Fitz\n/wave";
	for (i, row) in out[0].as_array().unwrap().iter().enumerate() {
		let item = json!([["item", "item:900"]]);
		assert_eq!(row["PolestarQuestItemButton"]["mouse"], item, "setting {i}: a mouse click uses the item once");
		assert_eq!(row["PolestarQuestItemButton"]["key"], item, "setting {i}: and its binding once");
		let t = &row["PolestarTargetButton"];
		assert_eq!(t["mouse"].as_array().unwrap().len(), 1, "setting {i}: the target button targets once");
		assert_eq!(t["key"].as_array().unwrap().len(), 1, "setting {i}");
		assert!(t["mouse"][0][1].as_str().unwrap().contains("/targetexact Murloc"));
		let r = &row["PolestarRareButton"];
		assert_eq!(r["mouse"], json!([["macro", wave]]), "setting {i}: the founder's wave from the rare button, once");
		assert_eq!(r["key"].as_array().unwrap().len(), 1, "setting {i}");
		assert_eq!(r["released"], true, "setting {i}: leaving gives the binding back to the key-down setting");
		assert_eq!(row["step"], item, "setting {i}: the step key acts once");
	}
}

#[test]
fn secure_buttons_changes_during_combat_wait_for_player_regen_enabled_display_still_updates() {
	let out = run(r#"
		local b, t = PolestarQuestItemButton, PolestarTargetButton
		q.items[900] = { name = "Torch" }
		q.items[903] = { name = "Bomb" }
		q.addItem(0, 1, 900, 1)
		q.addItem(0, 2, 903, 4)
		q.step({ { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Murloc" } })
		q.combat(true)
		-- The step moves on mid-fight: these would be protected calls.
		q.step({ { t = "use", item = 903, quest = 8 }, { t = "kill", target = "Gnoll" } })
		set("buttonScale", 1.4)
		q.cooldowns[900] = { 100, 30 }
		stub.fire("BAG_UPDATE_COOLDOWN")
		emit({ b:GetAttribute("item"), t:GetAttribute("macrotext"), b:GetScale(), b.itemID })
		q.combat(false)
		emit({ b:GetAttribute("item"), t:GetAttribute("macrotext"), b:GetScale(), b.itemID, b.Count:GetText() })
	"#);
	assert_eq!(out[0], json!(["item:900", kill_macro("Murloc"), 1, 900]));
	assert_eq!(out[1], json!(["item:903", kill_macro("Gnoll"), 1.4, 903, "4"]));
}

#[test]
fn secure_buttons_the_name_sits_on_the_chosen_side_of_every_button() {
	let out = run(r#"
		local function side(b) local p, _, rp, x, y = b.Label:GetPoint(1); return { p, rp, x, y } end
		local all = { PolestarQuestItemButton, PolestarTargetButton, PolestarHearthButton }
		for _, v in ipairs({ "right", "left", "above", "below", "nonsense" }) do
			set("buttonTextSide", v)
			emit({ side(all[1]), side(all[2]), side(all[3]) })
		end
	"#);
	let at = |p: &str, rp: &str, x: i32, y: i32| json!([[p, rp, x, y], [p, rp, x, y], [p, rp, x, y]]);
	assert_eq!(out[0], at("LEFT", "RIGHT", 8, 0));
	assert_eq!(out[1], at("RIGHT", "LEFT", -8, 0));
	assert_eq!(out[2], at("BOTTOM", "TOP", 0, 4));
	assert_eq!(out[3], at("TOP", "BOTTOM", 0, -4));
	assert_eq!(out[4], at("LEFT", "RIGHT", 8, 0), "an unknown value falls back to the right");
}

// czak (#1211): Mouse Button 4 bound to the target button drew "Mouse Button 4" across the icon and the name.
// Mouse buttons and the wheel read short, modifiers as one letter, and the label stays inside the button.
#[test]
fn secure_buttons_key_labels_are_short_and_stay_inside_the_button() {
	let out = run(r#"
		local K = Polestar.QoL.Buttons.KeyText
		GetBindingText = function(key) return ({ F = "F", NUMPAD5 = "Num 5" })[key] or key end
		q.bindings["CLICK PolestarTargetButton:LeftButton"] = { "BUTTON4" }
		stub.fire("UPDATE_BINDINGS")
		local h = PolestarTargetButton.Hotkey
		local _, _, rp = h:GetPoint(2)
		emit({ h:GetText(), rp, h:GetWordWrap(), K("SHIFT-BUTTON5"), K("CTRL-ALT-MOUSEWHEELUP"), K("MOUSEWHEELDOWN"),
			K("F"), K("SHIFT-NUMPAD5"), K(nil) == nil })
	"#);
	assert_eq!(out[0], json!(["M4", "TOPRIGHT", false, "sM5", "caMwU", "MwD", "F", "sNum 5", true]));
}

// #688: with the gamepad interface on, a button bound in its own binding context runs the target button, not a key
// under it: the label names the key Polestar.Gamepad.BindingKeys says runs it in play (its chords never run a
// secure click).
#[test]
fn secure_buttons_key_label_names_the_key_that_runs_it_in_play_from_the_gamepad_module() {
	let out = run(r#"
		local TARGET = "CLICK PolestarTargetButton:LeftButton"
		GetBindingText = function(key) return key end
		q.bindings[TARGET] = { "BUTTON4" }
		Polestar.Gamepad = {
			IsChord = function(key) return key:find("+", 1, true) ~= nil end,
			BindingKeys = function(action) return action == TARGET and { "PADLTRIGGER+PAD1", "PAD3", "BUTTON4" } or {} end,
		}
		stub.fire("UPDATE_BINDINGS")
		emit({ PolestarTargetButton.Hotkey:GetText() })
	"#);
	assert_eq!(out[0], json!(["PAD3"]));
}

#[test]
fn secure_buttons_an_above_name_sits_over_a_quest_item_button_shown_above_the_target_button() {
	let out = run(r#"
		local t = PolestarTargetButton
		local function over() local _, rel = t.Label:GetPoint(1); return rel and rel:GetName() end
		set("buttonTextSide", "above")
		q.step({ { t = "kill", target = "Murloc" } })
		emit({ over() })
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Murloc" } })
		emit({ over() })
		q.step({ { t = "kill", target = "Gnoll" } })
		emit({ over() })
	"#);
	assert_eq!(out[0], json!(["PolestarTargetButton"]));
	assert_eq!(out[1], json!(["PolestarQuestItemButton"]), "clear of the quest item button, not in the gap under it");
	assert_eq!(out[2], json!(["PolestarTargetButton"]), "back on the target button once the item button goes");
}

#[test]
fn secure_buttons_a_login_under_combat_lockdown_reload_mid_fight_defers_every_protected_call() {
	let out = run_with(
		r#"
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "use", item = 900, quest = 7 } })
		emit({ PolestarQuestItemButton:GetAttribute("item") or "nil", QoL.HasQueued("item:PolestarQuestItemButton") })
		q.combat(false)
		emit({ PolestarQuestItemButton:GetAttribute("item"), PolestarQuestItemButton:IsShown(), PolestarTargetButton:IsShown() })
	"#,
		"stub.inCombat = true",
		None,
	);
	assert_eq!(out[0], json!(["nil", true]));
	assert_eq!(out[1], json!(["item:900", true, false]));
}

#[test]
fn quest_item_button_range_tint_and_cooldown_follow_the_item() {
	let out = run_with(
		r#"
		local b = PolestarQuestItemButton
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.cooldowns[900] = { 50, 10 }
		q.step({ { t = "use", item = 900, quest = 7 } })
		q.target = true
		q.inRange = false
		stub.advance(0.3)
		emit({ b.Icon:GetVertexColor() })
		q.inRange = true
		stub.advance(0.3)
		emit({ b.Icon:GetVertexColor() })
		emit(b.Cooldown.cooldownSet or "n/a")
	"#,
		r#"local M = stub.Methods; function M.SetCooldown(self, s, d) self.cooldownSet = { s, d } end"#,
		None,
	);
	let (far, near_, cd) = (&out[0], &out[1], &out[2]);
	assert!(far[0].as_f64().unwrap() > 0.9 && far[1].as_f64().unwrap() < 0.6, "red when out of range");
	assert_eq!(*near_, json!([1, 1, 1, 1]));
	assert_eq!(*cd, json!([50, 10]));
}

#[test]
fn target_button_kill_targets_and_questdb_droppers_preferred_name_first_each_click_cycles() {
	let out = run(r#"
		set("targetSimple", true) -- the single button; the list keeps its order (qol-target-list.rs)
		local t = PolestarTargetButton
		q.step({
			{ t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 },
			{ t = "collect", item = 950, itemName = "Candle", quest = 7, oi = 2 },
			{ t = "kill", target = "Done Mob", status = "done" },
		})
		-- no QuestDB yet: kill targets only
		emit(t:GetAttribute("macrotext"))
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			GetObjectiveMobs = function(quest, oi) if quest == 7 and oi == 2 then return { "Kobold Laborer", "Kobold Vermin" } end end,
		}
		Polestar.Fire("QUESTDB_LOADED")
		stub.runTimers()
		emit({ t:GetAttribute("type"), t:GetAttribute("macrotext"), t.Label:GetText() })
		q.click(t, true)   -- key down: no change
		emit(t:GetAttribute("macrotext"))
		q.click(t, false)  -- release: next name
		emit({ t:GetAttribute("macrotext"), t.Label:GetText() })
		q.combat(true)
		q.click(t, false)
		emit(t:GetAttribute("macrotext"))
		q.combat(false)
		emit(t:GetAttribute("macrotext"))
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit({ t:GetAttribute("macrotext") or "nil", t:IsShown() })
	"#);
	let vermin = kill_macro("Kobold Vermin");
	assert_eq!(out[0], vermin);
	let vermin_first = vermin + "\n/targetexact [noexists] Kobold Laborer\n/cleartarget [dead]";
	assert_eq!(out[1], json!(["macro", vermin_first, "Kobold Vermin"]));
	assert_eq!(out[2], out[1][1]);
	assert_eq!(out[3], json!(["/cleartarget [nocombat][dead]\n/targetexact Kobold Laborer\n/cleartarget [dead]\n/targetexact [noexists] Kobold Vermin\n/cleartarget [dead]", "Kobold Laborer"]));
	assert_eq!(out[4], out[3][0], "no macro change in combat");
	assert_eq!(out[5], vermin_first, "cycled once combat ended");
	assert_eq!(out[6], json!(["nil", false]));
}

#[test]
fn target_button_leaves_quest_log_events_out_of_its_mob_targets() {
	let out = run(r#"
		set("targetSimple", true)
		local B, button = Polestar.QoL.Buttons, PolestarTargetButton
		local event = { t = "kill", quest = 7081, oi = 1, logLine = true, target = "Graveyard Assaulted" }
		q.step({ event })
		emit({ #B.TargetNames(), button:IsShown() })
		q.step({ event, { t = "kill", target = "Kobold Vermin" }, { t = "kill", npc = 40, target = "Kobold Miner" } })
		emit(table.concat(B.TargetNames(), "|"))
		emit(button:GetAttribute("macrotext") or "")
	"#);
	assert_eq!(out[0], json!([0, false]));
	assert_eq!(out[1], "Kobold Vermin|Kobold Miner");
	assert!(!text(&out[2]).contains("Graveyard Assaulted"));
}

#[test]
fn target_button_a_collect_names_the_mobs_the_arrow_leads_to_first_356_then_the_item_s_droppers() {
	let out = run(r#"
		set("targetSimple", true) -- the name beside the single button
		local B = Polestar.QoL.Buttons
		local t = PolestarTargetButton
		local function names()
			local out = {}
			for i, n in ipairs(B.TargetNames()) do out[i] = n end
			return out
		end
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			-- The item's droppers, ranked by drop chance over the whole world:
			-- none of Small Spider Leg's best five is in Teldrassil.
			GetObjectiveMobs = function(quest, oi) if quest == 7 and oi == 1 then return { "Mother Fang", "Cliff Lurker", "Mist Creeper" } end end,
			GetItemDroppers = function(item) if item == 5465 then return { { name = "Mother Fang" }, { name = "Cliff Lurker" } } end end,
		}
		Polestar.Fire("QUESTDB_LOADED")
		stub.runTimers()
		-- The guide's own sources for this point come first, the one the point
		-- belongs to leading; the item's droppers follow.
		q.step({ { t = "collect", item = 5465, itemName = "Small Spider Leg", quest = 7, oi = 1,
			fromNpcs = { { npc = 1998, npcName = "Webwood Lurker" }, { npc = 2001, npcName = "Giant Webwood Spider" } } } })
		emit({ names(), t.Label:GetText() })
		-- A farm spot the engine chose (`collect … nearest`) comes before them.
		q.step({ { t = "collect", item = 5465, itemName = "Small Spider Leg", npc = 30, npcName = "Forest Spider",
			fromNpcs = { { npc = 1998, npcName = "Webwood Lurker" } } } })
		emit({ names(), t.Label:GetText() })
		-- Without either, the item's droppers alone, as before.
		q.step({ { t = "collect", item = 5465, itemName = "Small Spider Leg", quest = 7, oi = 1 } })
		emit({ names(), t.Label:GetText() })
		-- A name a guide pack could use to smuggle a second macro line is passed over.
		q.step({ { t = "collect", item = 5465, itemName = "Small Spider Leg",
			fromNpcs = { { npc = 1998, npcName = "Webwood Lurker\n/run X()" }, { npc = 2001, npcName = "Giant Webwood Spider" } } } })
		emit({ names(), t:GetAttribute("macrotext") })
		-- Without the quest database the guide's own sources still name the mobs.
		Polestar.QuestDB = nil
		q.step({ { t = "collect", item = 5465, itemName = "Small Spider Leg", quest = 7, oi = 1,
			fromNpcs = { { npc = 1998, npcName = "Webwood Lurker" } } } })
		emit(names())
	"#);
	assert_eq!(out[0], json!([["Webwood Lurker", "Giant Webwood Spider", "Mother Fang", "Cliff Lurker", "Mist Creeper"], "Webwood Lurker"]));
	assert_eq!(out[1], json!([["Forest Spider", "Webwood Lurker", "Mother Fang", "Cliff Lurker"], "Forest Spider"]));
	assert_eq!(out[2], json!([["Mother Fang", "Cliff Lurker", "Mist Creeper"], "Mother Fang"]));
	assert_eq!(out[3][0], json!(["Giant Webwood Spider", "Mother Fang", "Cliff Lurker"]), "the name with a line break is passed over");
	assert!(!text(&out[3][1]).contains("/run X()"), "and never reaches the macro");
	assert_eq!(out[4], json!(["Webwood Lurker"]));
}

// #1614: Kodo Roundup's Kombobulator tames an Aged, Dying or Ancient Kodo; the compiler gives its `use` goal the
// creatures the quest's objective credits (`fromNpcs`), and a `kill` bound to such an objective the same.
#[test]
fn target_button_names_what_a_use_goal_s_item_works_on_and_every_creature_a_kill_s_objective_credits_1614() {
	let out = run(r#"
		set("targetSimple", true) -- the name beside the single button
		local B = Polestar.QoL.Buttons
		local t = PolestarTargetButton
		local function names()
			local out = {}
			for i, n in ipairs(B.TargetNames()) do out[i] = n end
			return out
		end
		q.step({
			{ t = "use", item = 13892, itemName = "Kodo Kombobulator", fromNpcs = { { npc = 4700, npcName = "Aged Kodo" },
				{ npc = 4701, npcName = "Dying Kodo" }, { npc = 4702, npcName = "Ancient Kodo" } } },
			{ t = "talk", quest = 5561, oi = 1, npc = 4700, npcName = "Aged Kodo" },
		})
		emit({ names(), t.Label:GetText(), t:GetAttribute("macrotext") })
		-- A use goal without them names no mob: the step's NPC, as before.
		q.step({ { t = "use", item = 900, itemName = "Torch" }, { t = "talk", npc = 197, npcName = "Marshal McBride" } })
		emit({ n = #B.TargetNames(), label = t.Label:GetText() })
		-- A kill whose objective credits several creatures names them all, its own first.
		q.step({ { t = "kill", npc = 6498, target = "Devilsaur", quest = 9051, oi = 1, fromNpcs = { { npc = 6498, npcName = "Devilsaur" },
			{ npc = 6499, npcName = "Ironhide Devilsaur" }, { npc = 6500, npcName = "Tyrant Devilsaur" } } } })
		emit(names())
	"#);
	assert_eq!(out[0][0], json!(["Aged Kodo", "Dying Kodo", "Ancient Kodo"]));
	assert_eq!(out[0][1], "Aged Kodo");
	let mac = text(&out[0][2]);
	for name in ["Aged Kodo", "Dying Kodo", "Ancient Kodo"] {
		assert!(mac.contains(&format!("/targetexact {name}\n")) || mac.contains(&format!("/targetexact [noexists] {name}\n")), "the macro tries {name}");
	}
	assert_eq!(out[1], json!({ "n": 0, "label": "Marshal McBride" }));
	assert_eq!(out[2], json!(["Devilsaur", "Ironhide Devilsaur", "Tyrant Devilsaur"]));
}

// #1616: Centaur Bounty's spots run through every centaur tribe's camps; `fromNpcsAt` says, per spot, which of
// `fromNpcs` spawn there, and the button names the mobs of the spot the arrow takes (Engine.SpotIndexOf) alone.
#[test]
fn target_button_names_the_mobs_at_the_spot_the_arrow_takes_when_a_collect_s_spots_hold_other_camps_1616() {
	let out = run(r#"
		set("targetSimple", true) -- the name beside the single button
		local B = Polestar.QoL.Buttons
		local t = PolestarTargetButton
		local function names()
			local out = {}
			for i, n in ipairs(B.TargetNames()) do out[i] = n end
			return out
		end
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			GetObjectiveMobs = function(quest, oi) if quest == 1366 then return { "Kolkar Centaur", "Magram Scout" } end end,
		}
		Polestar.Fire("QUESTDB_LOADED")
		stub.runTimers()
		local goal = { t = "collect", item = 6067, itemName = "Centaur Ear", quest = 1366, oi = 1,
			fromNpcs = { { npc = 4638, npcName = "Magram Scout" }, { npc = 4632, npcName = "Kolkar Centaur" }, { npc = 4633, npcName = "Kolkar Scout" },
				{ npc = 4634, npcName = "Kolkar Mauler" }, { npc = 4635, npcName = "Kolkar Windchaser" },
				{ npc = 4639, npcName = "Magram Outrunner" }, { npc = 4640, npcName = "Magram Wrangler" }, { npc = 4641, npcName = "Magram Windchaser" } },
			fromNpcsAt = "2,3,4,5;7,8,6,1;" }
		-- The arrow at Kolkar Village (spot 1): its own four.
		q.engine.spot = 1
		q.step({ goal })
		emit({ names(), t.Label:GetText() })
		-- The arrow moved on to Magram Village (spot 2): the Magram, no Kolkar.
		q.engine.spot = 2
		Polestar.Fire("WAYPOINT_CHANGED")
		stub.runTimers()
		emit({ names(), t.Label:GetText() })
		-- A spot with no mob listed, or no spot known: the point's names, as before.
		q.engine.spot = 3
		emit(names())
		q.engine.spot = nil
		emit(names())
	"#);
	assert_eq!(out[0], json!([["Kolkar Centaur", "Kolkar Scout", "Kolkar Mauler", "Kolkar Windchaser"], "Kolkar Centaur"]));
	assert_eq!(out[1], json!([["Magram Wrangler", "Magram Windchaser", "Magram Outrunner", "Magram Scout"], "Magram Wrangler"]));
	assert_eq!(out[2], json!(["Magram Scout", "Kolkar Centaur", "Kolkar Scout", "Kolkar Mauler", "Kolkar Windchaser"]));
	assert_eq!(out[3], out[2]);
}

#[test]
fn target_button_every_open_goal_gets_a_name_one_goal_s_many_mobs_do_not_crowd_out_the_rest_571() {
	let out = run(r#"
		local B = Polestar.QoL.Buttons
		local t = PolestarTargetButton
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			GetObjectiveMobs = function(quest, oi)
				if quest ~= 488 then return nil end
				if oi == 1 then return { "Elder Nightsaber", "Feral Nightsaber", "Nightsaber", "Nightsaber Stalker", "Duskstalker" } end
				if oi == 2 then return { "Strigid Owl", "Strigid Screecher", "Strigid Hunter" } end
				if oi == 3 then return { "Webwood Lurker", "Webwood Venomfang", "Webwood Silkspinner", "Giant Webwood Spider" } end
			end,
		}
		Polestar.Fire("QUESTDB_LOADED")
		stub.runTimers()
		-- Zenn's Bidding: the fang's five droppers come first in guide order.
		q.step({
			{ t = "collect", item = 3409, quest = 488, oi = 1, fromNpcs = { { npc = 2042, npcName = "Nightsaber" },
				{ npc = 2033, npcName = "Elder Nightsaber" }, { npc = 2034, npcName = "Feral Nightsaber" },
				{ npc = 2043, npcName = "Nightsaber Stalker" }, { npc = 14430, npcName = "Duskstalker" } } },
			{ t = "collect", item = 3411, quest = 488, oi = 2 },
			{ t = "collect", item = 3412, quest = 488, oi = 3 },
		})
		local out = {}
		for i, n in ipairs(B.TargetNames()) do out[i] = n end
		emit(out)
		emit(t:GetAttribute("macrotext"))
	"#);
	assert_eq!(out[0], json!(["Nightsaber", "Strigid Owl", "Webwood Lurker", "Elder Nightsaber", "Strigid Screecher"]));
	let mac = text(&out[1]);
	assert!(mac.len() <= 255, "fits 255 bytes");
	for name in ["Nightsaber", "Strigid Owl", "Webwood Lurker"] {
		let unit = Unit { name, dead: false, harm: true, yd: 10 };
		assert_eq!(play_macro(mac, &[unit], None, false), Some(name.to_string()), "the macro tries {name}");
	}
}

#[test]
fn step_key_one_binding_does_the_step_s_next_action_the_npc_the_quest_item_the_mobs_or_the_hearthstone_in_guide_order() {
	let out = run(r#"
		local s = PolestarStepButton
		local function now() return { s:GetAttribute("type") or "nil", s:GetAttribute("item") or s:GetAttribute("macrotext") or "nil" } end
		q.items[900] = { name = "Torch" }
		q.items[901] = { name = "Quest Wand", classID = 12, spell = 14 }
		q.items[6948] = { name = "Hearthstone" }
		q.addItem(0, 1, 900, 1)
		q.addItem(0, 2, 6948, 1)
		-- the NPC of the first open goal
		q.step({ { t = "accept", quest = 7, npc = 197, npcName = "Marshal McBride" }, { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		emit(now())
		-- accepted: the mobs, each press the next name
		q.step({ { t = "accept", quest = 7, npc = 197, npcName = "Marshal McBride", status = "done" },
			{ t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 }, { t = "kill", target = "Kobold Worker", quest = 8, oi = 1 } })
		emit(now())
		q.click(s, true)
		q.click(s, false)
		emit(now())
		-- a use goal first: the item
		q.step({ { t = "use", item = 900, quest = 9, oi = 1 }, { t = "kill", target = "Wolf" } })
		emit(now())
		-- a collect with no known mobs does not jump the use goal after it
		q.step({ { t = "collect", item = 950, quest = 9, oi = 2 }, { t = "use", item = 900, quest = 9, oi = 1 }, { t = "kill", target = "Wolf" } })
		emit(now())
		-- a hearth goal
		q.step({ { t = "hearth", location = "Goldshire" }, { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(now())
		-- nothing to press for but the quest's log item: that item
		q.specialItems[10] = 901
		q.addItem(0, 3, 901, 1)
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 }, { t = "complete", quest = 10 } })
		emit(now())
		-- nothing at all
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit(now())
		-- the visible buttons off: the key still works
		set("itemButton", false)
		set("targetButton", false)
		q.step({ { t = "kill", target = "Murloc" } })
		emit(now())
		-- mid-fight it keeps what it did until combat ends
		q.combat(true)
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(now())
		q.combat(false)
		emit(now())
		emit(s:IsShown())
	"#);
	assert_eq!(out[0], json!(["macro", "/cleartarget [nocombat][dead]\n/targetexact Marshal McBride\n/cleartarget [dead]"]));
	assert_eq!(
		out[1],
		json!(["macro", "/cleartarget [nocombat][dead]\n/targetexact Kobold Vermin\n/targetexact [noharm] Kobold Vermin\n/targetexact [dead][noharm] Kobold Worker\n/cleartarget [dead][noharm]"])
	);
	assert_eq!(
		out[2],
		json!(["macro", "/cleartarget [nocombat][dead]\n/targetexact Kobold Worker\n/targetexact [noharm] Kobold Worker\n/targetexact [dead][noharm] Kobold Vermin\n/cleartarget [dead][noharm]"]),
		"a press moves to the next name"
	);
	assert_eq!(out[3], json!(["item", "item:900"]));
	assert_eq!(out[4], json!(["item", "item:900"]), "guide order: the collect has no mobs to target");
	assert_eq!(out[5], json!(["item", "item:6948"]));
	assert_eq!(out[6], json!(["item", "item:901"]));
	assert_eq!(out[7], json!(["nil", "nil"]));
	assert_eq!(out[8], json!(["macro", kill_macro("Murloc")]));
	assert_eq!(out[9], json!(["macro", kill_macro("Murloc")]), "no change in combat");
	assert_eq!(out[10], json!(["macro", "/cleartarget [nocombat][dead]\n/targetexact Marshal Dughan\n/cleartarget [dead]"]));
	assert_eq!(out[11], false, "a key only: no button on screen");
}

#[test]
fn step_key_the_route_s_own_goals_come_before_optional_ones_and_an_npc_name_with_a_control_character_is_passed_over_never_put_in_the_macro() {
	let out = run(r#"
		local s = PolestarStepButton
		local function now() return { s:GetAttribute("type") or "nil", s:GetAttribute("item") or s:GetAttribute("macrotext") or "nil" } end
		-- an optional accept first: the route's kill takes the key
		q.step({ { t = "accept", quest = 7, npc = 197, npcName = "Marshal McBride", optional = true }, { t = "kill", target = "Kobold Vermin", quest = 8, oi = 1 } })
		emit(now())
		-- the route's own turn-in after an optional accept: the turn-in's NPC
		q.step({ { t = "accept", quest = 7, npc = 197, npcName = "Marshal McBride", optional = true }, { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(now())
		-- only optional goals open: the optional one still gets the key
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan", status = "done" }, { t = "accept", quest = 7, npc = 197, npcName = "Marshal McBride", optional = true } })
		emit(now())
		-- a line break or other control character in the name: that goal is
		-- passed over and the key does the next one
		q.step({ { t = "talk", npc = 241, npcName = "Marshal\r\nDughan\n/run print(1)" }, { t = "kill", target = "Kobold Vermin" } })
		emit(now())
		q.step({ { t = "talk", npc = 241, npcName = "Marshal\tDughan" } })
		emit(now())
	"#);
	assert_eq!(out[0], json!(["macro", kill_macro("Kobold Vermin")]), "an optional accept does not take the key");
	assert_eq!(out[1], json!(["macro", "/cleartarget [nocombat][dead]\n/targetexact Marshal Dughan\n/cleartarget [dead]"]));
	assert_eq!(out[2], json!(["macro", "/cleartarget [nocombat][dead]\n/targetexact Marshal McBride\n/cleartarget [dead]"]), "optional goals still count once the route's are done");
	assert_eq!(out[3], json!(["macro", kill_macro("Kobold Vermin")]), "the unsafe NPC goal is passed over");
	assert_eq!(out[4], json!(["nil", "nil"]), "a tab is a control character too: no macro");
}

#[test]
fn step_key_interact_stage_talks_to_the_targeted_step_npc_loots_its_mob_and_accepts_or_completes_in_its_quest_window_only_with_the_setting_and_out_of_combat() {
	let out = run(r#"
		q.bindings["CLICK PolestarStepButton:LeftButton"] = { "F" }
		local function key() stub.runTimers(); return q.overrides.F or "step" end
		q.step({ { t = "accept", quest = 7, npc = 197, npcName = "Marshal McBride" }, { t = "kill", target = "Kobold Vermin", quest = 8, oi = 1 } })
		q.target = { name = "Marshal McBride", npc = 197 }
		stub.fire("PLAYER_TARGET_CHANGED")
		local off = key()
		set("stepInteract", true)
		local out = { off = off, npc = key() }
		-- the giver's quest window: accept
		q.questID = 7
		stub.fire("QUEST_DETAIL")
		out.detail = key()
		stub.fire("QUEST_FINISHED")
		-- another NPC, a living mob: the step key's own action
		q.target = { name = "Goldshire Guard", npc = 1423 }
		stub.fire("PLAYER_TARGET_CHANGED")
		out.other = key()
		q.target = { name = "Kobold Vermin", npc = 6, hostile = true }
		stub.fire("PLAYER_TARGET_CHANGED")
		out.alive = key()
		-- killed in a fight: loots once the fight is over
		q.combat(true)
		q.target.dead = true
		stub.fire("PLAYER_TARGET_CHANGED")
		out.fighting = key()
		q.combat(false)
		out.corpse = key()
		-- a hand-in: continue, then complete (not with rewards to choose)
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		q.questID = 9
		stub.fire("QUEST_PROGRESS")
		out.progress = key()
		q.choices = { { id = 1 }, { id = 2 } }
		stub.fire("QUEST_COMPLETE")
		out.choose = key()
		q.choices = {}
		stub.fire("QUEST_COMPLETE")
		out.complete = key()
		emit(out)
	"#);
	assert_eq!(
		out[0],
		json!({
			"off": "step", "npc": "INTERACTTARGET", "detail": "CLICK QuestFrameAcceptButton:LeftButton", "other": "step", "alive": "step",
			"fighting": "step", "corpse": "INTERACTTARGET", "progress": "CLICK QuestFrameCompleteButton:LeftButton", "choose": "step",
			"complete": "CLICK QuestFrameCompleteQuestButton:LeftButton"
		})
	);
}

// #1316: the step key also targets the mobs of the While you're here rows (Engine.GetWhileHereList, nearest
// first; their raw goals by Engine.AlongGoal): after the step's own names, one from each row in turn, no name
// twice, as many as fit the macro; an item or the Hearthstone keeps the key, an NPC comes first (#1623); changed only out of combat;
// off with behavior.whileHereStepKey. rows(list) puts the rows up (each a goal view, its raw goal as `raw`) and
// fires WHILE_HERE_CHANGED; names() reads the names the step key's macro tries, in order.
const HERE_ROWS: &str = r#"
Polestar.Set("behavior.whileHereStepKey", true)
local shown = {}
q.Engine.GetWhileHereList = function()
	local out = {}
	for i, r in ipairs(shown) do out[i] = r end
	return out
end
q.Engine.GetWhileHere = function() return shown[1] end
q.Engine.AlongGoal = function(s, g)
	for _, r in ipairs(shown) do
		if r.step == s and r.index == g then return r.raw end
	end
end
local function rows(list)
	shown = list
	for i, r in ipairs(shown) do
		r.step, r.index, r.status, r.raw = r.step or 20 + i, r.index or 1, r.status or "active", r.raw or {}
	end
	Polestar.Fire("WHILE_HERE_CHANGED")
	stub.runTimers()
end
local function names()
	local out = {}
	for line in (PolestarStepButton:GetAttribute("macrotext") or ""):gmatch("[^\n]+") do
		local name = line:match("^/targetexact (.+)$") or line:match("^/tar (.+)$")
		if name and not name:match("^%[noharm%] ") then out[#out + 1] = name:gsub("^%[.-%] ", "") end
	end
	return table.concat(out, ", ")
end
"#;

#[test]
fn step_key_the_step_s_own_names_first_then_one_mob_from_each_while_you_re_here_row_nearest_first_no_name_twice_1316() {
	let out = run(&format!(
		"{HERE_ROWS}{}",
		r#"
		q.step({ { t = "kill", target = "Wolf" }, { t = "kill", target = "Boar" } })
		emit(names())
		rows({
			{ t = "kill", subject = "Boar" },
			{ t = "collect", npc = 7, npcName = "Kobold Miner", raw = { fromNpcs = { { npcName = "Kobold Tunneler" } } } },
			{ t = "kill", subject = "Murloc" },
			{ t = "interact", subject = "Cart" },
			{ t = "kill", subject = "Gnoll", status = "done" },
		})
		emit(names())
		q.click(PolestarStepButton, true)
		q.click(PolestarStepButton, false)
		emit(names())
	"#
	));
	assert_eq!(out[0], "Wolf, Boar");
	// Adaptive /tar fits all five names in order under 255 bytes (#6047).
	assert_eq!(out[1], "Wolf, Boar, Kobold M, Murl, Kobold T", "the step's own first; Boar not twice; each row's first name before any row's second; no interact or done row");
	assert_eq!(out[2], "Boar, Kobold Miner, Murloc, Kobold T", "cycling to Boar fits four names via adaptive /tar with leading entries promoted (#1316, #6047)");
}

#[test]
fn step_key_with_nothing_else_to_do_it_targets_the_while_you_re_here_mobs_an_item_keeps_the_key_an_npc_comes_first_1316() {
	let out = run(&format!(
		"{HERE_ROWS}{}",
		r#"
		local s = PolestarStepButton
		local function now() return { s:GetAttribute("type") or "nil", s:GetAttribute("item") or names() } end
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit(now())
		rows({ { t = "kill", subject = "Murloc" }, { t = "kill", subject = "Kobold Vermin" } })
		emit(now())
		q.step({ { t = "use", item = 900, quest = 9, oi = 1 } })
		emit(now())
		q.step({ { t = "talk", npc = 197, npcName = "Marshal McBride" } })
		emit(now())
	"#
	));
	assert_eq!(out[0], json!(["nil", ""]));
	assert_eq!(out[1], json!(["macro", "Murloc, Kobold Vermin"]), "no action of its own: the rows' mobs");
	assert_eq!(out[2], json!(["item", "item:900"]), "a use goal keeps its item");
	assert_eq!(out[3], json!(["macro", "Marshal McBride, Murloc, Kobold Vermin"]), "an NPC goal: its NPC first, the rows' mobs after (no place known: near, #1623)");
}

#[test]
fn step_key_with_nothing_else_to_do_the_nearest_while_you_re_here_row_s_quest_item_keeps_the_key_1316() {
	let out = run(&format!(
		"{HERE_ROWS}{}",
		r#"
		local s = PolestarStepButton
		local function now() return { s:GetAttribute("type") or "nil", s:GetAttribute("item") or names() } end
		q.items[902] = { name = "Murloc Lure", classID = 12, spell = 12 }
		q.specialItems[30] = 902
		q.addItem(0, 1, 902, 1)
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		rows({ { t = "kill", subject = "Murloc", quest = 30 }, { t = "kill", subject = "Kobold Vermin" } })
		emit(now())
		q.bags[0].slots[1] = nil
		rows({ { t = "kill", subject = "Murloc", quest = 30 }, { t = "kill", subject = "Kobold Vermin" } })
		emit(now())
	"#
	));
	assert_eq!(out[0], json!(["item", "item:902"]), "the nearest row's quest log item (ChooseQuestItem, #1156) keeps the key");
	assert_eq!(out[1], json!(["macro", "Murloc, Kobold Vermin"]), "not in the bags: the rows' mobs");
}

#[test]
fn step_key_while_you_re_here_names_past_the_macro_limit_are_left_out_never_the_step_s_own_1316() {
	let out = run(&format!(
		"{HERE_ROWS}{}",
		r#"
		-- 31 bytes a name with shared 30-byte prefix: adaptive /tar fits three (244 bytes), not four.
		local long = string.rep("W", 30)
		q.step({ { t = "kill", target = long .. "1" }, { t = "kill", target = long .. "2" } })
		rows({ { t = "kill", subject = long .. "3" }, { t = "kill", subject = long .. "4" } })
		emit({ #PolestarStepButton:GetAttribute("macrotext"), (names():gsub("W", "")) })
	"#
	));
	assert_eq!(out[0], json!([252, "1, 2, 3"]), "step names stay first while the overflowing row name is left out (#1316, #6047)");
}

#[test]
fn step_key_while_you_re_here_rows_that_change_in_a_fight_leave_the_macro_alone_until_it_ends_1316() {
	let out = run(&format!(
		"{HERE_ROWS}{}",
		r#"
		q.step({ { t = "kill", target = "Wolf" } })
		rows({ { t = "kill", subject = "Murloc" } })
		emit(names())
		q.combat(true)
		rows({ { t = "kill", subject = "Kobold Vermin" } })
		emit({ names(), Polestar.QoL.HasQueued("step") })
		q.combat(false)
		emit({ names(), Polestar.QoL.HasQueued("step") })
	"#
	));
	assert_eq!(out[0], "Wolf, Murloc");
	assert_eq!(out[1], json!(["Wolf, Murloc", true]), "in combat the macro stays, the change waits");
	assert_eq!(out[2], json!(["Wolf, Kobold Vermin", false]), "applied once combat ends");
}

#[test]
fn step_key_with_behavior_whileherestepkey_off_it_targets_only_the_step_s_own_1316() {
	let out = run(&format!(
		"{HERE_ROWS}{}",
		r#"
		q.step({ { t = "kill", target = "Wolf" } })
		rows({ { t = "kill", subject = "Murloc" } })
		Polestar.Set("behavior.whileHereStepKey", false)
		stub.runTimers()
		emit(names())
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit(PolestarStepButton:GetAttribute("type") or "nil")
		Polestar.Set("behavior.whileHereStepKey", true)
		stub.runTimers()
		emit(names())
	"#
	));
	assert_eq!(out, vec![json!("Wolf"), json!("nil"), json!("Murloc")]);
}

// #1182: in Forever's combat restrictions the target's name can be a secret value, and comparing one throws
// ("attempt to compare a secret string value"). The interact stage reads a secret name as unknown and never
// compares it: the NPC id still matches the step's NPC, and a target known only by a secret name is not matched.
// Lua 5.1 has no secret type, so the stub marks a name secret through issecretvalue: a stage that matched on it
// compared it.
#[test]
fn step_key_interact_stage_never_compares_a_secret_target_name_the_npc_id_still_matches_1182() {
	let out = run(r#"
		local secret = {}
		function issecretvalue(v) return type(v) == "string" and secret[v] ~= nil end
		q.bindings["CLICK PolestarStepButton:LeftButton"] = { "F" }
		local function key() stub.runTimers(); return q.overrides.F or "step" end
		set("stepInteract", true)
		q.step({ { t = "talk", npc = 197, npcName = "Marshal McBride" }, { t = "kill", target = "Kobold Vermin", quest = 8, oi = 1 } })
		secret["Marshal McBride"], secret["Kobold Vermin"] = true, true
		local out = {}
		-- the step's NPC by its id: interact, the secret name unread
		q.target = { name = "Marshal McBride", npc = 197 }
		stub.fire("PLAYER_TARGET_CHANGED")
		out.byId = key()
		-- no readable id, only the secret name: the step key's own action
		q.target = { name = "Marshal McBride" }
		stub.fire("PLAYER_TARGET_CHANGED")
		out.byName = key()
		-- a dead mob known only by its secret name: no loot match
		q.target = { name = "Kobold Vermin", dead = true }
		stub.fire("PLAYER_TARGET_CHANGED")
		out.corpse = key()
		emit(out)
	"#);
	assert_eq!(out[0], json!({ "byId": "INTERACTTARGET", "byName": "step", "corpse": "step" }));
}

#[test]
fn mark_target_switched_off_on_the_target_button_and_step_key_put_a_skull_on_a_live_hostile_mob_and_a_star_on_an_npc_friendly_or_neutral_never_take_one_off_and_clear_the_target_only_out_of_combat() {
	let out = run(r#"
		local t, s = PolestarTargetButton, PolestarStepButton
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		emit({ t:GetAttribute("macrotext"), s:GetAttribute("macrotext") })
		set("markTarget", true)
		emit({ t:GetAttribute("macrotext"), s:GetAttribute("macrotext") })
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(s:GetAttribute("macrotext"))
		set("markTarget", false)
		emit(s:GetAttribute("macrotext"))
		local long = {}
		for i = 1, 5 do long[i] = string.rep("N", 50) .. i end
		emit(Polestar.QoL.Buttons.TargetMacro(long, 1, "/tm [@target,harm,nodead] !8"))
	"#);
	let plain = |name: &str| format!("/cleartarget [nocombat][dead]\n/targetexact {name}\n/cleartarget [dead]");
	assert_eq!(out[0], json!([kill_macro("Kobold Vermin"), kill_macro("Kobold Vermin")]), "switched off");
	// Cleared first: when no name is in range, nothing is left targeted to mark.
	// Not in a fight, where clearing the target would stop melee and Auto Shot.
	let skull = kill_macro("Kobold Vermin") + "\n/tm [@target,harm,nodead] !8";
	assert_eq!(out[1], json!([skull, skull]));
	assert_eq!(out[2], (plain("Marshal Dughan") + "\n/tm [@target,exists,nodead,nocombat][@target,noharm,nodead] !1").as_str());
	assert_eq!(out[3], plain("Marshal Dughan").as_str(), "turned off again");
	let long = text(&out[4]);
	assert!(long.len() <= 255, "fits a macro");
	assert!(long.starts_with(&format!("/cleartarget [nocombat][dead]\n/targetexact {}1\n", "N".repeat(50))), "the preferred name stays first when names are dropped");
	assert!(long.ends_with("\n/cleartarget [dead]\n/tm [@target,harm,nodead] !8"), "and the mark stays last");
}

// The target button, its rows and the step key: a left click targets (and marks), a right click does the same and
// pings for the group (Fitz, 2026-11-27, from uNBEx's idea), whatever "Ping what they target" says (off by default:
// the left click pings too only with it on). Both macros are attributes: macrotext / macrotext2. The rare button
// always pings.
#[test]
fn right_click_on_the_target_button_and_the_step_key_pings_mobs_and_npcs_the_left_click_never_does_the_rare_button_always_pings_the_mark_last() {
	let script = r#"
		local t, s, r = PolestarTargetButton, PolestarStepButton, PolestarRareButton
		local nearby = { "Thuros Lightfingers" }
		Polestar.Rares = { Nearby = function() return nearby end }
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		local function both(b) return { b:GetAttribute("macrotext"), b:GetAttribute("macrotext2"), b:GetAttribute("type"), b:GetAttribute("type2") } end
		emit({ Polestar.GetDefault("qol.pingTarget"), Polestar.GetDefault("qol.markTarget"), r:GetAttribute("macrotext"), r:GetAttribute("macrotext2") or false })
		emit({ both(t), both(s) })
		set("markTarget", true)
		emit({ both(t), both(s) })
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit({ both(t), both(s) })
		local long = {}
		for i = 1, 5 do long[i] = string.rep("N", 50) .. i end
		emit(Polestar.QoL.Buttons.TargetMacro(long, 1, "/tm [@target,harm,nodead] !8", Polestar.QoL.Buttons.PingLine()))
	"#;
	let plain = |name: &str| format!("/cleartarget [nocombat][dead]\n/targetexact {name}\n/cleartarget [dead]");
	let out = run_with(script, "SLASH_PING1 = \"/ping\"", None);
	let ping = |name: &str| plain(name) + "\n/ping [@target]";
	assert_eq!(
		out[0],
		json!([false, true, ping("Thuros Lightfingers"), false]),
		"Ping what they target is off by default, marking on (Fitz, 2026-11-13), the rare button always pings on its left click"
	);
	let both = |left: &str, right: &str| json!([[left, right, "macro", "macro"], [left, right, "macro", "macro"]]);
	let vermin = kill_macro("Kobold Vermin");
	let vermin_ping = vermin.clone() + "\n/ping [@target]";
	assert_eq!(out[1], both(&vermin, &vermin_ping), "left: no ping; right: the same with the ping, at once (no setting)");
	let marked = vermin.clone() + "\n/tm [@target,harm,nodead] !8";
	let pinged = vermin_ping + "\n/tm [@target,harm,nodead] !8";
	assert_eq!(out[2], both(&marked, &pinged), "the ping right after the target, the mark last");
	let star = "\n/tm [@target,exists,nodead,nocombat][@target,noharm,nodead] !1";
	assert_eq!(out[3], both(&(plain("Marshal Dughan") + star), &(ping("Marshal Dughan") + star)), "an NPC goal's NPC is pinged too, the star last");
	let long = text(&out[4]);
	assert!(long.len() <= 255, "fits a macro");
	assert!(long.ends_with("\n/cleartarget [dead]\n/ping [@target]\n/tm [@target,harm,nodead] !8"), "names are dropped, never the ping or the mark");
	// A localized command word is used as the client gives it; without the command, the right click does what the left one does.
	let out = run_with(script, "SLASH_PING1 = \"/пинг\"", None);
	assert_eq!(out[1][0][1], json!(kill_macro("Kobold Vermin") + "\n/пинг [@target]"));
	assert_eq!(out[1][0][0], json!(kill_macro("Kobold Vermin")), "the left click stays plain");
	let out = run_with(script, "SLASH_PING1 = nil", None);
	assert_eq!(out[1], both(&kill_macro("Kobold Vermin"), &kill_macro("Kobold Vermin")));
	assert_eq!(out[0][2], json!(plain("Thuros Lightfingers")));
}

// The right click ping is the player's own explicit act: it goes out whatever the group (the raid's own callouts stay
// the raid's: a raid member without lead or assist still gets no raid icon, but the ping is a click away).
#[test]
fn right_click_pings_in_a_group_and_in_a_raid_whoever_leads_the_left_click_and_the_rare_button_as_they_were() {
	let out = run_with(
		r#"
		local t, s, r = PolestarTargetButton, PolestarStepButton, PolestarRareButton
		Polestar.Rares = { Nearby = function() return { "Thuros Lightfingers" } end }
		local g = { raid = false, party = false, lead = false, assist = false }
		function IsInRaid() return g.raid end
		function IsInGroup() return g.party or g.raid end
		function UnitIsGroupLeader() return g.lead end
		function UnitIsGroupAssistant() return g.assist end
		local function has(b, attr) return (b:GetAttribute(attr) or ""):find("/ping", 1, true) ~= nil end
		local function now()
			stub.fire("GROUP_ROSTER_UPDATE") stub.runTimers()
			return { { has(t, "macrotext"), has(t, "macrotext2") }, { has(s, "macrotext"), has(s, "macrotext2") }, { has(r, "macrotext"), has(r, "macrotext2") } }
		end
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		Polestar.Fire("RARE_NEARBY")
		emit(now())
		g.party = true
		emit(now())
		g.raid = true
		emit(now())
		g.assist = true
		emit(now())
	"#,
		"SLASH_PING1 = \"/ping\"",
		None,
	);
	let always = json!([[false, true], [false, true], [true, false]]);
	for (i, who) in ["alone", "a party member who doesn't lead", "a raid member without lead or assist", "an assistant"].iter().enumerate() {
		assert_eq!(out[i], always, "{who}: the target button and the step key ping on the right click only, the rare button on its left");
	}
}

// In a fight the attributes stand as they were (the secure frames refuse changes), both clicks still run what was
// prepared, and the change lands when the fight ends.
#[test]
fn right_click_and_left_click_macros_stand_in_a_fight_and_both_clicks_run_them_the_new_names_follow_after_it() {
	let out = run_with(
		r#"
		local t, s = PolestarTargetButton, PolestarStepButton
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		stub.runTimers()
		local function both(b) return { b:GetAttribute("macrotext"), b:GetAttribute("macrotext2"), b:GetAttribute("type"), b:GetAttribute("type2") } end
		local function ran(b, mouse)
			for k in pairs(q.ran) do rawset(q.ran, k, nil) end
			q.mouseClick(b, mouse)
			return q.ran[1] and q.ran[1][2] or false
		end
		local before = { both(t), both(s) }
		q.combat(true)
		q.step({ { t = "kill", target = "Hogger", quest = 8, oi = 1 } })
		stub.runTimers()
		emit({ before = before, during = { both(t), both(s) } })
		emit({ left = ran(t, "LeftButton"), right = ran(t, "RightButton"), stepLeft = ran(s, "LeftButton"), stepRight = ran(s, "RightButton") })
		q.combat(false)
		stub.runTimers()
		emit({ both(t), both(s) })
	"#,
		"SLASH_PING1 = \"/ping\"",
		None,
	);
	assert_eq!(out[0]["during"], out[0]["before"], "in combat the attributes are unchanged");
	let plain = |name: &str| kill_macro(name);
	let ping = |name: &str| plain(name) + "\n/ping [@target]";
	assert_eq!(out[1]["left"], json!(plain("Kobold Vermin")), "a left click in combat: the prepared macro, no ping");
	assert_eq!(out[1]["right"], json!(ping("Kobold Vermin")), "a right click in combat: the prepared ping macro");
	assert_eq!(out[1]["stepLeft"], json!(plain("Kobold Vermin")));
	assert_eq!(out[1]["stepRight"], json!(ping("Kobold Vermin")));
	let after = json!([[plain("Hogger"), ping("Hogger"), "macro", "macro"], [plain("Hogger"), ping("Hogger"), "macro", "macro"]]);
	assert_eq!(out[2], after, "the new names land when the fight ends");
}

// A right click on a living unit of one of the names takes the next one of that name, as the left click does
// (Buttons.WireCycle), with the ping; the prepared macros come back after the press.
#[test]
fn right_click_on_a_living_unit_of_the_name_cycles_to_the_next_one_with_the_ping_and_the_macros_come_back() {
	let out = run_with(
		r#"
		local t = PolestarTargetButton
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		stub.runTimers()
		local prepared = { t:GetAttribute("macrotext"), t:GetAttribute("macrotext2") }
		q.target = { name = "Kobold Vermin", hostile = true }
		local seen
		q.ran = setmetatable({}, { __newindex = function(tbl, k, v) rawset(tbl, k, v) seen = { v[2], t:GetAttribute("macrotext"), t:GetAttribute("macrotext2") } end })
		q.mouseClick(t, "RightButton")
		emit({ prepared = prepared, during = seen, after = { t:GetAttribute("macrotext"), t:GetAttribute("macrotext2") } })
	"#,
		"SLASH_PING1 = \"/ping\"",
		None,
	);
	let o = &out[0];
	let keep = "/targetexact Kobold Vermin\n/targetexact [noharm] Kobold Vermin\n/cleartarget [dead][noharm]\n/ping [@target]";
	assert_eq!(o["during"][0], json!(keep), "the press keeps the target out of the clear and pings");
	assert_eq!(o["during"][1], o["prepared"][0], "the left click's macro is not touched by a right click");
	assert_eq!(o["after"], o["prepared"], "both prepared macros are back after the press");
}

// #4252 ("Polestar has been blocked from an action only available to the Blizzard UI" with the game's ping hotkey,
// also on a click in the target list): the game's ping key can be a mouse button, and a press of it over a Polestar
// secure button used to fire that button's click, so its PreClick/PostClick hooks and their calls. The buttons now
// answer the left and the right button only: any other mouse button runs nothing, calls no raid icon function and
// leaves the macros alone, in a fight and out of it.
#[test]
fn secure_buttons_answer_only_the_left_and_the_right_button_so_the_game_s_ping_key_on_a_mouse_button_runs_nothing_4252() {
	let out = run_with(
		r#"
		set("markTarget", true)
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		Polestar.Rares = { Nearby = function() return { "Thuros Lightfingers" } end }
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		local calls = 0
		function SetRaidTarget() calls = calls + 1 end
		local B = Polestar.QoL.Buttons
		local names = { PolestarTargetButton, PolestarStepButton, PolestarRareButton, PolestarQuestItemButton, PolestarHearthButton, B.rows[1] }
		local clicks = {}
		for i, b in ipairs(names) do
			local keys = {}
			for k in pairs(b.clicks) do keys[#keys + 1] = k end
			table.sort(keys)
			clicks[i] = table.concat(keys, ",")
		end
		local snapshot = {}
		for i, b in ipairs(names) do snapshot[i] = (b:GetAttribute("macrotext") or "") .. "|" .. (b:GetAttribute("macrotext2") or "") end
		local function sweep(label)
			local o = {}
			for _, mouse in ipairs({ "Button4", "Button5", "MiddleButton" }) do
				for _, b in ipairs(names) do
					for k in pairs(q.ran) do rawset(q.ran, k, nil) end
					q.target = { name = "Harvest Sentry", hostile = true, guid = "S", mark = 5 }
					q.mouseClick(b, mouse)
					if q.ran[1] then o[#o + 1] = label .. " " .. mouse .. " " .. b:GetName() end
				end
			end
			return o
		end
		local ran = sweep("calm")
		q.combat(true)
		for _, v in ipairs(sweep("fight")) do ran[#ran + 1] = v end
		q.combat(false)
		local unchanged = true
		for i, b in ipairs(names) do
			if snapshot[i] ~= (b:GetAttribute("macrotext") or "") .. "|" .. (b:GetAttribute("macrotext2") or "") then unchanged = false end
		end
		emit({ clicks = clicks, ran = ran, calls = calls, unchanged = unchanged })
	"#,
		"SLASH_PING1 = \"/ping\"",
		None,
	);
	let o = &out[0];
	assert_eq!(o["clicks"].as_array().unwrap().len(), 6, "the target button, the step key, the rare button, the quest item, the Hearthstone and a target list row");
	for (i, clicks) in o["clicks"].as_array().unwrap().iter().enumerate() {
		assert_eq!(clicks, "LeftButtonDown,LeftButtonUp,RightButtonDown,RightButtonUp", "button {i} is registered for the left and the right button only");
	}
	assert!(o["ran"] == json!({}) || o["ran"] == json!([]), "no other mouse button runs an action: {}", o["ran"]);
	assert_eq!(o["calls"], json!(0), "none of their hooks calls SetRaidTarget");
	assert_eq!(o["unchanged"], json!(true), "the macros are left alone");
}

// "Ping what they target" (qol.pingTarget) is back in 0.4.4.2 (0.4.4 had dropped it with a migration, which is gone
// too): a 0.4.3.1 save that has it on keeps it, in the settings in use and in the saved profiles, and the left click
// pings again. (The whole addon: the migration registry is Core/Profiles.lua's.)
#[test]
fn a_saved_ping_what_they_target_survives_the_load_no_migration_drops_it() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: "SLASH_PING1 = \"/ping\"".into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), "PolestarDB = { schema = 1, settings = { qol = { pingTarget = true } }, profiles = { Alt = { qol = { pingTarget = true } } } }".into())],
		login: true,
		script: r#"
			emit({
				on = Polestar.Get("qol.pingTarget"),
				alt = PolestarDB.profiles.Alt.qol.pingTarget,
				migration = PolestarDB.migrations and PolestarDB.migrations.pingTargetGone or false,
				ping = Polestar.QoL.Buttons.QuestPingLine() or false,
			})
		"#
		.into(),
	});
	assert_eq!(out[0], json!({ "on": true, "alt": true, "migration": false, "ping": "/ping [@target]" }), "the saved value stays, no migration ran");
}

#[test]
fn mark_target_the_icon_for_mobs_and_for_npcs_is_a_setting_a_new_one_each_press_skips_the_other_s_and_leaves_a_marked_npc_as_it_is() {
	let out = run(r#"
		local t, s = PolestarTargetButton, PolestarStepButton
		set("markTarget", true)
		set("markMob", "7")
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		emit(t:GetAttribute("macrotext"))
		set("markNpc", "cycle")
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		local seen = {}
		for i = 1, 8 do
			seen[i] = s:GetAttribute("macrotext"):match("[~!]%d$")
			q.click(s, true)
			q.click(s, false)
		end
		emit(seen)
		set("markMob", "cycle")
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		q.click(t, false)
		emit({ t:GetAttribute("macrotext"):match("[~!]%d$"), s:GetAttribute("macrotext"):match("[~!]%d$") })
		-- both cycle: the next NPC gets the next icon, not the mob's
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(s:GetAttribute("macrotext"):match("[~!]%d$"))
		set("markNpc", "bogus")
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(s:GetAttribute("macrotext"))
	"#);
	assert_eq!(out[0], kill_macro("Kobold Vermin") + "\n/tm [@target,harm,nodead] !7");
	assert_eq!(out[1], json!(["~1", "~2", "~3", "~4", "~5", "~6", "~8", "~1"]), "cycles, skipping the mobs' icon");
	assert_eq!(out[2], json!(["~2", "~2"]), "the target button and the step key share the cycle");
	assert_eq!(out[3], "~2", "one count for both kinds: the NPC press after the mob's goes on from it");
	assert_eq!(
		out[4], "/cleartarget [nocombat][dead]\n/targetexact Marshal Dughan\n/cleartarget [dead]\n/tm [@target,exists,nodead,nocombat][@target,noharm,nodead] !1",
		"an unknown setting falls back to the star"
	);
}

// Mark what they target in a group. A fake group (IsInRaid, IsInGroup, UnitIsGroupLeader/Assistant; SECRET reads
// as a secret value) and press(macro, unit), which runs the macro's /tm line the way the client's TARGET_MARKER
// handler does (Blizzard_ChatFrameBase/Shared/SlashCommands.lua): "!n" skips a unit that has icon n, "~n" one that
// has any icon.
const MARK_GROUP: &str = r#"
local B = Polestar.QoL.Buttons
local SECRET = {}
function issecretvalue(v) return v == SECRET end
local group = { raid = false, party = false, lead = false, assist = false }
function IsInRaid() return group.raid end
function IsInGroup() return group.party or group.raid end
function UnitIsGroupLeader(unit) assert(unit == "player") return group.lead end
function UnitIsGroupAssistant(unit) assert(unit == "player") return group.assist end
local function regroup(g)
	for k, v in pairs(g) do group[k] = v end
	stub.fire("GROUP_ROSTER_UPDATE")
	stub.runTimers()
end
local function press(macro, unit)
	local cond, marker = (macro or ""):match("\n/tm %[@target,([^%]]*)%] (%S+)$")
	if not cond then return unit.icon end
	if cond:find("harm") and not unit.hostile then return unit.icon end
	if cond:find("nodead") and unit.dead then return unit.icon end
	local n = tonumber(marker:match("%d+"))
	if marker:find("^!") then
		if unit.icon == n then return unit.icon end
	elseif marker:find("^~") then
		if unit.icon ~= nil then return unit.icon end
	end
	unit.icon = n ~= 0 and n or nil
	return unit.icon
end
local function tm(b) return (b:GetAttribute("macrotext") or ""):match("\n(/tm [^\n]*)$") or false end
q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
"#;

fn run_group(script: &str) -> Vec<Value> {
	run(&format!("{MARK_GROUP}{script}"))
}

const SKULL: &str = "/tm [@target,harm,nodead] !8";
const SKULL_FREE: &str = "/tm [@target,harm,nodead] ~8";

#[test]
fn mark_target_alone_the_skull_goes_on_a_hostile_mob_a_second_press_never_takes_it_off_and_friendlies_and_corpses_are_never_marked() {
	let out = run_group(
		r#"
		local t, s = PolestarTargetButton, PolestarStepButton
		local default = Polestar.GetDefault("qol.markTarget")
		set("markTarget", false)
		emit({ default, tm(t), tm(s) })
		set("markTarget", true)
		emit({ B.MarkRight(), tm(t), tm(s) })
		local mob, starred = { hostile = true }, { hostile = true, icon = 1 }
		local m = t:GetAttribute("macrotext")
		emit({ press(m, mob), press(m, mob), press(s:GetAttribute("macrotext"), mob), press(m, starred) })
		emit({ press(m, { hostile = false }) or false, press(m, { hostile = true, dead = true }) or false })
	"#,
	);
	assert_eq!(out[0], json!([true, false, false]), "on by default (Fitz, 2026-11-13); switched off, no mark");
	assert_eq!(out[1], json!(["set", SKULL, SKULL]));
	assert_eq!(out[2], json!([8, 8, 8, 8]), "a second press keeps the skull");
	assert_eq!(out[3], json!([false, false]), "a friendly unit fails [harm], a corpse [nodead]");
}

#[test]
fn mark_target_a_party_leader_marks_as_alone_another_member_only_marks_a_unit_with_no_icon_yet() {
	let out = run_group(
		r#"
		local t, s = PolestarTargetButton, PolestarStepButton
		set("markTarget", true)
		set("guideNameTarget", true)
		regroup({ party = true, lead = true })
		emit({ B.MarkRight(), tm(t), tm(s) })
		regroup({ lead = false })
		emit({ B.MarkRight(), tm(t), tm(s), B.GuideNameMacro({ t = "kill", subject = "Kobold Vermin" }):match("[~!]%d$") })
		local mine, theirs = { hostile = true }, { hostile = true, icon = 1 }
		emit({ press(t:GetAttribute("macrotext"), mine), press(t:GetAttribute("macrotext"), mine), press(s:GetAttribute("macrotext"), theirs) })
	"#,
	);
	assert_eq!(out[0], json!(["set", SKULL, SKULL]));
	assert_eq!(out[1], json!(["free", SKULL_FREE, SKULL_FREE, "~8"]), "objective clicks follow too");
	assert_eq!(out[2], json!([8, 8, 1]), "someone else's star stays");
}

#[test]
fn mark_target_in_a_raid_only_the_leader_and_assistants_mark_and_a_secret_group_value_marks_nothing() {
	let out = run_group(
		r#"
		local t = PolestarTargetButton
		set("markTarget", true)
		for _, g in ipairs({ { raid = true }, { assist = true }, { assist = false, lead = true },
			{ lead = SECRET }, { raid = SECRET, party = true, lead = false } }) do
			regroup(g)
			emit({ B.MarkRight() or false, tm(t) })
		end
		regroup({ raid = false, party = false, lead = false })
		emit({ B.MarkRight(), tm(t) })
	"#,
	);
	assert_eq!(Value::Array(out), json!([[false, false], ["set", SKULL], ["set", SKULL], [false, false], [false, false], ["set", SKULL]]));
}

#[test]
fn mark_target_a_group_change_in_combat_leaves_the_macros_alone_and_applies_once_the_fight_ends() {
	let out = run_group(
		r#"
		local t, s = PolestarTargetButton, PolestarStepButton
		set("markTarget", true)
		q.combat(true)
		regroup({ party = true })
		emit({ tm(t), tm(s) })
		q.combat(false)
		stub.runTimers()
		emit({ tm(t), tm(s) })
	"#,
	);
	assert_eq!(out[0], json!([SKULL, SKULL]));
	assert_eq!(out[1], json!([SKULL_FREE, SKULL_FREE]));
}

#[test]
fn mark_target_the_target_button_tooltip_says_what_a_press_marks_while_marking_is_on() {
	let out = run_group(
		r#"
		set("targetSimple", true) -- the single button's tooltip
		local t = PolestarTargetButton
		local function hint()
			stub.RunScript(t, "OnEnter")
			for _, line in ipairs(GameTooltip.lines) do if line:find("^Marks") then return line end end
			return false
		end
		emit(hint())
		set("markTarget", true)
		emit(hint())
		regroup({ party = true })
		emit(hint())
		regroup({ party = false, raid = true })
		emit(hint())
	"#,
	);
	assert_eq!(out[0], json!(false), "nothing while marking is off");
	assert!(text(&out[1]).starts_with("Marks it with |TInterface\\TargetingFrame\\UI-RaidTargetingIcon_8:0|t "), "{}", out[1]);
	assert!(text(&out[2]).ends_with("if it has no icon yet: you don't lead the party."), "{}", out[2]);
	assert_eq!(out[3], "Marks nothing: in a raid only the leader and assistants set icons.");
}

// Every CLICK binding in Bindings.xml shows its label in the key bindings window, and the step key's button is
// there from login (the travel button is made with the route's first cast leg: tests/nav-prompts.rs).
#[test]
fn key_bindings_each_click_binding_has_its_label_and_the_step_key_its_button_from_login() {
	let xml = std::fs::read_to_string(addons_dir().join("Polestar").join("Bindings.xml")).unwrap();
	let re = regex::Regex::new(r#"name="CLICK (\w+):LeftButton""#).unwrap();
	let names: Vec<String> = re.captures_iter(&xml).map(|m| m[1].to_string()).collect();
	assert!(names.iter().any(|n| n == "PolestarStepButton"));
	let list = names.iter().map(|n| format!("'{n}'")).collect::<Vec<_>>().join(", ");
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: r#"
			local labels = {}
			for _, n in ipairs({ __NAMES__ }) do
				local l = _G["BINDING_NAME_CLICK " .. n .. ":LeftButton"]
				labels[n] = type(l) == "string" and l ~= "" and not l:find("^CLICK ")
			end
			emit({ labels = labels, step = PolestarStepButton ~= nil })
		"#
		.replace("__NAMES__", &list),
		..Default::default()
	});
	let r = &out[0];
	for n in &names {
		assert_eq!(r["labels"][n.as_str()], true, "{n} has a label");
	}
	assert_eq!(r["step"], true, "the step key's button exists from login");
}

// Every Lua key binding in Bindings.xml (not the CLICK ones above) has its label in the key bindings window and the
// Polestar.Bindings function it calls (the two mark keys among them).
#[test]
fn key_bindings_each_lua_binding_has_its_label_and_its_function() {
	let xml = std::fs::read_to_string(addons_dir().join("Polestar").join("Bindings.xml")).unwrap();
	let re = regex::Regex::new(r#"name="(POLESTAR_\w+)"[^>]*>\s*Polestar\.Bindings\.(\w+)\(\)"#).unwrap();
	let pairs: Vec<(String, String)> = re.captures_iter(&xml).map(|m| (m[1].to_string(), m[2].to_string())).collect();
	for want in ["POLESTAR_MARK_JUNK", "POLESTAR_MARK_KEEP"] {
		assert!(pairs.iter().any(|(n, _)| n == want), "{want} is in Bindings.xml");
	}
	let list = pairs.iter().map(|(n, f)| format!("{{ '{n}', '{f}' }}")).collect::<Vec<_>>().join(", ");
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: r#"
			local ok = {}
			for _, p in ipairs({ __PAIRS__ }) do
				local l = _G["BINDING_NAME_" .. p[1]]
				ok[p[1]] = type(l) == "string" and l ~= "" and l ~= p[1] and type(Polestar.Bindings[p[2]]) == "function"
			end
			emit(ok)
		"#
		.replace("__PAIRS__", &list),
		..Default::default()
	});
	for (n, _) in &pairs {
		assert_eq!(out[0][n.as_str()], true, "{n} has a label and its function");
	}
}

#[test]
fn target_button_a_name_with_a_line_break_or_other_control_character_never_reaches_the_macro_from_the_guide_or_from_questdb_a_pack_could_hide_run_in_it() {
	let out = run(r#"
		local t = PolestarTargetButton
		q.step({
			{ t = "kill", target = "Kobold Vermin\n/run SendMail(\"Thief\", \"x\", \"\")", quest = 7, oi = 1 },
			{ t = "kill", target = "Kobold Worker\r/script SetSendMailMoney(1)", quest = 7, oi = 2 },
		})
		emit({ t:GetAttribute("macrotext") or "nil", t:IsShown() })
		Polestar.QuestDB = {
			IsLoaded = function() return true end,
			GetObjectiveMobs = function() return { "Kobold Laborer", "Tunnel Rat\n/run X()" } end,
		}
		Polestar.Fire("QUESTDB_LOADED")
		q.step({ { t = "collect", item = 950, itemName = "Candle", quest = 7, oi = 3 } })
		stub.runTimers()
		emit(t:GetAttribute("macrotext"))
		emit(Polestar.QoL.Buttons.TargetMacro({ "Kobold Laborer", "Bad\n/run X()" }, 2))
	"#);
	assert_eq!(out[0], json!(["nil", false]), "only unsafe names: no macro, no button");
	assert_eq!(out[1], "/cleartarget [nocombat][dead]\n/targetexact Kobold Laborer\n/cleartarget [dead]");
	assert_eq!(out[2], "/cleartarget [nocombat][dead]\n/targetexact Kobold Laborer\n/cleartarget [dead]", "TargetMacro itself drops an unsafe name");
}

#[derive(Clone, Copy, Debug, PartialEq)]
struct Unit {
	name: &'static str,
	dead: bool,
	harm: bool,
	yd: i32,
}

// Plays a target macro the way the client does: /targetexact takes the nearest unit with the name, alive or
// dead, and keeps the target when none matches; while the target already has the name it moves on to the next
// one out (the nearest again after the farthest); [dead], [noharm], [noexists] and [nocombat] test the current
// target and the fight, and the line runs when any bracket holds.
fn play_macro(text: &str, units: &[Unit], target: Option<Unit>, combat: bool) -> Option<String> {
	play_macro_unit(text, units, target, combat).map(|t| format!("{}{}", t.name, if t.dead { " (dead)" } else { "" }))
}

fn play_macro_unit(text: &str, units: &[Unit], target: Option<Unit>, combat: bool) -> Option<Unit> {
	let line_re = regex::Regex::new(r"^(/\w+)((?:\s*\[[^\]]*\])*)\s*(.*)$").unwrap();
	let cond_re = regex::Regex::new(r"\[([^\]]*)\]").unwrap();
	let mut target = target;
	for line in text.split('\n') {
		let m = line_re.captures(line).unwrap();
		let holds = |cond: &str| match cond {
			"dead" => target.is_some_and(|t| t.dead),
			"noharm" => !target.is_some_and(|t| t.harm),
			"noexists" => target.is_none(),
			"nocombat" => !combat,
			_ => panic!("unknown condition {cond}"),
		};
		let conds: Vec<&str> = cond_re.captures_iter(m.get(2).unwrap().as_str()).map(|c| c.get(1).unwrap().as_str()).collect();
		if !conds.is_empty() && !conds.iter().any(|c| holds(c)) {
			continue;
		}
		match &m[1] {
			"/cleartarget" => target = None,
			"/targetexact" => {
				let name = &m[3];
				let named = || units.iter().filter(move |u| u.name == name);
				let nearest = named().min_by_key(|u| u.yd);
				let next = match target {
					Some(t) if t.name == name => named().filter(|u| u.yd > t.yd).min_by_key(|u| u.yd).or(nearest),
					_ => nearest,
				};
				target = next.copied().or(target);
			}
			"/tar" => {
				let prefix = m[3].to_lowercase();
				let matches = |u: &&Unit| u.name.to_lowercase().starts_with(&prefix);
				let named = || units.iter().filter(matches);
				let nearest = named().min_by_key(|u| u.yd);
				let next = match target {
					Some(t) if t.name.to_lowercase().starts_with(&prefix) => named().filter(|u| u.yd > t.yd).min_by_key(|u| u.yd).or(nearest),
					_ => nearest,
				};
				target = next.copied().or(target);
			}
			_ => panic!("unexpected command {line}"),
		}
	}
	target
}

#[test]
fn kill_targets_skip_a_friendly_namesake_but_talk_and_item_targets_can_be_friendly() {
	let out = run(r#"
		local name = "Hatefury Hellcaller"
		q.step({ { t = "kill", target = name } })
		for _, button in ipairs({ PolestarTargetButton, PolestarStepButton, PolestarTargetRow1 }) do
			emit(button:GetAttribute("macrotext"))
		end
		q.step({ { t = "talk", npcName = name } })
		emit(PolestarTargetButton:GetAttribute("macrotext"))
		q.step({ { t = "use", item = 13892, fromNpcs = { { npcName = name } } } })
		emit(PolestarTargetButton:GetAttribute("macrotext"))
	"#);
	let pet = Unit { name: "Hatefury Hellcaller", dead: false, harm: false, yd: 3 };
	let mob = Unit { harm: true, yd: 10, ..pet };
	for macro_text in &out[..3] {
		for combat in [false, true] {
			assert_eq!(play_macro_unit(text(macro_text), &[pet, mob], None, combat), Some(mob));
			assert_eq!(play_macro_unit(text(macro_text), &[pet], None, combat), None);
		}
	}
	for macro_text in &out[3..] {
		assert_eq!(play_macro_unit(text(macro_text), &[pet], None, false), Some(pet));
	}
}

// #4433: a kill goal's NPC friendly to the character's side (the compiled `npcFaction`: "AH", or the side's "A" or
// "H") keeps the plain lookup, so the friendly unit alone is still targeted (Lazy Peon, Mountaineer Dolf); the other
// side's NPC and a kill with no mark keep the retry. The mark is on the goal: the Codex is never asked or loaded.
#[test]
fn kill_targets_of_an_npc_friendly_to_the_character_s_side_by_the_goal_s_mark_keep_the_plain_lookups() {
	let out = run(r#"
		local side = "Horde"
		UnitFactionGroup = function() return side, side end
		Polestar.Set("lookup.enabled", true)
		local asked = 0
		Polestar.Codex = {
			IsLoaded = function() return false end,
			Load = function() asked = asked + 1; return false end,
			Npc = function() asked = asked + 1 end,
		}
		local function macros(goal)
			q.step({ goal })
			stub.runTimers()
			local out = {}
			for _, button in ipairs({ PolestarTargetButton, PolestarStepButton, PolestarTargetRow1 }) do
				out[#out + 1] = button:GetAttribute("macrotext") or false
			end
			emit(out)
		end
		local function peon(mark) return { t = "kill", quest = 5441, target = "Lazy Peon", npc = 10556, npcFaction = mark } end
		macros(peon("H"))
		-- A press on a living Lazy Peon moves on from it (Buttons.WireCycle).
		local pressed = {}
		for _, button in ipairs({ PolestarTargetButton, PolestarStepButton, PolestarTargetRow1 }) do
			q.target = { name = "Lazy Peon", hostile = false }
			q.ran = {}
			q.keyClick(button)
			pressed[#pressed + 1] = q.ran[1] and q.ran[1][2] or false
		end
		q.target = false
		emit(pressed)
		side = "Alliance"
		macros({ t = "kill", quest = 5625, target = "Mountaineer Dolf", npc = 12427, npcFaction = "A" })
		macros(peon("H"))
		macros(peon("AH"))
		macros(peon(nil))
		stub.runTimers()
		emit(asked)
	"#);
	let plain = |name: &str| format!("/cleartarget [nocombat][dead]\n/targetexact {name}\n/cleartarget [dead]");
	assert_eq!(out[0], json!(vec![plain("Lazy Peon"); 3]), "a Horde character's Lazy Peon (H)");
	assert_eq!(out[1], json!(vec!["/targetexact Lazy Peon\n/cleartarget [dead]"; 3]), "a press on a living Lazy Peon keeps the plain lookup on the button, the step key and the row");
	assert_eq!(out[2], json!(vec![plain("Mountaineer Dolf"); 3]), "an Alliance character's Mountaineer Dolf (A)");
	assert_eq!(out[3], json!(vec![kill_macro("Lazy Peon"); 3]), "the other side's NPC keeps the retry");
	assert_eq!(out[4], json!(vec![plain("Lazy Peon"); 3]), "friendly to both sides (AH)");
	assert_eq!(out[5], json!(vec![kill_macro("Lazy Peon"); 3]), "no mark: hostile assumed, the retry");
	assert_eq!(out[6], json!(0), "the Codex is never asked or loaded, with Lookup on");
	let peon = Unit { name: "Lazy Peon", dead: false, harm: false, yd: 3 };
	let dolf = Unit { name: "Mountaineer Dolf", ..peon };
	for (row, unit) in [(&out[0], peon), (&out[2], dolf), (&out[4], peon)] {
		for macro_text in row.as_array().unwrap() {
			for combat in [false, true] {
				assert_eq!(play_macro_unit(text(macro_text), &[unit], None, combat), Some(unit));
			}
		}
	}
}

// A While you're here kill on the step key (#1316) carries its goal's side too.
#[test]
fn kill_targets_a_while_you_re_here_kill_on_the_step_key_keeps_its_goal_s_side() {
	let out = run(r#"
		UnitFactionGroup = function() return "Horde", "Horde" end
		Polestar.Set("behavior.whileHereStepKey", true)
		local row = { t = "kill", target = "Lazy Peon", npc = 10556, npcFaction = "H", step = 31, index = 1, status = "active" }
		q.Engine.GetWhileHereList = function() return { row } end
		q.Engine.AlongGoal = function(s, g) if s == 31 and g == 1 then return row end end
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		stub.runTimers()
		emit(PolestarStepButton:GetAttribute("macrotext") or false)
	"#);
	let plain = "/cleartarget [nocombat][dead]\n/targetexact Lazy Peon\n/cleartarget [dead]";
	assert_eq!(out[0], json!(plain), "the step key's While you're here Lazy Peon keeps the plain lookup");
}

#[test]
fn befouled_by_satyr_retries_the_preferred_kill_before_searching_the_other_names() {
	let out = run(r#"
		set("markTarget", true)
		q.step({
			{ t = "kill", target = "Hatefury Hellcaller" },
			{ t = "kill", target = "Hatefury Rogue" },
			{ t = "kill", target = "Hatefury Felsworn" },
			{ t = "kill", target = "Hatefury Betrayer" },
		})
		emit(PolestarTargetButton:GetAttribute("macrotext"))
		emit(PolestarStepButton:GetAttribute("macrotext"))
	"#);
	let pet = Unit { name: "Hatefury Hellcaller", dead: false, harm: false, yd: 3 };
	let mob = Unit { harm: true, yd: 10, ..pet };
	for macro_text in &out {
		let macro_text = text(macro_text);
		assert!(macro_text.len() <= 255);
		let searches = macro_text.split("\n/tm ").next().unwrap();
		assert_eq!(play_macro_unit(searches, &[pet, mob], None, false), Some(mob));
		assert!(searches.contains("\n/targetexact [noharm] Hatefury Hellcaller\n"));
	}
}

#[test]
fn target_button_a_corpse_is_never_left_selected_the_first_living_match_wins_the_preferred_name_first_355() {
	let out = run(r#"
		local B = Polestar.QoL.Buttons
		emit(B.TargetMacro({ "Nightsaber", "Feral Nightsaber" }, 2))
		emit(B.TargetMacro({ "Webwood Lurker" }, 1))
		emit(B.TargetMacro({ "Defias Pathstalker", "Defias Highwayman", "Defias Pillager", "Defias Looter", "Defias Smuggler" }, 1))
	"#);
	let (two, one, long) = (text(&out[0]), text(&out[1]), text(&out[2]));
	let corpse = Unit { name: "Nightsaber", dead: true, harm: true, yd: 3 };
	let living = Unit { name: "Nightsaber", dead: false, harm: true, yd: 30 };
	let feral = Unit { name: "Feral Nightsaber", dead: false, harm: true, yd: 40 };
	let feral_corpse = Unit { name: "Feral Nightsaber", dead: true, harm: true, yd: 2 };
	let giver = Unit { name: "Tarindrella", dead: false, harm: false, yd: 1 };
	let lurker = Unit { name: "Webwood Lurker", dead: true, harm: true, yd: 5 };
	let ursa = Unit { name: "Gnarlpine Ursa", dead: false, harm: true, yd: 10 };
	let some = |s: &str| Some(s.to_string());

	// The report: the preferred name absent, a Nightsaber corpse nearest.
	assert_eq!(play_macro(two, &[corpse], None, false), None, "only a corpse: nothing selected");
	assert_eq!(play_macro(two, &[corpse, living], None, false), None, "the nearest Nightsaber is the corpse, so /targetexact cannot reach the living one");
	assert_eq!(play_macro(two, &[corpse, feral], None, false), some("Feral Nightsaber"));
	assert_eq!(play_macro(two, &[feral_corpse, corpse, living], None, false), None);
	assert_eq!(play_macro(two, &[feral_corpse, feral, corpse], None, false), None, "a nearer corpse of every name: nothing");
	assert_eq!(play_macro(two, &[feral, living], None, false), some("Feral Nightsaber"), "the preferred name wins when it is alive");
	assert_eq!(play_macro(two, &[feral_corpse, Unit { yd: 1, ..living }], None, false), some("Nightsaber"), "a preferred corpse falls through to the next name");
	assert_eq!(play_macro(two, &[living], Some(giver), false), some("Nightsaber"), "a friendly target does not stop the later names");

	// Out of combat the press starts from nothing, so a target of none of the
	// names -- one clicked by hand, an add -- cannot stop the later names.
	assert_eq!(play_macro(two, &[living], Some(ursa), false), some("Nightsaber"), "a living hostile target of another name is cleared, so the chain reaches the second name");
	assert_eq!(play_macro(two, &[], Some(ursa), false), None, "no match out of combat: the old target goes too");

	// In a fight the target is left alone: clearing it cuts melee swings and
	// Auto Shot, and retargeting does not restart them.
	assert_eq!(play_macro(two, &[], Some(ursa), true), some("Gnarlpine Ursa"), "in combat, no match: the target is kept");
	assert_eq!(play_macro(two, &[living], Some(ursa), true), some("Gnarlpine Ursa"), "in combat a target of another name is kept, swings intact");
	assert_eq!(play_macro(two, &[feral, living], Some(ursa), true), some("Feral Nightsaber"), "in combat the preferred name still wins when it is there");
	assert_eq!(play_macro(two, &[corpse], Some(Unit { yd: 1, ..corpse }), true), None, "in combat a corpse is still cleared");

	// One name (also the step key's NPC): a corpse is cleared, and out of
	// combat so is a target the name never matched.
	assert_eq!(play_macro(one, &[lurker], None, false), None);
	assert_eq!(play_macro(one, &[], Some(giver), false), None);
	assert_eq!(play_macro(one, &[], Some(giver), true), some("Tarindrella"), "in combat the target is kept");
	assert_eq!(play_macro(one, &[Unit { name: "Webwood Lurker", ..giver }], None, false), some("Webwood Lurker"), "a friendly match is kept");

	// Adaptive /tar fits all five Defias mobs under 255 bytes with preferred first (#6047).
	assert!(long.len() <= 255, "{} characters", long.len());
	let defias = [
		Unit { name: "Defias Pathstalker", dead: false, harm: true, yd: 10 },
		Unit { name: "Defias Highwayman", dead: false, harm: true, yd: 10 },
		Unit { name: "Defias Pillager", dead: false, harm: true, yd: 10 },
		Unit { name: "Defias Looter", dead: false, harm: true, yd: 10 },
		Unit { name: "Defias Smuggler", dead: false, harm: true, yd: 10 },
	];
	assert_eq!(play_macro(long, &defias, None, false), some("Defias Pathstalker"), "preferred name still wins first");
	assert_eq!(play_macro(long, &[defias[4]], None, false), some("Defias Smuggler"), "fifth name now stays reachable");
}

#[test]
fn target_macro_adaptive_tar_fallback_fits_crowded_names_without_false_positives_6047() {
	let out = run(r#"
		local B = Polestar.QoL.Buttons
		local short = B.TargetMacro({ "Kobold Vermin", "Kobold Worker" }, 1, "/tm [@target,harm,nodead] !8", nil, nil, "kill")
		local crowded = B.TargetMacro({
			"Ondulame maudit", "Oracle Ondulame", "Sorcière Ondulame", "Guerrier Ondulame",
			"Naga Ondulame", "Queue-rasoir Ondulame", "Chasse-marée Ondulame", "Myrmidon Ondulame",
		}, 1, "/tm [@target,harm,nodead] !8", nil, nil, "kill")
		local n, retry = B.MacroNameCount(crowded)
		emit({ short, crowded, n, retry })
	"#);
	let short = text(&out[0][0]);
	let crowded = text(&out[0][1]);
	assert!(!short.contains("\n/tar "), "short step keeps /targetexact");
	assert!(crowded.len() <= 255, "crowded macro fits 255 bytes: {} bytes", crowded.len());
	assert!(out[0][2].as_u64().unwrap() >= 6, "adaptive /tar holds at least 6 of 8 names: {crowded}");
	assert_eq!(out[0][3], json!(true), "kill retry stays");
	assert!(crowded.ends_with("\n/cleartarget [dead][noharm]\n/tm [@target,harm,nodead] !8"));
	let searches = crowded.split("\n/tm ").next().unwrap();
	let mob = Unit { name: "Queue-rasoir Ondulame", dead: false, harm: true, yd: 15 };
	assert_eq!(play_macro(searches, &[mob], None, false), Some("Queue-rasoir Ondulame".to_string()));
}

#[test]
fn target_button_step_key_and_rows_a_press_on_a_living_one_of_their_names_moves_on_to_the_next_one_of_that_name() {
	// A player on Discord (2026-11-17): pressing again should take the next mob of the kind when the first one is
	// tagged. /targetexact moves on only while the target already has the name, and "/cleartarget [nocombat][dead]"
	// undid that, so every press out of combat took the nearest one again.
	let out = run(r#"
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 }, { t = "kill", target = "Kobold Worker", quest = 7, oi = 2 } })
		stub.runTimers()
		local function press(b)
			local before = b:GetAttribute("macrotext")
			q.ran = {}
			q.keyClick(b)
			return { ran = q.ran[1] and q.ran[1][2] or false, before = before, after = b:GetAttribute("macrotext") }
		end
		local out = {}
		for _, name in ipairs({ "PolestarTargetButton", "PolestarStepButton", "PolestarTargetRow2" }) do
			local b = _G[name]
			local row = {}
			q.target = false
			row.none = press(b)
			q.target = { name = "Kobold Worker", hostile = true }
			row.match = press(b)
			q.target = { name = "Kobold Worker", hostile = true, dead = true }
			row.corpse = press(b)
			q.target = { name = "Gnarlpine Ursa", hostile = true }
			row.other = press(b)
			q.target = { name = "Kobold Worker", hostile = true }
			q.combat(true)
			row.combat = press(b)
			q.combat(false)
			out[name] = row
		end
		-- The mark stays on a press that moves on.
		set("markTarget", true)
		q.target = { name = "Kobold Worker", hostile = true }
		out.marked = press(PolestarTargetButton)
		emit(out)
	"#);
	let o = &out[0];
	let clear = "/cleartarget [nocombat][dead]\n";
	let vw = "/targetexact Kobold Vermin\n/targetexact [noharm] Kobold Vermin\n/targetexact [dead][noharm] Kobold Worker\n/cleartarget [dead][noharm]";
	let wv = "/targetexact Kobold Worker\n/targetexact [noharm] Kobold Worker\n/targetexact [dead][noharm] Kobold Vermin\n/cleartarget [dead][noharm]";
	let applied = format!("{clear}{vw}");
	let ran = |b: &str, case: &str| o[b][case]["ran"].as_str().unwrap().to_string();

	// The target button (the list keeps its order: Kobold Vermin first).
	let t = "PolestarTargetButton";
	assert_eq!(ran(t, "none"), applied, "no target: from nothing, the list's order");
	assert_eq!(ran(t, "match"), wv, "a living Kobold Worker targeted: kept, and its name first");
	assert_eq!(ran(t, "corpse"), applied, "a corpse of the name is cleared");
	assert_eq!(ran(t, "other"), applied, "a unit of none of the names is cleared");
	assert_eq!(ran(t, "combat"), o[t]["combat"]["before"].as_str().unwrap(), "in combat the macro is left as it was");
	for case in ["none", "match", "corpse", "other", "combat"] {
		assert_eq!(o[t][case]["after"], json!(applied), "{case}: the applied macro back after the press");
	}

	// The step key: the same macro, from its own next name.
	let s = "PolestarStepButton";
	assert_eq!(ran(s, "match"), wv, "the step key moves on from a living Kobold Worker too");
	for case in ["none", "corpse", "other"] {
		assert!(ran(s, case).starts_with(clear), "step key, {case}: from nothing");
		assert!(o[s][case]["after"].as_str().unwrap().starts_with(clear), "step key, {case}: its macro back");
	}
	assert!(o[s]["match"]["after"].as_str().unwrap().starts_with(clear), "step key: its macro back after moving on");
	assert_eq!(ran(s, "combat"), o[s]["combat"]["before"].as_str().unwrap(), "step key: in combat the macro is left as it was");

	// A target list row: its own name.
	let r = "PolestarTargetRow2";
	let worker = "/targetexact Kobold Worker\n/targetexact [noharm] Kobold Worker\n/cleartarget [dead][noharm]";
	assert_eq!(ran(r, "match"), worker, "a row moves on from a living one of its name");
	for case in ["none", "corpse", "other"] {
		assert_eq!(ran(r, case), format!("{clear}{worker}"), "row, {case}");
	}
	assert_eq!(o[r]["match"]["after"], json!(format!("{clear}{worker}")));

	assert_eq!(o["marked"]["ran"], json!(format!("{wv}\n/tm [@target,harm,nodead] !8")), "the mark stays");

	// Played: two Kobold Workers and a Kobold Vermin; the first Worker is selected (tagged by someone else).
	let a = Unit { name: "Kobold Worker", dead: false, harm: true, yd: 5 };
	let b = Unit { name: "Kobold Worker", dead: false, harm: true, yd: 12 };
	let v = Unit { name: "Kobold Vermin", dead: false, harm: true, yd: 8 };
	let units = [a, b, v];
	assert_eq!(play_macro_unit(&ran(t, "match"), &units, Some(a), false), Some(b), "the next Kobold Worker");
	assert_eq!(play_macro_unit(&ran(t, "match"), &units, Some(b), false), Some(a), "and round again");
	assert_eq!(play_macro_unit(&ran(r, "match"), &units, Some(a), false), Some(b), "a row too");
	assert_eq!(play_macro_unit(&format!("{clear}{worker}"), &units, Some(a), false), Some(a), "the old macro took the nearest one again");
}

// #2968 (Emil, Riverglades): in a fight the target macro leaves a living target alone (clearing it cuts melee and
// Auto Shot), so a press that found none of its names keeps the Harvest Sentry the player had, and the macro's /tm
// line puts the skull on it. #4201 (RoadBlock) then #4449 (Drasi, "ADDON FORBIDDEN: SetRaidTarget()" from the
// PostClick put-back, on a press InCombatLockdown() let through): SetRaidTarget is protected for addon code, in more
// cases than combat lockdown, so no Polestar code calls it any more. The mark is the secure macro's /tm line alone,
// and a stray skull stays where the macro put it. The stub (tests/lua/stub_qol.lua) counts every SetRaidTarget call
// from the addon's Lua as the game's refusal (q.forbidden), here for the left click, the key and the right click of
// the target button, the step key, a target list row and the rare button, in a fight, out of it and with the
// lockdown just ended. The macro is played as the client would: `to` is where the press leaves the target (false:
// cleared, nil: kept), then the /tm line marks a living hostile one.
#[test]
fn no_click_of_a_target_button_calls_set_raid_target_so_the_left_click_is_never_forbidden_2968_4201_4449() {
	let out = run(r#"
		set("markTarget", true)
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 }, { t = "kill", target = "Kobold Worker", quest = 7, oi = 2 } })
		Polestar.Rares = { Nearby = function() return { "Thuros Lightfingers" } end }
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		local to
		-- What the client answers for the target (the old put-back read these).
		local guid = UnitGUID
		function UnitGUID(unit)
			if unit == "target" then return type(q.target) == "table" and q.target.guid or nil end
			return guid and guid(unit)
		end
		function GetRaidTargetIndex(unit) if unit == "target" and type(q.target) == "table" then return q.target.mark end end
		q.ran = setmetatable({}, { __newindex = function(t, k, v)
			rawset(t, k, v)
			if to ~= nil then q.target = to end
			local u = q.target
			if type(v[2]) == "string" and v[2]:find("\n/tm [@target,harm,nodead] !8", 1, true) and type(u) == "table" and u.hostile and not u.dead then u.mark = 8 end
		end })
		local B = Polestar.QoL.Buttons
		local buttons = { PolestarTargetButton, PolestarStepButton, B.rows[1], PolestarRareButton }
		local function press(b, mouse, target, moved)
			to, q.target = moved, target
			for k in pairs(q.ran) do rawset(q.ran, k, nil) end
			if mouse == "key" then q.keyClick(b) else q.mouseClick(b, mouse) end
			local u = q.target
			return { target = type(u) == "table" and u.name or false, mark = type(u) == "table" and u.mark or false, ran = rawget(q.ran, 1) ~= nil }
		end
		local function sentry(mark) return { name = "Harvest Sentry", hostile = true, guid = "S", mark = mark } end
		local function sweep()
			for _, b in ipairs(buttons) do
				for _, mouse in ipairs({ "key", "LeftButton", "RightButton" }) do press(b, mouse, sentry()) end
			end
		end
		local out = {}
		-- Out of combat the macro clears a stray target first; with the lockdown just ended (the macro read a fight)
		-- it is left, and the skull the macro puts on it stays.
		sweep()
		out.calmCleared = press(PolestarTargetButton, "LeftButton", sentry(), false)
		out.justEnded = press(PolestarTargetButton, "LeftButton", sentry())
		out.justEndedMoon = press(PolestarTargetButton, "LeftButton", sentry(5))
		q.combat(true)
		sweep()
		out.stray = press(PolestarTargetButton, "LeftButton", sentry())
		out.strayKey = press(PolestarTargetButton, "key", sentry())
		out.moved = press(PolestarTargetButton, "LeftButton", sentry(), { name = "Kobold Vermin", hostile = true, guid = "V" })
		out.kept = press(PolestarTargetButton, "LeftButton", { name = "Kobold Worker", hostile = true, guid = "W" })
		out.step = press(PolestarStepButton, "LeftButton", sentry())
		out.right = press(PolestarTargetButton, "RightButton", sentry())
		out.row = press(B.rows[1], "LeftButton", sentry())
		q.combat(false)
		out.forbidden = #q.forbidden
		emit(out)
	"#);
	let o = &out[0];
	assert_eq!(o["forbidden"], json!(0), "#4449: no click of any of them calls SetRaidTarget, in a fight or out of it");
	for case in ["calmCleared", "justEnded", "justEndedMoon", "stray", "strayKey", "moved", "kept", "step", "right", "row"] {
		assert_eq!(o[case]["ran"], json!(true), "{case}: the macro ran");
	}
	assert_eq!(o["calmCleared"]["target"], json!(false), "out of a fight the press starts from nothing");
	assert_eq!(o["justEnded"]["mark"], json!(8), "the stray skull stays: nothing takes it off from addon code");
	assert_eq!(o["justEndedMoon"]["mark"], json!(8), "the macro's skull replaces the moon, and stays");
	for case in ["stray", "strayKey", "step", "right", "row"] {
		assert_eq!(o[case]["target"], json!("Harvest Sentry"), "{case}: the kept target");
		assert_eq!(o[case]["mark"], json!(8), "{case}: in a fight the skull stays");
	}
	assert_eq!(o["moved"]["mark"], json!(8), "a Kobold Vermin the press found keeps the skull");
	assert_eq!(o["kept"]["mark"], json!(8), "a Kobold Worker kept (one of its names) keeps the skull");
}

#[test]
fn rare_button_targets_the_rares_in_range_comes_up_and_goes_with_them_each_click_cycles_off_with_its_setting() {
	let out = run(r#"
		local b = PolestarRareButton
		local nearby = {}
		Polestar.Rares = { Nearby = function() return nearby end }
		q.step({ { t = "kill", target = "Wolf" } })
		emit({ b:GetAttribute("macrotext") or "nil", b:IsShown() })
		nearby = { "Thuros Lightfingers", "Bad\n/run X()", "Hogger" }
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		emit({ b:GetAttribute("type"), b:GetAttribute("macrotext"), b:IsShown(), b.Label:GetText(), PolestarTargetButton:GetAttribute("macrotext") })
		q.click(b, false)
		emit(b:GetAttribute("macrotext"))
		q.combat(true)
		nearby = { "Hogger" }
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		emit({ b:GetAttribute("macrotext"), b:IsShown() })
		q.combat(false)
		emit({ b:GetAttribute("macrotext"), b:IsShown() })
		set("rareButton", false)
		emit({ b:GetAttribute("macrotext") or "nil", b:IsShown() })
		set("rareButton", true)
		nearby = {}
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		emit({ b:GetAttribute("macrotext") or "nil", b:IsShown() })
	"#);
	assert_eq!(out[0], json!(["nil", false]));
	// #373's macro: from nothing out of combat, the preferred name first, corpses passed over.
	let mac = |names: &[&str]| {
		let mut lines = vec!["/cleartarget [nocombat][dead]".to_string()];
		for (i, n) in names.iter().enumerate() {
			lines.push(format!("/targetexact {}{n}", if i > 0 { "[noexists] " } else { "" }));
			lines.push("/cleartarget [dead]".to_string());
		}
		lines.join("\n")
	};
	assert_eq!(out[1], json!(["macro", mac(&["Thuros Lightfingers", "Hogger"]), true, "Thuros Lightfingers", kill_macro("Wolf")]));
	assert_eq!(out[2], mac(&["Hogger", "Thuros Lightfingers"]).as_str(), "the next click moves on");
	assert_eq!(out[3], json!([mac(&["Hogger", "Thuros Lightfingers"]), true]), "in combat the button keeps what it did");
	assert_eq!(out[4], json!([mac(&["Hogger"]), true]));
	assert_eq!(out[5], json!(["nil", false]));
	assert_eq!(out[6], json!(["nil", false]));
}

#[test]
fn rare_button_the_founder_in_front_targets_him_by_full_name_then_first_name_and_waves_rares_keep_their_macro() {
	let out = run(r#"
		local b = PolestarRareButton
		local nearby = { "Fitz Polestar", "Hogger" }
		Polestar.Rares = { Nearby = function() return nearby end, IsFounder = function(n) return n == "Fitz Polestar" end }
		Polestar.Fire("RARE_NEARBY")
		stub.runTimers()
		-- The founder's wave is on type1 alone (a plain left click, #4987), a rare's macro on type.
		local function types() return { b:GetAttribute("type") or false, b:GetAttribute("type1") or false } end
		emit({ types(), b:GetAttribute("macrotext"), b:IsShown(), b.Label:GetText() })
		q.click(b, false)
		emit({ types(), b:GetAttribute("macrotext") })
		q.click(b, false)
		emit({ types(), b:GetAttribute("macrotext") })
		emit({ Polestar.QoL.Buttons.FounderMacro("Bad\n/run X()") or "nil" })
	"#);
	let founder = "/cleartarget [nocombat]\n/targetexact Fitz Polestar\n/targetexact [noexists] Fitz\n/wave";
	assert_eq!(out[0], json!([[false, "macro"], founder, true, "Fitz Polestar"]));
	assert_eq!(out[1], json!([["macro", false], "/cleartarget [nocombat][dead]\n/targetexact Hogger\n/cleartarget [dead]"]), "a rare in front: its own macro on type, the founder left out");
	assert_eq!(out[2], json!([[false, "macro"], founder]), "and back to him");
	assert_eq!(out[3], json!(["nil"]));
}

// The rare button in the house look wears Rare Ember on its glyph and name, the name outlined as the target plate's
// so the colour holds on warm ground, apart from the red Target button. Every other look keeps the quest gold glyph
// and the textDim name, unoutlined: Halo, and a skin registered on the house look with nothing of its own.
#[test]
fn rare_button_wears_rare_ember_in_the_house_look_and_the_quest_gold_elsewhere_apart_from_the_red_target_button() {
	let out = run(r#"
		local T, B, b = Polestar.Theme, Polestar.QoL.Buttons, PolestarRareButton
		local function face()
			B.Paint(b)
			return { icon = { b.Icon:GetVertexColor() }, label = { b.Label:GetTextColor() }, outline = select(3, b.Label:GetFont()) or "",
				rare = { T.Color("rare") }, quest = { T.Color("quest") }, dim = { T.Color("textDim") }, target = { PolestarTargetButton.Icon:GetVertexColor() } }
		end
		emit(face())
		Polestar.Set("ui.skin", "halo")
		emit(face())
		T.RegisterSkin("plain", { name = "Plain", addon = "Test_Plain" })
		Polestar.Set("ui.skin", "plain")
		emit(face())
	"#);
	let house = &out[0];
	assert_eq!(head(&house["icon"], 3), head(&house["rare"], 3), "the house look: Rare Ember on the glyph");
	assert_eq!(head(&house["label"], 3), head(&house["rare"], 3), "and on the name");
	assert!(house["outline"].as_str().unwrap().contains("OUTLINE"), "the name outlined: {house}");
	assert_ne!(head(&house["icon"], 3), head(&house["target"], 3), "not the Target button color");
	for (look, f) in [("halo", &out[1]), ("a skin on the house look", &out[2])] {
		assert_eq!(head(&f["icon"], 3), head(&f["quest"], 3), "{look}: the quest gold, as before");
		assert_eq!(head(&f["label"], 3), head(&f["dim"], 3), "{look}: the name in textDim");
		assert_eq!(f["outline"], "", "{look}: unoutlined");
	}
}

#[test]
fn hearth_button_while_a_hearth_goal_is_open_gethearth_reports_bind_and_cooldown() {
	let out = run(r#"
		local h = PolestarHearthButton
		q.items[6948] = { name = "Hearthstone" }
		q.addItem(0, 1, 6948, 1)
		q.step({ { t = "kill", target = "Wolf" } })
		emit(h:IsShown())
		q.step({ { t = "hearth", location = "Goldshire" } })
		emit({ h:IsShown(), h:GetAttribute("item") })
		stub.now = 1000
		q.cooldowns[6948] = { 900, 3600 }
		local info = QoL.GetHearth()
		emit({ info.have, info.bind, info.ready, info.remaining })
		q.cooldowns[6948] = { 999, 1.5 } -- global cooldown only
		info = QoL.GetHearth()
		emit({ info.ready, info.remaining })
		set("hearthButton", false)
		emit(h:IsShown())
	"#);
	assert_eq!(out[0], false);
	assert_eq!(out[1], json!([true, "item:6948"]));
	assert_eq!(out[2], json!([true, "Goldshire", false, 3500]));
	assert_eq!(out[3], json!([true, 0]));
	assert_eq!(out[4], false);
}

// Reported on 0.3.6: the step said to hearth, the player took a flight instead, and the Hearthstone button stayed up for the
// whole flight. On a taxi it goes (the client refuses the Hearthstone there), and the step key passes over it;
// on landing it comes back while the goal is still open, the change held to the end of a fight like every
// secure change, and stays gone when the flight landed where the goal is done (the Engine counts it there).
#[test]
fn hearth_button_hides_during_a_flight_and_comes_back_on_landing_while_the_hearth_goal_is_open() {
	let out = run(r#"
		local h, B = PolestarHearthButton, QoL.Buttons
		local taxi = false
		UnitOnTaxi = function(unit) return unit == "player" and taxi end
		local function key() local k, v = B.StepAction(); return { k or false, v or false } end
		q.items[6948] = { name = "Hearthstone" }
		q.addItem(0, 1, 6948, 1)
		q.step({ { t = "hearth", location = "Goldshire" } })
		emit({ h:IsShown(), B.WantsHearth(), key() })
		-- a flight starts
		taxi = true
		stub.fire("PLAYER_CONTROL_LOST"); stub.runTimers()
		emit({ h:IsShown(), B.WantsHearth(), key() })
		-- the step changing mid-flight does not bring it back
		q.step({ { t = "hearth", location = "Goldshire" }, { t = "note", text = "Back to the inn." } })
		emit(h:IsShown())
		-- lands elsewhere, the goal still open: back
		taxi = false
		stub.fire("PLAYER_CONTROL_GAINED"); stub.runTimers()
		emit({ h:IsShown(), key() })
		-- a fight on the next flight: the landing's Show waits for its end
		taxi = true
		stub.fire("PLAYER_CONTROL_LOST"); stub.runTimers()
		q.combat(true)
		taxi = false
		stub.fire("PLAYER_CONTROL_GAINED"); stub.runTimers()
		emit(h:IsShown())
		q.combat(false)
		emit(h:IsShown())
		-- a flight that lands in the hearth town: the goal is done there, the button stays gone
		taxi = true
		stub.fire("PLAYER_CONTROL_LOST"); stub.runTimers()
		taxi = false
		q.step({ { t = "hearth", location = "Goldshire", status = "done" }, { t = "note", text = "Back to the inn." } })
		stub.fire("PLAYER_CONTROL_GAINED"); stub.runTimers()
		emit({ h:IsShown(), B.WantsHearth() })
	"#);
	assert_eq!(out[0], json!([true, true, ["item", 6948]]));
	assert_eq!(out[1], json!([false, false, [false, false]]), "on a taxi: no button, and the step key passes over the Hearthstone");
	assert_eq!(out[2], false);
	assert_eq!(out[3], json!([true, ["item", 6948]]), "landed away from the town, the goal still open");
	assert_eq!(out[4], false, "no secure Show in combat");
	assert_eq!(out[5], true, "shown once the fight ends");
	assert_eq!(out[6], json!([false, false]));
}

// The same class for the quest item: the client refuses item spells on a taxi and says nothing about which
// item would work there, so on a flight the quest item button goes and the step key never offers an item (a
// use goal's or the fallback quest item); on landing both come back, held to the end of a fight. The bag glow
// still marks the item (Buttons.ChooseQuestItem is unchanged).
#[test]
fn quest_item_button_and_step_key_item_are_hidden_during_a_flight_and_back_on_landing() {
	let out = run(r#"
		local b, B = PolestarQuestItemButton, QoL.Buttons
		local taxi = false
		UnitOnTaxi = function(unit) return unit == "player" and taxi end
		local function keyItem() local k, v = B.StepAction(); return k == "item" and v or false end
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "use", item = 900, quest = 7 } })
		emit({ b:IsShown(), b:GetAttribute("item"), keyItem() })
		taxi = true
		stub.fire("PLAYER_CONTROL_LOST"); stub.runTimers()
		emit({ b:IsShown(), b:GetAttribute("item") or false, keyItem(), B.ChooseQuestItem() })
		taxi = false
		stub.fire("PLAYER_CONTROL_GAINED"); stub.runTimers()
		emit({ b:IsShown(), b:GetAttribute("item"), keyItem() })
		taxi = true
		stub.fire("PLAYER_CONTROL_LOST"); stub.runTimers()
		q.combat(true)
		taxi = false
		stub.fire("PLAYER_CONTROL_GAINED"); stub.runTimers()
		emit(b:IsShown())
		q.combat(false)
		emit(b:IsShown())
	"#);
	assert_eq!(out[0], json!([true, "item:900", 900]));
	assert_eq!(out[1], json!([false, false, false, 900]), "on a taxi: no button, no step key item; the choice itself stands");
	assert_eq!(out[2], json!([true, "item:900", 900]), "back on landing");
	assert_eq!(out[3], false, "no secure Show in combat");
	assert_eq!(out[4], true, "shown once the fight ends");
}

// The client's choice in SecureActionButton_OnClick (SecureTemplates.lua) for an addon button: act on the press
// when useOnKeyDown (nil: the ActionButtonUseKeyDown CVar) says so, else on the release.
const ACTS: &str = r#"
local acted = 0
local function secureClick(self, _, down)
	local use = self:GetAttribute("useOnKeyDown")
	if use == nil then use = GetCVarBool("ActionButtonUseKeyDown") end
	if (down and use) or (not down and not use) then acted = acted + 1 end
end
local item, hearth, target = PolestarQuestItemButton, PolestarHearthButton, PolestarTargetButton
for _, b in ipairs({ item, hearth, target }) do b:SetScript("OnClick", secureClick) end
local holder = select(2, item:GetPoint(1))
local R = stub.RunScript
for _, b in ipairs({ item, hearth, target }) do b.IsMouseOver = function(self) return self.over == true end end
local function hover(b) b.over = true; R(b, "OnEnter") end
local function leave(b) b.over = false; R(b, "OnLeave") end
local function attr(b) return tostring(b:GetAttribute("useOnKeyDown")) end
-- The client's order of OnMouseDown and the down-click is not documented:
-- try both.
local function press(b, downFirst)
	if downFirst then q.click(b, true); R(b, "OnMouseDown", "LeftButton")
	else R(b, "OnMouseDown", "LeftButton"); q.click(b, true) end
end
local function mouseClick(b, downFirst)
	acted = 0
	hover(b)
	press(b, downFirst)
	R(b, "OnMouseUp", "LeftButton")
	q.click(b, false)
	stub.runTimers()
	leave(b)
	return acted
end
local function keyPress(b) acted = 0; q.click(b, true); local onDown = acted; q.click(b, false); stub.runTimers(); return { onDown, acted } end
-- Which frame a drag carries (Polestar.StartDrag, called on the client's
-- drag start): the holder, the bag button, or nil.
local carriedBy
local startDrag = Polestar.StartDrag
Polestar.StartDrag = function(handle, frame, ...)
	local ok = startDrag(handle, frame, ...)
	if ok then carriedBy = frame end
	return ok
end
-- Hover, press, drag (the user carries the holder to x, y: the pointer still
-- where it was pressed, the drag leaves the holder where the client put
-- it), release: no OnMouseUp after a drag; the release's click is sent
-- anyway in case the client does. Reports whether the set moved, the
-- actions fired and the attribute while the cursor is still on the button;
-- then leaves.
local function drag(b, x, y)
	acted = 0
	carriedBy = nil
	hover(b)
	press(b)
	R(b, "OnDragStart", "LeftButton")
	local started = carriedBy == holder
	if started then holder:ClearAllPoints(); holder:SetPoint("CENTER", UIParent, "CENTER", x, y) end
	R(b, "OnDragStop", "LeftButton")
	q.click(b, false)
	stub.runTimers()
	local a = attr(b)
	leave(b)
	return { started, acted, a }
end
local function slot(b) local _, rel, _, x, y = b:GetPoint(1); return { rel == holder, x, y } end
local function spot() local p, _, rp, x, y = holder:GetPoint(1); return { p, rp, x, y } end
"#;

#[test]
fn action_buttons_a_left_drag_moves_the_whole_set_and_never_uses_the_item_clicks_and_keys_act_once() {
	let out = run(&[
		ACTS,
		r#"
		q.items[900] = { name = "Torch" }
		q.items[6948] = { name = "Hearthstone" }
		q.addItem(0, 1, 900, 1)
		q.addItem(0, 2, 6948, 1)
		q.step({ { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Wolf" } })
		for _, cvar in ipairs({ "1", "0" }) do
			stub.cvars.ActionButtonUseKeyDown = cvar
			emit({ drag(item, -300, 50), drag(target, -300, 50), mouseClick(item, false), mouseClick(item, true), keyPress(item), attr(item) })
		end
		emit({ spot(), PolestarCharDB.qol.buttonPos, slot(item), slot(target) })

		-- a hearth goal: the Hearthstone button shows above the item, where the set now is
		q.step({ { t = "hearth", location = "Goldshire" }, { t = "use", item = 900, quest = 7 } })
		emit({ hearth:IsShown(), slot(hearth) })

		-- in combat: no move, nothing protected touched
		q.combat(true)
		stub.cvars.ActionButtonUseKeyDown = "1"
		emit(drag(item, 0, 0))
		emit(spot())
		q.combat(false)

		QoL.Buttons.ResetPositions()
		emit({ spot(), PolestarCharDB.qol.buttonPos or false })
	"#,
	]
	.concat());
	assert_eq!(
		out[0],
		json!([[true, 0, "false"], [true, 0, "false"], 1, 1, [1, 1], "nil"]),
		"ActionButtonUseKeyDown on: drags act never; clicks once in either order; a key acts on the press; leaving restores nil"
	);
	assert_eq!(out[1], json!([[true, 0, "false"], [true, 0, "false"], 1, 1, [0, 1], "nil"]), "ActionButtonUseKeyDown off: a key acts on the release");
	assert_eq!(out[2], json!([["CENTER", "CENTER", -300, 50], ["CENTER", "CENTER", -300, 50], [true, 0, 0], [true, 0, -44]]));
	assert_eq!(out[3], json!([true, [true, 0, 44]]));
	assert_eq!(out[4], json!([false, 1, "nil"]), "in combat: no drag, no attribute change; the press acts as before");
	assert_eq!(out[5], json!(["CENTER", "CENTER", -300, 50]));
	assert_eq!(out[6], json!([["CENTER", "CENTER", 260, -140], false]));
}

#[test]
fn action_buttons_with_the_lock_on_only_a_shift_drag_moves_the_set_a_plain_drag_uses_nothing_and_clicks_still_act() {
	let out = run(&[
		ACTS,
		r#"
		Polestar.Set("qol.targetSimple", true) -- the single target button, dragged and hovered
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Wolf" } })
		stub.cvars.ActionButtonUseKeyDown = "1"
		Polestar.Set("ui.lockHud", true)
		emit({ drag(item, -300, 50), drag(target, -300, 50), spot(), mouseClick(item, false), mouseClick(item, true), keyPress(item) })
		hover(target)
		emit(GameTooltip.lines[#GameTooltip.lines])
		leave(target)
		stub.keys.shift = true
		emit({ drag(target, -200, 30), spot() })
		Polestar.Set("ui.lockHud", false)
		stub.keys.shift = false
		emit({ drag(item, -100, 10), spot() })
	"#,
	]
	.concat());
	assert_eq!(
		out[0],
		json!([[false, 0, "false"], [false, 0, "false"], ["CENTER", "CENTER", 260, -140], 1, 1, [1, 1]]),
		"locked, no Shift: neither drag moves the set or uses anything; clicks and keys act once"
	);
	assert_eq!(out[1], "Click again for the next name. Shift-drag to move.");
	assert_eq!(out[2], json!([[true, 0, "false"], ["CENTER", "CENTER", -200, 30]]), "locked, Shift held: the drag moves the set");
	assert_eq!(out[3], json!([[true, 0, "false"], ["CENTER", "CENTER", -100, 10]]), "unlocked: a plain drag moves it again, live");
}

// The set follows the pointer as Polestar's windows do (Polestar.StartDrag), at the set's own scale: the drag starts
// on the client's drag start, a few pixels on, and carries the set from the press's own spot, so it catches up at
// once and then moves by exactly the pointer's travel (StartMoving dropped a scaled set off the pointer). The drop
// is saved as { point, relPoint, x, y }, as before.
#[test]
fn action_buttons_the_set_follows_the_pointer_from_the_press_by_its_exact_travel_at_the_set_scale() {
	let out = run(&[
		ACTS,
		r#"
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "use", item = 900, quest = 7 } })
		set("buttonScale", 1.25)
		holder.x, holder.y = 400, 300
		local s = holder:GetEffectiveScale()
		local left0, top0 = holder:GetLeft(), holder:GetTop()
		local function near(a, b) return math.abs(a - b) < 1e-9 end
		local function at(dx, dy)
			local p, _, rp, x, y = holder:GetPoint(1)
			return p == "TOPLEFT" and rp == "BOTTOMLEFT" and near(x, left0 + dx / s) and near(y, top0 + dy / s)
		end
		hover(item)
		stub.cursor = { 900, 500 }
		R(item, "OnMouseDown", "LeftButton")
		stub.cursor = { 904, 500 }
		R(item, "OnDragStart", "LeftButton")
		stub.advance(0.02)
		local caught = at(4, 0)
		stub.cursor = { 940, 470 }
		stub.advance(0.02)
		local follows = at(40, -30)
		R(item, "OnDragStop", "LeftButton")
		stub.runTimers()
		local p = PolestarCharDB.qol.buttonPos
		emit({ scale = s, caught = caught, follows = follows,
			saved = p[1] == "TOPLEFT" and p[2] == "BOTTOMLEFT" and near(p[3], left0 + 40 / s) and near(p[4], top0 - 30 / s) })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "scale": 1.25, "caught": true, "follows": true, "saved": true }));
}

#[test]
fn action_buttons_the_set_comes_back_where_it_was_left_after_a_reload() {
	let out = run_with(&[ACTS, " emit(spot())"].concat(), "", Some(r#"PolestarCharDB = { qol = { buttonPos = { "TOPLEFT", "TOPLEFT", 40, -60 } } }"#));
	assert_eq!(out[0], json!(["TOPLEFT", "TOPLEFT", 40, -60]));
}

// The bag button (delete the cheapest junk) stands on its own spot: its own drag, its own saved position, the
// reset with the set's, and by default where its old slot two above the quest item was.
const BAG_MOVE: &str = r#"
local bag = PolestarBagButton
bag:SetScript("OnClick", secureClick)
bag.IsMouseOver = function(self) return self.over == true end
-- Press, drag (the user carries the button to x, y), release: whether the bag
-- button moved and whether the set's holder moved with it.
local function bagDrag(x, y)
	carriedBy = nil
	R(bag, "OnMouseDown", "LeftButton")
	R(bag, "OnDragStart", "LeftButton")
	local started, carried = carriedBy == bag, carriedBy == holder
	if started then bag:ClearAllPoints(); bag:SetPoint("CENTER", UIParent, "CENTER", x, y) end
	R(bag, "OnDragStop", "LeftButton")
	stub.runTimers()
	return { started, carried }
end
local function bagSpot() local p, rel, rp, x, y = bag:GetPoint(1); return { p, rp, x, y, rel == UIParent } end
"#;

#[test]
fn bag_button_by_default_stands_where_its_slot_over_the_set_was_at_the_set_scale() {
	let out = run(&[
		ACTS,
		BAG_MOVE,
		r#"
		emit({ bagSpot(), spot(), PolestarCharDB.qol.bagButtonPos or false, PolestarCharDB.qol.bagButtonOwn == true })
		set("buttonScale", 1.25)
		emit({ bag:GetScale(), holder:GetScale(), bagSpot() })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!([["CENTER", "CENTER", 260, -52, true], ["CENTER", "CENTER", 260, -140], false, true]), "two slots (88) above the item's default spot, on UIParent; nothing saved");
	assert_eq!(out[1], json!([1.25, 1.25, ["CENTER", "CENTER", 260, -52, true]]), "scaled with the set, so its screen spot scales the same");
}

#[test]
fn bag_button_its_drag_moves_only_it_and_the_sets_drag_leaves_it_both_saved_reset_together() {
	let out = run(&[
		ACTS,
		BAG_MOVE,
		r#"
		q.items[900] = { name = "Torch" }
		q.addItem(0, 1, 900, 1)
		q.step({ { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Wolf" } })
		emit({ bagDrag(-400, 200), bagSpot(), spot(), PolestarCharDB.qol.bagButtonPos, PolestarCharDB.qol.buttonPos or false })
		emit({ drag(target, 100, -50), spot(), bagSpot() })

		-- locked: a plain drag carries nothing, a Shift-drag the bag button only
		Polestar.Set("ui.lockHud", true)
		emit({ bagDrag(0, 0), bagSpot() })
		stub.keys.shift = true
		emit({ bagDrag(-350, 180), bagSpot(), spot() })
		stub.keys.shift = false
		Polestar.Set("ui.lockHud", false)

		-- in combat: no move
		q.combat(true)
		emit({ bagDrag(0, 0), bagSpot() })
		q.combat(false)

		QoL.Buttons.ResetPositions()
		emit({ bagSpot(), spot(), PolestarCharDB.qol.bagButtonPos or false, PolestarCharDB.qol.buttonPos or false })
	"#,
	]
	.concat());
	assert_eq!(
		out[0],
		json!([[true, false], ["CENTER", "CENTER", -400, 200, true], ["CENTER", "CENTER", 260, -140], ["CENTER", "CENTER", -400, 200], false]),
		"the bag button's drag carries it alone and saves its own spot"
	);
	assert_eq!(out[1], json!([[true, 0, "false"], ["CENTER", "CENTER", 100, -50], ["CENTER", "CENTER", -400, 200, true]]), "the set's drag leaves the bag button");
	assert_eq!(out[2], json!([[false, false], ["CENTER", "CENTER", -400, 200, true]]), "locked, no Shift: stays");
	assert_eq!(out[3], json!([[true, false], ["CENTER", "CENTER", -350, 180, true], ["CENTER", "CENTER", 100, -50]]), "locked, Shift held: moves");
	assert_eq!(out[4], json!([[false, false], ["CENTER", "CENTER", -350, 180, true]]), "in combat: no drag");
	assert_eq!(out[5], json!([["CENTER", "CENTER", 260, -52, true], ["CENTER", "CENTER", 260, -140], false, false]), "Reset button positions puts both back");
}

#[test]
fn bag_button_comes_back_where_it_was_left_after_a_reload() {
	let out = run_with(
		&[ACTS, BAG_MOVE, " emit({ bagSpot(), spot() })"].concat(),
		"",
		Some(r#"PolestarCharDB = { qol = { bagButtonOwn = true, buttonPos = { "CENTER", "CENTER", 0, 0 }, bagButtonPos = { "TOPLEFT", "TOPLEFT", 40, -60 } } }"#),
	);
	assert_eq!(out[0], json!([["TOPLEFT", "TOPLEFT", 40, -60, true], ["CENTER", "CENTER", 0, 0]]));
}

#[test]
fn bag_button_a_set_moved_before_it_had_its_own_spot_keeps_it_in_place_once_then_they_part() {
	// Saved before the bag button had its own spot: only the set's position.
	let out = run_with(
		&[
			ACTS,
			BAG_MOVE,
			r#"
			emit({ bagSpot(), PolestarCharDB.qol.bagButtonPos, PolestarCharDB.qol.bagButtonOwn == true })
			emit({ drag(target, 0, 0), spot(), bagSpot() })
		"#,
		]
		.concat(),
		"",
		Some(r#"PolestarCharDB = { qol = { buttonPos = { "TOPLEFT", "TOPLEFT", 40, -360 } } }"#),
	);
	assert_eq!(out[0], json!([["TOPLEFT", "TOPLEFT", 40, -272, true], ["TOPLEFT", "TOPLEFT", 40, -272], true]), "its old slot over the moved set (88 above), saved as its own");
	assert_eq!(out[1], json!([[true, 0, "false"], ["CENTER", "CENTER", 0, 0], ["TOPLEFT", "TOPLEFT", 40, -272, true]]), "then the set moves alone");

	// A character already past that step whose set moved after a reset: the bag button keeps its default spot.
	let out = run_with(
		&[ACTS, BAG_MOVE, " emit({ bagSpot(), PolestarCharDB.qol.bagButtonPos or false })"].concat(),
		"",
		Some(r#"PolestarCharDB = { qol = { bagButtonOwn = true, buttonPos = { "TOPLEFT", "TOPLEFT", 40, -360 } } }"#),
	);
	assert_eq!(out[0], json!([["CENTER", "CENTER", 260, -52, true], false]));
}

#[test]
fn bag_button_an_above_name_stacks_over_it_only_while_it_stands_in_its_old_slot() {
	let out = run(&[
		ACTS,
		BAG_MOVE,
		r#"
		q.items[900] = { name = "Torch" }
		q.items[6948] = { name = "Hearthstone" }
		q.addItem(0, 1, 900, 1)
		q.addItem(0, 2, 6948, 1)
		q.step({ { t = "hearth", location = "Goldshire" }, { t = "use", item = 900, quest = 7 }, { t = "kill", target = "Wolf" } })
		set("buttonTextSide", "above")
		local function over() local _, rel = target.Label:GetPoint(1); return rel == bag and "bag" or rel == hearth and "hearth" or rel == item and "item" or "other" end
		local shown = { item:IsShown(), hearth:IsShown() }
		bag:Show()
		emit({ shown, over() })
		bagDrag(-400, 200)
		emit(over())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!([[true, true], "bag"]), "default: the bag button is still the top of the stack");
	assert_eq!(out[1], "hearth", "moved away: the name sits over the Hearthstone");
}

// The target button shows who it targets (qol.targetPlate, #1387): its icon the action of the name the next click
// targets, the name in its kind's colour, the names after it as small icons, faces of elites and NPCs once seen.
const LOOK: &str = r#"
set("targetSimple", true) -- the single button's look; the list hides it (qol-target-list.rs)
local B, t = Polestar.QoL.Buttons, PolestarTargetButton
local function base(tex) local p = tex:GetTexture(); return p and p:match("([^\\/]+)$") end
local TONES = { "danger", "success", "quest", "textDim" }
local function tone(r, g, b)
	for _, k in ipairs(TONES) do
		local r2, g2, b2 = Polestar.Theme.Color(k)
		if math.abs(r - r2) < 1e-6 and math.abs(g - g2) < 1e-6 and math.abs(b - b2) < 1e-6 then return k end
	end
	return "other"
end
local function face()
	for _, region in ipairs({ t:GetRegions() }) do
		if region.portraitOf and region:IsShown() then return region.portraitOf end
	end
	return false
end
local function look()
	local minis = {}
	for _, m in ipairs(t.Minis) do if m:IsShown() then minis[#minis + 1] = base(m) end end
	return {
		name = t.Label:GetText(), icon = t.Icon:IsShown() and base(t.Icon) or false, iconTone = tone(t.Icon:GetVertexColor()),
		label = tone(t.Label:GetTextColor()), minis = minis, face = face(), badge = t.Badge:IsShown() and base(t.Badge) or false,
	}
end
local function names()
	local out = {}
	for i, n in ipairs((B.TargetNames(nil, nil, true))) do out[i] = n end
	return out
end
"#;

fn look_run(script: &str) -> Vec<Value> {
	run(&[LOOK, script].concat())
}

#[test]
fn target_button_icon_and_name_follow_the_goal_type_a_sword_a_bag_a_skull_a_bubble_and_the_plate_turns_off() {
	let out = look_run(
		r#"
		q.step({ { t = "kill", target = "Kobold Vermin", quest = 7, oi = 1 } })
		emit(look())
		q.step({ { t = "collect", item = 950, itemName = "Candle", quest = 7, oi = 2, npc = 300, npcName = "Kobold Laborer" } })
		emit(look())
		q.step({ { t = "kill", target = "Elder Stranglethorn Tiger", npc = 772, group = { kind = "elite", rank = 1 } } })
		emit(look())
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Sir S. J. Erlgadin" } })
		emit(look())
		q.step({ { t = "talk", npc = 241, npcName = "Gryan Stoutmantle" } })
		emit(look())
		q.step({ { t = "accept", quest = 12, npc = 242, npcName = "Marshal Dughan" } })
		emit(look())
		emit(Polestar.GetDefault("qol.targetPlate"))
		set("targetPlate", false)
		emit(look())
	"#,
	);
	// An empty Lua table emits as {}.
	let row = |name: &str, icon: &str, tone: &str| json!({ "name": name, "icon": icon, "iconTone": tone, "label": tone, "minis": {}, "face": false, "badge": false });
	assert_eq!(out[0], row("Kobold Vermin", "icon-kill", "danger"));
	assert_eq!(out[1], row("Kobold Laborer", "icon-collect", "danger"));
	assert_eq!(out[2], row("Elder Stranglethorn Tiger", "icon-elite", "quest"), "elite work: the skull in gold");
	assert_eq!(out[3], row("Sir S. J. Erlgadin", "icon-turnin", "success"));
	assert_eq!(out[4], row("Gryan Stoutmantle", "icon-talk", "success"));
	assert_eq!(out[5], row("Marshal Dughan", "icon-accept", "success"));
	assert_eq!(out[6], true, "on by default");
	assert_eq!(
		out[7],
		json!({ "name": "Marshal Dughan", "icon": "qol-target", "iconTone": "danger", "label": "textDim", "minis": {}, "face": false, "badge": false }),
		"off: the crosshair and the plain name"
	);
}

#[test]
fn target_button_names_the_step_s_npc_goals_when_it_has_no_mob_the_arrow_s_goal_first_with_the_npc_mark() {
	let out = look_run(
		r#"
		q.step({
			{ t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" },
			{ t = "accept", quest = 10, npc = 241, npcName = "Deputy Willem" },
			{ t = "accept", quest = 11, npc = 240, npcName = "Marshal Dughan" },
			{ t = "accept", quest = 12, npc = 243, npcName = "Done Giver", status = "done" },
			{ t = "goto", map = 9000, x = 1, y = 1 },
		})
		emit({ t:GetAttribute("macrotext"), names(), t:IsShown() })
		q.engine.waypoint = { stepIndex = q.engine.step, goalIndex = 2 }
		Polestar.Fire("WAYPOINT_CHANGED", q.engine.waypoint)
		stub.runTimers()
		emit({ names(), t.Label:GetText() })
		-- a mob to kill: the mobs only
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" }, { t = "kill", target = "Kobold Vermin" } })
		emit(names())
		-- the step key's list and the loot check keep to mobs
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(#B.TargetNames())
		set("markTarget", true)
		emit(t:GetAttribute("macrotext"))
	"#,
	);
	assert_eq!(
		out[0],
		json!([
			"/cleartarget [nocombat][dead]\n/targetexact Marshal Dughan\n/cleartarget [dead]\n/targetexact [noexists] Deputy Willem\n/cleartarget [dead]",
			["Marshal Dughan", "Deputy Willem"],
			true
		])
	);
	assert_eq!(out[1], json!([["Deputy Willem", "Marshal Dughan"], "Deputy Willem"]), "the arrow's goal first");
	assert_eq!(out[2], json!(["Kobold Vermin"]));
	assert_eq!(out[3], 0);
	assert_eq!(out[4], "/cleartarget [nocombat][dead]\n/targetexact Marshal Dughan\n/cleartarget [dead]\n/tm [@target,exists,nodead,nocombat][@target,noharm,nodead] !1", "an NPC takes the NPC mark");
}

#[test]
fn target_button_the_arrow_s_kill_goal_comes_first_and_each_click_moves_the_icon_name_and_small_icons_along() {
	let out = look_run(
		r#"
		q.step({
			{ t = "kill", target = "Kobold Vermin" },
			{ t = "kill", target = "Goldtooth", group = { kind = "elite", rank = 1 } },
			{ t = "collect", item = 950, itemName = "Candle", npc = 300, npcName = "Kobold Laborer" },
		})
		emit(look())
		q.click(t, true)
		q.click(t, false)
		emit(look())
		q.click(t, false)
		emit(look())
		q.engine.waypoint = { stepIndex = q.engine.step, goalIndex = 3 }
		Polestar.Fire("WAYPOINT_CHANGED", q.engine.waypoint)
		stub.runTimers()
		emit(names())
	"#,
	);
	assert_eq!(out[0]["name"], "Kobold Vermin");
	assert_eq!(out[0]["minis"], json!(["icon-elite", "icon-collect"]));
	assert_eq!(out[1]["name"], "Goldtooth");
	assert_eq!(out[1]["icon"], "icon-elite");
	assert_eq!(out[1]["minis"], json!(["icon-collect", "icon-kill"]));
	assert_eq!(out[2]["name"], "Kobold Laborer");
	assert_eq!(out[2]["minis"], json!(["icon-kill", "icon-elite"]));
	assert_eq!(out[3], json!(["Kobold Laborer", "Kobold Vermin", "Goldtooth"]));
}

#[test]
fn target_button_in_combat_the_macro_waits_but_the_picture_still_updates_and_matches_what_the_click_does() {
	let out = look_run(
		r#"
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		local before = t:GetAttribute("macrotext")
		q.combat(true)
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit({ t:GetAttribute("macrotext") == before, QoL.HasQueued("target"), look() })
		-- a Kobold Vermin's nameplate shows it elite: only textures change
		q.units.nameplate1 = { name = "Kobold Vermin", class = "elite", hostile = true }
		stub.fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
		emit({ t:GetAttribute("macrotext") == before, look() })
		q.combat(false)
		emit({ t:GetAttribute("macrotext"), look() })
	"#,
	);
	assert_eq!(out[0][0], true, "the macro waits for the fight's end");
	assert_eq!(out[0][1], true);
	assert_eq!(out[0][2]["name"], "Kobold Vermin", "the picture says what the click still does");
	assert_eq!(out[0][2]["icon"], "icon-kill");
	assert_eq!(out[1][0], true);
	assert_eq!(out[1][1]["icon"], false, "its face over the icon");
	assert_eq!(out[1][1]["face"], "Kobold Vermin");
	assert_eq!(out[1][1]["badge"], "icon-elite");
	assert_eq!(out[1][1]["label"], "quest");
	assert_eq!(out[2][0], "/cleartarget [nocombat][dead]\n/targetexact Marshal Dughan\n/cleartarget [dead]");
	assert_eq!(out[2][1]["name"], "Marshal Dughan");
	assert_eq!(out[2][1]["icon"], "icon-turnin");
}

#[test]
fn target_button_faces_an_elite_or_rare_once_seen_and_an_npc_a_plain_mob_keeps_its_sword_players_never_count() {
	let out = look_run(
		r#"
		q.step({ { t = "kill", target = "Steelsnap", npc = 3058 }, { t = "kill", target = "Kolkar Pack Runner", npc = 3274 } })
		emit(look())
		q.target = { name = "Steelsnap", class = "rare", hostile = true }
		stub.fire("PLAYER_TARGET_CHANGED")
		emit(look())
		q.units.mouseover = { name = "Kolkar Pack Runner", class = "normal", hostile = true }
		stub.fire("UPDATE_MOUSEOVER_UNIT")
		emit(look())
		q.units.mouseover = { name = "Steelsnap", player = true }
		stub.fire("UPDATE_MOUSEOVER_UNIT")
		local draws = #q.portraits
		-- the NPC's nameplate was up before the step: the new names look around
		q.units.nameplate2 = { name = "Sir S. J. Erlgadin", friend = true }
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Sir S. J. Erlgadin" } })
		emit(look())
		-- back to the tiger: its face is kept, drawn once
		q.step({ { t = "kill", target = "Steelsnap", npc = 3058 } })
		emit({ look(), #q.portraits - draws, draws })
		set("targetPlate", false)
		emit(look())
	"#,
	);
	assert_eq!(out[0]["icon"], "icon-kill");
	assert_eq!(out[0]["minis"], json!(["icon-kill"]));
	assert_eq!(out[1]["face"], "Steelsnap");
	assert_eq!(out[1]["badge"], "icon-elite");
	assert_eq!(out[1]["label"], "quest");
	assert_eq!(out[2]["minis"], json!(["icon-kill"]), "a plain mob keeps its sword");
	assert_eq!(out[2]["face"], "Steelsnap");
	assert_eq!(out[3]["face"], "Sir S. J. Erlgadin");
	assert_eq!(out[3]["badge"], "icon-turnin");
	assert_eq!(out[3]["label"], "success");
	assert_eq!(out[4][0]["face"], "Steelsnap");
	assert_eq!(out[4][1], 1, "only Sir S. J. Erlgadin drawn since");
	assert_eq!(out[4][2], 2, "Steelsnap and the Kolkar, never the player");
	assert_eq!(out[5]["face"], false);
	assert_eq!(out[5]["icon"], "qol-target");
}

#[test]
fn target_button_chat_note_is_off_by_default_and_names_a_new_set_once() {
	let out = look_run(
		r#"
		local function count()
			local n = 0
			for _, m in ipairs(stub.messages) do if m:find("Targeting: ", 1, true) then n = n + 1 end end
			return n
		end
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		emit({ Polestar.GetDefault("qol.targetAnnounce"), count() })
		set("targetAnnounce", true)
		q.step({ { t = "kill", target = "Kobold Vermin" }, { t = "kill", target = "Kobold Worker" } })
		emit(count())
		emit(printed("Targeting: Kobold Vermin, Kobold Worker"))
		set("markTarget", true)
		q.step({ { t = "kill", target = "Kobold Vermin" }, { t = "kill", target = "Kobold Worker" } })
		emit(count())
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit(count())
	"#,
	);
	assert_eq!(out[0], json!([false, 0]));
	assert_eq!(out[1], 1);
	assert_eq!(out[2], true);
	assert_eq!(out[3], 1, "the same names: no new line");
	assert_eq!(out[4], 1, "no names: no line");
}

#[test]
fn target_button_small_icons_sit_under_the_name_right_or_left_and_after_it_above_or_below() {
	let out = look_run(
		r#"
		q.step({ { t = "kill", target = "Kobold Vermin" }, { t = "kill", target = "Kobold Worker" } })
		local function at()
			local p, rel, rp, x, y = t.Label:GetPoint(1)
			local mp, mrel, mrp = t.Minis[1]:GetPoint(1)
			return { p, rp, y, mp, mrel == t.Label, mrp }
		end
		for _, side in ipairs({ "right", "left", "above" }) do
			set("buttonTextSide", side)
			emit(at())
		end
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		set("buttonTextSide", "right")
		emit(at())
	"#,
	);
	assert_eq!(out[0], json!(["LEFT", "RIGHT", 7, "TOPLEFT", true, "BOTTOMLEFT"]));
	assert_eq!(out[1], json!(["RIGHT", "LEFT", 7, "TOPRIGHT", true, "BOTTOMRIGHT"]));
	assert_eq!(out[2], json!(["BOTTOM", "TOP", 4, "LEFT", true, "RIGHT"]));
	assert_eq!(out[3][2], 0, "one name: centred on the button");
}

// #1441 (Emil): the target button also names the mobs of the While you're here rows (Engine.GetWhileHereList,
// nearest first; raw goals by Engine.AlongGoal) after the step's own, one from each row in turn, no name twice.
// rows(list) puts the rows up (each a goal view, its raw goal as `raw`) and fires WHILE_HERE_CHANGED; tnames()
// reads the names the target button's macro tries, in order.
const TARGET_HERE_ROWS: &str = r#"
local shown = {}
q.Engine.GetWhileHereList = function()
	local out = {}
	for i, r in ipairs(shown) do out[i] = r end
	return out
end
q.Engine.AlongGoal = function(s, g)
	for _, r in ipairs(shown) do
		if r.step == s and r.index == g then return r.raw end
	end
end
local function rows(list)
	shown = list
	for i, r in ipairs(shown) do
		r.step, r.index, r.status, r.raw = r.step or 40 + i, r.index or 1, r.status or "active", r.raw or {}
	end
	Polestar.Fire("WHILE_HERE_CHANGED")
	stub.runTimers()
end
local function tnames()
	local out = {}
	for line in (PolestarTargetButton:GetAttribute("macrotext") or ""):gmatch("[^\n]+") do
		local name = line:match("^/targetexact (.+)$") or line:match("^/tar (.+)$")
		if name and not name:match("^%[noharm%] ") then out[#out + 1] = name:gsub("^%[.-%] ", "") end
	end
	return table.concat(out, ", ")
end
"#;

#[test]
fn target_button_names_the_while_you_re_here_rows_mobs_after_the_step_s_own_nearest_row_first_1441() {
	let out = look_run(
		&[
			TARGET_HERE_ROWS,
			r#"
		q.step({ { t = "kill", target = "Mottled Screecher", npc = 1021 }, { t = "kill", target = "Mottled Raptor", status = "done" } })
		emit(tnames())
		rows({
			{ t = "collect", npc = 1032, npcName = "Black Ooze", raw = { fromNpcs = { { npcName = "Cursed Ooze" } } } },
			{ t = "kill", subject = "Mottled Screecher" },
			{ t = "kill", subject = "Bluegill Murloc" },
			{ t = "interact", subject = "Cart" },
			{ t = "kill", subject = "Gnoll", status = "done" },
		})
		emit({ tnames(), look() })
		-- the arrow on a row (the player clicked it): its mob first, before the step's own (#2011)
		q.engine.waypoint = { stepIndex = 43, goalIndex = 1 }
		Polestar.Fire("WAYPOINT_CHANGED", q.engine.waypoint)
		stub.runTimers()
		emit(tnames())
		local here = {}
		for i, n in ipairs((B.HereNames())) do here[i] = n end
		emit(here)
	"#,
		]
		.concat(),
	);
	assert_eq!(out[0], "Mottled Screecher");
	assert_eq!(out[1][0], "Mottled Screecher, Blac, Blue, Curs", "adaptive /tar fits all four names while keeping the first kill promoted (#1441, #6047)");
	assert_eq!(out[1][1]["name"], "Mottled Screecher");
	assert_eq!(out[1][1]["minis"], json!(["icon-collect", "icon-kill", "icon-collect"]));
	assert_eq!(out[2], "Bluegill Murloc, Mottled Screecher, Blac, Curs", "the aimed row's mob comes first and adaptive /tar keeps all four names (#2011, #6047)");
	assert_eq!(out[3], json!(["Bluegill Murloc", "Black Ooze", "Mottled Screecher", "Cursed Ooze"]), "HereNames: the rows' mobs alone, the same way, the arrow's row first");
}

#[test]
fn target_button_while_you_re_here_mobs_alone_on_a_step_without_mobs_after_an_npc_step_s_npc_1441() {
	let out = look_run(
		&[
			TARGET_HERE_ROWS,
			r#"
		q.step({ { t = "goto", map = 9000, x = 1, y = 1 } })
		emit({ tnames(), t:IsShown() })
		rows({ { t = "kill", subject = "Black Ooze" } })
		emit({ tnames(), t:IsShown(), look().icon })
		q.step({ { t = "turnin", quest = 9, npc = 240, npcName = "Marshal Dughan" } })
		emit(tnames())
	"#,
		]
		.concat(),
	);
	assert_eq!(out[0], json!(["", false]));
	assert_eq!(out[1], json!(["Black Ooze", true, "icon-kill"]));
	assert_eq!(out[2], "Marshal Dughan, Black Ooze", "an NPC step: its NPC first (no place known: near), the rows' mobs after (#1623)");
}

// #1623 (Emil, Duskwood step 7): on a step whose goals are NPCs (turn in to Sven Yorgen, 400 yd off) with a While
// you're here row up (Skeletal Fiend, 40 yd), the target button and the step key put the rows' mobs first while the
// player stands farther than the While you're here radius (180 yd) from every one of the step's NPCs, and the NPC
// first once within it; each name takes its own kind's ping and mark. A check each second re-orders them as the
// player walks across the radius. Sven stands at map 9000 50,40: world (200, 0); the player starts at (0, 0).
const SVEN_STEP: &str = r#"
q.step({
	{ t = "turnin", quest = 230, npc = 311, npcName = "Sven Yorgen", map = 9000, x = 50, y = 40 },
	{ t = "accept", quest = 262, npc = 311, npcName = "Sven Yorgen", map = 9000, x = 50, y = 40 },
})
"#;

#[test]
fn target_button_while_you_re_here_mobs_before_the_step_s_npc_beyond_the_radius_after_it_within_1623() {
	let script = [
		LOOK,
		TARGET_HERE_ROWS,
		r#"
		set("markTarget", true)
		-- The right click's macro (macrotext2): the same names and marks with the ping.
		local function macro() return t:GetAttribute("macrotext2") end
		local function at(wx) q.player = { c = 0, wx = wx, wy = 0 }; stub.advance(1.1) end
		"#,
		SVEN_STEP,
		r#"
		emit(tnames())
		rows({ { t = "kill", subject = "Skeletal Fiend" } })
		emit({ tnames(), look().name, macro() })
		at(100)
		emit({ tnames(), look().name, macro() })
		at(21)
		emit(tnames())
		at(19)
		emit(tnames())
		q.click(t, false)
		emit({ look().name, macro() })
		Polestar.Set("behavior.whileHereRadius", 300)
		stub.advance(1.1)
		emit(tnames())
		rows({})
		at(-500)
		emit(tnames())
	"#,
	]
	.concat();
	let out = run_with(&script, "SLASH_PING1 = \"/ping\"", None);
	let mob_first =
		"/cleartarget [nocombat][dead]\n/targetexact Skeletal Fiend\n/targetexact [noharm] Skeletal Fiend\n/cleartarget [dead][noharm]\n/targetexact [noexists] Sven Yorgen\n/cleartarget [dead]\n/ping [@target]\n/tm [@target,harm,nodead] !8\n/tm [@target,noharm,nodead] !1";
	let npc_first = "/cleartarget [nocombat][dead]\n/targetexact Sven Yorgen\n/cleartarget [dead]\n/targetexact [noexists] Skeletal Fiend\n/cleartarget [dead]\n/ping [@target]\n/tm [@target,harm,nodead] !8\n/tm [@target,noharm,nodead] !1";
	assert_eq!(out[0], "Sven Yorgen", "no rows: the NPC alone");
	assert_eq!(out[1], json!(["Skeletal Fiend, Sven Yorgen", "Skeletal Fiend", mob_first]), "200 yd from Sven: the row's mob first, pinged, each kind with its own mark (#2152)");
	assert_eq!(out[2], json!(["Sven Yorgen, Skeletal Fiend", "Sven Yorgen", npc_first]), "100 yd: Sven first, pinged, each kind with its own mark");
	assert_eq!(out[3], "Sven Yorgen, Skeletal Fiend", "179 yd: still within");
	assert_eq!(out[4], "Skeletal Fiend, Sven Yorgen", "181 yd: beyond again");
	assert_eq!(out[5], json!(["Sven Yorgen", npc_first]), "a press: Sven next, pinged, with his own kind's mark");
	assert_eq!(out[6], "Sven Yorgen, Skeletal Fiend", "a wider radius: 181 yd is within it");
	assert_eq!(out[7], "Sven Yorgen", "the rows hid: the NPC alone, wherever the player stands");
}

#[test]
fn step_key_while_you_re_here_mobs_before_the_step_s_npc_beyond_the_radius_after_it_within_1623() {
	let script = [
		HERE_ROWS,
		r#"
		-- The right click's macro (macrotext2): the same names with the ping.
		local s = PolestarStepButton
		local function at(wx) q.player = { c = 0, wx = wx, wy = 0 }; stub.advance(1.1) end
		"#,
		SVEN_STEP,
		r#"
		emit({ names(), s:GetAttribute("macrotext2") })
		rows({ { t = "kill", subject = "Skeletal Fiend" } })
		emit({ names(), s:GetAttribute("macrotext2") })
		at(100)
		emit({ names(), s:GetAttribute("macrotext2") })
		at(-10)
		emit(names())
	"#,
	]
	.concat();
	let out = run_with(&script, "SLASH_PING1 = \"/ping\"", None);
	assert_eq!(out[0], json!(["Sven Yorgen", "/cleartarget [nocombat][dead]\n/targetexact Sven Yorgen\n/cleartarget [dead]\n/ping [@target]"]), "no rows: the NPC keeps the key, pinged");
	assert_eq!(
		out[1],
		json!([
			"Skeletal Fiend, Sven Yorgen",
			"/cleartarget [nocombat][dead]\n/targetexact Skeletal Fiend\n/targetexact [noharm] Skeletal Fiend\n/cleartarget [dead][noharm]\n/targetexact [noexists] Sven Yorgen\n/cleartarget [dead]\n/ping [@target]"
		]),
		"200 yd: the row's mob first, pinged"
	);
	assert_eq!(
		out[2],
		json!([
			"Sven Yorgen, Skeletal Fiend",
			"/cleartarget [nocombat][dead]\n/targetexact Sven Yorgen\n/cleartarget [dead]\n/targetexact [noexists] Skeletal Fiend\n/cleartarget [dead]\n/ping [@target]"
		]),
		"100 yd: Sven first, pinged too"
	);
	assert_eq!(out[3], "Skeletal Fiend, Sven Yorgen", "210 yd: the mob first again");
}

#[test]
fn target_button_while_you_re_here_mobs_go_with_the_rows_and_change_only_out_of_combat_1441() {
	let out = look_run(
		&[
			TARGET_HERE_ROWS,
			r#"
		q.step({ { t = "kill", target = "Mottled Screecher" } })
		rows({ { t = "kill", subject = "Black Ooze" } })
		emit(tnames())
		q.combat(true)
		rows({})
		emit({ tnames(), QoL.HasQueued("target"), look().minis })
		q.combat(false)
		emit({ tnames(), look().minis })
		q.combat(true)
		rows({ { t = "kill", subject = "Bluegill Murloc" } })
		emit(tnames())
		q.combat(false)
		emit(tnames())
	"#,
		]
		.concat(),
	);
	assert_eq!(out[0], "Mottled Screecher, Black Ooze");
	assert_eq!(out[1], json!(["Mottled Screecher, Black Ooze", true, ["icon-kill"]]), "the macro and the picture wait for the fight's end");
	assert_eq!(out[2], json!(["Mottled Screecher", {}]), "the rows hid: their mobs go");
	assert_eq!(out[3], "Mottled Screecher");
	assert_eq!(out[4], "Mottled Screecher, Bluegill Murloc");
}

// ---------------------------------------------------------------------------
// XP and pace
// ---------------------------------------------------------------------------

#[test]
fn xp_session_and_rolling_rate_time_to_level_kills_and_quests_to_level_rested() {
	let out = run(r#"
		q.rested = 600
		-- 10 kills of 50 XP over 10 minutes, kill message before the gain
		for i = 1, 10 do
			stub.advance(60)
			stub.fire("CHAT_MSG_COMBAT_XP_GAIN", "secret")
			q.gainXP(50)
		end
		-- one quest of 200 XP, turn-in event before the gain
		stub.fire("QUEST_TURNED_IN", 7, 200, 0)
		q.gainXP(200)
		local st = QoL.GetXPStats()
		emit({ xp = st.xp, remaining = st.remaining, sessionXP = st.sessionXP, sessionRate = st.sessionRate,
			rollingRate = st.rollingRate, ttl = st.timeToLevel, kills = st.sessionKills, quests = st.sessionQuests,
			avgKill = st.avgKillXP, avgQuest = st.avgQuestXP, k2l = st.killsToLevel, q2l = st.questsToLevel,
			rested = st.rested, restedPct = st.restedPercent, rate = st.rate })
	"#);
	let s = &out[0];
	assert_eq!(s["xp"], 700);
	assert_eq!(s["remaining"], 300);
	assert_eq!(s["sessionXP"], 700);
	near(&s["sessionRate"], (700.0 / 600.0) * 3600.0, 1e-6);
	assert_eq!(s["rollingRate"], s["sessionRate"], "within the rolling window both agree");
	near(&s["ttl"], (300.0 / s["rate"].as_f64().unwrap()) * 3600.0, 1e-6);
	assert_eq!(s["kills"], 10);
	assert_eq!(s["quests"], 1);
	assert_eq!(s["avgKill"], 50);
	assert_eq!(s["avgQuest"], 200);
	assert_eq!(s["k2l"], 6);
	assert_eq!(s["q2l"], 2);
	assert_eq!(s["rested"], 600);
	assert_eq!(s["restedPct"], 60);
}

#[test]
fn xp_gains_are_attributed_in_either_event_order_the_rolling_rate_forgets_old_xp() {
	let out = run(r#"
		q.gainXP(80)                                 -- gain first, kill message after
		stub.fire("CHAT_MSG_COMBAT_XP_GAIN", "x")
		stub.advance(5)
		q.gainXP(300)                                -- quest gain first, turn-in after
		stub.fire("QUEST_TURNED_IN", 9, 300, 0)
		stub.advance(5)
		stub.fire("CHAT_MSG_COMBAT_XP_GAIN", "x")    -- kill message and quest gain coincide
		q.gainXP(150)
		stub.fire("QUEST_TURNED_IN", 10, 150, 0)
		stub.advance(5)
		q.gainXP(40)                                 -- exploration: no explanation, not a kill
		stub.advance(2)
		local st = QoL.GetXPStats()
		emit({ kills = st.sessionKills, quests = st.sessionQuests, avgKill = st.avgKillXP, avgQuest = st.avgQuestXP })
		stub.advance(1200)
		q.gainXP(10)
		st = QoL.GetXPStats()
		emit({ rolling = st.rollingRate, session = st.sessionRate, rate = st.rate, seconds = st.sessionSeconds })
	"#);
	let (a, b) = (&out[0], &out[1]);
	assert_eq!(*a, json!({ "kills": 1, "quests": 2, "avgKill": 80, "avgQuest": 225 }));
	near(&b["rolling"], (10.0 / 900.0) * 3600.0, 1e-6);
	near(&b["session"], ((80.0 + 300.0 + 150.0 + 40.0 + 10.0) / b["seconds"].as_f64().unwrap()) * 3600.0, 1e-6);
	assert_eq!(b["rate"], b["rolling"]);
}

#[test]
fn xp_level_ups_close_a_split_per_level_in_charstate() {
	let out = run(r#"
		stub.advance(100)
		stub.fire("CHAT_MSG_COMBAT_XP_GAIN", "x")
		q.gainXP(400)
		stub.advance(200)
		stub.fire("QUEST_TURNED_IN", 3, 700, 0)
		q.gainXP(700)                                -- 1100 of 1000: level 11, 100 into it
		stub.advance(50)
		local splits = PolestarCharDB.qol.xp.splits
		emit({ s10 = splits[10], level = PolestarCharDB.qol.xp.level })
		local st = QoL.GetXPStats()
		emit({ level = st.level, xp = st.xp, levelSeconds = math.floor(st.levelSeconds * 1000 + 0.5) / 1000 })
		-- UnitLevel lagging one event: XP dropped at the same level still closes the level
		q.xp = 1150
		stub.fire("PLAYER_XP_UPDATE", "player")
		q.xp = 20
		q.xpMax = 1200
		stub.fire("PLAYER_XP_UPDATE", "player")
		emit({ s11 = PolestarCharDB.qol.xp.splits[11] ~= nil, level = PolestarCharDB.qol.xp.level })
	"#);
	let (splits, st, again) = (&out[0], &out[1], &out[2]);
	assert_eq!(splits["level"], 11);
	assert_eq!(splits["s10"]["seconds"], 300);
	assert_eq!(splits["s10"]["xp"], 1000);
	assert_eq!(splits["s10"]["kills"], 1);
	assert_eq!(splits["s10"]["quests"], 1);
	assert!(splits["s10"]["partial"].is_null(), "tracked from 0 XP: a full level");
	assert!(splits["s10"]["at"].as_f64().unwrap() > 0.0);
	assert_eq!(*st, json!({ "level": 11, "xp": 100, "levelSeconds": 50 }));
	assert_eq!(*again, json!({ "s11": true, "level": 12 }));
}

#[test]
fn xp_tracker_off_returns_nil_and_prints_nothing() {
	let out = run(r#"
		set("xpTracker", false)
		q.gainXP(100)
		emit(QoL.GetXPStats() == nil)
		SlashCmdList.POLESTAR("xp")
		emit(printed("tracker is off"))
	"#);
	assert_eq!(out[0], true);
	assert_eq!(out[1], true);
}

#[test]
fn xp_level_up_prints_private_local_chat_line_for_whole_levels_only() {
	let out = run(r#"
		local sent = 0
		SendChatMessage = function() sent = sent + 1 end
		C_ChatInfo = C_ChatInfo or {}
		C_ChatInfo.SendChatMessage = function() sent = sent + 1 end
		stub.messages = {}
		stub.advance(100)
		stub.fire("CHAT_MSG_COMBAT_XP_GAIN", "x")
		q.gainXP(400)
		stub.advance(200)
		stub.fire("QUEST_TURNED_IN", 3, 700, 0)
		q.gainXP(700)
		stub.fire("PLAYER_LEVEL_UP", 11, 0, 0, 0, 0, 0, 0, 0, 0)
		local whole = {}
		for _, m in ipairs(stub.messages) do
			whole[#whole + 1] = m:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
		end
		-- Partial level stays silent
		PolestarCharDB.qol.xp.partial = true
		stub.messages = {}
		stub.advance(60)
		q.gainXP(1200)
		local partial = #stub.messages
		-- Tracker off stays silent
		set("xpTracker", false)
		stub.messages = {}
		stub.advance(60)
		q.gainXP(1300)
		local off = #stub.messages
		emit({ whole = whole, partial = partial, off = off, sent = sent })
	"#);
	assert_eq!(
		out[0],
		json!({
			"whole": ["Polestar: Level 11 in 5m, 1 kill, 1 quest."],
			"partial": 0,
			"off": 0,
			"sent": 0
		})
	);
}

// The client sends UPDATE_EXHAUSTION with every XP gain, in the same frame as PLAYER_XP_UPDATE: the guide window was
// painted twice per kill (#2537). In the frame of the last QOL_XP_UPDATED with the rest bonus unchanged it says
// nothing more; a rest bonus that moved, or an UPDATE_EXHAUSTION of its own (resting in an inn), still updates.
#[test]
fn an_xp_gain_and_its_exhaustion_event_in_one_frame_send_one_xp_update() {
	let out = run(r#"
		local n = 0
		Polestar.On("QOL_XP_UPDATED", function() n = n + 1 end)
		q.rested = 0
		local function count(fn) n = 0; fn(); return n end
		emit({
			kill = count(function() q.gainXP(120); stub.fire("UPDATE_EXHAUSTION") end),
			rested = count(function() q.rested = 400; q.gainXP(120); q.rested = 280; stub.fire("UPDATE_EXHAUSTION") end),
			inn = count(function() stub.advance(1); q.rested = 600; stub.fire("UPDATE_EXHAUSTION") end),
			alone = count(function() stub.advance(1); stub.fire("UPDATE_EXHAUSTION") end),
		})
	"#);
	assert_eq!(out[0], json!({ "kill": 1, "rested": 2, "inn": 1, "alone": 1 }));
}

// The guide's level on the game's XP bar (QoL/XPMark.lua).
const XPMARK: &str = r#"
local function mark(bar)
	local f = QoL.XPMark.frame
	if not (f and f:IsShown()) then return { shown = false } end
	local point, rel, relPoint = f:GetPoint(1)
	local tick, tickRel, tickRelPoint = f.Tick:GetPoint(1)
	local r, g, b = f.Tick:GetVertexColor()
	local ar, ag, ab = Polestar.Theme.Accent()
	return {
		shown = true, text = f.Label:GetText(), underBar = f:GetParent() == bar,
		spans = point == "TOPLEFT" and rel == bar.StatusBar and f:GetNumPoints() == 2,
		tick = tick .. ">" .. tickRelPoint, tickOnMark = tickRel == f,
		accent = r == ar and g == ag and b == ab, aboveText = f:GetFrameLevel() > bar.OverlayFrame:GetFrameLevel(),
	}
end
"#;

#[test]
fn xp_mark_the_label_reads_the_next_level_or_the_target_and_how_many_levels_away_it_is() {
	let out = run(r#"
		local M = QoL.XPMark
		emit({ next = M.Label(10, 11), far = M.Label(10, 14), same = M.Label(10, 10) or "nil", below = M.Label(10, 8) or "nil",
			none = M.Label(10, nil) or "nil" })
	"#);
	assert_eq!(out[0], json!({ "next": "Guide: 11", "far": "Guide: 14 (4 levels)", "same": "nil", "below": "nil", "none": "nil" }));
}

#[test]
fn xp_mark_a_point_inside_this_level_puts_the_tick_at_that_share_of_the_bar_one_in_a_later_level_names_the_share() {
	let out = run(&[
		XPMARK,
		r#"
		local M = QoL.XPMark
		emit({ same = M.Label(10, 10, 0.4), later = M.Label(10, 12, 0.4), whole = M.Label(10, 10) or "nil" })
		local bar = q.xpBar()
		q.engine.levelTarget, q.engine.levelFrac = 10, 0.4
		q.step({ { t = "level", level = 10, frac = 0.4 } })
		local f = M.frame
		local _, _, _, x = f.Tick:GetPoint(1)
		emit({ text = f.Label:GetText(), shown = f:IsShown(), x = x, width = f:GetWidth() or 0 })
		q.engine.levelTarget, q.engine.levelFrac = 12, nil
		q.step({ { t = "level", level = 12 } })
		local _, _, _, x2 = f.Tick:GetPoint(1)
		emit({ text = f.Label:GetText(), x = x2 })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "same": "Guide: 40% of this level", "later": "Guide: 12 (40%)", "whole": "nil" }));
	assert_eq!(out[1]["text"], "Guide: 40% of this level");
	assert_eq!(out[1]["shown"], true);
	near(&out[1]["x"], -0.6 * out[1]["width"].as_f64().unwrap(), 1e-6);
	assert_eq!(out[2], json!({ "text": "Guide: 12 (2 levels)", "x": 0 }), "a whole level: back at the bar's end");
}

#[test]
fn xp_mark_a_tick_at_the_right_end_of_the_shown_xp_bar_labelled_with_the_guide_s_next_level_target_made_through_createframeunder() {
	let out = run(&[
		XPMARK,
		r#"
		local bar = q.xpBar()
		q.engine.levelTarget = 11
		q.step({ { t = "level", level = 11 } })
		emit(mark(bar))
		q.engine.levelTarget = 14
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 } })
		emit(mark(bar))
		-- a level-up moves the count down without a step change
		stub.fire("PLAYER_LEVEL_UP", 11)
		q.level = 11
		stub.runTimers()
		emit(mark(bar))
		emit(table.concat(stub.underGameFrames, "; "))
	"#,
	]
	.concat());
	let (next, far, levelled, under) = (&out[0], &out[1], &out[2], &out[3]);
	assert_eq!(
		*next,
		json!({
			"shown": true, "text": "Guide: 11", "underBar": true, "spans": true, "tick": "TOPRIGHT>TOPRIGHT", "tickOnMark": true,
			"accent": true, "aboveText": true,
		})
	);
	assert_eq!(far["text"], "Guide: 14 (4 levels)");
	assert_eq!(far["shown"], true);
	assert_eq!(levelled["text"], "Guide: 14 (3 levels)");
	assert_eq!(*under, "", "no frame created with a game frame as its parent");
}

#[test]
fn xp_mark_hidden_with_the_option_off_without_a_target_without_the_xp_bar_or_at_the_maximum_level() {
	let out = run(&[
		XPMARK,
		r#"
		local bar = q.xpBar()
		q.engine.levelTarget = 12
		q.step({ { t = "level", level = 12 } })
		emit(mark(bar).shown)
		set("xpTargetMark", false)
		emit(mark(bar).shown)
		set("xpTargetMark", true)
		emit(mark(bar).shown)
		q.engine.levelTarget = nil
		q.step({ { t = "kill", target = "Wolf", quest = 5, oi = 1 } })
		emit(mark(bar).shown)

		-- no XP bar at all (another addon's, or none)
		q.engine.levelTarget = 12
		StatusTrackingBarManager, StatusTrackingBarInfo = nil, nil
		q.step({ { t = "level", level = 12 } })
		emit(mark(bar).shown)
		-- the game's bar there, but the experience bar not shown
		local hidden = q.xpBar(false)
		q.step({ { t = "level", level = 12 } })
		emit(mark(hidden).shown)
		-- the maximum level
		hidden:Show()
		q.level, q.maxLevel, q.engine.levelTarget = 60, 60, 61
		q.gainXP(0)
		stub.runTimers()
		emit(mark(hidden).shown)
	"#,
	]
	.concat());
	assert_eq!(
		json!({
			"on": out[0].clone(), "off": out[1].clone(), "back": out[2].clone(), "none": out[3].clone(),
			"noBar": out[4].clone(), "hiddenBar": out[5].clone(), "maxed": out[6].clone(),
		}),
		json!({ "on": true, "off": false, "back": true, "none": false, "noBar": false, "hiddenBar": false, "maxed": false })
	);
}

// A whole-UI addon (ErgoBars, ElvUI's kind) hides the game's bars by parenting them to a hidden frame: the bar is
// still IsShown, but nothing of it is on screen. No mark then, and no scan of the guide for one on every XP gain.
#[test]
fn xp_mark_a_bar_hidden_under_a_hidden_parent_gets_no_mark_and_no_level_target_lookup_on_xp() {
	let out = run(&[
		XPMARK,
		r#"
		local bar = q.xpBar()
		q.engine.levelTarget = 12
		q.step({ { t = "level", level = 12 } })
		local before = mark(bar).shown
		local E = Polestar.Engine
		local asked, real = 0, E.LevelTarget
		E.LevelTarget = function(...) asked = asked + 1 return real(...) end
		local attic = CreateFrame("Frame")
		attic:Hide()
		StatusTrackingBarManager:SetParent(attic)
		q.gainXP(10)
		stub.runTimers()
		emit({ before = before, onScreen = QoL.XPMark.frame:IsVisible(), asked = asked, stillShown = bar:IsShown() })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "before": true, "onScreen": false, "asked": 0, "stillShown": true }));
}

// Alt+Z hides UIParent, and the XP bar with it. A refresh then (an XP gain) mustn't hide the mark for good:
// it comes back with the UI, as it did before the early return above.
#[test]
fn xp_mark_comes_back_with_the_ui_after_an_xp_gain_while_the_ui_was_hidden() {
	let out = run(&[
		XPMARK,
		r#"
		local bar = q.xpBar()
		q.engine.levelTarget = 12
		q.step({ { t = "level", level = 12 } })
		UIParent:Hide()
		q.gainXP(10)
		stub.runTimers()
		UIParent:Show()
		emit({ shown = mark(bar).shown, onScreen = QoL.XPMark.frame:IsVisible() })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "shown": true, "onScreen": true }));
}

// FlareUI replaces Blizzard's XP bar (hiding MainStatusTrackingBarContainer) with FlareUI_XPBar.Left:
// XPMark attaches to FlareUI_XPBar.Left while it shows XP, hides when it switches to Reputation, survives
// Alt+Z, and QuestXP attaches to it too; hovering it while it shows another bar opens no Experience tooltip.
#[test]
fn flareui_xp_bar_gets_xp_target_mark_and_quest_xp_overlay() {
	let out = run(r#"
		local blizz = q.xpBar()
		MainStatusTrackingBarContainer:Hide()
		local flare = CreateFrame("Frame", "FlareUI_XPBar", UIParent)
		flare:SetFrameStrata("MEDIUM")
		flare:SetFrameLevel(1)
		flare.Left = CreateFrame("StatusBar", nil, flare)
		flare.Left:SetFrameLevel(3)
		flare.Left:SetSize(280, 14)
		flare.Left.info = { kind = "xp" }
		q.engine.levelTarget = 14
		q.step({ { t = "level", level = 14 } })
		local mf = QoL.XPMark.frame
		local _, rel = mf:GetPoint(1)
		local onFlare = {
			barMatch = QoL.XPMark.Bar() == flare.Left,
			shown = mf:IsShown() and true or false,
			parentMatch = mf:GetParent() == flare.Left,
			spans = rel == flare.Left,
			aboveFlare = mf:GetFrameLevel() > flare.Left:GetFrameLevel() + 3,
			text = mf.Label:GetText(),
			underGame = table.concat(stub.underGameFrames, "; "),
		}
		-- Alt+Z hides UIParent and brings the mark back with the UI.
		UIParent:Hide(); q.gainXP(10); stub.runTimers(); UIParent:Show()
		local afterAltZ = { shown = mf:IsShown() and true or false, visible = mf:IsVisible() and true or false }
		-- Switching FlareUI_XPBar.Left to Reputation hides the stale XP mark (even though Blizzard's bar is hidden).
		flare.Left.info.kind = "rep"
		q.gainXP(10); stub.runTimers()
		local onRep = mf:IsShown() and true or false
		flare.Left.info.kind = "xp"
		flare:Hide(); flare:Show(); stub.runTimers()
		local backOnXP = mf:IsShown() and true or false

		-- QuestXP's completed-quest fill goes on FlareUI's bar as well.
		local ready = { [11] = true }
		C_QuestLog.GetInfo = function(i) return i == 1 and { questID = 11, isHeader = false, isHidden = false } or nil end
		C_QuestLog.ReadyForTurnIn = function(id) return ready[id] == true end
		GetQuestLogRewardXP = function() return 250 end
		q.log[11] = true
		stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
		local qf = QoL.QuestXP.frame
		qf:SetSize(280, 14)
		stub.RunScript(qf, "OnSizeChanged")
		local qxpOnFlare = {
			shown = qf:IsShown() and true or false,
			parentMatch = qf:GetParent() == flare.Left,
			level = qf:GetFrameLevel(),
		}
		-- Hovering FlareUI_XPBar.Left while it shows Reputation must never attach an Experience/Quest XP tooltip
		-- (before Refresh runs or after). With no XP bar active the fill goes, but the ready quests stay listed for the
		-- guide window's XP line's menu (QuestXP.CanChoose).
		flare.Left.info.kind = "rep"
		GameTooltip:Hide()
		stub.RunScript(flare.Left, "OnEnter")
		local repTipBeforeRefresh = GameTooltip:IsShown() and true or false
		stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
		local repAfterRefresh = { total = QoL.QuestXP.total, fill = qf:IsShown() and true or false, menu = QoL.QuestXP.CanChoose() and true or false }
		GameTooltip:Hide()
		stub.RunScript(flare.Left, "OnEnter")
		local repTipAfterRefresh = GameTooltip:IsShown() and true or false
		FlareUI_XPBar, GetQuestLogRewardXP, C_QuestLog.GetInfo, C_QuestLog.ReadyForTurnIn = nil, nil, nil, nil, nil
		emit({
			onFlare = onFlare, afterAltZ = afterAltZ, onRep = onRep, backOnXP = backOnXP,
			qxpOnFlare = qxpOnFlare,
			repTipBeforeRefresh = repTipBeforeRefresh, repAfterRefresh = repAfterRefresh,
			repTipAfterRefresh = repTipAfterRefresh,
		})
	"#);
	let r = &out[0];
	assert_eq!(
		r["onFlare"],
		json!({
			"barMatch": true, "shown": true, "parentMatch": true, "spans": true,
			"aboveFlare": true, "text": "Guide: 14 (4 levels)", "underGame": "",
		}),
		"XPMark attaches cleanly above FlareUI_XPBar.Left: {r}"
	);
	assert_eq!(r["afterAltZ"], json!({ "shown": true, "visible": true }), "Alt+Z preserves FlareUI XPMark: {r}");
	assert_eq!(r["onRep"], false, "switching FlareUI_XPBar.Left to rep hides the XP mark: {r}");
	assert_eq!(r["backOnXP"], true, "returning to XP and showing FlareUI_XPBar restores the mark: {r}");
	assert_eq!(r["qxpOnFlare"], json!({ "shown": true, "parentMatch": true, "level": 4 }), "QuestXP attaches to FlareUI_XPBar.Left: {r}");
	assert_eq!(r["repTipBeforeRefresh"], false, "hovering non-XP FlareUI_XPBar.Left never opens QuestXP tooltip: {r}");
	assert_eq!(r["repAfterRefresh"], json!({ "total": 250, "fill": false, "menu": true }), "no XP bar active: no fill, the menu keeps its quests: {r}");
	assert_eq!(r["repTipAfterRefresh"], false, "hovering non-XP FlareUI_XPBar.Left after Refresh stays quiet: {r}");
}

// EllesmereUI Action Bars (EllesmereEAB_XPBar), ElvUI (ElvUI_ExperienceBarHolder), Bartender4
// (BT4StatusTrackingBarManager), and NDui (NDuiExpRepBar) each get XPMark + QuestXP overlays,
// tooltip lines, right-click menu, and Alt+Z preservation when Blizzard's bar is hidden.
#[test]
fn ellesmereui_and_ui_suite_xp_bars_get_xp_mark_and_quest_xp_overlay() {
	let out = run(r#"
		local blizz = q.xpBar()
		MainStatusTrackingBarContainer:Hide()

		local ready = { [11] = true }
		C_QuestLog.GetInfo = function(i) return i == 1 and { questID = 11, isHeader = false, isHidden = false } or nil end
		C_QuestLog.ReadyForTurnIn = function(id) return ready[id] == true end
		GetQuestLogRewardXP = function() return 250 end
		q.log[11] = true
		q.engine.levelTarget = 14

		-- EllesmereUI Action Bars XP bar
		local eui = CreateFrame("Frame", "EllesmereEAB_XPBar", UIParent)
		eui:SetFrameStrata("MEDIUM")
		eui:SetFrameLevel(10)
		eui._bar = CreateFrame("StatusBar", "EllesmereEAB_XPBar_Bar", eui)
		eui._bar:SetFrameLevel(11)
		eui._bar:SetSize(398, 16)
		eui._textHost = CreateFrame("Frame", nil, eui._bar)
		eui._textHost:SetFrameLevel(13)
		eui:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_CURSOR")
			GameTooltip:SetText("Experience")
			GameTooltip:Show()
		end)
		q.step({ { t = "level", level = 14 } })
		stub.fire("QUEST_LOG_UPDATE"); stub.runTimers()
		local mf, qf = QoL.XPMark.frame, QoL.QuestXP.frame
		qf:SetSize(398, 16); stub.RunScript(qf, "OnSizeChanged")
		local _, mRel = mf:GetPoint(1)
		local _, qRel = qf:GetPoint(1)
		local W = Polestar.Widgets
		local menus, show = {}, W.ShowMenu
		W.ShowMenu = function(owner, items, opts) menus[#menus + 1] = owner; return show(owner, items, opts) end
		GameTooltip:Hide()
		stub.RunScript(eui, "OnEnter")
		local euiTipHasPending = table.concat(GameTooltip.lines, "\n"):find("Pending quest XP", 1, true) ~= nil
		stub.RunScript(eui, "OnMouseUp", "RightButton")
		local onEllesmere = {
			barMatch = QoL.XPMark.Bar() == eui,
			mShown = mf:IsShown() and true or false,
			mParent = mf:GetParent() == eui,
			mSpansInner = mRel == eui._bar,
			mAboveText = mf:GetFrameLevel() > eui._textHost:GetFrameLevel(),
			qShown = qf:IsShown() and true or false,
			qParent = qf:GetParent() == eui,
			qSpansInner = qRel == eui._bar,
			qBetweenBarAndText = qf:GetFrameLevel() > eui._bar:GetFrameLevel() and qf:GetFrameLevel() < eui._textHost:GetFrameLevel(),
			tipHasPending = euiTipHasPending,
			menuOwner = menus[#menus] == eui,
			underGame = table.concat(stub.underGameFrames, "; "),
		}

		-- Alt+Z hides UIParent while Blizzard's bar is hidden by its own container: EllesmereUI stays attached.
		UIParent:Hide(); q.gainXP(10); stub.runTimers(); UIParent:Show()
		local afterAltZ = {
			barMatch = QoL.XPMark.Bar() == eui,
			mShown = mf:IsShown() and true or false,
			mVisible = mf:IsVisible() and true or false,
			qShown = qf:IsShown() and true or false,
			qVisible = qf:IsVisible() and true or false,
		}
		eui:Hide(); EllesmereEAB_XPBar, EllesmereEAB_XPBar_Bar = nil, nil

		-- ElvUI: ElvUI_ExperienceBarHolder + ElvUI_ExperienceBar
		local elvHolder = CreateFrame("Frame", "ElvUI_ExperienceBarHolder", UIParent)
		elvHolder:SetFrameLevel(4)
		local elvBar = CreateFrame("StatusBar", "ElvUI_ExperienceBar", elvHolder)
		elvBar:SetFrameLevel(5)
		q.gainXP(10); stub.runTimers()
		local _, elvRel = mf:GetPoint(1)
		local onElv = {
			barMatch = QoL.XPMark.Bar() == elvHolder,
			mShown = mf:IsShown() and true or false,
			mSpansFill = elvRel == elvBar,
			qParent = qf:GetParent() == elvHolder,
		}
		elvHolder:Hide(); ElvUI_ExperienceBarHolder, ElvUI_ExperienceBar = nil, nil

		-- Bartender4: BT4StatusTrackingBarManager
		local bt4Mgr = CreateFrame("Frame", "BT4StatusTrackingBarManager", UIParent)
		local bt4Cont = CreateFrame("Frame", nil, bt4Mgr)
		local bt4Bar = CreateFrame("Frame", nil, bt4Cont)
		bt4Bar:SetFrameLevel(2)
		bt4Bar.StatusBar = CreateFrame("StatusBar", nil, bt4Bar)
		bt4Bar.OverlayFrame = CreateFrame("Frame", nil, bt4Bar)
		bt4Bar.OverlayFrame:SetFrameLevel(5)
		bt4Cont.bars = { [StatusTrackingBarInfo.BarsEnum.Experience] = bt4Bar }
		bt4Mgr.barContainers = { bt4Cont }
		q.gainXP(10); stub.runTimers()
		local onBt4 = {
			barMatch = QoL.XPMark.Bar() == bt4Bar,
			mAboveOverlay = mf:GetFrameLevel() > bt4Bar.OverlayFrame:GetFrameLevel(),
			qBelowOverlay = qf:GetFrameLevel() < bt4Bar.OverlayFrame:GetFrameLevel(),
		}
		bt4Mgr:Hide(); BT4StatusTrackingBarManager = nil

		-- NDui: NDuiExpRepBar
		local nduiBar = CreateFrame("StatusBar", "NDuiExpRepBar", UIParent)
		nduiBar:SetFrameLevel(3)
		q.gainXP(10); stub.runTimers()
		local onNdui = {
			barMatch = QoL.XPMark.Bar() == nduiBar,
			mShown = mf:IsShown() and true or false,
			qParent = qf:GetParent() == nduiBar,
		}
		nduiBar:Hide(); NDuiExpRepBar = nil

		-- Clean fallback when no suite bar is shown: Blizzard's container returning re-attaches cleanly.
		q.gainXP(10); stub.runTimers()
		local noneShown = { mShown = mf:IsShown() and true or false, qShown = qf:IsShown() and true or false }
		MainStatusTrackingBarContainer:Show()
		q.gainXP(10); stub.runTimers()
		local blizzBack = { barMatch = QoL.XPMark.Bar() == blizz, mShown = mf:IsShown() and true or false, qShown = qf:IsShown() and true or false }

		W.ShowMenu = show
		GetQuestLogRewardXP, C_QuestLog.GetInfo, C_QuestLog.ReadyForTurnIn = nil, nil, nil
		emit({
			onEllesmere = onEllesmere, afterAltZ = afterAltZ,
			onElv = onElv, onBt4 = onBt4, onNdui = onNdui,
			noneShown = noneShown, blizzBack = blizzBack,
		})
	"#);
	let r = &out[0];
	assert_eq!(
		r["onEllesmere"],
		json!({
			"barMatch": true, "mShown": true, "mParent": true, "mSpansInner": true, "mAboveText": true,
			"qShown": true, "qParent": true, "qSpansInner": true, "qBetweenBarAndText": true,
			"tipHasPending": true, "menuOwner": true, "underGame": "",
		}),
		"EllesmereUI Action Bars XP bar gets XPMark and QuestXP: {r}"
	);
	assert_eq!(
		r["afterAltZ"],
		json!({ "barMatch": true, "mShown": true, "mVisible": true, "qShown": true, "qVisible": true }),
		"Alt+Z preserves EllesmereUI XPMark and QuestXP while Blizzard's bar stays hidden: {r}"
	);
	assert_eq!(r["onElv"], json!({ "barMatch": true, "mShown": true, "mSpansFill": true, "qParent": true }), "ElvUI XP bar: {r}");
	assert_eq!(r["onBt4"], json!({ "barMatch": true, "mAboveOverlay": true, "qBelowOverlay": true }), "Bartender4 XP bar: {r}");
	assert_eq!(r["onNdui"], json!({ "barMatch": true, "mShown": true, "qParent": true }), "NDui XP bar: {r}");
	assert_eq!(r["noneShown"], json!({ "mShown": false, "qShown": false }), "no visible XP bar hides overlays: {r}");
	assert_eq!(r["blizzBack"], json!({ "barMatch": true, "mShown": true, "qShown": true }), "Blizzard XP bar fallback restores cleanly: {r}");
}

#[test]
fn xp_mark_on_by_default_on_quality_of_life_trackers_and_map_experience() {
	let out = run(r#"
		local found
		for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
			for _, c in ipairs(spec.controls) do
				if c.key == "qol.xpTargetMark" then found = { page = spec.page, tab = spec.tab, section = spec.section } end
			end
		end
		emit({ default = Polestar.GetDefault("qol.xpTargetMark"), where = found or "none" })
	"#);
	// A guiding-only convenience: the mark sits with the level pace on the Guide page.
	assert_eq!(out[0], json!({ "default": true, "where": { "page": "Guide", "tab": "While you play", "section": "Level pace" } }));
}

#[test]
fn options_open_the_quest_log_cleanup_from_quest_log_and_tooltips() {
	let out = run(r#"
		local found, asked
		for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
			for _, c in ipairs(spec.controls) do
				if c.kind == "button" and c.label == "Clean up quest log" then found = { page = spec.page, tab = spec.tab, section = spec.section, c = c } end
			end
		end
		Polestar.On("SHOW_QUEST_ROOM", function() asked = true end)
		if found then found.c.onClick(); found.c = nil end
		emit({ where = found or "none", asked = asked or false })
	"#);
	// Quests' sections follow the player's journey: the cleanup sits in Quest log.
	assert_eq!(out[0], json!({ "where": { "page": "Questing", "tab": "Quests", "section": "Quest log" }, "asked": true }));
}

// ---------------------------------------------------------------------------
// Merchant
// ---------------------------------------------------------------------------

const BAGS: &str = r#"
	q.items[1] = { name = "Broken Fang", quality = 0, price = 7 }
	q.items[2] = { name = "Linen Cloth", quality = 1, price = 13 }
	q.items[3] = { name = "Green Sword", quality = 2, price = 500 }
	q.items[4] = { name = "Grey Quest Thing", quality = 0, noValue = true }
	q.items[5] = { name = "Ruined Pelt", quality = 0, price = 25 }
	q.items[6] = { name = "Epic Ring", quality = 4, price = 9000 }
	q.items[7] = { name = "Uncached Grey", quality = 0, uncached = true }
	q.items[8] = { name = "Unknown quality" }
	q.bags[1].size = 8
	q.addItem(0, 1, 1, 3)
	q.addItem(0, 2, 2, 20)
	q.addItem(0, 3, 3, 1)
	q.addItem(0, 4, 4, 1)
	q.addItem(1, 1, 5, 2)
	q.addItem(1, 2, 6, 1)
	q.addItem(1, 3, 7, 1)
	q.addItem(1, 4, 8, 1)
	for i = 5, 8 do q.addItem(1, i, 1, 1) end
"#;

#[test]
fn merchant_sells_only_grey_items_with_a_vendor_price_and_prints_the_total() {
	let out = run(&[
		BAGS,
		r#"
		q.openMerchant()
		stub.advance(2)
		emit(q.sold)
		emit(q.money)
		local left = {}
		for bag = 0, 1 do for slot, s in pairs(q.bags[bag].slots) do left[#left + 1] = s.itemID end end
		table.sort(left)
		emit(left)
		emit(printed("Sold 9 grey items for 99c"))
	"#,
	]
	.concat());
	let mut sold: Vec<i64> = out[0].as_array().unwrap().iter().map(|v| v.as_i64().unwrap()).collect();
	sold.sort();
	assert_eq!(sold, vec![1, 1, 1, 1, 1, 5]);
	assert_eq!(out[1], 3 * 7 + 2 * 25 + 4 * 7);
	assert_eq!(out[2], json!([2, 3, 4, 6, 7, 8]));
	assert_eq!(out[3], true);
}

#[test]
fn merchant_a_grey_item_a_quest_still_needs_is_not_sold() {
	let out = run(&[
		BAGS,
		r#"
		Polestar.QuestDB = { IsItemNeeded = function(id) return id == 5 end }
		q.openMerchant()
		stub.advance(2)
		emit(q.sold)
		local left = {}
		for bag = 0, 1 do for slot, s in pairs(q.bags[bag].slots) do left[#left + 1] = s.itemID end end
		emit(left)
	"#,
	]
	.concat());
	let mut sold: Vec<i64> = out[0].as_array().unwrap().iter().map(|v| v.as_i64().unwrap()).collect();
	sold.sort();
	assert_eq!(sold, vec![1, 1, 1, 1, 1]);
	assert!(out[1].as_array().unwrap().contains(&json!(5)), "item 5 stays in the bags");
}

// #3979 (FeelTheGurn): ten Singing Blue Crystals, grey, farmed for a guide on the route but not the active tab's,
// went with the junk. A grey item a guide ahead uses (the tooltip's "Don't sell, used in guides") stays.
#[test]
fn merchant_a_grey_item_a_guide_ahead_uses_is_not_sold() {
	let out = run(&[
		BAGS,
		r#"
		q.engine.itemGuides = { [5] = { { guide = { id = "later", title = "Later", steps = {} } } } }
		q.openMerchant()
		stub.advance(2)
		emit(q.sold)
	"#,
	]
	.concat());
	let mut sold: Vec<i64> = out[0].as_array().unwrap().iter().map(|v| v.as_i64().unwrap()).collect();
	sold.sort();
	assert_eq!(sold, vec![1, 1, 1, 1, 1], "the Ruined Pelt (5) stays");
}

#[test]
fn merchant_a_slot_changed_between_ticks_is_re_checked_and_never_sold() {
	let out = run(&[
		BAGS,
		r#"
		q.bags[1].size = 12
		for i = 9, 12 do q.addItem(1, i, 1, 1) end
		q.openMerchant()                 -- the first tick sells 6 of the 10 queued slots
		-- swap a still-queued grey slot for the epic ring
		q.bags[1].slots[12] = { itemID = 6, stackCount = 1 }
		stub.advance(1)
		local used = {}
		for _, c in ipairs(q.calls) do if c[1] == "UseContainerItem" then used[#used + 1] = c[2] .. ":" .. c[3] end end
		emit(used)
		emit(q.sold)
	"#,
	]
	.concat());
	let used = out[0].as_array().unwrap();
	let ids = out[1].as_array().unwrap();
	assert!(!used.contains(&json!("1:12")), "the swapped slot is never used");
	assert!(!ids.contains(&json!(6)));
	assert_eq!(ids.len(), 9);
}

#[test]
fn merchant_never_sells_an_item_a_later_step_keeps_names_the_sellable_ones_first_and_their_tooltip_warns_while_it_is_open() {
	let out = run(&[
		BAGS,
		r#"
		-- The guide keeps Ruined Pelt (grey) for step 14, Linen Cloth for step 9 and a valueless quest item for step 3.
		q.engine.kept = { [5] = 14, [2] = 9, [4] = 3 }
		-- Its tooltip block (QoL.KeptLines): the guide that uses Linen Cloth, under a header that warns at a merchant.
		q.engine.itemGuides = { [2] = { { guide = { id = "g", title = "Guide", steps = {} }, step = 9 } } }
		local function header(id) local b = QoL.KeptLines(id); return b and b.header[1] or false end
		local before = header(2)
		q.openMerchant()
		stub.advance(2)
		local sold = {}
		for _, id in ipairs(q.sold) do sold[id] = (sold[id] or 0) + 1 end
		local open = header(2)
		q.closeMerchant()
		emit({
			pelt = sold[5] or 0, fangs = sold[1] or 0,
			warned = printed("Linen Cloth.*Ruined Pelt.*: later steps of the guide need them"),
			before = before, open = open, after = header(2), none = header(3),
		})
	"#,
	]
	.concat());
	assert_eq!(
		out[0],
		json!({
			"pelt": 0, "fangs": 5, "warned": true,
			"before": "Used in guides:",
			"open": "Don't sell, used in guides:",
			"after": "Used in guides:",
			"none": false,
		})
	);
}

#[test]
fn merchant_repairs_after_selling_if_affordable_shift_and_settings_off_do_nothing() {
	let out = run(&[
		BAGS,
		r#"
		q.repair = { can = true, cost = 50 }
		q.money = 0
		q.openMerchant()
		stub.advance(2)
		emit({ repaired = #calls("RepairAllItems"), money = q.money })   -- 66 earned, 50 paid
		q.closeMerchant()

		q.repair = { can = true, cost = 5000 }
		q.openMerchant()
		emit({ repaired = #calls("RepairAllItems"), poor = printed("Not enough money") })
		q.closeMerchant()

		q.calls = {}
		q.addItem(0, 1, 1, 3)
		stub.keys.shift = true
		q.openMerchant()
		stub.advance(2)
		emit(#q.calls)
		q.closeMerchant()
		stub.keys.shift = false

		set("sellJunk", false)
		set("autoRepair", false)
		q.openMerchant()
		stub.advance(2)
		emit(#q.calls)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "repaired": 1, "money": 49 }));
	assert_eq!(out[1], json!({ "repaired": 1, "poor": true }));
	assert_eq!(out[2], 0, "Shift: nothing");
	assert_eq!(out[3], 0, "off: nothing");
}

#[test]
fn merchant_sales_still_queued_stop_when_junk_sales_are_turned_off_even_back_on_shift_is_held_you_log_out_or_another_merchant_opens_with_shift() {
	let visit = |between: &str| {
		run(&[
			BAGS,
			r#"
		q.bags[1].size = 12
		for i = 9, 12 do q.addItem(1, i, 1, 1) end
		q.money = 1000
		q.repair = { can = true, cost = 50 }
		q.openMerchant()                 -- the first tick sells 6 of the 10 queued slots
		"#,
			between,
			r#"
		stub.advance(2)
		emit({ sold = #q.sold, repaired = #calls("RepairAllItems") })
	"#,
		]
		.concat())[0]
			.clone()
	};
	let got = json!({
		"off": visit(r#"set("sellJunk", false)"#),
		"offOn": visit(r#"set("sellJunk", false); set("sellJunk", true)"#),
		"shift": visit("stub.keys.shift = true"),
		"logout": visit(r#"stub.fire("PLAYER_LOGOUT")"#),
		"nextVisit": visit("stub.keys.shift = true; q.openMerchant()"),
		"left": visit(""),
	});
	assert_eq!(
		got,
		json!({
			"off": { "sold": 6, "repaired": 1 },
			"offOn": { "sold": 6, "repaired": 1 },
			"shift": { "sold": 6, "repaired": 0 },
			"logout": { "sold": 6, "repaired": 0 },
			"nextVisit": { "sold": 6, "repaired": 0 },
			"left": { "sold": 10, "repaired": 1 },
		})
	);
}

// ---------------------------------------------------------------------------
// Buying for the step's buy goals
// ---------------------------------------------------------------------------

const GOODS: &str = r#"
	q.items[20] = { name = "Soothing Spices", quality = 1, price = 10 }
	q.items[21] = { name = "Bronze Tube", quality = 1, price = 100 }
	q.items[22] = { name = "Refreshing Spring Water", quality = 1, price = 1 }
	q.items[23] = { name = "Flagon of Mead", quality = 1, price = 5 }
	q.goods = {
		{ id = 22, price = 25, stackCount = 5, maxStack = 20 },
		{ id = 20, price = 40 },
		{ id = 23, price = 80, numAvailable = 1 },
	}
	local function bought()
		local out = {}
		for _, c in ipairs(q.calls) do if c[1] == "BuyMerchantItem" then out[#out + 1] = c[2] .. "x" .. c[3] end end
		return out
	end
"#;

#[test]
fn buying_buys_what_the_open_buy_goals_still_need_from_this_merchant_after_the_items_land_prints_the_total() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000
		q.addItem(0, 1, 20, 1)
		q.step({
			{ t = "buy", item = 20, count = 3, itemName = "Soothing Spices" },
			{ t = "buy", item = 21, count = 1, itemName = "Bronze Tube" },      -- not sold here
			{ t = "buy", item = 23, count = 1, status = "done" },
			{ t = "kill", target = "Kobold Vermin" },
		})
		q.openMerchant()
		emit(bought())
		stub.advance(1)
		emit(bought())
		emit(q.money)
		emit(printed("Bought 2 Soothing Spices for 80c"))
		q.closeMerchant()
		q.openMerchant()                  -- the bags hold three now
		stub.advance(1)
		emit(#bought())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!(["2x2"]), "two more spices, one purchase each");
	assert_eq!(out[1], json!(["2x2"]));
	assert_eq!(out[2], 920);
	assert_eq!(out[3], true);
	assert_eq!(out[4], 1, "nothing more once the goal is met");
}

#[test]
fn buying_spends_nothing_for_an_imported_or_community_guide_and_names_what_to_buy_instead() {
	for pack in ["imported", "yendi"] {
		let out = run(&[
			GOODS,
			format!(
				r#"
		set("buyGoals", true)
		q.money = 1000
		q.guidePack = "{pack}"
		q.step({{ {{ t = "buy", item = 20, count = 3, itemName = "Soothing Spices" }} }})
		q.openMerchant()
		stub.advance(1)
		emit(#bought())
		emit(q.money)
		emit(printed("Left 3 Soothing Spices %(.+%) for you to buy"))
	"#
			)
			.as_str(),
		]
		.concat());
		assert_eq!(out[0], 0, "{pack}: nothing bought");
		assert_eq!(out[1], 1000, "{pack}: no money spent");
		assert_eq!(out[2], true, "{pack}: says what to buy");
	}
}

#[test]
fn buying_a_purchase_still_on_its_way_counts_so_opening_the_merchant_again_before_it_lands_buys_nothing_more() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000
		q.landDelay = 0.5
		q.step({
			{ t = "buy", item = 20, count = 3, itemName = "Soothing Spices" },
			{ t = "buy", item = 20, count = 2, itemName = "Soothing Spices" },   -- the same item twice: the larger count
		})
		q.openMerchant()
		emit(#bought())
		q.closeMerchant()
		q.openMerchant()                  -- before the spices land
		emit(#bought())
		stub.advance(2)
		q.closeMerchant()
		q.openMerchant()
		stub.advance(2)
		emit(#bought())
		emit(C_Item.GetItemCount(20))
	"#,
	]
	.concat());
	assert_eq!(out[0], 1);
	assert_eq!(out[1], 1, "not bought twice");
	assert_eq!(out[2], 1);
	assert_eq!(out[3], 3);
}

#[test]
fn buying_a_goal_raised_while_a_purchase_is_on_its_way_buys_only_the_difference_however_often_the_merchant_opens() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000
		q.landDelay = 0.5
		q.step({ { t = "buy", item = 20, count = 3, itemName = "Soothing Spices" } })
		q.openMerchant()
		q.closeMerchant()
		q.step({ { t = "buy", item = 20, count = 5, itemName = "Soothing Spices" } })
		q.openMerchant()
		q.closeMerchant()
		q.openMerchant()
		q.closeMerchant()
		stub.advance(2)
		local n = 0
		for _, c in ipairs(q.calls) do if c[1] == "BuyMerchantItem" then n = n + c[3] end end
		emit(n)
		emit(C_Item.GetItemCount(20))
		local n5, other = 0, false
		for _, m in ipairs(stub.messages) do
			if m:find("Bought 5 Soothing Spices for 2s 0c") then n5 = n5 + 1 elseif m:find("Bought") then other = true end
		end
		emit({ n5, other })
	"#,
	]
	.concat());
	assert_eq!(out[0], 5);
	assert_eq!(out[1], 5);
	assert_eq!(out[2], json!([1, false]), "the five that landed, reported once");
}

#[test]
fn buying_a_purchase_the_server_refuses_is_never_reported_as_bought() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000
		q.landDelay = 0.5
		q.step({ { t = "buy", item = 20, count = 3, itemName = "Soothing Spices" } })
		q.openMerchant()
		q.closeMerchant()
		local buy = BuyMerchantItem       -- the server refuses the next purchase (sold out meanwhile)
		BuyMerchantItem = function(i, n) table.insert(q.calls, { "BuyMerchantItem", i, n }) end
		q.step({ { t = "buy", item = 20, count = 5, itemName = "Soothing Spices" } })
		q.openMerchant()
		BuyMerchantItem = buy
		emit(bought())                    -- the 3 on their way, then 2 more
		stub.advance(2)
		local out = {}
		for _, m in ipairs(stub.messages) do
			local b = m:match("(Bought.*)")
			if b then out[#out + 1] = b end
		end
		emit(out)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!(["2x3", "2x2"]));
	assert_eq!(out[1], json!(["Bought 3 Soothing Spices for 1s 20c."]));
}

#[test]
fn buying_a_purchase_that_lands_late_on_a_slow_server_is_still_reported_once() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000
		q.landDelay = 1.5
		q.step({ { t = "buy", item = 20, count = 3, itemName = "Soothing Spices" } })
		q.openMerchant()
		stub.advance(6)
		local out = {}
		for _, m in ipairs(stub.messages) do
			local b = m:match("(Bought.*)")
			if b then out[#out + 1] = b end
		end
		emit(out)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!(["Bought 3 Soothing Spices for 1s 20c."]));
}

#[test]
fn buying_goods_sold_in_stacks_are_bought_in_whole_stacks_within_the_stack_limit_stock_and_money_cap_the_rest() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000
		q.step({ { t = "buy", item = 22, count = 27, itemName = "Refreshing Spring Water" } })
		q.openMerchant()
		stub.advance(1)
		emit(bought())                    -- 30 in calls of at most 20
		q.closeMerchant()

		q.calls = {}
		q.step({ { t = "buy", item = 23, count = 3, itemName = "Flagon of Mead" } })
		q.openMerchant()
		stub.advance(1)
		emit(bought())                    -- one left in stock
		q.closeMerchant()

		q.calls = {}
		q.goods[1].numAvailable = 6       -- six bottles left, sold five at a time
		q.step({ { t = "buy", item = 22, count = 57, itemName = "Refreshing Spring Water" } })
		q.openMerchant()
		stub.advance(1)
		emit(bought())
		emit(q.refused)
		q.closeMerchant()

		q.calls = {}
		q.money = 90
		stub.messages = {}
		q.step({ { t = "buy", item = 20, count = 4, itemName = "Soothing Spices" } })
		q.openMerchant()
		stub.advance(1)
		emit(bought())
		emit(printed("Not enough money to buy 2 Soothing Spices %(80c%)"))
	"#,
	]
	.concat());
	assert_eq!(out[0], json!(["1x20", "1x10"]));
	assert_eq!(out[1], json!(["3x1"]));
	assert_eq!(out[2], json!(["1x5"]), "one whole purchase the stock covers");
	assert_eq!(out[3], 0, "nothing refused");
	assert_eq!(out[4], json!(["2x2"]), "what 90c covers");
	assert_eq!(out[5], true);
}

#[test]
fn buying_reads_the_merchant_through_c_merchantframe_getiteminfo_or_getmerchantiteminfo_whichever_the_client_has_alike() {
	// Forever has both; retail has only the table (RamosJoaquim, #153).
	let visit = |client: &str| {
		run(&[
			GOODS,
			"\n\t\t",
			client,
			r#"
		set("buyGoals", true)
		q.money = 1000
		q.goods[1].numAvailable = 6       -- stack size and stock
		q.goods[2].extendedCost = true    -- another currency: left alone
		q.step({
			{ t = "buy", item = 22, count = 12 },
			{ t = "buy", item = 20, count = 1 },
			{ t = "buy", item = 23, count = 1 },  -- no itemName: the merchant's name
		})
		q.openMerchant()
		stub.advance(1)
		emit(bought())
		emit(q.money)
		emit(printed("Bought 1 Flagon of Mead for 80c"))
	"#,
		]
		.concat())
	};
	let both = visit("");
	assert_eq!(json!(both), json!([["1x5", "3x1"], 895, true]));
	assert_eq!(visit("GetMerchantItemInfo = nil"), both, "retail: the table only");
	assert_eq!(visit("C_MerchantFrame = nil"), both, "without the table: GetMerchantItemInfo");
}

#[test]
fn buying_selling_greys_pays_for_it_first_goods_for_other_currencies_shift_and_the_setting_off_buy_nothing() {
	let out = run(&[
		BAGS,
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 0
		q.step({ { t = "buy", item = 20, count = 1, itemName = "Soothing Spices" } })
		q.openMerchant()                  -- from 0c: the greys sell for 99c first
		stub.advance(2)
		emit(bought())
		emit(printed("Bought 1 Soothing Spices for 40c"))
		q.closeMerchant()

		q.calls = {}
		q.money = 1000
		q.goods[2].extendedCost = true
		q.step({ { t = "buy", item = 20, count = 3, itemName = "Soothing Spices" } })
		q.openMerchant()
		stub.advance(1)
		emit(#bought())
		q.closeMerchant()
		q.goods[2].extendedCost = false

		stub.keys.shift = true
		q.openMerchant()
		stub.advance(1)
		emit(#bought())
		q.closeMerchant()
		stub.keys.shift = false

		set("buyGoals", false)
		q.openMerchant()
		stub.advance(1)
		emit(#bought())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!(["2x1"]), "the sale paid for it");
	assert_eq!(out[1], true);
	assert_eq!(out[2], 0, "paid in another currency: left alone");
	assert_eq!(out[3], 0, "Shift: nothing");
	assert_eq!(out[4], 0, "off: nothing");
}

#[test]
fn buying_optional_buy_goals_are_left_to_the_player_like_the_raptor_colours_buy_any_you_want_or_none() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 1000000                 -- 100g
		q.items[8588] = { name = "Whistle of the Emerald Raptor", quality = 1, price = 50000 }
		q.items[8591] = { name = "Whistle of the Turquoise Raptor", quality = 1, price = 50000 }
		q.items[8592] = { name = "Whistle of the Violet Raptor", quality = 1, price = 50000 }
		q.goods = { { id = 8588, price = 200000 }, { id = 8591, price = 200000 }, { id = 8592, price = 200000 } }
		q.step({
			{ t = "buy", item = 8588, npc = 7952, optional = true, itemName = "Whistle of the Emerald Raptor" },
			{ t = "buy", item = 8591, npc = 7952, optional = true, itemName = "Whistle of the Turquoise Raptor" },
			{ t = "buy", item = 8592, npc = 7952, optional = true, itemName = "Whistle of the Violet Raptor" },
		})
		q.openMerchant()
		stub.advance(1)
		emit(#bought())
		emit(printed("Raptor"))
	"#,
	]
	.concat());
	assert_eq!(out[0], 0, "no whistle bought");
	assert_eq!(out[1], false, "and nothing said about them");
}

#[test]
fn buying_a_goal_costing_over_50g_is_left_to_the_player_with_a_line_saying_so_a_big_stack_of_thread_under_it_is_bought() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 3000000                 -- 300g
		q.items[19030] = { name = "Stormpike Battle Charger", quality = 3, price = 0 }
		q.items[8343] = { name = "Heavy Silken Thread", quality = 1, price = 500 }
		q.goods = { { id = 19030, price = 2000000 }, { id = 8343, price = 2000, maxStack = 20 } }
		q.step({
			{ t = "buy", item = 19030, npc = 13217, itemName = "Stormpike Battle Charger" },
			{ t = "buy", item = 8343, count = 120, itemName = "Heavy Silken Thread" },   -- 24g
		})
		q.openMerchant()
		stub.advance(1)
		local n = 0
		for _, c in ipairs(q.calls) do if c[1] == "BuyMerchantItem" and c[2] == 1 then n = n + 1 end end
		emit(n)
		emit(q.money)
		emit(printed("Left 1 Stormpike Battle Charger %(200g 0s 0c%) for you to buy"))
		emit(C_Item.GetItemCount(8343))
	"#,
	]
	.concat());
	assert_eq!(out[0], 0, "the 200g mount is not bought");
	assert_eq!(out[1], 3000000 - 240000, "only the thread is paid for");
	assert_eq!(out[2], true);
	assert_eq!(out[3], 120);
}

#[test]
fn buying_the_50g_cap_weighs_the_whole_goal_not_this_visit_s_stock_5_x_20g_with_2_in_stock_is_left_to_the_player() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 3000000                 -- 300g
		q.items[30] = { name = "Gleaming Bauble", quality = 1, price = 0 }
		q.goods = { { id = 30, price = 200000, numAvailable = 2 } }
		q.step({ { t = "buy", item = 30, count = 5, itemName = "Gleaming Bauble" } })
		q.openMerchant()
		stub.advance(1)
		local n = 0
		for _, c in ipairs(q.calls) do if c[1] == "BuyMerchantItem" then n = n + 1 end end
		emit(n)
		emit(q.money)
		emit(printed("Left 5 Gleaming Bauble %(100g 0s 0c%) for you to buy"))
	"#,
	]
	.concat());
	assert_eq!(out[0], 0, "none bought, though the two in stock cost 40g");
	assert_eq!(out[1], 3000000);
	assert_eq!(out[2], true);
}

#[test]
fn buying_the_50g_cap_also_weighs_the_whole_visit_of_three_20g_goals_at_one_merchant_two_are_bought_the_third_left() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", true)
		q.money = 3000000                 -- 300g
		q.items[31] = { name = "Iron Lockbox", quality = 1, price = 0 }
		q.items[32] = { name = "Silver Lockbox", quality = 1, price = 0 }
		q.items[33] = { name = "Gold Lockbox", quality = 1, price = 0 }
		q.goods = { { id = 31, price = 200000 }, { id = 32, price = 200000 }, { id = 33, price = 200000 } }
		q.step({
			{ t = "buy", item = 31, itemName = "Iron Lockbox" },
			{ t = "buy", item = 32, itemName = "Silver Lockbox" },
			{ t = "buy", item = 33, itemName = "Gold Lockbox" },
		})
		q.openMerchant()
		stub.advance(1)
		local n = 0
		for _, c in ipairs(q.calls) do if c[1] == "BuyMerchantItem" then n = n + c[3] end end
		emit(n)
		emit(q.money)
		emit(printed("Left 1 Gold Lockbox %(20g 0s 0c%) for you to buy"))
	"#,
	]
	.concat());
	assert_eq!(out[0], 2, "two lockboxes bought");
	assert_eq!(out[1], 3000000 - 400000);
	assert_eq!(out[2], true);
}

#[test]
fn merchant_buy_list_shows_open_buy_goals_and_buys_on_demand_when_auto_buy_is_off() {
	let out = run(&[
		GOODS,
		r#"
		set("buyGoals", false)
		q.money = 1000
		q.addItem(0, 1, 20, 1)
		q.step({
			{ t = "buy", item = 20, count = 3, itemName = "Soothing Spices" },
			{ t = "buy", item = 21, count = 1, itemName = "Bronze Tube" },
			{ t = "buy", item = 23, count = 1, itemName = "Flagon of Mead" },
		})
		q.openMerchant()
		local before = Polestar.QoL.Buy.MerchantList()
		emit({ #before, before[1].id, before[1].need, before[1].cost, before[2].id, before[2].need, before[2].cost })
		emit(#bought())
		Polestar.QoL.Buy.BuyItem(20)
		local mid = Polestar.QoL.Buy.MerchantList()
		emit({ #mid, mid[1].id })
		Polestar.QoL.Buy.BuyAll()
		emit(#Polestar.QoL.Buy.MerchantList())
		stub.advance(1)
		emit(bought())
		emit(q.money)
		q.closeMerchant()
		emit(#Polestar.QoL.Buy.MerchantList())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!([2, 20, 2, 80, 23, 1, 80]), "lists open buy goals sold by this merchant");
	assert_eq!(out[1], 0, "auto-buy off spends nothing on open");
	assert_eq!(out[2], json!([1, 23]), "buying one item removes it from the remaining list");
	assert_eq!(out[3], 0, "BuyAll clears the remaining list");
	assert_eq!(out[4], json!(["2x2", "3x1"]), "exact merchant purchases issued");
	assert_eq!(out[5], 1000 - 160);
	assert_eq!(out[6], 0, "closing merchant clears list");
}

// ---------------------------------------------------------------------------
// Class trainer
// ---------------------------------------------------------------------------

const SPELLS: &str = r#"
	q.trainer = { tradeskill = false, services = {
		{ name = "Fireball", rank = "Rank 1", kind = "used", cost = 0 },
		{ name = "Fireball", rank = "Rank 2", kind = "available", cost = 100 },
		{ name = "Frost Armor", rank = "Rank 1", kind = "available", cost = 200 },
		{ name = "Arcane Missiles", rank = "Rank 1", kind = "unavailable", cost = 50 },
	} }
"#;

#[test]
fn trainer_never_spends_gold_even_with_saved_bulk_training_settings() {
	let out = run_with(
		&[
			SPELLS,
			r#"
		set("trainAll", true)
		set("trainAllButton", true)
		q.money = 1000
		q.openTrainer()
		stub.fire("TRAINER_UPDATE")
		stub.advance(3)
		q.closeTrainer()
		q.openTrainer()
		stub.advance(3)
		emit({ bought = #calls("BuyTrainerService"), money = q.money,
			button = PolestarTrainAllButton ~= nil })
	"#,
		]
		.concat(),
		"",
		Some("PolestarDB = { schema = 1, settings = { qol = { trainAll = true, trainAllButton = true } } }"),
	);
	assert_eq!(out[0], json!({ "bought": 0, "money": 1000, "button": false }));
}

// ---------------------------------------------------------------------------
// Quest rewards
// ---------------------------------------------------------------------------

#[test]
fn rewards_ranking_by_gear_upgrade_else_vendor_value_stack_included() {
	let out = run(r#"
		local R = QoL.Rewards
		emit({ R.Rank({ { index = 1, value = 100 }, { index = 2, value = 300 }, { index = 3, value = 300 }, { index = 4, value = 50 } }) })
		emit({ R.Rank({
			{ index = 1, value = 900, upgrade = false, delta = -2 },
			{ index = 2, value = 10, upgrade = true, delta = 4 },
			{ index = 3, value = 20, upgrade = true, delta = 12 },
			{ index = 4, value = 5000 },
		}) })
		emit({ R.Rank({ { index = 1, value = 10, upgrade = false, delta = -1 }, { index = 2, value = 20, upgrade = true, delta = 0 } }) })
	"#);
	assert_eq!(out[0], json!([[2, 3, 1, 4], "value"]));
	assert_eq!(out[1], json!([[3, 2, 4, 1], "upgrade"]));
	assert_eq!(out[2], json!([[2, 1], "value"]), "a zero-delta \"upgrade\" is no upgrade");
}

// Another addon's quest dialog (Polestar: UI's) ranks the quest giver's choices with the stock panel never shown.
#[test]
fn rewards_another_addon_s_quest_dialog_ranks_the_choices_with_no_stock_panel() {
	let out = run(r#"
		QuestInfoFrame:Hide()
		QuestInfoRewardsFrame:Hide()
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Potion", price = 50 }
		q.choices = { { id = 11 }, { id = 12, count = 5 } }
		stub.fire("QUEST_COMPLETE")
		stub.runTimers()
		local choices, complete = QoL.Rewards.ReadChoices(false)
		emit({ n = #choices, complete = complete, value = choices[2].value })
		emit({ QoL.Rewards.Rank(choices) })
		emit(QoL.Rewards.Mark() == nil)
		emit(printed("Best reward"))
		set("rewardHighlight", false)
		stub.messages = {}
		stub.fire("QUEST_COMPLETE")
		stub.runTimers()
		emit(printed("Best reward"))
	"#);
	assert_eq!(out[0], json!({ "n": 2, "complete": true, "value": 250 }));
	assert_eq!(out[1], json!([[2, 1], "value"]), "five potions sell for most");
	assert_eq!(out[2], true, "no stock panel, no marks");
	assert_eq!(out[3], true, "the best reward is said in chat");
	assert_eq!(out[4], false, "not with qol.rewardHighlight off");
}

// The marks on the reward panel, per choice: the upgrade badge ("qol-upgrade" or false) and its tint, the coin
// on the most valuable (true or false), whether the best's hairline is drawn, and whether the mark hangs off
// the item icon (never over the name).
const MARKS: &str = r#"
local T = Polestar.Theme
local function tint(t)
	local r, g, b = t:GetVertexColor()
	local sr, sg, sb = T.Color("success")
	local ar, ag, ab = T.Accent()
	if r == sr and g == sg and b == sb then return "success" end
	if r == ar and g == ag and b == ab then return "accent" end
	return "other"
end
local function marks()
	local out = {}
	for _, b in ipairs(QuestInfoRewardsFrame.RewardButtons) do
		if b:IsShown() then
			local seen = { badge = false, coin = false, best = false }
			for _, c in ipairs(b.children) do
				if c.Badge and c:IsShown() then
					if c.Badge:IsShown() then
						seen.badge = c.Badge:GetTexture():match("([%w-]+)$")
						seen.tint = tint(c.Badge)
					end
					seen.coin = c.Coin:IsShown()
					seen.best = c.Ring[1]:IsShown()
					seen.onIcon = select(2, c:GetPoint(1)) == b.Icon
				end
			end
			out[b:GetID()] = seen
		end
	end
	return out
end"#;

#[test]
fn rewards_a_green_arrow_on_every_upgrade_the_best_framed_on_the_icon_the_coin_always_on_the_most_valuable_no_pick_by_default() {
	let out = run(&[
		MARKS,
		r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Potion", price = 50 }
		q.items[13] = { name = "Boots", price = 90 }
		q.choices = { { id = 11 }, { id = 12, count = 5 }, { id = 13 } }
		q.questComplete()
		stub.runTimers()
		emit({ best = QoL.Rewards.best, reason = QoL.Rewards.reason, picks = #calls("GetQuestReward") })
		emit(marks())

		Polestar.Gear = {
			IsEnabled = function() return true end,
			CompareToEquipped = function() return { usable = true } end,
			IsUpgrade = function(link)
				if link:find("item:13") then return true, 8 end
				if link:find("item:11") then return true, 3 end
				return false, -1
			end,
		}
		q.questComplete()
		stub.runTimers()
		emit({ best = QoL.Rewards.best, reason = QoL.Rewards.reason })
		emit(marks())
		stub.fire("QUEST_FINISHED")
		emit(marks())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "best": 2, "reason": "value", "picks": 0 }), "five potions sell for most");
	assert_eq!(
		out[1],
		json!([
			{ "badge": false, "coin": false, "best": false },
			{ "badge": false, "coin": true, "best": true, "onIcon": true },
			{ "badge": false, "coin": false, "best": false },
		])
	);
	assert_eq!(out[2], json!({ "best": 3, "reason": "upgrade" }));
	assert_eq!(
		out[3],
		json!([
			{ "badge": "qol-upgrade", "tint": "success", "coin": false, "best": false, "onIcon": true },
			{ "badge": false, "coin": true, "best": false, "onIcon": true },
			{ "badge": "qol-upgrade", "tint": "success", "coin": false, "best": true, "onIcon": true },
		]),
		"both upgrades get the arrow; the bigger one is framed; the five potions still show the coin"
	);
	assert_eq!(out[4], json!([{ "badge": false, "coin": false, "best": false }, { "badge": false, "coin": false, "best": false }, { "badge": false, "coin": false, "best": false }]));
}

#[test]
fn rewards_a_disabled_gear_module_marks_no_upgrades_a_single_choice_gets_its_arrow_but_no_frame() {
	let out = run(&[
		MARKS,
		r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		local on = false
		Polestar.Gear = { IsEnabled = function() return on end, IsUpgrade = function(link) return link:find("item:11") ~= nil, 5 end }
		q.questComplete(); stub.runTimers()
		emit(marks())
		on = true
		q.choices = { { id = 11 } }
		q.questComplete(); stub.runTimers()
		emit(marks())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!([{ "badge": false, "coin": false, "best": false }, { "badge": false, "coin": true, "best": true, "onIcon": true }]));
	assert_eq!(out[1], json!([{ "badge": "qol-upgrade", "tint": "success", "coin": false, "best": false, "onIcon": true }]));
}

// The gamepad interface hooks CreateFrame and, for a parent inside the quest frame while it is open, rebuilds
// the quest frame's buttons in the caller's code: a mark made by CreateFrame under a reward button, from
// Polestar's code, blocks the next gamepad action there (the A that takes the reward). wow_stub.lua's
// CreateFrame lists those in stub.underGameFrames.
#[test]
fn rewards_a_mark_is_made_with_no_parent_then_set_on_its_reward_button_so_the_gamepad_interface_never_rebuilds_the_quest_frame_s_buttons_in_polestar_s_code() {
	let out = run(&[
		MARKS,
		r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Potion", price = 50 }
		q.choices = { { id = 11 }, { id = 12, count = 5 } }
		Polestar.Gear = { IsEnabled = function() return true end, CompareToEquipped = function() return { usable = true } end, IsUpgrade = function(link) return link:find("item:11") ~= nil, 4 end }
		q.questComplete()
		stub.runTimers()
		local on = 0
		for _, b in ipairs(QuestInfoRewardsFrame.RewardButtons) do
			for _, c in ipairs(b.children) do
				if c.Badge and c:IsShown() and c:GetParent() == b then on = on + 1 end
			end
		end
		emit({ marks = on, under = table.concat(stub.underGameFrames, "; ") })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "marks": 2, "under": "" }), "both choices are marked, on their own buttons, and no CreateFrame names a game frame as parent");
}

#[test]
fn rewards_auto_pick_takes_the_best_when_on_shift_quest_cost_and_a_disabled_gear_module_are_respected() {
	let out = run(r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		Polestar.Gear = { IsEnabled = function() return false end, IsUpgrade = function() return true, 50 end }
		set("rewardAutoPick", true)
		q.questComplete(); stub.runTimers()
		emit(calls("GetQuestReward"))
		q.calls = {}
		stub.keys.shift = true
		q.questComplete(); stub.runTimers()
		stub.keys.shift = false
		emit(#calls("GetQuestReward"))
		q.questMoney = 100
		q.questComplete(); stub.runTimers()
		emit(#calls("GetQuestReward"))
	"#);
	assert_eq!(out[0], json!([2]), "disabled Gear: vendor value decides");
	assert_eq!(out[1], 0);
	assert_eq!(out[2], 0);
}

#[test]
fn rewards_auto_pick_waits_for_automation_delay_and_shift_or_a_closed_window_stops_it() {
	let out = run(r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		Polestar.Automation = { Delay = function() return 0.3 end }
		set("rewardAutoPick", true)
		q.questComplete(); stub.runTimers()
		emit(#calls("GetQuestReward"))
		stub.advance(0.35)
		emit(calls("GetQuestReward"))
		q.calls = {}
		q.questComplete(); stub.runTimers()
		stub.keys.shift = true
		stub.advance(0.35)
		stub.keys.shift = false
		emit(#calls("GetQuestReward"))
		q.questComplete(); stub.runTimers()
		stub.fire("QUEST_FINISHED")
		stub.advance(0.35)
		emit(#calls("GetQuestReward"))
	"#);
	assert_eq!(out[0], 0, "the reward stays on screen through the wait");
	assert_eq!(out[1], json!([2]), "then the best is taken");
	assert_eq!(out[2], 0, "Shift held when the wait ends leaves it to the player");
	assert_eq!(out[3], 0, "a window closed during the wait takes nothing");
}

#[test]
fn rewards_auto_pick_leaves_the_choice_to_the_player_when_a_price_is_still_unknown_after_every_retry() {
	let out = run(r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring" }             -- its price never arrives
		q.choices = { { id = 11 }, { id = 12 } }
		set("rewardAutoPick", true)
		q.questComplete(); stub.advance(5)
		emit({ picks = #calls("GetQuestReward"), best = QoL.Rewards.best or false })
		q.items[12].price = 400                     -- known on the next turn-in
		q.questComplete(); stub.advance(5)
		emit(calls("GetQuestReward"))
	"#);
	assert_eq!(out[0], json!({ "picks": 0, "best": false }), "a retry deadline is no evidence the unpriced ring is worth less");
	assert_eq!(out[1], json!([2]), "with every price known, the most valuable is taken");
}

#[test]
fn rewards_an_unsettled_gear_verdict_keeps_the_coin_on_the_most_valuable_reward_and_picks_nothing() {
	let out = run(&[
		MARKS,
		r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Potion", price = 50 }
		q.choices = { { id = 11 }, { id = 12 } }
		-- Gear is on but has no comparison yet for either choice.
		Polestar.Gear = { IsEnabled = function() return true end, CompareToEquipped = function() return nil end, IsUpgrade = function() return false, nil end }
		q.questComplete(); stub.advance(5)          -- every retry spent
		emit(marks())
		emit(#calls("GetQuestReward"))
	"#,
	]
	.concat());
	assert_eq!(
		out[0],
		json!([
			{ "badge": false, "coin": true, "best": false, "onIcon": true },
			{ "badge": false, "coin": false, "best": false },
		]),
		"every link and price is known: the coin needs no gear verdict; the frame does"
	);
	assert_eq!(out[1], 0);
}

#[test]
fn rewards_auto_pick_never_takes_a_reward_while_a_link_is_missing_with_or_without_retry_timers() {
	let out = run(r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400, uncached = true }   -- no link, no price yet
		q.choices = { { id = 11 }, { id = 12 } }
		set("rewardAutoPick", true)
		q.questComplete(); stub.advance(5)
		emit(#calls("GetQuestReward"))
		q.calls = {}
		local timer = C_Timer
		C_Timer = nil                               -- no retries: evaluated once, in the event
		q.questComplete()
		C_Timer = timer
		emit(#calls("GetQuestReward"))
	"#);
	assert_eq!(out[0], 0);
	assert_eq!(out[1], 0, "incomplete data with no retry left is not a choice");
}

#[test]
fn rewards_a_deferred_auto_pick_does_not_take_a_reward_for_a_different_quest() {
	let out = run(r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		set("rewardAutoPick", true)
		q.questID = 7
		q.questComplete()
		q.questID = 8                               -- another quest's panel, with no QUEST_FINISHED between
		stub.runTimers()
		emit(#calls("GetQuestReward"))
	"#);
	assert_eq!(out[0], 0);
}

#[test]
fn rewards_turning_auto_pick_off_and_on_again_while_a_pick_is_pending_cancels_that_pick() {
	let out = run(r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		set("rewardAutoPick", true)
		q.questComplete()                           -- the pick waits for the panel's layout
		Polestar.Set("qol.rewardAutoPick", false)
		Polestar.Set("qol.rewardAutoPick", true)
		stub.runTimers()
		emit(#calls("GetQuestReward"))
	"#);
	assert_eq!(out[0], 0, "the consent given when the panel opened was withdrawn");
}

const WEAR: &str = r#"
	q.items[11] = { name = "Sturdy Boots", quality = 2 }
	q.items[12] = { name = "Light Gloves", quality = 2 }
	q.items[13] = { name = "Old Belt", quality = 1 }
	q.landRewards = true
	-- A quest offering the boots or the gloves, the belt with every turn-in;
	-- the panel empties after each turn-in, as the client's does.
	local function offer(choices, rewards)
		q.choices, q.rewards = choices or { { id = 11 }, { id = 12 } }, rewards or { { id = 13 } }
		q.questComplete(); stub.runTimers()
	end
	local function turnIn(i, choices, rewards)
		offer(choices, rewards)
		GetQuestReward(i)
		stub.advance(1)
	end
	Polestar.Gear = {
		IsEnabled = function() return true end,
		IsUpgrade = function(link)
			if link:find("item:11|", 1, true) then return true, 6, 12.5 end
			if link:find("item:13|", 1, true) then return true, 2, nil end
			return false, -1
		end,
		CompareToEquipped = function(link) return { slot = link:find("item:11|", 1, true) and 8 or 6 } end,
		Client = { InventoryLink = function(slot) return q.worn[slot] and ("|Hitem:" .. q.worn[slot] .. "|h") end },
		GetItemInfo = function() end,
		GainText = function(pct) return "+" .. math.floor(pct + 0.5) .. "%" end,
	}
	local function worn()
		local out = {}
		for _, c in ipairs(q.calls) do
			if c[1] == "EquipItemByName" then out[#out + 1] = c[2]:match("item:(%d+)") .. "@" .. tostring(c[3]) end
		end
		return out
	end
"#;

#[test]
fn rewards_what_a_turn_in_gives_is_worn_once_it_reaches_the_bags_when_it_is_an_upgrade() {
	let out = run(&[
		WEAR,
		r#"
		set("rewardEquip", true)
		offer()
		GetQuestReward(1)                 -- the player's pick; the belt comes with every turn-in
		local early = #worn()
		stub.advance(1)
		emit({ early = early, worn = worn(), boots = printed("Wearing |Hitem:11|h%[Sturdy Boots%]|h %(%+13%%%)"), belt = printed("Wearing |Hitem:13|h%[Old Belt%]|h%.") })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "early": 0, "worn": ["11@8", "13@6"], "boots": true, "belt": true }));
}

#[test]
fn rewards_wearing_waits_for_combat_to_end_off_by_default_shift_at_the_turn_in_a_pick_that_is_no_upgrade_and_a_disabled_gear_module_wear_nothing() {
	let out = run(&[
		WEAR,
		r#"
		turnIn(1)
		emit(#worn())                       -- off by default

		set("rewardEquip", true)
		q.combat(true)
		turnIn(1)
		local inCombat = #worn()
		q.combat(false)
		stub.advance(1)
		emit({ inCombat = inCombat, after = worn() })

		q.calls = {}
		stub.keys.shift = true
		turnIn(1)
		stub.keys.shift = false
		emit(#worn())

		turnIn(2, nil, {})
		emit(#worn())                       -- the gloves are no upgrade

		Polestar.Gear.IsEnabled = function() return false end
		turnIn(1)
		emit(#worn())
	"#,
	]
	.concat());
	assert_eq!(out[0], 0, "off by default");
	assert_eq!(out[1], json!({ "inCombat": 0, "after": ["11@8", "13@6"] }));
	assert_eq!(out[2], 0, "Shift");
	assert_eq!(out[3], 0, "no upgrade");
	assert_eq!(out[4], 0, "Gear disabled");
}

#[test]
fn rewards_a_turn_in_made_before_anything_else_sees_the_panel_wears_that_quest_s_item_not_the_last_quest_s() {
	let out = run_with(
		&[
			WEAR,
			r#"
		set("rewardEquip", true)
		turnIn(2, nil, {})                  -- the gloves: nothing worn, but this panel offered the boots too
		q.calls = {}
		q.early = true                      -- turns in on QUEST_COMPLETE, ahead of Polestar, as automation does
		offer({ { id = 13 } }, {})          -- the only reward: the belt
		stub.advance(1)
		emit(worn())
	"#,
		]
		.concat(),
		r#"
			local f = CreateFrame("Frame")
			f:RegisterEvent("QUEST_COMPLETE")
			f:SetScript("OnEvent", function() if stub.qol.early then GetQuestReward(1) end end)
		"#,
		None,
	);
	assert_eq!(out[0], json!(["13@6"]));
}

#[test]
fn rewards_only_a_new_copy_counts_an_older_one_in_the_bags_or_a_turn_in_that_never_delivers_wears_nothing() {
	let out = run(&[
		WEAR,
		r#"
		set("rewardEquip", true)
		q.addItem(0, 9, 11, 1)              -- boots from before
		q.landRewards = false               -- the turn-in never delivers
		offer()
		GetQuestReward(1)
		stub.fire("BAG_UPDATE_DELAYED")     -- something else moves in the bags
		stub.advance(12)
		q.addItem(0, 10, 11, 1)             -- boots from elsewhere, long after the turn-in
		stub.fire("BAG_UPDATE_DELAYED")
		emit(worn())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({}));
}

// Gear answering from what is worn now (q.worn) and fixed scores, as the real one does: a ring replaces the
// weaker finger, and a one-hand or off-hand piece against a worn two-hander is weighed together with the best
// partner in the bags (q.bagPartner).
const GEAR: &str = r#"
	local score, inv = {}, {} -- item ID -> score, inventory type
	local function linkOf(id) return id and ("|Hitem:" .. id .. "|h[" .. ((q.items[id] or {}).name or "?") .. "]|h") end
	local function idOf(link) return tonumber(link:match("item:(%d+)")) end
	local function at(slot) return score[q.worn[slot]] or 0 end
	Polestar.Gear = {
		IsEnabled = function() return true end,
		Client = { InventoryLink = function(slot) return linkOf(q.worn[slot]) end },
		GetItemInfo = function(link) local id = idOf(link); return inv[id] and { id = id, inv = inv[id] } end,
		GainText = function(pct) return "+" .. math.floor(pct + 0.5) .. "%" end,
		CompareToEquipped = function(link)
			local id = idOf(link)
			local s, t, r = score[id], inv[id]
			if t == 11 then
				local slot = at(12) < at(11) and 12 or 11
				r = { slot = slot, old = at(slot), new = s }
			elseif (t == 13 or t == 14) and inv[q.worn[16]] == 17 then
				r = { slot = t == 14 and 17 or 16, old = at(16), new = s + (q.bagPartner or 0) }
			else
				local slot = ({ [8] = 8, [13] = 16, [14] = 17 })[t]
				r = { slot = slot, old = at(slot), new = s }
			end
			r.score, r.delta = s, r.new - r.old
			r.pct = r.old > 0 and r.delta / r.old * 100 or nil
			return r
		end,
	}
	Polestar.Gear.IsUpgrade = function(link)
		local r = Polestar.Gear.CompareToEquipped(link)
		return r.delta > 0, r.delta, r.pct
	end
"#;

#[test]
fn rewards_with_a_two_hander_worn_a_one_hand_reward_is_worn_only_when_it_beats_the_two_hander_by_itself_and_an_off_hand_piece_never() {
	let out = run(&[
		WEAR,
		GEAR,
		r#"
		set("rewardEquip", true)
		q.items[30], q.items[31], q.items[32] = { name = "Greatsword" }, { name = "Short Sword" }, { name = "Buckler" }
		score[30], inv[30] = 10, 17
		score[31], inv[31] = 7, 13
		score[32], inv[32] = 6, 14
		q.worn[16] = 30
		q.bagPartner = 5                    -- 7 + 5 and 6 + 5 beat the 10 only with a bag piece
		turnIn(1, { { id = 31 } }, { { id = 32 } })
		emit({ worn = worn(), main = q.worn[16] })

		score[32] = 12                      -- a buckler that beats the two-hander by itself
		turnIn(1, { { id = 32 } }, {})
		emit({ worn = worn(), main = q.worn[16] })

		score[31] = 11                      -- beats the two-hander by itself
		turnIn(1, { { id = 31 } }, {})
		emit({ worn = worn(), main = q.worn[16], said = printed("Wearing |Hitem:31|h%[Short Sword%]|h %(%+10%%%)") })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "worn": {}, "main": 30 }), "the two-hander stays on");
	assert_eq!(out[1], json!({ "worn": {}, "main": 30 }), "an off-hand piece would leave the main hand empty: it stays in the bags");
	assert_eq!(out[2], json!({ "worn": ["31@16"], "main": 31, "said": true }));
}

#[test]
fn rewards_with_a_two_hander_worn_a_reward_for_any_other_slot_goes_in_its_own_slot() {
	let out = run(&[
		WEAR,
		GEAR,
		r#"
		set("rewardEquip", true)
		score[30], inv[30] = 10, 17
		score[11], inv[11] = 4, 8           -- the boots, for the feet
		q.worn[16] = 30
		turnIn(1, { { id = 11 } }, {})
		emit(worn())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!(["11@8"]));
}

#[test]
fn rewards_two_rings_from_one_turn_in_go_on_one_at_a_time_the_second_on_the_other_finger_only_when_it_beats_the_ring_there() {
	let fingers = |worn11: i32| {
		run(&[
			WEAR,
			GEAR,
			r#"
		set("rewardEquip", true)
		for id, s in pairs({ [20] = __WORN11__, [21] = 10, [22] = 8, [23] = 3 }) do score[id], inv[id] = s, 11 end
		q.worn[11], q.worn[12] = 20, 23
		turnIn(1, { { id = 21 } }, { { id = 22 } })   -- the pick (10) and a ring every turn-in gives (8)
		emit({ worn = worn(), fingers = { q.worn[11], q.worn[12] } })
	"#,
		]
		.concat()
		.replace("__WORN11__", &worn11.to_string()))
		.remove(0)
	};
	assert_eq!(fingers(5), json!({ "worn": ["21@12", "22@11"], "fingers": [22, 21] }), "the second ring beats the 5 on the other finger");
	assert_eq!(fingers(9), json!({ "worn": ["21@12"], "fingers": [20, 21] }), "the second ring loses to the 9 and leaves the first alone");
}

#[test]
fn rewards_another_slot_changing_while_a_ring_is_still_going_on_does_not_send_the_next_ring_to_the_same_finger() {
	let out = run(&[
		WEAR,
		GEAR,
		r#"
		set("rewardEquip", true)
		for id, s in pairs({ [20] = 5, [21] = 10, [22] = 8, [23] = 3 }) do score[id], inv[id] = s, 11 end
		q.worn[11], q.worn[12] = 20, 23
		offer({ { id = 21 } }, { { id = 22 } })
		GetQuestReward(1)
		stub.advance(0.1)                   -- both rings land; the first is on its way to a finger
		stub.fire("PLAYER_EQUIPMENT_CHANGED", 1, true)
		stub.advance(1)
		emit({ worn = worn(), fingers = { q.worn[11], q.worn[12] } })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "worn": ["21@12", "22@11"], "fingers": [22, 21] }));
}

#[test]
fn rewards_a_reward_that_never_goes_on_its_bind_confirmation_cancelled_holds_up_the_next_one_only_for_a_while() {
	let out = run(&[
		WEAR,
		GEAR,
		r#"
		set("rewardEquip", true)
		for id, s in pairs({ [20] = 5, [21] = 10, [22] = 8, [23] = 3 }) do score[id], inv[id] = s, 11 end
		q.worn[11], q.worn[12] = 20, 23
		q.refuse[21] = true
		turnIn(1, { { id = 21 } }, { { id = 22 } })
		stub.advance(12)
		emit({ worn = worn(), fingers = { q.worn[11], q.worn[12] },
			refused = printed("Wearing |Hitem:21|"), second = printed("Wearing |Hitem:22|") })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "worn": ["21@12", "22@12"], "fingers": [20, 22], "refused": false, "second": true }), "only what goes on is announced");
}

// The real Gear module (Arms Warrior, level 30, no Dual Wield) scoring ItemDB entries in the generated format,
// reading what q.worn and q.bags hold.
#[test]
fn rewards_with_the_real_gear_module_a_two_hander_stays_on_against_a_one_hander_that_wins_only_with_a_bag_shield_rings_end_as_the_best_two() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_qol.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Core/Compat.lua", "Theme/Theme.xml", "Gear/ItemDB.lua", "Gear/FLB.lua", "Gear/Gear.lua", "QoL/QoL.xml"])],
		before: r#"
			local q = stub.qol
			q.level = 30
			function UnitClass(unit) return "Warrior", "WARRIOR", 1 end
			function UnitRace(unit) return "Troll", "Troll", 8 end
			function UnitFactionGroup(unit) return "Horde" end
			local function linkOf(id) return id and ("|Hitem:" .. id .. "|h[" .. ((q.items[id] or {}).name or "?") .. "]|h") end
			function GetInventoryItemLink(unit, slot) if unit == "player" then return linkOf(q.worn[slot]) end end
			function C_Container.GetContainerItemLink(bag, slot) local s = q.bags[bag].slots[slot]; return s and linkOf(s.itemID) end
		"#
		.into(),
		login: true,
		script: [
			PRELUDE,
			r#"
			Polestar.ItemDB.Register({ schema = 1, build = "test" }, {
				[9032] = "17 22 17 2 2 8 str10 dmin40 dmax60 speed3000",          -- two-hander: 126.9
				[9033] = "13 22 17 2 2 7 agi3 dmin12 dmax22 speed1800",           -- weak one-hander: 67.6
				[9034] = "14 30 25 3 4 6 sta20 armor3000",                        -- strong shield: 70
				[9035] = "13 30 25 3 2 7 str20 dmin30 dmax50 speed2000",          -- strong one-hander: 160
				[9010] = "11 20 15 2 4 0 sta5", [9011] = "11 20 15 2 4 0 sta2",
				[9012] = "11 20 15 2 4 0 sta4", [9013] = "11 25 20 3 4 0 sta6",
			})
			local flbScores = { [9032] = 126.9, [9033] = 67.6, [9034] = 70, [9035] = 160, [9010] = 2.5, [9011] = 1, [9012] = 2, [9013] = 3 }
			local function idOf(item)
				if type(item) == "number" then return item end
				return tonumber(tostring(item):match("item:(%d+)"))
			end
			ForeverLevelingBiS_API = {
				version = 2,
				OnChanged = function() end,
				ScoreItem = function(item) return flbScores[idOf(item)] end,
				GetGain = function(item)
					local id = idOf(item)
					local s = flbScores[id]
					if not s then return nil end
					if id >= 9010 and id <= 9013 then
						local a, b = flbScores[q.worn[11]] or 0, flbScores[q.worn[12]] or 0
						return s - math.min(a, b)
					end
					return s - (flbScores[q.worn[16]] or 0)
				end,
			}
			for _, id in ipairs({ 9032, 9033, 9034, 9035, 9010, 9011, 9012, 9013 }) do q.items[id] = { name = "Item " .. id } end
			q.landRewards = true
			set("rewardEquip", true)
			local function turnIn(choices, rewards)
				q.choices, q.rewards = choices, rewards
				q.questComplete(); stub.runTimers()
				GetQuestReward(1)
				stub.advance(1)
			end
			local function worn()
				local out = {}
				for _, c in ipairs(q.calls) do
					if c[1] == "EquipItemByName" then out[#out + 1] = c[2]:match("item:(%d+)") .. "@" .. tostring(c[3]) end
				end
				return out
			end

			q.worn[16] = 9032
			q.addItem(0, 16, 9034, 1)             -- the shield waits in the bags
			turnIn({ { id = 9033 } }, {})
			emit({ worn = worn(), main = q.worn[16], off = q.worn[17] or false })

			q.calls = {}
			turnIn({ { id = 9035 } }, {})
			emit({ worn = worn(), main = q.worn[16], said = printed("Wearing |Hitem:9035|h%[Item 9035%]|h %(%+26%%%)") })

			q.calls = {}
			q.worn[11], q.worn[12] = 9013, 9011   -- 3 and 1
			turnIn({ { id = 9012 } }, { { id = 9010 } })   -- 2 takes the 1's finger, then 2.5 takes the 2's
			emit({ worn = worn(), fingers = { q.worn[11], q.worn[12] } })
		"#,
		]
		.concat(),
		..Default::default()
	});
	assert_eq!(out[0], json!({ "worn": {}, "main": 9032, "off": false }), "the one-hander beats the two-hander only with the bag shield: nothing goes on");
	assert_eq!(out[1], json!({ "worn": ["9035@16"], "main": 9035, "said": true }), "a one-hander that beats the two-hander by itself goes on");
	assert_eq!(out[2], json!({ "worn": ["9012@12", "9010@12"], "fingers": [9013, 9010] }), "the rings end as the best two");
}

#[test]
fn rewards_turning_wearing_off_while_a_reward_waits_for_combat_to_end_wears_nothing() {
	let out = run(&[
		WEAR,
		r#"
		set("rewardEquip", true)
		q.combat(true)
		turnIn(1)
		set("rewardEquip", false)
		q.combat(false)
		stub.advance(1)
		emit(worn())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({}));
}

#[test]
fn rewards_waits_for_uncached_item_data_before_ranking_an_upgrade_is_marked_from_its_item_id_meanwhile_the_frame_once_it_settles() {
	let out = run(&[
		MARKS,
		r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400, uncached = true }
		q.choices = { { id = 11 }, { id = 12 } }
		Polestar.Gear = { IsEnabled = function() return true end, CompareToEquipped = function() return { usable = true } end, IsUpgrade = function(link) return link:find("item:12") ~= nil, 4 end }
		q.questComplete()
		stub.runTimers()
		emit(QoL.Rewards.best or "pending")
		emit(marks())
		q.items[12].uncached = nil
		stub.advance(0.35)
		emit(QoL.Rewards.best)
		emit(marks())
	"#,
	]
	.concat());
	assert_eq!(out[0], "pending");
	assert_eq!(
		out[1],
		json!([{ "badge": false, "coin": false, "best": false }, { "badge": "qol-upgrade", "tint": "success", "coin": false, "best": false, "onIcon": true }]),
		"no coin until every price is known"
	);
	assert_eq!(out[2], 2);
	assert_eq!(out[3][1], json!({ "badge": "qol-upgrade", "tint": "success", "coin": true, "best": true, "onIcon": true }), "the ring is both the upgrade and the best seller");
}

#[test]
fn rewards_marking_off_clears_an_open_panel_both_settings_off_do_nothing() {
	let out = run(&[
		MARKS,
		r#"
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		q.questComplete(); stub.runTimers()
		emit(marks())
		set("rewardHighlight", false)
		emit(marks())
		local n0 = #stub.messages
		q.questComplete(); stub.runTimers()
		emit(QoL.Rewards.best or "none")
		emit(marks())
		emit(#stub.messages - n0)
	"#,
	]
	.concat());
	let (before, cleared, best, after, msgs) = (&out[0], &out[1], &out[2], &out[3], &out[4]);
	assert_eq!(before[1], json!({ "badge": false, "coin": true, "best": true, "onIcon": true }));
	assert_eq!(*cleared, json!([{ "badge": false, "coin": false, "best": false }, { "badge": false, "coin": false, "best": false }]));
	assert_eq!(*best, "none");
	assert_eq!(after, cleared);
	assert_eq!(*msgs, 0);
}

// #2035: with an upgrade arrow on the panel, a line at the right of its Rewards heading says what the arrows were
// scored for, in the panel's own text colour (the choose line's: the quest material's), clear of the heading's text;
// hovering says where the weights came from and what a click does; a click opens Stat weights. No upgrade among the
// choices, the marks off, or a panel without the heading (the map's quest details): no line.
#[test]
fn rewards_a_line_beside_the_heading_says_what_the_upgrade_arrows_were_scored_for_and_opens_stat_weights() {
	let out = run(r#"
		local opened = 0
		Polestar.Gear = { IsEnabled = function() return true end, CompareToEquipped = function() return { usable = true } end,
			IsUpgrade = function(link) return link:find("item:11") ~= nil, 4 end,
			ScoredFor = function(short) return short and "Scored for Arcane" or "Scored for Arcane, from your talents" end,
			ShowWeightsSetting = function() opened = opened + 1 end }
		local F = QuestInfoRewardsFrame
		q.items[11] = { name = "Cloak", price = 120 }
		q.items[12] = { name = "Ring", price = 400 }
		q.choices = { { id = 11 }, { id = 12 } }
		q.questComplete(); stub.runTimers()
		local line = QoL.Rewards.ScoredLine()
		local r, g, b = line.Text:GetTextColor()
		-- The line ends at the heading's right edge, the heading spans the panel: its width is what the heading's
		-- text leaves, with a gap.
		local point, rel, relPoint, x = line:GetPoint(1)
		emit({ shown = line:IsShown(), text = line.Text:GetText(), color = { r, g, b }, point = point, onHeading = rel == F.Header,
			relPoint = relPoint, x = x, clear = line:GetWidth() + F.Header:GetStringWidth() + 12 <= F.Header:GetWidth() + 0.5,
			whole = line.Text:GetWidth() >= line.Text:GetUnboundedStringWidth() - 0.5 })
		stub.RunScript(line, "OnEnter")
		emit(GameTooltip.lines)
		line:Click()
		emit(opened)
		q.choices = { { id = 12 }, { id = 13 } }
		q.items[13] = { name = "Belt", price = 50 }
		q.questComplete(); stub.runTimers()
		emit(line:IsShown())
		q.choices = { { id = 11 }, { id = 12 } }
		q.questComplete(); stub.runTimers()
		set("rewardHighlight", false)
		emit(line:IsShown())
		set("rewardHighlight", true)
		F.Header:Hide()
		q.questComplete(); stub.runTimers()
		emit(line:IsShown())
		-- The map's quest details (MapQuestInfoRewardsFrame): their Header is an anchor-only frame, not a heading.
		local heading = F.Header
		F.Header = CreateFrame("Frame", nil, F)
		local ok = pcall(QoL.Rewards.Mark)
		emit({ ok = ok, shown = line:IsShown() })
		F.Header = heading
		-- A panel with neither field (a stand-in, another addon's; the stub answers a function there): no line, no
		-- error. With the heading but no choose line: the line, in the look's text colour.
		F.Header = nil
		ok = pcall(QoL.Rewards.Mark)
		emit({ ok = ok, shown = line:IsShown() })
		F.Header = heading
		F.Header:Show()
		local choose = F.ItemChooseText
		F.ItemChooseText = nil
		ok = pcall(QoL.Rewards.Mark)
		emit({ ok = ok, shown = line:IsShown() })
		F.ItemChooseText = choose
	"#);
	let first = &out[0];
	assert_eq!(first["shown"], true, "{first}");
	assert_eq!(first["text"], "Scored for Arcane");
	assert_eq!(first["color"], json!([0.18, 0.1, 0.03]), "the panel's own text colour");
	assert_eq!((first["point"].clone(), first["onHeading"].clone(), first["relPoint"].clone(), first["x"].clone()), (json!("RIGHT"), json!(true), json!("RIGHT"), json!(0)));
	assert_eq!(first["clear"], true, "clear of the heading's text: {first}");
	assert_eq!(first["whole"], true, "the text fits whole in the room left: {first}");
	assert_eq!(out[1], json!(["Scored for Arcane, from your talents", "Click: open Gear advice settings"]));
	assert_eq!(out[2], 1, "a click opens Stat weights");
	assert_eq!(out[3], false, "no upgrade arrow: no line");
	assert_eq!(out[4], false, "the marks off: no line");
	assert_eq!(out[5], false, "no heading: no line");
	assert_eq!(out[6], json!({ "ok": true, "shown": false }), "the map's anchor-only Header: no line, no error");
	assert_eq!(out[7], json!({ "ok": true, "shown": false }), "no Header at all: no line, no error");
	assert_eq!(out[8], json!({ "ok": true, "shown": true }), "no choose line: the line, in the look's colour");
}

// ---------------------------------------------------------------------------
// Flight masters
// ---------------------------------------------------------------------------

#[test]
fn flight_gossip_opens_the_flight_map_taxi_icon_or_known_flight_master_shift_and_quests_suppress() {
	let out = run(r#"
		QoL.SetData({ spiritHealers = {}, flightMasters = { 352 } })
		local TAXI = { gossipOptionID = 77, name = "Show me where I can fly.", icon = 132057, orderIndex = 0 }
		local TALK = { gossipOptionID = 78, name = "Tell me about the gryphons.", icon = 132053, orderIndex = 1 }
		q.openGossip(1, { options = { TALK, TAXI } })
		emit(calls("SelectOption"))
		q.calls = {}
		q.openGossip(352, { options = { { gossipOptionID = 80, name = "?", icon = 0, orderIndex = 0 } } })
		emit(calls("SelectOption"))
		q.calls = {}
		stub.keys.shift = true
		q.openGossip(1, { options = { TAXI } })
		stub.keys.shift = false
		emit(#q.calls)
		q.openGossip(1, { options = { TAXI }, available = 1 })
		emit(#q.calls)
		q.openGossip(1, { options = { TAXI }, active = { { questID = 4, isComplete = true } } })
		emit(#q.calls)
		set("flightAutoOpen", false)
		set("skipGossip", false)
		q.openGossip(1, { options = { TAXI } })
		emit(#q.calls)
	"#);
	assert_eq!(out[0], json!([77]));
	assert_eq!(out[1], json!([80]));
	assert_eq!(out[2], 0);
	assert_eq!(out[3], 0);
	assert_eq!(out[4], 0);
	assert_eq!(out[5], 0);
}

// #3428: since 0.4.2 (#3088) a quest on offer that no guide takes held nothing back, so at Devrak (The Crossroads)
// the flight map opened over his own Ride to Orgrimmar. The flight map waits again while the flight master offers
// any quest; the bind keeps #3088's rule (issue_3088_an_off_route_quest_on_offer_does_not_hold_the_bind_back).
#[test]
fn issue_3428_a_flight_master_s_own_quest_on_offer_keeps_the_flight_map_closed() {
	let out = run(r#"
		local TAXI = { gossipOptionID = 77, name = "Show me where I can fly.", icon = 132057, orderIndex = 0 }
		q.openGossip(3615, { options = { TAXI }, availableQuests = { { questID = 99000 } } })
		local offered = #calls("SelectOption")
		q.calls = {}
		q.openGossip(3615, { options = { TAXI } })
		emit({ offered = offered, none = calls("SelectOption") })
	"#);
	assert_eq!(out[0], json!({ "offered": 0, "none": [77] }));
}

#[test]
fn flight_marks_the_route_s_next_flight_destination_else_the_fly_goal_never_takes_the_flight() {
	let out = run(r#"
		q.nav.route = {
			{ kind = "walk", to = { name = "Stormwind" } },
			{ kind = "fly", to = { name = "Sentinel Hill, Westfall" } },
		}
		q.nav.ci = 1
		q.openTaxi({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" })
		local function marked()
			for i = 1, 3 do
				local tb = _G["TaxiButton" .. i]
				for _, c in ipairs(tb.children) do if c:IsShown() and c.Label and c:GetParent() == tb then return i end end
			end
		end
		emit({ QoL.Flight.node, QoL.Flight.destination, marked() })
		stub.fire("TAXIMAP_CLOSED")
		q.nav.route = nil
		q.step({ { t = "fly", location = "Lakeshire" } })
		q.openTaxi({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" })
		emit({ QoL.Flight.node, marked() })
		emit(#calls("TakeTaxiNode"))
		stub.fire("TAXIMAP_CLOSED")
		set("flightHighlight", false)
		q.openTaxi({ "Stormwind, Elwynn", "Lakeshire, Redridge" })
		emit(QoL.Flight.node or "none")
	"#);
	assert_eq!(out[0], json!([3, "Sentinel Hill, Westfall", 3]));
	assert_eq!(out[1], json!([2, 2]));
	assert_eq!(out[2], 0);
	assert_eq!(out[3], "none");
}

#[test]
fn flight_the_step_key_takes_the_marked_flight_on_the_live_step_when_the_player_can_pay() {
	let out = run(r#"
		local s = PolestarStepButton
		local function press() q.calls = {}; q.click(s, true); q.click(s, false); return calls("TakeTaxiNode")[1] or 0 end
		q.step({ { t = "fly", location = "Lakeshire" } })
		q.money = 500
		q.taxiCosts[2] = 300
		q.openTaxi({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" })
		emit(s:GetAttribute("type") or "nil")
		emit(press())
		-- too dear: nothing taken, the price said
		q.taxiCosts[2] = 900
		emit({ press(), printed("Lakeshire") })
		-- looking at another step: the key does that step's thing, no flight
		q.taxiCosts[2] = 300
		q.engine.live = 1
		q.step({ { t = "fly", location = "Lakeshire" } }, 2)
		Polestar.Fire("FLIGHT_MARK_CHANGED", 2); stub.runTimers()
		emit(press())
		-- the map closed: the step key is back to the step
		q.engine.live = nil
		stub.fire("TAXIMAP_CLOSED"); stub.runTimers()
		emit(press())
	"#);
	assert_eq!(out[0], "nil", "no secure action: the press flies");
	assert_eq!(out[1], 2);
	assert_eq!(out[2], json!([0, true]));
	assert_eq!(out[3], 0);
	assert_eq!(out[4], 0);
}

#[test]
fn flight_auto_take_flies_as_the_map_opens_only_when_on_without_shift_on_the_live_step_to_a_reachable_node_it_can_pay_for() {
	let out = run(r#"
		local NODES = { "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" }
		local TAXI = { gossipOptionID = 77, name = "Show me where I can fly.", icon = 132057, orderIndex = 0 }
		local function open() q.calls = {}; q.openTaxi(NODES); local t = calls("TakeTaxiNode")[1] or 0; stub.fire("TAXIMAP_CLOSED"); return t end
		q.step({ { t = "fly", location = "Lakeshire" } })
		q.money = 500
		q.taxiCosts[2] = 300
		-- off by default: the map only opens
		emit(open())
		set("flightAutoTake", true)
		emit(open())
		-- Shift held as the map opens
		stub.keys.shift = true
		emit(open())
		stub.keys.shift = false
		-- Shift held at the flight master's gossip, let go before the map opens
		stub.keys.shift = true
		q.openGossip(1, { options = { TAXI } })
		stub.keys.shift = false
		emit(open())
		-- the next visit without Shift flies again
		emit(open())
		-- the same with Open the flight map off: the player picks the taxi option
		set("flightAutoOpen", false)
		stub.keys.shift = true
		q.openGossip(1, { options = { TAXI } })
		stub.keys.shift = false
		emit(open())
		set("flightAutoOpen", true)
		-- Shift at another NPC's gossip is not the flight master's
		stub.keys.shift = true
		q.openGossip(5, { options = { { gossipOptionID = 78, name = "Tell me more.", icon = 132053, orderIndex = 0 } } })
		stub.keys.shift = false
		emit(open())
		-- the window shows another step than the live one
		q.engine.live = 1
		q.step({ { t = "fly", location = "Lakeshire" } }, 2)
		emit(open())
		q.engine.live = nil
		-- the node is not reachable from here
		q.taxiTypes[2] = "DISTANT"
		emit(open())
		q.taxiTypes[2] = nil
		-- no destination the map knows
		q.step({ { t = "fly", location = "Booty Bay" } })
		emit(open())
		q.step({ { t = "fly", location = "Lakeshire" } })
		-- too dear: nothing taken, the price said
		q.taxiCosts[2] = 900
		emit({ open(), printed("Lakeshire") })
		-- a replan while the map stays open never flies, even once it can pay
		q.calls = {}
		q.openTaxi(NODES)
		q.taxiCosts[2] = 300
		Polestar.Fire("ROUTE_CHANGED"); stub.runTimers()
		emit(#calls("TakeTaxiNode"))
		stub.fire("TAXIMAP_CLOSED")
		-- no mark, no flight
		set("flightHighlight", false)
		emit(open())
	"#);
	assert_eq!(out[0], 0, "off by default");
	assert_eq!(out[1], 2, "on: the marked node, taken as the map opens");
	assert_eq!(out[2], 0, "Shift held at the map");
	assert_eq!(out[3], 0, "Shift held at the flight master's gossip");
	assert_eq!(out[4], 2, "Shift is forgotten once the map closes");
	assert_eq!(out[5], 0, "Shift at the gossip with Open the flight map off");
	assert_eq!(out[6], 2, "Shift at a gossip without a taxi option");
	assert_eq!(out[7], 0, "not on the live step");
	assert_eq!(out[8], 0, "unreachable node");
	assert_eq!(out[9], 0, "unknown destination");
	assert_eq!(out[10], json!([0, true]), "cannot pay: the price is printed");
	assert_eq!(out[11], 0, "a replan while the map is open");
	assert_eq!(out[12], 0, "no mark");
}

#[test]
fn flight_the_mark_names_the_destination_node_and_bobs_unless_motion_is_reduced() {
	let out = run(r#"
		q.step({ { t = "fly", location = "Sentinel Hill" } })
		q.openTaxi({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" })
		local function theMark()
			for _, c in ipairs(TaxiButton3.children) do if c.Label and c.Bob then return c end end
		end
		local m = theMark()
		emit({ m.Label:GetText(), m.Bob.plays or 0, m.Wave.plays or 0, m.Ripple:IsShown() })
		stub.fire("TAXIMAP_CLOSED")
		Polestar.Set("ui.reduceMotion", true)
		q.openTaxi({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" })
		emit({ m.Bob.plays or 0, m.Wave.plays or 0, m.Ripple:IsShown() })
	"#);
	assert_eq!(out[0][0], "Sentinel Hill");
	assert!(out[0][1].as_f64().unwrap() > 0.0 && out[0][2].as_f64().unwrap() > 0.0 && truthy(&out[0][3]), "the arrow bobs and the ring ripples");
	assert_eq!(out[1], json!([out[0][1].clone(), out[0][2].clone(), false]), "reduced motion plays neither loop and hides the ripple");
}

// ---------------------------------------------------------------------------
// Binding at the guide's inn
// ---------------------------------------------------------------------------

// An innkeeper's gossip: the bind option (the binder icon, no text read) and the vendor's. visit(npc) returns
// the option picked (0: none); confirm() fires the bind confirmation Blizzard shows its popup for, and counts
// what answered it (binder: the interaction type confirmed, 0: none).
const INN: &str = r#"
local BIND = { gossipOptionID = 90, name = "Make this inn your home.", icon = 132052, orderIndex = 0 }
local SHOP = { gossipOptionID = 91, name = "Let me browse your goods.", icon = 132060, orderIndex = 1 }
local function visit(npc, opts)
	q.calls = {}
	q.openGossip(npc, opts or { options = { SHOP, BIND } })
	return calls("SelectOption")[1] or 0
end
local function confirm()
	q.calls = {}
	q.showPopup("CONFIRM_BINDER"); stub.fire("CONFIRM_BINDER", "Goldshire"); stub.runTimers()
	return { binder = calls("ConfirmationInteraction")[1] or 0, cleared = calls("ClearInteraction")[1] or 0, closed = #calls("StaticPopup_Hide") }
end
"#;

#[test]
fn bind_at_the_step_s_innkeeper_picks_the_bind_option_and_confirms_the_bind_off_by_default() {
	let out = run(&[
		INN,
		r#"
		q.step({ { t = "sethome", location = "Goldshire", npc = 295 } })
		emit({ picked = visit(295), answer = confirm(), watching = QoL.Watching("CONFIRM_BINDER") })
		set("autoBind", true)
		local picked, answer = visit(295), confirm()
		stub.fire("HEARTHSTONE_BOUND")
		emit({ picked = picked, answer = answer, said = printed("Bound your Hearthstone to Goldshire"), watching = QoL.Watching("CONFIRM_BINDER") })
		-- The icon as overrideIconID; the gossip already closed at the confirmation.
		emit(visit(295, { options = { { gossipOptionID = 92, name = "?", icon = 0, overrideIconID = 132052, orderIndex = 0 } } }))
		q.npc = nil
		emit(confirm())
		-- sethome nearest: any of its candidates.
		q.step({ { t = "sethome", candidates = { { npc = 6790 }, { npc = 295 } } } })
		emit(visit(6790))
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "picked": 0, "answer": { "binder": 0, "cleared": 0, "closed": 0 }, "watching": false }), "off: nothing");
	assert_eq!(out[1], json!({ "picked": 90, "answer": { "binder": 20, "cleared": 20, "closed": 1 }, "said": true, "watching": true }));
	assert_eq!(out[2], 92);
	assert_eq!(out[3], json!({ "binder": 20, "cleared": 20, "closed": 1 }));
	assert_eq!(out[4], 90);
}

// ---------------------------------------------------------------------------
// Replacing an enchant on your own gear
// ---------------------------------------------------------------------------

// Enchanting an item that already has an enchant: the game's question (the event, then Blizzard's popup of the same
// name). replace(event) counts what answered it and whether the popup closed.
const REPLACE: &str = r#"
local function replace(event)
	q.calls = {}
	q.showPopup(event); stub.fire(event, "Minor Stamina", "Lesser Agility"); stub.runTimers()
	local open = q.shownPopups[event] ~= nil
	q.shownPopups[event] = nil
	return { scroll = #calls("ReplaceEnchant"), tradeskill = #calls("ReplaceTradeskillEnchant"), closed = #calls("StaticPopup_Hide"), open = open }
end
"#;

#[test]
fn replace_enchant_answers_the_game_s_question_on_your_own_gear_off_by_default_never_in_a_trade_or_with_shift() {
	let out = run(&[
		REPLACE,
		r#"
		emit({ answer = replace("REPLACE_ENCHANT"), watching = QoL.Watching("REPLACE_ENCHANT") })
		set("autoReplaceEnchant", true)
		emit({ answer = replace("REPLACE_ENCHANT"), said = printed("Replaced Minor Stamina with Lesser Agility."), watching = QoL.Watching("REPLACE_ENCHANT") })
		emit(replace("REPLACE_TRADESKILL_ENCHANT"))
		-- In a trade window the item is someone else's.
		emit(replace("TRADE_REPLACE_ENCHANT"))
		stub.keys.shift = true
		emit(replace("REPLACE_ENCHANT"))
		stub.keys.shift = false
		-- Names the client keeps secret: the answer still, a line without them.
		local secret = issecretvalue
		issecretvalue = function(v) return v == "Minor Stamina" end
		emit({ answer = replace("REPLACE_ENCHANT"), said = printed("Replaced the enchant.") })
		issecretvalue = secret
		set("autoReplaceEnchant", false)
		emit({ answer = replace("REPLACE_ENCHANT"), watching = QoL.Watching("REPLACE_ENCHANT") })
	"#,
	]
	.concat());
	let none = json!({ "scroll": 0, "tradeskill": 0, "closed": 0, "open": true });
	assert_eq!(out[0], json!({ "answer": none.clone(), "watching": false }), "off by default: the game asks");
	assert_eq!(out[1], json!({ "answer": { "scroll": 1, "tradeskill": 0, "closed": 1, "open": false }, "said": true, "watching": true }));
	assert_eq!(out[2], json!({ "scroll": 0, "tradeskill": 1, "closed": 1, "open": false }), "from the profession window");
	assert_eq!(out[3], none, "a trade window is left to the player");
	assert_eq!(out[4], none, "Shift held: the game asks");
	assert_eq!(out[5], json!({ "answer": { "scroll": 1, "tradeskill": 0, "closed": 1, "open": false }, "said": true }), "secret names");
	assert_eq!(out[6], json!({ "answer": none, "watching": false }), "turned off again");
}

// #1965: Menethil Harbor's step binds at Innkeeper Helbrek, then buys a Flagon of Dwarven Honeymead from him. The
// step's gossip opened his goods for the buy, and the bind the arrow asked for was gone. The bind comes first: with
// automatic binding off, his gossip stays open for the player; once bound, the buy opens the goods.
#[test]
fn issue_1965_an_open_bind_at_the_innkeeper_keeps_his_goods_shut_until_it_is_done() {
	let out = run(&[
		INN,
		r#"
		q.step({ { t = "sethome", location = "Deepwater Tavern", npc = 1464 }, { t = "buy", item = 2594, count = 1, itemName = "Flagon of Dwarven Honeymead", npc = 1464 } })
		emit(visit(1464))
		q.step({ { t = "sethome", location = "Deepwater Tavern", npc = 1464, status = "done" }, { t = "buy", item = 2594, count = 1, itemName = "Flagon of Dwarven Honeymead", npc = 1464 } })
		emit(visit(1464))
	"#,
	]
	.concat());
	assert_eq!(out[0], 0, "bind still open: nothing picked");
	assert_eq!(out[1], 91, "bound: the buy opens his goods");
}

// Answered inside CONFIRM_BINDER, Forever's client dropped the first bind at an innkeeper: the popup closed, the
// Hearthstone stayed, and only a second visit bound. A frame later, as a click on Accept, it binds the first time.
#[test]
fn bind_the_confirmation_is_answered_a_frame_after_it_shows_and_bound_your_hearthstone_waits_for_the_game() {
	let out = run(&[
		INN,
		r#"
		set("autoBind", true)
		q.step({ { t = "sethome", location = "Goldshire", npc = 295 } })
		local function state() return { binder = calls("ConfirmationInteraction")[1] or 0, closed = #calls("StaticPopup_Hide"), said = printed("Bound your Hearthstone") } end
		visit(295)
		q.calls = {}
		q.showPopup("CONFIRM_BINDER"); stub.fire("CONFIRM_BINDER", "Goldshire")
		emit(state())
		stub.frameTimers()
		emit(state())
		stub.runTimers()
		emit(state())
		stub.fire("HEARTHSTONE_BOUND")
		emit(printed("Bound your Hearthstone to Goldshire"))
		-- A bind the game never reported: a later one by hand is not Polestar's.
		stub.messages = {}
		visit(295); confirm()
		stub.advance(10)
		stub.fire("HEARTHSTONE_BOUND")
		emit(printed("Bound your Hearthstone"))
		-- Cancelled before the next frame: no answer.
		visit(295)
		q.calls = {}
		q.showPopup("CONFIRM_BINDER"); stub.fire("CONFIRM_BINDER", "Goldshire")
		q.binderGone = true
		stub.runTimers()
		q.binderGone = nil
		emit(calls("ConfirmationInteraction")[1] or 0)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "binder": 0, "closed": 0, "said": false }), "nothing inside the event");
	assert_eq!(out[1]["binder"], 20, "answered on the next frame");
	assert_eq!(out[2], json!({ "binder": 20, "closed": 1, "said": false }), "the popup closed, nothing said before the game binds");
	assert_eq!(out[3], true);
	assert_eq!(out[4], false);
	assert_eq!(out[5], 0, "cancelled before the answer");
}

#[test]
fn bind_nothing_at_another_innkeeper_with_shift_with_quests_waiting_without_an_open_sethome_goal_or_when_bound_there() {
	let out = run(&[
		INN,
		r#"
		set("autoBind", true)
		local r = {}
		local function both(npc, opts) local picked = visit(npc, opts); return { picked = picked, binder = confirm().binder } end
		q.step({ { t = "sethome", location = "Goldshire", npc = 295 } })
		r.other = both(6790)
		stub.keys.shift = true; r.shift = both(295); stub.keys.shift = false
		-- Shift held only as the popup shows.
		visit(295); stub.keys.shift = true; r.shiftAtConfirm = confirm().binder; stub.keys.shift = false
		-- Quests to pick up or hand in go first; the player picking the bind
		-- option themselves at the step's innkeeper is still confirmed.
		r.quests = both(295, { options = { SHOP, BIND }, available = 1 })
		r.turnin = visit(295, { options = { SHOP, BIND }, active = { { questID = 4, isComplete = true } } })
		q.step({ { t = "sethome", location = "Goldshire", npc = 295, status = "done" } })
		r.done = both(295)
		q.step({ { t = "talk", npc = 295 } })
		r.noGoal = both(295)
		q.nav.boundInn = 295
		q.step({ { t = "sethome", candidates = { { npc = 295 } } } })
		r.bound = both(295)
		emit(r)
	"#,
	]
	.concat());
	let none = json!({ "picked": 0, "binder": 0 });
	assert_eq!(
		out[0],
		json!({
			"other": none, "shift": none, "shiftAtConfirm": 0, "quests": { "picked": 0, "binder": 20 }, "turnin": 0,
			"done": none, "noGoal": none, "bound": none,
		})
	);
}

// #3088: Gadgetzan's innkeeper offers Overseas Delivery (95144), a quest no guide of the route takes, to every
// level. Counted as quest business, it kept the bind from ever happening there. Only a quest the guide takes (to
// accept, or to hand in at one talk) goes first; one the client names no id for still does.
#[test]
fn issue_3088_an_off_route_quest_on_offer_does_not_hold_the_bind_back() {
	let out = run(&[
		INN,
		r#"
		set("autoBind", true)
		q.step({ { t = "sethome", location = "Gadgetzan", npc = 7733 } })
		local function both(opts) local picked = visit(7733, opts); return { picked = picked, binder = confirm().binder } end
		local r = {}
		r.offRoute = both({ options = { SHOP, BIND }, availableQuests = { { questID = 95144 } } })
		q.engine.wants = { ["accept:95144"] = true }
		r.taken = visit(7733, { options = { SHOP, BIND }, availableQuests = { { questID = 95144 } } })
		q.engine.wants = { ["direct:95144"] = true }
		r.direct = visit(7733, { options = { SHOP, BIND }, availableQuests = { { questID = 95144 } } })
		q.engine.wants = nil
		r.noId = visit(7733, { options = { SHOP, BIND }, availableQuests = { { questID = 0 } } })
		emit(r)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "offRoute": { "picked": 90, "binder": 20 }, "taken": 0, "direct": 0, "noId": 0 }));
}

// ---------------------------------------------------------------------------
// Death helper
// ---------------------------------------------------------------------------

#[test]
fn death_decision_weighs_the_run_against_resurrection_sickness() {
	let out = run(r#"
		local D = QoL.Death
		emit({ D.Sickness(5), D.Sickness(10), D.Sickness(14), D.Sickness(20), D.Sickness(60) })
		emit({ D.Decide(700, 20, 7, 8) })            -- level 8: no sickness, healer is close
		emit({ D.Decide(700, 20, 7, 30) })           -- level 30: 100 s run beats 600 s sickness
		emit({ (D.Decide(nil, 20, 7, 30)) })         -- corpse elsewhere: healer
		emit({ D.Decide(70, 40, 7, 8, "corpse") })   -- healer wins by under 5 s: keep the corpse
	"#);
	assert_eq!(out[0], json!([0, 0, 600, 600, 600]));
	assert_eq!(head(&out[1], 1), json!(["healer"]));
	assert_eq!(head(&out[2], 2), json!(["corpse", 100]));
	assert_eq!(out[3][0], "healer");
	assert_eq!(out[4][0], "corpse");
}

#[test]
fn death_resurrection_sickness_is_forever_s_ten_minutes_from_level_11_or_what_the_game_last_gave_at_that_level_390() {
	let out = run(r#"
		local D = QoL.Death
		-- level 12, corpse 1050 yd (150 s), healer 20 yd: the Classic rule's
		-- 2 minutes sent you to the Spirit Healer; Forever gives ten
		emit({ D.Sickness(11), D.Sickness(12) })
		emit({ D.Decide(1050, 20, 7, 12) })
		-- back from the Spirit Healer at 12 with the debuff on: its length is kept
		q.level = 12
		q.auras[15007] = { spellId = 15007, duration = 120, expirationTime = 1000 }
		stub.fire("PLAYER_UNGHOST")
		local seen = PolestarCharDB.qol.resSickness
		emit({ seen.level, seen.seconds })
		emit({ D.Sickness(12, seen), D.Sickness(13, seen) })
		emit({ (D.Decide(1050, 20, 7, 12, nil, seen)) })
		-- a ghost at 12: the advice uses the length the game gave
		q.auras[15007] = nil
		QoL.SetData({ spiritHealers = { { 0, 20, 0, 9000, 50, 49 } }, flightMasters = {} })
		q.player = { c = 0, wx = 0, wy = 0 }
		local _, cx, cy = q.mapPoint(0, -1050)
		q.corpse = { cx, cy }
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		local a = QoL.GetDeathAdvice()
		emit({ a.choice, a.sickness })
	"#);
	assert_eq!(out[0], json!([600, 600]));
	assert_eq!(head(&out[1], 1), json!(["corpse"]));
	assert_eq!(out[2], json!([12, 120]));
	assert_eq!(out[3], json!([120, 600]));
	assert_eq!(out[4], json!(["healer"]));
	assert_eq!(out[5], json!(["healer", 120]));
}

#[test]
fn death_as_a_ghost_the_arrow_is_held_on_the_faster_choice_resurrection_lets_go() {
	let out = run(r#"
		-- healer 20 yd north of the player; corpse 400 yd east
		QoL.SetData({ spiritHealers = { { 0, 20, 0, 9000, 50, 49 }, { 1, 0, 0, 9001, 50, 50 } }, flightMasters = {} })
		q.player = { c = 0, wx = 0, wy = 0 }
		local _, cx, cy = q.mapPoint(0, -400)
		q.corpse = { cx, cy }
		q.level = 30
		q.nav.target = { map = 9000, x = 10, y = 10, label = "The guide's step" }
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		local t = q.nav.target
		emit({ label = t.label, x = t.x, y = t.y, held = q.nav.held == t, choice = QoL.GetDeathAdvice().choice, pins = #q.pins["qol.death"] })
		-- level 8: no sickness, the healer wins
		q.level = 8
		stub.advance(1.1)
		t = q.nav.target
		emit({ label = t.label, x = t.x, y = t.y, held = q.nav.held == t, note = QoL.GetDeathAdvice().note })
		local sets = #q.nav.sets
		stub.advance(3)
		emit(#q.nav.sets == sets)
		q.ghost = false
		stub.fire("PLAYER_UNGHOST")
		emit({ unholds = q.nav.unholds, target = q.nav.target and q.nav.target.label, pins = q.pins["qol.death"] == nil, advice = QoL.GetDeathAdvice() == nil })
		sets = #q.nav.sets
		stub.advance(3)
		emit(#q.nav.sets == sets)
	"#);
	assert_eq!(out[0]["label"], "Your corpse");
	assert!((out[0]["x"].as_f64().unwrap() - 70.0).abs() < 1e-9 && (out[0]["y"].as_f64().unwrap() - 50.0).abs() < 1e-9);
	assert_eq!(out[0]["held"], true);
	assert_eq!(out[0]["choice"], "corpse");
	assert_eq!(out[0]["pins"], 2);
	assert_eq!(out[1]["label"], "Spirit Healer");
	assert!((out[1]["x"].as_f64().unwrap() - 50.0).abs() < 1e-9 && (out[1]["y"].as_f64().unwrap() - 49.0).abs() < 1e-9);
	assert_eq!(out[1]["held"], true);
	assert!(is_match(text(&out[1]["note"]), r"no resurrection sickness"));
	assert_eq!(out[2], true, "held: no target set again while the choice stands");
	assert_eq!(out[3], json!({ "unholds": 1, "target": "The guide's step", "pins": true, "advice": true }), "alive: the guide's target again");
	assert_eq!(out[4], true, "no more targets after resurrection");
}

// #3610 (Yendi, Dun Morogh at level 9): released by the Spirit Healer near Kharanos, the arrow led 1.2 km to the one in
// Coldridge Valley while the map's Spirit Healer mark stood beside the ghost. The advice had already moved on to the
// nearer Spirit Healer (its mark did), but the arrow held the first one it was given for as long as the Spirit Healer
// stayed the choice. The arrow is on the Spirit Healer the advice names, whichever that is now.
#[test]
fn death_the_arrow_follows_the_advice_to_a_nearer_spirit_healer_3610() {
	let out = run(r#"
		-- Two Spirit Healers on one line: A 250 yd west, B 300 yd east of the place the character died.
		local am, ax, ay = q.mapPoint(0, -250)
		local bm, bx, by = q.mapPoint(0, 300)
		QoL.SetData({ spiritHealers = { { 0, 0, -250, am, ax, ay }, { 0, 0, 300, bm, bx, by } }, flightMasters = {} })
		q.level = 9
		q.nav.target = { map = 9000, x = 10, y = 10, label = "The guide's step" }
		-- The first look: where the character died, its corpse not answered yet: the nearest Spirit Healer is A.
		q.player = { c = 0, wx = 0, wy = 0 }
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		local t = q.nav.target
		emit({ label = t.label, x = t.x, choice = QoL.GetDeathAdvice().choice, healer = QoL.GetDeathAdvice().healerWY })
		-- The ghost beside B, the corpse where it died (290 yd away): B, no sickness at 9.
		q.player = { c = 0, wx = 0, wy = 290 }
		local _, cx, cy = q.mapPoint(0, 0)
		q.corpse = { cx, cy }
		stub.advance(1.1)
		t = q.nav.target
		emit({ label = t.label, x = t.x, y = t.y, held = q.nav.held == t, choice = QoL.GetDeathAdvice().choice, healer = QoL.GetDeathAdvice().healerWY })
		-- Still B a second later: the arrow is not set again.
		local sets = #q.nav.sets
		stub.advance(1.1)
		emit(#q.nav.sets == sets)
		emit({ bx = bx, ax = ax })
	"#);
	assert_eq!(out[0]["label"], "Spirit Healer");
	assert_eq!(out[0]["healer"], -250.0, "first look: A, the nearest one then");
	assert_eq!(out[1]["choice"], "healer");
	assert_eq!(out[1]["healer"], 300.0, "the advice names B");
	assert_eq!(out[1]["label"], "Spirit Healer");
	assert!((out[1]["x"].as_f64().unwrap() - out[3]["bx"].as_f64().unwrap()).abs() < 1e-9, "the arrow on B, not A: {} (A at {})", out[1], out[3]["ax"]);
	assert_eq!(out[1]["held"], true);
	assert_eq!(out[2], true, "held on B: no target set again while B stands");
}

#[test]
fn death_a_ghost_in_the_next_zone_is_led_to_the_corpse_on_its_own_zone_map_not_off_the_edge_of_theirs_270() {
	let out = run(r#"
		-- the corpse in 9000 (50, 80); the ghost 900 yd south in zone 9002, where
		-- the client answers for the corpse off the map's top edge (50, -20)
		QoL.SetData({ spiritHealers = {}, flightMasters = {} })
		q.corpse = { 50, 80 }
		q.player = { c = 0, wx = -1500, wy = 0 }
		q.level = 30
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		local t = q.nav.target
		emit({ label = t.label, map = t.map, x = t.x, y = t.y, yards = QoL.GetDeathAdvice().corpseYards })
		-- walking north into 9000 keeps the same spot
		q.player = { c = 0, wx = -800, wy = 0 }
		stub.advance(1.1)
		t = q.nav.target
		emit({ map = t.map, x = t.x, y = t.y })
	"#);
	assert_eq!(out[0]["label"], "Your corpse");
	assert_eq!(out[0]["map"], 9000);
	assert!((out[0]["x"].as_f64().unwrap() - 50.0).abs() < 1e-9 && (out[0]["y"].as_f64().unwrap() - 80.0).abs() < 1e-9, "corpse at {}, {}", out[0]["x"], out[0]["y"]);
	assert!((out[0]["yards"].as_f64().unwrap() - 900.0).abs() < 1e-9);
	assert_eq!(out[1]["map"], 9000);
	assert!((out[1]["x"].as_f64().unwrap() - 50.0).abs() < 1e-9 && (out[1]["y"].as_f64().unwrap() - 80.0).abs() < 1e-9);
}

#[test]
fn death_in_metres_the_advice_gives_the_distances_in_metres() {
	let out = run(r#"
		Polestar.Set("nav.distanceUnit", "metres")
		QoL.SetData({ spiritHealers = { { 0, 20, 0, 9000, 50, 49 } }, flightMasters = {} })
		q.player = { c = 0, wx = 0, wy = 0 }
		local _, cx, cy = q.mapPoint(0, -400)
		q.corpse = { cx, cy }
		q.level = 8
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		emit(QoL.GetDeathAdvice().note)
	"#);
	assert_eq!(out[0], "Resurrect at the Spirit Healer (18 m): no resurrection sickness at your level.");
}

#[test]
fn death_helper_off_does_nothing() {
	let out = run(r#"
		set("deathHelper", false)
		QoL.SetData({ spiritHealers = { { 0, 20, 0, 9000, 50, 49 } }, flightMasters = {} })
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		stub.advance(3)
		emit(#q.nav.sets)
		emit(q.pins["qol.death"] == nil)
	"#);
	assert_eq!(out[0], 0);
	assert_eq!(out[1], true);
}

#[test]
fn death_released_outside_the_dungeon_you_died_in_the_arrow_runs_to_its_entrance_not_the_spirit_healer() {
	let out = run(r#"
		QoL.SetData({ spiritHealers = { { 0, 20, 0, 9000, 50, 49 } }, flightMasters = {} })
		q.player = { c = 0, wx = 0, wy = 0 }
		q.level = 30
		Polestar.Codex = { IsLoaded = function() return true end, Each = function(_, fn) fn("rfc"); fn("deadmines") end,
			Instance = function(key)
				if key == "rfc" then return { key = key, name = "Ragefire Chasm", map = 389, entrance = { map = 9000, x = 90, y = 90 } } end
				return { key = key, name = "The Deadmines", map = 36, entrance = { map = 9000, x = 50, y = 30 } }
			end }
		-- dies in the Deadmines (instance map 36), released at the graveyard outside
		IsInInstance = function() return true, "party" end
		GetInstanceInfo = function() return "The Deadmines", "party", 1, "Normal", 5, 0, false, 36 end
		stub.fire("PLAYER_DEAD")
		IsInInstance = function() return false, "none" end
		q.corpse = nil
		q.ghost = true
		stub.fire("PLAYER_ALIVE")
		local t, a = q.nav.target, QoL.GetDeathAdvice()
		emit({ label = t.label, map = t.map, x = t.x, y = t.y, choice = a.choice, yards = a.corpseYards, note = a.note })
		-- alive again: forgotten
		q.ghost = false
		stub.fire("PLAYER_UNGHOST")
		emit(QoL.State().diedIn == nil)
	"#);
	assert_eq!(out[0]["label"], "The Deadmines (your corpse is inside)");
	assert_eq!(json!([out[0]["map"].clone(), out[0]["x"].clone(), out[0]["y"].clone()]), json!([9000, 50, 30]));
	assert_eq!(out[0]["choice"], "corpse", "400 yd of running beats ten minutes of sickness");
	assert!((out[0]["yards"].as_f64().unwrap() - 400.0).abs() < 1e-6);
	assert!(is_match(text(&out[0]["note"]), r"^Run back to The Deadmines, your corpse is inside"));
	assert_eq!(out[1], true);
}

// A corpse inside a dungeon or raid is never weighed against the Spirit Healer. One of Forever's own dungeons whose
// entrance the Codex lacks (Alcaz Prison), or a Codex that never loads (Lookup off): the corpse is in there all the
// same, and the advice says so, with nothing holding the arrow. A known entrance 5,000 yd away (a long run against
// ten minutes of sickness) is still the run back in.
#[test]
fn death_in_a_dungeon_is_the_run_back_in_never_the_spirit_healer_entrance_known_or_not() {
	let out = run(r#"
		QoL.SetData({ spiritHealers = { { 0, 20, 0, 9000, 50, 49 } }, flightMasters = {} })
		q.player = { c = 0, wx = 0, wy = 0 }
		q.level = 40
		local function die(name, map)
			-- The guide's goal the arrow showed before: under the hold while a ghost, back once alive.
			q.nav.target = { map = 9000, x = 10, y = 10, label = "The guide's step" }
			IsInInstance = function() return true, "party" end
			GetInstanceInfo = function() return name, "party", 1, "Normal", 5, 0, false, map end
			stub.fire("PLAYER_DEAD")
			IsInInstance = function() return false, "none" end
			q.corpse = nil
			q.ghost = true
			stub.fire("PLAYER_ALIVE")
			local a = QoL.GetDeathAdvice()
			local out = { choice = a and a.choice, note = a and a.note, held = q.nav.held ~= nil, label = q.nav.held and q.nav.held.label or false,
				arrow = q.nav.target ~= nil, pins = q.pins["qol.death"] and #q.pins["qol.death"] or 0 }
			q.ghost = false
			stub.fire("PLAYER_UNGHOST")
			out.after = q.nav.target and q.nav.target.label or false
			return out
		end
		-- The Codex has the instance, not its entrance.
		Polestar.Codex = { IsLoaded = function() return true end, Each = function(_, fn) fn("alcaz-prison") end,
			Instance = function(key) return { key = key, name = "Alcaz Prison", map = 2994 } end }
		emit(die("Alcaz Prison", 2994))
		-- The Deadmines' entrance known, 5,000 yd away.
		Polestar.Codex = { IsLoaded = function() return true end, Each = function(_, fn) fn("deadmines") end,
			Instance = function(key) return { key = key, name = "The Deadmines", map = 36, entrance = { map = 9000, x = 50, y = 500 } } end }
		emit(die("The Deadmines", 36))
		-- Lookup off and the Codex not loaded: a raid's entrance is out of reach.
		Polestar.Set("lookup.enabled", false)
		Polestar.Codex = { IsLoaded = function() return false end, Load = function() return true end, Each = function(_, fn) fn("zg") end,
			Instance = function(key) return { key = key, name = "Zul'Gurub", map = 309, entrance = { map = 9000, x = 50, y = 30 } } end }
		emit(die("Zul'Gurub", 309))
	"#);
	for (i, name) in [(0, "Alcaz Prison"), (2, "Zul'Gurub")] {
		assert_eq!(out[i]["choice"], "inside", "{out:?}");
		assert_eq!(out[i]["note"], format!("Your corpse is inside {name}: run back in through its entrance."), "{out:?}");
		assert_eq!(out[i]["held"], true, "the arrow held on nothing: {out:?}");
		assert_eq!(out[i]["arrow"], false, "no arrow, not the guide's step leading the ghost away: {out:?}");
		assert_eq!(out[i]["pins"], 0, "{out:?}");
		assert_eq!(out[i]["after"], "The guide's step", "alive again, the guide's target: {out:?}");
	}
	assert_eq!(out[1]["choice"], "corpse", "{out:?}");
	assert_eq!(out[1]["label"], "The Deadmines (your corpse is inside)", "{out:?}");
	assert!(is_match(text(&out[1]["note"]), r"^Run back to The Deadmines, your corpse is inside"), "{out:?}");
	assert_eq!(out[1]["pins"], 1, "the entrance alone, no Spirit Healer: {out:?}");
}

// ---------------------------------------------------------------------------
// Questing toggles
// ---------------------------------------------------------------------------

#[test]
fn instant_quest_text_sets_the_cvar_restores_the_player_value_when_turned_off_absent_cvar_left_alone() {
	let out = run_with(
		r#"
		emit(stub.cvars.instantQuestText)
		set("instantQuestText", false)
		emit(stub.cvars.instantQuestText)
		set("instantQuestText", true)
		emit(stub.cvars.instantQuestText)
	"#,
		r#"stub.cvars.instantQuestText = "0""#,
		None,
	);
	assert_eq!(json!(out), json!(["1", "0", "1"]));
	let absent = run("emit(stub.cvars.instantQuestText == nil)");
	assert_eq!(absent[0], true);
	let untouched = run_with("emit(stub.cvars.instantQuestText)", r#"stub.cvars.instantQuestText = "0""#, Some("PolestarDB = { schema = 1, settings = { qol = { instantQuestText = false } } }"));
	assert_eq!(untouched[0], "0", "off: the CVar is never touched");
}

#[test]
fn skip_gossip_picks_the_only_option_of_an_npc_without_quests_never_otherwise() {
	let out = run(r#"
		local ONE = { { gossipOptionID = 5, name = "I want to browse your goods.", icon = 132060, orderIndex = 0, status = 0 } }
		q.openGossip(9, { options = ONE })
		emit(calls("SelectOptionByIndex"))
		q.calls = {}
		q.openGossip(9, { options = { ONE[1], { gossipOptionID = 6, icon = 0, orderIndex = 1 } } })
		q.openGossip(9, { options = ONE, available = 1 })
		q.openGossip(9, { options = ONE, active = { { questID = 2, isComplete = false } } })
		q.openGossip(9, { options = ONE, force = true })
		q.openGossip(9, { options = { { gossipOptionID = 7, icon = 0, orderIndex = 0, selectOptionWhenOnlyOption = true } } })
		stub.keys.shift = true
		q.openGossip(9, { options = ONE })
		stub.keys.shift = false
		emit(#q.calls)
		set("skipGossip", false)
		q.openGossip(9, { options = ONE })
		emit(#q.calls)
	"#);
	assert_eq!(out[0], json!([0]));
	assert_eq!(out[1], 0);
	assert_eq!(out[2], 0);
}

#[test]
fn fast_loot_takes_every_slot_when_auto_loot_applies_off_or_manual_looting_does_nothing() {
	let out = run(r#"
		q.loot = 3
		stub.fire("LOOT_READY", true)
		emit(calls("LootSlot"))
		q.calls = {}
		stub.fire("LOOT_READY", true)        -- repeat for the same corpse
		stub.advance(1)
		stub.fire("LOOT_READY", false)       -- auto-loot not active
		emit(#q.calls)
		set("fastLoot", false)
		stub.advance(1)
		stub.fire("LOOT_READY", true)
		emit(#q.calls)
	"#);
	assert_eq!(out[0], json!([3, 2, 1]));
	assert_eq!(out[1], 0);
	assert_eq!(out[2], 0);
}

#[test]
fn hide_combat_errors_turns_the_spam_types_off_through_uierrorsframe_and_back_on_others_untouched() {
	let out = run(r#"
		local B = BLACK_LISTED_MESSAGE_TYPES
		local function state() return { rage = B[LE_GAME_ERR_OUT_OF_RAGE] or false, range = B[LE_GAME_ERR_OUT_OF_RANGE] or false,
			cd = B[LE_GAME_ERR_SPELL_COOLDOWN] or false, busy = B[LE_GAME_ERR_SPELL_FAILED_ANOTHER_IN_PROGRESS] or false,
			full = B[LE_GAME_ERR_INV_FULL] or false } end
		emit(state())
		set("hideErrors", true)
		emit(state())
		set("hideErrors", false)
		emit(state())
	"#);
	assert_eq!(out[0], json!({ "rage": false, "range": false, "cd": false, "busy": true, "full": false }), "off by default: nothing changed");
	assert_eq!(out[1], json!({ "rage": true, "range": true, "cd": true, "busy": true, "full": false }), "inventory full still shows");
	assert_eq!(out[2], json!({ "rage": false, "range": false, "cd": false, "busy": true, "full": false }), "Blizzard's own blacklist entry is kept");
}

// The game's objective tracker: Update shows it when it has contents, as Blizzard_ObjectiveTrackerContainer.lua
// does.
const TRACKER: &str = r#"
	local f = CreateFrame("Frame", "ObjectiveTrackerFrame", UIParent)
	f.updates, f.hasContents, f.protected = 0, true, false
	function f:Update() self.updates = self.updates + 1; if self.hasContents then self:Show() else self:Hide() end end
	function f:IsProtected() return self.protected end
"#;

#[test]
fn hide_quest_tracker_hides_the_game_s_tracker_and_keeps_it_hidden_off_hands_it_back_to_the_game() {
	let out = run_with(
		r#"
		local f = ObjectiveTrackerFrame
		emit({ shown = f:IsShown(), updates = f.updates })
		set("hideQuestTracker", true)
		emit(f:IsShown())
		f:Update()                            -- a quest update shows it again
		emit(f:IsShown())
		set("hideQuestTracker", false)
		emit({ shown = f:IsShown(), updates = f.updates })
		f.hasContents = false
		set("hideQuestTracker", true)
		set("hideQuestTracker", false)
		emit(f:IsShown())                     -- nothing to track: the game keeps it hidden
	"#,
		TRACKER,
		None,
	);
	assert_eq!(out[0], json!({ "shown": true, "updates": 0 }), "off by default: untouched");
	assert_eq!(out[1], false);
	assert_eq!(out[2], false, "hidden again when the game shows it");
	assert_eq!(out[3], json!({ "shown": true, "updates": 2 }), "off: the game's Update decides");
	assert_eq!(out[4], false);
}

#[test]
fn hide_quest_tracker_a_protected_tracker_waits_for_the_end_of_combat_the_gamepad_interface_keeps_it() {
	let out = run_with(
		r#"
		local f = ObjectiveTrackerFrame
		f.protected = true
		q.combat(true)
		set("hideQuestTracker", true)
		emit(f:IsShown())
		q.combat(false)
		emit(f:IsShown())
		set("hideQuestTracker", false)
		f.protected = false
		Polestar.GamepadUI = function() return true end
		set("hideQuestTracker", true)
		emit(f:IsShown())
	"#,
		TRACKER,
		None,
	);
	assert_eq!(json!(out), json!([true, false, true]));
}

#[test]
fn release_in_battlegrounds_only_in_a_battleground_never_with_a_self_res_an_offer_hardcore_or_shift() {
	let out = run(r#"
		local s = q.social
		local function die() q.calls = {}; stub.fire("PLAYER_DEAD"); return #calls("RepopMe") end
		s.battleground = true
		emit({ off = die(), watching = QoL.Watching("PLAYER_DEAD") })
		set("autoReleasePvP", true)
		local r = { bg = die() }
		s.battleground = false; r.world = die(); s.battleground = true
		s.selfRes = 1; r.soulstone = die(); s.selfRes = 0
		s.offerer = "Priest"; r.offer = die(); s.offerer = nil
		s.hardcore = true; r.hardcore = die(); s.hardcore = false
		stub.keys.shift = true; r.shift = die(); stub.keys.shift = false
		emit(r)
	"#);
	assert_eq!(out[0]["off"], 0);
	assert_eq!(out[1], json!({ "bg": 1, "world": 0, "soulstone": 0, "offer": 0, "hardcore": 0, "shift": 0 }));
}

// ---------------------------------------------------------------------------
// Requests from other players
// ---------------------------------------------------------------------------

#[test]
fn requests_no_event_is_registered_while_every_request_setting_is_off() {
	let out = run(r#"
		local EVENTS = { "CONFIRM_SUMMON", "RESURRECT_REQUEST", "PARTY_INVITE_REQUEST", "GUILD_INVITE_REQUEST", "DUEL_REQUESTED", "PLAYER_DEAD" }
		local function watching() local o = {}; for _, e in ipairs(EVENTS) do o[e] = QoL.Watching(e) end; return o end
		emit(watching())
		for _, k in ipairs({ "acceptSummon", "acceptResurrect", "declinePartyStrangers", "declineGuildInvites", "declineDuels", "autoReleasePvP" }) do set(k, true) end
		emit(watching())
		for _, k in ipairs({ "acceptSummon", "acceptResurrect", "declinePartyStrangers", "declineGuildInvites", "declineDuels", "autoReleasePvP" }) do set(k, false) end
		emit(watching())
	"#);
	let (off, on, again) = (&out[0], &out[1], &out[2]);
	for v in off.as_object().unwrap().values() {
		assert_eq!(*v, false);
	}
	for v in on.as_object().unwrap().values() {
		assert_eq!(*v, true);
	}
	assert_eq!(again, off);
}

#[test]
fn friends_friend_list_battle_net_character_and_guild_by_guid_or_name_realm_suffix_dropped() {
	let out = run(r#"
		local s = q.social
		s.friends["Player-1-A"] = true; s.friends["Ann"] = true
		s.bnet["Player-1-B"] = true
		s.guild["Player-1-C"] = true; s.guild["Cid"] = true
		local F = QoL.Social.IsFriend
		emit({ guid = F(nil, "Player-1-A"), bnet = F("x", "Player-1-B"), guildGuid = F(nil, "Player-1-C"), name = F("Ann"),
			realm = F("Ann-Stormrage"), guildName = F("Cid"), stranger = F("Rando", "Player-1-Z"), none = F(nil, nil) })
	"#);
	assert_eq!(out[0], json!({ "guid": true, "bnet": true, "guildGuid": true, "name": true, "realm": true, "guildName": true, "stranger": false, "none": false }));
}

#[test]
fn summons_accepted_out_of_combat_when_able_to_teleport_the_dialog_closes_shift_combat_and_off_ask() {
	let out = run(r#"
		local s = q.social
		local function summon() q.calls = {}; q.showPopup("CONFIRM_SUMMON"); stub.fire("CONFIRM_SUMMON", 0, false); stub.runTimers(); return #calls("ConfirmSummon") end
		emit(summon())
		set("acceptSummon", true)
		emit({ n = summon(), closed = #calls("StaticPopup_Hide"), msg = printed("Accepted a summon from Mage to Ironforge") })
		s.combat.player = true; local combat = summon(); s.combat.player = false
		s.canTeleport = false; local cannot = summon(); s.canTeleport = true
		stub.keys.shift = true; local shift = summon(); stub.keys.shift = false
		emit({ combat = combat, cannot = cannot, shift = shift })
	"#);
	assert_eq!(out[0], 0, "off by default");
	assert_eq!(out[1], json!({ "n": 1, "closed": 1, "msg": true }));
	assert_eq!(out[2], json!({ "combat": 0, "cannot": 0, "shift": 0 }));
	// The gamepad interface is read as the addon loads (Core/Init.lua).
	let pad = run_with(
		r#"
		q.calls = {}; set("acceptSummon", true)
		q.showPopup("CONFIRM_SUMMON"); stub.fire("CONFIRM_SUMMON", 0, false); stub.runTimers()
		emit({ n = #calls("ConfirmSummon"), closed = #calls("StaticPopup_Hide") })
	"#,
		"stub.qol.social.gamepad = true",
		None,
	);
	assert_eq!(pad[0], json!({ "n": 1, "closed": 0 }), "Gamepad style: accepted, and the dialog left alone");
}

#[test]
fn resurrections_accepted_after_the_corpse_delay_while_still_offered_never_from_a_caster_in_combat_or_in_hardcore() {
	let out = run(r#"
		local s = q.social
		local function offer(caster) q.calls = {}; s.offerer = caster; stub.fire("RESURRECT_REQUEST", caster); stub.runTimers(); return #calls("AcceptResurrect") end
		emit(offer("Priest"))
		set("acceptResurrect", true)
		local r = { now = offer("Priest"), msg = printed("Accepted a resurrection from Priest") }
		s.combat.Druid = true; r.combat = offer("Druid"); s.combat.Druid = nil
		s.hardcore = true; r.hardcore = offer("Priest"); s.hardcore = false
		stub.keys.shift = true; r.shift = offer("Priest"); stub.keys.shift = false
		s.corpseDelay = 5
		r.early = offer("Priest")
		s.corpseDelay = 0        -- the delay runs out
		stub.advance(6)
		r.late = #calls("AcceptResurrect")
		q.calls = {}
		s.corpseDelay = 5
		offer("Priest")
		s.offerer = nil          -- declined or timed out meanwhile
		s.corpseDelay = 0
		stub.advance(6)
		r.withdrawn = #calls("AcceptResurrect")
		emit(r)
	"#);
	assert_eq!(out[0], 0, "off by default");
	assert_eq!(out[1], json!({ "now": 1, "msg": true, "combat": 0, "hardcore": 0, "shift": 0, "early": 0, "late": 1, "withdrawn": 0 }));
}

// One offer from the Priest, waiting out a 5 s corpse delay; `between` runs
// during the wait, then the delay runs out (or `left` seconds remain).
const WAITED: &str = r#"
	local s = q.social
	set("acceptResurrect", true)
	local function waited(between, left)
		q.calls = {}
		s.corpseDelay = 5
		s.offerer = "Priest"; stub.fire("RESURRECT_REQUEST", "Priest")
		between()
		s.corpseDelay = left or 0
		stub.advance(6)
		s.offerer, s.combat.Druid = nil, nil
		return #calls("AcceptResurrect")
	end
"#;

#[test]
fn resurrections_an_old_callback_cannot_accept_another_caster_s_offer_in_combat_changed_without_an_event_or_replacing_it() {
	let out = run(&[
		WAITED,
		r#"
		emit({
			same = waited(function() end),
			combatOffer = waited(function() s.offerer = "Druid"; s.combat.Druid = true; stub.fire("RESURRECT_REQUEST", "Druid") end),
			changed = waited(function() s.offerer = "Druid" end),
			replaced = waited(function() s.offerer = "Druid"; stub.fire("RESURRECT_REQUEST", "Druid") end),
		})
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "same": 1, "combatOffer": 0, "changed": 0, "replaced": 1 }));
}

#[test]
fn resurrections_life_transitions_the_setting_off_and_on_or_a_corpse_delay_still_running_drop_the_waiting_offer() {
	let out = run(&[
		WAITED,
		r#"
		local function fire(e) return function() stub.fire(e) end end
		emit({
			alive = waited(fire("PLAYER_ALIVE")),
			unghost = waited(fire("PLAYER_UNGHOST")),
			dead = waited(fire("PLAYER_DEAD")),
			logout = waited(fire("PLAYER_LOGOUT")),
			offOn = waited(function() set("acceptResurrect", false); set("acceptResurrect", true) end),
			delayed = waited(function() end, 3),
		})
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "alive": 0, "unghost": 0, "dead": 0, "logout": 0, "offOn": 0, "delayed": 0 }));
}

#[test]
fn party_invitations_friends_joined_dialog_marked_accepted_strangers_declined_when_asked_role_checks_queues_and_shift_ask() {
	let out = run(r#"
		local s = q.social
		s.friends["Player-1-F"] = true
		s.guild["Player-1-G"] = true
		local function invite(name, guid, tank)
			q.calls = {}; q.showPopup("PARTY_INVITE")
			stub.fire("PARTY_INVITE_REQUEST", name, tank or false, false, false, true, false, guid, false)
			stub.runTimers()
			local marked
			for _, c in ipairs(q.calls) do if c[1] == "StaticPopup_Hide" then marked = c[3] end end
			return { accept = #calls("AcceptGroup"), decline = #calls("DeclineGroup"), marked = marked }
		end
		emit(invite("Fay", "Player-1-F"))
		set("acceptPartyFriends", true)
		local r = { friend = invite("Fay", "Player-1-F"), guild = invite("Gus", "Player-1-G"), stranger = invite("Rando", "Player-1-Z") }
		r.role = invite("Fay", "Player-1-F", true)
		s.queued = true; r.queued = invite("Fay", "Player-1-F"); s.queued = false
		stub.keys.shift = true; r.shift = invite("Fay", "Player-1-F"); stub.keys.shift = false
		set("declinePartyStrangers", true)
		r.declined = invite("Rando", "Player-1-Z")
		r.friendStill = invite("Fay", "Player-1-F")
		emit(r)
	"#);
	assert_eq!(out[0], json!({ "accept": 0, "decline": 0 }), "off by default");
	let r = &out[1];
	assert_eq!(r["friend"], json!({ "accept": 1, "decline": 0, "marked": 1 }), "inviteAccepted set so its OnHide does not decline");
	assert_eq!(r["guild"], json!({ "accept": 1, "decline": 0, "marked": 1 }));
	assert_eq!(r["stranger"], json!({ "accept": 0, "decline": 0 }));
	assert_eq!(r["role"], json!({ "accept": 0, "decline": 0 }));
	assert_eq!(r["queued"], json!({ "accept": 0, "decline": 0 }));
	assert_eq!(r["shift"], json!({ "accept": 0, "decline": 0 }));
	assert_eq!(r["declined"], json!({ "accept": 0, "decline": 1, "marked": false }));
	assert_eq!(r["friendStill"], json!({ "accept": 1, "decline": 0, "marked": 1 }));
}

#[test]
fn guild_invitations_declined_except_from_friends_and_the_invite_window_closes() {
	let out = run(r#"
		local s = q.social
		s.friends["Fay"] = true
		local function invite(who) q.calls = {}; GuildInviteFrame:Show(); stub.fire("GUILD_INVITE_REQUEST", who, "Spam Guild", 0, nil, false); stub.runTimers(); return { n = #calls("DeclineGuild"), shown = GuildInviteFrame:IsShown() } end
		emit(invite("Rando"))
		set("declineGuildInvites", true)
		emit({ stranger = invite("Rando"), friend = invite("Fay"), msg = printed("Declined an invitation to Spam Guild") })
	"#);
	assert_eq!(out[0], json!({ "n": 0, "shown": true }), "off by default");
	assert_eq!(out[1], json!({ "stranger": { "n": 1, "shown": false }, "friend": { "n": 0, "shown": true }, "msg": true }));
}

#[test]
fn duels_declined_only_when_the_setting_is_on_never_from_friends_or_guild() {
	let out = run(r#"
		q.social.guild["Gus"] = true
		stub.fire("DUEL_REQUESTED", "Rando")
		emit(#calls("CancelDuel"))
		set("declineDuels", true)
		stub.fire("DUEL_REQUESTED", "Rando")
		emit({ #calls("CancelDuel"), printed("Declined a duel from Rando") })
		stub.fire("DUEL_REQUESTED", "Gus")
		emit(#calls("CancelDuel"))
	"#);
	assert_eq!(out[0], 0);
	assert_eq!(out[1], json!([1, true]));
	assert_eq!(out[2], 1, "a guild member may duel");
}

// ---------------------------------------------------------------------------
// EllesmereUI
// ---------------------------------------------------------------------------

const COVERED_KEYS: [&str; 7] = ["sellJunk", "autoRepair", "repairGuild", "fastLoot", "skipGossip", "hideErrors", "acceptPartyFriends"];

fn covered_defaults(before: &str, saved: Option<&str>) -> Value {
	let keys = COVERED_KEYS.iter().map(|k| format!("\"{k}\"")).collect::<Vec<_>>().join(", ");
	let script = r#"
		local o = {}
		for _, k in ipairs({ __KEYS__ }) do o[k] = QoL.On(k) end
		o.instantQuestText = QoL.On("instantQuestText")
		for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
			for _, c in ipairs(spec.controls) do if c.key == "qol.sellJunk" then o.help = c.help end end
		end
		emit(o)
	"#
	.replace("__KEYS__", &keys);
	run_with(&script, before, saved).remove(0)
}

#[test]
fn ellesmereui_overlapping_toggles_start_off_while_its_module_is_installed_and_enabled_your_own_choice_wins() {
	let none = covered_defaults("", None);
	assert_eq!(
		json!([none["sellJunk"].clone(), none["autoRepair"].clone(), none["fastLoot"].clone(), none["skipGossip"].clone(), none["instantQuestText"].clone()]),
		json!([true, true, true, true, true])
	);
	assert!(!is_match(text(&none["help"]), r"EllesmereUI"));

	let loaded = covered_defaults("stub.addonsLoaded.EllesmereUI = true; stub.addonsLoaded.EllesmereUIQoL = true", None);
	for k in COVERED_KEYS {
		assert_eq!(loaded[k], false, "{k} off with EllesmereUI QoL");
	}
	assert_eq!(loaded["instantQuestText"], true, "what EllesmereUI does not do stays on");
	assert!(is_match(text(&loaded["help"]), r"Off by default: EllesmereUI QoL does this too\."));

	let later = covered_defaults("stub.qol.installed.EllesmereUIQoL = true", None);
	assert_eq!(later["sellJunk"], false, "enabled but loading after Polestar counts");
	let disabled = covered_defaults("stub.qol.installed.EllesmereUIQoL = false", None);
	assert_eq!(disabled["sellJunk"], true, "installed but disabled does not");

	let mine = covered_defaults("stub.addonsLoaded.EllesmereUIQoL = true", Some("PolestarDB = { schema = 1, settings = { qol = { sellJunk = true } } }"));
	assert_eq!(mine["sellJunk"], true);
}

#[test]
fn merchant_guild_bank_first_when_allowed_no_affordability_gate_as_blizzard_s_button_else_your_own_money() {
	let out = run(r#"
		local function visit() q.calls = {}; q.openMerchant(); stub.advance(1); local c = calls("RepairAllItems"); q.closeMerchant(); return c[1] or "none" end
		q.money = 0
		q.repair = { can = true, cost = 500, guild = true }
		local r = { off = visit() }
		set("repairGuild", true)
		q.repair.cost = 500
		r.guild = visit()
		r.msg = printed("Repaired for 5s 0c, guild bank first")
		q.repair = { can = true, cost = 500, guild = false }
		q.money = 1000
		r.rank = visit()
		emit(r)
	"#);
	assert_eq!(out[0], json!({ "off": "none", "guild": "guild", "msg": true, "rank": "own" }));
}

// ---------------------------------------------------------------------------
// The whole addon
// ---------------------------------------------------------------------------

#[test]
fn full_addon_qol_loads_with_every_module_and_creates_its_buttons_at_login() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: r#"
			local st = Polestar.QoL.GetXPStats()
			emit({ qol = Polestar.QoL ~= nil, item = PolestarQuestItemButton ~= nil, target = PolestarTargetButton ~= nil,
				hearth = PolestarHearthButton ~= nil, xp = st ~= nil and st.level ~= nil, healers = #Polestar.QoL.data.spiritHealers })
		"#
		.into(),
		..Default::default()
	});
	let r = &out[0];
	assert_eq!(*r, json!({ "qol": true, "item": true, "target": true, "hearth": true, "xp": true, "healers": r["healers"].clone() }));
	assert!(r["healers"].as_f64().unwrap() > 50.0, "generated Spirit Healer data loaded");
}

#[test]
fn breath_warns_once_at_ten_and_four_seconds_for_each_dive() {
	let out = run(r#"
		local flashes = 0
		FlashClientIcon = function() flashes = flashes + 1 end
		local function start(value, scale)
			stub.fire("MIRROR_TIMER_START", "BREATH", value, 30000, scale, 0, "Breath")
		end
		start(3000, -1)
		emit(#stub.sounds)
		set("breathWarning", true)
		for _, elapsed in ipairs({ false, true }) do
			local progress = elapsed and 0 or 30000
			GetMirrorTimerProgress = function(t) if t == "BREATH" then return progress end end
			local before, beforeFlash = #stub.sounds, flashes
			local marks = {}
			local function mark()
				table.insert(marks, { #stub.sounds - before, flashes - beforeFlash })
			end
			local function advance(seconds, left)
				progress = elapsed and (30000 - left) or left
				stub.advance(seconds)
				mark()
			end
			start(30000, -1)
			mark()
			advance(19.75, 10250)
			advance(0.51, 9740)
			advance(5.49, 4250)
			advance(0.51, 3740)
			advance(1, 2740)
			stub.fire("MIRROR_TIMER_STOP", "BREATH")
			emit(marks)
		end
	"#);
	assert_eq!(out[0], 0, "off by default");
	let marks = json!([[0, 0], [0, 0], [1, 1], [1, 1], [2, 2], [2, 2]]);
	assert_eq!(out[1], marks, "progress counts down");
	assert_eq!(out[2], marks, "a second dive warns again whatever the progress call reads");
}

#[test]
fn breath_warns_at_ten_and_four_seconds_when_the_start_value_exceeds_the_max() {
	let out = run(r#"
		set("breathWarning", true)
		stub.fire("MIRROR_TIMER_START", "BREATH", 70000, 60000, -1, 0, "Breath")
		for _, seconds in ipairs({ 59.75, 0.5, 5.5, 0.5 }) do
			stub.advance(seconds)
			emit(#stub.sounds)
		end
	"#);
	assert_eq!(out, vec![json!(0), json!(1), json!(1), json!(2)]);
}

#[test]
fn breath_uses_the_current_value_and_drain_rate_and_waits_while_paused_or_refilling() {
	let out = run(r#"
		set("breathWarning", true)
		local function start(value, scale, paused)
			stub.fire("MIRROR_TIMER_START", "BREATH", value, 60000, scale, paused, "Breath")
		end
		GetMirrorTimerProgress = function() return 0 end
		start(21500, -2, 1)
		stub.advance(12)
		emit(#stub.sounds)
		stub.fire("MIRROR_TIMER_PAUSE", "BREATH", 0)
		stub.advance(1.01)
		emit(#stub.sounds)
		stub.fire("MIRROR_TIMER_PAUSE", "BREATH", 1)
		stub.advance(8)
		emit(#stub.sounds)
		stub.fire("MIRROR_TIMER_PAUSE", "BREATH", 0)
		stub.advance(6.25)
		emit(#stub.sounds)
		start(3000, 10, 0)
		stub.advance(4)
		emit(#stub.sounds)
		start(10000, -1, false)
		emit(#stub.sounds)
		stub.fire("MIRROR_TIMER_STOP", "BREATH")
		stub.advance(12)
		emit(#stub.sounds)
	"#);
	assert_eq!(out, vec![json!(0), json!(1), json!(1), json!(2), json!(2), json!(3), json!(3)]);
}

#[test]
fn step_gossip_picks_the_option_the_live_step_names_opens_goods_or_training_for_its_buy_and_train_goals_and_shift_or_quests_suppress() {
	let out = run(r#"
		local CHAT = { gossipOptionID = 4021, name = "Tell me more.", icon = 132053, orderIndex = 0 }
		local GOODS = { gossipOptionID = 91, name = "Let me browse your goods.", icon = 132060, orderIndex = 1 }
		local TRAIN = { gossipOptionID = 92, name = "Train me.", icon = 132058, orderIndex = 2 }
		local function visit(npc, opts)
			q.calls = {}
			stub.fire("GOSSIP_CLOSED")
			q.openGossip(npc, opts or { options = { CHAT, GOODS, TRAIN } })
			return calls("SelectOption")[1] or 0
		end
		local out = {}
		q.step({ { t = "talk", npc = 344, npcName = "Magistrate Solomon", gossip = 4021 } })
		out.named = visit(344)
		out.otherNpc = visit(345)
		stub.keys.shift = true
		out.shift = visit(344)
		stub.keys.shift = false
		out.quests = visit(344, { options = { CHAT }, available = 1 })
		q.step({ { t = "buy", item = 159, npc = 344, count = 5 } })
		out.goods = visit(344)
		q.step({ { t = "train", npc = 344, npcName = "Trainer" } })
		out.train = visit(344)
		-- looking at another step: only the live one counts
		q.engine.live = 1
		q.step({ { t = "talk", npc = 344, gossip = 4021 } }, 2)
		out.notLive = visit(344)
		q.engine.live = nil
		set("stepGossip", false)
		out.off = visit(344)
		emit(out)
	"#);
	assert_eq!(out[0], json!({ "named": 4021, "otherNpc": 0, "shift": 0, "quests": 0, "goods": 91, "train": 92, "notLive": 0, "off": 0 }));
}

// ---------------------------------------------------------------------------
// Boosted Rest status (QoL/Rest.lua)
// ---------------------------------------------------------------------------

// The campfire's Boosted Rest from its aura on UNIT_AURA, the Cozy Sleeping Bag's cooldown on BAG_UPDATE_COOLDOWN
// once it is in the bags; minutes rounded up; "off" only beside the bag, so the line never shows just to say it;
// nothing registered with the option off.
#[test]
fn rest_boosted_rest_minutes_from_the_aura_off_and_the_sleeping_bag_cooldown_from_the_bags() {
	let out = run(r#"
		local R = QoL.Rest
		local function line() return table.concat(R.Parts(), " | ") end
		emit({ line(), R.Left() == nil, R.BagLeft() == nil, QoL.Watching("UNIT_AURA"), QoL.Watching("BAG_UPDATE_COOLDOWN") })
		q.auras[1229451] = { spellId = 1229451, duration = 3600, expirationTime = GetTime() + 2520 }
		stub.fire("UNIT_AURA", "target")
		emit(line())
		stub.fire("UNIT_AURA", "player")
		emit({ line(), math.floor(R.Left() + 0.5) })
		stub.advance(30)
		emit(line())
		q.auras[1229451] = { spellId = 1229451, duration = 0, expirationTime = 0 }
		stub.fire("UNIT_AURA", "player")
		emit(line())
		q.auras[1229451] = nil
		stub.fire("UNIT_AURA", "player")
		emit(line())
		q.addItem(0, 1, 211527, 1)
		stub.fire("BAG_UPDATE_DELAYED")
		emit({ line(), R.BagLeft() })
		q.cooldowns[211527] = { GetTime() - 60, 780 }
		stub.fire("BAG_UPDATE_COOLDOWN")
		emit(line())
		set("boostedRest", false)
		emit({ #R.Parts(), QoL.Watching("UNIT_AURA"), QoL.Watching("BAG_UPDATE_COOLDOWN") })
	"#);
	assert_eq!(out[0], json!(["", true, true, true, true]), "on by default, nothing to say yet");
	assert_eq!(out[1], "", "another unit's auras are not read");
	assert_eq!(out[2], json!(["Boosted Rest: 42m", 2520]));
	assert_eq!(out[3], "Boosted Rest: 42m", "41.5 minutes left reads 42m");
	assert_eq!(out[4], "Boosted Rest: on", "an aura without an end");
	assert_eq!(out[5], "", "ended, no bag: nothing");
	assert_eq!(out[6], json!(["Boosted Rest: off | Sleeping bag ready", 0]));
	assert_eq!(out[7], "Boosted Rest: off | Sleeping bag: 12m");
	assert_eq!(out[8], json!([0, false, false]), "off: nothing shown, nothing registered");
}

// Changes reach the party (QOL_REST_UPDATED true); the minute redraws (false) do not, and they stop with it.
#[test]
fn rest_a_real_change_fires_changed_and_the_minute_redraw_does_not() {
	let out = run(r#"
		local seen = {}
		Polestar.On("QOL_REST_UPDATED", function(changed) seen[#seen + 1] = changed end)
		q.auras[1229451] = { spellId = 1229451, duration = 3600, expirationTime = GetTime() + 125 }
		stub.fire("UNIT_AURA", "player")
		stub.fire("UNIT_AURA", "player")
		emit(#seen)
		stub.advance(6); stub.runTimers()
		emit({ #seen, seen[1], seen[2], QoL.Rest.Parts()[1] })
	"#);
	assert_eq!(out[0], 1, "the same aura twice: one change");
	assert_eq!(out[1], json!([2, true, false, "Boosted Rest: 2m"]), "the redraw at the minute is no change");
}

// UNIT_AURA reads only the aura (never bag count/cooldown), bag events read only the bag (never auras),
// sub-second float jitter in expirationTime / cooldown end fires no QOL_REST_UPDATED, small campfire shifts
// wait for a real renewal (>=5 s) before broadcasting changed=true, and secret aura times stay safe.
#[test]
fn rest_splits_aura_and_bag_reads_and_ignores_subsecond_timer_jitter() {
	let out = run(r#"
		local R, C = QoL.Rest, Polestar.Compat
		local seen = {}
		Polestar.On("QOL_REST_UPDATED", function(changed) seen[#seen + 1] = changed end)
		local auraCalls, countCalls, cdCalls = 0, 0, 0
		local origAura = C_UnitAuras.GetPlayerAuraBySpellID
		local origCount, origCd = C.GetItemCount, C.GetItemCooldown
		C_UnitAuras.GetPlayerAuraBySpellID = function(...) auraCalls = auraCalls + 1; return origAura(...) end
		C.GetItemCount = function(...) countCalls = countCalls + 1; return origCount(...) end
		C.GetItemCooldown = function(...) cdCalls = cdCalls + 1; return origCd(...) end

		local now = GetTime()
		q.auras[1229451] = { spellId = 1229451, duration = 3600, expirationTime = now + 2500 }
		stub.fire("UNIT_AURA", "player")
		local onAura = { aura = auraCalls, count = countCalls, cd = cdCalls, events = #seen, last = seen[#seen] }

		auraCalls, countCalls, cdCalls = 0, 0, 0
		q.addItem(0, 1, 211527, 1)
		q.cooldowns[211527] = { now - 60, 780 }
		stub.fire("BAG_UPDATE_DELAYED")
		stub.fire("BAG_UPDATE_COOLDOWN")
		local onBag = { aura = auraCalls, count = countCalls, cd = cdCalls, events = #seen, last = seen[#seen] }

		-- Sub-second float jitter on aura expirationTime and bag cooldown fires 0 extra events.
		local beforeJitter = #seen
		q.auras[1229451].expirationTime = now + 2500.2
		stub.fire("UNIT_AURA", "player")
		q.auras[1229451].expirationTime = now + 2499.85
		stub.fire("UNIT_AURA", "player")
		q.cooldowns[211527] = { now - 59.75, 780 }
		stub.fire("BAG_UPDATE_COOLDOWN")
		local afterJitter = #seen

		-- Small campfire shift (+3 s, within the same minute) keeps Left() accurate without changed=true;
		-- a second +3 s (+6 s total from the last announced end) fires changed=true.
		q.auras[1229451].expirationTime = now + 2503
		stub.fire("UNIT_AURA", "player")
		local afterSmall = { events = #seen, left = math.floor(R.Left() + 0.5) }
		q.auras[1229451].expirationTime = now + 2506
		stub.fire("UNIT_AURA", "player")
		local afterRenew = { events = #seen, last = seen[#seen], left = math.floor(R.Left() + 0.5) }

		-- Secret expirationTime in combat reads as on without an end time and never throws.
		local SECRET = 987654
		local origSecret = issecretvalue
		issecretvalue = function(v) return v == SECRET end
		q.auras[1229451] = { spellId = 1229451, duration = 3600, expirationTime = SECRET }
		stub.fire("UNIT_AURA", "player")
		local secretState = { left = R.Left(), part = R.Parts()[1] }
		issecretvalue = origSecret

		C_UnitAuras.GetPlayerAuraBySpellID = origAura
		C.GetItemCount, C.GetItemCooldown = origCount, origCd
		emit({
			onAura = onAura, onBag = onBag,
			jitterEvents = afterJitter - beforeJitter,
			afterSmall = afterSmall, afterRenew = afterRenew,
			secretState = secretState,
		})
	"#);
	let r = &out[0];
	assert_eq!(r["onAura"], json!({ "aura": 1, "count": 0, "cd": 0, "events": 1, "last": true }), "UNIT_AURA reads only aura: {r}");
	assert_eq!(r["onBag"]["aura"], 0, "bag events never query auras: {r}");
	assert!(r["onBag"]["count"].as_i64().unwrap() >= 1 && r["onBag"]["cd"].as_i64().unwrap() >= 1, "bag events read bag & cooldown: {r}");
	assert_eq!(r["onBag"]["events"], 2, "bag cooldown start fires once: {r}");
	assert_eq!(r["jitterEvents"], 0, "sub-second float jitter fires no QOL_REST_UPDATED: {r}");
	assert_eq!(r["afterSmall"], json!({ "events": 2, "left": 2503 }), "small shift updates Left() without spurious broadcast: {r}");
	assert_eq!(r["afterRenew"], json!({ "events": 3, "last": true, "left": 2506 }), "cumulative >=5 s renewal fires changed=true: {r}");
	assert_eq!(r["secretState"], json!({ "left": true, "part": "Boosted Rest: on" }), "secret expirationTime stays safe: {r}");
}

#[test]
fn the_empty_cleansing_bowl_stays_on_the_button_until_filled_2101() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Quests/QuestDB.lua", "QoL/QoL.xml"]), Addon::name("Polestar_Guides"), Addon::name("Polestar_Guides_Alliance")],
		before: r#"
local w = stub.world
w.level = 18
w.moveTo(1439, 37.8, 44.0)
w.complete({ 985, 4762 })
w.onQuest(4763, { 1 })
w.onQuest(4727, { 1 })
w.onQuest(4725, { 1 })
w.addItem(12346, 1)
C_Item.GetItemInfoInstant = function() return nil, nil, nil, nil, nil, 12 end
C_Item.GetItemSpell = function(id) if id == 12347 then return "Use bowl" end end
C_Container = {
	GetContainerNumSlots = function(bag) return bag == 0 and 1 or 0 end,
	GetContainerItemInfo = function() if w.items[12347] then return { itemID = 12347 } end end,
}
C_QuestLog.GetLogIndexForQuestID = function(q) return q end
GetQuestLogSpecialItemInfo = function(q) if q == 4763 and w.items[12347] then return "item:12347" end end
"#
		.into(),
		login: true,
		script: [
			forge_addontest::TEST_PACK,
			r#"
local E, Q = Polestar.Engine, Polestar.QuestDB
local frame = Polestar.MapFrames.era[1439]
w.addMap(1439, { name = "Darkshore", c = frame.c, left = frame.left, right = frame.right, top = frame.top, bottom = frame.bottom })
Q.SetMeta({})
Q.AddChunk("quests", 4763, 4763, "4763\t'The Blackwood Corrupted;18;15;77;;1;3649;3649;;4762;;{2,12355,1;1439;;;;;1;{12341,12342,12343,12346,12347")
local guide = assert(Polestar.Guides.Get("forever/alliance/03-darkshore"))
local well, camp, bowlIndex
for _, step in ipairs(guide.steps) do
	for i, goal in ipairs(step.goals) do
		if goal.t == "use" and goal.item == 12346 then well, bowlIndex = step, i end
		if goal.t == "use" and goal.item == 12347 then camp = step end
	end
end
Polestar.RegisterGuide({ id = "test/bowl", pack = "test", title = "Auberdine", zone = 1439, steps = { assert(well), assert(camp) } })
E.SetGuide("test/bowl")
local function sample()
	stub.advance(1.1)
	local button = PolestarQuestItemButton
	emit({ step = E.GetStepIndex(), use = E.GetStepView(1).goals[bowlIndex].status,
		shown = button:IsShown(), item = button:GetAttribute("item") or false })
end
sample()
w.turnIn(4727)
sample()
w.removeItem(12346)
w.addItem(12347, 1)
sample()
w.turnIn(4725)
sample()
w.addItem(12341, 1)
w.addItem(12342, 1)
w.addItem(12343, 1)
w.moveTo(1439, 52.5, 33.4)
sample()
w.moveTo(1439, 37.8, 44.0)
sample()
"#,
		]
		.join("\n"),
		..Default::default()
	});
	assert_eq!(out[0], json!({ "step": 1, "use": "active", "shown": true, "item": "item:12346" }));
	assert_eq!(out[1], out[0], "turning in the turtle quest leaves the bowl usable");
	assert_eq!(out[2], json!({ "step": 1, "use": "done", "shown": false, "item": false }));
	assert_eq!(out[3], json!({ "step": 2, "use": "done", "shown": true, "item": "item:12347" }));
	assert_eq!(out[4], json!({ "step": 2, "use": "done", "shown": true, "item": "item:12347" }));
	assert_eq!(out[5], out[4], "the filled bowl stays available while its guide step is open");
}

// A gossip window at an NPC the step has no goal at (a vendor, a flight master, an innkeeper on the way) builds no
// step view: GOSSIP_SHOW is a moment of its own, so the view the step's gossip and bind helpers built was built for
// them alone (the replay of players' sessions put 16-28 ms on such windows: REPLAY.md, QoL/Toggles.lua
// GOSSIP_SHOW). At the step's NPC they still read it and pick as before.
// Before: a view for every gossip window without a quest (one for the step's gossip, one more with automatic
// binding on).
#[test]
fn gossip_at_an_npc_the_step_has_no_goal_at_builds_no_step_view() {
	let out = run(&[
		INN,
		r#"
		local E = Polestar.Engine
		local views, real = 0, E.GetStepView
		E.GetStepView = function(...) views = views + 1 return real(...) end
		local function at(npc)
			views = 0
			local picked = visit(npc)
			return { views = views, picked = picked }
		end
		local out = {}
		q.step({ { t = "buy", item = 159, npc = 344, count = 5 }, { t = "sethome", location = "Goldshire", npc = 295 } })
		out.elsewhere = at(6790)
		out.vendor = at(344)
		set("autoBind", true)
		out.elsewhereBind = at(6790)
		out.inn = at(295)
		emit(out)
	"#,
	]
	.concat());
	assert_eq!(out[0]["elsewhere"], json!({ "views": 0, "picked": 0 }), "another NPC: no view");
	assert_eq!(out[0]["elsewhereBind"], json!({ "views": 0, "picked": 0 }), "another NPC, binding on: no view");
	assert_eq!(out[0]["vendor"]["picked"], 91, "the step's vendor: its goods open as before");
	assert_eq!(out[0]["inn"]["picked"], 90, "the step's innkeeper, binding on: the bind as before");
}

// The completed quest XP on the XP bar (QoL/QuestXP.lua) on a kill: the XP and a QUEST_LOG_UPDATE or two that
// leave every quest as it was. It reads no quest log entries and asks no reward XP again, and sets no strata or
// level on its frames: only the fill moves with the XP (#2663; 0.4.1's hitch on kills). A quest turning ready or
// handed in still moves the total. Before (v0.4.1): 5 kills of 2 log updates each read 20 log entries, asked 10
// rewards, set strata and level 40 times and drew the fill 10 times; a log update with no XP drew it again.
#[test]
fn quest_xp_a_kill_reads_no_quest_log_entries_asks_no_reward_and_sets_no_frame_level() {
	let out = run(r#"
		local bar = q.xpBar()
		local ready, info, asks = {}, 0, 0
		local function ids()
			local out = {}
			for id in pairs(q.log) do out[#out + 1] = id end
			table.sort(out)
			return out
		end
		function C_QuestLog.GetInfo(i)
			info = info + 1
			local id = ids()[i]
			return id and { questID = id, isHeader = false, isHidden = false } or nil
		end
		function C_QuestLog.ReadyForTurnIn(id) return ready[id] == true end
		GetQuestLogRewardXP = function(id) asks = asks + 1 return id * 10 end
		local function logUpdate() stub.fire("QUEST_LOG_UPDATE"); stub.runTimers() end
		q.log[11], q.log[12], ready[11] = true, true, true
		stub.fire("QUEST_ACCEPTED", 11)
		stub.fire("QUEST_ACCEPTED", 12)
		logUpdate()
		local X = QoL.QuestXP
		local f = X.frame
		f:SetSize(565, 11) -- The stub does not size the overlay from its anchors.
		stub.RunScript(f, "OnSizeChanged")
		local first = { total = X.total, count = X.count, shown = f:IsShown() }
		local sets, draws = 0, 0
		for _, o in ipairs({ f, f.Rested }) do
			for _, m in ipairs({ "SetFrameStrata", "SetFrameLevel" }) do
				local real = o[m]
				o[m] = function(...) sets = sets + 1 return real(...) end
			end
		end
		local setPoint = f.Tint.SetPoint
		f.Tint.SetPoint = function(...) draws = draws + 1 return setPoint(...) end
		info, asks = 0, 0
		for _ = 1, 5 do
			q.gainXP(10)
			logUpdate()
			logUpdate()
		end
		local kills = { info = info, asks = asks, sets = sets, draws = draws, total = X.total, shown = f:IsShown() }
		draws = 0
		logUpdate()
		local quiet = draws
		ready[12] = true
		logUpdate()
		local twelve = { total = X.total, count = X.count }
		stub.fire("QUEST_TURNED_IN", 11)
		q.log[11], ready[11] = nil, nil
		logUpdate()
		emit({ first = first, kills = kills, quiet = quiet, twelve = twelve, handed = { total = X.total, count = X.count } })
		GetQuestLogRewardXP, C_QuestLog.GetInfo, C_QuestLog.ReadyForTurnIn = nil, nil, nil
	"#);
	assert_eq!(out[0]["first"], json!({ "total": 110, "count": 1, "shown": true }));
	assert_eq!(out[0]["kills"], json!({ "info": 0, "asks": 0, "sets": 0, "draws": 5, "total": 110, "shown": true }));
	assert_eq!(out[0]["quiet"], 0, "a log update that moves nothing draws nothing");
	assert_eq!(out[0]["twelve"], json!({ "total": 230, "count": 2 }), "a quest turning ready adds its reward");
	assert_eq!(out[0]["handed"], json!({ "total": 120, "count": 1 }), "a handed-in quest leaves the total");
}
