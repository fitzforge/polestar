//! Nothing a player could set is lost: every control of every release's settings window
//! (settings-controls.json: 0.3.6's, then each later release's new ones; a release's list counts once this build is
//! that release or later) is reachable in this one, and so is every control registered now, references included. A
//! control is reachable when its page is listed, its tab and its section show (in one of its page's modes when it is
//! a mode's own: a choice of a control on the same page, a layout's card among them), and opening its page puts its
//! widget on screen: its row, its section's header switch, its inline extra, or its row in its cog's popup. The test
//! client has every addon Polestar works with installed, our skins' folder with the Atlas layout, a skin with variants
//! and a layout, a guide with group quests, guides with steps for every dungeon in the route, and Shortest Path
//! Forever, so no control waits on something missing. A few live in the
//! window's own chrome (the Menu scale in its header): those are checked there. A later release's control whose
//! setting this build does not register yet (its row placed ahead of it on purpose), or whose row this build holds
//! back (its `needs` says no: "Dungeons in my route", 0.4.5's, while Core/Init.lua's dungeon route switch is off), is
//! pending, not lost, until this build is that release (pending_lua).

use forge_addontest::run::{addons_dir, lua_value};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

const MANIFEST: &str = include_str!("settings-controls.json");

// Every addon the pages name is installed; a skin with variants and a layout; Shortest Path Forever; a guide with
// group quests. Then reach(c) -> nil | why, and reachId(id) -> nil | why over every control with that id.
const REACH: &str = r#"
_G.ShortestPathForever = { API = { version = 1, Cancel = function() end, Navigate = function() end, NavigateRoute = function() end } }
local T = Polestar.Theme
T.IsEllesmere = function() return true end
-- Our skins' folder (Polestar_Skins, on demand) loaded and installed as the release ships it: its TOC names the Atlas
-- layout and its card, so Guide window > Essentials' Layout offers Atlas (the Atlas tab shows while it is the layout).
assert(C_AddOns.LoadAddOn("Polestar_Skins"))
stub.addons[#stub.addons + 1] = { name = "Polestar_Skins", title = "Polestar Skins" }
stub.addonMeta["Polestar_Skins"] = { ["X-Polestar-Layout"] = "atlas", ["X-Polestar-Layout-Preset"] = "atlas = Atlas" }
C_AddOns.IsAddOnLoaded = function() return true end
if T.RegisterSkin then
	assert(T.RegisterSkin("coverage", { name = "Coverage", addon = "Test_Coverage", preset = { ["ui.fontOutline"] = "thick" },
		variants = { { id = "a", name = "A" }, { id = "b", name = "B" } } }))
	Polestar.Set("ui.skin", "coverage")
end
local E = Polestar.Engine
if E then E.GroupQuests = function() return { { id = 1, title = "Coverage" } } end end
-- Guides with steps for every dungeon a leveling guide can run (Dungeons.ROUTE): their rows wait for dungeons in the
-- route, held back as this build ships them (Core/Init.lua's switch).
if E then
	E.GuideDungeons = function()
		local t = {}
		for _, d in ipairs(Polestar.Dungeons and Polestar.Dungeons.ROUTE or {}) do t[d[1]] = true end
		return t
	end
end
UI.ShowOptions("guide")
local function labelOf(c) if type(c.label) == "function" then return c.label() end return c.label end
local function idOf(c)
	if c.key then return c.key end
	if c.kind == "binding" then return "action:" .. tostring(c.action) end
	return "label:" .. tostring(labelOf(c))
end
local listed = {}
for _, p in ipairs(O.Pages()) do
	local tabs = {}
	for _, t in ipairs(p.tabs) do tabs[t] = true end
	listed[p.key] = { tabs = tabs, n = #p.tabs }
end
local homes = O.AllControls()
local controls = {}
for _, c in ipairs(homes) do controls[#controls + 1] = c end
for _, c in ipairs(O.References()) do controls[#controls + 1] = c end
-- A setting kept in the window's own chrome: -> nil | why.
local CHROME = {
	["ui.menuScale"] = function()
		local h = PolestarOptions.HeaderTools
		local sb = rawget(PolestarOptions, "SizeButton")
		if h and h:IsShown() then
			Polestar.Set("ui.menuScale", 0.9)
			local text = h.Value:GetText()
			Polestar.Set("ui.menuScale", nil)
			if text ~= "90%" then return "the header's Menu scale shows " .. tostring(text) end
			return
		end
		if sb and sb:IsShown() then
			Polestar.Set("ui.menuScale", 0.9)
			sb:Click()
			local pop = rawget(sb, "Sizes")
			local ok = pop and pop:IsShown()
			if ok then pop:Hide() end
			Polestar.Set("ui.menuScale", nil)
			if not ok then return "the header's Size button did not open its scale popover" end
			return
		end
		return "no Menu scale in the header"
	end,
}
-- A setting, section or tab that only shows in a mode: a choice of one of the window's controls, or the other state
-- of one of its switches, that brings it on (its own page's first: the route lines' style; then any page's: the trail
-- dots on Map pins show while Route lines are off). A row of layout cards (Guide window > Essentials > Layout)
-- switches a layout as a switch would: its cards picked through it, and the settings they write put back after.
-- -> restore() | nil
local function modeFor(test, page)
	for pass = 1, 2 do
		for _, h in ipairs(homes) do
			if (pass == 1) == (h.page == page) and (h.key or (h.switch and h.set and h.watch)) and (h.kind == "dropdown" or h.kind == "cards" or h.kind == "toggle") then
				local keys = h.key and { [h.key] = true } or h.watch
				local was = {}
				for k in pairs(keys) do was[k] = Polestar.Get(k) end
				local function put() for k in pairs(keys) do Polestar.Set(k, was[k]) end end
				local values = {}
				if h.kind == "toggle" then
					values = { not was[h.key] }
				else
					local list = h.choices
					if type(list) == "function" then list = list() end
					for _, ch in ipairs(list or {}) do values[#values + 1] = ch.value end
				end
				for _, v in ipairs(values) do
					if h.key then Polestar.Set(h.key, v) else h.set(v) end
					if test() then return put end
				end
				put()
			end
		end
	end
end
-- Whether the page lists the tab now (a tab of a mode's sections alone shows in that mode: Guide window > Atlas).
local function tabListed(key, tab)
	for _, q in ipairs(O.Pages()) do
		if q.key == key then
			for _, t in ipairs(q.tabs) do if t == tab then return true end end
			return #q.tabs == 0 and tab == ""
		end
	end
	return false
end
local function shownIn(s) local ok, v = pcall(s.shown); return ok and v and true or false end
function reach(c)
	local p = c.page
	local l = p and listed[p.key]
	if not l then return "its page is not listed" end
	local restore
	if not (l.tabs[c.tab or ""] or (l.n == 0 and (c.tab or "") == "")) then
		restore = modeFor(function() return tabListed(p.key, c.tab or "") end, p)
		if not restore then return "its tab is listed in no mode of its page" end
	end
	local s = c.psSection
	if s and s.shown and not shownIn(s) then
		local r0 = modeFor(function() return shownIn(s) end, p)
		if not r0 then
			if restore then restore() end
			return "its section shows in no mode of its page"
		end
		local r1 = restore
		restore = function() r0(); if r1 then r1() end end
	end
	local top = c
	while rawget(top, "psOwner") do top = top.psOwner end
	if c.needs and not c.needs() or top.needs and not top.needs() then
		local r2 = modeFor(function() return not (c.needs and not c.needs()) and not (top.needs and not top.needs()) end, p)
		if not r2 then
			if restore then restore() end
			return "it shows in no mode of its page"
		end
		local r1 = restore
		restore = function() r2(); if r1 then r1() end end
	end
	-- A parent's child (c.children) is on screen while its parent is on: turn the parent on.
	local kidOf = rawget(c, "psChildOf")
	if kidOf and O.KidsOpen and not O.KidsOpen(kidOf) then
		local r3 = modeFor(function() return O.KidsOpen(kidOf) end, p)
		if not r3 then
			if restore then restore() end
			return "its parent never opens"
		end
		local r1 = restore
		restore = function() r3(); if r1 then r1() end end
	end
	-- In the grouped layout, a section whose header toggle is off folds its rows until turned on.
	if s and s.toggle and s.toggle ~= c and s.toggle.key and not Polestar.Get(s.toggle.key) then
		local tkey, twas = s.toggle.key, Polestar.Get(s.toggle.key)
		Polestar.Set(tkey, true)
		local r1 = restore
		restore = function() Polestar.Set(tkey, twas); if r1 then r1() end end
	end
	O.Select(p.key, c.tab or "")
	local v = O.view
	local w, why
	local owner = rawget(c, "psOwner")
	local inMore = false
	for _, m in ipairs(owner and owner.more or {}) do if m == c then inMore = true end end
	if inMore then
		-- Its row in its owner's cog popup, shown while the popup is open.
		local cog = v.cogs[owner]
		if cog and cog:IsShown() then
			O.ShowMore(cog, owner)
			w = O.MoreControls()[c.key]
			if not w then why = "no row for it in its cog's popup"
			elseif not w:IsShown() then why = "its row in the cog's popup is hidden" end
			O.HideMore()
		else
			why = "its cog is not on screen"
		end
	else
		if s and s.toggle == c then w = v.extras[c] elseif owner then w = v.extras[c] else w = v.cache[c] end
		if not w then why = "no widget for it on its page"
		elseif not w:IsShown() then why = "its widget is hidden" end
	end
	if restore then restore() end
	return why
end
-- Every control with this id: reachable when one is. -> nil | why, count
function reachId(id)
	if CHROME[id] then return CHROME[id](), 1 end
	local whys, n = {}, 0
	for _, c in ipairs(homes) do
		if idOf(c) == id then
			n = n + 1
			local why = reach(c)
			if not why then return nil, n end
			whys[#whys + 1] = (c.page and c.page.key or "?") .. ": " .. why
		end
	end
	if n == 0 then return "no control has it", 0 end
	return table.concat(whys, "; "), n
end
"#;

// The whole addon on the world stub, logged in, the settings window's addon loaded.
fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: format!("stub.advance(1)\nassert(Polestar.UI.LoadOptions())\nlocal UI, O = Polestar.UI, Polestar.UI.Options\n{REACH}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

// "0.3.10" > "0.3.7".
fn version(s: &str) -> Vec<u64> {
	s.split('.').map(|p| p.trim().parse().unwrap_or(0)).collect()
}

// This build's release, from Polestar's TOC.
fn build_version() -> Vec<u64> {
	let toc = std::fs::read_to_string(addons_dir().join("Polestar/Polestar.toc")).expect("Polestar.toc");
	let line = toc.lines().find(|l| l.starts_with("## Version:")).expect("## Version in Polestar.toc");
	version(line.trim_start_matches("## Version:"))
}

// The manifest's control ids, split: the releases up to this build's (due), and the later ones' (ahead: their rows
// may stand in the window before this build registers their settings). The effect checks' coverage uses it too.
/// Controls and settings a release removed on purpose (settings-controls.json's `_retired`, id -> why):
/// no longer owed a place in the window, an effect check, or a default.
pub(crate) fn retired() -> std::collections::BTreeSet<String> {
	let manifest: Value = serde_json::from_str(MANIFEST).expect("settings-controls.json");
	manifest["_retired"].as_object().map(|o| o.keys().cloned().collect()).unwrap_or_default()
}

pub(crate) fn due_and_ahead() -> (Vec<Value>, Vec<Value>) {
	let manifest: Value = serde_json::from_str(MANIFEST).expect("settings-controls.json");
	let build = build_version();
	let retired = retired();
	let mut due = vec![];
	let mut ahead = vec![];
	for (release, entries) in manifest.as_object().unwrap() {
		if release.starts_with('_') {
			continue;
		}
		let ids: Vec<Value> = entries.as_array().unwrap().iter().map(|e| e["id"].clone()).filter(|id| !retired.contains(id.as_str().unwrap_or_default())).collect();
		if version(release) <= build {
			due.extend(ids);
		} else {
			ahead.extend(ids);
		}
	}
	(due, ahead)
}

// A later release's control (its release in settings-controls.json after this build's) whose setting this build does
// not register: its row stands in the window ahead of that setting on purpose, so it is pending, neither lost nor
// owing an effect check, until this build is that release. Its setting: its key's default; and what its `needs` asks
// for (a row this build holds back). -> Lua defining pending(c) for this build; the effect checks' coverage uses it too.
pub(crate) fn pending_lua() -> String {
	let (_, ahead) = due_and_ahead();
	format!(
		r#"
local later = {{}}
for _, id in ipairs({ahead}) do later[id] = true end
function pending(c)
	local label = c.label
	if type(label) == "function" then label = label() end
	local id = c.key or (c.kind == "binding" and ("action:" .. tostring(c.action))) or ("label:" .. tostring(label))
	if not later[id] then return false end
	if c.key and Polestar.GetDefault(c.key) == nil then return true end
	return c.needs ~= nil and not c.needs()
end
"#,
		ahead = lua_value(&Value::Array(ahead))
	)
}

fn list(v: &Value) -> Vec<String> {
	if v.as_object().is_some_and(|o| o.is_empty()) {
		return vec![];
	}
	v.as_array().unwrap_or_else(|| panic!("not a list: {v}")).iter().map(|x| x.as_str().unwrap_or_default().to_string()).collect()
}

#[test]
fn every_control_of_every_release_s_settings_window_is_reachable_in_this_one() {
	let (due, ahead) = due_and_ahead();
	assert!(due.len() >= 277, "0.3.6's 277 controls at least: {}", due.len());
	let out = run(&format!(
		r#"{pending}
		local due, ahead = {due}, {ahead}
		local lost, waiting = {{}}, {{}}
		for _, id in ipairs(due) do
			local why = reachId(id)
			if why then lost[#lost + 1] = id .. ": " .. why end
		end
		-- Every control with this id pending (its setting not in this build yet).
		local function pendingId(id)
			for _, c in ipairs(homes) do
				if idOf(c) == id and not pending(c) then return false end
			end
			return true
		end
		-- A later release's control: once this build has it and registers its setting, it must be reachable too.
		for _, id in ipairs(ahead) do
			local why, n = reachId(id)
			if n == 0 or (why and pendingId(id)) then waiting[#waiting + 1] = id elseif why then lost[#lost + 1] = id .. " (a later release's): " .. why end
		end
		table.sort(lost)
		table.sort(waiting)
		emit({{ lost = lost, pending = waiting, checked = #due + #ahead }})"#,
		pending = pending_lua(),
		due = lua_value(&Value::Array(due)),
		ahead = lua_value(&Value::Array(ahead))
	));
	let (lost, pending) = (list(&out["lost"]), list(&out["pending"]));
	assert!(
		lost.is_empty(),
		"{} controls of a release's settings window can no longer be reached:\n{}\n(a later release's, pending until this build is that release: {})",
		lost.len(),
		lost.join("\n"),
		pending.join(", ")
	);
	eprintln!("{} controls checked; a later release's, pending until this build is that release: {}", out["checked"], pending.join(", "));
}

#[test]
fn every_control_registered_now_is_reachable_on_its_page() {
	let out = run(&format!(
		r#"{}
		local lost, waiting, n = {{}}, {{}}, 0
		for _, c in ipairs(controls) do
			n = n + 1
			local why = reach(c)
			if why then
				local line = (rawget(c, "ref") and "a reference to " or "") .. (c.key or c.action or tostring(c.label)) .. " ("
					.. (c.page and c.page.key or "?") .. " > " .. tostring(c.tab) .. " > " .. tostring(c.section) .. "): " .. why
				-- A later release's control whose setting is not in this build yet waits for it.
				if pending(c) then waiting[#waiting + 1] = line else lost[#lost + 1] = line end
			end
		end
		table.sort(lost)
		table.sort(waiting)
		emit({{ lost = lost, pending = waiting, n = n }})"#,
		pending_lua()
	));
	assert!(out["n"].as_f64().unwrap() >= 600.0, "every control: {}", out["n"]);
	let (lost, pending) = (list(&out["lost"]), list(&out["pending"]));
	assert!(lost.is_empty(), "{} controls cannot be reached:\n{}\n(a later release's, pending until this build is that release:\n{})", lost.len(), lost.join("\n"), pending.join("\n"));
	eprintln!("a later release's controls, pending until this build is that release:\n{}", pending.join("\n"));
}

// A setting's label never shares its English text with a talent tree's name: Polestar translates those names as the
// game names the trees (the Rogue's Subtlety, the Priest's Shadow), so a row labelled with one read as that spec on a
// translated client (the sparkle trail's Subtlety slider read Sutileza, Subterfúgio, Скрытность; the text shadow and
// the window shadow's strength read the Shadow spec). Such a row takes a key of its own. The trees: every class's
// (Talents/Builds.lua's specs lists; the game keeps only the player's class at runtime).
#[test]
fn no_setting_s_label_is_a_talent_tree_s_name() {
	let builds = std::fs::read_to_string(addons_dir().join("Polestar/Talents/Builds.lua")).expect("Talents/Builds.lua");
	let mut trees: Vec<String> = vec![];
	for line in builds.lines().filter(|l| l.trim_start().starts_with("specs = {")) {
		for name in line.split('"').skip(1).step_by(2) {
			if !trees.iter().any(|t| t == name) {
				trees.push(name.to_string());
			}
		}
	}
	assert!(trees.len() >= 20, "the talent trees: {trees:?}");
	let set = trees.iter().map(|t| format!("[{}] = true", lua_value(&Value::String(t.clone())))).collect::<Vec<_>>().join(", ");
	let out = run(&format!(
		r#"
		local trees = {{ {set} }}
		local n, clash = 0, {{}}
		local function check(c)
			local label = c.label
			if type(label) == "function" then label = label() end
			n = n + 1
			if type(label) == "string" and trees[label] then clash[#clash + 1] = tostring(c.key) .. ": " .. label end
			for _, x in ipairs(c.extras or {{}}) do check(x) end
			for _, x in ipairs(c.more or {{}}) do check(x) end
		end
		for _, c in ipairs(O.AllControls()) do check(c) end
		table.sort(clash)
		emit({{ controls = n, clash = table.concat(clash, ", ") }})"#
	));
	assert!(out["controls"].as_i64().unwrap() > 300, "every control: {out}");
	assert_eq!(out["clash"], "", "a setting labelled with a talent tree's name: {out}");
}

// ---- Retired settings: where they went, and the release notes ----

/// The first release whose retired settings owe a search entry and a line in its release notes: the rule came with
/// 0.4.5, after 0.4.4 took "Ping what they target" out with neither (#5080). The four retired before it keep their
/// reason alone.
const NOTED_FROM: &str = "0.4.5";

/// The text of a release's notes: its CHANGELOG.md section when it has one, else the changelog fragments waiting in
/// changes/ (the next release's), lower case with every run of white space one space.
fn release_notes(changelog: &str, fragments: &str, release: &str) -> String {
	let heading = format!("## {release} ");
	let text = match changelog.find(&heading) {
		Some(at) => {
			let body = &changelog[at + heading.len()..];
			&body[..body.find("\n## ").unwrap_or(body.len())]
		}
		None => fragments,
	};
	text.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase()
}

/// The fragments in changes/ (not in a held-back release's hidden folder), one text.
fn fragments() -> String {
	let dir = forge_addontest::run::root().join("changes");
	let mut names: Vec<_> = std::fs::read_dir(&dir).unwrap().map(|e| e.unwrap().path()).filter(|p| p.extension().is_some_and(|e| e == "md") && !p.ends_with("README.md")).collect();
	names.sort();
	names.iter().map(|p| std::fs::read_to_string(p).unwrap()).collect::<Vec<_>>().join("\n")
}

/// What a retired setting of `manifest` from NOTED_FROM on lacks, against this build's settings window and the
/// release notes given: its retired entry is `{ release, why, to }`, `to` the id of the control that took its place;
/// a settings search for its label (from the release's list that had it) finds that control first, and the notes
/// of the release that retired it name it by that label. -> "id: what", sorted
fn retired_problems(manifest: &Value, changelog: &str, fragments: &str) -> Vec<String> {
	let label_of =
		|id: &str| manifest.as_object().unwrap().iter().filter(|(k, _)| !k.starts_with('_')).flat_map(|(_, list)| list.as_array().unwrap()).find(|e| e["id"] == id).and_then(|e| e["label"].as_str());
	let mut problems = vec![];
	let mut asked = vec![];
	for (id, entry) in manifest["_retired"].as_object().unwrap() {
		let (Some(release), Some(why)) = (entry["release"].as_str(), entry["why"].as_str()) else {
			problems.push(format!("{id}: its retired entry needs the release that took it out and why: {entry}"));
			continue;
		};
		if why.is_empty() || version(release) < version(NOTED_FROM) {
			continue;
		}
		let Some(label) = label_of(id) else {
			problems.push(format!("{id}: no release's list has it, so there is no label a player would search for"));
			continue;
		};
		let Some(to) = entry["to"].as_str() else {
			problems.push(format!("{id}: \"to\" names no control: a player searching \"{label}\" must find where it went"));
			continue;
		};
		if !release_notes(changelog, fragments, release).contains(&label.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase()) {
			problems.push(format!("{id}: the release notes of {release} do not name \"{label}\": say it is gone, and where it went"));
		}
		asked.push(serde_json::json!({ "id": id, "label": label, "to": to }));
	}
	if !asked.is_empty() {
		let out = run(&format!(
			r#"
			local found = {{}}
			for _, a in ipairs({asked}) do
				local has = false
				for _, c in ipairs(homes) do if idOf(c) == a.to then has = true end end
				local first
				for _, g in ipairs((O.Search(a.label))) do
					for _, c in ipairs(g.controls) do
						if not first and (c.key or c.kind == "binding") then first = idOf(c) end
					end
				end
				found[#found + 1] = {{ id = a.id, has = has, first = first or false }}
			end
			emit(found)"#,
			asked = lua_value(&Value::Array(asked.clone()))
		));
		for (a, f) in asked.iter().zip(out.as_array().unwrap()) {
			let (id, label, to) = (a["id"].as_str().unwrap(), a["label"].as_str().unwrap(), a["to"].as_str().unwrap());
			if f["has"] != true {
				problems.push(format!("{id}: \"to\" names {to}, which is no control of this settings window"));
			} else if f["first"] != to {
				problems.push(format!("{id}: searching the settings for \"{label}\" finds {} first, not {to}: add \"{label}\" to {to}'s search terms", f["first"].as_str().unwrap_or("nothing")));
			}
		}
	}
	problems.sort();
	problems
}

#[test]
fn a_retired_setting_keeps_a_search_entry_to_where_it_went_and_a_line_in_its_release_notes() {
	let manifest: Value = serde_json::from_str(MANIFEST).unwrap();
	let changelog = std::fs::read_to_string(forge_addontest::run::root().join("CHANGELOG.md")).unwrap();
	let problems = retired_problems(&manifest, &changelog, &fragments());
	assert!(problems.is_empty(), "retired settings a player can no longer find:\n{}", problems.join("\n"));
}

/// A manifest of one release's control, `old.glow` labelled `label`, retired in 0.4.5 for `to`.
fn retiring(label: &str, to: Option<&str>) -> Value {
	serde_json::json!({
		"_retired": { "old.glow": { "release": "0.4.5", "why": "0.4.5 folded it into another setting", "to": to } },
		"0.3.6": [{ "id": "old.glow", "kind": "toggle", "label": label, "at": ["Integrations > Flight arcade"] }],
	})
}

#[test]
fn a_setting_retired_without_a_search_entry_or_a_release_note_fails_the_check() {
	let notes = "---\nsection: players\n---\n- Flights: the game picker replaces \"Game on flights\".\n";
	// Retired with nowhere to go, and with no line in the notes.
	let none = retired_problems(&retiring("Glow the frobnicator", None), "", "");
	assert_eq!(none, ["old.glow: \"to\" names no control: a player searching \"Glow the frobnicator\" must find where it went"]);
	let unnoted = retired_problems(&retiring("Glow the frobnicator", Some("arcade.game")), "", "");
	assert_eq!(unnoted.len(), 2, "{unnoted:#?}");
	assert!(unnoted[0].starts_with("old.glow: searching the settings for \"Glow the frobnicator\" finds"), "{}", unnoted[0]);
	assert!(unnoted[1].contains("the release notes of 0.4.5 do not name \"Glow the frobnicator\""), "{}", unnoted[1]);
	// Its old label finds another control first.
	let elsewhere = retired_problems(&retiring("Game on flights", Some("ui.outlevelNotice")), "", notes);
	assert_eq!(elsewhere, ["old.glow: searching the settings for \"Game on flights\" finds arcade.game first, not ui.outlevelNotice: add \"Game on flights\" to ui.outlevelNotice's search terms"]);
	// Pointing at a control that is not there.
	let gone = retired_problems(&retiring("Game on flights", Some("arcade.nothing")), "", notes);
	assert_eq!(gone, ["old.glow: \"to\" names arcade.nothing, which is no control of this settings window"]);
	// Found first where it went, and named in the next release's fragments (wrapped as they are): it passes; once
	// released, its CHANGELOG.md section is what counts.
	let wrapped = "- Flights: the game picker replaces \"Game on\n  flights\".";
	assert_eq!(retired_problems(&retiring("Game on flights", Some("arcade.game")), "", wrapped), Vec::<String>::new());
	let released = "## 0.4.5 (2026-12-20)\n\n- Nothing about it.\n\n## 0.4.4.2 (2026-12-01)\n\n- \"Game on flights\" is new.\n";
	let missed = retired_problems(&retiring("Game on flights", Some("arcade.game")), released, wrapped);
	assert_eq!(missed, ["old.glow: the release notes of 0.4.5 do not name \"Game on flights\": say it is gone, and where it went"]);
	// Retired before the rule: its reason is enough.
	let mut old = retiring("Glow the frobnicator", None);
	old["_retired"]["old.glow"]["release"] = "0.4.4".into();
	assert_eq!(retired_problems(&old, "", ""), Vec::<String>::new());
}

// ---- The manifest holds every release's window ----

/// This build's release from Polestar's TOC, a candidate's suffix dropped ("0.4.5-rc.1" -> "0.4.5").
fn build_release() -> String {
	let toc = std::fs::read_to_string(addons_dir().join("Polestar/Polestar.toc")).expect("Polestar.toc");
	let line = toc.lines().find(|l| l.starts_with("## Version:")).expect("## Version in Polestar.toc");
	let v = line.trim_start_matches("## Version:").trim();
	v.split('-').next().unwrap_or(v).to_string()
}

/// One control as the manifest lists it.
fn entry_json(e: &Value) -> String {
	let at: Vec<String> = e["at"].as_array().unwrap().iter().map(|a| format!("    {a}")).collect();
	format!("  {{\n   \"id\": {},\n   \"kind\": {},\n   \"label\": {},\n   \"at\": [\n{}\n   ]\n  }}", e["id"], e["kind"], e["label"], at.join(",\n"))
}

/// The manifest records the window of every release: `_recorded` is this build's release once its controls the
/// manifest did not have are listed under it. With SETTINGS_CONTROLS_RECORD=1 (docs/RELEASING.md, step 2, after
/// `forge release version`) the test writes them and `_recorded`; otherwise it fails while a release is unrecorded,
/// since a setting that release added and a later one drops would go unseen.
#[test]
fn the_manifest_records_this_release_s_settings_window() {
	let release = build_release();
	let manifest: Value = serde_json::from_str(MANIFEST).unwrap();
	if std::env::var_os("SETTINGS_CONTROLS_RECORD").is_none() {
		assert_eq!(
			manifest["_recorded"].as_str(),
			Some(release.as_str()),
			"settings-controls.json does not hold {release}'s settings window yet: run (cd rust && SETTINGS_CONTROLS_RECORD=1 cargo test -p forge-addontest --test addontest the_manifest_records) and commit it"
		);
		return;
	}
	let known: std::collections::BTreeSet<String> =
		manifest.as_object().unwrap().iter().filter(|(k, _)| !k.starts_with('_')).flat_map(|(_, l)| l.as_array().unwrap()).filter_map(|e| e["id"].as_str().map(String::from)).collect();
	let out = run(r#"
		local seen, list = {}, {}
		for _, c in ipairs(homes) do
			local id = idOf(c)
			local at = table.concat({ c.page and c.page.name or "?", tostring(c.tab or ""), tostring(c.section or "") }, " > ")
			local e = seen[id]
			if not e then
				e = { id = id, kind = c.kind or "toggle", label = tostring(labelOf(c)), at = {} }
				seen[id] = e
				list[#list + 1] = e
			end
			local dup = false
			for _, a in ipairs(e.at) do if a == at then dup = true end end
			if not dup then e.at[#e.at + 1] = at end
		end
		table.sort(list, function(a, b) return a.id < b.id end)
		emit(list)"#);
	let new: Vec<&Value> = out.as_array().unwrap().iter().filter(|e| !known.contains(e["id"].as_str().unwrap())).collect();
	let path = forge_addontest::run::root().join("rust/crates/forge-addontest/tests/addontest/settings-controls.json");
	let mut text = std::fs::read_to_string(&path).unwrap();
	let recorded = format!(" \"_recorded\": \"{release}\",\n");
	match text.find(" \"_recorded\": ") {
		Some(at) => text.replace_range(at..at + text[at..].find('\n').unwrap() + 1, &recorded),
		None => {
			let at = text.find(" \"_retired\"").expect("_retired in settings-controls.json");
			text.insert_str(at, &recorded);
		}
	}
	if !new.is_empty() {
		assert!(manifest.get(&release).is_none(), "settings-controls.json already lists {release}: add to it by hand");
		let end = text.trim_end().rfind('}').unwrap();
		let body = text[..end].trim_end().to_string();
		text = format!("{body},\n \"{release}\": [\n{}\n ]\n}}\n", new.iter().map(|e| entry_json(e)).collect::<Vec<_>>().join(",\n"));
	}
	std::fs::write(&path, text).unwrap();
	eprintln!("settings-controls.json: {} controls new in {release}", new.len());
}
