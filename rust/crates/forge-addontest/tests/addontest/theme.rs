//! Polestar.Theme (colour schemes, custom colours, legibility, the EllesmereUI path), Polestar.Anim, and the
//! textures the UI shows.

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, is_match, text, truthy, Addon, RunAddon};
use serde_json::{json, Value};

const FILES: &[&str] = &["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];
const OPEN_SANS_REGULAR: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\OpenSans-Regular.ttf";
const OPEN_SANS_BOLD: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\OpenSans-Bold.ttf";

fn run_files(files: &[&str], script: &str, before: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: before.into(),
		addons: vec![Addon::files("Polestar", files)],
		script: format!("uistub.install()\nstub.login()\nlocal T, W = Polestar.Theme, Polestar.Widgets\n{script}"),
		..Default::default()
	})
	.remove(0)
}

fn run_with(script: &str, before: &str) -> Value {
	run_files(FILES, script, before)
}

fn run(script: &str) -> Value {
	run_with(script, "")
}

fn round(list: &Value) -> Vec<f64> {
	list.as_array().unwrap().iter().map(|v| (v.as_f64().unwrap() * 1000.0).round() / 1000.0).collect()
}

// WCAG 2 contrast, computed here independently of Theme.Contrast.
fn lin(c: f64) -> f64 {
	if c <= 0.04045 {
		c / 12.92
	} else {
		((c + 0.055) / 1.055).powf(2.4)
	}
}

fn lum(v: &Value) -> f64 {
	let c = |i: usize| v[i].as_f64().unwrap();
	0.2126 * lin(c(0)) + 0.7152 * lin(c(1)) + 0.0722 * lin(c(2))
}

fn contrast(a: &Value, b: &Value) -> f64 {
	let (p, q) = (lum(a), lum(b));
	let (x, y) = if p >= q { (p, q) } else { (q, p) };
	(x + 0.05) / (y + 0.05)
}

const GROUNDS: [&str; 6] = ["bg", "panel", "panelAlt", "sidebar", "footer", "sky"];
const SUBJECTS: [&str; 16] = ["quest", "npc", "item", "place", "object", "level", "skill", "spell", "faction", "area", "achievement", "dungeon", "rare", "success", "warning", "danger"];

// Every ground must carry primary text at 7:1 and the secondary and muted text at 4.5:1; the subject and status
// colours need 4.5:1 on every ground but the header sky (only titles sit on the band).
fn assert_legible(name: &str, pal: &Value) {
	for g in GROUNDS {
		let t = contrast(&pal["text"], &pal[g]);
		assert!(t >= 7.0, "{name}: text on {g} is {t:.2}:1");
		let mut roles = vec!["textDim", "textMuted"];
		if g != "sky" {
			roles.extend(SUBJECTS);
		}
		for role in roles {
			let c = contrast(&pal[role], &pal[g]);
			assert!(c >= 4.5, "{name}: {role} on {g} is {c:.2}:1");
		}
	}
}

fn values(v: &Value) -> Value {
	Value::Array(v.as_array().unwrap().iter().map(|c| c["value"].clone()).collect())
}

#[test]
fn every_colour_scheme_keeps_the_text_ladder_legible_on_every_ground_7_1_primary_4_5_1_the_rest() {
	let out = run(r#"
		local out = {}
		for _, key in ipairs(T.SCHEME_ORDER) do
			Polestar.Set("ui.scheme", key)
			out[key] = T.Palette()
		end
		emit(out)"#);
	let obj = out.as_object().unwrap();
	let mut keys: Vec<&str> = obj.keys().map(|k| k.as_str()).collect();
	keys.sort();
	assert_eq!(keys, vec!["dusk", "graphite", "night"]);
	for (key, pal) in obj {
		assert_legible(key, pal);
	}
}

// Colours from outside the palette go through Theme.Legible: the client's item qualities (Poor..Artifact) and
// quest difficulty colours. A dimmed name keeps that colour (its chip says why), so each must read at 4.5:1 on
// the lightest place a name sits, a selected row on the panel, and on the darker of the window and panel grounds
// (where a light scheme's dark text reads worst).
#[test]
fn item_quality_and_quest_difficulty_colours_lifted_read_at_4_5_1_on_a_selected_row_in_every_scheme() {
	let out = run(r#"
		local OUTSIDE = {
			{ 0.62, 0.62, 0.62 }, { 1, 1, 1 }, { 0.12, 1, 0 }, { 0, 0.44, 0.87 }, { 0.64, 0.21, 0.93 }, { 1, 0.5, 0 }, { 0.9, 0.8, 0.5 },
			{ 1, 0.1, 0.1 }, { 1, 0.5, 0.25 }, { 1, 0.82, 0 }, { 0.25, 0.75, 0.25 }, { 0.5, 0.5, 0.5 },
		}
		local out = {}
		for _, key in ipairs(T.SCHEME_ORDER) do
			Polestar.Set("ui.scheme", key)
			local o = { ground = T.LightestGround(), panel = T.Palette().panel, bg = T.Palette().bg, lifted = {}, epic = { Polestar.UI.Lookup.QualityColor(4) } }
			for i, c in ipairs(OUTSIDE) do o.lifted[i] = { T.Legible(c[1], c[2], c[3]) } end
			out[key] = o
		end
		emit(out)"#);
	for (key, o) in out.as_object().unwrap() {
		assert!(lum(&o["ground"]) > lum(&o["panel"]), "{key}: a selected row is lighter than the panel");
		let darker = if lum(&o["bg"]) <= lum(&o["panel"]) { &o["bg"] } else { &o["panel"] };
		for (i, c) in o["lifted"].as_array().unwrap().iter().enumerate() {
			let r = contrast(c, &o["ground"]);
			assert!(r >= 4.5, "{key}: outside colour {} reads {r:.2}:1 on a selected row", i + 1);
			let d = contrast(c, darker);
			assert!(d >= 4.5, "{key}: outside colour {} reads {d:.2}:1 on the darker ground", i + 1);
		}
		let epic = contrast(&o["epic"], &o["ground"]);
		assert!(epic >= 4.5, "{key}: an epic name (the retired Reins of the Frostsaber) reads {epic:.2}:1");
	}
}

#[test]
fn dusk_is_the_default_and_visibly_lighter_than_night_night_keeps_the_original_palette_exactly() {
	let out = run(r#"
		local dusk = T.Palette()
		Polestar.Set("ui.scheme", "night")
		emit({ key = dusk.scheme, dusk = dusk, night = T.Palette() })"#);
	assert_eq!(out["key"], "dusk");
	for g in ["bg", "panel", "panelAlt", "sidebar", "footer", "sky"] {
		assert!(lum(&out["dusk"][g]) > lum(&out["night"][g]) * 2.0, "Dusk {g} is clearly lighter");
		assert!(out["dusk"][g][2].as_f64().unwrap() > out["dusk"][g][0].as_f64().unwrap(), "Dusk {g} stays navy, not grey");
	}
	let n = &out["night"];
	assert_eq!(round(&n["bg"]), vec![0.039, 0.051, 0.086, 0.97]);
	assert_eq!(round(&n["panel"]), vec![0.051, 0.066, 0.11, 0.98]);
	assert_eq!(round(&n["panelAlt"]), vec![0.075, 0.094, 0.149, 1.0]);
	assert_eq!(round(&n["sidebar"]), vec![0.027, 0.035, 0.063, 1.0]);
	assert_eq!(round(&n["footer"]), vec![0.031, 0.04, 0.071, 1.0]);
	assert_eq!(round(&n["text"]), vec![0.96, 0.97, 0.99, 1.0]);
	assert_eq!(round(&n["textDim"]), vec![0.69, 0.72, 0.8, 1.0]);
	assert_eq!(round(&n["textMuted"]), vec![0.5, 0.54, 0.63, 1.0]);
}

#[test]
fn custom_ground_colour_and_brightness_repaint_live_and_can_never_make_text_illegible() {
	let out = run(r#"
		local tex = W.Tex(UIParent, "ARTWORK", "white", "bg")
		local sky = T.Band(UIParent)
		local before = { tex:GetVertexColor() }
		local skyBefore = { sky:GetVertexColor() }
		Polestar.Set("ui.bgColor", { 0.2, 0.05, 0.1 })
		local custom = { tex:GetVertexColor() }
		local skyCustom = { sky:GetVertexColor() }
		Polestar.Set("ui.brightness", 0.5)
		local lifted = T.Palette()
		Polestar.Set("ui.bgColor", { 1, 1, 1 })
		Polestar.Set("ui.brightness", 1)
		local white = T.Palette()
		Polestar.Set("ui.bgColor", nil)
		Polestar.Set("ui.brightness", -1)
		local low = T.Palette()
		Polestar.Set("ui.brightness", nil)
		emit({ before = before, custom = custom, skyBefore = skyBefore, skyCustom = skyCustom, lifted = lifted, white = white, low = low,
			back = { tex:GetVertexColor() }, legible = T.Legibility(white) })"#);
	assert_ne!(out["custom"], out["before"]);
	assert!(out["custom"][0].as_f64().unwrap() > out["custom"][2].as_f64().unwrap(), "the ground takes the custom hue");
	assert_ne!(out["skyCustom"], out["skyBefore"], "the band follows the ground");
	assert!(lum(&out["lifted"]["bg"]) > lum(&out["custom"]), "brightness lifts the ground");
	assert_legible("custom + lifted", &out["lifted"]);
	assert_legible("white ground at full brightness", &out["white"]);
	assert_legible("darkest", &out["low"]);
	assert!(out["legible"].as_f64().unwrap() >= 1.0);
	assert_eq!(&out["back"].as_array().unwrap()[..3], &out["before"].as_array().unwrap()[..3], "right-click reset (nil) returns to the scheme");
}

#[test]
fn house_style_game_font_by_default_open_sans_and_inter_on_request_polestar_gold_a_user_accent_that_repaints_what_follows_it() {
	let out = run(r#"
		local fs = UIParent:CreateFontString()
		T.Font(fs, "title")
		local before = { fs:GetFont() }
		local tex = W.Tex(UIParent, "ARTWORK", "white", "accent")
		local fired = 0
		T.OnChanged(function() fired = fired + 1 end)
		local d = { T.Accent() }
		Polestar.Set("ui.accent", { 1, 0.5, 0 })
		local tr, tg, tb = tex:GetVertexColor()
		Polestar.Set("ui.font", "opensans")
		local openSans = { fs:GetFont() }
		Polestar.Set("ui.font", "inter")
		local inter = { fs:GetFont() }
		Polestar.Set("ui.bgOpacity", 0.5)
		local bgAlpha = select(4, PolestarGuideFrame.psSkin.bg:GetVertexColor())
		T.SetOutline(fs, true)
		local outlined = select(3, fs:GetFont())
		emit({ before = before, openSans = openSans, inter = inter, default = d, tex = { tr, tg, tb }, fired = fired, eui = T.IsEllesmere(),
			border = PolestarGuideFrame.psBorder ~= nil, shadow = PolestarGuideFrame.psShadow:IsShown(), bgAlpha = bgAlpha,
			outlined = outlined, media = T.Media("check"), verb = T.VerbIcon("kill"),
			band = { T.BandCoords(720, 112) }, schemes = T.SchemeChoices() })"#);
	assert_eq!(out["before"], json!(["Fonts\\FRIZQT__.TTF", 15, ""]), "the game font for the title by default");
	assert_eq!(out["openSans"], json!([OPEN_SANS_BOLD, 15, ""]), "ui.font = opensans gives Open Sans Bold for the title");
	assert_eq!(out["inter"], json!(["Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-SemiBold.ttf", 15, ""]), "ui.font = inter re-fonts live");
	assert_eq!(round(&out["default"]), vec![0.9, 0.73, 0.4], "Polestar gold");
	assert_eq!(out["tex"], json!([1, 0.5, 0]));
	assert!(out["fired"].as_f64().unwrap() >= 1.0);
	assert_eq!(out["eui"], false);
	assert_eq!(out["border"], true);
	assert_eq!(out["shadow"], true);
	assert_eq!(out["bgAlpha"], 0.5);
	assert_eq!(out["outlined"], "OUTLINE");
	assert_eq!(out["media"], "Interface\\AddOns\\Polestar\\Media\\UI\\check");
	assert_eq!(out["verb"], "Interface\\AddOns\\Polestar\\Media\\UI\\icon-kill");
	assert_eq!(round(&out["band"]), vec![0.0, 0.703, 0.0, 0.875], "the band is cropped to the header, never stretched");
	assert_eq!(values(&out["schemes"]), json!(["dusk", "night", "graphite"]), "EllesmereUI is offered only when installed");
}

#[test]
fn fonts_keep_skin_and_user_choices_with_client_fonts_for_cjk_and_fira_for_russian_game_skins() {
	const GAME: &str = "Fonts\\FRIZQT__.TTF";
	const FIRA: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\FiraSans-SemiBold.ttf";
	const INTER: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-SemiBold.ttf";
	let faces = |locale: &str| {
		run_with(
			r#"
		local out = {}
		out.default = (T.FontSpec("title"))
		for _, skin in ipairs({ "hearth", "forever", "blizzard", "classic" }) do
			Polestar.Set("ui.skin", skin)
			out[skin] = (T.FontSpec("title"))
		end
		Polestar.Set("ui.skin", "polestar")
		Polestar.Set("ui.font", "skin")
		out.skinChoice = (T.FontSpec("title"))
		Polestar.Set("ui.font", "game")
		out.game = (T.FontSpec("title"))
		Polestar.Set("ui.skin", "blizzard")
		out.gameBlizzard = (T.FontSpec("title"))
		Polestar.Set("ui.font", "opensans")
		out.openSansOnBlizzard = (T.FontSpec("body"))
		Polestar.Set("ui.skin", "polestar")
		out.openSans = (T.FontSpec("title"))
		Polestar.Set("ui.font", "inter")
		out.inter = (T.FontSpec("title"))
		emit(out)"#,
			&format!("function GetLocale() return \"{locale}\" end"),
		)
	};

	let ru = faces("ruRU");
	// The game's Cyrillic font has no middle dot: with the skin's font left unset, Fira Sans; a font picked stays.
	assert_eq!(ru["default"], FIRA, "ruRU default");
	assert_eq!(ru["skinChoice"], FIRA, "ruRU with the house font");
	for skin in ["hearth", "forever", "blizzard", "classic"] {
		assert_eq!(ru[skin], FIRA, "ruRU {skin} by default");
	}
	assert_eq!(ru["game"], GAME, "ruRU with \"the game's\" font picked");
	assert_eq!(ru["gameBlizzard"], GAME, "ruRU with \"the game's\" font picked on a game skin");
	assert_eq!(ru["openSans"], OPEN_SANS_BOLD, "ruRU with Open Sans picked");
	assert_eq!(ru["inter"], INTER, "ruRU with Inter picked");

	for locale in ["zhCN", "zhTW", "koKR"] {
		let cjk = faces(locale);
		assert_eq!(cjk["default"], GAME, "{locale} default");
		assert_eq!(cjk["inter"], GAME, "{locale} with Inter picked");
		assert_eq!(cjk["openSansOnBlizzard"], GAME, "{locale} with Open Sans picked");
	}

	let en = faces("enUS");
	assert_eq!(en["default"], GAME, "enUS default: the game font");
	assert_eq!(en["openSans"], OPEN_SANS_BOLD, "enUS with Open Sans picked");
	assert_eq!(en["openSansOnBlizzard"], OPEN_SANS_REGULAR, "an explicit choice on another skin");
	assert_eq!(en["game"], GAME, "enUS with the game font picked");
	assert_eq!(en["inter"], INTER, "enUS with Inter picked");
}

// Turkish has no client: it is shown with the Language setting on another client, whose Latin font has no ğ, ş, ı
// or İ. With the skin's font left unset the face is Fira Sans, as for Russian; a font the player picked stays.
#[test]
fn turkish_shown_on_an_english_client_draws_the_skins_game_face_in_fira_and_keeps_a_picked_font() {
	const GAME: &str = "Fonts\\FRIZQT__.TTF";
	const FIRA: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\FiraSans-SemiBold.ttf";
	const INTER: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-SemiBold.ttf";
	let out = run(r#"
		local out = {}
		out.english = (T.FontSpec("title"))
		Polestar.Names.SetLanguage("trTR")
		out.default = (T.FontSpec("title"))
		Polestar.Set("ui.skin", "blizzard")
		out.blizzard = (T.FontSpec("title"))
		Polestar.Set("ui.skin", "polestar")
		Polestar.Set("ui.font", "game")
		out.game = (T.FontSpec("title"))
		Polestar.Set("ui.font", "inter")
		out.inter = (T.FontSpec("title"))
		emit(out)"#);
	assert_eq!(out["english"], GAME, "English: the game font");
	assert_eq!(out["default"], FIRA, "Turkish, the skin's font: Fira Sans");
	assert_eq!(out["blizzard"], FIRA, "Turkish on a game skin: Fira Sans");
	assert_eq!(out["game"], GAME, "Turkish with \"the game's\" font picked");
	assert_eq!(out["inter"], INTER, "Turkish with Inter picked");
}

// Russian, Korean or Chinese chosen with the Language setting on a client of another language: the client's own
// game font has no letters for them (an English client's FRIZQT__ has no Cyrillic, Hangul or Chinese), and a font
// set by its file keeps none of the game's fallback, so the text came out as boxes. Polestar's text then takes the
// game's font for the shown language, as that language's client does: Russian keeps Fira Sans where the skin picks
// the face and the game's Cyrillic font where the player picked the game's; Korean and Chinese take the game's
// Korean, Simplified or Traditional Chinese font, also for a string with a name in that script.
#[test]
fn russian_korean_or_chinese_shown_on_another_client_draws_in_the_game_font_for_that_language() {
	const FIRA: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\FiraSans-SemiBold.ttf";
	const INTER: &str = "Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-SemiBold.ttf";
	let shown = |client: &str, language: &str| {
		run_with(
			&format!(
				r#"
		Polestar.Names.SetLanguage("{language}")
		local out = {{ language = T.FontLanguage() }}
		out.default = (T.FontSpec("title"))
		Polestar.Set("ui.skin", "blizzard")
		out.blizzard = (T.FontSpec("title"))
		Polestar.Set("ui.skin", "polestar")
		Polestar.Set("ui.font", "game")
		out.game = (T.FontSpec("title"))
		Polestar.Set("ui.font", "inter")
		out.inter = (T.FontSpec("title"))
		Polestar.Set("ui.font", "skin")
		local fs = W.Text(UIParent, "title", "x")
		fs:SetText("김민준"); out.hangul = (fs:GetFont())
		fs:SetText("張偉"); out.han = (fs:GetFont())
		fs:SetText("Привет"); out.cyrillic = (fs:GetFont())
		emit(out)"#
			),
			&format!("function GetLocale() return \"{client}\" end"),
		)
	};

	let ru = shown("enUS", "ruRU");
	assert_eq!(ru["language"], "ruRU");
	assert_eq!(ru["default"], FIRA, "Russian on an English client, the skin's font: Fira Sans");
	assert_eq!(ru["blizzard"], FIRA, "Russian on a game skin: Fira Sans");
	assert_eq!(ru["game"], "Fonts\\FRIZQT___CYR.TTF", "Russian with the game's font picked: the game's Cyrillic font");
	assert_eq!(ru["inter"], INTER, "Russian with Inter picked");
	assert_eq!(ru["cyrillic"], FIRA, "a Russian string");
	assert_eq!(ru["hangul"], "Fonts\\2002.TTF", "a Korean name in it");

	for (client, language, font) in [
		("enUS", "koKR", "Fonts\\2002.TTF"),
		("deDE", "zhCN", "Fonts\\ARKai_T.ttf"),
		("enUS", "zhTW", "Fonts\\blei00d.TTF"),
		("ruRU", "koKR", "Fonts\\2002.TTF"),
		("zhCN", "zhTW", "Fonts\\blei00d.TTF"),
	] {
		let out = shown(client, language);
		let at = format!("{language} on a {client} client");
		assert_eq!(out["language"], language, "{at}");
		for key in ["default", "blizzard", "game", "inter"] {
			assert_eq!(out[key], font, "{at}: {key}");
		}
		let script = if language == "koKR" { "hangul" } else { "han" };
		assert_eq!(out[script], font, "{at}: a string in its script");
		assert_eq!(out["cyrillic"], font, "{at}: a Cyrillic string, which its font draws too");
	}

	let own = shown("koKR", "koKR");
	assert_eq!(own["language"], "koKR");
	assert_eq!(own["hangul"], own["default"], "Korean on a Korean client: the client's own font, as before");
	let english = shown("enUS", "enUS");
	assert_eq!(english["default"], "Fonts\\FRIZQT__.TTF", "English on an English client: the game font, as before");
}

#[test]
fn font_application_keeps_size_and_outline_on_failure_and_skips_unchanged_fonts() {
	let out = run(r#"
		local fs = UIParent:CreateFontString()
		local apply, calls = fs.SetFont, 0
		function fs:SetFont(path, size, flags)
			calls = calls + 1
			if path:find("OpenSans%-Regular") then return false end
			if path:find("OpenSans%-Bold") then error("unavailable font asset") end
			return apply(self, path, size, flags)
		end
		T.Font(fs, "body")
		T.SetOutline(fs, true)
		local body = { fs:GetFont() }
		T.Font(fs, "title")
		local title = { fs:GetFont() }
		Polestar.Set("ui.font", "inter")
		calls = 0
		T.Refresh()
		emit({ body = body, title = title, inter = { fs:GetFont() }, repeated = calls })"#);
	assert_eq!(out["body"], json!(["Fonts\\FRIZQT__.TTF", 13, "OUTLINE"]));
	assert_eq!(out["title"], json!(["Fonts\\FRIZQT__.TTF", 15, "OUTLINE"]));
	assert_eq!(out["inter"], json!(["Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-SemiBold.ttf", 15, "OUTLINE"]));
	assert_eq!(out["repeated"], 0);
}

#[test]
fn settings_from_before_schemes_a_stored_gold_accent_was_the_old_default_any_other_stays_the_user_s_own() {
	let ui = |accent: &str| format!("PolestarDB = {{ schema = 1, settings = {{ ui = {{ accent = {accent} }} }} }}");
	let script = r#"emit({ accent = Polestar.Get("ui.accent"), live = { T.Accent() } })"#;
	let gold = run_with(script, &ui("{ 0.9, 0.73, 0.4 }"));
	assert_eq!(gold["accent"], false);
	assert_eq!(round(&gold["live"]), vec![0.9, 0.73, 0.4]);
	let own = run_with(script, &ui("{ 0.2, 0.6, 1 }"));
	assert_eq!(own["accent"], json!([0.2, 0.6, 1]));
	assert_eq!(round(&own["live"]), vec![0.2, 0.6, 1.0]);
}

#[test]
fn ellesmereui_an_optional_scheme_and_follow_toggles_never_a_lock() {
	let out = run_with(
		r#"
		local fs = UIParent:CreateFontString()
		T.Font(fs, "body")
		local GF = Polestar.UI.GuideFrame
		uistub.setGuide(uistub.elwynn, 3)
		local function fill() local r, g, b = GF.parts.line.Fill:GetVertexColor() return { r, g, b } end
		local before = fill()
		local fired = 0
		T.OnChanged(function() fired = fired + 1 end)
		stub.setAccent(0.6, 0.48, 1)
		local after = fill()
		local followFont = { fs:GetFont() }
		local schemes = T.SchemeChoices()
		Polestar.Set("ui.scheme", "ellesmere")
		local euiGround = { T.Color("bg") }
		local euiPal = T.Palette()
		Polestar.UI.ShowOptions("appearance")
		local look = Polestar.UI.Options.Controls("appearance")
		local swatch = look["ui.accent"]
		local note = swatch.Note:GetText()
		swatch:Click("LeftButton")
		local opened = ColorPickerFrame.info ~= nil
		ColorPickerFrame.GetColorRGB = function() return 0.1, 0.8, 0.3 end
		ColorPickerFrame.info.swatchFunc()
		local picked = { accent = { T.Accent() }, match = Polestar.Get("ui.matchAccent"), fill = fill() }
		ColorPickerFrame.info.cancelFunc()
		local cancelled = { accent = Polestar.Get("ui.accent"), match = Polestar.Get("ui.matchAccent") }
		Polestar.Set("ui.accent", { 1, 0, 0 })
		local own = Polestar.Get("ui.matchAccent")
		Polestar.UI.ShowOptions("integrations")
		Polestar.UI.Options.Controls("integrations")["ui.matchAccent"]:Click()
		local rematched = { accent = Polestar.Get("ui.accent"), live = { T.Accent() } }
		Polestar.UI.ShowOptions("theme")
		Polestar.UI.Options.Select("theme", "Text")
		look = Polestar.UI.Options.Controls("theme", "Text")
		local font = look["ui.font"]
		local fontLabel = font.Button.Label:GetText()
		font.Button:Click()
		local items = {}
		for _, r in ipairs(PolestarMenu.rows) do if r:IsShown() then items[#items + 1] = r.Text:GetText() end end
		for _, r in ipairs(PolestarMenu.rows) do if r:IsShown() and r.Text:GetText() == "Inter" then r:Click() end end
		local inter = { match = Polestar.Get("ui.matchFont"), font = { fs:GetFont() }, label = font.Button.Label:GetText() }
		Polestar.UI.ShowOptions("integrations")
		Polestar.UI.Options.Controls("integrations")["ui.matchFont"]:Click()
		emit({ registered = stub.skinRegistered, eui = T.IsEllesmere(), skinned = #stub.skinned,
			shellArt = PolestarGuideFrame.euiSkin or false, houseBg = PolestarGuideFrame.psSkin.bg:IsShown(),
			band = GF.parts.band:IsShown(), followFont = followFont, before = before, after = after, fired = fired,
			schemes = schemes, euiGround = euiGround, euiPal = euiPal, note = note, opened = opened, enabled = swatch:IsEnabled(),
			picked = picked, cancelled = cancelled, own = own, rematched = rematched, fontLabel = fontLabel, items = items, inter = inter,
			refollow = { fs:GetFont() } })"#,
		"stub.withEllesmere()",
	);
	assert_eq!(out["registered"], "Polestar");
	assert_eq!(out["eui"], true);
	assert_eq!(out["skinned"], 0, "no EllesmereUI primitive replaces Polestar art");
	assert_eq!(out["shellArt"], false);
	assert_eq!(out["houseBg"], true);
	assert_eq!(out["band"], true);
	assert_eq!(out["followFont"], json!(["Fonts\\FRIZQT__.TTF", 13, ""]), "the game font by default, even with EllesmereUI");
	assert_eq!(round(&out["before"]), vec![0.05, 0.82, 0.62], "follows its accent by default");
	assert_eq!(round(&out["after"]), vec![0.6, 0.48, 1.0], "S.OnLooksChanged repaints accent-coloured elements");
	assert!(out["fired"].as_f64().unwrap() >= 1.0);
	assert_eq!(values(&out["schemes"]), json!(["dusk", "night", "graphite", "ellesmere"]));
	let g = &out["euiGround"];
	assert!((g[0].as_f64().unwrap() - g[2].as_f64().unwrap()).abs() < 0.03, "the EllesmereUI scheme takes its neutral panel colour");
	assert_eq!(g[3], 0.95, "and its opacity");
	assert_legible("ellesmere", &out["euiPal"]);
	assert_eq!(out["note"], "EllesmereUI", "the swatch says where the accent comes from");
	assert_eq!(out["enabled"], true, "the accent is always editable");
	assert_eq!(out["opened"], true);
	assert_eq!(round(&out["picked"]["accent"]), vec![0.1, 0.8, 0.3]);
	assert_eq!(out["picked"]["match"], false, "picking your own accent turns following off");
	assert_eq!(round(&out["picked"]["fill"]), vec![0.1, 0.8, 0.3]);
	assert_eq!(out["cancelled"], json!({ "accent": false, "match": true }), "cancel restores both");
	assert_eq!(out["own"], false);
	assert_eq!(out["rematched"]["accent"], false, "following again drops your own accent");
	assert_eq!(round(&out["rematched"]["live"]), vec![0.6, 0.48, 1.0]);
	assert_eq!(out["fontLabel"], "The skin's font", "the skin picks the font by default");
	assert_eq!(out["items"], json!(["The skin's font", "Open Sans", "Game font", "Inter", "Fira Sans", "EllesmereUI"]));
	assert_eq!(out["inter"]["match"], false, "choosing another font turns following off");
	assert_eq!(out["inter"]["font"], json!(["Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-Medium.ttf", 13, ""]));
	assert_eq!(out["inter"]["label"], "Inter");
	assert_eq!(out["refollow"], json!(["Interface\\AddOns\\EllesmereUI\\media\\fonts\\Expressway.ttf", 13, ""]));
}

// ErgoBars (a whole UI for Forever) offers the skinning contract EllesmereUI does, as ErgoBarsLooks: the same
// RegisterSkin(name, fn), fn(S) at PLAYER_LOGIN with S.GetAccentColor, S.GetPanelColor, S.GetFont and S.OnLooksChanged.
const ERGOBARS: &str = r#"
stub.ergo = { accent = { 0.96, 0.55, 0.73 }, handlers = {}, waiting = {} }
local S = {
	GetAccentColor = function() return stub.ergo.accent[1], stub.ergo.accent[2], stub.ergo.accent[3] end,
	GetPanelColor = function() return 0.06, 0.06, 0.07, 0.9 end,
	GetFont = function() return "Interface\\AddOns\\ErgoBars\\media\\fonts\\NotoSans-Regular.ttf", "OUTLINE" end,
	OnLooksChanged = function(fn) table.insert(stub.ergo.handlers, fn) end,
}
ErgoBarsLooks = { version = 1, RegisterSkin = function(name, fn)
	stub.ergo.registered = name
	if stub.loggedIn then fn(S) else table.insert(stub.ergo.waiting, fn) end
	return true
end }
local drain = CreateFrame("Frame")
drain:RegisterEvent("PLAYER_LOGIN")
drain:SetScript("OnEvent", function() for _, fn in ipairs(stub.ergo.waiting) do fn(S) end end)
stub.addonsLoaded.ErgoBars = true
"#;

#[test]
fn ergobars_follows_its_accent_panel_and_font_through_the_same_contract_as_ellesmereui_named_ergobars() {
	let out = run_with(
		r#"
		local fs = UIParent:CreateFontString()
		T.Font(fs, "body")
		local before = { T.Accent() }
		stub.ergo.accent = { 0.2, 0.6, 1 }
		for _, fn in ipairs(stub.ergo.handlers) do fn() end
		local after = { T.Accent() }
		local schemes = T.SchemeChoices()
		local label
		for _, c in ipairs(schemes) do if c.value == "ellesmere" then label = c.text end end
		Polestar.Set("ui.scheme", "ellesmere")
		local ground = { T.Color("bg") }
		Polestar.Set("ui.matchFont", true)
		local font = { fs:GetFont() }
		Polestar.UI.ShowOptions("appearance")
		local note = Polestar.UI.Options.Controls("appearance")["ui.accent"].Note:GetText()
		emit({ registered = stub.ergo.registered, provider = T.SkinProvider(), follows = T.IsEllesmere(), before = before,
			after = after, schemes = schemes, label = label, ground = ground, font = font, note = note })"#,
		ERGOBARS,
	);
	assert_eq!(out["registered"], "Polestar");
	assert_eq!(out["provider"], "ErgoBars");
	assert_eq!(out["follows"], true);
	assert_eq!(round(&out["before"]), vec![0.96, 0.55, 0.73], "its accent by default, as EllesmereUI's");
	assert_eq!(round(&out["after"]), vec![0.2, 0.6, 1.0], "S.OnLooksChanged repaints it");
	assert_eq!(values(&out["schemes"]), json!(["dusk", "night", "graphite", "ellesmere"]));
	assert_eq!(out["label"], "ErgoBars", "the scheme is named for the UI it follows");
	assert_eq!(out["ground"][3], 0.9, "the scheme takes its panel's opacity");
	assert_eq!(out["font"], json!(["Interface\\AddOns\\ErgoBars\\media\\fonts\\NotoSans-Regular.ttf", 13, "OUTLINE"]));
	assert_eq!(out["note"], "ErgoBars", "the swatch says where the accent comes from");
}

#[test]
fn with_ellesmereui_and_ergobars_both_on_ellesmereui_is_followed_and_ergobars_never_asked() {
	let out = run_with(
		r#"emit({ provider = T.SkinProvider(), eui = stub.skinRegistered or false, ergo = stub.ergo.registered or false,
			accent = { T.Accent() } })"#,
		&format!("stub.withEllesmere()\n{ERGOBARS}"),
	);
	assert_eq!(out["provider"], "EllesmereUI");
	assert_eq!(out["eui"], "Polestar");
	assert_eq!(out["ergo"], false);
	assert_eq!(round(&out["accent"]), vec![0.05, 0.82, 0.62]);
}

#[test]
fn ellesmereui_font_with_an_outline_a_primary_button_s_dark_label_on_the_accent_drops_it_other_text_keeps_it_521() {
	let out = run_with(
		r#"
		stub.euiS.GetFont = function() return "Interface\\AddOns\\EllesmereUI\\media\\fonts\\Expressway.ttf", "OUTLINE" end
		Polestar.Set("ui.matchFont", true)
		local fs = UIParent:CreateFontString()
		T.Font(fs, "body")
		local load = W.Button(UIParent, "Load guide", nil, { primary = true })
		local tab = W.Button(UIParent, "Open in new tab", nil, {})
		T.Refresh()
		emit({ body = select(3, fs:GetFont()), primary = select(3, load.Label:GetFont()), other = select(3, tab.Label:GetFont()) })"#,
		"stub.withEllesmere()",
	);
	assert_eq!(out["body"], "OUTLINE", "text on the panels keeps EllesmereUI's outline");
	assert_eq!(out["other"], "OUTLINE", "so does a secondary button's light label");
	assert_eq!(out["primary"], "", "dark ink on the accent has no outline to smear it");
}

#[test]
fn ellesmereui_font_a_refresh_sets_the_text_again_a_frame_later_so_a_string_drawn_at_login_is_not_left_blank() {
	let out = run_with(
		r#"
		local fs = UIParent:CreateFontString()
		T.Font(fs, "body")
		fs:SetText("Innkeeper Heather")
		local sets = 0
		local set = fs.SetText
		fs.SetText = function(self, ...) sets = sets + 1 return set(self, ...) end
		T.Refresh()
		stub.advance(0.1)
		local ownFont = sets
		sets = 0
		Polestar.Set("ui.matchFont", true)
		local switched = sets
		stub.advance(0.1)
		sets = 0
		T.Refresh()
		local sameFrame = sets
		stub.advance(0.1)
		local later = sets - sameFrame
		sets = 0
		T.Refresh()
		T.Refresh()
		local syncTwo = sets
		stub.advance(0.1)
		emit({ ownFont = ownFont, switched = switched, sameFrame = sameFrame, later = later, twiceLater = sets - syncTwo, text = fs:GetText() })"#,
		"stub.withEllesmere()",
	);
	// A string's text is set again where its font changed (the switch to EllesmereUI's); a refresh that changes
	// no font leaves the strings as they are, but while the font is EllesmereUI's sets them again a frame later.
	assert_eq!(out["ownFont"], 0, "without EllesmereUI's font a refresh that changes no font sets nothing, nothing is queued");
	assert_eq!(out["switched"], 2, "EllesmereUI's font taken: the text set again at once");
	assert_eq!(out["sameFrame"], 0, "the same font: nothing set again at once");
	assert_eq!(out["later"], 2, "and once a frame later");
	assert_eq!(out["twiceLater"], 2, "refreshes in one frame share one later pass");
	assert_eq!(out["text"], "Innkeeper Heather");
}

// At the first login of a session an addon's font file may not be loaded where the first string takes it, and the
// text set in it stays blank until it is set again (#4560). This client draws a string blank when its text is set
// before its font's file has had a frame to load. Every addon-shipped face (Aurora's Inter, Fira Sans, Open Sans,
// a skin's own) sets the strings that took it first their text again once, a frame later, and strings that take it
// afterwards are left alone: the cost is the first paint's.
#[test]
fn a_face_not_loaded_at_first_paint_draws_its_strings_once_set_again_a_frame_later_whichever_the_face() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::name("Polestar"), Addon::Files("Polestar_Skins".into(), vec!["Skins/Aurora/Aurora.lua".into()])],
		login: true,
		script: r#"
		local T = Polestar.Theme
		local first, drawn, sets = {}, {}, {}
		-- A face is loaded once a frame has passed since a string first took it.
		local function loaded(path) return first[path] ~= nil and stub.now > first[path] end
		local function watch(fs)
			local setFont, setText = fs.SetFont, fs.SetText
			fs.SetFont = function(self, path, ...)
				if first[path] == nil then first[path] = stub.now end
				return setFont(self, path, ...)
			end
			fs.SetText = function(self, text, ...)
				sets[self] = (sets[self] or 0) + 1
				setText(self, text, ...)
				drawn[self] = loaded((self:GetFont())) and text or ""
			end
			return fs
		end
		local function make(path)
			local fs = watch(UIParent:CreateFontString())
			if path then T.SetFace(fs, path, 12, "") end
			fs:SetText("Innkeeper Heather")
			return fs
		end
		-- Aurora: its Inter, through the theme.
		Polestar.Set("ui.skin", "aurora")
		local aurora = watch(UIParent:CreateFontString())
		T.Font(aurora, "body")
		aurora:SetText("Innkeeper Heather")
		local media = "Interface\\AddOns\\Polestar\\Media\\Fonts\\"
		local faces = {
			media .. "FiraSans-Medium.ttf",
			media .. "OpenSans-Regular.ttf",
			"Interface\\AddOns\\Polestar_Skins\\Skins\\Hairline\\Fonts\\BarlowSemiCondensed-Regular.ttf",
			"Interface\\AddOns\\SomeSkin\\Fonts\\Own.ttf",
		}
		local strings = { aurora }
		for _, path in ipairs(faces) do strings[#strings + 1] = make(path) end
		local out = { auroraFace = (aurora:GetFont()), blank = {}, drawn = {} }
		for i, fs in ipairs(strings) do out.blank[i] = drawn[fs] end
		stub.advance(0.1)
		for i, fs in ipairs(strings) do out.drawn[i] = drawn[fs] end
		-- A string taking a face after its first frame: set once, as it was.
		local late = make(faces[1])
		out.lateSets = sets[late]
		stub.advance(0.1)
		out.lateSetsAfter = sets[late]
		out.lateDrawn = drawn[late]
		-- The client's own font is always loaded: never set again.
		local game = watch(UIParent:CreateFontString())
		T.SetFace(game, "Fonts\\FRIZQT__.TTF", 12, "")
		game:SetText("Innkeeper Heather")
		stub.advance(0.1)
		out.gameSets = sets[game]
		emit(out)"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["auroraFace"], "Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-Medium.ttf", "Aurora draws in the bundled Inter");
	assert_eq!(out["blank"], json!(vec![json!(""); 5]), "set before the faces had loaded, every string stood blank");
	assert_eq!(out["drawn"], json!(vec![json!("Innkeeper Heather"); 5]), "and each drew once its text was set again a frame later");
	assert_eq!(out["lateSets"], 1);
	assert_eq!(out["lateSetsAfter"], 1, "a string taking a face that has had its frame is not set again");
	assert_eq!(out["lateDrawn"], "Innkeeper Heather");
	assert_eq!(out["gameSets"], 1, "the client's own fonts are not waited for");
}

// The class colour as the accent: it follows the player's class, lifted until it reads as text (shaman blue is
// too dark on the night grounds as it is), and it is one source among three: your own colour, your class's,
// EllesmereUI's; choosing one turns the others off.
#[test]
fn class_colour_accent_follows_the_class_lifted_to_read_and_takes_turns_with_your_own_accent_and_ellesmereui_s() {
	let out = run_with(
		r#"
		UnitClass = function() return "Shaman", "SHAMAN", 7 end
		local raw = RAID_CLASS_COLORS.SHAMAN
		Polestar.Set("ui.classAccent", true)
		local shaman = { T.Accent() }
		local pal = T.Palette()
		local panel = pal.panel
		local follows = { class = T.FollowsClassAccent(), eui = T.FollowsEllesmereAccent(), match = Polestar.Get("ui.matchAccent") }
		Polestar.Set("ui.accent", { 1, 0.5, 0 })
		local own = { class = Polestar.Get("ui.classAccent"), accent = { T.Accent() } }
		Polestar.Set("ui.classAccent", true)
		local back = { accent = Polestar.Get("ui.accent"), live = { T.Accent() } }
		emit({ raw = { raw.r, raw.g, raw.b }, shaman = shaman, panel = { panel[1], panel[2], panel[3] }, follows = follows, own = own, back = back })"#,
		"stub.withEllesmere()",
	);
	assert!(contrast(&out["raw"], &out["panel"]) < 4.5, "raw shaman blue does not read on the panel");
	let lifted = contrast(&out["shaman"], &out["panel"]);
	assert!(lifted >= 4.5, "lifted to {lifted:.2}:1");
	assert!(out["shaman"][2].as_f64().unwrap() > out["shaman"][0].as_f64().unwrap(), "still blue");
	assert_eq!(out["follows"], json!({ "class": true, "eui": false, "match": false }), "turning it on stops following EllesmereUI");
	assert_eq!(out["own"], json!({ "class": false, "accent": [1, 0.5, 0] }), "your own accent turns it off");
	assert_eq!(out["back"]["accent"], false, "turning it on again drops your own accent");
	assert_eq!(round(&out["back"]["live"]), round(&out["shaman"]));
}

#[test]
fn anim_onupdate_exists_only_while_a_tween_runs_retargeting_reuses_the_record() {
	let out = run(r#"
		local A = Polestar.Anim
		local f = CreateFrame("Frame")
		A.To(f, "alpha", 0, 1, 0.2, "out")
		local running = A.Active()
		stub.advance(0.1)
		local mid = f:GetAlpha()
		local rec = f.psTweens.alpha
		A.To(f, "alpha", f:GetAlpha(), 0.5, 0.2)
		local reused = f.psTweens.alpha == rec and A.Active() == 1
		local done = false
		A.To(f, "width", 10, 100, 0.2, "out", function() done = true end)
		stub.advance(0.5)
		Polestar.Set("ui.reduceMotion", true)
		A.To(f, "width", 0, 50, 0.2)
		local snapped = f:GetWidth()
		emit({ running = running, mid = mid, reused = reused, done = done, final = f:GetAlpha(), width = snapped, active = A.Active() })"#);
	assert_eq!(out["running"], 1);
	let mid = out["mid"].as_f64().unwrap();
	assert!(mid > 0.5 && mid < 1.0, "ease-out is past halfway at half time ({mid})");
	assert_eq!(out["reused"], true);
	assert_eq!(out["done"], true);
	assert_eq!(out["final"], 0.5);
	assert_eq!(out["width"], 50, "reduced motion: movement lands at once");
	assert_eq!(out["active"], 0);
}

// Every texture the UI sets must exist on disk, or the client draws a green box. The skin picker's cards
// (Theme/SkinPicker.lua) draw each of the game's looks in the client's own art (Theme/GameSkins.lua) whatever skin
// is in use: there, and only there, the client's files stand beside Polestar's own.
#[test]
fn every_texture_the_ui_shows_and_every_goal_verb_icon_exists_as_a_valid_tga() {
	let verbs = [
		"accept", "turnin", "complete", "kill", "collect", "goto", "talk", "interact", "use", "sethome", "hearth", "getfp", "fly", "train", "buy", "vendor", "level", "note", "skill", "learn",
		"craft", "rep", "explore", "achieve",
	];
	let list = verbs.iter().map(|v| format!("\"{v}\"")).collect::<Vec<_>>().join(", ");
	let script = String::new()
		+ r#"
		local GF, UI = Polestar.UI.GuideFrame, Polestar.UI
		local seen, cardArt = {}, {}
		local OWN = "Interface\\AddOns\\Polestar\\Media\\UI\\"
		-- A picker card's frames: the frame a card (or a skin's window alone) is drawn on carries psSkinCard.
		local function onCard(f)
			while f do
				if rawget(f, "psSkinCard") then return true end
				f = f.parent
			end
			return false
		end
		local function collect()
			for _, f in ipairs(stub.frames) do
				for _, r in ipairs(f.regions) do
					local t = r.texture
					if type(t) == "string" then
						if t:sub(1, #OWN) ~= OWN and onCard(f) then cardArt[t] = true else seen[t] = true end
					end
				end
			end
		end
		collect()
		uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 }, { uistub.stormwindRep, 2 } }, 1); collect()
		uistub.setStep(4); collect()
		uistub.setStep(8); collect()
		Polestar.Fire("GUIDE_OUTLEVELED", uistub.elwynn, "forever/alliance/02-westfall"); collect()
		GF.menuButton:Click(); collect()
		Polestar.Set("ui.compact", true); collect()
		Polestar.Set("ui.style", "transparent"); collect()
		uistub.complete(); collect()
		Polestar.Engine.SetGuide(nil); collect()
		UI.ShowPicker(); collect()
		UI.LoadOptions()
		for _, p in ipairs(UI.Options.Pages()) do
			UI.ShowOptions(p.key); collect()
			for _, t in ipairs(p.tabs) do UI.Options.Select(p.key, t); collect() end
		end
		for _, v in ipairs({ "#
		+ &list
		+ r#" }) do seen[T.VerbIcon(v)] = true end
		local out, art = {}, {}
		for p in pairs(seen) do out[#out + 1] = p end
		for p in pairs(cardArt) do art[#art + 1] = p end
		table.sort(out)
		table.sort(art)
		emit({ seen = out, cardArt = art })"#;
	let out = run(&script);
	let list = |k: &str| -> Vec<String> { out[k].as_array().cloned().unwrap_or_default().iter().map(|p| p.as_str().unwrap().to_string()).collect() };
	let (paths, card_art) = (list("seen"), list("cardArt"));
	let paths: Vec<&str> = paths.iter().map(|p| p.as_str()).collect();
	let prefix = "Interface\\AddOns\\Polestar\\Media\\UI\\";
	let ours: Vec<&str> = paths.iter().filter_map(|p| p.strip_prefix(prefix)).collect();
	let others: Vec<&str> = paths.iter().copied().filter(|p| !p.starts_with(prefix)).collect();
	assert_eq!(others, Vec::<&str>::new(), "the UI only uses its own textures");
	assert!(!card_art.is_empty(), "the game looks' picker cards draw the client's art");
	for p in &card_art {
		assert!(p.starts_with("Interface\\") && !p.starts_with("Interface\\AddOns\\"), "a picker card draws the client's own files, never another addon's: {p}");
	}
	for v in verbs {
		assert!(ours.contains(&format!("icon-{v}").as_str()));
	}
	for n in ["emblem", "wordmark", "band", "watermark"] {
		assert!(ours.contains(&n), "{n} is used");
	}
	let mut missing: Vec<&str> = Vec::new();
	for n in &ours {
		let file = addons_dir().join("Polestar").join("Media").join("UI").join(format!("{n}.tga"));
		if !file.exists() {
			missing.push(n);
			continue;
		}
		let b = std::fs::read(&file).unwrap();
		let w = u16::from_le_bytes([b[12], b[13]]);
		let h = u16::from_le_bytes([b[14], b[15]]);
		assert_eq!(b[2], 2, "{n}: uncompressed true-colour");
		assert!((w & w.wrapping_sub(1)) == 0 && (h & h.wrapping_sub(1)) == 0, "{n} is {w}x{h}");
		let opaque = b.iter().skip(18 + 3).step_by(4).filter(|&&x| x > 0).count();
		assert!(opaque > 0, "{n} is empty");
	}
	assert_eq!(missing, Vec::<&str>::new());
	assert!(ours.len() > 40, "the UI uses {} textures", ours.len());
}

// Dark ink on the accent fill smears under a drop shadow; light text on the night ground keeps its shadow. Both
// must survive a scheme change (every string's font is repainted) and a button switching between the two looks.
#[test]
fn a_primary_button_label_has_no_drop_shadow_a_secondary_one_keeps_it_across_scheme_changes_and_toggles() {
	let out = run(r#"
		local parent = UIParent
		local primary = W.Button(parent, "Open in new tab", nil, { primary = true, icon = "plus" })
		local secondary = W.Button(parent, "Load guide")
		local function alpha(b) local _, _, _, a = b.Label:GetShadowColor() return a end
		local out = { primary = alpha(primary), secondary = alpha(secondary) }
		Polestar.Set("ui.scheme", "night")
		out.primaryAfterScheme, out.secondaryAfterScheme = alpha(primary), alpha(secondary)
		primary.psPrimary, secondary.psPrimary = false, true
		W.RepaintButton(primary); W.RepaintButton(secondary)
		out.demoted, out.promoted = alpha(primary), alpha(secondary)
		emit(out)"#);
	assert_eq!(out["primary"], 0);
	assert_eq!(out["primaryAfterScheme"], 0);
	assert_eq!(out["promoted"], 0);
	for k in ["secondary", "secondaryAfterScheme", "demoted"] {
		assert!(out[k].as_f64().unwrap() > 0.5, "{k}: {}", out[k]);
	}
}

#[test]
fn w_link_an_address_in_the_accent_with_no_box_under_the_cursor_the_text_colour_an_accent_underline_and_click_to_copy_a_click_runs_its_action() {
	let out = run(r#"
		local parent = UIParent
		local clicked = 0
		local link = W.Link(parent, "discord.gg/example", function() clicked = clicked + 1 end, { role = "note" })
		local function rgb(r, g, b) return { r, g, b } end
		local out = { text = link.Label:GetText(), width = link:GetWidth() > 0, height = link:GetHeight(),
			atRest = rgb(link.Label:GetTextColor()), accent = rgb(T.Color("accent")), line = link.Line:IsShown(),
			skinned = link.psSkin ~= nil }
		stub.RunScript(link, "OnEnter")
		out.hover = { color = rgb(link.Label:GetTextColor()), textColor = rgb(T.Color("text")), line = link.Line:IsShown(),
			lineColor = rgb(link.Line:GetVertexColor()), tip = GameTooltip.owner == link and GameTooltip:IsShown() }
		stub.RunScript(link, "OnLeave")
		out.left = { color = rgb(link.Label:GetTextColor()), line = link.Line:IsShown() }
		link:Click()
		out.clicked = clicked
		W.SetLinkText(link, "a much longer address than before")
		out.grew = link:GetWidth() > 0 and link.Label:GetText()
		emit(out)"#);
	assert_eq!(out["text"], "discord.gg/example");
	assert_eq!(out["width"], true);
	assert_eq!(out["height"], 20);
	assert_eq!(out["atRest"], out["accent"], "the accent at rest");
	assert_eq!(out["line"], false);
	assert_eq!(out["skinned"], false, "no box");
	assert_eq!(out["hover"]["color"], out["hover"]["textColor"], "the text colour under the cursor");
	assert_eq!(out["hover"]["line"], true);
	assert_eq!(out["hover"]["lineColor"], out["accent"], "an accent underline");
	assert_eq!(out["hover"]["tip"], true);
	assert_eq!(out["left"], json!({ "color": out["accent"].clone(), "line": false }));
	assert_eq!(out["clicked"], 1);
	assert_eq!(out["grew"], "a much longer address than before");
}

// The skins (Theme.lua, "Skins"): the handoff's tokens as given, their fonts, sizes and glyphs, and a window
// repainted from one skin to the next and back.
#[test]
fn skins_polestar_by_default_halo_and_hearth_bring_their_tokens_fonts_sizes_and_glyphs_your_own_accent_still_wins() {
	let out = run(r#"
		local function c(name) return { T.Color(name) } end
		local out = { key = T.SkinKey(), choices = {} }
		for i, ch in ipairs(T.SkinChoices()) do out.choices[i] = ch.value end
		out.houseRow, out.houseHero = T.Metric("row", 40), select(2, T.FontSpec("hero"))
		Polestar.Set("ui.skin", "halo")
		out.halo = { key = T.SkinKey(), accent = c("accent"), text = c("text"), textDim = c("textDim"), npc = c("npc"), quest = c("quest"),
			veil = c("veil"), veilWindow = c("veilWindow"), menuBg = c("menuBg"), accentLine = c("accentLine"), manual = c("manual"),
			skipped = c("skipped"), success = c("success"), row = T.Metric("row", 40), font = { T.FontSpec("hero") }, icon = T.Icon("bug") }
		Polestar.Set("ui.accent", { 0.2, 0.6, 1 })
		out.ownAccent = c("accent")
		Polestar.Set("ui.accent", nil)
		Polestar.Set("ui.font", "inter")
		out.haloInter = (T.FontSpec("body"))
		Polestar.Set("ui.font", nil)
		Polestar.Set("ui.skin", "hearth")
		out.hearth = { key = T.SkinKey(), title = c("title"), text = c("text"), textMuted = c("textMuted"), accent = c("accent"), ember = c("ember"),
			success = c("success"), selected = c("selected"), windowEdge = c("windowEdge"), npc = c("npc"), game = T.GameSkin(),
			row = T.Metric("row", 40), font = (T.FontSpec("body")), menuRow = T.Metric("menuRow", 26), foot = T.Metric("guideFoot", 26) }
		Polestar.Set("ui.skin", "nonsense")
		out.unknown = T.SkinKey()
		Polestar.Set("ui.skin", "forever")
		out.savedForever = T.SkinKey()
		emit(out)"#);
	assert_eq!(out["key"], "polestar");
	assert_eq!(out["choices"], json!(["polestar", "halo", "hearth", "forever", "blizzard", "classic"]));
	assert_eq!(out["houseRow"], 40);
	assert_eq!(out["houseHero"], 26, "the house ladder is unchanged");
	let h = &out["halo"];
	assert_eq!(h["key"], "halo");
	assert_eq!(round(&h["accent"]), vec![1.0, 0.82, 0.0, 1.0], "#FFD100");
	assert_eq!(round(&h["text"]), vec![0.957, 0.937, 0.902, 1.0], "#F4EFE6");
	assert_eq!(round(&h["textDim"]), vec![0.761, 0.725, 0.663, 1.0], "#C2B9A9");
	assert_eq!(round(&h["npc"]), vec![0.549, 0.796, 1.0, 1.0], "#8CCBFF");
	assert_eq!(round(&h["quest"]), vec![1.0, 0.878, 0.478, 1.0], "#FFE07A");
	assert_eq!(round(&h["veil"]), vec![0.031, 0.024, 0.016, 0.6], "#080604 at 60 %");
	assert_eq!(round(&h["veilWindow"])[3], 0.84);
	assert_eq!(round(&h["menuBg"])[3], 1.0, "menus solid");
	assert_eq!(round(&h["accentLine"]), vec![1.0, 0.82, 0.0, 0.35]);
	assert_eq!(round(&h["manual"]), vec![0.706, 0.612, 1.0, 1.0], "#B49CFF");
	assert_eq!(round(&h["skipped"]), vec![0.361, 0.784, 0.839, 1.0], "#5CC8D6");
	assert_eq!(round(&h["success"]), vec![0.373, 0.816, 0.408, 1.0], "#5FD068");
	assert_eq!(h["row"], 34);
	assert_eq!(h["font"], json!(["Interface\\AddOns\\Polestar\\Media\\Fonts\\FiraSans-SemiBold.ttf", 24, ""]), "Fira Sans, Hero 24");
	assert_eq!(h["icon"], "flag", "the report flag");
	assert_eq!(round(&out["ownAccent"])[..3], [0.2, 0.6, 1.0], "your own accent wins in a skin");
	assert_eq!(out["haloInter"], "Interface\\AddOns\\Polestar\\Media\\Fonts\\Inter-Medium.ttf", "a font picked by hand wins");
	let b = &out["hearth"];
	assert_eq!(b["key"], "hearth");
	assert_eq!(round(&b["title"]), vec![1.0, 0.851, 0.627, 1.0], "the firelit gold, #FFD9A0");
	assert_eq!(round(&b["text"]), vec![0.961, 0.914, 0.827, 1.0], "parchment, #F5E9D3, not white");
	assert_eq!(round(&b["textMuted"]), vec![0.702, 0.616, 0.475, 1.0], "#B39D79");
	assert_eq!(round(&b["accent"]), vec![1.0, 0.58, 0.251, 1.0], "the ember accent, #FF9440");
	assert_eq!(round(&b["ember"]), vec![1.0, 0.478, 0.18, 1.0], "the ember light, #FF7A2E");
	assert_eq!(round(&b["success"]), vec![0.561, 0.839, 0.431, 1.0], "a leaf green, #8FD66E");
	assert_eq!(round(&b["selected"]), vec![1.0, 0.58, 0.251, 0.12], "an ember wash marks the selected row");
	assert_eq!(round(&b["windowEdge"]), vec![0.478, 0.29, 0.133, 1.0], "a copper hairline, #7A4A22");
	assert_eq!(round(&b["npc"]), vec![0.58, 0.79, 1.0, 1.0], "the shared subject colours stay");
	assert_eq!(b["game"], false, "Hearth draws Polestar's own controls");
	assert_eq!(b["row"], 32);
	assert_eq!(b["menuRow"], 24);
	assert_eq!(b["foot"], 20, "the house's slim footer, not the game's 14-high status bar");
	assert_eq!(b["font"], "Fonts\\FRIZQT__.TTF", "the game's font");
	assert_eq!(out["unknown"], "polestar", "an unknown skin is the house style");
	assert_eq!(out["savedForever"], "forever", "a saved \"forever\" choice draws the WoW Forever skin again (#306)");
}

#[test]
fn skins_a_window_repaints_from_the_house_style_to_halo_veil_no_fill_to_hearth_board_ember_light_and_back_live() {
	let out = run(r#"
		-- A window of Polestar's own (frames a test makes stand for the game's): the Guides window, as the settings
		-- window keeps the house style in every skin (#5976).
		Polestar.UI.ShowPicker()
		local f = PolestarPicker
		local function state()
			local d = f.psSkin
			local k = d.kit or {}
			return { bg = d.bg ~= nil and d.bg:IsShown(), veil = d.veil ~= nil and d.veil:IsShown(),
				board = k.board ~= nil and k.board:IsShown(), ember = k.ember ~= nil and k.ember:IsShown(),
				border = f.psBorder ~= nil and f.psBorder[1]:IsShown(), shadow = f.psShadow ~= nil and f.psShadow:IsShown() }
		end
		local out = { house = state() }
		Polestar.Set("ui.skin", "halo")
		out.halo = state()
		local v = f.psSkin.veil
		local _, _, _, a = v.parts[5]:GetVertexColor()
		out.veilAlpha = a
		Polestar.Set("ui.skin", "hearth")
		out.hearth = state()
		local k = f.psSkin.kit
		out.emberColor = { k.ember:GetVertexColor() }
		out.emberBlend = k.ember.blend
		out.emberCoords = k.ember.texCoord
		out.emberHeight = k.ember:GetHeight()
		out.borderColor = { f.psBorder[1]:GetVertexColor() }
		Polestar.Set("ui.skin", "polestar")
		out.back = state()
		emit(out)"#);
	let house = json!({ "bg": true, "veil": false, "board": false, "ember": false, "border": true, "shadow": true });
	assert_eq!(out["house"], house);
	assert_eq!(out["halo"], json!({ "bg": false, "veil": true, "board": false, "ember": false, "border": false, "shadow": false }), "Halo: the soft veil alone");
	// The big windows' veil (84 %) scaled by the window's opacity against its default 94 %: a big window (W.Shell)
	// is opaque whatever ui.bgOpacity says, so 0.84 / 0.94.
	assert_eq!((out["veilAlpha"].as_f64().unwrap() * 100.0).round() / 100.0, 0.89, "the big windows' veil, at full opacity");
	assert_eq!(
		out["hearth"],
		json!({ "bg": false, "veil": false, "board": true, "ember": true, "border": true, "shadow": true }),
		"Hearth: its own gradient board (the house fill stays flat and hidden), the ember light, the copper hairline and the house shadow"
	);
	let ember = round(&out["emberColor"]);
	assert_eq!(&ember[..3], &[1.0, 0.478, 0.18], "the light is the ember token");
	assert!((0.1..=0.2).contains(&ember[3]), "a big window glows softly ({})", ember[3]);
	assert_eq!(out["emberBlend"], "ADD");
	assert_eq!(round(&out["emberCoords"]), vec![0.0, 1.0, 0.5, 1.0], "the lower half of the glow: brightest at the top edge, fading down");
	assert_eq!(out["emberHeight"], 120);
	assert_eq!(round(&out["borderColor"])[..3], [0.478, 0.29, 0.133], "the copper hairline by default");
	assert_eq!(out["back"], house, "back to the house style, as it was");
}

// #353: Polestar's faces have no Chinese or Hangul; text with them takes the client's font for that script,
// unless the client's locale already draws it.
#[test]
fn fonts_a_chinese_or_korean_name_takes_the_client_s_font_for_its_script_and_back_when_the_text_changes_353() {
	let out = run(r#"
		local GF = Polestar.UI.GuideFrame
		local fs = W.Text(GF.parts.nav, "hero", "text")
		local function face() return (fs:GetFont()) end
		local out = { latin = face() }
		fs:SetText("Hello, 张伟"); out.han = face()
		fs:SetText("Hello, 김민준"); out.hangul = face()
		fs:SetFormattedText("%s, %s", "Hello", "Tom — Привет"); out.back = face()
		Polestar.Set("ui.skin", "halo"); fs:SetText("Hello, 张伟"); Polestar.Set("ui.skin", "polestar"); out.repaint = face()
		GetLocale = function() return "zhCN" end
		fs:SetText("A"); fs:SetText("Hello, 张伟"); out.zhCN = face()
		fs:SetText("Hello, 김민준"); out.zhCNHangul = face()
		GetLocale = function() return "enUS" end
		uistub.player.name = "张伟"
		Polestar.UI.Welcome.Show("welcome")
		for _, f in ipairs(stub.frames) do
			for _, r in ipairs(f.regions) do
				if r.text == "Hello, 张伟" or (r.GetText and r:GetText() == "Hello, 张伟" and r ~= fs) then out.welcome = (r:GetFont()) end
			end
		end
		emit(out)"#);
	assert!(!is_match(text(&out["latin"]), r"ARKai|2002"));
	assert_eq!(out["han"], "Fonts\\ARKai_T.ttf");
	assert_eq!(out["hangul"], "Fonts\\2002.TTF");
	assert_eq!(out["back"], out["latin"], "Latin and Cyrillic go back to the face");
	assert_eq!(out["repaint"], "Fonts\\ARKai_T.ttf", "a skin change keeps it");
	assert!(!is_match(text(&out["zhCN"]), r"ARKai_T"), "a Chinese client draws it in its own font");
	assert_eq!(out["zhCNHangul"], "Fonts\\2002.TTF");
	assert_eq!(out["welcome"], "Fonts\\ARKai_T.ttf", "the welcome page's greeting");
}

// The Guiding Stars page (UI/Thanks.lua) names a translator credited as 山猫 (data/credits.json maps the login
// YamanNekon to it): on every client the name is drawn in a font that has its glyphs, the client's own on a
// Chinese client, the game's Chinese font everywhere else (#353's script fallback), both on a podium and in a
// mixed line of Latin and Cyrillic names.
#[test]
fn guiding_stars_a_chinese_contributor_name_is_drawn_in_a_chinese_font_on_every_client() {
	let faces = |locale: &str| {
		run_with(
			r#"
			Polestar.Credits = { supporters = { "Xaden Ryan" }, contributors = {
				{ name = "山猫", prs = 3 }, { name = "CDVolvik", prs = 2 }, { name = "Пётр", prs = 1 } } }
			Polestar.UI.ShowOptions("thanks")
			local out = {}
			for _, f in ipairs(stub.frames) do
				for _, r in ipairs(f.regions) do
					local t = r.GetText and r:GetText()
					if type(t) == "string" and t:find("山猫", 1, true) and r:IsVisible() then
						out[#out + 1] = { text = t, font = (r:GetFont()) }
					end
				end
			end
			emit(out)"#,
			&format!("function GetLocale() return \"{locale}\" end"),
		)
	};
	for locale in ["enUS", "deDE", "frFR", "esES", "ptBR", "ruRU", "koKR"] {
		let out = faces(locale);
		let drawn = out.as_array().unwrap();
		assert!(!drawn.is_empty(), "{locale}: the name is on the page");
		for d in drawn {
			assert_eq!(d["font"], "Fonts\\ARKai_T.ttf", "{locale}: {}", d["text"]);
		}
	}
	for locale in ["zhCN", "zhTW"] {
		let out = faces(locale);
		let drawn = out.as_array().unwrap();
		assert!(!drawn.is_empty(), "{locale}: the name is on the page");
		for d in drawn {
			assert!(!is_match(text(&d["font"]), r"Polestar\\Media\\Fonts"), "{locale}: the client's own font, not a bundled Latin face: {}", d["font"]);
		}
	}
}

// The game's looks (Theme/Looks/GameSkins.lua): each draws its own art source, and a window (the Guides window: the
// settings window keeps the house style, #5976) taken through all three comes back to the house style as it was.
#[test]
fn skins_wow_forever_draws_the_client_s_atlas_blizzard_the_retail_sheet_classic_the_vanilla_dialog_a_window_goes_through_them_and_back() {
	let out = run_with(
		r#"
		T._testShowHidden = true
		Polestar.UI.ShowPicker()
		local f = PolestarPicker
		local function state()
			local d = f.psSkin
			return { bg = d.bg ~= nil and d.bg:IsShown(), veil = d.veil ~= nil and d.veil:IsShown(),
				border = f.psBorder ~= nil and f.psBorder[1]:IsShown(), shadow = f.psShadow ~= nil and f.psShadow:IsShown(),
				metal = d.kit ~= nil and d.kit.metalArt ~= nil and d.kit.metal:IsShown() and d.kit.metalArt[1]:IsShown() or false,
				dialog = d.kit ~= nil and d.kit.dialog ~= nil and d.kit.dialog:IsShown() or false }
		end
		local out = { house = state() }
		Polestar.Set("ui.skin", "forever")
		out.forever = state()
		out.foreverCorner = f.psSkin.kit.metalArt[1].texture
		out.title = f.psSkin.kit.title:GetText()
		out.game = T.GameSkin()
		-- The frame's own close button and drag strip; the shell's close steps aside.
		out.close = { frame = f.psSkin.kit.closeButton:IsShown(), shell = f.Close:IsShown() }
		out.drag = f.psSkin.kit.drag:IsShown()
		Polestar.Set("ui.skin", "blizzard")
		out.blizzard = state()
		out.blizzardCorner = f.psSkin.kit.metalArt[1].texture
		Polestar.Set("ui.skin", "classic")
		out.classic = state()
		out.classicEdge = f.psSkin.kit.dialogArt and f.psSkin.kit.dialogArt[1]:IsShown() and f.psSkin.kit.dialogArt[1].texture
		out.classicPlate = f.psSkin.kit.plate:IsShown() and f.psSkin.kit.plate.texture
		Polestar.Set("ui.skin", "polestar")
		out.back = state()
		out.houseGame = T.GameSkin()
		emit(out)"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 95, height = 95 }
		end }"#,
	);
	assert_eq!(out["foreverCorner"], "atlas:UI-Frame-Metal-CornerTopLeft", "Forever: the client's own art for the atlas");
	assert_eq!(out["title"], "Polestar", "the title on the metal bar");
	assert_eq!(out["game"], true);
	assert_eq!(out["close"], json!({ "frame": true, "shell": false }), "the close button sits on the frame corner");
	assert_eq!(out["drag"], true, "the title bar drags the window");
	assert_eq!(out["blizzardCorner"], 2406979, "Blizzard: the retail sheet by file ID (Theme/Looks/GameArt.lua)");
	assert_eq!(out["forever"]["metal"], true);
	assert_eq!(out["blizzard"]["metal"], true);
	assert_eq!(json!({ "metal": out["classic"]["metal"].clone(), "dialog": out["classic"]["dialog"].clone() }), json!({ "metal": false, "dialog": true }), "Classic: the dialog box, no metal");
	assert_eq!(out["classicEdge"], "Interface\\DialogFrame\\UI-DialogBox-Border", "Classic: the dialog border drawn piece by piece from its edge file");
	assert_eq!(out["classicPlate"], "Interface\\DialogFrame\\UI-DialogBox-Header", "Classic: the header plate on the top edge");
	assert_eq!(out["back"], out["house"], "back to the house style, as it was");
	assert_eq!(out["houseGame"], false);
}

// #312: Forever's tab art is an outline. On the guide window's strip its top and left ran along the window's
// edge, which left the active tab's right side as a lone line. The strip is 30 high there and every tab's
// outline stops 6 under the window's edge (the frame's 3-unit line, then air) and 5 in from the tab's sides,
// so it rises from the strip's foot and closes as a tab does: the active one in the active outline, the rest
// 3 lower in theirs; the Settings divider runs along the strip's foot; the Guides window's tabs keep the client's
// own sizes.
#[test]
fn skins_on_forever_the_guide_strip_s_tabs_keep_their_outline_clear_of_the_window_s_edge_312() {
	let out = run_with(
		r#"
		T._testShowHidden = true
		local GF = Polestar.UI.GuideFrame
		Polestar.Set("ui.skin", "forever")
		uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 } }, 1)
		local function art(b)
			local k = b.psSkin and b.psSkin.kit or {}
			local lit, three, host = k.tabLit, k.tabArt, k.tab
			local _, _, _, x = host:GetPoint(1)
			return { lit = lit ~= nil and lit:IsShown() and lit.atlas or lit and lit:IsShown() and lit.texture or false,
				outline = three ~= nil and three[2]:IsShown() and three[2].texture or false,
				h = host:GetHeight(), clear = b:GetHeight() - host:GetHeight(), inset = x }
		end
		local out = { active = art(GF.tabs[1]), rest = art(GF.tabs[2]), strip = GF.parts.strip:GetHeight() }
		local line = GF.parts.strip.psSkin.kit.stripLine
		local p, _, rp, x = line:GetPoint(1)
		out.line = { line:IsShown() and line.texture, p, rp, x, line:GetHeight() }
		uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 } }, 2)
		out.moved = { first = art(GF.tabs[1]).outline, second = art(GF.tabs[2]).outline }
		-- the Guides window's tabs are not on the window's edge: the tab outline as the client draws it
		Polestar.UI.ShowPicker()
		out.options = {}
		for _, t in ipairs(PolestarPicker.tabButtons) do
			if t:IsShown() then out.options[#out.options + 1] = art(t) end
		end
		emit(out)"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 7, height = 26 }
		end }"#,
	);
	assert_eq!(out["strip"], 30, "Forever's strip is 30 high");
	assert_eq!(out["active"], json!({ "lit": false, "outline": "atlas:Options_Tab_Active_Middle", "h": 24, "clear": 6, "inset": 5 }), "the active outline 6 under the edge, 5 in");
	assert_eq!(out["rest"], json!({ "lit": false, "outline": "atlas:Options_Tab_Middle", "h": 21, "clear": 9, "inset": 5 }), "a resting tab 3 lower");
	assert_eq!(out["line"], json!(["atlas:Options_HorizontalDivider", "BOTTOMLEFT", "BOTTOMLEFT", 4, 1]), "the Settings divider along the strip's foot");
	assert_eq!(out["moved"], json!({ "first": "atlas:Options_Tab_Middle", "second": "atlas:Options_Tab_Active_Middle" }));
	let options = out["options"].as_array().unwrap();
	assert!(options.len() > 1);
	assert!(options.iter().all(|t| t["lit"] == false && truthy(&t["outline"]) && t["inset"] == 0), "outline tabs at the client's own place");
	assert!(options.iter().any(|t| t["outline"] == "atlas:Options_Tab_Active_Middle" && t["h"] == 26), "the active one in the active outline, 26 high");
	assert!(options.iter().any(|t| t["outline"] == "atlas:Options_Tab_Middle" && t["h"] == 23), "a resting one 23 high");
}

// #306: three Forever-skin guide-window bugs confirmed in game by Fitz (rc1).
// (a) body bleed and (b) progress bar offsets are open; fixes deferred to a later release (see #306).
// (c) Hover plates covering button content: plateLit, cardLit, navHover were HIGHLIGHT BLEND (opaque); changed
//     to ADD so hover brightens without hiding.
#[test]
fn skins_forever_hover_plates_use_add_blend_306c() {
	let out = run_with(
		r#"
		T._testShowHidden = true
		local GF = Polestar.UI.GuideFrame
		Polestar.Set("ui.skin", "forever")
		uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
		GF.PaintProgress(true)

		-- (c) hover blend mode
		local cardBtn = CreateFrame("Button")
		T.SKIN_PAINT.forever.button(cardBtn)
		local cl = cardBtn.psSkin and cardBtn.psSkin.kit and cardBtn.psSkin.kit.cardLit
		local navRow = CreateFrame("Button")
		T.KitRowLit(navRow, true, "navLit", 0)
		local hv = navRow.psSkin and navRow.psSkin.kit and navRow.psSkin.kit.navLitHover
		local pl = GF.parts.nav.Prev.psSkin and GF.parts.nav.Prev.psSkin.kit and GF.parts.nav.Prev.psSkin.kit.plateLit

		emit({ cardBlend = cl and cl[2] and cl[2].blend or false,
			navBlend  = hv and hv.blend or false,
			platBlend = pl and pl.blend or false })"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 110, height = 110 }
		end }"#,
	);
	assert_eq!(out["cardBlend"], "ADD", "cardLit ADD");
	assert_eq!(out["navBlend"], "ADD", "navHover ADD");
	assert_eq!(out["platBlend"], "ADD", "plateLit ADD");
}

// Classic (Theme/Looks/GameSkins.lua, 0.3.7): the vanilla files composed as the client composes them, every backdrop
// drawn piece by piece from its edge file (no BackdropTemplate frame, so the previews draw it too). A big window (the
// Guides window: the settings window keeps the house style, #5976) wears the dialog box with its header plate and its
// boxed sidebar; the guide window is a chat frame (the tooltip tile under the chat tab's rim, its tabs cut from the
// chat tab sheet, the XP bar's purple progress in the
// cast bar's frame); a toast and a menu are the game's tooltip; the slider wears its own border; the palette
// keeps the text ladder legible; back in the house style every piece is hidden.
#[test]
fn skins_classic_draws_the_dialog_box_the_chat_frame_and_the_tooltip_from_the_vanilla_files_with_no_backdrop_frames() {
	// Nav too: its transport alert is the toast it checks (uistub.realNav: the stub's Nav stands in for it).
	let out = run_files(
		&["Core/Core.xml", "Theme/Theme.xml", "Nav/Nav.xml", "UI/UI.xml"],
		r#"
		T._testShowHidden = true
		local GF = Polestar.UI.GuideFrame
		Polestar.Set("ui.skin", "classic")
		local out = { pal = T.Palette(), bg = { T.Color("bg") } }
		local function shown(t) return t ~= nil and t:IsShown() and (t.texture or true) or false end
		-- a big window: the dialog box, its plate, the boxed sidebar
		Polestar.UI.ShowPicker()
		local f = PolestarPicker
		local k = f.psSkin.kit
		out.dialog = { edge = shown(k.dialogArt and k.dialogArt[5]), coords = k.dialogArt and #k.dialogArt[5].texCoord, tile = shown(k.dialogTile),
			plate = shown(k.plate), title = k.title:GetText(), close = k.closeButton:IsShown(), shellClose = f.Close:IsShown() }
		local sk = f.Sidebar.psSkin.kit
		out.sidebar = { edge = shown(sk.tipEdge and sk.tipEdge[1]), tile = shown(sk.tipBg), grey = sk.tipEdge and { sk.tipEdge[1]:GetVertexColor() } }
		-- no BackdropTemplate frame anywhere in the kits
		local backdrops = 0
		for _, fr in ipairs(stub.frames) do if rawget(fr, "backdrop") then backdrops = backdrops + 1 end end
		out.backdrops = backdrops
		-- the guide window: the chat frame
		uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 } }, 1)
		local g = PolestarGuideFrame
		local gk = g.psSkin.kit
		out.guide = { rim = gk.rim ~= nil and gk.rim[1]:IsShown() and gk.rim[1].texture, tipEdge = shown(gk.tipEdge and gk.tipEdge[1]),
			tile = g.psSkin.bg.texture, tiled = g.psSkin.bg:GetHorizTile() }
		local function tab(b)
			local tk = b.psSkin and b.psSkin.kit or {}
			return { art = shown(tk.tabArt and tk.tabArt[2]), alpha = tk.tab and tk.tab:GetAlpha(), h = tk.tab and tk.tab:GetHeight() }
		end
		out.tabs = { active = tab(GF.tabs[1]), rest = tab(GF.tabs[2]) }
		local bar = GF.parts.foot.Status
		out.bar = { fill = bar:GetStatusBarTexture().texture, color = { bar:GetStatusBarTexture():GetVertexColor() },
			frame = shown(bar.psSkin.kit.statusNine and bar.psSkin.kit.statusNine[1]) }
		-- the current goal: the quest log's gold title highlight, as light at half strength
		for _, r in ipairs(GF.rows or {}) do
			local t = r.psSkin and r.psSkin.kit and r.psSkin.kit.rowLit
			if t and t:IsShown() then out.lit = { tex = t.texture, alpha = select(4, t:GetVertexColor()), blend = t.blend } end
		end
		-- a toast: the tooltip; a menu: the tooltip in the panel colour
		uistub.realNav.alerts.ShowSample()
		local a = PolestarAlert.psSkin.kit
		-- the chat tab's rim is eight pieces in the kit store (a house rim, a single texture, is not it)
		local chatRim = type(a.rim) == "table" and a.rim[1] ~= nil and a.rim[1].IsShown and a.rim[1]:IsShown() or false
		out.toast = { tipEdge = shown(a.tipEdge and a.tipEdge[1]), rim = chatRim }
		stub.RunScript(GF.menuButton, "OnClick", "LeftButton")
		local m = PolestarMenu.psSkin.kit
		out.menu = { edge = shown(m.tipEdge and m.tipEdge[1]), tile = shown(m.tipBg) }
		-- a slider row in a big window: its own border and tile, the round thumb
		W.Slider(f.Content or f, "Scale", "ui.pickerScale", 0.5, 1.5, 0.05)
		local slider
		for _, fr in ipairs(stub.frames) do if rawget(fr, "Slider") and rawget(fr, "Thumb") and fr.psSkin and fr.psSkin.kit and fr.psSkin.kit.trackEdge then slider = fr end end
		out.slider = slider and { edge = shown(slider.psSkin.kit.trackEdge[1]), tile = shown(slider.psSkin.kit.trackTile), tiled = slider.psSkin.kit.trackTile:GetHorizTile(), thumb = slider.Thumb.texture } or false
		-- back to the house style: every piece hidden
		Polestar.Set("ui.skin", "polestar")
		local function anyShown(t)
			if type(t) ~= "table" then return false end
			if t.IsShown then return t:IsShown() end
			for _, v in pairs(t) do if anyShown(v) then return true end end
			return false
		end
		out.back = { window = anyShown(k), guide = anyShown(gk), toast = anyShown(a) }
		emit(out)"#,
		"",
	);
	assert_legible("classic", &out["pal"]);
	assert_eq!(round(&out["bg"]), vec![0.051, 0.051, 0.11, 0.92], "the tooltip's navy as its tile draws it");
	assert_eq!(out["dialog"]["edge"], "Interface\\DialogFrame\\UI-DialogBox-Border", "the dialog border's top edge");
	assert_eq!(out["dialog"]["coords"], 8, "the top edge lies on its side in the strip: the corner form of SetTexCoord");
	assert_eq!(out["dialog"]["tile"], "Interface\\DialogFrame\\UI-DialogBox-Background");
	assert_eq!(out["dialog"]["plate"], "Interface\\DialogFrame\\UI-DialogBox-Header");
	assert_eq!(out["dialog"]["title"], "Polestar");
	assert_eq!(json!({ "close": out["dialog"]["close"].clone(), "shell": out["dialog"]["shellClose"].clone() }), json!({ "close": true, "shell": false }));
	assert_eq!(out["sidebar"]["edge"], "Interface\\Tooltips\\UI-Tooltip-Border", "the sidebar is the options list's box");
	assert_eq!(out["sidebar"]["tile"], "Interface\\Tooltips\\UI-Tooltip-Background");
	assert_eq!(round(&out["sidebar"]["grey"]), vec![0.4, 0.4, 0.4, 1.0], "at 40 % grey");
	assert_eq!(out["backdrops"], 0, "no BackdropTemplate frames");
	assert_eq!(out["guide"]["rim"], "Interface\\ChatFrame\\ChatFrameTab", "the chat tab's rim round the guide window");
	assert_eq!(out["guide"]["tipEdge"], false, "no tooltip border on the guide window");
	assert_eq!(out["guide"]["tile"], "Interface\\Tooltips\\UI-Tooltip-Background");
	assert_eq!(out["guide"]["tiled"], true, "the tile repeats");
	assert_eq!(out["tabs"]["active"]["art"], "Interface\\ChatFrame\\ChatFrameTab", "the strip's tabs are chat tabs");
	assert_eq!(out["tabs"]["active"]["alpha"], 1.0);
	assert_eq!(out["tabs"]["rest"]["alpha"], 0.55, "the resting tabs fade as the chat frame's do");
	assert!(out["tabs"]["active"]["h"].as_f64().unwrap() > out["tabs"]["rest"]["h"].as_f64().unwrap(), "the active tab stands taller");
	assert_eq!(out["bar"]["fill"], "Interface\\TargetingFrame\\UI-StatusBar");
	assert_eq!(round(&out["bar"]["color"]), vec![0.58, 0.0, 0.55, 1.0], "the XP bar's purple");
	assert_eq!(out["bar"]["frame"], "Interface\\CastingBar\\UI-CastingBar-Border", "in the cast bar's frame");
	assert_eq!(out["lit"], json!({ "tex": "Interface\\QuestFrame\\UI-QuestTitleHighlight", "alpha": 0.5, "blend": "ADD" }), "the lit goal at half the game's strength, so its tip lines read");
	assert_eq!(out["toast"], json!({ "tipEdge": "Interface\\Tooltips\\UI-Tooltip-Border", "rim": false }), "a toast is a tooltip");
	assert_eq!(out["menu"]["edge"], "Interface\\Tooltips\\UI-Tooltip-Border", "a menu is a tooltip");
	assert_eq!(out["menu"]["tile"], "Interface\\Tooltips\\UI-Tooltip-Background");
	assert_eq!(out["slider"]["edge"], "Interface\\Buttons\\UI-SliderBar-Border", "the options slider's border");
	assert_eq!(out["slider"]["tile"], "Interface\\Buttons\\UI-SliderBar-Background");
	assert_eq!(out["slider"]["tiled"], true);
	assert_eq!(out["slider"]["thumb"], "Interface\\Buttons\\UI-SliderBar-Button-Horizontal");
	assert_eq!(out["back"], json!({ "window": false, "guide": false, "toast": false }), "back in the house style, every piece is hidden");
}

// #306 in game (Forever, after the border fix): the guide window's progress bar showed no fill, its frame
// clipped by the window's foot, and the goals' tick boxes sat on the window's border. The fill is a texture of
// its own, cropped to the value; the frame sits 7 round the bar with its 2x slice margins drawn at half; the
// check art keeps the control's proportion.
#[test]
fn skins_forever_s_progress_bar_draws_its_own_fill_to_the_bar_s_value_the_frame_round_it_at_half_its_2x_margins_the_tick_boxes_fit_their_control_306() {
	let out = run_with(
		r#"
		local GF = Polestar.UI.GuideFrame
		Polestar.Set("ui.skin", "forever")
		uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
		local b = GF.parts.foot.Status
		b:SetWidth(200)
		local k = b.psSkin.kit
		local function fill() return { shown = k.statusFill:IsShown(), w = k.statusFill:GetWidth(), u1 = k.statusFill.texCoord and k.statusFill.texCoord[2] } end
		local out = { own = b:GetStatusBarTexture():GetAlpha() }
		b:SetValue(0.5)
		out.half = fill()
		b:SetValue(0)
		out.none = fill()
		b:SetValue(1)
		out.full = fill()
		-- the frame host and its top-left corner piece
		local o = k.statusFrame
		local p = o:GetPoint(1)
		out.frame = { select(4, o:GetPoint(1)), select(5, o:GetPoint(1)), select(4, o:GetPoint(2)), select(5, o:GetPoint(2)) }
		local corner = k.statusArt[1]
		out.cap = { select(4, corner:GetPoint(2)) - select(4, corner:GetPoint(1)) }
		-- a tick box of the guide window (15) and one of Options (18)
		local small = Polestar.Widgets.Checkbox(UIParent, function() end); small:SetSize(15, 15)
		T.SKIN_PAINT.forever.checkbox(small)
		local big = Polestar.Widgets.Checkbox(UIParent, function() end); big:SetSize(18, 18)
		T.SKIN_PAINT.forever.checkbox(big)
		out.tick = { small = small.psSkin.kit.check:GetWidth(), big = big.psSkin.kit.check:GetWidth() }
		-- the border's frame under the window's content; the rows clear of it
		local F = PolestarGuideFrame
		out.edgeLevel = F.psSkin.kit.edge:GetFrameLevel() - F:GetFrameLevel()
		do
			local p, rel, rp = F.psSkin.kit.edge:GetPoint(1)
			out.edgeTop = { p, rel == F, rp }
		end
		out.pad = { T.Metric("guidePad", 14), T.Metric("guideLitInset", 4) }
		local lit, row
		for _, r in ipairs(GF.rows or {}) do
			local t = r.psSkin and r.psSkin.kit and r.psSkin.kit.rowLit
			if t and t:IsShown() then lit, row = select(4, t:GetPoint(1)), r end
		end
		out.lit = lit or false
		-- the lit goal's tick box: its art's right edge, and the text's top, in the row
		if row then
			local cx = select(4, row.Check:GetPoint(1))
			local art = row.Check.psSkin.kit.check:GetWidth()
			out.tickRight = cx + (art - row.Check:GetWidth()) / 2
			out.textTop = select(5, row.Text:GetPoint(1))
			local p, _, rp, _, y = row.Check:GetPoint(1)
			out.tickAnchor = { p, rp, y }
		end
		-- to Hearth: the game's bar put away, the house's slim line in its place, Hearth's own sizes
		Polestar.Set("ui.skin", "hearth")
		out.hearth = { bar = b:IsShown(), line = GF.parts.foot.Line:IsShown(), lineH = GF.parts.foot.Line:GetHeight(),
			pad = T.Metric("guidePad", 14), lit = T.Metric("guideLitInset", 4) }
		emit(out)"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			local size = { ["Legacy-Progressbar-Frame"] = { 262, 52 }, ["Legacy-Progressbar-Fill"] = { 234, 24 }, ["Legacy-Progressbar-BG"] = { 234, 24 } }
			local s = size[name] or { 30, 29 }
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = s[1], height = s[2] }
		end }"#,
	);
	assert_eq!(out["own"], 0, "the bar's own fill is unseen in Forever");
	assert_eq!(out["half"], json!({ "shown": true, "w": 100, "u1": 0.5 }), "half the bar, the left half of the art");
	assert_eq!(out["none"]["shown"], false, "nothing at 0");
	assert_eq!(out["full"], json!({ "shown": true, "w": 200, "u1": 1 }));
	assert_eq!(out["frame"], json!([-7, 6, 7, -7]), "7 round the bar (the art is 14 2x pixels wider than the fill a side)");
	assert_eq!(out["cap"], json!([16.5]), "the 33-pixel 2x cap drawn 16.5 wide");
	assert_eq!(out["tick"]["big"], 26, "the Settings panel box as before");
	assert!((out["tick"]["small"].as_f64().unwrap() - 15.0 * 26.0 / 18.0).abs() < 1e-9, "a 15 box: the art in the same proportion");
	assert_eq!(out["edgeLevel"], 0, "the border's frame at the window's level: the content draws over its inner shade");
	assert_eq!(out["edgeTop"], json!(["TOPLEFT", true, "TOPLEFT"]), "the border runs round the whole window, tab strip included (#312)");
	assert_eq!(out["pad"], json!([18, 10]), "Forever pads its rows and the lit goal clear of the border");
	assert_eq!(out["lit"], 10, "the current goal lit 10 in");
	assert!(out["tickRight"].as_f64().unwrap() <= -(10.0 + 10.0), "the tick box's art ends 10 or more inside the lit goal's outline ({})", out["tickRight"]);
	assert_eq!(out["tickAnchor"], json!(["RIGHT", "RIGHT", 0]), "the tick box on the row's middle");
	assert_eq!(out["textTop"], -8, "the lit goal's lines start 8 below its top, not 4");
	assert_eq!(out["hearth"], json!({ "bar": false, "line": true, "lineH": 3, "pad": 12, "lit": 4 }), "Hearth: the game's bar put away, the house's slim line, its own sizes");
}

// A skin drawn from a game look with an art tint (Skin API 2's artTint, here a variant's) dims the guide
// window's lit goal and every piece of its progress bar (the fill, the frame, the ground under it) as it does
// the frames: drawn tinted, tinted again on every repaint, and back as drawn on the plain look. Each piece:
// its colour, alpha and grey (hundredths).
#[test]
fn a_skin_s_art_tint_dims_the_guide_window_s_lit_goal_and_progress_bar_in_every_game_look_and_leaves_with_it() {
	let out = run_with(
		r#"
		local GF = Polestar.UI.GuideFrame
		local DUSK = { tint = { 0.5, 0.5, 1 }, brightness = -0.5, desaturate = 0.8 }
		T.RegisterSkin("dusk", { api = 2, name = "Dusk", addon = "Test", base = "polestar", defaultVariant = "flat", variants = {
			{ id = "flat", name = "Flat" },
			{ id = "forever", name = "WoW Forever, dusk", base = "forever", artTint = DUSK },
			{ id = "blizzard", name = "Blizzard, dusk", base = "blizzard", artTint = DUSK },
			{ id = "classic", name = "Classic, dusk", base = "classic", artTint = DUSK },
		} })
		uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
		local function piece(t)
			if not (t and t:IsShown()) then return false end
			local r, g, b, a = t:GetVertexColor()
			local function h(x) return math.floor(x * 255 + 0.5) end
			return { string.format("%02x%02x%02x", h(r), h(g), h(b)), math.floor(a * 100 + 0.5), math.floor((t.desaturation or 0) * 100 + 0.5) }
		end
		local function pieces()
			local bar = GF.parts.foot.Status
			bar:SetWidth(200)
			bar:SetValue(0.5)
			local k = bar.psSkin.kit
			local lit, frame
			for _, r in ipairs(GF.rows) do
				local t = r.psSkin and r.psSkin.kit and r.psSkin.kit.rowLit
				if t and t:IsShown() then lit = t end
			end
			for _, key in ipairs({ "statusArt", "statusShadow", "statusNine" }) do
				local p = k[key] and k[key][1]
				if p and p:IsShown() then frame = p end
			end
			-- Forever draws its own fill (the bar's is unseen); Blizzard and Classic colour the bar's.
			local fill = k.statusFill and k.statusFill:IsShown() and k.statusFill or bar:GetStatusBarTexture()
			return { lit = piece(lit), fill = piece(fill), frame = piece(frame), ground = piece(bar.Bg) }
		end
		local out = {}
		for _, look in ipairs({ "forever", "blizzard", "classic" }) do
			Polestar.Set("ui.skin", look)
			local plain = pieces()
			Polestar.Set("ui.skinVariants.dusk", look)
			Polestar.Set("ui.skin", "dusk")
			local dusk = pieces()
			GF.Render()
			local again = pieces()
			Polestar.Set("ui.skin", look)
			out[look] = { plain = plain, dusk = dusk, again = again, back = pieces() }
			Polestar.Set("ui.skin", "polestar")
		end
		emit(out)"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 234, height = 24 }
		end }"#,
	);
	// The tint: 0.5, 0.5, 1 at half the brightness, 80 % grey. White art turns 404080.
	let white = |a: u32| json!(["ffffff", a, 0]);
	let dusk = |a: u32| json!(["404080", a, 80]);
	let want = |plain: [Value; 4], dusk: [Value; 4]| {
		let v = |p: &[Value; 4]| json!({ "lit": p[0], "fill": p[1], "frame": p[2], "ground": p[3] });
		json!({ "plain": v(&plain), "dusk": v(&dusk), "again": v(&dusk), "back": v(&plain) })
	};
	assert_eq!(out["forever"], want([white(100), white(100), white(100), white(100)], [dusk(100), dusk(100), dusk(100), dusk(100)]), "Forever");
	// Blizzard: the flat grey selected row, the bar's gold fill (no frame round it), the light strip under it at 10 %.
	assert_eq!(
		out["blizzard"],
		want([json!(["2a2a2a", 100, 0]), json!(["ffd100", 100, 0]), json!(false), white(10)], [json!(["0b0b15", 100, 80]), json!(["403400", 100, 80]), json!(false), dusk(10)]),
		"Blizzard"
	);
	// Classic: the quest title's light at half, the XP bar's purple, its half-black trough.
	assert_eq!(
		out["classic"],
		want([white(50), json!(["94008c", 100, 0]), white(100), json!(["000000", 50, 0])], [dusk(50), json!(["250046", 100, 80]), dusk(100), json!(["000000", 50, 80])]),
		"Classic"
	);
}

// A guide window tab's close button: the red button 14 high in WoW Forever and Classic (Classic's art, whose button
// fills 19 of its 32 units, drawn bigger to match), on the middle of the tab's art where the tab has art: WoW
// Forever's outline and Classic's chat tab stand lower than the strip's middle, and the tab's glyph (with the title
// and range after it) moves down with them. Blizzard's close is its glyph, as the damage meter's header buttons
// are; its resting tab is its label alone.
#[test]
fn a_tab_s_close_button_is_the_same_size_in_every_game_look_on_the_middle_of_the_tab_s_art() {
	let out = run_with(
		r#"
		local GF = Polestar.UI.GuideFrame
		uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 } }, 1)
		local out = {}
		for _, look in ipairs({ "forever", "blizzard", "classic" }) do
			Polestar.Set("ui.skin", look)
			local function tab(b)
				local art = b.Close.psSkin and b.Close.psSkin.kit and b.Close.psSkin.kit.closeN
				local ink = look == "classic" and 19 / 32 or 1
				local _, rel = b.Close:GetPoint(1)
				local button = art and art:IsShown() and math.floor(art:GetHeight() * ink * 100 + 0.5) / 100 or { glyph = b.Close.Icon:GetAlpha() }
				return { button = button, onArt = rel == b.psSkin.kit.tab, glyph = select(5, b.Icon:GetPoint(1)) }
			end
			out[look] = { active = tab(GF.tabs[1]), rest = tab(GF.tabs[2]) }
		end
		emit(out)"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 18, height = 19 }
		end }"#,
	);
	let on = |art: bool, glyph: Value| json!({ "button": 14, "onArt": art, "glyph": glyph });
	let bare = |art: bool| json!({ "button": { "glyph": 1 }, "onArt": art, "glyph": 0 });
	assert_eq!(out["forever"], json!({ "active": on(true, json!(-3)), "rest": on(true, json!(-4.5)) }), "Forever: a 30 strip, outlines 24 and 21 high");
	assert_eq!(out["blizzard"], json!({ "active": bare(true), "rest": bare(false) }), "Blizzard: the glyph alone");
	assert_eq!(out["classic"], json!({ "active": on(true, json!(-2)), "rest": on(true, json!(-3.5)) }), "Classic: a 28 strip, chat tabs 24 and 21 high");
}

// Blizzard's tab close is its glyph alone, shown the way every kit glyph is: from a look that hid it under its red
// button (WoW Forever), the glyph stays shown when something colours it again (in the client a texture's alpha and
// its colour's alpha are one value), dims with its button when disabled and comes back when enabled.
#[test]
fn blizzard_s_tab_close_glyph_stays_shown_after_a_look_that_hid_it_and_dims_with_its_button() {
	let out = run(r#"
		local GF = Polestar.UI.GuideFrame
		uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 } }, 1)
		Polestar.Set("ui.skin", "forever")
		Polestar.Set("ui.skin", "blizzard")
		local b = GF.tabs[1].Close
		local function drawn() return math.floor(select(4, b.Icon:GetVertexColor()) * 1000 + 0.5) / 1000 end
		local out = { shown = drawn() }
		W.Recolor(b.Icon)
		out.recoloured = drawn()
		W.SetIconState(b, false, false)
		out.disabled = drawn()
		W.SetIconState(b, false, true)
		out.enabled = drawn()
		emit(out)"#);
	assert_eq!(out, json!({ "shown": 1, "recoloured": 1, "disabled": 0.35, "enabled": 1 }), "the glyph shown, recoloured, disabled and back");
}

// Blizzard is the game's own damage meter, not WoW Forever in grey: the guide window's ground is the meter's window
// art (no fill under it), its header flat charcoal over the tab strip and the navigator, its parts parted by grey
// hairlines, its selected row (the active tab, the current goal) flat grey, the navigator's buttons, a tab's close
// and a heads-up card's close their glyphs alone, nothing under the focus; WoW Forever keeps its black body, its
// square plates, its bronze rods and its gold-lit goal, and in the Transparent style, as every look, neither its
// ground nor its line.
#[test]
fn skins_blizzard_s_guide_window_is_the_damage_meter_apart_from_wow_forever_s() {
	let out = run_with(
		r#"
		local GF = Polestar.UI.GuideFrame
		uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
		local F = PolestarGuideFrame
		-- A heads-up card's close (UI/ClassToast.lua): the same 24 button.
		local card = Polestar.Widgets.IconButton(UIParent, "close", 24)
		local function hex(t)
			if not (t and t:IsShown()) then return false end
			local r, g, b = t:GetVertexColor()
			local function h(x) return math.floor(x * 255 + 0.5) end
			return string.format("%02x%02x%02x", h(r), h(g), h(b))
		end
		local function look()
			local k = F.psSkin.kit
			local prev = GF.parts.nav.Prev
			local plate = prev.psSkin and prev.psSkin.kit and prev.psSkin.kit.plate
			local header = GF.parts.person.psSkin and GF.parts.person.psSkin.kit and GF.parts.person.psSkin.kit.header
			local strip = GF.parts.strip.psSkin and GF.parts.strip.psSkin.kit or {}
			local lit
			for _, r in ipairs(GF.rows) do
				local t = r.psSkin and r.psSkin.kit and r.psSkin.kit.rowLit
				if t and t:IsShown() then lit = t end
			end
			local tab = GF.tabs[1].psSkin.kit
			local close = GF.tabs[1].Close
			local closeArt = close.psSkin and close.psSkin.kit and close.psSkin.kit.closeN
			local sr, sg, sb, sa = Polestar.Theme.Color("separator")
			return { ground = k.meterArt ~= nil and k.meterArt[1]:IsShown() and k.meterArt[1].texture or false,
				fill = F.psSkin.bg ~= nil and F.psSkin.bg:IsShown(), plate = plate ~= nil and plate:IsShown(),
				glyph = prev.Icon:GetAlpha(), header = header ~= nil and header[2]:IsShown(),
				bar = strip.stripHost ~= nil and strip.stripHost:IsShown() and hex(strip.stripFill), lit = lit and (lit.texture == Polestar.Theme.Media("white") and hex(lit) or "art") or false,
				tab = tab.tabLit and tab.tabLit:IsShown() and hex(tab.tabLit) or false,
				close = closeArt ~= nil and closeArt:IsShown() and "art" or close.Icon:GetAlpha(),
				card = card.psSkin and card.psSkin.kit and card.psSkin.kit.closeN and card.psSkin.kit.closeN:IsShown() and "art" or card.Icon:GetAlpha(),
				pct = math.floor(select(4, GF.parts.foot.Status.Pct:GetTextColor()) * 100 + 0.5),
				separator = string.format("%02x%02x%02x%s", math.floor(sr * 255 + 0.5), math.floor(sg * 255 + 0.5), math.floor(sb * 255 + 0.5), sa == 1 and "" or "~") }
		end
		Polestar.Set("ui.skin", "blizzard")
		local out = { blizzard = look() }
		Polestar.Set("ui.skin", "forever")
		out.forever = look()
		Polestar.Set("ui.style", "transparent")
		out.foreverClear = { fill = F.psSkin.bg:IsShown(), edge = F.psSkin.kit.edge:IsShown() }
		emit(out)"#,
		r#"C_Texture = { GetAtlasInfo = function(name)
			return { file = "atlas:" .. name, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1, width = 110, height = 110 }
		end }"#,
	);
	assert_eq!(
		out["blizzard"],
		json!({ "ground": 7499559, "fill": false, "plate": false, "glyph": 1, "header": false, "bar": "1f1f1f", "lit": "2a2a2a", "tab": "2a2a2a",
			"close": 1, "card": 1, "pct": 90, "separator": "3a3a3a" }),
		"the meter's window"
	);
	assert_eq!(
		out["forever"],
		json!({ "ground": false, "fill": true, "plate": true, "glyph": 1, "header": true, "bar": false, "lit": "art", "tab": false, "close": "art",
			"card": "art", "pct": 100, "separator": "ae9d81~" }),
		"the Settings panel's parts"
	);
	assert_eq!(out["foreverClear"], json!({ "fill": false, "edge": false }), "Transparent on: Forever's guide window floats frameless");
}

#[test]
fn text_size_scales_every_role_at_once_apart_from_the_window_scale_within_50_to_150_percent() {
	let out = run(r#"
		local fs = UIParent:CreateFontString()
		T.Font(fs, "title")
		local _, base = fs:GetFont()
		Polestar.Set("ui.textSize", 1.2)
		local _, bigger = fs:GetFont()
		local _, spec = T.FontSpec("title")
		Polestar.Set("ui.textSize", 3)
		local _, capped = T.FontSpec("title")
		emit({ grown = bigger / base, spec = spec == bigger, capped = capped / base, scale = Polestar.Get("ui.scale") })"#);
	assert!((out["grown"].as_f64().unwrap() - 1.2).abs() < 0.05, "a text already drawn grows with the setting: {}", out["grown"]);
	assert_eq!(out["spec"], true);
	assert!((out["capped"].as_f64().unwrap() - 1.5).abs() < 0.05, "at most 150%: {}", out["capped"]);
	assert_eq!(out["scale"], 1, "the window scale is left alone");
}

// The game looks (WoW Forever, Blizzard, Classic) and Hearth's painters are part of Polestar (Theme/Looks, their
// own load-on-demand folder before 0.4.3, #3507): every look's kit, painter and art table is there at login and no
// folder is asked for; on the house look no kit is in use, a game look uses its own, and back on the house look none.
#[test]
fn the_game_looks_and_hearth_are_there_at_login_and_used_only_while_picked() {
	let out = run(r#"
		local loads = 0
		local load = C_AddOns.LoadAddOn
		function C_AddOns.LoadAddOn(name, ...)
			if name == "Polestar_Looks" then loads = loads + 1 end
			return load(name, ...)
		end
		local house = { kits = T.KITS ~= nil, kit = T.Kit() ~= nil, hearth = T.SKIN_PAINT.hearth ~= nil, forever = T.SKIN_PAINT.forever ~= nil,
			art = Polestar.GameArt ~= nil }
		Polestar.Set("ui.skin", "hearth")
		local hearth = { key = T.SkinKey(), kit = T.Kit() ~= nil }
		Polestar.Set("ui.skin", "classic")
		local classic = { key = T.SkinKey(), kit = T.Kit() ~= nil and T.Kit() == T.KITS.classic }
		Polestar.Set("ui.skin", "polestar")
		emit({ house = house, hearth = hearth, classic = classic, back = { kit = T.Kit() ~= nil }, loads = loads })"#);
	assert_eq!(out["house"], json!({ "kits": true, "kit": false, "hearth": true, "forever": true, "art": true }), "every look's parts are there, none in use");
	assert_eq!(out["hearth"], json!({ "key": "hearth", "kit": false }), "Hearth draws with its painters, no kit");
	assert_eq!(out["classic"], json!({ "key": "classic", "kit": true }), "a game look draws with its kit");
	assert_eq!(out["back"], json!({ "kit": false }));
	assert_eq!(out["loads"], 0, "no folder asked for");
}

#[test]
fn the_guide_window_s_text_takes_its_own_size_and_the_rest_of_polestar_s_text_the_general_one() {
	let out = run(r#"
		local guide = PolestarGuideFrame:CreateFontString()
		T.Font(guide, "title")
		local nested = CreateFrame("Frame", nil, CreateFrame("Frame", nil, PolestarGuideFrame)):CreateFontString()
		T.Font(nested, "body")
		local other = UIParent:CreateFontString()
		T.Font(other, "title")
		local _, base = other:GetFont()
		local _, nestedBase = nested:GetFont()
		Polestar.Set("ui.guideTextSize", 1.2)
		local _, guideGrown = guide:GetFont()
		local _, nestedGrown = nested:GetFont()
		local _, otherKept = other:GetFont()
		Polestar.Set("ui.textSize", 0.8)
		local _, guideKept = guide:GetFont()
		local _, otherShrunk = other:GetFont()
		Polestar.Set("ui.guideTextSize", 3)
		local _, guideCapped = guide:GetFont()
		emit({ base = base, guideGrown = guideGrown / base, nestedGrown = nestedGrown / nestedBase, otherKept = otherKept / base,
			guideKept = guideKept / base, otherShrunk = otherShrunk / base, guideCapped = guideCapped / base,
			default = Polestar.GetDefault("ui.guideTextSize") })"#);
	assert_eq!(out["default"], 1);
	assert!((out["guideGrown"].as_f64().unwrap() - 1.2).abs() < 0.05, "the guide window's text grows with its own size: {}", out["guideGrown"]);
	assert!((out["nestedGrown"].as_f64().unwrap() - 1.2).abs() < 0.05, "deeper in the window too: {}", out["nestedGrown"]);
	assert_eq!(out["otherKept"], 1, "the rest of Polestar's text is left alone");
	assert!((out["guideKept"].as_f64().unwrap() - 1.2).abs() < 0.05, "the general size leaves the guide window alone: {}", out["guideKept"]);
	assert!((out["otherShrunk"].as_f64().unwrap() - 0.8).abs() < 0.05, "the general size still sizes the rest: {}", out["otherShrunk"]);
	assert!((out["guideCapped"].as_f64().unwrap() - 1.5).abs() < 0.05, "at most 150%: {}", out["guideCapped"]);
}

// A migration (Core/Profiles.lua's registry): once per account, over the settings in use and every stored profile,
// and over a profile string from before it.
#[test]
fn settings_from_before_the_guide_text_size_keep_the_guide_window_s_text_at_the_general_size_once() {
	let script = r#"emit({ guide = Polestar.Get("ui.guideTextSize"), general = Polestar.Get("ui.textSize"),
		marked = PolestarDB.migrations and PolestarDB.migrations.guideTextSize,
		raid = PolestarDB.profiles and PolestarDB.profiles.Raid and PolestarDB.profiles.Raid.ui })"#;
	let old = run_with(script, "PolestarDB = { schema = 1, settings = { ui = { textSize = 1.2 } }, profiles = { Raid = { ui = { textSize = 0.9 } } } }");
	assert_eq!(old["guide"], 1.2, "the size the guide window had before");
	assert_eq!(old["general"], 1.2);
	assert_eq!(old["marked"], true);
	assert_eq!(old["raid"], json!({ "textSize": 0.9, "guideTextSize": 0.9 }), "a stored profile keeps its own the same way");
	let reset = run_with(script, "PolestarDB = { schema = 1, migrations = { guideTextSize = true }, settings = { ui = { textSize = 1.2 } } }");
	assert_eq!(reset["guide"], 1, "once only: a guide size reset afterwards stays at the default");
	let own = run_with(script, "PolestarDB = { schema = 1, settings = { ui = { textSize = 1.2, guideTextSize = 0.9 } } }");
	assert_eq!(own["guide"], 0.9, "a guide size of the player's own stays");
	let fresh = run_with(script, "");
	assert_eq!(fresh["guide"], 1);
	assert_eq!(fresh["marked"], true, "a fresh install is marked too, so a general size set later is not copied");
	// The profile strings are the settings' addon's (Polestar_Options/Core/ProfileStrings.lua), and their
	// envelope needs the client's encoding (stub_encoding.lua), as in profiles.rs.
	let strings = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua", "stub_encoding.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml", "../Polestar_Options/Core/ProfileStrings.lua"])],
		script: r#"uistub.install()
		stub.login()
		local P = Polestar.Profiles
		local before = P.Import(P.Pack('{"format":1,"migrations":[],"settings":{"ui.textSize":1.3}}'))
		local after = P.Import(P.Pack('{"format":1,"migrations":["guideTextSize"],"settings":{"ui.textSize":1.3}}'))
		emit({ before = before.settings, after = after.settings })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(strings["before"], json!({ "ui.textSize": 1.3, "ui.guideTextSize": 1.3 }), "a profile string from before it too");
	assert_eq!(strings["after"], json!({ "ui.textSize": 1.3 }));
}

#[test]
fn the_class_quest_card_in_the_guide_window_keeps_the_general_text_size() {
	let out = run(r#"
		-- The card as UI/ClassCard.lua draws it into the guide window (its parts.card, a frame of the window's).
		local card = Polestar.UI.ClassCard.NewCard(Polestar.UI.GuideFrame.parts.card)
		local inCard = card.Title
		local guide = PolestarGuideFrame:CreateFontString()
		T.Font(guide, "title")
		local _, base = inCard:GetFont()
		Polestar.Set("ui.guideTextSize", 1.4)
		local _, cardGuide = inCard:GetFont()
		local _, guideGuide = guide:GetFont()
		Polestar.Set("ui.textSize", 0.8)
		local _, cardGeneral = inCard:GetFont()
		emit({ cardGuide = cardGuide / base, guideGuide = guideGuide / base, cardGeneral = cardGeneral / base })"#);
	assert_eq!(out["cardGuide"], 1, "the guide size leaves the card alone");
	assert!((out["guideGuide"].as_f64().unwrap() - 1.4).abs() < 0.05, "and sizes the window around it: {}", out["guideGuide"]);
	assert!((out["cardGeneral"].as_f64().unwrap() - 0.8).abs() < 0.05, "the card follows the general size: {}", out["cardGeneral"]);
}

// Fitz's 0.4.3-rc probe: a look setting changed with the settings window open cost 427-461 ms frames. The font
// repaint (every themed string, Fonts.moved) asked each string's text scope; once a scope was set since the last
// lookups (a preview's copy of the guide window built), every parent outside the scoped windows (the settings window's
// hundreds of rows) walked every scoped window's frames again. One repaint walks them once now; the strings inside a
// scope still take its size, those outside the general one.
#[test]
fn a_font_repaint_walks_the_scoped_windows_once_however_many_strings_live_outside_them() {
	let out = run(r#"
		local scoped = PolestarGuideFrame
		local inside = scoped:CreateFontString()
		T.Font(inside, "title")
		local outside = {}
		for i = 1, 60 do
			local row = CreateFrame("Frame", nil, UIParent)
			local fs = row:CreateFontString()
			T.Font(fs, "body")
			outside[i] = fs
		end
		local _, base = inside:GetFont()
		local _, baseOut = outside[1]:GetFont()
		Polestar.Set("ui.guideTextSize", 1.4)
		-- A copy of the guide window built since (the settings window's previews: GuideFrame's build sets its scope),
		-- which starts the scope lookups over.
		local copy = CreateFrame("Frame", nil, UIParent)
		T.TextScope(copy, "ui.guideTextSize")
		local walks, children = 0, scoped.GetChildren
		scoped.GetChildren = function(self, ...) walks = walks + 1 return children(self, ...) end
		Polestar.Set("ui.textSize", 0.8)
		scoped.GetChildren = nil
		local _, inGuide = inside:GetFont()
		local _, outGeneral = outside[60]:GetFont()
		emit({ walks = walks, inside = inGuide / base, outside = outGeneral / baseOut })"#);
	assert!(out["walks"].as_i64().unwrap() <= 1, "one walk of the guide window for the whole repaint: {out}");
	assert!((out["inside"].as_f64().unwrap() - 1.4).abs() < 0.05, "a string in the window keeps its size: {out}");
	assert!((out["outside"].as_f64().unwrap() - 0.8).abs() < 0.05, "one outside takes the general size: {out}");
}
