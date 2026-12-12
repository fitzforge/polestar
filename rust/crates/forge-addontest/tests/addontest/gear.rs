//! Gear module core tests (addon/Polestar/Gear/ItemDB.lua, FLB.lua, Gear.lua, Rewards.lua, Picks.lua,
//! Tooltip.lua, Bags.lua, and Polestar_Options/Gear/Options.lua):
//!   - ItemDB parsing & required profession skill/rank (#5404)
//!   - Class/armor/weapon/skill/profession usability checks
//!   - Without ForeverLevelingBiS: quest rewards still pick highest vendor sell price; no errors on tooltips,
//!     bags, equip, slash command; old 0.4.5 saved `gear.*` settings load cleanly; Options shows live note
//!   - With ForeverLevelingBiS v2 mock API: quest reward upgrade pick, bag arrow, equip prompt, tooltip line,
//!     and Options live connected status all work seamlessly; Lite Mode disables Gear advice.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const ITEMS: &str = r#"{
	[9001] = "1 20 15 2 4 3 str5 sta3 armor150",
	[9002] = "1 25 20 2 4 3 str10 sta4 armor170",
	[9005] = "1 35 30 2 4 4 str8 sta8 armor300",
	[9008] = "1 20 15 2 4 3 cls2 str10 sta4 armor170",
	[9050] = "13 20 15 2 2 0 str4 dmin20 dmax30 speed2000",
	[9051] = "17 20 15 2 2 6 str6 dmin35 dmax55 speed3200",
	[9052] = "13 20 15 2 2 13 str5 dmin22 dmax32 speed2000",
	[9060] = "1 25 20 2 4 1 int8 sta4 skill202 skillRank175",
}"#;

struct Opts {
	class: &'static str,
	class_id: i32,
	level: i32,
	saved: Option<String>,
}

impl Default for Opts {
	fn default() -> Self {
		Self { class: "WARRIOR", class_id: 1, level: 30, saved: None }
	}
}

fn run_with(script: &str, o: Opts) -> Vec<Value> {
	let before = format!(
		r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "{class}", "{class}", {cid}, {level}
w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde""#,
		class = o.class,
		cid = o.class_id,
		level = o.level
	);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before,
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml"])],
		saved: o.saved.map(|s| ("Polestar".to_string(), s)).into_iter().collect(),
		login: true,
		script: ["G = Polestar.Gear\nPolestar.ItemDB.Register({ schema = 1, build = \"test\" }, ", ITEMS, ")\n", script].concat(),
	})
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, Opts::default())
}

#[test]
fn itemdb_parses_header_fields_stat_tokens_weapon_dps_class_mask_unique_mp5_and_profession_skill() {
	let out = run(r#"
		Polestar.ItemDB.Register({ schema = 1, build = "test" }, {
			[9901] = "17 30 25 3 2 1 cls1 uniq1 str10 agi5 mpr4 dmin40 dmax60 speed2500 skill202 skillRank175",
		})
		local r = Polestar.ItemDB.Get(9901)
		emit({ inv = r.inv, ilvl = r.ilvl, req = r.req, quality = r.quality, class = r.class, subclass = r.subclass,
			allow = r.allow, unique = r.unique, skill = r.skill, skillRank = r.skillRank,
			str = r.stats.str, agi = r.stats.agi, mp5 = r.stats.mp5, dps = r.stats.dps })
	"#);
	assert_eq!(
		out[0],
		json!({ "inv": 17, "ilvl": 30, "req": 25, "quality": 3, "class": 2, "subclass": 1,
			"allow": 1, "unique": true, "skill": 202, "skillRank": 175,
			"str": 10, "agi": 5, "mp5": 4, "dps": 20 })
	);
}

#[test]
fn usability_checks_armor_plate_at_40_class_mask_weapon_skills_and_profession_rank() {
	let out = run(r#"
		local function use(link) local ok, why, lv = G.Usability(G.GetItemInfo(link)); return { ok, why or false, lv } end
		local plate = use("item:9005")
		local paladinOnly = use("item:9008")
		-- Learn one weapon skill so skill checks engage; 1H Axes (44) is NOT learned yet.
		w.learnSkill(43, "Swords", 100, 150)
		G.Invalidate("skills")
		local noAxe = use("item:9050")
		local noEng = use("item:9060")
		w.learnSkill(44, "Axes", 1, 150)
		w.learnSkill(202, "Engineering", 175, 225)
		G.Invalidate("skills")
		local withAxe = use("item:9050")
		local withEng = use("item:9060")
		emit({ plate = plate, paladinOnly = paladinOnly, noAxe = noAxe, noEng = noEng, withAxe = withAxe, withEng = withEng })
	"#);
	assert_eq!(out[0]["plate"], json!([true, false, 40]), "plate usable at level 40 for Warrior");
	assert_eq!(out[0]["paladinOnly"], json!([false, "class", 15]));
	assert_eq!(out[0]["noAxe"], json!([false, "skill", 15]));
	assert_eq!(out[0]["noEng"], json!([false, "profession", 20]));
	assert_eq!(out[0]["withAxe"], json!([true, false, 15]));
	assert_eq!(out[0]["withEng"], json!([true, false, 20]));
}

#[test]
fn druid_can_use_polearms_2855_and_rogue_can_use_1h_axes_and_fist_weapons_2309() {
	let druid = run_with(
		r#"
		local function use(link) local ok, why, lv = G.Usability(G.GetItemInfo(link)); return { ok, why or false, lv } end
		w.learnSkill(136, "Staves", 100, 150)
		G.Invalidate("skills")
		local before = use("item:9051")
		w.learnSkill(229, "Polearms", 1, 150)
		G.Invalidate("skills")
		local after = use("item:9051")
		emit({ before = before, after = after })
	"#,
		Opts { class: "DRUID", class_id: 11, level: 30, saved: None },
	);
	assert_eq!(druid[0]["before"], json!([false, "skill", 15]));
	assert_eq!(druid[0]["after"], json!([true, false, 15]));

	let rogue = run_with(
		r#"
		local function use(link) local ok, why, lv = G.Usability(G.GetItemInfo(link)); return { ok, why or false, lv } end
		w.learnSkill(173, "Daggers", 100, 150)
		G.Invalidate("skills")
		local axeBefore = use("item:9050")
		local fistBefore = use("item:9052")
		w.learnSkill(44, "Axes", 1, 150)
		w.learnSpell(15590) -- Fist Weapons passive
		G.Invalidate("skills")
		local axeAfter = use("item:9050")
		local fistAfter = use("item:9052")
		emit({ axeBefore = axeBefore, fistBefore = fistBefore, axeAfter = axeAfter, fistAfter = fistAfter })
	"#,
		Opts { class: "ROGUE", class_id: 4, level: 30, saved: None },
	);
	assert_eq!(rogue[0]["axeBefore"], json!([false, "skill", 15]));
	assert_eq!(rogue[0]["fistBefore"], json!([false, "skill", 15]));
	assert_eq!(rogue[0]["axeAfter"], json!([true, false, 15]));
	assert_eq!(rogue[0]["fistAfter"], json!([true, false, 15]));
}

#[test]
fn without_flbis_vendor_sell_price_works_no_errors_and_old_045_saved_variables_load_cleanly() {
	let old_saved = r#"
		PolestarDB = {
			schema = 1,
			settings = {
				gear = {
					enabled = true,
					useBags = false,
					spec = { WARRIOR = "fury", MAGE = "custom:1" },
					mode = { WARRIOR = "questing" },
					minUpgrade = 2,
				},
			},
			gearScales = { WARRIOR = { { id = 1, name = "OldPawn", weights = { str = 2 } } } },
			gearAdjust = { WARRIOR = { arms = { sta = { x = 1.5 } } } },
		}
	"#;
	let out = run_with(
		r#"
		g.equip(1, "item:9001")
		g.defineItem("item:9002", { equipLoc = "INVTYPE_HEAD", classID = 4, subclassID = 3, minLevel = 20, sellPrice = 1200 })
		g.defineItem("item:9005", { equipLoc = "INVTYPE_HEAD", classID = 4, subclassID = 4, minLevel = 30, sellPrice = 3500 })
		local list, pick, best, pending, byValue = G.RankChoices({ "item:9002", "item:9005" })
		SlashCmdList.POLESTAR("gear")
		local printed = stub.messages[#stub.messages] or ""
		Polestar.SetLiteMode(true)
		local lite = G.IsEnabled()
		Polestar.SetLiteMode(false)
		emit({
			enabled = G.IsEnabled(),
			lite = lite,
			minUp = Polestar.Get("gear.minUpgrade"),
			compare = G.CompareToEquipped("item:9002") or false,
			score = G.ScoreItem("item:9002") or false,
			up = (G.IsUpgrade("item:9002")),
			empty = G.FillsEmptySlot("item:9002"),
			spec = G.GetSpec() or false,
			scoredFor = G.ScoredFor() or false,
			tips = #G.TooltipLines("item:9002"),
			pick = pick,
			best = best or false,
			pending = pending,
			byValue = byValue,
			recommends = printed:find("ForeverLevelingBiS", 1, true) ~= nil and printed:find("Polesim", 1, true) ~= nil,
		})
	"#,
		Opts { saved: Some(old_saved.to_string()), ..Default::default() },
	);
	assert_eq!(
		out[0],
		json!({
			"enabled": true,
			"lite": false,
			"minUp": 2,
			"compare": false,
			"score": false,
			"up": false,
			"empty": false,
			"spec": false,
			"scoredFor": false,
			"tips": 0,
			"pick": 2,
			"best": false,
			"pending": false,
			"byValue": true,
			"recommends": true,
		})
	);
}

#[test]
fn options_gear_section_shows_live_status_note_for_flbis_absent_connected_or_disabled() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_ui.lua"],
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: r#"
			Polestar.UI.LoadOptions()
			local O = Polestar.UI.Options
			local function gearNote()
				Polestar.UI.ShowOptions("questing")
				O.Select("questing", "Rewards & gear")
				local v = O.view
				for _, card in ipairs(v and v.cards or {}) do
					if card:IsShown() and card.psName == "Gear advice" then
						local n = rawget(card, "SectionNote")
						return n and n:IsShown() and n:GetText() or false
					end
				end
				return false
			end
			local absent = gearNote()
			ForeverLevelingBiS_API = { version = 2, OnChanged = function() end, GetGain = function() return nil end }
			Polestar.Gear.Invalidate("flbis")
			O.Select("guide")
			local connected = gearNote()
			Polestar.Set("gear.useFlbis", false)
			local disabled = gearNote()
			emit({ absent = absent, connected = connected, disabled = disabled })
		"#
		.into(),
		..Default::default()
	});
	assert_eq!(out[0]["absent"], "For stat weights and gear upgrade advice, install ForeverLevelingBiS (or Polesim) — Polestar connects to ForeverLevelingBiS automatically.");
	assert_eq!(out[0]["connected"], "ForeverLevelingBiS is installed and connected automatically.");
	assert_eq!(out[0]["disabled"], "ForeverLevelingBiS is installed. Turn on Use Forever Leveling BiS below to connect it.");
}

#[test]
fn a_miscellaneous_weapon_is_a_profession_tool_never_an_upgrade_even_with_more_dps() {
	let out = run_with(
		r#"
		ForeverLevelingBiS_API = {
			version = 2,
			OnChanged = function() end,
			ScoreItem = function() return 50 end,
			GetGain = function() return 25 end,
		}
		Polestar.ItemDB.Register(nil, {
			[2092] = "13 2 1 1 2 15 dmin1 dmax3 speed1600",
			[7005] = "13 4 1 1 2 14 dmin2 dmax4 speed1600",
		})
		g.defineItem("item:2092", { equipLoc = "INVTYPE_WEAPON", classID = 2, subclassID = 15, minLevel = 1 })
		g.defineItem("item:7005", { equipLoc = "INVTYPE_WEAPON", classID = 2, subclassID = 14, minLevel = 1 })
		g.equip(16, "item:2092")
		local r = G.CompareToEquipped("item:7005")
		emit({ up = (G.IsUpgrade("item:7005")), usable = r.usable, reason = r.reason, scored = G.ScoreItem("item:7005") ~= nil })
		emit(g.showTooltip(GameTooltip, "item:7005"))
	"#,
		Opts { class: "ROGUE", class_id: 4, level: 2, saved: None },
	);
	assert_eq!(out[0], json!({ "up": false, "usable": false, "scored": false }));
	assert!(!out[1].to_string().contains("Polestar"), "no gear line on a tool's tooltip: {}", out[1]);
}

#[test]
fn tooltip_line_none_on_gear_a_quest_in_the_log_hands_over_back_when_the_quest_leaves_the_log_issue_5269() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "WARRIOR", "Warrior", 1, 30
w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde"
local function idOf(item) return type(item) == "number" and item or tonumber(tostring(item):match("item:(%d+)")) end
local scores = { [9001] = 80, [9002] = 100, [5387] = 15 }
ForeverLevelingBiS_API = {
	version = 2,
	OnChanged = function() end,
	ScoreItem = function(item) return scores[idOf(item)] end,
	GetGain = function(item)
		local id = idOf(item)
		if id == 5387 then return 15 end
		if id == 9002 then return 20 end
	end,
}"#
		.into(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Quests/QuestDB.lua", "Gear/Gear.xml"])],
		login: true,
		script: [
			"G = Polestar.Gear\nPolestar.ItemDB.Register({ schema = 1, build = \"test\" }, ",
			ITEMS,
			")\n",
			r#"
		Polestar.ItemDB.Register(nil, { [5387] = "16 20 0 2 4 1 sta3 armor17 uniq1" })
		local Q = Polestar.QuestDB
		g.equip(1, "item:9001")
		w.accept(993); w.accept(9100)
		emit(g.showTooltip(GameTooltip, "item:5387"))
		Q.SetMeta({})
		Q.AddChunk("quests", 993, 993, "\n993\t'A Lost Master;20;10;77;;1;3693;3692;;986;;;1439;;;;;1;5387\n")
		Q.AddChunk("quests", 9100, 9100, "\n9100\t'Helm Wanted;20;10;77;;1;3693;3693;;;;{2,9002,1;1439\n")
		Polestar.Fire("QUESTDB_LOADED")
		emit({ Q.HandsOver(993, 5387), Q.HandsOver(9100, 9002), Q.Asks(9100, 9002) })
		emit(g.showTooltip(GameTooltip, "item:5387"))
		emit(g.showTooltip(GameTooltip, "item:9002"))
		w.abandon(993)
		emit(g.showTooltip(GameTooltip, "item:5387"))
	"#,
		]
		.concat(),
		..Default::default()
	});
	let scored = "Scored by Forever Leveling BiS";
	assert_eq!(out[0], json!(["Polestar | +15.0 upgrade (empty slot)", scored]), "before the quest database loads, the line is as before");
	assert_eq!(out[1], json!([true, false, true]), "the shipped record hands over the cloak; the test quest only asks for the helm");
	assert_eq!(out[2], json!({}), "the cloak A Lost Master hands over, while it is in the log: no line");
	assert_eq!(out[3], json!(["Polestar | +20.0 (+25%) upgrade · Head", scored]), "the helm a quest in the log only asks for keeps its line");
	assert_eq!(out[4], json!(["Polestar | +15.0 upgrade (empty slot)", scored]), "A Lost Master abandoned: the line is back");
}

#[test]
fn trainer_recipe_tooltip_shows_upgrade_information_for_the_crafted_item_issue_5145() {
	let out = run(
		r#"
		g.equip(1, "item:9001")
		local links = { [1] = "item:9002", [2] = nil }
		GetTrainerServiceItemLink = function(i) return links[i] end
		local function show(i)
			GameTooltip:ClearLines()
			Polestar.Hooks.OnTrainerTooltip(GameTooltip, i)
			local copy = {}
			for k, v in ipairs(GameTooltip.lines) do copy[k] = v end
			return copy
		end
		local up = show(1)
		local nonItem = show(2)
		-- Codex spell fallback when GetTrainerServiceItemLink returns nil.
		GameTooltip.GetSpell = function() return "Fine Helm", 50001 end
		Polestar.Codex = { IsLoaded = function() return true end, Spell = function(id) return id == 50001 and { item = 9002 } or nil end }
		local fallback = show(2)
		-- Respects Polestar.SetHidden(true).
		Polestar.SetHidden(true)
		local hidden = show(1)
		Polestar.SetHidden(false)
		emit({ up = up, nonItem = nonItem, fallback = fallback, hidden = hidden })
	"#,
		Opts::default(),
	);
	let scored = "Scored for Arms until you spend talent points";
	assert_eq!(out[0]["up"], json!(["Polestar | +56% upgrade · Head", scored]), "trainer recipe shows crafted item upgrade");
	assert_eq!(out[0]["nonItem"], json!({}), "non-item trainer service adds nothing");
	assert_eq!(out[0]["fallback"], json!(["Polestar | +56% upgrade · Head", scored]), "Codex.Spell fallback resolves crafted item");
	assert_eq!(out[0]["hidden"], json!({}), "hidden Polestar adds no trainer tooltip lines");
}
