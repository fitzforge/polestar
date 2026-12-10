//! A taint probe. In the client, a value addon code writes into the game's own tables or globals carries the
//! addon's taint, and the game's secure code that reads it later is blocked ("<addon> has been blocked from an
//! action only available to the Blizzard UI"); a game setting or key binding an addon changes stays changed for the
//! player. The probe loads Polestar's folders as the game does (everything snapshotted first), plays a login, 30 s
//! in the world, a fight and the modules loading (Free mode, the ground trail, the group finder, the settings
//! window and the skins), and then checks:
//!
//! - every new global is Polestar's own (named for it), so nothing of ours lands in a name the game or another
//!   addon reads;
//! - no global function that was there before (the game's) has been replaced: a hook goes through hooksecurefunc;
//! - addon code made no Lua write into a game frame or a C_ namespace, and set no script on a frame it did not make
//!   (a hook goes through HookScript);
//! - with the default settings, nothing set a game setting (SetCVar) or a key binding (SetBinding and the like):
//!   those wait for the player to turn their setting on.
//!
//! And over the source, for the paths the probe does not walk: no SetScript on a game frame by its global name, no
//! field write into one, and the game's popup dialogs (StaticPopupDialogs) used only where they are today (#2278).

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;
use std::fs;
use std::path::Path;

/// Set before any addon file loads: the snapshot and the watchers. TaintProbe.site(level) is the addon file and line
/// at `level` (from its caller), or nil when that code is not an addon's.
const WATCH: &str = r#"
TaintProbe = { globals = {}, foreign = {}, calls = {}, scripts = {}, writes = {}, hooked = {} }
local P = TaintProbe
function P.site(level)
	local info = debug.getinfo(level + 1, "Sl")
	if not (info and stub.addonSources[info.source]) then return nil end
	return (info.source:gsub("^@", ""):gsub("\\", "/"):gsub("^.-/addon/", "")) .. ":" .. tostring(info.currentline)
end
-- The game's settings and key bindings: a call from addon code is listed.
local function watchCall(tbl, name, label)
	local orig = tbl and tbl[name]
	if type(orig) ~= "function" then return end
	tbl[name] = function(...)
		local at = P.site(2)
		if at then P.calls[#P.calls + 1] = label .. " " .. at end
		return orig(...)
	end
end
for _, name in ipairs({ "SetCVar", "SetBinding", "SetBindingClick", "SetBindingSpell", "SetBindingItem", "SetBindingMacro", "SaveBindings" }) do
	watchCall(_G, name, name)
end
watchCall(C_CVar, "SetCVar", "C_CVar.SetCVar")
-- A script set on a frame the game made.
local setScript = stub.Methods.SetScript
function stub.Methods.SetScript(self, ...)
	if P.foreign[self] then
		local at = P.site(2)
		if at then P.scripts[#P.scripts + 1] = tostring(self.name or self.kind) .. " " .. at end
	end
	return setScript(self, ...)
end
-- hooksecurefunc on a global: the stub's stands in for the client's by replacing it, which the client does not.
local hook = hooksecurefunc
function hooksecurefunc(a, ...)
	if type(a) == "string" then P.hooked[a] = true end
	return hook(a, ...)
end
-- A Lua write by addon code into a game table: a new key there (a method or field the game never had).
local function watchWrites(t, label)
	local mt = getmetatable(t)
	if mt and mt.guarded then return end
	setmetatable(t, {
		__index = mt and mt.__index,
		__newindex = function(self, key, value)
			local at = P.site(2)
			if at then P.writes[#P.writes + 1] = label .. "." .. tostring(key) .. " " .. at end
			rawset(self, key, value)
		end,
	})
end
for _, f in ipairs(stub.frames) do
	P.foreign[f] = true
	watchWrites(f, tostring(f.name or f.kind))
end
for k, v in pairs(_G) do
	if type(k) == "string" and k:match("^C_") and type(v) == "table" and not getmetatable(v) then watchWrites(v, k) end
end
for k, v in pairs(_G) do P.globals[k] = v end
"#;

/// The scenario, then the findings.
const SCENARIO: &str = r#"
local P = TaintProbe
stub.advance(30)
stub.inCombat = true
stub.fire("PLAYER_REGEN_DISABLED")
stub.advance(5)
stub.inCombat = false
stub.fire("PLAYER_REGEN_ENABLED")
stub.advance(1)
for _, name in ipairs({ "Polestar_FreeMode", "Polestar_GroundTrail", "Polestar_GroupFinder", "Polestar_Options", "Polestar_Skins" }) do
	Polestar.Data.Pack(name)
end
Polestar.UI.ShowOptions()
stub.advance(2)
local new, replaced = {}, {}
for k, v in pairs(_G) do
	if type(k) == "string" and k ~= "TaintProbe" then
		local was = P.globals[k]
		if was == nil then
			if not (k:match("^Polestar") or k:match("^POLESTAR") or k:match("^BINDING_NAME_POLESTAR") or k:match("^BINDING_HEADER_POLESTAR") or k:match("^SLASH_POLESTAR") or k:match("^BINDING_NAME_CLICK Polestar")) then
				new[#new + 1] = k .. " (" .. type(v) .. ")"
			end
		elseif type(was) == "function" and not rawequal(was, v) and not P.hooked[k] then
			replaced[#replaced + 1] = k
		end
	end
end
table.sort(new)
table.sort(replaced)
emit({ new = new, replaced = replaced, calls = P.calls, scripts = P.scripts, writes = P.writes, loaded = {
	freeMode = C_AddOns.IsAddOnLoaded("Polestar_FreeMode"), options = C_AddOns.IsAddOnLoaded("Polestar_Options"),
	groundTrail = C_AddOns.IsAddOnLoaded("Polestar_GroundTrail"), groupFinder = C_AddOns.IsAddOnLoaded("Polestar_GroupFinder") } })
"#;

fn probe() -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WATCH.into(),
		addons: ["Polestar_Language", "Polestar", "Polestar_Nav", "Polestar_Diagnostics", "Polestar_Recorder"].into_iter().map(Addon::name).collect(),
		login: true,
		script: SCENARIO.into(),
		..Default::default()
	})
	.remove(0)
}

fn list(v: &Value) -> Vec<String> {
	v.as_array().map(|a| a.iter().filter_map(|s| s.as_str().map(String::from)).collect()).unwrap_or_default()
}

#[test]
fn a_login_30_seconds_a_fight_and_the_modules_leave_the_game_s_globals_frames_and_settings_as_they_were() {
	let out = probe();
	for (module, loaded) in out["loaded"].as_object().unwrap() {
		assert_eq!(loaded, true, "the probe loads {module}: {out}");
	}
	assert_eq!(list(&out["new"]), Vec::<String>::new(), "globals that are not Polestar's own");
	assert_eq!(list(&out["replaced"]), Vec::<String>::new(), "the game's global functions replaced");
	assert_eq!(list(&out["writes"]), Vec::<String>::new(), "addon code wrote into a game frame or C_ namespace");
	assert_eq!(list(&out["scripts"]), Vec::<String>::new(), "addon code set a script on a game frame");
	assert_eq!(list(&out["calls"]), Vec::<String>::new(), "a game setting or key binding changed with the default settings");
}

/// The probe sees what it is shown: planted, each kind of write is listed with its file and line.
#[test]
fn the_probe_finds_a_planted_global_a_replaced_function_a_frame_write_a_script_and_a_setting() {
	let dir = forge_addontest::tmp::TempDir::new("taint");
	let own = dir.path().join("TaintPlant");
	fs::create_dir_all(&own).unwrap();
	fs::write(own.join("TaintPlant.toc"), "## Interface: 16001\nPlant.lua\n").unwrap();
	fs::write(
		own.join("Plant.lua"),
		"leakedGlobal = 1\nGetTime = function() return 0 end\nUIParent.polestarMark = true\nUIParent:SetScript(\"OnUpdate\", function() end)\nSetCVar(\"nameplateShowEnemies\", \"1\")\n",
	)
	.unwrap();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("function SetCVar() end\n{WATCH}"),
		addons: vec![Addon::dir("TaintPlant", &own)],
		login: true,
		script: "local P = TaintProbe\nlocal new = {}\nfor k in pairs(_G) do if P.globals[k] == nil and k ~= \"TaintProbe\" then new[#new + 1] = k end end\nemit({ new = new, getTime = rawequal(P.globals.GetTime, GetTime), writes = P.writes, scripts = P.scripts, calls = P.calls })".into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(list(&out["new"]), vec!["leakedGlobal"]);
	assert_eq!(out["getTime"], false, "GetTime replaced");
	let at = |v: &Value| list(v).into_iter().map(|s| s.replace(&own.display().to_string().replace('\\', "/"), "")).collect::<Vec<_>>();
	assert_eq!(at(&out["writes"]), vec!["UIParent.polestarMark /Plant.lua:3"]);
	assert_eq!(at(&out["scripts"]), vec!["UIParent /Plant.lua:4"]);
	assert_eq!(at(&out["calls"]), vec!["SetCVar /Plant.lua:5"]);
}

/// The Lua files of every shipped addon folder but the translations (no code there).
fn addon_lua() -> Vec<(String, String)> {
	fn walk(dir: &Path, out: &mut Vec<(String, String)>) {
		for e in fs::read_dir(dir).unwrap().flatten() {
			let p = e.path();
			if p.is_dir() {
				walk(&p, out);
			} else if p.extension().is_some_and(|x| x == "lua") {
				let text = String::from_utf8_lossy(&fs::read(&p).unwrap()).into_owned();
				out.push((p.strip_prefix(addons_dir()).unwrap().display().to_string().replace('\\', "/"), text));
			}
		}
	}
	let mut out = Vec::new();
	for e in fs::read_dir(addons_dir()).unwrap().flatten() {
		let name = e.file_name().to_string_lossy().to_string();
		let translation = name.len() == 13 && name.starts_with("Polestar_") && name[9..11].chars().all(|c| c.is_ascii_lowercase());
		if e.path().is_dir() && !translation {
			walk(&e.path(), &mut out);
		}
	}
	out.sort();
	out
}

/// A game frame named by its global (`UIParent`, `GameTooltip`, `WorldMapFrame`...): a capitalised name that is not
/// Polestar's and not a local or parameter of the file.
fn game_frame_writes(file: &str, text: &str) -> Vec<String> {
	let locals: std::collections::HashSet<&str> = regex::Regex::new(r"\blocal\s+(?:function\s+)?([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)")
		.unwrap()
		.captures_iter(text)
		.flat_map(|c| c.get(1).unwrap().as_str().split(',').map(str::trim).collect::<Vec<_>>())
		.collect();
	let script = regex::Regex::new(r"(?m)^(?:[^-\n]*?[^.:\w\n-])?(?:_G\.)?([A-Z]\w*)\s*:\s*SetScript\s*\(").unwrap();
	let field = regex::Regex::new(r"(?m)^[ \t]*(?:_G\.)?([A-Z]\w*(?:Frame|Tooltip|Parent|Minimap|Bar|Button)\w*)\.([A-Za-z_]\w*)\s*=[^=]").unwrap();
	let mut out = Vec::new();
	for (re, kind) in [(&script, "SetScript"), (&field, "field write")] {
		for c in re.captures_iter(text) {
			let name = &c[1];
			if name.starts_with("Polestar") || locals.contains(name) {
				continue;
			}
			let line = text[..c.get(0).unwrap().start()].matches('\n').count() + 1;
			out.push(format!("{file}:{line} {kind} on {name}"));
		}
	}
	out
}

#[test]
fn no_code_sets_a_script_on_or_writes_into_a_game_frame_by_its_global_name() {
	let found: Vec<String> = addon_lua().iter().flat_map(|(f, t)| game_frame_writes(f, t)).collect();
	assert!(found.is_empty(), "use HookScript, or a frame of our own:\n{}", found.join("\n"));
	let planted = game_frame_writes("Plant.lua", "local f = CreateFrame(\"Frame\")\nf:SetScript(\"OnShow\", nil)\nGameTooltip:SetScript(\"OnHide\", nil)\nWorldMapFrame.polestarPin = 1\n");
	assert_eq!(planted, vec!["Plant.lua:3 SetScript on GameTooltip", "Plant.lua:4 field write on WorldMapFrame"]);
}

/// The game's popup dialogs: a StaticPopupDialogs entry and StaticPopup_Show put our taint on the game's dialogs,
/// which its secure code reads unguarded (#2278, latent: no report shows it yet). These are the files that use them
/// today; until #2278 moves them to windows of our own, a new one fails here.
#[test]
fn the_game_s_popup_dialogs_are_used_only_where_they_are_today_2278() {
	let re = regex::Regex::new(r"(?m)^[^-\n]*\b(StaticPopupDialogs\s*\[|StaticPopup_Show\s*\()").unwrap();
	let files: Vec<String> = addon_lua().into_iter().filter(|(_, t)| re.is_match(t)).map(|(f, _)| f).collect();
	assert_eq!(
		files,
		vec!["Polestar/Quests/Party.lua", "Polestar/Quests/SellWarning.lua", "Polestar/UI/GuideFrameBanner.lua", "Polestar/UI/Packs.lua", "Polestar/UI/Picker.lua"],
		"files that use the game's popup dialogs"
	);
}
