//! The Dungeons section of the hub (addon/Polestar/UI/Dungeons.lua) over the real Dungeons runtime and the
//! synthetic Codex pack of tests/fixtures/codex/dungeons.json (Wailing Caverns with its quests and bosses, the
//! Deadmines, a Forever dungeon with nothing known), against the fake Engine of tests/lua/stub_ui.lua. The
//! character: a level 20 Tauren.

use forge_addontest::codex::{fixture, write_codex_pack, CodexOpts, CodexPack};
use forge_addontest::tmp::TempDir;
use forge_addontest::{emitted, is_match, text, Addon, RunAddon};
use forge_data::codex::client::{Corpse, InstanceMap};
use forge_data::codex::journal::{build_journal, emit_journal, Codex, JournalInputs};
use forge_guide::js::{parse_json, V};
use serde_json::{json, Value};

const FILES: [&str; 6] = ["Core/Core.xml", "Theme/Theme.xml", "Gear/Gear.xml", "Lookup/Lookup.xml", "Dungeons/Dungeons.xml", "UI/UI.xml"];

fn v(x: &Value) -> V {
	if x.is_null() {
		V::obj()
	} else {
		parse_json(&x.to_string()).unwrap()
	}
}

fn instance_map(m: &Value) -> InstanceMap {
	let list = |k: &str| m[k].as_array().map(|a| a.iter().filter_map(Value::as_f64).collect()).unwrap_or_default();
	InstanceMap {
		id: m["id"].as_f64().unwrap(),
		name: m["name"].as_str().unwrap_or("").to_string(),
		raid: m["raid"].as_bool().unwrap_or(false),
		players: m["players"].as_f64(),
		area: m["area"].as_f64(),
		areas: list("areas"),
		inner: list("inner"),
		zones: list("zones"),
		corpse: m["corpse"].as_object().map(|c| Corpse { c: c["c"].as_f64().unwrap(), x: c["x"].as_f64().unwrap(), y: c["y"].as_f64().unwrap() }),
		finder: m["finder"].as_object().map(|f| forge_data::codex::client::Finder {
			min: f["min"].as_f64().unwrap_or(0.0),
			max: f["max"].as_f64().unwrap_or(0.0),
			players: f["players"].as_f64().unwrap_or(5.0),
			players_max: f.get("playersMax").and_then(Value::as_f64).or(f["players"].as_f64()).unwrap_or(5.0),
		}),
	}
}

/// The fixture's Codex as a pack, with its Dungeons journal (`buildJournal(fixture.inputs, fixture.codex)`).
pub(crate) fn pack() -> CodexPack {
	let f = fixture("dungeons.json");
	pack_of(&f["codex"], &f["inputs"])
}

/// A Codex and its journal inputs as a pack, with its Dungeons journal.
fn pack_of(codex: &Value, inputs: &Value) -> CodexPack {
	let maps: Vec<InstanceMap> = inputs["client"]["instanceMaps"].as_array().map(|a| a.iter().map(instance_map).collect()).unwrap_or_default();
	let fv = &inputs["forever"];
	let (frames, quests, objects, zones, dungeons) = (v(&fv["mapFrames"]["forever"]), v(&fv["quests"]), v(&fv["objects"]), v(&fv["zones"]), v(&fv["dungeons"]));
	let attunements = v(&inputs["attunementTable"]);
	let c = Codex {
		instances: v(&codex["instances"]),
		quests: v(&codex["quests"]),
		npcs: v(&codex["npcs"]),
		items: v(&codex["items"]),
		objects: v(&codex["objects"]),
		factions: v(&codex["factions"]),
		zones: v(&codex["zones"]),
	};
	let (journal, _) = build_journal(
		&JournalInputs {
			maps: &maps,
			frames: &frames,
			fv_quests: &quests,
			fv_objects: &objects,
			fv_zones: &zones,
			fv_dungeons: &dungeons,
			journal_quests: &[],
			attunement_table: &attunements,
			store_xp: &Default::default(),
			recorded_dungeons: &v(&inputs["recordedDungeons"]),
			levels_table: &v(&inputs["levelsTable"]),
		},
		&c,
	);
	write_codex_pack(codex, &CodexOpts { extra_files: vec![("Dungeons1.lua".into(), emit_journal(&journal))], ..Default::default() })
}

const SETUP: &str = r#"uistub.player.level, uistub.player.race, uistub.player.class, uistub.player.faction = 20, "Tauren", "DRUID", "Horde"
OpenWorldMap = function(map) uistub.worldMap = map end
local done, log = { [1490] = true }, { [914] = true }
Polestar.Compat.IsQuestCompleted = function(id) return done[id] or false end
Polestar.Compat.IsOnQuest = function(id) return log[id] or false end
Polestar.Compat.IsQuestReadyForTurnIn = function() return false end
local DS, P = Polestar.UI.DungeonsSection, Polestar.UI.Picker
local function navs()
	local out = {}
	for _, b in ipairs(PolestarPicker.navButtons) do
		if b:IsShown() then out[#out + 1] = { b.psKey, b.Label:GetText(), b.Count:IsShown() and b.Count:GetText() or "" } end
	end
	return out
end
local function cardNames()
	local out = {}
	for _, c in ipairs(DS.cards) do if c:IsShown() then out[#out + 1] = c.Name:GetText() end end
	return out
end
local function tabs()
	local out = {}
	for _, t in ipairs(PolestarPicker.tabButtons) do if t:IsShown() then out[#out + 1] = t.Label:GetText() end end
	return out
end
local function segs()
	local _, _, _, s = DS.Frames()
	local out = {}
	for _, b in ipairs(s) do out[#out + 1] = { b.psKey, b:IsShown(), b.Selected:IsShown() } end
	return out
end
local function block(id)
	for _, b in ipairs(DS.blocks) do if b:IsShown() and b.psQuest == id then return b end end
end
local function expanded(id)
	DS.ShowQuest(id)
	return block(id)
end
local function shownTexts(pool, field)
	local out = {}
	for _, r in ipairs(pool) do if r:IsShown() then out[#out + 1] = r[field]:GetText() end end
	return out
end
-- The shown chain rows, tiles or chips of every drawn quest block.
local function kids(field)
	local out = {}
	for _, b in ipairs(DS.blocks) do
		if b:IsShown() and b.Details:IsShown() then for _, k in ipairs(b[field]) do if k:IsShown() then out[#out + 1] = k end end end
	end
	return out
end
local function chipTexts()
	local out = {}
	for _, c in ipairs(kids("Chips")) do out[#out + 1] = c.Text:GetText() end
	return out
end
local function plain(s) return (s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") end
"#;

fn run_with(script: &str, with_pack: bool) -> Vec<Value> {
	run_pack(script, with_pack.then(pack))
}

fn run_pack(script: &str, pack: Option<CodexPack>) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: pack.as_ref().map(|p| p.stub_lua.clone()).unwrap_or_default(),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: format!("uistub.install()\nstub.login()\n{SETUP}\n{script}"),
		..Default::default()
	})
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, true)
}

fn strs(v: &Value) -> Vec<String> {
	v.as_array().unwrap_or(&Vec::new()).iter().map(|x| x.as_str().unwrap_or("").to_string()).collect()
}

#[test]
fn show_dungeon_nil_opens_the_hub_at_home_level_bands_in_the_sidebar_the_dungeons_for_your_level_as_cards_the_faction_filter_yours_first() {
	let out = run(r#"
		Polestar.Dungeons.Open()
		emit({ section = P.Section(), navs = navs(), cards = cardNames(), segs = segs(), title = PolestarPicker.Title:GetText(),
			sub = PolestarPicker.Subtitle:GetText(), tabRow = PolestarPicker.TabRow:IsShown(), shown = DS.Shown(),
			stats = DS.cards[1].Stats:GetText(), chip = DS.cards[1].Yours:IsShown() })"#);
	let out = &out[0];
	assert_eq!(out["section"], "Dungeons");
	assert_eq!(
		out["navs"],
		json!([
			["level", "For your level", "1"],
			["all", "All dungeons", "3"],
			["10", "10\u{2013}20", "2"],
			["20", "20\u{2013}30", ""],
			["30", "30\u{2013}40", ""],
			["40", "40\u{2013}50", ""],
			["50", "50\u{2013}60", "1"],
		])
	);
	assert_eq!(out["cards"], json!(["Wailing Caverns"]), "the Deadmines (Alliance quests only) is not a Horde dungeon for your level");
	assert_eq!(out["segs"], json!([["Horde", true, true], ["Alliance", true, false], ["All", true, false]]));
	assert_eq!(out["title"], "For your level");
	assert!(is_match(out["sub"].as_str().unwrap(), r"^Level 20 .+ 1 dungeon to run now$"), "{}", out["sub"]);
	assert_eq!(out["tabRow"], true, "the tab row stays for the faction filter");
	assert_eq!(out["shown"]["band"], "level");
	assert_eq!(out["stats"], "17\u{2013}24  \u{b7}  best at 19  \u{b7}  The Barrens  \u{b7}  4 quests");
	assert_eq!(out["chip"], false, "no \"Your level\" chip where every card is");
}

// Fitz, 2026-11-08 (a level 13 Horde Warlock saw the Ruins of Lordaeron, 15-22, and The Hall of Thanes, in
// Ironforge, under "For your level"): a dungeon is for your level from its recommended start. Fitz, 2026-11-14:
// a city dungeon (its way in inside a capital, or under it: the Ruins of Lordaeron, the Undercity's) is its
// faction's only, so never under the other faction's filter, nor under All for a player of the other faction
// (SETUP's player is a Horde Tauren).
#[test]
fn for_your_level_starts_at_the_recommended_level_and_leaves_out_dungeons_inside_the_other_factions_capital() {
	let f = fixture("dungeons.json");
	let mut codex = f["codex"].clone();
	let forever = |key: &str, name: &str, levels: [i64; 3]| json!({ "key": key, "name": name, "kind": "dungeon", "forever": true, "areaId": null, "map": null, "entrance": null, "levels": levels, "bosses": [] });
	codex["instances"]["ruins-of-lordaeron"] = forever("ruins-of-lordaeron", "Ruins of Lordaeron", [10, 15, 22]);
	codex["instances"]["the-hall-of-thanes"] = forever("the-hall-of-thanes", "The Hall of Thanes", [10, 13, 16]);
	codex["instances"]["ragefire-chasm"] = forever("ragefire-chasm", "Ragefire Chasm", [10, 13, 16]);
	let out = run_pack(
		r#"
		local function at(level, f)
			uistub.player.level = level
			Polestar.Dungeons.Open()
			DS.SetFaction(f)
			DS.SetBand("level")
			local keep = { ["Ruins of Lordaeron"] = true, ["The Hall of Thanes"] = true, ["Ragefire Chasm"] = true }
			local out = {}
			for _, n in ipairs(cardNames()) do if keep[n] then out[#out + 1] = n end end
			table.sort(out)
			return out
		end
		emit({ h12 = at(12, "Horde"), h13 = at(13, "Horde"), h14 = at(14, "Horde"), h15 = at(15, "Horde"), h22 = at(22, "Horde"),
			a13 = at(13, "Alliance"), a15 = at(15, "Alliance"), all13 = at(13, "All") })"#,
		Some(pack_of(&codex, &f["inputs"])),
	);
	let out = &out[0];
	assert_eq!(out["h12"], json!({}), "not below the recommended start");
	assert_eq!(out["h13"], json!(["Ragefire Chasm"]), "not the Ruins (15-22) at 13; not The Hall of Thanes (Ironforge) for the Horde");
	assert_eq!(out["h14"], json!(["Ragefire Chasm"]), "the Ruins from 15, not 14");
	assert_eq!(out["h15"], json!(["Ragefire Chasm", "Ruins of Lordaeron"]));
	assert_eq!(out["h22"], json!(["Ruins of Lordaeron"]));
	assert_eq!(out["a13"], json!(["The Hall of Thanes"]), "not Ragefire Chasm (Orgrimmar) for the Alliance");
	assert_eq!(out["a15"], json!(["The Hall of Thanes"]), "not the Ruins of Lordaeron (the Undercity's) for the Alliance");
	assert_eq!(out["all13"], json!(["Ragefire Chasm"]), "All: never the Horde player's other faction's city dungeon (The Hall of Thanes)");
}

// A player asked why Uldaman (35-47) showed under "For your level" at 35, where most of it suits ~42. It still
// shows inside its range, but the cards go by closeness to where each suits best (Dungeons.BestAt), the ones the
// player is 4+ levels under come after the ones that fit and say "Tough at your level" (a calm chip, not the
// warning colour), and each card and page says "best at N" after the range.
#[test]
fn for_your_level_sorts_by_closeness_to_best_at_and_marks_dungeons_4_levels_under_it_tough_uldaman_at_35_vs_42() {
	let out = run(r#"
		Polestar.Dungeons.Load()
		local function bosses(list)
			local t = {}
			for i, l in ipairs(list) do t[i] = string.format("{order=%d,name=%q,level=%d}", i, "Boss " .. i, l) end
			return "return {bosses={" .. table.concat(t, ",") .. "}}"
		end
		Polestar.Dungeons.Register("dungeon", {
			uldaman = { name = "Uldaman", kind = "dungeon", minLevel = 35, maxLevel = 47, players = 10, zoneName = "Badlands" },
			["scarlet-monastery"] = { name = "Scarlet Monastery", kind = "dungeon", minLevel = 30, maxLevel = 42, players = 10, zoneName = "Tirisfal Glades" },
			["razorfen-downs"] = { name = "Razorfen Downs", kind = "dungeon", minLevel = 35, maxLevel = 41, players = 10, zoneName = "The Barrens" },
		}, {
			uldaman = bosses({ 40, 42, 44, 44, 45, 46, 47 }),
			["scarlet-monastery"] = bosses({ 32, 35, 37, 40, 42 }),
			["razorfen-downs"] = bosses({ 39, 40, 40, 41 }),
		})
		local function at(level)
			uistub.player.level = level
			Polestar.Dungeons.Open()
			DS.SetFaction("All")
			DS.SetBand("level")
			local out = {}
			for _, c in ipairs(DS.cards) do
				if c:IsShown() then
					out[#out + 1] = { c.Name:GetText(), c.Yours:IsShown() and c.Yours.Text:GetText() or false, c.Stats:GetText() }
				end
			end
			return out
		end
		local at35, at42 = at(35), at(42)
		DS.SetBand("all")
		local chips = {}
		for _, c in ipairs(DS.cards) do
			if c:IsShown() and c.Yours:IsShown() then chips[c.Name:GetText()] = c.Yours.Text:GetText() end
		end
		uistub.player.level = 35
		DS.SetBand("all")
		local tough = {}
		for _, c in ipairs(DS.cards) do
			if c:IsShown() and c.Name:GetText() == "Uldaman" then tough = { c.Yours:IsShown(), c.Yours.Text:GetText() } end
		end
		Polestar.Dungeons.Open("uldaman")
		local _, _, pg = DS.Frames()
		emit({ at35 = at35, at42 = at42, chips = chips, tough = tough, sub = pg.Sub:GetText() })"#);
	let out = &out[0];
	let names = |v: &Value| v.as_array().unwrap().iter().map(|c| c[0].as_str().unwrap().to_string()).collect::<Vec<_>>();
	assert_eq!(names(&out["at35"]), ["Scarlet Monastery", "Razorfen Downs", "Uldaman"], "at 35 the Monastery (best at 36) fits; Razorfen Downs (39) and Uldaman (43) are tough, nearest first");
	assert_eq!(out["at35"][0][1], false, "no chip on a card that fits under For your level");
	assert_eq!(out["at35"][1][1], "Tough at your level");
	assert_eq!(out["at35"][2][1], "Tough at your level");
	assert_eq!(out["at35"][2][2], "35\u{2013}47  \u{b7}  best at 43  \u{b7}  Badlands\nNo quests known", "the chip leaves less room: the facts break between two");
	assert_eq!(names(&out["at42"]), ["Uldaman", "Scarlet Monastery"], "at 42 Uldaman (best at 43) comes first; Razorfen Downs (35-41) is behind you");
	assert_eq!(out["at42"][0][1], false, "not tough at 42");
	assert_eq!(out["at42"][1][1], false, "6 over best at is no reason to warn");
	assert_eq!(out["chips"]["Uldaman"], "Your level", "under All at 42: the usual chip");
	assert_eq!(out["tough"], json!([true, "Tough at your level"]), "under All at 35 the chip says it is tough");
	assert!(out["sub"].as_str().unwrap().starts_with("Levels 35\u{2013}47  \u{b7}  best at 43  \u{b7}  Badlands"), "{}", out["sub"]);
}

#[test]
fn home_all_dungeons_groups_by_band_the_faction_filter_changes_the_counts_search_narrows_and_enter_opens_the_first() {
	let out = run(r#"
		Polestar.Dungeons.Open()
		DS.SetBand("all")
		local deadmines = DS.cards[1].Stats:GetText()
		local all = { cards = cardNames(), heads = DS.Shown().heads, title = PolestarPicker.Title:GetText(), yours = DS.cards[2].Yours:IsShown(),
			forever = DS.cards[3].Forever:IsShown() }
		DS.SetFaction("All")
		local both = DS.cards[2].Stats:GetText()
		DS.SetFaction("Alliance")
		local alliance = { DS.cards[1].Stats:GetText(), segs() }
		local box = Polestar.UI.Picker.search
		box:SetText("wail"); stub.RunScript(box, "OnTextChanged", true)
		local found = { cards = cardNames(), title = PolestarPicker.Title:GetText(), sub = PolestarPicker.Subtitle:GetText() }
		DS.Enter()
		emit({ deadmines = deadmines, all = all, both = both, alliance = alliance, found = found, page = DS.Page(), tab = DS.Tab() })"#);
	let out = &out[0];
	assert_eq!(out["all"]["cards"], json!(["The Deadmines", "Wailing Caverns", "Blackmaw Hold"]));
	assert!(is_match(out["deadmines"].as_str().unwrap(), "No Horde quests$"), "never \"0 quests\"");
	assert_eq!(out["all"]["heads"], 2);
	assert_eq!(out["all"]["title"], "Dungeons");
	assert_eq!(out["all"]["yours"], true, "your level is marked under All");
	assert_eq!(out["all"]["forever"], true);
	assert!(is_match(out["both"].as_str().unwrap(), "3 Alliance, 4 Horde quests$"), "{}", out["both"]);
	assert!(is_match(out["alliance"][0].as_str().unwrap(), "1 quest$"), "{}", out["alliance"][0]);
	assert_eq!(out["alliance"][1][1], json!(["Alliance", true, true]));
	assert_eq!(out["found"]["cards"], json!(["Wailing Caverns"]));
	assert_eq!(out["found"]["title"], "Search");
	assert_eq!(out["page"], "wailing-caverns");
	assert_eq!(out["tab"], "quests");
}

// #2773 (Liquidor): a search, another section, then Dungeons again. The hub empties its box on the way out without
// telling the section, so Dungeons kept its old search: a blank box over "Search" results, and the sidebar's bands did
// nothing. Dungeons now takes the hub's search whenever it draws, as Rares does.
#[test]
fn a_search_left_for_another_section_is_gone_when_dungeons_shows_again_and_the_bands_work() {
	let out = run(r#"
		Polestar.Dungeons.Open()
		local box = P.search
		box:SetText("test"); stub.RunScript(box, "OnTextChanged", true)
		local searched = PolestarPicker.Title:GetText()
		P.ShowSection("Lookup")
		P.ShowSection("Dungeons")
		local back = { box = box:GetText(), title = PolestarPicker.Title:GetText(), band = DS.Shown().band }
		DS.SetBand("all")
		emit({ searched = searched, back = back, all = { title = PolestarPicker.Title:GetText(), cards = cardNames() } })"#);
	let out = &out[0];
	assert_eq!(out["searched"], "Search");
	assert_eq!(out["back"]["box"], "");
	assert_eq!(out["back"]["title"], "For your level", "an empty box shows the bands, not the old search");
	assert_eq!(out["back"]["band"], "level");
	assert_eq!(out["all"]["title"], "Dungeons", "a band clicked after coming back shows that band");
	assert_eq!(out["all"]["cards"], json!(["The Deadmines", "Wailing Caverns", "Blackmaw Hold"]));
}

// #2776 (Liquidor): while searching, the level bands kept counting every dungeon and a click on one did nothing. They
// now count the matches, as the guide categories do, and a band picked while searching narrows the results to it; a
// new search (or none) lists every match again.
#[test]
fn while_searching_the_bands_count_the_matches_and_a_band_narrows_the_results() {
	let out = run(r#"
		Polestar.Dungeons.Open()
		local box = P.search
		box:SetText("caverns"); stub.RunScript(box, "OnTextChanged", true)
		local found = { navs = navs(), cards = cardNames() }
		DS.SetBand("50")
		local fifty = { cards = #cardNames(), title = PolestarPicker.Title:GetText() }
		DS.SetBand("10")
		local ten = { cards = cardNames(), band = DS.Shown().band }
		box:SetText(""); stub.RunScript(box, "OnTextChanged", true)
		emit({ found = found, fifty = fifty, ten = ten, cleared = { title = PolestarPicker.Title:GetText(), cards = cardNames() } })"#);
	let out = &out[0];
	assert_eq!(
		out["found"]["navs"],
		json!([
			["level", "For your level", "1"],
			["all", "All dungeons", "1"],
			["10", "10\u{2013}20", "1"],
			["20", "20\u{2013}30", ""],
			["30", "30\u{2013}40", ""],
			["40", "40\u{2013}50", ""],
			["50", "50\u{2013}60", ""],
		])
	);
	assert_eq!(out["found"]["cards"], json!(["Wailing Caverns"]));
	assert_eq!(out["fifty"]["cards"], 0, "no match in 50-60");
	assert_eq!(out["fifty"]["title"], "Search");
	assert_eq!(out["ten"]["cards"], json!(["Wailing Caverns"]));
	assert_eq!(out["ten"]["band"], "10");
	assert_eq!(out["cleared"]["title"], "For your level", "the band shown without a search is kept");
	assert_eq!(out["cleared"]["cards"], json!(["Wailing Caverns"]));
}

// A French client whose names pack lands with Home open: the cards take the names Dungeons.List gives from then on.
#[test]
fn home_a_names_pack_landing_late_renames_the_cards() {
	let out = run(r#"
		Polestar.Dungeons.Open()
		DS.SetBand("all")
		local before = cardNames()
		local list = Polestar.Dungeons.List
		Polestar.Dungeons.List = function(...)
			local out = {}
			for i, d in ipairs(list(...)) do
				local c = {}
				for k, v in pairs(d) do c[k] = v end
				if c.name == "Wailing Caverns" then c.name = "Cavernes des Lamentations" end
				out[i] = c
			end
			return out
		end
		Polestar.Fire("NAMES_LOADED")
		emit({ before = before, after = cardNames() })"#);
	assert!(strs(&out[0]["before"]).contains(&"Wailing Caverns".to_string()));
	assert!(strs(&out[0]["after"]).contains(&"Cavernes des Lamentations".to_string()));
}

#[test]
fn a_page_the_painting_header_with_the_name_facts_and_actions_tabs_with_counts_guide_me_and_show_on_map_act() {
	let out = run(r#"
		-- Nothing in the log: the hand-in stays away, so "Show on map" keeps its place among three actions.
		log[914] = nil
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		local head = { pg.Title:GetText(), pg.Sub:GetText(), pg.GoQuiet:IsShown(), pg.MapBtn:IsShown(), pg.Back:IsShown(), pg.Forever:IsShown(),
			PolestarPicker.Title:GetText(), PolestarPicker.Title:GetAlpha(), PolestarPicker.Band:IsShown(), pg.Art:IsShown() }
		local nav = {}
		Polestar.Nav.SetTarget = function(map, x, y, label) nav = { map, x, y, label } return true end
		pg.GoQuiet:Click()
		pg.MapBtn:Click()
		pg.Back:Click()
		emit({ head = head, tabs = (function() DS.Open("wailing-caverns") return tabs() end)(), nav = nav, map = uistub.worldMap,
			back = (function() DS.Home() return { DS.Page() or false, PolestarPicker.Title:GetAlpha(), PolestarPicker.Band:IsShown(), pg:IsShown() } end)() })"#);
	let out = &out[0];
	// The facts break between two facts where the actions leave too little room.
	assert_eq!(
		out["head"],
		json!(["Wailing Caverns", "Levels 17\u{2013}24  \u{b7}  best at 19  \u{b7}  The Barrens\n10 players  \u{b7}  4 bosses", true, true, true, false, "Wailing Caverns", 0, false, true])
	);
	assert_eq!(out["tabs"], json!(["Quests  4", "Attunement", "Bosses  4", "Map"]), "the fixture gives Wailing Caverns an attunement");
	assert_eq!(out["nav"], json!([1413, 46, 36.4, "Wailing Caverns"]));
	assert_eq!(out["map"], 1413);
	assert_eq!(out["back"], json!([false, 1, true, false]));
}

// #1753's pattern: a string hidden by SetAlpha(0) came back on a theme repaint (a UI scale or display size change),
// which sets its colour again, and in the client a string's colour alpha is its alpha. The hub's title and subtitle,
// veiled over a page's zone art, stay veiled through one; back home they show at their colour's alpha.
#[test]
fn a_page_s_veiled_hub_title_stays_veiled_through_a_theme_repaint() {
	let out = run(r#"
		Polestar.Dungeons.Open("wailing-caverns")
		Polestar.Theme.Refresh()
		local t, s = PolestarPicker.Title, PolestarPicker.Subtitle
		local open = { t:GetAlpha(), t.textColor[4], s.textColor[4] }
		DS.Home()
		Polestar.Theme.Refresh()
		emit({ open = open, back = { t:GetAlpha(), t.textColor[4] > 0 } })"#);
	assert_eq!(out[0]["open"], json!([0, 0, 0]), "veiled by alpha and by colour, through the repaint");
	assert_eq!(out[0]["back"], json!([1, true]));
}

// The chip's one number, broken down in its panel by what the character can do about each quest: take and
// hand in now, reach its level first, or do the chain before it; the rows add up to the headline. Left out and
// named: another class's, the other faction's, one closed by a quest taken, the lesser of an exclusive pair.
#[test]
fn the_levels_panel_breaks_the_number_down_ready_level_chain_and_names_what_was_left_out() {
	let out = run(r#"
		uistub.player.level, uistub.player.xp, uistub.player.xpMax = 20, 0, 23200
		local D, C = Polestar.Dungeons, Polestar.Compat
		local function q(id, xp, t)
			t = t or {}
			t.id, t.level, t.rewards = id, 22, { xp = xp }
			t.minLevel = t.minLevel or 18
			return t
		end
		local quests = {
			q(1, 2000),                                  -- ready
			q(2, 1000, { minLevel = 23 }),              -- level
			q(3, 1000, { chain = { 90 } }),             -- chain: 90 not done
			q(4, 5000, { classes = { "WARLOCK" } }),    -- another class
			q(5, 5000, { faction = "A" }),              -- the other faction
			q(6, 5000, { closedBy = { 91 } }),          -- closed: 91 taken
			q(7, 1500, { closedBy = { 8 } }),           -- an exclusive pair: 7 counts (worth more)
			q(8, 500, { closedBy = { 7 } }),
		}
		D.Quests = function(_, side)
			local out = {}
			for _, x in ipairs(quests) do if not side or not x.faction or x.faction == side then out[#out + 1] = x end end
			return out
		end
		D.QuestFor = function(x) if x.classes then return { classes = x.classes }, "class" end end
		C.IsQuestCompleted = function() return false end
		C.IsOnQuest = function(id) return id == 91 end
		local s = D.QuestXP("wailing-caverns", { level = 20, xp = 0, xpMax = 23200, class = "DRUID", faction = "Horde" })
		local rows = {}
		for _, r in ipairs(Polestar.UI.LevelTip.Shares(s)) do rows[#rows + 1] = { r.group, r.n, r.need, r.text } end
		-- The panel: beside other rows, the ready row says where those quests alone leave you.
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		Polestar.UI.LevelTip.Set(pg.XP, s, {})
		pg.XP:GetScript("OnEnter")(pg.XP)
		local t = Polestar.UI.LevelTip.Frame()
		local sub = t.ReadyNow:IsShown() and { t.ReadyNow:GetText(), t.ReadyThen:GetText() } or false
		emit({ xp = s.xp, groups = { s.groups.ready.xp, s.groups.level.xp, s.groups.chain.xp }, left = s.left,
			head = Polestar.UI.LevelTip.Text(s.levels), rows = rows,
			ready = { s.ready.from.level, s.ready.from.xp, s.ready.to.level, s.ready.to.xp }, sub = sub })"#);
	let out = &out[0];
	assert_eq!(out["xp"], 5500);
	assert_eq!(out["groups"], json!([3500, 1000, 1000]));
	assert_eq!(out["left"], json!({ "class": 1, "race": 0, "faction": 1, "closed": 1, "alt": 1 }));
	assert_eq!(out["head"], "+24% of a level");
	assert_eq!(out["rows"], json!([["ready", 2, 18, "+15%"], ["level", 1, 23, "+5%"], ["chain", 1, 18, "+4%"]]), "the rows add up to the headline");
	assert_eq!(out["ready"], json!([20, 0, 20, 3500]), "the ready quests alone, from now: 2,000 + 1,500");
	assert_eq!(out["sub"], json!(["Now: 0% into level 20", "After: 15% into level 20"]));
}

#[test]
fn the_levels_chip_what_the_quests_still_to_do_are_worth_hovering_it_shows_the_xp_a_bar_of_the_levels_it_spans_and_what_was_counted_none_at_60() {
	let out = run(r#"
		-- 19,800 of 23,200 into 20; the page's quests with XP known: 1,600 + 2,350 + 1,900.
		uistub.player.xp, uistub.player.xpMax = 19800, 23200
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		local chip = { pg.XP:IsShown(), pg.XP.Text:GetText() }
		pg.XP:GetScript("OnEnter")(pg.XP)
		local t = Polestar.UI.LevelTip.Frame()
		local cells, marks = 0, {}
		for _, c in ipairs(t.Cells) do if c:IsShown() then cells = cells + 1 end end
		for _, m in ipairs(t.Marks) do if m:IsShown() then marks[#marks + 1] = m:GetText() end end
		local rows = {}
		for i, l in ipairs(t.RowL) do if l:IsShown() then rows[#rows + 1] = { l:GetText(), t.RowR[i]:GetText() } end end
		local tip = { t:IsShown(), t.Head:GetText(), t.Levels:GetText(), t.XP:GetText(), t.Now:GetText(), t.Then:GetText(), t.Notes:GetText(),
			cells, marks, t.Cells[1].Gain:IsShown(), t.Cells[2].Gain:IsShown(), rows, t.ReadyNow:IsShown() and { t.ReadyNow:GetText(), t.ReadyThen:GetText() } or false }
		pg.XP:GetScript("OnLeave")(pg.XP)
		local left = t:IsShown()
		uistub.player.level = 60
		DS.Open("deadmines"); DS.Open("wailing-caverns")
		emit({ chip = chip, tip = tip, left = left, at60 = pg.XP:IsShown() })"#);
	let out = &out[0];
	assert_eq!(out["chip"], json!([true, "+24% of a level"]));
	assert_eq!(
		out["tip"],
		json!([
			true,
			"If you finish the quests here",
			"+24% of a level",
			"5,850 XP",
			"Now: 85% into level 20",
			"After: 9% into level 21",
			"Not counted: 1 with no XP known",
			2,
			["20", "21", "22"],
			true,
			true,
			[["Ready to take and hand in · 3 quests", "+24%"]],
			false,
		])
	);
	assert_eq!(out["left"], false, "leaving the chip hides the panel");
	assert_eq!(out["at60"], false, "at 60 the quests give no XP: no chip");
}

#[test]
fn the_levels_chip_below_the_quests_level_it_says_the_recommended_level_the_panel_says_so_first_and_sums_from_there_quests_only() {
	let out = run(r#"
		uistub.player.level = 10
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		pg.XP:GetScript("OnEnter")(pg.XP)
		local t = Polestar.UI.LevelTip.Frame()
		emit({ chip = pg.XP.Text:GetText(), need = t.Need:GetText(), now = t.Now:GetText(), first = t.Marks[1]:GetText(), notes = t.Notes:GetText() })"#);
	let out = &out[0];
	// Deviate Hides opens at 13, the lowest of the page's quests.
	assert_eq!(out["chip"], "Recommended: level 13");
	assert_eq!(out["need"], "You are level 10. Level 13 is recommended for the quests here; from there:");
	assert_eq!(out["now"], "Start: level 13");
	assert_eq!(out["first"], "13");
	assert!(!is_match(out["notes"].as_str().unwrap_or(""), "kills"), "a dungeon page counts its quests only");
}

#[test]
fn a_quest_with_a_chain_still_to_do_a_chip_after_its_rewards_says_what_the_quest_and_its_chain_are_worth_with_the_levels_panel_on_hover() {
	let out = run(r#"
		-- Nara Wildmane (650 XP) comes before Leaders of the Fang (2,350 XP).
		done[1490] = nil
		Polestar.Dungeons.Open("wailing-caverns")
		local b = expanded(914)
		local c = b.ChainXP
		c:GetScript("OnEnter")(c)
		local t = Polestar.UI.LevelTip.Frame()
		emit({ shown = c:IsShown(), text = c.Text:GetText(), head = t.Head:GetText(), xp = t.XP:GetText(), notes = t.Notes:GetText(),
			after = select(4, c:GetPoint(1)) > select(4, b.Chips[1]:GetPoint(1)), own = b.Chips[1].Text:GetText(),
			plain = block(1486).ChainXP:IsShown() })
		c:GetScript("OnLeave")(c)
		done[1490] = true
		DS.Open("deadmines"); DS.Open("wailing-caverns")
		emit(expanded(914).ChainXP:IsShown())"#);
	let (open, done) = (&out[0], &out[1]);
	assert_eq!(open["shown"], true);
	assert_eq!(open["text"], "3,000 XP with its chain");
	assert_eq!(open["own"], "2,350 XP", "the quest's own XP chip stays");
	assert_eq!(open["after"], true, "after the reward chips");
	assert_eq!(open["head"], "If you finish this quest and the chain before it");
	assert_eq!(open["xp"], "3,000 XP");
	assert_eq!(open["notes"], "2 quests for you, not done yet.");
	assert_eq!(open["plain"], false, "a quest with no chain has none");
	assert_eq!(*done, json!(false), "the chain done: the quest's own XP says it all");
}

#[test]
fn hovering_a_quest_in_a_chain_shows_its_levels_state_objective_start_and_end_rewards_and_its_xp_at_your_level_when_that_is_less() {
	let out = run(r#"
		local function hover()
			local r = expanded(914).Chains[1]
			r:GetScript("OnEnter")(r)
			local lines = {}
			for i, l in ipairs(GameTooltip.lines) do lines[i] = plain(l) end
			return { owner = GameTooltip:GetOwner() == r, lines = lines }
		end
		Polestar.Dungeons.Open("wailing-caverns")
		emit(hover())
		uistub.player.level = 27
		DS.Open("deadmines"); DS.Open("wailing-caverns")
		emit(hover())"#);
	let (at20, at27) = (&out[0], &out[1]);
	assert_eq!(at20["owner"], true, "the tooltip is the row's");
	let text = strs(&at20["lines"]).join("\n");
	assert!(is_match(&text, "^Nara Wildmane"), "{text}");
	assert!(is_match(&text, "Level 20 {2}\u{b7} {2}Requires level 16"), "{text}");
	assert!(is_match(&text, "\nDone\n"), "this character has done it");
	assert!(is_match(&text, r"Starts \| "), "{text}");
	assert!(is_match(&text, r"Rewards \| 650 XP"), "{text}");
	assert!(!is_match(&text, "at your level"), "at 20 the level 20 quest gives its full XP");
	// At 27 the level 20 quest is 7 below: 60%.
	assert!(is_match(&strs(&at27["lines"]).join("\n"), "390 XP at your level"));
}

#[test]
fn a_page_with_quests_to_pick_up_pick_up_the_quests_is_the_primary_action_the_entrance_second_with_none_left_nothing_to_pick_up_says_why() {
	let out = run(r#"
		local printed = {}
		Polestar.Print = function(...) printed[#printed + 1] = table.concat({ ... }, " ") end
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		local function shown(b) return b:IsShown() and b.Label:GetText() or false end
		-- Right to left: the first shown button holds the band's corner.
		local function corner() for _, b in ipairs({ pg.Pickup, pg.Go, pg.PickupNone, pg.GoQuiet, pg.MapBtn }) do
			if b:IsShown() then local p = { b:GetPoint(1) } if p[1] == "BOTTOMRIGHT" then return b.Label:GetText() end end end end
		emit({ pickup = shown(pg.Pickup), go = shown(pg.Go), quiet = shown(pg.GoQuiet), none = shown(pg.PickupNone), corner = corner(),
			tip = { pg.Pickup.psTip, pg.Pickup.psTipLines } })
		done[1486], done[959] = true, true
		-- The key is owned too (a key still missing would keep the guide: its steps, then the way in).
		done[90003], done[90004] = true, true
		stub.fire("QUEST_TURNED_IN", 1486)
		stub.fire("QUEST_TURNED_IN", 959)
		DS.Render()
		pg.PickupNone:Click()
		emit({ pickup = shown(pg.Pickup), go = shown(pg.Go), none = shown(pg.PickupNone), corner = corner(), tip = pg.PickupNone.psTipLines, printed = printed,
			tabs = #Polestar.Engine.GetTabs() })"#);
	let (open, none) = (&out[0], &out[1]);
	assert_eq!(json!([open["pickup"], open["go"], open["quiet"], open["none"], open["corner"]]), json!(["Pick up the quests", false, "Guide me to the entrance", false, "Pick up the quests"]));
	assert_eq!(open["tip"][0], "Pick up the quests");
	assert_eq!(
		open["tip"][1],
		json!(["A guide to the 2 quests here you can take, with what comes before them, ending at the entrance.", "1 more is in your log already.", "It opens in a new tab."]),
		"Deviate Hides and Trouble at the Docks; Leaders of the Fang is in the log; the Glowing Shard starts inside"
	);
	assert_eq!(json!([none["pickup"], none["go"], none["none"], none["corner"]]), json!([false, "Guide me to the entrance", "Nothing to pick up", "Guide me to the entrance"]));
	assert!(is_match(none["tip"][0].as_str().unwrap(), "^Nothing to pick up before the run"), "{}", none["tip"]);
	assert_eq!(none["printed"], json!([none["tip"][0]]), "the action says so");
	assert_eq!(none["tabs"], 0, "and opens no guide");
}

// Fitz, 2026-11-08 (Ragefire Chasm at 13 offered "a guide to the 5 quests here you can take" when two needed
// 16): the button says how many can be taken now and how many wait for which level; its tip lists the
// waiting ones and why; with none open now it says from which level. Here Trouble at the Docks needs 19.
#[test]
fn pick_up_the_quests_says_how_many_now_and_how_many_wait_for_a_level_the_tip_lists_the_waiting_ones() {
	let f = fixture("dungeons.json");
	let mut codex = f["codex"].clone();
	codex["quests"]["959"]["minLevel"] = json!(19);
	let out = run_pack(
		r#"
		local _, _, pg = DS.Frames()
		local function page(level)
			uistub.player.level = level
			Polestar.Dungeons.Open("wailing-caverns")
			local _, _, p = DS.Frames()
			local b = p.Pickup:IsShown() and p.Pickup or p.PickupNone
			return { label = b.Label:GetText(), tip = b.psTipLines, width = b:GetWidth() > b.Label:GetStringWidth() }
		end
		-- The fixture's Wailing Caverns key is owned: a key still missing is a pick-up of its own.
		done[90003], done[90004] = true, true
		local at17 = page(17)
		local at19 = page(19)
		done[1486] = true
		local none = page(17)
		emit({ at17 = at17, at19 = at19, none = none })"#,
		Some(pack_of(&codex, &f["inputs"])),
	);
	let out = &out[0];
	assert_eq!(out["at17"]["label"], "Pick up the quests (1 now \u{b7} 1 at level 19)");
	assert_eq!(out["at17"]["width"], true, "the button grows with its label");
	assert_eq!(
		out["at17"]["tip"],
		json!([
			"A guide to the 1 quest here you can take, with what comes before it, ending at the entrance.",
			"1 more is in your log already.",
			"Waiting:",
			"\u{201c}Trouble at the Docks\u{201d}: level 19",
			"It opens in a new tab."
		])
	);
	assert_eq!(out["at19"]["label"], "Pick up the quests", "all open: the plain label");
	assert_eq!(out["none"]["label"], "Pick up the quests from level 19");
	assert!(is_match(out["none"]["tip"][0].as_str().unwrap(), "^Nothing to pick up before the run.+1 more opens at a later level"), "{}", out["none"]["tip"]);
	assert_eq!(out["none"]["tip"][2], "\u{201c}Trouble at the Docks\u{201d}: level 19");
}

#[test]
fn hand_in_the_quests_shows_only_while_one_of_the_pages_quests_is_in_the_log_leads_once_one_is_finished_and_opens_the_hand_in_guide_nothing_finished_says_what_is_open() {
	let out = run(r#"
		local printed = {}
		Polestar.Print = function(...) printed[#printed + 1] = table.concat({ ... }, " ") end
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		local function shown(b) return b:IsShown() and b.Label:GetText() or false end
		local function corner() for _, b in ipairs({ pg.HandIn, pg.HandInQuiet, pg.Pickup, pg.PickupQuiet, pg.Go, pg.PickupNone, pg.GoQuiet, pg.MapBtn }) do
			if b:IsShown() then local p = { b:GetPoint(1) } if p[1] == "BOTTOMRIGHT" then return b.Label:GetText() end end end end
		-- Leaders of the Fang is in the log, its gems still to get.
		pg.HandInQuiet:Click()
		emit({ lead = shown(pg.HandIn), quiet = shown(pg.HandInQuiet), corner = corner(), tip = pg.HandInQuiet.psTipLines, printed = printed,
			tabs = #Polestar.Engine.GetTabs(), fits = pg.Sub:GetWidth() > 0, map = pg.MapBtn:IsShown(), go = shown(pg.GoQuiet) })
		log[914] = nil
		stub.fire("QUEST_REMOVED", 914)
		DS.Render()
		emit({ lead = shown(pg.HandIn), quiet = shown(pg.HandInQuiet) })
		log[914] = true
		Polestar.Compat.IsQuestReadyForTurnIn = function(id) return id == 914 end
		stub.fire("QUEST_ACCEPTED", 914)
		stub.fire("QUEST_LOG_UPDATE")
		local asked = {}
		Polestar.Dungeons.HandIn = function(key) asked[#asked + 1] = key return "lookup/handin/" .. key end
		DS.Render()
		emit({ lead = shown(pg.HandIn), quiet = shown(pg.HandInQuiet), pickup = shown(pg.Pickup), pickupQuiet = shown(pg.PickupQuiet),
			corner = corner(), tip = pg.HandIn.psTipLines, fits = pg.Sub:GetWidth() > 0 })
		pg.HandIn:Click()
		emit({ asked = asked, hub = PolestarPicker:IsShown() })"#);
	let (open, gone, ready, done2) = (&out[0], &out[1], &out[2], &out[3]);
	assert_eq!(json!([open["lead"], open["quiet"], open["corner"]]), json!([false, "Hand in the quests", "Pick up the quests"]), "beside \"Pick up the quests\", which leads");
	assert_eq!(open["tip"], json!(["Not finished yet: “Leaders of the Fang”."]));
	assert_eq!(open["printed"], json!([open["tip"][0]]), "the action says so");
	assert_eq!(open["tabs"], 0, "and opens no guide");
	assert_eq!(json!([open["go"], open["map"]]), json!(["Guide me to the entrance", false]), "three actions at most: \"Show on map\" gives way");
	assert_eq!(open["fits"], true, "the facts keep their room");
	assert_eq!(*gone, json!({ "lead": false, "quiet": false }), "nothing in the log: no hand-in");
	assert_eq!(json!([ready["lead"], ready["quiet"], ready["pickup"], ready["pickupQuiet"], ready["corner"]]), json!(["Hand in the quests", false, false, "Pick up the quests", "Hand in the quests"]));
	assert_eq!(ready["tip"], json!(["A guide to where the 1 finished quest here is turned in, and the follow-ups it opens there.", "It opens in a new tab."]));
	assert_eq!(ready["fits"], true);
	assert_eq!(*done2, json!({ "asked": ["wailing-caverns"], "hub": false }), "the guide opens and the hub steps aside");
}

#[test]
fn a_finished_pick_up_guide_offers_the_hand_in_while_the_dungeons_quests_are_in_the_log() {
	let out = run(r#"
		local GF = Polestar.UI.GuideFrame
		local id = "lookup/pickup/wailing-caverns"
		uistub.guides[id] = { id = id, pack = "lookup", title = "Wailing Caverns: pick up the quests", category = "Lookup",
			lookup = { kind = "pickup", id = "wailing-caverns" }, steps = { { title = "Wailing Caverns", goals = { { t = "note", text = "n" } } } } }
		local asked = {}
		Polestar.Dungeons.HandIn = function(key) asked[#asked + 1] = key return "lookup/handin/" .. key end
		uistub.setGuide(id)
		uistub.complete()
		local e = GF.parts.empty
		local function state() return { title = e.Title:GetText(), text = e.Text:GetText(), primary = e.Primary:IsShown() and e.Primary.Label:GetText() or false,
			secondary = e.Secondary:IsShown() and e.Secondary.Label:GetText() or false } end
		local s = state()
		e.Primary:Click()
		s.asked = asked
		emit(s)
		log[914] = nil
		uistub.complete()
		emit(state())"#);
	assert_eq!(
		out[0],
		json!({
			"title": "Quests picked up",
			"text": "After the run: hand them in and take the follow-ups.",
			"primary": "Hand in the quests",
			"secondary": "Choose a guide",
			"asked": ["wailing-caverns"],
		})
	);
	assert_eq!(out[1]["primary"], false, "nothing in the log: the usual end, no next guide: only the Other guides link");
}

#[test]
fn quests_the_giver_line_is_a_link_with_a_prerequisite_still_to_do_it_points_at_that_one() {
	let out = run(r#"
		done[1490], log[914] = nil, nil
		Polestar.Dungeons.Open("wailing-caverns")
		local pins = {}
		Polestar.Nav.SetTarget = function(map, x, y, label) pins[#pins + 1] = { map, x, y, label } return true end
		local fang, hides = block(914), block(1486)
		local compact = { fang.RowChain:IsShown(), hides.RowChain:IsShown(), fang.Details:IsShown(), hides.Details:IsShown() }
		fang.RowPin:Click()
		hides.RowPin:Click()
		local stayedClosed = not fang.Details:IsShown() and not hides.Details:IsShown()
		fang.RowChain:Click()
		local opened = fang.Details:IsShown() and not fang.RowPin:IsShown() and not fang.RowChain:IsShown()
		fang.StartLink:Click()
		local fangTip = { fang.StartLink.psTip, fang.StartLink.psTipLines[1], fang.StartPin.psTip }
		hides.Header:Click()
		hides.StartLink:Click()
		local oneOpen = not fang.Details:IsShown() and hides.Details:IsShown()
		hides.Header:Click()
		emit({ pins = pins, fang = fangTip, hides = { hides.StartLink.psTip, hides.StartLink.psTipLines[1] },
			compact = compact, stayedClosed = stayedClosed, opened = opened, oneOpen = oneOpen, closed = not hides.Details:IsShown() })"#);
	let out = &out[0];
	assert_eq!(out["pins"], json!([[1413, 52.2, 31.9, "Tonga Runetotem"], [1413, 46, 35.7, "Nalpak"], [1413, 52.2, 31.9, "Tonga Runetotem"], [1413, 46, 35.7, "Nalpak"]]));
	assert_eq!(out["compact"], json!([true, false, false, false]));
	for k in ["stayedClosed", "opened", "oneOpen", "closed"] {
		assert_eq!(out[k], true, "{k}");
	}
	assert_eq!(out["fang"], json!(["Set the arrow to Tonga Runetotem", "First pick up “Nara Wildmane”, which comes before this quest.", "Set the arrow to Tonga Runetotem"]));
	assert_eq!(out["hides"], json!(["Set the arrow to Nalpak", "Where this quest starts."]));
}

#[test]
fn quests_one_block_per_quest_with_state_level_flags_objective_start_and_end_pins_the_chain_choice_tiles_and_reward_chips() {
	let out = run(r#"
		Polestar.Dungeons.Open("wailing-caverns")
		local fang = expanded(914)
		local pins = {}
		Polestar.Nav.SetTarget = function(map, x, y, label) pins[#pins + 1] = { map, x, y, label } return true end
		fang.StartPin:Click()
		for _, r in ipairs(kids("Chains")) do r.Pin:Click() end
		local tile
		for _, t in ipairs(kids("Tiles")) do if t.psID == 6505 then tile = t end end
		stub.RunScript(tile, "OnEnter")
		local result = { shown = DS.Shown(), order = (function() local t = {} for _, b in ipairs(DS.blocks) do if b:IsShown() then t[#t + 1] = b.psQuest end end return t end)(),
			fang = { fang.Title:GetText(), fang.Meta:GetText(), fang.State:IsShown() and fang.State.Text:GetText(), fang.Faction.Text:GetText(),
				plain(fang.Start:GetText()), plain(fang.End:GetText()), fang.ChainLabel:IsShown(), fang.ChooseLabel:IsShown(), fang.GetLabel:IsShown() },
			chain = shownTexts(kids("Chains"), "Title"), chainSub = shownTexts(kids("Chains"), "Sub"),
			chainGlyph = kids("Chains")[1].Glyph:GetTexture(),
			tiles = shownTexts(kids("Tiles"), "Name"), chips = chipTexts(), pins = pins,
			tip = GameTooltip.owner == tile }
		local hides = expanded(1486)
		result.hides = { hides.Obj:GetText(), hides.State:IsShown(), hides.Faction:IsShown() }
		local shard = expanded(6981)
		result.shard = { shard.Meta:GetText(), plain(shard.Start:GetText()), shard.GetLabel:IsShown(), shard.StartPin:IsEnabled() }
		for _, name in ipairs(shownTexts(kids("Tiles"), "Name")) do result.tiles[#result.tiles + 1] = name end
		emit(result)"#);
	let out = &out[0];
	assert_eq!(out["order"], json!([1486, 959, 914, 6981]), "level order; the hidden errand stays out");
	assert_eq!(out["shown"]["quests"], json!(out["order"].as_array().unwrap().len()));
	assert_eq!(
		out["fang"],
		json!([
			"Leaders of the Fang",
			"Level 22  \u{b7}  Requires level 18  \u{b7}  Shareable",
			"In your log",
			"Horde",
			"Nara Wildmane  \u{b7}  Thunder Bluff",
			"Nara Wildmane  \u{b7}  Thunder Bluff",
			true,
			true,
			false,
		])
	);
	assert_eq!(out["hides"][1], false, "an open quest carries no state chip");
	assert_eq!(out["hides"][2], false, "no faction mark on a quest for both");
	let shard_meta = out["shard"][0].as_str().unwrap();
	assert!(is_match(shard_meta, "Picked up inside the dungeon"), "{shard_meta}");
	assert!(is_match(shard_meta, "Not shareable"), "{shard_meta}");
	assert_eq!(out["shard"][1], "Glowing Shard  \u{b7}  drops from Mutanus the Devourer");
	assert_eq!(out["shard"][2], true, "a fixed reward under \"You get\"");
	assert_eq!(out["chain"], json!(["Nara Wildmane"]));
	assert!(is_match(out["chainSub"][0].as_str().unwrap(), "^Level 20  \u{b7}  Tonga Runetotem, The Barrens$"), "{}", out["chainSub"]);
	assert!(is_match(out["chainGlyph"].as_str().unwrap(), "check$"), "a done chain quest is checked");
	let tiles = strs(&out["tiles"]);
	assert!(tiles.contains(&"Crescent Staff".into()) && tiles.contains(&"Wingblade".into()), "{tiles:?}");
	assert!(tiles.contains(&"2 x Necklace of Calisea".into()), "a reward given twice says how many");
	let chips = strs(&out["chips"]);
	assert!(chips.contains(&"2,350 XP".into()), "{chips:?}");
	assert!(chips.iter().any(|c| is_match(c, r"^\+250 ")), "reputation");
	assert!(chips.iter().any(|c| is_match(c, r"^\d+s$") || is_match(c, r"\d+g")), "money");
	assert_eq!(out["pins"][0], json!([1456, 75.6, 31.2, "Nara Wildmane"]));
	assert_eq!(out["pins"][1], json!([1413, 52.2, 31.9, "Tonga Runetotem"]));
	assert_eq!(out["tip"], true, "item hover shows the game tooltip");
}

// #1380: Blackfathom Deeps' Allegiance to the Old Gods starts from the Damp Note, which no boss drops: the
// Blackfathom Tide Priestesses do, in the tunnels before the portal, outside the instance. Its card named the
// item alone. A quest an item starts now names what drops it when no boss does (the mobs outside the dungeon
// first), says "Picked up inside the dungeon" only when every mob that drops it is inside, and its pin leads
// to the nearest one outside.
#[test]
fn a_quest_an_item_starts_names_the_mobs_that_drop_it_inside_or_outside_the_dungeon_its_pin_leads_to_one_outside_1380() {
	let f = fixture("dungeons.json");
	let (mut codex, mut inputs) = (f["codex"].clone(), f["inputs"].clone());
	let mob = |id: i64, name: &str, instance: Value, spawns: Value| json!({ "id": id, "name": name, "level": 20, "levelMax": 21, "faction": null, "rare": false, "elite": true, "boss": false, "instance": instance, "roles": [], "spawns": spawns });
	codex["npcs"]["90040"] = mob(90040, "Tide Priestess", Value::Null, json!([{ "map": 1413, "x": 45, "y": 37, "f": "e" }]));
	codex["npcs"]["90041"] = mob(90041, "Deviate Lurker", json!("wailing-caverns"), json!([]));
	let item = |id: i64, name: &str, source: Value| json!({ "id": id, "name": name, "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [source] });
	codex["items"]["90042"] = item(90042, "Damp Note", json!({ "type": "drop", "npc": 90040, "chance": 33 }));
	codex["items"]["90043"] = item(90043, "Lurker Scale", json!({ "type": "drop", "npc": 90041, "chance": 20, "instance": "wailing-caverns" }));
	let quest = |id: i64, title: &str, start_item: i64| {
		json!({
			"id": id, "title": title, "level": 15, "minLevel": 10, "faction": null, "races": null, "classes": null,
			"start": { "npc": [], "object": [], "item": [start_item] }, "end": { "npc": [5767], "object": [] },
			"objectives": [], "pre": [], "zone": 1413, "rewards": [], "choices": [], "preAny": [],
		})
	};
	codex["quests"]["90044"] = quest(90044, "A Damp Note", 90042);
	codex["quests"]["90045"] = quest(90045, "A Lurker Scale", 90043);
	inputs["forever"]["quests"]["90044"] = json!({ "area": 718 });
	inputs["forever"]["quests"]["90045"] = json!({ "area": 718 });
	let out = run_pack(
		r#"
		Polestar.Dungeons.Open("wailing-caverns")
		local pins = {}
		Polestar.Nav.SetTarget = function(map, x, y, label) pins[#pins + 1] = { map, x, y, label } return true end
		local note = expanded(90044)
		note.StartPin:Click()
		local noteDetails = { note.Meta:GetText(), plain(note.Start:GetText()), note.StartPin:IsEnabled() }
		local scale = expanded(90045)
		emit({ note = noteDetails, scale = { scale.Meta:GetText(), plain(scale.Start:GetText()), scale.StartPin:IsEnabled() }, pins = pins })"#,
		Some(pack_of(&codex, &inputs)),
	);
	let out = &out[0];
	assert_eq!(out["note"][1], "Damp Note  \u{b7}  drops from Tide Priestess", "the mob that drops it, though no boss does");
	assert!(!is_match(out["note"][0].as_str().unwrap(), "Picked up inside the dungeon"), "it drops outside: {}", out["note"][0]);
	assert_eq!(out["note"][2], true, "its pin leads to the mob outside");
	assert_eq!(out["pins"][0], json!([1413, 45, 37, "Tide Priestess"]));
	assert_eq!(out["scale"][1], "Lurker Scale  \u{b7}  drops from Deviate Lurker");
	assert!(is_match(out["scale"][0].as_str().unwrap(), "Picked up inside the dungeon"), "it drops only inside: {}", out["scale"][0]);
	assert_eq!(out["scale"][2], false, "nowhere to point the arrow outside");
}

// #837: Axe of Orgrimmar is blue on its tooltip in the game and green on the page, whose quality comes
// from the client's tables. The fixture's Crescent Staff is quality 3 on the page; the game says green.
#[test]
fn a_reward_tile_takes_its_colour_from_the_games_tooltip_and_is_painted_again_when_the_item_arrives() {
	let out = run(r#"
		local loaded, asked = false, {}
		ITEM_QUALITY_COLORS = { [3] = { r = 0, g = 0.44, b = 0.87 } }
		Polestar.Compat.ItemTipColor = function() if loaded then return 0.12, 1, 0 end end
		Polestar.Compat.RequestItem = function(id) asked[#asked + 1] = id return loaded end
		local function border(t)
			local r, g, b = t.Well.psBorder[1]:GetVertexColor()
			return string.format("%.2f %.2f %.2f", r, g, b)
		end
		Polestar.Dungeons.Open("wailing-caverns")
		expanded(914)
		local tile
		for _, b in ipairs(DS.blocks) do
			for _, t in ipairs(b.Tiles or {}) do if t.psID == 6505 and t:IsShown() then tile = t end end
		end
		local loading = border(tile)
		local requested = false
		for _, id in ipairs(asked) do if id == 6505 then requested = true end end
		loaded = true
		stub.fire("GET_ITEM_INFO_RECEIVED", 6505, true)
		local arrived = border(tile)
		emit({ loading = loading, requested = requested, arrived = arrived, name = tile.Name:GetText() })"#);
	let out = &out[0];
	assert_eq!(out["loading"], "0.00 0.44 0.87", "not loaded yet: the page's quality, never the red placeholder");
	assert_eq!(out["requested"], true, "the item is asked for");
	assert_eq!(out["arrived"], "0.12 1.00 0.00", "once it arrives: the game's own colour");
	assert_eq!(out["name"], "Crescent Staff");
}

#[test]
fn quest_cards_group_the_details_and_mark_the_next_unfinished_chain_step_names_keep_their_difficulty_colour() {
	let out = run(r#"
		done[1490] = nil
		Polestar.Dungeons.Open("wailing-caverns")
		local fang = expanded(914)
		local step = fang.Chains[1]
		local function rgb(r, g, b) return string.format("%.3f %.3f %.3f", r, g, b) end
		local text, accent = rgb(Polestar.Theme.Color("text")), rgb(Polestar.Theme.Color("accent"))
		emit({ panel = fang.psSkin ~= nil, rule = fang.HeadRule:IsShown(), rewards = fang.MoreLabel:IsShown(), objective = fang.Obj:GetText(),
			step = { step.Number:GetText(), step.Number:IsShown(), step.Highlight:IsShown(), step.Glyph:IsShown() },
			plain = { rgb(fang.Title:GetTextColor()) == text, rgb(step.Title:GetTextColor()) == text, rgb(step.Title:GetTextColor()) == accent } })"#);
	let out = &out[0];
	assert_eq!(out["panel"], true);
	assert_eq!(out["rule"], true);
	assert_eq!(out["rewards"], true);
	assert!(is_match(out["objective"].as_str().unwrap(), "^\u{2022}  "));
	assert_eq!(out["step"], json!(["1", true, true, false]));
	assert_eq!(out["plain"], json!([false, false, false]), "quest and chain names keep their difficulty colour");
}

#[test]
fn quests_too_low_shows_the_level_it_opens_at_the_other_faction_is_counted_when_none_are_left() {
	let out = run(r#"
		uistub.player.level = 12
		Polestar.Dungeons.Open("wailing-caverns")
		local fang = block(914)
		DS.SetFaction("Alliance")
		Polestar.Dungeons.Open("deadmines")
		local _, _, pg = DS.Frames()
		local dm = { DS.Shown().quests, pg.EmptyTitle:IsShown() }
		DS.SetFaction("Horde")
		emit({ low = { fang.State.Text:GetText(), fang.Glyph:GetTexture() }, dm = dm, empty = { DS.Shown().quests, pg.EmptyTitle:GetText(), pg.EmptyNote:GetText() } })"#);
	let out = &out[0];
	assert_eq!(out["low"][0], "From level 18");
	assert!(is_match(out["low"][1].as_str().unwrap(), "lock$"));
	assert_eq!(out["dm"], json!([1, false]));
	assert_eq!(out["empty"][0], 0);
	assert_eq!(out["empty"][1], "No quests for you here");
	assert!(is_match(out["empty"][2].as_str().unwrap(), "^1 quest here is for the Alliance"), "{}", out["empty"][2]);
}

#[test]
fn bosses_kill_order_level_and_the_quests_each_serves_a_quest_line_opens_the_quests_tab_at_it() {
	let out = run(r#"
		Polestar.Dungeons.Open("wailing-caverns")
		DS.SetTab("bosses")
		local names = shownTexts(DS.bossRows, "Name")
		local levels = shownTexts(DS.bossRows, "Level")
		local ties = {}
		for _, t in ipairs(DS.ties) do if t:IsShown() then ties[#ties + 1] = plain(t.Text:GetText()) end end
		local first
		for _, t in ipairs(DS.ties) do if t:IsShown() then first = t break end end
		local q = first.psQuest
		first:Click()
		emit({ names = names, levels = levels, ties = ties, tab = DS.Tab(), quest = q, open = block(q).Details:IsShown(), blocks = DS.Shown().blocks, bosses = (function() return #DS.bossRows end)() })"#);
	let out = &out[0];
	assert_eq!(out["names"], json!(["Lady Anacondra", "Kresh", "Lord Cobrahn", "Mutanus the Devourer"]));
	assert_eq!(out["levels"], json!(["Level 20", "Level 20", "Level 20", "Level 22"]));
	let ties = strs(&out["ties"]);
	assert!(ties.len() >= 2, "{ties:?}");
	assert!(ties.iter().any(|t| t.contains("Leaders of the Fang")), "{ties:?}");
	assert!(ties.contains(&"Drops Glowing Shard, which starts “The Glowing Shard”".into()), "{ties:?}");
	assert_eq!(out["tab"], "quests");
	assert_eq!(out["open"], true);
	assert!(out["blocks"].as_f64().unwrap() > 0.0);
}

#[test]
fn boss_drops_expand_one_boss_at_a_time_and_reuse_item_tiles() {
	let out = run(r#"
		local bosses = Polestar.Dungeons.Bosses("wailing-caverns")
		bosses[1].loot = { 5187, 2041 }
		bosses[3].loot = { 5180 }
		Polestar.Dungeons.Open("wailing-caverns")
		DS.SetTab("bosses")
		local empty = DS.bossRows[2].NoLoot:IsShown()
		DS.bossRows[1].Loot:Click()
		local first = { DS.Shown().lootBoss, shownTexts(DS.bossLootTiles, "Name"), DS.bossLootTiles[1].psID }
		DS.bossRows[3].Loot:Click()
		local second = { DS.Shown().lootBoss, shownTexts(DS.bossLootTiles, "Name"), DS.bossLootTiles[1].psID, #DS.bossLootTiles }
		DS.SetTab("map")
		local hidden = not DS.bossLootTiles[1]:GetParent():IsShown()
		emit({ empty = empty, first = first, second = second, hidden = hidden })"#);
	let out = &out[0];
	assert_eq!(out["empty"], true);
	assert_eq!(out["first"][0], 1);
	assert_eq!(out["first"][1], json!(["Rhahk'Zor's Hammer", "Tunic of Westfall"]));
	assert_eq!(out["first"][2], 5187);
	assert_eq!(out["second"][0], 3);
	assert_eq!(out["second"][1], json!(["Necklace of Calisea"]));
	assert_eq!(out["second"][2], 5180);
	assert_eq!(out["second"][3], 2, "the shared tile pool is reused");
	assert_eq!(out["hidden"], true);
}

#[test]
fn map_the_entrance_on_its_zone_with_the_quest_givers_there() {
	let out = run(r#"
		-- The Barrens' painting: one art layer of 4x3 tiles.
		C_Map = C_Map or {}
		C_Map.GetMapArtLayers = function(id) if id == 1413 then return { { layerWidth = 1002, layerHeight = 668, tileWidth = 256, tileHeight = 256 } } end return {} end
		C_Map.GetMapArtLayerTextures = function(id) if id == 1413 then local t = {} for i = 1, 12 do t[i] = 100 + i end return t end return {} end
		Polestar.Dungeons.Open("wailing-caverns")
		DS.SetTab("map")
		local _, _, pg = DS.Frames()
		local art = pg.MapArt
		emit({ shown = DS.Shown(), note = pg.MapNote:GetText(), art = art:IsShown(), toggle = rawget(pg, "MapToggle") ~= nil, pic = art.psPic ~= nil and art.psPic:IsShown(), marker = art.Entrance:IsShown(), blocks = (function() for _, b in ipairs(DS.blocks) do if b:IsShown() then return true end end return false end)() })"#);
	let out = &out[0];
	assert_eq!(out["shown"]["map"], "entrance");
	assert_eq!(out["shown"]["givers"], 2, "Nalpak (two quests) and Crane Operator Bigglefuzz; the shard starts inside");
	assert!(is_match(out["note"].as_str().unwrap(), r"^The entrance, on The Barrens \(46\.0, 36\.4\)\."), "{}", out["note"]);
	assert_eq!(out["art"], true);
	assert_eq!((&out["toggle"], &out["pic"], &out["marker"]), (&json!(false), &json!(false), &json!(true)), "the Map tab is the map alone: no loading screen, no toggle, the entrance marked");
	assert_eq!(out["blocks"], false, "the other tabs\u{2019} rows are hidden");
}

// The list cards and the page header wear the dungeon's loading screen (Wailing Caverns' own file, 131882, cropped
// around its focus with the aspect kept); a dungeon the client gives none (an instance on a continent's own screen)
// keeps its zone's painting there.
#[test]
fn the_cards_and_the_page_header_wear_the_loading_screen_and_the_zone_art_where_there_is_none() {
	let out = run(r#"
		C_Map = C_Map or {}
		C_Map.GetMapArtLayers = function(id) if id == 1413 then return { { layerWidth = 1002, layerHeight = 668, tileWidth = 256, tileHeight = 256 } } end return {} end
		C_Map.GetMapArtLayerTextures = function(id) if id == 1413 then local t = {} for i = 1, 12 do t[i] = 100 + i end return t end return {} end
		local function head(art) return { pic = art.psPic ~= nil and art.psPic:IsShown(), file = art.psPic and art.psPic.texture, band = art.Band:IsShown() } end
		local function card(key)
			Polestar.Dungeons.Open()
			DS.SetFaction("All")
			DS.SetBand("all")
			for _, c in ipairs(DS.cards) do c.psPainted = nil end
			DS.PaintVisible()
			for _, c in ipairs(DS.cards) do if c:IsShown() and c.psKey == key then return { art = c.psArt, pic = c.Art.psPic ~= nil and c.Art.psPic:IsShown(), file = c.Art.psPic and c.Art.psPic.texture } end end
		end
		local out = {}
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		out.wcHead, out.wcMarker = head(pg.Art), pg.Art.Entrance:IsShown()
		out.wcCard = card("wailing-caverns")
		Polestar.Dungeons.ArtFiles.narrow[43] = nil
		Polestar.Dungeons.Art = function() return nil end
		Polestar.Dungeons.Open("wailing-caverns")
		out.zoneHead, out.zoneMarker = head(pg.Art), pg.Art.Entrance:IsShown()
		out.zoneCard = card("wailing-caverns")
		emit(out)"#);
	let out = &out[0];
	assert_eq!(out["wcHead"], json!({ "pic": true, "file": 131882, "band": false }), "the header: the loading screen");
	assert_eq!(out["wcMarker"], false);
	assert_eq!(out["wcCard"], json!({ "art": "picture", "pic": true, "file": 131882 }), "the card too");
	assert_eq!(out["zoneHead"]["pic"], false, "no screen: the header keeps the zone's painting");
	assert_eq!((&out["zoneHead"]["band"], &out["zoneMarker"]), (&json!(false), &json!(true)));
	assert_eq!((&out["zoneCard"]["art"], &out["zoneCard"]["pic"]), (&json!("entrance"), &json!(false)), "and the card");
}

// Fitz, 2026-11-14 (the 50-60 band: "Missing game art for these zones"): Forever's Blackmaw Hold and The
// Shaper's Terrace showed the bare night band and no zone. A dungeon whose door nobody has recorded takes the zone
// the client's areas name it in (Blackmaw Hold: Azshara): its facts and page name it, and the Map
// tab says the door isn't known yet but where the dungeon lies. One with no zone at all (Alcaz Prison) wears its own
// loading screen (Dungeons.Art), never the bare night band.
#[test]
fn a_dungeon_without_a_known_door_paints_its_zone_and_names_it_else_its_loading_screen_never_the_bare_band() {
	let f = fixture("dungeons.json");
	let mut codex = f["codex"].clone();
	let mut inputs = f["inputs"].clone();
	codex["instances"]["blackmaw-hold"]["map"] = json!(2974);
	codex["instances"]["alcaz-prison"] =
		json!({ "key": "alcaz-prison", "name": "Alcaz Prison", "kind": "dungeon", "forever": true, "areaId": null, "map": 2994, "entrance": null, "levels": [46, 48, 53], "bosses": [] });
	let maps = inputs["client"]["instanceMaps"].as_array_mut().unwrap();
	maps.push(json!({ "id": 2974, "name": "Blackmaw Hold", "raid": false, "players": null, "area": 16554, "areas": [1216, 16554], "inner": [16554], "zones": [16], "corpse": null }));
	maps.push(json!({ "id": 2994, "name": "Alcaz Prison", "raid": false, "players": null, "area": null, "areas": [16620], "inner": [16620], "zones": [], "corpse": null }));
	inputs["forever"]["zones"]["1447"] = json!({ "id": 1447, "name": "Azshara", "areaId": 16, "type": 3 });
	let out = run_pack(
		r#"
		-- Azshara's painting: one art layer of 4x3 tiles; no other zone has art here.
		C_Map = C_Map or {}
		C_Map.GetMapArtLayers = function(id) if id == 1447 then return { { layerWidth = 1002, layerHeight = 668, tileWidth = 256, tileHeight = 256 } } end return {} end
		C_Map.GetMapArtLayerTextures = function(id) if id == 1447 then local t = {} for i = 1, 12 do t[i] = 200 + i end return t end return {} end
		Polestar.Dungeons.Open()
		DS.SetFaction("All")
		DS.SetBand("all")
		local function card(name)
			for _, c in ipairs(DS.cards) do if c:IsShown() and c.Name:GetText() == name then return c end end
		end
		local bm, ap = card("Blackmaw Hold"), card("Alcaz Prison")
		local out = { bmArt = bm.psArt, bmBand = bm.Art.Band:IsShown(), bmStats = bm.Stats:GetText(),
			apArt = ap.psArt, apBand = ap.Art.Band:IsShown(), apPic = ap.Art.psPic ~= nil and ap.Art.psPic:IsShown() }
		Polestar.Dungeons.Open("blackmaw-hold")
		local _, _, pg = DS.Frames()
		out.bmSub, out.bmHeadBand = pg.Sub:GetText(), pg.Art.Band:IsShown()
		DS.SetTab("map")
		out.bmMap, out.bmNote = DS.Shown().map, pg.MapNote:GetText()
		Polestar.Dungeons.Open("alcaz-prison")
		DS.SetTab("map")
		out.apMap, out.apNote, out.apHeadBand = DS.Shown().map, pg.MapNote:GetText(), pg.Art.Band:IsShown()
		emit(out)"#,
		Some(pack_of(&codex, &inputs)),
	);
	let out = &out[0];
	assert_eq!((&out["bmArt"], &out["bmBand"]), (&json!("picture"), &json!(false)), "Blackmaw Hold's card: its loading screen");
	assert!(out["bmStats"].as_str().unwrap().contains("Azshara"), "{}", out["bmStats"]);
	assert!(out["bmSub"].as_str().unwrap().contains("Azshara"), "the page header names the zone: {}", out["bmSub"]);
	assert_eq!(out["bmHeadBand"], false);
	assert_eq!(out["bmMap"], "zone");
	assert_eq!(out["bmNote"], "The entrance of this dungeon is not known yet; it lies in Azshara.");
	assert_eq!((&out["apArt"], &out["apBand"], &out["apPic"]), (&json!("picture"), &json!(false), &json!(true)), "Alcaz Prison: its loading screen");
	assert_eq!((&out["apMap"], &out["apHeadBand"]), (&json!("picture"), &json!(false)));
	assert_eq!(out["apNote"], "The entrance of this dungeon is not known yet.");
}

#[test]
fn speed_pages_reuse_pooled_frames_only_cards_in_view_are_painted_open_and_tab_switches_stay_fast() {
	let out = run(r#"
		-- Thirty more dungeons, so Home scrolls.
		local extra = {}
		for i = 1, 30 do extra["extra-" .. i] = { name = "Extra " .. i, kind = "dungeon", minLevel = 10 + i, maxLevel = 14 + i, zone = 1413, entrance = { map = 1413, x = 40, y = 40 }, quests = { A = 1, H = 1 }, bosses = 1 } end
		Polestar.Dungeons.Load()
		Polestar.Dungeons.Register("dungeon", extra, {})
		Polestar.Fire("CODEX_LOADED")
		local clock = os.clock
		local t0 = clock()
		Polestar.Dungeons.Open()
		local tHome = clock() - t0
		DS.SetBand("all")
		local cards, painted = DS.Shown().cards, DS.Shown().painted
		t0 = clock()
		DS.Open("wailing-caverns")
		local tOpen = clock() - t0
		t0 = clock()
		DS.SetTab("bosses"); DS.SetTab("map"); DS.SetTab("quests")
		local tTabs = (clock() - t0) / 3
		local frames = #stub.frames
		DS.Open("deadmines"); DS.Open("wailing-caverns"); DS.SetTab("bosses"); DS.SetTab("map"); DS.SetTab("quests")
		local grew = #stub.frames - frames
		-- A page of forty quests draws only the blocks in view, the rest as they scroll in.
		local qs = {}
		for i = 1, 40 do
			qs[i] = string.format('{id=%d,title="Errand %d",level=%d,minLevel=%d,objectives={{k="item",id=1,n=8,name="Things"}},start={kind="npc",id=1,name="Giver",map=1413,x=50,y=50},finish={kind="npc",id=1,name="Giver",map=1413,x=50,y=50},chain={},rewards={items={},xp=900,rep={}}}', 90000 + i, i, 20 + i % 5, 15)
		end
		Polestar.Dungeons.Register("dungeon", { big = { name = "Big Hold", kind = "dungeon", minLevel = 20, maxLevel = 25, quests = { A = 40, H = 40 }, bosses = 0 } },
			{ big = "return {quests={" .. table.concat(qs, ",") .. "},chain={},bosses={}}" })
		DS.SetFaction("All")
		t0 = clock()
		DS.Open("big")
		local tBig = clock() - t0
		local first = DS.Shown().blocks
		local _, _, pg = DS.Frames()
		pg.Scroll:SetVerticalScroll(1600)
		DS.PaintQuests()
		emit({ cards = cards, painted = painted, grew = grew, tHome = tHome, tOpen = tOpen, tTabs = tTabs, tBig = tBig,
			big = { DS.Shown().quests, first, DS.Shown().blocks } })"#);
	let out = &out[0];
	assert_eq!(out["cards"], 33);
	let painted = out["painted"].as_f64().unwrap();
	assert!(painted > 0.0 && painted < 16.0, "only the cards in view are painted ({painted})");
	assert_eq!(out["grew"], 0, "reopening and switching tabs creates no frames");
	assert_eq!(out["big"][0], 40);
	let (first, later) = (out["big"][1].as_f64().unwrap(), out["big"][2].as_f64().unwrap());
	assert!(first > 0.0 && first < 25.0, "only the blocks near the viewport are drawn ({first})");
	assert!(later > first, "scrolling draws more");
	for k in ["tHome", "tOpen", "tTabs", "tBig"] {
		assert!(out[k].as_f64().unwrap() < 0.25, "{k} {}s", out[k]);
	}
}

#[test]
fn without_the_codex_pack_an_empty_state_that_says_where_to_get_the_release_leaving_the_section_restores_the_header() {
	let out = run_with(
		r#"
		Polestar.Dungeons.Open("wailing-caverns")
		local _, home = DS.Frames()
		local empty = { DS.Shown().empty, home.EmptyTitle:GetText(), home.EmptyNote:GetText(), home.Watermark:IsVisible() }
		P.ShowSection("Guides")
		emit({ empty = empty, title = PolestarPicker.Title:GetAlpha(), band = PolestarPicker.Band:IsShown(), segs = segs() })"#,
		false,
	);
	let out = &out[0];
	assert_eq!(out["empty"][0], "missing");
	assert!(is_match(out["empty"][2].as_str().unwrap(), r#"not installed.*Releases page.*not "Source code""#), "points at the release download, not the source zip");
	assert_eq!(out["empty"][3], true);
	assert_eq!(out["title"], 1);
	assert_eq!(out["band"], true);
	assert!(out["segs"].as_array().unwrap().iter().all(|s| s[1] == false), "the faction filter goes with the section");
}

#[test]
fn leaving_dungeons_removes_its_faction_buttons_and_restores_the_guide_list() {
	let out = run(r#"
		stub.cascadeVisibility = true
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, _, buttons = DS.Frames()
		local function visible()
			local n = 0
			for _, b in ipairs(buttons) do if b:IsVisible() then n = n + 1 end end
			return n
		end
		local r = { opened = visible() }
		PolestarPicker:Hide()
		r.closed = visible()
		Polestar.UI.ShowPicker()
		r.reopened = visible()
		P.ShowSection("Guides")
		P.SetCategory("All")
		r.left = visible()
		r.title = PolestarPicker.Title:GetAlpha()
		-- The guide list, back: the character's side only (no faction filter of its own, #2462).
		local count, valid, mine = 0, true, Polestar.UI.PlayerFaction()
		for _, entry in ipairs((P.Entries("", "All"))) do
			if entry.kind == "guide" then
				count = count + 1
				local f = entry.guide.faction
				if f and f ~= mine then valid = false end
			end
		end
		r.guides = { count > 0, valid, PolestarPicker.factionButtons == nil }
		P.ShowSection("Dungeons")
		r.returned = visible()
		P.ShowSection("Guides")
		r.leftAgain = visible()
		emit(r)"#);
	let out = &out[0];
	assert_eq!(out["opened"], 3);
	assert_eq!(out["closed"], 0);
	assert_eq!(out["reopened"], 3);
	assert_eq!(out["left"], 0, "dungeon controls must not cover the guide controls");
	assert_eq!(out["title"], 1, "the dungeon page must not leave the guide heading veiled");
	assert_eq!(out["returned"], 3);
	assert_eq!(out["leftAgain"], 0);
	assert_eq!(out["guides"], json!([true, true, true]));
}

#[test]
fn review_p3_13_show_on_map_in_combat_says_in_chat_why_the_map_stays_shut_and_opens_it_once_combat_is_over() {
	let out = run(r#"
		local printed = {}
		Polestar.Print = function(...) printed[#printed + 1] = table.concat({ ... }, " ") end
		uistub.worldMap = nil
		Polestar.Dungeons.Open("wailing-caverns")
		local _, _, pg = DS.Frames()
		stub.inCombat = true
		pg.MapBtn:Click()
		local inCombat = { map = uistub.worldMap or false, printed = printed[1] or false }
		stub.inCombat = false
		pg.MapBtn:Click()
		emit({ inCombat = inCombat, after = uistub.worldMap or false, lines = #printed })"#);
	let out = &out[0];
	assert_eq!(out["inCombat"]["map"], false, "nothing opens in combat");
	assert!(is_match(out["inCombat"]["printed"].as_str().unwrap(), "map can't open in combat"), "{}", out["inCombat"]["printed"]);
	assert_eq!(out["after"], 1413);
	assert_eq!(out["lines"], 1, "the out-of-combat click prints nothing");
}

/// A language folder Polestar_<locale> of a few names as `forge data names` writes it, loaded when Polestar
/// asks for it (C_AddOns.LoadAddOn) -> (its folder, Lua stub).
fn names_pack(locale: &str, names: &[(&str, &[(i64, &str)])]) -> (TempDir, String) {
	let pack = forge_addontest::names::names_pack(locale, names);
	(pack.tmp, pack.stub_lua)
}

#[test]
fn a_french_client_a_dungeon_page_and_the_codex_name_quests_npcs_and_items_in_french_english_where_french_has_none() {
	let (_fr_dir, fr) = names_pack(
		"frFR",
		&[
			("quest", &[(1486, "Peaux déviantes")]),
			("npc", &[(5767, "Nalpak (fr)"), (3671, "Dame Anacondra"), (234, "Gryan Forte-Manteau")]),
			("item", &[(6480, "Jambières déviantes lisses"), (9739, "Gemme d'Anacondra")]),
		],
	);
	let pack = pack();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: format!(
			r#"function GetLocale() return "frFR" end
{fr}
{}"#,
			pack.stub_lua
		),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: r#"uistub.install()
stub.login()
local D = Polestar.Dungeons
local q = D.Quest("wailing-caverns", 1486)
local b = D.Bosses("wailing-caverns")
emit({ q.title, q.start.name, q.rewards.items[1].name, q.rewards.items[2].name, b[1].name, b[1].quests[1].itemName, b[2].name })
local C = Polestar.Codex
emit({ C.Npc(234).name, C.Name("npc", 234), C.Name("npc", 639) })
local guids = { target = "Creature-0-1-0-1-5767-0000AB", mouseover = "Creature-0-1-0-1-639-0000CD" }
local named = { target = "Nalpak (client)", mouseover = "Edwin VanCleef (client)" }
UnitGUID = function(u) return guids[u] end
UnitName = function(u) return named[u] end
UnitPlayerControlled = function() return false end
Polestar.Compat.Readable = function(v) return v end
stub.fire("PLAYER_TARGET_CHANGED"); stub.fire("UPDATE_MOUSEOVER_UNIT")
emit({ D.Quest("wailing-caverns", 1486).start.name, C.Npc(639).name })"#
			.into(),
		..Default::default()
	});
	assert_eq!(out[0], json!(["Peaux déviantes", "Nalpak (fr)", "Jambières déviantes lisses", "Deviate Hide Pack", "Dame Anacondra", "Gemme d'Anacondra", "Kresh"]));
	assert_eq!(out[1], json!(["Gryan Forte-Manteau", "Gryan Forte-Manteau", "Edwin VanCleef"]));
	assert_eq!(out[2], json!(["Nalpak (client)", "Edwin VanCleef (client)"]), "an open page and decoded records pick up names learned in play");
}

// ---------------------------------------------------------------------------
// The dungeon heads-up (UI/DungeonToast.lua, #836) on the heads-up card (UI/ClassToast.lua)
// ---------------------------------------------------------------------------

// The level 20 Tauren: Wailing Caverns (17-24) has its two Horde quests to take now and none for later
// levels; the Deadmines has none for the Horde; Blackmaw Hold is 55-60.
const HEADS_UP: &str = r#"
local DT, CT = Polestar.UI.DungeonToast, Polestar.UI.ClassToast
local asked, pickUp = {}, Polestar.Dungeons.PickUp
Polestar.Dungeons.PickUp = function(key) asked[#asked + 1] = key return "lookup/pickup/" .. key end
local function card()
	local f = CT.frame
	local on = f ~= nil and f:IsShown()
	if not on then return { shown = false } end
	return { shown = true, dungeon = CT.current and CT.current.dungeon, head = f.Head:GetText(), title = f.Title:GetText(), line = f.Giver:GetText(),
		badge = f.Badge:IsShown() and f.Badge.Text:GetText() or false, act = f.Act:IsShown() and f.Act.Label:GetText() or false,
		more = f.More:IsShown() and f.More.Label:GetText() or false, off = f.Off:IsShown() and f.Off.Label:GetText() or false, later = f.Later:IsShown() }
end
local function levelUp(level)
	stub.fire("PLAYER_LEVEL_UP", level)
	stub.advance(2)
end
"#;

#[test]
fn a_level_up_tells_once_that_wailing_caverns_is_open_and_its_button_picks_up_the_quests_in_a_new_tab() {
	let out = run(&format!(
		r#"{HEADS_UP}
		stub.sounds = {{}}
		stub.fire("PLAYER_LEVEL_UP", 20)
		emit({{ before = card().shown }})
		stub.advance(2)
		emit(card())
		emit({{ sounds = #stub.sounds, seen = Polestar.CharState().dungeonToastSeen }})
		CT.frame.Later:Click()
		levelUp(20)
		emit({{ again = card().shown }})
		-- Shown again by the command, the button opens the pick-up guide and the card goes.
		Polestar.RunCommand("dungeontoast wailing caverns")
		local shown = card().shown
		CT.frame.Act:Click()
		emit({{ shown = shown, asked = asked, after = card().shown, ui = Polestar.Get("ui.shown") }})"#
	));
	assert_eq!(out[0], json!({ "before": false }), "it waits for the class quest heads-up's turn (DELAY)");
	assert_eq!(
		out[1],
		json!({
			"shown": true,
			"dungeon": "wailing-caverns",
			"head": "Level 20 · Dungeon",
			"title": "Wailing Caverns is open to you",
			"line": "2 quests to pick up  ·  Levels 17–24  ·  The Barrens",
			"badge": "+25% OF A LEVEL",
			"act": "Pick up the quests",
			"more": "Open in Dungeons",
			"off": "Turn these off",
			"later": true,
		}),
		"the Deadmines has no Horde quests and Blackmaw Hold is out of range"
	);
	assert_eq!(out[2], json!({ "sounds": 1, "seen": { "wailing-caverns": true } }));
	assert_eq!(out[3], json!({ "again": false }), "once per dungeon per character");
	assert_eq!(out[4], json!({ "shown": true, "asked": ["wailing-caverns"], "after": false, "ui": true }));
}

// The level-up check prices the quests' givers from where the player stands (Nav.EstimateTravel, a route plan for
// each answer Nav's cache lacks, and a level-up empties it): Ragefire Chasm's at 15 on the Barrens was 12 plans,
// 12-21 ms in the one frame 1.5 s after the level-up (Stutter041's kill harness). They come at most two a frame
// now, and the card is the same. A Nav that counts its plans by frame and keeps its answers, as Nav/Travel.lua's
// cache does. The fixture's quests each have one giver, placed on the page (Dungeons.Giver prices none), so each
// plan here prices six places from the player, as a quest several NPCs give and a breadcrumb's detour do on the
// real data. Before: every plan in the check's frame.
#[test]
fn a_level_up_check_makes_at_most_two_route_plans_a_frame_and_shows_the_same_card() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local cache, byFrame, plans = {{}}, {{}}, 0
		local function key(from, to)
			local f = from and (from.map .. ":" .. from.x .. ":" .. from.y) or "player"
			return f .. ">" .. tostring(to.map) .. ":" .. tostring(to.x) .. ":" .. tostring(to.y)
		end
		Polestar.Nav = {{
			EstimateKnown = function(from, to) return cache[key(from, to)] ~= nil end,
			EstimateTravel = function(from, to)
				local k = key(from, to)
				if cache[k] == nil then
					plans = plans + 1
					byFrame[stub.now] = (byFrame[stub.now] or 0) + 1
					cache[k] = Polestar.DirectTravelCost(from, to) or false
				end
				return cache[k] or nil
			end,
		}}
		-- The player at the Crossroads, on a flat world.
		local C = Polestar.Compat
		C.GetPlayerMapPosition = function() return 1413, 51.5, 30.3 end
		C.MapToWorld = function(map, x, y) return 1, x * 10, y * 10 end
		local pickup = Polestar.Dungeons.PickupPlan
		Polestar.Dungeons.PickupPlan = function(key, offer)
			local from = Polestar.PlayerPoint()
			for i = 1, 6 do Polestar.TravelCost(from, {{ map = 1413, x = 40 + i, y = 30 }}) end
			return pickup(key, offer)
		end
		stub.fire("PLAYER_LEVEL_UP", 20)
		stub.advance(3)
		local most, frames = 0, 0
		for _, n in pairs(byFrame) do
			frames = frames + 1
			if n > most then most = n end
		end
		local c = card()
		emit({{ plans = plans, most = most, frames = frames, dungeon = c.dungeon or false, line = c.line or false }})"#
	));
	let o = &out[0];
	assert!(o["plans"].as_u64().unwrap() > 2, "the check makes more plans than a frame's share: {o}");
	assert!(o["most"].as_u64().unwrap() <= 2, "at most two plans a frame: {o}");
	assert_eq!((&o["dungeon"], &o["line"]), (&json!("wailing-caverns"), &json!("2 quests to pick up  ·  Levels 17–24  ·  The Barrens")), "the same card: {o}");
}

// The ring wears the dungeon's own picture (Dungeons/Art.lua: Wailing Caverns' loading screen, file 131882, by its
// Map id 43), filling it inside the accent's rim, lifted (the picture added over itself at its lift, 0.35) as it is a
// dark one; a dungeon the table doesn't know gets the dungeon glyph, small and whole on the disc, with no lift.
// Never the flat tinted circle the glyph made when it filled the ring.
#[test]
fn the_dungeon_heads_up_wears_the_dungeons_own_picture_and_the_dungeon_glyph_without_one() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local function ring()
			local f = CT.frame
			local i, l = f.Icon, f.Lift
			return {{ texture = i:GetTexture(), coords = i.texCoord, size = i:GetWidth(), mask = f.Mask:GetWidth(), tint = {{ i:GetVertexColor() }},
				solid = i.color ~= nil, ring = f.Ring:GetWidth(),
				lift = l:IsShown() and {{ texture = l:GetTexture(), coords = l.texCoord, size = l:GetWidth(), alpha = l:GetAlpha(), blend = l.blend,
					masked = l.mask == f.Mask }} or false }}
		end
		levelUp(20)
		local art = Polestar.Dungeons.Art("wailing-caverns")
		emit({{ dungeon = CT.current.dungeon, ring = ring(), art = {{ art.l, art.r, art.t, art.b }}, lift = art.lift, none = Polestar.Dungeons.Art("blackmaw-hold") or false }})
		CT.Hide()
		DT.Show({{ key = "blackmaw-hold", name = "Blackmaw Hold", minLevel = 55, maxLevel = 60, take = 1, level = 55 }})
		local r, g, b = Polestar.Theme.Color("dungeon")
		emit({{ dungeon = CT.current.dungeon, ring = ring(), violet = {{ r, g, b, 1 }}, glyph = Polestar.Theme.Media("icon-dungeon") }})"#
	));
	let (art, glyph) = (&out[0], &out[1]);
	assert_eq!(art["dungeon"], "wailing-caverns");
	assert_eq!(art["none"], false, "Blackmaw Hold has no Map id in the fixture, so no picture");
	assert_eq!(art["ring"]["texture"], 131882, "Wailing Caverns' loading screen");
	assert_eq!(art["ring"]["coords"], art["art"], "cropped square");
	assert_eq!(json!([&art["ring"]["size"], &art["ring"]["mask"], &art["ring"]["ring"]]), json!([36, 36, 40]), "the picture fills the ring inside a 2px rim");
	assert_eq!(art["ring"]["tint"], json!([1, 1, 1, 1]), "in its own colours");
	assert_eq!(art["ring"]["solid"], false);
	assert_eq!(art["lift"], 0.35);
	assert_eq!(
		art["ring"]["lift"],
		json!({ "texture": 131882, "coords": art["art"], "size": 36, "alpha": 0.35, "blend": "ADD", "masked": true }),
		"the same picture added over it, in the same round crop"
	);
	assert_eq!(glyph["dungeon"], "blackmaw-hold");
	assert_eq!(glyph["ring"]["texture"], glyph["glyph"]);
	assert_eq!(glyph["ring"]["coords"], json!([0, 1, 0, 1]), "no crop left over from the picture");
	assert_eq!(json!([&glyph["ring"]["size"], &glyph["ring"]["mask"]]), json!([20, 32]), "small on the disc, its corners inside the round crop");
	assert_eq!(glyph["ring"]["tint"], glyph["violet"]);
	assert_eq!(glyph["ring"]["solid"], false);
	assert_eq!(glyph["ring"]["lift"], false, "no lift left over from the picture");
}

#[test]
fn turn_these_off_stops_the_heads_ups_and_it_waits_for_combat_and_for_another_card() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local combat = true
		Polestar.Compat.InCombat = function() return combat end
		levelUp(20)
		emit({{ inCombat = card().shown }})
		combat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		stub.advance(1)
		emit({{ afterCombat = card().dungeon or false }})
		-- Another heads-up first (the spells to train at the level): the dungeon one waits until it is dismissed.
		Polestar.CharState().dungeonToastSeen = nil
		CT.ShowCard({{ head = "LEVEL 20 · DRUID", title = "3 new spells to train", class = "DRUID", act = {{ label = "Show me" }} }})
		levelUp(20)
		local class = card()
		CT.Hide()
		stub.advance(1)
		emit({{ waited = class.title, act = class.act, thenShown = card().dungeon or false }})
		CT.frame.Off:Click()
		Polestar.CharState().dungeonToastSeen = nil
		levelUp(20)
		emit({{ setting = Polestar.Get("dungeons.headsUp"), shown = card().shown, candidates = #DT.Candidates(20, "levelup") }})"#
	));
	assert_eq!(out[0], json!({ "inCombat": false }));
	assert_eq!(out[1], json!({ "afterCombat": "wailing-caverns" }), "shown once combat ends");
	assert_eq!(out[2], json!({ "waited": "3 new spells to train", "act": "Show me", "thenShown": "wailing-caverns" }));
	assert_eq!(out[3], json!({ "setting": false, "shown": false, "candidates": 0 }));
}

// Wailing Caverns (17-24) is best at 19 in the fixture: it comes due there, and a login heads-up tells it up to two
// levels after that.
#[test]
fn at_login_only_a_dungeon_that_came_due_at_its_best_at_level_in_the_last_two_levels_is_told() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local function keys(list) local t = {{}} for _, c in ipairs(list) do t[#t + 1] = c.key end return t end
		emit({{ login18 = keys(DT.Candidates(18, "login")), login19 = keys(DT.Candidates(19, "login")), login21 = keys(DT.Candidates(21, "login")),
			login22 = keys(DT.Candidates(22, "login")), levelup20 = keys(DT.Candidates(20, "levelup")), below = keys(DT.Candidates(16, "levelup")),
			above = keys(DT.Candidates(25, "levelup")) }})"#
	));
	assert_eq!(
		out[0],
		json!({ "login18": {}, "login19": ["wailing-caverns"], "login21": ["wailing-caverns"], "login22": {}, "levelup20": ["wailing-caverns"], "below": {}, "above": {} }),
		"best at 19: three levels past it at 22 is too old for a login heads-up, two at 21 is not; 18 is below it"
	);
}

// A level 44 character was told the City of Dalaran (28-60) was open to them, for one quest worth 1% of a level.
// The card now waits for the level the dungeon suits best (Dungeons.BestAt: 19 for the fixture's Wailing Caverns,
// 17-24), not the start of its range, though both its quests are offered from 17.
#[test]
fn the_dungeon_card_waits_for_the_dungeons_best_at_level_not_the_start_of_its_range() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local seen = {{}}
		for _, n in ipairs({{ 17, 18, 19 }}) do
			uistub.player.level = n
			levelUp(n)
			local c = card()
			seen[#seen + 1] = c.shown and c.head or false
		end
		emit({{ best = Polestar.Dungeons.BestAt("wailing-caverns"), seen = seen }})"#
	));
	assert_eq!(out[0], json!({ "best": 19, "seen": [false, false, "Level 19 · Dungeon"] }));
}

// No card when the quests to take now are worth under a tenth of a level (MIN_WORTH): with Trouble at the Docks
// carried, Deviate Hides (1486) is the one to take; the level 20 character's XP to level is set so it is worth
// 9.9%, then 10%.
#[test]
fn no_dungeon_card_for_quests_worth_under_a_tenth_of_a_level_and_one_from_a_tenth() {
	let out = run(&format!(
		r#"{HEADS_UP}
		log[959] = true
		Polestar.Dungeons.Load()
		local q = Polestar.Dungeons.Quest("wailing-caverns", 1486)
		local entry = {{ {{ id = 1486, level = q.level, xp = q.rewards.xp }} }}
		local xp = Polestar.Levels.Run(entry).questXP
		uistub.player.xp = 0
		local out = {{}}
		for i, need in ipairs({{ math.ceil(xp / 0.099), xp * 10 }}) do
			uistub.player.xpMax = need
			local c = DT.Candidates(20, "levelup")[1]
			out[i] = {{ worth = math.floor(Polestar.Levels.Run(entry).levels * 1000 + 0.5) / 10, card = c and c.key or false, take = c and c.take or false }}
		end
		emit(out)"#
	));
	assert_eq!(out[0], json!([{ "worth": 9.9, "card": false, "take": false }, { "worth": 10, "card": "wailing-caverns", "take": 1 }]));
}

// A card put off with Later below the dungeon's best-at level (here shown by the command at 18) comes back once at
// best-at (19); put off again there, it never comes back.
#[test]
fn a_dungeon_card_put_off_with_later_below_best_at_comes_back_once_at_best_at_then_never() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local function told() return (Polestar.CharState().dungeonToastSeen or {{}})["wailing-caverns"] or false end
		uistub.player.level = 18
		Polestar.RunCommand("dungeontoast wailing caverns")
		local early = card().head or false
		CT.frame.Later:Click()
		emit({{ early = early, told = told() }})
		levelUp(18)
		emit({{ again18 = card().shown }})
		uistub.player.level = 19
		levelUp(19)
		local back = card().head or false
		CT.frame.Later:Click()
		emit({{ back = back, told = told() }})
		for _, n in ipairs({{ 20, 21 }}) do
			uistub.player.level = n
			levelUp(n)
		end
		emit({{ after = card().shown }})"#
	));
	assert_eq!(out[0], json!({ "early": "Level 18 · Dungeon", "told": "later" }));
	assert_eq!(out[1], json!({ "again18": false }), "not before best-at");
	assert_eq!(out[2], json!({ "back": "Level 19 · Dungeon", "told": true }));
	assert_eq!(out[3], json!({ "after": false }), "once only");
}

// A character told about a dungeon at the start of its range by an older version (dungeonToastSeen[key] = true,
// no dungeonToastBestAt) and still below its best-at level hears about it once more at best-at, as after Later;
// one already at or past best-at keeps it told.
#[test]
fn a_dungeon_told_by_an_older_version_below_best_at_comes_back_once_at_best_at_and_one_past_it_stays_told() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local function told() return (Polestar.CharState().dungeonToastSeen or {{}})["wailing-caverns"] or false end
		local st = Polestar.CharState()
		st.dungeonToastSeen, st.dungeonToastBestAt = {{ ["wailing-caverns"] = true }}, nil
		uistub.player.level = 18
		levelUp(18)
		emit({{ shown = card().shown, told = told(), marked = st.dungeonToastBestAt or false }})
		uistub.player.level = 19
		levelUp(19)
		emit({{ shown = card().dungeon or false, told = told() }})
		CT.Hide()
		st.dungeonToastSeen, st.dungeonToastBestAt = {{ ["wailing-caverns"] = true }}, nil
		uistub.player.level = 20
		levelUp(20)
		emit({{ shown = card().shown, told = told(), marked = st.dungeonToastBestAt or false }})"#
	));
	assert_eq!(out[0], json!({ "shown": false, "told": "later", "marked": true }));
	assert_eq!(out[1], json!({ "shown": "wailing-caverns", "told": true }));
	assert_eq!(out[2], json!({ "shown": false, "told": true, "marked": true }), "past best-at: no second card");
}

// "Or a finished prerequisite" (#836): the fixture's Wailing Caverns has no page quest that opens another, so
// its plan is wrapped to stand in for one: until Leaders of the Fang (914, on the page, in the log) is handed
// in, one quest waits for a later level (two to take: not told); once it is, a third opens (told).
#[test]
fn handing_in_a_quest_of_the_dungeons_page_tells_it_once_its_follow_ups_open() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local plan = Polestar.Dungeons.PickupPlan
		Polestar.Dungeons.PickupPlan = function(key)
			local p = plan(key)
			if p and key == "wailing-caverns" then
				if done[914] then p.take[#p.take + 1] = {{ quest = {{ id = 90099 }} }} else p.later = 1 end
			end
			return p
		end
		-- The login check goes first (4 s, no Codex yet: it waits, and the level-up covers it), so that a
		-- dungeon due by now at login isn't taken for one told by the hand-in.
		stub.advance(5)
		levelUp(20)
		emit({{ levelUp = card().shown }})
		log[914], done[914] = nil, true
		-- A quest that isn't on the page tells nothing, not even a dungeon that is due by now.
		stub.fire("QUEST_TURNED_IN", 1490)
		stub.advance(2)
		emit({{ otherQuest = card().shown }})
		-- Handed in while another card is shown: it waits for that one.
		CT.ShowCard({{ head = "LEVEL 20 · DRUID", title = "Cat Form ready", class = "DRUID", guideId = "x" }})
		stub.fire("QUEST_TURNED_IN", 914)
		stub.advance(2)
		local waiting = card().title
		CT.Hide()
		emit({{ waiting = waiting, before = card().shown }})
		stub.advance(1)
		local c = card()
		emit({{ dungeon = c.dungeon, line = c.line }})"#
	));
	assert_eq!(out[0], json!({ "levelUp": false }), "two to take and one for later is not enough (MIN_OPEN)");
	assert_eq!(out[1], json!({ "otherQuest": false }));
	assert_eq!(out[2], json!({ "waiting": "Cat Form ready", "before": false }));
	assert_eq!(out[3], json!({ "dungeon": "wailing-caverns", "line": "3 quests to pick up  ·  Levels 17–24  ·  The Barrens" }));
}

#[test]
fn the_command_says_so_for_a_dungeon_with_nothing_to_pick_up_or_a_character_without_a_level() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local printed = {{}}
		Polestar.Print = function(...) printed[#printed + 1] = table.concat({{ ... }}, " ") end
		Polestar.RunCommand("dungeontoast deadmines")
		emit({{ shown = card().shown, printed = printed }})
		printed = {{}}
		Polestar.Levels.Player = function() return {{ faction = "Horde" }} end
		Polestar.RunCommand("dungeontoast wailing caverns")
		emit({{ shown = card().shown, printed = printed }})"#
	));
	assert_eq!(out[0], json!({ "shown": false, "printed": ["Nothing to pick up"] }), "the Deadmines has no Horde quests");
	assert_eq!(out[1], json!({ "shown": false, "printed": ["No dungeon has opened up for this character."] }));
}

// #869's screenshot: on the guide window at its narrowest the header ("Level 19 · Dungeon") wrapped and was cut
// beside the chip, and "Turn these off" ran to the card's edge. Where they don't fit on one line, the chip goes
// under the header (in the house look, where the facts line sits under the title, under the facts); where the
// buttons don't fit in one row, Later and Turn these off take a row of their own under the actions, and no row runs
// past the card's edge.
#[test]
fn on_a_narrow_window_the_chip_goes_under_the_header_and_the_buttons_wrap_inside_the_card() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local w, f = Polestar.UI.GuideFrame.frame, nil
		levelUp(20)
		f = CT.frame
		local names = {{ [f.Act] = "act", [f.More] = "more", [f.Later] = "later", [f.Off] = "off" }}
		for _, width in ipairs({{ Polestar.UI.MAX_WIDTH, Polestar.UI.MIN_WIDTH }}) do
			w:SetWidth(width)
			CT.Place(false)
			local rows, sums, fits = {{ {{}} }}, {{}}, true
			for _, b in ipairs({{ f.Act, f.More, f.Later, f.Off }}) do
				local point = b:GetPoint(1)
				if point == "TOPLEFT" and #rows[#rows] > 0 then rows[#rows + 1] = {{}} end
				local r = rows[#rows]
				local gap = #r == 0 and 0 or (r[#r] == "act" and 8 or 4)
				sums[#rows] = (sums[#rows] or 0) + gap + b:GetWidth()
				r[#r + 1] = names[b]
			end
			-- Inside the card: from the first button's left edge to the card's right padding (14).
			local left = select(4, f.Act:GetPoint(1))
			for _, s in ipairs(sums) do if s > width - left - 14 then fits = false end end
			emit({{ under = select(4, f.Badge:GetPoint(1)) == select(4, f.Giver:GetPoint(1)), oneLine = f.Head:GetUnboundedStringWidth() <= f.Head:GetWidth(), badge = f.Badge.Text:GetText(),
				rows = rows, fits = fits }})
		end"#
	));
	assert_eq!(out[0], json!({ "under": false, "oneLine": true, "badge": "+25% OF A LEVEL", "rows": [["act", "more", "later", "off"]], "fits": true }), "beside them on a wide window");
	assert_eq!(out[1], json!({ "under": true, "oneLine": true, "badge": "+25% OF A LEVEL", "rows": [["act"], ["more"], ["later", "off"]], "fits": true }), "under them at the narrowest");
}

// #2375: the pickup count can make one button wider than the entire card. Check the
// complete label, not just row wrapping: clipping the text would hide the quest levels.
#[test]
fn the_heads_up_keeps_the_complete_pickup_count_button_inside_the_card() {
	let out = run_with(
		r#"
		local CT = Polestar.UI.ClassToast
		Polestar.Set("ui.textSize", 1.15)
		Polestar.UI.GuideFrame.frame:SetWidth(280)
		local label = "Pick up the quests (5 now · 2 from level 20)"
		CT.ShowCard({ head = "LEVEL 17 · DUNGEON", title = "Wailing Caverns is open to you",
			giver = "5 quests to pick up · Levels 17–22 · The Barrens", badge = "+1.4 LEVELS",
			act = { label = label }, more = { label = "Open in Dungeons" }, off = { label = "Turn these off" } })
		local f, b = CT.frame, CT.frame.Act
		-- The card's padding each side, and the class stripe's width where the look draws it (the house look doesn't).
		local stripe = f.Stripe:IsShown() and 4 or 0
		emit({ label = b.Label:GetText(), bounded = b:GetWidth() <= f:GetWidth() - 28 - stripe,
			complete = not b.Label:IsTruncated(), labelFits = b.Label:GetStringHeight() + 4 <= b:GetHeight(),
			width = b:GetWidth(), height = b:GetHeight() })"#,
		false,
	);
	assert_eq!(out[0]["label"], "Pick up the quests (5 now · 2 from level 20)");
	assert_eq!(out[0]["bounded"], true, "the complete button must fit between the card's left and right padding: {}", out[0]);
	assert_eq!(out[0]["complete"], true, "the count and level must remain readable: {}", out[0]);
	assert_eq!(out[0]["labelFits"], true, "a wrapped label needs enough button height: {}", out[0]);
}

// The stub stores anchors rather than resolving screen coordinates. Resolve these
// button/label rectangles relative to the card so the tests check their actual
// occupied space, including centered labels and buttons beside a preceding row item.
const TOAST_BOUNDS: &str = r#"
local CT, T = Polestar.UI.ClassToast, Polestar.Theme
local function buttonBounds()
	local f, errors, rects, shown = CT.frame, {}, {}, {}
	local fractions = { TOPLEFT = {0, 0}, TOP = {.5, 0}, TOPRIGHT = {1, 0}, LEFT = {0, .5}, CENTER = {.5, .5},
		RIGHT = {1, .5}, BOTTOMLEFT = {0, 1}, BOTTOM = {.5, 1}, BOTTOMRIGHT = {1, 1} }
	local function rect(o)
		if rects[o] then return rects[o] end
		if o == f then return { x = 0, y = 0, w = f:GetWidth(), h = f:GetHeight() } end
		local w, h = o:GetWidth(), o:GetHeight()
		if o:GetObjectType() == "FontString" then
			if w <= 0 then w = o:GetUnboundedStringWidth() end
			if h <= 0 then h = o:GetStringHeight() end
		end
		local point, rel, at, x, y = o:GetPoint(1)
		local r, a, b = rect(rel), fractions[point], fractions[at]
		local result = { x = r.x + r.w * b[1] + x - w * a[1], y = r.y + r.h * b[2] - y - h * a[2], w = w, h = h }
		rects[o] = result
		return result
	end
	for _, name in ipairs({ "Act", "More", "Later", "Off" }) do
		local b = f[name]
		if b:IsShown() then
			local r, label = rect(b), rect(b.Label)
			local left = 14 + (f.Stripe:IsShown() and 4 or 0)
			if r.x < left - .01 or r.x + r.w > f:GetWidth() - 14 + .01 or r.y < 0 or r.y + r.h > f:GetHeight() - 14 + .01 then
				errors[#errors + 1] = name .. " outside card padding"
			end
			if b.Label:IsTruncated() or label.x < r.x - .01 or label.x + label.w > r.x + r.w + .01
				or label.y < r.y - .01 or label.y + label.h > r.y + r.h + .01 or b.Label:GetStringHeight() + 4 > r.h then
				errors[#errors + 1] = name .. " label does not fit"
			end
			for _, other in ipairs(shown) do
				local q = rect(other)
				if math.min(r.x + r.w, q.x + q.w) > math.max(r.x, q.x) + .01 and math.min(r.y + r.h, q.y + q.h) > math.max(r.y, q.y) + .01 then
					errors[#errors + 1] = name .. " overlaps another button"
				end
			end
			shown[#shown + 1] = b
		end
	end
	return errors
end
"#;

#[test]
fn heads_up_action_and_secondary_buttons_keep_complete_labels_in_every_look_and_card_width() {
	let out = run_with(
		&format!(
			r#"{TOAST_BOUNDS}
			local w, cases, failures = Polestar.UI.GuideFrame.frame, 0, {{}}
			-- Longer translations also have to fit the class quest's built-in actions.
			Polestar.L["Open in a new tab"] = "Open this class quest guide in a new tab"
			Polestar.L["Show me"] = "Show me the way to this class quest giver"
			for _, skin in ipairs({{ "polestar", "halo", "hearth", "forever", "blizzard", "classic" }}) do
				Polestar.Set("ui.skin", skin)
				for _, scale in ipairs({{ .8, 1.15, 1.4 }}) do
					Polestar.Set("ui.textSize", scale)
					for _, width in ipairs({{ 260, 620 }}) do
						w:SetWidth(width)
						for _, kind in ipairs({{ "dungeon", "no-action" }}) do
							local m = {{ head = "LEVEL 17 · DUNGEON", title = "Wailing Caverns is open to you", badge = "+1.4 LEVELS",
								giver = "5 quests to pick up · Levels 17–22 · The Barrens", route = "Your route takes you there soon.",
								more = {{ label = "Open these quests and rewards in Dungeons" }},
								off = {{ label = "Turn off these dungeon heads-up reminders" }},
								later = {{ label = "Remind me after I have finished these quests" }} }}
							if kind == "dungeon" then m.act = {{ label = "Pick up the quests (5 now · 2 from level 20)" }} end
							CT.ShowCard(m)
							local errors = buttonBounds()
							cases = cases + 1
							if #errors > 0 then failures[#failures + 1] = {{ skin, scale, width, kind, errors }} end
						end
					end
				end
			end
			emit({{ cases = cases, failures = failures }})"#
		),
		false,
	);
	assert_eq!(out[0]["cases"], 72);
	assert_eq!(out[0]["failures"], json!({}), "each visible button and complete label must stay inside the full card, without overlaps");
}

#[test]
fn heads_up_buttons_reflow_on_resize_and_reset_when_the_card_is_reused() {
	let out = run_with(
		&format!(
			r#"{TOAST_BOUNDS}
			local w = Polestar.UI.GuideFrame.frame
			local label = "Pick up the quests (5 now · 2 from level 20)"
			Polestar.Set("ui.textSize", 1.4)
			w:SetWidth(260)
			CT.ShowCard({{ head = "DUNGEON", title = "Wailing Caverns", act = {{ label = label }}, more = {{ label = "Open in Dungeons" }} }})
			local f, states = CT.frame, {{}}
			local function state()
				states[#states + 1] = {{ width = f.Act:GetWidth(), height = f.Act:GetHeight(), cardHeight = f:GetHeight(), errors = buttonBounds() }}
			end
			state()
			-- SetWidth does not dispatch OnSizeChanged in the stub; the client does.
			w:SetWidth(620); stub.RunScript(w, "OnSizeChanged", 620, w:GetHeight()); state()
			w:SetWidth(260); stub.RunScript(w, "OnSizeChanged", 260, w:GetHeight()); state()
			-- A fresh model reuses the same button and must shed the old wrapped height.
			CT.ShowCard({{ head = "UPDATE", title = "A new version", act = {{ label = "Open" }}, later = {{ label = "Got it" }} }})
			state()
			emit({{ states = states, label = f.Act.Label:GetText(), later = f.Later.Label:GetText(), same = f == CT.frame,
				baseHeight = T.Metric("buttonH", 28) }})"#
		),
		false,
	);
	let states = out[0]["states"].as_array().unwrap();
	for state in states {
		assert_eq!(state["errors"], json!({}), "all resize/reuse states must fit: {state}");
	}
	assert!(states[0]["height"].as_f64().unwrap() > states[1]["height"].as_f64().unwrap(), "the long label wraps only at the narrow width: {states:?}");
	assert!(states[0]["cardHeight"].as_f64().unwrap() > states[1]["cardHeight"].as_f64().unwrap(), "the card grows to contain the taller button and rows");
	assert_eq!(states[0], states[2], "a second narrowing must not retain the wide dimensions");
	assert_eq!(states[3]["height"], out[0]["baseHeight"], "a short replacement label restores the ordinary button height");
	assert_eq!(out[0]["label"], "Open");
	assert_eq!(out[0]["later"], "Got it");
	assert_eq!(out[0]["same"], true);
}

#[test]
fn wrapped_heads_up_buttons_keep_their_actions_and_dismissal_semantics() {
	let out = run_with(
		r#"
		local CT, calls = Polestar.UI.ClassToast, {}
		Polestar.UI.GuideFrame.frame:SetWidth(260)
		Polestar.Set("ui.textSize", 1.4)
		local m = { head = "DUNGEON", title = "Wailing Caverns" }
		for _, key in ipairs({ "act", "more", "off", "later" }) do
			local action = key
			m[key] = { label = "Pick up the quests (5 now · 2 from level 20)", run = function(model)
				calls[#calls + 1] = { action, model == m }
			end }
		end
		CT.ShowCard(m)
		local f = CT.frame
		f.Act:Click(); f.More:Click()
		local kept = f:IsShown() and CT.current == m
		f.Off:Click()
		local offHid = not f:IsShown() and CT.current == nil
		CT.ShowCard(m); f.Later:Click()
		emit({ calls = calls, kept = kept, offHid = offHid, laterHid = not f:IsShown() and CT.current == nil })"#,
		false,
	);
	assert_eq!(out[0], json!({ "calls": [["act", true], ["more", true], ["off", true], ["later", true]], "kept": true, "offHid": true, "laterHid": true }));
}

// Fitz's design for #836, offered from one level below the quests' level (Fitz, 2026-11-10: the game gives many
// 3-5 levels early, and the cards stacked up there). With Leaders of the Fang (914, Horde, level 22, the game gives
// it from 18) not yet taken, 16 is below Wailing Caverns' range; from 17 to 20 one of its three quests still waits
// (two to take: not enough to tell); at 21, one below Leaders of the Fang's level, all three are offered.
#[test]
fn the_card_comes_one_level_below_the_dungeons_quests_level_not_when_the_game_first_gives_them() {
	let out = run(&format!(
		r#"{HEADS_UP}
		log[914] = nil
		local seen = {{}}
		for _, n in ipairs({{ 16, 17, 18, 20, 21 }}) do
			uistub.player.level = n
			levelUp(n)
			local c = card()
			seen[#seen + 1] = c.shown and c.line or false
		end
		emit(seen)"#
	));
	assert_eq!(out[0], json!([false, false, false, false, "3 quests to pick up  ·  Levels 17–24  ·  The Barrens"]));
}

// The heads-up's guide picks up by the same rule, its waiting quest coming back at its offer level; the dungeon's
// page still picks up everything the game gives (Fitz: "still openable early from the menus").
#[test]
fn the_heads_up_s_pick_up_plan_waits_for_one_level_below_a_quest_s_level_the_page_s_does_not() {
	let out = run(&format!(
		r#"{HEADS_UP}
		log[914] = nil
		local D = Polestar.Dungeons
		local function ids(list) local t = {{}} for _, x in ipairs(list) do t[#t + 1] = (x.quest or x).id end table.sort(t) return t end
		local offer, page = D.PickupPlan("wailing-caverns", true), D.PickupPlan("wailing-caverns")
		local w = offer.waiting[1]
		emit({{ offer = ids(offer.take), waiting = {{ w.quest.id, w.level }}, later = offer.later, page = ids(page.take), pageLater = page.later }})"#
	));
	assert_eq!(out[0]["waiting"], json!([914, 21]), "Leaders of the Fang, level 22: from 21");
	assert_eq!(out[0]["later"], 1);
	assert_eq!(out[0]["pageLater"], 0);
	let (offer, page) = (out[0]["offer"].as_array().unwrap(), out[0]["page"].as_array().unwrap());
	assert!(!offer.contains(&json!(914)) && page.contains(&json!(914)), "{offer:?} {page:?}");
	assert_eq!(offer.len() + 1, page.len());
}

// The player's faction only: the Deadmines' one quest is the Alliance's, Leaders of the Fang the Horde's.
#[test]
fn only_dungeons_with_quests_for_the_characters_faction_are_told_and_counted_for_it() {
	let out = run(&format!(
		r#"{HEADS_UP}
		log[914] = nil
		uistub.player.level = 21
		local function list()
			local t = {{}}
			for _, c in ipairs(DT.Candidates(21, "levelup")) do t[#t + 1] = {{ c.key, c.take }} end
			return t
		end
		emit({{ horde = list() }})
		uistub.player.race, uistub.player.class, uistub.player.faction = "Human", "WARRIOR", "Alliance"
		UnitRace = function() return "Human", "Human", 1 end
		UnitFactionGroup = function() return "Alliance", "Alliance" end
		emit({{ alliance = list() }})"#
	));
	assert_eq!(out[0], json!({ "horde": [["wailing-caverns", 3]] }), "the Deadmines has nothing for the Horde");
	assert_eq!(out[1], json!({ "alliance": [["deadmines", 1], ["wailing-caverns", 2]] }), "Leaders of the Fang is not the Alliance's");
}

// Fitz, 2026-11-14 (#2026): a city dungeon is its faction's only, so the heads-up never tells the other faction one
// is open, though its page has quests for them (the Ruins of Lordaeron has Alliance quests; The Hall of Thanes has one
// for both sides). The fixture's Wailing Caverns (quests for both sides) under each city dungeon's key in turn: the
// card is the owners' only, and the Deadmines (the Alliance's quest) stays as it was.
#[test]
fn the_dungeon_heads_up_never_tells_the_other_faction_about_a_city_dungeon() {
	let as_key = |key: &str| {
		let f = fixture("dungeons.json");
		let (mut codex, mut inputs) = (f["codex"].clone(), f["inputs"].clone());
		let mut wc = codex["instances"].as_object_mut().unwrap().remove("wailing-caverns").unwrap();
		wc["key"] = json!(key);
		codex["instances"][key] = wc;
		for d in inputs["forever"]["dungeons"]["dungeons"].as_array_mut().unwrap() {
			if d["key"] == "wailing-caverns" {
				d["key"] = json!(key);
			}
		}
		pack_of(&codex, &inputs)
	};
	let script = format!(
		r#"{HEADS_UP}
		log[914] = nil
		uistub.player.level = 21
		local function list()
			local t = {{}}
			for _, c in ipairs(DT.Candidates(21, "any")) do t[#t + 1] = c.key end
			table.sort(t)
			return t
		end
		emit({{ horde = list() }})
		uistub.player.race, uistub.player.class, uistub.player.faction = "Human", "WARRIOR", "Alliance"
		UnitRace = function() return "Human", "Human", 1 end
		UnitFactionGroup = function() return "Alliance", "Alliance" end
		emit({{ alliance = list() }})"#
	);
	let rol = run_pack(&script, Some(as_key("ruins-of-lordaeron")));
	assert_eq!(rol[0], json!({ "horde": ["ruins-of-lordaeron"] }), "the Undercity's dungeon is the Horde's");
	assert_eq!(rol[1], json!({ "alliance": ["deadmines"] }), "never the Ruins of Lordaeron for the Alliance");
	let hot = run_pack(&script, Some(as_key("the-hall-of-thanes")));
	assert_eq!(hot[0], json!({ "horde": {} }), "never The Hall of Thanes (Ironforge) for the Horde");
	assert_eq!(hot[1], json!({ "alliance": ["deadmines", "the-hall-of-thanes"] }), "Ironforge's dungeon is the Alliance's");
}

// "Pick up the quests" builds the dungeon's real pick-up guide and opens it in a new tab beside the leveling guide.
#[test]
fn pick_up_the_quests_opens_the_dungeons_pick_up_guide_in_a_new_tab() {
	let out = run(&format!(
		r#"{HEADS_UP}
		Polestar.Dungeons.PickUp = pickUp
		-- The fake Engine opens only its sample guides: let it open the registered pick-up guide too.
		setmetatable(uistub.guides, {{ __index = function(_, k) return uistub.realGuides.Get(k) end }})
		uistub.openTabs({{ {{ uistub.elwynn, 1 }} }}, 1)
		levelUp(20)
		CT.frame.Act:Click()
		local g = Polestar.Engine.GetGuide()
		local tabs, accepts = {{}}, {{}}
		for i, t in ipairs(Polestar.Engine.GetTabs()) do tabs[i] = t.guideId end
		for _, st in ipairs(g and g.steps or {{}}) do
			for _, goal in ipairs(st.goals or {{}}) do if goal.t == "accept" then accepts[#accepts + 1] = goal.quest end end
		end
		table.sort(accepts)
		emit({{ active = g and g.id or false, tabs = tabs, accepts = accepts, card = card().shown, ui = Polestar.Get("ui.shown") }})"#
	));
	assert_eq!(
		out[0],
		json!({ "active": "lookup/pickup/wailing-caverns", "tabs": ["forever/alliance/human/01-elwynn-forest", "lookup/pickup/wailing-caverns"], "accepts": [959, 1486, 90001, 90002, 90003], "card": false, "ui": true })
	);
}

// The nudge to the Dungeons section: "Open in Dungeons" opens the dungeon's page in the hub.
#[test]
fn open_in_dungeons_shows_the_dungeons_page_in_the_hub() {
	let out = run(&format!(
		r#"{HEADS_UP}
		levelUp(20)
		CT.frame.More:Click()
		emit({{ section = P.Section(), page = DS.Page() or false, card = card().shown, seen = Polestar.CharState().dungeonToastSeen }})"#
	));
	assert_eq!(out[0], json!({ "section": "Dungeons", "page": "wailing-caverns", "card": false, "seen": { "wailing-caverns": true } }));
}

// A level-up while the guide window is hidden: the card waits for the window and the dungeon is told only once
// it has been on screen, so a /reload before then doesn't lose it.
#[test]
fn with_the_guide_window_hidden_the_card_waits_for_it_and_the_dungeon_is_told_once_shown() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local w = Polestar.UI.GuideFrame.frame
		local function told() return (Polestar.CharState().dungeonToastSeen or {{}})["wailing-caverns"] or false end
		w:Hide()
		levelUp(20)
		emit({{ shown = card().shown, told = told() }})
		w:Show()
		stub.advance(1)
		emit({{ shown = card().dungeon or false, told = told() }})"#
	));
	assert_eq!(out[0], json!({ "shown": false, "told": false }));
	assert_eq!(out[1], json!({ "shown": "wailing-caverns", "told": true }));
}

// The Codex (7 MB) never loads for the login or hand-in checks: at login the check waits until something
// else loads it (a level-up, Lookup, the dungeon page); a level-up loads it.
#[test]
fn the_login_and_hand_in_checks_never_load_the_codex_the_login_one_runs_once_it_is_loaded() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local X = Polestar.Codex
		uistub.player.level = 19
		local start = X.IsLoaded()
		stub.fire("QUEST_TURNED_IN", 914)
		stub.advance(5)
		emit({{ start = start, loaded = X.IsLoaded(), shown = card().shown }})
		X.Load()
		stub.advance(2)
		emit({{ loaded = X.IsLoaded(), shown = card().dungeon or false, head = card().head or false }})"#
	));
	assert_eq!(out[0], json!({ "start": false, "loaded": false, "shown": false }));
	assert_eq!(out[1], json!({ "loaded": true, "shown": "wailing-caverns", "head": "Level 19 · Dungeon" }));
}

// Fitz (2026-11-07): The Hall of Thanes is in Ironforge; Horde can do it, but only through Ironforge. The level 20
// Tauren's heads-up for it says so in the warning colour and leads with the dungeon's page, the pick-up guide
// second; Wailing Caverns' card is as before.
#[test]
fn a_dungeon_whose_entrance_is_in_the_other_factions_land_says_so_on_the_heads_up_and_leads_with_its_page() {
	let out = run(&format!(
		r#"{HEADS_UP}
		local m = DT.Model({{ key = "the-hall-of-thanes", name = "The Hall of Thanes", level = 15, take = 1, minLevel = 13, maxLevel = 20, zoneName = "Ironforge" }})
		local w = DT.Model({{ key = "wailing-caverns", name = "Wailing Caverns", level = 20, take = 2, minLevel = 17, maxLevel = 24, zoneName = "The Barrens" }})
		emit({{ line = m.giver, act = m.act.label, more = m.more.label, wline = w.giver, wact = w.act.label }})"#
	));
	let out = &out[0];
	let line = text(&out["line"]);
	assert!(line.starts_with("1 quest to pick up  ·  Levels 13–20  ·  Ironforge\n|c"), "the facts, then a coloured line: {line}");
	assert!(line.ends_with("Entrance in Alliance territory (in Ironforge)|r"), "{line}");
	assert_eq!(out["act"], "Open in Dungeons");
	assert_eq!(out["more"], "Pick up the quests");
	assert_eq!(out["wline"], "2 quests to pick up  ·  Levels 17–24  ·  The Barrens");
	assert_eq!(out["wact"], "Pick up the quests");
}

// #1730 (danagar, Alliance, Shadowfang Keep): The Orb of Soran'ruk is the Warlocks' quest, and its card said so
// nowhere: he worked it out from the rewards. The page's quests came without classes (the journal fills them only
// from dungeons.json), so who a quest is for now comes from the Codex quest's class and race masks. Each card says
// "Warlock only" with the class in its colour (races too: "Tauren only"). The player's faction view omits quests
// they cannot take; All still shows their requirements and muted states. Here Deviate Hides (1486) is made the Warlocks' and Trouble at the
// Docks (959) the Taurens'; the character is a Tauren Druid, then a Tauren Warlock.
#[test]
fn a_quest_only_some_classes_or_races_may_take_says_who_it_is_for_and_one_not_for_you_says_so_1730() {
	let f = fixture("dungeons.json");
	let mut codex = f["codex"].clone();
	codex["quests"]["1486"]["classes"] = json!(256);
	codex["quests"]["959"]["races"] = json!(32);
	codex["quests"]["959"]["repeatable"] = json!(true);
	let script = r#"
		local function card(id)
			local b = block(id)
			if not b then return false end
			local repeatable = rawget(b, "Repeatable")
			return { meta = b.Meta:GetText(), plain = plain(b.Meta:GetText()), state = b.State:IsShown() and b.State.Text:GetText() or false,
				title = { b.Title:GetTextColor() }, repeatable = repeatable and repeatable:IsShown() and repeatable.Text:GetText() or false }
		end
		local Lk = Polestar.Lookup
		local function lookup(id) local _, text = Lk.QuestBlock(Polestar.Codex.Quest(id), Lk.PlayerInfo()) return text or false end
		Polestar.Dungeons.Open("wailing-caverns")
		local personal = { druid = card(1486), repeatable = card(959).repeatable }
		DS.SetFaction("All")
		local druid = { hides = card(1486), docks = card(959), lookup = lookup(1486) }
		uistub.player.class = "WARLOCK"
		DS.SetFaction("Horde")
		local warlock = { hides = card(1486), docks = card(959), lookup = lookup(1486) }
		uistub.player.race = "Orc"
		DS.SetFaction("All")
		local orc = { docks = card(959), lookup = lookup(959) }
		DS.SetFaction("Horde")
		personal.orc = card(959)
		emit({ druid = druid, warlock = warlock, orc = orc, personal = personal })"#;
	let out = run_pack(script, Some(pack_of(&codex, &f["inputs"]))).remove(0);
	let (druid, warlock, orc) = (&out["druid"], &out["warlock"], &out["orc"]);
	let meta = druid["hides"]["meta"].as_str().unwrap();
	assert!(is_match(druid["hides"]["plain"].as_str().unwrap(), "Warlock only"), "{meta}");
	assert!(is_match(meta, r"\|cff[0-9a-f]{6}Warlock\|r only"), "the class in its colour: {meta}");
	assert_eq!(druid["hides"]["state"], "Not for your class");
	assert_ne!(druid["hides"]["title"], warlock["hides"]["title"], "muted for the Druid, the difficulty colour for the Warlock");
	assert_eq!(druid["lookup"], "Warlock only", "Lookup's row says who it is for, not only that it isn't yours");
	assert!(is_match(druid["docks"]["plain"].as_str().unwrap(), "Tauren only"), "{}", druid["docks"]["plain"]);
	assert_eq!(druid["docks"]["state"], false, "a Tauren may take it");
	assert!(is_match(warlock["hides"]["plain"].as_str().unwrap(), "Warlock only"), "still says who it is for");
	assert_eq!(warlock["hides"]["state"], false, "a Warlock may take it: no chip");
	assert_eq!(warlock["lookup"], false);
	assert_eq!(orc["docks"]["state"], "Not for your race");
	assert_eq!(orc["lookup"], "Tauren only");
	assert_eq!(druid["docks"]["repeatable"], "Repeatable");
	assert_eq!(out["personal"], json!({ "druid": false, "orc": false, "repeatable": false }));
}

#[test]
fn personal_quest_list_keeps_old_objectives_and_distinct_rewards_and_folds_outdoor_errands_into_the_chain() {
	let out = run(r#"
		local D = Polestar.Dungeons
		assert(D.Load())
		D.Register("dungeon", { sample = { name = "Sample", kind = "dungeon", minLevel = 20, maxLevel = 24, quests = { A = 6, H = 6 } } }, { sample = [[return {
			quests = {
				{ id = 91001, title = "An errand", start = { kind = "npc", map = 1413 }, finish = { kind = "npc", map = 1413 } },
				{ id = 91002, title = "An objective", objective = "Do something", start = { kind = "npc", map = 1413 }, finish = { kind = "npc", map = 1413 } },
				{ id = 91003, title = "Dungeon quest", chain = { 91001, 91002 } },
				{ id = 91004, title = "Exchange", closedBy = { 91005, 91006 }, rewards = { items = { { id = 12 } } } },
				{ id = 91005, title = "Exchange", closedBy = { 91004 }, rewards = { items = { { id = 12 } } } },
				{ id = 91006, title = "Exchange", closedBy = { 91004 }, rewards = { items = { { id = 13 } } } },
			},
		}]] })
		local function ids(quests)
			local out = {}
			for _, q in ipairs(quests) do out[#out + 1] = q.id end
			return out
		end
		local first = ids(D.JournalQuests("sample", "H"))
		log[91005] = true
		D.Open()
		local card
		for _, c in ipairs(DS.cards) do
			if c:IsShown() and c.psKey == "sample" then card = c end
		end
		local stats = card.Stats:GetText()
		card:Click()
		emit({ first = first, logged = ids(D.JournalQuests("sample", "H")), all = ids(D.JournalQuests("sample")),
			focus = ids(D.JournalQuests("sample", "H", 91001)), raw = ids(D.Quests("sample", "H")),
			stats = stats, shown = DS.Shown().quests })"#);
	let out = &out[0];
	assert_eq!(out["first"], json!([91002, 91003, 91004, 91006]));
	assert_eq!(out["logged"], json!([91002, 91003, 91005, 91006]));
	assert_eq!(out["focus"], json!([91001, 91002, 91003, 91005, 91006]));
	assert_eq!(out["all"], json!([91001, 91002, 91003, 91004, 91005, 91006]));
	assert_eq!(out["raw"], out["all"]);
	assert_eq!(out["shown"], 4);
	assert!(is_match(out["stats"].as_str().unwrap(), "4 quests$"), "{}", out["stats"]);
}

// Fitz, 2026-11-13: never offer a dungeon too low. "For your level" starts at a dungeon's floor (the level its
// run in the route starts at: its range's bottom or where players who killed a boss there entered, whichever is
// higher), not its range's bottom, and the page's group size is the Group Finder's: 5 for the Deadmines and
// Sunken Temple (the old Map table's 10 and 20 were caps), 5-10 for Blackrock Spire's two wings.
#[test]
fn for_your_level_starts_at_the_floor_and_the_page_shows_the_group_finders_size() {
	let out = run(r#"
		Polestar.Dungeons.Load()
		Polestar.Dungeons.Register("dungeon", {
			deadmines = { name = "Deadmines", kind = "dungeon", minLevel = 17, maxLevel = 26, floor = 19.6, players = 5, zoneName = "Westfall" },
			["sunken-temple"] = { name = "Sunken Temple", kind = "dungeon", minLevel = 50, maxLevel = 60, floor = 50, players = 5, zoneName = "Swamp of Sorrows" },
			["blackrock-spire"] = { name = "Blackrock Spire", kind = "dungeon", minLevel = 55, maxLevel = 60, floor = 55, players = 5, playersMax = 10, zoneName = "Searing Gorge" },
		}, { deadmines = "return {}", ["sunken-temple"] = "return {}", ["blackrock-spire"] = "return {}" })
		local function at(level)
			uistub.player.level = level
			Polestar.Dungeons.Open()
			DS.SetFaction("All")
			DS.SetBand("level")
			return cardNames()
		end
		local function sub(key)
			Polestar.Dungeons.Open(key)
			local _, _, pg = DS.Frames()
			return pg.Sub:GetText()
		end
		emit({ at19 = at(19), at20 = at(20), dm = sub("deadmines"), st = sub("sunken-temple"), brs = sub("blackrock-spire"),
			floor = Polestar.Dungeons.Get("deadmines").floor, best = Polestar.Dungeons.BestAt("deadmines") })"#);
	let out = &out[0];
	assert!(!strs(&out["at19"]).iter().any(|n| n == "Deadmines"), "19 is in the Deadmines' 17-26 but under its floor 19.6: {}", out["at19"]);
	assert!(strs(&out["at20"]).iter().any(|n| n == "Deadmines"), "from the floor up: {}", out["at20"]);
	assert_eq!(out["floor"], 19.6);
	assert!(out["best"].as_i64().unwrap() >= 20, "best at never under the floor: {}", out["best"]);
	assert!(out["dm"].as_str().unwrap().contains("5 players"), "{}", out["dm"]);
	assert!(out["st"].as_str().unwrap().contains("5 players"), "{}", out["st"]);
	assert!(out["brs"].as_str().unwrap().contains("5\u{2013}10 players") || out["brs"].as_str().unwrap().contains("5-10 players"), "{}", out["brs"]);
}

// Fitz, 2026-11-13: never offer a dungeon too low. With players' recorded entries setting Wailing Caverns' floor at
// 20.3 (71 people with a boss kill, a quarter of them under 20.3: the Codex's `levels_of`), a level 20 character, inside
// its 17-24 range but under the floor, sees it neither in "For your level" nor on the card that says it is open; the
// card comes at its best-at level, which never sits under the floor.
#[test]
fn between_the_range_and_the_floor_players_recorded_entries_set_neither_the_hub_nor_the_card_offers_the_dungeon() {
	let f = fixture("dungeons.json");
	let mut inputs = f["inputs"].clone();
	inputs["recordedDungeons"] = json!({ "43": { "people": 71, "p25": 20.3, "p90": 25.6 } });
	let out = run_pack(
		&format!(
			r#"{HEADS_UP}
		local function keys(list) local t = {{}} for _, c in ipairs(list) do t[#t + 1] = c.key end return t end
		Polestar.Dungeons.Load()
		local best = Polestar.Dungeons.BestAt("wailing-caverns")
		uistub.player.level = 20
		Polestar.Dungeons.Open()
		DS.SetFaction("All")
		DS.SetBand("level")
		emit({{ floor = Polestar.Dungeons.Get("wailing-caverns").floor, best = best, hub20 = cardNames(),
			card20 = keys(DT.Candidates(20, "any")), cardBest = keys(DT.Candidates(best, "any")) }})"#
		),
		Some(pack_of(&f["codex"], &inputs)),
	);
	let out = &out[0];
	assert_eq!(out["floor"], 20.3);
	assert!(out["best"].as_f64().unwrap() >= 21.0, "best at never under the floor: {}", out["best"]);
	assert!(!strs(&out["hub20"]).iter().any(|n| n == "Wailing Caverns"), "level 20, under the floor 20.3: not for your level: {}", out["hub20"]);
	assert!(!strs(&out["card20"]).iter().any(|k| k == "wailing-caverns"), "and no card: {}", out["card20"]);
	assert!(strs(&out["cardBest"]).iter().any(|k| k == "wailing-caverns"), "the card at its best-at level: {}", out["cardBest"]);
}

// ---------------------------------------------------------------------------
// The dungeon line under a grind step (UI/DungeonToast.lua, DT.GrindLine; the guide window's card)
// ---------------------------------------------------------------------------

// A leveling guide whose first step grinds to 21 (a goto done, then `level 21`), its second a hand-in; the
// level 20 Tauren has the fixture's Wailing Caverns attunement (need: each; 90003 and 90004 done), so Wailing Caverns
// (17-24, best at 19, four Horde quests) fits; the Deadmines' one quest is the Alliance's. grindGuide(id, o):
// o.faction, o.category, o.note (the step's tip), o.only (the step's), o.status (the level goal's).
const GRIND: &str = r#"
local DT, GF = Polestar.UI.DungeonToast, Polestar.UI.GuideFrame
UnitLevel = function() return uistub.player.level end
UnitFactionGroup = function() return uistub.player.faction, uistub.player.faction end
done[90003], done[90004] = true, true
local function G(t, f) f.t = t; return f end
local function grindGuide(id, o)
	o = o or {}
	uistub.guides[id] = { id = id, pack = "guides", title = "The Barrens", faction = o.faction or "Horde", minLevel = 17, maxLevel = 23,
		category = o.category or "Leveling", zone = 1413, zoneName = "The Barrens", author = "Polestar", version = 1, steps = {
		{ title = "Level 21", note = o.note, only = o.only, goals = {
			G("goto", { verb = "Go to", subject = "the Stagnant Oasis", subjectKind = "place", map = 1413, x = 55, y = 42, status = "done" }),
			G("level", { verb = "Reach level", subject = "21", subjectKind = "level", level = 21, map = 1413, x = 55, y = 42, status = o.status or "active", xpLeft = 4200 }),
		} },
		{ title = "Crossroads", goals = {
			G("turnin", { verb = "Turn in", subject = "Disciples of Naralex", subjectKind = "quest", quest = 870, npc = 3448, npcName = "Tonga Runetotem", map = 1413, x = 52, y = 31, status = "pending" }),
		} },
	} }
	table.insert(uistub.order, id)
end
local function dungeonLine()
	for _, l in ipairs(GF.lines) do if l:IsShown() and l.psKey == "dungeon" then return l end end
end
local function said()
	local l = dungeonLine()
	return l and l.Text:GetText() or false
end
local function show(id, step)
	uistub.openTabs({ { id, step or 1 } }, 1)
	Polestar.Set("ui.shown", true)
	stub.advance(0.5)
	GF.Render()
end
"#;

const WC_LINE: &str = "Or run Wailing Caverns (17–24) with a group: 2 quests to pick up first.";

// Fitz (0.4.0): "If we have to suggest a grinding step ... also say: hey, you can do a dungeon for some extra levels",
// and "maybe do a dungeon WITH DUNGEON QUESTS, people are usually happy to do it". The line waits for the Codex
// (never loads it: 7 MB), then sits right under the level goal's row with the dungeon glyph and a chevron that points
// on, saying the quests to pick up first; hovered, its levels and zone; a click opens the dungeon's page in Dungeons
// (its Quests tab) and nothing else: no Engine call (the step, the route and the arrow stay).
#[test]
fn a_grind_step_offers_a_dungeon_at_your_level_under_its_level_goal_and_a_click_opens_its_page_in_dungeons() {
	let out = run(&format!(
		r#"{GRIND}
		grindGuide("t/grind")
		show("t/grind")
		local before = said()
		Polestar.Codex.Load()
		local l = dungeonLine()
		local _, under = l:GetPoint(1)
		emit({{ before = before, codex = Polestar.Codex.IsLoaded(), text = l.Text:GetText(), under = under and under.psGoal and under.psGoal.t or false,
			icon = l.Icon:GetTexture() == Polestar.Theme.Media("icon-dungeon"), chevron = l.Chevron:GetTexture() == Polestar.Theme.Media("chevron-right") }})
		stub.RunScript(l, "OnEnter")
		local tip, shown = GameTooltip.lines, GameTooltip:IsShown()
		stub.RunScript(l, "OnLeave")
		emit({{ tip = tip, shown = shown, left = GameTooltip:IsShown() }})
		local opened, open = {{}}, Polestar.Dungeons.Open
		Polestar.Dungeons.Open = function(k) opened[#opened + 1] = k return true end
		local calls = #uistub.calls
		l:Click()
		emit({{ opened = opened, engine = #uistub.calls - calls, step = Polestar.Engine.GetStepIndex(), still = said() }})"#
	));
	assert_eq!(out[0], json!({ "before": false, "codex": true, "text": WC_LINE, "under": "level", "icon": true, "chevron": true }));
	assert_eq!(out[1], json!({ "tip": ["Wailing Caverns", "Levels 17–24  ·  The Barrens", "Click to see its quests in Dungeons"], "shown": true, "left": false }));
	assert_eq!(out[2], json!({ "opened": ["wailing-caverns"], "engine": 0, "step": 1, "still": WC_LINE }), "a suggestion: no route change");
}

// Only an open `level` goal on the current step of a leveling guide: not the hand-in step, not a level goal already
// reached (or covered by finished quests), not a class's own step, not a reputation guide's level goal.
#[test]
fn no_dungeon_line_on_other_steps_a_reached_level_a_class_step_or_outside_leveling_guides() {
	let out = run(&format!(
		r#"{GRIND}
		Polestar.Codex.Load()
		grindGuide("t/grind")
		grindGuide("t/done", {{ status = "done" }})
		grindGuide("t/class", {{ only = {{ classes = {{ "DRUID" }} }} }})
		grindGuide("t/rep", {{ category = "Reputation" }})
		local out = {{}}
		show("t/grind"); out.grind = said()
		show("t/grind", 2); out.turnin = said()
		show("t/done"); out.reached = said()
		show("t/class"); out.classStep = said()
		show("t/rep"); out.reputation = said()
		show("t/grind"); out.back = said()
		local E = Polestar.Engine
		local v = E.GetStepView(1)
		v.goals[2].handInFirst = true
		out.covered = DT.GrindLine(E.GetGuide(), v, v.goals[2]) or false
		emit(out)"#
	));
	assert_eq!(out[0], json!({ "grind": WC_LINE, "turnin": false, "reached": false, "classStep": false, "reputation": false, "back": WC_LINE, "covered": false }));
}

// None when no dungeon fits the level now (under Wailing Caverns' floor 17, past its top 24; Blackmaw Hold 55-60 is
// far off), when its attunement every player needs is missing, or when the dungeon heads-ups or the Dungeons
// module are turned off; back when they are turned on again.
#[test]
fn no_dungeon_line_when_none_fits_the_level_one_cannot_be_entered_or_the_dungeon_heads_ups_are_off() {
	let out = run(&format!(
		r#"{GRIND}
		Polestar.Codex.Load()
		grindGuide("t/grind")
		show("t/grind")
		local function at(n) local p = DT.GrindPick(n, "H", nil, nil) return p and p.key or false end
		local out = {{ l14 = at(14), l16 = at(16), l17 = at(17), l24 = at(24), l25 = at(25), l40 = at(40), l57 = at(57) }}
		-- Blackmaw Hold has no quests: the line says the climb instead.
		out.noQuests = DT.GrindPick(57, "H", nil, nil).text
		done[90003], done[90004] = nil, nil
		out.noAttune = at(20)
		done[90003], done[90004] = true, true
		Polestar.Set("dungeons.headsUp", false); out.off = said()
		Polestar.Set("dungeons.headsUp", true); out.on = said()
		Polestar.Set("dungeons.enabled", false); out.dungeonsOff = said()
		Polestar.Set("dungeons.enabled", true); out.dungeonsOn = said()
		uistub.player.level = 25
		stub.fire("PLAYER_LEVEL_UP", 25)
		stub.advance(1)
		out.past = said()
		emit(out)"#
	));
	assert_eq!(
		out[0],
		json!({ "l14": false, "l16": false, "l17": "wailing-caverns", "l24": "wailing-caverns", "l25": false, "l40": false, "l57": "blackmaw-hold",
			"noQuests": "Or run Blackmaw Hold (55–60) with a group for a faster climb.", "noAttune": false, "off": false, "on": WC_LINE, "dungeonsOff": false, "dungeonsOn": WC_LINE, "past": false })
	);
}

// Faction-correct: the Horde never gets the Deadmines (its one quest is the Alliance's): nothing at 26, past Wailing
// Caverns' top; the Alliance gets Wailing Caverns while it fits with quests to pick up (the Deadmines suits 20 best
// but its quest isn't offered yet), then the Deadmines at 26, on the window too. A dungeon the step's tip already
// names comes first (the guide's own "run Wailing Caverns instead").
#[test]
fn the_dungeon_line_is_faction_correct_and_prefers_the_dungeon_the_steps_tip_names() {
	let out = run(&format!(
		r#"{GRIND}
		Polestar.Codex.Load()
		local function at(n, side, note) local p = DT.GrindPick(n, side, nil, note) return p and p.key or false end
		local horde = {{ at(17, "H"), at(20, "H"), at(26, "H") }}
		-- The pick-up plan reads the character: an Alliance one for the Alliance's picks.
		uistub.player.race, uistub.player.faction = "Human", "Alliance"
		emit({{ horde = horde, alliance = {{ at(17, "A"), at(20, "A"), at(26, "A") }},
			named = at(20, "A", "Short of 21? Or, with a group, run Wailing Caverns instead.") }})
		uistub.player.level = 26
		grindGuide("t/alliance", {{ faction = "Alliance" }})
		show("t/alliance")
		emit({{ alliance = said() }})"#
	));
	assert_eq!(out[0], json!({ "horde": ["wailing-caverns", "wailing-caverns", false], "alliance": ["wailing-caverns", "wailing-caverns", "deadmines"], "named": "wailing-caverns" }));
	assert_eq!(out[1], json!({ "alliance": "Or run The Deadmines (17–26) with a group: 1 quest to pick up first." }));
}

// Worked out when the step changes, not at each repaint: fifty repaints of the card (kills, a timed quest's clock)
// read the dungeon list once and ask the pick-up plan once; the cached answer costs no memory; the line has no
// OnUpdate. A level-up works it out again.
#[test]
fn the_dungeon_line_is_worked_out_once_per_step_and_level_not_at_each_repaint() {
	let out = run(&format!(
		r#"{GRIND}
		Polestar.Codex.Load()
		grindGuide("t/grind")
		local Dg = Polestar.Dungeons
		-- The dungeon heads-up's own checks (at login, at a level-up) read the list too: kept out of this count.
		DT.Candidates = function() return {{}} end
		local list, plan = Dg.List, Dg.PickupPlan
		local n = {{ list = 0, plan = 0 }}
		Dg.List = function(...) n.list = n.list + 1 return list(...) end
		Dg.PickupPlan = function(...) n.plan = n.plan + 1 return plan(...) end
		show("t/grind")
		local first = {{ list = n.list, plan = n.plan, line = said() }}
		for _ = 1, 50 do GF.Update(); GF.Refill() end
		stub.advance(5)
		local after = {{ list = n.list, plan = n.plan }}
		local E = Polestar.Engine
		local v, g = E.GetStepView(1), E.GetGuide()
		DT.GrindLine(g, v, v.goals[2])
		collectgarbage("collect")
		local k0 = collectgarbage("count")
		for _ = 1, 10000 do DT.GrindLine(g, v, v.goals[2]) end
		local kib = collectgarbage("count") - k0
		uistub.player.level = 21
		stub.fire("PLAYER_LEVEL_UP", 21)
		local syncLevelUp = n.list
		stub.advance(1)
		emit({{ first = first, after = after, kib = kib < 1, onUpdate = dungeonLine():GetScript("OnUpdate") ~= nil, syncLevelUp = syncLevelUp, levelUp = n.list }})"#
	));
	assert_eq!(out[0], json!({ "first": { "list": 1, "plan": 1, "line": WC_LINE }, "after": { "list": 1, "plan": 1 }, "kib": true, "onUpdate": false, "syncLevelUp": 1, "levelUp": 2 }));
}

// #4082: PLAYER_LEVEL_UP must not synchronously run DungeonToast grind-line refills inside the
// level-up burst frame, back-to-back level-ups coalesce into one refill and one heads-up check,
// and checkSoon reuses the completed candidate list without running DT.Candidates a second time.
#[test]
fn level_up_defers_grind_refill_coalesces_back_to_back_dings_and_skips_duplicate_candidates_pass() {
	let out = run(&format!(
		r#"{GRIND}
		Polestar.Codex.Load()
		grindGuide("t/grind")
		show("t/grind")
		local Dg = Polestar.Dungeons
		local list, cands = Dg.List, DT.Candidates
		local n = {{ list = 0, cands = 0, levels = {{}} }}
		Dg.List = function(...) n.list = n.list + 1 return list(...) end
		DT.Candidates = function(lvl, mode, qid)
			n.cands = n.cands + 1
			n.levels[#n.levels + 1] = lvl
			return cands(lvl, mode, qid)
		end
		-- Enable Nav budget path so checkSoon exercises the WithKept -> Candidates pass.
		Polestar.Nav = {{
			EstimateKnown = function() return true end,
			EstimateTravel = function(from, to) return Polestar.DirectTravelCost(from, to) end,
		}}
		-- Two back-to-back dings (19 -> 20, 0.2s apart): neither runs DungeonToast synchronously.
		uistub.player.level = 19
		stub.fire("PLAYER_LEVEL_UP", 19)
		local afterFirstSync = {{ list = n.list, cands = n.cands }}
		stub.advance(0.2)
		uistub.player.level = 20
		stub.fire("PLAYER_LEVEL_UP", 20)
		local afterSecondSync = {{ list = n.list, cands = n.cands }}
		-- After the 0.6s grind debounce (at t=0.8s): one coalesced grind refill, still before the 1.5s toast.
		stub.advance(0.6)
		local afterGrind = {{ list = n.list, cands = n.cands, line = said() }}
		-- After the 1.5s toast delay from the second ding: one coalesced toast check at level 20,
		-- and DT.Candidates runs only once (no duplicate second pass inside DT.Check).
		stub.advance(2.0)
		local ct = Polestar.UI.ClassToast
		emit({{
			afterFirstSync = afterFirstSync,
			afterSecondSync = afterSecondSync,
			afterGrind = afterGrind,
			cands = n.cands,
			levels = n.levels,
			dungeon = ct.current and ct.current.dungeon or false,
		}})"#
	));
	let o = &out[0];
	assert_eq!(o["afterFirstSync"], json!({ "list": 0, "cands": 0 }), "no synchronous work on first PLAYER_LEVEL_UP: {o}");
	assert_eq!(o["afterSecondSync"], json!({ "list": 0, "cands": 0 }), "no synchronous work on second PLAYER_LEVEL_UP: {o}");
	assert_eq!(o["afterGrind"]["list"], 1, "grind refill ran once after debounce (coalesced): {o}");
	assert_eq!(o["afterGrind"]["cands"], 0, "toast check has not run yet at 0.8s: {o}");
	assert_eq!(o["afterGrind"]["line"], WC_LINE);
	assert_eq!(o["cands"], 1, "coalesced into one toast check AND no duplicate DT.Candidates call: {o}");
	assert_eq!(o["levels"], json!([20]), "toast check ran at the latest level (20): {o}");
	assert_eq!(o["dungeon"], "wailing-caverns");
}

// Quests first, then the nearest givers (Fitz: "where quests start outside, prefer the dungeon whose quest givers are
// nearest"): with quests to pick up for both Wailing Caverns and the Deadmines (plans written here, givers on one
// continent), the Alliance 22 grinding at the origin gets the one whose nearest giver is closer, whichever that is;
// one without quests comes after any with them, however near.
#[test]
fn of_the_dungeons_with_quests_the_line_prefers_the_one_whose_quest_givers_are_nearest_the_grind() {
	let out = run(&format!(
		r#"{GRIND}
		Polestar.Codex.Load()
		uistub.player.race, uistub.player.faction = "Human", "Alliance"
		Polestar.Compat.MapToWorld = function(map, x, y) return 1, x, y end
		local givers = {{}}
		Polestar.Dungeons.PickupPlan = function(key)
			local take = {{}}
			for _, g in ipairs(givers[key] or {{}}) do take[#take + 1] = {{ giver = {{ map = 1440, x = g[1], y = g[2] }} }} end
			return {{ take = take }}
		end
		local spot = {{ map = 1440, x = 0, y = 0 }}
		local function at() local p = DT.GrindPick(22, "A", spot, nil) return p and (p.key .. ":" .. p.take) or false end
		local out = {{}}
		givers = {{ ["wailing-caverns"] = {{ {{ 50, 50 }}, {{ 40, 40 }} }}, deadmines = {{ {{ 10, 10 }} }} }}
		out.deadminesNearer = at()
		givers = {{ ["wailing-caverns"] = {{ {{ 50, 50 }}, {{ 3, 4 }} }}, deadmines = {{ {{ 10, 10 }} }} }}
		out.cavernsNearer = at()
		givers = {{ ["wailing-caverns"] = {{ {{ 80, 80 }} }}, deadmines = {{}} }}
		out.onlyQuests = at()
		emit(out)"#
	));
	assert_eq!(out[0], json!({ "deadminesNearer": "deadmines:1", "cavernsNearer": "wailing-caverns:2", "onlyQuests": "wailing-caverns:1" }));
}

// #4948 (Riverglades, "Level 44 at the pirates": about 5,800 XP an hour, nearly 23 hours to go): when the grind would
// take over an hour at the player's pace (the XP tracker's rate), the dungeon leads the step, its line above the level
// goal's row with what its quests give toward the level, and the goal's row follows with the grind's time. A short
// grind stays as it was: the goal's row, then "Or run ...", no time. Once it leads it keeps leading down to 50
// minutes, so a rate moving a little around the hour does not swap the rows at every kill. With no rate (the
// tracker off, or nothing earned yet), as it was. The step's 4,200 XP to go: at 3,000 XP an hour 1h 24m.
#[test]
fn t_4948_a_grind_of_over_an_hour_leads_with_the_dungeon_and_the_grind_follows_with_its_time() {
	let mut files: Vec<&str> = FILES.to_vec();
	files.push("QoL/QoL.xml");
	let out = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: pack().stub_lua,
		addons: vec![Addon::files("Polestar", &files)],
		script: format!(
			r#"uistub.install()
stub.login()
{SETUP}
{GRIND}
Polestar.Codex.Load()
grindGuide("t/grind")
local rate = 3000
Polestar.QoL.GetXPStats = function() return rate and {{ rate = rate }} or nil end
-- The level goal's row: what it reads under it, and whether the dungeon line sits above it (the row hangs under it).
local function card()
	show("t/grind")
	local d = dungeonLine()
	for _, r in ipairs(GF.rows) do
		if r:IsShown() and r.psGoal and r.psGoal.t == "level" then
			local _, over = r:GetPoint(1)
			return {{ line = d and d.Text:GetText() or false, first = d ~= nil and over == d, sub = r.Sub:IsShown() and r.Sub:GetText() or false }}
		end
	end
end
local out = {{ long = card() }}
rate = 6000; out.short = card()
rate = 4500; out.under = card()
rate = 3000; card(); rate = 4500; out.kept = card()
rate = 5500; out.back = card()
rate = nil; out.none = card()
emit(out)"#
		),
		..Default::default()
	});
	let long = &out[0]["long"];
	let line = long["line"].as_str().unwrap().to_string();
	assert!(line.starts_with("Run Wailing Caverns (17–24) with a group: 2 quests, +"), "{line}");
	assert!(line.ends_with(" toward level 21."), "{line}");
	assert_eq!(long["first"], json!(true), "the dungeon leads: its line above the level goal's row");
	assert_eq!(long["sub"], json!("4,200 XP to go  ·  grind ≈1h 24m at your pace"));
	let as_today = json!({ "line": WC_LINE, "first": false, "sub": "4,200 XP to go" });
	assert_eq!(out[0]["short"], as_today, "42 minutes: the grind first, then Or run, no time");
	assert_eq!(out[0]["under"], as_today, "56 minutes, not leading before: as today");
	assert_eq!(out[0]["kept"]["first"], json!(true), "56 minutes after leading: it keeps leading");
	assert_eq!(out[0]["kept"]["sub"], json!("4,200 XP to go  ·  grind ≈56m at your pace"));
	assert_eq!(out[0]["back"], as_today, "46 minutes: back as it was");
	assert_eq!(out[0]["none"], as_today, "no rate");
}

// #3063 (Swiftfyre, 0.4.1.1): Maraudon's Corruption of Earth and Seed is given from 45, but the heads-up's "Pick up the
// quests" held it back until 50 (one level under its quest level): the heads-up opened the pick-up guide by its own
// offer rule. Since 0.4.3 that rule only decides when the heads-up is due; its button opens the guide the dungeon's
// page opens, with every quest the game gives now. Here Trouble at the Docks is a level 26 quest the game gives from
// 14: at 20 the heads-up's rule would hold it back to 25, yet the guide its button opens takes it.
#[test]
fn the_heads_up_s_button_picks_up_every_quest_the_game_gives_now_not_one_held_back_to_a_level_under_its_own_3063() {
	let f = fixture("dungeons.json");
	let mut codex = f["codex"].clone();
	codex["quests"]["959"]["level"] = json!(26);
	let out = run_pack(
		&format!(
			r#"{HEADS_UP}
		local Dg = Polestar.Dungeons
		Dg.PickUp = pickUp
		uistub.player.level = 20
		Dg.Load()
		local docks = Dg.Quest("wailing-caverns", 959)
		DT.PickUp("wailing-caverns")
		local guide = Dg.PickupGuide("wailing-caverns")
		local quests = {{}}
		for _, st in ipairs(guide and guide.steps or {{}}) do
			for _, g in ipairs(st.goals or {{}}) do
				if g.t == "accept" then quests[#quests + 1] = g.quest end
			end
		end
		table.sort(quests)
		emit({{ offer = docks and Dg.OfferLevel(docks) or false, accepts = quests }})"#
		),
		Some(pack_of(&codex, &f["inputs"])),
	);
	let o = &out[0];
	assert!(o["offer"].as_i64().is_some_and(|l| l > 20), "the heads-up's rule would hold Trouble at the Docks back at 20: {o}");
	// The quests of the dungeon's attunement (90001-90003) come before the way in: a key still missing is steps of its own.
	assert_eq!(o["accepts"], json!([959, 1486, 90001, 90002, 90003]), "the guide it opens takes Trouble at the Docks too: {o}");
}

// The dungeons chosen for one route: each card's checkbox. From two on, Home's bar names them in level order, with
// their pick-up and hand-in guides (Dungeons.PickUpAll, HandInAll: "Pick up their quests" opens the several
// dungeons' guide in a tab); the choice is kept per character, and Clear empties it.
#[test]
fn chosen_dungeons_show_a_bar_from_two_on_in_level_order_kept_per_character_and_cleared() {
	let out = run(r#"
		Polestar.Dungeons.Open()
		DS.SetBand("all")
		local _, home = DS.Frames()
		local none = { picked = DS.Shown().picked, bar = home.PickBar:IsShown() }
		for _, c in ipairs(DS.cards) do
			if c:IsShown() and c.psKey == "blackmaw-hold" then
				c.Pick:SetChecked(true)
				c.Pick:GetScript("OnClick")(c.Pick)
			end
		end
		local one = { picked = DS.Picked(), bar = home.PickBar:IsShown() }
		DS.Pick("wailing-caverns", true)
		local checked = {}
		for _, c in ipairs(DS.cards) do
			if c:IsShown() then checked[#checked + 1] = c.Pick:GetChecked() and true or false end
		end
		local two = { picked = DS.Picked(), bar = home.PickBar:IsShown(), text = home.PickBar.Text:GetText(), checked = checked,
			kept = { unpack(Polestar.CharState().ui.dungeonsPicked) }, shown = DS.Shown().picked }
		-- The guide opens through Lookup (no tabs in this client): the kind and id it asks for.
		local asked
		Polestar.Lookup.Guide = function(kind, id) asked = "lookup/" .. kind .. "/" .. id; return asked end
		local gid = DS.PickUpAll()
		DS.ClearPicks()
		emit({ none = none, one = one, two = two, gid = gid or false, cleared = #DS.Picked(), kept = #Polestar.CharState().ui.dungeonsPicked })"#);
	let out = &out[0];
	assert_eq!(out["none"]["picked"], 0);
	assert_eq!(out["none"]["bar"], false);
	assert_eq!(out["one"]["picked"], json!(["blackmaw-hold"]), "the card's checkbox chooses it");
	assert_eq!(out["one"]["bar"], false, "one dungeon has its own page's buttons: no bar");
	assert_eq!(out["two"]["picked"], json!(["wailing-caverns", "blackmaw-hold"]), "level order, whatever the order chosen");
	assert_eq!(out["two"]["kept"], json!(["blackmaw-hold", "wailing-caverns"]));
	assert_eq!(out["two"]["bar"], true);
	assert_eq!(out["two"]["shown"], 2);
	assert_eq!(out["two"]["text"], "2 dungeons chosen: Wailing Caverns, Blackmaw Hold");
	assert_eq!(out["two"]["checked"], json!([false, true, true]), "The Deadmines, Wailing Caverns, Blackmaw Hold");
	assert_eq!(out["gid"], "lookup/pickups/wailing-caverns,blackmaw-hold");
	assert_eq!(out["cleared"], 0);
	assert_eq!(out["kept"], 0);
}
