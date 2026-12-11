//! The arrow's look settings (Settings > Arrow, Nav/ArrowOptions.lua): each changes the live arrow's
//! regions in place without moving its heading or target, and the page's preview paints sandbox dials
//! with the arrow's own code, never the live arrow, animating only while shown.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const PRELUDE: &str = r#"
local N = Polestar.Nav
local A = N.arrow
local nav = stub.nav
Polestar.Set("nav.navRouting", false) -- Show the goal bearing on Testshire, which has no walking map.
local function target(wx, wy, label)
	local m, x, y = nav.mapPoint(wx, wy)
	N.SetTarget(m, x, y, label or "T")
end
local function rgba(t) local r, g, b, a = t:GetVertexColor() return { r, g, b, a } end
local function text(fs) local r, g, b = fs:GetTextColor() return { r, g, b } end
local function size(fs) local _, s = fs:GetFont() return s end
local function flags(fs) local _, _, f = fs:GetFont() return f end
"#;

// The arrow page is the settings window's (Polestar_Options): its file, after the arrow's own, and the
// settings window's preview stage it draws on (UI/Preview.lua).
fn run(script: &str) -> Value {
	let page = forge_addontest::run::addons_dir().join("Polestar_Options/Nav/ArrowOptions.lua").to_string_lossy().into_owned();
	emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Theme/Theme.xml", "Nav/Nav.xml", "../Polestar_Options/UI/Preview.lua", &page])],
		login: true,
		script: format!("{PRELUDE}{script}"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn walking_arrow_repaints_its_tint_only_when_the_display_changes() {
	let out = run(r#"
		local result = {}
		for _, style in ipairs({ "flat", "3d", "halo", "hearth" }) do
			Polestar.Set("nav.arrowStyle", style)
			nav.place(0, 0); target(0, 300); stub.advance(1)
			local paints, set = 0, A.body.SetVertexColor
			A.body.SetVertexColor = function(self, ...) paints = paints + 1; return set(self, ...) end
			local tick = A.frame:GetScript("OnUpdate")
			for i = 1, 60 do tick(A.frame, 1/60) end
			local stable, far = paints, rgba(A.body)
			nav.place(0, 272); tick(A.frame, 0.1)
			local near = rgba(A.body)
			nav.place(0, 0); tick(A.frame, 0.1)
			result[style] = { stable, near[1] ~= far[1], rgba(A.body)[1] == far[1], A.GetMode() }
			A.body.SetVertexColor = set
		end
		emit(result)"#);
	for style in ["flat", "3d", "halo", "hearth"] {
		assert_eq!(out[style], json!([0, true, true, "travel"]), "{style}: a steady arrow does not repaint; its colour follows the player into and out of range");
	}
}

fn r3(v: &Value) -> Value {
	Value::Array(v.as_array().unwrap().iter().map(|x| json!((x.as_f64().unwrap() * 1000.0).round() / 1000.0)).collect())
}

#[test]
fn every_look_setting_changes_the_live_arrow_in_place_and_leaves_its_heading_and_target() {
	let out = run(r#"
		local out = {}
		Polestar.Set("nav.arrowStyle", "flat")
		target(0, 300)                       -- 300 yd west
		stub.advance(1)
		local angle, goal = A.GetAngle(), N.GetTarget()
		out.default = { glow = rgba(A.glow)[4], glowShown = A.glow:IsShown(), dist = size(A.distText), label = size(A.labelText),
			eta = size(A.etaText), outline = flags(A.distText), lines = A.labelText:GetMaxLines(), width = A.labelText:GetWidth(),
			dialPoint = (A.dial:GetPoint(1)), backing = A.backing:IsShown() }
		Polestar.Set("nav.arrowGlowStrength", 2)
		out.glowStrong = rgba(A.glow)[4]
		Polestar.Set("nav.arrowGlow", false)
		out.glowOff = A.glow:IsShown()
		Polestar.Set("nav.arrowDistSize", 2)
		Polestar.Set("nav.arrowLabelSize", 1.5)
		Polestar.Set("nav.arrowEtaSize", 0.5)
		Polestar.Set("nav.arrowOutline", "THICKOUTLINE")
		out.sizes = { size(A.distText), size(A.labelText), size(A.etaText), flags(A.distText) }
		Polestar.Set("nav.arrowDistColor", { 1, 0, 0 })
		Polestar.Set("nav.arrowLabelColor", { 0, 1, 0 })
		Polestar.Set("nav.arrowEtaColor", { 0, 0, 1 })
		out.colours = { text(A.distText), text(A.labelText), text(A.etaText) }
		Polestar.Set("nav.arrowLabelLines", 1)
		Polestar.Set("nav.arrowLabelWidth", 360)
		out.label = { A.labelText:GetMaxLines(), A.labelText:GetWidth(), A.labelText:IsShown() }
		Polestar.Set("nav.arrowLabelLines", 0)
		out.labelOff = A.labelText:IsShown()
		Polestar.Set("nav.arrowDistance", false)
		out.distOff = A.distText:IsShown()
		Polestar.Set("nav.arrowTextPos", "above")
		Polestar.Set("nav.arrowBacking", true)
		Polestar.Set("nav.arrowBackingAlpha", 0.7)
		out.above = { (A.dial:GetPoint(1)), (A.etaText:GetPoint(1)), A.backing:IsShown(), rgba(A.backing)[4] }
		stub.advance(0.5)
		out.kept = { angle = math.abs(A.GetAngle() - angle) < 1e-6, target = N.GetTarget() == goal, mode = A.GetMode() }
		-- The colour starts shifting where nav.arrowNearRange says: off, still the far colour 30 yd out.
		Polestar.Set("nav.arrowNearRange", 0)
		nav.place(0, 270)
		stub.advance(0.2)
		local br, bg, bb = A.body:GetVertexColor()
		out.rangeOff = { body = { br, bg, bb }, arrow = { Polestar.Theme.Color("arrow") } }
		-- Arrival: the ring in its own colour, still without the pulse.
		Polestar.Set("nav.arrowRingColor", { 0, 0, 1 })
		Polestar.Set("nav.arrowPulse", false)
		nav.place(0, 299)
		stub.advance(0.2)
		local w0 = A.ring:GetWidth()
		stub.advance(0.3)
		out.arrived = { mode = A.GetMode(), ring = rgba(A.ring), still = A.ring:GetWidth() == w0 }
		Polestar.Set("nav.arrowPulse", true)
		stub.advance(0.3)
		out.pulsing = A.ring:GetWidth() ~= 64
		-- Combat: the arrow's opacity times nav.arrowCombatAlpha, back after.
		Polestar.Set("nav.arrowCombatAlpha", 0.5)
		stub.inCombat = true
		stub.fire("PLAYER_REGEN_DISABLED")
		out.combat = A.frame:GetAlpha()
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		out.peace = A.frame:GetAlpha()
		-- No goal: hidden by default; a faint, still ring with "dim".
		N.ClearTarget()
		stub.advance(0.2)
		out.noGoal = A.frame:IsShown()
		Polestar.Set("nav.arrowNoTarget", "dim")
		stub.advance(0.2)
		out.dim = { shown = A.frame:IsShown(), mode = A.GetMode(), ring = A.ring:IsShown(), ringA = rgba(A.ring)[4], arrow = A.body:IsShown() }
		target(0, 0)
		nav.place(0, 300)
		stub.advance(0.5)
		out.back = A.GetMode()
		emit(out)"#);
	let d = &out["default"];
	assert_eq!(
		json!([r3(&json!([d["glow"]]))[0], d["glowShown"], d["dist"], d["label"], d["eta"], d["outline"], d["lines"], d["width"], d["dialPoint"], d["backing"]]),
		json!([0.45, true, 16, 12, 12, "OUTLINE", 2, 300, "TOP", false]),
		"the defaults draw the arrow as it always was"
	);
	assert_eq!(r3(&json!([out["glowStrong"]]))[0], json!(0.9), "glow strength doubles the glow");
	assert_eq!(out["glowOff"], false, "glow off hides it");
	assert_eq!(out["sizes"], json!([32, 18, 6, "THICKOUTLINE"]));
	assert_eq!(out["colours"], json!([[1, 0, 0], [0, 1, 0], [0, 0, 1]]));
	assert_eq!(out["label"], json!([1, 360, true]));
	assert_eq!(out["labelOff"], false, "0 lines hides the label");
	assert_eq!(out["distOff"], false, "the distance can go");
	assert_eq!(r3(&json!([out["above"][3]]))[0], json!(0.7));
	assert_eq!(json!([out["above"][0], out["above"][1], out["above"][2]]), json!(["BOTTOM", "BOTTOM", true]), "text over the dial, on a plate");
	assert_eq!(out["kept"], json!({ "angle": true, "target": true, "mode": "travel" }), "no look setting moves the arrow");
	let rng = &out["rangeOff"];
	assert_eq!(
		r3(&json!([rng["body"][0], rng["body"][1], rng["body"][2]])),
		r3(&json!([rng["arrow"][0], rng["arrow"][1], rng["arrow"][2]])),
		"with the colour change off, the far colour right up to the goal"
	);
	assert_eq!(out["arrived"]["mode"], "arrived");
	assert_eq!(out["arrived"]["ring"], json!([0, 0, 1, 1]), "the arrived ring wears its own colour");
	assert_eq!(out["arrived"]["still"], true, "no pulse: the ring stays still");
	assert_eq!(out["pulsing"], true, "the pulse back on: it breathes again");
	assert_eq!(out["combat"], json!(0.5));
	assert_eq!(out["peace"], json!(1));
	assert_eq!(out["noGoal"], false);
	assert_eq!(out["dim"], json!({ "shown": true, "mode": "idle", "ring": true, "ringA": 0.35, "arrow": false }));
	assert_eq!(out["back"], "travel", "a new goal takes the arrow back");
}

// A player asked how to keep the arrow and its distance without the goal's text under it: Arrow > Label lines, Off.
// Off hides that text alone: the arrow, its dial, the distance and the arrival time stay, its heading and target
// too; one line brings the text back.
#[test]
fn label_lines_off_hides_only_the_goal_s_text_under_the_arrow() {
	let out = run(r#"
		target(0, 300, "Kill Kobold Vermin")
		for i = 1, 12 do nav.place(0, i); stub.advance(0.1) end -- walking toward it: the arrival time shows
		local angle, goal = A.GetAngle(), N.GetTarget()
		local function parts()
			return { arrow = A.frame:IsShown(), dial = A.dial:IsShown(), distance = A.distText:IsShown(),
				eta = A.etaText:IsShown(), label = A.labelText:IsShown() }
		end
		local on = parts()
		Polestar.Set("nav.arrowLabelLines", 0)
		stub.advance(0.5)
		local off = parts()
		local kept = { angle = math.abs(A.GetAngle() - angle) < 1e-6, target = N.GetTarget() == goal }
		Polestar.Set("nav.arrowLabelLines", 1)
		emit({ on = on, off = off, kept = kept, back = A.labelText:IsShown(), text = A.labelText:GetText() })"#);
	assert_eq!(out["on"], json!({ "arrow": true, "dial": true, "distance": true, "eta": true, "label": true }), "{out}");
	assert_eq!(out["off"], json!({ "arrow": true, "dial": true, "distance": true, "eta": true, "label": false }), "Off hides the text alone");
	assert_eq!(out["kept"], json!({ "angle": true, "target": true }));
	assert_eq!(out["back"], true, "one line shows it again");
	assert_eq!(out["text"], "Kill Kobold Vermin");
}

#[test]
fn the_preview_paints_its_own_dials_with_the_arrows_code_never_the_live_arrow_and_animates_only_while_shown() {
	let out = run(r#"
		local out = {}
		target(0, 100)
		stub.advance(1)
		local function live()
			local l, r, t, b = A.sheet:GetTexCoord()
			return { angle = A.GetAngle(), mode = A.GetMode(), frame = A.GetFrame(), coords = { l, r, t, b }, tint = rgba(A.sheet) }
		end
		local before = live()
		local goal = N.GetTarget()
		-- The window's page view stands in: the preview hangs off UIParent here.
		local P = N.ArrowPreview(UIParent)
		P:Show()
		out.height, out.dial = P:Layout(1200), A.HEIGHT * Polestar.UI.Preview.TrueScale(P)
		local D = P.Dials
		out.states = { D[1].dial.sheet:IsShown(), D[2].dial.sheet:IsShown(), D[3].dial.ring:IsShown(), D[3].dial.sheet:IsShown() }
		out.texts = { D[1].dial.distText:GetText(), D[3].dial.distText:GetText() }
		out.liveDial = D[1].dial.dial ~= A.dial and D[1].dial.sheet ~= A.sheet
		out.dialScripts = (D[1].holder:GetScript("OnUpdate") or D[1].dial.dial:GetScript("OnUpdate")) == nil
		out.animating = P:GetScript("OnUpdate") ~= nil
		stub.advance(0.6)
		out.breathes = D[3].dial.ring:GetWidth() ~= 64
		-- A setting repaints the preview; the live arrow keeps its heading and target.
		Polestar.Set("nav.arrowRingColor", { 1, 0, 0 })
		out.previewRing = rgba(D[3].dial.ring)
		Polestar.Set("nav.arrowRingColor", nil)
		local after = live()
		out.liveKept = after.angle == before.angle and after.mode == before.mode and after.frame == before.frame
			and N.GetTarget() == goal and table.concat(after.coords, ",") == table.concat(before.coords, ",")
		P:Hide()
		out.hiddenScript = P:GetScript("OnUpdate")
		Polestar.Set("nav.arrowGlowStrength", 2)   -- hidden: no paint until shown
		Polestar.Set("nav.arrowStyle", "flat")
		out.hiddenStill = D[1].dial.sheet:IsShown()
		P:Show()
		out.shownAgain = { D[1].dial.body:IsShown(), D[1].dial.sheet:IsShown(), rgba(D[1].dial.glow)[4] }
		Polestar.Set("nav.arrowPulse", false)
		out.noPulse = P:GetScript("OnUpdate")
		-- The page is registered: key, order, the look group; every setting is
		-- reachable (rows, section toggles, inline extras, cog popups), with
		-- search words and help (the tooltip); labels short; at most 2 (i).
		local n, page, keys, sections, infos, long = 0, nil, {}, {}, 0, nil
		local function visit(c)
			n = n + 1
			if c.key then keys[#keys + 1] = c.key end
			-- A reference (W.Ref) takes its search words and help from its home row on Guide.
			if not (c.ref or (c.search and c.help)) then out.missing = c.key or c.label end
			if c.kind == "slider" and type(c.format) ~= "function" then out.unformatted = c.key end
			if c.info then infos = infos + 1 end
			local _, words = (c.label or ""):gsub("%S+", "")
			-- "With nowhere to go" (No goal's plain label) reads as one phrase.
			if words > 3 and c.key ~= "nav.arrowNoTarget" then long = c.label end
			local switches, swatches = 0, 0
			for _, x in ipairs(c.extras or {}) do
				if x.kind == "toggle" then switches = switches + 1 elseif x.kind == "color" then swatches = swatches + 1 end
				visit(x)
			end
			if switches > 1 or swatches > 1 then out.crowded = c.key end
			for _, x in ipairs(c.more or {}) do visit(x) end
		end
		for _, spec in ipairs(Polestar.Widgets.OptionsRegistry) do
			if spec.page == Polestar.L["Arrow"] then
				if spec.key then page = { key = spec.key, order = spec.order, group = spec.group } end
				sections[#sections + 1] = spec.tab .. "/" .. spec.section .. (spec.toggle and (" [" .. spec.toggle.key .. "]") or "")
				if spec.toggle then visit(spec.toggle) end
				local halves = 0
				for _, c in ipairs(spec.controls) do
					visit(c)
					halves = halves + (c.wide and 2 or 1)
				end
				if halves < 3 then out.thin = spec.section end
			end
		end
		table.sort(keys)
		out.page, out.controls, out.keys, out.sections, out.infos, out.long = page, n, table.concat(keys, " "), sections, infos, long
		emit(out)"#);
	assert_eq!(out["height"].as_f64().unwrap(), 20.0 + out["dial"].as_f64().unwrap() + 25.0 + 20.0, "the band: 20 over, the dials, their labels' line, 20 under: {out}");
	assert_eq!(out["states"], json!([true, true, true, false]), "3D on its way and closing in, the ring on arrival");
	assert_eq!(out["texts"], json!(["420 yd", "Arrived"]));
	assert_eq!(out["liveDial"], true, "the preview builds its own dials");
	assert_eq!(out["dialScripts"], true, "its dials run no OnUpdate");
	assert_eq!(out["animating"], true, "the arrived ring breathes while shown");
	assert_eq!(out["breathes"], true);
	assert_eq!(out["previewRing"], json!([1, 0, 0, 1]), "settings repaint the preview");
	assert_eq!(out["liveKept"], true, "the live arrow keeps its heading, frame and target");
	assert_eq!(out["hiddenScript"], Value::Null, "no OnUpdate while hidden");
	assert_eq!(out["hiddenStill"], true, "hidden: repainted only on show");
	assert_eq!(out["shownAgain"], json!([true, false, 0.9]));
	assert_eq!(out["noPulse"], Value::Null, "nothing animates without the pulse");
	assert_eq!(out["page"], json!({ "key": "arrow", "order": 22, "group": "look" }));
	assert!(out["controls"].as_i64().unwrap() >= 35, "a full page: {}", out["controls"]);
	assert_eq!(out.get("missing"), None, "every control has search words and help (its tooltip)");
	assert_eq!(out.get("unformatted"), None, "every slider says its value in its unit (percent, yards, px)");
	assert_eq!(out.get("long"), None, "labels are 1-3 words");
	assert!(out["infos"].as_i64().unwrap() <= 2, "at most two (i) marks");
	assert_eq!(out.get("crowded"), None, "at most one switch and one swatch beside a control");
	assert_eq!(out.get("thin"), None, "no one-row sections");
	assert_eq!(
		out["sections"],
		json!(["Look/Arrow [nav.arrow]", "Look/Arrival", "Look/Visibility", "Text/Text", "Dedicated theme/Theme"]),
		"the arrow, its arrival and when it shows, its text in one card, then its own theme"
	);
	let keys = out["keys"].as_str().unwrap();
	for k in [
		"nav.arrow",
		"nav.arrowStyle",
		"nav.arrowTheme",
		"nav.arrowScheme",
		"nav.arrowScale",
		"nav.arrowAlpha",
		"nav.arrowColor",
		"nav.arrowNearColor",
		"nav.arrowNearRange",
		"nav.arrowTurn",
		"nav.arrowGlow",
		"nav.arrowGlowStrength",
		"nav.arrowRingColor",
		"nav.arrowPulse",
		"nav.arrivalSound",
		"nav.hideArrowWithGuide",
		"nav.arrowNoTarget",
		"nav.arrowCombatAlpha",
		"nav.arrowDistance",
		"nav.arrowDistSize",
		"nav.arrowDistColor",
		"nav.distanceUnit",
		"nav.arrowLabelLines",
		"nav.arrowLabelSize",
		"nav.arrowLabelColor",
		"nav.arrowLabelWidth",
		"nav.arrowEta",
		"nav.arrowEtaSize",
		"nav.arrowEtaColor",
		"nav.arrowFont",
		"nav.arrowOutline",
		"nav.arrowTextPos",
		"nav.arrowBacking",
		"nav.arrowBackingAlpha",
	] {
		assert!(keys.split(' ').any(|x| x == k), "{k} is still settable on the page");
	}
}

// Essentials, a band: Nav's own dial three times at its real size, the states its settings change, a label under
// each: on its way, closing in (in the near colour) and in combat (at the combat opacity); 20 + the dial + its
// labels' 25 + 20 tall, centred, nothing running.
#[test]
fn the_essentials_band_shows_the_dial_on_its_way_closing_in_and_in_combat() {
	let out = run(r#"
		local P = N.ArrowEssentialsPreview(UIParent)
		P:Show()
		local h = P:Layout(900)
		local D = P.Dials
		local t = Polestar.UI.Preview.TrueScale(P)
		local function label(c) return c.label:GetText() end
		local out = { height = h, dial = A.HEIGHT, labels = { label(D[1]), label(D[2]), label(D[3]) },
			scale = math.abs(D[1].holder:GetScale() - t) < 1e-6, alpha = { D[1].holder:GetAlpha(), D[3].holder:GetAlpha() },
			near = rgba(D[2].dial.sheet) ~= nil, updates = P:GetScript("OnUpdate") == nil }
		Polestar.Set("nav.arrowCombatAlpha", 0.4)
		out.fight = math.floor(D[3].holder:GetAlpha() * 100 + 0.5)
		-- Centred across the band: the three dials and their two gaps.
		local _, _, _, x = D[1].holder:GetPoint(1)
		local g = D[1].holder:GetScale()
		out.centred = math.abs(x * g * 2 + 3 * A.WIDTH * g + 2 * Polestar.UI.Preview.STATE_GAP - 900) <= 2
		-- Bigger: on a band wide enough for the three, at the arrow's own scale.
		Polestar.Set("nav.arrowScale", 1.5)
		P:Layout(1600)
		out.bigger = math.abs(D[1].holder:GetScale() - 1.5 * t) < 1e-6
		emit(out)"#);
	assert_eq!(out["height"].as_f64().unwrap(), 20.0 + out["dial"].as_f64().unwrap() + 25.0 + 20.0, "{out}");
	assert_eq!(out["labels"], json!(["On its way", "Closing in", "In combat"]));
	assert_eq!(out["scale"], true, "at its real size");
	assert_eq!(out["alpha"], json!([1, 1]));
	assert_eq!(out["fight"], 40, "In combat at the combat opacity");
	assert_eq!(out["bigger"], true);
	assert_eq!(out["centred"], true, "{out}");
	assert_eq!(out["updates"], true);
}

// #2588 (Logan, 0.4.0): with Backing on, a long label ran past the dark plate: the plate was as wide as the frame
// (200), the label wraps at nav.arrowLabelWidth (300 by default). The plate now reaches past the frame's sides as far
// as the widest line it backs, with a margin, and back to the frame's width for a short one.
#[test]
fn the_backing_plate_is_as_wide_as_the_widest_line_it_backs_2588() {
	let out = run(r#"
		local out = {}
		Polestar.Set("nav.arrowBacking", true)
		local function plate()
			local _, _, _, left = A.backing:GetPoint(1)
			local _, _, _, right = A.backing:GetPoint(2)
			return { left = left, right = right }
		end
		target(0, 300, "Kill Giant Wetlands Crocolisk for Giant Crocolisk Skin")
		stub.advance(1)
		out.long = plate()
		out.label = math.min(A.labelText:GetStringWidth(), A.labelText:GetWidth())
		out.frame = A.frame:GetWidth()
		target(0, 300, "Kebok")
		stub.advance(1)
		out.short = plate()
		Polestar.Set("nav.arrowTextPos", "above")
		target(0, 300, "Kill Giant Wetlands Crocolisk for Giant Crocolisk Skin")
		stub.advance(1)
		out.above = plate()
		emit(out)"#);
	let (label, frame) = (out["label"].as_f64().unwrap(), out["frame"].as_f64().unwrap());
	assert!(label > frame, "the long label is wider than the frame: {out}");
	let left = -out["long"]["left"].as_f64().unwrap();
	assert!(frame + 2.0 * left >= label + 8.0, "the plate covers the label with a margin: {out}");
	assert_eq!(out["long"]["right"].as_f64().unwrap(), left, "both sides alike");
	assert_eq!(out["short"], json!({ "left": 0, "right": 0 }), "a short label: the frame's width");
	assert_eq!(-out["above"]["left"].as_f64().unwrap(), left, "the same over the dial");
}

// #5223: the 3D arrow drawn larger on screen than its sheet's cells (1440p, a big arrow scale) takes the sheets at
// twice the size, and the small ones again when it is drawn small; it keeps its heading, frame and tint through the
// swap, and the other styles never load the big sheets.
#[test]
fn the_3d_arrow_takes_the_sharp_sheets_when_drawn_large_on_screen_5223() {
	let out = run(r#"
		local screenH = 768
		function GetPhysicalScreenSize() return screenH * 16 / 9, screenH end
		Polestar.Set("nav.arrowStyle", "3d")
		target(0, 300)
		stub.advance(1)
		local function state()
			return { body = tostring(A.sheet:GetTexture()):match("[^\\]+$"), spec = tostring(A.sheetSpec:GetTexture()):match("[^\\]+$"),
				frame = A.GetFrame() or false, coords = { A.sheet:GetTexCoord() }, tint = rgba(A.sheet), angle = A.GetAngle() }
		end
		local out = { small = state() }
		screenH = 1440
		stub.fire("DISPLAY_SIZE_CHANGED")
		out.qhd = state()
		screenH = 768
		stub.fire("UI_SCALE_CHANGED")
		out.back = state()
		Polestar.Set("nav.arrowScale", 2)
		out.scaled = state()
		Polestar.Set("nav.arrowStyle", "halo")
		out.halo = state()
		emit(out)"#);
	assert_eq!((&out["small"]["body"], &out["small"]["spec"]), (&json!("arrow3d"), &json!("arrow3d-spec")), "{out}");
	assert_eq!((&out["qhd"]["body"], &out["qhd"]["spec"]), (&json!("arrow3d-hd"), &json!("arrow3d-hd-spec")), "1440p: {out}");
	assert_eq!((&out["qhd"]["frame"], &out["qhd"]["coords"]), (&out["small"]["frame"], &out["small"]["coords"]), "the same frame on the big sheet: {out}");
	assert_eq!(out["qhd"]["tint"], out["small"]["tint"], "{out}");
	assert_eq!(out["qhd"]["angle"], out["small"]["angle"], "{out}");
	assert_eq!(out["back"]["body"], "arrow3d", "drawn small again: {out}");
	assert_eq!(out["scaled"]["body"], "arrow3d-hd", "arrow scale 2: {out}");
	assert_eq!(out["halo"]["body"], "arrow3d", "another style: {out}");
}

// #5248: with its combat opacity at 0 the arrow is gone in a fight, and so is its mouse: a panicked click goes through
// it (no next spot, drag or tooltip), the tooltip and the move wash it showed go with it, and it takes the mouse
// again after the fight. Any other combat opacity leaves the mouse on.
#[test]
fn an_arrow_faded_out_in_combat_lets_the_mouse_through_and_takes_it_back_after() {
	let out = run(r#"
		local out = {}
		target(0, 300)
		stub.advance(0.5)
		local function hover() A.frame:GetScript("OnEnter")(A.frame) end
		local function state()
			return { alpha = A.frame:GetAlpha(), mouse = A.frame:IsMouseEnabled(), mover = A.mover:IsShown(),
				tip = GameTooltip:IsShown() and GameTooltip:GetOwner() == A.frame }
		end
		local function fight(alpha)
			Polestar.Set("nav.arrowCombatAlpha", alpha)
			hover()
			stub.inCombat = true
			stub.fire("PLAYER_REGEN_DISABLED")
			local during = state()
			stub.inCombat = false
			stub.fire("PLAYER_REGEN_ENABLED")
			A.frame:GetScript("OnLeave")(A.frame)
			return { during = during, after = state() }
		end
		out.hidden = fight(0)
		out.faint = fight(0.5)
		-- Already in a fight when the opacity is turned down to 0, and up again.
		stub.inCombat = true
		stub.fire("PLAYER_REGEN_DISABLED")
		Polestar.Set("nav.arrowCombatAlpha", 0)
		out.setInFight = A.frame:IsMouseEnabled()
		Polestar.Set("nav.arrowCombatAlpha", 1)
		out.backInFight = A.frame:IsMouseEnabled()
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		emit(out)"#);
	assert_eq!(out["hidden"]["during"], json!({ "alpha": 0, "mouse": false, "mover": false, "tip": false }), "faded out: no mouse, no tooltip, no wash");
	assert_eq!(out["hidden"]["after"]["mouse"], json!(true), "after the fight the arrow takes the mouse again");
	assert_eq!(out["hidden"]["after"]["alpha"], json!(1));
	assert_eq!(out["faint"]["during"]["mouse"], json!(true), "a faint arrow in combat still takes the mouse");
	assert_eq!(out["faint"]["during"]["tip"], json!(true), "and keeps its tooltip");
	assert_eq!((out["setInFight"].clone(), out["backInFight"].clone()), (json!(false), json!(true)), "the setting changed mid-fight applies at once");
}

// #5248: a move of the arrow under way when the fight fades it out ends there, its spot saved (it does not follow the
// pointer unseen); a move of another window goes on. The arrow takes the mouse again after the fight.
#[test]
fn a_drag_of_the_arrow_ends_with_its_spot_saved_when_combat_fades_it_out() {
	let out = run(r#"
		local out = {}
		target(0, 300)
		stub.advance(0.5)
		Polestar.Set("nav.arrowCombatAlpha", 0)
		A.frame:ClearAllPoints()
		A.frame:SetPoint("CENTER", UIParent, "CENTER", 120, -40)
		-- Another window, dragged the same way, its move under way at the same time is not the arrow's.
		local other = CreateFrame("Frame", nil, UIParent)
		other:SetSize(100, 100)
		other:SetMovable(true)
		other:SetPoint("CENTER")
		stub.cursor = { 900, 500 }
		out.start = { x = A.frame:GetLeft(), y = A.frame:GetTop() }
		stub.RunScript(A.frame, "OnMouseDown", "LeftButton")
		stub.cursor = { 930, 480 }
		stub.advance(0.05)
		-- Where the move has taken it (the stub draws no anchors: its point, as the drag set it).
		local function spot(f) local p, _, rp, x, y = f:GetPoint(1); return { point = p, relPoint = rp, x = x, y = y } end
		local moved = spot(A.frame)
		stub.inCombat = true
		stub.fire("PLAYER_REGEN_DISABLED")
		out.saved = Polestar.Get("nav.arrowPos")
		out.want = moved
		stub.cursor = { 1000, 400 }
		stub.advance(0.05)
		out.stays = spot(A.frame).x == moved.x and spot(A.frame).y == moved.y
		out.travel = { moved.x - out.start.x, moved.y - out.start.y }
		-- In the fight, a move of another window is not cut short by the arrow.
		Polestar.DragWindow(other, other)
		stub.cursor = { 500, 500 }
		stub.RunScript(other, "OnMouseDown", "LeftButton")
		local oLeft = other:GetLeft()
		Polestar.Set("nav.arrowCombatAlpha", 0.5)
		Polestar.Set("nav.arrowCombatAlpha", 0)
		stub.cursor = { 540, 500 }
		stub.advance(0.05)
		out.otherMoves = spot(other).x - oLeft
		stub.RunScript(other, "OnMouseUp", "LeftButton")
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		out.mouseAfter = A.frame:IsMouseEnabled()
		emit(out)"#);
	assert_eq!(out["saved"], out["want"], "the move ends where the arrow stood, and that spot is saved");
	assert_eq!(out["travel"], json!([30, -20]), "the move had followed the pointer up to the fight");
	assert_eq!(out["stays"], json!(true), "the faded arrow no longer follows the pointer");
	assert_eq!(out["otherMoves"], json!(40), "another window's move goes on");
	assert_eq!(out["mouseAfter"], json!(true));
}

// A reload in a fight with the combat opacity at 0: the arrow comes up faded out and letting the mouse through, and
// takes it when the fight ends.
#[test]
fn an_arrow_loaded_in_combat_with_its_combat_opacity_at_0_lets_the_mouse_through() {
	let page = forge_addontest::run::addons_dir().join("Polestar_Options/Nav/ArrowOptions.lua").to_string_lossy().into_owned();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_nav.lua"],
		before: "stub.inCombat = true".into(),
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Theme/Theme.xml", "Nav/Nav.xml", "../Polestar_Options/UI/Preview.lua", &page])],
		saved: vec![("Polestar".into(), "PolestarDB = { schema = 1, settings = { nav = { arrowCombatAlpha = 0, navRouting = false } } }".into())],
		login: true,
		script: format!(
			"{PRELUDE}{}",
			r#"
		target(0, 300)
		stub.advance(0.5)
		local during = { A.frame:IsShown(), A.frame:GetAlpha(), A.frame:IsMouseEnabled() }
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		emit({ during = during, after = { A.frame:GetAlpha(), A.frame:IsMouseEnabled() } })"#
		),
	})
	.remove(0);
	assert_eq!(out["during"], json!([true, 0, false]), "shown but faded out, the mouse let through");
	assert_eq!(out["after"], json!([1, true]));
}
