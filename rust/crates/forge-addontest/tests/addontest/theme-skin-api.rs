//! The Skin API (Theme/SkinApi.lua, Theme/Theme.lua; docs/skins): another addon adds a colour scheme and a skin
//! with no change to Polestar. The repository's example (addon/Polestar_Skin_Example, "Moonlit") registers,
//! shows in the pickers with its addon's name and repaints Polestar in its tokens, font and painters, and its
//! hooks run on every surface a skin can reach (the guide window, the arrow, the pins, the cards, the toasts,
//! the buttons) and their pieces go with it; specs that would break the UI or the text's legibility are refused
//! with the reason (or, for grounds too light, corrected and said so); a skin whose painter or hook raises is
//! noted once and Polestar's own look stands in for the session, the saved choice kept; a saved skin whose addon
//! is gone (or loads late) waits for it, and one whose addon loads on demand is loaded; a spec written for an
//! older Skin API keeps working. The example is never in a release, and the install check leaves skin addons alone.

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

// Core and Theme are all the Skin API needs (Theme/Theme.xml loads Theme.lua, the Skin API and its checks, the
// game looks and Hearth, the widgets), and the picker's cards and the presets load with the settings window
// (Polestar_Options/Theme/SkinPicker.lua).
const FILES: &[&str] = &["Core/Core.xml", "Theme/Theme.xml"];

fn picker() -> Addon {
	Addon::files("Polestar_Options", &["Theme/SkinPicker.lua"])
}

fn run_full(script: &str, example: bool, saved: &str) -> Value {
	let mut addons = vec![Addon::files("Polestar", FILES), picker()];
	if example {
		addons.push(Addon::name("Polestar_Skin_Example"));
	}
	emitted(&RunAddon {
		addons,
		saved: if saved.is_empty() { vec![] } else { vec![("Polestar".into(), saved.into())] },
		login: true,
		// The test's own frames stand for Polestar's windows; the drop shadow (a child frame Polestar would make
		// under them) is off so the fake client's rule against frames under a game frame does not trip.
		script: format!(
			"local T = Polestar.Theme\nPolestar.Set(\"ui.shadow\", false)\nlocal function hexOf(c) return string.format(\"%02x%02x%02x\", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5)) end\n{script}"
		),
		..Default::default()
	})
	.remove(0)
}

fn run(script: &str) -> Value {
	run_full(script, true, "")
}

#[test]
fn the_example_addon_registers_moonlit_and_applying_it_repaints_polestar_in_its_tokens_font_and_painters() {
	let out = run(r##"
		local out = { skins = {}, schemes = {} }
		for i, c in ipairs(T.SkinChoices()) do out.skins[i] = { c.value, c.text, c.addon or false } end
		for i, c in ipairs(T.SchemeChoices()) do out.schemes[i] = { c.value, c.text, c.addon or false } end
		local info = T.SkinInfo("moonlit")
		out.info = { info.name, info.addon, info.base, info.scheme, info.builtin, info.api, T.SchemeInfo("moonlit").api }
		out.variants = T.SkinVariants("moonlit")
		local win = CreateFrame("Frame")
		win:SetSize(300, 200)
		T.Skin(win, "window")
		local fs = win:CreateFontString(nil, "OVERLAY")
		T.Font(fs, "body")
		Polestar.Set("ui.skin", "moonlit")
		local pal = T.Palette()
		out.id, out.key = T.SkinId(), T.SkinKey()
		out.bg, out.text, out.accent, out.sky = hexOf(pal.bg), hexOf(pal.text), hexOf(pal.accent), hexOf(pal.sky)
		out.legible = T.Legibility(pal) >= 1
		out.body = (T.FontSpec("body"))
		out.hero = select(2, T.FontSpec("hero"))
		out.fs = (fs:GetFont())
		out.ground = hexOf({ win.psSkin.bg:GetVertexColor() })
		-- The painter's own pieces: in its store, one per skin (kit.store).
		local moon = win.psSkin.kit and win.psSkin.kit.api and win.psSkin.kit.api.moonlit and win.psSkin.kit.api.moonlit.moon
		out.moon = moon and moon:IsShown() or false
		out.arrow, out.icons = T.SkinArrowStyle(), T.SkinMapIcons()
		-- Its tokens over the scheme, in its default variant and then the other.
		out.full = { T.SkinVariant("moonlit"), hexOf({ T.SkinToken("glow") }), hexOf({ T.SkinToken("pinRing") }), hexOf({ T.SkinToken("pinFill") }) }
		Polestar.Set("ui.skinVariants.moonlit", "new")
		out.new = { T.SkinVariant("moonlit"), hexOf({ T.SkinToken("glow") }), hexOf({ T.SkinToken("pinRing") }), hexOf({ T.SkinToken("pinFill") }) }
		Polestar.Set("ui.skinVariants.moonlit", nil)
		-- The player's own accent still wins over the scheme's moonlight.
		Polestar.Set("ui.accent", { 0.2, 0.6, 1 })
		out.ownAccent = hexOf(T.Palette().accent)
		Polestar.Set("ui.accent", nil)
		-- The Moonlit scheme alone, under Polestar's own skin.
		Polestar.Set("ui.skin", "polestar")
		out.moonAfter = moon:IsShown()
		out.house = hexOf(T.Palette().bg)
		Polestar.Set("ui.scheme", "moonlit")
		out.schemeOnly = { hexOf(T.Palette().bg), hexOf(T.Palette().accent), T.SchemeKey() }
		-- The built-ins went through the same registration with nothing to say
		-- (legible as they are, never corrected).
		local notes = {}
		for _, l in ipairs(Polestar.DebugLog(400)) do
			if tostring(l):find("(nil): ", 1, true) then notes[#notes + 1] = tostring(l) end
		end
		out.builtinNotes = table.concat(notes, " | ")
		emit(out)"##);
	let skins: Vec<Value> = out["skins"].as_array().unwrap().clone();
	let values: Vec<&str> = skins.iter().map(|s| s[0].as_str().unwrap()).collect();
	assert_eq!(values, ["polestar", "halo", "hearth", "forever", "blizzard", "classic", "moonlit"], "the built-ins first, unchanged");
	assert_eq!(skins[6], json!(["moonlit", "Moonlit", "Polestar_Skin_Example"]));
	assert_eq!(skins[0][2], false, "a built-in has no addon");
	let schemes: Vec<&str> = out["schemes"].as_array().unwrap().iter().map(|s| s[0].as_str().unwrap()).collect();
	assert_eq!(schemes, ["dusk", "night", "graphite", "moonlit"]);
	assert_eq!(out["schemes"][3], json!(["moonlit", "Moonlit", "Polestar_Skin_Example"]));
	assert_eq!(out["info"], json!(["Moonlit", "Polestar_Skin_Example", "polestar", "moonlit", false, 2, 2]), "written for Skin API 2");
	assert_eq!(out["variants"], json!([{ "id": "full", "name": "Full moon", "desc": "Silver moonlight." }, { "id": "new", "name": "New moon", "desc": "A darker night, the moonlight blue." }]));
	assert_eq!(out["full"], json!(["full", "c8d4ff", "dfe4f7", "8fa3ff"]), "the skin's own tokens");
	assert_eq!(out["new"], json!(["new", "6f8dff", "9fb4ff", "8fa3ff"]), "the variant's tokens over the skin's, the rest kept");
	assert_eq!((out["id"].as_str(), out["key"].as_str()), (Some("moonlit"), Some("polestar")), "SkinKey: the built-in look it extends");
	assert_eq!(out["bg"], "12142a", "the scheme's own grounds, as given (legible as they are)");
	assert_eq!(out["sky"], "2b3060");
	assert_eq!(out["text"], "f2f3fa");
	assert_eq!(out["accent"], "afc0ff", "the scheme's accent stands in for Polestar gold");
	assert_eq!(out["legible"], true);
	assert!(out["body"].as_str().unwrap().ends_with("FiraSans-Medium.ttf"), "{}", out["body"]);
	assert!(out["fs"].as_str().unwrap().ends_with("FiraSans-Medium.ttf"), "live strings repainted: {}", out["fs"]);
	assert_eq!(out["hero"], 24.0);
	assert_eq!(out["ground"], "12142a", "the window repainted in its ground");
	assert_eq!(out["moon"], true, "its window painter ran");
	assert_eq!((out["arrow"].as_str(), out["icons"].as_str()), (Some("halo"), Some("halo")));
	assert_eq!(out["ownAccent"], "3399ff");
	assert_eq!(out["moonAfter"], false, "its pieces hidden when another skin paints the window");
	assert_eq!(out["house"], "181d2d", "Dusk again");
	assert_eq!(out["schemeOnly"], json!(["12142a", "afc0ff", "moonlit"]));
	assert_eq!(out["builtinNotes"], "", "a built-in palette fails the legibility rule");
}

#[test]
fn invalid_specs_are_refused_with_the_reason_and_grounds_too_light_are_darkened_and_said_so() {
	let out = run(r##"
		local good = { bg = "#101010", panel = "#141414", panelAlt = "#1a1a1a", sidebar = "#0c0c0c", footer = "#0e0e0e", sky = "#202020",
			text = "#ffffff", textDim = "#cccccc", textMuted = "#a0a0a0" }
		local function scheme(over, extra)
			local t = {}
			for k, v in pairs(good) do t[k] = v end
			for k, v in pairs(over or {}) do t[k] = v ~= false and v or nil end
			local s = { name = "X", addon = "Test", tokens = t }
			for k, v in pairs(extra or {}) do s[k] = v end
			return s
		end
		local function try(fn, id, spec)
			local ok, msg = fn(id, spec)
			return { ok = ok, msg = msg or false }
		end
		local S, K = T.RegisterScheme, T.RegisterSkin
		local out = {}
		out.plain = try(S, "plain", scheme())
		out.missing = try(S, "a1", scheme({ textMuted = false }))
		out.colour = try(S, "a2", scheme({ text = "#zzz" }))
		out.range = try(S, "a3", scheme({ text = { 1.2, 1, 1 } }))
		out.token = try(S, "a4", scheme({ txet = "#ffffff" }))
		out.field = try(S, "a5", scheme(nil, { colour = 1 }))
		out.api = try(S, "a6", scheme(nil, { api = 3 }))
		out.dup = try(S, "plain", scheme())
		out.builtin = try(S, "dusk", scheme())
		out.id = try(S, "1abc", scheme())
		out.addon = try(S, "a7", scheme(nil, { addon = false }))
		out.skinToken = try(S, "a8", scheme({ accent = "#ff0000" }))
		local grey = { bg = "#8a8a8a", panel = "#8a8a8a", panelAlt = "#909090", sidebar = "#858585", footer = "#858585", sky = "#959595" }
		out.light = try(S, "light", scheme(grey))
		out.lightBg = T.SCHEMES.light and hexOf(T.SCHEMES.light.bg) or false
		out.lightLegible = T.SCHEMES.light and T.Contrast(T.SCHEMES.light.textMuted, T.SCHEMES.light.panelAlt) >= 4.5 or false
		out.strict = try(S, "light2", scheme(grey, { strict = true }))
		out.dark = try(S, "dark", scheme({ text = "#303030", textDim = "#303030", textMuted = "#303030" }))
		out.notListed = #T.SchemeChoices()
		-- What a scheme may not give, and messages that say the limit.
		out.author = try(S, "a9", scheme(nil, { author = string.rep("x", 41) }))
		out.gameToken = try(S, "a10", scheme({ bgBottom = "#101010" }))
		out.edgeToken = try(S, "a11", scheme({ windowEdge = "#101010" }))
		out.glowScheme = try(S, "a12", scheme({ glow = "#ffffff" }))
		-- White text reads on these grounds; Polestar's own dungeon violet does not.
		local mid = { bg = "#383838", panel = "#383838", panelAlt = "#383838", sidebar = "#383838", footer = "#383838", sky = "#202020",
			textDim = "#cccccc", textMuted = "#a8a8a8" }
		out.subjects = try(S, "a13", scheme(mid, { strict = true }))
		local skin = function(extra)
			local s = { name = "Y", addon = "Test" }
			for k, v in pairs(extra or {}) do s[k] = v end
			return s
		end
		out.base = try(K, "b1", skin({ base = "nope" }))
		out.scheme404 = try(K, "b2", skin({ scheme = "nope" }))
		out.schemeOnHalo = try(K, "b3", skin({ base = "halo", scheme = "plain" }))
		out.kind = try(K, "b4", skin({ paint = { windw = function() end } }))
		out.notFn = try(K, "b5", skin({ paint = { window = "red" } }))
		out.font = try(K, "b6", skin({ font = "comic" }))
		out.arrow = try(K, "b7", skin({ arrow = "spiral" }))
		out.skinDup = try(K, "halo", skin())
		out.skinOk = try(K, "pink", skin({ base = "halo", tokens = { accent = "#ff00ff" }, scheme = nil }))
		out.sizes = try(K, "b8", skin({ fontSizes = { hero = 50 } }))
		out.role = try(K, "b9", skin({ fontSizes = { heor = 20 } }))
		out.skinTokens = try(K, "b10", skin({ tokens = { accent2 = "#a0b0ff", glow = "#ffffff", pinRing = "#ffffff", pinFill = "#ff0000" } }))
		out.hookName = try(K, "b11", skin({ hooks = { cards = function() end } }))
		out.hooks = try(K, "b12", skin({ hooks = { card = function() end, toast = function() end, actionButton = function() end } }))
		out.media = try(K, "b13", skin({ media = { pinFill = "Interface\\AddOns\\Test\\fill", pinRim = "Interface\\AddOns\\Test\\rim" } }))
		out.version = try(K, "b14", skin({ version = string.rep("1", 41) }))
		Polestar.Set("ui.skin", "pink")
		out.pink = { T.SkinKey(), hexOf(T.Palette().accent), hexOf(T.Palette().bg) }
		emit(out)"##);
	let refused = |k: &str, pat: &str| {
		assert_eq!(out[k]["ok"], false, "{k}: {}", out[k]);
		let msg = out[k]["msg"].as_str().unwrap_or("");
		assert!(msg.contains(pat), "{k}: {msg:?} should say {pat:?}");
	};
	assert_eq!(out["plain"], json!({ "ok": true, "msg": false }));
	refused("missing", "tokens.textMuted is missing");
	refused("colour", "token \"text\" is not a colour");
	refused("range", "token \"text\" is not a colour");
	refused("token", "unknown token \"txet\"");
	refused("field", "unknown field \"colour\"");
	refused("api", "needs Skin API 3; this Polestar has 2");
	refused("dup", "the id \"plain\" is taken (Test)");
	refused("builtin", "the id \"dusk\" is taken (Polestar)");
	refused("id", "the id must be a word");
	refused("addon", "addon must be your addon's folder name");
	refused("skinToken", "tokens.accent belongs to a skin");
	assert_eq!(out["light"]["ok"], true, "{}", out["light"]);
	let note = out["light"]["msg"].as_str().unwrap();
	assert!(note.contains("reads") && note.contains("darkened"), "{note}");
	assert_ne!(out["lightBg"], "8a8a8a", "the stored grounds are the corrected ones");
	assert_eq!(out["lightLegible"], true);
	refused("strict", ":1, needs ");
	refused("author", "author must be a string of 40 characters at most");
	refused("gameToken", "tokens.bgBottom belongs to a skin");
	refused("edgeToken", "tokens.windowEdge belongs to a skin");
	refused("glowScheme", "tokens.glow belongs to a skin");
	refused("subjects", "is too light for Polestar's subject colours (");
	refused("sizes", "fontSizes.hero must be a number from 6 to 40");
	refused("role", "unknown fontSizes \"heor\"");
	assert_eq!(out["skinTokens"], json!({ "ok": true, "msg": false }), "the skin-only tokens are known");
	refused("hookName", "unknown hooks \"cards\"");
	assert_eq!(out["hooks"], json!({ "ok": true, "msg": false }), "the cards', toasts' and buttons' hooks");
	assert_eq!(out["media"], json!({ "ok": true, "msg": false }), "the pins' masks");
	refused("version", "version must be a string of 40 characters at most");
	refused("dark", "even with the grounds at their darkest");
	assert_eq!(out["notListed"], 6, "dusk, night, graphite, the example's moonlit, plain, light: no refused one listed");
	refused("base", "base must be one of Polestar's skins");
	refused("scheme404", "scheme \"nope\" is not registered");
	refused("schemeOnHalo", "scheme goes with base \"polestar\"");
	refused("kind", "unknown paint \"windw\"");
	refused("notFn", "paint.window has the wrong type");
	refused("font", "font must be");
	refused("arrow", "arrow must be");
	refused("skinDup", "the id \"halo\" is taken (Polestar)");
	assert_eq!(out["skinOk"], json!({ "ok": true, "msg": false }));
	assert_eq!(out["pink"], json!(["halo", "ff00ff", "080604"]), "Halo's palette under its own accent");
}

#[test]
fn a_throwing_painter_or_hook_is_noted_once_and_polestars_own_look_stands_in_for_the_session_keeping_the_choice() {
	let out = run(r##"
		local out = {}
		local calls = 0
		out.reg = { T.RegisterSkin("broken", { name = "Broken", addon = "Test_Broken", tokens = { bg = "#202040" },
			paint = { window = function() calls = calls + 1; error("boom") end } }) }
		local win = CreateFrame("Frame")
		win:SetSize(300, 200)
		T.Skin(win, "window")
		Polestar.Set("ui.skin", "broken")
		out.id, out.saved, out.failed = T.SkinId(), Polestar.Get("ui.skin"), T.SkinInfo("broken").failed or false
		out.ground = hexOf({ win.psSkin.bg:GetVertexColor() })
		local function count(pat, list, field)
			local n = 0
			for _, e in ipairs(list) do if tostring(field and e[field] or e):find(pat, 1, true) then n = n + (field and e.count or 1) end end
			return n
		end
		T.Refresh()
		T.Repaint(win)
		local other = CreateFrame("Frame")
		T.Skin(other, "window")
		out.calls = calls
		out.errors = count("skin broken (Test_Broken)", Polestar.Errors(), "msg")
		out.said = count("Broken (from Test_Broken)", stub.messages)
		-- A hook that raises does the same.
		T.RegisterSkin("hooky", { name = "Hooky", addon = "Test_Hooky", hooks = { arrow = function() error("hook") end } })
		Polestar.Set("ui.skin", "hooky")
		out.hookyOn = T.SkinId()
		out.hook = T.SkinHook("arrow", win, "3d")
		out.hookyAfter = T.SkinId()
		out.hookErrors = count("skin hooky (Test_Hooky)", Polestar.Errors(), "msg")
		-- So does an onApply that raises; a working skin's hook runs.
		T.RegisterSkin("apply", { name = "Apply", addon = "Test_Apply", onApply = function() error("apply") end })
		Polestar.Set("ui.skin", "apply")
		out.applyAfter = T.SkinId()
		local seen
		T.RegisterSkin("fine", { name = "Fine", addon = "Test_Fine", hooks = { pin = function(f) seen = f end } })
		Polestar.Set("ui.skin", "fine")
		out.fineHook = T.SkinHook("pin", win) and seen == win
		out.noHook = T.SkinHook("arrow", win)
		emit(out)"##);
	assert_eq!(out["reg"], json!([true]));
	assert_eq!(out["id"], "polestar", "off for the session");
	assert_eq!(out["saved"], "broken", "the saved choice is kept (a fixed addon gets it back after a reload)");
	assert!(out["failed"].as_str().unwrap().contains("boom"), "{}", out["failed"]);
	assert_eq!(out["ground"], "181d2d", "repainted in Dusk, not the broken skin's ground");
	assert_eq!(out["calls"], 1, "never called again this session");
	assert_eq!(out["errors"], 1, "noted once");
	assert_eq!(out["said"], 1, "one chat line");
	assert_eq!(out["hookyOn"], "hooky");
	assert_eq!(out["hook"], false);
	assert_eq!(out["hookyAfter"], "polestar");
	assert_eq!(out["hookErrors"], 1);
	assert_eq!(out["applyAfter"], "polestar");
	assert_eq!(out["fineHook"], true);
	assert_eq!(out["noHook"], false, "no hook for that surface: nothing runs");
}

#[test]
fn a_saved_skin_whose_addon_is_missing_draws_polestar_keeps_the_choice_and_applies_when_the_addon_registers_late() {
	let out = run_full(
		r##"
		local out = {}
		local win = CreateFrame("Frame")
		win:SetSize(300, 200)
		T.Skin(win, "window")
		out.before = { T.SkinId(), Polestar.Get("ui.skin"), T.SchemeKey(), Polestar.Get("ui.scheme") }
		out.choices = #T.SkinChoices()
		out.reg = { T.RegisterScheme("lateScheme", { name = "Late", addon = "Test_Late", tokens = { bg = "#101828", panel = "#141c30",
			panelAlt = "#1c2640", sidebar = "#0c1220", footer = "#0e1424", sky = "#243050", text = "#ffffff", textDim = "#c8d0e0",
			textMuted = "#a0aac0" } }) }
		out.scheme = T.SchemeKey()
		T.RegisterSkin("late", { name = "Late", addon = "Test_Late", base = "hearth", tokens = { bg = "#301008" } })
		out.after = { T.SkinId(), T.SkinKey(), T.GameSkin() }
		out.ground = win.psSkin.skin
		emit(out)"##,
		false,
		r##"PolestarDB = { schema = 1, settings = { ui = { skin = "late", scheme = "lateScheme" } } }"##,
	);
	assert_eq!(out["before"], json!(["polestar", "late", "dusk", "lateScheme"]), "drawn as Polestar, the choice kept");
	assert_eq!(out["choices"], 6);
	assert_eq!(out["reg"], json!([true]));
	assert_eq!(out["scheme"], "lateScheme");
	assert_eq!(out["after"], json!(["late", "hearth", false]), "applied as it registers; a skin on Hearth draws Polestar's own controls, not the game's");
	assert_eq!(out["ground"], "late/hearth", "the window repainted then (the skin and the look it is drawn from)");
}

#[test]
fn a_skin_s_own_window_border_token_edges_its_windows_under_the_player_s_border_colour() {
	let out = run(r##"
		local out = {}
		for _, base in ipairs({ "polestar", "hearth" }) do
			local id = "edged" .. base
			out[base] = { reg = T.RegisterSkin(id, { name = "Edged", addon = "Test_Edged", base = base, tokens = { windowBorder = "#5e4a2c" } }) }
			Polestar.Set("ui.skin", id)
			out[base].own = hexOf(T.Palette().windowBorder)
			Polestar.Set("ui.borderColor", { 0.2, 0.4, 0.6 })
			out[base].player = hexOf(T.Palette().windowBorder)
			Polestar.Set("ui.borderColor", false)
		end
		Polestar.Set("ui.skin", "polestar")
		out.house = hexOf(T.Palette().windowBorder) == hexOf(T.Palette().border)
		emit(out)"##);
	for base in ["polestar", "hearth"] {
		let o = &out[base];
		assert_eq!(o["reg"], true, "{base}");
		assert_eq!(o["own"], "5e4a2c", "the skin's windowBorder on base {base}");
		assert_eq!(o["player"], "336699", "the player's border colour wins on base {base}");
	}
	assert_eq!(out["house"], true, "the house style keeps its hairline");
}

// The guide window's close square (the guideTitle hook shows it) reads closeFill, closeEdge and closeGlyph: a skin's
// own, else danger, border and text on every base.
#[test]
fn the_close_square_tokens_fall_back_on_danger_border_and_text_on_every_base() {
	let out = run(r##"
		local out = {}
		for _, base in ipairs({ "polestar", "hearth", "halo" }) do
			local plain, own = "plain" .. base, "own" .. base
			T.RegisterSkin(plain, { name = "Plain", addon = "Test_Plain", base = base })
			T.RegisterSkin(own, { name = "Own", addon = "Test_Own", base = base, tokens = { closeFill = "#9c211d", closeEdge = "#43331e", closeGlyph = "#f0e6d2" } })
			Polestar.Set("ui.skin", plain)
			local p = T.Palette()
			out[base] = { fill = hexOf(p.closeFill) == hexOf(p.danger), edge = hexOf(p.closeEdge) == hexOf(p.border), glyph = hexOf(p.closeGlyph) == hexOf(p.text) }
			Polestar.Set("ui.skin", own)
			p = T.Palette()
			out[base].own = { hexOf(p.closeFill), hexOf(p.closeEdge), hexOf(p.closeGlyph) }
		end
		Polestar.Set("ui.skin", "polestar")
		emit(out)"##);
	for base in ["polestar", "hearth", "halo"] {
		let o = &out[base];
		assert_eq!((o["fill"].clone(), o["edge"].clone(), o["glyph"].clone()), (json!(true), json!(true), json!(true)), "the fallbacks on base {base}: {o}");
		assert_eq!(o["own"], json!(["9c211d", "43331e", "f0e6d2"]), "the skin's own on base {base}");
	}
}

#[test]
fn api_version_and_capabilities_say_what_this_polestar_offers() {
	let out = run(r##"
		local caps = {}
		for _, c in ipairs({ "skins", "schemes", "surfaces.window", "surfaces.toast", "surfaces.arrow", "surfaces.pin", "fonts", "preset",
			"lightSchemes", "surfaces.guideTitle", "variants", "resolve", "shadow", "artTint", "media.dart", "guideParts",
			"surfaces.card", "surfaces.actionButton", "surfaces.guideRow", "surfaces.guideLayout", "surfaces.guideRender",
			"surfaces.guideProgress", "surfaces.guideAnchor", "surfaces.guideTakes", "surfaces.guidePerson", "surfaces.guideInset", "surfaces.guideUpRow", "surfaces.guideShows", "surfaces.guideSpace", "surfaces.guideKindRow", "surfaces.guideMeter", "surfaces.guideJourney", "surfaces.guideHere", "surfaces.cardLayout", "guideParts.journey", "media.pins", "arrow.parts", "pin.parts", "tokens.accent2", "tokens.glow",
			"tokens.pins", "skins.installed", "theme.functions", "kit.color", "kit.glow", "kit.tintArt", "surfaces.trackerPlace" }) do
			if not T.HasCapability(c) then caps[#caps + 1] = c end
		end
		emit({ v = T.API_VERSION, missing = table.concat(caps, ","), nope = T.HasCapability("surfaces.nope"), odd = T.HasCapability(nil),
			n = #T.Capabilities(), surfaces = T.SkinSurfaces() })"##);
	assert_eq!(out["v"], 2);
	assert_eq!(out["missing"], "", "every capability of Skin API 2");
	assert_eq!((out["nope"].clone(), out["odd"].clone()), (json!(false), json!(false)));
	assert!(out["n"].as_u64().unwrap() >= 40);
	assert_eq!(
		out["surfaces"]["hooks"],
		json!([
			"actionButton",
			"arrow",
			"card",
			"cardLayout",
			"guideAnchor",
			"guideHere",
			"guideInset",
			"guideJourney",
			"guideKindRow",
			"guideLayout",
			"guideMenu",
			"guideMeter",
			"guidePerson",
			"guidePlace",
			"guideProgress",
			"guideRender",
			"guideRow",
			"guideShows",
			"guideSpace",
			"guideTab",
			"guideTakes",
			"guideTitle",
			"guideUpRow",
			"pin",
			"toast",
			"trackerPlace"
		])
	);
	assert_eq!(out["surfaces"]["paint"], json!(["button", "checkbox", "close", "dropdown", "editbox", "guide", "inset", "panel", "scrollbar", "sidebar", "tab", "tile", "toast", "window"]));
}

// A skin's preset: the settings it recommends, checked against Polestar's own (the key exists, the value has its
// default's type, a look setting only), never applied by itself; applying it goes through Polestar.Set, repaints
// once, and Undo puts every setting back, also the colour source it turned off.
#[test]
fn a_skin_preset_is_checked_against_the_settings_applied_only_on_request_and_undone() {
	let out = run(r##"
		-- UI/UI.lua's colour-source defaults (not loaded here).
		Polestar.RegisterDefaults("ui", { accent = false, classAccent = false, matchAccent = false })
		local out = {}
		local function try(preset)
			local ok, msg = T.RegisterSkin("p" .. tostring(math.random(1e6)), { name = "P", addon = "Test_P", preset = preset })
			return { ok = ok, msg = msg or false }
		end
		out.unknown = try({ ["ui.nope"] = 1 })
		out.type = try({ ["ui.headingSize"] = "big" })
		out.colour = try({ ["ui.panelColor"] = "red" })
		out.behaviour = try({ ["behavior.autoAccept"] = true })
		out.skin = try({ ["ui.skin"] = "halo" })
		out.path = try({ scale = 1 })
		out.empty = try({})
		out.reg = { T.RegisterSkin("layout", { name = "Layout", addon = "Test_Layout", preset = {
			["ui.fontOutline"] = "outline", ["ui.headingSize"] = 1.2, ["ui.panelColor"] = "#203040", ["ui.haze"] = false,
			["ui.accent"] = { 0.2, 0.6, 1 } } }) }
		out.none = T.SkinPreset("halo") == nil
		local p = T.SkinPreset("layout")
		out.preset = { p["ui.fontOutline"], p["ui.headingSize"], p["ui.haze"], hexOf(p["ui.panelColor"]) }
		p["ui.headingSize"] = 9
		out.copy = T.SkinPreset("layout")["ui.headingSize"]
		-- Choosing the skin applies nothing.
		Polestar.Set("ui.classAccent", true)
		Polestar.Set("ui.skin", "layout")
		out.untouched = { Polestar.Get("ui.fontOutline"), Polestar.Get("ui.headingSize"), Polestar.Get("ui.haze") }
		local refreshes = 0
		T.OnChanged(function() refreshes = refreshes + 1 end)
		out.applied = { T.ApplySkinPreset("layout") }
		out.refreshes = refreshes
		out.after = { Polestar.Get("ui.fontOutline"), Polestar.Get("ui.headingSize"), Polestar.Get("ui.haze"),
			hexOf(Polestar.Get("ui.panelColor")), hexOf(T.Palette().accent), Polestar.Get("ui.classAccent") }
		out.outline = select(3, T.FontSpec("body"))
		out.which = T.SkinPresetApplied()
		out.undo = T.UndoSkinPreset()
		out.back = { Polestar.Get("ui.fontOutline"), Polestar.Get("ui.headingSize"), Polestar.Get("ui.haze"),
			Polestar.Get("ui.panelColor"), Polestar.Get("ui.accent"), Polestar.Get("ui.classAccent") }
		out.stored = PolestarDB.settings.ui.fontOutline == nil and PolestarDB.settings.ui.headingSize == nil
		out.again = T.UndoSkinPreset()
		out.which2 = T.SkinPresetApplied() or false
		out.noPreset = { T.ApplySkinPreset("halo") }
		emit(out)"##);
	let refused = |k: &str, pat: &str| {
		assert_eq!(out[k]["ok"], false, "{k}: {}", out[k]);
		let msg = out[k]["msg"].as_str().unwrap_or("");
		assert!(msg.contains(pat), "{k}: {msg:?} should say {pat:?}");
	};
	refused("unknown", "Polestar has no setting \"ui.nope\"");
	refused("type", "preset.ui.headingSize must be a number");
	refused("colour", "preset.ui.panelColor must be false or a colour");
	refused("behaviour", "not a look setting");
	refused("skin", "not a look setting");
	refused("path", "is not a setting path");
	refused("empty", "preset is empty");
	assert_eq!(out["reg"], json!([true]));
	assert_eq!(out["none"], true);
	assert_eq!(out["preset"], json!(["outline", 1.2, false, "203040"]));
	assert_eq!(out["copy"], 1.2, "SkinPreset hands out a copy");
	assert_eq!(out["untouched"], json!(["none", 1, true]), "never applied by choosing the skin");
	assert_eq!(out["applied"], json!([true]));
	assert_eq!(out["refreshes"], 1, "one repaint for the whole preset");
	assert_eq!(out["after"], json!(["outline", 1.2, false, "203040", "3399ff", false]), "your own accent turned the class accent off");
	assert_eq!(out["outline"], "OUTLINE");
	assert_eq!(out["which"], "layout");
	assert_eq!(out["undo"], true);
	assert_eq!(out["back"], json!(["none", 1, true, false, false, true]), "every setting as it was, the class accent too");
	assert_eq!(out["stored"], true, "values equal to their defaults are not stored");
	assert_eq!((out["again"].clone(), out["which2"].clone()), (json!(false), json!(false)));
	assert_eq!(out["noPreset"], json!([false, "this skin has no preset"]));
}

// A light scheme (dark text on parchment): the guard lifts its grounds instead of darkening them, at registration
// and live, so a negative brightness or a dark ground colour can never send a light palette's grounds to black. The
// experimental guides' chip, a token it does not give, takes its dungeon violet (the house's orchid stays on dusk).
#[test]
fn a_light_scheme_is_lifted_not_darkened_so_brightness_or_a_dark_ground_never_sends_it_to_black() {
	let out = run(r##"
		local tokens = {
			bg = "#f2e8d0", panel = "#f5ecd6", panelAlt = "#e8dcc0", sidebar = "#ebe0c6", footer = "#ece2c9", sky = "#e0d2ae",
			text = "#1e1a14", textDim = "#463e32", textMuted = "#574e40", ink = "#000000", star = "#7a6a40",
			success = "#1f6b2e", warning = "#7a4a00", danger = "#9a1f1f", quest = "#6e4a00", npc = "#1d4f8a", item = "#5a3a9a",
			place = "#8a3f1a", object = "#5a4a2a", level = "#1e1a14", skill = "#2e6a1e", spell = "#1a5a6a", faction = "#8a2a5a",
			area = "#7a4a2a", achievement = "#8a4a00", dungeon = "#4a2a9a", rare = "#9a3a10",
		}
		local out = {}
		out.reg = { T.RegisterScheme("parchment", { name = "Parchment", addon = "Test_Light", tokens = tokens, accent = "#8a5a00" }) }
		local function L(c) return T.Luminance(c[1], c[2], c[3]) end
		local function state()
			local pal = T.Palette()
			return { light = L(pal.bg) > L(pal.text), legible = T.Legibility(pal) >= 1, bg = L(pal.bg), bgHex = hexOf(pal.bg),
				expIsDungeon = hexOf(pal.experimental) == hexOf(pal.dungeon) }
		end
		Polestar.Set("ui.scheme", "parchment")
		out.plain = state()
		Polestar.Set("ui.brightness", -1)
		out.dimmed = state()
		Polestar.Set("ui.brightness", 0)
		Polestar.Set("ui.bgColor", { 0.12, 0.1, 0.08 })
		out.dark = state()
		Polestar.Set("ui.bgColor", false)
		-- Grounds a little too grey for its text: lifted at registration, and said so.
		local grey = {}
		for k, v in pairs(tokens) do grey[k] = v end
		grey.bg, grey.panel, grey.panelAlt, grey.sidebar, grey.footer, grey.sky = "#b8ae96", "#bcb29a", "#b0a68e", "#b4aa92", "#b6ac94", "#aca288"
		local ok, note = T.RegisterScheme("dusty", { name = "Dusty", addon = "Test_Light", tokens = grey })
		out.dusty = { ok, note or false, L(T.SCHEMES.dusty.panelAlt) > L(T.HexColor("b0a68e")) }
		-- A dark scheme is still darkened.
		Polestar.Set("ui.scheme", "dusk")
		Polestar.Set("ui.brightness", 1)
		out.duskBright = { T.Legibility(T.Palette()) >= 1, L(T.Palette().bg) < L(T.Palette().text) }
		out.duskExp = hexOf(T.Palette().experimental) ~= hexOf(T.Palette().dungeon)
		emit(out)"##);
	assert_eq!(out["reg"], json!([true]), "legible as given: no note");
	assert_eq!(out["plain"]["bgHex"], "f2e8d0");
	for k in ["plain", "dimmed", "dark"] {
		assert_eq!(out[k]["light"], true, "{k}: {}", out[k]);
		assert_eq!(out[k]["legible"], true, "{k}: {}", out[k]);
		assert_eq!(out[k]["expIsDungeon"], true, "{k}: the experimental chip falls back on dungeon: {}", out[k]);
		assert!(out[k]["bg"].as_f64().unwrap() > 0.4, "{k}: grounds kept light: {}", out[k]);
	}
	assert_eq!(out["dusty"][0], true);
	let note = out["dusty"][1].as_str().unwrap();
	assert!(note.contains("lightened"), "{note}");
	assert_eq!(out["dusty"][2], true, "the stored grounds are lighter");
	assert_eq!(out["duskBright"], json!([true, true]));
	assert_eq!(out["duskExp"], true, "dusk keeps the experimental orchid");
}

// The example skin never ships (Polestar's own skin addons may: they are not the example), and the install check
// leaves another addon's skin alone: its version is its own.
#[test]
fn the_example_is_never_in_a_release_and_the_install_check_leaves_skin_addons_alone() {
	let release = forge_release::addons::release_addons(&addons_dir()).unwrap();
	assert!(!release.names.iter().any(|n| n == "Polestar_Skin_Example"), "{:?}", release.names);
	assert!(addons_dir().join("Polestar_Skin_Example/Polestar_Skin_Example.toc").exists());
	let out = emitted(&RunAddon {
		before: r##"stub.addons = { { name = "Polestar" }, { name = "Polestar_Nav" }, { name = "Polestar_Skin_Example" }, { name = "Polestar_Skin_Moonlit" } }
stub.addonMeta["Polestar_Nav"] = { Version = "0.0.1" }
stub.addonMeta["Polestar_Skin_Example"] = { Version = "9.9.9" }
stub.addonMeta["Polestar_Skin_Moonlit"] = { Version = "1.0" }"##
			.into(),
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Core/Compat.lua", "Core/Data.lua"])],
		login: true,
		script: "local _, stale = Polestar.Data.CheckInstall()\nemit(table.concat(stale, \",\"))".into(),
		..Default::default()
	});
	assert_eq!(out[0], "Polestar_Nav 0.0.1", "a skin addon has its own version");
}

// Skin API 2: one design in several versions (spec.variants). Each variant is checked as the skin is (its fields,
// its base, its grounds' legibility); the player's pick is kept per skin (ui.skinVariants.<id>) and repaints at
// once; a variant may draw the skin from another look (its base: the game's art, its own dart); a pick the skin no
// longer has falls back on its default. (Its card: the picker's tests below.)
#[test]
fn a_skin_s_variants_are_checked_picked_per_skin_and_may_change_the_look_it_is_drawn_from() {
	let out = run(r##"
		local function spec(extra)
			local s = { name = "V", addon = "Test" }
			for k, v in pairs(extra or {}) do s[k] = v end
			return s
		end
		local function try(id, sp)
			local ok, msg = T.RegisterSkin(id, sp)
			return { ok = ok, msg = msg or false }
		end
		local out = {}
		out.twice = try("v1", spec({ variants = { { id = "a", name = "A" }, { id = "a", name = "B" } } }))
		out.unknown = try("v2", spec({ variants = { { id = "a", name = "A", colour = 1 } } }))
		out.default = try("v3", spec({ variants = { { id = "a", name = "A" } }, defaultVariant = "b" }))
		out.alone = try("v4", spec({ defaultVariant = "a" }))
		out.vbase = try("v5", spec({ variants = { { id = "a", name = "A", base = "nope" } } }))
		out.shadow = try("v6", spec({ shadow = { size = 8, blur = 2 } }))
		out.tint = try("v7", spec({ artTint = { brightness = 2 } }))
		out.resolve = try("v8", spec({ resolve = "x" }))
		out.dark = try("v9", spec({ strict = true, variants = { { id = "a", name = "A",
			tokens = { text = "#303030", textDim = "#303030", textMuted = "#303030" } } } }))
		out.empty = try("v10", spec({ variants = {} }))
		out.ok = try("duo", spec({ shadow = { size = 20, drop = 4 }, defaultVariant = "flat", variants = {
			{ id = "flat", name = "Flat", desc = "Polestar's own frames", tokens = { accent = "#ff00ff" } },
			{ id = "forever", name = "WoW Forever, dimmed", base = "forever", artTint = { tint = { 0.8, 0.8, 0.9 }, brightness = -0.4, desaturate = 0.8 },
				media = { dart = "Interface\\AddOns\\Test\\dart" } },
		} }))
		Polestar.Set("ui.skin", "duo")
		out.list = T.SkinVariants("duo")
		out.flat = { T.SkinVariant("duo"), T.SkinKey(), T.GameSkin(), hexOf(T.Palette().accent), T.SkinMedia("dart") or false }
		local repaints = 0
		T.OnChanged(function() repaints = repaints + 1 end)
		Polestar.Set("ui.skinVariants.duo", "forever")
		out.forever = { T.SkinVariant("duo"), T.SkinKey(), T.GameSkin(), T.SkinMedia("dart") or false, repaints }
		-- Another skin's pick repaints nothing; a pick the skin no longer has is its default.
		Polestar.Set("ui.skinVariants.halo", "x")
		out.otherSkin = repaints
		Polestar.Set("ui.skinVariants.duo", "gone")
		out.gone = T.SkinVariant("duo")
		-- Kept per skin, through another skin and back.
		Polestar.Set("ui.skinVariants.duo", "forever")
		Polestar.Set("ui.skin", "halo")
		Polestar.Set("ui.skin", "duo")
		out.kept = T.SkinVariant("duo")
		out.none = { T.SkinVariants("halo") == nil, T.SkinVariant("halo") == nil }
		emit(out)"##);
	let refused = |k: &str, pat: &str| {
		assert_eq!(out[k]["ok"], false, "{k}: {}", out[k]);
		let msg = out[k]["msg"].as_str().unwrap_or("");
		assert!(msg.contains(pat), "{k}: {msg:?} should say {pat:?}");
	};
	refused("twice", "the variant id \"a\" is given twice");
	refused("unknown", "unknown field \"colour\" in variants[1]");
	refused("default", "defaultVariant must be one of the variants' ids");
	refused("alone", "defaultVariant goes with variants");
	refused("vbase", "variants[1].base must be one of Polestar's skins");
	refused("shadow", "unknown field \"blur\" in shadow");
	refused("tint", "artTint.brightness must be a number from -1 to 1");
	refused("resolve", "resolve must be a function");
	refused("dark", "variants[1]: ");
	refused("empty", "variants must be a list");
	assert_eq!(out["ok"], json!({ "ok": true, "msg": false }));
	assert_eq!(out["list"], json!([{ "id": "flat", "name": "Flat", "desc": "Polestar's own frames" }, { "id": "forever", "name": "WoW Forever, dimmed" }]));
	assert_eq!(out["flat"], json!(["flat", "polestar", false, "ff00ff", false]), "the default variant: the house style in its accent");
	assert_eq!(out["forever"], json!(["forever", "forever", true, "Interface\\AddOns\\Test\\dart", 1]), "the pick repaints once, drawn from the game's art with the variant's own dart");
	assert_eq!(out["otherSkin"], 1, "another skin's pick repaints nothing");
	assert_eq!(out["gone"], "flat");
	assert_eq!(out["kept"], "forever");
	assert_eq!(out["none"], json!([true, true]));
}

// Skin API 2: a skin's resolver (spec.resolve) is asked with the player's context (faction, class and its colour,
// the zone, the continent and its name); on a new zone it is asked again, and Polestar repaints only when its
// answer changed (a skin keyed to the continent repaints on a new continent, not at every zone border). With no
// such skin in use, a new zone asks nothing.
#[test]
fn a_resolver_is_asked_with_the_player_s_context_and_a_new_zone_repaints_only_when_its_answer_changed() {
	let out = run(r##"
		local MAPS = {
			[1414] = { mapID = 1414, name = "Kalimdor", mapType = 2, parentMapID = 947 },
			[1415] = { mapID = 1415, name = "Eastern Kingdoms", mapType = 2, parentMapID = 947 },
			[1411] = { mapID = 1411, name = "Durotar", mapType = 3, parentMapID = 1414 },
			[1413] = { mapID = 1413, name = "The Barrens", mapType = 3, parentMapID = 1414 },
			[1429] = { mapID = 1429, name = "Elwynn Forest", mapType = 3, parentMapID = 1415 },
		}
		local zone = 1411
		C_Map = { GetBestMapForUnit = function() return zone end, GetMapInfo = function(id) return MAPS[id] end }
		-- The client's class and faction (this run loads Core and Theme only, without the stubbed world).
		UnitClass = function() return "Warrior", "WARRIOR" end
		UnitFactionGroup = function() return "Horde", "Horde" end
		RAID_CLASS_COLORS = { WARRIOR = { r = 0.78, g = 0.61, b = 0.43 } }
		local asks, seen = 0, nil
		local ok, why = T.RegisterSkin("way", { name = "Waymark", addon = "Test", resolve = function(ctx)
			asks = asks + 1
			seen = ctx
			return { accent = ctx.continent == 1414 and "#ff0000" or "#00ff00" }
		end })
		local repaints = 0
		T.OnChanged(function() repaints = repaints + 1 end)
		Polestar.Set("ui.skin", "way")
		local r0 = repaints
		local out = { ok = ok, why = why or false }
		out.first = { hexOf(T.Palette().accent), seen.zone, seen.continent, seen.continentName, type(seen.faction), type(seen.class),
			type(seen.classColor) }
		zone = 1413
		stub.fire("ZONE_CHANGED_NEW_AREA")
		out.sameContinent = { repaints - r0, hexOf(T.Palette().accent), seen.zone }
		zone = 1429
		stub.fire("ZONE_CHANGED_NEW_AREA")
		out.newContinent = { repaints - r0, hexOf(T.Palette().accent), seen.continentName }
		Polestar.Set("ui.skin", "polestar")
		local r1, a1 = repaints, asks
		zone = 1411
		stub.fire("ZONE_CHANGED_NEW_AREA")
		out.plain = { repaints - r1, asks - a1 }
		emit(out)"##);
	assert_eq!(out["ok"], true, "{}", out["why"]);
	assert_eq!(out["first"], json!(["ff0000", 1411, 1414, "Kalimdor", "string", "string", "table"]));
	assert_eq!(out["sameContinent"], json!([0, "ff0000", 1413]), "asked again, the same answer: no repaint");
	assert_eq!(out["newContinent"], json!([1, "00ff00", "Eastern Kingdoms"]), "a new answer: one repaint");
	assert_eq!(out["plain"], json!([0, 0]), "no resolver in use: nothing asked, nothing repainted");
}

// A skin written for Skin API 1 (the API's preview in Polestar 0.3.7's development: the Moonlit example as it was
// then, `api = 1`) registers on Skin API 2 and paints as it did: its scheme, font, painter, arrow and icons; its
// arrow hook, written for two arguments, takes the call that now hands over the arrow's parts too.
#[test]
fn a_skin_written_for_skin_api_1_registers_and_paints_as_it_did() {
	let out = run_full(
		r##"
		local ok1, why1 = T.RegisterScheme("moon1", { api = 1, name = "Moonlit", addon = "Test_Old", author = "Polestar", version = "1.0",
			desc = "Cool indigo grounds under a silver text ladder.",
			tokens = { bg = "#12142af7", panel = "#161937fa", panelAlt = "#1f2347", sidebar = "#0d0f20", footer = "#0f1124", sky = "#2b3060",
				text = "#f2f3fa", textDim = "#c3c7de", textMuted = "#9ca1c0", star = "#e8ecff", scrim = "#06071a", onAccent = "#0e1022" },
			accent = "#afc0ff", washes = { border = 0.1, divider = 0.1, selected = 0.12 } })
		local painted, hooked = 0, nil
		local ok2, why2 = T.RegisterSkin("moon1", { api = 1, name = "Moonlit", addon = "Test_Old", author = "Polestar", version = "1.0",
			base = "polestar", scheme = "moon1", font = "fira", fontSizes = { hero = 24 }, arrow = "halo", mapIcons = "halo",
			paint = { window = function(frame, base, kit)
				base(frame)
				local own = kit.store(frame)
				if not own.moon then
					own.moon = frame:CreateTexture(nil, "BORDER")
					own.moon:SetTexture(T.Media("white"))
				end
				own.moon:Show()
				painted = painted + 1
			end },
			hooks = { arrow = function(frame, style) hooked = style end } })
		local win = CreateFrame("Frame")
		win:SetSize(300, 200)
		T.Skin(win, "window")
		Polestar.Set("ui.skin", "moon1")
		local ran = T.SkinHook("arrow", win, "flat", {})
		emit({ ok = { ok1, ok2 }, why = { why1 or false, why2 or false }, api = { T.SkinInfo("moon1").api, T.SchemeInfo("moon1").api },
			id = T.SkinId(), bg = hexOf(T.Palette().bg), accent = hexOf(T.Palette().accent), body = (T.FontSpec("body")),
			hero = select(2, T.FontSpec("hero")), painted = painted > 0, ran = ran, hooked = hooked or false,
			arrow = T.SkinArrowStyle(), icons = T.SkinMapIcons() })"##,
		false,
		"",
	);
	assert_eq!(out["ok"], json!([true, true]), "{}", out["why"]);
	assert_eq!(out["api"], json!([1, 1]), "the version it was written for, kept");
	assert_eq!(out["id"], "moon1");
	assert_eq!((out["bg"].as_str(), out["accent"].as_str()), (Some("12142a"), Some("afc0ff")));
	assert!(out["body"].as_str().unwrap().ends_with("FiraSans-Medium.ttf"), "{}", out["body"]);
	assert_eq!(out["hero"], 24.0);
	assert_eq!(out["painted"], true, "its painter ran");
	assert_eq!((out["ran"].clone(), out["hooked"].clone()), (json!(true), json!("flat")), "its two-argument arrow hook ran");
	assert_eq!((out["arrow"].as_str(), out["icons"].as_str()), (Some("halo"), Some("halo")));
}

// The whole addon in the stubbed world with the example skin (a Shaman at Call of Water: the guide window, its class
// quest card, the arrow): every hook a skin can have (Theme.SkinSurfaces) runs on its live surface and puts the
// skin's piece there; the cards are the heads-up card and the class quest card, the toasts the rare alert and the
// transport banner, the buttons every action button and the floating one, the pins a step pin and a map mark. With
// Polestar's own look again, every piece goes.
const WORLD: &str = r#"
local w = stub.world
w.addMap(1413, { name = "The Barrens", c = 1, left = 2000, right = -4000, top = 1000, bottom = -5000 })
w.race, w.raceName = "Orc", "Orc"
w.class, w.className = "SHAMAN", "Shaman"
w.faction = "Horde"
w.level = 21
w.moveTo(1413, 61.99, 39.41)
for _, q in ipairs({ 1530, 1535 }) do w.titles[q] = "Call of Water" end
w.complete({ 1528 })
w.onQuest(1530, {}, "Call of Water")
"#;

const GUIDE: &str = r#"
local function brine(t, q, extra)
	local g = { t = t, quest = q, title = "Call of Water", npc = 5899, npcName = "Brine", map = 1413, x = 43.42, y = 77.41 }
	for k, v in pairs(extra or {}) do g[k] = v end
	return g
end
Polestar.RegisterGuide({
	id = "test/class/call-of-water", pack = "test", title = "Call of Water (Horde)", category = "Class", classes = { "SHAMAN" },
	faction = "Horde", minLevel = 20, maxLevel = 23,
	steps = {
		{ title = "Islen Waterseer", goals = {
			{ t = "accept", quest = 1530, title = "Call of Water", npc = 5901, npcName = "Islen Waterseer", map = 1413, x = 65.8, y = 43.8, minLevel = 20, qlvl = 22 },
		} },
		{ title = "Brine", goals = {
			brine("turnin", 1530),
			brine("accept", 1535, { minLevel = 20, qlvl = 22, pre = { 1530 }, preTitles = { [1530] = "Call of Water" } }),
		} },
		{ title = "The Quilboar Watering Hole", goals = {
			{ t = "use", item = 7766, itemName = "Empty Brown Waterskin", quest = 1535, oi = 1, title = "Call of Water", map = 1413, x = 44.3, y = 76.8 },
		} },
	},
})
"#;

#[test]
fn every_hook_of_the_example_skin_runs_on_its_live_surface_and_its_pieces_go_with_it() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Skin_Example")],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			GUIDE,
			// A character who has had Install: it holds no card back (UI/ClassToast.lua), so the card's anchor is asked.
			"Polestar.CharState().welcomeSeen = 1\nstub.login()",
			r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)"#,
			r##"
local T, E, GF = Polestar.Theme, Polestar.Engine, Polestar.UI.GuideFrame
-- Which hooks ran (a hook that ran answers true), for which kind of card, toast, button and pin, and the frame
-- each kind was handed in.
local fired, kinds, byKind = {}, { card = {}, toast = {}, actionButton = {}, pin = {} }, {}
-- The last row and meter a guide kind's region handed the skin.
local handed = {}
local hook, hookValue = T.SkinHook, T.SkinHookValue
T.SkinHook = function(surface, ...)
	local ran = hook(surface, ...)
	if ran then
		fired[surface] = true
		local frame, b, c = ...
		if surface == "guideKindRow" or surface == "guideMeter" then handed[surface] = frame end
		local kind = tostring(surface == "pin" and c or b)
		if kinds[surface] then
			kinds[surface][kind] = true
			byKind[surface .. ":" .. kind] = frame
		end
	end
	return ran
end
T.SkinHookValue = function(surface, ...)
	local ran, v = hookValue(surface, ...)
	if ran then fired[surface] = true end
	return ran, v
end
Polestar.Set("behavior.autoAccept", false)
Polestar.Set("ui.launcher", true)
-- Up next on and open, for its rows (guideUpRow) and their height (guideSpace "upRow"): folded, nothing asks a gap.
Polestar.Set("ui.upcoming", 2)
Polestar.Set("ui.upcomingOpen", true)
E.SetGuide("test/class/call-of-water"); stub.advance(3)
-- The skin, chosen with the window on screen.
Polestar.Set("ui.skin", "moonlit")
stub.advance(0.5)
-- The heads-up card on the window; the toasts.
local CT = Polestar.UI.ClassToast
CT.ShowCard({ head = "LEVEL 21 · SHAMAN", title = "Call of Water", act = { label = "Go", run = function() end } })
Polestar.Rares.Toast.Show({ kind = "rare", name = "Mother Fang", map = 1413, x = 50, y = 50 })
Polestar.Nav.alerts.ShowSample()
-- The dungeon tracker on its sample run: its parts offered to trackerPlace.
Polestar.UI.DungeonTracker.ShowSample()
-- A step pin and a map mark, by the pins' own code (as the map layers draw theirs).
local P = Polestar.Pins
local stepPin, markPin = CreateFrame("Frame", nil, UIParent), CreateFrame("Frame", nil, UIParent)
P.BuildLook(stepPin)
P.BuildLook(markPin)
P.ApplyLook(stepPin, { text = "3" }, 16)
P.ApplyLook(markPin, { icon = "map:quest" }, 16)
-- The window's tab strip, and its menu opened and closed.
GF.RenderTabs()
GF.OpenMenu(T.GuideParts().nav.Menu)
Polestar.Widgets.HideMenu()
stub.advance(0.5)
-- While you're here with a row (guideHere) and a route of two legs for the Journey's rows (guideJourney): the two
-- parts that also write or lay themselves out between two layouts of the window.
local hereList, getRoute, travel = E.GetWhileHereList, Polestar.Nav.GetRoute, Polestar.Nav.travel
local active, progress = travel.Active, travel.Progress
E.GetWhileHereList = function()
	return { { step = 3, index = 1, t = "use", here = "work", text = "Fill the Empty Brown Waterskin", status = "active",
		map = 1413, x = 0.443, y = 0.768, yards = 40 } }
end
Polestar.Fire("WHILE_HERE_CHANGED")
local route = {
	{ kind = "walk", label = "Walk to the pier", seconds = 30, rest = 60, yards = 200,
		from = { c = 1, wx = 0, wy = 0 }, to = { c = 1, wx = 200, wy = 0 } },
	{ kind = "boat", label = "Take the boat", rideLabel = "Riding", seconds = 60, wait = 30, ride = 30, rest = 0, yards = 1000,
		transport = { id = "b1" }, side = "a", from = { c = 1, wx = 200, wy = 0 }, to = { c = 0, wx = -200, wy = 0 } },
}
Polestar.Nav.GetRoute = function() return route, 1 end
travel.Active, travel.Progress = function() return true end, function() return 25, 180 end
Polestar.Fire("ROUTE_CHANGED", route)
stub.advance(1)
GF.Render(); GF.Layout()
stub.advance(0.5)
-- (and back, for what follows)
E.GetWhileHereList, Polestar.Nav.GetRoute, travel.Active, travel.Progress = hereList, getRoute, active, progress
Polestar.Fire("WHILE_HERE_CHANGED"); Polestar.Fire("ROUTE_CHANGED")
stub.advance(0.5)
-- The skin's pieces (its own store on each frame: kit.store), seen while it is in use.
local kit = T.SkinKit
local function own(frame, key) return frame and kit.store(frame)[key] or nil end
local parts = T.GuideParts()
local pieces = {
	title = own(parts.nav, "moon"), progress = own(parts.foot, "done"), rule = own(parts.body, "rule"),
	arrow = own(Polestar.Nav.arrow.dial, "glow:moon"), headsup = own(byKind["card:headsup"], "moon"), classcard = own(byKind["card:classcard"], "moon"),
	rare = own(PolestarRareToast, "moon"), transport = own(PolestarAlert, "moon"), item = own(PolestarQuestItemButton, "moon"),
	target = own(PolestarTargetButton, "moon"), launcher = own(PolestarLauncher, "moon"),
}
local bars = 0
for _, r in ipairs(GF.rows) do
	local b = own(r, "bar")
	if b and b:IsShown() then bars = bars + 1 end
end
local shadowed = stepPin.text.shadowColor ~= nil
local shown, missing = {}, {}
for k, t in pairs(pieces) do
	if t then shown[k] = t:IsShown() else missing[#missing + 1] = k end
end
-- A profession guide (Tailoring 87: its materials' rows and its skill meter, UI/GuideFrameKindCraft.lua), by the
-- guide kinds' own regions.
Polestar.RegisterGuide({ id = "test/craft", pack = "test", title = "Tailoring 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Tailoring", skillLine = 197, from = 75, to = 150 } },
	steps = {
		{ title = "Get Wool Cloth", section = 1, goals = {
			{ t = "collect", item = 2592, itemName = "Wool Cloth", count = 288, gather = { min = 15, max = 30 } },
			{ t = "auction", item = 2592, itemName = "Wool Cloth", count = 288 } } },
		{ title = "Woolen Cape to 100", section = 1, goals = { { t = "craft", spell = 2402, spellName = "Woolen Cape", item = 2584, itemName = "Woolen Cape",
			skillLine = 197, untilSkill = 100, yellow = 80, grey = 115, reagents = { { item = 2592, itemName = "Wool Cloth", count = 3 } } } } },
	} })
Polestar.Compat.GetSkillRank = function(line) if line == 197 or line == "Tailoring" then return 87, 150 end return nil end
stub.world.items[2592] = 9
E.SetGuide("test/craft"); stub.advance(1)
-- The craft step's shopping list, opened (its materials' rows).
E.Goto(2); stub.advance(0.5)
GF.Render(); GF.Layout()
local shopping = GF.RegionFrame("shopping")
if shopping and not shopping.psOpen then
	shopping.Head:GetScript("OnClick")(shopping.Head)
	stub.advance(0.5)
	GF.Render(); GF.Layout()
end
for k, key in pairs({ kindRow = "guideKindRow", meter = "guideMeter" }) do
	local t = own(handed[key], "moon")
	pieces[k] = t
	if t then shown[k] = t:IsShown() else missing[#missing + 1] = k end
end
table.sort(missing)
-- A profession guide in the window (its kind's regions, UI/GuideFrameKindCraft.lua): the skill meter and the
-- materials' rows are painted through guideMeter and guideKindRow.
Polestar.RegisterGuide({ id = "test/craft", pack = "test", title = "Tailoring 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	sections = { { skill = "Tailoring", skillLine = 197, from = 75, to = 150 } },
	steps = {
		{ title = "Get Wool Cloth", section = 1, goals = {
			{ t = "collect", item = 2592, itemName = "Wool Cloth", count = 288, gather = { min = 15, max = 30 } },
			{ t = "auction", item = 2592, itemName = "Wool Cloth", count = 288 } } },
		{ title = "Woolen Cape to 100", section = 1, goals = { { t = "craft", spell = 2402, spellName = "Woolen Cape", item = 2584, itemName = "Woolen Cape",
			skillLine = 197, untilSkill = 100, yellow = 80, grey = 115, reagents = { { item = 2592, itemName = "Wool Cloth", count = 3 } } } } },
	} })
Polestar.Compat.GetSkillRank = function(line) if line == 197 or line == "Tailoring" then return 87, 150 end return nil end
w.items[2592] = 9
E.SetGuide("test/craft"); stub.advance(1)
GF.Render(); GF.Layout()
-- Polestar's own look again: every piece goes.
Polestar.Set("ui.skin", "polestar")
stub.advance(0.5)
local after = {}
for k, t in pairs(pieces) do after[k] = t:IsShown() end
local ran = {}
for name in pairs(fired) do ran[#ran + 1] = name end
table.sort(ran)
local kindLists = {}
for surface, set in pairs(kinds) do
	local list = {}
	for k in pairs(set) do list[#list + 1] = k end
	table.sort(list)
	kindLists[surface] = table.concat(list, ",")
end
emit({ ran = table.concat(ran, ","), hooks = table.concat(T.SkinSurfaces().hooks, ","), kinds = kindLists, shown = shown,
	missing = table.concat(missing, ","), after = after, bars = bars, shadowed = shadowed })"##,
		]
		.join("\n"),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["ran"], out["hooks"], "every hook of the API ran on its surface");
	let has = |surface: &str, kinds: &[&str]| {
		let seen: Vec<&str> = out["kinds"][surface].as_str().unwrap_or("").split(',').collect();
		for k in kinds {
			assert!(seen.contains(k), "{surface}: {k} not among {seen:?}");
		}
	};
	has("card", &["headsup", "classcard"]);
	has("toast", &["rare", "transport"]);
	has("actionButton", &["item", "hearth", "target", "rare", "bag", "launcher"]);
	has("pin", &["pin", "mark"]);
	assert_eq!(out["missing"], "", "every surface got its piece");
	for (k, v) in out["shown"].as_object().unwrap() {
		assert_eq!(v, &json!(true), "{k}: the skin's piece shows while it is in use");
	}
	assert!(out["bars"].as_u64().unwrap() >= 1, "the current goal's row has its bar");
	assert_eq!(out["shadowed"], true, "the step pin's number has its shadow");
	for (k, v) in out["after"].as_object().unwrap() {
		assert_eq!(v, &json!(false), "{k}: gone with Polestar's own look");
	}
}

// Installed skin addons (## X-Polestar-Skin): listed whether loaded or not. One that loads on demand loads at login
// when the saved skin is its own, when the player picks one of its skins, and when the settings list the skins;
// one the client will not load is listed with the client's reason and never loaded. The client gives an addon that
// loads on demand, before it loads, as not loadable with reason DEMAND_LOADED (DEP_DEMAND_LOADED when one it depends
// on loads on demand): that is no reason it cannot load (the 0.4.0 preview listed none of the bundled skins).
#[test]
fn installed_skin_addons_are_listed_and_load_on_demand_when_saved_picked_or_listed() {
	let out = emitted(&RunAddon {
		before: r##"
stub.addons = {
	{ name = "Polestar" },
	{ name = "Test_Ember", title = "Ember", reason = "DEMAND_LOADED" },
	{ name = "Test_Glass", title = "Glass", notes = "A glass skin.", reason = "DEMAND_LOADED" },
	{ name = "Test_Mist", title = "Mist", reason = "DEP_DEMAND_LOADED" },
	{ name = "Test_Off", title = "Off", reason = "DISABLED" },
	{ name = "Test_Plain", title = "Plain" },
}
stub.addonMeta["Test_Ember"] = { ["X-Polestar-Skin"] = "ember, ember-dark" }
stub.addonMeta["Test_Glass"] = { ["X-Polestar-Skin"] = "glass" }
stub.addonMeta["Test_Mist"] = { ["X-Polestar-Skin"] = "mist" }
stub.addonMeta["Test_Off"] = { ["X-Polestar-Skin"] = "off" }
-- What each addon registers when the client loads it.
fakeSkins = {
	Test_Ember = function()
		Polestar.Theme.RegisterSkin("ember", { api = 2, name = "Ember", addon = "Test_Ember", base = "hearth" })
		Polestar.Theme.RegisterSkin("ember-dark", { api = 2, name = "Ember, dark", addon = "Test_Ember", base = "hearth", tokens = { bg = "#100804" } })
	end,
	Test_Glass = function() Polestar.Theme.RegisterSkin("glass", { api = 2, name = "Glass", addon = "Test_Glass", base = "halo" }) end,
	Test_Mist = function() Polestar.Theme.RegisterSkin("mist", { api = 2, name = "Mist", addon = "Test_Mist", base = "polestar" }) end,
}
loads = {}
local load = C_AddOns.LoadAddOn
function C_AddOns.LoadAddOn(name)
	local fn = fakeSkins[name]
	if fn and not stub.addonsLoaded[name] then
		loads[#loads + 1] = name
		stub.addonsLoaded[name] = true
		fn()
		return true, nil
	end
	return load(name)
end"##
			.into(),
		addons: vec![Addon::files("Polestar", FILES)],
		// The world (the player's race, class, zone...): the login handlers before the Skin API's need it.
		stubs: vec!["stub_world.lua"],
		saved: vec![("Polestar".into(), r##"PolestarDB = { schema = 1, settings = { ui = { skin = "ember" } } }"##.into())],
		login: true,
		script: r##"
local T = Polestar.Theme
local out = { login = { T.SkinId(), table.concat(loads, ",") } }
local list = {}
for _, rec in ipairs(T.InstalledSkins()) do list[#list + 1] = { rec.addon, table.concat(rec.ids, ","), rec.loaded, rec.reason or false } end
out.installed = list
-- Picked: its addon loads, and the pick shows.
Polestar.Set("ui.skin", "glass")
out.picked = { T.SkinId(), T.SkinKey(), table.concat(loads, ",") }
-- Listed: the rest load, so every skin is in the picker; the one that cannot load is not.
local values = {}
for _, c in ipairs(T.SkinChoices()) do values[#values + 1] = c.value end
out.choices = table.concat(values, ",")
out.loads = table.concat(loads, ",")
out.off = { T.LoadSkinAddon("off") }
out.nobody = { T.LoadSkinAddon("nobody") }
out.again = { T.LoadSkinAddon("glass") }
emit(out)"##
			.into(),
	})
	.remove(0);
	assert_eq!(out["login"], json!(["ember", "Test_Ember"]), "the saved skin's addon loaded at login, and the choice shows");
	assert_eq!(
		out["installed"],
		json!([["Test_Ember", "ember,ember-dark", true, false], ["Test_Glass", "glass", false, false], ["Test_Mist", "mist", false, false], ["Test_Off", "off", false, "DISABLED"]]),
		"every addon that declares skins, loaded or not; an addon without the line is not one"
	);
	assert_eq!(out["picked"], json!(["glass", "halo", "Test_Ember,Test_Glass"]));
	assert_eq!(out["choices"], "polestar,halo,hearth,forever,blizzard,classic,ember,ember-dark,glass,mist");
	assert_eq!(out["loads"], "Test_Ember,Test_Glass,Test_Mist", "each loaded once");
	assert_eq!(out["off"], json!([false, "DISABLED"]));
	assert_eq!(out["nobody"], json!([false, "no installed addon declares it (## X-Polestar-Skin)"]));
	assert_eq!(out["again"], json!([true]), "registered already");
}

// A skin the player chose (saved) that its addon registers with a spec Polestar refuses: one chat line, naming the
// skin, its addon and the reason, so it reaches the skin's author; nothing for a refused skin the player did not
// choose, and nothing twice.
#[test]
fn a_chosen_skin_that_is_refused_says_so_once_naming_its_addon() {
	let out = run_full(
		r##"
		local ok, why = T.RegisterSkin("brass", { name = "Brass", addon = "Test_Brass", tokens = { bgg = "#000000" } })
		T.RegisterSkin("brass", { name = "Brass", addon = "Test_Brass", tokens = { bgg = "#000000" } })
		T.RegisterSkin("other", { name = "Other", addon = "Test_Other", tokens = { bgg = "#000000" } })
		local brass, other, line = 0, 0, false
		for _, m in ipairs(stub.messages) do
			if m:find("Test_Brass", 1, true) then brass = brass + 1; line = m end
			if m:find("Test_Other", 1, true) then other = other + 1 end
		end
		emit({ ok = ok, why = why, brass = brass, other = other, line = line, id = T.SkinId() })"##,
		false,
		r##"PolestarDB = { schema = 1, settings = { ui = { skin = "brass" } } }"##,
	);
	assert_eq!(out["ok"], false);
	assert_eq!((out["brass"].clone(), out["other"].clone()), (json!(1), json!(0)), "once, and only for the chosen skin");
	let line = out["line"].as_str().unwrap();
	assert!(line.contains("brass") && line.contains("unknown token \"bgg\""), "{line}");
	assert_eq!(out["id"], "polestar", "Polestar's own look stands in");
}

// The game looks draw their art through Theme.TintArt: a skin's artTint (tint, brightness, desaturation) lies over
// every piece while that skin is in use and is drawn from a game look; otherwise each piece is drawn as given.
#[test]
fn a_skin_s_art_tint_lies_over_the_game_looks_art_drawn_through_tint_art_and_goes_with_it() {
	let out = run(r##"
		local t = CreateFrame("Frame"):CreateTexture()
		local function rgb() local r, g, b, a = t:GetVertexColor() return { hexOf({ r, g, b }), math.floor(a * 100 + 0.5) } end
		T.TintArt(t, 1, 0.82, 0, 0.9)
		local out = { plain = rgb(), plainMark = t.psArtTinted or false }
		T.RegisterSkin("dim", { name = "Dim", addon = "Test", base = "forever", artTint = { tint = { 0.5, 0.5, 1 }, brightness = -0.5 } })
		T.RegisterSkin("flat", { name = "Flat", addon = "Test", base = "polestar", artTint = { tint = { 0.5, 0.5, 1 } } })
		Polestar.Set("ui.skin", "dim")
		T.TintArt(t, 1, 0.82, 0, 0.9)
		out.dim, out.dimMark = rgb(), t.psArtTinted or false
		T.TintArt(t)
		out.white = rgb()
		Polestar.Set("ui.skin", "flat")
		T.TintArt(t, 1, 0.82, 0, 0.9)
		out.flat, out.flatMark = rgb(), t.psArtTinted or false
		emit(out)"##);
	assert_eq!(out["plain"], json!(["ffd100", 90]), "no skin: as given");
	assert_eq!(out["plainMark"], false);
	assert_eq!(out["dim"], json!(["403400", 90]), "tinted and darkened: 1 x 0.5 x 0.5, 0.82 x 0.5 x 0.5, 0");
	assert_eq!(out["dimMark"], true);
	assert_eq!(out["white"], json!(["404080", 100]), "white art takes the tint itself");
	assert_eq!(out["flat"], json!(["ffd100", 90]), "a skin on the house style has no game art to tint");
	assert_eq!(out["flatMark"], false);
}

// The guide window on the fake Engine (tests/lua/stub_ui.lua) with the real Core + Theme + UI manifests.
const UI_FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

fn run_ui(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &UI_FILES)],
		script: format!(
			"uistub.install()\nstub.login()\nPolestar.UI.LoadOptions()\nlocal GF = Polestar.UI.GuideFrame\nlocal F = PolestarGuideFrame\nlocal TABS = {{ {{ uistub.elwynn, 3 }}, {{ uistub.tailoring, 2 }}, {{ uistub.stormwindRep, 2 }} }}\nlocal function firstRow()\n\tfor _, r in ipairs(GF.rows) do if r:IsShown() and r.psGoal then return r end end\nend\n{script}"
		),
		..Default::default()
	})
	.remove(0)
}

fn n(v: &Value) -> f64 {
	v.as_f64().unwrap_or_else(|| panic!("not a number: {v}"))
}

// Skin API 2's guide window hooks: a skin dresses each goal row once painted (guideRow), takes room of its own
// under the window's parts (guideLayout: the window grows by its answer), hears every render with the step on
// screen (guideRender), paints its own progress (guideProgress) and gives the heads-up card the frame to sit on
// (guideAnchor). Without the skin, nothing of it stays.
#[test]
fn a_registered_skin_s_guide_window_hooks_dress_rows_add_room_follow_renders_and_anchor_the_heads_up() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local seen = { rows = 0, renders = 0 }
		local cards
		local ok, why = T.RegisterSkin("dense", { name = "Dense", addon = "Test_Dense", base = "polestar",
			hooks = {
				guideRow = function(row, goal, info)
					seen.rows = seen.rows + 1
					row.psDense = goal.t .. (info.current and ":current" or "")
				end,
				guideLayout = function(parts, width, y)
					cards = cards or CreateFrame("Frame", nil, parts.window)
					cards:ClearAllPoints()
					cards:SetPoint("BOTTOMLEFT", parts.window, "TOPLEFT", 0, 0)
					cards:SetSize(width, 30)
					seen.layoutY = y
					return 20
				end,
				guideRender = function(view, parts) seen.renders = seen.renders + 1; seen.step = view and view.index or false; seen.parts = parts.window == F end,
				guideProgress = function(foot, frac) seen.frac = frac end,
				guideAnchor = function() return cards end,
			} })
		uistub.openTabs(TABS, 1)
		local before = math.floor(F:GetHeight() + 0.5)
		Polestar.Set("ui.skin", "dense")
		GF.Render()
		local after = math.floor(F:GetHeight() + 0.5)
		local r = firstRow()
		local CT = Polestar.UI.ClassToast
		CT.ShowCard({ head = "LEVEL 10", title = "Something ready", act = { label = "Go", run = function() end } })
		local _, rel = CT.frame:GetPoint(1)
		local onCards = rel == cards
		CT.Hide()
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		emit({ ok = ok, why = why or false, before = before, after = after, dense = r.psDense or false, rows = seen.rows > 0,
			renders = seen.renders > 0, step = seen.step, parts = seen.parts, frac = seen.frac ~= nil, layoutY = seen.layoutY ~= nil,
			onCards = onCards, back = math.floor(F:GetHeight() + 0.5), v = T.API_VERSION,
			caps = { T.HasCapability("surfaces.guideRow"), T.HasCapability("surfaces.guideLayout"), T.HasCapability("surfaces.guideRender"),
				T.HasCapability("surfaces.guideProgress"), T.HasCapability("surfaces.guideAnchor"), T.HasCapability("guideParts") } })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["v"], 2);
	assert_eq!(out["caps"], json!([true, true, true, true, true, true]));
	assert_eq!(
		(out["rows"].clone(), out["renders"].clone(), out["parts"].clone(), out["frac"].clone(), out["layoutY"].clone()),
		(json!(true), json!(true), json!(true), json!(true), json!(true)),
		"{out}"
	);
	assert!(out["dense"].as_str().unwrap_or("").len() > 1, "the row was dressed: {}", out["dense"]);
	assert_eq!(out["step"], 3, "the step on screen");
	assert_eq!(n(&out["after"]) - n(&out["before"]), 20.0, "the window grew by the skin's room");
	assert_eq!(out["onCards"], true, "the heads-up card sits on the skin's frame");
	assert_eq!(out["back"], out["before"], "back on the house skin, its own height");
}

// Skin API 2's guidePlace: each part about to be placed is offered to the skin with its height; one the skin claims
// (its answer true) leaves the window: the window is shorter by that part ("Then:" by its height, the card's tip
// with its gap) and the part stays where the skin put it. Claimed no more, the part goes back under its own frame
// and the window gets its height back; a skin that claims nothing changes nothing.
#[test]
fn a_part_a_skin_places_itself_leaves_the_guide_window_s_height_and_comes_back_when_no_skin_claims_it() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local P = GF.parts
		local mine = CreateFrame("Frame", nil, UIParent)
		mine:SetSize(240, 120)
		local claim, offered = {}, {}
		local ok, why = T.RegisterSkin("cards", { name = "Cards", addon = "Test_Cards", base = "polestar",
			hooks = {
				guidePlace = function(name, frame, width, height)
					offered[name] = { width = width, height = height }
					if not claim[name] then return false end
					frame:SetParent(mine)
					frame:ClearAllPoints()
					frame:SetPoint("TOPLEFT", mine, "TOPLEFT", 0, 0)
					return true
				end,
			} })
		uistub.openTabs(TABS, 1)
		local function h() return math.floor(F:GetHeight() + 0.5) end
		local house = h()
		local homes = { after = P.after:GetParent(), tip = P.tip:GetParent() }
		Polestar.Set("ui.skin", "cards")
		GF.Render()
		local hooked = h()
		local function offer(name)
			local o = offered[name]
			return o and o.width > 0 and o.height or false
		end
		local seen = { after = offer("after"), tip = offer("tip") }
		claim.after = true
		GF.Render()
		local _, rel = P.after:GetPoint(1)
		local noAfter = { h = h(), parent = P.after:GetParent() == mine, rel = rel == mine, shown = P.after:IsShown() }
		claim.tip = true
		GF.Render()
		local noTip = { h = h(), parent = P.tip:GetParent() == mine }
		claim.after, claim.tip = nil, nil
		GF.Render()
		local back = { h = h(), after = P.after:GetParent() == homes.after, tip = P.tip:GetParent() == homes.tip }
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		emit({ ok = ok, why = why or false, house = house, hooked = hooked, seen = seen, noAfter = noAfter, noTip = noTip,
			back = back, off = h() })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["hooked"], out["house"], "a skin that claims nothing leaves the layout as it was");
	let offered = |part: &str| out["seen"][part].as_f64().filter(|h| *h > 0.0);
	let (Some(after), Some(tip)) = (offered("after"), offered("tip")) else {
		panic!("both parts are offered to the skin with their height: {}", out["seen"]);
	};
	let lost = n(&out["hooked"]) - n(&out["noAfter"]["h"]);
	assert!((lost - after).abs() <= 1.0, "\"Then:\" claimed: the window is {lost} shorter, the part is {after} high");
	assert_eq!(
		(out["noAfter"]["parent"].clone(), out["noAfter"]["rel"].clone(), out["noAfter"]["shown"].clone()),
		(json!(true), json!(true), json!(true)),
		"the claimed part stays where the skin put it"
	);
	let lost = n(&out["noAfter"]["h"]) - n(&out["noTip"]["h"]);
	assert!((lost - (tip + 2.0)).abs() <= 1.0, "the tip claimed: the window is {lost} shorter, the tip is {tip} high with its 2 of gap");
	assert_eq!(out["noTip"]["parent"], true);
	assert_eq!(out["back"], json!({ "h": out["house"].clone(), "after": true, "tip": true }), "claimed no more: back under its own frame, the window its height again");
	assert_eq!(out["off"], out["house"], "Polestar's own look: the house layout");
}

// Skin API 2's guideTakes: each goal of the step about to be listed is offered to the skin; one it takes (its answer
// true) leaves the window's rows for a card of the skin's own, the other goals stay. Taken no more (Polestar's own
// look), the goal is a row again.
#[test]
fn a_goal_a_skin_takes_leaves_the_guide_window_s_rows_and_comes_back_without_the_skin() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local offered = {}
		local ok, why = T.RegisterSkin("taker", { name = "Taker", addon = "Test_Taker", base = "polestar",
			hooks = {
				guideTakes = function(goal)
					offered[goal.t] = true
					return goal.t == "collect"
				end,
			} })
		uistub.openTabs(TABS, 1)
		local function rows()
			local kinds = {}
			for _, r in ipairs(GF.rows) do
				if r:IsShown() and r.psGoal then kinds[#kinds + 1] = r.psGoal.t end
			end
			table.sort(kinds)
			return table.concat(kinds, ",")
		end
		local house = rows()
		Polestar.Set("ui.skin", "taker")
		GF.Render()
		local taken = rows()
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		emit({ ok = ok, why = why or false, house = house, taken = taken, back = rows(), kill = offered.kill or false,
			collect = offered.collect or false, cap = T.HasCapability("surfaces.guideTakes") })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["cap"], true, "the capability says the hook is there");
	assert!(out["house"].as_str().unwrap_or("").contains("collect"), "the house lists the collect goal: {out}");
	assert_eq!((out["kill"].clone(), out["collect"].clone()), (json!(true), json!(true)), "each goal is offered: {out}");
	assert!(!out["taken"].as_str().unwrap_or("").contains("collect"), "the taken goal leaves the rows: {out}");
	assert!(out["taken"].as_str().unwrap_or("").contains("kill"), "the other goals stay: {out}");
	assert_eq!(out["back"], out["house"], "without the skin, the goal is a row again");
}

// Skin API 2's guidePerson: the step's header, laid out, is handed to the skin with its text's room and Polestar's
// height; a number back is its height (the window grows by the difference). Without the skin, the house height.
#[test]
fn a_skin_sets_the_step_header_s_height_for_the_step_being_drawn() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local P = GF.parts
		local seen = {}
		local ok, why = T.RegisterSkin("header", { name = "Header", addon = "Test_Header", base = "polestar",
			hooks = {
				guidePerson = function(person, width, h)
					seen[#seen + 1] = { mine = person == P.person, width = width > 0, h = h }
					return h + 20
				end,
			} })
		uistub.openTabs(TABS, 1)
		local function hs() return { person = math.floor(P.person:GetHeight() + 0.5), window = math.floor(F:GetHeight() + 0.5) } end
		local house = hs()
		Polestar.Set("ui.skin", "header")
		GF.Render()
		local skinned = hs()
		local last = seen[#seen] or {}
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		emit({ ok = ok, why = why or false, house = house, skinned = skinned, back = hs(), mine = last.mine or false,
			width = last.width or false, h = last.h or false, cap = T.HasCapability("surfaces.guidePerson") })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["cap"], true);
	assert_eq!((out["mine"].clone(), out["width"].clone()), (json!(true), json!(true)), "handed the header and its room: {out}");
	assert_eq!(out["h"], out["house"]["person"], "with Polestar's height: {out}");
	assert_eq!(n(&out["skinned"]["person"]) - n(&out["house"]["person"]), 20.0, "the header takes the skin's height: {out}");
	assert_eq!(n(&out["skinned"]["window"]) - n(&out["house"]["window"]), 20.0, "the window grows by as much: {out}");
	assert_eq!(out["back"], out["house"], "without the skin, the house height");
}

// Skin API 2's guideInset: the step's card and Up next start as far in from the window's left edge as the skin says,
// each narrower by as much (a rail of the skin's own down the left). Without the skin, at the edge as before.
#[test]
fn a_skin_sets_the_step_s_card_and_up_next_in_from_the_window_s_left_edge() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local P = GF.parts
		local asked = {}
		local ok, why = T.RegisterSkin("rail", { name = "Rail", addon = "Test_Rail", base = "polestar",
			hooks = {
				guideInset = function(name)
					asked[name] = true
					return (name == "card" and 20) or (name == "upnext" and 10) or nil
				end,
			} })
		Polestar.Set("ui.upcoming", 3)
		uistub.openTabs(TABS, 1)
		stub.advance(1)
		local function at(f)
			local _, _, _, x = f:GetPoint(1)
			local w = f:GetWidth()
			if f:GetNumPoints() > 1 then w = F:GetWidth() - (x or 0) end
			return { w = math.floor(w + 0.5), x = math.floor((x or 0) + 0.5) }
		end
		local function snap() return { card = at(P.card), up = at(P.upnext), goals = math.floor(P.goals.Child:GetWidth() + 0.5) } end
		local house = snap()
		local shown = P.upnext:IsShown()
		Polestar.Set("ui.skin", "rail")
		GF.Render()
		stub.advance(1)
		local skinned = snap()
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		stub.advance(1)
		emit({ ok = ok, why = why or false, house = house, skinned = skinned, back = snap(), shown = shown,
			card = asked.card or false, upnext = asked.upnext or false, cap = T.HasCapability("surfaces.guideInset") })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["cap"], true);
	assert_eq!(out["shown"], true, "Up next is on screen: {out}");
	assert_eq!((out["card"].clone(), out["upnext"].clone()), (json!(true), json!(true)), "asked for both parts: {out}");
	let (h, s) = (&out["house"], &out["skinned"]);
	assert_eq!(n(&s["card"]["x"]) - n(&h["card"]["x"]), 20.0, "the card moves in by its inset: {out}");
	assert_eq!(n(&h["card"]["w"]) - n(&s["card"]["w"]), 20.0, "the card narrows by its inset: {out}");
	assert_eq!(n(&h["goals"]) - n(&s["goals"]), 20.0, "its goals with it: {out}");
	assert_eq!(n(&s["up"]["x"]) - n(&h["up"]["x"]), 10.0, "Up next moves in by its inset: {out}");
	assert_eq!(n(&h["up"]["w"]) - n(&s["up"]["w"]), 10.0, "Up next narrows by its inset: {out}");
	assert_eq!(out["back"], out["house"], "without the skin, at the edge as before");
}

// Skin API 2's guideUpRow: each Up next row, once painted, is handed to the skin with the step it shows and that
// step's number, at every render; the skin's touch on it goes with the skin, since Polestar paints the row again.
#[test]
fn a_skin_hears_each_up_next_row_with_its_step_and_its_touch_goes_with_it() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local seen = {}
		local ok, why = T.RegisterSkin("uprow", { name = "Up row", addon = "Test_UpRow", base = "polestar",
			hooks = {
				guideUpRow = function(row, v, i)
					seen[#seen + 1] = { i = i, step = type(v) == "table" and v.title or false, mine = row.psIndex == i }
					row.Text:SetText("#" .. i)
				end,
			} })
		Polestar.Set("ui.upcoming", 3)
		Polestar.Set("ui.upcomingOpen", true)
		uistub.openTabs(TABS, 1)
		local function texts()
			local out = {}
			for _, r in ipairs(GF.upRows) do if r:IsShown() then out[#out + 1] = r.Text:GetText() end end
			return out
		end
		local house = texts()
		Polestar.Set("ui.skin", "uprow")
		GF.Render()
		local skinned = texts()
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		emit({ ok = ok, why = why or false, house = house, skinned = skinned, back = texts(), seen = seen,
			cap = T.HasCapability("surfaces.guideUpRow") })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["cap"], true);
	let house = out["house"].as_array().cloned().unwrap_or_default();
	assert!(!house.is_empty(), "Up next lists steps: {out}");
	let seen = out["seen"].as_array().cloned().unwrap_or_default();
	assert!(seen.len() >= house.len(), "every row is handed over: {out}");
	assert!(seen.iter().all(|s| s["mine"] == json!(true) && s["step"].is_string()), "each with its step and number: {out}");
	assert_eq!(out["skinned"][0], json!(format!("#{}", seen[0]["i"])), "the skin's touch is on the row: {out}");
	assert_eq!(out["back"], out["house"], "without the skin, Polestar's rows");
}

// Skin API 2's guideShows: the window asks the skin whether a part shows its way, with Polestar's own choice as the
// default. A skin answering against the default keeps the tip in compact mode, keeps the step's finished goals in
// place as rows (no "N done" line), drops Up next's heading with its rows shown though Up next is folded, and keeps
// the goals area whole past the window's cap (the window grows instead). A skin answering the default changes
// nothing; without the skin, all of it is as it was.
#[test]
fn a_skin_answers_which_parts_the_guide_window_shows_against_the_default_and_the_default_changes_nothing() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local P = GF.parts
		local asked, flip = {}, false
		local ok, why = T.RegisterSkin("shows", { name = "Shows", addon = "Test_Shows", base = "polestar",
			hooks = {
				guideShows = function(name, default)
					asked[name] = type(default)
					if flip then return not default end
					return default
				end,
			} })
		Polestar.Set("ui.upcoming", 3)
		Polestar.Set("ui.upcomingOpen", false)
		uistub.openTabs(TABS, 1)
		stub.advance(1)
		local function snap()
			local doneLine, doneRows = false, 0
			for i = 1, GF.area.n do
				local f = GF.area.items[i]
				if f.psLine and f.psKey == "done" and f:IsShown() then doneLine = true end
				if not f.psLine and f.psGoal and f.psGoal.status == "done" and f:IsShown() then doneRows = doneRows + 1 end
			end
			local upRows = 0
			for _, r in ipairs(GF.upRows) do if r:IsShown() then upRows = upRows + 1 end end
			return { doneLine = doneLine, doneRows = doneRows, head = P.upnext.Toggle:IsShown(), upRows = upRows }
		end
		local function tipIn(compactOn)
			Polestar.Set("ui.compact", compactOn)
			GF.Render()
			stub.advance(0.5)
			local shown = P.tip:IsShown()
			Polestar.Set("ui.compact", false)
			GF.Render()
			stub.advance(0.5)
			return shown
		end
		-- Under a low cap: whether the goals area scrolls (the house's), else the goals show whole and the whole body
		-- scrolls inside the cap (#3007); the window never passes it.
		local function tall()
			Polestar.Set("ui.maxHeight", 0.3)
			GF.Render()
			stub.advance(0.5)
			local r = { goals = P.goals.psOver or false, body = GF.parts.view.psOver or false,
				within = F:GetHeight() <= GF.CapHeight() - Polestar.UI.ClassToast.Reserved() + 0.5 }
			Polestar.Set("ui.maxHeight", 0.5)
			GF.Render()
			stub.advance(0.5)
			return r
		end
		local house = snap()
		house.tipCompact, house.tip, house.capped = tipIn(true), tipIn(false), tall()
		Polestar.Set("ui.skin", "shows")
		GF.Render()
		stub.advance(0.5)
		local same = snap()
		same.tipCompact, same.tip, same.capped = tipIn(true), tipIn(false), tall()
		flip = true
		GF.Render()
		stub.advance(0.5)
		local flipped = snap()
		flipped.tipCompact, flipped.capped = tipIn(true), tall()
		Polestar.Set("ui.showNotes", false)
		flipped.notesOff = tipIn(true)
		Polestar.Set("ui.showNotes", true)
		flip = false
		Polestar.Set("ui.skin", "polestar")
		GF.Render()
		stub.advance(0.5)
		local back = snap()
		back.tipCompact, back.tip, back.capped = tipIn(true), tipIn(false), tall()
		emit({ ok = ok, why = why or false, house = house, same = same, flipped = flipped, back = back, asked = asked,
			cap = T.HasCapability("surfaces.guideShows") })"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["cap"], true);
	for name in ["tip", "done", "upnextHead", "goalScroll"] {
		assert_eq!(out["asked"][name], "boolean", "asked for {name} with a boolean default: {out}");
	}
	let h = &out["house"];
	assert_eq!(
		(h["tipCompact"].clone(), h["tip"].clone(), h["doneLine"].clone(), h["doneRows"].clone(), h["head"].clone(), h["upRows"].clone()),
		(json!(false), json!(true), json!(true), json!(0), json!(true), json!(0)),
		"the house: no tip in compact mode, done goals folded into a line, Up next folded under its heading: {out}"
	);
	assert_eq!(out["same"], out["house"], "a skin answering the default changes nothing: {out}");
	let f = &out["flipped"];
	assert_eq!(f["tipCompact"], true, "the tip kept in compact mode: {out}");
	assert_eq!(f["notesOff"], false, "never with the player's tips off: {out}");
	// The step's done accept as a row (its done "Go to" names the header's own place: never a row).
	assert_eq!((f["doneLine"].clone(), f["doneRows"].clone()), (json!(false), json!(1)), "done goals kept in place as rows, no line: {out}");
	assert_eq!(f["head"], false, "Up next without its heading: {out}");
	assert!(f["upRows"].as_u64().unwrap_or(0) > 0, "its rows shown though Up next is folded: {out}");
	assert_eq!(h["capped"], json!({ "goals": true, "body": false, "within": true }), "the house: the goals area scrolls under the cap: {out}");
	assert_eq!(f["capped"]["goals"], false, "the goals area kept whole: {out}");
	assert_eq!(f["capped"]["within"], true, "the window still within the cap, its body scrolling: {out}");
	assert_eq!(out["back"], out["house"], "without the skin, as it was: {out}");
}

// The settings window's Theme page with its picker's cards as a player gets them: the arrow (Nav, with Maps) for
// their dials, the real Nav in place of the UI stub's, and the example skin. `showTheme()` opens the page on its
// Skin tab (where the skin and Variant cards are); `cards(key)`: a card row's cards by value (the scheme's on the Colour tab,
// the rest here; the Variant row has no key: its label).
const CARD_FILES: [&str; 5] = ["Core/Core.xml", "Theme/Theme.xml", "Nav/Nav.xml", "Maps/Maps.xml", "UI/UI.xml"];

fn run_cards(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &CARD_FILES), Addon::name("Polestar_Skin_Example")],
		script: format!(
			"uistub.install({{ noNav = true }})\nstub.login()\nPolestar.UI.LoadOptions()\nstub.strictFonts = true\nlocal T, UI, O, W = Polestar.Theme, Polestar.UI, Polestar.UI.Options, Polestar.Widgets\nlocal function hexOf(c) return string.format(\"%02x%02x%02x\", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5)) end\nlocal function showTheme() UI.ShowOptions(\"theme\"); O.Select(\"theme\", \"Skin\") end\nlocal function cards(key) local tab = key == \"ui.scheme\" and \"Colour\" or \"Skin\"; O.Select(\"theme\", tab); return O.Controls(\"theme\", tab)[key].psCardBy end\nlocal function drawCard(id, variant) local f = W.RowPanel(PolestarOptions); f:SetSize(200, 116); T.DrawSkinCard(f, id, variant); return f end\nlocal function drawScheme(id) local f = W.RowPanel(PolestarOptions); f:SetSize(200, 116); T.DrawSchemeCard(f, id); return f end\n{script}"
		),
		..Default::default()
	})
	.remove(0)
}

// Each skin's card is a miniature of its guide window, drawn by that skin's own painters, fonts and palette while
// Polestar's own look is in use: the band and the house's progress line on Polestar's own look, Halo's veil and Fira
// Sans, Hearth's slim line in its own art, the game's status bar on the game's looks, a skin from another addon in its
// font; the accent button in the skin's button paint (the accent fill outside the game's looks and Hearth, which draw
// their own primary); every string with its face and text (the client refuses a string's text before its font, and
// the cards stopped after their frame); each scheme's card is Polestar's own look in that scheme. The live look is
// left as it was.
#[test]
fn the_picker_s_cards_draw_each_skin_s_miniature_with_its_own_painters_whatever_skin_is_in_use() {
	let out = run_cards(
		r##"
		local arrow = hexOf({ Polestar.Nav.RGB("arrow") })
		showTheme()
		local function strings(frame, list)
			for _, r in ipairs({ frame:GetRegions() }) do
				if r:GetObjectType() == "FontString" and r:IsShown() then list[#list + 1] = (r:GetFont() and (r:GetText() or "") ~= "") and true or false end
			end
			for _, c in ipairs({ frame:GetChildren() }) do if c:IsShown() then strings(c, list) end end
			return list
		end
		local function card(art)
			local p = art.psSkinCard
			local bg, button = p.win.psSkin.bg, p.foot.Button
			local all, n = true, 0
			for _, ok in ipairs(strings(p.win, {})) do n = n + 1; all = all and ok end
			return { look = p.win.psSkin.skin, face = (p.person.Name:GetFont()):match("[^\\]+$"), band = p.sky:IsShown(),
				bar = p.foot.Status:IsShown(), ground = bg and bg:IsShown() and hexOf({ bg:GetVertexColor() }) or false,
				button = button.psSkin.skin, fill = button.psSkin.bg and hexOf({ button.psSkin.bg:GetVertexColor() }) or false,
				accent = hexOf({ T.Color("accent") }), text = all and n >= 4, label = button.Label:GetText() }
		end
		local out = {}
		for _, id in ipairs({ "polestar", "halo", "hearth", "forever", "blizzard", "classic", "moonlit" }) do out[id] = card(drawCard(id)) end
		for _, id in ipairs({ "dusk", "night", "graphite", "moonlit" }) do out["scheme " .. id] = card(drawScheme(id)) end
		out.live = { T.SkinId(), PolestarGuideFrame.psSkin.skin, (T.FontSpec("name")):match("[^\\]+$"), hexOf({ Polestar.Nav.RGB("arrow") }) == arrow }
		emit(out)"##,
	);
	let row = |k: &str| json!([out[k]["look"], out[k]["face"], out[k]["band"], out[k]["bar"], out[k]["button"], out[k]["text"]]);
	assert_eq!(row("polestar"), json!(["polestar", "FRIZQT__.TTF", true, false, "polestar", true]), "Polestar's own: the band, the progress line");
	assert_eq!(row("halo"), json!(["halo", "FiraSans-SemiBold.ttf", false, false, "halo", true]), "Halo: Fira Sans, no band");
	assert_eq!(row("hearth"), json!(["hearth", "FRIZQT__.TTF", false, false, "hearth", true]), "Hearth: its own window paint and slim line");
	for id in ["forever", "blizzard", "classic"] {
		assert_eq!(row(id), json!([id, "FRIZQT__.TTF", false, true, id, true]), "{id}: its own window paint, the game's status bar");
	}
	assert_eq!(row("moonlit"), json!(["moonlit/polestar", "FiraSans-SemiBold.ttf", true, false, "moonlit/polestar", true]), "a skin from another addon: its font");
	assert_eq!(out["polestar"]["fill"], out["polestar"]["accent"], "the house's accent button: the accent fill");
	assert_eq!(out["polestar"]["label"], "Accept");
	assert_eq!((out["polestar"]["ground"].clone(), out["moonlit"]["ground"].clone()), (json!("181d2d"), json!("12142a")), "each on its own ground");
	for (id, ground) in [("dusk", "181d2d"), ("night", "0a0d16"), ("graphite", "212325"), ("moonlit", "12142a")] {
		let k = format!("scheme {id}");
		assert_eq!((out[&k]["look"].clone(), out[&k]["ground"].clone()), (json!("polestar"), json!(ground)), "{k}: Polestar's own look in it");
	}
	assert_eq!(out["live"], json!(["polestar", "polestar", "FRIZQT__.TTF", true]), "the live skin, guide window, font and arrow untouched");
}

// A game look's card lays the look's ground and gold edge on the card, under the window: the client's frame art covers
// them, and where that art is not drawn the card still reads as the game's frame, not a plain black box. The house
// looks draw neither.
#[test]
fn a_game_look_s_card_keeps_its_ground_and_gold_edge_under_the_window_s_art() {
	let out = run_cards(
		r##"
		showTheme()
		local out = {}
		for _, id in ipairs({ "polestar", "halo", "hearth", "forever", "blizzard", "classic" }) do
			local p = drawCard(id).psSkinCard
			local edge = p.hintEdge[1]
			out[id] = { p.hint:IsShown(), p.hint:IsShown() and hexOf({ p.hint:GetVertexColor() }) or false,
				edge:IsShown() and hexOf({ edge:GetVertexColor() }) or false }
		end
		emit(out)"##,
	);
	for id in ["polestar", "halo", "hearth"] {
		assert_eq!(out[id], json!([false, false, false]), "{id}: no game frame to hint at");
	}
	for (id, ground) in [("forever", "000000"), ("blizzard", "000000"), ("classic", "171730")] {
		assert_eq!(out[id], json!([true, ground, "9a7a34"]), "{id}: its panel's ground under a gold edge");
	}
}

// A variant's card draws its skin in that variant, from the look the variant is drawn from (WoW Forever's paint and
// status bar); the skin's own card shows the variant in use and follows a new pick, the variant cards staying as
// they are.
#[test]
fn a_variant_s_card_draws_the_variant_and_the_skin_s_card_follows_the_variant_in_use() {
	let out = run_cards(
		r##"
		local ok, why = T.RegisterSkin("duo", { name = "Duo", addon = "Test_Duo", defaultVariant = "flat", variants = {
			{ id = "flat", name = "Flat", tokens = { accent = "#ff00ff" } },
			{ id = "forever", name = "On WoW Forever", base = "forever" },
		} })
		Polestar.Set("ui.skin", "duo")
		showTheme()
		local function look(art)
			local p = art.psSkinCard
			return { p.win.psSkin.skin, p.foot.Status:IsShown(), hexOf({ p.accent:GetVertexColor() }) }
		end
		local skinArt = drawCard("duo")
		local out = { ok = ok, why = why or false, flat = look(cards("Variant").flat.Art), forever = look(cards("Variant").forever.Art),
			skin = look(skinArt), live = { T.SkinVariant("duo"), T.SkinKey(), PolestarGuideFrame.psSkin.skin } }
		Polestar.Set("ui.skinVariants.duo", "forever")
		T.DrawSkinCard(skinArt, "duo")
		out.picked = { skin = look(skinArt), flat = look(cards("Variant").flat.Art), live = { T.SkinKey(), PolestarGuideFrame.psSkin.skin } }
		emit(out)"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["flat"], json!(["duo/polestar", false, "ff00ff"]), "the flat variant: Polestar's own look in its accent");
	assert_eq!(out["forever"], json!(["duo/forever", true, "ffd100"]), "the other: WoW Forever's paint and status bar");
	assert_eq!(out["skin"], out["flat"], "the skin's card: the variant in use");
	assert_eq!(out["live"], json!(["flat", "polestar", "duo/polestar"]), "the cards leave the live variant alone");
	assert_eq!(out["picked"]["skin"], out["forever"], "the skin's card follows the pick");
	assert_eq!(out["picked"]["flat"], out["flat"], "a variant's card stays that variant");
	assert_eq!(out["picked"]["live"], json!(["forever", "duo/forever"]));
}

// A skin from another addon paints its card with its own painters (the window, the tick boxes) while another skin
// is in use. A painter that raises there leaves that card in the base look's paint and the skin on (it is judged
// where it is in use: picked, it raises and Polestar's own look stands in).
#[test]
fn a_skin_s_own_painters_paint_its_card_and_one_that_raises_there_leaves_the_skin_on() {
	let out = run_cards(
		r##"
		local painted, raised = {}, 0
		local function mark(frame, base) base(frame); painted[frame] = true end
		local ok1, why1 = T.RegisterSkin("own", { name = "Own", addon = "Test_Own", base = "polestar", paint = { window = mark, checkbox = mark } })
		local ok2, why2 = T.RegisterSkin("boom", { name = "Boom", addon = "Test_Boom", base = "polestar",
			paint = { window = function() raised = raised + 1; error("boom") end } })
		showTheme()
		local own, boom = drawCard("own").psSkinCard, drawCard("boom").psSkinCard
		local out = { ok = { ok1, ok2, why1 or false, why2 or false },
			own = { own.win.psSkin.skin, painted[own.win] or false, painted[own.rows[1].Check] or false },
			boom = { boom.win.psSkin.skin, hexOf({ boom.win.psSkin.bg:GetVertexColor() }), raised > 0, T.SkinInfo("boom").failed or false },
			live = T.SkinId() }
		Polestar.Set("ui.skin", "boom")
		out.picked = { T.SkinId(), T.SkinInfo("boom").failed and true or false }
		emit(out)"##,
	);
	assert_eq!(out["ok"], json!([true, true, false, false]));
	assert_eq!(out["own"], json!(["own/polestar", true, true]), "its window and tick box painters ran on its card");
	assert_eq!(out["boom"], json!(["boom/polestar", "181d2d", true, false]), "the base paint on the card, the skin not failed");
	assert_eq!(out["live"], "polestar");
	assert_eq!(out["picked"], json!(["polestar", true]), "in use, its painter fails it");
}

// The picker's variant cards tell the variants apart at card size: a skin's own second accent and glow sit as dots
// beside the accent in the miniature's foot (Moonlit's two variants differ there and nowhere else on the card), also
// under the player's own accent, which the cards take once they show again (the accent is on the Colour tab; as in
// the client, the Skin tab's cards hear their tab show). A card whose palette only derives them (Polestar's own
// skins, a scheme) shows the accent alone.
#[test]
fn a_variant_s_card_shows_its_own_second_accent_and_glow_beside_the_accent() {
	let out = run_cards(
		r##"
		stub.cascadeVisibility = true
		Polestar.Set("ui.skin", "moonlit")
		showTheme()
		local function swatches(art)
			local p = art.psSkinCard
			local function shown(t) return t:IsShown() and hexOf({ t:GetVertexColor() }) or false end
			return { accent = shown(p.accent), accent2 = shown(p.accent2), glow = shown(p.glow) }
		end
		local function all()
			local variants = cards("Variant")
			return { full = swatches(variants.full.Art), new = swatches(variants.new.Art), halo = swatches(drawCard("halo")),
				polestar = swatches(drawCard("polestar")), forever = swatches(drawCard("forever")), scheme = swatches(drawScheme("moonlit")) }
		end
		local out = all()
		Polestar.Set("ui.accent", { 1, 0, 0 })
		local own = all()
		out.fullOwn, out.newOwn = own.full, own.new
		emit(out)"##,
	);
	assert_eq!(out["full"], json!({ "accent": "afc0ff", "accent2": "d8e0ff", "glow": "c8d4ff" }), "Full moon: silver");
	assert_eq!(out["new"], json!({ "accent": "afc0ff", "accent2": "7f9cff", "glow": "6f8dff" }), "New moon: blue");
	assert_eq!(out["fullOwn"], json!({ "accent": "ff0000", "accent2": "d8e0ff", "glow": "c8d4ff" }), "the player's accent, the variant's own swatches");
	assert_eq!(out["newOwn"], json!({ "accent": "ff0000", "accent2": "7f9cff", "glow": "6f8dff" }));
	for k in ["halo", "polestar", "forever", "scheme"] {
		assert_eq!((out[k]["accent2"].clone(), out[k]["glow"].clone()), (json!(false), json!(false)), "{k}: the accent alone");
	}
}

// The skins in the download (our skins' folder, Polestar_Skins) and the example skin, as the Theme
// page gets them.
fn run_all_cards(script: &str) -> Value {
	let addons = vec![Addon::files("Polestar", &CARD_FILES), Addon::name("Polestar_Skins"), Addon::name("Polestar_Skin_Example")];
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons,
		script: format!(
			"uistub.install({{ noNav = true }})\nstub.login()\nPolestar.UI.LoadOptions()\nstub.strictFonts = true\nlocal T, UI, O = Polestar.Theme, Polestar.UI, Polestar.UI.Options\nlocal function hexOf(c) return string.format(\"%02x%02x%02x\", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5)) end\nUI.ShowOptions(\"theme\"); O.Select(\"theme\", \"Skin\")\nlocal row = O.Controls(\"theme\", \"Skin\")[\"ui.skin\"]\nlocal more = O.Controls(\"theme\", \"Skin\")[\"More looks\"]\nlocal by = row.psCardBy\n{script}"
		),
		..Default::default()
	})
	.remove(0)
}

// Every installed look has its card, each a miniature drawn by that look's own painters (a skin addon's
// "<id>/<base>"). Polestar's own looks and the game's sit on the Skin row under their groups' headings, sharing the
// row, as many a line as fit at the picture's least width (2, then 3: a group of three keeps to one line); the skins
// from addons on More looks' smaller cards below it. Never past the row or over one another.
#[test]
fn the_skin_picker_shows_every_installed_look_in_its_group_on_a_grid_that_fits_the_row() {
	let out = run_all_cards(
		r##"
		local ids, mine = {}, {}
		for _, c in ipairs(T.SkinChoices()) do ids[#ids + 1] = c.value; if not c.addon or c.group then mine[c.value] = true end end
		local function rowOf(id) return mine[id] and row or more end
		local cards = {}
		for _, id in ipairs(ids) do
			local c = rowOf(id).psCardBy[id]
			local sw = c and c.Art.psSwatch
			cards[#cards + 1] = { id = id, shown = c ~= nil and c:IsShown(), swatch = sw ~= nil and sw.bg:IsShown() or false,
				name = c and c.Name:GetText() or false }
		end
		-- The headings shown, top to bottom.
		local function headsOf(r)
			local heads = {}
			for name, fs in pairs(r.psGroupBy or {}) do
				if fs:IsShown() then
					local _, _, _, _, y = fs:GetPoint(1)
					heads[#heads + 1] = { name, -y }
				end
			end
			table.sort(heads, function(a, b) return a[2] < b[2] end)
			for i, h in ipairs(heads) do heads[i] = h[1] end
			return heads
		end
		local function grid(r, width)
			r.psBelow(r, width, 0)
			local xs, n, right, overlap, rects, w = {}, 0, 0, false, {}, 0
			for _, id in ipairs(ids) do
				local c = rowOf(id) == r and r.psCardBy[id]
				if c then
					local _, _, _, x, y = c:GetPoint(1)
					if not xs[x] then xs[x], n = true, n + 1 end
					rects[#rects + 1] = { x, -y, x + c:GetWidth(), -y + c:GetHeight() }
					right = math.max(right, x + c:GetWidth())
					w = math.max(w, c:GetWidth())
				end
			end
			for i = 1, #rects do
				for j = i + 1, #rects do
					local a, b = rects[i], rects[j]
					if a[1] < b[3] and b[1] < a[3] and a[2] < b[4] and b[2] < a[4] then overlap = true end
				end
			end
			return { cols = n, fits = right <= (r.psInset or 12) + width + 0.5, overlap = overlap, w = w }
		end
		local main, small = {}, {}
		for _, width in ipairs({ 560, 720, 980 }) do main[#main + 1] = grid(row, width); small[#small + 1] = grid(more, width) end
		emit({ count = #ids, cards = cards, heads = headsOf(row), moreHeads = #headsOf(more), main = main, small = small })"##,
	);
	assert_eq!(out["count"], 22, "the 9 Polestar looks, 9 Class looks, 3 Game looks, and the example");
	for c in out["cards"].as_array().unwrap() {
		let id = c["id"].as_str().unwrap();
		assert_eq!(c["shown"], true, "{id}: its card");
		assert_eq!(c["swatch"], true, "{id}: drawn as a native palette swatch");
		assert!(!c["name"].as_str().unwrap_or("").is_empty(), "{id}: labelled");
	}
	assert_eq!(out["heads"], json!(["Polestar looks", "Class looks", "Game looks"]), "the main row: Polestar's looks, Class looks, then the game's");
	assert_eq!(out["moreHeads"], 0, "More looks: its section's title alone");
	let g = |k: &str, i: usize| json!([out[k][i]["fits"], out[k][i]["overlap"]]);
	for i in 0..3 {
		assert_eq!(g("main", i), json!([true, false]), "main grid {i} fits without overlap");
		assert_eq!(g("small", i), json!([true, false]), "small grid {i} fits without overlap");
		assert!(out["main"][i]["cols"].as_f64().unwrap() >= 3.0, "swatch grid fits at least 3 columns");
		assert!(out["main"][i]["w"].as_f64().unwrap() >= 158.0, "the swatch cards keep their least width");
	}
}

// A click picks the look: its card alone wears the 2px accent edge and the check; the card under the pointer takes a
// lighter edge and its name in the text colour, and gives them back when the pointer leaves. Our skins' folder's
// looks are on More looks, Polestar's own on the Skin row.
#[test]
fn a_skin_card_click_picks_the_look_and_the_card_under_the_pointer_lights() {
	let out = run_all_cards(
		r##"
		local function edge(c) return { hexOf({ c.psBorder[1]:GetVertexColor() }), c.psBorderSize, c.Check:IsShown() } end
		local extra = more.psCardBy
		by.folio:Click("LeftButton")
		local out = { skin = T.SkinId(), folio = edge(by.folio), celestial = edge(by.celestial), accent = hexOf({ T.Accent() }) }
		local rest = edge(by.obsidian)
		by.obsidian:GetScript("OnEnter")(by.obsidian)
		out.hover = { edge(by.obsidian), hexOf({ by.obsidian.Name:GetTextColor() }) }
		by.obsidian:GetScript("OnLeave")(by.obsidian)
		out.left = edge(by.obsidian)
		out.rest = rest
		extra.moonlit:Click("LeftButton")
		out.addonSkin = T.SkinId()
		out.moonlit = edge(extra.moonlit)
		out.addonAccent = hexOf({ T.Accent() })
		emit(out)"##,
	);
	assert_eq!(out["skin"], "folio");
	assert_eq!(out["folio"], json!([out["accent"].clone(), 2, true]), "the chosen card: the accent edge, 2px, the check");
	assert_eq!(out["celestial"][2], false, "no check on another card");
	assert_ne!(out["hover"][0][0], out["rest"][0], "under the pointer: a lighter edge");
	assert_eq!(out["left"], out["rest"], "back when the pointer leaves");
	assert_eq!(out["addonSkin"], "moonlit");
	assert_eq!(out["moonlit"], json!([out["addonAccent"].clone(), 2, true]), "a third-party skin card on More looks picks the look too");
}

// A variant drawn from another look, picked while its skin is in use and the guide window shows: the window is
// dressed again in that look (the game looks' status bar in place of the house's progress line) and back, though
// the skin in use stays the same.
#[test]
fn a_variant_drawn_from_another_look_dresses_the_open_guide_window_in_it_and_back() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local foot = GF.parts.foot
		local ok, why = T.RegisterSkin("duo", { name = "Duo", addon = "Test_Duo", defaultVariant = "flat", variants = {
			{ id = "flat", name = "Flat" },
			{ id = "forever", name = "On WoW Forever", base = "forever" },
			{ id = "blizzard", name = "On Blizzard", base = "blizzard" },
		} })
		uistub.openTabs(TABS, 1)
		local function look()
			local bar = rawget(foot, "Status")
			return { key = T.SkinKey(), line = foot.Line:IsShown(), bar = bar and bar:IsShown() or false }
		end
		Polestar.Set("ui.skin", "duo")
		local out = { ok = ok, why = why or false, flat = look() }
		Polestar.Set("ui.skinVariants.duo", "forever")
		out.forever = look()
		Polestar.Set("ui.skinVariants.duo", "blizzard")
		out.blizzard = look()
		Polestar.Set("ui.skinVariants.duo", "flat")
		out.back = look()
		emit(out)"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	assert_eq!(out["flat"], json!({ "key": "polestar", "line": true, "bar": false }));
	assert_eq!(out["forever"], json!({ "key": "forever", "line": false, "bar": true }), "dressed as WoW Forever: its status bar");
	assert_eq!(out["blizzard"], json!({ "key": "blizzard", "line": false, "bar": true }));
	assert_eq!(out["back"], out["flat"], "back to the house's progress line");
}

// Layouts (Theme.RegisterLayout, capability "layouts"): the guide window's structure alone. A layout takes the
// common facts, the structure hooks, onApply and onLeave; a skin's field (tokens, a colour, a painter) or a skin's
// hook is refused, naming why. Registered, it is listed with its facts and is not in use until chosen.
#[test]
fn a_layout_registers_with_structure_hooks_only_and_a_skin_s_fields_are_refused() {
	let out = run(r##"
		local function try(id, spec)
			local ok, msg = T.RegisterLayout(id, spec)
			return { ok = ok, msg = msg or false }
		end
		local function spec(extra)
			local s = { api = 2, name = "Ledger", addon = "Polestar_Layout_Ledger" }
			for k, v in pairs(extra or {}) do s[k] = v end
			return s
		end
		local out = { cap = T.HasCapability("layouts") }
		out.tokens = try("l1", spec({ tokens = { bg = "#000000" } }))
		out.paint = try("l2", spec({ paint = {} }))
		out.typo = try("l3", spec({ hookz = {} }))
		out.skinHook = try("l4", spec({ hooks = { toast = function() end } }))
		out.unknownHook = try("l5", spec({ hooks = { minimap = function() end } }))
		out.notFn = try("l6", spec({ hooks = { guideInset = 4 } }))
		out.onApply = try("l7", spec({ onApply = true }))
		out.noName = try("l8", { addon = "X" })
		out.badId = try("1x", spec())
		out.future = try("l9", spec({ api = 99 }))
		out.notTable = try("l10", "ledger")
		out.good = try("ledger", spec({ desc = "Ruled columns", hooks = { guideInset = function() return 0 end, guideShows = function(_, d) return d end } }))
		out.again = try("ledger", spec())
		out.list = T.Layouts()
		local info = T.LayoutInfo("ledger")
		out.info = { info.name, info.addon, info.desc, info.api, table.concat(info.hooks, ","), info.failed or false }
		out.inUse = T.LayoutId() or false
		out.none = T.LayoutInfo("l1") or false
		emit(out)"##);
	assert_eq!(out["cap"], true);
	let msg = |k: &str| out[k]["msg"].as_str().unwrap_or("").to_string();
	assert_eq!(msg("tokens"), "a layout carries no tokens or colours (tokens is a skin's field)");
	assert_eq!(msg("paint"), "a layout carries no tokens or colours (paint is a skin's field)");
	assert_eq!(msg("typo"), "unknown field \"hookz\"");
	assert_eq!(msg("skinHook"), "hooks.toast is a skin's (a layout hooks the guide window's structure only)");
	assert_eq!(msg("unknownHook"), "unknown hooks \"minimap\"");
	assert_eq!(msg("notFn"), "hooks.guideInset has the wrong type");
	assert_eq!(msg("onApply"), "onApply must be a function");
	assert!(msg("noName").starts_with("name must be"), "{}", msg("noName"));
	assert!(msg("badId").starts_with("the id must be"), "{}", msg("badId"));
	assert!(msg("future").starts_with("needs Skin API 99"), "{}", msg("future"));
	assert_eq!(msg("notTable"), "the spec must be a table");
	for k in ["tokens", "paint", "typo", "skinHook", "unknownHook", "notFn", "onApply", "noName", "badId", "future", "notTable"] {
		assert_eq!(out[k]["ok"], false, "{k} refused");
	}
	assert_eq!(out["good"], json!({ "ok": true, "msg": false }));
	assert_eq!(out["again"]["msg"], "the id \"ledger\" is taken (Polestar_Layout_Ledger)");
	assert_eq!(out["list"], json!(["ledger"]), "only the one that registered");
	assert_eq!(out["info"], json!(["Ledger", "Polestar_Layout_Ledger", "Ruled columns", 2, "guideInset,guideShows", false]));
	assert_eq!(out["inUse"], false, "not in use until chosen");
	assert_eq!(out["none"], false);
}

// Who answers a hook: the layout in use, else the skin in use, else Polestar's own. The skin's look (its tokens)
// stays whatever the layout; a hook the layout does not set is still the skin's; with no layout chosen every hook
// is the skin's, as before. The layout's onApply and onLeave run as it comes and goes. A layout's hook that fails
// turns the layout off for the session, the skin's hook answering again, the player's choice kept.
#[test]
fn the_layout_s_hook_answers_before_the_skin_s_and_the_skin_s_tokens_still_apply() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local P = GF.parts
		local events = {}
		local skinUp = 0
		assert(T.RegisterSkin("rail", { name = "Rail", addon = "Test_Rail", base = "polestar", tokens = { accent = "#ff8800" },
			hooks = {
				guideInset = function(name) return name == "card" and 20 or 0 end,
				guideUpRow = function() skinUp = skinUp + 1 end,
			} }))
		local ok, why = T.RegisterLayout("ledger", { api = 2, name = "Ledger", addon = "Polestar_Layout_Ledger",
			hooks = { guideInset = function(name) return name == "card" and 40 or 0 end },
			onApply = function(id) events[#events + 1] = "apply " .. id end,
			onLeave = function(id) events[#events + 1] = "leave " .. id end })
		local broken = false
		assert(T.RegisterLayout("broken", { api = 2, name = "Broken", addon = "Polestar_Layout_Broken",
			hooks = { guideInset = function(name) if broken then error("boom") end return 60 end } }))
		Polestar.Set("ui.upcoming", 3)
		Polestar.Set("ui.upcomingOpen", true)
		uistub.openTabs(TABS, 1)
		stub.advance(1)
		local function x()
			GF.Render()
			stub.advance(1)
			local _, _, _, px = P.card:GetPoint(1)
			return math.floor((px or 0) + 0.5)
		end
		local function accent()
			local c = T.Palette().accent
			return string.format("%02x%02x%02x", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
		end
		local out = { ok = ok, why = why or false, house = x() }
		Polestar.Set("ui.skin", "rail")
		out.skin = x()
		skinUp = 0
		out.set = { T.SetLayout("ledger") }
		out.layout = { x(), T.LayoutId(), T.SkinId(), accent(), skinUp > 0, Polestar.Get("ui.layout") }
		Polestar.Set("ui.skin", "polestar")
		out.layoutAlone = x()
		Polestar.Set("ui.skin", "rail")
		out.back = { T.SetLayout() }
		out.skinAgain = { x(), T.LayoutId() or false, Polestar.Get("ui.layout") or false }
		out.events = table.concat(events, ",")
		out.missing = { T.SetLayout("nobody") }
		T.SetLayout("broken")
		out.broken = x()
		broken = true
		x()
		stub.advance(1)
		out.failed = { x(), T.LayoutId() or false, Polestar.Get("ui.layout"), T.LayoutInfo("broken").failed ~= nil }
		emit(out)"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	let house = n(&out["house"]);
	assert_eq!(n(&out["skin"]) - house, 20.0, "no layout chosen: the skin's hook: {out}");
	assert_eq!(out["set"], json!([true]));
	assert_eq!(n(&out["layout"][0]) - house, 40.0, "the layout's hook answers first: {out}");
	assert_eq!(out["layout"][1], "ledger");
	assert_eq!(out["layout"][2], "rail", "the skin stays in use");
	assert_eq!(out["layout"][3], "ff8800", "and its tokens with it");
	assert_eq!(out["layout"][4], true, "a hook the layout does not set is still the skin's");
	assert_eq!(out["layout"][5], "ledger", "saved in ui.layout");
	assert_eq!(n(&out["layoutAlone"]) - house, 40.0, "a layout under Polestar's own look: {out}");
	assert_eq!(out["back"], json!([true]));
	assert_eq!(out["skinAgain"], json!([out["skin"].clone(), json!(false), json!(false)]), "Polestar's own layout again: unset, the skin's hook answers");
	assert_eq!(out["events"], "apply ledger,leave ledger");
	assert_eq!(out["missing"], json!([false, "no installed addon declares it (## X-Polestar-Layout)"]));
	assert_eq!(n(&out["broken"]) - house, 60.0, "{out}");
	assert_eq!(n(&out["failed"][0]) - house, 20.0, "a failed layout is off: the skin's hook again: {out}");
	assert_eq!(out["failed"][1], false);
	assert_eq!(out["failed"][2], "broken", "the player's choice kept");
	assert_eq!(out["failed"][3], true);
}

// Installed layout addons (## X-Polestar-Layout): listed whether loaded or not; one that loads on demand loads at
// login when the saved layout is its own and is in use once it registers, and loads when the player picks one of
// its layouts. The install check leaves a Polestar_Layout_* folder alone, as it does a skin addon: its version is
// its own.
#[test]
fn installed_layout_addons_are_found_in_the_toc_and_load_on_demand_when_saved_or_picked() {
	let out = emitted(&RunAddon {
		before: r##"
stub.addons = {
	{ name = "Polestar" },
	{ name = "Polestar_Layout_Ledger", title = "Ledger" },
	{ name = "Polestar_Layout_Rail", title = "Rail" },
	{ name = "Polestar_Layout_Off", title = "Off", reason = "DISABLED" },
	{ name = "Test_Plain", title = "Plain" },
}
stub.addonMeta["Polestar_Layout_Ledger"] = { ["X-Polestar-Layout"] = "ledger, ledger-wide", Version = "9.9.9" }
stub.addonMeta["Polestar_Layout_Rail"] = { ["X-Polestar-Layout"] = "rail", Version = "0.1" }
stub.addonMeta["Polestar_Layout_Off"] = { ["X-Polestar-Layout"] = "off" }
local function layout(id, addon)
	Polestar.Theme.RegisterLayout(id, { api = 2, name = id, addon = addon,
		hooks = { guideInset = function() return 8 end } })
end
fakeLayouts = {
	Polestar_Layout_Ledger = function() layout("ledger", "Polestar_Layout_Ledger") layout("ledger-wide", "Polestar_Layout_Ledger") end,
	Polestar_Layout_Rail = function() layout("rail", "Polestar_Layout_Rail") end,
}
loads = {}
local load = C_AddOns.LoadAddOn
function C_AddOns.LoadAddOn(name)
	local fn = fakeLayouts[name]
	if fn and not stub.addonsLoaded[name] then
		loads[#loads + 1] = name
		stub.addonsLoaded[name] = true
		fn()
		return true, nil
	end
	return load(name)
end"##
			.into(),
		addons: vec![Addon::files("Polestar", FILES)],
		stubs: vec!["stub_world.lua"],
		saved: vec![("Polestar".into(), r##"PolestarDB = { schema = 1, settings = { ui = { layout = "ledger" } } }"##.into())],
		login: true,
		script: r##"
local T = Polestar.Theme
local out = { login = { T.LayoutId() or false, table.concat(loads, ","), T.SkinHookValue("guideInset", "card") } }
local list = {}
for _, rec in ipairs(T.InstalledLayouts()) do list[#list + 1] = { rec.addon, table.concat(rec.ids, ","), rec.loaded, rec.reason or false } end
out.installed = list
out.picked = { T.SetLayout("rail"), T.LayoutId(), table.concat(loads, ",") }
out.off = { T.LoadLayoutAddon("off") }
out.skinsNot = #T.InstalledSkins()
local _, stale = Polestar.Data.CheckInstall()
out.stale = table.concat(stale, ",")
emit(out)"##
			.into(),
	})
	.remove(0);
	assert_eq!(out["login"], json!(["ledger", "Polestar_Layout_Ledger", true, 8]), "the saved layout's addon loaded at login and is in use");
	assert_eq!(
		out["installed"],
		json!([["Polestar_Layout_Ledger", "ledger,ledger-wide", true, false], ["Polestar_Layout_Rail", "rail", false, false], ["Polestar_Layout_Off", "off", false, "DISABLED"]]),
		"every addon that declares layouts, loaded or not"
	);
	assert_eq!(out["picked"], json!([true, "rail", "Polestar_Layout_Ledger,Polestar_Layout_Rail"]));
	assert_eq!(out["off"], json!([false, "DISABLED"]));
	assert_eq!(out["skinsNot"], 0, "a layout addon is not a skin addon");
	assert_eq!(out["stale"], "", "the install check leaves layout addons alone: {out}");
}

// A layout may also lay out the title bar (guideTitle: which of its parts show), a goal row (guideRow: its lines
// and columns) and where the progress shows (guideProgress), the skin's tokens colouring them: under a skin, each
// runs as the layout's, the skin's accent still the one in use, the skin's own hook running after it, and only
// the skin's once the layout leaves. The other skin hooks (toast, card, the tabs, the menu) stay a skin's.
#[test]
fn a_layout_lays_out_the_title_bar_goal_rows_and_progress_in_the_skin_s_tokens() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local by = { title = {}, row = {}, progress = {} }
		local function mark(kind, who) by[kind][who] = (by[kind][who] or 0) + 1 end
		assert(T.RegisterSkin("rail", { name = "Rail", addon = "Test_Rail", base = "polestar", tokens = { accent = "#ff8800" },
			hooks = {
				guideTitle = function() mark("title", "skin") end,
				guideRow = function() mark("row", "skin") end,
				guideProgress = function() mark("progress", "skin") end,
			} }))
		local seen
		local ok, why = T.RegisterLayout("ledger", { api = 2, name = "Ledger", addon = "Polestar_Layout_Ledger",
			hooks = {
				guideTitle = function(nav, parts) mark("title", "layout"); if parts.rule then parts.rule:Hide() end end,
				guideRow = function(row) mark("row", "layout"); row.Text:SetMaxLines(1); seen = { T.Accent() } end,
				guideProgress = function() mark("progress", "layout") end,
			} })
		local refused = {}
		for _, h in ipairs({ "toast", "card", "guideTab", "guideMenu" }) do
			local okH, msg = T.RegisterLayout("x" .. h:lower(), { api = 2, name = "X", addon = "X", hooks = { [h] = function() end } })
			refused[#refused + 1] = (not okH) and msg or false
		end
		Polestar.Set("ui.skin", "rail")
		uistub.openTabs(TABS, 1)
		stub.advance(1)
		local function draw()
			by = { title = {}, row = {}, progress = {} }
			GF.ApplyStyle()
			GF.Render()
			stub.advance(1)
			local copy = {}
			for k, t in pairs(by) do copy[k] = { skin = t.skin, layout = t.layout } end
			return copy
		end
		local out = { ok = ok, why = why or false, refused = refused }
		out.skin = draw()
		T.SetLayout("ledger")
		out.layout = draw()
		out.accent = seen and string.format("%02x%02x%02x", math.floor(seen[1] * 255 + 0.5), math.floor(seen[2] * 255 + 0.5), math.floor(seen[3] * 255 + 0.5)) or false
		T.SetLayout()
		out.back = draw()
		emit(out)"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	for (i, h) in ["toast", "card", "guideTab", "guideMenu"].iter().enumerate() {
		assert_eq!(out["refused"][i], format!("hooks.{h} is a skin's (a layout hooks the guide window's structure only)"));
	}
	for k in ["title", "row", "progress"] {
		assert!(out["skin"][k]["skin"].as_f64().unwrap_or(0.0) > 0.0, "no layout: the skin's {k}: {out}");
		assert!(out["layout"][k]["layout"].as_f64().unwrap_or(0.0) > 0.0, "the layout's {k}: {out}");
		assert!(out["layout"][k]["skin"].as_f64().unwrap_or(0.0) > 0.0, "the skin's {k} still styles under the layout: {out}");
		assert!(out["back"][k]["skin"].as_f64().unwrap_or(0.0) > 0.0, "the skin's {k} again: {out}");
	}
	assert_eq!(out["accent"], "ff8800", "the skin's accent colours the layout's row");
}

// Under a layout, the skin's own guideTitle, guideRow, guideRender, guidePlace and guideProgress run after the
// layout's, with the same parts: the layout lays out, the skin styles. The layout's answer wins when it is not
// nil, else the skin's counts; for guidePlace the layout alone decides. A skin hook that fails turns the skin off
// and leaves the layout in use, and a layout hook that fails leaves the skin's hooks running.
#[test]
fn under_a_layout_the_skin_s_title_rows_render_place_and_progress_hooks_run_after_the_layout_s() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local order, kinds = {}, { "guideTitle", "guideRow", "guideRender", "guidePlace", "guideProgress" }
		local answer = { layout = nil, skin = nil }
		local skinBreaks, layoutBreaks = false, false
		local args = {}
		local function hooks(who)
			local t = {}
			for _, k in ipairs(kinds) do
				t[k] = function(...)
					if who == "skin" and skinBreaks then error("skin boom") end
					if who == "layout" and layoutBreaks then error("layout boom") end
					order[k] = (order[k] or "") .. who:sub(1, 1)
					args[k] = args[k] or {}
					args[k][who] = (select(1, ...))
					return answer[who]
				end
			end
			return t
		end
		assert(T.RegisterSkin("glow", { name = "Glow", addon = "Test_Glow", base = "polestar", tokens = { accent = "#33ccaa" }, hooks = hooks("skin") }))
		-- Shaped as the Atlas layout: its own title bar, rows, progress and While you're here above the window.
		local ok, why = T.RegisterLayout("atlas-test", { api = 2, name = "Atlas test", addon = "Polestar_Layout_AtlasTest", hooks = hooks("layout") })
		Polestar.Set("ui.skin", "glow")
		T.SetLayout("atlas-test")
		uistub.openTabs(TABS, 1)
		stub.advance(1)
		order = {}
		GF.ApplyStyle()
		GF.Render()
		stub.advance(1)
		local same = {}
		for _, k in ipairs(kinds) do same[k] = args[k] ~= nil and args[k].layout == args[k].skin end
		local snap = {}
		for k, v in pairs(order) do snap[k] = v end
		local out = { ok = ok, why = why or false, order = snap, same = same, accent = string.format("%02x", math.floor(T.Accent() * 255 + 0.5)) }
		local function ask(surface, l, s)
			answer.layout, answer.skin = l, s
			return { T.SkinHookValue(surface, "x") }
		end
		out.layoutWins = ask("guideRow", "l", "s")
		out.nilSkin = ask("guideRow", nil, "s")
		out.bothNil = ask("guideRow", nil, nil)
		out.placeNil = ask("guidePlace", nil, true)
		out.placeMine = ask("guidePlace", true, nil)
		out.inset = ask("guideInset", nil, nil)
		answer.layout, answer.skin = nil, nil
		skinBreaks = true
		T.SkinHook("guideTitle", GF.parts.nav, {})
		out.skinFailed = { T.SkinId(), T.LayoutId() or false, T.SkinHooks("guideRow") }
		emit(out)"##,
	);
	assert_eq!(out["ok"], true, "registered: {}", out["why"]);
	for k in ["guideTitle", "guideRow", "guideRender", "guideProgress"] {
		let o = out["order"][k].as_str().unwrap_or("");
		assert!(o.starts_with("ls"), "{k}: the layout's, then the skin's: {out}");
		assert_eq!(o, "ls".repeat(o.len() / 2), "{k}: each layout call followed by the skin's: {out}");
	}
	assert!(out["order"]["guidePlace"].as_str().unwrap_or("").starts_with("ls"), "guidePlace too: {out}");
	for k in ["guideTitle", "guideRow", "guideRender", "guidePlace", "guideProgress"] {
		assert_eq!(out["same"][k], true, "{k}: the skin gets the layout's parts: {out}");
	}
	assert_eq!(out["accent"], "33", "the skin's tokens stay");
	assert_eq!(out["layoutWins"], json!([true, "l"]), "the layout's answer wins");
	assert_eq!(out["nilSkin"], json!([true, "s"]), "the layout's nil: the skin's counts");
	assert_eq!(out["bothNil"], json!([true]));
	assert_eq!(out["placeNil"], json!([true]), "guidePlace: the layout decides, its nil kept");
	assert_eq!(out["placeMine"], json!([true, true]));
	assert_eq!(out["inset"], json!([false]), "a hook neither sets");
	assert_eq!(out["skinFailed"][1], "atlas-test", "a failing skin hook leaves the layout in use: {out}");
	assert_eq!(out["skinFailed"][2], true, "the layout's hooks still run: {out}");
}

// The reverse: a layout's guideTitle that fails turns the layout off; the skin's guideTitle runs on and the skin
// stays in use.
#[test]
fn a_failing_layout_hook_leaves_the_skin_s_hook_running() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local skinRan, breaks = 0, false
		assert(T.RegisterSkin("glow", { name = "Glow", addon = "Test_Glow", base = "polestar",
			hooks = { guideTitle = function() skinRan = skinRan + 1 end } }))
		assert(T.RegisterLayout("brittle", { api = 2, name = "Brittle", addon = "Polestar_Layout_Brittle",
			hooks = { guideTitle = function() if breaks then error("boom") end end } }))
		Polestar.Set("ui.skin", "glow")
		T.SetLayout("brittle")
		breaks = true
		local before = skinRan
		local ran = T.SkinHook("guideTitle", {}, {})
		local first = skinRan - before
		stub.advance(1)
		T.SkinHook("guideTitle", {}, {})
		emit({ ran = ran, first = first, after = skinRan - before, layout = T.LayoutId() or false, skin = T.SkinId(),
			failed = T.LayoutInfo("brittle").failed ~= nil })"##,
	);
	assert_eq!(out["ran"], true, "the skin's hook ran though the layout's failed");
	assert_eq!(out["first"], 1);
	assert_eq!(out["after"], 2, "and runs on");
	assert_eq!(out["layout"], false, "the layout is off");
	assert_eq!(out["skin"], "glow", "the skin stays");
	assert_eq!(out["failed"], true);
}

// The client gives an addon that loads on demand and is not loaded yet as loadable false, reason "DEMAND_LOADED"
// (the stub does the same). Such an addon can load: a layout and a skin each picked from one load it and come into
// use, and neither is listed with a reason.
#[test]
fn a_layout_and_a_skin_picked_from_load_on_demand_addons_not_loaded_yet_load() {
	let out = emitted(&RunAddon {
		before: r##"
stub.addons = {
	{ name = "Polestar" },
	{ name = "Polestar_Layout_Ledger", title = "Ledger", demand = true },
	{ name = "Polestar_Skin_Ember", title = "Ember", demand = true },
}
stub.addonMeta["Polestar_Layout_Ledger"] = { ["X-Polestar-Layout"] = "ledger" }
stub.addonMeta["Polestar_Skin_Ember"] = { ["X-Polestar-Skin"] = "ember" }
fakeAddons = {
	Polestar_Layout_Ledger = function()
		Polestar.Theme.RegisterLayout("ledger", { api = 2, name = "Ledger", addon = "Polestar_Layout_Ledger",
			hooks = { guideInset = function() return 8 end } })
	end,
	Polestar_Skin_Ember = function()
		Polestar.Theme.RegisterSkin("ember", { api = 2, name = "Ember", addon = "Polestar_Skin_Ember", base = "hearth" })
	end,
}
local load = C_AddOns.LoadAddOn
function C_AddOns.LoadAddOn(name)
	local fn = fakeAddons[name]
	if fn and not stub.addonsLoaded[name] then
		stub.addonsLoaded[name] = true
		fn()
		return true, nil
	end
	return load(name)
end"##
			.into(),
		addons: vec![Addon::files("Polestar", FILES)],
		stubs: vec!["stub_world.lua"],
		login: true,
		script: r##"
local T = Polestar.Theme
local _, _, _, loadable, reason = C_AddOns.GetAddOnInfo("Polestar_Layout_Ledger")
local out = { client = { loadable, reason } }
out.layoutRec = T.InstalledLayouts()[1].reason or false
out.skinRec = T.InstalledSkins()[1].reason or false
out.layout = { T.SetLayout("ledger") }
out.layoutId = T.LayoutId() or false
Polestar.Set("ui.skin", "ember")
out.skin = { T.SkinId(), T.SkinKey() }
emit(out)"##
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["client"], json!([false, "DEMAND_LOADED"]), "as the client gives it before LoadAddOn");
	assert_eq!(out["layoutRec"], false, "a load-on-demand layout addon can load: no reason");
	assert_eq!(out["skinRec"], false, "a load-on-demand skin addon can load: no reason");
	assert_eq!(out["layout"], json!([true]), "picked: its addon loads");
	assert_eq!(out["layoutId"], "ledger");
	assert_eq!(out["skin"], json!(["ember", "hearth"]), "picked: its addon loads and the skin is in use");
}

// A layout's defaults for the guide window's settings (spec.defaults): a setting reads the player's saved value,
// else the layout's default, else Polestar's. Switching layout changes only the settings the player never set (each
// announced, so the window follows); a player's own value survives the switch; a reset goes back to the layout's
// default. Only guideWindow.* settings Polestar has, with values of their default's type, are taken.
#[test]
fn a_layout_s_settings_defaults_sit_between_the_player_s_values_and_polestar_s() {
	let out = run_ui(
		r##"
		local T = Polestar.Theme
		local P = GF.parts
		local function try(id, defaults)
			local ok, msg = T.RegisterLayout(id, { api = 2, name = id, addon = "Polestar_Layout_Test", defaults = defaults })
			return { ok = ok, msg = msg or false }
		end
		local out = { bad = {
			try("b1", { ["ui.layout"] = "bare" }),
			try("b2", { ["guideWindow.nope"] = true }),
			try("b3", { ["guideWindow.tabs"] = "no" }),
			try("b4", { ["guideWindow.targetBarColor"] = "nope" }),
			try("b5", { ["guideWindow.bgOpacity"] = "x" }),
			try("b6", "tabs"),
		} }
		out.good = try("bare", { ["guideWindow.tabs"] = false, ["guideWindow.targetBar"] = false,
			["guideWindow.targetBarColor"] = "#ff0000", ["guideWindow.bgOpacity"] = 0.5, ["guideWindow.padding"] = 4, ["guideWindow.hideTaxi"] = true })
		try("tabsOnly", { ["guideWindow.tabs"] = false })
		local heard = {}
		Polestar.On("SETTING_CHANGED", function(path) if path:find("^guideWindow%.") then heard[#heard + 1] = path end end)
		uistub.openTabs(TABS, 1)
		stub.advance(1)
		local function read()
			return { tabs = Polestar.Get("guideWindow.tabs"), bar = Polestar.Get("guideWindow.targetBar"),
				pad = Polestar.Get("guideWindow.padding"), opacity = Polestar.Get("guideWindow.bgOpacity") or false,
				strip = P.strip:IsShown() }
		end
		out.house = read()
		T.SetLayout("bare")
		stub.advance(1)
		out.bare = read()
		table.sort(heard)
		out.heard = table.concat(heard, ",")
		out.resetTo = Polestar.GetDefault("guideWindow.tabs")
		out.base = Polestar.GetBaseDefault("guideWindow.tabs")
		-- The player's own value, then a switch: it stays.
		Polestar.Set("guideWindow.padding", 2)
		Polestar.Set("guideWindow.tabs", true)
		out.saved = { Polestar.DB().settings.guideWindow.tabs, Polestar.DB().settings.guideWindow.padding }
		T.SetLayout("tabsOnly")
		out.switched = read()
		T.SetLayout()
		out.none = read()
		-- A reset goes back to the layout's default.
		T.SetLayout("bare")
		Polestar.Set("guideWindow.tabs", nil)
		Polestar.Set("guideWindow.padding", Polestar.GetDefault("guideWindow.padding"))
		out.reset = read()
		out.stored = { Polestar.DB().settings.guideWindow.tabs == nil, Polestar.DB().settings.guideWindow.padding == nil }
		out.info = T.LayoutInfo("bare").defaults["guideWindow.tabs"]
		emit(out)"##,
	);
	let bad: Vec<String> = out["bad"].as_array().unwrap().iter().map(|b| b["msg"].as_str().unwrap_or("").to_string()).collect();
	assert_eq!(bad[0], "defaults key \"ui.layout\" is not a setting a layout can default (group.name, not ui.layout or ui.skin)");
	assert_eq!(bad[1], "defaults key \"guideWindow.nope\" is not a setting a layout can default (group.name, not ui.layout or ui.skin)");
	assert_eq!(bad[2], "defaults[\"guideWindow.tabs\"] must be a boolean, like Polestar's default");
	assert_eq!(bad[3], "defaults[\"guideWindow.targetBarColor\"] must be false or a colour");
	assert_eq!(bad[4], "defaults[\"guideWindow.bgOpacity\"] must be false, true or a number");
	assert_eq!(bad[5], "defaults must be a table of setting = value");
	assert_eq!(out["good"], json!({ "ok": true, "msg": false }));
	assert_eq!(out["house"], json!({ "tabs": true, "bar": true, "pad": 0, "opacity": false, "strip": true }), "Polestar's defaults");
	assert_eq!(out["bare"], json!({ "tabs": false, "bar": false, "pad": 4, "opacity": 0.5, "strip": false }), "the layout's defaults, the strip hidden: {out}");
	assert_eq!(
		out["heard"], "guideWindow.bgOpacity,guideWindow.hideTaxi,guideWindow.padding,guideWindow.tabs,guideWindow.targetBar,guideWindow.targetBarColor",
		"each setting that changed is announced"
	);
	assert_eq!((out["resetTo"].clone(), out["base"].clone()), (json!(false), json!(true)), "reset goes to the layout's default");
	assert_eq!(out["saved"], json!([true, 2]), "the player's values are kept, Polestar's default included");
	assert_eq!(out["switched"], json!({ "tabs": true, "bar": true, "pad": 2, "opacity": false, "strip": true }), "the player's values survive the switch: {out}");
	assert_eq!(out["none"], json!({ "tabs": true, "bar": true, "pad": 2, "opacity": false, "strip": true }));
	assert_eq!(out["reset"], json!({ "tabs": false, "bar": false, "pad": 4, "opacity": 0.5, "strip": false }), "reset: the layout's defaults again: {out}");
	assert_eq!(out["stored"], json!([true, true]), "nothing stored for a reset setting");
	assert_eq!(out["info"], false);
}
