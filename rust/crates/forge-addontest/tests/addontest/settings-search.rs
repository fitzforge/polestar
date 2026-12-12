//! The settings search as players use it (UI/Options.lua, "Search"; UI/SearchDropdown.lua): real queries typed into
//! the box, each with the rows that must lead its dropdown. Players read the first rows only (Fitz, 0.4.4.2-rc3:
//! "if I search ping I expect all PING related stuff at the top then variations like Pin below"): every word whole
//! first, then a word's start, then a hint word's synonyms, a typo only when nothing else matches it, a place
//! (page, tab or section) where its own name is the best match.

use forge_addontest::{emitted, shipped_strings, Addon, RunAddon};
use regex::Regex;
use serde_json::Value;

const ALL: [&str; 11] = [
	"Core/Core.xml",
	"Theme/Theme.xml",
	"Nav/Nav.xml",
	"Quests/Quests.xml",
	"Gear/Gear.xml",
	"Maps/Maps.xml",
	"QoL/QoL.xml",
	"Lookup/Lookup.xml",
	"Dungeons/Dungeons.xml",
	"UI/UI.xml",
	"Rares/Rares.xml",
];

const SOUND: &str = "ui.sounds|nav.arrivalSound|behavior.whileHereSound|nav.alertSound|rares.sound|rares.soundKit|ui.classCardSound";
const ALPHA: &str = "*Alpha|*Opacity|ui.opacity";

// (query, wanted, within, most): each wanted row ("a|b": any of them) is among the dropdown's first `within` rows,
// and "See all N results" says `most` at most (0: no limit). A row is a setting's key (its label when it has none)
// or a place, "page:", "tab:" or "section:" and its name, "~" before it for a row under "Related" (a 4-letter word's
// one letter off); "*" stands for any letters. In every dropdown the related rows, three at most, come last under
// their caption.
const CORPUS: &[(&str, &[&str], usize, u64)] = &[
	("ping", &["qol.pingTarget", "Target and ping", "Step button and ping"], 3, 0),
	// Then the variations under "Related": the pins (Fitz: "then variations like Pin below").
	("ping", &["~page:Map pins", "~tab:Pins", "~*"], 6, 0),
	("pings", &["qol.pingTarget", "Target and ping", "Step button and ping"], 3, 6),
	("pinging", &["qol.pingTarget", "Target and ping", "Step button and ping"], 3, 6),
	("ping quest", &["qol.pingTarget"], 1, 0),
	("ping target", &["qol.pingTarget", "Target and ping"], 2, 0),
	("how do i ping my target", &["qol.pingTarget", "Target and ping"], 2, 0),
	("keybind ping", &["Target and ping", "Step button and ping"], 2, 0),
	("pin", &["nav.stepPinSize", "section:Target pin"], 3, 0),
	("pins", &["tab:Pins"], 1, 0),
	("pins", &["page:Map pins"], 3, 0),
	("map pins", &["page:Map pins"], 1, 0),
	("pin size", &["nav.stepPinSize"], 1, 0),
	("numbered pins", &["section:Numbered pins|nav.upcomingPins"], 1, 0),
	("step numbers", &["section:Numbered pins|nav.upcomingPins|nav.stepNumbers|nav.stepNumberSize"], 1, 0),
	("ring", &["nav.arrowRingColor"], 1, 0),
	("loot", &["qol.fastLoot|qol.questLoot|party.lootNeeds|party.chatLoot|qol.stepInteract"], 1, 0),
	("look", &["tab:Look"], 1, 0),
	("hide the arrow", &["nav.arrow"], 1, 0),
	("arrow size", &["nav.arrowScale"], 1, 0),
	("bigger arrow", &["nav.arrowScale"], 1, 0),
	("how do i make the arrow bigger", &["nav.arrowScale"], 1, 0),
	("arrow colour", &["nav.arrowColor"], 1, 0),
	("arrow color", &["nav.arrowColor"], 1, 0),
	("bigger text", &["ui.textSize"], 1, 0),
	("text size", &["ui.textSize"], 1, 0),
	("where is the text size", &["ui.textSize"], 1, 0),
	("font", &["ui.font"], 1, 0),
	("change font", &["ui.font"], 1, 0),
	("auto accept", &["behavior.autoAccept"], 1, 0),
	("autoaccept", &["behavior.autoAccept"], 1, 0),
	("auto turn in", &["behavior.autoTurnin"], 1, 0),
	("turn off sound", &[SOUND], 1, 0),
	("sound", &[SOUND], 1, 0),
	// Not the Muted text colour, whose label only starts with the word.
	("mute", &[SOUND], 1, 0),
	("mute sounds", &[SOUND], 1, 0),
	("minimap icon", &["maps.minimapButtonIcon"], 1, 0),
	("minimap button", &["maps.minimapButton"], 1, 0),
	("hide minimap button", &["maps.minimapButton"], 1, 0),
	("minimap coordinates", &["maps.minimapCoords"], 1, 0),
	// "Route line on the minimap" says both words whole; the page and Route lines ("lines") start one.
	("route line", &["nav.minimapRoute|nav.routeLines"], 1, 0),
	("route line", &["nav.routeLines"], 2, 0),
	("route lines", &["page:Route lines"], 1, 0),
	("tranparency", &[ALPHA], 1, 0),
	("transparency", &[ALPHA], 1, 0),
	("opacity", &[ALPHA], 1, 0),
	("see through", &[ALPHA], 1, 0),
	("colour", &["tab:Colour"], 1, 0),
	("color", &["tab:Colour"], 1, 0),
	("background colour", &["ui.bgColor"], 1, 0),
	("border", &["ui.borderSize|guideWindow.border"], 1, 0),
	("reduce motion", &["ui.reduceMotion"], 1, 0),
	("animations", &["ui.animSpeed|ui.reduceMotion"], 1, 0),
	// "ship" and "skin" for "skip" only under Related, after the settings that say the words.
	("skip grey", &["behavior.skipGrey"], 1, 0),
	("skip gray", &["behavior.skipGrey"], 1, 0),
	("target button", &["qol.targetButton"], 1, 0),
	("target list", &["qol.targetListStyle|qol.targetRows|buttons.listUp|qol.targetButton"], 1, 0),
	// The Sounds page's "While you're here" switch (its sound) has the same label and ties with it.
	("while you're here", &["behavior.whileHere"], 2, 0),
	("dynamic questing", &["section:Dynamic Questing|behavior.whileHere"], 1, 0),
	("dynamic questing", &["behavior.whileHere"], 2, 0),
	("lock window", &["ui.locked"], 1, 0),
	("move frames", &["Move frames"], 1, 0),
	("scale", &["ui.scale"], 1, 0),
	("window scale", &["ui.scale"], 1, 0),
	("quest tracker", &["qol.hideQuestTracker"], 1, 0),
	("hide quest tracker", &["qol.hideQuestTracker"], 1, 0),
	("xp tracker", &["section:XP tracker|qol.xpTracker"], 1, 0),
	("xp tracker", &["qol.xpTracker"], 2, 0),
	("guide level", &["qol.xpTargetMark"], 1, 0),
	("progress bar", &["guideWindow.progress|ui.footAt"], 1, 0),
	("still to do", &["section:Still to do|guideWindow.stillToDo"], 1, 0),
	("sell junk", &["qol.sellJunk"], 1, 0),
	("sell grey", &["qol.sellJunk"], 1, 0),
	("auto repair", &["qol.autoRepair"], 1, 0),
	("repiar", &["qol.autoRepair"], 3, 0),
	("fast loot", &["qol.fastLoot"], 1, 0),
	("autoloot", &["qol.fastLoot"], 1, 0),
	("hearthstone", &["buttons.hearthSize|qol.hearthButton"], 1, 0),
	("flight path", &["maps.taxiPins|behavior.whileHereFlights|qol.flightAutoTake|qol.flightAutoOpen"], 1, 0),
	("boat", &["maps.dockPins|nav.boatColor|nav.shareTransit"], 1, 0),
	("zeppelin", &["maps.dockPins|nav.zeppelinColor"], 1, 0),
	("rare alert", &["tab:Rare alert|rares.alerts"], 1, 0),
	("toasts", &["page:Alerts & toasts"], 1, 0),
	("keybind", &["buttons.hotkey"], 8, 0),
	("key bindings", &["tab:Key bindings"], 1, 0),
	("hide errors", &["qol.hideErrors"], 1, 0),
	("chat messages", &["ui.chatMessages"], 1, 0),
	("quest levels", &["qol.questLevels"], 1, 0),
	("gossip", &["qol.skipGossip"], 1, 0),
	("summon", &["qol.acceptSummon"], 1, 0),
	("pause", &["section:Pause|Pause"], 1, 0),
	("spawn markers", &["section:Spawn markers|mobMarkers.enabled"], 1, 0),
	("profiles", &["page:Profiles"], 1, 0),
	("gamepad", &["page:Gamepad"], 1, 0),
];

// The same on a translated client: (locale, query, wanted, within).
const LOCALES: &[(&str, &str, &str, usize)] = &[
	("deDE", "Plündern", "qol.fastLoot", 1),
	("deDE", "plundern", "qol.fastLoot", 1),
	("deDE", "autoloot", "qol.fastLoot", 1),
	("deDE", "how do I lock the window", "ui.locked", 1),
	("zhCN", "怎么锁定窗口？", "ui.locked", 1),
	("zhCN", "小地图按钮", "maps.minimapButton", 1),
	("zhCN", "信号", "qol.pingTarget", 3),
	("ruRU", "Как мне закрепить окно?", "ui.locked", 1),
];

// The dropdown's rows for each query (as ids, see CORPUS) and its "See all" count.
fn dropdown(before: &str, queries: &[&str]) -> Vec<(Vec<String>, u64, bool)> {
	let list: Vec<String> = queries.iter().map(|q| format!("{q:?}")).collect();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: before.into(),
		addons: vec![Addon::files("Polestar", &ALL)],
		script: format!(
			r#"Polestar.UI.LoadOptions()
uistub.install()
stub.login()
local O = Polestar.UI.Options
Polestar.UI.ShowOptions("guide")
local box = PolestarOptions.Search
local out = {{}}
for i, q in ipairs({{ {} }}) do
	box:SetFocus(); box:SetText(q); stub.RunScript(box, "OnTextChanged", true)
	local rows, count = {{}}, 0
	for _, r in ipairs(O.Dropdown.Rows()) do
		local mark = r.related and "~" or ""
		if r.kind == "setting" then rows[#rows + 1] = mark .. (r.key or r.label)
		elseif r.kind == "all" then count = tonumber(r.text:match("%d+")) or 0
		else rows[#rows + 1] = mark .. r.kind .. ":" .. r.label end
	end
	local caption = PolestarOptionsMatches.Related
	out[i] = {{ rows = rows, count = count, caption = caption:IsShown() and caption:GetText() == Polestar.L["Related"] }}
end
emit(out)"#,
			list.join(", ")
		),
		..Default::default()
	})
	.remove(0);
	out.as_array()
		.unwrap()
		.iter()
		.map(|q| {
			let rows = match &q["rows"] {
				Value::Array(a) => a.iter().map(|r| r.as_str().unwrap().to_string()).collect(),
				_ => vec![],
			};
			(rows, q["count"].as_u64().unwrap(), q["caption"] == true)
		})
		.collect()
}

// Does row id `row` answer `want` ("a|b", "*" any letters)?
fn answers(want: &str, row: &str) -> bool {
	want.split('|').any(|w| if w.contains('*') { Regex::new(&format!("^{}$", regex::escape(w).replace("\\*", ".*"))).unwrap().is_match(row) } else { w == row })
}

// Why a query's dropdown misses, or None.
fn miss(query: &str, wanted: &[&str], within: usize, most: u64, (rows, count, caption): &(Vec<String>, u64, bool)) -> Option<String> {
	let count = *count;
	let related = rows.iter().filter(|r| r.starts_with('~')).count();
	if related > 3 || rows.iter().skip_while(|r| !r.starts_with('~')).any(|r| !r.starts_with('~')) || *caption != (related > 0) {
		return Some(format!("{query:?}: the related rows, three at most, come last under their caption; got {rows:?}, caption {caption}"));
	}
	let top: Vec<&String> = rows.iter().take(within).collect();
	let mut used = vec![false; top.len()];
	let mut lacking = vec![];
	for want in wanted {
		match top.iter().enumerate().find(|(i, r)| !used[*i] && answers(want, r)) {
			Some((i, _)) => used[i] = true,
			None => lacking.push(*want),
		}
	}
	let over = most > 0 && count > most;
	if lacking.is_empty() && !over {
		return None;
	}
	let shown: Vec<&String> = rows.iter().take(6).collect();
	Some(format!("{query:?}: wanted {lacking:?} in the first {within}{}; got {shown:?}, See all {count}", if over { format!(", at most {most} results") } else { String::new() }))
}

#[test]
fn players_queries_lead_with_the_settings_and_places_they_ask_for() {
	let queries: Vec<&str> = CORPUS.iter().map(|c| c.0).collect();
	let got = dropdown("", &queries);
	let wrong: Vec<String> = CORPUS.iter().zip(&got).filter_map(|((q, w, within, most), out)| miss(q, w, *within, *most, out)).collect();
	eprintln!("settings search corpus: {}/{} queries as wanted", CORPUS.len() - wrong.len(), CORPUS.len());
	assert!(wrong.is_empty(), "{} of {} queries:\n{}", wrong.len(), CORPUS.len(), wrong.join("\n"));
}

#[test]
fn players_queries_on_a_translated_client_lead_with_the_setting() {
	let mut wrong = vec![];
	for (locale, q, want, within) in LOCALES {
		let got = dropdown(&format!("function GetLocale() return \"{locale}\" end\n{}", shipped_strings(locale)), &[q]);
		if let Some(m) = miss(q, &[want], *within, 0, &got[0]) {
			wrong.push(format!("{locale} {m}"));
		}
	}
	assert!(wrong.is_empty(), "{}", wrong.join("\n"));
}

// "See all" counts the results and the related ones apart ("See all 3 results · 53 related"), and opens the results
// page with the results first and the related ones under their caption, last.
#[test]
fn see_all_counts_the_related_results_apart_and_the_page_lists_them_last_under_their_caption() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &ALL)],
		script: r#"Polestar.UI.LoadOptions()
uistub.install()
stub.login()
local O = Polestar.UI.Options
Polestar.UI.ShowOptions("guide")
local box = PolestarOptions.Search
box:SetFocus(); box:SetText("ping"); stub.RunScript(box, "OnTextChanged", true)
local rows = O.Dropdown.Rows()
local footer = rows[#rows].text
stub.RunScript(box, "OnEnterPressed")
local r = O.results
local kinds, keys = {}, {}
for _, g in ipairs(r.groups) do
	kinds[#kinds + 1] = g.related and "related" or "result"
	if not g.related then for _, c in ipairs(g.controls) do keys[#keys + 1] = c.key or O.LabelOf(c) end end
end
local view = O.Kit.searchView()
local caption = rawget(view, "psCaption")
caption = caption and caption:IsShown() and caption:GetText()
emit({ footer = footer, count = r.count, related = r.related, kinds = kinds, keys = keys, caption = caption or false,
	sub = PolestarOptions.Subtitle:GetText() })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	let related = out["related"].as_u64().unwrap();
	assert!(related > 0, "{out}");
	assert_eq!(out["count"], 3, "{out}");
	assert_eq!(out["footer"], format!("See all 3 results  \u{b7}  {related} related").as_str());
	assert_eq!(out["sub"], format!("3 settings match  \u{b7}  {related} related").as_str());
	let mut keys: Vec<&str> = out["keys"].as_array().unwrap().iter().map(|k| k.as_str().unwrap()).collect();
	keys.sort();
	assert_eq!(keys, ["Step button and ping", "Target and ping", "qol.pingTarget"]);
	let kinds: Vec<&str> = out["kinds"].as_array().unwrap().iter().map(|k| k.as_str().unwrap()).collect();
	let first = kinds.iter().position(|k| *k == "related").unwrap();
	assert!(first > 0 && kinds[first..].iter().all(|k| *k == "related"), "the results first, then the related ones: {kinds:?}");
	assert_eq!(out["caption"], "Related");
}
