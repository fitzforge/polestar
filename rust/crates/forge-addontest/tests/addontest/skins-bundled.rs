//! The skins in the download (addon/Polestar_Skins/Skins, one folder since 0.4.3): each registers
//! through the Skin API with nothing refused and nothing corrected (its
//! colours legible as given), is listed in the picker as Polestar's, and paints the whole addon (the guide
//! window, its progress and title, the arrow, the pins, the toasts) in every variant it has without its
//! painters or hooks raising: a skin that raised would be switched off for the session.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

// Each skin's id, the addon the picker names (Polestar: ours, all in Polestar_Skins/Skins), and its variants
// (none: the skin alone). Also read by ui-switch.rs.
pub(crate) const SKINS: &[(&str, &str, &[&str])] = &[
	("vellum", "Polestar", &[]),
	("lumen", "Polestar", &[]),
	("beacon", "Polestar", &[]),
	("aurora", "Polestar", &[]),
	("hairline", "Polestar", &[]),
	("umbra", "Polestar", &["flat", "forever", "blizzard", "classic"]),
	("waymark", "Polestar", &[]),
	("lanterns", "Polestar", &["forge", "tidepool", "glade", "hoarfrost", "duskrose", "starfall", "ashen", "highsun", "gloam", "plain"]),
	("sheen", "Polestar", &[]),
];

/// Polestar and the folder that holds our skins.
pub(crate) fn with_skins() -> Vec<Addon> {
	vec![Addon::name("Polestar"), Addon::name("Polestar_Skins")]
}

/// Polestar and one of our skins' files alone (its folder in Polestar_Skins/Skins).
fn with_skin(skin: &str) -> Vec<Addon> {
	vec![Addon::name("Polestar"), Addon::Files("Polestar_Skins".into(), vec![format!("Skins/{skin}/{skin}.lua")])]
}

fn run() -> Value {
	let list = SKINS
		.iter()
		.map(|(id, addon, variants)| {
			let v = variants.iter().map(|v| format!("{v:?}")).collect::<Vec<_>>().join(", ");
			format!("{{ id = {id:?}, addon = {addon:?}, variants = {{ {v} }} }}")
		})
		.collect::<Vec<_>>()
		.join(",\n");
	let script = format!(
		r#"
local T = Polestar.Theme
local SKINS = {{ {list} }}
local out = {{ notes = {{}}, skins = {{}} }}
-- What the registrations said: a refusal, or grounds corrected for legibility.
for _, l in ipairs(Polestar.DebugLog(800)) do
	if tostring(l):find("(Polestar)", 1, true) then out.notes[#out.notes + 1] = tostring(l) end
end
local listed = {{}}
for _, c in ipairs(T.SkinChoices()) do listed[c.value] = c.addon or false end
Polestar.Set("ui.shown", true)
local function paint()
	Polestar.UI.GuideFrame.Layout()
	if Polestar.Nav and Polestar.Nav.alerts and Polestar.Nav.alerts.ShowSample then Polestar.Nav.alerts.ShowSample() end
	stub.advance(1)
end
for _, s in ipairs(SKINS) do
	local runs = #s.variants > 0 and s.variants or {{ false }}
	for _, v in ipairs(runs) do
		if v then Polestar.Set("ui.skinVariants." .. s.id, v) end
		Polestar.Set("ui.skin", s.id)
		paint()
		local info = T.SkinInfo(s.id)
		out.skins[#out.skins + 1] = {{
			key = s.id .. (v and ("/" .. v) or ""),
			listed = listed[s.id] or false,
			inUse = T.SkinId() == s.id,
			failed = info and info.failed or false,
			legible = T.Legibility(T.Palette()) >= 1,
		}}
	end
	Polestar.Set("ui.skin", "polestar")
	paint()
end
emit(out)
"#
	);
	let addons = with_skins();
	emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script, ..Default::default() }).remove(0)
}

#[test]
fn every_bundled_skin_registers_as_given_and_paints_polestar_in_each_variant_without_raising() {
	let out = run();
	// An empty Lua table comes back as {} or [].
	let notes = &out["notes"];
	assert!(notes.as_array().is_some_and(|a| a.is_empty()) || notes.as_object().is_some_and(|o| o.is_empty()), "nothing refused or corrected: {notes}");
	let skins = out["skins"].as_array().unwrap();
	let runs: usize = SKINS.iter().map(|(_, _, v)| v.len().max(1)).sum();
	assert_eq!(skins.len(), runs);
	for s in skins {
		let key = s["key"].as_str().unwrap();
		let id = key.split('/').next().unwrap();
		let addon = SKINS.iter().find(|(i, _, _)| *i == id).unwrap().1;
		assert_eq!(s["listed"], addon, "{key}: in the picker with its addon");
		assert_eq!(s["inUse"], true, "{key}: in use once picked");
		assert_eq!(s["failed"], false, "{key}: a painter or hook raised");
		assert_eq!(s["legible"], true, "{key}: legible as painted");
	}
}

// Aurora's own light (Polestar_Skins/Skins/Aurora/Media): the aurora over the guide window's band, flipped when the bars
// sit at the window's foot, the veil on a window with no band (the transport banner), and both put away by the
// transparent style and by another skin.
#[test]
fn aurora_lays_its_aurora_over_the_band_the_veil_on_other_windows_and_puts_both_away() {
	let script = r#"
local T = Polestar.Theme
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "aurora")
local function layout() Polestar.UI.GuideFrame.Layout(); stub.advance(1) end
layout()
local P = T.GuideParts()
local own = T.SkinKit.store(P.window)
local function on(t) return t ~= nil and t:IsShown() end
local function tex(t) return t and (t:GetTexture() or ""):match("([^\\]+)$") or false end
local out = { inUse = T.SkinId() == "aurora" }
-- The texture's top coordinate as set (SetTexCoord(left, right, top, bottom)): 1 is the picture upside down.
local function top(t) return t and t.texCoord and t.texCoord[3] or false end
out.band = { curtain = on(own.curtain), tex = tex(own.curtain), veil = on(own.veil), top = top(own.curtain) }
Polestar.Set("ui.growUp", true)
Polestar.Set("ui.barsBottom", true)
layout()
out.foot = { curtain = on(own.curtain), top = top(own.curtain) }
Polestar.Set("ui.barsBottom", nil)
Polestar.Set("ui.growUp", nil)
layout()
Polestar.Nav.alerts.ShowSample()
stub.advance(1)
local a = T.SkinKit.store(PolestarAlert)
out.toast = { veil = on(a.veil), tex = tex(a.veil), curtain = on(a.curtain) }
Polestar.Set("ui.style", "transparent")
layout()
out.bare = { curtain = on(own.curtain), veil = on(own.veil), progress = on(own.progress), rule = on(own.ruleLine) }
Polestar.Set("ui.style", nil)
layout()
out.back = on(own.curtain)
Polestar.Set("ui.skin", "polestar")
layout()
out.other = { curtain = on(own.curtain), veil = on(own.veil), toast = on(a.veil) }
emit(out)
"#;
	let addons = with_skin("Aurora");
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script: script.into(), ..Default::default() }).remove(0);
	assert_eq!(out["inUse"], true);
	assert_eq!(out["band"], serde_json::json!({ "curtain": true, "tex": "curtain", "veil": false, "top": 0 }), "the aurora over the band, not the veil");
	assert_eq!(out["foot"], serde_json::json!({ "curtain": true, "top": 1 }), "flipped with the bars at the foot");
	assert_eq!(out["toast"], serde_json::json!({ "veil": true, "tex": "veil", "curtain": false }), "a window with no band takes the veil");
	assert_eq!(out["bare"], serde_json::json!({ "curtain": false, "veil": false, "progress": false, "rule": false }), "the transparent style puts it all away");
	assert_eq!(out["back"], true, "back in the standard style, the aurora is back");
	assert_eq!(out["other"], serde_json::json!({ "curtain": false, "veil": false, "toast": false }), "another skin hides every piece");
}

// The arrow's lines are drawn over the 3D world, never on a skin's ground. Vellum's dark ink vanished there over a
// night zone (its label read at 1.1:1); on a light skin Polestar draws them in the skin's paper, outlined and
// shadowed in its ink. Every bundled skin's distance and label read at 7:1 on a night zone (#16191f, a dark zone's
// ground as the renders show it), its secondary line at 4.5:1, and the shadow is darker than the text.
#[test]
fn every_bundled_skin_s_arrow_text_reads_over_a_night_zone() {
	let list = SKINS.iter().map(|(id, _, _)| format!("{id:?}")).collect::<Vec<_>>().join(", ");
	let script = format!(
		r#"
local T, N = Polestar.Theme, Polestar.Nav
local A = N.arrow
local out = {{}}
local function rgb(fs) local r, g, b = fs:GetTextColor(); return {{ r, g, b }} end
local NIGHT = {{ 0x16 / 255, 0x19 / 255, 0x1f / 255 }}
local function ratio(c) return math.floor(T.Contrast(c, NIGHT) * 10 + 0.5) / 10 end
for _, id in ipairs({{ "polestar", {list} }}) do
	Polestar.Set("ui.skin", id)
	N.SetTarget(1429, 30, 30, "Somewhere")
	stub.advance(1.1)
	local sr, sg, sb = A.distText:GetShadowColor()
	out[id] = {{ inUse = T.SkinId() == id, distance = ratio(rgb(A.distText)), label = ratio(rgb(A.labelText)), eta = ratio(rgb(A.etaText)),
		shadowDarker = T.Luminance(sr, sg, sb) < T.Luminance(unpack(rgb(A.distText))) }}
	N.ReleaseTarget()
end
emit(out)
"#
	);
	let addons = with_skins();
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script, ..Default::default() }).remove(0);
	for id in std::iter::once("polestar").chain(SKINS.iter().map(|(id, _, _)| *id)) {
		let s = &out[id];
		let n = |k: &str| s[k].as_f64().unwrap();
		assert_eq!(s["inUse"], true, "{id}: in use");
		assert!(n("distance") >= 7.0 && n("label") >= 7.0, "{id}: the distance and label read on a night zone: {s}");
		assert!(n("eta") >= 4.5, "{id}: the secondary line too: {s}");
		assert_eq!(s["shadowDarker"], true, "{id}: the shadow under the text is darker than it");
	}
}

// Polestar's lines on the game's tooltip sit on the tooltip's own dark ground (the client's
// TOOLTIP_DEFAULT_BACKGROUND_COLOR, 0.09 0.09 0.19) whatever the look: Vellum's dim ink read there at 1.5:1, so its
// lines on an item (the upgrade line, the reward pick) and the hint under every Polestar button were all but gone.
// Theme.TipColor lifts a light look's ink toward its paper until it reads, as the arrow's lines over the world are.
// In every look (the built-in ones, each colour scheme, every bundled skin and variant), W.Tooltip's lines and Gear's
// lines on an item tooltip (every kind of upgrade line, both kinds of reward pick) read at 4.5:1 there.
#[test]
fn every_look_s_lines_on_the_game_s_tooltip_read_at_4_5_1_on_its_dark_ground() {
	let skins = SKINS
		.iter()
		.map(|(id, _, variants)| {
			let v = variants.iter().map(|v| format!("{v:?}")).collect::<Vec<_>>().join(", ");
			format!("{{ id = {id:?}, variants = {{ {v} }} }}")
		})
		.collect::<Vec<_>>()
		.join(",\n");
	let script = format!(
		r#"
local T, W, G = Polestar.Theme, Polestar.Widgets, Polestar.Gear
local GROUND = {{ 0.09, 0.09, 0.19 }}
Polestar.Set("gear.enabled", true)
Polestar.Set("gear.tooltip", true)
Polestar.Set("gear.pickTooltip", true)
-- Every kind of upgrade line: an upgrade, a downgrade, the same, one for a later level, an empty slot, one the
-- character can't use; the best pick and another reward pick.
local CMP = {{
	{{ usable = true, delta = 1, pct = 12, slot = 1 }}, {{ usable = true, delta = -1, pct = -8, slot = 1 }},
	{{ usable = true, delta = 0, pct = 0, slot = 1 }}, {{ usable = true, delta = 1, pct = 5, slot = 1, minLevel = 99 }},
	{{ usable = true, delta = 1, empty = true, slot = 1 }}, {{ usable = false, reason = "class" }},
}}
G.CompareToEquipped = function(link) return CMP[G.ItemID(link)] end
G.ChoiceOf = function(id)
	if id <= 2 then return {{ pick = {{ upgrade = true, entry = {{ id = 1 }} }}, isPick = id == 1, quest = {{ name = "Quest", id = 9 }} }} end
end
local seen
local add, add2 = GameTooltip.AddLine, GameTooltip.AddDoubleLine
GameTooltip.AddLine = function(self, text, r, g, b, ...)
	seen[#seen + 1] = {{ tostring(text), r, g, b }}
	return add(self, text, r, g, b, ...)
end
GameTooltip.AddDoubleLine = function(self, l, rt, lr, lg, lb, rr, rg, rb, ...)
	seen[#seen + 1] = {{ tostring(l), lr, lg, lb }}
	seen[#seen + 1] = {{ tostring(rt), rr, rg, rb }}
	return add2(self, l, rt, lr, lg, lb, rr, rg, rb, ...)
end
local function worst(key, id)
	seen = {{}}
	W.Tooltip(UIParent, "ANCHOR_RIGHT", "A button", {{ "What a click does", {{ left = "Left", right = "Right" }} }})
	for i = 1, #CMP do
		for _, l in ipairs(G.TooltipLines("item:" .. i)) do
			seen[#seen + 1] = {{ l[1], l[3], l[4], l[5] }}
			if l[2] then seen[#seen + 1] = {{ l[2], l[6], l[7], l[8] }} end
		end
	end
	local low, at = math.huge, nil
	for _, l in ipairs(seen) do
		local c = T.Contrast({{ l[2], l[3], l[4] }}, GROUND)
		if c < low then low, at = c, l[1] end
	end
	return {{ key = key, inUse = T.SkinId() == id, light = T.IsLightPalette(T.Palette()), lines = #seen,
		worst = math.floor(low * 100) / 100, at = at }}
end
local out = {{}}
for _, id in ipairs(T.SKIN_ORDER) do
	Polestar.Set("ui.skin", id)
	stub.advance(0.1)
	out[#out + 1] = worst(id, id)
end
Polestar.Set("ui.skin", "polestar")
for _, key in ipairs(T.SCHEME_ORDER) do
	Polestar.Set("ui.scheme", key)
	stub.advance(0.1)
	out[#out + 1] = worst("polestar/" .. key, "polestar")
end
Polestar.Set("ui.scheme", nil)
for _, s in ipairs({{ {skins} }}) do
	for _, v in ipairs(#s.variants > 0 and s.variants or {{ false }}) do
		if v then Polestar.Set("ui.skinVariants." .. s.id, v) end
		Polestar.Set("ui.skin", s.id)
		stub.advance(0.1)
		out[#out + 1] = worst(s.id .. (v and ("/" .. v) or ""), s.id)
	end
end
emit(out)
"#
	);
	let addons = with_skins();
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script, ..Default::default() }).remove(0);
	let looks = out.as_array().unwrap();
	let runs: usize = SKINS.iter().map(|(_, _, v)| v.len().max(1)).sum();
	assert!(looks.len() >= 6 + 3 + runs, "every look: {}", looks.len());
	for l in looks {
		let key = l["key"].as_str().unwrap();
		assert_eq!(l["inUse"], true, "{key}: in use");
		assert!(l["lines"].as_u64().unwrap() >= 19, "{key}: every line read: {l}");
		assert!(l["worst"].as_f64().unwrap() >= 4.5, "{key}: {} reads at {}:1 on the game's tooltip", l["at"], l["worst"]);
	}
	assert!(looks.iter().any(|l| l["key"] == "vellum" && l["light"] == true), "Vellum, a light look, is among them");
}

// Vellum's check boxes are printed boxes: ruled in its ink on the paper, not the grey square Polestar's own fill of
// shade drew there. The box's inside stays clear: its ground lies over the tick, and a light one paled the tick to a
// faint pink, so a done goal read as barely ticked. The tick is the sealing-wax accent at full strength.
#[test]
fn vellum_s_check_boxes_are_ruled_in_ink_on_the_paper_with_the_tick_whole() {
	let script = r#"
local T = Polestar.Theme
Polestar.Set("ui.skin", "vellum")
local c = Polestar.Widgets.Checkbox(UIParent)
c:SetChecked(true)
local box = c.psSkin.box
local function hex(r, g, b) return string.format("%02x%02x%02x", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5)) end
local function piece(t) local r, g, b, a = t:GetVertexColor(); return { hex(r, g, b), math.floor((a or 1) * 100 + 0.5) } end
emit({ inUse = T.SkinId() == "vellum", fill = piece(box.psSkin.bg)[2], edge = piece(box.psBorder[1]), tick = piece(c.psSkin.check),
	accent = hex(T.Accent()) })
"#;
	let addons = with_skin("Vellum");
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script: script.into(), ..Default::default() }).remove(0);
	assert_eq!(out["inUse"], true);
	assert_eq!(out["fill"], 0, "nothing over the tick inside the box");
	assert_eq!(out["edge"], serde_json::json!(["3a2a1a", 85]), "ruled in the ink");
	assert_eq!(out["tick"], serde_json::json!([out["accent"], 100]), "the tick in the accent, whole");
}

// Aurora's active tab stood in the aurora's ribbons, its teal line lost in them: with the band showing, the night
// is drawn over the light behind the active tab (the sky at 60 %, the aurora there at two fifths) and its line is a
// paler accent; without the band the tab keeps Polestar's own wash.
#[test]
fn aurora_s_active_tab_dims_the_aurora_behind_it_and_pales_its_line() {
	let script = r#"
local T = Polestar.Theme
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "aurora")
Polestar.UI.GuideFrame.Layout()
stub.advance(1)
local function hex(t)
	local r, g, b, a = t:GetVertexColor()
	local function h(x) return math.floor(x * 255 + 0.5) end
	return { string.format("%02x%02x%02x", h(r), h(g), h(b)), math.floor(a * 100 + 0.5) }
end
local b = CreateFrame("Button", nil, UIParent)
local parts = { selected = b:CreateTexture(), bar = b:CreateTexture() }
parts.selected:SetVertexColor(1, 1, 1, 0.1)
T.SkinHook("guideTab", b, parts, true)
local out = { inUse = T.SkinId() == "aurora", selected = hex(parts.selected), bar = hex(parts.bar), sky = hex(select(1, (function()
	local t = b:CreateTexture(); t:SetVertexColor(T.Color("sky")); return t end)())) }
Polestar.Set("ui.band", false)
parts.selected:SetVertexColor(1, 1, 1, 0.1)
T.SkinHook("guideTab", b, parts, true)
out.noBand = hex(parts.selected)
emit(out)
"#;
	let addons = with_skin("Aurora");
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script: script.into(), ..Default::default() }).remove(0);
	assert_eq!(out["inUse"], true);
	assert_eq!(out["selected"][0], out["sky"][0], "the band's night over the aurora behind the tab");
	assert_eq!(out["selected"][1], 60, "at 60 %: the aurora there at two fifths");
	// The accent #45f2c7 seven tenths of the way to white.
	assert_eq!(out["bar"], serde_json::json!(["c7fbee", 100]), "a paler accent line");
	assert_eq!(out["noBand"], serde_json::json!(["ffffff", 10]), "no band, no night drawn over it");
}

// Menus and popups open over other frames (a panel marked psMenu: the dropdown menu, a setting's cog, Quick
// settings) and the settings window's tooltip are never see-through, in every look the picker lists (the six built
// in and each bundled skin, in each variant): their ground (menuBg) is at least 0.97 opaque, fully solid in the six
// built in (Halo's and Hearth's were 0.97), and the menu draws it (the house fill under every painter that builds on
// it, the game looks' ground under their art, Lanterns' rounded ground). Text under a menu used to show through in
// WoW Forever, Blizzard, Classic, Lumen, Hairline, Lanterns and Sheen.
#[test]
fn menus_popups_and_the_tooltip_are_never_see_through_in_any_look_or_variant() {
	let script = r#"
local T, W = Polestar.Theme, Polestar.Widgets
T._testShowHidden = true
local host = CreateFrame("Frame", nil, UIParent)
host:SetSize(120, 24)
host:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
local function alphaOf(t)
	if not (t and t:IsShown()) then return 0 end
	local _, _, _, a = t:GetVertexColor()
	return (a or 1) * t:GetAlpha()
end
-- The most opaque ground the frame draws: the house fill, or the skin's own (Vellum's paper,
-- Lanterns' rounded ground; a registered skin keeps its pieces under psSkin.kit.api[id]).
local function ground(f)
	local d = f.psSkin or {}
	local best = alphaOf(d.bg)
	local own = d.kit and d.kit.api and d.kit.api[T.SkinId()] or {}
	best = math.max(best, alphaOf(own.paper))
	for _, t in ipairs(own.ground or {}) do best = math.max(best, alphaOf(t)) end
	return best
end
local out = {}
for _, c in ipairs(T.SkinChoices()) do
	local runs = T.SkinVariants(c.value) or { false }
	for _, v in ipairs(runs) do
		if v then Polestar.Set("ui.skinVariants." .. c.value, v.id) end
		Polestar.Set("ui.skin", c.value)
		W.ShowMenu(host, { { text = "One" }, { text = "Two" } })
		W.Tip(host, "Title", { "A line" })
		stub.advance(1)
		local _, _, _, token = T.Color("menuBg")
		out[#out + 1] = { key = c.value .. (v and ("/" .. v.id) or ""), inUse = T.SkinId() == c.value, token = token,
			menu = ground(PolestarMenu), tip = alphaOf(PolestarTip.Ground) }
		W.HideMenu()
		W.TipHide(host)
	end
end
emit(out)
"#;
	let addons = with_skins();
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script: script.to_string(), ..Default::default() }).remove(0);
	let looks = out.as_array().unwrap();
	// The six built in, Atlas (the layout's skin, in the same folder) and each skin above in each variant.
	let runs: usize = 7 + SKINS.iter().map(|(_, _, v)| v.len().max(1)).sum::<usize>();
	assert_eq!(looks.len(), runs, "every look and variant: {out}");
	for l in looks {
		let key = l["key"].as_str().unwrap();
		assert_eq!(l["inUse"], true, "{key}: in use once picked");
		for part in ["token", "menu", "tip"] {
			assert!(l[part].as_f64().unwrap() >= 0.97, "{key}: the {part} ground is see-through: {l}");
		}
		if ["polestar", "halo", "hearth", "forever", "blizzard", "classic"].contains(&key) {
			assert_eq!(l["token"].as_f64().unwrap(), 1.0, "{key}: a built-in look's menus are fully solid: {l}");
		}
	}
}

// The guide list's star on the zone painting keeps a dark ground under its glyphs: the Guides scale's size button, the
// star and the window's close in the house look and Halo (68 wide, 32 more for the size button), the size button and
// the star in the game looks, whose close is the frame's own on its corner (36 wide and the 32, on the star): the
// ground used to run on under nothing where the close had been.
#[test]
fn the_guide_list_s_star_ground_holds_only_the_glyphs_it_backs() {
	let script = r#"
local out = {}
for _, id in ipairs({ "polestar", "halo", "forever", "blizzard", "classic" }) do
	Polestar.Set("ui.skin", id)
	Polestar.UI.ShowPicker()
	stub.advance(0.5)
	local d = Polestar.UI.Picker.details
	local _, rel = d.Scrim:GetPoint(1)
	out[id] = { width = d.Scrim:GetWidth(), on = rel == d.Star and "star" or rel == PolestarPicker.Close and "close" or "other",
		close = PolestarPicker.Close:IsShown() }
end
emit(out)
"#;
	let addons = vec![Addon::name("Polestar")];
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script: script.into(), ..Default::default() }).remove(0);
	for id in ["polestar", "halo"] {
		assert_eq!(out[id], serde_json::json!({ "width": 100, "on": "close", "close": true }), "{id}: the size button, the star and the close: {out}");
	}
	for id in ["forever", "blizzard", "classic"] {
		assert_eq!(out[id], serde_json::json!({ "width": 68, "on": "star", "close": false }), "{id}: the size button and the star: {out}");
	}
}

// A player on Discord (17 Nov, 0.3.7) saw his class guide take over the window: compact mode then hid the tab strip
// whatever the number of tabs, so the Barrens guide's tab, still open, could not be seen. Every look, built in and
// bundled (each variant), shows the strip with two guides open, normal and compact, at UI scales 0.64, 1 and 1.5:
// the strip shown, each tab shown with its guide's title at a readable height. One guide open in compact mode: no
// strip (the step bar names the guide).
#[test]
fn every_look_shows_the_tab_strip_with_two_guides_open_normal_and_compact_at_every_ui_scale() {
	let skins = SKINS
		.iter()
		.map(|(id, _, variants)| {
			let v = variants.iter().map(|v| format!("{v:?}")).collect::<Vec<_>>().join(", ");
			format!("{{ id = {id:?}, variants = {{ {v} }} }}")
		})
		.collect::<Vec<_>>()
		.join(",\n");
	let script = format!(
		r#"
local T, E, GF = Polestar.Theme, Polestar.Engine, Polestar.UI.GuideFrame
Polestar.RegisterPack({{ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" }})
for _, id in ipairs({{ "a", "b" }}) do
	Polestar.RegisterGuide({{ id = "test/" .. id, pack = "test", title = "Guide " .. id:upper(), minLevel = 1, maxLevel = 60,
		steps = {{ {{ title = "Step", goals = {{ {{ t = "note", text = "Read this" }} }} }} }} }})
end
Polestar.Set("ui.shown", true)
E.OpenTab("test/a"); E.OpenTab("test/b"); stub.advance(1)
local function probe(key, id)
	local rows = {{}}
	for _, compact in ipairs({{ false, true }}) do
		for _, scale in ipairs({{ 0.64, 1, 1.5 }}) do
			Polestar.Set("ui.compact", compact)
			Polestar.Set("ui.scale", scale)
			GF.Layout(); stub.advance(0.1)
			local strip, tabs = GF.parts.strip, {{}}
			for _, b in ipairs(GF.tabs) do
				if b:IsVisible() then tabs[#tabs + 1] = {{ title = b.Label:IsVisible() and b.Label:GetText() or false, h = b:GetHeight() }} end
			end
			rows[#rows + 1] = {{ key = key .. (compact and " compact" or "") .. " x" .. scale, inUse = T.SkinId() == id,
				strip = GF.StripShown() and strip:IsVisible() or false, h = strip:GetHeight(), tabs = tabs }}
		end
	end
	return rows
end
local out = {{ looks = {{}} }}
local function add(rows) for _, r in ipairs(rows) do out.looks[#out.looks + 1] = r end end
local BUNDLED = {{ {skins} }}
local bundled = {{}}
for _, s in ipairs(BUNDLED) do bundled[s.id] = true end
-- SKIN_ORDER lists the bundled skins too once registered: those go below, each variant.
for _, id in ipairs(T.SKIN_ORDER) do
	if not bundled[id] then
		Polestar.Set("ui.skin", id)
		add(probe(id, id))
	end
end
for _, s in ipairs(BUNDLED) do
	for _, v in ipairs(#s.variants > 0 and s.variants or {{ false }}) do
		if v then Polestar.Set("ui.skinVariants." .. s.id, v) end
		Polestar.Set("ui.skin", s.id)
		add(probe(s.id .. (v and ("/" .. v) or ""), s.id))
	end
end
Polestar.Set("ui.skin", "polestar"); Polestar.Set("ui.scale", 1); Polestar.Set("ui.compact", true)
E.CloseTab(2); GF.Layout(); stub.advance(0.1)
out.oneCompact = GF.parts.strip:IsVisible()
emit(out)
"#
	);
	let addons = with_skins();
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script, ..Default::default() }).remove(0);
	let looks = out["looks"].as_array().unwrap();
	let runs: usize = SKINS.iter().map(|(_, _, v)| v.len().max(1)).sum();
	assert!(looks.len() >= (6 + runs) * 6, "every look, normal and compact, three scales: {}", looks.len());
	for l in looks {
		let key = l["key"].as_str().unwrap();
		assert_eq!(l["inUse"], true, "{key}: in use");
		assert_eq!(l["strip"], true, "{key}: the tab strip shows with two guides open: {l}");
		// An empty Lua table comes back as {}.
		let tabs = l["tabs"].as_array().cloned().unwrap_or_default();
		let titles: Vec<&Value> = tabs.iter().map(|t| &t["title"]).collect();
		assert_eq!(titles, [&Value::from("Guide A"), &Value::from("Guide B")], "{key}: both tabs, titled: {l}");
		assert!(tabs.iter().all(|t| t["h"].as_f64().unwrap() >= 16.0), "{key}: tabs a readable height: {l}");
	}
	assert_eq!(out["oneCompact"], false, "one guide in compact mode: no strip");
}

// #3881: loading Polestar_Skins builds none of its ten skins; applying Atlas (skin and layout) builds Atlas alone, the
// nine others still waiting; the settings' list builds the rest. Fitz's preview5 froze 1.2 s while the folder built
// all ten at once.
#[test]
fn applying_atlas_builds_atlas_alone_and_the_settings_list_builds_the_rest() {
	let mut ids: Vec<String> = SKINS.iter().map(|(id, _, _)| format!("{id:?}")).collect();
	ids.push("\"atlas\"".to_string());
	let script = format!(
		r#"
local T = Polestar.Theme
local IDS = {{ {} }}
local function waiting()
	local out = {{}}
	for _, id in ipairs(IDS) do if T.SkinWaits(id) then out[#out + 1] = id end end
	return out
end
local atLoad = #waiting()
Polestar.Set("ui.skin", "atlas")
T.SetLayout("atlas")
local afterAtlas = waiting()
local inUse = T.SkinId()
T.SkinChoices()
emit({{ atLoad = atLoad, afterAtlas = afterAtlas, inUse = inUse, afterList = #waiting(), atlasInfo = T.SkinInfo("atlas") ~= nil }})
"#,
		ids.join(", ")
	);
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons: with_skins(), login: true, script, ..Default::default() }).remove(0);
	assert_eq!(out["atLoad"], ids.len(), "loading the folder builds none: {out}");
	assert_eq!(out["inUse"], "atlas", "{out}");
	assert_eq!(out["atlasInfo"], true);
	let after: Vec<&str> = out["afterAtlas"].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert_eq!(after.len(), ids.len() - 1, "Atlas built alone: {out}");
	assert!(!after.contains(&"atlas"), "{out}");
	assert_eq!(out["afterList"], 0, "the settings' list builds the rest: {out}");
}

// #5694: Atlas's Training due card names the local trainer when one is picked (even when advice.title names a
// future stop), and prefixes future guide stops with "In N steps · <title>" (or "Current step" for step 1).
#[test]
fn atlas_training_card_shows_local_trainer_or_step_context_5694() {
	let script = r#"
local T = Polestar.Theme
Polestar.Set("ui.skin", "atlas")
T.SetLayout("atlas")
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
assert(Polestar.RegisterGuide({ id = "test/atlas-train", pack = "test", title = "Atlas train", minLevel = 1, maxLevel = 60, steps = {
	{ title = "Step 1", goals = { { t = "level", level = 60 } } },
} }))
Polestar.Engine.SetGuide("test/atlas-train")
stub.advance(0.1)
PolestarGuideFrame:Show()
local advice
Polestar.Engine.TrainingAdvice = function() return advice end
local localT = { npc = 5497, npcName = "Jennea Cannon", map = 1453, x = 49.56, y = 85.8 }
local function sample(a)
	advice = a
	Polestar.Fire("TRAIN_DUE", 26, localT)
	Polestar.UI.GuideFrame.Render()
	local card = _G.PolestarGuideFrameCards and _G.PolestarGuideFrameCards.train
	return { place = card and card.Place:GetText() or false, clickable = card and card.psTrainer ~= nil or false }
end
local future = sample({ guide = true, steps = 10, title = "Ironforge" })
local current = sample({ guide = true, steps = 1, title = "Ironforge" })
local localPick = sample({ steps = 10, title = "Ironforge", trainer = localT })
emit({ future = future, current = current, localPick = localPick })
"#;
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons: with_skins(), login: true, script: script.into(), ..Default::default() }).remove(0);
	assert_eq!(out["future"]["place"], "In 10 steps \u{b7} Ironforge", "{out}");
	assert_eq!(out["future"]["clickable"], false, "{out}");
	assert_eq!(out["current"]["place"], "Current step", "{out}");
	assert_eq!(out["current"]["clickable"], false, "{out}");
	assert_eq!(out["localPick"]["place"], "Jennea Cannon", "{out}");
	assert_eq!(out["localPick"]["clickable"], true, "{out}");
}
