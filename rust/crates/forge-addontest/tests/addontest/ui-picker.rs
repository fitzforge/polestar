//! The guide menu (addon/Polestar/UI/Picker.lua): three panes in the Polestar shell, against the fake Engine and
//! sample guides of tests/lua/stub_ui.lua. Rows mark a finished guide with a check and an open one with a muted
//! "Tab N" note; the tab row always has an active tab (Browse for a category or a search); the details end in a
//! facts block.

use forge_addontest::{emitted, text, Addon, RunAddon};
use serde_json::{json, Value};

const FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

const HELPERS: &str = r#"
local function kinds(entries)
	local out = {}
	for _, e in ipairs(entries) do
		out[#out + 1] = e.kind == "guide" and e.guide.title or ("[" .. e.text .. " " .. e.count .. "]")
	end
	return out
end
local function rows()
	local out = {}
	for _, f in ipairs(stub.frames) do
		-- A list row (its tick), not Home's tab card.
		if f.psGuide and rawget(f, "Range") and rawget(f, "Check") and f:IsShown() and f:GetParent() == PolestarPicker.Scroll.Child then out[#out + 1] = f end
	end
	table.sort(out, function(a, b) return select(5, a:GetPoint(1)) > select(5, b:GetPoint(1)) end)
	return out
end
local function lines()
	local out = {}
	for _, r in ipairs(rows()) do
		local mark = r.Check:IsShown() and "\226\156\147 " or ""
		local note = r.Note:GetText() ~= "" and (" | " .. r.Note:GetText()) or ""
		local range = r.Range:GetText() ~= "" and (" " .. r.Range:GetText()) or ""
		out[#out + 1] = mark .. r.Title:GetText() .. range .. note
	end
	return out
end
-- Home's "Suggested for you" rows: the lines of the rows that are no other tab's (those carry its index).
local function suggested()
	local out, all = {}, lines()
	for i, r in ipairs(rows()) do if not rawget(r, "psIndex") then out[#out + 1] = all[i] end end
	return out
end
local function folders()
	local out = {}
	for _, f in ipairs(stub.frames) do
		if rawget(f, "Count") and rawget(f, "Rule") and not rawget(f, "Range") and f:IsShown() and f:GetParent() == PolestarPicker.Scroll.Child then out[#out + 1] = f end
	end
	table.sort(out, function(a, b) return select(5, a:GetPoint(1)) > select(5, b:GetPoint(1)) end)
	for i, f in ipairs(out) do out[i] = f.Text:GetText() .. " " .. f.Count:GetText() end
	return out
end
local function rowFor(title)
	for _, r in ipairs(rows()) do if r.psGuide.title == title then return r end end
end
local function lastCall(name)
	for i = #uistub.calls, 1, -1 do if uistub.calls[i][1] == name then return uistub.calls[i] end end
end
local function tab(key)
	for _, t in ipairs(PolestarPicker.tabButtons) do if t.psKey == key and t:IsShown() then return t end end
end
local function nav(key)
	for _, b in ipairs(PolestarPicker.navButtons) do if b.psKey == key and b:IsShown() then return b end end
end
local D = function() return P.details end
local TABS = { { uistub.elwynn, 3 }, { uistub.tailoring, 2 }, { uistub.stormwindRep, 2 } }
-- Guides past level 30, to show the bands; the two from 40-50 share a
-- minimum level (43), so the id decides their order, and are added out of it.
local function addBand(id, title, faction, lo, hi)
	uistub.guides[id] = { id = id, title = title, faction = faction, minLevel = lo, maxLevel = hi, category = "Leveling", zone = 0, zoneName = title,
		steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
	table.insert(uistub.order, id)
end
addBand("forever/horde/30-40/01-desolace", "Desolace & Hillsbrad Foothills", "Horde", 30, 33)
addBand("forever/alliance/30-40/02-desolace", "Desolace", "Alliance", 31, 34)
addBand("forever/alliance/40-50/03-feralas", "Feralas", "Alliance", 43, 46)
addBand("forever/alliance/40-50/02-badlands", "Badlands & The Hinterlands", "Alliance", 43, 44)
local westfall = uistub.guides["forever/alliance/02-westfall"]
westfall.pitch, westfall.pros, westfall.cons = "Farms and bandits.", { "Compact", "Flight path" }, { "Long walks" }
"#;

fn run_all(script: &str, install: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &FILES)],
		script: format!("uistub.install({install})\nstub.login()\nlocal UI, P = Polestar.UI, Polestar.UI.Picker\n{HELPERS}\n{script}"),
		..Default::default()
	})
}

fn run(script: &str) -> Value {
	run_all(script, "").remove(0)
}

fn starting_with_bracket(v: &Value) -> Value {
	Value::Array(v.as_array().unwrap().iter().filter(|k| text(k).starts_with('[')).cloned().collect())
}

fn includes(v: &Value, s: &str) -> bool {
	v.as_array().unwrap().iter().any(|k| k.as_str() == Some(s))
}

// Fitz, 0.3.1: a race's lead-in ("Into the Barrens (12)") and the shared zone guide it hands over to ("The Barrens
// (12-16)") start at the same level; the lead-in is listed first, as it is played, though its id sorts after.
#[test]
fn a_lead_in_guide_is_listed_right_before_the_guide_it_hands_over_to() {
	let out = run(r#"
		addBand("forever/alliance/05-the-zone", "The Zone", "Alliance", 12, 16)
		addBand("forever/alliance/human/05-into-the-zone", "Into the Zone", "Alliance", 12, 12)
		uistub.guides["forever/alliance/human/05-into-the-zone"].next = "forever/alliance/05-the-zone"
		emit({ list = kinds(P.Entries("", "Leveling")) })"#);
	let list: Vec<&str> = out["list"].as_array().unwrap().iter().filter_map(|v| v.as_str()).collect();
	let at = |t: &str| list.iter().position(|x| *x == t).unwrap_or_else(|| panic!("{t} listed: {list:?}"));
	assert!(at("Into the Zone") < at("The Zone"), "the lead-in first: {list:?}");
}

#[test]
fn browse_folders_by_faction_and_band_then_by_category_the_character_s_side_only_and_band_derivation() {
	let out = run(r#"
		local alliance = kinds(P.Entries("", "Leveling"))
		local everything = kinds(P.Entries("", "All"))
		uistub.player.race, uistub.player.faction = "Scourge", "Horde"
		emit({ alliance = alliance, everything = everything, undeadHorde = kinds(P.Entries("", "Leveling")), undeadAll = kinds(P.Entries("", "All")),
			bands = { { P.Band({ id = "forever/horde/30-40/01-desolace", minLevel = 12 }) }, { P.Band({ id = "a/b", minLevel = 44 }) }, { P.Band({ id = "a/b", minLevel = 29 }) } } })"#);
	// Within a folder: faction, then minimum level, then id. A Human sees the other Alliance races' starts (Dun
	// Morogh, Teldrassil, Zephras Isle) in their own folder, the first of Leveling (Fitz, 0.4.0).
	assert_eq!(
		out["alliance"],
		json!([
			"[Other starting zones 3]",
			"Dun Morogh",
			"Teldrassil",
			"Zephras Isle",
			"[Alliance 1\u{2013}30 3]",
			"Elwynn Forest",
			"Westfall",
			"Darkshore",
			"[Alliance 30\u{2013}40 1]",
			"Desolace",
			"[Alliance 40\u{2013}50 2]",
			"Badlands & The Hinterlands",
			"Feralas"
		])
	);
	// #2462: never a guide of the other faction, in any category.
	for horde in ["Durotar", "The Barrens", "Tirisfal Glades", "Desolace & Hillsbrad Foothills", "Orgrimmar Reputation"] {
		assert!(!includes(&out["everything"], horde), "{horde} listed for an Alliance character");
	}
	assert!(includes(&out["everything"], "Stormwind Reputation") && includes(&out["everything"], "Cooking 1-300"));
	// An Undead: the Horde list, the Orc and Troll start apart, the shared guides stay; no Alliance guide.
	let undead = starting_with_bracket(&out["undeadHorde"]);
	assert_eq!(undead, json!(["[Other starting zones 1]", "[Horde 1\u{2013}30 2]", "[Horde 30\u{2013}40 1]"]));
	assert!(includes(&out["undeadHorde"], "Durotar") && includes(&out["undeadHorde"], "The Barrens"));
	assert!(includes(&out["undeadAll"], "Orgrimmar Reputation") && !includes(&out["undeadAll"], "Stormwind Reputation") && !includes(&out["undeadAll"], "Horse"));
	assert_eq!(out["bands"], json!([[30, 40], [40, 50], [1, 30]]));
}

#[test]
fn a_night_elf_sees_the_other_alliance_starts_under_other_starting_zones_but_no_other_race_locked_guide() {
	let out = run(r#"
		uistub.player.race, uistub.player.class = "NightElf", "DRUID"
		-- A race-locked guide that is no starting zone (a later part) stays hidden.
		uistub.guides["forever/alliance/human/02-later"] = { id = "forever/alliance/human/02-later", title = "Human Later", faction = "Alliance", races = { "Human" },
			minLevel = 12, maxLevel = 15, category = "Leveling", zone = 0, zoneName = "Westfall", steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
		table.insert(uistub.order, "forever/alliance/human/02-later")
		local G = uistub.realGuides
		emit({ alliance = kinds(P.Entries("", "Leveling")),
			other = { G.OtherStart(uistub.guides[uistub.elwynn], uistub.player), G.OtherStart(uistub.guides["forever/alliance/nightelf/01-teldrassil"], uistub.player),
				G.OtherStart(uistub.guides["forever/horde/orc-troll/01-durotar"], uistub.player), G.OtherStart(uistub.guides["forever/alliance/human/02-later"], uistub.player) } })"#);
	assert_eq!(
		out["alliance"],
		json!([
			"[Other starting zones 3]",
			"Dun Morogh",
			"Elwynn Forest",
			"Zephras Isle",
			"[Alliance 1\u{2013}30 3]",
			"Teldrassil",
			"Westfall",
			"Darkshore",
			"[Alliance 30\u{2013}40 1]",
			"Desolace",
			"[Alliance 40\u{2013}50 2]",
			"Badlands & The Hinterlands",
			"Feralas"
		])
	);
	// Own race's start, the other faction's start and a later race part are no other starting zone.
	assert_eq!(out["other"], json!([true, false, false, false]));
}

// Fitz, 0.4.0: Shen'dralas, a guide for both factions with each side's levels, sat in a "Leveling 40-50" folder of
// its own after the bands, at no side's levels. It sits in the character's band, at that side's levels, where the
// route plays it: the Alliance's after the Badlands guide that hands over to it and before Feralas (all three at 45).
const FOREVER_ZONES: &str = r#"
	addBand("forever/alliance/40-50/01b-riverglades", "Riverglades", "Alliance", 41, 43)
	addBand("forever/horde/40-50/01b-riverglades", "Riverglades", "Horde", 41, 43)
	addBand("forever/horde/40-50/03-feralas", "Feralas", "Horde", 46, 48)
	addBand("forever/40-50/shendralas", "Shen'dralas", nil, 45, 47)
	local glades, shen = uistub.guides["forever/alliance/40-50/01b-riverglades"], uistub.guides["forever/40-50/shendralas"]
	glades.zone, uistub.guides["forever/horde/40-50/01b-riverglades"].zone, shen.zone = 2548, 2548, 2652
	shen.factionLevels = { Alliance = { min = 45, max = 46 }, Horde = { min = 46, max = 47 } }
	shen.next, shen.nextChoices = "forever/horde/40-50/03-feralas", { "forever/horde/40-50/03-feralas", "forever/alliance/40-50/03-feralas" }
	local badlands, feralas = uistub.guides["forever/alliance/40-50/02-badlands"], uistub.guides["forever/alliance/40-50/03-feralas"]
	badlands.minLevel, badlands.maxLevel, badlands.next, feralas.minLevel = 45, 46, "forever/40-50/shendralas", 45
"#;

#[test]
fn a_guide_for_both_factions_sits_in_the_character_s_band_in_route_order_at_that_side_s_levels() {
	let out = run(&format!(
		r#"{FOREVER_ZONES}
		local alliance = kinds(P.Entries("", "Leveling"))
		local aLevels = UI.GuideLevels(shen)
		uistub.player.race, uistub.player.faction, uistub.player.class = "Orc", "Horde", "WARRIOR"
		emit({{ alliance = alliance, aLevels = aLevels, horde = kinds(P.Entries("", "Leveling")), hLevels = UI.GuideLevels(shen) }})"#
	));
	let alliance: Vec<&str> = out["alliance"].as_array().unwrap().iter().filter_map(|v| v.as_str()).collect();
	let band = alliance.iter().position(|x| x.starts_with("[Alliance 40")).expect("an Alliance 40-50 band");
	assert_eq!(alliance[band..], ["[Alliance 40\u{2013}50 4]", "Riverglades", "Badlands & The Hinterlands", "Shen'dralas", "Feralas"]);
	assert_eq!(out["aLevels"], json!("45\u{2013}46"));
	let horde: Vec<&str> = out["horde"].as_array().unwrap().iter().filter_map(|v| v.as_str()).collect();
	let band = horde.iter().position(|x| x.starts_with("[Horde 40")).expect("a Horde 40-50 band");
	assert_eq!(horde[band..], ["[Horde 40\u{2013}50 3]", "Riverglades", "Shen'dralas", "Feralas"]);
	assert_eq!(out["hLevels"], json!("46\u{2013}47"));
	assert!(!alliance.iter().chain(horde.iter()).any(|x| x.starts_with("[Leveling")), "no folder of its own: {alliance:?} {horde:?}");
}

// Fitz, 0.4.0: the Riverglades and Shen'dralas lost the Forever mark when they left the experimental pack for the
// route. Every guide in one of Forever's new zones carries it on its row (its tooltip says no "experimental") and a
// "Forever" chip in its details; a guide elsewhere carries neither.
#[test]
fn every_guide_in_forever_s_new_zones_carries_the_forever_mark_on_its_row_and_a_forever_chip_in_its_details() {
	let out = run(&format!(
		r#"{FOREVER_ZONES}
		UI.ShowPicker()
		P.SetCategory("Leveling")
		local tip
		local W = Polestar.Widgets
		local realTip = W.Tooltip
		W.Tooltip = function(_, _, title, lines) tip = {{ title, lines[1] }} end
		local marks = {{}}
		for _, t in ipairs({{ "Riverglades", "Shen'dralas", "Badlands & The Hinterlands", "Westfall" }}) do marks[t] = rowFor(t).Forever:IsShown() end
		rowFor("Riverglades").Forever:GetScript("OnEnter")(rowFor("Riverglades").Forever)
		W.Tooltip = realTip
		local function chips(title)
			rowFor(title):Click()
			local out = {{}}
			for _, c in ipairs(D().Chips) do if c:IsShown() then out[#out + 1] = c.Text:GetText() end end
			return out
		end
		emit({{ marks = marks, tip = tip, glades = chips("Riverglades"), shen = chips("Shen'dralas"), badlands = chips("Badlands & The Hinterlands") }})"#
	));
	assert_eq!(out["marks"], json!({ "Riverglades": true, "Shen'dralas": true, "Badlands & The Hinterlands": false, "Westfall": false }));
	assert_eq!(out["tip"], json!(["New in Forever", "This zone is new in Forever."]));
	assert_eq!(out["glades"], json!(["Levels 41\u{2013}43", "Forever", "Alliance"]));
	assert_eq!(out["shen"], json!(["Levels 45\u{2013}46", "Forever", "Both factions"]));
	assert_eq!(out["badlands"], json!(["Levels 45\u{2013}46", "Alliance"]));
}

#[test]
fn search_covers_titles_zones_categories_and_player_facing_race_names_typing_selects_the_first_result() {
	let out = run(r#"
		UI.ShowPicker()
		local function guides(q, cat)
			local t = {}
			for _, e in ipairs(P.Entries(q, cat)) do if e.kind == "guide" then t[#t + 1] = e.guide.title end end
			return t
		end
		P.SetView("current")
		P.SetQuery("elwynn")
		local r = { view = P.View(), shown = lines(), selected = P.Selected(), title = PolestarPicker.Title:GetText(),
			subtitle = PolestarPicker.Subtitle:GetText(), browseOn = tab("browse").psSelected }
		local r2 = { multi = guides("elwynn riding"), reputation = guides("reputation"), upper = guides("PROFESSIONS"),
			nightelf = guides("night elf"), profInLeveling = #guides("tailoring", "Leveling") }
		uistub.player.race, uistub.player.faction = "Scourge", "Horde"
		r2.undead, r2.r = guides("undead"), r
		emit(r2)"#);
	assert_eq!(out["multi"], json!(["Horse"]), "every word must match: the zone and a keyword");
	assert_eq!(out["reputation"], json!(["Stormwind Reputation"]), "the character's side only");
	assert_eq!(out["upper"], json!(["Cooking 1-300", "First Aid 1-300", "Tailoring 1-300"]));
	assert_eq!(out["undead"], json!(["Tirisfal Glades"]), "\"Scourge\" is found as Undead");
	assert_eq!(out["nightelf"], json!(["Teldrassil"]));
	assert_eq!(out["profInLeveling"], 0);
	assert_eq!(
		out["r"],
		json!({
			"view": "browse", "shown": ["Elwynn Forest (1\u{2013}13)", "Horse (40\u{2013}60)"], "selected": "forever/alliance/human/01-elwynn-forest", "title": "Search",
			"subtitle": "2 results for \u{201c}elwynn\u{201d}", "browseOn": true,
		})
	);
}

#[test]
fn left_pane_the_rail_holds_the_sections_and_options_the_sidebar_holds_the_categories_in_order_favourites_last() {
	let out = run(r#"
		UI.ShowPicker()
		local labels, rail = {}, {}
		for _, b in ipairs(PolestarPicker.navButtons) do
			if b:IsShown() then labels[#labels + 1] = b.Label:GetText() .. " " .. (rawget(b, "Count") and b.Count:GetText() or "") end
		end
		for _, b in ipairs(PolestarPicker.railButtons) do
			if b:IsShown() then rail[#rail + 1] = b.Label:GetText() .. (b.Bar:IsShown() and "*" or "") end
		end
		local icon = nav("Favorites").Icon:GetTexture()
		nav("Professions"):Click()
		local r = { view = P.View(), category = P.Category(), title = PolestarPicker.Title:GetText(), folders = folders(), lines = lines(),
			navOn = nav("Professions").Bar:IsShown(), tabOn = tab("home").psSelected or false, browseOn = tab("browse").psSelected,
			tabs = {}, footer = PolestarPicker.Footer:IsShown(), subtitle = PolestarPicker.Subtitle:GetText() }
		for _, t in ipairs(PolestarPicker.tabButtons) do if t:IsShown() then r.tabs[#r.tabs + 1] = t.Label:GetText() end end
		tab("home"):Click()
		r.home = { view = P.View(), homeOn = tab("home").psSelected }
		tab("browse"):Click()
		r.back = { view = P.View(), category = P.Category(), browseOn = tab("browse").psSelected }
		for _, b in ipairs(PolestarPicker.railButtons) do if b:IsShown() and b.psKey == "Options" then b:Click() end end
		local sections = {}
		for i, s in ipairs(P.Sections()) do sections[i] = s.label or s.key end
		emit({ cats = P.categories, labels = labels, rail = rail, sections = sections, icon = icon, r = r, options = PolestarOptions:IsShown(), picker = PolestarPicker:IsShown() })"#);
	assert_eq!(out["cats"], json!(["All", "Leveling", "Professions", "Reputation", "Exploration", "Legacy", "Collectibles", "Favorites"]), "dungeons have their own section, not a category");
	// Sections (Guides built in, then the registered ones by order) are on the rail, Settings at its foot.
	assert_eq!(out["sections"][0], "Guides");
	assert_eq!(out["sections"][1], "Lookup");
	// Import is in Settings now: nothing above Options, every section at the top.
	let mut rail = vec![json!("Settings"), json!("Guides*")];
	rail.extend(out["sections"].as_array().unwrap()[1..].iter().cloned());
	assert_eq!(out["rail"], Value::Array(rail));
	// Leveling counts the other races' starting zones (Dun Morogh, Teldrassil, Zephras Isle) too.
	assert_eq!(
		out["labels"],
		json!(["All guides 16", "Leveling 9", "Professions 3", "Reputation 1", "Exploration 1", "Legacy 1", "Collectibles 1", "Favourites 0", "Community guides ", "Import a guide "])
	);
	assert!(is_match_icon(text(&out["icon"])));
	assert_eq!(
		out["r"],
		json!({
			"view": "browse", "category": "Professions", "title": "Professions", "folders": ["Professions 3"],
			"lines": ["Cooking 1-300", "First Aid 1-300", "Tailoring 1-300"], "navOn": true, "tabOn": false, "browseOn": true,
			"tabs": ["Home", "Browse", "Current", "Recent"], "footer": false, "subtitle": "Alliance  \u{b7}  3 guides",
			"home": { "view": "home", "homeOn": true }, "back": { "view": "browse", "category": "Professions", "browseOn": true },
		})
	);
	assert_eq!(out["options"], true, "the rail's Options opens the settings window");
	assert_eq!(out["picker"], true, "a window of its own: the hub stays");
}

fn is_match_icon(s: &str) -> bool {
	forge_addontest::is_match(s, r"\\star$")
}

#[test]
fn the_sidebar_is_one_compact_block_on_one_edge_the_lockup_wordmark_tagline_under_it_the_search_with_its_foot_on_the_band_line_navigation_12px_under_that_the_version_on_the_rail_s_foot_line() {
	let out = run(r#"
		UI.ShowPicker()
		local F = PolestarPicker
		local function pt(r, i) local p, _, _, x, y = r:GetPoint(i or 1); return { p, x, y } end
		local opt
		for _, b in ipairs(F.railButtons) do if b:IsShown() and b.psKey == "Options" then opt = b end end
		local _, _, _, _, optY = opt:GetPoint(1)
		local _, _, _, _, labelY = opt.Label:GetPoint(1)
		local _, _, _, _, iconY = opt.Icon:GetPoint(1)
		local navFirst = F.navButtons[1]
		emit({ wordmark = pt(F.Wordmark), tagline = pt(F.Tagline), search = pt(F.Search), navTop = F.psNavTop, navX = select(4, navFirst.Icon:GetPoint(1)),
			status = pt(F.Status), optLabelBottom = optY + opt:GetHeight() + iconY - opt.Icon:GetHeight() + labelY - opt.Label:GetStringHeight(),
			emblem = pt(F.Emblem), firstRail = (function() for _, b in ipairs(F.railButtons) do if b:IsShown() and b.psKey == "Guides" then local _, _, _, _, y = b:GetPoint(1); return -y end end end)() })"#);
	let edge = 24;
	assert_eq!(out["wordmark"], json!(["TOPLEFT", edge - 2, -22]), "the wordmark's ink (2px into its box) sits on the sidebar edge");
	assert_eq!(out["tagline"], json!(["TOPLEFT", edge, -52]), "the tagline under the wordmark, on the same edge");
	assert_eq!(out["search"], json!(["TOPLEFT", edge, -(112 - 30)]), "the search ends on the header band's 112 line");
	assert_eq!(out["navTop"], 112 + 12, "navigation 12px under the search");
	assert_eq!(out["navX"], edge, "navigation icons on the same edge");
	assert_eq!(out["status"], json!(["BOTTOMLEFT", edge, 23]));
	assert_eq!(out["optLabelBottom"], 23, "the version shares the line of the rail's Options label");
	assert_eq!(out["firstRail"], out["navTop"], "the first section sits level with the first category");
	assert_eq!(out["emblem"], json!(["TOP", 0, -(47 - 22)]), "the emblem centred on the title line, like the lockup beside it");
}

#[test]
fn the_search_placeholder_is_the_first_wording_that_fits_the_box_refitted_on_resize_the_last_is_cut_when_none_fits() {
	let out = run(r#"
		UI.ShowPicker()
		local box = PolestarPicker.Search
		local ph = box.Placeholder
		local function at(w)
			box:SetWidth(w)
			stub.RunScript(box, "OnSizeChanged", w, 30)
			return { ph:GetText(), ph:GetStringWidth() <= w - 40 }
		end
		emit({ wide = at(400), mid = at(185), narrow = at(60) })"#);
	// The stub measures 6px a character at the label's size (12); the placeholder has the box's width less 40px
	// (its left inset and padding).
	assert_eq!(out["wide"], json!(["Search guides, items, NPCs", true]));
	assert_eq!(out["mid"], json!(["Search guides, items", true]), "the full wording (156px) would overflow 145px: the shorter one shows");
	assert_eq!(out["narrow"], json!(["Search", true]), "the last wording, cut to the box when even it is too long");
}

#[test]
fn the_hub_fits_every_section_on_the_rail_above_the_foot_import_options_every_category_in_the_sidebar_above_the_status_line() {
	let out = run(r#"
		-- Fill the rail to seven sections above its foot of two (Import,
		-- Options): the docs/SUITE.md ones (Guides, Lookup, Dungeons, Rares)
		-- and stand-ins for more.
		local i = 0
		while #P.RailItems() < 7 do
			i = i + 1
			local key = i == 1 and "Rares" or ("Extra" .. i)
			UI.RegisterSection({ key = key, label = key, icon = "compact", order = 50 + i,
				build = function(parent) end, render = function() end,
				nav = function() return { { key = "a", label = "A" }, { key = "b", label = "B" } }, "a" end })
		end
		local all = {}
		for k, s in ipairs(P.RailItems()) do all[k] = s.key end
		UI.ShowPicker()
		P.SetCategory("All")
		local H = PolestarPicker:GetHeight()
		local function bottomOf(b) local _, _, _, _, y = b:GetPoint(1); return -y + b:GetHeight() end
		local function topOfFoot(b) local _, _, _, _, y = b:GetPoint(1); return H - 2 - (y + b:GetHeight()) end
		local foot = {}
		for _, item in ipairs(P.FootItems()) do foot[item.key] = true end
		local railBottom, options, keys = 0, nil, {}
		for _, b in ipairs(PolestarPicker.railButtons) do
			if b:IsShown() then
				if foot[b.psKey] then options = math.min(options or math.huge, topOfFoot(b)) else
					railBottom = math.max(railBottom, bottomOf(b))
					keys[#keys + 1] = b.psKey
				end
			end
		end
		local navBottom, navTop = 0, PolestarPicker.psNavTop
		for _, b in ipairs(PolestarPicker.navButtons) do
			if b:IsShown() then local _, _, _, _, y = b:GetPoint(1); navBottom = math.max(navBottom, navTop - y + b:GetHeight()) end
		end
		local _, _, _, _, statusY = PolestarPicker.Status:GetPoint(1)
		P.ShowSection("Rares")
		local sectionNav = {}
		for _, b in ipairs(PolestarPicker.navButtons) do if b:IsShown() then sectionNav[#sectionNav + 1] = b.psKey end end
		emit({ keys = keys, all = all, railBottom = railBottom, options = options, navBottom = navBottom, statusTop = H - 2 - statusY - 14,
			sectionNav = sectionNav, railOn = (function() for _, b in ipairs(PolestarPicker.railButtons) do if b:IsShown() and b.Bar:IsShown() then return b.psKey end end end)(),
			details = P.details:IsShown(), list = PolestarPicker.Content:IsShown() })"#);
	assert_eq!(out["all"].as_array().unwrap().len(), 7);
	assert_eq!(out["keys"], out["all"], "seven sections fit the rail above its foot of two");
	assert!(out["railBottom"].as_f64().unwrap() <= out["options"].as_f64().unwrap(), "rail ends at {}, Options starts at {}", out["railBottom"], out["options"]);
	assert!(out["navBottom"].as_f64().unwrap() <= out["statusTop"].as_f64().unwrap(), "categories end at {}, the status line starts at {}", out["navBottom"], out["statusTop"]);
	assert_eq!(out["sectionNav"], json!(["a", "b"]), "a section's own index replaces the categories");
	assert_eq!(out["railOn"], "Rares");
	assert_eq!(out["details"], false);
	assert_eq!(out["list"], false);
}

#[test]
fn categories_left_out_without_a_guide_of_the_character_s_side_muted_when_none_is_for_this_character() {
	let out = run(r#"
		-- No Legacy guide at all; the only collectible (Horse) is Alliance only; the only Class guide is a Paladin's.
		for i = #uistub.order, 1, -1 do
			local g = uistub.guides[uistub.order[i]]
			if g and g.category == "Legacy" then table.remove(uistub.order, i) end
		end
		local id = "forever/class/paladin/test"
		uistub.guides[id] = { id = id, pack = "guides", title = "Storm", category = "Class", folder = "Paladin", classes = { "PALADIN" }, minLevel = 22, maxLevel = 30,
			steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
		table.insert(uistub.order, id)
		uistub.player.race, uistub.player.faction = "Orc", "Horde"
		UI.ShowPicker()
		P.SetCategory("All")
		local class = nav("Class")
		-- Empty: the muted text colour alone marks it (no fade on top).
		local r, g, b = class.Label:GetTextColor()
		local mr, mg, mb = Polestar.Theme.Color("textMuted")
		local muted = math.abs(r - mr) < 1e-6 and math.abs(g - mg) < 1e-6 and math.abs(b - mb) < 1e-6
		emit({ cats = P.categories, legacy = nav("Legacy") ~= nil, class = { class.psTip or false, class:GetAlpha(), class.Count:IsShown(), muted } })"#);
	assert_eq!(out["cats"], json!(["All", "Leveling", "Class", "Professions", "Reputation", "Exploration", "Favorites"]), "no Collectibles: its one guide is the Alliance's");
	assert_eq!(out["legacy"], false);
	assert_eq!(out["class"], json!([false, 1, false, true]));
}

// #2779 (Liquidor): a guide Lookup made (pack "lookup", category "Lookup") had its own heading under All guides but no
// entry in the sidebar. A category outside the guide format's list that a shown guide has gets one, after the
// format's own and before Favourites, and picking it lists that guide.
#[test]
fn a_lookup_made_guide_s_category_has_its_sidebar_entry_and_lists_it() {
	let out = run(r#"
		local id = "lookup/quest/1690"
		uistub.guides[id] = { id = id, pack = "lookup", title = "Tanaris Field Sampling", category = "Lookup", minLevel = 40, maxLevel = 40,
			steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
		table.insert(uistub.order, id)
		UI.ShowPicker()
		P.SetCategory("All")
		local cats = P.categories
		local entry = nav("Lookup")
		P.SetCategory("Lookup")
		emit({ cats = cats, label = entry and entry.Label:GetText() or false, count = entry and entry.Count:GetText() or false,
			listed = kinds((P.Entries("", "Lookup"))), title = PolestarPicker.Title:GetText() })"#);
	let cats = out["cats"].as_array().unwrap();
	assert_eq!(cats[cats.len() - 2], "Lookup", "{cats:?}");
	assert_eq!(cats[cats.len() - 1], "Favorites");
	assert_eq!(out["label"], "Lookup");
	assert_eq!(out["count"], "1");
	assert!(includes(&out["listed"], "Tanaris Field Sampling"), "{}", out["listed"]);
	assert_eq!(out["title"], "Lookup");
}

#[test]
fn selecting_a_guide_shows_its_details_and_loads_nothing_the_selection_is_remembered() {
	let out = run(r#"
		uistub.openTabs(TABS, 1)
		UI.ShowPicker()
		P.SetCategory("Leveling")
		local before = #uistub.calls
		rowFor("Westfall"):Click()
		local d = D()
		local chips = {}
		for _, c in ipairs(d.Chips) do if c:IsShown() then chips[#chips + 1] = c.Text:GetText() end end
		local pros = {}
		for _, b in ipairs(d.Pros) do if b.Text:IsShown() then pros[#pros + 1] = b.Text:GetText() end end
		local r = { title = d.Title:GetText(), eyebrow = rawget(d, "Category") ~= nil, track = d.Prog:IsShown(), chips = chips, facts = P.detail.facts,
			progress = d.ProgLabel:GetText(), pitch = d.Pitch:GetText(), pros = pros, cons = d.Cons[1].Text:GetText(),
			load = d.Load.Label:GetText(), newTab = d.NewTab:IsShown() and d.NewTab:IsEnabled(), selectedRow = rowFor("Westfall").Selected:IsShown(),
			calls = #uistub.calls - before, open = PolestarPicker:IsShown(), tip = rowFor("Westfall").psTip }
		-- A route choice next.
		westfall.nextChoices = { "forever/alliance/30-40/02-desolace", "forever/alliance/40-50/03-feralas" }
		P.Render()
		r.choice = P.detail.facts[#P.detail.facts]
		westfall.nextChoices = nil
		-- An open guide: its tab and step; Continue alone at full width.
		rowFor("Elwynn Forest"):Click()
		r.open1 = { progress = d.ProgLabel:GetText(), pct = d.ProgPct:GetText(), track = d.Prog:IsShown(), load = d.Load.Label:GetText(), newTab = d.NewTab:IsShown(),
			loadWidth = d.Load.psFixedWidth, facts = P.detail.facts }
		PolestarPicker:Hide()
		r.saved = Polestar.CharState().ui.pickerSelected
		UI.ShowPicker()
		r.again = d.Title:GetText()
		emit(r)"#);
	assert_eq!(
		out,
		json!({
			"title": "Westfall", "eyebrow": false, "track": false, "chips": ["Levels 12\u{2013}17", "Alliance"], "facts": [["Steps", "17"], ["Passes through", "Westfall"], ["Next", "Darkshore (16\u{2013}21)"]], "progress": "Not started",
			"pitch": "Farms and bandits.", "pros": ["Compact", "Flight path"], "cons": "Long walks", "load": "Load guide", "newTab": true, "selectedRow": true,
			"calls": 0, "open": true, "tip": "Double-click a guide or press Enter to load it.",
			"choice": ["Next", "Your choice: Desolace or Feralas"],
			"open1": {
				"progress": "Open in tab 1  \u{b7}  step 3 of 8", "pct": "29%", "track": true, "load": "Continue", "newTab": false, "loadWidth": 324,
				"facts": [["Steps", "8"], ["Quests", "4"], ["Quests in", "Elwynn Forest"], ["Next", "Westfall (12\u{2013}17)"]],
			},
			"saved": "forever/alliance/human/01-elwynn-forest", "again": "Elwynn Forest",
		})
	);
}

#[test]
fn a_class_guide_s_details_carry_the_class_quest_heads_up_after_why() {
	let out = run_all(
		r#"
		local id = "forever/class/paladin/test"
		uistub.guides[id] = { id = id, pack = "guides", title = "Storm", category = "Class", folder = "Paladin", minLevel = 22, maxLevel = 30,
			zone = 1439, zoneName = "Darkshore", why = "A cloak.",
			steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
		table.insert(uistub.order, id)
		local asked
		Polestar.QoL = Polestar.QoL or {}
		Polestar.QoL.ClassQuests = {
			Heads = function(g) asked = g.id; return { quests = 6 } end,
			HeadsLine = function(h) return h.quests == 6 and "Long chain: 6 quests across 4 zones" or nil end,
		}
		UI.ShowPicker()
		P.SetCategory("All") -- Browse: Home's details follow its own list
		P.Select(id)
		emit({ asked = asked, facts = { P.detail.facts[1], P.detail.facts[2] } })
		P.Select("forever/alliance/02-westfall")
		emit(P.detail.facts[1][1])"#,
		"",
	);
	assert_eq!(out[0], json!({ "asked": "forever/class/paladin/test", "facts": [["Why", "A cloak."], ["Heads-up", "Long chain: 6 quests across 4 zones"]] }));
	assert_eq!(out[1], "Steps", "a leveling guide has none");
}

#[test]
fn a_class_guide_s_details_lead_with_its_reward_item_and_spell_icons_quality_colour_the_game_s_tooltip_on_hover_and_why() {
	let out = run_all(
		r#"
		local id = "forever/class/warlock/test"
		uistub.guides[id] = { id = id, pack = "guides", title = "An Imp's Request", category = "Class", folder = "Warlock", minLevel = 50, maxLevel = 54,
			zone = 1429, zoneName = "Felwood",
			reward = { { spell = 23161, spellName = "Summon Dreadsteed" }, { item = 20536, itemName = "Soul Harvester", quality = 3, choice = true },
				{ item = 20534, itemName = "Abyss Shard", quality = 3, choice = true }, { text = "Summon Incubus" } },
			why = "A staff, an off-hand or a robe for the 50s.",
			steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
		table.insert(uistub.order, id)
		ITEM_QUALITY_COLORS = { [3] = { r = 0, g = 0.44, b = 0.87 } }
		Polestar.Compat.ItemIcon = function(item) return item == 20536 and 135139 or nil end
		Polestar.Compat.SpellIcon = function(spell) return spell == 23161 and 132238 or nil end
		local tips = {}
		GameTooltip.SetHyperlink = function(_, link) tips[#tips + 1] = link end
		GameTooltip.SetSpellByID = function(_, spell) tips[#tips + 1] = "spell:" .. spell end
		UI.ShowPicker()
		P.SetCategory("All") -- Browse: Home's details follow its own list
		P.Select(id)
		local d = D()
		local tiles = {}
		for _, t in ipairs(d.Rewards) do
			if t:IsShown() then
				stub.RunScript(t, "OnEnter")
				tiles[#tiles + 1] = { t.Name:GetText(), t.Icon:GetTexture() }
			end
		end
		emit({ reward = P.detail.reward, facts = { P.detail.facts[1], P.detail.facts[2], P.detail.facts[3] }, tiles = tiles, tips = tips,
			blue = select(3, d.Rewards[3].Name:GetTextColor()) > 0.8 })
		P.Select("forever/alliance/02-westfall")
		local shown = 0
		for _, t in ipairs(d.Rewards) do if t:IsShown() then shown = shown + 1 end end
		emit({ shown = shown, reward = P.detail.reward == nil, first = P.detail.facts[1][1] })"#,
		"",
	);
	let (rows, after) = (&out[0], &out[1]);
	assert_eq!(
		rows["reward"],
		json!([
			{ "kind": "spell", "id": 23161, "name": "Summon Dreadsteed" },
			{ "kind": "text", "name": "Summon Incubus" },
			{ "kind": "item", "id": 20536, "name": "Soul Harvester", "choice": true },
			{ "kind": "item", "id": 20534, "name": "Abyss Shard", "choice": true },
		])
	);
	assert_eq!(rows["facts"], json!([["Reward", "Summon Dreadsteed, Summon Incubus"], ["Choose one", "Soul Harvester, Abyss Shard"], ["Why", "A staff, an off-hand or a robe for the 50s."],]));
	assert_eq!(rows["tiles"].as_array().unwrap().len(), 4);
	assert_eq!(rows["tiles"][0][1], 132238, "the spell's icon");
	assert_eq!(rows["tiles"][2][1], 135139, "the item's icon");
	assert_eq!(rows["tips"], json!(["spell:23161", "item:20536", "item:20534"]), "items and spells show the game's tooltip; words none");
	assert_eq!(rows["blue"], true, "a rare item in its quality colour");
	assert_eq!(*after, json!({ "shown": 0, "reward": true, "first": "Steps" }));
}

#[test]
fn reward_tiles_an_uncached_item_s_tooltip_fills_in_when_the_item_arrives_the_pane_asks_for_its_items_and_modified_clicks_act_as_on_any_item_or_spell_button() {
	let out = run(r#"
		local id = "forever/class/warlock/test"
		uistub.guides[id] = { id = id, pack = "guides", title = "An Imp's Request", category = "Class", folder = "Warlock", minLevel = 50, maxLevel = 54,
			reward = { { spell = 691, spellName = "Summon Felhunter" }, { item = 20536, itemName = "Soul Harvester", quality = 3, choice = true },
				{ item = 20534, itemName = "Abyss Shard", quality = 3, choice = true } },
			steps = { { title = "One", goals = { { t = "note", text = "One", status = "pending" } } } } }
		table.insert(uistub.order, id)
		local cached, requested, spellsRequested = {}, {}, {}
		local names = { [20536] = "Soul Harvester", [20534] = "Abyss Shard" }
		local function link(item) return "|cff0070dd|Hitem:" .. item .. "::::::::50:::::|h[" .. names[item] .. "]|h|r" end
		local C = Polestar.Compat
		C.RequestItem = function(item) if cached[item] then return true end requested[#requested + 1] = item; return false end
		C.ItemLink = function(item) return cached[item] and link(item) or nil end
		C.RequestSpell = function(spell) spellsRequested[#spellsRequested + 1] = spell; return false end
		C.SpellLink = function(spell) return "|cff71d5ff|Hspell:" .. spell .. ":0|h[Summon Felhunter]|h|r" end
		GameTooltip.GetOwner = function(self) return self.owner end
		GameTooltip.IsOwned = function(self, f) return self.owner == f end
		GameTooltip.SetHyperlink = function(self, l)
			local item = tonumber(l:match("item:(%d+)"))
			self.lines = { cached[item] and names[item] or "Retrieving item information" }
		end
		GameTooltip.SetSpellByID = function(self, spell) self.lines = { "spell " .. spell } end
		local calls = {}
		function IsModifiedClick(kind)
			if kind == "CHATLINK" then return stub.keys.shift == true end
			if kind == "DRESSUP" then return stub.keys.ctrl == true end
			return (stub.keys.shift or stub.keys.ctrl or stub.keys.alt) and true or false
		end
		ChatFrameUtil = { InsertLink = function(l) calls[#calls + 1] = "chat " .. l; return true end }
		function DressUpItemLink(l) calls[#calls + 1] = "dressup " .. l; return true end
		function HandleModifiedItemClick(l)
			if IsModifiedClick("CHATLINK") and ChatFrameUtil.InsertLink(l) then return true end
			if IsModifiedClick("DRESSUP") then return DressUpItemLink(l) end
			return false
		end
		Polestar.Hooks.ItemClick("test", function(_, item) if IsAltKeyDown() then calls[#calls + 1] = "guide " .. item end end)
		UI.ShowPicker()
		P.SetCategory("All") -- Browse: Home's details follow its own list
		P.Select(id)
		local d = D()
		local r = { requested = requested, spellsRequested = spellsRequested }
		local spell, harvester, shard = d.Rewards[1], d.Rewards[2], d.Rewards[3]
		stub.RunScript(harvester, "OnEnter")
		r.before = { GameTooltip.lines[1], GameTooltip:IsShown() }
		cached[20536] = true
		stub.fire("GET_ITEM_INFO_RECEIVED", 20534, true)
		r.other = GameTooltip.lines[1]
		stub.fire("GET_ITEM_INFO_RECEIVED", 20536, true)
		r.after = { GameTooltip.lines[1], GameTooltip.owner == harvester }
		stub.RunScript(harvester, "OnLeave")
		stub.fire("GET_ITEM_INFO_RECEIVED", 20536, true)
		r.left = GameTooltip:IsShown()
		cached[20534] = true
		stub.RunScript(spell, "OnEnter")
		stub.fire("SPELL_DATA_LOAD_RESULT", 691, true)
		r.spellTip = GameTooltip.lines[1]
		stub.keys.ctrl = true; stub.RunScript(harvester, "OnClick", "LeftButton"); stub.keys.ctrl = false
		stub.keys.shift = true; stub.RunScript(harvester, "OnClick", "LeftButton"); stub.RunScript(spell, "OnClick", "LeftButton"); stub.keys.shift = false
		stub.keys.alt = true; stub.RunScript(harvester, "OnClick", "LeftButton")
		cached[20534] = false
		stub.RunScript(shard, "OnClick", "LeftButton"); stub.keys.alt = false
		stub.RunScript(harvester, "OnClick", "LeftButton")
		r.calls = calls
		emit(r)"#);
	assert_eq!(out["requested"].as_array().unwrap()[..2], [20536, 20534], "the pane asks for its reward items as it paints them");
	assert_eq!(out["spellsRequested"].as_array().unwrap()[..1], [691], "and for its spells");
	assert_eq!(out["before"], json!(["Retrieving item information", true]));
	assert_eq!(out["other"], "Retrieving item information", "another item arriving leaves the tooltip alone");
	assert_eq!(out["after"], json!(["Soul Harvester", true]), "the item arriving fills the tooltip in");
	assert_eq!(out["left"], false, "nothing reopens once the cursor has left");
	assert_eq!(out["spellTip"], "spell 691");
	assert_eq!(
		out["calls"],
		json!([
			"dressup |cff0070dd|Hitem:20536::::::::50:::::|h[Soul Harvester]|h|r",
			"chat |cff0070dd|Hitem:20536::::::::50:::::|h[Soul Harvester]|h|r",
			"chat |cff71d5ff|Hspell:691:0|h[Summon Felhunter]|h|r",
			"guide 20536",
			"guide 20534",
		]),
		"Ctrl tries it on, Shift links the item or spell, Alt still guides (an uncached item too); a plain click does nothing"
	);
}

#[test]
fn load_guide_replaces_the_current_tab_open_in_new_tab_adds_one_double_click_and_enter_load() {
	let out = run(r#"
		uistub.openTabs(TABS, 1)
		Polestar.Set("ui.shown", false)
		local r = {}
		UI.ShowPicker(); P.SetCategory("Leveling"); P.Select("forever/alliance/02-westfall")
		D().Load:Click()
		r.load = { lastCall("SetGuide"), Polestar.Get("ui.shown"), PolestarPicker:IsShown() }
		UI.ShowPicker(); P.Select("forever/alliance/dwarf-gnome/01-dun-morogh")
		D().NewTab:Click()
		r.newTab = { lastCall("OpenTab"), PolestarPicker:IsShown() }
		UI.ShowPicker(); P.SetCategory("Professions")
		stub.RunScript(rowFor("Cooking 1-300"), "OnDoubleClick", "LeftButton")
		r.double = { lastCall("SetGuide"), PolestarPicker:IsShown() }
		UI.ShowPicker(); P.SetQuery("darkshore")
		stub.RunScript(PolestarPicker.Search, "OnEnterPressed")
		r.enter = { lastCall("SetGuide"), PolestarPicker:IsShown() }
		emit(r)"#);
	assert_eq!(out["load"], json!([["SetGuide", "forever/alliance/02-westfall"], true, false]));
	assert_eq!(out["newTab"], json!([["OpenTab", "forever/alliance/dwarf-gnome/01-dun-morogh"], false]));
	assert_eq!(out["double"], json!([["SetGuide", "forever/professions/cooking"], false]));
	assert_eq!(out["enter"], json!([["SetGuide", "forever/alliance/03-darkshore"], false]));
}

#[test]
fn from_the_guide_window_s_loading_opens_a_new_tab_no_faction_filter_no_tabs_api_no_new_tab_button() {
	let out = run(r#"
		uistub.openTabs(TABS, 1)
		UI.ShowPicker({ newTab = true })
		local r = { subtitle = PolestarPicker.Subtitle:GetText(), newTabMode = P.IsNewTabMode(), filter = PolestarPicker.factionButtons ~= nil }
		P.SetCategory("Leveling")
		P.Select("forever/alliance/dwarf-gnome/01-dun-morogh")
		r.primary = { load = D().Load.psPrimary or false, newTab = D().NewTab.psPrimary or false }
		r.tip = rowFor("Dun Morogh").psTip
		stub.RunScript(rowFor("Dun Morogh"), "OnDoubleClick", "LeftButton")
		r.call = lastCall("OpenTab")
		r.tabs = #select(1, Polestar.Engine.GetTabs())
		emit(r)"#);
	assert_eq!(
		out,
		json!({
			"subtitle": "Pick a guide to open in a new tab.", "newTabMode": true, "filter": false, "primary": { "load": false, "newTab": true },
			"call": ["OpenTab", "forever/alliance/dwarf-gnome/01-dun-morogh"], "tabs": 4,
			"tip": "Double-click a guide or press Enter to open it in a new tab.",
		})
	);
	let plain = run_all(
		r#"
		UI.ShowPicker(); P.Select("forever/alliance/02-westfall")
		emit({ newTab = D().NewTab:IsShown(), load = D().Load.Label:GetText(), primary = D().Load.psPrimary or false })"#,
		"{ noTabs = true }",
	)
	.remove(0);
	assert_eq!(plain, json!({ "newTab": false, "load": "Load guide", "primary": true }));
}

#[test]
fn home_puts_the_active_tab_first_as_a_card_the_other_tabs_as_rows_then_the_suggestions_a_row_selects_a_double_click_switches() {
	let out = run(&format!(
		"{CARDS}{}",
		r#"
		uistub.player.level = 11
		uistub.openTabs(TABS, 1)
		UI.ShowPicker()
		local info = {}
		for i, c in ipairs(cards()) do info[i] = { c.Title:GetText(), c.Pct:GetText(), c.psIndex } end
		local hero = cards()[1]
		local r = { view = P.View(), homeOn = tab("home").psSelected, folders = folders(), suggested = suggested(), info = info, shown = P.shown.cards,
			hero = { hero.Step:GetText(), hero.Go.Label:GetText() } }
		cards()[2]:Click()
		r.selected = { P.Selected(), D().Title:GetText(), PolestarPicker:IsShown() }
		stub.RunScript(cards()[2], "OnDoubleClick", "LeftButton")
		r.continued = { lastCall("SelectTab"), select(2, Polestar.Engine.GetTabs()), PolestarPicker:IsShown() }
		emit(r)"#
	));
	assert_eq!(out["view"], "home");
	assert_eq!(out["homeOn"], true);
	assert_eq!(out["folders"], json!(["Other tabs 2", "Suggested for you 2"]));
	// The guide for the player's level is always suggested, open or not (its row says "Tab 1"); level 11 is one
	// level below its follow-up (12), which says why it is there.
	assert_eq!(out["suggested"], json!(["Elwynn Forest (1\u{2013}13) | Tab 1", "Westfall (12\u{2013}17) | After Elwynn Forest"]));
	// The active tab's card, then the other tabs' rows.
	assert_eq!(out["shown"], 1);
	assert_eq!(out["info"], json!([["Elwynn Forest", "29%", 1], ["Tailoring 1-300", "25%", 2], ["Stormwind Reputation", "50%", 3]]));
	assert!(text(&out["hero"][0]).starts_with("Step 3 of 8"), "{}", out["hero"]);
	assert_eq!(out["hero"][1], "Continue");
	assert_eq!(out["selected"], json!(["forever/professions/tailoring", "Tailoring 1-300", true]));
	assert_eq!(out["continued"], json!([["SelectTab", 2], 2, false]));
}

#[test]
fn a_follow_up_guide_is_suggested_from_one_level_below_its_minimum() {
	let out = run(r#"
		uistub.player.level = 10
		uistub.openTabs(TABS, 1)
		UI.ShowPicker()
		local r = { at10 = suggested() }
		uistub.player.level = 11
		P.Render()
		r.at11 = suggested()
		emit(r)"#);
	assert_eq!(out["at10"], json!(["Elwynn Forest (1\u{2013}13) | Tab 1"]));
	assert_eq!(out["at11"], json!(["Elwynn Forest (1\u{2013}13) | Tab 1", "Westfall (12\u{2013}17) | After Elwynn Forest"]));
}

// Home's open tabs under a test's eye: the active tab's card, then the other tabs' rows, top to bottom.
const CARDS: &str = r#"
local function cards()
	local out = {}
	for _, f in ipairs(stub.frames) do
		if rawget(f, "psIndex") and f.psGuide and f:IsShown() and f:GetParent() == PolestarPicker.Scroll.Child then out[#out + 1] = f end
	end
	table.sort(out, function(a, b) return select(5, a:GetPoint(1)) > select(5, b:GetPoint(1)) end)
	return out
end
local function cardTitles()
	local out = {}
	for i, c in ipairs(cards()) do out[i] = c.Title:GetText() .. " | Tab " .. c.psIndex end
	return out
end
local function menuItems()
	local out = {}
	for _, m in ipairs(PolestarMenu.rows) do if m:IsShown() then out[#out + 1] = m.Text:GetText() end end
	return out
end
local function menuPick(text)
	for _, m in ipairs(PolestarMenu.rows) do if m:IsShown() and m.Text:GetText() == text then m:Click() return end end
end
local function more() return PolestarPicker.CardsMore:IsShown() and PolestarPicker.CardsMore.Label:GetText() or false end
local SIX = {}
for i = 1, 6 do SIX[i] = { uistub.order[i], 1 } end
"#;

// A player on Discord asked how to close a guide tab. On Home a tab's row says so in its tooltip and closes its tab
// from its right-click menu; the active tab's card has the same menu on its Tab options button and on a right-click.
// The list follows at once.
#[test]
fn a_tab_s_card_or_row_closes_its_tab_from_its_menu_and_the_list_follows() {
	let out = run(&format!(
		"{CARDS}{}",
		r#"
		uistub.openTabs(TABS, 1)
		UI.ShowPicker()
		local row = cards()[2]
		local r = { before = cardTitles() }
		stub.RunScript(row, "OnEnter")
		r.tip = GameTooltip.lines
		stub.RunScript(row, "OnLeave")
		stub.RunScript(row, "OnClick", "RightButton")
		r.items = menuItems()
		menuPick("Close tab")
		r.closed = { lastCall("CloseTab"), cardTitles(), folders()[1] }
		local hero = cards()[1]
		r.optionsTip = hero.More.psTip
		hero.More:Click()
		r.heroItems = menuItems()
		menuPick("Move right")
		r.moved = lastCall("MoveTab")
		stub.RunScript(cards()[1], "OnClick", "RightButton")
		menuPick("Close tab")
		r.menuClosed = { lastCall("CloseTab"), cardTitles() }
		emit(r)"#
	));
	assert_eq!(out["before"], json!(["Elwynn Forest | Tab 1", "Tailoring 1-300 | Tab 2", "Stormwind Reputation | Tab 3"]));
	assert!(out["tip"].to_string().contains("Right-click for tab options"), "{}", out["tip"]);
	assert_eq!(out["items"], json!(["Close tab", "Move left", "Move right"]));
	assert_eq!(out["closed"], json!([["CloseTab", 2], ["Elwynn Forest | Tab 1", "Stormwind Reputation | Tab 2"], "Other tabs 1"]));
	assert_eq!(out["optionsTip"], "Tab options");
	assert_eq!(out["heroItems"], json!(["Close tab", "Move left", "Move right"]));
	assert_eq!(out["moved"], json!(["MoveTab", 1, 2]));
	// Elwynn Forest moved to tab 2 and stays active, so its card still leads; its menu closes tab 2.
	assert_eq!(out["menuClosed"], json!([["CloseTab", 2], ["Stormwind Reputation | Tab 1"]]));
}

// With six tabs open Home shows the active tab's card, then the other tabs most recently used first, three of them;
// "Show all 5" on their label lists every one and stays so for the session.
#[test]
fn other_tabs_follow_the_active_tab_most_recent_first_three_until_show_all_which_is_remembered_for_the_session() {
	let out = run(&format!(
		"{CARDS}{}",
		r#"
		uistub.openTabs(SIX, 1)
		Polestar.Fire("GUIDE_CHANGED", SIX[5][1])
		Polestar.Fire("GUIDE_CHANGED", SIX[3][1])
		Polestar.Fire("GUIDE_CHANGED", SIX[1][1])
		UI.ShowPicker()
		local r = { folder = folders()[1], row = cardTitles(), more = more() }
		PolestarPicker.CardsMore:Click()
		r.all = cardTitles()
		r.less = more()
		PolestarPicker:Hide()
		UI.ShowPicker()
		r.again = #cards()
		PolestarPicker.CardsMore:Click()
		r.back = { #cards(), more() }
		emit(r)"#
	));
	assert_eq!(out["folder"], "Other tabs 5");
	let tabs = |v: &Value| -> Vec<String> { v.as_array().unwrap().iter().map(|t| text(t).rsplit("| ").next().unwrap().to_string()).collect() };
	assert_eq!(tabs(&out["row"]), ["Tab 1", "Tab 3", "Tab 5", "Tab 2"], "the active tab's card, then the ones used last");
	assert_eq!(out["more"], "Show all 5");
	assert_eq!(tabs(&out["all"]), ["Tab 1", "Tab 3", "Tab 5", "Tab 2", "Tab 4", "Tab 6"]);
	assert_eq!(out["less"], "Show fewer");
	assert_eq!(out["again"], 6, "the choice holds for the session");
	assert_eq!(out["back"], json!([4, "Show all 5"]));
}

// A wider guide menu (a skin's pickerW) still lists three other tabs before "Show all": the rows take the width.
#[test]
fn a_wider_guide_menu_still_lists_three_other_tabs_before_show_all() {
	let out = run(&format!(
		"{CARDS}{}",
		r#"
		local metric = Polestar.Theme.Metric
		Polestar.Theme.Metric = function(key, default, ...)
			if key == "pickerW" then return 1500 end
			return metric(key, default, ...)
		end
		uistub.openTabs(SIX, 1)
		UI.ShowPicker()
		emit({ n = #cards(), more = more() })"#
	));
	assert_eq!(out, json!({ "n": 4, "more": "Show all 5" }));
}

// "Suggested for you" always names the guide for the player's level, even when it is open; a follow-up only joins
// it near the end: at level 9, Elwynn Forest (1-13) open must not send the player on to Westfall (12-17).
#[test]
fn home_always_suggests_the_guide_for_the_player_s_level_and_its_follow_up_only_within_two_levels() {
	let out = run(r#"
		uistub.player.level = 9
		uistub.openTabs(TABS, 1)
		UI.ShowPicker()
		emit({ folders = folders(), suggested = suggested() })"#);
	assert_eq!(out["folders"], json!(["Other tabs 2", "Suggested for you 1"]));
	assert_eq!(out["suggested"], json!(["Elwynn Forest (1\u{2013}13) | Tab 1"]));
}

#[test]
fn current_lists_the_open_tabs_tab_and_progress_check_when_finished_recent_keeps_the_last_10_loaded() {
	let out = run(r#"
		uistub.openTabs(TABS, 1)
		uistub.complete()
		UI.ShowPicker()
		tab("current"):Click()
		local r = { view = P.View(), current = lines() }
		tab("recent"):Click()
		r.recent = lines()
		r.stored = Polestar.CharState().ui.recentGuides[1]
		-- Every guide that becomes the loaded one goes to the front, once.
		local ids = {}
		for _, id in ipairs(uistub.order) do ids[#ids + 1] = id end
		for i = 1, 12 do Polestar.Fire("GUIDE_CHANGED", ids[i]) end
		Polestar.Fire("GUIDE_CHANGED", ids[5])
		Polestar.Fire("GUIDE_CHANGED", nil)
		local list = Polestar.CharState().ui.recentGuides
		r.count, r.first, r.second, r.unique = #list, list[1], list[2], true
		local seen = {}
		for _, id in ipairs(list) do if seen[id] then r.unique = false end; seen[id] = true end
		-- GUIDE_CHANGED alone (no TABS_CHANGED after it) draws on the next frame.
		stub.advance(0.05)
		r.rows = #rows()
		emit(r)"#);
	assert_eq!(out["view"], "current");
	assert_eq!(
		out["current"],
		json!(["\u{2713} Elwynn Forest (1\u{2013}13) | Tab 1  \u{b7}  100%", "Tailoring 1-300 | Tab 2  \u{b7}  25%", "Stormwind Reputation (12\u{2013}60) | Tab 3  \u{b7}  50%",])
	);
	assert_eq!(out["recent"], json!(["\u{2713} Elwynn Forest (1\u{2013}13) | Tab 1"]));
	assert_eq!(out["stored"], "forever/alliance/human/01-elwynn-forest");
	assert_eq!(out["count"], 10);
	assert_eq!(out["first"], "forever/alliance/skyborne/01-zephras-isle");
	assert_eq!(out["second"], "forever/legacy/legacy-challenges");
	assert_eq!(out["unique"], true);
	assert_eq!(out["rows"], 7, "the 10 kept, less the Horde's Durotar, The Barrens and Orgrimmar Reputation (#2462)");
}

#[test]
fn favorites_the_star_in_the_details_toggles_a_guide_in_charstate_ui_favoriteguides_and_the_favorites_category() {
	let out = run(r#"
		UI.ShowPicker()
		P.SetCategory("All") -- Browse: Home's details follow its own list
		P.Select("forever/alliance/02-westfall")
		local star = D().Star
		local r = { before = star.psActive or false }
		star:Click()
		r.after = { star.psActive, star.psTip, Polestar.CharState().ui.favoriteGuides["forever/alliance/02-westfall"], nav("Favorites").Count:GetText() }
		nav("Favorites"):Click()
		r.list = lines()
		r.folders = folders()
		star:Click()
		r.removed = { Polestar.CharState().ui.favoriteGuides["forever/alliance/02-westfall"] or false, #rows(), PolestarPicker.Empty:IsShown() }
		emit(r)"#);
	assert_eq!(
		out,
		json!({
			"before": false,
			"after": [true, "Remove from favourites", true, "1"],
			"list": ["Westfall (12\u{2013}17)"], "folders": ["Alliance 1\u{2013}30 1"],
			"removed": [false, 0, true],
		})
	);
}

#[test]
fn the_details_art_the_zone_s_painting_from_the_client_around_the_guide_s_focus_the_night_band_without_it() {
	let out = run(r#"
		C_Map = C_Map or {}
		C_Map.GetMapArtLayers = function(id)
			if id == 1436 then return { { layerWidth = 1002, layerHeight = 668, tileWidth = 256, tileHeight = 256 } } end
			return {}
		end
		C_Map.GetMapArtLayerTextures = function() local t = {}; for i = 1, 12 do t[i] = 200000 + i end; return t end
		uistub.guides["forever/alliance/02-westfall"].zone = 1436
		Polestar.Engine.GuideFocus = function(id) if id == "forever/alliance/02-westfall" then return 56, 47 end end
		UI.ShowPicker()
		P.SetCategory("All") -- Browse: Home's details follow its own list
		P.Select("forever/alliance/02-westfall")
		local a = D().Art
		local tiles = 0
		for _, t in ipairs(a.Tiles) do if t:IsShown() then tiles = tiles + 1 end end
		local _, _, _, cx = a.Canvas:GetPoint(1)
		local r = { painted = P.detail.art, band = a.Band:IsShown(), tiles = tiles, first = a.Tiles[1]:GetTexture(), cw = a.Canvas:GetWidth(), cx = cx, w = a:GetWidth() }
		P.Select("forever/alliance/03-darkshore")
		local shown = 0
		for _, t in ipairs(a.Tiles) do if t:IsShown() then shown = shown + 1 end end
		r.other = { painted = P.detail.art, band = a.Band:IsShown(), tiles = shown }
		Polestar.CharState().ui.pickerSelected = "gone"
		PolestarPicker:Hide()
		Polestar.Engine.SetGuide(nil)
		uistub.suggest = nil
		UI.ShowPicker()
		r.none = { P.detail == nil, D().EmptyTitle:IsShown(), a.Band:IsShown(), D().Load:IsShown() }
		emit(r)"#);
	assert_eq!(out["painted"], true);
	assert_eq!(out["band"], false);
	let tiles = out["tiles"].as_f64().unwrap();
	assert!(tiles > 0.0 && tiles < 12.0, "only the tiles that meet the art are drawn ({} of 12)", out["tiles"]);
	let first = out["first"].as_f64().unwrap();
	assert!(first > 200000.0 && first <= 200012.0, "tiles come from the zone's art layer");
	// The focus (56%) sits at the band's centre, the painting never showing past its edge.
	let (cx, w, cw) = (out["cx"].as_f64().unwrap(), out["w"].as_f64().unwrap(), out["cw"].as_f64().unwrap());
	assert!((-cx + w / 2.0 - 0.56 * cw).abs() < 0.5, "centre {}", out["cx"]);
	assert_eq!(out["other"], json!({ "painted": false, "band": true, "tiles": 0 }));
	assert_eq!(out["none"], json!([true, true, true, false]));
}

// A `next` option with `when` is offered only while it holds (Engine.RouteOffered): the "Next" fact and the
// follow-ups Home suggests name only the options offered now.
#[test]
fn the_next_fact_and_the_suggested_follow_ups_list_only_the_options_offered_now() {
	let out = run(r#"
		uistub.player.level = 11
		uistub.openTabs(TABS, 1)
		local desolace, feralas = "forever/alliance/30-40/02-desolace", "forever/alliance/40-50/03-feralas"
		local offered = {}
		Polestar.Engine.RouteOffered = function(from, id) return offered[id] ~= false end
		UI.ShowPicker()
		local r = { suggested = suggested() }
		offered["forever/alliance/02-westfall"] = false
		P.Render()
		r.hidden = suggested()
		P.SetCategory("Leveling")
		rowFor("Westfall"):Click()
		westfall.nextChoices, westfall.nextWhen = { desolace, feralas }, { [feralas] = { { k = "level", op = ">=", n = 43 } } }
		P.Render()
		r.both = P.detail.facts[#P.detail.facts]
		offered[feralas] = false
		P.Render()
		r.one = P.detail.facts[#P.detail.facts]
		offered[desolace] = false
		P.Render()
		r.none = P.detail.facts[#P.detail.facts][1]
		westfall.nextChoices, westfall.nextWhen = nil, nil
		emit(r)"#);
	assert_eq!(out["suggested"], json!(["Elwynn Forest (1\u{2013}13) | Tab 1", "Westfall (12\u{2013}17) | After Elwynn Forest"]));
	assert_eq!(out["hidden"], json!(["Elwynn Forest (1\u{2013}13) | Tab 1"]));
	assert_eq!(out["both"], json!(["Next", "Your choice: Desolace or Feralas"]));
	assert_eq!(out["one"], json!(["Next", "Desolace (31\u{2013}34)"]));
	assert_ne!(out["none"], "Next");
}

// Fitz, 0.3.5 preview (EllesmereUI's font, menu scale 90 %): on a fresh client start the hub's rail labels drew
// blank, one or two excepted, and stayed blank on every return from Options; a /reload brought them back. The
// client lays a window's first strings out blank and draws them only once their text is set again in a later frame
// (setting the same text changes nothing). The stub models that: a label set in the frame its window shows is
// blank until set in a later one. Every rail label must show, at 80, 90 and 100 %, in English and German.
fn rail_labels(before: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: before.into(),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: format!(
			"uistub.install()\nstub.login()\nlocal UI, P = Polestar.UI, Polestar.UI.Picker\n{}",
			r#"
		local hooked = {}
		local function shown(f)
			for _, b in ipairs(f.railButtons) do
				local l = b.Label
				if not hooked[l] then
					hooked[l] = true
					local set = l.SetText
					l.SetText = function(self, ...)
						if GetTime() > self.psShownAt then self.psBlank = nil end
						return set(self, ...)
					end
				end
				l.psBlank, l.psShownAt = true, GetTime()
			end
		end
		local function labels(f)
			local out = {}
			for _, b in ipairs(f.railButtons) do
				if b:IsShown() then out[#out + 1] = b.Label.psBlank and "" or (b.Label:GetText() or "") end
			end
			return out
		end
		local out = {}
		for _, scale in ipairs({ 0.8, 0.9, 1 }) do
			-- The hub's own scale (the settings window has ui.menuScale).
			Polestar.Set("ui.pickerScale", scale)
			if PolestarPicker then PolestarPicker:Hide() end
			if PolestarOptions then PolestarOptions:Hide() end
			UI.ShowPicker()
			shown(PolestarPicker)
			stub.advance(0.1)
			local first = labels(PolestarPicker)
			UI.ShowOptions()
			shown(PolestarOptions)
			stub.advance(0.1)
			local options = #labels(PolestarOptions)
			-- The settings are a window of their own (no rail): the hub closed and opened again.
			PolestarPicker:Hide()
			UI.ShowPicker()
			shown(PolestarPicker)
			stub.advance(0.1)
			local want = {}
			for _, item in ipairs(P.FootItems()) do want[#want + 1] = item.label end
			for _, item in ipairs(P.RailItems()) do want[#want + 1] = item.label end
			out[#out + 1] = { scale = PolestarPicker:GetScale(), want = want, first = first, options = options, back = labels(PolestarPicker) }
		end
		emit(out)"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn every_rail_label_shows_on_the_hub_s_first_show_and_on_the_way_back_from_options_at_80_90_and_100_percent_in_english_and_german() {
	let german = format!("function GetLocale() return \"deDE\" end\n{}", forge_addontest::shipped_strings("deDE"));
	for (locale, before, lookup) in [("enUS", "", "Lookup"), ("deDE", german.as_str(), "Nachschlagen")] {
		let out = rail_labels(before);
		let runs = out.as_array().unwrap();
		assert_eq!(runs.len(), 3);
		for (run, scale) in runs.iter().zip([0.8, 0.9, 1.0]) {
			assert_eq!(run["scale"].as_f64().unwrap(), scale, "{locale}");
			let want = &run["want"];
			assert!(want.as_array().unwrap().iter().any(|l| l.as_str() == Some(lookup)), "{locale}: {want}");
			assert_eq!(&run["first"], want, "{locale} {scale}: the hub's first show");
			assert_eq!(run["options"], 0, "{locale} {scale}: the settings window has no rail");
			assert_eq!(&run["back"], want, "{locale} {scale}: back from the settings");
		}
	}
}

// Fitz's 0.4.4 probe: "Open in new tab" took 312 ms of one frame. The tab change it makes (TABS_CHANGED,
// GUIDE_CHANGED) drew the whole menu again, every card, right before the menu closed. Loading from the menu draws
// nothing, including when opening a guide beyond the old six-tab limit.
#[test]
fn loading_a_guide_from_the_menu_into_a_new_tab_closes_it_without_drawing_it_again() {
	let out = run(r#"
		UI.ShowPicker({ newTab = true })
		stub.advance(0.1)
		local before = P.shown
		P.Load("forever/alliance/02-westfall", true)
		local call = lastCall("OpenTab")
		local r = { drew = P.shown ~= before, open = PolestarPicker:IsShown(), opened = call and call[2] }
		for _, id in ipairs({ "forever/alliance/03-darkshore", "forever/alliance/dwarf-gnome/01-dun-morogh", "forever/professions/cooking",
			"forever/professions/first-aid", "forever/alliance/nightelf/01-teldrassil", "forever/exploration/eastern-kingdoms-1-30" }) do
			if #Polestar.Engine.GetTabs() < 6 then Polestar.Engine.OpenTab(id, false) end
		end
		r.tabs = #Polestar.Engine.GetTabs()
		UI.ShowPicker({ newTab = true })
		stub.advance(0.1)
		before = P.shown
		P.Load("forever/legacy/legacy-challenges", true)
		r.seventh = { open = PolestarPicker:IsShown(), drew = P.shown ~= before, count = #Polestar.Engine.GetTabs() }
		emit(r)"#);
	assert_eq!(out["opened"], "forever/alliance/02-westfall", "the guide opens in a new tab: {out}");
	assert_eq!(out["open"], false, "the menu closes: {out}");
	assert_eq!(out["drew"], false, "the menu is not drawn again for the tab it opened: {out}");
	assert_eq!(out["tabs"], 6, "six tabs open: {out}");
	assert_eq!(out["seventh"], json!({ "open": false, "drew": false, "count": 7 }), "the seventh tab opens and the menu closes without drawing again: {out}");
}
